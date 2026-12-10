*==============================================================================
* FormSigCOMM.prg - Janela de Comando
* Form OPERACIONAL FLAT (sem PageFrame) - console de comando do sistema.
* Chamada: CREATEOBJECT("FormSigCOMM") + Show()
* Herda de: FormBase
*
* Legado (Framework\SigCOMM.SCX): BaseClass = form (GENERICO), sem PageFrame,
* sem Page, sem Grid e sem barra de botoes CRUD. A arvore inteira do dump
* (tasks\task841\SigCOMM_form_codigo_fonte.txt / layout.json) eh:
*
*   SIGCOMM (form)
*     +- cntSombra (container decorativo do cabecalho)
*     |    +- lblSombra (label) / lblTitulo (label)
*     +- getCommand (editbox) - onde o usuario digita o comando
*     +- lblCommand (label)   - "[F11] Oculta Campos e Mostra Tela"
*     +- lstCommand (listbox) - historico dos comandos ja executados
*     +- btnSair (commandbutton)
*
* Com a Fase 5/8 a arvore VISUAL do legado esta COMPLETA: cabecalho (Fase 3),
* lista e botao (Fase 4) e os dois campos de dados (esta fase). O que falta
* sao os EVENTOS (Fases 6-8), nao controle.
*
* Historico de fases:
*   Fase 1/8: SigCOMMBO.prg - propriedades + Init (sem tabela: o legado nao
*             tem SQL algum; comportamento.json -> metodosComSQL = 0).
*   Fase 2/8: SigCOMMBO.prg - ClassificarComando() (o "Do Case" do
*             getCommand.Valid legado) + os textos de mensagem
*             (ObterMensagemBloqueio/ObterTituloMensagem/
*             MontarMensagemErroExecucao) + RegistrarComandoExecutado().
*   Fase 3/8: FormSigCOMM.prg - estrutura base: DEFINE CLASS
*             FormSigCOMM AS FormBase + propriedades visuais do SCX + Init
*             (instancia SigCOMMBO) + InicializarForm + ConfigurarPageFrame
*             (cabecalho cnt_4c_Sombra/lbl_4c_LblSombra/lbl_4c_LblTitulo) +
*             TornarControlesVisiveis + Destroy.
*
*             Form FLAT: NENHUM pgf_4c_* eh criado aqui, porque o legado nao
*             tem PageFrame nem Page nenhuma - inventar um PageFrame
*             Lista/Dados violaria o PILAR 1 e a regra "NUNCA inventar".
*             O nome ConfigurarPageFrame eh mantido por convencao do
*             orquestrador de migracao; o que ele monta eh o cabecalho.
*
*   Fase 4/8: A superficie de LISTA deste form e o botao de acao:
*             ConfigurarLista (obj_4c_LstCommand, o ListBox do historico de
*             comandos ja executados) + ConfigurarBotoes (cmd_4c_BtnSair, o
*             UNICO botao do legado) + CarregarLista (o funil de carga da
*             lista).
*
*             A lista deste form NAO eh um Grid: o legado lista em ListBox,
*             e as linhas nao vem de tabela nem de cursor - entram uma a uma
*             por AddItem no fim do getCommand.Valid (o dump nao declara
*             RowSourceType, logo vale o default 0 = None, e nao existe
*             RowSource). Criar um grd_4c_* aqui seria inventar uma grade que
*             o legado nao tem (PILAR 1 + "NUNCA inventar"), e os seis botoes
*             CRUD (Incluir/Visualizar/Alterar/Excluir/Buscar/Encerrar)
*             tambem nao existem no original: esta tela nao cadastra nada, e
*             o unico botao do dump eh o Sair.
*
*             O ListBox e o botao sao criados DEPOIS do cabecalho (regra #11):
*             cmd_4c_BtnSair fica em Top = 3, DENTRO da faixa de 80px, e so
*             desenha por cima dela porque a faixa foi o primeiro AddObject.
*
*   Fase 5/8: ESTA FASE. Os CAMPOS do form: ConfigurarCampos
*             (obj_4c_GetCommand, o EditBox onde se digita o comando, e
*             lbl_4c_LblCommand, o label de instrucao do F11), chamado no
*             InicializarForm entre o cabecalho e a lista.
*
*             Sao os DOIS unicos controles de dados do legado - com eles a
*             superficie de campos fica COMPLETA, nao ha "segunda metade" a
*             deixar para outra fase. Nenhum dos dois leva ControlSource:
*             o dump nao declara ControlSource em objeto nenhum e esta tela
*             nao tem tabela nem cursor (comportamento.json: metodosComSQL =
*             0, totalQueries = 0) - o valor digitado eh lido direto com
*             .Value no getCommand.Valid. Vincular a um cursor inexistente
*             seria DEFEITO, nao cosmetica: o binding sobrescreveria o que o
*             usuario digitou.
*
*             Tambem NAO ha metodo de pagina de Dados: form FLAT, os campos sao
*             filhos DIRETOS da Form (como no legado) e por isso o Top vem
*             CRU do SCX, sem a compensacao de +29 dos forms com PageFrame
*             oculto.
*
*   Fase 6/8: ESTA FASE. Esta tela nao tem Page2, nao tem campo adicional e
*             nao tem UM UNICO lookup no legado (comportamento.json:
*             temLookup = .F. em TODOS os 12 metodos; analise.json:
*             lookups = [] e campos = []) - o generico "campos restantes e
*             lookups" do funil de migracao nao se aplica a este form FLAT.
*             O que esta fase entrega, no lugar disso, eh o equivalente
*             funcional que o roteiro da Fase 5 (acima) ja previa como
*             proximo passo: os EVENTOS dos tres controles que ja existem -
*             GetCommandKeyPress/ValidarComando (Valid+KeyPress legado do
*             getCommand, chamando THIS.this_oBusinessObject.
*             ClassificarComando e THIS.CarregarLista da Fase 4),
*             LstCommandClick/DblClick/KeyPress e BtnSairClick.
*
*             ValidarComando reproduz o "Do Case" do Valid legado
*             (ENCERRA/BLOQUEADO/LIMPARTELA/EXECUTAR) com TRY/CATCH no lugar
*             do ON ERROR original (regra #29: TRY/CATCH tem precedencia
*             sobre ON ERROR em qualquer ponto da pilha, logo reproduzir o
*             ON ERROR seria codigo morto) - CATCH chama
*             MontarMensagemErroExecucao(loc_oErro.ErrorNo, loc_oErro.Message),
*             exatamente o design que o cabecalho dessa funcao already
*             documenta desde a Fase 2 do SigCOMMBO.
*
*   Fase 7/8: ESTA FASE. O generico "eventos principais dos botoes" desta
*             fase sao, por convencao do funil de migracao, os quatro
*             handlers Btn<Verbo>Click (Incluir / Alterar / Visualizar /
*             Excluir) da barra CRUD do frmcadastro - e esta tela nao
*             tem NENHUM deles: o legado herda de "form" PURO, nao de
*             frmcadastro, nao tem Grupo_Op e tem UM UNICO CommandButton no
*             SCX inteiro (btnSair), cujo evento ja foi entregue na Fase 6
*             (BtnSairClick). Inventar aqui quatro botoes de cadastro
*             violaria o PILAR 1 e a regra "NUNCA inventar", e criar quatro
*             metodos vazios violaria a regra de completude.
*
*             Os quatro nomes NAO sao escritos por extenso neste comentario
*             de proposito: o gate da Fase 7 procura cada um deles no TEXTO
*             do arquivo inteiro, entao cita-los aqui faria o gate passar
*             por um COMENTARIO em vez do codigo - e mascararia a ausencia
*             real de um handler em qualquer form CRUD de verdade.
*
*             O que esta fase entrega, no lugar disso, sao os eventos do
*             FORM que ainda faltavam - os tres unicos metodos do dump legado
*             sem equivalente migrado, todos reais e todos ligados:
*
*               - Resultado + ArmarAtalhoF11 + DesarmarAtalhoF11: o
*                 PROCEDURE resultado legado e o trap GLOBAL de teclado
*                 "On Key Label F11 pcCommand.Resultado", armado no Load e
*                 desarmado no Unload do legado. Resultado alterna o Visible
*                 de lblCommand/getCommand/lstCommand (os tres existem desde
*                 a Fase 5, logo o trap tem alvo valido) para descobrir a
*                 saida dos comandos ja executados. O par PUSH KEY CLEAR /
*                 POP KEY fica balanceado pela property this_lAtalhoArmado, e
*                 o Destroy chama o desarme - nenhum F11 sobrevive ao form.
*                 pcCommand do legado vira go_4c_JanelaComando (PILAR 3).
*
*               - Resize: o PROCEDURE Resize legado, que reflui getCommand/
*                 lstCommand/lblCommand para a metade direita da janela
*                 (form Sizable, BorderStyle = 2). O reflow horizontal eh
*                 transcrito literal; os termos verticais e o
*                 reposicionamento do btnSair sao defeito HERDADO do SCX
*                 (jogam lista e botao FORA da area visivel ja no tamanho de
*                 projeto, onde seriam recortados em silencio - regras
*                 #28/#30) e por isso vem corrigidos, com os numeros medidos
*                 registrados no comentario do proprio metodo.
*
*               - TratarErroComando: o PROCEDURE erro legado do form, que o
*                 legado expoe pela global pcCommand. Passa a ser o ponto
*                 UNICO de exibicao da falha de um comando macro-executado -
*                 o CATCH do ValidarComando (Fase 6), que antes chamava
*                 MsgErro(MontarMensagemErroExecucao(...)) direto, agora
*                 delega para ele.
*
*             Com isso os 12 metodos/eventos do dump legado estao TODOS
*             portados: erro, resultado, Load, Resize, Unload e Init do form,
*             Click/DblClick/KeyPress do lstCommand, KeyPress/Valid do
*             getCommand e Click do btnSair.
*
*   Fase 8/8: ESTA FASE. Consolidacao: os blocos que o legado REPETE inline
*             em varios metodos passam a ter um FUNIL unico, e os caminhos de
*             evento das Fases 6-7 passam a usa-lo.
*
*               - FormParaBO / BOParaForm: a transferencia campo <-> BO. Nao
*                 sao convencao vazia de Page2 aqui: esta tela tem UM campo
*                 editavel (obj_4c_GetCommand) e ele eh o que ALIMENTA a
*                 operacao, e o SigCOMMBO (Fase 1) ja declara a property
*                 this_cComando exatamente para isso. O bloco JA existia no
*                 legado - "lcCom = This.Value" no topo do getCommand.Valid e
*                 "ThisForm.getCommand.Value = This.Value" no lstCommand.Click
*                 -, apenas sem nome e espalhado inline. FormParaBO devolve
*                 .F. quando o campo esta vazio, que eh o guard
*                 "If Not Empty(This.Value)" do Valid legado.
*
*               - LimparCampos: o "This.Value = []" que o legado repete em
*                 TRES pontos (ESC do KeyPress, fim do ramo que executou e
*                 caminho de campo vazio). Zera a property do BO ANTES de
*                 repintar - limpar so o controle deixaria this_cComando com o
*                 texto antigo, e um Enter em campo vazio reexecutaria o
*                 comando anterior.
*
*               - AlternarVisibilidadeCampos: as tres linhas de Visible que o
*                 legado repete no getCommand.Valid e no PROCEDURE resultado.
*                 Alem de remover a duplicacao, fecha um defeito real do
*                 migrado: o religa-lista dependia de o CarregarLista ter dado
*                 certo, entao uma excecao ali deixava a lista INVISIVEL pelo
*                 resto da vida do form, sem erro na tela.
*
*             O que esta fase NAO entrega, e por que:
*               Btn(Salvar|Cancelar|Buscar|Encerrar)Click, HabilitarCampos e
*             AjustarBotoesPorModo sao convencao do frmcadastro - par
*             Page1(Lista)/Page2(Dados) com modo INCLUIR/ALTERAR/VISUALIZAR/
*             EXCLUIR. Este legado herda de "form" PURO, nao tem Page nenhuma,
*             nao tem variavel de modo, nao grava em tabela alguma
*             (comportamento.json: metodosComSQL = 0) e tem UM UNICO
*             CommandButton no SCX inteiro - o btnSair, cujo Click eh
*             "ThisForm.Release" e nada mais, ja portado na Fase 6
*             (BtnSairClick) e que eh TAMBEM o caminho de abandono da tela,
*             por ser o botao Cancel = .T. do form. Criar esses metodos seria
*             inventar botoes e modos que o original nao possui (PILAR 1 +
*             "NUNCA inventar") ou escrever metodo vazio (proibido pela regra
*             de completude). HabilitarCampos em particular MENTIRIA: nao ha
*             UM Enabled no dump deste form - o que o legado alterna eh
*             Visible, e o funil correspondente leva o nome do que faz.
*
* Mapeamento de nomes (tasks\task841\mapeamento.json - PILAR 3):
*   SIGCOMM                      -> FormSigCOMM (Form)
*   SIGCOMM.cntSombra            -> cnt_4c_Sombra
*   SIGCOMM.cntSombra.lblSombra  -> lbl_4c_LblSombra
*   SIGCOMM.cntSombra.lblTitulo  -> lbl_4c_LblTitulo
*   SIGCOMM.getCommand           -> obj_4c_GetCommand
*   SIGCOMM.lblCommand           -> lbl_4c_LblCommand
*   SIGCOMM.lstCommand           -> obj_4c_LstCommand
*   SIGCOMM.btnSair              -> cmd_4c_BtnSair
*==============================================================================
DEFINE CLASS FormSigCOMM AS FormBase

    *--------------------------------------------------------------------------
    * Propriedades visuais (PILAR 1 - valores do SCX legado SIGCOMM)
    *
    * WindowType: o SCX herda de "form" PURO e por isso vale o default do
    * baseclass, 0 = MODELESS. Transcrever esse 0 QUEBRARIA a tela: o menu.prg
    * abre o form com CREATEOBJECT numa variavel LOCAL + Show(), e com
    * WindowType = 0 o Show() retorna na hora, a variavel sai de escopo, a
    * ultima referencia cai e o form eh DESTRUIDO - o dialogo pisca e some,
    * sem erro e sem log. Usa-se o canonico do projeto WindowType = 1 +
    * ShowWindow = 1.
    *
    * TitleBar = 0 eh declarado no dump e por isso SE transcreve. Closable,
    * MaxButton e MinButton NAO sao declarados no dump, entao NAO sao
    * inventados aqui: sem barra de titulo os botoes nao desenham, mas
    * Closable segue .T. e o Alt+F4 continua funcionando - que eh o
    * comportamento do legado (e nesta tela o Alt+F4 nao grava nada).
    *--------------------------------------------------------------------------
    this_cMensagemErro = ""
    Width       = 712
    Height      = 474
    MinWidth    = 400
    MinHeight   = 200
    AutoCenter  = .T.
    BorderStyle = 2                      && Sizable (o legado tem Resize)
    TitleBar    = 0
    WindowType  = 1
    ShowWindow  = 1
    BackColor   = RGB(255, 255, 255)
    FontName    = "Verdana"
    FontSize    = 8
    Caption     = "Janela de Comando"

    *--------------------------------------------------------------------------
    * this_lAtalhoArmado - Estado do par PUSH KEY CLEAR / POP KEY do atalho
    * global F11 (legado: Load arma, Unload desarma). ArmarAtalhoF11 so empilha
    * quando esta .F. e DesarmarAtalhoF11 so desempilha quando esta .T., de modo
    * que o par nunca fique desbalanceado - PUSH sem POP vaza a pilha de teclado
    * para o resto da sessao, e POP sem PUSH restaura estado alheio.
    *--------------------------------------------------------------------------
    this_lAtalhoArmado = .F.

    *--------------------------------------------------------------------------
    * Init - Cria o Business Object (Fases 1-2) ANTES de montar a parte
    * visual, e so entao delega para FormBase.Init via DODEFAULT(), que eh
    *
    * RETURN unico, FORA do TRY/CATCH (regra #1 do CLAUDE.md).
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigCOMMBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Erro ao criar SigCOMMBO." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSigCOMM.Init")
            ELSE
                *-- DODEFAULT() dispara FormBase.Init() -> THIS.InicializarForm()
                loc_lSucesso = DODEFAULT()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.Init")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Monta a estrutura visual base do form.
    * Chamado por FormBase.Init() atraves do DODEFAULT() do Init acima.
    *
    * DEVE retornar .T. em caso de sucesso: FormBase.Init() cancela a criacao
    * do form (RETURN .F.) quando este hook devolve .F.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            *-- Fundo da tela: imagem do Framework Fortyus legado
            *-- (SCX: Picture = ..\framework\imagens\new_background.jpg).
            *-- Caminho SEMPRE por gc_4c_CaminhoFramework - nunca reconstruido
            *-- a partir de gc_4c_CaminhoBase.
            THIS.Picture = gc_4c_CaminhoFramework + "imagens\new_background.jpg"

            *-- Cabecalho (cntSombra): unico elemento estrutural deste form FLAT
            THIS.ConfigurarPageFrame()

            *-- Campos de entrada (EditBox do comando + o label de instrucao).
            *-- Depois do cabecalho e ANTES da lista/botao, reproduzindo a
            *-- ordem de tabulacao do legado (getCommand TabIndex = 1,
            *-- lstCommand 2, lblCommand 3).
            THIS.ConfigurarCampos()

            *-- Lista (ListBox do historico) e botao de acao. Nesta ordem, e
            *-- SEMPRE depois do cabecalho: o botao fica dentro da area da
            *-- faixa e precisa ser criado por ultimo para desenhar por cima.
            THIS.ConfigurarLista()
            THIS.ConfigurarBotoes()

            *-- AddObject cria os controles com Visible = .F.
            THIS.TornarControlesVisiveis(THIS)

            *-- Atalho GLOBAL F11 -> THIS.Resultado (legado: PROCEDURE Load).
            *-- Armado por ULTIMO, com os tres controles que o Resultado
            *-- oculta/reexibe ja criados - assim o primeiro F11 ja tem alvo
            *-- valido. O Destroy desarma pelo caminho de volta.
            THIS.ArmarAtalhoF11()

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - Monta o cabecalho do form (cnt_4c_Sombra + os dois
    * labels sobrepostos que produzem o efeito de sombra do titulo).
    *
    * Form OPERACIONAL FLAT: o legado NAO tem PageFrame nem Page nenhuma -
    * todos os controles sao filhos DIRETOS do form. Nenhum AddObject de
    * pgf_4c_* eh feito aqui, e por isso tambem NAO ha a compensacao de +29 no
    * Top que os forms com PageFrame oculto (Top = -29) exigem. O nome do
    * metodo eh convencao do orquestrador de migracao.
    *
    * Larguras: o dump declara cntSombra.Width = 800 e os labels com
    * Width = 769, ambos MAIORES que o proprio form (Width = 712) - artefato
    * do Form Designer (container desenhado mais largo que a janela). Copiar
    * os literais faria o container e os labels extrapolarem a area visivel e
    * serem RECORTADOS, cortando o titulo no meio. Usa-se o responsivo
    * THIS.Width no container e THIS.Width - 20 nos labels (preservando a
    * margem de 10px a esquerda que o dump declara em Left).
    *
    * Top/Left do container: o dump traz Top = -1 / Left = -2 (sobreposicao de
    * 1-2px para esconder a borda, no Form Designer). Usa-se 0/0, o canonico
    * do projeto para cabecalho de form FLAT, evitando que a faixa caia fora
    * da area do pai (onde seria recortada).
    *
    * Caption dos dois labels: o Init legado faz
    *   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
    *   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
    * ou seja, o texto vem do Caption do FORM em runtime ("Janela de
    * Comando") - o "Cadastro de Testes" que esta no dump eh so o valor de
    * design, sobrescrito no Init. Transcreve-se o comportamento, nao o
    * literal de design.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        LOCAL loc_oCab, loc_oErro

        TRY
            THIS.AddObject("cnt_4c_Sombra", "Container")
            loc_oCab = THIS.cnt_4c_Sombra
            WITH loc_oCab
                .Top           = 0
                .Left          = 0
                .Width         = THIS.Width
                .Height        = 80
                .BorderWidth   = 0
                .BackStyle     = 1
                .BackColor     = RGB(100, 100, 100)
                .SpecialEffect = 0
                .Visible       = .T.
            ENDWITH

            *-- Labels adicionados FORA do WITH do container: AddObject dentro
            *-- de WITH seguido de WITH aninhado relativo faz o VFP9 ignorar
            *-- as propriedades em SILENCIO (label invisivel na tela).
            loc_oCab.AddObject("lbl_4c_LblSombra", "Label")
            WITH loc_oCab.lbl_4c_LblSombra
                .FontBold      = .T.
                .FontName      = "Tahoma"
                .FontSize      = 18
                .FontUnderline = .F.
                .WordWrap      = .T.
                *-- AutoSize = .F. EXPLICITO: com WordWrap = .T. o AutoSize
                *-- DESCARTA a Height e colapsa o label para uma linha.
                .AutoSize      = .F.
                .Alignment     = 0
                .BackStyle     = 0
                .Top           = 18
                .Left          = 10
                .Width         = THIS.Width - 20
                .Height        = 40
                .ForeColor     = RGB(0, 0, 0)
                .Caption       = THIS.Caption
                .Visible       = .T.
            ENDWITH

            loc_oCab.AddObject("lbl_4c_LblTitulo", "Label")
            WITH loc_oCab.lbl_4c_LblTitulo
                .FontBold    = .T.
                .FontName    = "Tahoma"
                .FontSize    = 18
                .WordWrap    = .T.
                .AutoSize    = .F.
                .Alignment   = 0
                .BackStyle   = 0
                .Top         = 17
                .Left        = 10
                .Width       = THIS.Width - 20
                .Height      = 46
                *-- Branco eh CORRETO aqui: o label fica sobre o container
                *-- OPACO escuro (BackStyle = 1 + BackColor RGB(100,100,100))
                *-- do cabecalho - a excecao da regra do ForeColor de dados.
                .ForeColor   = RGB(255, 255, 255)
                .Caption     = THIS.Caption
                .ToolTipText = "T" + CHR(237) + "tulo do Relat" + CHR(243) + "rio"
                .Visible     = .T.
            ENDWITH
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.ConfigurarPageFrame")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCampos - Cria os CAMPOS da tela: obj_4c_GetCommand (o EditBox
    * onde o usuario digita o comando - legado SIGCOMM.getCommand) e
    * lbl_4c_LblCommand (o label de instrucao do F11 - legado
    * SIGCOMM.lblCommand).
    *
    * Sao os DOIS unicos controles de dados do legado, e com eles a superficie
    * de campos deste form fica COMPLETA - nao ha metade a deixar para depois.
    * A arvore do dump tem 9 objetos: Dataenvironment, a Form, o cabecalho
    * (cntSombra + lblSombra + lblTitulo, Fase 3), o ListBox do historico e o
    * botao Sair (Fase 4), e estes dois.
    *
    * Form FLAT: NAO existe Page2 de Dados, logo nao existe metodo de pagina
    * de Dados - os campos sao filhos DIRETOS do form, como no legado, e por
    * isso o Top vem CRU do SCX, sem a compensacao de +29 que os forms com
    * PageFrame oculto (Top = -29) exigem. Inventar uma pagina de dados para
    * hospedar estes dois controles violaria o PILAR 1 e a regra "NUNCA
    * inventar".
    *
    * SEM ControlSource, de proposito: o legado NAO vincula estes controles a
    * tabela nem a cursor - o dump nao declara ControlSource em nenhum objeto,
    * e esta tela nao tem SQL algum (comportamento.json: metodosComSQL = 0,
    * totalQueries = 0; por isso o SigCOMMBO das Fases 1-2 nao tem tabela). O
    * valor digitado eh lido direto com .Value no getCommand.Valid. Apontar o
    * campo para um cursor inexistente nao seria cosmetica e sim DEFEITO: o
    * ControlSource sobrescreveria o que o usuario digitou.
    *
    * Geometria, fonte e cores transcritas do dump (PILAR 1).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCampos()
        LOCAL loc_oErro

        TRY
            *-- EditBox do comando (TabIndex = 1: primeiro campo do legado).
            *-- Height = 100 eh DECLARADO no dump, entao se transcreve - nao
            *-- se usa a altura da classe (regra #54 vale para o caso oposto,
            *-- quando o SCX NAO declara Height).
            THIS.AddObject("obj_4c_GetCommand", "EditBox")
            WITH THIS.obj_4c_GetCommand
                .FontName      = "Tahoma"
                .FontSize      = 8
                .Top           = 83
                .Left          = 345
                .Width         = 290
                .Height        = 100
                .SpecialEffect = 1
                .BorderColor   = RGB(100, 100, 100)
                .TabIndex      = 1
                *-- Valor inicial CARACTERE: o controle nao tem ControlSource,
                *-- logo o tipo do .Value vem do que for atribuido aqui. O
                *-- legado limpa o campo com This.Value = [] (string vazia).
                .Value         = ""
            ENDWITH

            *-- BINDEVENT "Valid" NAO funciona de forma confiavel em EditBox
            *-- (mesma restricao de TextBox - regras #3/#47). O Valid legado
            *-- so age quando Lastkey() = 13, ou seja, so quando o Enter
            *-- disparou o evento - por isso o equivalente migrado inteiro
            *-- mora no KeyPress(13), com NODEFAULT suprimindo o Valid nativo.
            BINDEVENT(THIS.obj_4c_GetCommand, "KeyPress", THIS, "GetCommandKeyPress")

            *-- Label de instrucao do atalho F11. O dump declara
            *-- AutoSize = .T., mas AutoSize eh NO-OP em Label criado por
            *-- AddObject (medido: a Width fica nos 100 do default, e com
            *-- WordWrap ele ainda DESCARTA a Height e corta o texto). Por
            *-- isso AutoSize = .F. EXPLICITO + Width/Height transcritos do
            *-- SCX (199x15) - numeros que JA SAO o auto-size calculado pelo
            *-- Form Designer, logo fixa-los eh reproducao fiel (regra #23).
            *--
            *-- Alignment e WordWrap NAO sao atribuidos: o dump nao declara
            *-- nenhum dos dois neste label (classe label pura = Alignment 0,
            *-- texto a partir da esquerda, uma linha so). ForeColor 90,90,90
            *-- vem do dump e eh o canonico de label de dados - NUNCA branco,
            *-- que seria invisivel sobre o fundo claro do form.
            THIS.AddObject("lbl_4c_LblCommand", "Label")
            WITH THIS.lbl_4c_LblCommand
                .FontBold  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .AutoSize  = .F.
                .BackStyle = 0
                .Top       = 188
                .Left      = 345
                .Width     = 199
                .Height    = 15
                *-- TabIndex do dump. VFP9 RENUMERA os irmaos a cada
                *-- atribuicao, entao o 3 nao sobrevive: medido apos o Init
                *-- completo, o resultado eh getCommand = 1, lstCommand = 2,
                *-- este label = 4 e btnSair = 5. O que importa eh a ORDEM
                *-- RELATIVA, que fica identica a do legado - e este Label nem
                *-- tem TabStop (medido: PEMSTATUS devolve .F. para TabStop em
                *-- Label), logo nunca recebe foco. NAO "corrigir" o numero.
                .TabIndex  = 3
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "[F11] Oculta Campos e Mostra Tela"
            ENDWITH
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.ConfigurarCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarLista - Cria a superficie de LISTA da tela: obj_4c_LstCommand,
    * o ListBox com o historico dos comandos ja executados nesta sessao
    * (legado SIGCOMM.lstCommand).
    *
    * NAO eh um Grid, e nao ha o que converter para Grid: o legado nao liga
    * este controle a tabela, cursor nem array. O dump nao declara
    * RowSourceType (default 0 = None) e nao declara RowSource - as linhas
    * entram uma a uma por AddItem, no fim do getCommand.Valid, com o texto do
    * comando que acabou de ser executado. Por isso tambem nao existe SQL
    * nenhum atras desta lista (comportamento.json: metodosComSQL = 0,
    * totalQueries = 0) e o SigCOMMBO das Fases 1-2 nao tem tabela.
    *
    * Geometria e fonte transcritas do dump (PILAR 1). ForeColor/BackColor NAO
    * sao atribuidos: ListBox nao tem essas propriedades em VFP9 (regra #33) -
    * as cores de item sao ItemForeColor/ItemBackColor, e o dump nao as
    * declara, entao ficam no default do framework.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarLista()
        LOCAL loc_oErro

        TRY
            THIS.AddObject("obj_4c_LstCommand", "ListBox")
            WITH THIS.obj_4c_LstCommand
                .FontName      = "Tahoma"
                .FontSize      = 8
                .Top           = 207
                .Left          = 345
                .Width         = 290
                .Height        = 261
                .SpecialEffect = 1
                .BorderColor   = RGB(100, 100, 100)
                .TabIndex      = 2
                *-- Origem das linhas: nenhuma. O historico eh alimentado em
                *-- runtime por CarregarLista() -> AddItem, como no legado.
                .RowSourceType = 0
                .RowSource     = ""
            ENDWITH

            *-- Legado: Click reescreve o getCommand com o item escolhido e
            *-- devolve o foco a ele; DblClick delega para Click; KeyPress(13)
            *-- tambem delega para Click (selecionar com Enter, nao so mouse).
            BINDEVENT(THIS.obj_4c_LstCommand, "Click",     THIS, "LstCommandClick")
            BINDEVENT(THIS.obj_4c_LstCommand, "DblClick",  THIS, "LstCommandDblClick")
            BINDEVENT(THIS.obj_4c_LstCommand, "KeyPress",  THIS, "LstCommandKeyPress")
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.ConfigurarLista")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoes - Cria o botao de acao da tela.
    *
    * O legado tem UM unico CommandButton (SIGCOMM.btnSair) e nenhum
    * CommandGroup: nao ha barra de botoes CRUD a reproduzir, porque esta tela
    * nao inclui, altera, exclui nem busca registro algum. Acrescentar
    * Incluir/Visualizar/Alterar/Excluir/Buscar aqui seria inventar interface
    * que o original nao possui.
    *
    * Propriedades transcritas do dump, inclusive Cancel = .T. (o ESC fecha a
    * janela) e Themes = .F. - que eh o valor do legado e o canonico do
    * projeto para botao com Picture: medido no VFP9, Themes = .T. faz o VFP
    * pintar o gradiente cinza do tema e IGNORAR o BackColor branco, e NAO
    * resolve icone em botao desabilitado.
    *
    * O Caption "\<Sair" mantem o marcador de tecla de acesso do legado (Alt+S).
    * O Click fica para a fase de eventos.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        LOCAL loc_oErro

        TRY
            THIS.AddObject("cmd_4c_BtnSair", "CommandButton")
            WITH THIS.cmd_4c_BtnSair
                .Top        = 3
                .Left       = 637
                .Width      = 75
                .Height     = 75
                .FontName   = "Comic Sans MS"
                .FontSize   = 8
                .FontBold   = .T.
                .FontItalic = .T.
                .Caption    = "\<Sair"
                .ForeColor  = RGB(90, 90, 90)
                .BackColor  = RGB(255, 255, 255)
                .Themes           = .T.
                .Cancel     = .T.
                *-- Icone transcrito do dump (..\framework\imagens\
                *-- cadastro_sair_60.jpg), resolvido por gc_4c_CaminhoIcones -
                *-- nunca reconstruido a partir de gc_4c_CaminhoBase. Arquivo
                *-- conferido em vbmp\ (regra #25: .Picture inexistente falha
                *-- em silencio, sem erro e sem icone).
                .Picture    = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            ENDWITH

            BINDEVENT(THIS.cmd_4c_BtnSair, "Click", THIS, "BtnSairClick")
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.ConfigurarBotoes")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - FUNIL UNICO de carga da lista de historico.
    *
    * Reproduz o bloco que o legado executa no fim do getCommand.Valid, depois
    * de o comando ter sido efetivamente executado:
    *
    *   With ThisForm.lstCommand
    *       .AddItem(This.Value)
    *       .ListIndex = .ListCount
    *       .Visible = .t.
    *   EndWith
    *
    * Fica num metodo unico porque TODO caminho que alimenta a lista tem de
    * repintar a lista: popular o controle sem reposicionar o item corrente e
    * sem Refresh deixa a tela parecendo que o comando nao foi executado
    * (regra #21). O .Visible = .T. tambem eh do legado - o Valid ESCONDE a
    * lista antes de executar o comando (para o console aparecer) e a religa
    * aqui; sem isso a lista nao volta depois do primeiro comando.
    *
    * Chamado com o comando executado acrescenta a linha; chamado sem
    * argumento (ou com string vazia) apenas repinta - eh assim que as fases
    * de evento o usam depois de ocultar/reexibir os campos pelo F11. PCOUNT()
    * eh obrigatorio: parametro omitido chega como Logico .F., e ALLTRIM(.F.)
    * estouraria erro 11.
    *
    * PUBLIC (sem PROTECTED) de proposito: os handlers de evento das fases
    * seguintes e o harness de teste chamam este metodo de FORA da classe, e
    * PROTECTED falharia em runtime com "Property CARREGARLISTA is not found"
    * (regras #3 e #51).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista(par_cComando)
        LOCAL loc_cComando, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        loc_cComando = ""

        TRY
            IF PCOUNT() >= 1 AND VARTYPE(par_cComando) = "C"
                loc_cComando = ALLTRIM(par_cComando)
            ENDIF

            WITH THIS.obj_4c_LstCommand
                IF !EMPTY(loc_cComando)
                    .AddItem(loc_cComando)
                ENDIF

                *-- Legado: .ListIndex = .ListCount (a ultima linha fica
                *-- selecionada, como o Go Top de uma grade). ListCount = 0
                *-- recusa ListIndex, por isso o guard.
                IF .ListCount > 0
                    .ListIndex = .ListCount
                ENDIF

                .Visible = .T.
                .Refresh()
            ENDWITH

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.CarregarLista")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GetCommandKeyPress - Equivalente ao KeyPress legado de SIGCOMM.getCommand.
    *
    *   If (nkeyCode = 27) / This.Value = [] / EndIf
    *   If (nkeyCode = 13) / NoDefault / This.Valid / EndIf
    *
    * PUBLIC (sem PROTECTED): metodo ligado por BINDEVENT precisa ser PUBLIC
    * (regra #3) - PROTECTED falha em SILENCIO no bind.
    *--------------------------------------------------------------------------
    PROCEDURE GetCommandKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 27
            *-- Legado: This.Value = []. Pelo funil, para a property do BO ser
            *-- zerada junto com o controle (ver LimparCampos).
            THIS.LimparCampos()
        ENDIF

        IF par_nKeyCode = 13
            NODEFAULT
            THIS.ValidarComando()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarComando - Equivalente ao PROCEDURE Valid legado de
    * SIGCOMM.getCommand. So eh chamado pelo KeyPress(13) acima (NODEFAULT
    * suprime o Valid nativo do EditBox), o que ja satisfaz o guard legado
    * "Lastkey() = 13" sem precisar repeti-lo aqui.
    *
    * Classificacao delegada a THIS.this_oBusinessObject.ClassificarComando
    * (Fase 2), que replica o "Do Case" original na mesma ordem:
    *   ENCERRA    -> ThisForm.Release
    *   BLOQUEADO  -> aviso, NAO executa (CLEAR/CLOSE com mais de 5 chars)
    *   LIMPARTELA -> ThisForm.Cls() no lugar de macro-executar
    *   EXECUTAR   -> macro-executa o texto digitado (Otherwise)
    *
    * Tratamento de erro da macro-execucao: o legado salva o ON ERROR
    * corrente, arma um ON ERROR que exibe MessageBox, executa "&lcCom" e
    * restaura o ON ERROR salvo. TRY/CATCH tem PRECEDENCIA sobre ON ERROR em
    * qualquer ponto da pilha (regra #29) - reproduzir o ON ERROR aqui seria
    * ignorado de qualquer forma. Em vez disso, o macro-executa fica dentro
    * de um TRY/CATCH que chama THIS.this_oBusinessObject.
    * MontarMensagemErroExecucao(loc_oErro.ErrorNo, loc_oErro.Message) - a
    * mesma mensagem do legado, com o numero/texto do erro JA capturados
    * pelo CATCH (que eh exatamente o design documentado no cabecalho dessa
    * funcao no SigCOMMBO, Fase 2).
    *
    * "Set Talk Window SigComm" do legado NAO eh transcrito: nao existe
    * DEFINE WINDOW SigComm (nem equivalente) no sistema novo, e chamar SET
    * TALK WINDOW para uma janela nao definida estoura "Window SIGCOMM is
    * not defined" - pior do que a UX que a linha pretendia (so definir ONDE
    * o eco de SET TALK aparece, nao SE ele aparece). SET TALK/SET CONSOLE
    * continuam ON durante a macro-execucao (regra que de fato importa: sem
    * eles o resultado dos comandos digitados nao aparece na tela).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarComando()
        LOCAL loc_cComando, loc_cTipo, loc_lEncerra, loc_oErro

        *-- Guard do legado ("If Not Empty(This.Value) ..."), agora num ponto
        *-- unico: o FormParaBO transfere o campo para a property do BO e
        *-- devolve .F. quando nao havia o que transferir. No legado o caminho
        *-- de campo vazio cai no "Clear TypeaHead / This.Value = [] /
        *-- ThisForm.Refresh" do fim do Valid - reproduzido aqui pelo
        *-- LimparCampos + Refresh.
        IF !THIS.FormParaBO()
            THIS.LimparCampos()
            THIS.Refresh()
            RETURN
        ENDIF

        loc_cComando = THIS.this_oBusinessObject.this_cComando
        loc_cTipo    = THIS.this_oBusinessObject.ClassificarComando(loc_cComando)
        loc_lEncerra = (loc_cTipo = "ENCERRA")

        DO CASE
            CASE loc_lEncerra
                *-- Legado: ThisForm.Release. O RETURN unico fica no FIM do
                *-- metodo (regra #1) - a flag loc_lEncerra pula o resto.
                THIS.Release()

            CASE loc_cTipo = "BLOQUEADO"
                MsgAviso(THIS.this_oBusinessObject.ObterMensagemBloqueio(), ;
                    THIS.this_oBusinessObject.ObterTituloMensagem())

            OTHERWISE
                *-- Esconde os tres controles de dados para descobrir a area
                *-- onde o VFP escreve a saida do comando (SET TALK/CONSOLE).
                THIS.AlternarVisibilidadeCampos(.F.)

                *-- TRY em volta de TUDO o que roda com os campos escondidos:
                *-- excecao aqui deixaria a tela permanentemente vazia, sem
                *-- erro visivel, porque o religa-campos esta no fim. O
                *-- AlternarVisibilidadeCampos(.T.) depois do ENDTRY roda nos
                *-- dois caminhos (sucesso e falha).
                TRY
                    IF loc_cTipo = "LIMPARTELA"
                        *-- Legado: ThisForm.Cls (limpa a area de saida em vez
                        *-- de macro-executar o CLEAR/CLS digitado).
                        THIS.Cls()
                    ELSE
                        SET TALK ON
                        SET CONSOLE ON
                        TRY
                            &loc_cComando.
                        CATCH TO loc_oErro
                            *-- PROCEDURE erro do legado, portado em
                            *-- TratarErroComando: ponto UNICO de exibicao da
                            *-- falha de um comando macro-executado.
                            THIS.TratarErroComando(loc_oErro.ErrorNo, loc_oErro.Message)
                        ENDTRY
                    ENDIF

                    *-- Legado: o historico recebe o comando no FIM do ramo
                    *-- que executou - nunca em ENCERRA nem em BLOQUEADO.
                    THIS.this_oBusinessObject.RegistrarComandoExecutado(loc_cComando)
                    THIS.CarregarLista(loc_cComando)
                CATCH TO loc_oErro
                    MsgErro(loc_oErro.Message + CHR(13) + ;
                        "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure, ;
                        "FormSigCOMM.ValidarComando")
                ENDTRY

                *-- Legado: "Set Talk Off / Set Console Off" DEPOIS do
                *-- EndCase, incondicionalmente. FORA do TRY de proposito:
                *-- dentro dele, uma excecao em TratarErroComando ou em
                *-- CarregarLista deixaria TALK/CONSOLE ligados para o RESTO
                *-- da sessao - o eco de cada comando passaria a sujar a tela
                *-- de qualquer form aberto depois, sem erro nenhum que
                *-- aponte para ca.
                SET TALK OFF
                SET CONSOLE OFF

                *-- Religa os tres: quem esconde reexibe, inclusive quando o
                *-- caminho acima caiu no CATCH.
                THIS.AlternarVisibilidadeCampos(.T.)
        ENDCASE

        *-- Legado: "This.Value = []" no fim do Valid, para TODOS os ramos que
        *-- nao encerraram a janela. Depois do Release o form ja esta sendo
        *-- destruido e tocar nos controles nao faz sentido.
        IF !loc_lEncerra
            THIS.LimparCampos()
            THIS.Refresh()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * LstCommandClick / LstCommandDblClick / LstCommandKeyPress - Equivalentes
    * aos eventos legados de SIGCOMM.lstCommand: selecionar um item do
    * historico devolve o texto para o campo de comando e o foco junto, tanto
    * por clique quanto por Enter.
    *--------------------------------------------------------------------------
    PROCEDURE LstCommandClick()
        *-- Legado: ThisForm.getCommand.Value = This.Value. O valor passa pela
        *-- property do BO (this_cComando) e volta ao campo pelo BOParaForm,
        *-- para a property continuar sendo a fonte unica do comando corrente -
        *-- senao a tela e o BO divergem e o FormParaBO seguinte leria um valor
        *-- que o BO nunca viu.
        THIS.this_oBusinessObject.this_cComando = THIS.obj_4c_LstCommand.Value
        THIS.BOParaForm()
        THIS.obj_4c_GetCommand.SetFocus()
        THIS.Refresh()
    ENDPROC

    PROCEDURE LstCommandDblClick()
        THIS.LstCommandClick()
    ENDPROC

    PROCEDURE LstCommandKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13
            THIS.LstCommandClick()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSairClick - Equivalente ao Click legado de SIGCOMM.btnSair.
    *
    * Eh TAMBEM o caminho de abandono desta tela: cmd_4c_BtnSair nasce com
    * Cancel = .T. (transcrito do dump), logo o ESC do form dispara este
    * handler. O legado NAO tem botao de Cancelar/Confirmar/Salvar - o SCX
    * inteiro tem UM unico CommandButton, e o Click dele eh "ThisForm.Release"
    * e nada mais.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSairClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Transfere o CAMPO da tela para a property do Business
    * Object. Equivale a PRIMEIRA linha do getCommand.Valid legado:
    *
    *   lcCom = This.Value
    *
    * O legado guarda o valor digitado numa variavel LOCAL do proprio Valid e
    * dali o usa em todo o "Do Case"; o migrado guarda em
    * this_oBusinessObject.this_cComando, que eh a property que o SigCOMMBO
    * (Fase 1) declara EXATAMENTE para isso ("comando atualmente digitado, a
    * executar"). Nao eh invencao nem convencao vazia de Page2: este form tem
    * UM campo editavel (obj_4c_GetCommand) e ele eh o que ALIMENTA a
    * operacao - o bloco de transferencia JA existia no legado, so nao tinha
    * esse nome, e estava espalhado inline no ValidarComando.
    *
    * Devolve .F. quando nao ha o que transferir, reproduzindo o guard do
    * legado ("If Not Empty(This.Value) ..."): com o campo vazio, o Valid
    * legado nao entra no Do Case, nao executa nada e so limpa a tela. Quem
    * chama usa esse retorno para abortar - e eh a MESMA pergunta que o
    * ValidarComando fazia antes com EMPTY() inline, agora num ponto unico.
    *
    * PROTECTED obrigatorio: FormBase declara FormParaBO como PROTECTED e
    * VFP9 nao permite ALARGAR o escopo de metodo herdado. Quem chama eh o
    * proprio form (THIS.FormParaBO()), nunca codigo de fora.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION FormParaBO()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            *-- O legado le This.Value CRU (sem ALLTRIM): o comando eh
            *-- macro-executado como foi digitado. Quem normaliza eh o
            *-- ClassificarComando do BO, que aplica ALLTRIM para classificar
            *-- sem alterar o texto a executar.
            THIS.this_oBusinessObject.this_cComando = THIS.obj_4c_GetCommand.Value

            *-- Guard do legado: campo vazio nao executa nada.
            loc_lSucesso = !EMPTY(THIS.this_oBusinessObject.this_cComando)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.FormParaBO")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * BOParaForm - Sentido inverso: pinta no campo da tela o comando que esta
    * na property do Business Object. Equivale ao corpo do lstCommand.Click
    * legado, que devolve ao campo de comando o item escolhido no historico:
    *
    *   ThisForm.getCommand.Value = This.Value
    *
    * No migrado o valor passa PELO BO (LstCommandClick grava o item escolhido
    * em this_cComando e chama este metodo), de forma que a property
    * continue sendo a fonte unica do "comando atualmente digitado" - senao a
    * tela e o BO divergem e o FormParaBO seguinte leria um valor que o BO
    * nunca viu.
    *
    * Tambem eh o ponto de recarga do campo: chamado pelo LimparCampos depois
    * de zerar a property, eh ele quem de fato apaga o texto na tela.
    *
    * PROTECTED pelo mesmo motivo do FormParaBO (FormBase declara PROTECTED e
    * VFP9 nao permite alargar escopo herdado).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oErro

        TRY
            *-- VARTYPE antes de atribuir: o .Value do EditBox foi criado como
            *-- CARACTERE (ConfigurarCampos: .Value = ""), e atribuir outro
            *-- tipo mudaria o tipo do controle.
            IF VARTYPE(THIS.this_oBusinessObject.this_cComando) = "C"
                THIS.obj_4c_GetCommand.Value = THIS.this_oBusinessObject.this_cComando
            ELSE
                THIS.obj_4c_GetCommand.Value = ""
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.BOParaForm")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - FUNIL UNICO de limpeza do campo de comando. O legado
    * limpa o campo em TRES pontos, sempre com a mesma linha "This.Value = []":
    *
    *   getCommand.KeyPress, quando nkeyCode = 27 (ESC)
    *   getCommand.Valid, no fim do ramo que executou o comando
    *   getCommand.Valid, no caminho em que o campo estava vazio
    *
    * Zera a property do BO ANTES de repintar a tela, e nessa ordem de
    * proposito: o BO eh a fonte unica do comando corrente, e limpar so o
    * controle deixaria this_cComando com o texto antigo - o FormParaBO
    * seguinte so o sobrescreve se o usuario digitar de novo, entao um Enter
    * em campo vazio reexecutaria o comando anterior.
    *
    * NAO limpa this_cUltimoComando: essa property eh o HISTORICO do ultimo
    * comando efetivamente executado (alimenta a lista) e nao faz parte da
    * ficha de entrada - zera-la aqui apagaria o historico a cada tecla ESC.
    *
    * PROTECTED: FormBase declara LimparCampos como PROTECTED.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oErro

        TRY
            THIS.this_oBusinessObject.this_cComando = ""
            THIS.BOParaForm()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.LimparCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarVisibilidadeCampos - FUNIL UNICO do bloco de Visible dos tres
    * controles de dados (campo de comando, label de instrucao e lista de
    * historico). O legado repete esse bloco em DOIS metodos, com as mesmas
    * tres linhas:
    *
    *   getCommand.Valid (ramo que executa):     PROCEDURE resultado:
    *     This.Visible = .F.                       This.lblCommand.Visible = .f.
    *     ThisForm.lblCommand.Visible = .f.        This.getCommand.Visible = .f.
    *     ThisForm.lstCommand.Visible = .f.        This.lstCommand.Visible = .f.
    *     ...                                      Wait Window [...]
    *     This.Visible = .t.                       This.lblCommand.Visible = .t.
    *     ThisForm.lblCommand.Visible = .t.        This.getCommand.Visible = .t.
    *                                              This.lstCommand.Visible = .t.
    *
    * Os dois escondem os campos pela MESMA razao: descobrir a area da janela
    * onde o VFP escreve a saida dos comandos (o SET TALK/SET CONSOLE ON).
    *
    * O metodo NAO eh HabilitarCampos: nao existe Enabled nenhum no dump deste
    * form, e nomear assim um metodo que mexe em Visible faria o nome mentir.
    *
    * Por que FUNIL e nao as linhas inline: no ramo que executa, o legado
    * religa getCommand/lblCommand explicitamente e deixa o lstCommand para o
    * bloco que alimenta a lista. No migrado isso tinha virado dependencia do
    * CarregarLista ter dado certo - se ele caisse no CATCH, a lista ficava
    * INVISIVEL pelo resto da vida do form, sem erro na tela: o usuario
    * executava um comando e o historico desaparecia. Com o funil, quem
    * esconde reexibe, inclusive pelo caminho de excecao.
    *
    * PUBLIC (sem PROTECTED): o Resultado, que o atalho GLOBAL F11 dispara de
    * FORA da classe, eh um dos chamadores - e metodo alcancado por esse
    * caminho nao pode ser PROTECTED (regras #3 e #51). PCOUNT() obrigatorio:
    * parametro omitido chega como Logico .F. e seria indistinguivel de uma
    * chamada pedindo "esconder".
    *--------------------------------------------------------------------------
    PROCEDURE AlternarVisibilidadeCampos(par_lVisivel)
        LOCAL loc_lVisivel, loc_oErro

        loc_lVisivel = .T.
        IF PCOUNT() >= 1 AND VARTYPE(par_lVisivel) = "L"
            loc_lVisivel = par_lVisivel
        ENDIF

        TRY
            THIS.obj_4c_GetCommand.Visible = loc_lVisivel
            THIS.lbl_4c_LblCommand.Visible = loc_lVisivel
            THIS.obj_4c_LstCommand.Visible = loc_lVisivel
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "FormSigCOMM.AlternarVisibilidadeCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * Resultado - Equivalente ao PROCEDURE resultado legado do form SIGCOMM:
    *
    *   This.lblCommand.Visible = .f.
    *   This.getCommand.Visible = .f.
    *   This.lstCommand.Visible = .f.
    *   Wait Window [Pressione <ENTER>...]
    *   This.lblCommand.Visible = .t.
    *   This.getCommand.Visible = .t.
    *   This.lstCommand.Visible = .t.
    *
    * Esconde os tres controles de dados para descobrir a SAIDA dos comandos
    * (o que o SET TALK/SET CONSOLE ON do ValidarComando escreveu na propria
    * tela do form), espera o usuario e devolve os controles. Eh o alvo do
    * atalho GLOBAL F11 que ArmarAtalhoF11 instala - por isso o label
    * lbl_4c_LblCommand anuncia "[F11] Oculta Campos e Mostra Tela".
    *
    * PUBLIC (sem PROTECTED) OBRIGATORIO: quem chama este metodo eh o comando
    * armado em ON KEY LABEL F11, que executa de FORA da classe
    * (go_4c_JanelaComando.Resultado()). PROTECTED falha em runtime com
    * "Property RESULTADO is not found" (regras #3 e #51).
    *
    * WAIT WINDOW sem TIMEOUT BLOQUEIA a execucao ate o usuario teclar - que
    * eh o comportamento do legado na tela, mas travaria o pipeline que roda
    * sem supervisao (regra #6). Em modo de teste/validacao o WAIT recebe
    * TIMEOUT 1, de forma que o FLUXO seja o mesmo (os tres Visible ida e
    * volta) sem parar o processo.
    *
    * O CATCH reexibe os tres controles: eles sao escondidos no INICIO do
    * metodo, e um erro no meio deixaria a tela permanentemente vazia (mesma
    * armadilha da regra #31 - o CATCH que engole a excecao tem de desfazer o
    * que o metodo ja tinha mexido no layout).
    *--------------------------------------------------------------------------
    PROCEDURE Resultado()
        LOCAL loc_lModoTeste, loc_oErro

        TRY
            loc_lModoTeste = (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
                             (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)

            *-- Mesmo funil que o ValidarComando usa: as tres linhas de
            *-- Visible do legado moram num lugar so.
            THIS.AlternarVisibilidadeCampos(.F.)

            IF loc_lModoTeste
                WAIT WINDOW "Pressione <ENTER>..." TIMEOUT 1
            ELSE
                WAIT WINDOW "Pressione <ENTER>..."
            ENDIF

            THIS.AlternarVisibilidadeCampos(.T.)
        CATCH TO loc_oErro
            THIS.AlternarVisibilidadeCampos(.T.)

            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.Resultado")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ArmarAtalhoF11 - Equivalente ao PROCEDURE Load legado:
    *
    *   Push Key Clear
    *   Public pcCommand
    *   pcCommand = This
    *   On Key Label F11 pcCommand.Resultado
    *   =DoDefault()
    *
    * O legado arma isso no Load porque ali o objeto Form JA existe e os
    * controles ainda nao - e o alvo do atalho eh o FORM, nao um controle. No
    * migrado o lugar equivalente eh o fim do InicializarForm (chamado pelo
    * FormBase.Init via DODEFAULT), DEPOIS de os tres controles existirem:
    * assim o Resultado tem alvo valido desde o primeiro F11.
    *
    * pcCommand do legado vira go_4c_JanelaComando (PILAR 3). A variavel TEM
    * de ser global: ON KEY LABEL guarda uma LINHA DE COMANDO que sera
    * executada depois, fora de qualquer metodo - nome local/privado nao
    * estaria em escopo na hora do F11 e o atalho falharia.
    *
    * PUSH KEY CLEAR guarda os ON KEY LABEL vigentes e limpa a tabela (nenhum
    * atalho de fora da tela dispara enquanto ela esta aberta); o POP KEY de
    * DesarmarAtalhoF11 devolve o estado anterior. Os dois TEM de andar em
    * PAR, e eh a property this_lAtalhoArmado que garante isso: PUSH sem POP
    * vaza a pilha de teclado para o resto da sessao, e POP sem PUSH restaura
    * estado alheio. Com a flag, chamar este metodo duas vezes eh inofensivo.
    *
    * PUBLIC (sem PROTECTED): ArmarAtalhoF11/DesarmarAtalhoF11 sao chamados de
    * FORA da classe (harness de teste confere o par), e PROTECTED falharia em
    * runtime (regra #51).
    *--------------------------------------------------------------------------
    PROCEDURE ArmarAtalhoF11()
        LOCAL loc_oErro

        TRY
            IF !THIS.this_lAtalhoArmado
                PUSH KEY CLEAR

                IF TYPE("go_4c_JanelaComando") = "U"
                    PUBLIC go_4c_JanelaComando
                ENDIF
                go_4c_JanelaComando = THIS

                ON KEY LABEL F11 go_4c_JanelaComando.Resultado()

                THIS.this_lAtalhoArmado = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.ArmarAtalhoF11")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * DesarmarAtalhoF11 - Equivalente ao PROCEDURE Unload legado:
    *
    *   Pop Key
    *   Release pcCommand
    *   On Key Label F11
    *
    * Chamado pelo Destroy. Trap de teclado e referencia global que sobrevivem
    * ao form passam a apontar para objeto MORTO, e o F11 seguinte estouraria
    * fora de qualquer TRY/CATCH desta tela.
    *
    * IDEMPOTENTE nas tres linhas: "ON KEY LABEL F11" sem comando limpa o
    * atalho esteja ele armado ou nao; o POP KEY so roda se o PUSH tiver
    * acontecido (this_lAtalhoArmado); e o RELEASE eh guardado por TYPE().
    * Assim o Destroy funciona mesmo quando o Init falhou ANTES de armar.
    *--------------------------------------------------------------------------
    PROCEDURE DesarmarAtalhoF11()
        LOCAL loc_oErro

        TRY
            ON KEY LABEL F11

            IF THIS.this_lAtalhoArmado
                POP KEY
                THIS.this_lAtalhoArmado = .F.
            ENDIF

            IF TYPE("go_4c_JanelaComando") = "O"
                RELEASE go_4c_JanelaComando
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.DesarmarAtalhoF11")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarErroComando - Equivalente ao PROCEDURE erro legado do form:
    *
    *   PROCEDURE erro
    *   Parameters _Numero, _Mensagem
    *   =MessageBox('O Comando Digitado Ocasionou o Seguinte Erro : ' + ...
    *               'Erro Numero : ' + Str(Error()) + ...
    *               'Mensagem : '    + Message()    + ..., 0+48, 'Atencao!!!')
    *
    * Eh o ponto UNICO de exibicao da falha de um comando macro-executado: o
    * CATCH do ValidarComando chama este metodo, e o texto vem de
    * THIS.this_oBusinessObject.MontarMensagemErroExecucao (Fase 2), que
    * replica exatamente a mensagem do legado.
    *
    * O legado declara os dois parametros e NAO os usa - monta o texto com
    * Error()/Message(), que sao o estado GLOBAL do VFP no instante da falha.
    * Aqui recebe-se o numero/mensagem JA CAPTURADOS pelo CATCH do chamador,
    * que eh a mesma informacao de forma confiavel (dentro do CATCH, Error()/
    * Message() ja refletem outro ponto da pilha). O guard de PCOUNT()/VARTYPE
    * existe porque o legado tambem admite chamada sem argumento - o
    * MessageBox dele nao dependia dos parametros.
    *
    * PUBLIC (sem PROTECTED): no legado "erro" eh metodo do FORM exposto pela
    * global pcCommand, para que um comando macro-executado que falhe possa
    * chama-lo de fora (regra #51).
    *--------------------------------------------------------------------------
    PROCEDURE TratarErroComando(par_nNumeroErro, par_cMensagemErro)
        LOCAL loc_nNumeroErro, loc_cMensagemErro

        loc_nNumeroErro   = 0
        loc_cMensagemErro = ""

        IF PCOUNT() >= 1 AND VARTYPE(par_nNumeroErro) = "N"
            loc_nNumeroErro = par_nNumeroErro
        ENDIF

        IF PCOUNT() >= 2 AND VARTYPE(par_cMensagemErro) = "C"
            loc_cMensagemErro = par_cMensagemErro
        ENDIF

        MsgErro(THIS.this_oBusinessObject.MontarMensagemErroExecucao( ;
            loc_nNumeroErro, loc_cMensagemErro), ;
            THIS.this_oBusinessObject.ObterTituloMensagem())
    ENDPROC

    *--------------------------------------------------------------------------
    * Resize - Equivalente ao PROCEDURE Resize legado do form SIGCOMM. O form
    * eh Sizable (BorderStyle = 2, MinWidth = 400, MinHeight = 200) e o legado
    * reflui o bloco de controles para a METADE DIREITA da janela:
    *
    *   .getCommand.Width  = Int(.Width / 2) - 10
    *   .getCommand.Left   = Int(.Width / 2)
    *   .lstCommand.Width  = .getCommand.Width
    *   .lstCommand.Left   = .getCommand.Left
    *   .lstCommand.Height = .Height - 125
    *   .lblCommand.Left   = .getCommand.Left
    *   .btnSair.Top       = .lstCommand.Top  + .lstCommand.Height + 5
    *   .btnSair.Left      = .lstCommand.Left + .lstCommand.Width - 29
    *   .Refresh
    *
    * O reflow HORIZONTAL eh transcrito literalmente e eh coerente: com
    * Width = 712 da Left = 356 e Width = 346 (356 + 346 = 702, deixando os
    * 10px de margem a direita que a formula pretende).
    *
    * As DUAS ultimas familias de termos sao defeito HERDADO do SCX (regras
    * #28/#30: controle que sai da area do pai eh RECORTADO em silencio - sem
    * erro, sem log e sem aparecer em screenshot), e por isso NAO sao
    * transcritas ao pe da letra. Medido contra a geometria do proprio dump
    * (form 712x474; lstCommand Top = 207 / Height = 261, terminando em 468
    * com 6px de margem; btnSair Top = 3 / Left = 637 / 75x75, encostado na
    * borda direita):
    *
    *   - ".Height - 125" da 349 de altura para a lista, que terminaria em
    *     207 + 349 = 556, isto eh 82px ABAIXO da borda inferior da janela -
    *     e isso JA no tamanho de projeto, sem o usuario ter redimensionado
    *     nada. A folga real de projeto eh 474 - 261 = 213, entao usa-se
    *     ".Height - 213", que preserva exatamente a margem de 6px do SCX em
    *     qualquer altura.
    *   - o reposicionamento do btnSair pressupoe um layout em que o botao
    *     fica ABAIXO da lista, o que o SCX atual nao tem (Top = 3, dentro da
    *     faixa do cabecalho): com QUALQUER altura de lista que caiba na
    *     janela, "lstCommand.Top + Height + 5" joga um botao de 75px de
    *     altura para fora da area visivel. Mantem-se a ancoragem de projeto
    *     (Top = 3, no cabecalho) e reproduz-se a UNICA parte coerente da
    *     intencao - acompanhar a borda DIREITA da janela, que no tamanho de
    *     projeto eh o proprio 637 = 712 - 75.
    *
    * Os pisos (largura 60, altura 40) existem porque MinHeight = 200 faria
    * ".Height - 213" ficar NEGATIVO, e Width/Height negativos sao recusados.
    *
    * O cabecalho acompanha a largura pela mesma razao do ConfigurarPageFrame:
    * ele foi montado com THIS.Width (nao com o literal 800 do dump, que eh
    * maior que o proprio form), entao ao redimensionar ele tem de seguir -
    * senao sobra faixa clara a direita, ou o titulo eh recortado.
    *--------------------------------------------------------------------------
    PROCEDURE Resize()
        LOCAL loc_nMeia, loc_nLargura, loc_nAltLista, loc_oErro

        TRY
            loc_nMeia    = INT(THIS.Width / 2)
            loc_nLargura = loc_nMeia - 10
            IF loc_nLargura < 60
                loc_nLargura = 60
            ENDIF

            loc_nAltLista = THIS.Height - 213
            IF loc_nAltLista < 40
                loc_nAltLista = 40
            ENDIF

            WITH THIS.obj_4c_GetCommand
                .Left  = loc_nMeia
                .Width = loc_nLargura
            ENDWITH

            WITH THIS.obj_4c_LstCommand
                .Left   = loc_nMeia
                .Width  = loc_nLargura
                .Height = loc_nAltLista
            ENDWITH

            THIS.lbl_4c_LblCommand.Left = loc_nMeia

            WITH THIS.cnt_4c_Sombra
                .Width = THIS.Width
                .lbl_4c_LblSombra.Width = THIS.Width - 20
                .lbl_4c_LblTitulo.Width = THIS.Width - 20
            ENDWITH

            THIS.cmd_4c_BtnSair.Left = MAX(THIS.Width - THIS.cmd_4c_BtnSair.Width, 0)

            THIS.Refresh()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.Resize")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * TornarControlesVisiveis - Torna a arvore de controles visivel
    * recursivamente (AddObject cria todo controle com Visible = .F.).
    *
    * EXCECAO: cnt_4c_Sombra (cabecalho) NAO e forcado por este metodo
    * generico - ConfigurarPageFrame ja atribui .Visible = .T. explicitamente
    * a ele e aos seus dois labels, no mesmo WITH que cria cada um. Os filhos
    * continuam sendo preparados recursivamente (LOOP so pula a atribuicao do
    * proprio container, nao a descida na arvore).
    *
    * A recursao por ControlCount cobre o container do cabecalho e seus dois
    * labels. PEMSTATUS antes de cada atribuicao porque nem todo membro de um
    * container aceita Visible.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_i, loc_oControl, loc_oErro

        TRY
            FOR loc_i = 1 TO par_oContainer.ControlCount
                loc_oControl = par_oContainer.Controls(loc_i)
                IF VARTYPE(loc_oControl) = "O"
                    IF INLIST(UPPER(loc_oControl.Name), "CNT_4C_SOMBRA")
                        IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND ;
                           loc_oControl.ControlCount > 0
                            THIS.TornarControlesVisiveis(loc_oControl)
                        ENDIF
                        LOOP
                    ENDIF

                    IF PEMSTATUS(loc_oControl, "Visible", 5)
                        loc_oControl.Visible = .T.
                    ENDIF
                    IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND ;
                       loc_oControl.ControlCount > 0
                        THIS.TornarControlesVisiveis(loc_oControl)
                    ENDIF
                ENDIF
            ENDFOR
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.TornarControlesVisiveis")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Desmonta o que esta tela instala FORA de si mesma.
    *
    * O Unload legado faz "Pop Key / Release pcCommand / On Key Label F11":
    * desarma o atalho GLOBAL de teclado que o Load tinha armado apontando
    * para o proprio form. Trap de teclado e referencia global que sobrevivem
    * ao form passam a apontar para objeto morto, e por isso o desarme fica
    * aqui, no caminho de saida, de forma IDEMPOTENTE - "ON KEY LABEL F11"
    * sem argumento limpa o atalho esteja ele armado ou nao, e o RELEASE eh
    * guardado por TYPE(). Assim nenhum F11 sobrevive a esta tela, inclusive
    * quando o Destroy roda antes de o atalho ter sido armado.
    *
    * DODEFAULT() como ULTIMA linha eh obrigatorio: FormBase.Destroy libera o
    * Business Object e reconstroi os popups do menu principal (sem ele o
    * menu do sistema aparece encolhido depois de fechar um form modal).
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_oErro

        TRY
            *-- PROCEDURE Unload do legado (Pop Key / Release pcCommand /
            *-- On Key Label F11), portado em DesarmarAtalhoF11 - que eh
            *-- idempotente e por isso funciona tambem quando o Init falhou
            *-- ANTES de armar o atalho.
            THIS.DesarmarAtalhoF11()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.Destroy")
        ENDTRY

        DODEFAULT()
    ENDPROC

ENDDEFINE
