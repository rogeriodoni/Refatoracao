*==============================================================================
* cheBO.prg - Carteira de Cheques (SIGCDCHE)
*
* Tabela principal: SigCqLcm (cabecalho da carteira, chave NumLotes)
* O legado grava, no Confirmar, SEIS tabelas (metodos Inserir/Deletar do form
* + Update do poDataMgr):
*   SigCqLcm  cabecalho da carteira        SigChLcq  cabecalho do lote
*   SigCcChm  item da carteira (cheque)    SigCqChm  item do lote
*   SigChe    cadastro do cheque (chave unica Nums - UPDATE se ja existe)
*   SigMvCcr  lancamentos de conta corrente (par CR/DB e par dos juros)
* Alterar = Deletar + Inserir (igual ao legado). Tudo numa transacao so.
*==============================================================================

DEFINE CLASS cheBO AS BusinessBase

    *-- SigCqLcm (cabecalho)
    this_nNumLote    = 0
    this_cCidChave   = ""
    this_tDatas      = {}       && Data Base (datetime)
    this_tDtMovs     = {}       && Data do Movimento
    this_tDtSis      = {}
    this_tDataTrans  = .NULL.
    this_cCodigos    = ""       && Operacao do lote (SigCdOpt.Operacaos)
    this_cOperas     = ""       && S = entrada / E = saida / branco = transferencia
    this_cTipos      = ""
    this_cMoeds      = ""
    this_nCotas      = 1
    this_nValTots    = 0
    this_nValTJuros  = 0
    this_nValConvs   = 0
    this_cGrupoOs    = ""
    this_cContaOs    = ""
    this_cGrupoDs    = ""
    this_cContaDs    = ""
    this_cGruJuros   = ""
    this_cConJuros   = ""
    this_nTaxCarts   = 0
    this_nTaxDias    = 0
    this_nTaxIofs    = 0
    this_cEmps       = ""
    this_cUsuarios   = ""
    this_lAutos      = .F.

    *-- SigCdPam / SigCdPac (parametros lidos no Init do legado)
    this_nJuroCarts   = 1
    this_cMoedaCheqs  = ""
    this_cGruCarts    = ""
    this_cConCarts    = ""
    this_cGrupoJuros  = ""
    this_cContaJuros  = ""
    this_cTpLeChqs    = ""
    this_cSigKey      = ""

    *-- SigCdOpt da operacao corrente (cursor_4c_Opt)
    this_nOptOrdens     = 0
    this_cOptDevolvidos = ""

    *-- Cursor dos cheques (TempChq do legado, criado pelo form)
    this_cCursorCheques = "TempChq"

    *-- Chaves reservadas antes da transacao (fGerUniqueKey confirma a
    *-- propria transacao - nao pode ser chamado no meio da gravacao)
    this_nNOperCarteira = 0
    this_nNOperJuros    = 0
    this_cCidMvCcr1     = ""
    this_cCidMvCcr2     = ""
    this_cCidMvCcr3     = ""
    this_cCidMvCcr4     = ""
    this_nModoTransacao = 1

    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = "SigCqLcm"
        THIS.this_cCampoChave = "NumLotes"
        RETURN .T.
    ENDPROC

    FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(STR(THIS.this_nNumLote, 8))
    ENDFUNC

    *--------------------------------------------------------------------------
    * CarregarParametros - SigCdPam + SigCdPac (Init do legado)
    *--------------------------------------------------------------------------
    PROCEDURE CarregarParametros()
        LOCAL loc_lOk
        loc_lOk = THIS.ExecutarSQL("Select tplechqs, jurocarts, moedacheqs, grucarts, concarts," + ;
            " grupojuros, contajuros From SigCdPam", "cursor_4c_Pam")
        IF loc_lOk
            SELECT cursor_4c_Pam
            GO TOP
            THIS.this_nJuroCarts  = NVL(cursor_4c_Pam.jurocarts, 1)
            THIS.this_cMoedaCheqs = NVL(cursor_4c_Pam.moedacheqs, "")
            THIS.this_cGruCarts   = NVL(cursor_4c_Pam.grucarts, "")
            THIS.this_cConCarts   = NVL(cursor_4c_Pam.concarts, "")
            THIS.this_cGrupoJuros = NVL(cursor_4c_Pam.grupojuros, "")
            THIS.this_cContaJuros = NVL(cursor_4c_Pam.contajuros, "")
            THIS.this_cTpLeChqs   = NVL(cursor_4c_Pam.tplechqs, "")
            USE IN cursor_4c_Pam
        ENDIF
        IF loc_lOk AND THIS.ExecutarSQL("Select sigkeys From SigCdPac", "cursor_4c_Pac")
            SELECT cursor_4c_Pac
            GO TOP
            THIS.this_cSigKey = NVL(cursor_4c_Pac.sigkeys, "")
            USE IN cursor_4c_Pac
        ENDIF
        IF !loc_lOk
            MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o (crSigCdPam)")
        ENDIF
        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarOperacao - Le a operacao em cursor_4c_Opt (crSigCdOpt do legado,
    * posicionado na operacao do lote). Codigo vazio: cursor vazio (EOF).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarOperacao(par_cCodigo)
        LOCAL loc_lOk
        IF EMPTY(par_cCodigo)
            loc_lOk = THIS.ExecutarSQL("Select * From SigCdOpt Where 1=0", "cursor_4c_Opt")
        ELSE
            loc_lOk = THIS.ExecutarSQL("Select * From SigCdOpt Where Operacaos = " + ;
                EscaparSQL(par_cCodigo), "cursor_4c_Opt")
        ENDIF
        THIS.this_nOptOrdens     = 0
        THIS.this_cOptDevolvidos = ""
        IF loc_lOk
            SELECT cursor_4c_Opt
            GO TOP
            IF !EOF("cursor_4c_Opt")
                THIS.this_nOptOrdens     = NVL(cursor_4c_Opt.ordens, 0)
                THIS.this_cOptDevolvidos = NVL(cursor_4c_Opt.devolvidos, "")
            ENDIF
        ENDIF
        RETURN loc_lOk AND !EOF("cursor_4c_Opt")
    ENDPROC

    *--------------------------------------------------------------------------
    * Buscar - Lista de lotes pela DATA DO MOVIMENTO (sqldados do legado:
    * "where dtMovs between ?llDatai And ?llDataf", fim do dia 23:59:59)
    *--------------------------------------------------------------------------
    PROCEDURE Buscar(par_dDataIni, par_dDataFim)
        LOCAL loc_lOk, loc_dIni, loc_dFim
        loc_dIni = IIF(EMPTY(par_dDataIni), {^1900-01-01}, par_dDataIni)
        loc_dFim = IIF(EMPTY(par_dDataFim), {^1900-01-01}, par_dDataFim)
        loc_lOk = THIS.ExecutarSQL("Select * From SigCqLcm Where dtMovs Between " + ;
            FormatarDataSQL(DTOT(loc_dIni)) + " And " + ;
            FormatarDataSQL(DATETIME(YEAR(loc_dFim), MONTH(loc_dFim), DAY(loc_dFim), 23, 59, 59)) + ;
            " Order By numlotes", "cursor_4c_Dados")
        IF !loc_lOk
            MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o (crSigCqLcm)")
        ENDIF
        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE CarregarPorCodigo(par_nNumLote)
        LOCAL loc_lOk
        loc_lOk = THIS.ExecutarSQL("Select * From SigCqLcm Where numlotes = " + ;
            FormatarNumeroSQL(par_nNumLote, 0), "cursor_4c_Carrega")
        IF loc_lOk
            loc_lOk = (RECCOUNT("cursor_4c_Carrega") > 0) AND THIS.CarregarDoCursor("cursor_4c_Carrega")
            THIS.this_lNovoRegistro = .F.
        ELSE
            MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o (crSigCqLcm)")
        ENDIF
        IF USED("cursor_4c_Carrega")
            USE IN cursor_4c_Carrega
        ENDIF
        RETURN loc_lOk
    ENDPROC

    PROCEDURE CarregarDoCursor(par_cAlias)
        IF !USED(par_cAlias)
            RETURN .F.
        ENDIF
        SELECT (par_cAlias)
        THIS.this_nNumLote   = NVL(numlotes, 0)
        THIS.this_cCidChave  = NVL(cidchaves, "")
        THIS.this_tDatas     = NVL(datas, {})
        THIS.this_tDtMovs    = NVL(dtmovs, {})
        THIS.this_tDtSis     = NVL(dtsis, {})
        THIS.this_tDataTrans = datatrans
        THIS.this_cCodigos   = NVL(codigos, "")
        THIS.this_cOperas    = NVL(operas, "")
        THIS.this_cTipos     = NVL(tipos, "")
        THIS.this_cMoeds     = NVL(moeds, "")
        THIS.this_nCotas     = NVL(cotas, 0)
        THIS.this_nValTots   = NVL(valtots, 0)
        THIS.this_nValTJuros = NVL(valtjuros, 0)
        THIS.this_nValConvs  = NVL(valconvs, 0)
        THIS.this_cGrupoOs   = NVL(grupoos, "")
        THIS.this_cContaOs   = NVL(contaos, "")
        THIS.this_cGrupoDs   = NVL(grupods, "")
        THIS.this_cContaDs   = NVL(contads, "")
        THIS.this_cGruJuros  = NVL(grujuros, "")
        THIS.this_cConJuros  = NVL(conjuros, "")
        THIS.this_nTaxCarts  = NVL(taxcarts, 0)
        THIS.this_nTaxDias   = NVL(taxdias, 0)
        THIS.this_nTaxIofs   = NVL(taxiofs, 0)
        THIS.this_cEmps      = NVL(emps, "")
        THIS.this_cUsuarios  = NVL(usuarios, "")
        THIS.this_lAutos     = ConverterParaLogico(autos)
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * NovoLote - Grupo_op.Click do legado no INSERIR: reserva o numero do lote
    * (fGerUniqueKey('LOTECH')) e preenche os padroes do Append Blank.
    *--------------------------------------------------------------------------
    PROCEDURE NovoLote()
        LOCAL loc_tAgora
        THIS.NovoRegistro()
        loc_tAgora = DATETIME()
        THIS.this_nNumLote   = fGerUniqueKey("LOTECH")
        THIS.this_cCidChave  = ""
        THIS.this_cEmps      = go_4c_Sistema.cCodEmpresa
        THIS.this_cUsuarios  = gc_4c_UsuarioLogado
        THIS.this_tDatas     = loc_tAgora
        THIS.this_tDtSis     = loc_tAgora
        THIS.this_tDtMovs    = loc_tAgora
        THIS.this_tDataTrans = .NULL.
        THIS.this_nValConvs  = 0
        THIS.this_cMoeds     = THIS.this_cMoedaCheqs
        THIS.this_nCotas     = 1
        THIS.this_cGruJuros  = THIS.this_cGrupoJuros
        THIS.this_cConJuros  = THIS.this_cContaJuros
        THIS.this_cCodigos   = ""
        THIS.this_cOperas    = ""
        THIS.this_cTipos     = ""
        THIS.this_nValTots   = 0
        THIS.this_nValTJuros = 0
        THIS.this_nTaxCarts  = 0
        THIS.this_nTaxDias   = 0
        THIS.this_nTaxIofs   = 0
        THIS.this_cGrupoOs   = ""
        THIS.this_cContaOs   = ""
        THIS.this_cGrupoDs   = ""
        THIS.this_cContaDs   = ""
        THIS.this_lAutos     = .F.
        RETURN THIS.this_nNumLote
    ENDPROC

    *-- Cancelar do legado no INSERIR: =fCanUniqueKey(codigo, 'LOTECH')
    PROCEDURE CancelarNumeroLote()
        IF THIS.this_nNumLote > 0
            = fCanUniqueKey(THIS.this_nNumLote, "LOTECH")
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarCheques - Grupo_op.Click do legado (CONSULTAR/ALTERAR/EXCLUIR):
    * para cada SigCcChm do lote, os dados do cheque vem do SigChe; Obss vem do
    * SigCcChm; nome/CPF do terceiro vem do SigCdCli (inicdesc('5')).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarCheques(par_nNumLote)
        LOCAL loc_lOk, loc_cCur
        loc_cCur = THIS.this_cCursorCheques
        loc_lOk  = THIS.ExecutarSQL("Select * From SigCcChm Where NumLotes = " + ;
            FormatarNumeroSQL(par_nNumLote, 0) + " Order By dtsis, cidchaves", "cursor_4c_CcChm")

        IF loc_lOk
            SELECT cursor_4c_CcChm
            SCAN
                loc_lOk = THIS.ExecutarSQL("Select * From SigChe Where Bancos = " + ;
                    EscaparSQL(cursor_4c_CcChm.bancos) + " And agencias = " + EscaparSQL(cursor_4c_CcChm.agencias) + ;
                    " And ncontas = " + EscaparSQL(cursor_4c_CcChm.ncontas) + ;
                    " And ncheques = " + EscaparSQL(cursor_4c_CcChm.ncheques), "cursor_4c_CheLoad")
                IF !loc_lOk
                    EXIT
                ENDIF
                SELECT cursor_4c_CheLoad
                SCAN
                    INSERT INTO (loc_cCur) (Bancos, Agencias, NContas, NCheques, Vencs, Valors, ;
                        Iclis, Grclis, Contas, Grupos, ValPags, GruCarts, ConCarts, Protocolos, ;
                        GrupoT, ContaT, Moeds, Cotas, Nums, Obss, Emps) ;
                        VALUES (cursor_4c_CheLoad.bancos, cursor_4c_CheLoad.agencias, ;
                        cursor_4c_CheLoad.ncontas, cursor_4c_CheLoad.ncheques, ;
                        ConverterParaData(cursor_4c_CheLoad.vencs), NVL(cursor_4c_CheLoad.valors, 0), ;
                        cursor_4c_CheLoad.iclis, cursor_4c_CheLoad.grclis, cursor_4c_CheLoad.contas, ;
                        cursor_4c_CheLoad.grupos, NVL(cursor_4c_CheLoad.valpags, 0), ;
                        cursor_4c_CheLoad.grucarts, cursor_4c_CheLoad.concarts, ;
                        cursor_4c_CheLoad.protocolos, cursor_4c_CheLoad.grupot, cursor_4c_CheLoad.contat, ;
                        cursor_4c_CheLoad.moeds, NVL(cursor_4c_CheLoad.cotas, 0), cursor_4c_CheLoad.nums, ;
                        cursor_4c_CcChm.obss, cursor_4c_CcChm.emps)
                    THIS.ChecarDevolvido()
                    THIS.CarregarTerceiroDaLinha()
                    SELECT cursor_4c_CheLoad
                ENDSCAN
                SELECT cursor_4c_CcChm
            ENDSCAN
        ENDIF

        IF !loc_lOk
            MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o (crSigChe)")
        ENDIF
        IF USED("cursor_4c_CcChm")
            USE IN cursor_4c_CcChm
        ENDIF
        IF USED("cursor_4c_CheLoad")
            USE IN cursor_4c_CheLoad
        ENDIF
        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarTerceiroDaLinha - inicdesc('5') do legado: nome e CPF do terceiro
    * (ContaT) da linha corrente do cursor de cheques
    *--------------------------------------------------------------------------
    PROCEDURE CarregarTerceiroDaLinha()
        LOCAL loc_cCur, loc_cConta
        loc_cCur = THIS.this_cCursorCheques
        IF EOF(loc_cCur)
            RETURN .T.
        ENDIF
        loc_cConta = EVALUATE(loc_cCur + ".ContaT")
        IF EMPTY(loc_cConta)
            REPLACE NomeT WITH "", CpfT WITH "" IN (loc_cCur)
        ELSE
            IF THIS.ExecutarSQL("Select rclis, cpfs From SigCdCli Where iclis = " + EscaparSQL(loc_cConta), ;
                    "cursor_4c_TerLinha")
                REPLACE NomeT WITH NVL(cursor_4c_TerLinha.rclis, ""), ;
                        CpfT  WITH NVL(cursor_4c_TerLinha.cpfs, "") IN (loc_cCur)
                USE IN cursor_4c_TerLinha
            ENDIF
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ChecarDevolvido - chkdevol do legado: soma os cheques ja devolvidos do
    * terceiro (GrupoT/ContaT da linha) e do cliente de origem do lote; marca a
    * linha corrente (Devolvido = 'S') e devolve o texto da mensagem.
    *--------------------------------------------------------------------------
    PROCEDURE ChecarDevolvido()
        LOCAL loc_cMsg, loc_cCur, loc_nSoma
        loc_cMsg = ""
        loc_cCur = THIS.this_cCursorCheques
        IF EOF(loc_cCur)
            RETURN loc_cMsg
        ENDIF
        REPLACE Devolvido WITH "N" IN (loc_cCur)

        IF THIS.ExecutarSQL("Select a.valors, a.grupot, a.contat From SigCqLcm b, SigCcChm a" + ;
                " Where a.numlotes = b.numlotes" + ;
                " And b.codigos In (Select Operacaos From SigCdOpt Where Devolvidos = 'S')" + ;
                " And a.contat = " + EscaparSQL(EVALUATE(loc_cCur + ".ContaT")) + ;
                " And a.grupot = " + EscaparSQL(EVALUATE(loc_cCur + ".GrupoT")) + ;
                " And a.contat <> ' ' And a.grupot <> ' '", "cursor_4c_DevT")
            IF RECCOUNT("cursor_4c_DevT") > 0
                SELECT SUM(valors) AS valors FROM cursor_4c_DevT INTO CURSOR cursor_4c_DevSoma
                loc_nSoma = NVL(cursor_4c_DevSoma.valors, 0)
                SELECT cursor_4c_DevT
                GO TOP
                loc_cMsg = cursor_4c_DevT.grupot + "/" + cursor_4c_DevT.contat + "   R$ " + ;
                    ALLTRIM(TRANSFORM(loc_nSoma, "@Z 999,999.99")) + CHR(10) + CHR(13)
                USE IN cursor_4c_DevSoma
            ENDIF
            USE IN cursor_4c_DevT
        ENDIF

        IF THIS.ExecutarSQL("Select a.valors, a.grclis, a.iclis From SigCqLcm b, SigCcChm a" + ;
                " Where a.numlotes = b.numlotes" + ;
                " And b.codigos In (Select Operacaos From SigCdOpt Where Devolvidos = 'S')" + ;
                " And a.iclis = " + EscaparSQL(THIS.this_cContaOs) + ;
                " And a.grclis = " + EscaparSQL(THIS.this_cGrupoOs) + ;
                " And a.contat = ' ' And a.grupot = ' '", "cursor_4c_DevC")
            IF RECCOUNT("cursor_4c_DevC") > 0
                SELECT SUM(valors) AS valors FROM cursor_4c_DevC INTO CURSOR cursor_4c_DevSoma
                loc_nSoma = NVL(cursor_4c_DevSoma.valors, 0)
                SELECT cursor_4c_DevC
                GO TOP
                loc_cMsg = loc_cMsg + cursor_4c_DevC.grclis + "/" + cursor_4c_DevC.iclis + "   R$ " + ;
                    ALLTRIM(TRANSFORM(loc_nSoma, "@Z 999,999.99")) + CHR(10) + CHR(13)
                USE IN cursor_4c_DevSoma
            ENDIF
            USE IN cursor_4c_DevC
        ENDIF

        IF !EMPTY(loc_cMsg)
            REPLACE Devolvido WITH "S" IN (loc_cCur)
        ENDIF
        SELECT (loc_cCur)
        RETURN loc_cMsg
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarMovimentacao - Grupo_op.Click do legado para ALTERAR/EXCLUIR.
    * Devolve "" quando pode, ou a mensagem do legado.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarMovimentacao(par_nNumLote)
        LOCAL loc_cMsg, loc_lMov, loc_cVOper, loc_cCodigos, loc_tDatas, loc_lAutos

        loc_cMsg = ""
        IF !THIS.ExecutarSQL("Select datas, autos, codigos From SigCqLcm Where numlotes = " + ;
                FormatarNumeroSQL(par_nNumLote, 0), "cursor_4c_LcmVal")
            RETURN THIS.this_cMensagemErro
        ENDIF
        loc_tDatas   = cursor_4c_LcmVal.datas
        loc_lAutos   = ConverterParaLogico(cursor_4c_LcmVal.autos)
        loc_cCodigos = NVL(cursor_4c_LcmVal.codigos, "")
        USE IN cursor_4c_LcmVal

        *-- fBloqueioPorPeriodo (2a checagem do legado) nao veio no acervo
        IF fVerificaBloqueio(loc_tDatas, gnConnHandle) <> 0
            RETURN "Periodo Bloqueado !!!"
        ENDIF
        IF loc_lAutos
            RETURN "Movimenta" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida !! Lote Autom" + CHR(225) + "tico !"
        ENDIF

        loc_lMov = .F.
        IF THIS.ExecutarSQL("Select * From SigCcChm Where NumLotes = " + ;
                FormatarNumeroSQL(par_nNumLote, 0), "cursor_4c_MovChm")
            SELECT cursor_4c_MovChm
            SCAN
                IF THIS.ExecutarSQL("Select nums, umovs From SigChe Where Bancos = " + ;
                        EscaparSQL(cursor_4c_MovChm.bancos) + " And agencias = " + EscaparSQL(cursor_4c_MovChm.agencias) + ;
                        " And ncontas = " + EscaparSQL(cursor_4c_MovChm.ncontas) + ;
                        " And ncheques = " + EscaparSQL(cursor_4c_MovChm.ncheques), "cursor_4c_MovChe")
                    *-- ja houve movimentacao com este cheque (ultima operacao diferente da do lote)
                    IF EOF("cursor_4c_MovChe") OR !(PADR(NVL(cursor_4c_MovChe.umovs, ""), 15) == PADR(loc_cCodigos, 15))
                        loc_lMov = .T.
                    ENDIF
                    USE IN cursor_4c_MovChe
                ENDIF

                loc_cVOper = cursor_4c_MovChm.emps + PADR(ALLTRIM(STR(cursor_4c_MovChm.numos, 9)), 9)
                IF !loc_lMov AND THIS.ExecutarSQL("Select a.nopers, a.concs, a.dtaudits," + ;
                        " (Select Count(*) From SigCdPit p Where p.Emps = " + EscaparSQL(cursor_4c_MovChm.emps) + ;
                        " And p.Nopers = a.nopers) As nPits" + ;
                        " From SigMvCcr a Where a.vopers = " + EscaparSQL(loc_cVOper), "cursor_4c_MovCcr")
                    SELECT cursor_4c_MovCcr
                    SCAN
                        DO CASE
                            CASE NVL(cursor_4c_MovCcr.nPits, 0) > 0
                                loc_lMov = .T.
                            CASE ConverterParaLogico(cursor_4c_MovCcr.concs)
                                loc_lMov = .T.
                            CASE !EMPTY(NVL(cursor_4c_MovCcr.dtaudits, {}))
                                loc_lMov = .T.
                        ENDCASE
                        IF loc_lMov
                            EXIT
                        ENDIF
                    ENDSCAN
                    USE IN cursor_4c_MovCcr
                ENDIF
                SELECT cursor_4c_MovChm
                IF loc_lMov
                    EXIT
                ENDIF
            ENDSCAN
            USE IN cursor_4c_MovChm
        ENDIF

        IF loc_lMov
            loc_cMsg = "Movimenta" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida !!" + CHR(13) + ;
                "Cheques deste lote j" + CHR(225) + " foram movimentados de Carteira!"
        ENDIF
        RETURN loc_cMsg
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir / Atualizar / ExecutarExclusao - BusinessBase
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        RETURN THIS.GravarLote(.F.)
    ENDPROC

    PROCEDURE Atualizar()
        RETURN THIS.GravarLote(.T.)
    ENDPROC

    PROTECTED FUNCTION ExecutarExclusao()
        LOCAL loc_lOk
        THIS.IniciarTransacao()
        loc_lOk = THIS.DeletarCheques(THIS.this_nNumLote)
        IF loc_lOk
            loc_lOk = THIS.ExecutarSQL("Delete From SigCqLcm Where numlotes = " + ;
                FormatarNumeroSQL(THIS.this_nNumLote, 0))
        ENDIF
        IF loc_lOk
            loc_lOk = fRecalculaS(.T.)
            IF !loc_lOk AND EMPTY(THIS.this_cMensagemErro)
                THIS.this_cMensagemErro = "Falha no rec" + CHR(225) + "lculo de saldos." + CHR(13) + CapturarErroSQL()
            ENDIF
        ENDIF
        loc_lOk = THIS.FinalizarTransacao(loc_lOk)
        IF loc_lOk
            THIS.RegistrarAuditoria("DELETE")
        ELSE
            MsgErro("Nao foi possivel completar a alteracao. tente novamente!!" + CHR(13) + ;
                THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o")
            THIS.this_cMensagemErro = ""     && ja exibida - a BusinessBase nao repete
        ENDIF
        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDataTransporte - LimpaDT.Click do legado
    *--------------------------------------------------------------------------
    PROCEDURE LimparDataTransporte(par_nNumLote)
        LOCAL loc_lOk
        THIS.IniciarTransacao()
        loc_lOk = THIS.ExecutarSQL("Update SigCqLcm Set DataTrans = Null Where NumLotes = " + ;
            FormatarNumeroSQL(par_nNumLote, 0))
        IF loc_lOk
            loc_lOk = THIS.ExecutarSQL("Update SigCcChm Set DataTrans = Null Where NumLotes = " + ;
                FormatarNumeroSQL(par_nNumLote, 0))
        ENDIF
        loc_lOk = THIS.FinalizarTransacao(loc_lOk)
        IF loc_lOk
            = fGravarLog("T", "CARTEIRA DE CHEQUE", "LIMPADT", ALLTRIM(STR(par_nNumLote, 6)), gc_4c_UsuarioLogado)
        ELSE
            MsgErro("Favor Reinicializar o Processo!!!" + CHR(13) + THIS.this_cMensagemErro, ;
                "Falha na Conex" + CHR(227) + "o - Update SigCqLcm")
        ENDIF
        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * CadastrarTerceiro - cadauto do legado (Cadastro Automatico de Contas).
    * Devolve o IClis gravado, ou "" se nao gravou.
    *--------------------------------------------------------------------------
    PROCEDURE CadastrarTerceiro(par_cGrupo, par_cCpf, par_cNome)
        LOCAL loc_cRet, loc_cMsg, loc_cTitulo, loc_cCpf, loc_nTpClis, loc_nIClis, loc_cIClis
        LOCAL loc_lExiste, loc_tAgora, loc_lOk

        loc_cRet    = ""
        loc_cMsg    = ""
        loc_cTitulo = ""
        loc_nTpClis = 0
        loc_cCpf    = STRTRAN(STRTRAN(STRTRAN(par_cCpf, ".", ""), "-", ""), "/", "")

        IF !THIS.ExecutarSQL("Select * From SigCdGcr Where Codigos = " + EscaparSQL(par_cGrupo), "cursor_4c_GcrAuto")
            MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o")
            RETURN ""
        ENDIF

        IF !EOF("cursor_4c_GcrAuto") AND NVL(cursor_4c_GcrAuto.TpCods, 0) = 1
            IF LEN(ALLTRIM(loc_cCpf)) <> 14
                IF fValidarCPF(loc_cCpf)
                    loc_nTpClis = 1
                    loc_cCpf    = TRANSFORM(loc_cCpf, "@R 999.999.999-99")
                ELSE
                    MsgErro("CPF " + ALLTRIM(loc_cCpf) + " Inv" + CHR(225) + "lido!!! ", ;
                        "Cadastro Autom" + CHR(225) + "tico de Contas")
                ENDIF
            ELSE
                IF fValidarCNPJ(loc_cCpf)
                    loc_nTpClis = 2
                    loc_cCpf    = TRANSFORM(loc_cCpf, "@R 99.999.999/9999-99")
                ELSE
                    MsgErro("CNPJ " + ALLTRIM(loc_cCpf) + " Inv" + CHR(225) + "lido!!! ", ;
                        "Cadastro Autom" + CHR(225) + "tico de Contas")
                ENDIF
            ENDIF

            IF INLIST(loc_nTpClis, 1, 2)
                loc_lOk = THIS.ExecutarSQL("Select iclis, nclis From SigCdCli Where Cpfs = " + ;
                    EscaparSQL(loc_cCpf) + " And Grupos = " + EscaparSQL(par_cGrupo), "cursor_4c_CliAuto")
                loc_lExiste = loc_lOk AND !EOF("cursor_4c_CliAuto")
                IF loc_lExiste
                    loc_cIClis = cursor_4c_CliAuto.iclis
                ELSE
                    IF NVL(cursor_4c_GcrAuto.TpEmps, 0) = 1
                        loc_nIClis = fGerUniqueKey(ALLTRIM(cursor_4c_GcrAuto.Codigos) + go_4c_Sistema.cCodEmpresa)
                        loc_cIClis = ALLTRIM(cursor_4c_GcrAuto.DgCods + go_4c_Sistema.cCodEmpresa + ;
                            PADL(ALLTRIM(STR(loc_nIClis)), 6, "0"))
                    ELSE
                        loc_nIClis = fGerUniqueKey(ALLTRIM(cursor_4c_GcrAuto.Codigos))
                        loc_cIClis = ALLTRIM(cursor_4c_GcrAuto.DgCods + PADL(ALLTRIM(STR(loc_nIClis)), 9, "0"))
                    ENDIF
                    loc_lOk = loc_lOk AND loc_nIClis > 0
                ENDIF

                IF loc_lOk
                    loc_tAgora = DATETIME()
                    THIS.IniciarTransacao()
                    IF loc_lExiste
                        loc_lOk = THIS.ExecutarSQL("Update SigCdCli Set rclis = " + EscaparSQL(ALLTRIM(par_cNome)) + ;
                            ", razaos = " + EscaparSQL(ALLTRIM(par_cNome)) + ;
                            ", tpclis = " + FormatarNumeroSQL(loc_nTpClis, 0) + ;
                            ", usuars = " + EscaparSQL(gc_4c_UsuarioLogado) + ;
                            ", dtalts = " + FormatarDataSQL(loc_tAgora) + ;
                            " Where iclis = " + EscaparSQL(loc_cIClis))
                    ELSE
                        loc_lOk = THIS.AbrirEstrutura("SigCdCli", "cursor_4c_NovoCli")
                        IF loc_lOk
                            SELECT cursor_4c_NovoCli
                            APPEND BLANK
                            REPLACE Iclis WITH loc_cIClis, Cpfs WITH loc_cCpf, Usuars WITH gc_4c_UsuarioLogado, ;
                                    TpCads WITH NVL(cursor_4c_GcrAuto.TpCads, 0), Grupos WITH par_cGrupo, ;
                                    DataIncs WITH loc_tAgora, TpClis WITH loc_nTpClis, NClis WITH loc_nIClis, ;
                                    DtAlts WITH loc_tAgora, rclis WITH ALLTRIM(par_cNome), razaos WITH ALLTRIM(par_cNome) ;
                                    IN cursor_4c_NovoCli
                            loc_lOk = THIS.InserirDoCursor("cursor_4c_NovoCli", "SigCdCli")
                            USE IN cursor_4c_NovoCli
                        ENDIF
                    ENDIF
                    loc_lOk = THIS.FinalizarTransacao(loc_lOk)
                    IF loc_lOk
                        loc_cRet = loc_cIClis
                    ELSE
                        MsgErro("Favor reinicializar o processo." + CHR(13) + THIS.this_cMensagemErro, ;
                            "Falha na Conex" + CHR(227) + "o (crSigCdCli)")
                    ENDIF
                ENDIF
                IF USED("cursor_4c_CliAuto")
                    USE IN cursor_4c_CliAuto
                ENDIF
            ENDIF
        ELSE
            IF EOF("cursor_4c_GcrAuto")
                loc_cMsg    = "Grupo de Conta " + ALLTRIM(par_cGrupo) + " Inv" + CHR(225) + "lido ... " + CHR(13) + ;
                    "Contate o Suporte T" + CHR(233) + "cnico."
                loc_cTitulo = "Erro: Cadastro Inconsistente"
            ELSE
                loc_cMsg    = "Configura" + CHR(231) + CHR(227) + "o do Grupo de Conta " + ALLTRIM(par_cGrupo) + ;
                    " Incorreto ... " + CHR(13) + "Contate o Suporte T" + CHR(233) + "cnico."
                loc_cTitulo = "Erro: C" + CHR(243) + "digo de Conta Precisa Ser Autom" + CHR(225) + "tico"
            ENDIF
        ENDIF

        IF USED("cursor_4c_GcrAuto")
            USE IN cursor_4c_GcrAuto
        ENDIF
        IF !EMPTY(loc_cMsg)
            MsgAviso(loc_cMsg, loc_cTitulo)
        ENDIF
        RETURN loc_cRet
    ENDPROC

    *==========================================================================
    * GRAVACAO (inserir / deletar do legado)
    *==========================================================================

    *--------------------------------------------------------------------------
    * GravarLote - Confirmar do legado: INSERIR = Inserir(); ALTERAR =
    * Deletar() + Inserir(). fRecalculaS + Commit no fim, Rollback em falha.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION GravarLote(par_lAlterar)
        LOCAL loc_lOk

        THIS.this_cMensagemErro = ""
        IF EMPTY(THIS.this_cCidChave)
            THIS.this_cCidChave = fUniqueIds()
        ENDIF

        *-- 1) chaves ANTES da transacao: fGerUniqueKey confirma a propria transacao
        loc_lOk = THIS.PrepararChaves()

        IF loc_lOk
            THIS.IniciarTransacao()
            IF par_lAlterar
                loc_lOk = THIS.DeletarCheques(THIS.this_nNumLote)
            ENDIF
            IF loc_lOk
                loc_lOk = THIS.GravarCabecalho(par_lAlterar)
            ENDIF
            IF loc_lOk
                loc_lOk = THIS.GravarCheques()
            ENDIF
            IF loc_lOk
                loc_lOk = fRecalculaS(.T.)
                IF !loc_lOk AND EMPTY(THIS.this_cMensagemErro)
                    THIS.this_cMensagemErro = "Falha no rec" + CHR(225) + "lculo de saldos." + CHR(13) + CapturarErroSQL()
                ENDIF
            ENDIF
            loc_lOk = THIS.FinalizarTransacao(loc_lOk)
        ENDIF

        IF loc_lOk
            THIS.RegistrarAuditoria(IIF(par_lAlterar, "UPDATE", "INSERT"))
        ELSE
            MsgErro("Nao foi possivel completar a alteracao. tente novamente!!" + CHR(13) + ;
                THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o")
            THIS.this_cMensagemErro = ""     && ja exibida - a BusinessBase nao repete
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * PrepararChaves - Nums (cheque existente reaproveita; novo = 'busnum'),
    * NumOs de cada cheque e NOpers/cIdChaves dos lancamentos SigMvCcr
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION PrepararChaves()
        LOCAL loc_lOk, loc_cCur, loc_nTotal, loc_cDia, loc_cNum, loc_nNumOs, loc_nRec

        loc_lOk  = .T.
        loc_cCur = THIS.this_cCursorCheques
        loc_nTotal = 0

        IF USED("cursor_4c_Chaves")
            USE IN cursor_4c_Chaves
        ENDIF
        CREATE CURSOR cursor_4c_Chaves (nRec N(10), Nums C(8), NumOs N(8))

        SELECT (loc_cCur)
        SET ORDER TO
        SCAN
            loc_nTotal = loc_nTotal + EVALUATE(loc_cCur + ".Valors")
            IF !THIS.ExecutarSQL("Select nums From SigChe Where Bancos = " + EscaparSQL(EVALUATE(loc_cCur + ".Bancos")) + ;
                    " And agencias = " + EscaparSQL(EVALUATE(loc_cCur + ".Agencias")) + ;
                    " And ncontas = " + EscaparSQL(EVALUATE(loc_cCur + ".NContas")) + ;
                    " And ncheques = " + EscaparSQL(EVALUATE(loc_cCur + ".NCheques")), "cursor_4c_ChqNum")
                loc_lOk = .F.
                EXIT
            ENDIF
            IF EOF("cursor_4c_ChqNum")
                loc_cNum = TRANSFORM(fGerUniqueKey("busnum"), "@L 99999999")
            ELSE
                loc_cNum = cursor_4c_ChqNum.nums
            ENDIF
            USE IN cursor_4c_ChqNum
            loc_nNumOs = fGerUniqueKey("SigMvCcr")
            loc_nRec   = RECNO(loc_cCur)
            INSERT INTO cursor_4c_Chaves (nRec, Nums, NumOs) VALUES (loc_nRec, loc_cNum, loc_nNumOs)
            IF VAL(loc_cNum) = 0 OR loc_nNumOs = 0
                loc_lOk = .F.
                THIS.this_cMensagemErro = "Falha ao gerar o n" + CHR(250) + "mero do cheque."
                EXIT
            ENDIF
            SELECT (loc_cCur)
        ENDSCAN

        loc_cDia = DTOS(ConverterParaData(THIS.this_tDatas))
        THIS.this_nNOperCarteira = 0
        THIS.this_nNOperJuros    = 0
        IF loc_lOk AND loc_nTotal <> 0
            THIS.this_nNOperCarteira = fGerUniqueKey("SigMvCcr")
            THIS.this_cCidMvCcr1 = loc_cDia + TRANSFORM(fGerUniqueKey(loc_cDia), "@L 999999") + THIS.this_cSigKey
            THIS.this_cCidMvCcr2 = loc_cDia + TRANSFORM(fGerUniqueKey(loc_cDia), "@L 999999") + THIS.this_cSigKey
            loc_lOk = THIS.this_nNOperCarteira > 0
            IF loc_lOk AND THIS.this_nValTJuros <> 0
                THIS.this_nNOperJuros = fGerUniqueKey("SigMvCcr")
                THIS.this_cCidMvCcr3  = loc_cDia + TRANSFORM(fGerUniqueKey(loc_cDia), "@L 999999") + THIS.this_cSigKey
                THIS.this_cCidMvCcr4  = loc_cDia + TRANSFORM(fGerUniqueKey(loc_cDia), "@L 999999") + THIS.this_cSigKey
                loc_lOk = THIS.this_nNOperJuros > 0
            ENDIF
            IF !loc_lOk
                THIS.this_cMensagemErro = "Falha ao gerar o n" + CHR(250) + "mero do lan" + CHR(231) + "amento."
            ENDIF
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * GravarCabecalho - SigCqLcm: INSERIR grava a linha inteira; ALTERAR
    * atualiza os campos do cabecalho (o legado faz Update do crSigCqLcm)
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION GravarCabecalho(par_lAlterar)
        LOCAL loc_lOk
        IF par_lAlterar
            loc_lOk = THIS.ExecutarSQL("Update SigCqLcm Set" + ;
                " datas = " + FormatarDataSQL(THIS.this_tDatas) + ;
                ", codigos = " + EscaparSQL(THIS.this_cCodigos) + ;
                ", operas = " + EscaparSQL(THIS.this_cOperas) + ;
                ", tipos = " + EscaparSQL(THIS.this_cTipos) + ;
                ", moeds = " + EscaparSQL(THIS.this_cMoeds) + ;
                ", cotas = " + FormatarNumeroSQL(THIS.this_nCotas, 4) + ;
                ", valtots = " + FormatarNumeroSQL(THIS.this_nValTots, 2) + ;
                ", valtjuros = " + FormatarNumeroSQL(THIS.this_nValTJuros, 2) + ;
                ", valconvs = " + FormatarNumeroSQL(THIS.this_nValConvs, 2) + ;
                ", grupoos = " + EscaparSQL(THIS.this_cGrupoOs) + ;
                ", contaos = " + EscaparSQL(THIS.this_cContaOs) + ;
                ", grupods = " + EscaparSQL(THIS.this_cGrupoDs) + ;
                ", contads = " + EscaparSQL(THIS.this_cContaDs) + ;
                ", grujuros = " + EscaparSQL(THIS.this_cGruJuros) + ;
                ", conjuros = " + EscaparSQL(THIS.this_cConJuros) + ;
                ", taxcarts = " + FormatarNumeroSQL(THIS.this_nTaxCarts, 2) + ;
                ", taxdias = " + FormatarNumeroSQL(THIS.this_nTaxDias, 4) + ;
                ", taxiofs = " + FormatarNumeroSQL(THIS.this_nTaxIofs, 2) + ;
                " Where numlotes = " + FormatarNumeroSQL(THIS.this_nNumLote, 0))
        ELSE
            loc_lOk = THIS.AbrirEstrutura("SigCqLcm", "cursor_4c_NovoLcm")
            IF loc_lOk
                SELECT cursor_4c_NovoLcm
                APPEND BLANK
                REPLACE numlotes WITH THIS.this_nNumLote, cidchaves WITH THIS.this_cCidChave, ;
                        emps WITH THIS.this_cEmps, usuarios WITH THIS.this_cUsuarios, ;
                        datas WITH THIS.this_tDatas, dtsis WITH THIS.this_tDtSis, dtmovs WITH THIS.this_tDtMovs, ;
                        codigos WITH THIS.this_cCodigos, operas WITH THIS.this_cOperas, tipos WITH THIS.this_cTipos, ;
                        moeds WITH THIS.this_cMoeds, cotas WITH THIS.this_nCotas, ;
                        valtots WITH THIS.this_nValTots, valtjuros WITH THIS.this_nValTJuros, ;
                        valconvs WITH THIS.this_nValConvs, ;
                        grupoos WITH THIS.this_cGrupoOs, contaos WITH THIS.this_cContaOs, ;
                        grupods WITH THIS.this_cGrupoDs, contads WITH THIS.this_cContaDs, ;
                        grujuros WITH THIS.this_cGruJuros, conjuros WITH THIS.this_cConJuros, ;
                        taxcarts WITH THIS.this_nTaxCarts, taxdias WITH THIS.this_nTaxDias, ;
                        taxiofs WITH THIS.this_nTaxIofs, autos WITH .F. ;
                        IN cursor_4c_NovoLcm
                loc_lOk = THIS.InserirDoCursor("cursor_4c_NovoLcm", "SigCqLcm")
                USE IN cursor_4c_NovoLcm
            ENDIF
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * GravarCheques - Inserir do legado (transcrito): SigChe, SigCqChm,
    * SigCcChm por cheque; SigChLcq; par de lancamentos SigMvCcr da carteira
    * e, com juros, o par dos juros.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION GravarCheques()
        LOCAL loc_lOk, loc_cCur, loc_tAtual, loc_nTotJurosAnt, loc_nValJuros, loc_cNum, loc_nNOper
        LOCAL loc_nTotalMov, loc_cObs, loc_cGrClis, loc_cIClis, loc_cMoeChe, loc_nCotChe, loc_lCliente
        LOCAL loc_cVOper, loc_cMoeL, loc_cMoeC, loc_cGrupoOrig, loc_cContaOrig, loc_cGrupoDest, loc_cContaDest
        LOCAL loc_cMoeD, loc_nValD, loc_nCotD, loc_cMoeO, loc_nValO, loc_nCotO, loc_cHist, loc_nJurD
        LOCAL loc_cOpers, loc_cSopers

        loc_lOk    = .T.
        loc_cCur   = THIS.this_cCursorCheques
        loc_tAtual = DATETIME()
        loc_nTotalMov = 0
        loc_cObs   = ""
        loc_cGrClis = ""
        loc_cIClis  = ""
        loc_nNOper  = 0

        *-- Calculo do Total de Juros Antigo (rateio dos juros na saida)
        loc_nTotJurosAnt = 0
        IF THIS.this_cOperas = "E"
            SELECT (loc_cCur)
            SCAN
                loc_nTotJurosAnt = loc_nTotJurosAnt + EVALUATE(loc_cCur + ".ValJuros")
            ENDSCAN
        ENDIF

        IF !THIS.AbrirEstrutura("SigCqChm", "cursor_4c_NovoCqChm") OR ;
           !THIS.AbrirEstrutura("SigCcChm", "cursor_4c_NovoCcChm") OR ;
           !THIS.AbrirEstrutura("SigChe", "cursor_4c_NovoChe")
            RETURN .F.
        ENDIF

        SELECT (loc_cCur)
        SET ORDER TO
        SCAN
            IF THIS.this_cOperas = "E"
                loc_nValJuros = EVALUATE(loc_cCur + ".ValJuros") * THIS.this_nValTJuros / ;
                    IIF(loc_nTotJurosAnt > 0, loc_nTotJurosAnt, 1)
            ELSE
                loc_nValJuros = EVALUATE(loc_cCur + ".ValJuros")
            ENDIF

            SELECT cursor_4c_Chaves
            LOCATE FOR nRec = RECNO(loc_cCur)
            loc_cNum   = cursor_4c_Chaves.Nums
            loc_nNOper = cursor_4c_Chaves.NumOs
            SELECT (loc_cCur)

            *-- cadastro de cheques (SigChe, chave Nums)
            loc_lCliente = (THIS.this_nOptOrdens = 1 AND THIS.this_cOptDevolvidos = "N")
            loc_cGrClis  = IIF(loc_lCliente, THIS.this_cGrupoOs, EVALUATE(loc_cCur + ".Grclis"))
            loc_cIClis   = IIF(loc_lCliente, THIS.this_cContaOs, EVALUATE(loc_cCur + ".Iclis"))
            loc_cMoeChe  = IIF(THIS.this_cOperas = "E", EVALUATE(loc_cCur + ".Moeds"), ;
                IIF(INLIST(EVALUATE(loc_cCur + ".Moeds"), "R  ", "   "), THIS.this_cMoeds, EVALUATE(loc_cCur + ".Moeds")))
            loc_nCotChe  = IIF(THIS.this_cOperas = "E", EVALUATE(loc_cCur + ".Cotas"), THIS.this_nCotas)

            loc_lOk = THIS.GravarChe(loc_cCur, loc_cNum, loc_nNOper, loc_cGrClis, loc_cIClis, loc_cMoeChe, loc_nCotChe)
            IF !loc_lOk
                EXIT
            ENDIF
            REPLACE Grclis WITH loc_cGrClis, Iclis WITH loc_cIClis IN (loc_cCur)

            *-- Lote item (SigCqChm)
            SELECT cursor_4c_NovoCqChm
            ZAP
            APPEND BLANK
            REPLACE DtEnts WITH loc_tAtual, DtSis WITH loc_tAtual, codigos WITH THIS.this_cCodigos, ;
                    nums WITH loc_cNum, numos WITH loc_nNOper, ;
                    tipos WITH IIF(THIS.this_cOperas = "S", "DB", "CR"), usuarios WITH gc_4c_UsuarioLogado, ;
                    numlotes WITH THIS.this_nNumLote, autos WITH .F., Emps WITH go_4c_Sistema.cCodEmpresa, ;
                    moeds WITH THIS.this_cMoedaCheqs, Cotas WITH THIS.this_nCotas, ;
                    valtots WITH THIS.this_nValTots, valconvs WITH THIS.this_nValConvs, ;
                    grupos WITH THIS.this_cGrupoDs, contas WITH THIS.this_cContaDs, ;
                    grclis WITH THIS.this_cGrupoOs, iclis WITH THIS.this_cContaOs, ;
                    gruorigs WITH THIS.this_cGrupoOs, conorigs WITH THIS.this_cContaOs, ;
                    bancos WITH EVALUATE(loc_cCur + ".Bancos"), agencias WITH EVALUATE(loc_cCur + ".Agencias"), ;
                    ncontas WITH EVALUATE(loc_cCur + ".NContas"), ncheques WITH EVALUATE(loc_cCur + ".NCheques"), ;
                    grupot WITH EVALUATE(loc_cCur + ".GrupoT"), contat WITH EVALUATE(loc_cCur + ".ContaT"), ;
                    grucarts WITH THIS.this_cGruCarts, concarts WITH THIS.this_cConCarts, ;
                    cidchaves WITH fUniqueIds() ;
                    IN cursor_4c_NovoCqChm
            loc_lOk = THIS.InserirDoCursor("cursor_4c_NovoCqChm", "SigCqChm")
            IF !loc_lOk
                EXIT
            ENDIF

            *-- Carteira item (SigCcChm)
            SELECT cursor_4c_NovoCcChm
            ZAP
            APPEND BLANK
            REPLACE dtsis WITH loc_tAtual, nums WITH loc_cNum, tipos WITH "", usuarios WITH gc_4c_UsuarioLogado, ;
                    numlotes WITH THIS.this_nNumLote, autos WITH .F., emps WITH go_4c_Sistema.cCodEmpresa, ;
                    moeds WITH THIS.this_cMoeds, cotas WITH THIS.this_nCotas, ;
                    valtots WITH THIS.this_nValTots, valconvs WITH THIS.this_nValConvs, ;
                    bancos WITH EVALUATE(loc_cCur + ".Bancos"), agencias WITH EVALUATE(loc_cCur + ".Agencias"), ;
                    ncontas WITH EVALUATE(loc_cCur + ".NContas"), ncheques WITH EVALUATE(loc_cCur + ".NCheques"), ;
                    obss WITH EVALUATE(loc_cCur + ".Obss"), ;
                    grupot WITH EVALUATE(loc_cCur + ".GrupoT"), contat WITH EVALUATE(loc_cCur + ".ContaT"), ;
                    grclis WITH THIS.this_cGrupoOs, iclis WITH THIS.this_cContaOs, ;
                    Grupos WITH THIS.this_cGrupoDs, Contas WITH THIS.this_cContaDs, ;
                    ValJuros WITH loc_nValJuros, Valors WITH EVALUATE(loc_cCur + ".Valors"), ;
                    numos WITH loc_nNOper, grucarts WITH THIS.this_cGruCarts, concarts WITH THIS.this_cConCarts, ;
                    cIdChaves WITH fUniqueIds() ;
                    IN cursor_4c_NovoCcChm
            IF !ISNULL(THIS.this_tDataTrans)
                REPLACE datatrans WITH THIS.this_tDataTrans IN cursor_4c_NovoCcChm
            ENDIF
            loc_lOk = THIS.InserirDoCursor("cursor_4c_NovoCcChm", "SigCcChm")
            IF !loc_lOk
                EXIT
            ENDIF

            *-- observacoes para o cabecalho do lote
            loc_cObs = loc_cObs + IIF(!EMPTY(ALLTRIM(EVALUATE(loc_cCur + ".Obss"))), ;
                ALLTRIM(EVALUATE(loc_cCur + ".Obss")) + CHR(13), "")
            loc_nTotalMov = loc_nTotalMov + EVALUATE(loc_cCur + ".Valors")
            SELECT (loc_cCur)
        ENDSCAN

        *-- Cabecalho do lote (SigChLcq) - grava depois do laco com o cliente do
        *-- ultimo cheque e as observacoes, como o Update do legado no fim
        IF loc_lOk
            loc_lOk = THIS.AbrirEstrutura("SigChLcq", "cursor_4c_NovoChLcq")
        ENDIF
        IF loc_lOk
            SELECT cursor_4c_NovoChLcq
            APPEND BLANK
            REPLACE numlotes WITH THIS.this_nNumLote, codigos WITH THIS.this_cCodigos, ;
                    Emps WITH go_4c_Sistema.cCodEmpresa, usuarios WITH gc_4c_UsuarioLogado, ;
                    DtEnts WITH loc_tAtual, DtSis WITH loc_tAtual, ;
                    valconvs WITH THIS.this_nValConvs, ValTots WITH THIS.this_nValTots, ;
                    moeds WITH THIS.this_cMoedaCheqs, Cotas WITH THIS.this_nCotas, ;
                    grupos WITH THIS.this_cGrupoDs, contas WITH THIS.this_cContaDs, ;
                    gruorigs WITH THIS.this_cGrupoOs, conorigs WITH THIS.this_cContaOs, ;
                    cNotas WITH 3, grucarts WITH THIS.this_cGruCarts, concarts WITH THIS.this_cConCarts, ;
                    tipos WITH "", grclis WITH loc_cGrClis, iclis WITH loc_cIClis, obs WITH loc_cObs ;
                    IN cursor_4c_NovoChLcq
            loc_lOk = THIS.InserirDoCursor("cursor_4c_NovoChLcq", "SigChLcq")
        ENDIF

        *-- Lancamento - Carteira Cheques (DB = Grupo/Conta Deposito / CR = Origem)
        IF loc_lOk AND loc_nTotalMov <> 0
            loc_cVOper = go_4c_Sistema.cCodEmpresa + ALLTRIM(STR(loc_nNOper, 9))
            loc_cMoeL  = THIS.this_cMoeds
            loc_cMoeC  = THIS.this_cMoedaCheqs
            loc_cGrupoOrig = THIS.this_cGrupoOs
            loc_cContaOrig = THIS.this_cContaOs
            loc_cGrupoDest = THIS.this_cGrupoDs
            loc_cContaDest = THIS.this_cContaDs

            loc_cMoeD = loc_cMoeC
            loc_nValD = loc_nTotalMov
            loc_nCotD = 1
            loc_cMoeO = loc_cMoeC
            loc_nValO = loc_nTotalMov
            loc_nCotO = 1
            IF loc_cGrupoOrig == PADR(loc_cGrClis, LEN(loc_cGrupoOrig)) AND ;
               loc_cContaOrig == PADR(loc_cIClis, LEN(loc_cContaOrig)) AND !(loc_cMoeL == loc_cMoeC)
                loc_cMoeO = loc_cMoeL
                loc_nValO = THIS.this_nValConvs
                loc_nCotO = THIS.this_nCotas
            ENDIF
            IF ((loc_cGrupoDest == PADR(loc_cGrClis, LEN(loc_cGrupoDest)) AND ;
                 loc_cContaDest == PADR(loc_cIClis, LEN(loc_cContaDest))) OR THIS.this_cOperas = "E") AND ;
               !(loc_cMoeL == loc_cMoeC)
                loc_cMoeD = loc_cMoeL
                loc_nValD = THIS.this_nValConvs
                loc_nCotD = THIS.this_nCotas
            ENDIF

            loc_cHist = go_4c_Sistema.cCodEmpresa + "-" + "Cart Cheques : " + ;
                ALLTRIM(STR(THIS.this_nNumLote, 8)) + "-" + THIS.this_cCodigos

            loc_lOk = THIS.GravarMvCcr(THIS.this_nNOperCarteira, loc_cVOper, THIS.this_cCidMvCcr1, loc_cHist, ;
                "CR", "DB", loc_cMoeO, loc_nCotO, loc_nValO, loc_cGrupoOrig, loc_cContaOrig, ;
                loc_cGrupoDest, loc_cContaDest, loc_cMoeD, loc_nCotD, loc_nValD)
            IF loc_lOk
                loc_lOk = THIS.GravarMvCcr(THIS.this_nNOperCarteira, loc_cVOper, THIS.this_cCidMvCcr2, loc_cHist, ;
                    "DB", "CR", loc_cMoeD, loc_nCotD, loc_nValD, loc_cGrupoDest, loc_cContaDest, ;
                    loc_cGrupoOrig, loc_cContaOrig, loc_cMoeO, loc_nCotO, loc_nValO)
            ENDIF

            *-- Lancamento - Juros (somente com Valor Total dos Juros # 0)
            IF loc_lOk AND THIS.this_nValTJuros <> 0
                loc_cGrupoOrig = THIS.this_cGruJuros
                loc_cContaOrig = THIS.this_cConJuros
                IF THIS.this_cOperas = "S" AND THIS.this_cOptDevolvidos <> "S"
                    loc_cGrupoDest = THIS.this_cGrupoOs
                    loc_cContaDest = THIS.this_cContaOs
                ELSE
                    loc_cGrupoDest = THIS.this_cGrupoDs
                    loc_cContaDest = THIS.this_cContaDs
                ENDIF

                loc_cMoeD = loc_cMoeC
                loc_nJurD = THIS.this_nValTJuros
                loc_nCotD = 1
                IF !(loc_cMoeC == loc_cMoeL)
                    loc_cMoeD = loc_cMoeL
                    loc_nJurD = THIS.this_nValTJuros / THIS.this_nCotas
                    loc_nCotD = THIS.this_nCotas
                ENDIF

                loc_cOpers  = IIF(THIS.this_cOperas = "S", "CR", "DB")
                loc_cSopers = IIF(THIS.this_cOperas = "S", "DB", "CR")
                loc_cHist   = go_4c_Sistema.cCodEmpresa + "-Cart Cheques : " + ;
                    ALLTRIM(STR(THIS.this_nNumLote, 8)) + "(-)" + "-" + THIS.this_cCodigos

                loc_lOk = THIS.GravarMvCcr(THIS.this_nNOperJuros, loc_cVOper, THIS.this_cCidMvCcr3, loc_cHist, ;
                    loc_cOpers, loc_cSopers, loc_cMoeC, 1, THIS.this_nValTJuros, loc_cGrupoOrig, loc_cContaOrig, ;
                    loc_cGrupoDest, loc_cContaDest, loc_cMoeD, loc_nCotD, loc_nJurD)
                IF loc_lOk
                    loc_lOk = THIS.GravarMvCcr(THIS.this_nNOperJuros, loc_cVOper, THIS.this_cCidMvCcr4, loc_cHist, ;
                        loc_cSopers, loc_cOpers, loc_cMoeD, loc_nCotD, loc_nJurD, loc_cGrupoDest, loc_cContaDest, ;
                        loc_cGrupoOrig, loc_cContaOrig, loc_cMoeC, 1, THIS.this_nValTJuros)
                ENDIF
            ENDIF
        ENDIF

        IF USED("cursor_4c_NovoCqChm")
            USE IN cursor_4c_NovoCqChm
        ENDIF
        IF USED("cursor_4c_NovoCcChm")
            USE IN cursor_4c_NovoCcChm
        ENDIF
        IF USED("cursor_4c_NovoChe")
            USE IN cursor_4c_NovoChe
        ENDIF
        IF USED("cursor_4c_NovoChLcq")
            USE IN cursor_4c_NovoChLcq
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * GravarChe - SigChe da linha corrente (chave unica Nums): cheque que ja
    * existe recebe a movimentacao nova (UPDATE); cheque novo eh inserido.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION GravarChe(par_cCur, par_cNum, par_nNOper, par_cGrClis, par_cIClis, par_cMoeds, par_nCotas)
        LOCAL loc_lOk, loc_lExiste, loc_tAgora
        loc_tAgora = DATETIME()

        loc_lOk = THIS.ExecutarSQL("Select nums From SigChe Where nums = " + EscaparSQL(par_cNum), "cursor_4c_CheExiste")
        IF !loc_lOk
            RETURN .F.
        ENDIF
        loc_lExiste = !EOF("cursor_4c_CheExiste")
        USE IN cursor_4c_CheExiste

        IF loc_lExiste
            loc_lOk = THIS.ExecutarSQL("Update SigChe Set" + ;
                " agencias = " + EscaparSQL(EVALUATE(par_cCur + ".Agencias")) + ;
                ", bancos = " + EscaparSQL(EVALUATE(par_cCur + ".Bancos")) + ;
                ", ncheques = " + EscaparSQL(EVALUATE(par_cCur + ".NCheques")) + ;
                ", ncontas = " + EscaparSQL(EVALUATE(par_cCur + ".NContas")) + ;
                ", datas = " + FormatarDataSQL(THIS.this_tDtMovs) + ;
                ", emps = " + EscaparSQL(go_4c_Sistema.cCodEmpresa) + ;
                ", grupos = " + EscaparSQL(THIS.this_cGrupoDs) + ;
                ", contas = " + EscaparSQL(THIS.this_cContaDs) + ;
                ", grclis = " + EscaparSQL(par_cGrClis) + ;
                ", iclis = " + EscaparSQL(par_cIClis) + ;
                ", gruorigs = " + EscaparSQL(THIS.this_cGrupoOs) + ;
                ", conorigs = " + EscaparSQL(THIS.this_cContaOs) + ;
                ", numos = " + FormatarNumeroSQL(par_nNOper, 0) + ;
                ", umovs = " + EscaparSQL(THIS.this_cCodigos) + ;
                ", valors = " + FormatarNumeroSQL(EVALUATE(par_cCur + ".Valors"), 2) + ;
                ", vencs = " + FormatarDataSQL(EVALUATE(par_cCur + ".Vencs")) + ;
                ", grupot = " + EscaparSQL(EVALUATE(par_cCur + ".GrupoT")) + ;
                ", contat = " + EscaparSQL(EVALUATE(par_cCur + ".ContaT")) + ;
                ", moeds = " + EscaparSQL(par_cMoeds) + ;
                ", cotas = " + FormatarNumeroSQL(par_nCotas, 4) + ;
                ", grucarts = " + EscaparSQL(THIS.this_cGruCarts) + ;
                ", concarts = " + EscaparSQL(THIS.this_cConCarts) + ;
                ", dtalts = " + FormatarDataSQL(loc_tAgora) + ;
                " Where nums = " + EscaparSQL(par_cNum))
        ELSE
            SELECT cursor_4c_NovoChe
            ZAP
            APPEND BLANK
            REPLACE agencias WITH EVALUATE(par_cCur + ".Agencias"), bancos WITH EVALUATE(par_cCur + ".Bancos"), ;
                    ncheques WITH EVALUATE(par_cCur + ".NCheques"), ncontas WITH EVALUATE(par_cCur + ".NContas"), ;
                    datas WITH THIS.this_tDtMovs, emps WITH go_4c_Sistema.cCodEmpresa, ;
                    grupos WITH THIS.this_cGrupoDs, contas WITH THIS.this_cContaDs, ;
                    grclis WITH par_cGrClis, iclis WITH par_cIClis, ;
                    gruorigs WITH THIS.this_cGrupoOs, conorigs WITH THIS.this_cContaOs, ;
                    numos WITH par_nNOper, nums WITH par_cNum, umovs WITH THIS.this_cCodigos, ;
                    valors WITH EVALUATE(par_cCur + ".Valors"), ;
                    grupot WITH EVALUATE(par_cCur + ".GrupoT"), contat WITH EVALUATE(par_cCur + ".ContaT"), ;
                    moeds WITH par_cMoeds, cotas WITH par_nCotas, ;
                    grucarts WITH THIS.this_cGruCarts, concarts WITH THIS.this_cConCarts, dtalts WITH loc_tAgora ;
                    IN cursor_4c_NovoChe
            IF !EMPTY(EVALUATE(par_cCur + ".Vencs"))
                REPLACE vencs WITH DTOT(EVALUATE(par_cCur + ".Vencs")) IN cursor_4c_NovoChe
            ENDIF
            loc_lOk = THIS.InserirDoCursor("cursor_4c_NovoChe", "SigChe")
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * GravarMvCcr - um lancamento SigMvCcr (Insert Into crSigMvCcr + Replace
    * do legado) e o registro do recalculo de saldo da conta lancada
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION GravarMvCcr(par_nNOper, par_cVOper, par_cCidChave, par_cHist, par_cOpers, par_cSopers, ;
            par_cMoedas, par_nCotacao, par_nValor, par_cGrupos, par_cContas, ;
            par_cSGrupos, par_cSContas, par_cSMoedas, par_nSCotacao, par_nSValor)
        LOCAL loc_lOk, loc_tAgora, loc_cPagos

        loc_lOk = THIS.AbrirEstrutura("SigMvCcr", "cursor_4c_NovoMvCcr")
        IF !loc_lOk
            RETURN .F.
        ENDIF
        loc_tAgora = DATETIME()
        loc_cPagos = IIF(par_nValor = 0, "0", "1")       && Iif(Valors = ValPags,'0','1'), ValPags = 0

        SELECT cursor_4c_NovoMvCcr
        APPEND BLANK
        REPLACE NOpers WITH par_nNOper, VOpers WITH par_cVOper, Emps WITH go_4c_Sistema.cCodEmpresa, ;
                Datas WITH THIS.this_tDatas, usualts WITH gc_4c_UsuarioLogado, datalts WITH loc_tAgora, ;
                Vencs WITH loc_tAgora, hists WITH par_cHist, docus WITH STR(par_nNOper, 7), ;
                opers WITH par_cOpers, sopers WITH par_cSopers, moedas WITH par_cMoedas, ;
                cotacaos WITH par_nCotacao, valors WITH par_nValor, autos WITH .T., ;
                grupos WITH par_cGrupos, contas WITH par_cContas, ;
                sgrupos WITH par_cSGrupos, scontas WITH par_cSContas, smoedas WITH par_cSMoedas, ;
                scotacaos WITH par_nSCotacao, svalors WITH par_nSValor, valpags WITH 0, ;
                cidchaves WITH par_cCidChave, ;
                gruconmoes WITH PADR(par_cGrupos, 10) + PADR(par_cContas, 10) + PADR(par_cMoedas, 3), ;
                Pagos WITH loc_cPagos, ;
                DopoTps WITH SPACE(20) + PADR(par_cOpers, 1) + " " + loc_cPagos ;
                IN cursor_4c_NovoMvCcr
        loc_lOk = THIS.InserirDoCursor("cursor_4c_NovoMvCcr", "SigMvCcr")
        USE IN cursor_4c_NovoMvCcr

        IF loc_lOk
            = fRecalculaS(par_cGrupos, par_cContas, ConverterParaData(THIS.this_tDatas), par_cMoedas)
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * DeletarCheques - Deletar do legado (transcrito): para cada SigCcChm do
    * lote apaga os lancamentos SigMvCcr (registrando o recalculo das duas
    * contas), devolve o SigChe a movimentacao anterior (ou apaga, se era a
    * unica), apaga SigChLcq/SigCqChm do lote e, no fim, o SigCcChm.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION DeletarCheques(par_nNumLote)
        LOCAL loc_lOk, loc_cVOper, loc_cLote

        loc_cLote = FormatarNumeroSQL(par_nNumLote, 0)
        loc_lOk = THIS.ExecutarSQL("Select * From SigCcChm Where numlotes = " + loc_cLote, "cursor_4c_DelChm")
        IF !loc_lOk
            RETURN .F.
        ENDIF

        SELECT cursor_4c_DelChm
        SCAN
            loc_cVOper = cursor_4c_DelChm.emps + ALLTRIM(STR(cursor_4c_DelChm.numos, 9))
            loc_lOk = THIS.ExecutarSQL("Select grupos, contas, datas, moedas, sgrupos, scontas, smoedas" + ;
                " From SigMvCcr Where vopers = " + EscaparSQL(loc_cVOper), "cursor_4c_DelMccr")
            IF !loc_lOk
                EXIT
            ENDIF
            SELECT cursor_4c_DelMccr
            SCAN
                = fRecalculaS(cursor_4c_DelMccr.grupos, cursor_4c_DelMccr.contas, ;
                    ConverterParaData(cursor_4c_DelMccr.datas), cursor_4c_DelMccr.moedas)
                = fRecalculaS(cursor_4c_DelMccr.sgrupos, cursor_4c_DelMccr.scontas, ;
                    ConverterParaData(cursor_4c_DelMccr.datas), cursor_4c_DelMccr.smoedas)
                SELECT cursor_4c_DelMccr
            ENDSCAN
            USE IN cursor_4c_DelMccr

            loc_lOk = THIS.ExecutarSQL("Delete From SigMvCcr Where Vopers = " + EscaparSQL(loc_cVOper))

            *-- Atualizando MOVS no SigChe: volta para a ultima movimentacao anterior
            IF loc_lOk
                loc_lOk = THIS.ExecutarSQL("Select a.grupos, a.contas, b.codigos From SigCcChm a, SigCqLcm b" + ;
                    " Where a.Bancos = " + EscaparSQL(cursor_4c_DelChm.bancos) + ;
                    " And a.agencias = " + EscaparSQL(cursor_4c_DelChm.agencias) + ;
                    " And a.ncontas = " + EscaparSQL(cursor_4c_DelChm.ncontas) + ;
                    " And a.ncheques = " + EscaparSQL(cursor_4c_DelChm.ncheques) + ;
                    " And a.numlotes = b.numlotes And a.numlotes <> " + loc_cLote + ;
                    " Order By a.DtSis Desc", "cursor_4c_DelAnt")
            ENDIF
            IF loc_lOk
                SELECT cursor_4c_DelAnt
                GO TOP
                IF !EOF("cursor_4c_DelAnt")
                    loc_lOk = THIS.ExecutarSQL("Update SigChe Set Umovs = " + EscaparSQL(cursor_4c_DelAnt.codigos) + ;
                        ", Grupos = " + EscaparSQL(cursor_4c_DelAnt.grupos) + ;
                        ", Contas = " + EscaparSQL(cursor_4c_DelAnt.contas) + ;
                        ", DtAlts = " + FormatarDataSQL(DATETIME()) + ;
                        " Where bancos = " + EscaparSQL(cursor_4c_DelChm.bancos) + ;
                        " And agencias = " + EscaparSQL(cursor_4c_DelChm.agencias) + ;
                        " And ncontas = " + EscaparSQL(cursor_4c_DelChm.ncontas) + ;
                        " And ncheques = " + EscaparSQL(cursor_4c_DelChm.ncheques))
                ELSE
                    loc_lOk = THIS.ExecutarSQL("Delete From SigChe Where nums = " + EscaparSQL(cursor_4c_DelChm.nums))
                ENDIF
                USE IN cursor_4c_DelAnt
            ENDIF

            IF loc_lOk
                loc_lOk = THIS.ExecutarSQL("Delete From SigChLcq Where numlotes = " + loc_cLote)
            ENDIF
            IF loc_lOk
                loc_lOk = THIS.ExecutarSQL("Delete From SigCqChm Where numlotes = " + loc_cLote)
            ENDIF
            IF !loc_lOk
                EXIT
            ENDIF
            SELECT cursor_4c_DelChm
        ENDSCAN
        IF USED("cursor_4c_DelChm")
            USE IN cursor_4c_DelChm
        ENDIF

        IF loc_lOk
            loc_lOk = THIS.ExecutarSQL("Delete From SigCcChm Where numlotes = " + loc_cLote)
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *==========================================================================
    * INFRAESTRUTURA
    *==========================================================================

    *-- Executa SQL; em falha guarda a mensagem do SQL Server em this_cMensagemErro
    PROTECTED FUNCTION ExecutarSQL(par_cSQL, par_cAlias)
        LOCAL loc_nRet
        IF VARTYPE(par_cAlias) = "C" AND !EMPTY(par_cAlias)
            IF USED(par_cAlias)
                USE IN (par_cAlias)
            ENDIF
            loc_nRet = SQLEXEC(gnConnHandle, par_cSQL, par_cAlias)
        ELSE
            loc_nRet = SQLEXEC(gnConnHandle, par_cSQL)
        ENDIF
        IF loc_nRet < 1
            THIS.this_cMensagemErro = CapturarErroSQL()
        ENDIF
        RETURN (loc_nRet >= 1)
    ENDFUNC

    *-- Cursor vazio com a estrutura da tabela (o AddCursor ... where 1=0 do legado)
    PROTECTED FUNCTION AbrirEstrutura(par_cTabela, par_cAlias)
        RETURN THIS.ExecutarSQL("Select * From " + par_cTabela + " Where 1=0", par_cAlias)
    ENDFUNC

    *--------------------------------------------------------------------------
    * InserirDoCursor - INSERT com TODAS as colunas da linha corrente do cursor
    * (o legado grava o registro inteiro: colunas fora da tela vao em branco,
    * e as NOT NULL nunca ficam de fora - regra #22)
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION InserirDoCursor(par_cAlias, par_cTabela)
        LOCAL loc_aCampos[1], loc_nCampos, loc_nI, loc_cCols, loc_cVals, loc_uValor, loc_cTipo, loc_cValor

        loc_nCampos = AFIELDS(loc_aCampos, par_cAlias)
        loc_cCols = ""
        loc_cVals = ""
        FOR loc_nI = 1 TO loc_nCampos
            loc_cTipo = loc_aCampos[loc_nI, 2]
            IF INLIST(loc_cTipo, "G", "W", "Q")
                LOOP        && image/blob: fica NULL
            ENDIF
            loc_uValor = EVALUATE(par_cAlias + "." + loc_aCampos[loc_nI, 1])
            DO CASE
                CASE ISNULL(loc_uValor)
                    loc_cValor = "NULL"
                CASE INLIST(loc_cTipo, "C", "V", "M")
                    loc_cValor = EscaparSQL(loc_uValor)
                CASE INLIST(loc_cTipo, "N", "F", "Y", "B", "I")
                    loc_cValor = FormatarNumeroSQL(loc_uValor, loc_aCampos[loc_nI, 4])
                CASE loc_cTipo = "L"
                    loc_cValor = IIF(loc_uValor, "1", "0")
                CASE INLIST(loc_cTipo, "D", "T")
                    loc_cValor = FormatarDataSQL(loc_uValor)
                OTHERWISE
                    loc_cValor = "NULL"
            ENDCASE
            loc_cCols = loc_cCols + IIF(EMPTY(loc_cCols), "", ", ") + loc_aCampos[loc_nI, 1]
            loc_cVals = loc_cVals + IIF(EMPTY(loc_cVals), "", ", ") + loc_cValor
        ENDFOR

        RETURN THIS.ExecutarSQL("Insert Into " + par_cTabela + " (" + loc_cCols + ") Values (" + loc_cVals + ")")
    ENDFUNC

    *-- Transacao manual (o legado: Update dos cursores + Commit/RollBack)
    PROTECTED FUNCTION IniciarTransacao()
        THIS.this_nModoTransacao = SQLGETPROP(gnConnHandle, "Transactions")
        IF THIS.this_nModoTransacao <> 2
            = SQLSETPROP(gnConnHandle, "Transactions", 2)
        ENDIF
        RETURN .T.
    ENDFUNC

    PROTECTED FUNCTION FinalizarTransacao(par_lConfirmar)
        LOCAL loc_lOk
        loc_lOk = par_lConfirmar
        IF par_lConfirmar
            loc_lOk = (SQLCOMMIT(gnConnHandle) > 0)
            IF !loc_lOk
                THIS.this_cMensagemErro = CapturarErroSQL()
                = SQLROLLBACK(gnConnHandle)
            ENDIF
        ELSE
            = SQLROLLBACK(gnConnHandle)
        ENDIF
        IF THIS.this_nModoTransacao <> 2
            = SQLSETPROP(gnConnHandle, "Transactions", THIS.this_nModoTransacao)
        ENDIF
        RETURN loc_lOk
    ENDFUNC

ENDDEFINE
