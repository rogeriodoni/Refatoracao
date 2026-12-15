*====================================================================
* SigIdIsrBO.prg
*
* Business Object para Cadastro de Series de RPS
* Tabela: SigCdSrp
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigIdIsrBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigCdSrp)
    this_cEmps       = ""    && emps char(3) - parte da PK (empresa)
    this_cTipos      = ""    && tipos char(5) - parte da PK
    this_cSeries     = ""    && series char(5) - parte da PK
    this_cEmpTipoSer = ""    && emptiposer char(13) - PK (Emps+Tipos+Series, posicional)
    this_cDescs      = ""    && descs char(40)
    this_cOperRets   = ""    && operrets char(20)
    this_cOperEnts   = ""    && operents char(20)
    this_nProxRps    = 0     && Nao persistido em SigCdSrp - sequencial lido/gravado em SigSySeq (Valor = Emps + "RPS" + Series)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSrp"
            THIS.this_cCampoChave = "emptiposer"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigIdIsrBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cEmpTipoSer)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *====================================================================
    PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cEmps       = TratarNulo(emps,       "C")
                THIS.this_cTipos      = TratarNulo(tipos,      "C")
                THIS.this_cSeries     = TratarNulo(series,     "C")
                THIS.this_cEmpTipoSer = TratarNulo(emptiposer, "C")
                THIS.this_cDescs      = TratarNulo(descs,      "C")
                THIS.this_cOperRets   = TratarNulo(operrets,   "C")
                THIS.this_cOperEnts   = TratarNulo(operents,   "C")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigIdIsrBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega serie de RPS pela chave posicional
    * EmpTipoSer (Emps+Tipos+Series). Reseta this_lNovoRegistro = .F.
    * apos carregar (regra Problema 22 - evita violacao de PK no Alterar)
    * e recarrega this_nProxRps via CarregarProximoRps().
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cChave)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT emps, tipos, series, emptiposer, descs," + ;
                       " operrets, operents" + ;
                       " FROM SigCdSrp" + ;
                       " WHERE emptiposer = " + EscaparSQL(PADR(ALLTRIM(par_cChave), 13))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
                loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                THIS.this_lNovoRegistro = .F.
                THIS.CarregarProximoRps()
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar s" + CHR(233) + "rie de RPS:" + CHR(13) + loException.Message, "SigIdIsrBO.CarregarPorCodigo")
        ENDTRY

        IF USED("cursor_4c_Carrega")
            USE IN cursor_4c_Carrega
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarProximoRps - Le o proximo numero de RPS de SigSySeq
    * (Valor = Emps + 'RPS' + Series, Conteudo). Espelho de leitura de
    * GravarProximoRps. Transcrito de pagina.lista.grupo_op.Click do
    * legado (SIGIDISR.SCX): getProxRps.Value = csAutoriza.Conteudo + 1,
    * ou 1 se a chave nao existir em SigSySeq.
    *====================================================================
    PROCEDURE CarregarProximoRps()
        LOCAL loc_cChave, loc_cSQL, loc_nResultado

        TRY
            loc_cChave = PADR(THIS.this_cEmps, 3) + "RPS" + PADR(THIS.this_cSeries, 5)

            loc_cSQL = "SELECT conteudo FROM SIGSYSEQ WHERE valor = " + EscaparSQL(loc_cChave)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Seq")

            IF loc_nResultado >= 0 AND USED("cursor_4c_Seq") AND RECCOUNT("cursor_4c_Seq") > 0
                SELECT cursor_4c_Seq
                THIS.this_nProxRps = conteudo + 1
            ELSE
                THIS.this_nProxRps = 1
            ENDIF

            IF USED("cursor_4c_Seq")
                USE IN cursor_4c_Seq
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar sequ" + CHR(234) + "ncia de RPS:" + CHR(13) + loException.Message, "SigIdIsrBO.CarregarProximoRps")
        ENDTRY
    ENDPROC

    *====================================================================
    * GravarProximoRps - Grava/atualiza o proximo numero de RPS em
    * SigSySeq (Valor = Emps + 'RPS' + Series, Conteudo = ProxRps - 1).
    * Transcrito de pagina.lista.grupo_op.Click + grupo_salva.salva.Click
    * do legado (SIGIDISR.SCX) - a tabela SigCdSrp NAO guarda o numero
    * do proximo RPS, quem guarda eh SigSySeq.
    *====================================================================
    PROTECTED PROCEDURE GravarProximoRps()
        LOCAL loc_cChave, loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.

        TRY
            IF (THIS.this_nProxRps - 1) < 0
                THIS.this_nProxRps = 1
            ENDIF

            loc_cChave = PADR(THIS.this_cEmps, 3) + "RPS" + PADR(THIS.this_cSeries, 5)

            loc_cSQL = "SELECT valor FROM SIGSYSEQ WHERE valor = " + EscaparSQL(loc_cChave)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ChkSeq")
            IF loc_nResultado >= 0 AND USED("cursor_4c_ChkSeq")
                loc_lExiste = (RECCOUNT("cursor_4c_ChkSeq") > 0)
                USE IN cursor_4c_ChkSeq
            ENDIF

            IF loc_lExiste
                loc_cSQL = "UPDATE SIGSYSEQ SET conteudo = " + ;
                    FormatarNumeroSQL(THIS.this_nProxRps - 1, 0) + ;
                    " WHERE valor = " + EscaparSQL(loc_cChave)
            ELSE
                loc_cSQL = "INSERT INTO SIGSYSEQ (valor, conteudo, digchecks)" + ;
                    " VALUES (" + EscaparSQL(loc_cChave) + ", " + ;
                    FormatarNumeroSQL(THIS.this_nProxRps - 1, 0) + ", 0)"
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
            IF loc_nResultado < 0
                MostrarErro("Erro ao gravar sequ" + CHR(234) + "ncia de RPS:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao gravar sequ" + CHR(234) + "ncia de RPS:" + CHR(13) + loException.Message, "SigIdIsrBO.GravarProximoRps")
        ENDTRY
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigCdSrp
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            *-- Chave posicional: Emps(3) + Tipos(5) + Series(5) = EmpTipoSer(13)
            *-- PADR obrigatorio - ALLTRIM nas partes quebraria o posicionamento
            THIS.this_cEmpTipoSer = THIS.MontarChaveEmpTipoSer()

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigCdSrp (emps, tipos, series, emptiposer, descs, operrets, operents)
                VALUES (
                    <<EscaparSQL(THIS.this_cEmps)>>,
                    <<EscaparSQL(THIS.this_cTipos)>>,
                    <<EscaparSQL(THIS.this_cSeries)>>,
                    <<EscaparSQL(THIS.this_cEmpTipoSer)>>,
                    <<EscaparSQL(THIS.this_cDescs)>>,
                    <<EscaparSQL(THIS.this_cOperRets)>>,
                    <<EscaparSQL(THIS.this_cOperEnts)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.GravarProximoRps()
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir s" + CHR(233) + "rie de RPS:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigIdIsrBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigCdSrp
    * Emps/Tipos/Series/EmpTipoSer formam a PK e nao sao editaveis em
    * modo ALTERAR no legado (getEmps/getTipos/getSeries.When = .F. fora
    * de INSERIR/PROCURAR) - por isso o UPDATE nao os toca.
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigCdSrp
                SET descs    = <<EscaparSQL(THIS.this_cDescs)>>,
                    operrets = <<EscaparSQL(THIS.this_cOperRets)>>,
                    operents = <<EscaparSQL(THIS.this_cOperEnts)>>
                WHERE emptiposer = <<EscaparSQL(THIS.this_cEmpTipoSer)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.GravarProximoRps()
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar s" + CHR(233) + "rie de RPS:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigIdIsrBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC


    *====================================================================
    * MontarChaveEmpTipoSer - Chave POSICIONAL (CLAUDE.md regra #42)
    * Emps char(3) + Tipos char(5) + Series char(5) = EmpTipoSer char(13)
    * Legado: lcChave = crSigCdSrp.Emps+crSigCdSrp.Tipos+crSigCdSrp.Series
    * (os campos do cursor JA chegam com o padding das colunas char) - por
    * isso o PADR eh obrigatorio aqui: ALLTRIM nas partes encurtaria a
    * chave, ela nunca casaria e o SELECT devolveria ZERO linhas em
    * silencio. A soma 3+5+5 = 13 = largura de emptiposer char(13).
    *====================================================================
    PROCEDURE MontarChaveEmpTipoSer()
        RETURN PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cTipos, 5) + ;
            PADR(THIS.this_cSeries, 5)
    ENDPROC

    *====================================================================
    * ExisteChave - Equivalente a poDataMgr.ChkRegister('SigCdSrp',
    * 'EmpTipoSer', lcChave) do legado (grupo_salva.salva.Click):
    * devolve .T. quando a chave JA esta cadastrada.
    * PUBLIC de proposito - o Form chama antes de gravar para reproduzir
    * a mensagem 'Serie ja cadastrada!' com o foco em getSeries (regra #51).
    *====================================================================
    PROCEDURE ExisteChave(par_cChave)
        LOCAL loc_cSQL, loc_nResultado, loc_lExiste
        loc_lExiste = .F.

        TRY
            IF VARTYPE(par_cChave) = "C" AND !EMPTY(ALLTRIM(par_cChave))
                loc_cSQL = "SELECT emptiposer FROM SigCdSrp WHERE emptiposer = " + ;
                    EscaparSQL(PADR(ALLTRIM(par_cChave), 13))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ChkSrp")
                IF loc_nResultado >= 0 AND USED("cursor_4c_ChkSrp")
                    loc_lExiste = (RECCOUNT("cursor_4c_ChkSrp") > 0)
                ENDIF

                IF USED("cursor_4c_ChkSrp")
                    USE IN cursor_4c_ChkSrp
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao verificar s" + CHR(233) + "rie de RPS:" + CHR(13) + ;
                loException.Message, "SigIdIsrBO.ExisteChave")
        ENDTRY

        RETURN loc_lExiste
    ENDPROC

    *====================================================================
    * Buscar - Carrega a lista de series de RPS em cursor_4c_Dados
    * Legado (Init do SCX): AddCursor sobre [Select * from SigCdSrp],
    * SEM WHERE - a lista abre completa. A ordem das colunas do SELECT
    * segue o pColuna do legado (regra #35b): Emps, Tipos, Series, Descs,
    * OperRets, OperEnts (+ emptiposer, que o Form usa como chave).
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                *-- Sem conexao (harness/ValidandoUI): cursor vazio so para o Grid
                IF !USED("cursor_4c_Dados")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Dados (emps C(3), tipos C(5), series C(5), ;
                        descs C(40), operrets C(20), operents C(20), emptiposer C(13))
                    SET NULL OFF
                ENDIF
                loc_lSucesso = .T.
            ELSE
                loc_cSQL = "SELECT emps, tipos, series, descs, operrets, operents," + ;
                    " emptiposer" + ;
                    " FROM SigCdSrp"

                IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
                    loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
                ENDIF

                loc_cSQL = loc_cSQL + " ORDER BY emps, tipos, series"

                *-- Fecha o alias antes do SQLEXEC. O Grid reconfigura
                *-- ColumnCount/RecordSource/ControlSource/Width/Headers logo
                *-- depois, em CarregarLista (Problema 34/48). Sem TABLEREVERT:
                *-- o cursor nasce com Buffering = 1 e TABLEREVERT ali estoura
                *-- erro 1586 (CLAUDE.md regra #52).
                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Erro ao buscar s" + CHR(233) + "ries de RPS:" + ;
                        CHR(13) + CapturarErroSQL()
                    MostrarErro(THIS.this_cMensagemErro, "Erro SQL")
                    THIS.this_lErroExibido = .T.
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar s" + CHR(233) + "ries de RPS:" + CHR(13) + ;
                loException.Message, "SigIdIsrBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ValidarDados - Transcricao das validacoes de
    * pagina.dados.grupo_salva.salva.Click do legado (SIGIDISR.SCX), que
    * so valem em INSERIR/ALTERAR. Preenche this_cMensagemErro; quem
    * EXIBE eh o ExibirFalha do BusinessBase (CLAUDE.md regra #20).
    * O Form repete estas mesmas checagens em ValidarPreAcao() porque o
    * legado tambem posiciona o FOCO no campo recusado - o que so a UI
    * sabe fazer. As duas listas tem de andar juntas.
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_cChave
        loc_lValido = .F.

        DO CASE
        CASE EMPTY(ALLTRIM(THIS.this_cEmps))
            THIS.this_cMensagemErro = "A empresa precisa ser informada..."

        CASE EMPTY(ALLTRIM(THIS.this_cTipos))
            THIS.this_cMensagemErro = "O tipo da RPS precisa ser informado..."

        CASE EMPTY(ALLTRIM(THIS.this_cSeries))
            *-- Texto transcrito do legado, inclusive o "percisa" (PILAR 1)
            THIS.this_cMensagemErro = "A s" + CHR(233) + "rie da RPS percisa ser informada..."

        CASE EMPTY(ALLTRIM(THIS.this_cOperRets))
            THIS.this_cMensagemErro = "A opera" + CHR(231) + CHR(227) + ;
                "o de retorno deve ser informada..."

        CASE EMPTY(ALLTRIM(THIS.this_cOperEnts))
            THIS.this_cMensagemErro = "A opera" + CHR(231) + CHR(227) + "o de entrada (servi" + ;
                CHR(231) + "o tomado) deve ser informada..."

        CASE ALLTRIM(THIS.this_cOperRets) == ALLTRIM(THIS.this_cOperEnts)
            THIS.this_cMensagemErro = "A opera" + CHR(231) + CHR(227) + "o de entrada (servi" + ;
                CHR(231) + "o tomado) n" + CHR(227) + "o pode ser igual a opera" + CHR(231) + ;
                CHR(227) + "o de retorno (servi" + CHR(231) + "o prestado)..."

        OTHERWISE
            loc_cChave = THIS.MontarChaveEmpTipoSer()
            IF THIS.this_lNovoRegistro AND THIS.ExisteChave(loc_cChave)
                THIS.this_cMensagemErro = "S" + CHR(233) + "rie j" + CHR(225) + " cadastrada!"
            ELSE
                loc_lValido = .T.
            ENDIF
        ENDCASE

        RETURN loc_lValido
    ENDPROC

    *====================================================================
    * LimparDados - Reseta as propriedades da entidade. Chamado por
    * BusinessBase.NovoRegistro(), por CancelarEdicao() (quando eh novo
    * registro) e por Excluir() apos a exclusao efetiva.
    *====================================================================
    PROCEDURE LimparDados()
        DODEFAULT()

        THIS.this_cEmps       = ""
        THIS.this_cTipos      = ""
        THIS.this_cSeries     = ""
        THIS.this_cEmpTipoSer = ""
        THIS.this_cDescs      = ""
        THIS.this_cOperRets   = ""
        THIS.this_cOperEnts   = ""
        THIS.this_nProxRps    = 0

        RETURN .T.
    ENDPROC

    *====================================================================
    * ExecutarExclusao - DELETE do registro em SigCdSrp
    * PROTECTED: de fora o Form chama sempre Excluir() (regra #51).
    * A sequencia em SigSySeq NAO eh removida - o legado tambem nao a
    * remove (so o grupo_salva.salva.Click a grava, em INSERIR/ALTERAR).
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSrp WHERE emptiposer = " + ;
                EscaparSQL(THIS.this_cEmpTipoSer)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao excluir s" + CHR(233) + "rie de RPS:" + CHR(13) + ;
                    CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, ;
                "SigIdIsrBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
