*====================================================================
* SigIdVfnBO.prg
*
* Business Object para Conferencia de Encerramento (Etiquetas)
* Tabela: SigMvHst
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigIdVfnBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para os campos do formulario)
    this_cCdEstoque     = ""    && Get_Cd_Estoque   - codigo da conta de estoque
    this_cDsEstoque     = ""    && Get_Ds_Estoque   - descricao da conta de estoque
    this_cCdGrEstoque   = ""    && Get_Cd_GrEstoque - codigo do grupo de contas de estoque
    this_cDsGrEstoque   = ""    && Get_Ds_GrEstoque - descricao do grupo de contas de estoque
    this_cLeitura       = ""    && Get_Leitura      - codigo de barras lido na conferencia

    *-- Propriedades da entidade (mapeamento 1:1 para a tabela SigMvHst)
    this_cCidChaves     = ""    && cidchaves    char(20) - PK
    this_cUsuars        = ""    && usuars       char(10)
    this_dDatas         = {}    && datas        datetime
    this_dDatars        = {}    && datars       datetime
    this_cEmps          = ""    && emps         char(3)
    this_cEmpos         = ""    && empos        char(3)
    this_cDopes         = ""    && dopes        char(20)
    this_nNumes         = 0     && numes        numeric(6,0)
    this_cCpros         = ""    && cpros        char(14)
    this_nQtds          = 0     && qtds         numeric(9,3)
    this_cOpers         = ""    && opers        char(1)
    this_cGrupos        = ""    && grupos       char(10)
    this_cEstos         = ""    && estos        char(10)
    this_nCodBarras     = 0     && codbarras    numeric(14,0)
    this_cCodCors       = ""    && codcors      char(4)
    this_cCodTams       = ""    && codtams      char(4)
    this_cEmpDopNums    = ""    && empdopnums   char(29)
    this_cEmpGruEsts    = ""    && empgruests   char(23)
    this_dDtAlts        = {}    && dtalts       datetime
    this_cOriDopNums    = ""    && oridopnums   char(29)
    this_nSeqs          = 0     && seqs         numeric(10,0)
    this_nSqtds         = 0     && sqtds        numeric(11,3)
    this_nTeqtds        = 0     && teqtds       numeric(11,3)
    this_nTotas         = 0     && totas        numeric(11,2)
    this_nTsqtds        = 0     && tsqtds       numeric(11,3)
    this_nUnits         = 0     && units        numeric(15,6)
    this_cMoedas        = ""    && moedas       char(3)
    this_nNumolds       = 0     && numolds      numeric(6,0)
    this_nNtrans        = 0     && ntrans       numeric(6,0)
    this_cLocals        = ""    && locals       char(10)
    this_nUnitmeds      = 0     && unitmeds     numeric(15,6)
    this_cMoedmeds      = ""    && moedmeds     char(3)
    this_nRecalmeds     = 0     && recalmeds    bit
    this_cAuditors      = ""    && auditors     char(10)
    this_dDtaudits      = {}    && dtaudits     datetime (NULL)
    this_cObs           = ""    && obs          text (NULL)
    this_nPesos         = 0     && pesos        numeric(15,3)
    this_nSpesos        = 0     && spesos       numeric(15,3)
    this_nUnitmfis      = 0     && unitmfis     numeric(15,6)
    this_nBcipis        = 0     && bcipis       numeric(15,2)
    this_nMedipis       = 0     && medipis      numeric(15,6)

    *-- Destino PREVISTO pelo encerramento da producao (SigCdNec, legado
    *-- TmpNens do Ok.Click). O Form compara a origem de cada etiqueta contra
    *-- este par antes de aceitar a conferencia, e ele vira grupoos/contaos de
    *-- SigMvCab e grupos/estos do historico de SAIDA.
    this_cGrupoNec      = ""    && SigCdNec.grupods  char(10)
    this_cContaNec      = ""    && SigCdNec.contads  char(10)

    *-- Parametros lidos no instante da gravacao (o startup Fortyus mantinha
    *-- crSigCdPam/SigCdPac abertos; o sistema novo nao faz esse pre-load)
    this_cSigKeys       = ""    && SigCdPac.sigkeys    char(3)  - sufixo de cidchaves
    this_cDopeTransf    = ""    && SigCdPam.transfencs char(20) - operacao de destino

    *-- Marcacoes de SigCdOpe que decidem o prefixo de cidchaves do historico
    *-- ('S'/'E' no caso geral, 'K'/'H' quando a operacao movimenta estoque nas
    *-- duas pontas) - todas numeric(1,0)
    this_nOpeEstoqs     = 0     && SigCdOpe.estoqs
    this_nOpeOrigems    = 0     && SigCdOpe.origems
    this_nOpeEstOrigs   = 0     && SigCdOpe.estorigs
    this_nOpeEstDests   = 0     && SigCdOpe.estdests
    this_nOpeDestinos   = 0     && SigCdOpe.destinos

    *-- Dados complementares do item corrente da gravacao (CursorQuery do
    *-- legado em SigCdPro e SigOpEtq)
    this_cDProItem      = ""    && SigCdPro.dpros   char(65)
    this_cCUniItem      = ""    && SigCdPro.cunis   char(3)
    this_cCorItem       = ""    && SigOpEtq.codcors char(4)
    this_cTamItem       = ""    && SigOpEtq.codtams char(4)

    *-- Quantidade de etiquetas efetivamente gravadas na ultima conferencia
    this_nMovGravados   = 0

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMvHst"
            THIS.this_cCampoChave = "cIdChaves"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigIdVfnBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * LimparDados - Reinicia as propriedades da entidade SigMvHst
    *====================================================================
    PROCEDURE LimparDados()
        DODEFAULT()

        THIS.this_cCidChaves  = ""
        THIS.this_cUsuars     = ""
        THIS.this_dDatas      = {}
        THIS.this_dDatars     = {}
        THIS.this_cEmps       = ""
        THIS.this_cEmpos      = ""
        THIS.this_cDopes      = ""
        THIS.this_nNumes      = 0
        THIS.this_cCpros      = ""
        THIS.this_nQtds       = 0
        THIS.this_cOpers      = ""
        THIS.this_cGrupos     = ""
        THIS.this_cEstos      = ""
        THIS.this_nCodBarras  = 0
        THIS.this_cCodCors    = ""
        THIS.this_cCodTams    = ""
        THIS.this_cEmpDopNums = ""
        THIS.this_cEmpGruEsts = ""
        THIS.this_dDtAlts     = {}
        THIS.this_cOriDopNums = ""
        THIS.this_nSeqs       = 0
        THIS.this_nSqtds      = 0
        THIS.this_nTeqtds     = 0
        THIS.this_nTotas      = 0
        THIS.this_nTsqtds     = 0
        THIS.this_nUnits      = 0
        THIS.this_cMoedas     = ""
        THIS.this_nNumolds    = 0
        THIS.this_nNtrans     = 0
        THIS.this_cLocals     = ""
        THIS.this_nUnitmeds   = 0
        THIS.this_cMoedmeds   = ""
        THIS.this_nRecalmeds  = 0
        THIS.this_cAuditors   = ""
        THIS.this_dDtaudits   = {}
        THIS.this_cObs        = ""
        THIS.this_nPesos      = 0
        THIS.this_nSpesos     = 0
        THIS.this_nUnitmfis   = 0
        THIS.this_nBcipis     = 0
        THIS.this_nMedipis    = 0

        *-- Estado da conferencia: o Form nao fecha entre uma gravacao e a
        *-- seguinte, entao o destino previsto, os parametros e os dados do
        *-- item corrente tem de ser zerados aqui tambem - senao a proxima
        *-- conferencia herdaria o grupo/conta da anterior (regra #32: flag de
        *-- sessao precisa de RESET no funil, nao so de declaracao).
        THIS.this_cGrupoNec    = ""
        THIS.this_cContaNec    = ""
        THIS.this_cSigKeys     = ""
        THIS.this_cDopeTransf  = ""
        THIS.this_nOpeEstoqs   = 0
        THIS.this_nOpeOrigems  = 0
        THIS.this_nOpeEstOrigs = 0
        THIS.this_nOpeEstDests = 0
        THIS.this_nOpeDestinos = 0
        THIS.this_cDProItem    = ""
        THIS.this_cCUniItem    = ""
        THIS.this_cCorItem     = ""
        THIS.this_cTamItem     = ""
        THIS.this_nMovGravados = 0

        *-- Campos de TELA (par codigo/descricao dos lookups e o codigo lido).
        *-- Quem espelha isto na tela eh FormSigIdVfn.BOParaForm, que usa este
        *-- metodo como fonte unica do estado limpo: campo deixado aqui faria
        *-- a tela "limpa" continuar exibindo o valor da conferencia anterior.
        THIS.this_cLeitura     = ""
        THIS.this_cCdGrEstoque = ""
        THIS.this_cDsGrEstoque = ""
        THIS.this_cCdEstoque   = ""
        THIS.this_cDsEstoque   = ""
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    * Mapeia TODAS as colunas da tabela SigMvHst
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cCidChaves  = TratarNulo(cidchaves,  "")
                THIS.this_cUsuars     = TratarNulo(usuars,     "")
                THIS.this_dDatas      = TratarNulo(datas,      {})
                THIS.this_dDatars     = TratarNulo(datars,     {})
                THIS.this_cEmps       = TratarNulo(emps,       "")
                THIS.this_cEmpos      = TratarNulo(empos,      "")
                THIS.this_cDopes      = TratarNulo(dopes,      "")
                THIS.this_nNumes      = TratarNulo(numes,      0)
                THIS.this_cCpros      = TratarNulo(cpros,      "")
                THIS.this_nQtds       = TratarNulo(qtds,       0)
                THIS.this_cOpers      = TratarNulo(opers,      "")
                THIS.this_cGrupos     = TratarNulo(grupos,     "")
                THIS.this_cEstos      = TratarNulo(estos,      "")
                THIS.this_nCodBarras  = TratarNulo(codbarras,  0)
                THIS.this_cCodCors    = TratarNulo(codcors,    "")
                THIS.this_cCodTams    = TratarNulo(codtams,    "")
                THIS.this_cEmpDopNums = TratarNulo(empdopnums, "")
                THIS.this_cEmpGruEsts = TratarNulo(empgruests, "")
                THIS.this_dDtAlts     = TratarNulo(dtalts,     {})
                THIS.this_cOriDopNums = TratarNulo(oridopnums, "")
                THIS.this_nSeqs       = TratarNulo(seqs,       0)
                THIS.this_nSqtds      = TratarNulo(sqtds,      0)
                THIS.this_nTeqtds     = TratarNulo(teqtds,     0)
                THIS.this_nTotas      = TratarNulo(totas,      0)
                THIS.this_nTsqtds     = TratarNulo(tsqtds,     0)
                THIS.this_nUnits      = TratarNulo(units,      0)
                THIS.this_cMoedas     = TratarNulo(moedas,     "")
                THIS.this_nNumolds    = TratarNulo(numolds,    0)
                THIS.this_nNtrans     = TratarNulo(ntrans,     0)
                THIS.this_cLocals     = TratarNulo(locals,     "")
                THIS.this_nUnitmeds   = TratarNulo(unitmeds,   0)
                THIS.this_cMoedmeds   = TratarNulo(moedmeds,   "")
                THIS.this_nRecalmeds  = IIF(ConverterParaLogico(recalmeds), 1, 0)
                THIS.this_cAuditors   = TratarNulo(auditors,   "")
                THIS.this_dDtaudits   = TratarNulo(dtaudits,   {})
                THIS.this_cObs        = TratarNulo(obs,        "")
                THIS.this_nPesos      = TratarNulo(pesos,      0)
                THIS.this_nSpesos     = TratarNulo(spesos,     0)
                THIS.this_nUnitmfis   = TratarNulo(unitmfis,   0)
                THIS.this_nBcipis     = TratarNulo(bcipis,     0)
                THIS.this_nMedipis    = TratarNulo(medipis,    0)
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigIdVfnBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * BuscarEtiquetas - Le as etiquetas de uma operacao de producao
    *
    * Legado: ThisForm.poDataMgr.CursorQuery('SigOpEtq', 'crSigOpEtq',
    *                                        'EmpDopNums', _Chave)
    * ou seja SELECT ... FROM SigOpEtq WHERE empdopnums = <chave>.
    *
    * par_cEmpDopNums - chave POSICIONAL char(29) montada pelo formulario:
    *                   emps char(3) + dopes char(20) + Str(numes, 6)
    *
    * Popula o cursor TEMPORARIO cursor_4c_Etiquetas; quem exibe eh a grade,
    * ligada a cursor_4c_Dados. O SQLEXEC NUNCA vai direto no alias da grade:
    * ele fecha e recria o alias, zerando RecordSource/ColumnCount.
    *====================================================================
    FUNCTION BuscarEtiquetas(par_cEmpDopNums)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_Etiquetas")
                USE IN cursor_4c_Etiquetas
            ENDIF

            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o " + ;
                    "banco de dados indispon" + CHR(237) + "vel."
                MostrarErro(THIS.this_cMensagemErro, "SigIdVfnBO.BuscarEtiquetas")
            ELSE
                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    SELECT cbars, cpros, dopeos, numeos, qtds, nops,
                           grupos, contas
                      FROM SigOpEtq
                     WHERE empdopnums = <<EscaparSQL(par_cEmpDopNums)>>
                ENDTEXT

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Etiquetas")

                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao buscar as etiquetas da opera" + ;
                        CHR(231) + CHR(227) + "o:" + CHR(13) + ;
                        CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar etiquetas:" + CHR(13) + ;
                        loException.Message, "SigIdVfnBO.BuscarEtiquetas")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *====================================================================
    * BuscarOperacoes - Carrega cache de operacoes (SigCdOpd) usado na
    * validacao do codigo de barras lido (Get_Leitura, fase de campos/
    * lookups do form).
    *
    * Legado: ThisForm.poDataMgr.CursorQuery('SigCdOpd', 'crSigCdOpd') no
    * Init, cursor mantido aberto pela vida inteira do form e indexado em
    * Dopps/Ndopps pelo FORM (nao pelo BO). Como cursor_4c_Opd NAO alimenta
    * grid nenhum, o SQLEXEC pode ir direto no alias final - a regra do
    * cursor temporario (CLAUDE.md regra #52/Erro179) existe so para alias
    * ligado a RecordSource de Grid.
    *====================================================================
    FUNCTION BuscarOperacoes()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_Opd")
                USE IN cursor_4c_Opd
            ENDIF

            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o " + ;
                    "banco de dados indispon" + CHR(237) + "vel."
                MostrarErro(THIS.this_cMensagemErro, "SigIdVfnBO.BuscarOperacoes")
            ELSE
                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    SELECT dopps, ndopps, etiqs
                      FROM SigCdOpd
                ENDTEXT

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Opd")

                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao buscar as opera" + CHR(231) + CHR(245) + ;
                        "es:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar opera" + CHR(231) + CHR(245) + "es:" + ;
                        CHR(13) + loException.Message, "SigIdVfnBO.BuscarOperacoes")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *====================================================================
    * BuscarDestinoEncerramento - legado: TmpNens do Ok.Click
    *
    *   lcEDN = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10)
    *   lcSql = [Select GrupoDs, ContaDs From SigCdNec Where EmpDnPs = ']+lcEDN+[']
    *   =ThisForm.Podatamgr.Sqlexecute(lcSql, 'TmpNens')
    *
    * O par devolvido eh o destino PREVISTO pelo encerramento da producao, e
    * eh contra ele que o Form compara a origem de cada etiqueta antes de
    * aceitar a conferencia.
    *
    * Cursor VAZIO nao eh erro: deixa as duas properties em branco e faz o
    * Form recusar toda etiqueta com origem preenchida - exatamente o que o
    * legado fazia, porque ele comparava contra os campos em branco do cursor
    * posicionado em EOF. Por isso o retorno .F. aqui significa SOMENTE falha
    * de SQL/conexao.
    *
    * par_cEmpDnPs ja vem montado pelo Form com PADR em cada parte
    * (empdnps char(33) = emps char(3) + dopes char(20) + Str(numps, 10) -
    * chave POSICIONAL, CLAUDE.md regra #42).
    *====================================================================
    FUNCTION BuscarDestinoEncerramento(par_cEmpDnPs)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        THIS.this_cGrupoNec = ""
        THIS.this_cContaNec = ""

        TRY
            IF USED("cursor_4c_Nec")
                USE IN cursor_4c_Nec
            ENDIF

            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o " + ;
                    "banco de dados indispon" + CHR(237) + "vel."
                MostrarErro(THIS.this_cMensagemErro, ;
                            "SigIdVfnBO.BuscarDestinoEncerramento")
                THIS.this_lErroExibido = .T.
            ELSE
                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    SELECT grupods, contads
                      FROM SigCdNec
                     WHERE empdnps = <<EscaparSQL(par_cEmpDnPs)>>
                ENDTEXT

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Nec")

                IF loc_nResultado >= 0
                    IF USED("cursor_4c_Nec") AND RECCOUNT("cursor_4c_Nec") > 0
                        SELECT cursor_4c_Nec
                        GO TOP
                        THIS.this_cGrupoNec = TratarNulo(cursor_4c_Nec.grupods, "")
                        THIS.this_cContaNec = TratarNulo(cursor_4c_Nec.contads, "")
                    ENDIF

                    *-- O par ja esta nas properties: o alias nao precisa
                    *-- continuar aberto e nao fica atravessado na datasession
                    *-- privada do Form.
                    IF USED("cursor_4c_Nec")
                        USE IN cursor_4c_Nec
                    ENDIF

                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Erro ao buscar o destino do " + ;
                        "encerramento:" + CHR(13) + CapturarErroSQL()
                    MostrarErro(THIS.this_cMensagemErro, "Erro SQL")
                    THIS.this_lErroExibido = .T.
                ENDIF
            ENDIF

        CATCH TO loException
            THIS.this_cMensagemErro = loException.Message
            MostrarErro("Erro ao buscar o destino do encerramento:" + CHR(13) + ;
                        loException.Message, ;
                        "SigIdVfnBO.BuscarDestinoEncerramento")
            THIS.this_lErroExibido = .T.
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *====================================================================
    * CarregarSigKeys - sufixo da chave do historico (SigCdPac.sigkeys),
    * equivalente ao ThisForm.SigKey do Init legado (property declarada na
    * ClassInfo do SCX). char(3): entra no fim de cidchaves char(20), que
    * fica com 8 (DTOS) + 1 (tipo) + 6 (sequencial) + 3 = 18.
    *====================================================================
    PROTECTED FUNCTION CarregarSigKeys()
        LOCAL loc_cSigKeys, loc_nResultado
        loc_cSigKeys = ""

        IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT sigkeys FROM SigCdPac", "cursor_4c_Pac")

            IF loc_nResultado > 0 AND USED("cursor_4c_Pac") ;
               AND RECCOUNT("cursor_4c_Pac") > 0
                SELECT cursor_4c_Pac
                GO TOP
                loc_cSigKeys = TratarNulo(sigkeys, "")
            ENDIF

            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF
        ENDIF

        THIS.this_cSigKeys = loc_cSigKeys
        RETURN loc_cSigKeys
    ENDFUNC

    *====================================================================
    * CarregarParametroTransferencia - legado: _Dope = crSigCdPam.TransfEncs
    *
    * crSigCdPam era um cursor GLOBAL que o startup Fortyus deixava aberto;
    * o sistema novo nao faz esse pre-load, entao a operacao de transferencia
    * eh lida aqui, no instante da gravacao. SigCdPam eh tabela de parametros
    * de linha unica - sem WHERE, igual ao legado.
    *
    * Devolve "" quando o parametro nao esta configurado: sem a operacao de
    * destino nao ha movimento a gravar, e o chamador aborta com mensagem em
    * vez de inserir SigMvCab com dopes em branco.
    *====================================================================
    PROTECTED FUNCTION CarregarParametroTransferencia()
        LOCAL loc_cDope, loc_nResultado
        loc_cDope = ""

        IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT transfencs FROM SigCdPam", "cursor_4c_Pam")

            IF loc_nResultado > 0 AND USED("cursor_4c_Pam") ;
               AND RECCOUNT("cursor_4c_Pam") > 0
                SELECT cursor_4c_Pam
                GO TOP
                loc_cDope = ALLTRIM(TratarNulo(cursor_4c_Pam.transfencs, ""))
            ENDIF

            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF
        ENDIF

        THIS.this_cDopeTransf = loc_cDope
        RETURN loc_cDope
    ENDFUNC

    *====================================================================
    * CarregarOperacaoTransferencia - legado:
    *   ThisForm.Podatamgr.CursorQuery([SigCdOpe], [crSigCdOpe], [Dopes],
    *       _Dope, [Estoqs, Origems, EstOrigs, EstDests, Destinos])
    *
    * As cinco colunas sao numeric(1,0) e decidem o prefixo de cidchaves do
    * historico ('S'/'E' no caso geral, 'K'/'H' quando a operacao movimenta
    * estoque nas duas pontas) - ver ChaveOperacaoEhKH.
    *====================================================================
    PROTECTED FUNCTION CarregarOperacaoTransferencia(par_cDopes)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        THIS.this_nOpeEstoqs   = 0
        THIS.this_nOpeOrigems  = 0
        THIS.this_nOpeEstOrigs = 0
        THIS.this_nOpeEstDests = 0
        THIS.this_nOpeDestinos = 0

        TRY
            IF USED("cursor_4c_Ope")
                USE IN cursor_4c_Ope
            ENDIF

            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o " + ;
                    "banco de dados indispon" + CHR(237) + "vel."
            ELSE
                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    SELECT estoqs, origems, estorigs, estdests, destinos
                      FROM SigCdOpe
                     WHERE dopes = <<EscaparSQL(ALLTRIM(par_cDopes))>>
                ENDTEXT

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Ope")

                IF loc_nResultado >= 0
                    IF USED("cursor_4c_Ope") AND RECCOUNT("cursor_4c_Ope") > 0
                        SELECT cursor_4c_Ope
                        GO TOP
                        THIS.this_nOpeEstoqs   = THIS.ValorNumericoFlag(cursor_4c_Ope.estoqs)
                        THIS.this_nOpeOrigems  = THIS.ValorNumericoFlag(cursor_4c_Ope.origems)
                        THIS.this_nOpeEstOrigs = THIS.ValorNumericoFlag(cursor_4c_Ope.estorigs)
                        THIS.this_nOpeEstDests = THIS.ValorNumericoFlag(cursor_4c_Ope.estdests)
                        THIS.this_nOpeDestinos = THIS.ValorNumericoFlag(cursor_4c_Ope.destinos)
                    ENDIF

                    IF USED("cursor_4c_Ope")
                        USE IN cursor_4c_Ope
                    ENDIF

                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Erro ao ler a opera" + CHR(231) + ;
                        CHR(227) + "o de transfer" + CHR(234) + "ncia:" + ;
                        CHR(13) + CapturarErroSQL()
                ENDIF
            ENDIF

        CATCH TO loException
            THIS.this_cMensagemErro = loException.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *====================================================================
    * ValorNumericoFlag - normaliza coluna de marcacao para NUMERICO
    *
    * Coluna numeric(1,0) chega sempre como Numerico, mas o mesmo lugar do
    * schema recebe bit em outras tabelas e, conforme o driver, bit chega ora
    * Logico ora Numerico. Testar VARTYPE antes de comparar evita o
    * "Operator/operand type mismatch" de comparar Logico com 1
    * (CLAUDE.md regra #13).
    *====================================================================
    PROTECTED FUNCTION ValorNumericoFlag(par_xValor)
        LOCAL loc_nRet
        loc_nRet = 0

        DO CASE
        CASE VARTYPE(par_xValor) = "N"
            loc_nRet = NVL(par_xValor, 0)
        CASE VARTYPE(par_xValor) = "L"
            loc_nRet = IIF(NVL(par_xValor, .F.), 1, 0)
        CASE VARTYPE(par_xValor) = "C"
            loc_nRet = VAL(ALLTRIM(NVL(par_xValor, "")))
        ENDCASE

        RETURN loc_nRet
    ENDFUNC

    *====================================================================
    * ChaveOperacaoEhKH - legado, repetido nos DOIS Insert de crSigMvHst:
    *
    *   _OpChave = [S]   (e [E] no segundo)
    *   If crSigCdOpe.Estoqs = 1 and crSigCdOpe.Origems = 1 and
    *          InList(crSigCdOpe.EstOrigs,1,2) And
    *          crSigCdOpe.destinos = 1 and InList(crSigCdOpe.EstDests,1,2)
    *       _OpChave = [K]   (e [H] no segundo)
    *   Endif
    *
    * O prefixo troca SOMENTE em cidchaves; a coluna opers continua 'S'/'E'.
    *====================================================================
    PROTECTED FUNCTION ChaveOperacaoEhKH()
        RETURN THIS.this_nOpeEstoqs = 1 ;
           AND THIS.this_nOpeOrigems = 1 ;
           AND INLIST(THIS.this_nOpeEstOrigs, 1, 2) ;
           AND THIS.this_nOpeDestinos = 1 ;
           AND INLIST(THIS.this_nOpeEstDests, 1, 2)
    ENDFUNC

    *====================================================================
    * BuscarDadosProduto - legado: ThisForm.poDataMgr.CursorQuery('SigCdPro',
    *   'crSigCdPro', 'CPros', TmpBaixa.CPros, 'DPros, CUnis')
    *
    * Deixa a descricao e a unidade em this_cDProItem / this_cCUniItem para o
    * Insert de SigMvItn. Produto ausente deixa as duas em branco, igual ao
    * cursor vazio do legado - as colunas sao NOT NULL e seriam gravadas em
    * branco de qualquer forma.
    *====================================================================
    PROTECTED FUNCTION BuscarDadosProduto(par_cCpros)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        THIS.this_cDProItem = ""
        THIS.this_cCUniItem = ""

        IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
            IF USED("cursor_4c_Pro")
                USE IN cursor_4c_Pro
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT dpros, cunis
                  FROM SigCdPro
                 WHERE cpros = <<EscaparSQL(ALLTRIM(par_cCpros))>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Pro")

            IF loc_nResultado >= 0
                IF USED("cursor_4c_Pro") AND RECCOUNT("cursor_4c_Pro") > 0
                    SELECT cursor_4c_Pro
                    GO TOP
                    THIS.this_cDProItem = TratarNulo(cursor_4c_Pro.dpros, "")
                    THIS.this_cCUniItem = TratarNulo(cursor_4c_Pro.cunis, "")
                ENDIF

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao ler o produto " + ;
                    ALLTRIM(par_cCpros) + ":" + CHR(13) + CapturarErroSQL()
            ENDIF

            IF USED("cursor_4c_Pro")
                USE IN cursor_4c_Pro
            ENDIF
        ELSE
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de " + ;
                "dados indispon" + CHR(237) + "vel."
        ENDIF

        RETURN loc_lSucesso
    ENDFUNC

    *====================================================================
    * BuscarCorTamEtiqueta - legado: ThisForm.poDataMgr.CursorQuery(
    *   'SigOpEtq', 'crSigOpEtq', 'CBars', TmpBaixa.CodBarra,
    *   'CodCors, CodTams')
    *
    * Cor e tamanho entram nos dois Insert de SigMvHst. Cursor proprio
    * (cursor_4c_EtqCt) para nao tocar em cursor_4c_Etiquetas, que eh a
    * origem da grade.
    *====================================================================
    PROTECTED FUNCTION BuscarCorTamEtiqueta(par_nCbars)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        THIS.this_cCorItem = ""
        THIS.this_cTamItem = ""

        IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
            IF USED("cursor_4c_EtqCt")
                USE IN cursor_4c_EtqCt
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT codcors, codtams
                  FROM SigOpEtq
                 WHERE cbars = <<FormatarNumeroSQL(par_nCbars, 0)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EtqCt")

            IF loc_nResultado >= 0
                IF USED("cursor_4c_EtqCt") AND RECCOUNT("cursor_4c_EtqCt") > 0
                    SELECT cursor_4c_EtqCt
                    GO TOP
                    THIS.this_cCorItem = TratarNulo(cursor_4c_EtqCt.codcors, "")
                    THIS.this_cTamItem = TratarNulo(cursor_4c_EtqCt.codtams, "")
                ENDIF

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao ler a etiqueta " + ;
                    ALLTRIM(STR(par_nCbars)) + ":" + CHR(13) + CapturarErroSQL()
            ENDIF

            IF USED("cursor_4c_EtqCt")
                USE IN cursor_4c_EtqCt
            ENDIF
        ELSE
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de " + ;
                "dados indispon" + CHR(237) + "vel."
        ENDIF

        RETURN loc_lSucesso
    ENDFUNC

    *====================================================================
    * MontarValoresPadrao - lista de valores default para as colunas
    * NOT NULL sem DEFAULT que o legado nao preenche explicitamente
    * (CLAUDE.md regra #22).
    *
    * par_cTipos eh a lista de tipos, na MESMA ordem da lista de colunas:
    *   C  = char/varchar/text   -> EscaparSQL("")
    *   B  = bit                 -> 0
    *   T  = datetime            -> sentinela '19000101' (nunca GETDATE())
    *   N<d> = numeric com d decimais -> FormatarNumeroSQL(0, <d>)
    *
    * A lista de tipos foi extraida do docs\schema.sql (UTF-16, lido com
    * Get-Content -Raw - regra #14), nunca do dump do legado: as colunas que
    * faltam sao INVISIVEIS la, porque existiam so no registro em branco do
    * cursor que o AddCursor abria.
    *====================================================================
    PROTECTED FUNCTION MontarValoresPadrao(par_cTipos)
        LOCAL loc_cRet, loc_nQtd, loc_nI, loc_cTok, loc_cVal
        LOCAL ARRAY loc_aTipos[1]

        loc_cRet = ""
        loc_nQtd = ALINES(loc_aTipos, par_cTipos, 1, ",")

        FOR loc_nI = 1 TO loc_nQtd
            loc_cTok = UPPER(ALLTRIM(loc_aTipos[loc_nI]))

            DO CASE
            CASE loc_cTok == "C"
                loc_cVal = EscaparSQL("")
            CASE loc_cTok == "B"
                loc_cVal = "0"
            CASE loc_cTok == "T"
                loc_cVal = "'19000101'"
            CASE LEFT(loc_cTok, 1) == "N"
                loc_cVal = FormatarNumeroSQL(0, VAL(SUBSTR(loc_cTok, 2)))
            OTHERWISE
                *-- Token fora do vocabulario acima: NULL explicito faz o
                *-- SQL Server recusar o INSERT e o erro aparece alto, em vez
                *-- de gravar um valor inventado em silencio (regra #27).
                loc_cVal = "NULL"
            ENDCASE

            loc_cRet = loc_cRet + IIF(loc_nI > 1, ", ", "") + loc_cVal
        ENDFOR

        RETURN loc_cRet
    ENDFUNC

    *====================================================================
    * Costuras de geracao de chave e de execucao do lote
    *
    * GravarConferencia escreve em TRES tabelas de producao e o banco do
    * ambiente eh intermitente, entao a montagem do lote precisa ser
    * verificavel SEM banco: estes quatro metodos sao os unicos pontos da
    * gravacao que dependem de conexao, e isolar cada um num metodo proprio
    * permite exercitar a montagem inteira numa subclasse de teste.
    * PROTECTED porque o Form nunca os chama - so GravarConferencia (regra
    * CLAUDE.md #51: PROTECTED apenas no que nao eh chamado de fora).
    *====================================================================

    *-- _Nume = fGerUniqueKey(Alltrim(_Dope) + _Empr) do Ok.Click legado
    PROTECTED FUNCTION ProximoNumeroMovimento(par_cDope, par_cEmps)
        RETURN fGerUniqueKey(ALLTRIM(par_cDope) + ALLTRIM(par_cEmps))
    ENDFUNC

    *-- pCidC = Dtos(Date()) + _OpChave +
    *--         Transform(fGerUniqueKey(Dtos(Date())), "@L 999999") +
    *--         ThisForm.Sigkey              -> cidchaves char(20)
    *-- 8 + 1 + 6 + 3 = 18; LEFT eh a rede de seguranca para sigkeys maior
    PROTECTED FUNCTION NovaChaveHistorico(par_cTipo, par_cSigKeys)
        RETURN LEFT(DTOS(DATE()) + par_cTipo + ;
                    TRANSFORM(fGerUniqueKey(DTOS(DATE())), "@L 999999") + ;
                    ALLTRIM(NVL(par_cSigKeys, "")), 20)
    ENDFUNC

    *-- pSeq = fGerUniqueKey('HISTBAR') - o legado gera um sequencial NOVO
    *-- para cada um dos dois registros de historico
    PROTECTED FUNCTION ProximoSequencialHistorico()
        RETURN fGerUniqueKey("HISTBAR")
    ENDFUNC

    *-- cIdChaves de SigMvCab e de SigMvItn: char(20)
    PROTECTED FUNCTION NovaChaveUnica()
        RETURN LEFT(fUniqueIds(), 20)
    ENDFUNC

    *-- Execucao do lote T-SQL montado por GravarConferencia. Devolve o mesmo
    *-- que SQLEXEC: >= 0 sucesso, < 0 falha (com CapturarErroSQL no chamador).
    PROTECTED FUNCTION ExecutarLote(par_cBatch)
        RETURN SQLEXEC(gnConnHandle, par_cBatch)
    ENDFUNC

    *====================================================================
    * GravarConferencia - transcricao da gravacao do Ok.Click legado.
    *
    * O legado montava os registros em TRES cursores (crSigMvCab/crSigMvItn/
    * crSigMvHst, abertos por AddCursor), atualizava SigOpEtq linha a linha e
    * fechava com poDataMgr.Update() dos tres + Commit(), com Rollback em
    * qualquer falha. Aqui a operacao inteira vai num LOTE UNICO de T-SQL com
    * controle de transacao no servidor.
    *
    * POR QUE UM LOTE UNICO, e nao BEGIN/COMMIT por SQLEXEC: a conexao nasce
    * com Transactions = 2 (manual) e @@TRANCOUNT ja vale 1, entao um
    * "BEGIN TRANSACTION" enviado por SQLEXEC apenas ANINHA - o COMMIT
    * correspondente volta ao nivel anterior sem efetivar nada, e um ROLLBACK
    * sem nome desfaria a transacao do RESTO da aplicacao na mesma conexao.
    * Com SAVE TRANSACTION + TRY/CATCH + THROW dentro do lote, o erro chega ao
    * SQLEXEC (que devolve -1) e CapturarErroSQL() traz a mensagem real.
    *
    * AGRUPAMENTO: o legado faz
    *   Select Distinct Grupods, Contads From TmpBaixa Where QtdeLido <> 0
    *     Into Cursor xCabec
    * e, para cada linha, um Seek + Scan While no proprio TmpBaixa. Aqui as
    * linhas saem ORDENADAS por (Grupods, Contads) para um ARRAY e um novo
    * SigMvCab eh aberto a cada troca de chave - o resultado eh o mesmo
    * agrupamento, sem SCAN aninhado em cursor diferente do selecionado (o
    * ENDSCAN de fora passaria a avancar o cursor errado) e sem depender de
    * qual TAG esta ativo.
    *
    * NOTA DE ESCOPO - fRecalculaP / fRecalculaC
    *   O Ok.Click legado chama fRecalculaP/fRecalculaC (recalculo de preco
    *   medio e custo de estoque) em seis pontos. As duas funcoes NAO existem
    *   no acervo - nem como .prg, nem no Framework, nem no p-code dos VCX.
    *   Pela regra CLAUDE.md #27 (3a linha da tabela: funcao que devolve VALOR
    *   DE CALCULO fica AUSENTE e visivel, nunca vira stub), as chamadas ficam
    *   de fora: um stub devolvendo zero gravaria custo medio errado em
    *   silencio. Mesmo tratamento ja adotado em SigOpBcbBO (BaixaBarra),
    *   SigPrGlpBO, SigPrGlxBO e dmoBO.
    *
    * NOTA DE ESCOPO - Select Min(Datas) ... Into Cursor TmpGdm
    *   O legado monta esse cursor logo antes dos Update e NUNCA o le: nenhum
    *   comando depois dele cita TmpGdm. Codigo morto, nao portado.
    *
    * par_cGrupoDs / par_cContaDs - grupo e conta de estoque escolhidos na
    *   tela (destino). Ja gravados em Grupods/Contads de cada linha da grade
    *   pelo ValidarEtiquetasConferencia do Form, que eh o Replace do legado.
    * par_cNota - Transform(TmpEnc.Numps, "@L 999999"), 6 digitos.
    *====================================================================
    FUNCTION GravarConferencia(par_cGrupoDs, par_cContaDs, par_cNota)
        LOCAL loc_lSucesso, loc_lSegue, loc_oErro
        LOCAL loc_cEmps, loc_cDope, loc_cSigKeys, loc_tAgora
        LOCAL loc_cColsCab, loc_cTiposCab, loc_cValsCab
        LOCAL loc_cColsItn, loc_cTiposItn, loc_cValsItn
        LOCAL loc_cColsHst, loc_cTiposHst, loc_cValsHst
        LOCAL loc_nLinhas, loc_nI, loc_nItem, loc_nNume, loc_nRecAnt
        LOCAL loc_cChaveAtual, loc_cChaveAnt, loc_cGrupoLin, loc_cContaLin
        LOCAL loc_cEmpDopNums, loc_cEmpGruEstO, loc_cEmpGruEstD
        LOCAL loc_cBatch, loc_cParte, loc_nResultado
        LOCAL loc_cTipoS, loc_cTipoE, loc_cCidHstS, loc_cCidHstE
        LOCAL loc_nSeqS, loc_nSeqE, loc_nBarra, loc_cPro, loc_nQtde
        LOCAL ARRAY loc_aItens[1, 5]

        loc_lSucesso = .F.
        loc_lSegue   = .T.

        *-- O Form chama GravarConferencia DIRETO (nao via BusinessBase.Salvar),
        *-- que eh quem normalmente zera estes dois e chama ExibirFalha. Zerar
        *-- aqui mantem o contrato da regra CLAUDE.md #20 valendo: quem exibe
        *-- marca this_lErroExibido, e o chamador so completa a mensagem
        *-- quando ela sobrou sem ser mostrada.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.
        THIS.this_nMovGravados  = 0

        TRY
            *-- 1) Pre-requisitos de ambiente e de parametro
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o " + ;
                    "banco de dados indispon" + CHR(237) + "vel."
                loc_lSegue = .F.
            ENDIF

            IF loc_lSegue AND !USED("cursor_4c_Dados")
                THIS.this_cMensagemErro = "A grade de etiquetas n" + CHR(227) + ;
                    "o est" + CHR(225) + " dispon" + CHR(237) + "vel."
                loc_lSegue = .F.
            ENDIF

            IF loc_lSegue
                loc_cEmps  = PADR(go_4c_Sistema.cCodEmpresa, 3)
                loc_tAgora = DATETIME()

                loc_cSigKeys = THIS.CarregarSigKeys()
                loc_cDope    = THIS.CarregarParametroTransferencia()

                IF EMPTY(loc_cDope)
                    THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + ;
                        "o de Transfer" + CHR(234) + "ncia de Encerramento " + ;
                        "n" + CHR(227) + "o configurada em SigCdPam " + ;
                        "(TransfEncs)."
                    loc_lSegue = .F.
                ENDIF
            ENDIF

            IF loc_lSegue
                IF !THIS.CarregarOperacaoTransferencia(loc_cDope)
                    loc_lSegue = .F.
                ENDIF
            ENDIF

            *-- 2) Linhas conferidas, ordenadas pela chave de agrupamento
            IF loc_lSegue
                SELECT cursor_4c_Dados
                loc_nRecAnt = RECNO()

                SELECT CodBarra, CPros, QtdeLido, Grupods, Contads ;
                  FROM cursor_4c_Dados ;
                 WHERE QtdeLido <> 0 ;
                 ORDER BY Grupods, Contads, CodBarra ;
                  INTO ARRAY loc_aItens

                loc_nLinhas = _TALLY

                *-- SELECT-SQL deixa o ponteiro da origem em EOF: repor para a
                *-- grade nao mudar de linha por causa da gravacao
                SELECT cursor_4c_Dados
                IF BETWEEN(loc_nRecAnt, 1, RECCOUNT())
                    GO loc_nRecAnt
                ELSE
                    GO TOP
                ENDIF

                IF loc_nLinhas = 0
                    *-- O Form ja barra este caso antes de confirmar; aqui eh a
                    *-- segunda barreira, para nunca devolver .T. sem gravar
                    *-- nada (regra do projeto, Erro148).
                    THIS.this_cMensagemErro = "Nenhuma Etiqueta conferida " + ;
                        "para gravar."
                    loc_lSegue = .F.
                ENDIF
            ENDIF

            *-- 3) Colunas NOT NULL sem DEFAULT fora da lista do legado
            IF loc_lSegue
                *-- SigMvCab : 98 colunas NOT NULL sem DEFAULT fora da lista do legado
                loc_cColsCab = "npedclis, acres, antecs, chksubn, codpeds, desc2s, " + ;
                    "descs, devols, empds, grresps, grupos, grvends, " + ;
                    "iclis, ifors, locals, lotechqs, lprecos, ncarnecs, " + ;
                    "nemps, nops, nrcons, ntrans, numolds, opers, " + ;
                    "resps, tabds, tpfats, transps, usuals, usulibs, " + ;
                    "valacres, valdes2s, valdescs, valdevs, valencs, valinis, " + ;
                    "valos, valservs, valvars, vars, vends, cotusus, " + ;
                    "espes, qtdes, lcancelas, cofs, livros, chkbxparcs, " + ;
                    "ecfs, codobs, dgopes, trfisicos, utilizados, valndevs, " + ;
                    "valobxs, noforms, auditors, contaes, localents, localizas, " + ;
                    "chkpagos, chkpgs, codtrans, empdnbxs, empdncrds, obsagends, " + ;
                    "operadors, vcompensas, motdscs, ndeclaras, numbalds, numbals, " + ;
                    "priors, procbals, procdbal, protats, usupagos, ultgrvs, " + ;
                    "moeits, rnops, impress, pstatus, valvarps, cifccfs, " + ;
                    "cupfis, idconta, ncupoms, status, valtrans, impcpfs, " + ;
                    "ccfgnfs, fpubls, jobs, ptax1s, ptax2s, ptax3s, " + ;
                    "obscabmovs, codobs2"

                loc_cTiposCab = "N0,N4,C,B,N0,N2,N4,N0,C,C,C,C,C,C,C,N0,C,C,"  + ;
                    "C,N0,C,N0,N0,C,C,C,C,B,C,C,N2,N2,N2,N2,N2,N2,"  + ;
                    "N2,N2,N2,N4,C,C,C,N0,B,B,B,B,C,N0,C,N0,N0,N2,"  + ;
                    "N2,C,C,C,N0,C,B,B,C,C,C,C,C,N2,C,N0,N0,N0,"  + ;
                    "N0,B,B,N0,C,C,C,N0,N0,C,N2,C,N0,N0,C,C,N2,N0,"  + ;
                    "C,C,C,N2,N2,N2,C,C"

                *-- SigMvItn : 88 colunas NOT NULL sem DEFAULT fora da lista do legado
                loc_cColsItn = "aqtds, descvals, etiesps, fators, fatvals, fvals, " + ;
                    "iconfs, locals, moedas, moefats, moevals, notas, " + ;
                    "nrcons, ntrans, numolds, pesos, qtbaixas, qtbxprods, " + ;
                    "qtprods, totas, tpesos, unitembs, units, univals, " + ;
                    "vcoms, aliqs, sitribs, tpipis, valipis, aliqicms, " + ;
                    "valdescs, empos, moevs, utilizas, ncodigos, qtreservas, " + ;
                    "nlotes, baseicms, chksubn, unit2s, usulibs, valrats, " + ;
                    "codlprecs, cunips, motdscs, tipos, unitinfs, cpro2s, " + ;
                    "abrevis, bcicmss, bcipis, icms, icmss, pdescs, " + ;
                    "nchvtbds, idpro, unitorigs, origmercs, baseicm2s, baseicm3s, " + ;
                    "baseipi2s, baseipi3s, cfops, ratdacs, ratfrts, raticmds, " + ;
                    "raticms, ratsegs, sittricms, aliqiis, citem2, taxaiis, " + ;
                    "vcofins, vpis, aliqorigs, lcancelas, compris, codfabs, " + ;
                    "nadis, niadis, aliqcofs, aliqpis, cssl, inss, " + ;
                    "irrf, iss, valbases, localos"

                loc_cTiposItn = "N3,N2,B,N3,N6,B,B,C,C,C,N6,C,C,N0,N0,N3,N3,N3,"  + ;
                    "N3,N2,N2,N4,N6,N6,N2,N2,C,C,N2,N2,N2,C,C,N0,N0,N3,"  + ;
                    "N0,N2,B,N6,C,N6,N0,C,C,C,N6,C,C,N2,N2,N2,N2,N2,"  + ;
                    "N0,N0,N6,C,N2,N2,N2,N2,C,N2,N2,N2,N2,N2,C,N2,N0,N2,"  + ;
                    "N2,N2,N2,B,N2,C,N0,N0,N2,N2,N2,N2,N2,N2,N2,C"

                *-- SigMvHst : 18 colunas NOT NULL sem DEFAULT fora da lista do legado
                loc_cColsHst = "sqtds, teqtds, totas, tsqtds, units, moedas, " + ;
                    "numolds, ntrans, locals, unitmeds, moedmeds, recalmeds, " + ;
                    "auditors, pesos, spesos, unitmfis, bcipis, medipis"

                loc_cTiposHst = "N3,N3,N2,N3,N6,C,N0,N0,C,N6,C,B,C,N3,N3,N6,N2,N6"
                *-- Guarda de edicao: lista de colunas e lista de tipos tem de
                *-- andar JUNTAS. Divergencia desloca todos os valores e
                *-- gravaria dado na coluna errada - exatamente o que a regra
                *-- #22 existe para evitar.
                IF OCCURS(",", loc_cColsCab) != OCCURS(",", loc_cTiposCab) ;
                   OR OCCURS(",", loc_cColsItn) != OCCURS(",", loc_cTiposItn) ;
                   OR OCCURS(",", loc_cColsHst) != OCCURS(",", loc_cTiposHst)
                    THIS.this_cMensagemErro = "Listas de colunas e tipos " + ;
                        "default fora de sincronia em " + ;
                        "SigIdVfnBO.GravarConferencia."
                    loc_lSegue = .F.
                ELSE
                    loc_cValsCab = THIS.MontarValoresPadrao(loc_cTiposCab)
                    loc_cValsItn = THIS.MontarValoresPadrao(loc_cTiposItn)
                    loc_cValsHst = THIS.MontarValoresPadrao(loc_cTiposHst)
                ENDIF
            ENDIF

            *-- 4) Montagem do lote
            IF loc_lSegue
                loc_cTipoS = IIF(THIS.ChaveOperacaoEhKH(), "K", "S")
                loc_cTipoE = IIF(THIS.ChaveOperacaoEhKH(), "H", "E")

                TEXT TO loc_cBatch TEXTMERGE NOSHOW
SET NOCOUNT ON;
DECLARE @nivel4c int = @@TRANCOUNT;
IF @nivel4c = 0 BEGIN TRANSACTION
ELSE SAVE TRANSACTION Vfn4c;
BEGIN TRY
                ENDTEXT

                loc_cChaveAnt   = ""
                loc_nItem       = 0
                loc_nNume       = 0
                loc_cEmpDopNums = ""
                loc_cEmpGruEstO = ""
                loc_cEmpGruEstD = ""

                FOR loc_nI = 1 TO loc_nLinhas
                    loc_nBarra    = loc_aItens[loc_nI, 1]
                    loc_cPro      = loc_aItens[loc_nI, 2]
                    loc_nQtde     = loc_aItens[loc_nI, 3]
                    loc_cGrupoLin = loc_aItens[loc_nI, 4]
                    loc_cContaLin = loc_aItens[loc_nI, 5]

                    *-- Chaves POSICIONAIS (regra #42): PADR na largura da
                    *-- COLUNA, nunca ALLTRIM.
                    loc_cChaveAtual = PADR(loc_cGrupoLin, 10) + PADR(loc_cContaLin, 10)

                    IF !(loc_cChaveAtual == loc_cChaveAnt)
                        *-- Novo cabecalho de movimento (xCabec do legado)
                        *-- _Nume = fGerUniqueKey(Alltrim(_Dope) + _Empr)
                        loc_nNume = THIS.ProximoNumeroMovimento(loc_cDope, loc_cEmps)

                        IF loc_nNume = 0
                            *-- fGerUniqueKey devolve 0 quando o contador de
                            *-- SIGSYSEQ nao pode ser lido. Gravar numes = 0
                            *-- colidiria com o proximo movimento, entao a
                            *-- gravacao inteira para aqui.
                            THIS.this_cMensagemErro = "N" + CHR(227) + "o foi " + ;
                                "poss" + CHR(237) + "vel gerar o n" + CHR(250) + ;
                                "mero do movimento (SIGSYSEQ)."
                            loc_lSegue = .F.
                            EXIT
                        ENDIF

                        *-- empdopnums char(29) = emps(3) + dopes(20) + Str(numes,6)
                        loc_cEmpDopNums = loc_cEmps + PADR(loc_cDope, 20) + ;
                                          STR(loc_nNume, 6)

                        *-- empgruests char(23) = emps(3) + grupo(10) + conta(10)
                        loc_cEmpGruEstO = loc_cEmps + ;
                                          PADR(ALLTRIM(THIS.this_cGrupoNec), 10) + ;
                                          PADR(ALLTRIM(THIS.this_cContaNec), 10)
                        loc_cEmpGruEstD = loc_cEmps + PADR(loc_cGrupoLin, 10) + ;
                                          PADR(loc_cContaLin, 10)

                        TEXT TO loc_cParte TEXTMERGE NOSHOW
    INSERT INTO SigMvCab (emps, dopes, numes, mascnum, datas, datars, usuars, grupoos, contaos, grupods, contads, empdopnums, cidchaves, dtalts, empgopnums, notas, <<loc_cColsCab>>)
    VALUES (<<EscaparSQL(loc_cEmps)>>, <<EscaparSQL(loc_cDope)>>, <<FormatarNumeroSQL(loc_nNume, 0)>>, <<EscaparSQL(LEFT(fGerMascara(loc_nNume), 10))>>, <<FormatarDataSQL(loc_tAgora)>>, <<FormatarDataSQL(loc_tAgora)>>, <<EscaparSQL(THIS.UsuarioGravacao())>>, <<EscaparSQL(ALLTRIM(THIS.this_cGrupoNec))>>, <<EscaparSQL(ALLTRIM(THIS.this_cContaNec))>>, <<EscaparSQL(ALLTRIM(loc_cGrupoLin))>>, <<EscaparSQL(ALLTRIM(loc_cContaLin))>>, <<EscaparSQL(loc_cEmpDopNums)>>, <<EscaparSQL(THIS.NovaChaveUnica())>>, <<FormatarDataSQL(loc_tAgora)>>, <<EscaparSQL(loc_cEmps + SPACE(20) + STR(0, 6))>>, <<EscaparSQL(LEFT(ALLTRIM(NVL(par_cNota, "")), 6))>>, <<loc_cValsCab>>);
                        ENDTEXT

                        *-- TEXT ... ENDTEXT NAO emite quebra de linha no fim
                        *-- do ultimo trecho: sem o CHR(13)+CHR(10) explicito,
                        *-- a instrucao seguinte do lote cola na anterior
                        *-- (valido em T-SQL, mas qualquer comentario "--"
                        *-- futuro engoliria a linha de baixo).
                        loc_cBatch    = loc_cBatch + CHR(13) + CHR(10) + loc_cParte
                        loc_cChaveAnt = loc_cChaveAtual
                        loc_nItem     = 0
                    ENDIF

                    *-- Dados complementares do item (CursorQuery do legado)
                    IF !THIS.BuscarDadosProduto(loc_cPro)
                        loc_lSegue = .F.
                        EXIT
                    ENDIF

                    IF !THIS.BuscarCorTamEtiqueta(loc_nBarra)
                        loc_lSegue = .F.
                        EXIT
                    ENDIF

                    loc_nItem = loc_nItem + 1

                    *-- pCidC = Dtos(Date()) + _OpChave +
                    *--         Transform(fGerUniqueKey(Dtos(Date())), "@L 999999") +
                    *--         ThisForm.Sigkey        -> cidchaves char(20)
                    *-- pSeq  = fGerUniqueKey('HISTBAR')
                    *-- O legado gera um sequencial NOVO para cada um dos dois
                    *-- registros de historico: duas chamadas, nao uma.
                    loc_cCidHstS = THIS.NovaChaveHistorico(loc_cTipoS, loc_cSigKeys)
                    loc_nSeqS    = THIS.ProximoSequencialHistorico()

                    loc_cCidHstE = THIS.NovaChaveHistorico(loc_cTipoE, loc_cSigKeys)
                    loc_nSeqE    = THIS.ProximoSequencialHistorico()

                    TEXT TO loc_cParte TEXTMERGE NOSHOW
    INSERT INTO SigMvItn (citens, emps, dopes, numes, cpros, qtds, cunis, dpros, opers, codbarras, empdopnums, cidchaves, dtalts, <<loc_cColsItn>>)
    VALUES (<<FormatarNumeroSQL(loc_nItem, 0)>>, <<EscaparSQL(loc_cEmps)>>, <<EscaparSQL(loc_cDope)>>, <<FormatarNumeroSQL(loc_nNume, 0)>>, <<EscaparSQL(ALLTRIM(loc_cPro))>>, <<FormatarNumeroSQL(loc_nQtde, 3)>>, <<EscaparSQL(ALLTRIM(THIS.this_cCUniItem))>>, <<EscaparSQL(LEFT(ALLTRIM(THIS.this_cDProItem), 65))>>, <<EscaparSQL("S")>>, <<FormatarNumeroSQL(loc_nBarra, 0)>>, <<EscaparSQL(loc_cEmpDopNums)>>, <<EscaparSQL(THIS.NovaChaveUnica())>>, <<FormatarDataSQL(loc_tAgora)>>, <<loc_cValsItn>>);

    INSERT INTO SigMvHst (usuars, datas, datars, emps, empos, dopes, numes, cpros, qtds, opers, grupos, estos, codbarras, codcors, codtams, cidchaves, empdopnums, empgruests, oridopnums, seqs, <<loc_cColsHst>>)
    VALUES (<<EscaparSQL(THIS.UsuarioGravacao())>>, <<FormatarDataSQL(loc_tAgora)>>, <<FormatarDataSQL(loc_tAgora)>>, <<EscaparSQL(loc_cEmps)>>, <<EscaparSQL(loc_cEmps)>>, <<EscaparSQL(loc_cDope)>>, <<FormatarNumeroSQL(loc_nNume, 0)>>, <<EscaparSQL(ALLTRIM(loc_cPro))>>, <<FormatarNumeroSQL(loc_nQtde, 3)>>, <<EscaparSQL("S")>>, <<EscaparSQL(ALLTRIM(THIS.this_cGrupoNec))>>, <<EscaparSQL(ALLTRIM(THIS.this_cContaNec))>>, <<FormatarNumeroSQL(loc_nBarra, 0)>>, <<EscaparSQL(ALLTRIM(THIS.this_cCorItem))>>, <<EscaparSQL(ALLTRIM(THIS.this_cTamItem))>>, <<EscaparSQL(loc_cCidHstS)>>, <<EscaparSQL(loc_cEmpDopNums)>>, <<EscaparSQL(loc_cEmpGruEstO)>>, <<EscaparSQL(loc_cEmpDopNums)>>, <<FormatarNumeroSQL(loc_nSeqS, 0)>>, <<loc_cValsHst>>);

    INSERT INTO SigMvHst (usuars, datas, datars, emps, empos, dopes, numes, cpros, qtds, opers, grupos, estos, codbarras, codcors, codtams, cidchaves, empdopnums, empgruests, oridopnums, seqs, <<loc_cColsHst>>)
    VALUES (<<EscaparSQL(THIS.UsuarioGravacao())>>, <<FormatarDataSQL(loc_tAgora)>>, <<FormatarDataSQL(loc_tAgora)>>, <<EscaparSQL(loc_cEmps)>>, <<EscaparSQL(loc_cEmps)>>, <<EscaparSQL(loc_cDope)>>, <<FormatarNumeroSQL(loc_nNume, 0)>>, <<EscaparSQL(ALLTRIM(loc_cPro))>>, <<FormatarNumeroSQL(loc_nQtde, 3)>>, <<EscaparSQL("E")>>, <<EscaparSQL(ALLTRIM(loc_cGrupoLin))>>, <<EscaparSQL(ALLTRIM(loc_cContaLin))>>, <<FormatarNumeroSQL(loc_nBarra, 0)>>, <<EscaparSQL(ALLTRIM(THIS.this_cCorItem))>>, <<EscaparSQL(ALLTRIM(THIS.this_cTamItem))>>, <<EscaparSQL(loc_cCidHstE)>>, <<EscaparSQL(loc_cEmpDopNums)>>, <<EscaparSQL(loc_cEmpGruEstD)>>, <<EscaparSQL(loc_cEmpDopNums)>>, <<FormatarNumeroSQL(loc_nSeqE, 0)>>, <<loc_cValsHst>>);

    UPDATE SigOpEtq SET grupos = <<EscaparSQL(ALLTRIM(loc_cGrupoLin))>>, contas = <<EscaparSQL(ALLTRIM(loc_cContaLin))>>, dtmovs = <<FormatarDataSQL(loc_tAgora)>> WHERE cbars = <<FormatarNumeroSQL(loc_nBarra, 0)>>;
                    ENDTEXT

                    loc_cBatch = loc_cBatch + CHR(13) + CHR(10) + loc_cParte
                ENDFOR
            ENDIF

            *-- 5) Execucao do lote
            IF loc_lSegue
                TEXT TO loc_cParte TEXTMERGE NOSHOW
    IF @nivel4c = 0 COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @nivel4c = 0
    BEGIN
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    END
    ELSE
    BEGIN
        IF XACT_STATE() = 1 ROLLBACK TRANSACTION Vfn4c;
    END;
    THROW;
END CATCH
                ENDTEXT

                loc_cBatch     = loc_cBatch + CHR(13) + CHR(10) + loc_cParte
                loc_nResultado = THIS.ExecutarLote(loc_cBatch)

                IF loc_nResultado >= 0
                    THIS.this_nMovGravados = loc_nLinhas
                    THIS.this_cCidChaves   = loc_cCidHstE
                    THIS.RegistrarAuditoria("INSERT")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Favor Reinicializar o " + ;
                        "Processo!!!" + CHR(13) + CHR(13) + CapturarErroSQL()
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure
        ENDTRY

        *-- CATCH nunca silencioso (regra #9) e falha nunca muda (regra #20):
        *-- toda saida sem sucesso exibe a mensagem e marca this_lErroExibido,
        *-- para o Form nao repetir o aviso.
        IF !loc_lSucesso AND !THIS.this_lErroExibido
            IF EMPTY(THIS.this_cMensagemErro)
                THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!!"
            ENDIF

            MostrarErro(THIS.this_cMensagemErro, ;
                        "SigIdVfnBO.GravarConferencia")
            THIS.this_lErroExibido = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDFUNC

    *====================================================================
    * UsuarioGravacao - usuario que assina as colunas usuars
    * Usuar eh a PUBLIC do legado Fortyus declarada em start\config.prg;
    * gc_4c_UsuarioLogado eh a variavel da nova arquitetura (mesmo valor).
    * char(10) nas tres tabelas.
    *====================================================================
    PROTECTED FUNCTION UsuarioGravacao()
        LOCAL loc_cUsuario
        loc_cUsuario = ""

        IF TYPE("Usuar") = "C"
            loc_cUsuario = ALLTRIM(Usuar)
        ENDIF

        IF EMPTY(loc_cUsuario) AND TYPE("gc_4c_UsuarioLogado") = "C"
            loc_cUsuario = ALLTRIM(gc_4c_UsuarioLogado)
        ENDIF

        RETURN LEFT(loc_cUsuario, 10)
    ENDFUNC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigMvHst
    * Cobre TODAS as colunas NOT NULL da tabela (regra do schema, CLAUDE.md #22)
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidChaves)
                THIS.this_cCidChaves = fUniqueIds()
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigMvHst (
                    cidchaves, usuars, datas, datars, emps, empos, dopes, numes, cpros, qtds,
                    opers, grupos, estos, codbarras, codcors, codtams, empdopnums, empgruests,
                    dtalts, oridopnums, seqs, sqtds, teqtds, totas, tsqtds, units, moedas,
                    numolds, ntrans, locals, unitmeds, moedmeds, recalmeds, auditors,
                    pesos, spesos, unitmfis, bcipis, medipis
                )
                VALUES (
                    <<EscaparSQL(THIS.this_cCidChaves)>>,
                    <<EscaparSQL(THIS.this_cUsuars)>>,
                    <<FormatarDataSQL(THIS.this_dDatas)>>,
                    <<FormatarDataSQL(THIS.this_dDatars)>>,
                    <<EscaparSQL(THIS.this_cEmps)>>,
                    <<EscaparSQL(THIS.this_cEmpos)>>,
                    <<EscaparSQL(THIS.this_cDopes)>>,
                    <<FormatarNumeroSQL(THIS.this_nNumes, 0)>>,
                    <<EscaparSQL(THIS.this_cCpros)>>,
                    <<FormatarNumeroSQL(THIS.this_nQtds, 3)>>,
                    <<EscaparSQL(THIS.this_cOpers)>>,
                    <<EscaparSQL(THIS.this_cGrupos)>>,
                    <<EscaparSQL(THIS.this_cEstos)>>,
                    <<FormatarNumeroSQL(THIS.this_nCodBarras, 0)>>,
                    <<EscaparSQL(THIS.this_cCodCors)>>,
                    <<EscaparSQL(THIS.this_cCodTams)>>,
                    <<EscaparSQL(THIS.this_cEmpDopNums)>>,
                    <<EscaparSQL(THIS.this_cEmpGruEsts)>>,
                    <<FormatarDataSQL(THIS.this_dDtAlts)>>,
                    <<EscaparSQL(THIS.this_cOriDopNums)>>,
                    <<FormatarNumeroSQL(THIS.this_nSeqs, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nSqtds, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nTeqtds, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nTotas, 2)>>,
                    <<FormatarNumeroSQL(THIS.this_nTsqtds, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nUnits, 6)>>,
                    <<EscaparSQL(THIS.this_cMoedas)>>,
                    <<FormatarNumeroSQL(THIS.this_nNumolds, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nNtrans, 0)>>,
                    <<EscaparSQL(THIS.this_cLocals)>>,
                    <<FormatarNumeroSQL(THIS.this_nUnitmeds, 6)>>,
                    <<EscaparSQL(THIS.this_cMoedmeds)>>,
                    <<IIF(THIS.this_nRecalmeds = 1, 1, 0)>>,
                    <<EscaparSQL(THIS.this_cAuditors)>>,
                    <<FormatarNumeroSQL(THIS.this_nPesos, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nSpesos, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nUnitmfis, 6)>>,
                    <<FormatarNumeroSQL(THIS.this_nBcipis, 2)>>,
                    <<FormatarNumeroSQL(THIS.this_nMedipis, 6)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir hist" + CHR(243) + "rico de movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigIdVfnBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigMvHst
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigMvHst
                SET usuars     = <<EscaparSQL(THIS.this_cUsuars)>>,
                    datas      = <<FormatarDataSQL(THIS.this_dDatas)>>,
                    datars     = <<FormatarDataSQL(THIS.this_dDatars)>>,
                    emps       = <<EscaparSQL(THIS.this_cEmps)>>,
                    empos      = <<EscaparSQL(THIS.this_cEmpos)>>,
                    dopes      = <<EscaparSQL(THIS.this_cDopes)>>,
                    numes      = <<FormatarNumeroSQL(THIS.this_nNumes, 0)>>,
                    cpros      = <<EscaparSQL(THIS.this_cCpros)>>,
                    qtds       = <<FormatarNumeroSQL(THIS.this_nQtds, 3)>>,
                    opers      = <<EscaparSQL(THIS.this_cOpers)>>,
                    grupos     = <<EscaparSQL(THIS.this_cGrupos)>>,
                    estos      = <<EscaparSQL(THIS.this_cEstos)>>,
                    codbarras  = <<FormatarNumeroSQL(THIS.this_nCodBarras, 0)>>,
                    codcors    = <<EscaparSQL(THIS.this_cCodCors)>>,
                    codtams    = <<EscaparSQL(THIS.this_cCodTams)>>,
                    empdopnums = <<EscaparSQL(THIS.this_cEmpDopNums)>>,
                    empgruests = <<EscaparSQL(THIS.this_cEmpGruEsts)>>,
                    dtalts     = <<FormatarDataSQL(THIS.this_dDtAlts)>>,
                    oridopnums = <<EscaparSQL(THIS.this_cOriDopNums)>>,
                    seqs       = <<FormatarNumeroSQL(THIS.this_nSeqs, 0)>>,
                    sqtds      = <<FormatarNumeroSQL(THIS.this_nSqtds, 3)>>,
                    teqtds     = <<FormatarNumeroSQL(THIS.this_nTeqtds, 3)>>,
                    totas      = <<FormatarNumeroSQL(THIS.this_nTotas, 2)>>,
                    tsqtds     = <<FormatarNumeroSQL(THIS.this_nTsqtds, 3)>>,
                    units      = <<FormatarNumeroSQL(THIS.this_nUnits, 6)>>,
                    moedas     = <<EscaparSQL(THIS.this_cMoedas)>>,
                    numolds    = <<FormatarNumeroSQL(THIS.this_nNumolds, 0)>>,
                    ntrans     = <<FormatarNumeroSQL(THIS.this_nNtrans, 0)>>,
                    locals     = <<EscaparSQL(THIS.this_cLocals)>>,
                    unitmeds   = <<FormatarNumeroSQL(THIS.this_nUnitmeds, 6)>>,
                    moedmeds   = <<EscaparSQL(THIS.this_cMoedmeds)>>,
                    recalmeds  = <<IIF(THIS.this_nRecalmeds = 1, 1, 0)>>,
                    auditors   = <<EscaparSQL(THIS.this_cAuditors)>>,
                    pesos      = <<FormatarNumeroSQL(THIS.this_nPesos, 3)>>,
                    spesos     = <<FormatarNumeroSQL(THIS.this_nSpesos, 3)>>,
                    unitmfis   = <<FormatarNumeroSQL(THIS.this_nUnitmfis, 6)>>,
                    bcipis     = <<FormatarNumeroSQL(THIS.this_nBcipis, 2)>>,
                    medipis    = <<FormatarNumeroSQL(THIS.this_nMedipis, 6)>>
                WHERE cidchaves = <<EscaparSQL(THIS.this_cCidChaves)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar hist" + CHR(243) + "rico de movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigIdVfnBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
