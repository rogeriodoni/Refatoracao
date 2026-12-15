*==============================================================================
* FormSIGIMPFU.prg - Form OPERACIONAL: Etiqueta de Funcionarios
*
* Herda de FormBase. Migrado de SIGIMPFU.SCX (tasks\task865).
* Business Object: SIGIMPFUBO (projeto\app\classes\SIGIMPFUBO.prg)
*
* FASE 3/8 - ESTRUTURA BASE
*   Entrega a "casca" da tela: a classe sobre FormBase, as propriedades
*   visuais transcritas do SCX, o Init/InicializarForm/Destroy e o container
*   de cabecalho (cntSombra do legado).
*
* FASE 4/8 - GRADE E BOTOES DE ACAO
*   Acrescenta a grade de contas (grdCli -> grd_4c_Dados), a barra de acao
*   com Imprimir/Encerrar (cntBotoes -> cmg_4c_Acoes), os dois botoes avulsos
*   ao lado da grade (SelTudo -> cmd_4c_SelTudo, apaga -> cmd_4c_Apaga) e o
*   funil de carga/repintura (CarregarLista + RepintarGrade). Os eventos de
*   clique e a validacao das celulas entram nas fases seguintes.
*
* FASE 5/8 - CAMPOS PRINCIPAIS (PARTE 1) - NADA A ACRESCENTAR
*   Esta tela NAO tem campo de dados fora da grade: na arvore de objetos do
*   SIGIMPFU.SCX os unicos TextBox sao grdCli.Column1.Text1 e
*   grdCli.Column2.Text1, ou seja, os campos editaveis do legado SAO as duas
*   colunas da grade, ja criadas e vinculadas na Fase 4. Criar TextBox/Label
*   soltos aqui seria inventar superficie que o legado nao tem (PILAR 1).
*
* FASE 6/8 - LOOKUP DAS CELULAS DA GRADE
*   Os unicos lookups do legado sao os dois Valid das colunas da grade
*   (fAcessoContas em modo lookup + Select em SigCdCli). Entram aqui a classe
*   TextBoxContaImpFu_4c (em classes\textboxgridlookup.PRG) instalada como
*   CurrentControl das duas colunas, o funil de validacao
*   (ValidarCelulaContaExec -> ResolverContaPorCodigo/ResolverContaPorNome), a
*   afordancia F4/F5 + DblClick por BINDEVENT e o picker de contas
*   (AbrirLookupConta/AbrirLookupContaExec).
*
* FASE 7/8 - EVENTOS DOS BOTOES
*   Liga e implementa o Click dos QUATRO botoes do legado:
*   VincularEventosBotoes (o BINDEVENT) + BtnImprimirClick (btnImprime, com o
*   guard "Nenhuma conta informada." e o LABEL FORM SigImpFu) +
*   BtnEncerrarClick (btnSair) + BtnInserirLinhaClick (SelTudo) +
*   BtnExcluirLinhaClick (apaga). O cabecalho da secao, mais abaixo, explica
*   por que NAO ha BtnIncluir/Alterar/Visualizar/ExcluirClick nesta tela.
*
*   NAO existe cnt_4c_BotoesAcao com Salvar/Cancelar: esta tela nao grava
*   registro em tabela nenhuma - ela monta uma lista em cursor local e manda
*   imprimir etiqueta. Os unicos botoes do legado sao os tres grupos ja
*   entregues na Fase 4 (Imprimir/Encerrar + Inserir + Excluir).
*
* LAYOUT FLAT (sem PageFrame) - NAO eh um CRUD
*   O SCX legado herda de "form" GENERICO (Parent: (raiz) / Class: form /
*   BaseClass: form) e NAO declara PageFrame nenhum na arvore de objetos:
*   os objetos de topo (grdCli, cntSombra, cntBotoes, apaga, SelTudo)
*   penduram DIRETO na Form, com coordenadas absolutas. Criar um PageFrame
*   aqui seria inventar estrutura que o legado nao tem (viola o PILAR 1),
*   e por isso NAO existe pgf_4c_* neste form - nem a compensacao +29 do
*   PageFrame.Top = -29 dos forms CRUD. Os Top/Left abaixo sao os do dump,
*   sem deslocamento.
*
*   O UNICO container do legado eh o cntSombra (a faixa cinza do cabecalho);
*   os demais objetos de topo sao Grid / CommandGroup / CommandButton soltos.
*==============================================================================
DEFINE CLASS FormSIGIMPFU AS FormBase

    *--------------------------------------------------------------------------
    * Propriedades visuais - transcritas EXATAMENTE do SIGIMPFU.SCX
    *   Height = 500 / Width = 800 / AutoCenter = .T. / BorderStyle = 2
    *   ControlBox = .F. / MaxButton = .F. / MinButton = .F. / TitleBar = 0
    *
    * WindowType / ShowWindow NAO vem do SCX: o legado herda o default do
    * baseclass "form" (WindowType = 0, modeless) e abre com "Do Form", que
    * guarda a referencia. No sistema novo o menu.prg abre com
    * CREATEOBJECT + variavel LOCAL + Show(); com WindowType = 0 o Show()
    * retornaria na hora, a variavel sairia de escopo e o form seria
    * destruido (a tela "pisca e some", sem erro e sem log). Por isso vale o
    * canonico do projeto: WindowType = 1 (modal) + ShowWindow = 1.
    * As propriedades que de fato trancam a tela (TitleBar = 0 /
    * ControlBox = .F.) essas sim sao transcritas - e ja implicam que a unica
    * saida eh o botao Encerrar (btnSair, Cancel = .T. no legado).
    *--------------------------------------------------------------------------
    Height      = 500
    Width       = 800
    AutoCenter  = .T.
    BorderStyle = 2
    TitleBar    = 0
    ControlBox  = .F.
    MaxButton   = .F.
    MinButton   = .F.
    ShowWindow  = 1
    WindowType  = 1
    FontName    = "Tahoma"
    FontSize    = 8

    *-- Caption do SCX: "Etiqueta de funcionarios" (acentuacao por CHR() - regra #4)
    Caption     = "Etiqueta de funcion" + CHR(225) + "rios"

    *--------------------------------------------------------------------------
    * Estado do formulario
    *--------------------------------------------------------------------------
    this_oBusinessObject = .NULL.
    this_cMensagemErro   = ""

    *-- Esta tela nao tem pagina de Lista/Dados: o usuario digita direto na
    *-- grade. O modo fica fixo em "INCLUIR" porque a grade do legado eh
    *-- editavel desde a abertura (Create Cursor + Append Blank no Init).
    this_cModoAtual      = "INCLUIR"

    *-- Guarda de reentrancia do picker de contas (regra #37/#47): o dialogo eh
    *-- MODAL, tira o foco da celula e pode redisparar o proprio evento que o
    *-- abriu - sem a flag sobem DOIS pickers empilhados.
    this_lEmLookupConta  = .F.

    *==========================================================================
    * Init - APENAS DODEFAULT()
    *
    * FormBase.Init() ja chama THIS.InicializarForm(); chamar de novo aqui
    * recriaria os objetos e estouraria "member object already exists".
    *==========================================================================
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *==========================================================================
    * InicializarForm - chamado por FormBase.Init() via DODEFAULT()
    *
    * Reproduz o Init do SCX legado:
    *   .poDatamgr = CreateObject("fSqlConector", ThisForm.Name)
    *   If (.poDatamgr.pnIdconn < 0) -> MessageBox + Return .F.
    *   Create Cursor crConta(...) / Select crConta / Append Blank
    *   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
    *   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
    *
    * A conexao no sistema novo eh a global gnConnHandle (aberta no startup),
    * entao no lugar do fSqlConector valida-se o handle - com a MESMA
    * mensagem do legado e o mesmo aborto (.F.), que faz o menu.prg nao abrir
    * a tela.
    *
    * RETURN unico, DEPOIS do ENDTRY (regra #1 - nunca RETURN dentro de TRY).
    *==========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro

        loc_lSucesso   = .F.
        loc_lContinuar = .T.

        TRY
            *-- Fundo da tela (SCX: Picture = ..\framework\imagens\new_background.jpg).
            *-- Caminho SEMPRE por gc_4c_CaminhoFramework - reconstruir a partir
            *-- de gc_4c_CaminhoBase produz path corrompido (falta o "..\").
            THIS.Picture = gc_4c_CaminhoFramework + "imagens\new_background.jpg"

            *-- Business Object das fases 1-2
            THIS.this_oBusinessObject = CREATEOBJECT("SIGIMPFUBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                    "vel criar o objeto de neg" + CHR(243) + "cio SIGIMPFUBO."
                MsgErro(THIS.this_cMensagemErro, "Erro")
                loc_lContinuar = .F.
            ENDIF

            *-- Guarda de conexao (equivalente ao pnIdconn < 0 do legado).
            *-- Em modo de teste automatizado / validacao de UI nao ha conexao
            *-- SQL e a tela precisa abrir assim mesmo para ser inspecionada.
            IF loc_lContinuar
                IF !((TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
                     (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI))
                    IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                        MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                                "o com Servidor de Banco de Dados...", ;
                                "Conex" + CHR(227) + "o")
                        loc_lContinuar = .F.
                    ENDIF
                ENDIF
            ENDIF

            IF loc_lContinuar
                *-- Cursor da grade (crConta do legado): Create Cursor + Append
                *-- Blank. Nao depende de conexao - o cursor eh LOCAL - entao
                *-- roda tambem em modo de teste, e eh pre-requisito para o
                *-- bind da grade feito por CarregarLista.
                IF !THIS.this_oBusinessObject.CriarCursorContas()
                    THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                        "vel criar o cursor da grade de contas."
                    loc_lContinuar = .F.
                ENDIF
            ENDIF

            IF loc_lContinuar
                *-- Faixa cinza do cabecalho (cntSombra do legado).
                *-- PRIMEIRO objeto criado: os objetos de topo do legado ficam
                *-- em Top = -2 (cntBotoes) e invadem a area da faixa; so
                *-- aparecem por cima dela se forem criados DEPOIS.
                THIS.ConfigurarPageFrame()

                *-- Grade de contas (grdCli do legado) - criada ANTES dos
                *-- botoes porque cmd_4c_SelTudo/cmd_4c_Apaga ficam encostados
                *-- na borda direita dela (Left = 620, grade termina em 617).
                THIS.ConfigurarGrade()

                *-- Barra de acao (cntBotoes) + os dois botoes avulsos. Criados
                *-- DEPOIS da faixa do cabecalho: cmg_4c_Acoes fica em
                *-- Top = -2..83, dentro da area da faixa (0..80), e so desenha
                *-- por cima dela nesta ordem.
                THIS.ConfigurarBotoes()

                THIS.TornarControlesVisiveis(THIS)

                *-- Bind da grade no cursor da grade. Roda SEMPRE, inclusive em
                *-- modo de teste: o cursor eh LOCAL (nenhum SQL aqui), e sem o
                *-- bind a grade abre como um retangulo branco sem coluna.
                IF !THIS.CarregarLista()
                    THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                        "vel ligar a grade ao cursor de contas."
                    MsgErro(THIS.this_cMensagemErro, "Erro")
                    loc_lContinuar = .F.
                ENDIF
            ENDIF

            IF loc_lContinuar
                *-- Estado de trabalho da tela: modo + grade editavel. O legado
                *-- abre assim (Create Cursor + Append Blank + SetFocus na
                *-- Column1) e nunca sai desse estado - ver AjustarBotoesPorModo.
                THIS.AjustarBotoesPorModo()
            ENDIF

            IF loc_lContinuar
                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGIMPFU.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ConfigurarPageFrame - estrutura fixa do topo da tela
    *
    * O nome do metodo segue a convencao do pipeline multi-fase (e dos demais
    * forms OPERACIONAIS do projeto), mas AQUI ELE NAO CRIA PAGEFRAME NENHUM:
    * o legado nao tem PageFrame (ver cabecalho deste arquivo). O que ele
    * monta eh o unico container do SCX - a faixa cinza do cabecalho - com os
    * dois labels sobrepostos que produzem o efeito de sombra.
    *
    * Transcrito do dump (coordenadas absolutas, sem compensacao):
    *   cntSombra  Top=0  Left=0  Width=800 Height=80 BackColor=100,100,100
    *              BorderWidth=0
    *   lblSombra  Top=18 Left=10 Width=769 Height=40 ForeColor=0,0,0
    *   lblTitulo  Top=17 Left=10 Width=769 Height=46 ForeColor=255,255,255
    *
    * Os dois labels sao Tahoma 18 bold, BackStyle = 0 (transparentes) e
    * Alignment = 0 (esquerda). O branco do lblTitulo esta CORRETO: ele fica
    * sobre container OPACO escuro (BackColor 100,100,100), que eh a excecao
    * legitima da regra de ForeColor de label.
    *
    * AutoSize = .F. EXPLICITO com Width E Height do dump: em Label criado por
    * AddObject o AutoSize eh no-op para a largura e, com WordWrap = .T.,
    * DESCARTA a Height - o que colapsaria a faixa do titulo.
    *
    * Caption vem de THIS.Caption, igual ao Init do legado, que sobrescreve em
    * runtime o "Cadastro de Testes" gravado no SCX.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.AddObject("cnt_4c_Sombra", "Container")

        WITH THIS.cnt_4c_Sombra
            .Top           = 0
            .Left          = 0
            .Width         = THIS.Width
            .Height        = 80
            .BackStyle     = 1
            .BackColor     = RGB(100, 100, 100)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
            .AutoSize      = .F.
            .Top           = 18
            .Left          = 10
            .Width         = 769
            .Height        = 40
            .FontName      = "Tahoma"
            .FontSize      = 18
            .FontBold      = .T.
            .FontUnderline = .F.
            .WordWrap      = .T.
            .Alignment     = 0
            .BackStyle     = 0
            .ForeColor     = RGB(0, 0, 0)
            .Caption       = THIS.Caption
            .Visible       = .T.
        ENDWITH

        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
            .AutoSize    = .F.
            .Top         = 17
            .Left        = 10
            .Width       = 769
            .Height      = 46
            .FontName    = "Tahoma"
            .FontSize    = 18
            .FontBold    = .T.
            .WordWrap    = .T.
            .Alignment   = 0
            .BackStyle   = 0
            .ForeColor   = RGB(255, 255, 255)
            .ToolTipText = "T" + CHR(237) + "tulo do Relat" + CHR(243) + "rio"
            .Caption     = THIS.Caption
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarGrade - grade de contas (grdCli do legado)
    *
    * Transcrito do dump, com coordenadas ABSOLUTAS: este form nao tem
    * PageFrame, logo nao se aplica a compensacao +29 dos forms CRUD.
    *   grdCli  Top=136 Left=144 Width=473 Height=311 ColumnCount=2 Panel=1
    *           Column1.Width = 80    Column2.Width = 360
    *   Column1.Header1  Caption="Codigo"  Alignment=2  ForeColor=90,90,90
    *   Column2.Header1  Caption="Nome"    Alignment=2  ForeColor=90,90,90
    *   ColumnN.Text1    BorderStyle=0 Margin=0 ForeColor=0,0,0
    *                    BackColor=255,255,255
    *
    * O que o SCX NAO sobrescreve vem da classe fwgrade (framework.vcx):
    *   FontName="Tahoma" FontSize=8 RowHeight=16 ScrollBars=2 DeleteMark=.F.
    *   AllowHeaderSizing=.F. AllowRowSizing=.F. GridLineColor=238,238,238
    *   HighlightBackColor=90,90,90
    *
    * .RecordMark = .F. eh o canonico do projeto para grade de form
    * OPERACIONAL criada por AddObject - o legado nao declara a propriedade e
    * fica com o .T. da baseclass.
    *
    * ZOrderSet (que o dump declara) NAO eh transcrito: so existe no Form
    * Designer, nao em runtime - o equivalente seria o METODO ZOrder(), que o
    * legado nao chama.
    *
    * FontName/FontSize ficam SO no nivel do Grid: medido no VFP9, eles ja
    * alcancam Column/Header1/Text1 por heranca, e repetir por
    * SetAll(..., "Column") nao acrescenta nada.
    *
    * A grade eh EDITAVEL desde a abertura (o usuario digita direto nela),
    * entao .ReadOnly = .F. - e o ReadOnly das Column vem DEPOIS do ReadOnly
    * do Grid, que propaga para elas e sobrescreveria.
    *
    * As propriedades de ColumnN.Text1 abaixo continuam transcritas do dump,
    * mas quem a coluna DESENHA depois da Fase 6 eh a celula txt_4c_CelConta
    * (TextBoxContaImpFu_4c), posta como CurrentControl por
    * InstalarCelulasGrade - ela repete esse mesmo visual. O Text1 fica como a
    * transcricao fiel do SCX e como aparencia de reserva caso a coluna volte
    * a desenha-lo.
    *
    * NENHUM ControlSource aqui. O bind mora em CarregarLista, que roda com o
    * cursor ja criado: ControlSource de alias inexistente estoura
    * "Alias ... is not found" dentro do TRY do Init, o Init devolve .F. e a
    * tela nunca abre - sem erro visivel para o usuario.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarGrade()
        THIS.AddObject("grd_4c_Dados", "Grid")

        WITH THIS.grd_4c_Dados
            *-- Geometria e estrutura (dump: grdCli)
            .Top               = 136
            .Left              = 144
            .Width             = 473
            .Height            = 311
            .ColumnCount       = 2
            .Panel             = 1

            *-- Visual herdado de fwgrade
            .FontName          = "Tahoma"
            .FontSize          = 8
            .RowHeight         = 16
            .ScrollBars        = 2
            .AllowHeaderSizing = .F.
            .AllowRowSizing    = .F.
            .GridLineColor     = RGB(238, 238, 238)
            .HighlightBackColor = RGB(90, 90, 90)

            *-- Canonico do projeto para grade de OPERACIONAL
            .DeleteMark        = .F.
            .RecordMark        = .F.

            *-- Grade editavel (o Grid propaga para as Column: vem ANTES delas)
            .ReadOnly          = .F.

            .Visible           = .T.
        ENDWITH

        *-- Column1 - Codigo da conta (iclis char(10))
        WITH THIS.grd_4c_Dados.Column1
            .Width      = 80
            .ReadOnly   = .F.
            .Movable    = .F.
            .Resizable  = .F.
            .Visible    = .T.

            .Header1.Caption   = "C" + CHR(243) + "digo"
            .Header1.Alignment = 2
            .Header1.FontName  = "Tahoma"
            .Header1.FontSize  = 8
            .Header1.ForeColor = RGB(90, 90, 90)

            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
            *-- MaxLength = largura da coluna no schema (SigCdCli.iclis char(10))
            .Text1.MaxLength   = 10
        ENDWITH

        *-- Column2 - Nome/razao da conta (rclis char(50))
        WITH THIS.grd_4c_Dados.Column2
            .Width      = 360
            .ReadOnly   = .F.
            .Movable    = .F.
            .Resizable  = .F.
            .Visible    = .T.

            .Header1.Caption   = "Nome"
            .Header1.Alignment = 2
            .Header1.FontName  = "Tahoma"
            .Header1.FontSize  = 8
            .Header1.ForeColor = RGB(90, 90, 90)

            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
            *-- MaxLength = largura da coluna no schema (SigCdCli.rclis char(50))
            .Text1.MaxLength   = 50
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarBotoes - barra de acao + os dois botoes avulsos da grade
    *
    * O legado tem TRES grupos de acao, e nenhum deles eh o conjunto CRUD de
    * cadastro: esta tela nao inclui/altera/exclui registro em tabela nenhuma,
    * ela monta uma lista em cursor local e manda imprimir etiqueta. Inventar
    * Visualizar/Alterar/Buscar aqui violaria o PILAR 1 - os botoes abaixo sao
    * exatamente os do dump.
    *
    * cntBotoes (CommandGroup, ButtonCount = 2) - dump:
    *   Top=-2 Left=641 Width=161 Height=85 AutoSize=.T.
    *   BackStyle=0 BorderStyle=0 SpecialEffect=1 BorderColor=136,189,188
    *   Themes=.F. Value=0
    *   Command1 = btnSair    Left=81 Top=5 75x75 Caption="Encerrar"
    *                         Picture=cadastro_sair_60.jpg Cancel=.T.
    *   Command2 = btnImprime Left=5  Top=5 75x75 Caption="\<Imprimir"
    *                         Picture=geral_impressora_60.jpg
    *
    * A ORDEM dos membros eh a do legado (Buttons(1) = Encerrar, a direita;
    * Buttons(2) = Imprimir, a esquerda) e NAO se inverte: o Value do grupo e
    * os handlers das fases seguintes dependem do ordinal. Os membros tambem
    * NAO sao renomeados - atribuir .Name a Command1/Command2 em runtime
    * SUBSTITUI o nome e mata o acesso por Buttons(N)/CommandN, que eh como o
    * projeto inteiro os alcanca.
    *
    * Os membros sao configurados em WITH ANINHADO dentro do WITH do grupo:
    * caminho completo fora desse contexto ("WITH THIS.cmg_4c_Acoes.Buttons(1)")
    * nao resolve em grupo criado por AddObject e estoura "BUTTONS is not an
    * object". E a geometria dos membros vem ANTES da do grupo, porque com
    * AutoSize = .T. eh o botao INTERNO que define a altura do grupo
    * (75 + 5 + 5 = 85, igual ao dump).
    *
    * apaga / SelTudo sao CommandButton SOLTOS no form, encostados na borda
    * direita da grade (Left=620, a grade termina em 144+473=617), 45x45,
    * Verdana 8, ForeColor=36,84,155, Caption vazia (so icone), TabStop=.F.
    *
    * .Themes = .T. nos dois avulsos eh DESVIO CONSCIENTE do dump (que traz
    * .F.): CommandButton solto com .Picture e Themes = .F. nao renderiza o
    * icone, e com Caption vazia o botao vira um retangulo branco. Pelo mesmo
    * motivo eles NUNCA recebem .Enabled = .F. em runtime - botao so-icone
    * desabilitado tambem perde o desenho.
    *
    * Picture SEMPRE transcrita do dump e resolvida por gc_4c_CaminhoIcones -
    * arquivo inexistente nao da erro nenhum, o controle so fica sem icone.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("cmg_4c_Acoes", "CommandGroup")

        WITH THIS.cmg_4c_Acoes
            .ButtonCount = 2

            *-- Buttons(1) = btnSair do legado ("Encerrar", o da DIREITA)
            WITH .Buttons(1)
                .Top           = 5
                .Left          = 81
                .Width         = 75
                .Height        = 75
                .FontName      = "Comic Sans MS"
                .FontSize      = 8
                .FontBold      = .T.
                .FontItalic    = .T.
                .WordWrap      = .T.
                .AutoSize      = .F.
                .Caption       = "Encerrar"
                .Picture       = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
                .Cancel        = .T.
                .MousePointer  = 15
                .ToolTipText   = "[Esc] Sair da Tela"
                .SpecialEffect = 0
                .ForeColor     = RGB(90, 90, 90)
                .BackColor     = RGB(255, 255, 255)
                .Themes        = .F.
                .Visible       = .T.
            ENDWITH

            *-- Buttons(2) = btnImprime do legado ("Imprimir", o da ESQUERDA).
            *-- O "\<" da Caption eh o prefixo de tecla de acesso do VFP (Alt+I)
            *-- e esta transcrito literalmente do dump.
            WITH .Buttons(2)
                .Top           = 5
                .Left          = 5
                .Width         = 75
                .Height        = 75
                .FontName      = "Comic Sans MS"
                .FontSize      = 8
                .FontBold      = .T.
                .FontItalic    = .T.
                .WordWrap      = .T.
                .AutoSize      = .F.
                .Caption       = "\<Imprimir"
                .Picture       = gc_4c_CaminhoIcones + "geral_impressora_60.jpg"
                .MousePointer  = 15
                .ToolTipText   = "Imprimir"
                .SpecialEffect = 0
                .ForeColor     = RGB(90, 90, 90)
                .BackColor     = RGB(255, 255, 255)
                .Themes        = .F.
                .Visible       = .T.
            ENDWITH

            *-- Grupo: geometria DEPOIS dos membros (AutoSize deriva deles)
            .AutoSize      = .T.
            .Width         = 161
            .Height        = 85
            .Top           = -2
            .Left          = 641
            .BackStyle     = 0
            .BorderStyle   = 0
            .BorderColor   = RGB(136, 189, 188)
            .SpecialEffect = 1
            .Themes        = .F.
            .Value         = 0
            .Visible       = .T.
        ENDWITH

        *-- SelTudo do legado - acrescenta linha em branco na grade
        THIS.AddObject("cmd_4c_SelTudo", "CommandButton")
        WITH THIS.cmd_4c_SelTudo
            .Top             = 244
            .Left            = 620
            .Width           = 45
            .Height          = 45
            .FontName        = "Verdana"
            .FontSize        = 8
            .FontBold        = .F.
            .FontItalic      = .F.
            .AutoSize        = .F.
            .Caption         = ""
            .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
            .TabStop         = .F.
            .ToolTipText     = "Inserir"
            .ForeColor       = RGB(36, 84, 155)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .Visible         = .T.
        ENDWITH

        *-- apaga do legado - remove a linha corrente da grade
        THIS.AddObject("cmd_4c_Apaga", "CommandButton")
        WITH THIS.cmd_4c_Apaga
            .Top             = 288
            .Left            = 620
            .Width           = 45
            .Height          = 45
            .FontName        = "Verdana"
            .FontSize        = 8
            .FontBold        = .F.
            .FontItalic      = .F.
            .AutoSize        = .F.
            .Caption         = ""
            .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
            .TabStop         = .F.
            .ToolTipText     = "Excluir"
            .ForeColor       = RGB(36, 84, 155)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .Visible         = .T.
        ENDWITH

        *-- FASE 7/8: liga o Click de cada um dos quatro botoes ao seu handler.
        *-- Fica no FIM deste metodo porque os objetos tem de existir ANTES do
        *-- BINDEVENT - alvo inexistente estoura ja no proprio bind.
        THIS.VincularEventosBotoes()
    ENDPROC

    *==========================================================================
    * CarregarLista - liga a grade ao cursor de contas
    *
    * Equivale ao trecho de bind do Init legado:
    *   thisform.grdCli.RecordSource = []
    *   Create Cursor crConta(...) / Select crConta / Append Blank
    *   thisform.grdCli.RecordSource = [crConta]
    *   thisform.grdCli.column1.ControlSource = [crConta.Iclis]
    *   thisform.grdCli.column2.ControlSource = [crConta.Rclis]
    *
    * O cursor eh criado pelo BO (CriarCursorContas), chamado antes daqui no
    * InicializarForm - este metodo so RELIGA, e por isso serve tambem de
    * funil para toda recarga posterior.
    *
    * PUBLIC de proposito: o harness de teste automatizado chama
    * THIS.oForm.CarregarLista() de FORA da classe, e PEMSTATUS devolve .T.
    * mesmo para metodo PROTECTED - a chamada so falharia em runtime.
    *
    * Ordem obrigatoria: RecordSource -> ControlSource -> largura/cabecalho.
    * Atribuir RecordSource RECALCULA a largura das colunas para o default 90
    * e perde o Caption dos Header, entao o visual eh reaplicado DEPOIS, por
    * FormatarGridLista.
    *
    * ColumnCount fica so em ConfigurarGrade: a grade ja nasce com as 2 colunas
    * e reatribuir ColumnCount RECRIA os objetos Column, descartando tudo que
    * foi configurado neles.
    *==========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lSucesso, loc_cCursor, loc_oGrade, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O" ;
                    AND PEMSTATUS(THIS, "grd_4c_Dados", 5)

                loc_cCursor = THIS.this_oBusinessObject.this_cCursorContas
                loc_oGrade  = THIS.grd_4c_Dados

                IF USED(loc_cCursor)
                    *-- Religa do zero, como o legado faz (RecordSource vazio
                    *-- antes de apontar para o cursor).
                    loc_oGrade.RecordSource = ""

                    *-- NAO reatribuir ColumnCount.
                    loc_oGrade.RecordSource = loc_cCursor

                    loc_oGrade.Column1.ControlSource = loc_cCursor + ".iclis"
                    loc_oGrade.Column2.ControlSource = loc_cCursor + ".rclis"

                    *-- Celulas com Valid proprio (lookup de conta). DEPOIS do
                    *-- bind, porque atribuir RecordSource/ControlSource RESETA
                    *-- Column.CurrentControl/Sparse e a celula deixaria de ser
                    *-- desenhada. O metodo eh idempotente (regra #18).
                    THIS.InstalarCelulasGrade()

                    *-- Largura e cabecalho DEPOIS do bind (RecordSource reseta)
                    THIS.FormatarGridLista(loc_oGrade)

                    *-- Mexer no cursor nao repinta a grade (regra #21)
                    THIS.RepintarGrade()

                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Cursor da grade n" + CHR(227) + ;
                        "o est" + CHR(225) + " aberto."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGIMPFU.CarregarLista")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * FormatarGridLista - reaplica o visual das colunas depois de cada bind
    *
    * Chamado SEMPRE apos mexer em RecordSource/ControlSource, que recalculam
    * Column.Width para o default 90 e zeram o Caption dos Header. Os valores
    * sao os mesmos de ConfigurarGrade (dump do legado): 80 / 360 e
    * "Codigo" / "Nome", centralizados e em cinza 90,90,90.
    *==========================================================================
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF VARTYPE(par_oGrid) = "O"
            WITH par_oGrid
                .Column1.Width            = 80
                .Column1.Header1.Caption  = "C" + CHR(243) + "digo"
                .Column1.Header1.Alignment = 2
                .Column1.Header1.ForeColor = RGB(90, 90, 90)

                .Column2.Width            = 360
                .Column2.Header1.Caption  = "Nome"
                .Column2.Header1.Alignment = 2
                .Column2.Header1.ForeColor = RGB(90, 90, 90)
            ENDWITH

            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * RepintarGrade - funil unico de repintura (GO TOP + Refresh)
    *
    * O legado fecha todo bloco que mexe no cursor com "Go top" e/ou
    * "Thisform.GrdCli.Refresh()". Popular/excluir linha NAO repinta a grade
    * sozinho: sem isto a grade fica visualmente vazia com o cursor cheio, e o
    * sintoma ("a tela nao traz dados") manda o diagnostico para SQL/permissao.
    *
    * PUBLIC: eh o funil que os handlers das proximas fases chamam, e o
    * harness de teste tambem o alcanca de fora.
    *==========================================================================
    PROCEDURE RepintarGrade()
        LOCAL loc_lSucesso, loc_cCursor, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O" ;
                    AND PEMSTATUS(THIS, "grd_4c_Dados", 5)

                loc_cCursor = THIS.this_oBusinessObject.this_cCursorContas

                IF USED(loc_cCursor)
                    SELECT (loc_cCursor)
                    GO TOP IN (loc_cCursor)

                    THIS.grd_4c_Dados.Refresh()
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em FormSIGIMPFU.RepintarGrade")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ===================== FASE 6/8 - LOOKUP DAS CELULAS =====================
    *
    * InstalarCelulasGrade / ObterCelulaConta / ValidarCelulaContaExec /
    * ResolverContaPorCodigo / ResolverContaPorNome / CelulaCodigoKeyPress /
    * CelulaNomeKeyPress / CelulaCodigoDblClick / CelulaNomeDblClick /
    * AbrirLookupConta / AbrirLookupContaExec, mais a classe
    * TextBoxContaImpFu_4c no fim de classes\textboxgridlookup.PRG.
    *==========================================================================

    *==========================================================================
    * InstalarCelulasGrade - poe TextBoxContaImpFu_4c como controle DESENHADO
    * pelas duas colunas da grade (regra #18) e liga F4/F5 e DblClick.
    *
    * POR QUE UM TEXTBOX PROPRIO, e nao BINDEVENT para tudo: a validacao do
    * legado mora no Valid de grdCli.Column1.Text1 / Column2.Text1, e
    * BINDEVENT em "Valid" de TextBox dentro de Column NAO dispara de forma
    * confiavel (regra #46) - so a classe garante que ele rode ao SAIR da
    * celula, que eh o momento do legado. Ja KeyPress e DblClick o BINDEVENT
    * alcanca normalmente, e por isso a afordancia F4/F5 + duplo clique fica
    * aqui (regra #3: o alvo do BINDEVENT tem de ser PUBLIC).
    *
    * NAO usar AfterRowColChange para validar celula: o nColIndex dele eh a
    * coluna de DESTINO, entao sair da coluna 1 entrega 2 e o lookup nunca
    * rodaria (regra #46).
    *
    * Tres propriedades andam juntas e cada uma falha de um jeito diferente:
    *   CurrentControl ausente -> a coluna continua desenhando o Text1 dela e
    *                             o controle NUNCA aparece
    *   Sparse = .T. (default) -> so aparece na linha ATIVA
    *   Column.ReadOnly = .T.  -> aparece e nao aceita clique
    * Column.ReadOnly vem DEPOIS do Grid.ReadOnly (que propaga para as colunas
    * e sobrescreveria) - ver ConfigurarGrade.
    *
    * IDEMPOTENTE, porque eh chamado DUAS vezes: na criacao e a cada revinculo
    * em CarregarLista (atribuir RecordSource/ControlSource RESETA
    * CurrentControl/Sparse). O AddObject so acontece quando o objeto falta; as
    * propriedades e o CurrentControl/Sparse/ReadOnly sao REAPLICADOS sempre -
    * sao idempotentes. O que NUNCA se reatribui eh ".Value": na 2a passada o
    * ControlSource da coluna ja esta ligado e a celula eh o CurrentControl,
    * entao escrever .Value GRAVA NO CURSOR e apagaria a linha em que o usuario
    * estava, sem erro e sem aviso. Como as duas colunas sao CARACTERE
    * (iclis/rclis) e o TextBox ja nasce com .Value = "", nao ha nem o que
    * inicializar.
    *
    * O BINDEVENT tambem so acontece na criacao: religar o mesmo evento a cada
    * revinculo empilharia o handler e abriria DOIS pickers.
    *
    * Visual transcrito do dump (ColumnN.Text1: BorderStyle = 0, Margin = 0,
    * ForeColor = 0,0,0, BackColor = 255,255,255) e MaxLength pela largura da
    * coluna no schema - iclis char(10) / rclis char(50) (regra #19: NUNCA
    * copiar o Width em pixels para o MaxLength).
    *
    * A coluna eh alcancada por Columns(N) NUMERICO: passar o NOME estoura
    * "Invalid subscript reference" (regra #34).
    *==========================================================================
    PROCEDURE InstalarCelulasGrade()
        LOCAL loc_nCol, loc_oCol, loc_oCelula, loc_lNova, loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
                FOR loc_nCol = 1 TO 2
                    loc_oCol  = THIS.grd_4c_Dados.Columns(loc_nCol)
                    loc_lNova = !PEMSTATUS(loc_oCol, "txt_4c_CelConta", 5)

                    IF loc_lNova
                        loc_oCol.AddObject("txt_4c_CelConta", "TextBoxContaImpFu_4c")
                    ENDIF

                    loc_oCelula = loc_oCol.txt_4c_CelConta

                    *-- Reaplicado SEMPRE (idempotente). ".Value" fica de fora.
                    WITH loc_oCelula
                        .this_cPapel = IIF(loc_nCol = 1, "COD", "DESC")
                        .MaxLength   = IIF(loc_nCol = 1, 10, 50)
                        .FontName    = "Tahoma"
                        .FontSize    = 8
                        .BorderStyle = 0
                        .Margin      = 0
                        .ForeColor   = RGB(0, 0, 0)
                        .BackColor   = RGB(255, 255, 255)
                        .Visible     = .T.
                    ENDWITH

                    *-- SO na criacao: religar empilha o handler
                    IF loc_lNova
                        IF loc_nCol = 1
                            BINDEVENT(loc_oCelula, "KeyPress", THIS, "CelulaCodigoKeyPress")
                            BINDEVENT(loc_oCelula, "DblClick", THIS, "CelulaCodigoDblClick")
                        ELSE
                            BINDEVENT(loc_oCelula, "KeyPress", THIS, "CelulaNomeKeyPress")
                            BINDEVENT(loc_oCelula, "DblClick", THIS, "CelulaNomeDblClick")
                        ENDIF
                    ENDIF

                    loc_oCol.CurrentControl = "txt_4c_CelConta"
                    loc_oCol.Sparse         = .F.
                    loc_oCol.ReadOnly       = .F.
                ENDFOR

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em FormSIGIMPFU.InstalarCelulasGrade")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ObterCelulaConta - devolve a celula instalada na coluna par_nColuna
    *
    * Os handlers de KeyPress/DblClick sao alvo de BINDEVENT e NAO recebem o
    * objeto que disparou o evento; cada um sabe de qual coluna veio pelo
    * proprio nome (Codigo = 1, Nome = 2) e pede a celula aqui. Devolve .NULL.
    * quando a celula ainda nao foi instalada, para o chamador nao estourar.
    *==========================================================================
    PROTECTED PROCEDURE ObterCelulaConta(par_nColuna)
        LOCAL loc_oCelula, loc_oCol

        loc_oCelula = .NULL.

        IF VARTYPE(par_nColuna) = "N" AND PEMSTATUS(THIS, "grd_4c_Dados", 5)
            IF BETWEEN(par_nColuna, 1, THIS.grd_4c_Dados.ColumnCount)
                loc_oCol = THIS.grd_4c_Dados.Columns(par_nColuna)

                IF PEMSTATUS(loc_oCol, "txt_4c_CelConta", 5)
                    loc_oCelula = loc_oCol.txt_4c_CelConta
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_oCelula
    ENDPROC

    *==========================================================================
    * ValidarCelulaContaExec - Valid de TextBoxContaImpFu_4c (as DUAS colunas)
    *
    * Transcricao do Valid de grdCli.Column1.Text1 e Column2.Text1 do legado,
    * que sao o mesmo algoritmo em sentidos opostos:
    *   Grupo = ''
    *   If Not Empty(This.Value)
    *       If Not fAcessoContas(Usuar, Grupo, 'C'|'D', This.Value, <cod>, <nome>)
    *           =Messagebox('Acesso Negado!!!', 0+48, '')
    *           This.Value = '' / <o outro campo>.Value = '' / Return .f.
    *       Endif
    *       replace Iclis With <cod>.Value / replace Rclis With <nome>.Value
    *       Select iclis, IdConta from SigCdCli where Iclis = '<valor>'
    *       replace IdConta with fAltBar2de5(ALLTRIM(TmpCli.iclis)) in crConta
    *   Else
    *       <o outro campo>.Value = ''
    *   EndIf
    *
    * Quem distingue a coluna eh this_cPapel, gravado pelo instalador.
    * O valor digitado esta em par_oTxt.Value - no Valid ele ainda NAO chegou
    * ao cursor (regra #46), entao ler o cursor aqui validaria o valor ANTIGO.
    *
    * "Grupo = ''" do legado eh o this_cGrupo do BO, que o Init ja deixa vazio
    * de proposito (consulta sem restringir grupo) - nao se inventa filtro.
    *
    * RETURN .F. mantem o foco na celula, igual ao "Return .f." do legado.
    * RETURN unico, DEPOIS do ENDTRY (regra #1).
    *
    * PUBLIC: eh chamado de FORA da classe (THISFORM.<metodo>, do Valid da
    * celula) - PROTECTED falharia em runtime (regra #51).
    *==========================================================================
    PROCEDURE ValidarCelulaContaExec(par_oTxt)
        LOCAL loc_lValido, loc_cValor, loc_cPapel, loc_oErro

        loc_lValido = .T.

        TRY
            IF VARTYPE(par_oTxt) = "O" AND VARTYPE(THIS.this_oBusinessObject) = "O"
                loc_cValor = ALLTRIM(NVL(par_oTxt.Value, ""))
                loc_cPapel = "COD"

                IF PEMSTATUS(par_oTxt, "this_cPapel", 5)
                    loc_cPapel = UPPER(ALLTRIM(NVL(par_oTxt.this_cPapel, "COD")))
                ENDIF

                IF EMPTY(loc_cValor)
                    *-- ramo Else do legado: esvaziar um campo esvazia o par.
                    *-- A linha inteira eh zerada porque sem codigo nao ha
                    *-- barra, e sem barra a linha nao imprime (o filtro do
                    *-- .lbx eh "!Empty( idconta )"). LimparCampos eh o funil
                    *-- que faz as duas coisas: zera as DUAS celulas (como o
                    *-- legado, que escreve "" no campo irmao) e zera a linha.
                    THIS.LimparCampos()
                ELSE
                    IF loc_cPapel == "DESC"
                        loc_lValido = THIS.ResolverContaPorNome(par_oTxt, loc_cValor)
                    ELSE
                        loc_lValido = THIS.ResolverContaPorCodigo(par_oTxt, loc_cValor)
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGIMPFU.ValidarCelulaContaExec")
        ENDTRY

        RETURN loc_lValido
    ENDPROC

    *==========================================================================
    * ResolverContaPorCodigo - celula "Codigo" (Column1/iclis)
    *
    * Ordem do legado: PRIMEIRO o acesso (fAcessoContas com pTip = 'C' sobre o
    * valor digitado), depois a consulta a SigCdCli. Acesso negado limpa o par
    * e devolve .F. - e aqui limpar EH fiel ao legado, que faz exatamente isso
    * ("This.Value = ''" mais o outro campo); a regra #50 (nunca apagar o
    * digitado) vale para "nao encontrei", nao para "acesso negado".
    *
    * Codigo que NAO existe cai no picker direto, sem MsgAviso e sem apagar o
    * digitado - que vira o filtro de prefixo da busca (regra #50).
    *==========================================================================
    PROTECTED PROCEDURE ResolverContaPorCodigo(par_oTxt, par_cCodigo)
        LOCAL loc_lValido, loc_oBO

        loc_lValido = .T.
        loc_oBO     = THIS.this_oBusinessObject

        IF !loc_oBO.ValidarAcessoConta(par_cCodigo)
            MsgAviso("Acesso Negado!!!", "Aten" + CHR(231) + CHR(227) + "o")
            *-- legado: "This.Value = ''" MAIS o campo irmao zerado. O funil
            *-- LimparCampos faz os dois e ainda zera o idconta da linha.
            THIS.LimparCampos()
            loc_lValido = .F.
        ELSE
            IF loc_oBO.BuscarContaPorCodigo(par_cCodigo)
                *-- os tres REPLACE do legado (Iclis, Rclis e IdConta, esta
                *-- ultima pela fAltBar2de5, que virou GerarCodigoBarras)
                loc_oBO.GravarLinhaConta(loc_oBO.this_cIclis, loc_oBO.this_cRclis)
                par_oTxt.Value = loc_oBO.this_cIclis
                THIS.grd_4c_Dados.Refresh()
            ELSE
                THIS.AbrirLookupConta(par_oTxt)
            ENDIF
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *==========================================================================
    * ResolverContaPorNome - celula "Nome" (Column2/rclis)
    *
    * RECIPROCO de ResolverContaPorCodigo. Aqui a ordem se INVERTE em relacao
    * ao legado, e de proposito: o ramo sem UI de fAcessoContas consulta sempre
    * por a.IClis, inclusive com pTip = 'D' (ver ValidarAcessoConta no BO),
    * entao passar um NOME nao acharia nada e devolveria "acesso negado"
    * indevido. Resolve-se nome -> codigo primeiro e valida-se o CODIGO, que eh
    * a granularidade real do controle de acesso.
    *
    * Nome nao eh unico em SigCdCli: achando mais de um registro o BO devolve
    * .F. e o desempate vai para o picker, em vez de escolher um sozinho.
    *==========================================================================
    PROTECTED PROCEDURE ResolverContaPorNome(par_oTxt, par_cNome)
        LOCAL loc_lValido, loc_oBO

        loc_lValido = .T.
        loc_oBO     = THIS.this_oBusinessObject

        IF loc_oBO.BuscarContaPorNome(par_cNome)
            IF !loc_oBO.ValidarAcessoConta(loc_oBO.this_cIclis)
                MsgAviso("Acesso Negado!!!", "Aten" + CHR(231) + CHR(227) + "o")
                *-- legado: "This.Value = ''" MAIS o campo irmao zerado. O
                *-- funil LimparCampos faz os dois e zera o idconta da linha.
                THIS.LimparCampos()
                loc_lValido = .F.
            ELSE
                loc_oBO.GravarLinhaConta(loc_oBO.this_cIclis, loc_oBO.this_cRclis)
                par_oTxt.Value = loc_oBO.this_cRclis
                THIS.grd_4c_Dados.Refresh()
            ENDIF
        ELSE
            THIS.AbrirLookupConta(par_oTxt)
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *==========================================================================
    * CelulaCodigoKeyPress / CelulaNomeKeyPress - F4/F5 abrem o picker
    *
    * Alvo de BINDEVENT, logo PUBLIC (PROTECTED falha EM SILENCIO - regra #3) e
    * com os DOIS parametros do evento declarados (handler sem parametro ligado
    * a KeyPress estoura a cada tecla).
    *
    * O guard de tecla eh OBRIGATORIO (regra #47): sem ele o picker subiria a
    * CADA caractere digitado e o usuario nunca terminaria de digitar o codigo.
    * F4 = 115, F5 = 116.
    *==========================================================================
    PROCEDURE CelulaCodigoKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF INLIST(par_nKeyCode, 115, 116)
            THIS.AbrirLookupConta(THIS.ObterCelulaConta(1))
        ENDIF
    ENDPROC

    PROCEDURE CelulaNomeKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF INLIST(par_nKeyCode, 115, 116)
            THIS.AbrirLookupConta(THIS.ObterCelulaConta(2))
        ENDIF
    ENDPROC

    *==========================================================================
    * CelulaCodigoDblClick / CelulaNomeDblClick - duplo clique abre o picker
    *
    * Mesma afordancia do F4, pela outra ponta. Alvo de BINDEVENT -> PUBLIC.
    *==========================================================================
    PROCEDURE CelulaCodigoDblClick()
        THIS.AbrirLookupConta(THIS.ObterCelulaConta(1))
    ENDPROC

    PROCEDURE CelulaNomeDblClick()
        THIS.AbrirLookupConta(THIS.ObterCelulaConta(2))
    ENDPROC

    *==========================================================================
    * AbrirLookupConta - FUNIL do picker de contas (as duas colunas)
    *
    * Guarda de reentrancia (regra #37/#47): o picker eh MODAL, tira o foco da
    * celula e com isso pode redisparar o proprio evento que o abriu -
    * empilhando um segundo dialogo. O corpo vive em AbrirLookupContaExec
    * justamente para que a flag seja SEMPRE liberada, inclusive nos RETURN
    * antecipados do corpo.
    *
    * PUBLIC: alcancado por BINDEVENT (KeyPress/DblClick) e pelos resolvedores.
    *==========================================================================
    PROCEDURE AbrirLookupConta(par_oTxt)
        IF THIS.this_lEmLookupConta
            RETURN .F.
        ENDIF

        THIS.this_lEmLookupConta = .T.
        THIS.AbrirLookupContaExec(par_oTxt)
        THIS.this_lEmLookupConta = .F.

        RETURN .T.
    ENDPROC

    *==========================================================================
    * AbrirLookupContaExec - corpo do picker de SigCdCli (iclis / rclis)
    *
    * Substitui o modo LOOKUP de fAcessoContas() do legado (os dois ultimos
    * argumentos, os TextBox), que o projeto proibe: aquele modo faz
    * LIKE '%valor%' mais LOCATE e auto-preenche a celula com o PRIMEIRO
    * registro que CONTEM o texto digitado, ou seja, escolhe a conta sozinho.
    * Aqui quem lista eh o BO (BuscarContasLike), com LIKE 'valor%' de PREFIXO
    * e queda para a lista completa quando o prefixo nao casa nada - para o
    * usuario nunca ficar com um picker vazio.
    *
    * FormBuscaAuxiliar no modo "cursor ja populado" (CREATEOBJECT SEM
    * argumentos, propriedades, mAddColuna e Mostrar): o modo com argumentos no
    * Init refaria a consulta com criterio proprio, e o 1o argumento dele seria
    * o HANDLE da conexao (regra #36) - aqui nao ha consulta a refazer. As duas
    * colunas e os titulos sao os do picker legado (Codigo / Nome).
    *
    * Universo VAZIO nao eh erro e nao se avisa: sem registro nenhum o metodo
    * so NAO abre o dialogo, e o valor digitado FICA (regra #50).
    *
    * O acesso eh reconferido sobre a conta escolhida: o picker do legado
    * (fAcessoContas em modo lookup) so listava conta autorizada, e como este
    * lista SigCdCli inteira, a checagem preserva a mesma garantia. Negado,
    * nada eh gravado e o digitado NAO eh apagado.
    *
    * NAO chamar RepintarGrade aqui: ela faz GO TOP e tiraria o usuario da
    * linha que ele esta editando. Repintar a grade eh Refresh puro.
    *==========================================================================
    PROTECTED PROCEDURE AbrirLookupContaExec(par_oTxt)
        LOCAL loc_oBO, loc_oBusca, loc_cValor, loc_cPapel, loc_cTipo
        LOCAL loc_cCursor, loc_cCodigo, loc_cNome, loc_lOk, loc_oErro

        loc_lOk = .F.

        IF VARTYPE(par_oTxt) = "O" AND VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_oBO    = THIS.this_oBusinessObject
            loc_cValor = ALLTRIM(NVL(par_oTxt.Value, ""))
            loc_cPapel = "COD"

            IF PEMSTATUS(par_oTxt, "this_cPapel", 5)
                loc_cPapel = UPPER(ALLTRIM(NVL(par_oTxt.this_cPapel, "COD")))
            ENDIF

            *-- "C" ordena por codigo, "D" por nome - mesma distincao dos dois
            *-- Valid do legado.
            loc_cTipo   = IIF(loc_cPapel == "DESC", "D", "C")
            loc_cCursor = loc_oBO.this_cCursorBusca

            TRY
                IF loc_oBO.BuscarContasLike(loc_cTipo, loc_cValor)
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")

                    IF VARTYPE(loc_oBusca) = "O"
                        loc_oBusca.this_cCursorDestino  = loc_cCursor
                        loc_oBusca.this_cCampoCodigo    = "iclis"
                        loc_oBusca.this_cCampoDescricao = "rclis"
                        loc_oBusca.this_cTitulo         = "Sele" + CHR(231) + ;
                                                          CHR(227) + "o de Conta"
                        loc_oBusca.mAddColuna("iclis", "", "C" + CHR(243) + "digo")
                        loc_oBusca.mAddColuna("rclis", "", "Nome")

                        IF loc_oBusca.Mostrar()
                            loc_cCodigo = ALLTRIM(NVL(loc_oBusca.cCodigoSelecionado, ""))
                            loc_cNome   = ALLTRIM(NVL(loc_oBusca.cDescricaoSelecionada, ""))

                            IF !EMPTY(loc_cCodigo)
                                IF loc_oBO.ValidarAcessoConta(loc_cCodigo)
                                    loc_oBO.GravarLinhaConta(loc_cCodigo, loc_cNome)
                                    par_oTxt.Value = IIF(loc_cPapel == "DESC", ;
                                                         loc_cNome, loc_cCodigo)
                                    THIS.grd_4c_Dados.Refresh()
                                    loc_lOk = .T.
                                ELSE
                                    MsgAviso("Acesso Negado!!!", ;
                                             "Aten" + CHR(231) + CHR(227) + "o")
                                ENDIF
                            ENDIF
                        ENDIF

                        loc_oBusca.Release()
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                THIS.this_cMensagemErro = loc_oErro.Message
                MsgErro(loc_oErro.Message + CHR(13) + ;
                        "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure, ;
                        "Erro em FormSIGIMPFU.AbrirLookupContaExec")
            ENDTRY

            *-- cursor do picker eh descartavel: fechado SEMPRE, inclusive
            *-- quando o usuario cancelou ou o CATCH disparou.
            loc_oBO.FecharCursor(loc_cCursor)
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * ===================== FASE 7/8 - EVENTOS DOS BOTOES =====================
    *
    * VincularEventosBotoes / BtnImprimirClick / BtnEncerrarClick /
    * BtnInserirLinhaClick / BtnExcluirLinhaClick.
    *
    * Os QUATRO botoes do SIGIMPFU.SCX e o Click de cada um:
    *
    *   cntBotoes.btnImprime -> cmg_4c_Acoes.Buttons(2) -> BtnImprimirClick
    *   cntBotoes.btnSair    -> cmg_4c_Acoes.Buttons(1) -> BtnEncerrarClick
    *   SelTudo              -> cmd_4c_SelTudo          -> BtnInserirLinhaClick
    *   apaga                -> cmd_4c_Apaga            -> BtnExcluirLinhaClick
    *
    * NAO existem BtnIncluirClick / BtnAlterarClick / BtnVisualizarClick /
    * BtnExcluirClick aqui: esses quatro nomes sao a convencao da barra CRUD do
    * frmcadastro, e este SCX herda de "form" PURO - nao declara Grupo_Op, nao
    * tem pcEscolha e nao grava registro em tabela nenhuma (monta uma lista num
    * cursor LOCAL e manda imprimir etiqueta). Criar esses handlers seria
    * inventar botao que o legado nao tem (PILAR 1) ou entregar metodo vazio.
    *
    * Os nomes seguem a ACAO, nao o nome do objeto legado: "SelTudo" NAO
    * seleciona tudo - ele acrescenta UMA linha em branco na grade. E o par
    * Inserir/Excluir age sobre a LINHA da grade, nunca sobre um REGISTRO de
    * tabela, dai o sufixo "Linha" nos dois.
    *==========================================================================

    *==========================================================================
    * VincularEventosBotoes - BINDEVENT do Click dos quatro botoes
    *
    * Botao de CommandGroup eh alcancado por Buttons(N) NUMERICO, e o indice eh
    * o do dump (Command1 = btnSair, Command2 = btnImprime) - NAO a ordem em que
    * eles aparecem na tela, porque btnImprime eh o da ESQUERDA (Left = 5).
    *
    * Chamado UMA VEZ, no fim de ConfigurarBotoes: religar o mesmo evento
    * EMPILHA o handler e um unico clique dispararia a acao duas vezes.
    *
    * PROTECTED porque so ConfigurarBotoes o usa. Os HANDLERS, esses sim, sao
    * PUBLIC: BINDEVENT para metodo PROTECTED falha em SILENCIO (regra #3), e o
    * harness de teste tambem os chama de fora da classe.
    *==========================================================================
    PROTECTED PROCEDURE VincularEventosBotoes()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            BINDEVENT(THIS.cmg_4c_Acoes.Buttons(1), "Click", THIS, "BtnEncerrarClick")
            BINDEVENT(THIS.cmg_4c_Acoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
            BINDEVENT(THIS.cmd_4c_SelTudo,          "Click", THIS, "BtnInserirLinhaClick")
            BINDEVENT(THIS.cmd_4c_Apaga,            "Click", THIS, "BtnExcluirLinhaClick")

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em FormSIGIMPFU.VincularEventosBotoes")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BtnImprimirClick - cntBotoes.btnImprime do legado
    *
    * Legado (btnImprime.Click), transcrito linha a linha:
    *   Select crConta
    *   Go top
    *   Count for !Empty(iclis) to lnTotConta
    *   If lnTotConta = 0
    *       MessageBox("Nenhuma conta informada.",48,"Aviso")
    *       Return .f.
    *   EndIf
    *   Label Form SigImpFu To Printer Prompt NoConsole
    *
    * A contagem eh do BO (ContarContas), que faz o MESMO COUNT - "COUNT ... IN
    * <alias>" nao existe em VFP9, eh SELECT + COUNT. O guard de ZERO eh o do
    * legado, com o MESMO texto e o MESMO icone (48 = MsgAviso).
    *
    * O criterio do guard (iclis preenchido) NAO eh o mesmo que decide o que sai
    * impresso: a condicao de impressao gravada no SigImpFu.lbx eh
    * "!Empty( idconta )", o CODIGO DE BARRAS. Uma linha com codigo digitado mas
    * sem barra (lookup que nao achou a conta) entra na contagem e nao sai na
    * etiqueta. A divergencia eh DO LEGADO e esta transcrita de proposito -
    * "corrigi-la" mudaria o comportamento da tela (PILAR 1).
    *
    * NAO eh preciso forcar a gravacao da celula em edicao antes de contar: o
    * clique no botao tira o foco da celula, o que dispara o Valid dela, e eh
    * esse Valid que grava iclis/rclis/idconta no cursor - exatamente a sequencia
    * do legado.
    *
    * LABEL FORM na forma BARE, igual ao legado. O arquivo eh achado porque
    * gcCaminhoReports esta no SET PATH montado pelo config.prg (medido em
    * 2026-11-18, Erro380); a forma com o caminho entre parenteses, que o projeto
    * usa em REPORT FORM, nao tem equivalente medido em LABEL FORM. Quem da a
    * mensagem util quando o .lbx falta eh o guard ObterCaminhoLabel() abaixo,
    * que monta o caminho COMPLETO a partir de gc_4c_CaminhoReports - sem ele o
    * VFP estouraria um erro cru que nao diz qual arquivo faltou.
    *
    * NOCONSOLE eh valido aqui porque o modo eh TO PRINTER PROMPT. Em LABEL FORM
    * ele eh INCOMPATIVEL com PREVIEW ("PREVIEW clause is not allowed with
    * OFF/NOCONSOLE or TO PRINT/FILE.", medido no Erro383) - esta tela nao tem
    * previa, o legado manda direto para a impressora.
    *
    * Isolamento de locale em volta do LABEL FORM: os layouts legado Fortyus
    * foram desenhados com SET POINT TO "." e REPORTBEHAVIOR 80. A restauracao
    * fica FORA do TRY de proposito - se o LABEL FORM abortar no meio, eh
    * justamente quando o locale ficaria trocado para o resto da sessao.
    * SET("REPORTBEHAVIOR") ja devolve NUMERICO: VAL() nele dispara o erro 11.
    *
    * O menu principal NAO precisa ser refeito aqui: quem corrompe o _MSYSMENU
    * eh o _MREPORT da PREVIA, e este caminho nao abre previa nenhuma.
    *
    * RETURN unico, DEPOIS do ENDTRY (regra #1) - os caminhos de recusa saem
    * pela flag loc_lProsseguir.
    *
    * PUBLIC - alvo de BINDEVENT (regra #3).
    *==========================================================================
    PROCEDURE BtnImprimirClick()
        LOCAL loc_lSucesso, loc_lProsseguir, loc_nTotal, loc_cLabel, loc_cCursor
        LOCAL loc_cPointOrig, loc_cSepOrig, loc_nBehaviorOrig, loc_oErro

        loc_lSucesso    = .F.
        loc_lProsseguir = .T.
        loc_cCursor     = ""

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            MsgErro("O objeto de neg" + CHR(243) + "cio n" + CHR(227) + "o est" + ;
                    CHR(225) + " dispon" + CHR(237) + "vel.", "Imprimir")
            loc_lProsseguir = .F.
        ENDIF

        *-- Guard do legado: nada a imprimir aborta ANTES de chamar a impressora
        IF loc_lProsseguir
            loc_nTotal = THIS.this_oBusinessObject.ContarContas()

            IF loc_nTotal = 0
                MsgAviso("Nenhuma conta informada.", "Aviso")
                loc_lProsseguir = .F.
            ENDIF
        ENDIF

        *-- Existencia do .lbx, com o nome do arquivo na mensagem
        IF loc_lProsseguir
            loc_cLabel = THIS.this_oBusinessObject.ObterCaminhoLabel()

            IF EMPTY(loc_cLabel)
                MsgErro(THIS.this_oBusinessObject.this_cMensagemErro, "Imprimir")
                loc_lProsseguir = .F.
            ENDIF
        ENDIF

        *-- O .lbx le a WORK AREA CORRENTE: as expressoes dele sao "iclis",
        *-- "rclis" e "idconta" SEM prefixo de alias (medido no .LBT), entao o
        *-- cursor da grade tem de estar aberto E selecionado.
        IF loc_lProsseguir
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorContas

            IF !USED(loc_cCursor)
                MsgErro("O cursor da grade de contas n" + CHR(227) + "o est" + ;
                        CHR(225) + " aberto.", "Imprimir")
                loc_lProsseguir = .F.
            ENDIF
        ENDIF

        IF loc_lProsseguir
            loc_cPointOrig    = SET("POINT")
            loc_cSepOrig      = SET("SEPARATOR")
            loc_nBehaviorOrig = SET("REPORTBEHAVIOR")

            TRY
                SELECT (loc_cCursor)
                GO TOP IN (loc_cCursor)

                SET POINT TO "."
                SET SEPARATOR TO ","
                SET REPORTBEHAVIOR 80

                LABEL FORM SigImpFu TO PRINTER PROMPT NOCONSOLE

                loc_lSucesso = .T.
            CATCH TO loc_oErro
                THIS.this_cMensagemErro = loc_oErro.Message
                MsgErro(loc_oErro.Message + CHR(13) + ;
                        "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure, ;
                        "Erro em FormSIGIMPFU.BtnImprimirClick")
            ENDTRY

            SET POINT TO (loc_cPointOrig)
            SET SEPARATOR TO (loc_cSepOrig)
            SET REPORTBEHAVIOR (loc_nBehaviorOrig)

            *-- O COUNT e o LABEL FORM varrem o cursor inteiro e deixam o
            *-- ponteiro em EOF; a grade esta ligada a ESSE mesmo cursor, entao
            *-- sem repintar ela fica exibindo linha vazia. Aqui o funil
            *-- RepintarGrade (GO TOP + Refresh) eh o certo - o legado tambem
            *-- deixa a grade no topo ("Go top").
            THIS.RepintarGrade()
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BtnEncerrarClick - cntBotoes.btnSair do legado
    *
    * Legado (btnSair.Click): Thisform.Release()
    *
    * Unica saida da tela: o SCX tem TitleBar = 0 e ControlBox = .F., e este
    * botao eh o Cancel = .T. do grupo, isto eh, ESC tambem cai nele.
    *
    * SEM TRY/CATCH de proposito: Release() DESTROI o form, entao um CATCH
    * rodaria sobre objeto ja morto - e nao ha aqui nada que possa falhar.
    *
    * PUBLIC - alvo de BINDEVENT (regra #3).
    *==========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    * BtnInserirLinhaClick - SelTudo do legado ("Inserir", ao lado da grade)
    *
    * Legado (SelTudo.Click):
    *   Select crConta
    *   Locate For Iclis = " "
    *   If Eof() / Append Blank / Endif
    *   Thisform.GrdCli.Column1.SetFocus()
    *
    * O LOCATE + APPEND esta no BO (AdicionarLinhaConta), que reaproveita a
    * linha em branco quando ja existe uma e so anexa quando nao ha nenhuma -
    * por isso clicar varias vezes nao enche a grade de linhas vazias.
    *
    * Refresh DIRETO, e NAO THIS.RepintarGrade(): o funil faz GO TOP, e aqui o
    * ponteiro tem de FICAR na linha em branco recem-localizada/criada - eh nela
    * que o SetFocus poe o usuario para digitar. Rebobinar a grade jogaria o
    * cursor na linha 1 e o usuario digitaria POR CIMA da primeira conta.
    *
    * SetFocus na Column1, igual ao legado: a coluna do CODIGO eh por onde o
    * fluxo comeca (o Valid dela resolve o nome e o codigo de barras).
    *
    * PUBLIC - alvo de BINDEVENT (regra #3).
    *==========================================================================
    PROCEDURE BtnInserirLinhaClick()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("O objeto de neg" + CHR(243) + "cio n" + CHR(227) + "o est" + ;
                        CHR(225) + " dispon" + CHR(237) + "vel.", "Inserir")
            ELSE
                IF THIS.this_oBusinessObject.AdicionarLinhaConta()
                    IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
                        THIS.grd_4c_Dados.Refresh()
                        THIS.grd_4c_Dados.Columns(1).SetFocus()
                    ENDIF

                    loc_lSucesso = .T.
                ELSE
                    *-- Recusa nunca muda (regra #9): a unica prevista eh o
                    *-- cursor fechado, e o BO ja deixa o texto pronto em
                    *-- this_cMensagemErro.
                    IF !EMPTY(THIS.this_oBusinessObject.this_cMensagemErro)
                        MsgErro(THIS.this_oBusinessObject.this_cMensagemErro, "Inserir")
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGIMPFU.BtnInserirLinhaClick")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BtnExcluirLinhaClick - apaga do legado ("Excluir", ao lado da grade)
    *
    * Legado (apaga.Click):
    *   Select crConta
    *   If Eof() Or Bof() / Return / Endif
    *   Select crConta
    *   Delete
    *   Thisform.GrdCli.Refresh()
    *
    * Apaga a LINHA da grade, nunca um REGISTRO de tabela: esta tela nao
    * persiste nada - SigCdCli eh so CONSULTADA, para resolver codigo/nome.
    *
    * A guarda "If Eof() Or Bof() / Return" fica dentro de ExcluirLinhaAtual,
    * que nesse caso devolve .F. SEM mensagem - igual ao Return mudo do legado.
    * Por isso o .F. daqui nao gera aviso: "nao ha linha para apagar" nao eh
    * erro.
    *
    * Refresh DIRETO, e NAO THIS.RepintarGrade(): o legado fecha com
    * "GrdCli.Refresh()" e SEM "Go top", mantendo o usuario na regiao da grade
    * em que ele estava trabalhando.
    *
    * PUBLIC - alvo de BINDEVENT (regra #3).
    *==========================================================================
    PROCEDURE BtnExcluirLinhaClick()
        LOCAL loc_lSucesso, loc_cCursor, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("O objeto de neg" + CHR(243) + "cio n" + CHR(227) + "o est" + ;
                        CHR(225) + " dispon" + CHR(237) + "vel.", "Excluir")
            ELSE
                loc_cCursor = THIS.this_oBusinessObject.this_cCursorContas

                IF !USED(loc_cCursor)
                    MsgErro("O cursor da grade de contas n" + CHR(227) + "o est" + ;
                            CHR(225) + " aberto.", "Excluir")
                ELSE
                    IF THIS.this_oBusinessObject.ExcluirLinhaAtual()
                        IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
                            THIS.grd_4c_Dados.Refresh()
                        ENDIF

                        loc_lSucesso = .T.
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGIMPFU.BtnExcluirLinhaClick")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ================= FASE 8/8 - CONSOLIDACAO FINAL =========================
    *
    * Fecha a migracao com os metodos de apoio que o restante da tela usa como
    * FUNIL: a transferencia tela <-> Business Object (FormParaBO/BOParaForm),
    * a limpeza do par de celulas (LimparCampos), o controle de editabilidade
    * da grade (HabilitarCampos), a reposicao de estado (AjustarBotoesPorModo)
    * e o caminho de Cancelar/[Esc] (BtnCancelarClick).
    *
    * O QUE ESTA TELA NAO TEM, e por que nao se inventa aqui:
    *
    *   BtnSalvarClick / BtnConfirmarClick - esta tela NAO PERSISTE NADA. O
    *   legado nao tem btnSalvar, btnGravar nem mGravaDados: SigCdCli eh
    *   apenas CONSULTADA (para resolver codigo -> nome -> codigo de barras) e
    *   a lista montada vive num cursor LOCAL, que termina junto com a tela. O
    *   botao de acao do legado eh o btnImprime, cujo handler
    *   (BtnImprimirClick) ja foi entregue na Fase 7.
    *
    *   BtnBuscarClick - nao ha botao de busca no dump. A busca de conta desta
    *   tela eh o picker das CELULAS da grade, acionado por F4/F5, duplo clique
    *   ou codigo nao encontrado, e seu funil (AbrirLookupConta) ja foi
    *   entregue na Fase 6.
    *
    *   BtnIncluirClick / BtnAlterarClick / BtnVisualizarClick /
    *   BtnExcluirClick - o conjunto CRUD de cadastro nao existe neste SCX. O
    *   que existe sao os dois botoes de LINHA DE GRADE (SelTudo = inserir
    *   linha, apaga = excluir linha), cujos handlers tem o nome da acao real
    *   que executam - BtnInserirLinhaClick / BtnExcluirLinhaClick, Fase 7.
    *==========================================================================

    *==========================================================================
    * FormParaBO - leva a linha em edicao da grade para o Business Object
    *
    * Eh a transcricao dos REPLACE que o Valid das duas colunas do legado faz,
    * reunidos num funil unico:
    *   replace Iclis   With ThisForm.grdCli.column1.text1.Value
    *   replace Rclis   With ThisForm.grdCli.column2.text1.Value
    *   replace IdConta with fAltBar2de5(ALLTRIM(TmpCli.iclis)) in crConta
    *
    * A FONTE eh a CELULA, nao o cursor - exatamente como no legado, que usa o
    * .Value dos TextBox. No Valid o valor digitado ainda NAO chegou ao cursor
    * (regra #46), entao ler o cursor gravaria o valor ANTIGO. O cursor entra
    * so como ponto de partida, para a coluna que o usuario nao tocou: quem le
    * a linha corrente eh o proprio BO (CarregarDoCursor), e o que estiver
    * digitado na celula PREVALECE sobre ele.
    *
    * Os tres REPLACE ficam no BO (GravarLinhaConta), que ja aplica o LEFT()
    * pela largura de cada coluna - iclis char(10) / rclis char(50) - e deriva
    * o codigo de barras por GerarCodigoBarras (a fAltBar2de5 do legado).
    *
    * Celula ainda nao instalada devolve .NULL. (ver ObterCelulaConta), e por
    * isso cada lado eh guardado por VARTYPE antes de ser lido.
    *
    * PROTECTED, e nao por escolha deste form: FormBase ja declara o hook
    * FormParaBO como PROTECTED, e em VFP9 o PROTECTED da classe BASE PREVALECE
    * sobre o override sem modificador (medido no Erro199 / regra #51) - chamar
    * de fora estouraria "Property FORMPARABO is not found." O modificador fica
    * EXPLICITO aqui para que a assinatura nao minta sobre o escopo real.
    * Quem aciona eh FormBase.Salvar() e os metodos deste proprio form.
    *
    * RETURN unico, DEPOIS do ENDTRY (regra #1).
    *==========================================================================
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_lSucesso, loc_oBO, loc_cCursor, loc_oCelCod, loc_oCelNome
        LOCAL loc_cCodigo, loc_cNome, loc_oErro

        loc_lSucesso = .F.

        TRY
            loc_oBO = THIS.this_oBusinessObject

            IF VARTYPE(loc_oBO) = "O"
                loc_cCursor = loc_oBO.this_cCursorContas

                IF USED(loc_cCursor)
                    *-- Ponto de partida: o que JA esta gravado na linha
                    *-- corrente. Cobre a coluna que o usuario nao editou.
                    loc_oBO.CarregarDoCursor(loc_cCursor)

                    loc_cCodigo = ALLTRIM(loc_oBO.this_cIclis)
                    loc_cNome   = ALLTRIM(loc_oBO.this_cRclis)

                    *-- O DIGITADO prevalece (legado: .Value dos TextBox)
                    loc_oCelCod  = THIS.ObterCelulaConta(1)
                    loc_oCelNome = THIS.ObterCelulaConta(2)

                    IF VARTYPE(loc_oCelCod) = "O"
                        loc_cCodigo = ALLTRIM(NVL(loc_oCelCod.Value, ""))
                    ENDIF

                    IF VARTYPE(loc_oCelNome) = "O"
                        loc_cNome = ALLTRIM(NVL(loc_oCelNome.Value, ""))
                    ENDIF

                    *-- Os tres REPLACE do legado (iclis, rclis e idconta)
                    loc_lSucesso = loc_oBO.GravarLinhaConta(loc_cCodigo, loc_cNome)

                    IF !loc_lSucesso AND !EMPTY(loc_oBO.this_cMensagemErro)
                        MsgErro(loc_oBO.this_cMensagemErro, "Grade de contas")
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = "Cursor da grade n" + CHR(227) + ;
                        "o est" + CHR(225) + " aberto."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGIMPFU.FormParaBO")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BOParaForm - traz a linha corrente do cursor de volta para as celulas
    *
    * Reciproco do FormParaBO, e tambem transcricao do legado: o Valid das duas
    * colunas escreve nos DOIS TextBox depois de resolver a conta
    *   ThisForm.grdCli.column1.text1.Value = ...
    *   ThisForm.grdCli.column2.text1.Value = ...
    * que eh o que a fAcessoContas em modo lookup fazia por conta propria.
    *
    * Quem LE a linha eh o BO (CarregarDoCursor) - este metodo so ESPELHA as
    * propriedades resultantes nas celulas e repinta a grade.
    *
    * Escrever .Value numa celula que eh o CurrentControl da coluna GRAVA no
    * cursor, porque ela esta ligada ao ControlSource. Aqui isso eh inofensivo
    * e proposital: o valor escrito acabou de ser LIDO dessa MESMA linha, entao
    * o cursor recebe de volta o que ja tinha. Eh por essa razao que
    * InstalarCelulasGrade, que roda ANTES de haver linha em foco, nunca toca
    * em .Value.
    *
    * PROTECTED pelo mesmo motivo do FormParaBO: o hook ja eh PROTECTED em
    * FormBase e isso PREVALECE sobre o override (regra #51). Quem aciona eh
    * FormBase.Cancelar() e os metodos deste proprio form.
    *==========================================================================
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_lSucesso, loc_oBO, loc_cCursor, loc_oCelCod, loc_oCelNome
        LOCAL loc_oErro

        loc_lSucesso = .F.

        TRY
            loc_oBO = THIS.this_oBusinessObject

            IF VARTYPE(loc_oBO) = "O"
                loc_cCursor = loc_oBO.this_cCursorContas

                IF USED(loc_cCursor)
                    IF loc_oBO.CarregarDoCursor(loc_cCursor)
                        loc_oCelCod  = THIS.ObterCelulaConta(1)
                        loc_oCelNome = THIS.ObterCelulaConta(2)

                        IF VARTYPE(loc_oCelCod) = "O"
                            loc_oCelCod.Value = loc_oBO.this_cIclis
                        ENDIF

                        IF VARTYPE(loc_oCelNome) = "O"
                            loc_oCelNome.Value = loc_oBO.this_cRclis
                        ENDIF

                        IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
                            THIS.grd_4c_Dados.Refresh()
                        ENDIF

                        loc_lSucesso = .T.
                    ENDIF
                ELSE
                    THIS.this_cMensagemErro = "Cursor da grade n" + CHR(227) + ;
                        "o est" + CHR(225) + " aberto."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGIMPFU.BOParaForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * LimparCampos - zera o PAR de celulas e a linha corrente da grade
    *
    * Legado (ramo de acesso negado e ramo Else do Valid das duas colunas):
    *   This.Value = ""
    *   ThisForm.grdCli.column<N>.text1.Value = ""
    * e, no novo sistema, tambem o idconta da linha - sem codigo nao ha barra,
    * e sem barra a linha nao sai impressa (a condicao do SigImpFu.lbx eh
    * "!Empty( idconta )").
    *
    * As celulas vem ANTES do LimparLinhaConta, na ordem do legado: elas estao
    * ligadas ao ControlSource, entao escrever "" nelas ja propaga para
    * iclis/rclis; o LimparLinhaConta fecha zerando tambem o idconta, que nao
    * tem celula na tela.
    *
    * NAO apaga linha da grade nem registro de tabela: quem exclui a LINHA eh
    * BtnExcluirLinhaClick (apaga do legado).
    *
    * PROTECTED pelo mesmo motivo do FormParaBO: o hook ja eh PROTECTED em
    * FormBase e isso PREVALECE sobre o override (regra #51). Eh o FUNIL de
    * limpeza do par: alem de FormBase.Novo()/Excluir(), quem aciona sao os
    * tres pontos do Valid das celulas que o legado limpa - o ramo Else
    * (campo esvaziado) e os dois ramos de "Acesso Negado!!!".
    *==========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_lSucesso, loc_oBO, loc_oCelCod, loc_oCelNome, loc_oErro

        loc_lSucesso = .F.

        TRY
            loc_oBO = THIS.this_oBusinessObject

            loc_oCelCod  = THIS.ObterCelulaConta(1)
            loc_oCelNome = THIS.ObterCelulaConta(2)

            IF VARTYPE(loc_oCelCod) = "O"
                loc_oCelCod.Value = ""
            ENDIF

            IF VARTYPE(loc_oCelNome) = "O"
                loc_oCelNome.Value = ""
            ENDIF

            IF VARTYPE(loc_oBO) = "O"
                loc_oBO.LimparLinhaConta()
            ENDIF

            IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
                THIS.grd_4c_Dados.Refresh()
            ENDIF

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGIMPFU.LimparCampos")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * HabilitarCampos - liga/desliga a edicao da grade
    *
    * A UNICA superficie editavel desta tela sao as duas colunas da grade (o
    * SCX nao tem TextBox fora dela), entao o metodo age sobre o Grid, sobre as
    * duas Column e sobre a celula instalada em cada uma.
    *
    * ORDEM OBRIGATORIA: Grid.ReadOnly ANTES de Column.ReadOnly - o do Grid
    * PROPAGA para as colunas e sobrescreveria o que fosse posto antes dele.
    *
    * Os DOIS botoes avulsos (cmd_4c_SelTudo / cmd_4c_Apaga) NAO entram aqui:
    * sao so-icone (Caption vazia no dump) e CommandButton so-icone com
    * .Enabled = .F. deixa de desenhar o icone, virando um retangulo branco.
    * Os botoes da barra de acao (Imprimir / Encerrar) tambem nao: o legado
    * nunca os desabilita - a recusa do Imprimir eh o guard "Nenhuma conta
    * informada." DENTRO do Click, e o Encerrar eh a unica saida da tela
    * (TitleBar = 0 / ControlBox = .F.), que nao pode ficar inacessivel.
    *
    * par_lHabilitar ausente vale .T.: o estado normal desta tela eh editavel
    * desde a abertura (Create Cursor + Append Blank no Init do legado).
    *
    * PUBLIC: chamado de fora pelo harness de teste (regra #51).
    *==========================================================================
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lSucesso, loc_lHabilitar, loc_nCol, loc_oCol, loc_oCelula
        LOCAL loc_oErro

        loc_lSucesso   = .F.
        loc_lHabilitar = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .T.)

        TRY
            IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
                *-- Grid ANTES das Column (propaga para elas)
                THIS.grd_4c_Dados.ReadOnly = !loc_lHabilitar

                FOR loc_nCol = 1 TO 2
                    loc_oCol = THIS.grd_4c_Dados.Columns(loc_nCol)
                    loc_oCol.ReadOnly = !loc_lHabilitar

                    loc_oCelula = THIS.ObterCelulaConta(loc_nCol)

                    IF VARTYPE(loc_oCelula) = "O"
                        loc_oCelula.ReadOnly = !loc_lHabilitar
                    ENDIF
                ENDFOR

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGIMPFU.HabilitarCampos")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * AjustarBotoesPorModo - repoe o estado de trabalho da tela
    *
    * Esta tela tem UM modo so. O legado cria o cursor e ja anexa uma linha em
    * branco no Init (Create Cursor crConta / Append Blank) e poe o foco na
    * primeira coluna: a grade nasce editavel e NUNCA sai desse estado - nao ha
    * Lista/Dados, nao ha Visualizar, e nenhum botao do SCX eh desabilitado em
    * momento algum.
    *
    * Por isso o metodo nao tem DO CASE de modo: ele NORMALIZA o modo e REPOE a
    * editabilidade da grade (regra #40 - quem mexe no estado da tela tem de
    * reconduzi-la ao estado de trabalho num funil unico, em vez de deixar cada
    * botao lembrar disso). Nenhum botao eh desabilitado aqui, pelos motivos
    * detalhados em HabilitarCampos.
    *
    * PUBLIC: chamado de fora pelo harness de teste (regra #51).
    *==========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            THIS.this_cModoAtual = "INCLUIR"
            loc_lSucesso = THIS.HabilitarCampos(.T.)
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGIMPFU.AjustarBotoesPorModo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BtnCancelarClick - caminho de Cancelar/[Esc] da tela
    *
    * No legado o Cancelar NAO eh um botao proprio: o btnSair do cntBotoes vem
    * com "Command1.Cancel = .T." e ToolTipText "[Esc] Sair da Tela", ou seja, a
    * tecla Esc cai nele e o Click dele eh "Thisform.Release()". Cancelar e
    * Encerrar sao, nesta tela, a MESMA acao - por isso este metodo delega ao
    * handler ja entregue na Fase 7 em vez de duplicar a logica, mantendo uma
    * unica porta de saida.
    *
    * Nao existe aqui o "cancelar edicao" dos cadastros: esta tela nao abre
    * registro para edicao e nao grava nada em tabela - a lista montada vive num
    * cursor LOCAL, que o Destroy fecha junto com o form - logo, nao existe
    * gravacao em aberto que pudesse ser desfeita.
    *
    * PUBLIC: chamado de fora pelo harness de teste (regra #51).
    *==========================================================================
    PROCEDURE BtnCancelarClick()
        THIS.BtnEncerrarClick()
    ENDPROC

    *==========================================================================
    * TornarControlesVisiveis - AddObject cria todo controle com Visible = .F.
    *
    * Percorre recursivamente containers e PageFrames. Esta tela NAO tem
    * container que nasce oculto no legado (nenhum objeto do SIGIMPFU.SCX
    * declara Visible = .F.), entao nao ha lista de excecao a filtrar.
    *
    * Recebe o container como PARAMETRO (nunca sem argumento).
    *==========================================================================
    PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_nP, loc_oObjeto, loc_lSucesso

        loc_lSucesso = .F.

        IF VARTYPE(par_oContainer) = "O" AND PEMSTATUS(par_oContainer, "ControlCount", 5)
            FOR loc_nI = 1 TO par_oContainer.ControlCount
                loc_oObjeto = par_oContainer.Controls(loc_nI)

                IF VARTYPE(loc_oObjeto) = "O"
                    IF PEMSTATUS(loc_oObjeto, "Visible", 5)
                        loc_oObjeto.Visible = .T.
                    ENDIF

                    *-- PageFrame expoe os filhos por Pages(), nao por Controls()
                    IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
                        FOR loc_nP = 1 TO loc_oObjeto.PageCount
                            THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
                        ENDFOR
                    ELSE
                        IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
                            THIS.TornarControlesVisiveis(loc_oObjeto)
                        ENDIF
                    ENDIF
                ENDIF
            ENDFOR

            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Destroy - libera o cursor da grade e o Business Object
    *
    * Ordem obrigatoria: desfazer o bind da grade ANTES de fechar o alias,
    * senao o Grid fica apontando para alias morto. O cursor da grade eh
    * fechado aqui (e nao no BO) justamente porque quem o tem ligado eh o
    * Grid deste form.
    *
    * DODEFAULT() na ULTIMA linha: FormBase.Destroy() refaz os popups de
    * _MSYSMENU, que o VFP9 deixa com cache visual corrompido depois de todo
    * form modal - sem isso o menu principal abre com "menos telas".
    *==========================================================================
    PROCEDURE Destroy()
        LOCAL loc_cCursor, loc_oErro

        TRY
            IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
                THIS.grd_4c_Dados.RecordSource = ""
            ENDIF

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                loc_cCursor = THIS.this_oBusinessObject.this_cCursorContas
                THIS.this_oBusinessObject.FecharCursor(loc_cCursor)
            ENDIF
        CATCH TO loc_oErro
            *-- Falha ao liberar recurso no fechamento nao deve impedir o
            *-- fechamento, mas tambem nao pode ser engolida (regra #9).
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em FormSIGIMPFU.Destroy")
        ENDTRY

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
