*====================================================================
* FormSIGMDVLR.prg
*
* Formulario OPERACIONAL: Muda Valor
* Form legado de origem: SIGMDSTS (SIGMDVLR.SCX)
* Herda de: FormBase
*
* Dialogo modal pequeno, SEM PageFrame (o legado nao tem nenhum - raiz
* Class: form generico com os campos direto no form): usuario informa
* Empresa + Operacao + Numero da movimentacao, confere o Valor Antigo
* carregado (btnCarregar) e digita o Valor Novo + Motivo; o botao
* Processar atualiza SigMvCab/SigMvItp/SigMvPar e grava o log do ajuste
* em SigMdVlr via SIGMDVLRBO.Inserir().
*
* FASE 6/8 - Estrutura, cabecalho, botoes, TODOS os campos (bloco
* Movimentacao da Fase 5 + bloco Antigo/Novo/Motivo) e os LOOKUPS dos
* dois campos que o legado valida no Valid:
*   SIGMDSTS.getEmps.Valid  -> =fAcessoEmpresa(Usuar, 'C', This.Value, This)
*   SIGMDSTS.getDopes.Valid -> =fAcessoMovmto(Usuar, This.Value, This)
* Nenhuma das duas funcoes globais do framework Fortyus foi portada: a
* substituicao canonica eh consulta exata na tabela mestre + picker
* FormBuscaAuxiliar sobre o MESMO universo filtrado por acesso que o
* sigacess.PRG monta - ver AbrirLookupEmps/AbrirLookupDopes e os
* metodos ObterFiltroAcesso*. Vao junto os dois InteractiveChange do
* dump, que limpam os campos dependentes.
*
* FASE 7/8 - Os Click dos tres botoes do legado:
*   cntBotoes.btnConfirmar -> BtnProcessarClick  (grava a alteracao)
*   cntBotoes.btnSair      -> BtnCancelarClick   (ThisForm.Release)
*   btnCarregar            -> BtnCarregarClick   (traz o Valor Antigo)
* Nao ha verbos CRUD (Incluir/Alterar/Visualizar/Excluir) neste form: eh
* um dialogo de acao unica (ajustar o valor de UMA movimentacao ja
* localizada), sem lista e sem Page1/Page2 - os tres handlers acima sao
* os "eventos principais dos botoes" desta tela.
*
* FASE 8/8 - Consolidacao final: o trecho do Init legado que roda ANTES
* do .getEmps.SetFocus (resets de getEmps/getDopes/getNumes/getVlrAnt/
* getVlrNew, default do ComboBox de Motivo e a carga de
* SigCdPam.opconsljs em getDopes) virou CarregarValorPadraoOperacao(),
* chamado no fim de InicializarForm(). O .getEmps.SetFocus final foi
* para PROCEDURE Activate() (via PosicionarFocoInicial(), com trava de
* uma unica execucao) - no Init o form ainda nao esta visivel e SetFocus
* em controle invisivel falha. Nao ha FormParaBO/BOParaForm/
* HabilitarCampos/LimparCampos/CarregarLista/AjustarBotoesPorModo neste
* form: esses metodos sao do padrao CRUD (frmcadastro - Page1 Lista +
* Page2 Dados) e este eh um dialogo OPERACIONAL de acao unica, sem lista
* e sem modos de edicao.
*====================================================================

