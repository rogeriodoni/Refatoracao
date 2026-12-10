*==============================================================================
* FORMSIGATACS.PRG
* Formulario operacional: Acompanhamento do Sac
* Origem legada: SigAtAcs.SCX (form generico - OPERACIONAL, sem PageFrame)
* Herda de FormBase
*
* Layout do legado: tela unica (sem Page1=Lista/Page2=Dados). Faixa de
* cabecalho (cntSombra) + filtros (Classificacao/OptionGroup/datas) + grade
* de apuracao (Grid1) + barra de botoes (Commandgroup1: Excel/Consulta/
* Encerrar), todos filhos diretos do form. Mapeamento: tasks\task834\
* mapeamento.json.
*
* FASE 3/8 - Estrutura Base: DEFINE CLASS, Init/InicializarForm, container
* de cabecalho.
* FASE 4/8 - Filtros (Classificacao/Situacao/datas), grade de apuracao
* (grd_4c_Dados) e barra de botoes (cmg_4c_Botoes: Excel/Consulta/Encerrar),
* com CarregarDados() bindando as colunas fixas + dinamicas.
* FASE 5/8 - Campos principais: os 5 campos de entrada do legado (getClass +
* as 4 datas) recebem as propriedades da classe fwget do Framework que o
* dump nao repete por serem herdadas (FontName/FontSize Tahoma 8,
* Format = "K", DisabledBackColor 192,192,192, DisabledForeColor 0,0,0,
* Themes = .F. - ver docs\FRAMEWORK_class_codigo_fonte.txt, classe fwget);
* TabIndex de TODOS os controles transcrito do dump (ordem de tabulacao eh
* PILAR 1 e so faz sentido inteira); Caption de Say1/Say6 corrigido para
* CHR(224) (a-grave, o separador "de ... a ..." do legado - estava "a" sem
* acento); AutoSize = .F. nos Label/OptionButton que o dump declara
* AutoSize = .T., com Width/Height do dump (regra #23 - AutoSize eh no-op
* em controle criado por AddObject).
* FASE 6/8 - Lookup de Classificacao completo: o legado (getClass.Valid)
* abre o browse com TRES colunas (Codigos/Descs/Prazos, mascara "99999" no
* Prazo) e zera o campo quando o usuario cancela (This.Value =
* Iif(Lastkey()=27,'',crListaRemota.Codigos)). O helper generico
* AbrirLookupCanonico (2 colunas) nao cobre isto - AbrirLookupClasse() usa
* o Pattern A manual (CREATEOBJECT("FormBuscaAuxiliar") + mAddColuna x3)
* sobre o cursor_4c_Busca que THIS.this_oBusinessObject.ValidarClasse() ja
* deixa populado com a lista completa, e zera THIS.txt_4c_Classe.Value
* quando this_lSelecionou = .F. (equivalente ao ESC do legado).
* FASE 8/8 - Consolidacao final. Legado sem CRUD e sem botao de gravar em
* tabela (os 3 handlers de Commandgroup1 - Excel/Consulta/Encerrar - ja
* foram portados nas fases 6/7); FormParaBO()/BOParaForm() ja cobrem os 6
* filtros da tela. Duas decisoes de porte documentadas aqui:
*   - PROCEDURE Load do legado ("=fConfigGeral()") NAO PORTADA - mesma
*     decisao de FormSIGPRVTX/FormSigPrTar/FormSigMvMen/FormSigMvExp.
*     fConfigGeral era funcao GLOBAL de inicializacao da aplicacao legado;
*     na arquitetura nova esse papel eh de start\config.prg, que roda uma
*     vez no startup. O wrapper utils\fconfiggeral.prg existe so para o
*     p-code dos VCX legado que ainda o chamam (regra #27 CLAUDE.md) -
*     codigo nosso nao o chama de novo por form.
*   - A guarda de conexao do Init legado (".poDatamgr =
*     CreateObject('fSqlConector',...)" + "If Not .poDatamgr.pnIdconn>0")
*     nao tem equivalente por form na arquitetura nova: BusinessBase usa o
*     handle global gnConnHandle, ja validado no startup da aplicacao -
*     mesma decisao de Formsigmvpen.InicializarForm().
*==============================================================================

DEFINE CLASS FormSigAtAcs AS FormBase

    *-- Dimensoes canonicas para tela de apuracao com grade dinamica
    *-- (legado: 684 x 500 - ver analise.json)
    Width        = 1000
    Height       = 600
    Caption      = ""
    AutoCenter   = .T.
    ShowTips     = .T.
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
    DataSession  = 2

    *-- Titulo do form (legado: SIGATACS.Caption)
    this_cTituloForm = "Acompanhamento do Sac"

    *-- Guarda de reentrancia do lookup de Classificacao (regra #37/#47)
    this_lEmLookupClasse = .F.

    *-- Ultimo valor validado em ValidarClasseLostFocus (guarda de
    *-- valor-nao-mudou: Valid do legado so dispara quando o valor MUDA,
    *-- LostFocus dispara SEMPRE)
    this_cUltimoValidarClasseLostFocusValidado = ""

    *--------------------------------------------------------------------------
    * Init - DODEFAULT() ja chama InicializarForm() atraves de FormBase.Init()
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria o Business Object e monta o layout da tela
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigAtAcsBO")

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
                THIS.ConfigurarPageFrame()
                THIS.TornarControlesVisiveis(THIS)
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao criar SigAtAcsBO. VARTYPE retornou: " + ;
                        VARTYPE(THIS.this_oBusinessObject), "Erro")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + " LN=" + TRANSFORM(loc_oErro.LineNo) + ;
                    " PROC=" + loc_oErro.Procedure, "Erro InicializarForm")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - Entry point de layout. Este form OPERACIONAL nao
    * usa PageFrame (tela unica com controles diretos sobre THIS) - os nomes
    * ConfigurarPaginaLista/ConfigurarPaginaDados sao mantidos para
    * homogeneidade com o restante do pipeline de migracao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.ConfigurarPaginaLista()
        THIS.ConfigurarPaginaDados()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - Monta a faixa de cabecalho, os filtros
    * (Classificacao/Situacao/datas), a grade de apuracao (colunas dinamicas,
    * bindadas em CarregarDados apos THIS.this_oBusinessObject.Apurar()) e a
    * barra de botoes (Excel/Consulta/Encerrar - legado: Commandgroup1).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        THIS.ConfigurarCabecalho()
        THIS.ConfigurarFiltros()
        THIS.ConfigurarGrid()
        THIS.ConfigurarBotoes()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - Form operacional de tela unica: nao ha Page2
    * nem campos de edicao de registro. Aqui fica o wiring de eventos
    * (BINDEVENT) dos campos de filtro e dos botoes de acao criados em
    * ConfigurarPaginaLista.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        BINDEVENT(THIS.txt_4c_Classe, "LostFocus", THIS, "ValidarClasseLostFocus")
        BINDEVENT(THIS.obj_4c_Situacao, "InteractiveChange", THIS, "AjustarCamposPorSituacao")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnExcelClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnConsultarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCabecalho - Faixa escura com o titulo (legado: cntSombra)
    * Mapeamento (tasks\task834\mapeamento.json):
    *   SIGATACS.cntSombra            -> cnt_4c_Sombra
    *   SIGATACS.cntSombra.lblSombra  -> lbl_4c_LblSombra
    *   SIGATACS.cntSombra.lblTitulo  -> lbl_4c_LblTitulo
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCabecalho()
        LOCAL loc_oCab

        THIS.AddObject("cnt_4c_Sombra", "Container")
        WITH THIS.cnt_4c_Sombra
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackStyle   = 1
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
        loc_oCab = THIS.cnt_4c_Sombra

        loc_oCab.AddObject("lbl_4c_LblSombra", "Label")
        WITH loc_oCab.lbl_4c_LblSombra
            .Top       = 18
            .Left      = 10
            .Width     = loc_oCab.Width - 20
            .Height    = 40
            .AutoSize  = .F.
            .WordWrap  = .T.
            .Alignment = 0
            .BackStyle = 0
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 18
            .ForeColor = RGB(0, 0, 0)
            .Caption   = THIS.Caption
        ENDWITH

        loc_oCab.AddObject("lbl_4c_LblTitulo", "Label")
        WITH loc_oCab.lbl_4c_LblTitulo
            .Top       = 17
            .Left      = 10
            .Width     = loc_oCab.Width - 20
            .Height    = 46
            .AutoSize  = .F.
            .WordWrap  = .T.
            .Alignment = 0
            .BackStyle = 0
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 18
            .ForeColor = RGB(255, 255, 255)
            .Caption   = THIS.Caption
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarFiltros - Campos de filtro da apuracao (legado: filhos
    * diretos de SIGATACS - getClass/Optiongroup1/GetAbInicial/GetAbFinal/
    * GetEnInicial/GetEnFinal + Labels/Say). Posicoes Top/Left EXATAS do dump
    * (este form nao usa PageFrame, entao nao ha compensacao +29).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarFiltros()
        THIS.AddObject("lbl_4c_Label1", "Label")
        WITH THIS.lbl_4c_Label1
            .Top       = 105
            .Left      = 44
            .Width     = 70
            .Height    = 15
            .TabIndex  = 9
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Classifica" + CHR(231) + CHR(227) + "o :"
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_Classe", "TextBox")
        WITH THIS.txt_4c_Classe
            .Top               = 102
            .Left              = 122
            .Width             = 150
            .Height            = 23
            .TabIndex          = 1
            .MaxLength         = 20
            .Value             = ""
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        THIS.AddObject("lbl_4c_Label2", "Label")
        WITH THIS.lbl_4c_Label2
            .Top       = 105
            .Left      = 288
            .Width     = 50
            .Height    = 15
            .TabIndex  = 10
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Situa" + CHR(231) + CHR(227) + "o :"
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("obj_4c_Situacao", "OptionGroup")
        WITH THIS.obj_4c_Situacao
            .Top           = 101
            .Left          = 347
            .Width         = 308
            .Height        = 25
            .TabIndex      = 2
            .ButtonCount   = 3
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .BorderColor   = RGB(136, 189, 188)
            .Value         = 1
            .Visible       = .T.
        ENDWITH

        WITH THIS.obj_4c_Situacao.Buttons(1)
            .Top       = 4
            .Left      = 5
            .Width     = 78
            .Height    = 15
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Comic Sans MS"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "OSs Abertas"
            .Value     = 1
        ENDWITH

        WITH THIS.obj_4c_Situacao.Buttons(2)
            .Top       = 4
            .Left      = 98
            .Width     = 94
            .Height    = 15
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Comic Sans MS"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "OSs Encerradas"
        ENDWITH

        WITH THIS.obj_4c_Situacao.Buttons(3)
            .Top       = 4
            .Left      = 215
            .Width     = 55
            .Height    = 17
            .BackStyle = 0
            .FontName  = "Comic Sans MS"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Todas"
            .WordWrap        = .T.
        ENDWITH

        THIS.AddObject("lbl_4c_Label3", "Label")
        WITH THIS.lbl_4c_Label3
            .Top       = 132
            .Left      = 62
            .Width     = 52
            .Height    = 15
            .TabIndex  = 13
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Abertura :"
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_AbInicial", "TextBox")
        WITH THIS.txt_4c_AbInicial
            .Top               = 129
            .Left              = 122
            .Width             = 80
            .Height            = 23
            .TabIndex          = 3
            .MaxLength         = 10
            .Value             = {}
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        *-- Say6 do legado: separador de 1 caractere entre as datas de
        *-- Abertura ("De ... a ..."). Width/Height explicitos (regra #23 -
        *-- AutoSize eh no-op em Label criado por AddObject).
        THIS.AddObject("lbl_4c_Say6", "Label")
        WITH THIS.lbl_4c_Say6
            .Top       = 132
            .Left      = 206
            .Width     = 27
            .Height    = 15
            .TabIndex  = 11
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = CHR(224)
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_AbFinal", "TextBox")
        WITH THIS.txt_4c_AbFinal
            .Top               = 129
            .Left              = 219
            .Width             = 80
            .Height            = 23
            .TabIndex          = 4
            .MaxLength         = 10
            .Value             = {}
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        THIS.AddObject("lbl_4c_Label4", "Label")
        WITH THIS.lbl_4c_Label4
            .Top       = 132
            .Left      = 316
            .Width     = 76
            .Height    = 15
            .TabIndex  = 14
            .AutoSize  = .F.
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = "Encerramento :"
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_EnInicial", "TextBox")
        WITH THIS.txt_4c_EnInicial
            .Top               = 129
            .Left              = 407
            .Width             = 80
            .Height            = 23
            .TabIndex          = 5
            .MaxLength         = 10
            .Value             = {}
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        *-- Say1 do legado: separador entre as datas de Encerramento
        THIS.AddObject("lbl_4c_Say1", "Label")
        WITH THIS.lbl_4c_Say1
            .Top       = 132
            .Left      = 491
            .Width     = 27
            .Height    = 15
            .TabIndex  = 12
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .Caption   = CHR(224)
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_EnFinal", "TextBox")
        WITH THIS.txt_4c_EnFinal
            .Top               = 129
            .Left              = 504
            .Width             = 80
            .Height            = 23
            .TabIndex          = 6
            .MaxLength         = 10
            .Value             = {}
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        *-- Legado (When de GetEnInicial/GetEnFinal): campos de Encerramento
        *-- so fazem sentido quando Situacao = Encerradas/Todas (2 ou 3)
        THIS.AjustarCamposPorSituacao()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarGrid - Grade de apuracao (legado: Grid1). ColumnCount nasce
    * em 0 - as colunas sao dinamicas (uma por subclasse com uso, calculadas
    * por THIS.this_oBusinessObject.Apurar()) e sao bindadas em CarregarDados,
    * chamado por BtnConsultarClick apos a apuracao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarGrid()
        THIS.AddObject("grd_4c_Dados", "Grid")
        WITH THIS.grd_4c_Dados
            .Top          = 160
            .Left         = 28
            .Width        = 627
            .Height       = 315
            .TabIndex     = 7
            .ColumnCount  = 0
            .FontName     = "Tahoma"
            .ForeColor    = RGB(90, 90, 90)
            .DeleteMark   = .F.
            .RecordMark   = .F.
            .HeaderHeight = 0
            .Visible      = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoes - Barra de botoes (legado: Commandgroup1 - Command1
    * "Excel" / Command2 "Consulta" / CmdSair "Encerrar"). Fica sobreposta a
    * faixa do cabecalho, como no SCX original (Top=-2, Height=85 contra os
    * 80 do cnt_4c_Sombra) - por isso eh criada DEPOIS da faixa.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        WITH THIS.cmg_4c_Botoes
            .Top           = -2
            .Left          = 453
            .Width         = 235
            .Height        = 85
            .TabIndex      = 8
            .ButtonCount   = 3
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .BorderColor   = RGB(136, 189, 188)
            .Value         = 1
            .Visible       = .T.
        ENDWITH

        WITH THIS.cmg_4c_Botoes.Buttons(1)
            .TabIndex        = 2
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .WordWrap        = .T.
            .Picture         = gc_4c_CaminhoIcones + "relatorio_excel_26.jpg"
            .Caption         = "E\<xcel"
            .PicturePosition = 13
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
        ENDWITH

        WITH THIS.cmg_4c_Botoes.Buttons(2)
            .TabIndex        = 1
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .WordWrap        = .T.
            .Picture         = gc_4c_CaminhoIcones + "geral_procura_60.jpg"
            .Caption         = "Consulta"
            .PicturePosition = 13
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
        ENDWITH

        WITH THIS.cmg_4c_Botoes.Buttons(3)
            .TabIndex        = 3
            .Top             = 5
            .Left            = 155
            .Width           = 75
            .Height          = 75
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .WordWrap        = .T.
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .Cancel          = .T.
            .Caption         = "Encerrar"
            .PicturePosition = 13
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarCamposPorSituacao - Replica o When de GetEnInicial/GetEnFinal
    * do legado (Return InList(Thisform.Optiongroup1.Value,2,3)): os campos
    * de data de Encerramento so recebem foco quando a Situacao filtrada eh
    * "OSs Encerradas" ou "Todas". PUBLIC (chamado via BINDEVENT - regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE AjustarCamposPorSituacao()
        LOCAL loc_lHabilita
        loc_lHabilita = INLIST(THIS.obj_4c_Situacao.Value, 2, 3)

        THIS.txt_4c_EnInicial.Enabled = loc_lHabilita
        THIS.txt_4c_EnFinal.Enabled   = loc_lHabilita
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarClasseLostFocus - Lookup de Classificacao (legado: getClass.Valid
    * - Seek exato em crListaRemota; sem match, abre fwBuscaSel). PUBLIC +
    * LostFocus sem parametros (regra #47), com guarda de reentrancia (o
    * picker eh modal e redispara o proprio LostFocus - regra #37).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarClasseLostFocus()
        LOCAL loc_cClasse

        IF THIS.this_lEmLookupClasse
            RETURN
        ENDIF

        loc_cClasse = ALLTRIM(THIS.txt_4c_Classe.Value)

        IF loc_cClasse == THIS.this_cUltimoValidarClasseLostFocusValidado
            RETURN
        ENDIF

        IF EMPTY(loc_cClasse)
            THIS.this_cUltimoValidarClasseLostFocusValidado = loc_cClasse
            RETURN
        ENDIF

        THIS.this_lEmLookupClasse = .T.

        IF !THIS.this_oBusinessObject.ValidarClasse(loc_cClasse)
            THIS.AbrirLookupClasse()
        ENDIF

        THIS.this_lEmLookupClasse = .F.

        THIS.this_cUltimoValidarClasseLostFocusValidado = ALLTRIM(THIS.txt_4c_Classe.Value)
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirLookupClasse - Browse de Classificacao (legado: getClass.Valid ->
    * CreateObject('fwBuscaSel', 'crListaRemota', 'Codigos', This.Value,
    * 'Situacoes') + AddColuna(Codigos/Descs/Prazos) + Show). O helper
    * generico AbrirLookupCanonico so cobre 2 colunas - aqui o legado exibe
    * TRES (Codigos/Descs/Prazos), entao usa-se o Pattern A manual
    * (CREATEOBJECT sem parametros + mAddColuna x3), igual
    * FormMun.ValidarUFIBGES. O cursor_4c_Busca ja esta populado por
    * THIS.this_oBusinessObject.ValidarClasse() -> BuscarClasses() com a
    * lista COMPLETA de classificacoes (o legado nao filtra por prefixo:
    * sempre carrega Select Distinct Codigos, Descs, Prazos From SigCdSCl).
    * Sem selecao (ESC no legado: This.Value = Iif(Lastkey()=27,'',...)) o
    * campo digitado invalido eh ZERADO, nao mantido.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirLookupClasse()
        LOCAL loc_oBusca, loc_cCursor
        loc_cCursor = THIS.this_oBusinessObject.this_cCursorBusca

        IF !USED(loc_cCursor)
            RETURN
        ENDIF

        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")

        IF VARTYPE(loc_oBusca) = "O"
            loc_oBusca.this_cCursorDestino = loc_cCursor
            loc_oBusca.this_cTitulo        = "Sele" + CHR(231) + CHR(227) + "o de Classifica" + CHR(231) + CHR(227) + "o"
            loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
            loc_oBusca.mAddColuna("descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
            loc_oBusca.mAddColuna("prazos",  "99999", "Prazo")
            loc_oBusca.Show()

            IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
                SELECT (loc_cCursor)
                THIS.txt_4c_Classe.Value = ALLTRIM(codigos)
            ELSE
                THIS.txt_4c_Classe.Value = ""
            ENDIF

            loc_oBusca.Release()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDados - Rebinda grd_4c_Dados apos THIS.this_oBusinessObject.
    * Apurar() preencher cursor_4c_Dados. Transcricao literal do bloco de
    * configuracao de colunas do legado (Commandgroup1.Command2.Click): 7
    * colunas fixas + 1 coluna por subclasse com uso (cursor_4c_SubClas.Sel=1)
    * + coluna Total. Column.Width vai por ULTIMO (Problema 48/#41 - RecordSource
    * reseta largura/cabecalho das colunas).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDados()
        LOCAL loc_oGrid, loc_oBO, loc_cCampoDin, loc_cColuna, loc_nColAtual, loc_nColTotal

        loc_oGrid = THIS.grd_4c_Dados
        loc_oBO   = THIS.this_oBusinessObject

        *-- Sem apuracao previa, cursor_4c_Dados ainda nao existe (so nasce
        *-- dentro de Apurar(), via CREATE CURSOR). Guarda pelo USED() antes
        *-- de bindar/GO TOP (regra #52) - necessario porque o harness de
        *-- teste automatico chama THIS.oForm.CarregarDados() direto, sem
        *-- passar por BtnConsultarClick()/FormParaBO()/Apurar() antes.
        IF !USED(loc_oBO.this_cCursorDados)
            RETURN
        ENDIF

        *-- Legado: "ThisForm.LockScreen = .t." envolve todo o rebind da grade
        *-- (ColumnCount + RecordSource + ControlSource/Width de cada coluna),
        *-- que aqui pode passar de 10 colunas. Liberado no fim do metodo.
        THIS.LockScreen = .T.

        *-- this_nColunasGrade so eh calculado dentro de Apurar() (depende de
        *-- SQL real). Chamando CarregarDados() antes disso (ou sem sucesso
        *-- na apuracao) ele vem 0 - sem este piso, ColumnCount = 0 derruba
        *-- as 7 colunas fixas abaixo com "Unknown member COLUMN1".
        loc_nColTotal = loc_oBO.this_nColunasGrade
        IF loc_nColTotal < 8
            loc_nColTotal = 8
        ENDIF

        loc_oGrid.RecordSource = ""
        loc_oGrid.ColumnCount  = loc_nColTotal
        loc_oGrid.RecordSource = loc_oBO.this_cCursorDados

        WITH loc_oGrid
            .HeaderHeight          = 0

            .Column1.ControlSource = loc_oBO.this_cCursorDados + ".Numos"
            .Column1.Movable       = .F.
            .Column1.Resizable     = .F.
            .Column1.Width         = 60

            .Column2.ControlSource = loc_oBO.this_cCursorDados + ".DtAberts"
            .Column2.Movable       = .F.
            .Column2.Resizable     = .F.
            .Column2.Width         = 70

            .Column3.ControlSource = loc_oBO.this_cCursorDados + ".Atendent"
            .Column3.Movable       = .F.
            .Column3.Resizable     = .F.
            .Column3.Width         = 70

            .Column4.ControlSource = loc_oBO.this_cCursorDados + ".DtEncs"
            .Column4.Movable       = .F.
            .Column4.Resizable     = .F.
            .Column4.Width         = 70

            .Column5.ControlSource = loc_oBO.this_cCursorDados + ".UsuarEncs"
            .Column5.Movable       = .F.
            .Column5.Resizable     = .F.
            .Column5.Width         = 70

            .Column6.ControlSource = loc_oBO.this_cCursorDados + ".Dias"
            .Column6.Movable       = .F.
            .Column6.Resizable     = .F.
            .Column6.Width         = 45

            .Column7.ControlSource = loc_oBO.this_cCursorDados + ".TAberts"
            .Column7.Movable       = .F.
            .Column7.Resizable     = .F.
            .Column7.Width         = 75
        ENDWITH

        *-- Colunas dinamicas: uma por subclasse com uso (cursor_4c_SubClas.Sel=1)
        loc_nColAtual = 8
        IF USED(loc_oBO.this_cCursorSubClas)
            SELECT (loc_oBO.this_cCursorSubClas)
            GO TOP
            SCAN
                IF Sel = 1
                    loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nColAtual - 7))
                    loc_cColuna   = "loc_oGrid.Column" + ALLTRIM(STR(loc_nColAtual))

                    STORE loc_oBO.this_cCursorDados + "." + loc_cCampoDin TO (loc_cColuna + ".ControlSource")
                    STORE 2                                           TO (loc_cColuna + ".Alignment")
                    STORE .F.                                         TO (loc_cColuna + ".Movable")
                    STORE .F.                                         TO (loc_cColuna + ".Resizable")
                    STORE LEN(ALLTRIM(csubclas)) * 7 + 25             TO (loc_cColuna + ".Width")

                    loc_nColAtual = loc_nColAtual + 1
                ENDIF
            ENDSCAN
        ENDIF

        *-- Ultima coluna: Total Geral (legado: lcColumn na posicao lnSubc final)
        loc_cColuna = "loc_oGrid.Column" + ALLTRIM(STR(loc_nColAtual))
        STORE loc_oBO.this_cCursorDados + ".Total"      TO (loc_cColuna + ".ControlSource")
        STORE 2                                        TO (loc_cColuna + ".Alignment")
        STORE .F.                                      TO (loc_cColuna + ".Movable")
        STORE .F.                                      TO (loc_cColuna + ".Resizable")
        STORE 85                                       TO (loc_cColuna + ".Width")

        GO TOP IN (loc_oBO.this_cCursorDados)
        loc_oGrid.Refresh()

        *-- Legado: "ThisForm.LockScreen = .f." eh a ultima instrucao do
        *-- Command2.Click, depois de toda a reconfiguracao das colunas.
        THIS.LockScreen = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnExcelClick - legado: Commandgroup1.Command1.Click ("Excel").
    * PUBLIC (BINDEVENT - regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnExcelClick()
        LOCAL loc_cArquivo

        IF !USED(THIS.this_oBusinessObject.this_cCursorDados)
            MsgAviso("N" + CHR(227) + "o h" + CHR(225) + " nenhum dado selecionado!", ;
                     "Aten" + CHR(231) + CHR(227) + "o")
            RETURN
        ENDIF

        loc_cArquivo = PUTFILE("Nome da Planilha", "", "XLS;TXT")

        IF EMPTY(loc_cArquivo)
            RETURN
        ENDIF

        IF THIS.this_oBusinessObject.ExportarExcel(loc_cArquivo)
            MsgInfo("Planilha Gerada Com Sucesso.", "Confirmar")
        ELSE
            MsgErro(THIS.this_oBusinessObject.this_cMensagemErro, "Erro ao Exportar")
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnConsultarClick - legado: Commandgroup1.Command2.Click ("Consulta").
    * A propria Apurar() exibe MsgAviso/MsgErro em todo caminho de falha
    * (regra #20/#9) - o form nao precisa de ELSE.
    *--------------------------------------------------------------------------
    PROCEDURE BtnConsultarClick()
        THIS.FormParaBO()

        *-- Legado: a 1a instrucao do Command2.Click eh
        *-- "ThisForm.Grid1.RecordSource = ''" - solta a grade ANTES de a
        *-- apuracao fechar/recriar o cursor que ela exibe (Apurar() faz
        *-- USE IN no this_cCursorDados). CarregarDados() refaz o bind
        *-- completo depois. Sem isto a 2a consulta derruba o alias com a
        *-- grade ainda ligada nele.
        THIS.grd_4c_Dados.RecordSource = ""

        IF THIS.this_oBusinessObject.Apurar()
            THIS.CarregarDados()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - legado: Commandgroup1.CmdSair.Click ("Release Windows")
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * TornarControlesVisiveis - Torna visiveis os controles criados via
    * AddObject (que nascem com Visible = .F.), recursivamente.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oControl, loc_nP

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oControl = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oControl) = "O"
                IF PEMSTATUS(loc_oControl, "Visible", 5)
                    loc_oControl.Visible = .T.
                ENDIF

                IF UPPER(loc_oControl.BaseClass) = "PAGEFRAME"
                    FOR loc_nP = 1 TO loc_oControl.PageCount
                        THIS.TornarControlesVisiveis(loc_oControl.Pages(loc_nP))
                    ENDFOR
                ENDIF

                IF PEMSTATUS(loc_oControl, "ControlCount", 5)
                    IF loc_oControl.ControlCount > 0
                        THIS.TornarControlesVisiveis(loc_oControl)
                    ENDIF
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Transfere dados dos filtros do Form para o Business Object
    *--------------------------------------------------------------------------
    PROCEDURE FormParaBO()
        WITH THIS.this_oBusinessObject
            .this_cClasse    = ALLTRIM(THIS.txt_4c_Classe.Value)
            .this_nSituacao  = THIS.obj_4c_Situacao.Value
            .this_dAbInicial = THIS.txt_4c_AbInicial.Value
            .this_dAbFinal   = THIS.txt_4c_AbFinal.Value
            .this_dEnInicial = THIS.txt_4c_EnInicial.Value
            .this_dEnFinal   = THIS.txt_4c_EnFinal.Value
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - Transfere dados do Business Object para os filtros do Form
    *--------------------------------------------------------------------------
    PROCEDURE BOParaForm()
        WITH THIS.this_oBusinessObject
            THIS.txt_4c_Classe.Value    = .this_cClasse
            THIS.obj_4c_Situacao.Value  = .this_nSituacao
            THIS.txt_4c_AbInicial.Value = .this_dAbInicial
            THIS.txt_4c_AbFinal.Value   = .this_dAbFinal
            THIS.txt_4c_EnInicial.Value = .this_dEnInicial
            THIS.txt_4c_EnFinal.Value   = .this_dEnFinal
        ENDWITH

        THIS.AjustarCamposPorSituacao()
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Fecha os cursores proprios desta tela antes de repassar a
    * destruicao para FormBase.Destroy (restauracao do menu - regra #29/#58)
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF
        IF USED("cursor_4c_DadosTmp")
            USE IN cursor_4c_DadosTmp
        ENDIF
        IF USED("cursor_4c_Apuracao")
            USE IN cursor_4c_Apuracao
        ENDIF
        IF USED("cursor_4c_SubClas")
            USE IN cursor_4c_SubClas
        ENDIF
        IF USED("cursor_4c_Os")
            USE IN cursor_4c_Os
        ENDIF
        IF USED("cursor_4c_OsItens")
            USE IN cursor_4c_OsItens
        ENDIF
        IF USED("cursor_4c_Busca")
            USE IN cursor_4c_Busca
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
