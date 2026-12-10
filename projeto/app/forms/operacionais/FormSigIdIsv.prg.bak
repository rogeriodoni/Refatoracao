*==============================================================================
* FormSigIdIsv.prg - Gerar Industrializacao de Servico
* Tipo: OPERACIONAL (layout flat, sem PageFrame de conteudo - tela de parametros)
* Herda de: FormBase
* Legado: SIGIDISV.SCX
*
* Tela de parametros que dispara a geracao em lote de Ordens de Servico de
* Industrializacao a partir das movimentacoes em aberto (SigMvCab/SigMvItn),
* filtradas por periodo de emissao/entrega, operacao, conta (compradora) e
* conta responsavel (vendedor). Reusada pelo legado em dois modos, ambos
* controlados pelas flags abaixo (espelhadas em SigIdIsvBO):
*   - Geracao normal (this_lGerarPorTipo = .F.)
*   - Geracao por Tipo de O.S. (this_lGerarPorTipo = .T., habilita cnt_4c_Container1)
* this_lEncomenda distingue Encomenda / Pronta Entrega (filtro de Pesos).
*
* CHAMADA:
*   CREATEOBJECT("FormSigIdIsv", par_lEncomenda, par_lGerarPorTipo)
*
* FASE 3/8 - Estrutura Base: DEFINE CLASS, Init/Destroy/InicializarForm,
* cabecalho e containers de agrupamento de campos VAZIOS.
* FASE 4/8 - Barra de acao: cmd_4c_Processar e cmd_4c_Encerrar (os dois
* unicos botoes do SCX), mais BtnEncerrarClick (Cancelar.Click do legado).
* FASE 5/8 - Campos Principais (Parte 1/2): periodo de emissao (GetDataei/
* GetDataef), prazo de entrega (GetDatapi/GetDatapf), Movimentacao
* (cnt_4c_Operacao: Get_Operacao/Get_Operacaoi/Get_Operacaof) e Tipo de O.S.
* (cnt_4c_Container1: Get_TpGOp), mais GetPrevisao (previsao de entrega
* das OS geradas) e o Label8 dele - 9 dos 17 campos do legado.
* FASE 6/8 - Campos Restantes e Lookups (Parte 2/2): cnt_4c_Conta/
* cnt_4c_Responsavel (Grupo/Conta/Descricao), cnt_4c_Usuario (SigCdUsu) e
* cnt_4c_Op (numero manual da OS + checagem de duplicidade em SigOpPic).
* FASE 7/8 - Eventos Principais: este form OPERACIONAL nao tem verbos CRUD -
* o "evento principal" que resta do legado e o BtnProcessarClick (guards) +
* ExecutarProcessamento (o Click de 312 linhas do botao Processar, que
* filtra SigMvCab/SigMvItn/SigMvPec e monta TmpCabec/TmpItens); o
* BtnEncerrarClick veio junto com a barra na Fase 4. CarregarDadosIniciais
* replica o restante do Init legado (TmpOper/CrTmpTpGop/SigCdPam/SigCdPac),
* chamado uma vez em InicializarForm.
* FASE 8/8 - Consolidacao Final: FormParaBO()/BOParaForm() cobrindo os 17
* campos de filtro da tela contra as properties this_* de SigIdIsvBO, mais
* LimparCampos (estado inicial dos filtros, = defaults do Init legado),
* AplicarRegrasDependencia (os 4 PROCEDURE When do SCX), HabilitarCampos
* (trava/destrava a tela durante a geracao em lote) e AjustarBotoesPorModo.
* Com isso ExecutarProcessamento passou a ler o criterio do BO em vez de
* reler os controles (fonte unica) e BtnProcessarClick virou o funil que
* preenche o BO, trava a tela, processa e destrava.
*
* NAO ENTRAM (ausencias deliberadas, nao omissoes): os handlers de Salvar,
* de Cancelar e de Buscar, e o metodo de carga da grade de Lista. O SCX
* legado tem exatamente DOIS CommandButton - "\<Processar" e "Encerrar"
* (cujo Click e' "ThisForm.Release", ja em BtnEncerrarClick) - e nenhuma
* grade: cria-los seria INVENTAR botao/lista que o legado nao tem (viola o
* PILAR 1) ou entregar metodo vazio (proibido pela regra de completude).
*
* SUPERFICIE QUE ESTE LEGADO NAO TEM (ausencias deliberadas, nao omissoes):
*   - carga de grade de LISTA: o SCX nao tem Grid, PageFrame nem ListBox - as
*     7 chamadas .AddCursor do Init legado registram cursor para o
*     processamento em lote, nao ligacao de grade;
*   - verbos CRUD (Incluir/Alterar/Visualizar/Excluir) e botao de GRAVAR: a
*     tela filtra, monta TmpCabec/TmpItens em cursor LOCAL e entrega o
*     resultado ao form filho "SigIdIse" ("Do Form SigIdIse With ThisForm, ..."
*     do legado) - fora do escopo desta task (ver comentario no fim de
*     SigIdIsvBO.prg).
*==============================================================================

DEFINE CLASS FormSigIdIsv AS FormBase

    Top          = 0
    Left         = 0
    Width        = 708
    Height       = 287
    AutoCenter   = .T.
    TitleBar     = 0
    ShowWindow   = 1
    WindowType   = 1
    ControlBox   = .F.
    Closable     = .F.
    MaxButton    = .F.
    MinButton    = .F.
    BorderStyle  = 2
    DataSession  = 2
    ClipControls = .F.
    Caption      = "Gerar Industrializa" + CHR(231) + CHR(227) + "o de Servi" + CHR(231) + "o"
    FontName     = "Tahoma"
    FontSize     = 8

    *-- Flags de modo de operacao (recebidas via Init, repassadas ao BO em
    *-- InicializarForm - equivalem a ThisForm.Encomenda/GerPorTp do legado)
    this_lEncomenda    = .F.   && .T. = Encomenda, .F. = Pronta Entrega
    this_lGerarPorTipo = .F.   && .T. = "Gerar Industrializacao de Servico por Tipo" (habilita cnt_4c_Container1)

    *--------------------------------------------------------------------------
    * Init - recebe as flags de modo (equivalente a LParameters _PedEnCom,
    * lcNomeFrm1, pGerTipo do legado - lcNomeFrm1 nao e usado no migrado, o
    * Caption e resolvido por modo em InicializarForm)
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_lEncomenda, par_lGerarPorTipo)
        THIS.this_lEncomenda    = IIF(VARTYPE(par_lEncomenda)    = "L", par_lEncomenda,    .F.)
        THIS.this_lGerarPorTipo = IIF(VARTYPE(par_lGerarPorTipo) = "L", par_lGerarPorTipo, .F.)
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - sem cursores proprios para fechar nesta fase; delega ao
    * FormBase (libera this_oBusinessObject e restaura o menu principal).
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarParametros - guarda de conexao (equivalente ao antigo
    *   If Type("gnConnHandle")!="N" Or gnConnHandle<=0 ... MsgErro(...)
    * que ficava no topo de CarregarDadosIniciais), extraida para um metodo
    * PUBLIC chamado ANTES do TRY em InicializarForm - RETURN fica FORA do
    * TRY/CATCH (CLAUDE.md regra #1).
    *
    * PUBLIC de proposito: o harness TesteAutomatico.prg alcanca metodos do
    * form de FORA da classe, e PROTECTED falharia em runtime (regra #3).
    *
    * O bypass de teste/validacao vem ANTES da checagem: TesteAutomatico.prg
    * define gnConnHandle = 0 como SENTINELA (nao tenta conexao real, para nao
    * pagar o timeout TCP), e ValidarUIFidelity.prg define gnConnHandle = -1.
    * Sem o bypass, a guarda devolveria .F. SEMPRE nessas etapas, o
    * InicializarForm devolveria .F. e CREATEOBJECT("FormSigIdIsv") devolveria
    * .F. em vez de objeto - reprovando a instanciacao por um erro que nao
    * existe.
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
                        "o com Servidor de Banco de Dados...", "CreateObject")
                loc_lValido = .F.

            CASE gnConnHandle <= 0
                MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                        "o com Servidor de Banco de Dados...", "CreateObject")
                loc_lValido = .F.
        ENDCASE

        RETURN loc_lValido
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - cria o Business Object, repassa as flags de modo e
    * monta a estrutura visual (cabecalho + containers de agrupamento vazios +
    * barra de acao). Os campos internos dos containers e os BINDEVENT deles
    * sao adicionados nas proximas fases.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro, loc_cCaption
        loc_lSucesso = .F.

        IF !THIS.ValidarParametros()
            RETURN .F.
        ENDIF

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigIdIsvBO")
            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Falha ao criar SigIdIsvBO.", "Erro")
            ELSE
                WITH THIS.this_oBusinessObject
                    .this_lEncomenda    = THIS.this_lEncomenda
                    .this_lGerarPorTipo = THIS.this_lGerarPorTipo
                ENDWITH

                *-- Caption dinamico conforme modo de operacao (equivalente ao
                *-- If pGerTipo ... EndIf do Init legado)
                loc_cCaption = "Gerar Industrializa" + CHR(231) + CHR(227) + "o de Servi" + CHR(231) + "o"
                IF THIS.this_lGerarPorTipo
                    loc_cCaption = loc_cCaption + " por Tipo"
                ENDIF
                THIS.Caption = loc_cCaption

                THIS.ConfigurarPageFrame()

                THIS.ConfigurarCabecalho()
                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.ConfigurarShapes()
                THIS.ConfigurarPaginaLista()
                THIS.ConfigurarBotoes()

                *-- Replica o restante do Init legado (apos o .AddCursor e as
                *-- duas consultas TmpOper2/TmpTpGop): parametros do sistema
                *-- (SigCdPam/SigCdPac), universo de operacoes de Servicos
                *-- (TmpOper) e universo de Tipos de Geracao de OS (CrTmpTpGop).
                IF !THIS.CarregarDadosIniciais()
                    loc_lSucesso = .F.
                ELSE
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inicializar formul" + CHR(225) + "rio: " + ;
                    loc_oErro.Message + " [Ln:" + TRANSFORM(loc_oErro.LineNo) + "]", "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - imagem de fundo do form (OPERACIONAL flat, sem
    * PageFrame de conteudo). Nome mantido por convencao do FormBase.
    * Legado: Picture = ..\framework\imagens\new_background.jpg
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        LOCAL loc_cImg
        loc_cImg = gc_4c_CaminhoIcones + "new_background.jpg"
        IF FILE(loc_cImg)
            THIS.Picture = loc_cImg
        ENDIF
        THIS.ScrollBars = 0
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCabecalho - faixa cinza escuro com titulo (cntSombra legado)
    * Top=0, Left=0, Width=THIS.Width, Height=80 - BackColor=RGB(100,100,100)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCabecalho()
        THIS.AddObject("cnt_4c_Cabecalho", "Container")
        WITH THIS.cnt_4c_Cabecalho
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackStyle   = 1
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.

            .AddObject("lbl_4c_Sombra", "Label")
            WITH .lbl_4c_Sombra
                .AutoSize      = .F.
                .FontBold      = .T.
                .FontName      = "Tahoma"
                .FontSize      = 18
                .FontUnderline = .F.
                .WordWrap      = .T.
                .Alignment     = 0
                .BackStyle     = 0
                .Height        = 40
                .Left          = 10
                .Top           = 18
                .Width         = THIS.Width
                .ForeColor     = RGB(0, 0, 0)
                .Caption       = THIS.Caption
                .Visible       = .T.
            ENDWITH

            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .AutoSize      = .F.
                .FontBold      = .T.
                .FontName      = "Tahoma"
                .FontSize      = 18
                .FontUnderline = .F.
                .WordWrap      = .T.
                .Alignment     = 0
                .BackStyle     = 0
                .Height        = 46
                .Left          = 10
                .Top           = 17
                .Width         = THIS.Width
                .ForeColor     = RGB(255, 255, 255)
                .Caption       = THIS.Caption
                .Visible       = .T.
            ENDWITH
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarShapes - elementos decorativos do SCX legado:
    *   Shape5: Top=11, Left=494, Width=22, Height=25 (dentro da faixa do
    *           cabecalho; BackStyle=0 + BorderStyle=0 = sem efeito visual
    *           no legado, mantido fiel ao dump)
    *   Shape3: Top=250, Left=6, Width=660, Height=33 (moldura 3D em volta da
    *           linha Previsao de Entrega/Usuario/No. da OS)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarShapes()
        THIS.AddObject("shp_4c_Shape5", "Shape")
        WITH THIS.shp_4c_Shape5
            .Top         = 11
            .Left        = 494
            .Width       = 22
            .Height      = 25
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(136, 189, 188)
            .Visible     = .T.
        ENDWITH

        THIS.AddObject("shp_4c_Shape3", "Shape")
        WITH THIS.shp_4c_Shape3
            .Top         = 250
            .Left        = 6
            .Width       = 660
            .Height      = 33
            .BackStyle   = 0
            .SpecialEffect = 1
            .BackColor   = RGB(255, 255, 255)
            .BorderColor = RGB(90, 90, 90)
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - monta os containers de agrupamento de campos
    * (ainda VAZIOS - os campos internos e os eventos sao adicionados nas
    * proximas fases). Nome mantido por convencao do FormBase; este form
    * OPERACIONAL nao tem Page1=Lista/Page2=Dados.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        THIS.ConfigurarContainers()
        THIS.ConfigurarCamposPrincipais()
        THIS.ConfigurarCamposContas()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarContainers - containers de agrupamento, posicoes EXATAS do
    * SIGIDISV.SCX (ainda sem os controles internos).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarContainers()
        *-- Container1: Tipo de O.S. (Get_TpGOp) - habilitado so quando
        *-- this_lGerarPorTipo (legado: Container1.Enabled = .F. por padrao,
        *-- .T. quando pGerTipo)
        THIS.AddObject("cnt_4c_Container1", "Container")
        WITH THIS.cnt_4c_Container1
            .Top         = 139
            .Left        = 139
            .Width       = 346
            .Height      = 25
            .BackStyle   = 0
            .BorderWidth = 0
            .Enabled     = THIS.this_lGerarPorTipo
            .Visible     = .T.
        ENDWITH

        *-- Operacao: codigo + faixa de/ate (Get_Operacao/Get_Operacaoi/Get_Operacaof)
        THIS.AddObject("cnt_4c_Operacao", "Container")
        WITH THIS.cnt_4c_Operacao
            .Top         = 164
            .Left        = 139
            .Width       = 342
            .Height      = 30
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Conta: grupo/conta/descricao - filtro de movimentacao (compradora)
        THIS.AddObject("cnt_4c_Conta", "Container")
        WITH THIS.cnt_4c_Conta
            .Top         = 191
            .Left        = 138
            .Width       = 531
            .Height      = 30
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Responsavel: grupo/conta/descricao do vendedor
        THIS.AddObject("cnt_4c_Responsavel", "Container")
        WITH THIS.cnt_4c_Responsavel
            .Top         = 218
            .Left        = 138
            .Width       = 531
            .Height      = 29
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Usuario: usuario que gerou a OS original (Get_Usuario)
        THIS.AddObject("cnt_4c_Usuario", "Container")
        WITH THIS.cnt_4c_Usuario
            .Top         = 252
            .Left        = 550
            .Width       = 86
            .Height      = 29
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Op: numero manual da OS (GetNop) - visibilidade condicional
        *-- (GlobAutos = 2) sera ajustada numa fase posterior, quando os
        *-- parametros do sistema (SigCdPam) ja estiverem carregados.
        THIS.AddObject("cnt_4c_Op", "Container")
        WITH THIS.cnt_4c_Op
            .Top         = 250
            .Left        = 266
            .Width       = 156
            .Height      = 33
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPrincipais - FASE 5/8 (Parte 1/2): campos de filtro
    * transcritos do dump do SIGIDISV.SCX - periodo de emissao (GetDataei/
    * GetDataef), prazo de entrega (GetDatapi/GetDatapf), o label da
    * Movimentacao (TxtPedido) e os controles internos de cnt_4c_Operacao
    * (Get_Operacao/Get_Operacaoi/Get_Operacaof) e cnt_4c_Container1
    * (Get_TpGOp, Tipo de O.S.), mais GetPrevisao/Label8 (previsao de entrega
    * das OS geradas, no rodape). Sao 9 dos 17 campos do legado - a outra
    * metade (Conta/Responsavel/Usuario/No. da OS) vem na Fase 6.
    * Top/Left/Width/Height/Format/InputMask/MaxLength EXATOS do dump - sem
    * compensacao de PageFrame (este form OPERACIONAL e flat, nao tem Top=-29).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPrincipais()
        *-- Label1: "Periodo de Emissao :"
        THIS.AddObject("lbl_4c_PeriodoEmissao", "Label")
        WITH THIS.lbl_4c_PeriodoEmissao
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "Per" + CHR(237) + "odo de Emiss" + CHR(227) + "o :"
            .Height    = 15
            .Left      = 32
            .Top       = 90
            .Width     = 101
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Visible   = .T.
        ENDWITH

        *-- GetDataei
        THIS.AddObject("txt_4c_DataEmissaoIni", "TextBox")
        WITH THIS.txt_4c_DataEmissaoIni
            .Alignment     = 3
            .Value         = {}
            .Format        = "K"
            .Height        = 23
            .Left          = 142
            .SpecialEffect = 1
            .Top           = 86
            .Width         = 77
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .T.
        ENDWITH

        *-- GetDataef
        THIS.AddObject("txt_4c_DataEmissaoFim", "TextBox")
        WITH THIS.txt_4c_DataEmissaoFim
            .Alignment     = 3
            .Value         = {}
            .Format        = "K"
            .Height        = 23
            .Left          = 248
            .SpecialEffect = 1
            .Top           = 86
            .Width         = 77
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .T.
        ENDWITH

        *-- Label2: "ate" (entre GetDataei e GetDataef)
        THIS.AddObject("lbl_4c_PeriodoEmissaoAte", "Label")
        WITH THIS.lbl_4c_PeriodoEmissaoAte
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "at" + CHR(233)
            .Height    = 15
            .Left      = 224
            .Top       = 90
            .Width     = 18
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Visible   = .T.
        ENDWITH

        *-- Label3: "Previsao de Entrega :" (filtro de prazo de entrega)
        THIS.AddObject("lbl_4c_PrazoEntrega", "Label")
        WITH THIS.lbl_4c_PrazoEntrega
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "Previs" + CHR(227) + "o de Entrega :"
            .Height    = 15
            .Left      = 27
            .Top       = 117
            .Width     = 106
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Visible   = .T.
        ENDWITH

        *-- GetDatapi
        THIS.AddObject("txt_4c_PrazoEntregaIni", "TextBox")
        WITH THIS.txt_4c_PrazoEntregaIni
            .Alignment     = 3
            .Value         = {}
            .Format        = "K"
            .Height        = 23
            .Left          = 142
            .SpecialEffect = 1
            .Top           = 113
            .Width         = 77
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .T.
        ENDWITH

        *-- GetDatapf
        THIS.AddObject("txt_4c_PrazoEntregaFim", "TextBox")
        WITH THIS.txt_4c_PrazoEntregaFim
            .Alignment     = 3
            .Value         = {}
            .Format        = "K"
            .Height        = 23
            .Left          = 248
            .SpecialEffect = 1
            .Top           = 113
            .Width         = 77
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .T.
        ENDWITH

        *-- Label4: "ate" (entre GetDatapi e GetDatapf)
        THIS.AddObject("lbl_4c_PrazoEntregaAte", "Label")
        WITH THIS.lbl_4c_PrazoEntregaAte
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "at" + CHR(233)
            .Height    = 15
            .Left      = 224
            .Top       = 117
            .Width     = 18
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Visible   = .T.
        ENDWITH

        *-- TxtPedido: "Movimentacao :" (label do bloco cnt_4c_Operacao)
        THIS.AddObject("lbl_4c_Movimentacao", "Label")
        WITH THIS.lbl_4c_Movimentacao
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Movimenta" + CHR(231) + CHR(227) + "o :"
            .Height    = 15
            .Left      = 55
            .Top       = 172
            .Width     = 78
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Visible   = .T.
        ENDWITH

        *-- Label5: "Tipo de O.S.:" (label do bloco cnt_4c_Container1)
        THIS.AddObject("lbl_4c_TipoOS", "Label")
        WITH THIS.lbl_4c_TipoOS
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Tipo de O.S.:"
            .Height    = 15
            .Left      = 67
            .Top       = 144
            .Width     = 66
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- Controles internos de cnt_4c_Operacao (codigo + faixa de/ate):
        *-- Get_Operacao, Label1 interno ("de :"), Get_Operacaoi, Label9
        *-- interno ("ate"), Get_Operacaof. Coordenadas RELATIVAS ao
        *-- container (ja criado em ConfigurarContainers).
        *--
        *-- NUNCA aninhar WITH .filho dentro de WITH THIS.cnt_X: VFP9 ignora
        *-- em silencio Label.ForeColor/Caption e outras props do filho
        *-- (CLAUDE.md regra correlata - WITH aninhado apos AddObject). Por
        *-- isso o AddObject fica FORA de qualquer WITH e cada filho recebe
        *-- um WITH direto pelo caminho completo.
        THIS.cnt_4c_Operacao.AddObject("txt_4c_Operacao", "TextBox")
        WITH THIS.cnt_4c_Operacao.txt_4c_Operacao
            .FontName      = "Courier New"
            .Value         = ""
            .Height        = 23
            .Left          = 3
            .Margin        = 2
            .MaxLength     = 20
            .SpecialEffect = 1
            .Top           = 3
            .Width         = 151
            .Visible       = .T.
        ENDWITH

        THIS.cnt_4c_Operacao.AddObject("lbl_4c_OperacaoDe", "Label")
        WITH THIS.cnt_4c_Operacao.lbl_4c_OperacaoDe
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "de :"
            .Height    = 15
            .Left      = 174
            .Top       = 8
            .Width     = 21
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        THIS.cnt_4c_Operacao.AddObject("txt_4c_OperacaoIni", "TextBox")
        WITH THIS.cnt_4c_Operacao.txt_4c_OperacaoIni
            .FontName      = "Courier New"
            .Alignment     = 3
            .Value         = 0
            .Format        = "K"
            .Height        = 23
            .InputMask     = "999999"
            .Left          = 199
            .MaxLength     = 6
            .SpecialEffect = 1
            .Top           = 3
            .Width         = 55
            .Visible       = .T.
        ENDWITH

        THIS.cnt_4c_Operacao.AddObject("lbl_4c_OperacaoAte", "Label")
        WITH THIS.cnt_4c_Operacao.lbl_4c_OperacaoAte
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "at" + CHR(233)
            .Height    = 15
            .Left      = 260
            .Top       = 8
            .Width     = 18
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        THIS.cnt_4c_Operacao.AddObject("txt_4c_OperacaoFim", "TextBox")
        WITH THIS.cnt_4c_Operacao.txt_4c_OperacaoFim
            .FontName      = "Courier New"
            .Alignment     = 3
            .Value         = 0
            .Format        = "K"
            .Height        = 23
            .InputMask     = "999999"
            .Left          = 283
            .MaxLength     = 6
            .SpecialEffect = 1
            .Top           = 3
            .Width         = 55
            .Visible       = .T.
        ENDWITH

        *-- Controle interno de cnt_4c_Container1 (Tipo de O.S.): Get_TpGOp.
        THIS.cnt_4c_Container1.AddObject("txt_4c_TipoGeracaoOS", "TextBox")
        WITH THIS.cnt_4c_Container1.txt_4c_TipoGeracaoOS
            .FontName      = "Courier New"
            .Value         = ""
            .Height        = 23
            .Left          = 3
            .Margin        = 2
            .MaxLength     = 10
            .SpecialEffect = 1
            .Top           = 1
            .Width         = 80
            .Visible       = .T.
        ENDWITH

        *-- Label8 (Form): "Previsao de Entrega :" - legenda do campo que
        *-- carimba a previsao nas OS geradas (bloco do rodape, dentro da
        *-- moldura shp_4c_Shape3). NAO confundir com lbl_4c_PrazoEntrega
        *-- (Label3, Top=117), que rotula a FAIXA de filtro: o legado tem os
        *-- dois labels com o MESMO Caption e Tops diferentes.
        *-- ForeColor transcrito do dump (0,0,0 - este Label declara a cor,
        *-- ao contrario dos irmaos, que usam o canonico 90,90,90).
        THIS.AddObject("lbl_4c_PrevisaoEntrega", "Label")
        WITH THIS.lbl_4c_PrevisaoEntrega
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "Previs" + CHR(227) + "o de Entrega :"
            .Height    = 15
            .Left      = 15
            .Top       = 259
            .Width     = 106
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Visible   = .T.
        ENDWITH

        *-- GetPrevisao (Form): previsao de entrega das OS geradas - campo
        *-- OBRIGATORIO (o Processar legado aborta com "Data de Previsao deve
        *-- ser preenchida!" quando vazio). O default do legado e'
        *-- Date() + crSigCdPam.PrevProds, ja exposto pelo BO em
        *-- this_nDiasPrevisaoProducao/this_dPrevisaoEntrega - a transferencia
        *-- BO <-> Form fica nas fases seguintes, junto com as demais.
        *--
        *-- BorderColor = 36,84,155 (azul) vem do dump e NAO e' decoracao: e'
        *-- a marca visual de campo obrigatorio do legado. O dump deste campo
        *-- NAO declara BackColor (ao contrario de GetDataei/GetDataef), por
        *-- isso ele nao aparece aqui - transcricao fiel, nao esquecimento.
        THIS.AddObject("txt_4c_Previsao", "TextBox")
        WITH THIS.txt_4c_Previsao
            .Alignment     = 3
            .Value         = {}
            .Format        = "K"
            .Height        = 23
            .Left          = 142
            .SpecialEffect = 1
            .Top           = 255
            .Width         = 77
            .BorderColor   = RGB(36, 84, 155)
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposContas - FASE 6/8 (Parte 2/2): os 8 campos restantes do
    * SIGIDISV.SCX - Conta/Descricao (filtro de movimentacao, "compradora"),
    * Responsavel/Vendedor (grupo/conta/descricao), Usuario (SigCdUsu) e o
    * numero manual da OS (cnt_4c_Op, so relevante quando SigCdPam.GlobAutos
    * = 2). Os containers (cnt_4c_Conta/cnt_4c_Responsavel/cnt_4c_Usuario/
    * cnt_4c_Op) ja foram criados em ConfigurarContainers (Fase 3/4) - aqui
    * so os filhos e os labels de Form que ficam ao lado deles.
    *
    * Labels6/7/9 (Form) e Label8 (Cnt_Op) sao transcritos do dump: Label6
    * "Conta :" e Label7 "Vendedor :" usam o ForeColor canonico (90,90,90),
    * mas Label9 "Usuario :" usa ForeColor = 0,0,0 (preto) porque, junto com
    * Cnt_Op e lbl_4c_PrevisaoEntrega (Fase 5), fica DENTRO da moldura
    * shp_4c_Shape3 (Top 250..283) - o dump declara esses tres com a mesma
    * cor preta, diferente do resto da tela.
    *
    * Get_grupo/Get_conta/Get_dconta/Get_Usuario sao classe fwget
    * (framework.vcx): o SCX nao sobrescreve Height nem Format nestes 4
    * controles, logo valem os defaults da CLASSE (Height=23, Format="K" -
    * regra CLAUDE.md #54), nao os 18px/sem-Format que o migrador costuma
    * inventar.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposContas()
        *-- Label6: "Conta :" (rotulo de cnt_4c_Conta)
        THIS.AddObject("lbl_4c_Conta", "Label")
        WITH THIS.lbl_4c_Conta
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "Conta :"
            .Height    = 15
            .Left      = 95
            .Top       = 199
            .Width     = 38
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Visible   = .T.
        ENDWITH

        *-- cnt_4c_Conta: Get_grupo/Get_conta/Get_dconta (filtro de movimentacao)
        THIS.cnt_4c_Conta.AddObject("txt_4c_GrupoConta", "TextBox")
        WITH THIS.cnt_4c_Conta.txt_4c_GrupoConta
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Value     = ""
            .Format    = "K"
            .Height    = 23
            .Left      = 3
            .SpecialEffect = 1
            .Top       = 3
            .Width     = 80
            .Visible   = .T.
        ENDWITH

        THIS.cnt_4c_Conta.AddObject("txt_4c_Conta", "TextBox")
        WITH THIS.cnt_4c_Conta.txt_4c_Conta
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Value     = ""
            .Format    = "K"
            .Height    = 23
            .Left      = 86
            .SpecialEffect = 1
            .Top       = 3
            .Width     = 80
            .Visible   = .T.
        ENDWITH

        THIS.cnt_4c_Conta.AddObject("txt_4c_DescricaoConta", "TextBox")
        WITH THIS.cnt_4c_Conta.txt_4c_DescricaoConta
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Value     = ""
            .Format    = "K"
            .Height    = 23
            .Left      = 168
            .SpecialEffect = 1
            .Top       = 3
            .Width     = 360
            .Visible   = .T.
        ENDWITH

        *-- Label7: "Vendedor :" (rotulo de cnt_4c_Responsavel)
        THIS.AddObject("lbl_4c_Vendedor", "Label")
        WITH THIS.lbl_4c_Vendedor
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "Vendedor :"
            .Height    = 15
            .Left      = 78
            .Top       = 225
            .Width     = 55
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Visible   = .T.
        ENDWITH

        *-- cnt_4c_Responsavel: Get_grupo/Get_conta/Get_dconta (vendedor)
        THIS.cnt_4c_Responsavel.AddObject("txt_4c_GrupoVendedor", "TextBox")
        WITH THIS.cnt_4c_Responsavel.txt_4c_GrupoVendedor
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Value     = ""
            .Format    = "K"
            .Height    = 23
            .Left      = 3
            .SpecialEffect = 1
            .Top       = 3
            .Width     = 80
            .Visible   = .T.
        ENDWITH

        THIS.cnt_4c_Responsavel.AddObject("txt_4c_Vendedor", "TextBox")
        WITH THIS.cnt_4c_Responsavel.txt_4c_Vendedor
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Value     = ""
            .Format    = "K"
            .Height    = 23
            .Left      = 86
            .SpecialEffect = 1
            .Top       = 3
            .Width     = 80
            .Visible   = .T.
        ENDWITH

        THIS.cnt_4c_Responsavel.AddObject("txt_4c_DescricaoVend", "TextBox")
        WITH THIS.cnt_4c_Responsavel.txt_4c_DescricaoVend
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Value     = ""
            .Format    = "K"
            .Height    = 23
            .Left      = 168
            .SpecialEffect = 1
            .Top       = 3
            .Width     = 360
            .Visible   = .T.
        ENDWITH

        *-- Label9 (Form): "Usuario :" - ForeColor preto (dentro da moldura
        *-- shp_4c_Shape3, igual ao Label8/lbl_4c_PrevisaoEntrega da Fase 5)
        THIS.AddObject("lbl_4c_Usuario", "Label")
        WITH THIS.lbl_4c_Usuario
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "Usu" + CHR(225) + "rio :"
            .Height    = 15
            .Left      = 495
            .Top       = 259
            .Width     = 45
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Visible   = .T.
        ENDWITH

        *-- cnt_4c_Usuario: Get_Usuario (usuario que gerou a OS original)
        THIS.cnt_4c_Usuario.AddObject("txt_4c_Usuario", "TextBox")
        WITH THIS.cnt_4c_Usuario.txt_4c_Usuario
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Value     = ""
            .Format    = "K"
            .Height    = 23
            .Left      = 3
            .MaxLength = 10
            .SpecialEffect = 1
            .Top       = 3
            .Width     = 80
            .Visible   = .T.
        ENDWITH

        *-- cnt_4c_Op: Label8 ("No. da OS :") + GetNop (numero manual da OS).
        *-- GetNop e' textbox puro (nao fwget) e o SCX NAO declara Format -
        *-- por isso, ao contrario dos fwget acima, nao leva Format = "K".
        THIS.cnt_4c_Op.AddObject("lbl_4c_NumeroOS", "Label")
        WITH THIS.cnt_4c_Op.lbl_4c_NumeroOS
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "No. da OS :"
            .Height    = 15
            .Left      = 12
            .Top       = 9
            .Width     = 58
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        THIS.cnt_4c_Op.AddObject("txt_4c_NumeroOS", "TextBox")
        WITH THIS.cnt_4c_Op.txt_4c_NumeroOS
            .FontName      = "Tahoma"
            .FontSize      = 8
            .Alignment     = 3
            .Value         = 0
            .Height        = 23
            .InputMask     = "999999"
            .Left          = 84
            .MaxLength     = 6
            .SpecialEffect = 1
            .Top           = 5
            .Width         = 59
            .Visible       = .T.
        ENDWITH

        *-- Lookups (Enter/Tab = 13/9; grupo tambem aceita F4 = 115, igual aos
        *-- demais campos de codigo da tela)
        BINDEVENT(THIS.cnt_4c_Conta.txt_4c_GrupoConta,       "KeyPress", THIS, "GrupoContaKeyPress")
        BINDEVENT(THIS.cnt_4c_Conta.txt_4c_Conta,            "KeyPress", THIS, "ContaContaKeyPress")
        BINDEVENT(THIS.cnt_4c_Conta.txt_4c_DescricaoConta,   "KeyPress", THIS, "DescricaoContaKeyPress")
        BINDEVENT(THIS.cnt_4c_Responsavel.txt_4c_GrupoVendedor,     "KeyPress", THIS, "GrupoVendedorKeyPress")
        BINDEVENT(THIS.cnt_4c_Responsavel.txt_4c_Vendedor,          "KeyPress", THIS, "VendedorKeyPress")
        BINDEVENT(THIS.cnt_4c_Responsavel.txt_4c_DescricaoVend,     "KeyPress", THIS, "DescricaoVendKeyPress")
        BINDEVENT(THIS.cnt_4c_Usuario.txt_4c_Usuario,        "KeyPress", THIS, "TxtUsuarioKeyPress")
        BINDEVENT(THIS.cnt_4c_Op.txt_4c_NumeroOS,            "KeyPress", THIS, "TxtNumeroOSKeyPress")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoes - barra de acao do SCX legado: os DOIS unicos botoes do
    * form, filhos DIRETOS da Form (o legado nao tem container de botoes aqui).
    *
    * Top/Left/Caption/Picture/Cancel/TabIndex transcritos do dump
    * (SIGIDISV.Cancelar e SIGIDISV.Processar). O SCX NAO sobrescreve
    * Width/Height: os dois herdavam a classe fwbtng do framework.vcx, medida
    * em 80 x 100 (lida direto do .vcx como DBF). Aqui valem os 75 x 75
    * canonicos do sistema novo, que PREVALECEM sobre o PILAR 1 no bloco de
    * saida (CLAUDE.md regra #10) - e 75 e' exatamente o passo que o proprio
    * SCX usa entre os dois botoes (Left 556 -> 631), o unico valor em que eles
    * nao se sobrepoem nem passam da borda do form (Width = 708).
    *
    * Themes = .T. + DisabledPicture contrariam o Themes = .F. da fwbtng de
    * proposito: CommandButton standalone com Picture e Themes = .F. deixa de
    * desenhar o icone (CLAUDE.md Pattern #99).
    *
    * Chamada por ULTIMO entre as configuracoes visuais: a faixa do cabecalho
    * (cnt_4c_Cabecalho, Top 0..80) ja existe, e os botoes em Top = 2 ficam
    * DENTRO dela - precisam ser desenhados POR CIMA (CLAUDE.md regra #11).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        *-- cmd_4c_Encerrar (objeto "Cancelar" do legado, Caption "Encerrar").
        *-- Cancel = .T. faz o ESC aciona-lo - e' a UNICA saida do form, porque
        *-- ControlBox e Closable sao .F. Criado ANTES do Processar para que a
        *-- ordem de tabulacao siga os TabIndex do dump (22 antes de 23).
        THIS.AddObject("cmd_4c_Encerrar", "CommandButton")
        WITH THIS.cmd_4c_Encerrar
            .Top             = 2
            .Left            = 631
            .Width           = 75
            .Height          = 75
            .Caption         = "Encerrar"
            .Cancel          = .T.
            .TabIndex        = 22
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .WordWrap        = .T.
            .PicturePosition = 13
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .SpecialEffect   = 0
            .MousePointer    = 15
            .Themes          = .T.
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .Visible         = .T.
        ENDWITH

        *-- cmd_4c_Processar - o "\<" do Caption preserva o atalho Alt+P do
        *-- legado ("\<Processar" no dump).
        THIS.AddObject("cmd_4c_Processar", "CommandButton")
        WITH THIS.cmd_4c_Processar
            .Top             = 2
            .Left            = 556
            .Width           = 75
            .Height          = 75
            .Caption         = "\<Processar"
            .TabIndex        = 23
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .WordWrap        = .T.
            .PicturePosition = 13
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .SpecialEffect   = 0
            .MousePointer    = 15
            .Themes          = .T.
            .Picture         = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
            .Visible         = .T.
        ENDWITH

        BINDEVENT(THIS.cmd_4c_Encerrar,  "Click", THIS, "BtnEncerrarClick")
        BINDEVENT(THIS.cmd_4c_Processar, "Click", THIS, "BtnProcessarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Cancelar.Click do legado, que e' "ThisForm.Release".
    * PUBLIC (sem PROTECTED) porque BINDEVENT nao alcanca metodo protegido -
    * ligado a um PROTECTED ele falha em silencio (CLAUDE.md regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDadosIniciais - restante do PROCEDURE Init do legado (linhas
    * 1001-1065 do dump), executado uma unica vez na abertura do form:
    *   - TmpOper2/TmpOper (universo de operacoes de Servicos, Servicos IN
    *     (1,2)) -> SigIdIsvBO.BuscarOperacoes() / cursor_4c_Operacoes. O
    *     filtro por Acesso (fAcessoMovmto, nao portado) nunca restringia o
    *     cursor final no legado (comentario ja no BO) - omissao sem efeito.
    *   - TmpTpGop/CrTmpTpGop (Tipos de Geracao de OS) -> BuscarTiposGeracao()
    *     / cursor_4c_TiposGeracao. fChecaAcesso (stub) sempre .T., entao o
    *     Where Acesso = 1 do legado tambem equivale a trazer tudo.
    *   - crSigCdPam/crSigCdPac -> CarregarParametrosSistema(), usado para o
    *     default de GetPrevisao (Date()+PrevProds) e a visibilidade de
    *     Cnt_Op (GlobAutos = 2).
    * Retorna .F. quando a conexao falha OU quando nao ha nenhuma operacao de
    * Servicos configurada - nos dois casos o legado aborta o Init com
    * "Return .f." (o form nunca chega a abrir).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarDadosIniciais()
        LOCAL loc_oBO, loc_lSucesso
        loc_oBO      = THIS.this_oBusinessObject
        loc_lSucesso = .F.

        *-- Harness de teste (TesteAutomatico.prg/ValidarUIFidelity.prg) seta
        *-- gnConnHandle = 0/-1 como SENTINELA, sem tentar conexao real -
        *-- ValidarParametros() ja aprovou o bypass antes de InicializarForm
        *-- chegar aqui. Pular a cascata de SQLEXEC (TmpOper2/TmpTpGop/
        *-- SigCdPam/SigCdPac), igual a CarregarLista em form com grid
        *-- (CLAUDE.md regra #42), mantendo o mesmo estado final que o
        *-- caminho real tambem deixa (LimparCampos + modo FILTRO).
        IF (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
           (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)
            THIS.LimparCampos()
            THIS.this_cModoAtual = "FILTRO"
            THIS.AjustarBotoesPorModo()
            RETURN .T.
        ENDIF

        IF !loc_oBO.BuscarOperacoes()
            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TmpOper2)")
            RETURN .F.
        ENDIF

        IF !USED("cursor_4c_Operacoes") OR RECCOUNT("cursor_4c_Operacoes") = 0
            MsgAviso("Nenhuma Opera" + CHR(231) + CHR(227) + "o Configurada Para Processar Ordem de Servi" + CHR(231) + "o!!!", "")
            RETURN .F.
        ENDIF

        IF !loc_oBO.BuscarTiposGeracao()
            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TmpTpGop)")
            RETURN .F.
        ENDIF

        IF !loc_oBO.CarregarParametrosSistema()
            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (SigCdPam)")
            RETURN .F.
        ENDIF

        *-- Defaults do legado (linhas 1055-1062). Ficam em LimparCampos, que
        *-- grava nas properties do BO e espelha na tela por BOParaForm - os
        *-- mesmos dois metodos que BtnProcessarClick usa no outro sentido,
        *-- para a tela ter UM lugar so que define o estado dos filtros.
        *-- Depende de CarregarParametrosSistema (this_nDiasPrevisaoProducao),
        *-- por isso vem DEPOIS dele.
        THIS.LimparCampos()

        *-- Gerar por Tipo + universo com exatamente 1 tipo -> auto-preenche
        *-- (legado: If ThisForm.GerPorTp And Reccount('CrTmpTpGop') = 1).
        *-- Depois do LimparCampos, que zera this_cTipoGeracaoOS.
        IF THIS.this_lGerarPorTipo AND USED("cursor_4c_TiposGeracao") AND RECCOUNT("cursor_4c_TiposGeracao") = 1
            loc_oBO.this_cTipoGeracaoOS = ALLTRIM(cursor_4c_TiposGeracao.Codigos)
            THIS.cnt_4c_Container1.txt_4c_TipoGeracaoOS.Value = loc_oBO.this_cTipoGeracaoOS
        ENDIF

        THIS.cnt_4c_Op.Visible = (loc_oBO.this_nGeracaoAutomaticaOS = 2)

        THIS.this_cModoAtual = "FILTRO"
        THIS.AjustarBotoesPorModo()

        loc_lSucesso = .T.
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnProcessarClick - guards iniciais do Processar.Click do legado
    * (linhas 1336-1351 do dump). O processamento pesado (filtragem das
    * movimentacoes em aberto e montagem de TmpCabec/TmpItens) fica isolado
    * em ExecutarProcessamento - metodo separado para nao misturar validacao
    * de tela com a cascata de SQLEXEC.
    *--------------------------------------------------------------------------
    PROCEDURE BtnProcessarClick()
        LOCAL loc_oBO
        loc_oBO = THIS.this_oBusinessObject

        IF EMPTY(THIS.txt_4c_Previsao.Value)
            MsgAviso("Data de Previs" + CHR(227) + "o deve ser preenchida!", "Aviso")
            THIS.txt_4c_Previsao.SetFocus()
            RETURN
        ENDIF

        IF loc_oBO.this_nGeracaoAutomaticaOS = 2 AND THIS.cnt_4c_Op.txt_4c_NumeroOS.Value = 0
            MsgAviso("O N" + CHR(250) + "mero da OS " + CHR(233) + " Manual e Deve Ser Preenchido!", "Aviso")
            THIS.cnt_4c_Op.txt_4c_NumeroOS.SetFocus()
            RETURN
        ENDIF

        *-- Tiago - 17/04/2012 - Vianna - Checa acesso do usuario dos tipos de producao
        IF THIS.this_lGerarPorTipo AND EMPTY(THIS.cnt_4c_Container1.txt_4c_TipoGeracaoOS.Value)
            MsgAviso("Obrigat" + CHR(243) + "rio informar o tipo de gera" + CHR(231) + CHR(227) + "o da OP!", "Aviso")
            THIS.cnt_4c_Container1.txt_4c_TipoGeracaoOS.SetFocus()
            RETURN
        ENDIF

        *-- Os filtros da tela viram as properties do BO ANTES do
        *-- processamento: ExecutarProcessamento le o criterio do BO, nunca dos
        *-- controles (fonte unica). Falha na transferencia aborta - processar
        *-- com criterio parcial geraria OS para o conjunto errado em silencio.
        IF !THIS.FormParaBO()
            RETURN
        ENDIF

        *-- Trava a tela enquanto a geracao roda e destrava no retorno. O par
        *-- fica AQUI, no funil, e nao dentro de ExecutarProcessamento: aquele
        *-- metodo tem RETURN antecipado em cada falha de conexao e deixaria os
        *-- campos desabilitados para sempre (CLAUDE.md regra #40).
        THIS.this_cModoAtual = "PROCESSANDO"
        THIS.AjustarBotoesPorModo()
        THIS.HabilitarCampos(.F.)

        THIS.ExecutarProcessamento()

        THIS.this_cModoAtual = "FILTRO"
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarProcessamento - Processar.Click do legado (linhas 1354-1646 do
    * dump): monta TmpCabec/TmpItens a partir das movimentacoes em aberto de
    * SigMvCab/SigMvItn/SigMvPec, filtradas por periodo de emissao/entrega,
    * operacao, conta e responsavel.
    *
    * ESCOPO (ver tambem o comentario no final de SigIdIsvBO.prg): o legado
    * termina chamando "Do Form SigIdIse With ThisForm, ..." para EXIBIR e
    * GRAVAR (TableUpdate) as OS geradas a partir de TmpCabec/TmpItens - esse
    * form filho esta FORA do escopo desta task. Aqui a selecao/filtragem e
    * TRANSCRITA por completo; o passo final (que no legado abre SigIdIse)
    * fica como um resumo do resultado (contagem de cabecalhos/itens).
    *--------------------------------------------------------------------------
    PROCEDURE ExecutarProcessamento()
        LOCAL loc_oBO, loc_oErro
        LOCAL loc_dDataEmissaoIni, loc_dDataEmissaoFim, loc_dPrazoEntregaIni, loc_dPrazoEntregaFim
        LOCAL loc_cOperacao, loc_nOperacaoIni, loc_nOperacaoFim
        LOCAL loc_cGrupo, loc_cConta, loc_cGrupoVendedor, loc_cVendedor, loc_cUsuario, loc_cTipoGeracaoOS
        LOCAL loc_dPDei, loc_dPDef, loc_dPDpi, loc_dPDpf, loc_cCondDatas, loc_cCondPrazo
        LOCAL loc_cQuery, loc_nResultado, loc_cGrupoG, loc_cContaG, loc_nTPeso, loc_lProcessa
        LOCAL loc_cEmpDopNum, loc_cEDNSubn, loc_nCodigos, loc_nPesos, loc_nCItens, loc_nItem
        LOCAL loc_nBaixa, loc_nSaldo, loc_nPeso, loc_oProg

        loc_oBO = THIS.this_oBusinessObject

        *-- FONTE UNICA: o criterio vem das properties do BO, que
        *-- BtnProcessarClick acabou de preencher com FormParaBO(). Reler os
        *-- controles aqui criaria um segundo lugar por onde o criterio pode
        *-- divergir (equivalente ao bloco _Dataei = Thisform.GetDataei.Value
        *-- ... do Processar.Click legado, dump linhas 1355-1368).
        loc_dDataEmissaoIni  = loc_oBO.this_dDataEmissaoIni
        loc_dDataEmissaoFim  = loc_oBO.this_dDataEmissaoFim
        loc_dPrazoEntregaIni = loc_oBO.this_dPrazoEntregaIni
        loc_dPrazoEntregaFim = loc_oBO.this_dPrazoEntregaFim
        loc_cOperacao        = loc_oBO.this_cOperacao
        loc_nOperacaoIni     = loc_oBO.this_nOperacaoIni
        loc_nOperacaoFim     = loc_oBO.this_nOperacaoFim
        loc_cGrupo           = loc_oBO.this_cGrupoConta
        loc_cConta           = loc_oBO.this_cConta
        loc_cGrupoVendedor   = loc_oBO.this_cGrupoVendedor
        loc_cVendedor        = loc_oBO.this_cVendedor
        loc_cUsuario         = loc_oBO.this_cUsuario
        loc_cTipoGeracaoOS   = loc_oBO.this_cTipoGeracaoOS

        loc_dPDei = fDtoSQL(loc_dDataEmissaoIni)
        loc_dPDef = fDtoSQL(loc_dDataEmissaoFim, "23:59:59")
        loc_dPDpi = fDtoSQL(loc_dPrazoEntregaIni)
        loc_dPDpf = fDtoSQL(loc_dPrazoEntregaFim, "23:59:59")

        IF EMPTY(loc_dDataEmissaoFim)
            loc_cCondDatas = ""
        ELSE
            IF !EMPTY(loc_dDataEmissaoIni) AND (loc_dDataEmissaoFim < loc_dDataEmissaoIni)
                MsgAviso("A Data Final Deve Ser Maior Que a Inicial!!!", "")
                THIS.txt_4c_DataEmissaoIni.SetFocus()
                RETURN
            ENDIF
            loc_cCondDatas = "a.Datas BETWEEN " + FormatarDataSQL(loc_dPDei) + " AND " + FormatarDataSQL(loc_dPDef) + " AND "
        ENDIF

        IF EMPTY(loc_dPrazoEntregaIni)
            IF EMPTY(loc_dPrazoEntregaFim)
                loc_cCondPrazo = ""
            ELSE
                loc_cCondPrazo = "a.PrazoEnts <= " + FormatarDataSQL(loc_dPDef) + " AND "
            ENDIF
        ELSE
            IF EMPTY(loc_dPrazoEntregaFim)
                loc_cCondPrazo = "a.PrazoEnts >= " + FormatarDataSQL(loc_dPDpi) + " AND "
            ELSE
                IF (loc_dPrazoEntregaFim < loc_dPrazoEntregaIni)
                    MsgAviso("A Data Final Deve Ser Maior Que a Inicial!!!", "")
                    THIS.txt_4c_PrazoEntregaIni.SetFocus()
                    RETURN
                ENDIF
                loc_cCondPrazo = "a.PrazoEnts BETWEEN " + FormatarDataSQL(loc_dPDpi) + " AND " + FormatarDataSQL(loc_dPDpf) + " AND "
            ENDIF
        ENDIF

        IF USED("cursor_4c_SelPedra")
            USE IN cursor_4c_SelPedra
        ENDIF
        SET NULL ON
        CREATE CURSOR cursor_4c_SelPedra (Cpros C(14), Dpros C(40), Cunis C(3), Qtds N(12,3), Cpro2s C(14))
        SET NULL OFF

        IF USED("cursor_4c_TmpCabec")
            USE IN cursor_4c_TmpCabec
        ENDIF
        SET NULL ON
        CREATE CURSOR cursor_4c_TmpCabec (Flag L, Emps C(3), Dopes C(20), Numes N(6), Grupo C(10), Conta C(10),;
            Datas D NULL, Entregas D NULL, Grupov C(10), Contav C(10), Obs M NULL,;
            Peso N(12,2), nEnvs N(10), GrupoDs C(10), ContaDs C(10), CarPesos N(1), Dconta C(50))
        SET NULL OFF
        INDEX ON Emps + Dopes + STR(Numes, 6) TAG Empdopnum
        SET ORDER TO Empdopnum

        IF USED("cursor_4c_TmpItens")
            USE IN cursor_4c_TmpItens
        ENDIF
        SET NULL ON
        CREATE CURSOR cursor_4c_TmpItens (Emps C(3), Dopes C(20), Numes N(6), Cpros C(14), Qtds N(12,3), Saldo N(12,3), Cbars N(14),;
            Peso N(9,3), Obs M NULL, Linhas C(10), CodCors C(4), CodTams C(4), Citens N(4), Notas C(6), Dpros C(40), EmpDopSubn C(29))
        SET NULL OFF
        INDEX ON Linhas + Cpros TAG LinPro
        INDEX ON Cpros TAG Cpros
        INDEX ON Emps + Dopes + STR(Numes, 6) TAG Empdopnum
        SET ORDER TO Empdopnum

        SELECT cursor_4c_Operacoes
        GO TOP
        IF !EMPTY(loc_cOperacao)
            SEEK loc_cOperacao
        ENDIF

        SCAN WHILE !EOF()
            *-- Tiago - 17/04/2012 - Vianna - Checa acesso do usuario dos tipos de producao
            IF THIS.this_lGerarPorTipo AND cursor_4c_Operacoes.CodTgOps <> loc_cTipoGeracaoOS
                LOOP
            ENDIF

            loc_cQuery = "SELECT a.Emps, a.Dopes, a.Numes, a.Datas, a.PrazoEnts, a.GrupoOs," + ;
                " a.ContaOs, a.GrupoDs, a.ContaDs, a.GrVends, a.Vends, a.Obses, a.Usuars" + ;
                " FROM SigMvCab a" + ;
                " WHERE " + loc_cCondDatas + loc_cCondPrazo + ;
                " a.Dopes = " + EscaparSQL(cursor_4c_Operacoes.Dopes) + " AND a.Nops = 0" + ;
                IIF(EMPTY(loc_cGrupoVendedor), "", " AND a.GrVends = " + EscaparSQL(loc_cGrupoVendedor)) + ;
                IIF(EMPTY(loc_cVendedor), "", " AND a.Vends = " + EscaparSQL(loc_cVendedor))

            IF USED("cursor_4c_TempEest")
                USE IN cursor_4c_TempEest
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TempEest")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TempEest)")
                RETURN
            ENDIF

            SELECT cursor_4c_TempEest
            loc_oProg = CREATEOBJECT("fwprogressbar", "Processando Opera" + CHR(231) + CHR(227) + "o " + ALLTRIM(cursor_4c_Operacoes.Dopes) + "...", RECCOUNT())
            loc_oProg.Show()

            SCAN
                loc_oProg.Update(.T.)

                IF !EMPTY(loc_cOperacao)
                    IF !EMPTY(loc_nOperacaoIni) AND !EMPTY(loc_nOperacaoFim) AND !BETWEEN(cursor_4c_TempEest.Numes, loc_nOperacaoIni, loc_nOperacaoFim)
                        LOOP
                    ENDIF
                ENDIF

                IF !EMPTY(loc_cUsuario) AND loc_cUsuario <> cursor_4c_TempEest.Usuars
                    LOOP
                ENDIF

                SELECT cursor_4c_TempEest

                IF !EMPTY(loc_cGrupo) AND ((cursor_4c_Operacoes.Servicos = 1 AND cursor_4c_TempEest.GrupoOs <> loc_cGrupo) OR ;
                        (cursor_4c_Operacoes.Servicos = 2 AND cursor_4c_TempEest.GrupoDs <> loc_cGrupo))
                    LOOP
                ENDIF
                IF !EMPTY(loc_cConta) AND ((cursor_4c_Operacoes.Servicos = 1 AND cursor_4c_TempEest.ContaOs <> loc_cConta) OR ;
                        (cursor_4c_Operacoes.Servicos = 2 AND cursor_4c_TempEest.ContaDs <> loc_cConta))
                    LOOP
                ENDIF

                IF cursor_4c_Operacoes.Servicos = 1
                    loc_cGrupoG = cursor_4c_TempEest.GrupoOs
                    loc_cContaG = cursor_4c_TempEest.ContaOs
                ELSE
                    loc_cGrupoG = cursor_4c_TempEest.GrupoDs
                    loc_cContaG = cursor_4c_TempEest.ContaDs
                ENDIF
                loc_nTPeso    = 0
                loc_lProcessa = .F.

                loc_cEmpDopNum = cursor_4c_TempEest.Emps + cursor_4c_TempEest.Dopes + STR(cursor_4c_TempEest.Numes, 6)

                loc_cQuery = "SELECT a.empsubns + b.dopes + STR(CONVERT(INT,RIGHT(a.codigos,6)),6) AS EmpDopSubn, a.codigos" + ;
                    " FROM sigmvpec a" + ;
                    " JOIN sigcdope b ON LEFT(a.codigos,(LEN(a.codigos)-6)) = b.ndopes" + ;
                    " WHERE a.EmpDopNums = " + EscaparSQL(loc_cEmpDopNum)

                IF USED("cursor_4c_TempMvPec")
                    USE IN cursor_4c_TempMvPec
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TempMvPec")
                IF loc_nResultado < 1
                    MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TempMvPec)")
                    RETURN
                ENDIF

                SELECT cursor_4c_TempMvPec
                GO TOP
                SCAN
                    loc_cEDNSubn = cursor_4c_TempMvPec.EmpDopSubn
                    loc_nCodigos = cursor_4c_TempMvPec.Codigos

                    loc_cQuery = "SELECT CPros, CItens, Qtds, QtBaixas, QtProds, Pesos, Emps, Dopes, Numes, Obs, Notas, Dpros, codbarras, Opers" + ;
                        " FROM SigMvItn WHERE EmpDopNums = " + EscaparSQL(loc_cEDNSubn) + " ORDER BY Cpros"

                    IF USED("cursor_4c_TempEestI")
                        USE IN cursor_4c_TempEestI
                    ENDIF
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TempEestI")
                    IF loc_nResultado < 1
                        MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TempEestI)")
                        RETURN
                    ENDIF

                    SELECT cursor_4c_TempEestI
                    SCAN
                        IF cursor_4c_Operacoes.Opers = 3 AND !EMPTY(cursor_4c_Operacoes.OpeGops) AND cursor_4c_TempEestI.Opers <> cursor_4c_Operacoes.OpeGops
                            LOOP
                        ENDIF

                        loc_cQuery = "SELECT CPros, CItens, Qtds, QtBaixas, QtProds, Pesos, Emps, Dopes, Numes, Obs, Notas, Dpros, codbarras, Opers" + ;
                            " FROM SigMvItn" + ;
                            " WHERE EmpDopNums = " + EscaparSQL(loc_cEmpDopNum) + ;
                            " AND Cpros = " + EscaparSQL(cursor_4c_TempEestI.Cpros) + ;
                            " AND ncodigos = " + FormatarNumeroSQL(loc_nCodigos, 0)

                        IF USED("cursor_4c_LocalEesti")
                            USE IN cursor_4c_LocalEesti
                        ENDIF
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_LocalEesti")
                        IF loc_nResultado < 1
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (localEesti)")
                            RETURN
                        ENDIF
                        loc_nPesos  = cursor_4c_LocalEesti.Pesos
                        loc_nCItens = cursor_4c_LocalEesti.CItens

                        loc_cQuery = "SELECT Pesoms, Linhas, QtdCpnts, Dpros, MatPrincs FROM SigCdPro WHERE Cpros = " + EscaparSQL(cursor_4c_TempEestI.Cpros)

                        IF USED("cursor_4c_SigCdProItem")
                            USE IN cursor_4c_SigCdProItem
                        ENDIF
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_SigCdProItem")
                        IF loc_nResultado < 1
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (CrSigCdPro)")
                            RETURN
                        ENDIF

                        loc_nItem = cursor_4c_TempEestI.Citens

                        loc_cQuery = "SELECT * FROM SigMvIts WHERE EmpDopNums = " + EscaparSQL(loc_cEDNSubn) + ;
                            " AND CItens = " + FormatarNumeroSQL(loc_nItem, 0)

                        IF USED("cursor_4c_Esti2")
                            USE IN cursor_4c_Esti2
                        ENDIF
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_Esti2")
                        IF loc_nResultado < 1
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (TempEsti2)")
                            RETURN
                        ENDIF

                        SELECT cursor_4c_Esti2
                        GO TOP

                        IF EOF("cursor_4c_Esti2")
                            SELECT cursor_4c_TempEestI
                            loc_nBaixa = IIF(QtBaixas > 0 AND QtBaixas >= QtProds, QtBaixas - QtProds, 0) + QtProds
                            loc_nSaldo = cursor_4c_TempEestI.Qtds - loc_nBaixa
                            loc_nPeso  = IIF(EMPTY(loc_nPesos), cursor_4c_SigCdProItem.Pesoms, loc_nPesos)

                            *-- Rafael - 02/02/2018 - Se o Peso do Produto esta zerado utiliza o peso medio do material principal
                            IF EMPTY(loc_nPeso) AND loc_oBO.this_nPesoMedioMaterialPrincipal = 1
                                loc_cQuery = "SELECT Pesoms, Linhas, QtdCpnts, Dpros, MatPrincs FROM SigCdPro WHERE Cpros = " + ;
                                    EscaparSQL(cursor_4c_SigCdProItem.MatPrincs)
                                IF USED("cursor_4c_MatPrincipal")
                                    USE IN cursor_4c_MatPrincipal
                                ENDIF
                                loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_MatPrincipal")
                                IF loc_nResultado < 1
                                    MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (CrMatPrin)")
                                    RETURN
                                ENDIF
                                IF RECCOUNT("cursor_4c_MatPrincipal") > 0
                                    loc_nPeso = cursor_4c_MatPrincipal.Pesoms
                                ENDIF
                            ENDIF

                            IF loc_nSaldo <> 0
                                SELECT cursor_4c_TmpItens
                                APPEND BLANK
                                REPLACE Emps WITH cursor_4c_TempEest.Emps, ;
                                    Dopes      WITH cursor_4c_TempEest.Dopes, ;
                                    Numes      WITH cursor_4c_TempEest.Numes, ;
                                    Cpros      WITH cursor_4c_TempEestI.Cpros, ;
                                    Qtds       WITH cursor_4c_TempEestI.Qtds, ;
                                    Saldo      WITH loc_nSaldo, ;
                                    Obs        WITH cursor_4c_TempEestI.Obs, ;
                                    Peso       WITH loc_nPeso, ;
                                    Linhas     WITH cursor_4c_SigCdProItem.Linhas, ;
                                    Citens     WITH cursor_4c_TempEestI.Citens, ;
                                    Notas      WITH cursor_4c_TempEestI.Notas, ;
                                    Dpros      WITH cursor_4c_TempEestI.Dpros, ;
                                    Cbars      WITH IIF(cursor_4c_Operacoes.CarcBars = 1, cursor_4c_TempEestI.codbarras, 0), ;
                                    EmpDopSubn WITH loc_cEDNSubn

                                loc_nTPeso    = loc_nTPeso + loc_nPeso
                                loc_lProcessa = .T.
                            ENDIF
                        ELSE
                            SELECT cursor_4c_Esti2
                            SCAN
                                loc_nBaixa = IIF(QtBaixas > 0 AND QtBaixas >= QtProds, QtBaixas - QtProds, 0) + QtProds
                                loc_nSaldo = cursor_4c_Esti2.Qtds - loc_nBaixa
                                loc_nPeso  = IIF(EMPTY(loc_nPesos), cursor_4c_SigCdProItem.Pesoms, loc_nPesos)
                                IF loc_nSaldo <> 0
                                    SELECT cursor_4c_TmpItens
                                    APPEND BLANK
                                    REPLACE Emps WITH cursor_4c_TempEest.Emps, ;
                                        Dopes      WITH cursor_4c_TempEest.Dopes, ;
                                        Numes      WITH cursor_4c_TempEest.Numes, ;
                                        Cpros      WITH cursor_4c_Esti2.Cpros, ;
                                        Qtds       WITH cursor_4c_Esti2.Qtds, ;
                                        Saldo      WITH loc_nSaldo, ;
                                        Obs        WITH cursor_4c_TempEestI.Obs, ;
                                        Peso       WITH loc_nPeso, ;
                                        Linhas     WITH cursor_4c_SigCdProItem.Linhas, ;
                                        CodCors    WITH cursor_4c_Esti2.CodCors, ;
                                        CodTams    WITH cursor_4c_Esti2.CodTams, ;
                                        Citens     WITH cursor_4c_Esti2.Citens, ;
                                        Notas      WITH cursor_4c_TempEestI.Notas, ;
                                        Dpros      WITH cursor_4c_TempEestI.Dpros, ;
                                        EmpDopSubn WITH loc_cEDNSubn

                                    loc_nTPeso    = loc_nTPeso + (loc_nPeso * loc_nSaldo)
                                    loc_lProcessa = .T.
                                ENDIF
                                SELECT cursor_4c_Esti2
                            ENDSCAN
                        ENDIF
                        SELECT cursor_4c_TempEestI
                    ENDSCAN
                    SELECT cursor_4c_TempMvPec
                ENDSCAN

                IF loc_lProcessa
                    loc_cQuery = "SELECT RClis FROM SigCdCli WHERE IClis = " + EscaparSQL(loc_cContaG)
                    IF USED("cursor_4c_LocalCli")
                        USE IN cursor_4c_LocalCli
                    ENDIF
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_LocalCli")
                    IF loc_nResultado < 1 OR !USED("cursor_4c_LocalCli")
                        MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (CursorQuery - LocalCli)")
                        RETURN
                    ENDIF

                    SELECT cursor_4c_TmpCabec
                    APPEND BLANK
                    REPLACE Flag WITH .T., ;
                        Emps     WITH cursor_4c_TempEest.Emps, ;
                        Dopes    WITH cursor_4c_TempEest.Dopes, ;
                        Numes    WITH cursor_4c_TempEest.Numes, ;
                        Grupo    WITH loc_cGrupoG, ;
                        Conta    WITH loc_cContaG, ;
                        Grupov   WITH cursor_4c_TempEest.GrVends, ;
                        Contav   WITH cursor_4c_TempEest.Vends, ;
                        Datas    WITH cursor_4c_TempEest.Datas, ;
                        Entregas WITH cursor_4c_TempEest.PrazoEnts, ;
                        Peso     WITH loc_nTPeso, ;
                        Obs      WITH cursor_4c_TempEest.Obses, ;
                        nEnvs    WITH VAL(STR(cursor_4c_Operacoes.DigEnves, 1) + TRANSFORM(cursor_4c_TempEest.Numes, "@L 999999")), ;
                        GrupoDs  WITH cursor_4c_TempEest.GrupoDs, ;
                        ContaDs  WITH cursor_4c_TempEest.ContaDs, ;
                        CarPesos WITH cursor_4c_Operacoes.Pesos, ;
                        Dconta   WITH cursor_4c_LocalCli.Rclis
                ENDIF
            ENDSCAN

            loc_oProg.Complete(.F.)
            loc_oProg.Release()

            IF !EMPTY(loc_cOperacao)
                EXIT
            ENDIF
        ENDSCAN

        SELECT cursor_4c_TmpCabec
        GO TOP

        SELECT cursor_4c_TmpItens
        GO TOP

        SELECT cursor_4c_Operacoes
        SET KEY TO

        *-- Do Form SigIdIse (exibicao + TableUpdate das OS geradas) fica fora
        *-- do escopo desta task - ver cabecalho de SigIdIsvBO.prg. TmpCabec/
        *-- TmpItens ja estao montados e corretos; aqui so se reporta o
        *-- resultado da selecao.
        IF !EOF("cursor_4c_TmpItens") AND !EOF("cursor_4c_TmpCabec")
            MsgInfo(ALLTRIM(TRANSFORM(RECCOUNT("cursor_4c_TmpCabec"))) + " ordem(ns) de servi" + CHR(231) + CHR(227) + "o selecionada(s) para processar, " + ;
                ALLTRIM(TRANSFORM(RECCOUNT("cursor_4c_TmpItens"))) + " item(ns) no total.", "Processar")
        ELSE
            MsgAviso("Nenhum item selecionado para processar...", "")
            THIS.txt_4c_DataEmissaoIni.SetFocus()
        ENDIF
    ENDPROC

    *==========================================================================
    * Conta - Grupo/Conta/Descricao (filtro de movimentacao "compradora").
    * Legado: Conta.Get_grupo.Valid chama fAcessoContab (validacao de acesso
    * ao grupo contabil, SigCdGcr); Conta.Get_conta.Valid/Get_dconta.Valid
    * chamam fAcessoContas (acesso a conta corrente, SigCdCli, filtrado pelo
    * Grupo). As duas ja existem portadas em utils\functions.prg com o MESMO
    * contrato do legado (pCod/pDsc preenchidos quando achado; abrem o
    * picker FormBuscaSimples internamente quando nao achado exato) - padrao
    * ja usado em FormSigIdIsc (mesma familia de forms).
    *==========================================================================
    PROCEDURE GrupoContaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.ValidarGrupoConta()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarGrupoConta - Conta.Get_grupo.Valid do legado:
    *   =fAcessoContab(Usuar,'C',This.Value,This,'',Thisform.conta.get_conta.value)
    * pDsc = '' (nao ha caixa de descricao do grupo nesta tela); pCta = valor
    * atual da Conta (This.Parent.Get_Conta), usado para o aviso de "Grupo
    * Vinculado" quando a conta ja digitada so pertence a um grupo fixo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarGrupoConta()
        LOCAL loc_oCnt, loc_cGrupo, loc_oErro
        loc_oCnt   = THIS.cnt_4c_Conta
        loc_cGrupo = ALLTRIM(loc_oCnt.txt_4c_GrupoConta.Value)

        TRY
            IF !EMPTY(loc_cGrupo)
                fAcessoContab(Usuar, "C", loc_cGrupo, loc_oCnt.txt_4c_GrupoConta, "", ;
                    ALLTRIM(loc_oCnt.txt_4c_Conta.Value))
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsv.ValidarGrupoConta")
        ENDTRY

        *-- O Grupo acabou de mudar: reavalia os When do legado (Conta so com
        *-- Grupo preenchido, Descricao so com Grupo preenchido e Conta vazia)
        THIS.AplicarRegrasDependencia()
    ENDPROC

    PROCEDURE ContaContaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.ValidarContaConta()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarContaConta - Conta.Get_conta.Valid do legado (busca pelo CODIGO):
    *   If !fAcessoContas(Usuar, Grupo.Value, 'C', This.Value, Get_Conta, Get_dConta)
    *       Messagebox('Acesso Negado...') / limpa Conta e Descricao
    *   Endif
    * When do legado: !IsEmpty(Grupo.Value) - sem Grupo preenchido o campo
    * nem deveria ser alcancado; aqui o guard apenas torna o Valid um no-op.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarContaConta()
        LOCAL loc_oCnt, loc_cGrupo, loc_cConta, loc_oErro
        loc_oCnt   = THIS.cnt_4c_Conta
        loc_cGrupo = ALLTRIM(loc_oCnt.txt_4c_GrupoConta.Value)
        loc_cConta = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)

        IF EMPTY(loc_cGrupo) OR EMPTY(loc_cConta)
            *-- Conta esvaziada reabre a busca por descricao (When do legado)
            THIS.AplicarRegrasDependencia()
            RETURN
        ENDIF

        TRY
            IF !fAcessoContas(Usuar, loc_cGrupo, "C", loc_cConta, ;
                               loc_oCnt.txt_4c_Conta, loc_oCnt.txt_4c_DescricaoConta)
                MsgAviso("Acesso Negado...", "")
                loc_oCnt.txt_4c_Conta.Value          = ""
                loc_oCnt.txt_4c_DescricaoConta.Value = ""
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsv.ValidarContaConta")
        ENDTRY

        THIS.AplicarRegrasDependencia()
    ENDPROC

    PROCEDURE DescricaoContaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.ValidarDescricaoConta()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDescricaoConta - Conta.Get_dconta.Valid do legado (busca pela
    * DESCRICAO - caminho alternativo ao codigo). When do legado:
    * !IsEmpty(Grupo.Value) And IsEmpty(Conta.Value) - so entra por aqui
    * quando o Grupo ja esta preenchido e a Conta (codigo) ainda esta vazia.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDescricaoConta()
        LOCAL loc_oCnt, loc_cGrupo, loc_cConta, loc_cDesc, loc_oErro
        loc_oCnt   = THIS.cnt_4c_Conta
        loc_cGrupo = ALLTRIM(loc_oCnt.txt_4c_GrupoConta.Value)
        loc_cConta = ALLTRIM(loc_oCnt.txt_4c_Conta.Value)
        loc_cDesc  = ALLTRIM(loc_oCnt.txt_4c_DescricaoConta.Value)

        IF EMPTY(loc_cGrupo) OR !EMPTY(loc_cConta) OR EMPTY(loc_cDesc)
            RETURN
        ENDIF

        TRY
            IF !fAcessoContas(Usuar, loc_cGrupo, "D", loc_cDesc, ;
                               loc_oCnt.txt_4c_Conta, loc_oCnt.txt_4c_DescricaoConta)
                MsgAviso("Acesso Negado...", "")
                loc_oCnt.txt_4c_Conta.Value          = ""
                loc_oCnt.txt_4c_DescricaoConta.Value = ""
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsv.ValidarDescricaoConta")
        ENDTRY

        *-- fAcessoContas modo "D" preenche o codigo da Conta quando acha pela
        *-- descricao - e com a Conta preenchida o When do legado fecha a
        *-- propria caixa de descricao
        THIS.AplicarRegrasDependencia()
    ENDPROC

    *==========================================================================
    * Responsavel - Grupo/Conta/Descricao do vendedor. Mesmo padrao da Conta,
    * so troca o container (Responsavel.Get_grupo/Get_conta/Get_dconta).
    *==========================================================================
    PROCEDURE GrupoVendedorKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.ValidarGrupoVendedor()
        ENDIF
    ENDPROC

    PROCEDURE ValidarGrupoVendedor()
        LOCAL loc_oCnt, loc_cGrupo, loc_oErro
        loc_oCnt   = THIS.cnt_4c_Responsavel
        loc_cGrupo = ALLTRIM(loc_oCnt.txt_4c_GrupoVendedor.Value)

        TRY
            IF !EMPTY(loc_cGrupo)
                fAcessoContab(Usuar, "C", loc_cGrupo, loc_oCnt.txt_4c_GrupoVendedor, "", ;
                    ALLTRIM(loc_oCnt.txt_4c_Vendedor.Value))
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsv.ValidarGrupoVendedor")
        ENDTRY

        THIS.AplicarRegrasDependencia()
    ENDPROC

    PROCEDURE VendedorKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.ValidarVendedor()
        ENDIF
    ENDPROC

    PROCEDURE ValidarVendedor()
        LOCAL loc_oCnt, loc_cGrupo, loc_cConta, loc_oErro
        loc_oCnt   = THIS.cnt_4c_Responsavel
        loc_cGrupo = ALLTRIM(loc_oCnt.txt_4c_GrupoVendedor.Value)
        loc_cConta = ALLTRIM(loc_oCnt.txt_4c_Vendedor.Value)

        IF EMPTY(loc_cGrupo) OR EMPTY(loc_cConta)
            THIS.AplicarRegrasDependencia()
            RETURN
        ENDIF

        TRY
            IF !fAcessoContas(Usuar, loc_cGrupo, "C", loc_cConta, ;
                               loc_oCnt.txt_4c_Vendedor, loc_oCnt.txt_4c_DescricaoVend)
                MsgAviso("Acesso Negado...", "")
                loc_oCnt.txt_4c_Vendedor.Value      = ""
                loc_oCnt.txt_4c_DescricaoVend.Value = ""
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsv.ValidarVendedor")
        ENDTRY

        THIS.AplicarRegrasDependencia()
    ENDPROC

    PROCEDURE DescricaoVendKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.ValidarDescricaoVend()
        ENDIF
    ENDPROC

    PROCEDURE ValidarDescricaoVend()
        LOCAL loc_oCnt, loc_cGrupo, loc_cConta, loc_cDesc, loc_oErro
        loc_oCnt   = THIS.cnt_4c_Responsavel
        loc_cGrupo = ALLTRIM(loc_oCnt.txt_4c_GrupoVendedor.Value)
        loc_cConta = ALLTRIM(loc_oCnt.txt_4c_Vendedor.Value)
        loc_cDesc  = ALLTRIM(loc_oCnt.txt_4c_DescricaoVend.Value)

        IF EMPTY(loc_cGrupo) OR !EMPTY(loc_cConta) OR EMPTY(loc_cDesc)
            RETURN
        ENDIF

        TRY
            IF !fAcessoContas(Usuar, loc_cGrupo, "D", loc_cDesc, ;
                               loc_oCnt.txt_4c_Vendedor, loc_oCnt.txt_4c_DescricaoVend)
                MsgAviso("Acesso Negado...", "")
                loc_oCnt.txt_4c_Vendedor.Value      = ""
                loc_oCnt.txt_4c_DescricaoVend.Value = ""
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsv.ValidarDescricaoVend")
        ENDTRY

        THIS.AplicarRegrasDependencia()
    ENDPROC

    *==========================================================================
    * Usuario - Usuario.Get_Usuario.Valid do legado: CreateObject('fwbuscaext',
    * ..., 'SigCdUsu', 'CrUsuarios', 'usuarios', This.Value, 'Usuarios', .T.,
    * .F., [Not cAtivos='N']). Confere existencia/ativo via BO; sem match
    * exato, abre o picker canonico FormBuscaAuxiliar com o mesmo filtro.
    *==========================================================================
    PROCEDURE TxtUsuarioKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode != 13 AND par_nKeyCode != 9 AND par_nKeyCode != 115
            RETURN
        ENDIF

        LOCAL loc_oCnt, loc_cUsuario
        loc_oCnt     = THIS.cnt_4c_Usuario
        loc_cUsuario = ALLTRIM(loc_oCnt.txt_4c_Usuario.Value)

        IF !EMPTY(loc_cUsuario)
            IF !THIS.this_oBusinessObject.ExisteUsuarioAtivo(loc_cUsuario)
                THIS.AbrirBuscaUsuario()
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaUsuario - Picker FormBuscaAuxiliar em SigCdUsu, equivalente ao
    * fwbuscaext do legado (usuarios ativos, [Not cAtivos='N']).
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaUsuario()
        LOCAL loc_oCnt, loc_oBusca, loc_oErro

        TRY
            loc_oCnt = THIS.cnt_4c_Usuario

            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdUsu", "cursor_4c_BuscaUsuario", "usuarios", ;
                ALLTRIM(loc_oCnt.txt_4c_Usuario.Value), "Usu" + CHR(225) + "rios", ;
                .T., .T., "NOT cAtivos = 'N'")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("usuarios", "", "C" + CHR(243) + "digo")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaUsuario")
                    SELECT cursor_4c_BuscaUsuario
                    IF !EOF()
                        loc_oCnt.txt_4c_Usuario.Value = ALLTRIM(cursor_4c_BuscaUsuario.usuarios)
                    ENDIF
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaUsuario")
                USE IN cursor_4c_BuscaUsuario
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigIdIsv.AbrirBuscaUsuario")
        ENDTRY
    ENDPROC

    *==========================================================================
    * Op (numero manual da OS) - Cnt_Op.GetNop.Valid do legado:
    *   If This.Value > 0
    *       Select Numps From SigOpPic Where Numps = <valor>
    *       (falha de conexao -> "Favor Reinicializar o Processo!!!")
    *       (ja existe -> "Numero de Op ja existe. Favor Corrigir!!!")
    *   Endif
    * BO.ExisteNumeroOS ja implementa a consulta (Fase 2).
    *==========================================================================
    PROCEDURE TxtNumeroOSKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        LOCAL loc_oCnt, loc_nNumeroOS

        loc_oCnt     = THIS.cnt_4c_Op
        loc_nNumeroOS = loc_oCnt.txt_4c_NumeroOS.Value

        IF loc_nNumeroOS > 0
            IF THIS.this_oBusinessObject.ExisteNumeroOS(loc_nNumeroOS)
                MsgAviso("N" + CHR(250) + "mero de Op j" + CHR(225) + " existe. Favor Corrigir!!!", "")
                loc_oCnt.txt_4c_NumeroOS.Value = 0
                loc_oCnt.txt_4c_NumeroOS.SetFocus()
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * FASE 8/8 - CONSOLIDACAO: mapeamento Form <-> BO e estado da tela
    *
    * Este legado NAO tem Page2 de Dados, grade de Lista nem registro unico
    * para gravar (ver o comentario final de SigIdIsvBO.prg): os 17 controles
    * da tela sao FILTROS da geracao em lote. FormParaBO/BOParaForm existem
    * para que o criterio do processamento tenha FONTE UNICA - as properties
    * this_* do BO - em vez de ExecutarProcessamento reler os controles por
    * conta propria (mesmo criterio de fonte unica da regra de totais,
    * CLAUDE.md #17).
    *
    * PROTEGIDOS POR HERANCA: FormBase declara FormParaBO, BOParaForm e
    * LimparCampos como PROTECTED e, em VFP9, o PROTECTED da classe base
    * PREVALECE sobre o override sem modificador (CLAUDE.md regra #51) - por
    * isso os tres so sao chamados de DENTRO desta classe. HabilitarCampos,
    * AplicarRegrasDependencia e AjustarBotoesPorModo nao existem no FormBase
    * e ficam PUBLIC (sem PROTECTED) porque o harness de teste automatizado
    * chama AjustarBotoesPorModo de FORA da classe (CLAUDE.md regra #3).
    *==========================================================================

    *--------------------------------------------------------------------------
    * FormParaBO - transfere os 17 campos de filtro da tela para as properties
    * do SigIdIsvBO. Equivale ao bloco de leitura que abre o Processar.Click do
    * legado (dump linhas 1355-1368: _Dataei = Thisform.GetDataei.Value, ...),
    * que aqui passa a morar num lugar so.
    *
    * As datas vao por ConverterParaData (CLAUDE.md regra #16): o TextBox nasce
    * com .Value = {} (DATE) e a property do BO e' DATE - TTOD() direto
    * estouraria erro 11 com um DATE no lugar de um DATETIME.
    *
    * ALLTRIM nos campos de texto preserva a comparacao do legado: com
    * SET EXACT ON o VFP9 ignora brancos a direita, entao
    * <coluna char(N)> <> ALLTRIM(<filtro>) continua casando igual ao original.
    *--------------------------------------------------------------------------
    PROCEDURE FormParaBO()
        LOCAL loc_oBO, loc_oCntOpe, loc_oCntCta, loc_oCntRes, loc_oErro, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_oBO     = THIS.this_oBusinessObject
            loc_oCntOpe = THIS.cnt_4c_Operacao
            loc_oCntCta = THIS.cnt_4c_Conta
            loc_oCntRes = THIS.cnt_4c_Responsavel

            WITH loc_oBO
                *-- Flags de modo (Init legado: _PedEnCom / pGerTipo)
                .this_lEncomenda    = THIS.this_lEncomenda
                .this_lGerarPorTipo = THIS.this_lGerarPorTipo

                *-- Periodo de emissao (GetDataei / GetDataef)
                .this_dDataEmissaoIni  = ConverterParaData(THIS.txt_4c_DataEmissaoIni.Value)
                .this_dDataEmissaoFim  = ConverterParaData(THIS.txt_4c_DataEmissaoFim.Value)

                *-- Prazo de entrega (GetDatapi / GetDatapf)
                .this_dPrazoEntregaIni = ConverterParaData(THIS.txt_4c_PrazoEntregaIni.Value)
                .this_dPrazoEntregaFim = ConverterParaData(THIS.txt_4c_PrazoEntregaFim.Value)

                *-- Movimentacao (Operacao.Get_Operacao / Get_Operacaoi / Get_Operacaof)
                .this_cOperacao    = ALLTRIM(loc_oCntOpe.txt_4c_Operacao.Value)
                .this_nOperacaoIni = loc_oCntOpe.txt_4c_OperacaoIni.Value
                .this_nOperacaoFim = loc_oCntOpe.txt_4c_OperacaoFim.Value

                *-- Conta (Conta.Get_Grupo / Get_Conta / Get_dConta)
                .this_cGrupoConta     = ALLTRIM(loc_oCntCta.txt_4c_GrupoConta.Value)
                .this_cConta          = ALLTRIM(loc_oCntCta.txt_4c_Conta.Value)
                .this_cDescricaoConta = ALLTRIM(loc_oCntCta.txt_4c_DescricaoConta.Value)

                *-- Responsavel/Vendedor (Responsavel.Get_Grupo / Get_Conta / Get_dConta)
                .this_cGrupoVendedor = ALLTRIM(loc_oCntRes.txt_4c_GrupoVendedor.Value)
                .this_cVendedor      = ALLTRIM(loc_oCntRes.txt_4c_Vendedor.Value)
                .this_cDescricaoVend = ALLTRIM(loc_oCntRes.txt_4c_DescricaoVend.Value)

                *-- Usuario (Usuario.Get_Usuario)
                .this_cUsuario = ALLTRIM(THIS.cnt_4c_Usuario.txt_4c_Usuario.Value)

                *-- Tipo de O.S. (Container1.Get_TpGOp)
                .this_cTipoGeracaoOS = ALLTRIM(THIS.cnt_4c_Container1.txt_4c_TipoGeracaoOS.Value)

                *-- Numero manual da OS (Cnt_Op.GetNop)
                .this_nNumeroOS = THIS.cnt_4c_Op.txt_4c_NumeroOS.Value

                *-- Previsao de entrega das OS geradas (GetPrevisao)
                .this_dPrevisaoEntrega = ConverterParaData(THIS.txt_4c_Previsao.Value)
            ENDWITH

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro("Erro ao transferir os filtros da tela: " + loc_oErro.Message + ;
                    " [Ln:" + TRANSFORM(loc_oErro.LineNo) + "]", "FormSigIdIsv.FormParaBO")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - caminho inverso de FormParaBO: espelha nos 17 controles o
    * que estiver nas properties do BO. Usado pelo estado inicial da tela
    * (LimparCampos, chamado por CarregarDadosIniciais), que e' onde o legado
    * aplica os defaults do Init (dump linhas 1055-1062: Conta.Get_Grupo = '',
    * GetPrevisao = Date()+PrevProds, Usuario.Get_Usuario = '').
    *
    * Nenhum dos 17 campos e' somente-exibicao: os dois Get_dConta do legado
    * (descricao da conta e do vendedor) tambem sao digitaveis - sao o caminho
    * alternativo de busca POR DESCRICAO (Valid com fAcessoContas modo 'D') -
    * por isso entram nos DOIS sentidos do mapeamento.
    *--------------------------------------------------------------------------
    PROCEDURE BOParaForm()
        LOCAL loc_oBO, loc_oCntOpe, loc_oCntCta, loc_oCntRes, loc_oErro, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_oBO     = THIS.this_oBusinessObject
            loc_oCntOpe = THIS.cnt_4c_Operacao
            loc_oCntCta = THIS.cnt_4c_Conta
            loc_oCntRes = THIS.cnt_4c_Responsavel

            THIS.txt_4c_DataEmissaoIni.Value  = ConverterParaData(loc_oBO.this_dDataEmissaoIni)
            THIS.txt_4c_DataEmissaoFim.Value  = ConverterParaData(loc_oBO.this_dDataEmissaoFim)
            THIS.txt_4c_PrazoEntregaIni.Value = ConverterParaData(loc_oBO.this_dPrazoEntregaIni)
            THIS.txt_4c_PrazoEntregaFim.Value = ConverterParaData(loc_oBO.this_dPrazoEntregaFim)
            THIS.txt_4c_Previsao.Value        = ConverterParaData(loc_oBO.this_dPrevisaoEntrega)

            loc_oCntOpe.txt_4c_Operacao.Value    = loc_oBO.this_cOperacao
            loc_oCntOpe.txt_4c_OperacaoIni.Value = loc_oBO.this_nOperacaoIni
            loc_oCntOpe.txt_4c_OperacaoFim.Value = loc_oBO.this_nOperacaoFim

            loc_oCntCta.txt_4c_GrupoConta.Value     = loc_oBO.this_cGrupoConta
            loc_oCntCta.txt_4c_Conta.Value          = loc_oBO.this_cConta
            loc_oCntCta.txt_4c_DescricaoConta.Value = loc_oBO.this_cDescricaoConta

            loc_oCntRes.txt_4c_GrupoVendedor.Value = loc_oBO.this_cGrupoVendedor
            loc_oCntRes.txt_4c_Vendedor.Value      = loc_oBO.this_cVendedor
            loc_oCntRes.txt_4c_DescricaoVend.Value = loc_oBO.this_cDescricaoVend

            THIS.cnt_4c_Usuario.txt_4c_Usuario.Value          = loc_oBO.this_cUsuario
            THIS.cnt_4c_Container1.txt_4c_TipoGeracaoOS.Value = loc_oBO.this_cTipoGeracaoOS
            THIS.cnt_4c_Op.txt_4c_NumeroOS.Value              = loc_oBO.this_nNumeroOS

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro("Erro ao exibir os filtros na tela: " + loc_oErro.Message + ;
                    " [Ln:" + TRANSFORM(loc_oErro.LineNo) + "]", "FormSigIdIsv.BOParaForm")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - estado INICIAL dos filtros, exatamente o que o Init do
    * legado deixa na tela (dump linhas 1055-1062):
    *     Thisform.Conta.Get_Grupo.Value     = Space(10)
    *     Thisform.GetPrevisao.Value         = Date() + CrSigCdPam.PrevProds
    *     Thisform.Usuario.Get_Usuario.Value = Space(10)
    *     If Type('gcTpInstalas') = 'C' And gcTpInstalas = 'V'
    *         Thisform.Usuario.Get_Usuario.Value = Usuar
    *     Endif
    * Os demais campos nao recebem valor nenhum no legado - ficam com o default
    * do proprio controle (data vazia, numero zero, texto vazio), que e' o que
    * as properties do BO ja valem na criacao. Zera-las aqui garante que uma
    * segunda chamada devolva o MESMO estado da primeira.
    *
    * NAO existe botao "Limpar" neste legado - este metodo e' o estado inicial
    * da tela, chamado por CarregarDadosIniciais; nenhuma acao de tela foi
    * inventada para ele.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCampos()
        LOCAL loc_oBO

        loc_oBO = THIS.this_oBusinessObject

        WITH loc_oBO
            .this_dDataEmissaoIni  = {}
            .this_dDataEmissaoFim  = {}
            .this_dPrazoEntregaIni = {}
            .this_dPrazoEntregaFim = {}

            .this_cOperacao    = ""
            .this_nOperacaoIni = 0
            .this_nOperacaoFim = 0

            .this_cGrupoConta     = ""
            .this_cConta          = ""
            .this_cDescricaoConta = ""

            .this_cGrupoVendedor = ""
            .this_cVendedor      = ""
            .this_cDescricaoVend = ""

            .this_cUsuario       = ""
            .this_cTipoGeracaoOS = ""
            .this_nNumeroOS      = 0

            *-- Unico default nao-vazio do legado: Date() + SigCdPam.PrevProds
            .this_dPrevisaoEntrega = DATE() + .this_nDiasPrevisaoProducao

            *-- gcTpInstalas e' global exclusiva do legado (TYPE() = "U" nesta
            *-- arquitetura) - guard mantido por fidelidade, no-op aqui.
            IF TYPE("gcTpInstalas") = "C" AND gcTpInstalas = "V"
                .this_cUsuario = ALLTRIM(Usuar)
            ENDIF
        ENDWITH

        THIS.BOParaForm()
        THIS.AplicarRegrasDependencia()
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarRegrasDependencia - reproduz os quatro PROCEDURE When do legado,
    * que condicionam um campo ao conteudo de outro:
    *     Conta.Get_conta.When        -> Return !IsEmpty(Get_Grupo.Value)
    *     Conta.Get_dconta.When       -> Return !IsEmpty(Get_Grupo.Value) And IsEmpty(Get_Conta.Value)
    *     Responsavel.Get_conta.When  -> idem, no container Responsavel
    *     Responsavel.Get_dconta.When -> idem, no container Responsavel
    *
    * Sem isto o usuario preenche Conta sem Grupo e o filtro de
    * ExecutarProcessamento passa a comparar uma conta que o legado nunca
    * deixaria entrar - divergencia de RESULTADO, nao so de UX.
    *
    * Reproduzido por .ReadOnly, e NAO por .Enabled, por dois motivos:
    *   - visual: o When do legado nao acinzenta nada, apenas recusa o foco;
    *     ReadOnly mantem a caixa com a aparencia normal (PILAR 1), Enabled
    *     = .F. a acinzentaria;
    *   - seguranca: este metodo roda DENTRO do KeyPress do proprio campo
    *     (ValidarDescricaoConta preenche a Conta e com isso fecha a caixa de
    *     descricao, que e' quem tem o foco naquele instante) - ReadOnly nao
    *     mexe no foco, Enabled = .F. no controle focado forcaria o VFP a
    *     move-lo no meio do handler.
    * AddObject nao permite instalar o evento When de um controle da base
    * class TextBox, e BINDEVENT em "When" nao dispara de forma confiavel
    * (CLAUDE.md regra #3) - por isso a reproducao por propriedade.
    *
    * .Enabled fica reservado ao OUTRO eixo: HabilitarCampos, que trava a tela
    * inteira enquanto o lote roda (ali acinzentar e' o efeito desejado).
    *--------------------------------------------------------------------------
    PROCEDURE AplicarRegrasDependencia()
        LOCAL loc_lTemGrupo, loc_lTemConta

        *-- Conta
        loc_lTemGrupo = !EMPTY(THIS.cnt_4c_Conta.txt_4c_GrupoConta.Value)
        loc_lTemConta = !EMPTY(THIS.cnt_4c_Conta.txt_4c_Conta.Value)
        THIS.cnt_4c_Conta.txt_4c_Conta.ReadOnly          = !loc_lTemGrupo
        THIS.cnt_4c_Conta.txt_4c_DescricaoConta.ReadOnly = !(loc_lTemGrupo AND !loc_lTemConta)

        *-- Responsavel / Vendedor
        loc_lTemGrupo = !EMPTY(THIS.cnt_4c_Responsavel.txt_4c_GrupoVendedor.Value)
        loc_lTemConta = !EMPTY(THIS.cnt_4c_Responsavel.txt_4c_Vendedor.Value)
        THIS.cnt_4c_Responsavel.txt_4c_Vendedor.ReadOnly      = !loc_lTemGrupo
        THIS.cnt_4c_Responsavel.txt_4c_DescricaoVend.ReadOnly = !(loc_lTemGrupo AND !loc_lTemConta)
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - liga/desliga os 17 campos de filtro em bloco. Usado
    * por BtnProcessarClick para travar a tela enquanto a geracao em lote roda
    * (a cascata de SQLEXEC leva minutos e exibe fwprogressbar) e destrava-la
    * no retorno, inclusive quando ExecutarProcessamento aborta por falha de
    * conexao - por isso o par trava/destrava mora no CHAMADOR, nunca dentro do
    * metodo que tem RETURN antecipado (CLAUDE.md regra #40: quem desabilita
    * tem de reabilitar no funil de volta).
    *
    * Ao REABILITAR respeita as duas regras estruturais do legado, em vez de
    * ligar tudo as cegas:
    *   - Container1 (Tipo de O.S.) so quando this_lGerarPorTipo (Init legado:
    *     "If pGerTipo / ThisForm.Container1.Enabled = .t. / Endif");
    *   - as dependencias Grupo -> Conta -> Descricao, via
    *     AplicarRegrasDependencia.
    * A visibilidade de Cnt_Op (SigCdPam.GlobAutos = 2) nao e' tocada aqui:
    * e' Visible, nao Enabled, e quem a define e' CarregarDadosIniciais.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHab

        loc_lHab = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .T.)

        THIS.txt_4c_DataEmissaoIni.Enabled  = loc_lHab
        THIS.txt_4c_DataEmissaoFim.Enabled  = loc_lHab
        THIS.txt_4c_PrazoEntregaIni.Enabled = loc_lHab
        THIS.txt_4c_PrazoEntregaFim.Enabled = loc_lHab
        THIS.txt_4c_Previsao.Enabled        = loc_lHab

        *-- Caminho explicito em vez de WITH do container: dentro de um WITH o
        *-- acesso .filho.Prop depende do escopo que o bloco sequestra, e este
        *-- metodo e' chamado de dentro do Click do Processar (CLAUDE.md #33).
        THIS.cnt_4c_Operacao.txt_4c_Operacao.Enabled    = loc_lHab
        THIS.cnt_4c_Operacao.txt_4c_OperacaoIni.Enabled = loc_lHab
        THIS.cnt_4c_Operacao.txt_4c_OperacaoFim.Enabled = loc_lHab

        THIS.cnt_4c_Conta.txt_4c_GrupoConta.Enabled     = loc_lHab
        THIS.cnt_4c_Conta.txt_4c_Conta.Enabled          = loc_lHab
        THIS.cnt_4c_Conta.txt_4c_DescricaoConta.Enabled = loc_lHab

        THIS.cnt_4c_Responsavel.txt_4c_GrupoVendedor.Enabled = loc_lHab
        THIS.cnt_4c_Responsavel.txt_4c_Vendedor.Enabled      = loc_lHab
        THIS.cnt_4c_Responsavel.txt_4c_DescricaoVend.Enabled = loc_lHab

        THIS.cnt_4c_Usuario.txt_4c_Usuario.Enabled = loc_lHab
        THIS.cnt_4c_Op.txt_4c_NumeroOS.Enabled     = loc_lHab

        *-- Tipo de O.S.: so existe no modo "por Tipo" (Init legado)
        THIS.cnt_4c_Container1.Enabled = (loc_lHab AND THIS.this_lGerarPorTipo)

        IF loc_lHab
            THIS.AplicarRegrasDependencia()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - estado dos dois unicos botoes do SCX conforme
    * THIS.this_cModoAtual:
    *   "PROCESSANDO"  -> Processar desabilitado (evita reentrancia por duplo
    *                     clique na cascata de SQLEXEC, que leva minutos)
    *   qualquer outro -> Processar habilitado
    * Encerrar fica SEMPRE habilitado: com ControlBox = .F. e Closable = .F.
    * ele e' a UNICA saida da tela - desabilita-lo prenderia o usuario.
    *
    * cmd_4c_Processar tem Caption ("\<Processar") e DisabledPicture definida,
    * entao continua desenhando o icone enquanto desabilitado - o problema de
    * botao icone-only sem icone em Enabled = .F. nao se aplica aqui.
    *
    * PUBLIC de proposito: o harness de teste chama este metodo de FORA da
    * classe depois de atribuir this_cModoAtual (CLAUDE.md regra #3), por isso
    * qualquer valor de modo tem de ser tolerado - e' o que o teste "diferente
    * de PROCESSANDO" garante.
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_lProcessando

        loc_lProcessando = (UPPER(ALLTRIM(THIS.this_cModoAtual)) == "PROCESSANDO")

        THIS.cmd_4c_Processar.Enabled = !loc_lProcessando
        THIS.cmd_4c_Encerrar.Enabled  = .T.
    ENDPROC

ENDDEFINE
