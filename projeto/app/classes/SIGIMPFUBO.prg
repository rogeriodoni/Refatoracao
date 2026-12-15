*==============================================================================
* SIGIMPFUBO.prg - Business Object para SIGIMPFU (Etiqueta de Funcionarios)
*
* Form OPERACIONAL: o usuario monta uma lista de contas/funcionarios numa grade
* editavel e manda imprimir etiquetas com codigo de barras (LABEL FORM).
*
* Tabela principal (UNICA acessada remotamente): SigCdCli
*   emps     char(3)        NOT NULL
*   grupos   char(10)       NOT NULL
*   iclis    char(10)       NOT NULL  <- PK, codigo da conta/funcionario
*   rclis    char(50)       NOT NULL  <- nome/razao
*   idconta  numeric(10,0)  NOT NULL
*
* IMPORTANTE - o legado NAO grava nada: todo Insert/Delete/Replace do
* SIGIMPFU.SCX tem por destino o cursor LOCAL crConta (Create Cursor no Init);
* o unico acesso remoto eh o Select de SigCdCli no Valid das duas colunas da
* grade. Por isso este BO NAO sobrescreve Inserir()/Atualizar()/
* ExecutarExclusao() - o comportamento herdado de BusinessBase (recusar a
* operacao e reportar pelo ExibirFalha do Salvar) ja eh o correto, e inventar
* INSERT/UPDATE aqui violaria a regra #22 do CLAUDE.md (a lista de colunas vem
* do schema, nunca de adivinhacao).
*
* CONTRATO DO CURSOR DA GRADE (regra: FRX/LBX alias eh contrato)
*   O arquivo de etiqueta SigImpFu.lbx referencia os campos SEM qualificar o
*   alias - medido no .LBT: "rclis", "iclis", "idconta" e a condicao de
*   impressao "!Empty( idconta )". Logo o cursor que a grade usa TEM de expor
*   exatamente esses tres nomes de campo, e o LABEL FORM roda sobre o alias
*   que estiver SELECTed. Nomes diferentes fazem a etiqueta sair em branco.
*
* CODIGO DE BARRAS
*   O legado grava em crConta.IdConta o retorno de fAltBar2de5(ALLTRIM(iclis))
*   - ou seja, o codigo de barras eh gerado a partir do CODIGO DA CONTA
*   (iclis), e NAO da coluna idconta de SigCdCli (que o Select traz mas o
*   legado descarta). Transcrito literalmente, sem reescrever.
*   fAltBar2de5() (utils\functions.prg) devolve "(" + digitos + ")", o que pode
*   passar de 10 caracteres para codigos longos: o cursor da grade declara o
*   campo idconta com folga para nao truncar a barra em silencio.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF

