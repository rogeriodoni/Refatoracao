*==============================================================================
* FORMSIGSNSEN.PRG
* Dialogo de Confirmacao de Senha (SigSnSen)
* Legado: SIGSNSEN.SCX - objeto raiz "form" GENERICO (nao frmcadastro/frmrelatorio)
* Tipo: OPERACIONAL - dialogo modal FLAT, sem PageFrame e sem grade
* Herda de: FormBase       BO: SigSnSenBO
*
* Pilares:
*   UX   -> 400x220, sem barra de titulo, AutoCenter, faixa cinza do cntSombra
*   BD   -> SigCdUsu (Tipo = "USUARIO") ou SigCdCli (default) - somente leitura
*   CODE -> camadas FormBase / SigSnSenBO, objetos _4c_, prefixos loc_/par_/this_
*
* USO (os 4 parametros do legado sao todos OPCIONAIS - ver Init):
*   loForm = CREATEOBJECT("FormSigSnSen", "FormX", "SIGXXX", "ALTERAR", "USUARIO")
*   loForm.Show()
*
*------------------------------------------------------------------------------
* POR QUE ESTE FORM NAO TEM PAGEFRAME
*
* A arvore de objetos do dump (tasks\task832\SigSnSen_form_codigo_fonte.txt,
* SECAO 1) tem 8 objetos e NENHUM com "BaseClass: pageframe": getUsuario,
* getSenha, lblNome, lblSenha, Image1 e cntSombra penduram direto em SIGSNSEN,
* e lblSombra/lblTitulo ficam dentro de cntSombra. Nao existe Pagina.Lista nem
* Pagina.Dados, nem grade, nem botoes CRUD - a tela eh um portao de senha, que
* se fecha sozinho pelo Valid dos campos (ThisForm.Release do legado).
*
* Criar ConfigurarPageFrame/Page1/Page2 aqui significaria inventar uma
* superficie que o legado nao tem, contra o PILAR 1. A estrutura base deste
* form eh o que ele de fato possui: a classe sobre FormBase, o estado recebido
* do chamador, o fundo da janela e a faixa cinza do cabecalho (cnt_4c_Sombra
* com lbl_4c_LblSombra + lbl_4c_LblTitulo).
*
* A faixa eh o PRIMEIRO AddObject do form (regra #11), de modo que todo
* controle criado depois desenhe por cima dela. Nao ha re-layout a fazer: a
* faixa ocupa Top 0..80 e os controles de entrada do dump
* (img_4c_Image1 Top=117, lbl_4c_LblNome Top=113, txt_4c_Usuario Top=106,
* lbl_4c_LblSenha Top=146, txt_4c_Senha Top=139) comecam todos abaixo dela.
* Tambem nao ha compensacao +29: ela existe para o PageFrame com Top = -29 dos
* forms CRUD, e aqui nao ha PageFrame.
*
*------------------------------------------------------------------------------
* CONEXAO - poDataMgr DO LEGADO
*
* O Init legado monta sua propria conexao e aborta quando ela falha:
*     .poDataMgr = CreateObject('fSqlConector', ThisForm.Name)
*     If (.poDataMgr.pnIdconn > 0) ... Else
*         =Messagebox('Impossivel Efetuar Conexao Com o Servidor...')
*         Return .f.
*
* No sistema novo a conexao eh a global gnConnHandle, aberta uma vez pelo
* config.prg. A guarda equivalente fica em ValidarParametros(), que eh PUBLIC
* (regra #3) e tem bypass sob gb_4c_ModoTeste/gb_4c_ValidandoUI: o harness
* define gnConnHandle = 0 de proposito, e um gate de handle dentro de
* InicializarForm faria CREATEOBJECT("FormSigSnSen") devolver .F. logico em
* qualquer teste automatizado.
*
*------------------------------------------------------------------------------
* FASE 4/8 - GRID E BOTOES CRUD (Page1): AUSENTES NO LEGADO, nao entregues
*
* A entrega padrao desta fase (ConfigurarPaginaLista + 6 botoes CRUD ou, no
* ramo flat, grd_4c_* + botao + CarregarLista) nao se aplica a este form.
* Medido nos 9 objetos do dump (tasks\task832\SigSnSen_form_codigo_fonte.txt):
*   - superficie de LISTA: ZERO (nenhum BaseClass grid/pageframe/listbox,
*     ZERO AddCursor/pColuna/RecordSource/ControlSource-de-lista/Grade/grd);
*   - superficie de BOTAO: ZERO (nenhum BaseClass commandbutton/commandgroup,
*     ZERO "PROCEDURE ...Click" em comportamento.json - os unicos metodos sao
*     Init/Procedure(Unload/DoForm/Relation)/getUsuario.GotFocus/
*     getUsuario.Valid/getSenha.Valid/getSenha.When).
*
* Mesmo perfil do precedente SIGOPSEN -> Formsigopsen (task799, 2026-11-17),
* que fechou esta lacuna da Fase 4 no OrquestradorMigracao.ps1 (ramo CAPTURA:
* sem lista estrita E sem botao = sem trabalho para esta fase): outro dialogo
* MODAL de senha, container+image+labels+2 textbox, zero grid/botao. O
* SigSnSen fecha a si mesmo pelo Valid dos campos (padrao ja implementado na
* Fase 3 - este .prg nao chama ThisForm.Release/Hide num botao porque o
* legado tambem nao tem botao algum para isso).
*
* Nao ha, portanto, nada a acrescentar aqui: criar ConfigurarPaginaLista(),
* AlternarPagina() ou grd_4c_* inventaria uma superficie de lista que o
* legado nunca teve, contra o PILAR 1 (regra ja justificada acima, secao
* "POR QUE ESTE FORM NAO TEM PAGEFRAME") e contra a regra de completude (nao
* criar metodo/controle sem funcionalidade real por tras).
*
*------------------------------------------------------------------------------
* FASE 5/8 - CAMPOS PRINCIPAIS (PARTE 1): ConfigurarCamposUsuario()
*
* Como nao existe Page2 de Dados (secao acima), a "pagina de dados" deste
* form eh a propria superficie da janela: os campos penduram DIRETO em
* SIGSNSEN no legado, e aqui em THIS. Nao ha compensacao +29 a aplicar,
* porque nao ha PageFrame com Top = -29.
*
* Divisao dos 5 controles de dados do dump, metade e metade:
*   PARTE 1 (esta fase) -> img_4c_Image1, lbl_4c_LblNome, txt_4c_Usuario
*   PARTE 2 (proxima)   -> lbl_4c_LblSenha, txt_4c_Senha
*
* O corte eh pela LINHA da tela, nao pelo tipo de controle: a linha
* "Usuario :" eh uma unidade (rotulo + campo), e o icone vem com ela por
* exigencia de z-order - ver a nota em ConfigurarCamposUsuario().
*
* Todos os controles ficam ABAIXO da faixa do cabecalho (Top 0..80): o mais
* alto deles eh txt_4c_Usuario em Top = 106. A faixa continua sendo o
* PRIMEIRO AddObject do form (regra #11) e nada precisa ser deslocado.
*
*------------------------------------------------------------------------------
* FASE 6/8 - CAMPOS RESTANTES E LOOKUPS
*
* SEGUNDA METADE dos campos (ConfigurarCamposSenha): lbl_4c_LblSenha e
* txt_4c_Senha, fechando os 5 controles de dados do dump. Com eles a tela
* esta completa - o legado nao tem mais nenhum objeto.
*
* O LOOKUP desta tela eh UM, e esta no Valid do campo usuario:
*     loLista = CreateObject('fwBuscaExt', ThisForm.poDataMgr.pnIdConn,
*                            'SigCdUsu', 'crListaRemota', 'Usuarios',
*                            This.Value, 'Selecao', 500, .f., [Not cAtivos='N'])
*     If Not loLista.plAchouRegistro
*         loLista.mAddColuna('Usuarios', '', 'Codigo')
*         loLista.mAddColuna('NComps',   '', 'Nome')
*         loLista.Show()
*     EndIf
*
* Ele vale SO quando Tipo = "USUARIO". No ramo default (SigCdCli) o legado nao
* abre lista: chama fAcessoContas(Usuar, [], 'C', This.Value, This, .F.) e, se
* ela recusa, exibe 'Acesso Negado...' e limpa o campo - ver a nota em
* UsuarioLostFocusExec().
*
* O picker eh implementado pelo PADRAO A (consulta no CHAMADOR +
* FormBuscaAuxiliar sem parametros + DefinirCursor/Mostrar), nunca pelo
* PADRAO B (CREATEOBJECT com 9 argumentos): o universo desta busca nao eh
* "SigCdUsu inteira", eh "SigCdUsu honrando Not cAtivos = 'N'", que eh
* exatamente o SELECT que SigSnSenBO.Buscar() monta. O Padrao B montaria um
* SELECT proprio e perderia o filtro.
*
*------------------------------------------------------------------------------
* FASE 6/8 - cnt_4c_BotoesAcao (Salvar / Cancelar): AUSENTE NO LEGADO
*
* A entrega padrao desta fase inclui um container com Salvar e Cancelar. Este
* form nao tem onde pendura-lo: o dump nao tem UM objeto com
* "BaseClass: commandbutton" ou "commandgroup", e comportamento.json nao tem
* UM metodo "Click" - os 8 metodos do legado sao Init, Load, Release, Unload,
* getUsuario.GotFocus, getUsuario.Valid, getSenha.Valid e getSenha.When.
*
* A tela eh um PORTAO: confirmar eh digitar a senha certa (getSenha.Valid ->
* AcessoOk = .t. + Release), cancelar eh digitar a senha errada e responder
* "Nao" em "Deseja Digitar Novamente?" (ou estourar as 3 tentativas). Criar
* dois botoes aqui inventaria superficie contra o PILAR 1 e duplicaria um
* fluxo que ja existe - os dois desfechos moram em SenhaLostFocusExec().
* Mesma justificativa que a Fase 4 registrou para grade e botoes CRUD.
*
*------------------------------------------------------------------------------
* FASE 6/8 - COMO O Valid LEGADO FOI LIGADO
*
* BINDEVENT em "Valid" de TextBox NAO dispara de forma confiavel, e o evento
* equivalente eh "LostFocus" - o Valid legado roda ao SAIR do campo. Ligar o
* lookup em "KeyPress" sem testar a tecla faria o picker subir a CADA
* caractere digitado (regra #47).
*
* Os dois handlers de LostFocus sao WRAPPERS FINOS sobre um <Nome>Exec(): o
* corpo tem RETURN antecipado em vario caminho e, com set/clear da flag de
* reentrancia dentro dele, qualquer RETURN deixaria a flag LIGADA para sempre -
* e dai o lookup (ou a conferencia de senha) nunca mais rodaria. O wrapper
* libera a flag em UMA linha que nenhum RETURN do corpo consegue pular.
* Nos IRMAOS do funil (F4 e DblClick) a guarda eh SAVE/RESTORE, nao set/clear.
*
* O form fecha com Hide(), nunca Release(): o chamador le o resultado DEPOIS
* do Show() (o Unload legado devolvia um objeto com .Usuario/.Acesso), e
* Release destruiria a instancia antes disso.
*
*------------------------------------------------------------------------------
* FASE 8/8 - CONSOLIDACAO: O QUE SE APLICA E O QUE NAO
*
* ENTREGUE nesta fase, porque tem referente real no legado:
*
*   FormParaBO()     - o Valid de cada campo le o CONTROLE
*                      ("lcCli = Padr(ThisForm.getUsuario.Value, 10)",
*                      "Alltrim(This.Value)") e o Init legado repassa os 4
*                      parametros do chamador ao estado da tela. Os tres
*                      metodos que precisavam desses valores repetiam o mesmo
*                      UPPER(ALLTRIM(NVL(...))) cada um por sua conta; agora ha
*                      UM ponto de leitura, com UMA normalizacao.
*   BOParaForm()     - "ThisForm.Usuario = This.Value" e
*                      "ThisForm.getSenha.Value = ''" do Valid do usuario, mais
*                      a gravacao do codigo escolhido no picker.
*   LimparCampos()   - "This.Value = ' '" (acesso negado) e "This.Value = []"
*                      (sem acesso ao programa), que antes estavam copiados
*                      inline nos dois ramos.
*   HabilitarCampos()- funil do "PROCEDURE When / Return Not
*                      Empty(ThisForm.getUsuario.Value)" de getSenha, mais o
*                      travamento dos campos depois de a resposta ter sido
*                      publicada (o legado chegava la por Release, que
*                      destruia os controles; aqui a janela so eh escondida e
*                      os controles continuam vivos em memoria).
*   QueryUnload()    - par obrigatorio de todo dialogo que fecha por Hide():
*                      sem ele, o caminho de WM_CLOSE DESTROI a instancia e o
*                      Release() do chamador estoura "is not an object". Vai ao
*                      MESMO funil dos outros desfechos (FecharDialogo).
*
* NAO ENTREGUES, por ausencia de referente - a mesma medicao das Fases 4 e 6:
*
*   CarregarLista() / AjustarBotoesPorModo()
*       nao ha superficie de LISTA nem de BOTAO nos 9 objetos do dump: zero
*       BaseClass grid/pageframe/listbox/commandbutton/commandgroup, zero
*       AddCursor/pColuna/RecordSource. Sem grade nao ha o que carregar e sem
*       botao nao ha o que ajustar por modo - e nao ha MODO: a tela nao tem
*       INCLUIR/ALTERAR/VISUALIZAR, so confere uma senha.
*
*   BtnSalvarClick() / BtnCancelarClick() / BtnBuscarClick() /
*   BtnEncerrarClick()
*       o dump nao tem UM objeto "BaseClass: commandbutton" e
*       comportamento.json nao tem UM metodo "Click" - os 8 metodos do legado
*       sao Init, Load, Release, Unload, getUsuario.GotFocus,
*       getUsuario.Valid, getSenha.Valid e getSenha.When. A tela eh um PORTAO
*       sem botao algum: ControlBox = .F., Closable = .F., TitleBar = 0.
*       CONFIRMAR eh digitar a senha certa (getSenha.Valid -> AcessoOk = .t. +
*       Release); CANCELAR eh digitar a senha errada e responder "Nao" em
*       "Deseja Digitar Novamente?", ou estourar as 3 tentativas; BUSCAR eh o
*       fwBuscaExt que o Valid do usuario abre sozinho, ja implementado em
*       AbrirBuscaUsuario(). Nao existe, no legado, saida por desistencia
*       imediata - e inventar um botao para ela mudaria o comportamento da
*       tela, nao so o visual.
*       Criar esses handlers exigiria inventar controle que o legado nao tem
*       (contra o PILAR 1 e a regra "NUNCA inventar") ou deixar metodo vazio
*       (proibido pela regra de completude). Os desfechos que eles teriam ja
*       existem, e todos passam por FecharDialogo().
*==============================================================================

DEFINE CLASS FormSigSnSen AS FormBase

    *--------------------------------------------------------------------------
    * Propriedades visuais - transcritas do dump (SECAO 2: SIGSNSEN).
    * ShowWindow nao eh declarada no SCX: fica no default, para nao inventar
    * propriedade que o legado nao tem.
    *--------------------------------------------------------------------------
    this_cMensagemErro = ""
    Height      = 220
    Width       = 400
    DataSession = 2
    ShowWindow = 1
    BorderStyle = 2
    AutoCenter  = .T.
    ShowTips    = .T.
    ControlBox  = .F.
    Closable    = .F.
    MaxButton   = .F.
    MinButton   = .F.
    Movable     = .T.
    TitleBar    = 0
    WindowType  = 1
    AlwaysOnTop = .T.
    Caption     = "Confirma" + CHR(231) + CHR(227) + "o de Senha"

    *--------------------------------------------------------------------------
    * Parametros recebidos do chamador - equivalem a ThisForm.ChamarForm /
    * Programa / Acesso / Tipo, que o Init legado preenche a partir de
    * Lparameters pForm, pProg, pAces, pTipo.
    *--------------------------------------------------------------------------
    this_cFormChamar = ""       && pForm - form a abrir apos autenticar
    this_cPrograma   = ""       && pProg - programa para fChecaAcesso()
    this_cAcesso     = ""       && pAces - parametro para fChecaAcesso()
    this_cTipo       = ""       && pTipo - "USUARIO" (SigCdUsu) ou "" (SigCdCli)

    *--------------------------------------------------------------------------
    * Estado da conferencia - ThisForm.AcessoOk e ThisForm.Usuario do legado,
    * que o Unload devolvia ao chamador num objeto com .Acesso/.Usuario.
    * A decisao mora no BO (SigSnSenBO.this_lAcessoOk / this_cUsuario); estas
    * duas sao o espelho que o chamador le depois do Show().
    *--------------------------------------------------------------------------
    this_lAcessoOk = .F.
    this_cUsuario  = ""

    *--------------------------------------------------------------------------
    * Estagio da leitura dos campos - preenchido por FormParaBO() e consumido
    * pelos dois funis de validacao e pelo picker.
    *
    * O codigo DIGITADO fica aqui, e nao numa property do BO, porque
    * SigSnSenBO.this_cUsuario eh o codigo JA RESOLVIDO: eh ele que
    * ValidarUsuario compara com o digitado
    * ("Padr(This.Tag,10) <> Padr(This.Value,10)" do legado) para decidir se
    * zera o contador de tentativas. Escrever o digitado ali faria as duas
    * pontas da comparacao serem o MESMO valor, a condicao nunca daria .T. e o
    * contador de tentativas jamais seria zerado ao trocar de usuario - defeito
    * silencioso, sem erro e sem log.
    *
    * A senha digitada, ao contrario, TEM slot proprio no BO (this_cSenha, que
    * eh o que ValidarSenha confere), por isso FormParaBO a repassa de fato.
    *--------------------------------------------------------------------------
    this_cUsuarioDigitado = ""
    this_cSenhaDigitada   = ""

    *--------------------------------------------------------------------------
    * Guarda de reentrancia do lookup modal de usuario: o picker eh modal, tira
    * o foco do campo e redispara o proprio LostFocus, empilhando um segundo
    * dialogo por cima do primeiro (regra #47).
    *--------------------------------------------------------------------------
    this_lEmLookup = .F.

    *--------------------------------------------------------------------------
    * Guarda de reentrancia da conferencia de senha: o corpo exibe o dialogo
    * "Deseja Digitar Novamente?", que eh MODAL, tira o foco do campo e faz o
    * proprio LostFocus disparar de novo - sem a guarda a mesma senha seria
    * conferida em cascata e o usuario levaria o dialogo repetido (regra #37).
    *--------------------------------------------------------------------------
    this_lEmValidacaoSenha = .F.

    *--------------------------------------------------------------------------
    * this_lDialogoEncerrado - .T. a partir do momento em que a resposta foi
    * publicada em this_lAcessoOk/this_cUsuario. Esconder a janela faz o campo
    * com foco perder o foco, e nem o lookup nem a conferencia podem rodar
    * DEPOIS de o chamador ter a resposta - revalidar ali sobrescreveria
    * this_lAcessoOk depois de lido.
    *--------------------------------------------------------------------------
    this_lDialogoEncerrado = .F.

    *--------------------------------------------------------------------------
    * this_cUltimoUsuarioValidado - ultimo codigo JA resolvido. O Valid legado
    * roda ao sair do campo; o LostFocus roda em TODA perda de foco, inclusive
    * na volta do proprio picker, e sem este guard o SELECT seria repetido (e o
    * picker poderia reabrir) a cada ida e volta de foco.
    *
    * A sentinela nao eh string vazia: vazio eh um valor LEGITIMO do campo
    * ("Else -> getSenha.Value = ''" do legado) e tem de ser processado na
    * primeira passada.
    *--------------------------------------------------------------------------
    this_cUltimoUsuarioValidado = "@@SEM VALIDACAO@@"

    *-- this_oBusinessObject e this_cMensagemErro vem declaradas de FormBase.

    *--------------------------------------------------------------------------
    * INIT - Recebe os mesmos 4 parametros OPCIONAIS do Lparameters legado.
    *
    * Todos opcionais, como no legado, que resolve cada um com
    * Iif(Type("pXxx")="C", pXxx, ""). Parametro omitido chega ao VFP como
    * logico .F., por isso cada atribuicao passa por VARTYPE - nunca
    * ALLTRIM(par_cXxx) direto. Nao ha validacao de obrigatoriedade: o harness
    * da etapa 06_testForm faz CREATEOBJECT(classe) SEM argumento nenhum, e
    * exigir parametro aqui reprovaria o teste sempre.
    *
    * Os parametros sao guardados ANTES do DODEFAULT porque eh o
    * FormBase.Init() que chama InicializarForm(), onde eles sao repassados ao
    * BO. DODEFAULT() tambem eh o que aplica SET DATE BRITISH / SET CENTURY ON
    * na datasession privada deste form (DataSession = 2 - regra #9.4).
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_cFormChamar, par_cPrograma, par_cAcesso, par_cTipo)
        LOCAL loc_lSucesso

        THIS.this_cFormChamar = IIF(VARTYPE(par_cFormChamar) = "C", ALLTRIM(par_cFormChamar), "")
        THIS.this_cPrograma   = IIF(VARTYPE(par_cPrograma) = "C", ALLTRIM(par_cPrograma), "")
        THIS.this_cAcesso     = IIF(VARTYPE(par_cAcesso) = "C", ALLTRIM(par_cAcesso), "")
        THIS.this_cTipo       = IIF(VARTYPE(par_cTipo) = "C", UPPER(ALLTRIM(par_cTipo)), "")

        loc_lSucesso = DODEFAULT()

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarParametros - Guarda de conexao, equivalente ao
    * "If (.poDataMgr.pnIdconn > 0) ... Else Messagebox(...) / Return .f."
    * do Init legado.
    *
    * PUBLIC de proposito (regra #3): o harness alcanca o metodo de fora da
    * classe. O bypass das duas flags de teste vem ANTES de qualquer checagem,
    * porque TesteAutomatico.prg define gnConnHandle = 0 como sentinela (nao
    * tenta conexao real) e espera que os forms pulem o acesso a dados pelas
    * flags, nao pelo handle.
    * Ret: .T. quando a tela pode ser montada
    *--------------------------------------------------------------------------
    PROCEDURE ValidarParametros()
        LOCAL loc_lValido
        loc_lValido = .T.

        IF TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
            RETURN .T.
        ENDIF
        IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
            RETURN .T.
        ENDIF

        DO CASE
            CASE TYPE("gnConnHandle") != "N"
                MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                    "o Com o Servidor de Banco de Dados...", "CreateObject")
                loc_lValido = .F.
            CASE gnConnHandle <= 0
                MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                    "o Com o Servidor de Banco de Dados...", "CreateObject")
                loc_lValido = .F.
        ENDCASE

        RETURN loc_lValido
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Monta a estrutura base da tela e o BO.
    *
    * Ordem: a guarda de conexao sai na frente (e o RETURN dela fica FORA do
    * TRY - regra #1); a aparencia e o cabecalho vem antes do BO para que a
    * visual seja construida mesmo quando o acesso a dados esta indisponivel,
    * que eh o cenario de gb_4c_ValidandoUI.
    * Ret: .T. se a tela pode abrir
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        IF !THIS.ValidarParametros()
            RETURN .F.
        ENDIF

        TRY
            THIS.ConfigurarAparencia()
            THIS.ConfigurarCabecalho()

            *-- Init legado:
            *--   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
            *--   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
            *-- O SCX guarda "Cadastro de Testes" nos dois labels (sobra do
            *-- template do framework) e o Init troca pelo Caption do form.
            THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
            THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption

            *-- Primeira metade dos campos: o icone de login e a linha
            *-- "Usuario :". Vem ANTES da criacao do BO de proposito: o legado
            *-- desenha a tela toda independentemente do estado da conexao, e
            *-- sob gb_4c_ValidandoUI o BO nem eh exercitado - a visual tem de
            *-- existir de todo modo.
            THIS.ConfigurarCamposUsuario()

            *-- Segunda metade dos campos: a linha "Senha :". Fecha os 5
            *-- controles de dados do dump.
            THIS.ConfigurarCamposSenha()

            *-- DEPOIS de TODO AddObject: BINDEVENT em controle que ainda nao
            *-- existe falha no proprio bind.
            THIS.LigarEventos()

            THIS.this_oBusinessObject = CREATEOBJECT("SigSnSenBO")

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                *-- Repassa ao BO o estado que o Init legado guardava no form
                *-- (ChamarForm/Programa/Acesso/Tipo) e estagia o conteudo dos
                *-- dois campos. DefinirTipo, dentro dele, alinha a
                *-- tabela/campo-chave de conferencia (SigCdUsu.Usuarios ou
                *-- SigCdCli.IClis).
                THIS.FormParaBO()

                *-- Init legado: .AcessoOk = .f. / .Usuario = [] / .Tentativas = 0
                THIS.this_oBusinessObject.LimparDados()
                THIS.this_lAcessoOk = .F.
                THIS.this_cUsuario  = ""
                THIS.this_lEmLookup = .F.

                THIS.this_lEmValidacaoSenha      = .F.
                THIS.this_lDialogoEncerrado      = .F.
                THIS.this_cUltimoUsuarioValidado = "@@SEM VALIDACAO@@"

                THIS.TornarControlesVisiveis(THIS)

                *-- DEPOIS do TornarControlesVisiveis, que mexe em Visible e
                *-- nao em Enabled: repoe o When do campo senha
                *-- ("Return Not Empty(ThisForm.getUsuario.Value)"), que com o
                *-- campo usuario em branco nasce travado.
                THIS.HabilitarCampos(.T.)

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                    "vel criar SigSnSenBO."
                MsgErro(THIS.this_cMensagemErro, ;
                    "Confirma" + CHR(231) + CHR(227) + "o de Senha")
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro ao inicializar FormSigSnSen")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarAparencia - Fundo da janela.
    *
    * Dump: Picture = ..\framework\imagens\new_background.jpg. O mesmo arquivo
    * existe em vbmp\, que eh a pasta de imagens do sistema novo; usa-se a
    * global JA resolvida gc_4c_CaminhoIcones, nunca um caminho remontado a
    * partir de gc_4c_CaminhoBase (que nao tem barra final).
    * Sem guarda IF FILE(): guarda ali so esconderia um alvo errado, que o VFP
    * aceita em silencio sem desenhar nada (regra #25).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarAparencia()
        THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCabecalho - Faixa cinza do cabecalho (cntSombra do legado).
    *
    * O SCX declara cntSombra.Width = 800 e os dois labels com Width = 769,
    * contra um form de Width = 400: eh artefato do Form Designer, que desenhou
    * o container quase 400px mais largo que a propria janela. Transcrever
    * esses literais recortaria o titulo (controle que passa da area do pai eh
    * cortado sem erro nenhum - regra #30), por isso o container acompanha
    * THIS.Width e os labels THIS.Width - 20, preservando a margem Left = 10 do
    * dump nos dois lados.
    *
    * Os labels levam AutoSize = .F. com Width E Height explicitos: AutoSize eh
    * no-op em Label criado por AddObject e, com WordWrap = .T., ainda DESCARTA
    * a Height - a de 46px colapsaria para 25 e cortaria o titulo (regra #23).
    * Os valores 40/46 sao os que o proprio Form Designer calculou.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCabecalho()
        THIS.AddObject("cnt_4c_Sombra", "Container")
        WITH THIS.cnt_4c_Sombra
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BorderWidth = 0
            .BackStyle   = 1
            .BackColor   = RGB(100, 100, 100)
            .Visible     = .T.
        ENDWITH

        *-- Label de sombra (preto, 1px abaixo do titulo, efeito de relevo)
        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
            .AutoSize      = .F.
            .FontBold      = .T.
            .FontName      = "Tahoma"
            .FontSize      = 18
            .FontUnderline = .F.
            .WordWrap      = .T.
            .Alignment     = 0
            .BackStyle     = 0
            .Caption       = THIS.Caption
            .Height        = 40
            .Left          = 10
            .Top           = 18
            .Width         = THIS.Width - 20
            .ForeColor     = RGB(0, 0, 0)
            .Rotation      = 0
            .Visible       = .T.
        ENDWITH

        *-- Label do titulo (branco sobre o cinza do container OPACO: aqui o
        *-- branco eh a cor correta, excecao prevista na regra #12)
        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
            .AutoSize    = .F.
            .FontBold    = .T.
            .FontName    = "Tahoma"
            .FontSize    = 18
            .WordWrap    = .T.
            .Alignment   = 0
            .BackStyle   = 0
            .Caption     = THIS.Caption
            .Height      = 46
            .Left        = 10
            .Top         = 17
            .Width       = THIS.Width - 20
            .ForeColor   = RGB(255, 255, 255)
            .ToolTipText = "T" + CHR(237) + "tulo do Relat" + CHR(243) + "rio"
            .Rotation    = 0
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposUsuario - PRIMEIRA METADE dos campos da tela.
    *
    * Os 5 controles de dados do dump (tasks\task832\
    * SigSnSen_form_codigo_fonte.txt, SECAO 2) formam duas linhas mais o icone:
    *   linha 1 -> lblNome "Usuario :" + getUsuario    <- ESTA fase
    *   linha 2 -> lblSenha "Senha :"  + getSenha      <- fase seguinte
    *   Image1  -> icone de login, a esquerda das duas <- ESTA fase
    *
    * O ICONE entra nesta metade por ORDEM DE CRIACAO, nao por afinidade: em
    * VFP9 o ultimo AddObject fica no topo do z-order, e a caixa do Image
    * (Left = 87, Width = 60 -> 87..147) encosta na faixa do rotulo
    * (Left = 141), que eh criado em seguida. Com o icone por ULTIMO ele
    * desenharia sobre os 6px iniciais do "U" de "Usuario :". Criando-o
    * PRIMEIRO, o rotulo (BackStyle = 0, transparente) fica por cima.
    * A ordem tambem eh a do legado: ZOrderSet do dump da Image1 = 7,
    * lblNome = 13, lblSenha = 15 (as proprias linhas ZOrderSet NAO sao
    * transcritas - a propriedade nao existe em runtime, eh bookkeeping do
    * Form Designer; o equivalente eh o METODO ZOrder(), que o legado nao
    * chama - regra #33).
    *
    * Nenhum destes controles leva ControlSource: o legado tambem nao os
    * vincula. Esta tela nao edita registro - ela confere uma senha e devolve
    * .Acesso/.Usuario ao chamador (Unload legado). Apontar os campos para um
    * cursor inexistente seria DEFEITO, nao cosmetica.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposUsuario()

        *-- Image1 do legado: icone de login.
        *--
        *-- .Picture vem ANTES de .Width/.Height. Image com Stretch = 0 (o
        *-- default, e o dump NAO declara Stretch) descarta a geometria
        *-- declarada e assume o tamanho NATURAL do arquivo no instante em que
        *-- o Picture eh atribuido - por isso o Picture primeiro, que eh
        *-- tambem a ordem do dump. Medido no arquivo: geral_login_60.jpg eh
        *-- um PNG de 32x32 (apesar da extensao .jpg), contra os 60x48 que o
        *-- SCX declara; logo o legado exibe o icone de 32x32 ancorado no
        *-- canto da caixa de 60x48, com o resto transparente - e eh essa
        *-- caixa que se transcreve. NUNCA "resolver" isso com Stretch = 1/2,
        *-- que deformaria a imagem (regra #25 / Image+Stretch).
        THIS.AddObject("img_4c_Image1", "Image")
        WITH THIS.img_4c_Image1
            .Picture = gc_4c_CaminhoIcones + "geral_login_60.jpg"
            .Top     = 117
            .Left    = 87
            .Width   = 60
            .Height  = 48
            .Visible = .T.
        ENDWITH

        *-- lblNome do legado: rotulo "Usuario :".
        *--
        *-- Classe do dump: label puro (nao a classe say do Framework), com
        *-- AutoSize = .T. Escreve-se AutoSize = .F. com Width E Height
        *-- explicitos: AutoSize eh no-op em Label criado por AddObject e,
        *-- combinado com WordWrap, chega a descartar a Height (regra #23). O
        *-- Width = 51 do dump JA eh o auto-size que o Form Designer calculou,
        *-- logo fixa-lo eh reproducao fiel. O dump nao traz Height - 15 eh a
        *-- altura de uma linha de Tahoma 8 bold, a mesma usada nos demais
        *-- rotulos 8pt do projeto.
        *--
        *-- Alignment = 0 (texto da esquerda): o dump nao declara Alignment
        *-- nem para este nem para lblSenha, e o label puro alinha a esquerda.
        *-- 141 + 51 = 192 contra o campo em 194 - os 2px de folga sao o
        *-- escalonamento que o legado calculou (regra #23); NUNCA trocar por
        *-- Alignment = 1, que jogaria o texto para a borda direita da caixa,
        *-- dentro do TextBox.
        *--
        *-- Sem TabIndex: o dump declara 9, acima do numero de controles com
        *-- TabIndex existentes neste ponto, e valor fora da faixa eh
        *-- DESCARTADO em silencio pelo VFP. Transcrever seria inerte e
        *-- enganoso - Label nao tem TabStop, nao recebe foco e nao participa
        *-- do ciclo do Tab.
        THIS.AddObject("lbl_4c_LblNome", "Label")
        WITH THIS.lbl_4c_LblNome
            .AutoSize   = .F.
            .FontBold   = .T.
            .FontItalic = .F.
            .FontName   = "Tahoma"
            .FontSize   = 8
            .BackStyle  = 0
            .Alignment  = 0
            .Caption    = "Usu" + CHR(225) + "rio :"
            .Top        = 113
            .Left       = 141
            .Width      = 51
            .Height     = 15
            .ForeColor  = RGB(90, 90, 90)
            .Visible    = .T.
        ENDWITH

        *-- getUsuario do legado: codigo do usuario a conferir.
        *--
        *-- Classe do dump: textbox puro. Format = "K!" transcrito como esta -
        *-- K seleciona o conteudo ao entrar, "!" forca MAIUSCULA, e ambos
        *-- mudam o que o usuario digita. NAO contem "M", entao o InputMask
        *-- nao seria lista de valores validos (regra #24) e o dump nao
        *-- declara InputMask nenhum - nao se inventa um.
        *--
        *-- MaxLength = 10 vem da LARGURA DA COLUNA, nunca do Width em pixels
        *-- (regra #19): o campo alimenta SigCdUsu.Usuarios char(10) quando
        *-- Tipo = "USUARIO" e SigCdCli.IClis char(10) no caso default -
        *-- conferido em docs\schema.sql, as duas sao char(10).
        *--
        *-- Alignment NAO eh declarado porque o dump tambem nao declara:
        *-- TextBox criado por AddObject nasce com Alignment = 3, o mesmo
        *-- valor que o legado herda da classe base.
        *--
        *-- ForeColor = RGB(90, 90, 90) eh o do dump. A regra #12 (cinza
        *-- canonico) fala de Label; aqui o valor eh transcricao direta.
        *--
        *-- TabIndex = 1 eh o literal do dump e cabe na faixa (ha 3 controles
        *-- com TabIndex criados ate aqui), logo o VFP o aplica e o campo
        *-- assume a PRIMEIRA posicao do ciclo. Isso tambem reproduz o
        *-- "ThisForm.getUsuario.SetFocus" do Init legado sem inventar um
        *-- Activate que o legado nao tem: sendo o primeiro tab-able, ele
        *-- recebe o foco quando a janela abre. SetFocus() dentro do Init
        *-- estouraria, porque a janela ainda nao esta visivel.
        THIS.AddObject("txt_4c_Usuario", "TextBox")
        WITH THIS.txt_4c_Usuario
            .Value         = ""
            .FontBold      = .T.
            .FontName      = "Tahoma"
            .FontShadow    = .F.
            .FontSize      = 12
            .BackStyle     = 0
            .Format        = "K!"
            .MaxLength     = 10
            .SelectOnEntry = .F.
            .Top           = 106
            .Left          = 194
            .Width         = 119
            .Height        = 30
            .ForeColor     = RGB(90, 90, 90)
            .TabIndex      = 1
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposSenha - SEGUNDA METADE dos campos da tela: a linha
    * "Senha :" (lblSenha + getSenha do legado). Com ela a superficie do form
    * esta completa - o dump nao tem mais objeto nenhum.
    *
    * Como na primeira metade, nenhum dos dois leva ControlSource: o legado
    * tambem nao os vincula, porque esta tela nao edita registro - ela confere
    * uma senha e devolve .Acesso/.Usuario ao chamador.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposSenha()

        *-- lblSenha do legado: rotulo "Senha :".
        *--
        *-- Mesmo tratamento do lbl_4c_LblNome: classe label pura declarando
        *-- AutoSize = .T. no dump, escrita aqui como AutoSize = .F. com Width
        *-- E Height explicitos, porque AutoSize eh no-op em Label criado por
        *-- AddObject e, com WordWrap, chega a descartar a Height (regra #23).
        *-- O Width = 43 do dump JA eh o auto-size que o Form Designer
        *-- calculou. Height = 15 eh a altura de uma linha de Tahoma 8 bold, a
        *-- mesma do rotulo irmao.
        *--
        *-- Alignment = 0 (texto da esquerda), porque o dump nao declara
        *-- Alignment e label puro alinha a esquerda. O Left = 149 eh 8px a
        *-- mais que o do rotulo de cima (141) exatamente porque a legenda eh
        *-- mais curta: 149 + 43 = 192, o mesmo ponto final do "Usuario :", 2px
        *-- antes do campo em 194. Esse escalonamento eh o calculo do legado
        *-- (regra #23) - NUNCA trocar por Alignment = 1, que jogaria o texto
        *-- para a borda direita da caixa, por cima do TextBox.
        *--
        *-- Sem TabIndex, pelo mesmo motivo do rotulo irmao: o dump declara 10,
        *-- fora da faixa de controles com TabIndex existentes, e valor fora da
        *-- faixa eh DESCARTADO em silencio pelo VFP. Label nao tem TabStop,
        *-- nao recebe foco e nao participa do ciclo do Tab.
        THIS.AddObject("lbl_4c_LblSenha", "Label")
        WITH THIS.lbl_4c_LblSenha
            .AutoSize   = .F.
            .FontBold   = .T.
            .FontItalic = .F.
            .FontName   = "Tahoma"
            .FontSize   = 8
            .BackStyle  = 0
            .Alignment  = 0
            .Caption    = "Senha :"
            .Top        = 146
            .Left       = 149
            .Width      = 43
            .Height     = 15
            .ForeColor  = RGB(90, 90, 90)
            .Visible    = .T.
        ENDWITH

        *-- getSenha do legado: senha a conferir.
        *--
        *-- PasswordChar = "*" eh o literal do dump e eh o que mascara a
        *-- digitacao - a propriedade mais importante deste bloco.
        *--
        *-- Format = "K!" transcrito como esta: K seleciona o conteudo ao
        *-- entrar e "!" forca MAIUSCULA. NAO contem "M", logo o InputMask nao
        *-- seria lista de valores validos (regra #24) e o dump nao declara
        *-- InputMask nenhum - nao se inventa um. O "!" MUDA o dado conferido,
        *-- entao descarta-lo tornaria a comparacao sensivel a caixa e
        *-- recusaria senha que o legado aceita.
        *--
        *-- MaxLength = 10 vem da LARGURA DA COLUNA, nunca do Width em pixels
        *-- (regra #19): conferido em docs\schema.sql, SigCdUsu.senhas e
        *-- SigCdCli.senhas sao as duas char(10) - e eh tambem o literal do
        *-- dump.
        *--
        *-- SelectOnEntry NAO eh declarado porque o dump tambem nao declara
        *-- para este campo (so para getUsuario, onde vale .F.) - fica no
        *-- default da classe base, como no legado.
        *--
        *-- Alignment tambem nao eh declarado: TextBox criado por AddObject
        *-- nasce com Alignment = 3, o mesmo que o legado herda da base.
        *--
        *-- Enabled reproduz o When do legado
        *-- ("Return Not Empty(ThisForm.getUsuario.Value)"), calculado por
        *-- SenhaEditavel(). When NAO pode ser ligado por BINDEVENT: o bind
        *-- DESCARTA o retorno do delegate, entao um When ligado assim nao
        *-- bloquearia a entrada no campo (regra #3). Reproduzir When por
        *-- Enabled eh o que o projeto ja faz (Formsigopsen, FormCLC).
        *-- Divergencia visual conhecida e aceita: o legado deixava o campo com
        *-- aparencia normal e apenas inalcancavel pelo foco, enquanto Enabled
        *-- o exibe acinzentado. Nao se declaram DisabledBackColor/
        *-- DisabledForeColor porque o dump nao as declara (regra #33) - o
        *-- estado desabilitado usa o default do VFP.
        THIS.AddObject("txt_4c_Senha", "TextBox")
        WITH THIS.txt_4c_Senha
            .Value        = ""
            .FontBold     = .T.
            .FontName     = "Tahoma"
            .FontShadow   = .F.
            .FontSize     = 12
            .BackStyle    = 0
            .Format       = "K!"
            .MaxLength    = 10
            .PasswordChar = "*"
            .Top          = 139
            .Left         = 194
            .Width        = 119
            .Height       = 30
            .ForeColor    = RGB(90, 90, 90)
            .TabIndex     = 2
            .Enabled      = THIS.SenhaEditavel()
            .Visible      = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * LigarEventos - Liga por BINDEVENT os eventos que o legado escreve nos
    * controles. Roda DEPOIS de todo AddObject: BINDEVENT em controle que ainda
    * nao existe falha no proprio bind.
    *
    *   getUsuario.GotFocus -> UsuarioGotFocus   (This.Tag = This.Value)
    *   getUsuario.Valid    -> UsuarioLostFocus  (+ Exec)
    *   getSenha.Valid      -> SenhaLostFocus    (+ Exec)
    *   getSenha.When       -> NAO eh ligado - vira Enabled (ver
    *                          ConfigurarCamposSenha e AtualizarEstadoSenha)
    *
    * "LostFocus" e nao "Valid": BINDEVENT em "Valid" de TextBox nao dispara de
    * forma confiavel, e o Valid legado roda ao SAIR do campo, que eh
    * exatamente o LostFocus. Ligar o lookup em "KeyPress" sem testar a tecla
    * faria o picker subir a CADA caractere e o usuario nao conseguiria
    * terminar de digitar o codigo (regra #47).
    *
    * KeyPress e DblClick do campo usuario sao entradas ADICIONAIS do mesmo
    * picker, pela convencao do projeto (F4 / duplo clique). Sao aditivas: o
    * legado nao tem KeyPress nem DblClick neste form, e nenhuma outra tecla eh
    * interceptada.
    *
    * InteractiveChange do campo usuario mantem o When do campo senha VIVO
    * enquanto o usuario digita - no legado o When eh reavaliado a cada
    * tentativa de entrar no campo, e Enabled precisa de alguem que o
    * recalcule.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LigarEventos()
        BINDEVENT(THIS.txt_4c_Usuario, "GotFocus", THIS, "UsuarioGotFocus")
        BINDEVENT(THIS.txt_4c_Usuario, "LostFocus", THIS, "UsuarioLostFocus")
        BINDEVENT(THIS.txt_4c_Usuario, "KeyPress", THIS, "UsuarioKeyPress")
        BINDEVENT(THIS.txt_4c_Usuario, "DblClick", THIS, "UsuarioDblClick")
        BINDEVENT(THIS.txt_4c_Usuario, "InteractiveChange", THIS, "AtualizarEstadoSenha")

        BINDEVENT(THIS.txt_4c_Senha, "LostFocus", THIS, "SenhaLostFocus")

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * SenhaEditavel - Predicado do When do campo senha legado:
    *
    *     PROCEDURE When
    *     Return Not Empty(ThisForm.getUsuario.Value)
    *
    * Repare que o legado testa o TEXTBOX, nao o usuario JA RESOLVIDO: basta o
    * campo nao estar em branco para o campo senha abrir. Transcrito como esta
    * - trocar por "usuario resolvido no BO" fecharia o campo em situacao em
    * que o legado o abre.
    *
    * PUBLIC: usado por AtualizarEstadoSenha e pelos testes do harness.
    * Ret: .T. quando o campo senha aceita digitacao
    *--------------------------------------------------------------------------
    PROCEDURE SenhaEditavel()
        IF !PEMSTATUS(THIS, "txt_4c_Usuario", 5)
            RETURN .F.
        ENDIF

        RETURN !EMPTY(ALLTRIM(NVL(THIS.txt_4c_Usuario.Value, "")))
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizarEstadoSenha - Reaplica o When do campo senha em Enabled.
    *
    * Chamado no fim do InicializarForm, pelo funil de validacao do usuario e
    * por BINDEVENT no InteractiveChange do campo usuario, de modo que o estado
    * acompanhe a digitacao como o When legado acompanhava.
    *
    * Delega a HabilitarCampos, que eh o funil: quem precisa so reavaliar o
    * When continua chamando este nome (eh o delegate do BINDEVENT e o que os
    * testes conhecem), e quem precisa travar a tela inteira chama
    * HabilitarCampos(.F.).
    *
    * PUBLIC: exigencia do BINDEVENT (regra #3) - PROTECTED falharia em
    * silencio.
    *--------------------------------------------------------------------------
    PROCEDURE AtualizarEstadoSenha()
        THIS.HabilitarCampos(.T.)

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Funil de Enabled dos dois campos da tela.
    *
    * Reproduz o unico "habilita/desabilita" que o legado tem - o
    * "PROCEDURE When / Return Not Empty(ThisForm.getUsuario.Value)" de
    * getSenha - e acrescenta o travamento pos-resposta.
    *
    * O travamento nao eh invencao: no legado o ultimo passo de TODO desfecho
    * eh ThisForm.Release, que destroi os controles e com eles qualquer
    * possibilidade de voltar a digitar. Aqui a janela eh apenas ESCONDIDA
    * (Hide, para o chamador poder ler .Usuario/.Acesso depois do Show), e os
    * dois TextBox continuam vivos em memoria - alcancaveis por quem tiver a
    * referencia do form. Desabilita-los depois de publicar a resposta eh o que
    * reproduz a indisponibilidade que o Release legado produzia.
    *
    * Por isso this_lDialogoEncerrado tem precedencia sobre o argumento: depois
    * de encerrado, nem o InteractiveChange (que chama AtualizarEstadoSenha ->
    * HabilitarCampos(.T.)) consegue reabrir a tela.
    *
    * Nao ha property de estado do BO nesta condicao: o unico predicado eh o
    * conteudo do PROPRIO campo usuario, lido por SenhaEditavel(). Ler aqui uma
    * flag de BO que nenhum metodo escreve eh o defeito classico desta fase -
    * a tela nasceria com o campo morto, sem erro e sem log.
    *
    * PUBLIC: chamado pelo InicializarForm, pelos funis de validacao, por
    * FecharDialogo e pelos testes do harness (PROTECTED reprovaria o harness,
    * que chama de fora da classe - regra #3).
    *
    * Par: par_lHabilitar - .F. trava os dois campos; omitido/.T. = estado
    *                       normal (usuario livre, senha conforme o When)
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHabilitar

        loc_lHabilitar = IIF(PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L", ;
            par_lHabilitar, .T.)

        IF THIS.this_lDialogoEncerrado
            loc_lHabilitar = .F.
        ENDIF

        IF PEMSTATUS(THIS, "txt_4c_Usuario", 5)
            THIS.txt_4c_Usuario.Enabled = loc_lHabilitar
        ENDIF

        IF PEMSTATUS(THIS, "txt_4c_Senha", 5)
            THIS.txt_4c_Senha.Enabled = loc_lHabilitar AND THIS.SenhaEditavel()
        ENDIF

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - Zera os dois campos da tela.
    *
    * Eh o "This.Value" que o legado apaga nos dois ramos de recusa do Valid do
    * usuario:
    *   acesso negado (ramo SigCdCli) -> This.Value = ' '
    *   sem acesso ao programa        -> This.Value = []
    * e, nos dois casos, o campo senha vai junto - sem usuario o When legado
    * fecharia o campo de todo modo.
    *
    * NAO chama BO.LimparDados(): o nome diz CAMPOS, e o legado nao zera o
    * contador de tentativas nesses dois ramos (quem zera eh a troca de usuario
    * bem-sucedida, dentro de ValidarUsuario). Zerar aqui daria ao usuario
    * tentativas extras de senha a cada recusa.
    *
    * A sentinela this_cUltimoUsuarioValidado volta a "" porque o campo agora
    * esta vazio: eh o estado que o guard de valor-nao-mudou tem de enxergar
    * na proxima perda de foco.
    *
    * PROTECTED: FormBase declara LimparCampos como PROTECTED e VFP9 nao
    * permite ALARGAR o escopo de metodo herdado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        IF PEMSTATUS(THIS, "txt_4c_Usuario", 5)
            THIS.txt_4c_Usuario.Value = ""
        ENDIF

        IF PEMSTATUS(THIS, "txt_4c_Senha", 5)
            THIS.txt_4c_Senha.Value = ""
        ENDIF

        THIS.this_cUsuarioDigitado       = ""
        THIS.this_cSenhaDigitada         = ""
        THIS.this_cUltimoUsuarioValidado = ""

        THIS.HabilitarCampos(.T.)

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - UNICO ponto de leitura dos campos da tela.
    *
    * O legado le o controle direto, em cada Valid:
    *   getUsuario.Valid -> This.Value           (e ThisForm.Usuario = This.Value)
    *   getSenha.Valid   -> lcCli = Padr(ThisForm.getUsuario.Value, 10)
    *                       Alltrim(This.Value)
    * e o Init legado repassa ao estado da tela os 4 parametros do chamador:
    *   .ChamarForm / .Programa / .Acesso / .Tipo
    *
    * Os dois lados estao aqui. A normalizacao eh UMA: UPPER + ALLTRIM no
    * codigo do usuario (o mesmo que o Format = "K!" do campo ja aplica na
    * digitacao, e que o PADR do legado assume) e ALLTRIM na senha, que eh
    * exatamente o "Alltrim(This.Value)" com que o legado a compara. Antes
    * desta fase cada um dos tres consumidores repetia a sua propria copia
    * dessa expressao.
    *
    * DefinirTipo so eh chamada quando o tipo MUDA: ela recria o objeto
    * DataAccess, e este metodo roda a cada perda de foco dos campos.
    *
    * Campo em BRANCO eh transferido como branco, sem guarda: vazio eh valor
    * LEGITIMO nesta tela - eh o "Else -> ThisForm.getSenha.Value = ''" do
    * Valid do usuario, que tem de ser processado.
    *
    * PROTECTED: FormBase declara FormParaBO como PROTECTED e VFP9 nao permite
    * ALARGAR o escopo de metodo herdado.
    * Ret: .T. quando os valores tambem chegaram ao BO
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_oBO, loc_lSucesso
        loc_lSucesso = .F.

        *-- O estagio eh preenchido mesmo sem BO: sob gb_4c_ValidandoUI a tela
        *-- existe e o BO pode nao, e os consumidores leem estas properties.
        THIS.this_cUsuarioDigitado = ""
        THIS.this_cSenhaDigitada   = ""

        IF PEMSTATUS(THIS, "txt_4c_Usuario", 5)
            THIS.this_cUsuarioDigitado = UPPER(ALLTRIM(NVL(THIS.txt_4c_Usuario.Value, "")))
        ENDIF

        IF PEMSTATUS(THIS, "txt_4c_Senha", 5)
            THIS.this_cSenhaDigitada = ALLTRIM(NVL(THIS.txt_4c_Senha.Value, ""))
        ENDIF

        loc_oBO = THIS.this_oBusinessObject

        IF VARTYPE(loc_oBO) = "O"
            IF UPPER(ALLTRIM(NVL(loc_oBO.this_cTipo, ""))) != UPPER(ALLTRIM(THIS.this_cTipo))
                loc_oBO.DefinirTipo(THIS.this_cTipo)
            ENDIF

            loc_oBO.this_cFormChamar = THIS.this_cFormChamar
            loc_oBO.this_cPrograma   = THIS.this_cPrograma
            loc_oBO.this_cAcesso     = THIS.this_cAcesso
            loc_oBO.this_cSenha      = THIS.this_cSenhaDigitada

            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - Devolve aos campos o que o BO resolveu.
    *
    * Legado, no Valid do usuario:
    *   This.Value = Iif(Lastkey()=27, '', crListaRemota.Usuarios)  (pos-picker)
    *   ThisForm.Usuario = This.Value
    * e, quando ValidarUsuario resolve um usuario, o BO zera this_cSenha - que
    * eh o "ThisForm.getSenha.Value = ''" do legado chegando de volta a tela.
    *
    * GUARDA no campo usuario: o codigo so eh escrito quando o BO TEM usuario
    * resolvido. Em recusa o BO zera this_cUsuario, e escrever esse vazio no
    * campo APAGARIA o codigo que o usuario acabou de digitar - ele levaria a
    * mensagem e o campo voltaria em branco, sem sequencia de teclas que
    * resolvesse (regras #37 e #50). Quem apaga o campo eh LimparCampos, nos
    * dois ramos em que o legado manda apagar explicitamente.
    *
    * O campo senha, ao contrario, acompanha o BO sem guarda: espelhar o
    * this_cSenha zerado EH a ordem do legado.
    *
    * MontarRetorno cuida do par .Usuario/.Acesso que o chamador le, e eh
    * chamada daqui para nao haver duas copias da mesma transferencia. A
    * reciproca nao vale - FecharDialogo chama MontarRetorno e NAO este metodo,
    * porque ele roda depois de LimparCampos nos ramos de recusa e reescrever
    * os campos ali desfaria a limpeza que o legado ordena.
    *
    * PROTECTED: FormBase declara BOParaForm como PROTECTED e VFP9 nao permite
    * ALARGAR o escopo de metodo herdado.
    * Ret: .T. quando havia BO para espelhar
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oBO

        loc_oBO = THIS.this_oBusinessObject

        IF VARTYPE(loc_oBO) != "O"
            RETURN .F.
        ENDIF

        IF PEMSTATUS(THIS, "txt_4c_Usuario", 5)
            IF !EMPTY(ALLTRIM(NVL(loc_oBO.this_cUsuario, "")))
                THIS.txt_4c_Usuario.Value = ALLTRIM(loc_oBO.this_cUsuario)
                THIS.this_cUsuarioDigitado = UPPER(ALLTRIM(loc_oBO.this_cUsuario))
            ENDIF
        ENDIF

        IF PEMSTATUS(THIS, "txt_4c_Senha", 5)
            THIS.txt_4c_Senha.Value  = ALLTRIM(NVL(loc_oBO.this_cSenha, ""))
            THIS.this_cSenhaDigitada = ALLTRIM(NVL(loc_oBO.this_cSenha, ""))
        ENDIF

        THIS.MontarRetorno()
        THIS.HabilitarCampos(.T.)

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * UsuarioGotFocus - GotFocus do campo usuario legado:
    *
    *     PROCEDURE GotFocus
    *     This.Tag = This.Value
    *
    * O legado guarda em Tag o valor que ESTAVA no campo ao receber o foco, e
    * usa isso no Valid para decidir se zera o contador de tentativas
    * ("If (Padr(This.Tag,10) <> Padr(This.Value,10)) -> Tentativas = 0").
    *
    * A DECISAO mora no BO (SigSnSenBO.ValidarUsuario compara o codigo digitado
    * com o this_cUsuario ja resolvido, que eh o mesmo valor que o Tag carrega
    * nos caminhos reais). Tag eh transcrita de todo modo porque eh o estado
    * que o legado mantem no proprio controle.
    *
    * Tag eh propriedade de tipo CHARACTER apenas - por isso o ALLTRIM/NVL em
    * vez de atribuir .Value cru.
    *
    * PUBLIC: exigencia do BINDEVENT.
    *--------------------------------------------------------------------------
    PROCEDURE UsuarioGotFocus()
        IF PEMSTATUS(THIS, "txt_4c_Usuario", 5)
            THIS.txt_4c_Usuario.Tag = ALLTRIM(NVL(THIS.txt_4c_Usuario.Value, ""))
        ENDIF

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * UsuarioLostFocus - Equivalente ao Valid do campo usuario legado.
    *
    * WRAPPER FINO, so para a guarda de reentrancia: o corpo fica em
    * UsuarioLostFocusExec() porque ele tem RETURN antecipado em varios
    * caminhos (BO ausente, valor ja validado) e, com set/clear no proprio
    * corpo, qualquer um desses RETURN deixaria a flag LIGADA para sempre - e
    * dai o lookup nunca mais abriria (regra #47). O wrapper libera a flag em
    * UMA linha que nenhum RETURN do corpo consegue pular.
    *
    * A reentrancia eh real: o picker eh MODAL, tira o foco do campo e faz o
    * proprio LostFocus disparar de novo; sem a guarda abririam DOIS dialogos
    * empilhados (regra #37).
    *
    * this_lDialogoEncerrado barra a passada que acontece DEPOIS do Hide():
    * esconder a janela faz o campo com foco perder o foco, e revalidar ali
    * sobrescreveria a resposta ja publicada ao chamador.
    *
    * PUBLIC: BINDEVENT so funciona com metodo PUBLIC - PROTECTED falha em
    * silencio (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE UsuarioLostFocus()
        IF THIS.this_lEmLookup OR THIS.this_lDialogoEncerrado
            RETURN
        ENDIF

        THIS.this_lEmLookup = .T.
        THIS.UsuarioLostFocusExec()
        THIS.this_lEmLookup = .F.

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * UsuarioLostFocusExec - Corpo do Valid do campo usuario legado, na ordem
    * em que o legado o escreve:
    *
    *   If Not Empty(This.Value)
    *       If (ThisForm.Tipo = 'USUARIO')
    *           loLista = CreateObject('fwBuscaExt', ..., 'SigCdUsu', ...,
    *                                  'Usuarios', This.Value, ...,
    *                                  [Not cAtivos='N'])
    *           If Not loLista.plAchouRegistro -> mAddColuna x2 + Show
    *           This.Value = Iif(Lastkey()=27, '', crListaRemota.Usuarios)
    *       Else
    *           If !fAcessoContas(Usuar, [], 'C', This.Value, This, .F.)
    *               MessageBox('Acesso Negado...', 48, '')
    *               This.Value = ' '
    *               Return(.F.)
    *       ThisForm.Usuario = This.Value
    *       If (Padr(This.Tag,10) <> Padr(This.Value,10)) -> Tentativas = 0
    *       If Not Empty(This.Value) And Not Empty(ThisForm.Programa)
    *           llAce = fChecaAcesso(Programa, Acesso, .f., This.Value)
    *           If Not llAce -> MessageBox(...) / This.Value = [] /
    *                           ThisForm.Release
    *   Else
    *       ThisForm.getSenha.Value = ''
    *   EndIf
    *   This.Refresh
    *
    * TRES desvios deliberados:
    *
    * (1) O ramo "USUARIO" nao reproduz a atribuicao INCONDICIONAL
    *     "This.Value = Iif(Lastkey()=27, '', crListaRemota.Usuarios)". Com o
    *     picker dispensado por outro caminho que nao o ESC, o legado grava no
    *     campo o codigo do registro em que o cursor por acaso parou - isto eh,
    *     o usuario digita um codigo, desiste da lista e o campo volta
    *     preenchido com OUTRO usuario. Aqui o codigo eh gravado apenas quando
    *     houve selecao de fato, e o que o usuario digitou nunca eh APAGADO
    *     quando nao houve (regras #37 e #50). O desfecho eh o mesmo do legado
    *     - nao autentica e o dialogo continua aberto -, sem a troca de valor
    *     nas costas do usuario.
    *
    * (2) O ramo default (SigCdCli) chama fAcessoContas SEM os dois ultimos
    *     argumentos do legado (o proprio TextBox e .F.), e nao abre lista.
    *     Com objeto nesses argumentos a funcao entra no ramo de lookup com UI
    *     e AUTO-PREENCHE o campo com o primeiro registro que CONTENHA o valor
    *     digitado, mesmo sem escolha do usuario - defeito ja catalogado no
    *     projeto. Sem objeto ela faz match EXATO, que eh a semantica de
    *     "Acesso Negado...". A chamada mora no BO
    *     (SigSnSenBO.ValidarUsuario), nao aqui.
    *     O "This.Value = ' '" deste ramo EH transcrito: limpar o campo aqui eh
    *     ordem explicita do legado em caso de acesso negado, nao a invencao
    *     que a regra #50 proibe (ali o proibido eh o migrador criar um
    *     aviso + clear que o legado nao tem).
    *
    * (3) ThisForm.Release vira FecharDialogo(), que publica a resposta e
    *     esconde a janela em vez de destrui-la - o chamador precisa ler
    *     .Usuario/.Acesso DEPOIS do Show().
    *
    * Sem RETURN dentro do TRY (regra #1): os caminhos internos usam
    * loc_lProsseguir e nao ha RETURN algum no bloco. Os RETURN dos guards
    * estao ANTES do TRY.
    *
    * PUBLIC: chamado pelo wrapper e pelos testes do harness.
    *--------------------------------------------------------------------------
    PROCEDURE UsuarioLostFocusExec()
        LOCAL loc_oBO, loc_cValor, loc_lAchou, loc_lProsseguir, loc_oErro

        loc_oBO = THIS.this_oBusinessObject

        IF VARTYPE(loc_oBO) != "O" OR !PEMSTATUS(THIS, "txt_4c_Usuario", 5)
            RETURN
        ENDIF

        *-- UNICO ponto de leitura dos campos (e repasse dos parametros do
        *-- chamador ao BO): o legado le "This.Value" direto aqui dentro.
        THIS.FormParaBO()
        loc_cValor = THIS.this_cUsuarioDigitado

        *-- Guard de valor-nao-mudou: o Valid legado roda ao sair do campo; o
        *-- LostFocus roda em TODA perda de foco, inclusive na volta do proprio
        *-- picker.
        IF loc_cValor == THIS.this_cUltimoUsuarioValidado
            RETURN
        ENDIF

        loc_lAchou      = .F.
        loc_lProsseguir = .T.

        TRY
            IF EMPTY(loc_cValor)
                *-- Legado: "Else ThisForm.getSenha.Value = ''". Campo vazio
                *-- nao eh erro: nao valida nada, so limpa a senha. O
                *-- AtualizarEstadoSenha no fim deste metodo volta a travar o
                *-- campo senha, como o When legado faria.
                *--
                *-- ValidarUsuario("") zera this_cSenha no BO, e eh BOParaForm
                *-- que leva esse zero ao campo - eh o "getSenha.Value = ''" do
                *-- legado, chegando pelo caminho normal de volta em vez de uma
                *-- atribuicao solta.
                loc_oBO.ValidarUsuario("")
                THIS.BOParaForm()

                THIS.this_cUltimoUsuarioValidado = loc_cValor
                loc_lProsseguir                  = .F.
            ENDIF

            IF loc_lProsseguir
                IF UPPER(ALLTRIM(THIS.this_cTipo)) == "USUARIO"
                    *-- fwBuscaExt do legado: tenta o match EXATO e, so quando
                    *-- nao acha, abre a lista. SigSnSenBO.ValidarUsuario eh o
                    *-- match exato honrando [Not cAtivos='N'].
                    loc_lAchou = loc_oBO.ValidarUsuario(loc_cValor)

                    IF !loc_lAchou
                        *-- "If Not loLista.plAchouRegistro -> loLista.Show()".
                        *-- Falha de CONSULTA tambem cai aqui, e eh o proprio
                        *-- AbrirBuscaUsuario quem a reporta - no legado era o
                        *-- Init do fwBuscaExt que reclamava, pelo mesmo motivo.
                        IF THIS.AbrirBuscaUsuario()
                            *-- AbrirBuscaUsuario ja atualizou o estagio com o
                            *-- codigo escolhido na lista
                            loc_cValor = THIS.this_cUsuarioDigitado
                            loc_lAchou = loc_oBO.ValidarUsuario(loc_cValor)
                        ENDIF
                    ENDIF
                ELSE
                    *-- Ramo default (SigCdCli): fAcessoContas sem UI, no BO.
                    loc_lAchou = loc_oBO.ValidarUsuario(loc_cValor)

                    IF !loc_lAchou
                        *-- Legado: MessageBox('Acesso Negado...', 48, '') +
                        *-- This.Value = ' ' + Return(.F.)
                        MsgAviso(IIF(EMPTY(ALLTRIM(NVL(loc_oBO.this_cMensagemErro, ""))), ;
                            "Acesso Negado...", ALLTRIM(loc_oBO.this_cMensagemErro)), ;
                            "Aten" + CHR(231) + CHR(227) + "o")

                        THIS.LimparCampos()
                        loc_cValor = ""
                    ENDIF
                ENDIF

                THIS.this_cUltimoUsuarioValidado = loc_cValor

                IF loc_lAchou
                    *-- Legado: ThisForm.Usuario = This.Value (mais o
                    *-- "getSenha.Value = ''" que o BO sinaliza zerando
                    *-- this_cSenha). O contador de tentativas ja foi zerado
                    *-- dentro do BO quando o codigo mudou.
                    THIS.BOParaForm()

                    *-- Legado: If Not Empty(This.Value) And
                    *--         Not Empty(ThisForm.Programa) -> fChecaAcesso
                    IF !loc_oBO.VerificarAcessoPrograma(loc_cValor)
                        MsgErro(IIF(EMPTY(ALLTRIM(NVL(loc_oBO.this_cMensagemErro, ""))), ;
                            "O Usu" + CHR(225) + "rio " + loc_cValor + " N" + CHR(227) + ;
                            "o Possui Acesso Para Efetuar a Libera" + CHR(231) + ;
                            CHR(227) + "o!!!", ALLTRIM(loc_oBO.this_cMensagemErro)), ;
                            "Programa : " + ALLTRIM(THIS.this_cPrograma) + ;
                            " - Par" + CHR(226) + "metro : " + ALLTRIM(THIS.this_cAcesso))

                        *-- Legado: This.Value = [] + ThisForm.Release
                        THIS.LimparCampos()
                        THIS.FecharDialogo()
                    ENDIF
                ELSE
                    THIS.this_cUsuario  = ""
                    THIS.this_lAcessoOk = .F.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro ao validar o usu" + CHR(225) + "rio")
        ENDTRY

        *-- Legado: This.Refresh (ultima linha do Valid)
        THIS.AtualizarEstadoSenha()
        THIS.txt_4c_Usuario.Refresh()

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * UsuarioKeyPress - Entrada ADICIONAL do picker pela tecla F4 (115),
    * convencao do projeto. O legado nao tem KeyPress neste form.
    *
    * F4 chama AbrirBuscaUsuario() DIRETO em vez de delegar ao funil do
    * LostFocus: o funil comeca tratando "campo vazio" como "nao valida nada",
    * e F4 com o campo em branco tem de ABRIR A LISTA COMPLETA.
    *
    * Nenhuma outra tecla eh interceptada: o IF sem ELSE deixa a digitacao
    * seguir normalmente. Sem este teste de tecla o picker subiria a CADA
    * caractere (regra #47).
    *
    * A guarda de reentrancia aqui eh SAVE/RESTORE, nao set/clear: este handler
    * pode ser alcancado de dentro de um fluxo que ja ligou a flag, e um clear
    * simples a liberaria cedo demais (regra #47).
    *
    * LPARAMETERS obrigatorio - handler de KeyPress sem os parametros do evento
    * estoura a cada tecla (regra #3).
    *
    * PUBLIC: exigencia do BINDEVENT.
    *--------------------------------------------------------------------------
    PROCEDURE UsuarioKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_lEmLookupAnt

        IF PCOUNT() < 1 OR VARTYPE(par_nKeyCode) != "N"
            RETURN
        ENDIF

        IF par_nKeyCode = 115 AND !THIS.this_lDialogoEncerrado
            loc_lEmLookupAnt    = THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AbrirBuscaUsuario()
            THIS.this_lEmLookup = loc_lEmLookupAnt

            THIS.AtualizarEstadoSenha()
        ENDIF

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * UsuarioDblClick - Terceira entrada do mesmo picker, pela convencao do
    * projeto (duplo clique no campo com lookup). Aditiva, como o F4.
    *
    * Guarda SAVE/RESTORE pelo mesmo motivo do UsuarioKeyPress.
    *
    * PUBLIC: exigencia do BINDEVENT.
    *--------------------------------------------------------------------------
    PROCEDURE UsuarioDblClick()
        LOCAL loc_lEmLookupAnt

        IF THIS.this_lDialogoEncerrado
            RETURN
        ENDIF

        loc_lEmLookupAnt    = THIS.this_lEmLookup
        THIS.this_lEmLookup = .T.
        THIS.AbrirBuscaUsuario()
        THIS.this_lEmLookup = loc_lEmLookupAnt

        THIS.AtualizarEstadoSenha()

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaUsuario - O UNICO picker desta tela. Legado, dentro do Valid do
    * campo usuario:
    *
    *   loLista = CreateObject('fwBuscaExt', ThisForm.poDataMgr.pnIdConn,
    *                          'SigCdUsu', 'crListaRemota', 'Usuarios',
    *                          This.Value, 'Selecao', 500, .f.,
    *                          [Not cAtivos='N'])
    *   If Not loLista.plAchouRegistro
    *       loLista.mAddColuna('Usuarios', '', 'Codigo')
    *       loLista.mAddColuna('NComps',   '', 'Nome')
    *       loLista.Show()
    *   EndIf
    *
    * PADRAO A (consulta no CHAMADOR + FormBuscaAuxiliar SEM parametros +
    * DefinirCursor/Mostrar), nunca o PADRAO B (CREATEOBJECT com os 9
    * argumentos): o Padrao B monta um "SELECT * FROM <tabela>" proprio, e o
    * universo desta busca nao eh "SigCdUsu inteira" - eh SigCdUsu honrando
    * [Not cAtivos = 'N'], que eh exatamente o SELECT que
    * SigSnSenBO.Buscar() monta, com os aliases Cods/Descs. No Padrao B o
    * filtro de ativos se perderia e a lista ofereceria usuario inativo.
    *
    * Buscar(prefixo) filtra por LIKE '<prefixo>%' em codigo OU nome. Universo
    * vazio COM prefixo nao eh erro: recarrega a lista COMPLETA, para o usuario
    * poder escolher em vez de ficar sem nada (regra #50). Lista completa
    * tambem vazia devolve .F. sem abrir picker VAZIO (regra #36), e quem
    * chamou decide.
    *
    * As legendas das colunas sao as do legado ("Codigo" e "Nome").
    * DefinirCursor cria as duas colunas usando o NOME do campo como titulo
    * (sairiam "Cods"/"Descs"), por isso os titulos sao reescritos em seguida
    * em this_aColunas[n, 3].
    *
    * O valor eh gravado no campo SOMENTE quando houve selecao, e o codigo
    * digitado NUNCA eh apagado quando nao houve (regras #37 e #50).
    *
    * Release() ao final, depois de ler o resultado: FormBuscaAuxiliar fecha
    * com Hide() justamente para o chamador poder ler as properties.
    *
    * PUBLIC: eh o funil do lookup, chamado pelo LostFocus, pelo F4 e pelo
    * DblClick.
    * Ret: .T. quando o usuario escolheu um registro na lista
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaUsuario()
        LOCAL loc_oBO, loc_oBusca, loc_cPrefixo, loc_lSelecionou

        loc_lSelecionou = .F.
        loc_oBO         = THIS.this_oBusinessObject

        IF VARTYPE(loc_oBO) != "O" OR !PEMSTATUS(THIS, "txt_4c_Usuario", 5)
            RETURN .F.
        ENDIF

        *-- Mesmo ponto de leitura dos funis de validacao: o prefixo eh o que
        *-- esta no campo ("This.Value" que o legado passa ao fwBuscaExt).
        THIS.FormParaBO()
        loc_cPrefixo = THIS.this_cUsuarioDigitado

        IF !loc_oBO.Buscar(loc_cPrefixo)
            MsgErro(IIF(EMPTY(ALLTRIM(NVL(loc_oBO.this_cMensagemErro, ""))), ;
                "Favor Reinicializar o Processo!!!", ALLTRIM(loc_oBO.this_cMensagemErro)), ;
                "Falha na Conex" + CHR(227) + "o (SigSnSen - Sele" + CHR(231) + CHR(227) + "o)")
            RETURN .F.
        ENDIF

        *-- Nada com o prefixo digitado: cai para a lista completa em vez de
        *-- deixar o usuario sem opcao (regra #50)
        IF !EMPTY(loc_cPrefixo)
            IF !USED("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
                loc_oBO.Buscar("")
            ENDIF
        ENDIF

        *-- Nem com a lista completa ha registro: nao abre picker vazio
        IF !USED("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
            RETURN .F.
        ENDIF

        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")

        IF VARTYPE(loc_oBusca) = "O"
            loc_oBusca.DefinirCursor("cursor_4c_Dados", "Cods", "Descs", ;
                "Sele" + CHR(231) + CHR(227) + "o")
            loc_oBusca.this_aColunas[1, 3] = "C" + CHR(243) + "digo"
            loc_oBusca.this_aColunas[2, 3] = "Nome"

            IF loc_oBusca.Mostrar()
                *-- Legado: This.Value = crListaRemota.Usuarios. A escrita eh
                *-- DIRETA no campo (e no estagio de leitura), nao por
                *-- BOParaForm: neste ponto o BO ainda nao resolveu o codigo
                *-- escolhido - quem valida eh o chamador deste funil, na linha
                *-- seguinte ao retorno.
                THIS.txt_4c_Usuario.Value  = loc_oBusca.cCodigoSelecionado
                THIS.this_cUsuarioDigitado = UPPER(ALLTRIM(NVL(loc_oBusca.cCodigoSelecionado, "")))
                THIS.txt_4c_Usuario.Refresh()
                loc_lSelecionou = .T.
            ENDIF

            loc_oBusca.Release()
        ENDIF

        RETURN loc_lSelecionou
    ENDPROC

    *--------------------------------------------------------------------------
    * SenhaLostFocus - Equivalente ao Valid do campo senha legado, que eh o
    * fluxo de ACAO desta tela: eh aqui que o acesso eh concedido ou recusado.
    *
    * WRAPPER FINO, so para a guarda de reentrancia, pelo mesmo desenho do
    * UsuarioLostFocus: o corpo tem RETURN antecipado (BO ausente, campo
    * usuario em branco) e, com set/clear no proprio corpo, qualquer um desses
    * RETURN deixaria a flag LIGADA para sempre - e dai a senha nunca mais
    * seria conferida e o portao ficaria impossivel de passar (regra #47).
    *
    * A reentrancia eh real: o corpo exibe "Deseja Digitar Novamente?", que eh
    * MODAL, tira o foco do campo senha e faz o proprio LostFocus disparar de
    * novo - sem a guarda a mesma senha seria conferida em cascata e o usuario
    * levaria o dialogo repetido (regra #37).
    *
    * PUBLIC: BINDEVENT so funciona com metodo PUBLIC (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE SenhaLostFocus()
        IF THIS.this_lEmValidacaoSenha OR THIS.this_lDialogoEncerrado
            RETURN
        ENDIF

        THIS.this_lEmValidacaoSenha = .T.
        THIS.SenhaLostFocusExec()
        THIS.this_lEmValidacaoSenha = .F.

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * SenhaLostFocusExec - Corpo do Valid do campo senha legado:
    *
    *   lcCli = Padr(ThisForm.getUsuario.Value, 10)
    *   Select Senhas From SigCdUsu Where Usuarios = '<lcCli>'   (Tipo USUARIO)
    *   Select Senhas From SigCdCli Where IClis    = '<lcCli>'   (default)
    *   If (SqlExecute(lcQuery,'LocalCli') < 1)
    *       MessageBox('Favor Reinicializar o Processo!!!', 16,
    *                  'Falha na Conexao (SigSnSen - LocalCli)')
    *       Return 0
    *   Go Top In LocalCli
    *   lcSen = fCriptografar(LocalCli.Senhas)
    *   If (Alltrim(This.Value) = Alltrim(lcSen))
    *       ThisForm.AcessoOk = .t. / ThisForm.Release()
    *   Else
    *       ThisForm.AcessoOk = .f.
    *       If Not Empty(This.Value)
    *           If (ThisForm.Tentativas > 3)
    *               MessageBox('A Senha Digitada Nao e Valida!!!', 64,
    *                          'Senha Conflitante')
    *               ThisForm.Release()
    *           EndIf
    *           If (Messagebox('Deseja Digitar Novamente?', 4+256,
    *                          'Senha Conflitante') = 7)
    *               ThisForm.Release()
    *           Else
    *               ThisForm.Tentativas = ThisForm.Tentativas + 1
    *
    * O SELECT eh refeito a CADA passada, como no legado - por isso
    * CarregarPorCodigo eh chamado aqui em vez de confiar na senha que o BO
    * eventualmente tenha em memoria.
    *
    * FALHA DE CONSULTA x REGISTRO INEXISTENTE: a porta
    * "SqlExecute(...) < 1 -> Favor Reinicializar" do legado eh so falha de
    * CONSULTA. Registro inexistente NAO eh falha: no legado o cursor volta
    * vazio, LocalCli.Senhas eh string vazia e o fluxo segue para a
    * comparacao, que nao casa e cai no "Deseja Digitar Novamente?".
    * Os dois casos sao separados pela PRESENCA do cursor que o SQLEXEC do BO
    * cria: consulta que falhou nao deixa cursor algum, consulta que rodou e
    * nao achou deixa o cursor VAZIO. O alias eh fechado ANTES da chamada para
    * que a presenca depois seja sinal confiavel, e nao sobra de uma passada
    * anterior (so USE IN, sem TABLEREVERT - cursor de SQLEXEC nasce com
    * Buffering = 1 e TABLEREVERT ali dispara erro 1586, regra #52).
    *
    * DOIS desvios deliberados:
    *
    * (1) O legado nao interrompe depois do "Tentativas > 3": ele exibe
    *     "A Senha Digitada Nao e Valida!!!", chama Release (que em VFP apenas
    *     MARCA o form para liberacao e nao para a execucao) e CAI no
    *     "Deseja Digitar Novamente?" logo abaixo - um segundo dialogo que nao
    *     muda desfecho algum, porque a tela fecha de qualquer modo. Aqui o
    *     ramo de tentativas estouradas exibe a mensagem e encerra, sem o
    *     dialogo extra. O desfecho eh identico ao do legado; o que se descarta
    *     eh ruido inalcancavel (mesma familia do fall-through de IF que o
    *     projeto ja catalogou como defeito).
    *
    * (2) ThisForm.Release vira FecharDialogo(), que publica a resposta e
    *     esconde a janela em vez de destrui-la - o chamador precisa ler
    *     .Usuario/.Acesso DEPOIS do Show().
    *
    * O "Return 0" da falha de consulta, que no Valid legado mantinha o foco no
    * campo, aqui apenas aborta a conferencia e deixa o dialogo aberto:
    * LostFocus nao tem como recusar a saida do campo.
    *
    * Senha em branco nao faz nada - nem mensagem, nem fechamento - como no
    * legado ("If Not Empty(This.Value)").
    *
    * Sem RETURN dentro do TRY (regra #1): os caminhos internos usam
    * loc_lProsseguir. Os RETURN dos guards estao ANTES do TRY.
    *
    * PUBLIC: chamado pelo wrapper e pelos testes do harness.
    *--------------------------------------------------------------------------
    PROCEDURE SenhaLostFocusExec()
        LOCAL loc_oBO, loc_cSenha, loc_cUsuario, loc_lProsseguir, loc_lCarregou, loc_oErro

        loc_oBO = THIS.this_oBusinessObject

        IF VARTYPE(loc_oBO) != "O" OR !PEMSTATUS(THIS, "txt_4c_Senha", 5)
            RETURN
        ENDIF

        *-- Mesmo ponto de leitura dos outros funis. No legado as duas leituras
        *-- estao aqui dentro: "lcCli = Padr(ThisForm.getUsuario.Value, 10)" e
        *-- "Alltrim(This.Value)" para a senha.
        THIS.FormParaBO()

        *-- When legado: "Return Not Empty(ThisForm.getUsuario.Value)" - sem
        *-- usuario o campo senha nem eh alcancavel, logo nao ha o que conferir.
        loc_cUsuario = THIS.this_cUsuarioDigitado

        IF EMPTY(loc_cUsuario)
            RETURN
        ENDIF

        loc_cSenha      = THIS.this_cSenhaDigitada
        loc_lProsseguir = .T.

        TRY
            *-- Legado: o Select Senhas roda a CADA Valid
            IF USED("cursor_4c_SenUsu")
                USE IN cursor_4c_SenUsu
            ENDIF

            loc_lCarregou = loc_oBO.CarregarPorCodigo(loc_cUsuario)

            IF !loc_lCarregou AND !USED("cursor_4c_SenUsu")
                *-- Legado: SqlExecute(...) < 1 -> MessageBox + Return 0
                MsgErro(IIF(EMPTY(ALLTRIM(NVL(loc_oBO.this_cMensagemErro, ""))), ;
                    "Favor Reinicializar o Processo!!!", ALLTRIM(loc_oBO.this_cMensagemErro)), ;
                    "Falha na Conex" + CHR(227) + "o (SigSnSen - LocalCli)")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                IF loc_oBO.ValidarSenha(loc_cSenha)
                    *-- Legado: ThisForm.AcessoOk = .t. / ThisForm.Release()
                    THIS.FecharDialogo()
                ELSE
                    *-- Legado: ThisForm.AcessoOk = .f.
                    THIS.this_lAcessoOk = .F.

                    *-- Legado: If Not Empty(This.Value)
                    IF !EMPTY(loc_cSenha)
                        IF loc_oBO.ExcedeuTentativas()
                            *-- Legado: Tentativas > 3 -> mensagem + Release
                            MsgAviso("A Senha Digitada N" + CHR(227) + "o " + CHR(233) + ;
                                " V" + CHR(225) + "lida!!!", "Senha Conflitante")
                            THIS.FecharDialogo()
                        ELSE
                            IF MsgConfirma("Deseja Digitar Novamente?", "Senha Conflitante")
                                *-- Legado: Else -> Tentativas = Tentativas + 1
                                loc_oBO.RegistrarTentativaInvalida()
                            ELSE
                                *-- Legado: resposta 7 (Nao) -> Release
                                THIS.FecharDialogo()
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro ao conferir a senha")
        ENDTRY

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * MontarRetorno - Publica no form o resultado que o Unload legado devolvia
    * ao chamador:
    *
    *     loObj.Acesso  = ThisForm.AcessoOk
    *     loObj.Usuario = ThisForm.Usuario
    *
    * A decisao mora no BO; estas duas properties sao o espelho que o chamador
    * le depois do Show().
    *
    * Eh o subconjunto de BOParaForm que NAO toca os controles - e por isso o
    * que FecharDialogo chama: nos dois ramos de recusa o legado manda APAGAR
    * os campos (LimparCampos ja rodou) e reescreve-los aqui desfaria a
    * limpeza. BOParaForm, por sua vez, chama este metodo, para nao haver duas
    * copias da mesma transferencia.
    *
    * PUBLIC: usado por FecharDialogo, por BOParaForm e pelos testes do
    * harness.
    *--------------------------------------------------------------------------
    PROCEDURE MontarRetorno()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_lAcessoOk = THIS.this_oBusinessObject.this_lAcessoOk
            THIS.this_cUsuario  = ALLTRIM(THIS.this_oBusinessObject.this_cUsuario)
        ENDIF

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterRetorno - Unload do legado, que devolvia um objeto generico com as
    * propriedades Usuario e Acesso:
    *
    *     loObj = CreateObject('Relation')
    *     loObj.AddProperty('Usuario') / loObj.AddProperty('Acesso')
    *     loObj.Acesso = ThisForm.AcessoOk / loObj.Usuario = ThisForm.Usuario
    *     Return loObj
    *
    * Em VFP9 nao ha como um form devolver valor pelo Unload para quem chamou
    * Show() de uma instancia criada com CREATEOBJECT, por isso o portador eh
    * obtido por chamada explicita depois do Show(). O objeto vem do BO
    * (SigSnSenBO.ObterResultado), que monta o mesmo par com Empty +
    * ADDPROPERTY() - Relation eh usada no legado apenas como objeto generico
    * que aceita AddProperty.
    *
    * Uso pelo chamador:
    *     loForm = CREATEOBJECT("FormSigSnSen", "", "SIGXXX", "ALTERAR", "USUARIO")
    *     loForm.Show()
    *     loRes = loForm.ObterRetorno()
    *     IF loRes.Acesso ... loRes.Usuario ...
    *
    * PUBLIC: eh a interface do dialogo com quem o abriu.
    * Ret: objeto com .Usuario e .Acesso
    *--------------------------------------------------------------------------
    PROCEDURE ObterRetorno()
        LOCAL loc_oResultado

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            RETURN THIS.this_oBusinessObject.ObterResultado()
        ENDIF

        *-- BO indisponivel (tela aberta sob gb_4c_ValidandoUI, por exemplo):
        *-- devolve o mesmo contrato a partir do espelho do form, para o
        *-- chamador nunca receber .NULL. onde espera um objeto.
        loc_oResultado = CREATEOBJECT("Empty")
        ADDPROPERTY(loc_oResultado, "Usuario", ALLTRIM(THIS.this_cUsuario))
        ADDPROPERTY(loc_oResultado, "Acesso", THIS.this_lAcessoOk)

        RETURN loc_oResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * FecharDialogo - Equivalente ao ThisForm.Release do legado.
    *
    * Hide() e NAO Release(): o chamador le .Usuario/.Acesso (ou
    * ObterRetorno()) DEPOIS do Show(), e Release destruiria a instancia antes
    * disso - Show() de form modal devolve o controle ao chamador tanto no Hide
    * quanto no Release.
    *
    * this_lDialogoEncerrado eh marcado ANTES do Hide: esconder a janela faz o
    * campo com foco disparar LostFocus, e nem o lookup nem a conferencia podem
    * rodar depois de a resposta ter sido publicada.
    *
    * Idempotente: so o PRIMEIRO desfecho vale. Os tres caminhos de saida
    * (Valid do usuario sem acesso ao programa, Valid da senha e QueryUnload)
    * passam por aqui, e sem o guard um WM_CLOSE que chegasse depois de uma
    * senha correta reabriria o form de destino uma segunda vez.
    *
    * PUBLIC: chamado pelos dois fluxos de validacao, pelo QueryUnload e pelos
    * testes do harness.
    *--------------------------------------------------------------------------
    PROCEDURE FecharDialogo()
        IF THIS.this_lDialogoEncerrado
            RETURN
        ENDIF

        *-- A marca vem ANTES de tudo: Hide faz o campo com foco perder o foco,
        *-- e nem o lookup nem a conferencia podem rodar depois de a resposta
        *-- ter sido publicada.
        THIS.this_lDialogoEncerrado = .T.

        THIS.MontarRetorno()

        THIS.Hide()

        *-- Equivalente a destruicao dos controles que o Release legado fazia:
        *-- a janela aqui so eh escondida, e os dois TextBox continuam vivos em
        *-- memoria. Depois do Hide nao ha controle com foco, logo desabilitar
        *-- nao desloca foco nem dispara LostFocus.
        THIS.HabilitarCampos(.F.)

        *-- Resto do Release legado: encaminhar para o form pedido pelo
        *-- chamador quando o acesso foi concedido.
        THIS.AbrirFormChamado()

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * QueryUnload - Segunda metade obrigatoria do padrao "dialogo que fecha com
    * Hide()".
    *
    * Sem este par, o caminho de WM_CLOSE (Alt+F4 e qualquer fechamento pelo
    * sistema) DESTROI a instancia, e o chamador - que le .Usuario/.Acesso (ou
    * ObterRetorno()) depois do Show() e so entao faz Release() - estoura
    * "<var> is not an object" na linha seguinte ao Show, dentro do form que
    * abriu este dialogo. Sintoma longe da causa, apontando para o inocente.
    *
    * O legado se protege por outro meio: Closable = .F. (transcrita na classe)
    * tambem barra o Alt+F4. O par eh mantido de todo modo porque eh UMA linha
    * de defesa a mais sobre o mesmo contrato, eh o que
    * classes\formbuscaauxiliar.prg ja faz, e porque Closable eh propriedade
    * que alguem pode vir a mexer.
    *
    * NODEFAULT nao tranca o objeto: Form.Release() NAO levanta QueryUnload -
    * vai direto ao Destroy. Quem destroi continua sendo quem criou.
    *
    * Vai ao MESMO funil dos outros desfechos (FecharDialogo), e nao a um Hide
    * solto: fechar pela janela tem de publicar a resposta - sem acesso
    * concedido, que eh o estado corrente - como qualquer outra saida.
    *
    * PUBLIC: eh evento de form (FormBase tambem o declara PUBLIC).
    *--------------------------------------------------------------------------
    PROCEDURE QueryUnload()
        THIS.FecharDialogo()

        NODEFAULT
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirFormChamado - Segunda metade do Release legado:
    *
    *     If Not Empty(ThisForm.ChamarForm) And ThisForm.AcessoOk
    *         lcFrm = Alltrim(ThisForm.ChamarForm)
    *         Do Form &lcFrm. With ThisForm.getUsuario.Value
    *     EndIf
    *
    * "DO FORM" nao abre nada no sistema novo: os forms sao classes em .prg
    * (DEFINE CLASS ... AS FormBase), nao .SCX, e DO FORM procuraria um .scx
    * que nao existe. O equivalente eh CREATEOBJECT com o mesmo parametro que o
    * legado passava (o codigo do usuario conferido).
    *
    * GarantirClasse() antes do CREATEOBJECT eh obrigatorio porque a classe vem
    * em VARIAVEL: o indice de dependencias so enxerga CREATEOBJECT com nome
    * LITERAL, e sem a carga sob demanda a classe nao esta no SET PROCEDURE.
    *
    * Sem guarda nenhuma a tela ficaria presa a um nome de classe inexistente
    * dado pelo chamador, por isso o CATCH reporta em vez de deixar o erro
    * estourar cru depois de o dialogo ja ter sido escondido.
    *
    * PUBLIC: chamado por FecharDialogo e pelos testes do harness.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirFormChamado()
        LOCAL loc_cClasse, loc_oForm, loc_oErro

        loc_cClasse = ALLTRIM(NVL(THIS.this_cFormChamar, ""))

        IF EMPTY(loc_cClasse) OR !THIS.this_lAcessoOk
            RETURN
        ENDIF

        TRY
            GarantirClasse(loc_cClasse)

            loc_oForm = CREATEOBJECT(loc_cClasse, ALLTRIM(THIS.this_cUsuario))

            IF VARTYPE(loc_oForm) = "O"
                loc_oForm.Show()
            ELSE
                MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel criar o formul" + ;
                    CHR(225) + "rio " + loc_cClasse + "." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(loc_oForm), ;
                    "Confirma" + CHR(231) + CHR(227) + "o de Senha")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao abrir o formul" + CHR(225) + "rio " + loc_cClasse + ":" + ;
                CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Confirma" + CHR(231) + CHR(227) + "o de Senha")
        ENDTRY

        RETURN
    ENDPROC

    *--------------------------------------------------------------------------
    * TornarControlesVisiveis - AddObject cria todo controle com Visible = .F.
    *
    * Nao ha lista de excecao por nome: o dump nao declara Visible = .F. em
    * objeto nenhum deste form, logo nenhum container aqui nasce oculto para
    * ser alternado por botao. A recursao testa PEMSTATUS antes de tocar
    * Visible e ControlCount porque nem toda classe base tem as duas
    * (regra #33).
    * Par: par_oContainer - container a varrer (default: o proprio form)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oControle, loc_oAlvo

        loc_oAlvo = IIF(VARTYPE(par_oContainer) = "O", par_oContainer, THIS)

        FOR loc_nI = 1 TO loc_oAlvo.ControlCount
            loc_oControle = loc_oAlvo.Controls(loc_nI)

            IF VARTYPE(loc_oControle) != "O"
                LOOP
            ENDIF

            IF PEMSTATUS(loc_oControle, "Visible", 5)
                loc_oControle.Visible = .T.
            ENDIF

            IF PEMSTATUS(loc_oControle, "ControlCount", 5) AND loc_oControle.ControlCount > 0
                THIS.TornarControlesVisiveis(loc_oControle)
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * DESTROY - Release legado:
    *     If (Type("This.poDataMgr")=="O") This.poDataMgr.Release EndIf
    *
    * A conexao do sistema novo eh a global gnConnHandle, compartilhada por
    * toda a aplicacao, e NAO se fecha aqui. O que este form possui eh o BO,
    * que fecha os proprios cursores no Destroy dele.
    * DODEFAULT() eh a ULTIMA linha: eh o FormBase.Destroy que reconstroi os
    * popups do menu principal depois que um form modal fecha.
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
