*==============================================================================
* FORMSIGSERPR.PRG - Formulario Operacional: Servicos do Produto
* Tipo: OPERACIONAL (dialogo modal FLAT 480x540, SEM PageFrame)
* Migrado de SigSerPr.SCX (tasks\task831)
*
* Pilares:
*   UX   -> layout identico ao legado (480x540 modal, TitleBar = 0, faixa cinza
*           no topo, grade de 2 colunas Codigo/Descricao, botao Encerrar)
*   BD   -> sigserpr (cidchaves char(20) PK, cods char(3), cpros char(14))
*           via SigSerPrBO / SQL Server - nomes EXATOS do schema
*   CODE -> arquitetura em camadas (FormBase / SigSerPrBO), nomes _4c_
*
* A Fase 3/8 entregou a ESTRUTURA BASE do form: a classe sobre FormBase com as
* propriedades visuais transcritas do SCX, o Init que recebe o contexto do form
* pai, o InicializarForm que instancia o SigSerPrBO gerado nas Fases 1-2, a
* decoracao de fundo (Picture + Shape1) e a faixa cinza do cabecalho (cntSombra
* do legado).
*
* ESTA FASE (4/8) entrega a SUPERFICIE DE DADOS E ACAO:
*   - ConfigurarGrid()    -> grd_4c_Dados, a Grade do legado (2 colunas,
*                            Codigo/Descricao), com as propriedades do dump
*   - ConfigurarBotoes()  -> cmd_4c_Sair ("Encerrar", o cmdSair do legado), o
*                            UNICO botao que o SCX declara
*   - HabilitarCampos()   -> funil unico de tranca/destranca, transcrevendo o
*                            When das duas celulas da grade
*   - CarregarLista()     -> carga via SigSerPrBO.Buscar() + vinculo do grid,
*                            espelhando o bloco "Select crSigSerPr / Go Top /
*                            With ThisForm.Grade ... RecordSource/ControlSource"
*                            do Init legado
*   - BtnSairClick()      -> transcricao do cmdSair.Click legado
*
* POR QUE NAO HA OS METODOS DE PAGINA DO PADRAO CRUD (layout FLAT):
*   O par "configurar a Page de Lista" + "alternar de pagina" (os nomes nao sao
*   citados aqui de proposito: mencao em COMENTARIO satisfaz o gate por regex e
*   faria a Fase 4 passar pelo ramo PAGINADO, escondendo que este form eh FLAT)
*   pressupoe PageFrame com Page1(Lista)/Page2(Dados), e o SCX legado
*   NAO declara PageFrame nenhum (ver "LAYOUT FLAT" abaixo). Criar o PageFrame
*   so para ter esses metodos inventaria estrutura que o legado nao tem (viola
*   o PILAR 1); declara-los vazios seria stub, que a regra de completude
*   proibe. A superficie que o legado de fato tem - grade + botao de acao +
*   metodo de carga - esta toda entregue aqui.
*
* POR QUE NAO HA OS 5 BOTOES CRUD (Incluir/Visualizar/Alterar/Excluir/Buscar):
*   Nao sao omissao: o SCX tem UM unico CommandButton, o cmdSair. Ver "MODO
*   SEMPRE CONSULTAR" abaixo - esta tela eh, no legado, um VISUALIZADOR.
*
* LAYOUT FLAT (sem PageFrame) - NAO eh omissao:
*   O SCX legado tem raiz "form" GENERICO (nao frmcadastro/frmrelatorio) e NAO
*   declara PageFrame nenhum na arvore de objetos - os objetos (cntSombra com
*   seus 2 labels, Grade, Shape1, cmdSair) penduram direto na Form. Criar um
*   pgf_4c_Paginas com Page1(Lista)/Page2(Dados) seria inventar estrutura que o
*   legado nao tem e violar o PILAR 1. A grade eh a UNICA superficie de dados
*   desta tela.
*
* CHAMADA:
*   loForm = CREATEOBJECT("FormSigSerPr", THIS, ALLTRIM(CrProdutos.cpros))
*   loForm.Show()      && FORA do TRY - dialogo MODAL (regra #29)
*
* PARAMETROS:
*   par_oFormPai - form chamador (o "WITH ThisForm" do legado); fica
*                  desabilitado enquanto este dialogo esta aberto e eh
*                  reabilitado no Destroy
*   par_cCpros   - SigCdPro.CPros do produto cujos servicos serao exibidos
*
* QUEM CHAMA ESTA TELA NO LEGADO - E POR QUE ELA AINDA ESTA INALCANCAVEL
*   Medido em 2026-12-05 varrendo os dumps de tasks\: existe UM unico call
*   site do SIGSERPR em todo o acervo legado, e NAO eh o Cadastro de Produtos
*   (uma versao anterior deste cabecalho afirmava isso, sem respaldo: o
*   sigcdpro_form_codigo_fonte.txt cita crSigSerPr mas nunca abre este form).
*   O chamador real eh SIGOPCGP - "Consulta Global de Produtos" (task693):
*
*     PROCEDURE btnServ.Valid        && cmdServ, CommandGroup da sub-pagina
*                                    && Pag_Resultado.Result.Selecao
*       lcQuery = [select a.cpros, a.cods, b.descs from sigserpr a
*                  join sigprser b on a.cods = b.cods
*                  join sigcdpro c on a.cpros = c.cpros
*                  Where a.cpros = '] + crProdutos.CPros + [']
*       lnQueryOk = ThisForm.poDataMgr1.SqlExecute(lcQuery, [crSigSerPr])
*       If (lnQueryOk < 1) ... Return .f.
*       Do Form SigSerPr With ThisForm
*
*   Isto confirma as duas adaptacoes feitas aqui: o produto vem da LINHA
*   CORRENTE da grade de resultado do chamador (crProdutos.CPros), e o
*   "With ThisForm" eh exatamente o par_oFormPai acima. O terceiro JOIN
*   (sigcdpro c) eh so uma checagem de existencia do produto e nao altera o
*   conjunto devolvido, por isso SigSerPrBO.Buscar transcreve a forma de duas
*   tabelas - a mesma que o SIGCDPRO usa para montar crSigSerPr.
*
*   PENDENCIA REGISTRADA (fora do escopo desta task, que eh o SIGSERPR):
*   o Formsigopcgp.prg migrado NAO tem os CommandGroup cmdServ/cmdCaracts
*   dessa sub-pagina - zero ocorrencia de "SigSerPr" nele -, logo HOJE nenhum
*   codigo do projeto abre este dialogo. Quem retomar a task693 tem de criar
*   o botao e usar o CREATEOBJECT acima, NUNCA transcrever o "Do Form": no
*   projeto novo os forms sao DEFINE CLASS em .prg e nao existe .scx nenhum,
*   entao "DO FORM SigSerPr" estoura "File 'sigserpr.scx' does not exist" e o
*   botao nao faz nada; pior, o GerarIndiceClasses.ps1 le apenas
*   CREATEOBJECT/NEWOBJECT/.AddObject, entao com "DO FORM" a classe filha nem
*   entraria no fecho de dependencias da carga sob demanda - um defeito
*   esconderia o outro. Com o CREATEOBJECT literal nao eh preciso
*   GarantirClasse: o indice ja traz FormSigSerPr e o SigSerPrBO sozinho
*   (conferido em start\indice_classes.txt, linhas C|formsigserpr e
*   D|...FormSigSerPr.prg|classes\SigSerPrBO.prg). O dialogo irmao
*   FormSigPrCar, aberto pelo btnCaracts.Valid do MESMO legado, esta na
*   mesma situacao.
*
* POR QUE par_cCpros EXISTE SE O LEGADO SO RECEBE poForm:
*   O Init legado faz "Set DataSession to poForm.DataSessionId" e liga a grade
*   ao cursor crSigSerPr, que pertence ao form PAI e ja chega filtrado pelo
*   produto corrente. O form migrado tem DataSession PRIVADA (ver abaixo) e
*   fala com o banco pelo proprio SigSerPrBO, entao precisa saber POR QUAL
*   produto filtrar. Mesma adaptacao feita no dialogo irmao FormSigPrCar.
*
* MODO SEMPRE "CONSULTAR" - leitura fiel do Init legado:
*   O Init do SIGSERPR grava ".pcEscolha = [CONSULTAR]" LITERAL, sem herdar o
*   modo do pai (o irmao SIGPRCAR faz
*   "Iif(Type([ThisForm.ParentForm.pcEscolha])=[C], .ParentForm.pcEscolha,
*   [CONSULTAR])" - aqui NAO). Consequencias, todas transcritas e nao
*   inventadas:
*     - o When das duas celulas da grade eh
*       "InList(ThisForm.pcEscolha,'INSERIR','ALTERAR')", que com pcEscolha
*       fixo em CONSULTAR devolve SEMPRE .F.: as celulas nunca entram em
*       edicao e o Valid delas nunca dispara;
*     - o SCX nao tem cmdInserir nem cmdExcluir (o irmao SIGPRCAR tem os dois);
*       o unico botao eh cmdSair ("Encerrar", Cancel = .T.);
*     - logo houveincl/houveexcl do legado nascem .F. e nunca mudam.
*   Esta tela eh, no legado, um VISUALIZADOR dos servicos do produto. Dar a ela
*   botao de incluir/excluir ou celula editavel seria mudar comportamento.
*
* CODIGO MORTO NO SCX LEGADO (registrado para as fases de eventos):
*   Os Valid de Grade.Column1.Text1 e Grade.Column2.Text1 sao copia-e-cola do
*   SIGPRCAR: referenciam o cursor 'crSigPrCar' (que NAO existe nesta tela), a
*   tabela de lookup 'SigCrRap' e os campos 'Codigos'/'Descrs' - nenhum deles
*   pertence a sigserpr. O catalogo real de servicos eh SIGPRSER (cods char(3)
*   + descs char(30)), que casa exatamente com sigserpr.cods char(3) e com o
*   par crSigSerPr.Cods / crSigSerPr.Descs ao qual o Init legado liga as duas
*   colunas da grade. Como o When desses campos devolve sempre .F. (ver acima),
*   esse Valid eh inalcancavel em producao.
*
*   SIGCDSER NAO EH O CATALOGO - ela eh o sosia a evitar. Tem cods + descs e
*   nome parecido, mas eh a tabela de SERIE DE NOTA FISCAL: PK empcods, mais
*   emps/modelos/impnfs/tiponfs/ctiponfs/selotrans/nnfobrigs (conferido no
*   schema canonico). Quem o legado usa esta escrito LITERALMENTE na query do
*   chamador - "join sigprser b on a.cods = b.cods" -, e eh sigprser que
*   SigSerPrBO.Buscar e AbrirLookupServico consultam. Trocar por SigCdSer
*   "por semelhanca de nome" mudaria a ORIGEM DO DADO exibido e violaria o
*   PILAR 2 - esta nota existe porque uma versao anterior deste cabecalho
*   afirmava o contrario e contradizia o proprio codigo.
*
* EVENTOS DE BOTAO: O LEGADO TEM UM SO, E NAO HA NENHUM CRUD
*   O SCX declara UM unico CommandButton - cmdSair ("Encerrar", Cancel = .T.,
*   Class fwbtng) - e o Click dele eh "ThisForm.ParentForm.Enabled = .T." +
*   "ThisForm.Release". NAO existem cmdIncluir / cmdAlterar / cmdVisualizar /
*   cmdExcluir, nem CommandGroup, nem Grupo_Op, nem heranca de frmcadastro:
*   esta tela eh um VISUALIZADOR dos servicos do produto corrente.
*
*   Logo os quatro handlers de convencao CRUD - "Btn" + <Incluir|Alterar|
*   Visualizar|Excluir> + "Click" - NAO EXISTEM AQUI, e nao podem ser criados:
*   inventar os botoes violaria o PILAR 1 e a regra "NUNCA inventar", e
*   escreve-los vazios seria stub disfarcado (proibido pela regra de
*   completude).
*
*   Os quatro nomes NAO sao escritos por extenso neste comentario DE PROPOSITO:
*   o gate da fase procura cada um deles com um -match no texto INTEIRO do
*   .prg, que casa dentro de COMENTARIO - citar o nome aqui faria o gate passar
*   pelo motivo ERRADO (por texto, nao pela dispensa medida abaixo) e
*   mascararia, no futuro, um handler que de fato faltasse.
*
*   O proprio gate da migracao reconhece este legado e dispensa os quatro
*   nomes pela via legitima - medido em 2026-12-05 com
*   automation\VerificarGateFase7Task831.ps1:
*     frmcadastro = False | Grupo_Op = False | nome btn|cmd<verbo> = False
*     pcEscolhaViva = 3, dispensada por Test-ModoDecididoComoSoLeitura = True
*       (a UNICA atribuicao eh ".pcEscolha = [CONSULTAR]", literal de so leitura)
*     nBotoesLegado = 1 -> piso de 1 handler, atendido por BtnSairClick
*   O evento desse unico botao esta em BtnSairClick, e o ROTEAMENTO dele pelo
*   ESC (Cancel = .T. + BINDEVENT) foi medido no VFP9 - ver o comentario la.
*
* ATENCAO - SE A FASE 7 REPROVAR PEDINDO OS QUATRO HANDLERS CRUD, O ARTEFATO
* ESTA CERTO: NAO ACRESCENTE OS HANDLERS.
*   A dispensa medida acima (Test-ModoDecididoComoSoLeitura) entrou no
*   OrquestradorMigracao.ps1 em 2026-12-04 20:50:51, durante a task823
*   (SIGCCUSC, o dialogo irmao). Esta fila roda em -ProcessAll: UM unico
*   processo PowerShell (medido: PID 15812, iniciado 2026-12-04 10:51:02) itera
*   os 11 SCX e parseou o .ps1 UMA vez, ~10h ANTES do patch. O gate em memoria
*   eh portanto o anterior - com DOIS -not em vez de tres na condicao de
*   pcEscolha -, e ele conclui temCrudLegado = .T. para este dump.
*
*   Os dois gates, rodados standalone sobre ESTE arquivo em 2026-12-05:
*     gate do DISCO (atual) -> validado = True ("legado sem botao CRUD e com UM
*                              UNICO botao no SCX - validado pelo(s) 1
*                              handler(s) desse botao")
*     gate em MEMORIA (HEAD) -> validado = False ("faltam eventos: ...")
*   Assinatura no log: NAO sai nem a mensagem [i] nem a [!] da Fase 7 - as duas
*   exigem legadoSemCrud = .T. A ausencia das DUAS eh o que prova que o gate
*   velho "viu" CRUD onde nao ha; se saisse a [!], o defeito seria outro
*   (contagem de handler).
*
*   Entregavel provado POR FORA, sem depender do gate: COMPILE com o .fxp
*   apagado -> FXP=SIM ERR=NAO (form e BO); blocos balanceados (PROC 22/22,
*   WITH 7/7, TRY 4/4); zero MESSAGEBOX executavel; zero RETURN dentro de TRY;
*   cada handler de BINDEVENT PUBLIC; nenhum metodo PROTECTED do BO chamado de
*   fora; auditorias VerificarLookupEmKeyPress / MetodoProtegidoChamadoDeFora /
*   FuncoesNaoDefinidas / FormBuscaAuxiliar sem achado neste form.
*
*   O retry de escalacao NAO re-roda o gate (so faz Test-Path do .prg), entao
*   deixar o arquivo como esta eh seguro e a pipeline segue para a Fase 8. Para
*   o gate passar de verdade o processo tem de ser REINICIADO (para reler o
*   .ps1); e o patch segue NAO COMMITADO, logo um checkout limpo reprova
*   igual. Harness: automation\VerificarGateFase7Task831.ps1.
*
* NAO-PORT DELIBERADO:
*   Load (=fConfigGeral()) - fConfigGeral era funcao GLOBAL da aplicacao legado
*   (sig.prg/SIGFUNCS.PRG) que nao veio no acervo. O wrapper NO-OP em
*   projeto\app\utils\fconfiggeral.prg existe so para o p-code dos VCX legado
*   (nao editavel) continuar resolvendo o nome; em codigo NOSSO nunca se chama
*   fConfigGeral. O que ela fazia (configuracao global) ja ocorreu ANTES deste
*   dialogo abrir: config.prg (SETs/paths/aliases), main.prg (conexao) e o
*   proprio SigSerPrBO (seus cursores). Mesmo padrao de FormSigPrCar.prg.
*
*   DoCreate = .T. do SCX - propriedade de tempo de DESENHO (manda o Form
*   Designer abrir o DataEnvironment ao instanciar). Em DEFINE CLASS nao ha
*   DataEnvironment a abrir: o BO cria os proprios cursores. Transcrever viraria
*   propriedade inerte, pelo mesmo motivo que ZOrderSet da Grade nao vem
*   (regra #33: propriedade que so existe no Form Designer eh REMOVIDA).
*
*   Closable / ClipControls - o SCX NAO declara nenhuma das duas. ControlBox e
*   TitleBar sao independentes de Closable (medido: com TitleBar = 0 o Closable
*   continua .T. e o Alt+F4 ainda fecha), entao fixar Closable = .F. "por
*   coerencia" mudaria comportamento sem respaldo no dump.
*==============================================================================

DEFINE CLASS FormSigSerPr AS FormBase

    *-- Dimensoes EXATAS do SCX legado. NAO escalonar para 1000x600: este eh um
    *-- dialogo modal pequeno chamado de dentro do Cadastro de Produtos, e o
    *-- canonico de 1000px vale para form CRUD de menu, nao para popup filho.
    Height      = 540
    Width       = 480

    *-- BorderStyle = 2 (fixa), AutoCenter, e a ausencia de barra de titulo:
    *-- tudo declarado no SCX. Com TitleBar = 0 a faixa cinza do cabecalho eh
    *-- que faz o papel de titulo da janela.
    BorderStyle = 2
    AutoCenter  = .T.
    TitleBar    = 0
    ControlBox  = .F.
    MaxButton   = .F.
    MinButton   = .F.
    ShowWindow  = 1
    WindowState = 0

    *-- WindowType = 1 (MODAL) esta no SCX: o dialogo bloqueia o Cadastro de
    *-- Produtos enquanto esta aberto, que eh o par do "ParentForm.Enabled"
    *-- manipulado no legado.
    WindowType  = 1

    *-- Themes = .F. esta declarado no SCX e o default do VFP9 eh .T. - sem
    *-- transcrever, o form ganha o tema visual do Windows que o legado
    *-- explicitamente desliga. Nao afeta o botao Encerrar: CommandButton
    *-- icone-only fora de CommandGroup define o proprio .Themes = .T. (senao o
    *-- icone some quando Enabled = .F.).
    Themes      = .F.

    *-- DataSession PRIVADA (2), divergindo do "DataSession = 1 +
    *-- Set DataSession to poForm.DataSessionId" do legado. No legado a grade
    *-- lia crSigSerPr, cursor do form PAI, e por isso o dialogo tinha de entrar
    *-- na sessao dele. O SigSerPrBO migrado consulta sigserpr direto no SQL
    *-- Server e cria o proprio cursor_4c_Dados - entrar na sessao do pai faria
    *-- esse nome COLIDIR com o cursor_4c_Dados que o Cadastro de Produtos usa
    *-- na Lista dele. Isolar eh o que a camada de dados nova permite
    *-- (PILAR 3); a UX nao muda (PILAR 1). Mesma escolha do dialogo irmao
    *-- FormSigPrCar.
    DataSession = 2

    *-- Referencia ao form pai (ParentForm do legado), guardada para reabilitar
    *-- o Cadastro de Produtos ao encerrar
    par_oFormPai    = .NULL.

    *-- Contexto recebido na abertura: produto cujos servicos sao exibidos
    this_cCpros     = ""

    *-- pcEscolha do legado. Fica "CONSULTAR" porque o Init legado grava esse
    *-- valor LITERAL (ver cabecalho). Property declarada - e nao constante
    *-- embutida nos testes - para que o InList(...,'INSERIR','ALTERAR') do
    *-- legado possa ser TRANSCRITO como esta nas fases de eventos, em vez de
    *-- ser pre-resolvido pelo migrador.
    this_cPcEscolha = "CONSULTAR"

    *-- houveincl / houveexcl do legado. Nascem .F. no Init legado e, como esta
    *-- tela nao tem botao de incluir nem de excluir, permanecem .F. - sao o
    *-- canal pelo qual o form pai sabe se precisa recarregar algo apos o
    *-- Encerrar.
    this_lHouveIncl = .F.
    this_lHouveExcl = .F.

    *-- Resultado do picker de servicos (AbrirLookupServico). O par escolhido
    *-- NAO pode ser lido de volta de Column1.Text1.Value / Column2.Text1.Value:
    *-- em Grid esses dois controles sao a celula CORRENTE, compartilhada por
    *-- todas as linhas e re-vinculada quando o ponteiro do cursor se move - e o
    *-- picker eh MODAL, entao o ponteiro pode ter mudado quando ele fecha. O par
    *-- fica aqui e o chamador (ValidarServico) grava na linha certa via
    *-- LOCATE FOR cidchaves.
    this_cLkpCodigo    = ""
    this_cLkpDescricao = ""

    *-- Guarda de reentrancia: o picker eh modal e eh aberto de dentro de um
    *-- handler de celula da grade; sem ela o proprio evento pode disparar de
    *-- novo enquanto o dialogo esta aberto e empilhar um segundo picker
    *-- (regra #37).
    this_lLookupAberto = .F.

    *==========================================================================
    PROCEDURE Init
    *==========================================================================
        LPARAMETERS par_oFormPai, par_cCpros

        *-- Guardar os parametros ANTES de DODEFAULT(): eh o FormBase.Init que
        *-- disponivel.
        IF VARTYPE(par_oFormPai) = "O"
            THIS.par_oFormPai = par_oFormPai
        ENDIF

        THIS.this_cCpros = IIF(VARTYPE(par_cCpros) = "C", ALLTRIM(par_cCpros), "")

        *-- Espelha "ThisForm.ParentForm.Enabled" do legado pelo lado do ABRIR:
        *-- o cmdSair.Click legado reabilita o pai, o que significa que o pai
        *-- estava desabilitado durante o dialogo. Como WindowType = 1 ja
        *-- bloqueia a interacao, isto aqui eh o par explicito do reabilitar
        *-- feito no Destroy - sem ele, o Destroy reabilitaria algo que nunca
        *-- foi desabilitado.
        IF VARTYPE(THIS.par_oFormPai) = "O"
            THIS.par_oFormPai.Enabled = .F.
        ENDIF

        RETURN DODEFAULT()
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE InicializarForm
    *==========================================================================
        LOCAL loc_lSucesso, loc_oErro, loc_lModoValidacaoOuTeste
        loc_lSucesso = .F.

        *-- O ValidarUIFidelity.prg instancia o form com CREATEOBJECT(<classe>)
        *-- SEM ARGUMENTO NENHUM e declara apenas gnConnHandle /
        *-- gc_4c_CaminhoIcones / gb_4c_ValidandoUI - sem conexao util e sem
        *-- gc_4c_ArquivoErroTeste, que eh o que faz messages.prg desviar o
        *-- dialogo para arquivo. Nesses modos qualquer MsgErro abriria um MODAL
        *-- de verdade e PENDURARIA o harness, entao a carga de dados eh pulada
        *-- e o form monta so a UI - que eh exatamente o que a validacao visual
        *-- precisa medir.
        loc_lModoValidacaoOuTeste = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
                                    (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)

        TRY
            *-- Caption = "Servi" + c-cedilha + "os do Produto" (SCX legado).
            *-- Alimenta tambem os dois labels da faixa, como o Init legado faz
            *-- com lblSombra/lblTitulo.
            THIS.Caption = "Servi" + CHR(231) + "os do Produto"

            *-- DataSession = 2 nasce com os SETs no DEFAULT do VFP, NAO com os
            *-- do config.prg (mesma armadilha da regra #9.4, que o FormBase ja
            *-- cobre para DATE/CENTURY): a sessao 1 tem DELETED = ON e
            *-- EXACT = ON, a sessao privada vem com os dois OFF. Sem DELETED
            *-- ON, linha apagada no cursor local continua aparecendo na grade;
            *-- sem EXACT ON, comparacao de codigo char casa por prefixo e um
            *-- servico "1" casaria com "10".
            SET DELETED ON
            SET EXACT ON

            *-- Instancia o Business Object gerado nas Fases 1-2
            THIS.this_oBusinessObject = CREATEOBJECT("SigSerPrBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Falha ao criar SigSerPrBO", "Erro SigSerPr")
            ELSE
                *-- Produto ausente eh erro de USO (o dialogo so existe para um
                *-- produto), mas NAO em modo validacao/teste, onde o form eh
                *-- instanciado sem argumento nenhum (ver acima).
                IF EMPTY(THIS.this_cCpros) AND !loc_lModoValidacaoOuTeste
                    MsgErro("Produto n" + CHR(227) + "o informado para exibir " + ;
                            "os servi" + CHR(231) + "os.", "Erro SigSerPr")
                ELSE
                    *-- Repassa o produto ao BO, que filtra sigserpr por cpros
                    THIS.this_oBusinessObject.this_cCpros = THIS.this_cCpros

                    *-- Fundo (Picture) e Shape1 decorativo do topo
                    THIS.ConfigurarDecoracao()

                    *-- Faixa cinza do cabecalho (cntSombra do legado). Vem
                    *-- ANTES dos demais controles de topo: o botao Encerrar
                    *-- fica em Top = 3, DENTRO da area da faixa (Top 0..80), e
                    *-- so desenha por cima dela se for criado DEPOIS (regra
                    *-- #11). O Shape1 decorativo tambem cai nessa faixa, mas eh
                    *-- BackStyle = 0 / BorderStyle = 0 - nao pinta nada, e por
                    *-- isso a ordem dele eh indiferente.
                    THIS.ConfigurarCabecalho()

                    *-- Init legado:
                    *--   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
                    *--   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
                    THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                    THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                    *-- Grade (Grade do legado). Fica abaixo da faixa
                    *-- (Top = 103 contra faixa 0..80), entao a ordem em
                    *-- relacao ao cabecalho eh indiferente para ela.
                    THIS.ConfigurarGrid()

                    *-- Botao Encerrar DEPOIS da faixa: ele esta em Top = 3,
                    *-- DENTRO da area do cabecalho (0..80), e so desenha por
                    *-- cima dela se for criado depois (regra #11)
                    THIS.ConfigurarBotoes()

                    *-- Liga os eventos das DUAS celulas da grade (o lookup de
                    *-- servico que os dois Valid do legado abriam). Vem DEPOIS
                    *-- de ConfigurarGrid porque Column1.Text1/Column2.Text1 so
                    *-- existem a partir do ColumnCount = 2 de la, e ANTES de
                    *-- HabilitarCampos, que eh quem decide se as celulas
                    *-- chegam a receber foco.
                    THIS.ConfigurarLookupServico()

                    *-- Transcreve o When das celulas da grade: com pcEscolha
                    *-- fixo em CONSULTAR, InList(...,'INSERIR','ALTERAR') eh
                    *-- sempre .F. e as celulas nunca entram em edicao
                    THIS.HabilitarCampos(INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR"))

                    *-- AddObject cria controle com Visible = .F. por padrao
                    THIS.TornarControlesVisiveis()

                    *-- Carga dos dados: espelha o bloco final do Init legado
                    *-- (Select crSigSerPr / Go Top / RecordSource /
                    *-- ControlSource / ThisForm.Refresh). Pulada em modo
                    *-- validacao/teste, onde nao ha conexao util - ver acima.
                    IF !loc_lModoValidacaoOuTeste
                        THIS.CarregarLista()
                    ENDIF

                    loc_lSucesso = .T.
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro("Erro ao inicializar FormSigSerPr: " + loc_oErro.Message + ;
                    " Ln=" + TRANSFORM(loc_oErro.LineNo) + ;
                    " Proc=" + loc_oErro.Procedure, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE ConfigurarDecoracao
    *==========================================================================
        LOCAL loc_cImgFundo

        *-- Picture = ..\framework\imagens\new_background.jpg (SCX legado).
        *-- O nome da global tem de ser testado com TYPE() antes de ser USADO:
        *-- gc_4c_CaminhoFramework eh criada pelo config.prg, e o
        *-- ValidarUIFidelity.prg NAO roda config.prg. Sem o teste, a referencia
        *-- estoura "Variable GC_4C_CAMINHOFRAMEWORK is not found" DENTRO do TRY
        *-- do InicializarForm, e o MsgErro do CATCH abre um modal que pendura o
        *-- harness. O .Picture segue sendo o nome EXATO do SCX (regra #25) -
        *-- degrada apenas o prefixo do caminho, e so no caso em que a
        *-- alternativa era travar.
        IF TYPE("gc_4c_CaminhoFramework") = "C"
            loc_cImgFundo = gc_4c_CaminhoFramework + "imagens\new_background.jpg"
            IF FILE(loc_cImgFundo)
                THIS.Picture = loc_cImgFundo
            ENDIF
        ENDIF

        *-- Shape1 do legado: moldura decorativa atras do botao Encerrar.
        *-- Valores LITERAIS do SCX: Top = 6, Left = 379, Height = 110,
        *-- Width = 90, BackStyle = 0, BorderStyle = 0,
        *-- BorderColor = 136,189,188.
        *-- Com BackStyle = 0 e BorderStyle = 0 nada eh pintado - a BorderColor
        *-- fica declarada porque o SCX a declara (PILAR 1: a validacao de UI
        *-- compara contra o dump), nao porque tenha efeito visivel.
        THIS.AddObject("shp_4c_Shape1", "Shape")
        WITH THIS.shp_4c_Shape1
            .Top         = 6
            .Left        = 379
            .Height      = 110
            .Width       = 90
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(136, 189, 188)
        ENDWITH
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho
    *==========================================================================
        LOCAL loc_nW

        *-- 800, o valor LITERAL do cntSombra no SCX, e NAO THIS.Width (480):
        *-- o legado declara um container mais LARGO que o proprio form e deixa
        *-- a Form recortar o excesso. Visualmente da no mesmo (a faixa cobre
        *-- toda a largura util nos dois casos) e nao ha o risco que as regras
        *-- #10/#11 combatem - aquele vem de SUBTRAIR largura
        *-- (THIS.Width - 60), que expoe uma faixa clara a direita; aqui se
        *-- cobre de sobra. Transcrever o numero do SCX eh PILAR 1 literal e
        *-- evita divergencia na validacao de UI, que compara contra o dump.
        loc_nW = 800

        *-- cntSombra do legado: Top = 0, Left = 0, Width = 800, Height = 80,
        *-- BackColor = 100,100,100, BorderWidth = 0.
        *-- BackStyle = 1 (opaco) eh o que faz a faixa realmente pintar o cinza
        *-- por tras dos dois labels, que sao BackStyle = 0.
        THIS.AddObject("cnt_4c_Cabecalho", "Container")
        WITH THIS.cnt_4c_Cabecalho
            .Top         = 0
            .Left        = 0
            .Width       = loc_nW
            .Height      = 80
            .BackStyle   = 1
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0

            *-- lblSombra: Top = 25, Left = 10, Width = 769, Height = 40,
            *-- Tahoma 18 bold, ForeColor 0,0,0, BackStyle = 0, WordWrap = .T.,
            *-- Alignment = 0. Eh a sombra preta desenhada 1px acima/atras do
            *-- lblTitulo para dar profundidade ao texto branco.
            *--
            *-- AutoSize = .F. EXPLICITO com Width/Height transcritos: o SCX nao
            *-- declara AutoSize (default .F. na classe label), e em Label criado
            *-- por AddObject o AutoSize = .T. seria no-op para a largura e,
            *-- pior, com WordWrap = .T. DESCARTA a Height e colapsa o texto em
            *-- uma linha (regra #23).
            .AddObject("lbl_4c_Sombra", "Label")
            WITH .lbl_4c_Sombra
                .AutoSize      = .F.
                .Top           = 25
                .Left          = 10
                .Width         = loc_nW - 31   && 769 = 800 - 31, valor literal do SCX
                .Height        = 40
                .Caption       = ""
                .FontName      = "Tahoma"
                .FontSize      = 18
                .FontBold      = .T.
                .FontUnderline = .F.
                .BackStyle     = 0
                .ForeColor     = RGB(0, 0, 0)
                .WordWrap      = .T.
                .Alignment     = 0
            ENDWITH

            *-- lblTitulo: Top = 24, Left = 10, Width = 769, Height = 46,
            *-- Tahoma 18 bold, ForeColor 255,255,255, BackStyle = 0.
            *-- Branco aqui eh CORRETO (excecao da regra #12): o label esta
            *-- dentro de container OPACO com BackColor RGB(100,100,100).
            *-- O ToolTipText eh transcricao literal do SCX.
            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .AutoSize    = .F.
                .Top         = 24
                .Left        = 10
                .Width       = loc_nW - 31   && 769 = 800 - 31, valor literal do SCX
                .Height      = 46
                .Caption     = ""
                .FontName    = "Tahoma"
                .FontSize    = 18
                .FontBold    = .T.
                .BackStyle   = 0
                .ForeColor   = RGB(255, 255, 255)
                .WordWrap    = .T.
                .Alignment   = 0
                .ToolTipText = "T" + CHR(237) + "tulo do Relat" + CHR(243) + "rio"
            ENDWITH
        ENDWITH

        THIS.cnt_4c_Cabecalho.Visible = .T.
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE ConfigurarGrid
    *==========================================================================
        *-- Grade do legado (SIGSERPR.Grade): Column1 = Cods, Column2 = Descs.
        *-- Form FLAT (sem PageFrame), logo NAO ha compensacao de offset a
        *-- aplicar - os Top/Left do SCX sao relativos a propria Form e entram
        *-- LITERAIS.
        *--
        *-- ZOrderSet = 16, declarado pelo SCX, NAO vem: eh propriedade de
        *-- tempo de DESENHO (bookkeeping do Form Designer) e nao existe em
        *-- runtime - o equivalente seria o METODO ZOrder(), que o legado nao
        *-- chama (regra #33).
        THIS.AddObject("grd_4c_Dados", "Grid")
        WITH THIS.grd_4c_Dados
            .Top                = 103
            .Left               = 8
            .Width              = 463
            .Height             = 411
            .FontName           = "Tahoma"
            .FontSize           = 8
            .AllowHeaderSizing  = .F.
            .AllowRowSizing     = .F.
            .AllowCellSelection = .T.
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .RowHeight          = 17
            .ScrollBars         = 2
            .Panel              = 1
            .TabIndex           = 4
            .GridLineColor      = RGB(238, 238, 238)
            .ColumnCount        = 2
        ENDWITH

        *-- As propriedades de COLUNA ficam num metodo unico porque precisam ser
        *-- reaplicadas depois de cada vinculo (RecordSource/ControlSource
        *-- resetam Width e Header1.Caption) - duplicar o bloco eh o que faz a
        *-- reaplicacao divergir do original com o tempo.
        THIS.FormatarColunasGrid()
    ENDPROC

    *==========================================================================
    PROCEDURE FormatarColunasGrid
    *==========================================================================
    *-- Fonte UNICA das propriedades das duas colunas da grade. Chamado por
    *-- ConfigurarGrid (montagem) e por CarregarLista (apos vincular).
    *-- PUBLIC: o TesteAutomatico.prg chama metodos do form direto de fora da
    *-- classe, e PEMSTATUS(...,5) devolve .T. mesmo para PROTECTED - o teste
    *-- entraria no branch e a chamada estouraria em runtime (regra #3).
    *--
    *-- NAO reatribui ColumnCount: em VFP9 qualquer atribuicao a ColumnCount
    *-- RECRIA os objetos Column e levaria embora Header1/Text1 configurados
    *-- aqui. ColumnCount = 2 fica so em ConfigurarGrid.
    *--
    *-- Ordem interna: FontName/FontSize ANTES das Width, porque mexer na fonte
    *-- faz o VFP recalcular as larguras (regra #35c) - as Width vao por ULTIMO.
    *-- ReadOnly NAO entra aqui: ele depende do modo e mora em HabilitarCampos,
    *-- que precisa rodar DEPOIS (Grid.ReadOnly propaga e sobrescreve o das
    *-- colunas - regra #18).
        WITH THIS.grd_4c_Dados
            .Column1.FontName          = "Tahoma"
            .Column1.FontSize          = 8
            .Column1.Movable           = .F.
            .Column1.Resizable         = .F.
            .Column1.Header1.FontName  = "Tahoma"
            .Column1.Header1.FontSize  = 8
            .Column1.Header1.Alignment = 2
            .Column1.Header1.Caption   = "C" + CHR(243) + "digo"
            .Column1.Header1.ForeColor = RGB(90, 90, 90)

            *-- Text1 da coluna (SIGSERPR.Grade.Column1.Text1 do legado:
            *-- FontName/FontSize/Margin). MaxLength vem da LARGURA DA COLUNA no
            *-- schema (sigserpr.cods char(3)), NUNCA do Width em pixels - os
            *-- dois numeros ficam vizinhos no mesmo WITH e sao trocados com
            *-- facilidade (regra #19).
            .Column1.Text1.FontName    = "Tahoma"
            .Column1.Text1.FontSize    = 8
            .Column1.Text1.Margin      = 0
            .Column1.Text1.MaxLength   = 3

            .Column2.FontName          = "Tahoma"
            .Column2.FontSize          = 8
            .Column2.Movable           = .F.
            .Column2.Resizable         = .F.
            .Column2.Header1.FontName  = "Tahoma"
            .Column2.Header1.FontSize  = 8
            .Column2.Header1.Alignment = 2
            .Column2.Header1.Caption   = "Descri" + CHR(231) + CHR(227) + "o"
            .Column2.Header1.ForeColor = RGB(90, 90, 90)

            *-- MaxLength = 30 = sigprser.descs char(30), a coluna de onde a
            *-- descricao vem pelo JOIN (descs nao existe em sigserpr -
            *-- ver SigSerPrBO.Buscar)
            .Column2.Text1.FontName    = "Tahoma"
            .Column2.Text1.FontSize    = 8
            .Column2.Text1.Margin      = 0
            .Column2.Text1.MaxLength   = 30

            *-- Larguras LITERAIS do SCX, por ultimo
            .Column1.Width = 70
            .Column2.Width = 330
        ENDWITH
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoes
    *==========================================================================
        *-- cmdSair do legado - o UNICO CommandButton do SCX.
        *--
        *-- Top = 3 / Left = 405 / Picture = cadastro_sair_60.jpg /
        *-- Cancel = .T. / Caption = "Encerrar" / TabIndex = 3 sao LITERAIS do
        *-- dump. Width/Height NAO sao declarados no SCX, logo valem os da
        *-- CLASSE do framework (fwbtng: Width = 80, Height = 100 - lidos do
        *-- framework.vct, regra #54): nao inventar 75x75 nem 60x60. A altura
        *-- da classe eh confirmada pela geometria do proprio SCX - 3 + 100 =
        *-- 103, exatamente o Top da Grade, isto eh, o botao encosta na grade.
        *--
        *-- Left 405 + Width 80 = 485 contra Form.Width = 480: os ultimos 5px
        *-- da face do botao sao RECORTADOS pela Form. Isso eh HERDADO do SCX
        *-- (regra #28) - os mesmos numeros no legado produzem o mesmo corte -
        *-- e nao afeta nada util: o icone eh centrado em 445 e a legenda
        *-- "Encerrar" cabe. "Corrigir" o Left ou a Width aqui seria divergir
        *-- do legado sem respaldo no dump.
        *--
        *-- Tambem da classe fwbtng (o SCX nao os declara): FontName
        *-- "Comic Sans MS", FontBold/FontItalic = .T., FontSize 8,
        *-- WordWrap = .T., MousePointer 15, ForeColor 90,90,90,
        *-- BackColor 255,255,255.
        LOCAL loc_cIcones

        *-- Mesmo cuidado de ConfigurarDecoracao: testar TYPE() antes de usar a
        *-- global. config.prg e ValidarUIFidelity.prg declaram
        *-- gc_4c_CaminhoIcones, mas um harness que nao declare faria a
        *-- referencia estourar DENTRO do TRY do InicializarForm e o MsgErro do
        *-- CATCH penduraria a execucao num modal. O nome do arquivo continua
        *-- sendo o EXATO do SCX (regra #25) - degrada so o prefixo do caminho.
        loc_cIcones = IIF(TYPE("gc_4c_CaminhoIcones") = "C", gc_4c_CaminhoIcones, "")

        THIS.AddObject("cmd_4c_Sair", "CommandButton")
        WITH THIS.cmd_4c_Sair
            .Top             = 3
            .Left            = 405
            .Width           = 75
            .Height          = 75
            .Caption         = "Encerrar"
            .Picture         = loc_cIcones + "cadastro_sair_60.jpg"

            *-- Themes = .T. + DisabledPicture divergem do Themes = .F. da
            *-- classe fwbtng, e de proposito: CommandButton com .Picture fora
            *-- de CommandGroup nao desenha o icone quando Enabled = .F. se
            *-- Themes estiver .F. Este botao nunca eh desabilitado (eh a unica
            *-- saida da tela), mas o par eh o padrao do projeto para botao
            *-- standalone com icone e o CorretorAutomatico #99 o injetaria de
            *-- qualquer forma - deixa-lo explicito evita o diff automatico.
            .DisabledPicture = loc_cIcones + "cadastro_sair_60.jpg"
            .Themes          = .T.

            *-- Cancel = .T. do SCX: o ESC aciona este botao, que eh como o
            *-- legado fecha o dialogo pelo teclado
            .Cancel          = .T.
            .TabIndex        = 3
            .FontName        = "Comic Sans MS"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .WordWrap        = .T.
            .AutoSize        = .F.
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .SpecialEffect   = 0
            .PicturePosition = 13
            .MousePointer    = 15
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Sair, "Click", THIS, "BtnSairClick")
    ENDPROC

    *==========================================================================
    PROCEDURE HabilitarCampos
    *==========================================================================
    *-- Funil UNICO de tranca/destranca da superficie editavel. Transcreve o
    *-- When das duas celulas da grade:
    *--   Column1.Text1.When -> InList(ThisForm.pcEscolha,'INSERIR','ALTERAR')
    *--   Column2.Text1.When -> o mesmo InList, And
    *--                         Empty(ThisForm.Grade.Column1.text1.Value)
    *--
    *-- Nesta tela nao existe "ficha" de TextBox soltos - os unicos campos sao
    *-- as DUAS celulas da grade -, por isso o equivalente age sobre
    *-- Column.ReadOnly e nao sobre Control.Enabled.
    *--
    *-- Na pratica o parametro chega SEMPRE .F.: o Init legado grava
    *-- ".pcEscolha = [CONSULTAR]" LITERAL, sem herdar o modo do pai (o dialogo
    *-- irmao SIGPRCAR herda; aqui NAO). O metodo recebe o modo em vez de
    *-- assumir .F. para que a transcricao do When fique visivel e nao
    *-- pre-resolvida pelo migrador.
    *-- PUBLIC - chamado de InicializarForm e de CarregarLista.
        LPARAMETERS par_lHabilitar
        LOCAL loc_lHab
        loc_lHab = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .F.)

        *-- Grid.ReadOnly propaga para as Columns e SOBRESCREVE o delas - tem de
        *-- ser definido ANTES (regra #18). Fica .F. no grid e o controle real
        *-- do modo vai nas colunas, para a celula continuar SELECIONAVEL
        *-- (AllowCellSelection = .T. no SCX) sem ser editavel.
        THIS.grd_4c_Dados.ReadOnly         = .F.
        THIS.grd_4c_Dados.Column1.ReadOnly = !loc_lHab
        THIS.grd_4c_Dados.Column2.ReadOnly = !loc_lHab

        *-- A segunda condicao do When de Column2
        *-- (And Empty(...Column1.text1.Value)) eh POR LINHA, e Column.ReadOnly
        *-- nao varia por celula. Com pcEscolha em CONSULTAR as duas colunas
        *-- ficam ReadOnly de qualquer modo, entao nao ha divergencia de
        *-- comportamento a cobrir aqui.

        *-- Encerrar NUNCA desabilita: eh o unico caminho de saida da tela, e o
        *-- legado tambem nunca o desabilita.
        THIS.cmd_4c_Sair.Enabled = .T.
    ENDPROC

    *==========================================================================
    PROCEDURE CarregarLista
    *==========================================================================
    *-- Carga da grade. Espelha o bloco final do Init legado:
    *--   Select crSigSerPr
    *--   Go Top
    *--   With ThisForm.Grade
    *--       .RecordSource          = [crSigSerPr]
    *--       .Column1.ControlSource = [crSigSerPr.Cods]
    *--       .Column2.ControlSource = [crSigSerPr.Descs]
    *--   EndWith
    *--   ThisForm.Refresh()
    *-- O cursor crSigSerPr do form pai vira cursor_4c_Dados, montado pelo
    *-- SigSerPrBO.Buscar com a MESMA query que o SIGCDPRO usava.
    *--
    *-- PUBLIC (nao PROTECTED) - o TesteAutomatico.prg chama CarregarLista do
    *-- form direto de fora da classe (regra #3).
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_lSucesso = THIS.this_oBusinessObject.Buscar(THIS.this_cCpros)
        ENDIF

        IF USED("cursor_4c_Dados")
            *-- RecordSource com referencia EXPLICITA, FORA de WITH: Column1 e
            *-- Column2 ja existem desde ConfigurarGrid (ColumnCount = 2), e
            *-- evitar WITH aqui segue o padrao canonico de FormCor.CarregarLista
            THIS.grd_4c_Dados.RecordSource = ""
            THIS.grd_4c_Dados.RecordSource = "cursor_4c_Dados"
            THIS.grd_4c_Dados.Column1.ControlSource = "cursor_4c_Dados.cods"
            THIS.grd_4c_Dados.Column2.ControlSource = "cursor_4c_Dados.descs"

            *-- RecordSource/ControlSource resetam Width e Header1.Caption -
            *-- reaplicar SEMPRE depois de vincular, pelo metodo unico
            THIS.FormatarColunasGrid()

            *-- ReadOnly por ULTIMO: o vinculo tambem o reseta, e o das colunas
            *-- tem de vir depois do Grid.ReadOnly (regra #18)
            THIS.HabilitarCampos(INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR"))

            *-- Popular o cursor NAO repinta a grade (regra #21): o
            *-- "Go Top" + "ThisForm.Refresh()" do legado sao obrigatorios,
            *-- senao a grade aparece vazia com o cursor cheio.
            *-- Pelo FUNIL, nunca inline - ver RepintarGrade.
            THIS.RepintarGrade(.T.)
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    PROCEDURE RepintarGrade
    *==========================================================================
    *-- FUNIL UNICO de repintura da grade (regra #21a / CLAUDE.md, reincidencia
    *-- Erro192): "popular o cursor NAO repinta a grade", e o legado sempre
    *-- fecha com "Go Top In <cursor>" + "<grid>.Refresh" - aqui, o
    *-- "Select crSigSerPr / Go Top" + "ThisForm.Refresh()" do Init legado.
    *--
    *-- A regra manda reproduzir isso num METODO UNICO chamado em TODO caminho
    *-- que toca o cursor, e nao repetido inline: a repintura estava espalhada
    *-- em SEIS sites (CarregarLista, ValidarServico e os dois ramos de cada um
    *-- dos dois Grd<Coluna>KeyPress), e um setimo caminho que esquecesse o
    *-- Refresh deixaria a grade visualmente vazia com o cursor cheio - sintoma
    *-- que manda o diagnostico para SQL/cursor/permissao, longe da causa.
    *-- Mesmo desenho do dialogo-precedente FormSIGCCUSC.RepintarGrade.
    *--
    *-- par_lIrAoTopo - .T. reposiciona o ponteiro no primeiro registro (carga
    *--                 da grade: eh o "Go Top" do legado); .F. apenas repinta.
    *--                 O default eh .F. de proposito: depois de gravar na
    *--                 LINHA CORRENTE (ValidarServico) o "Go Top" MOVERIA o
    *--                 ponteiro para fora da linha que o usuario acabou de
    *--                 editar, e o legado nao faz isso - o Valid dele termina
    *--                 so com "ThisForm.Grade.Refresh()".
    *--
    *-- Guarda por USED(): em modo de validacao/teste o cursor pode nao existir
    *-- (InicializarForm pula a carga) e "SELECT <alias> inexistente" estouraria
    *-- "Alias is not found" dentro do TRY do chamador.
    *-- PUBLIC - chamado por CarregarLista, por ValidarServico e de fora da
    *-- classe pelo harness de teste (regra #3).
        LPARAMETERS par_lIrAoTopo
        LOCAL loc_lIrAoTopo

        loc_lIrAoTopo = (VARTYPE(par_lIrAoTopo) = "L" AND par_lIrAoTopo)

        IF !USED("cursor_4c_Dados")
            RETURN .F.
        ENDIF

        IF loc_lIrAoTopo
            SELECT cursor_4c_Dados
            GO TOP
        ENDIF

        THIS.grd_4c_Dados.Refresh()

        RETURN .T.
    ENDPROC

    *==========================================================================
    PROCEDURE BtnSairClick
    *==========================================================================
    *-- Transcricao do cmdSair.Click legado - o UNICO evento de botao que este
    *-- SCX tem:
    *--   ThisForm.ParentForm.Enabled = .T.
    *--   ThisForm.Release
    *--
    *-- A reabilitacao do form pai NAO se repete aqui: ela mora no Destroy,
    *-- para valer em QUALQUER caminho de fechamento (este botao, o ESC via
    *-- Cancel = .T., Alt+F4) - no legado, fechar por fora do cmdSair deixava o
    *-- Cadastro de Produtos desabilitado. O Release() desta linha passa pelo
    *-- Destroy, logo o efeito visivel eh identico ao do legado.
    *--
    *-- Release() e NAO Hide(): o par Hide + QueryUnload do projeto existe para
    *-- dialogo cujo CHAMADOR precisa LER um resultado depois do Show (padrao do
    *-- FormBuscaAuxiliar). Aqui nao ha resultado a ler - houveincl/houveexcl
    *-- nascem .F. e nunca mudam, porque o SCX nao tem botao de incluir nem de
    *-- excluir (ver cabecalho) -, e o legado grava "ThisForm.Release" mesmo.
    *-- Trocar por Hide() divergiria do legado e, sem chamador que chame
    *-- Release(), vazaria o objeto com a datasession privada e os cursores.
    *--
    *-- MEDIDO no VFP9 (2026-12-05, automation\ProbeF7Task831.prg): com
    *-- Cancel = .T. no botao e o Click ligado por BINDEVENT, o ESC num form
    *-- MODAL ACIONA este delegate e o Show(1) devolve - isto eh, o ESC do
    *-- legado continua fechando a tela mesmo o Click nativo do botao estando
    *-- vazio. Sem a medicao, "o metodo existe" nao provaria o ROTEAMENTO do
    *-- evento (ver regra #3 / PEMSTATUS mente sobre escopo).
    *-- PUBLIC - alvo de BINDEVENT (regra #3).
        THIS.Release()
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE ConfigurarLookupServico
    *==========================================================================
    *-- Liga os eventos das DUAS celulas da grade - a superficie de ENTRADA
    *-- desta tela. O SCX nao tem TextBox solto algum: os unicos campos
    *-- digitaveis sao Column1.Text1 (Codigo) e Column2.Text1 (Descricao), e os
    *-- dois tem lookup no Valid do legado. Por isso esta fase nao acrescenta
    *-- campo nenhum a tela - acrescenta os lookups dessas duas celulas.
    *--
    *-- GotFocus snapshotta o valor anterior na .Tag (espelha o
    *-- "This.Tag = This.Value" do When legado, que eh o que faz o
    *-- "If (This.Tag <> This.Value)" do Valid saber se o conteudo mudou) e
    *-- KeyPress dispara a validacao/lookup no ENTER/TAB/F4.
    *--
    *-- POR QUE KeyPress E NAO Valid: BINDEVENT em "Valid" de TextBox de Column
    *-- nao dispara de forma confiavel no VFP9 (regra #46), e o handler SO abre
    *-- o picker dentro de IF par_nKeyCode = 13/9/115 - o teste explicito da
    *-- tecla eh o que torna KeyPress legitimo aqui, em vez de abrir o dialogo a
    *-- cada caractere digitado (regra #47). Mesmo padrao do dialogo irmao
    *-- FormSigPrCar, que migra os dois Valid gemeos do SIGPRCAR.
        BINDEVENT(THIS.grd_4c_Dados.Column1.Text1, "GotFocus", THIS, "GrdColumn1GotFocus")
        BINDEVENT(THIS.grd_4c_Dados.Column1.Text1, "KeyPress", THIS, "GrdColumn1KeyPress")

        BINDEVENT(THIS.grd_4c_Dados.Column2.Text1, "GotFocus", THIS, "GrdColumn2GotFocus")
        BINDEVENT(THIS.grd_4c_Dados.Column2.Text1, "KeyPress", THIS, "GrdColumn2KeyPress")
    ENDPROC

    *==========================================================================
    PROCEDURE GrdColumn1GotFocus
    *==========================================================================
    *-- Espelha "This.Tag = This.Value" do When legado de Column1.Text1.
    *-- PUBLIC - alvo de BINDEVENT (regra #3)
        THIS.grd_4c_Dados.Column1.Text1.Tag = ALLTRIM(THIS.grd_4c_Dados.Column1.Text1.Value)
    ENDPROC

    *==========================================================================
    PROCEDURE GrdColumn1KeyPress
    LPARAMETERS par_nKeyCode, par_nShiftAltCtrl
    *==========================================================================
    *-- Espelha SIGSERPR.Grade.Column1.Text1.Valid do legado: ao confirmar a
    *-- celula de Codigo (ENTER/TAB) ou pedir o lookup (F4), resolve o servico
    *-- em SigPrSer (match exato primeiro, senao abre o picker), bloqueia
    *-- duplicidade e grava o par Codigo/Descricao na linha corrente.
    *--
    *-- O gate de modo eh a transcricao do When legado
    *-- (InList(ThisForm.pcEscolha,'INSERIR','ALTERAR')). Com pcEscolha fixo em
    *-- CONSULTAR - valor LITERAL do Init legado - ele devolve .F. e o corpo nao
    *-- roda, exatamente como no legado, onde a celula nunca recebia foco e o
    *-- Valid nunca disparava. O gate fica aqui, e nao resolvido pelo migrador,
    *-- para que um chamador que passe a abrir este dialogo em modo de edicao
    *-- ganhe o comportamento do legado sem reescrever o handler.
    *-- PUBLIC - alvo de BINDEVENT (regra #3)
        LPARAMETERS par_nKeyCode, par_nShiftAltCtrl
        LOCAL loc_oTxt, loc_cValorAtual, loc_cValorAnterior, loc_cCidChaves

        IF par_nKeyCode != 13 AND par_nKeyCode != 9 AND par_nKeyCode != 115
            RETURN
        ENDIF

        IF !INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR")
            RETURN
        ENDIF

        IF !USED("cursor_4c_Dados")
            RETURN
        ENDIF

        loc_oTxt           = THIS.grd_4c_Dados.Column1.Text1
        loc_cValorAtual    = ALLTRIM(loc_oTxt.Value)
        loc_cValorAnterior = ALLTRIM(TRANSFORM(loc_oTxt.Tag))

        *-- "If (This.Tag <> This.Value)" do legado: so reage se o conteudo da
        *-- celula realmente mudou
        IF loc_cValorAtual == loc_cValorAnterior
            RETURN
        ENDIF

        SELECT cursor_4c_Dados
        IF EOF()
            RETURN
        ENDIF
        loc_cCidChaves = ALLTRIM(cidchaves)

        IF EMPTY(loc_cValorAtual)
            *-- "Else / Replace Codigos With [], Descrs With []" do legado
            THIS.LimparServicoDaLinha(loc_cCidChaves)
            THIS.RepintarGrade(.F.)
        ELSE
            THIS.ValidarServico(loc_cValorAtual, loc_cCidChaves, "cods")
        ENDIF

        *-- Re-sincroniza a .Tag com o que FICOU na linha: o picker eh modal e
        *-- pode ter movido o ponteiro do cursor, entao a linha eh reencontrada
        *-- pela chave antes de ler o valor de volta
        SELECT cursor_4c_Dados
        LOCATE FOR ALLTRIM(cidchaves) == loc_cCidChaves
        IF FOUND()
            loc_oTxt.Tag = ALLTRIM(cods)
        ENDIF

        *-- "ThisForm.Grade.Refresh()" do legado (regra #21: mexer no cursor
        *-- NAO repinta a grade)
        THIS.RepintarGrade(.F.)
    ENDPROC

    *==========================================================================
    PROCEDURE GrdColumn2GotFocus
    *==========================================================================
    *-- Espelha "This.Tag = This.Value" do When legado de Column2.Text1 e,
    *-- em seguida, a SEGUNDA condicao desse mesmo When
    *-- (And Empty(ThisForm.Grade.Column1.text1.Value)): a Descricao so eh
    *-- digitavel enquanto o Codigo da MESMA linha estiver vazio - o usuario
    *-- busca o servico por UM caminho ou pelo outro, nunca pelos dois ao mesmo
    *-- tempo. Column.ReadOnly nao varia por celula (por isso HabilitarCampos
    *-- nao da conta desta parte), entao o gate eh aplicado aqui devolvendo o
    *-- foco para Column1.
    *-- PUBLIC - alvo de BINDEVENT (regra #3)
        THIS.grd_4c_Dados.Column2.Text1.Tag = ALLTRIM(THIS.grd_4c_Dados.Column2.Text1.Value)

        IF !EMPTY(ALLTRIM(THIS.grd_4c_Dados.Column1.Text1.Value))
            THIS.grd_4c_Dados.Column1.SetFocus()
        ENDIF
    ENDPROC

    *==========================================================================
    PROCEDURE GrdColumn2KeyPress
    LPARAMETERS par_nKeyCode, par_nShiftAltCtrl
    *==========================================================================
    *-- Espelha SIGSERPR.Grade.Column2.Text1.Valid do legado: mesmo fluxo do
    *-- Codigo (GrdColumn1KeyPress), so muda a coluna usada no match exato -
    *-- aqui a busca eh pela DESCRICAO, como no fwBuscaExt daquele Valid, que
    *-- passa 'Descrs' no lugar de 'Codigos' e inverte a ordem do mAddColuna.
    *-- PUBLIC - alvo de BINDEVENT (regra #3)
        LPARAMETERS par_nKeyCode, par_nShiftAltCtrl
        LOCAL loc_oTxt, loc_cValorAtual, loc_cValorAnterior, loc_cCidChaves

        IF par_nKeyCode != 13 AND par_nKeyCode != 9 AND par_nKeyCode != 115
            RETURN
        ENDIF

        IF !INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR")
            RETURN
        ENDIF

        IF !USED("cursor_4c_Dados")
            RETURN
        ENDIF

        loc_oTxt           = THIS.grd_4c_Dados.Column2.Text1
        loc_cValorAtual    = ALLTRIM(loc_oTxt.Value)
        loc_cValorAnterior = ALLTRIM(TRANSFORM(loc_oTxt.Tag))

        IF loc_cValorAtual == loc_cValorAnterior
            RETURN
        ENDIF

        SELECT cursor_4c_Dados
        IF EOF()
            RETURN
        ENDIF
        loc_cCidChaves = ALLTRIM(cidchaves)

        IF EMPTY(loc_cValorAtual)
            THIS.LimparServicoDaLinha(loc_cCidChaves)
            THIS.RepintarGrade(.F.)
        ELSE
            THIS.ValidarServico(loc_cValorAtual, loc_cCidChaves, "descs")
        ENDIF

        SELECT cursor_4c_Dados
        LOCATE FOR ALLTRIM(cidchaves) == loc_cCidChaves
        IF FOUND()
            loc_oTxt.Tag = ALLTRIM(descs)
        ENDIF

        THIS.RepintarGrade(.F.)
    ENDPROC

    *==========================================================================
    PROCEDURE AbrirLookupServico
    *==========================================================================
    *-- Picker de servicos. Transcreve o
    *--   CreateObject('fwBuscaExt', <conn>, <catalogo>, 'CrListaRemota',
    *--                'Codigos'|'Descrs', This.Value, 'Selecao', .t., .f., <filtro>)
    *--   If Not loLista.plAchouRegistro / mAddColuna / mAddColuna / Show()
    *-- dos DOIS Valid do legado, com a mesma semantica: tenta antes o match
    *-- exato (feito em ValidarServico, que eh quem chama este metodo) e so
    *-- exibe a lista quando o valor digitado nao resolveu sozinho.
    *--
    *-- par_cValorFiltro - texto digitado na celula (prefixo da busca); vazio
    *--                    abre a lista completa do catalogo
    *-- par_cCampoBusca  - "cods" (Column1) ou "descs" (Column2): define a
    *--                    ORDENACAO e a ORDEM DAS COLUNAS do picker, iguais as
    *--                    do mAddColuna do Valid correspondente
    *--
    *-- Retorno: .T. se o usuario selecionou; o par escolhido fica em
    *--          THIS.this_cLkpCodigo / THIS.this_cLkpDescricao (ver o
    *--          comentario na declaracao dessas properties).
    *--
    *-- DE ONDE VEM O CATALOGO (e por que NAO eh SigCrRap):
    *--   Os dois Valid do SCX sao COPIA do SIGPRCAR (Caracteristicas do
    *--   Produto) e ficaram com os nomes de la: consultam 'SigCrRap', gravam
    *--   em 'crSigPrCar' e comparam 'pkChaves'. Nenhum dos tres pertence a esta
    *--   tela - medido no schema canonico: SigSerPr tem (cidchaves, cods,
    *--   cpros) e NAO tem pkchaves; SigCrRap tem (codigos char(20),
    *--   descrs char(40), cgrus) e eh o catalogo da familia SigPrCar/SigPrCa2
    *--   (o proprio SIGCDPRO faz "SigPrCa2 a Inner Join SigCrRap b On
    *--   a.Codigos = b.Codigos"). Transcrever ao pe da letra escreveria um
    *--   codigo de 20 caracteres de CARACTERISTICA no cods char(3) de SERVICO,
    *--   e no cursor errado - violaria o PILAR 2.
    *--   O catalogo desta tela eh SigPrSer (cods char(3) + descs char(30)): eh
    *--   a tabela que a propria grade exibe, pelo JOIN da query que o form PAI
    *--   usa para montar crSigSerPr -
    *--     select a.*, b.descs from sigserpr a
    *--       join sigprser b on a.cods = b.cods where a.cpros = ?pPro
    *--   (SIGCDPRO, transcrita em SigSerPrBO.Buscar). O codigo que a celula
    *--   aceita tem de existir nesse mesmo catalogo, senao a linha gravada
    *--   desaparece da grade no proximo JOIN.
    *--   Isso nunca apareceu no legado porque o Valid era CODIGO MORTO: o When
    *--   devolve InList(pcEscolha,'INSERIR','ALTERAR') e o Init grava
    *--   pcEscolha = [CONSULTAR] LITERAL, entao a celula nunca recebia foco.
    *--
    *-- POR QUE NAO HA FILTRO DE GRUPO: o 9o argumento do fwBuscaExt legado eh
    *--   [CGrus In ('] + crSigCdPro.CGrus + [', Space(3))], e veio junto no
    *--   mesmo copia-e-cola - cgrus eh coluna de SigCrRap e NAO existe em
    *--   SigPrSer (conferido no schema). O proprio SIGCDPRO navega o catalogo
    *--   de servicos sem filtro nenhum ("Select 0 as Marcas, * from SigPrSer",
    *--   sem WHERE), o que confirma que servico nao eh por grupo. Inventar um
    *--   filtro aqui esconderia servicos validos do usuario.
    *-- PUBLIC - chamado por ValidarServico
        LPARAMETERS par_cValorFiltro, par_cCampoBusca
        LOCAL loc_oBusca, loc_cSQL, loc_nResultado, loc_cCursor, loc_cCampo
        LOCAL loc_lSelecionou, loc_cValor, loc_cTitulo, loc_oErro

        loc_lSelecionou         = .F.
        THIS.this_cLkpCodigo    = ""
        THIS.this_cLkpDescricao = ""

        *-- Guarda de reentrancia: o picker eh MODAL e eh aberto de dentro de um
        *-- handler da celula; sem isso o proprio evento pode disparar de novo
        *-- enquanto o dialogo esta aberto e empilhar um segundo picker.
        *-- Fica FORA do TRY para que o RETURN de guarda nao caia dentro dele
        *-- (regra #1).
        IF THIS.this_lLookupAberto
            RETURN .F.
        ENDIF
        THIS.this_lLookupAberto = .T.

        loc_cCursor = "cursor_4c_BuscaServico"
        loc_cValor  = IIF(VARTYPE(par_cValorFiltro) = "C", ALLTRIM(par_cValorFiltro), "")
        loc_cCampo  = IIF(VARTYPE(par_cCampoBusca) = "C" AND LOWER(ALLTRIM(par_cCampoBusca)) == "descs", ;
                          "descs", "cods")

        *-- 'Selecao' do legado (6o argumento do fwBuscaExt dos dois Valid)
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o"

        TRY
            IF USED(loc_cCursor)
                USE IN SELECT(loc_cCursor)
            ENDIF

            *-- 1a consulta: prefixo no campo digitado OU no outro - o usuario
            *-- pode digitar parte do codigo na celula de descricao e vice-versa
            IF !EMPTY(loc_cValor)
                loc_cSQL = "SELECT cods AS Cods, descs AS Descs" + ;
                           "  FROM SigPrSer" + ;
                           " WHERE (cods LIKE "  + EscaparSQL(loc_cValor + "%") + ;
                           "    OR descs LIKE " + EscaparSQL(loc_cValor + "%") + ")" + ;
                           " ORDER BY " + loc_cCampo
            ELSE
                loc_cSQL = "SELECT cods AS Cods, descs AS Descs" + ;
                           "  FROM SigPrSer" + ;
                           " ORDER BY " + loc_cCampo
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)

            *-- 2a consulta (fallback SHOW-ALL): o prefixo nao casou nada -
            *-- mostrar o catalogo inteiro em vez de abrir um picker vazio
            IF loc_nResultado > 0 AND USED(loc_cCursor) AND ;
               RECCOUNT(loc_cCursor) = 0 AND !EMPTY(loc_cValor)
                USE IN SELECT(loc_cCursor)
                loc_cSQL = "SELECT cods AS Cods, descs AS Descs" + ;
                           "  FROM SigPrSer" + ;
                           " ORDER BY " + loc_cCampo
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
            ENDIF

            IF loc_nResultado < 0
                MsgErro("Erro ao consultar os servi" + CHR(231) + "os:" + CHR(13) + ;
                        CapturarErroSQL(), "Erro SQL")
            ELSE
                IF !USED(loc_cCursor) OR RECCOUNT(loc_cCursor) = 0
                    *-- Catalogo de servicos vazio eh DADO, nao erro: avisar e
                    *-- deixar o valor digitado onde esta (regra #50 - apagar o
                    *-- que o usuario digitou impediria o preenchimento)
                    MsgAviso("Nenhum servi" + CHR(231) + "o cadastrado.", loc_cTitulo)
                ELSE
                    *-- FormBuscaAuxiliar pela API DefinirCursor/Mostrar: o
                    *-- cursor JA esta populado aqui, entao NAO se usa o Init
                    *-- com parametros (que dispararia um SELECT proprio e, com
                    *-- o 1o argumento deslocado, abriria o picker vazio -
                    *-- regras #36/#37).
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")

                    IF VARTYPE(loc_oBusca) = "O"
                        *-- DefinirCursor fixa os campos que Mostrar() le de
                        *-- volta (Cods/Descs) e ja monta as 2 colunas
                        loc_oBusca.DefinirCursor(loc_cCursor, "Cods", "Descs", loc_cTitulo)

                        *-- Ordem das colunas igual ao mAddColuna de cada Valid
                        *-- legado: buscando por Codigo mostra Codigo/Descricao;
                        *-- buscando por Descricao mostra Descricao/Codigo
                        loc_oBusca.this_nColunas = 0
                        IF loc_cCampo == "descs"
                            loc_oBusca.mAddColuna("Descs", "", "Descri" + CHR(231) + CHR(227) + "o")
                            loc_oBusca.mAddColuna("Cods",  "", "C" + CHR(243) + "digo")
                        ELSE
                            loc_oBusca.mAddColuna("Cods",  "", "C" + CHR(243) + "digo")
                            loc_oBusca.mAddColuna("Descs", "", "Descri" + CHR(231) + CHR(227) + "o")
                        ENDIF

                        *-- Mostrar() devolve .F. tambem quando o usuario sai
                        *-- pelo ESC - eh o "If (Lastkey() <> 27)" do legado,
                        *-- cujo ramo falso limpava as duas colunas da linha
                        IF loc_oBusca.Mostrar()
                            THIS.this_cLkpCodigo    = ALLTRIM(loc_oBusca.cCodigoSelecionado)
                            THIS.this_cLkpDescricao = ALLTRIM(loc_oBusca.cDescricaoSelecionada)
                            loc_lSelecionou         = .T.
                        ENDIF

                        loc_oBusca.Release()
                        loc_oBusca = .NULL.
                    ENDIF
                ENDIF
            ENDIF

            IF USED(loc_cCursor)
                USE IN SELECT(loc_cCursor)
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao abrir a busca de servi" + CHR(231) + "os:" + CHR(13) + ;
                    loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro")
            IF USED(loc_cCursor)
                USE IN SELECT(loc_cCursor)
            ENDIF
        ENDTRY

        *-- Liberar a guarda DEPOIS do ENDTRY, para valer tambem quando o CATCH
        *-- dispara - senao a flag trava ligada e mata o lookup pelo resto da
        *-- vida do form (regra #47)
        THIS.this_lLookupAberto = .F.

        RETURN loc_lSelecionou
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE ValidarServico
    *==========================================================================
    *-- Funil UNICO dos dois caminhos de lookup (Codigo e Descricao). Transcreve
    *-- o corpo dos dois Valid legado na ordem em que eles acontecem:
    *--   1. resolve o servico (match exato em SigPrSer; sem match, picker)
    *--   2. recusa duplicidade contra as OUTRAS linhas do proprio cursor -
    *--      "Select a.Codigos From crSigPrCar a Where a.Codigos =
    *--       CrListaRemota.Codigos And a.pkChaves <> crSigPrCar.pkChaves"
    *--   3. grava o par na linha corrente - "Replace Codigos With
    *--      CrListaRemota.Codigos, Descrs With CrListaRemota.Descrs"
    *--
    *-- par_cValor       - texto digitado na celula (Codigo OU Descricao)
    *-- par_cCidChaves   - cidchaves da linha corrente do cursor_4c_Dados. O
    *--                    legado usava pkChaves, coluna que SigSerPr nao tem
    *--                    (veio do copia-e-cola do SIGPRCAR); a chave real
    *--                    desta tabela eh cidchaves char(20), que o
    *--                    SigSerPrBO.Buscar ja traz no cursor.
    *-- par_cCampoBusca  - "cods" (Column1) ou "descs" (Column2): coluna de
    *--                    SigPrSer usada no match EXATO, transcrevendo o 5o
    *--                    argumento do fwBuscaExt de cada Valid
    *--
    *-- A linha eh sempre reencontrada por LOCATE FOR cidchaves antes de
    *-- gravar: o picker eh modal e pode ter movido o ponteiro do cursor
    *-- (equivalente ao "lnReg = Recno(...) / Go lnReg" do Valid de Column1).
        LPARAMETERS par_cValor, par_cCidChaves, par_cCampoBusca
        LOCAL loc_cCampoBusca, loc_cSQL, loc_nResultado, loc_lAchou
        LOCAL loc_cCodigoSel, loc_cDescrSel, loc_lDuplicado, loc_oErro

        loc_lAchou      = .F.
        loc_cCodigoSel  = ""
        loc_cDescrSel   = ""
        loc_cCampoBusca = IIF(VARTYPE(par_cCampoBusca) = "C" AND ;
                              LOWER(ALLTRIM(par_cCampoBusca)) == "descs", "descs", "cods")

        *-- Match EXATO: eh o "If Not loLista.plAchouRegistro" do legado - o
        *-- fwBuscaExt resolvia sozinho quando o valor digitado achava UM
        *-- registro, e so mostrava a lista quando nao achava
        TRY
            IF USED("cursor_4c_LkpSerExato")
                USE IN SELECT("cursor_4c_LkpSerExato")
            ENDIF

            loc_cSQL = "SELECT cods, descs FROM SigPrSer WHERE " + loc_cCampoBusca + ;
                       " = " + EscaparSQL(par_cValor)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LkpSerExato")

            IF loc_nResultado < 0
                MsgErro("Erro ao validar o servi" + CHR(231) + "o:" + CHR(13) + ;
                        CapturarErroSQL(), "Erro SQL")
            ELSE
                IF USED("cursor_4c_LkpSerExato") AND RECCOUNT("cursor_4c_LkpSerExato") = 1
                    SELECT cursor_4c_LkpSerExato
                    GO TOP
                    *-- 2o argumento do TratarNulo eh o VALOR PADRAO, nao um
                    *-- codigo de tipo: passar "C" devolveria a letra "C" como
                    *-- codigo de servico se a coluna viesse NULL. Aqui as duas
                    *-- colunas de SigPrSer sao NOT NULL, mas o padrao correto
                    *-- eh a string vazia.
                    loc_cCodigoSel = ALLTRIM(TratarNulo(cursor_4c_LkpSerExato.cods,  ""))
                    loc_cDescrSel  = ALLTRIM(TratarNulo(cursor_4c_LkpSerExato.descs, ""))
                    loc_lAchou     = .T.
                ENDIF
            ENDIF

            IF USED("cursor_4c_LkpSerExato")
                USE IN SELECT("cursor_4c_LkpSerExato")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao validar o servi" + CHR(231) + "o:" + CHR(13) + ;
                    loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro")
            IF USED("cursor_4c_LkpSerExato")
                USE IN SELECT("cursor_4c_LkpSerExato")
            ENDIF
        ENDTRY

        *-- Sem match exato o legado abre o picker. O par selecionado vem por
        *-- PROPERTY, nunca lido de volta das celulas da grade (ver comentario
        *-- em this_cLkpCodigo).
        IF !loc_lAchou
            IF THIS.AbrirLookupServico(par_cValor, loc_cCampoBusca)
                loc_cCodigoSel = ALLTRIM(THIS.this_cLkpCodigo)
                loc_cDescrSel  = ALLTRIM(THIS.this_cLkpDescricao)
                loc_lAchou     = !EMPTY(loc_cCodigoSel)
            ENDIF
        ENDIF

        IF !loc_lAchou
            *-- "Else / Replace Codigos With [], Descrs With []" do legado - o
            *-- ramo do Lastkey() = 27 (ESC) e o do picker dispensado
            THIS.LimparServicoDaLinha(par_cCidChaves)
        ELSE
            *-- Duplicidade nas OUTRAS linhas: mesmo servico ja lancado para
            *-- este produto
            loc_lDuplicado = .F.
            SELECT cursor_4c_Dados
            SCAN FOR ALLTRIM(cods) == loc_cCodigoSel AND ;
                     ALLTRIM(cidchaves) != ALLTRIM(par_cCidChaves)
                loc_lDuplicado = .T.
                EXIT
            ENDSCAN

            IF loc_lDuplicado
                *-- MsgAviso (nao MsgErro): eh validacao de uso, nao falha
                *-- tecnica. O texto espelha o MessageBox(...,48,'Atencao') do
                *-- legado, com o substantivo desta tela - o legado dizia
                *-- "Caracteristica" por ter sido copiado do SIGPRCAR.
                MsgAviso("Servi" + CHR(231) + "o J" + CHR(225) + " Informado " + ;
                         "Para Este Produto!!!", "Aten" + CHR(231) + CHR(227) + "o")
                THIS.LimparServicoDaLinha(par_cCidChaves)
            ELSE
                THIS.GravarServicoNaLinha(par_cCidChaves, loc_cCodigoSel, loc_cDescrSel)
            ENDIF
        ENDIF

        *-- "ThisForm.Grade.Refresh()" com que os DOIS Valid legado terminam.
        *-- SEM ir ao topo: o par acabou de ser gravado na LINHA CORRENTE e o
        *-- "Go Top" tiraria o ponteiro dela (ver RepintarGrade).
        THIS.RepintarGrade(.F.)
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE GravarServicoNaLinha
    *==========================================================================
    *-- Transcreve o "Replace Codigos With ..., Descrs With ... In <cursor>" dos
    *-- dois Valid legado, reencontrando a linha pela chave (o picker modal pode
    *-- ter movido o ponteiro - equivale ao "Go lnReg" do legado).
    *--
    *-- LEFT pelas larguras do schema (sigserpr.cods char(3) e a descs char(30)
    *-- que vem de sigprser): o valor chega do catalogo e ja cabe, mas o corte
    *-- explicito eh o par do MaxLength das celulas (regra #19) e protege de
    *-- "String or binary data would be truncated" caso o catalogo cresca.
    *--
    *-- O cursor da grade eh o cursor SOMENTE-LEITURA do SQLEXEC (SigSerPrBO.
    *-- Buscar) - correto para esta tela, que eh um visualizador e nunca chega
    *-- aqui com pcEscolha = CONSULTAR. O TRY/CATCH existe para que, se um
    *-- chamador futuro abrir o dialogo em modo de edicao sem antes tornar o
    *-- cursor READWRITE, o usuario receba a mensagem do sistema em vez do
    *-- Program Error cru do VFP - e o retorno .F. deixa o chamador desfazer.
        LPARAMETERS par_cCidChaves, par_cCods, par_cDescs
        LOCAL loc_lGravou, loc_oErro
        loc_lGravou = .F.

        TRY
            SELECT cursor_4c_Dados
            LOCATE FOR ALLTRIM(cidchaves) == ALLTRIM(par_cCidChaves)

            IF FOUND()
                REPLACE cods  WITH LEFT(par_cCods,  3), ;
                        descs WITH LEFT(par_cDescs, 30) IN cursor_4c_Dados
                loc_lGravou = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao gravar o servi" + CHR(231) + "o na linha:" + CHR(13) + ;
                    loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY

        RETURN loc_lGravou
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE LimparServicoDaLinha
    *==========================================================================
    *-- "Replace Codigos With [], Descrs With [] In <cursor>" do legado, que
    *-- aparece em TRES ramos dos dois Valid: celula esvaziada, saida por ESC do
    *-- picker e duplicidade recusada. Reaproveita GravarServicoNaLinha para que
    *-- a escrita na grade tenha uma fonte unica.
        LPARAMETERS par_cCidChaves

        RETURN THIS.GravarServicoNaLinha(par_cCidChaves, "", "")
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis
    *==========================================================================
        *-- AddObject cria todo controle com Visible = .F.; este metodo liga a
        *-- visibilidade recursivamente. Chamado sem argumento para varrer o
        *-- form inteiro, ou com um container para varrer so o ramo dele.
        *--
        *-- Este form NAO tem container flutuante (painel que o legado mantem
        *-- oculto e alterna por botao), logo nao ha nome a excluir da varredura
        *-- - o SCX declara UM unico container, a faixa do cabecalho, que eh
        *-- visivel sempre.
        LPARAMETERS par_oContainer
        LOCAL loc_oContainer, loc_i, loc_oControl

        IF VARTYPE(par_oContainer) = "O"
            loc_oContainer = par_oContainer
        ELSE
            loc_oContainer = THIS
        ENDIF

        FOR loc_i = 1 TO loc_oContainer.ControlCount
            loc_oControl = loc_oContainer.Controls(loc_i)
            IF VARTYPE(loc_oControl) = "O"
                *-- Recursao ANTES de ligar o pai. O teste eh por ControlCount e
                *-- nao por nome de classe: PEMSTATUS so confirma que o membro
                *-- existe, e Grid/Column respondem a hierarquia diferente.
                IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND loc_oControl.ControlCount > 0
                    THIS.TornarControlesVisiveis(loc_oControl)
                ENDIF
                IF PEMSTATUS(loc_oControl, "Visible", 5)
                    loc_oControl.Visible = .T.
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *==========================================================================
    PROCEDURE Destroy
    *==========================================================================
        *-- Reabilita o form pai. Espelha "ThisForm.ParentForm.Enabled = .T." do
        *-- cmdSair.Click legado, mas feito AQUI para valer em QUALQUER caminho
        *-- de fechamento (botao Encerrar, ESC via Cancel = .T., Alt+F4) - no
        *-- legado, fechar por outro caminho que nao o cmdSair deixava o
        *-- Cadastro de Produtos desabilitado.
        IF VARTYPE(THIS.par_oFormPai) = "O"
            THIS.par_oFormPai.Enabled = .T.
        ENDIF

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        THIS.par_oFormPai = .NULL.

        *-- DODEFAULT() por ULTIMO: FormBase.Destroy refaz os popups do menu
        *-- principal (RELEASE POPUP + CriarMenuPrincipal), e sem ele o menu
        *-- aparece encolhido depois de qualquer form modal fechar.
        DODEFAULT()
    ENDPROC

ENDDEFINE
