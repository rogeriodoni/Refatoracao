*==============================================================================
* Formsigoppag.prg
* Form Operacional: Recebimento / Condicoes de Pagamento (SIGOPPAG)
* Herda de: FormBase
* Tipo: OPERACIONAL - form modal chamado pelo form de movimento (pai)
* SCX Origem: SIGOPPAG.SCX (WindowType = 1, DataSession = 2, 1050 x 615)
* BO: sigoppagBO
*
* Parametros Init (legado: pForm, datses, plAltDireta, plAutomatico):
*   par_oFormPai     - form de movimento que chamou a tela (pForm)
*   par_nDataSession - DataSession do form pai (datses)
*   par_lAltDireta   - plAltDireta: altera direto, sem tela de confirmacao
*   par_lAutomatico  - plAutomatico: fechamento automatico
*
* Estrutura desta fase:
*   - Cabecalho (cnt_4c_Sombra) sobre o form, como o cntSombra do legado
*   - PageFrame pgf_4c_Paginas (Page1 / Page2) sem abas
*   - cnt_4c_Botoes (acoes da condicao) e cnt_4c_BotoesAcao (Confirmar/Encerrar)
*==============================================================================

DEFINE CLASS Formsigoppag AS FormBase

    *-- Propriedades visuais (SCX original - PILAR 1)
    Width        = 1050
    Height       = 615
    AutoCenter   = .T.
    Caption      = "Recebimento"
    ShowWindow   = 1
    WindowType   = 1
    ControlBox   = .F.
    Closable     = .F.
    MaxButton    = .F.
    MinButton    = .F.
    Movable      = .F.
    TitleBar     = 0
    BorderStyle  = 2
    ShowTips     = .T.
    DataSession  = 2

    *-- Parametros recebidos no Init
    this_oFormPai      = .NULL.   && pForm - form de movimento (pai)
    this_nSessaoPai    = 0        && datses - DataSession do pai
    this_lAltDireta    = .F.      && plAltDireta
    this_lAutomatico   = .F.      && plAutomatico (fecha sozinho ao concluir)

    *-- Estado
    this_lFechando     = .F.      && .T. durante o fechamento (evita reentrada)
    this_lEmLookup     = .F.      && .T. enquanto um picker modal esta aberto (reentrancia do LostFocus)

    *==========================================================================
    * Init - Guarda os parametros antes de DODEFAULT (que chama InicializarForm)
    *==========================================================================
    PROCEDURE Init(par_oFormPai, par_nDataSession, par_lAltDireta, par_lAutomatico)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF VARTYPE(par_oFormPai) = "O"
            THIS.this_oFormPai = par_oFormPai
        ENDIF
        IF VARTYPE(par_nDataSession) = "N"
            THIS.this_nSessaoPai = par_nDataSession
        ENDIF
        IF VARTYPE(par_lAltDireta) = "L"
            THIS.this_lAltDireta = par_lAltDireta
        ENDIF
        IF VARTYPE(par_lAutomatico) = "L"
            THIS.this_lAutomatico = par_lAutomatico
        ENDIF

        *-- DODEFAULT() ja chama InicializarForm() atraves do FormBase.Init()
        loc_lResultado = DODEFAULT()
        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * InicializarForm - Cria o BO e a estrutura base da tela
    *==========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_cModo, loc_oErro
        loc_lSucesso = .F.

        TRY
            *-- Legado: Set Datasession to datses (compartilha os cursores do pai)
            IF THIS.this_nSessaoPai > 0
                SET DATASESSION TO THIS.this_nSessaoPai
            ENDIF

            *-- Modo do form pai (pForm.pcEscolha) repassado ao BO
            loc_cModo = ""
            IF VARTYPE(THIS.this_oFormPai) = "O"
                IF PEMSTATUS(THIS.this_oFormPai, "pcEscolha", 5)
                    IF VARTYPE(THIS.this_oFormPai.pcEscolha) = "C"
                        loc_cModo = THIS.this_oFormPai.pcEscolha
                    ENDIF
                ENDIF
            ENDIF

            THIS.this_oBusinessObject = CREATEOBJECT("sigoppagBO", loc_cModo, ;
                THIS.this_lAltDireta, THIS.this_lAutomatico)

            IF VARTYPE(THIS.this_oBusinessObject) <> "O"
                MsgErro("Erro ao criar sigoppagBO. VARTYPE retornou: " + ;
                    VARTYPE(THIS.this_oBusinessObject), "Formsigoppag.InicializarForm")
            ELSE
                THIS.Picture = gc_4c_CaminhoFramework + "imagens\new_background.jpg"
                THIS.this_cModoAtual = "DADOS"

                THIS.ConfigurarPageFrame()
                THIS.ConfigurarCabecalho()
                THIS.ConfigurarContainerBotoes()
                THIS.ConfigurarContainerBotoesAcao()
                THIS.ConfigurarPaginaLista()
                THIS.ConfigurarPaginaDados()
                THIS.ConfigurarBotoesCondicao()
                THIS.ConfigurarBotoesAcao()

                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.AlternarPagina(1)

                *-- Modo vindo do form de movimento (Op_Escolha = pForm.pcEscolha)
                DO CASE
                    CASE UPPER(ALLTRIM(loc_cModo)) == "INSERIR"
                        THIS.BtnIncluirClick()
                    CASE UPPER(ALLTRIM(loc_cModo)) == "ALTERAR"
                        THIS.BtnAlterarClick()
                    CASE UPPER(ALLTRIM(loc_cModo)) == "EXCLUIR"
                        THIS.BtnExcluirClick()
                    OTHERWISE
                        THIS.BtnVisualizarClick()
                ENDCASE

                *-- Dados do movimento (parte de dados do Init legado) e
                *-- Grade.AfterRowColChange -> MostraObs
                THIS.CarregarDadosOperacao()
                BINDEVENT(THIS.pgf_4c_Paginas.Page1.grd_4c_Dados, "AfterRowColChange", THIS, "MostrarInfoParcela")

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Formsigoppag.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ConfigurarPageFrame - PageFrame de 2 paginas, sem abas, abaixo do cabecalho
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.AddObject("pgf_4c_Paginas", "PageFrame")

        WITH THIS.pgf_4c_Paginas
            .PageCount   = 2
            .Tabs        = .F.
            .Top         = 80
            .Left        = 0
            .Width       = THIS.Width
            .Height      = THIS.Height - 80
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Pages: Width/Height sao READ-ONLY (controlados pelo PageFrame)
        WITH THIS.pgf_4c_Paginas.Page1
            .Caption = "Condi" + CHR(231) + CHR(245) + "es"
            .Picture = gc_4c_CaminhoFramework + "imagens\new_background.jpg"
        ENDWITH

        WITH THIS.pgf_4c_Paginas.Page2
            .Caption = "Dados"
            .Picture = gc_4c_CaminhoFramework + "imagens\new_background.jpg"
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarCabecalho - Faixa cinza do cntSombra (Top 0, 1052 x 80)
    * Criada ANTES dos containers de botoes: eles ficam sobre a faixa
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho()
        LOCAL loc_oCab

        THIS.AddObject("cnt_4c_Sombra", "Container")
        loc_oCab = THIS.cnt_4c_Sombra

        WITH loc_oCab
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BorderWidth = 0
            .BackStyle   = 1
            .BackColor   = RGB(100, 100, 100)
            .Visible     = .T.
        ENDWITH

        *-- Labels criados FORA de WITH aninhado (props aplicadas via caminho explicito)
        loc_oCab.AddObject("lbl_4c_Sombra", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_Sombra
            .Top       = 18
            .Left      = 10
            .Width     = 769
            .Height    = 40
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .Caption   = THIS.Caption
            .Visible   = .T.
        ENDWITH

        loc_oCab.AddObject("lbl_4c_Titulo", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_Titulo
            .Top       = 17
            .Left      = 10
            .Width     = 769
            .Height    = 46
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(255, 255, 255)
            .BackStyle = 0
            .Caption   = THIS.Caption
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarContainerBotoes - Acoes da condicao (Retorna Bonus, Excluir
    * Condicao, Total dos Produtos): botoes do SCX em Left 672..823, Top 3
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarContainerBotoes()
        THIS.AddObject("cnt_4c_Botoes", "Container")

        WITH THIS.cnt_4c_Botoes
            .Top         = 3
            .Left        = 672
            .Width       = 226
            .Height      = 75
            .BorderWidth = 0
            .BackStyle   = 0
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarContainerBotoesAcao - Confirmar e Encerrar (SCX: Left 898/973)
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarContainerBotoesAcao()
        THIS.AddObject("cnt_4c_BotoesAcao", "Container")

        WITH THIS.cnt_4c_BotoesAcao
            .Top         = 3
            .Left        = 898
            .Width       = 150
            .Height      = 75
            .BorderWidth = 0
            .BackStyle   = 0
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * CriarCursorParcelas - Cursor das parcelas (xPar do legado). A ordem e os
    * nomes seguem this_cColunasXPar do BO. Criado so se o pai ainda nao o
    * entregou na DataSession compartilhada.
    *==========================================================================
    PROTECTED PROCEDURE CriarCursorParcelas(par_cAlias)
        IF !USED(par_cAlias)
            SET NULL ON
            CREATE CURSOR (par_cAlias) ( ;
                Fpags C(12) NULL, Valos N(14,2) NULL, Vencs T NULL, ;
                MoeFPgs C(3) NULL, CotFPgs N(12,6) NULL, ValDescs N(14,2) NULL, ;
                InsChs L NULL, NumChqs C(10) NULL, nIdCheps C(40) NULL, ;
                Trocos N(1) NULL, Bancos C(3) NULL, Agencias C(4) NULL, ;
                Contas C(10) NULL, Numeros C(6) NULL, Adquirente C(15) NULL, ;
                Autoriza C(6) NULL, Nsu C(15) NULL, Formas C(12) NULL, ;
                Parcs N(3) NULL, TParcs N(3) NULL, nParcs N(3) NULL, ;
                nCarnes C(10) NULL, NoCreditos C(10) NULL, NumOlds N(10) NULL, ;
                cnidtefs N(10) NULL, EmpOs C(3) NULL, NCarts C(16) NULL, ;
                Dopes C(20) NULL)
            SET NULL OFF
        ENDIF
    ENDPROC

    *==========================================================================
    * ConfigurarPaginaLista - Page1: grade de condicoes (SCX: Grade, fwgrade,
    * 6 colunas, 573 x 246 em Left 444 / Top 107). Page1 comeca em Top 80.
    * Ordem: cursor -> ColumnCount -> RecordSource -> ControlSource -> Width.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina, loc_cAlias

        loc_cAlias = THIS.this_oBusinessObject.this_cCursorParcelas
        THIS.CriarCursorParcelas(loc_cAlias)

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_oPagina.AddObject("grd_4c_Dados", "Grid")

        *-- ColumnCount/RecordSource FORA do WITH (colunas so existem apos o bind)
        loc_oPagina.grd_4c_Dados.ColumnCount = 6
        loc_oPagina.grd_4c_Dados.RecordSource = loc_cAlias

        WITH loc_oPagina.grd_4c_Dados
            .FontName           = "Verdana"
            .FontSize           = 8
            .Top                = 107 - 80
            .Left               = 444
            .Width              = 573
            .Height             = 246
            .HeaderHeight       = 18
            .RowHeight          = 16
            .ScrollBars         = 2
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .GridLineColor      = RGB(238, 238, 238)
            .ReadOnly           = .F.
            .Column1.ControlSource = loc_cAlias + ".Fpags"
            .Column2.ControlSource = loc_cAlias + ".Valos"
            .Column3.ControlSource = loc_cAlias + ".Vencs"
            .Column4.ControlSource = loc_cAlias + ".MoeFPgs"
            .Column5.ControlSource = loc_cAlias + ".CotFPgs"
            .Column6.ControlSource = loc_cAlias + ".ValDescs"
            *-- Ordem visual do SCX: Condicao, Valor, Moe, Cambio, Vencimento, Desconto
            .Column3.ColumnOrder = 5
            .Column4.ColumnOrder = 3
            .Column5.ColumnOrder = 4
            .Visible            = .T.
        ENDWITH

        THIS.FormatarGradeCondicoes()
    ENDPROC

    *==========================================================================
    * FormatarGradeCondicoes - Larguras e headers (aplicados DEPOIS do bind,
    * pois RecordSource/ControlSource devolvem as larguras ao default 90)
    *==========================================================================
    PROTECTED PROCEDURE FormatarGradeCondicoes()
        LOCAL loc_oGrade, loc_nI

        loc_oGrade = THIS.pgf_4c_Paginas.Page1.grd_4c_Dados

        WITH loc_oGrade
            .Column1.Width = 148
            .Column2.Width = 120
            .Column3.Width = 78
            .Column4.Width = 30
            .Column5.Width = 80
            .Column6.Width = 90

            .Column1.Header1.Caption = "Condi" + CHR(231) + CHR(227) + "o"
            .Column2.Header1.Caption = "Valor"
            .Column3.Header1.Caption = "Vencimento"
            .Column4.Header1.Caption = "Moe"
            .Column5.Header1.Caption = "C" + CHR(226) + "mbio"
            .Column6.Header1.Caption = "Desconto"

            .Column2.InputMask = "999999,999.99"
            .Column5.InputMask = "999.9999"
            .Column6.InputMask = "999999,999.99"
            .Column2.Alignment = 1
            .Column6.Alignment = 1
            .Column3.Text1.Format = "E"
            .Column3.Text1.InputMask = "99/99/9999"
            .Column3.Text1.MaxLength = 10
        ENDWITH

        FOR loc_nI = 1 TO 6
            WITH EVALUATE("loc_oGrade.Column" + TRANSFORM(loc_nI))
                .FontName = "Verdana"
                .FontSize = 8
                .Movable = .F.
                .Resizable = .F.
                .ReadOnly = .F.
                .Header1.FontName = "Verdana"
                .Header1.FontSize = 8
                .Header1.Alignment = 2
            ENDWITH
        ENDFOR

        *-- Column.ReadOnly vem DEPOIS de Grid.ReadOnly (o do grid propaga)
        loc_oGrade.Column1.ReadOnly = .T.
    ENDPROC

    *==========================================================================
    * AdicionarRotulo - Label de dados da classe say do legado: sem AutoSize
    * (no-op em AddObject), Alignment 0, Width/Height explicitos (SCX).
    * ForeColor cinza 90 (Page tem textura clara - branco ficaria invisivel).
    *==========================================================================
    PROTECTED PROCEDURE AdicionarRotulo(par_oPagina, par_cNome, par_cCaption, ;
            par_nLeft, par_nTop, par_nWidth, par_nHeight, par_lNegrito)
        par_oPagina.AddObject(par_cNome, "Label")

        WITH EVALUATE("par_oPagina." + par_cNome)
            .Caption   = par_cCaption
            .Left      = par_nLeft
            .Top       = par_nTop
            .AutoSize  = .F.
            .Width     = par_nWidth
            .Height    = par_nHeight
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 9
            .FontBold  = par_lNegrito
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarPaginaDados - Campos de digitacao da condicao (painel esquerdo
    * do SCX, Left 41..423): Moeda/Condicao, Parcelas, Cambio, Valor, Vencimento
    * e o bloco "Valores Totais" (Moeda). Os campos ficam na Page1, junto da
    * grade (o legado e flat). Top = Top do SCX - 80 (PageFrame.Top).
    * Criados na ordem do TabIndex do SCX.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPg

        loc_oPg = THIS.pgf_4c_Paginas.Page1

        *-- Condicao: moeda (Get_modfpg), forma (Get_fpg), botoes $ e ...
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Condicao", "Condi" + CHR(231) + CHR(227) + "o :", ;
            113, 147 - 80, 62, 16, .F.)

        loc_oPg.AddObject("txt_4c_ModFpg", "TextBox")
        WITH loc_oPg.txt_4c_ModFpg
            .Left          = 178
            .Top           = 142 - 80
            .Width         = 36
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 9
            .MaxLength     = 3
            .SpecialEffect = 1
            .Value         = ""
            .Visible       = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c_Fpg", "TextBox")
        WITH loc_oPg.txt_4c_Fpg
            .Left          = 218
            .Top           = 142 - 80
            .Width         = 147
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 9
            .MaxLength     = 12
            .SpecialEffect = 1
            .ToolTipText   = "Digite a forma de pagamento"
            .Value         = ""
            .Visible       = .T.
        ENDWITH

        loc_oPg.AddObject("chk_4c_PreencheCondicao", "CheckBox")
        WITH loc_oPg.chk_4c_PreencheCondicao
            .Left          = 368
            .Top           = 142 - 80
            .Width         = 26
            .Height        = 26
            .Style         = 1
            .Caption       = "$"
            .FontName      = "Comic Sans MS"
            .FontSize      = 8
            .FontBold      = .T.
            .FontItalic    = .T.
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .ToolTipText   = "Preenche as condi" + CHR(231) + CHR(245) + "es de pagamento automaticamente"
            .Value         = 0
            .Visible       = .T.
        ENDWITH

        *-- Mascara de condicoes: nasce oculta (btnMascPgto.Visible = .F. no SCX)
        loc_oPg.AddObject("chk_4c_MascPgto", "CheckBox")
        WITH loc_oPg.chk_4c_MascPgto
            .Left          = 397
            .Top           = 142 - 80
            .Width         = 26
            .Height        = 26
            .Style         = 1
            .Caption       = "..."
            .FontName      = "Verdana"
            .FontSize      = 8
            .FontBold      = .T.
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .ToolTipText   = "M" + CHR(225) + "scara de Condi" + CHR(231) + CHR(245) + "es de Pagamento"
            .Value         = 0
            .Visible       = .F.
        ENDWITH

        *-- Parcelas: numero (Get_npar) e percentual do total (GetPorc)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Parcelas", "Parcelas :", ;
            119, 174 - 80, 56, 16, .F.)

        loc_oPg.AddObject("txt_4c_NPar", "TextBox")
        WITH loc_oPg.txt_4c_NPar
            .Left          = 178
            .Top           = 169 - 80
            .Width         = 36
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 9
            .InputMask     = "99"
            .SpecialEffect = 1
            .ToolTipText   = "N" + CHR(250) + "mero de Parcelas"
            .Value         = 0
            .Visible       = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c_Porc", "TextBox")
        WITH loc_oPg.txt_4c_Porc
            .Left          = 218
            .Top           = 169 - 80
            .Width         = 147
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 9
            .Alignment     = 3
            .InputMask     = "999.99%"
            .SpecialEffect = 1
            .Value         = 0
            .Visible       = .T.
        ENDWITH

        *-- Cambio: so aparece quando a moeda da forma tem cotacao (Visible = .F. no SCX)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Cambio", "C" + CHR(226) + "mbio :", ;
            123, 201 - 80, 52, 16, .F.)
        loc_oPg.lbl_4c_Cambio.Visible = .F.

        loc_oPg.AddObject("txt_4c_Cotacao", "TextBox")
        WITH loc_oPg.txt_4c_Cotacao
            .Left          = 178
            .Top           = 196 - 80
            .Width         = 100
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 9
            .InputMask     = "99999.9999"
            .SpecialEffect = 1
            .Value         = 0
            .Visible       = .F.
        ENDWITH

        loc_oPg.AddObject("cmd_4c_AlteraCotacao", "CommandButton")
        WITH loc_oPg.cmd_4c_AlteraCotacao
            .Left          = 281
            .Top           = 196 - 80
            .Width         = 26
            .Height        = 26
            .Caption       = "\<C$"
            .FontName      = "Comic Sans MS"
            .FontSize      = 8
            .FontBold      = .T.
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .TabStop       = .F.
            .Themes        = .F.
            .Visible       = .F.
        ENDWITH

        *-- Valor da parcela
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Valor", "Valor :", ;
            135, 228 - 80, 40, 16, .F.)

        loc_oPg.AddObject("txt_4c_VPar", "TextBox")
        WITH loc_oPg.txt_4c_VPar
            .Left          = 178
            .Top           = 223 - 80
            .Width         = 186
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 9
            .Alignment     = 3
            .InputMask     = "999,999,999.99"
            .SpecialEffect = 1
            .ToolTipText   = "Valor de cada Parcela"
            .Value         = 0
            .Visible       = .T.
        ENDWITH

        *-- Vencimento: dias (Get_Dias) e data (Dataget_venc)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Vencimento", "Vencimento :", ;
            96, 254 - 80, 78, 16, .F.)

        loc_oPg.AddObject("txt_4c_Dias", "TextBox")
        WITH loc_oPg.txt_4c_Dias
            .Left          = 178
            .Top           = 250 - 80
            .Width         = 36
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 9
            .Alignment     = 3
            .InputMask     = "999"
            .MaxLength     = 3
            .SpecialEffect = 1
            .Value         = 0
            .Visible       = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c_Vencimento", "TextBox")
        WITH loc_oPg.txt_4c_Vencimento
            .Left            = 218
            .Top             = 250 - 80
            .Width           = 146
            .Height          = 25
            .FontName        = "Tahoma"
            .FontSize        = 9
            .Alignment       = 3
            .Format          = "E"
            .MaxLength       = 10
            .StrictDateEntry = 0
            .SpecialEffect   = 1
            .ToolTipText     = "Data de Vencimento"
            .Value           = {}
            .Visible         = .T.
        ENDWITH

        *-- Bloco "Valores Totais": icone, titulo, linha e moeda da operacao
        loc_oPg.AddObject("img_4c_Totais", "Image")
        WITH loc_oPg.img_4c_Totais
            .Left    = 41
            .Top     = 266 - 80
            .Width   = 26
            .Height  = 26
            .Picture = gc_4c_CaminhoFramework + "imagens\geral_calculadora_26.jpg"
            .Visible = .T.
        ENDWITH

        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_ValoresTotais", "Valores Totais", ;
            70, 273 - 80, 87, 16, .T.)

        loc_oPg.AddObject("lin_4c_Totais", "Line")
        WITH loc_oPg.lin_4c_Totais
            .Left        = 41
            .Top         = 292 - 80
            .Width       = 370
            .Height      = 1
            .BorderWidth = 2
            .Visible     = .T.
        ENDWITH

        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Moeda", "Moeda :", ;
            132, 302 - 80, 46, 16, .F.)

        loc_oPg.AddObject("txt_4c_MoeOper", "TextBox")
        WITH loc_oPg.txt_4c_MoeOper
            .Left          = 182
            .Top           = 297 - 80
            .Width         = 35
            .Height        = 25
            .FontName      = "Verdana"
            .FontSize      = 9
            .MaxLength     = 3
            .SpecialEffect = 1
            .ReadOnly      = .T.
            .Value         = ""
            .Visible       = .T.
        ENDWITH

        loc_oPg.AddObject("chk_4c_Cotacoes", "CheckBox")
        WITH loc_oPg.chk_4c_Cotacoes
            .Left          = 220
            .Top           = 297 - 80
            .Width         = 33
            .Height        = 26
            .Style         = 1
            .Caption       = ""
            .BackStyle     = 0
            .SpecialEffect = 0
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .Picture       = gc_4c_CaminhoFramework + "imagens\geral_adicao_26.jpg"
            .ToolTipText   = "Mostra C" + CHR(226) + "mbio Utilizado na Movimenta" + CHR(231) + CHR(227) + "o"
            .Value         = 0
            .Visible       = .T.
        ENDWITH

        THIS.ConfigurarTotaisPagamento()
        THIS.ConfigurarVariacoes()
        THIS.ConfigurarContainersParcela()
        THIS.ConfigurarMascaraPagamento()
        THIS.VincularLookups()
        THIS.HabilitarCamposDados()
    ENDPROC

    *==========================================================================
    * HabilitarCamposDados - Equivalente aos When do legado: digitacao so em
    * INSERIR/ALTERAR; parcelas, valor, % e dias exigem a condicao preenchida.
    * PUBLIC: chamado tambem apos o Valid da condicao (fases seguintes).
    *==========================================================================
    PROCEDURE HabilitarCamposDados()
        LOCAL loc_lEdita, loc_lComForma, loc_oPg, loc_lBonus

        loc_lEdita = INLIST(THIS.this_oBusinessObject.this_cOpEscolha, "INSERIR", "ALTERAR")
        loc_oPg    = THIS.pgf_4c_Paginas.Page1
        loc_lComForma = loc_lEdita AND !EMPTY(loc_oPg.txt_4c_Fpg.Value)

        loc_oPg.txt_4c_ModFpg.Enabled          = loc_lEdita
        loc_oPg.txt_4c_Fpg.Enabled             = loc_lEdita
        loc_oPg.chk_4c_PreencheCondicao.Enabled = loc_lEdita
        loc_oPg.chk_4c_MascPgto.Enabled        = loc_lEdita
        loc_oPg.txt_4c_NPar.Enabled            = loc_lComForma
        loc_oPg.txt_4c_Porc.Enabled            = loc_lComForma
        loc_oPg.txt_4c_VPar.Enabled            = loc_lComForma
        loc_oPg.txt_4c_Dias.Enabled            = loc_lComForma
        loc_oPg.txt_4c_Vencimento.Enabled      = loc_lComForma
        loc_oPg.cmd_4c_AlteraCotacao.Enabled   = loc_lComForma

        *-- Bonus (cashback): When = InList(Op_Escolha, INSERIR, ALTERAR) And Not Empty(OpenValorLimiteCash)
        loc_lBonus = .F.
        IF loc_lEdita AND VARTYPE(THIS.this_oFormPai) = "O"
            IF PEMSTATUS(THIS.this_oFormPai, "OpenValorLimiteCash", 5)
                loc_lBonus = !EMPTY(THIS.this_oFormPai.OpenValorLimiteCash)
            ENDIF
        ENDIF
        loc_oPg.txt_4c_ValUtiCsh.Enabled = loc_lBonus
        loc_oPg.chk_4c_BtnCash.Enabled   = loc_lBonus
    ENDPROC

    *==========================================================================
    * AtualizarGrade - GO TOP + Refresh (popular cursor nao repinta a grade)
    *==========================================================================
    PROCEDURE AtualizarGrade()
        LOCAL loc_cAlias
        loc_cAlias = THIS.this_oBusinessObject.this_cCursorParcelas

        IF USED(loc_cAlias)
            GO TOP IN (loc_cAlias)
        ENDIF
        THIS.pgf_4c_Paginas.Page1.grd_4c_Dados.Refresh()
    ENDPROC

    *==========================================================================
    * ConfigurarBotoesCondicao - Retorna Bonus / Excluir Condicao / Total dos
    * Produtos (SCX: Left 672/748/823, 75 x 75 -> relativos ao container)
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesCondicao()
        LOCAL loc_oCnt

        loc_oCnt = THIS.cnt_4c_Botoes

        loc_oCnt.AddObject("cmd_4c_RetornaBonus", "CommandButton")
        WITH THIS.cnt_4c_Botoes.cmd_4c_RetornaBonus
            .Top           = 0
            .Left          = 0
            .Width         = 75
            .Height        = 75
            .AutoSize      = .F.
            .Caption       = "Retorna B" + CHR(244) + "nus"
            .ToolTipText   = "Retorna B" + CHR(244) + "nus"
            .FontName      = "Comic Sans MS"
            .FontSize      = 8
            .FontBold      = .T.
            .FontItalic    = .T.
            .WordWrap      = .T.
            .Picture       = gc_4c_CaminhoFramework + "imagens\geral_calculadora_26.jpg"
            .PicturePosition = 7
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .MousePointer  = 15
            .Themes        = .F.
            .Visible       = .F.
        ENDWITH

        loc_oCnt.AddObject("cmd_4c_ExcluirCondicao", "CommandButton")
        WITH THIS.cnt_4c_Botoes.cmd_4c_ExcluirCondicao
            .Top           = 0
            .Left          = 76
            .Width         = 75
            .Height        = 75
            .Caption       = "Excluir Condi" + CHR(231) + CHR(227) + "o"
            .ToolTipText   = "Apagar Condi" + CHR(231) + CHR(227) + "o de Pagamento"
            .FontName      = "Comic Sans MS"
            .FontSize      = 8
            .FontBold      = .T.
            .FontItalic    = .T.
            .WordWrap      = .T.
            .Picture       = gc_4c_CaminhoFramework + "imagens\cadastro_excluir_60.jpg"
            .Themes        = .F.
            .Visible       = .T.
        ENDWITH

        loc_oCnt.AddObject("cmd_4c_TotalProdutos", "CommandButton")
        WITH THIS.cnt_4c_Botoes.cmd_4c_TotalProdutos
            .Top           = 0
            .Left          = 151
            .Width         = 75
            .Height        = 75
            .Caption       = "Total dos Produtos"
            .ToolTipText   = "Total da Movimenta" + CHR(231) + CHR(227) + "o"
            .FontName      = "Comic Sans MS"
            .FontSize      = 8
            .FontBold      = .T.
            .FontItalic    = .T.
            .WordWrap      = .T.
            .Picture       = gc_4c_CaminhoFramework + "imagens\geral_calculadora_60.jpg"
            .PicturePosition = 7
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .Visible       = .T.
        ENDWITH

        BINDEVENT(THIS.cnt_4c_Botoes.cmd_4c_RetornaBonus, "Click", THIS, "BtnRetornaBonusClick")
        BINDEVENT(THIS.cnt_4c_Botoes.cmd_4c_ExcluirCondicao, "Click", THIS, "BtnExcluirCondicaoClick")
        BINDEVENT(THIS.cnt_4c_Botoes.cmd_4c_TotalProdutos, "Click", THIS, "BtnTotalProdutosClick")
    ENDPROC

    *==========================================================================
    * ConfigurarBotoesAcao - Confirmar (SCX Left 898) e Encerrar (Left 973)
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesAcao()
        LOCAL loc_oCnt

        loc_oCnt = THIS.cnt_4c_BotoesAcao

        loc_oCnt.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH THIS.cnt_4c_BotoesAcao.cmd_4c_Confirmar
            .Top           = 0
            .Left          = 0
            .Width         = 75
            .Height        = 75
            .Caption       = "\<Confirmar"
            .ToolTipText   = ""
            .FontName      = "Comic Sans MS"
            .FontSize      = 8
            .FontBold      = .T.
            .FontItalic    = .T.
            .Picture       = gc_4c_CaminhoFramework + "imagens\cadastro_salvar_60.jpg"
            .PicturePosition = 13
            .ForeColor     = RGB(90, 90, 90)
            .Themes        = .F.
            .Visible       = .T.
        ENDWITH

        loc_oCnt.AddObject("cmd_4c_Encerrar", "CommandButton")
        WITH THIS.cnt_4c_BotoesAcao.cmd_4c_Encerrar
            .Top           = 0
            .Left          = 75
            .Width         = 75
            .Height        = 75
            .Caption       = "Encerrar"
            .ToolTipText   = "[ESC] Sair"
            .FontName      = "Comic Sans MS"
            .FontSize      = 8
            .FontBold      = .T.
            .FontItalic    = .T.
            .Picture       = gc_4c_CaminhoFramework + "imagens\cadastro_sair_60.jpg"
            .PicturePosition = 13
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Cancel        = .T.
            .Themes        = .F.
            .Visible       = .T.
        ENDWITH

        BINDEVENT(THIS.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnConfirmarClick")
        BINDEVENT(THIS.cnt_4c_BotoesAcao.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *==========================================================================
    * AdicionarCampo - TextBox de dados (fwget do legado). Numerico recebe
    * InputMask + alinhamento a direita; caractere recebe so MaxLength.
    *==========================================================================
    PROTECTED PROCEDURE AdicionarCampo(par_oPai, par_cNome, par_nLeft, par_nTop, ;
            par_nWidth, par_nHeight, par_xValor, par_cMascara, par_nMaxLen, par_lSoLeitura)
        par_oPai.AddObject(par_cNome, "TextBox")

        WITH EVALUATE("par_oPai." + par_cNome)
            .Left          = par_nLeft
            .Top           = par_nTop
            .Width         = par_nWidth
            .Height        = par_nHeight
            .FontName      = "Tahoma"
            .FontSize      = 9
            .SpecialEffect = 1
            .Value         = par_xValor
            IF VARTYPE(par_xValor) = "N"
                .Alignment = 3
                IF !EMPTY(par_cMascara)
                    .InputMask = par_cMascara
                ENDIF
            ENDIF
            IF VARTYPE(par_nMaxLen) = "N" AND par_nMaxLen > 0
                .MaxLength = par_nMaxLen
            ENDIF
            .ReadOnly = par_lSoLeitura
            .Visible  = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarTotaisPagamento - Bloco "Valores Totais" (Original, Servicos,
    * Transporte, Variacao, Movimentacao, Recebimento, Saldo, desconto da
    * movimentacao) + container TotForma. Top = Top do SCX - 80.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarTotaisPagamento()
        LOCAL loc_oPg, loc_oCnt, loc_cAlias

        loc_oPg = THIS.pgf_4c_Paginas.Page1

        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Original", "Original :", 129, 329 - 80, 52, 16, .F.)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_ValInic", 182, 324 - 80, 146, 25, 0, "999,999,999.99", 0, .T.)

        loc_oPg.AddObject("chk_4c_TotItem", "CheckBox")
        WITH loc_oPg.chk_4c_TotItem
            .Left          = 331
            .Top           = 324 - 80
            .Width         = 33
            .Height        = 26
            .Style         = 1
            .Caption       = ""
            .BackStyle     = 0
            .SpecialEffect = 0
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .Picture       = gc_4c_CaminhoFramework + "imagens\geral_adicao_26.jpg"
            .ToolTipText   = "Mostra o total dos itens por moeda"
            .Value         = 0
            .Visible       = .T.
        ENDWITH

        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Servicos", "Servi" + CHR(231) + "os :", ;
            124, 356 - 80, 54, 16, .F.)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_TotServico", 182, 351 - 80, 146, 25, 0, "999,999,999.99", 0, .F.)

        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Transporte", "Transporte :", 110, 381 - 80, 68, 16, .F.)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_ValTrans", 182, 378 - 80, 146, 25, 0, "999,999,999.99", 0, .T.)

        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Variacao", "Varia" + CHR(231) + CHR(227) + "o :", ;
            123, 410 - 80, 55, 16, .F.)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Variacao", 182, 405 - 80, 146, 25, 0, "999,999,999.99", 0, .T.)

        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Movimentacao", "Movimenta" + CHR(231) + CHR(227) + "o :", ;
            90, 437 - 80, 88, 16, .F.)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_ValTot", 182, 432 - 80, 146, 25, 0, "999,999,999.99", 0, .T.)

        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Recebimento", "Recebimento :", 96, 464 - 80, 82, 16, .F.)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_TotForma", 182, 459 - 80, 146, 25, 0, "999,999,999.99", 0, .T.)

        loc_oPg.AddObject("chk_4c_TotForma", "CheckBox")
        WITH loc_oPg.chk_4c_TotForma
            .Left          = 331
            .Top           = 459 - 80
            .Width         = 33
            .Height        = 26
            .Style         = 1
            .Caption       = ""
            .BackStyle     = 0
            .SpecialEffect = 0
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .Picture       = gc_4c_CaminhoFramework + "imagens\geral_adicao_26.jpg"
            .ToolTipText   = "Mostra o total das formas de pagamento por moeda"
            .Value         = 0
            .Visible       = .T.
        ENDWITH

        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Saldo", "Saldo :", 134, 491 - 80, 42, 16, .F.)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Saldo", 182, 486 - 80, 146, 25, 0, "999,999,999.99", 0, .T.)
        *-- Get_Saldo: fundo 207,241,241 e negrito (Say1 "Saldo :" tambem em negrito)
        loc_oPg.txt_4c_Saldo.BackColor         = RGB(207, 241, 241)
        loc_oPg.txt_4c_Saldo.DisabledBackColor = RGB(207, 241, 241)
        loc_oPg.txt_4c_Saldo.DisabledForeColor = RGB(90, 90, 90)
        loc_oPg.txt_4c_Saldo.FontBold          = .T.
        loc_oPg.lbl_4c_Saldo.FontBold          = .T.

        *-- Desconto da movimentacao: % (Get_pVaria) e $ (Get_tVaria)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_DescPorc", "Desconto (%) :", 90, 514 - 80, 88, 16, .F.)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_PVaria", 182, 513 - 80, 146, 25, 0, "999.99", 0, .F.)

        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_DescValor", "Desconto ($) :", 95, 545 - 80, 83, 16, .F.)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_TVaria", 182, 540 - 80, 146, 25, 0, "999,999,999.99", 0, .F.)
        *-- Get_pVaria / Get_TVaria: fundo amarelo do legado
        loc_oPg.txt_4c_PVaria.BackColor         = RGB(255, 255, 230)
        loc_oPg.txt_4c_PVaria.DisabledBackColor = RGB(245, 251, 136)
        loc_oPg.txt_4c_PVaria.DisabledForeColor = RGB(90, 90, 90)
        loc_oPg.txt_4c_TVaria.BackColor         = RGB(255, 255, 230)
        loc_oPg.txt_4c_TVaria.DisabledBackColor = RGB(245, 251, 136)
        loc_oPg.txt_4c_TVaria.DisabledForeColor = RGB(90, 90, 90)

        *-- Imposto de servico (Container1): nasce oculto
        loc_oPg.AddObject("cnt_4c_Imposto", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Imposto
        WITH loc_oCnt
            .Left        = 102
            .Top         = 565 - 80
            .Width       = 317
            .Height      = 29
            .BorderWidth = 0
            .BackStyle   = 0
            .Visible     = .F.
        ENDWITH
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Imposto", "Imposto :", 20, 6, 55, 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_TotImp", 80, 2, 146, 25, 0, "999,999,999.99", 0, .T.)

        *-- Desconto por parcela: % (Get_pDescP) e $ (Get_VDescP), so leitura
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_PercDescP", "%", 750, 575 - 80, 16, 15, .F.)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_PDescP", 769, 570 - 80, 71, 23, 0, "999.99", 0, .T.)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_ValDescP", "$", 845, 575 - 80, 10, 15, .F.)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_VDescP", 858, 570 - 80, 111, 23, 0, "999,999,999.99", 0, .T.)

        *-- TotForma: grade de totais por moeda/cotacoes (nasce oculta)
        loc_cAlias = THIS.this_oBusinessObject.this_cCursorTotMoeda
        IF !USED(loc_cAlias)
            CREATE CURSOR (loc_cAlias) (Moeda C(3), Total N(14,4))
        ENDIF

        loc_oPg.AddObject("cnt_4c_TotForma", "Container")
        loc_oCnt = loc_oPg.cnt_4c_TotForma
        WITH loc_oCnt
            .Left        = 445
            .Top         = 420 - 80
            .Width       = 177
            .Height      = 177
            .BorderWidth = 1
            .BackStyle   = 1
            .BackColor   = RGB(255, 255, 255)
            .Visible     = .F.
        ENDWITH

        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_TituloTot", "T" + CHR(237) + "tulo da Grade", 3, 7, 170, 16, .T.)

        loc_oCnt.AddObject("grd_4c_TotMoeda", "Grid")
        *-- ColumnCount/RecordSource FORA do WITH (colunas so existem apos o bind)
        loc_oCnt.grd_4c_TotMoeda.ColumnCount  = 2
        loc_oCnt.grd_4c_TotMoeda.RecordSource = loc_cAlias

        WITH loc_oCnt.grd_4c_TotMoeda
            .FontName      = "Verdana"
            .FontSize      = 8
            .Top           = 26
            .Left          = 6
            .Width         = 164
            .Height        = 147
            .DeleteMark    = .F.
            .RecordMark    = .F.
            .GridLineColor = RGB(238, 238, 238)
            .ReadOnly      = .T.
            .Column1.ControlSource = loc_cAlias + ".Moeda"
            .Column2.ControlSource = loc_cAlias + ".Total"
            .Column1.Width = 40
            .Column2.Width = 100
            .Column1.Header1.Caption = "Moe"
            .Column2.Header1.Caption = "Total"
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarVariacoes - Desconto / Acrescimo da movimentacao (containers
    * ocultos), bonus (cashback), mensagem, editboxes e indicadores de porta
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarVariacoes()
        LOCAL loc_oPg, loc_oCnt, loc_nI, loc_cNome

        loc_oPg = THIS.pgf_4c_Paginas.Page1

        *-- Desconto (Left 98 / Top 88)
        loc_oPg.AddObject("cnt_4c_Desconto", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Desconto
        WITH loc_oCnt
            .Left = 98
            .Top = 88 - 80
            .Width = 317
            .Height = 29
            .BorderWidth = 0
            .BackStyle = 0
            .Visible = .F.
        ENDWITH
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Desconto", "Desconto :", 6, 4, 70, 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_PorcVariacao", 80, 0, 82, 25, 0, "999.99", 0, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Perc", "%", 165, 4, 16, 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_TotVariacao", 188, 0, 108, 25, 0, "999,999,999.99", 0, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Cifrao", "$", 297, 4, 12, 16, .F.)

        *-- Acrescimo (Left 98 / Top 115)
        loc_oPg.AddObject("cnt_4c_Acrescimo", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Acrescimo
        WITH loc_oCnt
            .Left = 98
            .Top = 115 - 80
            .Width = 317
            .Height = 29
            .BorderWidth = 0
            .BackStyle = 0
            .Visible = .F.
        ENDWITH
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Acrescimo", "Acr" + CHR(233) + "scimo :", 3, 4, 73, 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_PorcVariacao", 80, 0, 82, 25, 0, "999.99", 0, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Perc", "%", 165, 4, 16, 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_TotVariacao", 188, 0, 108, 25, 0, "999,999,999.99", 0, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Cifrao", "$", 298, 4, 12, 16, .F.)

        *-- Bonus (cashback)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_ValUtiCsh", "B" + CHR(244) + "nus :", 758, 86 - 80, 44, 16, .F.)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_ValUtiCsh", 805, 82 - 80, 117, 25, 0, "999,999,999.99", 0, .F.)

        loc_oPg.AddObject("chk_4c_BtnCash", "CheckBox")
        WITH loc_oPg.chk_4c_BtnCash
            .Left          = 924
            .Top           = 83 - 80
            .Width         = 111
            .Height        = 23
            .Caption       = "Aplicar B" + CHR(244) + "nus"
            .FontName      = "Tahoma"
            .FontSize      = 9
            .BackStyle     = 0
            .ForeColor     = RGB(90, 90, 90)
            .Value         = 0
            .Visible       = .T.
        ENDWITH

        *-- Mensagem de status (oculta)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Mensagem", "Mensagem", 444, 85 - 80, 276, 18, .T.)
        loc_oPg.lbl_4c_Mensagem.Visible = .F.

        *-- Observacoes da parcela / agrupamento de adquirente (editbox ocultos)
        FOR loc_nI = 1 TO 2
            loc_cNome = IIF(loc_nI = 1, "edt_4c_GetObs", "edt_4c_AgrupaAdq")
            loc_oPg.AddObject(loc_cNome, "EditBox")
            WITH EVALUATE("loc_oPg." + loc_cNome)
                .Left          = 628
                .Top           = 420 - 80
                .Width         = 387
                .Height        = 148
                .FontName      = "Tahoma"
                .FontSize      = 9
                .SpecialEffect = 1
                .ScrollBars    = 2
                .Value         = ""
                .Visible       = .F.
            ENDWITH
        ENDFOR

        *-- Indicadores de porta (AvisoPortaS/M/T/C/A/K): so leitura, Left 1020
        FOR loc_nI = 1 TO 6
            THIS.AdicionarCampo(loc_oPg, "txt_4c_AvisoPorta" + SUBSTR("SMTCAK", loc_nI, 1), ;
                1020, (108 + (loc_nI - 1) * 24) - 80, 20, 23, "", "", 1, .T.)
        ENDFOR
    ENDPROC

    *==========================================================================
    * ConfigurarContainersParcela - Containers da parcela escolhida, todos
    * ocultos: cheque, observacao, protocolo de cartao, apanha cheque, carne,
    * NSU/autorizacao/adquirente e cartao de credito
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarContainersParcela()
        LOCAL loc_oPg, loc_oCnt

        loc_oPg = THIS.pgf_4c_Paginas.Page1

        *-- Cheque (Left 445 / Top 356, 573 x 57)
        loc_oPg.AddObject("cnt_4c_Cheque", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Cheque
        WITH loc_oCnt
            .Left = 445
            .Top = 356 - 80
            .Width = 573
            .Height = 57
            .BorderWidth = 0
            .BackStyle = 0
            .Visible = .F.
        ENDWITH
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Aprovacao", "Aprova" + CHR(231) + CHR(227) + "o", 16, 10, 70, 16, .F.)
        loc_oCnt.lbl_4c_Aprovacao.Visible = .F.
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Protocolo", "Protocolo", 30, 10, 60, 16, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Banco", "Banco", 107, 10, 40, 16, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Agencia", "Ag" + CHR(234) + "ncia", 154, 10, 46, 16, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Conta", "Conta", 203, 10, 40, 16, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Numero", "N" + CHR(250) + "mero", 294, 10, 50, 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Aprovacao", 16, 26, 80, 23, "", "", 10, .F.)
        loc_oCnt.txt_4c_Aprovacao.Visible = .F.
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_ProtChq", 30, 26, 66, 23, "", "", 8, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Bco", 107, 26, 36, 23, "", "", 3, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Age", 154, 26, 38, 23, "", "", 4, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Conta", 203, 26, 80, 23, "", "", 10, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Num", 294, 26, 52, 23, "", "", 6, .F.)

        *-- Observacao (Left 445 / Top 356)
        loc_oPg.AddObject("cnt_4c_Obs", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Obs
        WITH loc_oCnt
            .Left = 445
            .Top = 356 - 80
            .Width = 573
            .Height = 57
            .BorderWidth = 0
            .BackStyle = 0
            .Visible = .F.
        ENDWITH
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Aprovacao", "Aprova" + CHR(231) + CHR(227) + "o", 14, 11, 70, 16, .F.)
        loc_oCnt.lbl_4c_Aprovacao.Visible = .F.
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Observacao", "Observa" + CHR(231) + CHR(227) + "o", 103, 10, 80, 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Aprovacao", 14, 25, 80, 23, "", "", 10, .F.)
        loc_oCnt.txt_4c_Aprovacao.Visible = .F.
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Obs", 103, 25, 150, 23, "", "", 30, .F.)

        *-- Protocolo de cartao de credito (saida): Left 445 / Top 356, 287 x 57
        loc_oPg.AddObject("cnt_4c_CCreditoS", "Container")
        loc_oCnt = loc_oPg.cnt_4c_CCreditoS
        WITH loc_oCnt
            .Left = 445
            .Top = 356 - 80
            .Width = 287
            .Height = 57
            .BorderWidth = 0
            .BackStyle = 0
            .Visible = .F.
        ENDWITH
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Protocolo", "Protocolo", 15, 10, 60, 16, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Observacao", "Observa" + CHR(231) + CHR(227) + "o", 91, 10, 80, 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Protocs", 15, 25, 66, 23, "", "", 8, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Obs", 91, 25, 150, 23, "", "", 30, .T.)

        *-- Apanha cheque: Left 445 / Top 356, 573 x 57
        loc_oPg.AddObject("cnt_4c_ApanhaChq", "Container")
        loc_oCnt = loc_oPg.cnt_4c_ApanhaChq
        WITH loc_oCnt
            .Left = 445
            .Top = 356 - 80
            .Width = 573
            .Height = 57
            .BorderWidth = 0
            .BackStyle = 0
            .Visible = .F.
        ENDWITH
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Banco", "Banco", 11, 10, 40, 16, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Agencia", "Ag" + CHR(234) + "ncia", 58, 10, 46, 16, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Conta", "Conta", 107, 10, 40, 16, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Numero", "N" + CHR(250) + "mero", 198, 10, 50, 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Banco", 11, 25, 36, 23, "", "", 3, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Agencia", 58, 25, 38, 23, "", "", 4, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Conta", 107, 25, 80, 23, "", "", 10, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Numero", 198, 25, 52, 23, "", "", 6, .F.)
        loc_oCnt.AddObject("cmd_4c_ConfirmaChq", "CommandButton")
        WITH loc_oCnt.cmd_4c_ConfirmaChq
            .Left      = 263
            .Top       = 9
            .Width     = 40
            .Height    = 40
            .Caption   = "OK"
            .FontName  = "Comic Sans MS"
            .FontSize  = 8
            .FontBold  = .T.
            .ForeColor = RGB(90, 90, 90)
            .Themes    = .F.
            .Visible   = .T.
        ENDWITH

        *-- Carne: Left 445 / Top 412
        loc_oPg.AddObject("cnt_4c_Carne", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Carne
        WITH loc_oCnt
            .Left = 445
            .Top = 412 - 80
            .Width = 573
            .Height = 57
            .BorderWidth = 0
            .BackStyle = 0
            .Visible = .F.
        ENDWITH
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Carne", "Carn" + CHR(234), 13, 10, 50, 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Carne", 13, 26, 100, 23, "", "", 10, .F.)

        *-- NSU / Autorizacao / Adquirente (TEF): Left 731 / Top 356, 287 x 57
        loc_oPg.AddObject("cnt_4c_Nsu", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Nsu
        WITH loc_oCnt
            .Left = 731
            .Top = 356 - 80
            .Width = 287
            .Height = 57
            .BorderWidth = 0
            .BackStyle = 0
            .Visible = .F.
        ENDWITH
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Nsu", "NSU", 5, 10, 30, 15, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Autoriza", "Autoriza" + CHR(231) + CHR(227) + "o", 115, 10, 70, 16, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Adquirente", "Adquirente", 187, 10, 70, 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Nsu", 5, 25, 109, 23, "", "", 15, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Autoriza", 115, 25, 70, 23, "", "", 6, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Adquire", 187, 25, 96, 23, "", "", 15, .F.)

        *-- Cartao de credito (entrada): Left 445 / Top 356, 287 x 57
        loc_oPg.AddObject("cnt_4c_CCreditoE", "Container")
        loc_oCnt = loc_oPg.cnt_4c_CCreditoE
        WITH loc_oCnt
            .Left = 445
            .Top = 356 - 80
            .Width = 287
            .Height = 57
            .BorderWidth = 0
            .BackStyle = 0
            .Visible = .F.
        ENDWITH
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Cartao", "Cart" + CHR(227) + "o", 13, 10, 50, 16, .F.)
        THIS.AdicionarRotulo(loc_oCnt, "lbl_4c_Credito", "Cr" + CHR(233) + "dito", 172, 10, 50, 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Cartao", 13, 25, 150, 23, "", "", 16, .F.)
        THIS.AdicionarCampo(loc_oCnt, "txt_4c_Cred", 172, 25, 80, 23, 0, "999,999.99", 0, .F.)
    ENDPROC

    *==========================================================================
    * ConfigurarMascaraPagamento - cntFundo / cntMascPgto: painel que filtra as
    * condicoes por modalidade, forma, adquirente, bandeira e parcelas.
    * Nasce oculto; o botao "..." (chk_4c_MascPgto) o abre com ZOrder(0).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarMascaraPagamento()
        LOCAL loc_oPg, loc_oFundo, loc_oMasc

        loc_oPg = THIS.pgf_4c_Paginas.Page1

        loc_oPg.AddObject("cnt_4c_Fundo", "Container")
        loc_oFundo = loc_oPg.cnt_4c_Fundo
        WITH loc_oFundo
            .Left        = 29
            .Top         = 83 - 80
            .Width       = 999
            .Height      = 503
            .BorderWidth = 0
            .BackStyle   = 0
            .Visible     = .F.
        ENDWITH

        loc_oFundo.AddObject("cnt_4c_MascPgto", "Container")
        loc_oMasc = loc_oFundo.cnt_4c_MascPgto
        WITH loc_oMasc
            .Left        = 292
            .Top         = 75
            .Width       = 480
            .Height      = 259
            .BorderWidth = 1
            .BackStyle   = 1
            .Visible     = .F.
        ENDWITH

        *-- Rotulos antes dos campos (a caixa do label nao pode cobrir o TextBox)
        THIS.AdicionarRotulo(loc_oMasc, "lbl_4c_GrupoEmp", "Grupo Empresarial", 24, 4, 120, 16, .F.)
        THIS.AdicionarRotulo(loc_oMasc, "lbl_4c_Modalidade", "Modalidade", 24, 47, 80, 16, .F.)
        THIS.AdicionarRotulo(loc_oMasc, "lbl_4c_Forma", "Forma", 24, 89, 60, 16, .F.)
        THIS.AdicionarRotulo(loc_oMasc, "lbl_4c_Adquirente", "Adquirente", 24, 132, 80, 16, .F.)
        THIS.AdicionarRotulo(loc_oMasc, "lbl_4c_Bandeira", "Bandeira", 24, 176, 80, 16, .F.)
        THIS.AdicionarRotulo(loc_oMasc, "lbl_4c_Parcelas", "N" + CHR(186) + " Parcelas", 24, 218, 80, 16, .F.)

        *-- getGrupo tem When = .F. no legado: so leitura
        THIS.AdicionarCampo(loc_oMasc, "txt_4c_Grupo", 24, 18, 128, 23, "", "", 20, .T.)
        THIS.AdicionarCampo(loc_oMasc, "txt_4c_Modalidade", 24, 62, 128, 23, "", "", 10, .F.)
        THIS.AdicionarCampo(loc_oMasc, "txt_4c_Formas", 24, 103, 101, 23, "", "", 12, .F.)
        THIS.AdicionarCampo(loc_oMasc, "txt_4c_Adquirente", 24, 146, 128, 23, "", "", 15, .F.)
        THIS.AdicionarCampo(loc_oMasc, "txt_4c_Bandeira", 24, 190, 128, 23, "", "", 20, .F.)
        THIS.AdicionarCampo(loc_oMasc, "txt_4c_Parcela", 24, 232, 39, 23, 0, "99", 0, .F.)

        loc_oMasc.AddObject("shp_4c_Botoes", "Shape")
        WITH loc_oMasc.shp_4c_Botoes
            .Left    = 320
            .Top     = 8
            .Width   = 156
            .Height  = 83
            .Visible = .T.
        ENDWITH

        loc_oMasc.AddObject("cmd_4c_Processar", "CommandButton")
        WITH loc_oMasc.cmd_4c_Processar
            .Left      = 325
            .Top       = 13
            .Width     = 75
            .Height    = 75
            .Caption   = "\<Processar"
            .FontName  = "Comic Sans MS"
            .FontSize  = 8
            .FontBold  = .T.
            .FontItalic = .T.
            .ForeColor = RGB(90, 90, 90)
            .Themes    = .F.
            .Visible   = .T.
        ENDWITH

        loc_oMasc.AddObject("cmd_4c_Retornar", "CommandButton")
        WITH loc_oMasc.cmd_4c_Retornar
            .Left      = 400
            .Top       = 13
            .Width     = 75
            .Height    = 75
            .Caption   = "\<Retornar"
            .FontName  = "Comic Sans MS"
            .FontSize  = 8
            .FontBold  = .T.
            .FontItalic = .T.
            .ForeColor = RGB(90, 90, 90)
            .Themes    = .F.
            .Visible   = .T.
        ENDWITH

        THIS.AjustarCamposMascara(.F., .F.)
    ENDPROC

    *==========================================================================
    * VincularLookups - BINDEVENT dos campos com lookup. Lookup vai em
    * "LostFocus" (o Valid do legado roda ao SAIR do campo).
    *==========================================================================
    PROTECTED PROCEDURE VincularLookups()
        LOCAL loc_oPg, loc_oMasc

        loc_oPg   = THIS.pgf_4c_Paginas.Page1
        loc_oMasc = loc_oPg.cnt_4c_Fundo.cnt_4c_MascPgto

        BINDEVENT(loc_oPg.txt_4c_ModFpg, "LostFocus", THIS, "ModFpgLostFocus")
        BINDEVENT(loc_oPg.txt_4c_Fpg, "LostFocus", THIS, "FpgLostFocus")
        BINDEVENT(loc_oPg.chk_4c_MascPgto, "Click", THIS, "BtnMascPgtoClick")

        BINDEVENT(loc_oMasc.txt_4c_Modalidade, "InteractiveChange", THIS, "ModalidadeInteractiveChange")
        BINDEVENT(loc_oMasc.txt_4c_Modalidade, "LostFocus", THIS, "ModalidadeLostFocus")
        BINDEVENT(loc_oMasc.txt_4c_Formas, "LostFocus", THIS, "FormasLostFocus")
        BINDEVENT(loc_oMasc.txt_4c_Adquirente, "LostFocus", THIS, "AdquirenteMascLostFocus")
        BINDEVENT(loc_oMasc.txt_4c_Bandeira, "LostFocus", THIS, "BandeiraLostFocus")
        BINDEVENT(loc_oMasc.cmd_4c_Processar, "Click", THIS, "BtnProcessarMascaraClick")
        BINDEVENT(loc_oMasc.cmd_4c_Retornar, "Click", THIS, "BtnRetornarMascaraClick")

        BINDEVENT(loc_oPg.cnt_4c_Nsu.txt_4c_Adquire, "LostFocus", THIS, "AdquireLostFocus")
    ENDPROC

    *==========================================================================
    * LerCampoCursor - Le coluna de cursor do pai com seguranca (cursor ausente,
    * EOF, coluna inexistente ou NULL devolvem o padrao)
    *==========================================================================
    PROCEDURE LerCampoCursor(par_cAlias, par_cCampo, par_xPadrao)
        LOCAL loc_xValor
        loc_xValor = par_xPadrao

        IF USED(par_cAlias)
            IF !EOF(par_cAlias) AND TYPE(par_cAlias + "." + par_cCampo) <> "U"
                loc_xValor = EVALUATE(par_cAlias + "." + par_cCampo)
                IF ISNULL(loc_xValor)
                    loc_xValor = par_xPadrao
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_xValor
    ENDPROC

    *==========================================================================
    * CarregarDadosOperacao - Parte de DADOS do Init legado: titulo, moeda,
    * totais (ControlSource TprMvCab.*), desconto/acrescimo da movimentacao,
    * CalculaDesconto(0,.T.), CalculaSaldo, total das formas, visibilidades
    * por configuracao da operacao e indicador da leitora de cheques.
    * Os cursores (TprMvCab, xPar, crSigMvNfi, crSigCdOpe/OpCdc/OpCdi/OpCdd)
    * sao os do form pai, na mesma DataSession.
    * FSigOpFin_NF / fTotalizarItn nao existem no acervo: impostos de servico
    * no recebimento = 0 e itens sem bonus = 0 (no legado as chamadas falham
    * com o mesmo resultado).
    *==========================================================================
    PROCEDURE CarregarDadosOperacao()
        LOCAL loc_oPg, loc_oBO, loc_nVarsOpe, loc_nParAutos, loc_nVarPs, loc_nEditAg, ;
            loc_nVarsDesAcr, loc_nVars, loc_nvVars, loc_nServ, loc_nTotal, loc_cMascara, ;
            loc_nDesc, loc_nAcre, loc_nVDescP, loc_nIpi, loc_nIcm, loc_nTran, loc_nSaldo, ;
            loc_nCotOper, loc_cMoeda, loc_nValInis, loc_nValServs, loc_lTemValor, ;
            loc_cTpLe, loc_nI, loc_cLetra, loc_nChkCsh, loc_lCash, loc_cDocTransp, loc_oErro

        loc_oPg = THIS.pgf_4c_Paginas.Page1
        loc_oBO = THIS.this_oBusinessObject

        TRY
            IF USED("TprMvCab")
                *-- .Caption = TprMvCab.Emps + ' ' + TprMvCab.Dopes + ' ' + Str(TprMvCab.Numes,6)
                THIS.Caption = NVL(TprMvCab.Emps, "") + " " + NVL(TprMvCab.Dopes, "") + " " + ;
                    STR(NVL(TprMvCab.Numes, 0), 6)
                THIS.cnt_4c_Sombra.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Sombra.lbl_4c_Titulo.Caption = THIS.Caption

                loc_nVarsOpe    = THIS.LerCampoCursor("crSigCdOpe", "Vars", 0)
                loc_nParAutos   = THIS.LerCampoCursor("crSigCdOpe", "ParAutos", 0)
                loc_nVarPs      = THIS.LerCampoCursor("crSigOpCdd", "VarPs", 0)
                loc_nEditAg     = THIS.LerCampoCursor("crSigOpCdd", "EditAgends", 0)
                loc_nVarsDesAcr = THIS.LerCampoCursor("crSigOpCdi", "varsdesacr", 0)

                loc_oBO.this_lAplicaVariacao = (loc_nVarsOpe = 3)
                loc_oBO.this_lDescnPar       = (loc_nVarPs = 1)
                loc_oBO.this_nAltVariacao    = NVL(TprMvCab.ValVars, 0)

                *-- InputMask do % de desconto/acrescimo (casas = EditAgends)
                loc_cMascara = "9999" + IIF(loc_nEditAg > 0, "." + REPLICATE("9", loc_nEditAg), "")
                loc_oPg.cnt_4c_Desconto.txt_4c_PorcVariacao.InputMask  = loc_cMascara
                loc_oPg.cnt_4c_Acrescimo.txt_4c_PorcVariacao.InputMask = loc_cMascara

                *-- Desconto por parcela (Get_pDescP/Get_vDescP) so com VarPs = 1
                loc_oPg.txt_4c_PDescP.Visible    = (loc_nVarPs = 1)
                loc_oPg.txt_4c_VDescP.Visible    = (loc_nVarPs = 1)
                loc_oPg.lbl_4c_PercDescP.Visible = (loc_nVarPs = 1)
                loc_oPg.lbl_4c_ValDescP.Visible  = (loc_nVarPs = 1)
                loc_oPg.cnt_4c_Imposto.Visible   = .F.
                loc_oPg.cnt_4c_Imposto.txt_4c_TotImp.Value = 0

                *-- Bonus (cashback): so com conta e crSigOpCdi.chkOpnCsh 1/4
                loc_nChkCsh = THIS.LerCampoCursor("crSigOpCdi", "chkOpnCsh", 0)
                loc_lCash   = !EMPTY(NVL(TprMvCab.Contads, "")) AND VARTYPE(loc_nChkCsh) = "N" AND ;
                    INLIST(loc_nChkCsh, 1, 4)
                loc_oPg.lbl_4c_Mensagem.Visible = .F.
                THIS.cnt_4c_Botoes.cmd_4c_RetornaBonus.Visible = loc_lCash
                loc_oPg.txt_4c_ValUtiCsh.Visible = loc_lCash AND loc_nChkCsh = 1
                loc_oPg.lbl_4c_ValUtiCsh.Visible = loc_lCash AND loc_nChkCsh = 1
                loc_oPg.chk_4c_BtnCash.Visible   = loc_lCash AND loc_nChkCsh = 1
                loc_oPg.txt_4c_ValUtiCsh.Value   = NVL(TprMvCab.ValUtiCsh, 0)
                IF THIS.LerCampoCursor("crSigOpCdd", "ConsertoPc", 0) = 1
                    loc_oPg.txt_4c_ValUtiCsh.Value   = 0
                    loc_oPg.txt_4c_ValUtiCsh.Enabled = .F.
                    loc_oPg.chk_4c_BtnCash.Enabled   = .F.
                ENDIF

                *-- Rotulo do transporte (CrSigOpCdi.DocTransp)
                loc_cDocTransp = THIS.LerCampoCursor("crSigOpCdi", "DocTransp", "")
                IF VARTYPE(loc_cDocTransp) = "C" AND !EMPTY(loc_cDocTransp)
                    loc_oPg.lbl_4c_Transporte.Caption = ALLTRIM(loc_cDocTransp) + " :"
                    loc_oPg.lbl_4c_Transporte.Left    = 50
                ENDIF

                *-- Moeda da operacao
                loc_cMoeda = THIS.LerCampoCursor("crSigCdOpe", "CMoes", "")
                IF THIS.LerCampoCursor("crSigCdOpe", "Valpres", 0) = 1 OR EMPTY(loc_cMoeda)
                    loc_cMoeda = THIS.ObterMoedaPadrao()
                ENDIF
                loc_oPg.txt_4c_MoeOper.Value = loc_cMoeda
                loc_oBO.this_cMoedaOperacao  = loc_cMoeda

                *-- ControlSources do legado
                loc_nValInis  = NVL(TprMvCab.ValInis, 0)
                loc_nValServs = NVL(TprMvCab.ValServs, 0)
                loc_oPg.txt_4c_ValInic.Value    = loc_nValInis
                loc_oPg.txt_4c_TotServico.Value = loc_nValServs
                loc_oPg.txt_4c_ValTrans.Value   = NVL(TprMvCab.ValTrans, 0)
                loc_oPg.txt_4c_ValTot.Value     = NVL(TprMvCab.Valos, 0)
                loc_oPg.txt_4c_Variacao.Value   = THIS.LerCampoCursor("TprMvCab", "VarTots", 0)
                loc_oBO.this_nTotal             = NVL(TprMvCab.Valos, 0)

                *-- CalculaDesconto(0, .T.): soma dos descontos das parcelas
                loc_nVDescP = 0
                IF loc_nVarPs = 1 AND USED("xPar")
                    SELECT xPar
                    SUM NVL(ValDescs, 0) TO loc_nVDescP
                    GO TOP
                    REPLACE ValVarPs WITH loc_nVDescP * -1 IN TprMvCab
                ENDIF
                loc_oPg.txt_4c_VDescP.Value = loc_nVDescP

                *-- Desconto / acrescimo da movimentacao
                loc_nVars  = NVL(TprMvCab.Vars, 0)
                loc_nvVars = NVL(TprMvCab.ValVars, 0)
                IF loc_nVarPs = 1
                    loc_nvVars = NVL(TprMvCab.ValVars, 0) - NVL(TprMvCab.ValVarPs, 0)
                    IF ABS(NVL(TprMvCab.ValVarPs, 0)) > ABS(NVL(TprMvCab.ValVars, 0))
                        loc_nvVars = ABS(loc_nvVars)
                    ENDIF
                    loc_nServ  = IIF(THIS.LerCampoCursor("crSigMvNfi", "vTotSers", 0) <> 0, ;
                        THIS.LerCampoCursor("crSigMvNfi", "vTotSers", 0), loc_nValServs)
                    loc_nTotal = IIF(loc_nVarsOpe = 4, loc_oBO.this_nItSemBonus - NVL(TprMvCab.ValDevs, 0), ;
                        loc_nValInis) + loc_nServ
                    loc_nVars  = IIF(loc_nTotal = 0, 0, (loc_nvVars / loc_nTotal) * 100)
                ENDIF

                DO CASE
                    CASE loc_nVars < 0 OR (loc_oBO.this_lAplicaVariacao AND loc_nVars = 0)
                        loc_oPg.cnt_4c_Desconto.txt_4c_PorcVariacao.Value = ROUND(ABS(loc_nVars), loc_nEditAg)
                        loc_oPg.cnt_4c_Desconto.txt_4c_TotVariacao.Value  = ABS(loc_nvVars)
                        loc_oPg.cnt_4c_Acrescimo.Enabled = .F.
                        loc_oPg.cnt_4c_Desconto.Enabled  = .T.
                    CASE loc_nVars > 0
                        loc_oPg.cnt_4c_Acrescimo.txt_4c_PorcVariacao.Value = ROUND(loc_nVars, loc_nEditAg)
                        loc_oPg.cnt_4c_Acrescimo.txt_4c_TotVariacao.Value  = loc_nvVars
                        loc_oPg.cnt_4c_Acrescimo.Enabled = .T.
                        loc_oPg.cnt_4c_Desconto.Enabled  = .F.
                    CASE NVL(TprMvCab.Vars, 0) = 0
                        loc_oPg.cnt_4c_Acrescimo.Enabled = .T.
                        loc_oPg.cnt_4c_Desconto.Enabled  = .T.
                ENDCASE

                *-- CalculaSaldo
                loc_nDesc = NVL(loc_oPg.cnt_4c_Desconto.txt_4c_TotVariacao.Value, 0)
                loc_nAcre = NVL(loc_oPg.cnt_4c_Acrescimo.txt_4c_TotVariacao.Value, 0)
                loc_nIpi  = 0
                loc_nIcm  = 0
                IF USED("crSigMvNfi")
                    SELECT crSigMvNfi
                    GO TOP
                    IF !EOF() AND !(NVL(crSigMvNfi.Cancelas, .F.) == .T.)
                        loc_nIpi = NVL(crSigMvNfi.ValIpis, 0)
                        IF loc_oBO.ObterIncluiIcmsCfop(NVL(crSigMvNfi.Cfis, ""))
                            loc_nIcm = NVL(crSigMvNfi.Valicms, 0)
                        ENDIF
                    ENDIF
                ENDIF
                loc_nTran = IIF(THIS.LerCampoCursor("crSigOpCdc", "nChkVsts", 0) = 1, NVL(TprMvCab.ValTrans, 0), 0)

                loc_nSaldo = loc_oBO.CalcularSaldo(loc_nValInis, loc_nAcre, loc_nDesc, loc_nVDescP, ;
                    0, NVL(TprMvCab.ValEncs, 0), loc_nValServs, loc_nIpi, loc_nIcm, ;
                    THIS.LerCampoCursor("crSigMvNfi", "VlFretes", 0), ;
                    THIS.LerCampoCursor("crSigMvNfi", "Vlseguros", 0), ;
                    THIS.LerCampoCursor("crSigMvNfi", "DespAces", 0), ;
                    THIS.LerCampoCursor("crSigMvNfi", "Icmss", 0), loc_nTran, ;
                    NVL(loc_oPg.txt_4c_ValTot.Value, 0))
                loc_oPg.txt_4c_PDescP.Value   = loc_oBO.this_nPorcDescParc
                loc_oPg.txt_4c_Variacao.Value = loc_oBO.this_nVariacao
                IF loc_oBO.CalcularVariacaoMovimento(loc_nVarsOpe, loc_nDesc, loc_nAcre, loc_nVDescP, ;
                        THIS.LerCampoCursor("crSigMvNfi", "vTotSers", 0), loc_nValServs, ;
                        NVL(TprMvCab.ValDevs, 0), loc_nValInis, THIS.LerCampoCursor("crSigOpCdc", "VarPads", 0))
                    REPLACE ValVars WITH loc_oBO.this_nValVars, Vars WITH loc_oBO.this_nVars IN TprMvCab
                ENDIF

                *-- Get_ValTot = CalculaSaldo(); Get_TotForma = soma das formas; Saldo
                loc_oPg.txt_4c_ValTot.Value = loc_nSaldo
                loc_nCotOper = THIS.CotacaoMoeda(loc_cMoeda)
                loc_oBO.CalcularTotalForma(loc_nCotOper, 0, loc_nSaldo)
                loc_oPg.txt_4c_TotForma.Value = loc_oBO.this_nTotForma
                loc_oPg.txt_4c_Saldo.Value    = loc_nSaldo - loc_oBO.this_nTotForma

                *-- Desconto / Acrescimo visiveis conforme a operacao
                loc_lTemValor = (loc_nValInis <> 0 OR loc_nValServs <> 0)
                IF loc_nVarsDesAcr <> 2
                    loc_oPg.cnt_4c_Desconto.Visible = INLIST(loc_nVarsOpe, 1, 3, 4, 5, 6) AND ;
                        loc_nParAutos <> 5 AND loc_lTemValor
                ENDIF
                IF loc_nVarsDesAcr <> 1
                    loc_oPg.cnt_4c_Acrescimo.Visible = INLIST(loc_nVarsOpe, 1, 4, 5, 6) AND ;
                        loc_nParAutos <> 5 AND loc_lTemValor
                ENDIF

                *-- Servicos some com crSigOpCdc.HabServs = 1
                IF THIS.LerCampoCursor("crSigOpCdc", "HabServs", 0) = 1
                    loc_oPg.lbl_4c_Servicos.Visible   = .F.
                    loc_oPg.txt_4c_TotServico.Visible = .F.
                ENDIF

                *-- Moeda da condicao (Get_Modfpg) so com crSigOpCdc.SelMoes = 1
                loc_oPg.txt_4c_ModFpg.Visible = (THIS.LerCampoCursor("crSigOpCdc", "SelMoes", 0) = 1)

                *-- btnMascPgto (...) so com crSigOpCdi.MascPgto = 1
                loc_oPg.chk_4c_MascPgto.Visible = (THIS.LerCampoCursor("crSigOpCdi", "MascPgto", 0) = 1)

                *-- Bot_Cpg ($) some quando nenhuma moeda (SigCdMoe) tem forma de pagamento
                IF SQLEXEC(gnConnHandle, "SELECT COUNT(*) AS qtd FROM SigCdMoe WHERE RTRIM(ISNULL(Fpags, '')) <> ''", ;
                        "cursor_4c_MoeFpg") > 0
                    loc_oPg.chk_4c_PreencheCondicao.Visible = (NVL(cursor_4c_MoeFpg.qtd, 0) > 0)
                    USE IN cursor_4c_MoeFpg
                ENDIF
            ENDIF

            *-- Leitora de cheques: indicador da porta (T/C/M(A)/S/K); vazio = T
            loc_cTpLe = THIS.ObterTipoLeitora()
            loc_oBO.this_cTipoLeitora = loc_cTpLe
            FOR loc_nI = 1 TO 6
                loc_cLetra = SUBSTR("SMTCAK", loc_nI, 1)
                STORE loc_cLetra TO ("loc_oPg.txt_4c_AvisoPorta" + loc_cLetra + ".Value")
                STORE ICASE(loc_cLetra == "M", .F., loc_cLetra == "A", loc_cTpLe == "M", loc_cTpLe == loc_cLetra) ;
                    TO ("loc_oPg.txt_4c_AvisoPorta" + loc_cLetra + ".Visible")
            ENDFOR

            IF USED("xPar")
                SELECT xPar
                GO TOP
            ENDIF
            THIS.AtualizarGrade()
            THIS.MostrarInfoParcela()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em CarregarDadosOperacao")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ObterMoedaPadrao - crSigCdPam.MoedaPs do legado
    *==========================================================================
    PROCEDURE ObterMoedaPadrao()
        LOCAL loc_cMoeda
        loc_cMoeda = ""
        IF SQLEXEC(gnConnHandle, "SELECT TOP 1 MoedaPs FROM SigCdPam", "cursor_4c_Pam") > 0
            IF USED("cursor_4c_Pam") AND RECCOUNT("cursor_4c_Pam") > 0
                loc_cMoeda = NVL(cursor_4c_Pam.MoedaPs, "")
            ENDIF
        ENDIF
        IF USED("cursor_4c_Pam")
            USE IN cursor_4c_Pam
        ENDIF
        RETURN loc_cMoeda
    ENDPROC

    *==========================================================================
    * CotacaoMoeda - ParentForm.Cotacao(moeda) do legado; sem o metodo no pai,
    * a moeda da operacao vale 1
    *==========================================================================
    PROCEDURE CotacaoMoeda(par_cMoeda)
        LOCAL loc_nCot
        loc_nCot = 1
        IF VARTYPE(THIS.this_oFormPai) = "O"
            IF PEMSTATUS(THIS.this_oFormPai, "Cotacao", 5)
                loc_nCot = THIS.this_oFormPai.Cotacao(par_cMoeda)
            ENDIF
        ENDIF
        IF VARTYPE(loc_nCot) <> "N" OR loc_nCot = 0
            loc_nCot = 1
        ENDIF
        RETURN loc_nCot
    ENDPROC

    *==========================================================================
    * ObterTipoLeitora - SigSyCom (Tipos = 'Leitora Cheques').TpLeChqs; vazio = T
    *==========================================================================
    PROCEDURE ObterTipoLeitora()
        LOCAL loc_cTipo
        loc_cTipo = ""
        IF SQLEXEC(gnConnHandle, "SELECT TpLeChqs FROM SigSyCom WHERE Tipos = 'Leitora Cheques'", ;
                "cursor_4c_LeitoraTp") > 0
            IF USED("cursor_4c_LeitoraTp") AND RECCOUNT("cursor_4c_LeitoraTp") > 0
                loc_cTipo = ALLTRIM(NVL(cursor_4c_LeitoraTp.TpLeChqs, ""))
            ENDIF
        ENDIF
        IF USED("cursor_4c_LeitoraTp")
            USE IN cursor_4c_LeitoraTp
        ENDIF
        IF EMPTY(loc_cTipo)
            loc_cTipo = "T"
        ENDIF
        RETURN loc_cTipo
    ENDPROC

    *==========================================================================
    * MostrarInfoParcela - MostraObs do legado (Grade.AfterRowColChange):
    * mostra o painel da forma da parcela corrente (cheque, cartao + NSU,
    * carne/barra, observacao) com os dados de xPar
    *==========================================================================
    PROCEDURE MostrarInfoParcela(par_nColIndex)
        LOCAL loc_oPg, loc_cAlias, loc_cInfos, loc_nTrocos, loc_nCopers, loc_nOper, ;
            loc_lAprova, loc_cAdq, loc_nNsu, loc_oErro

        loc_oPg    = THIS.pgf_4c_Paginas.Page1
        loc_cAlias = THIS.this_oBusinessObject.this_cCursorParcelas

        TRY
            loc_oPg.cnt_4c_Cheque.Visible    = .F.
            loc_oPg.cnt_4c_CCreditoE.Visible = .F.
            loc_oPg.cnt_4c_CCreditoS.Visible = .F.
            loc_oPg.cnt_4c_Carne.Visible     = .F.
            loc_oPg.cnt_4c_Obs.Visible       = .F.
            loc_oPg.cnt_4c_Nsu.Visible       = .F.

            IF USED(loc_cAlias) AND !EOF(loc_cAlias) AND !BOF(loc_cAlias)
                IF SQLEXEC(gnConnHandle, "SELECT infos, aprovas, trocos, nsu, adquirente, vlrfpgs, impbols " + ;
                        "FROM SigOpFp WHERE RTRIM(fpags) = " + ;
                        EscaparSQL(ALLTRIM(NVL(EVALUATE(loc_cAlias + ".Fpags"), ""))), "cursor_4c_FpParc") > 0 ;
                        AND RECCOUNT("cursor_4c_FpParc") > 0
                    loc_cInfos  = ALLTRIM(NVL(cursor_4c_FpParc.infos, ""))
                    loc_lAprova = (NVL(cursor_4c_FpParc.aprovas, 0) = 1)
                    loc_nTrocos = NVL(cursor_4c_FpParc.trocos, 0)
                    loc_nNsu    = NVL(cursor_4c_FpParc.nsu, 0)
                    loc_nCopers = THIS.LerCampoCursor("crSigCdOpe", "COpers", 0)
                    loc_nOper   = IIF((loc_nCopers = 1 AND loc_nTrocos = 1) OR ;
                        (loc_nCopers = 2 AND loc_nTrocos <> 1), 2, 1)

                    DO CASE
                        CASE loc_cInfos == "C"
                            loc_oPg.cnt_4c_Cheque.Visible = .T.
                            loc_oPg.cnt_4c_Cheque.txt_4c_Bco.Value       = THIS.LerCampoCursor(loc_cAlias, "Bancos", "")
                            loc_oPg.cnt_4c_Cheque.txt_4c_Age.Value       = THIS.LerCampoCursor(loc_cAlias, "Agencias", "")
                            loc_oPg.cnt_4c_Cheque.txt_4c_Conta.Value     = THIS.LerCampoCursor(loc_cAlias, "Contas", "")
                            loc_oPg.cnt_4c_Cheque.txt_4c_Num.Value       = THIS.LerCampoCursor(loc_cAlias, "Numeros", "")
                            loc_oPg.cnt_4c_Cheque.txt_4c_Aprovacao.Value = THIS.LerCampoCursor(loc_cAlias, "NoCreditos", "")
                            loc_oPg.cnt_4c_Cheque.txt_4c_Aprovacao.Visible = loc_lAprova AND loc_nOper <> 2
                        CASE loc_cInfos == "T"
                            IF loc_nOper = 1
                                loc_oPg.cnt_4c_CCreditoE.Visible = .T.
                                loc_oPg.cnt_4c_CCreditoE.txt_4c_Cartao.Value = THIS.LerCampoCursor(loc_cAlias, "Cartaos", "")
                                loc_oPg.cnt_4c_CCreditoE.txt_4c_Cred.Value   = VAL(TRANSFORM(THIS.LerCampoCursor(loc_cAlias, "NoCreditos", "")))
                            ELSE
                                loc_oPg.cnt_4c_CCreditoS.Visible = .T.
                                loc_oPg.cnt_4c_CCreditoS.txt_4c_Obs.Value = THIS.LerCampoCursor(loc_cAlias, "Outros", "")
                            ENDIF
                            loc_oPg.cnt_4c_Nsu.txt_4c_Adquire.Enabled = .T.
                            IF INLIST(loc_nNsu, 1, 3)
                                loc_oPg.cnt_4c_Nsu.Visible = .T.
                                loc_oPg.cnt_4c_Nsu.txt_4c_Nsu.Value      = THIS.LerCampoCursor(loc_cAlias, "Nsu", "")
                                loc_oPg.cnt_4c_Nsu.txt_4c_Autoriza.Value = THIS.LerCampoCursor(loc_cAlias, "Autoriza", "")
                                loc_cAdq = THIS.LerCampoCursor(loc_cAlias, "Adquirente", "")
                                IF EMPTY(loc_cAdq)
                                    loc_cAdq = NVL(cursor_4c_FpParc.adquirente, "")
                                ENDIF
                                loc_oPg.cnt_4c_Nsu.txt_4c_Adquire.Value = loc_cAdq
                                IF !EMPTY(loc_cAdq)
                                    loc_oPg.cnt_4c_Nsu.txt_4c_Adquire.Enabled = .F.
                                ENDIF
                            ENDIF
                        CASE loc_cInfos == "N" OR (NVL(cursor_4c_FpParc.vlrfpgs, 0) > 0 AND ;
                                THIS.LerCampoCursor("crSigCdOpe", "OpCrs", 0) = 8)
                            loc_oPg.cnt_4c_Carne.Visible = .T.
                            loc_oPg.cnt_4c_Carne.txt_4c_Carne.Value = THIS.LerCampoCursor(loc_cAlias, "NCarnes", "")
                        CASE loc_cInfos == "O"
                            loc_oPg.cnt_4c_Obs.Visible = .T.
                            loc_oPg.cnt_4c_Obs.txt_4c_Obs.Value       = THIS.LerCampoCursor(loc_cAlias, "Outros", "")
                            loc_oPg.cnt_4c_Obs.txt_4c_Aprovacao.Value = THIS.LerCampoCursor(loc_cAlias, "NoCreditos", "")
                            loc_oPg.cnt_4c_Obs.txt_4c_Aprovacao.Visible = loc_lAprova
                        CASE loc_cInfos == "B" AND NVL(cursor_4c_FpParc.impbols, 0) = 1
                            loc_oPg.cnt_4c_Carne.Visible = .T.
                            loc_oPg.cnt_4c_Carne.txt_4c_Carne.Value = THIS.LerCampoCursor(loc_cAlias, "NCarnes", "")
                    ENDCASE
                ENDIF
                IF USED("cursor_4c_FpParc")
                    USE IN cursor_4c_FpParc
                ENDIF
                SELECT (loc_cAlias)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em MostrarInfoParcela")
        ENDTRY
    ENDPROC

    *==========================================================================
    * FiltroCondPagto - filtrocondpagto do legado: empresa, grupo empresarial,
    * formas ligadas a operacao (SigOpFpo), situacao e moeda digitada.
    * Devolve " And ..." para concatenar; sem "And" use SUBSTR(x, 6).
    *==========================================================================
    PROCEDURE FiltroCondPagto()
        LOCAL loc_cFiltro, loc_cEmps, loc_cDopes, loc_cGrupo, loc_cMoeda, loc_lInativas, loc_xInat

        loc_cEmps  = ALLTRIM(TRANSFORM(THIS.LerCampoCursor("TprMvCab", "Emps", "")))
        loc_cDopes = ALLTRIM(TRANSFORM(THIS.LerCampoCursor("TprMvCab", "Dopes", "")))
        loc_cGrupo = ALLTRIM(TRANSFORM(THIS.LerCampoCursor("crSigCdEmp", "Grupo", "")))
        loc_cMoeda = ALLTRIM(THIS.pgf_4c_Paginas.Page1.txt_4c_ModFpg.Value)

        loc_lInativas = .T.
        loc_xInat = THIS.LerCampoCursor("crSigOpCdi", "PgtoInativ", 1)
        IF VARTYPE(loc_xInat) = "N" AND loc_xInat <> 1
            loc_lInativas = .F.
        ENDIF

        loc_cFiltro = " And Emps In (" + EscaparSQL(loc_cEmps) + ", '') " + ;
            " And grupoemp In (" + EscaparSQL(loc_cGrupo) + ", '') " + ;
            " And Fpags In (Select Fpags From SigOpFpo Where Fpagss = '' And Dopes = " + ;
            EscaparSQL(loc_cDopes) + ") " + ;
            IIF(!loc_lInativas, " And Situas <> 'I' ", " ") + ;
            IIF(!EMPTY(loc_cMoeda), " And MoeFpgs = " + EscaparSQL(loc_cMoeda) + " ", " ")

        RETURN loc_cFiltro
    ENDPROC

    *==========================================================================
    * ExisteRegistroExato - Consulta o banco: o valor digitado ja eh um codigo
    * valido? (o Init do picker legado so abria a lista quando o Seek falhava)
    *==========================================================================
    PROCEDURE ExisteRegistroExato(par_cTabela, par_cCampo, par_cValor, par_cFiltro)
        LOCAL loc_lExiste, loc_cSQL, loc_nResultado

        loc_lExiste = .F.
        loc_cSQL = "SELECT COUNT(*) AS nQtd FROM " + par_cTabela + ;
            " WHERE RTRIM(" + par_cCampo + ") = " + EscaparSQL(ALLTRIM(par_cValor)) + ;
            IIF(VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro), " AND (" + par_cFiltro + ")", "")

        IF USED("cursor_4c_LkpExiste")
            USE IN cursor_4c_LkpExiste
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LkpExiste")
        IF loc_nResultado >= 0 AND USED("cursor_4c_LkpExiste")
            loc_lExiste = (NVL(cursor_4c_LkpExiste.nQtd, 0) > 0)
            USE IN cursor_4c_LkpExiste
        ENDIF

        RETURN loc_lExiste
    ENDPROC

    *==========================================================================
    * EscolherValorDistinto - fwbuscaint do legado: lista de valores de UMA
    * coluna (SELECT DISTINCT). Valor digitado ja existente resolve sem picker;
    * senao abre FormBuscaAuxiliar (Show FORA do TRY). Devolve o valor
    * escolhido ou "" quando nada foi escolhido (o chamador mantem o digitado).
    *==========================================================================
    PROCEDURE EscolherValorDistinto(par_cTabela, par_cExpr, par_cWhere, ;
            par_cValor, par_cTitulo, par_cColTitulo)
        LOCAL loc_cRet, loc_cSQL, loc_nResultado, loc_cValorU, loc_oBusca, loc_oErro, loc_lAbrir

        loc_cRet    = ""
        loc_lAbrir  = .F.
        loc_oBusca  = .NULL.
        loc_cValorU = UPPER(ALLTRIM(par_cValor))

        TRY
            IF USED("cursor_4c_LkpDistinto")
                USE IN cursor_4c_LkpDistinto
            ENDIF

            loc_cSQL = "SELECT DISTINCT " + par_cExpr + " AS Descs FROM " + par_cTabela + ;
                " WHERE " + par_cWhere + " ORDER BY Descs"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LkpDistinto")

            IF loc_nResultado >= 0 AND USED("cursor_4c_LkpDistinto") AND ;
                    RECCOUNT("cursor_4c_LkpDistinto") > 0
                SELECT cursor_4c_LkpDistinto
                LOCATE FOR UPPER(ALLTRIM(Descs)) == m.loc_cValorU
                IF FOUND()
                    loc_cRet = ALLTRIM(cursor_4c_LkpDistinto.Descs)
                ELSE
                    GO TOP
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                    IF VARTYPE(loc_oBusca) = "O"
                        loc_oBusca.this_cCursorDestino = "cursor_4c_LkpDistinto"
                        loc_oBusca.DefinirCursor("cursor_4c_LkpDistinto", "Descs", "Descs", par_cTitulo)
                        loc_oBusca.this_nColunas = 0
                        loc_oBusca.mAddColuna("Descs", "", par_cColTitulo)
                        loc_lAbrir = .T.
                    ENDIF
                ENDIF
            ELSE
                IF loc_nResultado < 0
                    MsgErro("Favor reinicializar o processo. " + CapturarErroSQL(), ;
                        "Falha na Conex" + CHR(227) + "o")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em EscolherValorDistinto")
            loc_lAbrir = .F.
        ENDTRY

        IF loc_lAbrir
            IF loc_oBusca.Mostrar()
                loc_cRet = ALLTRIM(loc_oBusca.cDescricaoSelecionada)
            ENDIF
            loc_oBusca.Release()
        ENDIF

        IF USED("cursor_4c_LkpDistinto")
            USE IN cursor_4c_LkpDistinto
        ENDIF

        RETURN loc_cRet
    ENDPROC

    *==========================================================================
    * ModFpgLostFocus / ModFpgExec - Get_modfpg.Valid: moeda (SigCdMoe.cmoes)
    *==========================================================================
    PROCEDURE ModFpgLostFocus()
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.ModFpgExec()
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROTECTED PROCEDURE ModFpgExec()
        LOCAL loc_oTxt, loc_cValor, loc_oErro

        loc_oTxt = THIS.pgf_4c_Paginas.Page1.txt_4c_ModFpg

        TRY
            loc_cValor = ALLTRIM(loc_oTxt.Value)
            IF !EMPTY(loc_cValor)
                IF !THIS.ExisteRegistroExato("SigCdMoe", "cmoes", loc_cValor, "")
                    THIS.AbrirLookupCanonico("SigCdMoe", "cmoes", "dmoes", ;
                        "Sele" + CHR(231) + CHR(227) + "o de Moeda", loc_cValor, loc_oTxt, .NULL.)
                ENDIF
            ENDIF
            THIS.this_oBusinessObject.this_cModPagto = ALLTRIM(loc_oTxt.Value)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ModFpgExec")
        ENDTRY
    ENDPROC

    *==========================================================================
    * FpgLostFocus / FpgExec - Get_fpg.Valid: condicao de pagamento (SigOpFp).
    * Lookup + travas do legado: forma ja utilizada (Situas = S), bloqueio pela
    * tabela de desconto e forma que exige CPF/CNPJ do cliente.
    *==========================================================================
    PROCEDURE FpgLostFocus()
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.FpgExec()
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROTECTED PROCEDURE FpgExec()
        LOCAL loc_oPg, loc_oBO, loc_cValor, loc_cFiltro, loc_lOk, loc_cConta, loc_cAlias, loc_oErro
        LOCAL loc_nResultado, loc_nQtd
        LOCAL ARRAY loc_aQtd[1]

        loc_oPg = THIS.pgf_4c_Paginas.Page1
        loc_oBO = THIS.this_oBusinessObject

        TRY
            loc_cValor = ALLTRIM(loc_oPg.txt_4c_Fpg.Value)

            IF !EMPTY(loc_cValor)
                loc_cFiltro = SUBSTR(THIS.FiltroCondPagto(), 6)

                IF !THIS.ExisteRegistroExato("SigOpFp", "fpags", loc_cValor, loc_cFiltro)
                    THIS.AbrirLookupCanonico("SigOpFp", "fpags", "descrs", ;
                        "Cadastro de Forma de Pagamento", loc_cValor, loc_oPg.txt_4c_Fpg, .NULL., loc_cFiltro)
                ENDIF

                loc_cValor = ALLTRIM(loc_oPg.txt_4c_Fpg.Value)
                IF !EMPTY(loc_cValor) AND loc_oBO.CarregarPorCodigo(loc_cValor) AND ;
                        USED("cursor_4c_FormaAtual")
                    loc_lOk = .T.

                    *-- Forma ja utilizada nesta operacao (xPar + Situas = S)
                    loc_cAlias = loc_oBO.this_cCursorParcelas
                    IF USED(loc_cAlias)
                        loc_nQtd = 0
                        loc_cValor = UPPER(loc_cValor)
                        SELECT COUNT(*) FROM (loc_cAlias) ;
                            WHERE UPPER(ALLTRIM(Fpags)) == m.loc_cValor ;
                            INTO ARRAY loc_aQtd
                        IF _TALLY > 0
                            loc_nQtd = loc_aQtd[1]
                        ENDIF
                        IF loc_nQtd > 0 AND ;
                                UPPER(ALLTRIM(NVL(cursor_4c_FormaAtual.situas, ""))) == "S"
                            MsgAviso("Forma de Pagamento j" + CHR(225) + " Utilizada !!", "ERRO")
                            loc_lOk = .F.
                        ENDIF
                    ENDIF

                    *-- Bloqueio pela tabela de desconto aplicada
                    IF loc_lOk AND NVL(cursor_4c_FormaAtual.blqtabds, 0) = 1 AND ;
                            loc_oBO.this_lAplicouTabd
                        MsgErro("Condi" + CHR(231) + CHR(227) + "o de Pagamento Bloqueada pela " + ;
                            "Tabela de Desconto Aplicada!!!", "Condi" + CHR(231) + CHR(227) + "o")
                        loc_lOk = .F.
                    ENDIF

                    *-- Forma que exige CPF/CNPJ (so operacao de saida confere a conta destino)
                    IF loc_lOk AND NVL(cursor_4c_FormaAtual.chkcpf, 0) = 1
                        loc_cConta = ""
                        IF INLIST(THIS.LerCampoCursor("crSigCdOpe", "opers", 0), 2, 3)
                            loc_cConta = ALLTRIM(TRANSFORM(THIS.LerCampoCursor("TprMvCab", "ContaDs", "")))
                        ENDIF

                        IF !EMPTY(loc_cConta)
                            IF USED("cursor_4c_CpfCli")
                                USE IN cursor_4c_CpfCli
                            ENDIF
                            loc_nResultado = SQLEXEC(gnConnHandle, ;
                                "SELECT cpfs FROM SigCdCli WHERE RTRIM(iclis) = " + EscaparSQL(loc_cConta), ;
                                "cursor_4c_CpfCli")
                            IF loc_nResultado >= 0 AND USED("cursor_4c_CpfCli")
                                IF EMPTY(CHRTRAN(NVL(cursor_4c_CpfCli.cpfs, ""), ".-/", ""))
                                    MsgAviso("Forma de Pagamento n" + CHR(227) + "o pode ser Utilizada. " + ;
                                        "Cliente sem CPF/CNPJ !!", "ERRO")
                                    loc_lOk = .F.
                                ENDIF
                                USE IN cursor_4c_CpfCli
                            ENDIF
                        ENDIF
                    ENDIF

                    IF loc_lOk
                        loc_oPg.txt_4c_NPar.Value = NVL(cursor_4c_FormaAtual.fparcs, 0)
                        loc_oBO.this_lDigPar = EMPTY(NVL(cursor_4c_FormaAtual.fparcs, 0))
                        loc_oBO.this_cFpagDigitada = ALLTRIM(loc_oPg.txt_4c_Fpg.Value)
                    ELSE
                        loc_oPg.txt_4c_Fpg.Value = ""
                        loc_oBO.this_cFpagDigitada = ""
                    ENDIF
                ENDIF
            ELSE
                loc_oBO.this_cFpagDigitada = ""
            ENDIF

            THIS.HabilitarCamposDados()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em FpgExec")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnMascPgtoClick - btnMascPgto.Click: abre o painel da mascara sobre tudo
    *==========================================================================
    PROCEDURE BtnMascPgtoClick()
        LOCAL loc_oFundo, loc_oErro

        TRY
            loc_oFundo = THIS.pgf_4c_Paginas.Page1.cnt_4c_Fundo
            loc_oFundo.Visible = .T.
            loc_oFundo.ZOrder(0)
            loc_oFundo.cnt_4c_MascPgto.Visible = .T.
            THIS.AjustarCamposMascara(.F., .F.)
            THIS.pgf_4c_Paginas.Page1.chk_4c_MascPgto.Value = 0
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BtnMascPgtoClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * AjustarCamposMascara - Forma e seu rotulo (par_lForma); adquirente,
    * bandeira, parcelas e rotulos (par_lCartao, so modalidade CARTAO)
    *==========================================================================
    PROCEDURE AjustarCamposMascara(par_lForma, par_lCartao)
        LOCAL loc_oMasc

        loc_oMasc = THIS.pgf_4c_Paginas.Page1.cnt_4c_Fundo.cnt_4c_MascPgto

        loc_oMasc.txt_4c_Formas.Visible     = par_lForma
        loc_oMasc.lbl_4c_Forma.Visible      = par_lForma
        loc_oMasc.txt_4c_Adquirente.Visible = par_lCartao
        loc_oMasc.lbl_4c_Adquirente.Visible = par_lCartao
        loc_oMasc.txt_4c_Bandeira.Visible   = par_lCartao
        loc_oMasc.lbl_4c_Bandeira.Visible   = par_lCartao
        loc_oMasc.txt_4c_Parcela.Visible    = par_lCartao
        loc_oMasc.lbl_4c_Parcelas.Visible   = par_lCartao
    ENDPROC

    *==========================================================================
    * FiltroMascara - Filtros acumulados dos campos da mascara (" And col = x")
    * par_nAte: 1 = modalidade; 2 = + forma; 3 = + adquirente
    *==========================================================================
    PROCEDURE FiltroMascara(par_nAte)
        LOCAL loc_oMasc, loc_cFiltro

        loc_oMasc = THIS.pgf_4c_Paginas.Page1.cnt_4c_Fundo.cnt_4c_MascPgto
        loc_cFiltro = ""

        IF par_nAte >= 1 AND !EMPTY(loc_oMasc.txt_4c_Modalidade.Value)
            loc_cFiltro = loc_cFiltro + " And ModPagto = " + ;
                EscaparSQL(ALLTRIM(loc_oMasc.txt_4c_Modalidade.Value)) + " "
        ENDIF
        IF par_nAte >= 2 AND !EMPTY(loc_oMasc.txt_4c_Formas.Value)
            loc_cFiltro = loc_cFiltro + " And Formas = " + ;
                EscaparSQL(ALLTRIM(loc_oMasc.txt_4c_Formas.Value)) + " "
        ENDIF
        IF par_nAte >= 3 AND !EMPTY(loc_oMasc.txt_4c_Adquirente.Value)
            loc_cFiltro = loc_cFiltro + " And Adquirente = " + ;
                EscaparSQL(ALLTRIM(loc_oMasc.txt_4c_Adquirente.Value)) + " "
        ENDIF

        RETURN loc_cFiltro
    ENDPROC

    *==========================================================================
    * ModalidadeInteractiveChange - limpa os campos que dependem da modalidade
    *==========================================================================
    PROCEDURE ModalidadeInteractiveChange()
        LOCAL loc_oMasc

        loc_oMasc = THIS.pgf_4c_Paginas.Page1.cnt_4c_Fundo.cnt_4c_MascPgto
        loc_oMasc.txt_4c_Formas.Value     = ""
        loc_oMasc.txt_4c_Adquirente.Value = ""
        loc_oMasc.txt_4c_Bandeira.Value   = ""
        loc_oMasc.txt_4c_Parcela.Value    = 0
    ENDPROC

    *==========================================================================
    * ModalidadeLostFocus / ModalidadeExec - getModalidade.Valid
    *==========================================================================
    PROCEDURE ModalidadeLostFocus()
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.ModalidadeExec()
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROTECTED PROCEDURE ModalidadeExec()
        LOCAL loc_oMasc, loc_cRet, loc_lCartao, loc_cValor, loc_oErro

        loc_oMasc = THIS.pgf_4c_Paginas.Page1.cnt_4c_Fundo.cnt_4c_MascPgto

        TRY
            loc_cValor = ALLTRIM(loc_oMasc.txt_4c_Modalidade.Value)
            IF !EMPTY(loc_cValor)
                loc_cRet = THIS.EscolherValorDistinto("SigOpFp", "UPPER(RTRIM(modpagto))", ;
                    "RTRIM(modpagto) <> ''" + THIS.FiltroCondPagto(), loc_cValor, ;
                    "Sele" + CHR(231) + CHR(227) + "o", "Descri" + CHR(231) + CHR(227) + "o")
                IF !EMPTY(loc_cRet)
                    loc_oMasc.txt_4c_Modalidade.Value = loc_cRet
                ENDIF

                loc_cValor  = UPPER(ALLTRIM(loc_oMasc.txt_4c_Modalidade.Value))
                loc_lCartao = (loc_cValor == "CART" + CHR(195) + "O" OR loc_cValor == "CARTAO")
                THIS.AjustarCamposMascara(.T., loc_lCartao)
            ELSE
                loc_oMasc.txt_4c_Modalidade.Value = ""
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ModalidadeExec")
        ENDTRY
    ENDPROC

    *==========================================================================
    * FormasLostFocus / FormasExec - getFormas.Valid (SigOpFp.formas)
    *==========================================================================
    PROCEDURE FormasLostFocus()
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.FormasExec()
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROTECTED PROCEDURE FormasExec()
        LOCAL loc_oTxt, loc_cRet, loc_oErro

        loc_oTxt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Fundo.cnt_4c_MascPgto.txt_4c_Formas

        TRY
            IF !EMPTY(loc_oTxt.Value)
                loc_cRet = THIS.EscolherValorDistinto("SigOpFp", "RTRIM(Formas)", ;
                    "0=0" + THIS.FiltroMascara(1) + THIS.FiltroCondPagto(), ALLTRIM(loc_oTxt.Value), ;
                    "Sele" + CHR(231) + CHR(227) + "o", "Formas")
                IF !EMPTY(loc_cRet)
                    loc_oTxt.Value = loc_cRet
                ENDIF
            ELSE
                loc_oTxt.Value = ""
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em FormasExec")
        ENDTRY
    ENDPROC

    *==========================================================================
    * AdquirenteMascLostFocus / AdquirenteMascExec - getAdquirente.Valid
    *==========================================================================
    PROCEDURE AdquirenteMascLostFocus()
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AdquirenteMascExec()
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROTECTED PROCEDURE AdquirenteMascExec()
        LOCAL loc_oTxt, loc_cRet, loc_oErro

        loc_oTxt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Fundo.cnt_4c_MascPgto.txt_4c_Adquirente

        TRY
            IF !EMPTY(loc_oTxt.Value)
                loc_cRet = THIS.EscolherValorDistinto("SigOpFp", "RTRIM(adquirente)", ;
                    "0=0" + THIS.FiltroMascara(2) + THIS.FiltroCondPagto(), ALLTRIM(loc_oTxt.Value), ;
                    "Sele" + CHR(231) + CHR(227) + "o", "Descri" + CHR(231) + CHR(227) + "o")
                IF !EMPTY(loc_cRet)
                    loc_oTxt.Value = loc_cRet
                ENDIF
            ELSE
                loc_oTxt.Value = ""
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em AdquirenteMascExec")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BandeiraLostFocus / BandeiraExec - getbandeira.Valid (somente nao inativas)
    *==========================================================================
    PROCEDURE BandeiraLostFocus()
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.BandeiraExec()
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROTECTED PROCEDURE BandeiraExec()
        LOCAL loc_oTxt, loc_cRet, loc_oErro

        loc_oTxt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Fundo.cnt_4c_MascPgto.txt_4c_Bandeira

        TRY
            IF !EMPTY(loc_oTxt.Value)
                loc_cRet = THIS.EscolherValorDistinto("SigOpFp", "RTRIM(bandeira)", ;
                    "0=0 And Situas <> 'I'" + THIS.FiltroMascara(3) + THIS.FiltroCondPagto(), ;
                    ALLTRIM(loc_oTxt.Value), "Sele" + CHR(231) + CHR(227) + "o", "Bandeira")
                IF !EMPTY(loc_cRet)
                    loc_oTxt.Value = loc_cRet
                ENDIF
            ELSE
                loc_oTxt.Value = ""
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BandeiraExec")
        ENDTRY
    ENDPROC

    *==========================================================================
    * AdquireLostFocus / AdquireExec - cntnsu.get_adquire.Valid: adquirente do
    * TEF (SigCdCad ADQUIRENTE) e replica para as parcelas da mesma forma
    *==========================================================================
    PROCEDURE AdquireLostFocus()
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.AdquireExec()
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROTECTED PROCEDURE AdquireExec()
        LOCAL loc_oTxt, loc_cRet, loc_oErro

        loc_oTxt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Nsu.txt_4c_Adquire

        TRY
            IF !EMPTY(loc_oTxt.Value)
                loc_cRet = THIS.EscolherValorDistinto("SigCdCad", "RTRIM(descads)", ;
                    "tipocads = 'ADQUIRENTE'", ALLTRIM(loc_oTxt.Value), ;
                    "Sele" + CHR(231) + CHR(227) + "o", "Descri" + CHR(231) + CHR(227) + "o")
                IF !EMPTY(loc_cRet)
                    loc_oTxt.Value = loc_cRet
                ENDIF
            ELSE
                loc_oTxt.Value = ""
            ENDIF

            THIS.this_oBusinessObject.this_cAdquirente = ALLTRIM(loc_oTxt.Value)
            THIS.ReplicarAdquirenteParcelas(ALLTRIM(loc_oTxt.Value))
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em AdquireExec")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ReplicarAdquirenteParcelas - INSERIR: da 1a parcela da forma ate a ultima
    * (parcs/tparcs); ALTERAR: todas as linhas do mesmo cnidtefs
    *==========================================================================
    PROCEDURE ReplicarAdquirenteParcelas(par_cValor)
        LOCAL loc_cAlias, loc_cOp, loc_nReg, loc_nId, loc_nIni, loc_nFin

        loc_cAlias = THIS.this_oBusinessObject.this_cCursorParcelas
        loc_cOp    = THIS.this_oBusinessObject.this_cOpEscolha

        IF USED(loc_cAlias)
            IF RECCOUNT(loc_cAlias) > 0
                SELECT (loc_cAlias)
                IF !EOF()
                    loc_nReg = RECNO()
                    loc_nId  = NVL(cnidtefs, 0)

                    IF loc_cOp == "INSERIR"
                        DO WHILE NVL(Parcs, 0) > 1 AND !BOF()
                            SKIP -1
                        ENDDO
                        loc_nIni = RECNO()
                        loc_nFin = loc_nIni + NVL(TParcs, 1) - 1
                        REPLACE ALL Adquirente WITH par_cValor ;
                            FOR RECNO() >= loc_nIni AND RECNO() <= loc_nFin IN (loc_cAlias)
                    ENDIF

                    IF loc_cOp == "ALTERAR"
                        REPLACE ALL Adquirente WITH par_cValor FOR NVL(cnidtefs, 0) = loc_nId IN (loc_cAlias)
                    ENDIF

                    GO (loc_nReg) IN (loc_cAlias)
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * ChamarBuscaFormas - Reune os dados da operacao (cursores do pai) e chama
    * BuscarFormasPagamento do BO (mgetcssigfpag do legado)
    *==========================================================================
    PROCEDURE ChamarBuscaFormas(par_lMascara)
        LOCAL loc_cEmps, loc_cGrupo, loc_cDopes, loc_cTabDs, loc_cFpagOpCrs, loc_nCopers
        LOCAL loc_nCaixas, loc_nOpcSnas, loc_nInativ, loc_cItensDesc

        loc_cEmps      = ALLTRIM(TRANSFORM(THIS.LerCampoCursor("TprMvCab", "Emps", "")))
        loc_cGrupo     = ALLTRIM(TRANSFORM(THIS.LerCampoCursor("crSigCdEmp", "Grupo", "")))
        loc_cDopes     = ALLTRIM(TRANSFORM(THIS.LerCampoCursor("TprMvCab", "Dopes", "")))
        loc_cTabDs     = ALLTRIM(TRANSFORM(THIS.LerCampoCursor("TprMvCab", "TabDs", "")))
        loc_cFpagOpCrs = ALLTRIM(TRANSFORM(THIS.LerCampoCursor("crSigCdOpe", "FpagOpCrs", "")))
        loc_nCopers    = THIS.LerCampoCursor("crSigCdOpe", "Copers", 0)
        loc_nCaixas    = THIS.LerCampoCursor("crSigCdOpe", "Caixas", 0)
        loc_nOpcSnas   = THIS.LerCampoCursor("crSigOpCdd", "OpcSnas", 0)
        loc_nInativ    = THIS.LerCampoCursor("crSigOpCdi", "PgtoInativ", -1)
        loc_cItensDesc = IIF(USED("crSigMvItd"), "crSigMvItd", "")

        RETURN THIS.this_oBusinessObject.BuscarFormasPagamento(par_lMascara, loc_cEmps, ;
            loc_cGrupo, loc_cDopes, loc_cTabDs, loc_cFpagOpCrs, loc_nCopers, loc_nCaixas, ;
            loc_nOpcSnas, loc_nInativ, loc_cItensDesc)
    ENDPROC

    *==========================================================================
    * BtnProcessarMascaraClick - cntMascPgto.Processar.Click: aplica a mascara,
    * resolve a condicao (1 resultado entra direto; varios abrem o picker) e
    * fecha o painel. Show do picker fica FORA do TRY.
    *==========================================================================
    PROCEDURE BtnProcessarMascaraClick()
        LOCAL loc_oPg, loc_oMasc, loc_oBO, loc_cForma, loc_nQtd, loc_oBusca, loc_lEscolheu
        LOCAL loc_nParcela, loc_cAliasForma, loc_oErro

        loc_oPg    = THIS.pgf_4c_Paginas.Page1
        loc_oMasc  = loc_oPg.cnt_4c_Fundo.cnt_4c_MascPgto
        loc_oBO    = THIS.this_oBusinessObject
        loc_cForma = ""
        loc_nQtd   = 0
        loc_oBusca = .NULL.
        loc_lEscolheu = .F.
        loc_nParcela  = NVL(loc_oMasc.txt_4c_Parcela.Value, 0)
        loc_cAliasForma = loc_oBO.this_cCursorFormas

        TRY
            loc_oBO.this_cMascModalidade = ALLTRIM(loc_oMasc.txt_4c_Modalidade.Value)
            loc_oBO.this_cMascFormas     = ALLTRIM(loc_oMasc.txt_4c_Formas.Value)
            loc_oBO.this_cMascAdquirente = ALLTRIM(loc_oMasc.txt_4c_Adquirente.Value)
            loc_oBO.this_cMascBandeira   = ALLTRIM(loc_oMasc.txt_4c_Bandeira.Value)
            loc_oBO.this_nMascParcela    = loc_nParcela
            loc_oBO.this_cMascGrupo      = ALLTRIM(loc_oMasc.txt_4c_Grupo.Value)

            IF THIS.ChamarBuscaFormas(.T.) AND USED(loc_cAliasForma)
                loc_nQtd = RECCOUNT(loc_cAliasForma)

                IF loc_nQtd = 1
                    SELECT (loc_cAliasForma)
                    GO TOP
                    loc_cForma = ALLTRIM(fpags)
                ENDIF

                IF loc_nQtd > 1
                    IF USED("cursor_4c_LkpFormas")
                        USE IN cursor_4c_LkpFormas
                    ENDIF
                    SELECT fpags AS Cods, descrs AS Descs, moefpgs, fparcs, bandeira ;
                        FROM (loc_cAliasForma) INTO CURSOR cursor_4c_LkpFormas READWRITE
                    SELECT cursor_4c_LkpFormas
                    GO TOP

                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                    IF VARTYPE(loc_oBusca) = "O"
                        loc_oBusca.this_cCursorDestino = "cursor_4c_LkpFormas"
                        loc_oBusca.DefinirCursor("cursor_4c_LkpFormas", "Cods", "Descs", ;
                            "Cadastro de Forma de Pagamento")
                        loc_oBusca.this_nColunas = 0
                        loc_oBusca.mAddColuna("Cods", "", "C" + CHR(243) + "digo")
                        loc_oBusca.mAddColuna("Descs", "", "Descri" + CHR(231) + CHR(227) + "o")
                        loc_oBusca.mAddColuna("moefpgs", "XXXXX", "Moeda")
                        loc_oBusca.mAddColuna("fparcs", "99", " #")
                        loc_oBusca.mAddColuna("bandeira", "", "Bandeira")
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BtnProcessarMascaraClick")
            loc_oBusca = .NULL.
        ENDTRY

        IF VARTYPE(loc_oBusca) = "O"
            IF loc_oBusca.Mostrar()
                loc_cForma = ALLTRIM(loc_oBusca.cCodigoSelecionado)
            ENDIF
            loc_oBusca.Release()
        ENDIF

        IF USED("cursor_4c_LkpFormas")
            USE IN cursor_4c_LkpFormas
        ENDIF

        *-- Fecha o painel e limpa a mascara (legado: sempre ao final)
        loc_oPg.cnt_4c_Fundo.cnt_4c_MascPgto.Visible = .F.
        loc_oPg.cnt_4c_Fundo.Visible = .F.
        THIS.AjustarCamposMascara(.F., .F.)

        loc_oMasc.txt_4c_Formas.Value     = ""
        loc_oMasc.txt_4c_Adquirente.Value = ""
        loc_oMasc.txt_4c_Bandeira.Value   = ""
        loc_oMasc.txt_4c_Parcela.Value    = 0

        IF !EMPTY(loc_cForma)
            loc_oPg.txt_4c_Fpg.Value = loc_cForma
            THIS.FpgLostFocus()
            IF !EMPTY(loc_nParcela) AND !EMPTY(loc_oPg.txt_4c_Fpg.Value)
                loc_oPg.txt_4c_NPar.Value = loc_nParcela
            ENDIF
            IF loc_oPg.txt_4c_NPar.Enabled
                loc_oPg.txt_4c_NPar.SetFocus()
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnRetornarMascaraClick - cntMascPgto.Retornar.Click: fecha o painel
    *==========================================================================
    PROCEDURE BtnRetornarMascaraClick()
        THIS.pgf_4c_Paginas.Page1.cnt_4c_Fundo.cnt_4c_MascPgto.Visible = .F.
        THIS.pgf_4c_Paginas.Page1.cnt_4c_Fundo.Visible = .F.
    ENDPROC

    *==========================================================================
    * AlternarPagina - Troca a pagina ativa (1 = Condicoes, 2 = Dados)
    *==========================================================================
    PROCEDURE AlternarPagina(par_nPagina)
        THIS.pgf_4c_Paginas.ActivePage = par_nPagina
        IF par_nPagina = 1
            THIS.AtualizarGrade()
            THIS.AjustarBotoesPorModo()
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnExcluirCondicaoClick - Apaga.Click do legado (PagtoInv no BO): so em
    * INSERIR/ALTERAR; sem parcela selecionada avisa "Nada a Fazer"
    *==========================================================================
    PROCEDURE BtnExcluirCondicaoClick()
        LOCAL loc_oBO, loc_cAlias, loc_dBase, loc_lTemParcela, loc_oErro

        loc_oBO    = THIS.this_oBusinessObject
        loc_cAlias = loc_oBO.this_cCursorParcelas

        TRY
            IF INLIST(loc_oBO.this_cOpEscolha, "INSERIR", "ALTERAR")
                loc_lTemParcela = .F.
                IF USED(loc_cAlias)
                    SELECT (loc_cAlias)
                    loc_lTemParcela = !EOF() AND !BOF()
                ENDIF

                IF !loc_lTemParcela
                    MsgAviso("Nenhuma Condi" + CHR(231) + CHR(227) + "o de Pagamento Selecionada " + ;
                        "para Apagar ... ", "Nada a Fazer")
                ELSE
                    loc_dBase = DATE()
                    IF USED("TprMvCab")
                        loc_dBase = ConverterParaData(TprMvCab.Datas)
                    ENDIF

                    IF loc_oBO.RemoverParcela(loc_dBase)
                        THIS.AtualizarGrade()
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BtnExcluirCondicaoClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnRetornaBonusClick - btnRetCash.Click: pai.OpenCash(TprMvCab.Contads, .T.)
    *==========================================================================
    PROCEDURE BtnRetornaBonusClick()
        LOCAL loc_oBO, loc_nAreaAnt, loc_oErro

        loc_oBO      = THIS.this_oBusinessObject
        loc_nAreaAnt = SELECT()

        TRY
            IF INLIST(loc_oBO.this_cOpEscolha, "INSERIR", "ALTERAR", "CONSULTAR") AND ;
                    VARTYPE(THIS.this_oFormPai) = "O" AND USED("TprMvCab")
                IF PEMSTATUS(THIS.this_oFormPai, "OpenCash", 5)
                    THIS.this_oFormPai.OpenCash(TprMvCab.Contads, .T.)
                    IF loc_oBO.this_lBlqPossuiBonus
                        loc_oBO.this_nValUtilizaBonus = 0
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BtnRetornaBonusClick")
        ENDTRY

        IF USED(ALIAS(loc_nAreaAnt))
            SELECT (loc_nAreaAnt)
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnTotalProdutosClick - totite.Click: desabilita esta tela e abre
    * SigOpTot (modal) com o form e a DataSession. Show() fica FORA do TRY.
    *==========================================================================
    PROCEDURE BtnTotalProdutosClick()
        LOCAL loc_oTotais, loc_oErro

        loc_oTotais = .NULL.
        THIS.Enabled = .F.

        TRY
            loc_oTotais = CREATEOBJECT("FormSigOpTot", THIS, THIS.DataSessionID)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao abrir Total dos Produtos")
            loc_oTotais = .NULL.
        ENDTRY

        IF VARTYPE(loc_oTotais) = "O"
            loc_oTotais.Show()
        ENDIF

        THIS.Enabled = .T.
    ENDPROC

    *==========================================================================
    * BtnEncerrarClick - Cancela.Click: VerifTef(pai), reabilita o pai e fecha
    *==========================================================================
    PROCEDURE BtnEncerrarClick()
        LOCAL loc_oErro

        IF !THIS.this_lFechando
            THIS.this_lFechando = .T.

            TRY
                IF VARTYPE(THIS.this_oFormPai) = "O"
                    VerifTef(THIS.this_oFormPai)
                    THIS.this_oFormPai.Enabled = .T.
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em BtnEncerrarClick")
            ENDTRY

            THIS.Release()
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnIncluirClick - Modo INSERIR (pForm.pcEscolha = 'INSERIR')
    * Legado: a tela nao tem botao proprio; o modo vem do form de movimento
    * (Op_Escolha). Os quatro handlers de modo passam pelo mesmo funil
    * AplicarModoOperacao, que reaplica habilitacao de campos e botoes.
    *==========================================================================
    PROCEDURE BtnIncluirClick()
        LOCAL loc_lOk
        loc_lOk = THIS.AplicarModoOperacao("INSERIR")
        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * BtnAlterarClick - Modo ALTERAR (pForm.pcEscolha = 'ALTERAR')
    *==========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_lOk
        loc_lOk = THIS.AplicarModoOperacao("ALTERAR")
        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * BtnVisualizarClick - Modo CONSULTAR (pForm.pcEscolha = 'CONSULTAR'):
    * so leitura; bonus continua consultavel (InList INSERIR/ALTERAR/CONSULTAR)
    *==========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_lOk
        loc_lOk = THIS.AplicarModoOperacao("CONSULTAR")
        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * BtnExcluirClick - Modo EXCLUIR (pForm.pcEscolha = 'EXCLUIR'): o legado
    * apresenta as parcelas somente leitura; quem exclui o movimento eh o pai
    *==========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_lOk
        loc_lOk = THIS.AplicarModoOperacao("EXCLUIR")
        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * AplicarModoOperacao - Funil dos quatro modos. Grava o modo no BO e no
    * form, habilita/desabilita campos e botoes conforme o legado:
    *   Apaga.Enabled = InList(Op_Escolha, INSERIR, ALTERAR) And ParAutos <> 5
    *   Get_Fpg/Get_ModFpg.When: InList(...) And ParAutos <> 5
    *   subns = 6: Get_Fpg, Apaga e Grade desabilitados (Init legado)
    * PUBLIC (chamado de fora do form, regra #51/#3).
    *==========================================================================
    PROCEDURE AplicarModoOperacao(par_cModo)
        LOCAL loc_lSucesso, loc_cModo, loc_lEdita, loc_nParAutos, loc_nSubns, ;
            loc_oPg, loc_oErro

        loc_lSucesso = .F.
        loc_cModo    = ""
        IF VARTYPE(par_cModo) = "C"
            loc_cModo = ALLTRIM(UPPER(par_cModo))
        ENDIF

        IF INLIST(loc_cModo, "INSERIR", "ALTERAR", "CONSULTAR", "EXCLUIR") AND ;
                VARTYPE(THIS.this_oBusinessObject) = "O"
            TRY
                THIS.this_oBusinessObject.this_cOpEscolha = loc_cModo
                THIS.this_cModoAtual = loc_cModo

                loc_lEdita    = INLIST(loc_cModo, "INSERIR", "ALTERAR")
                loc_nParAutos = THIS.LerCampoCursor("crSigCdOpe", "ParAutos", 0)
                loc_nSubns    = THIS.LerCampoCursor("crSigCdOpe", "subns", 0)
                loc_oPg       = THIS.pgf_4c_Paginas.Page1

                *-- Campos da linha de digitacao (modo INSERIR/ALTERAR)
                THIS.HabilitarCamposDados()

                *-- ParAutos = 5: forma e moeda vem prontas, nao digita
                IF loc_nParAutos = 5
                    loc_oPg.txt_4c_Fpg.Enabled    = .F.
                    loc_oPg.txt_4c_ModFpg.Enabled = .F.
                ENDIF

                *-- Excluir Condicao (Apaga.Enabled do Init legado)
                THIS.cnt_4c_Botoes.cmd_4c_ExcluirCondicao.Enabled = ;
                    (loc_lEdita AND loc_nParAutos <> 5 AND loc_nSubns <> 6)

                *-- subns = 6: Get_Fpg e Grade desabilitados
                IF loc_nSubns = 6
                    loc_oPg.txt_4c_Fpg.Enabled = .F.
                    loc_oPg.grd_4c_Dados.Enabled = .F.
                ELSE
                    loc_oPg.grd_4c_Dados.Enabled = .T.
                ENDIF

                *-- Retorna Bonus: INSERIR/ALTERAR/CONSULTAR
                THIS.cnt_4c_Botoes.cmd_4c_RetornaBonus.Enabled = ;
                    INLIST(loc_cModo, "INSERIR", "ALTERAR", "CONSULTAR")

                *-- Confirmar fica habilitado em todos os modos (Ok.Click so
                *-- recalcula nos modos de edicao e fecha a tela nos demais)
                THIS.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = .T.

                THIS.AtualizarGrade()
                loc_lSucesso = .T.
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em AplicarModoOperacao")
            ENDTRY
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BtnConfirmarClick - Ok.Click do legado. Em INSERIR/ALTERAR valida as
    * parcelas, recalcula os totais da operacao no form pai e fecha a tela;
    * nos demais modos so fecha (ThisForm.Return).
    *==========================================================================
    PROCEDURE BtnConfirmarClick()
        LOCAL loc_lOk, loc_lEdita, loc_oBO

        loc_oBO    = THIS.this_oBusinessObject
        loc_lEdita = INLIST(loc_oBO.this_cOpEscolha, "INSERIR", "ALTERAR")
        loc_lOk    = .T.

        IF loc_lEdita
            loc_lOk = THIS.ValidarConfirmacao()
            IF loc_lOk
                loc_lOk = THIS.FinalizarCalculosOperacao()
            ENDIF
        ENDIF

        IF loc_lOk
            THIS.FecharTela()
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * FecharTela - ThisForm.Return: reabilita o form pai e libera esta tela
    *==========================================================================
    PROCEDURE FecharTela()
        IF !THIS.this_lFechando
            THIS.this_lFechando = .T.
            IF VARTYPE(THIS.this_oFormPai) = "O"
                THIS.this_oFormPai.Enabled = .T.
            ENDIF
            THIS.Release()
        ENDIF
    ENDPROC

    *==========================================================================
    * FocarControle - SetFocus por caminho, so se o controle existir/habilitado
    *==========================================================================
    PROCEDURE FocarControle(par_cCaminho)
        LOCAL loc_oCtl
        loc_oCtl = .NULL.
        IF TYPE("THIS." + par_cCaminho) = "O"
            loc_oCtl = EVALUATE("THIS." + par_cCaminho)
            IF VARTYPE(loc_oCtl) = "O"
                IF loc_oCtl.Enabled
                    loc_oCtl.SetFocus()
                ENDIF
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * BloqueioDescontoSituacao - Devolve a mensagem de bloqueio quando a
    * situacao (SigCdCst.blqdescs = 1) da conta nao permite desconto; "" se livre
    *==========================================================================
    PROCEDURE BloqueioDescontoSituacao(par_cConta)
        LOCAL loc_cMsg, loc_cSitua, loc_nRes, loc_oErro
        loc_cMsg = ""

        TRY
            IF !EMPTY(par_cConta)
                IF USED("cursor_4c_SitCli")
                    USE IN cursor_4c_SitCli
                ENDIF
                loc_nRes = SQLEXEC(gnConnHandle, ;
                    "SELECT situas FROM SigCdCli WHERE RTRIM(iclis) = " + ;
                    EscaparSQL(ALLTRIM(par_cConta)), "cursor_4c_SitCli")

                IF loc_nRes >= 0 AND USED("cursor_4c_SitCli")
                    IF RECCOUNT("cursor_4c_SitCli") > 0
                        loc_cSitua = ALLTRIM(NVL(cursor_4c_SitCli.situas, ""))
                        IF USED("cursor_4c_SitCst")
                            USE IN cursor_4c_SitCst
                        ENDIF
                        loc_nRes = SQLEXEC(gnConnHandle, ;
                            "SELECT descrs, blqdescs FROM SigCdCst WHERE RTRIM(codigos) = " + ;
                            EscaparSQL(loc_cSitua), "cursor_4c_SitCst")
                        IF loc_nRes >= 0 AND USED("cursor_4c_SitCst")
                            IF RECCOUNT("cursor_4c_SitCst") > 0 AND ;
                                    NVL(cursor_4c_SitCst.blqdescs, 0) = 1
                                loc_cMsg = loc_cSitua + " - " + ALLTRIM(NVL(cursor_4c_SitCst.descrs, "")) + ;
                                    CHR(13) + " Desconto Bloqueado Pela Situa" + CHR(231) + CHR(227) + ;
                                    "o a Conta"
                            ENDIF
                            USE IN cursor_4c_SitCst
                        ENDIF
                    ENDIF
                    USE IN cursor_4c_SitCli
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BloqueioDescontoSituacao")
            loc_cMsg = ""
        ENDTRY

        RETURN loc_cMsg
    ENDPROC

    *==========================================================================
    * ValidarConfirmacao - Validacoes do Ok.Click legado (INSERIR/ALTERAR).
    * Devolve .F. ao primeiro problema, ja avisado ao usuario e com foco.
    *==========================================================================
    PROCEDURE ValidarConfirmacao()
        LOCAL loc_lOk, loc_oBO, loc_cAlias, loc_cMsg, loc_nObrigs, loc_nTotSim, loc_nTotNao
        LOCAL loc_cFpag, loc_nValor, loc_nMaxSim, loc_nMaxNao, loc_cTpFat, loc_oErro

        loc_lOk     = .T.
        loc_oBO     = THIS.this_oBusinessObject
        loc_cAlias  = loc_oBO.this_cCursorParcelas
        loc_nObrigs = 0
        loc_nTotSim = 0
        loc_nTotNao = 0
        loc_cMsg    = ""

        TRY
            *-- Desconto bloqueado pela situacao da conta (destino, depois origem)
            IF THIS.LerCampoCursor("TprMvCab", "ValVars", 0) < 0
                loc_cMsg = THIS.BloqueioDescontoSituacao( ;
                    ALLTRIM(TRANSFORM(THIS.LerCampoCursor("TprMvCab", "ContaDs", ""))))
                IF EMPTY(loc_cMsg)
                    loc_cMsg = THIS.BloqueioDescontoSituacao( ;
                        ALLTRIM(TRANSFORM(THIS.LerCampoCursor("TprMvCab", "ContaOs", ""))))
                ENDIF
                IF !EMPTY(loc_cMsg)
                    MsgAviso(loc_cMsg, "Situa" + CHR(231) + CHR(227) + "o")
                    loc_lOk = .F.
                ENDIF
            ENDIF

            *-- Cheque lancado em duplicidade
            IF loc_lOk AND USED(loc_cAlias)
                IF USED("csVerChq")
                    USE IN csVerChq
                ENDIF
                SELECT NVL(Bancos, "") + NVL(Agencias, "") + NVL(Contas, "") + NVL(Numeros, "") AS Cheque, ;
                    COUNT(1) AS nTotal ;
                    FROM (loc_cAlias) ;
                    WHERE !EMPTY(NVL(Bancos, "") + NVL(Agencias, "") + NVL(Contas, "") + NVL(Numeros, "")) ;
                    GROUP BY 1 ;
                    INTO CURSOR csVerChq
                SELECT csVerChq
                LOCATE FOR nTotal > 1
                IF FOUND()
                    MsgErro("Existem Cheques Lan" + CHR(231) + "ados em Duplicidade Nessa " + ;
                        "Movimenta" + CHR(231) + CHR(227) + "o", "Verifique")
                    loc_lOk = .F.
                ENDIF
                USE IN csVerChq
            ENDIF

            *-- Cada parcela: vencimento, credito, observacao, TEF
            IF loc_lOk AND USED(loc_cAlias)
                SELECT (loc_cAlias)
                GO TOP
                SCAN
                    REPLACE NumOlds WITH 0 IN (loc_cAlias)
                    loc_cFpag  = ALLTRIM(NVL(THIS.LerCampoCursor(loc_cAlias, "Fpags", ""), ""))
                    loc_nValor = NVL(THIS.LerCampoCursor(loc_cAlias, "Valos", 0), 0)

                    IF !EMPTY(loc_cFpag) AND loc_oBO.CarregarPorCodigo(loc_cFpag) AND ;
                            USED("cursor_4c_FormaAtual")
                        loc_nObrigs = loc_nObrigs + ;
                            IIF(THIS.LerCampoCursor("cursor_4c_FormaAtual", "obrigs", 0) = 1, 1, 0)
                        IF THIS.LerCampoCursor("cursor_4c_FormaAtual", "opcsnas", 0) = 1
                            loc_nTotSim = loc_nTotSim + loc_nValor
                        ENDIF
                        IF THIS.LerCampoCursor("cursor_4c_FormaAtual", "opcsnas", 0) = 2
                            loc_nTotNao = loc_nTotNao + loc_nValor
                        ENDIF
                    ENDIF

                    DO CASE
                        CASE !EMPTY(loc_cFpag) AND ;
                                EMPTY(THIS.LerCampoCursor(loc_cAlias, "Vencs", {}))
                            MsgAviso("Vencimento Inv" + CHR(225) + "lido !", "Verifique")
                            THIS.FocarControle("pgf_4c_Paginas.Page1.grd_4c_Dados")
                            loc_lOk = .F.

                        CASE USED("cursor_4c_FormaAtual") AND ;
                                THIS.LerCampoCursor("cursor_4c_FormaAtual", "emivales", 0) = 3 AND ;
                                EMPTY(THIS.LerCampoCursor(loc_cAlias, "Outros", ""))
                            MsgAviso("Obrigat" + CHR(243) + "rio Informar # do Cr" + CHR(233) + ;
                                "dito Utilizado", "Informa" + CHR(231) + CHR(227) + "o Obrigat" + CHR(243) + "ria")
                            THIS.pgf_4c_Paginas.Page1.cnt_4c_Obs.Visible = .T.
                            THIS.FocarControle("pgf_4c_Paginas.Page1.cnt_4c_Obs.txt_4c_Obs")
                            loc_lOk = .F.

                        CASE USED("cursor_4c_FormaAtual") AND ;
                                EMPTY(THIS.LerCampoCursor(loc_cAlias, "Obs", "")) AND ;
                                THIS.LerCampoCursor("cursor_4c_FormaAtual", "obs", 0) = 3
                            MsgAviso("Obrigat" + CHR(243) + "rio Digitar Observa" + CHR(231) + CHR(227) + "o", ;
                                "Informa" + CHR(231) + CHR(227) + "o Obrigat" + CHR(243) + "ria")
                            THIS.pgf_4c_Paginas.Page1.cnt_4c_Obs.Visible = .T.
                            THIS.FocarControle("pgf_4c_Paginas.Page1.cnt_4c_Obs.txt_4c_Obs")
                            loc_lOk = .F.

                        CASE USED("cursor_4c_FormaAtual") AND ;
                                THIS.LerCampoCursor("cursor_4c_FormaAtual", "autoriza", 0) = 3 AND ;
                                (EMPTY(THIS.LerCampoCursor(loc_cAlias, "Autoriza", "")) OR ;
                                 EMPTY(THIS.LerCampoCursor(loc_cAlias, "Adquirente", "")))
                            MsgAviso("Obrigat" + CHR(243) + "rio Digitar Numeros Autoriza" + CHR(231) + ;
                                CHR(227) + "o/Adquirente do Cart" + CHR(227) + "o", ;
                                "Informa" + CHR(231) + CHR(227) + "o Obrigat" + CHR(243) + "ria")
                            THIS.FocarControle("pgf_4c_Paginas.Page1.cnt_4c_Nsu.txt_4c_Autoriza")
                            loc_lOk = .F.

                        CASE USED("cursor_4c_FormaAtual") AND ;
                                THIS.LerCampoCursor("cursor_4c_FormaAtual", "nsu", 0) = 3 AND ;
                                (EMPTY(THIS.LerCampoCursor(loc_cAlias, "Nsu", "")) OR ;
                                 EMPTY(THIS.LerCampoCursor(loc_cAlias, "Adquirente", "")))
                            MsgAviso("Obrigat" + CHR(243) + "rio Digitar Numeros NSU/Adquirente do " + ;
                                "Cart" + CHR(227) + "o", ;
                                "Informa" + CHR(231) + CHR(227) + "o Obrigat" + CHR(243) + "ria")
                            THIS.FocarControle("pgf_4c_Paginas.Page1.cnt_4c_Nsu.txt_4c_Nsu")
                            loc_lOk = .F.
                    ENDCASE

                    IF !loc_lOk
                        EXIT
                    ENDIF
                ENDSCAN
            ENDIF

            *-- Forma obrigatoria na operacao
            IF loc_lOk AND loc_oBO.this_lPlFPagObrigs AND loc_nObrigs = 0 AND ;
                    THIS.LerCampoCursor("TprMvCab", "Valos", 0) <> 0
                MsgAviso("Condi" + CHR(231) + CHR(227) + "o de Pagamento Obrigat" + CHR(243) + ;
                    "ria Nessa Opera" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                    " N" + CHR(227) + "o Foi Informada. Favor Corrigir.", ;
                    "Opera" + CHR(231) + CHR(227) + "o " + ;
                    ALLTRIM(TRANSFORM(THIS.LerCampoCursor("TprMvCab", "Dopes", ""))) + ;
                    " Tem Condi" + CHR(231) + CHR(227) + "o de Pagamento Obrigat" + CHR(243) + "ria")
                THIS.FocarControle("pgf_4c_Paginas.Page1.txt_4c_Fpg")
                loc_lOk = .F.
            ENDIF

            *-- Divisao Sim/Nao do tipo de faturamento
            IF loc_lOk
                loc_cTpFat = ALLTRIM(TRANSFORM(THIS.LerCampoCursor("TprMvCab", "TpFats", "")))
                IF !EMPTY(loc_cTpFat)
                    IF USED("cursor_4c_TipoFat")
                        USE IN cursor_4c_TipoFat
                    ENDIF
                    IF SQLEXEC(gnConnHandle, ;
                            "SELECT pvalors, opcsnas FROM SigCdTif WHERE RTRIM(codigos) = " + ;
                            EscaparSQL(loc_cTpFat), "cursor_4c_TipoFat") >= 0 AND ;
                            USED("cursor_4c_TipoFat")
                        IF RECCOUNT("cursor_4c_TipoFat") > 0 AND ;
                                NVL(cursor_4c_TipoFat.pvalors, 0) <> 0 AND ;
                                INLIST(NVL(cursor_4c_TipoFat.opcsnas, 0), 1, 2) AND ;
                                INLIST(THIS.LerCampoCursor("crSigCdOpe", "aptpfats", 0), 2, 6)
                            loc_nMaxSim = ROUND(THIS.LerCampoCursor("TprMvCab", "Valos", 0) * ;
                                cursor_4c_TipoFat.pvalors / 100, 2)
                            loc_nMaxNao = ROUND(THIS.LerCampoCursor("TprMvCab", "Valos", 0) * ;
                                (100 - cursor_4c_TipoFat.pvalors) / 100, 2)
                            IF ABS(loc_nMaxSim - loc_nTotSim) > 1 OR ABS(loc_nMaxNao - loc_nTotNao) > 1
                                MsgErro("Valores divergentes para condi" + CHR(231) + CHR(227) + ;
                                    "o de Pagamento Sim / N" + CHR(227) + "o", "Verifique")
                                loc_lOk = .F.
                            ENDIF
                        ENDIF
                        USE IN cursor_4c_TipoFat
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ValidarConfirmacao")
            loc_lOk = .F.
        ENDTRY

        *-- Valor maximo por forma (so se a grade foi editada); pode abrir modal
        IF loc_lOk AND loc_oBO.this_lAlterouGrade
            loc_lOk = THIS.ValidarValorMaximoFormas()
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * ValidarValorMaximoFormas - SigOpFpI (nParcs = 0, ValMaxs > 0): soma das
    * parcelas da forma acima do maximo exige autorizacao (Formsigopsen MAXIMO).
    *==========================================================================
    PROCEDURE ValidarValorMaximoFormas()
        LOCAL loc_lOk, loc_cAlias, loc_nI, loc_nQtd, loc_oErro
        LOCAL ARRAY loc_aFormas[1]

        loc_lOk    = .T.
        loc_cAlias = THIS.this_oBusinessObject.this_cCursorParcelas
        loc_nQtd   = 0

        TRY
            IF USED(loc_cAlias)
                SELECT DISTINCT ALLTRIM(NVL(Fpags, "")) FROM (loc_cAlias) ;
                    WHERE !EMPTY(NVL(Fpags, "")) INTO ARRAY loc_aFormas
                IF _TALLY > 0
                    loc_nQtd = _TALLY
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ValidarValorMaximoFormas")
            loc_lOk = .F.
        ENDTRY

        FOR loc_nI = 1 TO loc_nQtd
            IF loc_lOk
                loc_lOk = THIS.VerificarMaximoForma(loc_aFormas[loc_nI])
            ENDIF
        ENDFOR

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * VerificarMaximoForma - Uma forma: .T. se dentro do limite ou autorizado.
    * O Show() do Formsigopsen (modal) fica FORA do TRY (regra #29).
    *==========================================================================
    PROCEDURE VerificarMaximoForma(par_cFpag)
        LOCAL loc_lOk, loc_oBO, loc_cAlias, loc_nSoma, loc_lExcede, loc_nRes, loc_oAut
        LOCAL loc_cUsuario, loc_cRetorno, loc_oErro

        loc_lOk     = .T.
        loc_lExcede = .F.
        loc_nSoma   = 0
        loc_oAut    = .NULL.
        loc_oBO     = THIS.this_oBusinessObject
        loc_cAlias  = loc_oBO.this_cCursorParcelas

        TRY
            IF USED("cursor_4c_FpgMax")
                USE IN cursor_4c_FpgMax
            ENDIF
            loc_nRes = SQLEXEC(gnConnHandle, ;
                "SELECT valmaxs, emps FROM SigOpFpI WHERE RTRIM(fpags) = " + EscaparSQL(par_cFpag) + ;
                " AND nparcs = 0 AND valmaxs > 0", "cursor_4c_FpgMax")

            IF loc_nRes < 0
                MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + ;
                    "o (SigOpFpI)")
                loc_lOk = .F.
            ELSE
                IF USED("cursor_4c_FpgMax") AND RECCOUNT("cursor_4c_FpgMax") > 0
                    SELECT SUM(NVL(Valos, 0)) AS nSoma FROM (loc_cAlias) ;
                        WHERE ALLTRIM(NVL(Fpags, "")) == m.par_cFpag INTO CURSOR cursor_4c_SomaFpg
                    IF USED("cursor_4c_SomaFpg")
                        loc_nSoma = NVL(cursor_4c_SomaFpg.nSoma, 0)
                        USE IN cursor_4c_SomaFpg
                    ENDIF

                    SELECT cursor_4c_FpgMax
                    GO TOP
                    IF loc_nSoma > cursor_4c_FpgMax.valmaxs AND ;
                            (EMPTY(NVL(cursor_4c_FpgMax.emps, "")) OR ;
                             ALLTRIM(cursor_4c_FpgMax.emps) == ;
                             ALLTRIM(TRANSFORM(THIS.LerCampoCursor("TprMvCab", "Emps", ""))))
                        loc_lExcede = .T.
                    ENDIF
                ENDIF
                IF USED("cursor_4c_FpgMax")
                    USE IN cursor_4c_FpgMax
                ENDIF
            ENDIF

            IF loc_lOk AND loc_lExcede
                loc_oAut = CREATEOBJECT("Formsigopsen", "MAXIMO", par_cFpag, STR(loc_nSoma, 12, 2), ;
                    THIS.LerCampoCursor("TprMvCab", "Numes", 0), ;
                    ConverterParaData(THIS.LerCampoCursor("TprMvCab", "Datas", DATE())), ;
                    ALLTRIM(TRANSFORM(THIS.LerCampoCursor("TprMvCab", "Emps", ""))), ;
                    par_cFpag, loc_nSoma)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em VerificarMaximoForma")
            loc_lOk     = .F.
            loc_lExcede = .F.
            loc_oAut    = .NULL.
        ENDTRY

        IF loc_lOk AND loc_lExcede
            MsgAviso("Valor das Parcelas > Valor M" + CHR(225) + "ximo Permitido para esta Forma " + ;
                "de Pagamento !!", "ERRO")

            IF VARTYPE(loc_oAut) = "O"
                loc_oAut.Show()
                loc_cRetorno = loc_oAut.this_cRetorno
                loc_oAut.Release()

                IF LEFT(loc_cRetorno, 1) == "*"
                    loc_cUsuario = SUBSTR(loc_cRetorno, 2, 10)
                    loc_oBO.this_cUsuLibs = loc_cUsuario
                    UPDATE (loc_cAlias) SET NoCreditos = m.loc_cUsuario ;
                        WHERE ALLTRIM(NVL(Fpags, "")) == m.par_cFpag
                ELSE
                    MsgAviso("Autoriza" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o Confirmada!!", "")
                    loc_lOk = .F.
                ENDIF
            ELSE
                loc_lOk = .F.
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * FinalizarCalculosOperacao - Fim do Ok.Click: totais por moeda (BO) e
    * recalculo no form pai (Totpar, CalcServico/CalcImposto ou Procrateio).
    * Os metodos do pai so sao chamados se existirem.
    *==========================================================================
    PROCEDURE FinalizarCalculosOperacao()
        LOCAL loc_lOk, loc_oBO, loc_oPai, loc_nOpcao, loc_lVariou, loc_oErro

        loc_lOk  = .T.
        loc_oBO  = THIS.this_oBusinessObject
        loc_oPai = THIS.this_oFormPai

        TRY
            IF VARTYPE(loc_oPai) = "O" AND PEMSTATUS(loc_oPai, "Totpar", 5)
                loc_oPai.Totpar()
            ENDIF

            IF INLIST(THIS.LerCampoCursor("crSigCdOpe", "ValPres", 0), 1, 3)
                loc_lOk = loc_oBO.AtualizarTotaisMoeda( ;
                    THIS.LerCampoCursor("crSigCdOpe", "Opers", 0), ;
                    THIS.LerCampoCursor("crSigCdOpe", "PesoVts", 0))
            ENDIF

            IF loc_lOk AND VARTYPE(loc_oPai) = "O"
                IF INLIST(THIS.LerCampoCursor("crSigCdOpe", "nFiscals", 0), 1, 2)
                    IF PEMSTATUS(loc_oPai, "CalcServico", 5)
                        loc_oPai.CalcServico()
                    ENDIF
                    IF PEMSTATUS(loc_oPai, "CalcImposto", 5)
                        loc_lVariou = (loc_oBO.this_nAltVariacao <> ;
                            THIS.LerCampoCursor("TprMvCab", "ValVars", 0))
                        loc_oPai.CalcImposto(loc_lVariou, 0, .F., loc_lVariou)
                    ENDIF
                ELSE
                    IF PEMSTATUS(loc_oPai, "Procrateio", 5)
                        loc_oPai.Procrateio()
                    ENDIF
                ENDIF

                IF PEMSTATUS(loc_oPai, "Refresh", 5)
                    loc_oPai.Refresh()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em FinalizarCalculosOperacao")
            loc_lOk = .F.
        ENDTRY

        RETURN loc_lOk
    ENDPROC

    *==========================================================================
    * BtnSalvarClick / BtnCancelarClick / BtnBuscarClick - nomes padrao do
    * harness, ligados aos handlers do legado: Ok.Click, Cancela.Click e o
    * botao "..." (mascara de pagamento, busca de condicoes).
    *==========================================================================
    PROCEDURE BtnSalvarClick()
        RETURN THIS.BtnConfirmarClick()
    ENDPROC

    PROCEDURE BtnCancelarClick()
        THIS.BtnEncerrarClick()
    ENDPROC

    PROCEDURE BtnBuscarClick()
        IF INLIST(THIS.this_oBusinessObject.this_cOpEscolha, "INSERIR", "ALTERAR")
            THIS.BtnMascPgtoClick()
        ENDIF
    ENDPROC

    *==========================================================================
    * FormParaBO - Copia os campos da tela para as properties do BO
    *==========================================================================
    FUNCTION FormParaBO()
        LOCAL loc_lOk, loc_oBO, loc_oPg, loc_oErro
        loc_lOk = .F.
        loc_oBO = THIS.this_oBusinessObject
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        TRY
            loc_oBO.this_cModPagto      = ALLTRIM(NVL(loc_oPg.txt_4c_ModFpg.Value, ""))
            loc_oBO.this_cFpagDigitada  = ALLTRIM(NVL(loc_oPg.txt_4c_Fpg.Value, ""))
            loc_oBO.this_nParcelas      = NVL(loc_oPg.txt_4c_NPar.Value, 0)
            loc_oBO.this_nPorcParcela   = NVL(loc_oPg.txt_4c_Porc.Value, 0)
            loc_oBO.this_nCotacao       = NVL(loc_oPg.txt_4c_Cotacao.Value, 0)
            loc_oBO.this_nValorParcela  = NVL(loc_oPg.txt_4c_VPar.Value, 0)
            loc_oBO.this_nDias          = NVL(loc_oPg.txt_4c_Dias.Value, 0)
            loc_oBO.this_dVencimento    = ConverterParaData(loc_oPg.txt_4c_Vencimento.Value)
            loc_oBO.this_cMoedaOperacao = ALLTRIM(NVL(loc_oPg.txt_4c_MoeOper.Value, ""))

            loc_oBO.this_nValorTotal    = NVL(loc_oPg.txt_4c_ValTot.Value, 0)
            loc_oBO.this_nTotForma      = NVL(loc_oPg.txt_4c_TotForma.Value, 0)
            loc_oBO.this_nSaldo         = NVL(loc_oPg.txt_4c_Saldo.Value, 0)
            loc_oBO.this_nValDescParcelas = NVL(loc_oPg.txt_4c_VDescP.Value, 0)
            loc_oBO.this_nPorcDescParc  = NVL(loc_oPg.txt_4c_PDescP.Value, 0)
            loc_oBO.this_nPorcVariaParc = NVL(loc_oPg.txt_4c_PVaria.Value, 0)
            loc_oBO.this_nValVariaParc  = NVL(loc_oPg.txt_4c_TVaria.Value, 0)
            loc_oBO.this_nValUtilizaBonus = NVL(loc_oPg.txt_4c_ValUtiCsh.Value, 0)
            loc_oBO.this_nTotImposto    = NVL(loc_oPg.cnt_4c_Imposto.txt_4c_TotImp.Value, 0)

            loc_oBO.this_nPorcDesconto  = NVL(loc_oPg.cnt_4c_Desconto.txt_4c_PorcVariacao.Value, 0)
            loc_oBO.this_nValDesconto   = NVL(loc_oPg.cnt_4c_Desconto.txt_4c_TotVariacao.Value, 0)
            loc_oBO.this_nPorcAcrescimo = NVL(loc_oPg.cnt_4c_Acrescimo.txt_4c_PorcVariacao.Value, 0)
            loc_oBO.this_nValAcrescimo  = NVL(loc_oPg.cnt_4c_Acrescimo.txt_4c_TotVariacao.Value, 0)
            loc_lOk = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em FormParaBO")
            loc_lOk = .F.
        ENDTRY

        RETURN loc_lOk
    ENDFUNC

    *==========================================================================
    * BOParaForm - Mostra na tela as properties do BO
    *==========================================================================
    FUNCTION BOParaForm()
        LOCAL loc_lOk, loc_oBO, loc_oPg, loc_oErro
        loc_lOk = .F.
        loc_oBO = THIS.this_oBusinessObject
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        TRY
            loc_oPg.txt_4c_ModFpg.Value     = loc_oBO.this_cModPagto
            loc_oPg.txt_4c_Fpg.Value        = loc_oBO.this_cFpagDigitada
            loc_oPg.txt_4c_NPar.Value       = loc_oBO.this_nParcelas
            loc_oPg.txt_4c_Porc.Value       = loc_oBO.this_nPorcParcela
            loc_oPg.txt_4c_Cotacao.Value    = loc_oBO.this_nCotacao
            loc_oPg.txt_4c_VPar.Value       = loc_oBO.this_nValorParcela
            loc_oPg.txt_4c_Dias.Value       = loc_oBO.this_nDias
            loc_oPg.txt_4c_Vencimento.Value = loc_oBO.this_dVencimento
            loc_oPg.txt_4c_MoeOper.Value    = loc_oBO.this_cMoedaOperacao

            loc_oPg.txt_4c_ValTot.Value     = loc_oBO.this_nValorTotal
            loc_oPg.txt_4c_TotForma.Value   = loc_oBO.this_nTotForma
            loc_oPg.txt_4c_Saldo.Value      = loc_oBO.this_nSaldo
            loc_oPg.txt_4c_VDescP.Value     = loc_oBO.this_nValDescParcelas
            loc_oPg.txt_4c_PDescP.Value     = loc_oBO.this_nPorcDescParc
            loc_oPg.txt_4c_PVaria.Value     = loc_oBO.this_nPorcVariaParc
            loc_oPg.txt_4c_TVaria.Value     = loc_oBO.this_nValVariaParc
            loc_oPg.txt_4c_ValUtiCsh.Value  = loc_oBO.this_nValUtilizaBonus
            loc_oPg.cnt_4c_Imposto.txt_4c_TotImp.Value = loc_oBO.this_nTotImposto

            loc_oPg.cnt_4c_Desconto.txt_4c_PorcVariacao.Value  = loc_oBO.this_nPorcDesconto
            loc_oPg.cnt_4c_Desconto.txt_4c_TotVariacao.Value   = loc_oBO.this_nValDesconto
            loc_oPg.cnt_4c_Acrescimo.txt_4c_PorcVariacao.Value = loc_oBO.this_nPorcAcrescimo
            loc_oPg.cnt_4c_Acrescimo.txt_4c_TotVariacao.Value  = loc_oBO.this_nValAcrescimo

            THIS.HabilitarCamposDados()
            loc_lOk = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BOParaForm")
            loc_lOk = .F.
        ENDTRY

        RETURN loc_lOk
    ENDFUNC

    *==========================================================================
    * LimparCampos - Zera a linha de digitacao (condicao/parcelas/valor/venc.);
    * os totais da operacao continuam, pois pertencem ao movimento do pai.
    *==========================================================================
    PROCEDURE LimparCampos()
        LOCAL loc_oBO, loc_oPg, loc_oErro
        loc_oBO = THIS.this_oBusinessObject
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        TRY
            loc_oBO.this_cModPagto       = ""
            loc_oBO.this_cFpagDigitada   = ""
            loc_oBO.this_nParcelas       = 0
            loc_oBO.this_nPorcParcela    = 0
            loc_oBO.this_nCotacao        = 0
            loc_oBO.this_nValorParcela   = 0
            loc_oBO.this_nDias           = 0
            loc_oBO.this_dVencimento     = {}
            loc_oBO.this_nPorcVariaParc  = 0
            loc_oBO.this_nValVariaParc   = 0

            loc_oPg.txt_4c_ModFpg.Value     = ""
            loc_oPg.txt_4c_Fpg.Value        = ""
            loc_oPg.txt_4c_NPar.Value       = 0
            loc_oPg.txt_4c_Porc.Value       = 0
            loc_oPg.txt_4c_Cotacao.Value    = 0
            loc_oPg.txt_4c_VPar.Value       = 0
            loc_oPg.txt_4c_Dias.Value       = 0
            loc_oPg.txt_4c_Vencimento.Value = {}
            loc_oPg.txt_4c_PVaria.Value     = 0
            loc_oPg.txt_4c_TVaria.Value     = 0

            THIS.HabilitarCamposDados()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em LimparCampos")
        ENDTRY
    ENDPROC

    *==========================================================================
    * HabilitarCampos - .T. aplica as regras de When do modo atual; .F. trava
    * toda a linha de digitacao (tela somente leitura).
    *==========================================================================
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPg
        IF VARTYPE(par_lHabilitar) <> "L" OR par_lHabilitar
            THIS.HabilitarCamposDados()
        ELSE
            loc_oPg = THIS.pgf_4c_Paginas.Page1
            loc_oPg.txt_4c_ModFpg.Enabled           = .F.
            loc_oPg.txt_4c_Fpg.Enabled              = .F.
            loc_oPg.chk_4c_PreencheCondicao.Enabled = .F.
            loc_oPg.chk_4c_MascPgto.Enabled         = .F.
            loc_oPg.txt_4c_NPar.Enabled             = .F.
            loc_oPg.txt_4c_Porc.Enabled             = .F.
            loc_oPg.txt_4c_VPar.Enabled             = .F.
            loc_oPg.txt_4c_Dias.Enabled             = .F.
            loc_oPg.txt_4c_Vencimento.Enabled       = .F.
            loc_oPg.cmd_4c_AlteraCotacao.Enabled    = .F.
            loc_oPg.txt_4c_ValUtiCsh.Enabled        = .F.
            loc_oPg.chk_4c_BtnCash.Enabled          = .F.
        ENDIF
    ENDPROC

    *==========================================================================
    * CarregarLista - Garante o cursor das parcelas e repinta a grade
    *==========================================================================
    PROCEDURE CarregarLista()
        THIS.CriarCursorParcelas(THIS.this_oBusinessObject.this_cCursorParcelas)
        THIS.AtualizarGrade()
    ENDPROC

    *==========================================================================
    * AjustarBotoesPorModo - Reaplica o estado de campos e botoes do modo atual
    * (funil de volta: AlternarPagina chama este metodo, regra #40)
    *==========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_cModo
        loc_cModo = THIS.this_oBusinessObject.this_cOpEscolha
        IF INLIST(loc_cModo, "INSERIR", "ALTERAR", "CONSULTAR", "EXCLUIR")
            THIS.AplicarModoOperacao(loc_cModo)
        ENDIF
    ENDPROC

    *==========================================================================
    * Destroy - Libera referencias; DODEFAULT() por ultimo (menu principal)
    *==========================================================================
    PROCEDURE Destroy()
        THIS.this_oFormPai = .NULL.
        THIS.this_oBusinessObject = .NULL.
        DODEFAULT()
    ENDPROC

ENDDEFINE
