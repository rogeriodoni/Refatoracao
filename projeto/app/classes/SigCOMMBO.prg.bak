*====================================================================
* SigCOMMBO.prg
*
* Business Object para a Janela de Comando (SIGCOMM)
* Herda de: BusinessBase
*
* Form OPERACIONAL sem tabela/persistencia propria: a tela original
* (Framework\SIGCOMM.SCX) eh uma janela de comando (console) que
* recebe um comando digitado pelo usuario, decide se encerra o form
* (EXIT/RESU/CANC/QUIT), recusa comandos destrutivos (CLEA/CLOS) e
* executa o restante. Nao ha SELECT, INSERT, UPDATE nem DELETE no
* codigo original (comportamento.json: metodosComSQL=0, totalQueries=0).
*====================================================================

DEFINE CLASS SigCOMMBO AS BusinessBase

    *-- Comando digitado pelo usuario na janela (getCommand.Value)
    this_cComando         = ""   && comando atualmente digitado, a executar

    *-- Ultimo comando executado com sucesso (alimenta o historico/lstCommand)
    this_cUltimoComando   = ""

    *-- .T. quando o comando digitado eh um comando de ENCERRAMENTO da janela
    *-- (EXIT, RESU, CANC ou QUIT - os 4 primeiros chars, case-insensitive)
    this_lComandoEncerra  = .F.

    *-- .T. quando o comando digitado eh um comando BLOQUEADO (CLEAR/CLOSE
    *-- com mais de 5 caracteres) - o legado exibe aviso e nao executa
    this_lComandoBloqueado = .F.

    *-- Resultado da classificacao feita por ClassificarComando(): espelha
    *-- em texto QUAL ramo do "Do Case" do getCommand.Valid legado foi
    *-- escolhido. Valores possiveis:
    *--   "ENCERRA"    -> ThisForm.Release (EXIT/RESU/CANC/QUIT)
    *--   "BLOQUEADO"  -> MessageBox de aviso, NAO executa (CLEAR/CLOSE > 5)
    *--   "LIMPARTELA" -> ThisForm.Cls() no lugar de macro-executar (CLEAR/CLS)
    *--   "EXECUTAR"   -> macro-executa o comando digitado (Otherwise)
    this_cTipoComando     = ""

    *-- Mensagem e titulo do MessageBox exibido quando o comando eh
    *-- BLOQUEADO. Transcritos do legado com CHR() (regra #4 do CLAUDE.md -
    *-- nunca literal acentuado em .prg). Preenchidos no Init.
    this_cMensagemBloqueio = ""
    this_cTituloMensagem   = ""

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = ""
        THIS.this_cCampoChave = ""

        THIS.this_cComando          = ""
        THIS.this_cUltimoComando    = ""
        THIS.this_lComandoEncerra   = .F.
        THIS.this_lComandoBloqueado = .F.
        THIS.this_cTipoComando      = ""

        *-- "Atencao!!!" - titulo do MessageBox (0+48 = icone de aviso)
        THIS.this_cTituloMensagem = "Aten" + CHR(231) + CHR(227) + "o!!!"

        *-- "Nao e Possivel Executar Este Comando Atraves Deste Sistema!!!"
        THIS.this_cMensagemBloqueio = "N" + CHR(227) + "o " + CHR(233) + " Poss" + ;
            CHR(237) + "vel Executar Este Comando Atrav" + CHR(233) + ;
            "s Deste Sistema!!!"

        RETURN .T.
    ENDPROC

    *====================================================================
    * ClassificarComando - Replica o "Do Case" do getCommand.Valid legado,
    * na MESMA ORDEM, decidindo o que o Form deve fazer com o comando
    * digitado. PUBLIC (sem PROTECTED) porque o Form chama este metodo
    * diretamente a partir do handler de Valid/KeyPress do campo de
    * comando - regra #51 do CLAUDE.md: Form nunca chama metodo PROTECTED
    * do BO.
    *
    *   1) Left(Upper(cmd),4) in EXIT,RESU,CANC,QUIT         -> "ENCERRA"
    *   2) Left(Upper(cmd),4) in CLEA,CLOS E Len(Alltrim)>5  -> "BLOQUEADO"
    *   3) Left(Upper(cmd),4) in CLEA,CLS (sem bloqueio)     -> "LIMPARTELA"
    *   4) Otherwise                                         -> "EXECUTAR"
    *
    * NOTA sobre o 3o ramo: o legado testa Inlist(Left(Upper(lcCom),4),
    * 'CLEA','CLEAR','CLS'). Como Left(...,4) nunca devolve mais de 4
    * caracteres, a comparacao com o literal de 5 letras 'CLEAR' e
    * efetivamente redundante (sob SET EXACT ON, que o config.prg liga
    * globalmente, uma string de 4 chars nunca bate com uma de 5) - por
    * isso aqui so 'CLEA' e 'CLS' sao testados, preservando o mesmo
    * conjunto de comandos alcancados pela intencao original.
    *====================================================================
    FUNCTION ClassificarComando(par_cComando)
        LOCAL loc_cComando, loc_cPrefixo4

        loc_cComando = ALLTRIM(NVL(par_cComando, ""))
        THIS.this_cComando          = loc_cComando
        THIS.this_lComandoEncerra   = .F.
        THIS.this_lComandoBloqueado = .F.

        loc_cPrefixo4 = LEFT(UPPER(loc_cComando), 4)

        DO CASE
            CASE INLIST(loc_cPrefixo4, "EXIT", "RESU", "CANC", "QUIT")
                THIS.this_lComandoEncerra = .T.
                THIS.this_cTipoComando = "ENCERRA"

            CASE INLIST(loc_cPrefixo4, "CLEA", "CLOS") AND LEN(ALLTRIM(loc_cComando)) > 5
                THIS.this_lComandoBloqueado = .T.
                THIS.this_cTipoComando = "BLOQUEADO"

            CASE INLIST(loc_cPrefixo4, "CLEA", "CLS")
                THIS.this_cTipoComando = "LIMPARTELA"

            OTHERWISE
                THIS.this_cTipoComando = "EXECUTAR"
        ENDCASE

        RETURN THIS.this_cTipoComando
    ENDFUNC

    *====================================================================
    * ObterMensagemBloqueio / ObterTituloMensagem - Acesso ao texto
    * transcrito do MessageBox exibido quando this_cTipoComando =
    * "BLOQUEADO". PUBLIC pelo mesmo motivo de ClassificarComando().
    *====================================================================
    FUNCTION ObterMensagemBloqueio()
        RETURN THIS.this_cMensagemBloqueio
    ENDFUNC

    FUNCTION ObterTituloMensagem()
        RETURN THIS.this_cTituloMensagem
    ENDFUNC

    *====================================================================
    * MontarMensagemErroExecucao - Replica o texto do MessageBox que o
    * legado monta dentro do "On Error" armado em getCommand.Valid (e no
    * PROCEDURE erro do form, exposto publicamente via a variavel global
    * pcCommand para ser chamado por um comando macro-executado que
    * falhe). Recebe o numero/mensagem do erro JA CAPTURADOS pelo Form
    * (TRY/CATCH em volta da macro-execucao - regra #1 do CLAUDE.md:
    * NUNCA RETURN dentro de TRY/CATCH, e aqui so formatamos texto, nao
    * executamos nada), porque Error()/Message() refletem o estado global
    * do VFP no momento da falha, que so o chamador tem.
    *====================================================================
    FUNCTION MontarMensagemErroExecucao(par_nNumeroErro, par_cMensagemErro)
        LOCAL loc_nNumeroErro, loc_cMensagemErro

        loc_nNumeroErro   = IIF(VARTYPE(par_nNumeroErro) = "N", par_nNumeroErro, 0)
        loc_cMensagemErro = ALLTRIM(NVL(par_cMensagemErro, ""))

        RETURN "O Comando Digitado Ocasionou o Seguinte Erro : " + CHR(13) + CHR(13) + ;
            "Erro N" + CHR(250) + "mero : " + TRANSFORM(loc_nNumeroErro) + CHR(13) + ;
            "Mensagem : " + loc_cMensagemErro + CHR(13) + CHR(13) + ;
            "Verifique o Comando Por Favor e Tente Execut" + CHR(225) + ;
            "-lo Novamente!!!"
    ENDFUNC

    *====================================================================
    * RegistrarComandoExecutado - Guarda o ultimo comando que chegou a
    * ser efetivamente executado (ramos "LIMPARTELA" e "EXECUTAR" - nunca
    * "ENCERRA" nem "BLOQUEADO"). O Form usa THIS.this_cUltimoComando para
    * alimentar o historico (lstCommand.AddItem), que eh controle de UI e
    * por isso fica no Form, nao aqui.
    *====================================================================
    FUNCTION RegistrarComandoExecutado(par_cComando)
        THIS.this_cUltimoComando = ALLTRIM(NVL(par_cComando, ""))
        RETURN THIS.this_cUltimoComando
    ENDFUNC

    *==============================================================================
    * DECISAO DE PROJETO (Fase 2 - BO/Metodos CRUD)
    *
    * Este BO NAO sobrescreve CarregarDoCursor(), Inserir(), Atualizar(),
    * ObterChavePrimaria() nem RegistrarAuditoria(): o dump do legado
    * (SIGCOMM.Init/Load/Unload/Resize/erro/resultado, lstCommand.Click/
    * DblClick/KeyPress, getCommand.Valid/KeyPress, btnSair.Click) nao tem
    * nenhuma tabela, nenhum cursor local e nenhum Select/Insert Into/
    * Update/Delete From/Replace/TableUpdate/.AddCursor - confirmado por
    * comportamento.json (metodosComSQL=0, totalQueries=0). A janela
    * recebe um comando digitado, decide se encerra o form, se bloqueia a
    * execucao ou macro-executa o que foi digitado - nunca grava nem le
    * registro nenhum em tabela alguma.
    *
    * Nao ha coluna para CarregarDoCursor() mapear, nao ha registro para
    * Inserir()/Atualizar() gravar, e ObterChavePrimaria()/
    * RegistrarAuditoria() exigiriam uma chave primaria que este form
    * nunca teve. O comportamento padrao herdado de BusinessBase (recusar
    * a operacao via ExibirFalha) ja e o correto - sobrescrever esses
    * metodos aqui so para preencher a fase exigiria inventar tabela e
    * colunas, o que a regra #22 do CLAUDE.md proibe (a lista de colunas
    * vem do schema, nunca de adivinhacao).
    *
    * O que esta fase REALMENTE entrega, em lugar de CRUD, eh a logica de
    * decisao do "Do Case" do getCommand.Valid legado (ClassificarComando)
    * e os textos de mensagem que ele exibe (ObterMensagemBloqueio/
    * ObterTituloMensagem/MontarMensagemErroExecucao) - que sao a unica
    * "regra de negocio" que este form possui.
    *==============================================================================

ENDDEFINE
