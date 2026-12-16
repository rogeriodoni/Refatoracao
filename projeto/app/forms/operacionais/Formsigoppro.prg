*==============================================================================
* Formsigoppro.prg - Itens da Movimentacao (Produtos)
* Form OPERACIONAL (dialogo modal aberto pela ficha de movimentacao)
* Legado: SIGOPPRO.SCX (1050 x 617)
* BO: sigopproBO (tabela SigMvItn)
*
* FASE 3/8 - Estrutura base:
*   - Propriedades, Init, InicializarForm, ConfigurarPageFrame, Destroy
*   - Cabecalho (cnt_4c_Cabecalho), PageFrame de 4 paginas (pgf_4c_1)
*   - Containers das barras de botoes (cnt_4c_BotoesAcao, cnt_4c_Botoes)
*
* FASE 6/8 - Campos restantes e lookups (ver ConfigurarAbaProdutoParte2,
*   ConfigurarAbaFiscal, RegistrarEventos, AbrirLookup*, conferencia)
*
* FASE 4/8 - Grades, botoes e carga:
*   - ConfigurarGrades: grd_4c_Itens (fwGrade), grd_4c_ItensR (fwGradeR) e
*     grd_4c_Precos (grdPrecos), 25 colunas cada nas duas primeiras
*   - VincularGrade/AjustarGrades: bind em crTpmMvItn + larguras/mascaras
*     conforme a configuracao da operacao (SigCdOpe/SigOpCdc/SigOpCdd/SigOpCdi)
*   - ConfigurarBotoes/AjustarBotoes: barras superior e inferior + Retornar
*   - CarregarDados (funil de carga das grades) e AlternarPagina (PageOrder)
*
* Convencao de nomes adotada para as proximas fases:
*   Barra superior (Top=81)  -> filhos de cnt_4c_BotoesAcao (Left relativo a 14)
*   Barra inferior (Top=359) -> filhos de cnt_4c_Botoes     (Left relativo a 46)
*   Grades                   -> grd_4c_Itens (fwGrade), grd_4c_ItensR (fwGradeR),
*                               grd_4c_Precos (grdPrecos)
*   Paginas do pgf_4c_1      -> Page1=pgContas (ordem 2), Page2=pgProds (ordem 1),
*                               Page3=pgFiscs (ordem 3), Page4=pgPrecos (ordem 4)
*==============================================================================

