*==============================================================================
* SIGIDRPRBO.PRG
* Business Object para Conferencia e Reserva de Producao (SigIdRpr)
* Origem legada: SIGIDRPR.SCX
* Herda de: BusinessBase
*
* O form legado eh OPERACIONAL: o usuario digita na grade uma ou mais
* operacoes de producao (TmpEnc: Dopps + Numps), cada linha eh validada
* contra SigCdOpd (catalogo de operacoes de producao - a operacao precisa
* ter Etiqs = 1) e contra SigCdNec (ordem/necessidade de producao - precisa
* existir e ter Datas <= a data informada no campo "Data :"); ao clicar em
* "Processar" o legado abre o dialogo SigPrCpr (migrado como FormSIGPRCPR +
* SIGPRCPRBO), que faz a conferencia por leitura de codigo de barras e gera
* os documentos (SigMvCab / SigMvItn / SigMvHst) e a movimentacao das
* etiquetas em SigOpEtq.
*
* Por isso este BO nao grava documento nenhum por conta propria: ele
* resolve/valida as operacoes digitadas e monta o CONTEXTO que o dialogo
* filho consome (cursor de operacoes, data base e SigKeys). Os
* AddCursor('SigMvCab'/'SigMvItn'/'SigMvHst') do Init legado existiam para
* deixar esses cursores remotos ja ligados na data session privada que o
* dialogo filho herdava - na arquitetura nova o SIGPRCPRBO faz o proprio
* acesso, por isso as tabelas de movimento aparecem aqui apenas como
* CONTRATO documentado, nao como cursores pre-abertos.
*
* FASE 1/8: declaracao de TODAS as propriedades + Init().
*==============================================================================

