*==============================================================================
* SIGMDVNDBO.prg
*
* Business Object para o form OPERACIONAL FormSIGMDVND ("Muda Vendedor").
*
* Funcao da tela (legado SIGMDVND.SCX): o usuario informa Empresa + Operacao
* (Movimentacao) + Numero, clica no botao "..." para CARREGAR o vendedor que
* esta gravado no movimento, informa o vendedor NOVO e clica em Processar para
* que o vendedor do movimento seja trocado.
*
* Tabela alterada: SigMvCab (coluna Vends char(10)), localizada pela chave
* POSICIONAL EmpDopNums char(29).
*
* Tabelas envolvidas:
*   SigMvCab  - cabecalho do movimento; coluna alterada (Vends)
*   SigCdPam  - parametros do sistema; GrPadVens = grupo padrao de vendedores
*   SigCdCli  - cadastro de contas; universo do lookup do vendedor novo
*   SigCdGcr  - grupos de conta; usado no INNER JOIN do lookup (Coletors)
*   SigCdAcJ  - acesso por job/usuario; subconsulta do lookup (Coletors = 10)
*   SigMvHst  - historico de movimento; cursor registrado pelo AddCursor do
*               Init legado (SigMvHst / CidChaves / CqSigMvHst)
*
* CHAVE POSICIONAL (CLAUDE.md regra #42): o legado monta
*   lcEdn = Padr(getEmps.Value, 3) + Padr(getDopes.Value, 20) + Str(getNumes.Value, 6)
* O padding FAZ PARTE da chave: 3 + 20 + 6 = 29 = SigMvCab.EmpDopNums char(29).
* PROIBIDO aplicar ALLTRIM nas PARTES - a chave encurta, o WHERE nunca casa e
* o UPDATE/SELECT devolve ZERO linha sem erro nenhum.
*==============================================================================

DEFINE CLASS SIGMDVNDBO AS BusinessBase

    *--------------------------------------------------------------------------
    * Campos da tela (SigMvCab)
    *--------------------------------------------------------------------------
    this_cEmps = ""                  && Empresa         - getEmps   / SigMvCab.emps  char(3)
    this_cDopes = ""                 && Movimentacao    - getDopes  / SigMvCab.dopes char(20)
    this_nNumes = 0                  && Numero          - getNumes  / SigMvCab.numes numeric(6,0)
    this_cVendedorAnterior = ""      && Vendedor Antigo - getVndAnt / SigMvCab.vends char(10) (somente leitura: When = .F. no legado)
    this_cVendedorNovo = ""          && Vendedor Novo   - getVndNew / valor gravado em SigMvCab.vends char(10)

    *--------------------------------------------------------------------------
    * Valores derivados
    *--------------------------------------------------------------------------
    this_cEmpDopNums = ""            && Chave posicional char(29) = PADR(Emps,3) + PADR(Dopes,20) + STR(Numes,6)
    this_cGrupoPadraoVendedores = "" && SigCdPam.GrPadVens char(10) - filtro obrigatorio do lookup de vendedor
    this_cRazaoVendedorNovo = ""     && SigCdCli.rclis char(50) do vendedor escolhido - exibicao do lookup, fora do UPDATE
    this_cMensagemLog = ""           && Texto do log de alteracao, no padrao do fGravarLog legado

    *--------------------------------------------------------------------------
    * Larguras das colunas no schema (origem da chave posicional).
    * Mantidas como propriedade para que a montagem da chave use o PADR com a
    * largura REAL da coluna, e para que a soma possa ser conferida contra os
    * 29 caracteres de SigMvCab.EmpDopNums.
    *--------------------------------------------------------------------------
    this_nTamEmps = 3                && SigMvCab.emps  char(3)
    this_nTamDopes = 20              && SigMvCab.dopes char(20)
    this_nTamNumes = 6               && STR(numes, 6) - SigMvCab.numes numeric(6,0)
    this_nTamChave = 29              && SigMvCab.empdopnums char(29) = 3 + 20 + 6

    *--------------------------------------------------------------------------
    * Estado
    *--------------------------------------------------------------------------
    this_lVendedorAnteriorCarregado = .F.  && .T. apos localizar o movimento e ler o vendedor atual
    this_lParametrosCarregados = .F.       && .T. apos ler SigCdPam.GrPadVens com sucesso

    *--------------------------------------------------------------------------
    * Cursores que este BO popula/consome (sem repetir literais no Form)
    *--------------------------------------------------------------------------
    this_cCursorParametros = "cursor_4c_Pam"          && LocalPam   - SigCdPam (GrPadVens)
    this_cCursorMovimento = "cursor_4c_MvCab"         && LocalMvCab - SigMvCab (Vends do movimento informado)
    this_cCursorVendedores = "cursor_4c_Vendedores"   && CrSigVends - universo do lookup de vendedor
    this_cCursorHistorico = "cursor_4c_Historico"     && CqSigMvHst - SigMvHst (AddCursor do Init legado)

    *--------------------------------------------------------------------------
    * Tabelas secundarias
    *--------------------------------------------------------------------------
    this_cTabelaHistorico = "SigMvHst"   && Tabela do AddCursor do Init legado
    this_cTabelaParametros = "SigCdPam"  && Parametros do sistema (GrPadVens)
    this_cTabelaContas = "SigCdCli"      && Cadastro de contas (universo do vendedor)

    *==========================================================================
    * Init - Construtor
    *
    * Nunca devolve .F.: no sistema novo o Form eh criado com CREATEOBJECT e um
    * Init de BO retornando .F. derruba a instanciacao do proprio Form. As
    * recusas do Init legado (sem conexao, GrPadVens vazio) sao condicoes de
    * AMBIENTE/dado, verificadas pelo Form no momento de usar, com a mensagem
    * em this_cMensagemErro.
    *==========================================================================
    PROCEDURE Init()
        DODEFAULT()

        *-- Nomes CORRETOS das propriedades herdadas de BusinessBase
        THIS.this_cTabela = "SigMvCab"
        THIS.this_cCampoChave = "EmpDopNums"

        RETURN .T.
    ENDPROC

    *==========================================================================
    * MontarChaveEmpDopNums - Monta a chave POSICIONAL de SigMvCab
    *
    *   par_cEmps  - codigo da empresa   (SigMvCab.emps  char(3))
    *   par_cDopes - codigo da operacao  (SigMvCab.dopes char(20))
    *   par_nNumes - numero do movimento (SigMvCab.numes numeric(6,0))
    *
    * Equivalente literal ao legado:
    *   Padr(getEmps.Value, 3) + Padr(getDopes.Value, 20) + Str(getNumes.Value, 6)
    *
    * O PADDING faz parte da chave (CLAUDE.md regra #42): aplicar ALLTRIM nas
    * partes produz chave curta que nunca casa com o valor gravado, e o
    * SELECT/UPDATE devolve ZERO linha em silencio. Argumento omitido cai na
    * propriedade correspondente do proprio BO.
    *==========================================================================
    FUNCTION MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_cChave

        loc_cEmps = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, THIS.this_cEmps)
        loc_cDopes = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, THIS.this_cDopes)
        loc_nNumes = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, THIS.this_nNumes)

        *-- PADR nas partes com a largura da COLUNA; STR fixo em 6 posicoes
        loc_cChave = PADR(loc_cEmps, THIS.this_nTamEmps) + ;
                     PADR(loc_cDopes, THIS.this_nTamDopes) + ;
                     STR(loc_nNumes, THIS.this_nTamNumes)

        RETURN loc_cChave
    ENDFUNC

    *==========================================================================
    * ObterChavePrimaria - Chave usada pela auditoria de BusinessBase
    *==========================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN THIS.MontarChaveEmpDopNums()
    ENDFUNC

    *==========================================================================
    * CarregarDoCursor - Mapeia as colunas do cursor_4c_MvCab (populado por
    * BuscarMovimento) para as propriedades de exibicao. O cursor so traz as
    * duas colunas que o legado le em CursorQuery('SigMvCab', 'LocalMvCab',
    * 'EmpDopNums', lcEdn, 'Vends') - a chave e o vendedor atual do movimento.
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cEmpDopNums = ALLTRIM(TratarNulo(empdopnums, ""))
            THIS.this_cVendedorAnterior = ALLTRIM(TratarNulo(vends, ""))

            THIS.this_lVendedorAnteriorCarregado = .T.
            THIS.this_lNovoRegistro = .F.
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BuscarMovimento - Localiza o movimento pela chave POSICIONAL e carrega
    * o vendedor atual (getVndAnt do legado). Equivalente a btnCarregar.Click:
    *
    *   lcEdn = Padr(getEmps.Value,3) + Padr(getDopes.Value,20) + Str(getNumes.Value,6)
    *   ThisForm.poDataMgr.CursorQuery('SigMvCab','LocalMvCab','EmpDopNums',lcEdn,'Vends')
    *   If Not Used('LocalMvCab') Or Reccount('LocalMvCab') < 1
    *       MessageBox('A Operacao Informada Nao foi localizada!!!', ...)
    *   Else
    *       getVndAnt.Value = LocalMvCab.Vends
    *
    * Metodo PUBLIC (regra #51): o Form chama direto, de fora do BO.
    *
    * Parametros omitidos reaproveitam o que ja estiver em this_cEmps/
    * this_cDopes/this_nNumes (chamada sem argumento, so para re-executar a
    * mesma busca).
    *==========================================================================
    FUNCTION BuscarMovimento(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cChave, loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        THIS.this_cMensagemErro = ""
        THIS.this_lVendedorAnteriorCarregado = .F.

        THIS.this_cEmps = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, THIS.this_cEmps)
        THIS.this_cDopes = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, THIS.this_cDopes)
        THIS.this_nNumes = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, THIS.this_nNumes)

        TRY
            loc_cChave = THIS.MontarChaveEmpDopNums()
            THIS.this_cEmpDopNums = loc_cChave

            IF USED(THIS.this_cCursorMovimento)
                USE IN (THIS.this_cCursorMovimento)
            ENDIF

            loc_cSQL = "SELECT empdopnums, vends FROM SigMvCab WHERE empdopnums = " + ;
                EscaparSQL(loc_cChave)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorMovimento)

            IF loc_nResultado > 0 AND USED(THIS.this_cCursorMovimento) AND ;
                    RECCOUNT(THIS.this_cCursorMovimento) > 0
                THIS.CarregarDoCursor(THIS.this_cCursorMovimento)
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "A opera" + CHR(231) + CHR(227) + "o informada n" + ;
                    CHR(227) + "o foi localizada!!!"
            ENDIF

            IF USED(THIS.this_cCursorMovimento)
                USE IN (THIS.this_cCursorMovimento)
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * Atualizar - Grava a troca do vendedor (btnConfirmar.Click, linha a
    * linha):
    *   1) Log no padrao do fGravarLog legado (wrapper no-op - a auditoria de
    *      fato eh RegistrarAuditoria/LogAuditoria, abaixo)
    *   2) UPDATE SigMvCab SET Vends = <novo> WHERE EmpDopNums = <chave>
    *   3) RegistrarAuditoria("UPDATE") + commit, ou rollback em caso de falha
    *
    * Exige que BuscarMovimento() ja tenha localizado o movimento (o legado
    * so chega ao Update depois do botao "..." ter preenchido getVndAnt).
    * NUNCA RETURN dentro do TRY/CATCH (regra #1) - loc_lContinuar decide o
    * fluxo, e o commit/rollback eh definido uma unica vez no fim.
    *==========================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_lContinuar, loc_oErro, loc_cMsgLog

        loc_lSucesso = .F.

        IF !THIS.this_lVendedorAnteriorCarregado OR EMPTY(ALLTRIM(NVL(THIS.this_cEmpDopNums, "")))
            THIS.this_cMensagemErro = "A movimenta" + CHR(231) + CHR(227) + "o ainda n" + ;
                CHR(227) + "o foi localizada."
            RETURN .F.
        ENDIF

        loc_lContinuar = .T.

        TRY
            *-- 1) Log no padrao do legado: fGravarLog('T', 'SIGMDVND',
            *--    'ALTERAR', lcMsg, Usuar) (btnConfirmar.Click:618-620)
            loc_cMsgLog = "Vendedor : " + ALLTRIM(THIS.this_cEmpDopNums) + " *** Anterior(" + ;
                ALLTRIM(THIS.this_cVendedorAnterior) + "," + ALLTRIM(THIS.this_cVendedorNovo) + ") *** "
            THIS.this_cMensagemLog = loc_cMsgLog
            fGravarLog("T", "SIGMDVND", "ALTERAR", loc_cMsgLog, gc_4c_UsuarioLogado)

            *-- 2) UPDATE SigMvCab (btnConfirmar.Click:622)
            loc_cSQL = "UPDATE SigMvCab SET vends = " + EscaparSQL(THIS.this_cVendedorNovo) + ;
                " WHERE empdopnums = " + EscaparSQL(THIS.this_cEmpDopNums)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado < 0
                THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                    "vel gravar o vendedor:" + CHR(13) + CapturarErroSQL()
                MsgErro(THIS.this_cMensagemErro, "Erro SQL")
                THIS.this_lErroExibido = .T.
                loc_lContinuar = .F.
            ENDIF

            *-- 3) Auditoria + commit/rollback (btnConfirmar.Click:623-638)
            IF loc_lContinuar
                THIS.RegistrarAuditoria("UPDATE")
                SQLCOMMIT(gnConnHandle)
                THIS.this_cVendedorAnterior = THIS.this_cVendedorNovo
                loc_lSucesso = .T.
            ELSE
                SQLROLLBACK(gnConnHandle)
            ENDIF
        CATCH TO loc_oErro
            SQLROLLBACK(gnConnHandle)
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message, "Erro")
            THIS.this_lErroExibido = .T.
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarParametros - Le SigCdPam.grpadvens (grupo padrao de vendedores)
    *
    * Equivalente ao trecho final do Init legado:
    *   ThisForm.poDataMgr.CursorQuery([SigCdPam],[LocalPam],.f.,.f.,[GrPadVens])
    *   Go Top In LocalPam
    *   If Empty(LocalPam.GrPadVens) -> recusa a tela
    *
    * SigCdPam eh tabela de parametros de LINHA UNICA: nao leva WHERE Emps
    * (a coluna nao existe la). Devolve .T. quando a leitura TEVE SUCESSO -
    * grupo vazio eh dado valido lido com sucesso, e quem decide recusar a
    * tela eh o Form, com a mensagem do legado.
    *
    * Metodo PUBLIC (regra #51): o Form chama direto, de fora do BO.
    *==========================================================================
    FUNCTION CarregarParametros()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        THIS.this_cMensagemErro = ""
        THIS.this_lParametrosCarregados = .F.

        TRY
            IF USED(THIS.this_cCursorParametros)
                IF CURSORGETPROP("Buffering", THIS.this_cCursorParametros) > 1
                    TABLEREVERT(.T., THIS.this_cCursorParametros)
                ENDIF
                USE IN (THIS.this_cCursorParametros)
            ENDIF

            loc_cSQL = "SELECT grpadvens FROM SigCdPam"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorParametros)

            IF loc_nResultado > 0 AND USED(THIS.this_cCursorParametros) AND ;
                    RECCOUNT(THIS.this_cCursorParametros) > 0
                SELECT (THIS.this_cCursorParametros)
                GO TOP
                THIS.this_cGrupoPadraoVendedores = ALLTRIM(TratarNulo(grpadvens, ""))
                THIS.this_lParametrosCarregados = .T.
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!!"
            ENDIF

            IF USED(THIS.this_cCursorParametros)
                USE IN (THIS.this_cCursorParametros)
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message, "Erro ao ler os par" + CHR(226) + ;
                    "metros do sistema (SigCdPam)")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *-- Inserir() NAO e sobrescrito: o legado (btnConfirmar.Click) so altera
    *-- o Vends de um SigMvCab que JA existe (localizado por BuscarMovimento) -
    *-- nunca cria um cabecalho de movimento novo. O comportamento herdado da
    *-- BusinessBase para Inserir() permanece o correto.

ENDDEFINE

*-- Fim de SIGMDVNDBO.prg