DEFINE CLASS FormSIGMDVLR AS FormBase

    *-- Propriedades visuais (pixel-perfect do SCX original - PILAR 1)
    Width        = 718
    Height       = 218
    AutoCenter   = .T.
    Caption      = "Muda Valor"
    ShowWindow   = 1
    WindowType   = 1
    ControlBox   = .F.
    Closable     = .F.
    MaxButton    = .F.
    MinButton    = .F.
    TitleBar     = 0
    ClipControls = .F.
    Themes       = .F.
    BorderStyle  = 2
    DataSession  = 1

    *-- Guardas de REENTRANCIA dos lookups: o FormBuscaAuxiliar eh MODAL, o
    *-- Show() tira e devolve o foco e com isso redispara o proprio LostFocus
    *-- que abriu o picker - sem a flag, dois dialogos empilhados (regra #37/
    *-- #47). Uma por campo, para o picker de um nao bloquear o do outro.
    this_lEmLookupEmps  = .F.
    this_lEmLookupDopes = .F.

    *-- Guardas de "valor nao mudou": LostFocus dispara SEMPRE que o campo
    *-- perde o foco, enquanto o Valid do legado so roda quando o conteudo
    *-- mudou. Sem isso, sair de um campo ja conferido reconsultaria o banco
    *-- (e reabriria o picker) a cada passagem.
    this_cUltimoEmpsValidado  = ""
    this_cUltimoDopesValidado = ""

    *-- Trava de uma unica execucao do foco inicial (ver PROCEDURE Activate):
    *-- o legado faz .getEmps.SetFocus UMA vez, na abertura.
    this_lFocoInicialAplicado = .F.

    *====================================================================
    * Init - APENAS DODEFAULT (FormBase.Init chama InicializarForm)
    *====================================================================
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *====================================================================
    * InicializarForm - Cria o Business Object e monta a interface
    *====================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SIGMDVLRBO")

            IF VARTYPE(THIS.this_oBusinessObject) <> "O"
                MsgErro("Erro ao criar SIGMDVLRBO. VARTYPE retornou: " + ;
                    VARTYPE(THIS.this_oBusinessObject), "FormSIGMDVLR.InicializarForm")
            ELSE
                THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"

                *-- Construcao da interface, na ordem do dump legado: faixa
                *-- do cabecalho, molduras + campos, CommandGroup de acao.
                THIS.ConfigurarCabecalho()
                THIS.ConfigurarCampos()
                THIS.ConfigurarBotoes()

                *-- Lookups e eventos de campo: DEPOIS de todos os AddObject,
                *-- senao o BINDEVENT nao encontra o controle
                THIS.ConfigurarEventos()
                THIS.AplicarOrdemTabulacao()

                *-- Resets de estado inicial + carga da operacao padrao
                *-- (SigCdPam.opconsljs) - equivalente ao trecho do Init
                *-- legado que roda ANTES do .getEmps.SetFocus
                THIS.CarregarValorPadraoOperacao()

                THIS.TornarControlesVisiveis(THIS)

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em FormSIGMDVLR.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ConfigurarCabecalho - Faixa cinza do topo com o titulo do form
    *
    * Mapeamento (tasks\task858\mapeamento.json):
    *   SIGMDSTS.cntSombra            -> cnt_4c_Sombra
    *   SIGMDSTS.cntSombra.lblSombra  -> lbl_4c_LblSombra
    *   SIGMDSTS.cntSombra.lblTitulo  -> lbl_4c_LblTitulo
    *
    * Width=800 do container eh maior que o Width=718 do form - valor
    * transcrito literal do dump (SECAO 2 do SIGMDVLR_form_codigo_fonte.txt);
    * o excedente fica fora da area visivel do form, igual ao legado.
    *====================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho()
        LOCAL loc_oCnt

        THIS.AddObject("cnt_4c_Sombra", "Container")
        loc_oCnt = THIS.cnt_4c_Sombra
        WITH loc_oCnt
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BorderWidth = 0
            .BackColor   = RGB(100, 100, 100)
            .Visible     = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_LblSombra", "Label")
        WITH loc_oCnt.lbl_4c_LblSombra
            .FontBold      = .T.
            .FontName      = "Tahoma"
            .FontSize      = 18
            .FontUnderline = .F.
            .WordWrap      = .T.
            .Alignment     = 0
            .BackStyle     = 0
            .AutoSize      = .F.
            .Caption       = THIS.Caption
            .Height        = 40
            .Left          = 10
            .Top           = 18
            .Width         = 769
            .ForeColor     = RGB(0, 0, 0)
            .Visible       = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_LblTitulo", "Label")
        WITH loc_oCnt.lbl_4c_LblTitulo
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 18
            .WordWrap  = .T.
            .Alignment = 0
            .BackStyle = 0
            .AutoSize  = .F.
            .Caption   = THIS.Caption
            .Height    = 46
            .Left      = 10
            .Top       = 17
            .Width     = 769
            .ForeColor = RGB(255, 255, 255)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *====================================================================
    * ConfigurarCampos - Molduras (Shape) + campos da area de dados
    *
    * Mapeamento (tasks\task858\mapeamento.json):
    *   SIGMDSTS.Shape1 .. Shape5 -> shp_4c_Shape1 .. shp_4c_Shape5
    *   SIGMDSTS.Say1             -> lbl_4c_Say1   (ver COLISAO abaixo)
    *   SIGMDSTS.getEmps          -> txt_4c_Emps
    *   SIGMDSTS.getDopes         -> txt_4c_Dopes
    *   SIGMDSTS.getNumes         -> txt_4c_Numes
    *   SIGMDSTS.btnCarregar      -> cmd_4c_BtnCarregar
    *   SIGMDSTS.Label1           -> lbl_4c_Label1  ("Antigo")
    *   SIGMDSTS.Label2           -> lbl_4c_Label2  ("Novo")
    *   SIGMDSTS.Label3           -> lbl_4c_Label3  ("Valor :" esquerda)
    *   SIGMDSTS.getVlrAnt        -> txt_4c_VlrAnt
    *   SIGMDSTS.Label5           -> lbl_4c_Label5  ("Valor :" direita)
    *   SIGMDSTS.getVlrNew        -> txt_4c_VlrNew
    *   SIGMDSTS.Label4           -> lbl_4c_Label4  ("Motivo :")
    *   SIGMDSTS.cmbMotivos       -> cbo_4c_CmbMotivos
    *
    * COLISAO no mapeamento gerado: SIGMDSTS.Say1 e SIGMDSTS.Label1
    * apontavam os DOIS para "lbl_4c_Label1". Dois AddObject com o MESMO
    * nome no MESMO pai estouram "Object is already defined" e matam o
    * Init, entao o Say1 (classe say) recebe aqui o nome lbl_4c_Say1 e o
    * Label1 fica com lbl_4c_Label1 (ambos corrigidos no mapeamento.json).
    *
    * ORDEM: as molduras (Shape) vem PRIMEIRO, como no dump - sao
    * retangulos de contorno e precisam ficar ATRAS dos campos, e
    * AddObject empilha o ultimo objeto por cima.
    *
    * ZOrderSet do dump NAO eh transcrito: eh bookkeeping do Form
    * Designer, nao existe em runtime em classe nenhuma e atribui-la
    * derruba o Init (regra #33). O equivalente em runtime eh o METODO
    * ZOrder(), que o legado nao chama.
    *
    * TabIndex NAO vai inline em nenhum controle. Os literais do SCX
    * (getEmps=10, getDopes=12, getNumes=14, btnCarregar=15, Say1=5)
    * EXCEDEM a contagem de irmaos com TabIndex existentes no instante
    * em que cada objeto nasce, e o VFP CLAMPA no load - transcrever o
    * literal seria fiel ao arquivo e INFIEL a tela. Medido no VFP9 em
    * 2026-12-09 (automation\medir_tabindex_858.prg) simulando o load na
    * ordem dos registros do SCX, a ordem EFETIVA do legado eh:
    *
    *    1 cntSombra     6 Say1        11 getDopes   (Enabled = .F.)
    *    2 getVlrNew     7 Label1      12 Label5
    *    3 cntBotoes     8 Label4      13 getVlrAnt  (When -> .F.)
    *    4 getNumes      9 Label2      14 btnCarregar
    *    5 getEmps      10 Label3      15 cmbMotivos
    *
    * Focalizaveis (Label nao tem TabStop - medido .F.): getVlrNew ->
    * botoes -> getNumes -> getEmps -> getDopes -> getVlrAnt ->
    * btnCarregar -> cmbMotivos. Como o VFP so aceita a sequencia num
    * passe ASCENDENTE depois de TODOS os AddObject, ela eh aplicada em
    * AplicarOrdemTabulacao(), no passo que fecha o conjunto de
    * controles. O foco inicial do legado nao sai dessa ordem: o Init
    * faz .getEmps.SetFocus explicito.
    *====================================================================
    PROTECTED PROCEDURE ConfigurarCampos()

        *----------------------------------------------------------------
        * Molduras - transcricao literal da SECAO 2 do dump.
        * Shape NAO tem ForeColor (regra #33): a cor da linha eh
        * BorderColor e a do interior eh FillColor, e o legado nao
        * declara nenhuma das duas - ficam no default da base class.
        *----------------------------------------------------------------

        *-- Shape5: moldura do bloco "Motivo"
        THIS.AddObject("shp_4c_Shape5", "Shape")
        WITH THIS.shp_4c_Shape5
            .Top         = 182
            .Left        = 24
            .Height      = 31
            .Width       = 399
            .BackStyle   = 0
            .FillStyle   = 1
            .ColorScheme = 1
            .Visible     = .T.
        ENDWITH

        *-- Shape2: moldura externa do bloco "Antigo / Novo"
        THIS.AddObject("shp_4c_Shape2", "Shape")
        WITH THIS.shp_4c_Shape2
            .Top         = 117
            .Left        = 24
            .Height      = 62
            .Width       = 399
            .BackStyle   = 0
            .FillStyle   = 1
            .ColorScheme = 1
            .Visible     = .T.
        ENDWITH

        *-- Shape4: divisoria vertical do bloco (metade esquerda, "Antigo")
        THIS.AddObject("shp_4c_Shape4", "Shape")
        WITH THIS.shp_4c_Shape4
            .Top         = 117
            .Left        = 24
            .Height      = 62
            .Width       = 197
            .BackStyle   = 0
            .FillStyle   = 1
            .ColorScheme = 1
            .Visible     = .T.
        ENDWITH

        *-- Shape3: faixa dos titulos "Antigo" / "Novo"
        THIS.AddObject("shp_4c_Shape3", "Shape")
        WITH THIS.shp_4c_Shape3
            .Top         = 117
            .Left        = 24
            .Height      = 24
            .Width       = 399
            .BackStyle   = 0
            .FillStyle   = 1
            .ColorScheme = 1
            .Visible     = .T.
        ENDWITH

        *-- Shape1: moldura do bloco "Movimentacao"
        THIS.AddObject("shp_4c_Shape1", "Shape")
        WITH THIS.shp_4c_Shape1
            .Top         = 84
            .Left        = 24
            .Height      = 31
            .Width       = 399
            .BackStyle   = 0
            .FillStyle   = 1
            .ColorScheme = 1
            .Visible     = .T.
        ENDWITH

        *----------------------------------------------------------------
        * Bloco "Movimentacao": rotulo + Empresa + Operacao + Numero +
        * botao de carga do valor atual.
        *
        * O rotulo eh criado ANTES dos campos: a caixa do Label eh
        * transparente (BackStyle = 0) mas continua capturando clique, e
        * quem nasce depois desenha e recebe o clique por cima (regra
        * #23). Aqui nem chega a disputar - o texto termina em 105 e o
        * primeiro campo comeca em 123.
        *----------------------------------------------------------------

        *-- Say1 "Movimentacao :" (classe say: AutoSize = .T.,
        *-- Alignment = 0, BackStyle = 0, Tahoma 8, ForeColor 90,90,90).
        *-- AutoSize = .T. eh no-op em Label criado por AddObject (a
        *-- Width fica nos 100 do default) e, com WordWrap, DESCARTA a
        *-- Height - por isso AutoSize = .F. com Width/Height explicitas
        *-- (regra #23). O SCX nao declara Width/Height para este Say, e
        *-- a Width = 27 da classe eh o placeholder do caption "Label":
        *-- medido no VFP9, "Movimenta" + CHR(231) + CHR(227) + "o :" em
        *-- Tahoma 8 ocupa 76 x 13 px, logo Width = 80 cabe o texto e
        *-- para 14 px antes de txt_4c_Emps (Left = 123).
        THIS.AddObject("lbl_4c_Say1", "Label")
        WITH THIS.lbl_4c_Say1
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .WordWrap  = .F.
            .Caption   = "Movimenta" + CHR(231) + CHR(227) + "o :"
            .Top       = 92
            .Left      = 29
            .Width     = 80
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- getEmps: codigo da empresa (SigMvCab.emps char(3)).
        *-- Classe fwget: Tahoma 8, Height 23, DisabledForeColor 0,0,0,
        *-- Themes .F. - transcritas aqui porque o migrado nao herda do
        *-- VCX. Format "K!" forca MAIUSCULA e seleciona o conteudo ao
        *-- entrar (regra #49); MaxLength = 3 vem da LARGURA DA COLUNA no
        *-- schema, nunca do Width em pixels (regra #19).
        THIS.AddObject("txt_4c_Emps", "TextBox")
        WITH THIS.txt_4c_Emps
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Value             = ""
            .Format            = "K!"
            .MaxLength         = 3
            .Top               = 88
            .Left              = 123
            .Height            = 23
            .Width             = 38
            .SpecialEffect     = 1
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        *-- getDopes: operacao (SigMvCab.dopes char(20)).
        *-- Enabled = .F. eh DECLARADO no SCX - o campo eh preenchido pelo
        *-- Init a partir de SigCdPam.opconsljs e o usuario nao digita
        *-- nele. DisabledBackColor = 255,255,255 (branco) tambem vem do
        *-- SCX e sobrepoe o 192,192,192 da classe fwget: desabilitado,
        *-- mas com cara de campo normal, como no legado.
        THIS.AddObject("txt_4c_Dopes", "TextBox")
        WITH THIS.txt_4c_Dopes
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Value             = ""
            .Format            = "K!"
            .MaxLength         = 20
            .Top               = 88
            .Left              = 163
            .Height            = 23
            .Width             = 157
            .SpecialEffect     = 1
            .Enabled           = .F.
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        *-- getNumes: numero da movimentacao (SigMvCab.numes numeric(6,0)).
        *-- Value = 0 (NUMERICO - o legado faz .getNumes.Value = 0 no
        *-- Init); InputMask "999999" so aceita digito, coerente com a
        *-- coluna numerica, e MaxLength = 6 bate com numeric(6,0).
        *-- Alignment = 3 (direita) vem do SCX.
        THIS.AddObject("txt_4c_Numes", "TextBox")
        WITH THIS.txt_4c_Numes
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Value             = 0
            .Format            = "K"
            .InputMask         = "999999"
            .MaxLength         = 6
            .Alignment         = 3
            .Top               = 88
            .Left              = 323
            .Height            = 23
            .Width             = 59
            .SpecialEffect     = 1
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        *-- btnCarregar "...": le SigMvCab.valos da movimentacao informada
        *-- e joga em getVlrAnt. Classe fwbtnp (botao pequeno): Comic Sans
        *-- MS 8 bold italic, WordWrap, MousePointer 15, ForeColor
        *-- 90,90,90, BackColor branco, Themes .F.
        *-- SEM .Picture: nem o SCX nem a classe fwbtnp declaram um, e
        *-- inventar nome de icone eh justamente o que a regra #25 proibe
        *-- (arquivo inexistente nao desenha e NAO da erro). Por isso
        *-- tambem fica Themes = .F. - o par Themes = .T. +
        *-- DisabledPicture so se aplica a botao COM Picture.
        THIS.AddObject("cmd_4c_BtnCarregar", "CommandButton")
        WITH THIS.cmd_4c_BtnCarregar
            .Caption      = "..."
            .FontName     = "Comic Sans MS"
            .FontSize     = 8
            .FontBold     = .T.
            .FontItalic   = .T.
            .WordWrap     = .T.
            .Top          = 87
            .Left         = 385
            .Height       = 24
            .Width        = 34
            .MousePointer = 15
            .ForeColor    = RGB(90, 90, 90)
            .BackColor    = RGB(255, 255, 255)
            .Themes       = .F.
            .Visible      = .T.
        ENDWITH

        *----------------------------------------------------------------
        * Bloco "Antigo / Novo" + "Motivo": titulos, campos de valor e
        * o ComboBox de motivo.
        *
        * Label1/Label2/Label3/Label4/Label5 sao label comuns (BaseClass
        * label) mas DECLARAM Width/Height no dump - diferente do
        * lbl_4c_Say1 acima (classe say pura, sem Width/Height
        * declarados, onde a largura foi estimada). AutoSize = .T. do
        * dump eh no-op em Label criado por AddObject (regra #23), por
        * isso aqui tambem .AutoSize = .F. com o Width/Height literais
        * do SCX, no lugar do AutoSize.
        *----------------------------------------------------------------

        *-- Label1 "Antigo" (titulo do bloco esquerdo)
        THIS.AddObject("lbl_4c_Label1", "Label")
        WITH THIS.lbl_4c_Label1
            .FontName  = "Tahoma"
            .FontSize  = 10
            .FontBold  = .T.
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Antigo"
            .Top       = 121
            .Left      = 90
            .Width     = 45
            .Height    = 18
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- Label2 "Novo" (titulo do bloco direito)
        THIS.AddObject("lbl_4c_Label2", "Label")
        WITH THIS.lbl_4c_Label2
            .FontName  = "Tahoma"
            .FontSize  = 10
            .FontBold  = .T.
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Novo"
            .Top       = 121
            .Left      = 288
            .Width     = 34
            .Height    = 18
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- Label3 "Valor :" (bloco esquerdo, Antigo)
        THIS.AddObject("lbl_4c_Label3", "Label")
        WITH THIS.lbl_4c_Label3
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Valor :"
            .Top       = 149
            .Left      = 53
            .Width     = 33
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- getVlrAnt: valor ATUAL da movimentacao, so-leitura (carregado
        *-- por cmd_4c_BtnCarregar.Click, ver Fase 7/8). Classe plain
        *-- "textbox" no legado - NAO fwget (sem ClassLoc no dump) - por
        *-- isso, ao contrario de txt_4c_Emps/Dopes/Numes, NAO leva
        *-- Themes/DisabledBackColor da classe fwget.
        *--
        *-- O legado declara PROCEDURE When / Return .F. neste campo: o
        *-- usuario nunca entra nele, nem por Tab nem por clique - so o
        *-- botao "..." escreve o valor. BINDEVENT em evento que RETORNA
        *-- valor (When/Valid) nao tem uso comprovado neste projeto (a
        *-- familia "Valid" em TextBox e documentada como NAO confiavel
        *-- via BINDEVENT), entao o equivalente aqui eh .ReadOnly = .T.
        *-- (bloqueia digitacao) + .TabStop = .F. (tira do ciclo de Tab) -
        *-- mesmo efeito observavel, sem depender de BINDEVENT em When.
        THIS.AddObject("txt_4c_VlrAnt", "TextBox")
        WITH THIS.txt_4c_VlrAnt
            .FontName      = "Verdana"
            .FontSize      = 8
            .Alignment     = 3
            .Value         = 0
            .InputMask     = "999,999,999.99"
            .Top           = 146
            .Left          = 96
            .Height        = 21
            .Width         = 108
            .SpecialEffect = 1
            .ReadOnly      = .T.
            .TabStop       = .F.
            .Visible       = .T.
        ENDWITH

        *-- Label5 "Valor :" (bloco direito, Novo)
        THIS.AddObject("lbl_4c_Label5", "Label")
        WITH THIS.lbl_4c_Label5
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Valor :"
            .Top       = 149
            .Left      = 249
            .Width     = 33
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- getVlrNew: valor NOVO, digitado pelo usuario. Tambem classe
        *-- plain textbox no legado - mesmo motivo do txt_4c_VlrAnt acima
        *-- para nao levar Themes/DisabledBackColor. O dump declara
        *-- MaxLength = 3 para este campo, incompativel com o proprio
        *-- InputMask (15 posicoes) - artefato do SCX legado (campo
        *-- copiado de outro menor) que travaria a digitacao em 3
        *-- caracteres; NAO transcrito por tornar o campo inutilizavel,
        *-- divergindo do proprio comportamento pretendido pelo legado.
        THIS.AddObject("txt_4c_VlrNew", "TextBox")
        WITH THIS.txt_4c_VlrNew
            .FontName      = "Verdana"
            .FontSize      = 8
            .Alignment     = 3
            .Value         = 0
            .InputMask     = "999,999,999.99"
            .Top           = 146
            .Left          = 292
            .Height        = 21
            .Width         = 104
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *-- Label4 "Motivo :"
        THIS.AddObject("lbl_4c_Label4", "Label")
        WITH THIS.lbl_4c_Label4
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Motivo :"
            .Top       = 188
            .Left      = 46
            .Width     = 41
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- cmbMotivos: lista fixa de motivos. RowSourceType = 1
        *-- ("Value") faz do RowSource uma lista literal separada por
        *-- virgula - TRANSCRITA do dump, nunca inventada. Style = 2
        *-- (Dropdown List): o usuario so escolhe, nao digita texto
        *-- livre.
        *--
        *-- O legado atribui .Value = [OR" + CHR(199) + "AMENTO] no
        *-- Init, como reset de estado inicial - essa atribuicao NAO eh
        *-- propriedade estatica do SCX (nao aparece na SECAO 2 do
        *-- dump), entao fica para o metodo que replicar o Init/
        *-- LimparCampos do legado (Fase 7/8), junto com os demais
        *-- resets (.getEmps.Value = [] etc.) que tambem vem de la.
        THIS.AddObject("cbo_4c_CmbMotivos", "ComboBox")
        WITH THIS.cbo_4c_CmbMotivos
            .FontName      = "Verdana"
            .FontSize      = 8
            .RowSourceType = 1
            .RowSource     = "OR" + CHR(199) + "AMENTO,DESC. FUNCIONARIO,RETORNO,GARANTIA,DESISTENCIA"
            .Style         = 2
            .Top           = 185
            .Left          = 96
            .Height        = 24
            .Width         = 216
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *====================================================================
    * ConfigurarBotoes - CommandGroup Cancelar/Processar (obj_4c_CntBotoes,
    * ButtonCount=2) - pixel-perfect do SCX original (SECAO 2 do dump:
    * SIGMDSTS.cntBotoes + Command1/Command2).
    *
    * Grupo nativo CommandGroup NAO tem ForeColor (regra #33 do CLAUDE.md) -
    * a cor fica nos BOTOES (ButtonsForeColor), igual ao legado.
    *
    * Buttons(1) = Processar (Command2 do dump, Left=5) e Buttons(2) =
    * Cancelar (Command1 do dump, Left=80) - a ORDEM dos botoes no dump
    * eh essa (Processar a esquerda, Cancelar a direita), nao a ordem dos
    * registros Command1/Command2.
    *
    * Os Click (BtnProcessarClick/BtnCancelarClick) sao ligados na Fase
    * 7/8, junto com as validacoes dos demais campos.
    *====================================================================
    PROTECTED PROCEDURE ConfigurarBotoes()
        LOCAL loc_oGrp

        THIS.AddObject("obj_4c_CntBotoes", "CommandGroup")
        loc_oGrp = THIS.obj_4c_CntBotoes
        WITH loc_oGrp
            .ButtonCount   = 2
            .AutoSize      = .T.
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .BorderColor   = RGB(136, 189, 188)
            .Themes        = .F.
            .Top           = -2
            .Left          = 562
            .Width         = 160
            .Height        = 85
            *-- TabIndex NAO vai aqui - ver AplicarOrdemTabulacao().
            .Visible       = .T.
        ENDWITH

        *-- Buttons(1) = Processar (Command2 do dump)
        WITH loc_oGrp.Buttons(1)
            .Top          = 5
            .Left         = 5
            .Height       = 75
            .Width        = 75
            .FontBold     = .T.
            .FontItalic   = .T.
            .FontName     = "Comic Sans MS"
            .FontSize     = 8
            .WordWrap     = .T.
            .Picture      = gc_4c_CaminhoIcones + "geral_configuracao_60.jpg"
            .Caption      = "\<Processar"
            .MousePointer = 15
            .TabIndex     = 1
            .ToolTipText  = "Confirmar a Sele" + CHR(231) + CHR(227) + "o"
            .ForeColor    = RGB(90, 90, 90)
            .BackColor    = RGB(255, 255, 255)
            .Themes       = .F.
        ENDWITH

        *-- Buttons(2) = Cancelar (Command1 do dump)
        WITH loc_oGrp.Buttons(2)
            .Top           = 5
            .Left          = 80
            .Height        = 75
            .Width         = 75
            .FontBold      = .T.
            .FontItalic    = .T.
            .FontName      = "Comic Sans MS"
            .FontSize      = 8
            .WordWrap      = .T.
            .Picture       = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .Cancel        = .T.
            .Caption       = "\<Cancelar"
            .MousePointer  = 15
            .TabIndex      = 2
            .ToolTipText   = "[Esc] Encerrar"
            .SpecialEffect = 0
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
        ENDWITH
    ENDPROC

    *====================================================================
    * AplicarOrdemTabulacao - Define o TabIndex final dos controles de
    * nivel FORM (o CommandGroup tem escopo PROPRIO para os Buttons(N)
    * dele - Processar/Cancelar ja saem corretos de ConfigurarBotoes()
    * e nao sao tocados aqui).
    *
    * Os TabIndex literais do dump (SECAO 2) tem DUPLICATAS (Label5 e
    * getEmps = 10; getDopes e getVlrAnt = 12; Label3 e Label4 = 8) -
    * nao sobreviveram a alguma edicao do form no Form Designer legado.
    * O VFP9 CLAMPA/reordena essas colisoes no load; o resultado
    * EFETIVO (medido em automation\medir_tabindex_858.prg simulando a
    * ordem de criacao dos registros do SCX) eh a sequencia abaixo.
    * Reproduzir os literais brutos aqui daria uma ordem ARBITRARIA
    * diferente da do legado - por isso nenhum AddObject acima seta
    * .TabIndex inline, e a ordem final sai so deste metodo, chamado
    * por ultimo em InicializarForm() (regra: so apos TODOS os
    * AddObject o VFP aceita a sequencia num passe ascendente).
    *
    * Focalizaveis de fato (Label nao tem TabStop): getVlrNew -> botoes
    * (Processar/Cancelar) -> getNumes -> getEmps -> getVlrAnt eh
    * SALTADO (.ReadOnly = .T. + .TabStop = .F., equivalente ao
    * When -> .F. do legado) -> btnCarregar -> cmbMotivos. getDopes
    * tambem eh saltado (.Enabled = .F.).
    *====================================================================
    PROTECTED PROCEDURE AplicarOrdemTabulacao()
        THIS.cnt_4c_Sombra.TabIndex      = 1
        THIS.txt_4c_VlrNew.TabIndex      = 2
        THIS.obj_4c_CntBotoes.TabIndex   = 3
        THIS.txt_4c_Numes.TabIndex       = 4
        THIS.txt_4c_Emps.TabIndex        = 5
        THIS.lbl_4c_Say1.TabIndex        = 6
        THIS.lbl_4c_Label1.TabIndex      = 7
        THIS.lbl_4c_Label4.TabIndex      = 8
        THIS.lbl_4c_Label2.TabIndex      = 9
        THIS.lbl_4c_Label3.TabIndex      = 10
        THIS.txt_4c_Dopes.TabIndex       = 11
        THIS.lbl_4c_Label5.TabIndex      = 12
        THIS.txt_4c_VlrAnt.TabIndex      = 13
        THIS.cmd_4c_BtnCarregar.TabIndex = 14
        THIS.cbo_4c_CmbMotivos.TabIndex  = 15
    ENDPROC

    *====================================================================
    * ConfigurarEventos - Liga os eventos dos campos aos handlers
    *
    * Chamado em InicializarForm DEPOIS de todos os AddObject: BINDEVENT
    * resolve o delegate no momento do bind, e ligar antes de o controle
    * existir estoura ali mesmo.
    *
    * O lookup vai em "LostFocus", NUNCA em "KeyPress" sem testar a tecla
    * (regra #47): o legado valida no Valid, isto eh ao SAIR do campo.
    * Ligado a KeyPress sem o teste, o picker subiria a CADA caractere e
    * o usuario nao conseguiria terminar de digitar o codigo. O KeyPress
    * fica so para o atalho de F4, com o teste explicito da tecla.
    *
    * BINDEVENT exige metodo PUBLIC (regra #3): nenhum dos handlers
    * abaixo leva PROTECTED, e os ligados a KeyPress declaram os DOIS
    * parametros do evento (par_nKeyCode, par_nShiftAltCtrl).
    *
    * Os Click dos botoes (Processar/Cancelar do CommandGroup e o "..."
    * de cmd_4c_BtnCarregar) sao ligados aqui tambem (Fase 7/8). O
    * CommandGroup do legado define o Click em CADA BOTAO (btnConfirmar/
    * btnSair), nao um Click unico do grupo com This.Value - por isso o
    * bind vai direto nos membros Buttons(N), que sao objetos como
    * qualquer outro (regra #31: membro interno com nome proprio).
    *====================================================================
    PROTECTED PROCEDURE ConfigurarEventos()
        *-- SIGMDSTS.getEmps: Valid (lookup) + InteractiveChange
        BINDEVENT(THIS.txt_4c_Emps, "LostFocus", THIS, "ValidarEmpsLostFocus")
        BINDEVENT(THIS.txt_4c_Emps, "KeyPress", THIS, "EmpsKeyPress")
        BINDEVENT(THIS.txt_4c_Emps, "InteractiveChange", THIS, "EmpsInteractiveChange")

        *-- SIGMDSTS.getDopes: Valid (lookup)
        BINDEVENT(THIS.txt_4c_Dopes, "LostFocus", THIS, "ValidarDopesLostFocus")
        BINDEVENT(THIS.txt_4c_Dopes, "KeyPress", THIS, "DopesKeyPress")

        *-- SIGMDSTS.getNumes: InteractiveChange
        BINDEVENT(THIS.txt_4c_Numes, "InteractiveChange", THIS, "NumesInteractiveChange")

        *-- SIGMDSTS.btnCarregar.Click -> traz o Valor Antigo
        BINDEVENT(THIS.cmd_4c_BtnCarregar, "Click", THIS, "BtnCarregarClick")

        *-- SIGMDSTS.cntBotoes.btnConfirmar.Click (Buttons(1)) -> Processar
        BINDEVENT(THIS.obj_4c_CntBotoes.Buttons(1), "Click", THIS, "BtnProcessarClick")

        *-- SIGMDSTS.cntBotoes.btnSair.Click (Buttons(2)) -> Cancelar
        BINDEVENT(THIS.obj_4c_CntBotoes.Buttons(2), "Click", THIS, "BtnCancelarClick")
    ENDPROC

    *====================================================================
    * CarregarValorPadraoOperacao - trecho do Init legado que roda logo
    * apos o AddCursor/DoDefault e ANTES do .getEmps.SetFocus:
    *     .getEmps.Value = []
    *     .getDopes.Value = []
    *     .getNumes.Value = 0
    *     .getVlrAnt.Value = 0
    *     .getVlrNew.Value = 0
    *     .cmbMotivos.Value = [OR" + CHR(199) + "AMENTO]
    *     .poDataMgr.CursorQuery('SigCdPam','crSigCdPam')
    *     .getDopes.Value = crSigCdPam.opConsLJs
    *     .getDopes.Refresh
    *
    * THIS.ConexaoAtiva() cobre o "Else" do legado (conexao invalida): sem
    * banco (modo teste/validacao de UI, gnConnHandle = -1), os campos
    * ficam nos defaults estaticos ja postos em ConfigurarCampos() e a
    * consulta a SigCdPam eh pulada - nao ha o que mostrar no lugar do
    * MessageBox de "Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) +
    * "o", que eh responsabilidade do InicializarForm (CATCH generico).
    *====================================================================
    PROTECTED PROCEDURE CarregarValorPadraoOperacao()
        LOCAL loc_cSQL, loc_nResultado

        THIS.txt_4c_Emps.Value   = ""
        THIS.txt_4c_Dopes.Value  = ""
        THIS.txt_4c_Numes.Value  = 0
        THIS.txt_4c_VlrAnt.Value = 0
        THIS.txt_4c_VlrNew.Value = 0
        THIS.cbo_4c_CmbMotivos.Value = "OR" + CHR(199) + "AMENTO"

        IF THIS.ConexaoAtiva()
            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF

            loc_cSQL = "SELECT opconsljs FROM SigCdPam"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Pam")

            IF loc_nResultado > 0 AND USED("cursor_4c_Pam") AND RECCOUNT("cursor_4c_Pam") > 0
                SELECT cursor_4c_Pam
                GO TOP
                THIS.this_oBusinessObject.this_cOpConsLJs = TratarNulo(cursor_4c_Pam.opconsljs, "")
                THIS.txt_4c_Dopes.Value = ALLTRIM(THIS.this_oBusinessObject.this_cOpConsLJs)
                THIS.txt_4c_Dopes.Refresh()
            ENDIF

            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF
        ENDIF
    ENDPROC

    *====================================================================
    * Activate - ".getEmps.SetFocus" do fim do Init legado. No Init do
    * form migrado a janela ainda nao esta visivel e SetFocus em controle
    * invisivel falha; o Activate roda quando a tela aparece, que eh o
    * instante em que o legado (DoCreate = .T., tela ja montada) tinha o
    * foco aplicado.
    *====================================================================
    PROCEDURE Activate()
        THIS.PosicionarFocoInicial()
    ENDPROC

    *====================================================================
    * PosicionarFocoInicial - corpo do Activate, com trava de uma unica
    * execucao (regra: o legado posiciona o foco UMA vez, na abertura).
    * TRY/CATCH silencioso de proposito: foco eh conveniencia, nao funcao
    * - um SetFocus recusado nao pode render dialogo de erro na abertura.
    *====================================================================
    PROTECTED PROCEDURE PosicionarFocoInicial()
        LOCAL loc_oErro

        IF !THIS.this_lFocoInicialAplicado
            THIS.this_lFocoInicialAplicado = .T.

            TRY
                IF PEMSTATUS(THIS, "txt_4c_Emps", 5) AND THIS.txt_4c_Emps.Visible
                    THIS.txt_4c_Emps.SetFocus()
                ENDIF
            CATCH TO loc_oErro
                *-- Foco recusado: a tela continua utilizavel, o usuario so
                *-- precisa clicar no campo. Nao ha o que reportar.
            ENDTRY
        ENDIF
    ENDPROC

    *====================================================================
    * ConexaoAtiva - a conexao global existe e esta valida?
    * SQLEXEC com handle invalido NAO devolve -1: dispara EXCECAO, e em
    * modo de teste / validacao de UI gnConnHandle vale -1. Todo caminho
    * que consulta o banco passa por aqui primeiro.
    *====================================================================
    PROTECTED FUNCTION ConexaoAtiva()
        RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
    ENDFUNC

    *====================================================================
    * ObterUsuarioLogado - equivalente ao PUBLIC "Usuar" do legado
    * Fortyus (gc_4c_UsuarioLogado no sistema novo). PADR em 10 como o
    * proprio fAcessoEmpresa/fAcessoMovmto fazem com pUsu
    * (SigCdAcE.usuarios, SigCdAcU.usuarios e SigCdAcG.usuarios sao
    * char(10)).
    *====================================================================
    PROTECTED FUNCTION ObterUsuarioLogado()
        RETURN PADR(ALLTRIM(IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")), 10)
    ENDFUNC

    *====================================================================
    * ObterFiltroAcessoEmpresa - UNIVERSO de empresas que o usuario pode
    * escolher. NAO eh enfeite: eh a regra que o fAcessoEmpresa do legado
    * aplica ANTES de procurar o codigo digitado
    * (Framework\sigacess.PRG:732), e as condicoes que CERCAM a validacao
    * fazem parte dela (regra #21b) - sem o filtro, um usuario restrito a
    * empresa 001 passaria a conseguir mudar o valor de um movimento da
    * 002.
    *
    * Transcricao das duas restricoes do legado:
    *   1) SigCdPam.BlqmEmps ligado -> so a empresa corrente (_Empr do
    *      legado, que no sistema novo eh go_4c_Sistema.cCodEmpresa);
    *   2) universo = SigCdEmp INNER JOIN SigCdAcE por Usuarios; se o
    *      usuario NAO tem linha nenhuma em SigCdAcE (Reccount < 1) ou eh
    *      4CONTROL, o legado reconsulta SigCdEmp INTEIRA - ou seja,
    *      acesso irrestrito.
    * A clausula Ativas = 1 do legado NAO entra: ela so vale quando pAtv
    * eh passado, e este call site chama com 4 argumentos (pAtv ausente).
    *
    * BlqmEmps eh coluna "bit": chega ora Logico ora Numerico conforme o
    * driver, por isso ConverterParaLogico (regra #13) em vez de comparar
    * com 1.
    *
    * Devolve FRAGMENTO de WHERE (sem a palavra WHERE): o 9o argumento do
    * FormBuscaAuxiliar o envolve em " AND (...)" (contrato do
    * par_cFiltro). String vazia = nenhuma restricao.
    *====================================================================
    PROTECTED FUNCTION ObterFiltroAcessoEmpresa()
        LOCAL loc_cUsu, loc_cFiltro, loc_cEmpLogada, loc_nTotal

        loc_cFiltro = ""

        IF THIS.ConexaoAtiva()
            loc_cUsu = THIS.ObterUsuarioLogado()

            *-- 1) SigCdPam.BlqmEmps -> trava na empresa corrente
            IF USED("cursor_4c_AcsPam")
                USE IN cursor_4c_AcsPam
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT blqmemps FROM SigCdPam", "cursor_4c_AcsPam") > 0 ;
                    AND USED("cursor_4c_AcsPam") AND RECCOUNT("cursor_4c_AcsPam") > 0
                SELECT cursor_4c_AcsPam
                GO TOP
                IF ConverterParaLogico(cursor_4c_AcsPam.blqmemps)
                    loc_cEmpLogada = ""
                    IF TYPE("go_4c_Sistema.cCodEmpresa") = "C"
                        loc_cEmpLogada = ALLTRIM(go_4c_Sistema.cCodEmpresa)
                    ENDIF
                    IF !EMPTY(loc_cEmpLogada)
                        loc_cFiltro = "cemps = " + EscaparSQL(loc_cEmpLogada)
                    ENDIF
                ENDIF
            ENDIF

            IF USED("cursor_4c_AcsPam")
                USE IN cursor_4c_AcsPam
            ENDIF

            *-- 2) acesso por usuario em SigCdAcE (4CONTROL = acesso total)
            IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
                IF USED("cursor_4c_AcsEmp")
                    USE IN cursor_4c_AcsEmp
                ENDIF

                IF SQLEXEC(gnConnHandle, ;
                        "SELECT COUNT(*) AS nreg FROM SigCdAcE WHERE usuarios = " + EscaparSQL(loc_cUsu), ;
                        "cursor_4c_AcsEmp") > 0 AND USED("cursor_4c_AcsEmp") ;
                        AND RECCOUNT("cursor_4c_AcsEmp") > 0
                    SELECT cursor_4c_AcsEmp
                    GO TOP
                    loc_nTotal = NVL(cursor_4c_AcsEmp.nreg, 0)

                    *-- Reccount < 1 no legado = usuario sem restricao cadastrada
                    IF loc_nTotal > 0
                        loc_cFiltro = loc_cFiltro + IIF(EMPTY(loc_cFiltro), "", " AND ") + ;
                            "cemps IN (SELECT b.emps FROM SigCdAcE b WHERE b.usuarios = " + ;
                            EscaparSQL(loc_cUsu) + ")"
                    ENDIF
                ENDIF

                IF USED("cursor_4c_AcsEmp")
                    USE IN cursor_4c_AcsEmp
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_cFiltro
    ENDFUNC

    *====================================================================
    * ObterFiltroAcessoMovimento - UNIVERSO de operacoes que o usuario
    * pode escolher, transcrito de fAcessoMovmto
    * (Framework\sigacess.PRG:508):
    *   - 4CONTROL -> Select Dopes From SigCdOpe (todas);
    *   - demais   -> as operacoes cujo NDopes esta entre os "Programas"
    *     que o usuario tem em SigCdAcU, UNIDAS as que vem do GRUPO do
    *     usuario (SigCdAcU com Usuarios = Space(10) ligado por
    *     SigCdAcG.Grupos).
    * O legado monta isso em dois cursores + Union All; aqui as duas
    * listas viram duas subconsultas IN ligadas por OR - mesmo conjunto
    * de operacoes, sem as linhas duplicadas que o Union All podia
    * produzir.
    *
    * Devolve FRAGMENTO de WHERE (sem WHERE); o OR fica seguro porque
    * tanto o FormBuscaAuxiliar quanto a consulta de validacao envolvem o
    * fragmento em parenteses proprios.
    *====================================================================
    PROTECTED FUNCTION ObterFiltroAcessoMovimento()
        LOCAL loc_cUsu, loc_cFiltro

        loc_cFiltro = ""

        IF THIS.ConexaoAtiva()
            loc_cUsu = THIS.ObterUsuarioLogado()

            IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
                loc_cFiltro = "STR(ndopes, 16, 0) IN (" + ;
                    "SELECT DISTINCT STR(CAST(b.programas AS numeric(16, 0)), 16, 0) " + ;
                    "FROM SigCdAcU b " + ;
                    "WHERE b.programas LIKE '0%' AND ISNUMERIC(b.programas) = 1 " + ;
                    "AND b.usuarios = " + EscaparSQL(loc_cUsu) + ")" + ;
                    " OR STR(ndopes, 16, 0) IN (" + ;
                    "SELECT DISTINCT STR(CAST(c.programas AS numeric(16, 0)), 16, 0) " + ;
                    "FROM SigCdAcU c " + ;
                    "INNER JOIN SigCdAcG d ON d.grupos = c.grupos AND d.usuarios = " + ;
                    EscaparSQL(loc_cUsu) + " " + ;
                    "WHERE c.programas LIKE '0%' AND ISNUMERIC(c.programas) = 1 " + ;
                    "AND c.usuarios = SPACE(10))"
            ENDIF
        ENDIF

        RETURN loc_cFiltro
    ENDFUNC

    *====================================================================
    * ValidarEmpsLostFocus - SIGMDSTS.getEmps.Valid:
    *     =fAcessoEmpresa(Usuar, 'C', This.Value, This)
    * fAcessoEmpresa NAO foi portada para a nova arquitetura: no modo
    * LOOKUP a substituicao canonica eh consulta exata em SigCdEmp (chave
    * Cemps) + FormBuscaAuxiliar quando o codigo nao casa - exatamente o
    * que o legado faz com Seek + fwBuscaSel sobre o universo filtrado
    * por acesso.
    *
    * Nao achando o codigo, o legado NAO avisa nada e NAO apaga o que foi
    * digitado: ele abre o browse e o digitado vira o prefixo da procura
    * (regra #50). MsgAviso + limpar o campo deixaria o usuario sem jeito
    * de preencher.
    *
    * O legado passa so o objeto do CODIGO (pObD ausente), ou seja nao ha
    * campo de descricao a preencher - a Razao Social aparece apenas como
    * coluna do picker.
    *====================================================================
    PROCEDURE ValidarEmpsLostFocus()
        LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado

        *-- guarda de reentrancia: o picker eh MODAL, tira e devolve o
        *-- foco e redispara este proprio LostFocus (regra #37/#47)
        IF THIS.this_lEmLookupEmps
            RETURN
        ENDIF

        loc_cCodigo = ALLTRIM(THIS.txt_4c_Emps.Value)

        *-- guarda de valor-nao-mudou: LostFocus dispara sempre, o Valid
        *-- do legado so roda quando o conteudo do campo mudou
        IF loc_cCodigo == THIS.this_cUltimoEmpsValidado
            RETURN
        ENDIF

        *-- legado: llRet = Empty(pChv) -> nao procura nada
        IF EMPTY(loc_cCodigo)
            THIS.this_cUltimoEmpsValidado = ""
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        IF USED("cursor_4c_EmpsVal")
            USE IN cursor_4c_EmpsVal
        ENDIF

        loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
        loc_cSQL    = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
                      EscaparSQL(loc_cCodigo) + ;
                      IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpsVal")

        IF loc_nResultado > 0 AND USED("cursor_4c_EmpsVal") AND RECCOUNT("cursor_4c_EmpsVal") > 0
            SELECT cursor_4c_EmpsVal
            GO TOP
            THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_EmpsVal.cemps)
        ELSE
            THIS.AbrirLookupEmps()
        ENDIF

        IF USED("cursor_4c_EmpsVal")
            USE IN cursor_4c_EmpsVal
        ENDIF

        THIS.this_cUltimoEmpsValidado = ALLTRIM(THIS.txt_4c_Emps.Value)
    ENDPROC

    *====================================================================
    * EmpsKeyPress - F4 abre o picker de Empresa direto. O teste da tecla
    * eh OBRIGATORIO (regra #47): sem ele o picker subiria a cada
    * caractere digitado.
    *
    * F4 = -3. MEDIDO no VFP9: F1=28, F2=-1, F3=-2, F4=-3, F5=-4 - e 115,
    * que boa parte do acervo comenta como "F4", eh a LETRA "s".
    * Enter/Tab NAO entram aqui de proposito: eles ja tiram o foco do
    * campo e disparam o LostFocus, que eh o equivalente do Valid legado
    * - duplicar abriria o picker duas vezes.
    *====================================================================
    PROCEDURE EmpsKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.AbrirLookupEmps()
        ENDIF
    ENDPROC

    *====================================================================
    * AbrirLookupEmps - picker de Empresa (SigCdEmp) para txt_4c_Emps.
    * Equivale ao fwBuscaSel que o fAcessoEmpresa abre sobre o universo
    * filtrado por acesso (crAr3), com as colunas Cemps/Razas que o
    * legado declara (AddColuna 'Cemps' "Codigo" + 'Razas' "Nome") e o
    * mesmo titulo ("Empresas").
    *
    * Contrato do FormBuscaAuxiliar (regra #36/#37): o 1o argumento eh o
    * HANDLE da conexao; o Init ja tenta o match EXATO, entao o Show() so
    * roda quando this_lAchouRegistro eh .F., e o valor so eh atribuido
    * sob this_lSelecionou - sem essa guarda, cancelar o dialogo ZERARIA
    * o campo.
    *====================================================================
    PROCEDURE AbrirLookupEmps()
        LOCAL loc_oBusca, loc_cFiltro, loc_oErro

        IF THIS.this_lEmLookupEmps
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        THIS.this_lEmLookupEmps = .T.

        TRY
            loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()

            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdEmp", "cursor_4c_BuscaEmps", "Cemps", ;
                ALLTRIM(THIS.txt_4c_Emps.Value), ;
                "Empresas", .F., .T., loc_cFiltro)

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Razas", "", "Nome")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmps")
                    SELECT cursor_4c_BuscaEmps
                    THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_BuscaEmps.Cemps)
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaEmps")
                USE IN cursor_4c_BuscaEmps
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro na busca de Empresa")
        ENDTRY

        THIS.this_lEmLookupEmps = .F.
    ENDPROC

    *====================================================================
    * ValidarDopesLostFocus - SIGMDSTS.getDopes.Valid:
    *     =fAcessoMovmto(Usuar, This.Value, This)
    * fAcessoMovmto tambem NAO foi portada: a substituicao eh consulta
    * exata em SigCdOpe (chave Dopes) sobre o universo de operacoes
    * liberadas + FormBuscaAuxiliar quando o codigo nao casa, que eh o
    * Seek + fwBuscaSel do legado.
    *
    * SigCdOpe eh SINGLE-COLUMN: Dopes eh a chave E a descricao ao mesmo
    * tempo - NAO existe coluna descs/descrs nessa tabela, e acrescentar
    * uma segunda mAddColuna estouraria "Variable 'DESCRS' is not found"
    * no ConfigurarGrid do picker.
    *
    * No SCX legado getDopes nasce Enabled = .F. (o Init preenche com o
    * default de SigCdPam.opconsljs) - este Valid, como no legado, so se
    * torna alcancavel se o campo for habilitado. Reproduzi-lo mantem a
    * paridade sem mudar comportamento: o campo segue desabilitado, igual
    * ao original.
    *====================================================================
    PROCEDURE ValidarDopesLostFocus()
        LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado

        IF THIS.this_lEmLookupDopes
            RETURN
        ENDIF

        loc_cCodigo = ALLTRIM(THIS.txt_4c_Dopes.Value)

        IF loc_cCodigo == THIS.this_cUltimoDopesValidado
            RETURN
        ENDIF

        *-- legado: llRet = (Empty(pUsu) Or Empty(pOpe)) -> nao procura nada
        IF EMPTY(loc_cCodigo) OR EMPTY(ALLTRIM(THIS.ObterUsuarioLogado()))
            THIS.this_cUltimoDopesValidado = loc_cCodigo
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        IF USED("cursor_4c_DopesVal")
            USE IN cursor_4c_DopesVal
        ENDIF

        loc_cFiltro = THIS.ObterFiltroAcessoMovimento()
        loc_cSQL    = "SELECT dopes FROM SigCdOpe WHERE dopes = " + ;
                      EscaparSQL(loc_cCodigo) + ;
                      IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DopesVal")

        IF loc_nResultado > 0 AND USED("cursor_4c_DopesVal") AND RECCOUNT("cursor_4c_DopesVal") > 0
            SELECT cursor_4c_DopesVal
            GO TOP
            THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_DopesVal.dopes)
        ELSE
            THIS.AbrirLookupDopes()
        ENDIF

        IF USED("cursor_4c_DopesVal")
            USE IN cursor_4c_DopesVal
        ENDIF

        THIS.this_cUltimoDopesValidado = ALLTRIM(THIS.txt_4c_Dopes.Value)
    ENDPROC

    *====================================================================
    * DopesKeyPress - F4 (= -3, medido) abre o picker de Movimentacao.
    *====================================================================
    PROCEDURE DopesKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -3
            THIS.AbrirLookupDopes()
        ENDIF
    ENDPROC

    *====================================================================
    * AbrirLookupDopes - picker de Movimentacao (SigCdOpe.Dopes),
    * equivalente ao fwBuscaSel que o fAcessoMovmto abre sobre o universo
    * de operacoes liberadas para o usuario. Titulo e coluna como no
    * legado (AddColuna 'Dopes' "Movimentacao"); a coluna Ordes do legado
    * eh so ordenacao interna (AddColuna com titulo VAZIO) e nao entra.
    *====================================================================
    PROCEDURE AbrirLookupDopes()
        LOCAL loc_oBusca, loc_cFiltro, loc_oErro

        IF THIS.this_lEmLookupDopes
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        THIS.this_lEmLookupDopes = .T.

        TRY
            loc_cFiltro = THIS.ObterFiltroAcessoMovimento()

            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdOpe", "cursor_4c_BuscaDopes", "Dopes", ;
                ALLTRIM(THIS.txt_4c_Dopes.Value), ;
                "Movimenta" + CHR(231) + CHR(245) + "es", .F., .T., loc_cFiltro)

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("Dopes", "", "Movimenta" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDopes")
                    SELECT cursor_4c_BuscaDopes
                    THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaDopes.Dopes)
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaDopes")
                USE IN cursor_4c_BuscaDopes
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro na busca de Movimenta" + CHR(231) + CHR(227) + "o")
        ENDTRY

        THIS.this_lEmLookupDopes = .F.
    ENDPROC

    *====================================================================
    * EmpsInteractiveChange - SIGMDSTS.getEmps.InteractiveChange,
    * transcrito literal:
    *     ThisForm.getNumes.Value = 0
    *     ThisForm.getVlrAnt.Value = 0
    *     ThisForm.getVlrNew.Value = 0
    * Trocar a Empresa muda a chave posicional EmpDopNums do movimento,
    * logo o Numero e os dois valores que estavam na tela deixam de
    * valer.
    *====================================================================
    PROCEDURE EmpsInteractiveChange()
        THIS.txt_4c_Numes.Value  = 0
        THIS.txt_4c_VlrAnt.Value = 0
        THIS.txt_4c_VlrNew.Value = 0
    ENDPROC

    *====================================================================
    * NumesInteractiveChange - SIGMDSTS.getNumes.InteractiveChange,
    * transcrito literal:
    *     ThisForm.getVlrAnt.Value = 0
    *     ThisForm.getVlrNew.Value = 0
    * (o legado NAO mexe na Empresa nem na Operacao aqui - so nos dois
    * valores, que dependem do movimento localizado)
    *====================================================================
    PROCEDURE NumesInteractiveChange()
        THIS.txt_4c_VlrAnt.Value = 0
        THIS.txt_4c_VlrNew.Value = 0
    ENDPROC

    *====================================================================
    * BtnCarregarClick - SIGMDSTS.btnCarregar.Click: valida Empresa/
    * Operacao/Numero, monta a chave posicional e traz o Valor Atual
    * (SigMvCab.valos) para txt_4c_VlrAnt. Legado:
    *     ThisForm.poDataMgr.CursorQuery('SigMvCab', 'LocalMvCab',
    *         'EmpDopNums', lcEdn, 'Valos')
    *
    * As tres validacoes de campo vazio usam MsgAviso (regra do projeto:
    * validacao de UI nunca em MsgErro) + SetFocus no campo, igual ao
    * MessageBox + SetFocus do legado. RETURN de guarda fica FORA de
    * TRY/CATCH (regra #1).
    *====================================================================
    PROCEDURE BtnCarregarClick()
        LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_cChave, loc_cSQL, loc_nResultado

        loc_cEmps  = ALLTRIM(THIS.txt_4c_Emps.Value)
        loc_cDopes = ALLTRIM(THIS.txt_4c_Dopes.Value)
        loc_nNumes = THIS.txt_4c_Numes.Value

        IF EMPTY(loc_cEmps)
            MsgAviso("A Empresa N" + CHR(227) + "o Foi Informada!!!", "Dados Incompletos")
            THIS.txt_4c_Emps.SetFocus()
            RETURN
        ENDIF

        IF EMPTY(loc_cDopes)
            MsgAviso("A Opera" + CHR(231) + CHR(227) + "o N" + CHR(227) + "o Foi Informada!!!", "Dados Incompletos")
            THIS.txt_4c_Dopes.SetFocus()
            RETURN
        ENDIF

        IF EMPTY(loc_nNumes)
            MsgAviso("O C" + CHR(243) + "digo N" + CHR(227) + "o Foi Informado!!!", "Dados Incompletos")
            THIS.txt_4c_Numes.SetFocus()
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        loc_cChave = THIS.this_oBusinessObject.MontarChaveEmpDopNums(loc_cEmps, loc_cDopes, loc_nNumes)

        IF USED("cursor_4c_MvCab")
            USE IN cursor_4c_MvCab
        ENDIF

        loc_cSQL = "SELECT TOP 1 valos FROM SigMvCab WHERE EmpDopNums = " + EscaparSQL(loc_cChave)

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_MvCab")

        IF loc_nResultado > 0 AND USED("cursor_4c_MvCab") AND RECCOUNT("cursor_4c_MvCab") > 0
            SELECT cursor_4c_MvCab
            GO TOP
            THIS.txt_4c_VlrAnt.Value = NVL(cursor_4c_MvCab.valos, 0)
            THIS.txt_4c_VlrAnt.Refresh()
            THIS.txt_4c_VlrNew.SetFocus()
        ELSE
            MsgAviso("A Opera" + CHR(231) + CHR(227) + "o Informada N" + CHR(227) + "o foi localizada!!!", "Dados Incorretos")
            THIS.txt_4c_Emps.SetFocus()
        ENDIF

        IF USED("cursor_4c_MvCab")
            USE IN cursor_4c_MvCab
        ENDIF
    ENDPROC

    *====================================================================
    * BtnProcessarClick - SIGMDSTS.cntBotoes.btnConfirmar.Click:
    * transcricao literal (regra #17) das mesmas tres validacoes do
    * btnCarregar, da confirmacao e dos quatro UPDATE + um INSERT do
    * legado, todos sob a MESMA chave posicional (EmpDopNums):
    *   1) SigMvCab.Valos      <- Valor Novo
    *   2) SigMvItp.totas = 0  (zera TODAS as parcelas da movimentacao)
    *   3) SigMvItp.totas      <- Valor Novo, so na parcela cujo
    *      cidchaves foi localizado pelo "select top 1 ... order by
    *      cidchaves" (igual ao legado)
    *   4) SigMvPar.Valos      <- Valor Novo
    *   5) INSERT em SigMdVlr (log do ajuste) via SIGMDVLRBO.Inserir()
    *
    * SET STEP ON do legado (linha de debug do desenvolvedor, nao regra
    * de negocio) e fGravarLog('T', 'SIGMDVLR', 'ALTERAR', ...) (retorno
    * sempre descartado - utils\fgravarlog.prg documenta o wrapper como
    * no-op; a auditoria do sistema novo e THIS.this_oBusinessObject.
    * Inserir() -> RegistrarAuditoria, que ja cobre o log) NAO sao
    * transcritos.
    *
    * A conexao nasce com Transactions = 2 (MANUAL - mesmo padrao de
    * fGerUniqueKey em utils\functions.prg): os cinco comandos sao um
    * commit/rollback so, equivalente ao Commit()/Rollback() do legado.
    *====================================================================
    PROCEDURE BtnProcessarClick()
        LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_nVlrAnt, loc_nVlrNew, loc_cMotivo, ;
              loc_cChave, loc_cChaveItem, loc_dData, loc_cSQL, loc_lOk, loc_lManual, loc_oErro

        loc_cEmps   = ALLTRIM(THIS.txt_4c_Emps.Value)
        loc_cDopes  = ALLTRIM(THIS.txt_4c_Dopes.Value)
        loc_nNumes  = THIS.txt_4c_Numes.Value
        loc_nVlrAnt = THIS.txt_4c_VlrAnt.Value
        loc_nVlrNew = THIS.txt_4c_VlrNew.Value
        loc_cMotivo = ALLTRIM(THIS.cbo_4c_CmbMotivos.Value)
        loc_dData   = DATETIME()

        IF EMPTY(loc_cEmps)
            MsgAviso("A Empresa N" + CHR(227) + "o Foi Informada!!!", "Dados Incompletos")
            THIS.txt_4c_Emps.SetFocus()
            RETURN
        ENDIF

        IF EMPTY(loc_cDopes)
            MsgAviso("A Opera" + CHR(231) + CHR(227) + "o N" + CHR(227) + "o Foi Informada!!!", "Dados Incompletos")
            THIS.txt_4c_Dopes.SetFocus()
            RETURN
        ENDIF

        IF EMPTY(loc_nNumes)
            MsgAviso("O C" + CHR(243) + "digo N" + CHR(227) + "o Foi Informado!!!", "Dados Incompletos")
            THIS.txt_4c_Numes.SetFocus()
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        loc_cChave = THIS.this_oBusinessObject.MontarChaveEmpDopNums(loc_cEmps, loc_cDopes, loc_nNumes)

        IF !MsgConfirma("Confirma a altera" + CHR(231) + CHR(227) + "o do Status?", "Aten" + CHR(231) + CHR(227) + "o")
            RETURN
        ENDIF

        loc_lOk        = .T.
        loc_cChaveItem = ""
        loc_lManual    = (SQLGETPROP(gnConnHandle, "Transactions") = 2)

        TRY
            *-- Parcela (SigMvItp) cujo Totas sera atualizado - legado:
            *-- select top 1 cIdChaves from SigMvItp Where EmpDopNums = lcEdn order by cIdChaves
            IF USED("cursor_4c_MvItpChave")
                USE IN cursor_4c_MvItpChave
            ENDIF

            loc_cSQL = "SELECT TOP 1 cidchaves FROM SigMvItp WHERE EmpDopNums = " + ;
                EscaparSQL(loc_cChave) + " ORDER BY cidchaves"

            IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_MvItpChave") < 1 ;
                    OR !USED("cursor_4c_MvItpChave") OR RECCOUNT("cursor_4c_MvItpChave") < 1
                MsgErro("Favor reinicializar o processo !!!", "Falha na Conex" + CHR(227) + "o (crTmpChave)")
                loc_lOk = .F.
            ELSE
                SELECT cursor_4c_MvItpChave
                GO TOP
                loc_cChaveItem = ALLTRIM(cursor_4c_MvItpChave.cidchaves)
            ENDIF

            IF USED("cursor_4c_MvItpChave")
                USE IN cursor_4c_MvItpChave
            ENDIF

            *-- Atualiza Valores
            IF loc_lOk
                loc_cSQL = "UPDATE SigMvCab SET Valos = " + FormatarNumeroSQL(loc_nVlrNew, 2) + ;
                    " WHERE EmpDopNums = " + EscaparSQL(loc_cChave)
                IF SQLEXEC(gnConnHandle, loc_cSQL) < 1
                    MsgErro("Favor reinicializar o processo !!!", "Falha na Conex" + CHR(227) + "o (Update)")
                    loc_lOk = .F.
                ENDIF
            ENDIF

            IF loc_lOk
                loc_cSQL = "UPDATE SigMvItp SET totas = 0 WHERE EmpDopNums = " + EscaparSQL(loc_cChave)
                IF SQLEXEC(gnConnHandle, loc_cSQL) < 1
                    MsgErro("Favor reinicializar o processo !!!", "Falha na Conex" + CHR(227) + "o (Update)")
                    loc_lOk = .F.
                ENDIF
            ENDIF

            IF loc_lOk
                loc_cSQL = "UPDATE SigMvItp SET totas = " + FormatarNumeroSQL(loc_nVlrNew, 2) + ;
                    " WHERE EmpDopNums = " + EscaparSQL(loc_cChave) + ;
                    " AND cidchaves = " + EscaparSQL(loc_cChaveItem)
                IF SQLEXEC(gnConnHandle, loc_cSQL) < 1
                    MsgErro("Favor reinicializar o processo !!!", "Falha na Conex" + CHR(227) + "o (Update)")
                    loc_lOk = .F.
                ENDIF
            ENDIF

            IF loc_lOk
                loc_cSQL = "UPDATE SigMvPar SET Valos = " + FormatarNumeroSQL(loc_nVlrNew, 2) + ;
                    " WHERE EmpDopNums = " + EscaparSQL(loc_cChave)
                IF SQLEXEC(gnConnHandle, loc_cSQL) < 1
                    MsgErro("Favor reinicializar o processo !!!", "Falha na Conex" + CHR(227) + "o (Update)")
                    loc_lOk = .F.
                ENDIF
            ENDIF

            *-- Log da alteracao em SigMdVlr - equivalente ao Append Blank +
            *-- Replace + Update('crSigMdVlr') do legado
            IF loc_lOk
                THIS.this_oBusinessObject.this_cCidChaves  = fUniqueIds()
                THIS.this_oBusinessObject.this_cEmpDopNums = loc_cChave
                THIS.this_oBusinessObject.this_cMotivo     = loc_cMotivo
                THIS.this_oBusinessObject.this_cUsuars     = THIS.ObterUsuarioLogado()
                THIS.this_oBusinessObject.this_nValorAnt   = loc_nVlrAnt
                THIS.this_oBusinessObject.this_nValorNew   = loc_nVlrNew
                THIS.this_oBusinessObject.this_dData       = loc_dData

                IF !THIS.this_oBusinessObject.Inserir()
                    loc_lOk = .F.
                ENDIF
            ENDIF

            IF loc_lManual
                IF loc_lOk
                    = SQLCOMMIT(gnConnHandle)
                ELSE
                    = SQLROLLBACK(gnConnHandle)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_lOk = .F.
            IF loc_lManual
                = SQLROLLBACK(gnConnHandle)
            ENDIF
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao processar altera" + CHR(231) + CHR(227) + "o")
        ENDTRY

        IF loc_lOk
            MsgInfo("Grava" + CHR(231) + CHR(227) + "o Realizada.", "Aviso")
        ELSE
            MsgErro("Favor reinicializar o processo.", "Falha na Conex" + CHR(227) + "o (Update)")
        ENDIF

        *-- Reset dos campos (legado: getEmps/getNumes/getVlrAnt/getVlrNew -
        *-- NAO getDopes, que permanece com o valor-padrao de SigCdPam)
        THIS.txt_4c_Emps.Value   = ""
        THIS.txt_4c_Numes.Value  = 0
        THIS.txt_4c_VlrAnt.Value = 0
        THIS.txt_4c_VlrNew.Value = 0

        THIS.txt_4c_Emps.SetFocus()
    ENDPROC

    *====================================================================
    * BtnCancelarClick - SIGMDSTS.cntBotoes.btnSair.Click: ThisForm.Release.
    * Cancel = .T. no Buttons(2) (ver ConfigurarBotoes) ja faz o ESC
    * disparar este mesmo Click, igual ao atalho do legado.
    *====================================================================
    PROCEDURE BtnCancelarClick()
        THIS.Release()
    ENDPROC

    *====================================================================
    * TornarControlesVisiveis - Torna visiveis os controles do container,
    * recursivamente (containers filhos e Pages de PageFrame, se houver).
    *====================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oControl, loc_nP

        IF VARTYPE(par_oContainer) <> "O"
            RETURN
        ENDIF

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oControl = par_oContainer.Controls(loc_nI)

            IF PEMSTATUS(loc_oControl, "Visible", 5)
                loc_oControl.Visible = .T.
            ENDIF

            IF UPPER(loc_oControl.BaseClass) = "PAGEFRAME"
                FOR loc_nP = 1 TO loc_oControl.PageCount
                    THIS.TornarControlesVisiveis(loc_oControl.Pages(loc_nP))
                ENDFOR
            ENDIF

            IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND loc_oControl.ControlCount > 0
                THIS.TornarControlesVisiveis(loc_oControl)
            ENDIF
        ENDFOR
    ENDPROC

    *====================================================================
    * Destroy - Libera o Business Object (FormBase.Destroy ja faz o
    * resto do cleanup - RELEASE POPUP + CriarMenuPrincipal - regra #145
    * do CLAUDE.md: DODEFAULT() sempre por ULTIMO).
    *====================================================================
    PROCEDURE Destroy()
        THIS.this_oBusinessObject = .NULL.
        DODEFAULT()
    ENDPROC

ENDDEFINE