DEFINE CLASS SigIdRprBO AS BusinessBase

    *==========================================================================
    * IDENTIFICACAO DA ENTIDADE
    *
    * A entidade que esta tela resolve eh a ordem/necessidade de producao
    * (SigCdNec) - eh a unica tabela que o legado consulta por chave para
    * cada linha digitada na grade (CursorQuery('SigCdNec', 'crSigCdNec',
    * 'EmpDNps', _Empr + Dopps + Str(Numps, 10))). A PK real de SigCdNec eh
    * "cidchaves" char(20) (constraint sigcdnec_cidchaves), NAO "cods".
    *==========================================================================
    this_cTabela     = "SigCdNec"
    this_cCampoChave = "cidchaves"

    *==========================================================================
    * CONTEXTO DA SESSAO (globais Fortyus que o startup novo nao pre-carrega)
    *==========================================================================
    *-- _Empr do legado -> go_4c_Sistema.cCodEmpresa (SigCdNec.Emps char(3)).
    *-- Entra CRU (sem ALLTRIM) na montagem de EmpDNps, que eh chave
    *-- POSICIONAL char(33) = Emps(3) + Dopps(20) + Str(Numps, 10).
    this_cEmpresa = ""

    *-- Usuar do legado -> gc_4c_UsuarioLogado (SigCdNec.Usuars char(10))
    this_cUsuario = ""

    *==========================================================================
    * CAMPO "Data :" (SIGIDRPR.Get_Data)
    *
    * O legado inicializa com Datetime() e compara sempre via
    * Dtos(crSigCdNec.Datas) > Dtos(ThisForm.Get_Data.Value), ou seja, com
    * precisao de DIA. Declarada como DATE ({}) porque o TextBox migrado
    * nasce com .Value = {} (DATE) e so vira DATETIME quando o valor vem do
    * SQL Server - toda leitura passa por ConverterParaData() (CLAUDE.md #16:
    * TTOD() com DATE dispara erro 11 em runtime).
    *==========================================================================
    this_dDataConferencia = {}

    *==========================================================================
    * GRADE DE OPERACOES - equivalente a TmpEnc do legado
    *
    * Legado (Load):
    *   Create Cursor TmpEnc (Dopps c(20), Numps n(10))
    *   Index On Dopps + Str(Numps, 10) Tag TmpEnc
    *
    * O nome "cursor_4c_Operacoes" eh CONTRATO com o dialogo filho:
    * SIGPRCPRBO.this_cCursorOperacoes tem esse mesmo default e o
    * SCAN FOR !EMPTY(Dopps) AND !EMPTY(Numps) la dentro le exatamente as
    * colunas Dopps e Numps - renomear qualquer um dos dois quebra a
    * conferencia sem erro nenhum na tela.
    *==========================================================================
    this_cCursorOperacoes = "cursor_4c_Operacoes"

    *-- Linha CORRENTE da grade (espelho do registro em foco em TmpEnc)
    this_cOperacao       = ""    && Dopps  c(20)
    this_nNumeroOperacao = 0     && Numps  n(10)

    *-- Total de linhas validas (Dopps e Numps preenchidos) na grade. O
    *-- "Processar" do legado faz Delete All For Empty(Dopps) Or Empty(Numps)
    *-- e exige "Ao Menos Uma Operacao Deve Ser Informada".
    this_nTotalOperacoes = 0

    *==========================================================================
    * VALOR DIGITADO NA COLUNA "Operacao" (GradeEncerra.Column1.Text1.Valid)
    *
    * O legado decide a forma de busca pelos 2 primeiros caracteres:
    *   - os dois sao digitos E o valor tem 12 caracteres -> busca por NDopps
    *     (_Chave = os 2 primeiros, _Numes = Val dos 10 ultimos)
    *   - caso contrario -> busca por Dopps (_Chave = valor inteiro, _Numes = 0)
    *==========================================================================
    this_cValorDigitado     = ""    && This.Value cru do TextBox da coluna
    this_cChaveBusca        = ""    && _Chave do legado
    this_nNumeroDigitado    = 0     && _Numes do legado
    this_lBuscaPorNumeroDop = .F.   && .T. = ordem NDopps, .F. = ordem Dopps

    *-- .T. quando a operacao/numero ja existe em outra linha da grade
    *-- ("Operacao Ja Digitada!!!" do legado, presente nas duas colunas)
    this_lOperacaoJaDigitada = .F.

    *==========================================================================
    * SigCdOpd - CATALOGO DE OPERACOES DE PRODUCAO (crSigCdOpd do legado)
    *
    * Legado (Init): CursorQuery('SigCdOpd', 'crSigCdOpd')
    *                Index On Dopps  Tag Dopps
    *                Index On NDopps Tag NDopps
    *==========================================================================
    this_cCursorOperacoesProducao = "cursor_4c_OperacoesProducao"

    this_cOpdOperacao  = ""   && dopps     char(20)
    this_nOpdNumeroDop = 0    && ndopps    numeric(3,0)
    *-- etiqs numeric(1,0): precisa ser 1, senao "Operacao Invalida!!!"
    this_nOpdEtiquetas = 0
    this_cOpdTipo      = ""   && tipos     char(10)
    this_cOpdCidChave  = ""   && cidchaves char(20)

    *==========================================================================
    * SigCdNec - ORDEM / NECESSIDADE DE PRODUCAO (crSigCdNec do legado)
    *
    * Legado (nas duas colunas da grade):
    *   CursorQuery('SigCdNec', 'crSigCdNec', 'EmpDNps',
    *               _Empr + Dopps + Str(Numps, 10))
    *   If Eof() -> "Operacao Nao Cadastrada!!!"
    *   If Dtos(Datas) > Dtos(Get_Data.Value) ->
    *               "Data do Encerramento Maior Que a Data Informada!!!"
    *==========================================================================
    this_cCursorNecessidade = "cursor_4c_Necessidade"

    *-- Chave POSICIONAL char(33) = Emps(3) + Dopps(20) + Str(Numps, 10).
    *-- O padding FAZ PARTE da chave (CLAUDE.md #42): montar com PADR
    *-- explicito, NUNCA com ALLTRIM nas partes, senao o SELECT devolve
    *-- ZERO linhas em silencio.
    this_cEmpDnps = ""         && empdnps char(33)

    this_cNecEmpresa      = ""   && emps      char(3)
    this_cNecOperacao     = ""   && dopps     char(20)
    this_nNecNumero       = 0    && numps     numeric(10,0)
    this_dNecDataEncerra  = {}   && datas     datetime (data do encerramento)
    this_nNecNumeroOP     = 0    && nops      numeric(10,0)
    this_cNecGrupoOrigem  = ""   && grupoos   char(10)
    this_cNecContaOrigem  = ""   && contaos   char(10)
    this_cNecGrupoDestino = ""   && grupods   char(10)
    this_cNecContaDestino = ""   && contads   char(10)
    this_cNecCidChave     = ""   && cidchaves char(20)

    *==========================================================================
    * SigCdPam - PARAMETROS DO SISTEMA (crSigCdPam do legado)
    *
    * Legado (Init): CursorQuery('SigCdPam', 'crSigCdPam')
    *
    * Tabela de LINHA UNICA (PK cidchaves) - NAO filtrar por empresa.
    * Estes sao os parametros que a cadeia de conferencia/reserva consome
    * (os mesmos lidos por SIGPRCPRBO.CarregarParametrosSistema).
    *==========================================================================
    this_cCursorParametros = "cursor_4c_Parametros"

    this_cGrupoConfirmacao  = ""   && gruconfs    char(10)
    this_cContaConfirmacao  = ""   && conconfs    char(10)
    this_cGrupoReserva      = ""   && grureservs  char(10)
    this_cContaReserva      = ""   && conreservs  char(10)
    this_cGrupoEstoque      = ""   && grupoests   char(10)
    this_cContaEstoque      = ""   && contaests   char(10)
    this_cOperacaoCiteItens = ""   && dopecitens  char(20)
    this_cOperacaoTransfEnc = ""   && transfencs  char(20)

    *==========================================================================
    * SigCdPac - PARAMETROS COMPLEMENTARES (crSigCdPac do legado)
    *
    * Legado (Init): CursorQuery('SigCdPac', 'crSigCdPac')
    *
    * SigKeys eh o sufixo da chave cidchaves dos documentos gerados pela
    * conferencia - o dialogo filho monta
    * DTOS(DATE()) + "S"/"E" + sequencia + SigKeys.
    *==========================================================================
    this_cCursorParametrosComplementares = "cursor_4c_ParametrosComplementares"

    this_cSigKey = ""   && sigkeys char(3)

    *==========================================================================
    * CONTRATO COM O DIALOGO FILHO (SigPrCpr -> FormSIGPRCPR / SIGPRCPRBO)
    *
    * Legado (Processar.Click): ThisForm.Enabled = .f.
    *                           Do Form SigPrCpr with ThisForm
    *
    * O cursor de leitura/baixa das etiquetas (TmpBaixa do Load legado:
    * CodBarra n(8), CPros c(14), Dopes c(20), Numes n(6), Qtde n(12,3),
    * QtdeLido n(12,3), Nops n(10), Grupods c(10), Contads c(10)) eh criado
    * e consumido pelo proprio SIGPRCPRBO (this_cCursorBaixa). O nome fica
    * declarado aqui porque eh o mesmo CONTRATO e precisa continuar batendo.
    *==========================================================================
    this_cClasseDialogoConferencia = "FormSIGPRCPR"
    this_cCursorBaixa              = "cursor_4c_Baixa"

    *-- .T. enquanto o dialogo de conferencia esta aberto (o legado desabilita
    *-- o form pai e so o reabilita quando o filho eh liberado)
    this_lConferenciaEmAndamento = .F.

    *==========================================================================
    * TABELAS DE MOVIMENTO PRE-LIGADAS PELO Init LEGADO (AddCursor)
    *
    * Legado (Init):
    *   .AddCursor('SigMvCab', 'cIdChaves', 'crSigMvCab')
    *   .AddCursor('SigMvItn', 'cIdChaves', 'crSigMvItn')
    *   .AddCursor('SigMvHst', 'cIdChaves', 'crSigMvHst')
    *
    * Sao os tres destinos de gravacao da conferencia, que na arquitetura
    * nova sao escritos por SIGPRCPRBO. Ficam declarados como contrato
    * (nome de tabela + chave) para que a cadeia nao perca a referencia.
    *==========================================================================
    this_cTabelaMovimentoCabecalho = "SigMvCab"
    this_cTabelaMovimentoItens     = "SigMvItn"
    this_cTabelaMovimentoHistorico = "SigMvHst"
    this_cChaveMovimento           = "cidchaves"

    *--------------------------------------------------------------------------
    * Init - Inicializa o Business Object
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()

        *-- Nomes CORRETOS das propriedades herdadas de BusinessBase
        THIS.this_cTabela     = "SigCdNec"
        THIS.this_cCampoChave = "cidchaves"

        *-- Contexto da sessao (equivalente a _Empr / Usuar do legado).
        *-- Os IF ficam ANINHADOS de proposito: VFP9 nao faz short-circuit em
        *-- AND/OR, entao "TYPE(...) = 'O' AND !ISNULL(go_4c_Sistema)" avaliaria
        *-- o segundo termo mesmo com a global inexistente e estouraria
        *-- "Variable GO_4C_SISTEMA is not found".
        IF TYPE("go_4c_Sistema") = "O"
            IF !ISNULL(go_4c_Sistema)
                THIS.this_cEmpresa = TratarNulo(go_4c_Sistema.cCodEmpresa, "")
            ENDIF
        ENDIF

        IF TYPE("gc_4c_UsuarioLogado") = "C"
            THIS.this_cUsuario = TratarNulo(gc_4c_UsuarioLogado, "")
        ENDIF

        *-- Data base da conferencia: o legado faz .Get_Data.Value = Datetime()
        *-- no Init. Todas as comparacoes usam DTOS(), logo DATE eh equivalente
        *-- e evita o erro 11 de TTOD() com DATE (CLAUDE.md #16).
        THIS.this_dDataConferencia = DATE()

        *-- Nomes de cursor nunca podem ficar vazios: o dialogo filho resolve o
        *-- cursor de operacoes pelo NOME (SELECT (this_cCursorOperacoes)).
        IF EMPTY(THIS.this_cCursorOperacoes)
            THIS.this_cCursorOperacoes = "cursor_4c_Operacoes"
        ENDIF

        IF EMPTY(THIS.this_cCursorOperacoesProducao)
            THIS.this_cCursorOperacoesProducao = "cursor_4c_OperacoesProducao"
        ENDIF

        IF EMPTY(THIS.this_cCursorNecessidade)
            THIS.this_cCursorNecessidade = "cursor_4c_Necessidade"
        ENDIF

        IF EMPTY(THIS.this_cCursorParametros)
            THIS.this_cCursorParametros = "cursor_4c_Parametros"
        ENDIF

        IF EMPTY(THIS.this_cCursorParametrosComplementares)
            THIS.this_cCursorParametrosComplementares = "cursor_4c_ParametrosComplementares"
        ENDIF

        IF EMPTY(THIS.this_cCursorBaixa)
            THIS.this_cCursorBaixa = "cursor_4c_Baixa"
        ENDIF

        *-- Tela de processamento: nasce fora de edicao de registro
        THIS.this_lEmEdicao               = .F.
        THIS.this_lNovoRegistro           = .F.
        THIS.this_lDadosAlterados         = .F.
        THIS.this_cMensagemErro           = ""
        THIS.this_lErroExibido            = .F.
        THIS.this_nTotalOperacoes         = 0
        THIS.this_lOperacaoJaDigitada     = .F.
        THIS.this_lConferenciaEmAndamento = .F.

        RETURN .T.
    ENDPROC

    *==========================================================================
    * FASE 2/8 - ACESSO A DADOS E CONTRATO CRUD
    *==========================================================================

    *--------------------------------------------------------------------------
    * MontarEmpDnps - chave POSICIONAL de SigCdNec.empdnps char(33)
    *
    * Legado (nas duas colunas da grade):
    *   ThisForm.poDataMgr.CursorQuery('SigCdNec', 'crSigCdNec', 'EmpDNps',
    *                                  _Empr + Dopps + Str(Numps, 10))
    *
    * Emps char(3) + Dopps char(20) + Str(Numps, 10) = 33, que bate com
    * empdnps char(33) do schema. O padding FAZ PARTE da chave (CLAUDE.md #42):
    * ALLTRIM nas partes encurta a chave, o SELECT devolve ZERO linhas em
    * silencio e a tela passa a dizer "Operacao Nao Cadastrada" para operacao
    * que existe. Por isso PADR explicito, NUNCA ALLTRIM.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE MontarEmpDnps(par_cEmps, par_cDopps, par_nNumps)
        RETURN PADR(par_cEmps, 3) + PADR(par_cDopps, 20) + STR(par_nNumps, 10)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConsultarRegistro - equivalente ao
    * ThisForm.poDataMgr.CursorQuery(tabela, alias, campoChave, valor, campos)
    * do legado: SELECT <campos> FROM <tabela> WHERE <condicao> INTO <alias>.
    *
    * Fecha o alias anterior ANTES do SQLEXEC: reconsultar por cima de um alias
    * aberto com buffer sujo estoura "Table buffer contains uncommitted
    * changes". O fechamento eh so USE IN - TABLEREVERT sem buffering dispara
    * o erro 1586 (CLAUDE.md #52), e USE IN fecha o alias mesmo com buffer
    * sujo, entao o TABLEREVERT nunca foi necessario aqui.
    *
    * Devolve .T. apenas quando a consulta teve sucesso E trouxe pelo menos 1
    * linha - eh o equivalente ao "If Not Eof()" que cerca cada CursorQuery no
    * legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConsultarRegistro(par_cTabela, par_cAlias, par_cWhere, par_cCampos)
        LOCAL loc_cSQL, loc_nResultado, loc_cCampos, loc_lSucesso

        loc_lSucesso = .F.

        *-- Handle invalido dispara EXCECAO no SQLEXEC (nao devolve -1), por
        *-- isso o guard vem antes e nao depois. Os IF ficam ANINHADOS porque
        *-- VFP9 nao faz short-circuit em AND.
        IF TYPE("gnConnHandle") = "N"
            IF gnConnHandle > 0
                IF USED(par_cAlias)
                    USE IN (par_cAlias)
                ENDIF

                loc_cCampos = IIF(VARTYPE(par_cCampos) = "C" AND !EMPTY(par_cCampos), par_cCampos, "*")

                loc_cSQL = "SELECT " + loc_cCampos + ;
                           " FROM " + par_cTabela + ;
                           " WHERE " + par_cWhere

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cAlias)

                IF loc_nResultado < 0
                    THIS.this_cMensagemErro = "Erro ao consultar " + par_cTabela + CHR(13) + CapturarErroSQL()
                ELSE
                    IF USED(par_cAlias)
                        loc_lSucesso = (RECCOUNT(par_cAlias) > 0)
                    ENDIF
                ENDIF
            ELSE
                THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados indispon" + CHR(237) + "vel."
            ENDIF
        ELSE
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados indispon" + CHR(237) + "vel."
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarCursorOperacoes - equivalente ao Load legado:
    *   Create Cursor TmpEnc (Dopps c(20), Numps n(10))
    *   Index On Dopps + Str(Numps, 10) Tag TmpEnc
    *   Set Order To
    *   Append Blank
    *
    * Os nomes das colunas (Dopps / Numps) sao CONTRATO: o SIGPRCPRBO le este
    * cursor com SCAN FOR !EMPTY(Dopps) AND !EMPTY(Numps) e monta a chave do
    * documento a partir delas - renomear qualquer uma quebra a conferencia
    * sem erro nenhum na tela.
    *
    * Idempotente de proposito: com o alias JA aberto o metodo nao recria nada.
    * Recriar fecharia o alias que o Grid usa como RecordSource, o que zera o
    * ColumnCount e destroi o que foi posto nas Columns por AddObject.
    *--------------------------------------------------------------------------
    PROCEDURE CriarCursorOperacoes()
        LOCAL loc_lSucesso, loc_oErro, loc_cAlias

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoes

        TRY
            IF USED(loc_cAlias)
                *-- Alias ja ligado ao Grid: preservar
                loc_lSucesso = .T.
            ELSE
                CREATE CURSOR (loc_cAlias) (Dopps C(20), Numps N(10))
                SELECT (loc_cAlias)
                INDEX ON Dopps + STR(Numps, 10) TAG TmpEnc
                SET ORDER TO
                APPEND BLANK
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CriarCursorOperacoes")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCursorOperacoes - devolve a grade ao estado inicial do Load legado
    * (uma unica linha em branco), SEM fechar o alias, para nao derrubar o
    * RecordSource do Grid.
    *
    * Usa DELETE ALL + APPEND BLANK, e nao ZAP: ZAP em data session privada
    * (o form eh DataSession = 2) trava o VFP9.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCursorOperacoes()
        LOCAL loc_lSucesso, loc_oErro, loc_cAlias

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoes

        TRY
            IF USED(loc_cAlias)
                SELECT (loc_cAlias)
                SET DELETED ON
                DELETE ALL
                APPEND BLANK
                GO TOP
                loc_lSucesso = .T.
            ELSE
                loc_lSucesso = THIS.CriarCursorOperacoes()
            ENDIF

            THIS.this_cOperacao           = ""
            THIS.this_nNumeroOperacao     = 0
            THIS.this_nTotalOperacoes     = 0
            THIS.this_lOperacaoJaDigitada = .F.
            THIS.this_cValorDigitado      = ""
            THIS.this_cChaveBusca         = ""
            THIS.this_nNumeroDigitado     = 0
            THIS.this_lBuscaPorNumeroDop  = .F.
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em LimparCursorOperacoes")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarParametros - equivalente aos dois CursorQuery do Init legado:
    *   ThisForm.poDataMgr.CursorQuery('SigCdPam', 'crSigCdPam')
    *   ThisForm.poDataMgr.CursorQuery('SigCdPac', 'crSigCdPac')
    *
    * SigCdPam e SigCdPac sao tabelas de LINHA UNICA (PK cidchaves) - NAO
    * levam filtro por empresa, igual ao legado, que consulta sem Where.
    * Sao os mesmos parametros que o dialogo de conferencia consome.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarParametros()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF THIS.ConsultarRegistro("SigCdPam", THIS.this_cCursorParametros, "1 = 1", ;
                    "GruConfs, ConConfs, GruReservs, ConReservs, GrupoEsts, ContaEsts, DopeCitens, TransfEncs")

                SELECT (THIS.this_cCursorParametros)
                THIS.this_cGrupoConfirmacao  = TratarNulo(GruConfs, "")
                THIS.this_cContaConfirmacao  = TratarNulo(ConConfs, "")
                THIS.this_cGrupoReserva      = TratarNulo(GruReservs, "")
                THIS.this_cContaReserva      = TratarNulo(ConReservs, "")
                THIS.this_cGrupoEstoque      = TratarNulo(GrupoEsts, "")
                THIS.this_cContaEstoque      = TratarNulo(ContaEsts, "")
                THIS.this_cOperacaoCiteItens = TratarNulo(DopeCitens, "")
                THIS.this_cOperacaoTransfEnc = TratarNulo(TransfEncs, "")
                loc_lSucesso = .T.
            ELSE
                IF EMPTY(THIS.this_cMensagemErro)
                    THIS.this_cMensagemErro = "Configura" + CHR(231) + CHR(227) + "o de Par" + CHR(226) + ;
                        "metros do Sistema N" + CHR(227) + "o Encontrado!!!"
                ENDIF
            ENDIF

            *-- SigKeys (SigCdPac) eh o sufixo da chave cidchaves dos documentos
            *-- gerados pela conferencia. No legado o Init le crSigCdPac logo
            *-- depois de crSigCdPam.
            IF loc_lSucesso
                IF THIS.ConsultarRegistro("SigCdPac", THIS.this_cCursorParametrosComplementares, "1 = 1", "SigKeys")
                    SELECT (THIS.this_cCursorParametrosComplementares)
                    THIS.this_cSigKey = TratarNulo(SigKeys, "")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CarregarParametros")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * InterpretarValorDigitado - reproduz o cabecalho do Column1.Text1.Valid
    * legado, que decide a FORMA de busca pelos 2 primeiros caracteres:
    *
    *   _Oper = Left(Alltrim(This.Value), 2)
    *   If IsDigit(Left(_Oper,1)) And IsDigit(Right(_Oper,1)) And Len(...) = 12
    *       Set Order To NDopps
    *       _Chave = _Oper
    *       _Numes = Val(Right(Alltrim(This.Value), 10))
    *   Else
    *       Set Order To Dopps
    *       _Chave = This.Value
    *       _Numes = 0
    *   EndIf
    *
    * Ou seja: 12 caracteres comecando por 2 digitos sao lidos como
    * <ndopps de 2 digitos> + <numps de 10 digitos>; qualquer outra coisa eh o
    * proprio Dopps. O estado fica nas properties this_cChaveBusca /
    * this_nNumeroDigitado / this_lBuscaPorNumeroDop, que o
    * CarregarOperacaoProducao consome logo em seguida.
    *--------------------------------------------------------------------------
    PROCEDURE InterpretarValorDigitado(par_cValor)
        LOCAL loc_cValor, loc_cOper

        loc_cValor = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), "")
        loc_cOper  = LEFT(loc_cValor, 2)

        THIS.this_cValorDigitado = loc_cValor

        IF LEN(loc_cValor) = 12 AND ISDIGIT(LEFT(loc_cOper, 1)) AND ISDIGIT(RIGHT(loc_cOper, 1))
            THIS.this_lBuscaPorNumeroDop = .T.
            THIS.this_cChaveBusca        = loc_cOper
            THIS.this_nNumeroDigitado    = VAL(RIGHT(loc_cValor, 10))
        ELSE
            THIS.this_lBuscaPorNumeroDop = .F.
            THIS.this_cChaveBusca        = loc_cValor
            THIS.this_nNumeroDigitado    = 0
        ENDIF

        RETURN THIS.this_lBuscaPorNumeroDop
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarOperacaoProducao - equivalente ao Seek(_Chave) sobre crSigCdOpd
    * do Column1.Text1.Valid legado, nas duas ordens que ele usa:
    *
    *   Set Order To NDopps -> procura pelo numero da operacao (ndopps)
    *   Set Order To Dopps  -> procura pelo codigo da operacao (dopps)
    *
    * No legado os dois SEEK correm sobre o cursor crSigCdOpd inteiro, trazido
    * por CursorQuery('SigCdOpd','crSigCdOpd') SEM filtro - SigCdOpd nao tem
    * coluna de empresa, eh catalogo global, por isso aqui tambem nao entra
    * filtro de empresa.
    *
    * O ramo NDopps consulta por NUMERO: ndopps eh numeric(3,0) no schema, e o
    * que o legado le dos 2 primeiros caracteres eh justamente esse numero -
    * por isso o valor entra como VAL(), que eh a unica forma com tipo correto
    * contra a coluna numerica.
    *
    * Devolve .T. quando achou e carregou as properties this_cOpd*/this_nOpd*.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarOperacaoProducao(par_cValor)
        LOCAL loc_lSucesso, loc_oErro, loc_cWhere, loc_cAlias

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoesProducao

        TRY
            THIS.InterpretarValorDigitado(par_cValor)

            IF EMPTY(THIS.this_cChaveBusca)
                THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
            ELSE
                IF THIS.this_lBuscaPorNumeroDop
                    loc_cWhere = "ndopps = " + FormatarNumeroSQL(VAL(THIS.this_cChaveBusca), 0)
                ELSE
                    loc_cWhere = "RTRIM(dopps) = " + EscaparSQL(RTRIM(THIS.this_cChaveBusca))
                ENDIF

                IF THIS.ConsultarRegistro("SigCdOpd", loc_cAlias, loc_cWhere, ;
                        "dopps, ndopps, etiqs, tipos, cidchaves")

                    SELECT (loc_cAlias)
                    GO TOP

                    THIS.this_cOpdOperacao  = TratarNulo(dopps, "")
                    THIS.this_nOpdNumeroDop = TratarNulo(ndopps, 0)
                    THIS.this_nOpdEtiquetas = TratarNulo(etiqs, 0)
                    THIS.this_cOpdTipo      = TratarNulo(tipos, "")
                    THIS.this_cOpdCidChave  = TratarNulo(cidchaves, "")

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CarregarOperacaoProducao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarListaOperacoesProducao - popula o cursor que alimenta o browse
    * de selecao do legado:
    *
    *   loBrowse = CreateObject('fwBuscaSel', 'crSigCdOpd', 'Dopps',
    *                           This.Value, 'Movimentacoes de producao')
    *   loBrowse.AddColuna('Dopps', '', 'Movimentacao', .t., 'Dopps')
    *
    * O fwBuscaSel do legado navega o crSigCdOpd JA carregado (sem filtro) e
    * posiciona pelo valor digitado; aqui o filtro vira prefixo no SQL, com
    * fallback para a lista completa quando o prefixo nao casa nada - assim o
    * usuario nunca ve o picker vazio.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarListaOperacoesProducao(par_cFiltro)
        LOCAL loc_lSucesso, loc_oErro, loc_cFiltro, loc_cAlias, loc_cWhere

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoesProducao
        loc_cFiltro  = IIF(VARTYPE(par_cFiltro) = "C", ALLTRIM(par_cFiltro), "")

        TRY
            IF !EMPTY(loc_cFiltro)
                loc_cWhere = "dopps LIKE " + EscaparSQL(RTRIM(loc_cFiltro) + "%")
                loc_lSucesso = THIS.ConsultarRegistro("SigCdOpd", loc_cAlias, loc_cWhere, ;
                                   "dopps, ndopps, etiqs, tipos, cidchaves")
            ENDIF

            IF !loc_lSucesso
                loc_lSucesso = THIS.ConsultarRegistro("SigCdOpd", loc_cAlias, "1 = 1", ;
                                   "dopps, ndopps, etiqs, tipos, cidchaves")
            ENDIF

            IF loc_lSucesso
                SELECT (loc_cAlias)
                GO TOP
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CarregarListaOperacoesProducao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarEtiquetasOperacao - "Operacao Invalida!!!" do legado.
    *
    *   If crSigCdOpd.Etiqs <> 1
    *       =Messagebox('Operacao Invalida!!!', 32, '')
    *       Return 0
    *   EndIf
    *
    * Fica em metodo proprio porque no legado esta checagem roda SO no ramo em
    * que o SEEK falhou e o browse foi aberto - operacao digitada com acerto
    * exato NAO passa por ela. A condicao que CERCA a validacao tambem eh
    * regra, por isso quem decide chamar eh o caminho do browse, no Form.
    *
    * etiqs eh numeric(1,0) no schema, logo chega SEMPRE como numerico - a
    * comparacao eh com 1, nunca com .T.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarEtiquetasOperacao()
        LOCAL loc_lValido

        loc_lValido = (THIS.this_nOpdEtiquetas = 1)

        IF !loc_lValido
            THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarNecessidade - equivalente ao CursorQuery('SigCdNec',
    * 'crSigCdNec', 'EmpDNps', _Empr + Dopps + Str(Numps,10)) que as DUAS
    * colunas da grade executam, seguido do "If Eof()".
    *
    * Devolve .F. e deixa a mensagem "Operacao Nao Cadastrada!!!" quando a
    * ordem de producao nao existe para a empresa corrente.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarNecessidade(par_cDopps, par_nNumps)
        LOCAL loc_lSucesso, loc_oErro, loc_cChave, loc_cAlias

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorNecessidade

        TRY
            loc_cChave = THIS.MontarEmpDnps(THIS.this_cEmpresa, par_cDopps, par_nNumps)
            THIS.this_cEmpDnps = loc_cChave

            IF THIS.ConsultarRegistro("SigCdNec", loc_cAlias, ;
                    "empdnps = " + EscaparSQL(loc_cChave), ;
                    "emps, dopps, numps, datas, nops, grupoos, contaos, grupods, contads, cidchaves, empdnps")

                loc_lSucesso = THIS.CarregarDoCursor(loc_cAlias)
            ELSE
                THIS.LimparDadosNecessidade()
                THIS.this_cEmpDnps = loc_cChave
                THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o N" + CHR(227) + ;
                    "o Cadastrada!!!"
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CarregarNecessidade")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - mapeia a linha CORRENTE do cursor de SigCdNec para as
    * properties this_cNec*/this_nNec*/this_dNec*.
    *
    * SELECT (alias) ANTES de ler os campos, e campo acessado direto (sem
    * alias e sem parenteses): (variavel).campo eh sintaxe invalida em VFP9.
    * O guard de EOF eh obrigatorio - ler campo com o cursor em EOF devolve
    * valor vazio e faz o registro parecer carregado.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF VARTYPE(par_cAliasCursor) = "C" AND !EMPTY(par_cAliasCursor)
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                IF RECCOUNT(par_cAliasCursor) > 0
                    IF EOF(par_cAliasCursor) OR BOF(par_cAliasCursor)
                        GO TOP
                    ENDIF
                ENDIF

                IF !EOF(par_cAliasCursor)
                    THIS.this_cNecEmpresa      = TratarNulo(emps, "")
                    THIS.this_cNecOperacao     = TratarNulo(dopps, "")
                    THIS.this_nNecNumero       = TratarNulo(numps, 0)
                    *-- datas eh datetime NULL: ConverterParaData normaliza
                    *-- DATE/DATETIME/CHAR. TTOD() aqui dispararia o erro 11
                    *-- quando o valor chega como DATE (CLAUDE.md #16).
                    THIS.this_dNecDataEncerra  = ConverterParaData(TratarNulo(datas, {}))
                    THIS.this_nNecNumeroOP     = TratarNulo(nops, 0)
                    THIS.this_cNecGrupoOrigem  = TratarNulo(grupoos, "")
                    THIS.this_cNecContaOrigem  = TratarNulo(contaos, "")
                    THIS.this_cNecGrupoDestino = TratarNulo(grupods, "")
                    THIS.this_cNecContaDestino = TratarNulo(contads, "")
                    THIS.this_cNecCidChave     = TratarNulo(cidchaves, "")
                    THIS.this_cEmpDnps         = TratarNulo(empdnps, "")

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDadosNecessidade - zera so o bloco de SigCdNec, usado quando a
    * consulta por EmpDNps nao acha a ordem de producao. Sem isso as
    * properties ficariam com o resultado da linha ANTERIOR da grade e a
    * validacao de data compararia a data errada.
    *--------------------------------------------------------------------------
    PROCEDURE LimparDadosNecessidade()
        THIS.this_cNecEmpresa      = ""
        THIS.this_cNecOperacao     = ""
        THIS.this_nNecNumero       = 0
        THIS.this_dNecDataEncerra  = {}
        THIS.this_nNecNumeroOP     = 0
        THIS.this_cNecGrupoOrigem  = ""
        THIS.this_cNecContaOrigem  = ""
        THIS.this_cNecGrupoDestino = ""
        THIS.this_cNecContaDestino = ""
        THIS.this_cNecCidChave     = ""
        THIS.this_cEmpDnps         = ""

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDataEncerramento - "Data do Encerramento Maior Que a Data
    * Informada!!!" do Column2.Text1.Valid legado:
    *
    *   If (Dtos(crSigCdNec.Datas) > Dtos(ThisForm.Get_Data.Value))
    *
    * Comparacao com precisao de DIA (eh o que DTOS faz), sobre a data que o
    * usuario informou no campo "Data :". Os dois lados passam por
    * ConverterParaData porque o valor do campo chega como DATE e o da coluna
    * como DATETIME.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDataEncerramento()
        LOCAL loc_lValido, loc_dEncerramento, loc_dInformada

        loc_dEncerramento = ConverterParaData(THIS.this_dNecDataEncerra)
        loc_dInformada    = ConverterParaData(THIS.this_dDataConferencia)

        loc_lValido = !(DTOS(loc_dEncerramento) > DTOS(loc_dInformada))

        IF !loc_lValido
            THIS.this_cMensagemErro = "Data do Encerramento Maior Que a Data Informada!!!"
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *--------------------------------------------------------------------------
    * OperacaoJaDigitada - "Operacao Ja Digitada!!!" do legado, presente nas
    * DUAS colunas da grade: procura na propria grade outra linha com o mesmo
    * par Dopps/Numps, ignorando a linha corrente.
    *
    * O legado faz Seek sobre o TAG TmpEnc e compara o RECNO com o da linha em
    * edicao; aqui o SCAN cobre o mesmo caso sem depender da ordem ativa, e o
    * RECNO corrente eh REPOSTO ao final - metodo que navega o cursor da grade
    * sem repor a posicao move a linha em foco do usuario.
    *--------------------------------------------------------------------------
    PROCEDURE OperacaoJaDigitada(par_cDopps, par_nNumps, par_nRecnoAtual)
        LOCAL loc_lAchou, loc_nRecnoOrigem, loc_nRecnoIgnorar, loc_cAlias, loc_cDopps, loc_nNumps

        loc_lAchou = .F.
        loc_cAlias = THIS.this_cCursorOperacoes
        loc_cDopps = IIF(VARTYPE(par_cDopps) = "C", RTRIM(par_cDopps), "")
        loc_nNumps = IIF(VARTYPE(par_nNumps) = "N", par_nNumps, 0)

        THIS.this_lOperacaoJaDigitada = .F.

        IF USED(loc_cAlias) AND !EMPTY(loc_cDopps)
            SELECT (loc_cAlias)
            loc_nRecnoOrigem  = RECNO()
            loc_nRecnoIgnorar = IIF(VARTYPE(par_nRecnoAtual) = "N", par_nRecnoAtual, loc_nRecnoOrigem)

            SCAN FOR RTRIM(Dopps) == loc_cDopps AND Numps = loc_nNumps
                IF RECNO() != loc_nRecnoIgnorar
                    loc_lAchou = .T.
                    EXIT
                ENDIF
            ENDSCAN

            *-- Repor a posicao da grade (vale inclusive quando o SCAN terminou
            *-- em EOF, que eh o caso em que nada foi encontrado)
            IF BETWEEN(loc_nRecnoOrigem, 1, RECCOUNT(loc_cAlias))
                GO (loc_nRecnoOrigem) IN (loc_cAlias)
            ENDIF
        ENDIF

        IF loc_lAchou
            THIS.this_lOperacaoJaDigitada = .T.
            THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o J" + CHR(225) + " Digitada!!!"
        ENDIF

        RETURN loc_lAchou
    ENDPROC

    *--------------------------------------------------------------------------
    * GravarOperacaoNaGrade - equivalente ao
    *   Replace Dopps With crSigCdOpd.Dopps, Numps With _Numes In TmpEnc
    * do Column1.Text1.Valid legado. Grava na linha indicada (default: a
    * corrente) e repoe o RECNO.
    *
    * O Dopps entra com PADR(.,20) porque a coluna da grade eh C(20) e eh ela
    * que forma a chave do documento no dialogo de conferencia.
    *--------------------------------------------------------------------------
    PROCEDURE GravarOperacaoNaGrade(par_cDopps, par_nNumps, par_nRecno)
        LOCAL loc_lSucesso, loc_cAlias, loc_nRecnoOrigem, loc_nRecnoAlvo
        LOCAL loc_cDopps, loc_nNumps

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoes
        loc_cDopps   = PADR(IIF(VARTYPE(par_cDopps) = "C", par_cDopps, ""), 20)
        loc_nNumps   = IIF(VARTYPE(par_nNumps) = "N", par_nNumps, 0)

        IF USED(loc_cAlias)
            SELECT (loc_cAlias)
            loc_nRecnoOrigem = RECNO()
            loc_nRecnoAlvo   = IIF(VARTYPE(par_nRecno) = "N", par_nRecno, loc_nRecnoOrigem)

            IF BETWEEN(loc_nRecnoAlvo, 1, RECCOUNT(loc_cAlias))
                GO (loc_nRecnoAlvo) IN (loc_cAlias)

                REPLACE Dopps WITH loc_cDopps, ;
                        Numps WITH loc_nNumps ;
                    IN (loc_cAlias)

                THIS.this_cOperacao       = RTRIM(loc_cDopps)
                THIS.this_nNumeroOperacao = loc_nNumps

                IF BETWEEN(loc_nRecnoOrigem, 1, RECCOUNT(loc_cAlias))
                    GO (loc_nRecnoOrigem) IN (loc_cAlias)
                ENDIF

                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparOperacaoDaGrade - equivalente ao
    *   Replace Dopps With ' ', Numps With 0 In TmpEnc
    * que o legado executa nas DUAS colunas logo apos "Operacao Ja Digitada".
    *--------------------------------------------------------------------------
    PROCEDURE LimparOperacaoDaGrade(par_nRecno)
        RETURN THIS.GravarOperacaoNaGrade("", 0, par_nRecno)
    ENDPROC

    *--------------------------------------------------------------------------
    * ContarOperacoesValidas - conta as linhas da grade com Dopps E Numps
    * preenchidos, que eh o criterio do Processar legado
    * (Delete All For Empty(Dopps) Or Empty(Numps) seguido de Go Top / If Eof)
    * e o MESMO criterio do SCAN FOR !EMPTY(Dopps) AND !EMPTY(Numps) do
    * dialogo de conferencia. Repoe o RECNO corrente ao final.
    *--------------------------------------------------------------------------
    PROCEDURE ContarOperacoesValidas()
        LOCAL loc_nTotal, loc_cAlias, loc_nRecnoOrigem

        loc_nTotal = 0
        loc_cAlias = THIS.this_cCursorOperacoes

        IF USED(loc_cAlias)
            SELECT (loc_cAlias)
            loc_nRecnoOrigem = RECNO()

            COUNT FOR !EMPTY(Dopps) AND !EMPTY(Numps) TO loc_nTotal

            IF BETWEEN(loc_nRecnoOrigem, 1, RECCOUNT(loc_cAlias))
                GO (loc_nRecnoOrigem) IN (loc_cAlias)
            ENDIF
        ENDIF

        THIS.this_nTotalOperacoes = loc_nTotal

        RETURN loc_nTotal
    ENDPROC

    *--------------------------------------------------------------------------
    * RemoverLinhasIncompletas - equivalente ao
    *   Select TmpEnc / Delete All For Empty(Dopps) Or Empty(Numps) / Go Top
    * do Processar legado.
    *
    * SET DELETED ON acompanha o DELETE de proposito: no legado quem liga isso
    * eh o fConfigGeral do startup, e sem ele as linhas apagadas continuariam
    * visiveis na grade e seriam lidas de novo pelo dialogo filho. Nao eh
    * restaurado depois justamente para que a grade nao volte a exibi-las.
    *--------------------------------------------------------------------------
    PROCEDURE RemoverLinhasIncompletas()
        LOCAL loc_lSucesso, loc_oErro, loc_cAlias

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoes

        TRY
            IF USED(loc_cAlias)
                SELECT (loc_cAlias)
                SET DELETED ON
                DELETE ALL FOR EMPTY(Dopps) OR EMPTY(Numps)
                GO TOP
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Grade de opera" + CHR(231) + CHR(245) + "es indispon" + ;
                    CHR(237) + "vel."
            ENDIF

            THIS.ContarOperacoesValidas()
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em RemoverLinhasIncompletas")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDados - reune as validacoes que o legado exige ANTES de entregar o
    * processamento ao dialogo de conferencia:
    *
    *   (1) Processar.Click: "Ao Menos Uma Operacao Deve Ser Informada!!!"
    *   (2) Column2.Text1.Valid, por linha: a ordem de producao tem de existir
    *       em SigCdNec ("Operacao Nao Cadastrada!!!") e a data de
    *       encerramento nao pode ser maior que a data informada
    *       ("Data do Encerramento Maior Que a Data Informada!!!")
    *
    * As mensagens sao as do legado, palavra por palavra, porque sao elas que o
    * usuario conhece. O RECNO da grade eh reposto ao final.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_cAlias, loc_nRecnoOrigem
        LOCAL loc_cDopps, loc_nNumps

        THIS.this_cMensagemErro = ""
        loc_lValido = .T.
        loc_cAlias  = THIS.this_cCursorOperacoes

        IF THIS.ContarOperacoesValidas() = 0
            loc_lValido = .F.
            THIS.this_cMensagemErro = "Ao Menos Uma Opera" + CHR(231) + CHR(227) + ;
                "o Deve Ser Informada!!!"
        ENDIF

        IF loc_lValido AND USED(loc_cAlias)
            SELECT (loc_cAlias)
            loc_nRecnoOrigem = RECNO()

            SCAN FOR !EMPTY(Dopps) AND !EMPTY(Numps)
                loc_cDopps = Dopps
                loc_nNumps = Numps

                IF THIS.CarregarNecessidade(loc_cDopps, loc_nNumps)
                    IF !THIS.ValidarDataEncerramento()
                        loc_lValido = .F.
                    ENDIF
                ELSE
                    loc_lValido = .F.
                ENDIF

                *-- CarregarNecessidade troca a area corrente (SQLEXEC) - voltar
                *-- para a grade antes de o SCAN avancar
                SELECT (loc_cAlias)

                IF !loc_lValido
                    EXIT
                ENDIF
            ENDSCAN

            IF BETWEEN(loc_nRecnoOrigem, 1, RECCOUNT(loc_cAlias))
                GO (loc_nRecnoOrigem) IN (loc_cAlias)
            ENDIF
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDados - reset completo do BO (chamado pelo Encerrar e pelo reinicio
    * do processo). Mantem o contexto de sessao (empresa/usuario) e os
    * parametros do sistema, que nao mudam durante a vida do form.
    *--------------------------------------------------------------------------
    PROCEDURE LimparDados()
        DODEFAULT()

        THIS.LimparDadosNecessidade()

        THIS.this_cOpdOperacao            = ""
        THIS.this_nOpdNumeroDop           = 0
        THIS.this_nOpdEtiquetas           = 0
        THIS.this_cOpdTipo                = ""
        THIS.this_cOpdCidChave            = ""
        THIS.this_cValorDigitado          = ""
        THIS.this_cChaveBusca             = ""
        THIS.this_nNumeroDigitado         = 0
        THIS.this_lBuscaPorNumeroDop      = .F.
        THIS.this_lOperacaoJaDigitada     = .F.
        THIS.this_cOperacao               = ""
        THIS.this_nNumeroOperacao         = 0
        THIS.this_nTotalOperacoes         = 0
        THIS.this_lConferenciaEmAndamento = .F.

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - chave do registro de SigCdNec que a grade resolveu
    * por ultimo (cidchaves char(20), constraint sigcdnec_cidchaves).
    *
    * Quando o registro ainda nao foi carregado, devolve a chave posicional
    * EmpDNps, que eh o que identifica a ordem de producao procurada. Eh este
    * valor que o RegistrarAuditoria herdado de BusinessBase grava na coluna
    * ChaveRegistro de LogAuditoria - por isso a base nao precisa ser
    * sobrescrita aqui: com a chave certa, o comportamento herdado ja esta
    * correto.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave

        loc_cChave = ALLTRIM(NVL(THIS.this_cNecCidChave, ""))

        IF EMPTY(loc_cChave)
            loc_cChave = ALLTRIM(NVL(THIS.this_cEmpDnps, ""))
        ENDIF

        RETURN loc_cChave
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir / Atualizar / ExecutarExclusao
    *
    * Esta tela NAO mantem o cadastro de SigCdNec: o legado so CONSULTA a ordem
    * de producao (CursorQuery por EmpDNps) para validar cada linha digitada, e
    * nenhum Replace/Insert/Update do dump tem SigCdNec como destino. A
    * gravacao da conferencia (SigMvCab / SigMvItn / SigMvHst e o
    * reposicionamento das etiquetas em SigOpEtq) acontece no dialogo filho
    * FormSIGPRCPR / SIGPRCPRBO, que o Processar abre com
    * "Do Form SigPrCpr with ThisForm" - e eh la que a auditoria eh registrada.
    *
    * Escrever um INSERT/UPDATE de SigCdNec aqui seria INVENTAR gravacao que o
    * legado nao faz: a lista de colunas viria de adivinhacao e um unico
    * registro gravado por engano corrompe a ordem de producao, violando o
    * PILAR 2. Por isso os tres metodos RECUSAM a operacao, explicitamente.
    *
    * O motivo de sobrescrever em vez de herdar eh a MENSAGEM: o texto herdado
    * de BusinessBase eh de desenvolvedor, e o ExibirFalha o levaria cru ate o
    * usuario. Aqui ele vira uma frase que diz o que fazer.
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        THIS.this_cMensagemErro = "A Ordem de Produ" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o " + ;
            CHR(233) + " cadastrada por esta tela." + CHR(13) + ;
            "Use o Processar para efetuar a Confer" + CHR(234) + "ncia e Reserva de Produ" + ;
            CHR(231) + CHR(227) + "o."
        RETURN .F.
    ENDPROC

    PROCEDURE Atualizar()
        THIS.this_cMensagemErro = "A Ordem de Produ" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o " + ;
            CHR(233) + " alterada por esta tela." + CHR(13) + ;
            "Use o Processar para efetuar a Confer" + CHR(234) + "ncia e Reserva de Produ" + ;
            CHR(231) + CHR(227) + "o."
        RETURN .F.
    ENDPROC

    PROTECTED PROCEDURE ExecutarExclusao()
        THIS.this_cMensagemErro = "A Ordem de Produ" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o " + ;
            CHR(233) + " exclu" + CHR(237) + "da por esta tela."
        RETURN .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - fecha os cursores que este BO abriu, equivalente ao
    * ThisForm.poDataMgr.Release do Release legado. O cursor da grade
    * (this_cCursorOperacoes) eh fechado por ULTIMO porque eh o RecordSource do
    * Grid. DODEFAULT() eh a ultima linha: sem ele a cadeia de heranca eh
    * quebrada e o BusinessBase.Destroy nao roda.
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_oErro

        TRY
            IF USED(THIS.this_cCursorNecessidade)
                USE IN (THIS.this_cCursorNecessidade)
            ENDIF

            IF USED(THIS.this_cCursorOperacoesProducao)
                USE IN (THIS.this_cCursorOperacoesProducao)
            ENDIF

            IF USED(THIS.this_cCursorParametros)
                USE IN (THIS.this_cCursorParametros)
            ENDIF

            IF USED(THIS.this_cCursorParametrosComplementares)
                USE IN (THIS.this_cCursorParametrosComplementares)
            ENDIF

            IF USED(THIS.this_cCursorOperacoes)
                USE IN (THIS.this_cCursorOperacoes)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em Destroy")
        ENDTRY

        DODEFAULT()
    ENDPROC
ENDDEFINE
