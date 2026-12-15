# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (1)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'TABINDEX' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: PCCOMMAND

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES SQL
- [GRID-SQL] Campos no ControlSource que nao existem no CREATE CURSOR/SELECT
- [SQL-COLUNA] Nomes de colunas que NAO existem na tabela (validado contra banco real)
  - A mensagem mostra colunas VALIDAS - usar nome EXATO
  - Se sugere "voce quis dizer 'X'?", usar X
- [SQL-TABELA] Tabela inventada que nao existe no original
- [SQL-ASPAS] Aspas duplicadas ou concatenacao sem EscaparSQL
  - EscaparSQL() JA retorna com aspas. FormatarDataSQL() idem.
- [SQL-FILTRO-INVENTADO] Condicao WHERE inventada pela LLM - REMOVER
- [TRANSACAO-AVULSA] COMMIT/ROLLBACK sem BEGIN TRANSACTION - REMOVER

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos


## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigCOMM.prg) - TRECHOS RELEVANTES PARA PASS SQL (1428 linhas total):

*-- Linhas 66 a 85:
66: *
67: *             Sao os DOIS unicos controles de dados do legado - com eles a
68: *             superficie de campos fica COMPLETA, nao ha "segunda metade" a
69: *             deixar para outra fase. Nenhum dos dois leva ControlSource:
70: *             o dump nao declara ControlSource em objeto nenhum e esta tela
71: *             nao tem tabela nem cursor (comportamento.json: metodosComSQL =
72: *             0, totalQueries = 0) - o valor digitado eh lido direto com
73: *             .Value no getCommand.Valid. Vincular a um cursor inexistente
74: *             seria DEFEITO, nao cosmetica: o binding sobrescreveria o que o
75: *             usuario digitou.
76: *
77: *             Tambem NAO ha metodo de pagina de Dados: form FLAT, os campos sao
78: *             filhos DIRETOS da Form (como no legado) e por isso o Top vem
79: *             CRU do SCX, sem a compensacao de +29 dos forms com PageFrame
80: *             oculto.
81: *
82: *   Fase 6/8: ESTA FASE. Esta tela nao tem Page2, nao tem campo adicional e
83: *             nao tem UM UNICO lookup no legado (comportamento.json:
84: *             temLookup = .F. em TODOS os 12 metodos; analise.json:
85: *             lookups = [] e campos = []) - o generico "campos restantes e

*-- Linhas 455 a 502:
455:     * hospedar estes dois controles violaria o PILAR 1 e a regra "NUNCA
456:     * inventar".
457:     *
458:     * SEM ControlSource, de proposito: o legado NAO vincula estes controles a
459:     * tabela nem a cursor - o dump nao declara ControlSource em nenhum objeto,
460:     * e esta tela nao tem SQL algum (comportamento.json: metodosComSQL = 0,
461:     * totalQueries = 0; por isso o SigCOMMBO das Fases 1-2 nao tem tabela). O
462:     * valor digitado eh lido direto com .Value no getCommand.Valid. Apontar o
463:     * campo para um cursor inexistente nao seria cosmetica e sim DEFEITO: o
464:     * ControlSource sobrescreveria o que o usuario digitou.
465:     *
466:     * Geometria, fonte e cores transcritas do dump (PILAR 1).
467:     *--------------------------------------------------------------------------
468:     PROTECTED PROCEDURE ConfigurarCampos()
469:         LOCAL loc_oErro
470: 
471:         TRY
472:             *-- EditBox do comando (TabIndex = 1: primeiro campo do legado).
473:             *-- Height = 100 eh DECLARADO no dump, entao se transcreve - nao
474:             *-- se usa a altura da classe (regra #54 vale para o caso oposto,
475:             *-- quando o SCX NAO declara Height).
476:             THIS.AddObject("obj_4c_GetCommand", "EditBox")
477:             WITH THIS.obj_4c_GetCommand
478:                 .FontName      = "Tahoma"
479:                 .FontSize      = 8
480:                 .Top           = 83
481:                 .Left          = 345
482:                 .Width         = 290
483:                 .Height        = 100
484:                 .SpecialEffect = 1
485:                 .BorderColor   = RGB(100, 100, 100)
486:                 .TabIndex      = 1
487:                 *-- Valor inicial CARACTERE: o controle nao tem ControlSource,
488:                 *-- logo o tipo do .Value vem do que for atribuido aqui. O
489:                 *-- legado limpa o campo com This.Value = [] (string vazia).
490:                 .Value         = ""
491:             ENDWITH
492: 
493:             *-- BINDEVENT "Valid" NAO funciona de forma confiavel em EditBox
494:             *-- (mesma restricao de TextBox - regras #3/#47). O Valid legado
495:             *-- so age quando Lastkey() = 13, ou seja, so quando o Enter
496:             *-- disparou o evento - por isso o equivalente migrado inteiro
497:             *-- mora no KeyPress(13), com NODEFAULT suprimindo o Valid nativo.
498:             BINDEVENT(THIS.obj_4c_GetCommand, "KeyPress", THIS, "GetCommandKeyPress")
499: 
500:             *-- Label de instrucao do atalho F11. O dump declara
501:             *-- AutoSize = .T., mas AutoSize eh NO-OP em Label criado por
502:             *-- AddObject (medido: a Width fica nos 100 do default, e com


### BO (C:\4c\projeto\app\classes\SigCOMMBO.prg):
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

