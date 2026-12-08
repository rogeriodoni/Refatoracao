# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (2)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna '1' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: USUARIOS, ICLIS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ALIGNMENT' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: USUARIOS, ICLIS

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

### LINHAS SQL/CONTROLSOURCE DO CODIGO ORIGINAL (referencia):
  SelectOnEntry = .F.
	lcQuery = [Select Senhas ] + ;
			    [From SigCdUsu ] + ;
	lcQuery = [Select Senhas ] + ;
			    [From SigCdCli ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'LocalCli') < 1)

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigSnSen.prg) - TRECHOS RELEVANTES PARA PASS SQL (1956 linhas total):

*-- Linhas 61 a 79:
61: * ramo flat, grd_4c_* + botao + CarregarLista) nao se aplica a este form.
62: * Medido nos 9 objetos do dump (tasks\task832\SigSnSen_form_codigo_fonte.txt):
63: *   - superficie de LISTA: ZERO (nenhum BaseClass grid/pageframe/listbox,
64: *     ZERO AddCursor/pColuna/RecordSource/ControlSource-de-lista/Grade/grd);
65: *   - superficie de BOTAO: ZERO (nenhum BaseClass commandbutton/commandgroup,
66: *     ZERO "PROCEDURE ...Click" em comportamento.json - os unicos metodos sao
67: *     Init/Procedure(Unload/DoForm/Relation)/getUsuario.GotFocus/
68: *     getUsuario.Valid/getSenha.Valid/getSenha.When).
69: *
70: * Mesmo perfil do precedente SIGOPSEN -> Formsigopsen (task799, 2026-11-17),
71: * que fechou esta lacuna da Fase 4 no OrquestradorMigracao.ps1 (ramo CAPTURA:
72: * sem lista estrita E sem botao = sem trabalho para esta fase): outro dialogo
73: * MODAL de senha, container+image+labels+2 textbox, zero grid/botao. O
74: * SigSnSen fecha a si mesmo pelo Valid dos campos (padrao ja implementado na
75: * Fase 3 - este .prg nao chama ThisForm.Release/Hide num botao porque o
76: * legado tambem nao tem botao algum para isso).
77: *
78: * Nao ha, portanto, nada a acrescentar aqui: criar ConfigurarPaginaLista(),
79: * AlternarPagina() ou grd_4c_* inventaria uma superficie de lista que o

*-- Linhas 127 a 146:
127: * FormBuscaAuxiliar sem parametros + DefinirCursor/Mostrar), nunca pelo
128: * PADRAO B (CREATEOBJECT com 9 argumentos): o universo desta busca nao eh
129: * "SigCdUsu inteira", eh "SigCdUsu honrando Not cAtivos = 'N'", que eh
130: * exatamente o SELECT que SigSnSenBO.Buscar() monta. O Padrao B montaria um
131: * SELECT proprio e perderia o filtro.
132: *
133: *------------------------------------------------------------------------------
134: * FASE 6/8 - cnt_4c_BotoesAcao (Salvar / Cancelar): AUSENTE NO LEGADO
135: *
136: * A entrega padrao desta fase inclui um container com Salvar e Cancelar. Este
137: * form nao tem onde pendura-lo: o dump nao tem UM objeto com
138: * "BaseClass: commandbutton" ou "commandgroup", e comportamento.json nao tem
139: * UM metodo "Click" - os 8 metodos do legado sao Init, Load, Release, Unload,
140: * getUsuario.GotFocus, getUsuario.Valid, getSenha.Valid e getSenha.When.
141: *
142: * A tela eh um PORTAO: confirmar eh digitar a senha certa (getSenha.Valid ->
143: * AcessoOk = .t. + Release), cancelar eh digitar a senha errada e responder
144: * "Nao" em "Deseja Digitar Novamente?" (ou estourar as 3 tentativas). Criar
145: * dois botoes aqui inventaria superficie contra o PILAR 1 e duplicaria um
146: * fluxo que ja existe - os dois desfechos moram em SenhaLostFocusExec().

*-- Linhas 313 a 331:
313:     *--------------------------------------------------------------------------
314:     * this_cUltimoUsuarioValidado - ultimo codigo JA resolvido. O Valid legado
315:     * roda ao sair do campo; o LostFocus roda em TODA perda de foco, inclusive
316:     * na volta do proprio picker, e sem este guard o SELECT seria repetido (e o
317:     * picker poderia reabrir) a cada ida e volta de foco.
318:     *
319:     * A sentinela nao eh string vazia: vazio eh um valor LEGITIMO do campo
320:     * ("Else -> getSenha.Value = ''" do legado) e tem de ser processado na
321:     * primeira passada.
322:     *--------------------------------------------------------------------------
323:     this_cUltimoUsuarioValidado = "@@SEM VALIDACAO@@"
324: 
325:     *-- this_oBusinessObject e this_cMensagemErro vem declaradas de FormBase.
326: 
327:     *--------------------------------------------------------------------------
328:     * INIT - Recebe os mesmos 4 parametros OPCIONAIS do Lparameters legado.
329:     *
330:     * Todos opcionais, como no legado, que resolve cada um com
331:     * Iif(Type("pXxx")="C", pXxx, ""). Parametro omitido chega ao VFP como

*-- Linhas 589 a 607:
589:     * Form Designer; o equivalente eh o METODO ZOrder(), que o legado nao
590:     * chama - regra #33).
591:     *
592:     * Nenhum destes controles leva ControlSource: o legado tambem nao os
593:     * vincula. Esta tela nao edita registro - ela confere uma senha e devolve
594:     * .Acesso/.Usuario ao chamador (Unload legado). Apontar os campos para um
595:     * cursor inexistente seria DEFEITO, nao cosmetica.
596:     *--------------------------------------------------------------------------
597:     PROTECTED PROCEDURE ConfigurarCamposUsuario()
598: 
599:         *-- Image1 do legado: icone de login.
600:         *--
601:         *-- .Picture vem ANTES de .Width/.Height. Image com Stretch = 0 (o
602:         *-- default, e o dump NAO declara Stretch) descarta a geometria
603:         *-- declarada e assume o tamanho NATURAL do arquivo no instante em que
604:         *-- o Picture eh atribuido - por isso o Picture primeiro, que eh
605:         *-- tambem a ordem do dump. Medido no arquivo: geral_login_60.jpg eh
606:         *-- um PNG de 32x32 (apesar da extensao .jpg), contra os 60x48 que o
607:         *-- SCX declara; logo o legado exibe o icone de 32x32 ancorado no

