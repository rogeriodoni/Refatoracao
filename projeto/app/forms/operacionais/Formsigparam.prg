*==============================================================================
* Formsigparam.prg - Cadastro de Parametros do Sistema
* Form OPERACIONAL - tela unica (registro compartilhado por SigCdPam/SigCdPaC)
* com 11 paginas de parametros globais. NAO eh CRUD de lista - nao tem
* Page1=Lista/Page2=Dados, nao tem grid de registros.
* Herda de: FormBase
*
* Historico de fases:
*   Fase 1/2: sigparamBO.prg (propriedades + CRUD + CarregarDoCursor)
*   Fase 3:   Formsigparam.prg - estrutura base (heranca, Init,
*             InicializarForm, cabecalho, PageFrame com as 11 paginas,
*             TornarControlesVisiveis, Destroy)
*   Fase 4:   Formsigparam.prg - navegacao entre as paginas (barra
*             fwselpagina1 -> opt_4c_SelPagina) + funil AlternarPagina +
*             PageFrame com a geometria do dump (Top = -48)
*   Fase 5:   Formsigparam.prg - ConfigurarCamposPagina1() .. 8(): os
*             controles das paginas 1 a 8 (513 objetos, 161 dos 280 TextBox
*             do legado - "metade dos campos" que esta fase entrega). Sao as
*             8 paginas de layout PLANO; as 3 restantes (Diversos, Inventario/
*             Producao e Fiscal/TEF) tem PageFrame ANINHADO e ficam para a
*             Fase 6, junto com o resto dos campos.
*             Top/Left/Width/Height/Font/cores EXATOS do dump (PILAR 1), na
*             ORDEM do dump (= z-order do SCX). O ControlSource do legado NAO
*             eh reproduzido: o novo sistema sincroniza controle<->BO em
*             FormParaBO/BOParaForm (Fase 7/8), e o comentario de cada bloco
*             registra a property do sigparamBO que vai alimenta-lo.
*   Fase 6+:  Formsigparam.prg - paginas 9/10/11 (PageFrame aninhado)
*   Fase 7-8: Formsigparam.prg - eventos, lookups, FormParaBO/BOParaForm
*==============================================================================
DEFINE CLASS Formsigparam AS FormBase

    *-- Business Object
    this_oBusinessObject = .NULL.

    *-- Propriedades visuais (PILAR 1 - valores exatos do SCX original SIGPARAM)
    Width       = 850
    Height      = 600
    DataSession = 2
    BorderStyle = 2
    AutoCenter  = .T.
    ShowTips    = .T.
    ShowWindow  = 1
    WindowType  = 1
    ControlBox  = .F.
    MaxButton   = .F.
    MinButton   = .F.
    TitleBar    = 0
    WindowState = 0
    FontName    = "Tahoma"
    FontSize    = 8
    Caption     = "Par" + CHR(226) + "metros do Sistema"

    *--------------------------------------------------------------------------
    * Init - FormBase.Init() ja chama THIS.InicializarForm() via DODEFAULT()
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Monta estrutura visual base do form
    * (chamado por FormBase.Init via DODEFAULT)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            *-- Fundo do form (SCX original: new_background.jpg)
            IF FILE(gc_4c_CaminhoIcones + "new_background.jpg")
                THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
            ENDIF

            THIS.this_oBusinessObject = CREATEOBJECT("sigparamBO")
            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Erro ao criar sigparamBO." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "Formsigparam.InicializarForm")
            ELSE
                *-- Faixa cinza do cabecalho (direto no form, como o legado)
                THIS.ConfigurarCabecalho()

                *-- PageFrame com as 11 paginas de parametros
                THIS.ConfigurarPageFrame()

                *-- Campos de cada pagina de parametros. A Fase 5 entrega as
                *-- paginas 1 a 8 (161 dos 280 TextBox do legado); as paginas
                *-- 9, 10 e 11 - que tem PageFrame ANINHADO - ficam para a
                *-- Fase 6, junto com os eventos/lookups.
                THIS.ConfigurarCamposPagina1()
                THIS.ConfigurarCamposPagina2()
                THIS.ConfigurarCamposPagina3()
                THIS.ConfigurarCamposPagina4()
                THIS.ConfigurarCamposPagina5()
                THIS.ConfigurarCamposPagina6()
                THIS.ConfigurarCamposPagina7()
                THIS.ConfigurarCamposPagina8()

                *-- Barra de navegacao entre as paginas (SIGPARAM.fwselpagina1
                *-- legado) - criada DEPOIS do PageFrame porque fica por cima
                *-- dele, como no legado, e porque le o Caption de cada pagina
                THIS.ConfigurarSeletorPaginas()

                *-- Grupo Confirmar/Cancelar (SIGPARAM.cmd_grupo legado) -
                *-- criado por ultimo para ficar por cima do PageFrame e
                *-- do cabecalho, visivel em qualquer pagina ativa
                THIS.ConfigurarBotoesAcao()

                THIS.pgf_4c_Paginas.Visible = .T.

                *-- Entra pelo FUNIL, que ja sincroniza a barra de navegacao
                THIS.AlternarPagina(1)

                *-- Torna toda a arvore de controles visivel (AddObject cria
                *-- com Visible = .F. por padrao)
                THIS.TornarControlesVisiveis(THIS)

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Formsigparam.InicializarForm")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCabecalho - Faixa cinza com titulo (SIGPARAM.cntSombra legado)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCabecalho()
        THIS.AddObject("cnt_4c_Cabecalho", "Container")
        WITH THIS.cnt_4c_Cabecalho
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        THIS.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
        WITH THIS.cnt_4c_Cabecalho.lbl_4c_Sombra
            .AutoSize  = .F.
            .Caption   = THIS.Caption
            .Top       = 18
            .Left      = 10
            .Width     = THIS.Width - 20
            .Height    = 40
            .FontName  = "Tahoma"
            .FontSize  = 18
            .FontBold  = .T.
            .WordWrap  = .T.
            .Alignment = 0
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        THIS.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
        WITH THIS.cnt_4c_Cabecalho.lbl_4c_Titulo
            .AutoSize  = .F.
            .Caption   = THIS.Caption
            .Top       = 17
            .Left      = 10
            .Width     = THIS.Width - 20
            .Height    = 46
            .FontName  = "Tahoma"
            .FontSize  = 18
            .FontBold  = .T.
            .WordWrap  = .T.
            .Alignment = 0
            .ForeColor = RGB(255, 255, 255)
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - PageFrame com as 11 paginas do SIGPARAM legado
    * (Caption/FontName/FontSize/BackColor/ForeColor/Picture EXATOS do dump)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        LOCAL loc_cFundo
        loc_cFundo = gc_4c_CaminhoIcones + "new_background.jpg"

        *-- Top = -48 e Height = 1920 sao os valores EXATOS do dump
        *-- (SIGPARAM.Page). MEDIDO no VFP9 com este form instanciado:
        *--   Height - PageHeight = 49  -> as 11 abas ocupam DUAS fileiras
        *--   controle em Page.Top = 0   cai em y = -1 do form
        *--   controle em Page.Top = 152 cai em y = 151 do form
        *-- Isto eh, o -48 esconde as duas fileiras de abas e alinha a area de
        *-- cliente das paginas com o y = 0 do form; quem navega eh o
        *-- opt_4c_SelPagina (ConfigurarSeletorPaginas), que ocupa 76..149 -
        *-- logo o conteudo das paginas comeca logo abaixo dele, sem sobrepor.
        *-- CONSEQUENCIA para as fases seguintes: o deslocamento eh ZERO - os
        *-- Top/Left dos controles de cada pagina sao transcritos CRUS do dump,
        *-- sem somar nem subtrair offset.
        *-- A Height maior que o form eh do legado (o form recorta o excedente)
        *-- e da espaco as paginas cujo conteudo chega perto de y = 600; o VFP9
        *-- reajusta a Height para 1939 sozinho (medido) - nao "corrigir".
        THIS.AddObject("pgf_4c_Paginas", "PageFrame")
        WITH THIS.pgf_4c_Paginas
            .PageCount  = 11
            .Top        = -48
            .Left       = 0
            .Width      = THIS.Width
            .Height     = 1920
            .Tabs       = .T.
            .TabStretch = 0
            .ActivePage = 1
            .Visible    = .T.
        ENDWITH

        WITH THIS.pgf_4c_Paginas.Page1
            .Caption   = "Geral / Produtos"
            .FontName  = "Verdana"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(36, 84, 155)
            IF FILE(loc_cFundo)
                .Picture = loc_cFundo
            ENDIF
        ENDWITH

        WITH THIS.pgf_4c_Paginas.Page2
            .Caption   = "Fechamento do Caixa"
            .FontName  = "Verdana"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            IF FILE(loc_cFundo)
                .Picture = loc_cFundo
            ENDIF
        ENDWITH

        WITH THIS.pgf_4c_Paginas.Page3
            .Caption   = "Impressoras"
            .FontName  = "Verdana"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(36, 84, 155)
            IF FILE(loc_cFundo)
                .Picture = loc_cFundo
            ENDIF
        ENDWITH

        WITH THIS.pgf_4c_Paginas.Page4
            .Caption   = "Opera" + CHR(231) + CHR(245) + "es"
            .FontName  = "Verdana"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(36, 84, 155)
            IF FILE(loc_cFundo)
                .Picture = loc_cFundo
            ENDIF
        ENDWITH

        WITH THIS.pgf_4c_Paginas.Page5
            .Caption   = "Recebimentos / Pagamentos"
            .FontName  = "Verdana"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(36, 84, 155)
            IF FILE(loc_cFundo)
                .Picture = loc_cFundo
            ENDIF
        ENDWITH

        WITH THIS.pgf_4c_Paginas.Page6
            .Caption   = "Cadastros"
            .FontName  = "Verdana"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(36, 84, 155)
            IF FILE(loc_cFundo)
                .Picture = loc_cFundo
            ENDIF
        ENDWITH

        WITH THIS.pgf_4c_Paginas.Page7
            .Caption   = "Comiss" + CHR(245) + "es"
            .FontName  = "Verdana"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(36, 84, 155)
            IF FILE(loc_cFundo)
                .Picture = loc_cFundo
            ENDIF
        ENDWITH

        WITH THIS.pgf_4c_Paginas.Page8
            .Caption   = "Produ" + CHR(231) + CHR(227) + "o"
            .FontName  = "Verdana"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(36, 84, 155)
            IF FILE(loc_cFundo)
                .Picture = loc_cFundo
            ENDIF
        ENDWITH

        WITH THIS.pgf_4c_Paginas.Page9
            .Caption   = "Diversos"
            .FontName  = "Verdana"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(36, 84, 155)
            IF FILE(loc_cFundo)
                .Picture = loc_cFundo
            ENDIF
        ENDWITH

        WITH THIS.pgf_4c_Paginas.Page10
            .Caption   = "Invent" + CHR(225) + "rio / Produ" + CHR(231) + CHR(227) + "o"
            .FontName  = "Verdana"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(36, 84, 155)
            IF FILE(loc_cFundo)
                .Picture = loc_cFundo
            ENDIF
        ENDWITH

        WITH THIS.pgf_4c_Paginas.Page11
            .Caption   = "Fiscal / TEF"
            .FontName  = "Verdana"
            .FontSize  = 8
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(36, 84, 155)
            IF FILE(loc_cFundo)
                .Picture = loc_cFundo
            ENDIF
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPagina1 - controles da Page1
    * (SIGPARAM.Page.page1 legado - 77 objetos, 13 TextBox).
    * Top/Left/Width/Height/Font/cores EXATOS do dump (PILAR 1). Os Top do
    * legado JA sao relativos a Page e o PageFrame migrado repete o
    * Top = -48 do legado, logo a transcricao eh 1:1 (sem offset).
    * Cada Label que o SCX declara com AutoSize = .T. sai aqui com
    * AutoSize = .F. + a Width/Height do proprio SCX: AutoSize eh no-op em
    * Label criado por AddObject (regra #23), e esses numeros JA SAO o
    * auto-size que o Form Designer calculou. Label sem ForeColor no dump
    * recebe o canonico RGB(90, 90, 90) (regra #12), porque a Page tem
    * Picture clara. ControlSource do legado NAO eh reproduzido - cada
    * campo tras no comentario a property do BO que a Fase 7/8 vai ligar
    * em FormParaBO/BOParaForm.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPagina1()
        LOCAL loc_oPag
        loc_oPag = THIS.pgf_4c_Paginas.Page1

        *-- lbl_parametros
        loc_oPag.AddObject("lbl_4c_Lbl_parametros", "Label")
        WITH loc_oPag.lbl_4c_Lbl_parametros
            .Caption    = ""
            .Top        = 162
            .Left       = 25
            .Width      = 2
            .Height     = 17
            .AutoSize   = .F.
            .FontBold   = .T.
            .FontItalic = .T.
            .ForeColor  = RGB(0, 0, 160)
            .BackStyle  = 0
            .TabIndex   = 68
            .Visible    = .T.
        ENDWITH

        *-- Say15
        loc_oPag.AddObject("lbl_4c_Label15", "Label")
        WITH loc_oPag.lbl_4c_Label15
            .Caption   = "Markup Custo/Venda :"
            .Top       = 477
            .Left      = 63
            .Width     = 109
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 52
            .Visible   = .T.
        ENDWITH

        *-- Say12
        loc_oPag.AddObject("lbl_4c_Label12", "Label")
        WITH loc_oPag.lbl_4c_Label12
            .Caption   = "Arredondar : "
            .Top       = 356
            .Left      = 220
            .Width     = 67
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 47
            .Visible   = .T.
        ENDWITH

        *-- Say17
        loc_oPag.AddObject("lbl_4c_Label17", "Label")
        WITH loc_oPag.lbl_4c_Label17
            .Caption   = "Casas Decimais :"
            .Top       = 356
            .Left      = 90
            .Width     = 82
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 46
            .Visible   = .T.
        ENDWITH

        *-- Say11
        loc_oPag.AddObject("lbl_4c_Label11", "Label")
        WITH loc_oPag.lbl_4c_Label11
            .Caption   = "No. Vias Protocolo Cheques :"
            .Top       = 337
            .Left      = 451
            .Width     = 141
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 63
            .Visible   = .T.
        ENDWITH

        *-- Say29
        loc_oPag.AddObject("lbl_4c_Label29", "Label")
        WITH loc_oPag.lbl_4c_Label29
            .Caption   = "Timeout Caixa (segundos) :"
            .Top       = 388
            .Left      = 458
            .Width     = 134
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 65
            .Visible   = .T.
        ENDWITH

        *-- Say3
        loc_oPag.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPag.lbl_4c_Label3
            .Caption   = "Ciclo Verifica" + CHR(231) + CHR(227) + "o (segundos) :"
            .Top       = 181
            .Left      = 449
            .Width     = 143
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 58
            .Visible   = .T.
        ENDWITH

        *-- Say26
        loc_oPag.AddObject("lbl_4c_Label26", "Label")
        WITH loc_oPag.lbl_4c_Label26
            .Caption   = "Tabela de Convers" + CHR(227) + "o :"
            .Top       = 311
            .Left      = 481
            .Width     = 111
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 62
            .Visible   = .T.
        ENDWITH

        *-- Say7
        loc_oPag.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oPag.lbl_4c_Label7
            .Caption   = "Acionamento Senha (minutos) :"
            .Top       = 208
            .Left      = 440
            .Width     = 152
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 59
            .Visible   = .T.
        ENDWITH

        *-- Say8
        loc_oPag.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oPag.lbl_4c_Label8
            .Caption   = "Tipo de Instala" + CHR(231) + CHR(227) + "o :"
            .Top       = 260
            .Left      = 495
            .Width     = 97
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 61
            .Visible   = .T.
        ENDWITH

        *-- Say6
        loc_oPag.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPag.lbl_4c_Label6
            .Caption   = "Controle de Produtos :"
            .Top       = 285
            .Left      = 481
            .Width     = 111
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 51
            .Visible   = .T.
        ENDWITH

        *-- Say28
        loc_oPag.AddObject("lbl_4c_Label28", "Label")
        WITH loc_oPag.lbl_4c_Label28
            .Caption   = "Barra Individual :"
            .Top       = 411
            .Left      = 508
            .Width     = 84
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 66
            .Visible   = .T.
        ENDWITH

        *-- Say16
        loc_oPag.AddObject("lbl_4c_Label16", "Label")
        WITH loc_oPag.lbl_4c_Label16
            .Caption   = "Endere" + CHR(231) + "o Fixo na Etiqueta :"
            .Top       = 509
            .Left      = 457
            .Width     = 135
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 57
            .Visible   = .T.
        ENDWITH

        *-- Say5
        loc_oPag.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPag.lbl_4c_Label5
            .Caption   = "Permite CPF/CNPJ Duplicados em Grupos :"
            .Top       = 483
            .Left      = 388
            .Width     = 204
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 54
            .Visible   = .T.
        ENDWITH

        *-- Say4
        loc_oPag.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPag.lbl_4c_Label4
            .Caption   = "Auditoria de Titulo :"
            .Top       = 232
            .Left      = 496
            .Width     = 96
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 57
            .Visible   = .T.
        ENDWITH

        *-- Say18
        loc_oPag.AddObject("lbl_4c_Label18", "Label")
        WITH loc_oPag.lbl_4c_Label18
            .Caption   = "Subgrupo por Faixa :"
            .Top       = 455
            .Left      = 489
            .Width     = 103
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 67
            .Visible   = .T.
        ENDWITH

        *-- Say13
        *-- SCX nao declara Width (classe AutoSize) - largura do TEXTO medida no VFP9 (TXTWIDTH * FONTMETRIC)
        loc_oPag.AddObject("lbl_4c_Label13", "Label")
        WITH loc_oPag.lbl_4c_Label13
            .Caption   = "Posi" + CHR(231) + CHR(227) + "o Barra Acesso R" + ;
                         CHR(225) + "pido :"
            .Top       = 362
            .Left      = 445
            .Width     = 145
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 64
            .Visible   = .T.
        ENDWITH

        *-- Say9
        loc_oPag.AddObject("lbl_4c_Label9", "Label")
        WITH loc_oPag.lbl_4c_Label9
            .Caption   = "Log de Transa" + CHR(231) + CHR(245) + "es :"
            .Top       = 158
            .Left      = 493
            .Width     = 99
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 57
            .Visible   = .T.
        ENDWITH

        *-- Say10
        loc_oPag.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oPag.lbl_4c_Label10
            .Caption   = "D" + CHR(237) + "gitos C" + CHR(243) + "digo de Barras :"
            .Top       = 417
            .Left      = 46
            .Width     = 126
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 49
            .Visible   = .T.
        ENDWITH

        *-- Say30
        loc_oPag.AddObject("lbl_4c_Label30", "Label")
        WITH loc_oPag.lbl_4c_Label30
            .Caption   = "Checagem de Markup :"
            .Top       = 503
            .Left      = 60
            .Width     = 112
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 53
            .Visible   = .T.
        ENDWITH

        *-- Get2  (legado ControlSource = SigParac.ClockEcfs -> BO.this_nClockecfs, numeric)
        loc_oPag.AddObject("txt_4c_2", "TextBox")
        WITH loc_oPag.txt_4c_2
            .Value         = 0
            .Top           = 383
            .Left          = 597
            .Width         = 38
            .Height        = 24
            .InputMask     = "9999"
            .MaxLength     = 4
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontItalic    = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 32
            .Visible       = .T.
        ENDWITH

        *-- Say24
        loc_oPag.AddObject("lbl_4c_Label24", "Label")
        WITH loc_oPag.lbl_4c_Label24
            .Caption   = "Imprime Reposi" + CHR(231) + CHR(227) + "o :"
            .Top       = 552
            .Left      = 73
            .Width     = 99
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 55
            .Visible   = .T.
        ENDWITH

        *-- Get_CasasDecimais  (legado ControlSource = SigParam.NCasas -> BO.this_nNcasas, numeric)
        loc_oPag.AddObject("txt_4c_CasasDecimais", "TextBox")
        WITH loc_oPag.txt_4c_CasasDecimais
            .Value         = 0
            .Top           = 351
            .Left          = 181
            .Width         = 18
            .Height        = 24
            .Alignment     = 0
            .Format        = "K!"
            .InputMask     = "9"
            .MaxLength     = 1
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontItalic    = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .ToolTipText   = "N" + CHR(250) + ;
                             "mero de Casas Decimais utilizado na Lista de " + "Pre" + ;
                             CHR(231) + "os"
            .TabIndex      = 10
            .Visible       = .T.
        ENDWITH

        *-- Get_nTmpChks  (legado ControlSource = SigParam.nTmpChks -> BO.this_nNtmpchks, numeric)
        loc_oPag.AddObject("txt_4c_NTmpChks", "TextBox")
        WITH loc_oPag.txt_4c_NTmpChks
            .Value         = 0
            .Top           = 177
            .Left          = 597
            .Width         = 24
            .Height        = 24
            .InputMask     = "99"
            .MaxLength     = 2
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontItalic    = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 24
            .Visible       = .T.
        ENDWITH

        *-- Get_nTmpApps  (legado ControlSource = SigParam.nTmpApps -> BO.this_nNtmpapps, numeric)
        loc_oPag.AddObject("txt_4c_NTmpApps", "TextBox")
        WITH loc_oPag.txt_4c_NTmpApps
            .Value         = 0
            .Top           = 203
            .Left          = 597
            .Width         = 24
            .Height        = 24
            .InputMask     = "99"
            .MaxLength     = 2
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontItalic    = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 25
            .Visible       = .T.
        ENDWITH

        *-- Say14
        loc_oPag.AddObject("lbl_4c_Label14", "Label")
        WITH loc_oPag.lbl_4c_Label14
            .Caption   = "Ocorr" + CHR(234) + "ncia em Etiquetas :"
            .Top       = 453
            .Left      = 46
            .Width     = 126
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 50
            .Visible   = .T.
        ENDWITH

        *-- Get_TpInstalas  (legado ControlSource = SigParam.TpInstalas -> BO.this_cTpinstalas, char)
        loc_oPag.AddObject("txt_4c_TpInstalas", "TextBox")
        WITH loc_oPag.txt_4c_TpInstalas
            .Value         = ""
            .Top           = 255
            .Left          = 597
            .Width         = 21
            .Height        = 24
            .Alignment     = 0
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontItalic    = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 27
            .Visible       = .T.
        ENDWITH

        *-- Say23
        loc_oPag.AddObject("lbl_4c_Label23", "Label")
        WITH loc_oPag.lbl_4c_Label23
            .Caption   = "Peso M" + CHR(233) + "dio no Custo :"
            .Top       = 528
            .Left      = 63
            .Width     = 109
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 54
            .Visible   = .T.
        ENDWITH

        *-- Get1  (legado ControlSource = SigParam.nViaProts -> BO.this_nNviaprots, numeric)
        loc_oPag.AddObject("txt_4c_1", "TextBox")
        WITH loc_oPag.txt_4c_1
            .Value         = 0
            .Top           = 332
            .Left          = 597
            .Width         = 24
            .Height        = 24
            .InputMask     = "99"
            .MaxLength     = 2
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontItalic    = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 30
            .Visible       = .T.
        ENDWITH

        *-- get_ftabela  (legado ControlSource = SigParac.ftabelas -> BO.this_cFtabelas, char)
        loc_oPag.AddObject("txt_4c_Ftabela", "TextBox")
        WITH loc_oPag.txt_4c_Ftabela
            .Value         = ""
            .Top           = 306
            .Left          = 597
            .Width         = 80
            .Height        = 24
            .Alignment     = 0
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontItalic    = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 29
            .Visible       = .T.
        ENDWITH

        *-- Say37
        loc_oPag.AddObject("lbl_4c_Label37", "Label")
        WITH loc_oPag.lbl_4c_Label37
            .Caption   = "Controla B" + CHR(244) + "nus OpenCash :"
            .Top       = 531
            .Left      = 457
            .Width     = 135
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 19
            .Visible   = .T.
        ENDWITH

        *-- lbl_moeda
        *-- SCX nao declara Width (classe AutoSize) - largura do TEXTO medida no VFP9 (TXTWIDTH * FONTMETRIC)
        loc_oPag.AddObject("lbl_4c_Lbl_moeda", "Label")
        WITH loc_oPag.lbl_4c_Lbl_moeda
            .Caption   = "Unidade Padr" + CHR(227) + "o :"
            .Top       = 156
            .Left      = 87
            .Width     = 83
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 36
            .Visible   = .T.
        ENDWITH

        *-- get_ds_unidade
        loc_oPag.AddObject("txt_4c_Ds_unidade", "TextBox")
        WITH loc_oPag.txt_4c_Ds_unidade
            .Value         = ""
            .Top           = 152
            .Left          = 214
            .Width         = 155
            .Height        = 23
            .Format        = "K!"
            .MaxLength     = 20
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .ColorSource   = 0
            .ReadOnly      = .F.
            .TabIndex      = 2
            .Visible       = .T.
        ENDWITH

        *-- get_cd_unidade  (legado ControlSource = SigParam.Cunis -> BO.this_cCunis, char)
        loc_oPag.AddObject("txt_4c_Cd_unidade", "TextBox")
        WITH loc_oPag.txt_4c_Cd_unidade
            .Value         = ""
            .Top           = 152
            .Left          = 181
            .Width         = 31
            .Height        = 23
            .Alignment     = 0
            .Format        = "!"
            .InputMask     = ""
            .MaxLength     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .F.
            .FontItalic    = .F.
            .FontUnderline = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .BackStyle     = 1
            .BorderColor   = RGB(100, 100, 100)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .ToolTipText   = ""
            .TabIndex      = 1
            .Visible       = .T.
        ENDWITH

        *-- Fwoption5  (legado ControlSource = SigParac.chkOpnCsh -> BO.this_nChkopncsh, numeric)
        loc_oPag.AddObject("opt_4c_Fwoption5", "OptionGroup")
        WITH loc_oPag.opt_4c_Fwoption5
            .ButtonCount   = 2
            .Value         = 0
            .Top           = 529
            .Left          = 593
            .Width         = 88
            .Height        = 18
            .AutoSize      = .F.
            .BorderStyle   = 0
            .SpecialEffect = 0
            .TabIndex      = 20
            .Visible       = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 2
                .Left      = 4
                .Alignment = 0
                .AutoSize  = .T.
                .FontSize  = 8
                .BackStyle = 0
                .Themes    = .T.
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 2
                .Left      = 49
                .AutoSize  = .T.
                .FontSize  = 8
                .BackStyle = 0
                .Themes    = .T.
            ENDWITH
        ENDWITH

        *-- Get_Arreds  (legado ControlSource = Sigparam.arreds -> BO.this_nArreds, numeric)
        loc_oPag.AddObject("txt_4c_Arreds", "TextBox")
        WITH loc_oPag.txt_4c_Arreds
            .Value         = 0
            .Top           = 352
            .Left          = 298
            .Width         = 70
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 11
            .Visible       = .T.
        ENDWITH

        *-- Get_CustVend  (legado ControlSource = Sigparam.Markupcvs -> BO.this_nMarkupcvs, numeric)
        loc_oPag.AddObject("txt_4c_CustVend", "TextBox")
        WITH loc_oPag.txt_4c_CustVend
            .Value         = 0
            .Top           = 474
            .Left          = 181
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .InputMask     = "99.999999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 18
            .Visible       = .T.
        ENDWITH

        *-- Say1
        *-- SCX nao declara Width (classe AutoSize) - largura do TEXTO medida no VFP9 (TXTWIDTH * FONTMETRIC)
        loc_oPag.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPag.lbl_4c_Label1
            .Caption   = "Aceita Pre" + CHR(231) + "o de Venda 0 :"
            .Top       = 181
            .Left      = 46
            .Width     = 124
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 37
            .Visible   = .T.
        ENDWITH

        *-- Get_prvenda  (legado ControlSource = SigParam.PrVendas -> BO.this_cPrvendas, char)
        loc_oPag.AddObject("txt_4c_Prvenda", "TextBox")
        WITH loc_oPag.txt_4c_Prvenda
            .Value         = ""
            .Top           = 177
            .Left          = 181
            .Width         = 17
            .Height        = 23
            .Format        = "M"
            .InputMask     = "N,S"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 3
            .Visible       = .T.
        ENDWITH

        *-- Say2
        loc_oPag.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPag.lbl_4c_Label2
            .Caption   = "(S/N)"
            .Top       = 181
            .Left      = 202
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 38
            .Visible   = .T.
        ENDWITH

        *-- Label1
        loc_oPag.AddObject("lbl_4c_Lbl1", "Label")
        WITH loc_oPag.lbl_4c_Lbl1
            .Caption   = "C" + CHR(243) + "digo Autom" + CHR(225) + "tico :"
            .Top       = 206
            .Left      = 73
            .Width     = 99
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 39
            .Visible   = .T.
        ENDWITH

        *-- Get_CodProd  (legado ControlSource = Sigparam.codprods -> BO.this_nCodprods, numeric)
        loc_oPag.AddObject("cbo_4c_CodProd", "ComboBox")
        WITH loc_oPag.cbo_4c_CodProd
            .RowSourceType = 1
            .RowSource     = "Manual,Grupo,Fornecedor,Identificador 8 D" + CHR(237) + ;
                             "gitos,Identificador 5 D" + CHR(237) + ;
                             "gitos,Identificador + Composi" + CHR(231) + CHR(227) + ;
                             "o,Identificador + Fornecedor,Fornecedor + Ide" + ;
                             "ntificador,Grupo + SubGrupo + Ident. + Classi" + ;
                             "f.,Grupo + SubGrupo + 5 D" + CHR(237) + "gitos"
            .Style         = 2
            .Top           = 202
            .Left          = 181
            .Width         = 187
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 4
            .Visible       = .T.
        ENDWITH

        *-- Lbl_Digito
        loc_oPag.AddObject("lbl_4c_Lbl_Digito", "Label")
        WITH loc_oPag.lbl_4c_Lbl_Digito
            .Caption   = "D" + CHR(237) + "gito do Produto :"
            .Top       = 231
            .Left      = 80
            .Width     = 92
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 40
            .Visible   = .T.
        ENDWITH

        *-- Get_Digito  (legado ControlSource = SigParam.DigProds -> BO.this_cDigprods, char)
        loc_oPag.AddObject("txt_4c_Digito", "TextBox")
        WITH loc_oPag.txt_4c_Digito
            .Value         = ""
            .Top           = 227
            .Left          = 181
            .Width         = 17
            .Height        = 22
            .Format        = "A"
            .InputMask     = "!"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 5
            .Visible       = .T.
        ENDWITH

        *-- Label2
        loc_oPag.AddObject("lbl_4c_Lbl2", "Label")
        WITH loc_oPag.lbl_4c_Lbl2
            .Caption   = "Dados Fiscais :"
            .Top       = 255
            .Left      = 99
            .Width     = 73
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 41
            .Visible   = .T.
        ENDWITH

        *-- Get_ProdFis  (legado ControlSource = Sigparam.prodfis -> BO.this_nProdfis, numeric)
        loc_oPag.AddObject("cbo_4c_ProdFis", "ComboBox")
        WITH loc_oPag.cbo_4c_ProdFis
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 251
            .Left          = 181
            .Width         = 46
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 6
            .Visible       = .T.
        ENDWITH

        *-- Label3
        loc_oPag.AddObject("lbl_4c_Lbl3", "Label")
        WITH loc_oPag.lbl_4c_Lbl3
            .Caption   = "Controle de Estoque :"
            .Top       = 280
            .Left      = 65
            .Width     = 107
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 42
            .Visible   = .T.
        ENDWITH

        *-- Get_Estoque  (legado ControlSource = Sigparam.tipoestos -> BO.this_nTipoestos, numeric)
        loc_oPag.AddObject("cbo_4c_Estoque", "ComboBox")
        WITH loc_oPag.cbo_4c_Estoque
            .RowSourceType = 1
            .RowSource     = "C" + CHR(243) + "digo,C" + CHR(243) + "digo/Cor,C" + ;
                             CHR(243) + "digo/Tamanho,C" + CHR(243) + ;
                             "digo/Cor/Tamanho"
            .Style         = 2
            .Top           = 276
            .Left          = 181
            .Width         = 187
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 7
            .Visible       = .T.
        ENDWITH

        *-- Label4
        loc_oPag.AddObject("lbl_4c_Lbl4", "Label")
        WITH loc_oPag.lbl_4c_Lbl4
            .Caption   = "Composi" + CHR(231) + CHR(227) + "o Autom" + CHR(225) + ;
                         "tica :"
            .Top       = 305
            .Left      = 49
            .Width     = 123
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 43
            .Visible   = .T.
        ENDWITH

        *-- Get_Autcomp  (legado ControlSource = Sigparam.autcomps -> BO.this_nAutcomps, numeric)
        loc_oPag.AddObject("cbo_4c_Autcomp", "ComboBox")
        WITH loc_oPag.cbo_4c_Autcomp
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 301
            .Left          = 181
            .Width         = 46
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 8
            .Visible       = .T.
        ENDWITH

        *-- Shape1
        loc_oPag.AddObject("shp_4c_Shape1", "Shape")
        WITH loc_oPag.shp_4c_Shape1
            .Top       = 377
            .Left      = 181
            .Width     = 187
            .Height    = 36
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Label5
        loc_oPag.AddObject("lbl_4c_Lbl5", "Label")
        WITH loc_oPag.lbl_4c_Lbl5
            .Caption   = "Agrupamento Nota Fiscal :"
            .Top       = 377
            .Left      = 43
            .Width     = 129
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 48
            .Visible   = .T.
        ENDWITH

        *-- ChkCodigo  (legado ControlSource = SigParam.AgCod -> BO.this_lAgcod, bit)
        *-- SCX nao declara Width (classe AutoSize) - largura do TEXTO medida no VFP9 (TXTWIDTH * FONTMETRIC)
        loc_oPag.AddObject("chk_4c_ChkCodigo", "CheckBox")
        WITH loc_oPag.chk_4c_ChkCodigo
            .Value     = 0
            .Caption   = "C" + CHR(243) + "digo"
            .Top       = 380
            .Left      = 188
            .Width     = 51
            .Height    = 17
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .TabIndex  = 12
            .Visible   = .T.
        ENDWITH

        *-- ChkCor  (legado ControlSource = SigParam.AgCor -> BO.this_lAgcor, bit)
        *-- SCX nao declara Width (classe AutoSize) - largura do TEXTO medida no VFP9 (TXTWIDTH * FONTMETRIC)
        loc_oPag.AddObject("chk_4c_ChkCor", "CheckBox")
        WITH loc_oPag.chk_4c_ChkCor
            .Value     = 0
            .Caption   = "Cor"
            .Top       = 394
            .Left      = 188
            .Width     = 35
            .Height    = 17
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .TabIndex  = 14
            .Visible   = .T.
        ENDWITH

        *-- ChkTam  (legado ControlSource = SigParam.AgTam -> BO.this_lAgtam, bit)
        *-- SCX nao declara Width (classe AutoSize) - largura do TEXTO medida no VFP9 (TXTWIDTH * FONTMETRIC)
        loc_oPag.AddObject("chk_4c_ChkTam", "CheckBox")
        WITH loc_oPag.chk_4c_ChkTam
            .Value     = 0
            .Caption   = "Tamanho"
            .Top       = 380
            .Left      = 266
            .Width     = 62
            .Height    = 17
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .TabIndex  = 13
            .Visible   = .T.
        ENDWITH

        *-- ChkEmb  (legado ControlSource = SigParam.AgEmb -> BO.this_lAgemb, bit)
        *-- SCX nao declara Width (classe AutoSize) - largura do TEXTO medida no VFP9 (TXTWIDTH * FONTMETRIC)
        loc_oPag.AddObject("chk_4c_ChkEmb", "CheckBox")
        WITH loc_oPag.chk_4c_ChkEmb
            .Value     = 0
            .Caption   = "Embalagem"
            .Top       = 394
            .Left      = 266
            .Width     = 72
            .Height    = 17
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .TabIndex  = 15
            .Visible   = .T.
        ENDWITH

        *-- Opt_TamCodBars  (legado ControlSource = Sigparam.tpcbars -> BO.this_nTpcbars, numeric)
        loc_oPag.AddObject("opt_4c_Opt_TamCodBars", "OptionGroup")
        WITH loc_oPag.opt_4c_Opt_TamCodBars
            .ButtonCount = 5
            .Value       = 1
            .Top         = 412
            .Left        = 177
            .Width       = 190
            .Height      = 36
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 16
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "8"
                .Top       = 3
                .Left      = 4
                .Width     = 24
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "6 / 8"
                .Top       = 3
                .Left      = 35
                .Width     = 40
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(3)
                .Caption   = "6 / 7 / 8"
                .Top       = 3
                .Left      = 83
                .Width     = 56
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(4)
                .Caption   = "14"
                .Top       = 3
                .Left      = 152
                .Width     = 33
                .Height    = 15
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(5)
                .Caption   = "4 a 9"
                .Top       = 20
                .Left      = 4
                .Width     = 61
                .Height    = 17
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- optOcoEtiqs  (legado ControlSource = Sigparam.ocoetiqs -> BO.this_nOcoetiqs, numeric)
        loc_oPag.AddObject("opt_4c_OptOcoEtiqs", "OptionGroup")
        WITH loc_oPag.opt_4c_OptOcoEtiqs
            .ButtonCount = 2
            .Value       = 1
            .Top         = 449
            .Left        = 176
            .Width       = 140
            .Height      = 23
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 17
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 4
                .Left      = 5
                .Width     = 34
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 4
                .Left      = 79
                .Width     = 37
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- optCalcCusts  (legado ControlSource = Sigparac.calccusts -> BO.this_nCalccusts, numeric)
        loc_oPag.AddObject("opt_4c_OptCalcCusts", "OptionGroup")
        WITH loc_oPag.opt_4c_OptCalcCusts
            .ButtonCount = 2
            .Value       = 1
            .Top         = 524
            .Left        = 176
            .Width       = 140
            .Height      = 23
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 20
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 4
                .Left      = 5
                .Width     = 34
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 4
                .Left      = 79
                .Width     = 37
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- opt_reposicao  (legado ControlSource = Sigparam.repos -> BO.this_nRepos, numeric)
        loc_oPag.AddObject("opt_4c_Opt_reposicao", "OptionGroup")
        WITH loc_oPag.opt_4c_Opt_reposicao
            .ButtonCount = 2
            .Value       = 0
            .Top         = 548
            .Left        = 176
            .Width       = 140
            .Height      = 23
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 21
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 4
                .Left      = 5
                .Width     = 34
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 4
                .Left      = 79
                .Width     = 37
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Label6
        loc_oPag.AddObject("lbl_4c_Lbl6", "Label")
        WITH loc_oPag.lbl_4c_Lbl6
            .Caption   = "C" + CHR(225) + "lculo de Custo :"
            .Top       = 330
            .Left      = 83
            .Width     = 89
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 45
            .Visible   = .T.
        ENDWITH

        *-- cmbCalcCustos  (legado ControlSource = SigParaC.CalcCustos -> BO.this_nCalccustos, numeric)
        loc_oPag.AddObject("cbo_4c_CmbCalcCustos", "ComboBox")
        WITH loc_oPag.cbo_4c_CmbCalcCustos
            .RowSourceType = 1
            .RowSource     = "Produto,Empresa + Produto, Nenhum"
            .Style         = 2
            .Top           = 326
            .Left          = 181
            .Width         = 187
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 9
            .Visible       = .T.
        ENDWITH

        *-- Opt_LogTrans  (legado ControlSource = SigParam.LogTrans -> BO.this_nLogtrans, numeric)
        loc_oPag.AddObject("opt_4c_Opt_LogTrans", "OptionGroup")
        WITH loc_oPag.opt_4c_Opt_LogTrans
            .ButtonCount = 2
            .Value       = 2
            .Top         = 154
            .Left        = 592
            .Width       = 100
            .Height      = 23
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 23
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 2
                .Left      = 5
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 2
                .Left      = 50
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Cmb_NDocks  (legado ControlSource = SigParam.nDocks -> BO.this_nNdocks, numeric)
        loc_oPag.AddObject("cbo_4c_Cmb_NDocks", "ComboBox")
        WITH loc_oPag.cbo_4c_Cmb_NDocks
            .RowSourceType = 1
            .RowSource     = "1-Superior,2-Esquerda,3-Direita,4-Inferior,5-" + "N" + ;
                             CHR(227) + "o Fixo"
            .Style         = 2
            .Top           = 358
            .Left          = 597
            .Width         = 116
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 31
            .Visible       = .T.
        ENDWITH

        *-- Optiongroup2  (legado ControlSource = SigParac.barindivs -> BO.this_nBarindivs, numeric)
        loc_oPag.AddObject("opt_4c_Optiongroup2", "OptionGroup")
        WITH loc_oPag.opt_4c_Optiongroup2
            .ButtonCount = 4
            .Value       = 0
            .Top         = 409
            .Left        = 592
            .Width       = 166
            .Height      = 41
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 33
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 2
                .Left      = 5
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 2
                .Left      = 78
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(3)
                .Caption   = "Por Ref."
                .Top       = 21
                .Left      = 5
                .Width     = 61
                .Height    = 17
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(4)
                .Caption   = "Indiv./Ref."
                .Top       = 21
                .Left      = 78
                .Width     = 71
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Optiongroup3  (legado ControlSource = SigParac.nChkSubGrs -> BO.this_nNchksubgrs, numeric)
        loc_oPag.AddObject("opt_4c_Optiongroup3", "OptionGroup")
        WITH loc_oPag.opt_4c_Optiongroup3
            .ButtonCount = 2
            .Value       = 0
            .Top         = 451
            .Left        = 592
            .Width       = 100
            .Height      = 23
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 34
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 1
                .Left      = 5
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 1
                .Left      = 50
                .Width     = 37
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Optiongroup4  (legado ControlSource = Sigparac.chkMarkups -> BO.this_nChkmarkups, numeric)
        loc_oPag.AddObject("opt_4c_Optiongroup4", "OptionGroup")
        WITH loc_oPag.opt_4c_Optiongroup4
            .ButtonCount = 2
            .Value       = 1
            .Top         = 499
            .Left        = 176
            .Width       = 171
            .Height      = 23
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 19
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Ideal"
                .Top       = 4
                .Left      = 5
                .Width     = 42
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "Aplicado"
                .Top       = 4
                .Left      = 79
                .Width     = 58
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Label7
        loc_oPag.AddObject("lbl_4c_Lbl7", "Label")
        WITH loc_oPag.lbl_4c_Lbl7
            .Caption   = "C" + CHR(225) + "lculo M" + CHR(233) + "dio de IPI :"
            .Top       = 576
            .Left      = 66
            .Width     = 106
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 44
            .Visible   = .T.
        ENDWITH

        *-- CmbCalcIPI  (legado ControlSource = SigParaC.CalcBIpis -> BO.this_nCalcbipis, numeric)
        loc_oPag.AddObject("cbo_4c_CmbCalcIPI", "ComboBox")
        WITH loc_oPag.cbo_4c_CmbCalcIPI
            .RowSourceType = 1
            .RowSource     = "Produto,Empresa + Produto, Nenhum"
            .Style         = 2
            .Top           = 572
            .Left          = 181
            .Width         = 187
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 22
            .Visible       = .T.
        ENDWITH

        *-- optCProEqs  (legado ControlSource = Sigparac.cproeqs -> BO.this_nCproeqs, numeric)
        loc_oPag.AddObject("opt_4c_OptCProEqs", "OptionGroup")
        WITH loc_oPag.opt_4c_OptCProEqs
            .ButtonCount = 2
            .Value       = 1
            .Top         = 281
            .Left        = 592
            .Width       = 188
            .Height      = 23
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 28
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Padr" + CHR(227) + "o"
                .Top       = 4
                .Left      = 5
                .Width     = 52
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "Pai / Filho"
                .Top       = 4
                .Left      = 65
                .Width     = 64
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Label8
        loc_oPag.AddObject("lbl_4c_Lbl8", "Label")
        WITH loc_oPag.lbl_4c_Lbl8
            .Caption   = "Unidade Dimens" + CHR(245) + "es :"
            .Top       = 582
            .Left      = 490
            .Width     = 102
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 44
            .Visible   = .T.
        ENDWITH

        *-- CmbUnidDm  (legado ControlSource = SigParaC.UniDims -> BO.this_nUnidims, numeric)
        loc_oPag.AddObject("cbo_4c_CmbUnidDm", "ComboBox")
        WITH loc_oPag.cbo_4c_CmbUnidDm
            .RowSourceType = 1
            .RowSource     = "M,CM,MM"
            .Style         = 2
            .Top           = 578
            .Left          = 593
            .Width         = 61
            .Height        = 23
            .TabIndex      = 22
            .Visible       = .T.
        ENDWITH

        *-- Optiongroup1  (legado ControlSource = SigParac.AudMov -> BO.this_nAudmov, numeric)
        loc_oPag.AddObject("opt_4c_Optiongroup1", "OptionGroup")
        WITH loc_oPag.opt_4c_Optiongroup1
            .ButtonCount = 2
            .Value       = 2
            .Top         = 228
            .Left        = 592
            .Width       = 100
            .Height      = 23
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 23
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 2
                .Left      = 5
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 2
                .Left      = 50
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Optiongroup5  (legado ControlSource = Sigparac.CpfGrpDpl -> BO.this_nCpfgrpdpl, numeric)
        loc_oPag.AddObject("opt_4c_Optiongroup5", "OptionGroup")
        WITH loc_oPag.opt_4c_Optiongroup5
            .ButtonCount = 2
            .Value       = 1
            .Top         = 478
            .Left        = 592
            .Width       = 92
            .Height      = 25
            .AutoSize    = .T.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 20
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 5
                .Left      = 5
                .Width     = 34
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 5
                .Left      = 50
                .Width     = 37
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Optiongroup6  (legado ControlSource = SigParac.EtqEndFix -> BO.this_nEtqendfix, numeric)
        loc_oPag.AddObject("opt_4c_Optiongroup6", "OptionGroup")
        WITH loc_oPag.opt_4c_Optiongroup6
            .ButtonCount = 2
            .Value       = 2
            .Top         = 505
            .Left        = 592
            .Width       = 100
            .Height      = 23
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 23
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 2
                .Left      = 5
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 2
                .Left      = 50
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Say19
        loc_oPag.AddObject("lbl_4c_Label19", "Label")
        WITH loc_oPag.lbl_4c_Label19
            .Caption   = "Gravar Log de Erro OpenCash :"
            .Top       = 553
            .Left      = 439
            .Width     = 153
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 19
            .Visible   = .T.
        ENDWITH

        *-- Fwoption1  (legado ControlSource = SigParac.LogOpnCsh -> BO.this_nLogopncsh, numeric)
        loc_oPag.AddObject("opt_4c_Fwoption1", "OptionGroup")
        WITH loc_oPag.opt_4c_Fwoption1
            .ButtonCount   = 2
            .Value         = 0
            .Top           = 551
            .Left          = 593
            .Width         = 88
            .Height        = 18
            .AutoSize      = .F.
            .BorderStyle   = 0
            .SpecialEffect = 0
            .TabIndex      = 20
            .Visible       = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 2
                .Left      = 4
                .Alignment = 0
                .AutoSize  = .T.
                .FontSize  = 8
                .BackStyle = 0
                .Themes    = .T.
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 2
                .Left      = 49
                .AutoSize  = .T.
                .FontSize  = 8
                .BackStyle = 0
                .Themes    = .T.
            ENDWITH
        ENDWITH

    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPagina2 - controles da Page2
    * (SIGPARAM.Page.page2 legado - 40 objetos, 10 TextBox).
    * Top/Left/Width/Height/Font/cores EXATOS do dump (PILAR 1). Os Top do
    * legado JA sao relativos a Page e o PageFrame migrado repete o
    * Top = -48 do legado, logo a transcricao eh 1:1 (sem offset).
    * Cada Label que o SCX declara com AutoSize = .T. sai aqui com
    * AutoSize = .F. + a Width/Height do proprio SCX: AutoSize eh no-op em
    * Label criado por AddObject (regra #23), e esses numeros JA SAO o
    * auto-size que o Form Designer calculou. Label sem ForeColor no dump
    * recebe o canonico RGB(90, 90, 90) (regra #12), porque a Page tem
    * Picture clara. ControlSource do legado NAO eh reproduzido - cada
    * campo tras no comentario a property do BO que a Fase 7/8 vai ligar
    * em FormParaBO/BOParaForm.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPagina2()
        LOCAL loc_oPag
        loc_oPag = THIS.pgf_4c_Paginas.Page2

        *-- Shape2
        loc_oPag.AddObject("shp_4c_Shape2", "Shape")
        WITH loc_oPag.shp_4c_Shape2
            .Top           = 266
            .Left          = 87
            .Width         = 486
            .Height        = 2
            .Curvature     = 0
            .BackStyle     = 0
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *-- Shape1
        loc_oPag.AddObject("shp_4c_Shape1", "Shape")
        WITH loc_oPag.shp_4c_Shape1
            .Top           = 331
            .Left          = 86
            .Width         = 626
            .Height        = 2
            .Curvature     = 0
            .BackStyle     = 0
            .SpecialEffect = 1
            .Visible       = .T.
        ENDWITH

        *-- Say13
        loc_oPag.AddObject("lbl_4c_Label13", "Label")
        WITH loc_oPag.lbl_4c_Label13
            .Caption   = "Diret" + CHR(243) + "rio Padr" + CHR(227) + ;
                         "o de Importa" + CHR(231) + CHR(227) + "o de Produtos"
            .Top       = 481
            .Left      = 94
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 37
            .Visible   = .T.
        ENDWITH

        *-- get_ds_moeda
        loc_oPag.AddObject("txt_4c_Ds_moeda", "TextBox")
        WITH loc_oPag.txt_4c_Ds_moeda
            .Value         = ""
            .Top           = 157
            .Left          = 270
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 2
            .Visible       = .T.
        ENDWITH

        *-- get_nm_operacao  (legado ControlSource = SigParam.Dopes -> BO.this_cDopes, char)
        loc_oPag.AddObject("txt_4c_Nm_operacao", "TextBox")
        WITH loc_oPag.txt_4c_Nm_operacao
            .Value         = ""
            .Top           = 182
            .Left          = 236
            .Width         = 150
            .Height        = 23
            .Format        = "K!"
            .MaxLength     = 20
            .SpecialEffect = 1
            .TabIndex      = 3
            .Visible       = .T.
        ENDWITH

        *-- Get_DirImports  (legado ControlSource = SigParam.DirImports -> BO.this_cDirimports, char)
        loc_oPag.AddObject("txt_4c_DirImports", "TextBox")
        WITH loc_oPag.txt_4c_DirImports
            .Value         = "V"
            .Top           = 496
            .Left          = 93
            .Width         = 340
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 20
            .Visible       = .T.
        ENDWITH

        *-- lbl_operacao
        loc_oPag.AddObject("lbl_4c_Lbl_operacao", "Label")
        WITH loc_oPag.lbl_4c_Lbl_operacao
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o :"
            .Top       = 187
            .Left      = 176
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 33
            .Visible   = .T.
        ENDWITH

        *-- Say9
        loc_oPag.AddObject("lbl_4c_Label9", "Label")
        WITH loc_oPag.lbl_4c_Label9
            .Caption   = "Grupo / Conta de Saldo Anterior"
            .Top       = 251
            .Left      = 90
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 35
            .Visible   = .T.
        ENDWITH

        *-- lbl_moeda
        loc_oPag.AddObject("lbl_4c_Lbl_moeda", "Label")
        WITH loc_oPag.lbl_4c_Lbl_moeda
            .Caption   = "Moeda :"
            .Top       = 162
            .Left      = 191
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 22
            .Visible   = .T.
        ENDWITH

        *-- Say1
        loc_oPag.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPag.lbl_4c_Label1
            .Caption   = "Lan" + CHR(231) + "amento : "
            .Top       = 338
            .Left      = 112
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 24
            .Visible   = .T.
        ENDWITH

        *-- Say11
        loc_oPag.AddObject("lbl_4c_Label11", "Label")
        WITH loc_oPag.lbl_4c_Label11
            .Caption   = "Lan" + CHR(231) + "to x F.Pag.: "
            .Top       = 414
            .Left      = 97
            .Width     = 85
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 36
            .Visible   = .T.
        ENDWITH

        *-- Say7
        loc_oPag.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oPag.lbl_4c_Label7
            .Caption   = "Conta Corrente : "
            .Top       = 388
            .Left      = 320
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 28
            .Visible   = .T.
        ENDWITH

        *-- Say15
        loc_oPag.AddObject("lbl_4c_Label15", "Label")
        WITH loc_oPag.lbl_4c_Label15
            .Caption   = "Detalhado Por Vendedor :"
            .Top       = 340
            .Left      = 534
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 30
            .Visible   = .T.
        ENDWITH

        *-- Say14
        loc_oPag.AddObject("lbl_4c_Label14", "Label")
        WITH loc_oPag.lbl_4c_Label14
            .Caption   = "Resumo Qtde Prod. : "
            .Top       = 415
            .Left      = 301
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 29
            .Visible   = .T.
        ENDWITH

        *-- Say2
        loc_oPag.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPag.lbl_4c_Label2
            .Caption   = "Forma Pagto. : "
            .Top       = 362
            .Left      = 105
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 31
            .Visible   = .T.
        ENDWITH

        *-- Say3
        loc_oPag.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPag.lbl_4c_Label3
            .Caption   = "Cheques : "
            .Top       = 386
            .Left      = 128
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 32
            .Visible   = .T.
        ENDWITH

        *-- Say4
        loc_oPag.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPag.lbl_4c_Label4
            .Caption   = "Cart" + CHR(227) + "o : "
            .Top       = 340
            .Left      = 362
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 25
            .Visible   = .T.
        ENDWITH

        *-- Say5
        loc_oPag.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPag.lbl_4c_Label5
            .Caption   = "Vendedor : "
            .Top       = 364
            .Left      = 349
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 26
            .Visible   = .T.
        ENDWITH

        *-- get_cd_moeda  (legado ControlSource = SigParam.Moedaps -> BO.this_cMoedaps, char)
        loc_oPag.AddObject("txt_4c_Cd_moeda", "TextBox")
        WITH loc_oPag.txt_4c_Cd_moeda
            .Value         = ""
            .Top           = 157
            .Left          = 236
            .Width         = 32
            .Height        = 23
            .InputMask     = "!!!"
            .SpecialEffect = 1
            .TabIndex      = 1
            .Visible       = .T.
        ENDWITH

        *-- Say6
        loc_oPag.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPag.lbl_4c_Label6
            .Caption   = "Conta Transit" + CHR(243) + "ria de Transfer" + CHR(234) + ;
                         "ncia :"
            .Top       = 215
            .Left      = 56
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 27
            .Visible   = .T.
        ENDWITH

        *-- Get_Lanca  (legado ControlSource = Sigparam.reslanca -> BO.this_nReslanca, numeric)
        loc_oPag.AddObject("cbo_4c_Lanca", "ComboBox")
        WITH loc_oPag.cbo_4c_Lanca
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 336
            .Left          = 186
            .Width         = 50
            .Height        = 24
            .SpecialEffect = 1
            .TabIndex      = 10
            .Visible       = .T.
        ENDWITH

        *-- Get_Forma  (legado ControlSource = Sigparam.resforma -> BO.this_nResforma, numeric)
        loc_oPag.AddObject("cbo_4c_Forma", "ComboBox")
        WITH loc_oPag.cbo_4c_Forma
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 361
            .Left          = 186
            .Width         = 50
            .Height        = 24
            .SpecialEffect = 1
            .TabIndex      = 11
            .Visible       = .T.
        ENDWITH

        *-- Get_Cheque  (legado ControlSource = Sigparam.rescheque -> BO.this_nRescheque, numeric)
        loc_oPag.AddObject("cbo_4c_Cheque", "ComboBox")
        WITH loc_oPag.cbo_4c_Cheque
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 386
            .Left          = 186
            .Width         = 50
            .Height        = 24
            .SpecialEffect = 1
            .TabIndex      = 12
            .Visible       = .T.
        ENDWITH

        *-- Get_Cartao  (legado ControlSource = Sigparam.rescartao -> BO.this_nRescartao, numeric)
        loc_oPag.AddObject("cbo_4c_Cartao", "ComboBox")
        WITH loc_oPag.cbo_4c_Cartao
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 336
            .Left          = 411
            .Width         = 50
            .Height        = 24
            .SpecialEffect = 1
            .TabIndex      = 14
            .Visible       = .T.
        ENDWITH

        *-- Get_Vendedor  (legado ControlSource = Sigparam.resvende -> BO.this_nResvende, numeric)
        loc_oPag.AddObject("cbo_4c_Vendedor", "ComboBox")
        WITH loc_oPag.cbo_4c_Vendedor
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 361
            .Left          = 411
            .Width         = 50
            .Height        = 24
            .SpecialEffect = 1
            .TabIndex      = 15
            .Visible       = .T.
        ENDWITH

        *-- Get_Contac  (legado ControlSource = Sigparam.resconta -> BO.this_nResconta, numeric)
        loc_oPag.AddObject("cbo_4c_Contac", "ComboBox")
        WITH loc_oPag.cbo_4c_Contac
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 386
            .Left          = 411
            .Width         = 50
            .Height        = 24
            .SpecialEffect = 1
            .TabIndex      = 16
            .Visible       = .T.
        ENDWITH

        *-- Say10
        loc_oPag.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oPag.lbl_4c_Label10
            .Caption   = "Imprime Resumo por :"
            .Top       = 314
            .Left      = 89
            .Width     = 128
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 34
            .Visible   = .T.
        ENDWITH

        *-- Get_LanFor  (legado ControlSource = Sigparam.reslanfor -> BO.this_nReslanfor, numeric)
        loc_oPag.AddObject("cbo_4c_LanFor", "ComboBox")
        WITH loc_oPag.cbo_4c_LanFor
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 411
            .Left          = 186
            .Width         = 50
            .Height        = 24
            .SpecialEffect = 1
            .TabIndex      = 13
            .Visible       = .T.
        ENDWITH

        *-- Opcao_imp  (legado ControlSource = Sigparam.resimps -> BO.this_nResimps, numeric)
        loc_oPag.AddObject("opt_4c_Opcao_imp", "OptionGroup")
        WITH loc_oPag.opt_4c_Opcao_imp
            .ButtonCount = 2
            .Top         = 438
            .Left        = 186
            .Width       = 191
            .Height      = 27
            .AutoSize    = .F.
            .BackStyle   = 0
            .TabIndex    = 23
            .Visible     = .T.
            WITH .Buttons(1)
                .Caption   = "40 Colunas"
                .Top       = 5
                .Left      = 4
                .Width     = 83
                .Height    = 17
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Caption   = "80 Colunas"
                .Top       = 5
                .Left      = 98
                .Width     = 83
                .Height    = 17
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Say12
        loc_oPag.AddObject("lbl_4c_Label12", "Label")
        WITH loc_oPag.lbl_4c_Label12
            .Caption   = "Impress" + CHR(227) + "o em :"
            .Top       = 443
            .Left      = 106
            .Width     = 76
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 19
            .Visible   = .T.
        ENDWITH

        *-- cmdDirImports
        loc_oPag.AddObject("cmd_4c_CmdDirImports", "CommandButton")
        WITH loc_oPag.cmd_4c_CmdDirImports
            .Caption  = "..."
            .Top      = 496
            .Left     = 436
            .Width    = 26
            .Height   = 21
            .TabIndex = 21
            .Visible  = .T.
        ENDWITH

        *-- fwcombo1  (legado ControlSource = Sigparam.resqtdes -> BO.this_nResqtdes, numeric)
        loc_oPag.AddObject("cbo_4c_Fwcombo1", "ComboBox")
        WITH loc_oPag.cbo_4c_Fwcombo1
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 411
            .Left          = 410
            .Width         = 50
            .Height        = 24
            .SpecialEffect = 1
            .TabIndex      = 17
            .Visible       = .T.
        ENDWITH

        *-- fwcombo2  (legado ControlSource = Sigparac.resvdets -> BO.this_nResvdets, numeric)
        loc_oPag.AddObject("cbo_4c_Fwcombo2", "ComboBox")
        WITH loc_oPag.cbo_4c_Fwcombo2
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 336
            .Left          = 663
            .Width         = 50
            .Height        = 24
            .SpecialEffect = 1
            .TabIndex      = 18
            .Visible       = .T.
        ENDWITH

        *-- Get_grupo  (legado ControlSource = SigParam.Grupos -> BO.this_cGrupos, char)
        loc_oPag.AddObject("txt_4c_Grupo", "TextBox")
        WITH loc_oPag.txt_4c_Grupo
            .Value         = ""
            .Top           = 271
            .Left          = 89
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .SpecialEffect = 1
            .TabIndex      = 7
            .Visible       = .T.
        ENDWITH

        *-- Get_grutran  (legado ControlSource = SigParac.Grutran -> BO.this_cGrutran, char)
        loc_oPag.AddObject("txt_4c_Grutran", "TextBox")
        WITH loc_oPag.txt_4c_Grutran
            .Value         = ""
            .Top           = 209
            .Left          = 235
            .Width         = 97
            .Height        = 23
            .Alignment     = 3
            .SpecialEffect = 1
            .TabIndex      = 4
            .Visible       = .T.
        ENDWITH

        *-- Get_conta  (legado ControlSource = SigParam.Contas -> BO.this_cContas, char)
        loc_oPag.AddObject("txt_4c_Conta", "TextBox")
        WITH loc_oPag.txt_4c_Conta
            .Value         = ""
            .Top           = 271
            .Left          = 171
            .Width         = 80
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 8
            .Visible       = .T.
        ENDWITH

        *-- Get_contran  (legado ControlSource = SigParac.ConTran -> BO.this_cContran, char)
        loc_oPag.AddObject("txt_4c_Contran", "TextBox")
        WITH loc_oPag.txt_4c_Contran
            .Value         = ""
            .Top           = 209
            .Left          = 340
            .Width         = 97
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 5
            .Visible       = .T.
        ENDWITH

        *-- Get_dconta
        loc_oPag.AddObject("txt_4c_Dconta", "TextBox")
        WITH loc_oPag.txt_4c_Dconta
            .Value         = ""
            .Top           = 271
            .Left          = 253
            .Width         = 318
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 9
            .Visible       = .T.
        ENDWITH

        *-- get_dcontran
        loc_oPag.AddObject("txt_4c_Dcontran", "TextBox")
        WITH loc_oPag.txt_4c_Dcontran
            .Value         = ""
            .Top           = 209
            .Left          = 444
            .Width         = 147
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 6
            .Visible       = .T.
        ENDWITH

        *-- cmdOpVld
        loc_oPag.AddObject("cmd_4c_CmdOpVld", "CommandButton")
        WITH loc_oPag.cmd_4c_CmdOpVld
            .Style      = 0
            .Caption    = "Movimenta" + CHR(231) + CHR(245) + "es"
            .Picture    = gc_4c_CaminhoFramework + "imagens\geral_cronometro_26.jpg"
            .Top        = 161
            .Left       = 593
            .Width      = 75
            .Height     = 75
            .FontName   = "Comic Sans MS"
            .FontSize   = 7
            .FontBold   = .T.
            .FontItalic = .T.
            .ForeColor  = RGB(90, 90, 90)
            .BackColor  = RGB(255, 255, 255)
            .Themes     = .F.
            .Visible    = .T.
        ENDWITH

    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPagina3 - controles da Page3
    * (SIGPARAM.Page.Page3 legado - 57 objetos, 11 TextBox).
    * Top/Left/Width/Height/Font/cores EXATOS do dump (PILAR 1). Os Top do
    * legado JA sao relativos a Page e o PageFrame migrado repete o
    * Top = -48 do legado, logo a transcricao eh 1:1 (sem offset).
    * Cada Label que o SCX declara com AutoSize = .T. sai aqui com
    * AutoSize = .F. + a Width/Height do proprio SCX: AutoSize eh no-op em
    * Label criado por AddObject (regra #23), e esses numeros JA SAO o
    * auto-size que o Form Designer calculou. Label sem ForeColor no dump
    * recebe o canonico RGB(90, 90, 90) (regra #12), porque a Page tem
    * Picture clara. ControlSource do legado NAO eh reproduzido - cada
    * campo tras no comentario a property do BO que a Fase 7/8 vai ligar
    * em FormParaBO/BOParaForm.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPagina3()
        LOCAL loc_oPag
        loc_oPag = THIS.pgf_4c_Paginas.Page3

        *-- Shp_Ajuste
        loc_oPag.AddObject("shp_4c_Shp_Ajuste", "Shape")
        WITH loc_oPag.shp_4c_Shp_Ajuste
            .Top       = 348
            .Left      = 150
            .Width     = 229
            .Height    = 49
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Shape3
        loc_oPag.AddObject("shp_4c_Shape3", "Shape")
        WITH loc_oPag.shp_4c_Shape3
            .Top       = 463
            .Left      = 497
            .Width     = 202
            .Height    = 46
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Shape2
        loc_oPag.AddObject("shp_4c_Shape2", "Shape")
        WITH loc_oPag.shp_4c_Shape2
            .Top       = 410
            .Left      = 497
            .Width     = 202
            .Height    = 49
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Shape1
        loc_oPag.AddObject("shp_4c_Shape1", "Shape")
        WITH loc_oPag.shp_4c_Shape1
            .Top       = 247
            .Left      = 496
            .Width     = 202
            .Height    = 142
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Say1
        loc_oPag.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPag.lbl_4c_Label1
            .Caption   = "Etiquetas :"
            .Top       = 166
            .Left      = 86
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 1
            .Visible   = .T.
        ENDWITH

        *-- spn_AjVelos  (legado ControlSource = SigParac.AjVelos -> BO.this_nAjvelos, numeric)
        loc_oPag.AddObject("spn_4c_Spn_AjVelos", "Spinner")
        WITH loc_oPag.spn_4c_Spn_AjVelos
            .Value             = 3
            .Top               = 366
            .Left              = 315
            .Width             = 49
            .Height            = 26
            .SpinnerLowValue   = 1.00
            .SpinnerHighValue  = 3.00
            .KeyboardLowValue  = 1
            .KeyboardHighValue = 3
            .FontName          = "Tahoma"
            .FontSize          = 8
            .ForeColor         = RGB(0, 0, 0)
            .SpecialEffect     = 1
            .TabIndex          = 17
            .Visible           = .T.
        ENDWITH

        *-- Spn_AjDenss  (legado ControlSource = SigParac.AjDens -> BO.this_nAjdens, numeric)
        loc_oPag.AddObject("spn_4c_Spn_AjDenss", "Spinner")
        WITH loc_oPag.spn_4c_Spn_AjDenss
            .Value             = 20
            .Top               = 366
            .Left              = 257
            .Width             = 45
            .Height            = 26
            .SpinnerLowValue   = 10.00
            .SpinnerHighValue  = 20.00
            .KeyboardLowValue  = 10
            .KeyboardHighValue = 20
            .FontName          = "Tahoma"
            .FontSize          = 8
            .ForeColor         = RGB(0, 0, 0)
            .SpecialEffect     = 1
            .TabIndex          = 15
            .Visible           = .T.
        ENDWITH

        *-- Get2  (legado ControlSource = SigParam.BalParids -> BO.this_nBalparids, numeric)
        loc_oPag.AddObject("txt_4c_2", "TextBox")
        WITH loc_oPag.txt_4c_2
            .Value         = 0
            .Top           = 360
            .Left          = 638
            .Width         = 28
            .Height        = 23
            .Format        = "K"
            .InputMask     = "99"
            .MaxLength     = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 44
            .Visible       = .T.
        ENDWITH

        *-- Get1  (legado ControlSource = SigParam.BalBits -> BO.this_nBalbits, numeric)
        loc_oPag.AddObject("txt_4c_1", "TextBox")
        WITH loc_oPag.txt_4c_1
            .Value         = 0
            .Top           = 335
            .Left          = 638
            .Width         = 28
            .Height        = 23
            .Format        = "K"
            .InputMask     = "99"
            .MaxLength     = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 42
            .Visible       = .T.
        ENDWITH

        *-- Get_Config  (legado ControlSource = SigParam.BalVelocs -> BO.this_nBalvelocs, numeric)
        loc_oPag.AddObject("txt_4c_Config", "TextBox")
        WITH loc_oPag.txt_4c_Config
            .Value         = 0
            .Top           = 283
            .Left          = 638
            .Width         = 46
            .Height        = 23
            .Format        = "K"
            .InputMask     = "99999"
            .MaxLength     = 5
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 38
            .Visible       = .T.
        ENDWITH

        *-- Opcao_imp  (legado ControlSource = SigParam.ImpEtis -> BO.this_nImpetis, numeric)
        loc_oPag.AddObject("opt_4c_Opcao_imp", "OptionGroup")
        WITH loc_oPag.opt_4c_Opcao_imp
            .ButtonCount = 3
            .Top         = 161
            .Left        = 150
            .Width       = 229
            .Height      = 27
            .AutoSize    = .F.
            .BackStyle   = 0
            .TabIndex    = 2
            .Visible     = .T.
            WITH .Buttons(1)
                .Caption   = "Allegro"
                .Top       = 5
                .Left      = 5
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Caption   = "Zebra ZPL"
                .Top       = 5
                .Left      = 68
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(3)
                .Caption   = "Zebra EPL"
                .Top       = 5
                .Left      = 149
                .Width     = 66
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Say2
        *-- SCX declara Visible = .F. - Tag OCULTO mantem escondido
        loc_oPag.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPag.lbl_4c_Label2
            .Caption   = "Vertical"
            .Top       = 355
            .Left      = 153
            .FontName  = "Tahoma"
            .FontSize  = 7
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 10
            .Visible   = .F.
            .Tag       = "OCULTO"
        ENDWITH

        *-- Say21
        loc_oPag.AddObject("lbl_4c_Label21", "Label")
        WITH loc_oPag.lbl_4c_Label21
            .Caption   = "Etiquetas com Valor Zerado :"
            .Top       = 514
            .Left      = 137
            .Width     = 140
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 26
            .Visible   = .T.
        ENDWITH

        *-- Say24
        loc_oPag.AddObject("lbl_4c_Label24", "Label")
        WITH loc_oPag.lbl_4c_Label24
            .Caption   = "Imprime Etq. separadora :"
            .Top       = 458
            .Left      = 149
            .Width     = 128
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 22
            .Visible   = .T.
        ENDWITH

        *-- Say7
        loc_oPag.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oPag.lbl_4c_Label7
            .Caption   = "Grava Log de Etiquetas :"
            .Top       = 486
            .Left      = 156
            .Width     = 121
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 24
            .Visible   = .T.
        ENDWITH

        *-- Say3
        *-- SCX declara Visible = .F. - Tag OCULTO mantem escondido
        loc_oPag.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPag.lbl_4c_Label3
            .Caption   = "Horizontal"
            .Top       = 355
            .Left      = 197
            .FontName  = "Tahoma"
            .FontSize  = 7
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 12
            .Visible   = .F.
            .Tag       = "OCULTO"
        ENDWITH

        *-- Get_vert  (legado ControlSource = SigParam.AjVerts -> BO.this_nAjverts, numeric)
        *-- SCX declara Visible = .F. - Tag OCULTO mantem escondido
        loc_oPag.AddObject("txt_4c_Vert", "TextBox")
        WITH loc_oPag.txt_4c_Vert
            .Value         = 0
            .Top           = 367
            .Left          = 157
            .Width         = 31
            .Height        = 23
            .InputMask     = "999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 11
            .Visible       = .F.
            .Tag           = "OCULTO"
        ENDWITH

        *-- Get_horiz  (legado ControlSource = SigParam.AjHorzs -> BO.this_nAjhorzs, numeric)
        *-- SCX declara Visible = .F. - Tag OCULTO mantem escondido
        loc_oPag.AddObject("txt_4c_Horiz", "TextBox")
        WITH loc_oPag.txt_4c_Horiz
            .Value         = 0
            .Top           = 367
            .Left          = 207
            .Width         = 31
            .Height        = 23
            .InputMask     = "999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 13
            .Visible       = .F.
            .Tag           = "OCULTO"
        ENDWITH

        *-- Get_TipoEtiq  (legado ControlSource = Sigparam.tipoetqs -> BO.this_nTipoetqs, numeric)
        loc_oPag.AddObject("cbo_4c_TipoEtiq", "ComboBox")
        WITH loc_oPag.cbo_4c_TipoEtiq
            .RowSourceType = 1
            .RowSource     = "Simples Vertical,Dupla Horizontal"
            .Style         = 2
            .Top           = 190
            .Left          = 150
            .Width         = 229
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 3
            .Visible       = .T.
        ENDWITH

        *-- Get_RefFor  (legado ControlSource = Sigparam.reffetqs -> BO.this_nReffetqs, numeric)
        loc_oPag.AddObject("cbo_4c_RefFor", "ComboBox")
        WITH loc_oPag.cbo_4c_RefFor
            .RowSourceType = 1
            .RowSource     = "Com Ref. Fornecedor,Sem Ref. Fornecedor"
            .Style         = 2
            .Top           = 268
            .Left          = 150
            .Width         = 229
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 6
            .Visible       = .T.
        ENDWITH

        *-- Get_Matp  (legado ControlSource = Sigparam.matpetqs -> BO.this_nMatpetqs, numeric)
        loc_oPag.AddObject("cbo_4c_Matp", "ComboBox")
        WITH loc_oPag.cbo_4c_Matp
            .RowSourceType = 1
            .RowSource     = "Com Mat" + CHR(233) + "ria Prima,Sem Mat" + CHR(233) + ;
                             "ria Prima"
            .Style         = 2
            .Top           = 216
            .Left          = 150
            .Width         = 229
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 4
            .Visible       = .T.
        ENDWITH

        *-- Get_Unid  (legado ControlSource = Sigparam.unidetqs -> BO.this_nUnidetqs, numeric)
        loc_oPag.AddObject("cbo_4c_Unid", "ComboBox")
        WITH loc_oPag.cbo_4c_Unid
            .RowSourceType = 1
            .RowSource     = "C/ Unidade,S/ Unidade,S/ Unidade e S/ Quantid" + "ade"
            .Style         = 2
            .Top           = 242
            .Left          = 150
            .Width         = 229
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 5
            .Visible       = .T.
        ENDWITH

        *-- Get_Peso  (legado ControlSource = Sigparam.pesoetqs -> BO.this_nPesoetqs, numeric)
        loc_oPag.AddObject("cbo_4c_Peso", "ComboBox")
        WITH loc_oPag.cbo_4c_Peso
            .RowSourceType = 1
            .RowSource     = "Com Peso M" + CHR(233) + "dio,Sem Peso M" + CHR(233) + ;
                             "dio"
            .Style         = 2
            .Top           = 294
            .Left          = 150
            .Width         = 229
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 7
            .Visible       = .T.
        ENDWITH

        *-- Say4
        loc_oPag.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPag.lbl_4c_Label4
            .Caption   = "Moeda : "
            .Top       = 165
            .Left      = 591
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 28
            .Visible   = .T.
        ENDWITH

        *-- Get_moeda  (legado ControlSource = Sigparam.moedetqs -> BO.this_cMoedetqs, char)
        loc_oPag.AddObject("txt_4c_Moeda", "TextBox")
        WITH loc_oPag.txt_4c_Moeda
            .Value         = ""
            .Top           = 162
            .Left          = 638
            .Width         = 31
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 29
            .Visible       = .T.
        ENDWITH

        *-- Say5
        loc_oPag.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPag.lbl_4c_Label5
            .Caption   = "Porta de Comunica" + CHR(231) + CHR(227) + "o : "
            .Top       = 260
            .Left      = 516
            .Width     = 119
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 35
            .Visible   = .T.
        ENDWITH

        *-- Get_Porta  (legado ControlSource = SigParam.BalPortas -> BO.this_nBalportas, numeric)
        loc_oPag.AddObject("spn_4c_Porta", "Spinner")
        WITH loc_oPag.spn_4c_Porta
            .Value             = 1
            .Top               = 255
            .Left              = 638
            .Width             = 46
            .Height            = 25
            .Format            = "K"
            .SpinnerLowValue   = 0.00
            .SpinnerHighValue  = 4.00
            .KeyboardLowValue  = 0
            .KeyboardHighValue = 4
            .FontName          = "Tahoma"
            .FontSize          = 8
            .ForeColor         = RGB(0, 0, 0)
            .SpecialEffect     = 1
            .TabIndex          = 36
            .Visible           = .T.
        ENDWITH

        *-- Say6
        loc_oPag.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPag.lbl_4c_Label6
            .Caption   = "Velocidade : "
            .Top       = 287
            .Left      = 572
            .Width     = 63
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 37
            .Visible   = .T.
        ENDWITH

        *-- Say9
        loc_oPag.AddObject("lbl_4c_Label9", "Label")
        WITH loc_oPag.lbl_4c_Label9
            .Caption   = "Tipo Paridade : "
            .Top       = 314
            .Left      = 558
            .Width     = 77
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 39
            .Visible   = .T.
        ENDWITH

        *-- fwcombo1  (legado ControlSource = SigParam.BalTpPars -> BO.this_cBaltppars, char)
        loc_oPag.AddObject("cbo_4c_Fwcombo1", "ComboBox")
        WITH loc_oPag.cbo_4c_Fwcombo1
            .RowSourceType = 1
            .RowSource     = "n,e,o"
            .Style         = 2
            .Top           = 309
            .Left          = 638
            .Width         = 46
            .Height        = 24
            .Format        = ""
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 40
            .Visible       = .T.
        ENDWITH

        *-- Say10
        loc_oPag.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oPag.lbl_4c_Label10
            .Caption   = "Qtde. Bits : "
            .Top       = 339
            .Left      = 575
            .Width     = 60
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 41
            .Visible   = .T.
        ENDWITH

        *-- Say11
        loc_oPag.AddObject("lbl_4c_Label11", "Label")
        WITH loc_oPag.lbl_4c_Label11
            .Caption   = "Qtde. Bits Paridade : "
            .Top       = 364
            .Left      = 530
            .Width     = 105
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 43
            .Visible   = .T.
        ENDWITH

        *-- Say12
        loc_oPag.AddObject("lbl_4c_Label12", "Label")
        WITH loc_oPag.lbl_4c_Label12
            .Caption   = "Qtde.Vias Carta de Corre" + CHR(231) + CHR(227) + "o : "
            .Top       = 524
            .Left      = 454
            .Width     = 151
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 52
            .Visible   = .T.
        ENDWITH

        *-- Spinner1  (legado ControlSource = SigParam.ViaCarta -> BO.this_nViacarta, numeric)
        loc_oPag.AddObject("spn_4c_Spinner1", "Spinner")
        WITH loc_oPag.spn_4c_Spinner1
            .Value             = 1
            .Top               = 519
            .Left              = 638
            .Width             = 46
            .Height            = 25
            .Format            = "K"
            .SpinnerLowValue   = 1.00
            .SpinnerHighValue  = 4.00
            .KeyboardLowValue  = 1
            .KeyboardHighValue = 4
            .TabIndex          = 53
            .Visible           = .T.
        ENDWITH

        *-- cmb_TpEtiPads
        loc_oPag.AddObject("cbo_4c_Cmb_TpEtiPads", "ComboBox")
        WITH loc_oPag.cbo_4c_Cmb_TpEtiPads
            .RowSourceType = 1
            .Style         = 2
            .Top           = 320
            .Left          = 150
            .Width         = 229
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 8
            .Visible       = .T.
        ENDWITH

        *-- Say13
        loc_oPag.AddObject("lbl_4c_Label13", "Label")
        WITH loc_oPag.lbl_4c_Label13
            .Caption   = "No. M" + CHR(225) + "ximo Tipos De Etiquetas :"
            .Top       = 406
            .Left      = 120
            .Width     = 157
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 18
            .Visible   = .T.
        ENDWITH

        *-- Spinner2  (legado ControlSource = SigParam.nMaxTpEtis -> BO.this_nNmaxtpetis, numeric)
        loc_oPag.AddObject("spn_4c_Spinner2", "Spinner")
        WITH loc_oPag.spn_4c_Spinner2
            .Value             = 1
            .Top               = 400
            .Left              = 280
            .Width             = 46
            .Height            = 25
            .Format            = "K"
            .SpinnerLowValue   = 1.00
            .SpinnerHighValue  = 9.00
            .KeyboardLowValue  = 1
            .KeyboardHighValue = 9
            .FontName          = "Tahoma"
            .FontSize          = 8
            .ForeColor         = RGB(0, 0, 0)
            .SpecialEffect     = 1
            .TabIndex          = 19
            .Visible           = .T.
        ENDWITH

        *-- Say14
        loc_oPag.AddObject("lbl_4c_Label14", "Label")
        WITH loc_oPag.lbl_4c_Label14
            .Caption   = "No. Max. de Impres. de Etiquetas :"
            .Top       = 433
            .Left      = 106
            .Width     = 171
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 20
            .Visible   = .T.
        ENDWITH

        *-- Spinner3  (legado ControlSource = SigParam.nMaxImpEti -> BO.this_nNmaximpeti, numeric)
        loc_oPag.AddObject("spn_4c_Spinner3", "Spinner")
        WITH loc_oPag.spn_4c_Spinner3
            .Value             = 1
            .Top               = 427
            .Left              = 280
            .Width             = 46
            .Height            = 25
            .Format            = "K"
            .SpinnerLowValue   = 1.00
            .SpinnerHighValue  = 9.00
            .KeyboardLowValue  = 1
            .KeyboardHighValue = 9
            .FontName          = "Tahoma"
            .FontSize          = 8
            .ForeColor         = RGB(0, 0, 0)
            .SpecialEffect     = 1
            .TabIndex          = 21
            .Visible           = .T.
        ENDWITH

        *-- Get3  (legado ControlSource = Sigparam.nnfftlns -> BO.this_nNnfftlns, numeric)
        loc_oPag.AddObject("txt_4c_3", "TextBox")
        WITH loc_oPag.txt_4c_3
            .Value         = 0
            .Top           = 429
            .Left          = 506
            .Width         = 80
            .Height        = 23
            .InputMask     = "999.9999"
            .MaxLength     = 8
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 47
            .Visible       = .T.
        ENDWITH

        *-- Txt_Ajuste1
        loc_oPag.AddObject("lbl_4c_Txt_Ajuste1", "Label")
        WITH loc_oPag.lbl_4c_Txt_Ajuste1
            .Caption   = "Ajustes :"
            .Top       = 351
            .Left      = 96
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 9
            .Visible   = .T.
        ENDWITH

        *-- Say8
        loc_oPag.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oPag.lbl_4c_Label8
            .Caption   = "Balan" + CHR(231) + "a"
            .Top       = 232
            .Left      = 496
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 34
            .Visible   = .T.
        ENDWITH

        *-- Say18
        loc_oPag.AddObject("lbl_4c_Label18", "Label")
        WITH loc_oPag.lbl_4c_Label18
            .Caption   = "Ajustes Propor" + CHR(231) + CHR(227) + "o N.F."
            .Top       = 395
            .Left      = 496
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 45
            .Visible   = .T.
        ENDWITH

        *-- Get4  (legado ControlSource = Sigparam.nnfftcls -> BO.this_nNnfftcls, numeric)
        loc_oPag.AddObject("txt_4c_4", "TextBox")
        WITH loc_oPag.txt_4c_4
            .Value         = 0
            .Top           = 429
            .Left          = 589
            .Width         = 80
            .Height        = 23
            .InputMask     = "999.9999"
            .MaxLength     = 8
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 49
            .Visible       = .T.
        ENDWITH

        *-- Say16
        loc_oPag.AddObject("lbl_4c_Label16", "Label")
        WITH loc_oPag.lbl_4c_Label16
            .Caption   = "Coluna"
            .Top       = 417
            .Left      = 589
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 48
            .Visible   = .T.
        ENDWITH

        *-- Say15
        loc_oPag.AddObject("lbl_4c_Label15", "Label")
        WITH loc_oPag.lbl_4c_Label15
            .Caption   = "Linha"
            .Top       = 417
            .Left      = 506
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 46
            .Visible   = .T.
        ENDWITH

        *-- Say17
        loc_oPag.AddObject("lbl_4c_Label17", "Label")
        WITH loc_oPag.lbl_4c_Label17
            .Caption   = "Deslocamento Entre Linhas :"
            .Top       = 467
            .Left      = 500
            .Width     = 161
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 50
            .Visible   = .T.
        ENDWITH

        *-- Get5  (legado ControlSource = Sigparam.ndeslv -> BO.this_nNdeslv, numeric)
        loc_oPag.AddObject("txt_4c_5", "TextBox")
        WITH loc_oPag.txt_4c_5
            .Value         = 0
            .Top           = 481
            .Left          = 548
            .Width         = 46
            .Height        = 23
            .InputMask     = "99.99"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 51
            .Visible       = .T.
        ENDWITH

        *-- opt_reposicao  (legado ControlSource = Sigparac.etqseps -> BO.this_nEtqseps, numeric)
        loc_oPag.AddObject("opt_4c_Opt_reposicao", "OptionGroup")
        WITH loc_oPag.opt_4c_Opt_reposicao
            .ButtonCount   = 2
            .Value         = 2
            .Top           = 453
            .Left          = 279
            .Width         = 100
            .Height        = 27
            .AutoSize      = .F.
            .BackStyle     = 0
            .SpecialEffect = 1
            .TabIndex      = 23
            .Visible       = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 4
                .Left      = 5
                .Width     = 34
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 4
                .Left      = 55
                .Width     = 37
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Say19
        *-- SCX declara Visible = .F. - Tag OCULTO mantem escondido
        loc_oPag.AddObject("lbl_4c_Label19", "Label")
        WITH loc_oPag.lbl_4c_Label19
            .Caption   = "Densidade"
            .Top       = 355
            .Left      = 257
            .FontName  = "Tahoma"
            .FontSize  = 7
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 14
            .Visible   = .F.
            .Tag       = "OCULTO"
        ENDWITH

        *-- Say20
        loc_oPag.AddObject("lbl_4c_Label20", "Label")
        WITH loc_oPag.lbl_4c_Label20
            .Caption   = "Velocidade"
            .Top       = 354
            .Left      = 315
            .FontName  = "Tahoma"
            .FontSize  = 7
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 16
            .Visible   = .T.
        ENDWITH

        *-- optLogEtiqs  (legado ControlSource = Sigparac.LogEtiqs -> BO.this_nLogetiqs, numeric)
        loc_oPag.AddObject("opt_4c_OptLogEtiqs", "OptionGroup")
        WITH loc_oPag.opt_4c_OptLogEtiqs
            .ButtonCount   = 2
            .Value         = 2
            .Top           = 481
            .Left          = 279
            .Width         = 100
            .Height        = 27
            .AutoSize      = .F.
            .BackStyle     = 0
            .BorderColor   = RGB(136, 189, 188)
            .SpecialEffect = 1
            .TabIndex      = 25
            .Visible       = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 4
                .Left      = 5
                .Width     = 34
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 4
                .Left      = 55
                .Width     = 37
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- optZerado  (legado ControlSource = Sigparac.EtiqZeros -> BO.this_nEtiqzeros, numeric)
        loc_oPag.AddObject("opt_4c_OptZerado", "OptionGroup")
        WITH loc_oPag.opt_4c_OptZerado
            .ButtonCount   = 2
            .Value         = 1
            .Top           = 509
            .Left          = 279
            .Width         = 100
            .Height        = 27
            .AutoSize      = .F.
            .BackStyle     = 0
            .BorderColor   = RGB(136, 189, 188)
            .SpecialEffect = 1
            .TabIndex      = 27
            .Visible       = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 4
                .Left      = 5
                .Width     = 34
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 4
                .Left      = 55
                .Width     = 37
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Say22
        loc_oPag.AddObject("lbl_4c_Label22", "Label")
        WITH loc_oPag.lbl_4c_Label22
            .Caption   = "Qtde.Parcelas Max" + CHR(237) + "ma : "
            .Top       = 192
            .Left      = 516
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 30
            .Visible   = .T.
        ENDWITH

        *-- Say23
        loc_oPag.AddObject("lbl_4c_Label23", "Label")
        WITH loc_oPag.lbl_4c_Label23
            .Caption   = "Valor M" + CHR(237) + "nimo da Parcela : "
            .Top       = 218
            .Left      = 511
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 32
            .Visible   = .T.
        ENDWITH

        *-- Fwget1  (legado ControlSource = SigParac.QtdMarPar -> BO.this_nQtdmarpar, numeric)
        loc_oPag.AddObject("txt_4c_Fwget1", "TextBox")
        WITH loc_oPag.txt_4c_Fwget1
            .Value         = 0
            .Top           = 188
            .Left          = 638
            .Width         = 31
            .Height        = 23
            .InputMask     = "999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 31
            .Visible       = .T.
        ENDWITH

        *-- Fwget2  (legado ControlSource = SigParac.VlrMinPar -> BO.this_nVlrminpar, numeric)
        loc_oPag.AddObject("txt_4c_Fwget2", "TextBox")
        WITH loc_oPag.txt_4c_Fwget2
            .Value         = 0
            .Top           = 214
            .Left          = 638
            .Width         = 97
            .Height        = 23
            .InputMask     = "999,999.99"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 33
            .Visible       = .T.
        ENDWITH

    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPagina4 - controles da Page4
    * (SIGPARAM.Page.Page4 legado - 62 objetos, 19 TextBox).
    * Top/Left/Width/Height/Font/cores EXATOS do dump (PILAR 1). Os Top do
    * legado JA sao relativos a Page e o PageFrame migrado repete o
    * Top = -48 do legado, logo a transcricao eh 1:1 (sem offset).
    * Cada Label que o SCX declara com AutoSize = .T. sai aqui com
    * AutoSize = .F. + a Width/Height do proprio SCX: AutoSize eh no-op em
    * Label criado por AddObject (regra #23), e esses numeros JA SAO o
    * auto-size que o Form Designer calculou. Label sem ForeColor no dump
    * recebe o canonico RGB(90, 90, 90) (regra #12), porque a Page tem
    * Picture clara. ControlSource do legado NAO eh reproduzido - cada
    * campo tras no comentario a property do BO que a Fase 7/8 vai ligar
    * em FormParaBO/BOParaForm.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPagina4()
        LOCAL loc_oPag
        loc_oPag = THIS.pgf_4c_Paginas.Page4

        *-- Shape3
        loc_oPag.AddObject("shp_4c_Shape3", "Shape")
        WITH loc_oPag.shp_4c_Shape3
            .Top           = 552
            .Left          = 58
            .Width         = 383
            .Height        = 2
            .Curvature     = 0
            .BackStyle     = 0
            .BorderWidth   = 2
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- Get_Cons1  (legado ControlSource = SigParam.opconsers -> BO.this_cOpconsers, char)
        loc_oPag.AddObject("txt_4c_Cons1", "TextBox")
        WITH loc_oPag.txt_4c_Cons1
            .Value         = ""
            .Top           = 151
            .Left          = 203
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .TabIndex      = 1
            .Visible       = .T.
        ENDWITH

        *-- Get_Cons2  (legado ControlSource = Sigparam.opconfors -> BO.this_cOpconfors, char)
        loc_oPag.AddObject("txt_4c_Cons2", "TextBox")
        WITH loc_oPag.txt_4c_Cons2
            .Value         = ""
            .Top           = 176
            .Left          = 203
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .TabIndex      = 2
            .Visible       = .T.
        ENDWITH

        *-- Get_Cons3  (legado ControlSource = SigParam.opconrfors -> BO.this_cOpconrfors, char)
        loc_oPag.AddObject("txt_4c_Cons3", "TextBox")
        WITH loc_oPag.txt_4c_Cons3
            .Value         = ""
            .Top           = 201
            .Left          = 203
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .TabIndex      = 3
            .Visible       = .T.
        ENDWITH

        *-- Get_Cons4  (legado ControlSource = SigParam.opconrclis -> BO.this_cOpconrclis, char)
        loc_oPag.AddObject("txt_4c_Cons4", "TextBox")
        WITH loc_oPag.txt_4c_Cons4
            .Value         = ""
            .Top           = 226
            .Left          = 203
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .TabIndex      = 4
            .Visible       = .T.
        ENDWITH

        *-- Get_Cons5  (legado ControlSource = SigParam.opconsljs -> BO.this_cOpconsljs, char)
        loc_oPag.AddObject("txt_4c_Cons5", "TextBox")
        WITH loc_oPag.txt_4c_Cons5
            .Value         = ""
            .Top           = 251
            .Left          = 203
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .TabIndex      = 5
            .Visible       = .T.
        ENDWITH

        *-- Get_Venda  (legado ControlSource = Sigparam.opvendas -> BO.this_cOpvendas, char)
        loc_oPag.AddObject("txt_4c_Venda", "TextBox")
        WITH loc_oPag.txt_4c_Venda
            .Value         = ""
            .Top           = 276
            .Left          = 203
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .TabIndex      = 6
            .Visible       = .T.
        ENDWITH

        *-- get_DPedCompra
        loc_oPag.AddObject("txt_4c_DPedCompra", "TextBox")
        WITH loc_oPag.txt_4c_DPedCompra
            .Value         = ""
            .Top           = 351
            .Left          = 229
            .Width         = 195
            .Height        = 25
            .Format        = "K"
            .MaxLength     = 30
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .TabIndex      = 11
            .Visible       = .T.
        ENDWITH

        *-- get_PedCompra  (legado ControlSource = Sigparam.topes -> BO.this_nTopes, numeric)
        loc_oPag.AddObject("txt_4c_PedCompra", "TextBox")
        WITH loc_oPag.txt_4c_PedCompra
            .Value         = 0
            .Top           = 351
            .Left          = 203
            .Width         = 24
            .Height        = 25
            .Format        = "K"
            .InputMask     = "99"
            .MaxLength     = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .TabIndex      = 10
            .Visible       = .T.
        ENDWITH

        *-- get_Dreposicao
        loc_oPag.AddObject("txt_4c_Dreposicao", "TextBox")
        WITH loc_oPag.txt_4c_Dreposicao
            .Value         = ""
            .Top           = 378
            .Left          = 229
            .Width         = 195
            .Height        = 23
            .Format        = "K"
            .MaxLength     = 30
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .TabIndex      = 13
            .Visible       = .T.
        ENDWITH

        *-- Say18
        loc_oPag.AddObject("lbl_4c_Label18", "Label")
        WITH loc_oPag.lbl_4c_Label18
            .Caption   = " Datas V" + CHR(225) + "lidas Para Entrega "
            .Top       = 537
            .Left      = 61
            .Width     = 160
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 64
            .Visible   = .T.
        ENDWITH

        *-- Say1
        *-- SCX nao declara Width (classe AutoSize) - largura do TEXTO medida no VFP9 (TXTWIDTH * FONTMETRIC)
        loc_oPag.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPag.lbl_4c_Label1
            .Caption   = "Conserto :"
            .Top       = 155
            .Left      = 146
            .Width     = 51
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 44
            .Visible   = .T.
        ENDWITH

        *-- Say3
        *-- SCX nao declara Width (classe AutoSize) - largura do TEXTO medida no VFP9 (TXTWIDTH * FONTMETRIC)
        loc_oPag.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPag.lbl_4c_Label3
            .Caption   = "Retorno do Fornecedor :"
            .Top       = 204
            .Left      = 78
            .Width     = 119
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 46
            .Visible   = .T.
        ENDWITH

        *-- Say4
        *-- SCX nao declara Width (classe AutoSize) - largura do TEXTO medida no VFP9 (TXTWIDTH * FONTMETRIC)
        loc_oPag.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPag.lbl_4c_Label4
            .Caption   = "Devolu" + CHR(231) + CHR(227) + "o para Cliente :"
            .Top       = 228
            .Left      = 79
            .Width     = 118
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 47
            .Visible   = .T.
        ENDWITH

        *-- Say15
        loc_oPag.AddObject("lbl_4c_Label15", "Label")
        WITH loc_oPag.lbl_4c_Label15
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o Baixa Estoque : "
            .Top       = 306
            .Left      = 488
            .Width     = 130
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 63
            .Visible   = .T.
        ENDWITH

        *-- Say14
        loc_oPag.AddObject("lbl_4c_Label14", "Label")
        WITH loc_oPag.lbl_4c_Label14
            .Caption   = "Cancelamento Pedido c/Bx.Estq : "
            .Top       = 256
            .Left      = 454
            .Width     = 164
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 61
            .Visible   = .T.
        ENDWITH

        *-- Say13
        loc_oPag.AddObject("lbl_4c_Label13", "Label")
        WITH loc_oPag.lbl_4c_Label13
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o de Reposi" + CHR(231) + ;
                         CHR(227) + "o:"
            .Top       = 381
            .Left      = 79
            .Width     = 120
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 54
            .Visible   = .T.
        ENDWITH

        *-- Say12
        loc_oPag.AddObject("lbl_4c_Label12", "Label")
        WITH loc_oPag.lbl_4c_Label12
            .Caption   = "Tipo Opera" + CHR(231) + CHR(227) + "o Ped. Auto :"
            .Top       = 357
            .Left      = 69
            .Width     = 130
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 53
            .Visible   = .T.
        ENDWITH

        *-- Say11
        loc_oPag.AddObject("lbl_4c_Label11", "Label")
        WITH loc_oPag.lbl_4c_Label11
            .Caption   = "Moeda L.Cr" + CHR(233) + "dito na Rela" + CHR(231) + ;
                         CHR(227) + "o de Cliente : "
            .Top       = 231
            .Left      = 420
            .Width     = 198
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 60
            .Visible   = .T.
        ENDWITH

        *-- Say10
        loc_oPag.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oPag.lbl_4c_Label10
            .Caption   = "Numera" + CHR(231) + CHR(227) + "o : "
            .Top       = 206
            .Left      = 552
            .Width     = 66
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 58
            .Visible   = .T.
        ENDWITH

        *-- Get_moecent  (legado ControlSource = SigParam.Moecents -> BO.this_cMoecents, char)
        loc_oPag.AddObject("txt_4c_Moecent", "TextBox")
        WITH loc_oPag.txt_4c_Moecent
            .Value         = ""
            .Top           = 227
            .Left          = 620
            .Width         = 32
            .Height        = 23
            .InputMask     = "!!!"
            .SpecialEffect = 1
            .TabIndex      = 65
            .Visible       = .T.
        ENDWITH

        *-- Say7
        loc_oPag.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oPag.lbl_4c_Label7
            .Caption   = "Devolu" + CHR(231) + CHR(227) + "o de Venda :"
            .Top       = 304
            .Left      = 92
            .Width     = 107
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 50
            .Visible   = .T.
        ENDWITH

        *-- lbl_moeda
        loc_oPag.AddObject("lbl_4c_Lbl_moeda", "Label")
        WITH loc_oPag.lbl_4c_Lbl_moeda
            .Caption   = "Moeda : "
            .Top       = 180
            .Left      = 574
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 56
            .Visible   = .T.
        ENDWITH

        *-- get_cd_moeda  (legado ControlSource = SigParam.MoePadVens -> BO.this_cMoepadvens, char)
        loc_oPag.AddObject("txt_4c_Cd_moeda", "TextBox")
        WITH loc_oPag.txt_4c_Cd_moeda
            .Value         = ""
            .Top           = 176
            .Left          = 620
            .Width         = 32
            .Height        = 23
            .InputMask     = "!!!"
            .SpecialEffect = 1
            .TabIndex      = 15
            .Visible       = .T.
        ENDWITH

        *-- Say6
        loc_oPag.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPag.lbl_4c_Label6
            .Caption   = "Venda :"
            .Top       = 279
            .Left      = 160
            .Width     = 39
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 49
            .Visible   = .T.
        ENDWITH

        *-- Say5
        *-- SCX nao declara Width (classe AutoSize) - largura do TEXTO medida no VFP9 (TXTWIDTH * FONTMETRIC)
        loc_oPag.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPag.lbl_4c_Label5
            .Caption   = "Conserto da Loja :"
            .Top       = 254
            .Left      = 108
            .Width     = 89
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 48
            .Visible   = .T.
        ENDWITH

        *-- Say16
        loc_oPag.AddObject("lbl_4c_Label16", "Label")
        WITH loc_oPag.lbl_4c_Label16
            .Caption   = "Cancelamento Pedido s/Bx Estq : "
            .Top       = 281
            .Left      = 455
            .Width     = 163
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 62
            .Visible   = .T.
        ENDWITH

        *-- Say2
        *-- SCX nao declara Width (classe AutoSize) - largura do TEXTO medida no VFP9 (TXTWIDTH * FONTMETRIC)
        loc_oPag.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPag.lbl_4c_Label2
            .Caption   = "Conserto p/ Fornecedor :"
            .Top       = 180
            .Left      = 75
            .Width     = 122
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 45
            .Visible   = .T.
        ENDWITH

        *-- Say19
        loc_oPag.AddObject("lbl_4c_Label19", "Label")
        WITH loc_oPag.lbl_4c_Label19
            .Caption   = "Baixa SubNivel Por : "
            .Top       = 331
            .Left      = 517
            .Width     = 101
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 59
            .Visible   = .T.
        ENDWITH

        *-- Say8
        loc_oPag.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oPag.lbl_4c_Label8
            .Caption   = "Cria lista Reduzida de Clientes : "
            .Top       = 349
            .Left      = 462
            .Width     = 156
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 59
            .Visible   = .T.
        ENDWITH

        *-- Get_Devolucao  (legado ControlSource = Sigparam.opdevols -> BO.this_cOpdevols, char)
        loc_oPag.AddObject("txt_4c_Devolucao", "TextBox")
        WITH loc_oPag.txt_4c_Devolucao
            .Value         = ""
            .Top           = 301
            .Left          = 203
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .TabIndex      = 7
            .Visible       = .T.
        ENDWITH

        *-- Label1
        loc_oPag.AddObject("lbl_4c_Lbl1", "Label")
        WITH loc_oPag.lbl_4c_Lbl1
            .Caption   = "Validade Venda p/ Devolu" + CHR(231) + CHR(227) + "o : "
            .Top       = 155
            .Left      = 467
            .Width     = 151
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 55
            .Visible   = .T.
        ENDWITH

        *-- Get_ValDevs  (legado ControlSource = Sigparam.valdevs -> BO.this_nValdevs, numeric)
        loc_oPag.AddObject("txt_4c_ValDevs", "TextBox")
        WITH loc_oPag.txt_4c_ValDevs
            .Value         = 0
            .Top           = 151
            .Left          = 620
            .Width         = 47
            .Height        = 23
            .InputMask     = "99999"
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Courier New"
            .SpecialEffect = 1
            .TabIndex      = 14
            .Visible       = .T.
        ENDWITH

        *-- get_ds_moeda
        loc_oPag.AddObject("txt_4c_Ds_moeda", "TextBox")
        WITH loc_oPag.txt_4c_Ds_moeda
            .Value         = ""
            .Top           = 176
            .Left          = 653
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 16
            .Visible       = .T.
        ENDWITH

        *-- BloqCheque  (legado ControlSource = Sigparam.bloqcheqs -> BO.this_lBloqcheqs, bit)
        loc_oPag.AddObject("chk_4c_BloqCheque", "CheckBox")
        WITH loc_oPag.chk_4c_BloqCheque
            .Value     = 1
            .Caption   = "Bloqueia Contas com Cheques Devolvidos Penden" + "tes"
            .Top       = 414
            .Left      = 58
            .Width     = 336
            .Height    = 17
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 32
            .Visible   = .T.
        ENDWITH

        *-- Optiongroup2  (legado ControlSource = Sigparam.MascNums -> BO.this_nMascnums, numeric)
        loc_oPag.AddObject("opt_4c_Optiongroup2", "OptionGroup")
        WITH loc_oPag.opt_4c_Optiongroup2
            .ButtonCount = 2
            .Value       = 1
            .Top         = 202
            .Left        = 616
            .Width       = 137
            .Height      = 23
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 18
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Letras"
                .Top       = 3
                .Left      = 4
                .Width     = 48
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(250) + "meros"
                .Top       = 3
                .Left      = 62
                .Width     = 60
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- chequelcred  (legado ControlSource = Sigparam.chqlcreds -> BO.this_lChqlcreds, bit)
        loc_oPag.AddObject("chk_4c_Chequelcred", "CheckBox")
        WITH loc_oPag.chk_4c_Chequelcred
            .Value     = 0
            .Caption   = "Considera Cheques Pendentes na Libera" + CHR(231) + ;
                         CHR(227) + "o de Cr" + CHR(233) + "dito"
            .Top       = 432
            .Left      = 58
            .Width     = 336
            .Height    = 17
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 33
            .Visible   = .T.
        ENDWITH

        *-- LiblCred  (legado ControlSource = Sigparam.liblcreds -> BO.this_lLiblcreds, bit)
        loc_oPag.AddObject("chk_4c_LiblCred", "CheckBox")
        WITH loc_oPag.chk_4c_LiblCred
            .Value     = 0
            .Caption   = "Libera Limite de Cr" + CHR(233) + ;
                         "dito com a Senha do Dia"
            .Top       = 451
            .Left      = 58
            .Width     = 336
            .Height    = 17
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 34
            .Visible   = .T.
        ENDWITH

        *-- Get_ds_moec
        loc_oPag.AddObject("txt_4c_Ds_moec", "TextBox")
        WITH loc_oPag.txt_4c_Ds_moec
            .Value         = ""
            .Top           = 227
            .Left          = 654
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 19
            .Visible       = .T.
        ENDWITH

        *-- Chk_EstMin  (legado ControlSource = Sigparam.chkmins -> BO.this_lChkmins, bit)
        loc_oPag.AddObject("chk_4c_Chk_EstMin", "CheckBox")
        WITH loc_oPag.chk_4c_Chk_EstMin
            .Value     = 0
            .Caption   = "Checar Estoque M" + CHR(237) + "nimo por Empresa"
            .Top       = 414
            .Left      = 439
            .Width     = 192
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 40
            .Visible   = .T.
        ENDWITH

        *-- Chk_Congv  (legado ControlSource = Sigparam.congvaces -> BO.this_lCongvaces, bit)
        loc_oPag.AddObject("chk_4c_Chk_Congv", "CheckBox")
        WITH loc_oPag.chk_4c_Chk_Congv
            .Value     = 0
            .Caption   = "Checar Acessos na Consulta Gen" + CHR(233) + ;
                         "rica de Vendas"
            .Top       = 470
            .Left      = 58
            .Width     = 252
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 35
            .Visible   = .T.
        ENDWITH

        *-- chk_mudemp  (legado ControlSource = Sigparam.blqmemps -> BO.this_lBlqmemps, bit)
        loc_oPag.AddObject("chk_4c_Chk_mudemp", "CheckBox")
        WITH loc_oPag.chk_4c_Chk_mudemp
            .Value     = 0
            .Caption   = "Bloqueia op" + CHR(231) + CHR(227) + ;
                         "o de Mudar de Empresa "
            .Top       = 432
            .Left      = 439
            .Width     = 200
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 41
            .Visible   = .T.
        ENDWITH

        *-- get_reposicao  (legado ControlSource = Sigparam.oprepos -> BO.this_nOprepos, numeric)
        loc_oPag.AddObject("txt_4c_Reposicao", "TextBox")
        WITH loc_oPag.txt_4c_Reposicao
            .Value         = 0
            .Top           = 378
            .Left          = 203
            .Width         = 24
            .Height        = 23
            .Format        = "K"
            .InputMask     = "99"
            .MaxLength     = 2
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .TabIndex      = 12
            .Visible       = .T.
        ENDWITH

        *-- Get_dopecf  (legado ControlSource = Sigparam.doppecfs -> BO.this_cDoppecfs, char)
        loc_oPag.AddObject("txt_4c_Dopecf", "TextBox")
        WITH loc_oPag.txt_4c_Dopecf
            .Value         = ""
            .Top           = 252
            .Left          = 620
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Courier New"
            .SpecialEffect = 1
            .TabIndex      = 20
            .Visible       = .T.
        ENDWITH

        *-- Get_dopbxest  (legado ControlSource = Sigparam.dopbxests -> BO.this_cDopbxests, char)
        loc_oPag.AddObject("txt_4c_Dopbxest", "TextBox")
        WITH loc_oPag.txt_4c_Dopbxest
            .Value         = ""
            .Top           = 302
            .Left          = 620
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Courier New"
            .SpecialEffect = 1
            .TabIndex      = 22
            .Visible       = .T.
        ENDWITH

        *-- get_dopecf2  (legado ControlSource = Sigparam.doppecf2s -> BO.this_cDoppecf2s, char)
        loc_oPag.AddObject("txt_4c_Dopecf2", "TextBox")
        WITH loc_oPag.txt_4c_Dopecf2
            .Value         = ""
            .Top           = 277
            .Left          = 620
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Courier New"
            .SpecialEffect = 1
            .TabIndex      = 21
            .Visible       = .T.
        ENDWITH

        *-- Chk_AcOpPend  (legado ControlSource = Sigparac.acroppds -> BO.this_lAcroppds, bit)
        loc_oPag.AddObject("chk_4c_Chk_AcOpPend", "CheckBox")
        WITH loc_oPag.chk_4c_Chk_AcOpPend
            .Value     = 0
            .Caption   = "Checar Acessos no Relat" + CHR(243) + ;
                         "rio de Op.Pendente"
            .Top       = 451
            .Left      = 439
            .Width     = 237
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 42
            .Visible   = .T.
        ENDWITH

        *-- Chk_ObsAuditoria  (legado ControlSource = Sigparac.ObsAudts -> BO.this_nObsaudts, numeric)
        loc_oPag.AddObject("chk_4c_Chk_ObsAuditoria", "CheckBox")
        WITH loc_oPag.chk_4c_Chk_ObsAuditoria
            .Value     = 0
            .Caption   = "Observa" + CHR(231) + CHR(227) + ;
                         "o na Auditoria de Contas"
            .Top       = 470
            .Left      = 439
            .Width     = 189
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 43
            .Visible   = .T.
        ENDWITH

        *-- Chk_LibTroca  (legado ControlSource = Sigparac.LibTrEmps -> BO.this_nLibtremps, numeric)
        loc_oPag.AddObject("chk_4c_Chk_LibTroca", "CheckBox")
        WITH loc_oPag.chk_4c_Chk_LibTroca
            .Value     = 0
            .Caption   = "Liberar troca de empresa no transporte por op" + "era" + ;
                         CHR(231) + CHR(227) + "o"
            .Top       = 507
            .Left      = 439
            .Width     = 274
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 39
            .Visible   = .T.
        ENDWITH

        *-- chkEntrega02
        loc_oPag.AddObject("chk_4c_ChkEntrega02", "CheckBox")
        WITH loc_oPag.chk_4c_ChkEntrega02
            .Value     = 0
            .Caption   = "Segunda-feira"
            .Top       = 559
            .Left      = 156
            .Width     = 86
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 25
            .Visible   = .T.
        ENDWITH

        *-- chkEntregaDo
        loc_oPag.AddObject("chk_4c_ChkEntregaDo", "CheckBox")
        WITH loc_oPag.chk_4c_ChkEntregaDo
            .Value     = 0
            .Caption   = "Domingos"
            .Top       = 559
            .Left      = 65
            .Width     = 64
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 24
            .Visible   = .T.
        ENDWITH

        *-- chkEntrega04
        loc_oPag.AddObject("chk_4c_ChkEntrega04", "CheckBox")
        WITH loc_oPag.chk_4c_ChkEntrega04
            .Value     = 0
            .Caption   = "Quarta-feira"
            .Top       = 559
            .Left      = 346
            .Width     = 78
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 27
            .Visible   = .T.
        ENDWITH

        *-- chkEntrega03
        loc_oPag.AddObject("chk_4c_ChkEntrega03", "CheckBox")
        WITH loc_oPag.chk_4c_ChkEntrega03
            .Value     = 0
            .Caption   = "Ter" + CHR(231) + "a-feira"
            .Top       = 559
            .Left      = 260
            .Width     = 71
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 26
            .Visible   = .T.
        ENDWITH

        *-- chkEntrega06
        loc_oPag.AddObject("chk_4c_ChkEntrega06", "CheckBox")
        WITH loc_oPag.chk_4c_ChkEntrega06
            .Value     = 0
            .Caption   = "Sexta-feira"
            .Top       = 579
            .Left      = 156
            .Width     = 72
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 29
            .Visible   = .T.
        ENDWITH

        *-- chkEntrega05
        loc_oPag.AddObject("chk_4c_ChkEntrega05", "CheckBox")
        WITH loc_oPag.chk_4c_ChkEntrega05
            .Value     = 0
            .Caption   = "Quinta-feira"
            .Top       = 579
            .Left      = 65
            .Width     = 76
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 28
            .Visible   = .T.
        ENDWITH

        *-- chkEntregaFe
        loc_oPag.AddObject("chk_4c_ChkEntregaFe", "CheckBox")
        WITH loc_oPag.chk_4c_ChkEntregaFe
            .Value     = 0
            .Caption   = "Feriados"
            .Top       = 579
            .Left      = 346
            .Width     = 59
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 31
            .Visible   = .T.
        ENDWITH

        *-- chkEntregaSa
        loc_oPag.AddObject("chk_4c_ChkEntregaSa", "CheckBox")
        WITH loc_oPag.chk_4c_ChkEntregaSa
            .Value     = 0
            .Caption   = "S" + CHR(225) + "bados"
            .Top       = 579
            .Left      = 260
            .Width     = 59
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 30
            .Visible   = .T.
        ENDWITH

        *-- Chk_SenhDEmp  (legado ControlSource = Sigparac.SenhDEmps -> BO.this_lSenhdemps, bit)
        loc_oPag.AddObject("chk_4c_Chk_SenhDEmp", "CheckBox")
        WITH loc_oPag.chk_4c_Chk_SenhDEmp
            .Value     = 0
            .Caption   = "Acrescentar Numero da Empresa na Senha do Dia"
            .Top       = 488
            .Left      = 58
            .Width     = 256
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 36
            .Visible   = .T.
        ENDWITH

        *-- Check1  (legado ControlSource = Sigparac.BlqTits -> BO.this_nBlqtits, numeric)
        loc_oPag.AddObject("chk_4c_Check1", "CheckBox")
        WITH loc_oPag.chk_4c_Check1
            .Value     = 0
            .Caption   = "Bloquear Titulos Duplicados (Liberar com Senh" + "a)"
            .Top       = 488
            .Left      = 439
            .Width     = 247
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 37
            .Visible   = .T.
        ENDWITH

        *-- Check7  (legado ControlSource = Sigparac.CanAudits -> BO.this_nCanaudits, numeric)
        loc_oPag.AddObject("chk_4c_Check7", "CheckBox")
        WITH loc_oPag.chk_4c_Check7
            .Value     = 0
            .Caption   = "Checar Acesso Para DesAuditar Lan" + CHR(231) + ;
                         "amentos de C.Corrente"
            .Top       = 507
            .Left      = 58
            .Width     = 308
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 38
            .Visible   = .T.
        ENDWITH

        *-- Optiongroup3  (legado ControlSource = Sigparac.Bxods -> BO.this_nBxods, numeric)
        loc_oPag.AddObject("opt_4c_Optiongroup3", "OptionGroup")
        WITH loc_oPag.opt_4c_Optiongroup3
            .ButtonCount = 2
            .Value       = 2
            .Top         = 327
            .Left        = 618
            .Width       = 137
            .Height      = 23
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 23
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Origem"
                .Top       = 3
                .Left      = 4
                .Width     = 52
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "Destino"
                .Top       = 3
                .Left      = 70
                .Width     = 54
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Optiongroup1  (legado ControlSource = Sigparac.listaCli -> BO.this_nListacli, numeric)
        loc_oPag.AddObject("opt_4c_Optiongroup1", "OptionGroup")
        WITH loc_oPag.opt_4c_Optiongroup1
            .ButtonCount = 2
            .Value       = 2
            .Top         = 345
            .Left        = 618
            .Width       = 137
            .Height      = 23
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .ToolTipText = "Cria lista reduzida para n" + CHR(227) + ;
                           "o selecionar todos os clientes do banco. usad" + ;
                           "o no SIGOPFIN."
            .TabIndex    = 23
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 3
                .Left      = 4
                .Width     = 34
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 3
                .Left      = 70
                .Width     = 37
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPagina5 - controles da Page5
    * (SIGPARAM.Page.Page5 legado - 58 objetos, 28 TextBox).
    * Top/Left/Width/Height/Font/cores EXATOS do dump (PILAR 1). Os Top do
    * legado JA sao relativos a Page e o PageFrame migrado repete o
    * Top = -48 do legado, logo a transcricao eh 1:1 (sem offset).
    * Cada Label que o SCX declara com AutoSize = .T. sai aqui com
    * AutoSize = .F. + a Width/Height do proprio SCX: AutoSize eh no-op em
    * Label criado por AddObject (regra #23), e esses numeros JA SAO o
    * auto-size que o Form Designer calculou. Label sem ForeColor no dump
    * recebe o canonico RGB(90, 90, 90) (regra #12), porque a Page tem
    * Picture clara. ControlSource do legado NAO eh reproduzido - cada
    * campo tras no comentario a property do BO que a Fase 7/8 vai ligar
    * em FormParaBO/BOParaForm.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPagina5()
        LOCAL loc_oPag
        loc_oPag = THIS.pgf_4c_Paginas.Page5

        *-- Say5
        loc_oPag.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPag.lbl_4c_Label5
            .Caption   = "Ordem de Baixa :"
            .Top       = 446
            .Left      = 216
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 42
            .Visible   = .T.
        ENDWITH

        *-- optOrdBaixas  (legado ControlSource = Sigparam.baixas -> BO.this_nBaixas, numeric)
        loc_oPag.AddObject("opt_4c_OptOrdBaixas", "OptionGroup")
        WITH loc_oPag.opt_4c_OptOrdBaixas
            .ButtonCount = 2
            .Value       = 1
            .Top         = 441
            .Left        = 301
            .Width       = 151
            .Height      = 27
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 20
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Vencimento"
                .Top       = 5
                .Left      = 5
                .Width     = 83
                .Height    = 17
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "Moeda"
                .Top       = 5
                .Left      = 91
                .Width     = 55
                .Height    = 17
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Say10
        loc_oPag.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oPag.lbl_4c_Label10
            .Caption   = "Altera Hist" + CHR(243) + "rico :"
            .Top       = 475
            .Left      = 219
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 44
            .Visible   = .T.
        ENDWITH

        *-- Say21
        loc_oPag.AddObject("lbl_4c_Label21", "Label")
        WITH loc_oPag.lbl_4c_Label21
            .Caption   = "Dias Car" + CHR(234) + "ncia :"
            .Top       = 466
            .Left      = 414
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 50
            .Visible   = .T.
        ENDWITH

        *-- Say19
        loc_oPag.AddObject("lbl_4c_Label19", "Label")
        WITH loc_oPag.lbl_4c_Label19
            .Caption   = "Juros p atraso :"
            .Top       = 422
            .Left      = 410
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 50
            .Visible   = .T.
        ENDWITH

        *-- Say8
        loc_oPag.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oPag.lbl_4c_Label8
            .Caption   = "Multa p atraso :"
            .Top       = 399
            .Left      = 410
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 50
            .Visible   = .T.
        ENDWITH

        *-- Say9
        loc_oPag.AddObject("lbl_4c_Label9", "Label")
        WITH loc_oPag.lbl_4c_Label9
            .Caption   = "e Para Relat" + CHR(243) + "rios :"
            .Top       = 376
            .Left      = 397
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 50
            .Visible   = .T.
        ENDWITH

        *-- Get_ExpSite  (legado ControlSource = SigParac.DirExports -> BO.this_cDirexports, char)
        loc_oPag.AddObject("txt_4c_ExpSite", "TextBox")
        WITH loc_oPag.txt_4c_ExpSite
            .Value         = ""
            .Top           = 372
            .Left          = 491
            .Width         = 157
            .Height        = 23
            .InputMask     = "!!!!!!!!!!/!!!!!!!!!!"
            .SpecialEffect = 1
            .TabIndex      = 17
            .Visible       = .T.
        ENDWITH

        *-- optMudahists  (legado ControlSource = Sigparam.mudahists -> BO.this_nMudahists, numeric)
        loc_oPag.AddObject("opt_4c_OptMudahists", "OptionGroup")
        WITH loc_oPag.opt_4c_OptMudahists
            .ButtonCount = 2
            .Value       = 2
            .Top         = 470
            .Left        = 301
            .Width       = 96
            .Height      = 27
            .AutoSize    = .T.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 21
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 5
                .Left      = 5
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 5
                .Left      = 51
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- get_ds_moeda
        loc_oPag.AddObject("txt_4c_Ds_moeda", "TextBox")
        WITH loc_oPag.txt_4c_Ds_moeda
            .Value         = ""
            .Top           = 499
            .Left          = 526
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 24
            .Visible       = .T.
        ENDWITH

        *-- Say11
        loc_oPag.AddObject("lbl_4c_Label11", "Label")
        WITH loc_oPag.lbl_4c_Label11
            .Caption   = "Tipo de Leitora de Cheques :"
            .Top       = 503
            .Left      = 161
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 45
            .Visible   = .T.
        ENDWITH

        *-- Get_TpLeChq  (legado ControlSource = Sigparam.TpLeChqs -> BO.this_cTplechqs, char)
        loc_oPag.AddObject("cbo_4c_TpLeChq", "ComboBox")
        WITH loc_oPag.cbo_4c_TpLeChq
            .RowSourceType = 1
            .RowSource     = "T-Teclado ,S-Serial,P,M-Manual,C-Cheque Pre,K" + ;
                             "-Pertochek,H-Check-Pronto"
            .Style         = 2
            .Top           = 498
            .Left          = 305
            .Width         = 48
            .Height        = 24
            .SpecialEffect = 1
            .TabIndex      = 22
            .Visible       = .T.
        ENDWITH

        *-- lbl_moeda
        loc_oPag.AddObject("lbl_4c_Lbl_moeda", "Label")
        WITH loc_oPag.lbl_4c_Lbl_moeda
            .Caption   = "Moeda Cheques :"
            .Top       = 503
            .Left      = 402
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 36
            .Visible   = .T.
        ENDWITH

        *-- Say12
        loc_oPag.AddObject("lbl_4c_Label12", "Label")
        WITH loc_oPag.lbl_4c_Label12
            .Caption   = "Tipo de Impressora de Cheques :"
            .Top       = 530
            .Left      = 140
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 46
            .Visible   = .T.
        ENDWITH

        *-- Get_TpImpChq  (legado ControlSource = Sigparam.impcheqs -> BO.this_nImpcheqs, numeric)
        loc_oPag.AddObject("opt_4c_TpImpChq", "OptionGroup")
        WITH loc_oPag.opt_4c_TpImpChq
            .ButtonCount = 2
            .Value       = 1
            .Top         = 526
            .Left        = 301
            .Width       = 214
            .Height      = 27
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 25
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Check Pronto"
                .Top       = 5
                .Left      = 5
                .Width     = 82
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "Impr. Cheques"
                .Top       = 5
                .Left      = 105
                .Width     = 89
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- GetDias  (legado ControlSource = SigParac.qdiascar -> BO.this_nQdiascar, numeric)
        loc_oPag.AddObject("txt_4c_Dias", "TextBox")
        WITH loc_oPag.txt_4c_Dias
            .Value         = 0
            .Top           = 462
            .Left          = 491
            .Width         = 32
            .Height        = 23
            .InputMask     = "99"
            .MaxLength     = 2
            .SpecialEffect = 1
            .ToolTipText   = "Dias de car" + CHR(234) + ;
                             "ncia antes de cobrar juros e multa"
            .TabIndex      = 30
            .Visible       = .T.
        ENDWITH

        *-- GetJuros  (legado ControlSource = SigParac.pjuros -> BO.this_nPjuros, numeric)
        loc_oPag.AddObject("txt_4c_Juros", "TextBox")
        WITH loc_oPag.txt_4c_Juros
            .Value         = 0
            .Top           = 418
            .Left          = 491
            .Width         = 58
            .Height        = 23
            .InputMask     = "999.99"
            .MaxLength     = 2
            .SpecialEffect = 1
            .ToolTipText   = "% Mensal de juros aplicada por atraso no rece" + ;
                             "bimento"
            .TabIndex      = 30
            .Visible       = .T.
        ENDWITH

        *-- get_cd_moeda  (legado ControlSource = SigParam.MoedaCheqs -> BO.this_cMoedacheqs, char)
        loc_oPag.AddObject("txt_4c_Cd_moeda", "TextBox")
        WITH loc_oPag.txt_4c_Cd_moeda
            .Value         = ""
            .Top           = 499
            .Left          = 491
            .Width         = 32
            .Height        = 23
            .InputMask     = "!!!"
            .SpecialEffect = 1
            .TabIndex      = 23
            .Visible       = .T.
        ENDWITH

        *-- getMult  (legado ControlSource = SigParac.pmulta -> BO.this_nPmulta, numeric)
        loc_oPag.AddObject("txt_4c_Mult", "TextBox")
        WITH loc_oPag.txt_4c_Mult
            .Value         = 0
            .Top           = 395
            .Left          = 491
            .Width         = 58
            .Height        = 23
            .InputMask     = "999.99"
            .MaxLength     = 2
            .SpecialEffect = 1
            .ToolTipText   = "% Mensal de multa aplicada por atraso no rece" + ;
                             "bimento"
            .TabIndex      = 30
            .Visible       = .T.
        ENDWITH

        *-- Get1  (legado ControlSource = SigParac.mmvencs -> BO.this_nMmvencs, numeric)
        loc_oPag.AddObject("txt_4c_1", "TextBox")
        WITH loc_oPag.txt_4c_1
            .Value         = 0
            .Top           = 580
            .Left          = 305
            .Width         = 24
            .Height        = 23
            .InputMask     = "99"
            .MaxLength     = 2
            .SpecialEffect = 1
            .TabIndex      = 30
            .Visible       = .T.
        ENDWITH

        *-- get_Meses  (legado ControlSource = SigParac.Mesvencs -> BO.this_nMesvencs, numeric)
        loc_oPag.AddObject("txt_4c_Meses", "TextBox")
        WITH loc_oPag.txt_4c_Meses
            .Value         = 0
            .Top           = 555
            .Left          = 305
            .Width         = 24
            .Height        = 23
            .InputMask     = "99"
            .MaxLength     = 2
            .SpecialEffect = 1
            .TabIndex      = 26
            .Visible       = .T.
        ENDWITH

        *-- Say13
        loc_oPag.AddObject("lbl_4c_Label13", "Label")
        WITH loc_oPag.lbl_4c_Label13
            .Caption   = "Qtde de Meses P/Impress" + CHR(227) + ;
                         "o do Venc. na Data :"
            .Top       = 559
            .Left      = 71
            .Width     = 230
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 47
            .Visible   = .T.
        ENDWITH

        *-- Say14
        loc_oPag.AddObject("lbl_4c_Label14", "Label")
        WITH loc_oPag.lbl_4c_Label14
            .Caption   = "Qtde de Meses Permitido no Venc. de Parcelas " + ":"
            .Top       = 584
            .Left      = 70
            .Width     = 231
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 48
            .Visible   = .T.
        ENDWITH

        *-- Say15
        loc_oPag.AddObject("lbl_4c_Label15", "Label")
        WITH loc_oPag.lbl_4c_Label15
            .Caption   = "Op" + CHR(231) + CHR(227) + "o :"
            .Top       = 559
            .Left      = 397
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 43
            .Visible   = .T.
        ENDWITH

        *-- Say16
        loc_oPag.AddObject("lbl_4c_Label16", "Label")
        WITH loc_oPag.lbl_4c_Label16
            .Caption   = "Recbto/Pagto :"
            .Top       = 584
            .Left      = 362
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 31
            .Visible   = .T.
        ENDWITH

        *-- Chk_InibAmbos  (legado ControlSource = Sigparac.iapgrcs -> BO.this_nIapgrcs, numeric)
        loc_oPag.AddObject("chk_4c_Chk_InibAmbos", "CheckBox")
        WITH loc_oPag.chk_4c_Chk_InibAmbos
            .Value     = 0
            .Caption   = "Inibir Op" + CHR(231) + CHR(227) + "o Ambos"
            .Top       = 584
            .Left      = 443
            .Width     = 111
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 32
            .Visible   = .T.
        ENDWITH

        *-- Get_grupop  (legado ControlSource = SigParam.grupopags -> BO.this_cGrupopags, char)
        loc_oPag.AddObject("txt_4c_Grupop", "TextBox")
        WITH loc_oPag.txt_4c_Grupop
            .Value         = ""
            .Top           = 172
            .Left          = 23
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .SpecialEffect = 1
            .TabIndex      = 1
            .Visible       = .T.
        ENDWITH

        *-- Get_grupor  (legado ControlSource = SigParam.gruporecs -> BO.this_cGruporecs, char)
        loc_oPag.AddObject("txt_4c_Grupor", "TextBox")
        WITH loc_oPag.txt_4c_Grupor
            .Value         = ""
            .Top           = 215
            .Left          = 23
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .SpecialEffect = 1
            .TabIndex      = 4
            .Visible       = .T.
        ENDWITH

        *-- Get_grupojur  (legado ControlSource = Sigparam.grupojuros -> BO.this_cGrupojuros, char)
        loc_oPag.AddObject("txt_4c_Grupojur", "TextBox")
        WITH loc_oPag.txt_4c_Grupojur
            .Value         = ""
            .Top           = 258
            .Left          = 23
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .SpecialEffect = 1
            .TabIndex      = 7
            .Visible       = .T.
        ENDWITH

        *-- Get_gruacertos  (legado ControlSource = Sigparam.gruacertos -> BO.this_cGruacertos, char)
        loc_oPag.AddObject("txt_4c_Gruacertos", "TextBox")
        WITH loc_oPag.txt_4c_Gruacertos
            .Value         = ""
            .Top           = 344
            .Left          = 23
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .SpecialEffect = 1
            .TabIndex      = 13
            .Visible       = .T.
        ENDWITH

        *-- Get_LimAcertos  (legado ControlSource = Sigparam.canccreds -> BO.this_nCanccreds, numeric)
        loc_oPag.AddObject("txt_4c_LimAcertos", "TextBox")
        WITH loc_oPag.txt_4c_LimAcertos
            .Value         = 0
            .Top           = 420
            .Left          = 305
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .SpecialEffect = 1
            .TabIndex      = 19
            .Visible       = .T.
        ENDWITH

        *-- GetAmbos  (legado ControlSource = Sigparac.TitopcA -> BO.this_cTitopca, char)
        loc_oPag.AddObject("txt_4c_Ambos", "TextBox")
        WITH loc_oPag.txt_4c_Ambos
            .Value         = ""
            .Top           = 555
            .Left          = 551
            .Width         = 52
            .Height        = 23
            .Alignment     = 3
            .SpecialEffect = 1
            .TabIndex      = 29
            .Visible       = .T.
        ENDWITH

        *-- GetNao  (legado ControlSource = Sigparac.TitopcN -> BO.this_cTitopcn, char)
        loc_oPag.AddObject("txt_4c_Nao", "TextBox")
        WITH loc_oPag.txt_4c_Nao
            .Value         = ""
            .Top           = 555
            .Left          = 497
            .Width         = 52
            .Height        = 23
            .Alignment     = 3
            .SpecialEffect = 1
            .TabIndex      = 28
            .Visible       = .T.
        ENDWITH

        *-- GetSim  (legado ControlSource = Sigparac.TitopcS -> BO.this_cTitopcs, char)
        loc_oPag.AddObject("txt_4c_Sim", "TextBox")
        WITH loc_oPag.txt_4c_Sim
            .Value         = ""
            .Top           = 555
            .Left          = 443
            .Width         = 52
            .Height        = 23
            .Alignment     = 3
            .SpecialEffect = 1
            .TabIndex      = 27
            .Visible       = .T.
        ENDWITH

        *-- get_grupop1  (legado ControlSource = SigParam.grupopart -> BO.this_cGrupopart, char)
        loc_oPag.AddObject("txt_4c_Grupop1", "TextBox")
        WITH loc_oPag.txt_4c_Grupop1
            .Value         = ""
            .Top           = 302
            .Left          = 23
            .Width         = 80
            .Height        = 25
            .Alignment     = 3
            .SpecialEffect = 1
            .TabIndex      = 10
            .Visible       = .T.
        ENDWITH

        *-- Get_contap  (legado ControlSource = SigParam.contapags -> BO.this_cContapags, char)
        loc_oPag.AddObject("txt_4c_Contap", "TextBox")
        WITH loc_oPag.txt_4c_Contap
            .Value         = ""
            .Top           = 172
            .Left          = 105
            .Width         = 80
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 2
            .Visible       = .T.
        ENDWITH

        *-- Get_contar  (legado ControlSource = SigParam.contarecs -> BO.this_cContarecs, char)
        loc_oPag.AddObject("txt_4c_Contar", "TextBox")
        WITH loc_oPag.txt_4c_Contar
            .Value         = ""
            .Top           = 215
            .Left          = 105
            .Width         = 80
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 5
            .Visible       = .T.
        ENDWITH

        *-- Get_contajur  (legado ControlSource = Sigparam.contajuros -> BO.this_cContajuros, char)
        loc_oPag.AddObject("txt_4c_Contajur", "TextBox")
        WITH loc_oPag.txt_4c_Contajur
            .Value         = ""
            .Top           = 258
            .Left          = 105
            .Width         = 80
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 8
            .Visible       = .T.
        ENDWITH

        *-- Get_conacertos  (legado ControlSource = Sigparam.conacertos -> BO.this_cConacertos, char)
        loc_oPag.AddObject("txt_4c_Conacertos", "TextBox")
        WITH loc_oPag.txt_4c_Conacertos
            .Value         = ""
            .Top           = 344
            .Left          = 105
            .Width         = 80
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 14
            .Visible       = .T.
        ENDWITH

        *-- get_contap1  (legado ControlSource = SigParam.contapart -> BO.this_cContapart, char)
        loc_oPag.AddObject("txt_4c_Contap1", "TextBox")
        WITH loc_oPag.txt_4c_Contap1
            .Value         = ""
            .Top           = 302
            .Left          = 105
            .Width         = 80
            .Height        = 25
            .SpecialEffect = 1
            .TabIndex      = 11
            .Visible       = .T.
        ENDWITH

        *-- Say23
        loc_oPag.AddObject("lbl_4c_Label23", "Label")
        WITH loc_oPag.lbl_4c_Label23
            .Caption   = "Grupo / Conta de Pagamento"
            .Top       = 157
            .Left      = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 34
            .Visible   = .T.
        ENDWITH

        *-- Get_dcontap
        loc_oPag.AddObject("txt_4c_Dcontap", "TextBox")
        WITH loc_oPag.txt_4c_Dcontap
            .Value         = ""
            .Top           = 172
            .Left          = 187
            .Width         = 318
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 3
            .Visible       = .T.
        ENDWITH

        *-- Get_dcontar
        loc_oPag.AddObject("txt_4c_Dcontar", "TextBox")
        WITH loc_oPag.txt_4c_Dcontar
            .Value         = ""
            .Top           = 215
            .Left          = 187
            .Width         = 318
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 6
            .Visible       = .T.
        ENDWITH

        *-- Get_dcontajur
        loc_oPag.AddObject("txt_4c_Dcontajur", "TextBox")
        WITH loc_oPag.txt_4c_Dcontajur
            .Value         = ""
            .Top           = 258
            .Left          = 187
            .Width         = 318
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 9
            .Visible       = .T.
        ENDWITH

        *-- get_dcontap1
        loc_oPag.AddObject("txt_4c_Dcontap1", "TextBox")
        WITH loc_oPag.txt_4c_Dcontap1
            .Value         = ""
            .Top           = 302
            .Left          = 187
            .Width         = 318
            .Height        = 25
            .SpecialEffect = 1
            .TabIndex      = 12
            .Visible       = .T.
        ENDWITH

        *-- get_dconacertos
        loc_oPag.AddObject("txt_4c_Dconacertos", "TextBox")
        WITH loc_oPag.txt_4c_Dconacertos
            .Value         = ""
            .Top           = 344
            .Left          = 187
            .Width         = 318
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 15
            .Visible       = .T.
        ENDWITH

        *-- Say7
        loc_oPag.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oPag.lbl_4c_Label7
            .Caption   = "Grupo / Conta de Pagamento"
            .Top       = 157
            .Left      = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 33
            .Visible   = .T.
        ENDWITH

        *-- Say17
        loc_oPag.AddObject("lbl_4c_Label17", "Label")
        WITH loc_oPag.lbl_4c_Label17
            .Caption   = "Grupo / Conta de Juros (Condi" + CHR(231) + CHR(227) + ;
                         "o de Pagamento)"
            .Top       = 286
            .Left      = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 37
            .Visible   = .T.
        ENDWITH

        *-- Say2
        loc_oPag.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPag.lbl_4c_Label2
            .Caption   = "Grupo / Conta de Acertos de Arredondamento"
            .Top       = 329
            .Left      = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 35
            .Visible   = .T.
        ENDWITH

        *-- Say3
        loc_oPag.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPag.lbl_4c_Label3
            .Caption   = "Grupo / Conta de Recebimento"
            .Top       = 200
            .Left      = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 41
            .Visible   = .T.
        ENDWITH

        *-- Say6
        loc_oPag.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPag.lbl_4c_Label6
            .Caption   = "Grupo / Conta de Juros (Prorroga" + CHR(231) + CHR(227) + ;
                         "o de Cheques)"
            .Top       = 243
            .Left      = 23
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 38
            .Visible   = .T.
        ENDWITH

        *-- Say4
        loc_oPag.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPag.lbl_4c_Label4
            .Caption   = "Lim. Toler" + CHR(226) + "ncia para acerto de centavos :"
            .Top       = 424
            .Left      = 100
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 39
            .Visible   = .T.
        ENDWITH

        *-- Say1
        loc_oPag.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPag.lbl_4c_Label1
            .Caption   = "Descritivo D/C p/ Grade da CC Individual :"
            .Top       = 376
            .Left      = 98
            .Width     = 203
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 49
            .Visible   = .T.
        ENDWITH

        *-- Get_transp  (legado ControlSource = Sigparam.drivets -> BO.this_cDrivets, char)
        loc_oPag.AddObject("txt_4c_Transp", "TextBox")
        WITH loc_oPag.txt_4c_Transp
            .Value         = ""
            .Top           = 372
            .Left          = 305
            .Width         = 59
            .Height        = 23
            .InputMask     = "!!!/!!!"
            .SpecialEffect = 1
            .TabIndex      = 16
            .Visible       = .T.
        ENDWITH

        *-- Check1
        loc_oPag.AddObject("chk_4c_Check1", "CheckBox")
        WITH loc_oPag.chk_4c_Check1
            .Value     = 0
            .Caption   = "Apresenta Matriz/Filial nas Grades :"
            .Top       = 401
            .Left      = 96
            .Width     = 188
            .Height    = 15
            .Alignment = 1
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 18
            .Visible   = .T.
        ENDWITH

        *-- chkUniHists  (legado ControlSource = Sigparac.UniHists -> BO.this_nUnihists, numeric)
        loc_oPag.AddObject("chk_4c_ChkUniHists", "CheckBox")
        WITH loc_oPag.chk_4c_ChkUniHists
            .Value         = 0
            .Caption       = "Unificar Hist" + CHR(243) + "ricos"
            .Top           = 584
            .Left          = 587
            .Width         = 103
            .Height        = 15
            .Alignment     = 0
            .AutoSize      = .F.
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .BackStyle     = 0
            .SpecialEffect = 1
            .ToolTipText   = "Deixa o Hist" + CHR(243) + ;
                             "rico do Banco com a mesma Informa" + CHR(231) + CHR(227) + ;
                             "o do hist" + CHR(243) + "rico do Cliente."
            .TabIndex      = 6
            .Visible       = .T.
        ENDWITH

        *-- Say18
        loc_oPag.AddObject("lbl_4c_Label18", "Label")
        WITH loc_oPag.lbl_4c_Label18
            .Caption   = "% ao mes"
            .Top       = 400
            .Left      = 554
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 31
            .Visible   = .T.
        ENDWITH

        *-- Say20
        loc_oPag.AddObject("lbl_4c_Label20", "Label")
        WITH loc_oPag.lbl_4c_Label20
            .Caption   = "% ao mes"
            .Top       = 423
            .Left      = 554
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 31
            .Visible   = .T.
        ENDWITH

    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPagina6 - controles da Page6
    * (SIGPARAM.Page.Page6 legado - 70 objetos, 20 TextBox).
    * Top/Left/Width/Height/Font/cores EXATOS do dump (PILAR 1). Os Top do
    * legado JA sao relativos a Page e o PageFrame migrado repete o
    * Top = -48 do legado, logo a transcricao eh 1:1 (sem offset).
    * Cada Label que o SCX declara com AutoSize = .T. sai aqui com
    * AutoSize = .F. + a Width/Height do proprio SCX: AutoSize eh no-op em
    * Label criado por AddObject (regra #23), e esses numeros JA SAO o
    * auto-size que o Form Designer calculou. Label sem ForeColor no dump
    * recebe o canonico RGB(90, 90, 90) (regra #12), porque a Page tem
    * Picture clara. ControlSource do legado NAO eh reproduzido - cada
    * campo tras no comentario a property do BO que a Fase 7/8 vai ligar
    * em FormParaBO/BOParaForm.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPagina6()
        LOCAL loc_oPag
        loc_oPag = THIS.pgf_4c_Paginas.Page6

        *-- Shape4
        loc_oPag.AddObject("shp_4c_Shape4", "Shape")
        WITH loc_oPag.shp_4c_Shape4
            .Top           = 361
            .Left          = 42
            .Width         = 322
            .Height        = 2
            .BackStyle     = 0
            .BorderStyle   = 1
            .BorderWidth   = 2
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- Label20
        loc_oPag.AddObject("lbl_4c_Lbl20", "Label")
        WITH loc_oPag.lbl_4c_Lbl20
            .Caption   = "Preenche UF EX p/ Cliente Estrangeiro :"
            .Top       = 476
            .Left      = 430
            .Width     = 192
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 72
            .Visible   = .T.
        ENDWITH

        *-- Shape5
        loc_oPag.AddObject("shp_4c_Shape5", "Shape")
        WITH loc_oPag.shp_4c_Shape5
            .Top           = 409
            .Left          = 42
            .Width         = 322
            .Height        = 2
            .BackStyle     = 0
            .BorderStyle   = 1
            .BorderWidth   = 2
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- Shape6
        loc_oPag.AddObject("shp_4c_Shape6", "Shape")
        WITH loc_oPag.shp_4c_Shape6
            .Top           = 459
            .Left          = 42
            .Width         = 322
            .Height        = 2
            .BackStyle     = 0
            .BorderStyle   = 1
            .BorderWidth   = 2
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- Shape1
        loc_oPag.AddObject("shp_4c_Shape1", "Shape")
        WITH loc_oPag.shp_4c_Shape1
            .Top           = 292
            .Left          = 42
            .Width         = 322
            .Height        = 2
            .BackStyle     = 0
            .BorderStyle   = 1
            .BorderWidth   = 2
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- Label4
        loc_oPag.AddObject("lbl_4c_Lbl4", "Label")
        WITH loc_oPag.lbl_4c_Lbl4
            .Caption   = "Embalagens ? "
            .Top       = 201
            .Left      = 109
            .Width     = 70
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 37
            .Visible   = .T.
        ENDWITH

        *-- Get_HabEmbs  (legado ControlSource = Sigparam.habembs -> BO.this_nHabembs, numeric)
        loc_oPag.AddObject("cbo_4c_HabEmbs", "ComboBox")
        WITH loc_oPag.cbo_4c_HabEmbs
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 196
            .Left          = 183
            .Width         = 48
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 4
            .Visible       = .T.
        ENDWITH

        *-- Label5
        loc_oPag.AddObject("lbl_4c_Lbl5", "Label")
        WITH loc_oPag.lbl_4c_Lbl5
            .Caption   = "Cores ? "
            .Top       = 226
            .Left      = 138
            .Width     = 41
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 38
            .Visible   = .T.
        ENDWITH

        *-- Get_HabCors  (legado ControlSource = Sigparam.habcors -> BO.this_nHabcors, numeric)
        loc_oPag.AddObject("cbo_4c_HabCors", "ComboBox")
        WITH loc_oPag.cbo_4c_HabCors
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 222
            .Left          = 183
            .Width         = 48
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 6
            .Visible       = .T.
        ENDWITH

        *-- Label6
        loc_oPag.AddObject("lbl_4c_Lbl6", "Label")
        WITH loc_oPag.lbl_4c_Lbl6
            .Caption   = "Tamanhos ? "
            .Top       = 200
            .Left      = 295
            .Width     = 62
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 39
            .Visible   = .T.
        ENDWITH

        *-- Say9
        loc_oPag.AddObject("lbl_4c_Label9", "Label")
        WITH loc_oPag.lbl_4c_Label9
            .Caption   = "Qt. Meses para Opera" + CHR(231) + CHR(245) + ;
                         "es Pendentes : "
            .Top       = 422
            .Left      = 427
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 68
            .Visible   = .T.
        ENDWITH

        *-- lbl_moeda
        loc_oPag.AddObject("lbl_4c_Lbl_moeda", "Label")
        WITH loc_oPag.lbl_4c_Lbl_moeda
            .Caption   = "Moeda :"
            .Top       = 324
            .Left      = 87
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 45
            .Visible   = .T.
        ENDWITH

        *-- Say2
        loc_oPag.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPag.lbl_4c_Label2
            .Caption   = "Complemento de Chave : "
            .Top       = 368
            .Left      = 75
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 49
            .Visible   = .T.
        ENDWITH

        *-- Say8
        loc_oPag.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oPag.lbl_4c_Label8
            .Caption   = "Dias p/Hist" + CHR(243) + "rico Cons.Gen" + CHR(233) + ;
                         "rica Produto : "
            .Top       = 397
            .Left      = 422
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 67
            .Visible   = .T.
        ENDWITH

        *-- Say33
        loc_oPag.AddObject("lbl_4c_Label33", "Label")
        WITH loc_oPag.lbl_4c_Label33
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o Processa Pagto : "
            .Top       = 372
            .Left      = 486
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 66
            .Visible   = .T.
        ENDWITH

        *-- Get_TipoFat  (legado ControlSource = SigParac.tpfatPs -> BO.this_cTpfatps, char)
        loc_oPag.AddObject("txt_4c_TipoFat", "TextBox")
        WITH loc_oPag.txt_4c_TipoFat
            .Value         = ""
            .Top           = 248
            .Left          = 359
            .Width         = 29
            .Height        = 21
            .Format        = "K"
            .MaxLength     = 3
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 9
            .Visible       = .T.
        ENDWITH

        *-- get_moemos  (legado ControlSource = SigParam.Moemos -> BO.this_cMoemos, char)
        loc_oPag.AddObject("txt_4c_Moemos", "TextBox")
        WITH loc_oPag.txt_4c_Moemos
            .Value         = ""
            .Top           = 322
            .Left          = 131
            .Width         = 32
            .Height        = 23
            .InputMask     = "!!!"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 12
            .Visible       = .T.
        ENDWITH

        *-- Get_HabTams  (legado ControlSource = Sigparam.habtams -> BO.this_nHabtams, numeric)
        loc_oPag.AddObject("cbo_4c_HabTams", "ComboBox")
        WITH loc_oPag.cbo_4c_HabTams
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 196
            .Left          = 359
            .Width         = 48
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 5
            .Visible       = .T.
        ENDWITH

        *-- Label7
        loc_oPag.AddObject("lbl_4c_Lbl7", "Label")
        WITH loc_oPag.lbl_4c_Lbl7
            .Caption   = "Tipos de Faturamento ? "
            .Top       = 252
            .Left      = 61
            .Width     = 118
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 41
            .Visible   = .T.
        ENDWITH

        *-- Get_HabTifs  (legado ControlSource = Sigparam.habtifs -> BO.this_nHabtifs, numeric)
        loc_oPag.AddObject("cbo_4c_HabTifs", "ComboBox")
        WITH loc_oPag.cbo_4c_HabTifs
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 248
            .Left          = 183
            .Width         = 48
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 8
            .Visible       = .T.
        ENDWITH

        *-- Label1
        loc_oPag.AddObject("lbl_4c_Lbl1", "Label")
        WITH loc_oPag.lbl_4c_Lbl1
            .Caption   = "Transportadoras ? "
            .Top       = 226
            .Left      = 264
            .Width     = 93
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 42
            .Visible   = .T.
        ENDWITH

        *-- Get_HabTras  (legado ControlSource = Sigparam.habtras -> BO.this_nHabtras, numeric)
        loc_oPag.AddObject("cbo_4c_HabTras", "ComboBox")
        WITH loc_oPag.cbo_4c_HabTras
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 222
            .Left          = 359
            .Width         = 48
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 7
            .Visible       = .T.
        ENDWITH

        *-- Label2
        loc_oPag.AddObject("lbl_4c_Lbl2", "Label")
        WITH loc_oPag.lbl_4c_Lbl2
            .Caption   = "Grupo Padr" + CHR(227) + "o de Clientes : "
            .Top       = 171
            .Left      = 488
            .Width     = 134
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 57
            .Visible   = .T.
        ENDWITH

        *-- Label3
        loc_oPag.AddObject("lbl_4c_Lbl3", "Label")
        WITH loc_oPag.lbl_4c_Lbl3
            .Caption   = "Grupo Padr" + CHR(227) + "o de Fornecedores : "
            .Top       = 196
            .Left      = 460
            .Width     = 162
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 58
            .Visible   = .T.
        ENDWITH

        *-- Label8
        loc_oPag.AddObject("lbl_4c_Lbl8", "Label")
        WITH loc_oPag.lbl_4c_Lbl8
            .Caption   = "Grupo Padr" + CHR(227) + "o de Vendedores : "
            .Top       = 221
            .Left      = 469
            .Width     = 153
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 59
            .Visible   = .T.
        ENDWITH

        *-- Label9
        loc_oPag.AddObject("lbl_4c_Lbl9", "Label")
        WITH loc_oPag.lbl_4c_Lbl9
            .Caption   = "Busca Conjuge na Cons.Gen.Vendas :"
            .Top       = 450
            .Left      = 438
            .Width     = 184
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 70
            .Visible   = .T.
        ENDWITH

        *-- Get_Conjuge  (legado ControlSource = Sigparam.conjconvs -> BO.this_nConjconvs, numeric)
        loc_oPag.AddObject("cbo_4c_Conjuge", "ComboBox")
        WITH loc_oPag.cbo_4c_Conjuge
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 446
            .Left          = 625
            .Width         = 48
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 33
            .Visible       = .T.
        ENDWITH

        *-- Label10
        loc_oPag.AddObject("lbl_4c_Lbl10", "Label")
        WITH loc_oPag.lbl_4c_Lbl10
            .Caption   = "Grupo Padr" + CHR(227) + "o de Mostruario : "
            .Top       = 271
            .Left      = 475
            .Width     = 147
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 61
            .Visible   = .T.
        ENDWITH

        *-- Label11
        loc_oPag.AddObject("lbl_4c_Lbl11", "Label")
        WITH loc_oPag.lbl_4c_Lbl11
            .Caption   = "Grupo Padr" + CHR(227) + "o de Pronta Entrega : "
            .Top       = 296
            .Left      = 453
            .Width     = 169
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 62
            .Visible   = .T.
        ENDWITH

        *-- Label12
        loc_oPag.AddObject("lbl_4c_Lbl12", "Label")
        WITH loc_oPag.lbl_4c_Lbl12
            .Caption   = "Grupo/Conta :"
            .Top       = 299
            .Left      = 57
            .Width     = 71
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 44
            .Visible   = .T.
        ENDWITH

        *-- get_ds_moemo
        loc_oPag.AddObject("txt_4c_Ds_moemo", "TextBox")
        WITH loc_oPag.txt_4c_Ds_moemo
            .Value         = ""
            .Top           = 322
            .Left          = 165
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 13
            .Visible       = .T.
        ENDWITH

        *-- Get_grupo  (legado ControlSource = SigParam.GrupoEsts -> BO.this_cGrupoests, char)
        loc_oPag.AddObject("txt_4c_Grupo", "TextBox")
        WITH loc_oPag.txt_4c_Grupo
            .Value         = ""
            .Top           = 168
            .Left          = 56
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 1
            .Visible       = .T.
        ENDWITH

        *-- Get_grmos  (legado ControlSource = SigParam.GrPmos -> BO.this_cGrpmos, char)
        loc_oPag.AddObject("txt_4c_Grmos", "TextBox")
        WITH loc_oPag.txt_4c_Grmos
            .Value         = ""
            .Top           = 297
            .Left          = 131
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 10
            .Visible       = .T.
        ENDWITH

        *-- GetPadCliente  (legado ControlSource = SigParam.GrPadClis -> BO.this_cGrpadclis, char)
        loc_oPag.AddObject("txt_4c_PadCliente", "TextBox")
        WITH loc_oPag.txt_4c_PadCliente
            .Value         = ""
            .Top           = 167
            .Left          = 625
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 20
            .Visible       = .T.
        ENDWITH

        *-- GetPadFornecedor  (legado ControlSource = SigParam.GrPadFors -> BO.this_cGrpadfors, char)
        loc_oPag.AddObject("txt_4c_PadFornecedor", "TextBox")
        WITH loc_oPag.txt_4c_PadFornecedor
            .Value         = ""
            .Top           = 192
            .Left          = 625
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 21
            .Visible       = .T.
        ENDWITH

        *-- Get_rateio  (legado ControlSource = Sigparam.grrateios -> BO.this_cGrrateios, char)
        loc_oPag.AddObject("txt_4c_Rateio", "TextBox")
        WITH loc_oPag.txt_4c_Rateio
            .Value         = ""
            .Top           = 342
            .Left          = 625
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 27
            .Visible       = .T.
        ENDWITH

        *-- GetPadAt  (legado ControlSource = Sigparam.grpadats -> BO.this_cGrpadats, char)
        loc_oPag.AddObject("txt_4c_PadAt", "TextBox")
        WITH loc_oPag.txt_4c_PadAt
            .Value         = ""
            .Top           = 317
            .Left          = 625
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 26
            .Visible       = .T.
        ENDWITH

        *-- Get_conta  (legado ControlSource = SigParam.ContaEsts -> BO.this_cContaests, char)
        loc_oPag.AddObject("txt_4c_Conta", "TextBox")
        WITH loc_oPag.txt_4c_Conta
            .Value         = ""
            .Top           = 168
            .Left          = 138
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 2
            .Visible       = .T.
        ENDWITH

        *-- Get_ctmos  (legado ControlSource = SigParam.Ctomos -> BO.this_cCtomos, char)
        loc_oPag.AddObject("txt_4c_Ctmos", "TextBox")
        WITH loc_oPag.txt_4c_Ctmos
            .Value         = ""
            .Top           = 297
            .Left          = 214
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 11
            .Visible       = .T.
        ENDWITH

        *-- Get_dconta
        loc_oPag.AddObject("txt_4c_Dconta", "TextBox")
        WITH loc_oPag.txt_4c_Dconta
            .Value         = ""
            .Top           = 168
            .Left          = 220
            .Width         = 202
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 3
            .Visible       = .T.
        ENDWITH

        *-- Say5
        loc_oPag.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPag.lbl_4c_Label5
            .Caption   = "Geral"
            .Top       = 348
            .Left      = 44
            .Width     = 32
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 48
            .Visible   = .T.
        ENDWITH

        *-- Say10
        loc_oPag.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oPag.lbl_4c_Label10
            .Caption   = "Estoque M" + CHR(237) + "nimo"
            .Top       = 444
            .Left      = 44
            .Width     = 91
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 52
            .Visible   = .T.
        ENDWITH

        *-- Say3
        loc_oPag.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPag.lbl_4c_Label3
            .Caption   = "Requisi" + CHR(231) + CHR(227) + "o"
            .Top       = 394
            .Left      = 44
            .Width     = 63
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 50
            .Visible   = .T.
        ENDWITH

        *-- Say6
        loc_oPag.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPag.lbl_4c_Label6
            .Caption   = "Grupo / Conta do Estoque"
            .Top       = 153
            .Left      = 56
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 36
            .Visible   = .T.
        ENDWITH

        *-- Say1
        loc_oPag.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPag.lbl_4c_Label1
            .Caption   = "M" + CHR(227) + "o de Obra Fornecedor"
            .Top       = 278
            .Left      = 44
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 43
            .Visible   = .T.
        ENDWITH

        *-- getGrPadResps  (legado ControlSource = SigParam.GrPadResps -> BO.this_cGrpadresps, char)
        loc_oPag.AddObject("txt_4c_GrPadResps", "TextBox")
        WITH loc_oPag.txt_4c_GrPadResps
            .Value         = ""
            .Top           = 242
            .Left          = 625
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 23
            .Visible       = .T.
        ENDWITH

        *-- GetPadMst  (legado ControlSource = SigParam.GrPadmsts -> BO.this_cGrpadmsts, char)
        loc_oPag.AddObject("txt_4c_PadMst", "TextBox")
        WITH loc_oPag.txt_4c_PadMst
            .Value         = ""
            .Top           = 267
            .Left          = 625
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 24
            .Visible       = .T.
        ENDWITH

        *-- GetPadPe  (legado ControlSource = SigParam.GrPadpes -> BO.this_cGrpadpes, char)
        loc_oPag.AddObject("txt_4c_PadPe", "TextBox")
        WITH loc_oPag.txt_4c_PadPe
            .Value         = ""
            .Top           = 292
            .Left          = 625
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 25
            .Visible       = .T.
        ENDWITH

        *-- GetPadVendedor  (legado ControlSource = SigParam.GrPadVens -> BO.this_cGrpadvens, char)
        loc_oPag.AddObject("txt_4c_PadVendedor", "TextBox")
        WITH loc_oPag.txt_4c_PadVendedor
            .Value         = ""
            .Top           = 217
            .Left          = 625
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 22
            .Visible       = .T.
        ENDWITH

        *-- Say13
        loc_oPag.AddObject("lbl_4c_Label13", "Label")
        WITH loc_oPag.lbl_4c_Label13
            .Caption   = "Cadastro de Produto"
            .Top       = 491
            .Left      = 44
            .Width     = 118
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 53
            .Visible   = .T.
        ENDWITH

        *-- Label16
        loc_oPag.AddObject("lbl_4c_Lbl16", "Label")
        WITH loc_oPag.lbl_4c_Lbl16
            .Caption   = "Grupo Padr" + CHR(227) + "o de Funcion" + CHR(225) + ;
                         "rios :"
            .Top       = 321
            .Left      = 469
            .Width     = 153
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 63
            .Visible   = .T.
        ENDWITH

        *-- Label17
        loc_oPag.AddObject("lbl_4c_Lbl17", "Label")
        WITH loc_oPag.lbl_4c_Lbl17
            .Caption   = "Grupo Padr" + CHR(227) + "o de Rateio : "
            .Top       = 346
            .Left      = 495
            .Width     = 127
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 64
            .Visible   = .T.
        ENDWITH

        *-- get_DopServ  (legado ControlSource = Sigparam.dopservs -> BO.this_cDopservs, char)
        loc_oPag.AddObject("txt_4c_DopServ", "TextBox")
        WITH loc_oPag.txt_4c_DopServ
            .Value         = ""
            .Top           = 369
            .Left          = 625
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 29
            .Visible       = .T.
        ENDWITH

        *-- Label19
        loc_oPag.AddObject("lbl_4c_Lbl19", "Label")
        WITH loc_oPag.lbl_4c_Lbl19
            .Caption   = "Grupo Padr" + CHR(227) + "o de Respons" + CHR(225) + ;
                         "vel : "
            .Top       = 246
            .Left      = 465
            .Width     = 157
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 60
            .Visible   = .T.
        ENDWITH

        *-- get_ddcongp  (legado ControlSource = SigParac.ddcongps -> BO.this_nDdcongps, numeric)
        loc_oPag.AddObject("txt_4c_Ddcongp", "TextBox")
        WITH loc_oPag.txt_4c_Ddcongp
            .Value         = 0
            .Top           = 394
            .Left          = 625
            .Width         = 38
            .Height        = 23
            .InputMask     = "9999"
            .MaxLength     = 4
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 30
            .Visible       = .T.
        ENDWITH

        *-- Get_keys  (legado ControlSource = SigParac.SigKeys -> BO.this_cSigkeys, char)
        loc_oPag.AddObject("txt_4c_Keys", "TextBox")
        WITH loc_oPag.txt_4c_Keys
            .Value         = ""
            .Top           = 365
            .Left          = 204
            .Width         = 31
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 15
            .Visible       = .T.
        ENDWITH

        *-- Get_Meses  (legado ControlSource = SigParac.MesPends -> BO.this_nMespends, numeric)
        loc_oPag.AddObject("txt_4c_Meses", "TextBox")
        WITH loc_oPag.txt_4c_Meses
            .Value         = 0
            .Top           = 419
            .Left          = 625
            .Width         = 31
            .Height        = 23
            .InputMask     = "999"
            .MaxLength     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 31
            .Visible       = .T.
        ENDWITH

        *-- cmbUfEx  (legado ControlSource = Sigparac.nUfExs -> BO.this_nNufexs, int)
        loc_oPag.AddObject("cbo_4c_CmbUfEx", "ComboBox")
        WITH loc_oPag.cbo_4c_CmbUfEx
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 472
            .Left          = 625
            .Width         = 48
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 34
            .Visible       = .T.
        ENDWITH

        *-- Say4
        loc_oPag.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPag.lbl_4c_Label4
            .Caption   = "Possui Materiais :"
            .Top       = 416
            .Left      = 121
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 51
            .Visible   = .T.
        ENDWITH

        *-- fwoption1  (legado ControlSource = Sigparac.nChkFols -> BO.this_nNchkfols, numeric)
        loc_oPag.AddObject("opt_4c_Fwoption1", "OptionGroup")
        WITH loc_oPag.opt_4c_Fwoption1
            .ButtonCount = 2
            .Value       = 2
            .Top         = 411
            .Left        = 203
            .Width       = 105
            .Height      = 27
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 16
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "\<Sim"
                .Top       = 5
                .Left      = 5
                .Width     = 34
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "\<N" + CHR(227) + "o"
                .Top       = 5
                .Left      = 59
                .Width     = 37
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Say11
        loc_oPag.AddObject("lbl_4c_Label11", "Label")
        WITH loc_oPag.lbl_4c_Label11
            .Caption   = "Obriga Grupo/Conta :"
            .Top       = 466
            .Left      = 94
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 54
            .Visible   = .T.
        ENDWITH

        *-- fwoption2  (legado ControlSource = Sigparac.nEstMins -> BO.this_nNestmins, numeric)
        loc_oPag.AddObject("opt_4c_Fwoption2", "OptionGroup")
        WITH loc_oPag.opt_4c_Fwoption2
            .ButtonCount = 2
            .Value       = 2
            .Top         = 461
            .Left        = 203
            .Width       = 105
            .Height      = 27
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 17
            .Visible     = .T.
            WITH .Buttons(1)
                .Style         = 0
                .Caption       = "\<Sim"
                .Top           = 5
                .Left          = 5
                .Width         = 34
                .Height        = 15
                .AutoSize      = .T.
                .FontName      = "Tahoma"
                .FontSize      = 8
                .FontUnderline = .F.
                .ForeColor     = RGB(90, 90, 90)
                .BackStyle     = 0
            ENDWITH
            WITH .Buttons(2)
                .Style         = 0
                .Caption       = "\<N" + CHR(227) + "o"
                .Top           = 5
                .Left          = 59
                .Width         = 37
                .Height        = 15
                .AutoSize      = .T.
                .FontName      = "Tahoma"
                .FontSize      = 8
                .FontUnderline = .F.
                .ForeColor     = RGB(90, 90, 90)
                .BackStyle     = 0
            ENDWITH
        ENDWITH

        *-- Label15
        loc_oPag.AddObject("lbl_4c_Lbl15", "Label")
        WITH loc_oPag.lbl_4c_Lbl15
            .Caption   = "Padr" + CHR(227) + "o : "
            .Top       = 251
            .Left      = 311
            .Width     = 46
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 40
            .Visible   = .T.
        ENDWITH

        *-- Label21
        loc_oPag.AddObject("lbl_4c_Lbl21", "Label")
        WITH loc_oPag.lbl_4c_Lbl21
            .Caption   = "Estado Obrigatorio p/ End.Estrangeiro :"
            .Top       = 502
            .Left      = 430
            .Width     = 192
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 71
            .Visible   = .T.
        ENDWITH

        *-- cmbUfObrig  (legado ControlSource = Sigparac.nUfObrigs -> BO.this_nNufobrigs, int)
        loc_oPag.AddObject("cbo_4c_CmbUfObrig", "ComboBox")
        WITH loc_oPag.cbo_4c_CmbUfObrig
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 498
            .Left          = 625
            .Width         = 48
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .SpecialEffect = 1
            .TabIndex      = 35
            .Visible       = .T.
        ENDWITH

        *-- Shape7
        loc_oPag.AddObject("shp_4c_Shape7", "Shape")
        WITH loc_oPag.shp_4c_Shape7
            .Top           = 505
            .Left          = 42
            .Width         = 322
            .Height        = 2
            .BackStyle     = 0
            .BorderStyle   = 1
            .BorderWidth   = 2
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- Say14
        loc_oPag.AddObject("lbl_4c_Label14", "Label")
        WITH loc_oPag.lbl_4c_Label14
            .Caption   = "Mostrar na Lista :"
            .Top       = 512
            .Left      = 53
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 55
            .Visible   = .T.
        ENDWITH

        *-- fwoption3  (legado ControlSource = Sigparac.lstprors -> BO.this_nLstprors, numeric)
        loc_oPag.AddObject("opt_4c_Fwoption3", "OptionGroup")
        WITH loc_oPag.opt_4c_Fwoption3
            .ButtonCount = 2
            .Value       = 1
            .Top         = 507
            .Left        = 137
            .Width       = 239
            .Height      = 26
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 18
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "\<Ref.Fornecedor"
                .Top       = 5
                .Left      = 5
                .Width     = 94
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "\<Desc.Resumida"
                .Top       = 5
                .Left      = 121
                .Width     = 91
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Say15
        loc_oPag.AddObject("lbl_4c_Label15", "Label")
        WITH loc_oPag.lbl_4c_Label15
            .Caption   = "Copiar Produto :"
            .Top       = 534
            .Left      = 58
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 56
            .Visible   = .T.
        ENDWITH

        *-- fwoption4  (legado ControlSource = Sigparac.SemEqs -> BO.this_nSemeqs, numeric)
        loc_oPag.AddObject("opt_4c_Fwoption4", "OptionGroup")
        WITH loc_oPag.opt_4c_Fwoption4
            .ButtonCount = 2
            .Value       = 1
            .Top         = 528
            .Left        = 137
            .Width       = 239
            .Height      = 26
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 19
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "\<Sem Equivalente"
                .Top       = 5
                .Left      = 5
                .Width     = 97
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "\<C/ Equivalente"
                .Top       = 5
                .Left      = 121
                .Width     = 88
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPagina7 - controles da Page7
    * (SIGPARAM.Page.Page7 legado - 69 objetos, 28 TextBox).
    * Top/Left/Width/Height/Font/cores EXATOS do dump (PILAR 1). Os Top do
    * legado JA sao relativos a Page e o PageFrame migrado repete o
    * Top = -48 do legado, logo a transcricao eh 1:1 (sem offset).
    * Cada Label que o SCX declara com AutoSize = .T. sai aqui com
    * AutoSize = .F. + a Width/Height do proprio SCX: AutoSize eh no-op em
    * Label criado por AddObject (regra #23), e esses numeros JA SAO o
    * auto-size que o Form Designer calculou. Label sem ForeColor no dump
    * recebe o canonico RGB(90, 90, 90) (regra #12), porque a Page tem
    * Picture clara. ControlSource do legado NAO eh reproduzido - cada
    * campo tras no comentario a property do BO que a Fase 7/8 vai ligar
    * em FormParaBO/BOParaForm.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPagina7()
        LOCAL loc_oPag
        loc_oPag = THIS.pgf_4c_Paginas.Page7

        *-- Shape3
        loc_oPag.AddObject("shp_4c_Shape3", "Shape")
        WITH loc_oPag.shp_4c_Shape3
            .Top           = 436
            .Left          = 40
            .Width         = 444
            .Height        = 2
            .BackStyle     = 0
            .BorderWidth   = 2
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- get_ds_moeda
        loc_oPag.AddObject("txt_4c_Ds_moeda", "TextBox")
        WITH loc_oPag.txt_4c_Ds_moeda
            .Value         = ""
            .Top           = 153
            .Left          = 216
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 2
            .Visible       = .T.
        ENDWITH

        *-- Label4
        loc_oPag.AddObject("lbl_4c_Lbl4", "Label")
        WITH loc_oPag.lbl_4c_Lbl4
            .Caption   = "Tipo de Baixa : "
            .Top       = 183
            .Left      = 107
            .Width     = 76
            .Height    = 15
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 52
            .Visible   = .T.
        ENDWITH

        *-- Get_TpComiss  (legado ControlSource = Sigparam.comlancas -> BO.this_nComlancas, numeric)
        loc_oPag.AddObject("cbo_4c_TpComiss", "ComboBox")
        WITH loc_oPag.cbo_4c_TpComiss
            .RowSourceType = 1
            .RowSource     = "1. Na Venda,2. No Recebimento,3. Nenhum"
            .Style         = 2
            .Top           = 178
            .Left          = 182
            .Width         = 156
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 5
            .Visible       = .T.
        ENDWITH

        *-- Get_Metodo  (legado ControlSource = Sigparam.commetods -> BO.this_nCommetods, numeric)
        loc_oPag.AddObject("cbo_4c_Metodo", "ComboBox")
        WITH loc_oPag.cbo_4c_Metodo
            .RowSourceType = 1
            .RowSource     = "1. Por Conta/Moeda do Produto,2. Por Condi" + CHR(231) + ;
                             CHR(227) + "o de Pagamento,3. Por Tabela de Desconto,4. P" + ;
                             "or Lista de Pre" + CHR(231) + "os,5.Pir" + CHR(226) + ;
                             "mide"
            .Style         = 2
            .Top           = 204
            .Left          = 182
            .Width         = 224
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 6
            .Visible       = .T.
        ENDWITH

        *-- get_opdevol  (legado ControlSource = Sigparac.tpopdevs -> BO.this_nTpopdevs, numeric)
        loc_oPag.AddObject("txt_4c_Opdevol", "TextBox")
        WITH loc_oPag.txt_4c_Opdevol
            .Value         = 0
            .Top           = 568
            .Left          = 191
            .Width         = 24
            .Height        = 25
            .Format        = "K"
            .InputMask     = "99"
            .MaxLength     = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 24
            .Visible       = .T.
        ENDWITH

        *-- get_Opfatura  (legado ControlSource = Sigparac.tpopfats -> BO.this_nTpopfats, numeric)
        loc_oPag.AddObject("txt_4c_Opfatura", "TextBox")
        WITH loc_oPag.txt_4c_Opfatura
            .Value         = 0
            .Top           = 541
            .Left          = 191
            .Width         = 24
            .Height        = 25
            .Format        = "K"
            .InputMask     = "99"
            .MaxLength     = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 22
            .Visible       = .T.
        ENDWITH

        *-- get_dfatura
        loc_oPag.AddObject("txt_4c_Dfatura", "TextBox")
        WITH loc_oPag.txt_4c_Dfatura
            .Value         = ""
            .Top           = 541
            .Left          = 217
            .Width         = 188
            .Height        = 25
            .Format        = "K"
            .MaxLength     = 30
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 23
            .Visible       = .T.
        ENDWITH

        *-- get_ddevol
        loc_oPag.AddObject("txt_4c_Ddevol", "TextBox")
        WITH loc_oPag.txt_4c_Ddevol
            .Value         = ""
            .Top           = 568
            .Left          = 217
            .Width         = 188
            .Height        = 25
            .Format        = "K"
            .MaxLength     = 30
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 25
            .Visible       = .T.
        ENDWITH

        *-- Say23
        loc_oPag.AddObject("lbl_4c_Label23", "Label")
        WITH loc_oPag.lbl_4c_Label23
            .Caption   = "Percentual de Juros :"
            .Top       = 341
            .Left      = 462
            .Width     = 104
            .Height    = 15
            .AutoSize  = .F.
            .WordWrap  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 60
            .Visible   = .T.
        ENDWITH

        *-- lbl_moeda
        loc_oPag.AddObject("lbl_4c_Lbl_moeda", "Label")
        WITH loc_oPag.lbl_4c_Lbl_moeda
            .Caption   = "Moeda : "
            .Top       = 158
            .Left      = 139
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 56
            .Visible   = .T.
        ENDWITH

        *-- Say2
        loc_oPag.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPag.lbl_4c_Label2
            .Caption   = "Comiss" + CHR(227) + "o por Cargo : "
            .Top       = 234
            .Left      = 75
            .Width     = 108
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 60
            .Visible   = .T.
        ENDWITH

        *-- Say29
        loc_oPag.AddObject("lbl_4c_Label29", "Label")
        WITH loc_oPag.lbl_4c_Label29
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o Devolu" + CHR(231) + ;
                         CHR(227) + "o : "
            .Top       = 574
            .Left      = 75
            .Width     = 112
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 28
            .Visible   = .T.
        ENDWITH

        *-- Say8
        loc_oPag.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oPag.lbl_4c_Label8
            .Caption   = "Varia" + CHR(231) + CHR(227) + "o (+) Calcula Comiss" + ;
                         CHR(227) + "o  : "
            .Top       = 156
            .Left      = 453
            .Width     = 160
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 64
            .Visible   = .T.
        ENDWITH

        *-- Say9
        loc_oPag.AddObject("lbl_4c_Label9", "Label")
        WITH loc_oPag.lbl_4c_Label9
            .Caption   = "Varia" + CHR(231) + CHR(227) + "o (-) Calcula Comiss" + ;
                         CHR(227) + "o  : "
            .Top       = 183
            .Left      = 457
            .Width     = 156
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 63
            .Visible   = .T.
        ENDWITH

        *-- Say28
        loc_oPag.AddObject("lbl_4c_Label28", "Label")
        WITH loc_oPag.lbl_4c_Label28
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o Faturamento : "
            .Top       = 547
            .Left      = 63
            .Width     = 124
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 54
            .Visible   = .T.
        ENDWITH

        *-- Say10
        loc_oPag.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oPag.lbl_4c_Label10
            .Caption   = "Perda do Metal  : "
            .Top       = 260
            .Left      = 96
            .Width     = 87
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 57
            .Visible   = .T.
        ENDWITH

        *-- Get3  (legado ControlSource = SigParac.nTmpCIs -> BO.this_nNtmpcis, int)
        loc_oPag.AddObject("txt_4c_3", "TextBox")
        WITH loc_oPag.txt_4c_3
            .Value         = 0
            .Top           = 336
            .Left          = 569
            .Width         = 24
            .Height        = 24
            .InputMask     = "99"
            .MaxLength     = 2
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontItalic    = .F.
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .ToolTipText   = "Usado no C" + CHR(225) + "lculo Financeiro (SIGPRCFN)"
            .TabIndex      = 26
            .Visible       = .T.
        ENDWITH

        *-- Say11
        loc_oPag.AddObject("lbl_4c_Label11", "Label")
        WITH loc_oPag.lbl_4c_Label11
            .Caption   = "Moeda do Metal: "
            .Top       = 260
            .Left      = 257
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 53
            .Visible   = .T.
        ENDWITH

        *-- Say27
        loc_oPag.AddObject("lbl_4c_Label27", "Label")
        WITH loc_oPag.lbl_4c_Label27
            .Caption   = "Moeda : "
            .Top       = 495
            .Left      = 291
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 55
            .Visible   = .T.
        ENDWITH

        *-- get_cd_moeda  (legado ControlSource = SigParam.commoedas -> BO.this_cCommoedas, char)
        loc_oPag.AddObject("txt_4c_Cd_moeda", "TextBox")
        WITH loc_oPag.txt_4c_Cd_moeda
            .Value         = ""
            .Top           = 153
            .Left          = 182
            .Width         = 32
            .Height        = 23
            .InputMask     = "!!!"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 1
            .Visible       = .T.
        ENDWITH

        *-- get_moemaster  (legado ControlSource = Sigparac.Moemasters -> BO.this_cMoemasters, char)
        loc_oPag.AddObject("txt_4c_Moemaster", "TextBox")
        WITH loc_oPag.txt_4c_Moemaster
            .Value         = ""
            .Top           = 491
            .Left          = 339
            .Width         = 32
            .Height        = 23
            .MaxLength     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 20
            .Visible       = .T.
        ENDWITH

        *-- Get_MoeMetal  (legado ControlSource = SigParam.moemetals -> BO.this_cMoemetals, char)
        loc_oPag.AddObject("txt_4c_MoeMetal", "TextBox")
        WITH loc_oPag.txt_4c_MoeMetal
            .Value         = ""
            .Top           = 256
            .Left          = 346
            .Width         = 32
            .Height        = 23
            .InputMask     = "!!!"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 9
            .Visible       = .T.
        ENDWITH

        *-- Say1
        loc_oPag.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPag.lbl_4c_Label1
            .Caption   = "M" + CHR(233) + "todo de C" + CHR(225) + "lculo : "
            .Top       = 208
            .Left      = 83
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 38
            .Visible   = .T.
        ENDWITH

        *-- Get_ComCargo  (legado ControlSource = Sigparam.comcargos -> BO.this_nComcargos, numeric)
        loc_oPag.AddObject("cbo_4c_ComCargo", "ComboBox")
        WITH loc_oPag.cbo_4c_ComCargo
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 230
            .Left          = 182
            .Width         = 51
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 7
            .Visible       = .T.
        ENDWITH

        *-- Say6
        loc_oPag.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPag.lbl_4c_Label6
            .Caption   = "Tipo de Juros da Carteira de Cheques : "
            .Top       = 328
            .Left      = 53
            .Width     = 130
            .Height    = 32
            .AutoSize  = .F.
            .WordWrap  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 66
            .Visible   = .T.
        ENDWITH

        *-- optJurosCarteira  (legado ControlSource = Sigparam.jurocarts -> BO.this_nJurocarts, numeric)
        loc_oPag.AddObject("opt_4c_OptJurosCarteira", "OptionGroup")
        WITH loc_oPag.opt_4c_OptJurosCarteira
            .ButtonCount = 2
            .Value       = 1
            .Top         = 336
            .Left        = 179
            .Width       = 153
            .Height      = 25
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 16
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Simples"
                .Top       = 4
                .Left      = 5
                .Width     = 64
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "Composto"
                .Top       = 4
                .Left      = 72
                .Width     = 76
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Vardeb  (legado ControlSource = Sigparam.comisdvars -> BO.this_nComisdvars, numeric)
        loc_oPag.AddObject("cbo_4c_Vardeb", "ComboBox")
        WITH loc_oPag.cbo_4c_Vardeb
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 152
            .Left          = 616
            .Width         = 45
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 3
            .Visible       = .T.
        ENDWITH

        *-- VarCred  (legado ControlSource = Sigparam.comiscvars -> BO.this_nComiscvars, numeric)
        loc_oPag.AddObject("cbo_4c_VarCred", "ComboBox")
        WITH loc_oPag.cbo_4c_VarCred
            .RowSourceType = 1
            .RowSource     = "Sim,N" + CHR(227) + "o"
            .Style         = 2
            .Top           = 179
            .Left          = 616
            .Width         = 45
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 4
            .Visible       = .T.
        ENDWITH

        *-- Shape1
        loc_oPag.AddObject("shp_4c_Shape1", "Shape")
        WITH loc_oPag.shp_4c_Shape1
            .Top           = 436
            .Left          = 532
            .Width         = 222
            .Height        = 2
            .BackStyle     = 0
            .BorderWidth   = 2
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- Say12
        loc_oPag.AddObject("lbl_4c_Label12", "Label")
        WITH loc_oPag.lbl_4c_Label12
            .Caption   = " Faixa "
            .Top       = 421
            .Left      = 535
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 44
            .Visible   = .T.
        ENDWITH

        *-- Say13
        loc_oPag.AddObject("lbl_4c_Label13", "Label")
        WITH loc_oPag.lbl_4c_Label13
            .Caption   = " Inicial "
            .Top       = 421
            .Left      = 610
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 46
            .Visible   = .T.
        ENDWITH

        *-- Say14
        loc_oPag.AddObject("lbl_4c_Label14", "Label")
        WITH loc_oPag.lbl_4c_Label14
            .Caption   = " Final "
            .Top       = 421
            .Left      = 697
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 47
            .Visible   = .T.
        ENDWITH

        *-- Say15
        loc_oPag.AddObject("lbl_4c_Label15", "Label")
        WITH loc_oPag.lbl_4c_Label15
            .Caption   = "Azul :"
            .Top       = 445
            .Left      = 568
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(0, 0, 255)
            .BackStyle = 0
            .TabIndex  = 49
            .Visible   = .T.
        ENDWITH

        *-- Get_grupop  (legado ControlSource = SigParam.comgrupos -> BO.this_cComgrupos, char)
        loc_oPag.AddObject("txt_4c_Grupop", "TextBox")
        WITH loc_oPag.txt_4c_Grupop
            .Value         = ""
            .Top           = 281
            .Left          = 182
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 10
            .Visible       = .T.
        ENDWITH

        *-- Get_Grupoc  (legado ControlSource = Sigparam.grucarts -> BO.this_cGrucarts, char)
        loc_oPag.AddObject("txt_4c_Grupoc", "TextBox")
        WITH loc_oPag.txt_4c_Grupoc
            .Value         = ""
            .Top           = 306
            .Left          = 182
            .Width         = 80
            .Height        = 24
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 13
            .Visible       = .T.
        ENDWITH

        *-- Get_Pmetal  (legado ControlSource = Sigparam.pmetals -> BO.this_nPmetals, numeric)
        loc_oPag.AddObject("txt_4c_Pmetal", "TextBox")
        WITH loc_oPag.txt_4c_Pmetal
            .Value         = 0
            .Top           = 256
            .Left          = 182
            .Width         = 52
            .Height        = 23
            .Alignment     = 3
            .InputMask     = "99.999"
            .MaxLength     = 6
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 8
            .Visible       = .T.
        ENDWITH

        *-- Get_contap  (legado ControlSource = SigParam.comcontas -> BO.this_cComcontas, char)
        loc_oPag.AddObject("txt_4c_Contap", "TextBox")
        WITH loc_oPag.txt_4c_Contap
            .Value         = ""
            .Top           = 281
            .Left          = 264
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 11
            .Visible       = .T.
        ENDWITH

        *-- Get_contac  (legado ControlSource = Sigparam.concarts -> BO.this_cConcarts, char)
        loc_oPag.AddObject("txt_4c_Contac", "TextBox")
        WITH loc_oPag.txt_4c_Contac
            .Value         = ""
            .Top           = 306
            .Left          = 264
            .Width         = 80
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 14
            .Visible       = .T.
        ENDWITH

        *-- Get_dcontap
        loc_oPag.AddObject("txt_4c_Dcontap", "TextBox")
        WITH loc_oPag.txt_4c_Dcontap
            .Value         = ""
            .Top           = 281
            .Left          = 346
            .Width         = 318
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 12
            .Visible       = .T.
        ENDWITH

        *-- Get_dcontac
        loc_oPag.AddObject("txt_4c_Dcontac", "TextBox")
        WITH loc_oPag.txt_4c_Dcontac
            .Value         = ""
            .Top           = 306
            .Left          = 346
            .Width         = 318
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 15
            .Visible       = .T.
        ENDWITH

        *-- Say7
        loc_oPag.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oPag.lbl_4c_Label7
            .Caption   = "Despesas de Comiss" + CHR(227) + "o : "
            .Top       = 285
            .Left      = 62
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 37
            .Visible   = .T.
        ENDWITH

        *-- Say4
        loc_oPag.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPag.lbl_4c_Label4
            .Caption   = "Carteira de Cheques : "
            .Top       = 310
            .Left      = 72
            .Width     = 111
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 65
            .Visible   = .T.
        ENDWITH

        *-- Say16
        loc_oPag.AddObject("lbl_4c_Label16", "Label")
        WITH loc_oPag.lbl_4c_Label16
            .Caption   = "Verde :"
            .Top       = 470
            .Left      = 558
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(58, 137, 50)
            .BackStyle = 0
            .TabIndex  = 50
            .Visible   = .T.
        ENDWITH

        *-- Say17
        loc_oPag.AddObject("lbl_4c_Label17", "Label")
        WITH loc_oPag.lbl_4c_Label17
            .Caption   = "Vermelho :"
            .Top       = 495
            .Left      = 534
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(255, 0, 0)
            .BackStyle = 0
            .TabIndex  = 51
            .Visible   = .T.
        ENDWITH

        *-- Get_azuli  (legado ControlSource = SigParam.AzulIs -> BO.this_nAzulis, numeric)
        loc_oPag.AddObject("txt_4c_Azuli", "TextBox")
        WITH loc_oPag.txt_4c_Azuli
            .Value         = 0
            .Top           = 442
            .Left          = 606
            .Width         = 59
            .Height        = 23
            .InputMask     = "99.9999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 31
            .Visible       = .T.
        ENDWITH

        *-- Get_verdei  (legado ControlSource = SigParam.verdeis -> BO.this_nVerdeis, numeric)
        loc_oPag.AddObject("txt_4c_Verdei", "TextBox")
        WITH loc_oPag.txt_4c_Verdei
            .Value         = 0
            .Top           = 467
            .Left          = 606
            .Width         = 59
            .Height        = 23
            .InputMask     = "99.9999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 33
            .Visible       = .T.
        ENDWITH

        *-- Get_vermi  (legado ControlSource = SigParam.vermeis -> BO.this_nVermeis, numeric)
        loc_oPag.AddObject("txt_4c_Vermi", "TextBox")
        WITH loc_oPag.txt_4c_Vermi
            .Value         = 0
            .Top           = 492
            .Left          = 606
            .Width         = 59
            .Height        = 23
            .InputMask     = "99.9999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 35
            .Visible       = .T.
        ENDWITH

        *-- Get_azulf  (legado ControlSource = SigParam.azulfs -> BO.this_nAzulfs, numeric)
        loc_oPag.AddObject("txt_4c_Azulf", "TextBox")
        WITH loc_oPag.txt_4c_Azulf
            .Value         = 0
            .Top           = 442
            .Left          = 689
            .Width         = 59
            .Height        = 23
            .InputMask     = "99.9999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 32
            .Visible       = .T.
        ENDWITH

        *-- Get_verdef  (legado ControlSource = SigParam.verdefs -> BO.this_nVerdefs, numeric)
        loc_oPag.AddObject("txt_4c_Verdef", "TextBox")
        WITH loc_oPag.txt_4c_Verdef
            .Value         = 0
            .Top           = 467
            .Left          = 689
            .Width         = 59
            .Height        = 23
            .InputMask     = "99.9999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 34
            .Visible       = .T.
        ENDWITH

        *-- Get_vermf  (legado ControlSource = SigParam.vermefs -> BO.this_nVermefs, numeric)
        loc_oPag.AddObject("txt_4c_Vermf", "TextBox")
        WITH loc_oPag.txt_4c_Vermf
            .Value         = 0
            .Top           = 492
            .Left          = 689
            .Width         = 59
            .Height        = 23
            .InputMask     = "99.9999"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 36
            .Visible       = .T.
        ENDWITH

        *-- Say18
        loc_oPag.AddObject("lbl_4c_Label18", "Label")
        WITH loc_oPag.lbl_4c_Label18
            .Caption   = "at" + CHR(233)
            .Top       = 446
            .Left      = 668
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 41
            .Visible   = .T.
        ENDWITH

        *-- Say19
        loc_oPag.AddObject("lbl_4c_Label19", "Label")
        WITH loc_oPag.lbl_4c_Label19
            .Caption   = "at" + CHR(233)
            .Top       = 471
            .Left      = 668
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 40
            .Visible   = .T.
        ENDWITH

        *-- Say20
        loc_oPag.AddObject("lbl_4c_Label20", "Label")
        WITH loc_oPag.lbl_4c_Label20
            .Caption   = "at" + CHR(233)
            .Top       = 496
            .Left      = 668
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 39
            .Visible   = .T.
        ENDWITH

        *-- Shape2
        loc_oPag.AddObject("shp_4c_Shape2", "Shape")
        WITH loc_oPag.shp_4c_Shape2
            .Top           = 380
            .Left          = 40
            .Width         = 222
            .Height        = 2
            .BackStyle     = 0
            .BorderWidth   = 2
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        *-- Say21
        loc_oPag.AddObject("lbl_4c_Label21", "Label")
        WITH loc_oPag.lbl_4c_Label21
            .Caption   = " M" + CHR(234) + "s Para Comiss" + CHR(227) + "o "
            .Top       = 366
            .Left      = 40
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 43
            .Visible   = .T.
        ENDWITH

        *-- Say22
        loc_oPag.AddObject("lbl_4c_Label22", "Label")
        WITH loc_oPag.lbl_4c_Label22
            .Caption   = "Dia Inicial :"
            .Top       = 389
            .Left      = 55
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 45
            .Visible   = .T.
        ENDWITH

        *-- Say24
        loc_oPag.AddObject("lbl_4c_Label24", "Label")
        WITH loc_oPag.lbl_4c_Label24
            .Caption   = "Dia Final :"
            .Top       = 389
            .Left      = 178
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 48
            .Visible   = .T.
        ENDWITH

        *-- Get1  (legado ControlSource = SigParam.DiaIs -> BO.this_nDiais, numeric)
        loc_oPag.AddObject("txt_4c_1", "TextBox")
        WITH loc_oPag.txt_4c_1
            .Value         = 0
            .Top           = 385
            .Left          = 114
            .Width         = 31
            .Height        = 23
            .InputMask     = "99"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 29
            .Visible       = .T.
        ENDWITH

        *-- Get2  (legado ControlSource = SigParam.DiaFs -> BO.this_nDiafs, numeric)
        loc_oPag.AddObject("txt_4c_2", "TextBox")
        WITH loc_oPag.txt_4c_2
            .Value         = 0
            .Top           = 385
            .Left          = 228
            .Width         = 31
            .Height        = 23
            .InputMask     = "99"
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 30
            .Visible       = .T.
        ENDWITH

        *-- Say3
        loc_oPag.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPag.lbl_4c_Label3
            .Caption   = "Comiss" + CHR(227) + "o Tipo Pir" + CHR(226) + "mide"
            .Top       = 421
            .Left      = 43
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 42
            .Visible   = .T.
        ENDWITH

        *-- Say5
        loc_oPag.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPag.lbl_4c_Label5
            .Caption   = "Qtde de Gera" + CHR(231) + CHR(245) + "es : "
            .Top       = 444
            .Left      = 88
            .Width     = 99
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 58
            .Visible   = .T.
        ENDWITH

        *-- Get_qtdgeracao  (legado ControlSource = Sigparac.qtdgers -> BO.this_nQtdgers, numeric)
        loc_oPag.AddObject("txt_4c_Qtdgeracao", "TextBox")
        WITH loc_oPag.txt_4c_Qtdgeracao
            .Value         = 0
            .Top           = 441
            .Left          = 191
            .Width         = 24
            .Height        = 23
            .Format        = "K"
            .InputMask     = "99"
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 17
            .Visible       = .T.
        ENDWITH

        *-- Say25
        loc_oPag.AddObject("lbl_4c_Label25", "Label")
        WITH loc_oPag.lbl_4c_Label25
            .Caption   = "% Comiss" + CHR(227) + "o : "
            .Top       = 469
            .Left      = 116
            .Width     = 71
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 61
            .Visible   = .T.
        ENDWITH

        *-- get_comissao  (legado ControlSource = Sigparac.percomis -> BO.this_nPercomis, numeric)
        loc_oPag.AddObject("txt_4c_Comissao", "TextBox")
        WITH loc_oPag.txt_4c_Comissao
            .Value         = 0
            .Top           = 466
            .Left          = 191
            .Width         = 52
            .Height        = 23
            .Format        = "K"
            .InputMask     = "999.99"
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 18
            .Visible       = .T.
        ENDWITH

        *-- Say26
        loc_oPag.AddObject("lbl_4c_Label26", "Label")
        WITH loc_oPag.lbl_4c_Label26
            .Caption   = "Faturamento Master : "
            .Top       = 495
            .Left      = 77
            .Width     = 110
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 59
            .Visible   = .T.
        ENDWITH

        *-- get_fatmaster  (legado ControlSource = Sigparac.fatmasters -> BO.this_nFatmasters, numeric)
        loc_oPag.AddObject("txt_4c_Fatmaster", "TextBox")
        WITH loc_oPag.txt_4c_Fatmaster
            .Value         = 0
            .Top           = 491
            .Left          = 191
            .Width         = 94
            .Height        = 23
            .Format        = "K"
            .InputMask     = "99999,999.99"
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 19
            .Visible       = .T.
        ENDWITH

        *-- Say30
        loc_oPag.AddObject("lbl_4c_Label30", "Label")
        WITH loc_oPag.lbl_4c_Label30
            .Caption   = "% Bonifica" + CHR(231) + CHR(227) + "o : "
            .Top       = 519
            .Left      = 107
            .Width     = 80
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 62
            .Visible   = .T.
        ENDWITH

        *-- get_bonificacao  (legado ControlSource = Sigparac.bonifics -> BO.this_nBonifics, numeric)
        loc_oPag.AddObject("txt_4c_Bonificacao", "TextBox")
        WITH loc_oPag.txt_4c_Bonificacao
            .Value         = 0
            .Top           = 516
            .Left          = 191
            .Width         = 52
            .Height        = 23
            .Format        = "K"
            .InputMask     = "999.99"
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(90, 90, 90)
            .SpecialEffect = 1
            .TabIndex      = 21
            .Visible       = .T.
        ENDWITH

    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposPagina8 - controles da Page8
    * (SIGPARAM.Page.Page8 legado - 80 objetos, 32 TextBox).
    * Top/Left/Width/Height/Font/cores EXATOS do dump (PILAR 1). Os Top do
    * legado JA sao relativos a Page e o PageFrame migrado repete o
    * Top = -48 do legado, logo a transcricao eh 1:1 (sem offset).
    * Cada Label que o SCX declara com AutoSize = .T. sai aqui com
    * AutoSize = .F. + a Width/Height do proprio SCX: AutoSize eh no-op em
    * Label criado por AddObject (regra #23), e esses numeros JA SAO o
    * auto-size que o Form Designer calculou. Label sem ForeColor no dump
    * recebe o canonico RGB(90, 90, 90) (regra #12), porque a Page tem
    * Picture clara. ControlSource do legado NAO eh reproduzido - cada
    * campo tras no comentario a property do BO que a Fase 7/8 vai ligar
    * em FormParaBO/BOParaForm.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposPagina8()
        LOCAL loc_oPag
        loc_oPag = THIS.pgf_4c_Paginas.Page8

        *-- Say1
        loc_oPag.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPag.lbl_4c_Label1
            .Caption   = "Gest" + CHR(227) + "o Industrial : "
            .Top       = 156
            .Left      = 99
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 47
            .Visible   = .T.
        ENDWITH

        *-- Op_Gestao  (legado ControlSource = Sigparam.gesind -> BO.this_nGesind, numeric)
        loc_oPag.AddObject("opt_4c_Op_Gestao", "OptionGroup")
        WITH loc_oPag.opt_4c_Op_Gestao
            .ButtonCount = 2
            .Value       = 2
            .Top         = 151
            .Left        = 191
            .Width       = 96
            .Height      = 22
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 1
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 3
                .Left      = 5
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 3
                .Left      = 51
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Say2
        loc_oPag.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPag.lbl_4c_Label2
            .Caption   = "Prazo da Produ" + CHR(231) + CHR(227) + "o : "
            .Top       = 248
            .Left      = 91
            .Width     = 102
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 49
            .Visible   = .T.
        ENDWITH

        *-- Get_PrevProd  (legado ControlSource = Sigparam.prevprods -> BO.this_nPrevprods, numeric)
        loc_oPag.AddObject("txt_4c_PrevProd", "TextBox")
        WITH loc_oPag.txt_4c_PrevProd
            .Value         = 0
            .Top           = 245
            .Left          = 195
            .Width         = 47
            .Height        = 23
            .Format        = "K"
            .InputMask     = "99999"
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 6
            .Visible       = .T.
        ENDWITH

        *-- Say3
        loc_oPag.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPag.lbl_4c_Label3
            .Caption   = "( dias )"
            .Top       = 248
            .Left      = 249
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 52
            .Visible   = .T.
        ENDWITH

        *-- get_sgrupo  (legado ControlSource = Sigparac.sgrus -> BO.this_cSgrus, char)
        loc_oPag.AddObject("txt_4c_Sgrupo", "TextBox")
        WITH loc_oPag.txt_4c_Sgrupo
            .Value         = ""
            .Top           = 573
            .Left          = 599
            .Width         = 58
            .Height        = 25
            .Format        = "K"
            .MaxLength     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 27
            .Visible       = .T.
        ENDWITH

        *-- Say11
        loc_oPag.AddObject("lbl_4c_Label11", "Label")
        WITH loc_oPag.lbl_4c_Label11
            .Caption   = "Canc de Item na Conferencia : "
            .Top       = 525
            .Left      = 445
            .Width     = 152
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 73
            .Visible   = .T.
        ENDWITH

        *-- Say25
        loc_oPag.AddObject("lbl_4c_Label25", "Label")
        WITH loc_oPag.lbl_4c_Label25
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o Mudan" + CHR(231) + ;
                         "a de Fase : "
            .Top       = 501
            .Left      = 451
            .Width     = 146
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 72
            .Visible   = .T.
        ENDWITH

        *-- Say18
        loc_oPag.AddObject("lbl_4c_Label18", "Label")
        WITH loc_oPag.lbl_4c_Label18
            .Caption   = "Codigo do Ouro : "
            .Top       = 448
            .Left      = 106
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 56
            .Visible   = .T.
        ENDWITH

        *-- Say19
        loc_oPag.AddObject("lbl_4c_Label19", "Label")
        WITH loc_oPag.lbl_4c_Label19
            .Caption   = "Lib. Observa" + CHR(231) + CHR(227) + "o : "
            .Top       = 523
            .Left      = 103
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 60
            .Visible   = .T.
        ENDWITH

        *-- Say24
        loc_oPag.AddObject("lbl_4c_Label24", "Label")
        WITH loc_oPag.lbl_4c_Label24
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o de Material : "
            .Top       = 477
            .Left      = 482
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 68
            .Visible   = .T.
        ENDWITH

        *-- Say15
        loc_oPag.AddObject("lbl_4c_Label15", "Label")
        WITH loc_oPag.lbl_4c_Label15
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o da O.S. : "
            .Top       = 201
            .Left      = 94
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 71
            .Visible   = .T.
        ENDWITH

        *-- Say33
        loc_oPag.AddObject("lbl_4c_Label33", "Label")
        WITH loc_oPag.lbl_4c_Label33
            .Caption   = "Codigo do Material Secund" + CHR(225) + "rio : "
            .Top       = 569
            .Left      = 36
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 60
            .Visible   = .T.
        ENDWITH

        *-- Say30
        loc_oPag.AddObject("lbl_4c_Label30", "Label")
        WITH loc_oPag.lbl_4c_Label30
            .Caption   = "Codigo do Brilhante :"
            .Top       = 473
            .Left      = 91
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 23
            .Visible   = .T.
        ENDWITH

        *-- Say7
        loc_oPag.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oPag.lbl_4c_Label7
            .Caption   = "Lancto : "
            .Top       = 423
            .Left      = 149
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 65
            .Visible   = .T.
        ENDWITH

        *-- Say20
        loc_oPag.AddObject("lbl_4c_Label20", "Label")
        WITH loc_oPag.lbl_4c_Label20
            .Caption   = "% Dif. Peso - Encerra :"
            .Top       = 398
            .Left      = 80
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 63
            .Visible   = .T.
        ENDWITH

        *-- Say14
        loc_oPag.AddObject("lbl_4c_Label14", "Label")
        WITH loc_oPag.lbl_4c_Label14
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o de Desmontagem : "
            .Top       = 249
            .Left      = 452
            .Width     = 145
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 70
            .Visible   = .T.
        ENDWITH

        *-- Say17
        loc_oPag.AddObject("lbl_4c_Label17", "Label")
        WITH loc_oPag.lbl_4c_Label17
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o de Divis" + CHR(227) + ;
                         "o de Op : "
            .Top       = 274
            .Left      = 454
            .Width     = 143
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 69
            .Visible   = .T.
        ENDWITH

        *-- Say22
        loc_oPag.AddObject("lbl_4c_Label22", "Label")
        WITH loc_oPag.lbl_4c_Label22
            .Caption   = "Envelopagem de O.S. : "
            .Top       = 427
            .Left      = 481
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 66
            .Visible   = .T.
        ENDWITH

        *-- Say21
        loc_oPag.AddObject("lbl_4c_Label21", "Label")
        WITH loc_oPag.lbl_4c_Label21
            .Caption   = "Entrada de Au de O.S. : "
            .Top       = 452
            .Left      = 476
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 67
            .Visible   = .T.
        ENDWITH

        *-- Say16
        loc_oPag.AddObject("lbl_4c_Label16", "Label")
        WITH loc_oPag.lbl_4c_Label16
            .Caption   = "Agrupa Empenho Por: "
            .Top       = 400
            .Left      = 487
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 64
            .Visible   = .T.
        ENDWITH

        *-- Say12
        loc_oPag.AddObject("lbl_4c_Label12", "Label")
        WITH loc_oPag.lbl_4c_Label12
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o de Balan" + CHR(231) + ;
                         "o : "
            .Top       = 375
            .Left      = 483
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 62
            .Visible   = .T.
        ENDWITH

        *-- Say10
        loc_oPag.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oPag.lbl_4c_Label10
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o da Reserva : "
            .Top       = 300
            .Left      = 480
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 61
            .Visible   = .T.
        ENDWITH

        *-- Say4
        loc_oPag.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPag.lbl_4c_Label4
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o Globaliza" + CHR(231) + ;
                         CHR(227) + "o : "
            .Top       = 176
            .Left      = 72
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 74
            .Visible   = .T.
        ENDWITH

        *-- Say13
        loc_oPag.AddObject("lbl_4c_Label13", "Label")
        WITH loc_oPag.lbl_4c_Label13
            .Caption   = "Opera" + CHR(231) + CHR(227) + "o de Encerramento : "
            .Top       = 350
            .Left      = 453
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 54
            .Visible   = .T.
        ENDWITH

        *-- Say27
        loc_oPag.AddObject("lbl_4c_Label27", "Label")
        WITH loc_oPag.lbl_4c_Label27
            .Caption   = "Material Principal Conserto :"
            .Top       = 499
            .Left      = 57
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 23
            .Visible   = .T.
        ENDWITH

        *-- Say31
        loc_oPag.AddObject("lbl_4c_Label31", "Label")
        WITH loc_oPag.lbl_4c_Label31
            .Caption     = "Opera" + CHR(231) + CHR(227) + "o de Pedido de Compra :"
            .Top         = 324
            .Left        = 436
            .Width       = 161
            .Height      = 15
            .Alignment   = 0
            .AutoSize    = .F.
            .FontName    = "Tahoma"
            .FontSize    = 8
            .ForeColor   = RGB(90, 90, 90)
            .BackStyle   = 0
            .ToolTipText = "Opera" + CHR(231) + CHR(227) + ;
                           "o que gera pedido de compra das pe" + CHR(231) + ;
                           "as que s" + CHR(227) + "o de fabrica" + CHR(231) + ;
                           CHR(227) + "o de terceiros ao gerar OP"
            .TabIndex    = 51
            .Visible     = .T.
        ENDWITH

        *-- Get_DoppPadrao  (legado ControlSource = SigParam.DoppPads -> BO.this_cDopppads, char)
        loc_oPag.AddObject("txt_4c_DoppPadrao", "TextBox")
        WITH loc_oPag.txt_4c_DoppPadrao
            .Value         = ""
            .Top           = 173
            .Left          = 195
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 2
            .Visible       = .T.
        ENDWITH

        *-- lbl_moeda
        loc_oPag.AddObject("lbl_4c_Lbl_moeda", "Label")
        WITH loc_oPag.lbl_4c_Lbl_moeda
            .Caption   = "Unidade Padr" + CHR(227) + "o : "
            .Top       = 275
            .Left      = 105
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 51
            .Visible   = .T.
        ENDWITH

        *-- get_ds_unidade
        loc_oPag.AddObject("txt_4c_Ds_unidade", "TextBox")
        WITH loc_oPag.txt_4c_Ds_unidade
            .Value         = ""
            .Top           = 270
            .Left          = 226
            .Width         = 150
            .Height        = 23
            .Format        = "K!"
            .MaxLength     = 20
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .ColorSource   = 0
            .ReadOnly      = .F.
            .TabIndex      = 9
            .Visible       = .T.
        ENDWITH

        *-- get_cd_unidade  (legado ControlSource = SigParam.CuniPPads -> BO.this_cCunippads, char)
        loc_oPag.AddObject("txt_4c_Cd_unidade", "TextBox")
        WITH loc_oPag.txt_4c_Cd_unidade
            .Value         = ""
            .Top           = 270
            .Left          = 195
            .Width         = 31
            .Height        = 23
            .Alignment     = 0
            .Format        = "!"
            .InputMask     = ""
            .MaxLength     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .F.
            .FontItalic    = .F.
            .FontUnderline = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .BackStyle     = 1
            .BorderColor   = RGB(100, 100, 100)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .ToolTipText   = ""
            .TabIndex      = 8
            .Visible       = .T.
        ENDWITH

        *-- Get_Transf  (legado ControlSource = Sigparam.transfres -> BO.this_cTransfres, char)
        loc_oPag.AddObject("txt_4c_Transf", "TextBox")
        WITH loc_oPag.txt_4c_Transf
            .Value         = ""
            .Top           = 296
            .Left          = 599
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 34
            .Visible       = .T.
        ENDWITH

        *-- Get_Balanco  (legado ControlSource = Sigparam.dopebals -> BO.this_cDopebals, char)
        loc_oPag.AddObject("txt_4c_Balanco", "TextBox")
        WITH loc_oPag.txt_4c_Balanco
            .Value         = ""
            .Top           = 371
            .Left          = 599
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 36
            .Visible       = .T.
        ENDWITH

        *-- Get_gdcon
        loc_oPag.AddObject("txt_4c_Gdcon", "TextBox")
        WITH loc_oPag.txt_4c_Gdcon
            .Value         = ""
            .Top           = 345
            .Left          = 195
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 14
            .Visible       = .T.
        ENDWITH

        *-- Get_grupoC  (legado ControlSource = SigParam.gruconfs -> BO.this_cGruconfs, char)
        loc_oPag.AddObject("txt_4c_GrupoC", "TextBox")
        WITH loc_oPag.txt_4c_GrupoC
            .Value         = ""
            .Top           = 295
            .Left          = 195
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 10
            .Visible       = .T.
        ENDWITH

        *-- Get_grupop  (legado ControlSource = SigParam.grureservs -> BO.this_cGrureservs, char)
        loc_oPag.AddObject("txt_4c_Grupop", "TextBox")
        WITH loc_oPag.txt_4c_Grupop
            .Value         = ""
            .Top           = 320
            .Left          = 195
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 12
            .Visible       = .T.
        ENDWITH

        *-- Get_grcon
        loc_oPag.AddObject("txt_4c_Grcon", "TextBox")
        WITH loc_oPag.txt_4c_Grcon
            .Value         = ""
            .Top           = 370
            .Left          = 195
            .Width         = 80
            .Height        = 23
            .Alignment     = 3
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 16
            .Visible       = .T.
        ENDWITH

        *-- Get_contap  (legado ControlSource = SigParam.conreservs -> BO.this_cConreservs, char)
        loc_oPag.AddObject("txt_4c_Contap", "TextBox")
        WITH loc_oPag.txt_4c_Contap
            .Value         = ""
            .Top           = 320
            .Left          = 276
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 13
            .Visible       = .T.
        ENDWITH

        *-- Get_contaC  (legado ControlSource = SigParam.conconfs -> BO.this_cConconfs, char)
        loc_oPag.AddObject("txt_4c_ContaC", "TextBox")
        WITH loc_oPag.txt_4c_ContaC
            .Value         = ""
            .Top           = 295
            .Left          = 276
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 11
            .Visible       = .T.
        ENDWITH

        *-- Get_cdcon
        loc_oPag.AddObject("txt_4c_Cdcon", "TextBox")
        WITH loc_oPag.txt_4c_Cdcon
            .Value         = ""
            .Top           = 345
            .Left          = 276
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 15
            .Visible       = .T.
        ENDWITH

        *-- Get_crcon
        loc_oPag.AddObject("txt_4c_Crcon", "TextBox")
        WITH loc_oPag.txt_4c_Crcon
            .Value         = ""
            .Top           = 370
            .Left          = 276
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 17
            .Visible       = .T.
        ENDWITH

        *-- Say9
        loc_oPag.AddObject("lbl_4c_Label9", "Label")
        WITH loc_oPag.lbl_4c_Label9
            .Caption   = "Receita Conserto : "
            .Top       = 373
            .Left      = 98
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 28
            .Visible   = .T.
        ENDWITH

        *-- Say26
        loc_oPag.AddObject("lbl_4c_Label26", "Label")
        WITH loc_oPag.lbl_4c_Label26
            .Caption   = "Reservado : "
            .Top       = 323
            .Left      = 129
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 76
            .Visible   = .T.
        ENDWITH

        *-- Say8
        loc_oPag.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oPag.lbl_4c_Label8
            .Caption   = "Despesa Conserto : "
            .Top       = 348
            .Left      = 93
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 45
            .Visible   = .T.
        ENDWITH

        *-- Say23
        loc_oPag.AddObject("lbl_4c_Label23", "Label")
        WITH loc_oPag.lbl_4c_Label23
            .Caption   = "Confer" + CHR(234) + "ncia : "
            .Top       = 298
            .Left      = 123
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 75
            .Visible   = .T.
        ENDWITH

        *-- Get_Encerra  (legado ControlSource = Sigparam.transfencs -> BO.this_cTransfencs, char)
        loc_oPag.AddObject("txt_4c_Encerra", "TextBox")
        WITH loc_oPag.txt_4c_Encerra
            .Value         = ""
            .Top           = 346
            .Left          = 599
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 35
            .Visible       = .T.
        ENDWITH

        *-- Get_DoppServico  (legado ControlSource = SigParam.DoppServs -> BO.this_cDoppservs, char)
        loc_oPag.AddObject("txt_4c_DoppServico", "TextBox")
        WITH loc_oPag.txt_4c_DoppServico
            .Value         = ""
            .Top           = 198
            .Left          = 195
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 4
            .Visible       = .T.
        ENDWITH

        *-- Opc_Emph  (legado ControlSource = Sigparam.agrupemph -> BO.this_nAgrupemph, numeric)
        loc_oPag.AddObject("opt_4c_Opc_Emph", "OptionGroup")
        WITH loc_oPag.opt_4c_Opc_Emph
            .ButtonCount = 2
            .Value       = 1
            .Top         = 395
            .Left        = 595
            .Width       = 151
            .Height      = 27
            .AutoSize    = .T.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 37
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Pedido"
                .Top       = 5
                .Left      = 5
                .Width     = 62
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "Estoque"
                .Top       = 5
                .Left      = 78
                .Width     = 68
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Get_DifPeso  (legado ControlSource = Sigparam.difpesags -> BO.this_nDifpesags, numeric)
        loc_oPag.AddObject("txt_4c_DifPeso", "TextBox")
        WITH loc_oPag.txt_4c_DifPeso
            .Value         = 0
            .Top           = 395
            .Left          = 195
            .Width         = 58
            .Height        = 23
            .Format        = "K"
            .InputMask     = "999.99"
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 18
            .Visible       = .T.
        ENDWITH

        *-- Get_DopEnvel  (legado ControlSource = SigParam.DopEnvels -> BO.this_cDopenvels, char)
        loc_oPag.AddObject("txt_4c_DopEnvel", "TextBox")
        WITH loc_oPag.txt_4c_DopEnvel
            .Value         = ""
            .Top           = 422
            .Left          = 599
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 39
            .Visible       = .T.
        ENDWITH

        *-- Get_DopEntAu  (legado ControlSource = SigParam.DopEntAus -> BO.this_cDopentaus, char)
        loc_oPag.AddObject("txt_4c_DopEntAu", "TextBox")
        WITH loc_oPag.txt_4c_DopEntAu
            .Value         = ""
            .Top           = 447
            .Left          = 599
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 40
            .Visible       = .T.
        ENDWITH

        *-- Get_tpOp  (legado ControlSource = SigParam.TpOpEntaus -> BO.this_cTpopentaus, char)
        loc_oPag.AddObject("txt_4c_TpOp", "TextBox")
        WITH loc_oPag.txt_4c_TpOp
            .Value         = ""
            .Top           = 472
            .Left          = 599
            .Width         = 115
            .Height        = 23
            .MaxLength     = 15
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 41
            .Visible       = .T.
        ENDWITH

        *-- get_produto  (legado ControlSource = Sigparam.ouros -> BO.this_cOuros, char)
        loc_oPag.AddObject("txt_4c_Produto", "TextBox")
        WITH loc_oPag.txt_4c_Produto
            .Value         = ""
            .Top           = 445
            .Left          = 195
            .Width         = 108
            .Height        = 23
            .Alignment     = 0
            .Format        = "K!"
            .InputMask     = ""
            .MaxLength     = 14
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .F.
            .FontItalic    = .F.
            .FontUnderline = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .BackStyle     = 1
            .BorderColor   = RGB(100, 100, 100)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .ToolTipText   = ""
            .TabIndex      = 21
            .Visible       = .T.
        ENDWITH

        *-- Opcao_libobs  (legado ControlSource = Sigparam.libobss -> BO.this_nLibobss, numeric)
        loc_oPag.AddObject("opt_4c_Opcao_libobs", "OptionGroup")
        WITH loc_oPag.opt_4c_Opcao_libobs
            .ButtonCount = 2
            .Value       = 1
            .Top         = 519
            .Left        = 191
            .Width       = 96
            .Height      = 22
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 22
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 3
                .Left      = 5
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 3
                .Left      = 51
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Get_MudFase  (legado ControlSource = Sigparam.dopentauts -> BO.this_cDopentauts, char)
        loc_oPag.AddObject("txt_4c_MudFase", "TextBox")
        WITH loc_oPag.txt_4c_MudFase
            .Value         = ""
            .Top           = 497
            .Left          = 599
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 42
            .Visible       = .T.
        ENDWITH

        *-- Get_Cancitem  (legado ControlSource = Sigparam.dopecitens -> BO.this_cDopecitens, char)
        loc_oPag.AddObject("txt_4c_Cancitem", "TextBox")
        WITH loc_oPag.txt_4c_Cancitem
            .Value         = ""
            .Top           = 522
            .Left          = 599
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 43
            .Visible       = .T.
        ENDWITH

        *-- Say5
        loc_oPag.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPag.lbl_4c_Label5
            .Caption   = "Tipo de Pesagem : "
            .Top       = 158
            .Left      = 504
            .Width     = 93
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 50
            .Visible   = .T.
        ENDWITH

        *-- Op_Pesagerm  (legado ControlSource = Sigparam.tppesas -> BO.this_nTppesas, numeric)
        loc_oPag.AddObject("opt_4c_Op_Pesagerm", "OptionGroup")
        WITH loc_oPag.opt_4c_Op_Pesagerm
            .ButtonCount = 2
            .Value       = 1
            .Top         = 155
            .Left        = 595
            .Width       = 154
            .Height      = 22
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 29
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Individual"
                .Top       = 3
                .Left      = 5
                .Width     = 64
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "Conjunto"
                .Top       = 3
                .Left      = 84
                .Width     = 62
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Say6
        loc_oPag.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPag.lbl_4c_Label6
            .Caption   = "Permite Altera" + CHR(231) + CHR(227) + "o : "
            .Top       = 179
            .Left      = 500
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 53
            .Visible   = .T.
        ENDWITH

        *-- Op_Altera  (legado ControlSource = Sigparam.altpesas -> BO.this_nAltpesas, numeric)
        loc_oPag.AddObject("opt_4c_Op_Altera", "OptionGroup")
        WITH loc_oPag.opt_4c_Op_Altera
            .ButtonCount = 2
            .Value       = 1
            .Top         = 176
            .Left        = 595
            .Width       = 96
            .Height      = 22
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 30
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 3
                .Left      = 5
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 3
                .Left      = 51
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Get_Desmo  (legado ControlSource = Sigparam.desmontas -> BO.this_cDesmontas, char)
        loc_oPag.AddObject("txt_4c_Desmo", "TextBox")
        WITH loc_oPag.txt_4c_Desmo
            .Value         = ""
            .Top           = 246
            .Left          = 599
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 32
            .Visible       = .T.
        ENDWITH

        *-- Get_DivOp  (legado ControlSource = Sigparam.divops -> BO.this_cDivops, char)
        loc_oPag.AddObject("txt_4c_DivOp", "TextBox")
        WITH loc_oPag.txt_4c_DivOp
            .Value         = ""
            .Top           = 271
            .Left          = 599
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 33
            .Visible       = .T.
        ENDWITH

        *-- Say28
        loc_oPag.AddObject("lbl_4c_Label28", "Label")
        WITH loc_oPag.lbl_4c_Label28
            .Caption   = "Altera Quantidade : "
            .Top       = 200
            .Left      = 497
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 55
            .Visible   = .T.
        ENDWITH

        *-- Op_AltQtd  (legado ControlSource = Sigparam.altqtdes -> BO.this_nAltqtdes, numeric)
        loc_oPag.AddObject("opt_4c_Op_AltQtd", "OptionGroup")
        WITH loc_oPag.opt_4c_Op_AltQtd
            .ButtonCount = 2
            .Value       = 2
            .Top         = 197
            .Left        = 595
            .Width       = 96
            .Height      = 22
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 31
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 3
                .Left      = 5
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 3
                .Left      = 51
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Say35
        loc_oPag.AddObject("lbl_4c_Label35", "Label")
        WITH loc_oPag.lbl_4c_Label35
            .Caption   = "Tipo de Ouro Para Exporta" + CHR(231) + CHR(227) + "o : "
            .Top       = 551
            .Left      = 440
            .Width     = 157
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 46
            .Visible   = .T.
        ENDWITH

        *-- Get_TpOur  (legado ControlSource = SigParam.TpOurExps -> BO.this_cTpourexps, char)
        loc_oPag.AddObject("txt_4c_TpOur", "TextBox")
        WITH loc_oPag.txt_4c_TpOur
            .Value         = ""
            .Top           = 547
            .Left          = 599
            .Width         = 115
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 44
            .Visible       = .T.
        ENDWITH

        *-- Say36
        loc_oPag.AddObject("lbl_4c_Label36", "Label")
        WITH loc_oPag.lbl_4c_Label36
            .Caption   = "Acerto Balan" + CHR(231) + "o : "
            .Top       = 545
            .Left      = 109
            .Width     = 84
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 59
            .Visible   = .T.
        ENDWITH

        *-- fwoption1  (legado ControlSource = Sigparam.acertbals -> BO.this_nAcertbals, numeric)
        loc_oPag.AddObject("opt_4c_Fwoption1", "OptionGroup")
        WITH loc_oPag.opt_4c_Fwoption1
            .ButtonCount = 2
            .Value       = 1
            .Top         = 542
            .Left        = 191
            .Width       = 161
            .Height      = 22
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 24
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Custo"
                .Top       = 3
                .Left      = 5
                .Width     = 46
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "Custo M" + CHR(233) + "dio"
                .Top       = 3
                .Left      = 72
                .Width     = 77
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Get_Difp  (legado ControlSource = Sigparam.diflancs -> BO.this_nDiflancs, numeric)
        loc_oPag.AddObject("txt_4c_Difp", "TextBox")
        WITH loc_oPag.txt_4c_Difp
            .Value         = 0
            .Top           = 420
            .Left          = 195
            .Width         = 58
            .Height        = 23
            .Format        = "K"
            .InputMask     = "999.99"
            .Margin        = 2
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 20
            .Visible       = .T.
        ENDWITH

        *-- Get_Sinal  (legado ControlSource = Sigparam.Sinals -> BO.this_nSinals, numeric)
        loc_oPag.AddObject("cbo_4c_Sinal", "ComboBox")
        WITH loc_oPag.cbo_4c_Sinal
            .RowSourceType = 1
            .RowSource     = "(+),(-),(+/-)"
            .Style         = 2
            .Top           = 395
            .Left          = 256
            .Width         = 48
            .Height        = 24
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 19
            .Visible       = .T.
        ENDWITH

        *-- Op_globauto  (legado ControlSource = sigparam.globautos -> BO.this_nGlobautos, numeric)
        loc_oPag.AddObject("opt_4c_Op_globauto", "OptionGroup")
        WITH loc_oPag.opt_4c_Op_globauto
            .ButtonCount = 2
            .Value       = 1
            .Top         = 173
            .Left        = 343
            .Width       = 117
            .Height      = 22
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 3
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Auto"
                .Top       = 3
                .Left      = 5
                .Width     = 45
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "Manual"
                .Top       = 3
                .Left      = 54
                .Width     = 52
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- Say29
        loc_oPag.AddObject("lbl_4c_Label29", "Label")
        WITH loc_oPag.lbl_4c_Label29
            .Caption   = "Sub-Grupo para Etiqueta : "
            .Top       = 577
            .Left      = 466
            .Width     = 131
            .Height    = 15
            .Alignment = 0
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 38
            .Visible   = .T.
        ENDWITH

        *-- getBrilhantes  (legado ControlSource = Sigparac.brilhantes -> BO.this_cBrilhantes, char)
        loc_oPag.AddObject("txt_4c_Brilhantes", "TextBox")
        WITH loc_oPag.txt_4c_Brilhantes
            .Value         = ""
            .Top           = 470
            .Left          = 195
            .Width         = 108
            .Height        = 23
            .Alignment     = 0
            .Format        = "K!"
            .InputMask     = ""
            .MaxLength     = 14
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .F.
            .FontItalic    = .F.
            .FontUnderline = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .BackStyle     = 1
            .BorderColor   = RGB(100, 100, 100)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .ToolTipText   = ""
            .TabIndex      = 7
            .Visible       = .T.
        ENDWITH

        *-- Say32
        loc_oPag.AddObject("lbl_4c_Label32", "Label")
        WITH loc_oPag.lbl_4c_Label32
            .Caption   = "Imprimir na Tira : "
            .Top       = 225
            .Left      = 107
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 48
            .Visible   = .T.
        ENDWITH

        *-- fwoption4  (legado ControlSource = Sigparac.Itiras -> BO.this_nItiras, numeric)
        loc_oPag.AddObject("opt_4c_Fwoption4", "OptionGroup")
        WITH loc_oPag.opt_4c_Fwoption4
            .ButtonCount = 2
            .Value       = 1
            .Top         = 222
            .Left        = 191
            .Width       = 182
            .Height      = 22
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 5
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "No. da OP"
                .Top       = 3
                .Left      = 5
                .Width     = 67
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "No. Envelope"
                .Top       = 3
                .Left      = 85
                .Width     = 82
                .Height    = 15
                .AutoSize  = .T.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

        *-- getMatPrincs  (legado ControlSource = Sigparac.matprincs -> BO.this_cMatprincs, char)
        loc_oPag.AddObject("txt_4c_MatPrincs", "TextBox")
        WITH loc_oPag.txt_4c_MatPrincs
            .Value         = ""
            .Top           = 496
            .Left          = 195
            .Width         = 108
            .Height        = 23
            .Alignment     = 0
            .Format        = "K!"
            .InputMask     = ""
            .MaxLength     = 14
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .F.
            .FontItalic    = .F.
            .FontUnderline = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .BackStyle     = 1
            .BorderColor   = RGB(100, 100, 100)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .ToolTipText   = ""
            .TabIndex      = 7
            .Visible       = .T.
        ENDWITH

        *-- getOpPdCompra  (legado ControlSource = SigParac.OpPdCompra -> BO.this_cOppdcompra, char)
        loc_oPag.AddObject("txt_4c_OpPdCompra", "TextBox")
        WITH loc_oPag.txt_4c_OpPdCompra
            .Value         = ""
            .Top           = 321
            .Left          = 599
            .Width         = 151
            .Height        = 23
            .MaxLength     = 20
            .Margin        = 0
            .FontName      = "Tahoma"
            .FontSize      = 8
            .ForeColor     = RGB(0, 0, 0)
            .BorderColor   = RGB(100, 100, 100)
            .SpecialEffect = 1
            .TabIndex      = 8
            .Visible       = .T.
        ENDWITH

        *-- get_MatSec  (legado ControlSource = Sigparac.MatSec -> BO.this_cMatsec, char)
        loc_oPag.AddObject("txt_4c_MatSec", "TextBox")
        WITH loc_oPag.txt_4c_MatSec
            .Value         = ""
            .Top           = 566
            .Left          = 195
            .Width         = 108
            .Height        = 23
            .Alignment     = 0
            .Format        = "K!"
            .InputMask     = ""
            .MaxLength     = 14
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .F.
            .FontItalic    = .F.
            .FontUnderline = .F.
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .BackStyle     = 1
            .BorderColor   = RGB(100, 100, 100)
            .BorderStyle   = 1
            .SpecialEffect = 1
            .ToolTipText   = ""
            .TabIndex      = 26
            .Visible       = .T.
        ENDWITH

        *-- Say34
        loc_oPag.AddObject("lbl_4c_Label34", "Label")
        WITH loc_oPag.lbl_4c_Label34
            .Caption   = "Industrializar com Peso Zerado : "
            .Top       = 222
            .Left      = 438
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .TabIndex  = 55
            .Visible   = .T.
        ENDWITH

        *-- Fwoption2  (legado ControlSource = SigParac.PesMedMtPr -> BO.this_nPesmedmtpr, numeric)
        loc_oPag.AddObject("opt_4c_Fwoption2", "OptionGroup")
        WITH loc_oPag.opt_4c_Fwoption2
            .ButtonCount = 2
            .Value       = 2
            .Top         = 219
            .Left        = 595
            .Width       = 96
            .Height      = 22
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .ToolTipText = "Se est" + CHR(225) + " op" + CHR(231) + CHR(227) + ;
                           "o estiver SIM o sistema verifica se o Peso do" + ;
                           " Produto industrializado esta zerado, se esti" + ;
                           "ver ser" + CHR(225) + " utilizado o Peso M" + CHR(233) + ;
                           "dio do Material Principal do Produto."
            .TabIndex    = 31
            .Visible     = .T.
            WITH .Buttons(1)
                .Style     = 0
                .Caption   = "Sim"
                .Top       = 3
                .Left      = 5
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
            WITH .Buttons(2)
                .Style     = 0
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 3
                .Left      = 51
                .Width     = 40
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Tahoma"
                .FontSize  = 8
                .ForeColor = RGB(90, 90, 90)
                .BackStyle = 0
            ENDWITH
        ENDWITH

    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoesAcao - Grupo Confirmar/Cancelar (SIGPARAM.cmd_grupo
    * legado: CommandGroup direto no form, Top=-2/Left=693/Width=161/
    * Height=85, ButtonCount=2 - fica por cima do cabecalho e visivel
    * em TODAS as paginas, independente da ActivePage).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoesAcao()
        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        WITH THIS.cmg_4c_Botoes
            .ButtonCount = 2
            .Top         = -2
            .Left        = 693
            .Width       = 161
            .Height      = 85
            .BackStyle   = 0
            .BorderStyle = 0
            .Visible     = .T.

            WITH .Buttons(1)
                .Caption         = "Confirmar"
                .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
                .PicturePosition = 13
                .Top             = 5
                .Left            = 5
                .Width           = 75
                .Height          = 75
                .FontName        = "Comic Sans MS"
                .FontBold        = .T.
                .FontItalic      = .T.
                .FontSize        = 8
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .F.
                .SpecialEffect   = 0
                .WordWrap        = .T.
                .MousePointer    = 15
            ENDWITH

            WITH .Buttons(2)
                .Caption         = "Cancelar"
                .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
                .PicturePosition = 13
                .Top             = 5
                .Left            = 85
                .Width           = 75
                .Height          = 75
                .FontName        = "Comic Sans MS"
                .FontBold        = .T.
                .FontItalic      = .T.
                .FontSize        = 8
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .F.
                .SpecialEffect   = 0
                .WordWrap        = .T.
                .MousePointer    = 15
            ENDWITH
        ENDWITH

        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnConfirmarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnCancelarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnConfirmarClick - Grava os parametros do sistema (SigCdPam/SigCdPaC)
    * e encerra o formulario. Espelha SIGPARAM.cmd_grupo.Click (botao 1):
    * registro UNICO de configuracao - se ainda nao existe (cidchaves vazio)
    * eh a primeira grafacao (Inserir), senao eh atualizacao (Atualizar).
    * BINDEVENT exige metodo PUBLIC (regra #3) - NUNCA marcar PROTECTED.
    *--------------------------------------------------------------------------
    PROCEDURE BtnConfirmarClick()
        IF !THIS.this_oBusinessObject.this_lEmEdicao
            IF EMPTY(ALLTRIM(THIS.this_oBusinessObject.this_cCidChaves))
                THIS.this_oBusinessObject.NovoRegistro()
            ELSE
                THIS.this_oBusinessObject.EditarRegistro()
            ENDIF
        ENDIF

        IF THIS.this_oBusinessObject.Salvar()
            MsgInfo("Par" + CHR(226) + "metros do sistema salvos com sucesso!", "Confirmar")
            THIS.Release()
        ELSE
            IF !THIS.this_oBusinessObject.this_lErroExibido
                MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel salvar os par" + CHR(226) + "metros do sistema.", "Confirmar")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Espelha SIGPARAM.cmd_grupo.Click (botao 2): confirma
    * o abandono das alteracoes, descarta a edicao em memoria (equivalente
    * ao TableRevert do legado sobre os cursores SigParam/SigParac - aqui
    * nao ha cursor local bufferizado, o descarte eh das properties do BO)
    * e encerra o formulario.
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        IF MsgConfirma("Deseja abandonar as altera" + CHR(231) + CHR(245) + "es realizadas?", "Cancelar")
            THIS.this_oBusinessObject.CancelarEdicao()
            THIS.Release()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarSeletorPaginas - Barra de navegacao entre as 11 paginas
    * (SIGPARAM.fwselpagina1 legado: OptionGroup da classe fwselpagina do
    * framework.vcx, Top=76 / Left=10 / Width=831 / Height=73, com os botoes
    * em duas fileiras de 137x32 - seis em Top=5 e cinco em Top=39).
    *
    * Esta barra EH a navegacao deste form: o PageFrame tem Top = -48 para
    * esconder as duas fileiras de abas nativas, e quem troca de pagina sao
    * estes botoes. No legado o Init termina chamando
    * fwselpagina1.selpage(ThisForm.Page), e selpage copia de CADA pagina o
    * Caption e o Enabled para o botao correspondente, guardando o PageOrder
    * em opt<N>; cada Option<N>.Click faz "nomepage.activepage = opt<N>".
    *
    * Aqui reproduz-se o mesmo contrato: as legendas saem de Pages(n).Caption
    * (nunca sao reescritas a mao, senao divergem das abas) e o Click de cada
    * botao cai no funil AlternarPagina(n). Pages(n) eh indexado por
    * PageOrder, logo Pages(n).PageOrder = n e o opt<N> do legado equivale ao
    * proprio indice - por isso AlternarPagina recebe o indice direto.
    *
    * As posicoes saem da formula que reproduz exatamente os Left/Top do dump:
    *   Left = 5 + (MOD(n-1, 6) * 137) -> 5, 142, 279, 416, 553, 690
    *   Top  = 5 nas seis primeiras, 39 nas cinco seguintes.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarSeletorPaginas()
        LOCAL loc_nI, loc_nTotal, loc_oPagina

        loc_nTotal = THIS.pgf_4c_Paginas.PageCount

        THIS.AddObject("opt_4c_SelPagina", "OptionGroup")
        WITH THIS.opt_4c_SelPagina
            *-- ButtonCount PRIMEIRO: alterar ButtonCount recria os Buttons e
            *-- descartaria tudo o que fosse configurado antes dele.
            .ButtonCount = loc_nTotal
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .Top         = 76
            .Left        = 10
            .Width       = 831
            .Height      = 73
            .Value       = 1
            .Visible     = .T.
        ENDWITH

        FOR loc_nI = 1 TO loc_nTotal
            loc_oPagina = THIS.pgf_4c_Paginas.Pages(loc_nI)

            *-- Caminho explicito (sem WITH aninhado) para as propriedades dos
            *-- Buttons nao serem silenciosamente descartadas.
            WITH THIS.opt_4c_SelPagina.Buttons(loc_nI)
                .Caption    = loc_oPagina.Caption
                .Enabled    = loc_oPagina.Enabled
                .Style      = 1
                .Alignment  = 2
                .AutoSize   = .F.
                .WordWrap   = .T.
                .Width      = 137
                .Height     = 32
                .Left       = 5 + (MOD(loc_nI - 1, 6) * 137)
                .Top        = IIF(loc_nI <= 6, 5, 39)
                .FontName   = "Comic Sans MS"
                .FontSize   = 8
                .FontBold   = .T.
                .FontItalic = .T.
                .ForeColor  = RGB(90, 90, 90)
                .BackColor  = RGB(255, 255, 255)
                .Themes     = .F.
                .Visible    = .T.
            ENDWITH

            *-- Um handler por botao, como as Option<N>.Click da classe
            *-- fwselpagina - assim nao se depende da ordem em que o VFP
            *-- atualiza .Value antes de disparar o Click.
            BINDEVENT(THIS.opt_4c_SelPagina.Buttons(loc_nI), "Click", ;
                      THIS, "SelPagina" + ALLTRIM(STR(loc_nI)) + "Click")
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - FUNIL unico de troca de pagina. Reproduz o
    * "nomepage.activepage = opt<N>" de fwselpagina.Option<N>.Click somado ao
    * page<N>.Activate legado (que faz Refresh da pagina que entrou) e ao
    * page<N>.Click legado (que poe o foco no primeiro campo).
    * BINDEVENT e o harness de teste chamam de fora da classe: PUBLIC.
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_nPagina, loc_oPagina, loc_lTrocou
        loc_lTrocou = .F.

        IF VARTYPE(par_nPagina) = "N"
            loc_nPagina = INT(par_nPagina)
            IF BETWEEN(loc_nPagina, 1, THIS.pgf_4c_Paginas.PageCount)
                THIS.pgf_4c_Paginas.ActivePage = loc_nPagina

                *-- Mantem a barra de navegacao marcando a pagina corrente
                *-- tambem quando a troca vem por codigo (Init, harness).
                IF PEMSTATUS(THIS, "opt_4c_SelPagina", 5)
                    IF loc_nPagina <= THIS.opt_4c_SelPagina.ButtonCount
                        THIS.opt_4c_SelPagina.Value = loc_nPagina
                    ENDIF
                ENDIF

                loc_oPagina = THIS.pgf_4c_Paginas.Pages(loc_nPagina)

                *-- page<N>.Activate legado: "thisform.page.page<N>.refresh"
                loc_oPagina.Refresh()

                *-- page1.Activate legado faz, alem do Refresh:
                *-- .Get_TpInstalas.Enabled = ( _Screen.FormCount <= 4 )
                IF loc_nPagina = 1 AND PEMSTATUS(loc_oPagina, "txt_4c_TpInstalas", 5)
                    loc_oPagina.txt_4c_TpInstalas.Enabled = (_Screen.FormCount <= 4)
                ENDIF

                *-- page<N>.Click legado: foco no primeiro campo da pagina
                THIS.FocarPrimeiroCampoPagina(loc_nPagina)

                loc_lTrocou = .T.
            ENDIF
        ENDIF

        RETURN loc_lTrocou
    ENDPROC

    *--------------------------------------------------------------------------
    * FocarPrimeiroCampoPagina - Reproduz os page<N>.Click do SIGPARAM, que
    * dao SetFocus no primeiro campo da pagina aberta. O legado so tem Click
    * para cinco das onze paginas (as outras seis so tem Activate/Refresh),
    * entao as demais nao movem o foco - e isso eh fidelidade, nao omissao.
    *
    * Nomes migrados vindos do mapeamento.json:
    *   page1 Get_Cd_Unidade -> txt_4c__cd_unidade
    *   page2 get_cd_moeda   -> txt_4c__cd_moeda
    *   page3 opcao_imp      -> obj_4c_Opcao_imp (o legado foca .option1)
    *   page4 get_cons1      -> txt_4c_Cons1
    *   page6 get_grupo      -> txt_4c_Grupo
    *
    * O guard de THIS.Visible evita SetFocus em form que ainda nao foi
    * exibido (Init e modo de teste headless), onde SetFocus estoura; o
    * PEMSTATUS evita referenciar campo que as fases seguintes ainda vao
    * criar dentro das paginas.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FocarPrimeiroCampoPagina(par_nPagina)
        LOCAL loc_cCampo, loc_oPagina, loc_oCampo

        IF THIS.Visible
            loc_cCampo = ""
            DO CASE
                CASE par_nPagina = 1
                    *-- Page.page1.Click: Get_Cd_Unidade.SetFocus
                    loc_cCampo = "txt_4c_Cd_unidade"
                CASE par_nPagina = 2
                    *-- Page.page2.Click: get_cd_moeda.setfocus
                    loc_cCampo = "txt_4c_Cd_moeda"
                CASE par_nPagina = 3
                    *-- Page.Page3.Click: opcao_imp.option1.setfocus
                    loc_cCampo = "opt_4c_Opcao_imp"
                CASE par_nPagina = 4
                    *-- Page.Page4.Click: get_cons1.setfocus
                    loc_cCampo = "txt_4c_Cons1"
                CASE par_nPagina = 6
                    *-- Page.Page6.Click: get_grupo.setfocus
                    loc_cCampo = "txt_4c_Grupo"
            ENDCASE

            IF !EMPTY(loc_cCampo)
                loc_oPagina = THIS.pgf_4c_Paginas.Pages(par_nPagina)
                IF PEMSTATUS(loc_oPagina, loc_cCampo, 5)
                    *-- Acesso a membro por NOME: EVALUATE para LEITURA
                    *-- (Controls(<nome>) nao existe - Controls eh por indice).
                    loc_oCampo = EVALUATE("loc_oPagina." + loc_cCampo)
                    IF VARTYPE(loc_oCampo) = "O"
                        IF loc_oCampo.Visible AND loc_oCampo.Enabled
                            loc_oCampo.SetFocus()
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * SelPagina<N>Click - Um por botao da barra de navegacao, espelhando as
    * Option<N>.Click da classe fwselpagina ("activepage = opt<N>").
    * Chamados por BINDEVENT: PUBLIC obrigatoriamente.
    *--------------------------------------------------------------------------
    PROCEDURE SelPagina1Click()
        THIS.AlternarPagina(1)
    ENDPROC

    PROCEDURE SelPagina2Click()
        THIS.AlternarPagina(2)
    ENDPROC

    PROCEDURE SelPagina3Click()
        THIS.AlternarPagina(3)
    ENDPROC

    PROCEDURE SelPagina4Click()
        THIS.AlternarPagina(4)
    ENDPROC

    PROCEDURE SelPagina5Click()
        THIS.AlternarPagina(5)
    ENDPROC

    PROCEDURE SelPagina6Click()
        THIS.AlternarPagina(6)
    ENDPROC

    PROCEDURE SelPagina7Click()
        THIS.AlternarPagina(7)
    ENDPROC

    PROCEDURE SelPagina8Click()
        THIS.AlternarPagina(8)
    ENDPROC

    PROCEDURE SelPagina9Click()
        THIS.AlternarPagina(9)
    ENDPROC

    PROCEDURE SelPagina10Click()
        THIS.AlternarPagina(10)
    ENDPROC

    PROCEDURE SelPagina11Click()
        THIS.AlternarPagina(11)
    ENDPROC

    *--------------------------------------------------------------------------
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * REGRA: Deve iterar Pages E Controls para PageFrames
    *
    * EXCECAO: controle que o SCX legado declara Visible = .F. (na Page3 sao
    * Say2/Say3/Say19 e Get_vert/Get_horiz, o bloco "Ajustes" que o legado
    * mantem escondido) NAO pode ser exposto aqui - forcar .T. em tudo mostra
    * campo que o usuario nunca viu no legado. A marca eh a property Tag =
    * "OCULTO", gravada no proprio AddObject: identificar pelo NOME seria
    * errado, porque lbl_4c_Label2/Label3/Label19 existem VISIVEIS em outras
    * paginas (mesma armadilha da regra #11).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto, loc_nP

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                IF PEMSTATUS(loc_oObjeto, "Visible", 5)
                    IF PEMSTATUS(loc_oObjeto, "Tag", 5)
                        IF UPPER(ALLTRIM(NVL(loc_oObjeto.Tag, ""))) != "OCULTO"
                            loc_oObjeto.Visible = .T.
                        ENDIF
                    ELSE
                        loc_oObjeto.Visible = .T.
                    ENDIF
                ENDIF

                *-- Trata PageFrame - itera Pages
                IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
                    FOR loc_nP = 1 TO loc_oObjeto.PageCount
                        THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
                    ENDFOR
                ENDIF

                *-- Trata containers com ControlCount
                IF PEMSTATUS(loc_oObjeto, "ControlCount", 5) AND loc_oObjeto.ControlCount > 0
                    THIS.TornarControlesVisiveis(loc_oObjeto)
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        DODEFAULT()
    ENDPROC

ENDDEFINE