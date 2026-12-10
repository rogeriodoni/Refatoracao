*==============================================================================
* SIGATACSBO.PRG
* Business Object para Acompanhamento do Sac
* Origem legada: SigAtAcs.SCX (form generico - OPERACIONAL)
* Tipo: OPERACIONAL (consulta/apuracao de tempos de atendimento de O.S. do Sac)
* Herda de BusinessBase
*
* Tabelas envolvidas (nomes EXATOS do schema - PILAR 2):
*   SigCdSOs  Ordens de servico do Sac   (chave numos)
*   SigCdSOi  Itens/atendimentos da O.S. (numos + dtatends + hratends)
*   SigCdSCl  Classificacoes/subclasses  (codigos + csubclas)
*
* Propriedades e Init(). A carga e a apuracao usam os cursores declarados
* abaixo, que reproduzem os cursores do Init/Click do SCX legado.
*==============================================================================

DEFINE CLASS SigAtAcsBO AS BusinessBase

    *==========================================================================
    * PROPRIEDADES DE IDENTIFICACAO DA ENTIDADE
    *==========================================================================
    this_cTabela          = "SigCdSOs"      && Tabela principal (O.S. do Sac)
    this_cCampoChave      = "numos"         && PK de SigCdSOs - numeric(10,0)

    *-- Tabelas auxiliares usadas na apuracao (legado: crSigCdSOi / crSigCdSCl)
    this_cTabelaItens     = "SigCdSOi"      && Itens de atendimento da O.S.
    this_cTabelaClasses   = "SigCdSCl"      && Classificacoes e subclasses

    *==========================================================================
    * PROPRIEDADES DE FILTRO (espelham os controles da tela)
    *   getClass       -> this_cClasse     (SigCdSCl.codigos / SigCdSOs.class)
    *   Optiongroup1   -> this_nSituacao   (indice 1-based do OptionGroup)
    *   GetAbInicial   -> this_dAbInicial  (legado: GetAbInicial.Value = Ctod(""))
    *   GetAbFinal     -> this_dAbFinal
    *   GetEnInicial   -> this_dEnInicial
    *   GetEnFinal     -> this_dEnFinal
    *==========================================================================
    this_cClasse          = ""              && Classificacao - char(20)

    *-- OptionGroup de 3 botoes, com Value = 1 no SCX legado.
    *-- O valor eh o INDICE do botao marcado (1-based), nunca logico:
    *--   1 = OSs Abertas / 2 = OSs Encerradas / 3 = Todas
    this_nSituacao        = 1

    this_dAbInicial       = {}              && Abertura - data inicial
    this_dAbFinal         = {}              && Abertura - data final
    this_dEnInicial       = {}              && Encerramento - data inicial
    this_dEnFinal         = {}              && Encerramento - data final

    *==========================================================================
    * PROPRIEDADES DE DESCRICAO DO LOOKUP DE CLASSIFICACAO
    *   Browse legado (fwBuscaSel) exibe Codigos / Descs / Prazos de SigCdSCl
    *==========================================================================
    this_cDescClasse      = ""              && SigCdSCl.descs  - char(40)
    this_nPrazoClasse     = 0               && SigCdSCl.prazos - numeric(3,0)

    *==========================================================================
    * NOMES DOS CURSORES (PILAR 3 - nomes novos, cursor_4c_*)
    *   crSigCdSCl    -> cursor_4c_SubClas    subclasses + flag de selecao
    *   crSigCdSOs    -> cursor_4c_Os         O.S. selecionadas pelo filtro
    *   crSigCdSOi    -> cursor_4c_OsItens    atendimentos de uma O.S.
    *   TmpSacOs      -> cursor_4c_Apuracao   apuracao NUMERICA (minutos)
    *   TmpSacOsN     -> cursor_4c_Dados      grade exibida (colunas CHAR)
    *   crListaRemota -> cursor_4c_Busca      lookup de classificacao
    *==========================================================================
    this_cCursorDados     = "cursor_4c_Dados"
    this_cCursorApuracao  = "cursor_4c_Apuracao"
    this_cCursorSubClas   = "cursor_4c_SubClas"
    this_cCursorOs        = "cursor_4c_Os"
    this_cCursorOsItens   = "cursor_4c_OsItens"
    this_cCursorBusca     = "cursor_4c_Busca"
    this_cCursorTemp      = "cursor_4c_DadosTmp"

    *==========================================================================
    * ESTRUTURAS DINAMICAS DOS CURSORES DE APURACAO
    * O legado monta a lista de campos em tempo de execucao (lcCampos/lcCampo1),
    * porque o numero de colunas de subclasse depende da classificacao escolhida.
    *==========================================================================
    this_cEstruturaApuracao = ""            && legado: lcCampos (campos numericos)
    this_cEstruturaGrade    = ""            && legado: lcCampo1 (campos char)

    *==========================================================================
    * CONTADORES E TOTALIZADORES DA APURACAO
    *   lnSubc    -> this_nQtdSubClas         subclasses da classificacao
    *   lnSub1    -> this_nQtdSubClasUsadas   subclasses com tempo > 0 (exibidas)
    *   lnTotDias -> this_nTotalDias          soma dos dias entre abertura e encerramento
    *   lnTotGer  -> this_nTotalGeral         soma geral de minutos
    *==========================================================================
    this_nQtdSubClas        = 0
    this_nQtdSubClasUsadas  = 0
    this_nTotalDias         = 0
    this_nTotalGeral        = 0
    this_nQtdOs             = 0             && O.S. apuradas (sem linhas de total)
    this_nColunasGrade      = 0             && ColumnCount da grade: subclasses + 8

    *==========================================================================
    * DETALHE DA O.S. CORRENTE (mapeado por CarregarDoCursor a partir de
    * cursor_4c_Os - SigCdSOs). Usado quando o Form exibe o detalhe de uma
    * O.S. selecionada na grade de apuracao.
    *==========================================================================
    this_nOsNumOs      = 0
    this_cOsClasse     = ""
    this_dOsDtAberts   = {}
    this_cOsHrAberts   = ""
    this_cOsAtends     = ""
    this_dOsDtEncs     = {}
    this_cOsHrEncs     = ""
    this_cOsAtdEncs    = ""

    *==========================================================================
    * INIT - Construtor
    * Nao pode retornar .F. em condicao normal: Init do BO devolvendo falso
    * mata a instanciacao do form inteiro.
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            DODEFAULT()

            *-- Identificacao da entidade (nomes EXATOS do schema)
            THIS.this_cTabela        = "SigCdSOs"
            THIS.this_cCampoChave    = "numos"
            THIS.this_cTabelaItens   = "SigCdSOi"
            THIS.this_cTabelaClasses = "SigCdSCl"

            *-- Cursores usados pela apuracao e pela grade
            THIS.this_cCursorDados    = "cursor_4c_Dados"
            THIS.this_cCursorApuracao = "cursor_4c_Apuracao"
            THIS.this_cCursorSubClas  = "cursor_4c_SubClas"
            THIS.this_cCursorOs       = "cursor_4c_Os"
            THIS.this_cCursorOsItens  = "cursor_4c_OsItens"
            THIS.this_cCursorBusca    = "cursor_4c_Busca"
            THIS.this_cCursorTemp     = "cursor_4c_DadosTmp"

            *-- Filtros nascem vazios, como no Init legado
            *-- (GetAbInicial/GetAbFinal/GetEnInicial/GetEnFinal recebem Ctod(""))
            THIS.this_cClasse      = ""
            THIS.this_nSituacao    = 1
            THIS.this_dAbInicial   = {}
            THIS.this_dAbFinal     = {}
            THIS.this_dEnInicial   = {}
            THIS.this_dEnFinal     = {}

            THIS.this_cDescClasse  = ""
            THIS.this_nPrazoClasse = 0

            *-- Detalhe de O.S. corrente (preenchido por CarregarDoCursor)
            THIS.this_nOsNumOs    = 0
            THIS.this_cOsClasse   = ""
            THIS.this_dOsDtAberts = {}
            THIS.this_cOsHrAberts = ""
            THIS.this_cOsAtends   = ""
            THIS.this_dOsDtEncs   = {}
            THIS.this_cOsHrEncs   = ""
            THIS.this_cOsAtdEncs  = ""

            *-- Estruturas dinamicas e totalizadores zerados
            THIS.this_cEstruturaApuracao = ""
            THIS.this_cEstruturaGrade    = ""
            THIS.this_nQtdSubClas        = 0
            THIS.this_nQtdSubClasUsadas  = 0
            THIS.this_nTotalDias         = 0
            THIS.this_nTotalGeral        = 0
            THIS.this_nQtdOs             = 0
            THIS.this_nColunasGrade      = 0

            *-- Tela de consulta: nao entra em modo de edicao de registro
            THIS.this_lEmEdicao       = .F.
            THIS.this_lNovoRegistro   = .F.
            THIS.this_lDadosAlterados = .F.
            THIS.this_cMensagemErro   = ""
            THIS.this_lErroExibido    = .F.

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro("Erro ao inicializar SigAtAcsBO:" + CHR(13) + ;
                    loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
            THIS.this_lErroExibido = .T.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BO SOMENTE-LEITURA: o legado (Commandgroup1.Click) nunca grava em
    * SigCdSOs/SigCdSOi/SigCdSCl - toda escrita do SCX eh "Replace ... In"
    * sobre os cursores LOCAIS TmpSacOs/TmpSacOsN (aqui cursor_4c_Apuracao/
    * cursor_4c_Dados), nunca TABLEUPDATE nem .AddCursor remoto. Por isso
    * Inserir()/Atualizar()/ExecutarExclusao() nao sao sobrescritos aqui: o
    * comportamento padrao herdado de BusinessBase ja eh o correto.
    *==========================================================================

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Mapeia o registro corrente de cursor_4c_Os
    * (SigCdSOs) para as propriedades this_nOs*/this_cOs*/this_dOs*. Usado
    * quando o Form exibe o detalhe de uma O.S. selecionada na grade.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF !EMPTY(par_cAliasCursor) AND USED(par_cAliasCursor) AND !EOF(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_nOsNumOs    = NVL(numos, 0)
            THIS.this_cOsClasse   = TratarNulo(class, "C")
            THIS.this_dOsDtAberts = IIF(!EMPTY(dtaberts), TTOD(dtaberts), {})
            THIS.this_cOsHrAberts = TratarNulo(hraberts, "C")
            THIS.this_cOsAtends   = TratarNulo(atends, "C")
            THIS.this_dOsDtEncs   = IIF(!EMPTY(dtencs), TTOD(dtencs), {})
            THIS.this_cOsHrEncs   = TratarNulo(hrencs, "C")
            THIS.this_cOsAtdEncs  = TratarNulo(atdencs, "C")
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Chave da O.S. atualmente mapeada por
    * CarregarDoCursor (SigCdSOs.numos)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN TRANSFORM(THIS.this_nOsNumOs)
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarClasses - Carrega cursor_4c_Busca com as classificacoes
    * distintas de SigCdSCl.
    * Legado (getClass.Valid):
    *   Select Distinct Codigos, Descs, Prazos From SigCdSCl
    *   Order By Codigos, Descs, Prazos
    *--------------------------------------------------------------------------
    FUNCTION BuscarClasses()
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        TRY
            IF USED(THIS.this_cCursorBusca)
                USE IN (THIS.this_cCursorBusca)
            ENDIF

            loc_cSQL = "SELECT DISTINCT codigos, descs, prazos FROM SigCdScl" + ;
                       " ORDER BY codigos, descs, prazos"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorBusca)

            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao buscar classifica" + CHR(231) + CHR(245) + "es:" + ;
                    CHR(13) + CapturarErroSQL()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro SQL")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * ValidarClasse - Confere se a classificacao digitada existe em
    * SigCdSCl (legado: getClass.Valid -> Seek(This.Value, 'crListaRemota',
    * 'Codigos')). Em caso de match exato, preenche this_cDescClasse /
    * this_nPrazoClasse. Nao abre o picker - isso fica no Form.
    *--------------------------------------------------------------------------
    FUNCTION ValidarClasse(par_cClasse)
        LOCAL loc_lAchou
        loc_lAchou = .F.

        THIS.this_cDescClasse  = ""
        THIS.this_nPrazoClasse = 0

        IF EMPTY(par_cClasse)
            RETURN .F.
        ENDIF

        IF !THIS.BuscarClasses()
            RETURN .F.
        ENDIF

        IF USED(THIS.this_cCursorBusca)
            SELECT (THIS.this_cCursorBusca)
            LOCATE FOR ALLTRIM(UPPER(codigos)) == ALLTRIM(UPPER(par_cClasse))
            IF FOUND()
                THIS.this_cDescClasse  = TratarNulo(descs, "C")
                THIS.this_nPrazoClasse = NVL(prazos, 0)
                loc_lAchou = .T.
            ENDIF
        ENDIF

        RETURN loc_lAchou
    ENDFUNC

    *--------------------------------------------------------------------------
    * TransMtoH - Converte minutos (podem ser negativos) para o formato
    * "NNND HH:MM:SS" exibido na grade. Transcricao literal da PROCEDURE
    * transmtoh do SCX legado (THIS.pMinutos -> par_nMinutos).
    *--------------------------------------------------------------------------
    FUNCTION TransMtoH(par_nMinutos)
        LOCAL loc_cHoras, loc_nSegundos, loc_nMinRound, loc_nDifMin
        LOCAL loc_nDifMina, loc_nMinRounda, loc_nMinutosa
        LOCAL loc_cTMinutos, loc_cTHoras, loc_nDias, loc_nHoras

        IF par_nMinutos = 0
            loc_cHoras = "000:00:00"
        ELSE
            loc_nSegundos = INT((par_nMinutos - INT(par_nMinutos)) * 60)

            IF par_nMinutos < 0
                loc_nMinRound = ROUND(par_nMinutos / 60 + 0.5, 0)
            ELSE
                loc_nMinRound = ROUND(par_nMinutos / 60 - 0.5, 0)
            ENDIF

            loc_nDifMin = par_nMinutos - loc_nMinRound * 60

            IF loc_nDifMin < 0 OR loc_nMinRound < 0

                loc_nDifMina   = loc_nDifMin
                loc_nMinRounda = loc_nMinRound

                IF loc_nDifMina < 0
                    loc_nDifMina = loc_nDifMina * (-1)
                ENDIF

                IF loc_nMinRounda < 0
                    loc_nMinRounda = (-1) * loc_nMinRounda
                ENDIF

                loc_nMinutosa = par_nMinutos
                IF par_nMinutos < 0
                    loc_nMinutosa = par_nMinutos * -1
                ENDIF

                IF loc_nDifMin > -10
                    IF loc_nMinutosa >= 600 OR loc_nMinRound >= -10
                        loc_cHoras = "-" + PADL(ALLTRIM(STR(loc_nMinRounda, 2)), 3, "0") + ":0" + STR(loc_nDifMina, 1)
                    ELSE
                        loc_cHoras = "-" + STR(loc_nMinRounda, 1) + ":0" + STR(loc_nDifMina, 1)
                    ENDIF
                ELSE
                    IF loc_nMinutosa >= 600 OR loc_nMinRound >= -10
                        loc_cHoras = "-" + PADL(ALLTRIM(STR(loc_nMinRounda, 2)), 3, "0") + ":" + STR(loc_nDifMina, 2)
                    ELSE
                        loc_cHoras = "-" + STR(loc_nMinRounda, 1) + ":" + STR(loc_nDifMina, 2)
                    ENDIF
                ENDIF

            ELSE
                loc_cTMinutos = TRANSFORM(loc_nDifMin, "@L 99")
                loc_cTHoras   = TRANSFORM(loc_nMinRound, "@L 9999")

                IF par_nMinutos < 60000
                    loc_cTHoras = TRANSFORM(loc_nMinRound, "@L 999")
                ENDIF

                loc_cHoras = loc_cTHoras + ":" + loc_cTMinutos
            ENDIF

            loc_cHoras = loc_cHoras + ":" + TRANSFORM(loc_nSegundos, "@L 99")
        ENDIF

        loc_nDias  = INT(VAL(LEFT(loc_cHoras, AT(":", loc_cHoras) - 1)) / 24)
        loc_nHoras = VAL(LEFT(loc_cHoras, AT(":", loc_cHoras) - 1)) - (loc_nDias * 24)
        loc_cHoras = TRANSFORM(loc_nDias, "@L 999") + "D " + TRANSFORM(loc_nHoras, "@L 99") + ;
            SUBSTR(loc_cHoras, AT(":", loc_cHoras))

        RETURN loc_cHoras
    ENDFUNC

    *--------------------------------------------------------------------------
    * Apurar - Replica Commandgroup1.Command2.Click do SCX legado ("Consulta").
    * Monta cursor_4c_SubClas (subclasses da classificacao), cursor_4c_Os
    * (O.S. do periodo/situacao filtrados), acumula o tempo gasto em cada
    * subclasse por O.S. (cursor_4c_Apuracao, numerico) e gera a grade de
    * exibicao formatada em "NNND HH:MM:SS" (cursor_4c_Dados, char).
    *--------------------------------------------------------------------------
    FUNCTION Apurar()
        LOCAL loc_lSucesso, loc_oErro, loc_lProsseguir
        LOCAL loc_dAbInis, loc_dAbFins, loc_dEnInis, loc_dEnFins
        LOCAL loc_dtAbFinsLim, loc_dtEnFinsLim
        LOCAL loc_cSQL, loc_nResultado, loc_cCampos, loc_nSubcTotal
        LOCAL loc_nPos, loc_nTotDias, loc_dDHIni, loc_dDHFim, loc_cClasseAnt
        LOCAL loc_cCampoDin, loc_cCampoDin2, loc_nRecnoCl, loc_nTotGer
        LOCAL loc_cCampo1, loc_nSub1, loc_nTotal, loc_nValorSubc
        LOCAL loc_nNumOsAtual, loc_dDtAbertsAtual, loc_cHrAbertsAtual
        LOCAL loc_cAtendsAtual, loc_dDtEncsAtual, loc_cHrEncsAtual, loc_cAtdEncsAtual
        LOCAL loc_cNumOsAtual2, loc_dDtAbertsAtual2, loc_cAtendentAtual2
        LOCAL loc_dDtEncsAtual2, loc_cUsuarEncsAtual2, loc_nDiasAtual2, loc_nTAbertsAtual2, loc_nTotalAtual2

        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        loc_dAbInis = THIS.this_dAbInicial
        loc_dAbFins = THIS.this_dAbFinal
        loc_dEnInis = THIS.this_dEnInicial
        loc_dEnFins = THIS.this_dEnFinal

        *-- Validacoes de data - transcricao literal do Command2.Click legado
        IF INLIST(THIS.this_nSituacao, 1, 3)
            IF EMPTY(loc_dAbInis)
                THIS.this_cMensagemErro = "Data Inicial Inv" + CHR(225) + "lida!"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF EMPTY(loc_dAbFins)
                THIS.this_cMensagemErro = "Data Final Inv" + CHR(225) + "lida!"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF loc_dAbInis > loc_dAbFins
                THIS.this_cMensagemErro = "Data Final Deve ser Maior que Inicial! (Data Abertura)"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF !EMPTY(loc_dEnInis) AND !EMPTY(loc_dEnFins) AND loc_dEnInis > loc_dEnFins
                THIS.this_cMensagemErro = "Data Final Deve ser Maior que Inicial! (Data Encerramento)"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
        ELSE
            IF EMPTY(loc_dEnInis)
                THIS.this_cMensagemErro = "Data Inicial Inv" + CHR(225) + "lida!"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF EMPTY(loc_dEnFins)
                THIS.this_cMensagemErro = "Data Final Inv" + CHR(225) + "lida!"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF loc_dEnInis > loc_dEnFins
                THIS.this_cMensagemErro = "Data Final Deve ser Maior que Inicial! (Data Encerramento)"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF !EMPTY(loc_dAbInis) AND !EMPTY(loc_dAbFins) AND loc_dAbInis > loc_dAbFins
                THIS.this_cMensagemErro = "Data Final Deve ser Maior que Inicial! (Data Abertura)"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
        ENDIF

        TRY
            *-- Fecha cursores de uma apuracao anterior (buffer sujo - regra #52)
            IF USED(THIS.this_cCursorSubClas)
                USE IN (THIS.this_cCursorSubClas)
            ENDIF
            IF USED(THIS.this_cCursorOs)
                USE IN (THIS.this_cCursorOs)
            ENDIF
            IF USED(THIS.this_cCursorOsItens)
                USE IN (THIS.this_cCursorOsItens)
            ENDIF
            IF USED(THIS.this_cCursorApuracao)
                USE IN (THIS.this_cCursorApuracao)
            ENDIF
            IF USED(THIS.this_cCursorDados)
                USE IN (THIS.this_cCursorDados)
            ENDIF

            *-- 1) Subclasses da classificacao (legado: lcQrySacCl)
            loc_cSQL = "SELECT csubclas, 0 AS Sel FROM SigCdScl" + ;
                       " WHERE codigos = " + EscaparSQL(THIS.this_cClasse) + ;
                       " ORDER BY csubclas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorSubClas)

            loc_lProsseguir = (loc_nResultado >= 0)
            IF !loc_lProsseguir
                THIS.this_cMensagemErro = "Erro ao consultar subclasses:" + CHR(13) + CapturarErroSQL()
            ENDIF

            IF loc_lProsseguir
                *-- 2) Estrutura dinamica do cursor numerico de apuracao
                *--    (legado: lcCampos - uma coluna por subclasse)
                loc_cCampos = "NumOs c(40), DtAberts D, Atendent c(10), DtEncs D, " + ;
                              "UsuarEncs c(10), Dias n(5,2), TAberts n(12,2),"

                loc_nSubcTotal = 0
                SELECT (THIS.this_cCursorSubClas)
                GO TOP
                SCAN
                    loc_nSubcTotal = loc_nSubcTotal + 1
                    loc_cCampos = loc_cCampos + "cSubClas" + ALLTRIM(STR(loc_nSubcTotal)) + " n(10,2), "
                ENDSCAN
                loc_cCampos = loc_cCampos + " Total n(12,2)"

                THIS.this_cEstruturaApuracao = loc_cCampos
                THIS.this_nQtdSubClas        = loc_nSubcTotal

                CREATE CURSOR (THIS.this_cCursorApuracao) (&loc_cCampos)

                *-- Acumuladores: linha 1 = tempo "em aberto" (antes da 1a
                *-- classificacao); linha N+1 = tempo total na subclasse N
                LOCAL ARRAY loc_aTotais[1]
                DIMENSION loc_aTotais[loc_nSubcTotal + 1, 2]
                FOR loc_nPos = 1 TO ALEN(loc_aTotais, 1)
                    loc_aTotais[loc_nPos, 1] = 0
                    loc_aTotais[loc_nPos, 2] = 0
                ENDFOR
                loc_nTotDias = 0

                *-- 3) O.S. do periodo/situacao filtrados (legado: lcQrySacOs)
                IF INLIST(THIS.this_nSituacao, 1, 3)
                    loc_dtAbFinsLim = CTOT(DTOC(loc_dAbFins) + " 23:59:59")
                    loc_cSQL = "SELECT * FROM SigCdSos WHERE class = " + EscaparSQL(THIS.this_cClasse) + ;
                               " AND dtaberts BETWEEN " + FormatarDataSQL(loc_dAbInis) + ;
                               " AND " + FormatarDataSQL(loc_dtAbFinsLim)
                    IF THIS.this_nSituacao = 1
                        loc_cSQL = loc_cSQL + " AND dtencs IS NULL"
                    ELSE
                        IF !EMPTY(loc_dEnInis) AND !EMPTY(loc_dEnFins)
                            loc_dtEnFinsLim = CTOT(DTOC(loc_dEnFins) + " 23:59:59")
                            loc_cSQL = loc_cSQL + " AND dtencs BETWEEN " + FormatarDataSQL(loc_dEnInis) + ;
                                       " AND " + FormatarDataSQL(loc_dtEnFinsLim)
                        ENDIF
                    ENDIF
                ELSE
                    loc_dtEnFinsLim = CTOT(DTOC(loc_dEnFins) + " 23:59:59")
                    loc_cSQL = "SELECT * FROM SigCdSos WHERE class = " + EscaparSQL(THIS.this_cClasse) + ;
                               " AND dtencs BETWEEN " + FormatarDataSQL(loc_dEnInis) + ;
                               " AND " + FormatarDataSQL(loc_dtEnFinsLim)
                    IF !EMPTY(loc_dAbInis) AND !EMPTY(loc_dAbFins)
                        loc_dtAbFinsLim = CTOT(DTOC(loc_dAbFins) + " 23:59:59")
                        loc_cSQL = loc_cSQL + " AND dtaberts BETWEEN " + FormatarDataSQL(loc_dAbInis) + ;
                                   " AND " + FormatarDataSQL(loc_dtAbFinsLim)
                    ENDIF
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorOs)

                loc_lProsseguir = (loc_nResultado >= 0)
                IF !loc_lProsseguir
                    THIS.this_cMensagemErro = "Erro ao consultar O.S.:" + CHR(13) + CapturarErroSQL()
                ENDIF
            ENDIF

            IF loc_lProsseguir
                *-- 4) Para cada O.S., busca os itens de atendimento e acumula
                *--    o tempo gasto em cada subclasse (legado: Scan principal)
                SELECT (THIS.this_cCursorOs)
                GO TOP
                SCAN
                    loc_nNumOsAtual    = numos
                    loc_dDtAbertsAtual = dtaberts
                    loc_cHrAbertsAtual = hraberts
                    loc_cAtendsAtual   = atends
                    loc_dDtEncsAtual   = dtencs
                    loc_cHrEncsAtual   = hrencs
                    loc_cAtdEncsAtual  = atdencs

                    loc_cSQL = "SELECT * FROM SigCdSoi WHERE numos = " + TRANSFORM(loc_nNumOsAtual) + ;
                               " ORDER BY numos, dtatends, hratends"
                    SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorOsItens)

                    SELECT (THIS.this_cCursorApuracao)
                    APPEND BLANK
                    REPLACE NumOs     WITH ALLTRIM(STR(loc_nNumOsAtual)), ;
                            DtAberts  WITH ConverterParaData(loc_dDtAbertsAtual), ;
                            DtEncs    WITH IIF(!EMPTY(loc_dDtEncsAtual), ConverterParaData(loc_dDtEncsAtual), {}), ;
                            Dias      WITH IIF(!EMPTY(loc_dDtEncsAtual), ConverterParaData(loc_dDtEncsAtual) - ConverterParaData(loc_dDtAbertsAtual), 0), ;
                            Atendent  WITH loc_cAtendsAtual, ;
                            UsuarEncs WITH loc_cAtdEncsAtual

                    loc_nTotDias = loc_nTotDias + IIF(!EMPTY(loc_dDtEncsAtual), ;
                        ConverterParaData(loc_dDtEncsAtual) - ConverterParaData(loc_dDtAbertsAtual), 0)

                    loc_dDHIni     = CTOT(DTOC(ConverterParaData(loc_dDtAbertsAtual)) + " " + ALLTRIM(loc_cHrAbertsAtual))
                    loc_cClasseAnt = ""

                    IF USED(THIS.this_cCursorOsItens)
                        SELECT (THIS.this_cCursorOsItens)
                        GO TOP
                        SCAN
                            IF !EMPTY(csubclas)
                                loc_dDHFim = CTOT(DTOC(TTOD(dtatends)) + " " + ALLTRIM(hratends))

                                IF EMPTY(loc_cClasseAnt)
                                    SELECT (THIS.this_cCursorApuracao)
                                    REPLACE TAberts WITH TAberts + INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                                    loc_aTotais[1, 1] = loc_aTotais[1, 1] + INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                                    loc_aTotais[1, 2] = loc_aTotais[1, 2] + 1
                                ELSE
                                    SELECT (THIS.this_cCursorSubClas)
                                    LOCATE FOR csubclas = loc_cClasseAnt
                                    IF FOUND()
                                        loc_nRecnoCl  = RECNO(THIS.this_cCursorSubClas)
                                        loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nRecnoCl))

                                        SELECT (THIS.this_cCursorApuracao)
                                        IF EVALUATE(loc_cCampoDin) = 0
                                            loc_aTotais[loc_nRecnoCl + 1, 2] = loc_aTotais[loc_nRecnoCl + 1, 2] + 1
                                        ENDIF
                                        REPLACE (loc_cCampoDin) WITH EVALUATE(loc_cCampoDin) + ;
                                            INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                                        loc_aTotais[loc_nRecnoCl + 1, 1] = loc_aTotais[loc_nRecnoCl + 1, 1] + ;
                                            INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                                    ENDIF
                                ENDIF

                                loc_cClasseAnt = csubclas
                                loc_dDHIni = loc_dDHFim
                            ENDIF
                        ENDSCAN
                    ENDIF

                    IF !EMPTY(loc_dDtEncsAtual)
                        loc_dDHFim = CTOT(DTOC(ConverterParaData(loc_dDtEncsAtual)) + " " + ALLTRIM(loc_cHrEncsAtual))

                        SELECT (THIS.this_cCursorSubClas)
                        LOCATE FOR csubclas = loc_cClasseAnt
                        IF FOUND()
                            loc_nRecnoCl  = RECNO(THIS.this_cCursorSubClas)
                            loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nRecnoCl))

                            SELECT (THIS.this_cCursorApuracao)
                            IF EVALUATE(loc_cCampoDin) = 0
                                loc_aTotais[loc_nRecnoCl + 1, 2] = loc_aTotais[loc_nRecnoCl + 1, 2] + 1
                            ENDIF
                            REPLACE (loc_cCampoDin) WITH EVALUATE(loc_cCampoDin) + ;
                                INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                            loc_aTotais[loc_nRecnoCl + 1, 1] = loc_aTotais[loc_nRecnoCl + 1, 1] + ;
                                INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                        ENDIF
                    ENDIF
                ENDSCAN

                loc_nTotGer = loc_aTotais[1, 1]

                SELECT (THIS.this_cCursorApuracao)

                IF RECCOUNT() = 0
                    THIS.this_cMensagemErro = "Nenhum Registro Selecionado!"
                    MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                *-- 5) Linhas de totais (TOTAIS / MEDIA / TOTAL OSs)
                APPEND BLANK
                REPLACE NumOs WITH "TOTAIS", ;
                        Dias WITH loc_nTotDias, ;
                        TAberts WITH loc_aTotais[1, 1]

                FOR loc_nPos = 1 TO ALEN(loc_aTotais, 1) - 1
                    loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nPos))
                    REPLACE (loc_cCampoDin) WITH loc_aTotais[loc_nPos + 1, 1]
                    loc_nTotGer = loc_nTotGer + loc_aTotais[loc_nPos + 1, 1]
                ENDFOR
                REPLACE Total WITH loc_nTotGer

                APPEND BLANK
                REPLACE NumOs WITH "MEDIA", ;
                        TAberts WITH loc_aTotais[1, 1] / loc_aTotais[1, 2]

                FOR loc_nPos = 1 TO ALEN(loc_aTotais, 1) - 1
                    loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nPos))
                    REPLACE (loc_cCampoDin) WITH IIF(loc_aTotais[loc_nPos + 1, 2] = 0, 0, ;
                        loc_aTotais[loc_nPos + 1, 1] / loc_aTotais[loc_nPos + 1, 2])
                ENDFOR
                REPLACE Total WITH loc_nTotGer / (RECCOUNT() - 2)

                APPEND BLANK
                REPLACE NumOs WITH "TOTAL OSs", ;
                        Dias WITH RECCOUNT() - 3

                THIS.this_nQtdOs = RECCOUNT() - 3

                GO TOP

                *-- 6) Estrutura dinamica do cursor de exibicao (CHAR) - soh
                *--    as subclasses com uso (legado: lcCampo1 + Sel)
                loc_cCampo1 = "NumOs c(40), DtAberts c(12), Atendent c(10), DtEncs c(12), " + ;
                              "UsuarEncs c(10), Dias c(6), TAberts c(13),"

                loc_nSub1 = 0

                SELECT (THIS.this_cCursorSubClas)
                GO TOP
                SCAN
                    loc_nRecnoCl  = RECNO(THIS.this_cCursorSubClas)
                    loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nRecnoCl))

                    loc_nTotal = 0
                    SELECT (THIS.this_cCursorApuracao)
                    GO TOP
                    SCAN
                        IF VAL(NumOs) <> 0
                            loc_nTotal = loc_nTotal + EVALUATE(loc_cCampoDin)
                        ENDIF
                    ENDSCAN

                    IF loc_nTotal > 0
                        loc_nSub1 = loc_nSub1 + 1
                        loc_cCampo1 = loc_cCampo1 + "cSubClas" + ALLTRIM(STR(loc_nSub1)) + " c(20), "
                        SELECT (THIS.this_cCursorSubClas)
                        REPLACE Sel WITH 1
                    ENDIF
                ENDSCAN

                loc_cCampo1 = loc_cCampo1 + " Total c(20)"

                THIS.this_cEstruturaGrade   = loc_cCampo1
                THIS.this_nQtdSubClasUsadas = loc_nSub1
                THIS.this_nColunasGrade     = loc_nSub1 + 8

                CREATE CURSOR (THIS.this_cCursorDados) (&loc_cCampo1)

                SELECT (THIS.this_cCursorDados)
                APPEND BLANK
                REPLACE NumOs WITH "O.S.", ;
                        DtAberts WITH "Dt. Abertura", ;
                        Atendent WITH "Atendente", ;
                        DtEncs WITH "Dt. Encer.", ;
                        UsuarEncs WITH "Usua.Encer", ;
                        Dias WITH "Dias", ;
                        TAberts WITH "Abertura"

                loc_nSubcTotal = 0
                SELECT (THIS.this_cCursorSubClas)
                GO TOP
                SCAN
                    IF Sel = 1
                        loc_nSubcTotal = loc_nSubcTotal + 1
                        loc_cCampoDin  = "cSubClas" + ALLTRIM(STR(loc_nSubcTotal))
                        loc_cClasseAnt = csubclas
                        SELECT (THIS.this_cCursorDados)
                        REPLACE (loc_cCampoDin) WITH loc_cClasseAnt
                        SELECT (THIS.this_cCursorSubClas)
                    ENDIF
                ENDSCAN

                SELECT (THIS.this_cCursorDados)
                REPLACE Total WITH "Total Geral"

                *-- 7) Preenche uma linha da grade de exibicao por O.S./total
                SELECT (THIS.this_cCursorApuracao)
                GO TOP
                SCAN
                    loc_cNumOsAtual2      = NumOs
                    loc_dDtAbertsAtual2   = DtAberts
                    loc_cAtendentAtual2   = Atendent
                    loc_dDtEncsAtual2     = DtEncs
                    loc_cUsuarEncsAtual2  = UsuarEncs
                    loc_nDiasAtual2       = Dias
                    loc_nTAbertsAtual2    = TAberts
                    loc_nTotalAtual2      = Total

                    SELECT (THIS.this_cCursorDados)
                    APPEND BLANK
                    REPLACE NumOs     WITH loc_cNumOsAtual2, ;
                            DtAberts  WITH DTOC(loc_dDtAbertsAtual2), ;
                            Atendent  WITH loc_cAtendentAtual2, ;
                            DtEncs    WITH DTOC(loc_dDtEncsAtual2), ;
                            UsuarEncs WITH loc_cUsuarEncsAtual2, ;
                            Dias      WITH STR(loc_nDiasAtual2, 4, 2), ;
                            TAberts   WITH STR(loc_nTAbertsAtual2, 10, 2)

                    loc_nSubcTotal = 0
                    loc_nSub1      = 0
                    loc_nTotal     = 0

                    SELECT (THIS.this_cCursorSubClas)
                    GO TOP
                    SCAN
                        loc_nSubcTotal = loc_nSubcTotal + 1
                        IF Sel = 1
                            loc_nSub1 = loc_nSub1 + 1
                            loc_cCampoDin  = "cSubClas" + ALLTRIM(STR(loc_nSubcTotal))
                            loc_cCampoDin2 = "cSubClas" + ALLTRIM(STR(loc_nSub1))

                            SELECT (THIS.this_cCursorApuracao)
                            loc_nValorSubc = EVALUATE(loc_cCampoDin)
                            SELECT (THIS.this_cCursorDados)
                            REPLACE (loc_cCampoDin2) WITH THIS.TransMtoH(loc_nValorSubc)
                            loc_nTotal = loc_nTotal + loc_nValorSubc
                            SELECT (THIS.this_cCursorSubClas)
                        ENDIF
                    ENDSCAN

                    SELECT (THIS.this_cCursorDados)
                    IF UPPER(loc_cNumOsAtual2) <> "MEDIA"
                        REPLACE Total WITH THIS.TransMtoH(loc_nTotal)
                    ELSE
                        REPLACE Total WITH THIS.TransMtoH(loc_nTotalAtual2)
                    ENDIF

                    SELECT (THIS.this_cCursorApuracao)
                ENDSCAN

                SELECT (THIS.this_cCursorDados)
                GO TOP

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro ao apurar")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * ExportarExcel - Grava cursor_4c_Dados no arquivo informado (legado:
    * Commandgroup1.Command1.Click). O Form eh quem resolve o nome do
    * arquivo (PutFile) e passa o caminho completo aqui.
    *--------------------------------------------------------------------------
    FUNCTION ExportarExcel(par_cArquivo)
        LOCAL loc_lSucesso, loc_cPasta, loc_lPastaOk, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        IF EMPTY(par_cArquivo)
            RETURN .F.
        ENDIF

        IF !USED(THIS.this_cCursorDados)
            THIS.this_cMensagemErro = "N" + CHR(227) + "o h" + CHR(225) + " nenhum dado selecionado!"
            RETURN .F.
        ENDIF

        TRY
            loc_cPasta   = JUSTPATH(ALLTRIM(par_cArquivo))
            loc_lPastaOk = .T.

            IF !EMPTY(loc_cPasta) AND !DIRECTORY(loc_cPasta)
                MD (loc_cPasta)
                loc_lPastaOk = DIRECTORY(loc_cPasta)
            ENDIF

            IF loc_lPastaOk
                SELECT (THIS.this_cCursorDados)
                GO TOP

                IF LOWER(ALLTRIM(JUSTEXT(par_cArquivo))) == "xls"
                    COPY TO (par_cArquivo) TYPE XL5
                ELSE
                    COPY TO (par_cArquivo) DELIMITED WITH "" WITH CHARACTER ';'
                ENDIF

                IF FILE(par_cArquivo)
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Erro na Gera" + CHR(231) + CHR(227) + "o da Planilha."
                ENDIF
            ELSE
                THIS.this_cMensagemErro = "Erro na Gera" + CHR(231) + CHR(227) + "o da Planilha," + CHR(13) + ;
                    "Verificar Diret" + CHR(243) + "rio ou Planilha J" + CHR(225) + " Aberta."
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro ao exportar")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

ENDDEFINE
