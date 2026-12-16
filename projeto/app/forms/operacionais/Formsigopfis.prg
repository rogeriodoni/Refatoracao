*==============================================================================
* Formsigopfis.prg - Formulario de Dados Fiscais do Movimento (OPERACIONAL)
* Migrado de: SIGOPFIS.SCX (form generico, chamado pela ficha de movimento)
*
* FASE 3 - Estrutura base: classe, propriedades, Init, InicializarForm,
* PageFrame (Impostos / Servicos) e containers principais.
* Layout fiel ao legado: PageFrame visivel em Top=171/Left=6 (NAO eh o padrao
* CRUD de Lista/Dados com Top=-29), abas "Impostos" e "Servicos".
*==============================================================================

DEFINE CLASS Formsigopfis AS FormBase

    *-- Propriedades visuais (PILAR 1 - Width/Height EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Dados Fiscais"
    AutoCenter  = .T.
    ShowWindow  = 1
    WindowType  = 1
    ControlBox  = .F.
    TitleBar    = 0
    Themes      = .F.
    BorderStyle = 2
    MaxButton   = .F.
    MinButton   = .F.
    FontName    = "Tahoma"
    FontSize    = 8

    *-- Propriedades de estado
    this_oBusinessObject = .NULL.
    this_oFormPai        = .NULL.      && ThisForm.ParentForm do legado (ficha do movimento)
    this_nSessaoPai      = 0           && DataSessionId da ficha chamadora
    this_cModoAtual      = "DADOS"
    this_cNomesFlutuantes = "|LBL_4C_SECANC|"   && controles que nascem ocultos no SCX (Visible=.F. dinamico)

    *-- Estado dos lookups (guarda de reentrancia + valores anteriores do legado: peantvalue)
    this_lEmLookup  = .F.
    this_cCfopAnt   = ""
    this_cSerieAnt  = ""
    this_nSerTipoNf = 0      && SigCdSer.tiponfs da serie corrente
    this_nSerTpServ = 0      && SigCdSer.tpservicos da serie corrente

    *===========================================================================
    * Init - Recebe a ficha chamadora e a datasession dela (Init legado:
    * LParameters loForm, loDatses / Set DataSession to loForm.DataSessionId)
    * REGRA CRITICA: DODEFAULT() chama InicializarForm() - NAO duplicar.
    *===========================================================================
    PROCEDURE Init(par_oFormPai, par_nSessaoPai)
        IF VARTYPE(par_oFormPai) = "O"
            THIS.this_oFormPai = par_oFormPai
        ENDIF

        IF VARTYPE(par_nSessaoPai) = "N" AND par_nSessaoPai > 0
            THIS.this_nSessaoPai = par_nSessaoPai
            THIS.DataSessionId   = par_nSessaoPai
        ENDIF

        RETURN DODEFAULT()
    ENDPROC

    *===========================================================================
    * InicializarForm - Cria o BO e a estrutura visual
    * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
    *===========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("sigopfisBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar sigopfisBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "Formsigopfis.InicializarForm")
            ELSE
                THIS.ConfigurarCabecalho()
                THIS.ConfigurarPageFrame()
                *-- Propaga o Caption do form para a faixa do titulo (a faixa fica no form, nao na Page)
                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.ConfigurarContainerAcao()
                THIS.ConfigurarPaginaLista()
                THIS.ConfigurarPaginaDados()
                THIS.ConfigurarBotaoRetornar()
                THIS.TornarControlesVisiveis(THIS)

                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "DADOS"
                loc_lSucesso = .T.

                *-- Modo vem da ficha chamadora (Op_Escolha). Em modo de teste/validacao
                *-- de UI nao ha conexao SQL: o modo nao eh aplicado.
                IF (TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI) AND ;
                   (TYPE("gb_4c_ModoTeste") != "L" OR !gb_4c_ModoTeste)
                    THIS.AplicarModoDoChamador()
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MostrarErro("Erro ao inicializar Formsigopfis:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Formsigopfis.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * ConfigurarCabecalho - Faixa cinza do titulo (cntSombra do legado)
    * Legado: Top=0, Left=0, Width=999, Height=80. Nao ha PageFrame com
    * Top=-29 neste form, entao nao ha compensacao de +29.
    * Primeiro AddObject do form: o container de acao (Retornar) vem DEPOIS,
    * para desenhar por cima da faixa.
    *===========================================================================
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
            .SpecialEffect = 1
            .Visible     = .T.
        ENDWITH

        THIS.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
        WITH THIS.cnt_4c_Cabecalho.lbl_4c_Sombra
            .Caption   = THIS.Caption
            .Top       = 18
            .Left      = 10
            .Width     = 769
            .Height    = 40
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        THIS.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
        WITH THIS.cnt_4c_Cabecalho.lbl_4c_Titulo
            .Caption   = THIS.Caption
            .Top       = 17
            .Left      = 10
            .Width     = 769
            .Height    = 46
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .ForeColor = RGB(255, 255, 255)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarPageFrame - PageFrame "Pagina" do legado
    * Legado: Top=171, Left=6, Width=994, Height=429, PageCount=2
    *   Page1 = Impostos (frete, seguro, totais, transporte, NF-e)
    *   Page2 = Servicos (ISS, retencoes, tributacao de servico)
    * Page.Width/Height sao read-only: nao atribuir.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.AddObject("pgf_4c_Paginas", "PageFrame")

        WITH THIS.pgf_4c_Paginas
            .PageCount = 2
            .Top       = 171
            .Left      = 6
            .Width     = 994
            .Height    = 429
            .Tabs      = .T.
            .TabStyle  = 1
            .TabOrientation = 2
            .Visible   = .T.

            *-- Legado: abas na lateral esquerda (TabOrientation = 2), Tahoma 8 negrito
            .Page1.FontBold  = .T.
            .Page1.FontName  = "Tahoma"
            .Page1.FontSize  = 8
            .Page1.ForeColor = RGB(90, 90, 90)
            .Page2.FontBold  = .T.
            .Page2.FontName  = "Tahoma"
            .Page2.FontSize  = 8
            .Page1.Caption   = "Nota Fiscal"
            .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
            .Page1.BackColor = RGB(240, 240, 240)   && legado: cor padrao (aba lateral visivel)

            .Page2.Caption   = "Servi" + CHR(231) + "os"
            .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
            .Page2.BackColor = RGB(255, 255, 255)   && legado: Page2.BackColor = 255,255,255
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaLista - Monta a Page1 (aba "Impostos" do legado).
    * O SIGOPFIS NAO tem grade nem botoes CRUD (analise.json: temGrid = .F.;
    * o SCX eh um form de duas abas sobre o registro corrente do movimento).
    * A "pagina de lista" deste form eh a primeira aba do PageFrame: campos de
    * impostos/frete/transporte/volumes + barra de botoes de NF-e. Inventar uma
    * grade violaria o PILAR 1.
    * Ordem: fundo da pagina, container dos botoes, campos, botoes.
    *===========================================================================
    PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        THIS.ConfigurarContainerBotoes()
        THIS.ConfigurarPaginaImpostos()
        THIS.ConfigurarBotoesImpostos()
    ENDPROC

    *===========================================================================
    * ConfigurarContainerBotoes - Barra dos botoes de NF-e/DANFE na aba Impostos
    * Legado (Pagina.Impostos): ImpEtiqueta/Fwbtnm7/Fwbtnm3 (Top=251..331) e
    * Fwbtnm4/Fwbtnm6/Fwbtnm1/Fwbtnm2/Fwbtnm5, Left=624..925, 75x80 cada.
    * Container transparente: Left=624, Top=251, Width=301, Height=160.
    * Os botoes entram com Left/Top RELATIVOS a este container.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarContainerBotoes()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
        WITH loc_oPagina.cnt_4c_Botoes
            .Top         = 251
            .Left        = 624
            .Width       = 301
            .Height      = 160
            .BackStyle   = 0
            .BorderWidth = 0
            .SpecialEffect = 1
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarContainerAcao - Botao Retornar (ok do legado: Top=2, Left=923)
    * Fica sobre a faixa do cabecalho, por isso eh criado depois dela.
    * Container transparente: Left=917, Width=83 (fecha em 1000).
    * O botao entra com Left=6 / Top=2 relativos ao container.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarContainerAcao()
        THIS.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH THIS.cnt_4c_BotoesAcao
            .Top         = 0
            .Left        = 917
            .Width       = 83
            .Height      = 80
            .BackStyle   = 0
            .BorderWidth = 0
            .SpecialEffect = 1
            .Visible     = .T.
        ENDWITH

        THIS.cnt_4c_BotoesAcao.ZOrder(0)
    ENDPROC

    *===========================================================================
    * AdicionarRotulo - Label "say" do legado (AutoSize=.T./Alignment=0).
    * AutoSize eh no-op em Label criado por AddObject: Width explicita.
    * Width/Height vem do SCX quando declarados; senao largura que caiba o texto.
    *===========================================================================
    PROTECTED PROCEDURE AdicionarRotulo(par_oPai, par_cNome, par_cCaption, par_nTop, par_nLeft, par_nLargura, par_nAltura)
        LOCAL loc_oRotulo, loc_nLargura, loc_nAltura

        loc_nLargura = IIF(VARTYPE(par_nLargura) = "N" AND par_nLargura > 0, par_nLargura, LEN(par_cCaption) * 7 + 6)
        loc_nAltura  = IIF(VARTYPE(par_nAltura) = "N" AND par_nAltura > 0, par_nAltura, 15)

        par_oPai.AddObject(par_cNome, "Label")
        loc_oRotulo = EVALUATE("par_oPai." + par_cNome)

        WITH loc_oRotulo
            .Caption   = par_cCaption
            .Top       = par_nTop
            .Left      = par_nLeft
            .Width     = loc_nLargura
            .Height    = loc_nAltura
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * AdicionarCampo - TextBox "fwget" do legado.
    * par_cTipo: "C" caractere, "N" numerico, "D" data. Format/InputMask/MaxLength
    * transcritos do SCX; MaxLength so quando ha limite de coluna (schema).
    *===========================================================================
    PROTECTED PROCEDURE AdicionarCampo(par_oPai, par_cNome, par_cTipo, par_nTop, par_nLeft, par_nLargura, par_cFormato, par_cMascara, par_nMaxLen)
        LOCAL loc_oCampo

        par_oPai.AddObject(par_cNome, "TextBox")
        loc_oCampo = EVALUATE("par_oPai." + par_cNome)

        WITH loc_oCampo
            DO CASE
                CASE par_cTipo == "N"
                    .Value = 0
                CASE par_cTipo == "D"
                    .Value = {}
                OTHERWISE
                    .Value = ""
            ENDCASE

            .Top         = par_nTop
            .Left        = par_nLeft
            .Width       = par_nLargura
            .Height      = 21
            .FontName    = "Tahoma"
            .FontSize    = 8
            .SpecialEffect = 1
            .BorderColor = RGB(90, 90, 90)
            .DisabledBackColor = RGB(238, 238, 238)
            .DisabledForeColor = RGB(0, 0, 128)

            IF VARTYPE(par_cFormato) = "C" AND !EMPTY(par_cFormato)
                .Format = par_cFormato
            ENDIF
            IF VARTYPE(par_cMascara) = "C" AND !EMPTY(par_cMascara)
                .InputMask = par_cMascara
            ENDIF
            IF VARTYPE(par_nMaxLen) = "N" AND par_nMaxLen > 0 AND par_cTipo == "C"
                .MaxLength = par_nMaxLen
            ENDIF

            .Visible = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaImpostos - Conteudo da aba "Impostos" (Pagina.Impostos)
    * Posicoes EXATAS do SCX (relativas a Page1; este form nao tem Top=-29).
    * Ordem: shapes, TODOS os labels, depois os campos (label transparente
    * criado antes nunca bloqueia clique no campo).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaImpostos()
        LOCAL loc_oPg, loc_cMoeda, loc_cMoeda6, loc_cPerc, loc_cBaseCalc, loc_cEmitente

        loc_oPg       = THIS.pgf_4c_Paginas.Page1
        loc_cMoeda    = "999,999,999.99"
        loc_cMoeda6   = "999,999.99"
        loc_cPerc     = "99.99"

        *-- Linhas separadoras (Shape1/Shape4/Shape2 do legado)
        loc_oPg.AddObject("shp_4c_Shape4", "Shape")
        WITH loc_oPg.shp_4c_Shape4
            .Top = 117
            .Left = 5
            .Width = 953
            .Height = 2
            .BackStyle = 0
            .BorderColor = RGB(90, 90, 90)
            .Visible = .T.
        ENDWITH

        loc_oPg.AddObject("shp_4c_Shape1", "Shape")
        WITH loc_oPg.shp_4c_Shape1
            .Top = 206
            .Left = 5
            .Width = 953
            .Height = 2
            .BackStyle = 0
            .BorderColor = RGB(90, 90, 90)
            .Visible = .T.
        ENDWITH

        loc_oPg.AddObject("shp_4c_Shape2", "Shape")
        WITH loc_oPg.shp_4c_Shape2
            .Top = 395
            .Left = 5
            .Width = 557
            .Height = 2
            .BackStyle = 0
            .BorderColor = RGB(90, 90, 90)
            .Visible = .T.
        ENDWITH

        *-- Labels
        loc_cBaseCalc = "Base de C" + CHR(225) + "lculo"
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label5",  loc_cBaseCalc, 5, 139, 77, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label6",  "Valor", 5, 251, 26, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label46", "Base Isento", 5, 363, 59, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label47", "Base Outras", 5, 475, 61, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label48", "N" + CHR(227) + "o Creditado", 5, 587, 71, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label16", "IPI :", 23, 110)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label7",  loc_cBaseCalc + " ", 42, 139, 80, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label1",  "Valor", 42, 251, 26, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label43", "Base Isento", 42, 363, 59, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label49", "Base Outras", 42, 475, 61, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label27", "Base Substitui" + CHR(231) + CHR(227) + "o", 42, 587, 86, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label42", "Valor Substitui" + CHR(231) + CHR(227) + "o", 42, 699, 87, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label18", "ICMS :", 59, 99)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label9",  "Produtos", 78, 139, 45, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label8",  "Nota Fiscal", 78, 251, 54, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label37", "Desconto", 78, 363, 47, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label17", "Chave de Acesso NFe", 78, 475, 107, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label44", "Totais :", 96, 95)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label33", "Valor", 121, 139)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label45", "%IPI", 121, 263)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label50", "Valor IPI", 121, 308)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label51", "%ICMS", 121, 431)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label52", "Valor ICMS", 121, 478)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label32", "Observa" + CHR(231) + CHR(245) + "es", 121, 687, 65, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label13", "Frete :", 139, 98)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label29", "Frete : ", 138, 649, 38, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label14", "Seguro :", 162, 90)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label30", "Peso L" + CHR(237) + "quido : ", 162, 616, 71, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label15", "Despesas :", 185, 78)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label31", "Peso Bruto : ", 185, 623, 64, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label23", "Frete :", 214, 98, 35, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label36", "Chave Acesso NFe Referenciada :", 214, 289, 166, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label20", "Transportadora :", 236, 49)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label22", "Placa :", 260, 99, 34, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label24", "UF Placa :", 260, 226)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label25", "Cidade :", 283, 91)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label21", "Endere" + CHR(231) + "o :", 305, 79)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label19", "UF :", 306, 510, 22, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label28", "Observa" + CHR(231) + CHR(227) + "o :", 329, 66)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label10", "Volumes :", 351, 85)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label2",  "Esp" + CHR(233) + "cie :", 351, 258)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label3",  "Marca :", 351, 436)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label4",  "N" + CHR(250) + "mero :", 374, 87)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label11", "Peso L" + CHR(237) + "quido :", 374, 235, 68, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label12", "Peso Bruto :", 374, 413, 61, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label26", "N" + CHR(250) + "mero DI :", 403, 73)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label34", "Dt Reg DI :", 403, 247, 56, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label35", "Desembara" + CHR(231) + "o:", 403, 403, 71, 15)

        *-- Aviso "NOTA CANCELADA" (seCanc): nasce oculto (this_cNomesFlutuantes)
        loc_oPg.AddObject("lbl_4c_SeCanc", "Label")
        WITH loc_oPg.lbl_4c_SeCanc
            .Caption   = "NOTA CANCELADA"
            .Top       = 94
            .Left      = 784
            .Width     = 132
            .Height    = 18
            .FontName  = "Verdana"
            .FontSize  = 10
            .FontBold  = .T.
            .ForeColor = RGB(255, 0, 0)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .F.
        ENDWITH

        *-- Linha IPI (Top 20)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_BaseIPI",       "N", 20, 139, 108, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_ValorIPI",      "N", 20, 251, 108, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_BaseIpiIsento", "N", 20, 363, 108, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_BaseIpiOutras", "N", 20, 475, 108, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_IpiNCred",      "N", 20, 587, 108, "", loc_cMoeda)

        *-- Linha ICMS (Top 56)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_BaseICMS",      "N", 56, 139, 108, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_ValorICMS",     "N", 56, 251, 108, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_BaseIcmIsen",   "N", 56, 363, 108, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_BaseIcmOutras", "N", 56, 475, 108, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_BcIcmss",       "N", 56, 587, 108, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Icmss",         "N", 56, 699, 108, "", loc_cMoeda)

        *-- Totais (Top 93)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_TotalProds",    "N", 93, 139, 108, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_TotalNf",       "N", 93, 251, 108, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Desconto",      "N", 93, 363, 108, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Chave",         "C", 93, 475, 299, "", "", 44)

        *-- Frete / Seguro / Despesas: % e valor de IPI e ICMS + observacoes
        THIS.AdicionarCampo(loc_oPg, "txt_4c_TFrete",    "N", 136, 139, 111, "K", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_PfrtIPI",   "N", 136, 263, 41,  "K", loc_cPerc)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_FrtIpi",    "N", 136, 308, 111, "K", loc_cMoeda6)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_PfrtIcm",   "N", 136, 432, 41,  "K", loc_cPerc)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_FrtIcm",    "N", 136, 477, 111, "K", loc_cMoeda6)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_ObsFrete",  "C", 136, 696, 111, "K", "", 10)

        THIS.AdicionarCampo(loc_oPg, "txt_4c_TSeguros",  "N", 159, 139, 111, "K", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_PSegIpi",   "N", 159, 263, 41,  "K", loc_cPerc)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_SegIpi",    "N", 159, 308, 111, "K", loc_cMoeda6)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_PSegIcm",   "N", 159, 432, 41,  "K", loc_cPerc)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_SegIcm",    "N", 159, 477, 111, "K", loc_cMoeda6)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_ObsPliq",   "C", 159, 696, 111, "K", "", 10)

        THIS.AdicionarCampo(loc_oPg, "txt_4c_DespAces",  "N", 182, 139, 111, "K", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_PDesIpi",   "N", 182, 263, 41,  "K", loc_cPerc)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_DesIpi",    "N", 182, 308, 111, "K", loc_cMoeda6)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_PDesIcm",   "N", 182, 432, 41,  "K", loc_cPerc)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_DesIcm",    "N", 182, 477, 111, "K", loc_cMoeda6)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_ObsPbru",   "C", 182, 696, 111, "K", "", 10)

        *-- Frete (combo Emitente/Destinatario/Sem Frete; ListIndex = SigMvNfi.fretes, 1-based)
        loc_cEmitente = "Emitente,Destinat" + CHR(225) + "rio,Sem Frete"
        loc_oPg.AddObject("cbo_4c_Frete", "ComboBox")
        WITH loc_oPg.cbo_4c_Frete
            .RowSourceType = 1
            .RowSource     = loc_cEmitente
            .Style         = 2
            .Top           = 210
            .Left          = 139
            .Width         = 139
            .Height        = 21
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .DisabledBackColor = RGB(238, 238, 238)
            .DisabledForeColor = RGB(0, 0, 128)
            .Visible       = .T.
        ENDWITH

        THIS.AdicionarCampo(loc_oPg, "txt_4c_ChaveC",    "C", 211, 486, 321, "", "", 44)

        *-- Transportadora / veiculo / endereco / observacao
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Transp",    "C", 233, 139, 82,  "", "", 10)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Nome",      "C", 233, 226, 336, "", "", 40)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Placa",     "C", 256, 139, 82,  "", "!!!-9999", 8)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_UfPlaca",   "C", 256, 288, 26,  "!", "XX", 2)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Cidade",    "C", 279, 139, 175, "!")
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Endereco",  "C", 302, 139, 364, "!")
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Estado",    "C", 302, 536, 26,  "", "XX", 2)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Obss",      "C", 325, 139, 423, "!", "", 40)

        *-- Volumes
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Quantidade", "N", 348, 139, 80, "K", "999999")
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Especie",    "C", 348, 314, 80, "", "", 10)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Marca",      "C", 348, 482, 80, "K!", "", 10)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Numero",     "C", 371, 139, 80, "K!", "", 10)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_PesoLiq",    "N", 371, 314, 80)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_PesoBruto",  "N", 371, 482, 80)

        *-- Declaracao de importacao
        THIS.AdicionarCampo(loc_oPg, "txt_4c_DI",         "C", 400, 139, 80, "K!", "", 10)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_DRegDI",     "D", 400, 314, 80, "D")
        THIS.AdicionarCampo(loc_oPg, "txt_4c_DDesemb",    "D", 400, 483, 80, "D")
    ENDPROC

    *===========================================================================
    * ConfigurarBotoesImpostos - 8 botoes de NF-e/DANFE em cnt_4c_Botoes
    * Legado: 75x80, Comic Sans MS bold italic, ForeColor 90,90,90, Left/Top
    * absolutos 624..850 / 251 e 331 -> relativos ao container (Left 624, Top 251).
    * Picture transcrito do SCX (arquivos conferidos em vbmp\).
    * Botao avulso (fora de CommandGroup) com Picture: Themes=.T. + DisabledPicture.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesImpostos()
        LOCAL loc_oCnt

        loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes

        *-- Linha 1 (Top 251 -> 0)
        THIS.AdicionarBotaoNfe(loc_oCnt, "cmd_4c_Fwbtnm7",    0,   0,   "Gerar NF-e", "geral_processar_60.jpg", 7, "")
        THIS.AdicionarBotaoNfe(loc_oCnt, "cmd_4c_ImpEtiqueta", 76,  0,   "\<Etiquetas", "geral_etiqueta_qr_60.jpg", 8, ;
            "Impress" + CHR(227) + "o de Etiquetas")
        THIS.AdicionarBotaoNfe(loc_oCnt, "cmd_4c_Fwbtnm4",    151, 0,   "Carta de Corre" + CHR(231) + CHR(227) + "o", "geral_subnivel_60.jpg", 8, ;
            "Cria e emite Carta de Corre" + CHR(231) + CHR(227) + "o para esta Nota Fiscal.")
        THIS.AdicionarBotaoNfe(loc_oCnt, "cmd_4c_Fwbtnm6",    226, 0,   "Gerar XML", "geral_pasta_60.jpg", 7, "")

        *-- Linha 2 (Top 331 -> 80)
        THIS.AdicionarBotaoNfe(loc_oCnt, "cmd_4c_Fwbtnm3",    0,   80,  "Cancela Nota", "cadastro_cancelar_60.jpg", 8, "Cancela Nota Fiscal")
        THIS.AdicionarBotaoNfe(loc_oCnt, "cmd_4c_Fwbtnm1",    76,  80,  "Reimprime o DANFE", "geral_impressora_60.jpg", 8, ;
            "Reimprime: Danfe de NF, CFe de SAT e NFCe, Carn" + CHR(234) + " de ECF")
        THIS.AdicionarBotaoNfe(loc_oCnt, "cmd_4c_Fwbtnm2",    151, 80,  "e-mail com TXT e XML", "geral_envelope_60.jpg", 8, "")
        THIS.AdicionarBotaoNfe(loc_oCnt, "cmd_4c_Fwbtnm5",    226, 80,  "Executa Processos NFCe", "geral_subnivel_60.jpg", 8, ;
            "Envia NFCe que estava em conting" + CHR(234) + "ncia OFFLine (pasta CTG) e baixa os xmls emitidos no m" + CHR(234) + ;
            "s anterior " + CHR(224) + " data de hoje na pasta configurada na tag <PathXMLCompleto>.")
    ENDPROC

    *===========================================================================
    * AdicionarBotaoNfe - Botao 75x80 padrao da barra de NF-e
    *===========================================================================
    PROTECTED PROCEDURE AdicionarBotaoNfe(par_oPai, par_cNome, par_nLeft, par_nTop, par_cCaption, par_cImagem, par_nFonte, par_cDica)
        LOCAL loc_oBotao, loc_cImagem

        loc_cImagem = gc_4c_CaminhoIcones + par_cImagem

        par_oPai.AddObject(par_cNome, "CommandButton")
        loc_oBotao = EVALUATE("par_oPai." + par_cNome)

        WITH loc_oBotao
            .Top       = par_nTop
            .Left      = par_nLeft
            .Width     = 75
            .Height    = 80
            .Caption   = par_cCaption
            .FontName  = "Comic Sans MS"
            .FontSize  = par_nFonte
            .FontBold  = .T.
            .FontItalic = .T.
            .FontShadow = .T.
            .WordWrap  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes    = .T.
            .Picture   = loc_cImagem
            .DisabledPicture = loc_cImagem
            .MousePointer = 15
            IF !EMPTY(par_cDica)
                .ToolTipText = par_cDica
            ENDIF
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarBotaoRetornar - Botao "Retornar" (ok do legado: Top=2, Left=923,
    * Cancel=.T., cadastro_sair_60.jpg). Left=6/Top=2 relativos a cnt_4c_BotoesAcao
    * (container em Left=917). Fecha o form (ESC tambem).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarBotaoRetornar()
        LOCAL loc_cImagem

        loc_cImagem = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"

        THIS.cnt_4c_BotoesAcao.AddObject("cmd_4c_Retornar", "CommandButton")
        WITH THIS.cnt_4c_BotoesAcao.cmd_4c_Retornar
            .Top       = 2
            .Left      = 6
            .Width     = 75
            .Height    = 75
            .Caption   = "Retornar"
            .FontName  = "Comic Sans MS"
            .FontSize  = 8
            .FontBold  = .T.
            .FontItalic = .T.
            .FontShadow = .T.
            .WordWrap  = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes    = .T.
            .Picture   = loc_cImagem
            .DisabledPicture = loc_cImagem
            .Cancel    = .T.
            .MousePointer = 15
            .Visible   = .T.
        ENDWITH

        BINDEVENT(THIS.cnt_4c_BotoesAcao.cmd_4c_Retornar, "Click", THIS, "BtnRetornarClick")
    ENDPROC

    *===========================================================================
    * BtnRetornarClick - ok.Click do legado: devolve o controle a ficha
    * chamadora. PUBLIC (BINDEVENT).
    *===========================================================================
    PROCEDURE BtnRetornarClick()
        LOCAL loc_lLiberar

        *-- ok.Click do legado: em INSERIR/ALTERAR valida e grava antes de devolver
        *-- o controle a ficha; nos demais modos so devolve.
        loc_lLiberar = THIS.BtnSalvarClick()

        IF loc_lLiberar
            THIS.LiberarFichaPai()
            THIS.Release()
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Valida e grava (parte "gravar" do ok.Click legado).
    * Devolve .T. quando pode devolver o controle a ficha: modo somente-leitura
    * (nada a gravar) ou gravacao concluida. .F. mantem a tela aberta.
    * PUBLIC: chamado pelo BtnRetornarClick e pelo harness de teste.
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_lOk, loc_oErro

        loc_lOk = .T.

        IF VARTYPE(THIS.this_oBusinessObject) = "O" AND THIS.OperacaoEditavel()
            loc_lOk = .F.

            TRY
                IF THIS.FormParaBO()
                    IF THIS.this_oBusinessObject.Salvar()
                        THIS.AplicarRetornoAoMovimento()
                        loc_lOk = .T.
                    ELSE
                        *-- Salvar() ja exibiu a falha (ExibirFalha); so devolve o foco
                        THIS.FocarCampo(THIS.this_oBusinessObject.this_cCampoFoco)
                    ENDIF
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Formsigopfis.BtnSalvarClick")
            ENDTRY
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Descarta o que foi digitado e devolve a ficha sem gravar.
    * O legado so tem o ok (que grava); este eh o caminho de descarte usado por
    * quem fecha a tela sem confirmar. Nao toca no movimento da ficha.
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                =THIS.this_oBusinessObject.CancelarEdicao()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Formsigopfis.BtnCancelarClick")
        ENDTRY

        THIS.LiberarFichaPai()
        THIS.Release()
    ENDPROC

    *-- Encerrar = Retornar (mesmo caminho do ok legado: grava em edicao, so devolve nos demais)
    PROCEDURE BtnEncerrarClick()
        THIS.BtnRetornarClick()
    ENDPROC

    *-- Buscar = reler do banco o registro fiscal do movimento no modo corrente
    PROCEDURE BtnBuscarClick()
        RETURN THIS.CarregarLista()
    ENDPROC

    *===========================================================================
    * CarregarLista - Rele o registro fiscal (SigMvNfi) do movimento e reaplica
    * o modo corrente. O form nao tem grade: "lista" aqui eh o registro unico.
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_cModo, loc_lOk

        loc_lOk = .F.
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_cModo = UPPER(ALLTRIM(THIS.this_oBusinessObject.this_cOpEscolha))
            IF !INLIST(loc_cModo, "INSERIR", "ALTERAR", "EXCLUIR", "PROCURAR")
                loc_cModo = "PROCURAR"
            ENDIF
            loc_lOk = THIS.IniciarModo(loc_cModo)
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *===========================================================================
    * LimparCampos - Zera os campos das duas abas e do cabecalho
    * (TextBox pelo tipo do Value, ComboBox sem selecao, OptionGroup no 1o botao).
    *===========================================================================
    PROCEDURE LimparCampos()
        THIS.LimparControles(THIS)
        THIS.Refresh()
    ENDPROC

    PROCEDURE LimparControles(par_oContainer)
        LOCAL loc_nI, loc_nP, loc_oObjeto, loc_cBase

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                loc_cBase = UPPER(loc_oObjeto.BaseClass)

                DO CASE
                    CASE loc_cBase == "TEXTBOX"
                        DO CASE
                            CASE VARTYPE(loc_oObjeto.Value) = "N"
                                loc_oObjeto.Value = 0
                            CASE VARTYPE(loc_oObjeto.Value) = "D"
                                loc_oObjeto.Value = {}
                            OTHERWISE
                                loc_oObjeto.Value = ""
                        ENDCASE

                    CASE loc_cBase == "COMBOBOX"
                        loc_oObjeto.ListIndex = 0

                    CASE loc_cBase == "OPTIONGROUP"
                        loc_oObjeto.Value = 1

                    CASE loc_cBase == "PAGEFRAME"
                        FOR loc_nP = 1 TO loc_oObjeto.PageCount
                            THIS.LimparControles(loc_oObjeto.Pages(loc_nP))
                        ENDFOR

                    CASE loc_cBase == "CONTAINER" OR loc_cBase == "PAGE"
                        THIS.LimparControles(loc_oObjeto)
                ENDCASE
            ENDIF
        ENDFOR
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Estado dos botoes conforme o modo (Op_Escolha).
    * Legado: ImpEtiqueta.When = (Op_Escolha # 'PROCURAR'); Retornar sempre ativo.
    * Chamado no funil AlternarPagina (regra #40).
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_cOp

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_cOp = UPPER(ALLTRIM(THIS.this_oBusinessObject.this_cOpEscolha))
            THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes.cmd_4c_ImpEtiqueta.Enabled = (loc_cOp != "PROCURAR")
        ENDIF

        THIS.cnt_4c_BotoesAcao.cmd_4c_Retornar.Enabled = .T.
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - FASE 5 (parte 1 dos campos restantes)
    * O SIGOPFIS nao tem Page "Dados" de CRUD: os campos restantes sao
    *   (a) o cabecalho da ficha, filhos DIRETOS do form (Nota/Serie/Especie/
    *       Emissao/Saida/Selo/CFOP), e
    *   (b) a aba Servicos (Page2). Nesta fase: bloco ESQUERDO da aba Servicos
    *       (tributacao, prestacao, beneficio, servico municipal, deducoes,
    *       descontos, retencoes, ISS retido, tipo de nota). O bloco direito
    *       (ISS/IRRF/INSS/PIS/CSSL/COFINS/total) fica para a fase seguinte.
    * Sem faixa nem compensacao de Top: legado em coordenadas absolutas.
    *===========================================================================
    PROCEDURE ConfigurarPaginaDados()
        THIS.ConfigurarCamposCabecalho()
        THIS.ConfigurarListasServicos()
        THIS.ConfigurarServicosEsquerda()
        THIS.ConfigurarServicosDireita()
        THIS.ConfigurarBindsLookup()
        THIS.AtualizarDependentesLookup()
    ENDPROC

    *===========================================================================
    * ConfigurarCamposCabecalho - Campos da ficha fora do PageFrame
    * Posicoes EXATAS do SCX (Top 82..149). Labels antes dos campos.
    * ControlSource do legado (crSigMvNfi.*) vira property do BO via FormParaBO.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarCamposCabecalho()
        LOCAL loc_cSaida, loc_cEmissao

        loc_cSaida   = "Sa" + CHR(237) + "da"
        loc_cEmissao = "Emiss" + CHR(227) + "o"

        THIS.AdicionarRotulo(THIS, "lbl_4c_Label5",  "S" + CHR(233) + "rie", 82, 140)
        THIS.AdicionarRotulo(THIS, "lbl_4c_Label1",  "Nota Fiscal", 82, 184)
        THIS.AdicionarRotulo(THIS, "lbl_4c_Label6",  "Esp" + CHR(233) + "cie", 82, 257)
        THIS.AdicionarRotulo(THIS, "lbl_4c__Emissao", loc_cEmissao, 82, 320)
        THIS.AdicionarRotulo(THIS, "lbl_4c_Label4",  loc_cSaida, 82, 410)
        THIS.AdicionarRotulo(THIS, "lbl_4c_Say_Selo", "Selo", 82, 500)
        THIS.AdicionarRotulo(THIS, "lbl_4c_Label3",  "CFOP Movimenta" + CHR(231) + CHR(227) + "o :", 125, 29)
        THIS.AdicionarRotulo(THIS, "lbl_4c_Label50", "CFOP Substitui" + CHR(231) + CHR(227) + "o :", 149, 40)

        *-- Serie: char(8) no banco, MaxLength = 3 do SCX
        THIS.AdicionarCampo(THIS, "txt_4c_Serie",   "C", 96, 140, 34, "", "", 3)
        THIS.AdicionarCampo(THIS, "txt_4c_Nota",    "C", 96, 184, 63, "", "999999")
        THIS.AdicionarCampo(THIS, "txt_4c_Especie", "C", 96, 257, 53, "", "", 6)
        THIS.AdicionarCampo(THIS, "txt_4c_Emissao", "D", 96, 320, 80)
        THIS.AdicionarCampo(THIS, "txt_4c_Saidas",  "D", 96, 410, 80, "E", "99/99/9999")
        THIS.AdicionarCampo(THIS, "txt_4c_Selo",    "N", 96, 500, 80, "", "9999999999")

        THIS.AdicionarCampo(THIS, "txt_4c_ClFiscal",  "C", 121, 140, 80, "K", "", 10)
        THIS.AdicionarCampo(THIS, "txt_4c_DClFiscal", "C", 121, 224, 430, "K")
        THIS.AdicionarCampo(THIS, "txt_4c_CfoSubs",   "C", 146, 140, 80, "", "", 10)
        THIS.AdicionarCampo(THIS, "txt_4c_DCfoSub",   "C", 146, 224, 430)

        *-- Altura 23 (SCX) e fundo branco quando habilitado; Saida: MaxLength 10
        WITH THIS
            .txt_4c_Serie.Height = 23
            .txt_4c_Nota.Height = 23
            .txt_4c_Especie.Height = 23
            .txt_4c_Emissao.Height = 23
            .txt_4c_Saidas.Height = 23
            .txt_4c_Saidas.MaxLength = 10
            .txt_4c_Selo.Height = 23
            .txt_4c_ClFiscal.Height = 23
            .txt_4c_DClFiscal.Height = 23
            .txt_4c_CfoSubs.Height = 23
            .txt_4c_DCfoSub.Height = 23
        ENDWITH

        *-- Get_CfoSubs / Get_DCfoSub: When = .F. no legado (somente leitura)
        THIS.txt_4c_CfoSubs.ReadOnly = .T.
        THIS.txt_4c_DCfoSub.ReadOnly = .T.
    ENDPROC

    *===========================================================================
    * ConfigurarListasServicos - Cursores das listas dos combos da aba Servicos
    * Legado (Init): crTpTrib (cidade = RIO DE JANEIRO usa a tabela de 6 itens
    * numerados; demais usam a lista com letras) e crTiponfs (21 tipos).
    * Os cursores sao proprios do form (nao compartilhados com grade).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarListasServicos()
        LOCAL loc_lRio, loc_nI, loc_aTipos[21]

        loc_lRio = .F.
        IF USED("CrSigCdEmp")
            IF TYPE("CrSigCdEmp.cidas") = "C"
                loc_lRio = (ALLTRIM(UPPER(CrSigCdEmp.cidas)) == "RIO DE JANEIRO")
            ENDIF
        ENDIF

        IF USED("cursor_4c_TpTrib")
            USE IN cursor_4c_TpTrib
        ENDIF
        SET NULL ON
        CREATE CURSOR cursor_4c_TpTrib (Descrs C(50))
        SET NULL OFF

        IF loc_lRio
            INSERT INTO cursor_4c_TpTrib (Descrs) VALUES ("01-No Munic" + CHR(237) + "pio")
            INSERT INTO cursor_4c_TpTrib (Descrs) VALUES ("02-Fora do Municipio")
            INSERT INTO cursor_4c_TpTrib (Descrs) VALUES ("03-Isenta")
            INSERT INTO cursor_4c_TpTrib (Descrs) VALUES ("04-Imune")
            INSERT INTO cursor_4c_TpTrib (Descrs) VALUES ("05-Suspensa por decis" + CHR(227) + "o Judicial")
            INSERT INTO cursor_4c_TpTrib (Descrs) VALUES ("06-Suspensa por decis" + CHR(227) + "o /administrativa")
        ELSE
            INSERT INTO cursor_4c_TpTrib (Descrs) VALUES ("T - Opera" + CHR(231) + CHR(227) + "o Normal")
            INSERT INTO cursor_4c_TpTrib (Descrs) VALUES ("I - Isenta ou N" + CHR(227) + "o Tribut" + CHR(225) + "vel no Munic" + CHR(237) + "pio")
            INSERT INTO cursor_4c_TpTrib (Descrs) VALUES ("F - Isenta ou N" + CHR(227) + "o Tribut" + CHR(225) + "vel em Outro Munic" + CHR(237) + "pio")
            INSERT INTO cursor_4c_TpTrib (Descrs) VALUES ("C - Cancelado")
            INSERT INTO cursor_4c_TpTrib (Descrs) VALUES ("E - Extraviado")
            INSERT INTO cursor_4c_TpTrib (Descrs) VALUES ("J - ISS Suspenso por Decis" + CHR(227) + "o Judicial")
        ENDIF

        IF USED("cursor_4c_TipoNfs")
            USE IN cursor_4c_TipoNfs
        ENDIF
        SET NULL ON
        CREATE CURSOR cursor_4c_TipoNfs (Descrs C(50))
        SET NULL OFF

        loc_aTipos[1]  = "01-NF de Servi" + CHR(231) + "o"
        loc_aTipos[2]  = "02-NF Fatura de Servi" + CHR(231) + "o"
        loc_aTipos[3]  = "03-Bilhete de Ingresso"
        loc_aTipos[4]  = "04-NF Simplificada de Servi" + CHR(231) + "o"
        loc_aTipos[5]  = "05-NF de Entrada"
        loc_aTipos[6]  = "06-NF Remessa de Material e Equipamento"
        loc_aTipos[7]  = "07-Cupom de M" + CHR(225) + "quina Registradora"
        loc_aTipos[8]  = "08-Carn" + CHR(234) + " de Pagamento"
        loc_aTipos[9]  = "09-Bilhete Eletr" + CHR(244) + "nico de Ingressos"
        loc_aTipos[10] = "10-Nota Fiscal de Entrada e Servi" + CHR(231) + "o"
        loc_aTipos[11] = "11-Rol de Lavanderia"
        loc_aTipos[12] = "12-Nota de Hospedagem"
        loc_aTipos[13] = "13-Cupom de Estacionamento"
        loc_aTipos[14] = "14-NF Conjunta Estadual"
        loc_aTipos[15] = "15-NF Conjunta Federal"
        loc_aTipos[16] = "16-Conhecimento de Transporte Conjunto Estadual"
        loc_aTipos[17] = "17-Emissor de Cupons Fiscais - ECF"
        loc_aTipos[18] = "18-Recibo"
        loc_aTipos[19] = "19-NF Sa" + CHR(237) + "da de Mercadoria"
        loc_aTipos[20] = "20-NF de Estacionamento"
        loc_aTipos[21] = "99-Fora do Pa" + CHR(237) + "s"

        FOR loc_nI = 1 TO 21
            INSERT INTO cursor_4c_TipoNfs (Descrs) VALUES (loc_aTipos[loc_nI])
        ENDFOR
        *-- Listas de beneficio fiscal (fBeneficio_RJ) e de codigo de servico
        *-- municipal (fCodMunicipal): o legado as monta por funcoes que nao
        *-- existem no acervo e nao ha tabela no schema. Os cursores nascem com
        *-- a estrutura do legado (codigos / descrs); sem linhas, o campo mantem
        *-- o codigo digitado e o lookup nao abre picker vazio.
        IF USED("cursor_4c_Beneficio")
            USE IN cursor_4c_Beneficio
        ENDIF
        SET NULL ON
        CREATE CURSOR cursor_4c_Beneficio (codigos C(3), descrs C(80))
        SET NULL OFF

        IF USED("cursor_4c_SrvMun")
            USE IN cursor_4c_SrvMun
        ENDIF
        SET NULL ON
        CREATE CURSOR cursor_4c_SrvMun (codigos C(8), descrs C(80))
        SET NULL OFF

        SELECT cursor_4c_TpTrib
        GO TOP
        SELECT cursor_4c_TipoNfs
        GO TOP
    ENDPROC

    *===========================================================================
    * ConfigurarServicosEsquerda - Bloco esquerdo da aba Servicos (Page2)
    * Posicoes EXATAS do SCX (Page2; sem compensacao). Combos em Courier New.
    * Tipo de Tributacao / Tipo Nota: ListIndex 1-based (colunas numericas).
    * Op_IssRetido: Value = issretidos + 1 (Nao = 1, Sim = 2).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarServicosEsquerda()
        LOCAL loc_oPg, loc_cMoeda

        loc_oPg    = THIS.pgf_4c_Paginas.Page2
        loc_cMoeda = "999,999,999.99"

        loc_oPg.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Labels
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label23", "Tipo de Tributa" + CHR(231) + CHR(227) + "o de Servi" + CHR(231) + "os :", 54, 49, 156, 15)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label3",  "Presta" + CHR(231) + CHR(227) + "o Servi" + CHR(231) + "os :", 82, 105)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label1",  "C" + CHR(243) + "digo do Benef" + CHR(237) + "cio Fiscal :", 109, 73)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label2",  "C" + CHR(243) + "digo do Servi" + CHR(231) + "o Municipal :", 136, 64)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label4",  "Dedu" + CHR(231) + CHR(245) + "es :", 163, 149)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label5",  "Desconto Condicionado :", 190, 84)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label6",  "Desconto Incondicionado :", 215, 76)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label7",  "Outras Reten" + CHR(231) + CHR(245) + "es :", 243, 109)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label8",  "ISS Retido :", 271, 146)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label9",  "Tipo Nota Convencional :", 301, 83, 122, 15)

        *-- Tipo de tributacao (combo sobre cursor_4c_TpTrib)
        loc_oPg.AddObject("cbo_4c_Tptribsers", "ComboBox")
        WITH loc_oPg.cbo_4c_Tptribsers
            .RowSourceType = 2
            .RowSource     = "cursor_4c_TpTrib.Descrs"
            .Style         = 2
            .Top           = 50
            .Left          = 211
            .Width         = 288
            .Height        = 23
            .FontName      = "Courier New"
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .DisabledBackColor = RGB(238, 238, 238)
            .DisabledForeColor = RGB(0, 0, 128)
            .Visible       = .T.
        ENDWITH

        *-- Prestacao: UF (lookup SigCdUfs) e municipio (lookup SigCdMun)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Uf",  "C", 78, 211, 65, "!", "", 2)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Mun", "C", 78, 279, 220, "", "", 40)

        *-- Beneficio fiscal: codigo char(3) + descricao
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Cbene", "C", 105, 211, 65, "", "", 3)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Dbene", "C", 105, 279, 220)

        *-- Servico municipal: codigo (ate 8 com pontos; coluna char(6)) + descricao
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Csrvfis", "C", 132, 211, 65, "", "", 8)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Dsrvfis", "C", 132, 279, 220)

        *-- Valores
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Vdedu",      "N", 159, 211, 110, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Vdscc",      "N", 186, 211, 110, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Vdsvi",      "N", 214, 211, 110, "", loc_cMoeda)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Outretens",  "N", 242, 211, 110, "", loc_cMoeda)

        *-- ISS Retido (OptionGroup: Nao / Sim; grava indice - 1)
        loc_oPg.AddObject("opt_4c_IssRetido", "OptionGroup")
        WITH loc_oPg.opt_4c_IssRetido
            .ButtonCount = 2
            .BackStyle   = 0
            .BorderStyle = 1
            .BorderColor = RGB(90, 90, 90)
            .SpecialEffect = 1
            .Top         = 270
            .Left        = 211
            .Width       = 110
            .Height      = 23
            .Value       = 1
            WITH .Buttons(1)
                .Caption   = "N" + CHR(227) + "o"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Alignment = 0
                .Left      = 5
                .Top       = 4
                .AutoSize  = .T.
            ENDWITH
            WITH .Buttons(2)
                .Caption   = "Sim"
                .FontSize  = 8
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Left      = 51
                .Top       = 4
                .AutoSize  = .T.
            ENDWITH
            .Visible     = .T.
        ENDWITH

        *-- Tipo de nota convencional (combo sobre cursor_4c_TipoNfs)
        loc_oPg.AddObject("cbo_4c_Tiponfs", "ComboBox")
        WITH loc_oPg.cbo_4c_Tiponfs
            .RowSourceType = 2
            .RowSource     = "cursor_4c_TipoNfs.Descrs"
            .Style         = 2
            .Top           = 298
            .Left          = 211
            .Width         = 288
            .Height        = 23
            .FontName      = "Courier New"
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .DisabledBackColor = RGB(238, 238, 238)
            .DisabledForeColor = RGB(0, 0, 128)
            .Visible       = .T.
        ENDWITH

        *-- Altura 23 do SCX nos campos desta aba
        WITH loc_oPg
            .txt_4c_Uf.Height = 23
            .txt_4c_Mun.Height = 23
            .txt_4c_Cbene.Height = 23
            .txt_4c_Dbene.Height = 23
            .txt_4c_Csrvfis.Height = 23
            .txt_4c_Dsrvfis.Height = 23
            .txt_4c_Vdedu.Height = 23
            .txt_4c_Vdscc.Height = 23
            .txt_4c_Vdsvi.Height = 23
            .txt_4c_Outretens.Height = 23
        ENDWITH
    ENDPROC

    *===========================================================================
    * ConfigurarServicosDireita - Bloco direito da aba Servicos (Page2)
    * Retencoes (ISS/IRRF/INSS/PIS/CSSL/COFINS) e total de impostos.
    * Fwget1..6 e set_total tem When = .F. no legado: somente leitura.
    * Posicoes EXATAS do SCX; separador Shape4 em Top=212 / Left=567.
    *===========================================================================
    PROCEDURE ConfigurarServicosDireita()
        LOCAL loc_oPg, loc_cMascara, loc_aCampos[7], loc_nI

        loc_oPg      = THIS.pgf_4c_Paginas.Page2
        loc_cMascara = "9999999999.99"

        loc_oPg.AddObject("shp_4c_Shape4", "Shape")
        WITH loc_oPg.shp_4c_Shape4
            .Top         = 212
            .Left        = 567
            .Width       = 233
            .Height      = 3
            .BackStyle   = 0
            .BorderColor = RGB(90, 90, 90)
            .Visible     = .T.
        ENDWITH

        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label10", "ISS :",    54, 650)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label11", "IRRF :",   82, 642)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label12", "INSS :",  109, 643)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label13", "PIS :",   136, 650)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label14", "CSSL :",  163, 642)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label15", "COFINS :", 190, 628)
        THIS.AdicionarRotulo(loc_oPg, "lbl_4c_Label16", "TOTAL IMPOSTOS :", 222, 579)

        THIS.AdicionarCampo(loc_oPg, "txt_4c_Fwget1",    "N",  50, 689, 111, "", loc_cMascara)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Fwget2",    "N",  78, 689, 111, "", loc_cMascara)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Fwget3",    "N", 105, 689, 111, "", loc_cMascara)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Fwget4",    "N", 132, 689, 111, "", loc_cMascara)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Fwget5",    "N", 159, 689, 111, "", loc_cMascara)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Fwget6",    "N", 186, 689, 111, "", loc_cMascara)
        THIS.AdicionarCampo(loc_oPg, "txt_4c_Set_total", "N", 218, 689, 111, "", loc_cMascara)

        loc_aCampos[1] = "txt_4c_Fwget1"
        loc_aCampos[2] = "txt_4c_Fwget2"
        loc_aCampos[3] = "txt_4c_Fwget3"
        loc_aCampos[4] = "txt_4c_Fwget4"
        loc_aCampos[5] = "txt_4c_Fwget5"
        loc_aCampos[6] = "txt_4c_Fwget6"
        loc_aCampos[7] = "txt_4c_Set_total"

        FOR loc_nI = 1 TO 7
            WITH EVALUATE("loc_oPg." + loc_aCampos[loc_nI])
                .Height            = 23
                .Alignment         = 3
                .ReadOnly          = .T.
                .DisabledBackColor = RGB(255, 255, 255)
            ENDWITH
        ENDFOR
    ENDPROC

    *===========================================================================
    * ConfigurarBindsLookup - Liga os lookups do legado (Valid do campo).
    * LostFocus = Valid do legado (ao SAIR do campo); KeyPress so abre o picker
    * em F4 (115). Handlers PUBLIC. Sem BINDEVENT em "Valid" (nao dispara).
    *===========================================================================
    PROCEDURE ConfigurarBindsLookup()
        LOCAL loc_oP1, loc_oP2

        loc_oP1 = THIS.pgf_4c_Paginas.Page1
        loc_oP2 = THIS.pgf_4c_Paginas.Page2

        *-- Cabecalho da ficha
        BINDEVENT(THIS.txt_4c_Serie,     "LostFocus", THIS, "SerieLostFocus")
        BINDEVENT(THIS.txt_4c_Serie,     "KeyPress",  THIS, "SerieKeyPress")
        BINDEVENT(THIS.txt_4c_Especie,   "LostFocus", THIS, "EspecieLostFocus")
        BINDEVENT(THIS.txt_4c_Especie,   "KeyPress",  THIS, "EspecieKeyPress")
        BINDEVENT(THIS.txt_4c_ClFiscal,  "LostFocus", THIS, "ClFiscalLostFocus")
        BINDEVENT(THIS.txt_4c_ClFiscal,  "KeyPress",  THIS, "ClFiscalKeyPress")
        BINDEVENT(THIS.txt_4c_DClFiscal, "LostFocus", THIS, "DClFiscalLostFocus")
        BINDEVENT(THIS.txt_4c_DClFiscal, "KeyPress",  THIS, "DClFiscalKeyPress")

        *-- Aba Impostos (transporte)
        BINDEVENT(loc_oP1.txt_4c_Transp,  "LostFocus", THIS, "TranspLostFocus")
        BINDEVENT(loc_oP1.txt_4c_Transp,  "KeyPress",  THIS, "TranspKeyPress")
        BINDEVENT(loc_oP1.txt_4c_Nome,    "LostFocus", THIS, "NomeTranspLostFocus")
        BINDEVENT(loc_oP1.txt_4c_Nome,    "KeyPress",  THIS, "NomeTranspKeyPress")
        BINDEVENT(loc_oP1.txt_4c_UfPlaca, "LostFocus", THIS, "UfPlacaLostFocus")
        BINDEVENT(loc_oP1.txt_4c_UfPlaca, "KeyPress",  THIS, "UfPlacaKeyPress")

        *-- Aba Servicos
        BINDEVENT(loc_oP2.txt_4c_Uf,      "LostFocus", THIS, "UfServLostFocus")
        BINDEVENT(loc_oP2.txt_4c_Uf,      "KeyPress",  THIS, "UfServKeyPress")
        BINDEVENT(loc_oP2.txt_4c_Mun,     "LostFocus", THIS, "MunLostFocus")
        BINDEVENT(loc_oP2.txt_4c_Mun,     "KeyPress",  THIS, "MunKeyPress")
        BINDEVENT(loc_oP2.txt_4c_Cbene,   "LostFocus", THIS, "CbeneLostFocus")
        BINDEVENT(loc_oP2.txt_4c_Cbene,   "KeyPress",  THIS, "CbeneKeyPress")
        BINDEVENT(loc_oP2.txt_4c_Dbene,   "LostFocus", THIS, "DbeneLostFocus")
        BINDEVENT(loc_oP2.txt_4c_Dbene,   "KeyPress",  THIS, "DbeneKeyPress")
        BINDEVENT(loc_oP2.txt_4c_Csrvfis, "LostFocus", THIS, "CsrvfisLostFocus")
        BINDEVENT(loc_oP2.txt_4c_Csrvfis, "KeyPress",  THIS, "CsrvfisKeyPress")
        BINDEVENT(loc_oP2.txt_4c_Dsrvfis, "LostFocus", THIS, "DsrvfisLostFocus")
        BINDEVENT(loc_oP2.txt_4c_Dsrvfis, "KeyPress",  THIS, "DsrvfisKeyPress")
    ENDPROC

    *-- Handlers de evento (PUBLIC). LostFocus = Valid; KeyPress so em F4 (115).
    PROCEDURE SerieLostFocus()
        THIS.ExecutarLookup("ValidarSerie", .F.)
    ENDPROC

    PROCEDURE SerieKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarSerie", .T.)
        ENDIF
    ENDPROC

    PROCEDURE EspecieLostFocus()
        THIS.ExecutarLookup("ValidarEspecie", .F.)
    ENDPROC

    PROCEDURE EspecieKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarEspecie", .T.)
        ENDIF
    ENDPROC

    PROCEDURE ClFiscalLostFocus()
        THIS.ExecutarLookup("ValidarClFiscal", .F.)
    ENDPROC

    PROCEDURE ClFiscalKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarClFiscal", .T.)
        ENDIF
    ENDPROC

    PROCEDURE DClFiscalLostFocus()
        THIS.ExecutarLookup("ValidarDClFiscal", .F.)
    ENDPROC

    PROCEDURE DClFiscalKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarDClFiscal", .T.)
        ENDIF
    ENDPROC

    PROCEDURE TranspLostFocus()
        THIS.ExecutarLookup("ValidarTransp", .F.)
    ENDPROC

    PROCEDURE TranspKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarTransp", .T.)
        ENDIF
    ENDPROC

    PROCEDURE NomeTranspLostFocus()
        THIS.ExecutarLookup("ValidarNomeTransp", .F.)
    ENDPROC

    PROCEDURE NomeTranspKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarNomeTransp", .T.)
        ENDIF
    ENDPROC

    PROCEDURE UfPlacaLostFocus()
        THIS.ExecutarLookup("ValidarUfPlaca", .F.)
    ENDPROC

    PROCEDURE UfPlacaKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarUfPlaca", .T.)
        ENDIF
    ENDPROC

    PROCEDURE UfServLostFocus()
        THIS.ExecutarLookup("ValidarUfServ", .F.)
    ENDPROC

    PROCEDURE UfServKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarUfServ", .T.)
        ENDIF
    ENDPROC

    PROCEDURE MunLostFocus()
        THIS.ExecutarLookup("ValidarMun", .F.)
    ENDPROC

    PROCEDURE MunKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarMun", .T.)
        ENDIF
    ENDPROC

    PROCEDURE CbeneLostFocus()
        THIS.ExecutarLookup("ValidarCbene", .F.)
    ENDPROC

    PROCEDURE CbeneKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarCbene", .T.)
        ENDIF
    ENDPROC

    PROCEDURE DbeneLostFocus()
        THIS.ExecutarLookup("ValidarDbene", .F.)
    ENDPROC

    PROCEDURE DbeneKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarDbene", .T.)
        ENDIF
    ENDPROC

    PROCEDURE CsrvfisLostFocus()
        THIS.ExecutarLookup("ValidarCsrvfis", .F.)
    ENDPROC

    PROCEDURE CsrvfisKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarCsrvfis", .T.)
        ENDIF
    ENDPROC

    PROCEDURE DsrvfisLostFocus()
        THIS.ExecutarLookup("ValidarDsrvfis", .F.)
    ENDPROC

    PROCEDURE DsrvfisKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.ExecutarLookup("ValidarDsrvfis", .T.)
        ENDIF
    ENDPROC

    *===========================================================================
    * ExecutarLookup - Funil unico dos lookups: guarda de reentrancia (o picker
    * eh MODAL, tira o foco e redispara o LostFocus) e gate de modo (When do
    * legado: so INSERIR/ALTERAR). A flag eh liberada DEPOIS do ENDTRY.
    *===========================================================================
    PROCEDURE ExecutarLookup(par_cMetodo, par_lForcar)
        LOCAL loc_lExecutar, loc_oErro, loc_cArg

        loc_lExecutar = (!THIS.this_lEmLookup AND THIS.OperacaoEditavel())

        IF loc_lExecutar
            THIS.this_lEmLookup = .T.
            loc_cArg = IIF(VARTYPE(par_lForcar) = "L" AND par_lForcar, ".T.", ".F.")

            TRY
                =EVALUATE("THIS." + par_cMetodo + "(" + loc_cArg + ")")
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Formsigopfis." + par_cMetodo)
            ENDTRY

            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    *-- Op_Escolha do legado: campos editaveis so em INSERIR/ALTERAR
    PROCEDURE OperacaoEditavel()
        LOCAL loc_lEditavel
        loc_lEditavel = .F.

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_lEditavel = INLIST(UPPER(ALLTRIM(THIS.this_oBusinessObject.this_cOpEscolha)), "INSERIR", "ALTERAR")
        ENDIF

        RETURN loc_lEditavel
    ENDPROC

    *-- When dos campos "descricao" que so editam com o codigo vazio
    PROCEDURE AtualizarDependentesLookup()
        THIS.pgf_4c_Paginas.Page1.txt_4c_Nome.ReadOnly   = !EMPTY(THIS.pgf_4c_Paginas.Page1.txt_4c_Transp.Value)
        THIS.pgf_4c_Paginas.Page2.txt_4c_Dbene.ReadOnly   = !EMPTY(THIS.pgf_4c_Paginas.Page2.txt_4c_Cbene.Value)
        THIS.pgf_4c_Paginas.Page2.txt_4c_Dsrvfis.ReadOnly = !EMPTY(THIS.pgf_4c_Paginas.Page2.txt_4c_Csrvfis.Value)
        THIS.txt_4c_DClFiscal.ReadOnly = !EMPTY(THIS.txt_4c_ClFiscal.Value)
    ENDPROC

    *===========================================================================
    * LerCampoAlias - Le campo de cursor da ficha (lista de aliases candidatos
    * separados por "|"). Cursor ausente/EOF/campo inexistente/NULL devolve o
    * padrao; coluna bit (logico) vira 1/0 quando o padrao eh numerico.
    *===========================================================================
    PROCEDURE LerCampoAlias(par_cAliases, par_cCampo, par_xPadrao)
        LOCAL loc_nI, loc_cAlias, loc_xValor, loc_lAchou, loc_nAliases
        LOCAL ARRAY loc_aAliases[1]

        loc_xValor  = par_xPadrao
        loc_lAchou  = .F.
        loc_nAliases = ALINES(loc_aAliases, STRTRAN(par_cAliases, "|", CHR(13)))

        FOR loc_nI = 1 TO loc_nAliases
            loc_cAlias = ALLTRIM(loc_aAliases[loc_nI])
            IF !loc_lAchou AND !EMPTY(loc_cAlias) AND USED(loc_cAlias)
                IF !EOF(loc_cAlias) AND TYPE(loc_cAlias + "." + par_cCampo) != "U"
                    loc_xValor = EVALUATE(loc_cAlias + "." + par_cCampo)
                    loc_lAchou = .T.
                ENDIF
            ENDIF
        ENDFOR

        IF !loc_lAchou OR ISNULL(loc_xValor)
            loc_xValor = par_xPadrao
        ELSE
            IF VARTYPE(loc_xValor) = "L" AND VARTYPE(par_xPadrao) = "N"
                loc_xValor = IIF(loc_xValor, 1, 0)
            ENDIF
        ENDIF

        RETURN loc_xValor
    ENDPROC

    PROCEDURE LerConfigOp(par_cCampo, par_xPadrao)
        RETURN THIS.LerCampoAlias(THIS.this_oBusinessObject.this_cCursorOperacao + "|crSigCdOpe", par_cCampo, par_xPadrao)
    ENDPROC

    PROCEDURE LerCampoMov(par_cCampo, par_xPadrao)
        RETURN THIS.LerCampoAlias(THIS.this_oBusinessObject.this_cCursorMov + "|TprMvCab", par_cCampo, par_xPadrao)
    ENDPROC

    *===========================================================================
    * ExisteExato - SELECT TOP 1 pelo valor exato (PADR com a largura da coluna;
    * char compara com blank-padding). Deixa a linha em cursor_4c_LkpExato:
    * quem chama le o que precisa e chama FecharExato(). par_cTabela aceita
    * subselect "(SELECT ...) alias".
    *===========================================================================
    PROCEDURE ExisteExato(par_cTabela, par_cCampo, par_nLargura, par_cValor, par_cExtra, par_cColunas)
        LOCAL loc_cSQL, loc_nResultado, loc_lAchou

        loc_lAchou = .F.
        THIS.FecharExato()

        loc_cSQL = "SELECT TOP 1 " + par_cColunas + " FROM " + par_cTabela + ;
            " WHERE " + par_cCampo + " = " + EscaparSQL(PADR(par_cValor, par_nLargura))
        IF VARTYPE(par_cExtra) = "C" AND !EMPTY(par_cExtra)
            loc_cSQL = loc_cSQL + " AND (" + par_cExtra + ")"
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LkpExato")
        IF loc_nResultado > 0 AND USED("cursor_4c_LkpExato")
            loc_lAchou = (RECCOUNT("cursor_4c_LkpExato") > 0)
        ENDIF

        RETURN loc_lAchou
    ENDPROC

    PROCEDURE FecharExato()
        IF USED("cursor_4c_LkpExato")
            USE IN cursor_4c_LkpExato
        ENDIF
    ENDPROC

    *===========================================================================
    * ResolverSimples - Lookup codigo unico: valor exato resolve sozinho; senao
    * abre o picker (prefixo digitado). Devolve .T. se resolveu e deixa o codigo
    * canonico (ALLTRIM) em par_oTxt. Nunca apaga o que o usuario digitou.
    *===========================================================================
    PROCEDURE ResolverSimples(par_cTabela, par_cCampoCod, par_nLargura, par_cCampoDesc, par_cTitulo, par_oTxt, par_cExtra)
        LOCAL loc_cValor, loc_lAchou

        loc_cValor = ALLTRIM(par_oTxt.Value)
        loc_lAchou = THIS.ExisteExato(par_cTabela, par_cCampoCod, par_nLargura, loc_cValor, par_cExtra, par_cCampoCod)

        IF loc_lAchou
            par_oTxt.Value = ALLTRIM(TratarNulo(EVALUATE("cursor_4c_LkpExato." + par_cCampoCod), ""))
        ENDIF
        THIS.FecharExato()

        IF !loc_lAchou
            loc_lAchou = THIS.AbrirLookupCanonico(par_cTabela, par_cCampoCod, par_cCampoDesc, ;
                par_cTitulo, loc_cValor, par_oTxt, .NULL., par_cExtra)
        ENDIF

        RETURN loc_lAchou
    ENDPROC

    *===========================================================================
    * Transportadora (SigPrTrp) - Get_Transp.Valid / Get_Nome.Valid do legado
    *===========================================================================
    PROCEDURE ValidarTransp(par_lForcar)
        LOCAL loc_oPg, loc_cValor, loc_lAchou

        loc_oPg    = THIS.pgf_4c_Paginas.Page1
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_Transp.Value)

        IF !EMPTY(loc_cValor) OR par_lForcar
            loc_lAchou = THIS.ExisteExato("SigPrTrp", "itras", 10, loc_cValor, "", "itras")
            THIS.FecharExato()

            IF !loc_lAchou
                loc_lAchou = THIS.AbrirLookupCanonico("SigPrTrp", "itras", "razaos", ;
                    "Sele" + CHR(231) + CHR(227) + "o", loc_cValor, ;
                    loc_oPg.txt_4c_Transp, loc_oPg.txt_4c_Nome)
            ENDIF

            IF loc_lAchou
                THIS.PreencherTransp(ALLTRIM(loc_oPg.txt_4c_Transp.Value))
            ELSE
                *-- ESC (LastKey 27) limpa o conjunto, como o legado
                IF LASTKEY() = 27
                    THIS.PreencherTransp("")
                ENDIF
            ENDIF
        ENDIF

        THIS.AtualizarDependentesLookup()
    ENDPROC

    PROCEDURE ValidarNomeTransp(par_lForcar)
        LOCAL loc_oPg, loc_cValor, loc_cFiltro, loc_lAchou

        loc_oPg    = THIS.pgf_4c_Paginas.Page1
        loc_cValor = ALLTRIM(loc_oPg.txt_4c_Nome.Value)

        IF !EMPTY(loc_cValor) OR par_lForcar
            loc_cFiltro = ""
            IF !EMPTY(loc_cValor)
                loc_cFiltro = "razaos LIKE " + EscaparSQL("%" + loc_cValor + "%")
            ENDIF

            loc_lAchou = THIS.AbrirLookupCanonico("SigPrTrp", "itras", "razaos", ;
                "Sele" + CHR(231) + CHR(227) + "o", "", ;
                loc_oPg.txt_4c_Transp, loc_oPg.txt_4c_Nome, loc_cFiltro)

            IF loc_lAchou
                THIS.PreencherTransp(ALLTRIM(loc_oPg.txt_4c_Transp.Value))
            ELSE
                IF LASTKEY() = 27
                    THIS.PreencherTransp("")
                ENDIF
            ENDIF
        ENDIF

        THIS.AtualizarDependentesLookup()
    ENDPROC

    *-- Preenche Transp/Nome/Endereco/Cidade/Estado a partir do codigo ("" limpa)
    PROCEDURE PreencherTransp(par_cCodigo)
        LOCAL loc_oPg, loc_oBO, loc_cCod, loc_cNome, loc_cEnde, loc_cCida, loc_cEsta, loc_nResultado

        loc_oPg   = THIS.pgf_4c_Paginas.Page1
        loc_oBO   = THIS.this_oBusinessObject
        loc_cCod  = ""
        loc_cNome = ""
        loc_cEnde = ""
        loc_cCida = ""
        loc_cEsta = ""

        IF !EMPTY(par_cCodigo)
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT itras, razaos, endes, cidas, estas FROM SigPrTrp WHERE itras = " + ;
                EscaparSQL(PADR(par_cCodigo, 10)), "cursor_4c_TrpDet")

            IF loc_nResultado > 0 AND USED("cursor_4c_TrpDet") AND RECCOUNT("cursor_4c_TrpDet") > 0
                loc_cCod  = ALLTRIM(TratarNulo(cursor_4c_TrpDet.itras, ""))
                loc_cNome = ALLTRIM(TratarNulo(cursor_4c_TrpDet.razaos, ""))
                loc_cEnde = ALLTRIM(TratarNulo(cursor_4c_TrpDet.endes, ""))
                loc_cCida = ALLTRIM(TratarNulo(cursor_4c_TrpDet.cidas, ""))
                loc_cEsta = ALLTRIM(TratarNulo(cursor_4c_TrpDet.estas, ""))
            ELSE
                loc_cCod = ALLTRIM(par_cCodigo)
            ENDIF

            IF USED("cursor_4c_TrpDet")
                USE IN cursor_4c_TrpDet
            ENDIF
        ENDIF

        loc_oPg.txt_4c_Transp.Value   = loc_cCod
        loc_oPg.txt_4c_Nome.Value     = loc_cNome
        loc_oPg.txt_4c_Endereco.Value = loc_cEnde
        loc_oPg.txt_4c_Cidade.Value   = loc_cCida
        loc_oPg.txt_4c_Estado.Value   = loc_cEsta

        loc_oBO.this_cCodtrans        = loc_cCod
        loc_oBO.this_cNomeTransp      = loc_cNome
        loc_oBO.this_cEnderecoTransp  = loc_cEnde
        loc_oBO.this_cCidadeTransp    = loc_cCida
        loc_oBO.this_cEstadoTransp    = loc_cEsta
    ENDPROC

    *===========================================================================
    * UF da placa (SigCdUfs) / Especie (SigCdEsp) / UF da prestacao (SigCdUfs)
    *===========================================================================
    PROCEDURE ValidarUfPlaca(par_lForcar)
        LOCAL loc_oTxt

        loc_oTxt = THIS.pgf_4c_Paginas.Page1.txt_4c_UfPlaca
        IF !EMPTY(ALLTRIM(loc_oTxt.Value)) OR par_lForcar
            =THIS.ResolverSimples("SigCdUfs", "estados", 2, "descrs", "Sele" + CHR(231) + CHR(227) + "o", loc_oTxt, "")
            THIS.this_oBusinessObject.this_cUfplacas = ALLTRIM(loc_oTxt.Value)
        ENDIF
    ENDPROC

    PROCEDURE ValidarEspecie(par_lForcar)
        LOCAL loc_oTxt

        loc_oTxt = THIS.txt_4c_Especie
        IF !EMPTY(ALLTRIM(loc_oTxt.Value)) OR par_lForcar
            =THIS.ResolverSimples("SigCdEsp", "especies", 6, "descs", "Sele" + CHR(231) + CHR(227) + "o", loc_oTxt, "")
            THIS.this_oBusinessObject.this_cEspecienfs = ALLTRIM(loc_oTxt.Value)
        ENDIF
    ENDPROC

    PROCEDURE ValidarUfServ(par_lForcar)
        LOCAL loc_oTxt

        loc_oTxt = THIS.pgf_4c_Paginas.Page2.txt_4c_Uf
        IF !EMPTY(ALLTRIM(loc_oTxt.Value)) OR par_lForcar
            =THIS.ResolverSimples("SigCdUfs", "estados", 2, "descrs", "Sele" + CHR(231) + CHR(227) + "o", loc_oTxt, "")
            THIS.this_oBusinessObject.this_cUfServico = ALLTRIM(loc_oTxt.Value)
        ENDIF
    ENDPROC

    *===========================================================================
    * Municipio da prestacao (Get_Mun.Valid): lista os municipios da UF
    * informada (SigCdMun x SigCdUfs); o codigo IBGE vai para prestservs.
    *===========================================================================
    PROCEDURE ValidarMun(par_lForcar)
        LOCAL loc_oPg, loc_cUf, loc_cValor, loc_cTabela, loc_lAchou, loc_cIbge, loc_cTitulo

        loc_oPg     = THIS.pgf_4c_Paginas.Page2
        loc_cUf     = UPPER(ALLTRIM(loc_oPg.txt_4c_Uf.Value))
        loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Mun.Value)
        loc_cIbge   = ""
        loc_cTitulo = "Munic" + CHR(237) + "pios"

        IF EMPTY(loc_cUf)
            THIS.this_oBusinessObject.this_cPrestservs = ""
        ELSE
            IF !EMPTY(loc_cValor) OR par_lForcar
                loc_cTabela = "(SELECT a.codigos AS codigos, a.descs AS descs " + ;
                    "FROM SigCdMun a, SigCdUfs b " + ;
                    "WHERE b.estados = " + EscaparSQL(PADR(loc_cUf, 2)) + ;
                    " AND a.ufibges = b.ufibges) mun"

                loc_lAchou = THIS.ExisteExato(loc_cTabela, "descs", 40, loc_cValor, "", "codigos, descs")
                THIS.FecharExato()

                IF !loc_lAchou
                    loc_lAchou = THIS.AbrirLookupCanonico(loc_cTabela, "descs", "descs", ;
                        loc_cTitulo, loc_cValor, loc_oPg.txt_4c_Mun, .NULL.)
                ENDIF

                IF loc_lAchou
                    loc_lAchou = THIS.ExisteExato(loc_cTabela, "descs", 40, ALLTRIM(loc_oPg.txt_4c_Mun.Value), "", "codigos, descs")
                    IF loc_lAchou
                        loc_cIbge = ALLTRIM(TratarNulo(cursor_4c_LkpExato.codigos, ""))
                        loc_oPg.txt_4c_Mun.Value = ALLTRIM(TratarNulo(cursor_4c_LkpExato.descs, ""))
                    ENDIF
                    THIS.FecharExato()
                ENDIF

                THIS.this_oBusinessObject.this_cMunServico = ALLTRIM(loc_oPg.txt_4c_Mun.Value)
                THIS.this_oBusinessObject.this_cPrestservs = loc_cIbge
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * Listas locais (beneficio fiscal / servico municipal)
    *===========================================================================
    *-- Posiciona o cursor local no registro cujo campo bate com o valor (exato)
    PROCEDURE LocalizarLocal(par_cCursor, par_cCampo, par_cValor)
        LOCAL loc_lAchou, loc_cValor

        loc_lAchou = .F.
        loc_cValor = UPPER(ALLTRIM(par_cValor))

        IF USED(par_cCursor) AND RECCOUNT(par_cCursor) > 0 AND !EMPTY(loc_cValor)
            SELECT (par_cCursor)
            IF UPPER(par_cCampo) == "CODIGOS"
                LOCATE FOR UPPER(ALLTRIM(codigos)) == loc_cValor
            ELSE
                LOCATE FOR UPPER(ALLTRIM(descrs)) == loc_cValor
            ENDIF
            loc_lAchou = FOUND()
        ENDIF

        RETURN loc_lAchou
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirLookupCanonico - Picker FormBuscaAuxiliar (padrao canonico #36/#37)
    *   Handle como 1o argumento; Show() so se o Init nao resolveu sozinho;
    *   valor so atribuido sob this_lSelecionou. Retorna .T. se o usuario
    *   escolheu (ou o match unico resolveu). O digitado nao eh apagado aqui.
    *   Pesquisa pela DESCRICAO quando o texto digitado esta no campo de descricao.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirLookupCanonico(par_cTabela, par_cCampoCod, par_cCampoDesc, par_cTitulo, ;
                                  par_cValor, par_oTxtCod, par_oTxtDesc, par_cFiltroExtra)
        LOCAL loc_oBusca, loc_lSelecionou, loc_cCampoBusca, loc_cCursor, loc_cFiltro, loc_oErro
        LOCAL loc_lPorDesc
        loc_lSelecionou = .F.
        loc_oBusca      = .NULL.
        loc_cCursor     = "cursor_4c_LkpFiltroPicker"
        loc_cFiltro     = IIF(VARTYPE(par_cFiltroExtra) = "C" AND !EMPTY(par_cFiltroExtra), par_cFiltroExtra, "")

        loc_lPorDesc = .F.
        IF VARTYPE(par_oTxtDesc) = "O"
            loc_lPorDesc = (ALLTRIM(par_oTxtDesc.Value) == ALLTRIM(par_cValor) AND ;
                !(ALLTRIM(par_oTxtCod.Value) == ALLTRIM(par_cValor)))
        ENDIF
        loc_cCampoBusca = IIF(loc_lPorDesc, par_cCampoDesc, par_cCampoCod)

        TRY
            IF USED(loc_cCursor)
                USE IN SELECT(loc_cCursor)
            ENDIF

            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                par_cTabela, loc_cCursor, loc_cCampoBusca, ALLTRIM(par_cValor), par_cTitulo, ;
                .F., .F., loc_cFiltro)
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro no Lookup")
            loc_oBusca = .NULL.
        ENDTRY

        IF VARTYPE(loc_oBusca) = "O"
            IF !loc_oBusca.this_lAchouRegistro
                loc_oBusca.mAddColuna(par_cCampoCod, "", "C" + CHR(243) + "digo")
                loc_oBusca.mAddColuna(par_cCampoDesc, "", "Descri" + CHR(231) + CHR(227) + "o")
                loc_oBusca.Show()
            ENDIF

            IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
                SELECT (loc_cCursor)
                par_oTxtCod.Value = ALLTRIM(TratarNulo(EVALUATE(par_cCampoCod), "C"))
                IF VARTYPE(par_oTxtDesc) = "O"
                    par_oTxtDesc.Value = ALLTRIM(TratarNulo(EVALUATE(par_cCampoDesc), "C"))
                ENDIF
                loc_lSelecionou = .T.
            ENDIF

            loc_oBusca.Release()
        ENDIF

        IF USED(loc_cCursor)
            USE IN SELECT(loc_cCursor)
        ENDIF

        RETURN loc_lSelecionou
    ENDPROC

    *-- Picker sobre uma copia do cursor local; posiciona o original no escolhido
    PROCEDURE EscolherLocal(par_cCursor, par_cTitulo)
        LOCAL loc_oBusca, loc_lAchou, loc_cCodigo

        loc_lAchou = .F.

        IF USED(par_cCursor) AND RECCOUNT(par_cCursor) > 0
            IF USED("cursor_4c_LkpLocal")
                USE IN cursor_4c_LkpLocal
            ENDIF
            SELECT * FROM (par_cCursor) INTO CURSOR cursor_4c_LkpLocal READWRITE

            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
            IF VARTYPE(loc_oBusca) = "O"
                loc_oBusca.DefinirCursor("cursor_4c_LkpLocal", "codigos", "descrs", par_cTitulo)
                loc_oBusca.this_cCursorDestino = "cursor_4c_LkpLocal"
                IF loc_oBusca.Mostrar()
                    loc_cCodigo = ALLTRIM(loc_oBusca.cCodigoSelecionado)
                    loc_lAchou  = THIS.LocalizarLocal(par_cCursor, "codigos", loc_cCodigo)
                ENDIF
            ENDIF

            IF USED("cursor_4c_LkpLocal")
                USE IN cursor_4c_LkpLocal
            ENDIF
        ENDIF

        RETURN loc_lAchou
    ENDPROC

    *-- Get_cbene.Valid: codigo do beneficio fiscal -> descricao
    PROCEDURE ValidarCbene(par_lForcar)
        LOCAL loc_oPg, loc_cValor, loc_lAchou, loc_cTitulo

        loc_oPg     = THIS.pgf_4c_Paginas.Page2
        loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Cbene.Value)
        loc_cTitulo = "Benef" + CHR(237) + "cio Fiscal"

        IF !EMPTY(loc_cValor) OR par_lForcar
            loc_lAchou = THIS.LocalizarLocal("cursor_4c_Beneficio", "codigos", loc_cValor)
            IF !loc_lAchou
                loc_lAchou = THIS.EscolherLocal("cursor_4c_Beneficio", loc_cTitulo)
            ENDIF

            IF loc_lAchou
                loc_oPg.txt_4c_Cbene.Value = ALLTRIM(cursor_4c_Beneficio.codigos)
                loc_oPg.txt_4c_Dbene.Value = ALLTRIM(cursor_4c_Beneficio.descrs)
            ENDIF

            THIS.this_oBusinessObject.this_cCodbenefs      = ALLTRIM(loc_oPg.txt_4c_Cbene.Value)
            THIS.this_oBusinessObject.this_cDescBeneficio  = ALLTRIM(loc_oPg.txt_4c_Dbene.Value)
        ENDIF

        THIS.AtualizarDependentesLookup()
    ENDPROC

    *-- Get_dbene.Valid: descricao do beneficio -> codigo
    PROCEDURE ValidarDbene(par_lForcar)
        LOCAL loc_oPg, loc_cValor, loc_lAchou, loc_cTitulo

        loc_oPg     = THIS.pgf_4c_Paginas.Page2
        loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Dbene.Value)
        loc_cTitulo = "Benef" + CHR(237) + "cio Fiscal"

        IF !EMPTY(loc_cValor) OR par_lForcar
            loc_lAchou = THIS.LocalizarLocal("cursor_4c_Beneficio", "descrs", loc_cValor)
            IF !loc_lAchou
                loc_lAchou = THIS.EscolherLocal("cursor_4c_Beneficio", loc_cTitulo)
            ENDIF

            IF loc_lAchou
                loc_oPg.txt_4c_Cbene.Value = ALLTRIM(cursor_4c_Beneficio.codigos)
                loc_oPg.txt_4c_Dbene.Value = ALLTRIM(cursor_4c_Beneficio.descrs)
                THIS.this_oBusinessObject.this_cCodbenefs     = ALLTRIM(cursor_4c_Beneficio.codigos)
                THIS.this_oBusinessObject.this_cDescBeneficio = ALLTRIM(cursor_4c_Beneficio.descrs)
            ENDIF
        ENDIF

        THIS.AtualizarDependentesLookup()
    ENDPROC

    *-- get_csrvfis.Valid: codigo do servico municipal (replace codsrvfis sem pontos)
    PROCEDURE ValidarCsrvfis(par_lForcar)
        LOCAL loc_oPg, loc_cValor, loc_lAchou, loc_cTitulo

        loc_oPg     = THIS.pgf_4c_Paginas.Page2
        loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Csrvfis.Value)
        loc_cTitulo = "C" + CHR(243) + "d. Servi" + CHR(231) + "o Municipal"

        IF !EMPTY(loc_cValor) OR par_lForcar
            loc_lAchou = THIS.LocalizarLocal("cursor_4c_SrvMun", "codigos", loc_cValor)
            IF !loc_lAchou
                loc_lAchou = THIS.EscolherLocal("cursor_4c_SrvMun", loc_cTitulo)
            ENDIF

            IF loc_lAchou
                loc_oPg.txt_4c_Csrvfis.Value = ALLTRIM(cursor_4c_SrvMun.codigos)
                loc_oPg.txt_4c_Dsrvfis.Value = ALLTRIM(cursor_4c_SrvMun.descrs)
            ENDIF

            THIS.this_oBusinessObject.this_cCodsrvfis      = STRTRAN(ALLTRIM(loc_oPg.txt_4c_Csrvfis.Value), ".", "")
            THIS.this_oBusinessObject.this_cDescServicoFis = ALLTRIM(loc_oPg.txt_4c_Dsrvfis.Value)
        ENDIF

        THIS.AtualizarDependentesLookup()
    ENDPROC

    *-- get_dsrvfis.Valid: descricao do servico municipal -> codigo
    PROCEDURE ValidarDsrvfis(par_lForcar)
        LOCAL loc_oPg, loc_cValor, loc_lAchou, loc_cTitulo

        loc_oPg     = THIS.pgf_4c_Paginas.Page2
        loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Dsrvfis.Value)
        loc_cTitulo = "C" + CHR(243) + "d. Servi" + CHR(231) + "o Municipal"

        IF !EMPTY(loc_cValor) OR par_lForcar
            loc_lAchou = THIS.LocalizarLocal("cursor_4c_SrvMun", "descrs", loc_cValor)
            IF !loc_lAchou
                loc_lAchou = THIS.EscolherLocal("cursor_4c_SrvMun", loc_cTitulo)
            ENDIF

            IF loc_lAchou
                loc_oPg.txt_4c_Csrvfis.Value = ALLTRIM(cursor_4c_SrvMun.codigos)
                loc_oPg.txt_4c_Dsrvfis.Value = ALLTRIM(cursor_4c_SrvMun.descrs)
                THIS.this_oBusinessObject.this_cCodsrvfis      = STRTRAN(ALLTRIM(cursor_4c_SrvMun.codigos), ".", "")
                THIS.this_oBusinessObject.this_cDescServicoFis = ALLTRIM(cursor_4c_SrvMun.descrs)
            ENDIF
        ENDIF

        THIS.AtualizarDependentesLookup()
    ENDPROC

    *===========================================================================
    * CFOP (SigCdCfo) - Get_ClFiscal.Valid (por codigo) / Get_DClFiscal.Valid
    * (por descricao). A descricao eh Desc2s quando preenchida (Update do legado).
    *===========================================================================
    PROCEDURE ValidarClFiscal(par_lForcar)
        THIS.ProcessarCfop("C", par_lForcar)
    ENDPROC

    PROCEDURE ValidarDClFiscal(par_lForcar)
        THIS.ProcessarCfop("D", par_lForcar)
    ENDPROC

    *-- WHERE interno da lista de CFOP: sentido da operacao, filtro da operacao
    *-- (SigCdOop) e, no INSERIR, so CFOP ativo (Situas <> 2)
    PROCEDURE MontarFiltroCfop()
        LOCAL loc_cFiltro, loc_nOpers, loc_oBO

        loc_oBO     = THIS.this_oBusinessObject
        loc_cFiltro = ""
        loc_nOpers  = THIS.LerConfigOp("opers", 0)

        IF INLIST(loc_nOpers, 1, 2)
            loc_cFiltro = "operacaos = " + IIF(loc_nOpers = 1, "'E'", "'S'")
        ENDIF

        IF loc_oBO.this_lFiltraCfo
            loc_cFiltro = loc_cFiltro + IIF(EMPTY(loc_cFiltro), "", " AND ") + ;
                "codigos IN (SELECT cfops FROM SigCdOop WHERE dopes = " + ;
                EscaparSQL(PADR(loc_oBO.this_cDopes, 20)) + ")"
        ENDIF

        IF UPPER(ALLTRIM(loc_oBO.this_cOpEscolha)) == "INSERIR"
            loc_cFiltro = loc_cFiltro + IIF(EMPTY(loc_cFiltro), "", " AND ") + "ISNULL(situas, 0) <> 2"
        ENDIF

        RETURN loc_cFiltro
    ENDPROC

    PROCEDURE ProcessarCfop(par_cModo, par_lForcar)
        LOCAL loc_oCod, loc_oDesc, loc_cValor, loc_cFiltro, loc_cTabela, loc_lAchou, loc_cCfop, loc_lValida

        loc_oCod   = THIS.txt_4c_ClFiscal
        loc_oDesc  = THIS.txt_4c_DClFiscal
        loc_cValor = ALLTRIM(IIF(par_cModo == "C", loc_oCod.Value, loc_oDesc.Value))
        loc_cCfop  = ""

        IF !EMPTY(loc_cValor) OR par_lForcar
            loc_cFiltro = THIS.MontarFiltroCfop()
            loc_cTabela = "(SELECT codigos, " + ;
                "CASE WHEN desc2s IS NULL OR RTRIM(desc2s) = '' THEN descricaos ELSE desc2s END AS descricaos " + ;
                "FROM SigCdCfo" + IIF(EMPTY(loc_cFiltro), "", " WHERE " + loc_cFiltro) + ") cfo"

            IF par_cModo == "C"
                loc_lAchou = THIS.ExisteExato(loc_cTabela, "codigos", 10, loc_cValor, "", "codigos")
            ELSE
                loc_lAchou = THIS.ExisteExato(loc_cTabela, "descricaos", 60, loc_cValor, "", "codigos")
            ENDIF

            IF loc_lAchou
                loc_cCfop = ALLTRIM(TratarNulo(cursor_4c_LkpExato.codigos, ""))
            ENDIF
            THIS.FecharExato()

            IF !loc_lAchou
                IF par_cModo == "C"
                    loc_lAchou = THIS.AbrirLookupCanonico(loc_cTabela, "codigos", "descricaos", ;
                        "Cadastro de C.F.O.P.", loc_cValor, loc_oCod, loc_oDesc)
                ELSE
                    loc_lAchou = THIS.AbrirLookupCanonico(loc_cTabela, "descricaos", "codigos", ;
                        "Cadastro de C.F.O.P.", loc_cValor, loc_oDesc, loc_oCod)
                ENDIF
                IF loc_lAchou
                    loc_cCfop = ALLTRIM(loc_oCod.Value)
                ENDIF
            ENDIF

            IF !EMPTY(loc_cCfop)
                loc_lValida = THIS.AplicarCfop(loc_cCfop)
                IF loc_lValida
                    THIS.RecalcularAposCfop(loc_cCfop)
                ELSE
                    *-- CFOP incompativel com a regiao do movimento: nao fica gravado
                    THIS.LimparCfop()
                ENDIF
            ENDIF
        ENDIF

        THIS.AtualizarDependentesLookup()
    ENDPROC

    *-- Carrega a CFOP escolhida: campos da tela, flags do BO e checagem de regiao.
    *-- Devolve .F. quando a regiao do movimento nao combina com o 1o digito.
    PROCEDURE AplicarCfop(par_cCfop)
        LOCAL loc_oBO, loc_nResultado, loc_lValida, loc_cDesc

        loc_oBO     = THIS.this_oBusinessObject
        loc_lValida = .F.

        loc_nResultado = SQLEXEC(gnConnHandle, ;
            "SELECT codigos, " + ;
            "CASE WHEN desc2s IS NULL OR RTRIM(desc2s) = '' THEN descricaos ELSE desc2s END AS descricaos, " + ;
            "ipi_icms, incicmnfs, operacaos FROM SigCdCfo WHERE codigos = " + EscaparSQL(PADR(par_cCfop, 10)), ;
            "cursor_4c_CfoDet")

        IF loc_nResultado > 0 AND USED("cursor_4c_CfoDet") AND RECCOUNT("cursor_4c_CfoDet") > 0
            loc_cDesc = ALLTRIM(TratarNulo(cursor_4c_CfoDet.descricaos, ""))
            THIS.txt_4c_ClFiscal.Value  = ALLTRIM(TratarNulo(cursor_4c_CfoDet.codigos, ""))
            THIS.txt_4c_DClFiscal.Value = loc_cDesc

            loc_oBO.this_lIpiBaseIcm = (UPPER(ALLTRIM(TratarNulo(cursor_4c_CfoDet.ipi_icms, ""))) == "S")
            loc_oBO.this_lIcmsTtNf   = (TratarNulo(cursor_4c_CfoDet.incicmnfs, 0) = 1)
            loc_oBO.this_cOperas     = ALLTRIM(TratarNulo(cursor_4c_CfoDet.operacaos, ""))
            loc_oBO.this_cCfis       = ALLTRIM(TratarNulo(cursor_4c_CfoDet.codigos, ""))
            loc_oBO.this_cDescCfop   = loc_cDesc

            loc_lValida = THIS.CfopRegiaoValida(ALLTRIM(loc_oBO.this_cCfis))
            IF !loc_lValida
                MsgAviso("CFOP inv" + CHR(225) + "lida, verifique!", "CFOP")
            ENDIF
        ELSE
            MsgErro("Erro ao carregar a CFOP:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
        ENDIF

        IF USED("cursor_4c_CfoDet")
            USE IN cursor_4c_CfoDet
        ENDIF

        RETURN loc_lValida
    ENDPROC

    PROCEDURE LimparCfop()
        THIS.txt_4c_ClFiscal.Value  = ""
        THIS.txt_4c_DClFiscal.Value = ""
        THIS.this_oBusinessObject.this_cCfis     = ""
        THIS.this_oBusinessObject.this_cDescCfop = ""
    ENDPROC

    *-- Estado (UF) do cadastro de contas (SigCdCli.estas) / endereco de entrega
    PROCEDURE ObterEstadoConta(par_cIclis)
        LOCAL loc_cEstado, loc_nResultado

        loc_cEstado = ""
        IF !EMPTY(par_cIclis)
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT estas FROM SigCdCli WHERE iclis = " + EscaparSQL(PADR(par_cIclis, 10)), ;
                "cursor_4c_EstConta")
            IF loc_nResultado > 0 AND USED("cursor_4c_EstConta") AND RECCOUNT("cursor_4c_EstConta") > 0
                loc_cEstado = ALLTRIM(TratarNulo(cursor_4c_EstConta.estas, ""))
            ENDIF
            IF USED("cursor_4c_EstConta")
                USE IN cursor_4c_EstConta
            ENDIF
        ENDIF

        RETURN loc_cEstado
    ENDPROC

    PROCEDURE ObterEstadoEntrega(par_cIclis, par_cIdEntrega, par_lSoEntrega)
        LOCAL loc_cEstado, loc_nResultado, loc_cSQL

        loc_cEstado = ""
        IF !EMPTY(par_cIclis)
            loc_cSQL = "SELECT TOP 1 estas FROM SigCdCeE WHERE iclis = " + EscaparSQL(PADR(par_cIclis, 10))
            IF par_lSoEntrega
                loc_cSQL = loc_cSQL + " AND identrega = " + EscaparSQL(ALLTRIM(par_cIdEntrega)) + ;
                    " AND descrs = 'ENTREGA'"
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EstEntrega")
            IF loc_nResultado > 0 AND USED("cursor_4c_EstEntrega") AND RECCOUNT("cursor_4c_EstEntrega") > 0
                loc_cEstado = ALLTRIM(TratarNulo(cursor_4c_EstEntrega.estas, ""))
            ENDIF
            IF USED("cursor_4c_EstEntrega")
                USE IN cursor_4c_EstEntrega
            ENDIF
        ENDIF

        RETURN loc_cEstado
    ENDPROC

    *-- Checagem da CFOP do legado: 1o digito x regiao (UF da empresa / EX / demais)
    PROCEDURE CfopRegiaoValida(par_cCfop)
        LOCAL loc_lValida, loc_cEstado, loc_cEstadoEnt, loc_cEstEmp, loc_nOpers, loc_cPrimeiro, loc_cIclis
        LOCAL loc_cIdEntrega

        loc_lValida = .T.

        IF THIS.LerCampoAlias("crSigOpCdd", "chkcfop", 0) != 2
            loc_nOpers  = THIS.LerConfigOp("opers", 0)
            loc_cIclis  = ALLTRIM(THIS.LerCampoMov("contaos", ""))
            loc_cEstado = THIS.ObterEstadoConta(loc_cIclis)

            *-- Endereco de entrega (so quando a operacao usa a conta de entrega)
            loc_cIdEntrega = ALLTRIM(THIS.LerCampoMov("identrega", ""))
            IF !EMPTY(loc_cIdEntrega) AND THIS.LerCampoAlias("crSigOpCdi", "ctaendent", 0) = 1
                loc_cEstadoEnt = THIS.ObterEstadoEntrega(loc_cIclis, loc_cIdEntrega, .T.)
                IF !EMPTY(loc_cEstadoEnt)
                    loc_cEstado = loc_cEstadoEnt
                ENDIF
            ENDIF

            *-- Considera endereco de entrega na NFe (SigOpCdd.distribs 2 ou 3)
            IF INLIST(THIS.LerCampoAlias("crSigOpCdd", "distribs", 0), 2, 3)
                loc_cEstadoEnt = THIS.ObterEstadoEntrega(ALLTRIM(THIS.LerCampoMov("contaes", "")), "", .F.)
                IF !EMPTY(loc_cEstadoEnt)
                    loc_cEstado = loc_cEstadoEnt
                ENDIF
            ENDIF

            loc_cEstEmp   = UPPER(ALLTRIM(THIS.LerCampoAlias("CrSigCdEmp|crSigCdEmp", "estas", "")))
            loc_cPrimeiro = LEFT(par_cCfop, 1)

            *-- Sem UF de destino/empresa nao ha como julgar: nao bloqueia
            IF !EMPTY(loc_cEstado) AND !EMPTY(loc_cEstEmp)
                DO CASE
                    CASE loc_cEstado == loc_cEstEmp
                        loc_lValida = (loc_cPrimeiro == IIF(loc_nOpers = 1, "1", "5"))
                    CASE loc_cEstado == "EX"
                        loc_lValida = (loc_cPrimeiro == IIF(loc_nOpers = 1, "3", "7"))
                    OTHERWISE
                        loc_lValida = (loc_cPrimeiro == IIF(loc_nOpers = 1, "2", "6"))
                ENDCASE
            ENDIF
        ENDIF

        RETURN loc_lValida
    ENDPROC

    *-- Depois de uma CFOP valida: zera Cfops dos itens (se mudou), recalcula
    *-- impostos na ficha chamadora (2x, como o legado) e refaz o total da nota.
    PROCEDURE RecalcularAposCfop(par_cCfop)
        LOCAL loc_oPai, loc_oBO, loc_lMudou, loc_oErro

        loc_oBO    = THIS.this_oBusinessObject
        loc_oPai   = THIS.this_oFormPai
        loc_lMudou = !(ALLTRIM(par_cCfop) == ALLTRIM(THIS.this_cCfopAnt))

        IF loc_lMudou AND USED("crTpmMvItn")
            UPDATE crTpmMvItn SET Cfops = " "
        ENDIF

        IF INLIST(THIS.LerConfigOp("nfiscals", 0), 1, 2) AND VARTYPE(loc_oPai) = "O"
            TRY
                IF PEMSTATUS(loc_oPai, "CalcImposto", 5)
                    loc_oPai.CalcImposto(loc_lMudou, 0, .F., loc_lMudou)
                    loc_oPai.CalcImposto(loc_lMudou, 0, .F., loc_lMudou)
                ENDIF
            CATCH TO loc_oErro
                MsgErro("Erro ao recalcular os impostos:" + CHR(13) + loc_oErro.Message, "Erro")
            ENDTRY
        ENDIF

        THIS.this_cCfopAnt = ALLTRIM(par_cCfop)

        *-- Total dos produtos = total da nota sem frete/seguro/despesas/IPI rateado
        loc_oBO.this_nTotalNota = loc_oBO.this_nTotnotas - loc_oBO.this_nVlfretes - loc_oBO.this_nVlseguros - ;
            loc_oBO.this_nDespaces - loc_oBO.this_nFrtipis - loc_oBO.this_nDesipis - loc_oBO.this_nSegipis - ;
            IIF(loc_oBO.this_lIcmsTtNf, loc_oBO.this_nValicms, 0)

        THIS.pgf_4c_Paginas.Page1.Refresh()
    ENDPROC

    *===========================================================================
    * Serie (SigCnFNf) - Get_Serie.Valid do legado
    * Resolve a serie (empresa da ficha; qualquer empresa quando SerVzs = 1;
    * cai em empresa em branco se a empresa nao tem series), e quando a serie
    * muda: libera a numeracao da anterior, gera nota/selo da nova (chave
    * unica), traz marca/especie padrao e habilita a aba Servicos.
    *===========================================================================
    PROCEDURE ObterInfoSerie(par_cEmps, par_cSerie)
        LOCAL loc_nResultado, loc_lAchou

        loc_lAchou = .F.
        THIS.this_nSerTipoNf = 0
        THIS.this_nSerTpServ = 0

        loc_nResultado = SQLEXEC(gnConnHandle, ;
            "SELECT tiponfs, tpservicos FROM SigCdSer WHERE empcods = " + ;
            EscaparSQL(PADR(par_cEmps, 3) + PADR(par_cSerie, 3)), "cursor_4c_SerInfo")

        IF loc_nResultado > 0 AND USED("cursor_4c_SerInfo") AND RECCOUNT("cursor_4c_SerInfo") = 0
            IF USED("cursor_4c_SerInfo")
                USE IN cursor_4c_SerInfo
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT tiponfs, tpservicos FROM SigCdSer WHERE empcods = " + ;
                EscaparSQL(SPACE(3) + PADR(par_cSerie, 3)), "cursor_4c_SerInfo")
        ENDIF

        IF loc_nResultado > 0 AND USED("cursor_4c_SerInfo") AND RECCOUNT("cursor_4c_SerInfo") > 0
            THIS.this_nSerTipoNf = TratarNulo(cursor_4c_SerInfo.tiponfs, 0)
            THIS.this_nSerTpServ = TratarNulo(cursor_4c_SerInfo.tpservicos, 0)
            loc_lAchou = .T.
        ENDIF

        IF USED("cursor_4c_SerInfo")
            USE IN cursor_4c_SerInfo
        ENDIF

        RETURN loc_lAchou
    ENDPROC

    PROCEDURE ValidarSerie(par_lForcar)
        LOCAL loc_oBO, loc_cValor, loc_cEmps, loc_cExtra, loc_lAchou, loc_cSerie, loc_cAnt
        LOCAL loc_nNota, loc_nSelo, loc_nResultado, loc_cMarca, loc_cEspecie, loc_lMudou

        loc_oBO    = THIS.this_oBusinessObject
        loc_cValor = ALLTRIM(THIS.txt_4c_Serie.Value)

        IF !EMPTY(loc_cValor) OR par_lForcar
            loc_cEmps  = PADR(THIS.LerCampoMov("emps", ""), 3)
            loc_cExtra = ""

            IF THIS.LerCampoAlias("crSigOpCdd", "servzs", 0) != 1
                *-- Empresa sem series proprias usa as da empresa em branco
                IF !THIS.ExisteExato("SigCnFNf", "emps", 3, loc_cEmps, "", "emps")
                    loc_cEmps = SPACE(3)
                ENDIF
                THIS.FecharExato()
                loc_cExtra = "emps = " + EscaparSQL(loc_cEmps)
            ENDIF

            loc_lAchou = THIS.ResolverSimples("SigCnFNf", "series", 3, "series", ;
                "S" + CHR(233) + "ries", THIS.txt_4c_Serie, loc_cExtra)

            IF loc_lAchou
                loc_cSerie = ALLTRIM(THIS.txt_4c_Serie.Value)
                loc_cAnt   = ALLTRIM(THIS.this_cSerieAnt)
                loc_lMudou = !(PADR(loc_cSerie, 3) == PADR(loc_cAnt, 3))
                loc_nNota  = VAL(loc_oBO.this_cNfis)
                loc_nSelo  = 0

                *-- Dados padrao da serie (marca/especie) e da configuracao de numeracao
                loc_cMarca   = ""
                loc_cEspecie = ""
                loc_nResultado = SQLEXEC(gnConnHandle, ;
                    "SELECT marpads, esppads FROM SigCnFNf WHERE series = " + EscaparSQL(PADR(loc_cSerie, 3)) + ;
                    " AND emps = " + EscaparSQL(loc_cEmps), "cursor_4c_SerPad")
                IF loc_nResultado > 0 AND USED("cursor_4c_SerPad") AND RECCOUNT("cursor_4c_SerPad") > 0
                    loc_cMarca   = ALLTRIM(TratarNulo(cursor_4c_SerPad.marpads, ""))
                    loc_cEspecie = ALLTRIM(TratarNulo(cursor_4c_SerPad.esppads, ""))
                ENDIF
                IF USED("cursor_4c_SerPad")
                    USE IN cursor_4c_SerPad
                ENDIF

                IF loc_lMudou
                    *-- Libera a numeracao da serie anterior (so serie com controle de nota)
                    IF !EMPTY(loc_cAnt)
                        =THIS.ObterInfoSerie(loc_cEmps, loc_cAnt)
                        IF THIS.this_nSerTipoNf = 1
                            =fCanUniqueKey(loc_nNota, loc_cEmps + "NOTA FISCAL" + loc_cAnt)
                            =fCanUniqueKey(loc_oBO.this_nSelos, loc_cEmps + "SELO NOTA FISCAL" + loc_cSerie)
                            loc_nNota = 0
                            loc_nSelo = 0
                        ENDIF
                    ENDIF

                    =THIS.ObterInfoSerie(loc_cEmps, loc_cSerie)
                    loc_oBO.this_nNfServicos = THIS.this_nSerTpServ

                    IF THIS.LerConfigOp("tiponfs", 0) = 1 OR ;
                       (THIS.LerConfigOp("tiponfs", 0) = 4 AND THIS.this_nSerTipoNf = 1)
                        loc_nNota = fGerUniqueKey(loc_cEmps + "NOTA FISCAL" + loc_cSerie)
                        loc_nSelo = fGerUniqueKey(loc_cEmps + "SELO NOTA FISCAL" + loc_cSerie)
                        loc_oBO.this_nSelos = loc_nSelo
                        THIS.txt_4c_Selo.Value = loc_nSelo
                    ENDIF

                    IF !EMPTY(loc_cMarca)
                        loc_oBO.this_cMarcas = loc_cMarca
                    ENDIF
                    IF !EMPTY(loc_cEspecie)
                        loc_oBO.this_cEspes = loc_cEspecie
                    ENDIF
                ELSE
                    *-- Mesma serie e sem selo: gera o selo (legado)
                    IF EMPTY(loc_oBO.this_nSelos) AND !EMPTY(loc_cSerie)
                        loc_nSelo = fGerUniqueKey(loc_cEmps + "SELO NOTA FISCAL" + loc_cSerie)
                        loc_oBO.this_nSelos = loc_nSelo
                        THIS.txt_4c_Selo.Value = loc_nSelo
                    ENDIF
                ENDIF

                *-- Aba Servicos so habilita para serie de servico (1 ou 3)
                THIS.pgf_4c_Paginas.Page2.Enabled = INLIST(loc_oBO.this_nNfServicos, 1, 3)

                loc_oBO.this_cNfis = TRANSFORM(loc_nNota, "@L 999999")
                THIS.txt_4c_Nota.Value = loc_oBO.this_cNfis
                IF THIS.LerConfigOp("digdoc", 0) != 4 AND USED("TprMvCab")
                    REPLACE notas WITH loc_oBO.this_cNfis IN TprMvCab
                ENDIF

                IF EMPTY(loc_oBO.this_cMarcas) AND !EMPTY(loc_cMarca)
                    loc_oBO.this_cMarcas = loc_cMarca
                ENDIF
                THIS.pgf_4c_Paginas.Page1.txt_4c_Marca.Value = loc_oBO.this_cMarcas
                THIS.pgf_4c_Paginas.Page1.txt_4c_Especie.Value = loc_oBO.this_cEspes

                loc_oBO.this_cSeries = loc_cSerie
                THIS.this_cSerieAnt  = loc_cSerie
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * FASE 7 - EVENTOS PRINCIPAIS
    * O SIGOPFIS nao tem botoes CRUD: o modo vem da ficha chamadora (Op_Escolha:
    * INSERIR / ALTERAR / PROCURAR / EXCLUIR) e o unico botao eh "Retornar" (ok).
    * Os quatro Btn*Click abaixo sao os pontos de entrada de cada modo e passam
    * todos pelo MESMO funil (IniciarModo), que carrega o registro fiscal do
    * movimento, espelha no form, habilita os campos do modo e mostra a aba 1.
    * EXCLUIR e VISUALIZAR sao somente-leitura, como no legado (todo When
    * testa INLIST(Op_Escolha, 'INSERIR', 'ALTERAR')): o legado nao exclui a nota
    * fiscal por esta tela, quem exclui eh a ficha do movimento.
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        THIS.IniciarModo("INSERIR")
    ENDPROC

    PROCEDURE BtnAlterarClick()
        THIS.IniciarModo("ALTERAR")
    ENDPROC

    PROCEDURE BtnVisualizarClick()
        THIS.IniciarModo("PROCURAR")
    ENDPROC

    PROCEDURE BtnExcluirClick()
        THIS.IniciarModo("EXCLUIR")
    ENDPROC

    *-- Init legado: ThisForm.Op_Escolha = loForm.pcEscolha
    PROCEDURE AplicarModoDoChamador()
        LOCAL loc_cEscolha

        loc_cEscolha = "PROCURAR"
        IF VARTYPE(THIS.this_oFormPai) = "O"
            IF PEMSTATUS(THIS.this_oFormPai, "pcEscolha", 5)
                IF VARTYPE(THIS.this_oFormPai.pcEscolha) = "C"
                    loc_cEscolha = UPPER(ALLTRIM(THIS.this_oFormPai.pcEscolha))
                ENDIF
            ENDIF
        ENDIF

        DO CASE
            CASE loc_cEscolha == "INSERIR"
                THIS.BtnIncluirClick()
            CASE loc_cEscolha == "ALTERAR"
                THIS.BtnAlterarClick()
            CASE loc_cEscolha == "EXCLUIR"
                THIS.BtnExcluirClick()
            OTHERWISE
                THIS.BtnVisualizarClick()
        ENDCASE
    ENDPROC

    *-- Guard comum a TODOS os modos (regra do Click do grupo de botoes legado):
    *-- sem movimento corrente nao ha o que carregar nem gravar.
    PROCEDURE ValidarPreAcao()
        LOCAL loc_lOk

        loc_lOk = .T.
        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            loc_lOk = .F.
        ELSE
            IF EMPTY(ALLTRIM(THIS.LerCampoMov("emps", ""))) OR EMPTY(ALLTRIM(THIS.LerCampoMov("dopes", "")))
                MsgAviso("Movimento n" + CHR(227) + "o informado. Abra os Dados Fiscais a partir da ficha do movimento.", ;
                    "Dados Fiscais")
                loc_lOk = .F.
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *===========================================================================
    * IniciarModo - Funil unico dos quatro modos
    *   1) carrega config da operacao e o registro de SigMvNfi do movimento
    *   2) INSERIR/ALTERAR: abre edicao (sem registro, NovoRegistro = INSERT)
    *   3) espelha BO -> form, habilita os campos do modo, mostra a aba 1
    * As propriedades do movimento (this_cMov*) sao postas DEPOIS da carga:
    * CarregarPorCodigo/NovoRegistro chamam LimparDados, que as zera.
    *===========================================================================
    PROCEDURE IniciarModo(par_cModo)
        LOCAL loc_oBO, loc_cEmps, loc_cDopes, loc_nNumes, loc_lOk, loc_oErro

        loc_lOk = .F.

        IF THIS.ValidarPreAcao()
            TRY
                loc_oBO    = THIS.this_oBusinessObject
                loc_cEmps  = THIS.LerCampoMov("emps", "")
                loc_cDopes = THIS.LerCampoMov("dopes", "")
                loc_nNumes = THIS.LerCampoMov("numes", 0)

                *-- Zera estado de edicao de uma abertura anterior (senao EditarRegistro
                *-- recusa apos um NovoRegistro nao gravado e o Salvar faria INSERT)
                =loc_oBO.CancelarEdicao()

                loc_oBO.this_cOpEscolha = par_cModo
                =loc_oBO.CarregarConfigOperacao(loc_cDopes)

                IF loc_oBO.CarregarPorCodigo(loc_cEmps, loc_cDopes, loc_nNumes)
                    IF INLIST(par_cModo, "INSERIR", "ALTERAR")
                        IF loc_oBO.this_lTemRegistro
                            =loc_oBO.EditarRegistro()
                        ELSE
                            =loc_oBO.NovoRegistro()
                            loc_oBO.this_cEmps       = loc_cEmps
                            loc_oBO.this_cDopes      = loc_cDopes
                            loc_oBO.this_nNumes      = loc_nNumes
                            loc_oBO.this_cEmpdopnums = loc_oBO.MontarChaveMovimento(loc_cEmps, loc_cDopes, loc_nNumes)
                        ENDIF
                    ENDIF

                    THIS.CarregarMovimentoNoBO()
                    loc_oBO.this_lAltImpostos = .T.

                    *-- Tipo de nota da serie corrente (When de Serie/Nota) e aba Servicos
                    IF !EMPTY(ALLTRIM(loc_oBO.this_cSeries))
                        =THIS.ObterInfoSerie(PADR(loc_cEmps, 3), ALLTRIM(loc_oBO.this_cSeries))
                        loc_oBO.this_nNfServicos = THIS.this_nSerTpServ
                    ENDIF
                    THIS.this_cSerieAnt = loc_oBO.this_cSeries
                    THIS.this_cCfopAnt  = loc_oBO.this_cCfis

                    THIS.BOParaForm()
                    THIS.HabilitarCampos(INLIST(par_cModo, "INSERIR", "ALTERAR"))
                    THIS.AplicarRegrasInitLegado(par_cModo)
                    THIS.AlternarPagina(1)
                    loc_lOk = .T.
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Formsigopfis.IniciarModo(" + par_cModo + ")")
            ENDTRY
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *-- TprMvCab -> propriedades do movimento no BO
    PROCEDURE CarregarMovimentoNoBO()
        LOCAL loc_oBO

        loc_oBO = THIS.this_oBusinessObject
        loc_oBO.this_cMovEmps      = THIS.LerCampoMov("emps", "")
        loc_oBO.this_cMovDopes     = THIS.LerCampoMov("dopes", "")
        loc_oBO.this_nMovNumes     = THIS.LerCampoMov("numes", 0)
        loc_oBO.this_cMovContaEs   = THIS.LerCampoMov("contaes", "")
        loc_oBO.this_cMovLocalEnts = THIS.LerCampoMov("localents", "")
        loc_oBO.this_cMovIDEntrega = THIS.LerCampoMov("identrega", "")
        loc_oBO.this_nMovValVars   = THIS.LerCampoMov("valvars", 0)
        loc_oBO.this_cMovCodObs    = THIS.LerCampoMov("codobs", "")
        loc_oBO.this_cMovObsEs     = THIS.LerCampoMov("obses", "")
    ENDPROC

    *-- Tipos seguros para TextBox/BO (coluna do SQL pode chegar NULL ou de outro tipo)
    PROCEDURE ValorNumerico(par_xValor)
        LOCAL loc_nValor

        loc_nValor = 0
        DO CASE
            CASE VARTYPE(par_xValor) = "N"
                loc_nValor = par_xValor
            CASE VARTYPE(par_xValor) = "C"
                loc_nValor = VAL(par_xValor)
        ENDCASE

        RETURN loc_nValor
    ENDPROC

    PROCEDURE ValorTexto(par_xValor)
        RETURN IIF(VARTYPE(par_xValor) = "C", par_xValor, "")
    ENDPROC

    *===========================================================================
    * BOParaForm - Espelha o registro do BO nos controles (aba 1, aba 2 e cabecalho)
    * Combos de lista fixa: ListIndex 1-based = valor gravado (fretes, tptribsers).
    *===========================================================================
    PROCEDURE BOParaForm()
        LOCAL loc_oBO, loc_oP1, loc_oP2, loc_nArea, loc_nIdx

        loc_oBO = THIS.this_oBusinessObject
        loc_oP1 = THIS.pgf_4c_Paginas.Page1
        loc_oP2 = THIS.pgf_4c_Paginas.Page2

        *-- Cabecalho da ficha
        THIS.txt_4c_Serie.Value    = ALLTRIM(THIS.ValorTexto(loc_oBO.this_cSeries))
        THIS.txt_4c_Nota.Value     = THIS.ValorTexto(loc_oBO.this_cNfis)
        THIS.txt_4c_Especie.Value  = THIS.ValorTexto(loc_oBO.this_cEspecienfs)
        THIS.txt_4c_Emissao.Value  = ConverterParaData(loc_oBO.this_dEmis)
        THIS.txt_4c_Saidas.Value   = ConverterParaData(loc_oBO.this_dDtsaidas)
        THIS.txt_4c_Selo.Value     = THIS.ValorNumerico(loc_oBO.this_nSelos)
        THIS.txt_4c_ClFiscal.Value  = THIS.ValorTexto(loc_oBO.this_cCfis)
        THIS.txt_4c_DClFiscal.Value = THIS.ValorTexto(loc_oBO.this_cDescCfop)
        THIS.txt_4c_CfoSubs.Value   = THIS.ValorTexto(loc_oBO.this_cCfosubs)
        THIS.txt_4c_DCfoSub.Value   = THIS.ValorTexto(loc_oBO.this_cDescCfopSub)

        *-- Aba Impostos: IPI / ICMS / totais
        loc_oP1.txt_4c_BaseIPI.Value       = THIS.ValorNumerico(loc_oBO.this_nBasecipis)
        loc_oP1.txt_4c_ValorIPI.Value      = THIS.ValorNumerico(loc_oBO.this_nValipis)
        loc_oP1.txt_4c_BaseIpiIsento.Value = THIS.ValorNumerico(loc_oBO.this_nBasecip2s)
        loc_oP1.txt_4c_BaseIpiOutras.Value = THIS.ValorNumerico(loc_oBO.this_nBasecip3s)
        loc_oP1.txt_4c_IpiNCred.Value      = THIS.ValorNumerico(loc_oBO.this_nIpincreds)
        loc_oP1.txt_4c_BaseICMS.Value      = THIS.ValorNumerico(loc_oBO.this_nBasecicms)
        loc_oP1.txt_4c_ValorICMS.Value     = THIS.ValorNumerico(loc_oBO.this_nValicms)
        loc_oP1.txt_4c_BaseIcmIsen.Value   = THIS.ValorNumerico(loc_oBO.this_nBasecic2s)
        loc_oP1.txt_4c_BaseIcmOutras.Value = THIS.ValorNumerico(loc_oBO.this_nBasecic3s)
        loc_oP1.txt_4c_BcIcmss.Value       = THIS.ValorNumerico(loc_oBO.this_nBcicmss)
        loc_oP1.txt_4c_Icmss.Value         = THIS.ValorNumerico(loc_oBO.this_nIcmss)
        loc_oP1.txt_4c_TotalProds.Value    = THIS.ValorNumerico(loc_oBO.this_nTotprods)
        loc_oP1.txt_4c_TotalNf.Value       = THIS.ValorNumerico(loc_oBO.this_nTotnotas)
        loc_oP1.txt_4c_Desconto.Value      = THIS.ValorNumerico(loc_oBO.this_nMovValVars)
        loc_oP1.txt_4c_Chave.Value         = THIS.ValorTexto(loc_oBO.this_cNfechv)
        loc_oP1.txt_4c_ChaveC.Value        = THIS.ValorTexto(loc_oBO.this_cNfechvc)

        *-- Frete / seguro / despesas (percentuais nao sao colunas: ficam em zero e
        *-- so existem como auxilio de digitacao, como no legado)
        loc_oP1.txt_4c_TFrete.Value   = THIS.ValorNumerico(loc_oBO.this_nVlfretes)
        loc_oP1.txt_4c_PfrtIPI.Value  = 0
        loc_oP1.txt_4c_FrtIpi.Value   = THIS.ValorNumerico(loc_oBO.this_nFrtipis)
        loc_oP1.txt_4c_PfrtIcm.Value  = 0
        loc_oP1.txt_4c_FrtIcm.Value   = THIS.ValorNumerico(loc_oBO.this_nFrticms)
        loc_oP1.txt_4c_ObsFrete.Value = THIS.ValorTexto(loc_oBO.this_cObsfretes)
        loc_oP1.txt_4c_TSeguros.Value = THIS.ValorNumerico(loc_oBO.this_nVlseguros)
        loc_oP1.txt_4c_PSegIpi.Value  = 0
        loc_oP1.txt_4c_SegIpi.Value   = THIS.ValorNumerico(loc_oBO.this_nSegipis)
        loc_oP1.txt_4c_PSegIcm.Value  = 0
        loc_oP1.txt_4c_SegIcm.Value   = THIS.ValorNumerico(loc_oBO.this_nSegicms)
        loc_oP1.txt_4c_ObsPliq.Value  = THIS.ValorTexto(loc_oBO.this_cObspliqs)
        loc_oP1.txt_4c_DespAces.Value = THIS.ValorNumerico(loc_oBO.this_nDespaces)
        loc_oP1.txt_4c_PDesIpi.Value  = 0
        loc_oP1.txt_4c_DesIpi.Value   = THIS.ValorNumerico(loc_oBO.this_nDesipis)
        loc_oP1.txt_4c_PDesIcm.Value  = 0
        loc_oP1.txt_4c_DesIcm.Value   = THIS.ValorNumerico(loc_oBO.this_nDesicms)
        loc_oP1.txt_4c_ObsPbru.Value  = THIS.ValorTexto(loc_oBO.this_cObspbrus)

        loc_nIdx = THIS.ValorNumerico(loc_oBO.this_nFretes)
        loc_oP1.cbo_4c_Frete.ListIndex = IIF(BETWEEN(loc_nIdx, 1, 3), loc_nIdx, 0)

        *-- Transporte / veiculo / volumes / importacao
        loc_oP1.txt_4c_Transp.Value   = THIS.ValorTexto(loc_oBO.this_cCodtrans)
        loc_oP1.txt_4c_Nome.Value     = THIS.ValorTexto(loc_oBO.this_cNomeTransp)
        loc_oP1.txt_4c_Placa.Value    = THIS.ValorTexto(loc_oBO.this_cPlacas)
        loc_oP1.txt_4c_UfPlaca.Value  = THIS.ValorTexto(loc_oBO.this_cUfplacas)
        loc_oP1.txt_4c_Cidade.Value   = THIS.ValorTexto(loc_oBO.this_cCidadeTransp)
        loc_oP1.txt_4c_Endereco.Value = THIS.ValorTexto(loc_oBO.this_cEnderecoTransp)
        loc_oP1.txt_4c_Estado.Value   = THIS.ValorTexto(loc_oBO.this_cEstadoTransp)
        loc_oP1.txt_4c_Obss.Value     = THIS.ValorTexto(loc_oBO.this_cObss)
        loc_oP1.txt_4c_Quantidade.Value = THIS.ValorNumerico(loc_oBO.this_nQtdes)
        loc_oP1.txt_4c_Especie.Value  = THIS.ValorTexto(loc_oBO.this_cEspes)
        loc_oP1.txt_4c_Marca.Value    = THIS.ValorTexto(loc_oBO.this_cMarcas)
        loc_oP1.txt_4c_Numero.Value   = THIS.ValorTexto(loc_oBO.this_cNumeros)
        loc_oP1.txt_4c_PesoLiq.Value  = THIS.ValorNumerico(loc_oBO.this_nPliqs)
        loc_oP1.txt_4c_PesoBruto.Value = THIS.ValorNumerico(loc_oBO.this_nPbrus)
        loc_oP1.txt_4c_DI.Value       = THIS.ValorTexto(loc_oBO.this_cNdis)
        loc_oP1.txt_4c_DRegDI.Value   = ConverterParaData(loc_oBO.this_dDregdis)
        loc_oP1.txt_4c_DDesemb.Value  = ConverterParaData(loc_oBO.this_dDdesembs)

        *-- Transportadora: o legado carrega razao/endereco/cidade/UF pelo codigo
        IF !EMPTY(ALLTRIM(loc_oBO.this_cCodtrans))
            THIS.PreencherTransp(loc_oBO.this_cCodtrans)
        ENDIF

        *-- "NOTA CANCELADA" nasce oculto (this_cNomesFlutuantes): so aparece se cancelada
        loc_oP1.lbl_4c_SeCanc.Visible = loc_oBO.this_lCancelas

        *-- Aba Servicos
        loc_nIdx = THIS.ValorNumerico(loc_oBO.this_nTptribsers)
        loc_oP2.cbo_4c_Tptribsers.ListIndex = IIF(BETWEEN(loc_nIdx, 1, RECCOUNT("cursor_4c_TpTrib")), loc_nIdx, 0)

        THIS.CarregarPrestacaoServico()
        loc_oP2.txt_4c_Uf.Value      = THIS.ValorTexto(loc_oBO.this_cUfServico)
        loc_oP2.txt_4c_Mun.Value     = THIS.ValorTexto(loc_oBO.this_cMunServico)
        loc_oP2.txt_4c_Cbene.Value   = THIS.ValorTexto(loc_oBO.this_cCodbenefs)
        loc_oP2.txt_4c_Dbene.Value   = THIS.ValorTexto(loc_oBO.this_cDescBeneficio)
        loc_oP2.txt_4c_Csrvfis.Value = THIS.ValorTexto(loc_oBO.this_cCodsrvfis)
        loc_oP2.txt_4c_Dsrvfis.Value = THIS.ValorTexto(loc_oBO.this_cDescServicoFis)
        loc_oP2.txt_4c_Vdedu.Value   = THIS.ValorNumerico(loc_oBO.this_nVdeducoes)
        loc_oP2.txt_4c_Vdscc.Value   = THIS.ValorNumerico(loc_oBO.this_nVdscconds)
        loc_oP2.txt_4c_Vdsvi.Value   = THIS.ValorNumerico(loc_oBO.this_nVdsciconds)
        loc_oP2.txt_4c_Outretens.Value = THIS.ValorNumerico(loc_oBO.this_nOutretens)

        *-- ISS Retido: coluna 0/1, OptionGroup 1 = Nao / 2 = Sim
        loc_oP2.opt_4c_IssRetido.Value = IIF(THIS.ValorNumerico(loc_oBO.this_nIssretidos) >= 1, 2, 1)

        *-- Tipo de nota: coluna char(2) ("01".."20","99") ; posicao na lista = ListIndex
        loc_nIdx  = 0
        loc_nArea = SELECT()
        IF USED("cursor_4c_TipoNfs") AND !EMPTY(ALLTRIM(loc_oBO.this_cTiponfs))
            SELECT cursor_4c_TipoNfs
            LOCATE FOR LEFT(Descrs, 2) == LEFT(ALLTRIM(loc_oBO.this_cTiponfs), 2)
            IF FOUND()
                loc_nIdx = RECNO()
            ENDIF
        ENDIF
        SELECT (loc_nArea)
        loc_oP2.cbo_4c_Tiponfs.ListIndex = loc_nIdx

        *-- Retencoes (somente leitura) e total
        loc_oP2.txt_4c_Fwget1.Value = THIS.ValorNumerico(loc_oBO.this_nVtotiss)
        loc_oP2.txt_4c_Fwget2.Value = THIS.ValorNumerico(loc_oBO.this_nVirf)
        loc_oP2.txt_4c_Fwget3.Value = THIS.ValorNumerico(loc_oBO.this_nVinss)
        loc_oP2.txt_4c_Fwget4.Value = THIS.ValorNumerico(loc_oBO.this_nVpis)
        loc_oP2.txt_4c_Fwget5.Value = THIS.ValorNumerico(loc_oBO.this_nVcsll)
        loc_oP2.txt_4c_Fwget6.Value = THIS.ValorNumerico(loc_oBO.this_nVcofins)
        loc_oBO.this_nTotalImpostosServ = loc_oP2.txt_4c_Fwget1.Value + loc_oP2.txt_4c_Fwget2.Value + ;
            loc_oP2.txt_4c_Fwget3.Value + loc_oP2.txt_4c_Fwget4.Value + ;
            loc_oP2.txt_4c_Fwget5.Value + loc_oP2.txt_4c_Fwget6.Value
        loc_oP2.txt_4c_Set_total.Value = loc_oBO.this_nTotalImpostosServ

        THIS.Refresh()
    ENDPROC

    *-- prestservs char(7) = codigo IBGE do municipio da prestacao: UF/municipio
    *-- exibidos vem de SigCdMun x SigCdUfs (mesma consulta do Valid do Get_Mun)
    PROCEDURE CarregarPrestacaoServico()
        LOCAL loc_oBO, loc_nResultado

        loc_oBO = THIS.this_oBusinessObject
        loc_oBO.this_cUfServico  = ""
        loc_oBO.this_cMunServico = ""

        IF !EMPTY(ALLTRIM(loc_oBO.this_cPrestservs))
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT b.estados AS estados, a.descs AS munici " + ;
                "FROM SigCdMun a, SigCdUfs b " + ;
                "WHERE RTRIM(a.codigos) = " + EscaparSQL(ALLTRIM(loc_oBO.this_cPrestservs)) + ;
                " AND a.ufibges = b.ufibges", "cursor_4c_PrestSrv")

            IF loc_nResultado >= 0 AND USED("cursor_4c_PrestSrv")
                IF RECCOUNT("cursor_4c_PrestSrv") > 0
                    loc_oBO.this_cUfServico  = ALLTRIM(cursor_4c_PrestSrv.estados)
                    loc_oBO.this_cMunServico = ALLTRIM(cursor_4c_PrestSrv.munici)
                ENDIF
            ENDIF

            IF USED("cursor_4c_PrestSrv")
                USE IN cursor_4c_PrestSrv
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * FormParaBO - Devolve ao BO o que o usuario digitou (todas as abas).
    * FUNCTION: .F. aborta a gravacao (Retornar nao segue com registro parcial).
    * Nao grava: Desconto, percentuais auxiliares, retencoes e total (calculados
    * ou somente leitura), nem prestservs (definido pelo Valid do Get_Mun).
    *===========================================================================
    PROCEDURE FormParaBO()
        LOCAL loc_oBO, loc_oP1, loc_oP2, loc_lOk, loc_oErro, loc_nIdx, loc_cTipo

        loc_lOk = .F.

        TRY
            loc_oBO = THIS.this_oBusinessObject
            loc_oP1 = THIS.pgf_4c_Paginas.Page1
            loc_oP2 = THIS.pgf_4c_Paginas.Page2

            loc_oBO.this_cSeries     = ALLTRIM(THIS.txt_4c_Serie.Value)
            loc_oBO.this_cNfis       = THIS.txt_4c_Nota.Value
            loc_oBO.this_cEspecienfs = ALLTRIM(THIS.txt_4c_Especie.Value)
            loc_oBO.this_dEmis       = THIS.txt_4c_Emissao.Value
            loc_oBO.this_dDtsaidas   = THIS.txt_4c_Saidas.Value
            loc_oBO.this_nSelos      = THIS.ValorNumerico(THIS.txt_4c_Selo.Value)
            loc_oBO.this_cCfis       = ALLTRIM(THIS.txt_4c_ClFiscal.Value)

            loc_oBO.this_nBasecipis  = loc_oP1.txt_4c_BaseIPI.Value
            loc_oBO.this_nValipis    = loc_oP1.txt_4c_ValorIPI.Value
            loc_oBO.this_nBasecip2s  = loc_oP1.txt_4c_BaseIpiIsento.Value
            loc_oBO.this_nBasecip3s  = loc_oP1.txt_4c_BaseIpiOutras.Value
            loc_oBO.this_nIpincreds  = loc_oP1.txt_4c_IpiNCred.Value
            loc_oBO.this_nBasecicms  = loc_oP1.txt_4c_BaseICMS.Value
            loc_oBO.this_nValicms    = loc_oP1.txt_4c_ValorICMS.Value
            loc_oBO.this_nBasecic2s  = loc_oP1.txt_4c_BaseIcmIsen.Value
            loc_oBO.this_nBasecic3s  = loc_oP1.txt_4c_BaseIcmOutras.Value
            loc_oBO.this_nBcicmss    = loc_oP1.txt_4c_BcIcmss.Value
            loc_oBO.this_nIcmss      = loc_oP1.txt_4c_Icmss.Value
            loc_oBO.this_nTotprods   = loc_oP1.txt_4c_TotalProds.Value
            loc_oBO.this_nTotnotas   = loc_oP1.txt_4c_TotalNf.Value
            loc_oBO.this_cNfechv     = ALLTRIM(loc_oP1.txt_4c_Chave.Value)
            loc_oBO.this_cNfechvc    = ALLTRIM(loc_oP1.txt_4c_ChaveC.Value)

            loc_oBO.this_nVlfretes   = loc_oP1.txt_4c_TFrete.Value
            loc_oBO.this_nFrtipis    = loc_oP1.txt_4c_FrtIpi.Value
            loc_oBO.this_nFrticms    = loc_oP1.txt_4c_FrtIcm.Value
            loc_oBO.this_cObsfretes  = loc_oP1.txt_4c_ObsFrete.Value
            loc_oBO.this_nVlseguros  = loc_oP1.txt_4c_TSeguros.Value
            loc_oBO.this_nSegipis    = loc_oP1.txt_4c_SegIpi.Value
            loc_oBO.this_nSegicms    = loc_oP1.txt_4c_SegIcm.Value
            loc_oBO.this_cObspliqs   = loc_oP1.txt_4c_ObsPliq.Value
            loc_oBO.this_nDespaces   = loc_oP1.txt_4c_DespAces.Value
            loc_oBO.this_nDesipis    = loc_oP1.txt_4c_DesIpi.Value
            loc_oBO.this_nDesicms    = loc_oP1.txt_4c_DesIcm.Value
            loc_oBO.this_cObspbrus   = loc_oP1.txt_4c_ObsPbru.Value

            *-- Frete: ListIndex 1-based eh o valor gravado; 0 (sem selecao) mantem o do BO
            loc_nIdx = loc_oP1.cbo_4c_Frete.ListIndex
            IF loc_nIdx >= 1
                loc_oBO.this_nFretes = loc_nIdx
            ENDIF

            loc_oBO.this_cCodtrans   = ALLTRIM(loc_oP1.txt_4c_Transp.Value)
            loc_oBO.this_cPlacas     = loc_oP1.txt_4c_Placa.Value
            loc_oBO.this_cUfplacas   = ALLTRIM(loc_oP1.txt_4c_UfPlaca.Value)
            loc_oBO.this_cObss       = loc_oP1.txt_4c_Obss.Value
            loc_oBO.this_nQtdes      = loc_oP1.txt_4c_Quantidade.Value
            loc_oBO.this_cEspes      = ALLTRIM(loc_oP1.txt_4c_Especie.Value)
            loc_oBO.this_cMarcas     = ALLTRIM(loc_oP1.txt_4c_Marca.Value)
            loc_oBO.this_cNumeros    = ALLTRIM(loc_oP1.txt_4c_Numero.Value)
            loc_oBO.this_nPliqs      = loc_oP1.txt_4c_PesoLiq.Value
            loc_oBO.this_nPbrus      = loc_oP1.txt_4c_PesoBruto.Value
            loc_oBO.this_cNdis       = ALLTRIM(loc_oP1.txt_4c_DI.Value)
            loc_oBO.this_dDregdis    = loc_oP1.txt_4c_DRegDI.Value
            loc_oBO.this_dDdesembs   = loc_oP1.txt_4c_DDesemb.Value

            *-- Aba Servicos
            loc_nIdx = loc_oP2.cbo_4c_Tptribsers.ListIndex
            IF loc_nIdx >= 1
                loc_oBO.this_nTptribsers = loc_nIdx
            ENDIF
            loc_oBO.this_cCodbenefs   = ALLTRIM(loc_oP2.txt_4c_Cbene.Value)
            loc_oBO.this_cCodsrvfis   = ALLTRIM(loc_oP2.txt_4c_Csrvfis.Value)
            loc_oBO.this_nVdeducoes   = loc_oP2.txt_4c_Vdedu.Value
            loc_oBO.this_nVdscconds   = loc_oP2.txt_4c_Vdscc.Value
            loc_oBO.this_nVdsciconds  = loc_oP2.txt_4c_Vdsvi.Value
            loc_oBO.this_nOutretens   = loc_oP2.txt_4c_Outretens.Value
            loc_oBO.this_nIssretidos  = MAX(loc_oP2.opt_4c_IssRetido.Value, 1) - 1

            *-- Tipo de nota: legado grava SUBSTR(valor, 1, 2) do item escolhido
            IF loc_oP2.cbo_4c_Tiponfs.ListIndex >= 1
                loc_cTipo = ALLTRIM(loc_oP2.cbo_4c_Tiponfs.DisplayValue)
                loc_oBO.this_cTiponfs = LEFT(loc_cTipo, 2)
            ENDIF

            loc_lOk = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Formsigopfis.FormParaBO")
        ENDTRY

        RETURN loc_lOk
    ENDPROC

    *===========================================================================
    * HabilitarCampos - When dos controles do legado, por modo.
    * Fora de INSERIR/ALTERAR tudo fica desabilitado, exceto Chave de Acesso
    * (GetChave.When = .T. sempre). Controles que o legado trava com When = .F.
    * nunca habilitam.
    *===========================================================================
    PROCEDURE HabilitarCampos(par_lEditar)
        LOCAL loc_lEd, loc_oBO, loc_cOp, loc_lCfgLivre, loc_nTipo, loc_lNota, loc_oP1, loc_oP2

        loc_oBO = THIS.this_oBusinessObject
        loc_oP1 = THIS.pgf_4c_Paginas.Page1
        loc_oP2 = THIS.pgf_4c_Paginas.Page2
        loc_lEd = par_lEditar
        loc_cOp = UPPER(ALLTRIM(loc_oBO.this_cOpEscolha))

        *-- ConfigGers byte 242 = "1" trava serie/especie/emissao/CFOP (SigOpCdd)
        loc_lCfgLivre = (SUBSTR(THIS.ValorTexto(THIS.LerCampoAlias("crSigOpCdd", "configgers", "")), 242, 1) != "1")
        loc_nTipo     = THIS.LerConfigOp("tiponfs", 0)

        *-- Cabecalho da ficha
        THIS.txt_4c_Serie.Enabled = (loc_cOp == "INSERIR" AND loc_lCfgLivre)

        loc_lNota = (loc_cOp == "INSERIR" AND loc_lCfgLivre AND ;
            (loc_nTipo < 3 OR (loc_nTipo = 4 AND THIS.this_nSerTipoNf < 3))) OR ;
            (loc_cOp == "ALTERAR" AND (loc_nTipo = 2 OR (loc_nTipo = 4 AND THIS.this_nSerTipoNf = 2)))
        THIS.txt_4c_Nota.Enabled = loc_lNota

        THIS.txt_4c_Especie.Enabled   = (loc_lEd AND loc_lCfgLivre)
        THIS.txt_4c_Emissao.Enabled   = (loc_lEd AND loc_lCfgLivre)
        THIS.txt_4c_Saidas.Enabled    = loc_lEd
        THIS.txt_4c_Selo.Enabled      = loc_lEd
        THIS.txt_4c_ClFiscal.Enabled  = (loc_lEd AND loc_lCfgLivre)
        THIS.txt_4c_DClFiscal.Enabled = (loc_lEd AND EMPTY(THIS.txt_4c_ClFiscal.Value))
        THIS.txt_4c_CfoSubs.Enabled   = .F.
        THIS.txt_4c_DCfoSub.Enabled   = .F.

        *-- Aba Impostos: sempre editaveis em INSERIR/ALTERAR
        THIS.HabilitarLista("THIS.pgf_4c_Paginas.Page1.", ;
            "TFrete|TSeguros|DespAces|Frete|ChaveC|Transp|Placa|UfPlaca|Obss|Quantidade|Especie|Marca|Numero|" + ;
            "PesoLiq|PesoBruto|DI|DRegDI|DDesemb", loc_lEd)

        *-- Impostos que o legado so libera com AltImpostos
        THIS.HabilitarLista("THIS.pgf_4c_Paginas.Page1.", ;
            "BaseIPI|ValorIPI|BaseICMS|ValorICMS|BcIcmss|Icmss|TotalNf|Desconto", ;
            loc_lEd AND loc_oBO.this_lAltImpostos)

        *-- Sempre travados (When = .F. no legado)
        THIS.HabilitarLista("THIS.pgf_4c_Paginas.Page1.", ;
            "TotalProds|Estado|Cidade|Endereco|BaseIcmIsen|BaseIcmOutras|BaseIpiIsento|BaseIpiOutras|IpiNCred", .F.)

        *-- Chave de acesso: GetChave.When = .T. em qualquer modo
        loc_oP1.txt_4c_Chave.Enabled = .T.

        *-- Campos de descricao: so editam quando o campo de origem esta vazio
        loc_oP1.txt_4c_Nome.Enabled     = (loc_lEd AND EMPTY(loc_oP1.txt_4c_Transp.Value))
        loc_oP1.txt_4c_ObsFrete.Enabled = (loc_lEd AND loc_oP1.txt_4c_TFrete.Value = 0)
        loc_oP1.txt_4c_ObsPliq.Enabled  = (loc_lEd AND loc_oP1.txt_4c_PesoLiq.Value = 0)
        loc_oP1.txt_4c_ObsPbru.Enabled  = (loc_lEd AND loc_oP1.txt_4c_PesoBruto.Value = 0)

        *-- ImpEtiqueta.When: tudo, menos PROCURAR
        loc_oP1.cnt_4c_Botoes.cmd_4c_ImpEtiqueta.Enabled = (loc_cOp != "PROCURAR")

        *-- Aba Servicos
        THIS.HabilitarLista("THIS.pgf_4c_Paginas.Page2.", ;
            "Tptribsers|Uf|Mun|Cbene|Csrvfis|Vdedu|Vdscc|Vdsvi|Outretens|IssRetido|Tiponfs", loc_lEd)
        loc_oP2.txt_4c_Dbene.Enabled   = (loc_lEd AND EMPTY(loc_oP2.txt_4c_Cbene.Value))
        loc_oP2.txt_4c_Dsrvfis.Enabled = (loc_lEd AND EMPTY(loc_oP2.txt_4c_Csrvfis.Value))

        THIS.AtualizarHabilitacaoFiscal()
    ENDPROC

    *-- Liga/desliga Enabled de uma lista de controles ("nome|nome|...") sem o
    *-- prefixo do tipo: tenta txt_4c_, cbo_4c_ e opt_4c_ (o nome do controle
    *-- eh o mesmo sufixo do legado).
    PROCEDURE HabilitarLista(par_cCaminho, par_cLista, par_lValor)
        LOCAL loc_nI, loc_nQtd, loc_cNome, loc_cPref, loc_nP, loc_oCtrl
        LOCAL ARRAY loc_aNomes[1]
        LOCAL ARRAY loc_aPref[3]

        loc_aPref[1] = "txt_4c_"
        loc_aPref[2] = "cbo_4c_"
        loc_aPref[3] = "opt_4c_"

        loc_nQtd = ALINES(loc_aNomes, STRTRAN(par_cLista, "|", CHR(13)))
        FOR loc_nI = 1 TO loc_nQtd
            loc_cNome = ALLTRIM(loc_aNomes[loc_nI])
            FOR loc_nP = 1 TO 3
                loc_cPref = loc_aPref[loc_nP]
                IF !EMPTY(loc_cNome) AND TYPE(par_cCaminho + loc_cPref + loc_cNome) = "O"
                    loc_oCtrl = EVALUATE(par_cCaminho + loc_cPref + loc_cNome)
                    loc_oCtrl.Enabled = par_lValor
                ENDIF
            ENDFOR
        ENDFOR
    ENDPROC

    *-- When dos campos de IPI/ICMS de frete/seguro/despesa: dependem da CFOP
    *-- (SigCdCfo.frticms/frtipis/segicms/segipis/desicms/desipis = 1) e do valor
    *-- base diferente de zero. Public: reaplicar apos mudar CFOP ou os valores.
    PROCEDURE AtualizarHabilitacaoFiscal()
        LOCAL loc_lEd, loc_oP1, loc_nFrtIcm, loc_nFrtIpi, loc_nSegIcm, loc_nSegIpi, loc_nDesIcm, loc_nDesIpi

        loc_oP1 = THIS.pgf_4c_Paginas.Page1
        loc_lEd = THIS.OperacaoEditavel()

        STORE 0 TO loc_nFrtIcm, loc_nFrtIpi, loc_nSegIcm, loc_nSegIpi, loc_nDesIcm, loc_nDesIpi

        IF loc_lEd AND !EMPTY(ALLTRIM(THIS.txt_4c_ClFiscal.Value))
            IF THIS.ExisteExato("SigCdCfo", "codigos", 10, THIS.txt_4c_ClFiscal.Value, "", ;
                    "frticms, frtipis, segicms, segipis, desicms, desipis")
                loc_nFrtIcm = THIS.ValorNumerico(TratarNulo(cursor_4c_LkpExato.frticms, 0))
                loc_nFrtIpi = THIS.ValorNumerico(TratarNulo(cursor_4c_LkpExato.frtipis, 0))
                loc_nSegIcm = THIS.ValorNumerico(TratarNulo(cursor_4c_LkpExato.segicms, 0))
                loc_nSegIpi = THIS.ValorNumerico(TratarNulo(cursor_4c_LkpExato.segipis, 0))
                loc_nDesIcm = THIS.ValorNumerico(TratarNulo(cursor_4c_LkpExato.desicms, 0))
                loc_nDesIpi = THIS.ValorNumerico(TratarNulo(cursor_4c_LkpExato.desipis, 0))
            ENDIF
            THIS.FecharExato()
        ENDIF

        WITH loc_oP1
            .txt_4c_PfrtIcm.Enabled = (loc_nFrtIcm = 1 AND .txt_4c_TFrete.Value <> 0)
            .txt_4c_FrtIcm.Enabled  = .txt_4c_PfrtIcm.Enabled
            .txt_4c_PfrtIPI.Enabled = (loc_nFrtIpi = 1 AND .txt_4c_TFrete.Value <> 0)
            .txt_4c_FrtIpi.Enabled  = .txt_4c_PfrtIPI.Enabled
            .txt_4c_PSegIcm.Enabled = (loc_nSegIcm = 1 AND .txt_4c_TSeguros.Value <> 0)
            .txt_4c_SegIcm.Enabled  = .txt_4c_PSegIcm.Enabled
            .txt_4c_PSegIpi.Enabled = (loc_nSegIpi = 1 AND .txt_4c_TSeguros.Value <> 0)
            .txt_4c_SegIpi.Enabled  = .txt_4c_PSegIpi.Enabled
            .txt_4c_PDesIcm.Enabled = (loc_nDesIcm = 1 AND .txt_4c_DespAces.Value <> 0)
            .txt_4c_DesIcm.Enabled  = .txt_4c_PDesIcm.Enabled
            .txt_4c_PDesIpi.Enabled = (loc_nDesIpi = 1 AND .txt_4c_DespAces.Value <> 0)
            .txt_4c_DesIpi.Enabled  = .txt_4c_PDesIpi.Enabled
        ENDWITH
    ENDPROC

    *-- Foca o campo que o BO.ValidarDados apontou (nomes do legado em this_cCampoFoco)
    PROCEDURE FocarCampo(par_cCampo)
        LOCAL loc_cCampo

        loc_cCampo = UPPER(ALLTRIM(IIF(VARTYPE(par_cCampo) = "C", par_cCampo, "")))

        DO CASE
            CASE loc_cCampo == "GET_CLFISCAL"
                THIS.txt_4c_ClFiscal.SetFocus()
            CASE loc_cCampo == "GET_SAIDAS"
                THIS.txt_4c_Saidas.SetFocus()
            CASE loc_cCampo == "GETCHAVE"
                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.pgf_4c_Paginas.Page1.txt_4c_Chave.SetFocus()
            CASE loc_cCampo == "GET_CBENE"
                THIS.AlternarPagina(2)
                THIS.pgf_4c_Paginas.Page2.txt_4c_Cbene.SetFocus()
        ENDCASE
    ENDPROC

    *===========================================================================
    * AplicarRetornoAoMovimento - O que o ok.Click legado faz na ficha do movimento
    * depois de validar: Notas = NFis (DigDoc <> 4); em INSERIR/ALTERAR recompoe
    * o Valos com IPI + frete + seguro + despesas (quando ha itens) e recalcula
    * vencimentos de parcela automatica. O ramo de NfServicos = 3 em edicao nao
    * faz nada (corpo comentado no legado). Cada cursor eh opcional: a ficha
    * pode nao te-lo aberto.
    *===========================================================================
    PROCEDURE AplicarRetornoAoMovimento()
        LOCAL loc_oBO, loc_cMov, loc_lEd, loc_nArea, loc_nItens, loc_nValos, loc_dEmis

        loc_oBO   = THIS.this_oBusinessObject
        loc_lEd   = THIS.OperacaoEditavel()
        loc_nArea = SELECT()
        loc_cMov  = IIF(USED(loc_oBO.this_cCursorMov), loc_oBO.this_cCursorMov, "TprMvCab")

        IF USED(loc_cMov) AND !(loc_oBO.this_nNfServicos = 3 AND loc_lEd)
            IF THIS.LerConfigOp("digdoc", 0) <> 4 AND (loc_lEd OR loc_oBO.this_lTemRegistro)
                IF TYPE(loc_cMov + ".notas") != "U"
                    REPLACE notas WITH loc_oBO.this_cNfis IN (loc_cMov)
                ENDIF
            ENDIF

            IF loc_lEd
                *-- Valos = ValInis + ValServs + ValEncs + ValVars + IPI + frete + seguro + despesas
                loc_nItens = 0
                IF USED("crTpmMvItn")
                    SELECT crTpmMvItn
                    COUNT TO loc_nItens FOR !EMPTY(Cpros) AND Qtds <> 0
                ENDIF

                IF loc_nItens > 0 AND TYPE(loc_cMov + ".valos") != "U"
                    loc_nValos = THIS.ValorNumerico(THIS.LerCampoAlias(loc_cMov, "valinis", 0)) + ;
                        THIS.ValorNumerico(THIS.LerCampoAlias(loc_cMov, "valservs", 0)) + ;
                        THIS.ValorNumerico(THIS.LerCampoAlias(loc_cMov, "valencs", 0)) + ;
                        THIS.ValorNumerico(THIS.LerCampoAlias(loc_cMov, "valvars", 0)) + ;
                        loc_oBO.this_nValipis + loc_oBO.this_nVlfretes + ;
                        loc_oBO.this_nVlseguros + loc_oBO.this_nDespaces
                    REPLACE valos WITH loc_nValos IN (loc_cMov)
                ENDIF

                *-- Parcelas automaticas recalculadas: Vencs = nDias + data de emissao
                IF THIS.LerConfigOp("parautos", 0) = 1 AND THIS.LerConfigOp("parrecals", 0) = 1 AND USED("xPar")
                    loc_dEmis = ConverterParaData(loc_oBO.this_dEmis)
                    SELECT xPar
                    SCAN
                        REPLACE Vencs WITH xPar.nDias + loc_dEmis IN xPar
                    ENDSCAN
                ENDIF
            ENDIF
        ENDIF

        IF USED("csSigCdPro")
            USE IN csSigCdPro
        ENDIF

        IF loc_nArea > 0 AND USED(loc_nArea)
            SELECT (loc_nArea)
        ENDIF
    ENDPROC

    *-- Legado: With Thisform.parentform / .Enabled = .T. (a ficha foi desabilitada
    *-- enquanto este form modal esteve aberto)
    PROCEDURE LiberarFichaPai()
        IF VARTYPE(THIS.this_oFormPai) = "O"
            IF PEMSTATUS(THIS.this_oFormPai, "Enabled", 5)
                THIS.this_oFormPai.Enabled = .T.
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * AlternarPagina - Troca a aba (1 = Impostos, 2 = Servicos)
    * Funil unico de troca de aba (legado: Pagina.ActivePage).
    *===========================================================================
    PROCEDURE AlternarPagina(par_nPagina)
        IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
            par_nPagina = 1
        ENDIF

        THIS.pgf_4c_Paginas.ActivePage = par_nPagina
        THIS.this_cModoAtual = "DADOS"
        THIS.AjustarBotoesPorModo()
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - AddObject cria com Visible=.F.
    * Percorre Controls e Pages. Controles que o legado mantem ocultos
    * (this_cNomesFlutuantes) NAO tem o Visible alterado, mas seus filhos
    * sao tornados visiveis para quando o container for exibido.
    * OptionGroup/CommandGroup nao sao percorridos (Buttons(N) nao sao Controls).
    *===========================================================================
    PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_nP, loc_oObjeto, loc_cBase, loc_lFlutuante

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                loc_cBase = UPPER(loc_oObjeto.BaseClass)
                loc_lFlutuante = ("|" + UPPER(loc_oObjeto.Name) + "|") $ THIS.this_cNomesFlutuantes

                *-- Containers que nascem ocultos nao sao forcados a Visible = .T.
                IF !loc_lFlutuante AND INLIST(UPPER(loc_oObjeto.Name), "CNT_4C_CABECALHO")
                    loc_lFlutuante = .T.
                ENDIF

                IF !loc_lFlutuante AND PEMSTATUS(loc_oObjeto, "Visible", 5)
                    loc_oObjeto.Visible = .T.
                ENDIF

                DO CASE
                    CASE loc_cBase == "PAGEFRAME"
                        FOR loc_nP = 1 TO loc_oObjeto.PageCount
                            THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
                        ENDFOR

                    CASE loc_cBase == "CONTAINER" OR loc_cBase == "PAGE"
                        THIS.TornarControlesVisiveis(loc_oObjeto)
                ENDCASE
            ENDIF
        ENDFOR
    ENDPROC

    *===========================================================================
    * Destroy - Libera referencias. DODEFAULT() por ultimo: FormBase.Destroy
    * reconstroi o menu principal apos form modal.
    *===========================================================================
    PROCEDURE Destroy()
        THIS.this_oBusinessObject = .NULL.
        THIS.this_oFormPai        = .NULL.
        DODEFAULT()
    ENDPROC

    *===========================================================================
    * AplicarRegrasInitLegado - visibilidade/descricoes que o Init legado define
    * a cada abertura (chave referenciada, Gerar XML, Etiquetas, Selo, descricao
    * do CFOP, Gerar NF-e em consulta, chave editavel em nota de entrada)
    *===========================================================================
    PROCEDURE AplicarRegrasInitLegado(par_cModo)
        LOCAL loc_oP1, loc_oBO, loc_lSelo, loc_cSerie, loc_cEmps, loc_lRef
        loc_oP1 = THIS.pgf_4c_Paginas.Page1
        loc_oBO = THIS.this_oBusinessObject

        *-- Nota complementar: chave de acesso da NF-e referenciada
        loc_lRef = INLIST(THIS.LerConfigOp("nfcompls", 0), 1, 2, 3, 4, 5)
        loc_oP1.txt_4c_ChaveC.Visible   = loc_lRef
        loc_oP1.lbl_4c_Label36.Visible  = loc_lRef

        *-- Gerar XML so com pedido WEB; Etiquetas so com etiqueta de garantia
        loc_oP1.cnt_4c_Botoes.cmd_4c_Fwbtnm6.Visible     = !EMPTY(ALLTRIM(THIS.ValorTexto(THIS.LerCampoMov("pedidoweb", ""))))
        loc_oP1.cnt_4c_Botoes.cmd_4c_ImpEtiqueta.Visible = (THIS.LerCampoAlias("crSigOpCdd", "etigar", 0) = 1)

        *-- Selo: serie da operacao com SeloTrans = 1 (empresa + serie, senao serie geral)
        loc_lSelo  = .F.
        loc_cSerie = THIS.ValorTexto(THIS.LerConfigOp("series", ""))
        loc_cEmps  = PADR(THIS.ValorTexto(THIS.LerCampoMov("emps", "")), 3)
        IF SQLEXEC(gnConnHandle, "SELECT TOP 1 SeloTrans FROM SigCdSer WHERE EmpCods IN (" + ;
                EscaparSQL(loc_cEmps + loc_cSerie) + ", " + EscaparSQL(SPACE(3) + loc_cSerie) + ;
                ") ORDER BY CASE WHEN EmpCods = " + EscaparSQL(loc_cEmps + loc_cSerie) + " THEN 0 ELSE 1 END", ;
                "cursor_4c_RegraTmp") > 0
            loc_lSelo = (RECCOUNT("cursor_4c_RegraTmp") > 0 AND NVL(cursor_4c_RegraTmp.SeloTrans, 0) = 1)
        ENDIF
        THIS.lbl_4c_Say_Selo.Visible = loc_lSelo
        THIS.lbl_4c_Say_Selo.Enabled = loc_lSelo
        THIS.txt_4c_Selo.Visible     = loc_lSelo
        THIS.txt_4c_Selo.Enabled     = loc_lSelo AND INLIST(par_cModo, "INSERIR", "ALTERAR")

        *-- Descricao do CFOP (Desc2s, senao Descricaos) e do CFOP de substituicao
        THIS.txt_4c_DClFiscal.Value = THIS.DescricaoCfop(THIS.ValorTexto(loc_oBO.this_cCfis))
        IF PEMSTATUS(loc_oBO, "this_cCfosubs", 5) AND !EMPTY(ALLTRIM(THIS.ValorTexto(loc_oBO.this_cCfosubs)))
            THIS.txt_4c_DCfoSub.Value = THIS.DescricaoCfop(loc_oBO.this_cCfosubs)
        ENDIF

        *-- Aba Servicos so com serie de servico (legado: Pagina.Servicos.Enabled = InList(NfServicos,1,3))
        THIS.pgf_4c_Paginas.Page2.Enabled = INLIST(THIS.ValorNumerico(loc_oBO.this_nNfServicos), 1, 3)

        *-- Consulta: Gerar NF-e fica habilitado; nota de entrada: chave editavel
        IF !INLIST(par_cModo, "INSERIR", "ALTERAR", "EXCLUIR")
            loc_oP1.cnt_4c_Botoes.cmd_4c_Fwbtnm7.Enabled = .T.
        ENDIF
        IF THIS.LerConfigOp("opers", 0) = 1
            loc_oP1.txt_4c_Chave.ReadOnly = .F.
        ENDIF

        IF USED("cursor_4c_RegraTmp")
            USE IN cursor_4c_RegraTmp
        ENDIF
    ENDPROC

    PROCEDURE DescricaoCfop(par_cCfop)
        LOCAL loc_cDesc
        loc_cDesc = ""
        IF !EMPTY(ALLTRIM(par_cCfop)) AND SQLEXEC(gnConnHandle, "SELECT TOP 1 Desc2s, Descricaos FROM SigCdCfo WHERE Codigos = " + ;
                EscaparSQL(par_cCfop), "cursor_4c_RegraCfo") > 0
            IF RECCOUNT("cursor_4c_RegraCfo") > 0
                loc_cDesc = IIF(EMPTY(NVL(cursor_4c_RegraCfo.Desc2s, "")), NVL(cursor_4c_RegraCfo.Descricaos, ""), cursor_4c_RegraCfo.Desc2s)
            ENDIF
            USE IN cursor_4c_RegraCfo
        ENDIF
        RETURN loc_cDesc
    ENDPROC

ENDDEFINE