*-- Linhas 696 a 730:
696:             .BackStyle     = 0
697:             .Format        = "K!"
698:             .MaxLength     = 10
699:             .SelectOnEntry = .F.
700:             .Top           = 106
701:             .Left          = 194
702:             .Width         = 119
703:             .Height        = 30
704:             .ForeColor     = RGB(90, 90, 90)
705:             .TabIndex      = 1
706:             .Visible       = .T.
707:         ENDWITH
708:     ENDPROC
709: 
710:     *--------------------------------------------------------------------------
711:     * ConfigurarCamposSenha - SEGUNDA METADE dos campos da tela: a linha
712:     * "Senha :" (lblSenha + getSenha do legado). Com ela a superficie do form
713:     * esta completa - o dump nao tem mais objeto nenhum.
714:     *
715:     * Como na primeira metade, nenhum dos dois leva ControlSource: o legado
716:     * tambem nao os vincula, porque esta tela nao edita registro - ela confere
717:     * uma senha e devolve .Acesso/.Usuario ao chamador.
718:     *--------------------------------------------------------------------------
719:     PROTECTED PROCEDURE ConfigurarCamposSenha()
720: 
721:         *-- lblSenha do legado: rotulo "Senha :".
722:         *--
723:         *-- Mesmo tratamento do lbl_4c_LblNome: classe label pura declarando
724:         *-- AutoSize = .T. no dump, escrita aqui como AutoSize = .F. com Width
725:         *-- E Height explicitos, porque AutoSize eh no-op em Label criado por
726:         *-- AddObject e, com WordWrap, chega a descartar a Height (regra #23).
727:         *-- O Width = 43 do dump JA eh o auto-size que o Form Designer
728:         *-- calculou. Height = 15 eh a altura de uma linha de Tahoma 8 bold, a
729:         *-- mesma do rotulo irmao.
730:         *--

*-- Linhas 775 a 793:
775:         *-- SigCdCli.senhas sao as duas char(10) - e eh tambem o literal do
776:         *-- dump.
777:         *--
778:         *-- SelectOnEntry NAO eh declarado porque o dump tambem nao declara
779:         *-- para este campo (so para getUsuario, onde vale .F.) - fica no
780:         *-- default da classe base, como no legado.
781:         *--
782:         *-- Alignment tambem nao eh declarado: TextBox criado por AddObject
783:         *-- nasce com Alignment = 3, o mesmo que o legado herda da base.
784:         *--
785:         *-- Enabled reproduz o When do legado
786:         *-- ("Return Not Empty(ThisForm.getUsuario.Value)"), calculado por
787:         *-- SenhaEditavel(). When NAO pode ser ligado por BINDEVENT: o bind
788:         *-- DESCARTA o retorno do delegate, entao um When ligado assim nao
789:         *-- bloquearia a entrada no campo (regra #3). Reproduzir When por
790:         *-- Enabled eh o que o projeto ja faz (Formsigopsen, FormCLC).
791:         *-- Divergencia visual conhecida e aceita: o legado deixava o campo com
792:         *-- aparencia normal e apenas inalcancavel pelo foco, enquanto Enabled
793:         *-- o exibe acinzentado. Nao se declaram DisabledBackColor/

*-- Linhas 1432 a 1452:
1432:     *
1433:     * PADRAO A (consulta no CHAMADOR + FormBuscaAuxiliar SEM parametros +
1434:     * DefinirCursor/Mostrar), nunca o PADRAO B (CREATEOBJECT com os 9
1435:     * argumentos): o Padrao B monta um "SELECT * FROM <tabela>" proprio, e o
1436:     * universo desta busca nao eh "SigCdUsu inteira" - eh SigCdUsu honrando
1437:     * [Not cAtivos = 'N'], que eh exatamente o SELECT que
1438:     * SigSnSenBO.Buscar() monta, com os aliases Cods/Descs. No Padrao B o
1439:     * filtro de ativos se perderia e a lista ofereceria usuario inativo.
1440:     *
1441:     * Buscar(prefixo) filtra por LIKE '<prefixo>%' em codigo OU nome. Universo
1442:     * vazio COM prefixo nao eh erro: recarrega a lista COMPLETA, para o usuario
1443:     * poder escolher em vez de ficar sem nada (regra #50). Lista completa
1444:     * tambem vazia devolve .F. sem abrir picker VAZIO (regra #36), e quem
1445:     * chamou decide.
1446:     *
1447:     * As legendas das colunas sao as do legado ("Codigo" e "Nome").
1448:     * DefinirCursor cria as duas colunas usando o NOME do campo como titulo
1449:     * (sairiam "Cods"/"Descs"), por isso os titulos sao reescritos em seguida
1450:     * em this_aColunas[n, 3].
1451:     *
1452:     * O valor eh gravado no campo SOMENTE quando houve selecao, e o codigo

*-- Linhas 1553 a 1608:
1553:     * SenhaLostFocusExec - Corpo do Valid do campo senha legado:
1554:     *
1555:     *   lcCli = Padr(ThisForm.getUsuario.Value, 10)
1556:     *   Select Senhas From SigCdUsu Where Usuarios = '<lcCli>'   (Tipo USUARIO)
1557:     *   Select Senhas From SigCdCli Where IClis    = '<lcCli>'   (default)
1558:     *   If (SqlExecute(lcQuery,'LocalCli') < 1)
1559:     *       MessageBox('Favor Reinicializar o Processo!!!', 16,
1560:     *                  'Falha na Conexao (SigSnSen - LocalCli)')
1561:     *       Return 0
1562:     *   Go Top In LocalCli
1563:     *   lcSen = fCriptografar(LocalCli.Senhas)
1564:     *   If (Alltrim(This.Value) = Alltrim(lcSen))
1565:     *       ThisForm.AcessoOk = .t. / ThisForm.Release()
1566:     *   Else
1567:     *       ThisForm.AcessoOk = .f.
1568:     *       If Not Empty(This.Value)
1569:     *           If (ThisForm.Tentativas > 3)
1570:     *               MessageBox('A Senha Digitada Nao e Valida!!!', 64,
1571:     *                          'Senha Conflitante')
1572:     *               ThisForm.Release()
1573:     *           EndIf
1574:     *           If (Messagebox('Deseja Digitar Novamente?', 4+256,
1575:     *                          'Senha Conflitante') = 7)
1576:     *               ThisForm.Release()
1577:     *           Else
1578:     *               ThisForm.Tentativas = ThisForm.Tentativas + 1
1579:     *
1580:     * O SELECT eh refeito a CADA passada, como no legado - por isso
1581:     * CarregarPorCodigo eh chamado aqui em vez de confiar na senha que o BO
1582:     * eventualmente tenha em memoria.
1583:     *
1584:     * FALHA DE CONSULTA x REGISTRO INEXISTENTE: a porta
1585:     * "SqlExecute(...) < 1 -> Favor Reinicializar" do legado eh so falha de
1586:     * CONSULTA. Registro inexistente NAO eh falha: no legado o cursor volta
1587:     * vazio, LocalCli.Senhas eh string vazia e o fluxo segue para a
1588:     * comparacao, que nao casa e cai no "Deseja Digitar Novamente?".
1589:     * Os dois casos sao separados pela PRESENCA do cursor que o SQLEXEC do BO
1590:     * cria: consulta que falhou nao deixa cursor algum, consulta que rodou e
1591:     * nao achou deixa o cursor VAZIO. O alias eh fechado ANTES da chamada para
1592:     * que a presenca depois seja sinal confiavel, e nao sobra de uma passada
1593:     * anterior (so USE IN, sem TABLEREVERT - cursor de SQLEXEC nasce com
1594:     * Buffering = 1 e TABLEREVERT ali dispara erro 1586, regra #52).
1595:     *
1596:     * DOIS desvios deliberados:
1597:     *
1598:     * (1) O legado nao interrompe depois do "Tentativas > 3": ele exibe
1599:     *     "A Senha Digitada Nao e Valida!!!", chama Release (que em VFP apenas
1600:     *     MARCA o form para liberacao e nao para a execucao) e CAI no
1601:     *     "Deseja Digitar Novamente?" logo abaixo - um segundo dialogo que nao
1602:     *     muda desfecho algum, porque a tela fecha de qualquer modo. Aqui o
1603:     *     ramo de tentativas estouradas exibe a mensagem e encerra, sem o
1604:     *     dialogo extra. O desfecho eh identico ao do legado; o que se descarta
1605:     *     eh ruido inalcancavel (mesma familia do fall-through de IF que o
1606:     *     projeto ja catalogou como defeito).
1607:     *
1608:     * (2) ThisForm.Release vira FecharDialogo(), que publica a resposta e

*-- Linhas 1647 a 1673:
1647:         loc_lProsseguir = .T.
1648: 
1649:         TRY
1650:             *-- Legado: o Select Senhas roda a CADA Valid
1651:             IF USED("cursor_4c_SenUsu")
1652:                 USE IN cursor_4c_SenUsu
1653:             ENDIF
1654: 
1655:             loc_lCarregou = loc_oBO.CarregarPorCodigo(loc_cUsuario)
1656: 
1657:             IF !loc_lCarregou AND !USED("cursor_4c_SenUsu")
1658:                 *-- Legado: SqlExecute(...) < 1 -> MessageBox + Return 0
1659:                 MsgErro(IIF(EMPTY(ALLTRIM(NVL(loc_oBO.this_cMensagemErro, ""))), ;
1660:                     "Favor Reinicializar o Processo!!!", ALLTRIM(loc_oBO.this_cMensagemErro)), ;
1661:                     "Falha na Conex" + CHR(227) + "o (SigSnSen - LocalCli)")
1662:                 loc_lProsseguir = .F.
1663:             ENDIF
1664: 
1665:             IF loc_lProsseguir
1666:                 IF loc_oBO.ValidarSenha(loc_cSenha)
1667:                     *-- Legado: ThisForm.AcessoOk = .t. / ThisForm.Release()
1668:                     THIS.FecharDialogo()
1669:                 ELSE
1670:                     *-- Legado: ThisForm.AcessoOk = .f.
1671:                     THIS.this_lAcessoOk = .F.
1672: 
1673:                     *-- Legado: If Not Empty(This.Value)


### BO (C:\4c\projeto\app\classes\SigSnSenBO.prg):
*==============================================================================
* SIGSNSENBO.PRG
* Business Object - Confirmacao de Senha (SigSnSen)
* Legado: SIGSNSEN.SCX (form generico de reautenticacao - NAO eh CRUD)
*
* Este BO valida a senha digitada contra SigCdUsu (quando this_cTipo =
* "USUARIO") ou contra SigCdCli (default, quando this_cTipo esta vazio ou
* = "SigCdCli"), reproduzindo o comportamento de SIGSNSEN.getSenha.Valid
* do legado (tasks\task832\comportamento.json).
*
*------------------------------------------------------------------------------
* DECISAO DE PROJETO - BO SOMENTE-LEITURA
*
* O legado SIGSNSEN nao grava em tabela nenhuma: o dump
* tasks\task832\SigSnSen_form_codigo_fonte.txt nao tem um unico
* Insert Into / Update / Delete From / TableUpdate() / AddCursor(), e todo
* acesso remoto eh Select (getUsuario.Valid -> fwBuscaExt / fAcessoContas;
* getSenha.Valid -> Select Senhas From SigCdUsu|SigCdCli). A tela so CONFERE
* credenciais e devolve o resultado ao chamador (Unload monta um objeto com
* Usuario/Acesso).
*
* Por isso Inserir(), Atualizar() e ExecutarExclusao() ficam HERDADOS de
* BusinessBase: o comportamento padrao da base (recusar a operacao e reportar
* pelo ExibirFalha do Salvar/Excluir) ja eh o correto aqui. Sobrescrever esses
* tres metodos obrigaria a inventar INSERT/UPDATE/DELETE que o legado nao tem -
* o que a regra #22 do CLAUDE.md proibe (a lista de colunas vem do schema,
* nunca de adivinhacao).
*
* RegistrarAuditoria() tambem fica herdado: o legado nao registra auditoria da
* conferencia de senha, e a base so grava em LogAuditoria quando chamada por
* Inserir/Atualizar/ExecutarExclusao - que aqui nao existem.
*
*------------------------------------------------------------------------------
* fCriptografar() - AUSENCIA INTENCIONAL
*
* getSenha.Valid do legado compara a senha digitada com
* fCriptografar(LocalCli.Senhas). fCriptografar eh funcao GLOBAL do legado
* Fortyus (sig.prg / SIGFUNCS.PRG) que NAO veio no acervo, e o algoritmo nao
* esta legivel em nenhum fonte disponivel.
*
* A chamada eh transcrita LITERALMENTE e NAO se cria wrapper em utils\: pela
* regra #27 do CLAUDE.md o retorno eh VALOR DE CALCULO (um hash) e qualquer
* stub escolhe entre dois desastres silenciosos - devolver a senha crua
* autentica quem nao devia, devolver "" recusa todo mundo, e nos dois casos
* nao ha erro na tela. Faltando a funcao, a chamada estoura em RUNTIME com
* "File 'fcriptografar.prg' does not exist"; o TRY/CATCH de ValidarSenha
* transforma isso em this_cMensagemErro visivel ao usuario (ExibirFalha), em
* vez de autenticar errado em silencio.
*==============================================================================

DEFINE CLASS SigSnSenBO AS BusinessBase

    *-- Parametros recebidos do form (equivalentes a pForm/pProg/pAces/pTipo
    *-- do Lparameters de SIGSNSEN.Init no legado)
    this_cFormChamar = ""           && pForm  - form a abrir apos autenticar
    this_cPrograma   = ""           && pProg  - programa p/ fChecaAcesso()
    this_cAcesso     = ""           && pAces  - parametro p/ fChecaAcesso()
    this_cTipo       = ""           && pTipo  - "USUARIO" ou "" (default SigCdCli)

    *-- Dados digitados pelo usuario (getUsuario/getSenha do legado)
    this_cUsuario      = ""         && codigo digitado (Usuarios ou IClis)
    this_cNomeUsuario  = ""         && descricao resolvida pelo lookup (NComps/RClis)
    this_cSenha        = ""         && senha digitada (nunca persistida)

    *-- Senha gravada na tabela de conferencia, como vem do banco (ainda
    *-- cifrada) - equivale a LocalCli.Senhas do getSenha.Valid legado.
    this_cSenhaGravada = ""

    *-- Resultado da validacao (equivalente a ThisForm.AcessoOk/ThisForm.Usuario)
    this_lAcessoOk     = .F.

    *-- Contador de tentativas de senha (ThisForm.Tentativas do legado).
    *-- Mora no BO porque a regra "> 3 tentativas" eh decidida aqui; o form
    *-- apenas exibe os dialogos de getSenha.Valid.
    this_nTentativas   = 0

    *--------------------------------------------------------------------------
    * INIT - Construtor
    * Default do legado: this_cTipo vazio -> checagem contra SigCdCli (IClis).
    * Quando this_cTipo = "USUARIO", a checagem passa a ser contra SigCdUsu
    * (Usuarios) - a troca em runtime eh feita por DefinirTipo().
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT("SigCdCli")

        THIS.this_cTabela      = "SigCdCli"
        THIS.this_cCampoChave  = "IClis"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * DefinirTipo - Reproduz ".Tipo = Iif(Type('pTipo')='C', pTipo, '')" do
    * Init legado e mantem this_cTabela/this_cCampoChave coerentes com ele.
    * Par: par_cTipo - "USUARIO" (checa SigCdUsu) ou "" / "SigCdCli" (default)
    *--------------------------------------------------------------------------
    PROCEDURE DefinirTipo(par_cTipo)
        THIS.this_cTipo = UPPER(ALLTRIM(IIF(VARTYPE(par_cTipo) = "C", par_cTipo, "")))

        THIS.this_cTabela     = THIS.ObterTabelaChecagem()
        THIS.this_cCampoChave = THIS.ObterCampoChave()

        *-- DataAccess acompanha a tabela corrente. Todo acesso a dados deste
        *-- BO eh por SQLEXEC explicito (a troca de tabela e o filtro
        *-- Not cAtivos = N do legado nao cabem no Buscar generico da base),
        *-- mas manter o objeto alinhado evita que uma chamada herdada venha a
        *-- consultar a tabela errada.
        THIS.this_oDataAccess = CREATEOBJECT("DataAccess", THIS.this_cTabela)

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterTabelaChecagem - Tabela de conferencia conforme ThisForm.Tipo
    *--------------------------------------------------------------------------
    PROCEDURE ObterTabelaChecagem()
        RETURN IIF(UPPER(ALLTRIM(THIS.this_cTipo)) == "USUARIO", "SigCdUsu", "SigCdCli")
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterCampoChave - Coluna chave da tabela de conferencia
    * SigCdUsu.usuarios char(10) / SigCdCli.iclis char(10) (docs\schema.sql)
    *--------------------------------------------------------------------------
    PROCEDURE ObterCampoChave()
        RETURN IIF(UPPER(ALLTRIM(THIS.this_cTipo)) == "USUARIO", "Usuarios", "IClis")
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterCampoNome - Coluna de descricao da tabela de conferencia
    * SigCdUsu.ncomps char(30) / SigCdCli.rclis char(50) (docs\schema.sql)
    *--------------------------------------------------------------------------
    PROCEDURE ObterCampoNome()
        RETURN IIF(UPPER(ALLTRIM(THIS.this_cTipo)) == "USUARIO", "NComps", "RClis")
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Chave do registro conferido (ThisForm.Usuario)
    * PROTECTED na BusinessBase: nunca chamar de fora do BO (regra #51).
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cUsuario)
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Carrega as propriedades a partir de um cursor ja
    * posicionado. O mesmo cursor pode vir de SigCdUsu (usuarios/ncomps/senhas)
    * ou de SigCdCli (iclis/rclis/senhas), por isso cada coluna eh testada
    * antes de ser lida; cursor da propria Buscar/CarregarPorCodigo chega com
    * os aliases Cods/Descs/Senhas.
    *
    * TYPE(alias + ".coluna") eh a forma correta de testar existencia de campo
    * em CURSOR - PEMSTATUS exige OBJETO no 1o argumento e estouraria erro 11.
    *
    * Par: par_cAliasCursor - alias do cursor de origem
    * Ret: .T. se carregou, .F. se o cursor nao existe / esta em EOF
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso, loc_cAlias, loc_nAreaAnterior
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        loc_cAlias = ALLTRIM(IIF(VARTYPE(par_cAliasCursor) = "C", par_cAliasCursor, ""))
        loc_nAreaAnterior = SELECT(0)

        TRY
            IF !EMPTY(loc_cAlias) AND USED(loc_cAlias)
                SELECT (loc_cAlias)

                IF !EOF(loc_cAlias)
                    *-- Codigo: Cods (consulta deste BO), usuarios (SigCdUsu)
                    *-- ou iclis (SigCdCli)
                    DO CASE
                        CASE TYPE(loc_cAlias + ".Cods") != "U"
                            THIS.this_cUsuario = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".Cods"), ""))
                        CASE TYPE(loc_cAlias + ".usuarios") != "U"
                            THIS.this_cUsuario = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".usuarios"), ""))
                        CASE TYPE(loc_cAlias + ".iclis") != "U"
                            THIS.this_cUsuario = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".iclis"), ""))
                    ENDCASE

                    *-- Descricao: Descs (consulta deste BO), ncomps (SigCdUsu)
                    *-- ou rclis (SigCdCli)
                    DO CASE
                        CASE TYPE(loc_cAlias + ".Descs") != "U"
                            THIS.this_cNomeUsuario = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".Descs"), ""))
                        CASE TYPE(loc_cAlias + ".ncomps") != "U"
                            THIS.this_cNomeUsuario = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".ncomps"), ""))
                        CASE TYPE(loc_cAlias + ".rclis") != "U"
                            THIS.this_cNomeUsuario = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".rclis"), ""))
                    ENDCASE

                    *-- Quando o cursor traz a senha gravada (ainda cifrada),
                    *-- ValidarSenha a usa sem uma segunda consulta.
                    IF TYPE(loc_cAlias + ".senhas") != "U"
                        THIS.this_cSenhaGravada = TratarNulo(EVALUATE(loc_cAlias + ".senhas"), "")
                    ENDIF

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.ExibirFalha("Confirma" + CHR(231) + CHR(227) + "o de Senha")
        ENDTRY

        IF loc_nAreaAnterior > 0
            SELECT (loc_nAreaAnterior)
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDados - Campos obrigatorios para conferir a senha.
    * PUBLIC na BusinessBase (regra #51) - o form pode chamar direto.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDados()
        LOCAL loc_lValido
        loc_lValido = .T.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        DO CASE
            CASE EMPTY(ALLTRIM(THIS.this_cUsuario))
                THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido..."
                loc_lValido = .F.

            CASE LEN(ALLTRIM(THIS.this_cUsuario)) > 10
                *-- getUsuario.MaxLength = 10 no SCX; usuarios/iclis sao char(10)
                THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio excede 10 caracteres."
                loc_lValido = .F.

            CASE LEN(ALLTRIM(THIS.this_cSenha)) > 10
                *-- getSenha.MaxLength = 10 no SCX; senhas eh char(10)
                THIS.this_cMensagemErro = "Senha excede 10 caracteres."
                loc_lValido = .F.
        ENDCASE

        RETURN loc_lValido
    ENDPROC

    *--------------------------------------------------------------------------
    * Buscar - Lista codigo + descricao da tabela de conferencia, para
    * alimentar o picker de getUsuario.
    *
    * Reproduz o universo do fwBuscaExt do legado: quando Tipo = "USUARIO",
    * SigCdUsu com o filtro [Not cAtivos='N'] transcrito do dump; caso
    * contrario SigCdCli.
    *
    * Par: pcFiltro     - prefixo digitado (LIKE 'valor%' em codigo OU nome);
    *                     vazio traz a lista completa
    *      pcOrdenacao  - ORDER BY alternativo (opcional)
    *      pcCampos     - mantido por compatibilidade com a assinatura da base;
    *                     a lista de colunas aqui eh fixa (codigo + descricao)
    * Ret: .T. se a consulta rodou
    *--------------------------------------------------------------------------
    PROCEDURE Buscar(pcFiltro, pcOrdenacao, pcCampos)
        LOCAL loc_lSucesso, loc_cSQL, loc_cFiltro, loc_nResultado
        LOCAL loc_cTabela, loc_cChave, loc_cNome, loc_cWhere, loc_cOrdem
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        loc_cFiltro = ALLTRIM(IIF(VARTYPE(pcFiltro) = "C", pcFiltro, ""))
        loc_cTabela = THIS.ObterTabelaChecagem()
        loc_cChave  = THIS.ObterCampoChave()
        loc_cNome   = THIS.ObterCampoNome()

        *-- Filtro do legado: fwBuscaExt recebe [Not cAtivos='N'] para SigCdUsu.
        *-- SigCdCli nao tem a coluna cativos (docs\schema.sql).
        loc_cWhere = IIF(loc_cTabela == "SigCdUsu", " WHERE NOT a.cativos = 'N'", " WHERE 1 = 1")

        IF !EMPTY(loc_cFiltro)
            loc_cWhere = loc_cWhere + ;
                " AND (RTRIM(a." + loc_cChave + ") LIKE " + EscaparSQL(loc_cFiltro + "%") + ;
                " OR RTRIM(a." + loc_cNome + ") LIKE " + EscaparSQL(loc_cFiltro + "%") + ")"
        ENDIF

        loc_cOrdem = IIF(VARTYPE(pcOrdenacao) = "C" AND !EMPTY(pcOrdenacao), ;
            ALLTRIM(pcOrdenacao), "a." + loc_cChave)

        loc_cSQL = "SELECT a." + loc_cChave + " AS Cods," + ;
                   " a." + loc_cNome + " AS Descs" + ;
                   " FROM " + loc_cTabela + " a" + ;
                   loc_cWhere + ;
                   " ORDER BY " + loc_cOrdem

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Imposs" + CHR(237) + "vel Efetuar Conex" + ;
                    CHR(227) + "o Com o Servidor de Banco de Dados..."
            ELSE
                *-- cursor_4c_Dados eh compartilhado por outros BOs: fechar o
                *-- alias (nunca ZAP + APPEND, que preserva constraints de
                *-- outro schema) e deixar o SQLEXEC recriar a estrutura.
                *-- TABLEREVERT so com Buffering > 1, senao dispara erro 1586.
                IF USED("cursor_4c_Dados")
                    IF CURSORGETPROP("Buffering", "cursor_4c_Dados") > 1
                        TABLEREVERT(.T., "cursor_4c_Dados")
                    ENDIF
                    USE IN cursor_4c_Dados
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")

                IF loc_nResultado < 0
                    THIS.this_cMensagemErro = "Erro ao consultar " + loc_cTabela + ;
                        CHR(13) + CapturarErroSQL()
                ELSE
                    IF USED("cursor_4c_Dados")
                        SELECT cursor_4c_Dados
                        GO TOP
                    ENDIF
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.ExibirFalha("Confirma" + CHR(231) + CHR(227) + "o de Senha")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarPorCodigo - Le codigo, descricao e senha gravada do registro
    * informado, na tabela de conferencia corrente. Eh o
    * "Select Senhas From <tabela> Where <chave> = '<lcCli>'" do getSenha.Valid
    * legado, acrescido da descricao usada pelo lookup de getUsuario.
    *
    * Par: par_cCodigo - codigo digitado em getUsuario
    * Ret: .T. se o registro existe (e esta ativo, quando Tipo = "USUARIO")
    *--------------------------------------------------------------------------
    PROCEDURE CarregarPorCodigo(par_cCodigo)
        LOCAL loc_lSucesso, loc_cSQL, loc_cCodigoPad, loc_nResultado
        LOCAL loc_cTabela, loc_cChave, loc_cNome
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        *-- Legado: lcCli = Padr(ThisForm.getUsuario.Value, 10).
        *-- usuarios e iclis sao char(10) - o padding faz parte da chave.
        loc_cCodigoPad = PADR(ALLTRIM(IIF(VARTYPE(par_cCodigo) = "C", par_cCodigo, "")), 10)

        loc_cTabela = THIS.ObterTabelaChecagem()
        loc_cChave  = THIS.ObterCampoChave()
        loc_cNome   = THIS.ObterCampoNome()

        loc_cSQL = "SELECT a." + loc_cChave + " AS Cods," + ;
                   " a." + loc_cNome + " AS Descs," + ;
                   " a.senhas AS Senhas" + ;
                   " FROM " + loc_cTabela + " a" + ;
                   " WHERE a." + loc_cChave + " = " + EscaparSQL(loc_cCodigoPad) + ;
                   IIF(loc_cTabela == "SigCdUsu", " AND NOT a.cativos = 'N'", "")

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Imposs" + CHR(237) + "vel Efetuar Conex" + ;
                    CHR(227) + "o Com o Servidor de Banco de Dados..."
            ELSE
                IF USED("cursor_4c_SenUsu")
                    USE IN cursor_4c_SenUsu
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SenUsu")

                IF loc_nResultado < 1
                    *-- Legado (getSenha.Valid): "Favor Reinicializar o Processo!!!"
                    THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!!" + ;
                        CHR(13) + CapturarErroSQL()
                ELSE
                    SELECT cursor_4c_SenUsu
                    GO TOP

                    IF EOF("cursor_4c_SenUsu")
                        THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido..."
                    ELSE
                        THIS.this_cUsuario      = ALLTRIM(TratarNulo(cursor_4c_SenUsu.Cods, ""))
                        THIS.this_cNomeUsuario  = ALLTRIM(TratarNulo(cursor_4c_SenUsu.Descs, ""))
                        THIS.this_cSenhaGravada = TratarNulo(cursor_4c_SenUsu.Senhas, "")
                        loc_lSucesso = .T.
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.ExibirFalha("Confirma" + CHR(231) + CHR(227) + "o de Senha")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarUsuario - Parte de DADOS do getUsuario.Valid do legado.
    *
    * Tipo = "USUARIO" : confere a existencia em SigCdUsu honrando o filtro
    *                    [Not cAtivos='N'] do fwBuscaExt.
    * Tipo = ""        : confere o ACESSO do usuario logado a conta digitada,
    *                    com fAcessoContas( Usuar, [], 'C', <valor> ).
    *                    Os dois ultimos argumentos do legado (o proprio
    *                    TextBox e .F.) sao OMITIDOS de proposito: com objeto
    *                    em pSt1/pSt2 a funcao entra no ramo de lookup com UI
    *                    e auto-preenche o campo com o PRIMEIRO registro que
    *                    CONTENHA o valor digitado, mesmo sem escolha do
    *                    usuario. Sem objeto, ela cai no ramo "Busca sem UI
    *                    (apenas verifica acesso)", que faz match EXATO -
    *                    exatamente a semantica de "Acesso Negado..." do
    *                    legado. O picker fica a cargo do form.
    *
    * Reproduz tambem o "If (Padr(This.Tag,10) <> Padr(This.Value,10)) ->
    * Tentativas = 0": trocar de usuario zera o contador de tentativas (no
    * legado This.Tag guarda, no GotFocus, o valor que estava no campo).
    *
    * Par: par_cUsuario - codigo digitado
    * Ret: .T. se o usuario/conta eh valido e acessivel
    *--------------------------------------------------------------------------
    PROCEDURE ValidarUsuario(par_cUsuario)
        LOCAL loc_lSucesso, loc_cDigitado, loc_lTrocouUsuario, loc_cUsuarioLogado
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        loc_cDigitado = ALLTRIM(IIF(VARTYPE(par_cUsuario) = "C", par_cUsuario, ""))

        loc_lTrocouUsuario = (PADR(THIS.this_cUsuario, 10) != PADR(loc_cDigitado, 10))

        TRY
            IF EMPTY(loc_cDigitado)
                *-- Legado: "Else ThisForm.getSenha.Value = ''" - campo vazio
                *-- nao eh erro, apenas limpa a senha e nao valida nada.
                THIS.this_cUsuario      = ""
                THIS.this_cNomeUsuario  = ""
                THIS.this_cSenha        = ""
                THIS.this_cSenhaGravada = ""
                THIS.this_lAcessoOk     = .F.
            ELSE
                IF UPPER(ALLTRIM(THIS.this_cTipo)) == "USUARIO"
                    loc_lSucesso = THIS.CarregarPorCodigo(loc_cDigitado)
                ELSE
                    loc_cUsuarioLogado = IIF(TYPE("gc_4c_UsuarioLogado") = "C", ;
                        gc_4c_UsuarioLogado, "")

                    IF fAcessoContas(loc_cUsuarioLogado, "", "C", loc_cDigitado)
                        loc_lSucesso = THIS.CarregarPorCodigo(loc_cDigitado)
                    ELSE
                        *-- Legado: MessageBox('Acesso Negado...', 48, '')
                        THIS.this_cMensagemErro = "Acesso Negado..."
                    ENDIF
                ENDIF

                IF loc_lSucesso
                    IF loc_lTrocouUsuario
                        THIS.this_nTentativas = 0
                    ENDIF
                    THIS.this_cSenha    = ""
                    THIS.this_lAcessoOk = .F.
                ELSE
                    THIS.this_cUsuario      = ""
                    THIS.this_cNomeUsuario  = ""
                    THIS.this_cSenha        = ""
                    THIS.this_cSenhaGravada = ""
                    THIS.this_lAcessoOk     = .F.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.ExibirFalha("Confirma" + CHR(231) + CHR(227) + "o de Senha")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * VerificarAcessoPrograma - Ultima parte do getUsuario.Valid do legado:
    *
    *   If Not Empty(This.Value) And Not Empty(ThisForm.Programa)
    *       llAce = fChecaAcesso(ThisForm.Programa, ThisForm.Acesso, .f., This.Value)
    *
    * A fChecaAcesso que responde em runtime eh a de Framework\sigacess.PRG,
    * assinatura (pPrg, pPar, pMsg, pUsu, pTot) - a chamada de 4 argumentos eh
    * FIEL ao legado e o 5o argumento tem fallback na propria funcao.
    *
    * Programa vazio = sem checagem (o legado nem entra no IF).
    *
    * Par: par_cUsuario - codigo digitado (opcional; default this_cUsuario)
    * Ret: .T. se o usuario pode efetuar a liberacao
    *--------------------------------------------------------------------------
    PROCEDURE VerificarAcessoPrograma(par_cUsuario)
        LOCAL loc_lSucesso, loc_cUsuario
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        loc_cUsuario = ALLTRIM(IIF(VARTYPE(par_cUsuario) = "C" AND !EMPTY(par_cUsuario), ;
            par_cUsuario, THIS.this_cUsuario))

        TRY
            IF EMPTY(loc_cUsuario) OR EMPTY(ALLTRIM(THIS.this_cPrograma))
                *-- Mesma porta do legado: sem usuario ou sem programa, nao ha
                *-- checagem de acesso a fazer.
                loc_lSucesso = .T.
            ELSE
                loc_lSucesso = fChecaAcesso(ALLTRIM(THIS.this_cPrograma), ;
                    ALLTRIM(THIS.this_cAcesso), .F., loc_cUsuario)

                IF !loc_lSucesso
                    *-- Texto do legado, incluindo Programa/Parametro que no
                    *-- SCX iam no titulo do MessageBox.
                    THIS.this_cMensagemErro = "O Usu" + CHR(225) + "rio " + loc_cUsuario + ;
                        " N" + CHR(227) + "o Possui Acesso Para Efetuar a Libera" + ;
                        CHR(231) + CHR(227) + "o!!!" + CHR(13) + ;
                        "Programa : " + ALLTRIM(THIS.this_cPrograma) + ;
                        " - Par" + CHR(226) + "metro : " + ALLTRIM(THIS.this_cAcesso)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.ExibirFalha("Confirma" + CHR(231) + CHR(227) + "o de Senha")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarSenha - getSenha.Valid do legado.
    *
    * Legado:
    *   lcCli = Padr(ThisForm.getUsuario.Value, 10)
    *   Select Senhas From SigCdUsu  Where Usuarios = '<lcCli>'   (Tipo USUARIO)
    *   Select Senhas From SigCdCli  Where IClis    = '<lcCli>'   (default)
    *   lcSen = fCriptografar(LocalCli.Senhas)
    *   If (Alltrim(This.Value) = Alltrim(lcSen)) -> AcessoOk = .t.
    *
    * A comparacao usa "==" e nao "=": o form roda com DataSession = 2, que
    * reseta os SET da sessao para o default do VFP (SET EXACT OFF). Com EXACT
    * OFF, "=" compara apenas ate o fim do operando da DIREITA, de modo que
    * QUALQUER senha digitada casaria com uma senha gravada vazia. "==" exige
    * igualdade e preserva a intencao do legado, que roda com SET EXACT ON.
    *
    * fCriptografar nao existe no acervo (ver cabecalho): a chamada eh
    * transcrita literalmente e, faltando a funcao, estoura no TRY/CATCH e
    * vira mensagem visivel - nunca autenticacao errada em silencio.
    *
    * Par: par_cSenha - senha digitada em getSenha
    * Ret: .T. se a senha confere (this_lAcessoOk tambem atualizado)
    *--------------------------------------------------------------------------
    PROCEDURE ValidarSenha(par_cSenha)
        LOCAL loc_lSucesso, loc_cSenhaDigitada, loc_cSenhaCripto
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        loc_cSenhaDigitada = ALLTRIM(IIF(VARTYPE(par_cSenha) = "C", par_cSenha, ""))
        THIS.this_cSenha   = loc_cSenhaDigitada

        TRY
            IF EMPTY(ALLTRIM(THIS.this_cUsuario))
                THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido..."
                THIS.this_lAcessoOk = .F.
            ELSE
                *-- Equivale ao Select Senhas do legado, que roda a cada Valid:
                *-- recarrega quando a senha gravada nao esta em memoria.
                IF EMPTY(THIS.this_cSenhaGravada)
                    IF !THIS.CarregarPorCodigo(THIS.this_cUsuario)
                        THIS.this_lAcessoOk = .F.
                    ENDIF
                ENDIF

                IF EMPTY(ALLTRIM(THIS.this_cMensagemErro))
                    loc_cSenhaCripto = fCriptografar(THIS.this_cSenhaGravada)

                    THIS.this_lAcessoOk = (loc_cSenhaDigitada == ;
                        ALLTRIM(IIF(VARTYPE(loc_cSenhaCripto) = "C", loc_cSenhaCripto, "")))

                    IF THIS.this_lAcessoOk
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "A Senha Digitada N" + CHR(227) + "o " + ;
                            CHR(233) + " V" + CHR(225) + "lida!!!"
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            *-- Cai aqui quando fCriptografar (funcao global do legado que nao
            *-- veio no acervo) nao pode ser resolvida: o usuario ve a falha em
            *-- vez de ser autenticado por um hash inventado.
            THIS.this_lAcessoOk     = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.ExibirFalha("Confirma" + CHR(231) + CHR(227) + "o de Senha")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * RegistrarTentativaInvalida - "ThisForm.Tentativas = ThisForm.Tentativas + 1"
    * do getSenha.Valid. Chamado pelo form quando o usuario opta por digitar
    * a senha novamente.
    * Ret: total de tentativas acumuladas
    *--------------------------------------------------------------------------
    PROCEDURE RegistrarTentativaInvalida()
        THIS.this_nTentativas = THIS.this_nTentativas + 1
        RETURN THIS.this_nTentativas
    ENDPROC

    *--------------------------------------------------------------------------
    * ExcedeuTentativas - "If (ThisForm.Tentativas > 3)" do getSenha.Valid.
    * O limite 3 eh literal do legado (nao vem de parametro de sistema).
    * Ret: .T. quando o limite foi ultrapassado
    *--------------------------------------------------------------------------
    PROCEDURE ExcedeuTentativas()
        RETURN (THIS.this_nTentativas > 3)
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterResultado - Unload do legado, que devolve ao chamador um objeto com
    * as propriedades Usuario e Acesso:
    *
    *   loObj = CreateObject('Relation')
    *   loObj.AddProperty('Usuario') / loObj.AddProperty('Acesso')
    *
    * Relation eh usada no legado apenas como objeto generico que aceita
    * AddProperty. Aqui o portador eh um Empty com ADDPROPERTY(), que eh o
    * objeto generico do VFP9 para esse fim (Empty nao tem metodo AddProperty -
    * a funcao global ADDPROPERTY() eh a forma correta).
    * Ret: objeto com .Usuario e .Acesso
    *--------------------------------------------------------------------------
    PROCEDURE ObterResultado()
        LOCAL loc_oResultado

        loc_oResultado = CREATEOBJECT("Empty")
        ADDPROPERTY(loc_oResultado, "Usuario", ALLTRIM(THIS.this_cUsuario))
        ADDPROPERTY(loc_oResultado, "Acesso", THIS.this_lAcessoOk)

        RETURN loc_oResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDados - Zera o estado da conferencia. Os parametros recebidos do
    * chamador (ChamarForm/Programa/Acesso/Tipo) sao preservados: o legado so
    * os define no Init e nunca os limpa.
    *--------------------------------------------------------------------------
    PROCEDURE LimparDados()
        DODEFAULT()

        THIS.this_lErroExibido  = .F.

        THIS.this_cUsuario      = ""
        THIS.this_cNomeUsuario  = ""
        THIS.this_cSenha        = ""
        THIS.this_cSenhaGravada = ""
        THIS.this_lAcessoOk     = .F.
        THIS.this_nTentativas   = 0

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCursores - Fecha os cursores criados por este BO.
    * Guarda de Buffering antes de TABLEREVERT: cursor de SQLEXEC nasce com
    * Buffering = 1 e a chamada dispararia erro 1586 ("Function requires row
    * or table buffering mode"); USE IN fecha o alias mesmo com buffer sujo.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCursores()
        LOCAL loc_nI, loc_cCursor
        LOCAL ARRAY loc_aCursores[2]

        loc_aCursores[1] = "cursor_4c_SenUsu"
        loc_aCursores[2] = "cursor_4c_Dados"

        FOR loc_nI = 1 TO ALEN(loc_aCursores)
            loc_cCursor = loc_aCursores[loc_nI]
            IF USED(loc_cCursor)
                IF CURSORGETPROP("Buffering", loc_cCursor) > 1
                    TABLEREVERT(.T., loc_cCursor)
                ENDIF
                USE IN (loc_cCursor)
            ENDIF
        ENDFOR

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * DESTROY - Libera cursores e delega para BusinessBase
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        THIS.LimparCursores()
        DODEFAULT()
    ENDPROC

ENDDEFINE

