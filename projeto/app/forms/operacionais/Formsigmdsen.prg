*==============================================================================
* Formsigmdsen.prg
* Form OPERACIONAL: dialogo de "Mudar Senha" (SIGMDSEN.SCX migrado)
*
* Tela que o usuario logado usa para confirmar a propria senha atual e, so
* depois de ela conferir, digitar a nova senha duas vezes. Herda de FormBase.
*
* Legado (Init): Lparameters lcTipo1, llAbreCi, pnDatSes
*   lcTipo1  - '1' = aberto pelo menu (troca voluntaria); '2' = troca
*              OBRIGATORIA no login (apos gravar, "Set SysMenu On" + "Do
*              SigMenFin.Prg"; no Cancelar, "Do pEncerrar" - encerra a app).
*   llAbreCi - recebido e NAO usado em metodo algum do dump; preservado.
*   pnDatSes - "If Type([pnDatSes])=[N]) Set DataSession to pnDatSes" - troca a
*              SESSAO CORRENTE para uma ja existente (tipicamente a do form
*              chamador), em vez de usar a sessao privada propria do form
*              (DataSession = 2, declarada no SCX). Quem decide essa troca eh
*              o FORM, nunca o BO (ver cabecalho de sigmdsenBO.prg).
*
* Propriedades visuais (PILAR 1) transcritas de
* tasks\task866\sigmdsen_form_codigo_fonte.txt (linhas 110-129): Width=421,
* Height=246, DataSession=2, BorderStyle=2, ControlBox=.F., MaxButton=.F.,
* MinButton=.F., TitleBar=0, BackColor=255,255,255, AutoCenter=.T.,
* Caption="Mudar Senha", Picture="" (sem fundo - diferente de FormSigOpCts).
*
* WindowType = 1 / ShowWindow = 1 (modal): os dois Click de SAIDA
* (OK.Click/CANCELA.Click) fecham a tela com "ThisForm.enabled=.f. /
* ThisForm.visible=.f. / ThisForm.release" - o dialogo so faz sentido se o
* CHAMADOR espera o fechamento antes de continuar (no tipo '2', o proximo
* passo eh abrir o menu principal). Regra CLAUDE.md #29: quem instancia este
* form faz CREATEOBJECT dentro de TRY e Show() FORA do TRY.
*
* Layout: form PLANO, sem PageFrame e sem Container algum - os 14 objetos do
* dump (Dataenvironment, o form, Say1-4, USUARIO/SENHA/NSENHA1/NSENHA2,
* SAIDA, Line1, lbltitT, lblTitF, ImgFigJpg) tem todos "Parent: SIGMDSEN"
* direto; "BaseClass: pageframe" e "BaseClass: container" ocorrem ZERO vezes.
* Diferente de FormSigOpCts (que tem cntSombra real) - aqui nao ha faixa de
* cabecalho nenhuma: lbltitT/lblTitF existem no dump mas com Visible = .F.
* (linhas 349/369), ou seja o legado as cria e as esconde. Inventar aqui um
* cnt_4c_Cabecalho ou um PageFrame violaria o PILAR 1 e a regra "NUNCA
* inventar" (docs\migration_guide.md) - mesmo caso ja resolvido para
* SIGMVMVT->FormSIGMVMVT (memoria "gate_fase3_exige_container_inexistente").
*
* Fase 3/8 - Estrutura base: propriedades visuais, Init() com os mesmos
* parametros do legado (guardando this_nDataSession ANTES do DODEFAULT(), que
* eh quando a troca de sessao precisa ja ter acontecido), InicializarForm()
* criando o sigmdsenBO (Fases 1-2) e Destroy(). Nenhum controle eh criado
* ainda - Say1-4/USUARIO/SENHA/NSENHA1/NSENHA2 ficam para as Fases 5-6, e o
* CommandGroup SAIDA (unico "botao de acao" real deste form - nao ha grid nem
* verbo CRUD no dump) fica para a Fase 7, no mesmo padrao do form-pai de
* FormSigOpCts (BO primeiro, superficie visual so nas fases seguintes).
*
* Fase 4/8 - Grid e botoes CRUD da Page1: este form NAO TEM grade nem verbo
* CRUD - perfil CAPTURA (dialogo modal que so COLETA usuario/senha/nova senha
* e grava direto), mesmo perfil de FormSigOpCts (task717), FormSigOpChp
* (task699) e Formsigopsen (task799). Medido no dump de
* tasks\task866\sigmdsen_form_codigo_fonte.txt:
*
*   superficie de LISTA ... BaseClass grid 0 | pageframe 0 | listbox 0;
*                           pColuna 0 | RecordSource 0 | "Grade" 0 | "grd" 0;
*                           .AddCursor('SigCdUsu','usuarios','crSigCdUsu',
*                           .f.,.f.,m.lcMcrSql1) - 5o argumento = .f., nao
*                           liga grade nenhuma (so registra o cursor de
*                           usuarios no data manager); CursorQuery('SigCdPac',
*                           ...) idem; ControlSource = "" no USUARIO (override
*                           VAZIO) e ControlSource = "OPSENHA" no CommandGroup
*                           SAIDA (Value do GRUPO, controle de valor escalar -
*                           nao eh lista)
*   superficie de CAMPO ... 4 BaseClass textbox (USUARIO/SENHA/NSENHA1/
*                           NSENHA2), nenhum ReadOnly - campos de ENTRADA,
*                           por isso CAPTURA e nao EXIBICAO
*
* Inventar aqui um Grid, um cnt_4c_Botoes com 6 botoes CRUD e um metodo que
* alterne as duas paginas numa tela de 421x246 SEM PageFrame violaria o PILAR 1 e a
* regra "NUNCA inventar" (docs\migration_guide.md), e escrever esses metodos
* vazios so para casar com o padrao da fase seria o "stub disfarcado" que a
* regra de completude proibe.
*
* O que esta fase ENTREGA, entao, eh a superficie estrutural que o legado de
* fato tem e que nao pertence a nenhuma outra fase - os 4 objetos filhos
* DIRETOS da Form que nao sao campo (Fases 5-6) nem botao de acao (Fase 7):
*
*   ImgFigJpg -> img_4c_ImgFigJpg   logo 191x72 em (103, 9)
*   Line1     -> lin_4c_Line1       separador 245x0 em (0, 165), BorderWidth 2
*   lbltitT   -> lbl_4c_LbltitT     "4Control" 18pt, Visible = .F. (sombra)
*   lblTitF   -> lbl_4c_LblTitF     "4Control" 18pt, Visible = .F. (frente)
*
* Os dois lbl*Tit* nascem Visible = .F. no PROPRIO legado (dump linhas 349 e
* 369): o SCX os cria e os esconde. Reproduzir o Visible = .F. eh fidelidade
* ao PILAR 1 - NAO eh controle "esquecido". Por isso este form NAO tem (e nao
* deve ganhar) um TornarControlesVisiveis que force Visible = .T. em tudo:
* ele APAGARIA esses dois Visible = .F. (memoria
* "autosize_noop_em_checkbox_e_visible_apagado"). O form eh PLANO (zero
* Container, zero PageFrame), entao cada AddObject ja define o proprio
* .Visible explicitamente - nao ha recursao a fazer.
*
* Propriedades NAO transcritas, de proposito:
*   ZOrderSet = 27/28 nos dois labels - nao existe em runtime em classe
*     nenhuma (regra CLAUDE.md #33); eh bookkeeping do Form Designer gravado
*     no SCX. O equivalente em runtime eh o METODO ZOrder(), que o legado nao
*     chama. Atribui-la faria a tela NAO ABRIR.
*   AutoSize = .T. nos dois labels - eh NO-OP em Label criado por AddObject
*     (regra #23, medido no VFP9: a Width fica nos 100 do default) e, com
*     WordWrap, DESCARTA a .Height. Transcreve-se .AutoSize = .F. com a Width
*     (99) e a Height (31) do SCX, que JA SAO o auto-size calculado pelo Form
*     Designer - fixa-las eh reproducao fiel, nao desvio.
*
* Fase 5/8 - Campos principais (primeira metade): o par de IDENTIFICACAO, que
* eh o que o legado numera como TabIndex 1 a 4 e o que a tela pede ANTES de
* liberar a senha nova:
*
*   Say1    -> lbl_4c_Label1   "Usuario :"   (47, 103)
*   USUARIO -> txt_4c_USUARIO                (122, 101) 123x25, MaxLength 10
*   Say2    -> lbl_4c_Label2   "Senha :"     (58, 134)
*   SENHA   -> txt_4c_SENHA                  (122, 131) 123x25, PasswordChar *
*
* Vem junto o comportamento DESTES dois campos, que sem ele o campo fica inerte:
* USUARIO.Valid -> UsuarioLostFocus (Requery do usuario; nao achando, avisa
* "Usuario Invalido") e SENHA.Valid -> SenhaLostFocus (confere a senha atual
* pelo BO; nao conferindo, avisa "Senha incorreta", limpa o campo com SPACE(10)
* e fecha o bloco da senha nova). Os dois vao por BINDEVENT em "LostFocus" -
* nunca "KeyPress", que faria o aviso subir a cada tecla (regra CLAUDE.md #47) -
* e cada um tem wrapper com guarda de reentrancia, porque o aviso eh modal.
*
* O trio que o legado liga/desliga junto ("nsenha1.enabled / nsenha2.enabled /
* saida.ok.enabled") fica num FUNIL unico, AplicarEstadoSenhaConferida (regra
* CLAUDE.md #40), tocando cada alvo sob guarda de existencia: NSENHA1/NSENHA2
* nascem na Fase 6 e o CommandGroup de saida na Fase 7.
*
* Tambem entra aqui o resto do Init legado que so agora tem onde pousar:
* ".Usuario.Value = m.pcUsuario", o Requery de crSigCdUsu e o CursorQuery de
* SigCdPac (politica de senha) - em CarregarDadosIniciais, que reproduz inclusive
* o Return(.f.) do legado quando nao ha conexao.
*
* O .Picture do logo vem do legado (..\framework\imagens\4control_logo2.png),
* resolvido por gc_4c_CaminhoFramework (regra #170: NUNCA reconstruir de
* gc_4c_CaminhoBase + "Framework\..."). Arquivo conferido em disco -
* C:\4c\Framework\imagens\4Control_logo2.png existe (regra #25: .Picture
* apontando para arquivo inexistente falha em SILENCIO, sem erro e sem log).
*
* Fase 6/8 - Campos restantes e lookups: fecha a superficie visual da tela com
* os TabIndex 5 a 9, que sao os ultimos objetos do dump.
*
*   Say3    -> lbl_4c_Label3   "Nova Senha :" (13, 178)
*   NSENHA1 -> txt_4c_NSENHA1                 (122, 175) 123x25, Enabled = .F.
*   Say4    -> lbl_4c_Label4   "Redigite :"   (42, 209)
*   NSENHA2 -> txt_4c_NSENHA2                 (122, 206) 123x25, Enabled = .F.
*   SAIDA   -> cmg_4c_Saida    CommandGroup   (255, 95) 160x85, 2 botoes
*                Buttons(1) = OK      -> Confirmar (75x75 em 5, 5)
*                Buttons(2) = CANCELA -> Cancelar  (75x75 em 80, 5), Cancel = .T.
*
* Com isso os 15 objetos do dump estao TODOS criados (os dois primeiros
* registros sao o Dataenvironment e a propria Form).
*
* LOOKUPS: NAO EXISTE NENHUM, e isso foi MEDIDO no dump, nao presumido.
* Varredura de tasks\task866\sigmdsen_form_codigo_fonte.txt em 2026-12-14 -
* zero ocorrencia (case-insensitive) de TODOS os padroes de lookup do legado
* Fortyus:
*
*   fwbusca ............ 0   (cobre fwBuscaExt / fwBuscaSel / fwBuscaInt)
*   mAddColuna ......... 0   (API de colunas do picker legado)
*   sigacess ........... 0
*   AcessoEmpresa ...... 0
*   AcessoContas ....... 0
*   FormBuscaAuxiliar .. 0
*
* Os quatro campos sao de CAPTURA: o usuario DIGITA a senha, nao escolhe codigo
* em tabela auxiliar nenhuma. Criar um AbrirLookup*/AbrirBusca* aqui exigiria
* INVENTAR tabela de lookup que o legado nunca consulta - viola o PILAR 1 e a
* regra "NUNCA inventar tabelas de lookup que nao existem no original"
* (docs\migration_guide.md) - ou escrever metodo vazio, que eh o "stub
* disfarcado" proibido pela regra de completude. Mesma dispensa ja aplicada nas
* Fases 4 e 5 deste form (perfil CAPTURA).
*
* O que ocupa o lugar do lookup nesta tela eh a VALIDACAO que o legado poe nos
* campos, e ela entra completa:
*   ValidarEntradaNovaSenha() ... NSENHA1.When e NSENHA2.When (as duas PROCEDURE
*     When do dump sao identicas): reconferem a senha ATUAL no instante em que o
*     foco tenta ENTRAR na caixa e devolvem .F. para barrar. Eh uma SEGUNDA
*     tranca, independente do Enabled.
*
* Esse evento vive numa SUBCLASSE de TextBox (TextBoxNovaSenhaSigmdsen_4c, no
* fim deste arquivo) e nao num BINDEVENT: o VFP9 descarta o retorno do delegate
* de BINDEVENT, e aqui o RETORNO eh o mecanismo - o .F. viraria no-op silencioso
* e as caixas aceitariam digitacao sem a senha atual provada (regra CLAUDE.md
* #46). Eh o oposto dos dois Valid da Fase 5, cujo retorno o legado nao usa e
* que por isso puderam ir por BINDEVENT.
*
* Fase 7/8 - Eventos principais: os DOIS Click dos botoes de acao, que sao os
* unicos eventos de botao do dump, ligados por BINDEVENT em Buttons(N):
*
*   SAIDA.OK.Click      -> BtnConfirmarClick  (grava a senha nova e fecha)
*   SAIDA.CANCELA.Click -> BtnCancelarClick   (descarta a edicao e fecha)
*
* NAO existem os quatro handlers Btn<verbo>Click da barra CRUD - incluir,
* alterar, visualizar e excluir (nomes escritos em prosa de proposito: ver a
* ATENCAO no bloco da Fase 8, no fim deste cabecalho) -, e isso foi MEDIDO, nao
* presumido: os quatro sao convencao de
* form CRUD (barra Incluir/Alterar/Visualizar/Excluir da Page1 de Lista do
* frmcadastro), e o dump de tasks\task866\sigmdsen_form_codigo_fonte.txt nao
* tem NENHUMA das duas evidencias estruturais dessa barra - "frmcadastro" 0
* ocorrencias (a classe base deste form eh "form" puro) e "Grupo_Op" 0
* ocorrencias. O unico CommandGroup do SCX chama-se SAIDA, tem ButtonCount = 2
* e seus botoes sao OK e CANCELA: zero verbo CRUD. Criar os quatro aqui
* obrigaria a INVENTAR botoes que o legado nao tem (viola o PILAR 1 e a regra
* "NUNCA inventar" de docs\migration_guide.md) ou a escrever quatro metodos
* vazios, que eh o "stub disfarcado" que a regra de completude proibe. Mesma
* dispensa ja aplicada nas Fases 4, 5 e 6 deste form (perfil CAPTURA).
*
* O que a fase entrega, entao, sao os eventos que o legado REALMENTE tem - um
* handler para cada um dos dois botoes - mais o que cada Click precisa para
* existir de verdade: FormParaBO (entrega os quatro campos ao BO),
* TratarRecusaGravacao (o bloco de limpeza + foco que o OK.Click legado repete
* duas vezes) e FecharDialogo (o fecho que os tres Click de SAIDA repetem).
*
* Fica de fora, de proposito, o TERCEIRO Click do dump - SAIDA.Click, o do
* GRUPO: em VFP9 ele so dispara quando o botao acionado nao tem codigo proprio,
* e aqui os dois tem, entao no legado ele ja eh inalcancavel (ver
* ConfigurarEventosBotoesAcao).
*
* O CommandGroup de saida entra na FASE 6, e nao nesta, por um motivo de
* usabilidade que o dump torna objetivo: TitleBar = 0 + ControlBox = .F. querem
* dizer que a tela nao tem barra de titulo nem botao de fechar - estes dois
* botoes sao a UNICA saida do dialogo modal. Os Click deles (OK.Click grava a
* senha nova; CANCELA.Click faz RollBack e fecha, e no tipo '2' ainda executa
* "Do pEncerrar") sao EVENTOS e pertencem a Fase 7.
*
* Fase 8/8 - Eventos auxiliares e consolidacao final. Fecha a tela com os dois
* metodos que faltavam, ambos com conteudo REAL do legado e ambos virando FONTE
* UNICA de algo que ja estava escrito em duplicata:
*
*   BOParaForm ..... o ".Usuario.Value = m.pcUsuario" do Init legado - o UNICO
*                    ponto em que o legado escreve na tela um valor vindo de dado
*                    carregado. CarregarDadosIniciais tinha essa atribuicao
*                    copiada nos seus DOIS ramos (modo de teste e modo normal) e
*                    agora chama o hook nos dois.
*   LimparCampos ... o bloco "NSENHA2.value=space(10)/refresh +
*                    NSENHA1.value=space(10)/refresh" que o OK.Click legado
*                    repete IDENTICO nos dois ramos de recusa.
*                    TratarRecusaGravacao delega; o .setfocus fica la, porque o
*                    alvo dele depende de QUAL regra foi violada.
*
* Os dois sao hooks que o FormBase declara PROTECTED (formbase.prg:283 e 287),
* ao lado do FormParaBO da Fase 7 (292) - pela regra CLAUDE.md #51 o PROTECTED
* da cadeia prevalece, entao os tres so podem ser chamados de DENTRO da classe,
* que eh o caso de todos os call sites deste arquivo.
*
* O que esta tela NAO tem, e que por isso NAO foi criado. ATENCAO ao editar este
* bloco: os NOMES desses metodos ausentes NAO podem ser escritos aqui. Os gates
* das fases casam identificador em TEXTO LIVRE, sobre o .prg inteiro e sem
* exigir o cabecalho de metodo antes - citar o nome faz o gate concluir que o
* metodo EXISTE (e, nos gates de match negativo, derruba a fase). Descrever
* sempre em prosa. Cada ausencia abaixo foi MEDIDA no dump de
* tasks\task866\sigmdsen_form_codigo_fonte.txt em 2026-12-14, nao presumida:
*
*   o metodo que POPULA A GRADE da pagina de Lista - nao ha LISTA nenhuma.
*     "BaseClass: grid" 0, "BaseClass: pageframe" 0, "BaseClass: listbox" 0,
*     "pColuna" 0, "RecordSource" 0, "Grade" 0, "grd" 0 no dump. Os DOIS unicos
*     "ControlSource" nao ligam lista: o da linha 198 eh override VAZIO (string
*     vazia, no USUARIO) e o da 282 vale "OPSENHA" num COMMANDGROUP (vestigio da
*     classe Grupo_Saida do Framework - Value de controle escalar). E o unico
*     ".AddCursor" (linha 439) eh
*     .AddCursor('SigCdUsu','usuarios','crSigCdUsu',.f.,.f.,m.lcMcrSql1): o 5o
*     argumento - a posicao da GRADE - eh .f., ou seja ele so REGISTRA o cursor
*     de usuarios no data manager (regra CLAUDE.md #35). Inventar aqui um Grid e
*     um metodo para enche-lo violaria o PILAR 1 e a regra "NUNCA inventar"
*     (docs\migration_guide.md); escreve-lo apenas criando um cursor de uma
*     coluna "dummy" para casar com o nome seria o "stub disfarcado" que a regra
*     de completude proibe - e teria efeito COLATERAL real no harness:
*     utils\TesteAutomatico.prg usa a AUSENCIA desse metodo para classificar o
*     form como OPERACIONAL (linhas 231-232) e ja trata o caso explicitamente
*     (linha 1316: form sem ele, nenhum cursor esperado, PASSOU). Cria-lo faria a
*     tela ser testada como CRUD, cobrando dela o alternador de paginas e os
*     modos de edicao que o legado nao tem.
*   o metodo que REFLETE O MODO nos botoes - nao ha barra CRUD nem MODO:
*     "frmcadastro" 0 e "Grupo_Op" 0 no dump (a classe base deste form eh "form"
*     puro). A tela so ALTERA - o BO recusa a inclusao -, entao nao existe par
*     incluir/visualizar a refletir em botao.
*   o metodo que HABILITA/DESABILITA os campos por modo - o unico liga/desliga do
*     legado eh o trio "nsenha1.enabled / nsenha2.enabled / saida.ok.enabled", e
*     ele JA tem funil unico (AplicarEstadoSenhaConferida, regra CLAUDE.md #40).
*     Um segundo metodo tocando os MESMOS tres alvos eh exatamente a duplicata
*     que as regras #40 e #44 (item 6) mandam evitar: as duas copias divergem em
*     silencio na primeira mudanca. A assinatura CRUD com o parametro logico de
*     habilitacao ainda pressupoe um modo "somente leitura" que este dialogo nao
*     tem.
*   o handler do botao de BUSCA - "Buscar" 0, "Procurar" 0, "Pesquis" 0 no dump;
*     os quatro campos sao de CAPTURA e nao ha lookup nenhum (varredura da Fase
*     6: fwbusca 0, mAddColuna 0, sigacess 0, picker auxiliar 0).
*   o handler do botao de ENCERRAR - o dump tem DOIS botoes, OK e CANCELA, e
*     nenhum deles se chama assim; a unica ocorrencia da palavra eh "Do
*     pEncerrar" (linha 743), que eh o encerramento da APLICACAO no tipo '2' - ja
*     transcrito dentro de BtnCancelarClick, nao um terceiro botao.
*   o handler do botao de SALVAR com o nome canonico de form CRUD - o botao de
*     acao do legado eh o OK, rotulado "Confimar" (com o typo de fabrica
*     preservado), e o handler dele ja existe como BtnConfirmarClick. Nao ha
*     btnSalvar, btnGravar nem mGravaDados no dump.
*
* Com isto o arquivo esta COMPLETO: os 15 objetos do SCX criados, os 7 metodos
* do dump (Init, USUARIO.Valid, SENHA.Valid, NSENHA1.When, NSENHA2.When,
* OK.Click, CANCELA.Click) transcritos, e os tres hooks de transferencia /
* limpeza do FormBase implementados com conteudo real. O unico PROCEDURE do dump
* deliberadamente nao ligado eh SAIDA.Click (o do GRUPO), inalcancavel no proprio
* legado porque os dois botoes tem Click proprio - ver
* ConfigurarEventosBotoesAcao.
*

DEFINE CLASS Formsigmdsen AS FormBase

    *-- Propriedades visuais (PILAR 1: transcritas do dump de SIGMDSEN.SCX)
    Width       = 421
    Height      = 246
    DataSession = 2
    AutoCenter  = .T.
    Caption     = "Mudar Senha"
    BorderStyle = 2
    WindowType  = 1
    ShowWindow  = 1
    ControlBox  = .F.
    MaxButton   = .F.
    MinButton   = .F.
    TitleBar    = 0
    BackColor   = RGB(255, 255, 255)

    *-- Parametros recebidos na abertura (Init legado: lcTipo1, llAbreCi,
    *-- pnDatSes), guardados tambem no form porque Fase 7 precisa comparar
    *-- this_cTipo1 == '2' para decidir entre "Do SigMenFin.Prg" e
    *-- "Do pEncerrar" - decisao de NAVEGACAO, que pertence ao form.
    this_cTipo1       = "1"    && lcTipo1 do legado (default '1')
    this_lAbreCi      = .F.    && llAbreCi do legado (recebido, nao usado)
    this_nDataSession = 0      && pnDatSes do legado

    *-- Estado do trio que o legado liga/desliga junto ("nsenha1.enabled /
    *-- nsenha2.enabled / saida.ok.enabled"): .T. so depois que a senha ATUAL
    *-- confere. Guardado aqui porque os alvos nascem em fases posteriores -
    *-- quem os criar le esta propriedade para o Enabled de nascimento
    *-- (ver AplicarEstadoSenhaConferida).
    this_lLiberaNovaSenha = .F.

    *-- Guarda de reentrancia dos handlers de validacao: o aviso eh MODAL,
    *-- tira o foco do campo e redispararia o proprio LostFocus (regra #47).
    this_lEmValidacaoCampo = .F.

    *-- Marca de que o erro TECNICO do When das caixas de senha nova ja foi
    *-- exibido uma vez. O When roda a CADA tentativa de entrar no campo:
    *-- MsgErro sem esta trava viraria dialogo sobre dialogo, porque o proprio
    *-- dialogo tira e devolve o foco (mesma mecanica da regra #47). Com a
    *-- trava o CATCH continua NAO sendo silencioso (regra #9) e nao empilha.
    this_lErroEntradaExibido = .F.

    *--------------------------------------------------------------------------
    * Init - Recebe os mesmos parametros do Init legado (lcTipo1, llAbreCi,
    * pnDatSes). A troca de sessao ("Set DataSession to pnDatSes" do legado)
    * acontece AQUI, ANTES de DODEFAULT(): DODEFAULT() dispara
    * e executa SQLEXEC - se a sessao fosse trocada depois, o BO teria criado
    * cursores na sessao privada errada.
    *
    * Os tres parametros sao OPCIONAIS: o legado tolera a chamada sem
    * argumento nenhum (default '1' para lcTipo1), e o harness de teste
    * instancia sem passar parametro.
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_cTipo1, par_lAbreCi, par_nDataSession)
        LOCAL loc_lSucesso

        *-- Legado: "If (Type([pnDatSes])=[N]) Set DataSession to pnDatSes".
        *-- Sem guarda extra de valor (> 0 etc.): o legado confia so no tipo,
        *-- e reproduzir qualquer guarda a mais mudaria o contrato do
        *-- parametro.
        IF VARTYPE(par_nDataSession) = "N"
            SET DATASESSION TO (par_nDataSession)
        ENDIF

        THIS.this_cTipo1 = IIF(VARTYPE(par_cTipo1) = "C" AND ;
            !EMPTY(ALLTRIM(NVL(par_cTipo1, ""))), ALLTRIM(par_cTipo1), "1")
        THIS.this_lAbreCi = IIF(VARTYPE(par_lAbreCi) = "L", par_lAbreCi, .F.)
        THIS.this_nDataSession = IIF(VARTYPE(par_nDataSession) = "N", ;
            par_nDataSession, 0)

        loc_lSucesso = DODEFAULT()

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria o Business Object com os mesmos tres parametros
    * recebidos no Init, exatamente como o legado cria .poDatamgr1 e faz
    * AddCursor/CursorQuery dentro do proprio Init.
    *
    * Nenhum AddObject acontece ainda (Fases 5-7): este form nao tem
    * PageFrame nem Container no legado (ver cabecalho), entao nao ha
    * "estrutura de pagina" a montar - a propria classe, com o BO instanciado,
    * JA eh a estrutura base desta fase.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("sigmdsenBO", ;
                THIS.this_cTipo1, THIS.this_lAbreCi, THIS.this_nDataSession)

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.ConfigurarEstruturaBase()
                THIS.ConfigurarCamposPrincipais()
                THIS.ConfigurarCamposRestantes()
                THIS.ConfigurarBotoesAcao()
                THIS.ConfigurarEventosCamposPrincipais()
                THIS.ConfigurarEventosBotoesAcao()

                *-- O legado ABORTA a abertura quando nao ha conexao
                *-- ("Impossivel Efetuar Conexao com Servidor de Banco de
                *-- Dados." + Return(.f.)) - por isso o retorno da carga eh o
                *-- resultado do proprio InicializarForm.
                loc_lSucesso = THIS.CarregarDadosIniciais()
            ELSE
                MsgErro("Erro ao criar Business Object de Mudar Senha." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), "Erro")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao inicializar Formsigmdsen")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarEstruturaBase - Cria os 4 objetos filhos DIRETOS da Form que o
    * legado tem e que nao sao campo (Fases 5-6) nem botao de acao (Fase 7):
    * o logo, o separador e os dois labels "4Control" que o SCX cria JA
    * ESCONDIDOS.
    *
    * Form PLANO: todos os Parent sao "SIGMDSEN" direto (zero Container, zero
    * PageFrame no dump), entao os Left/Top abaixo sao os do SCX SEM nenhuma
    * compensacao - nao ha PageFrame.Top = -29 a descontar aqui.
    *
    * Ordem de criacao segue a do dump (Line1, lbltitT, lblTitF, ImgFigJpg).
    * Nenhum dos quatro se sobrepoe aos campos das Fases 5-6 (USUARIO Top=101,
    * SENHA Top=131, NSENHA1 Top=175, NSENHA2 Top=206, todos em Left=122): o
    * logo ocupa (103..294, 9..81) e o separador eh uma linha de altura ZERO em
    * Top=165, exatamente entre SENHA (termina em 156) e NSENHA1 (comeca em
    * 175). Por isso nao ha label transparente bloqueando clique em campo
    * (regra #23) nem controle fora da area do pai (regra #30): medido,
    * Left + Width <= 421 e Top + Height <= 246 nos quatro.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarEstruturaBase()
        LOCAL loc_cPicLogo

        *-- Line1 (dump: BorderWidth=2, Height=0, Left=0, Top=165, Width=245).
        *-- Line NAO tem BackStyle nem BackColor (medido via AMEMBERS em
        *-- automation\propriedades_baseclasses.txt) - transcrever so o que a
        *-- classe tem, senao a tela NAO ABRE (regra #33).
        THIS.AddObject("lin_4c_Line1", "Line")
        WITH THIS.lin_4c_Line1
            .Left        = 0
            .Top         = 165
            .Width       = 245
            .Height      = 0
            .BorderWidth = 2
            .Visible     = .T.
        ENDWITH

        *-- lbltitT / lblTitF: o par sombra+frente do titulo "4Control" que o
        *-- legado desenha em 18pt bold italic sobre o fundo branco da Form.
        *-- Visible = .F. nos DOIS (dump linhas 349 e 369) - o SCX os cria e os
        *-- esconde; manter escondido eh o comportamento FIEL.
        *-- AutoSize = .F. com Width/Height do dump: ver cabecalho (regra #23).
        THIS.AddObject("lbl_4c_LbltitT", "Label")
        WITH THIS.lbl_4c_LbltitT
            .Caption    = "4Control"
            .Left       = 291
            .Top        = 199
            .Width      = 99
            .Height     = 31
            .AutoSize   = .F.
            .BackStyle  = 0
            .FontSize   = 18
            .FontBold   = .T.
            .FontItalic = .T.
            .ForeColor  = RGB(128, 128, 128)
            .Visible    = .F.
        ENDWITH

        THIS.AddObject("lbl_4c_LblTitF", "Label")
        WITH THIS.lbl_4c_LblTitF
            .Caption    = "4Control"
            .Left       = 293
            .Top        = 199
            .Width      = 99
            .Height     = 31
            .AutoSize   = .F.
            .BackStyle  = 0
            .FontSize   = 18
            .FontBold   = .T.
            .FontItalic = .T.
            .ForeColor  = RGB(36, 84, 155)
            .Visible    = .F.
        ENDWITH

        *-- ImgFigJpg (dump: Picture=..\framework\imagens\4control_logo2.png,
        *-- Stretch=1, BackStyle=0, BorderStyle=0, Enabled=.F., 191x72 em
        *-- (103, 9), BorderColor=0,0,128). Image NAO tem ForeColor nem
        *-- BackColor - nao atribuir (regra #33).
        *-- .Picture so DEPOIS do guard de FILE(): arquivo inexistente nao da
        *-- erro nenhum, o icone simplesmente nao desenha (regra #25) - aqui o
        *-- IF nao mascara defeito, ele EXPOE (o ELSE avisa), ao contrario do
        *-- guard mudo que a regra #25 condena.
        THIS.AddObject("img_4c_ImgFigJpg", "Image")
        WITH THIS.img_4c_ImgFigJpg
            .Left        = 103
            .Top         = 9
            .Width       = 191
            .Height      = 72
            .Stretch     = 1
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(0, 0, 128)
            .Enabled     = .F.
            .Visible     = .T.
        ENDWITH

        loc_cPicLogo = gc_4c_CaminhoFramework + "imagens\4Control_logo2.png"
        IF FILE(loc_cPicLogo)
            THIS.img_4c_ImgFigJpg.Picture = loc_cPicLogo
        ELSE
            MsgAviso("Logotipo n" + CHR(227) + "o encontrado:" + CHR(13) + ;
                FULLPATH(loc_cPicLogo), "Aten" + CHR(231) + CHR(227) + "o")
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPrincipais - Primeira metade dos campos do legado: o par
    * de IDENTIFICACAO (quem esta trocando a senha e qual a senha ATUAL), que no
    * dump sao os TabIndex 1 a 4:
    *
    *   Say1    -> lbl_4c_Label1   "Usuario :"  (47, 103)
    *   USUARIO -> txt_4c_USUARIO               (122, 101) 123x25
    *   Say2    -> lbl_4c_Label2   "Senha :"    (58, 134)
    *   SENHA   -> txt_4c_SENHA                 (122, 131) 123x25
    *
    * Os nomes vem de tasks\task866\mapeamento.json. A segunda metade (Say3/
    * NSENHA1 e Say4/NSENHA2, TabIndex 5 a 8) esta em ConfigurarCamposRestantes e
    * o CommandGroup SAIDA (TabIndex 9) em ConfigurarBotoesAcao.
    *
    * Form PLANO (todos os Parent sao "SIGMDSEN" direto): os Left/Top sao os do
    * SCX SEM compensacao - nao ha PageFrame.Top = -29 a descontar (ver
    * cabecalho). Medido: Left + Width <= 421 e Top + Height <= 246 nos quatro, e
    * nenhum invade a faixa do logo (9..81) nem a linha Line1 (Top = 165).
    *
    * ORDEM DE CRIACAO = ORDEM DO TabIndex do dump (Say1, USUARIO, Say2, SENHA),
    * porque com AddObject a ordem de tabulacao eh a ordem de criacao - o
    * TabIndex do SCX nao se transcreve como propriedade, se REPRODUZ pela
    * ordem. Cada label vem ANTES do seu campo tambem pelo motivo da regra
    * CLAUDE.md #23: a caixa do label eh transparente (BackStyle = 0) e, criada
    * depois, bloquearia o clique no campo.
    *
    * lbl_4c_Label1 / lbl_4c_Label2 (classe "say" do framework.vcx):
    *   - O dump NAO declara Width/Height/AutoSize nestes dois: eles herdam
    *     AutoSize = .T. da classe. Regra CLAUDE.md #23 - AutoSize eh NO-OP em
    *     Label criado por AddObject (a Width ficaria nos 100 do default, e o
    *     texto passaria POR CIMA do campo em Left = 122). Por isso vai
    *     .AutoSize = .F. com Width EXPLICITA que termina exatamente em 122, que
    *     eh o que o Form Designer calculou ao escolher os Left 47 e 58: os dois
    *     textos ("Usuario :" e "Senha :") tem comprimentos diferentes e por isso
    *     Left diferentes, para TERMINAREM juntos poucos pixels antes do campo.
    *     Width = 122 - Left em cada um (75 e 64). Faixa 47..122 e 58..122
    *     ENCOSTA no campo sem invadi-lo (sobreposicao exigiria passar de 122).
    *   - .Height = 23: a linha de Comic Sans MS 12 bold mede 23 no proprio dump
    *     (secao de fontes: "Comic Sans MS, 1, 12, 8, 23, 18, 51, 5, 0"). A
    *     Height 15 da classe "say" eh a de Tahoma 8 e CORTARIA o texto.
    *   - .Alignment = 0 eh do dump (e tambem o da classe) - NAO inventar
    *     Alignment = 1, que jogaria o texto para dentro do campo (regra #23).
    *   - .ForeColor = RGB(90, 90, 90) eh o do dump e tambem o canonico de label
    *     de dados (regra CLAUDE.md #12) - aqui sobre o fundo BRANCO da Form.
    *
    * txt_4c_USUARIO / txt_4c_SENHA (classe "fwget"):
    *   - Do SCX: FontBold/FontName/FontSize, BackStyle = 0, Height = 25,
    *     InputMask = "!!!!!!!!!!" (10 posicoes, forca MAIUSCULA), MaxLength = 10,
    *     SpecialEffect = 1 (borda plana), Left/Top/Width e, so no SENHA,
    *     PasswordChar = "*".
    *   - Da CLASSE fwget (docs\FRAMEWORK_class_codigo_fonte.txt): Format = "K"
    *     (seleciona o conteudo ao entrar no campo) e Themes = .F. O SCX nao os
    *     declara porque ja os herda - transcreve-los aqui eh reproduzir o que o
    *     usuario ve, nao inventar (regra CLAUDE.md #49).
    *   - MaxLength = 10 vem da LARGURA DA COLUNA, nunca do Width em pixels
    *     (regra CLAUDE.md #19): SigCdUsu.usuarios e SigCdUsu.senhas sao
    *     char(10) - conferido no schema canonico. O 123 eh Width, o 10 eh
    *     MaxLength, e os dois numeros nao se confundem.
    *   - ControlSource = "" no dump do USUARIO eh override VAZIO do Form
    *     Designer (regra CLAUDE.md #49) - NAO se transcreve. Apontar o campo
    *     para um cursor seria DEFEITO: este dialogo COLETA valores e o BO grava
    *     por SQL, nao por TABLEUPDATE de cursor ligado.
    *   - .Value = "" (string): TextBox sem inicializacao explicita nasce
    *     LOGICO/.F. e estoura "Function argument type mismatch" no primeiro
    *     ALLTRIM/PADR.
    *   - DisabledBackColor/DisabledForeColor da classe NAO entram nestes dois: o
    *     legado nunca os desabilita (so NSENHA1/NSENHA2, e la o proprio SCX os
    *     declara - Fase 6).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPrincipais()
        LOCAL loc_oErro

        TRY
            *-- Say1 (TabIndex 1)
            THIS.AddObject("lbl_4c_Label1", "Label")
            WITH THIS.lbl_4c_Label1
                .Caption   = "Usu" + CHR(225) + "rio :"
                .Left      = 47
                .Top       = 103
                .Width     = 75
                .Height    = 23
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 12
                .FontBold  = .T.
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            *-- USUARIO (TabIndex 2)
            THIS.AddObject("txt_4c_USUARIO", "TextBox")
            WITH THIS.txt_4c_USUARIO
                .Value         = ""
                .Left          = 122
                .Top           = 101
                .Width         = 123
                .Height        = 25
                .InputMask     = "!!!!!!!!!!"
                .MaxLength     = 10
                .Format        = "K"
                .BackStyle     = 0
                .SpecialEffect = 1
                .FontName      = "Comic Sans MS"
                .FontSize      = 12
                .FontBold      = .T.
                .Themes        = .F.
                .Visible       = .T.
            ENDWITH

            *-- Say2 (TabIndex 3)
            THIS.AddObject("lbl_4c_Label2", "Label")
            WITH THIS.lbl_4c_Label2
                .Caption   = "Senha :"
                .Left      = 58
                .Top       = 134
                .Width     = 64
                .Height    = 23
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 12
                .FontBold  = .T.
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            *-- SENHA (TabIndex 4)
            THIS.AddObject("txt_4c_SENHA", "TextBox")
            WITH THIS.txt_4c_SENHA
                .Value         = ""
                .Left          = 122
                .Top           = 131
                .Width         = 123
                .Height        = 25
                .InputMask     = "!!!!!!!!!!"
                .MaxLength     = 10
                .Format        = "K"
                .PasswordChar  = "*"
                .BackStyle     = 0
                .SpecialEffect = 1
                .FontName      = "Comic Sans MS"
                .FontSize      = 12
                .FontBold      = .T.
                .Themes        = .F.
                .Visible       = .T.
            ENDWITH
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.ConfigurarCamposPrincipais")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposRestantes - Segunda (e ultima) metade dos campos do
    * legado: o par da senha NOVA, que no dump sao os TabIndex 5 a 8:
    *
    *   Say3    -> lbl_4c_Label3   "Nova Senha :" (13, 178)
    *   NSENHA1 -> txt_4c_NSENHA1                 (122, 175) 123x25
    *   Say4    -> lbl_4c_Label4   "Redigite :"   (42, 209)
    *   NSENHA2 -> txt_4c_NSENHA2                 (122, 206) 123x25
    *
    * Com estes quatro, os 15 objetos do dump estao TODOS criados: 4 na
    * ConfigurarEstruturaBase, 4 na ConfigurarCamposPrincipais, estes 4 e o
    * CommandGroup SAIDA na ConfigurarBotoesAcao (os dois primeiros registros do
    * dump sao o Dataenvironment e a propria Form).
    *
    * NENHUM LOOKUP A LIGAR - e isso eh medido, nao presumido. Varredura do dump
    * tasks\task866\sigmdsen_form_codigo_fonte.txt em 2026-12-14, zero
    * ocorrencia (case-insensitive) de cada um dos padroes de lookup do legado
    * Fortyus: fwbusca (cobre fwBuscaExt/fwBuscaSel/fwBuscaInt), mAddColuna,
    * sigacess, AcessoEmpresa, AcessoContas e FormBuscaAuxiliar. Os quatro
    * campos sao CAPTURA: o usuario digita a senha, nao escolhe codigo em tabela
    * nenhuma. Inventar um picker aqui violaria o PILAR 1 e a regra "NUNCA
    * inventar tabelas de lookup que nao existem no original"; e metodo
    * AbrirLookup* vazio so para casar com o gate seria stub disfarcado.
    *
    * Form PLANO: Left/Top sao os do SCX, sem compensacao de PageFrame. Medido:
    * Left + Width <= 421 e Top + Height <= 246 nos quatro (regra #30), e os dois
    * campos ficam ABAIXO do separador lin_4c_Line1 (Top = 165), como no legado.
    *
    * ORDEM DE CRIACAO = ORDEM DO TabIndex, pelo mesmo motivo da fase anterior:
    * com AddObject a tabulacao eh a ordem de criacao, e o label vem antes do seu
    * campo para a caixa transparente dele nao bloquear o clique (regra #23).
    *
    * lbl_4c_Label3 / lbl_4c_Label4 (classe "say"): mesmo tratamento dos labels
    * da fase anterior - AutoSize = .F. (eh NO-OP em Label de AddObject e ainda
    * descarta a Height - regra #23) com Width EXPLICITA terminando em 122, que
    * eh o que os Left 13 e 42 do Form Designer calculam para os textos de
    * comprimentos diferentes ("Nova Senha :" e "Redigite :") acabarem juntos
    * poucos pixels antes do campo: Width = 122 - Left (109 e 80). Height = 23 eh
    * a linha de Comic Sans MS 12 bold medida na propria secao de fontes do dump.
    * Alignment = 0 e ForeColor = RGB(90, 90, 90) sao do dump.
    *
    * txt_4c_NSENHA1 / txt_4c_NSENHA2: alem do que os campos da fase anterior ja
    * trazem (InputMask de 10 posicoes, MaxLength = 10 vindo de
    * SigCdUsu.senhas char(10) e nao do Width em pixels - regra #19,
    * SpecialEffect = 1, BackStyle = 0, Comic Sans MS 12 bold, Format = "K" e
    * Themes = .F. da classe fwget), estes DOIS declaram no SCX:
    *   - Enabled = .F.          -> nascem FECHADOS; quem abre eh unicamente a
    *                              conferencia da senha atual, pelo funil
    *                              AplicarEstadoSenhaConferida. Por isso o
    *                              Enabled de nascimento LE this_lLiberaNovaSenha
    *                              em vez de repetir um .F. literal: se a senha
    *                              ja tiver conferido quando este metodo rodar, o
    *                              campo nasce coerente com o estado, e nao
    *                              trancado por engano (regra #40).
    *   - PasswordChar = "*"     -> mascara de digitacao, como no SENHA.
    *   - DisabledBackColor = 255,255,255 e DisabledForeColor = 0,0,0 -> sem eles
    *                              o VFP pinta o campo desabilitado de cinza, e a
    *                              tela passa a MAIOR parte da vida nesse estado
    *                              (o normal eh abrir fechada). O legado declara
    *                              os dois justamente para a caixa continuar
    *                              branca com texto preto.
    *   - Alignment = 3 (so o NSENHA1) -> transcrito do dump por fidelidade; eh
    *                              tambem o default de TextBox, entao nao muda
    *                              nada - o NSENHA2 nao o declara e fica igual.
    *
    * CLASSE DOS DOIS CAMPOS: TextBoxNovaSenhaSigmdsen_4c, definida no fim deste
    * arquivo. Cada um tem no legado UM evento, e ele eh so o RETORNO:
    *
    *     SIGMDSEN.NSENHA1.When -> Return (RETORNO)   (as duas PROCEDURE When do
    *     SIGMDSEN.NSENHA2.When -> Return (RETORNO)    dump sao IDENTICAS)
    *
    * Evento cujo retorno eh o mecanismo NAO pode ser ligado por BINDEVENT: o
    * VFP9 DESCARTA o valor devolvido pelo delegate, e o .F. que impede o foco de
    * ENTRAR no campo viraria no-op silencioso - as caixas aceitariam digitacao
    * sem a senha atual ter sido provada. Embutir na subclasse eh o padrao
    * canonico para esse caso (regra #46; referencia FormSigOpCts.prg,
    * TextBoxSenhaNovaSigOpCts_4c, mesmo desenho e mesmo dominio).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposRestantes()
        LOCAL loc_oErro

        TRY
            *-- Say3 (TabIndex 5)
            THIS.AddObject("lbl_4c_Label3", "Label")
            WITH THIS.lbl_4c_Label3
                .Caption   = "Nova Senha :"
                .Left      = 13
                .Top       = 178
                .Width     = 109
                .Height    = 23
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 12
                .FontBold  = .T.
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            *-- NSENHA1 (TabIndex 6)
            THIS.AddObject("txt_4c_NSENHA1", "TextBoxNovaSenhaSigmdsen_4c")
            WITH THIS.txt_4c_NSENHA1
                .Value             = ""
                .Left              = 122
                .Top               = 175
                .Width             = 123
                .Height            = 25
                .Alignment         = 3
                .InputMask         = "!!!!!!!!!!"
                .MaxLength         = 10
                .Format            = "K"
                .PasswordChar      = "*"
                .BackStyle         = 0
                .SpecialEffect     = 1
                .FontName          = "Comic Sans MS"
                .FontSize          = 12
                .FontBold          = .T.
                .Themes            = .F.
                .DisabledBackColor = RGB(255, 255, 255)
                .DisabledForeColor = RGB(0, 0, 0)
                .Enabled           = THIS.this_lLiberaNovaSenha
                .Visible           = .T.
            ENDWITH

            *-- Say4 (TabIndex 7)
            THIS.AddObject("lbl_4c_Label4", "Label")
            WITH THIS.lbl_4c_Label4
                .Caption   = "Redigite :"
                .Left      = 42
                .Top       = 209
                .Width     = 80
                .Height    = 23
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Comic Sans MS"
                .FontSize  = 12
                .FontBold  = .T.
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            *-- NSENHA2 (TabIndex 8)
            THIS.AddObject("txt_4c_NSENHA2", "TextBoxNovaSenhaSigmdsen_4c")
            WITH THIS.txt_4c_NSENHA2
                .Value             = ""
                .Left              = 122
                .Top               = 206
                .Width             = 123
                .Height            = 25
                .InputMask         = "!!!!!!!!!!"
                .MaxLength         = 10
                .Format            = "K"
                .PasswordChar      = "*"
                .BackStyle         = 0
                .SpecialEffect     = 1
                .FontName          = "Comic Sans MS"
                .FontSize          = 12
                .FontBold          = .T.
                .Themes            = .F.
                .DisabledBackColor = RGB(255, 255, 255)
                .DisabledForeColor = RGB(0, 0, 0)
                .Enabled           = THIS.this_lLiberaNovaSenha
                .Visible           = .T.
            ENDWITH
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.ConfigurarCamposRestantes")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoesAcao - CommandGroup SAIDA do legado (TabIndex 9), o ultimo
    * objeto do dump e o unico caminho de saida desta tela: o SCX declara
    * TitleBar = 0 e ControlBox = .F., ou seja NAO ha barra de titulo nem botao
    * de fechar - sem estes dois botoes o dialogo modal nao tem como ser
    * encerrado.
    *
    *   SAIDA (160x85 em 255, 95)
    *     Command1 "OK"      -> Buttons(1)  Confirmar  (75x75 em 5, 5)
    *     Command2 "CANCELA" -> Buttons(2)  Cancelar   (75x75 em 80, 5)
    *
    * NOME: cmg_4c_Saida. O mapeamento.json trazia obj_4c_SAIDA, que eh o prefixo
    * generico que o GeradorMapeamento usa para tipo nao reconhecido
    * (CommandGroup sai como Unknown) - o canonico do projeto eh cmg_4c_
    * (docs\framework_frmcadastro_layout.md). O mapeamento.json foi corrigido
    * junto, senao a validacao de UI procuraria o objeto pelo nome antigo.
    *
    * Buttons(1)/Buttons(2) NAO sao renomeados: trocar o Name de membro de
    * CommandGroup quebra todas as referencias .Buttons(N) (mesma razao pela qual
    * nao se renomeia Page/Column).
    *
    * GEOMETRIA DO DUMP, nao a canonica de CRUD: a regra #10 (cnt_4c_Saida em
    * Left = 917, Width = 90) vale para form CRUD de 1000px vindo do frmcadastro.
    * Este eh um dialogo OPERACIONAL de 421x246 - os 917 jogariam o grupo 500px
    * para fora da tela. Aqui o dump manda: Left = 255, Top = 95, 160x85, que
    * fecha em 415 x 180, dentro dos 421x246 da Form.
    *
    * Enabled de nascimento:
    *   Buttons(1) (Confirmar) <- this_lLiberaNovaSenha. O Init legado faz
    *     ".Saida.Ok.Enabled = .f." explicitamente, e dai em diante esse botao
    *     pertence ao mesmo trio que o funil AplicarEstadoSenhaConferida liga e
    *     desliga junto com as duas caixas de senha nova (regra #40). Ler a
    *     propriedade, em vez de repetir .F. literal, mantem o botao coerente com
    *     o estado corrente.
    *   Buttons(2) (Cancelar) <- .T. sempre (o dump declara Enabled = .T.):
    *     desistir nunca pode ficar bloqueado, ainda mais sendo a unica saida.
    *
    * Cancel = .T. no Buttons(2) eh do dump: eh o que faz a tecla ESC acionar o
    * Cancelar.
    *
    * Caption "\<Confimar": transcrito LETRA POR LETRA do dump, typo incluido
    * (o legado escreve "Confimar", sem o segundo "r"). O "\<" marca a tecla de
    * atalho (Alt+C), nao eh escape de string - em VFP9 a barra invertida nao
    * tem significado especial dentro de literal. Mantido por fidelidade (PILAR
    * 1): corrigir a grafia eh mudanca de UX e cabe a quem decide a UX, nao ao
    * migrador - e fica em UMA linha, facil de trocar.
    *
    * Themes = .F. nos dois botoes eh do dump e eh tambem o canonico para membro
    * DENTRO de CommandGroup (o Themes = .T. do Pattern #99 vale para
    * CommandButton SOLTO no form). Como o Confirmar passa a maior parte do tempo
    * desabilitado, vai junto .DisabledPicture com a MESMA imagem, senao o botao
    * desabilitado aparece so com a legenda, sem icone.
    *
    * Picture: nomes transcritos do dump (cadastro_salvar_60.jpg /
    * cadastro_cancelar_60.jpg - conferido que os dois existem em vbmp\), com o
    * caminho trocado para gc_4c_CaminhoIcones, que eh onde os icones do projeto
    * moram. NAO escolher icone por semelhanca semantica: no legado "fechar" as
    * vezes usa o icone de salvar (regra #25) - aqui o que vale eh o que o dump
    * diz.
    *
    * PicturePosition = 13 (icone acima, legenda embaixo) eh o canonico do
    * projeto para botao 75x75 com icone + legenda; o dump nao declara a
    * propriedade porque estes botoes sao commandgroup BASE, sem a classe do
    * framework que ja a traz.
    *
    * Os Click (OK.Click grava a senha nova; CANCELA.Click faz RollBack e fecha,
    * e no tipo '2' ainda executa "Do pEncerrar") sao EVENTOS e entram na Fase 7,
    * que eh a fase de eventos principais.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoesAcao()
        LOCAL loc_oErro

        TRY
            THIS.AddObject("cmg_4c_Saida", "CommandGroup")
            WITH THIS.cmg_4c_Saida
                .ButtonCount   = 2
                .AutoSize      = .T.
                .Left          = 255
                .Top           = 95
                .Width         = 160
                .Height        = 85
                .BackStyle     = 0
                .BorderStyle   = 0
                .Value         = 1
                .TerminateRead = .T.
                .Themes        = .F.
                .Visible       = .T.

                *-- Command1 "OK" -> Confirmar
                WITH .Buttons(1)
                    .Left            = 5
                    .Top             = 5
                    .Width           = 75
                    .Height          = 75
                    .Caption         = "\<Confimar"
                    .ToolTipText     = "Confirmar as Altera" + CHR(231) + CHR(245) + "es"
                    .FontName        = "Comic Sans MS"
                    .FontSize        = 8
                    .FontBold        = .T.
                    .FontItalic      = .T.
                    .ForeColor       = RGB(90, 90, 90)
                    .BackColor       = RGB(255, 255, 255)
                    .Themes          = .F.
                    .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
                    .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
                    .PicturePosition = 13
                ENDWITH

                *-- Command2 "CANCELA" -> Cancelar (Cancel = .T.: acionado pelo ESC)
                WITH .Buttons(2)
                    .Left            = 80
                    .Top             = 5
                    .Width           = 75
                    .Height          = 75
                    .Caption         = "Cancelar"
                    .Cancel          = .T.
                    .Enabled         = .T.
                    .ToolTipText     = "Cancelar as Altera" + CHR(231) + CHR(245) + "es"
                    .FontName        = "Comic Sans MS"
                    .FontSize        = 8
                    .FontBold        = .T.
                    .FontItalic      = .T.
                    .ForeColor       = RGB(90, 90, 90)
                    .BackColor       = RGB(255, 255, 255)
                    .Themes          = .F.
                    .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
                    .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
                    .PicturePosition = 13
                ENDWITH
            ENDWITH

            *-- Estado inicial do Confirmar: o mesmo do trio (ver cabecalho).
            THIS.cmg_4c_Saida.Buttons(1).Enabled = THIS.this_lLiberaNovaSenha
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.ConfigurarBotoesAcao")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarEventosCamposPrincipais - Liga os DOIS Valid do legado que
    * pertencem a estes campos:
    *
    *   SIGMDSEN.USUARIO.Valid -> UsuarioLostFocus
    *   SIGMDSEN.SENHA.Valid   -> SenhaLostFocus
    *
    * Evento "LostFocus" e NAO "KeyPress": o legado valida no Valid, ou seja ao
    * SAIR do campo, e handler ligado a KeyPress dispararia a CADA TECLA, com o
    * dialogo de "Usuario Invalido"/"Senha incorreta" subindo no primeiro
    * caractere e impedindo o usuario de terminar de digitar (regra CLAUDE.md
    * #47). Por isso tambem os delegates NAO recebem parametro: LostFocus nao
    * passa nenhum (ao contrario de KeyPress - regra #3).
    *
    * BINDEVENT serve aqui porque o retorno destes dois Valid nao eh usado pelo
    * legado (nenhum dos dois tem Return) e BINDEVENT DESCARTA o retorno do
    * delegate. Os When de NSENHA1/NSENHA2 (Fase 6) sao o caso oposto - la o
    * RETURN eh o mecanismo e eles tem de ir embutidos em subclasse de TextBox
    * (regra CLAUDE.md #46, mesmo desenho do sibling FormSigOpCts).
    *
    * Os delegates sao PUBLIC: metodo PROTECTED ligado por BINDEVENT falha em
    * SILENCIO (regra CLAUDE.md #3).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarEventosCamposPrincipais()
        LOCAL loc_oErro

        TRY
            BINDEVENT(THIS.txt_4c_USUARIO, "LostFocus", THIS, "UsuarioLostFocus")
            BINDEVENT(THIS.txt_4c_SENHA,   "LostFocus", THIS, "SenhaLostFocus")
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.ConfigurarEventosCamposPrincipais")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDadosIniciais - O que o Init legado faz DEPOIS do DoDefault(),
    * agora que os campos existem:
    *
    *   .Usuario.Value = m.pcUsuario             (m.pcUsuario = m.usuar)
    *   .poDatamgr1.Requery('crSigCdUsu')        -> BO.CarregarUsuario()
    *   .poDataMgr1.CursorQuery('SigCdPac', ...) -> BO.CarregarParametros()
    *   .Saida.Ok.Enabled = .f.                  -> AplicarEstadoSenhaConferida(.F.)
    *
    * O usuario vem do BO (this_cUsuario, que o Init dele preencheu com
    * gc_4c_UsuarioLogado, como o legado faz com m.pcUsuario = m.usuar) - fonte
    * UNICA, para a tela e a gravacao nunca divergirem sobre de quem eh a senha.
    *
    * Ret: .T. quando a tela pode abrir. O legado ABORTA a abertura quando nao
    * ha conexao ("Impossivel Efetuar Conexao com Servidor de Banco de Dados." +
    * Return(.f.)), e o RETURN .F. daqui sobe por InicializarForm ->
    * FormBase.Init, reproduzindo isso.
    *
    * A carga eh PULADA em modo de validacao de UI / teste automatizado: la nao
    * ha gnConnHandle, e o gate de conexao faria CREATEOBJECT devolver .F.,
    * reprovando a instanciacao do form por falta de banco e nao por defeito
    * (padrao gb_4c_ValidandoUI do FormCor, Problema 4). A tela abre com os
    * campos criados e vazios, que eh o suficiente para a validacao visual.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarDadosIniciais()
        LOCAL loc_lSucesso, loc_lModoTeste, loc_oErro
        loc_lSucesso = .F.

        loc_lModoTeste = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
                         (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)

        TRY
            *-- Estado inicial do legado: OK desabilitado e bloco de senha nova
            *-- fechado ate a senha ATUAL conferir.
            THIS.AplicarEstadoSenhaConferida(.F.)

            DO CASE
                CASE loc_lModoTeste
                    *-- Sem banco: so o pre-preenchimento do campo, que nao
                    *-- depende de conexao nenhuma.
                    THIS.BOParaForm()
                    loc_lSucesso = .T.

                CASE TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                    *-- Legado: MessageBox(...) + Return(.f.) - a tela NAO abre.
                    MsgAviso("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                        "o com Servidor de Banco de Dados.", THIS.Caption)

                OTHERWISE
                    *-- Legado: ".Usuario.Value = m.pcUsuario" (ver BOParaForm)
                    THIS.BOParaForm()

                    *-- Requery('crSigCdUsu') do legado. Usuario inexistente ou
                    *-- INATIVO nao impede a tela de abrir (o legado so avisa no
                    *-- Valid); por isso o retorno nao entra em loc_lSucesso.
                    IF !THIS.this_oBusinessObject.CarregarUsuario(THIS.txt_4c_USUARIO.Value)
                        MsgAviso(IIF(EMPTY(THIS.this_oBusinessObject.this_cMensagemErro), ;
                            "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido", ;
                            THIS.this_oBusinessObject.this_cMensagemErro), THIS.Caption)
                    ENDIF

                    *-- CursorQuery('SigCdPac', 'crSigCdPac', .f., .f.,
                    *-- 'nTenSenhas,lenSenha', 'nTenSenhas') do legado: a
                    *-- politica de senha (quantas senhas anteriores nao se
                    *-- repetem e tamanho minimo) tem de estar carregada ANTES do
                    *-- primeiro Confirmar. Zero em ambos DESLIGA as checagens,
                    *-- que eh o comportamento do legado sem parametro - por isso
                    *-- falha aqui tambem nao impede a abertura.
                    THIS.this_oBusinessObject.CarregarParametros()

                    loc_lSucesso = .T.
            ENDCASE
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.CarregarDadosIniciais")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * UsuarioLostFocus - SIGMDSEN.USUARIO.Valid:
    *
    *   m.pcUsuario = This.Value
    *   If ThisForm.poDatamgr1.Requery('crSigCdUsu')>0
    *       If Reccount('crSigCdUsu')==0
    *           = MessageBox('Usuario Invalido')
    *           ThisForm.nsenha1.enabled=.f. / nsenha2.enabled=.f.
    *           ThisForm.saida.ok.enabled=.f.
    *       EndIf
    *   EndIf
    *
    * Wrapper fino com a guarda de reentrancia: o aviso eh MODAL, tira o foco do
    * campo e faria o proprio LostFocus disparar de novo, empilhando dialogo
    * sobre dialogo. O corpo vai em UsuarioLostFocusExec porque a flag tem de ser
    * liberada MESMO com saida antecipada dentro do corpo - set no topo e clear
    * no fim do mesmo metodo travaria a flag ligada e mataria a validacao pelo
    * resto da vida do form (regra CLAUDE.md #47).
    *
    * PUBLIC (sem PROTECTED): ligado por BINDEVENT.
    *--------------------------------------------------------------------------
    PROCEDURE UsuarioLostFocus()
        IF THIS.this_lEmValidacaoCampo
            RETURN
        ENDIF

        THIS.this_lEmValidacaoCampo = .T.
        THIS.UsuarioLostFocusExec()
        THIS.this_lEmValidacaoCampo = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * UsuarioLostFocusExec - Corpo da validacao do campo Usuario.
    *
    * O legado so DESABILITA (nunca habilita) neste Valid: quem libera
    * NSENHA1/NSENHA2/OK eh exclusivamente o Valid da SENHA. Aqui a chamada a
    * AplicarEstadoSenhaConferida(.F.) roda nos DOIS ramos, e isso eh um desvio
    * DELIBERADO de uma linha em relacao ao legado: achando o usuario, o legado
    * deixa o botao OK no estado anterior, de modo que quem conferisse a senha do
    * usuario A e depois trocasse o campo Usuario para B continuaria com OK
    * habilitado - e o OK.Click legado NAO reconfere a senha atual. Como
    * CarregarUsuario ja zera this_lSenhaConferida no BO (recarregar o usuario
    * invalida a conferencia anterior), espelhar esse estado na tela fecha a
    * brecha. O custo para o usuario eh redigitar a senha atual depois de mexer
    * no campo Usuario; o fluxo normal (digitar usuario, TAB, digitar senha, TAB)
    * eh identico ao do legado.
    *
    * TRY/CATCH sem RETURN dentro do bloco (regra CLAUDE.md #1): o wrapper so
    * libera a guarda de reentrancia se este metodo nunca deixar a excecao
    * escapar.
    *
    * PUBLIC: chamado pelo wrapper e alcancavel pelo harness de teste (PEMSTATUS
    * nao distingue escopo - regra CLAUDE.md #3).
    *--------------------------------------------------------------------------
    PROCEDURE UsuarioLostFocusExec()
        LOCAL loc_cUsuario, loc_cMensagem, loc_oErro

        TRY
            loc_cUsuario = ALLTRIM(NVL(THIS.txt_4c_USUARIO.Value, ""))

            IF !THIS.this_oBusinessObject.CarregarUsuario(loc_cUsuario)
                loc_cMensagem = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cMensagemErro, ""))
                MsgAviso(IIF(EMPTY(loc_cMensagem), ;
                    "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido", loc_cMensagem), ;
                    THIS.Caption)
            ENDIF

            *-- Trocou (ou reconsultou) o usuario: a conferencia de senha
            *-- anterior nao vale mais - ver o comentario acima.
            THIS.AplicarEstadoSenhaConferida(.F.)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.UsuarioLostFocusExec")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * SenhaLostFocus - SIGMDSEN.SENHA.Valid:
    *
    *   Select crSigCdUsu / Locate
    *   If Padr(this.value,10) <> fCriptografar(crSigCdUsu.SENHAS)
    *       =messagebox('Senha incorreta')
    *       With ThisForm.SENHA / .value=space(10) / .refresh / endWith
    *       nsenha1.enabled=.f. / nsenha2.enabled=.f. / saida.ok.enabled=.f.
    *   Else
    *       nsenha1.enabled=.t. / nsenha2.enabled=.t. / saida.ok.enabled=.t.
    *   EndIf
    *
    * Mesmo wrapper + guarda de reentrancia do UsuarioLostFocus, e pelo mesmo
    * motivo (o "Senha incorreta" eh modal).
    *
    * PUBLIC (sem PROTECTED): ligado por BINDEVENT.
    *--------------------------------------------------------------------------
    PROCEDURE SenhaLostFocus()
        IF THIS.this_lEmValidacaoCampo
            RETURN
        ENDIF

        THIS.this_lEmValidacaoCampo = .T.
        THIS.SenhaLostFocusExec()
        THIS.this_lEmValidacaoCampo = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * SenhaLostFocusExec - Corpo da conferencia da senha ATUAL.
    *
    * A comparacao mora no BO (ValidarSenhaAtual, que reposiciona o cursor e
    * decodifica a senha gravada no instante exato da comparacao); ao form cabem
    * as tres coisas que o legado faz na TELA quando ela nao confere: exibir
    * "Senha incorreta", LIMPAR o campo com SPACE(10) + Refresh e fechar o bloco
    * de senha nova. A limpeza eh transcrita do legado e NAO cai na regra
    * CLAUDE.md #50 (que proibe apagar o que o usuario digitou), porque aqui o
    * campo apagado eh a senha RECUSADA e nao um codigo a reaproveitar - limpar
    * eh justamente o que protege a digitacao seguinte.
    *
    * NAO ha guarda de "campo vazio": o legado tambem compara PADR("", 10) e
    * avisa "Senha incorreta" ao sair do campo em branco. Inventar aqui um
    * EMPTY() que o legado nao tem mudaria o comportamento da tela (PILAR 1).
    *--------------------------------------------------------------------------
    PROCEDURE SenhaLostFocusExec()
        LOCAL loc_cSenha, loc_cMensagem, loc_oErro

        TRY
            loc_cSenha = NVL(THIS.txt_4c_SENHA.Value, "")

            IF THIS.this_oBusinessObject.ValidarSenhaAtual(loc_cSenha)
                THIS.AplicarEstadoSenhaConferida(.T.)
            ELSE
                loc_cMensagem = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cMensagemErro, ""))
                MsgAviso(IIF(EMPTY(loc_cMensagem), "Senha incorreta", loc_cMensagem), ;
                    THIS.Caption)

                THIS.txt_4c_SENHA.Value = SPACE(10)
                THIS.txt_4c_SENHA.Refresh()

                THIS.AplicarEstadoSenhaConferida(.F.)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.SenhaLostFocusExec")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarEstadoSenhaConferida - FUNIL unico dos tres pontos em que o legado
    * mexe no mesmo trio de objetos ("nsenha1.enabled / nsenha2.enabled /
    * saida.ok.enabled"): o Init (tudo desabilitado), o Valid do USUARIO
    * (desabilita) e o Valid da SENHA (habilita ou desabilita).
    *
    * Concentrar isso num metodo so eh a regra CLAUDE.md #40: quem desabilita tem
    * de reabilitar pelo MESMO caminho, senao algum fluxo deixa a tela
    * inutilizavel sem erro nenhum.
    *
    * Os tres alvos JA EXISTEM (txt_4c_NSENHA1/txt_4c_NSENHA2 em
    * ConfigurarCamposRestantes, cmg_4c_Saida em ConfigurarBotoesAcao), mas cada
    * um continua sendo tocado sob guarda de EXISTENCIA porque este funil roda
    * TAMBEM a partir de CarregarDadosIniciais e dos handlers, e nao deve estourar
    * se algum AddObject tiver falhado no CATCH da criacao. Aqui PEMSTATUS eh o
    * teste certo, porque o que se pergunta eh se o membro existe no form (e nao o
    * escopo dele, que eh o caso em que PEMSTATUS engana - regras CLAUDE.md #3 e
    * #34).
    *
    * O botao Confirmar eh alcancado pela VARREDURA de THIS.Controls, e nao pelo
    * nome: o legado tem UM unico CommandGroup (SAIDA, ButtonCount = 2) e o OK eh
    * o Command1, ou seja Buttons(1) - isso eh deterministico no dump. A varredura
    * foi escrita antes de o grupo existir e segue valendo depois dele: ha um
    * unico CommandGroup na tela, entao ela acerta o alvo por construcao.
    *
    * this_lLiberaNovaSenha guarda o estado para os AddObject: os tres controles
    * nascem com o Enabled que esta propriedade indica, em vez de um literal que
    * poderia divergir do estado corrente.
    *
    * par_lLibera - .T. libera a digitacao da nova senha e o Confirmar.
    *
    * PUBLIC: chamado pelos handlers desta fase e pelas fases seguintes.
    *--------------------------------------------------------------------------
    PROCEDURE AplicarEstadoSenhaConferida(par_lLibera)
        LOCAL loc_lLibera, loc_nI, loc_oControle

        loc_lLibera = IIF(VARTYPE(par_lLibera) = "L", par_lLibera, .F.)
        THIS.this_lLiberaNovaSenha = loc_lLibera

        IF PEMSTATUS(THIS, "txt_4c_NSENHA1", 5)
            THIS.txt_4c_NSENHA1.Enabled = loc_lLibera
        ENDIF

        IF PEMSTATUS(THIS, "txt_4c_NSENHA2", 5)
            THIS.txt_4c_NSENHA2.Enabled = loc_lLibera
        ENDIF

        *-- saida.ok.enabled: Buttons(1) do unico CommandGroup da tela
        FOR loc_nI = 1 TO THIS.ControlCount
            loc_oControle = THIS.Controls(loc_nI)

            IF VARTYPE(loc_oControle) = "O"
                IF UPPER(ALLTRIM(loc_oControle.BaseClass)) == "COMMANDGROUP"
                    IF loc_oControle.ButtonCount >= 1
                        loc_oControle.Buttons(1).Enabled = loc_lLibera
                    ENDIF
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarEntradaNovaSenha - SIGMDSEN.NSENHA1.When e SIGMDSEN.NSENHA2.When
    * (as duas PROCEDURE When do dump sao IDENTICAS):
    *
    *   RETORNO = .T.
    *   lcUSUAR = PADR(ThisForm.USUARIO.VALUE,10)
    *   Select crSigCdUsu / Locate
    *   If Padr(ThisForm.SENHA.VALUE,10) <> fCriptografar(crSigCdUsu.SENHAS)
    *       RETORNO = .F.
    *   EndIf
    *   Return (RETORNO)
    *
    * O When reconfere a senha ATUAL no instante em que o foco tenta ENTRAR na
    * caixa, devolvendo .F. para barrar a entrada. Isso eh uma SEGUNDA tranca,
    * independente do Enabled: mesmo que algo libere o campo por engano, sem a
    * senha atual conferida ninguem digita senha nova - exatamente o que esta
    * tela existe para proteger. Por isso o evento mora na subclasse
    * TextBoxNovaSenhaSigmdsen_4c e nao num BINDEVENT (ver ConfigurarCamposRestantes).
    *
    * A comparacao fica no BO (ValidarSenhaAtual), que reposiciona o cursor e
    * decodifica a senha gravada no instante da comparacao - o mesmo metodo que o
    * Valid do campo SENHA usa. Fonte UNICA: as duas trancas nao podem divergir
    * sobre o que eh "senha confere". A chamada reatualiza this_lSenhaConferida e
    * this_cSenhaDigitada no BO, que eh o que o legado tambem faz ao reexecutar a
    * mesma comparacao.
    *
    * O When legado NAO exibe mensagem nenhuma, e este tambem nao: avisar a cada
    * tentativa de focar o campo seria ruido, e o usuario ja foi avisado
    * ("Senha incorreta") quando saiu do campo SENHA.
    *
    * lcUSUAR do legado eh atribuida e nunca lida (nem no When, nem depois):
    * variavel morta, nao se transcreve.
    *
    * Ret: .T. libera o foco a entrar no campo, .F. barra.
    *
    * PUBLIC: chamado de FORA da classe (pela subclasse de TextBox). Metodo
    * PROTECTED aqui estouraria "Property ... is not found" em runtime, e o
    * PEMSTATUS que cerca a chamada nao protegeria - ele so testa existencia, nao
    * escopo (regras #3 e #51).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarEntradaNovaSenha()
        LOCAL loc_lPermite, loc_oErro
        loc_lPermite = .F.

        TRY
            DO CASE
                CASE VARTYPE(THIS.this_oBusinessObject) != "O"
                    *-- Sem BO nao ha como conferir - barra, que eh o lado seguro
                    loc_lPermite = .F.

                CASE !PEMSTATUS(THIS, "txt_4c_SENHA", 5)
                    loc_lPermite = .F.

                OTHERWISE
                    loc_lPermite = THIS.this_oBusinessObject.ValidarSenhaAtual( ;
                        NVL(THIS.txt_4c_SENHA.Value, ""))
            ENDCASE
        CATCH TO loc_oErro
            *-- Erro TECNICO (ValidarSenhaAtual trata os casos previstos no
            *-- proprio CATCH dele e nunca deixa excecao escapar): exibe UMA vez
            *-- e barra a entrada. A trava existe porque o When roda a cada
            *-- tentativa de focar o campo - ver this_lErroEntradaExibido.
            IF !THIS.this_lErroEntradaExibido
                THIS.this_lErroEntradaExibido = .T.
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em Formsigmdsen.ValidarEntradaNovaSenha")
            ENDIF

            loc_lPermite = .F.
        ENDTRY

        RETURN loc_lPermite
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarEventosBotoesAcao - Liga os DOIS Click que o legado escreve nos
    * botoes do CommandGroup SAIDA:
    *
    *   SIGMDSEN.SAIDA.OK.Click      -> BtnConfirmarClick (grava a senha nova)
    *   SIGMDSEN.SAIDA.CANCELA.Click -> BtnCancelarClick  (desfaz e fecha)
    *
    * O bind eh em Buttons(N) e NAO no CommandGroup: cada botao do legado tem o
    * PROPRIO Click, com codigo completamente diferente, e amarrar o grupo
    * obrigaria a despachar por .Value. Padrao ja usado no projeto -
    * Formsigtosen.VincularEventos liga BINDEVENT(THIS.obj_4c_SAIDA.Buttons(1),
    * "Click", ...).
    *
    * O TERCEIRO Click do dump - SIGMDSEN.SAIDA.Click, o do GRUPO, cujo corpo eh
    * "ThisForm.ENABLED=.F. / ThisForm.VISIBLE=.F. / ThisForm.RELEASE" - NAO eh
    * ligado aqui, de proposito: em VFP9 o Click do grupo so dispara quando o
    * botao acionado NAO tem codigo proprio, e aqui os DOIS tem. No legado ele eh
    * codigo inalcancavel; liga-lo faria a tela tentar fechar DUAS vezes (uma pelo
    * handler do botao, outra pelo do grupo). Nada se perde: o corpo dele eh
    * exatamente o que FecharDialogo() executa no fim dos dois handlers.
    *
    * Roda DEPOIS de ConfigurarBotoesAcao (BINDEVENT em controle que ainda nao
    * existe estoura no ato do bind). Os delegates sao PUBLIC - metodo PROTECTED
    * ligado por BINDEVENT falha em SILENCIO (regra CLAUDE.md #3) - e nao recebem
    * parametro, porque Click nao passa nenhum.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarEventosBotoesAcao()
        LOCAL loc_oErro

        TRY
            IF PEMSTATUS(THIS, "cmg_4c_Saida", 5)
                IF THIS.cmg_4c_Saida.ButtonCount >= 2
                    BINDEVENT(THIS.cmg_4c_Saida.Buttons(1), "Click", THIS, "BtnConfirmarClick")
                    BINDEVENT(THIS.cmg_4c_Saida.Buttons(2), "Click", THIS, "BtnCancelarClick")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.ConfigurarEventosBotoesAcao")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Transfere para o Business Object o que o OK.Click legado le da
    * TELA no instante do clique:
    *
    *   lcUsuar  = padr(ThisForm.USUARIO.value, 10)
    *   lcSenha1 = fDecriptografar(ThisForm.SENHA.value)    (senha ANTERIOR)
    *   lcSenha2 = fDecriptografar(ThisForm.NSENHA1.value)  (senha NOVA)
    *            e ThisForm.NSENHA2.value no DO CASE de conferencia
    *
    * A CODIFICACAO nao acontece aqui: ela eh do BO (CodificarSenha, chamada por
    * ValidarDados), que ainda confere a ida-e-volta antes de liberar a gravacao.
    * Ao form cabe so entregar os valores crus dos quatro campos.
    *
    * Duas chamadas tem o retorno DESCARTADO de proposito, e nao por descuido:
    *
    *   CarregarUsuario - so roda quando o campo Usuario DIVERGE do usuario ja
    *     carregado no BO (o caminho normal nem entra aqui, porque
    *     UsuarioLostFocus ja carregou). Divergir significaria gravar a senha na
    *     CONTA ERRADA, que eh o pior desfecho possivel desta tela; recarregar
    *     ressincroniza o cursor que Atualizar() vai usar e, de quebra, zera
    *     this_lSenhaConferida no BO - entao uma senha conferida para outro
    *     usuario nao vale para este. Falhando, this_lUsuarioValido fica .F. e
    *     quem RECUSA eh ValidarDados, com a mensagem "Usuario Invalido" do
    *     legado - exibi-la aqui duplicaria o aviso.
    *
    *   ValidarSenhaAtual - refaz a conferencia contra o valor VIVO do campo
    *     SENHA. O par (this_cSenhaDigitada, this_lSenhaConferida) tem de ser
    *     coerente no momento da gravacao: this_cSenhaDigitada eh o que vai para
    *     o HISTORICO (SigSySen.csenhas) e tambem o que ValidarNovaSenha compara
    *     com a senha nova. Atribuir a senha digitada sem reconferir deixaria o
    *     flag valendo para um valor que nao eh mais o do campo. Nao ha custo de
    *     banco: o metodo so le o cursor do usuario, ja carregado. Falhando,
    *     ValidarDados recusa com "Senha incorreta" e aponta this_cCampoFoco para
    *     o campo SENHA (ver TratarRecusaGravacao).
    *
    * Este eh o segundo desvio deliberado de uma linha em relacao ao legado nesta
    * tela - o primeiro esta em UsuarioLostFocusExec - e pela mesma razao: o
    * OK.Click legado NAO reconfere nada antes de gravar.
    *
    * Ret: .T. quando os valores foram transferidos; .F. so em erro TECNICO (a
    *      RECUSA por regra de negocio eh de ValidarDados, no BO).
    *
    * ESCOPO - este metodo eh um HOOK do FormBase, que o declara PROTECTED
    * (formbase.prg:292, junto com BOParaForm na linha 287). Pela regra
    * CLAUDE.md #51, PROTECTED em QUALQUER classe da cadeia prevalece: escrever
    * aqui "PROCEDURE" sem modificador NAO o torna publico. Medido no VFP9 em
    * 2026-12-14 - PEMSTATUS(loForm, "FormParaBO", 2) devolve .T. (protegido).
    * Por isso ele so pode ser chamado de DENTRO da classe, que eh o que
    * BtnConfirmarClick faz (THIS.FormParaBO()); chamada de FORA estoura
    * "Property FORMPARABO is not found", e o PEMSTATUS de existencia nao
    * protege disso - ele so testa existencia, nao escopo (regra #3). Nenhum
    * ponto do harness chama este metodo de fora (conferido em
    * utils\TesteAutomatico.prg), entao nao ha o que alargar.
    *--------------------------------------------------------------------------
    PROCEDURE FormParaBO()
        LOCAL loc_lSucesso, loc_cUsuarioTela, loc_cUsuarioBO, loc_oErro
        loc_lSucesso = .F.

        TRY
            DO CASE
                CASE VARTYPE(THIS.this_oBusinessObject) != "O"
                    MsgErro("Business Object de Mudar Senha n" + CHR(227) + "o est" + ;
                        CHR(225) + " dispon" + CHR(237) + "vel.", THIS.Caption)

                CASE !PEMSTATUS(THIS, "txt_4c_USUARIO", 5) OR ;
                     !PEMSTATUS(THIS, "txt_4c_SENHA", 5) OR ;
                     !PEMSTATUS(THIS, "txt_4c_NSENHA1", 5) OR ;
                     !PEMSTATUS(THIS, "txt_4c_NSENHA2", 5)
                    MsgErro("Os campos da tela n" + CHR(227) + "o foram criados: " + ;
                        "nada pode ser gravado.", THIS.Caption)

                OTHERWISE
                    loc_cUsuarioTela = ALLTRIM(NVL(THIS.txt_4c_USUARIO.Value, ""))
                    loc_cUsuarioBO   = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cUsuario, ""))

                    *-- Legado: lcUsuar = padr(ThisForm.USUARIO.value, 10) - a
                    *-- tela eh a fonte. So recarrega quando diverge (ver acima).
                    IF !(PADR(loc_cUsuarioTela, 10) == PADR(loc_cUsuarioBO, 10))
                        THIS.this_oBusinessObject.CarregarUsuario(loc_cUsuarioTela)
                    ENDIF

                    *-- Legado: lcSenha1 = fDecriptografar(ThisForm.SENHA.value)
                    THIS.this_oBusinessObject.ValidarSenhaAtual(NVL(THIS.txt_4c_SENHA.Value, ""))

                    *-- Legado: ThisForm.NSENHA1.value / ThisForm.NSENHA2.value
                    THIS.this_oBusinessObject.this_cSenhaNova1 = NVL(THIS.txt_4c_NSENHA1.Value, "")
                    THIS.this_oBusinessObject.this_cSenhaNova2 = NVL(THIS.txt_4c_NSENHA2.Value, "")

                    loc_lSucesso = .T.
            ENDCASE
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.FormParaBO")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - O caminho INVERSO de FormParaBO: o unico ponto em que o legado
    * escreve na TELA um valor vindo de dado carregado.
    *
    *   Init: m.pcUsuario = m.usuar
    *         .Usuario.Value = m.pcUsuario
    *
    * Fonte UNICA do pre-preenchimento: antes desta fase a atribuicao estava
    * copiada nos DOIS ramos de CarregarDadosIniciais (modo de teste e modo
    * normal), e duas copias do mesmo mapeamento divergem no primeiro campo novo
    * (CLAUDE.md #44, item 6). Agora os dois ramos chamam este hook.
    *
    * Os OUTROS TRES campos ficam de fora, e isso eh transcricao, nao omissao: o
    * legado NUNCA escreve valor nenhum em SENHA/NSENHA1/NSENHA2 a partir de dado
    * - as unicas atribuicoes que o dump faz nesses tres campos sao ".value =
    * space(10)", isto eh, LIMPEZA (ver LimparCampos e SenhaLostFocusExec). Ha
    * motivo de seguranca para que continue assim: o BO guarda this_cSenhaDigitada
    * e this_cSenhaNova1/2 (o que o usuario digitou, EM CLARO) para poder gravar o
    * historico, e devolve-los a tela repovoaria com senha viva caixas que o
    * legado acabou de limpar de proposito. PasswordChar = "*" esconde o texto na
    * tela, nao o valor da property.
    *
    * ALLTRIM (e nao PADR(...,10)) por fidelidade ao que a tela ja fazia antes
    * desta fase: CarregarUsuario normaliza o argumento com ALLTRIM + PADR(...,10)
    * internamente, entao as duas formas consultam o mesmo registro, mas a sem
    * padding eh a que o campo de MaxLength 10 exibe sem brancos a direita.
    *
    * ESCOPO - hook do FormBase, que o declara PROTECTED (formbase.prg:287, ao
    * lado de LimparCampos na 283 e FormParaBO na 292). Pela regra CLAUDE.md #51
    * o PROTECTED de QUALQUER classe da cadeia prevalece, entao escrever
    * "PROCEDURE" sem modificador NAO o torna publico - a chamada so pode partir
    * de DENTRO da classe, que eh o caso dos dois call sites
    * (CarregarDadosIniciais). FormBase.Cancelar() tambem o chama, mas este form
    * nao usa esse caminho (BtnCancelarClick fecha o dialogo direto); se usasse, o
    * efeito seria o correto - repor o usuario logado no campo.
    *--------------------------------------------------------------------------
    PROCEDURE BOParaForm()
        LOCAL loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                IF PEMSTATUS(THIS, "txt_4c_USUARIO", 5)
                    THIS.txt_4c_USUARIO.Value = ;
                        ALLTRIM(NVL(THIS.this_oBusinessObject.this_cUsuario, ""))
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.BOParaForm")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - O bloco de limpeza que o OK.Click legado repete, IDENTICO,
    * nos DOIS ramos de recusa (um apos o DO CASE das quatro regras da senha
    * nova, outro apos a consulta ao historico de senhas):
    *
    *   With ThisForm.NSENHA2 / .value=space(10) / .refresh / endWith
    *   With ThisForm.NSENHA1 / .value=space(10) / .refresh / .setfocus / endWith
    *
    * Escrito UMA vez aqui; TratarRecusaGravacao delega. O .setfocus NAO entra:
    * ele nao eh limpeza e, diferente do legado, nem sempre vai para NSENHA1 -
    * o alvo depende de QUAL regra foi violada (ver TratarRecusaGravacao).
    *
    * Limpa exatamente os DOIS campos que o legado limpa neste bloco, e nao
    * "todos os campos da tela":
    *   USUARIO - eh a IDENTIDADE do registro, preenchida pelo sistema com o
    *             usuario logado (BOParaForm), nao digitada para ser descartada;
    *             o legado nunca a limpa.
    *   SENHA   - limpa SO pelo proprio Valid dela, quando a senha atual nao
    *             confere (SenhaLostFocusExec), e nesse caminho o legado tambem
    *             retranca o bloco da senha nova. Limpa-la aqui apagaria uma
    *             senha JA CONFERIDA e obrigaria o usuario a redigita-la a cada
    *             recusa da senha NOVA - comportamento que o legado nao tem.
    *
    * Apagar estas duas caixas NAO cai na regra CLAUDE.md #50 (que proibe apagar
    * o que o usuario digitou): o que se apaga eh a senha RECUSADA, que nao pode
    * ser reaproveitada nem reexibida - diferente do caso da #50, onde o apagado
    * era um codigo valido a reaproveitar no lookup.
    *
    * ESCOPO - hook do FormBase (formbase.prg:283), PROTECTED pela cadeia de
    * heranca (regra #51), como BOParaForm e FormParaBO. Chamado so de dentro da
    * classe. FormBase.Novo() tambem o chama, mas esta tela nunca inclui registro
    * (o BO recusa Inserir), entao esse caminho nao se aplica.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCampos()
        LOCAL loc_oErro

        TRY
            *-- Legado: NSENHA2 primeiro, NSENHA1 depois (a ordem do dump)
            IF PEMSTATUS(THIS, "txt_4c_NSENHA2", 5)
                THIS.txt_4c_NSENHA2.Value = SPACE(10)
                THIS.txt_4c_NSENHA2.Refresh()
            ENDIF

            IF PEMSTATUS(THIS, "txt_4c_NSENHA1", 5)
                THIS.txt_4c_NSENHA1.Value = SPACE(10)
                THIS.txt_4c_NSENHA1.Refresh()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.LimparCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnConfirmarClick - SIGMDSEN.SAIDA.OK.Click (Buttons(1), rotulo "Confimar"
    * no legado, com o typo de fabrica preservado na Fase 6).
    *
    * O Click legado faz, nesta ordem: le os quatro campos da tela; roda o DO CASE
    * das quatro regras da senha nova; consulta o historico de senhas quando
    * crSigCdPac.nTenSenhas > 0; e, passando tudo, grava a troca (Replace +
    * Insert Into SigSySen + UpDate + Commit, com RollBack se algum passo falhar),
    * avisando "Erro de Processamento" quando nao da certo. Recusando em QUALQUER
    * ponto, limpa as duas caixas da senha nova e devolve o foco a NSENHA1.
    *
    * A divisao de trabalho na arquitetura nova:
    *   FormParaBO ............ entrega os valores dos campos (acima)
    *   BO.ValidarDados ....... as quatro regras (ValidarNovaSenha), a codificacao
    *                           e o historico (SenhaJaUtilizada) - a ORDEM eh a do
    *                           legado e a mensagem exibida eh a primeira que casa
    *   BO.Atualizar .......... UPDATE em SigCdUsu + INSERT em SigSySen no MESMO
    *                           lote atomico, com o "Erro de Processamento" do
    *                           legado em this_cMensagemErro
    *   BusinessBase.Salvar ... encadeia os dois e EXIBE a falha (ExibirFalha),
    *                           marcando this_lErroExibido
    *
    * Por isso NAO ha MsgErro repetido no ramo de recusa: a base ja exibiu (regra
    * CLAUDE.md #20). O ELSE existe pelo que o legado faz ALEM da mensagem -
    * limpar as caixas e reposicionar o foco (TratarRecusaGravacao) - e o MsgErro
    * de reserva so dispara se a base, por algum caminho, nao tiver exibido nada.
    *
    * EditarRegistro() antes de Salvar(): BusinessBase.Salvar() RECUSA fora de
    * modo de edicao ("Nao esta em modo de edicao"). O legado nao tem o conceito -
    * esta tela so existe para ALTERAR - entao o modo eh ligado no proprio
    * clique. Nunca NovoRegistro(): o BO recusa Inserir, porque esta tela nao cria
    * usuario.
    *
    * Sem RETURN dentro do TRY (regra CLAUDE.md #1): o desfecho vai na flag
    * loc_lGravou e o FECHO da tela fica DEPOIS do ENDTRY, porque THIS.Release()
    * destroi o proprio objeto e nenhuma linha pode tocar THIS depois dele - por
    * isso o tipo de abertura eh lido para uma LOCAL no inicio.
    *
    * PUBLIC: ligado por BINDEVENT ao Click de Buttons(1) (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnConfirmarClick()
        LOCAL loc_lGravou, loc_cTipo1, loc_cMensagem, loc_oErro
        loc_lGravou = .F.
        loc_cTipo1  = ALLTRIM(NVL(THIS.this_cTipo1, "1"))

        TRY
            DO CASE
                CASE VARTYPE(THIS.this_oBusinessObject) != "O"
                    MsgErro("Business Object de Mudar Senha n" + CHR(227) + "o est" + ;
                        CHR(225) + " dispon" + CHR(237) + "vel.", THIS.Caption)

                CASE !THIS.FormParaBO()
                    *-- Erro TECNICO, ja exibido por FormParaBO. As caixas da
                    *-- senha nova NAO sao limpas: nada chegou a ser validado nem
                    *-- gravado, e apagar o que o usuario digitou neste caso seria
                    *-- o defeito da regra CLAUDE.md #50.
                    loc_lGravou = .F.

                CASE !THIS.this_oBusinessObject.EditarRegistro()
                    loc_cMensagem = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cMensagemErro, ""))
                    MsgErro(IIF(EMPTY(loc_cMensagem), ;
                        "N" + CHR(227) + "o foi poss" + CHR(237) + "vel entrar em modo de " + ;
                        "altera" + CHR(231) + CHR(227) + "o.", loc_cMensagem), THIS.Caption)

                OTHERWISE
                    loc_lGravou = THIS.this_oBusinessObject.Salvar()

                    IF !loc_lGravou
                        *-- A base exibe a falha em TODO caminho de recusa (regra
                        *-- #20); este MsgErro so cobre o caminho em que ela, por
                        *-- algum motivo, nao exibiu - e corresponde ao
                        *-- "Erro de Processamento" do legado.
                        IF !THIS.this_oBusinessObject.this_lErroExibido
                            MsgErro("Erro de Processamento", THIS.Caption)
                        ENDIF

                        THIS.TratarRecusaGravacao()
                    ENDIF
            ENDCASE
        CATCH TO loc_oErro
            loc_lGravou = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.BtnConfirmarClick")
        ENDTRY

        IF loc_lGravou
            *-- Legado: If ThisForm.pcTipo1 == '2' / Set SysMenu On /
            *-- Do SigMenFin.Prg - troca OBRIGATORIA no login, e so depois de
            *-- gravada a senha o sistema abre o menu principal. O par
            *-- "SET SYSMENU TO DEFAULT + CriarMenuPrincipal()" eh o equivalente
            *-- do sistema novo (mesma transcricao de Formsigtosen): TO DEFAULT
            *-- repoe os 7 pads nativos e ja faz o "Set SysMenu On" implicito, e
            *-- CriarMenuPrincipal soma os pads da aplicacao.
            IF loc_cTipo1 == "2"
                SET SYSMENU TO DEFAULT
                CriarMenuPrincipal()
            ENDIF

            THIS.FecharDialogo()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - SIGMDSEN.SAIDA.CANCELA.Click (Buttons(2), "Cancelar",
    * Cancel = .T. - eh tambem o que o ESC aciona):
    *
    *   ThisForm.poDatamgr1.RollBack()
    *   ThisForm.ENABLED = .F. / ThisForm.VISIBLE = .F. / ThisForm.RELEASE
    *   If ThisForm.pcTipo1 == '2'
    *       Do pEncerrar
    *   EndIf
    *
    * ROLLBACK - o legado desfaz na conexao PRIVADA do form (poDataMgr1, criada no
    * Init dele). Aqui a conexao eh o gnConnHandle COMPARTILHADO por toda a
    * aplicacao, e um SQLROLLBACK nele descartaria tambem o trabalho em aberto de
    * qualquer outra tela aberta na mesma sessao - estrago silencioso e
    * irreversivel. Nao ha o que desfazer desta tela: Atualizar() abre, fecha e
    * efetiva (ou desfaz) a propria transacao dentro de UM SQLEXEC atomico, e
    * fracassando ja executa o proprio ROLLBACK. O que resta do RollBack legado eh
    * o descarte do estado de edicao, que eh CancelarEdicao() no BO.
    *
    * ENCERRAMENTO no tipo '2' - "Do pEncerrar" encerra a aplicacao: a troca de
    * senha era OBRIGATORIA e desistir dela significa nao entrar no sistema.
    * pEncerrar NAO foi portada e NAO existe neste projeto (varrido em
    * 2026-12-14: zero pencerrar.prg e zero PROCEDURE pEncerrar em projeto\app e
    * em Framework), entao "DO pEncerrar" aqui estouraria em RUNTIME com
    * "File 'pencerrar.prg' does not exist" (regra CLAUDE.md #13). O encerramento
    * equivalente do sistema novo eh CLEAR EVENTS: o READ EVENTS de
    * start\main.prg devolve o controle e main.prg segue para
    * DesconectarBancoDados / LimparVariaveisPublicas / QUIT. Vai SEM a pergunta
    * "Deseja realmente sair do sistema?" de SairSistema() - o legado nao
    * pergunta, e perguntar aqui deixaria o usuario preso numa tela que ele
    * acabou de cancelar.
    *
    * O fecho vem ANTES do encerramento, como no legado, e o tipo de abertura eh
    * lido para uma LOCAL antes do Release(): depois dele nenhuma linha pode tocar
    * THIS.
    *
    * PUBLIC: ligado por BINDEVENT ao Click de Buttons(2) (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_cTipo1, loc_oErro

        loc_cTipo1 = ALLTRIM(NVL(THIS.this_cTipo1, "1"))

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject.CancelarEdicao()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.BtnCancelarClick")
        ENDTRY

        THIS.FecharDialogo()

        IF loc_cTipo1 == "2"
            SET SYSMENU TO DEFAULT
            CLEAR EVENTS
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarRecusaGravacao - O que o legado faz na TELA quando o OK.Click recusa.
    * O bloco aparece DUAS vezes no Click legado, identico (uma apos o DO CASE das
    * quatro regras, outra apos a consulta ao historico de senhas):
    *
    *   With ThisForm.NSENHA2 / .value=space(10) / .refresh / endWith
    *   With ThisForm.NSENHA1 / .value=space(10) / .refresh / .setfocus / endWith
    *
    * Escrito UMA vez aqui porque eh a mesma regra: os dois ramos de recusa do
    * legado terminam no mesmo estado de tela. A LIMPEZA propriamente dita mora
    * em LimparCampos (hook do FormBase), que eh a fonte unica do bloco
    * "space(10) + refresh"; o que sobra neste metodo eh a parte que o legado NAO
    * repete igual - o destino do foco.
    *
    * O FOCO segue this_cCampoFoco, que o BO preenche junto com a mensagem - fonte
    * UNICA: quem decide a regra violada decide para onde o usuario volta. O
    * legado so conhece NSENHA1 porque o OK.Click dele nao reconfere a senha
    * atual; como FormParaBO reconfere (ver la), surgiu um desfecho a mais -
    * "Senha incorreta", com this_cCampoFoco = "SENHA". Nesse caso o bloco da
    * senha nova tem de ser RETRANCADO pelo FUNIL (regra CLAUDE.md #40), senao
    * NSENHA1/NSENHA2 e o Confirmar ficariam habilitados sem senha conferida - e o
    * SetFocus tem de ir para SENHA, nao para uma caixa que acabou de ser
    * desabilitada.
    *
    * Cada SetFocus vai sob guarda de Enabled + Visible: SetFocus em controle
    * desabilitado estoura em runtime.
    *
    * PUBLIC: chamado por BtnConfirmarClick e alcancavel pelo harness (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE TratarRecusaGravacao()
        LOCAL loc_cFoco, loc_oErro

        TRY
            loc_cFoco = ""
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                loc_cFoco = UPPER(ALLTRIM(NVL(THIS.this_oBusinessObject.this_cCampoFoco, "")))
            ENDIF

            *-- Legado: NSENHA2 e NSENHA1 voltam a space(10) + refresh.
            *-- Fonte UNICA em LimparCampos - o mesmo bloco aparece nos DOIS
            *-- ramos de recusa do OK.Click legado.
            THIS.LimparCampos()

            IF loc_cFoco == "SENHA"
                *-- A senha ATUAL deixou de conferir: retranca o trio pelo funil
                *-- e devolve o foco ao campo que precisa ser redigitado.
                THIS.AplicarEstadoSenhaConferida(.F.)

                IF PEMSTATUS(THIS, "txt_4c_SENHA", 5)
                    IF THIS.txt_4c_SENHA.Enabled AND THIS.txt_4c_SENHA.Visible
                        THIS.txt_4c_SENHA.SetFocus()
                    ENDIF
                ENDIF
            ELSE
                *-- Legado: .setfocus em NSENHA1
                IF PEMSTATUS(THIS, "txt_4c_NSENHA1", 5)
                    IF THIS.txt_4c_NSENHA1.Enabled AND THIS.txt_4c_NSENHA1.Visible
                        THIS.txt_4c_NSENHA1.SetFocus()
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro em Formsigmdsen.TratarRecusaGravacao")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * FecharDialogo - O fecho que o legado repete nos TRES Click de SAIDA:
    *
    *   ThisForm.ENABLED = .F. / ThisForm.VISIBLE = .F. / ThisForm.RELEASE
    *
    * Release() e nao Hide(): o chamador deste dialogo nao le propriedade nenhuma
    * depois do Show() - no tipo '2' eh o PROPRIO form que abre o menu principal -
    * entao nao ha estado a preservar e destruir eh o que o legado faz. (Hide()
    * seria obrigatorio no caso oposto, de dialogo que DEVOLVE valor ao pai.)
    *
    * Metodo unico porque os dois handlers terminam nele, e porque quem o chama
    * tem de saber que NENHUMA linha pode tocar THIS depois - por isso os dois
    * leem this_cTipo1 para uma LOCAL antes de chamar.
    *
    * PUBLIC: chamado pelos dois handlers e alcancavel pelo harness (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE FecharDialogo()
        THIS.Enabled = .F.
        THIS.Visible = .F.
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Nenhum cursor eh aberto diretamente pelo FORM (os cursores
    * desta tela - cursor_4c_Usuario/cursor_4c_Param/cursor_4c_HistSenha -
    * pertencem ao sigmdsenBO e sao dele a responsabilidade de fechar). A
    * restauracao de menu apos form modal (regra "menu encolhe", Erro58) ja
    * esta em FormBase.Destroy() - DODEFAULT() tem de ser a ULTIMA linha para
    * ela rodar.
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        DODEFAULT()
    ENDPROC

ENDDEFINE


*==============================================================================
* TextBoxNovaSenhaSigmdsen_4c - as DUAS caixas da senha nova (NSENHA1 e NSENHA2)
*
* Hospeda o unico evento que o legado poe nesses campos, e ele eh so o retorno:
*
*     SIGMDSEN.NSENHA1.When -> Return (RETORNO)
*     SIGMDSEN.NSENHA2.When -> Return (RETORNO)
*
* UMA classe serve aos DOIS campos porque as duas PROCEDURE When do dump sao
* identicas linha a linha (conferido em tasks\task866\
* sigmdsen_form_codigo_fonte.txt, registros 10 e 11): mesma regra, escrita uma
* vez. Criar uma segunda subclasse so para o NSENHA2 seria duplicacao sem
* diferenca de comportamento - no sibling FormSigOpCts ha duas porque la a
* segunda caixa tem um Valid a mais, o que nao acontece aqui.
*
* Evento cujo RETORNO eh o mecanismo nao pode ser ligado por BINDEVENT: o VFP9
* descarta o valor devolvido pelo delegate, e o .F. que impede o foco de ENTRAR
* no campo viraria no-op silencioso - as caixas aceitariam digitacao sem a senha
* atual ter sido provada. Embutir na subclasse eh o padrao canonico para esse
* caso (regra CLAUDE.md #46; referencias FormSigOpCts.TextBoxSenhaNovaSigOpCts_4c
* e FormSigOpCrd.TextBoxFaixaSigOpCrd_4c).
*
* A classe NAO decide nada: despacha para o metodo PUBLIC do form, onde a regra
* do legado esta transcrita - a logica fica em UM lugar e alcancavel pelo
* harness. O PEMSTATUS antes da chamada cobre o reaproveitamento da classe num
* form que nao tenha o metodo: ali o When vira no-op em vez de estourar
* "Property ... is not found".
*
* When nao recebe parametro (ao contrario de KeyPress, regra #3), por isso a
* assinatura eh vazia.
*==============================================================================
DEFINE CLASS TextBoxNovaSenhaSigmdsen_4c AS TextBox

    FUNCTION When()
        IF PEMSTATUS(THISFORM, "ValidarEntradaNovaSenha", 5)
            RETURN THISFORM.ValidarEntradaNovaSenha()
        ENDIF

        RETURN .T.
    ENDFUNC

ENDDEFINE
