*==============================================================================
* SIGCCUSCBO.prg - Business Object para Rateio de Centro de Custo do Titulo
* Herda de: BusinessBase
* Form original: SIGCCUSC.SCX ("Centros de Custo")
* Tipo: OPERACIONAL - dialogo modal chamado pelo form de Titulos a Pagar/
*       Receber (Cstitulos) para ratear o valor do titulo entre Grupo/Conta
*       de centro de custo. Nao e um cadastro CRUD proprio: as linhas do
*       rateio vivem num cursor de grade (TmpcCust no legado), LIDAS de
*       SigMvCcr (ou SigMvCpv quando RealPrevs = 2).
*
* SOMENTE LEITURA: este BO consulta o rateio e calcula os totais do rodape;
* quem o PERSISTE e o form de titulos que abre o dialogo. Ver o bloco de
* comentario no fim do arquivo, logo antes do ENDDEFINE, para a prova no dump
* e o porque de Inserir/Atualizar/ExecutarExclusao nao serem sobrescritos.
*==============================================================================
DEFINE CLASS SIGCCUSCBO AS BusinessBase

    *-- Contexto do titulo (Cstitulos) que abriu o dialogo
    this_cEmpDopNcs    = ""   && Chave do titulo pai (EmpDopNcs = Emps+Dopcs+Opers+Numcs)
    this_nNumcs        = 0    && Numero do titulo (Nume = Cstitulos.numcs)
    this_cOpers        = ""   && Tipo do titulo: "C" (credito/receber) ou "D" (debito/pagar)
    this_cEmps         = ""   && Empresa do titulo (LcEmp = Cstitulos.Emps)
    this_cGrupos       = ""   && Grupo da conta do titulo (LcGrupo = Cstitulos.Sgrupos)
    this_cContas       = ""   && Conta do titulo (LcConta = Cstitulos.Scontas)
    this_cGrpCad3s     = ""   && Grupo cadastrado alternativo (crSIGOPOPE.grpcad3s)
    this_nRealPrevs    = 0    && Flag crSIGOPOPE.RealPrevs (2 = SigMvCpv / outro = SigMvCcr)
    this_cOperacaoCod  = ""   && crSIGOPOPE.opers char(2) - "CR" escolhe o par de transito a PAGAR
    this_nValPrev      = 1    && crSIGOPOPE.valprev - 1 = grade exibe a coluna "Valor Previsto".
    *-- Default 1 (layout completo): a coluna so e removida quando se sabe
    *-- POSITIVAMENTE que a operacao nao usa valor previsto (CarregarOperacao).

    *-- Grupo/Conta de transito, lidos de SigCdPam conforme o tipo do titulo
    this_cGrupoTran    = ""   && GrupoPags (Opers="CR") ou GrupoRecs de SigCdPam
    this_cContaTran    = ""   && ContaPags (Opers="CR") ou ContaRecs de SigCdPam
    this_cTipoLanc     = ""   && "D"/"C" calculado - oposto de this_cOpers (LcOper)

    *-- Totais e descricao exibidos no rodape do dialogo (reflexo da grade)
    this_cDescricaoGrupo = ""  && Descricao do grupo da linha corrente (Get_Desc)
    this_cObservacao      = "" && Observacao da linha corrente (Get_Obs)
    this_nTotal           = 0  && Soma de Valors das linhas validas (Get_Total)
    this_nTotalPrevisto   = 0  && Soma de Valprev das linhas validas (Get_TotPrev)

    *-- Linha de rateio (centro de custo) em edicao - corresponde a UM registro
    *-- de SigMvCcr (ou SigMvCpv quando this_nRealPrevs = 2), nao ao titulo pai
    this_cCidChaves      = ""  && PK (cidchaves) da linha corrente, lida do banco por CarregarRateio/CarregarDoCursor
    this_cLinGrupos      = ""  && Grupo do centro de custo da linha (TmpcCust.Grupos)
    this_cLinContas      = ""  && Conta do centro de custo da linha (TmpcCust.Contas)
    this_cLinDescConta   = ""  && Descricao da conta, somente exibicao (Get_Desc / Column3)
    this_nLinValor       = 0   && Valor rateado da linha (TmpcCust.Valors)
    this_nLinValorPrev   = 0   && Valor previsto rateado da linha (TmpcCust.Valprev)
    this_cLinObs         = ""  && Observacao da linha (TmpcCust.Obss / coluna hists)
    this_cDopcs          = ""  && Codigo do documento do titulo (extraido de this_cEmpDopNcs)

    *--------------------------------------------------------------------------
    * INIT - Define a tabela principal de consulta e a chave do rateio
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT("SigMvCcr")

        * A chave real do legado e composta - Emps + Dopcs + Opers + Tipos +
        * Str(Numcs,6) + Grupos + Contas (tag EmpDopOpc). this_cCampoChave
        * guarda o campo inicial dessa composicao; ObterChavePrimaria()
        * (Fase 2) monta a chave completa a partir das properties acima.
        THIS.this_cCampoChave = "Dopcs"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDados - Limpa so a LINHA de rateio em edicao (Grupo/Conta/Valor/
    * Valprev/Obs). O contexto do titulo (this_cEmps/this_cGrupos/this_nNumcs/
    * this_cEmpDopNcs/...) e definido uma unica vez quando o dialogo abre e
    * permanece o mesmo para todas as linhas da grade.
    *--------------------------------------------------------------------------
    PROCEDURE LimparDados()
        DODEFAULT()

        THIS.this_cCidChaves    = ""
        THIS.this_cLinGrupos    = ""
        THIS.this_cLinContas    = ""
        THIS.this_cLinDescConta = ""
        THIS.this_nLinValor     = 0
        THIS.this_nLinValorPrev = 0
        THIS.this_cLinObs       = ""
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarValoresPadrao - Hook chamado por NovoRegistro(). Deriva o
    * codigo do documento do titulo (Dopcs) a partir de this_cEmpDopNcs quando
    * ainda nao foi definido - a chave real EmpDopNcs e Emps(3)+Dopcs(20)+
    * Str(Numcs,6) = 29 posicoes (char(29) no schema).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarValoresPadrao()
        IF EMPTY(ALLTRIM(NVL(THIS.this_cDopcs, ""))) AND !EMPTY(ALLTRIM(NVL(THIS.this_cEmpDopNcs, "")))
            THIS.this_cDopcs = SUBSTR(PADR(THIS.this_cEmpDopNcs, 29), 4, 20)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDados - Validacoes minimas de consistencia da linha de rateio.
    * A validacao de acesso/existencia de Grupo e Conta (fAcessoContab/
    * fAcessoContas no legado) e responsabilidade do Form (lookup da celula
    * da grade) - aqui so garantimos que a linha tem o minimo para ser uma
    * linha de rateio legivel (Grupo, Conta e ao menos um dos valores).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDados()
        IF EMPTY(ALLTRIM(NVL(THIS.this_cLinGrupos, "")))
            THIS.this_cMensagemErro = "Informe o Grupo do centro de custo."
            RETURN .F.
        ENDIF

        IF EMPTY(ALLTRIM(NVL(THIS.this_cLinContas, "")))
            THIS.this_cMensagemErro = "Informe a Conta do centro de custo."
            RETURN .F.
        ENDIF

        IF NVL(THIS.this_nLinValor, 0) = 0 AND NVL(THIS.this_nLinValorPrev, 0) = 0
            THIS.this_cMensagemErro = "Informe o Valor ou o Valor Previsto do rateio."
            RETURN .F.
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Carrega uma linha de SigMvCcr/SigMvCpv (ja selecionada
    * na grade) para as properties do BO, que alimentam a descricao e os totais
    * exibidos no rodape do dialogo.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        IF VARTYPE(par_cAliasCursor) != "C" OR !USED(par_cAliasCursor)
            RETURN .F.
        ENDIF

        SELECT (par_cAliasCursor)

        THIS.this_cCidChaves    = TratarNulo(cidchaves, "")
        THIS.this_cEmps         = TratarNulo(emps, "")
        THIS.this_cLinGrupos    = TratarNulo(grupos, "")
        THIS.this_cLinContas    = TratarNulo(contas, "")
        THIS.this_nLinValor     = TratarNulo(valors, 0)
        THIS.this_nLinValorPrev = TratarNulo(valprev, 0)
        THIS.this_cLinObs       = TratarNulo(hists, "")
        THIS.this_cOpers        = TratarNulo(sopers, "")
        THIS.this_cTipoLanc     = TratarNulo(opers, "")
        THIS.this_nNumcs        = TratarNulo(numcs, 0)
        THIS.this_cEmpDopNcs    = TratarNulo(empdopncs, "")
        THIS.this_cDopcs        = TratarNulo(dopcs, "")

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ResolverDopcs - Devolve o codigo do documento do titulo (Dopcs). No
    * legado era o global _Dopc; aqui vem de this_cDopcs ou e extraido de
    * this_cEmpDopNcs, que e POSICIONAL: Emps(3) + Dopcs(20) + Str(Numcs,6) =
    * char(29). Por isso o SUBSTR usa PADR(...,29) antes de cortar (regra #42).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ResolverDopcs()
        LOCAL loc_cDopcs

        loc_cDopcs = ALLTRIM(NVL(THIS.this_cDopcs, ""))

        IF EMPTY(loc_cDopcs) AND !EMPTY(ALLTRIM(NVL(THIS.this_cEmpDopNcs, "")))
            loc_cDopcs = ALLTRIM(SUBSTR(PADR(THIS.this_cEmpDopNcs, 29), 4, 20))
            THIS.this_cDopcs = loc_cDopcs
        ENDIF

        RETURN loc_cDopcs
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarOperacao - Le o registro de SIGOPOPE do documento do titulo. No
    * legado esse registro chegava pronto no cursor compartilhado crSIGOPOPE,
    * pre-carregado pelo form de Titulos na mesma DataSession; aqui a leitura e
    * explicita (PILAR 3). Preenche:
    *   this_cOperacaoCod -> opers     ("CR" decide o par Grupo/Conta de transito)
    *   this_nValPrev     -> valprev   (1 = grade exibe a coluna Valor Previsto)
    *   this_nRealPrevs   -> realprevs (2 = o rateio vive em SigMvCpv)
    *   this_cGrpCad3s    -> grpcad3s
    * Os dois ultimos so sao preenchidos quando o chamador NAO os informou - o
    * contexto passado explicitamente pelo form pai tem precedencia.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarOperacao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro, loc_cDopcs

        loc_cDopcs = THIS.ResolverDopcs()

        IF EMPTY(loc_cDopcs)
            THIS.this_cMensagemErro = "Documento do t" + CHR(237) + "tulo n" + CHR(227) + "o informado."
            RETURN .F.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_OpeTmp")
                USE IN cursor_4c_OpeTmp
            ENDIF

            loc_cSQL = "SELECT opers, valprev, realprevs, grpcad3s" + ;
                " FROM SIGOPOPE" + ;
                " WHERE dopes = " + EscaparSQL(loc_cDopcs)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_OpeTmp")

            IF loc_nResultado >= 0 AND USED("cursor_4c_OpeTmp")
                SELECT cursor_4c_OpeTmp

                IF RECCOUNT("cursor_4c_OpeTmp") > 0
                    GO TOP

                    THIS.this_cOperacaoCod = ALLTRIM(TratarNulo(cursor_4c_OpeTmp.opers, ""))
                    THIS.this_nValPrev     = TratarNulo(cursor_4c_OpeTmp.valprev, 1)

                    IF NVL(THIS.this_nRealPrevs, 0) = 0
                        THIS.this_nRealPrevs = TratarNulo(cursor_4c_OpeTmp.realprevs, 0)
                    ENDIF

                    IF EMPTY(ALLTRIM(NVL(THIS.this_cGrpCad3s, "")))
                        THIS.this_cGrpCad3s = ALLTRIM(TratarNulo(cursor_4c_OpeTmp.grpcad3s, ""))
                    ENDIF

                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o [" + loc_cDopcs + ;
                        "] n" + CHR(227) + "o cadastrada."
                ENDIF
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao ler a opera" + CHR(231) + CHR(227) + "o do t" + CHR(237) + "tulo:" + ;
                    CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

            IF USED("cursor_4c_OpeTmp")
                USE IN cursor_4c_OpeTmp
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Ler Opera" + CHR(231) + CHR(227) + "o")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ResolverTransito - Le o par Grupo/Conta de TRANSITO em SigCdPam, que o
    * legado lia do cursor crSigCdPam:
    *     If crSIGOPOPE.Opers = [CR]
    *         GrupoTran = crSigCdPam.GrupoPags / ContaTran = crSigCdPam.ContaPags
    *     Else
    *         GrupoTran = crSigCdPam.GrupoRecs / ContaTran = crSigCdPam.ContaRecs
    *     EndIf
    * SigCdPam e tabela de parametros de UMA LINHA - NUNCA filtrar por empresa
    * (nao existe coluna de empresa nela).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ResolverTransito()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro, loc_lPagar

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_PamTmp")
                USE IN cursor_4c_PamTmp
            ENDIF

            loc_cSQL = "SELECT grupopags, contapags, gruporecs, contarecs FROM SigCdPam"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_PamTmp")

            IF loc_nResultado >= 0 AND USED("cursor_4c_PamTmp")
                SELECT cursor_4c_PamTmp

                IF RECCOUNT("cursor_4c_PamTmp") > 0
                    GO TOP

                    loc_lPagar = (UPPER(ALLTRIM(NVL(THIS.this_cOperacaoCod, ""))) == "CR")

                    IF loc_lPagar
                        THIS.this_cGrupoTran = ALLTRIM(TratarNulo(cursor_4c_PamTmp.grupopags, ""))
                        THIS.this_cContaTran = ALLTRIM(TratarNulo(cursor_4c_PamTmp.contapags, ""))
                    ELSE
                        THIS.this_cGrupoTran = ALLTRIM(TratarNulo(cursor_4c_PamTmp.gruporecs, ""))
                        THIS.this_cContaTran = ALLTRIM(TratarNulo(cursor_4c_PamTmp.contarecs, ""))
                    ENDIF

                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Par" + CHR(226) + "metros do sistema (SigCdPam) n" + ;
                        CHR(227) + "o encontrados."
                ENDIF
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao ler os par" + CHR(226) + "metros do sistema:" + CHR(13) + ;
                    THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

            IF USED("cursor_4c_PamTmp")
                USE IN cursor_4c_PamTmp
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Ler Par" + CHR(226) + "metros")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarDescricaoGrupo - Descricao do grupo de centro de custo (SigCdGcr).
    * Substitui a parte de RESOLUCAO DE DESCRICAO de fAcessoContab(Usuar,'C',...)
    * do legado - a parte de ACESSO do usuario nao foi portada (padrao ja
    * adotado em CRCBO.BuscarDescricaoGrupo).
    *--------------------------------------------------------------------------
    PROCEDURE BuscarDescricaoGrupo(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_cDescricao, loc_oErro
        loc_cDescricao = ""

        TRY
            IF !EMPTY(ALLTRIM(NVL(par_cCodigo, ""))) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_BuscaGcr")
                    USE IN cursor_4c_BuscaGcr
                ENDIF

                loc_cSQL = "SELECT descrs FROM SigCdGcr WHERE codigos = " + ;
                    EscaparSQL(ALLTRIM(par_cCodigo))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGcr")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaGcr")
                    IF !EOF("cursor_4c_BuscaGcr")
                        loc_cDescricao = ALLTRIM(cursor_4c_BuscaGcr.descrs)
                    ENDIF
                ENDIF

                IF USED("cursor_4c_BuscaGcr")
                    USE IN cursor_4c_BuscaGcr
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cDescricao = ""
        ENDTRY

        RETURN loc_cDescricao
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarDescricaoConta - Nome/Razao da conta (SigCdCli.rclis) pelo codigo
    * (iclis). Substitui a parte de RESOLUCAO DE DESCRICAO de
    * fAcessoContas(Usuar,lcGrupo,'C',...) do legado - a parte de ACESSO do
    * usuario e o filtro por Grupo nao foram portados (o legado so usava o
    * Grupo para a checagem de acesso, nao para restringir o universo de
    * contas).
    *--------------------------------------------------------------------------
    PROCEDURE BuscarDescricaoConta(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_cDescricao, loc_oErro
        loc_cDescricao = ""

        TRY
            IF !EMPTY(ALLTRIM(NVL(par_cCodigo, ""))) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_BuscaCli")
                    USE IN cursor_4c_BuscaCli
                ENDIF

                loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + ;
                    EscaparSQL(ALLTRIM(par_cCodigo))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCli")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaCli")
                    IF !EOF("cursor_4c_BuscaCli")
                        loc_cDescricao = ALLTRIM(cursor_4c_BuscaCli.rclis)
                    ENDIF
                ENDIF

                IF USED("cursor_4c_BuscaCli")
                    USE IN cursor_4c_BuscaCli
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cDescricao = ""
        ENDTRY

        RETURN loc_cDescricao
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarCodigoGrupoPorDescricao - Resolve o codigo (codigos) do grupo de
    * centro de custo a partir da descricao (descrs) digitada - sentido
    * RECIPROCO do lookup de grupo. Substitui a parte de RESOLUCAO DE
    * DESCRICAO de fAcessoContab(Usuar,'D',...) do legado.
    *--------------------------------------------------------------------------
    PROCEDURE BuscarCodigoGrupoPorDescricao(par_cDescricao)
        LOCAL loc_cSQL, loc_nResultado, loc_cCodigo, loc_oErro
        loc_cCodigo = ""

        TRY
            IF !EMPTY(ALLTRIM(NVL(par_cDescricao, ""))) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_BuscaGcr")
                    USE IN cursor_4c_BuscaGcr
                ENDIF

                loc_cSQL = "SELECT codigos FROM SigCdGcr WHERE descrs = " + ;
                    EscaparSQL(ALLTRIM(par_cDescricao))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGcr")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaGcr")
                    IF !EOF("cursor_4c_BuscaGcr")
                        loc_cCodigo = ALLTRIM(cursor_4c_BuscaGcr.codigos)
                    ENDIF
                ENDIF

                IF USED("cursor_4c_BuscaGcr")
                    USE IN cursor_4c_BuscaGcr
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cCodigo = ""
        ENDTRY

        RETURN loc_cCodigo
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarCodigoContaPorDescricao - Resolve o codigo (iclis) a partir do
    * nome/razao (rclis) digitado - sentido RECIPROCO do lookup de conta.
    * Substitui a parte de RESOLUCAO DE DESCRICAO de
    * fAcessoContas(Usuar,lcGrupo,'D',...) do legado.
    *--------------------------------------------------------------------------
    PROCEDURE BuscarCodigoContaPorDescricao(par_cDescricao)
        LOCAL loc_cSQL, loc_nResultado, loc_cCodigo, loc_oErro
        loc_cCodigo = ""

        TRY
            IF !EMPTY(ALLTRIM(NVL(par_cDescricao, ""))) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_BuscaCli")
                    USE IN cursor_4c_BuscaCli
                ENDIF

                loc_cSQL = "SELECT iclis FROM SigCdCli WHERE rclis = " + ;
                    EscaparSQL(ALLTRIM(par_cDescricao))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCli")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaCli")
                    IF !EOF("cursor_4c_BuscaCli")
                        loc_cCodigo = ALLTRIM(cursor_4c_BuscaCli.iclis)
                    ENDIF
                ENDIF

                IF USED("cursor_4c_BuscaCli")
                    USE IN cursor_4c_BuscaCli
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cCodigo = ""
        ENDTRY

        RETURN loc_cCodigo
    ENDPROC

    *--------------------------------------------------------------------------
    * EsvaziarGrade - Limpa o cursor da grade PRESERVANDO estrutura e binding do
    * Grid (Zap In <cursor> do legado). Fechar e recriar o alias derrubaria
    * RecordSource/ControlSource e a grade ficaria vazia para sempre.
    * SET SAFETY e escopado por data session: com SAFETY ON o ZAP abre o dialogo
    * "Are you sure?" e CONGELA a tela - por isso o guard.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE EsvaziarGrade(par_cAlias)
        LOCAL loc_cSafety

        IF VARTYPE(par_cAlias) != "C" OR !USED(par_cAlias)
            RETURN .F.
        ENDIF

        loc_cSafety = SET("SAFETY")
        SET SAFETY OFF

        SELECT (par_cAlias)
        ZAP

        IF loc_cSafety = "ON"
            SET SAFETY ON
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CalcularTotais - FONTE UNICA dos totais do rodape. Transcricao do legado
    * (Gradcusto.AfterRowColChange):
    *     Posic = Recno('TmpcCust')
    *     Sum Valors  to Totals  For ( !IsEmpty(Grupos) and !IsEmpty(Contas) )
    *     Sum Valprev to Totprev For ( !IsEmpty(Grupos) and !IsEmpty(Contas) )
    *     Go Posic
    * O criterio "Grupo E Conta preenchidos" EXCLUI as linhas em branco - nao e
    * o mesmo que somar tudo. O RECNO() e reposto porque SUM move o ponteiro.
    *--------------------------------------------------------------------------
    PROCEDURE CalcularTotais(par_cAliasGrade)
        LOCAL loc_cAlias, loc_nPosic, loc_nTotal, loc_nTotalPrev

        loc_cAlias = IIF(VARTYPE(par_cAliasGrade) = "C" AND !EMPTY(par_cAliasGrade), ;
            ALLTRIM(par_cAliasGrade), "cursor_4c_Dados")

        THIS.this_nTotal         = 0
        THIS.this_nTotalPrevisto = 0

        IF !USED(loc_cAlias)
            RETURN .F.
        ENDIF

        SELECT (loc_cAlias)

        loc_nPosic     = RECNO()
        loc_nTotal     = 0
        loc_nTotalPrev = 0

        SUM Valors  TO loc_nTotal     FOR !EMPTY(Grupos) AND !EMPTY(Contas)
        SUM Valprev TO loc_nTotalPrev FOR !EMPTY(Grupos) AND !EMPTY(Contas)

        IF RECCOUNT(loc_cAlias) > 0
            IF loc_nPosic > 0 AND loc_nPosic <= RECCOUNT(loc_cAlias)
                GO loc_nPosic
            ELSE
                GO TOP
            ENDIF
        ENDIF

        THIS.this_nTotal         = NVL(loc_nTotal, 0)
        THIS.this_nTotalPrevisto = NVL(loc_nTotalPrev, 0)

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarRateio - Popula o cursor da grade com as linhas de rateio do
    * titulo. Transcricao do Init legado (SIGCCUSC.SCX):
    *
    *   LcOper = Iif(Oper=[C],[D],[C])                     && contrapartida
    *   If LcGrupo=GrupoTran and LcConta=ContaTran         && guarda do transito
    *       CursorQuery(Iif(RealPrevs=2,'SigMvCpv','SigMvCcr'),'CrMccr','EmpDopNcs',lcEDNc)
    *       Index On Emps+Dopcs+Opers+Tipos+Str(Numcs,6)+Grupos+Contas Tag EmpDopOpc
    *       Seek LcEmp+_Dopc+LcOper+[C]+Str(Nume,6)
    *       Scan While Emps+Dopcs+Opers+Tipos+Str(Numcs,6) = <mesma chave>
    *           If Sgrupos=GrupoTran and Scontas=ContaTran
    *               ... m.Notitulos = m.Numcs / m.Obss = m.Hist2s
    *               ... m.Rclis = crSigCdCli.Rclis  (requery por m.Contas)
    *           Endif
    *       EndScan
    *   EndIf
    *
    * O Seek + Scan While sobre a chave POSICIONAL de 31 posicoes (Emps(3) +
    * Dopcs(20) + Opers(1) + Tipos(1) + Str(Numcs,6)) virou igualdade coluna a
    * coluna no WHERE - equivalente e imune ao erro de padding da regra #42; o
    * ORDER BY reproduz a ordem do indice EmpDopOpc.
    *
    * DIVERGENCIA DELIBERADA, documentada: no legado o
    * "Insert Into TmpcCust From MemVar" esta FORA do If Sgrupos/Scontas, logo
    * uma linha que nao casa o transito seria inserida com o conteudo de MemVar
    * da linha ANTERIOR (e, na primeira iteracao, com variaveis inexistentes).
    * Aqui o par Sgrupos/Scontas entra no WHERE: a grade recebe exatamente as
    * linhas que o legado scatterava, sem a duplicata acidental.
    *
    * A grade e SEMPRE esvaziada antes - inclusive quando o rateio nao se
    * aplica, porque o legado cria TmpcCust vazio e so o preenche dentro da
    * guarda do transito.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarRateio(par_cAliasGrade)
        LOCAL loc_cAlias, loc_cTabela, loc_cDopcs, loc_cSQL, loc_nResultado, ;
              loc_lSucesso, loc_oErro

        loc_cAlias = IIF(VARTYPE(par_cAliasGrade) = "C" AND !EMPTY(par_cAliasGrade), ;
            ALLTRIM(par_cAliasGrade), "cursor_4c_Dados")

        IF !USED(loc_cAlias)
            THIS.this_cMensagemErro = "Cursor da grade [" + loc_cAlias + "] n" + CHR(227) + ;
                "o est" + CHR(225) + " aberto."
            RETURN .F.
        ENDIF

        THIS.EsvaziarGrade(loc_cAlias)
        THIS.CalcularTotais(loc_cAlias)

        * Legado: LcOper = Iif(Oper=[C],[D],[C]) - o lancamento do rateio e a
        * CONTRAPARTIDA do titulo, nunca o mesmo sinal.
        THIS.this_cTipoLanc = IIF(UPPER(ALLTRIM(NVL(THIS.this_cOpers, ""))) == "C", "D", "C")

        IF !THIS.ResolverTransito()
            RETURN .F.
        ENDIF

        * Guarda do legado - fora do par de transito a grade fica vazia DE
        * PROPOSITO (If LcGrupo=GrupoTran and LcConta=ContaTran).
        IF ALLTRIM(NVL(THIS.this_cGrupos, "")) != ALLTRIM(NVL(THIS.this_cGrupoTran, "")) OR ;
           ALLTRIM(NVL(THIS.this_cContas, "")) != ALLTRIM(NVL(THIS.this_cContaTran, ""))
            RETURN .T.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        loc_cDopcs   = THIS.ResolverDopcs()
        loc_cTabela  = IIF(NVL(THIS.this_nRealPrevs, 0) = 2, "SigMvCpv", "SigMvCcr")
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_RateioTmp")
                USE IN cursor_4c_RateioTmp
            ENDIF

            * Os alias AS casam os nomes do CREATE CURSOR da grade - o
            * APPEND FROM DBF() pareia os campos por NOME.
            * ISNULL em hist2s/rclis: as duas aceitam NULL no banco e os campos
            * do cursor da grade NAO - APPEND recusaria o registro com .NULL.
            loc_cSQL = "SELECT a.cidchaves AS CidChaves, a.grupos AS Grupos," + ;
                " a.contas AS Contas, ISNULL(b.rclis, '') AS Rclis," + ;
                " a.valprev AS Valprev, a.valors AS Valors," + ;
                " LEFT(ISNULL(a.hist2s, ''), 40) AS Obss," + ;
                " a.dopcs AS Dopcs, a.emps AS Emps, a.moedas AS Moedas," + ;
                " a.cotacaos AS Cotacaos, a.numcs AS Notitulos" + ;
                " FROM " + loc_cTabela + " a" + ;
                " LEFT JOIN SigCdCli b ON RTRIM(b.iclis) = RTRIM(a.contas)" + ;
                " WHERE a.empdopncs = " + EscaparSQL(ALLTRIM(NVL(THIS.this_cEmpDopNcs, ""))) + ;
                " AND a.emps = " + EscaparSQL(ALLTRIM(NVL(THIS.this_cEmps, ""))) + ;
                " AND a.dopcs = " + EscaparSQL(loc_cDopcs) + ;
                " AND a.opers = " + EscaparSQL(THIS.this_cTipoLanc) + ;
                " AND a.tipos = " + EscaparSQL("C") + ;
                " AND a.numcs = " + FormatarNumeroSQL(NVL(THIS.this_nNumcs, 0), 0) + ;
                " AND a.sgrupos = " + EscaparSQL(ALLTRIM(NVL(THIS.this_cGrupoTran, ""))) + ;
                " AND a.scontas = " + EscaparSQL(ALLTRIM(NVL(THIS.this_cContaTran, ""))) + ;
                " ORDER BY a.emps, a.dopcs, a.opers, a.tipos, a.numcs, a.grupos, a.contas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_RateioTmp")

            IF loc_nResultado >= 0 AND USED("cursor_4c_RateioTmp")
                SELECT (loc_cAlias)
                APPEND FROM DBF("cursor_4c_RateioTmp")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao carregar o rateio de centro de custo:" + CHR(13) + ;
                    THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

            IF USED("cursor_4c_RateioTmp")
                USE IN cursor_4c_RateioTmp
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Rateio")
            loc_lSucesso = .F.
        ENDTRY

        IF loc_lSucesso
            SELECT (loc_cAlias)
            GO TOP
            THIS.CalcularTotais(loc_cAlias)
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - cidchaves e a PK real da tabela (Fortyus GUID-like).
    * Aqui ela chega SEMPRE lida do banco por CarregarRateio/CarregarDoCursor:
    * este dialogo nao cria linha de rateio, logo nao gera cidchaves.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(NVL(THIS.this_cCidChaves, ""))
    ENDPROC


    *--------------------------------------------------------------------------
    * Inserir / Atualizar / ExecutarExclusao - o comportamento padrao herdado
    * de BusinessBase (recusar a operacao e reportar, regra #20) ja e o
    * CORRETO aqui, e por isso nenhum dos tres e sobrescrito neste BO.
    *
    * O SCX legado NAO PERSISTE NADA, e a prova esta toda no dump
    * (tasks\task823\SIGCCUSC_form_codigo_fonte.txt):
    *
    *   - o Init fixa 'ThisForm.pcEscolha = CONSULTAR' (linha 545) e NENHUM
    *     outro metodo do SCX reatribui o modo - as 13 ocorrencias restantes
    *     de pcEscolha sao todas LEITURA ("If pcEscolha $ 'INSERIR_ALTERAR'" /
    *     "InList(pcEscolha,'INSERIR','ALTERAR')") nos When/Valid das celulas;
    *   - a UNICA escrita do dump inteiro e "Insert Into TmpcCust From MemVar"
    *     (linha 596), no cursor LOCAL que o proprio Init cria com
    *     Create Cursor - zero INSERT/UPDATE/DELETE em tabela, zero SQLEXEC,
    *     zero TableUpdate, zero mGravaDados (comportamento.json:
    *     totalQueries = 0);
    *   - Get_Obs.When, Get_Total.When e Get_TotPrev.When devolvem .F.
    *
    * Quem grava o rateio e o form de titulos (Cstitulos) que abre este
    * dialogo; o Encerrar daqui so devolve o controle a ele
    * (FormSIGCCUSC.BtnEncerrarClick). Sobrescrever Inserir/Atualizar com SQL
    * para SigMvCcr/SigMvCpv inventaria uma persistencia que o legado nao tem
    * (viola o PILAR 1 e a regra "NUNCA inventar") e, pior, gravaria DUAS
    * vezes a mesma linha quando o form pai fizesse o commit dele (viola o
    * PILAR 2). Com a recusa herdada, qualquer chamada futura falha ALTO, em
    * vez de gravar um rateio paralelo em silencio.
    *
    * Ficam de pe, inertes, as properties this_cLin* e os hooks canonicos de
    * BusinessBase que descrevem UMA linha de rateio (LimparDados,
    * InicializarValoresPadrao, ValidarDados, CarregarDoCursor,
    * ObterChavePrimaria). O FormSIGCCUSC de HOJE nao chama nenhum deles - o
    * rodape do dialogo le this_nTotal/this_nTotalPrevisto (CalcularTotais) e
    * a descricao vem de BuscarDescricaoGrupo, e as celulas da grade escrevem
    * direto no cursor por ControlSource/REPLACE, exatamente como no legado.
    *
    * Nao foram removidos porque sao os hooks que BusinessBase chama sozinha
    * (InicializarValoresPadrao por NovoRegistro, ValidarDados por Salvar,
    * ObterChavePrimaria por RegistrarAuditoria): sem eles, as recusas acima
    * deixariam de ser recusas LIMPAS. Nenhum escreve em tabela - sao leitura
    * de cursor e checagem de consistencia -, entao a inercia e segura. Se
    * algum dia a tela de titulos delegar a gravacao a este BO, e aqui que o
    * INSERT/UPDATE entra, e a regra #22 (cobrir TODA coluna NOT NULL de
    * SigMvCcr/SigMvCpv a partir do SCHEMA) tem de ser cumprida nesse momento.
    *--------------------------------------------------------------------------

ENDDEFINE