DEFINE CLASS SIGIMPFUBO AS BusinessBase

    *--------------------------------------------------------------------------
    * Propriedades da entidade - colunas de SigCdCli lidas pelo form
    * (nomes espelhando as colunas do banco, inclusive o sufixo "s")
    *--------------------------------------------------------------------------
    this_cIclis      = ""    && iclis char(10) - codigo da conta/funcionario (PK)
    this_cRclis      = ""    && rclis char(50) - nome/razao da conta
    this_cIdConta    = ""    && codigo de barras: fAltBar2de5(ALLTRIM(iclis))

    *--------------------------------------------------------------------------
    * Parametros de controle de acesso (fAcessoContas do Framework legado)
    * O legado faz "Grupo = ''" ANTES de cada chamada, ou seja consulta sem
    * restringir grupo contabil - transcrito como string vazia de proposito.
    *--------------------------------------------------------------------------
    this_cUsuario    = ""    && Usuar - usuario logado (gc_4c_UsuarioLogado)
    this_cGrupo      = ""    && pGrp - grupo contabil; vazio como no legado
    this_lAcessoNegado = .F. && .T. quando fAcessoContas recusou a conta
                             && (o legado exibe "Acesso Negado!!!" e limpa a linha)

    *--------------------------------------------------------------------------
    * Nomes dos cursores manipulados por este BO / consumidos pelo Form
    *--------------------------------------------------------------------------
    *-- Cursor da grade (equivalente ao crConta do legado). Os NOMES DOS CAMPOS
    *-- sao contrato com SigImpFu.lbx: iclis / rclis / idconta.
    this_cCursorContas  = "cursor_4c_Contas"
    *-- Cursor da consulta pontual a SigCdCli (equivalente ao TmpCli do legado)
    this_cCursorConsulta = "cursor_4c_Consulta"
    *-- Cursor do picker FormBuscaAuxiliar nos lookups de codigo/nome
    this_cCursorBusca   = "cursor_4c_Busca"

    *--------------------------------------------------------------------------
    * Impressao de etiquetas
    *--------------------------------------------------------------------------
    *-- Nome base do arquivo de etiqueta (projeto\app\reports\SigImpFu.lbx),
    *-- portado de Fortyus\sigimpfu.lbx - o legado faz
    *-- "Label Form SigImpFu To Printer Prompt NoConsole"
    this_cLabelBase  = "SigImpFu"
    *-- Total de linhas com codigo preenchido (Count for !Empty(iclis) do legado)
    this_nTotalContas = 0

    *--------------------------------------------------------------------------
    * Titulo da tela - Caption do SCX legado: "Etiqueta de funcionarios"
    * (acentuacao por CHR() - regra #4 do CLAUDE.md)
    *--------------------------------------------------------------------------
    this_cTitulo = "Etiqueta de funcion" + CHR(225) + "rios"

    *==========================================================================
    * Init - Inicializa Business Object
    *==========================================================================
    PROCEDURE Init()
        DODEFAULT()

        *-- CRITICO: usar os nomes CORRETOS das propriedades herdadas
        THIS.this_cTabela     = "SigCdCli"
        THIS.this_cCampoChave = "iclis"

        *-- Usuario logado usado pelas checagens de acesso (fAcessoContas).
        *-- Guard de tipo: em probe/validacao de UI a global pode nao existir.
        IF TYPE("gc_4c_UsuarioLogado") = "C"
            THIS.this_cUsuario = ALLTRIM(gc_4c_UsuarioLogado)
        ELSE
            THIS.this_cUsuario = ""
        ENDIF

        *-- O legado zera o grupo contabil antes de toda consulta de conta
        THIS.this_cGrupo = ""

        RETURN .T.
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria - chave usada por RegistrarAuditoria() da base
    *
    * PROTECTED igual a BusinessBase (regra #51): o Form NUNCA chama este
    * metodo - quem o usa eh RegistrarAuditoria() dentro da propria hierarquia.
    * A "identidade" desta tela eh o codigo da conta em foco (iclis, PK de
    * SigCdCli). Com a chave vazia a base aborta a auditoria sozinha, entao
    * nao ha registro indevido enquanto nenhuma conta foi digitada.
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cIclis)
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - carrega as propriedades this_* a partir da linha
    * corrente de um cursor.
    *
    * Atende os DOIS cursores desta tela, que expoem os mesmos nomes de campo:
    *   - this_cCursorContas   (grade; equivalente ao crConta do legado)
    *   - this_cCursorConsulta (retorno do Select em SigCdCli)
    * Como o cursor de consulta NAO traz idconta (ver BuscarContaPorCodigo), a
    * leitura desse campo eh condicional: TYPE() sobre <alias>.<campo> eh a
    * forma correta de checar existencia de campo em CURSOR - PEMSTATUS() exige
    * OBJETO no 1o argumento e estoura o erro 11 quando recebe nome de alias.
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF VARTYPE(par_cAliasCursor) = "C" AND USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                IF !EOF(par_cAliasCursor) AND !BOF(par_cAliasCursor)
                    *-- iclis char(10) / rclis char(50) - nomes EXATOS do banco
                    *-- e do contrato de campos de SigImpFu.lbx
                    THIS.this_cIclis = ALLTRIM(TratarNulo(iclis, ""))
                    THIS.this_cRclis = ALLTRIM(TratarNulo(rclis, ""))

                    IF TYPE(par_cAliasCursor + ".idconta") = "C"
                        THIS.this_cIdConta = ALLTRIM(TratarNulo(idconta, ""))
                    ELSE
                        *-- cursor de consulta nao tem a coluna do codigo de
                        *-- barras: ela eh derivada de iclis, nao lida do banco
                        THIS.this_cIdConta = THIS.GerarCodigoBarras(THIS.this_cIclis)
                    ENDIF

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CriarCursorContas - cria o cursor da grade (crConta do legado)
    *
    * Legado (Init do SCX):
    *   Create Cursor crConta(Iclis c(10), Rclis c(50), IdConta c(10))
    *   Select crConta
    *   Append Blank
    *
    * NOMES DOS CAMPOS SAO CONTRATO com SigImpFu.lbx - medido no .LBT, as
    * expressoes sao "iclis", "rclis", "idconta" (sem qualificar alias) e a
    * condicao de impressao eh "!Empty( idconta )". Renomear qualquer um faz a
    * etiqueta sair em branco.
    *
    * LARGURAS: iclis/rclis vem do schema (SigCdCli.iclis char(10),
    * SigCdCli.rclis char(50)). O idconta daqui NAO eh a coluna homonima de
    * SigCdCli (que eh numeric(10,0) e o legado descarta): eh o codigo de
    * barras, texto. fAltBar2de5() devolve "(" + digitos + ")", logo o pior
    * caso eh 10 digitos + 2 parenteses = 12 - o c(10) do legado TRUNCA a barra
    * em silencio para codigo de 9 ou 10 digitos, entao o campo nasce c(12).
    *
    * SEM "SET NULL ON" de proposito: este cursor eh preenchido por REPLACE a
    * partir das propriedades, nunca por APPEND FROM de cursor de SQLEXEC, e
    * campo nulo quebraria EMPTY()/ContarContas (EMPTY(.NULL.) eh .F.).
    *==========================================================================
    PROCEDURE CriarCursorContas()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            THIS.FecharCursor(THIS.this_cCursorContas)

            CREATE CURSOR (THIS.this_cCursorContas) ;
                (iclis C(10), rclis C(50), idconta C(12))

            SELECT (THIS.this_cCursorContas)
            APPEND BLANK

            THIS.this_nTotalContas = 0
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.CriarCursorContas")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * AdicionarLinhaConta - acrescenta linha em branco na grade (botao Inserir)
    *
    * Legado (SelTudo.Click):
    *   Select crConta / Locate For Iclis = ' ' / If Eof() / Append Blank / Endif
    *
    * O "Iclis = ' '" do legado so significa "linha em branco" com SET EXACT
    * ON; com EXACT OFF a comparacao casa QUALQUER valor, o Locate para na 1a
    * linha e nunca se insere nada. Como o form pode rodar em DataSession
    * privada (que reseta SET EXACT para o default OFF), a mesma intencao eh
    * escrita aqui com EMPTY(), que independe do SET. Mesmo motivo para o
    * !DELETED() explicito: com DELETED OFF uma linha ja excluida seria
    * reaproveitada como se estivesse livre.
    *
    * Retorna .T. quando ha linha livre para o usuario digitar (reaproveitada
    * ou recem-criada).
    *==========================================================================
    PROCEDURE AdicionarLinhaConta()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF USED(THIS.this_cCursorContas)
                SELECT (THIS.this_cCursorContas)

                LOCATE FOR !DELETED() AND EMPTY(iclis)

                IF EOF(THIS.this_cCursorContas)
                    APPEND BLANK
                ENDIF

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Cursor da grade n" + CHR(227) + ;
                    "o est" + CHR(225) + " aberto."
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.AdicionarLinhaConta")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ExcluirLinhaAtual - remove a linha corrente da grade (botao Excluir)
    *
    * Legado (apaga.Click):
    *   Select crConta / If Eof() Or Bof() / Return / Endif
    *   Select crConta / Delete / Thisform.GrdCli.Refresh()
    *
    * O BLANK antes do DELETE nao muda nada no ambiente normal do sistema
    * (config.prg faz SET DELETED ON e a linha some da grade de qualquer
    * jeito); ele existe para o caso de DataSession privada, que reseta
    * DELETED para OFF - ali a linha continuaria VISIVEL na grade e, pior,
    * continuaria entrando na etiqueta. Em branco ela fica fora dela (o filtro
    * do .lbx eh "!Empty( idconta )").
    *
    * MEDIDO com DELETED OFF: a linha fica no cursor com DELETED() = .T. e os
    * campos vazios, ContarContas devolve 1 de 2 linhas (certo) e o botao
    * Inserir ANEXA uma linha nova em vez de reaproveitar esta - exatamente o
    * que acontece com DELETED ON. A linha excluida NAO eh reaproveitada de
    * proposito: o !DELETED() de AdicionarLinhaConta e o de ContarContas sao o
    * mesmo criterio, entao reaproveita-la daria uma linha que o usuario
    * preenche e que o Imprimir nunca conta.
    *
    * Quem repinta a grade eh o Form (regra #21: mexer no cursor NAO repinta).
    *==========================================================================
    PROCEDURE ExcluirLinhaAtual()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF USED(THIS.this_cCursorContas)
                SELECT (THIS.this_cCursorContas)

                IF !EOF(THIS.this_cCursorContas) AND !BOF(THIS.this_cCursorContas)
                    BLANK
                    DELETE

                    THIS.this_cIclis   = ""
                    THIS.this_cRclis   = ""
                    THIS.this_cIdConta = ""

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.ExcluirLinhaAtual")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ContarContas - total de linhas com codigo preenchido (guard do Imprimir)
    *
    * Legado (btnImprime.Click):
    *   Select crConta / Go top / Count for !Empty(iclis) to lnTotConta
    *
    * O COUNT leva o ponteiro para EOF; como a grade do Form esta ligada a este
    * mesmo cursor, o RECNO eh salvo e reposto para a linha em foco nao saltar.
    * "COUNT ... IN <alias>" nao existe em VFP9 - eh SELECT + COUNT.
    *
    * Grava tambem em this_nTotalContas para o Form nao precisar recontar.
    *==========================================================================
    PROCEDURE ContarContas()
        LOCAL loc_nTotal, loc_nRegAtual, loc_oErro

        loc_nTotal = 0

        TRY
            IF USED(THIS.this_cCursorContas)
                SELECT (THIS.this_cCursorContas)
                loc_nRegAtual = RECNO(THIS.this_cCursorContas)

                COUNT TO loc_nTotal FOR !DELETED() AND !EMPTY(iclis)

                *-- repor o ponteiro (RECNO() devolve RECCOUNT()+1 em EOF)
                IF loc_nRegAtual > 0 AND loc_nRegAtual <= RECCOUNT(THIS.this_cCursorContas)
                    GO loc_nRegAtual IN (THIS.this_cCursorContas)
                ELSE
                    GO TOP IN (THIS.this_cCursorContas)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_nTotal = 0
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.ContarContas")
        ENDTRY

        THIS.this_nTotalContas = loc_nTotal

        RETURN loc_nTotal
    ENDPROC

    *==========================================================================
    * GerarCodigoBarras - codigo de barras I2of5 da conta
    *
    * Legado: replace IdConta with fAltBar2de5(ALLTRIM(TmpCli.iclis)) in crConta
    *
    * TRANSCRITO: a barra sai do CODIGO DA CONTA (iclis), NAO da coluna
    * idconta de SigCdCli - o legado traz essa coluna no Select e a descarta.
    * fAltBar2de5() ja devolve "" para entrada vazia.
    *==========================================================================
    PROCEDURE GerarCodigoBarras(par_cIclis)
        LOCAL loc_cIclis

        loc_cIclis = IIF(VARTYPE(par_cIclis) = "C", ALLTRIM(par_cIclis), "")

        RETURN fAltBar2de5(loc_cIclis)
    ENDPROC

    *==========================================================================
    * GravarLinhaConta - aplica codigo, nome e barra na linha corrente da grade
    *
    * Legado (Valid das duas colunas, identico nos dois):
    *   replace Iclis   With ThisForm.grdCli.column1.text1.Value
    *   replace Rclis   With ThisForm.grdCli.column2.text1.Value
    *   replace IdConta with fAltBar2de5(ALLTRIM(TmpCli.iclis)) in crConta
    *
    * Os tres REPLACE viram um metodo so porque as duas colunas faziam
    * exatamente a mesma coisa. Grava na linha CORRENTE (a que o usuario esta
    * editando), por isso o REPLACE eh sem escopo.
    *==========================================================================
    PROCEDURE GravarLinhaConta(par_cIclis, par_cRclis)
        LOCAL loc_lSucesso, loc_cIclis, loc_cRclis, loc_oErro

        loc_lSucesso = .F.
        loc_cIclis = IIF(VARTYPE(par_cIclis) = "C", ALLTRIM(par_cIclis), "")
        loc_cRclis = IIF(VARTYPE(par_cRclis) = "C", ALLTRIM(par_cRclis), "")

        TRY
            IF USED(THIS.this_cCursorContas)
                SELECT (THIS.this_cCursorContas)

                IF EOF(THIS.this_cCursorContas) OR BOF(THIS.this_cCursorContas)
                    *-- grade sem linha em foco: cria uma para nao perder o que
                    *-- o usuario digitou
                    APPEND BLANK
                ENDIF

                *-- LEFT() com a largura do campo: iclis C(10) / rclis C(50)
                REPLACE iclis   WITH LEFT(loc_cIclis, 10), ;
                        rclis   WITH LEFT(loc_cRclis, 50), ;
                        idconta WITH THIS.GerarCodigoBarras(loc_cIclis)

                THIS.this_cIclis   = loc_cIclis
                THIS.this_cRclis   = loc_cRclis
                THIS.this_cIdConta = ALLTRIM(idconta)

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Cursor da grade n" + CHR(227) + ;
                    "o est" + CHR(225) + " aberto."
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.GravarLinhaConta")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * LimparLinhaConta - zera codigo, nome e barra da linha corrente
    *
    * Legado (ramo Else do Valid das duas colunas): quando um campo fica vazio,
    * o outro campo do par tambem eh limpo. Aqui a linha inteira eh zerada,
    * porque sem codigo nao ha barra - e sem barra a linha nao imprime
    * (condicao "!Empty( idconta )" do .lbx).
    *==========================================================================
    PROCEDURE LimparLinhaConta()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF USED(THIS.this_cCursorContas)
                SELECT (THIS.this_cCursorContas)

                IF !EOF(THIS.this_cCursorContas) AND !BOF(THIS.this_cCursorContas)
                    REPLACE iclis WITH "", rclis WITH "", idconta WITH ""
                    loc_lSucesso = .T.
                ENDIF
            ENDIF

            THIS.this_cIclis   = ""
            THIS.this_cRclis   = ""
            THIS.this_cIdConta = ""
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.LimparLinhaConta")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ValidarAcessoConta - checagem de acesso do usuario a conta (sem UI)
    *
    * Legado (Valid das duas colunas):
    *   Grupo = ''
    *   If Not fAcessoContas(Usuar, Grupo, 'C'|'D', This.Value, <txtCod>, <txtNome>)
    *       =Messagebox('Acesso Negado!!!', 0+48, '') ...
    *
    * O 1o argumento continua sendo o usuario e o 2o o grupo contabil, que o
    * legado zera DE PROPOSITO antes de cada chamada (consulta sem restringir
    * grupo) - transcrito como string vazia, sem inventar filtro.
    *
    * Os DOIS ultimos argumentos do legado (os TextBox) sao OMITIDOS: passar
    * objeto de tela para fAcessoContas() ativa o modo lookup da funcao, que
    * auto-preenche o campo com o PRIMEIRO registro que CONTEM o texto
    * digitado - UX que o CLAUDE.md proibe. Sem eles a funcao cai no ramo
    * "busca sem UI", que eh exatamente a checagem de acesso. Quem resolve
    * codigo/nome eh BuscarContaPorCodigo/BuscarContaPorNome.
    *
    * Esse ramo sem UI consulta SEMPRE por a.IClis, inclusive com pTip = 'D' -
    * passar um NOME ali nao acha nada e devolveria "acesso negado" indevido.
    * Por isso o tipo 'D' nao chega aqui: o Form resolve nome -> codigo antes e
    * valida o CODIGO, que eh a granularidade real do controle de acesso.
    *
    * Sem conexao (probe / validacao de UI) nao ha o que checar e devolve .T.:
    * a consulta a SigCdCli que vem logo depois tambem falha, entao nenhuma
    * conta entra na grade por esse caminho.
    *==========================================================================
    PROCEDURE ValidarAcessoConta(par_cCodigo)
        LOCAL loc_lAcesso, loc_cCodigo, loc_lChecar, loc_oErro

        loc_cCodigo = IIF(VARTYPE(par_cCodigo) = "C", ALLTRIM(par_cCodigo), "")
        loc_lAcesso = .T.
        THIS.this_lAcessoNegado = .F.

        *-- legado: "If Not Empty(This.Value)" - campo vazio nem consulta.
        *-- fAcessoContas usa gnConnHandle e goSistema.BuscaP/BuscaNome: sem
        *-- eles nao ha como avaliar o acesso.
        loc_lChecar = !EMPTY(loc_cCodigo) ;
                      AND TYPE("gnConnHandle") = "N" ;
                      AND TYPE("goSistema") = "O"

        IF loc_lChecar
            loc_lChecar = (gnConnHandle > 0)
        ENDIF

        IF loc_lChecar
            TRY
                loc_lAcesso = fAcessoContas(THIS.this_cUsuario, THIS.this_cGrupo, ;
                                            "C", loc_cCodigo)
                loc_lAcesso = IIF(VARTYPE(loc_lAcesso) = "L", loc_lAcesso, .F.)
            CATCH TO loc_oErro
                loc_lAcesso = .F.
                MsgErro(loc_oErro.Message + CHR(13) + ;
                        "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                        "Erro em SIGIMPFUBO.ValidarAcessoConta")
            ENDTRY
        ENDIF

        THIS.this_lAcessoNegado = !loc_lAcesso

        RETURN loc_lAcesso
    ENDPROC

    *==========================================================================
    * BuscarContaPorCodigo - resolve o codigo digitado na coluna "Codigo"
    *
    * Legado (Valid da Column1):
    *   lcQuery = [Select iclis, IdConta from SigCdCli where Iclis = '] + this.Value + [']
    *   thisform.podatamgr.SqlExecute(lcQuery, [TmpCli])
    *
    * DUAS diferencas conscientes em relacao a essa linha:
    *   (a) rclis ENTRA no Select. O legado obtinha o nome pelo efeito
    *       colateral de fAcessoContas() sobre os TextBox, modo de uso que o
    *       CLAUDE.md proibe (auto-preenche com o primeiro registro PARCIAL);
    *       buscando na mesma consulta, o nome vem do registro EXATO.
    *   (b) idconta NAO entra. Em SigCdCli ela eh numeric(10,0) e o legado a
    *       descarta - a barra sai de iclis (ver GerarCodigoBarras). Trazer uma
    *       coluna NUMERICA com o mesmo nome do campo CARACTERE da grade so
    *       criaria confusao de tipo.
    *
    * Sem filtro de empresa/grupo, igual ao legado (o Where eh so por iclis).
    * Comparacao com char(10) no SQL Server usa blank-padding ANSI, entao o
    * codigo curto casa com o valor gravado sem precisar de PADR.
    *
    * Retorna .T. SO quando a consulta devolveu LINHA - retorno .T. com zero
    * linha eh "sucesso" que nao carregou nada.
    *==========================================================================
    PROCEDURE BuscarContaPorCodigo(par_cCodigo)
        LOCAL loc_lSucesso, loc_cCodigo, loc_cSQL, loc_nResultado, loc_oErro

        loc_lSucesso = .F.
        loc_cCodigo = IIF(VARTYPE(par_cCodigo) = "C", ALLTRIM(par_cCodigo), "")

        IF EMPTY(loc_cCodigo) OR TYPE("gnConnHandle") != "N"
            RETURN .F.
        ENDIF

        IF gnConnHandle <= 0
            THIS.this_cMensagemErro = "Sem conex" + CHR(227) + "o com o banco de dados."
            RETURN .F.
        ENDIF

        TRY
            loc_cSQL = "SELECT iclis, rclis" + ;
                       "  FROM SigCdCli" + ;
                       " WHERE iclis = " + EscaparSQL(loc_cCodigo)

            THIS.FecharCursor(THIS.this_cCursorConsulta)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorConsulta)

            IF loc_nResultado < 0
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao consultar a conta:" + CHR(13) + ;
                        THIS.this_cMensagemErro, "Erro SQL")
            ELSE
                IF USED(THIS.this_cCursorConsulta) ;
                        AND RECCOUNT(THIS.this_cCursorConsulta) > 0
                    SELECT (THIS.this_cCursorConsulta)
                    GO TOP

                    THIS.this_cIclis   = ALLTRIM(TratarNulo(iclis, ""))
                    THIS.this_cRclis   = ALLTRIM(TratarNulo(rclis, ""))
                    THIS.this_cIdConta = THIS.GerarCodigoBarras(THIS.this_cIclis)

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.BuscarContaPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BuscarContaPorNome - resolve o nome digitado na coluna "Nome"
    *
    * Equivale ao Valid da Column2 do legado, que chamava fAcessoContas com
    * pTip = 'D'. Casamento EXATO pelo nome (rclis), com RTRIM dos dois lados
    * porque rclis eh char(50) e o usuario nao digita o padding.
    *
    * Nome NAO eh unico em SigCdCli: achando mais de um registro este metodo
    * devolve .F. e deixa o desempate para o picker do Form (que abre com
    * BuscarContasLike), em vez de escolher um por conta propria.
    *==========================================================================
    PROCEDURE BuscarContaPorNome(par_cNome)
        LOCAL loc_lSucesso, loc_cNome, loc_cSQL, loc_nResultado, loc_oErro

        loc_lSucesso = .F.
        loc_cNome = IIF(VARTYPE(par_cNome) = "C", ALLTRIM(par_cNome), "")

        IF EMPTY(loc_cNome) OR TYPE("gnConnHandle") != "N"
            RETURN .F.
        ENDIF

        IF gnConnHandle <= 0
            THIS.this_cMensagemErro = "Sem conex" + CHR(227) + "o com o banco de dados."
            RETURN .F.
        ENDIF

        TRY
            loc_cSQL = "SELECT iclis, rclis" + ;
                       "  FROM SigCdCli" + ;
                       " WHERE RTRIM(rclis) = " + EscaparSQL(loc_cNome)

            THIS.FecharCursor(THIS.this_cCursorConsulta)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorConsulta)

            IF loc_nResultado < 0
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao consultar a conta pelo nome:" + CHR(13) + ;
                        THIS.this_cMensagemErro, "Erro SQL")
            ELSE
                IF USED(THIS.this_cCursorConsulta) ;
                        AND RECCOUNT(THIS.this_cCursorConsulta) = 1
                    SELECT (THIS.this_cCursorConsulta)
                    GO TOP

                    THIS.this_cIclis   = ALLTRIM(TratarNulo(iclis, ""))
                    THIS.this_cRclis   = ALLTRIM(TratarNulo(rclis, ""))
                    THIS.this_cIdConta = THIS.GerarCodigoBarras(THIS.this_cIclis)

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.BuscarContaPorNome")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BuscarContasLike - popula o cursor do picker com as contas candidatas
    *
    * Usado pelo Form quando o casamento exato falha: o valor digitado vira
    * filtro de PREFIXO (LIKE 'valor%'), nunca '%valor%' com curinga a
    * esquerda - o "contem" eh justamente o que faz fAcessoContas() escolher a
    * conta errada sozinho.
    *
    * par_cTipo "C" ordena por codigo, "D" ordena por nome - mesma distincao
    * dos dois Valid do legado. Sem resultado no prefixo, cai para a lista
    * completa (ordenada), para o usuario nunca ficar com um picker vazio.
    *
    * As colunas saem como iclis/rclis, os mesmos nomes dos demais cursores
    * desta tela.
    *==========================================================================
    PROCEDURE BuscarContasLike(par_cTipo, par_cValor)
        LOCAL loc_lSucesso, loc_cTipo, loc_cValor, loc_cSQL, loc_cOrdem
        LOCAL loc_nResultado, loc_oErro

        loc_lSucesso = .F.
        loc_cTipo = IIF(VARTYPE(par_cTipo) = "C" AND UPPER(ALLTRIM(par_cTipo)) == "D", "D", "C")
        loc_cValor = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), "")
        loc_cOrdem = IIF(loc_cTipo == "D", " ORDER BY rclis, iclis", " ORDER BY iclis")

        IF TYPE("gnConnHandle") != "N"
            RETURN .F.
        ENDIF

        IF gnConnHandle <= 0
            THIS.this_cMensagemErro = "Sem conex" + CHR(227) + "o com o banco de dados."
            RETURN .F.
        ENDIF

        TRY
            loc_cSQL = "SELECT iclis, rclis" + ;
                       "  FROM SigCdCli"
            IF !EMPTY(loc_cValor)
                loc_cSQL = loc_cSQL + ;
                           " WHERE iclis LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           "    OR RTRIM(rclis) LIKE " + EscaparSQL(loc_cValor + "%")
            ENDIF
            loc_cSQL = loc_cSQL + loc_cOrdem

            THIS.FecharCursor(THIS.this_cCursorBusca)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorBusca)

            IF loc_nResultado < 0
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao listar as contas:" + CHR(13) + ;
                        THIS.this_cMensagemErro, "Erro SQL")
            ELSE
                IF USED(THIS.this_cCursorBusca)
                    IF RECCOUNT(THIS.this_cCursorBusca) = 0 AND !EMPTY(loc_cValor)
                        *-- prefixo sem resultado: abre a lista completa
                        loc_lSucesso = THIS.BuscarContasLike(loc_cTipo, "")
                    ELSE
                        SELECT (THIS.this_cCursorBusca)
                        GO TOP
                        loc_lSucesso = (RECCOUNT(THIS.this_cCursorBusca) > 0)
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.BuscarContasLike")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ObterCaminhoLabel - caminho completo do arquivo de etiqueta
    *
    * Legado: Label Form SigImpFu To Printer Prompt NoConsole (forma BARE, que
    * faz o VFP procurar no diretorio corrente). O caminho tem de vir SEMPRE de
    * gc_4c_CaminhoReports - NUNCA de gc_4c_CaminhoBase + "reports\", que nao
    * tem a navegacao "..\" e produz caminho corrompido.
    *
    * Retorna "" quando o .lbx nao existe, para o Form avisar com o nome do
    * arquivo em vez de deixar estourar erro cru do VFP.
    *==========================================================================
    PROCEDURE ObterCaminhoLabel()
        LOCAL loc_cArquivo, loc_cRetorno

        loc_cRetorno = ""

        IF TYPE("gc_4c_CaminhoReports") != "C"
            THIS.this_cMensagemErro = "Caminho dos relat" + CHR(243) + ;
                "rios n" + CHR(227) + "o configurado."
        ELSE
            loc_cArquivo = FULLPATH(gc_4c_CaminhoReports + THIS.this_cLabelBase + ".lbx")

            IF FILE(loc_cArquivo)
                loc_cRetorno = loc_cArquivo
            ELSE
                THIS.this_cMensagemErro = "Arquivo de etiqueta n" + CHR(227) + ;
                    "o encontrado: " + loc_cArquivo
            ENDIF
        ENDIF

        RETURN loc_cRetorno
    ENDPROC

    *==========================================================================
    * FecharCursor - fecha um alias com seguranca antes de reusar o nome
    *
    * TABLEREVERT() EXIGE buffering: em cursor recem-criado (Buffering = 1) ele
    * NAO eh no-op, estoura o erro 1586 "Function requires row or table
    * buffering mode." - por isso a chamada so acontece com Buffering > 1.
    * USE IN fecha o alias mesmo com buffer sujo, entao nada se perde quando a
    * reversao eh pulada.
    *==========================================================================
    PROCEDURE FecharCursor(par_cAlias)
        LOCAL loc_lFechou

        loc_lFechou = .F.

        IF VARTYPE(par_cAlias) = "C" AND !EMPTY(par_cAlias)
            IF USED(par_cAlias)
                IF CURSORGETPROP("Buffering", par_cAlias) > 1
                    TABLEREVERT(.T., par_cAlias)
                ENDIF
                USE IN (par_cAlias)
            ENDIF
            loc_lFechou = .T.
        ENDIF

        RETURN loc_lFechou
    ENDPROC

    *==========================================================================
    * Destroy - fecha os cursores auxiliares abertos por este BO
    *
    * O cursor da GRADE nao eh fechado aqui: ele eh o RecordSource do Grid e
    * quem o libera eh o Destroy do Form, depois de desfazer o bind.
    *==========================================================================
    PROCEDURE Destroy()
        THIS.FecharCursor(THIS.this_cCursorConsulta)
        THIS.FecharCursor(THIS.this_cCursorBusca)

        DODEFAULT()
    ENDPROC

ENDDEFINE
