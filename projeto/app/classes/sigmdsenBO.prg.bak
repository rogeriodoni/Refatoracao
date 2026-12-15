*====================================================================
* sigmdsenBO.prg
*
* Business Object para a tela "Mudar Senha" (SIGMDSEN).
*
* Tela OPERACIONAL (o legado herda de "form" generico, NAO de
* frmcadastro): o usuario logado confere a propria senha atual e, so
* depois de a senha conferir, digita a nova senha duas vezes.
*
* Herda de: BusinessBase
*
* TRES tabelas participam do fluxo (todas conferidas contra o schema
* canonico docs/schema.sql em 2026-12-14 - regra CLAUDE.md #14, lido
* com Get-Content -Raw por ser UTF-16):
*
*   SigCdUsu  (PK usuarios char(10)) - LEITURA + UPDATE
*       usuarios    char(10)      NOT NULL  - login do usuario
*       senhas      char(10)      NOT NULL  - senha gravada (CODIFICADA)
*       tdtsenhas   datetime      NULL      - data da ultima troca
*       cativos     char(1)       NOT NULL  - filtro do legado: not cAtivos='N'
*
*   SigCdPac  (PK cidchaves char(20)) - SOMENTE LEITURA (parametros)
*       ntensenhas  numeric(2,0)  NOT NULL  - quantas senhas anteriores
*                                             nao podem ser reaproveitadas
*       lensenha    numeric(2,0)  NOT NULL  - tamanho minimo da nova senha
*
*   SigSySen  (PK cidchaves char(20)) - INSERT (historico de senhas)
*       cidchaves   char(20)      NOT NULL  - fUniqueIds()
*       csenhas     char(10)      NOT NULL  - senha ANTERIOR, codificada
*       cusuarios   char(10)      NOT NULL  - login do usuario
*       cusumaqs    char(32)      NOT NULL  - Padr(Sys(0), 32)
*       tdata1s     datetime      NULL      - data (parte DATE)
*       tdata2s     datetime      NULL      - data/hora completa
*
* O legado NAO inclui registro em SigCdUsu - apenas ALTERA a senha do
* usuario ja cadastrado (Replace SENHAS/tDtSenhas + UpDate). O unico
* INSERT do fluxo tem por destino SigSySen e cobre as 6 colunas da
* tabela, ou seja as 4 NOT NULL sem DEFAULT estao todas contempladas
* (regra CLAUDE.md #22).
*
*--------------------------------------------------------------------
* ATENCAO - PAR DE CRIPTOGRAFIA ASSIMETRICO (ver tambem SigOpCtsBO.prg,
* pafBO.prg, SigOpAlCBO.prg e sigtosenBO.prg, mesma convencao):
*
* A convencao de nomes do legado Fortyus eh INVERTIDA, mas preservada:
*   fCriptografar(valor gravado)    = valor decodificado, comparavel com
*                                     o que o usuario digitou (SENHA.Valid)
*   fDecriptografar(valor digitado) = valor codificado para gravar
*                                     (lcSenha1/lcSenha2 do OK.Click)
*
* Nenhuma das duas foi portada com o contrato correto:
*   - NAO existe utils\fcriptografar.prg. A ausencia eh DELIBERADA: o
*     retorno eh valor de calculo (hash) e qualquer stub escolhe entre
*     dois desastres silenciosos - devolver a senha crua autentica quem
*     nao devia, devolver outro algoritmo recusa todo mundo (regra
*     CLAUDE.md #27, 3a linha da tabela: DEIXAR AUSENTE).
*   - utils\fdecriptografar.prg EXISTE, mas eh wrapper pass-through de
*     OUTRO contrato (decodificar numero de fabricacao de impressora
*     fiscal, nao senha de usuario).
*
* A assimetria eh PERIGOSA justamente na direcao que ESTA tela exerce -
* a GRAVACAO: a conferencia chama fCriptografar, que nao existe e
* portanto ESTOURA (erro visivel, que eh o comportamento correto); a
* gravacao chama fDecriptografar, que existe como pass-through e
* portanto TERIA EXITO gravando a nova senha EM CLARO, sem erro algum.
* Como esta tela existe para TROCAR a senha, quem a usasse ficaria sem
* acesso a propria conta - e sem mensagem nenhuma.
*
* Por isso CodificarSenha() confere a IDA-E-VOLTA
* (fCriptografar(fDecriptografar(x)) == x) antes de gravar, como faz
* SigOpCtsBO.AlterarSenha(), e todas as chamadas as duas funcoes ficam
* dentro de TRY/CATCH, para o erro virar this_cMensagemErro visivel em
* vez de a tela fechar.
* NAO criar utils\fcriptografar.prg com algoritmo inventado: a funcao
* original nao esta legivel em nenhum fonte do acervo (a unica
* ocorrencia eh p-code compilado em Framework/sigmvcab.SCT).
*--------------------------------------------------------------------
*
* FASE 2/8 - Alem das declaracoes de propriedades e do Init() (Fase 1),
* este arquivo ja traz os metodos de dados: CarregarUsuario,
* CarregarDoCursor, CarregarParametros, ValidarSenhaAtual,
* ValidarNovaSenha, CodificarSenha, SenhaJaUtilizada,
* ObterDataHoraServidor, ValidarDados, Atualizar (UPDATE de SigCdUsu +
* INSERT em SigSySen num unico lote atomico), Inserir e
* ObterChavePrimaria.
*====================================================================

DEFINE CLASS sigmdsenBO AS BusinessBase

    *-- ---------------------------------------------------------------
    *-- Parametros recebidos na abertura
    *-- (Init legado: Lparameters lcTipo1, llAbreCi, pnDatSes)
    *-- ---------------------------------------------------------------

    *-- pcTipo1 do legado. '1' = aberto pelo menu (troca voluntaria);
    *-- '2' = troca OBRIGATORIA no login - neste caso o legado, apos
    *-- gravar, faz "Set SysMenu On" + "Do SigMenFin.Prg", e no Cancelar
    *-- faz "Do pEncerrar" (encerra a aplicacao). O default do legado eh
    *-- '1' sempre que o parametro nao chega como caractere.
    this_cTipo1 = "1"

    *-- llAbreCi do legado - recebido no Init e NAO utilizado em nenhum
    *-- dos metodos extraidos do dump; preservado por fidelidade.
    this_lAbreCi = .F.

    *-- pnDatSes do legado ("If Type([pnDatSes])=[N] / Set DataSession to
    *-- pnDatSes"). Guardado aqui so como informacao: trocar a data
    *-- session eh responsabilidade do Form, nunca do BO.
    this_nDataSession = 0

    *-- whenok - propriedade customizada declarada no SCX (RESERVED3
    *-- ClassInfo) sem uso nos metodos extraidos do dump; preservada por
    *-- fidelidade, como this_cUsuLibs em SigOpCtsBO.prg.
    this_lWhenOk = .F.

    *-- ---------------------------------------------------------------
    *-- Identificacao do usuario (SigCdUsu)
    *-- ---------------------------------------------------------------

    *-- usuarios char(10) - login. O legado preenche com m.Usuar (usuario
    *-- logado), nunca com valor escolhido pelo operador: a tela troca a
    *-- senha de QUEM ESTA LOGADO. No sistema novo a origem eh
    *-- gc_4c_UsuarioLogado.
    this_cUsuario = ""

    *-- cativos char(1) - o cursor do legado filtra "not a.cAtivos='N'",
    *-- ou seja usuario inativo nao aparece e a troca nao acontece.
    this_cAtivo = ""

    *-- ---------------------------------------------------------------
    *-- Senha gravada (valores BRUTOS lidos de SigCdUsu)
    *-- ---------------------------------------------------------------

    *-- senhas char(10) - valor CODIFICADO como esta no banco. NUNCA
    *-- comparar direto com o que o usuario digitou: a comparacao do
    *-- legado eh Padr(digitado,10) <> fCriptografar(crSigCdUsu.SENHAS).
    this_cSenhaArmazenada = ""

    *-- tdtsenhas datetime NULL - data da ultima troca de senha ja
    *-- gravada para este usuario.
    this_tDtSenhas = {}

    *-- ---------------------------------------------------------------
    *-- Valores digitados pelo usuario (TRANSITORIOS - nunca persistidos
    *-- como estao; so depois de passar por fDecriptografar)
    *-- ---------------------------------------------------------------

    *-- SENHA.Value - senha ATUAL, informada para conferencia (char(10),
    *-- PasswordChar "*", InputMask "!!!!!!!!!!" no SCX).
    this_cSenhaDigitada = ""

    *-- NSENHA1.Value - nova senha, 1a digitacao.
    this_cSenhaNova1 = ""

    *-- NSENHA2.Value - nova senha, 2a digitacao (confirmacao).
    this_cSenhaNova2 = ""

    *-- ---------------------------------------------------------------
    *-- Parametros de politica de senha (SigCdPac - somente leitura).
    *-- No legado: CursorQuery('SigCdPac', 'crSigCdPac', .f., .f.,
    *-- 'nTenSenhas,lenSenha', 'nTenSenhas')
    *-- ---------------------------------------------------------------

    *-- ntensenhas numeric(2,0) - quantas das ultimas senhas usadas NAO
    *-- podem ser reaproveitadas. Zero DESLIGA a checagem: o legado so
    *-- consulta SigSySen quando crSigCdPac.nTenSenhas > 0.
    this_nTenSenhas = 0

    *-- lensenha numeric(2,0) - tamanho minimo da nova senha. O legado so
    *-- exige quando crSigCdPac.LenSenha > 0.
    this_nLenSenha = 0

    *-- ---------------------------------------------------------------
    *-- Valores do registro de historico (SigSySen)
    *-- ---------------------------------------------------------------

    *-- csenhas char(10) - senha ANTERIOR, ja codificada. No legado eh
    *-- lcSenha1 = fDecriptografar(ThisForm.SENHA.value): a senha que
    *-- estava em uso vai para o HISTORICO, enquanto a nova (lcSenha2)
    *-- vai para SigCdUsu.senhas.
    this_cSenhaHistorico = ""

    *-- Nova senha JA CODIFICADA (lcSenha2 do legado, resultado de
    *-- fDecriptografar(NSENHA1.value) conferido na ida-e-volta). Eh o valor
    *-- que vai para SigCdUsu.senhas. Separado de this_cSenhaNova1/2 (que
    *-- guardam o que o usuario digitou, EM CLARO) porque a checagem de
    *-- reaproveitamento compara contra SigSySen.csenhas, tambem codificada.
    this_cSenhaNovaCodificada = ""

    *-- cusumaqs char(32) - identificacao da maquina, Padr(Sys(0), 32).
    this_cUsuMaquina = ""

    *-- cidchaves char(20) - chave unica Fortyus, fUniqueIds(). NUNCA
    *-- string vazia: o segundo registro colidiria no indice unico
    *-- (regra CLAUDE.md #22).
    this_cIdChave = ""

    *-- tdata2s datetime - data/hora completa, obtida do SERVIDOR no
    *-- legado (.poDataMgr1.GetDateTime()), nao do relogio da estacao.
    this_tDataHora = {}

    *-- tdata1s datetime - parte DATE de this_tDataHora (ptData1s =
    *-- Ttod(ptData2s) no legado). O MESMO valor vai para
    *-- SigCdUsu.tdtsenhas. Na Fase 2 usar ConverterParaData(), nunca
    *-- TTOD() direto sobre valor que passou por property/variavel
    *-- (regra CLAUDE.md #16: TTOD() com DATE dispara erro 11).
    this_dDataSenha = {}

    *-- ---------------------------------------------------------------
    *-- Estado da tela
    *-- ---------------------------------------------------------------

    *-- .T. quando o login informado existe e esta ativo. O legado avisa
    *-- "Usuario Invalido" e desabilita NSENHA1/NSENHA2/OK quando
    *-- Reccount('crSigCdUsu') == 0.
    this_lUsuarioValido = .F.

    *-- .T. quando a senha ATUAL conferiu. Controla o When de NSENHA1 e
    *-- NSENHA2 e o Enabled do botao OK - o legado abre a tela com
    *-- ".Saida.Ok.Enabled = .f." e so libera apos o Valid de SENHA.
    this_lSenhaConferida = .F.

    *-- Campo a focar apos falha de validacao ("SENHA"/"NOVA1"/"NOVA2").
    *-- Ao recusar a nova senha o legado limpa NSENHA2 e NSENHA1 e
    *-- devolve o foco a NSENHA1.
    this_cCampoFoco = ""

    *-- ---------------------------------------------------------------
    *-- Nomes dos cursores (PILAR 3 - nomes DIFERENTES do legado)
    *-- ---------------------------------------------------------------

    *-- crSigCdUsu do legado - registro do usuario em SigCdUsu.
    this_cCursorUsuario = "cursor_4c_Usuario"

    *-- crSigCdPac do legado - parametros de politica de senha.
    this_cCursorParam = "cursor_4c_Param"

    *-- crLogSenha1 do legado - ultimas senhas usadas, lidas de SigSySen.
    this_cCursorHistorico = "cursor_4c_HistSenha"

    *====================================================================
    * Init - Inicializa o Business Object
    *
    * par_cTipo1       - lcTipo1 do legado. Qualquer valor que nao seja
    *                    caractere cai no default '1', exatamente como
    *                    "m.lcTipo1 = Iif(Type('m.lcTipo1')=='C',
    *                    m.lcTipo1,'1')".
    * par_lAbreCi      - llAbreCi do legado (recebido e nao utilizado).
    * par_nDataSession - pnDatSes do legado (quem troca a data session eh
    *                    o Form; aqui o valor so fica guardado).
    *
    * TODOS os parametros sao OPCIONAIS - o legado tolera a chamada sem
    * argumento nenhum, e o BO precisa instanciar tambem no harness de
    * teste, que nao passa parametro.
    *
    * NAO verifica a conexao aqui, embora o legado verifique ("If
    * m.lnErro1>0 ... Else Messagebox('Impossivel Efetuar Conexao com
    * Servidor de Banco de Dados.') / Return(.f.)"): no sistema novo
    * gnConnHandle pode valer -1 em validacao de UI / modo teste, e um
    * Init devolvendo .F. MATA o form antes de ele abrir. A conferencia
    * de conexao pertence aos metodos que de fato consultam o banco
    * (Fase 2), onde a falha vira this_cMensagemErro visivel.
    *====================================================================
    PROCEDURE Init(par_cTipo1, par_lAbreCi, par_nDataSession)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            DODEFAULT()

            *-- Tabela principal e chave primaria REAIS de SigCdUsu: a PK
            *-- eh "usuarios" (char(10)), conferida no schema canonico.
            *-- NAO existe coluna "cods" nesta tabela.
            THIS.this_cTabela     = "SigCdUsu"
            THIS.this_cCampoChave = "usuarios"

            *-- Parametros da abertura (default '1' como no legado)
            THIS.this_cTipo1 = IIF(VARTYPE(par_cTipo1) = "C" AND !EMPTY(ALLTRIM(par_cTipo1)), ;
                                   ALLTRIM(par_cTipo1), "1")
            THIS.this_lAbreCi = IIF(VARTYPE(par_lAbreCi) = "L", par_lAbreCi, .F.)
            THIS.this_nDataSession = IIF(VARTYPE(par_nDataSession) = "N", par_nDataSession, 0)
            THIS.this_lWhenOk = .F.

            *-- Usuario logado: no legado "m.pcUsuario = m.usuar" - a tela
            *-- so troca a senha de quem esta logado.
            THIS.this_cUsuario = IIF(TYPE("gc_4c_UsuarioLogado") = "C", ;
                                     ALLTRIM(gc_4c_UsuarioLogado), "")

            *-- Identificacao da maquina para SigSySen.cusumaqs char(32)
            THIS.this_cUsuMaquina = PADR(SYS(0), 32)

            *-- Valores lidos do banco (preenchidos na Fase 2)
            THIS.this_cAtivo           = ""
            THIS.this_cSenhaArmazenada = ""
            THIS.this_tDtSenhas        = {}

            *-- Valores digitados pelo usuario
            THIS.this_cSenhaDigitada = ""
            THIS.this_cSenhaNova1    = ""
            THIS.this_cSenhaNova2    = ""

            *-- Politica de senha: zero em ambos DESLIGA as checagens, que
            *-- eh o comportamento do legado quando SigCdPac nao traz os
            *-- parametros (ele so checa com nTenSenhas > 0 / LenSenha > 0)
            THIS.this_nTenSenhas = 0
            THIS.this_nLenSenha  = 0

            *-- Registro de historico (preenchido na gravacao)
            THIS.this_cSenhaHistorico = ""
            THIS.this_cIdChave        = ""
            THIS.this_tDataHora       = {}
            THIS.this_dDataSenha      = {}

            *-- Estado inicial: o legado abre com o botao OK desabilitado
            *-- e so o libera depois que a senha atual conferir
            THIS.this_lUsuarioValido  = .F.
            THIS.this_lSenhaConferida = .F.
            THIS.this_cCampoFoco      = ""

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MostrarErro(loc_oErro, "sigmdsenBO.Init")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarUsuario - Legado (Init do form):
    *   m.lcMcrSql1 = [select a.* from SigCdUsu a where not a.cAtivos='N'
    *                  and a.usuarios=?m.pcUsuario order by a.usuarios]
    *   .AddCursor('SigCdUsu','usuarios','crSigCdUsu',.f.,.f.,m.lcMcrSql1)
    *   .poDatamgr1.Requery('crSigCdUsu')
    *
    * Tambem cobre o Requery do USUARIO.Valid, que no legado reexecuta a
    * MESMA query com o valor corrente e, achando Reccount == 0, avisa
    * "Usuario Invalido" e desabilita NSENHA1/NSENHA2/OK.
    *
    * par_cUsuario - login a consultar. Omitido, usa this_cUsuario (que o
    *                Init preencheu com gc_4c_UsuarioLogado, como o legado
    *                faz com m.pcUsuario = m.usuar).
    * Ret: .T. quando a consulta rodou E achou o usuario ATIVO.
    *
    * O filtro "not cativos = 'N'" eh transcrito do legado: usuario inativo
    * nao aparece, e por isso a troca de senha nao acontece para ele.
    *
    * this_lSenhaConferida eh ZERADO aqui: recarregar o usuario invalida
    * qualquer conferencia anterior (o legado desabilita OK no mesmo ponto).
    *====================================================================
    PROCEDURE CarregarUsuario(par_cUsuario)
        LOCAL loc_lSucesso, loc_cUsuario, loc_cSQL, loc_nResultado, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        loc_cUsuario = IIF(VARTYPE(par_cUsuario) = "C" AND !EMPTY(ALLTRIM(par_cUsuario)), ;
                           ALLTRIM(par_cUsuario), ALLTRIM(NVL(THIS.this_cUsuario, "")))

        THIS.this_cUsuario        = loc_cUsuario
        THIS.this_lUsuarioValido  = .F.
        THIS.this_lSenhaConferida = .F.

        TRY
            DO CASE
                CASE EMPTY(loc_cUsuario)
                    THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido"

                CASE TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                    THIS.this_cMensagemErro = "Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                        "o com Servidor de Banco de Dados."

                OTHERWISE
                    *-- Regra CLAUDE.md #52: fechar o alias antes do SQLEXEC,
                    *-- guardando pelo BUFFERING (TABLEREVERT sem buffering
                    *-- dispara erro 1586); USE IN fecha mesmo com buffer sujo.
                    IF USED(THIS.this_cCursorUsuario)
                        IF CURSORGETPROP("Buffering", THIS.this_cCursorUsuario) > 1
                            TABLEREVERT(.T., THIS.this_cCursorUsuario)
                        ENDIF
                        USE IN (THIS.this_cCursorUsuario)
                    ENDIF

                    loc_cSQL = "SELECT a.usuarios, a.senhas, a.cativos, a.tdtsenhas" + ;
                        " FROM SigCdUsu a" + ;
                        " WHERE NOT a.cativos = 'N'" + ;
                        "   AND a.usuarios = " + EscaparSQL(PADR(loc_cUsuario, 10)) + ;
                        " ORDER BY a.usuarios"

                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorUsuario)

                    DO CASE
                        CASE loc_nResultado < 0
                            THIS.this_cMensagemErro = "Erro ao consultar o usu" + CHR(225) + "rio:" + ;
                                CHR(13) + CapturarErroSQL()

                        CASE RECCOUNT(THIS.this_cCursorUsuario) = 0
                            *-- Legado: "= MessageBox('Usuario Invalido')" +
                            *-- desabilita NSENHA1/NSENHA2/OK. Quem EXIBE eh o
                            *-- form; aqui ficam a mensagem e o estado.
                            THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido"

                        OTHERWISE
                            THIS.this_lUsuarioValido = THIS.CarregarDoCursor(THIS.this_cCursorUsuario)
                            loc_lSucesso = THIS.this_lUsuarioValido
                    ENDCASE
            ENDCASE
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Le o registro de SigCdUsu para as propriedades.
    *
    * Regra CLAUDE.md #9 (Problema 9 do FormCor): SELECT (alias) ANTES de
    * acessar o campo - a sintaxe (variavel).campo eh INVALIDA em VFP9.
    *
    * senhas eh lido BRUTO (codificado). NAO decodificar aqui: a
    * decodificacao fica em ValidarSenhaAtual, no instante exato da
    * comparacao, para nunca conferir contra valor obsoleto se a senha for
    * trocada entre a carga e o Valid (mesmo criterio de SigOpCtsBO).
    *
    * par_cAliasCursor - alias a ler. Omitido, usa this_cCursorUsuario.
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado, loc_cAlias
        loc_lResultado = .F.

        loc_cAlias = IIF(VARTYPE(par_cAliasCursor) = "C" AND !EMPTY(ALLTRIM(par_cAliasCursor)), ;
                         ALLTRIM(par_cAliasCursor), ALLTRIM(NVL(THIS.this_cCursorUsuario, "")))

        IF !EMPTY(loc_cAlias) AND USED(loc_cAlias)
            SELECT (loc_cAlias)
            LOCATE
            IF !EOF()
                THIS.this_cUsuario         = ALLTRIM(TratarNulo(usuarios, "C"))
                THIS.this_cSenhaArmazenada = TratarNulo(senhas, "C")
                THIS.this_cAtivo           = TratarNulo(cativos, "C")

                *-- tdtsenhas eh datetime NULL. ConverterParaData normaliza
                *-- DATE/DATETIME/CHAR; TTOD() direto estouraria erro 11 se o
                *-- valor chegasse como DATE (regra CLAUDE.md #16).
                THIS.this_tDtSenhas = ConverterParaData(TratarNulo(tdtsenhas, {}))

                loc_lResultado = .T.
            ENDIF
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * CarregarParametros - Legado (Init do form):
    *   .poDataMgr1.CursorQuery('SigCdPac', 'crSigCdPac', .f., .f.,
    *                           'nTenSenhas,lenSenha', 'nTenSenhas')
    *
    * SigCdPac eh a linha unica de parametros do sistema (PK cidchaves):
    *   ntensenhas numeric(2,0) - quantas das ultimas senhas NAO podem ser
    *                             reaproveitadas (0 DESLIGA a checagem)
    *   lensenha   numeric(2,0) - tamanho minimo da nova senha (0 DESLIGA)
    *
    * Ret: .T. se a consulta rodou e trouxe a linha de parametros.
    *
    * Parametro ausente deixa os dois em ZERO, que eh exatamente o
    * comportamento do legado quando SigCdPac nao traz valor: ele so checa
    * com "crSigCdPac.nTenSenhas > 0" e "crSigCdPac.LenSenha > 0".
    *====================================================================
    PROCEDURE CarregarParametros()
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        THIS.this_nTenSenhas = 0
        THIS.this_nLenSenha  = 0

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                    "o com Servidor de Banco de Dados."
            ELSE
                IF USED(THIS.this_cCursorParam)
                    IF CURSORGETPROP("Buffering", THIS.this_cCursorParam) > 1
                        TABLEREVERT(.T., THIS.this_cCursorParam)
                    ENDIF
                    USE IN (THIS.this_cCursorParam)
                ENDIF

                loc_cSQL = "SELECT ntensenhas, lensenha FROM SigCdPac"

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorParam)

                IF loc_nResultado < 0
                    THIS.this_cMensagemErro = "Erro ao ler os par" + CHR(226) + "metros de senha:" + ;
                        CHR(13) + CapturarErroSQL()
                ELSE
                    IF USED(THIS.this_cCursorParam) AND RECCOUNT(THIS.this_cCursorParam) > 0
                        SELECT (THIS.this_cCursorParam)
                        LOCATE
                        IF !EOF()
                            *-- Colunas numeric(2,0) chegam como Numerico; o
                            *-- TratarNulo garante zero se vier NULL.
                            THIS.this_nTenSenhas = TratarNulo(ntensenhas, 0)
                            THIS.this_nLenSenha  = TratarNulo(lensenha, 0)
                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ValidarSenhaAtual - Legado (SENHA.Valid, e o MESMO teste repetido no
    * When de NSENHA1 e de NSENHA2):
    *   Select crSigCdUsu / Locate
    *   If Padr(this.value,10) <> fCriptografar(crSigCdUsu.SENHAS)
    *       =messagebox('Senha incorreta') / SENHA.value = space(10)
    *       nsenha1.enabled=.f. / nsenha2.enabled=.f. / saida.ok.enabled=.f.
    *   Else
    *       nsenha1.enabled=.t. / nsenha2.enabled=.t. / saida.ok.enabled=.t.
    *   EndIf
    *
    * par_cSenhaDigitada - SENHA.Value
    * Ret: .T. quando a senha atual confere. this_lSenhaConferida espelha o
    *      resultado e eh o que libera NSENHA1/NSENHA2/OK no form - ou seja,
    *      serve tambem ao When dos dois campos de nova senha.
    *
    * Quem limpa o campo e exibe "Senha incorreta" eh o FORM - aqui ficam o
    * estado e a mensagem. A chamada a fCriptografar roda dentro do TRY de
    * proposito: a funcao NAO foi portada (ver cabecalho) e a ausencia tem
    * de virar this_cMensagemErro VISIVEL, nunca fechar a tela.
    *====================================================================
    PROCEDURE ValidarSenhaAtual(par_cSenhaDigitada)
        LOCAL loc_lSucesso, loc_cDigitada, loc_cDecodificada, loc_cAlias, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        loc_cDigitada = NVL(par_cSenhaDigitada, "")
        THIS.this_cSenhaDigitada  = loc_cDigitada
        THIS.this_lSenhaConferida = .F.

        loc_cAlias = ALLTRIM(NVL(THIS.this_cCursorUsuario, ""))

        TRY
            DO CASE
                CASE !THIS.this_lUsuarioValido
                    THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido"
                    THIS.this_cCampoFoco    = "SENHA"

                CASE EMPTY(loc_cAlias)
                    THIS.this_cMensagemErro = "Registro do usu" + CHR(225) + "rio n" + CHR(227) + ;
                        "o est" + CHR(225) + " carregado."
                    THIS.this_cCampoFoco    = "SENHA"

                CASE !USED(loc_cAlias)
                    THIS.this_cMensagemErro = "Registro do usu" + CHR(225) + "rio n" + CHR(227) + ;
                        "o est" + CHR(225) + " carregado."
                    THIS.this_cCampoFoco    = "SENHA"

                OTHERWISE
                    *-- Legado reposiciona o cursor antes de ler a coluna
                    SELECT (loc_cAlias)
                    LOCATE

                    *-- fCriptografar DECODIFICA o valor gravado (a convencao de
                    *-- nomes do legado eh invertida - ver cabecalho).
                    loc_cDecodificada = fCriptografar(senhas)

                    IF PADR(loc_cDigitada, 10) == PADR(NVL(loc_cDecodificada, ""), 10)
                        THIS.this_lSenhaConferida = .T.
                        THIS.this_cCampoFoco      = ""
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "Senha incorreta"
                        THIS.this_cCampoFoco    = "SENHA"
                    ENDIF
            ENDCASE
        CATCH TO loc_oErro
            THIS.this_cMensagemErro   = loc_oErro.Message
            THIS.this_lSenhaConferida = .F.
            THIS.this_cCampoFoco      = "SENHA"
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ValidarNovaSenha - Legado (OK.Click, bloco DO CASE):
    *   Case NSENHA1.Value == Usuario.Value
    *        'A Nova Senha Nao Pode Ser Igual ao Nome Usuario.'
    *   Case NSENHA1.value == Senha.Value
    *        'A Nova Senha Nao Pode Ser Igual a Senha Anterior.'
    *   Case NSENHA2.value <> NSENHA1.Value
    *        'A Nova Senha Nao Confere Senha Redigitada.'
    *   Case Len(Alltrim(NSENHA1.value)) < crSigCdPac.LenSenha
    *        AND crSigCdPac.LenSenha > 0
    *        'Senha Invalida. Obrigatorio Preencher com pelo Menos N Caracteres.'
    *
    * A ORDEM das quatro regras eh a do legado e NAO se reordena: a
    * primeira que casa eh a mensagem que o usuario ve. O teste de tamanho
    * so vale com LenSenha > 0 (parametro zerado DESLIGA a exigencia) - a
    * condicao que CERCA a regra faz parte dela (regra CLAUDE.md #21b).
    *
    * par_cNova1 - NSENHA1.Value | par_cNova2 - NSENHA2.Value
    * Ret: .T. quando as quatro regras passam.
    *
    * Comparacao com PADR(...,10): os campos sao char(10) e o legado usa
    * "==" (exato, inclusive brancos a direita) sobre valores vindos de
    * TextBox com mascara de 10 posicoes. Normalizar os dois lados em 10
    * reproduz a INTENCAO do teste sem depender de o TextBox ter preenchido
    * ou nao o resto da mascara.
    *
    * Ao recusar, o legado limpa NSENHA2 e NSENHA1 e devolve o foco a
    * NSENHA1 - por isso this_cCampoFoco = "NOVA1". Quem limpa os campos e
    * exibe a mensagem eh o form.
    *====================================================================
    PROCEDURE ValidarNovaSenha(par_cNova1, par_cNova2)
        LOCAL loc_lSucesso, loc_cNova1, loc_cNova2
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        loc_cNova1 = NVL(par_cNova1, "")
        loc_cNova2 = NVL(par_cNova2, "")
        THIS.this_cSenhaNova1 = loc_cNova1
        THIS.this_cSenhaNova2 = loc_cNova2

        DO CASE
            CASE PADR(loc_cNova1, 10) == PADR(ALLTRIM(NVL(THIS.this_cUsuario, "")), 10)
                THIS.this_cMensagemErro = "A Nova Senha N" + CHR(227) + ;
                    "o Pode Ser Igual ao Nome Usuario."

            CASE PADR(loc_cNova1, 10) == PADR(NVL(THIS.this_cSenhaDigitada, ""), 10)
                THIS.this_cMensagemErro = "A Nova Senha N" + CHR(227) + ;
                    "o Pode Ser Igual a Senha Anterior."

            CASE !(PADR(loc_cNova2, 10) == PADR(loc_cNova1, 10))
                THIS.this_cMensagemErro = "A Nova Senha N" + CHR(227) + ;
                    "o Confere Senha Redigitada."

            CASE LEN(ALLTRIM(loc_cNova1)) < THIS.this_nLenSenha AND THIS.this_nLenSenha > 0
                THIS.this_cMensagemErro = "Senha Inv" + CHR(225) + "lida. Obrigatorio Preencher " + ;
                    "com pelo Menos " + ALLTRIM(STR(THIS.this_nLenSenha, 20, 0)) + " Caracteres."

            OTHERWISE
                loc_lSucesso = .T.
        ENDCASE

        THIS.this_cCampoFoco = IIF(loc_lSucesso, "", "NOVA1")

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CodificarSenha - Codifica a senha para gravacao e CONFERE A IDA-E-VOLTA
    * antes de devolver o valor.
    *
    * Legado: lcSenha1 = fDecriptografar(SENHA.value)   (senha ANTERIOR)
    *         lcSenha2 = fDecriptografar(NSENHA1.value) (senha NOVA)
    * (a convencao de nomes eh invertida: fDecriptografar CODIFICA).
    *
    * par_cSenha - senha em claro, como o usuario digitou
    * Ret: senha CODIFICADA, ou string vazia quando nao eh seguro gravar
    *      (this_cMensagemErro fica preenchido nesse caso).
    *
    * A guarda de ida-e-volta NAO existe no legado porque la as duas
    * funcoes existem e sao inversas de verdade - com elas a checagem sempre
    * passa e o comportamento eh identico. Aqui ela eh o que impede GRAVAR
    * uma senha que a propria conferencia (ValidarSenhaAtual, que chama
    * fCriptografar) nao conseguiria ler de volta.
    *
    * O par esta ASSIMETRICO neste ambiente: fCriptografar NAO foi portada,
    * enquanto utils\fdecriptografar.prg existe como PASS-THROUGH de OUTRO
    * contrato (numero de fabricacao de impressora fiscal). Sem esta guarda
    * a gravacao "funciona" calada e grava a senha EM CLARO; no acesso
    * seguinte fCriptografar(<claro>) nao casa com o que o usuario digita e
    * ele fica SEM ACESSO A PROPRIA CONTA, sem erro na tela - e esta tela
    * existe justamente para trocar a senha. Exatamente o desastre
    * silencioso que a regra CLAUDE.md #27 proibe ("stub que devolve VALOR
    * DE CALCULO: DEIXAR AUSENTE").
    *
    * Hoje a conferencia abaixo estoura (fCriptografar ausente), o CATCH
    * devolve a mensagem ao form e NADA eh gravado: a ausencia continua
    * VISIVEL, como a regra manda. No dia em que fCriptografar for
    * recuperada, esta linha passa a ser a afericao real de que ida e volta
    * usam o MESMO algoritmo - e segue recusando a gravacao se nao usarem.
    *====================================================================
    FUNCTION CodificarSenha(par_cSenha)
        LOCAL loc_cClaro, loc_cCodificada, loc_cRetorno, loc_oErro
        loc_cRetorno = ""

        loc_cClaro = NVL(par_cSenha, "")

        TRY
            loc_cCodificada = NVL(fDecriptografar(loc_cClaro), "")

            IF PADR(NVL(fCriptografar(loc_cCodificada), ""), 10) == PADR(loc_cClaro, 10)
                loc_cRetorno = loc_cCodificada
            ELSE
                THIS.this_cMensagemErro = "A nova senha n" + CHR(227) + "o pode ser gravada: " + ;
                    "a codifica" + CHR(231) + CHR(227) + "o e a confer" + CHR(234) + "ncia de senha " + ;
                    "usam algoritmos diferentes neste ambiente. Nada foi alterado."
                loc_cRetorno = ""
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_cRetorno = ""
        ENDTRY

        RETURN loc_cRetorno
    ENDFUNC

    *====================================================================
    * SenhaJaUtilizada - Legado (OK.Click, bloco "If crSigCdPac.nTenSenhas > 0"):
    *   lcMcrSql1 = [Select Top ] + Alltrim(Str(crSigCdPac.nTenSenhas,20,0)) +
    *               [ a.tdata1s,a.csenhas From SigSySen a
    *                 Where a.cusuarios='] + lcUsuar + [' Order By 1 Desc]
    *   Scan: If crLogSenha1.cSenhas == lcSenha2
    *             'Nova Senha Nao Pode Coincidir Com a(s) N Ultima(s) Utilizada(s).'
    *
    * par_cSenhaCodificada - a nova senha JA codificada (lcSenha2 do legado):
    *   a comparacao eh contra csenhas, que tambem esta codificada no banco.
    * Ret: .T. quando a senha JA foi usada nas ultimas this_nTenSenhas
    *      trocas (ou seja, .T. = RECUSAR).
    *
    * this_nTenSenhas = 0 DESLIGA a checagem, como no legado: nesse caso
    * SigSySen nem eh consultada e o retorno eh .F. (pode usar).
    *
    * "Order By 1 Desc" ordena por tdata1s (1a coluna do SELECT) - o legado
    * pega as N trocas MAIS RECENTES. Manter tdata1s na lista de colunas: eh
    * o criterio de ordenacao, nao enfeite.
    *====================================================================
    PROCEDURE SenhaJaUtilizada(par_cSenhaCodificada)
        LOCAL loc_lJaUsada, loc_cSenha, loc_cSQL, loc_nResultado, loc_oErro
        loc_lJaUsada = .F.

        loc_cSenha = NVL(par_cSenhaCodificada, "")

        TRY
            IF THIS.this_nTenSenhas > 0 AND !EMPTY(ALLTRIM(NVL(THIS.this_cUsuario, "")))
                IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                    THIS.this_cMensagemErro = "Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                        "o com Servidor de Banco de Dados."
                    *-- Sem como conferir o historico, a senha NAO eh liberada:
                    *-- o legado so grava com Retorno = .t.
                    loc_lJaUsada = .T.
                ELSE
                    IF USED(THIS.this_cCursorHistorico)
                        IF CURSORGETPROP("Buffering", THIS.this_cCursorHistorico) > 1
                            TABLEREVERT(.T., THIS.this_cCursorHistorico)
                        ENDIF
                        USE IN (THIS.this_cCursorHistorico)
                    ENDIF

                    loc_cSQL = "SELECT TOP " + ALLTRIM(STR(THIS.this_nTenSenhas, 20, 0)) + ;
                        " a.tdata1s, a.csenhas" + ;
                        " FROM SigSySen a" + ;
                        " WHERE a.cusuarios = " + EscaparSQL(PADR(ALLTRIM(THIS.this_cUsuario), 10)) + ;
                        " ORDER BY 1 DESC"

                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorHistorico)

                    IF loc_nResultado < 0
                        THIS.this_cMensagemErro = "Erro ao consultar o hist" + CHR(243) + ;
                            "rico de senhas:" + CHR(13) + CapturarErroSQL()
                        loc_lJaUsada = .T.
                    ELSE
                        IF USED(THIS.this_cCursorHistorico)
                            SELECT (THIS.this_cCursorHistorico)
                            SCAN
                                IF PADR(TratarNulo(csenhas, ""), 10) == PADR(loc_cSenha, 10)
                                    THIS.this_cMensagemErro = "Nova Senha N" + CHR(227) + ;
                                        "o Pode Coincidir Com a(s) " + ;
                                        ALLTRIM(STR(THIS.this_nTenSenhas, 20, 0)) + ;
                                        " Ultima(s) Utilizada(s)."
                                    loc_lJaUsada = .T.
                                    EXIT
                                ENDIF
                            ENDSCAN
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            *-- Idem: falha ao conferir o historico NAO libera a senha.
            loc_lJaUsada = .T.
        ENDTRY

        RETURN loc_lJaUsada
    ENDPROC

    *====================================================================
    * ObterDataHoraServidor - Legado: m.ptData2s = .poDataMgr1.GetDateTime()
    *
    * A data/hora vem do SERVIDOR, nao do relogio da estacao: ela carimba o
    * historico de senhas (SigSySen.tdata1s/tdata2s) e a data da ultima
    * troca (SigCdUsu.tdtsenhas), que a politica de expiracao de senha
    * compara depois. Estacao com relogio adiantado "venceria" a senha antes
    * da hora; atrasada, nunca.
    *
    * Ret: DATETIME do servidor; DATETIME() local so no fallback (sem
    *      conexao ou consulta recusada), igual ao que sigtosenBO faz - a
    *      troca de senha nao pode ficar impedida por GETDATE() indisponivel.
    *====================================================================
    FUNCTION ObterDataHoraServidor()
        LOCAL loc_tRetorno, loc_nResultado, loc_oErro
        loc_tRetorno = DATETIME()

        TRY
            IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_DtServidor")
                    IF CURSORGETPROP("Buffering", "cursor_4c_DtServidor") > 1
                        TABLEREVERT(.T., "cursor_4c_DtServidor")
                    ENDIF
                    USE IN cursor_4c_DtServidor
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, "SELECT GETDATE() AS dtServidor", ;
                    "cursor_4c_DtServidor")

                IF loc_nResultado > 0 AND USED("cursor_4c_DtServidor")
                    SELECT cursor_4c_DtServidor
                    LOCATE
                    IF !EOF()
                        loc_tRetorno = TratarNulo(dtServidor, DATETIME())
                    ENDIF
                    USE IN cursor_4c_DtServidor
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            *-- Relogio local como ultimo recurso. Nao exibe dialogo: o
            *-- fallback eh deliberado e a gravacao segue adiante.
            THIS.this_cMensagemErro = ""
            loc_tRetorno = DATETIME()
        ENDTRY

        RETURN loc_tRetorno
    ENDFUNC

    *====================================================================
    * ValidarDados - Reune, na ORDEM do legado (OK.Click), tudo o que
    * precisa passar antes de gravar:
    *   1. usuario valido e ativo             (Init / USUARIO.Valid)
    *   2. senha atual conferida              (SENHA.Valid + When de
    *      NSENHA1/NSENHA2 - no legado, sem isso os campos da nova senha
    *      nem ficam editaveis, logo o OK nunca seria alcancado)
    *   3. as quatro regras do DO CASE        (ValidarNovaSenha)
    *   4. nova senha nao repete as N ultimas (SenhaJaUtilizada)
    *
    * Chamado por BusinessBase.Salvar(). A mensagem fica em
    * this_cMensagemErro e quem EXIBE eh ExibirFalha() da base - por isso o
    * form NAO precisa de ELSE no IF <bo>.Salvar() (regra CLAUDE.md #20).
    *
    * A codificacao das duas senhas acontece AQUI porque o passo 4 compara a
    * nova JA CODIFICADA contra SigSySen.csenhas, que tambem esta
    * codificada - exatamente como o legado, que calcula lcSenha1/lcSenha2
    * antes do bloco de historico. O resultado fica em
    * this_cSenhaNovaCodificada (vai para SigCdUsu.senhas) e
    * this_cSenhaHistorico (senha ANTERIOR, vai para SigSySen.csenhas).
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_cNovaCodificada, loc_cAnteriorCodificada
        loc_lValido = .F.
        THIS.this_cMensagemErro = ""

        THIS.this_cSenhaNovaCodificada = ""
        THIS.this_cSenhaHistorico      = ""

        DO CASE
            CASE !THIS.this_lUsuarioValido
                THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido"
                THIS.this_cCampoFoco    = "SENHA"

            CASE !THIS.this_lSenhaConferida
                THIS.this_cMensagemErro = "Senha incorreta"
                THIS.this_cCampoFoco    = "SENHA"

            CASE !THIS.ValidarNovaSenha(THIS.this_cSenhaNova1, THIS.this_cSenhaNova2)
                *-- ValidarNovaSenha JA preencheu this_cMensagemErro e deixou
                *-- this_cCampoFoco = "NOVA1"

            OTHERWISE
                *-- Legado: lcSenha2 = fDecriptografar(NSENHA1.value) - a NOVA
                loc_cNovaCodificada = THIS.CodificarSenha(THIS.this_cSenhaNova1)

                *-- Legado: lcSenha1 = fDecriptografar(SENHA.value) - a ANTERIOR,
                *-- que vai para o HISTORICO em SigSySen.csenhas
                loc_cAnteriorCodificada = THIS.CodificarSenha(THIS.this_cSenhaDigitada)

                DO CASE
                    CASE EMPTY(loc_cNovaCodificada) OR EMPTY(loc_cAnteriorCodificada)
                        *-- CodificarSenha JA preencheu this_cMensagemErro com o
                        *-- motivo (funcao ausente ou ida-e-volta divergente)
                        THIS.this_cCampoFoco = "NOVA1"

                    CASE THIS.SenhaJaUtilizada(loc_cNovaCodificada)
                        *-- SenhaJaUtilizada JA preencheu this_cMensagemErro
                        THIS.this_cCampoFoco = "NOVA1"

                    OTHERWISE
                        THIS.this_cSenhaNovaCodificada = loc_cNovaCodificada
                        THIS.this_cSenhaHistorico      = loc_cAnteriorCodificada
                        THIS.this_cCampoFoco           = ""
                        loc_lValido = .T.
                ENDCASE
        ENDCASE

        RETURN loc_lValido
    ENDPROC

    *====================================================================
    * Atualizar - Legado (OK.Click, bloco final "If Retorno"):
    *   m.ptData2s = .poDataMgr1.GetDateTime()
    *   m.ptData1s = Ttod(m.ptData2s)
    *   Replace SENHAS With lcSenha2, tDtSenhas With m.ptData1s In ('crSigCdUsu')
    *   Insert Into SigSySen (cusuarios,csenhas,tdata1s,tdata2s,cusumaqs,cidchaves)
    *   .poDataMgr1.UpDate('crSigCdUsu')
    *   .poDataMgr1.Commit()  /  .poDataMgr1.RollBack() se algum passo falhar
    *   Se nada disso deu certo: MessageBox('Erro de Processamento ')
    *
    * Esta tela NUNCA inclui usuario: ela ALTERA a senha de quem ja existe
    * (UPDATE em SigCdUsu) e ACRESCENTA uma linha ao historico (INSERT em
    * SigSySen). As duas gravacoes sao UMA operacao - historico sem a troca,
    * ou troca sem historico, deixariam a politica de reaproveitamento de
    * senha (SenhaJaUtilizada) mentindo.
    *
    * ATOMICIDADE - as duas instrucoes vao num SQLEXEC UNICO, com o controle
    * de transacao em T-SQL. Medido em 2026-10-06 neste ambiente:
    *     SQLGETPROP(0, "Transactions") = 2   (MANUAL)
    *     SELECT @@TRANCOUNT numa conexao recem-aberta = 1
    * ou seja, o VFP JA abre uma transacao por conta propria. Um "BEGIN
    * TRANSACTION" mandado por SQLEXEC so ANINHA (TRANCOUNT 2) e o COMMIT
    * correspondente volta para 1 SEM EFETIVAR NADA. Por isso:
    *   - SAVE TRANSACTION quando ja ha transacao aberta (o caso normal),
    *     para o ROLLBACK desfazer SO esta troca e nao a transacao do resto
    *     da aplicacao na mesma conexao;
    *   - BEGIN/COMMIT proprios so quando TRANCOUNT = 0;
    *   - THROW no CATCH, para o erro chegar ao SQLEXEC (que devolve -1) e
    *     CapturarErroSQL() trazer a mensagem real do servidor.
    *
    * O SQLCOMMIT final eh o "Commit()" do legado, que o migrador costuma
    * descartar: com a conexao em transacao MANUAL, sem ele a troca fica
    * presa na transacao aberta e SOME sem erro nenhum na tela. O par fica
    * inerte quando a conexao esta em auto-commit - e o teste de loc_lManual
    * vai em IF ANINHADO, nunca "IF loc_lManual AND SQLCOMMIT(...)", porque
    * VFP9 nao faz curto-circuito e chamaria o SQLCOMMIT de todo jeito.
    *
    * Ret: .T. se a troca foi gravada e efetivada.
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_lManual, loc_oErro
        LOCAL loc_cUsuario, loc_cNova, loc_cAnterior, loc_cMaquina, loc_cChave
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        TRY
            DO CASE
                CASE TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                    THIS.this_cMensagemErro = "Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                        "o com Servidor de Banco de Dados."

                CASE EMPTY(ALLTRIM(NVL(THIS.this_cUsuario, "")))
                    THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido"

                CASE EMPTY(NVL(THIS.this_cSenhaNovaCodificada, ""))
                    *-- Chegar aqui significa que ValidarDados nao rodou ou nao
                    *-- aprovou a codificacao. NAO gravar: sem a guarda de
                    *-- ida-e-volta a senha iria EM CLARO para o banco e o
                    *-- usuario perderia o acesso a propria conta, em silencio.
                    THIS.this_cMensagemErro = "A nova senha n" + CHR(227) + "o foi codificada: " + ;
                        "nada foi alterado."

                OTHERWISE
                    loc_lManual = (SQLGETPROP(gnConnHandle, "Transactions") = 2)

                    *-- Legado: ptData2s = GetDateTime() / ptData1s = Ttod(ptData2s).
                    *-- ConverterParaData no lugar de TTOD() porque o valor passa
                    *-- por property e pode chegar como DATE - TTOD() com DATE
                    *-- dispara erro 11 em runtime (regra CLAUDE.md #16).
                    THIS.this_tDataHora  = THIS.ObterDataHoraServidor()
                    THIS.this_dDataSenha = ConverterParaData(THIS.this_tDataHora)

                    *-- cidchaves char(20) NOT NULL - chave unica Fortyus.
                    *-- NUNCA string vazia: o segundo registro colidiria no
                    *-- indice unico (regra CLAUDE.md #22).
                    THIS.this_cIdChave = LEFT(fUniqueIds(), 20)

                    *-- cusumaqs char(32) NOT NULL - Padr(Sys(0),32) do legado
                    IF EMPTY(ALLTRIM(NVL(THIS.this_cUsuMaquina, "")))
                        THIS.this_cUsuMaquina = PADR(SYS(0), 32)
                    ENDIF

                    *-- Larguras conferidas no schema canonico: SigCdUsu.senhas
                    *-- char(10); SigSySen.csenhas char(10), cusuarios char(10),
                    *-- cusumaqs char(32), cidchaves char(20). O LEFT evita o
                    *-- "String or binary data would be truncated" (regra #19).
                    loc_cUsuario  = LEFT(PADR(ALLTRIM(THIS.this_cUsuario), 10), 10)
                    loc_cNova     = LEFT(PADR(THIS.this_cSenhaNovaCodificada, 10), 10)
                    loc_cAnterior = LEFT(PADR(NVL(THIS.this_cSenhaHistorico, ""), 10), 10)
                    loc_cMaquina  = LEFT(PADR(THIS.this_cUsuMaquina, 32), 32)
                    loc_cChave    = LEFT(PADR(THIS.this_cIdChave, 20), 20)

                    *-- As 4 colunas NOT NULL de SigSySen (cidchaves, csenhas,
                    *-- cusuarios, cusumaqs) estao TODAS no INSERT; tdata1s e
                    *-- tdata2s aceitam NULL (regra CLAUDE.md #22).
                    loc_cSQL = "SET NOCOUNT ON;" + CHR(13) + CHR(10) + ;
                        "DECLARE @nivel int = @@TRANCOUNT;" + CHR(13) + CHR(10) + ;
                        "IF @nivel = 0 BEGIN TRANSACTION" + CHR(13) + CHR(10) + ;
                        "ELSE SAVE TRANSACTION Sen4c;" + CHR(13) + CHR(10) + ;
                        "BEGIN TRY" + CHR(13) + CHR(10) + ;
                        "UPDATE SigCdUsu SET senhas = " + EscaparSQL(loc_cNova) + ;
                        ", tdtsenhas = " + FormatarDataSQL(THIS.this_dDataSenha) + ;
                        " WHERE usuarios = " + EscaparSQL(loc_cUsuario) + ";" + CHR(13) + CHR(10) + ;
                        "INSERT INTO SigSySen" + ;
                        " (cusuarios, csenhas, tdata1s, tdata2s, cusumaqs, cidchaves)" + ;
                        " VALUES (" + EscaparSQL(loc_cUsuario) + ", " + ;
                        EscaparSQL(loc_cAnterior) + ", " + ;
                        FormatarDataSQL(THIS.this_dDataSenha) + ", " + ;
                        FormatarDataSQL(THIS.this_tDataHora) + ", " + ;
                        EscaparSQL(loc_cMaquina) + ", " + ;
                        EscaparSQL(loc_cChave) + ");" + CHR(13) + CHR(10) + ;
                        "IF @nivel = 0 COMMIT TRANSACTION;" + CHR(13) + CHR(10) + ;
                        "END TRY" + CHR(13) + CHR(10) + ;
                        "BEGIN CATCH" + CHR(13) + CHR(10) + ;
                        "IF @nivel = 0 BEGIN IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION; END" + CHR(13) + CHR(10) + ;
                        "ELSE BEGIN IF XACT_STATE() = 1 ROLLBACK TRANSACTION Sen4c; END;" + CHR(13) + CHR(10) + ;
                        "THROW;" + CHR(13) + CHR(10) + ;
                        "END CATCH"

                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                    IF loc_nResultado < 0
                        *-- Legado: MessageBox('Erro de Processamento ') depois do
                        *-- RollBack. A mensagem do servidor vai junto para o
                        *-- diagnostico nao depender de adivinhacao.
                        THIS.this_cMensagemErro = "Erro de Processamento" + CHR(13) + CapturarErroSQL()

                        IF loc_lManual
                            = SQLROLLBACK(gnConnHandle)
                        ENDIF
                    ELSE
                        IF loc_lManual
                            = SQLCOMMIT(gnConnHandle)
                        ENDIF

                        *-- A senha gravada passa a ser a nova: mantem a
                        *-- propriedade coerente com o banco caso a tela siga
                        *-- aberta (o legado fecha logo em seguida).
                        THIS.this_cSenhaArmazenada = loc_cNova
                        THIS.this_tDtSenhas        = THIS.this_dDataSenha

                        *-- Auditoria do sistema novo (unica tabela acrescentada
                        *-- ao schema - PILAR 2). O historico proprio do legado
                        *-- (SigSySen) ja foi gravado no lote acima.
                        THIS.RegistrarAuditoria("UPDATE")

                        loc_lSucesso = .T.
                    ENDIF
            ENDCASE
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro de Processamento" + CHR(13) + loc_oErro.Message + ;
                CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo)

            *-- Desfaz o que ficou em aberto nesta conexao. O erro original ja
            *-- esta em this_cMensagemErro e sera exibido por ExibirFalha().
            IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF SQLGETPROP(gnConnHandle, "Transactions") = 2
                    = SQLROLLBACK(gnConnHandle)
                ENDIF
            ENDIF

            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Esta tela nao cria usuario: o legado so ALTERA a senha de um
    * SigCdUsu que ja existe (Replace + UpDate sobre o cursor carregado no
    * Init). Nao ha caminho no legado que faca "Insert Into SigCdUsu" - o
    * unico INSERT do fluxo tem por destino SigSySen e ja vai no mesmo lote
    * atomico de Atualizar().
    *
    * O metodo existe para que uma chamada indevida a Salvar() em modo de
    * novo registro RECUSE com mensagem clara, em vez de tentar gravar um
    * usuario pela metade. O form usa EditarRegistro(), nunca NovoRegistro().
    *====================================================================
    PROCEDURE Inserir()
        THIS.this_cMensagemErro = "Esta tela apenas altera a senha de um usu" + CHR(225) + ;
            "rio j" + CHR(225) + " cadastrado."
        RETURN .F.
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Chave de SigCdUsu: a coluna "usuarios" char(10)
    * (PRIMARY KEY CLUSTERED, conferida no schema canonico). NAO existe
    * coluna "cods" nesta tabela.
    *
    * Usado por RegistrarAuditoria() da base, chamado em Atualizar().
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(NVL(THIS.this_cUsuario, ""))
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Esta tela nao exclui nada: o SAIDA.Cancela.Click do
    * legado faz RollBack e fecha, e o SAIDA.Click so fecha. O comportamento
    * padrao herdado de BusinessBase ja eh o correto para este caso, por isso
    * o metodo NAO eh sobrescrito aqui.
    *====================================================================

ENDDEFINE