DEFINE CLASS Formsigoppro AS FormBase

    *--------------------------------------------------------------------------
    * Propriedades visuais (espelho do SCX legado)
    *--------------------------------------------------------------------------
    Width           = 1050
    Height          = 617
    BorderStyle     = 2
    AutoCenter      = .T.
    ShowWindow = 1
    ControlBox      = .F.
    MaxButton       = .F.
    MinButton       = .F.
    Movable         = .F.
    KeyPreview      = .T.
    TitleBar        = 0
    WindowType      = 1
    WindowState     = 0
    AlwaysOnTop     = .F.
    ShowTips        = .T.
    DataSession     = 2
    Caption         = "Produtos"

    *--------------------------------------------------------------------------
    * Propriedades da instancia
    *--------------------------------------------------------------------------

    *-- Form pai (ficha de movimentacao) que abriu este dialogo
    this_oParentForm        = .NULL.

    *-- DataSession corrente antes do Init (restaurada no Destroy)
    this_nSessaoOriginal    = 0

    *-- DataSession do form pai (onde vivem os cursores crTpmMvItn, crSigCdOpe...)
    this_nSessaoPai         = 0

    *-- Modo recebido do pai: INSERIR / ALTERAR / CONSULTAR
    this_cModoAtual         = "CONSULTAR"

    *-- Controles que nascem OCULTOS no SCX (Visible = .F.) e que
    *-- TornarControlesVisiveis NAO pode ligar. Nomes em maiusculas, entre barras.
    this_cInvisiveis        = "|CNT_4C_OBS|TXT_4C_VALORS|LBL_4C_LBLVALORS|" + ;
        "TXT_4C_CODCORS|LBL_4C_LBLCODCORS|TXT_4C_CODTAMS|LBL_4C_LBLCODTAMS|" + ;
        "LBL_4C_LABEL15|TXT_4C_GERDIFORS|IMG_4C_IMGPRODS|GRD_4C_PRECOS|" + ;
        "CMD_4C_BTNRETCASH|CMD_4C_BTNDEVOLU|CMD_4C_BTNRECIMPS|CMD_4C_BTNALTIMPS|" + ;
        "CMD_4C_BTNCOTACAO|CMD_4C_BTNTOTITENS|CMD_4C_BTNCARREGAR|CHK_4C_BTNVERIMPS|" + ;
        "CMD_4C_BTNDET|CMD_4C_BTNLOCDES|"

    *-- ControlSources dos campos de dados (uma linha por campo: caminho|fonte).
    *-- Ligados em VincularCampos, so quando o cursor existe na sessao corrente.
    this_cFontes            = ""

    *-- Guardas de reentrancia (picker modal / conferencia / atualizacao de linha)
    this_lEmLookup          = .F.
    this_lEmConferencia     = .F.
    this_lAtualizando       = .F.

    *-- BuscaProduto/lProcuraCB do legado: getBusca.Valid liga, LostFocus devolve o foco
    this_lProcuraCB         = .F.

    *-- Ultimo arquivo temporario da imagem do produto (apagado no Destroy)
    this_cArqImagem         = ""

    *-- FASE 7: estado dos botoes. Os nomes CItem / Op_escolha / fwgrade /
    *-- fwgradeR / Calc_valite / ApaIte / ExcluirPro sao o CONTRATO que os
    *-- dialogos filhos ja migrados (Formsigopexi, Formsigopped...) leem no
    *-- form pai - nao renomear.
    CItem                   = 0
    Op_escolha              = ""
    fwgrade                 = .NULL.
    fwgradeR                = .NULL.
    this_lAutPreco          = .F.
    this_cBuscaProduto      = ""

    *--------------------------------------------------------------------------
    * Init - Recebe o form pai e a DataSession dele
    * par_oParentForm : form pai (poForm do legado)
    * par_nSessaoPai  : DataSessionId do pai (pnDatSes do legado)
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_oParentForm, par_nSessaoPai)
        LOCAL loc_lPai

        THIS.this_nSessaoOriginal = SET("Datasession")
        loc_lPai = (VARTYPE(par_oParentForm) = "O")

        THIS.this_oParentForm = IIF(loc_lPai, par_oParentForm, .NULL.)
        THIS.this_nSessaoPai  = IIF(VARTYPE(par_nSessaoPai) = "N", par_nSessaoPai, 0)

        *-- Legado: Set DataSession To pnDatSes (trabalha nos cursores do pai).
        *-- Feito ANTES de criar o BO para que ele registre a sessao do pai.
        IF THIS.this_nSessaoPai > 0
            SET DATASESSION TO (THIS.this_nSessaoPai)
        ENDIF

        THIS.this_oBusinessObject = CREATEOBJECT("sigopproBO")
        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            MsgErro("Erro ao criar sigopproBO.", "Erro em Init")
            RETURN .F.
        ENDIF

        *-- Modo de operacao: consulta quando DigItens = 3 ou 8; senao o do pai
        THIS.DefinirModoOperacao()

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * DefinirModoOperacao - Op_Escolha do legado
    * Iif(InList(crSigCdOpe.DigItens, 3, 8), 'CONSULTAR', poForm.pcEscolha)
    *--------------------------------------------------------------------------
    PROCEDURE DefinirModoOperacao()
        LOCAL loc_cModo, loc_lConsulta

        loc_cModo     = "CONSULTAR"
        loc_lConsulta = .F.

        IF USED("crSigCdOpe") AND TYPE("crSigCdOpe.DigItens") = "N"
            loc_lConsulta = INLIST(crSigCdOpe.DigItens, 3, 8)
        ENDIF

        IF !loc_lConsulta AND VARTYPE(THIS.this_oParentForm) = "O"
            IF PEMSTATUS(THIS.this_oParentForm, "pcEscolha", 5)
                IF VARTYPE(THIS.this_oParentForm.pcEscolha) = "C" AND ;
                        !EMPTY(THIS.this_oParentForm.pcEscolha)
                    loc_cModo = UPPER(ALLTRIM(THIS.this_oParentForm.pcEscolha))
                ENDIF
            ENDIF
        ENDIF

        THIS.this_cModoAtual = loc_cModo
        THIS.this_oBusinessObject.this_cOpEscolha = loc_cModo
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Monta a estrutura base do dialogo
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            *-- DataSession privada: restaurar locale (CLAUDE.md 9.4)
            SET DATE TO BRITISH
            SET CENTURY ON

            THIS.ConfigurarPageFrame()

            THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
            THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

            *-- AddObject cria com Visible = .F.; liga tudo menos os ocultos do SCX
            THIS.TornarControlesVisiveis(THIS)

            *-- Botoes por configuracao da operacao (legado: ajustaobjs)
            THIS.AjustarBotoes()

            *-- Grades ligadas a crTpmMvItn + estado da aba Precificacao.
            *-- CarregarDados termina na aba "Dados do Produto" (PageOrder 1).
            THIS.CarregarDados()

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - Orquestra os blocos estruturais do form
    * Ordem de criacao = ordem de z-order: cabecalho primeiro (fica por tras)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"

        THIS.ConfigurarCabecalho()
        THIS.ConfigurarContainersBotoes()
        THIS.ConfigurarPaginas()
        THIS.ConfigurarPaginaDados()
        THIS.ConfigurarGrades()
        THIS.ConfigurarBotoes()

        *-- Por ultimo: os eventos ligam controles de paginas, grades e botoes
        THIS.RegistrarEventos()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCabecalho - cntSombra do legado
    * Original: Top=-1, Left=-1, Width=1057, Height=80, BackColor=100,100,100
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCabecalho()
        LOCAL loc_oCab

        THIS.AddObject("cnt_4c_Cabecalho", "Container")
        loc_oCab = THIS.cnt_4c_Cabecalho
        WITH loc_oCab
            .Top         = -1
            .Left        = -1
            .Width       = 1057
            .Height      = 80
            .BackStyle   = 1
            .BackColor   = RGB(100,100,100)
            .BorderWidth = 0
        ENDWITH

        loc_oCab.AddObject("lbl_4c_Sombra", "Label")
        WITH loc_oCab.lbl_4c_Sombra
            .Top        = 18
            .Left       = 10
            .Width      = 769
            .Height     = 40
            .AutoSize   = .F.
            .BackStyle  = 0
            .FontName   = "Tahoma"
            .FontSize   = 18
            .FontBold   = .T.
            .ForeColor  = RGB(0,0,0)
            .WordWrap   = .T.
            .Alignment  = 0
            .Caption    = THIS.Caption
        ENDWITH

        loc_oCab.AddObject("lbl_4c_Titulo", "Label")
        WITH loc_oCab.lbl_4c_Titulo
            .Top        = 17
            .Left       = 10
            .Width      = 769
            .Height     = 46
            .AutoSize   = .F.
            .BackStyle  = 0
            .FontName   = "Tahoma"
            .FontSize   = 18
            .FontBold   = .T.
            .ForeColor  = RGB(255,255,255)
            .WordWrap   = .T.
            .Alignment  = 0
            .Caption    = THIS.Caption
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarContainersBotoes - Barras de botoes (containers transparentes)
    * Barra superior: botoes do SCX em Top=81, Left 14..1033 (Height 40)
    * Barra inferior: botoes do SCX em Top=359, Left 46..1046 (Height 40)
    * Os botoes sao criados nas proximas fases com Left relativo ao container.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarContainersBotoes()
        THIS.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH THIS.cnt_4c_BotoesAcao
            .Top         = 81
            .Left        = 14
            .Width       = 1019
            .Height      = 40
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        THIS.AddObject("cnt_4c_Botoes", "Container")
        WITH THIS.cnt_4c_Botoes
            .Top         = 359
            .Left        = 46
            .Width       = 1000
            .Height      = 40
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginas - pgfPagina do legado (4 paginas, abas visiveis)
    * Original: Top=403, Left=7, Width=1035, Height=213, TabStyle=1
    * Page1 pgContas (PageOrder 2) / Page2 pgProds (1) / Page3 pgFiscs (3) /
    * Page4 pgPrecos (4). Pages NAO sao renomeadas (.Page1/.Page2 mantidos).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginas()
        LOCAL loc_oPgf

        THIS.AddObject("pgf_4c_1", "PageFrame")
        loc_oPgf = THIS.pgf_4c_1

        WITH loc_oPgf
            .PageCount = 4
            .TabStyle  = 1
            .Top       = 403
            .Left      = 7
            .Width     = 1035
            .Height    = 213
            .Themes    = .F.
        ENDWITH

        *-- Page1: Dados da Movimentacao (pgContas)
        WITH loc_oPgf.Page1
            .Caption   = "Dados da M\<ovimenta" + CHR(231) + CHR(227) + "o"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackColor = RGB(255,255,255)
            .ForeColor = RGB(90,90,90)
        ENDWITH

        *-- Page2: Dados do Produto (pgProds)
        WITH loc_oPgf.Page2
            .Caption   = "Dados do \<Produto"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackColor = RGB(255,255,255)
            .ForeColor = RGB(90,90,90)
        ENDWITH

        *-- Page3: Dados Fiscais (pgFiscs)
        WITH loc_oPgf.Page3
            .Caption   = "Dados \<Fiscais"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackColor = RGB(255,255,255)
            .ForeColor = RGB(90,90,90)
        ENDWITH

        *-- Page4: Precificacao (pgPrecos)
        WITH loc_oPgf.Page4
            .Caption   = "Preci\<fica" + CHR(231) + CHR(227) + "o"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackColor = RGB(255,255,255)
            .ForeColor = RGB(90,90,90)
        ENDWITH

        *-- Ordem das abas (PageOrder do SCX). Page1 -> 2 troca com Page2 -> 1.
        loc_oPgf.Page1.PageOrder = 2
        loc_oPgf.Page2.PageOrder = 1
        loc_oPgf.Page3.PageOrder = 3
        loc_oPgf.Page4.PageOrder = 4

        *-- Sem Visible o PageFrame aparece em branco
        loc_oPgf.Visible = .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - Campos das paginas do pgf_4c_1
    * FASE 5/8: Page1 (pgContas) completa + metade superior da Page2 (pgProds).
    * Os Tops/Lefts sao os do SCX (Page de PageFrame com abas visiveis: sem a
    * compensacao de +29 dos forms CRUD).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        THIS.ConfigurarAbaMovimentacao()
        THIS.ConfigurarAbaProdutoParte1()
        THIS.ConfigurarAbaProdutoParte2()
        THIS.ConfigurarAbaFiscal()
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarLabel - Label de dados (classe say do legado)
    * Largura omitida (0): mede o TEXTO (AutoSize eh no-op em AddObject).
    * Alignment = 0 e ForeColor 90,90,90 (regras #12 e #23).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarLabel(par_oPai, par_cNome, par_cCaption, par_nLeft, ;
            par_nTop, par_nWidth, par_nHeight, par_lNegrito)
        LOCAL loc_oLbl, loc_cEstilo, loc_nLargura

        loc_cEstilo  = IIF(par_lNegrito, "B", "N")
        loc_nLargura = par_nWidth
        IF loc_nLargura <= 0
            loc_nLargura = TXTWIDTH(par_cCaption, "Tahoma", 8, loc_cEstilo) * ;
                FONTMETRIC(6, "Tahoma", 8, loc_cEstilo) + 4
        ENDIF

        par_oPai.AddObject(par_cNome, "Label")
        loc_oLbl = EVALUATE("par_oPai." + par_cNome)

        WITH loc_oLbl
            .AutoSize  = .F.
            .WordWrap  = .F.
            .BackStyle = 0
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = par_lNegrito
            .ForeColor = RGB(90,90,90)
            .Caption   = par_cCaption
            .Left      = par_nLeft
            .Top       = par_nTop
            .Width     = loc_nLargura
            .Height    = par_nHeight
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarTexto - TextBox de dados. Devolve o objeto para ajustes finos.
    * par_cFonte : ControlSource do legado (alias.coluna) ou "" quando nao ha
    * par_xValor : Value inicial de campo SEM fonte (0 numerico); omitido = ""
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION AdicionarTexto(par_oPai, par_cNome, par_nLeft, par_nTop, ;
            par_nWidth, par_nHeight, par_cFonte, par_cTip, par_lSomenteLeitura, par_xValor)
        LOCAL loc_oTxt

        par_oPai.AddObject(par_cNome, "TextBox")
        loc_oTxt = EVALUATE("par_oPai." + par_cNome)

        WITH loc_oTxt
            .Left          = par_nLeft
            .Top           = par_nTop
            .Width         = par_nWidth
            .Height        = par_nHeight
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .ForeColor     = RGB(90,90,90)
            .BorderColor   = RGB(90,90,90)
            .ToolTipText   = par_cTip
            .ReadOnly      = par_lSomenteLeitura
            IF VARTYPE(par_xValor) = "N"
                .Value = par_xValor
            ENDIF
        ENDWITH

        THIS.RegistrarFonte(loc_oTxt, par_cFonte)

        RETURN loc_oTxt
    ENDFUNC

    *--------------------------------------------------------------------------
    * AdicionarMemo - EditBox de uma linha (classe fwmemo do legado)
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION AdicionarMemo(par_oPai, par_cNome, par_nLeft, par_nTop, ;
            par_nWidth, par_nHeight, par_cFonte, par_cTip, par_lSomenteLeitura)
        LOCAL loc_oMemo

        par_oPai.AddObject(par_cNome, "EditBox")
        loc_oMemo = EVALUATE("par_oPai." + par_cNome)

        WITH loc_oMemo
            .Left          = par_nLeft
            .Top           = par_nTop
            .Width         = par_nWidth
            .Height        = par_nHeight
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .ForeColor     = RGB(90,90,90)
            .BorderColor   = RGB(90,90,90)
            .ToolTipText   = par_cTip
            .ReadOnly      = par_lSomenteLeitura
        ENDWITH

        THIS.RegistrarFonte(loc_oMemo, par_cFonte)

        RETURN loc_oMemo
    ENDFUNC

    *--------------------------------------------------------------------------
    * RegistrarFonte - Guarda caminho do controle + ControlSource para o bind
    * tardio (SYS(1272) devolve form.pagina.container.controle; tira o 1o nivel)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE RegistrarFonte(par_oCtrl, par_cFonte)
        LOCAL loc_cCaminho

        IF !EMPTY(par_cFonte)
            loc_cCaminho = SYS(1272, par_oCtrl)
            loc_cCaminho = SUBSTR(loc_cCaminho, AT(".", loc_cCaminho) + 1)
            THIS.this_cFontes = THIS.this_cFontes + loc_cCaminho + "|" + par_cFonte + CHR(13)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * VincularCampos - Liga os ControlSources dos campos aos cursores do pai.
    * So liga quando o alias esta aberto e a coluna existe (cursor ausente
    * derrubaria o Init - regra #41). Campo sem fonte fica com o Value inicial.
    *--------------------------------------------------------------------------
    PROCEDURE VincularCampos()
        LOCAL loc_aLin[1], loc_aCpo[1], loc_nLin, loc_i, loc_cAlias, loc_oCtrl

        IF !EMPTY(THIS.this_cFontes)
            loc_nLin = ALINES(loc_aLin, THIS.this_cFontes)

            FOR loc_i = 1 TO loc_nLin
                ALINES(loc_aCpo, loc_aLin[loc_i], 0, "|")
                loc_cAlias = LEFT(loc_aCpo[2], AT(".", loc_aCpo[2]) - 1)

                IF USED(loc_cAlias) AND TYPE(loc_aCpo[2]) != "U"
                    loc_oCtrl = EVALUATE("THIS." + loc_aCpo[1])
                    loc_oCtrl.ControlSource = loc_aCpo[2]
                ENDIF
            ENDFOR
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarAbaMovimentacao - pgContas (Page1): "Dados da Movimentacao"
    * Campos informativos da ficha (TprMvCab). Os que o legado trava com
    * When = .F. ficam ReadOnly; os de digitacao seguem o modo da operacao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarAbaMovimentacao()
        LOCAL loc_oPg, loc_oCnt, loc_oTxt, loc_lEdita

        loc_oPg    = THIS.pgf_4c_1.Page1
        loc_lEdita = INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR")

        *-- cntCodigos: codigo da operacao (somente leitura)
        loc_oPg.AddObject("cnt_4c_Codigos", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Codigos
        WITH loc_oCnt
            .Top = -2
            .Left = 10
            .Width = 67
            .Height = 45
            .BackStyle = 0
            .BorderWidth = 0
        ENDWITH
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblCodigos", "C" + CHR(243) + "digo", 3, 3, 0, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Codigos", 3, 20, 61, 23, ;
            "TprMvCab.mascnum", "C" + CHR(243) + "digo da Opera" + CHR(231) + CHR(227) + "o", .T.)
        WITH loc_oTxt
            .FontBold = .T.
            .FontSize = 10
        ENDWITH

        *-- cntTabDs: tabela de variacao
        loc_oPg.AddObject("cnt_4c_TabDs", "Container")
        loc_oCnt = loc_oPg.cnt_4c_TabDs
        WITH loc_oCnt
            .Top = -2
            .Left = 77
            .Width = 86
            .Height = 45
            .BackStyle = 0
            .BorderWidth = 0
        ENDWITH
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblTabDes", "Tb. Varia" + CHR(231) + CHR(227) + "o", ;
            3, 3, 0, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_TabDes", 3, 20, 80, 23, ;
            "TprMvCab.tabds", "Tabela de Desconto", !loc_lEdita)
        loc_oTxt.Margin = 0

        *-- cntTpFats: tipo de faturamento
        loc_oPg.AddObject("cnt_4c_TpFats", "Container")
        loc_oCnt = loc_oPg.cnt_4c_TpFats
        WITH loc_oCnt
            .Top = -2
            .Left = 163
            .Width = 41
            .Height = 45
            .BackStyle = 0
            .BorderWidth = 0
        ENDWITH
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblTpFats", "Tp.Fat", 3, 3, 0, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_TpFats", 3, 20, 29, 23, ;
            "TprMvCab.tpfats", "Tipo de Faturamento", !loc_lEdita)
        WITH loc_oTxt
            .Format = "K"
            .Margin = 0
            .MaxLength = 3
        ENDWITH

        *-- cntMoedas: moeda dos itens
        loc_oPg.AddObject("cnt_4c_Moedas", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Moedas
        WITH loc_oCnt
            .Top = -2
            .Left = 204
            .Width = 35
            .Height = 45
            .BackStyle = 0
            .BorderWidth = 0
        ENDWITH
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblMoedas", "Moe", 3, 3, 0, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Moedas", 3, 20, 29, 23, ;
            "TprMvCab.MoeIts", "Moeda dos Itens", !loc_lEdita)
        WITH loc_oTxt
            .Format = "K"
            .Margin = 0
            .MaxLength = 3
        ENDWITH

        *-- cntEmpDes: empresa de destino (somente leitura)
        loc_oPg.AddObject("cnt_4c_EmpDes", "Container")
        loc_oCnt = loc_oPg.cnt_4c_EmpDes
        WITH loc_oCnt
            .Top = -2
            .Left = 240
            .Width = 37
            .Height = 45
            .BackStyle = 0
            .BorderWidth = 0
        ENDWITH
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblEmpDs", "Dest.", 3, 3, 0, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_EmpDs", 3, 20, 31, 23, ;
            "TprMvCab.empds", "Empresa de Destino", .T.)
        loc_oTxt.Margin = 0

        *-- cntLPrecos: lista de precificacao (somente leitura)
        loc_oPg.AddObject("cnt_4c_LPrecos", "Container")
        loc_oCnt = loc_oPg.cnt_4c_LPrecos
        WITH loc_oCnt
            .Top = -2
            .Left = 277
            .Width = 223
            .Height = 45
            .BackStyle = 0
            .BorderWidth = 0
        ENDWITH
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblLPrecos", "Lista de Precifica" + CHR(231) + CHR(227) + "o", ;
            3, 3, 0, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_LPrecos", 3, 20, 217, 23, ;
            "TprMvCab.LPrecos", "Lista de Pre" + CHR(231) + "os", .T.)
        WITH loc_oTxt
            .Format = "K"
            .Margin = 0
            .MaxLength = 30
        ENDWITH

        *-- cntOrigem: conta de origem (grupo, conta, descricao - somente leitura)
        loc_oPg.AddObject("cnt_4c_Origem", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Origem
        WITH loc_oCnt
            .Top = 43
            .Left = 10
            .Width = 456
            .Height = 42
            .BackStyle = 0
            .BorderWidth = 0
        ENDWITH
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c__CPF", " ", 217, 11, 5, 15, .F.)
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label4", "Origem", 3, 3, 43, 15, .T.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Grupo", 3, 20, 80, 21, ;
            "TprMvCab.grupoos", "Grupo de Origem", .T.)
        WITH loc_oTxt
            .FontBold = .T.
            .Alignment = 1
            .Margin = 0
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Conta", 84, 20, 80, 21, ;
            "TprMvCab.contaos", "Conta de Origem", .T.)
        WITH loc_oTxt
            .Margin = 0
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Dconta", 165, 20, 290, 21, ;
            "", "Descri" + CHR(231) + CHR(227) + "o da Conta de Origem", .T.)
        WITH loc_oTxt
            .Margin = 0
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH

        *-- cntDestino: conta de destino
        loc_oPg.AddObject("cnt_4c_Destino", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Destino
        WITH loc_oCnt
            .Top = 85
            .Left = 10
            .Width = 456
            .Height = 42
            .BackStyle = 0
            .BorderWidth = 0
        ENDWITH
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c__CPF", " ", 217, 11, 5, 15, .F.)
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label4", "Destino", 3, 3, 45, 15, .T.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Grupo", 3, 20, 80, 21, ;
            "TprMvCab.grupods", "Grupo de Destino", .T.)
        WITH loc_oTxt
            .FontBold = .T.
            .Alignment = 1
            .Margin = 0
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Conta", 84, 20, 80, 21, ;
            "TprMvCab.contads", "Conta de Destino", .T.)
        WITH loc_oTxt
            .Margin = 0
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Dconta", 165, 20, 290, 21, ;
            "", "Descri" + CHR(231) + CHR(227) + "o da Conta de Destino", .T.)
        WITH loc_oTxt
            .Margin = 0
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarAbaProdutoParte1 - pgProds (Page2): "Dados do Produto"
    * Metade superior: area da observacao, molduras, descricao, preco atual,
    * barra/documento/lote, observacao, grupo de venda, descontos, obs 1 e 2.
    * Campos que o legado trava com When = .F. ficam ReadOnly; os de digitacao
    * seguem o modo da operacao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarAbaProdutoParte1()
        LOCAL loc_oPg, loc_oCnt, loc_oCtl, loc_lEdita, loc_cObs

        loc_oPg    = THIS.pgf_4c_1.Page2
        loc_lEdita = INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR")
        loc_cObs   = "Observa" + CHR(231) + CHR(227) + "o do Produto"

        *-- Moldura da imagem (esq.) e moldura da busca (dir.): primeiro, ficam por tras
        loc_oPg.AddObject("shp_4c_Shape4", "Shape")
        WITH loc_oPg.shp_4c_Shape4
            .Top = 2
            .Left = 2
            .Width = 192
            .Height = 167
            .BackStyle = 0
            .BorderWidth = 2
            .SpecialEffect = 0
        ENDWITH

        loc_oPg.AddObject("shp_4c_Shape1", "Shape")
        WITH loc_oPg.shp_4c_Shape1
            .Top = 130
            .Left = 660
            .Width = 286
            .Height = 35
            .BackStyle = 0
            .BorderWidth = 2
            .SpecialEffect = 0
        ENDWITH

        *-- cntObs: painel flutuante da observacao (nasce oculto; o clique em
        *-- obj_4c_GetObs o exibe). EditBox ligado a crTpmMvItn.OBS.
        loc_oPg.AddObject("cnt_4c_Obs", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Obs
        WITH loc_oCnt
            .Top = 1
            .Left = 194
            .Width = 792
            .Height = 171
            .BackStyle = 1
            .BackColor = RGB(255,255,255)
            .BorderWidth = 0
            .Visible = .F.
        ENDWITH
        loc_oCtl = THIS.AdicionarMemo(loc_oCnt, "obj_4c_GetObs", 2, 4, 788, 163, ;
            "crTpmMvItn.OBS", loc_cObs, !loc_lEdita)

        *-- Valor pago (nasce oculto)
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_LblValors", "Valor Pago", 664, 72, 53, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_Valors", 664, 84, 98, 21, ;
            "", "Valor Pago", .T., 0)
        WITH loc_oCtl
            .FontName = "Courier New"
            .InputMask = "9,999,999.99"
            .Margin = 2
            .MaxLength = 10
            .BackColor = RGB(255,255,220)
        ENDWITH

        *-- Descricao do produto
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label2", "Descri" + CHR(231) + CHR(227) + "o", 202, 2, 0, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_DPros", 202, 14, 288, 21, ;
            "crTpmMvItn.DPros", "Descri" + CHR(231) + CHR(227) + "o do Produto", !loc_lEdita)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Format = "K!"
            .Margin = 2
            .BackColor = RGB(255,255,255)
            .DisabledBackColor = RGB(255,255,255)
            .DisabledForeColor = RGB(192,192,192)
        ENDWITH

        *-- Grupo de venda
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label11", "Grupo de Venda", 491, 2, 0, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_GVendas", 491, 14, 261, 21, ;
            "", "Grupo de Venda", .T.)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Alignment = 3
            .Margin = 2
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH

        *-- Barra, documento e numero do lote
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label5", "Barra", 202, 36, 0, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_Barras", 202, 49, 108, 21, ;
            "", "C" + CHR(243) + "digo de Barras do Produto", .T., 0)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Alignment = 3
            .Margin = 2
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH

        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label7", "Documento", 311, 36, 56, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_Docs", 311, 49, 67, 21, ;
            "crTpmMvItn.Notas", "Documento do Produto", !loc_lEdita)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Alignment = 3
            .InputMask = "999999"
            .Margin = 2
            .MaxLength = 6
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH

        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label8", "N" + CHR(250) + "mero Lote", 380, 36, 63, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_Lotes", 380, 49, 80, 21, ;
            "crTpmMvItn.nLotes", "N" + CHR(250) + "mero do Lote", !loc_lEdita)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Alignment = 3
            .InputMask = "9999999999"
            .Margin = 2
            .MaxLength = 10
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH

        *-- Observacao do produto (uma linha; o painel cnt_4c_Obs amplia a edicao)
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_LblObs", loc_cObs, 462, 36, 0, 15, .F.)
        loc_oCtl = THIS.AdicionarMemo(loc_oPg, "obj_4c_GetObs", 462, 49, 392, 21, ;
            "crTpmMvItn.OBS", loc_cObs, !loc_lEdita)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Margin = 2
            .ScrollBars = 0
            .NullDisplay = " "
        ENDWITH

        *-- Preco atual e moeda
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label1", "Pre" + CHR(231) + "o Atual", 202, 72, 0, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_PVens", 202, 84, 100, 21, ;
            "", "Pre" + CHR(231) + "o Atual", .T., 0)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Alignment = 3
            .InputMask = "99999,999.999"
            .Margin = 2
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH

        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_MoeVs", 303, 84, 31, 21, ;
            "", "Moeda do Pre" + CHR(231) + "o Atual", .T.)
        WITH loc_oCtl
            .Margin = 2
            .BackColor = RGB(255,255,255)
            .DisabledBackColor = RGB(255,255,255)
            .DisabledForeColor = RGB(192,192,192)
        ENDWITH

        *-- Descontos: valor e percentual
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_LblVDescs", "Valor Desconto", 487, 72, 74, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_VDescs", 487, 84, 92, 21, ;
            "", "Valor do Desconto", !loc_lEdita, 0)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Alignment = 3
            .InputMask = "999,999.99"
            .Margin = 2
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH

        THIS.AdicionarLabel(loc_oPg, "lbl_4c_LblPDescs", "% Desconto", 581, 72, 61, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_PDescs", 581, 84, 79, 21, ;
            "", "Percentual do Desconto", !loc_lEdita, 0)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Alignment = 3
            .InputMask = "999.99"
            .Margin = 2
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH

        *-- Observacoes 1 e 2 (somente leitura no legado)
        loc_oCtl = THIS.AdicionarMemo(loc_oPg, "obj_4c_GetObsPes", 202, 107, 200, 21, ;
            "", "Observa" + CHR(231) + CHR(227) + "o 1", .T.)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Margin = 2
            .ScrollBars = 0
            .NullDisplay = " "
        ENDWITH

        loc_oCtl = THIS.AdicionarMemo(loc_oPg, "obj_4c_GetObsPeds", 404, 107, 200, 21, ;
            "", "Observa" + CHR(231) + CHR(227) + "o 2", .T.)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Margin = 2
            .ScrollBars = 0
            .NullDisplay = " "
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarAbaProdutoParte2 - pgProds (Page2): metade inferior/direita
    * Cores/tamanho (ocultos), referencia do fornecedor, procura na grade,
    * saldo, baixa/resta, conferencia (produto + quantidade), imagem, peso medio,
    * opcao de busca, codigo pai e fornecedor.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarAbaProdutoParte2()
        LOCAL loc_oPg, loc_oCnt, loc_oCtl, loc_lEdita

        loc_oPg    = THIS.pgf_4c_1.Page2
        loc_lEdita = INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR")

        *-- Imagem do produto (dentro da moldura Shape4; nasce oculta)
        loc_oPg.AddObject("img_4c_ImgProds", "Image")
        WITH loc_oPg.img_4c_ImgProds
            .Stretch      = 1
            .Top          = 4
            .Left         = 4
            .Width        = 188
            .Height       = 163
            .Visible      = .F.
            .ToolTipText  = "Imagem do Produto [Duplo Click Para Zoom]"
        ENDWITH

        *-- Cor e tamanho (nascem ocultos; legado: Visible = .F.)
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_LblCodCors", "Cor", 753, 2, 19, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_CodCors", 753, 14, 36, 21, ;
            "", "Cor do Produto", !loc_lEdita)
        WITH loc_oCtl
            .FontName  = "Courier New"
            .Alignment = 3
            .Margin    = 2
            .MaxLength = 4
        ENDWITH

        THIS.AdicionarLabel(loc_oPg, "lbl_4c_LblCodTams", "Tam", 790, 2, 22, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_CodTams", 790, 14, 36, 21, ;
            "", "Tamanho do Produto", !loc_lEdita)
        WITH loc_oCtl
            .FontName  = "Courier New"
            .Alignment = 3
            .Margin    = 2
            .MaxLength = 4
        ENDWITH

        *-- Referencia do fornecedor (somente exibicao)
        loc_oPg.AddObject("cnt_4c_Reffs", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Reffs
        WITH loc_oCnt
            .Top         = 66
            .Left        = 332
            .Width       = 154
            .Height      = 41
            .BackStyle   = 0
            .BorderWidth = 0
        ENDWITH
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblReffs", "Refer" + CHR(234) + "ncia do Fornecedor", ;
            3, 5, 0, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Reffs", 3, 18, 150, 21, ;
            "", "Refer" + CHR(234) + "ncia do Fornecedor", .T.)
        WITH loc_oCtl
            .BackColor           = RGB(255,255,255)
            .DisabledBackColor   = RGB(255,255,255)
            .DisabledForeColor   = RGB(192,192,192)
        ENDWITH

        *-- Saldo, baixa e resta (somente leitura)
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label4", "Saldo", 765, 72, 0, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_Saldo", 765, 84, 89, 21, ;
            "", "Saldo em estoque", .T., 0)
        WITH loc_oCtl
            .FontName  = "Courier New"
            .Margin    = 2
            .MaxLength = 10
        ENDWITH

        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label6", "Baixa", 606, 111, 0, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_Qtbaixa", 640, 107, 89, 21, ;
            "crTpmMvItn.qtbaixas", "Quantidade baixada", .T.)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Margin   = 2
        ENDWITH

        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label9", "Resta", 729, 112, 0, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_Qtresta", 765, 107, 89, 21, ;
            "", "Quantidade a baixar", .T., 0)
        WITH loc_oCtl
            .FontName = "Courier New"
            .Margin   = 2
        ENDWITH

        *-- Conferencia: produto/codigo de barras e quantidade
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label10", "Produto", 827, 2, 40, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c__prod", 827, 14, 123, 21, ;
            "", "C" + CHR(243) + "digo de Barras do Produto", .F.)
        WITH loc_oCtl
            .FontName          = "Courier New"
            .Alignment         = 3
            .Margin            = 2
            .MaxLength         = 14
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH

        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label12", "Qtde", 858, 36, 26, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c__qtd", 858, 49, 79, 21, ;
            "", "Quantidade conferida", .F., 0)
        WITH loc_oCtl
            .FontName          = "Courier New"
            .Alignment         = 3
            .InputMask         = "99999.99"
            .Margin            = 2
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH

        *-- Peso medio
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label13", "Peso M" + CHR(233) + "dio", 857, 72, 0, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_Peso", 857, 84, 89, 21, ;
            "", "Peso M" + CHR(233) + "dio", .T., 0)
        WITH loc_oCtl
            .FontName  = "Courier New"
            .InputMask = "9,999.999"
            .Margin    = 2
        ENDWITH

        *-- Procura na grade: opcao Barras/Produto + campo
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label3", "Procurar", 675, 140, 43, 15, .F.)

        loc_oPg.AddObject("obj_4c_Opt_Busca", "OptionGroup")
        WITH loc_oPg.obj_4c_Opt_Busca
            .ButtonCount = 2
            .BackStyle   = 0
            .BorderStyle = 0
            .Top         = 135
            .Left        = 713
            .Width       = 119
            .Height      = 25
            WITH .Buttons(1)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Barras"
                .Left      = 5
                .Top       = 5
                .Width     = 49
                .Height    = 15
                .ForeColor = RGB(90,90,90)
            ENDWITH
            WITH .Buttons(2)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Produto"
                .Left      = 58
                .Top       = 5
                .Width     = 56
                .Height    = 15
                .ForeColor = RGB(90,90,90)
            ENDWITH
            .Value = 1
        ENDWITH

        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_Busca", 830, 136, 108, 23, ;
            "", "C" + CHR(243) + "digo de Barra Para Procura na Grade", .F.)
        WITH loc_oCtl
            .Alignment         = 3
            .Format            = "K!"
            .InputMask         = "XXXXXXXXXXXXXX"
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH

        *-- Codigo pai e fornecedor (este ultimo oculto ate VisNomeFor = 1)
        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label14", "Cod. Pai", 202, 127, 42, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_Conjunts", 202, 140, 55, 21, ;
            "", "C" + CHR(243) + "digo do produto pai", .T.)
        WITH loc_oCtl
            .FontName          = "Courier New"
            .Alignment         = 3
            .Margin            = 2
            .MaxLength         = 6
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH

        THIS.AdicionarLabel(loc_oPg, "lbl_4c_Label15", "Fornecedor", 260, 127, 0, 15, .F.)
        loc_oCtl = THIS.AdicionarTexto(loc_oPg, "txt_4c_GerDIfors", 260, 140, 261, 21, ;
            "", "Fornecedor do produto", .T.)
        WITH loc_oCtl
            .FontName          = "Courier New"
            .Alignment         = 3
            .Margin            = 2
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarCampoFiscal - Mascara/alinhamento/fundo dos campos da aba Fiscal
    * par_nAlinha omitido (nao numerico) mantem o default; par_lFundo liga o
    * fundo creme 251,254,226 do legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AjustarCampoFiscal(par_oTxt, par_cMascara, par_nAlinha, par_lFundo, par_cFormato)
        WITH par_oTxt
            IF !EMPTY(par_cFormato)
                .Format = par_cFormato
            ENDIF
            IF !EMPTY(par_cMascara)
                .InputMask = par_cMascara
            ENDIF
            IF VARTYPE(par_nAlinha) = "N"
                .Alignment = par_nAlinha
            ENDIF
            IF par_lFundo
                .BackColor = RGB(251,254,226)
            ENDIF
            .DisabledBackColor = RGB(255,255,255)
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarAbaFiscal - pgFiscs (Page3): "Dados Fiscais"
    * cnt_4c_Item (Top=-6, Left=2, 973 x 151). Os campos ligados a crTpmMvItn
    * seguem por ControlSource (VincularCampos); classificacao fiscal e sua
    * descricao vem de SigCdPro/SigCdClf (AtualizarDadosLinha). Quase tudo eh
    * somente leitura no legado (When = .F.): editaveis so N Adicao, Item
    * Adicao e C Fabricante Estrangeiro.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarAbaFiscal()
        LOCAL loc_oPg, loc_oCnt, loc_oTxt, loc_lEdita

        loc_oPg    = THIS.pgf_4c_1.Page3
        loc_lEdita = INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR")

        loc_oPg.AddObject("cnt_4c_Item", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Item
        WITH loc_oCnt
            .Top         = -6
            .Left        = 2
            .Width       = 973
            .Height      = 151
            .BackStyle   = 0
            .BorderWidth = 0
        ENDWITH

        *-- Moldura do bloco de importacao (primeiro: fica por tras)
        loc_oCnt.AddObject("shp_4c_Shape1", "Shape")
        WITH loc_oCnt.shp_4c_Shape1
            .Top         = 63
            .Left        = 802
            .Width       = 163
            .Height      = 84
            .BackStyle   = 0
            .BorderStyle = 1
            .BorderColor = RGB(90,90,90)
        ENDWITH

        *-- Produto, descricao, classificacao fiscal e observacao 2
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblFCPros", "Produto", 9, 7, 0, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_FCPros", 9, 21, 108, 21, ;
            "crTpmMvItn.Cpros", "Produto", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "!!!!!!!!!!!!!!", .NULL., .T., "K!")

        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_FDPros", 119, 21, 303, 21, ;
            "crTpmMvItn.Dpros", "Descri" + CHR(231) + CHR(227) + "o do Produto", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "", .NULL., .T., "")
        loc_oTxt.FontName = "Courier New"

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblFClFis", "Classifica" + CHR(231) + CHR(227) + "o Fiscal", ;
            424, 7, 0, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_FClFis", 424, 21, 89, 21, ;
            "", "Classifica" + CHR(231) + CHR(227) + "o Fiscal", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "9999.99.9999", .NULL., .T., "R")
        loc_oTxt.MaxLength = 12

        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_FDlFis", 515, 21, 216, 21, ;
            "", "Descri" + CHR(231) + CHR(227) + "o da Classifica" + CHR(231) + CHR(227) + "o Fiscal", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "", .NULL., .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label16", "Obs2", 732, 7, 0, 15, .F.)
        loc_oTxt = THIS.AdicionarMemo(loc_oCnt, "obj_4c_GetObs", 732, 21, 235, 21, ;
            "crTpmMvItn.Ob2s", "Observa" + CHR(231) + CHR(227) + "o 2", .T.)
        loc_oTxt.NullDisplay = " "

        *-- Linha 1 de valores: total, IPI, ICMS, ICMS substituicao, ST
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblFTotal", "Total", 10, 48, 0, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_FTotal", 10, 61, 112, 21, ;
            "crTpmMvItn.Totas", "Total", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "999,999,999.99", 3, .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblFPipis", "%IPI", 124, 48, 0, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_FPipis", 124, 61, 48, 21, ;
            "crTpmMvItn.Aliqs", "% IPI", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "99.99", .NULL., .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblFVipis", "IPI", 174, 48, 16, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_FVipis", 174, 61, 97, 21, ;
            "crTpmMvItn.ValIpis", "Valor do IPI", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "9999,999.99", .NULL., .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblFPIcms", "%ICMS", 273, 48, 0, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_FPIcms", 273, 61, 48, 21, ;
            "crTpmMvItn.AliqIcms", "% ICMS", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "99.99", 3, .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblFVIcms", "ICMS", 323, 48, 27, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_FVIcms", 323, 61, 98, 21, ;
            "crTpmMvItn.Icms", "Valor do ICMS", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "9999,999.99", 3, .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_LblFIcmsS", "ICMS Substitui" + CHR(231) + CHR(227) + "o", ;
            424, 48, 88, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_FIcmsS", 424, 61, 96, 21, ;
            "crTpmMvItn.Icmss", "ICMS Substitui" + CHR(231) + CHR(227) + "o", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "9999,999.99", 3, .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label1", "ST", 532, 48, 14, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_SitTrI", 524, 61, 43, 21, ;
            "crTpmMvItn.SitTrIcms", "Situa" + CHR(231) + CHR(227) + "o tribut" + CHR(225) + "ria", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "999", 3, .T., "")

        *-- Linha 2: bases de calculo e CFOP
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_VBipis", 174, 84, 97, 21, ;
            "crTpmMvItn.BcIpis", "Base de c" + CHR(225) + "lculo do IPI", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "9999,999.99", .NULL., .T., "")

        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_FBIcms", 323, 84, 98, 21, ;
            "crTpmMvItn.BaseIcms", "Base de c" + CHR(225) + "lculo do ICMS", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "9999,999.99", .NULL., .T., "")

        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_FBIcsS", 424, 84, 96, 21, ;
            "crTpmMvItn.BcIcmss", "Base de c" + CHR(225) + "lculo do ICMS Substitui" + CHR(231) + CHR(227) + "o", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "9999,999.99", .NULL., .T., "")

        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Cfop", 524, 84, 43, 21, ;
            "crTpmMvItn.Cfops", "CFOP", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "XXXXXXXXXX", 3, .T., "")

        *-- Linha 3: base, PIS, COFINS, ISS, IRRF, INSS, CSSL, II
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label5", "Base C" + CHR(225) + "lculos", 13, 111, 67, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_VBc", 10, 124, 108, 21, ;
            "crTpmMvItn.valbases", "Base de c" + CHR(225) + "lculos", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "999,999,999.99", 1, .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label6", "PIS", 124, 111, 18, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Vpis", 121, 124, 95, 21, ;
            "crTpmMvItn.Vpis", "PIS", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "999,999.99", 1, .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label9", "COFINS", 221, 111, 40, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Vcof", 218, 124, 95, 21, ;
            "crTpmMvItn.Vcofins", "COFINS", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "999,999.99", 1, .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label13", "ISS", 318, 111, 18, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_VIss", 315, 124, 95, 21, ;
            "crTpmMvItn.Iss", "ISS", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "999,999.99", 1, .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label8", "IRRF", 415, 111, 26, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_VIrrf", 412, 124, 95, 21, ;
            "crTpmMvItn.Irrf", "IRRF", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "999,999.99", 1, .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label10", "INSS", 512, 111, 25, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_VInss", 509, 124, 95, 21, ;
            "crTpmMvItn.Inss", "INSS", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "999,999.99", 1, .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label12", "CSSL", 609, 111, 26, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_VCssl", 606, 124, 95, 21, ;
            "crTpmMvItn.Cssl", "CSSL", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "999,999.99", 1, .T., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label11", "II", 706, 111, 10, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Vii", 703, 124, 95, 21, ;
            "crTpmMvItn.Taxaiis", "Imposto de importa" + CHR(231) + CHR(227) + "o", .T.)
        THIS.AjustarCampoFiscal(loc_oTxt, "999,999.99", 1, .T., "")

        *-- Bloco de importacao (dentro da moldura): digitacao conforme o modo
        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label4", "Importa" + CHR(231) + CHR(227) + "o ", 804, 49, 60, 15, .F.)

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label7", "N Adi" + CHR(231) + CHR(227) + "o", 806, 69, 44, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_NAdis", 806, 84, 31, 21, ;
            "crTpmMvItn.nadis", "Dado de Importa" + CHR(231) + CHR(227) + "o - Numero da Adi" + CHR(231) + CHR(227) + "o", ;
            !loc_lEdita)
        THIS.AjustarCampoFiscal(loc_oTxt, "999", 3, .F., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label2", "Item Adi" + CHR(231) + CHR(227) + "o", 875, 69, 59, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_NIAdis", 876, 84, 31, 21, ;
            "crTpmMvItn.niadis", "Dado de Importa" + CHR(231) + CHR(227) + "o - Numero do item da Adi" + CHR(231) + CHR(227) + "o", ;
            !loc_lEdita)
        THIS.AjustarCampoFiscal(loc_oTxt, "999", 3, .F., "")

        THIS.AdicionarLabel(loc_oCnt, "lbl_4c_Label3", "C Fabricante Estrangeiro", 806, 108, 121, 15, .F.)
        loc_oTxt = THIS.AdicionarTexto(loc_oCnt, "txt_4c_Codfabs", 806, 123, 155, 21, ;
            "crTpmMvItn.codfabs", "C" + CHR(243) + "digo do Fabricante Estrangeiro", !loc_lEdita)
        THIS.AjustarCampoFiscal(loc_oTxt, ;
            "XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX", 0, .F., "!")
        loc_oTxt.MaxLength = 60
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarConsulta - SQLEXEC em cursor proprio (fecha o anterior).
    * Devolve .T. quando a consulta rodou e o cursor existe; em falha avisa
    * (legado: "Favor Reinicializar o Processo").
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ExecutarConsulta(par_cSQL, par_cCursor)
        LOCAL loc_nRes, loc_lOk

        loc_lOk = .F.

        IF USED(par_cCursor)
            USE IN (par_cCursor)
        ENDIF

        loc_nRes = SQLEXEC(gnConnHandle, par_cSQL, par_cCursor)

        IF loc_nRes > 0 AND USED(par_cCursor)
            loc_lOk = .T.
        ELSE
            MsgErro("Falha na consulta (" + par_cCursor + ")." + CHR(13) + CapturarErroSQL(), "Erro SQL")
        ENDIF

        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * RegistrarEventos - BINDEVENT dos lookups, conferencia, procura, grades,
    * painel de observacao e visualizacao de impostos. Handlers PUBLIC.
    * Lookup em "LostFocus" (+ F4 em KeyPress testando a tecla e DblClick):
    * em "KeyPress" sem teste o picker abriria a cada tecla (regra #47).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE RegistrarEventos()
        LOCAL loc_oPg1, loc_oPg2

        loc_oPg1 = THIS.pgf_4c_1.Page1
        loc_oPg2 = THIS.pgf_4c_1.Page2

        *-- Dados da movimentacao: tabela de variacao, tipo de faturamento, moeda
        BINDEVENT(loc_oPg1.cnt_4c_TabDs.txt_4c_TabDes, "LostFocus", THIS, "ValidarTabDes")
        BINDEVENT(loc_oPg1.cnt_4c_TabDs.txt_4c_TabDes, "KeyPress", THIS, "TabDesLookupKeyPress")
        BINDEVENT(loc_oPg1.cnt_4c_TabDs.txt_4c_TabDes, "DblClick", THIS, "TabDesLookupDblClick")

        BINDEVENT(loc_oPg1.cnt_4c_TpFats.txt_4c_TpFats, "LostFocus", THIS, "ValidarTpFats")
        BINDEVENT(loc_oPg1.cnt_4c_TpFats.txt_4c_TpFats, "KeyPress", THIS, "TpFatsLookupKeyPress")
        BINDEVENT(loc_oPg1.cnt_4c_TpFats.txt_4c_TpFats, "DblClick", THIS, "TpFatsLookupDblClick")

        BINDEVENT(loc_oPg1.cnt_4c_Moedas.txt_4c_Moedas, "LostFocus", THIS, "ValidarMoeda")
        BINDEVENT(loc_oPg1.cnt_4c_Moedas.txt_4c_Moedas, "KeyPress", THIS, "MoedaLookupKeyPress")
        BINDEVENT(loc_oPg1.cnt_4c_Moedas.txt_4c_Moedas, "DblClick", THIS, "MoedaLookupDblClick")

        *-- Dados do produto: cor e tamanho
        BINDEVENT(loc_oPg2.txt_4c_CodCors, "LostFocus", THIS, "ValidarCor")
        BINDEVENT(loc_oPg2.txt_4c_CodCors, "KeyPress", THIS, "CorLookupKeyPress")
        BINDEVENT(loc_oPg2.txt_4c_CodCors, "DblClick", THIS, "CorLookupDblClick")

        BINDEVENT(loc_oPg2.txt_4c_CodTams, "LostFocus", THIS, "ValidarTamanho")
        BINDEVENT(loc_oPg2.txt_4c_CodTams, "KeyPress", THIS, "TamanhoLookupKeyPress")
        BINDEVENT(loc_oPg2.txt_4c_CodTams, "DblClick", THIS, "TamanhoLookupDblClick")

        *-- Conferencia e procura na grade
        BINDEVENT(loc_oPg2.txt_4c__prod, "LostFocus", THIS, "ValidarProdutoConferencia")
        BINDEVENT(loc_oPg2.txt_4c__qtd, "LostFocus", THIS, "ValidarQuantidadeConferencia")
        BINDEVENT(loc_oPg2.txt_4c_Busca, "LostFocus", THIS, "ValidarBuscaGrade")

        *-- Painel de observacao: clique no campo abre o painel, perda de foco fecha
        BINDEVENT(loc_oPg2.obj_4c_GetObs, "Click", THIS, "AbrirPainelObs")
        BINDEVENT(loc_oPg2.cnt_4c_Obs.obj_4c_GetObs, "LostFocus", THIS, "FecharPainelObs")

        *-- Troca de linha nas duas grades e visualizacao de impostos
        BINDEVENT(THIS.grd_4c_Itens, "AfterRowColChange", THIS, "AtualizarDadosLinha")
        BINDEVENT(THIS.grd_4c_ItensR, "AfterRowColChange", THIS, "AtualizarDadosLinha")
        BINDEVENT(THIS.cnt_4c_BotoesAcao.chk_4c_BtnVerImps, "InteractiveChange", THIS, "AlternarVisaoImpostos")

        *-- FASE 7: botoes das duas barras e Retornar
        THIS.RegistrarEventosBotoes()
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterEspecLookup - tabela | coluna codigo | coluna descricao | titulo
    * Tabelas/colunas conferidas em docs\schema.sql (UTF-16) e no legado
    * (fwbuscaext/fwbuscasel de cada campo).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterEspecLookup(par_cChave)
        LOCAL loc_cSel, loc_cEsp

        loc_cSel = "Sele" + CHR(231) + CHR(227) + "o"
        loc_cEsp = ""

        DO CASE
            CASE par_cChave == "TABDES"
                loc_cEsp = "SigOpTdz|Codigos|Descrs|Cadastro de Tabelas"
            CASE par_cChave == "TPFATS"
                loc_cEsp = "SigCdTif|Codigos|Descricaos|" + loc_cSel
            CASE par_cChave == "MOEDAS"
                loc_cEsp = "SigCdMoe|Cmoes|Dmoes|" + loc_cSel
            CASE par_cChave == "COR"
                loc_cEsp = "SigCdCor|Cods|Descs|" + loc_cSel
            CASE par_cChave == "TAMANHO"
                loc_cEsp = "SigCdTam|Cods|Descs|" + loc_cSel
            CASE par_cChave == "UNIDADE"
                loc_cEsp = "SigCdUni|CUnis|DUnis|" + loc_cSel
            CASE INLIST(par_cChave, "LOCAL", "LOCALO")
                loc_cEsp = "SigPrLcl|Codigos|Descricaos|Localiza" + CHR(231) + CHR(227) + "o"
        ENDCASE

        RETURN loc_cEsp
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterControleLookup - TextBox dos lookups de pagina (nulo para os de celula)
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterControleLookup(par_cChave)
        LOCAL loc_oCtl

        loc_oCtl = .NULL.

        DO CASE
            CASE par_cChave == "TABDES"
                loc_oCtl = THIS.pgf_4c_1.Page1.cnt_4c_TabDs.txt_4c_TabDes
            CASE par_cChave == "TPFATS"
                loc_oCtl = THIS.pgf_4c_1.Page1.cnt_4c_TpFats.txt_4c_TpFats
            CASE par_cChave == "MOEDAS"
                loc_oCtl = THIS.pgf_4c_1.Page1.cnt_4c_Moedas.txt_4c_Moedas
            CASE par_cChave == "COR"
                loc_oCtl = THIS.pgf_4c_1.Page2.txt_4c_CodCors
            CASE par_cChave == "TAMANHO"
                loc_oCtl = THIS.pgf_4c_1.Page2.txt_4c_CodTams
        ENDCASE

        RETURN loc_oCtl
    ENDFUNC

    *--------------------------------------------------------------------------
    * AbrirLookupGenerico - Picker (FormBase.AbrirLookupCanonico: busca por
    * prefixo, fallback lista completa, selecao grava no controle).
    * par_oTxt omitido: usa o controle da pagina da chave.
    * Devolve .T. quando o usuario escolheu um registro.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirLookupGenerico(par_cChave, par_oTxt)
        LOCAL loc_aEsp[4], loc_oTxt, loc_lEscolheu

        loc_lEscolheu = .F.
        loc_oTxt = IIF(VARTYPE(par_oTxt) = "O", par_oTxt, THIS.ObterControleLookup(par_cChave))

        IF VARTYPE(loc_oTxt) = "O"
            IF !loc_oTxt.ReadOnly AND loc_oTxt.Enabled
                ALINES(loc_aEsp, THIS.ObterEspecLookup(par_cChave), 0, "|")
                loc_lEscolheu = THIS.AbrirLookupCanonico(loc_aEsp[1], loc_aEsp[2], loc_aEsp[3], ;
                    loc_aEsp[4], ALLTRIM(TRANSFORM(loc_oTxt.Value)), loc_oTxt, .NULL.)
            ENDIF
        ENDIF

        RETURN loc_lEscolheu
    ENDPROC

    *--------------------------------------------------------------------------
    * Abrir<X> - um metodo por campo com lookup (chamados por F4/DblClick)
    *--------------------------------------------------------------------------
    PROCEDURE AbrirLookupTabDes()
        RETURN THIS.AbrirLookupGenerico("TABDES")
    ENDPROC

    PROCEDURE AbrirLookupTpFats()
        RETURN THIS.AbrirLookupGenerico("TPFATS")
    ENDPROC

    PROCEDURE AbrirLookupMoeda()
        RETURN THIS.AbrirLookupGenerico("MOEDAS")
    ENDPROC

    PROCEDURE AbrirLookupCor()
        RETURN THIS.AbrirLookupGenerico("COR")
    ENDPROC

    PROCEDURE AbrirLookupTamanho()
        RETURN THIS.AbrirLookupGenerico("TAMANHO")
    ENDPROC

    *--------------------------------------------------------------------------
    * Handlers de F4 (115) e DblClick - testam a tecla antes de abrir o picker
    *--------------------------------------------------------------------------
    PROCEDURE TabDesLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.AbrirLookupTabDes()
        ENDIF
    ENDPROC

    PROCEDURE TabDesLookupDblClick()
        THIS.AbrirLookupTabDes()
    ENDPROC

    PROCEDURE TpFatsLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.AbrirLookupTpFats()
        ENDIF
    ENDPROC

    PROCEDURE TpFatsLookupDblClick()
        THIS.AbrirLookupTpFats()
    ENDPROC

    PROCEDURE MoedaLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.AbrirLookupMoeda()
        ENDIF
    ENDPROC

    PROCEDURE MoedaLookupDblClick()
        THIS.AbrirLookupMoeda()
    ENDPROC

    PROCEDURE CorLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.AbrirLookupCor()
        ENDIF
    ENDPROC

    PROCEDURE CorLookupDblClick()
        THIS.AbrirLookupCor()
    ENDPROC

    PROCEDURE TamanhoLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 13 OR par_nKeyCode = 9 OR par_nKeyCode = 115
            THIS.AbrirLookupTamanho()
        ENDIF
    ENDPROC

    PROCEDURE TamanhoLookupDblClick()
        THIS.AbrirLookupTamanho()
    ENDPROC

    *--------------------------------------------------------------------------
    * Validar<X> (LostFocus = Valid do legado): codigo existe -> segue; nao
    * existe -> abre o picker com o digitado como prefixo. Nunca apaga o campo
    * nem avisa antes do picker (regra #50).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarTabDes()
        THIS.ValidarLookupGenerico("TABDES")
    ENDPROC

    PROCEDURE ValidarTpFats()
        THIS.ValidarLookupGenerico("TPFATS")
    ENDPROC

    PROCEDURE ValidarMoeda()
        THIS.ValidarLookupGenerico("MOEDAS")
    ENDPROC

    PROCEDURE ValidarCor()
        THIS.ValidarLookupGenerico("COR")
    ENDPROC

    PROCEDURE ValidarTamanho()
        THIS.ValidarLookupGenerico("TAMANHO")
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarLookupGenerico - wrapper com guarda de reentrancia: o picker eh
    * modal, tira o foco e redispara o proprio LostFocus. O corpo fica em
    * ExecutarValidacaoLookup (tem RETURN/TRY), o wrapper sempre libera a flag.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarLookupGenerico(par_cChave, par_oTxt)
        IF !THIS.this_lEmLookup
            THIS.this_lEmLookup = .T.
            THIS.ExecutarValidacaoLookup(par_cChave, par_oTxt)
            THIS.this_lEmLookup = .F.
        ENDIF
    ENDPROC

    PROTECTED PROCEDURE ExecutarValidacaoLookup(par_cChave, par_oTxt)
        LOCAL loc_aEsp[4], loc_oTxt, loc_cValor, loc_lAchou, loc_oErro, loc_lPode

        loc_oTxt = IIF(VARTYPE(par_oTxt) = "O", par_oTxt, THIS.ObterControleLookup(par_cChave))
        loc_lPode = .F.

        IF VARTYPE(loc_oTxt) = "O"
            IF !loc_oTxt.ReadOnly AND loc_oTxt.Enabled
                loc_lPode = !EMPTY(ALLTRIM(TRANSFORM(loc_oTxt.Value)))
            ENDIF
        ENDIF

        IF loc_lPode
            TRY
                ALINES(loc_aEsp, THIS.ObterEspecLookup(par_cChave), 0, "|")
                loc_cValor = ALLTRIM(TRANSFORM(loc_oTxt.Value))
                loc_lAchou = .F.

                IF THIS.ExecutarConsulta( ;
                        "SELECT TOP 1 " + loc_aEsp[2] + " AS Cods FROM " + loc_aEsp[1] + ;
                        " WHERE RTRIM(" + loc_aEsp[2] + ") = " + EscaparSQL(loc_cValor), ;
                        "cursor_4c_ChkLookup")
                    loc_lAchou = (RECCOUNT("cursor_4c_ChkLookup") > 0)
                    IF loc_lAchou
                        loc_oTxt.Value = ALLTRIM(cursor_4c_ChkLookup.Cods)
                    ENDIF
                    USE IN cursor_4c_ChkLookup
                ENDIF

                IF !loc_lAchou
                    THIS.AbrirLookupGenerico(par_cChave, loc_oTxt)
                ENDIF

                IF par_cChave == "TPFATS"
                    THIS.ValidarPercentualFaturamento(loc_oTxt)
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro no Lookup")
            ENDTRY
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarPercentualFaturamento - Legado (getTpFats.Valid): tipo de
    * faturamento com % para quantidade (pqtdes <> 0) nao pode ser informado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ValidarPercentualFaturamento(par_oTxt)
        IF !EMPTY(ALLTRIM(TRANSFORM(par_oTxt.Value)))
            IF THIS.ExecutarConsulta( ;
                    "SELECT TOP 1 pqtdes FROM SigCdTif WHERE RTRIM(codigos) = " + ;
                    EscaparSQL(ALLTRIM(TRANSFORM(par_oTxt.Value))), "cursor_4c_ChkTif")
                IF RECCOUNT("cursor_4c_ChkTif") > 0
                    IF NVL(cursor_4c_ChkTif.pqtdes, 0) <> 0
                        MsgAviso("N" + CHR(227) + "o pode informar Tipo de Faturamento com % para Quantidade!!!", ;
                            "Tipo de Faturamento")
                        par_oTxt.Value = ""
                    ENDIF
                ENDIF
                USE IN cursor_4c_ChkTif
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * PodeEditarCelula - When dos lookups de celula da grade editavel
    *--------------------------------------------------------------------------
    FUNCTION PodeEditarCelula(par_cChave)
        LOCAL loc_lPode, loc_lItem

        loc_lPode = INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR")

        IF loc_lPode
            loc_lItem = .F.
            IF USED("crTpmMvItn")
                IF !EOF("crTpmMvItn")
                    loc_lItem = !EMPTY(crTpmMvItn.Cpros)
                ENDIF
            ENDIF

            DO CASE
                CASE par_cChave == "UNIDADE"
                    loc_lPode = (THIS.LerConfig("crSigCdOpe", "edUnis", 0) = 1)
                CASE INLIST(par_cChave, "LOCAL", "LOCALO")
                    loc_lPode = loc_lItem AND (THIS.LerConfig("crSigOpCdd", "TpLocals", 0) = 2)
                    IF loc_lPode AND TYPE("crTpmMvItn.SubnObrigs") = "N"
                        loc_lPode = (crTpmMvItn.SubnObrigs <> 3)
                    ENDIF
                OTHERWISE
                    loc_lPode = loc_lItem
            ENDCASE
        ENDIF

        RETURN loc_lPode
    ENDFUNC

    *--------------------------------------------------------------------------
    * ValidarCelulaLookup - Valid do TextBox da coluna (regra #46): o valor
    * digitado esta em par_oTxt.Value; o picker devolve o codigo ao proprio
    * TextBox. Sempre aceita a saida da celula (o legado so abre o browse).
    *--------------------------------------------------------------------------
    FUNCTION ValidarCelulaLookup(par_oTxt, par_cChave)
        IF !EMPTY(ALLTRIM(TRANSFORM(par_oTxt.Value)))
            THIS.ValidarLookupGenerico(par_cChave, par_oTxt)
        ENDIF

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * InstalarEditoresCelula - TextBox com lookup nas colunas Unidade(11),
    * Cor(15), Local(16), LocalO(18) e Tamanho(19) da grade editavel.
    * Column.AddObject + CurrentControl; reaplicado a cada VincularGrade
    * porque RecordSource reseta o CurrentControl.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InstalarEditoresCelula(par_oGrade)
        LOCAL loc_aLin[5], loc_aCpo[3], loc_nLin, loc_i, loc_oCol

        loc_nLin = ALINES(loc_aLin, ;
            "11|UNIDADE|3" + CHR(13) + "15|COR|4" + CHR(13) + "16|LOCAL|10" + CHR(13) + ;
            "18|LOCALO|10" + CHR(13) + "19|TAMANHO|4")

        FOR loc_i = 1 TO loc_nLin
            ALINES(loc_aCpo, loc_aLin[loc_i], 0, "|")
            loc_oCol = EVALUATE("par_oGrade.Column" + loc_aCpo[1])

            IF !PEMSTATUS(loc_oCol, "txt_4c_Celula", 5)
                loc_oCol.AddObject("txt_4c_Celula", "TextBoxCelulaSigoppro")
            ENDIF

            WITH loc_oCol.txt_4c_Celula
                .this_cChave = loc_aCpo[2]
                .MaxLength   = VAL(loc_aCpo[3])
                .BorderStyle = 0
                .Margin      = 0
                .FontName    = "Tahoma"
                .FontSize    = 8
                .ForeColor   = RGB(0,0,0)
                .BackColor   = RGB(255,255,255)
                .Visible     = .T.
            ENDWITH

            loc_oCol.CurrentControl = "txt_4c_Celula"
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * EhCodigoBarras - Codigo de barras = so digitos. par_nTipo 9: EAN13
    * (13 digitos); demais: 8 ou mais digitos (convencao do projeto, igual
    * PrmBO.BuscarProdutoPorCodigo - a fVerificarBarras do legado nao veio
    * no acervo).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION EhCodigoBarras(par_cValor, par_nTipo)
        LOCAL loc_c, loc_lOk, loc_nTam, loc_i, loc_nTipo

        loc_c    = ALLTRIM(TRANSFORM(par_cValor))
        loc_nTam = LEN(loc_c)
        loc_nTipo = IIF(VARTYPE(par_nTipo) = "N", par_nTipo, 0)
        loc_lOk  = (loc_nTam > 0)

        FOR loc_i = 1 TO loc_nTam
            IF !ISDIGIT(SUBSTR(loc_c, loc_i, 1))
                loc_lOk = .F.
                EXIT
            ENDIF
        ENDFOR

        IF loc_lOk
            IF loc_nTipo = 9
                loc_lOk = (loc_nTam = 13)
            ELSE
                loc_lOk = (loc_nTam >= 8)
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * CarregarProdutoTemp - SigCdPro do codigo em crTmpPro (cursor do legado)
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarProdutoTemp(par_cCpros)
        LOCAL loc_lOk

        loc_lOk = .F.

        IF THIS.ExecutarConsulta("SELECT * FROM SigCdPro WHERE CPros = " + EscaparSQL(par_cCpros), "crTmpPro")
            loc_lOk = (RECCOUNT("crTmpPro") > 0)
        ENDIF

        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * ValidarUnidadeEtiqueta - Unidade de etiqueta especial (etiqs = "S")
    * nao pode ser conferida. par_lSoSaida: so vale quando a operacao nao eh
    * de entrada (Opers <> 1), como no ramo de codigo de barras do legado.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ValidarUnidadeEtiqueta(par_lSoSaida)
        LOCAL loc_lOk, loc_lAplica

        loc_lOk = .T.

        IF USED("crTmpPro")
            IF THIS.ExecutarConsulta("SELECT * FROM SigCdUni WHERE CUnis = " + ;
                    EscaparSQL(crTmpPro.Cunis), "crSigCdUni")
                IF RECCOUNT("crSigCdUni") > 0
                    loc_lAplica = IIF(par_lSoSaida, (THIS.LerConfig("crSigCdOpe", "Opers", 0) <> 1), .T.)
                    IF TYPE("crSigCdUni.etiqs") = "C" AND loc_lAplica
                        IF crSigCdUni.etiqs = "S"
                            MsgAviso("C" + CHR(243) + "digo Errado - Etiqueta Especial !!", "Aten" + CHR(231) + CHR(227) + "o")
                            loc_lOk = .F.
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * PosicionarPorBarra - Localiza codbarras no cursor da grade e DEIXA o
    * ponteiro no registro achado (a conferencia de quantidade depende dele).
    * Nao achando, restaura o registro anterior. Devolve o codigo do produto.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION PosicionarPorBarra(par_cAlias, par_nBarra)
        LOCAL loc_cPro, loc_nArea, loc_nReg

        loc_cPro = ""

        IF USED(par_cAlias)
            loc_nArea = SELECT()
            loc_nReg  = RECNO(par_cAlias)

            SELECT (par_cAlias)
            LOCATE FOR codbarras = par_nBarra

            IF FOUND()
                loc_cPro = cpros
            ELSE
                IF loc_nReg <= RECCOUNT(par_cAlias)
                    GO loc_nReg
                ENDIF
            ENDIF

            IF loc_nArea > 0
                SELECT (loc_nArea)
            ENDIF
        ENDIF

        RETURN loc_cPro
    ENDFUNC

    *--------------------------------------------------------------------------
    * AssociarBarraEtiqueta - Legado (get_prod.Valid): com EditDecls = 3 e a
    * barra de etiqueta ja vinculada a uma conta, associa a barra ao primeiro
    * item da grade (mesmo produto/tamanho) que ainda nao tem barra.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AssociarBarraEtiqueta(par_nBarra)
        LOCAL loc_cBarra, loc_cPro, loc_cTam, loc_cConta, loc_nCidchave, loc_nCitens

        IF THIS.LerConfig("crSigOpCdc", "EditDecls", 0) = 3
            loc_cBarra = ALLTRIM(STR(par_nBarra, 14, 0))

            IF THIS.ExecutarConsulta( ;
                    "SELECT a.CPros, a.CBars, a.CodTams, a.Contas FROM SigOpEtq a " + ;
                    "LEFT JOIN SigOpEta b ON a.cpros = b.cpros AND a.cbars = b.cbars_new " + ;
                    "WHERE (a.CBars = " + loc_cBarra + " OR b.cbars_old = " + loc_cBarra + ")", ;
                    "CrEtiqs")
                IF RECCOUNT("CrEtiqs") > 0
                    loc_cPro   = CrEtiqs.CPros
                    loc_cTam   = CrEtiqs.CodTams
                    loc_cConta = CrEtiqs.Contas
                    loc_cBarra = ALLTRIM(STR(CrEtiqs.CBars, 14, 0))

                    IF EMPTY(loc_cConta)
                        MsgAviso("Barra Informado J" + CHR(225) + " Foi Baixado, Favor Verificar.", "Aviso")
                    ELSE
                        SELECT TOP 1 cidchaves, citens FROM crTpmMvItn ;
                            WHERE codbarras = 0 AND cpros = m.loc_cPro AND codtams = m.loc_cTam ;
                            ORDER BY cidchaves INTO CURSOR csAssocia READWRITE

                        IF RECCOUNT("csAssocia") > 0
                            loc_nCidchave = csAssocia.cidchaves
                            loc_nCitens   = csAssocia.citens
                            UPDATE crTpmMvItn SET codbarras = VAL(m.loc_cBarra) WHERE cidchaves = m.loc_nCidchave
                            UPDATE crTpmMvIts SET codbarras = VAL(m.loc_cBarra) WHERE citens = m.loc_nCitens
                        ENDIF

                        IF USED("csAssocia")
                            USE IN csAssocia
                        ENDIF
                    ENDIF
                ENDIF
                USE IN CrEtiqs
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarProdutoConferencia - LostFocus de txt_4c__prod (wrapper)
    * Legado: Valid + LostFocus do get_prod. ZerQtds = 2 com barra lida:
    * quantidade 1 e ENTER automatico (conferencia sem digitar a quantidade).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarProdutoConferencia()
        LOCAL loc_oPg

        IF !THIS.this_lEmConferencia
            THIS.this_lEmConferencia = .T.
            THIS.ExecutarConferenciaProduto()
            THIS.this_lEmConferencia = .F.

            loc_oPg = THIS.pgf_4c_1.Page2
            IF THIS.LerConfig("crSigCdOpe", "ZerQtds", 0) = 2 AND ;
                    !EMPTY(loc_oPg.txt_4c__prod.Value) AND !EMPTY(THIS.this_nBarra)
                loc_oPg.txt_4c__qtd.Value = 1
                KEYBOARD "{ENTER}"
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarConferenciaProduto - Valid do get_prod do legado
    *  - codigo de barras: acha na grade de itens (crTpmMvItn), na etiqueta
    *    especial ou na grade de subitens (crTpmMvIts) e posiciona; senao
    *    procura SigCdPro.Cbars
    *  - nao eh barras: EAN13/CBars -> codigo do produto; carrega SigCdPro
    *  - unidade de etiqueta especial recusa; produto inexistente avisa
    *  Falha deixa this_lValidOk = .F. (o legado devolvia 0 e prendia o foco).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ExecutarConferenciaProduto()
        LOCAL loc_oErro, loc_oPg, loc_cProd, loc_lOk, loc_lDireto, loc_nBarra, loc_cPro
        LOCAL loc_nArea, loc_cDig, loc_cMsgProd

        loc_oPg   = THIS.pgf_4c_1.Page2
        loc_cProd = loc_oPg.txt_4c__prod.Value
        THIS.this_nBarra = 0
        loc_cMsgProd = "Produto N" + CHR(227) + "o Cadastrado!!! " + CHR(13)

        IF !EMPTY(loc_cProd)
            loc_lOk     = .T.
            loc_lDireto = .T.
            loc_nArea   = SELECT()

            TRY
                IF THIS.EhCodigoBarras(loc_cProd, 0)
                    loc_nBarra = VAL(ALLTRIM(loc_cProd))

                    loc_cPro = THIS.PosicionarPorBarra("crTpmMvItn", loc_nBarra)
                    IF EMPTY(loc_cPro)
                        THIS.AssociarBarraEtiqueta(loc_nBarra)
                        loc_cPro = THIS.PosicionarPorBarra("crTpmMvItn", loc_nBarra)
                    ENDIF
                    IF EMPTY(loc_cPro)
                        loc_cPro = THIS.PosicionarPorBarra("crTpmMvIts", loc_nBarra)
                    ENDIF

                    IF !EMPTY(loc_cPro)
                        THIS.this_nBarra = loc_nBarra
                        loc_cProd   = loc_cPro
                        loc_lDireto = .F.
                        loc_lOk     = THIS.CarregarProdutoTemp(loc_cProd)
                    ELSE
                        IF THIS.ExecutarConsulta("SELECT * FROM SigCdPro WHERE Cbars = " + ;
                                ALLTRIM(STR(loc_nBarra, 14, 0)), "crTmpPro")
                            IF RECCOUNT("crTmpPro") > 0
                                loc_cProd = crTmpPro.Cpros
                            ELSE
                                MsgAviso(loc_cMsgProd + loc_cProd, "Aten" + CHR(231) + CHR(227) + "o!!! (1)")
                                loc_lOk = .F.
                            ENDIF
                        ELSE
                            loc_lOk = .F.
                        ENDIF
                    ENDIF

                    *-- ck do legado: produto ainda nao resolvido pelas grades
                    IF loc_lOk AND loc_lDireto
                        IF THIS.CarregarProdutoTemp(loc_cProd)
                            loc_lOk = THIS.ValidarUnidadeEtiqueta(.T.)
                        ELSE
                            MsgAviso(loc_cMsgProd + loc_cProd, "Aten" + CHR(231) + CHR(227) + "o!!! (2)")
                            loc_lOk = .F.
                        ENDIF
                    ENDIF
                ELSE
                    *-- codigo digitado: tenta EAN13 e depois CBars do cadastro
                    IF THIS.EhCodigoBarras(loc_cProd, 9)
                        loc_cDig = ALLTRIM(loc_cProd)
                        IF THIS.ExecutarConsulta("SELECT Cpros FROM SigCdPro WHERE Ean13 = " + loc_cDig, "crTmpPro")
                            IF RECCOUNT("crTmpPro") > 0
                                loc_cProd = crTmpPro.Cpros
                            ELSE
                                IF THIS.ExecutarConsulta("SELECT Cpros FROM SigCdPro WHERE Cbars = " + loc_cDig, "crTmpPro")
                                    IF RECCOUNT("crTmpPro") > 0
                                        loc_cProd = crTmpPro.Cpros
                                    ENDIF
                                ENDIF
                            ENDIF
                        ENDIF
                    ENDIF

                    IF THIS.CarregarProdutoTemp(loc_cProd)
                        loc_lOk = THIS.ValidarUnidadeEtiqueta(.F.)
                    ELSE
                        MsgAviso(loc_cMsgProd + loc_cProd, "Aten" + CHR(231) + CHR(227) + "o!!! (3)")
                        loc_lOk = .F.
                    ENDIF
                ENDIF

                IF loc_lOk
                    loc_oPg.txt_4c__prod.Value = loc_cProd
                    loc_oPg.txt_4c__prod.Refresh()

                    IF THIS.LerConfig("crSigCdOpe", "Imagems", 0) = 1
                        THIS.ExibirImagemProduto(IIF(USED("crTmpPro"), crTmpPro.FigJpgs, ""))
                    ENDIF
                ELSE
                    THIS.this_lValidOk = .F.
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro na Confer" + CHR(234) + "ncia")
            ENDTRY

            IF loc_nArea > 0
                SELECT (loc_nArea)
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarQuantidadeConferencia - LostFocus de txt_4c__qtd (wrapper)
    *--------------------------------------------------------------------------
    PROCEDURE ValidarQuantidadeConferencia()
        IF !THIS.this_lEmConferencia
            THIS.this_lEmConferencia = .T.
            THIS.ExecutarConferenciaQuantidade()
            THIS.this_lEmConferencia = .F.
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarConferenciaQuantidade - LostFocus do get_qtd do legado
    * Marca iconfs no item cuja quantidade confere (ou aviso "Quantidade
    * Errada"); sem barra lida varre os itens do produto por quantidade; se
    * nao achar em crTpmMvItn procura em crTpmMvIts (subitens).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ExecutarConferenciaQuantidade()
        LOCAL loc_oErro, loc_oPg, loc_oGrade, loc_cProd, loc_lOk, loc_lConf, loc_nArea
        LOCAL loc_nQtd, loc_cAviso

        loc_oPg    = THIS.pgf_4c_1.Page2
        loc_oGrade = IIF(THIS.grd_4c_Itens.Visible, THIS.grd_4c_Itens, THIS.grd_4c_ItensR)
        loc_cProd  = PADR(loc_oPg.txt_4c__prod.Value, 14)
        loc_nQtd   = loc_oPg.txt_4c__qtd.Value
        loc_cAviso = "Aten" + CHR(231) + CHR(227) + "o"

        IF !EMPTY(loc_nQtd) AND !EMPTY(loc_cProd) AND USED("crTpmMvItn")
            loc_nArea = SELECT()

            TRY
                loc_lOk = .F.

                SELECT crTpmMvItn
                SET ORDER TO cpros

                IF EMPTY(THIS.this_nBarra)
                    SEEK loc_cProd
                    loc_lOk = .T.
                ENDIF

                IF !EOF("crTpmMvItn")
                    DO WHILE EMPTY(THIS.this_nBarra) AND crTpmMvItn.cpros = loc_cProd AND loc_lOk AND !EOF("crTpmMvItn")
                        IF crTpmMvItn.qtds = loc_nQtd AND !ConverterParaLogico(crTpmMvItn.iconfs)
                            loc_lOk = .F.
                            EXIT
                        ENDIF
                        SKIP IN crTpmMvItn
                    ENDDO

                    IF loc_lOk
                        MsgAviso("Quantidade Errada !!", loc_cAviso)
                    ELSE
                        REPLACE iconfs WITH .T. IN crTpmMvItn
                        loc_oGrade.Refresh()
                    ENDIF
                    loc_oPg.txt_4c__prod.Value = ""
                    loc_oPg.txt_4c__qtd.Value  = 0
                ELSE
                    *-- Subitens (crTpmMvIts)
                    loc_lConf = .F.
                    IF USED("crTpmMvIts")
                        SELECT crTpmMvIts
                        SET ORDER TO cpros

                        IF EMPTY(THIS.this_nBarra)
                            SEEK loc_cProd
                            loc_lOk = .T.
                        ENDIF

                        IF !EOF("crTpmMvIts")
                            DO WHILE EMPTY(THIS.this_nBarra) AND crTpmMvIts.cpros = loc_cProd AND loc_lOk AND !EOF("crTpmMvIts")
                                IF crTpmMvIts.qtds = loc_nQtd AND !ConverterParaLogico(crTpmMvItn.iconfs)
                                    loc_lOk = .F.
                                    EXIT
                                ENDIF
                                SKIP IN crTpmMvIts
                            ENDDO

                            IF loc_lOk
                                MsgAviso("Quantidade Errada !!", loc_cAviso)
                            ELSE
                                UPDATE crTpmMvItn SET iconfs = .T. ;
                                    WHERE crTpmMvItn.Cpros = crTpmMvIts.Cpros ;
                                    AND crTpmMvItn.cItens = crTpmMvIts.cItens ;
                                    AND crTpmMvItn.EmpDopNums = crTpmMvIts.EmpDopNums
                                loc_oGrade.Refresh()
                            ENDIF
                            loc_lConf = .T.
                        ENDIF
                    ENDIF

                    IF !loc_lConf
                        MsgAviso("Item n" + CHR(227) + "o encontrado !!", loc_cAviso)
                    ENDIF
                    loc_oPg.txt_4c__prod.Value = ""
                    loc_oPg.txt_4c__qtd.Value  = 0
                ENDIF

                *-- Reposiciona a grade (legado: Set Order To Confere + vai e volta)
                SELECT crTpmMvItn
                IF !INLIST(THIS.LerConfig("crSigOpCdc", "EditDecls", 0), 2, 3)
                    THIS.LockScreen = .T.
                    SET ORDER TO Confere
                    GO BOTTOM IN crTpmMvItn
                    THIS.Refresh()
                    loc_oGrade.Column1.SetFocus()
                    loc_oGrade.Refresh()
                    GO TOP IN crTpmMvItn
                    loc_oGrade.Column1.SetFocus()
                    loc_oGrade.Refresh()
                    THIS.Refresh()
                    THIS.LockScreen = .F.
                ENDIF

                IF !BOF("crTpmMvItn")
                    SKIP -1 IN crTpmMvItn
                ENDIF
                loc_oGrade.Refresh()
                loc_oPg.txt_4c__prod.SetFocus()
                THIS.this_nBarra = 0
            CATCH TO loc_oErro
                THIS.LockScreen = .F.
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro na Confer" + CHR(234) + "ncia")
            ENDTRY

            IF loc_nArea > 0
                SELECT (loc_nArea)
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarBuscaGrade - Valid + LostFocus do getBusca do legado
    * Posiciona crTpmMvItn no item de mesma barra (Opt_Busca = 1) ou de mesmo
    * codigo de produto (2); depois limpa o campo e devolve o foco a grade.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarBuscaGrade()
        LOCAL loc_oErro, loc_oPg, loc_oGrade, loc_cValor, loc_nOpcao, loc_nArea

        loc_oPg    = THIS.pgf_4c_1.Page2
        loc_oGrade = IIF(THIS.grd_4c_Itens.Visible, THIS.grd_4c_Itens, THIS.grd_4c_ItensR)
        loc_cValor = ALLTRIM(TRANSFORM(loc_oPg.txt_4c_Busca.Value))
        loc_nOpcao = loc_oPg.obj_4c_Opt_Busca.Value

        THIS.this_lProcuraCB = .T.

        IF !EMPTY(loc_cValor) AND USED("crTpmMvItn")
            loc_nArea = SELECT()

            TRY
                IF loc_nOpcao = 1
                    SELECT RECNO() AS nRecNo FROM crTpmMvItn ;
                        WHERE CodBarras = INT(VAL(m.loc_cValor)) INTO CURSOR csProcura
                ELSE
                    SELECT RECNO() AS nRecNo FROM crTpmMvItn ;
                        WHERE Cpros = m.loc_cValor INTO CURSOR csProcura
                ENDIF

                IF RECCOUNT("csProcura") > 0
                    GO TOP IN csProcura
                    GO csProcura.nRecNo IN crTpmMvItn
                    loc_oGrade.Refresh()
                    THIS.AtualizarDadosLinha(0)
                ENDIF

                IF USED("csProcura")
                    USE IN csProcura
                ENDIF
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro na Procura")
            ENDTRY

            IF loc_nArea > 0
                SELECT (loc_nArea)
            ENDIF
        ENDIF

        *-- LostFocus do legado: limpa o campo e devolve o foco a coluna Produto
        loc_oPg.txt_4c_Busca.Value = ""
        IF THIS.this_lProcuraCB
            THIS.this_lProcuraCB = .F.
            loc_oGrade.Column1.SetFocus()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirPainelObs / FecharPainelObs - painel flutuante da observacao
    * (legado: getObs.Click mostra cntObs e foca; cntObs.getObs.LostFocus fecha)
    *--------------------------------------------------------------------------
    PROCEDURE AbrirPainelObs()
        WITH THIS.pgf_4c_1.Page2.cnt_4c_Obs
            .Visible = .T.
            .ZOrder(0)
            .obj_4c_GetObs.SetFocus()
        ENDWITH
    ENDPROC

    PROCEDURE FecharPainelObs()
        THIS.pgf_4c_1.Page2.cnt_4c_Obs.Visible = .F.
        THIS.pgf_4c_1.Page2.obj_4c_GetObs.SetFocus()
    ENDPROC

    *--------------------------------------------------------------------------
    * ExibirImagemProduto - Decodifica o base64 de SigCdPro.FigJpgs para um
    * arquivo temporario e mostra em img_4c_ImgProds (oculta quando vazio).
    *--------------------------------------------------------------------------
    PROCEDURE ExibirImagemProduto(par_xFoto)
        LOCAL loc_cFoto, loc_cArq, loc_oImg

        loc_oImg = THIS.pgf_4c_1.Page2.img_4c_ImgProds
        loc_oImg.Visible = .F.
        loc_oImg.Picture = ""

        loc_cFoto = IIF(ISNULL(par_xFoto), "", par_xFoto + "")

        IF !EMPTY(loc_cFoto)
            loc_cFoto = STRCONV(STRTRAN(STRTRAN(STRTRAN(loc_cFoto, ;
                "data:image/png;base64,", ""), "data:image/jpeg;base64,", ""), ;
                "data:image/jpg;base64,", ""), 14)
            loc_cArq = SYS(2023) + "\" + SYS(2015) + ".jpg"

            IF STRTOFILE(loc_cFoto, loc_cArq) > 0
                IF !EMPTY(THIS.this_cArqImagem)
                    ERASE (THIS.this_cArqImagem)
                ENDIF
                THIS.this_cArqImagem = loc_cArq
                loc_oImg.Picture = loc_cArq
                loc_oImg.Visible = .T.
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarVisaoImpostos - InteractiveChange de chk_4c_BtnVerImps: reaplica
    * o estado da aba Fiscal (habilita/desabilita) para a linha corrente.
    *--------------------------------------------------------------------------
    PROCEDURE AlternarVisaoImpostos()
        THIS.AtualizarDadosLinha(0)
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizarDadosLinha - fwGrade/fwGradeR.AfterRowColChange do legado
    * (so a parte que alimenta os campos de exibicao; a Precificacao - custo
    * medio e fCalcularValor - fica fora: as duas funcoes nao existem no
    * sistema novo e nao serao inventadas).
    * par_nColIndex: coluna de DESTINO (nao eh usado - o legado atualiza a
    * linha inteira a cada troca).
    *--------------------------------------------------------------------------
    PROCEDURE AtualizarDadosLinha(par_nColIndex)
        LOCAL loc_oErro, loc_oPg2, loc_oPg3, loc_nArea, loc_lItem, loc_cPro, loc_cSQL
        LOCAL loc_cReff, loc_cCt, loc_cEge, loc_cNomeFor, loc_cDs1, loc_nSaldo, loc_lVerImps
        LOCAL loc_lConfes, loc_lCorTam, loc_cGrupoEst, loc_cContaEst, loc_nEditDecl, loc_lSomenteBarra
        LOCAL loc_lAchouPro

        IF THIS.this_lAtualizando OR !USED("crTpmMvItn")
            RETURN
        ENDIF

        THIS.this_lAtualizando = .T.
        loc_nArea = SELECT()
        loc_oPg2  = THIS.pgf_4c_1.Page2
        loc_oPg3  = THIS.pgf_4c_1.Page3

        TRY
            loc_lItem = .F.
            IF !EOF("crTpmMvItn")
                loc_lItem = !EMPTY(crTpmMvItn.Cpros)
            ENDIF

            loc_lConfes   = (THIS.LerConfig("crSigCdOpe", "Confes", 0) = 1)
            loc_nEditDecl = THIS.LerConfig("crSigOpCdc", "EditDecls", 0)

            *-- Resta = quantidade ainda nao baixada
            IF !EOF("crTpmMvItn")
                loc_oPg2.txt_4c_Qtresta.Value = IIF(crTpmMvItn.qtbaixas = 0, crTpmMvItn.qtds, ;
                    NVL(crTpmMvItn.qtds - crTpmMvItn.qtbaixas, 0))
            ELSE
                loc_oPg2.txt_4c_Qtresta.Value = 0
            ENDIF

            *-- Imagem: ocultada a cada troca de linha (legado)
            loc_oPg2.img_4c_ImgProds.Visible = .F.
            loc_oPg2.img_4c_ImgProds.Picture = ""

            *-- Fornecedor so aparece com VisNomeFor = 1
            loc_oPg2.txt_4c_GerDIfors.Visible = (THIS.LerConfig("crSigOpCdi", "VisNomeFor", 0) = 1)

            IF loc_lItem
                loc_cPro = crTpmMvItn.Cpros

                *-- Produto + descricao da colecao
                loc_cSQL = "SELECT a.Cpros, a.Cgrus, a.Reffs, a.Moevs, a.Pvens, a.Colecoes, " + ;
                    "a.Pesoms, a.ObsPes, a.ObsPeds, a.Conjunts, a.FigJpgs, a.Ifors, " + ;
                    "a.ClFiscals, b.Descs AS ColDescs " + ;
                    "FROM SigCdPro a LEFT JOIN SigCdCol b ON a.Colecoes = b.Colecoes " + ;
                    "WHERE a.Cpros = " + EscaparSQL(loc_cPro)

                loc_lAchouPro = THIS.ExecutarConsulta(loc_cSQL, "cursor_4c_LinhaPro")
                IF loc_lAchouPro
                    loc_lAchouPro = (RECCOUNT("cursor_4c_LinhaPro") > 0)
                ENDIF

                IF loc_lAchouPro
                    *-- Referencia: a do fornecedor da operacao, senao a do produto
                    loc_cReff = NVL(cursor_4c_LinhaPro.Reffs, "")
                    loc_cCt   = ""
                    DO CASE
                        CASE THIS.LerConfig("crSigOpCdd", "ChkIfors", 0) = 1
                            loc_cCt = THIS.LerConfig("TprMvCab", "ContaOs", "")
                        CASE THIS.LerConfig("crSigOpCdd", "ChkIfors", 0) = 2
                            loc_cCt = THIS.LerConfig("TprMvCab", "Contads", "")
                    ENDCASE
                    IF THIS.ExecutarConsulta("SELECT Reffs FROM SigPrFnc WHERE Cpros = " + ;
                            EscaparSQL(loc_cPro) + " AND Ifors = " + EscaparSQL(loc_cCt), "cursor_4c_LinhaFnc")
                        IF RECCOUNT("cursor_4c_LinhaFnc") > 0
                            loc_cReff = NVL(cursor_4c_LinhaFnc.Reffs, "")
                        ENDIF
                        USE IN cursor_4c_LinhaFnc
                    ENDIF

                    *-- Saldo (legado: LIKE '%cod%' e a precedencia AND/OR transcritos)
                    loc_cGrupoEst = THIS.LerConfig("crSigCdPam", "GrupoEsts", "")
                    loc_cContaEst = THIS.LerConfig("crSigCdPam", "ContaEsts", "")
                    IF !EMPTY(loc_cGrupoEst) AND !EMPTY(loc_cContaEst)
                        loc_cEge = PADR(THIS.LerConfig("TprMvCab", "Emps", ""), 3) + ;
                            PADR(loc_cGrupoEst, 10) + PADR(loc_cContaEst, 10)
                    ELSE
                        loc_cEge = PADR(THIS.LerConfig("TprMvCab", "Emps", ""), 3) + ;
                            PADR(THIS.LerConfig("TprMvCab", "GrupoOs", ""), 10) + ;
                            PADR(THIS.LerConfig("TprMvCab", "ContaOs", ""), 10)
                    ENDIF
                    loc_nSaldo = 0
                    IF THIS.ExecutarConsulta( ;
                            "SELECT e.Sqtds FROM SigCdPro p LEFT JOIN SigMvEst e ON e.CPros = p.CPros " + ;
                            "AND e.EmpGruEsts = " + EscaparSQL(loc_cEge) + " " + ;
                            "WHERE p.CPros LIKE " + EscaparSQL("%" + ALLTRIM(loc_cPro) + "%") + ;
                            " AND p.Situas = 1 OR (p.Situas = 2 AND NOT p.DtSituas IS NULL " + ;
                            "AND GETDATE() < p.DtSituas)", "cursor_4c_LinhaSld")
                        IF RECCOUNT("cursor_4c_LinhaSld") > 0
                            loc_nSaldo = NVL(cursor_4c_LinhaSld.Sqtds, 0)
                        ENDIF
                        USE IN cursor_4c_LinhaSld
                    ENDIF
                    loc_oPg2.txt_4c_Saldo.Value = loc_nSaldo

                    *-- Nome do fornecedor do produto
                    loc_cNomeFor = ""
                    IF THIS.ExecutarConsulta("SELECT RClis FROM SigCdCli WHERE Iclis = " + ;
                            EscaparSQL(NVL(cursor_4c_LinhaPro.Ifors, "")), "cursor_4c_LinhaFor")
                        IF RECCOUNT("cursor_4c_LinhaFor") > 0
                            loc_cNomeFor = NVL(cursor_4c_LinhaFor.RClis, "")
                        ENDIF
                        USE IN cursor_4c_LinhaFor
                    ENDIF

                    *-- Campos de exibicao da aba Dados do Produto
                    loc_cDs1 = NVL(cursor_4c_LinhaPro.ColDescs, "")
                    WITH loc_oPg2
                        .txt_4c_PVens.Value  = NVL(cursor_4c_LinhaPro.Pvens, 0)
                        IF loc_lConfes AND loc_nEditDecl <> 3
                            .txt_4c_Barras.Value = ""
                        ELSE
                            .txt_4c_Barras.Value = NVL(crTpmMvItn.CodBarras, 0)
                        ENDIF
                        .txt_4c_MoeVs.Value  = NVL(cursor_4c_LinhaPro.Moevs, "")
                        .cnt_4c_Reffs.txt_4c_Reffs.Value = loc_cReff
                        .txt_4c_GVendas.Value = ALLTRIM(NVL(cursor_4c_LinhaPro.Colecoes, "")) + ;
                            IIF(EMPTY(loc_cDs1), "", " - " + ALLTRIM(loc_cDs1))
                        .txt_4c_VDescs.Value = ABS(NVL(crTpmMvItn.ValDescs, 0))
                        .txt_4c_PDescs.Value = ABS(NVL(crTpmMvItn.pDescs, 0))
                        .obj_4c_GetObsPes.Value  = NVL(cursor_4c_LinhaPro.ObsPes, "")
                        .obj_4c_GetObsPeds.Value = NVL(cursor_4c_LinhaPro.ObsPeds, "")
                        .txt_4c_Conjunts.Value   = NVL(cursor_4c_LinhaPro.Conjunts, "")
                        .txt_4c_GerDIfors.Value  = loc_cNomeFor
                        .txt_4c_Peso.Value       = NVL(cursor_4c_LinhaPro.Pesoms, 0)

                        IF NVL(crTpmMvItn.ValDescs, 0) < 0
                            .lbl_4c_LblVDescs.Caption = "Valor Acr" + CHR(233) + "scimo"
                            .lbl_4c_LblPDescs.Caption = "%Acr" + CHR(233) + "scimo"
                        ELSE
                            .lbl_4c_LblVDescs.Caption = "Valor Desconto"
                            .lbl_4c_LblPDescs.Caption = "%Desconto"
                        ENDIF
                    ENDWITH

                    *-- Produto fica travado quando o item veio com barra; Qtd trava
                    *-- quando cor/tamanho/estoque por subitem controlam a quantidade
                    IF THIS.grd_4c_Itens.Visible
                        loc_lSomenteBarra = !EMPTY(crTpmMvItn.CodBarras)
                        THIS.grd_4c_Itens.Column1.ReadOnly = loc_lSomenteBarra

                        loc_lCorTam = .F.
                        IF THIS.LerConfig("crSigCdOpe", "HabSubIts", 0) = 1
                            IF THIS.ExecutarConsulta("SELECT TipoEstos, Cores, Tams FROM SigCdGrp WHERE Cgrus = " + ;
                                    EscaparSQL(NVL(cursor_4c_LinhaPro.Cgrus, "")), "cursor_4c_LinhaGru")
                                IF RECCOUNT("cursor_4c_LinhaGru") > 0
                                    loc_lCorTam = INLIST(NVL(cursor_4c_LinhaGru.TipoEstos, 0), 2, 3, 4) OR ;
                                        NVL(cursor_4c_LinhaGru.Cores, 0) = 1 OR NVL(cursor_4c_LinhaGru.Tams, 0) = 1
                                ENDIF
                                USE IN cursor_4c_LinhaGru
                            ENDIF
                        ENDIF
                        THIS.grd_4c_Itens.Column4.ReadOnly       = loc_lCorTam
                        THIS.grd_4c_Itens.Column4.Text1.ReadOnly = loc_lCorTam
                    ENDIF

                    *-- Imagem do produto
                    IF THIS.LerConfig("crSigCdOpe", "Imagems", 0) = 1
                        IF !loc_lConfes OR INLIST(loc_nEditDecl, 2, 3)
                            IF THIS.LerConfig("crSigOpCdi", "UltImagem", 0) <> 1
                                THIS.ExibirImagemProduto(cursor_4c_LinhaPro.FigJpgs)
                            ENDIF
                        ENDIF
                    ENDIF

                    *-- Aba Fiscal: classificacao e descricao (o resto vem por ControlSource)
                    loc_oPg3.cnt_4c_Item.txt_4c_FClFis.Value = NVL(cursor_4c_LinhaPro.ClFiscals, "")
                    loc_oPg3.cnt_4c_Item.txt_4c_FDlFis.Value = ""
                    IF THIS.ExecutarConsulta("SELECT Descricaos FROM SigCdClf WHERE Codigos = " + ;
                            EscaparSQL(NVL(cursor_4c_LinhaPro.ClFiscals, "")), "cursor_4c_LinhaClf")
                        IF RECCOUNT("cursor_4c_LinhaClf") > 0
                            loc_oPg3.cnt_4c_Item.txt_4c_FDlFis.Value = NVL(cursor_4c_LinhaClf.Descricaos, "")
                        ENDIF
                        USE IN cursor_4c_LinhaClf
                    ENDIF
                ENDIF

                IF USED("cursor_4c_LinhaPro")
                    USE IN cursor_4c_LinhaPro
                ENDIF
            ELSE
                *-- Linha sem produto: limpa os campos de exibicao
                WITH loc_oPg2
                    .txt_4c_PVens.Value  = 0
                    .txt_4c_Barras.Value = ""
                    .txt_4c_VDescs.Value = 0
                    .txt_4c_PDescs.Value = 0
                    .obj_4c_GetObsPes.Value  = ""
                    .obj_4c_GetObsPeds.Value = ""
                    .txt_4c_Peso.Value       = 0
                    .txt_4c_Conjunts.Value   = ""
                    .txt_4c_GerDIfors.Value  = ""
                    .txt_4c_Saldo.Value      = 0
                    .cnt_4c_Reffs.txt_4c_Reffs.Value = ""
                    .txt_4c_GVendas.Value    = ""
                    .txt_4c_MoeVs.Value      = ""
                ENDWITH

                IF THIS.grd_4c_Itens.Visible
                    THIS.grd_4c_Itens.Column1.ReadOnly       = EOF("crTpmMvItn")
                    THIS.grd_4c_Itens.Column1.Text1.ReadOnly = .F.
                    THIS.grd_4c_Itens.Column4.ReadOnly       = .T.
                    THIS.grd_4c_Itens.Column4.Text1.ReadOnly = .T.
                ENDIF

                loc_oPg3.cnt_4c_Item.txt_4c_FClFis.Value = ""
                loc_oPg3.cnt_4c_Item.txt_4c_FDlFis.Value = ""
            ENDIF

            *-- Aba Fiscal: so habilitada com "Visualizar Impostos" ligado e produto
            loc_lVerImps = (THIS.cnt_4c_BotoesAcao.chk_4c_BtnVerImps.Value = 1)
            IF loc_lVerImps AND loc_lItem
                loc_oPg3.Enabled = .T.
                THIS.pgf_4c_1.ActivePage = loc_oPg3.PageOrder
            ELSE
                IF loc_lVerImps
                    THIS.cnt_4c_BotoesAcao.chk_4c_BtnVerImps.Value = 0
                ENDIF
                loc_oPg3.Enabled = .F.
                THIS.pgf_4c_1.ActivePage = THIS.pgf_4c_1.Page2.PageOrder
            ENDIF

            THIS.pgf_4c_1.Page3.cnt_4c_Item.Refresh()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em AtualizarDadosLinha")
        ENDTRY

        THIS.this_lAtualizando = .F.

        IF loc_nArea > 0
            SELECT (loc_nArea)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * LerConfig - Leitor seguro dos cursores de configuracao da operacao
    * Cursor ausente / EOF / coluna inexistente / NULL -> par_xPadrao.
    * Coluna logica com padrao numerico vira 1/0.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION LerConfig(par_cAlias, par_cCampo, par_xPadrao)
        LOCAL loc_xValor, loc_xRetorno

        loc_xRetorno = par_xPadrao

        IF USED(par_cAlias) AND !EOF(par_cAlias) AND ;
                TYPE(par_cAlias + "." + par_cCampo) != "U"
            loc_xValor = EVALUATE(par_cAlias + "." + par_cCampo)

            DO CASE
                CASE ISNULL(loc_xValor)
                    loc_xRetorno = par_xPadrao
                CASE VARTYPE(loc_xValor) = "L" AND VARTYPE(par_xPadrao) = "N"
                    loc_xRetorno = IIF(loc_xValor, 1, 0)
                CASE VARTYPE(loc_xValor) = VARTYPE(par_xPadrao)
                    loc_xRetorno = loc_xValor
            ENDCASE
        ENDIF

        RETURN loc_xRetorno
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterEspecColunas - Colunas das grades fwGrade/fwGradeR (25 colunas)
    * Linha: campo | titulo | largura | ColumnOrder | mascara fwGrade |
    *        mascara fwGradeR | Format | negrito (fwGrade, fwGradeR)
    * A ordem das linhas eh a ordem dos objetos ColumnN do SCX.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterEspecColunas()
        LOCAL loc_cEsp, loc_cCr

        loc_cCr = CHR(13)
        loc_cEsp = ;
            "cpros|Produto|108|2|!!!!!!!!!!!!!!|!!!!!!!!!!!!!!|K!|11" + loc_cCr + ;
            "fators|Fator|50|12|99999.999|99999.999||00" + loc_cCr + ;
            "opers|Op|14|3|E,S|E,S|M|00" + loc_cCr + ;
            "qtds|Qtd.|64|6|99999.999|99999.999||00" + loc_cCr + ;
            "pesos|Peso|60|9|99999.999|99999.99||00" + loc_cCr + ;
            "units|Valor|90|14|9999,999.99|999,999.99||00" + loc_cCr + ;
            "moedas|Moe|24|15||||00" + loc_cCr + ;
            "totas|Total|107|16|999,999,999.99|999999,999.99||00" + loc_cCr + ;
            "tpesos|Total Peso|64|13|999,999.99|999999.99||00" + loc_cCr + ;
            "citens||31|1|9999|9999||00" + loc_cCr + ;
            "cunis|Uni|30|8||||00" + loc_cCr + ;
            "cunips|Uni|31|10||||00" + loc_cCr + ;
            "abrevis|Ped|40|17||||00" + loc_cCr + ;
            "dpros|Descri" + CHR(231) + CHR(227) + "o|290|18||||01" + loc_cCr + ;
            "codcors|Cor|24|4||||01" + loc_cCr + ;
            "locals|Local|80|20||||01" + loc_cCr + ;
            "compris|Compr.|50|11|9999.99|9999.99||01" + loc_cCr + ;
            "localos|Local Ori|80|19||||01" + loc_cCr + ;
            "codtams|Tam.|35|5||||01" + loc_cCr + ;
            "qtreservas|Reserva|64|7|999999.999|999999.999||01" + loc_cCr + ;
            "ckpresente|Presente|50|21||||01" + loc_cCr + ;
            "ckservico|O.S.|50|22||||01" + loc_cCr + ;
            "ultmovprod|Movimento|150|23||||01" + loc_cCr + ;
            "ultctaprod|Cliente|80|24||||01" + loc_cCr + ;
            "ultvlrprod|Valor|70|25||||01"

        RETURN loc_cEsp
    ENDFUNC

    *--------------------------------------------------------------------------
    * ConfigurarGrades - fwGrade, fwGradeR (Top=125/171, Left=7, 1035 de largura)
    * e grdPrecos (pagina Precificacao). Bind em crTpmMvItn so em VincularGrade:
    * o cursor vive na DataSession do pai e pode nao existir neste momento.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarGrades()
        LOCAL loc_oGrade, loc_oPrecos

        *-- fwGrade: grade editavel (INSERIR / ALTERAR)
        THIS.AddObject("grd_4c_Itens", "Grid")
        loc_oGrade = THIS.grd_4c_Itens
        WITH loc_oGrade
            .ColumnCount        = 25
            .FontName           = "Tahoma"
            .FontSize           = 8
            .AllowHeaderSizing  = .F.
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .HeaderHeight       = 16
            .RowHeight          = 16
            .ScrollBars         = 2
            .Top                = 125
            .Left               = 7
            .Width              = 1035
            .Height             = 227
            .GridLineColor      = RGB(238,238,238)
            .ToolTipText        = "Grade de Produtos"
        ENDWITH
        THIS.ConfigurarColunas(loc_oGrade, .F.)

        *-- fwGradeR: grade resumida/somente leitura (CONSULTAR / EXCLUIR)
        THIS.AddObject("grd_4c_ItensR", "Grid")
        loc_oGrade = THIS.grd_4c_ItensR
        WITH loc_oGrade
            .ColumnCount        = 25
            .FontName           = "Tahoma"
            .FontSize           = 8
            .FontBold           = .T.
            .AllowHeaderSizing  = .F.
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .RowHeight          = 16
            .ScrollBars         = 2
            .Top                = 171
            .Left               = 7
            .Width              = 1035
            .Height             = 99
            .ForeColor          = RGB(0,0,0)
            .GridLineColor      = RGB(238,238,238)
            .ToolTipText        = "Grade de Produtos"
            .ReadOnly           = .T.
        ENDWITH
        THIS.ConfigurarColunas(loc_oGrade, .T.)

        *-- grdPrecos: Precificacao (Page4 = pgPrecos)
        THIS.pgf_4c_1.Page4.AddObject("grd_4c_Precos", "Grid")
        loc_oPrecos = THIS.pgf_4c_1.Page4.grd_4c_Precos
        WITH loc_oPrecos
            .ColumnCount        = 4
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .ScrollBars         = 2
            .Top                = 9
            .Left               = 7
            .Width              = 416
            .Height             = 131
            .GridLineColor      = RGB(238,238,238)
            .ReadOnly           = .T.
        ENDWITH
        THIS.ConfigurarColunasPrecos(loc_oPrecos)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarColunas - Propriedades fixas das 25 colunas (sem dados)
    * par_lResumida = .T. para fwGradeR (somente leitura, negrito proprio)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarColunas(par_oGrade, par_lResumida)
        LOCAL loc_aLin[1], loc_aCpo[1], loc_nLin, loc_i, loc_oCol, loc_cMascara, loc_cNegrito

        loc_nLin = ALINES(loc_aLin, THIS.ObterEspecColunas())

        FOR loc_i = 1 TO loc_nLin
            ALINES(loc_aCpo, loc_aLin[loc_i], 0, "|")
            loc_oCol = EVALUATE("par_oGrade.Column" + ALLTRIM(STR(loc_i)))

            loc_cMascara = IIF(par_lResumida, loc_aCpo[6], loc_aCpo[5])
            loc_cNegrito = SUBSTR(loc_aCpo[8], IIF(par_lResumida, 2, 1), 1)

            WITH loc_oCol
                .FontName   = "Tahoma"
                .FontSize   = 8
                .FontBold   = (loc_cNegrito = "1")
                .Width      = VAL(loc_aCpo[3])
                .Movable    = INLIST(loc_i, 9, 11, 12, 15, 19)
                .Resizable  = .F.
                .Visible    = .T.
                .BackColor  = RGB(255,255,255)
                .ForeColor  = IIF(loc_i = 1, RGB(0,0,255), RGB(0,0,0))
                IF INLIST(loc_i, 8, 10)
                    .Alignment = 3
                ENDIF
                *-- Legado: colunas numericas alinhadas a direita
                IF USED("crTpmMvItn") AND TYPE("crTpmMvItn." + loc_aCpo[1]) = "N"
                    .Alignment = 1
                ENDIF
                IF loc_i = 1
                    .FontUnderline = .T.
                ENDIF
                IF !EMPTY(loc_aCpo[7])
                    .Format = loc_aCpo[7]
                ENDIF
                IF !EMPTY(loc_cMascara)
                    .InputMask = loc_cMascara
                ENDIF
            ENDWITH

            WITH loc_oCol.Header1
                .Caption    = loc_aCpo[2]
                .FontName   = "Tahoma"
                .FontSize   = 8
                .FontBold   = (loc_i = 1)
                .Alignment  = IIF(INLIST(loc_i, 3, 10), 0, 2)
            ENDWITH

            WITH loc_oCol.Text1
                .BorderStyle = 0
                .Margin      = 0
            ENDWITH

            DO CASE
                CASE loc_i = 1
                    WITH loc_oCol.Text1
                        .MaxLength     = 14
                        .MousePointer  = 99
                        .MouseIcon     = gc_4c_CaminhoIcones + "h_point.cur"
                    ENDWITH
                CASE loc_i = 3
                    loc_oCol.Text1.MaxLength = 1
                CASE INLIST(loc_i, 21, 22)
                    *-- CheckBox na coluna: AddObject + CurrentControl + Sparse
                    IF !PEMSTATUS(loc_oCol, "Check1", 5)
                        loc_oCol.AddObject("Check1", "CheckBox")
                    ENDIF
                    WITH loc_oCol.Check1
                        .Caption    = ""
                        .Alignment  = 0
                        .FontName   = "Tahoma"
                        .FontSize   = 8
                        .Value      = 0
                        .Visible    = .T.
                    ENDWITH
                    loc_oCol.CurrentControl = "Check1"
                    loc_oCol.Sparse         = .F.
            ENDCASE

            *-- ReadOnly da coluna DEPOIS do ReadOnly do grid (o do grid propaga)
            IF par_lResumida OR loc_i = 20
                loc_oCol.ReadOnly = .T.
            ELSE
                loc_oCol.ReadOnly = .F.
            ENDIF
        ENDFOR

        *-- UNIPESO eh desabilitada na grade editavel (SCX: Column12.Enabled = .F.)
        IF !par_lResumida
            par_oGrade.Column12.Enabled = .F.
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarColunasPrecos - 4 colunas de grdPrecos (Courier New)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarColunasPrecos(par_oGrade)
        LOCAL loc_i, loc_oCol, loc_cTitulo, loc_nLargura

        FOR loc_i = 1 TO 4
            DO CASE
                CASE loc_i = 1
                    loc_cTitulo  = "Lista de Precifica" + CHR(231) + CHR(227) + "o"
                    loc_nLargura = 210
                CASE loc_i = 2
                    loc_cTitulo  = "Tab.Varia" + CHR(231) + CHR(227) + "o"
                    loc_nLargura = 80
                CASE loc_i = 3
                    loc_cTitulo  = "Unit" + CHR(225) + "rio"
                    loc_nLargura = 70
                OTHERWISE
                    loc_cTitulo  = "Moe"
                    loc_nLargura = 30
            ENDCASE

            loc_oCol = EVALUATE("par_oGrade.Column" + ALLTRIM(STR(loc_i)))
            WITH loc_oCol
                .FontName   = "Courier New"
                .Width      = loc_nLargura
                .Movable    = .F.
                .Resizable  = .F.
                .Visible    = .T.
                IF loc_i = 3
                    .InputMask = "9999,999.99"
                ENDIF
            ENDWITH
            WITH loc_oCol.Header1
                .Caption   = loc_cTitulo
                .FontSize  = 8
                .Alignment = 2
            ENDWITH
            WITH loc_oCol.Text1
                .FontName    = "Courier New"
                .BorderStyle = 0
                .Margin      = 0
                .ForeColor   = RGB(0,0,0)
                .BackColor   = RGB(255,255,255)
            ENDWITH
            loc_oCol.ReadOnly = .T.
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * VincularPrecos - lpItem (cursor da grade de precificacao) + bind
    * Legado (Init): Select *, parcelas, tabds, lprecos From crSigMvItn Where 0=1
    *--------------------------------------------------------------------------
    PROCEDURE VincularPrecos()
        LOCAL loc_oGrade

        IF !USED("lpItem") AND USED("crSigMvItn")
            SELECT *, 000000000.00 AS Parcelas, SPACE(10) AS Tabds, SPACE(30) AS lPrecos ;
                FROM crSigMvItn WHERE 0 = 1 INTO CURSOR lpItem READWRITE
            SELECT lpItem
            INDEX ON lPrecos + Tabds TAG LPreco
        ENDIF

        IF USED("lpItem")
            loc_oGrade = THIS.pgf_4c_1.Page4.grd_4c_Precos
            loc_oGrade.RecordSource = "lpItem"
            loc_oGrade.Column1.ControlSource = "lpItem.lPrecos"
            loc_oGrade.Column2.ControlSource = "lpItem.Tabds"
            loc_oGrade.Column3.ControlSource = "lpItem.Units"
            loc_oGrade.Column4.ControlSource = "lpItem.Moedas"

            *-- RecordSource/ControlSource recalculam largura e titulo: reaplicar
            THIS.ConfigurarColunasPrecos(loc_oGrade)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarGrades - Qual grade aparece em cada modo (legado: ajustaobjs)
    *   fwGrade : INSERIR, ou ALTERAR com AltEtiqs # 1
    *   fwGradeR: EXCLUIR/CONSULTAR, ou ALTERAR com AltEtiqs = 1 (mesma area)
    *--------------------------------------------------------------------------
    PROCEDURE AjustarGrades()
        LOCAL loc_cModo, loc_nAltEtiq, loc_lEditavel, loc_lResumida

        loc_cModo    = THIS.this_cModoAtual
        loc_nAltEtiq = THIS.LerConfig("crSigOpCdc", "AltEtiqs", 0)

        loc_lEditavel = (loc_cModo == "INSERIR") OR ;
            ((loc_cModo == "ALTERAR") AND (loc_nAltEtiq # 1))
        loc_lResumida = INLIST(loc_cModo, "EXCLUIR", "CONSULTAR") OR ;
            ((loc_cModo == "ALTERAR") AND (loc_nAltEtiq = 1))

        THIS.grd_4c_Itens.Visible  = loc_lEditavel
        THIS.grd_4c_Itens.Enabled  = loc_lEditavel
        THIS.grd_4c_ItensR.Visible = loc_lResumida
        THIS.grd_4c_ItensR.Enabled = loc_lResumida

        IF loc_lEditavel
            THIS.VincularGrade(THIS.grd_4c_Itens, .F.)
        ENDIF

        IF loc_lResumida
            *-- Legado: fwGradeR ocupa Left/Top/Height da fwGrade
            THIS.grd_4c_ItensR.Left   = THIS.grd_4c_Itens.Left
            THIS.grd_4c_ItensR.Top    = THIS.grd_4c_Itens.Top
            THIS.grd_4c_ItensR.Height = THIS.grd_4c_Itens.Height
            THIS.VincularGrade(THIS.grd_4c_ItensR, .T.)
        ENDIF

        THIS.VincularPrecos()
    ENDPROC

    *--------------------------------------------------------------------------
    * VincularGrade - Liga a grade a crTpmMvItn na ordem canonica:
    * RecordSource -> ControlSource -> Width (config) -> titulos -> cores.
    * Sem o cursor do pai a grade fica sem bind (nao derruba o Init).
    * ColumnCount NAO eh reatribuido (recriaria as colunas e os CheckBox).
    *--------------------------------------------------------------------------
    PROCEDURE VincularGrade(par_oGrade, par_lResumida)
        LOCAL loc_aLin[1], loc_aCpo[1], loc_nLin, loc_i, loc_oCol, loc_lOk

        loc_lOk = USED("crTpmMvItn")

        IF loc_lOk
            par_oGrade.RecordSource = "crTpmMvItn"

            loc_nLin = ALINES(loc_aLin, THIS.ObterEspecColunas())
            FOR loc_i = 1 TO loc_nLin
                ALINES(loc_aCpo, loc_aLin[loc_i], 0, "|")
                loc_oCol = EVALUATE("par_oGrade.Column" + ALLTRIM(STR(loc_i)))
                loc_oCol.ControlSource = "crTpmMvItn." + loc_aCpo[1]
            ENDFOR

            *-- Larguras, mascaras, titulos e ordem (o bind recalcula tudo)
            THIS.ConfigurarColunas(par_oGrade, par_lResumida)
            THIS.AplicarOrdemColunas(par_oGrade)
            THIS.AplicarConfigGrade(par_oGrade)
            THIS.AplicarCoresGrade(par_oGrade)

            *-- RecordSource reseta CurrentControl/Sparse das colunas CheckBox
            IF !PEMSTATUS(par_oGrade.Column21, "Check1", 5)
                par_oGrade.Column21.AddObject("Check1", "CheckBox")
            ENDIF
            par_oGrade.Column21.Check1.Caption = ""
            par_oGrade.Column21.CurrentControl = "Check1"
            par_oGrade.Column21.Sparse         = .F.
            IF !PEMSTATUS(par_oGrade.Column22, "Check1", 5)
                par_oGrade.Column22.AddObject("Check1", "CheckBox")
            ENDIF
            par_oGrade.Column22.Check1.Caption = ""
            par_oGrade.Column22.CurrentControl = "Check1"
            par_oGrade.Column22.Sparse         = .F.

            *-- Celulas com lookup (Valid do TextBox da coluna - regra #46)
            IF !par_lResumida
                THIS.InstalarEditoresCelula(par_oGrade)
            ENDIF

            SELECT crTpmMvItn
            GO TOP IN crTpmMvItn
            par_oGrade.Refresh()
        ENDIF

        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarOrdemColunas - ColumnOrder do SCX (1..25 sem repeticao)
    * Processa a ordem alvo 1..25: ao mover a coluna para a posicao t, so as
    * posicoes >= t deslocam, entao as ja posicionadas nao se perdem.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarOrdemColunas(par_oGrade)
        LOCAL loc_aLin[1], loc_aCpo[1], loc_nLin, loc_i, loc_nAlvo, loc_oCol

        loc_nLin = ALINES(loc_aLin, THIS.ObterEspecColunas())

        FOR loc_nAlvo = 1 TO loc_nLin
            FOR loc_i = 1 TO loc_nLin
                ALINES(loc_aCpo, loc_aLin[loc_i], 0, "|")
                IF VAL(loc_aCpo[4]) = loc_nAlvo
                    loc_oCol = EVALUATE("par_oGrade.Column" + ALLTRIM(STR(loc_i)))
                    loc_oCol.ColumnOrder = loc_nAlvo
                ENDIF
            ENDFOR
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarConfigGrade - Larguras/mascaras conforme a configuracao da operacao
    * Transcrito do legado (ajustaobjs/Init): colunas ocultas = Width 0
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarConfigGrade(par_oGrade)
        LOCAL loc_nCasQtd, loc_nCasPeso, loc_nCasVal, loc_cMask
        LOCAL loc_lLocal, loc_lLocalO, loc_nMovLocs, loc_nOpers, loc_nAltDescs
        LOCAL loc_nUltSai, loc_nGerOpes, loc_nEPesos

        loc_nCasQtd = THIS.LerConfig("crSigOpCdd", "CasQtds", 0)
        IF loc_nCasQtd = 0
            loc_nCasQtd = 3
        ENDIF
        loc_nCasPeso = MAX(THIS.LerConfig("crSigCdOpe", "NCPesos", 0), 2)
        loc_nCasVal  = MAX(THIS.LerConfig("crSigCdOpe", "Casas", 0), 2)
        loc_nMovLocs = THIS.LerConfig("crSigOpCdc", "MovLocs", 0)
        loc_nOpers   = THIS.LerConfig("crSigCdOpe", "Opers", 0)
        loc_nAltDescs = THIS.LerConfig("crSigCdOpe", "AltDescs", 0)
        loc_nUltSai  = THIS.LerConfig("crSigOpCdi", "UltSaiBar", 0)
        loc_nGerOpes = THIS.LerConfig("crSigOpCdc", "GerOpes", 0)
        loc_nEPesos  = THIS.LerConfig("crSigCdOpe", "EPesos", 0)

        loc_lLocal  = INLIST(loc_nMovLocs, 1) OR ;
            (INLIST(loc_nMovLocs, 3) AND INLIST(loc_nOpers, 1, 3))
        loc_lLocalO = INLIST(loc_nMovLocs, 3) AND INLIST(loc_nOpers, 2, 3)

        WITH par_oGrade
            *-- Quantidade
            loc_cMask = "9999999." + REPLICATE("9", loc_nCasQtd)
            .Column4.InputMask = loc_cMask

            *-- Peso e Total Peso
            loc_cMask = "999999." + REPLICATE("9", loc_nCasPeso)
            .Column5.InputMask = loc_cMask
            .Column5.Width     = 70
            .Column9.InputMask = "99999999." + REPLICATE("9", loc_nCasPeso)
            .Column9.Width     = 88
            .Column9.Visible   = (THIS.LerConfig("crSigCdOpe", "QtdPrecos", 0) <> 5)

            *-- Valor unitario (12 posicoes a direita)
            loc_cMask = RIGHT("999999999." + REPLICATE("9", loc_nCasVal), 12)
            .Column6.InputMask = loc_cMask

            .Column2.Width  = 70
            .Column13.Width = 0
            .Column14.Width = IIF(loc_nAltDescs = 1, 290, 0)
            .Column16.Width = IIF(loc_lLocal, 80, 0)
            .Column18.Width = IIF(loc_lLocalO, 80, 0)
            .Column19.Width = 35
            .Column20.Width = IIF(THIS.LerConfig("crSigOpCdd", "Distribui", 0) = 4, 64, 0)
            .Column21.Width = IIF(THIS.LerConfig("crSigOpCdi", "PresenteIt", 0) = 1, 50, 0)
            .Column22.Width = IIF(THIS.LerConfig("crSigOpCdi", "ServicoIt", 0) = 1, 50, 0)
            .Column23.Width = IIF(loc_nUltSai = 1, 150, 0)
            .Column24.Width = IIF(loc_nUltSai = 1, 80, 0)
            .Column25.Width = IIF(loc_nUltSai = 1, 70, 0)

            *-- Geracao automatica de pedidos: mostra Ped, esconde Fator
            IF loc_nGerOpes = 2
                .Column13.Width = 39
                .Column2.Width  = 1
                .Column2.Header1.Caption = ""
            ENDIF

            *-- Sem peso: some peso/total peso/unidade de peso/fator e a sobra
            *-- vai para qtd/item/valor/total
            IF loc_nEPesos = 4
                .Column5.Width  = 0
                .Column9.Width  = 0
                .Column12.Width = 0
                .Column2.Width  = 0
                IF loc_nAltDescs # 1
                    .Column4.Width  = .Column4.Width + 30
                    .Column10.Width = .Column10.Width + 20
                    .Column6.Width  = .Column6.Width + 20
                    .Column8.Width  = .Column8.Width + 20
                ENDIF
            ENDIF

            *-- Comprimento so quando a operacao informa (ValmIpis = 1)
            IF THIS.LerConfig("crSigOpCdc", "ValmIpis", 0) # 1
                .Column17.Width   = 0
                .Column17.Visible = .F.
            ELSE
                .Column17.Visible = .T.
            ENDIF

            *-- Grade fiscal: Peso vira Aliq. ICMS e Unidade de Peso vira ICMS $
            IF THIS.LerConfig("crSigOpCdd", "TpGrades", 0) = 2
                .Column5.ControlSource       = "crTpmMvItn.AliqIcms"
                .Column5.Header1.Caption     = "Aliq."
                .Column5.Width               = 45
                .Column5.InputMask           = "999.99"
                .Column12.ControlSource      = "crTpmMvItn.Icms"
                .Column12.Header1.Caption    = "ICMS $"
                .Column12.Width              = 59
                .Column2.Visible             = .F.
                .Column2.Width               = 0
                .Column9.Visible             = .F.
                .Column9.Width               = 0
            ENDIF
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterCorPedidos - Expressao de DynamicForeColor por grupo de pedido
    * Legado: Scan em CsPedidos ordenado por nCors, um Iif(InList(...)) por cor.
    * O legado concatena as abreviaturas SEM virgula (expressao invalida com
    * mais de uma por cor); aqui a virgula separa os itens.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterCorPedidos()
        LOCAL loc_cExpr, loc_nGrupos, loc_nCor, loc_lPrimeiro, loc_nAreaAnt

        loc_cExpr   = ""
        loc_nGrupos = 0
        loc_nAreaAnt = SELECT()

        IF USED("CsPedidos") AND TYPE("CsPedidos.nCors") = "N"
            SELECT CsPedidos
            SET ORDER TO nCors
            SCAN
                loc_nCor      = CsPedidos.nCors
                loc_lPrimeiro = .T.
                loc_cExpr     = loc_cExpr + "Iif(InList(crTpmMvItn.AbrevIs,"
                loc_nGrupos   = loc_nGrupos + 1
                SCAN WHILE CsPedidos.nCors = loc_nCor
                    loc_cExpr = loc_cExpr + IIF(loc_lPrimeiro, "", ",") + ;
                        "'" + ALLTRIM(CsPedidos.Abrevs) + "'"
                    loc_lPrimeiro = .F.
                ENDSCAN
                SKIP -1
                loc_cExpr = loc_cExpr + ")," + ALLTRIM(STR(CsPedidos.nCors)) + ","
            ENDSCAN
            SET ORDER TO Abrevs
            loc_cExpr = loc_cExpr + "0" + REPLICATE(")", loc_nGrupos)
        ENDIF

        IF loc_nAreaAnt > 0
            SELECT (loc_nAreaAnt)
        ENDIF

        RETURN loc_cExpr
    ENDFUNC

    *--------------------------------------------------------------------------
    * AplicarCoresGrade - DynamicForeColor/DynamicBackColor (legado: Init)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarCoresGrade(par_oGrade)
        LOCAL loc_cCorPedidos, loc_nConfes, loc_nGerOpes, loc_nCarCompos

        loc_nConfes    = THIS.LerConfig("crSigCdOpe", "Confes", 0)
        loc_nGerOpes   = THIS.LerConfig("crSigOpCdc", "GerOpes", 0)
        loc_nCarCompos = THIS.LerConfig("crSigOpCdc", "CarCompos", 0)

        IF loc_nGerOpes = 2
            loc_cCorPedidos = THIS.ObterCorPedidos()

            IF INLIST(loc_nCarCompos, 1, 5, 7, 8)
                *-- Produto principal em cinza; tipo X em vermelho
                par_oGrade.SetAll("DynamicBackColor", ;
                    "iif(crTpmMvItn.Tipos='X',RGB(255,62,62),iif(Empty(crTpmMvItn.citem2) and !Empty(crTpmMvItn.cpros),RGB(192,192,192),RGB(255,255,255)))", ;
                    "Column")
            ELSE
                IF !EMPTY(loc_cCorPedidos)
                    par_oGrade.SetAll("DynamicForeColor", loc_cCorPedidos, "Column")
                ENDIF
            ENDIF
        ELSE
            IF THIS.this_cModoAtual == "ALTERAR" AND ;
                    THIS.LerConfig("crSigOpCdc", "nItemBxs", 0) = 1
                par_oGrade.SetAll("DynamicForeColor", ;
                    "iif(crTpmMvItn.BlqAlts,RGB(0,0,255),RGB(0,0,0))", "Column")
            ELSE
                IF loc_nConfes = 1
                    par_oGrade.SetAll("DynamicForeColor", ;
                        "iif(crTpmMvItn.IConfs,RGB(0,0,255),RGB(0,0,0))", "Column")
                ELSE
                    par_oGrade.SetAll("DynamicForeColor", ;
                        "RGB(Iif(crTpmMvItn.Utilizas>9,255,0),0,Iif(InList(crTpmMvItn.Utilizas,1,14),255,Iif(crTpmMvItn.Utilizas=51,255,0)))", ;
                        "Column")
                ENDIF

                par_oGrade.SetAll("DynamicBackColor", ;
                    "Iif(" + ALLTRIM(STR(THIS.LerConfig("crSigCdOpe", "Opers", 0))) + " = 3 And crTpmMvItn.Opers=[S] And Not Empty(crTpmMvItn.Cpros),RGB(220,255,220),RGB(255,255,255))", ;
                    "Column")
            ENDIF
        ENDIF

        *-- Itens tipo X (cancelados) sempre em vermelho (ultima palavra do legado)
        par_oGrade.SetAll("DynamicBackColor", ;
            "iif(crTpmMvItn.Tipos='X',RGB(255,62,62),RGB(255,255,255))", "Column")
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarBotao - CommandButton em container (Left relativo ao container)
    *   par_nTipo: 1 = barra superior (Comic Sans 8, 102x40)
    *              2 = barra inferior (Tahoma 7, 100x40)
    * Standalone com Picture: Themes = .T. + DisabledPicture (senao o icone
    * some quando o botao fica desabilitado).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarBotao(par_oPai, par_cNome, par_nLeft, par_cCaption, ;
            par_cImagem, par_cDica, par_nTipo)
        LOCAL loc_oBtn

        par_oPai.AddObject(par_cNome, "CommandButton")
        loc_oBtn = EVALUATE("par_oPai." + par_cNome)

        WITH loc_oBtn
            .AutoSize      = .F.
            .Top           = 0
            .Left          = par_nLeft
            .Height        = 40
            .Width         = IIF(par_nTipo = 1, 102, 100)
            .FontBold      = .T.
            .FontItalic    = .T.
            .FontName      = IIF(par_nTipo = 1, "Comic Sans MS", "Tahoma")
            .FontSize      = IIF(par_nTipo = 1, 8, 7)
            .WordWrap      = .T.
            .Caption       = par_cCaption
            .MousePointer  = 15
            .ToolTipText   = par_cDica
            .PicturePosition = 1
            .ForeColor     = RGB(90,90,90)
            .BackColor     = RGB(255,255,255)
            .Themes        = .T.
            .Picture         = gc_4c_CaminhoIcones + par_cImagem
            .DisabledPicture = gc_4c_CaminhoIcones + par_cImagem
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoes - Barras de botoes e botao Retornar
    * Barra superior (cnt_4c_BotoesAcao, Left=14): Lefts do SCX - 14
    * Barra inferior (cnt_4c_Botoes,     Left=46): Lefts do SCX - 46
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        LOCAL loc_oSup, loc_oInf, loc_cDicaOp

        loc_oSup = THIS.cnt_4c_BotoesAcao
        loc_oInf = THIS.cnt_4c_Botoes

        *-- Barra superior (Top=81)
        THIS.CriarBotao(loc_oSup, "cmd_4c_BtnRetCash", 917, "Retorna B" + CHR(244) + "nus", ;
            "geral_calculadora_26.jpg", "Retorna B" + CHR(244) + "nus", 1)
        THIS.CriarBotao(loc_oSup, "cmd_4c_Btndevolu", 510, "\<Devolu" + CHR(231) + CHR(227) + "o", ;
            "geral_seta_esq_60.jpg", "Recalcular Impostos", 1)
        THIS.CriarBotao(loc_oSup, "cmd_4c_BtnRecImps", 407, "\<Recalcular Impostos", ;
            "geral_processar_60.jpg", "Recalcular Impostos", 1)
        THIS.CriarBotao(loc_oSup, "cmd_4c_BtnAltImps", 204, "\<Alterar Impostos", ;
            "geral_pastas_60.jpg", "Alterar Impostos", 1)
        THIS.CriarBotao(loc_oSup, "cmd_4c_BtnCotacao", 102, "\<C" + CHR(226) + "mbio de Produtos", ;
            "geral_cambio_60.jpg", "Edita os Valores de Cota" + CHR(231) + CHR(227) + "o das Moedas", 1)
        THIS.CriarBotao(loc_oSup, "cmd_4c_BtnTotItens", 0, "\<Total de Produtos", ;
            "geral_calculadora_60.jpg", "Total dos Produtos", 1)
        THIS.CriarBotao(loc_oSup, "cmd_4c_BtnIteSub", 611, "Itens Subn" + CHR(237) + "vel", ;
            "geral_limpa_grade_60.jpg", "", 1)
        THIS.CriarBotao(loc_oSup, "cmd_4c_Btncarregar", 815, "Carrega Cadastro", ;
            "cadastro_inserir_60.jpg", "Carregar Cadastro", 1)
        THIS.CriarBotao(loc_oSup, "cmd_4c_CmdXml", 713, "Importar XML", ;
            "images.jpg", "Importar XML", 1)
        loc_oSup.cmd_4c_CmdXml.FontSize       = 7
        loc_oSup.cmd_4c_CmdXml.PictureMargin  = 0
        loc_oSup.cmd_4c_CmdXml.PictureSpacing = 0

        *-- Visualizar Impostos: CheckBox grafico (Style = 1)
        loc_oSup.AddObject("chk_4c_BtnVerImps", "CheckBox")
        WITH loc_oSup.chk_4c_BtnVerImps
            .Top           = 0
            .Left          = 306
            .Height        = 40
            .Width         = 102
            .Style         = 1
            .FontBold      = .T.
            .FontItalic    = .T.
            .FontName      = "Comic Sans MS"
            .FontSize      = 8
            .WordWrap      = .T.
            .Alignment     = 2
            .Caption       = "\<Visualizar Impostos"
            .Value         = 0
            .MousePointer  = 15
            .ToolTipText   = "Visualizar Impostos"
            .PicturePosition = 1
            .ForeColor     = RGB(90,90,90)
            .BackColor     = RGB(255,255,255)
            .Themes        = .F.
            .Picture       = gc_4c_CaminhoIcones + "geral_coleta_60.jpg"
        ENDWITH

        *-- Barra inferior (Top=359)
        loc_cDicaOp = " da opera" + CHR(231) + CHR(227) + "o para ser usada no relat" + ;
            CHR(243) + "rio de opera" + CHR(231) + CHR(245) + "es."

        THIS.CriarBotao(loc_oInf, "cmd_4c_BtnCadPro", 0, "Ca\<dastro de Produtos", ;
            "geral_produto_26.jpg", "Cadastro de Produtos", 2)
        THIS.CriarBotao(loc_oInf, "cmd_4c_BtnPApaga", 100, "E\<xclus" + CHR(227) + "o de Produtos", ;
            "cadastro_excluir_26.jpg", "Apagar Produto da Grade", 2)
        THIS.CriarBotao(loc_oInf, "cmd_4c_BtnCompos", 200, "Carregar Compo\<si" + CHR(231) + CHR(227) + "o", ;
            "geral_configuracao_26.jpg", "Componentes", 2)
        THIS.CriarBotao(loc_oInf, "cmd_4c_BtnAltPrecos", 300, "Al\<tera" + CHR(231) + CHR(227) + "o de Pre" + CHR(231) + "os", ;
            "geral_calculadora_26.jpg", "Alterar Pre" + CHR(231) + "os", 2)
        THIS.CriarBotao(loc_oInf, "cmd_4c_BtnPBuscas", 400, "Proc\<ura de Produtos", ;
            "cadastro_procurar_26.jpg", "Procurar Produtos", 2)
        THIS.CriarBotao(loc_oInf, "cmd_4c_BtnPedido", 500, "Informar Pedido", ;
            "geral_documento_26.jpg", "Pedidos", 2)
        THIS.CriarBotao(loc_oInf, "cmd_4c_Btnsubcp", 600, "\<Substituir Composi" + CHR(231) + CHR(227) + "o", ;
            "geral_subnivel_26.jpg", "Componentes", 2)
        THIS.CriarBotao(loc_oInf, "cmd_4c_BtnDet", 600, "Detalhes", ;
            "geral_marcar_26.jpg", "Selecionar Detalhes" + loc_cDicaOp, 2)
        THIS.CriarBotao(loc_oInf, "cmd_4c_BtnOptFin", 700, "Finalidade", ;
            "geral_marcar_26.jpg", "Selecionar Finalidade" + loc_cDicaOp, 2)
        THIS.CriarBotao(loc_oInf, "cmd_4c_BtnDesc", 700, "Descontos", ;
            "geral_marcar_26.jpg", "Selecionar Finalidade" + loc_cDicaOp, 2)
        THIS.CriarBotao(loc_oInf, "cmd_4c_BtnLocDes", 800, "Local. Destino", ;
            "geral_sel_pasta_26.jpg", "Selecionar Localiza" + CHR(231) + CHR(227) + ;
            "o de Destino do Produto", 2)
        THIS.CriarBotao(loc_oInf, "cmd_4c_BtnLocOri", 900, "Local. Origem", ;
            "geral_sel_pasta_26.jpg", "Selecionar Localiza" + CHR(231) + CHR(227) + ;
            "o de Origem do Produto", 2)

        *-- Retornar (CommandGroup OK do legado: Left=969, Top=-2, 85x85)
        THIS.AddObject("cmg_4c_Retornar", "CommandGroup")
        WITH THIS.cmg_4c_Retornar
            .ButtonCount  = 1
            .BackStyle    = 0
            .BorderStyle  = 0
            .AutoSize     = .T.
            .Top          = -2
            .Left         = 969
            .Height       = 85
            .Width        = 85
            .Themes       = .F.
        ENDWITH
        WITH THIS.cmg_4c_Retornar.Buttons(1)
            .Top           = 5
            .Left          = 5
            .Height        = 75
            .Width         = 75
            .FontBold      = .T.
            .FontItalic    = .T.
            .FontName      = "Comic Sans MS"
            .FontSize      = 8
            .WordWrap      = .T.
            .Caption       = "Retornar"
            .Cancel        = .T.
            .MousePointer  = 15
            .ToolTipText   = "[Esc] Voltar Para a Tela Principal da Opera" + CHR(231) + CHR(227) + "o"
            .SpecialEffect = 0
            .ForeColor     = RGB(90,90,90)
            .BackColor     = RGB(255,255,255)
            .Themes        = .F.
            .Picture       = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoes - Visibilidade/habilitacao por configuracao (legado: Init,
    * ajustaobjs e montagem da tela) + reposicao dos botoes da barra superior.
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoes()
        LOCAL loc_cModo, loc_lEdita, loc_cDopes, loc_cNum, loc_oSup, loc_oInf
        LOCAL loc_nConfes, loc_nNFiscais, loc_nInfoIpis, loc_nItAutos, loc_nTabDescs
        LOCAL loc_nCadProds, loc_nMovLocs, loc_nOpers, loc_lLocal, loc_lLocalO
        LOCAL loc_lVis, loc_nLeft, loc_nInc, loc_i, loc_cBtn, loc_oBtn, loc_cOrdem
        LOCAL loc_aOrdem[1], loc_nQtd, loc_lAcessoCarga, loc_lTemFtc, loc_nAreaAnt

        loc_oSup  = THIS.cnt_4c_BotoesAcao
        loc_oInf  = THIS.cnt_4c_Botoes
        loc_cModo = THIS.this_cModoAtual
        loc_lEdita = INLIST(loc_cModo, "INSERIR", "ALTERAR")

        loc_nConfes    = THIS.LerConfig("crSigCdOpe", "Confes", 0)
        loc_nNFiscais  = THIS.LerConfig("crSigCdOpe", "NFiscals", 0)
        loc_nInfoIpis  = THIS.LerConfig("crSigCdOpe", "InfoIpis", 0)
        loc_nItAutos   = THIS.LerConfig("crSigCdOpe", "ItAutos", 0)
        loc_nTabDescs  = THIS.LerConfig("crSigCdOpe", "TabDescs", 0)
        loc_nCadProds  = THIS.LerConfig("crSigCdOpe", "CadProds", 0)
        loc_nMovLocs   = THIS.LerConfig("crSigOpCdc", "MovLocs", 0)
        loc_nOpers     = THIS.LerConfig("crSigCdOpe", "Opers", 0)
        loc_cDopes     = PADL(ALLTRIM(STR(THIS.LerConfig("crSigCdOpe", "nDopes", 0))), 8, "0")

        *-- Localizacao: origem/destino conforme MovLocs e tipo da operacao
        loc_lLocal  = INLIST(loc_nMovLocs, 1) OR ;
            (INLIST(loc_nMovLocs, 3) AND INLIST(loc_nOpers, 1, 3))
        loc_lLocalO = INLIST(loc_nMovLocs, 3) AND INLIST(loc_nOpers, 2, 3)
        loc_oInf.cmd_4c_BtnLocOri.Visible = loc_lLocalO
        loc_oInf.cmd_4c_BtnLocDes.Visible = loc_lLocal

        *-- Carregar cadastro / importar XML (acesso CARREGACAD)
        loc_lAcessoCarga = fChecaAcesso(loc_cDopes, "CARREGACAD")
        loc_oSup.cmd_4c_Btncarregar.Visible = loc_lAcessoCarga
        loc_oSup.cmd_4c_CmdXml.Visible      = loc_lAcessoCarga

        *-- Detalhes: so quando existe fator de composicao para a operacao
        loc_lTemFtc = .F.
        IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0 AND ;
                USED("TprMvCab") AND TYPE("TprMvCab.Dopes") = "C"
            loc_nAreaAnt = SELECT()
            IF SQLEXEC(gnConnHandle, ;
                    "SELECT TOP 1 cgrus FROM SigCdFtc WHERE cgrus = " + ;
                    EscaparSQL(TprMvCab.Dopes), "cursor_4c_FtcTemp") >= 0
                IF USED("cursor_4c_FtcTemp")
                    loc_lTemFtc = (RECCOUNT("cursor_4c_FtcTemp") > 0)
                    USE IN cursor_4c_FtcTemp
                ENDIF
            ENDIF
            IF loc_nAreaAnt > 0
                SELECT (loc_nAreaAnt)
            ENDIF
        ENDIF
        loc_oInf.cmd_4c_BtnDet.Visible = loc_lTemFtc

        *-- Finalidade (ConfigGers posicao 209 = 1 ou 3) e Descontos
        loc_oInf.cmd_4c_BtnOptFin.Visible = ;
            INLIST(INT(VAL(SUBSTR(THIS.LerConfig("crSigOpCdd", "ConfigGers", ""), 209, 1))), 1, 3)
        IF loc_oInf.cmd_4c_BtnOptFin.Visible AND ;
                !EMPTY(THIS.LerConfig("crSigOpCdi", "MascFin", ""))
            loc_oInf.cmd_4c_BtnOptFin.Caption = ALLTRIM(THIS.LerConfig("crSigOpCdi", "MascFin", ""))
        ENDIF
        loc_oInf.cmd_4c_BtnDesc.Visible = INLIST(loc_nTabDescs, 7, 8)
        loc_oInf.cmd_4c_BtnDesc.Enabled = INLIST(loc_nTabDescs, 7, 8)

        *-- Pedido, total, exclusao, precos, composicao, busca, cadastro
        loc_oInf.cmd_4c_BtnPedido.Visible = (THIS.LerConfig("crSigOpCdc", "GerOpes", 0) = 2)
        loc_oSup.cmd_4c_BtnTotItens.Visible = (loc_nConfes <> 1)
        loc_oSup.cmd_4c_BtnTotItens.Enabled = (loc_nConfes <> 1)

        loc_oInf.cmd_4c_BtnPApaga.Enabled = (loc_nConfes # 1) AND loc_lEdita AND ;
            fChecaAcesso(loc_cDopes, "CANCITEM")

        IF fChecaAcesso(loc_cDopes, "ALTPRECO") AND loc_lEdita
            loc_oInf.cmd_4c_BtnAltPrecos.Enabled = (THIS.LerConfig("crSigCdOpe", "Eprecos", 0) <> 1)
        ELSE
            loc_oInf.cmd_4c_BtnAltPrecos.Enabled = .F.
        ENDIF

        loc_oInf.cmd_4c_Btnsubcp.Enabled  = fChecaAcesso(loc_cDopes, "SUBCOMPO")
        loc_oInf.cmd_4c_BtnPBuscas.Enabled = loc_lEdita

        loc_lVis = INLIST(loc_nCadProds, 1, 3, 4, 5) AND fChecaAcesso("SigCdPro", "INSERIR") AND loc_lEdita
        loc_oInf.cmd_4c_BtnCadPro.Enabled = .F.
        IF loc_lVis AND USED("crTpmMvItn") AND !EOF("crTpmMvItn")
            loc_oInf.cmd_4c_BtnCadPro.Enabled = ;
                (EMPTY(crTpmMvItn.Cpros) AND loc_nCadProds = 1) OR ;
                (!EMPTY(crTpmMvItn.Cpros) AND loc_nCadProds = 3) OR ;
                INLIST(loc_nCadProds, 4, 5)
        ENDIF

        *-- Barra superior
        loc_oSup.cmd_4c_BtnCotacao.Visible = loc_lEdita AND ;
            (THIS.LerConfig("crSigCdOpe", "edcotas", 0) = 1) AND fChecaAcesso(loc_cDopes, "COTACAO")
        loc_oSup.chk_4c_BtnVerImps.Visible = INLIST(loc_nNFiscais, 1, 2)
        loc_oSup.cmd_4c_BtnAltImps.Visible = INLIST(loc_nNFiscais, 1, 2) AND INLIST(loc_nInfoIpis, 1, 3, 4)
        loc_oSup.cmd_4c_BtnAltImps.Enabled = fChecaAcesso(loc_cDopes, "ALTIMPOST") AND loc_lEdita
        loc_oSup.cmd_4c_BtnRecImps.Visible = INLIST(loc_nNFiscais, 1, 2) AND INLIST(loc_nInfoIpis, 1, 3, 4)
        loc_oSup.cmd_4c_BtnRecImps.Enabled = fChecaAcesso(loc_cDopes, "ALTIMPOST") AND loc_lEdita
        loc_oSup.cmd_4c_Btndevolu.Visible  = (THIS.LerConfig("crSigOpCdc", "nchkcers", 0) = 1) AND loc_lEdita
        loc_oSup.cmd_4c_BtnIteSub.Visible  = !INLIST(loc_nItAutos, 1, 3, 4, 5, 8, 9, 10, 11) OR ;
            INLIST(INT(VAL(SUBSTR(THIS.LerConfig("crSigOpCdi", "lbltxidCs", ""), 25, 1))), 1, 3)
        loc_oSup.cmd_4c_BtnIteSub.Enabled  = fChecaAcesso(loc_cDopes, "ITEMSUBNIV")

        *-- Retorna Bonus: so com conta de destino e opcao chkOpnCsh = 1
        loc_oSup.cmd_4c_BtnRetCash.Visible = .F.
        IF USED("TprMvCab") AND TYPE("TprMvCab.Contads") = "C" AND !EMPTY(TprMvCab.Contads)
            IF THIS.LerConfig("crSigOpCdi", "chkOpnCsh", 0) = 1
                loc_oSup.cmd_4c_BtnRetCash.Visible = .T.
            ENDIF
        ENDIF

        *-- Reposicao: botoes visiveis da esquerda para a direita (largura + 3)
        loc_nInc  = loc_oSup.cmd_4c_BtnTotItens.Width + 3
        loc_nLeft = loc_oSup.cmd_4c_BtnTotItens.Left
        loc_cOrdem = "cmd_4c_BtnTotItens|cmd_4c_BtnCotacao|cmd_4c_BtnAltImps|" + ;
            "chk_4c_BtnVerImps|cmd_4c_BtnRecImps|cmd_4c_Btndevolu|cmd_4c_BtnIteSub"
        loc_nQtd = ALINES(loc_aOrdem, STRTRAN(loc_cOrdem, "|", CHR(13)))

        FOR loc_i = 1 TO loc_nQtd
            loc_cBtn = loc_aOrdem[loc_i]
            loc_oBtn = EVALUATE("loc_oSup." + loc_cBtn)
            IF loc_oBtn.Visible
                loc_oBtn.Left = loc_nLeft
                loc_nLeft = loc_nLeft + loc_nInc
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDados - Funil de carga das grades do dialogo
    * Os itens vivem em crTpmMvItn, cursor do form pai (DataSession do pai).
    * Chamado no Init e por quem repopula crTpmMvItn (importacao de XML/TXT,
    * desmembramento, exclusao de item) - as grades so repintam por aqui.
    *   1. Rele o modo (Op_Escolha) e religa a grade certa (AjustarGrades)
    *   2. Posiciona no 1o item e repinta a grade visivel (regra #21)
    *   3. Aba Precificacao: so habilitada com ConPrecs = 1 e produto na linha;
    *      senao fica desabilitada e a aba ativa volta a "Dados do Produto"
    *      (legado: fwGrade.AfterRowColChange, bloco crSigCdOpe.ConPrecs)
    * Retorna .T. quando crTpmMvItn existe e as grades foram ligadas.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDados()
        LOCAL loc_lOk, loc_lPrecos, loc_oGrade, loc_oErro

        loc_lOk = .F.

        TRY
            THIS.DefinirModoOperacao()
            THIS.AjustarGrades()
            THIS.VincularCampos()

            loc_lOk = USED("crTpmMvItn")

            IF loc_lOk
                GO TOP IN crTpmMvItn
                *-- Legado: Caption = Emps + Dopes + MascNum + " - Itens"
                IF USED("TprMvCab")
                    THIS.Caption = ALLTRIM(NVL(TprMvCab.Emps, "")) + " " + ALLTRIM(NVL(TprMvCab.Dopes, "")) + " " + ;
                        IIF(TYPE("TprMvCab.MascNum") = "C", ALLTRIM(NVL(TprMvCab.MascNum, "")), ALLTRIM(STR(NVL(TprMvCab.Numes, 0)))) + " - Itens"
                    THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                    THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                ENDIF

                *-- Legado: em ALTERAR/INSERIR (ou SubnObrigs = 3) mInsereLinha abre uma linha nova
                IF INLIST(THIS.this_cModoAtual, "ALTERAR", "INSERIR") OR THIS.LerConfig("crSigCdOpe", "SubnObrigs", 0) = 3
                    THIS.InserirLinhaNova()
                ENDIF

                loc_oGrade = IIF(THIS.grd_4c_Itens.Visible, ;
                    THIS.grd_4c_Itens, THIS.grd_4c_ItensR)
                loc_oGrade.Refresh()
            ENDIF

            *-- Precificacao: lpItem nasce vazio (Init legado: Where 0=1) e eh
            *-- preenchido por item ao trocar de linha na grade
            *-- IFs aninhados: crTpmMvItn so eh lido com o cursor aberto e fora de EOF
            loc_lPrecos = .F.
            IF loc_lOk
                IF !EOF("crTpmMvItn") AND THIS.LerConfig("crSigCdOpe", "ConPrecs", 0) = 1
                    loc_lPrecos = !EMPTY(crTpmMvItn.Cpros)
                ENDIF
            ENDIF

            *-- Campos de exibicao da linha corrente (aba Produto/Fiscal)
            THIS.AtualizarDadosLinha(0)

            THIS.pgf_4c_1.Page4.Enabled = loc_lPrecos

            IF USED("lpItem")
                GO TOP IN lpItem
                THIS.pgf_4c_1.Page4.grd_4c_Precos.Refresh()
            ENDIF

            THIS.AlternarPagina("pgProds")
        CATCH TO loc_oErro
            loc_lOk = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em CarregarDados")
        ENDTRY

        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - Troca a aba do pgf_4c_1 pelo NOME da pagina do legado
    * ActivePage eh o PageOrder (regra #31), nao o indice da Page:
    *   pgProds  -> Page2 (PageOrder 1)   pgContas -> Page1 (PageOrder 2)
    *   pgFiscs  -> Page3 (PageOrder 3)   pgPrecos -> Page4 (PageOrder 4)
    * Legado: ThisForm.pgfPagina.ActivePage = ThisForm.pgfPagina.<pg>.PageOrder
    * Pagina desabilitada (Precificacao sem ConPrecs) nao eh ativada.
    * Aceita tambem o PageOrder numerico.
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_xPagina)
        LOCAL loc_oPage, loc_nOrdem

        loc_oPage = .NULL.

        IF VARTYPE(par_xPagina) = "N"
            loc_nOrdem = par_xPagina
            DO CASE
                CASE loc_nOrdem = THIS.pgf_4c_1.Page1.PageOrder
                    loc_oPage = THIS.pgf_4c_1.Page1
                CASE loc_nOrdem = THIS.pgf_4c_1.Page2.PageOrder
                    loc_oPage = THIS.pgf_4c_1.Page2
                CASE loc_nOrdem = THIS.pgf_4c_1.Page3.PageOrder
                    loc_oPage = THIS.pgf_4c_1.Page3
                CASE loc_nOrdem = THIS.pgf_4c_1.Page4.PageOrder
                    loc_oPage = THIS.pgf_4c_1.Page4
            ENDCASE
        ELSE
            DO CASE
                CASE UPPER(ALLTRIM(par_xPagina)) == "PGCONTAS"
                    loc_oPage = THIS.pgf_4c_1.Page1
                CASE UPPER(ALLTRIM(par_xPagina)) == "PGPRODS"
                    loc_oPage = THIS.pgf_4c_1.Page2
                CASE UPPER(ALLTRIM(par_xPagina)) == "PGFISCS"
                    loc_oPage = THIS.pgf_4c_1.Page3
                CASE UPPER(ALLTRIM(par_xPagina)) == "PGPRECOS"
                    loc_oPage = THIS.pgf_4c_1.Page4
            ENDCASE
        ENDIF

        IF VARTYPE(loc_oPage) = "O"
            IF loc_oPage.Enabled
                THIS.pgf_4c_1.ActivePage = loc_oPage.PageOrder
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * FASE 7/8 - EVENTOS PRINCIPAIS DOS BOTOES
    * Este dialogo nao eh um CRUD: os botoes do SCX sao as acoes sobre os itens
    * (Click/Valid dos botoes do legado). Todos os handlers sao PUBLIC (BINDEVENT).
    * Metodos da ficha de movimentacao (pai) que o legado chamava
    * (Calc_ValIte, Atuatot, CalcImposto, OpenCash) sao chamados por ChamarPai,
    * que so executa o que o pai realmente possui.
    *==========================================================================

    *--------------------------------------------------------------------------
    * RegistrarEventosBotoes - liga o Click de cada botao ao handler
    *--------------------------------------------------------------------------
    PROCEDURE RegistrarEventosBotoes()
        LOCAL loc_oSup, loc_oInf

        loc_oSup = THIS.cnt_4c_BotoesAcao
        loc_oInf = THIS.cnt_4c_Botoes

        *-- Nomes que os dialogos filhos esperam encontrar neste form
        THIS.fwgrade  = THIS.grd_4c_Itens
        THIS.fwgradeR = THIS.grd_4c_ItensR

        *-- Barra superior
        BINDEVENT(loc_oSup.cmd_4c_BtnRetCash, "Click", THIS, "BtnRetCashClick")
        BINDEVENT(loc_oSup.cmd_4c_Btndevolu, "Click", THIS, "BtnDevoluClick")
        BINDEVENT(loc_oSup.cmd_4c_BtnRecImps, "Click", THIS, "BtnRecImpsClick")
        BINDEVENT(loc_oSup.cmd_4c_BtnAltImps, "Click", THIS, "BtnAltImpsClick")
        BINDEVENT(loc_oSup.chk_4c_BtnVerImps, "Click", THIS, "BtnVerImpsClick")
        BINDEVENT(loc_oSup.cmd_4c_BtnCotacao, "Click", THIS, "BtnCotacaoClick")
        BINDEVENT(loc_oSup.cmd_4c_BtnTotItens, "Click", THIS, "BtnTotItensClick")
        BINDEVENT(loc_oSup.cmd_4c_BtnIteSub, "Click", THIS, "BtnIteSubClick")

        *-- Barra inferior
        BINDEVENT(loc_oInf.cmd_4c_BtnPApaga, "Click", THIS, "BtnPApagaClick")
        BINDEVENT(loc_oInf.cmd_4c_BtnAltPrecos, "Click", THIS, "BtnAltPrecosClick")
        BINDEVENT(loc_oInf.cmd_4c_BtnPBuscas, "Click", THIS, "BtnPBuscasClick")
        BINDEVENT(loc_oInf.cmd_4c_BtnPedido, "Click", THIS, "BtnPedidoClick")
        BINDEVENT(loc_oInf.cmd_4c_BtnDet, "Click", THIS, "BtnDetClick")
        BINDEVENT(loc_oInf.cmd_4c_BtnOptFin, "Click", THIS, "BtnOptFinClick")
        BINDEVENT(loc_oInf.cmd_4c_BtnLocDes, "Click", THIS, "BtnLocDesClick")
        BINDEVENT(loc_oInf.cmd_4c_BtnLocOri, "Click", THIS, "BtnLocOriClick")

        *-- Retornar (CommandGroup OK do legado, botao btnSair)
        BINDEVENT(THIS.cmg_4c_Retornar.Buttons(1), "Click", THIS, "BtnRetornarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * KeyPress do form (KeyPreview): F5 aciona a procura de produtos (legado:
    * SIGOPPRO.KeyPress, nKeyCode = -4 e btnPBuscas.Enabled)
    *--------------------------------------------------------------------------
    PROCEDURE KeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -4 AND THIS.cnt_4c_Botoes.cmd_4c_BtnPBuscas.Enabled
            NODEFAULT
            THIS.BtnPBuscasClick()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ChamarPai - chama metodo da ficha de movimentacao (ThisForm.ParentForm.X)
    * Devolve .T. quando o pai possui o metodo e ele foi executado; .F. quando o
    * pai nao tem o metodo (nada eh inventado no lugar).
    *--------------------------------------------------------------------------
    FUNCTION ChamarPai(par_cMetodo, par_u1, par_u2, par_u3, par_u4, par_u5, par_u6)
        LOCAL loc_lChamou, loc_nArgs, loc_nI, loc_cArgs, loc_xRet

        loc_lChamou = .F.

        IF VARTYPE(THIS.this_oParentForm) = "O"
            IF PEMSTATUS(THIS.this_oParentForm, par_cMetodo, 5)
                loc_nArgs = PCOUNT() - 1
                loc_cArgs = ""
                FOR loc_nI = 1 TO loc_nArgs
                    loc_cArgs = loc_cArgs + IIF(loc_nI > 1, ",", "") + "par_u" + TRANSFORM(loc_nI)
                ENDFOR
                loc_xRet = EVALUATE("THIS.this_oParentForm." + par_cMetodo + "(" + loc_cArgs + ")")
                loc_lChamou = .T.
            ENDIF
        ENDIF

        RETURN loc_lChamou
    ENDFUNC

    *--------------------------------------------------------------------------
    * AvisarPaiSemMetodo - a acao depende de metodo da ficha de movimentacao
    * que ainda nao foi migrado: avisa em vez de fingir que executou.
    *--------------------------------------------------------------------------
    PROCEDURE AvisarPaiSemMetodo(par_cMetodo)
        MsgAviso("A fun" + CHR(231) + CHR(227) + "o " + par_cMetodo + " da ficha de movimenta" + ;
            CHR(231) + CHR(227) + "o ainda n" + CHR(227) + "o est" + CHR(225) + ;
            " dispon" + CHR(237) + "vel nesta vers" + CHR(227) + "o.", "Aten" + CHR(231) + CHR(227) + "o")
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirFilha - abre dialogo modal filho (Do Form ... With ... do legado).
    * Show() fica FORA do TRY (regra #29). Devolve o form (ja fechado/oculto) para
    * quem precisa ler retorno, ou .NULL.; quem recebe solta com = .NULL.
    * Classe ausente ou Init recusado: avisa e devolve .NULL..
    *--------------------------------------------------------------------------
    FUNCTION AbrirFilha(par_cClasse, par_u1, par_u2, par_u3, par_u4, par_u5)
        LOCAL loc_oFilha, loc_oErro, loc_nArgs

        loc_oFilha = .NULL.
        loc_nArgs  = PCOUNT() - 1

        THIS.Op_escolha = THIS.this_cModoAtual

        GarantirClasse(par_cClasse)

        TRY
            DO CASE
                CASE loc_nArgs = 0
                    loc_oFilha = CREATEOBJECT(par_cClasse)
                CASE loc_nArgs = 1
                    loc_oFilha = CREATEOBJECT(par_cClasse, par_u1)
                CASE loc_nArgs = 2
                    loc_oFilha = CREATEOBJECT(par_cClasse, par_u1, par_u2)
                CASE loc_nArgs = 3
                    loc_oFilha = CREATEOBJECT(par_cClasse, par_u1, par_u2, par_u3)
                CASE loc_nArgs = 4
                    loc_oFilha = CREATEOBJECT(par_cClasse, par_u1, par_u2, par_u3, par_u4)
                OTHERWISE
                    loc_oFilha = CREATEOBJECT(par_cClasse, par_u1, par_u2, par_u3, par_u4, par_u5)
            ENDCASE
        CATCH TO loc_oErro
            loc_oFilha = .NULL.
            MsgAviso("N" + CHR(227) + "o foi poss" + CHR(237) + "vel abrir " + par_cClasse + "." + CHR(13) + ;
                loc_oErro.Message, "Aten" + CHR(231) + CHR(227) + "o")
        ENDTRY

        IF VARTYPE(loc_oFilha) = "O"
            loc_oFilha.Show()
        ELSE
            loc_oFilha = .NULL.
        ENDIF

        *-- O filho troca a DataSession no Init: voltar para a do pai
        IF THIS.this_nSessaoPai > 0
            SET DATASESSION TO (THIS.this_nSessaoPai)
        ENDIF

        *-- Filho (Formsigopped) pode ter mudado o modo
        IF !EMPTY(THIS.Op_escolha) AND THIS.Op_escolha != THIS.this_cModoAtual
            THIS.this_cModoAtual = THIS.Op_escolha
            THIS.this_oBusinessObject.this_cOpEscolha = THIS.Op_escolha
        ENDIF

        THIS.Enabled = .T.

        RETURN loc_oFilha
    ENDFUNC

    *--------------------------------------------------------------------------
    * Apoio: grade visivel, repintura, foco e contagem
    *--------------------------------------------------------------------------
    FUNCTION ObterGradeAtiva()
        LOCAL loc_oGrade

        loc_oGrade = THIS.grd_4c_ItensR
        IF THIS.grd_4c_Itens.Visible
            loc_oGrade = THIS.grd_4c_Itens
        ENDIF

        RETURN loc_oGrade
    ENDFUNC

    PROCEDURE RepintarGrade()
        LOCAL loc_oGrade

        loc_oGrade = THIS.ObterGradeAtiva()
        loc_oGrade.Refresh()
        THIS.Refresh()
    ENDPROC

    *-- Legado: fwGrade.Produto.SetFocus / fwGradeR.Produto.SetFocus (Column1 = PRODUTO)
    PROCEDURE FocarProduto(par_lSoGradeR)
        IF THIS.grd_4c_ItensR.Visible
            THIS.grd_4c_ItensR.Refresh()
            THIS.grd_4c_ItensR.Column1.SetFocus()
        ELSE
            IF !par_lSoGradeR
                THIS.grd_4c_Itens.Column1.SetFocus()
            ENDIF
        ENDIF
    ENDPROC

    *-- Count For !Empty(cpros) sem mover o ponteiro do cursor
    FUNCTION ContarComProduto(par_cAlias)
        LOCAL loc_nRec, loc_nQtd

        loc_nQtd = 0

        IF USED(par_cAlias)
            loc_nRec = RECNO(par_cAlias)
            SELECT (par_cAlias)
            COUNT FOR !EMPTY(cpros) TO loc_nQtd
            IF loc_nRec > 0 AND loc_nRec <= RECCOUNT(par_cAlias)
                GO loc_nRec IN (par_cAlias)
            ENDIF
        ENDIF

        RETURN loc_nQtd
    ENDFUNC

    *-- "Go Top In crSigMvNfi / Empty(crSigMvNfi.CFis)": CFOP da nota preenchido?
    FUNCTION CfopPreenchido()
        LOCAL loc_lOk

        loc_lOk = .F.

        IF USED("crSigMvNfi")
            GO TOP IN crSigMvNfi
            IF !EOF("crSigMvNfi") AND TYPE("crSigMvNfi.CFis") = "C"
                loc_lOk = !EMPTY(crSigMvNfi.CFis)
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDFUNC

    *-- Linha corrente com produto? (legado: Empty(crTpmMvItn.CPros))
    FUNCTION LinhaTemProduto()
        LOCAL loc_lOk

        loc_lOk = .F.

        IF USED("crTpmMvItn")
            IF !EOF("crTpmMvItn")
                loc_lOk = !EMPTY(crTpmMvItn.Cpros)
            ENDIF
        ENDIF

        RETURN loc_lOk
    ENDFUNC

    *--------------------------------------------------------------------------
    * Calc_valite - SIGOPPRO.calc_valite: o calculo do valor do item eh do pai
    * (ParentForm.Calc_ValIte); aqui ficam as condicoes que o legado decide.
    * Nome mantido: Formsigopped chama THIS.this_oFormPai.Calc_valite().
    *--------------------------------------------------------------------------
    PROCEDURE Calc_valite(par_cArqItem, par_cArqCab, par_lMantem)
        LOCAL loc_nPrecoPs, loc_lMantem, loc_oErro, loc_lPai

        TRY
            loc_lPai = (VARTYPE(THIS.this_oParentForm) = "O")
            IF loc_lPai
                loc_lPai = PEMSTATUS(THIS.this_oParentForm, "Calc_ValIte", 5)
            ENDIF

            IF USED("crTpmMvItn") AND !EOF("crTpmMvItn")
                REPLACE AltImpost WITH .F. IN crTpmMvItn

                loc_nPrecoPs = THIS.LerConfig("crSigCdOpe", "PrecoPs", 0)

                IF !loc_lPai
                    THIS.AvisarPaiSemMetodo("Calc_ValIte")
                ELSE
                    IF !EMPTY(crTpmMvItn.AbrevIs)
                        IF USED("CsPedidos")
                            =SEEK(crTpmMvItn.AbrevIs, "CsPedidos", "Abrevs")
                            IF USED("TprMvCab3")
                                =SEEK(CsPedidos.cNivels, "TprMvCab3", "Dopes")
                            ENDIF
                            THIS.ChamarPai("Calc_ValIte", .F., "TprMvCab3")
                        ELSE
                            IF loc_nPrecoPs <> 14
                                THIS.ChamarPai("Calc_ValIte", par_cArqItem, par_cArqCab, par_lMantem)
                            ENDIF
                        ENDIF
                    ELSE
                        IF loc_nPrecoPs <> 14
                            loc_lMantem = IIF(THIS.this_cModoAtual = "CONSULTAR", par_lMantem, .F.)
                            THIS.ChamarPai("Calc_ValIte", par_cArqItem, par_cArqCab, loc_lMantem)
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF

            THIS.grd_4c_Itens.Refresh()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Calc_valite")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * Barra superior
    *--------------------------------------------------------------------------

    *-- btnRetCash.Click: ParentForm.OpenCash(TprMvCab.Contads, .T., .F.)
    PROCEDURE BtnRetCashClick()
        LOCAL loc_nSel, loc_cConta, loc_oErro

        loc_nSel   = SELECT()
        loc_cConta = ""

        TRY
            IF INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR", "CONSULTAR")
                IF USED("TprMvCab")
                    IF TYPE("TprMvCab.Contads") = "C"
                        loc_cConta = TprMvCab.Contads
                    ENDIF
                ENDIF
                IF !THIS.ChamarPai("OpenCash", loc_cConta, .T., .F.)
                    THIS.AvisarPaiSemMetodo("OpenCash")
                ENDIF
            ENDIF

            IF loc_nSel > 0
                SELECT (loc_nSel)
            ENDIF
            THIS.RepintarGrade()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Retorna B" + CHR(244) + "nus")
        ENDTRY
    ENDPROC

    *-- btndevolu.Click: Do Form SigOpExi With ThisForm, DataSessionId
    PROCEDURE BtnDevoluClick()
        LOCAL loc_oFilha, loc_oErro

        TRY
            IF THIS.ContarComProduto("crTpmMvItn") > 0
                loc_oFilha = THIS.AbrirFilha("Formsigopexi", THIS)
                loc_oFilha = .NULL.
            ENDIF
            THIS.FocarProduto()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Devolu" + CHR(231) + CHR(227) + "o")
        ENDTRY
    ENDPROC

    *-- btnRecImps.Click: recalcula os impostos de todos os itens
    PROCEDURE BtnRecImpsClick()
        LOCAL loc_nItem, loc_oErro

        TRY
            IF THIS.grd_4c_ItensR.Visible
                THIS.FocarProduto(.T.)
            ELSE
                IF !THIS.CfopPreenchido()
                    MsgAviso("O CFOP da Nota Fiscal N" + CHR(227) + "o Est" + CHR(225) + " Preenchido!!!", ;
                        "Aten" + CHR(231) + CHR(227) + "o!!!")
                ELSE
                    SELECT crTpmMvItn
                    loc_nItem = crTpmMvItn.Citens
                    UPDATE crTpmMvItn SET AltImpost = .F.

                    IF !THIS.ChamarPai("Atuatot")
                        THIS.AvisarPaiSemMetodo("Atuatot")
                    ENDIF
                    IF INLIST(THIS.LerConfig("crSigCdOpe", "NFiscals", 0), 1, 2)
                        IF !THIS.ChamarPai("CalcImposto", .T.)
                            THIS.AvisarPaiSemMetodo("CalcImposto")
                        ENDIF
                    ENDIF

                    SELECT crTpmMvItn
                    LOCATE FOR Citens = loc_nItem
                    THIS.FocarProduto()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Recalcular Impostos")
        ENDTRY
    ENDPROC

    *-- btnAltImps.Click: aba Fiscal + recalculo do item + dialogo de impostos
    PROCEDURE BtnAltImpsClick()
        LOCAL loc_nItem, loc_lManterIcmsS, loc_oFilha, loc_oErro

        TRY
            IF THIS.LinhaTemProduto()
                IF !THIS.CfopPreenchido()
                    MsgAviso("O CFOP da Nota Fiscal N" + CHR(227) + "o Est" + CHR(225) + " Preenchido!!!", ;
                        "Aten" + CHR(231) + CHR(227) + "o!!!")
                ELSE
                    THIS.pgf_4c_1.Page3.Enabled = .T.
                    THIS.AlternarPagina("pgFiscs")
                    loc_nItem = crTpmMvItn.Citens

                    *-- Manter o ICMS substituicao sem recalcular
                    loc_lManterIcmsS = (crTpmMvItn.Bcicmss <> 0) OR (crTpmMvItn.Icmss <> 0)

                    IF !THIS.ChamarPai("Atuatot")
                        THIS.AvisarPaiSemMetodo("Atuatot")
                    ENDIF
                    IF INLIST(THIS.LerConfig("crSigCdOpe", "NFiscals", 0), 1, 2)
                        IF !THIS.ChamarPai("CalcImposto", .F., loc_nItem, .F., .F., loc_lManterIcmsS, loc_lManterIcmsS)
                            THIS.AvisarPaiSemMetodo("CalcImposto")
                        ENDIF
                    ENDIF

                    SELECT crTpmMvItn
                    LOCATE FOR Citens = loc_nItem

                    loc_oFilha = THIS.AbrirFilha("FormSigOpImp", THIS.this_oParentForm, THIS.this_nSessaoPai)
                    loc_oFilha = .NULL.
                    THIS.grd_4c_Itens.Refresh()
                ENDIF
            ENDIF
            THIS.FocarProduto()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Alterar Impostos")
        ENDTRY
    ENDPROC

    *-- btnVerImps.Click (CheckBox grafico): recalcula e posiciona no item
    PROCEDURE BtnVerImpsClick()
        LOCAL loc_nItem, loc_oErro

        TRY
            IF THIS.grd_4c_ItensR.Visible
                THIS.FocarProduto(.T.)
            ELSE
                IF !THIS.CfopPreenchido()
                    MsgAviso("CFOP n" + CHR(227) + "o preenchido!!!", "Aten" + CHR(231) + CHR(227) + "o")
                    THIS.cnt_4c_BotoesAcao.chk_4c_BtnVerImps.Value = 0
                ELSE
                    loc_nItem = crTpmMvItn.Citens
                    IF !THIS.ChamarPai("Atuatot")
                        THIS.AvisarPaiSemMetodo("Atuatot")
                    ENDIF
                    IF INLIST(THIS.LerConfig("crSigCdOpe", "NFiscals", 0), 1, 2)
                        IF !THIS.ChamarPai("CalcImposto", .T.)
                            THIS.AvisarPaiSemMetodo("CalcImposto")
                        ENDIF
                    ENDIF
                    SELECT crTpmMvItn
                    LOCATE FOR Citens = loc_nItem
                    THIS.FocarProduto()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Visualizar Impostos")
        ENDTRY
    ENDPROC

    *-- btnCotacao.Click: edita as cotacoes e recalcula todos os itens
    PROCEDURE BtnCotacaoClick()
        LOCAL loc_oFilha, loc_dData, loc_nRec, loc_lPai, loc_oErro

        TRY
            loc_dData = DATE()
            IF USED("TprMvCab")
                IF TYPE("TprMvCab.Datas") $ "DT"
                    loc_dData = TprMvCab.Datas
                ENDIF
            ENDIF

            loc_oFilha = THIS.AbrirFilha("FormSigOpCot", THIS.this_oParentForm, loc_dData)
            loc_oFilha = .NULL.

            loc_lPai = (VARTYPE(THIS.this_oParentForm) = "O")
            IF loc_lPai
                loc_lPai = PEMSTATUS(THIS.this_oParentForm, "Calc_ValIte", 5)
            ENDIF

            IF !loc_lPai
                THIS.AvisarPaiSemMetodo("Calc_ValIte")
            ELSE
                SELECT crTpmMvItn
                loc_nRec = RECNO("crTpmMvItn")
                SET ORDER TO

                SCAN
                    IF !EMPTY(crTpmMvItn.Cpros)
                        IF SQLEXEC(gnConnHandle, "SELECT * FROM SigCdPro WHERE CPros = " + ;
                                EscaparSQL(crTpmMvItn.Cpros), "crTmpPro") > 0
                            REPLACE AltImpost WITH .F. IN crTpmMvItn
                            THIS.Calc_valite()
                        ENDIF
                    ENDIF
                ENDSCAN

                IF loc_nRec > 0 AND loc_nRec <= RECCOUNT("crTpmMvItn")
                    GO loc_nRec IN crTpmMvItn
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em C" + CHR(226) + "mbio de Produtos")
        ENDTRY
    ENDPROC

    *-- btnTotItens.Click: Do Form SigOpTot With ThisForm, DataSessionId
    PROCEDURE BtnTotItensClick()
        LOCAL loc_oFilha, loc_oErro

        TRY
            THIS.Enabled = .F.
            loc_oFilha = THIS.AbrirFilha("Formsigoptot", THIS, THIS.this_nSessaoPai)
            loc_oFilha = .NULL.
        CATCH TO loc_oErro
            THIS.Enabled = .T.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Total de Produtos")
        ENDTRY
    ENDPROC

    *-- btnIteSub.Click: Do Form SigOpPei (itens do subnivel, cursor xBaixa)
    PROCEDURE BtnIteSubClick()
        LOCAL loc_oFilha, loc_oErro

        TRY
            IF THIS.ContarComProduto("xBaixa") > 0
                loc_oFilha = THIS.AbrirFilha("Formsigoppei", THIS, THIS.this_nSessaoPai)
                loc_oFilha = .NULL.
            ENDIF
            THIS.FocarProduto()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Itens Subn" + CHR(237) + "vel")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * Barra inferior
    *--------------------------------------------------------------------------

    *-- btnAltPrecos.Click: libera a coluna Valor da grade para edicao
    PROCEDURE BtnAltPrecosClick()
        LOCAL loc_cRetorno, loc_oErro

        TRY
            IF THIS.LinhaTemProduto()
                loc_cRetorno = "*" + ALLTRIM(TRANSFORM(NVL(gc_4c_UsuarioLogado, "")))
                THIS.this_lAutPreco = (LEFT(loc_cRetorno, 1) = "*")
                IF THIS.this_lAutPreco
                    IF VARTYPE(THIS.this_oParentForm) = "O"
                        IF PEMSTATUS(THIS.this_oParentForm, "usulibs", 5)
                            THIS.this_oParentForm.usulibs = RIGHT(loc_cRetorno, 10)
                        ENDIF
                    ENDIF
                    THIS.grd_4c_Itens.SetFocus()
                    THIS.grd_4c_Itens.Column6.SetFocus()
                ENDIF
            ELSE
                MsgAviso("Selecione um Produto para Ter o Pre" + CHR(231) + "o Alterado.", "Aten" + CHR(231) + CHR(227) + "o")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Altera" + CHR(231) + CHR(227) + "o de Pre" + CHR(231) + "os")
        ENDTRY
    ENDPROC

    *-- btnPBuscas.Click: procura de produtos (so com a linha sem produto)
    PROCEDURE BtnPBuscasClick()
        LOCAL loc_oBus, loc_cProduto, loc_oErro

        TRY
            IF !THIS.LinhaTemProduto()
                loc_cProduto = SPACE(14)

                loc_oBus = THIS.AbrirFilha("Formsigopbus", .F., ;
                    THIS.LerConfig("crSigCdOpe", "ItSituas", 0), .F., .F., ;
                    THIS.LerConfig("crSigOpCdi", "VizSituas", 0))
                IF VARTYPE(loc_oBus) = "O"
                    IF PEMSTATUS(loc_oBus, "ObterProduto", 5)
                        loc_cProduto = loc_oBus.ObterProduto()
                    ENDIF
                ENDIF
                loc_oBus = .NULL.

                IF VARTYPE(loc_cProduto) != "C"
                    loc_cProduto = SPACE(14)
                ENDIF

                THIS.grd_4c_Itens.Column1.Text1.Value = loc_cProduto
                THIS.this_cBuscaProduto = loc_cProduto
                THIS.grd_4c_Itens.Refresh()
            ELSE
                MsgInfo("O c" + CHR(243) + "digo do Produto tem que estar vazio para acionar procura!!!", ;
                    "Aten" + CHR(231) + CHR(227) + "o")
            ENDIF
            THIS.grd_4c_Itens.Column1.SetFocus()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Procura de Produtos")
        ENDTRY
    ENDPROC

    *-- btnPedido.Click: Do Form SigOpPed With ThisForm, DataSessionId
    PROCEDURE BtnPedidoClick()
        LOCAL loc_oFilha, loc_oErro

        TRY
            IF !THIS.LinhaTemProduto()
                MsgAviso(CHR(201) + " Necess" + CHR(225) + "rio Posicionar no Produto para Localizar!!!", "Aviso")
            ELSE
                THIS.Enabled = .F.
                loc_oFilha = THIS.AbrirFilha("Formsigopped", THIS, THIS.this_nSessaoPai)
                loc_oFilha = .NULL.
            ENDIF
        CATCH TO loc_oErro
            THIS.Enabled = .T.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Informar Pedido")
        ENDTRY
    ENDPROC

    *-- BtnDet (Valid no legado): detalhes da operacao para o produto
    PROCEDURE BtnDetClick()
        LOCAL loc_oFilha, loc_cDopes, loc_cEdn, loc_oErro

        TRY
            IF !THIS.LinhaTemProduto()
                MsgInfo("Selecione Um Produto Na Grade!!!", "Aten" + CHR(231) + CHR(227) + "o!!!")
            ELSE
                loc_cDopes = ""
                loc_cEdn   = ""
                IF USED("TprMvCab")
                    loc_cDopes = TprMvCab.Dopes
                    loc_cEdn   = TprMvCab.EmpDopNums
                ENDIF
                loc_oFilha = THIS.AbrirFilha("FormSigOpDet", THIS.this_cModoAtual, loc_cDopes, ;
                    crTpmMvItn.Cpros, loc_cEdn)
                loc_oFilha = .NULL.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Detalhes")
        ENDTRY
    ENDPROC

    *-- btnOptFin (Valid no legado): finalidade da operacao no item (SigOpIns, tipo ITN)
    PROCEDURE BtnOptFinClick()
        LOCAL loc_oFilha, loc_cEdn, loc_oErro

        TRY
            IF !THIS.LinhaTemProduto()
                MsgInfo("Selecione Um Produto Na Grade!!!", "Aten" + CHR(231) + CHR(227) + "o!!!")
            ELSE
                loc_cEdn = ""
                IF USED("TprMvCab")
                    loc_cEdn = TprMvCab.EmpDopNums
                ENDIF
                loc_oFilha = THIS.AbrirFilha("FormSIGOPins", "", "ITN", ;
                    THIS.LerConfig("crSigOpCdi", "MascFin", ""), loc_cEdn)
                loc_oFilha = .NULL.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Finalidade")
        ENDTRY
    ENDPROC

    *-- btnLocDes / btnLocOri (Valid no legado): localizacao do produto
    PROCEDURE BtnLocDesClick()
        THIS.AbrirLocalizacao("DESTINO")
    ENDPROC

    PROCEDURE BtnLocOriClick()
        THIS.AbrirLocalizacao("ORIGEM")
    ENDPROC

    PROCEDURE AbrirLocalizacao(par_cOrigem)
        LOCAL loc_oFilha, loc_cClasse, loc_oErro

        TRY
            IF !THIS.LinhaTemProduto()
                MsgAviso(CHR(201) + " Necess" + CHR(225) + "rio Posicionar no Produto para Localizar!!!", "Aviso")
            ELSE
                loc_cClasse = IIF(THIS.LerConfig("crSigOpCdd", "TpLocals", 0) <> 2, "FormSigOpLcl", "FormSigOpLcZ")
                loc_oFilha = THIS.AbrirFilha(loc_cClasse, .NULL., THIS.this_cModoAtual, par_cOrigem)
                loc_oFilha = .NULL.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Localiza" + CHR(231) + CHR(227) + "o")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * Exclusao de item (btnPApaga) e seus apoios: IncluiDel, ApaIte,
    * DeletarItem, ExcluirPro - transcritos do legado
    *--------------------------------------------------------------------------

    *-- Delete For <campo> = <valor> em cursor opcional (so se existir)
    PROCEDURE ExcluirDoCursor(par_cAlias, par_cCampo, par_nValor)
        IF USED(par_cAlias)
            IF TYPE(par_cAlias + "." + par_cCampo) != "U"
                SELECT (par_cAlias)
                DELETE FOR &par_cCampo. = par_nValor
            ENDIF
        ENDIF
    ENDPROC

    *-- apaite: limpa a linha do produto (ultimo item em branco)
    PROCEDURE ApaIte()
        SELECT crTpmMvItn
        REPLACE crTpmMvItn.Dpros WITH "", ;
                crTpmMvItn.Obs WITH "", ;
                crTpmMvItn.Codbarras WITH 0, ;
                crTpmMvItn.Utilizas WITH 0, ;
                crTpmMvItn.Numeronota WITH "", ;
                crTpmMvItn.Notas WITH ""

        THIS.ExcluirDoCursor("crTpmMvIts", "CItens", crTpmMvItn.Citens)

        SELECT crTpmMvItn
        WITH THIS.pgf_4c_1.Page2
            .txt_4c_Barras.Value = 0
            .txt_4c_PVens.Value  = 0
            .txt_4c_Peso.Value   = 0
            .txt_4c_DPros.Refresh()
            .txt_4c_Docs.Refresh()
            .obj_4c_GetObs.Refresh()
        ENDWITH

        *-- Colunas da grade acompanham o cursor (ControlSource)
        REPLACE crTpmMvItn.Cpros WITH "", ;
                crTpmMvItn.Opers WITH IIF(THIS.LerConfig("crSigCdOpe", "Opers", 0) = 1, "E", "S"), ;
                crTpmMvItn.Qtds WITH 0, ;
                crTpmMvItn.Pesos WITH 0, ;
                crTpmMvItn.Compris WITH 0, ;
                crTpmMvItn.Fators WITH 0, ;
                crTpmMvItn.Tpesos WITH 0, ;
                crTpmMvItn.Units WITH 0, ;
                crTpmMvItn.Moedas WITH "", ;
                crTpmMvItn.Totas WITH 0

        THIS.grd_4c_Itens.Refresh()
    ENDPROC

    *-- incluidel: registra o item excluido para impressao/CF (PAF-ECF, docs 3 e 4)
    PROCEDURE IncluiDel()
        LOCAL loc_cEdn, loc_nArea, loc_lPaf

        loc_nArea = SELECT()
        loc_lPaf  = .F.

        IF USED("CrSigCdPaf") AND USED("crsigexmvi") AND TYPE("CrSigCdPaf.Docs") = "C" AND ;
                FILE("fcriptografar.prg")
            loc_lPaf = INLIST(VAL(fCriptografar(CrSigCdPaf.Docs)), 3, 4)
        ENDIF

        IF loc_lPaf
            loc_cEdn = PADR(crTpmMvItn.Emps, 3) + PADR(crTpmMvItn.Dopes, 20) + STR(crTpmMvItn.Numes, 6)
            SELECT * FROM crsigexmvi WHERE cpros = crTpmMvItn.Cpros AND empdopnums = loc_cEdn INTO CURSOR curaux
            IF EOF("curaux")
                INSERT INTO crsigexmvi (empdopnums, Cpros, Dpros, Qtds, Units, totas, cidchaves) ;
                    VALUES (loc_cEdn, crTpmMvItn.Cpros, crTpmMvItn.Dpros, crTpmMvItn.Qtds, ;
                    crTpmMvItn.Units, crTpmMvItn.Totas, fUniqueIds())
            ENDIF
            IF USED("curaux")
                USE IN curaux
            ENDIF
        ENDIF

        IF loc_nArea > 0
            SELECT (loc_nArea)
        ELSE
            SELECT crTpmMvItn
        ENDIF
    ENDPROC

    *-- excluirpro: exclui o cadastro do produto e suas tabelas filhas
    FUNCTION ExcluirPro(par_cPro)
        LOCAL loc_lOk, loc_nI, loc_aTab[9, 2], loc_cSQL

        loc_lOk = .T.

        loc_aTab[1, 1] = "SigCdPro"
        loc_aTab[1, 2] = "CPros"
        loc_aTab[2, 1] = "SigPrMdl"
        loc_aTab[2, 2] = "CPros"
        loc_aTab[3, 1] = "SigCdPrf"
        loc_aTab[3, 2] = "Produtos"
        loc_aTab[4, 1] = "SigPrCpo"
        loc_aTab[4, 2] = "CPros"
        loc_aTab[5, 1] = "SigPrPmi"
        loc_aTab[5, 2] = "CPros"
        loc_aTab[6, 1] = "SigPrCrr"
        loc_aTab[6, 2] = "CPros"
        loc_aTab[7, 1] = "SigCdPft"
        loc_aTab[7, 2] = "CPros"
        loc_aTab[8, 1] = "SigPrPrr"
        loc_aTab[8, 2] = "CPros"
        loc_aTab[9, 1] = "SigPrVlm"
        loc_aTab[9, 2] = "CPros"

        FOR loc_nI = 1 TO 9
            IF loc_lOk
                loc_cSQL = "DELETE FROM " + loc_aTab[loc_nI, 1] + " WHERE " + loc_aTab[loc_nI, 2] + ;
                    " = " + EscaparSQL(par_cPro)
                IF SQLEXEC(gnConnHandle, loc_cSQL) < 1
                    MsgErro("Favor Reinicializar o Processo!!!" + CHR(13) + CapturarErroSQL(), ;
                        "Falha na Conex" + CHR(227) + "o (msv_excluir - " + TRANSFORM(loc_nI) + ")")
                    loc_lOk = .F.
                ENDIF
            ENDIF
        ENDFOR

        RETURN loc_lOk
    ENDFUNC

    *-- deletaritem: remove a linha corrente e tudo que depende dela
    PROCEDURE DeletarItem(par_lTop)
        LOCAL loc_nItem, loc_cPro, loc_nQtde, loc_lCarregaItens, loc_lChecaQtde, loc_lChecaOper
        LOCAL loc_nReg, loc_lDel, loc_lSubNiv, loc_cEmpDopNums, loc_nTotal

        IF crTpmMvItn.Blqalts
            MsgAviso("C" + CHR(243) + "digo do Produto n" + CHR(227) + "o pode ser Alterado" + ;
                crTpmMvItn.Cpros, "Opera" + CHR(231) + CHR(227) + "o com Baixa Parcial")
        ELSE
            IF !EMPTY(crTpmMvItn.Cpros)
                loc_nItem = crTpmMvItn.Citens
                loc_cPro  = crTpmMvItn.Cpros
                loc_nQtde = crTpmMvItn.Qtds
                loc_lCarregaItens = INLIST(THIS.LerConfig("crSigCdOpe", "ItAutos", 0), 1, 3, 4, 5) AND ;
                    THIS.this_cModoAtual = "INSERIR"
                loc_lChecaQtde = INLIST(THIS.LerConfig("crSigCdOpe", "ChkQtdss", 0), 1, 3, 4)
                loc_lChecaOper = EMPTY(THIS.LerConfig("crSigOpCdc", "ChkOpers", "")) OR ;
                    crTpmMvItn.Opers = THIS.LerConfig("crSigOpCdc", "ChkOpers", "")

                loc_nReg = RECNO("crTpmMvItn")
                loc_lDel = .F.

                IF BETWEEN(loc_nReg, 1, RECCOUNT("crTpmMvItn"))
                    GO loc_nReg IN crTpmMvItn
                    THIS.IncluiDel()
                    SELECT crTpmMvItn
                    DELETE

                    *-- Itens-filho (composicao) com cor/tamanho: apaga o crTpmMvIts deles
                    SELECT Citens FROM crTpmMvItn WHERE citem2 = loc_nItem INTO CURSOR xDelIte2
                    SELECT xDelIte2
                    SCAN
                        THIS.ExcluirDoCursor("crTpmMvIts", "CItens", xDelIte2.Citens)
                    ENDSCAN
                    IF USED("xDelIte2")
                        USE IN xDelIte2
                    ENDIF

                    SELECT crTpmMvItn
                    DELETE FOR citem2 = loc_nItem
                    loc_lDel = .T.
                ENDIF

                IF loc_lDel
                    loc_lSubNiv = .F.
                    IF USED("TmpOperacao")
                        SELECT TmpOperacao
                        SCAN FOR !EMPTY(Codigos)
                            loc_lSubNiv = .T.
                        ENDSCAN
                    ENDIF

                    IF loc_lSubNiv AND loc_lChecaQtde AND loc_lChecaOper AND !loc_lCarregaItens
                        IF USED("xBaixa")
                            SELECT xBaixa
                            IF SEEK(loc_cPro)
                                REPLACE xBaixa.Qtbaixas WITH xBaixa.Qtbaixas - loc_nQtde IN xBaixa
                            ENDIF
                        ENDIF
                    ENDIF

                    THIS.ExcluirDoCursor("crTpmMvIts", "CItens", loc_nItem)

                    loc_cEmpDopNums = ""
                    IF USED("TprMvCab")
                        loc_cEmpDopNums = TprMvCab.empdopnums
                    ENDIF

                    *-- Descontos (SigMvItd): o legado apaga tudo da operacao e avisa
                    IF USED("crSigMvItd")
                        SELECT crSigMvItd
                        GO TOP
                        IF !EOF()
                            MsgAviso("Ser" + CHR(225) + " necess" + CHR(225) + "rio ajustar os descontos", "Aviso")
                            DELETE ALL FOR empdopnums = loc_cEmpDopNums
                        ENDIF
                    ENDIF

                    THIS.ExcluirDoCursor("crTpmMvItn3", "CItens", loc_nItem)
                    THIS.ExcluirDoCursor("crSigSubMv", "cItem2", loc_nItem)
                    THIS.ExcluirDoCursor("crSigMvIte", "CItens", loc_nItem)

                    *-- Operacao que cadastra produto: oferece apagar o cadastro quando orfao
                    IF THIS.LerConfig("crSigCdOpe", "CadProds", 0) = 3
                        THIS.OferecerExcluirCadastro(loc_cPro, loc_cEmpDopNums)
                    ENDIF
                ENDIF
            ELSE
                SELECT " " AS Agrupar, COUNT(1) AS Total FROM crTpmMvItn WHERE EMPTY(Cpros) INTO CURSOR xApaga GROUP BY 1
                loc_nTotal = 0
                IF USED("xApaga")
                    IF !EOF("xApaga")
                        loc_nTotal = xApaga.Total
                    ENDIF
                ENDIF
                IF loc_nTotal > 1
                    SELECT crTpmMvItn
                    DELETE
                ELSE
                    THIS.ApaIte()
                ENDIF
                IF USED("xApaga")
                    USE IN xApaga
                ENDIF
            ENDIF

            SELECT crTpmMvItn
            GO TOP
        ENDIF
    ENDPROC

    *-- Bloco CadProds = 3 do deletaritem: so oferece se nenhuma outra tabela usa o produto
    PROCEDURE OferecerExcluirCadastro(par_cPro, par_cEmpDopNums)
        LOCAL loc_lEmUso

        loc_lEmUso = .T.

        IF SQLEXEC(gnConnHandle, "SELECT TOP 1 Cpros FROM SigMvItn WHERE Cpros = " + EscaparSQL(par_cPro) + ;
                " AND EmpDopNums <> " + EscaparSQL(par_cEmpDopNums), "LocEesti") > 0 AND ;
            SQLEXEC(gnConnHandle, "SELECT TOP 1 Cpros FROM SigMvHst WHERE Cpros = " + EscaparSQL(par_cPro) + ;
                " AND EmpDopNums <> " + EscaparSQL(par_cEmpDopNums), "LocHis") > 0 AND ;
            SQLEXEC(gnConnHandle, "SELECT TOP 1 Mats FROM SigPrCpo WHERE Mats = " + EscaparSQL(par_cPro), ;
                "LocCompo") > 0
            loc_lEmUso = (RECCOUNT("LocEesti") > 0 OR RECCOUNT("LocHis") > 0 OR RECCOUNT("LocCompo") > 0)
        ENDIF

        IF !loc_lEmUso
            IF MsgConfirma("Deseja Excluir O Cadastro de Produto ? ", "Confirma" + CHR(231) + CHR(227) + "o")
                THIS.ExcluirPro(par_cPro)
            ENDIF
        ENDIF

        IF USED("LocEesti")
            USE IN LocEesti
        ENDIF
        IF USED("LocHis")
            USE IN LocHis
        ENDIF
        IF USED("LocCompo")
            USE IN LocCompo
        ENDIF
    ENDPROC

    *-- btnPApaga.Click: exclui o item e renumera a grade
    PROCEDURE BtnPApagaClick(par_lAuto)
        LOCAL loc_nRecno, loc_lDel, loc_lZero, loc_nCont, loc_nItemAtual, loc_nRec2, loc_oErro
        LOCAL loc_lPodeLer

        loc_lZero = .F.
        loc_lDel  = .F.

        TRY
            SELECT crTpmMvItn
            loc_nRecno = RECNO()
            INDEX ON Citens TAG Item
            GO TOP
            IF !EOF() OR !BOF()
                IF BETWEEN(loc_nRecno, 1, RECCOUNT())
                    GO loc_nRecno
                ENDIF
            ENDIF

            IF EOF()
                MsgAviso("Posicione no Produto que Deseja Excluir ... ", "Nada a Fazer")
            ELSE
                THIS.DeletarItem()

                IF THIS.LerConfig("crSigOpCdc", "GerOpes", 0) = 2 AND !par_lAuto
                    SELECT * FROM crTpmMvItn WHERE EMPTY(Abrevis) AND citem2 = 0 AND !EMPTY(Cpros) ;
                        INTO CURSOR csRegZero READWRITE
                    IF RECCOUNT("csRegZero") > 0
                        IF MsgConfirma("Deseja Excluir os itens que est" + CHR(227) + "o sem o Pedido Informado ?", ;
                                "Aten" + CHR(231) + CHR(227) + "o")
                            loc_lZero = .T.
                        ENDIF
                    ENDIF
                    IF loc_lZero
                        SELECT csRegZero
                        GO TOP
                        SCAN
                            IF SEEK(csRegZero.Citens, "crTpmMvItn", "Item")
                                SELECT crTpmMvItn
                                IF EMPTY(Abrevis)
                                    THIS.DeletarItem(.T.)
                                ENDIF
                            ENDIF
                            SELECT csRegZero
                        ENDSCAN
                    ENDIF
                    IF USED("csRegZero")
                        USE IN csRegZero
                    ENDIF
                ENDIF

                SELECT crTpmMvItn
                SET ORDER TO CItens
                GO TOP
                IF EOF()
                    INSERT INTO crTpmMvItn (Emps, Dopes, Numes, Citens) ;
                        VALUES (TprMvCab.Emps, TprMvCab.Dopes, TprMvCab.Numes, 1)
                ENDIF

                *-- Renumera os itens (e os registros filhos) em sequencia
                loc_nCont = 0
                SCAN
                    loc_nCont = loc_nCont + 1
                    loc_nItemAtual = crTpmMvItn.Citens
                    THIS.RenumerarDependentes("crTpmMvIts", "CItens", loc_nItemAtual, loc_nCont)
                    THIS.RenumerarDependentes("crSigSubMv", "cItem2", loc_nItemAtual, loc_nCont)
                    THIS.RenumerarDependentes("crSigMvIte", "CItens", loc_nItemAtual, loc_nCont)

                    SELECT crTpmMvItn
                    loc_nRec2 = RECNO()
                    REPLACE citem2 WITH loc_nCont FOR citem2 = loc_nItemAtual
                    GO loc_nRec2
                    REPLACE Citens WITH loc_nCont
                ENDSCAN

                THIS.CItem = loc_nCont

                SELECT crTpmMvItn
                SET ORDER TO
                GO BOTTOM
                IF !EOF() AND USED("crTpmMvIts")
                    SELECT crTpmMvIts
                    SET ORDER TO CItens
                    SET KEY TO crTpmMvItn.Citens
                ENDIF
            ENDIF

            SELECT crTpmMvItn
            IF loc_lZero
                GO BOTTOM
            ELSE
                GO TOP
            ENDIF

            THIS.FocarProduto()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Exclus" + CHR(227) + "o de Produtos")
        ENDTRY
    ENDPROC

    *-- Troca o numero do item nos registros filhos (Seek + Scan While)
    PROCEDURE RenumerarDependentes(par_cAlias, par_cCampo, par_nDe, par_nPara)
        IF USED(par_cAlias)
            IF TYPE(par_cAlias + "." + par_cCampo) != "U"
                SELECT (par_cAlias)
                SET ORDER TO
                SET ORDER TO (par_cCampo)
                =SEEK(par_nDe)
                SCAN WHILE &par_cCampo. = par_nDe
                    REPLACE &par_cCampo. WITH par_nPara
                ENDSCAN
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Retornar (OK.btnSair.Click): valida os itens e fecha o dialogo.
    * Nao fecha enquanto algum item estiver invalido; o foco vai para o campo
    * do problema.
    *--------------------------------------------------------------------------
    *--------------------------------------------------------------------------
    * InserirLinhaNova - mInsereLinha do legado: se nao ha linha sem produto e
    * a quantidade de itens ainda cabe em crSigCdOpe.QtdItes, acrescenta uma
    * linha (Emps, Dopes, Numes, CItens) pronta para digitar e posiciona nela
    *--------------------------------------------------------------------------
    PROCEDURE InserirLinhaNova()
        LOCAL loc_nRegs, loc_nItem, loc_oErro

        TRY
            IF USED("crTpmMvItn") AND USED("TprMvCab")
                SELECT crTpmMvItn
                COUNT TO loc_nRegs
                LOCATE FOR EMPTY(NVL(Cpros, ""))
                IF EOF() AND loc_nRegs < THIS.LerConfig("crSigCdOpe", "QtdItes", 0)
                    CALCULATE MAX(NVL(Citens, 0)) TO loc_nItem
                    loc_nItem = MAX(loc_nItem, loc_nRegs) + 1
                    INSERT INTO crTpmMvItn (Emps, Dopes, Numes, Citens) ;
                        VALUES (TprMvCab.Emps, TprMvCab.Dopes, TprMvCab.Numes, loc_nItem)
                ENDIF
                GO TOP IN crTpmMvItn
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em InserirLinhaNova")
        ENDTRY
    ENDPROC

    PROCEDURE BtnRetornarClick()
        LOCAL loc_lValida, loc_cMsg, loc_cCaption, loc_cFoco, loc_lFechar, loc_oErro

        loc_lFechar  = .F.
        loc_cMsg     = ""
        loc_cCaption = ""
        loc_cFoco    = ""

        TRY
            loc_lValida = (THIS.LerConfig("crSigCdOpe", "DigItens", 0) = 8 AND THIS.this_cModoAtual = "CONSULTAR") OR ;
                INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR")

            IF loc_lValida AND USED("crTpmMvItn")
                THIS.ValidarItensRetorno(@loc_cMsg, @loc_cCaption, @loc_cFoco)
            ENDIF

            IF EMPTY(loc_cMsg)
                loc_lFechar = .T.
            ELSE
                *-- CHR(1) = falha tecnica ja exibida por quem a detectou
                IF loc_cMsg != CHR(1)
                    MsgAviso(loc_cMsg, loc_cCaption)
                ENDIF
                THIS.FocarRetorno(loc_cFoco)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Retornar")
        ENDTRY

        IF loc_lFechar
            THIS.pgf_4c_1.Page2.img_4c_ImgProds.Visible = .F.
            THIS.pgf_4c_1.Page2.img_4c_ImgProds.Picture = ""
            THIS.Release()
        ENDIF
    ENDPROC

    *-- Foco do problema: GRADE (coluna Produto), DOCS ou COR
    PROCEDURE FocarRetorno(par_cFoco)
        DO CASE
            CASE par_cFoco == "DOCS"
                THIS.AlternarPagina("pgProds")
                THIS.pgf_4c_1.Page2.txt_4c_Docs.SetFocus()
            CASE par_cFoco == "GRADE"
                THIS.FocarProduto()
        ENDCASE
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarItensRetorno - regras por item do btnSair.Click legado.
    * Para no primeiro item invalido, deixando crTpmMvItn posicionado nele.
    * par_cMsg/par_cCaption/par_cFoco voltam por referencia.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarItensRetorno(par_cMsg, par_cCaption, par_cFoco)
        LOCAL loc_lNotasObrig, loc_cProd, loc_nOpers, loc_cCgrus, loc_cNotas, loc_cEdnAtual

        par_cMsg     = ""
        par_cCaption = ""
        par_cFoco    = ""

        loc_nOpers = THIS.LerConfig("crSigCdOpe", "Opers", 0)

        SELECT crTpmMvItn
        GO TOP

        DO WHILE !EOF("crTpmMvItn") AND EMPTY(par_cMsg)
            IF !EMPTY(crTpmMvItn.Cpros)
                loc_cProd = ALLTRIM(crTpmMvItn.Cpros)

                *-- Produto existe (CursorQuery SigCdPro -> CrTmpPro)
                loc_cCgrus = ""
                IF SQLEXEC(gnConnHandle, "SELECT Cpros, Cgrus FROM SigCdPro WHERE Cpros = " + ;
                        EscaparSQL(crTpmMvItn.Cpros), "CrTmpPro") < 0
                    MsgErro("Favor Reinicializar o Processo!!!" + CHR(13) + CapturarErroSQL(), ;
                        "Falha na Conex" + CHR(227) + "o (crTmpPro - BtnSair.Click)")
                    par_cMsg = CHR(1)
                ELSE
                    IF RECCOUNT("CrTmpPro") = 0
                        par_cMsg     = "Produto " + loc_cProd + " N" + CHR(227) + "o Encontrado." + CHR(13) + ;
                            "Contate o Suporte T" + CHR(233) + "cnico."
                        par_cCaption = "Produto Inv" + CHR(225) + "lido"
                        par_cFoco    = "GRADE"
                    ELSE
                        loc_cCgrus = CrTmpPro.Cgrus
                    ENDIF
                ENDIF

                *-- Documento obrigatorio para produto de operacao automatica
                IF EMPTY(par_cMsg)
                    loc_lNotasObrig = .F.
                    IF USED("csOpeAut")
                        loc_lNotasObrig = SEEK(crTpmMvItn.Cpros, "csOpeAut", "CPros")
                    ENDIF
                    par_cFoco = "DOCS"
                    IF loc_lNotasObrig AND EMPTY(crTpmMvItn.Notas)
                        par_cMsg = "Obrigat" + CHR(243) + "rio Informar Documento Para o Produto " + loc_cProd + "."
                    ENDIF
                ENDIF

                *-- Local obrigatorio (movimentacao com localizacao automatica)
                IF EMPTY(par_cMsg)
                    IF INLIST(THIS.LerConfig("crSigOpCdc", "MovLocs", 0), 3) AND INLIST(loc_nOpers, 2, 3) ;
                            AND EMPTY(crTpmMvItn.Localos)
                        par_cMsg = "Obrigat" + CHR(243) + "rio Informar o Local Para o Produto " + loc_cProd
                    ENDIF
                ENDIF

                *-- Quantidade fracionada nao permitida
                IF EMPTY(par_cMsg) AND THIS.LerConfig("crSigOpCdi", "QtdeFrac", 0) = 2
                    IF crTpmMvItn.Qtds <> INT(crTpmMvItn.Qtds)
                        par_cMsg = "Quantidade do Produto (" + loc_cProd + ") n" + CHR(227) + ;
                            "o pode ser Fracionada!"
                    ENDIF
                ENDIF

                *-- Configuracao que so permite (E) sem barras / (S) com barras
                IF EMPTY(par_cMsg) AND THIS.LerConfig("crSigCdOpe", "SemEtiqs", 0) = 6
                    IF crTpmMvItn.Opers = "E"
                        IF !EMPTY(crTpmMvItn.Codbarras)
                            par_cMsg = "Opera" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + ;
                                "lida. A Configura" + CHR(231) + CHR(227) + "o s" + CHR(243) + ;
                                " Permite (E) Sem Barras. " + loc_cProd
                        ENDIF
                    ELSE
                        IF EMPTY(crTpmMvItn.Codbarras)
                            par_cMsg = "Opera" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + ;
                                "lida. A Configura" + CHR(231) + CHR(227) + "o s" + CHR(243) + ;
                                " Permite (S) Saida Com Barras. " + loc_cProd
                        ENDIF
                    ENDIF
                ENDIF

                *-- Cor obrigatoria (grupo com cor e grade obrigatoria)
                IF EMPTY(par_cMsg)
                    IF SQLEXEC(gnConnHandle, "SELECT Cores, Cgrus, Mercs, ObrigGrd FROM SigCdGrp WHERE Cgrus = " + ;
                            EscaparSQL(loc_cCgrus), "CrTmpGru") > 0
                        IF RECCOUNT("CrTmpGru") > 0
                            IF CrTmpGru.Cores = 1 AND EMPTY(crTpmMvItn.Codcors) AND ;
                                    THIS.LerConfig("crSigCdOpe", "HabSubIts", 0) = 2 AND ;
                                    INLIST(CrTmpGru.ObrigGrd, 1, 3)
                                par_cMsg = "Obrigat" + CHR(243) + "rio Informar Cor Para o Produto " + loc_cProd + "."
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF

                *-- Documento ja usado (ValiNotas = 1): em outra operacao ou nesta mesma
                IF EMPTY(par_cMsg) AND THIS.LerConfig("crSigCdOpe", "ValiNotas", 0) = 1
                    loc_cNotas = crTpmMvItn.Notas
                    THIS.ValidarDocumentoItem(loc_cNotas, @par_cMsg, @par_cCaption)
                ENDIF
            ENDIF

            IF EMPTY(par_cMsg)
                SKIP IN crTpmMvItn
            ENDIF
        ENDDO

        SELECT crTpmMvItn
    ENDPROC

    *-- Documento (Notas) repetido em outra operacao ou em outro item desta operacao
    PROCEDURE ValidarDocumentoItem(par_cNotas, par_cMsg, par_cCaption)
        LOCAL loc_lEncontrou, loc_lConserto, loc_cChaveAtual, loc_cChaveOutra, loc_nTotal, loc_nRec

        loc_lEncontrou = .F.
        loc_lConserto  = (THIS.LerConfig("crSigCdOpe", "Consers", 0) = 1)

        loc_cChaveAtual = TprMvCab.Emps + TprMvCab.Dopes + STR(TprMvCab.Numes, 6)

        IF !EMPTY(par_cNotas)
            IF SQLEXEC(gnConnHandle, "SELECT TOP 1 Emps, Dopes, NumOlds, Numes FROM SigMvItn WHERE Dopes = " + ;
                    EscaparSQL(TprMvCab.Dopes) + " AND Notas = " + EscaparSQL(par_cNotas), "CrTprMvCabi") > 0
                IF RECCOUNT("CrTprMvCabi") > 0
                    loc_cChaveOutra = CrTprMvCabi.Emps + CrTprMvCabi.Dopes + ;
                        IIF(loc_lConserto, STR(CrTprMvCabi.NumOlds, 6), STR(CrTprMvCabi.Numes, 6))
                    IF !(loc_cChaveOutra == loc_cChaveAtual)
                        loc_lEncontrou = .T.
                        par_cMsg = "Documento " + ALLTRIM(TprMvCab.Dopes) + " " + par_cNotas + " J" + CHR(225) + " Existe."
                        par_cCaption = "Opera" + CHR(231) + CHR(227) + "o: " + ALLTRIM(CrTprMvCabi.Emps) + "-" + ;
                            ALLTRIM(CrTprMvCabi.Dopes) + "-" + ALLTRIM(STR(CrTprMvCabi.Numes))
                    ENDIF
                ENDIF
            ENDIF
        ENDIF

        IF !loc_lEncontrou
            loc_nRec   = RECNO("crTpmMvItn")
            loc_nTotal = 0
            SELECT crTpmMvItn
            COUNT FOR Notas = par_cNotas TO loc_nTotal
            IF loc_nRec > 0 AND loc_nRec <= RECCOUNT("crTpmMvItn")
                GO loc_nRec IN crTpmMvItn
            ENDIF
            IF loc_nTotal > 1
                par_cMsg = "Documento " + ALLTRIM(TprMvCab.Dopes) + " " + par_cNotas + ;
                    " J" + CHR(225) + " Lan" + CHR(231) + "ado Nessa Opera" + CHR(231) + CHR(227) + "o !!"
                par_cCaption = "Opera" + CHR(231) + CHR(227) + "o: " + ALLTRIM(TprMvCab.Dopes)
            ENDIF
        ENDIF

        IF USED("CrTprMvCabi")
            USE IN CrTprMvCabi
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * TornarControlesVisiveis - Liga Visible em cada controle, exceto os
    * que o SCX declara com Visible = .F. (lista em this_cInvisiveis).
    * Controle oculto NAO recebe Visible, mas seus filhos sao percorridos para
    * que, quando o container for exibido, nao apareca vazio.
    * Nao desce em Grid, OptionGroup e CommandGroup (colunas/botoes proprios).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_i, loc_p, loc_oCtrl, loc_cBase, loc_lOculto

        FOR loc_i = 1 TO par_oContainer.ControlCount
            loc_oCtrl = par_oContainer.Controls(loc_i)

            IF VARTYPE(loc_oCtrl) = "O"
                loc_cBase   = UPPER(loc_oCtrl.BaseClass)
                loc_lOculto = ("|" + UPPER(loc_oCtrl.Name) + "|" $ THIS.this_cInvisiveis)

                IF !loc_lOculto AND PEMSTATUS(loc_oCtrl, "Visible", 5)
                    loc_oCtrl.Visible = .T.
                ENDIF

                DO CASE
                    CASE loc_cBase == "PAGEFRAME"
                        FOR loc_p = 1 TO loc_oCtrl.PageCount
                            THIS.TornarControlesVisiveis(loc_oCtrl.Pages(loc_p))
                        ENDFOR
                    CASE INLIST(loc_cBase, "GRID", "OPTIONGROUP", "COMMANDGROUP")
                        *-- membros proprios, nao recursar
                    CASE PEMSTATUS(loc_oCtrl, "ControlCount", 5)
                        IF loc_oCtrl.ControlCount > 0
                            THIS.TornarControlesVisiveis(loc_oCtrl)
                        ENDIF
                ENDCASE
            ENDIF
        ENDFOR
    ENDPROC

    *==========================================================================
    * FASE 8/8 - CONSOLIDACAO
    * Este dialogo edita direto os cursores da ficha de movimentacao (pai):
    * quem grava em SigMvItn eh a ficha, no Salvar dela. Os metodos abaixo
    * fecham o contrato do form (carga, transferencia BO <-> tela, modo,
    * botoes de saida) sobre o item corrente de crTpmMvItn.
    * Todos PUBLIC: o harness de teste e o BINDEVENT chamam de fora da classe.
    *==========================================================================

    *--------------------------------------------------------------------------
    * CarregarLista - Recarrega as grades do dialogo (funil CarregarDados)
    *--------------------------------------------------------------------------
    FUNCTION CarregarLista()
        RETURN THIS.CarregarDados()
    ENDFUNC

    *--------------------------------------------------------------------------
    * FormParaBO - Item corrente da grade (crTpmMvItn) -> properties do BO.
    * A tela esta ligada por ControlSource, entao o cursor ja traz o que o
    * usuario digitou; o BO recebe o registro inteiro (SigMvItn, 115 colunas).
    * Devolve .F. quando nao ha linha corrente ou a carga do BO falha.
    *--------------------------------------------------------------------------
    FUNCTION FormParaBO()
        LOCAL loc_lSucesso, loc_lTemLinha, loc_oErro

        loc_lSucesso  = .F.
        loc_lTemLinha = .F.

        TRY
            IF USED("crTpmMvItn")
                loc_lTemLinha = !EOF("crTpmMvItn")
            ENDIF

            IF loc_lTemLinha
                THIS.this_oBusinessObject.this_cOpEscolha = THIS.this_cModoAtual
                loc_lSucesso = THIS.this_oBusinessObject.CarregarDoCursor("crTpmMvItn")
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em FormParaBO")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * BOParaForm - Repinta a tela a partir do item corrente: campos de exibicao
    * das abas Produto/Fiscal, estado da aba Precificacao e as grades.
    * Os campos ligados por ControlSource atualizam sozinhos com o Refresh.
    *--------------------------------------------------------------------------
    FUNCTION BOParaForm()
        LOCAL loc_lSucesso, loc_oGrade, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF USED("crTpmMvItn")
                THIS.this_oBusinessObject.CarregarDoCursor("crTpmMvItn")
                THIS.AtualizarDadosLinha(0)

                loc_oGrade = THIS.ObterGradeAtiva()
                IF VARTYPE(loc_oGrade) = "O"
                    loc_oGrade.Refresh()
                ENDIF
                THIS.pgf_4c_1.Refresh()

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BOParaForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Trava/destrava os campos de digitacao da aba Produto.
    * Em CONSULTAR tudo fica ReadOnly. Os campos de busca/conferencia
    * (Produto, Qtde, Procurar) seguem o When proprio do legado e nao sao
    * tocados aqui.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lEdita, loc_oPg, loc_oErro

        loc_lEdita = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, ;
            INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR"))

        TRY
            loc_oPg = THIS.pgf_4c_1.Page2

            loc_oPg.txt_4c_DPros.ReadOnly   = !loc_lEdita
            loc_oPg.txt_4c_Docs.ReadOnly    = !loc_lEdita
            loc_oPg.txt_4c_Lotes.ReadOnly   = !loc_lEdita
            loc_oPg.obj_4c_GetObs.ReadOnly  = !loc_lEdita
            THIS.pgf_4c_1.Page3.cnt_4c_Item.txt_4c_NAdis.ReadOnly   = !loc_lEdita
            THIS.pgf_4c_1.Page3.cnt_4c_Item.txt_4c_NIAdis.ReadOnly  = !loc_lEdita
            THIS.pgf_4c_1.Page3.cnt_4c_Item.txt_4c_Codfabs.ReadOnly = !loc_lEdita
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em HabilitarCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - Zera o estado de entrada do dialogo (campos de procura e
    * conferencia, flags de reentrancia) e o registro do BO. Nao mexe nos
    * cursores do pai: apagar item eh BtnPApagaClick.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCampos()
        LOCAL loc_oPg, loc_oErro

        TRY
            loc_oPg = THIS.pgf_4c_1.Page2

            loc_oPg.txt_4c__prod.Value  = ""
            loc_oPg.txt_4c__qtd.Value   = 0
            loc_oPg.txt_4c_Busca.Value  = ""

            THIS.this_cBuscaProduto = ""
            THIS.this_lProcuraCB    = .F.
            THIS.this_lEmLookup     = .F.
            THIS.this_lEmConferencia = .F.
            THIS.this_lAutPreco     = .F.

            THIS.this_oBusinessObject.LimparDados()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em LimparCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - Reaplica botoes e campos conforme o modo e a
    * configuracao da operacao (INSERIR/ALTERAR editam; CONSULTAR so le).
    * Retornar fica sempre habilitado: eh a saida do dialogo.
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oErro

        TRY
            THIS.DefinirModoOperacao()
            THIS.AjustarBotoes()
            THIS.HabilitarCampos(INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR"))
            THIS.cmg_4c_Retornar.Buttons(1).Enabled = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em AjustarBotoesPorModo")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnBuscarClick - Procura de produtos (btnPBuscas do legado, F5)
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnPBuscasClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - Confirma o dialogo. O legado nao grava aqui (a ficha
    * grava os itens): transfere o item corrente ao BO e valida/fecha pelo
    * mesmo caminho do botao Retornar.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        IF INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR")
            THIS.FormParaBO()
        ENDIF
        THIS.BtnRetornarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Esc: no legado o botao Retornar eh Cancel = .T., ou
    * seja, Esc executa o mesmo Retornar (com as mesmas validacoes de itens).
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        THIS.BtnRetornarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Fecha o dialogo (Retornar do legado)
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.BtnRetornarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Devolve o controle ao form pai e restaura a DataSession
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        *-- Solta e apaga o arquivo temporario da imagem do produto
        IF !EMPTY(THIS.this_cArqImagem)
            TRY
                THIS.pgf_4c_1.Page2.img_4c_ImgProds.Picture = ""
                ERASE (THIS.this_cArqImagem)
            CATCH TO loc_oErroImg
                *-- form em destruicao: imagem ja liberada, arquivo sera removido pelo SO
                THIS.this_cArqImagem = ""
            ENDTRY
        ENDIF

        IF VARTYPE(THIS.this_oParentForm) = "O"
            THIS.this_oParentForm.Enabled = .T.
        ENDIF

        THIS.this_oParentForm     = .NULL.
        THIS.this_oBusinessObject = .NULL.
        THIS.fwgrade              = .NULL.
        THIS.fwgradeR             = .NULL.

        IF THIS.this_nSessaoOriginal > 0 AND ;
                THIS.this_nSessaoOriginal != SET("Datasession")
            SET DATASESSION TO (THIS.this_nSessaoOriginal)
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE

*==============================================================================
* TextBoxCelulaSigoppro - TextBox de celula da grade editavel com lookup
* Eventos embutidos na classe (BINDEVENT nao eh confiavel em TextBox de Column).
* Valid/When/F4/DblClick delegam a metodos PUBLICOS do form; a chave
* (UNIDADE/COR/LOCAL/LOCALO/TAMANHO) escolhe tabela e colunas do lookup.
*==============================================================================
DEFINE CLASS TextBoxCelulaSigoppro AS TextBox

    this_cChave = ""

    PROCEDURE When()
        RETURN THISFORM.PodeEditarCelula(THIS.this_cChave)
    ENDPROC

    PROCEDURE Valid()
        RETURN THISFORM.ValidarCelulaLookup(THIS, THIS.this_cChave)
    ENDPROC

    PROCEDURE KeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THISFORM.AbrirLookupGenerico(THIS.this_cChave, THIS)
            NODEFAULT
        ENDIF
    ENDPROC

    PROCEDURE DblClick()
        THISFORM.AbrirLookupGenerico(THIS.this_cChave, THIS)
    ENDPROC

ENDDEFINE
