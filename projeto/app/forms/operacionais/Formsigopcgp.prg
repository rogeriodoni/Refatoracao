*==============================================================================
* Formsigopcgp.prg - Consulta Global de Produtos (SIGOPCGP)
*
* Form OPERACIONAL (nao eh cadastro CRUD): consulta de produtos por filtro
* (Pag_Consulta.Filtro.Principal) e resultado em abas (Pag_Resultado.Result:
* Selecao, Custo, Composicao, Estoque/Historico, Industria, Estoque/Etiquetas
* e Estoque/Etiqueta CodPai).
*
* Herda de: FormBase    BO: sigopcgpBO
*
* Fase 3/8 - Estrutura base: DEFINE CLASS, Init, InicializarForm, PageFrames
*            (2 paginas externas + Filtro + Result de 7 abas), containers
*            principais (cabecalho, botoes da consulta, botoes de retorno) e
*            Destroy.
* Fase 5/8 - Campos do filtro (Filtro.Principal), parte 1: grupos/contas,
*            peso, descricao, produto, linha/colecao, periodos, cor, opcoes.
*            ConfigurarPaginaDados (Pag_Resultado), parte 1: campos das abas
*            Selecao (dados do produto) e Custo (composicao do preco).
* Fase 6/8 - Campos do filtro, parte 2 (barras, situacao/imagem, fornecedor,
*            precos/moedas, empresa/operacao, dimensoes, web/De-Por etc.),
*            botao Limpar filtros, botao Conjuge e os lookups completos do filtro
*            (LostFocus = Valid legado; F4 abre o picker) e das celulas da
*            grade de composicao. Bindings via LookupBinder_4c (fim do arquivo).
* Fase 7/8 - Eventos principais: Consultar (FormParaBO -> sigopcgpBO.Consultar ->
*            grade de produtos grd_4c_Produtos + filtro Geral/Com/Sem estoque +
*            AfterRowColChange que preenche a aba Selecao), botao "Lista" de
*            operacoes (picker FormSigPrEop) e Valid de Get_Barra (LostFocus).
*            Retornar/Encerrar ja existiam. Este form eh de CONSULTA: nao ha
*            Incluir/Alterar/Visualizar/Excluir no legado.
*
* Mapa legado -> migrado (nomes de Page preservados, regra: nunca renomear Page):
*   fld_principal            -> pgf_4c_Paginas   (Page1 = Pag_Consulta, Page2 = Pag_Resultado)
*   Pag_Consulta.Filtro      -> pgf_4c_Filtro    (Page1 = Principal)
*   Pag_Resultado.Result     -> pgf_4c_Resultado (Page1 = Custo, Page2 = Estoque,
*       Page3 = Selecao, Page4 = Fase, Page5 = Pag_Etiqueta, Page6 = Composicao,
*       Page7 = Pag_CodPai)  - ordem das abas pelo PageOrder do legado
*   cntSombra                -> cnt_4c_Cabecalho (em Filtro.Page1)
*   Pag_Consulta.grp_operacao-> cnt_4c_Botoes    (Consultar / Encerrar)
*   Pag_Resultado.grp_operacao-> cnt_4c_BotoesAcao (Retornar)
*==============================================================================

DEFINE CLASS Formsigopcgp AS FormBase

    *--------------------------------------------------------------------------
    * Propriedades visuais (espelho do legado SIGOPCGP)
    *--------------------------------------------------------------------------
    this_cMensagemErro = ""
    *-- propriedades do form legado usadas pelas abas de resultado
    HabilitaPeso = .F.
    Habvalor = .F.
    TpCalcP = 0
    AlteraPreco = .F.
    llUser = .F.
    poObjExt2 = .NULL.
    DataSession  = 2
    ShowWindow = 1
    WindowType   = 1
    BorderStyle  = 2
    Height       = 650
    Width        = 1000
    AutoCenter   = .T.
    Caption      = "Consulta Global de Produtos"
    ControlBox   = .F.
    Closable     = .F.
    MaxButton    = .F.
    MinButton    = .F.
    ClipControls = .F.
    KeyPreview   = .T.
    TitleBar     = 0
    ShowTips     = .T.
    Themes       = .F.

    *--------------------------------------------------------------------------
    * Propriedades da instancia (parametros do Init legado: pFrm, prEca)
    *--------------------------------------------------------------------------
    this_cChamadaExterna = ""     && form chamador (legado ChamadaExt)
    this_lProdutoEco     = .F.    && chamada pelo e-commerce (legado prEca)
    this_lEmLookup       = .F.    && guarda de reentrancia dos lookups (picker modal)
    this_lRetornoCj      = .F.    && legado RetornoCj (retorno do dialogo Conjuge)
    this_cEmpsOAnt       = ""     && valor de getEmpsO ao entrar (legado Tag)

    *--------------------------------------------------------------------------
    * Init - recebe parametros do legado e delega a FormBase.Init()
    * (FormBase.Init chama InicializarForm; NAO chamar InicializarForm aqui)
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_cChamadaExterna, par_lProdutoEco)
        THIS.this_cChamadaExterna = IIF(VARTYPE(par_cChamadaExterna) = "C", ALLTRIM(par_cChamadaExterna), "")
        THIS.this_lProdutoEco     = IIF(VARTYPE(par_lProdutoEco) = "L", par_lProdutoEco, .F.)

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - cria o BO e toda a estrutura base do form
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("sigopcgpBO")

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject.this_cChamadaExterna = THIS.this_cChamadaExterna
                THIS.this_oBusinessObject.this_lProdutoEco     = THIS.this_lProdutoEco

                THIS.ConfigurarPageFrame()
                THIS.ConfigurarContainersPrincipais()
                THIS.ConfigurarPaginaLista()
                THIS.ConfigurarPaginaDados()
                THIS.TornarControlesVisiveis(THIS)
                THIS.PrepararAbasResultado()
                THIS.LigarEventosAbas()

                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao criar sigopcgpBO."
                MsgErro(THIS.this_cMensagemErro, "Erro em InicializarForm")
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em InicializarForm")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - PageFrame externo (Consulta/Resultado), PageFrame do
    * Filtro e PageFrame Result (7 abas). Legado: sem compensacao de Top (este
    * form nao eh frmcadastro; fld_principal esta em Top = 0).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        LOCAL loc_cFundo, loc_oPgf, loc_oPgFiltro, loc_oPgResult, loc_nI

        loc_cFundo = gc_4c_CaminhoFramework + "imagens\new_background.jpg"

        *-- 1) PageFrame externo (fld_principal): 2 paginas, sem abas
        THIS.AddObject("pgf_4c_Paginas", "PageFrame")
        loc_oPgf = THIS.pgf_4c_Paginas
        loc_oPgf.PageCount   = 2
        loc_oPgf.TabStyle    = 0
        loc_oPgf.Tabs        = .F.
        loc_oPgf.TabStop     = .F.
        loc_oPgf.Top         = 0
        loc_oPgf.Left        = 0
        loc_oPgf.Width       = 1005
        loc_oPgf.Height      = 700

        *-- Pag_Consulta (Page1) e Pag_Resultado (Page2)
        loc_oPgf.Page1.FontName  = "Verdana"
        loc_oPgf.Page1.FontSize  = 8
        loc_oPgf.Page1.Caption   = "Consulta"
        loc_oPgf.Page1.Picture   = loc_cFundo
        loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)

        loc_oPgf.Page2.FontName  = "Verdana"
        loc_oPgf.Page2.FontSize  = 8
        loc_oPgf.Page2.Caption   = "Resultado"
        loc_oPgf.Page2.ForeColor = RGB(90, 90, 90)

        *-- 2) PageFrame Filtro dentro de Pag_Consulta (1 pagina: Principal)
        loc_oPgf.Page1.AddObject("pgf_4c_Filtro", "PageFrame")
        loc_oPgFiltro = loc_oPgf.Page1.pgf_4c_Filtro
        loc_oPgFiltro.PageCount = 1
        loc_oPgFiltro.Top       = -25
        loc_oPgFiltro.Left      = 1
        loc_oPgFiltro.Width     = 1000
        loc_oPgFiltro.Height    = 680

        loc_oPgFiltro.Page1.FontName  = "Verdana"
        loc_oPgFiltro.Page1.FontSize  = 8
        loc_oPgFiltro.Page1.Caption   = "Produtos"
        loc_oPgFiltro.Page1.Picture   = loc_cFundo
        loc_oPgFiltro.Page1.BackColor = RGB(255, 255, 255)
        loc_oPgFiltro.Page1.ForeColor = RGB(90, 90, 90)
        loc_oPgFiltro.ActivePage      = 1

        *-- 3) PageFrame Result dentro de Pag_Resultado (7 abas)
        loc_oPgf.Page2.AddObject("pgf_4c_Resultado", "PageFrame")
        loc_oPgResult = loc_oPgf.Page2.pgf_4c_Resultado
        loc_oPgResult.PageCount = 7
        loc_oPgResult.Top       = 0
        loc_oPgResult.Left      = 0
        loc_oPgResult.Width     = 1002
        loc_oPgResult.Height    = 703
        loc_oPgResult.Themes    = .F.

        *-- Fonte, cores e fundo comuns as 7 abas (legado: Tahoma 7)
        FOR loc_nI = 1 TO 7
            loc_oPgResult.Pages(loc_nI).FontName  = "Tahoma"
            loc_oPgResult.Pages(loc_nI).FontSize  = 7
            loc_oPgResult.Pages(loc_nI).BackColor = RGB(255, 255, 255)
            loc_oPgResult.Pages(loc_nI).ForeColor = RGB(90, 90, 90)
            IF loc_nI <= 6
                loc_oPgResult.Pages(loc_nI).Picture = loc_cFundo
            ENDIF
        ENDFOR

        loc_oPgResult.Page1.Caption = "Custo"
        loc_oPgResult.Page2.Caption = "Estoque / Hist" + CHR(243) + "rico"
        loc_oPgResult.Page3.Caption = "Filtro Produtos"
        loc_oPgResult.Page4.Caption = "Ind" + CHR(250) + "stria"
        loc_oPgResult.Page5.Caption = "Estoque / Etiquetas"
        loc_oPgResult.Page6.Caption = "Composi" + CHR(231) + CHR(227) + "o"
        loc_oPgResult.Page7.Caption = "Estoque/Etiqueta CodPai"
        loc_oPgResult.Page7.Enabled = .F.

        *-- Ordem das abas = PageOrder do legado (Selecao, Custo, Composicao,
        *-- Estoque, Fase, Etiqueta, CodPai). Atribuir em ordem crescente do
        *-- destino para o resultado final ficar correto.
        loc_oPgResult.Page3.PageOrder = 1
        loc_oPgResult.Page1.PageOrder = 2
        loc_oPgResult.Page6.PageOrder = 3
        loc_oPgResult.Page2.PageOrder = 4
        loc_oPgResult.Page4.PageOrder = 5
        loc_oPgResult.Page5.PageOrder = 6
        loc_oPgResult.Page7.PageOrder = 7
        loc_oPgResult.ActivePage      = 1

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarContainersPrincipais - cabecalho, botoes da consulta e botoes
    * de retorno do resultado (containers; os botoes entram na Fase 4)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarContainersPrincipais()
        LOCAL loc_oPgFiltro1, loc_oPagConsulta, loc_oPagResultado

        loc_oPagConsulta  = THIS.pgf_4c_Paginas.Page1
        loc_oPagResultado = THIS.pgf_4c_Paginas.Page2
        loc_oPgFiltro1    = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1

        *-- cnt_4c_Cabecalho (cntSombra do legado, em Filtro.Principal). Criado
        *-- PRIMEIRO na pagina, antes de qualquer controle de dados.
        loc_oPgFiltro1.AddObject("cnt_4c_Cabecalho", "Container")
        loc_oPgFiltro1.cnt_4c_Cabecalho.Top         = 1
        loc_oPgFiltro1.cnt_4c_Cabecalho.Left        = -1
        loc_oPgFiltro1.cnt_4c_Cabecalho.Width       = 1008
        loc_oPgFiltro1.cnt_4c_Cabecalho.Height      = 80
        loc_oPgFiltro1.cnt_4c_Cabecalho.BorderWidth = 0
        loc_oPgFiltro1.cnt_4c_Cabecalho.SpecialEffect = 0
        loc_oPgFiltro1.cnt_4c_Cabecalho.BackStyle   = 1
        loc_oPgFiltro1.cnt_4c_Cabecalho.BackColor   = RGB(100, 100, 100)

        loc_oPgFiltro1.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.FontName  = "Tahoma"
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.FontSize  = 18
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.FontBold  = .T.
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.WordWrap  = .T.
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.Alignment = 0
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.AutoSize  = .F.
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.BackStyle = 0
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption   = THIS.Caption
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.Top       = 25
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.Left      = 10
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.Width     = 769
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.Height    = 40
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Sombra.ForeColor = RGB(0, 0, 0)

        loc_oPgFiltro1.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.FontName  = "Tahoma"
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.FontSize  = 18
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.FontBold  = .T.
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.WordWrap  = .T.
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.Alignment = 0
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.AutoSize  = .F.
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.BackStyle = 0
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption   = THIS.Caption
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.Top       = 24
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.Left      = 10
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.Width     = 769
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.Height    = 46
        loc_oPgFiltro1.cnt_4c_Cabecalho.lbl_4c_Titulo.ForeColor = RGB(255, 255, 255)

        *-- cnt_4c_Botoes (grp_operacao da Pag_Consulta: Consultar / Encerrar).
        *-- Criado DEPOIS do PageFrame Filtro para desenhar por cima da faixa.
        loc_oPagConsulta.AddObject("cnt_4c_Botoes", "Container")
        loc_oPagConsulta.cnt_4c_Botoes.Top         = -2
        loc_oPagConsulta.cnt_4c_Botoes.Left        = 836
        loc_oPagConsulta.cnt_4c_Botoes.Width       = 173
        loc_oPagConsulta.cnt_4c_Botoes.Height      = 88
        loc_oPagConsulta.cnt_4c_Botoes.BackStyle   = 0
        loc_oPagConsulta.cnt_4c_Botoes.BorderWidth = 0
        loc_oPagConsulta.cnt_4c_Botoes.SpecialEffect = 1
        loc_oPagConsulta.cnt_4c_Botoes.ZOrder(0)

        *-- cnt_4c_BotoesAcao (grp_operacao da Pag_Resultado: Retornar).
        *-- Criado DEPOIS do PageFrame Result (que cobre a pagina inteira).
        loc_oPagResultado.AddObject("cnt_4c_BotoesAcao", "Container")
        loc_oPagResultado.cnt_4c_BotoesAcao.Top         = 27
        loc_oPagResultado.cnt_4c_BotoesAcao.Left        = 914
        loc_oPagResultado.cnt_4c_BotoesAcao.Width       = 85
        loc_oPagResultado.cnt_4c_BotoesAcao.Height      = 85
        loc_oPagResultado.cnt_4c_BotoesAcao.BackStyle   = 0
        loc_oPagResultado.cnt_4c_BotoesAcao.BorderWidth = 0
        loc_oPagResultado.cnt_4c_BotoesAcao.ZOrder(0)

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - Pag_Consulta: cursores e grades do filtro
    * (grd_composicao, grdTOpe, grdCaracts) e botoes Consultar/Encerrar/Retornar
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        THIS.CriarCursoresFiltro()
        THIS.ConfigurarGradeComposicao()
        THIS.ConfigurarGradeSelecao("grdTOpe", "crSigCdTom", 3)
        THIS.ConfigurarGradeSelecao("grdCaracts", "crSigCrRap", 2)
        THIS.ConfigurarCamposFiltro1()
        THIS.ConfigurarCamposFiltro2()
        THIS.ConfigurarLimparFiltros()
        THIS.ConfigurarLookupsComposicao()
        THIS.VincularEventosFiltro()
        THIS.ConfigurarListaOperacoes()
        THIS.ConfigurarBotoesConsulta()
        THIS.ConfigurarBotoesRetorno()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarCursoresFiltro - legado Load/Init: CsMatPrima (filtro de composicao),
    * crSigCrRap (caracteristicas) e crSigCdTom (tipos de operacao).
    * SQLEXEC vai em cursor TEMPORARIO; o alias da grade eh READWRITE (checkbox).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarCursoresFiltro()
        LOCAL loc_lSql, loc_nResult

        IF USED("CsMatPrima")
            USE IN CsMatPrima
        ENDIF
        SET NULL ON
        CREATE CURSOR CsMatPrima (mats C(14) NULL, dcompos C(40) NULL, qtd_inicial N(10,2) NULL, ;
            qtd_final N(10,2) NULL, apenas L NULL, Cgrus C(3) NULL, Tipos C(20) NULL)
        SET NULL OFF
        SELECT CsMatPrima
        INDEX ON mats TAG mats
        APPEND BLANK
        REPLACE mats WITH "", dcompos WITH "", qtd_inicial WITH 0, qtd_final WITH 0, ;
            apenas WITH .F., Cgrus WITH "", Tipos WITH "" IN CsMatPrima
        SET ORDER TO

        loc_lSql = (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0 AND ;
            (TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI))

        *-- Caracteristicas (SigCrRap)
        IF USED("crSigCrRap")
            USE IN crSigCrRap
        ENDIF
        loc_nResult = -1
        IF loc_lSql
            loc_nResult = SQLEXEC(gnConnHandle, "SELECT 0 AS Selec, Codigos FROM SigCrRap", "cursor_4c_RapTmp")
        ENDIF
        IF loc_nResult > 0 AND USED("cursor_4c_RapTmp")
            SELECT * FROM cursor_4c_RapTmp INTO CURSOR crSigCrRap READWRITE
            USE IN cursor_4c_RapTmp
        ELSE
            CREATE CURSOR crSigCrRap (Selec N(1), Codigos C(30))
        ENDIF
        SELECT crSigCrRap
        GO TOP

        *-- Tipos de operacao (SigCdTom)
        IF USED("crSigCdTom")
            USE IN crSigCdTom
        ENDIF
        loc_nResult = -1
        IF loc_lSql
            loc_nResult = SQLEXEC(gnConnHandle, "SELECT 0 AS Selec, Codigos, Descrs FROM SigCdTom", "cursor_4c_TomTmp")
        ENDIF
        IF loc_nResult > 0 AND USED("cursor_4c_TomTmp")
            SELECT * FROM cursor_4c_TomTmp INTO CURSOR crSigCdTom READWRITE
            USE IN cursor_4c_TomTmp
        ELSE
            CREATE CURSOR crSigCdTom (Selec N(1), Codigos N(2), Descrs C(30))
        ENDIF
        SELECT crSigCdTom
        GO TOP

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarGradeComposicao - grd_composicao (filtro por materia-prima)
    * Colunas: 1=Caracteristica 2=Descricao 3=Qtd.Ini 4=Qtd.Fin 5=Apenas
    * 6=Grupo 7=Tipos (ColumnOrder do legado: 5,6,1,2,3,4,7)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarGradeComposicao()
        LOCAL loc_oPg, loc_oGrd, loc_nI

        loc_oPg = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_oPg.AddObject("grd_4c_Composicao", "Grid")
        loc_oGrd = loc_oPg.grd_4c_Composicao

        loc_oGrd.ColumnCount   = 7
        loc_oGrd.DeleteMark    = .F.
        loc_oGrd.RecordMark    = .F.
        loc_oGrd.ScrollBars    = 2
        loc_oGrd.Top           = 466
        loc_oGrd.Left          = 94
        loc_oGrd.Width         = 731
        loc_oGrd.Height        = 59
        loc_oGrd.GridLineColor = RGB(238, 238, 238)
        loc_oGrd.RecordSource  = "CsMatPrima"

        loc_oGrd.Column1.ControlSource = "CsMatPrima.mats"
        loc_oGrd.Column2.ControlSource = "CsMatPrima.dcompos"
        loc_oGrd.Column3.ControlSource = "CsMatPrima.qtd_inicial"
        loc_oGrd.Column4.ControlSource = "CsMatPrima.qtd_final"

        *-- Coluna 5 (Apenas): CheckBox AddObject + CurrentControl + Sparse
        loc_oGrd.Column5.AddObject("chk_4c_VerApenas", "CheckBox")
        loc_oGrd.Column5.chk_4c_VerApenas.Caption = ""
        loc_oGrd.Column5.chk_4c_VerApenas.Visible = .T.
        loc_oGrd.Column5.CurrentControl = "chk_4c_VerApenas"
        loc_oGrd.Column5.Sparse         = .F.
        loc_oGrd.Column5.ControlSource  = "CsMatPrima.apenas"

        loc_oGrd.Column6.ControlSource = "CsMatPrima.Cgrus"
        loc_oGrd.Column7.ControlSource = "CsMatPrima.Tipos"

        FOR loc_nI = 1 TO 7
            loc_oGrd.Columns(loc_nI).FontName = "Courier New"
            loc_oGrd.Columns(loc_nI).Header1.FontName  = "Tahoma"
            loc_oGrd.Columns(loc_nI).Header1.FontSize  = 8
            loc_oGrd.Columns(loc_nI).Header1.ForeColor = RGB(90, 90, 90)
        ENDFOR
        loc_oGrd.Column5.FontName = "Tahoma"

        loc_oGrd.Column1.Header1.Caption = "Caracter" + CHR(237) + "stica"
        loc_oGrd.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
        loc_oGrd.Column3.Header1.Caption = "Qtd. Inicial"
        loc_oGrd.Column4.Header1.Caption = "Qtd. Final"
        loc_oGrd.Column5.Header1.Caption = ""
        loc_oGrd.Column6.Header1.Caption = "Grupo"
        loc_oGrd.Column7.Header1.Caption = "Tipos"
        FOR loc_nI = 1 TO 4
            loc_oGrd.Columns(loc_nI).Header1.Alignment = 2
        ENDFOR

        loc_oGrd.Column5.ColumnOrder = 1
        loc_oGrd.Column6.ColumnOrder = 2
        loc_oGrd.Column1.ColumnOrder = 3
        loc_oGrd.Column2.ColumnOrder = 4
        loc_oGrd.Column3.ColumnOrder = 5
        loc_oGrd.Column4.ColumnOrder = 6
        loc_oGrd.Column7.ColumnOrder = 7

        *-- Column.Width por ULTIMO (RecordSource/ControlSource resetam para 90)
        loc_oGrd.Column1.Width = 118
        loc_oGrd.Column2.Width = 290
        loc_oGrd.Column3.Width = 80
        loc_oGrd.Column4.Width = 80
        loc_oGrd.Column5.Width = 15
        loc_oGrd.Column6.Width = 31
        loc_oGrd.Column7.Width = 80

        SELECT CsMatPrima
        GO TOP
        loc_oGrd.Refresh()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarGradeSelecao - grdTOpe (3 colunas) e grdCaracts (2 colunas):
    * Column1 = CheckBox de selecao ligado a <cursor>.Selec
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarGradeSelecao(par_cGrade, par_cCursor, par_nColunas)
        LOCAL loc_oPg, loc_oGrd, loc_nI, loc_cPrefixo

        loc_oPg = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_oPg.AddObject("grd_4c_" + par_cGrade, "Grid")
        loc_oGrd = EVALUATE("loc_oPg.grd_4c_" + par_cGrade)

        loc_oGrd.ColumnCount       = par_nColunas
        loc_oGrd.FontName          = "Tahoma"
        loc_oGrd.FontSize          = 8
        loc_oGrd.AllowHeaderSizing = .F.
        loc_oGrd.AllowRowSizing    = .F.
        loc_oGrd.DeleteMark        = .F.
        loc_oGrd.RecordMark        = .F.
        loc_oGrd.RowHeight         = 17
        loc_oGrd.ScrollBars        = 2
        loc_oGrd.GridLineColor     = RGB(238, 238, 238)
        IF par_cGrade == "grdTOpe"
            loc_oGrd.Top    = 530
            loc_oGrd.Left   = 116
            loc_oGrd.Width  = 360
            loc_oGrd.Height = 88
        ELSE
            loc_oGrd.Top    = 306
            loc_oGrd.Left   = 547
            loc_oGrd.Width  = 187
            loc_oGrd.Height = 156
        ENDIF
        loc_oGrd.RecordSource = par_cCursor
        loc_oGrd.ReadOnly     = .F.

        loc_cPrefixo = IIF(par_cGrade == "grdTOpe", "ChkTOpe", "ChkCaract")

        *-- Column1: CheckBox (AddObject ANTES de ControlSource)
        loc_oGrd.Column1.AddObject("chk_4c_Selec", "CheckBox")
        loc_oGrd.Column1.chk_4c_Selec.Caption = ""
        loc_oGrd.Column1.chk_4c_Selec.Visible = .T.
        loc_oGrd.Column1.CurrentControl = "chk_4c_Selec"
        loc_oGrd.Column1.ControlSource  = par_cCursor + ".Selec"
        loc_oGrd.Column2.ControlSource  = par_cCursor + ".Codigos"
        IF par_nColunas = 3
            loc_oGrd.Column3.ControlSource = par_cCursor + ".Descrs"
        ENDIF

        FOR loc_nI = 1 TO par_nColunas
            loc_oGrd.Columns(loc_nI).FontName   = IIF(loc_nI = 1, "Tahoma", "Courier New")
            loc_oGrd.Columns(loc_nI).FontSize   = 8
            loc_oGrd.Columns(loc_nI).Movable    = .F.
            loc_oGrd.Columns(loc_nI).Resizable  = .F.
            loc_oGrd.Columns(loc_nI).Header1.FontName  = "Tahoma"
            loc_oGrd.Columns(loc_nI).Header1.FontSize  = 8
            loc_oGrd.Columns(loc_nI).Header1.ForeColor = RGB(90, 90, 90)
            IF loc_nI > 1
                loc_oGrd.Columns(loc_nI).ReadOnly = .T.
            ENDIF
        ENDFOR

        loc_oGrd.Column1.Header1.Caption = ""
        IF par_nColunas = 3
            loc_oGrd.Column2.Header1.Caption = "C" + CHR(243) + "d"
            loc_oGrd.Column3.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
        ELSE
            loc_oGrd.Column2.Header1.Caption = "Caracter" + CHR(237) + "stica"
        ENDIF

        *-- ReadOnly/Sparse da COLUNA depois do ReadOnly do grid (propaga e sobrescreve)
        loc_oGrd.Column1.ReadOnly = .F.
        loc_oGrd.Column1.Sparse   = .F.

        *-- Column.Width por ULTIMO
        loc_oGrd.Column1.Width = 15
        IF par_nColunas = 3
            loc_oGrd.Column2.Width = 31
            loc_oGrd.Column3.Width = 290
        ELSE
            loc_oGrd.Column2.Width = 150
        ENDIF

        *-- Toggle por codigo (o nativo nao alterna): 4 handlers com NODEFAULT
        BINDEVENT(loc_oGrd.Column1.chk_4c_Selec, "KeyPress",  THIS, loc_cPrefixo + "KeyPress")
        BINDEVENT(loc_oGrd.Column1.chk_4c_Selec, "MouseUp",   THIS, loc_cPrefixo + "MouseUp")
        BINDEVENT(loc_oGrd.Column1.chk_4c_Selec, "MouseDown", THIS, loc_cPrefixo + "MouseDown")
        BINDEVENT(loc_oGrd.Column1.chk_4c_Selec, "Click",     THIS, loc_cPrefixo + "Click")

        SELECT (par_cCursor)
        GO TOP
        loc_oGrd.Refresh()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarSelecao - inverte <cursor>.Selec da linha corrente e repinta a grade
    *--------------------------------------------------------------------------
    PROCEDURE AlternarSelecao(par_cCursor, par_cGrade)
        LOCAL loc_oGrd

        IF USED(par_cCursor) AND !EOF(par_cCursor)
            SELECT (par_cCursor)
            REPLACE Selec WITH IIF(Selec = 0, 1, 0) IN (par_cCursor)
            loc_oGrd = EVALUATE("THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1.grd_4c_" + par_cGrade)
            loc_oGrd.Refresh()
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject.this_lConsultaExecutada = .F.
            ENDIF
            IF UPPER(par_cCursor) == "CRSIGCDTOM"
                THIS.AtualizarCamposOperacao(.F.)
            ENDIF
        ENDIF
        RETURN .T.
    ENDPROC

    *-- Handlers do CheckBox da grdTOpe (legado Check1: Click/MouseDown=NoDefault,
    *-- MouseUp=KeyPress(13), KeyPress 13/32 alterna)
    PROCEDURE ChkTOpeKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF INLIST(par_nKeyCode, 13, 32)
            THIS.AlternarSelecao("crSigCdTom", "grdTOpe")
            NODEFAULT
        ENDIF
    ENDPROC

    PROCEDURE ChkTOpeMouseUp(par_nButton, par_nShift, par_nXCoord, par_nYCoord)
        THIS.ChkTOpeKeyPress(13, 0)
        NODEFAULT
    ENDPROC

    PROCEDURE ChkTOpeMouseDown(par_nButton, par_nShift, par_nXCoord, par_nYCoord)
        NODEFAULT
    ENDPROC

    PROCEDURE ChkTOpeClick()
        NODEFAULT
    ENDPROC

    *-- Handlers do CheckBox da grdCaracts
    PROCEDURE ChkCaractKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF INLIST(par_nKeyCode, 13, 32)
            THIS.AlternarSelecao("crSigCrRap", "grdCaracts")
            NODEFAULT
        ENDIF
    ENDPROC

    PROCEDURE ChkCaractMouseUp(par_nButton, par_nShift, par_nXCoord, par_nYCoord)
        THIS.ChkCaractKeyPress(13, 0)
        NODEFAULT
    ENDPROC

    PROCEDURE ChkCaractMouseDown(par_nButton, par_nShift, par_nXCoord, par_nYCoord)
        NODEFAULT
    ENDPROC

    PROCEDURE ChkCaractClick()
        NODEFAULT
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoesConsulta - grp_operacao da Pag_Consulta: Consultar/Encerrar
    * (Left/Top/Width/Height/Picture/Caption transcritos do SCX)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoesConsulta()
        LOCAL loc_oCnt, loc_cIcones

        loc_oCnt    = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
        loc_cIcones = gc_4c_CaminhoFramework + "imagens\"

        loc_oCnt.AddObject("cmd_4c_Consultar", "CommandButton")
        loc_oCnt.cmd_4c_Consultar.Top         = 5
        loc_oCnt.cmd_4c_Consultar.Left        = 12
        loc_oCnt.cmd_4c_Consultar.Width       = 75
        loc_oCnt.cmd_4c_Consultar.Height      = 75
        loc_oCnt.cmd_4c_Consultar.FontName    = "Comic Sans MS"
        loc_oCnt.cmd_4c_Consultar.FontSize    = 8
        loc_oCnt.cmd_4c_Consultar.FontBold    = .T.
        loc_oCnt.cmd_4c_Consultar.FontItalic  = .T.
        loc_oCnt.cmd_4c_Consultar.ForeColor   = RGB(90, 90, 90)
        loc_oCnt.cmd_4c_Consultar.BackColor   = RGB(255, 255, 255)
        loc_oCnt.cmd_4c_Consultar.Themes      = .F.
        loc_oCnt.cmd_4c_Consultar.WordWrap    = .T.
        loc_oCnt.cmd_4c_Consultar.Picture     = loc_cIcones + "cadastro_procurar_60.jpg"
        loc_oCnt.cmd_4c_Consultar.Caption     = "\<Consultar"
        loc_oCnt.cmd_4c_Consultar.ToolTipText = "Consultar Usando os Filtros Informados"

        loc_oCnt.AddObject("cmd_4c_Encerrar", "CommandButton")
        loc_oCnt.cmd_4c_Encerrar.Top         = 5
        loc_oCnt.cmd_4c_Encerrar.Left        = 87
        loc_oCnt.cmd_4c_Encerrar.Width       = 75
        loc_oCnt.cmd_4c_Encerrar.Height      = 75
        loc_oCnt.cmd_4c_Encerrar.FontName    = "Comic Sans MS"
        loc_oCnt.cmd_4c_Encerrar.FontSize    = 8
        loc_oCnt.cmd_4c_Encerrar.FontBold    = .T.
        loc_oCnt.cmd_4c_Encerrar.FontItalic  = .T.
        loc_oCnt.cmd_4c_Encerrar.ForeColor   = RGB(90, 90, 90)
        loc_oCnt.cmd_4c_Encerrar.BackColor   = RGB(255, 255, 255)
        loc_oCnt.cmd_4c_Encerrar.Themes      = .F.
        loc_oCnt.cmd_4c_Encerrar.WordWrap    = .T.
        loc_oCnt.cmd_4c_Encerrar.Picture     = loc_cIcones + "cadastro_sair_60.jpg"
        loc_oCnt.cmd_4c_Encerrar.Cancel      = .T.
        loc_oCnt.cmd_4c_Encerrar.Caption     = "Encerrar"
        loc_oCnt.cmd_4c_Encerrar.ToolTipText = "[ESC] Sair"

        BINDEVENT(loc_oCnt.cmd_4c_Consultar, "Click", THIS, "BtnConsultarClick")
        BINDEVENT(loc_oCnt.cmd_4c_Encerrar,  "Click", THIS, "BtnEncerrarClick")
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoesRetorno - grp_operacao da Pag_Resultado: Retornar
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoesRetorno()
        LOCAL loc_oCnt

        loc_oCnt = THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao

        loc_oCnt.AddObject("cmd_4c_Retornar", "CommandButton")
        loc_oCnt.cmd_4c_Retornar.Top         = 5
        loc_oCnt.cmd_4c_Retornar.Left        = 5
        loc_oCnt.cmd_4c_Retornar.Width       = 75
        loc_oCnt.cmd_4c_Retornar.Height      = 75
        loc_oCnt.cmd_4c_Retornar.FontName    = "Comic Sans MS"
        loc_oCnt.cmd_4c_Retornar.FontSize    = 8
        loc_oCnt.cmd_4c_Retornar.FontBold    = .T.
        loc_oCnt.cmd_4c_Retornar.FontItalic  = .T.
        loc_oCnt.cmd_4c_Retornar.ForeColor   = RGB(90, 90, 90)
        loc_oCnt.cmd_4c_Retornar.BackColor   = RGB(255, 255, 255)
        loc_oCnt.cmd_4c_Retornar.Themes      = .F.
        loc_oCnt.cmd_4c_Retornar.WordWrap    = .T.
        loc_oCnt.cmd_4c_Retornar.Picture     = gc_4c_CaminhoFramework + "imagens\geral_seta_esq_60.jpg"
        loc_oCnt.cmd_4c_Retornar.Cancel      = .T.
        loc_oCnt.cmd_4c_Retornar.Caption     = "Retornar"
        loc_oCnt.cmd_4c_Retornar.ToolTipText = "Retornar"

        BINDEVENT(loc_oCnt.cmd_4c_Retornar, "Click", THIS, "BtnCancelarClick")
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarRotuloFiltro - Label da classe say do legado: Alignment = 0 (ou o
    * declarado), AutoSize = .F. com Width/Height do SCX, fundo transparente.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarRotuloFiltro(par_oPg, par_cNome, par_cCaption, par_nTop, par_nLeft, par_nWidth, par_nHeight, par_nAlinha)
        LOCAL loc_oCtl

        par_oPg.AddObject(par_cNome, "Label")
        loc_oCtl = EVALUATE("par_oPg." + par_cNome)
        loc_oCtl.FontName  = "Tahoma"
        loc_oCtl.FontSize  = 8
        loc_oCtl.AutoSize  = .F.
        loc_oCtl.WordWrap  = .F.
        loc_oCtl.Alignment = IIF(VARTYPE(par_nAlinha) = "N", par_nAlinha, 0)
        loc_oCtl.BackStyle = 0
        loc_oCtl.ForeColor = RGB(90, 90, 90)
        loc_oCtl.Caption   = par_cCaption
        loc_oCtl.Top       = par_nTop
        loc_oCtl.Left      = par_nLeft
        loc_oCtl.Width     = par_nWidth
        loc_oCtl.Height    = IIF(par_nHeight > 0, par_nHeight, 15)
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarCampoFiltro - TextBox do filtro (fwget/textbox do legado):
    * Tahoma 8, borda 1, SpecialEffect 1, ForeColor 90,90,90.
    * MaxLength so para campo caractere (comprimento declarado no SCX).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarCampoFiltro(par_oPg, par_cNome, par_nTop, par_nLeft, par_nWidth, par_nHeight, par_cFormat, par_cMask, par_nMaxLen, par_xValor, par_nAlinha)
        LOCAL loc_oCtl

        par_oPg.AddObject(par_cNome, "TextBox")
        loc_oCtl = EVALUATE("par_oPg." + par_cNome)
        loc_oCtl.FontName      = "Tahoma"
        loc_oCtl.FontSize      = 8
        loc_oCtl.BorderStyle   = 1
        loc_oCtl.SpecialEffect = 1
        loc_oCtl.BackStyle     = 1
        loc_oCtl.BackColor     = RGB(255, 255, 255)
        loc_oCtl.ForeColor     = RGB(90, 90, 90)
        loc_oCtl.Alignment     = IIF(VARTYPE(par_nAlinha) = "N", par_nAlinha, 0)
        loc_oCtl.Value         = par_xValor
        IF !EMPTY(par_cMask)
            loc_oCtl.InputMask = par_cMask
        ENDIF
        IF !EMPTY(par_cFormat)
            loc_oCtl.Format = par_cFormat
        ENDIF
        IF VARTYPE(par_xValor) = "C" AND par_nMaxLen > 0
            loc_oCtl.MaxLength = par_nMaxLen
        ENDIF
        loc_oCtl.Top    = par_nTop
        loc_oCtl.Left   = par_nLeft
        loc_oCtl.Width  = par_nWidth
        loc_oCtl.Height = par_nHeight
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposFiltro1 - Filtro.Principal, parte 1 (primeira metade dos
    * controles, na ordem do SCX): grupo/subgrupo, cor, empresa/conta, peso,
    * descricao, produto, equivalente, linha/colecao, periodos e os OptionGroups
    * OptTpDtCad/OptOperacao/OptTpData/OptPagamento. Tops/Lefts do SCX sem
    * compensacao. Rotulos criados ANTES do campo vizinho; get_ContaO e
    * get_NContaO nascem ocultos (Init legado). A segunda metade: Fase 6.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposFiltro1()
        LOCAL loc_oPg, loc_cAte, loc_cA

        loc_oPg  = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_cAte = "at" + CHR(233)
        loc_cA   = CHR(224)

        *-- sh_Refs: linha separadora (Shape nao tem ForeColor)
        loc_oPg.AddObject("shp_4c_Sh_Refs", "Shape")
        loc_oPg.shp_4c_Sh_Refs.Top           = 527
        loc_oPg.shp_4c_Sh_Refs.Left          = 6
        loc_oPg.shp_4c_Sh_Refs.Width         = 981
        loc_oPg.shp_4c_Sh_Refs.Height        = 1
        loc_oPg.shp_4c_Sh_Refs.BackStyle     = 0
        loc_oPg.shp_4c_Sh_Refs.BorderStyle   = 1
        loc_oPg.shp_4c_Sh_Refs.BorderWidth   = 2
        loc_oPg.shp_4c_Sh_Refs.Curvature     = 0
        loc_oPg.shp_4c_Sh_Refs.SpecialEffect = 0

        *-- Grupo / Subgrupo / Grande Grupo
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label9", "Grupo :", 184, 53, 38, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Gde", 180, 94, 35, 23, "!K", "", 3, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__cd_grupo", 180, 140, 35, 23, "K!", "", 3, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__ds_grupo", 180, 177, 208, 23, "K!", "", 20, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label11", "Subgrupo :", 209, 36, 55, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__cd_sgrupo", 205, 94, 52, 23, "K!", "", 6, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__ds_sgrupo", 205, 149, 236, 23, "K!", "", 20, "")

        *-- Cor
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label13", "Cor :", 233, 65, 26, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Cor", 230, 94, 52, 23, "", "", 0, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_DCor", 230, 149, 236, 23, "", "", 0, "")

        *-- Empresa / Grupo contabil / Conta
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_DEmps", 397, 127, 360, 21, "K!", "", 50, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__Grupo", 420, 94, 80, 21, "K!", "", 10, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__NGrupo", 420, 176, 311, 21, "K!", "", 50, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Conta", 443, 94, 80, 21, "K!", "", 10, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_NConta", 443, 176, 311, 21, "K!", "", 50, "")

        *-- Conta da operacao (ocultos ate escolher a operacao - Init legado)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__ContaO", 626, 118, 80, 23, "K!", "", 10, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__NContaO", 626, 348, 346, 23, "K!", "", 50, "")
        loc_oPg.txt_4c__ContaO.Visible  = .F.
        loc_oPg.txt_4c__NContaO.Visible = .F.

        *-- Peso medio
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_peso", "Peso M" + CHR(233) + "dio :", 187, 424, 63, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__peso_inicial", 182, 490, 112, 23, "K999,999.99", "999,999.99", 0, 0, 3)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_peso_a", loc_cAte, 188, 605, 18, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__peso_final", 182, 628, 108, 23, "K999,999.99", "999,999.99", 0, 0, 3)

        *-- Marca todos os tipos de operacao (sobre o cabecalho da grdTOpe)
        loc_oPg.AddObject("chk_4c_Ck_MarcaTOpe", "CheckBox")
        loc_oPg.chk_4c_Ck_MarcaTOpe.Caption   = ""
        loc_oPg.chk_4c_Ck_MarcaTOpe.Value     = 0
        loc_oPg.chk_4c_Ck_MarcaTOpe.Alignment = 0
        loc_oPg.chk_4c_Ck_MarcaTOpe.AutoSize  = .F.
        loc_oPg.chk_4c_Ck_MarcaTOpe.BackStyle = 0
        loc_oPg.chk_4c_Ck_MarcaTOpe.Top       = 532
        loc_oPg.chk_4c_Ck_MarcaTOpe.Left      = 118
        loc_oPg.chk_4c_Ck_MarcaTOpe.Width     = 13
        loc_oPg.chk_4c_Ck_MarcaTOpe.Height    = 16

        *-- Descricao / Descritivo
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_descricao", "Descri" + CHR(231) + CHR(227) + "o :", 111, 36, 55, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__descricao", 107, 94, 291, 23, "K!", "", 40, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label12", "Descritivo :", 136, 35, 56, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Descritivo", 132, 94, 291, 23, "K!", "", 40, "")

        *-- Produto inicial/final
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_produto", "\<Produto :", 87, 44, 47, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__produto_inicial", 83, 94, 126, 22, "K!", "", 14, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_produto_a", loc_cAte, 87, 230, 18, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__produto_final", 83, 259, 126, 23, "K!", "", 14, "")

        *-- Equivalente / Cod. Barras (rotulo; campo na Fase 6)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label10", "Equivalente :", 87, 422, 65, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Equivalente", 84, 490, 112, 23, "K!", "", 14, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label5", "C" + CHR(243) + "d. Barras :", 112, 421, 66, 15)

        *-- Linha / Grupo de Vendas
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label16", "\<Linha :", 137, 453, 34, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Lin", 134, 490, 112, 23, "K", "", 10, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label1", loc_cAte, 138, 605, 18, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Lin2", 134, 628, 108, 23, "K", "", 10, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label2", "Grupo de Vendas :", 162, 396, 91, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Col", 159, 490, 112, 21, "K", "", 10, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label4", loc_cAte, 163, 605, 18, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Col1", 159, 628, 108, 21, "K", "", 10, "")

        *-- Periodos (alteracao/inclusao e operacao)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label25", "Per" + CHR(237) + "odo :", 284, 442, 45, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_DtAltI", 281, 490, 84, 23, "K", "", 0, {})
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label26", loc_cAte, 285, 577, 18, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_DtAltF", 281, 600, 80, 23, "K", "", 0, {})
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_periodo", "Dt Opera" + CHR(231) + CHR(227) + "o : ", 561, 494, 121, 17, 1)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__dt_inicial", 556, 618, 80, 25, "K", "", 0, {})
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_periodo_a", loc_cA, 560, 704, 8, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__dt_final", 556, 716, 80, 25, "K", "", 0, {})

        *-- Situacao / Imagem (rotulos; combos entram na Fase 6)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label3", " Situa" + CHR(231) + CHR(227) + "o :", 88, 625, 53, 15)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label14", "Imagem :", 113, 631, 47, 15)

        *-- OptionGroups (legenda, ordem e Left/Top dos botoes transcritos do SCX)
        loc_oPg.AddObject("obj_4c_OptTpDtCad", "OptionGroup")
        WITH loc_oPg.obj_4c_OptTpDtCad
            .ButtonCount   = 2
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 0
            .Top           = 281
            .Left          = 687
            .Width         = 81
            .Height        = 24
            .ToolTipText   = "Considera a data da Altera" + CHR(231) + CHR(227) + "o ou Data de Inclus" + CHR(227) + "o do Produto"
            WITH .Buttons(1)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Alt"
                .Left      = 3
                .Top       = 3
                .Width     = 31
                .Height    = 16
                .AutoSize  = .F.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            WITH .Buttons(2)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Incl"
                .Left      = 41
                .Top       = 3
                .Width     = 38
                .Height    = 16
                .AutoSize  = .F.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            .Value = 1
        ENDWITH

        loc_oPg.AddObject("obj_4c_OptOperacao", "OptionGroup")
        WITH loc_oPg.obj_4c_OptOperacao
            .ButtonCount   = 3
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 0
            .Top           = 580
            .Left          = 615
            .Width         = 227
            .Height        = 24
            WITH .Buttons(1)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Pendentes"
                .Left      = 3
                .Top       = 3
                .Width     = 69
                .Height    = 17
                .AutoSize  = .F.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            WITH .Buttons(2)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Baixados"
                .Left      = 85
                .Top       = 3
                .Width     = 61
                .Height    = 17
                .AutoSize  = .F.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            WITH .Buttons(3)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Todos"
                .Left      = 169
                .Top       = 3
                .Width     = 54
                .Height    = 17
                .AutoSize  = .F.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            .Value = 1
        ENDWITH

        loc_oPg.AddObject("obj_4c_OptTpData", "OptionGroup")
        WITH loc_oPg.obj_4c_OptTpData
            .ButtonCount   = 2
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 0
            .Top           = 557
            .Left          = 800
            .Width         = 187
            .Height        = 24
            WITH .Buttons(1)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Dt Opera" + CHR(231) + CHR(227) + "o"
                .Left      = 3
                .Top       = 3
                .Width     = 95
                .Height    = 17
                .AutoSize  = .F.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            WITH .Buttons(2)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Dt Entrega"
                .Left      = 103
                .Top       = 3
                .Width     = 80
                .Height    = 16
                .AutoSize  = .F.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            .Value = 1
        ENDWITH

        loc_oPg.AddObject("obj_4c_OptPagamento", "OptionGroup")
        WITH loc_oPg.obj_4c_OptPagamento
            .ButtonCount   = 3
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 0
            .Top           = 595
            .Left          = 615
            .Width         = 227
            .Height        = 24
            WITH .Buttons(1)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Pagos"
                .Left      = 3
                .Top       = 3
                .Width     = 47
                .Height    = 17
                .AutoSize  = .F.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            WITH .Buttons(2)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "N" + CHR(227) + "o Pagos"
                .Left      = 85
                .Top       = 3
                .Width     = 69
                .Height    = 17
                .AutoSize  = .F.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            WITH .Buttons(3)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Todos"
                .Left      = 169
                .Top       = 3
                .Width     = 54
                .Height    = 17
                .AutoSize  = .F.
                .ForeColor = RGB(90, 90, 90)
            ENDWITH
            .Value = 3
        ENDWITH

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarGrupoOpcoes - OptionGroup do filtro. par_cDefs = botoes separados
    * por ";" e campos por "|": Caption|Left|Top|Width|Height (transcritos do
    * SCX). A ORDEM dos botoes eh o VALOR do grupo (OptionN = N).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarGrupoOpcoes(par_oPg, par_cNome, par_nTop, par_nLeft, par_nWidth, par_nHeight, par_nValor, par_cDefs)
        LOCAL loc_oGrp, loc_oBtn, loc_nN, loc_nI, loc_cItem
        LOCAL laItens[1]

        loc_nN = ALINES(laItens, par_cDefs, 1, ";")

        par_oPg.AddObject(par_cNome, "OptionGroup")
        loc_oGrp = EVALUATE("par_oPg." + par_cNome)
        loc_oGrp.ButtonCount   = loc_nN
        loc_oGrp.BackStyle     = 0
        loc_oGrp.BorderStyle   = 0
        loc_oGrp.SpecialEffect = 0
        loc_oGrp.Top           = par_nTop
        loc_oGrp.Left          = par_nLeft
        loc_oGrp.Width         = par_nWidth
        loc_oGrp.Height        = par_nHeight

        FOR loc_nI = 1 TO loc_nN
            loc_cItem = laItens[loc_nI]
            loc_oBtn  = loc_oGrp.Buttons(loc_nI)
            loc_oBtn.FontName  = "Tahoma"
            loc_oBtn.FontSize  = 8
            loc_oBtn.BackStyle = 0
            loc_oBtn.AutoSize  = .F.
            loc_oBtn.ForeColor = RGB(90, 90, 90)
            loc_oBtn.Caption   = GETWORDNUM(loc_cItem, 1, "|")
            loc_oBtn.Left      = VAL(GETWORDNUM(loc_cItem, 2, "|"))
            loc_oBtn.Top       = VAL(GETWORDNUM(loc_cItem, 3, "|"))
            loc_oBtn.Width     = VAL(GETWORDNUM(loc_cItem, 4, "|"))
            loc_oBtn.Height    = VAL(GETWORDNUM(loc_cItem, 5, "|"))
        ENDFOR

        loc_oGrp.Value = par_nValor
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposFiltro2 - Filtro.Principal, parte 2 (segunda metade dos
    * controles do SCX): codigo de barras, situacao/imagem, equivalentes,
    * fornecedor/referencia, lista de precos/promocao, faixas de custo/estimado/
    * venda com moeda, empresa/operacao/conta da operacao/CPF, dimensoes,
    * produto web, De/Por, modelo, classificacao, colecao/categoria/tamanho,
    * localizacao, pedra principal, cod. pai/macro e Off. Tops/Lefts do SCX sem
    * compensacao; rotulo SEMPRE criado antes do campo vizinho. Controles que
    * o Init legado esconde (conta da operacao, CPF, conjuge, "Conta :" do
    * Say_Conta) nascem ocultos e estao na lista de flutuantes do
    * TornarControlesVisiveis.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposFiltro2()
        LOCAL loc_oPg, loc_cAte, loc_cIcones

        loc_oPg     = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_cAte    = "at" + CHR(233)
        loc_cIcones = gc_4c_CaminhoFramework + "imagens\"

        *-- Cod. Barras (rotulo Label5 criado na parte 1)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Barra", 109, 490, 112, 23, "KT", "999999999999999", 14, 0, 3)

        *-- Situacao / Imagem (itens com a MESMA largura de 8 chars do legado)
        loc_oPg.AddObject("cbo_4c_CmbSituas", "ComboBox")
        WITH loc_oPg.cbo_4c_CmbSituas
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Style       = 2
            .BorderStyle = 1
            .ForeColor   = RGB(90, 90, 90)
            .Top         = 84
            .Left        = 681
            .Width       = 98
            .Height      = 23
            .AddItem("Ativos  ")
            .AddItem("Inativos")
            .AddItem("Ambos   ")
            .Value       = "Ambos   "
        ENDWITH
        loc_oPg.AddObject("cbo_4c_CmbImagem", "ComboBox")
        WITH loc_oPg.cbo_4c_CmbImagem
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Style       = 2
            .BorderStyle = 1
            .ForeColor   = RGB(90, 90, 90)
            .Top         = 109
            .Left        = 681
            .Width       = 98
            .Height      = 23
            .AddItem("c/Imagem")
            .AddItem("s/Imagem")
            .AddItem("Ambos   ")
            .Value       = "Ambos   "
        ENDWITH

        *-- Equivalentes (CheckBox sem legenda) e barra "/" do Grupo/Subgrupo
        loc_oPg.AddObject("chk_4c_ChkEquivalentes", "CheckBox")
        WITH loc_oPg.chk_4c_ChkEquivalentes
            .Caption   = ""
            .Value     = 0
            .Alignment = 0
            .AutoSize  = .F.
            .BackStyle = 0
            .Top       = 87
            .Left      = 607
            .Width     = 18
            .Height    = 17
        ENDWITH
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label8", "/", 181, 131, 9, 20)
        loc_oPg.lbl_4c_Label8.FontName = "Verdana"
        loc_oPg.lbl_4c_Label8.FontSize = 12

        *-- Ref. Fornecedor (inicial/final) e tipo da referencia
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_ref_fornecedor", "Ref. Fornecedor :", 377, 3, 88, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__ref_fornecedor", 374, 94, 115, 21, "K!", "", 20, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label17", loc_cAte, 377, 214, 18, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_ReffsF", 374, 237, 115, 21, "K!", "", 20, "")
        loc_oPg.txt_4c_ReffsF.Enabled = .F.
        THIS.AdicionarGrupoOpcoes(loc_oPg, "obj_4c_Opt_TpReffs", 374, 354, 187, 23, 3, ;
            "Similar|5|3|48|17;Faixa|65|3|44|15;Id" + CHR(234) + "ntica|118|3|57|15")

        *-- Fornecedor
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_fornecedor", "Fornecedor :", 354, 27, 64, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__ds_fornecedor", 351, 177, 311, 21, "K!", "", 40, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__cd_fornecedor", 351, 94, 80, 21, "K!", "", 10, "")

        *-- Lista de precos / Promocao
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label6", "Lista de Pre" + CHR(231) + "os :", 307, 10, 81, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Lista", 305, 94, 239, 21, "K!", "", 30, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label7", "Promo" + CHR(231) + CHR(227) + "o :", 331, 35, 56, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__promo", 328, 94, 239, 21, "K!", "", 25, "")

        *-- Preco de custo / Valor estimado / Preco de venda (inicial, final, moeda)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_preco_custo", "Pre" + CHR(231) + "o de Custo :", 211, 405, 82, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__custo_inicial", 207, 490, 112, 23, "K9,999,999.999", "9,999,999.999", 0, 0, 3)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_preco_custo_a", loc_cAte, 212, 605, 18, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__custo_final", 207, 628, 108, 23, "K9,999,999.999", "9,999,999.999", 0, 0, 3)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__moe_custo", 207, 739, 31, 23, "K!", "", 3, "")

        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_vl_estimado", "Valor Estimado :", 235, 408, 79, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__estimado_inicial", 232, 490, 112, 23, "K9,999,999.99", "9,999,999.99", 0, 0, 3)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_vl_estimado_a", loc_cAte, 236, 605, 18, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__estimado_final", 232, 628, 108, 23, "K9,999,999.99", "9,999,999.99", 0, 0, 3)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__moe_estimado", 232, 739, 31, 23, "K!", "", 3, "")

        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_preco_venda", "Pre" + CHR(231) + "o de Venda :", 260, 403, 84, 15)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_preco_venda_a", loc_cAte, 261, 605, 18, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__venda_inicial", 257, 490, 112, 23, "K9,999,999.99", "9,999,999.99", 0, 0, 3)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__venda_final", 257, 628, 108, 23, "K9,999,999.99", "9,999,999.99", 0, 0, 3)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__moe_venda", 257, 739, 31, 23, "K!", "", 3, "")

        *-- Empresa / Grupo e Conta contabeis (rotulos; campos na parte 1)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_TxtPedido", "Empresa :", 400, 41, 50, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Emps", 397, 94, 31, 21, "", "", 3, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c__Conta", "Conta :", 446, 53, 38, 15)
        loc_oPg.lbl_4c__Conta.Visible = .F.
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label18", "Grupo :", 423, 53, 38, 15)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_composicao", " Composi" + CHR(231) + CHR(227) + "o :", 467, 22, 69, 15)

        *-- Descricao completa
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label19", "Completa :", 160, 37, 54, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_DCompl", 157, 94, 291, 21, "K!", "", 25, "")

        *-- Operacao: tipo, empresa, codigo e item
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_LabelTipoOper", "Tipo de Opera" + CHR(231) + CHR(227) + "o :", 533, 19, 94, 15)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_LabelOperacao", "Opera" + CHR(231) + CHR(227) + "o :", 533, 559, 56, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_EmpsO", 531, 618, 31, 23, "", "", 3, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Operacao", 531, 652, 151, 23, "", "", 20, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Operacaoi", 531, 805, 55, 23, "K", "999999", 6, 0, 3)

        *-- Conta da operacao: rotulo, CPF e botao Conjuge (ocultos ate escolher a operacao)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label20", "Conta :", 628, 75, 38, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_CPF", 626, 200, 146, 23, "", "XXXXXXXXXXXXXXXXXXXX", 20, "")
        loc_oPg.txt_4c_CPF.Visible = .F.

        loc_oPg.AddObject("cmd_4c_Conjuge", "CommandButton")
        WITH loc_oPg.cmd_4c_Conjuge
            .Top         = 607
            .Left        = 694
            .Width       = 50
            .Height      = 50
            .Caption     = ""
            .Themes      = .T.
            .Picture     = loc_cIcones + "geral_usuarios_26.jpg"
            .DisabledPicture = loc_cIcones + "geral_usuarios_26.jpg"
            .ToolTipText = "Procurar Conta Por C" + CHR(244) + "njuge"
            .Visible     = .F.
        ENDWITH

        *-- Itens / Pagamentos (rotulos dos OptionGroups da parte 1)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label21", "Itens :", 583, 581, 34, 15)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label23", "Pagamentos :", 598, 547, 68, 15)

        *-- Dimensao (profundidade / altura / comprimento)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label27", "Dimens" + CHR(227) + "o :", 205, 813, 55, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__tamps", 205, 870, 58, 21, "", "999.99", 6, 0)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_LblProfundidade", "p", 205, 930, 8, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__tamas", 229, 870, 58, 21, "", "999.99", 6, 0)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_LblAltura", "a", 229, 930, 8, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__tamcs", 252, 870, 58, 21, "", "999.99", 6, 0)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_LblComprimento", "c", 255, 930, 7, 15)

        *-- Produto Web
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label29", "Produto Web :", 348, 796, 72, 15)
        THIS.AdicionarGrupoOpcoes(loc_oPg, "obj_4c_OptWebs", 344, 869, 132, 52, 5, ;
            "Sim|0|5|38|15;N" + CHR(227) + "o|0|21|38|15;S" + CHR(243) + " Valor|41|5|70|17;" + ;
            "S" + CHR(243) + " Estoque|41|21|89|17;Todos|0|37|47|15")

        *-- Cod. Pai / Cod. Macro / Pedra Principal
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label37", "Cod. Pai :", 279, 819, 49, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Conjunto", 275, 870, 52, 23, "", "", 6, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label52", "Cod. Macro :", 304, 804, 64, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_CodMacro", 300, 870, 52, 22, "", "", 6, "", 3)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label33", "\<Pedra Principal :", 86, 789, 79, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_PedPrincs", 83, 870, 108, 23, "K", "", 10, "")

        *-- Colecao / Categoria
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label30", "Cole" + CHR(231) + CHR(227) + "o :", 283, 44, 47, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_DCategoria", 280, 160, 225, 23, "", "", 0, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Categoria", 280, 94, 63, 23, "", "", 0, "")

        *-- Tamanho
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label31", "Tamanho :", 257, 38, 53, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__dTam", 255, 149, 236, 23, "", "", 0, "")
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Tam", 255, 94, 52, 23, "", "", 0, "")

        *-- Localizacao
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label32", "Localiza" + CHR(231) + CHR(227) + "o :", 161, 805, 63, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_Locals", 158, 870, 86, 21, "K!", "", 10, "", 3)

        *-- Faixa de valor / Modelo (inicial e final) / Classificacao
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label15", "Faixa Valor :", 137, 806, 62, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_FxPreco", 133, 870, 108, 23, "K!", "", 15, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label22", "Modelo :", 112, 825, 43, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_CodFinP", 108, 870, 35, 23, "K", "", 3, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label24", loc_cAte, 112, 918, 18, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c_CodFinPF", 108, 943, 35, 23, "K", "", 3, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label28", "Classifica" + CHR(231) + CHR(227) + "o :", 185, 798, 70, 15)
        THIS.AdicionarCampoFiltro(loc_oPg, "txt_4c__cClass", 181, 870, 35, 23, "K!", "", 3, "")

        *-- Off e De/Por
        loc_oPg.AddObject("chk_4c_ChkOff", "CheckBox")
        WITH loc_oPg.chk_4c_ChkOff
            .FontName  = "Tahoma"
            .Caption   = "Off"
            .Value     = 0
            .Alignment = 0
            .AutoSize  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Top       = 398
            .Left      = 871
            .Width     = 40
            .Height    = 17
        ENDWITH
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label34", "De/Por :", 327, 826, 42, 15)
        THIS.AdicionarGrupoOpcoes(loc_oPg, "obj_4c_OptDePor", 323, 863, 135, 25, 2, ;
            "Sim|5|5|36|15;Ambos|81|5|50|15;N" + CHR(227) + "o|42|5|37|15")

        *-- Cursor do filtro de composicao e valor inicial dos numericos
        loc_oPg.txt_4c__custo_inicial.Value = 0
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarLimparFiltros - Pag_Consulta.Commandgroup1 (Top 36 / Left 804,
    * 40x40, Folder13.ico, "Limpar os Campos dos Filtros"). Fica na Page1 do
    * PageFrame externo e vai para frente: o PageFrame Filtro cobre essa area.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarLimparFiltros()
        LOCAL loc_oPg1

        loc_oPg1 = THIS.pgf_4c_Paginas.Page1
        loc_oPg1.AddObject("cmd_4c_Limpar", "CommandButton")
        WITH loc_oPg1.cmd_4c_Limpar
            .Top         = 36
            .Left        = 804
            .Width       = 40
            .Height      = 40
            .Caption     = ""
            .BackColor   = RGB(255, 255, 255)
            .Themes      = .T.
            .Picture     = gc_4c_CaminhoIcones + "Folder13.ico"
            .DisabledPicture = gc_4c_CaminhoIcones + "Folder13.ico"
            .ToolTipText = "Limpar os Campos dos Filtros"
            *-- legado: Command1.Top/Left = 120 dentro de um CommandGroup 40x40
            *-- -> o botao fica recortado e nunca aparece; so eh acionado por
            *-- codigo (Command1.Click() no retorno). Mantido oculto.
            .Visible     = .F.
        ENDWITH
        BINDEVENT(loc_oPg1.cmd_4c_Limpar, "Click", THIS, "BtnLimparClick")
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnLimparClick - legado Pag_Consulta.Commandgroup1.Command1.Click: zera os
    * campos do filtro (a lista de campos eh a do legado: Get_Gde/linha/colecao
    * entram, periodos de alteracao NAO), restaura as opcoes padrao e reexibe os
    * campos de periodo/operacao, e esvazia crFilOper.
    *--------------------------------------------------------------------------
    PROCEDURE BtnLimparClick()
        LOCAL loc_oPg

        loc_oPg = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1

        WITH loc_oPg
            .txt_4c__produto_inicial.Value = ""
            .txt_4c__produto_final.Value   = ""
            .txt_4c__descricao.Value       = ""
            .txt_4c_Barra.Value            = 0
            .txt_4c_Gde.Value              = ""
            .txt_4c__cd_grupo.Value        = ""
            .txt_4c__ds_grupo.Value        = ""
            .txt_4c__cd_sgrupo.Value       = ""
            .txt_4c__ds_sgrupo.Value       = ""
            .txt_4c_Lin.Value              = ""
            .txt_4c_Lin2.Value             = ""
            .txt_4c_Col.Value              = ""
            .txt_4c_Col1.Value             = ""
            .txt_4c__peso_inicial.Value    = 0
            .txt_4c__peso_final.Value      = 0
            .cbo_4c_CmbSituas.Value        = "Ambos   "
            .cbo_4c_CmbImagem.Value        = "Ambos   "
            .txt_4c_Cor.Value              = ""
            .txt_4c_DCor.Value             = ""
            .txt_4c_Tam.Value              = ""
            .txt_4c__dTam.Value            = ""
            .txt_4c_Categoria.Value        = ""
            .txt_4c_DCategoria.Value       = ""
            .txt_4c_Locals.Value           = ""
            .txt_4c_Equivalente.Value      = ""
            .txt_4c_CodFinP.Value          = ""
            .txt_4c_CodFinPF.Value         = ""
            .txt_4c_Descritivo.Value       = ""
            .txt_4c__cClass.Value          = ""
            .obj_4c_OptWebs.Value          = 5
            .obj_4c_OptDePor.Value         = 2
            .txt_4c__ref_fornecedor.Value  = ""
            .txt_4c_ReffsF.Value           = ""
            .obj_4c_Opt_TpReffs.Value      = 3
            .txt_4c__promo.Value           = ""
            .txt_4c__venda_inicial.Value   = 0
            .txt_4c__venda_final.Value     = 0
            .txt_4c__moe_venda.Value       = ""
            .txt_4c__cd_fornecedor.Value   = ""
            .txt_4c__ds_fornecedor.Value   = ""
            .txt_4c__custo_inicial.Value   = 0
            .txt_4c__custo_final.Value     = 0
            .txt_4c__moe_custo.Value       = ""
            .txt_4c__estimado_inicial.Value = 0
            .txt_4c__estimado_final.Value  = 0
            .txt_4c__moe_estimado.Value    = ""
            .txt_4c_Emps.Value             = ""
            .txt_4c_DEmps.Value            = ""
            .txt_4c__Grupo.Value           = ""
            .txt_4c__NGrupo.Value          = ""
            .txt_4c_Conta.Value            = ""
            .txt_4c_NConta.Value           = ""
            .txt_4c_Conjunto.Value         = ""
            .txt_4c_CodMacro.Value         = ""
            .txt_4c_PedPrincs.Value        = ""
            .chk_4c_ChkOff.Value           = 0
            .txt_4c_ReffsF.Enabled         = .F.

            *-- Bloco de operacao (valores e visibilidade do legado)
            .txt_4c_EmpsO.Value            = ""
            .txt_4c_Operacao.Value         = ""
            .txt_4c_Operacaoi.Value        = 0
            .obj_4c_OptOperacao.Value      = 1
            .obj_4c_OptPagamento.Value     = 3
            .obj_4c_OptTpData.Value        = 1
            .txt_4c__ContaO.Value          = ""
            .txt_4c__NContaO.Value         = ""
            .txt_4c_CPF.Value              = ""
            .txt_4c__dt_inicial.Value      = {}
            .txt_4c__dt_final.Value        = {}
            .lbl_4c__Conta.Visible         = .F.
            .txt_4c__ContaO.Visible        = .F.
            .txt_4c__NContaO.Visible       = .F.
            .txt_4c_CPF.Visible            = .F.
            .cmd_4c_Conjuge.Visible        = .F.
            .txt_4c__dt_final.Visible      = .T.
            .txt_4c__dt_inicial.Visible    = .T.
            .lbl_4c_Lbl_periodo.Visible    = .T.
            .lbl_4c_Lbl_periodo_a.Visible  = .T.
            .obj_4c_OptTpData.Visible      = .T.
            .grd_4c_grdTOpe.Enabled        = .T.
            .grd_4c_grdCaracts.Enabled     = .T.
            .chk_4c_Ck_MarcaTOpe.Enabled   = .T.
            .chk_4c_Ck_MarcaTOpe.Value     = 0
            .txt_4c_Operacao.Enabled       = .T.
            .txt_4c_Operacaoi.Enabled      = .T.
            .obj_4c_OptTpData.Buttons(2).Visible = .T.
            .obj_4c_OptTpData.Buttons(2).Caption = "Dt Entrega"
            .lbl_4c_Lbl_periodo.Caption    = "Dt Opera" + CHR(231) + CHR(227) + "o : "
        ENDWITH

        THIS.this_cEmpsOAnt = ""
        IF USED("crSigCdTom")
            REPLACE ALL Selec WITH 0 IN crSigCdTom
            GO TOP IN crSigCdTom
        ENDIF
        loc_oPg.grd_4c_grdTOpe.Refresh()
        IF USED("crFilOper")
            ZAP IN crFilOper
        ENDIF

        THIS.InvalidarConsulta()
        THIS.Refresh()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * InvalidarConsulta - legado InteractiveChange: ConsultaExecutada = .F.
    *--------------------------------------------------------------------------
    PROCEDURE InvalidarConsulta()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject.this_lConsultaExecutada = .F.
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarReferenciaFim - legado Opt_TpReffs.InteractiveChange:
    * Get_ReffsF.Enabled = (Value = 2)  (so o tipo "Faixa" usa a ref. final)
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarReferenciaFim()
        LOCAL loc_oPg

        loc_oPg = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_oPg.txt_4c_ReffsF.Enabled = (loc_oPg.obj_4c_Opt_TpReffs.Value = 2)
        THIS.InvalidarConsulta()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparSubgrupoFiltro - legado get_cd_grupo/get_ds_grupo.InteractiveChange:
    * trocar o grupo esvazia o subgrupo
    *--------------------------------------------------------------------------
    PROCEDURE LimparSubgrupoFiltro()
        LOCAL loc_oPg

        loc_oPg = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_oPg.txt_4c__cd_sgrupo.Value = ""
        loc_oPg.txt_4c__ds_sgrupo.Value = ""
        THIS.InvalidarConsulta()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * MarcaTodosTOpeClick - legado ck_MarcaTOpe.Click: marca/desmarca todos os
    * tipos de operacao e reaplica a visibilidade do bloco de operacao
    *--------------------------------------------------------------------------
    PROCEDURE MarcaTodosTOpeClick()
        LOCAL loc_oPg, loc_nMarca

        loc_oPg   = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_nMarca = IIF(loc_oPg.chk_4c_Ck_MarcaTOpe.Value = 1, 1, 0)
        IF USED("crSigCdTom")
            REPLACE ALL Selec WITH loc_nMarca IN crSigCdTom
            GO TOP IN crSigCdTom
        ENDIF
        loc_oPg.grd_4c_grdTOpe.Refresh()
        THIS.AtualizarCamposOperacao(.F.)
        THIS.InvalidarConsulta()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizarCamposOperacao - regras de visibilidade do bloco de operacao.
    *  par_lItens = .F.: legado Get_Operacao.Valid / ck_MarcaTOpe.Click / Check1
    *    (tipo de operacao marcado OU operacao informada mostra Conta/CPF/
    *    Conjuge e a opcao "Dt Entrega"; quem esta marcado bloqueia os campos
    *    de operacao, e operacao informada bloqueia a grade de tipos).
    *  par_lItens = .T.: legado Get_Operacaoi.Valid (item informado esconde
    *    conta e periodo; sem item mostra, zera periodo e conta).
    *--------------------------------------------------------------------------
    PROCEDURE AtualizarCamposOperacao(par_lItens)
        LOCAL loc_oPg, loc_lSel, loc_cOper, loc_nItens, loc_lConta, loc_lOcultar
        LOCAL laCnt[1]

        loc_oPg = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_cOper  = ALLTRIM(NVL(loc_oPg.txt_4c_Operacao.Value, ""))
        loc_nItens = IIF(VARTYPE(loc_oPg.txt_4c_Operacaoi.Value) = "N", loc_oPg.txt_4c_Operacaoi.Value, 0)

        IF par_lItens
            loc_lOcultar = (loc_nItens <> 0 OR EMPTY(loc_cOper))
            loc_oPg.lbl_4c__Conta.Visible        = !loc_lOcultar
            loc_oPg.txt_4c__ContaO.Visible       = !loc_lOcultar
            loc_oPg.txt_4c__NContaO.Visible      = !loc_lOcultar
            loc_oPg.txt_4c_CPF.Visible           = !loc_lOcultar
            loc_oPg.cmd_4c_Conjuge.Visible       = (!loc_lOcultar AND fChecaAcesso("SIGOPCGP", "CONJUGE"))
            loc_oPg.txt_4c__dt_final.Visible     = !loc_lOcultar
            loc_oPg.txt_4c__dt_inicial.Visible   = !loc_lOcultar
            loc_oPg.lbl_4c_Lbl_periodo.Visible   = !loc_lOcultar
            loc_oPg.lbl_4c_Lbl_periodo_a.Visible = !loc_lOcultar
            loc_oPg.obj_4c_OptTpData.Visible     = !loc_lOcultar
            loc_oPg.cmd_4c_ListaOperacoes.Visible = !loc_lOcultar
            IF !loc_lOcultar
                loc_oPg.txt_4c__dt_final.Value   = {}
                loc_oPg.txt_4c__dt_inicial.Value = {}
                loc_oPg.txt_4c__ContaO.Value     = ""
                loc_oPg.txt_4c__NContaO.Value    = ""
            ENDIF
        ELSE
            loc_lSel = .F.
            IF USED("crSigCdTom")
                SELECT COUNT(*) FROM crSigCdTom WHERE Selec = 1 INTO ARRAY laCnt
                loc_lSel = (laCnt[1] > 0)
            ENDIF
            loc_lConta = (loc_lSel OR (!EMPTY(loc_cOper) AND loc_nItens = 0))

            loc_oPg.chk_4c_Ck_MarcaTOpe.Enabled = (loc_lSel OR EMPTY(loc_cOper))
            loc_oPg.grd_4c_grdTOpe.Enabled      = (loc_lSel OR EMPTY(loc_cOper))
            loc_oPg.txt_4c_Operacao.Enabled     = !loc_lSel
            loc_oPg.txt_4c_Operacaoi.Enabled    = !loc_lSel
            loc_oPg.lbl_4c__Conta.Visible       = loc_lConta
            loc_oPg.txt_4c__ContaO.Visible      = loc_lConta
            loc_oPg.txt_4c__NContaO.Visible     = loc_lConta
            loc_oPg.txt_4c_CPF.Visible          = loc_lConta
            loc_oPg.cmd_4c_Conjuge.Visible      = (loc_lConta AND fChecaAcesso("SIGOPCGP", "CONJUGE"))
            loc_oPg.obj_4c_OptTpData.Buttons(2).Visible = loc_lConta
            IF !loc_lConta
                loc_oPg.lbl_4c_Lbl_periodo.Caption = "Dt Opera" + CHR(231) + CHR(227) + "o : "
                loc_oPg.obj_4c_OptTpData.Value     = 1
            ENDIF
        ENDIF

        THIS.InvalidarConsulta()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarPrazoOperacao - legado Get_Operacao.Valid (parte final): o rotulo do
    * periodo e a 2a opcao de data usam o nome do prazo da operacao
    * (SigOpCdc.DocPrzE quando DckPrzE = 1), senao "Dt Operacao"/"Dt Entrega".
    *--------------------------------------------------------------------------
    PROCEDURE AplicarPrazoOperacao()
        LOCAL loc_oPg, loc_cOper, loc_cCap, loc_cSQL, loc_nRes

        loc_oPg   = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_cOper = ALLTRIM(NVL(loc_oPg.txt_4c_Operacao.Value, ""))
        IF EMPTY(loc_cOper) OR TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN .T.
        ENDIF

        loc_cCap = "Dt Opera" + CHR(231) + CHR(227) + "o :"
        loc_cSQL = "SELECT DckPrzE, DocPrzE FROM SigOpCdc WHERE Dopes = " + EscaparSQL(PADR(loc_cOper, 20))
        loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_PrazoOper")
        IF loc_nRes > 0 AND USED("cursor_4c_PrazoOper")
            IF RECCOUNT("cursor_4c_PrazoOper") > 0
                SELECT cursor_4c_PrazoOper
                GO TOP
                IF TratarNulo(cursor_4c_PrazoOper.DckPrzE, 0) = 1 AND !EMPTY(TratarNulo(cursor_4c_PrazoOper.DocPrzE, ""))
                    loc_cCap = ALLTRIM(cursor_4c_PrazoOper.DocPrzE) + " :"
                ENDIF
            ENDIF
            USE IN cursor_4c_PrazoOper
        ENDIF

        loc_oPg.lbl_4c_Lbl_periodo.Caption   = loc_cCap
        loc_oPg.obj_4c_OptTpData.Buttons(2).Visible = .T.
        loc_oPg.obj_4c_OptTpData.Buttons(2).Caption = LEFT(loc_cCap, LEN(loc_cCap) - 2)
        loc_oPg.obj_4c_OptTpData.Value       = 2
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarPeriodoFiltro - legado get_dt_final.Valid: periodo final anterior ao
    * inicial eh invalido (aviso e o campo final volta vazio)
    *--------------------------------------------------------------------------
    PROCEDURE ValidarPeriodoFiltro()
        LOCAL loc_oPg, loc_dIni, loc_dFim

        loc_oPg  = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_dIni = ConverterParaData(loc_oPg.txt_4c__dt_inicial.Value)
        loc_dFim = ConverterParaData(loc_oPg.txt_4c__dt_final.Value)
        IF !EMPTY(loc_dFim) AND loc_dFim < loc_dIni
            MsgAviso("Per" + CHR(237) + "odo Inv" + CHR(225) + "lido!!!", "Aten" + CHR(231) + CHR(227) + "o")
            loc_oPg.txt_4c__dt_final.Value = {}
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCpfFiltro - legado Get_CPF.Valid: valida CPF (11) ou CNPJ (14),
    * localiza a conta pelo documento (SigCdCli.Cpfs, char(20)) e preenche a
    * conta da operacao. Documento invalido ou nao encontrado limpa o campo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCpfFiltro()
        LOCAL loc_oPg, loc_cDoc, loc_cFmt, loc_nVer, loc_lAchou, loc_cSQL, loc_nRes

        loc_oPg  = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_cDoc = ALLTRIM(NVL(loc_oPg.txt_4c_CPF.Value, ""))

        IF EMPTY(loc_cDoc)
            loc_oPg.txt_4c__ContaO.Value  = ""
            loc_oPg.txt_4c__NContaO.Value = ""
            RETURN .T.
        ENDIF

        loc_cDoc = STRTRAN(STRTRAN(STRTRAN(loc_cDoc, ".", ""), "-", ""), "/", "")
        loc_cFmt = loc_cDoc
        loc_nVer = 0
        IF LEN(loc_cDoc) <> 14
            loc_cFmt = TRANSFORM(loc_cDoc, "@R 999.999.999-99")
            IF LEN(loc_cDoc) = 11
                loc_nVer = IIF(fValidarCpf(loc_cFmt), 1, 2)
            ENDIF
        ELSE
            loc_cFmt = TRANSFORM(loc_cDoc, "@R 99.999.999/9999-99")
            loc_nVer = IIF(fValidarCNPJ(loc_cFmt), 1, 2)
        ENDIF

        IF loc_nVer = 2
            MsgAviso("CPF / CGC Incorreto !!!", "Aten" + CHR(231) + CHR(227) + "o")
            loc_oPg.txt_4c_CPF.Value = ""
            RETURN .T.
        ENDIF

        loc_lAchou = .F.
        IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
            loc_cSQL = "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Cpfs = " + EscaparSQL(PADR(loc_cFmt, 20))
            loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_CpfConta")
            IF loc_nRes > 0 AND USED("cursor_4c_CpfConta")
                IF RECCOUNT("cursor_4c_CpfConta") > 0
                    SELECT cursor_4c_CpfConta
                    GO TOP
                    loc_oPg.txt_4c_CPF.Value      = loc_cFmt
                    loc_oPg.txt_4c__ContaO.Value  = ALLTRIM(TratarNulo(cursor_4c_CpfConta.Iclis, ""))
                    loc_oPg.txt_4c__NContaO.Value = ALLTRIM(TratarNulo(cursor_4c_CpfConta.Rclis, ""))
                    loc_lAchou = .T.
                ENDIF
                USE IN cursor_4c_CpfConta
            ENDIF
        ENDIF

        IF !loc_lAchou
            IF loc_nVer = 1
                MsgAviso("CPF / CGC n" + CHR(227) + "o encontrado !!!", "Aten" + CHR(231) + CHR(227) + "o")
            ENDIF
            loc_oPg.txt_4c_CPF.Value      = ""
            loc_oPg.txt_4c__ContaO.Value  = ""
            loc_oPg.txt_4c__NContaO.Value = ""
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnConjugeClick - legado cmdConjuge.Click: abre o dialogo de procura de
    * conta por conjuge (FormSigOpCcj) apontando para Conta/CPF/Nome da
    * operacao. O Show() eh modal e fica FORA do TRY (so a criacao fica dentro).
    *--------------------------------------------------------------------------
    PROCEDURE BtnConjugeClick()
        LOCAL loc_oForm, loc_oErro, loc_cBase

        loc_oForm = .NULL.
        THIS.this_lRetornoCj = .F.
        loc_cBase = "pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1."

        TRY
            loc_oForm = CREATEOBJECT("FormSigOpCcj", THIS, loc_cBase + "txt_4c__ContaO", ;
                loc_cBase + "txt_4c_CPF", loc_cBase + "txt_4c__NContaO", "this_lRetornoCj")
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BtnConjugeClick")
            loc_oForm = .NULL.
        ENDTRY

        IF VARTYPE(loc_oForm) = "O"
            loc_oForm.Show()
        ENDIF

        IF THIS.this_lRetornoCj
            THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1.txt_4c__ContaO.SetFocus()
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * VincularEventosFiltro - liga os eventos dos campos do filtro:
    *  - lookups: LookupBinder_4c (um por campo) -> LostFocus (= Valid legado) e
    *    KeyPress F4 (abre o picker direto). Handlers PUBLIC (regra BINDEVENT);
    *  - InteractiveChange de todo controle de dado -> InvalidarConsulta (ConsultaExecutada = .F.);
    *  - Opt_TpReffs, marca-todos, limpar subgrupo, limpar filtros, conjuge.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE VincularEventosFiltro()
        LOCAL loc_oPg, loc_aMapa[42], loc_nI, loc_cItem, loc_cChave, loc_cCtl, loc_cBnd, loc_oCtl, loc_oBnd, loc_cBase

        loc_oPg =THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1

        loc_aMapa[1]  = "GDE|txt_4c_Gde"
        loc_aMapa[2]  = "GRUPO_C|txt_4c__cd_grupo"
        loc_aMapa[3]  = "GRUPO_D|txt_4c__ds_grupo"
        loc_aMapa[4]  = "SGRUPO_C|txt_4c__cd_sgrupo"
        loc_aMapa[5]  = "SGRUPO_D|txt_4c__ds_sgrupo"
        loc_aMapa[6]  = "COR_C|txt_4c_Cor"
        loc_aMapa[7]  = "COR_D|txt_4c_DCor"
        loc_aMapa[8]  = "TAM_C|txt_4c_Tam"
        loc_aMapa[9]  = "TAM_D|txt_4c__dTam"
        loc_aMapa[10] = "CATEG_C|txt_4c_Categoria"
        loc_aMapa[11] = "CATEG_D|txt_4c_DCategoria"
        loc_aMapa[12] = "PRODI|txt_4c__produto_inicial"
        loc_aMapa[13] = "PRODF|txt_4c__produto_final"
        loc_aMapa[14] = "EQUIV|txt_4c_Equivalente"
        loc_aMapa[15] = "LIN1|txt_4c_Lin"
        loc_aMapa[16] = "LIN2|txt_4c_Lin2"
        loc_aMapa[17] = "COL1|txt_4c_Col"
        loc_aMapa[18] = "COL2|txt_4c_Col1"
        loc_aMapa[19] = "MOECUSTO|txt_4c__moe_custo"
        loc_aMapa[20] = "MOEESTIM|txt_4c__moe_estimado"
        loc_aMapa[21] = "MOEVENDA|txt_4c__moe_venda"
        loc_aMapa[22] = "FIPI|txt_4c_CodFinP"
        loc_aMapa[23] = "FIPF|txt_4c_CodFinPF"
        loc_aMapa[24] = "PROMO|txt_4c__promo"
        loc_aMapa[25] = "CLASS|txt_4c__cClass"
        loc_aMapa[26] = "PEDPRINC|txt_4c_PedPrincs"
        loc_aMapa[27] = "LISTA|txt_4c_Lista"
        loc_aMapa[28] = "FORN_C|txt_4c__cd_fornecedor"
        loc_aMapa[29] = "FORN_D|txt_4c__ds_fornecedor"
        loc_aMapa[30] = "CONTA_C|txt_4c_Conta"
        loc_aMapa[31] = "CONTA_D|txt_4c_NConta"
        loc_aMapa[32] = "CONTAO_C|txt_4c__ContaO"
        loc_aMapa[33] = "CONTAO_D|txt_4c__NContaO"
        loc_aMapa[34] = "GRUPOCT_C|txt_4c__Grupo"
        loc_aMapa[35] = "GRUPOCT_D|txt_4c__NGrupo"
        loc_aMapa[36] = "EMPS_C|txt_4c_Emps"
        loc_aMapa[37] = "EMPS_D|txt_4c_DEmps"
        loc_aMapa[38] = "EMPSO|txt_4c_EmpsO"
        loc_aMapa[39] = "OPERACAO|txt_4c_Operacao"
        loc_aMapa[40] = "OPERACAOI|txt_4c_Operacaoi"
        loc_aMapa[41] = "CPF|txt_4c_CPF"
        loc_aMapa[42] = "DTFINAL|txt_4c__dt_final"

        FOR loc_nI = 1 TO 42
            loc_cItem  = loc_aMapa[loc_nI]
            loc_cChave = GETWORDNUM(loc_cItem, 1, "|")
            loc_cCtl   = GETWORDNUM(loc_cItem, 2, "|")
            loc_cBnd   = "bnd_4c_" + loc_cChave

            THIS.AddObject(loc_cBnd, "LookupBinder_4c")
            loc_oBnd = EVALUATE("THIS." + loc_cBnd)
            loc_oBnd.this_cChave = loc_cChave
            loc_oCtl = EVALUATE("loc_oPg." + loc_cCtl)
            BINDEVENT(loc_oCtl, "LostFocus", loc_oBnd, "LostFocusHandler")
            BINDEVENT(loc_oCtl, "KeyPress",  loc_oBnd, "KeyPressHandler")
        ENDFOR

        *-- InteractiveChange: qualquer alteracao de filtro invalida a consulta
        FOR loc_nI = 1 TO loc_oPg.ControlCount
            loc_oCtl = loc_oPg.Controls(loc_nI)
            loc_cBase = UPPER(loc_oCtl.BaseClass)
            IF INLIST(loc_cBase, "TEXTBOX", "COMBOBOX", "CHECKBOX", "OPTIONGROUP")
                BINDEVENT(loc_oCtl, "InteractiveChange", THIS, "InvalidarConsulta")
            ENDIF
        ENDFOR

        BINDEVENT(loc_oPg.obj_4c_Opt_TpReffs, "InteractiveChange", THIS, "HabilitarReferenciaFim")
        BINDEVENT(loc_oPg.chk_4c_Ck_MarcaTOpe, "InteractiveChange", THIS, "MarcaTodosTOpeClick")
        BINDEVENT(loc_oPg.txt_4c__cd_grupo, "InteractiveChange", THIS, "LimparSubgrupoFiltro")
        BINDEVENT(loc_oPg.txt_4c__ds_grupo, "InteractiveChange", THIS, "LimparSubgrupoFiltro")
        BINDEVENT(loc_oPg.cmd_4c_Conjuge, "Click", THIS, "BtnConjugeClick")
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * DefinirEspecLookup - preenche o array de especificacao do lookup:
    * [1] tabela [2] coluna codigo [3] coluna descricao [4] titulo
    * [5] TextBox do codigo [6] TextBox da descricao ("" = so codigo)
    * [8] filtro SQL adicional (sem AND). Colunas conferidas no schema canonico.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE DefinirEspecLookup(par_aEsp, par_cTabela, par_cColCod, par_cColDesc, par_cTitulo, par_cTxtCod, par_cTxtDesc, par_cExtra)
        par_aEsp[1] = par_cTabela
        par_aEsp[2] = par_cColCod
        par_aEsp[3] = par_cColDesc
        par_aEsp[4] = par_cTitulo
        par_aEsp[5] = par_cTxtCod
        par_aEsp[6] = par_cTxtDesc
        par_aEsp[8] = IIF(VARTYPE(par_cExtra) = "C", par_cExtra, "")
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterEspecLookup - tabela de lookups do filtro (origem: CreateObject
    * 'fwbuscaext'/'fwbuscaint'/'fwbuscasel' dos Valid do legado)
    *--------------------------------------------------------------------------
    PROCEDURE ObterEspecLookup(par_cChave, par_aEsp)
        LOCAL loc_oPg, loc_cExtra, loc_cEmp

        loc_oPg    = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_cExtra = ""
        par_aEsp[1] = ""
        par_aEsp[2] = ""
        par_aEsp[3] = ""
        par_aEsp[4] = ""
        par_aEsp[5] = ""
        par_aEsp[6] = ""
        par_aEsp[7] = ""
        par_aEsp[8] = ""

        DO CASE
            CASE par_cChave == "GDE"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdGpr", "codigos", "descs", "Grandes Grupos", "txt_4c_Gde", "")
            CASE par_cChave == "GRUPO"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdGrp", "cgrus", "dgrus", "Grupos", "txt_4c__cd_grupo", "txt_4c__ds_grupo")
            CASE par_cChave == "SGRUPO"
                IF !EMPTY(ALLTRIM(loc_oPg.txt_4c__cd_grupo.Value))
                    loc_cExtra = "cgrus = " + EscaparSQL(PADR(ALLTRIM(loc_oPg.txt_4c__cd_grupo.Value), 3))
                ENDIF
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdPsg", "codigos", "descricaos", "Sub-Grupos", "txt_4c__cd_sgrupo", "txt_4c__ds_sgrupo", loc_cExtra)
            CASE par_cChave == "COR"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdCor", "cods", "descs", "Cores", "txt_4c_Cor", "txt_4c_DCor")
            CASE par_cChave == "TAM"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdTam", "cods", "descs", "Tamanhos", "txt_4c_Tam", "txt_4c__dTam")
            CASE par_cChave == "CATEG"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdCtg", "cods", "descs", "Cole" + CHR(231) + CHR(245) + "es", "txt_4c_Categoria", "txt_4c_DCategoria")
            CASE par_cChave == "PRODI"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdPro", "cpros", "dpros", "Produtos", "txt_4c__produto_inicial", "")
            CASE par_cChave == "PRODF"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdPro", "cpros", "dpros", "Produtos", "txt_4c__produto_final", "")
            CASE par_cChave == "EQUIV"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdPro", "cpros", "dpros", "Produtos", "txt_4c_Equivalente", "")
            CASE par_cChave == "LIN1"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdLin", "linhas", "descs", "Linhas", "txt_4c_Lin", "")
            CASE par_cChave == "LIN2"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdLin", "linhas", "descs", "Linhas", "txt_4c_Lin2", "")
            CASE par_cChave == "COL1"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdCol", "colecoes", "descs", "Cole" + CHR(231) + CHR(245) + "es", "txt_4c_Col", "")
            CASE par_cChave == "COL2"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdCol", "colecoes", "descs", "Cole" + CHR(231) + CHR(245) + "es", "txt_4c_Col1", "")
            CASE par_cChave == "MOECUSTO"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdMoe", "cmoes", "dmoes", "Moedas", "txt_4c__moe_custo", "")
            CASE par_cChave == "MOEESTIM"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdMoe", "cmoes", "dmoes", "Moedas", "txt_4c__moe_estimado", "")
            CASE par_cChave == "MOEVENDA"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdMoe", "cmoes", "dmoes", "Moedas", "txt_4c__moe_venda", "")
            CASE par_cChave == "FIPI"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdFip", "cods", "descs", "Modelos", "txt_4c_CodFinP", "")
            CASE par_cChave == "FIPF"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdFip", "cods", "descs", "Modelos", "txt_4c_CodFinPF", "")
            CASE par_cChave == "PROMO"
                THIS.DefinirEspecLookup(@par_aEsp, "SigPrPmc", "promos", "promos", "Promo" + CHR(231) + CHR(245) + "es", "txt_4c__promo", "")
            CASE par_cChave == "CLASS"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdCls", "cods", "descs", "Classifica" + CHR(231) + CHR(227) + "o", "txt_4c__cClass", "")
            CASE par_cChave == "PEDPRINC"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdGrp", "dgrus", "dgrus", "Pedra Principal", "txt_4c_PedPrincs", "")
            CASE par_cChave == "LISTA"
                loc_cEmp = ""
                IF TYPE("go_4c_Sistema") = "O" AND PEMSTATUS(go_4c_Sistema, "cCodEmpresa", 5)
                    loc_cEmp = ALLTRIM(go_4c_Sistema.cCodEmpresa)
                ENDIF
                loc_cExtra = "emps IN ('   ', " + EscaparSQL(PADR(loc_cEmp, 3)) + ") AND tipos = ' '"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdLpc", "lprecos", "lprecos", "Listas de Pre" + CHR(231) + "os", "txt_4c_Lista", "", loc_cExtra)
            CASE par_cChave == "FORN"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdCli", "iclis", "rclis", "Fornecedores", "txt_4c__cd_fornecedor", "txt_4c__ds_fornecedor")
            CASE par_cChave == "CONTA"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdCli", "iclis", "rclis", "Contas", "txt_4c_Conta", "txt_4c_NConta")
            CASE par_cChave == "CONTAO"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdCli", "iclis", "rclis", "Contas", "txt_4c__ContaO", "txt_4c__NContaO")
            CASE par_cChave == "GRUPOCT"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdGcr", "codigos", "descrs", "Grupos de Contas", "txt_4c__Grupo", "txt_4c__NGrupo")
            CASE par_cChave == "EMPS"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdEmp", "cemps", "razas", "Sele" + CHR(231) + CHR(227) + "o de Empresa", "txt_4c_Emps", "txt_4c_DEmps")
            CASE par_cChave == "EMPSO"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdEmp", "cemps", "razas", "Sele" + CHR(231) + CHR(227) + "o de Empresa", "txt_4c_EmpsO", "")
            CASE par_cChave == "OPERACAO"
                THIS.DefinirEspecLookup(@par_aEsp, "SigCdOpe", "dopes", "dopes", "Opera" + CHR(231) + CHR(245) + "es", "txt_4c_Operacao", "")
        ENDCASE
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ResolverRegistroLookup - resolve o valor digitado SEM abrir o picker (o
    * "plAchouRegistro" do legado): fase 1 = igualdade (aceita o 1o), fase 2 =
    * prefixo (so aceita se houver EXATAMENTE 1 registro). Devolve codigo e
    * descricao por referencia. .F. = nao resolveu (abrir o picker).
    *--------------------------------------------------------------------------
    PROCEDURE ResolverRegistroLookup(par_cTabela, par_cColCod, par_cColDesc, par_cValor, par_lPorDesc, par_cExtra, par_cCod, par_cDesc)
        LOCAL loc_lAchou, loc_cCol, loc_cExtra, loc_cSQL, loc_cCond, loc_nRes, loc_nFase, loc_nArea, loc_cCursor

        loc_lAchou  = .F.
        loc_cCursor = "cursor_4c_LkpExato"
        par_cCod    = ""
        par_cDesc   = ""
        loc_nArea   = SELECT()

        IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0 AND !EMPTY(par_cValor)
            loc_cCol   = IIF(par_lPorDesc, par_cColDesc, par_cColCod)
            loc_cExtra = IIF(EMPTY(par_cExtra), "", " AND (" + par_cExtra + ")")

            FOR loc_nFase = 1 TO 2
                IF !loc_lAchou
                    IF USED(loc_cCursor)
                        USE IN (loc_cCursor)
                    ENDIF
                    IF loc_nFase = 1
                        loc_cCond = "RTRIM(" + loc_cCol + ") = " + EscaparSQL(ALLTRIM(par_cValor))
                    ELSE
                        loc_cCond = loc_cCol + " LIKE " + EscaparSQL(ALLTRIM(par_cValor) + "%")
                    ENDIF
                    loc_cSQL = "SELECT TOP 2 RTRIM(" + par_cColCod + ") AS Cods, RTRIM(" + par_cColDesc + ") AS Descs" + ;
                        " FROM " + par_cTabela + " WHERE " + loc_cCond + loc_cExtra
                    loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
                    IF loc_nRes > 0 AND USED(loc_cCursor)
                        IF (loc_nFase = 1 AND RECCOUNT(loc_cCursor) >= 1) OR RECCOUNT(loc_cCursor) = 1
                            SELECT (loc_cCursor)
                            GO TOP
                            par_cCod  = ALLTRIM(TratarNulo(EVALUATE(loc_cCursor + ".Cods"), ""))
                            par_cDesc = ALLTRIM(TratarNulo(EVALUATE(loc_cCursor + ".Descs"), ""))
                            loc_lAchou = .T.
                        ENDIF
                    ENDIF
                    IF USED(loc_cCursor)
                        USE IN (loc_cCursor)
                    ENDIF
                ENDIF
            ENDFOR
        ENDIF

        IF loc_nArea > 0
            SELECT (loc_nArea)
        ENDIF
        RETURN loc_lAchou
    ENDPROC

    *--------------------------------------------------------------------------
    * ProcessarLookupFiltro - ponto de entrada dos binders. Guarda de
    * reentrancia: o picker eh MODAL, tira o foco e redispara o LostFocus; a
    * flag so eh liberada DEPOIS do ENDTRY (vale tambem quando o CATCH roda).
    *--------------------------------------------------------------------------
    PROCEDURE ProcessarLookupFiltro(par_cChave, par_lPicker)
        LOCAL loc_lProsseguir, loc_oErro

        loc_lProsseguir = !THIS.this_lEmLookup
        IF loc_lProsseguir
            THIS.this_lEmLookup = .T.
            TRY
                THIS.ProcessarLookupFiltroExec(par_cChave, par_lPicker)
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em lookup do filtro (" + par_cChave + ")")
            ENDTRY
            THIS.this_lEmLookup = .F.
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ProcessarLookupFiltroExec - corpo do lookup. Chaves "<X>_C" = campo de
    * CODIGO, "<X>_D" = campo de DESCRICAO, sem sufixo = so codigo.
    * Fluxo do legado (Valid): vazio limpa o par; valor que resolve preenche o
    * par sem avisar; senao abre o picker (valor digitado vira prefixo) e ESC
    * limpa o campo. F4 (par_lPicker) abre o picker direto e ESC nao limpa.
    *--------------------------------------------------------------------------
    PROCEDURE ProcessarLookupFiltroExec(par_cChave, par_lPicker)
        LOCAL laEsp[8], loc_oPg, loc_cBase, loc_lPorDesc, loc_oCod, loc_oDesc, loc_oDigitado
        LOCAL loc_cValor, loc_cCod, loc_cDesc, loc_lResolvido, loc_lEscolheu

        loc_oPg = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1

        *-- Chaves que nao sao lookup (validacao/visibilidade de campo)
        DO CASE
            CASE par_cChave == "OPERACAOI"
                THIS.AtualizarCamposOperacao(.T.)
                RETURN .T.
            CASE par_cChave == "CPF"
                THIS.ValidarCpfFiltro()
                RETURN .T.
            CASE par_cChave == "DTFINAL"
                THIS.ValidarPeriodoFiltro()
                RETURN .T.
        ENDCASE

        loc_cBase    = par_cChave
        loc_lPorDesc = .F.
        IF RIGHT(par_cChave, 2) == "_D"
            loc_lPorDesc = .T.
            loc_cBase    = LEFT(par_cChave, LEN(par_cChave) - 2)
        ELSE
            IF RIGHT(par_cChave, 2) == "_C"
                loc_cBase = LEFT(par_cChave, LEN(par_cChave) - 2)
            ENDIF
        ENDIF

        THIS.ObterEspecLookup(loc_cBase, @laEsp)
        IF EMPTY(laEsp[1])
            RETURN .T.
        ENDIF

        loc_oCod  = EVALUATE("loc_oPg." + laEsp[5])
        loc_oDesc = .NULL.
        IF !EMPTY(laEsp[6])
            loc_oDesc = EVALUATE("loc_oPg." + laEsp[6])
        ENDIF
        IF loc_lPorDesc
            loc_oDigitado = loc_oDesc
        ELSE
            loc_oDigitado = loc_oCod
        ENDIF
        loc_cValor = IIF(VARTYPE(loc_oDigitado.Value) = "C", ALLTRIM(loc_oDigitado.Value), "")

        *-- Campo vazio: limpa o par (legado) e reaplica os efeitos
        IF EMPTY(loc_cValor) AND !par_lPicker
            loc_oCod.Value = ""
            IF VARTYPE(loc_oDesc) = "O"
                loc_oDesc.Value = ""
            ENDIF
            THIS.PosLookupFiltro(loc_cBase)
            RETURN .T.
        ENDIF

        loc_cCod  = ""
        loc_cDesc = ""
        loc_lResolvido = .F.
        IF !par_lPicker
            loc_lResolvido = THIS.ResolverRegistroLookup(laEsp[1], laEsp[2], laEsp[3], loc_cValor, ;
                loc_lPorDesc, laEsp[8], @loc_cCod, @loc_cDesc)
        ENDIF

        IF loc_lResolvido
            loc_oCod.Value = loc_cCod
            IF VARTYPE(loc_oDesc) = "O"
                loc_oDesc.Value = loc_cDesc
            ENDIF
        ELSE
            loc_lEscolheu = THIS.AbrirLookupCanonico(laEsp[1], laEsp[2], laEsp[3], laEsp[4], loc_cValor, ;
                loc_oCod, loc_oDesc, laEsp[8])
            IF !loc_lEscolheu AND !par_lPicker
                *-- ESC no picker: o legado limpa o campo digitado
                loc_oCod.Value = ""
                IF VARTYPE(loc_oDesc) = "O"
                    loc_oDesc.Value = ""
                ENDIF
            ENDIF
        ENDIF

        THIS.PosLookupFiltro(loc_cBase)
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * PosLookupFiltro - efeitos colaterais do Valid legado depois do lookup
    *--------------------------------------------------------------------------
    PROCEDURE PosLookupFiltro(par_cBase)
        LOCAL loc_oPg, loc_cCod, loc_cSQL, loc_nRes, loc_cUsu

        loc_oPg = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_cUsu = IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")

        DO CASE
            CASE par_cBase == "CONTAO"
                *-- legado get_ContaO/get_NContaO.Valid: CPF da conta escolhida
                loc_cCod = ALLTRIM(loc_oPg.txt_4c__ContaO.Value)
                loc_oPg.txt_4c_CPF.Value = ""
                IF !EMPTY(loc_cCod) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                    loc_cSQL = "SELECT TOP 1 Cpfs FROM SigCdCli WHERE Iclis = " + EscaparSQL(PADR(loc_cCod, 10))
                    loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_CpfConta")
                    IF loc_nRes > 0 AND USED("cursor_4c_CpfConta")
                        IF RECCOUNT("cursor_4c_CpfConta") > 0
                            SELECT cursor_4c_CpfConta
                            GO TOP
                            loc_oPg.txt_4c_CPF.Value = ALLTRIM(TratarNulo(cursor_4c_CpfConta.Cpfs, ""))
                        ENDIF
                        USE IN cursor_4c_CpfConta
                    ENDIF
                ENDIF

            CASE par_cBase == "EMPS"
                *-- legado fAcessoEmpresa (modo lookup): acesso do usuario a empresa
                loc_cCod = ALLTRIM(loc_oPg.txt_4c_Emps.Value)
                IF !EMPTY(loc_cCod) AND !VerificarAcessoEmpresa(loc_cUsu, loc_cCod)
                    MsgAviso("Acesso Negado !!!", "Aten" + CHR(231) + CHR(227) + "o")
                    loc_oPg.txt_4c_Emps.Value  = ""
                    loc_oPg.txt_4c_DEmps.Value = ""
                ENDIF

            CASE par_cBase == "EMPSO"
                loc_cCod = ALLTRIM(loc_oPg.txt_4c_EmpsO.Value)
                IF !EMPTY(loc_cCod) AND !VerificarAcessoEmpresa(loc_cUsu, loc_cCod)
                    MsgAviso("Acesso Negado !!!", "Aten" + CHR(231) + CHR(227) + "o")
                    loc_oPg.txt_4c_EmpsO.Value = ""
                    loc_cCod = ""
                ENDIF
                IF VARTYPE(THIS.this_oBusinessObject) = "O"
                    THIS.this_oBusinessObject.this_cEmpresaOperacao = loc_cCod
                ENDIF
                *-- empresa da operacao mudou: operacao e item voltam a vazio
                IF !(THIS.this_cEmpsOAnt == loc_cCod)
                    loc_oPg.txt_4c_Operacao.Value  = ""
                    loc_oPg.txt_4c_Operacaoi.Value = 0
                    THIS.this_cEmpsOAnt = loc_cCod
                ENDIF

            CASE par_cBase == "OPERACAO"
                THIS.AtualizarCamposOperacao(.F.)
                THIS.AplicarPrazoOperacao()
        ENDCASE

        THIS.InvalidarConsulta()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarLookupsComposicao - celulas de lookup da grd_composicao (legado
    * txt_mats / txt_dcompos / txt_grupo / Column7.Text1). A validacao de
    * CELULA mora no Valid de um TextBox posto na Column (nunca em
    * AfterRowColChange): AddObject + CurrentControl + Sparse = .F.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarLookupsComposicao()
        LOCAL loc_oGrd, loc_nI, loc_cChave, loc_cCol, loc_oCol, loc_oTxt
        LOCAL laCols[4]

        loc_oGrd = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1.grd_4c_Composicao

        laCols[1] = "1|MATS"
        laCols[2] = "2|DCOMPOS"
        laCols[3] = "6|GRUPO"
        laCols[4] = "7|TIPOS"

        FOR loc_nI = 1 TO 4
            loc_cCol   = GETWORDNUM(laCols[loc_nI], 1, "|")
            loc_cChave = GETWORDNUM(laCols[loc_nI], 2, "|")
            loc_oCol   = EVALUATE("loc_oGrd.Column" + loc_cCol)

            loc_oCol.AddObject("txt_4c_Lkp", "TextBoxComposicao_4c")
            loc_oTxt = loc_oCol.txt_4c_Lkp
            loc_oTxt.this_cChave = loc_cChave
            loc_oTxt.FontName    = "Courier New"
            loc_oTxt.FontSize    = 8
            loc_oTxt.BorderStyle = 0
            loc_oTxt.Margin      = 0
            loc_oTxt.Visible     = .T.
            loc_oCol.CurrentControl = "txt_4c_Lkp"
            loc_oCol.Sparse         = .F.
            loc_oCol.ReadOnly       = .F.
        ENDFOR
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * PodeEditarComposicao - legado When das celulas da grade de composicao
    * (NVL: CsMatPrima aceita NULL e EMPTY(.NULL.) eh .F.)
    *--------------------------------------------------------------------------
    PROCEDURE PodeEditarComposicao(par_cChave)
        LOCAL loc_lPode

        loc_lPode = .T.
        IF USED("CsMatPrima") AND !EOF("CsMatPrima")
            DO CASE
                CASE par_cChave == "MATS"
                    loc_lPode = EMPTY(NVL(CsMatPrima.Cgrus, ""))
                CASE par_cChave == "DCOMPOS"
                    loc_lPode = (EMPTY(NVL(CsMatPrima.mats, "")) AND EMPTY(NVL(CsMatPrima.Cgrus, "")))
                CASE par_cChave == "GRUPO"
                    loc_lPode = EMPTY(NVL(CsMatPrima.mats, ""))
            ENDCASE
        ENDIF
        RETURN loc_lPode
    ENDPROC

    *--------------------------------------------------------------------------
    * ResolverCelulaLookup - lookup de uma celula da grade: resolve sem picker;
    * senao abre o picker e le o que o usuario escolheu. O valor digitado esta
    * em par_oTxt.Value (o cursor so recebe DEPOIS do Valid).
    *--------------------------------------------------------------------------
    PROCEDURE ResolverCelulaLookup(par_oTxt, par_cTabela, par_cColCod, par_cColDesc, par_cTitulo, par_lPorDesc, par_cExtra, par_cCod, par_cDesc)
        LOCAL loc_cValor, loc_lOk, loc_lEscolheu

        loc_cValor = IIF(VARTYPE(par_oTxt.Value) = "C", ALLTRIM(par_oTxt.Value), "")
        loc_lOk = THIS.ResolverRegistroLookup(par_cTabela, par_cColCod, par_cColDesc, loc_cValor, ;
            par_lPorDesc, par_cExtra, @par_cCod, @par_cDesc)

        IF !loc_lOk
            IF par_lPorDesc
                loc_lEscolheu = THIS.AbrirLookupCanonico(par_cTabela, par_cColCod, par_cColDesc, par_cTitulo, ;
                    loc_cValor, .NULL., par_oTxt, par_cExtra)
            ELSE
                loc_lEscolheu = THIS.AbrirLookupCanonico(par_cTabela, par_cColCod, par_cColDesc, par_cTitulo, ;
                    loc_cValor, par_oTxt, .NULL., par_cExtra)
            ENDIF
            IF loc_lEscolheu
                loc_lOk = THIS.ResolverRegistroLookup(par_cTabela, par_cColCod, par_cColDesc, ;
                    ALLTRIM(par_oTxt.Value), par_lPorDesc, par_cExtra, @par_cCod, @par_cDesc)
            ENDIF
        ENDIF
        RETURN loc_lOk
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCelulaComposicao - legado Valid de txt_mats / txt_dcompos /
    * txt_grupo / Text1 (Column7): vazio limpa o par; valor resolvido preenche
    * codigo e descricao; senao picker; ESC/nao escolhido limpa a celula.
    * O codigo escolhido volta para par_oTxt.Value alem do REPLACE, senao o
    * texto digitado sobrescreveria o cursor depois do Valid.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCelulaComposicao(par_cChave, par_oTxt)
        LOCAL loc_cValor, loc_cCod, loc_cDesc, loc_lOk

        IF !USED("CsMatPrima") OR THIS.this_lEmLookup
            RETURN .T.
        ENDIF

        THIS.this_lEmLookup = .T.
        loc_cCod  = ""
        loc_cDesc = ""
        loc_cValor = IIF(VARTYPE(par_oTxt.Value) = "C", ALLTRIM(par_oTxt.Value), "")

        DO CASE
            CASE par_cChave == "MATS"
                IF EMPTY(loc_cValor)
                    REPLACE dcompos WITH "" IN CsMatPrima
                ELSE
                    loc_lOk = THIS.ResolverCelulaLookup(par_oTxt, "SigCdPro", "cpros", "dpros", "Produtos", .F., "", @loc_cCod, @loc_cDesc)
                    IF loc_lOk
                        par_oTxt.Value = loc_cCod
                        REPLACE mats WITH loc_cCod, dcompos WITH loc_cDesc IN CsMatPrima
                    ELSE
                        par_oTxt.Value = ""
                        REPLACE mats WITH "", dcompos WITH "" IN CsMatPrima
                    ENDIF
                ENDIF

            CASE par_cChave == "DCOMPOS"
                IF EMPTY(loc_cValor)
                    REPLACE mats WITH "" IN CsMatPrima
                ELSE
                    IF EMPTY(NVL(CsMatPrima.mats, ""))
                        loc_lOk = THIS.ResolverCelulaLookup(par_oTxt, "SigCdPro", "cpros", "dpros", "Sele" + CHR(231) + CHR(227) + "o", .T., "", @loc_cCod, @loc_cDesc)
                        IF loc_lOk
                            par_oTxt.Value = loc_cDesc
                            REPLACE mats WITH loc_cCod, dcompos WITH loc_cDesc IN CsMatPrima
                        ELSE
                            par_oTxt.Value = ""
                            REPLACE mats WITH "", dcompos WITH "" IN CsMatPrima
                        ENDIF
                    ENDIF
                ENDIF

            CASE par_cChave == "GRUPO"
                IF !EMPTY(loc_cValor)
                    loc_lOk = THIS.ResolverCelulaLookup(par_oTxt, "SigCdGrp", "cgrus", "dgrus", "Sele" + CHR(231) + CHR(227) + "o", .F., "", @loc_cCod, @loc_cDesc)
                    IF loc_lOk
                        par_oTxt.Value = loc_cCod
                        REPLACE Cgrus WITH loc_cCod IN CsMatPrima
                    ELSE
                        par_oTxt.Value = ""
                        REPLACE Cgrus WITH "" IN CsMatPrima
                    ENDIF
                ENDIF

            CASE par_cChave == "TIPOS"
                IF !EMPTY(loc_cValor)
                    loc_lOk = THIS.ResolverCelulaLookup(par_oTxt, "SigCdTpc", "tipos", "descrs", "Sele" + CHR(231) + CHR(227) + "o", .F., "custos = 2", @loc_cCod, @loc_cDesc)
                    IF loc_lOk
                        par_oTxt.Value = loc_cCod
                        REPLACE Tipos WITH loc_cCod IN CsMatPrima
                    ELSE
                        par_oTxt.Value = ""
                        REPLACE Tipos WITH "" IN CsMatPrima
                    ENDIF
                ENDIF
        ENDCASE

        THIS.this_lEmLookup = .F.
        THIS.InvalidarConsulta()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarLinhaComposicao - legado Column7.Text1.LostFocus: linha com algo
    * preenchido na ULTIMA linha ganha uma linha nova em branco abaixo
    *--------------------------------------------------------------------------
    PROCEDURE AdicionarLinhaComposicao()
        LOCAL loc_oGrd, loc_lPreenchida

        IF !USED("CsMatPrima") OR EOF("CsMatPrima")
            RETURN .T.
        ENDIF
        loc_lPreenchida = (!EMPTY(NVL(CsMatPrima.Cgrus, "")) OR !EMPTY(NVL(CsMatPrima.Tipos, "")) OR ;
            !EMPTY(NVL(CsMatPrima.mats, "")))
        IF loc_lPreenchida AND RECNO("CsMatPrima") = RECCOUNT("CsMatPrima")
            SELECT CsMatPrima
            APPEND BLANK
            REPLACE mats WITH "", dcompos WITH "", qtd_inicial WITH 0, qtd_final WITH 0, ;
                apenas WITH .F., Cgrus WITH "", Tipos WITH "" IN CsMatPrima
            loc_oGrd = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1.grd_4c_Composicao
            loc_oGrd.Refresh()
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarCampoResultado - TextBox de exibicao das abas do resultado
    * (fwget/textbox do legado). Todos tem When = Return(.F.) no legado, ou
    * seja, so exibem: aqui ficam ReadOnly. InputMask/Format/MaxLength do SCX.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarCampoResultado(par_oPg, par_cNome, par_nTop, par_nLeft, par_nWidth, par_nHeight, par_cFormat, par_cMask, par_nMaxLen, par_xValor, par_cFonte, par_nTamFonte, par_nAlinha)
        LOCAL loc_oCtl

        par_oPg.AddObject(par_cNome, "TextBox")
        loc_oCtl = EVALUATE("par_oPg." + par_cNome)
        loc_oCtl.FontName      = IIF(EMPTY(par_cFonte), "Tahoma", par_cFonte)
        loc_oCtl.FontSize      = IIF(VARTYPE(par_nTamFonte) = "N" AND par_nTamFonte > 0, par_nTamFonte, 8)
        loc_oCtl.BorderStyle   = 1
        loc_oCtl.SpecialEffect = 1
        loc_oCtl.BackStyle     = 1
        loc_oCtl.BackColor     = RGB(255, 255, 255)
        loc_oCtl.ForeColor     = RGB(0, 0, 0)
        loc_oCtl.DisabledBackColor = RGB(255, 255, 255)
        loc_oCtl.DisabledForeColor = RGB(0, 0, 0)
        loc_oCtl.Alignment     = IIF(VARTYPE(par_nAlinha) = "N", par_nAlinha, 3)
        loc_oCtl.Value         = par_xValor
        IF !EMPTY(par_cMask)
            loc_oCtl.InputMask = par_cMask
        ENDIF
        IF !EMPTY(par_cFormat)
            loc_oCtl.Format = par_cFormat
        ENDIF
        IF VARTYPE(par_xValor) = "C" AND par_nMaxLen > 0
            loc_oCtl.MaxLength = par_nMaxLen
        ENDIF
        loc_oCtl.ReadOnly = .T.
        loc_oCtl.TabStop  = .F.
        loc_oCtl.Top      = par_nTop
        loc_oCtl.Left     = par_nLeft
        loc_oCtl.Width    = par_nWidth
        loc_oCtl.Height   = par_nHeight
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AdicionarMemoResultado - EditBox de exibicao (fwmemo do legado, When com
    * NoDefault = somente leitura).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AdicionarMemoResultado(par_oPg, par_cNome, par_nTop, par_nLeft, par_nWidth, par_nHeight)
        LOCAL loc_oCtl

        par_oPg.AddObject(par_cNome, "EditBox")
        loc_oCtl = EVALUATE("par_oPg." + par_cNome)
        loc_oCtl.FontName          = "Tahoma"
        loc_oCtl.FontSize          = 8
        loc_oCtl.SpecialEffect     = 1
        loc_oCtl.BorderStyle       = 1
        loc_oCtl.ForeColor         = RGB(0, 0, 0)
        loc_oCtl.BackColor         = RGB(255, 255, 255)
        loc_oCtl.DisabledBackColor = RGB(255, 255, 255)
        loc_oCtl.DisabledForeColor = RGB(0, 0, 0)
        loc_oCtl.Value             = ""
        loc_oCtl.ReadOnly          = .T.
        loc_oCtl.Top               = par_nTop
        loc_oCtl.Left              = par_nLeft
        loc_oCtl.Width             = par_nWidth
        loc_oCtl.Height            = par_nHeight
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - Pag_Resultado (Page2 do PageFrame externo).
    * Parte 1: campos das abas Selecao (pgf_4c_Resultado.Page3, dados do
    * produto) e Custo (pgf_4c_Resultado.Page1, composicao do preco).
    * Coordenadas do SCX sem compensacao (Result esta em Top = 0).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        THIS.ConfigurarCamposSelecao()
        THIS.ConfigurarGradeProdutos()
        THIS.ConfigurarCamposCusto()

        *-- abas de resultado completadas a partir do SCX legado
        LOCAL loc_oRes
        loc_oRes = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado
        THIS.ConfigurarSelecaoBotoes(loc_oRes.Page3)
        THIS.ConfigurarCustoGrade(loc_oRes.Page1)
        THIS.ConfigurarCustoAltPreco(loc_oRes.Page1.cnt_4c_Valor)
        THIS.ConfigurarAbaEstoque(loc_oRes.Page2)
        THIS.ConfigurarAbaFase(loc_oRes.Page4)
        THIS.ConfigurarAbaPag_Etiqueta(loc_oRes.Page5)
        THIS.ConfigurarAbaComposicao(loc_oRes.Page6)
        THIS.ConfigurarAbaPag_CodPai(loc_oRes.Page7)
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposSelecao - aba Selecao (Filtro Produtos): dados do produto
    * selecionado na grade (preenchidos no AfterRowColChange de grd_produtos).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposSelecao()
        LOCAL loc_oPg, loc_oCnt

        loc_oPg = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3

        *-- Moldura da imagem e imagem do produto
        loc_oPg.AddObject("shp_4c_Shape5", "Shape")
        loc_oPg.shp_4c_Shape5.Top           = 352
        loc_oPg.shp_4c_Shape5.Left          = 743
        loc_oPg.shp_4c_Shape5.Width         = 221
        loc_oPg.shp_4c_Shape5.Height        = 174
        loc_oPg.shp_4c_Shape5.BackStyle     = 0
        loc_oPg.shp_4c_Shape5.BorderStyle   = 1
        loc_oPg.shp_4c_Shape5.SpecialEffect = 0

        loc_oPg.AddObject("img_4c_FigJpg", "Image")
        loc_oPg.img_4c_FigJpg.Stretch = 1
        loc_oPg.img_4c_FigJpg.Top     = 357
        loc_oPg.img_4c_FigJpg.Left    = 745
        loc_oPg.img_4c_FigJpg.Width   = 217
        loc_oPg.img_4c_FigJpg.Height  = 165

        *-- Descritivo / Grande Grupo / Grupo / Subgrupo / Cor / Modelo
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label13", "Descritivo :", 70, 519, 56, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_DPro2s", 66, 580, 336, 21, "K!", "", 0, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label15", "Grande Grupo :", 91, 499, 76, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__cd_ggrupo", 87, 580, 65, 21, "", "", 10, "")
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__ds_ggrupo", 87, 646, 270, 21, "K!", "", 20, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_grupo", "Grupo :", 112, 537, 38, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__cd_grupo", 108, 580, 65, 21, "K!", "", 0, "")
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__ds_grupo", 108, 646, 270, 21, "K!", "", 20, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label2", "Subgrupo :", 132, 520, 55, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__cd_sgrupo", 129, 580, 65, 21, "K!", "", 6, "")
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__ds_sgrupo", 129, 646, 150, 21, "K!", "", 20, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label37", "Cod. Pai :", 132, 814, 49, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_Conjunto", 129, 864, 52, 21, "", "999999", 0, "", "Tahoma", 9, 0)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label8", "Cor Padr" + CHR(227) + "o :", 153, 512, 63, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_Cor", 150, 580, 65, 21, "", "", 0, "", "", 0, 0)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_DCor", 150, 646, 150, 21, "", "", 0, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label16", "Cod. Macro :", 153, 799, 64, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_CodMacro", 150, 864, 52, 21, "", "", 0, "", "Tahoma", 9, 0)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label14", "Modelo :", 174, 532, 43, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_CodFinP", 171, 580, 65, 21, "K", "", 0, "", "", 0, 0)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_DesFinP", 171, 646, 270, 21, "K", "", 0, "", "", 0, 0)

        *-- Grupo de Venda / Categoria / Fornecedor / Ref. Fornecedor / Classificacao
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label4", "Grupo de Venda :", 195, 489, 86, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_GrVenda", 192, 580, 80, 21, "K!", "", 10, "")
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_GrDvenda", 192, 661, 255, 21, "K!", "", 40, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label5", "Categoria :", 216, 519, 56, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_CdCategoria", 213, 580, 80, 21, "K!", "", 0, "")
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_DsCategoria", 213, 661, 255, 21, "K!", "", 20, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_fornecedor", "Fornecedor :", 237, 511, 64, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__cd_fornecedor", 234, 580, 80, 21, "K!", "", 10, "")
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__ds_fornecedor", 234, 661, 255, 21, "K!", "", 40, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_ref_fornecedor", "Ref. Fornecedor :", 258, 487, 88, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__ref_fornecedor", 255, 580, 190, 21, "K!", "", 20, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label7", "Classifica" + CHR(231) + CHR(227) + "o :", 258, 812, 70, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_Class", 255, 885, 31, 21, "K!", "", 3, "")

        *-- Localizacao / Unidade / Peso
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label10", "Localiza" + CHR(231) + CHR(227) + "o :", 279, 512, 63, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_Locals", 276, 580, 86, 21, "K!", "", 10, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_unidade", "Unidade :", 279, 680, 48, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__cd_unidade", 276, 739, 31, 21, "K!", "", 3, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label1", "Peso :", 279, 806, 32, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__peso_medio", 276, 841, 75, 21, "", "99,999.999", 0, 0)

        *-- Observacoes / Equivalente / Barra
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label6", "Observa" + CHR(231) + CHR(245) + "es :", 300, 503, 72, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__observacao1", 297, 580, 336, 21, "K!", "", 30, "")
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__observacao2", 318, 580, 336, 21, "K!", "", 30, "")
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label3", "Equivalente :", 342, 510, 65, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_Equivalente", 339, 580, 108, 21, "K!", "", 15, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label11", "Barra :", 363, 540, 35, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_VBars", 360, 580, 108, 21, "", "", 14, "")

        *-- cntDados1: qtd. minima, inclusao, ultima compra e fator de venda
        loc_oPg.AddObject("cnt_4c_Dados1", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Dados1
        loc_oCnt.Top       = 376
        loc_oCnt.Left      = 457
        loc_oCnt.Width     = 285
        loc_oCnt.Height    = 111
        loc_oCnt.BackStyle = 0
        loc_oCnt.BorderWidth = 0

        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Lbl_qtd_minima", "Qtd. M" + CHR(237) + "nima :", 8, 51, 66, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c__qtd_minima", 5, 123, 108, 21, "K9999,999.99", "9999,999.99", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label25", "Inclus" + CHR(227) + "o Data/Usuario :", 29, 2, 115, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Datainclusao", 26, 123, 74, 21, "", "", 0, {}, "", 0, 0)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_UsuInc", 26, 199, 84, 21, "", "99999999", 8, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label23", "Data Ult. Compra :", 50, 25, 92, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c__Dtucp", 47, 123, 74, 21, "", "", 0, {}, "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label24", "Valor Ult. Compra :", 71, 24, 93, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Vucp", 68, 123, 127, 21, "", "99,999.99999", 0, 0, "", 0, 3)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Mucp", 68, 252, 31, 21, "", "", 3, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Lbl_fator_venda", "Fator :", 92, 82, 35, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c__fator_venda", 89, 123, 127, 21, "", "99,999.99999", 0, 0)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c__fator_venda_moeda", 89, 252, 31, 21, "K!", "", 3, "", "", 0, 0)

        *-- Data/usuario de inclusao e ultima compra: fundo cinza claro no
        *-- legado (BackColor 240,240,240, DisabledForeColor azul)
        loc_oCnt.txt_4c_Datainclusao.BackColor = RGB(240, 240, 240)
        loc_oCnt.txt_4c_UsuInc.BackColor       = RGB(240, 240, 240)
        loc_oCnt.txt_4c__Dtucp.BackColor       = RGB(240, 240, 240)
        loc_oCnt.txt_4c_Vucp.BackColor         = RGB(240, 240, 240)
        loc_oCnt.txt_4c_Mucp.BackColor         = RGB(240, 240, 240)

        *-- Preco De / Desconto / Preco de Venda (Verdana 8 no legado)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label9", "Pre" + CHR(231) + "o De:", 489, 526, 49, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__PrecoDe", 486, 580, 108, 21, "", "9,999,999.99999", 0, 0, "Verdana", 8)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_PerDesc", 486, 690, 50, 21, "", "999.99", 0, 0, "Verdana", 8)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_pr_venda", "Pre" + CHR(231) + "o de Venda :", 510, 492, 84, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__pr_venda", 507, 594, 108, 21, "", "9,999,999.99999", 0, 0, "Verdana", 8)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__pr_venda_moeda", 508, 704, 31, 21, "K!", "", 3, "", "Verdana", 8)

        *-- "Consulte" (legado Visible = .F.: so aparece com preco bloqueado)
        loc_oPg.AddObject("lbl_4c_Consulte", "Label")
        loc_oPg.lbl_4c_Consulte.FontName  = "Verdana"
        loc_oPg.lbl_4c_Consulte.FontSize  = 11
        loc_oPg.lbl_4c_Consulte.FontBold  = .T.
        loc_oPg.lbl_4c_Consulte.Alignment = 2
        loc_oPg.lbl_4c_Consulte.AutoSize  = .F.
        loc_oPg.lbl_4c_Consulte.BackStyle = 1
        loc_oPg.lbl_4c_Consulte.BackColor = RGB(255, 255, 255)
        loc_oPg.lbl_4c_Consulte.ForeColor = RGB(90, 90, 90)
        loc_oPg.lbl_4c_Consulte.Caption   = "Consulte"
        loc_oPg.lbl_4c_Consulte.Top       = 489
        loc_oPg.lbl_4c_Consulte.Left      = 578
        loc_oPg.lbl_4c_Consulte.Width     = 162
        loc_oPg.lbl_4c_Consulte.Height    = 39
        loc_oPg.lbl_4c_Consulte.Visible   = .F.

        *-- Observacao de compras e descritivo completo (memos)
        THIS.AdicionarMemoResultado(loc_oPg, "obj_4c_GetObsCompras", 531, 579, 335, 45)
        THIS.AdicionarMemoResultado(loc_oPg, "obj_4c_GetDPro3s", 579, 579, 335, 49)

        *-- Legenda "Produto Descontinuado" (quadro amarelo)
        loc_oPg.AddObject("shp_4c_Shape1", "Shape")
        loc_oPg.shp_4c_Shape1.Top       = 562
        loc_oPg.shp_4c_Shape1.Left      = 6
        loc_oPg.shp_4c_Shape1.Width     = 15
        loc_oPg.shp_4c_Shape1.Height    = 17
        loc_oPg.shp_4c_Shape1.BackStyle = 1
        loc_oPg.shp_4c_Shape1.BackColor = RGB(255, 255, 128)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label12", "Produto Descontinuado", 563, 25, 114, 15)

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCamposCusto - aba Custo: containers cntCusto (preco composicao
    * x peso x fator = custo total, markup ideal), cntValor (precos de venda) e
    * cntCusto2, mais os campos soltos da direita (ICMS, estimado, custo medio,
    * adicional, fator custo, markup). Preenchidos no Click da aba (legado).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCamposCusto()
        LOCAL loc_oPg, loc_oCnt

        loc_oPg = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1

        *-- Tipos (tipo do componente selecionado na grade de custo)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label11", "Tipos :", 412, 42, 34, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_Tipos", 409, 79, 198, 23, "K!", "", 15, "", "Tahoma", 9, 0)

        *-- cntCusto
        loc_oPg.AddObject("cnt_4c_Custo", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Custo
        loc_oCnt.Top       = 437
        loc_oCnt.Left      = 33
        loc_oCnt.Width     = 727
        loc_oCnt.Height    = 60
        loc_oCnt.BackStyle = 0

        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label11", "Pre" + CHR(231) + "o Composi" + CHR(231) + CHR(227) + "o", 11, 9, 90, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Precoc", 27, 9, 108, 23, "", "99,999.99999", 0, 0, "", 0, 0)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Moedac", 27, 120, 30, 23, "K!", "", 3, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label3", "+", 32, 154, 13, 13)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label14", "Peso M" + CHR(233) + "dio", 11, 167, 55, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Peso", 27, 167, 80, 23, "", "9,999.999", 0, 0, "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label1", "X                                   =", 31, 251, 158, 16)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label16", "Fator Custo", 11, 263, 56, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Fcusto", 27, 263, 100, 23, "", "99,999.99999", 0, 0, "", 0, 0)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Moepc", 27, 365, 30, 23, "K!", "", 3, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Say1", "Custo Total ", 11, 412, 58, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Precop", 27, 412, 108, 23, "", "99,999.99999", 0, 0, "", 0, 0)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Moepesos", 27, 523, 31, 23, "K!", "", 3, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label2", "X                                    =", 31, 559, 8, 19)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label9", "MarkUp Ideal", 10, 572, 65, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Margem", 27, 572, 89, 23, "", "999.999999", 0, 0)

        *-- cntValor
        loc_oPg.AddObject("cnt_4c_Valor", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Valor
        loc_oCnt.Top       = 504
        loc_oCnt.Left      = 33
        loc_oCnt.Width     = 727
        loc_oCnt.Height    = 60
        loc_oCnt.BackStyle = 0

        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label14", "Mkp", 9, 10, 21, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_CFtio", 26, 10, 24, 23, "", "", 2, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label1", "Valor Adicional", 9, 41, 71, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Pftio", 26, 41, 92, 23, "", "99,999.99999", 0, 0)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Mftio", 26, 136, 31, 23, "", "", 3, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label19", "Pre" + CHR(231) + "o Venda Ideal", 9, 175, 88, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Precoi", 26, 175, 108, 23, "", "99,999.99999", 0, 0, "", 0, 0)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Moeideal", 26, 286, 31, 23, "K!", "", 3, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label12", "MarkUp", 10, 326, 36, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Margem", 26, 326, 57, 23, "", "999.999", 0, 0, "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label13", "Pre" + CHR(231) + "o Venda Atual", 9, 391, 88, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Precov", 26, 391, 108, 23, "", "99,999.99999", 0, 0, "", 0, 0)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Moedav", 26, 502, 31, 23, "K!", "", 3, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Label17", "Fator Venda", 9, 543, 59, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Fvenda", 26, 543, 95, 23, "", "99,999.99999", 0, 0, "", 0, 0)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c_Moepv", 26, 640, 31, 23, "K!", "", 3, "", "", 0, 0)

        *-- Campos soltos da direita (Tahoma 9 no legado)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_icms", "I.C.M.S. :", 404, 798, 50, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__icms", 400, 852, 140, 23, "", "999.99", 0, 0, "Tahoma", 9)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_vl_estimado", "Valor Estim. :", 429, 783, 65, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__vl_estimado", 425, 852, 107, 23, "", "99,999.99999", 0, 0, "Tahoma", 9)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__vl_estimado_moeda", 425, 961, 31, 23, "K!", "", 3, "", "Tahoma", 9)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label12", "Custo M" + CHR(233) + "dio :", 454, 780, 68, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_Cmedio", 450, 852, 107, 23, "", "99,999.99999", 0, 0, "Tahoma", 9)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__moem", 450, 961, 31, 23, "K!", "", 3, "", "Tahoma", 9)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Label13", "Adicional :", 479, 797, 51, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_Pftio", 475, 852, 107, 23, "", "99,999.99999", 0, 0)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_Mftio", 475, 961, 31, 23, "", "", 3, "", "", 0, 0)
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_fator_custo", "Fator Custo :", 504, 782, 66, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__fator_custo", 500, 852, 107, 23, "", "99,999.99999", 0, 0, "Tahoma", 9)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c__fator_custo_moeda", 500, 961, 31, 23, "K!", "", 3, "", "Tahoma", 9)

        *-- cntCusto2 (preco de custo + markup)
        loc_oPg.AddObject("cnt_4c_Custo2", "Container")
        loc_oCnt = loc_oPg.cnt_4c_Custo2
        loc_oCnt.Top       = 525
        loc_oCnt.Left      = 777
        loc_oCnt.Width     = 218
        loc_oCnt.Height    = 48
        loc_oCnt.BackStyle = 0
        loc_oCnt.BorderWidth = 0
        loc_oCnt.ForeColor = RGB(90, 90, 90)

        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Lbl_pr_custo", "Pr. Custo :", 3, 16, 54, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c__pr_custo", 0, 75, 107, 23, "", "99,999.99999", 0, 0, "Tahoma", 9)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c__pr_custo_moeda", 0, 184, 31, 23, "K!", "", 3, "", "Tahoma", 9)
        THIS.AdicionarRotuloFiltro(loc_oCnt, "lbl_4c_Lbl_margem", "MarkUp :", 29, 25, 45, 15)
        THIS.AdicionarCampoResultado(loc_oCnt, "txt_4c__margem", 25, 100, 115, 23, "", "9999.999", 0, 0, "Tahoma", 9, 1)

        *-- Markup (Cod. fator) da direita
        THIS.AdicionarRotuloFiltro(loc_oPg, "lbl_4c_Lbl_margem", "MarkUp :", 554, 802, 45, 15)
        THIS.AdicionarCampoResultado(loc_oPg, "txt_4c_CFtio", 550, 852, 23, 23, "", "", 2, "", "", 0, 0)

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - 1 = Pag_Consulta (filtros), 2 = Pag_Resultado (abas)
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        THIS.pgf_4c_Paginas.ActivePage = par_nPagina
        IF par_nPagina = 1
            THIS.this_cModoAtual = "LISTA"
            THIS.pgf_4c_Paginas.Page1.Enabled = .T.
            THIS.Caption = "Consulta Global de Produtos"
        ELSE
            THIS.this_cModoAtual = "RESULTADO"
        ENDIF
        THIS.AjustarBotoesPorModo()
        THIS.Refresh()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnConsultarClick - consulta usando os filtros e exibe o resultado.
    * A consulta em si (Consultar do BO) so avanca de pagina se executou.
    *--------------------------------------------------------------------------
    *--------------------------------------------------------------------------
    * Eventos principais (Fase 7)
    * SIGOPCGP eh tela de CONSULTA: herda de form (nao de frmcadastro), nao
    * tem Grupo_Op nem botoes Incluir/Alterar/Visualizar/Excluir, e a
    * propriedade pcescolha do SCX eh so declarada (nenhum dos 416 metodos a
    * le ou grava). Por isso este form NAO tem BtnIncluirClick,
    * BtnAlterarClick, BtnVisualizarClick nem BtnExcluirClick - cria-los
    * obrigaria a inventar botoes que o legado nao tem (PILAR 1).
    * Os eventos principais do legado sao, com o handler correspondente:
    *   grp_operacao.cmd_consulta.Click  -> BtnConsultarClick (abaixo)
    *   Commandgroup1 (limpar filtros)   -> BtnLimparClick
    *   cmdConjuge.Click                 -> BtnConjugeClick
    *   Commandgroup1 (lista operacoes)  -> BtnListaOperacoesClick
    *   Pag_Resultado.grp_operacao       -> BtnCancelarClick
    *   grp_operacao.cmd_cancela.Click   -> BtnEncerrarClick
    *--------------------------------------------------------------------------
    PROCEDURE BtnConsultarClick()
        LOCAL loc_oErro, loc_lExecutou, loc_oBO, loc_oPgFiltro

        loc_lExecutou = .F.
        loc_oBO       = THIS.this_oBusinessObject
        loc_oPgFiltro = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1

        TRY
            THIS.FormParaBO()
            IF !loc_oBO.this_lConsultaExecutada
                THIS.DesvincularResultados()
            ENDIF

            loc_lExecutou = loc_oBO.Consultar()
            THIS.AtualizarDatasAlteracao()

            IF loc_lExecutou
                THIS.PosConsulta()
            ELSE
                *-- validacao/consulta sem resultado: foco no campo indicado pelo BO
                IF !EMPTY(loc_oBO.this_cCampoFoco) AND PEMSTATUS(loc_oPgFiltro, loc_oBO.this_cCampoFoco, 5)
                    EVALUATE("loc_oPgFiltro." + loc_oBO.this_cCampoFoco + ".SetFocus()")
                ENDIF
                THIS.AtualizarCamposComposicao()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BtnConsultarClick")
            loc_lExecutou = .F.
        ENDTRY

        IF loc_lExecutou
            THIS.AlternarPagina(2)
            THIS.AtualizarDadosProduto()
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * Leitura dos controles do filtro (EVALUATE so para LEITURA - regra #15)
    *--------------------------------------------------------------------------
    PROCEDURE ObterTextoFiltro(par_cNome)
        LOCAL loc_xValor

        loc_xValor = EVALUATE("THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1." + par_cNome + ".Value")
        IF ISNULL(loc_xValor) OR INLIST(VARTYPE(loc_xValor), "D", "T", "L", "X", "O")
            RETURN ""
        ENDIF
        RETURN ALLTRIM(TRANSFORM(loc_xValor))
    ENDPROC

    PROCEDURE ObterNumeroFiltro(par_cNome)
        LOCAL loc_xValor

        loc_xValor = EVALUATE("THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1." + par_cNome + ".Value")
        DO CASE
            CASE ISNULL(loc_xValor)
                RETURN 0
            CASE VARTYPE(loc_xValor) = "N"
                RETURN loc_xValor
            CASE VARTYPE(loc_xValor) = "C"
                RETURN VAL(loc_xValor)
        ENDCASE
        RETURN 0
    ENDPROC

    PROCEDURE ObterDataFiltro(par_cNome)
        RETURN ConverterParaData(EVALUATE("THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1." + par_cNome + ".Value"))
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - transfere o filtro da tela para as properties do BO (as
    * mesmas variaveis locais que o cmd_consulta.Click legado montava)
    *--------------------------------------------------------------------------
    PROCEDURE FormParaBO()
        LOCAL loc_oBO, loc_cSit, loc_cImg

        loc_oBO = THIS.this_oBusinessObject

        WITH loc_oBO
            .this_cProdutoInicial   = THIS.ObterTextoFiltro("txt_4c__produto_inicial")
            .this_cProdutoFinal     = THIS.ObterTextoFiltro("txt_4c__produto_final")
            .this_cEquivalente      = THIS.ObterTextoFiltro("txt_4c_Equivalente")
            .this_nChkEquivalentes  = IIF(THIS.ObterNumeroFiltro("chk_4c_ChkEquivalentes") = 1, 1, 0)
            .this_cDescricao        = THIS.ObterTextoFiltro("txt_4c__descricao")
            .this_cDescritivo       = THIS.ObterTextoFiltro("txt_4c_Descritivo")
            .this_cDescCompleta     = THIS.ObterTextoFiltro("txt_4c_DCompl")
            .this_nCodBarras        = THIS.ObterNumeroFiltro("txt_4c_Barra")
            .this_cConjunto         = THIS.ObterTextoFiltro("txt_4c_Conjunto")
            .this_cCodMacro         = THIS.ObterTextoFiltro("txt_4c_CodMacro")
            .this_cPedraPrincipal   = THIS.ObterTextoFiltro("txt_4c_PedPrincs")
            .this_cLocalizacao      = THIS.ObterTextoFiltro("txt_4c_Locals")
            .this_nProdutoWeb       = THIS.ObterNumeroFiltro("obj_4c_OptWebs")
            .this_nDePor            = THIS.ObterNumeroFiltro("obj_4c_OptDePor")
            .this_nOff              = IIF(THIS.ObterNumeroFiltro("chk_4c_ChkOff") = 1, 1, 0)
            .this_cClassificacao    = THIS.ObterTextoFiltro("txt_4c__cClass")

            *-- Situacao / imagem: o legado compara o texto do combo
            loc_cSit = UPPER(THIS.ObterTextoFiltro("cbo_4c_CmbSituas"))
            .this_nSituacao = IIF(loc_cSit == "ATIVOS", 1, IIF(loc_cSit == "INATIVOS", 2, 3))
            loc_cImg = UPPER(THIS.ObterTextoFiltro("cbo_4c_CmbImagem"))
            .this_nImagem = IIF(loc_cImg == "C/IMAGEM", 1, IIF(loc_cImg == "S/IMAGEM", 2, 3))

            .this_cGrandeGrupo      = THIS.ObterTextoFiltro("txt_4c_Gde")
            .this_cCodGrupo         = THIS.ObterTextoFiltro("txt_4c__cd_grupo")
            .this_cDscGrupo         = THIS.ObterTextoFiltro("txt_4c__ds_grupo")
            .this_cCodSubGrupo      = THIS.ObterTextoFiltro("txt_4c__cd_sgrupo")
            .this_cDscSubGrupo      = THIS.ObterTextoFiltro("txt_4c__ds_sgrupo")
            .this_cLinhaInicial     = THIS.ObterTextoFiltro("txt_4c_Lin")
            .this_cLinhaFinal       = THIS.ObterTextoFiltro("txt_4c_Lin2")
            .this_cColecaoInicial   = THIS.ObterTextoFiltro("txt_4c_Col")
            .this_cColecaoFinal     = THIS.ObterTextoFiltro("txt_4c_Col1")
            .this_cCategoria        = THIS.ObterTextoFiltro("txt_4c_Categoria")
            .this_cDscCategoria     = THIS.ObterTextoFiltro("txt_4c_DCategoria")
            .this_cCor              = THIS.ObterTextoFiltro("txt_4c_Cor")
            .this_cDscCor           = THIS.ObterTextoFiltro("txt_4c_DCor")
            .this_cTamanho          = THIS.ObterTextoFiltro("txt_4c_Tam")
            .this_cDscTamanho       = THIS.ObterTextoFiltro("txt_4c__dTam")
            .this_cModeloInicial    = THIS.ObterTextoFiltro("txt_4c_CodFinP")
            .this_cModeloFinal      = THIS.ObterTextoFiltro("txt_4c_CodFinPF")
            .this_cFaixaPreco       = THIS.ObterTextoFiltro("txt_4c_FxPreco")

            .this_nPesoInicial      = THIS.ObterNumeroFiltro("txt_4c__peso_inicial")
            .this_nPesoFinal        = THIS.ObterNumeroFiltro("txt_4c__peso_final")
            .this_nDimProfundidade  = THIS.ObterNumeroFiltro("txt_4c__tamps")
            .this_nDimAltura        = THIS.ObterNumeroFiltro("txt_4c__tamas")
            .this_nDimComprimento   = THIS.ObterNumeroFiltro("txt_4c__tamcs")
            .this_nCustoInicial     = THIS.ObterNumeroFiltro("txt_4c__custo_inicial")
            .this_nCustoFinal       = THIS.ObterNumeroFiltro("txt_4c__custo_final")
            .this_cMoedaCusto       = THIS.ObterTextoFiltro("txt_4c__moe_custo")
            .this_nEstimadoInicial  = THIS.ObterNumeroFiltro("txt_4c__estimado_inicial")
            .this_nEstimadoFinal    = THIS.ObterNumeroFiltro("txt_4c__estimado_final")
            .this_cMoedaEstimado    = THIS.ObterTextoFiltro("txt_4c__moe_estimado")
            .this_nVendaInicial     = THIS.ObterNumeroFiltro("txt_4c__venda_inicial")
            .this_nVendaFinal       = THIS.ObterNumeroFiltro("txt_4c__venda_final")
            .this_cMoedaVenda       = THIS.ObterTextoFiltro("txt_4c__moe_venda")

            .this_cCodFornecedor    = THIS.ObterTextoFiltro("txt_4c__cd_fornecedor")
            .this_cDscFornecedor    = THIS.ObterTextoFiltro("txt_4c__ds_fornecedor")
            .this_cRefFornecedor    = THIS.ObterTextoFiltro("txt_4c__ref_fornecedor")
            .this_cRefFornecedorFim = THIS.ObterTextoFiltro("txt_4c_ReffsF")
            .this_nTipoRefFornec    = THIS.ObterNumeroFiltro("obj_4c_Opt_TpReffs")
            .this_cListaPrecos      = THIS.ObterTextoFiltro("txt_4c_Lista")
            .this_cPromocao         = THIS.ObterTextoFiltro("txt_4c__promo")

            .this_cEmpresa          = THIS.ObterTextoFiltro("txt_4c_Emps")
            .this_cDscEmpresa       = THIS.ObterTextoFiltro("txt_4c_DEmps")
            .this_cGrupoConta       = THIS.ObterTextoFiltro("txt_4c__Grupo")
            .this_cDscGrupoConta    = THIS.ObterTextoFiltro("txt_4c__NGrupo")
            .this_cConta            = THIS.ObterTextoFiltro("txt_4c_Conta")
            .this_cDscConta         = THIS.ObterTextoFiltro("txt_4c_NConta")
            .this_cEmpresaOperacao  = THIS.ObterTextoFiltro("txt_4c_EmpsO")
            .this_cEmpresaOperas    = THIS.ObterTextoFiltro("txt_4c_EmpsO")
            .this_cOperacao         = THIS.ObterTextoFiltro("txt_4c_Operacao")
            .this_nOperacaoItens    = THIS.ObterNumeroFiltro("txt_4c_Operacaoi")
            .this_cContaOperacao    = THIS.ObterTextoFiltro("txt_4c__ContaO")
            .this_cDscContaOperacao = THIS.ObterTextoFiltro("txt_4c__NContaO")
            .this_cCpfCnpj          = THIS.ObterTextoFiltro("txt_4c_CPF")
            .this_dDataInicial      = THIS.ObterDataFiltro("txt_4c__dt_inicial")
            .this_dDataFinal        = THIS.ObterDataFiltro("txt_4c__dt_final")
            .this_dAlteracaoInicial = THIS.ObterDataFiltro("txt_4c_DtAltI")
            .this_dAlteracaoFinal   = THIS.ObterDataFiltro("txt_4c_DtAltF")
            .this_nTipoData         = THIS.ObterNumeroFiltro("obj_4c_OptTpData")
            .this_nTipoDataCadastro = THIS.ObterNumeroFiltro("obj_4c_OptTpDtCad")
            .this_nOpcaoOperacao    = THIS.ObterNumeroFiltro("obj_4c_OptOperacao")
            .this_nOpcaoPagamento   = THIS.ObterNumeroFiltro("obj_4c_OptPagamento")
        ENDWITH

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizarDatasAlteracao - o legado preenche a data de alteracao que
    * faltava (inicial = final); reflete na tela o que o BO ajustou
    *--------------------------------------------------------------------------
    PROCEDURE AtualizarDatasAlteracao()
        LOCAL loc_oPg, loc_oBO

        loc_oPg = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_oBO = THIS.this_oBusinessObject
        IF !EMPTY(loc_oBO.this_dAlteracaoInicial) AND EMPTY(ConverterParaData(loc_oPg.txt_4c_DtAltI.Value))
            loc_oPg.txt_4c_DtAltI.Value = loc_oBO.this_dAlteracaoInicial
        ENDIF
        IF !EMPTY(loc_oBO.this_dAlteracaoFinal) AND EMPTY(ConverterParaData(loc_oPg.txt_4c_DtAltF.Value))
            loc_oPg.txt_4c_DtAltF.Value = loc_oBO.this_dAlteracaoFinal
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizarCamposComposicao - repinta a grade de composicao do filtro (o BO
    * remove as linhas vazias e devolve uma nova linha em branco)
    *--------------------------------------------------------------------------
    PROCEDURE AtualizarCamposComposicao()
        LOCAL loc_oGrd

        loc_oGrd = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1.grd_4c_Composicao
        IF USED("CsMatPrima")
            SELECT CsMatPrima
            GO TOP
        ENDIF
        loc_oGrd.Refresh()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * DesvincularResultados - legado: antes de refazer a consulta, as grades que
    * usam cursores do resultado perdem o RecordSource e os cursores sao
    * fechados (CrSigMvHst, CsFase, CrProdutos)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE DesvincularResultados()
        LOCAL loc_oRes

        loc_oRes = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado

        IF PEMSTATUS(loc_oRes.Page2, "grd_4c_grd_historico", 5)
            loc_oRes.Page2.grd_4c_grd_historico.RecordSource = ""
        ENDIF
        IF USED("CrSigMvHst")
            USE IN CrSigMvHst
        ENDIF

        IF PEMSTATUS(loc_oRes.Page4, "grd_4c_GradFase", 5)
            loc_oRes.Page4.grd_4c_GradFase.RecordSource = ""
        ENDIF
        IF USED("CsFase")
            USE IN CsFase
        ENDIF

        IF PEMSTATUS(loc_oRes.Page3, "grd_4c_Produtos", 5)
            loc_oRes.Page3.grd_4c_Produtos.RecordSource = ""
        ENDIF
        IF USED("CrProdutos")
            USE IN CrProdutos
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * PosConsulta - final do cmd_consulta.Click legado: zera filtro de etiquetas,
    * liga a grade de produtos ao CrProdutos, opcao "Geral" e primeiro produto
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE PosConsulta()
        LOCAL loc_oRes, loc_oSel

        loc_oRes = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado
        loc_oSel = loc_oRes.Page3

        *-- filtro de etiquetas da aba Pag_Etiqueta
        IF PEMSTATUS(loc_oRes.Page5, "txt_4c_Cor", 5)
            loc_oRes.Page5.txt_4c_Cor.Value = SPACE(4)
        ENDIF
        IF PEMSTATUS(loc_oRes.Page5, "txt_4c_Tam", 5)
            loc_oRes.Page5.txt_4c_Tam.Value = SPACE(4)
        ENDIF
        IF PEMSTATUS(loc_oRes.Page5, "txt_4c_Loc", 5)
            loc_oRes.Page5.txt_4c_Loc.Value = SPACE(10)
        ENDIF

        THIS.VincularGradeProdutos()
        loc_oSel.obj_4c_Optiongroup1.Value = 1
        SELECT CrProdutos
        SET FILTER TO
        GO TOP IN CrProdutos

        THIS.AtualizarCamposComposicao()
        THIS.pgf_4c_Paginas.Page1.Enabled = .F.
        loc_oSel.grd_4c_Produtos.Refresh()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarGradeProdutos - grd_produtos da aba Selecao (lista de produtos
    * encontrados). Sem RecordSource ate a 1a consulta: o cursor CrProdutos so
    * existe depois dela (regra #41). Largura das colunas por ULTIMO em
    * VincularGradeProdutos. Mais o OptionGroup Geral / Com Estoque / Sem Estoque.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarGradeProdutos()
        LOCAL loc_oPg, loc_oGrd, loc_nI

        loc_oPg = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3

        loc_oPg.AddObject("grd_4c_Produtos", "Grid")
        loc_oGrd = loc_oPg.grd_4c_Produtos
        loc_oGrd.ColumnCount   = 3
        loc_oGrd.FontName      = "Tahoma"
        loc_oGrd.FontSize      = 8
        loc_oGrd.DeleteMark    = .F.
        loc_oGrd.RecordMark    = .F.
        loc_oGrd.Highlight     = .T.
        loc_oGrd.HighlightRow  = .T.
        loc_oGrd.RowHeight     = 16
        loc_oGrd.ScrollBars    = 2
        loc_oGrd.Top           = 89
        loc_oGrd.Left          = 6
        loc_oGrd.Width         = 451
        loc_oGrd.Height        = 469
        loc_oGrd.GridLineColor = RGB(238, 238, 238)
        loc_oGrd.ReadOnly      = .T.

        FOR loc_nI = 1 TO 3
            loc_oGrd.Columns(loc_nI).FontName  = "Tahoma"
            loc_oGrd.Columns(loc_nI).FontSize  = 8
            loc_oGrd.Columns(loc_nI).Movable   = .F.
            loc_oGrd.Columns(loc_nI).Resizable = .F.
            loc_oGrd.Columns(loc_nI).ReadOnly  = .T.
            loc_oGrd.Columns(loc_nI).Header1.FontName  = "Tahoma"
            loc_oGrd.Columns(loc_nI).Header1.FontSize  = 8
            loc_oGrd.Columns(loc_nI).Header1.ForeColor = RGB(90, 90, 90)
            loc_oGrd.Columns(loc_nI).Header1.Alignment = 2
        ENDFOR
        loc_oGrd.Column1.Header1.Caption = "Produto"
        loc_oGrd.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
        loc_oGrd.Column3.Header1.Caption = "Off"
        loc_oGrd.Column1.Width = 108
        loc_oGrd.Column2.Width = 300
        loc_oGrd.Column3.Width = 20

        *-- Geral / Produtos Com Estoque / Produtos Sem Estoque (Option1..3 do legado)
        loc_oPg.AddObject("obj_4c_Optiongroup1", "OptionGroup")
        WITH loc_oPg.obj_4c_Optiongroup1
            .ButtonCount = 3
            .BackStyle   = 0
            .BorderStyle = 0
            .Top         = 63
            .Left        = 1
            .Width       = 338
            .Height      = 25
            .Value       = 1
            WITH .Buttons(1)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Geral"
                .ForeColor = RGB(90, 90, 90)
                .Left      = 5
                .Top       = 5
                .Width     = 43
                .Height    = 15
            ENDWITH
            WITH .Buttons(2)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Produtos Com Estoque"
                .ForeColor = RGB(90, 90, 90)
                .Left      = 67
                .Top       = 5
                .Width     = 127
                .Height    = 15
            ENDWITH
            WITH .Buttons(3)
                .FontName  = "Tahoma"
                .FontSize  = 8
                .BackStyle = 0
                .Caption   = "Produtos Sem Estoque"
                .ForeColor = RGB(90, 90, 90)
                .Left      = 207
                .Top       = 5
                .Width     = 126
                .Height    = 15
            ENDWITH
        ENDWITH

        BINDEVENT(loc_oPg.obj_4c_Optiongroup1, "InteractiveChange", THIS, "FiltrarListaProdutos")
        BINDEVENT(loc_oGrd, "AfterRowColChange", THIS, "GradeProdutosAfterRowColChange")
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * VincularGradeProdutos - liga a grade ao CrProdutos (legado: RecordSource +
    * ControlSource das 3 colunas; Off em preto com texto branco)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE VincularGradeProdutos()
        LOCAL loc_oGrd

        loc_oGrd = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.grd_4c_Produtos
        loc_oGrd.ColumnCount   = 3
        loc_oGrd.RecordSource  = "CrProdutos"
        loc_oGrd.Column1.ControlSource = "CrProdutos.cpros"
        loc_oGrd.Column2.ControlSource = "CrProdutos.dpros"
        loc_oGrd.Column3.ControlSource = "CrProdutos.Offs"
        *-- legado (Init): inativo (situas = 2) em vermelho, com equivalente em azul,
        *-- fora de linha (Produto Descontinuado) com fundo amarelo
        loc_oGrd.SetAll("DynamicForeColor", "IIF(CrProdutos.situas = 2, RGB(255,0,0), " + ;
            "IIF(CrProdutos.Cproeqs <> [ ], RGB(0,0,192), RGB(0,0,0)))", "Column")
        loc_oGrd.SetAll("DynamicBackColor", "IIF(CrProdutos.foralinha = 1, RGB(255,255,128), RGB(255,255,255))", "Column")
        *-- coluna Off: o legado atribui o RESULTADO de IIf(CrProdutos.Offs = 'S', ...)
        *-- (sem aspas externas) no Init, com o cursor vazio -> fica sempre branco/preto
        loc_oGrd.Column3.DynamicBackColor = "RGB(255,255,255)"
        loc_oGrd.Column3.DynamicForeColor = "RGB(0,0,0)"
        loc_oGrd.Column1.Header1.Caption = "Produto"
        loc_oGrd.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
        loc_oGrd.Column3.Header1.Caption = "Off"
        *-- Column.Width por ULTIMO (RecordSource/ControlSource resetam para 90)
        loc_oGrd.Column1.Width = 108
        loc_oGrd.Column2.Width = 300
        loc_oGrd.Column3.Width = 20
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * FiltrarListaProdutos - legado Selecao.Optiongroup1.OptionN.Click: Geral,
    * so com saldo (nTemSaldos <> 0) ou so sem saldo
    *--------------------------------------------------------------------------
    PROCEDURE FiltrarListaProdutos()
        LOCAL loc_oPg, loc_nOpcao

        IF !USED("CrProdutos")
            RETURN .T.
        ENDIF
        loc_oPg    = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3
        loc_nOpcao = loc_oPg.obj_4c_Optiongroup1.Value

        SELECT CrProdutos
        DO CASE
            CASE loc_nOpcao = 2
                SET FILTER TO NOT CrProdutos.nTemSaldos = 0
            CASE loc_nOpcao = 3
                SET FILTER TO CrProdutos.nTemSaldos = 0
            OTHERWISE
                SET FILTER TO
        ENDCASE
        GO TOP IN CrProdutos

        loc_oPg.grd_4c_Produtos.Refresh()
        IF !EOF("CrProdutos")
            THIS.AtualizarDadosProduto()
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * GradeProdutosAfterRowColChange - legado grd_produtos.AfterRowColChange
    * (parametro obrigatorio no handler de BINDEVENT)
    *--------------------------------------------------------------------------
    PROCEDURE GradeProdutosAfterRowColChange(par_nColIndex)
        THIS.AtualizarDadosProduto()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * DefinirValorSelecao - atribui .Value a um controle da aba Selecao pelo NOME
    * (STORE ... TO, regra #15); par_cContainer = "" ou nome de container filho
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE DefinirValorSelecao(par_cContainer, par_cNome, par_xValor)
        LOCAL loc_cCaminho

        loc_cCaminho = "THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3." + ;
            IIF(EMPTY(par_cContainer), "", par_cContainer + ".") + par_cNome
        STORE par_xValor TO (loc_cCaminho + ".Value")
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ExibirFotoProduto - transcrito do legado grd_produtos.AfterRowColChange
    * (bloco "If ThisForm.llUser"): decodifica CrTSigPro.FigJpgs (base64) para
    * um .jpg temporario NOVO a cada produto (Sys(2015)) e o exibe em FigJpg.
    *--------------------------------------------------------------------------
    PROCEDURE ExibirFotoProduto(par_oSel)
        LOCAL loc_cArquivo, loc_cFoto, loc_lTemFoto

        loc_lTemFoto = .F.
        IF THIS.llUser AND TYPE("CrTSigPro.FigJpgs") != "U"
            IF !ISNULL(CrTSigPro.FigJpgs) AND !EMPTY(CrTSigPro.FigJpgs)
                loc_lTemFoto = .T.
            ENDIF
        ENDIF

        par_oSel.img_4c_FigJpg.Visible = .F.
        par_oSel.img_4c_FigJpg.Picture = ""
        IF loc_lTemFoto
            CLEAR RESOURCES
            loc_cArquivo = SYS(2023) + "\" + go_4c_Sistema.Sys2015Tmp + SYS(2015) + ".jpg"
            loc_cFoto = STRCONV(STRTRAN(STRTRAN(STRTRAN(CrTSigPro.FigJpgs, ;
                "data:image/png;base64,", ""), "data:image/jpeg;base64,", ""), "data:image/jpg;base64,", ""), 14)
            STRTOFILE(loc_cFoto, loc_cArquivo)
            par_oSel.img_4c_FigJpg.Picture = (loc_cArquivo)
            par_oSel.img_4c_FigJpg.Visible = .T.
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizarDadosProduto - legado grd_produtos.AfterRowColChange: le o produto
    * corrente (BO.CarregarProdutoSelecionado -> CrTSigPro) e preenche a aba
    * Selecao, o preco de venda (moeda de etiqueta, arredondamento do grupo,
    * desconto sobre "Preco De") e o caption do form.
    *--------------------------------------------------------------------------
    PROCEDURE AtualizarDadosProduto()
        LOCAL loc_oBO, loc_oSel, loc_oRes, loc_oErro, loc_nVenda, loc_nPrecoDe, loc_cMoeda, loc_nCotEtq, loc_nCotVen
        LOCAL loc_nArred, loc_cConj, loc_cModelo

        IF !USED("CrProdutos") OR EOF("CrProdutos")
            RETURN .F.
        ENDIF

        loc_oBO  = THIS.this_oBusinessObject
        loc_oRes = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado
        loc_oSel = loc_oRes.Page3

        TRY
            IF loc_oBO.CarregarProdutoSelecionado(CrProdutos.cpros)
                SELECT CrTSigPro
                GO TOP

                THIS.DefinirValorSelecao("", "txt_4c__cd_fornecedor", NVL(CrTSigPro.ifors, ""))
                THIS.DefinirValorSelecao("", "txt_4c__ref_fornecedor", NVL(CrTSigPro.reffs, ""))
                THIS.DefinirValorSelecao("", "txt_4c__cd_grupo", NVL(CrTSigPro.cgrus, ""))
                THIS.DefinirValorSelecao("", "txt_4c__cd_sgrupo", NVL(CrTSigPro.sgrus, ""))
                THIS.DefinirValorSelecao("", "txt_4c__cd_unidade", NVL(CrTSigPro.cunis, ""))
                THIS.DefinirValorSelecao("cnt_4c_Dados1", "txt_4c__fator_venda", NVL(CrTSigPro.fvendas, 0))
                THIS.DefinirValorSelecao("cnt_4c_Dados1", "txt_4c__fator_venda_moeda", NVL(CrTSigPro.moepvs, ""))
                THIS.DefinirValorSelecao("", "txt_4c__peso_medio", NVL(CrTSigPro.pesoms, 0))
                THIS.DefinirValorSelecao("", "txt_4c_GrVenda", NVL(CrTSigPro.colecoes, ""))
                THIS.DefinirValorSelecao("", "txt_4c__ds_fornecedor", NVL(CrTSigPro.rclis, ""))
                THIS.DefinirValorSelecao("", "txt_4c__ds_grupo", NVL(CrTSigPro.dgrus, ""))
                THIS.DefinirValorSelecao("", "txt_4c__ds_sgrupo", IIF(USED("cursor_4c_SgruTmp"), NVL(cursor_4c_SgruTmp.descricaos, ""), ""))
                THIS.DefinirValorSelecao("", "txt_4c_GrDvenda", NVL(CrTSigPro.desccol, ""))
                THIS.DefinirValorSelecao("", "txt_4c_CdCategoria", NVL(CrTSigPro.categoria, ""))
                THIS.DefinirValorSelecao("", "txt_4c_DsCategoria", NVL(CrTSigPro.descCtg, ""))
                THIS.DefinirValorSelecao("", "txt_4c_DPro2s", NVL(CrTSigPro.DPro2s, ""))
                THIS.DefinirValorSelecao("", "txt_4c__observacao1", NVL(CrTSigPro.obspes, ""))
                THIS.DefinirValorSelecao("", "txt_4c__observacao2", NVL(CrTSigPro.obspeds, ""))
                THIS.DefinirValorSelecao("", "txt_4c_Cor", NVL(CrTSigPro.CodCors, ""))
                THIS.DefinirValorSelecao("", "txt_4c_DCor", IIF(USED("cursor_4c_CorTmp"), NVL(cursor_4c_CorTmp.Descs, ""), ""))
                THIS.DefinirValorSelecao("", "txt_4c_Class", NVL(CrTSigPro.cClass, ""))
                THIS.DefinirValorSelecao("", "txt_4c_Locals", NVL(CrTSigPro.Locals, ""))
                THIS.DefinirValorSelecao("cnt_4c_Dados1", "txt_4c_Datainclusao", ConverterParaData(CrTSigPro.dtincs))
                THIS.DefinirValorSelecao("cnt_4c_Dados1", "txt_4c_UsuInc", NVL(CrTSigPro.UsuIncs, ""))
                THIS.DefinirValorSelecao("cnt_4c_Dados1", "txt_4c__Dtucp", ConverterParaData(CrTSigPro.UltComps))
                THIS.DefinirValorSelecao("cnt_4c_Dados1", "txt_4c_Vucp", NVL(CrTSigPro.vultcomps, 0))
                THIS.DefinirValorSelecao("cnt_4c_Dados1", "txt_4c_Mucp", NVL(CrTSigPro.multcomps, ""))
                THIS.DefinirValorSelecao("", "txt_4c_Equivalente", NVL(CrTSigPro.cproeqs, ""))
                THIS.DefinirValorSelecao("cnt_4c_Dados1", "txt_4c__qtd_minima", NVL(CrTSigPro.qmins, 0))
                THIS.DefinirValorSelecao("", "txt_4c__cd_ggrupo", NVL(CrTSigPro.Mercs, ""))
                THIS.DefinirValorSelecao("", "txt_4c__ds_ggrupo", NVL(CrTSigPro.descgru, ""))
                THIS.DefinirValorSelecao("", "txt_4c_VBars", NVL(CrTSigPro.cbars, 0))
                THIS.DefinirValorSelecao("", "txt_4c_CodFinP", NVL(CrTSigPro.CodFinP, ""))
                THIS.DefinirValorSelecao("", "txt_4c_Conjunto", NVL(CrTSigPro.Conjunts, ""))
                THIS.DefinirValorSelecao("", "txt_4c_CodMacro", NVL(CrTSigPro.CodMacro, ""))
                THIS.DefinirValorSelecao("", "txt_4c_DesFinP", loc_oBO.this_cDscModelo)
                loc_oSel.obj_4c_GetDPro3s.Value     = NVL(CrTSigPro.DPro3s, "")
                loc_oSel.obj_4c_GetObsCompras.Value = NVL(CrTSigPro.Obscompras, "")

                *-- imagem do produto (legado grd_produtos.AfterRowColChange): com acesso
                *-- IMAGEM (llUser) a foto carrega a cada troca de linha; sem acesso, a foto
                *-- some e o botao "Visualizar Imagem" (Command1) volta a aparecer
                loc_oSel.cmd_4c_Command1.Visible = !THIS.llUser
                THIS.ExibirFotoProduto(loc_oSel)

                *-- preco de venda / Preco De / desconto
                loc_nPrecoDe = NVL(CrTSigPro.PrecoDe, 0)
                loc_nVenda   = NVL(CrTSigPro.pvens, 0)
                loc_cMoeda   = NVL(CrTSigPro.moevs, "")
                IF USED("crSigCdPam") AND TYPE("crSigCdPam.moedetqs") != "U" AND !EMPTY(NVL(crSigCdPam.moedetqs, ""))
                    loc_nCotEtq = 1
                    loc_nCotVen = 1
                    IF USED("crSigCdCot")
                        SELECT crSigCdCot
                        LOCATE FOR crSigCdCot.cmoes == crSigCdPam.moedetqs
                        IF FOUND()
                            loc_nCotEtq = crSigCdCot.valos
                        ENDIF
                        LOCATE FOR crSigCdCot.cmoes == CrTSigPro.moevs
                        IF FOUND()
                            loc_nCotVen = crSigCdCot.valos
                        ENDIF
                    ENDIF
                    loc_nVenda = ROUND(loc_nVenda * loc_nCotVen / loc_nCotEtq, 2)
                    loc_cMoeda = crSigCdPam.moedetqs
                ENDIF
                THIS.DefinirValorSelecao("", "txt_4c__PrecoDe", loc_nPrecoDe)
                THIS.DefinirValorSelecao("", "txt_4c_PerDesc", ;
                    IIF(!EMPTY(loc_nPrecoDe) AND !EMPTY(loc_nVenda), ((loc_nVenda / loc_nPrecoDe) * 100) - 100, 0))
                *-- arredondamento do grupo: menor multiplo do fator que alcanca o preco
                loc_nArred = NVL(CrTSigPro.arreds, 0)
                IF loc_nArred <> 0
                    loc_nVenda = MAX(1, CEILING(loc_nVenda / loc_nArred)) * loc_nArred
                ENDIF
                THIS.DefinirValorSelecao("", "txt_4c__pr_venda", loc_nVenda)
                THIS.DefinirValorSelecao("", "txt_4c__pr_venda_moeda", loc_cMoeda)

                *-- aba Cod. Pai so vale para produto de conjunto
                loc_cConj = NVL(CrTSigPro.Conjunts, "")
                loc_oRes.Page7.Enabled = !EMPTY(loc_cConj)
                IF PEMSTATUS(loc_oRes.Page7, "txt_4c_getConjunto", 5)
                    loc_oRes.Page7.txt_4c_getConjunto.Value = loc_cConj
                ENDIF

                THIS.Caption = "Consulta do Produto: " + ALLTRIM(NVL(CrTSigPro.cpros, "")) + " / " + ;
                    ALLTRIM(NVL(CrTSigPro.dpros, ""))
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em AtualizarDadosProduto")
        ENDTRY

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarListaOperacoes - Filtro.Principal.Commandgroup1 (botao "Lista",
    * 45x45 em 481,532) e o Valid de Get_Barra (LostFocus: BINDEVENT em Valid
    * nao dispara em TextBox)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarListaOperacoes()
        LOCAL loc_oPg, loc_cIcones

        loc_oPg     = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_cIcones = gc_4c_CaminhoFramework + "imagens\"

        loc_oPg.AddObject("cmd_4c_ListaOperacoes", "CommandButton")
        WITH loc_oPg.cmd_4c_ListaOperacoes
            .Top             = 532
            .Left            = 481
            .Width           = 45
            .Height          = 45
            .Caption         = ""
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .Picture         = loc_cIcones + "geral_arquivo_26.jpg"
            .DisabledPicture = loc_cIcones + "geral_arquivo_26.jpg"
            .ToolTipText     = "Lista"
        ENDWITH

        BINDEVENT(loc_oPg.cmd_4c_ListaOperacoes, "Click", THIS, "BtnListaOperacoesClick")
        BINDEVENT(loc_oPg.txt_4c_Barra, "LostFocus", THIS, "ValidarBarraFiltro")
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarBarraFiltro - legado Get_Barra.Valid: valida o codigo de barras e
    * preenche produto inicial/final (a regra mora no BO)
    *--------------------------------------------------------------------------
    PROCEDURE ValidarBarraFiltro()
        LOCAL loc_oPg, loc_oBO, loc_nBarra, loc_lOk, loc_oErro

        IF THIS.this_lEmLookup
            RETURN .T.
        ENDIF

        loc_oPg    = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_oBO    = THIS.this_oBusinessObject
        loc_nBarra = THIS.ObterNumeroFiltro("txt_4c_Barra")
        IF EMPTY(loc_nBarra)
            RETURN .T.
        ENDIF

        THIS.this_lEmLookup = .T.
        TRY
            loc_lOk = loc_oBO.LocalizarPorCodigoBarras(loc_nBarra)
            IF loc_lOk
                loc_oPg.txt_4c_Barra.Value            = loc_oBO.this_nCodBarras
                loc_oPg.txt_4c__produto_inicial.Value = loc_oBO.this_cProdutoInicial
                loc_oPg.txt_4c__produto_final.Value   = loc_oBO.this_cProdutoFinal
            ELSE
                IF !EMPTY(loc_oBO.this_cMensagemErro)
                    MsgAviso(loc_oBO.this_cMensagemErro, loc_oBO.this_cTituloAviso)
                ENDIF
                loc_oPg.txt_4c_Barra.Value = 0
            ENDIF
            THIS.InvalidarConsulta()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em ValidarBarraFiltro")
        ENDTRY
        THIS.this_lEmLookup = .F.
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnListaOperacoesClick - legado Filtro.Principal.Commandgroup1.Command1.Click:
    * lista as movimentacoes que casam com tipo/operacao/periodo/conta e abre o
    * picker FormSigPrEop; as marcadas viram o filtro crFilOper (se sobrar uma
    * so, preenche Operacao/Itens). O picker eh DataSession 1 (compartilhada) e
    * este form eh privado: origem e destino trafegam por arquivo temporario.
    * O Show() eh modal e fica FORA do TRY.
    *--------------------------------------------------------------------------
    PROCEDURE BtnListaOperacoesClick()
        LOCAL loc_oBO, loc_oPg, loc_oPick, loc_oErro, loc_nSessao, loc_cArqOrg, loc_cArqDst, loc_lPronto, loc_cCab

        loc_oBO     = THIS.this_oBusinessObject
        loc_oPg     = THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1
        loc_oPick   = .NULL.
        loc_lPronto = .F.
        loc_nSessao = SET("Datasession")
        loc_cArqOrg = ADDBS(SYS(2023)) + SYS(2015) + ".dbf"
        loc_cArqDst = ADDBS(SYS(2023)) + SYS(2015) + ".dbf"

        IF !USED("crFilOper")
            CREATE CURSOR crFilOper (EmpDopNums C(29))
        ENDIF

        TRY
            THIS.FormParaBO()
            IF loc_oBO.ListarMovimentacoes("cursor_4c_MovPick")
                loc_cCab = loc_oBO.this_cCabPrazo
                SELECT cursor_4c_MovPick
                COPY TO (loc_cArqOrg)
                USE IN cursor_4c_MovPick

                SET DATASESSION TO 1
                USE (loc_cArqOrg) IN 0 ALIAS cursor_4c_PickEopOrg
                IF USED("cursor_4c_PickEopDst")
                    USE IN cursor_4c_PickEopDst
                ENDIF
                SET NULL ON
                CREATE CURSOR cursor_4c_PickEopDst (EmpDopNums C(29))
                SET NULL OFF
                loc_oPick = CREATEOBJECT("FormSigPrEop", THIS, loc_cCab, "cursor_4c_PickEopOrg", "cursor_4c_PickEopDst")
                SET DATASESSION TO (loc_nSessao)
                loc_lPronto = (VARTYPE(loc_oPick) = "O")
            ENDIF
        CATCH TO loc_oErro
            SET DATASESSION TO (loc_nSessao)
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BtnListaOperacoesClick")
            loc_oPick   = .NULL.
            loc_lPronto = .F.
        ENDTRY

        IF loc_lPronto
            loc_oPick.Show()

            *-- devolve a selecao (sessao 1) para o filtro crFilOper (sessao do form)
            TRY
                SET DATASESSION TO 1
                IF USED("cursor_4c_PickEopDst")
                    SELECT cursor_4c_PickEopDst
                    COPY TO (loc_cArqDst)
                    USE IN cursor_4c_PickEopDst
                ENDIF
                IF USED("cursor_4c_PickEopOrg")
                    USE IN cursor_4c_PickEopOrg
                ENDIF
                SET DATASESSION TO (loc_nSessao)
                IF FILE(loc_cArqDst)
                    ZAP IN crFilOper
                    SELECT crFilOper
                    APPEND FROM (loc_cArqDst)
                ENDIF
            CATCH TO loc_oErro
                SET DATASESSION TO (loc_nSessao)
                MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em BtnListaOperacoesClick")
            ENDTRY

            IF RECCOUNT("crFilOper") = 1
                GO TOP IN crFilOper
                loc_oPg.txt_4c_Operacao.Value  = SUBSTR(crFilOper.EmpDopNums, 4, 20)
                loc_oPg.txt_4c_Operacaoi.Value = VAL(SUBSTR(crFilOper.EmpDopNums, 24, 6))
                loc_oPg.txt_4c_Operacao.Refresh()
                loc_oPg.txt_4c_Operacaoi.Refresh()
            ENDIF
            THIS.InvalidarConsulta()
        ENDIF

        IF FILE(loc_cArqOrg)
            ERASE (loc_cArqOrg)
        ENDIF
        IF FILE(loc_cArqDst)
            ERASE (loc_cArqDst)
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - botao Retornar (legado Pag_Resultado.grp_operacao.Click):
    * cancela a visualizacao do resultado e volta ao filtro (Page1)
    * (com chamada externa, o legado dispara o Cancelar/Encerrar da consulta)
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        IF !EMPTY(THIS.this_cChamadaExterna)
            THIS.BtnEncerrarClick()
        ELSE
            THIS.AlternarPagina(1)
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - legado: goSistema.ConsultaAberta = .F. + Release
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        IF TYPE("go_4c_Sistema") = "O" AND PEMSTATUS(go_4c_Sistema, "ConsultaAberta", 5)
            go_4c_Sistema.ConsultaAberta = .F.
        ENDIF
        THIS.Release()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * QueryUnload - fechamento por qualquer caminho tambem libera a flag
    * goSistema.ConsultaAberta (o legado so a zerava no botao Cancela)
    *--------------------------------------------------------------------------
    PROCEDURE QueryUnload()
        IF TYPE("go_4c_Sistema") = "O" AND PEMSTATUS(go_4c_Sistema, "ConsultaAberta", 5)
            go_4c_Sistema.ConsultaAberta = .F.
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * KeyPress do form (KeyPreview = .T.) - legado SIGOPCGP.KeyPress:
    * F8 (-7) ativa a busca por LIKE na classe de busca (goSistema.BuscaP)
    *--------------------------------------------------------------------------
    PROCEDURE KeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = -7
            IF TYPE("go_4c_Sistema") = "O" AND PEMSTATUS(go_4c_Sistema, "BuscaP", 5)
                go_4c_Sistema.BuscaP = .T.
            ENDIF
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - recarrega a lista de produtos do resultado conforme a
    * opcao Geral / Com estoque / Sem estoque (sem consulta nova ao banco)
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        IF THIS.this_cModoAtual = "RESULTADO"
            THIS.FiltrarListaProdutos()
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - LISTA (filtro) habilita a pagina Pag_Consulta;
    * RESULTADO a desabilita (legado: Pag_Consulta.Enabled = .F. apos consultar)
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        THIS.pgf_4c_Paginas.Page1.Enabled = (THIS.this_cModoAtual = "LISTA")
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos / BOParaForm - tela de consulta: nao ha registro a carregar;
    * limpar = botao Limpar do filtro e BOParaForm repinta os campos derivados
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        THIS.BtnLimparClick()
        RETURN .T.
    ENDPROC

    PROTECTED PROCEDURE BOParaForm()
        THIS.AtualizarDatasAlteracao()
        THIS.AtualizarCamposComposicao()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TornarControlesVisiveis - AddObject cria controles com Visible = .F.
    * Percorre recursivamente Pages de PageFrame e filhos de Container.
    * FILTRO OBRIGATORIO: containers/controles FLUTUANTES (Visible = .F. no
    * legado, alternados por botoes) NAO podem ser tornados visiveis. Para eles
    * so recursa nos filhos, sem tocar o Visible do proprio objeto - senao
    * o container apareceria VAZIO quando o botao o exibir.
    *-- gerado do SCX legado: filhos de fld_principal.Pag_Resultado.Result.Custo.cntValor
    PROTECTED PROCEDURE ConfigurarCustoAltPreco(par_oPg)
        par_oPg.AddObject("cmd_4c_altpreco", "CommandButton")
        WITH par_oPg.cmd_4c_altpreco
            .Top = 11
            .Left = 675
            .Height = 40
            .Width = 40
            .FontBold = .T.
            .FontName = "Verdana"
            .FontSize = 8
            .Picture = gc_4c_CaminhoIcones + "geral_calculadora_26.jpg"
            .Caption = ""
            .Enabled = .T.
            .ToolTipText = "Alterar Pre" + CHR(231) + "os"
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
        ENDWITH
    ENDPROC



    *-- gerado do SCX legado: filhos de fld_principal.Pag_Resultado.Result.Custo
    PROTECTED PROCEDURE ConfigurarCustoGrade(par_oPg)
        par_oPg.AddObject("grd_4c_grd_custo", "Grid")
        WITH par_oPg.grd_4c_grd_custo
            .ColumnCount = 9
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .Height = 387
            .Left = 6
            .ReadOnly = .T.
            .RecordMark = .F.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 8
            .Width = 901
            .GridLineColor = RGB(238, 238, 238)
            .Column2.Resizable = .F.
            .Column3.ReadOnly = .T.
            .Column9.Movable = .F.
            .Column7.FontSize = 8
            .Column3.FontSize = 8
            .Column1.Resizable = .F.
            .Column2.FontName = "Tahoma"
            .Column6.Width = 41
            .Column9.ReadOnly = .T.
            .Column5.Width = 75
            .Column5.Movable = .F.
            .Column2.Width = 332
            .Column5.InputMask = "99,999.999"
            .Column7.Width = 80
            .Column7.ReadOnly = .T.
            .Column6.Resizable = .F.
            .Column3.Alignment = 0
            .Column6.Movable = .F.
            .Column6.FontSize = 8
            .Column1.Format = "K"
            .Column9.Resizable = .F.
            .Column2.Format = "K"
            .Column5.Resizable = .F.
            .Column9.FontName = "Tahoma"
            .Column9.FontSize = 8
            .Column6.Alignment = 0
            .Column3.Resizable = .F.
            .Column5.FontName = "Tahoma"
            .Column6.ReadOnly = .T.
            .Column1.Movable = .F.
            .Column9.Width = 31
            .Column5.FontSize = 8
            .Column1.FontSize = 8
            .Column2.FontSize = 8
            .Column4.Width = 98
            .Column7.Movable = .F.
            .Column4.FontSize = 8
            .Column8.Movable = .F.
            .Column1.ReadOnly = .T.
            .Column8.FontName = "Tahoma"
            .Column8.FontSize = 8
            .Column5.ReadOnly = .T.
            .Column7.Alignment = 0
            .Column2.ReadOnly = .T.
            .Column7.FontName = "Tahoma"
            .Column3.FontName = "Tahoma"
            .Column4.ReadOnly = .T.
            .Column6.FontName = "Tahoma"
            .Column3.Width = 31
            .Column8.Resizable = .F.
            .Column4.FontName = "Tahoma"
            .Column4.Movable = .F.
            .Column8.ReadOnly = .T.
            .Column1.FontName = "Tahoma"
            .Column7.Resizable = .F.
            .Column8.Width = 75
            .Column4.InputMask = "99999,999.999"
            .Column4.Resizable = .F.
            .Column2.Movable = .F.
            .Column1.Width = 108
            .Column3.Movable = .F.
        ENDWITH
        par_oPg.grd_4c_grd_custo.Column1.ColumnOrder = 1
        par_oPg.grd_4c_grd_custo.Column2.ColumnOrder = 2
        par_oPg.grd_4c_grd_custo.Column5.ColumnOrder = 3
        par_oPg.grd_4c_grd_custo.Column3.ColumnOrder = 4
        par_oPg.grd_4c_grd_custo.Column8.ColumnOrder = 5
        par_oPg.grd_4c_grd_custo.Column9.ColumnOrder = 6
        par_oPg.grd_4c_grd_custo.Column7.ColumnOrder = 7
        par_oPg.grd_4c_grd_custo.Column4.ColumnOrder = 8
        par_oPg.grd_4c_grd_custo.Column6.ColumnOrder = 9
        par_oPg.grd_4c_grd_custo.Column1.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_custo.Column1.Header1.FontSize = 8
        par_oPg.grd_4c_grd_custo.Column1.Header1.Alignment = 2
        par_oPg.grd_4c_grd_custo.Column1.Header1.Caption = "Mat" + CHR(233) + "ria Prima"
        par_oPg.grd_4c_grd_custo.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_custo.Column2.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_custo.Column2.Header1.FontSize = 8
        par_oPg.grd_4c_grd_custo.Column2.Header1.Alignment = 2
        par_oPg.grd_4c_grd_custo.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
        par_oPg.grd_4c_grd_custo.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_custo.Column3.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_custo.Column3.Header1.FontSize = 8
        par_oPg.grd_4c_grd_custo.Column3.Header1.Caption = "Unid."
        par_oPg.grd_4c_grd_custo.Column3.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_custo.Column4.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_custo.Column4.Header1.FontSize = 8
        par_oPg.grd_4c_grd_custo.Column4.Header1.Alignment = 2
        par_oPg.grd_4c_grd_custo.Column4.Header1.Caption = "Pre" + CHR(231) + "o"
        par_oPg.grd_4c_grd_custo.Column4.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_custo.Column5.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_custo.Column5.Header1.FontSize = 8
        par_oPg.grd_4c_grd_custo.Column5.Header1.Alignment = 2
        par_oPg.grd_4c_grd_custo.Column5.Header1.Caption = "Quantidade"
        par_oPg.grd_4c_grd_custo.Column5.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_custo.Column6.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_custo.Column6.Header1.FontSize = 8
        par_oPg.grd_4c_grd_custo.Column6.Header1.Caption = "Moeda"
        par_oPg.grd_4c_grd_custo.Column6.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_custo.Column7.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_custo.Column7.Header1.FontSize = 8
        par_oPg.grd_4c_grd_custo.Column7.Header1.Alignment = 2
        par_oPg.grd_4c_grd_custo.Column7.Header1.Caption = "Observa" + CHR(231) + CHR(227) + "o"
        par_oPg.grd_4c_grd_custo.Column7.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_custo.Column8.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_custo.Column8.Header1.FontSize = 8
        par_oPg.grd_4c_grd_custo.Column8.Header1.Alignment = 2
        par_oPg.grd_4c_grd_custo.Column8.Header1.Caption = "Quantidade"
        par_oPg.grd_4c_grd_custo.Column8.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_custo.Column9.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_custo.Column9.Header1.FontSize = 8
        par_oPg.grd_4c_grd_custo.Column9.Header1.Alignment = 2
        par_oPg.grd_4c_grd_custo.Column9.Header1.Caption = "Unid."
        par_oPg.grd_4c_grd_custo.Column9.Header1.ForeColor = RGB(90, 90, 90)
    ENDPROC

    *-- grd_4c_grd_custo : RecordSource legado = CrSigPrCpo
    PROCEDURE Vincular_custo_grd_4c_grd_custo(par_oGrd)
        par_oGrd.RecordSource = "CrSigPrCpo"
        par_oGrd.Column2.ControlSource = "crSigPrCpo.DCompos"
        par_oGrd.Column5.ControlSource = "crSigPrCpo.Qtds"
        par_oGrd.Column3.ControlSource = "crSigPrCpo.UniCompos"
        par_oGrd.Column9.ControlSource = "crSigPrCpo.CUniPs"
        par_oGrd.Column4.ControlSource = "crSigPrCpo.PCompos"
        par_oGrd.Column8.ControlSource = "crSigPrCpo.Pesos"
        par_oGrd.Column7.ControlSource = "crSigPrCpo.ObsCompos"
        par_oGrd.Column1.ControlSource = "crSigPrCpo.Mats"
        par_oGrd.Column6.ControlSource = "crSigPrCpo.Moeds"
        par_oGrd.Column6.Width = 41
        par_oGrd.Column5.Width = 75
        par_oGrd.Column2.Width = 332
        par_oGrd.Column7.Width = 80
        par_oGrd.Column9.Width = 31
        par_oGrd.Column4.Width = 98
        par_oGrd.Column3.Width = 31
        par_oGrd.Column8.Width = 75
        par_oGrd.Column1.Width = 108
    ENDPROC



    *-- gerado do SCX legado: filhos de fld_principal.Pag_Resultado.Result.Selecao
    PROTECTED PROCEDURE ConfigurarSelecaoBotoes(par_oPg)
        par_oPg.AddObject("cnt_4c_Preco", "Container")
        WITH par_oPg.cnt_4c_Preco
            .Top = 88
            .Left = 6
            .Width = 454
            .Height = 471
            .BorderWidth = 0
            .Visible = .F.
        ENDWITH
        par_oPg.cnt_4c_Preco.AddObject("grd_4c_Grd_Preco", "Grid")
        WITH par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco
            .ColumnCount = 5
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .HeaderHeight = 15
            .Height = 318
            .Left = 0
            .ReadOnly = .T.
            .RecordMark = .F.
            .RowHeight = 15
            .ScrollBars = 2
            .Top = 0
            .Width = 447
            .GridLineColor = RGB(238, 238, 238)
            .GridLineColor = RGB(238, 238, 238)
            .Column5.Resizable = .F.
            .Column1.FontName = "Tahoma"
            .Column2.Movable = .F.
            .Column4.FontSize = 8
            .Column2.Visible = .T.
            .Column5.FontSize = 8
            .Column4.Width = 22
            .Column2.Width = 70
            .Column5.Width = 60
            .Column3.InputMask = "9999,999.99"
            .Column2.FontName = "Tahoma"
            .Column1.Visible = .T.
            .Column1.FontSize = 8
            .Column3.ReadOnly = .T.
            .Column4.FontName = "Tahoma"
            .Column1.Movable = .F.
            .Column5.InputMask = "9999,999.99"
            .Column1.Resizable = .F.
            .Column2.ReadOnly = .T.
            .Column3.Visible = .T.
            .Column5.FontName = "Tahoma"
            .Column3.Width = 70
            .Column3.Movable = .F.
            .Column4.Visible = .T.
            .Column3.FontName = "Tahoma"
            .Column4.Movable = .F.
            .Column2.FontSize = 8
            .Column4.ReadOnly = .T.
            .Column1.Width = 200
            .Column2.Resizable = .F.
            .Column3.Resizable = .F.
            .Column5.Movable = .F.
            .Column1.ReadOnly = .T.
            .Column4.Resizable = .F.
            .Column3.FontSize = 8
            .Column5.ReadOnly = .T.
        ENDWITH
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column1.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column1.Header1.FontSize = 8
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column1.Header1.Alignment = 2
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column1.Header1.Caption = "Lista de Pre" + CHR(231) + "o"
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column2.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column2.Header1.FontSize = 8
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column2.Header1.Alignment = 2
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column2.Header1.Caption = "T.Desconto"
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column3.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column3.Header1.FontSize = 8
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column3.Header1.Alignment = 2
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column3.Header1.Caption = "Unit" + CHR(225) + "rio"
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column4.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column4.Header1.FontSize = 8
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column4.Header1.Alignment = 2
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column4.Header1.Caption = "Moe"
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column5.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column5.Header1.Alignment = 2
        par_oPg.cnt_4c_Preco.grd_4c_Grd_Preco.Column5.Header1.Caption = "$ Parcela"
        par_oPg.cnt_4c_Preco.AddObject("cmd_4c_cmd_sair", "CommandButton")
        WITH par_oPg.cnt_4c_Preco.cmd_4c_cmd_sair
            .Top = 373
            .Left = 111
            .Height = 27
            .Width = 38
            .Caption = "Sair"
            .Style = 1
        ENDWITH
        par_oPg.AddObject("cmd_4c_Command2", "CommandButton")
        WITH par_oPg.cmd_4c_Command2
            .Top = 488
            .Left = 578
            .Height = 42
            .Width = 163
            .Caption = "Command2"
            .Style = 1
        ENDWITH
        par_oPg.AddObject("cmd_4c_Command1", "CommandButton")
        WITH par_oPg.cmd_4c_Command1
            .Top = 354
            .Left = 746
            .Height = 174
            .Width = 217
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Visualizar Imagem"
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
        ENDWITH
        par_oPg.AddObject("cmg_4c_Bot_Fornecedor", "CommandGroup")
        WITH par_oPg.cmg_4c_Bot_Fornecedor
            .ButtonCount = 1
            .AutoSize = .F.
            .BackStyle = 0
            .BorderStyle = 0
            .Value = 1
            .Height = 40
            .Left = 919
            .Top = 212
            .Width = 40
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
            .Command1.Themes = .F.
            .Command1.BackColor = RGB(255, 255, 255)
            .Command1.ForeColor = RGB(90, 90, 90)
            .Command1.Left = 0
            .Command1.Top = 0
            .Command1.SpecialEffect = 1
            .Command1.FontSize = 8
            .Command1.Width = 40
            .Command1.Picture = gc_4c_CaminhoIcones + "geral_enderecos_26.jpg"
            .Command1.ToolTipText = "Outros Fornecedores / Referencias de Fornecedor"
            .Command1.Caption = ""
            .Command1.FontName = "Verdana"
            .Command1.Height = 40
        ENDWITH
        par_oPg.AddObject("cmd_4c_btnProduto", "CommandButton")
        WITH par_oPg.cmd_4c_btnProduto
            .Top = 15
            .Left = 670
            .Height = 40
            .Width = 110
            .FontBold = .T.
            .FontItalic = .T.
            .FontName = "Comic Sans MS"
            .FontSize = 8
            .WordWrap = .T.
            .Picture = gc_4c_CaminhoIcones + "geral_palete_60.jpg"
            .Caption = "Cadastro Consulta"
            .Enabled = .T.
            .ToolTipText = "Cadastro do Produto"
            .Visible = .T.
            .PicturePosition = 1
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
        ENDWITH
        par_oPg.AddObject("cmd_4c_btnCaracters", "CommandButton")
        WITH par_oPg.cmd_4c_btnCaracters
            .Top = 15
            .Left = 10
            .Height = 40
            .Width = 110
            .FontBold = .T.
            .FontItalic = .T.
            .FontName = "Comic Sans MS"
            .FontSize = 8
            .Picture = gc_4c_CaminhoIcones + "geral_graficos_60.jpg"
            .Caption = "Caracteristica"
            .ToolTipText = "Caracter" + CHR(237) + "sticas"
            .Visible = .T.
            .PicturePosition = 1
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
        ENDWITH
        par_oPg.AddObject("cmd_4c_Bnt_Preco", "CommandButton")
        WITH par_oPg.cmd_4c_Bnt_Preco
            .Top = 15
            .Left = 120
            .Height = 40
            .Width = 110
            .FontBold = .T.
            .FontItalic = .T.
            .FontName = "Comic Sans MS"
            .FontSize = 8
            .Picture = gc_4c_CaminhoIcones + "geral_calculadora_60.jpg"
            .Caption = "Valores"
            .ToolTipText = "Valores"
            .Visible = .T.
            .PicturePosition = 1
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
        ENDWITH
        par_oPg.AddObject("cmd_4c_Imagem", "CommandButton")
        WITH par_oPg.cmd_4c_Imagem
            .Top = 15
            .Left = 230
            .Height = 40
            .Width = 110
            .FontBold = .T.
            .FontItalic = .T.
            .FontName = "Comic Sans MS"
            .FontSize = 8
            .Picture = gc_4c_CaminhoIcones + "geral_imagem_60.jpg"
            .Caption = "Imagem"
            .Enabled = .T.
            .ToolTipText = "Imagem"
            .Visible = .T.
            .PicturePosition = 1
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
        ENDWITH
        par_oPg.AddObject("cmd_4c_Listar", "CommandButton")
        WITH par_oPg.cmd_4c_Listar
            .Top = 15
            .Left = 340
            .Height = 40
            .Width = 110
            .FontBold = .T.
            .FontItalic = .T.
            .FontName = "Comic Sans MS"
            .FontSize = 8
            .Picture = gc_4c_CaminhoIcones + "geral_impressora_normal_60.jpg"
            .Caption = "Impress" + CHR(227) + "o"
            .ToolTipText = "Impress" + CHR(227) + "o de Composi" + CHR(231) + CHR(227) + "o"
            .PicturePosition = 1
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
        ENDWITH
        par_oPg.AddObject("cmd_4c_btnMinimo", "CommandButton")
        WITH par_oPg.cmd_4c_btnMinimo
            .Top = 15
            .Left = 450
            .Height = 40
            .Width = 110
            .FontBold = .T.
            .FontItalic = .T.
            .FontName = "Comic Sans MS"
            .FontSize = 8
            .Picture = gc_4c_CaminhoIcones + "geral_empilha_60.jpg"
            .Caption = "Est. M" + CHR(237) + "nimo"
            .ToolTipText = "Estoque M" + CHR(237) + "nimo"
            .PicturePosition = 1
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
        ENDWITH
        par_oPg.AddObject("cmd_4c_btnExportaJpg", "CommandButton")
        WITH par_oPg.cmd_4c_btnExportaJpg
            .Top = 15
            .Left = 560
            .Height = 40
            .Width = 110
            .FontBold = .T.
            .FontItalic = .T.
            .FontName = "Comic Sans MS"
            .FontSize = 8
            .Picture = gc_4c_CaminhoIcones + "exportar_72.png"
            .Caption = "Exporta JPG"
            .Enabled = .T.
            .ToolTipText = "Exportar JPG"
            .Visible = .T.
            .PicturePosition = 1
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
        ENDWITH
        par_oPg.AddObject("cmg_4c_cmdCaracts", "CommandGroup")
        WITH par_oPg.cmg_4c_cmdCaracts
            .ButtonCount = 1
            .AutoSize = .F.
            .BackStyle = 0
            .BorderStyle = 0
            .Value = 1
            .Height = 42
            .Left = 919
            .Top = 88
            .Width = 42
            .BackColor = RGB(255, 255, 255)
            .ToolTipText = "Caracter" + CHR(237) + "sticas do Produto"
            .Command1.BackColor = RGB(255, 255, 255)
            .Command1.PicturePosition = 13
            .Command1.Left = 0
            .Command1.Top = 0
            .Command1.SpecialEffect = 0
            .Command1.FontSize = 7
            .Command1.Width = 40
            .Command1.Picture = gc_4c_CaminhoIcones + "geral_caixa_26.jpg"
            .Command1.ToolTipText = "Caracter" + CHR(237) + "sticas do Produto"
            .Command1.Caption = ""
            .Command1.FontName = "Small Fonts"
            .Command1.Height = 40
        ENDWITH
        par_oPg.AddObject("cmg_4c_cmdServ", "CommandGroup")
        WITH par_oPg.cmg_4c_cmdServ
            .ButtonCount = 1
            .AutoSize = .F.
            .BackStyle = 0
            .BorderStyle = 0
            .Value = 1
            .Height = 42
            .Left = 919
            .Top = 129
            .Width = 42
            .BackColor = RGB(255, 255, 255)
            .ToolTipText = "Servi" + CHR(231) + "os do Produto"
            .Command1.BackColor = RGB(255, 255, 255)
            .Command1.PicturePosition = 13
            .Command1.Left = 0
            .Command1.Top = 0
            .Command1.SpecialEffect = 0
            .Command1.FontSize = 7
            .Command1.Width = 40
            .Command1.Picture = gc_4c_CaminhoIcones + "geral_lapis_26.jpg"
            .Command1.ToolTipText = "Servi" + CHR(231) + "os do Produto"
            .Command1.Caption = ""
            .Command1.FontName = "Small Fonts"
            .Command1.Height = 40
        ENDWITH
        par_oPg.AddObject("cmg_4c_cmdTam", "CommandGroup")
        WITH par_oPg.cmg_4c_cmdTam
            .ButtonCount = 1
            .AutoSize = .F.
            .BackStyle = 0
            .BorderStyle = 0
            .Value = 1
            .Height = 42
            .Left = 919
            .Top = 170
            .Width = 42
            .BackColor = RGB(255, 255, 255)
            .ToolTipText = "Tamanhos do Produto"
            .Command1.BackColor = RGB(255, 255, 255)
            .Command1.PicturePosition = 13
            .Command1.Left = 0
            .Command1.Top = 0
            .Command1.SpecialEffect = 0
            .Command1.FontSize = 7
            .Command1.Width = 40
            .Command1.Picture = gc_4c_CaminhoIcones + "geral_adicao_26.jpg"
            .Command1.ToolTipText = "Servi" + CHR(231) + "os do Produto"
            .Command1.Caption = ""
            .Command1.FontName = "Small Fonts"
            .Command1.Height = 40
        ENDWITH
        par_oPg.AddObject("cmd_4c_BtnCadastroAlterar", "CommandButton")
        WITH par_oPg.cmd_4c_BtnCadastroAlterar
            .Top = 15
            .Left = 780
            .Height = 40
            .Width = 110
            .FontBold = .T.
            .FontItalic = .T.
            .FontName = "Comic Sans MS"
            .FontSize = 8
            .WordWrap = .T.
            .Picture = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
            .Caption = "Alterar Cadastro"
            .Enabled = .T.
            .ToolTipText = "Cadastro do Produto"
            .Visible = .T.
            .PicturePosition = 1
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
        ENDWITH
        par_oPg.AddObject("cmg_4c_cmdDes", "CommandGroup")
        WITH par_oPg.cmg_4c_cmdDes
            .ButtonCount = 1
            .AutoSize = .F.
            .BackStyle = 0
            .BorderStyle = 0
            .Value = 1
            .Height = 42
            .Left = 919
            .Top = 254
            .Width = 42
            .BackColor = RGB(255, 255, 255)
            .ToolTipText = "ACB"
            .Command1.BackColor = RGB(255, 255, 255)
            .Command1.PicturePosition = 13
            .Command1.Left = 0
            .Command1.Top = 0
            .Command1.SpecialEffect = 0
            .Command1.FontSize = 7
            .Command1.Width = 40
            .Command1.Picture = gc_4c_CaminhoIcones + "geral_cores_60.jpg"
            .Command1.ToolTipText = "ACB"
            .Command1.Caption = ""
            .Command1.FontName = "Small Fonts"
            .Command1.Height = 40
        ENDWITH
    ENDPROC

    *-- grd_4c_Grd_Preco : RecordSource legado = 
    PROCEDURE Vincular_selecao_grd_4c_Grd_Preco(par_oGrd)
        par_oGrd.RecordSource = ""
        par_oGrd.Column4.ControlSource = ""
        par_oGrd.Column1.ControlSource = ""
        par_oGrd.Column2.ControlSource = ""
        par_oGrd.Column3.ControlSource = ""
        par_oGrd.Column4.Width = 22
        par_oGrd.Column2.Width = 70
        par_oGrd.Column5.Width = 60
        par_oGrd.Column3.Width = 70
        par_oGrd.Column1.Width = 200
    ENDPROC



    *-- gerado do SCX legado: filhos de fld_principal.Pag_Resultado.Result.Estoque
    PROTECTED PROCEDURE ConfigurarAbaEstoque(par_oPg)
        par_oPg.AddObject("txt_4c_getDEstos", "TextBox")
        WITH par_oPg.txt_4c_getDEstos
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .BorderStyle = 1
            .Height = 23
            .InputMask = ""
            .Left = 158
            .SpecialEffect = 1
            .Top = 222
            .Width = 294
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("lbl_4c_lbl_consulta", "Label")
        WITH par_oPg.lbl_4c_lbl_consulta
            .FontBold = .T.
            .FontItalic = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .Caption = "Estoque :"
            .Height = 15
            .Left = 19
            .Top = 8
            .Width = 53
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
        ENDWITH
        par_oPg.AddObject("opt_4c_Optiongroup1", "OptionGroup")
        WITH par_oPg.opt_4c_Optiongroup1
            .ButtonCount = 2
            .AutoSize = .T.
            .BackStyle = 0
            .BorderStyle = 0
            .Value = 2
            .Height = 25
            .Left = 75
            .Top = 3
            .Width = 168
            .Option1.Top = 5
            .Option1.FontName = "Tahoma"
            .Option2.Value = 1
            .Option1.Height = 15
            .Option2.BackStyle = 0
            .Option1.Width = 43
            .Option2.Top = 5
            .Option1.Caption = "Geral"
            .Option1.FontSize = 8
            .Option1.AutoSize = .T.
            .Option2.Caption = "Somente Positivo"
            .Option2.Left = 63
            .Option1.ForeColor = RGB(90, 90, 90)
            .Option1.BackStyle = 0
            .Option2.FontSize = 8
            .Option2.Height = 15
            .Option1.Value = 0
            .Option2.ForeColor = RGB(90, 90, 90)
            .Option2.Width = 100
            .Option2.AutoSize = .T.
            .Option2.FontName = "Tahoma"
            .Option1.Left = 5
        ENDWITH
        par_oPg.AddObject("grd_4c_grd_historico", "Grid")
        WITH par_oPg.grd_4c_grd_historico
            .ColumnCount = 10
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .Height = 243
            .Left = 11
            .ReadOnly = .T.
            .RecordMark = .F.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 254
            .Width = 866
            .GridLineColor = RGB(238, 238, 238)
            .Column2.Resizable = .F.
            .Column3.ReadOnly = .T.
            .Column7.FontSize = 8
            .Column3.FontSize = 8
            .Column9.InputMask = "9999,999.999"
            .Column1.Resizable = .F.
            .Column2.Alignment = 1
            .Column2.FontName = "Tahoma"
            .Column6.Width = 90
            .Column9.ReadOnly = .T.
            .Column5.Width = 20
            .Column5.Movable = .F.
            .Column6.InputMask = "99999,999.999"
            .Column2.Width = 55
            .Column8.FontName = "Tahoma"
            .Column7.Width = 120
            .Column7.ReadOnly = .T.
            .Column6.Resizable = .F.
            .Column6.ReadOnly = .T.
            .Column6.Movable = .F.
            .Column6.FontSize = 8
            .Column1.Format = "K"
            .Column2.Format = "K"
            .Column5.Resizable = .F.
            .Column9.FontName = "Tahoma"
            .Column9.FontSize = 8
            .Column9.Resizable = .F.
            .Column10.Width = 100
            .Column3.Resizable = .F.
            .Column5.FontName = "Tahoma"
            .Column10.FontName = "Tahoma"
            .Column1.Movable = .F.
            .Column9.Width = 90
            .Column5.FontSize = 8
            .Column1.FontSize = 8
            .Column2.FontSize = 8
            .Column4.Width = 90
            .Column7.Movable = .F.
            .Column4.FontSize = 8
            .Column8.Movable = .F.
            .Column1.ReadOnly = .T.
            .Column8.Resizable = .F.
            .Column8.FontSize = 8
            .Column5.ReadOnly = .T.
            .Column2.ReadOnly = .T.
            .Column7.FontName = "Tahoma"
            .Column3.FontName = "Tahoma"
            .Column4.ReadOnly = .T.
            .Column6.FontName = "Tahoma"
            .Column3.Width = 207
            .Column10.FontSize = 8
            .Column10.Movable = .F.
            .Column4.FontName = "Tahoma"
            .Column8.InputMask = "999,999.999"
            .Column4.Movable = .F.
            .Column8.ReadOnly = .T.
            .Column1.FontName = "Tahoma"
            .Column10.InputMask = "9999,999.999"
            .Column8.Width = 90
            .Column4.InputMask = "999,999.999"
            .Column4.Resizable = .F.
            .Column2.Movable = .F.
            .Column10.ReadOnly = .T.
            .Column1.Width = 74
            .Column3.Movable = .F.
            .Column9.Movable = .F.
        ENDWITH
        par_oPg.grd_4c_grd_historico.Column1.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column1.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column1.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column1.Header1.Caption = "Data"
        par_oPg.grd_4c_grd_historico.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column1.Header1.BackColor = RGB(220, 255, 220)
        par_oPg.grd_4c_grd_historico.Column2.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column2.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column2.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column2.Header1.Caption = "C" + CHR(243) + "digo"
        par_oPg.grd_4c_grd_historico.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column3.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column3.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column3.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column3.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
        par_oPg.grd_4c_grd_historico.Column3.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column4.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column4.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column4.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column4.Header1.Caption = "Qtd"
        par_oPg.grd_4c_grd_historico.Column4.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column5.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column5.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column5.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column5.Header1.Caption = "O"
        par_oPg.grd_4c_grd_historico.Column5.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column6.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column6.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column6.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column6.Header1.Caption = "Saldo"
        par_oPg.grd_4c_grd_historico.Column6.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column7.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column7.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column7.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column7.Header1.Caption = "Barras"
        par_oPg.grd_4c_grd_historico.Column7.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column8.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column8.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column8.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column8.Header1.Caption = "Qtd"
        par_oPg.grd_4c_grd_historico.Column8.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column9.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column9.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column9.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column9.Header1.Caption = "Saldo"
        par_oPg.grd_4c_grd_historico.Column9.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column10.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column10.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column10.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column10.Header1.Caption = "Fator"
        par_oPg.grd_4c_grd_historico.Column10.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.AddObject("lbl_4c_lbl_historico", "Label")
        WITH par_oPg.lbl_4c_lbl_historico
            .FontBold = .T.
            .FontItalic = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .Caption = "Hist" + CHR(243) + "rico"
            .Height = 15
            .Left = 11
            .Top = 238
            .Width = 52
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
        ENDWITH
        par_oPg.AddObject("grd_4c_Grd_Estoque", "Grid")
        WITH par_oPg.grd_4c_Grd_Estoque
            .ColumnCount = 10
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .Height = 195
            .Left = 11
            .ReadOnly = .T.
            .RecordMark = .F.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 27
            .Width = 866
            .ForeColor = RGB(0, 0, 0)
            .GridLineColor = RGB(238, 238, 238)
            .GridLineColor = RGB(238, 238, 238)
            .Column2.Resizable = .F.
            .Column3.ReadOnly = .T.
            .Column9.Movable = .F.
            .Column7.FontSize = 8
            .Column7.InputMask = "99,999,999.999"
            .Column3.FontSize = 8
            .Column9.InputMask = "99999999.999"
            .Column1.Resizable = .F.
            .Column2.FontName = "Tahoma"
            .Column1.ForeColor = RGB(0, 0, 0)
            .Column6.Width = 45
            .Column9.ReadOnly = .T.
            .Column10.ForeColor = RGB(0, 0, 0)
            .Column5.Width = 45
            .Column5.Movable = .F.
            .Column2.Width = 100
            .Column7.ForeColor = RGB(0, 0, 0)
            .Column8.FontName = "Tahoma"
            .Column7.Width = 100
            .Column7.ReadOnly = .T.
            .Column6.Resizable = .F.
            .Column6.ForeColor = RGB(0, 0, 0)
            .Column8.ForeColor = RGB(0, 0, 0)
            .Column6.Movable = .F.
            .Column6.FontSize = 8
            .Column3.FontName = "Tahoma"
            .Column9.FontName = "Tahoma"
            .Column9.FontSize = 8
            .Column9.Resizable = .F.
            .Column10.Width = 100
            .Column3.Resizable = .F.
            .Column5.FontName = "Tahoma"
            .Column10.FontName = "Tahoma"
            .Column6.ReadOnly = .T.
            .Column1.Movable = .F.
            .Column2.ForeColor = RGB(0, 0, 0)
            .Column5.ForeColor = RGB(0, 0, 0)
            .Column9.Width = 100
            .Column5.FontSize = 8
            .Column1.FontSize = 8
            .Column2.FontSize = 8
            .Column4.Width = 100
            .Column7.Movable = .F.
            .Column4.FontSize = 8
            .Column8.Movable = .F.
            .Column1.ReadOnly = .T.
            .Column10.Resizable = .F.
            .Column8.Resizable = .F.
            .Column8.FontSize = 8
            .Column5.ReadOnly = .T.
            .Column2.ReadOnly = .T.
            .Column7.FontName = "Tahoma"
            .Column4.ReadOnly = .T.
            .Column10.InputMask = "99999999.999"
            .Column6.FontName = "Tahoma"
            .Column3.Width = 100
            .Column10.FontSize = 8
            .Column3.ForeColor = RGB(0, 0, 0)
            .Column10.Movable = .F.
            .Column4.FontName = "Tahoma"
            .Column8.InputMask = "99999999.999"
            .Column4.Movable = .F.
            .Column4.ForeColor = RGB(0, 0, 0)
            .Column9.ForeColor = RGB(0, 0, 0)
            .Column8.ReadOnly = .T.
            .Column1.FontName = "Tahoma"
            .Column5.Resizable = .F.
            .Column7.Resizable = .F.
            .Column8.Width = 100
            .Column4.InputMask = "99,999,999.999"
            .Column4.Resizable = .F.
            .Column2.Movable = .F.
            .Column10.ReadOnly = .T.
            .Column1.Width = 45
            .Column3.Movable = .F.
        ENDWITH
        par_oPg.grd_4c_Grd_Estoque.Column1.ColumnOrder = 1
        par_oPg.grd_4c_Grd_Estoque.Column2.ColumnOrder = 2
        par_oPg.grd_4c_Grd_Estoque.Column3.ColumnOrder = 3
        par_oPg.grd_4c_Grd_Estoque.Column4.ColumnOrder = 4
        par_oPg.grd_4c_Grd_Estoque.Column5.ColumnOrder = 5
        par_oPg.grd_4c_Grd_Estoque.Column6.ColumnOrder = 6
        par_oPg.grd_4c_Grd_Estoque.Column7.ColumnOrder = 7
        par_oPg.grd_4c_Grd_Estoque.Column9.ColumnOrder = 8
        par_oPg.grd_4c_Grd_Estoque.Column10.ColumnOrder = 9
        par_oPg.grd_4c_Grd_Estoque.Column8.ColumnOrder = 10
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.Caption = "Emp"
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.BackColor = RGB(220, 255, 220)
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.Caption = "Grupo"
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.BackColor = RGB(212, 208, 200)
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.Caption = "Estoque"
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.Caption = "Qtd"
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.Caption = "Cor"
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.Caption = "Tam"
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.Caption = "Empenho"
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.Caption = "Qtd"
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.Caption = "Pedido Pend."
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column10.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column10.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column10.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column10.Header1.Caption = "Entrada Pend."
        par_oPg.grd_4c_Grd_Estoque.Column10.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.AddObject("cmg_4c_cmdOperacao", "CommandGroup")
        WITH par_oPg.cmg_4c_cmdOperacao
            .ButtonCount = 1
            .BackStyle = 0
            .BorderStyle = 0
            .Value = 1
            .Height = 100
            .Left = 912
            .Top = 384
            .Width = 80
            .Themes = .F.
            .Command1.Themes = .F.
            .Command1.BackColor = RGB(255, 255, 255)
            .Command1.FontBold = .T.
            .Command1.ForeColor = RGB(90, 90, 90)
            .Command1.Left = 0
            .Command1.Top = 0
            .Command1.FontItalic = .T.
            .Command1.FontSize = 8
            .Command1.Width = 75
            .Command1.Picture = gc_4c_CaminhoIcones + "geral_pastas_60.jpg"
            .Command1.ToolTipText = "Movimenta" + CHR(231) + CHR(227) + "o"
            .Command1.Caption = "Movimento"
            .Command1.FontName = "Comic Sans MS"
            .Command1.Height = 75
        ENDWITH
        par_oPg.AddObject("cnt_4c_Periodo_Historico", "Container")
        WITH par_oPg.cnt_4c_Periodo_Historico
            .Top = 501
            .Left = 11
            .Width = 266
            .Height = 41
            .BackStyle = 0
            .BorderWidth = 2
            .SpecialEffect = 2
            .Visible = .F.
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(90, 90, 90)
        ENDWITH
        par_oPg.cnt_4c_Periodo_Historico.AddObject("txt_4c_Get_Histf", "TextBox")
        WITH par_oPg.cnt_4c_Periodo_Historico.txt_4c_Get_Histf
            .Format = "K"
            .Height = 23
            .InputMask = ""
            .Left = 170
            .MaxLength = 10
            .SpecialEffect = 1
            .Top = 9
            .Width = 88
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.cnt_4c_Periodo_Historico.AddObject("lbl_4c_Say7", "Label")
        WITH par_oPg.cnt_4c_Periodo_Historico.lbl_4c_Say7
            .FontName = "Tahoma"
            .FontSize = 8
            .Alignment = 0
            .Caption = CHR(224)
            .Left = 159
            .Top = 13
            .Width = 8
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.cnt_4c_Periodo_Historico.AddObject("txt_4c_Get_HistI", "TextBox")
        WITH par_oPg.cnt_4c_Periodo_Historico.txt_4c_Get_HistI
            .Format = "K"
            .Height = 23
            .InputMask = ""
            .Left = 66
            .MaxLength = 10
            .SpecialEffect = 1
            .Top = 9
            .Width = 88
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.cnt_4c_Periodo_Historico.AddObject("lbl_4c_Say6", "Label")
        WITH par_oPg.cnt_4c_Periodo_Historico.lbl_4c_Say6
            .FontBold = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Periodo : "
            .Height = 15
            .Left = 15
            .Top = 13
            .Width = 48
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("cmg_4c_cmdPendentes", "CommandGroup")
        WITH par_oPg.cmg_4c_cmdPendentes
            .ButtonCount = 1
            .BackStyle = 0
            .BorderStyle = 0
            .Value = 1
            .Height = 100
            .Left = 912
            .Top = 308
            .Width = 80
            .Themes = .F.
            .Command1.Themes = .F.
            .Command1.BackColor = RGB(255, 255, 255)
            .Command1.FontBold = .T.
            .Command1.ForeColor = RGB(90, 90, 90)
            .Command1.Left = 0
            .Command1.Top = 0
            .Command1.FontItalic = .T.
            .Command1.FontSize = 8
            .Command1.Width = 75
            .Command1.Picture = gc_4c_CaminhoIcones + "geral_pendencia_60.jpg"
            .Command1.ToolTipText = "Pend" + CHR(234) + "ncias"
            .Command1.Caption = "Pend" + CHR(234) + "ncias"
            .Command1.FontName = "Comic Sans MS"
            .Command1.Height = 75
        ENDWITH
        par_oPg.AddObject("txt_4c_getOrigem", "TextBox")
        WITH par_oPg.txt_4c_getOrigem
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .BorderStyle = 1
            .Height = 23
            .InputMask = ""
            .Left = 369
            .SpecialEffect = 1
            .Top = 501
            .Width = 80
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say6", "Label")
        WITH par_oPg.lbl_4c_Say6
            .FontBold = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Origem :"
            .Height = 15
            .Left = 323
            .Top = 505
            .Width = 43
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("txt_4c_getDOrigem", "TextBox")
        WITH par_oPg.txt_4c_getDOrigem
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .BorderStyle = 1
            .Height = 23
            .InputMask = ""
            .Left = 451
            .SpecialEffect = 1
            .Top = 501
            .Width = 290
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("txt_4c_getDestino", "TextBox")
        WITH par_oPg.txt_4c_getDestino
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .BorderStyle = 1
            .Height = 23
            .InputMask = ""
            .Left = 369
            .SpecialEffect = 1
            .Top = 526
            .Width = 80
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say1", "Label")
        WITH par_oPg.lbl_4c_Say1
            .FontBold = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Destino :"
            .Height = 15
            .Left = 321
            .Top = 530
            .Width = 45
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("txt_4c_getDDestino", "TextBox")
        WITH par_oPg.txt_4c_getDDestino
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .BorderStyle = 1
            .Height = 23
            .InputMask = ""
            .Left = 451
            .SpecialEffect = 1
            .Top = 526
            .Width = 290
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("txt_4c_getVendedor", "TextBox")
        WITH par_oPg.txt_4c_getVendedor
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .BorderStyle = 1
            .Height = 23
            .InputMask = ""
            .Left = 369
            .SpecialEffect = 1
            .Top = 551
            .Width = 80
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say2", "Label")
        WITH par_oPg.lbl_4c_Say2
            .FontBold = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Vendedor :"
            .Height = 15
            .Left = 311
            .Top = 555
            .Width = 55
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("txt_4c_getDVendedor", "TextBox")
        WITH par_oPg.txt_4c_getDVendedor
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .BorderStyle = 1
            .Height = 23
            .InputMask = ""
            .Left = 451
            .SpecialEffect = 1
            .Top = 551
            .Width = 290
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("cnt_4c_grdCot", "Container")
        WITH par_oPg.cnt_4c_grdCot
            .Top = 293
            .Left = 698
            .Width = 177
            .Height = 176
            .SpecialEffect = 2
            .Enabled = .T.
            .Visible = .F.
            .BackColor = RGB(255, 255, 255)
        ENDWITH
        par_oPg.cnt_4c_grdCot.AddObject("grd_4c_grade_Cot", "Grid")
        WITH par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot
            .ColumnCount = 2
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .Height = 147
            .Left = 6
            .ReadOnly = .T.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 26
            .Width = 164
            .GridLineColor = RGB(238, 238, 238)
            .GridLineColor = RGB(238, 238, 238)
            .Column2.FontSize = 8
            .Column1.Movable = .F.
            .Column2.InputMask = ""
            .Column2.Resizable = .F.
            .Column2.ReadOnly = .T.
            .Column1.FontName = "Tahoma"
            .Column1.FontSize = 8
            .Column1.ReadOnly = .T.
            .Column2.FontName = "Tahoma"
            .Column2.Width = 100
            .Column1.Resizable = .F.
            .Column2.Movable = .F.
            .Column1.Width = 30
        ENDWITH
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column1.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column1.Header1.FontSize = 8
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column1.Header1.Alignment = 2
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column1.Header1.Caption = "Moe"
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.Header1.FontSize = 8
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.Header1.Alignment = 2
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.Header1.Caption = "Cotacao"
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.cnt_4c_grdCot.AddObject("lbl_4c_Titulo", "Label")
        WITH par_oPg.cnt_4c_grdCot.lbl_4c_Titulo
            .FontBold = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Alignment = 2
            .Caption = "T" + CHR(237) + "tulo da Grade"
            .Height = 16
            .Left = 3
            .Top = 7
            .Width = 170
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("chk_4c_Bot_Cotacoes", "CheckBox")
        WITH par_oPg.chk_4c_Bot_Cotacoes
            .Top = 257
            .Left = 885
            .Height = 26
            .Width = 33
            .FontName = "Verdana"
            .FontSize = 8
            .Picture = gc_4c_CaminhoIcones + "geral_adicao_26.jpg"
            .Alignment = 0
            .BackStyle = 0
            .Caption = ""
            .Value = .F.
            .SpecialEffect = 0
            .Style = 1
            .ToolTipText = "Mostra C" + CHR(226) + "mbio das moedas na data"
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
        ENDWITH
    ENDPROC

    *-- grd_4c_grd_historico : RecordSource legado = CrSigMvHst
    PROCEDURE Vincular_estoque_grd_4c_grd_historico(par_oGrd)
        par_oGrd.RecordSource = "CrSigMvHst"
        par_oGrd.Column2.ControlSource = ""
        par_oGrd.Column5.ControlSource = ""
        par_oGrd.Column3.ControlSource = ""
        par_oGrd.Column9.ControlSource = ""
        par_oGrd.Column4.ControlSource = ""
        par_oGrd.Column8.ControlSource = ""
        par_oGrd.Column7.ControlSource = ""
        par_oGrd.Column1.ControlSource = ""
        par_oGrd.Column6.ControlSource = ""
        par_oGrd.Column6.Width = 90
        par_oGrd.Column5.Width = 20
        par_oGrd.Column2.Width = 55
        par_oGrd.Column7.Width = 120
        par_oGrd.Column10.Width = 100
        par_oGrd.Column9.Width = 90
        par_oGrd.Column4.Width = 90
        par_oGrd.Column3.Width = 207
        par_oGrd.Column8.Width = 90
        par_oGrd.Column1.Width = 74
    ENDPROC

    *-- grd_4c_Grd_Estoque : RecordSource legado = crSigMvEst
    PROCEDURE Vincular_estoque_grd_4c_Grd_Estoque(par_oGrd)
        par_oGrd.RecordSource = "crSigMvEst"
        par_oGrd.Column2.ControlSource = "crSigMvEst.Grupos"
        par_oGrd.Column5.ControlSource = "crSigMvEst.CodCors"
        par_oGrd.Column9.ControlSource = "crSigMvEst.Pedidos"
        par_oGrd.Column3.ControlSource = "crSigMvEst.Estos"
        par_oGrd.Column4.ControlSource = "crSigMvEst.Sqtds"
        par_oGrd.Column10.ControlSource = "crSigMvEst.EntPends"
        par_oGrd.Column8.ControlSource = "crSigMvEst.SPesos"
        par_oGrd.Column7.ControlSource = "crSigMvEst.QtdEmpHs"
        par_oGrd.Column1.ControlSource = "crSigMvEst.Emps"
        par_oGrd.Column6.ControlSource = "crSigMvEst.CodTams"
        par_oGrd.Column6.Width = 45
        par_oGrd.Column5.Width = 45
        par_oGrd.Column2.Width = 100
        par_oGrd.Column7.Width = 100
        par_oGrd.Column10.Width = 100
        par_oGrd.Column9.Width = 100
        par_oGrd.Column4.Width = 100
        par_oGrd.Column3.Width = 100
        par_oGrd.Column8.Width = 100
        par_oGrd.Column1.Width = 45
    ENDPROC

    *-- grd_4c_grade_Cot : RecordSource legado = 
    PROCEDURE Vincular_estoque_grd_4c_grade_Cot(par_oGrd)
        par_oGrd.RecordSource = ""
        par_oGrd.Column2.ControlSource = ""
        par_oGrd.Column1.ControlSource = ""
        par_oGrd.Column2.Width = 100
        par_oGrd.Column1.Width = 30
    ENDPROC



    *-- gerado do SCX legado: filhos de fld_principal.Pag_Resultado.Result.Fase
    PROTECTED PROCEDURE ConfigurarAbaFase(par_oPg)
        par_oPg.AddObject("shp_4c_Shape5", "Shape")
        WITH par_oPg.shp_4c_Shape5
            .Top = 10
            .Left = 374
            .Height = 133
            .Width = 220
            .BackStyle = 0
            .BorderStyle = 1
            .BorderWidth = 2
            .SpecialEffect = 0
        ENDWITH
        par_oPg.AddObject("cnt_4c_Zoom", "Container")
        WITH par_oPg.cnt_4c_Zoom
            .Top = 2
            .Left = -7
            .Width = 1006
            .Height = 577
            .BackStyle = 1
            .SpecialEffect = 0
            .Visible = .F.
            .BackColor = RGB(255, 255, 255)
        ENDWITH
        par_oPg.cnt_4c_Zoom.AddObject("shp_4c_Shape5", "Shape")
        WITH par_oPg.cnt_4c_Zoom.shp_4c_Shape5
            .Top = 24
            .Left = 5
            .Height = 548
            .Width = 902
            .BackStyle = 0
            .BorderStyle = 1
            .BorderWidth = 2
            .SpecialEffect = 0
        ENDWITH
        par_oPg.cnt_4c_Zoom.AddObject("img_4c_FigJpg", "Image")
        WITH par_oPg.cnt_4c_Zoom.img_4c_FigJpg
            .Stretch = 1
            .Enabled = .F.
            .Height = 544
            .Left = 7
            .Top = 26
            .Width = 898
        ENDWITH
        par_oPg.cnt_4c_Zoom.AddObject("cmd_4c_Ok", "CommandButton")
        WITH par_oPg.cnt_4c_Zoom.cmd_4c_Ok
            .Top = 469
            .Left = 915
            .Height = 75
            .Width = 75
            .FontBold = .T.
            .FontItalic = .T.
            .FontName = "Comic Sans MS"
            .FontSize = 8
            .Picture = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
            .Caption = "[ESC] Sair"
            .ToolTipText = "[ESC] Sair"
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
        ENDWITH
        par_oPg.cnt_4c_Zoom.AddObject("lbl_4c_Label1", "Label")
        WITH par_oPg.cnt_4c_Zoom.lbl_4c_Label1
            .FontBold = .T.
            .FontName = "Tahoma"
            .BackStyle = 0
            .Caption = "Zoom"
            .Height = 17
            .Left = 9
            .Top = 3
            .Width = 40
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
        ENDWITH
        par_oPg.AddObject("grd_4c_GradFase", "Grid")
        WITH par_oPg.grd_4c_GradFase
            .ColumnCount = 4
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .GridLines = 3
            .GridLineWidth = 1
            .HeaderHeight = 16
            .Height = 291
            .Left = 9
            .Panel = 1
            .RecordMark = .F.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 26
            .Width = 358
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .GridLineColor = RGB(238, 238, 238)
            .GridLineColor = RGB(238, 238, 238)
            .Column1.FontName = "Tahoma"
            .Column2.Movable = .F.
            .Column4.FontSize = 8
            .Column2.Visible = .T.
            .Column2.FontBold = .F.
            .Column3.Movable = .F.
            .Column2.Width = 80
            .Column3.FontName = "Tahoma"
            .Column1.FontBold = .F.
            .Column4.ReadOnly = .T.
            .Column3.ForeColor = RGB(0, 0, 0)
            .Column2.FontName = "Tahoma"
            .Column1.Visible = .T.
            .Column1.FontSize = 8
            .Column4.Alignment = 0
            .Column2.BackColor = RGB(255, 255, 255)
            .Column4.FontName = "Tahoma"
            .Column1.Movable = .F.
            .Column1.Resizable = .F.
            .Column2.ReadOnly = .T.
            .Column3.Visible = .T.
            .Column1.Alignment = 0
            .Column4.BackColor = RGB(255, 255, 255)
            .Column3.FontBold = .F.
            .Column1.ForeColor = RGB(0, 0, 0)
            .Column3.Width = 23
            .Column4.Width = 188
            .Column3.Sparse = .F.
            .Column4.Visible = .T.
            .Column4.Resizable = .F.
            .Column1.BackColor = RGB(255, 255, 255)
            .Column4.ForeColor = RGB(0, 0, 0)
            .Column4.Movable = .F.
            .Column2.FontSize = 8
            .Column3.Alignment = 0
            .Column1.Width = 42
            .Column2.Resizable = .F.
            .Column2.ForeColor = RGB(0, 0, 0)
            .Column3.Resizable = .F.
            .Column1.ReadOnly = .T.
            .Column4.FontBold = .F.
            .Column3.BackColor = RGB(255, 255, 255)
            .Column3.FontSize = 8
            .Column2.Alignment = 0
            .Column4.Enabled = .T.
            .Column3.ReadOnly = .T.
        ENDWITH
        par_oPg.grd_4c_GradFase.Column1.ColumnOrder = 1
        par_oPg.grd_4c_GradFase.Column2.ColumnOrder = 2
        par_oPg.grd_4c_GradFase.Column4.ColumnOrder = 3
        par_oPg.grd_4c_GradFase.Column3.ColumnOrder = 4
        par_oPg.grd_4c_GradFase.Column1.Header1.FontBold = .F.
        par_oPg.grd_4c_GradFase.Column1.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_GradFase.Column1.Header1.FontSize = 8
        par_oPg.grd_4c_GradFase.Column1.Header1.Alignment = 2
        par_oPg.grd_4c_GradFase.Column1.Header1.Caption = "Ordem"
        par_oPg.grd_4c_GradFase.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_GradFase.Column1.Header1.BackColor = RGB(192, 192, 192)
        par_oPg.grd_4c_GradFase.Column2.Header1.FontBold = .F.
        par_oPg.grd_4c_GradFase.Column2.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_GradFase.Column2.Header1.FontSize = 8
        par_oPg.grd_4c_GradFase.Column2.Header1.Alignment = 2
        par_oPg.grd_4c_GradFase.Column2.Header1.Caption = "Processo"
        par_oPg.grd_4c_GradFase.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_GradFase.Column2.Header1.BackColor = RGB(192, 192, 192)
        par_oPg.grd_4c_GradFase.Column3.Header1.FontBold = .F.
        par_oPg.grd_4c_GradFase.Column3.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_GradFase.Column3.Header1.FontSize = 8
        par_oPg.grd_4c_GradFase.Column3.Header1.Alignment = 2
        par_oPg.grd_4c_GradFase.Column3.Header1.Caption = "Etq."
        par_oPg.grd_4c_GradFase.Column3.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_GradFase.Column3.Header1.BackColor = RGB(192, 192, 192)
        par_oPg.grd_4c_GradFase.Column4.Header1.FontBold = .F.
        par_oPg.grd_4c_GradFase.Column4.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_GradFase.Column4.Header1.FontSize = 8
        par_oPg.grd_4c_GradFase.Column4.Header1.Alignment = 2
        par_oPg.grd_4c_GradFase.Column4.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
        par_oPg.grd_4c_GradFase.Column4.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_GradFase.Column4.Header1.BackColor = RGB(192, 192, 192)
        par_oPg.AddObject("edt_4c_Get_Obs", "EditBox")
        WITH par_oPg.edt_4c_Get_Obs
            .Format = ""
            .Height = 156
            .Left = 375
            .ReadOnly = .T.
            .Top = 145
            .Width = 476
        ENDWITH
        par_oPg.AddObject("img_4c_FigJpg", "Image")
        WITH par_oPg.img_4c_FigJpg
            .Stretch = 1
            .Enabled = .F.
            .Height = 129
            .Left = 376
            .Top = 12
            .Width = 216
        ENDWITH
        par_oPg.AddObject("cmd_4c_AltObs", "CommandButton")
        WITH par_oPg.cmd_4c_AltObs
            .Top = 145
            .Left = 854
            .Height = 45
            .Width = 45
            .FontBold = .T.
            .FontName = "Verdana"
            .FontSize = 8
            .Picture = gc_4c_CaminhoIcones + "cadastro_alterar_26.jpg"
            .Caption = ""
            .Enabled = .F.
            .ToolTipText = "Alterar Observa" + CHR(231) + CHR(227) + "o"
            .Visible = .T.
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say1", "Label")
        WITH par_oPg.lbl_4c_Say1
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Mat" + CHR(233) + "ria-Prima : "
            .Left = 37
            .Top = 548
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("txt_4c_Get_dCompos", "TextBox")
        WITH par_oPg.txt_4c_Get_dCompos
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Format = "K"
            .InputMask = ""
            .Left = 131
            .ReadOnly = .F.
            .Top = 545
            .Width = 220
        ENDWITH
        par_oPg.AddObject("grd_4c_grd_consumo", "Grid")
        WITH par_oPg.grd_4c_grd_consumo
            .ColumnCount = 7
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .Height = 211
            .Left = 8
            .ReadOnly = .T.
            .RecordMark = .F.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 332
            .Width = 899
            .GridLineColor = RGB(238, 238, 238)
            .Column2.Resizable = .F.
            .Column3.ReadOnly = .T.
            .Column7.FontName = "Tahoma"
            .Column7.FontSize = 8
            .Column3.FontSize = 8
            .Column1.Resizable = .F.
            .Column2.Alignment = 0
            .Column1.Visible = .T.
            .Column6.Width = 395
            .Column5.Width = 104
            .Column5.Movable = .F.
            .Column2.Width = 31
            .Column7.Width = 62
            .Column7.ReadOnly = .T.
            .Column4.Alignment = 1
            .Column6.Resizable = .F.
            .Column3.Alignment = 1
            .Column5.Visible = .T.
            .Column6.FontSize = 8
            .Column1.Format = "K"
            .Column5.Alignment = 0
            .Column3.FontName = "Tahoma"
            .Column6.Alignment = 0
            .Column3.Resizable = .F.
            .Column5.FontName = "Tahoma"
            .Column6.ReadOnly = .T.
            .Column2.Visible = .T.
            .Column4.Visible = .T.
            .Column5.FontSize = 8
            .Column1.Movable = .F.
            .Column6.Movable = .F.
            .Column3.InputMask = "99,999.999"
            .Column1.FontSize = 8
            .Column2.FontSize = 8
            .Column4.Width = 80
            .Column7.Visible = .T.
            .Column4.FontSize = 8
            .Column3.Movable = .F.
            .Column1.ReadOnly = .T.
            .Column5.ReadOnly = .T.
            .Column6.Visible = .T.
            .Column6.FontName = "Tahoma"
            .Column4.ReadOnly = .T.
            .Column3.Visible = .T.
            .Column3.Width = 80
            .Column4.FontName = "Tahoma"
            .Column4.Movable = .F.
            .Column1.FontName = "Tahoma"
            .Column5.Resizable = .F.
            .Column1.Alignment = 0
            .Column4.InputMask = "99,999.999"
            .Column4.Resizable = .F.
            .Column2.Movable = .F.
            .Column1.Width = 118
            .Column2.FontName = "Tahoma"
            .Column2.ReadOnly = .T.
        ENDWITH
        par_oPg.grd_4c_grd_consumo.Column1.ColumnOrder = 1
        par_oPg.grd_4c_grd_consumo.Column4.ColumnOrder = 2
        par_oPg.grd_4c_grd_consumo.Column2.ColumnOrder = 3
        par_oPg.grd_4c_grd_consumo.Column5.ColumnOrder = 4
        par_oPg.grd_4c_grd_consumo.Column6.ColumnOrder = 5
        par_oPg.grd_4c_grd_consumo.Column3.ColumnOrder = 6
        par_oPg.grd_4c_grd_consumo.Column7.ColumnOrder = 7
        par_oPg.grd_4c_grd_consumo.Column1.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_consumo.Column1.Header1.FontSize = 8
        par_oPg.grd_4c_grd_consumo.Column1.Header1.Alignment = 2
        par_oPg.grd_4c_grd_consumo.Column1.Header1.Caption = "Mat" + CHR(233) + "ria Prima"
        par_oPg.grd_4c_grd_consumo.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_consumo.Column2.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_consumo.Column2.Header1.FontSize = 8
        par_oPg.grd_4c_grd_consumo.Column2.Header1.Caption = "Unid."
        par_oPg.grd_4c_grd_consumo.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_consumo.Column3.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_consumo.Column3.Header1.FontSize = 8
        par_oPg.grd_4c_grd_consumo.Column3.Header1.Alignment = 2
        par_oPg.grd_4c_grd_consumo.Column3.Header1.Caption = "Consumo"
        par_oPg.grd_4c_grd_consumo.Column3.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_consumo.Column4.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_consumo.Column4.Header1.FontSize = 8
        par_oPg.grd_4c_grd_consumo.Column4.Header1.Alignment = 2
        par_oPg.grd_4c_grd_consumo.Column4.Header1.Caption = "Quantidade"
        par_oPg.grd_4c_grd_consumo.Column4.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_consumo.Column5.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_consumo.Column5.Header1.FontSize = 8
        par_oPg.grd_4c_grd_consumo.Column5.Header1.Alignment = 2
        par_oPg.grd_4c_grd_consumo.Column5.Header1.Caption = "Processo"
        par_oPg.grd_4c_grd_consumo.Column5.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_consumo.Column6.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_consumo.Column6.Header1.FontSize = 8
        par_oPg.grd_4c_grd_consumo.Column6.Header1.Alignment = 2
        par_oPg.grd_4c_grd_consumo.Column6.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
        par_oPg.grd_4c_grd_consumo.Column6.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_consumo.Column7.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_consumo.Column7.Header1.FontSize = 8
        par_oPg.grd_4c_grd_consumo.Column7.Header1.Alignment = 2
        par_oPg.grd_4c_grd_consumo.Column7.Header1.Caption = "Categoria"
        par_oPg.grd_4c_grd_consumo.Column7.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.AddObject("lbl_4c_Say2", "Label")
        WITH par_oPg.lbl_4c_Say2
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Consumo :"
            .Left = 11
            .Top = 314
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("obj_4c_Bot_Zoom", "CommandGroup")
        WITH par_oPg.obj_4c_Bot_Zoom
            .ButtonCount = 1
            .BackStyle = 0
            .BorderStyle = 0
            .Value = 1
            .Height = 100
            .Left = 908
            .Top = 396
            .Width = 80
            .Visible = .F.
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
            .Command1.Themes = .F.
            .Command1.BackColor = RGB(255, 255, 255)
            .Command1.FontBold = .T.
            .Command1.ForeColor = RGB(90, 90, 90)
            .Command1.Left = 0
            .Command1.Top = 0
            .Command1.FontItalic = .T.
            .Command1.FontSize = 8
            .Command1.Width = 75
            .Command1.Picture = gc_4c_CaminhoIcones + "geral_lupa_60.jpg"
            .Command1.ToolTipText = "Zoom"
            .Command1.Caption = "Zoom"
            .Command1.FontName = "Comic Sans MS"
            .Command1.Height = 75
        ENDWITH
        par_oPg.AddObject("cmg_4c_cmdgFigura", "CommandGroup")
        WITH par_oPg.cmg_4c_cmdgFigura
            .ButtonCount = 1
            .AutoSize = .F.
            .BackStyle = 0
            .BorderStyle = 0
            .Value = 1
            .Enabled = .F.
            .Height = 40
            .Left = 597
            .Top = 101
            .Width = 40
            .Command1.Themes = .F.
            .Command1.BackColor = RGB(255, 255, 255)
            .Command1.Enabled = .T.
            .Command1.Left = 0
            .Command1.Top = 0
            .Command1.FontSize = 7
            .Command1.Width = 40
            .Command1.Picture = gc_4c_CaminhoIcones + "geral_picture_26.jpg"
            .Command1.WordWrap = .T.
            .Command1.ToolTipText = "Capturar Imagem do Produto"
            .Command1.Caption = ""
            .Command1.Height = 40
        ENDWITH
    ENDPROC

    *-- grd_4c_GradFase : RecordSource legado = CsFase
    PROCEDURE Vincular_Fase_grd_4c_GradFase(par_oGrd)
        par_oGrd.RecordSource = "CsFase"
        par_oGrd.Column4.ControlSource = "CsFase.descrs"
        par_oGrd.Column1.ControlSource = "CsFase.ordems"
        par_oGrd.Column2.ControlSource = "CsFase.grupos"
        par_oGrd.Column3.ControlSource = "CsFase.etiquetas"
        par_oGrd.Column2.Width = 80
        par_oGrd.Column3.Width = 23
        par_oGrd.Column4.Width = 188
        par_oGrd.Column1.Width = 42
    ENDPROC

    *-- grd_4c_grd_consumo : RecordSource legado = crSigPrCpo
    PROCEDURE Vincular_Fase_grd_4c_grd_consumo(par_oGrd)
        par_oGrd.RecordSource = "crSigPrCpo"
        par_oGrd.Column2.ControlSource = "crSigPrCpo.UniCompos"
        par_oGrd.Column5.ControlSource = "crSigPrCpo.Grupos"
        par_oGrd.Column3.ControlSource = "crSigPrCpo.QtsCons"
        par_oGrd.Column4.ControlSource = "crSigPrCpo.Qtds"
        par_oGrd.Column7.ControlSource = "crSigPrCpo.Cats"
        par_oGrd.Column1.ControlSource = "crSigPrCpo.Mats"
        par_oGrd.Column6.ControlSource = "crSigPrCpo.DscGrp"
        par_oGrd.Column6.Width = 395
        par_oGrd.Column5.Width = 104
        par_oGrd.Column2.Width = 31
        par_oGrd.Column7.Width = 62
        par_oGrd.Column4.Width = 80
        par_oGrd.Column3.Width = 80
        par_oGrd.Column1.Width = 118
    ENDPROC



    *-- gerado do SCX legado: filhos de fld_principal.Pag_Resultado.Result.Pag_CodPai
    PROTECTED PROCEDURE ConfigurarAbaPag_CodPai(par_oPg)
        par_oPg.AddObject("shp_4c_sh_Refs", "Shape")
        WITH par_oPg.shp_4c_sh_Refs
            .Top = 473
            .Left = 759
            .Height = 35
            .Width = 159
            .BackStyle = 0
            .BorderStyle = 1
            .BorderWidth = 2
            .Curvature = 0
            .SpecialEffect = 0
        ENDWITH
        par_oPg.AddObject("shp_4c_Shape1", "Shape")
        WITH par_oPg.shp_4c_Shape1
            .Top = 371
            .Left = 759
            .Height = 98
            .Width = 159
            .BackStyle = 0
            .BorderStyle = 1
            .BorderWidth = 2
            .Curvature = 0
            .SpecialEffect = 0
        ENDWITH
        par_oPg.AddObject("grd_4c_Grd_Estoque", "Grid")
        WITH par_oPg.grd_4c_Grd_Estoque
            .ColumnCount = 11
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .Height = 227
            .Left = 19
            .ReadOnly = .T.
            .RecordMark = .T.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 95
            .Width = 952
            .ForeColor = RGB(0, 0, 0)
            .GridLineColor = RGB(238, 238, 238)
            .GridLineColor = RGB(238, 238, 238)
            .Column2.Resizable = .F.
            .Column3.ReadOnly = .T.
            .Column9.Movable = .F.
            .Column7.FontSize = 8
            .Column7.InputMask = "99,999,999.999"
            .Column3.FontSize = 8
            .Column9.InputMask = "99999999.999"
            .Column1.Resizable = .F.
            .Column2.FontName = "Tahoma"
            .Column1.ForeColor = RGB(0, 0, 0)
            .Column6.Width = 45
            .Column9.ReadOnly = .T.
            .Column10.ForeColor = RGB(0, 0, 0)
            .Column5.Width = 45
            .Column5.Movable = .F.
            .Column11.Width = 90
            .Column2.Width = 100
            .Column7.ForeColor = RGB(0, 0, 0)
            .Column7.Width = 100
            .Column7.ReadOnly = .T.
            .Column6.Resizable = .F.
            .Column11.FontName = "Tahoma"
            .Column6.ReadOnly = .T.
            .Column8.ForeColor = RGB(0, 0, 0)
            .Column6.Movable = .F.
            .Column6.FontSize = 8
            .Column3.FontName = "Tahoma"
            .Column9.FontName = "Tahoma"
            .Column9.FontSize = 8
            .Column9.Resizable = .F.
            .Column10.Width = 100
            .Column3.Resizable = .F.
            .Column5.FontName = "Tahoma"
            .Column11.ReadOnly = .T.
            .Column10.FontName = "Tahoma"
            .Column5.FontSize = 8
            .Column10.ReadOnly = .T.
            .Column1.Movable = .F.
            .Column10.FontSize = 8
            .Column5.ForeColor = RGB(0, 0, 0)
            .Column9.Width = 100
            .Column11.Movable = .F.
            .Column1.FontSize = 8
            .Column2.FontSize = 8
            .Column4.Width = 100
            .Column7.Movable = .F.
            .Column4.FontSize = 8
            .Column8.Movable = .F.
            .Column1.ReadOnly = .T.
            .Column10.Resizable = .F.
            .Column8.FontName = "Tahoma"
            .Column8.FontSize = 8
            .Column5.ReadOnly = .T.
            .Column11.FontSize = 8
            .Column2.ReadOnly = .T.
            .Column7.FontName = "Tahoma"
            .Column11.Resizable = .F.
            .Column4.ReadOnly = .T.
            .Column10.InputMask = "99999999.999"
            .Column6.FontName = "Tahoma"
            .Column3.Width = 100
            .Column8.Resizable = .F.
            .Column3.ForeColor = RGB(0, 0, 0)
            .Column11.ForeColor = RGB(0, 0, 0)
            .Column10.Movable = .F.
            .Column4.FontName = "Tahoma"
            .Column8.InputMask = "99999999.999"
            .Column4.Movable = .F.
            .Column6.ForeColor = RGB(0, 0, 0)
            .Column4.ForeColor = RGB(0, 0, 0)
            .Column9.ForeColor = RGB(0, 0, 0)
            .Column8.ReadOnly = .T.
            .Column1.FontName = "Tahoma"
            .Column2.ForeColor = RGB(0, 0, 0)
            .Column5.Resizable = .F.
            .Column7.Resizable = .F.
            .Column8.Width = 100
            .Column4.InputMask = "99,999,999.999"
            .Column4.Resizable = .F.
            .Column2.Movable = .F.
            .Column1.Width = 45
            .Column3.Movable = .F.
        ENDWITH
        par_oPg.grd_4c_Grd_Estoque.Column11.ColumnOrder = 1
        par_oPg.grd_4c_Grd_Estoque.Column1.ColumnOrder = 2
        par_oPg.grd_4c_Grd_Estoque.Column2.ColumnOrder = 3
        par_oPg.grd_4c_Grd_Estoque.Column3.ColumnOrder = 4
        par_oPg.grd_4c_Grd_Estoque.Column4.ColumnOrder = 5
        par_oPg.grd_4c_Grd_Estoque.Column5.ColumnOrder = 6
        par_oPg.grd_4c_Grd_Estoque.Column6.ColumnOrder = 7
        par_oPg.grd_4c_Grd_Estoque.Column7.ColumnOrder = 8
        par_oPg.grd_4c_Grd_Estoque.Column9.ColumnOrder = 9
        par_oPg.grd_4c_Grd_Estoque.Column10.ColumnOrder = 10
        par_oPg.grd_4c_Grd_Estoque.Column8.ColumnOrder = 11
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.Caption = "Emp"
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.BackColor = RGB(220, 255, 220)
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.Caption = "Grupo"
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.BackColor = RGB(212, 208, 200)
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.Caption = "Estoque"
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.Caption = "Qtd"
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.Caption = "Cor"
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.Caption = "Tam"
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.Caption = "Empenho"
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.Caption = "Qtd"
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.Caption = "Pedido Pend."
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column10.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column10.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column10.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column10.Header1.Caption = "Entrada Pend."
        par_oPg.grd_4c_Grd_Estoque.Column10.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column11.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column11.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column11.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column11.Header1.Caption = "Produto"
        par_oPg.grd_4c_Grd_Estoque.Column11.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.AddObject("grd_4c_grd_historico", "Grid")
        WITH par_oPg.grd_4c_grd_historico
            .ColumnCount = 9
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .Height = 197
            .Left = 19
            .Panel = 1
            .ReadOnly = .T.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 371
            .Width = 736
            .GridLineColor = RGB(238, 238, 238)
            .GridLineColor = RGB(238, 238, 238)
            .Column2.Resizable = .F.
            .Column3.ReadOnly = .T.
            .Column9.Movable = .F.
            .Column7.FontSize = 8
            .Column3.FontSize = 8
            .Column1.Resizable = .F.
            .Column2.FontName = "Tahoma"
            .Column6.Width = 38
            .Column9.ReadOnly = .T.
            .Column5.Width = 31
            .Column5.Movable = .F.
            .Column2.Width = 81
            .Column7.Width = 80
            .Column7.ReadOnly = .T.
            .Column6.ReadOnly = .T.
            .Column6.FontSize = 8
            .Column1.Format = "K"
            .Column3.FontName = "Tahoma"
            .Column9.FontName = "Tahoma"
            .Column9.FontSize = 8
            .Column9.Resizable = .F.
            .Column3.Resizable = .F.
            .Column5.FontName = "Tahoma"
            .Column5.FontSize = 8
            .Column1.Movable = .F.
            .Column3.InputMask = "999,999.99"
            .Column9.Width = 90
            .Column1.FontSize = 8
            .Column2.FontSize = 8
            .Column4.Width = 80
            .Column4.FontSize = 8
            .Column1.ReadOnly = .T.
            .Column8.FontSize = 8
            .Column5.ReadOnly = .T.
            .Column2.ReadOnly = .T.
            .Column7.FontName = "Tahoma"
            .Column4.ReadOnly = .T.
            .Column8.FontName = "Tahoma"
            .Column3.Width = 81
            .Column2.InputMask = "999,999.999"
            .Column6.FontName = "Tahoma"
            .Column4.FontName = "Tahoma"
            .Column4.Movable = .F.
            .Column8.ReadOnly = .T.
            .Column1.FontName = "Tahoma"
            .Column5.Resizable = .F.
            .Column8.Width = 108
            .Column4.Resizable = .F.
            .Column2.Movable = .F.
            .Column1.Width = 108
            .Column3.Movable = .F.
        ENDWITH
        par_oPg.grd_4c_grd_historico.Column1.ColumnOrder = 1
        par_oPg.grd_4c_grd_historico.Column9.ColumnOrder = 2
        par_oPg.grd_4c_grd_historico.Column2.ColumnOrder = 3
        par_oPg.grd_4c_grd_historico.Column3.ColumnOrder = 4
        par_oPg.grd_4c_grd_historico.Column4.ColumnOrder = 5
        par_oPg.grd_4c_grd_historico.Column5.ColumnOrder = 6
        par_oPg.grd_4c_grd_historico.Column6.ColumnOrder = 7
        par_oPg.grd_4c_grd_historico.Column7.ColumnOrder = 8
        par_oPg.grd_4c_grd_historico.Column8.ColumnOrder = 9
        par_oPg.grd_4c_grd_historico.Column1.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column1.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column1.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column1.Header1.Caption = "Etiqueta"
        par_oPg.grd_4c_grd_historico.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column2.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column2.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column2.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column2.Header1.Caption = "Qtd"
        par_oPg.grd_4c_grd_historico.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column3.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column3.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column3.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column3.Header1.Caption = "Qtd"
        par_oPg.grd_4c_grd_historico.Column3.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column4.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column4.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column4.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column4.Header1.Caption = "Local"
        par_oPg.grd_4c_grd_historico.Column4.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column5.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column5.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column5.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column5.Header1.Caption = "Tam"
        par_oPg.grd_4c_grd_historico.Column5.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column6.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column6.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column6.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column6.Header1.Caption = "Cor"
        par_oPg.grd_4c_grd_historico.Column6.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column7.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column7.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column7.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column7.Header1.Caption = "Data"
        par_oPg.grd_4c_grd_historico.Column7.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column8.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column8.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column8.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column8.Header1.Caption = "Produto"
        par_oPg.grd_4c_grd_historico.Column8.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column9.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column9.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column9.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column9.Header1.Caption = "Barra"
        par_oPg.grd_4c_grd_historico.Column9.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.AddObject("lbl_4c_Label1", "Label")
        WITH par_oPg.lbl_4c_Label1
            .FontBold = .T.
            .FontItalic = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .Caption = "Etiquetas"
            .Height = 15
            .Left = 26
            .Top = 351
            .Width = 55
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
        ENDWITH
        par_oPg.AddObject("lbl_4c_lbl_consulta", "Label")
        WITH par_oPg.lbl_4c_lbl_consulta
            .FontBold = .T.
            .FontItalic = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .Caption = "Estoque :"
            .Height = 15
            .Left = 27
            .Top = 76
            .Width = 53
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
        ENDWITH
        par_oPg.AddObject("opt_4c_Optiongroup1", "OptionGroup")
        WITH par_oPg.opt_4c_Optiongroup1
            .ButtonCount = 2
            .AutoSize = .T.
            .BackStyle = 0
            .BorderStyle = 0
            .Value = 2
            .Height = 25
            .Left = 83
            .Top = 71
            .Width = 168
            .Option1.Top = 5
            .Option1.FontName = "Tahoma"
            .Option2.Value = 1
            .Option1.Height = 15
            .Option2.BackStyle = 0
            .Option1.Width = 43
            .Option2.Top = 5
            .Option1.Caption = "Geral"
            .Option1.FontSize = 8
            .Option1.AutoSize = .T.
            .Option2.Caption = "Somente Positivo"
            .Option2.Left = 63
            .Option1.ForeColor = RGB(90, 90, 90)
            .Option1.BackStyle = 0
            .Option2.FontSize = 8
            .Option2.Height = 15
            .Option1.Value = 0
            .Option2.ForeColor = RGB(90, 90, 90)
            .Option2.Width = 100
            .Option2.AutoSize = .T.
            .Option2.FontName = "Tahoma"
            .Option1.Left = 5
        ENDWITH
        par_oPg.AddObject("txt_4c_getConjunto", "TextBox")
        WITH par_oPg.txt_4c_getConjunto
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .FontName = "Tahoma"
            .Height = 21
            .InputMask = "999999"
            .Left = 80
            .SpecialEffect = 1
            .Top = 45
            .Width = 52
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say37", "Label")
        WITH par_oPg.lbl_4c_Say37
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Cod. Pai :"
            .Height = 15
            .Left = 27
            .Top = 48
            .Width = 49
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("lin_4c_Line1", "Line")
        WITH par_oPg.lin_4c_Line1
            .BorderStyle = 1
            .BorderWidth = 2
            .Height = 0
            .Left = 23
            .Top = 92
            .Width = 266
        ENDWITH
        par_oPg.AddObject("lbl_4c_Label2", "Label")
        WITH par_oPg.lbl_4c_Label2
            .FontBold = .T.
            .FontItalic = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .Caption = "Filtro de Etiquetas"
            .Height = 15
            .Left = 771
            .Top = 373
            .Width = 104
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say1", "Label")
        WITH par_oPg.lbl_4c_Say1
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Tamanho :"
            .Left = 770
            .Top = 418
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say2", "Label")
        WITH par_oPg.lbl_4c_Say2
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Cor :"
            .Left = 797
            .Top = 393
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("txt_4c_getCor", "TextBox")
        WITH par_oPg.txt_4c_getCor
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Left = 827
            .SpecialEffect = 1
            .Top = 390
            .Width = 38
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("txt_4c_getTam", "TextBox")
        WITH par_oPg.txt_4c_getTam
            .Left = 827
            .SpecialEffect = 1
            .Top = 415
            .Width = 38
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say3", "Label")
        WITH par_oPg.lbl_4c_Say3
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Local :"
            .Left = 790
            .Top = 443
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("txt_4c_getLoc", "TextBox")
        WITH par_oPg.txt_4c_getLoc
            .Left = 827
            .SpecialEffect = 1
            .Top = 440
            .Width = 80
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("txt_4c_getTotEti", "TextBox")
        WITH par_oPg.txt_4c_getTotEti
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Enabled = .F.
            .Height = 23
            .Left = 229
            .SpecialEffect = 1
            .Top = 568
            .Width = 83
            .ForeColor = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("txt_4c_GetTotEti2", "TextBox")
        WITH par_oPg.txt_4c_GetTotEti2
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Enabled = .F.
            .Height = 23
            .Left = 311
            .SpecialEffect = 1
            .Top = 568
            .Width = 83
            .ForeColor = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("lbl_4c_lb_Refs", "Label")
        WITH par_oPg.lbl_4c_lb_Refs
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Refer" + CHR(234) + "ncia :"
            .Left = 764
            .Top = 483
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("txt_4c_getRefs", "TextBox")
        WITH par_oPg.txt_4c_getRefs
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Left = 829
            .SpecialEffect = 1
            .Top = 479
            .Width = 80
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("lin_4c_Line2", "Line")
        WITH par_oPg.lin_4c_Line2
            .BorderStyle = 1
            .BorderWidth = 2
            .Height = 0
            .Left = 20
            .Top = 368
            .Width = 120
        ENDWITH
        par_oPg.AddObject("lin_4c_Line3", "Line")
        WITH par_oPg.lin_4c_Line3
            .BorderStyle = 1
            .BorderWidth = 2
            .Height = 0
            .Left = 23
            .Top = 69
            .Width = 132
        ENDWITH
        par_oPg.AddObject("txt_4c_getTotEst", "TextBox")
        WITH par_oPg.txt_4c_getTotEst
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Enabled = .F.
            .Height = 23
            .Left = 368
            .SpecialEffect = 1
            .Top = 323
            .Width = 100
            .ForeColor = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("txt_4c_GetTotEmp", "TextBox")
        WITH par_oPg.txt_4c_GetTotEmp
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Enabled = .F.
            .Height = 23
            .Left = 562
            .SpecialEffect = 1
            .Top = 323
            .Width = 99
            .ForeColor = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 0)
        ENDWITH
    ENDPROC

    *-- grd_4c_Grd_Estoque : RecordSource legado = crMvEst
    PROCEDURE Vincular_Pag_CodPai_grd_4c_Grd_Estoque(par_oGrd)
        par_oGrd.RecordSource = "crMvEst"
        par_oGrd.Column2.ControlSource = "crMvEst.Grupos"
        par_oGrd.Column5.ControlSource = "crMvEst.codcors"
        par_oGrd.Column9.ControlSource = "crMvEst.Pedidos"
        par_oGrd.Column3.ControlSource = "crMvEst.Estos"
        par_oGrd.Column7.ControlSource = "crMvEst.Qtdemphs"
        par_oGrd.Column4.ControlSource = "crMvEst.sqtds"
        par_oGrd.Column11.ControlSource = "crMvEst.Cpros"
        par_oGrd.Column10.ControlSource = ""
        par_oGrd.Column8.ControlSource = "crMvEst.spesos"
        par_oGrd.Column1.ControlSource = "crMvEst.Emps"
        par_oGrd.Column6.ControlSource = "crMvEst.codtams"
        par_oGrd.Column6.Width = 45
        par_oGrd.Column5.Width = 45
        par_oGrd.Column11.Width = 90
        par_oGrd.Column2.Width = 100
        par_oGrd.Column7.Width = 100
        par_oGrd.Column10.Width = 100
        par_oGrd.Column9.Width = 100
        par_oGrd.Column4.Width = 100
        par_oGrd.Column3.Width = 100
        par_oGrd.Column8.Width = 100
        par_oGrd.Column1.Width = 45
    ENDPROC

    *-- grd_4c_grd_historico : RecordSource legado = CsEtiqCodP
    PROCEDURE Vincular_Pag_CodPai_grd_4c_grd_historico(par_oGrd)
        par_oGrd.RecordSource = "CsEtiqCodP"
        par_oGrd.Column2.ControlSource = "CsEtiqCodP.qtds"
        par_oGrd.Column5.ControlSource = "CsEtiqCodP.codtams"
        par_oGrd.Column3.ControlSource = "CsEtiqCodP.pesos"
        par_oGrd.Column4.ControlSource = "CsEtiqCodP.localizas"
        par_oGrd.Column8.ControlSource = "CsEtiqCodP.CPros"
        par_oGrd.Column7.ControlSource = "CsEtiqCodP.datas"
        par_oGrd.Column1.ControlSource = "CsEtiqCodP.cbars"
        par_oGrd.Column6.ControlSource = "CsEtiqCodP.codcors"
        par_oGrd.Column6.Width = 38
        par_oGrd.Column5.Width = 31
        par_oGrd.Column2.Width = 81
        par_oGrd.Column7.Width = 80
        par_oGrd.Column9.Width = 90
        par_oGrd.Column4.Width = 80
        par_oGrd.Column3.Width = 81
        par_oGrd.Column8.Width = 108
        par_oGrd.Column1.Width = 108
    ENDPROC



    *-- gerado do SCX legado: filhos de fld_principal.Pag_Resultado.Result.Composicao
    PROTECTED PROCEDURE ConfigurarAbaComposicao(par_oPg)
        par_oPg.AddObject("grd_4c_grdCompo", "Grid")
        WITH par_oPg.grd_4c_grdCompo
            .ColumnCount = 13
            .DeleteMark = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .Height = 419
            .Left = 8
            .RecordMark = .F.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 123
            .Width = 982
            .GridLineColor = RGB(238, 238, 238)
            .Column2.Resizable = .F.
            .Column7.FontSize = 8
            .Column3.FontSize = 8
            .Column9.InputMask = "N,S"
            .Column1.Resizable = .F.
            .Column2.FontName = "Tahoma"
            .Column6.Width = 71
            .Column5.Width = 69
            .Column5.Movable = .F.
            .Column6.InputMask = "9999999.999"
            .Column2.Width = 211
            .Column5.InputMask = "9999.999"
            .Column7.Width = 31
            .Column12.Movable = .F.
            .Column11.FontName = "Tahoma"
            .Column6.FontSize = 8
            .Column12.Width = 24
            .Column12.FontName = "Tahoma"
            .Column13.Movable = .F.
            .Column3.FontName = "Tahoma"
            .Column13.FontSize = 8
            .Column9.FontName = "Tahoma"
            .Column11.Width = 69
            .Column9.FontSize = 8
            .Column10.Width = 60
            .Column3.Resizable = .F.
            .Column5.FontName = "Tahoma"
            .Column9.Format = "M"
            .Column10.FontName = "Tahoma"
            .Column5.FontSize = 8
            .Column1.Movable = .F.
            .Column9.Width = 22
            .Column11.Movable = .F.
            .Column1.FontSize = 8
            .Column2.FontSize = 8
            .Column4.Width = 78
            .Column4.FontSize = 8
            .Column8.FontSize = 8
            .Column11.FontSize = 8
            .Column7.FontName = "Tahoma"
            .Column11.Resizable = .F.
            .Column12.ReadOnly = .T.
            .Column13.FontName = "Tahoma"
            .Column8.FontName = "Tahoma"
            .Column3.Width = 24
            .Column10.FontSize = 8
            .Column12.FontSize = 8
            .Column6.FontName = "Tahoma"
            .Column4.FontName = "Tahoma"
            .Column4.Movable = .F.
            .Column13.Resizable = .F.
            .Column1.FontName = "Tahoma"
            .Column5.Resizable = .F.
            .Column10.InputMask = "99999"
            .Column8.Width = 80
            .Column4.InputMask = "9999999.999"
            .Column4.Resizable = .F.
            .Column2.Movable = .F.
            .Column13.Width = 100
            .Column1.Width = 110
            .Column3.Movable = .F.
        ENDWITH
        par_oPg.grd_4c_grdCompo.Column13.ColumnOrder = 1
        par_oPg.grd_4c_grdCompo.Column1.ColumnOrder = 2
        par_oPg.grd_4c_grdCompo.Column2.ColumnOrder = 3
        par_oPg.grd_4c_grdCompo.Column5.ColumnOrder = 4
        par_oPg.grd_4c_grdCompo.Column3.ColumnOrder = 5
        par_oPg.grd_4c_grdCompo.Column11.ColumnOrder = 6
        par_oPg.grd_4c_grdCompo.Column12.ColumnOrder = 7
        par_oPg.grd_4c_grdCompo.Column4.ColumnOrder = 8
        par_oPg.grd_4c_grdCompo.Column7.ColumnOrder = 9
        par_oPg.grd_4c_grdCompo.Column6.ColumnOrder = 10
        par_oPg.grd_4c_grdCompo.Column8.ColumnOrder = 11
        par_oPg.grd_4c_grdCompo.Column9.ColumnOrder = 12
        par_oPg.grd_4c_grdCompo.Column10.ColumnOrder = 13
        par_oPg.grd_4c_grdCompo.Column1.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column1.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column1.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column1.Header1.Caption = "Item"
        par_oPg.grd_4c_grdCompo.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grdCompo.Column2.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column2.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column2.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
        par_oPg.grd_4c_grdCompo.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grdCompo.Column3.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column3.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column3.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column3.Header1.Caption = "Un"
        par_oPg.grd_4c_grdCompo.Column3.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grdCompo.Column4.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column4.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column4.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column4.Header1.Caption = "Valor"
        par_oPg.grd_4c_grdCompo.Column4.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grdCompo.Column5.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column5.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column5.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column5.Header1.Caption = "Qtd"
        par_oPg.grd_4c_grdCompo.Column5.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grdCompo.Column6.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column6.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column6.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column6.Header1.Caption = "Total"
        par_oPg.grd_4c_grdCompo.Column6.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grdCompo.Column7.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column7.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column7.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column7.Header1.Caption = "Moe"
        par_oPg.grd_4c_grdCompo.Column7.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grdCompo.Column8.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column8.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column8.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column8.Header1.Caption = "Observa" + CHR(231) + CHR(227) + "o"
        par_oPg.grd_4c_grdCompo.Column8.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grdCompo.Column9.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column9.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column9.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column9.Header1.Caption = "Etiq"
        par_oPg.grd_4c_grdCompo.Column9.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grdCompo.Column10.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column10.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column10.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column10.Header1.Caption = "Consumo"
        par_oPg.grd_4c_grdCompo.Column10.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grdCompo.Column11.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column11.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column11.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column11.Header1.Caption = "Qtd"
        par_oPg.grd_4c_grdCompo.Column11.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grdCompo.Column12.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column12.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column12.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column12.Header1.Caption = "Un"
        par_oPg.grd_4c_grdCompo.Column12.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grdCompo.Column13.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grdCompo.Column13.Header1.FontSize = 8
        par_oPg.grd_4c_grdCompo.Column13.Header1.Alignment = 2
        par_oPg.grd_4c_grdCompo.Column13.Header1.Caption = "Tipo"
        par_oPg.grd_4c_grdCompo.Column13.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.AddObject("lbl_4c_Say16", "Label")
        WITH par_oPg.lbl_4c_Say16
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Descri" + CHR(231) + CHR(227) + "o :"
            .Height = 15
            .Left = 17
            .Top = 553
            .Width = 55
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("txt_4c_Get_Desc", "TextBox")
        WITH par_oPg.txt_4c_Get_Desc
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .FontSize = 8
            .BorderStyle = 1
            .Height = 21
            .Left = 75
            .SpecialEffect = 1
            .Top = 550
            .Width = 304
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 232)
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say2", "Label")
        WITH par_oPg.lbl_4c_Say2
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Grupo :"
            .Height = 15
            .Left = 426
            .Top = 553
            .Width = 38
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("txt_4c_getDGruCompos", "TextBox")
        WITH par_oPg.txt_4c_getDGruCompos
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .FontSize = 8
            .BorderStyle = 1
            .Height = 21
            .Left = 467
            .SpecialEffect = 1
            .Top = 550
            .Width = 304
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 232)
        ENDWITH
        par_oPg.AddObject("grd_4c_GradeGRUPO2", "Grid")
        WITH par_oPg.grd_4c_GradeGRUPO2
            .ColumnCount = 3
            .ScrollBars = 2
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .Height = 115
            .Left = 8
            .Panel = 1
            .ReadOnly = .T.
            .RecordMark = .T.
            .RowHeight = 16
            .Top = 2
            .Width = 195
            .GridLineColor = RGB(238, 238, 238)
            .Column3.Movable = .F.
            .Column2.FontSize = 8
            .Column3.Resizable = .F.
            .Column3.Width = 28
            .Column1.Movable = .F.
            .Column2.InputMask = "999,999,999.999"
            .Column2.Resizable = .F.
            .Column3.ReadOnly = .T.
            .Column2.ReadOnly = .T.
            .Column3.FontSize = 8
            .Column1.FontName = "Tahoma"
            .Column1.FontSize = 8
            .Column1.ReadOnly = .T.
            .Column2.FontName = "Tahoma"
            .Column2.Width = 104
            .Column3.FontName = "Tahoma"
            .Column1.Resizable = .F.
            .Column2.Movable = .F.
            .Column1.Width = 30
        ENDWITH
        par_oPg.grd_4c_GradeGRUPO2.Column1.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_GradeGRUPO2.Column1.Header1.FontSize = 8
        par_oPg.grd_4c_GradeGRUPO2.Column1.Header1.Alignment = 2
        par_oPg.grd_4c_GradeGRUPO2.Column1.Header1.Caption = "Grp"
        par_oPg.grd_4c_GradeGRUPO2.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_GradeGRUPO2.Column2.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_GradeGRUPO2.Column2.Header1.FontSize = 8
        par_oPg.grd_4c_GradeGRUPO2.Column2.Header1.Alignment = 2
        par_oPg.grd_4c_GradeGRUPO2.Column2.Header1.Caption = "Total "
        par_oPg.grd_4c_GradeGRUPO2.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_GradeGRUPO2.Column3.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_GradeGRUPO2.Column3.Header1.FontSize = 8
        par_oPg.grd_4c_GradeGRUPO2.Column3.Header1.Alignment = 2
        par_oPg.grd_4c_GradeGRUPO2.Column3.Header1.Caption = "Moe"
        par_oPg.grd_4c_GradeGRUPO2.Column3.Header1.ForeColor = RGB(90, 90, 90)
    ENDPROC

    *-- grd_4c_grdCompo : RecordSource legado = CrSigPrCpo
    PROCEDURE Vincular_Composicao_grd_4c_grdCompo(par_oGrd)
        par_oGrd.RecordSource = "CrSigPrCpo"
        par_oGrd.Column2.ControlSource = ""
        par_oGrd.Column5.ControlSource = ""
        par_oGrd.Column3.ControlSource = ""
        par_oGrd.Column9.ControlSource = ""
        par_oGrd.Column4.ControlSource = ""
        par_oGrd.Column11.ControlSource = ""
        par_oGrd.Column10.ControlSource = ""
        par_oGrd.Column8.ControlSource = ""
        par_oGrd.Column7.ControlSource = ""
        par_oGrd.Column13.ControlSource = ""
        par_oGrd.Column1.ControlSource = ""
        par_oGrd.Column12.ControlSource = ""
        par_oGrd.Column6.ControlSource = ""
        par_oGrd.Column6.Width = 71
        par_oGrd.Column5.Width = 69
        par_oGrd.Column2.Width = 211
        par_oGrd.Column7.Width = 31
        par_oGrd.Column12.Width = 24
        par_oGrd.Column11.Width = 69
        par_oGrd.Column10.Width = 60
        par_oGrd.Column9.Width = 22
        par_oGrd.Column4.Width = 78
        par_oGrd.Column3.Width = 24
        par_oGrd.Column8.Width = 80
        par_oGrd.Column13.Width = 100
        par_oGrd.Column1.Width = 110
    ENDPROC

    *-- grd_4c_GradeGRUPO2 : RecordSource legado = TotGrupo2
    PROCEDURE Vincular_Composicao_grd_4c_GradeGRUPO2(par_oGrd)
        par_oGrd.RecordSource = "TotGrupo2"
        par_oGrd.Column2.ControlSource = "TotGrupo2.ValGrupo"
        par_oGrd.Column1.ControlSource = "TotGrupo2.Grupo"
        par_oGrd.Column3.ControlSource = "TotGrupo2.Moeda"
        par_oGrd.Column3.Width = 28
        par_oGrd.Column2.Width = 104
        par_oGrd.Column1.Width = 30
    ENDPROC



    *-- gerado do SCX legado: filhos de fld_principal.Pag_Resultado.Result.Pag_Etiqueta
    PROTECTED PROCEDURE ConfigurarAbaPag_Etiqueta(par_oPg)
        par_oPg.AddObject("shp_4c_Shape1", "Shape")
        WITH par_oPg.shp_4c_Shape1
            .Top = 472
            .Left = 10
            .Height = 98
            .Width = 167
            .BackStyle = 0
            .BorderStyle = 1
            .BorderWidth = 2
            .Curvature = 0
            .SpecialEffect = 0
        ENDWITH
        par_oPg.AddObject("shp_4c_sh_Refs", "Shape")
        WITH par_oPg.shp_4c_sh_Refs
            .Top = 472
            .Left = 182
            .Height = 35
            .Width = 168
            .BackStyle = 0
            .BorderStyle = 1
            .BorderWidth = 2
            .Curvature = 0
            .SpecialEffect = 0
        ENDWITH
        par_oPg.AddObject("grd_4c_grd_historico", "Grid")
        WITH par_oPg.grd_4c_grd_historico
            .ColumnCount = 9
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .Height = 211
            .Left = 11
            .Panel = 1
            .ReadOnly = .T.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 228
            .Width = 704
            .GridLineColor = RGB(238, 238, 238)
            .GridLineColor = RGB(238, 238, 238)
            .Column2.Resizable = .F.
            .Column3.ReadOnly = .T.
            .Column9.Movable = .F.
            .Column7.FontSize = 8
            .Column3.FontSize = 8
            .Column1.Resizable = .F.
            .Column2.FontName = "Tahoma"
            .Column6.Width = 38
            .Column9.ReadOnly = .T.
            .Column5.Width = 31
            .Column5.Movable = .F.
            .Column2.Width = 81
            .Column7.Width = 80
            .Column7.ReadOnly = .T.
            .Column6.ReadOnly = .T.
            .Column6.FontSize = 8
            .Column1.Format = "K"
            .Column3.FontName = "Tahoma"
            .Column9.FontName = "Tahoma"
            .Column9.FontSize = 8
            .Column9.Resizable = .F.
            .Column3.Resizable = .F.
            .Column5.FontName = "Tahoma"
            .Column5.FontSize = 8
            .Column1.Movable = .F.
            .Column3.InputMask = "999,999.99"
            .Column9.Width = 90
            .Column1.FontSize = 8
            .Column2.FontSize = 8
            .Column4.Width = 80
            .Column4.FontSize = 8
            .Column1.ReadOnly = .T.
            .Column8.FontSize = 8
            .Column5.ReadOnly = .T.
            .Column2.ReadOnly = .T.
            .Column7.FontName = "Tahoma"
            .Column4.ReadOnly = .T.
            .Column8.FontName = "Tahoma"
            .Column3.Width = 81
            .Column2.InputMask = "999,999.999"
            .Column6.FontName = "Tahoma"
            .Column4.FontName = "Tahoma"
            .Column4.Movable = .F.
            .Column8.ReadOnly = .T.
            .Column1.FontName = "Tahoma"
            .Column5.Resizable = .F.
            .Column8.Width = 108
            .Column4.Resizable = .F.
            .Column2.Movable = .F.
            .Column1.Width = 108
            .Column3.Movable = .F.
        ENDWITH
        par_oPg.grd_4c_grd_historico.Column1.ColumnOrder = 1
        par_oPg.grd_4c_grd_historico.Column9.ColumnOrder = 2
        par_oPg.grd_4c_grd_historico.Column2.ColumnOrder = 3
        par_oPg.grd_4c_grd_historico.Column3.ColumnOrder = 4
        par_oPg.grd_4c_grd_historico.Column4.ColumnOrder = 5
        par_oPg.grd_4c_grd_historico.Column5.ColumnOrder = 6
        par_oPg.grd_4c_grd_historico.Column6.ColumnOrder = 7
        par_oPg.grd_4c_grd_historico.Column7.ColumnOrder = 8
        par_oPg.grd_4c_grd_historico.Column8.ColumnOrder = 9
        par_oPg.grd_4c_grd_historico.Column1.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column1.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column1.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column1.Header1.Caption = "Etiqueta"
        par_oPg.grd_4c_grd_historico.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column2.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column2.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column2.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column2.Header1.Caption = "Qtd"
        par_oPg.grd_4c_grd_historico.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column3.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column3.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column3.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column3.Header1.Caption = "Qtd"
        par_oPg.grd_4c_grd_historico.Column3.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column4.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column4.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column4.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column4.Header1.Caption = "Local"
        par_oPg.grd_4c_grd_historico.Column4.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column5.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column5.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column5.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column5.Header1.Caption = "Tam"
        par_oPg.grd_4c_grd_historico.Column5.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column6.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column6.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column6.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column6.Header1.Caption = "Cor"
        par_oPg.grd_4c_grd_historico.Column6.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column7.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column7.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column7.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column7.Header1.Caption = "Data"
        par_oPg.grd_4c_grd_historico.Column7.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column8.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column8.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column8.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column8.Header1.Caption = "Produto"
        par_oPg.grd_4c_grd_historico.Column8.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_grd_historico.Column9.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_grd_historico.Column9.Header1.FontSize = 8
        par_oPg.grd_4c_grd_historico.Column9.Header1.Alignment = 2
        par_oPg.grd_4c_grd_historico.Column9.Header1.Caption = "Barra"
        par_oPg.grd_4c_grd_historico.Column9.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.AddObject("lbl_4c_lbl_consulta", "Label")
        WITH par_oPg.lbl_4c_lbl_consulta
            .FontBold = .T.
            .FontItalic = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .Caption = "Estoque :"
            .Height = 15
            .Left = 18
            .Top = 13
            .Width = 53
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
        ENDWITH
        par_oPg.AddObject("cnt_4c_GrpOpe", "Container")
        WITH par_oPg.cnt_4c_GrpOpe
            .Top = 215
            .Left = 11
            .Width = 712
            .Height = 252
            .BackStyle = 1
            .SpecialEffect = 0
            .Visible = .F.
            .BackColor = RGB(255, 255, 255)
        ENDWITH
        par_oPg.cnt_4c_GrpOpe.AddObject("grd_4c_grdGrpOpe", "Grid")
        WITH par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe
            .ColumnCount = 4
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .Height = 179
            .Left = 14
            .ReadOnly = .T.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 38
            .Width = 502
            .GridLineColor = RGB(238, 238, 238)
            .GridLineColor = RGB(238, 238, 238)
            .Column1.FontName = "Tahoma"
            .Column2.Movable = .F.
            .Column4.FontSize = 8
            .Column4.Width = 94
            .Column2.Width = 290
            .Column3.InputMask = "999999"
            .Column2.FontName = "Tahoma"
            .Column1.FontSize = 8
            .Column3.ReadOnly = .T.
            .Column4.FontName = "Tahoma"
            .Column1.Movable = .F.
            .Column1.Resizable = .F.
            .Column2.ReadOnly = .T.
            .Column3.Width = 52
            .Column3.Movable = .F.
            .Column3.FontName = "Tahoma"
            .Column4.Movable = .F.
            .Column2.FontSize = 8
            .Column4.ReadOnly = .T.
            .Column1.Width = 31
            .Column2.Resizable = .F.
            .Column3.Resizable = .F.
            .Column1.ReadOnly = .T.
            .Column4.InputMask = "99,999,999.999"
            .Column4.Resizable = .F.
            .Column3.FontSize = 8
        ENDWITH
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column1.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column1.Header1.FontSize = 8
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column1.Header1.Alignment = 2
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column1.Header1.Caption = "Emp"
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column2.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column2.Header1.FontSize = 8
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column2.Header1.Alignment = 2
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column2.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column3.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column3.Header1.FontSize = 8
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column3.Header1.Alignment = 2
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column3.Header1.Caption = "C" + CHR(243) + "digo"
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column3.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column4.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column4.Header1.FontSize = 8
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column4.Header1.Alignment = 2
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column4.Header1.Caption = "Quantidade"
        par_oPg.cnt_4c_GrpOpe.grd_4c_grdGrpOpe.Column4.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.cnt_4c_GrpOpe.AddObject("txt_4c_getTotGrpOpe", "TextBox")
        WITH par_oPg.cnt_4c_GrpOpe.txt_4c_getTotGrpOpe
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Enabled = .F.
            .Height = 23
            .Left = 400
            .SpecialEffect = 1
            .Top = 216
            .Width = 96
            .ForeColor = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 255, 255)
        ENDWITH
        par_oPg.cnt_4c_GrpOpe.AddObject("txt_4c_getGrpOpe", "TextBox")
        WITH par_oPg.cnt_4c_GrpOpe.txt_4c_getGrpOpe
            .Height = 23
            .Left = 152
            .Top = 11
            .Width = 150
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 255)
        ENDWITH
        par_oPg.cnt_4c_GrpOpe.AddObject("lbl_4c_Label2", "Label")
        WITH par_oPg.cnt_4c_GrpOpe.lbl_4c_Label2
            .FontBold = .T.
            .FontItalic = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .Caption = "Grupo Operacional :"
            .Height = 15
            .Left = 37
            .Top = 15
            .Width = 112
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
        ENDWITH
        par_oPg.AddObject("txt_4c_getTotEst", "TextBox")
        WITH par_oPg.txt_4c_getTotEst
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Enabled = .F.
            .Height = 23
            .Left = 506
            .SpecialEffect = 1
            .Top = 179
            .Width = 100
            .ForeColor = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("opt_4c_Optiongroup1", "OptionGroup")
        WITH par_oPg.opt_4c_Optiongroup1
            .ButtonCount = 2
            .BackStyle = 0
            .BorderStyle = 0
            .Value = 2
            .Height = 21
            .Left = 74
            .Top = 11
            .Width = 178
            .Option1.Top = 2
            .Option1.FontName = "Tahoma"
            .Option2.Value = 1
            .Option2.FontName = "Tahoma"
            .Option2.BackStyle = 0
            .Option1.Width = 61
            .Option2.Top = 3
            .Option1.Caption = "Geral"
            .Option1.FontSize = 8
            .Option2.Caption = "Apenas Positivo"
            .Option2.Left = 63
            .Option1.ForeColor = RGB(90, 90, 90)
            .Option1.BackStyle = 0
            .Option2.FontSize = 8
            .Option2.Height = 15
            .Option1.Left = 5
            .Option2.ForeColor = RGB(90, 90, 90)
            .Option2.Width = 94
            .Option2.AutoSize = .T.
            .Option1.Value = 0
            .Option1.Height = 17
        ENDWITH
        par_oPg.AddObject("txt_4c_GetTotEmp", "TextBox")
        WITH par_oPg.txt_4c_GetTotEmp
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Enabled = .F.
            .Height = 23
            .Left = 697
            .SpecialEffect = 1
            .Top = 179
            .Width = 77
            .ForeColor = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("txt_4c_Gettotpes", "TextBox")
        WITH par_oPg.txt_4c_Gettotpes
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Enabled = .F.
            .Height = 23
            .Left = 773
            .SpecialEffect = 1
            .Top = 179
            .Width = 82
            .ForeColor = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("lbl_4c_Label1", "Label")
        WITH par_oPg.lbl_4c_Label1
            .FontBold = .T.
            .FontItalic = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .Caption = "Etiquetas"
            .Height = 15
            .Left = 18
            .Top = 211
            .Width = 55
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
        ENDWITH
        par_oPg.AddObject("txt_4c_getTotEti", "TextBox")
        WITH par_oPg.txt_4c_getTotEti
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Enabled = .F.
            .Height = 23
            .Left = 131
            .SpecialEffect = 1
            .Top = 433
            .Width = 83
            .ForeColor = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("lbl_4c_Label2", "Label")
        WITH par_oPg.lbl_4c_Label2
            .FontBold = .T.
            .FontItalic = .F.
            .FontName = "Tahoma"
            .FontSize = 8
            .BackStyle = 0
            .Caption = "Filtro de Etiquetas"
            .Height = 15
            .Left = 22
            .Top = 474
            .Width = 104
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say1", "Label")
        WITH par_oPg.lbl_4c_Say1
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Tamanho :"
            .Left = 32
            .Top = 519
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say2", "Label")
        WITH par_oPg.lbl_4c_Say2
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Cor :"
            .Left = 59
            .Top = 494
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("txt_4c_getCor", "TextBox")
        WITH par_oPg.txt_4c_getCor
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Left = 89
            .SpecialEffect = 1
            .Top = 491
            .Width = 38
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("txt_4c_getTam", "TextBox")
        WITH par_oPg.txt_4c_getTam
            .Left = 89
            .SpecialEffect = 1
            .Top = 516
            .Width = 38
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say3", "Label")
        WITH par_oPg.lbl_4c_Say3
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Local :"
            .Left = 52
            .Top = 544
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("txt_4c_getLoc", "TextBox")
        WITH par_oPg.txt_4c_getLoc
            .Left = 89
            .SpecialEffect = 1
            .Top = 541
            .Width = 80
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("chk_4c_chkGrpOpe", "CheckBox")
        WITH par_oPg.chk_4c_chkGrpOpe
            .Top = 217
            .Left = 731
            .Height = 75
            .Width = 75
            .FontBold = .T.
            .FontItalic = .T.
            .FontName = "Comic Sans MS"
            .Picture = gc_4c_CaminhoIcones + "geral_pastas_60.jpg"
            .Alignment = 0
            .BackStyle = 0
            .Caption = "Movimento"
            .Value = 0
            .Style = 1
            .ToolTipText = "Movimenta" + CHR(231) + CHR(227) + "o"
            .BackColor = RGB(255, 255, 255)
        ENDWITH
        par_oPg.AddObject("txt_4c_GetTotEti2", "TextBox")
        WITH par_oPg.txt_4c_GetTotEti2
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Enabled = .F.
            .Height = 23
            .Left = 213
            .SpecialEffect = 1
            .Top = 433
            .Width = 83
            .ForeColor = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("txt_4c_getLocal", "TextBox")
        WITH par_oPg.txt_4c_getLocal
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Enabled = .F.
            .Height = 23
            .Left = 53
            .SpecialEffect = 1
            .Top = 179
            .Width = 82
            .ForeColor = RGB(0, 0, 0)
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("lbl_4c_Say4", "Label")
        WITH par_oPg.lbl_4c_Say4
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Local :"
            .Left = 16
            .Top = 184
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("lbl_4c_lb_Refs", "Label")
        WITH par_oPg.lbl_4c_lb_Refs
            .FontName = "Tahoma"
            .FontSize = 8
            .Caption = "Refer" + CHR(234) + "ncia :"
            .Left = 198
            .Top = 482
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("txt_4c_getRefs", "TextBox")
        WITH par_oPg.txt_4c_getRefs
            .ReadOnly = .T.
            .TabStop = .F.
            .BackColor = RGB(255, 255, 255)
            .Left = 263
            .SpecialEffect = 1
            .Top = 478
            .Width = 80
            .ForeColor = RGB(0, 0, 0)
        ENDWITH
        par_oPg.AddObject("grd_4c_Grd_Estoque", "Grid")
        WITH par_oPg.grd_4c_Grd_Estoque
            .ColumnCount = 9
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .Height = 146
            .Left = 11
            .ReadOnly = .T.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 34
            .Width = 876
            .GridLineColor = RGB(238, 238, 238)
            .GridLineColor = RGB(238, 238, 238)
            .Column2.Resizable = .F.
            .Column7.FontSize = 8
            .Column3.FontSize = 8
            .Column1.Resizable = .F.
            .Column2.FontName = "Tahoma"
            .Column6.Width = 45
            .Column9.ReadOnly = .T.
            .Column5.Width = 45
            .Column5.Movable = .F.
            .Column2.Width = 80
            .Column7.ReadOnly = .T.
            .Column6.Resizable = .F.
            .Column6.ReadOnly = .T.
            .Column6.Movable = .F.
            .Column6.FontSize = 8
            .Column3.FontName = "Tahoma"
            .Column9.FontName = "Tahoma"
            .Column9.FontSize = 8
            .Column9.Resizable = .F.
            .Column3.Resizable = .F.
            .Column5.FontName = "Tahoma"
            .Column1.Movable = .F.
            .Column9.Width = 290
            .Column5.FontSize = 8
            .Column1.FontSize = 8
            .Column2.FontSize = 8
            .Column4.Width = 98
            .Column7.Movable = .F.
            .Column4.FontSize = 8
            .Column8.Movable = .F.
            .Column1.ReadOnly = .T.
            .Column8.Resizable = .F.
            .Column8.FontSize = 8
            .Column5.ReadOnly = .T.
            .Column2.ReadOnly = .T.
            .Column7.FontName = "Tahoma"
            .Column4.ReadOnly = .T.
            .Column8.FontName = "Tahoma"
            .Column3.Width = 80
            .Column3.ReadOnly = .T.
            .Column6.FontName = "Tahoma"
            .Column4.FontName = "Tahoma"
            .Column4.Movable = .F.
            .Column8.ReadOnly = .T.
            .Column1.FontName = "Tahoma"
            .Column5.Resizable = .F.
            .Column8.Width = 80
            .Column4.InputMask = "99,999,999.999"
            .Column4.Resizable = .F.
            .Column2.Movable = .F.
            .Column1.Width = 31
            .Column3.Movable = .F.
            .Column9.Movable = .F.
        ENDWITH
        par_oPg.grd_4c_Grd_Estoque.Column1.ColumnOrder = 1
        par_oPg.grd_4c_Grd_Estoque.Column2.ColumnOrder = 2
        par_oPg.grd_4c_Grd_Estoque.Column3.ColumnOrder = 3
        par_oPg.grd_4c_Grd_Estoque.Column9.ColumnOrder = 4
        par_oPg.grd_4c_Grd_Estoque.Column4.ColumnOrder = 5
        par_oPg.grd_4c_Grd_Estoque.Column5.ColumnOrder = 6
        par_oPg.grd_4c_Grd_Estoque.Column6.ColumnOrder = 7
        par_oPg.grd_4c_Grd_Estoque.Column7.ColumnOrder = 8
        par_oPg.grd_4c_Grd_Estoque.Column8.ColumnOrder = 9
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.Caption = "Emp"
        par_oPg.grd_4c_Grd_Estoque.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.Caption = "Grupo"
        par_oPg.grd_4c_Grd_Estoque.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.Caption = "Estoque"
        par_oPg.grd_4c_Grd_Estoque.Column3.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.Caption = "Qtd"
        par_oPg.grd_4c_Grd_Estoque.Column4.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.Caption = "Cor"
        par_oPg.grd_4c_Grd_Estoque.Column5.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.Caption = "Tam"
        par_oPg.grd_4c_Grd_Estoque.Column6.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.Caption = "Empenho"
        par_oPg.grd_4c_Grd_Estoque.Column7.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.FontSize = 8
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.Caption = "Qtd"
        par_oPg.grd_4c_Grd_Estoque.Column8.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.FontName = "Tahoma"
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.Alignment = 2
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.Caption = "Nome"
        par_oPg.grd_4c_Grd_Estoque.Column9.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.AddObject("chk_4c_Fwcheckbox1", "CheckBox")
        WITH par_oPg.chk_4c_Fwcheckbox1
            .Top = 87
            .Left = 918
            .Height = 75
            .Width = 75
            .FontBold = .T.
            .FontItalic = .T.
            .FontName = "Comic Sans MS"
            .Picture = gc_4c_CaminhoIcones + "geral_empilha_60.jpg"
            .Alignment = 0
            .BackStyle = 0
            .Caption = "Empenhado"
            .Value = 0
            .Style = 1
            .ToolTipText = "Empenhado"
            .BackColor = RGB(255, 255, 255)
        ENDWITH
        par_oPg.AddObject("cnt_4c_grdCot", "Container")
        WITH par_oPg.cnt_4c_grdCot
            .Top = 216
            .Left = 814
            .Width = 177
            .Height = 176
            .SpecialEffect = 2
            .Enabled = .T.
            .Visible = .F.
            .BackColor = RGB(255, 255, 255)
        ENDWITH
        par_oPg.cnt_4c_grdCot.AddObject("grd_4c_grade_Cot", "Grid")
        WITH par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot
            .ColumnCount = 2
            .FontName = "Tahoma"
            .FontSize = 8
            .DeleteMark = .F.
            .Height = 147
            .Left = 6
            .ReadOnly = .T.
            .RowHeight = 16
            .ScrollBars = 2
            .Top = 26
            .Width = 164
            .GridLineColor = RGB(238, 238, 238)
            .GridLineColor = RGB(238, 238, 238)
            .Column2.FontSize = 8
            .Column1.Movable = .F.
            .Column2.InputMask = ""
            .Column2.Resizable = .F.
            .Column2.ReadOnly = .T.
            .Column1.FontName = "Tahoma"
            .Column1.FontSize = 8
            .Column1.ReadOnly = .T.
            .Column2.FontName = "Tahoma"
            .Column2.Width = 100
            .Column1.Resizable = .F.
            .Column2.Movable = .F.
            .Column1.Width = 30
        ENDWITH
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column1.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column1.Header1.FontSize = 8
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column1.Header1.Alignment = 2
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column1.Header1.Caption = "Moe"
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column1.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.Header1.FontName = "Tahoma"
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.Header1.FontSize = 8
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.Header1.Alignment = 2
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.Header1.Caption = "Cotacao"
        par_oPg.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.Header1.ForeColor = RGB(90, 90, 90)
        par_oPg.cnt_4c_grdCot.AddObject("lbl_4c_Titulo", "Label")
        WITH par_oPg.cnt_4c_grdCot.lbl_4c_Titulo
            .FontBold = .T.
            .FontName = "Tahoma"
            .FontSize = 8
            .Alignment = 2
            .Caption = "T" + CHR(237) + "tulo da Grade"
            .Height = 16
            .Left = 3
            .Top = 7
            .Width = 170
            .ForeColor = RGB(90, 90, 90)
            .AutoSize = .F.
            .BackStyle = 0
        ENDWITH
        par_oPg.AddObject("chk_4c_Bot_Cotacoes", "CheckBox")
        WITH par_oPg.chk_4c_Bot_Cotacoes
            .Top = 412
            .Left = 732
            .Height = 26
            .Width = 33
            .FontName = "Verdana"
            .FontSize = 8
            .Picture = gc_4c_CaminhoIcones + "geral_adicao_26.jpg"
            .Alignment = 0
            .BackStyle = 0
            .Caption = ""
            .Value = .F.
            .SpecialEffect = 0
            .Style = 1
            .ToolTipText = "Mostra C" + CHR(226) + "mbio das moedas na data"
            .ForeColor = RGB(90, 90, 90)
            .BackColor = RGB(255, 255, 255)
            .Themes = .F.
        ENDWITH
    ENDPROC

    *-- grd_4c_grd_historico : RecordSource legado = CsEtiqueta
    PROCEDURE Vincular_Pag_Etiqueta_grd_4c_grd_historico(par_oGrd)
        par_oGrd.RecordSource = "CsEtiqueta"
        par_oGrd.Column2.ControlSource = "CsEtiqueta.qtds"
        par_oGrd.Column5.ControlSource = "CsEtiqueta.codtams"
        par_oGrd.Column3.ControlSource = "CsEtiqueta.pesos"
        par_oGrd.Column4.ControlSource = "CsEtiqueta.localizas"
        par_oGrd.Column8.ControlSource = "CsEtiqueta.CPros"
        par_oGrd.Column7.ControlSource = "CsEtiqueta.datas"
        par_oGrd.Column1.ControlSource = "CsEtiqueta.cbars"
        par_oGrd.Column6.ControlSource = "CsEtiqueta.codcors"
        par_oGrd.Column6.Width = 38
        par_oGrd.Column5.Width = 31
        par_oGrd.Column2.Width = 81
        par_oGrd.Column7.Width = 80
        par_oGrd.Column9.Width = 90
        par_oGrd.Column4.Width = 80
        par_oGrd.Column3.Width = 81
        par_oGrd.Column8.Width = 108
        par_oGrd.Column1.Width = 108
    ENDPROC

    *-- grd_4c_grdGrpOpe : RecordSource legado = crGrpOpe
    PROCEDURE Vincular_Pag_Etiqueta_grd_4c_grdGrpOpe(par_oGrd)
        par_oGrd.RecordSource = "crGrpOpe"
        par_oGrd.Column4.ControlSource = "crGrpOpe.Qtds"
        par_oGrd.Column1.ControlSource = "crGrpOpe.Emps"
        par_oGrd.Column2.ControlSource = "crGrpOpe.Dopes"
        par_oGrd.Column3.ControlSource = "crGrpOpe.Numes"
        par_oGrd.Column4.Width = 94
        par_oGrd.Column2.Width = 290
        par_oGrd.Column3.Width = 52
        par_oGrd.Column1.Width = 31
    ENDPROC

    *-- grd_4c_Grd_Estoque : RecordSource legado = crSigMvEtr
    PROCEDURE Vincular_Pag_Etiqueta_grd_4c_Grd_Estoque(par_oGrd)
        par_oGrd.RecordSource = "crSigMvEtr"
        par_oGrd.Column2.ControlSource = "crSigMvEtr.Grupos"
        par_oGrd.Column5.ControlSource = "crSigMvEtr.CodCors"
        par_oGrd.Column3.ControlSource = "crSigMvEtr.Estos"
        par_oGrd.Column9.ControlSource = "crSigMvEtr.DContas"
        par_oGrd.Column4.ControlSource = "crSigMvEtr.Sqtds"
        par_oGrd.Column8.ControlSource = "crSigMvEtr.SPesos"
        par_oGrd.Column7.ControlSource = "crSigMvEtr.QtdEmpHs"
        par_oGrd.Column1.ControlSource = "crSigMvEtr.Emps"
        par_oGrd.Column6.ControlSource = "crSigMvEtr.CodTams"
        par_oGrd.Column6.Width = 45
        par_oGrd.Column5.Width = 45
        par_oGrd.Column2.Width = 80
        par_oGrd.Column9.Width = 290
        par_oGrd.Column4.Width = 98
        par_oGrd.Column3.Width = 80
        par_oGrd.Column8.Width = 80
        par_oGrd.Column1.Width = 31
    ENDPROC

    *-- grd_4c_grade_Cot : RecordSource legado = 
    PROCEDURE Vincular_Pag_Etiqueta_grd_4c_grade_Cot(par_oGrd)
        par_oGrd.RecordSource = ""
        par_oGrd.Column2.ControlSource = ""
        par_oGrd.Column1.ControlSource = ""
        par_oGrd.Column2.Width = 100
        par_oGrd.Column1.Width = 30
    ENDPROC



    *-- legado: ThisForm.acertagradeeti
    PROCEDURE acertagradeeti()
    Local lcCor, lcTam, lcLoc, lcFil, lnTot
    lnTot = 0
    lnTot2= 0
    
    If !Used('CrTSigPro') Or !Used('CrSigMvEst') Or !Used('CrSigOpEtq1')
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	Return(.F.)
    EndIf
    
    If Used('CsEtiqueta')
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.RecordSource = ''
    EndIf
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5
    	*********************************************************************
    	* Dados Para Filtro da Grade de Etiquetas
    	lcCor = .txt_4c_getCor.Value
    	lcTam = .txt_4c_getTam.Value
    	lcLoc = .txt_4c_getLoc.Value
    	lcFil = IIf(!IsEmpty(lcCor),[a.codcors = ']+lcCor+[' And ],'')+;
    			IIf(!IsEmpty(lcTam),[a.codtams = ']+lcTam+[' And ],'')+;
    			IIf(!IsEmpty(lcLoc),[a.localizas = ']+lcLoc+[' And ],'')+ [.T.]
    
    	lcEstEmp = crSigMvEtr.emps
    	lcEstGru = crSigMvEtr.grupos
    	lcEstCta = crSigMvEtr.estos
    	lcCodPro = CrTSigPro.cpros
    
    	Select a.cpros,a.empos,a.grupos,a.contas,a.cbars,a.qtds,a.pesos,a.localizas,a.codtams,a.codcors,a.datas,a.cps1s,a.locals,a.codamss, a.CBars_old ;
      	  From CrSigOpEtq1 a ;
    	 Where a.empos = lcEstEmp And ;
    		   a.grupos = lcEstGru And ;
    		   a.contas = lcEstCta And &lcFil. ;
    	  Into Cursor CsEtiqueta ReadWrite
    
    	Select CsEtiqueta
    	Index on cBars Tag cBars
    	*** Mena 12/07/2013 - estes indices foram criados para ordenar a grade de etiquetas no click das colunas correspondentes ***
    	Index on qtds  Tag qtds
    	Index on pesos Tag pesos
    	Index on localizas Tag localizas
    	Index on codtams Tag codtams
    	Index on codcors Tag codcors
    	Index on DTOS(datas) Tag datas
    
    	With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico
    		.RecordSource = 'CsEtiqueta'
    		.Column1.ControlSource = 'CsEtiqueta.cbars'
    		.Column2.ControlSource = 'CsEtiqueta.qtds'
    		.Column3.ControlSource = 'CsEtiqueta.pesos'
    		.Column4.ControlSource = 'CsEtiqueta.localizas'
    		.Column5.ControlSource = 'CsEtiqueta.codtams'
    		.Column6.ControlSource = 'CsEtiqueta.codcors'
    		.Column7.ControlSource = 'CsEtiqueta.datas'
    		.Column8.ControlSource = 'CsEtiqueta.CPros'
    		.Column9.ControlSource = 'CsEtiqueta.CBars_old'
    		.Column8.Visible = (THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1.chk_4c_ChkEquivalentes.Value = 1)
    		.Column2.Header1.Caption = 'Qtd ('+CrTSigPro.CUnis+')'
    		.Column3.Header1.Caption = 'Peso'
    		If Not IsEmpty(CrTSigPro.cestos) And CrTSigPro.cEstos = '3'
    			.Column3.Header1.Caption = 'Qtd ('+CrTSigPro.CUniPs+')'
    		EndIf
    	EndWith
    
    	.txt_4c_getRefs.ControlSource = [CsEtiqueta.CodAmss]
    
    	Select CsEtiqueta
    	Go Top
    	Scan
    		lnTot = lnTot + CsEtiqueta.qtds
    		lnTot2= lnTot2 + csEtiqueta.Pesos
    	EndScan
    	.txt_4c_getTotEti.Value = lnTot
    	.txt_4c_GetTotEti2.Value = lnTot2
    	.txt_4c_getTotEti.Refresh
    	.txt_4c_GetTotEti2.Refresh
    	
    	Select CsEtiqueta
    	Go Top
    
    	.grd_4c_grd_historico.Refresh
    EndWith
    ENDPROC

    *-- legado: ThisForm.acertaordemgrade
    PROCEDURE acertaordemgrade()
    Lparameters grdOrdenar as Grid, lcCmpOrd as String, plDescend
    
    Local i as Integer, lcCampo as String, lcCursor as String, lnRecno as Integer 
    
    If( Empty(lcCmpOrd) )
    	Return
    Endif
    
    lcCursor = Left(lcCmpOrd,At([.],lcCmpOrd)-1)
    lcOrdem  = Substr(lcCmpOrd,At([.],lcCmpOrd)+1)
    lnRecno  = Recno(lcCursor)
    
    For i = 1 to grdOrdenar.ColumnCount
    	lcCampo = grdOrdenar.Columns(i).ControlSource	
    	If( lcCampo == lcCmpOrd )
    		grdOrdenar.Columns(i).Header1.BackColor = Rgb(220,255,220)
    		If plDescend 
    			lcOrdem = lcOrdem + [d]
    		Endif
    		Set Order To lcOrdem in (lcCursor)
    	Else
    		grdOrdenar.Columns(i).Header1.BackColor = Rgb(212,208,200)
    	Endif
    Next i 
    grdOrdenar.Refresh()
    If Between(lnRecno,1,Reccount(lcCursor))
    	Go lnRecno in &lcCursor
    Endif	
    
    ENDPROC

    *-- legado: ThisForm.atualizacot
    PROCEDURE atualizacot()
    Parameters pdData, poPag
    LOCAL loPag
    
    loPag = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Pages(THIS.PaginaResultadoLeg(poPag))
    
    *** mena - 06/10/2015 - atualiza grade de cotações ***
    lcSql = [Select cmoes, 0000.000 as valos From Sigcdcot group by cmoes ]
    lnQueryOk = SQLEXEC(gnConnHandle, lcSql,'TmpCot')
    If lnQueryOk < 1
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	Return(.F.)
    EndIf
    Select TmpCot
    Go Top
    SCAN
    	Replace valos With fBuscarCotacao(TmpCot.cmoes, pdData, gnConnHandle) In TmpCot
    ENDSCAN
    
    Select TmpCot
    Go Top
    
    loPag.cnt_4c_grdCot.lbl_4c_Titulo.Caption = 'Cota' + CHR(231) + '' + CHR(245) + 'es na Data'
    loPag.cnt_4c_grdCot.grd_4c_grade_Cot.childorder=''
    loPag.cnt_4c_grdCot.grd_4c_grade_Cot.recordsource='TmpCot'
    loPag.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.width=100
    loPag.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.inputmask='999.999'
    loPag.cnt_4c_grdCot.grd_4c_grade_Cot.Column1.Header1.Caption='Moe'
    loPag.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.Header1.Caption='Cotacao'
    loPag.cnt_4c_grdCot.grd_4c_grade_Cot.Column1.controlsource='TmpCot.Cmoes'
    loPag.cnt_4c_grdCot.grd_4c_grade_Cot.Column2.controlsource='TmpCot.Valos'
    loPag.cnt_4c_grdCot.refresh
    ***************************************************************
    
    ENDPROC

    *-- legado: ThisForm.atualizacpoest
    PROCEDURE atualizacpoest()
    Local lcEdn, loPag
    
    loPag = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2
    
    loPag.txt_4c_getOrigem.Value    = []
    loPag.txt_4c_getDOrigem.Value   = []
    loPag.txt_4c_getDestino.Value   = []
    loPag.txt_4c_getDDestino.Value  = []
    loPag.txt_4c_getVendedor.Value  = []
    loPag.txt_4c_getDVendedor.Value = []
    
    lcEdn = CrSigMvHst.EmpOs + CrSigMvHst.Dopes + Str(CrSigMvHst.Numes, 6)
    
    lcQuery = [Select ContaOs, ContaDs, Vends ] + ;
    		    [From SigMvCab ] + ;
    		   [Where EmpDopNums = '] + lcEdn + [']
    
    If (SQLEXEC(gnConnHandle, lcQuery, [LocalEest]) < 1)
    	=MessageBox([Favor Reinicializar o Processo!!!], 16, [Falha na Conex] + CHR(227) + [o (LocalEest)])
    	Return 0
    EndIf
    Select LocalEest
    Go Top In LocalEest
    If Not Eof([LocalEest])
    	If Not Empty(LocalEest.ContaOs)
    THIS.CursorQueryLeg([SigCdCli], [LocalCli], [IClis], LocalEest.ContaOs, [RClis])
    		If Not Used([LocalCli])
    			=MessageBox([Favor Reinicializar o Processo!!!], 16, [Falha na Conex] + CHR(227) + [o (CursorQuery - LocalCli 1)])
    			Return 0
    		EndIf
    		loPag.txt_4c_getOrigem.Value  = LocalEest.ContaOs
    		loPag.txt_4c_getDOrigem.Value = LocalCli.RClis
    	EndIf
    	
    	If Not Empty(LocalEest.ContaDs)
    THIS.CursorQueryLeg([SigCdCli], [LocalCli], [IClis], LocalEest.ContaDs, [RClis])
    		If Not Used([LocalCli])
    			=MessageBox([Favor Reinicializar o Processo!!!], 16, [Falha na Conex] + CHR(227) + [o (CursorQuery - LocalCli 2)])
    			Return 0
    		EndIf
    		loPag.txt_4c_getDestino.Value  = LocalEest.ContaDs
    		loPag.txt_4c_getDDestino.Value = LocalCli.RClis
    	EndIf
    	
    	If Not Empty(LocalEest.Vends)
    THIS.CursorQueryLeg([SigCdCli], [LocalCli], [IClis], LocalEest.Vends, [RClis])
    		If Not Used([LocalCli])
    			=MessageBox([Favor Reinicializar o Processo!!!], 16, [Falha na Conex] + CHR(227) + [o (CursorQuery - LocalCli 3)])
    			Return 0
    		EndIf
    		loPag.txt_4c_getVendedor.Value  = LocalEest.Vends
    		loPag.txt_4c_getDVendedor.Value = LocalCli.RClis
    	EndIf
    EndIf
    
    loPag.txt_4c_getOrigem.Refresh
    loPag.txt_4c_getDOrigem.Refresh
    loPag.txt_4c_getDestino.Refresh
    loPag.txt_4c_getDDestino.Refresh
    loPag.txt_4c_getVendedor.Refresh
    loPag.txt_4c_getDVendedor.Refresh
    
    THIS.atualizacot(CrSigMvHst.datas, 'Estoque') 	&& atualiza grade de cotacao na guia estoque
    
    
    * Fim **************************************************************************************
    ENDPROC

    *-- legado: ThisForm.carregagrpope
    PROCEDURE carregagrpope()
    Private pTru, pNot
    Local loPag, lcDgO, lcPro
    
    loPag = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5
    
    Zap In crGrpOpe
    
    pTru = .t. 
    pNot = .f.
    
    lcDgO = Padr(loPag.cnt_4c_GrpOpe.txt_4c_getGrpOpe.Value, 20)
    lcPro = crTSigPro.CPros
    
    THIS.CursorQueryLeg('SigCdGpe', 'LocalGope', 'DgOpes', lcDgO, 'OpPends')
    lnPen = Iif(Used('LocalGope') And Not Eof('LocalGope'), LocalGope.OpPends, 1)
    lcWhe = Iif(lnPen = 2, [b.ChkSubN = ?pNot And ], Iif(lnPen = 3, [b.ChkSubN = ?pTru And ], []))
    
    lcQuery = [Select b.Emps, b.Dopes, b.Numes, Sum(c.Qtds - c.QtBaixas) as Qtds ] + ;
    			[From SigCdGpo a, SigMvCab b, SigMvItn c ] + ;
    		   [Where a.DgOpes = '] + lcDgO + [' And ] + ;
    		   		 [a.Dopers = b.Dopes And ] + lcWhe + ;
    		   		 [b.EmpDopNums = c.EmpDopNums And ] + ;
    		   		 [c.CPros = '] + lcPro + [' ] + ;
    		   [Group By b.Emps, b.Dopes, b.Numes ] + ;
    		   [Order By b.Emps, b.Dopes, b.Numes]
    
    If (SQLEXEC(gnConnHandle, lcQuery, 'crDados') < 1)
    	=MessageBox('Favor Reinicializar o Processo!!!', 16, 'Falha na Conex' + CHR(227) + 'o (Processamento - crDados)')
    	Return 0
    EndIf
    
    lnQtd = 0
    Select crDados
    Scan
    	Insert Into crGrpOpe (Emps, Dopes, Numes, Qtds) Values (crDados.Emps, crDados.Dopes, crDados.Numes, crDados.Qtds)
    	lnQtd = lnQtd + crDados.Qtds
    EndScan
    loPag.cnt_4c_GrpOpe.txt_4c_getTotGrpOpe.Value = lnQtd
    
    loPag.cnt_4c_GrpOpe.txt_4c_getGrpOpe.Refresh
    loPag.cnt_4c_GrpOpe.txt_4c_getTotGrpOpe.Refresh
    * Fim **************************************************************************************
    ENDPROC

    *-- legado: ThisForm.chklimite
    PROCEDURE chklimite()
    LParameters _OldVal, _NewVal, _pValVar, _pVar
    
    llVerLimite = .T.
    lnValos   = _OldVal
    If _NewVal <> 0
    	lnValVars = (_NewVal - _OldVal)
    	lnVars    = (((_NewVal - _OldVal) / _NewVal) * 100)
    Else
    	lnValVars = _pValVar
    	lnVars    = _pVar
    EndIf
    
    llLimite = .F.
    
    THIS.CursorQueryLeg('SigCdUsu','CrSigCdUsu','Usuarios',gc_4c_UsuarioLogado)
    =Seek(CrSigCdUsu.cCargs,'CrSigCdCrg','CCargs')
    If lnVars < 0
    	If (CrSigCdCrg.LimDescs <> 0 Or CrSigCdCrg.DescPors <> 0)
    		If (Abs(lnValVars) <= CrSigCdCrg.LimDescs Or CrSigCdCrg.LimDescs = 0) And (Abs(lnVars) <= CrSigCdCrg.DescPors Or CrSigCdCrg.DescPors = 0)
    			llLimite = .T.
    		EndIf
    	EndIf
    Else
    	If lnVars > 0
    		If (CrSigCdCrg.LimAcres <> 0 Or CrSigCdCrg.AcrePors <> 0)
    			If (Abs(lnValVars) <= CrSigCdCrg.LimAcres Or CrSigCdCrg.LimAcres = 0 ) And (Abs(lnVars) <= crSigCdCrg.AcrePors Or CrSigCdCrg.AcrePors = 0)
    				llLimite = .T.
    			EndIf
    		EndIf
    	EndIf
    EndIf
    Return(llLimite)
    ENDPROC

    *-- legado: ThisForm.limpafilcompo
    PROCEDURE limpafilcompo()
    Select crSigPrCpo
    lcRec = crSigPrCpo.Mats
    Set Filter To 
    Go Top
    Locate For Mats = lcRec
    * Fim **************************************************************************************
    ENDPROC

    *-- legado: ThisForm.mgrdestoque
    PROCEDURE mgrdestoque()
    Local lcCodPro,lcFilQtd,lnEscolha,lnErro1,lcMcrsql1,lcMcrsql2,llContinua1,lnNreg1,;
    		lnCbar,lcEmpBar1,lcIdChave1
    
    lnSegIni = Datetime()
    lcCodPro  = CrTSigPro.cpros
    lnEscolha = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.opt_4c_Optiongroup1.Option2.Value
    lnErro1 = gnConnHandle
    
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.RecordSource = ''
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.RecordSource = ''
    
    Create Cursor crSigOpEtq1 (CPros c(14), EmpOs c(3), Grupos c(10), Contas c(10), CBars n(14), Qtds n(10,3), Pesos n(10,3), ;
    						 Localizas c(10), CodTams c(4), CodCors c(4), Datas d(8), CPs1s c(1), Locals c(10), CodAmss c(10), CBars_Old n(14))
    
    If Not THIS.MontaEquivals(crTSigPro.CPros)
    	Return .f.
    EndIf
    
    *lcFilQtd = Iif(lnEscolha = 1,[a.sqtds <> 0],[0 = 0])
    lcFilQtd = Iif(lnEscolha = 1,[a.sqtds > 0],[0 = 0])
    
    Select crProEtqEqs
    Scan
    	lnQueryOk = SQLEXEC(gnConnHandle, [Select e.cpros,e.empos,e.grupos,e.contas,e.cbars,e.qtds,e.pesos,] +;
    					[e.localizas,e.codtams,e.codcors,e.datas,e.CodAmss,'1' as cps1s, IsNull(c.CBars_old,0) as CBars_old ] +;
    					[ From SigOpEtq e ] +;
    					[ Left join SigOpEta c on e.cbars = c.cbars_new ] + ;
    					[ Where e.cpros = '] + crProEtqEqs.CPros + ['] +;
    					[ And e.Empos In (Select b.cemps From SigCdEmp b Where Not b.dircolins='] + Space(32) + [')] +;
    					[ And e.cpros + e.empos + e.grupos + e.contas In (Select a.cpros + a.emps + a.grupos + a.estos] +;
    					[ From SigMvEst a where a.cpros='] + crProEtqEqs.CPros + [' and &lcFilQtd.) ] +;
    					[ Union All ] + ;
    					[Select e.cpros,e.empos,e.grupos,e.contas,e.cbars,e.qtds,e.pesos,] +;
    					[e.localizas,e.codtams,e.codcors,e.datas,e.CodAmss,'0' as cps1s, IsNull(c.CBars_old,0) as CBars_old ] +;
    					[ From SigOpEtq e ] +;
    					[ Left join SigOpEta c on e.cbars = c.cbars_new ] + ;
    					[ Where e.cpros = '] + crProEtqEqs.CPros + ['] +;
    					[ And e.Empos In (Select b.cemps From SigCdEmp b Where b.dircolins='] + Space(32) + [')] +;
    					[ And e.cpros + e.empos + e.grupos + e.contas In (Select a.cpros + a.emps + a.grupos + a.estos] +;
    					[ From SigMvEst a where a.cpros='] + crProEtqEqs.CPros + [' and &lcFilQtd.) ] +;				
    					[ Order by 1,2,3,4,5], 'CrSigOpEtq2')
    	If lnQueryOk < 1
    		MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    		Return(.F.)
    	EndIf
    
    	If Used('crTmpChkEti1')
    		USE In ('crTmpChkEti1')
    	EndIf 
    
    	Select CrSigOpEtq2
    	Index On cbars Tag cbars
    	Index On Str(cbars,14)+empos Tag skgroup1
    	Set Order To ('') In CrSigOpEtq2
    
    	m.lcMcrsql1 = [Select a.empos, a.cbars, IsNull(c.CBars_old,0) as CBars_old ] + ;
    		[From SigOpEtq a ] + ;
    		[ Left join SigOpEta c on a.cbars = c.cbars_new ] + ;
    		[Where a.cpros='] + crProEtqEqs.CPros + [' Order By 1]
    
    	If m.lnErro1>0 
    		m.lnErro1 = SQLEXEC(gnConnHandle, m.lcMcrSql1, 'crTmpChkEti1')
    	EndIf 
    	If Used('crTmpChkEti1')
    		Select crTmpChkEti1
    		Set Order To ('') In crTmpChkEti1
    		Locate 
    
    		Scan While m.lnErro1>0 And Not Eof('crTmpChkEti1')
    			m.lnCbar = crTmpChkEti1.cbars
    			m.lcEmpBar1 = crTmpChkEti1.empos
    			m.lcIdChave1 = (Str(m.lnCbar,14)+m.lcEmpBar1)
    
    			Update CrSigOpEtq2 Set cps1s='0' Where Str(cbars,14)+empos=m.lcIdChave1
    		EndScan 
    	EndIf
    	
    	Select crSigOpEtq2
    	Scan
    		Scatter Memvar Memo
    		m.Datas  = Nvl(m.Datas, Ctot([]))
    		Insert Into crSigOpEtq1 From Memvar	
    	EndScan
    EndScan
    
    Zap In crSigMvEstPd
    Zap In crSigMvEst
    
    Select crProEtqEqs
    Scan
    	lcQuery = [Select a.CPros, a.Emps, a.Grupos, a.Estos, a.Sqtds, a.CodCors, a.CodTams, ] + ;
    					 [9999999999.999 as QtdEmpHs, a.SPesos, ] + ;
    					 [9999999999.999 as Pedidos, Space(20) as Fk_Chave, b.Rclis as DContas ] + ;
    		   		[From SigMvEst a inner join SigCdCli b on a.Estos = b.Iclis ] + ;
    		   	   [Where a.CPros = '] + crProEtqEqs.CPros + [' And &lcFilQtd ] + ;
    	   		   [Order By a.Emps, a.Grupos, a.Estos, a.CodTams, a.CodCors]
    
    	If (SQLEXEC(gnConnHandle, lcQuery, [LocalEst]) < 1)
    		=MessageBox('Favor Reinicializar o Processo!!!', 16, 'Falha na Conex' + CHR(227) + 'o (mGrdEstoque - LocalEst)')
    		Return(.F.)
    	EndIf
    
    	Select LocalEst
    	Scan
    		Scatter Memvar Memo
    		If Seek(LocalEst.Emps + LocalEst.Grupos + LocalEst.Estos + LocalEst.CodCors + LocalEst.CodTams, [crSigMvEst], [EmpGruCon])
    			Replace SQtds  With SQtds + LocalEst.SQtds, ;
    					SPesos With SPesos + LocalEst.SPesos In crSigMvEst
    		Else
    			Insert Into crSigMvEst From Memvar
    		EndIf
    	
    		Replace Fk_Chave With fUniqueIds(), ;
    				QtdEmphs With 0, ;
    				Pedidos  With 0 In crSigMvEst
    	EndScan
    EndScan
    
    * Alimentando a Coluna de Entradas Pendentes
    If InList(crTSigPro.TipoEstos, 2, 3, 4)
    	lcQuery = [Select a.CPros, a.CodCors, a.CodTams, a.Emps, a.Dopes, a.Numes, a.Qtds, a.QtBaixas ] + ;
    				[From SigMvIts a, SigCdOpe o, SigCdTom t ]
    Else
    	lcQuery = [Select a.CPros, '    ' as CodCors, '    ' as CodTams, a.Emps, a.Dopes, a.Numes, a.Qtds, a.QtBaixas ] + ;
    				[From SigMvItn a, SigCdOpe o, SigCdTom t ]
    EndIf
    lcQuery = lcQuery + [Where a.CPros = '] + lcCodPro + [' And ] + ;
    			   		 	  [a.Dopes = o.Dopes And ] + ;
    			   		 	  [o.TipoOps = t.Codigos And ] + ;
    			   		 	  [t.EntPends = 1]
    
    lnQueryOk = SQLEXEC(gnConnHandle, lcQuery, [LocalEstI])
    If (lnQueryOk < 1)
    	=MessageBox([Favor Reinicializar o Processo!!!', 16, [Falha na Conex] + CHR(227) + [o])
    	RETURN .F.
    EndIf
    
    Select LocalEstI
    Scan
    	lcEdn = LocalEstI.Emps + LocalEstI.Dopes + Str(LocalEstI.Numes, 6)
    		
    	lcQuery = [Select a.GrupoOs, a.ContaOs, b.Rclis From SigMvCab a inner join SigCdCli b on a.ContaOs = b.Iclis Where a.EmpDopNums = ']+ lcEdn +[']
    	lnQueryOk = SQLEXEC(gnConnHandle, lcQuery, [LocalEest])
    	If (lnQueryOk < 1)
    		=MessageBox([Favor Reinicializar o Processo!!!', 16, [Falha na Conex] + CHR(227) + [o])
    		RETURN .F.
    	EndIf
    	Select LocalEest
    	Go Top In LocalEest
    
    	Select crSigMvEst
    	Locate For Grupos = LocalEest.GrupoOs And Estos = LocalEest.ContaOs And ;
    			   Cpros = LocalEstI.Cpros And CodCors = LocalEstI.CodCors And ;
    			   CodTams = LocalEstI.CodTams
    
    	If Eof([crSigMvEst])
    		Insert Into crSigMvEst (Emps, Grupos, Estos, CPros, CodCors, CodTams, Fk_Chave, DContas) ;
    					  Values (LocalEstI.Emps, LocalEest.GrupoOs, LocalEest.ContaOs, ;
    					  		  LocalEstI.CPros, LocalEstI.CodCors, LocalEstI.CodTams, ;
    					  		  fUniqueIds(), LocalEest.Rclis)
    	EndIf
    
    	Replace Qtds 	 With Qtds 	   + LocalEstI.Qtds, ;
    			QtBaixas With QtBaixas + LocalEstI.QtBaixas, ;
    			EntPends With EntPends + (LocalEstI.Qtds - LocalEstI.QtBaixas) In crSigMvEst
    
    	If ((LocalEstI.Qtds - LocalEstI.QtBaixas) > 0)
    		Select crSigMvEstPd
    		Go Top In crSigMvEstPd
    		Locate For EmpDopNums = lcEdn
    		If Eof([crSigMvEstPd])
    			Insert Into crSigMvEstPd (Fk_Chave, EmpDopNums) Values (crSigMvEst.Fk_Chave, lcEdn)
    		EndIf
    		Replace Qtds With Qtds + (LocalEstI.Qtds - LocalEstI.QtBaixas) In crSigMvEstPd
    	EndIf
    EndScan
    
    oobjG = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque
    	.RecordSource = 'CrSigMvEst'
    	.Column1.ControlSource = 'CrSigMvEst.emps'
    	.Column2.ControlSource = 'CrSigMvEst.grupos'
    	.Column3.ControlSource = 'CrSigMvEst.estos'
    	.Column4.ControlSource = 'CrSigMvEst.sqtds'
    	.Column4.Header1.Caption = 'Qtd ('+CrTSigPro.CUnis+')'
    	.Column5.ControlSource = 'CrSigMvEst.codcors'
    	.Column6.ControlSource = 'CrSigMvEst.codtams'
    	.Column7.Visible = .t.
    	If IsEmpty(CrSigCdPam.transfres) And IsEmpty(crSigCdPac.MovEmpEco)
    		.Column7.ControlSource = ""
    		.Column7.Header1.Caption = ""
    		.Column7.InputMask       = ""
    		.Column7.Text1.InputMask = ""
    		.Column7.Visible = .f.
    *!*	 		.Column7.Width = 2
    *!*			lnCnt = 90
    	Else
    		.Column7.ControlSource = 'CrSigMvEst.QtdEmphs'
    *!*			lnCnt = 0
    	Endif
    	.Column9.ControlSource  = 'CrSigMvEst.Pedidos'
    	.Column10.ControlSource = 'CrSigMvEst.EntPends'
    	.Column8.Visible = .t.
    	If Not IsEmpty(CrTSigPro.cEstos) And CrTSigPro.cEstos = '3'
    		.Column8.ControlSource = 'CrSigMvEst.sPesos'
    		.Column8.Header1.Caption = 'Qtd ( '+CrTSigPro.CUniPs+' )'
    		.Column8.InputMask       = "99999999.999"
    		.Column8.Text1.InputMask = "99999999.999"
    *!*			.Column8.Text1.Width     = 100
    *!*			.Width = 770 - lnCnt
    *!*			oobjG.Shape_Estoque.Width = 776 - lnCnt
    	Else
    		.Column8.ControlSource = ""
    		.Column8.Header1.Caption = ""
    		.Column8.InputMask       = ""
    		.Column8.Text1.InputMask = ""
    		.Column8.Visible = .f.
    *!*			.Column8.Width     = 2
    *!*			.Width = 676 - LnCnt
    *!*			oobjG.Shape_Estoque.Width = 682 - lnCnt
    	Endif
    	.Refresh	
    EndWith
    THIS.Refresh()
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque
    	.Column8.Visible = .t.
    	If Not IsEmpty(CrTSigPro.cEstos) And CrTSigPro.cEstos = '3'
    		.Column8.ControlSource = 'crSigMvEtr.sPesos'
    		.Column8.Header1.Caption = 'Qtd ( '+CrTSigPro.CUniPs+' )'
    *!*			.Column9.Text1.Width     = 94
    *!*			.Width = 640
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_Gettotpes.visible = .T.
    	Else
    		.Column8.ControlSource = ""
    		.Column8.Header1.Caption = ""
    		.Column8.Visible = .f.
    *!*			.Column9.Text1.Width     = 0
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_Gettotpes.visible = .F.
    *!*			.Width = 557
    	EndIf
    	.Column7.width = 75
    	.Column4.Header1.Caption = 'Qtd ( '+CrTSigPro.CUnis+' )'
    	.Refresh
    EndWith
    oobjG = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5
    
    If !IsEmpty(CrSigCdPam.transfres) Or !IsEmpty(CrSigCdPac.MovEmpEco)
    
    	Select CrSigMvEst
    	Select Distinct Emps From CrSigMvEst Into Cursor csTmpContas ReadWrite 
    	Select csTmpContas
    	Go Top
    	Scan 
    		
    		For i=1 to 2
    			
    			lcMovEmp = []
    			If i=1
    				lcMovEmp = CrSigCdPam.transfres	
    			Else
    				lcMovEmp = CrSigCdPac.MovEmpEco
    			EndIf 
    			
    			Select CrSigCdOpe
    			_QtRet = 0
    			Locate For (CrSigCdOpe.dopes = lcMovEmp)
    			If Found() And CrSigCdOpe.estoqs # 1
    				lcDopes  = CrSigCdOpe.dopes
    				_QtRet = 0
    				lcEdnIs = csTmpContas.Emps + lcDopes + Str(0,6)
    				lcEdnFs = csTmpContas.Emps  + lcDopes + Str(999999,6)
    				
    				If Not Used('CrEmpenhado')
    					*** Tiago - 04/10/2011 - Criado cursor para armazenar as movimentações que possuem empenho - Vianna
    					lcQuery = [Select cpros, codCors, codTams, emps, dopes, numes, qtds, Space(10) as ContaDs, Space(10) as GrupoDs, DtAlts as Datas From SigMvIts Where 0=1]
    					If SQLEXEC(gnConnHandle, lcQuery,'CrEmpenhado') < 1
    						MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o - CrEmpenhado')
    						RETURN .F.
    						Return .f.
    					EndIf
    				EndIf 
    				
    				***
    				If InList(CrTSigPro.TipoEstos,2,3,4)
    					lcQuery = [Select cpros, codCors, codTams, emps, dopes, numes, qtds, qtbaixas ]+;
    							[From SigMvIts Where EmpDopNums Between ?lcEdnIs And ?lcEdnFs And Cpros=']+lcCodPro+[']
    				Else
    					lcQuery = [Select cpros, '    ' as codCors, '    ' as codTams, emps, dopes, numes, qtds, qtbaixas ]+;
    							[From SigMvItn Where EmpDopNums Between ?lcEdnIs And ?lcEdnFs And Cpros=']+lcCodPro+[']
    				Endif
    				lnQueryOk = SQLEXEC(gnConnHandle, lcQuery,'CrSigMvItn')
    				If lnQueryOk < 1
    					MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    					RETURN .F.
    				EndIf 
    				Select CrSigMvItn
    				Go Top
    				If Not Eof()
    					Scan
    						If Qtds - QtBaixas # 0
    							lcEdn = crSigMvItn.Emps + crSigMvItn.Dopes + Str(crSigMvItn.Numes, 6)
    							
    							lcQuery = [Select Grupoos, ContaOs, GrupoDs, ContaDs, Datas From SigMvCab Where EmpDopNums = ']+ lcEdn +[']
    							If SQLEXEC(gnConnHandle, lcquery,'CrTprMvCab') > 0
    								Select CrSigMvEst
    								Do Case 
    								Case CrTSigPro.TipoEstos = 2
    									Locate For Grupos = crTprMvCab.GrupoOs And Estos = crTprMvCab.ContaOs And ;
    										   Cpros = crSigMvItn.Cpros And CodCors = crSigMvItn.CodCors And Emps = crSigMvItn.Emps
    								Case CrTSigPro.TipoEstos = 3
    									Locate For Grupos = crTprMvCab.GrupoOs And Estos = crTprMvCab.ContaOs And ;
    										   Cpros = crSigMvItn.Cpros And CodTams = crSigMvItn.CodTams And Emps = crSigMvItn.Emps
    								Case CrTSigPro.TipoEstos = 4
    									Locate For Grupos = crTprMvCab.GrupoOs And Estos = crTprMvCab.ContaOs And ;
    										   Cpros = crSigMvItn.Cpros And CodCors = crSigMvItn.CodCors And ;
    										   CodTams = crSigMvItn.CodTams And Emps = crSigMvItn.Emps
    								OtherWise 
    									Locate For Grupos = crTprMvCab.GrupoOs And Estos = crTprMvCab.ContaOs And ;
    										   Cpros = crSigMvItn.Cpros And Emps = crSigMvItn.Emps
    								EndCase 								
    								If Not Eof()
    									Replace QtdEmphs With QtdEmphs + (crSigMvItn.Qtds - crSigMvItn.QtBaixas) In crSigMvEst
    									*** Tiago - 04/10/11 - Vianna - Atualiza cursor com as operações que possuem empenho
    									If (crSigMvItn.Qtds - crSigMvItn.QtBaixas) > 0
    										Insert into crEmpenhado(Cpros, CodCors, CodTams, Qtds, Emps, Dopes, Numes, ContaDs, GrupoDs, Datas) ;
    											values (crSigMvItn.Cpros, crSigMvItn.CodCors, crSigMvItn.CodTams, (crSigMvItn.Qtds - crSigMvItn.QtBaixas), ;
    											 crSigMvItn.Emps, crSigMvItn.Dopes, crSigMvItn.Numes, crTprMvCab.ContaDs, crTprMvCab.GrupoDs, crTprMvCab.Datas)
    									EndIf
    								Endif
    							Endif
    						EndIf
    					EndScan
    				EndIf
    			EndIf
    		Next 
    		Select csTmpContas
    	EndScan 
    EndIf
    
    lcSql = [Select * from SigCdTom Where GerGdmis = 6 ]
    lnQueryOk = SQLEXEC(gnConnHandle, lcSql,'CrTmpTope')
    If lnQueryOk < 1
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	RETURN .F.
    EndIf 
    Select CrTmpTOpe
    If Reccount() > 0
    	If InList(CrTSigPro.TipoEstos,2,3,4)
    		lcSql = [Select a.Emps,a.Dopes,a.Numes,a.grupods,a.contads,d.cpros, sum(d.qtds-d.qtbaixas) as qtds, d.CodCors, d.CodTams, e.Rclis as Dcontas ]+;
    				[from SigMvIts d, SigMvCab a, SigCdOpe b, SigCdTom c, SigCdCli e ]+;
    				[Where d.cpros=']+lcCodPro+[' And a.dopes=b.dopes ]+;
    				[And b.tipoops = c.codigos and c.gergdmis=6 ]+;
    				[And D.empdopnums = A.empdopnums and a.chksubn = 0 ]+;
    				[And e.Iclis = a.ContaDs ] + ;
    				[group by a.Emps,a.Dopes,a.Numes,a.grupods,a.contads,d.cpros,d.CodCors,d.CodTams,e.Rclis]
    	Else
    		lcSql = [Select a.Emps,a.Dopes,a.Numes,a.grupods,a.contads,d.cpros, sum(d.qtds-d.qtbaixas) as qtds, '' as CodCors, '' as CodTams, e.Rclis as Dcontas ]+;
    				[from SigMvItn d, SigMvCab a, SigCdOpe b, SigCdTom c, SigCdCli e ]+;
    				[Where d.cpros=']+lcCodPro+[' And a.dopes=b.dopes ]+;
    				[And b.tipoops = c.codigos and c.gergdmis=6 ]+;
    				[And D.empdopnums = A.empdopnums and a.chksubn = 0 ]+;
    				[And e.Iclis = a.ContaDs ] + ;
    				[group by a.Emps,a.Dopes,a.Numes,a.grupods,a.contads,d.cpros,e.Rclis]
    	EndIf
    
    	lnQueryOk = SQLEXEC(gnConnHandle, lcSql,'CrTprMvCabix')
    	If lnQueryOk < 1
    		MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    		RETURN .F.
    	EndIf 
    
    	Select Emps, Dopes, Numes, GrupoDs, ContaDs, CPros, Sum(Qtds) as Qtds, CodCors, CodTams, DContas ;
    	  From crTprMvCabIx ;
    	 Where Qtds > 0 ;
    	 Group By Emps, Dopes, Numes, GrupoDs, ContaDs, CPros, CodCors, CodTams, Dcontas ;
    	  Into Cursor crTprMvCabI ReadWrite
    
    	Select crTprMvCabI
    	Scan
    		Select crSigMvEst
    		Go Top In crSigMvEst
    		Locate For Emps = crTprMvCabI.Emps And Grupos = crTprMvCabI.Grupods And Estos = crTprMvCabI.ContaDs And ;
    				   Cpros = crTprMvCabI.Cpros And CodCors = crTprMvCabI.CodCors And CodTams = crTprMvCabI.CodTams
    		If Eof()
    			Append Blank
    			Replace Emps     With crTprMvCabI.Emps,;
    					Grupos   With crTprMvCabI.GrupoDs,;
    					Estos    With crTprMvCabI.ContaDs,;
    					CPros    With crTprMvCabI.Cpros,;
    					CodCors  With crTprMvCabI.CodCors,;
    					CodTams  With crTprMvCabI.CodTams,;
    					Fk_Chave With fUniqueIds(),;
    					DContas  With crTprMvCabI.Dcontas
    		EndIf
    
    		lcEdn = crTprMvCabI.Emps + crTprMvCabI.Dopes + Str(crTprMvCabI.Numes, 6)
    		Select crSigMvEstPd
    		Go Top In crSigMvEstPd
    		Locate For EmpDopNums = lcEdn
    		If Eof([crSigMvEstPd])
    			Insert Into crSigMvEstPd (Fk_Chave, EmpDopNums) Values (crSigMvEst.Fk_Chave, lcEdn)
    		EndIf
    			
    		Replace Pedidos With Pedidos + crTprMvCabI.Qtds In crSigMvEst
    		Replace Qtds 	With Qtds 	 + crTprMvCabI.Qtds In crSigMvEstPd
    	EndScan
    EndIf
    
    lnEst = 0
    lnPes = 0
    Select CrSigMvEst
    Sum sqtds,sPesos to lnEst,lnPes
    Set Order To EmpGruCon
    lnOrd = CrSigCdPac.OrdCongps 
    If lnOrd > 0
    	lcColumn = 'Column'+Iif(LnOrd>4,Str(lnOrd-1,1),Str(lnOrd))
    	
    	If lnOrd = 4
    		lcPict = [\VBMP\DOWN.JPG]
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.Header1.Picture = lcPict
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.Header1.Picture = lcPict
    	Else
    		If LnOrd = 5
    			lcPict = [\VBMP\UP.JPG]
    			THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.Header1.Picture = lcPict
    			THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.Header1.Picture = lcPict
    		EndIf
    	Endif
    
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.&lcColumn..Header1.Click()
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.&lcColumn..Header1.Click()
    
    Endif
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5
    	.txt_4c_getTotEst.Value = lnEst
    	.txt_4c_Gettotpes.Value = lnPes
    	.txt_4c_getTotEst.Refresh
    	.txt_4c_Gettotpes.Refresh
    EndWith
    ENDPROC

    *-- legado: ThisForm.montaequivals
    PROCEDURE montaequivals()
    Lparameters pPro
    
    Create Cursor crProEtqEqs (CPros c(14))
    Index On CPros Tag CPros
    
    If (THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1.chk_4c_ChkEquivalentes.Value = 1)
    	* Apanhando o Produto e Seus Equivalentes (Pais e Filhos)
    	lcQuery = [Select CPros, CProEqs From SigCdPro Where CPros = '] + pPro + [' ] + ;
    			   [Union All ] + ;
    			  [Select CPros, CProEqs From SigCdPro Where CProEqs = '] + pPro + [']
    
    	If (SQLEXEC(gnConnHandle, lcQuery, [LocalProEt]) < 1)
    		=MessageBox('Favor Reinicializar o Processo!!!', 16, 'Falha na Conex' + CHR(227) + 'o (LocalProEt)')
    		Return .f.
    	EndIf
    	
    	* Apanhando os Produtos Equivalentes dos Pais e Filhos
    	Select LocalProEt
    	Scan
    		lcPai = LocalProEt.CPros
    		lcFil = Iif(Empty(LocalProEt.CProEqs), LocalProEt.CPros, LocalProEt.CProEqs)
    		
    		lcQuery = [Select CPros, CProEqs From SigCdPro Where CPros In ('] + lcPai + [', '] + lcFil + [') ] + ;
    				   [Union All ] + ;
    				  [Select CPros, CProEqs From SigCdPro Where CProEqs In ('] + lcPai + [', '] + lcFil + [') ]
    
    		If (SQLEXEC(gnConnHandle, lcQuery, [LocalProEt1]) < 1)
    			=MessageBox('Favor Reinicializar o Processo!!!', 16, 'Falha na Conex' + CHR(227) + 'o (LocalProEt1)')
    			Return .f.
    		EndIf
    	
    		* Inserindo os Produtos "Parentes" no Cursor Para Filtragem
    		Select LocalProEt1
    		Scan
    			If Not Seek(LocalProEt1.CPros, [crProEtqEqs], [CPros])
    				Insert Into crProEtqEqs (CPros) Values (LocalProEt1.CPros)
    			EndIf
    
    			If Not Empty(LocalProEt1.CProEqs) And Not Seek(LocalProEt1.CProEqs, [crProEtqEqs], [CPros])
    				Insert Into crProEtqEqs (CPros) Values (LocalProEt1.CProEqs)
    			EndIf
    		EndScan
    	EndScan
    	Use In LocalProEt
    Else
    	Insert Into crProEtqEqs (CPros) Values (pPro)
    EndIf
    
    Return .t.
    * Fim **************************************************************************************
    ENDPROC

    *-- legado: ThisForm.montastrtpope
    PROCEDURE montastrtpope()
    Local lcStr
    
    lcStr = []
    Select crSigCdTom
    Go Top in crSigCdTom
    Scan
    	If crSigCdTom.Selec = 1
    		lcStr = lcStr + Iif(Empty(lcStr),[(],[,]) + Chr(39) + Str(crSigCdTom.Codigos,2) + Chr(39)		
    	Endif
    EndScan
    If not Empty(lcStr)
    	lcStr = lcStr + [)]
    Endif
    
    Return(lcStr)
    ENDPROC

    *-- legado: ThisForm.totalgrupo
    PROCEDURE totalgrupo()
    Private pPro, pDat, pHor
    
    Zap In TotGrupo2
    
    pPro = Iif(Empty(crTSigPro.CPros), Replicate(Chr(254), 14), crTSigPro.CPros)
    
    Select Cgrus, Moeds, pCompos, Qtds From crSigPrCpo Into Cursor crtmp
    
    Select crtmp
    Scan
    THIS.CursorQueryLeg('SigCdGrp','TmpGru','Cgrus',crtmp.Cgrus,[cvestims])
    	Select TotGrupo2
    	Set Order To GruMoe
    	Seek crtmp.Cgrus + crtmp.Moeds
    	If Eof()
    		Valgr = (crtmp.Qtds * crtmp.pCompos)
    		Insert Into TotGrupo2 (Grupo, ValGrupo, Moeda ) Values ;
    			(crtmp.Cgrus, Valgr, crtmp.Moeds)
    	Else
    		Replace ValGrupo With ValGrupo + (crtmp.Qtds * crtmp.pCompos) In TotGrupo2
    	Endif
    Endscan
    
    Select TotGrupo2
    Locate For Estimado = 1
    If Not Eof()
    	If crTSigPro.Moedas = ' '
    		Replace Moedas With MoeCs In crTSigPro
    	Endif
    
    THIS.CursorQueryLeg('SigCdMoe', 'crMoe', 'CMoes', crTSigPro.Moedas)
    	Go Top In crMoe
    	If Not Empty(crMoe.Moeqs)
    		m.Moedas = crMoe.Moeqs
    		_Qtdeqs = Iif(crMoe.Qtdeqs=0, 1, crMoe.Qtdeqs)
    	Else
    		m.Moedas = crTSigPro.Moedas
    		_Qtdeqs = 1
    	Endif
    	Moeda  = fBuscarCotacao(m.Moedas, Datetime(), gnConnHandle) * _Qtdeqs
    
    	_VlrT = 0
    	Scan
    		If Estimado = 1
    			If TotGrupo2.Moeda <> crTSigPro.Moedas
    THIS.CursorQueryLeg('SigCdMoe', 'crMoe', 'CMoes', TotGrupo2.Moeda)
    				Go Top In crMoe
    				If Not Empty(crMoe.Moeqs)
    					m.Moedas = crMoe.Moeqs
    					_Qtdeqs = Iif(crMoe.Qtdeqs=0, 1, crMoe.Qtdeqs)
    				Else
    					m.Moedas = TotGrupo2.Moeda
    					_Qtdeqs = 1
    				Endif
    				Moeg  = fBuscarCotacao(m.Moedas, Datetime(), gnConnHandle) * _Qtdeqs
    
    				_VlrT = _VlrT + (TotGrupo2.ValGrupo * Moeg / Moeda)
    			Else
    				_VlrT = _VlrT + TotGrupo2.ValGrupo
    			Endif
    		Endif
    	Endscan
    	Replace Valors With _VlrT In crTSigPro
    Endif
    
    Select crSigPrCpo
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.grd_4c_GradeGRUPO2.Refresh
    
    * Fim *********************************************************************************
    ENDPROC

    *-- legado: ThisForm.verbarra
    PROCEDURE verbarra()
    LParameters pCod
    Local llRet
    
    For lnCnt = 1 To Len(Alltrim(pCod))
    	If !IsDigit(Substr(pCod,lnCnt,1))
    		llRet = .F.
    		Exit
    	EndIf
    Next
    Return(llRet)
    ENDPROC

    *-- legado: ThisForm.mgrdcodpai
    PROCEDURE mgrdcodpai()
    Local lcCodPro,lcFilQtd,lnEscolha,lnErro1,lcMcrsql1,lcMcrsql2,llContinua1,lnNreg1,;
    	lnCbar,lcEmpBar1,lcIdChave1
    
    lnSegIni = Datetime()
    lcCodPai  = Iif(Type([CrTSigPro.Conjunts])=[N],Str(CrTSigPro.Conjunts),CrTSigPro.Conjunts)
    lnEscolha = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.opt_4c_Optiongroup1.Value
    lnErro1 = gnConnHandle
    
    
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.RecordSource = ''
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.RecordSource = ''
    
    Create Cursor crCpEtq1 (CPros c(14), EmpOs c(3), Grupos c(10), Contas c(10), CBars N(14), Qtds N(10,3), Pesos N(10,3), ;
    	Localizas c(10), CodTams c(4), CodCors c(4), DataS d(8), CPs1s c(1), Locals c(10), CodAmss c(10), CBars_Old N(14))
    
    lcFilQtd = Iif(lnEscolha = 2,[a.sqtds > 0],[0 = 0])
    
    lcQuery = [Select e.cpros,e.empos,e.grupos,e.contas,e.cbars,e.qtds,e.pesos, e.localizas,e.codtams,] + ;
    	[e.codcors,e.datas,e.CodAmss,'1' as cps1s, IsNull(c.CBars_old,0) as CBars_old, b.conjunts ] + ;
    	[From SigOpEtq e ] + ;
    	[Join SigCdPro b on e.cpros = b.cpros ] + ;
    	[Left join SigOpEta c on e.cbars = c.cbars_new ] + ;
    	[Where b.conjunts = ]+lcCodPai+[ ] + ;
    	[And e.Empos In (Select b.cemps From SigCdEmp b Where Not b.dircolins=Space(32)) ] + ;
    	[And e.cpros + e.empos + e.grupos + e.contas In (Select a.cpros + a.emps + a.grupos + a.estos ] + ;
    	[From SigMvEst a join sigcdpro b on a.cpros = b.cpros ] + ;
    	[where b.conjunts = ]+lcCodPai+[ and &lcFilQtd.) ] + ;
    	[Union All ] + ;
    	[Select e.cpros,e.empos,e.grupos,e.contas,e.cbars,e.qtds,e.pesos, e.localizas,e.codtams,] + ;
    	[e.codcors,e.datas,e.CodAmss,'0' as cps1s, IsNull(c.CBars_old,0) as CBars_old, b.conjunts ] + ;
    	[From SigOpEtq e ] + ;
    	[Left join SigOpEta c on e.cbars = c.cbars_new ] + ;
    	[Join SigCdPro b on e.cpros = b.cpros ] + ;
    	[Where b.conjunts = ]+lcCodPai+[ ] + ;
    	[And e.Empos In (Select b.cemps From SigCdEmp b Where b.dircolins=Space(32)) ] + ;
    	[And e.cpros + e.empos + e.grupos + e.contas In (Select a.cpros + a.emps + a.grupos + a.estos ] + ;
    	[From SigMvEst a join sigcdpro b on a.cpros = b.cpros ] + ;
    	[where b.conjunts = ]+lcCodPai+[ and &lcFilQtd.) ] + ;
    	[Order by 1,2,3,4,5]
    
    lnQueryOk = SQLEXEC(gnConnHandle, lcQuery,'CrOpEtq2')
    If lnQueryOk < 1
    	Messagebox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	Return(.F.)
    Endif
    
    If Used('crTmpChkEti1')
    	Use In ('crTmpChkEti1')
    Endif
    
    Select CrOpEtq2
    Index On CBars Tag CBars
    Index On Str(CBars,14)+EmpOs Tag skgroup1
    Set Order To ('') In CrOpEtq2
    
    m.lcMcrsql1 = [Select a.empos, a.cbars, IsNull(c.CBars_old,0) as CBars_old ] + ;
    	[From SigOpEtq a ] + ;
    	[Left join SigOpEta c on a.cbars = c.cbars_new ] + ;
    	[join SigCdPro b on a.cpros = b.cpros ] + ;
    	[Where b.conjunts = ]+lcCodPai+[ ] + ;
    	[Order By 1]
    
    If m.lnErro1>0
    	m.lnErro1 = SQLEXEC(gnConnHandle, m.lcMcrsql1, 'crTmpChkEti1')
    Endif
    If Used('crTmpChkEti1')
    	Select crTmpChkEti1
    	Set Order To ('') In crTmpChkEti1
    	Locate
    
    	Scan While m.lnErro1>0 And Not Eof('crTmpChkEti1')
    		m.lnCbar = crTmpChkEti1.CBars
    		m.lcEmpBar1 = crTmpChkEti1.EmpOs
    		m.lcIdChave1 = (Str(m.lnCbar,14)+m.lcEmpBar1)
    
    		Update CrOpEtq2 Set CPs1s='0' Where Str(CBars,14)+EmpOs=m.lcIdChave1
    	Endscan
    Endif
    
    Select CrOpEtq2
    Scan
    	Scatter Memvar Memo
    	m.Datas  = Nvl(m.Datas, Ctot([]))
    	Insert Into crCpEtq1 From Memvar
    Endscan
    
    Zap In crMvEstPd
    Zap In crMvEst
    
    If Used([CsEtiqCodP])
    	Zap In CsEtiqCodP
    EndIf 
    
    
    lcQuery = [Select a.CPros, a.Emps, a.Grupos, a.Estos, a.Sqtds, a.CodCors, a.CodTams, ] + ;
    	[9999999999.999 as QtdEmpHs, a.SPesos, ] + ;
    	[9999999999.999 as Pedidos, Space(20) as Fk_Chave, b.Rclis as DContas ] + ;
    	[From SigMvEst a ] + ;
    	[inner join SigCdCli b on a.Estos = b.Iclis ] + ;
    	[inner join sigcdpro c on a.cpros = c.cpros ] + ;
    	[Where c.conjunts = ]+lcCodPai+[ And &lcFilQtd ] + ;
    	[Order By a.Emps, a.Grupos, a.Estos, a.CodTams, a.CodCors]
    
    If (SQLEXEC(gnConnHandle, lcQuery, [LocalEst]) < 1)
    	=Messagebox('Favor Reinicializar o Processo!!!', 16, 'Falha na Conex' + CHR(227) + 'o (mGrdEstoque - LocalEst)')
    	Return(.F.)
    Endif
    
    Select LocalEst
    Scan
    	Scatter Memvar Memo
    	If Seek(LocalEst.Emps + LocalEst.Grupos + LocalEst.Estos + LocalEst.CodCors + LocalEst.CodTams, [CrMvEst], [EmpGruCon])
    		Replace SQtds  With SQtds + LocalEst.SQtds, ;
    			SPesos With SPesos + LocalEst.SPesos In CrMvEst
    	Else
    		Insert Into CrMvEst From Memvar
    	Endif
    
    	Replace Fk_Chave With fUniqueIds(), ;
    		QtdEmphs With 0, ;
    		Pedidos  With 0 In CrMvEst
    Endscan
    
    
    * Alimentando a Coluna de Entradas Pendentes
    If Inlist(CrTSigPro.TipoEstos, 2, 3, 4)
    	lcQuery = [Select a.CPros, a.CodCors, a.CodTams, a.Emps, a.Dopes, a.Numes, a.Qtds, a.QtBaixas ] + ;
    		[From SigMvIts a, SigCdOpe o, SigCdTom t, SigCdPro b ]
    Else
    	lcQuery = [Select a.CPros, '    ' as CodCors, '    ' as CodTams, a.Emps, a.Dopes, a.Numes, a.Qtds, a.QtBaixas ] + ;
    		[From SigMvItn a, SigCdOpe o, SigCdTom t, SigCdPro b ]
    Endif
    lcQuery = lcQuery + [Where b.conjunts = ]+lcCodPai+[ And ] + ;
    		[a.Dopes = o.Dopes And ] + ;
    		[o.TipoOps = t.Codigos And ] + ;
    		[a.cpros = b.cpros And ] + ;
    		[t.EntPends = 1]
    
    lnQueryOk = SQLEXEC(gnConnHandle, lcQuery, [LocalEstI])
    If (lnQueryOk < 1)
    	=Messagebox([Favor Reinicializar o Processo!!!', 16, [Falha na Conex] + CHR(227) + [o])
    	RETURN .F.
    Endif
    
    Select LocalEstI
    Scan
    	lcEdn = LocalEstI.Emps + LocalEstI.Dopes + Str(LocalEstI.Numes, 6)
    
    	lcQuery = [Select a.GrupoOs, a.ContaOs, b.Rclis From SigMvCab a inner join SigCdCli b on a.ContaOs = b.Iclis Where a.EmpDopNums = ']+ lcEdn +[']
    	lnQueryOk = SQLEXEC(gnConnHandle, lcQuery, [LocalEest])
    	If (lnQueryOk < 1)
    		=Messagebox([Favor Reinicializar o Processo!!!', 16, [Falha na Conex] + CHR(227) + [o])
    		RETURN .F.
    	Endif
    	Select LocalEest
    	Go Top In LocalEest
    
    	Select CrMvEst
    	Locate For Grupos = LocalEest.GrupoOs And Estos = LocalEest.ContaOs And ;
    		CPros = LocalEstI.CPros And CodCors = LocalEstI.CodCors And ;
    		CodTams = LocalEstI.CodTams
    
    	If Eof([CrMvEst])
    		Insert Into CrMvEst (Emps, Grupos, Estos, CPros, CodCors, CodTams, Fk_Chave, DContas) ;
    			Values (LocalEstI.Emps, LocalEest.GrupoOs, LocalEest.ContaOs, ;
    			LocalEstI.CPros, LocalEstI.CodCors, LocalEstI.CodTams, ;
    			fUniqueIds(), LocalEest.Rclis)
    	Endif
    
    	Replace Qtds 	 With Qtds 	   + LocalEstI.Qtds, ;
    		QtBaixas With QtBaixas + LocalEstI.QtBaixas, ;
    		EntPends With EntPends + (LocalEstI.Qtds - LocalEstI.QtBaixas) In CrMvEst
    
    	If ((LocalEstI.Qtds - LocalEstI.QtBaixas) > 0)
    		Select crMvEstPd
    		Go Top In crMvEstPd
    		Locate For EmpDopNums = lcEdn
    		If Eof([crMvEstPd])
    			Insert Into crMvEstPd (Fk_Chave, EmpDopNums) Values (crSigMvEst.Fk_Chave, lcEdn)
    		Endif
    		Replace Qtds With Qtds + (LocalEstI.Qtds - LocalEstI.QtBaixas) In crMvEstPd
    		If Not Eof()
    			Replace QtdEmphs With QtdEmphs + (LocalEstI.Qtds - LocalEstI.QtBaixas) In CrMvEst
    *!*				*** Tiago - 04/10/11 - Vianna - Atualiza cursor com as operações que possuem empenho
    *!*				If (LocalEstI.Qtds - LocalEstI.QtBaixas) > 0
    *!*					Insert into crEmpenhado(Cpros, CodCors, CodTams, Qtds, Emps, Dopes, Numes, ContaDs, GrupoDs, Datas) ;
    *!*						values (LocalEstI.Cpros, LocalEstI.CodCors, LocalEstI.CodTams, (LocalEstI.Qtds - LocalEstI.QtBaixas), ;
    *!*						 LocalEstI.Emps, LocalEstI.Dopes, LocalEstI.Numes, crTprMvCab.ContaDs, crTprMvCab.GrupoDs, crTprMvCab.Datas)
    *!*				EndIf
    		Endif
    		
    	Endif
    Endscan
    
    Select CrMvEst
    Set Order To EmpGruCon
    Go Top
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque
    	.RecordSource = 'CrMvEst'
    	.Column1.ControlSource = 'CrMvEst.emps'
    	.Column2.ControlSource = 'CrMvEst.grupos'
    	.Column3.ControlSource = 'CrMvEst.estos'
    	.Column4.ControlSource = 'CrMvEst.sqtds'
    	.Column4.Header1.Caption = 'Qtd ('+CrTSigPro.CUnis+')'
    	.Column5.ControlSource = 'CrMvEst.codcors'
    	.Column6.ControlSource = 'CrMvEst.codtams'
    	.Column7.Visible = .T.
    	If IsEmpty(CrSigCdPam.transfres) And IsEmpty(crSigCdPac.MovEmpEco)
    		.Column7.ControlSource = ""
    		.Column7.Header1.Caption = ""
    		.Column7.InputMask       = ""
    		.Column7.Text1.InputMask = ""
    		.Column7.Visible = .F.
    	Else
    		.Column7.ControlSource = 'CrMvEst.QtdEmphs'
    	Endif
    	.Column9.ControlSource  = 'CrMvEst.Pedidos'
    	.Column10.ControlSource = 'CrMvEst.EntPends'
    	.Column8.Visible = .T.
    	If Not IsEmpty(CrTSigPro.cEstos) And CrTSigPro.cEstos = '3'
    		.Column8.ControlSource = 'CrMvEst.sPesos'
    		.Column8.Header1.Caption = 'Qtd ( '+CrTSigPro.CUniPs+' )'
    		.Column8.InputMask       = "99999999.999"
    		.Column8.Text1.InputMask = "99999999.999"
    	Else
    		.Column8.ControlSource = ""
    		.Column8.Header1.Caption = ""
    		.Column8.InputMask       = ""
    		.Column8.Text1.InputMask = ""
    		.Column8.Visible = .F.
    	Endif
    	.Refresh
    EndWith
    
    
    If !IsEmpty(CrSigCdPam.transfres) Or !IsEmpty(CrSigCdPac.MovEmpEco)
    
    	Select CrMvEst
    	Select Distinct Emps From CrMvEst Into Cursor csTmpContas ReadWrite 
    	Select csTmpContas
    	Go Top
    	Scan 
    		
    		For i=1 to 2
    			
    			lcMovEmp = []
    			If i=1
    				lcMovEmp = CrSigCdPam.transfres	
    			Else
    				lcMovEmp = CrSigCdPac.MovEmpEco
    			EndIf 
    			
    			Select CrSigCdOpe
    			_QtRet = 0
    			Locate For (CrSigCdOpe.dopes = lcMovEmp)
    			If Found() And CrSigCdOpe.estoqs # 1
    				lcDopes  = CrSigCdOpe.dopes
    				_QtRet = 0
    				lcEdnIs = csTmpContas.Emps + lcDopes + Str(0,6)
    				lcEdnFs = csTmpContas.Emps  + lcDopes + Str(999999,6)
    				
    				If Not Used('CrEmpenhado')
    					*** Tiago - 04/10/2011 - Criado cursor para armazenar as movimentações que possuem empenho - Vianna
    					lcQuery = [Select cpros, codCors, codTams, emps, dopes, numes, qtds, Space(10) as ContaDs, Space(10) as GrupoDs, DtAlts as Datas From SigMvIts Where 0=1]
    					If SQLEXEC(gnConnHandle, lcQuery,'CrEmpenhado') < 1
    						MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o - CrEmpenhado')
    						RETURN .F.
    						Return .f.
    					EndIf
    				EndIf 
    				***
    				If InList(CrTSigPro.TipoEstos,2,3,4)
    					lcQuery = [Select cpros, codCors, codTams, emps, dopes, numes, qtds, qtbaixas ]+;
    							[From SigMvIts Where EmpDopNums Between ?lcEdnIs And ?lcEdnFs And Cpros in(Select cpros from sigcdpro where conjunts = ]+lcCodPai+[) ]
    				Else
    					lcQuery = [Select cpros, '    ' as codCors, '    ' as codTams, emps, dopes, numes, qtds, qtbaixas ]+;
    							[From SigMvItn Where EmpDopNums Between ?lcEdnIs And ?lcEdnFs And Cpros in(Select cpros from sigcdpro where conjunts = ]+lcCodPai+[)]
    				Endif
    				lnQueryOk = SQLEXEC(gnConnHandle, lcQuery,'CrSigMvItn')
    				If lnQueryOk < 1
    					MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    					RETURN .F.
    				EndIf 
    				Select CrSigMvItn
    				Go Top
    				If Not Eof()
    					Scan
    						If Qtds - QtBaixas # 0
    							lcEdn = crSigMvItn.Emps + crSigMvItn.Dopes + Str(crSigMvItn.Numes, 6)
    							
    							lcQuery = [Select Grupoos, ContaOs, GrupoDs, ContaDs, Datas From SigMvCab Where EmpDopNums = ']+ lcEdn +[']
    							If SQLEXEC(gnConnHandle, lcquery,'CrTprMvCab') > 0
    								Select CrMvEst
    								Do Case 
    								Case CrTSigPro.TipoEstos = 2
    									Locate For Grupos = crTprMvCab.GrupoOs And Estos = crTprMvCab.ContaOs And ;
    										   Cpros = crSigMvItn.Cpros And CodCors = crSigMvItn.CodCors And Emps = crSigMvItn.Emps
    								Case CrTSigPro.TipoEstos = 3
    									Locate For Grupos = crTprMvCab.GrupoOs And Estos = crTprMvCab.ContaOs And ;
    										   Cpros = crSigMvItn.Cpros And CodTams = crSigMvItn.CodTams And Emps = crSigMvItn.Emps
    								Case CrTSigPro.TipoEstos = 4
    									Locate For Grupos = crTprMvCab.GrupoOs And Estos = crTprMvCab.ContaOs And ;
    										   Cpros = crSigMvItn.Cpros And CodCors = crSigMvItn.CodCors And ;
    										   CodTams = crSigMvItn.CodTams And Emps = crSigMvItn.Emps
    								OtherWise 
    									Locate For Grupos = crTprMvCab.GrupoOs And Estos = crTprMvCab.ContaOs And ;
    										   Cpros = crSigMvItn.Cpros And Emps = crSigMvItn.Emps
    								EndCase 								
    								If Not Eof()
    									Replace QtdEmphs With QtdEmphs + (crSigMvItn.Qtds - crSigMvItn.QtBaixas) In CrMvEst
    									*** Tiago - 04/10/11 - Vianna - Atualiza cursor com as operações que possuem empenho
    									If (crSigMvItn.Qtds - crSigMvItn.QtBaixas) > 0
    										Insert into crEmpenhado(Cpros, CodCors, CodTams, Qtds, Emps, Dopes, Numes, ContaDs, GrupoDs, Datas) ;
    											values (crSigMvItn.Cpros, crSigMvItn.CodCors, crSigMvItn.CodTams, (crSigMvItn.Qtds - crSigMvItn.QtBaixas), ;
    											 crSigMvItn.Emps, crSigMvItn.Dopes, crSigMvItn.Numes, crTprMvCab.ContaDs, crTprMvCab.GrupoDs, crTprMvCab.Datas)
    									EndIf
    								Endif
    							Endif
    						EndIf
    					EndScan
    				EndIf
    			EndIf
    		Next 
    		Select csTmpContas
    	EndScan 
    EndIf
    
    
    THIS.Refresh()
    ENDPROC

    *-- legado: ThisForm.acertagradeeticodpai
    PROCEDURE acertagradeeticodpai()
    Local lcCor, lcTam, lcLoc, lcFil, lnTot
    lnTot = 0
    lnTot2= 0
    
    If !Used('CrTSigPro') Or !Used('CrMvEst') Or !Used('crCpEtq1')
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	Return(.F.)
    EndIf
    
    If Used('CsEtiqCodP')
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.RecordSource = ''
    EndIf
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7
    	*********************************************************************
    	* Dados Para Filtro da Grade de Etiquetas
    	lcCor = .txt_4c_getCor.Value
    	lcTam = .txt_4c_getTam.Value
    	lcLoc = .txt_4c_getLoc.Value
    	lcFil = IIf(!IsEmpty(lcCor),[a.codcors = ']+lcCor+[' And ],'')+;
    			IIf(!IsEmpty(lcTam),[a.codtams = ']+lcTam+[' And ],'')+;
    			IIf(!IsEmpty(lcLoc),[a.localizas = ']+lcLoc+[' And ],'')+ [.T.]
    
    	lcEstEmp = CrMvEst.emps
    	lcEstGru = CrMvEst.grupos
    	lcEstCta = CrMvEst.estos
    	lcCodPro = CrTSigPro.cpros
    
    	Select a.cpros,a.empos,a.grupos,a.contas,a.cbars,a.qtds,a.pesos,a.localizas,a.codtams,a.codcors,a.datas,a.cps1s,a.locals,a.codamss, a.CBars_old ;
      	  From crCpEtq1 a ;
    	 Where a.empos = lcEstEmp And ;
    		   a.grupos = lcEstGru And ;
    		   a.contas = lcEstCta And &lcFil. ;
    	  Into Cursor CsEtiqCodP ReadWrite
    
    	Select CsEtiqCodP
    	Index on cBars Tag cBars
    	*** Mena 12/07/2013 - estes indices foram criados para ordenar a grade de etiquetas no click das colunas correspondentes ***
    	Index on qtds  Tag qtds
    	Index on pesos Tag pesos
    	Index on localizas Tag localizas
    	Index on codtams Tag codtams
    	Index on codcors Tag codcors
    	Index on DTOS(datas) Tag datas
    
    	With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico
    		.RecordSource = 'CsEtiqCodP'
    		.Column1.ControlSource = 'CsEtiqCodP.cbars'
    		.Column2.ControlSource = 'CsEtiqCodP.qtds'
    		.Column3.ControlSource = 'CsEtiqCodP.pesos'
    		.Column4.ControlSource = 'CsEtiqCodP.localizas'
    		.Column5.ControlSource = 'CsEtiqCodP.codtams'
    		.Column6.ControlSource = 'CsEtiqCodP.codcors'
    		.Column7.ControlSource = 'CsEtiqCodP.datas'
    		.Column8.ControlSource = 'CsEtiqCodP.CPros'
    		.Column9.ControlSource = 'CsEtiqCodP.CBars_old'
    		*.Column8.Visible = (THIS.pgf_4c_Paginas.Page1.pgf_4c_Filtro.Page1.chk_4c_ChkEquivalentes.Value = 1)
    		.Column2.Header1.Caption = 'Qtd ('+CrTSigPro.CUnis+')'
    		.Column3.Header1.Caption = 'Peso'
    		If Not IsEmpty(CrTSigPro.cestos) And CrTSigPro.cEstos = '3'
    			.Column3.Header1.Caption = 'Qtd ('+CrTSigPro.CUniPs+')'
    		EndIf
    	EndWith
    
    	.txt_4c_getRefs.ControlSource = [CsEtiqCodP.CodAmss]
    
    	Select CsEtiqCodP
    	Go Top
    	Scan
    		lnTot = lnTot + CsEtiqCodP.qtds
    		lnTot2= lnTot2 + CsEtiqCodP.Pesos
    	EndScan
    	.txt_4c_getTotEti.Value = lnTot
    	.txt_4c_GetTotEti2.Value = lnTot2
    	.txt_4c_getTotEti.Refresh
    	.txt_4c_GetTotEti2.Refresh
    	
    	Select CsEtiqCodP
    	Go Top
    
    	.grd_4c_grd_historico.Refresh
    EndWith
    ENDPROC

    *-- legado: Result.Custo.Click
    PROCEDURE AbaCustoClick()
    Local lcCodPro
    
    THIS.MousePointer = 11
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1
    	.cnt_4c_Custo.txt_4c_Precoc.Value   = Nvl(CrTSigPro.pcuss,0)
    	.cnt_4c_Custo.txt_4c_Moedac.Value   = Nvl(CrTSigPro.moecs,'')
    	.cnt_4c_Custo.txt_4c_Peso.Value    = Nvl(CrTSigPro.pesoms,0)
    	.cnt_4c_Custo.txt_4c_Fcusto.Value   = Nvl(CrTSigPro.fcustos,0)
    	.cnt_4c_Custo.txt_4c_Moepc.Value    = Nvl(CrTSigPro.moepcs,'')
    	.cnt_4c_Custo.txt_4c_Precop.Value   = Nvl(CrTSigPro.custofs,0)
    	.cnt_4c_Custo.txt_4c_Moepesos.Value = Nvl(CrTSigPro.moecusfs,'')
    	.cnt_4c_Valor.txt_4c_Margem.Value   = Nvl(CrTSigPro.markupa,0)
    	.cnt_4c_Valor.txt_4c_Moeideal.Value = Nvl(CrTSigPro.moedas,'')
    	.cnt_4c_Custo.txt_4c_Margem.Value    = Nvl(crTSigpro.margems,0)
    	.cnt_4c_Valor.txt_4c_Precov.Value   = Nvl(CrTSigPro.pvens,0)
    	.cnt_4c_Valor.txt_4c_Moedav.Value   = Nvl(CrTSigPro.moevs,'')
    	.cnt_4c_Valor.txt_4c_Fvenda.Value   = Nvl(CrTSigPro.fvendas,0)
    	.cnt_4c_Valor.txt_4c_Moepv.Value    = Nvl(CrTSigPro.moepvs,'')
    	.cnt_4c_Valor.txt_4c_CFtio.Value    = Nvl(CrTSigPro.cftios,'')
    	.cnt_4c_Valor.txt_4c_Pftio.Value    = Nvl(CrTSigPro.pftios,0)
    	.cnt_4c_Valor.txt_4c_Mftio.Value    = Nvl(CrTSigPro.mftios,'')
    EndWith
    
    * Rotina utilizada no formulário SigPrCpO
    custo = CrTSigPro.pcuss
    fpeso = CrTSigPro.pesoms * CrTSigPro.fcustos
    fator = CrTSigPro.margems
    moec  = 1
    moep  = 1
    moev  = 1
    moecf = 1
    moeda = 1
    If !IsEmpty(CrTSigPro.moecs)
    	Select CrSigCdMoe
    	Locate For (CrSigCdMoe.cmoes = CrTSigPro.moecs)
    	If Found() And CrSigCdMoe.cotas
    		Select CrSigCdCot
    		Locate For (CrSigCdCot.cmoes = CrTSigPro.moecs)
    		If Found()
    			moec = CrSigCdCot.valos
    		EndIf
    	EndIf
    EndIf
    If !IsEmpty(CrTSigPro.moepcs)
    	Select CrSigCdMoe
    	Locate For (CrSigCdMoe.cmoes = CrTSigPro.moepcs)
    	If Found() And CrSigCdMoe.cotas
    		Select CrSigCdCot
    		Locate For (CrSigCdCot.cmoes = CrTSigPro.moepcs)
    		If Found()
    			moep = CrSigCdCot.valos
    		EndIf
    	EndIf
    EndIf
    If !IsEmpty(CrTSigPro.moecusfs)
    	Select CrSigCdMoe
    	Locate For (CrSigCdMoe.cmoes = CrTSigPro.moecusfs)
    	If Found() And CrSigCdMoe.cotas
    		Select CrSigCdCot
    		Locate For (CrSigCdCot.cmoes = CrTSigPro.moecusfs)
    		If Found()
    			moecf = CrSigCdCot.valos
    		EndIf
    	EndIf
    EndIf
    If !IsEmpty(CrTSigPro.moedas)
    	Select CrSigCdMoe
    	Locate For (CrSigCdMoe.cmoes = CrTSigPro.moedas)
    	If Found() And CrSigCdMoe.cotas
    		Select CrSigCdCot
    		Locate For (CrSigCdCot.cmoes = CrTSigPro.moedas)
    		If Found()
    			moeda = CrSigCdCot.valos
    		EndIf
    	EndIf
    EndIf
    custof = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1.cnt_4c_Custo.txt_4c_Precop.Value
    If !IsEmpty(CrTSigPro.moevs)
    	Select CrSigCdMoe
    	Locate For (CrSigCdMoe.cmoes = CrTSigPro.moevs)
    	If Found() And CrSigCdMoe.cotas
    		Select CrSigCdCot
    		Locate For (CrSigCdCot.cmoes = CrTSigPro.moevs)
    		If Found()
    			moev = CrSigCdCot.valos
    		EndIf
    	EndIf
    EndIf
    If CrTSigPro.moecusfs <> CrTSigPro.moedas
    	ideal = custof * moecf / moeda * fator
    Else
    	ideal = custof * fator
    EndIf
    
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1.cnt_4c_Valor.txt_4c_Precoi.Value = CrTSigPro.PvIdeals &&ideal
    
    lcCodPro = CrTSigPro.cpros
    
    If Used('CrSigPrCpo')
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1.grd_4c_grd_custo.RecordSource = '' && grade da pagina atual
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_grd_consumo.RecordSource = ''	&& grade da pagina consumo
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.grd_4c_grdCompo.RecordSource = ''	&& grade da pagina Composicao
    	Use In CrSigPrCpo
    EndIf
    
    lnQueryOk = SQLEXEC(gnConnHandle, [Select a.cpros,a.mats,a.dcompos,a.unicompos,a.pcompos,a.qtds,]+;
    				[a.moeds,a.obscompos,a.qtscons,a.grupos,a.dscgrp,a.cats,a.cunips,a.pesos,0 AS TpCalcCus, Space(20) aS Tipos, a.cgrus ]+;
    		   [From SigPrCpo a ]+;
    		  [Where a.cpros = ']+lcCodPro+[' ],'CrSigPrCpo')
    If lnQueryOk < 1
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	RETURN .F.
    EndIf
    Select CrSigPrCpo
    Go Top
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1.grd_4c_grd_custo
    	.RecordSource = 'CrSigPrCpo'
    	.Column1.ControlSource = 'CrSigPrCpo.mats'
    	.Column2.ControlSource = 'CrSigPrCpo.dcompos'
    	.Column3.ControlSource   = 'CrSigPrCpo.unicompos'
    	.Column4.ControlSource  = 'CrSigPrCpo.pcompos'
    	.Column5.ControlSource    = 'CrSigPrCpo.qtds'
    	.Column6.ControlSource  = 'CrSigPrCpo.moeds'
    	.Column7.ControlSource  = 'CrSigPrCpo.obscompos'
    	.Column8.ControlSource  = 'CrSigPrCpo.Pesos'
    	.Column9.ControlSource  = 'CrSigPrCpo.cUniPs'
    	.Column4.Width = 105
    	.Column6.Width = 31
    	If Not THIS.HabilitaPeso
    		.Column8.Width = 1
    		.Column9.Width = 1
    		.Column2.Width  = 188 + 104
    	EndIf
    	If Not THIS.Habvalor 
    		.Column4.Width = 0
    		.Column6.Width = 0
    	Endif
    EndWith
    
    lcSql = [Select UnitMeds, MoedMeds From SigMvEst Where Cpros = ']+CrTSigPro.Cpros+[' And Emps = ']+go_4c_Sistema.cCodEmpresa+[']
    If SQLEXEC(gnConnHandle, lcSql,'LocalEst') < 1
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	Return(.F.)
    EndIf
    
    Select LocalEst
    Locate For UnitMeds <> 0
    
    WITH THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1
    	.txt_4c__icms.Value                     = Nvl(CrTSigPro.icms,0)
    	.txt_4c__vl_estimado.Value              = Nvl(CrTSigPro.valors,0)
    	.txt_4c__vl_estimado_moeda.Value        = Nvl(CrTSigPro.moedas,'')
    	.txt_4c_Cmedio.Value                   = Nvl(LocalEst.UnitMeds,'')
    	.txt_4c__moem.Value                     = Nvl(LocalEst.MoedMeds ,'')
    	.txt_4c_Pftio.Value                    = Nvl(CrTSigPro.pftios,0)
    	.txt_4c_Mftio.Value                    = Nvl(CrTSigPro.mftios,'')
    	.txt_4c__fator_custo.Value              = Nvl(CrTSigPro.fcustos,0)
    	.txt_4c__fator_custo_moeda.Value        = Nvl(CrTSigPro.moepcs,'')
    	.txt_4c_CFtio.Value                    = Nvl(CrTSigPro.cftios,'')
    	.cnt_4c_Custo2.txt_4c__pr_custo.Value       = Nvl(CrTSigPro.custofs,0)
    	.cnt_4c_Custo2.txt_4c__pr_custo_moeda.Value = Nvl(CrTSigPro.moecusfs,'')
    	.cnt_4c_Custo2.txt_4c__margem.Value         = Nvl(CrTSigPro.markupa,0)
    EndWith
    
    THIS.MousePointer = 0
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1.grd_4c_grd_custo
    	.Refresh
    	.SetFocus
    EndWith
    
    ENDPROC

    *-- legado: Result.Estoque.Click
    PROCEDURE AbaEstoqueClick()
    Local lcCodEmp, lcCodPro
    
    lcCodPro = CrTSigPro.cpros
    
    THIS.MousePointer = 11
    lGrdOk = THIS.mGrdEstoque()
    lGrdOk = IIf(Type('lGrdOk')='L',lGrdOk,.T.)
    If !lGrdOk Or !Used('CrSigMvEst') Or !Used('CrSigOpEtq1')
    	Return(.F.)
    EndIf
    
    *** mena - 14/11/2017 - excluir estoques invisiveis sem checar empresa ***
    *** mena - 07/10/2017 - excluir estoques invisiveis ***
    IF !fChecaAcesso('SIGOPCGP', 'ESTOQUEINV' )
    	Select CrSigMvEst
    	Go Top
    	SCAN
    		SELECT crEstInv
    		LOCATE for iclis = CrSigMvEst.estos
    		IF FOUND()
    			SELECT CrSigMvEst
    			DELETE
    		ELSE
    			SELECT CrSigMvEst
    		ENDIF
    	ENDSCAN
    ENDIF
    ********************************************************
    
    Select CrSigMvEst
    Go Top
    
    If Used('Tmp_Hist')
    	Use In Tmp_Hist
    EndIf
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2
    	If CrSigCdPac.ddCongps > 0
    		llDataPhi = fDtoSQL(.cnt_4c_Periodo_Historico.txt_4c_Get_HistI.Value)
    		llDataphf = fDtoSQL(.cnt_4c_Periodo_Historico.txt_4c_Get_Histf.Value,"23:59:59")
    	Else
    		llDataPhi = Ctod('')
    		llDataphf = Ctod('')
    	Endif
    EndWith
    
    lcSql = [Select a.cpros,a.emps,a.grupos,a.estos,a.datas,a.numes,a.dopes,a.empos,]+;
    		[a.qtds,a.opers,a.sqtds,a.codbarras,a.codcors,a.codtams,a.Cidchaves,a.Pesos,a.spesos,a.seqs, Convert(numeric(9,3),0) as Fators ]+;
    		[From SigMvHst a ]+;
    		[Where a.cpros = ']+lcCodPro+[' ] + ;
    		Iif(llDataPhf = Ctod(''),[],[And a.Datas Between ?llDataPhi And ?llDataphf ])
    
    lnQueryOk = SQLEXEC(gnConnHandle, lcSql,'Tmp_Hist')
    If lnQueryOk < 1
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	Return(.F.)
    EndIf
    
    *--Rafael - 02/08/2016 - Troca do Codigo de Barra Pelo Fator da Venda
    If crSigCdPac.FatorBarra = 1
    	Select Tmp_Hist
    	Scan
    		
    		lcEDN = Tmp_Hist.Emps + Tmp_Hist.Dopes + Str(Tmp_Hist.Numes,6)
    		
    		lcQuery = [Select Fators From SigMvItn where empdopnums = '] + lcEDN + [' and cpros = '] + Tmp_Hist.Cpros +[' and codbarras = ] + Str(codbarras,14)
    		If (SQLEXEC(gnConnHandle, lcQuery, 'LocalFator') < 1)
    			=MessageBox('Favor Reinicializar o Processo!!!', 16, 'Falha na Conex' + CHR(227) + 'o (LocalFator)')
    			Return 0
    		EndIf
    		
    		If Reccount([LocalFator])>0
    			Select Tmp_Hist
    			Replace Fators With LocalFator.Fators in Tmp_Hist
    		EndIf 
    		
    		Select Tmp_Hist
    	EndScan 
    EndIf 
    THIS.MousePointer = 0
    
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.AfterRowColChange
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.SetFocus
    ENDPROC

    *-- legado: Result.Selecao.Activate
    PROCEDURE AbaSelecaoActivate()
    If !THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cnt_4c_Preco.Visible
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.grd_4c_Produtos.SetFocus() && Tiago - 14/07/2015 - Inclui para sempre dar o focu na grade para saber qual produto está analisando
    EndIf
    
    If fChecaAcesso([SIGOPCGP], [ALTPROD])
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_BtnCadastroAlterar.Visible = .T.
    Else
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_BtnCadastroAlterar.Visible = .F.
    EndIf 
    
    ENDPROC

    *-- legado: Result.Fase.Activate
    PROCEDURE AbaFaseActivate()
    Local lcArquivo2, lcCodPro
    
    lcArquivo2 = Sys(2023) + [\] + go_4c_Sistema.Sys2015Tmp + Sys(2015) + [.jpg]
    
    lcCodPro = CrTSigPro.cpros
    
    If Used('CsFase')
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_GradFase.RecordSource = '' 
    	Use In CsFase
    EndIf
    
    lnQueryOk = SQLEXEC(gnConnHandle, [Select a.produtos,a.grupos,a.ordems,a.etiquetas,a.FigProcs,]+;
    			[a.obs,b.descrs ]+;
    	   [From SigCdPrf a, SigCdGcr b ]+;
    	  [Where a.produtos = ']+lcCodPro+[' And a.grupos = b.codigos Order By a.ordems ],'CsFase')
    If lnQueryOk < 1
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	RETURN .F.
    EndIf
    Select CsFase
    Go Top
    
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.edt_4c_Get_Obs.ControlSource = 'CsFase.obs'
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_GradFase
    	.RecordSource = 'CsFase'
    	.Column1.ControlSource = 'CsFase.Ordems'
    	.Column2.ControlSource = 'CsFase.Grupos'
    	.Column3.ControlSource = 'CsFase.Etiquetas'
    	.Column4.ControlSource = 'CsFase.Descrs'
    EndWith
    
    If !IsEmpty(CsFase.FigProcs)
    	Clear Resources
    	Copy Memo CsFase.FigProcs To (lcArquivo2)
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.img_4c_FigJpg.Picture = (lcArquivo2)
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.img_4c_FigJpg.Visible = .T.
    Else
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.img_4c_FigJpg.Picture = ""
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.img_4c_FigJpg.Visible = .F.
    EndIf
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.Refresh()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_GradFase.Refresh
    Select CrTSigPro
    ENDPROC

    *-- legado: Result.Fase.Click
    PROCEDURE AbaFaseClick()
    Local lcCodPro
    
    lcCodPro = CrTSigPro.CPros
    
    If Used('CrSigPrCpo')
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_grd_consumo.RecordSource = '' && grade da pagina atual
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1.grd_4c_grd_custo.RecordSource = ''	&& grade da pagina Custo
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.grd_4c_grdCompo.RecordSource = ''	&& grade da pagina Composicao
    	Use In CrSigPrCpo
    EndIf
    
    lnQueryOk = SQLEXEC(gnConnHandle, [Select a.cpros,a.mats,a.dcompos,a.unicompos,a.pcompos,a.qtds,]+;
    				[a.moeds,a.obscompos,a.qtscons,a.grupos,a.dscgrp,a.cats,0 as TpCalcCus, Space(20) as Tipos ]+;
    		   [From SigPrCpo a ]+;
    		  [Where a.cpros = ']+lcCodPro+[' ],'CrSigPrCpo')
    If lnQueryOk < 1
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	RETURN .F.
    EndIf
    
    Select CrSigPrCpo
    Go Top
    
    WITH THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4
    	.grd_4c_grd_consumo.RecordSource           = 'CrSigPrCpo'
    	.txt_4c_Get_dCompos.ControlSource          = 'CrSigPrCpo.dcompos'
    	.grd_4c_grd_consumo.Column1.ControlSource = 'CrSigPrCpo.mats'
    	.grd_4c_grd_consumo.Column2.ControlSource   = 'CrSigPrCpo.unicompos'
    	.grd_4c_grd_consumo.Column3.ControlSource   = 'CrSigPrCpo.qtscons'
    	.grd_4c_grd_consumo.Column4.ControlSource    = 'CrSigPrCpo.qtds'
    	.grd_4c_grd_consumo.Column5.ControlSource    = 'CrSigPrCpo.grupos'
    	.grd_4c_grd_consumo.Column6.ControlSource   = 'CrSigPrCpo.dscgrp'
    	.grd_4c_grd_consumo.Column7.ControlSource     = 'CrSigPrCpo.cats'
    EndWith
    
    Select CrSigPrCpo
    Go Top
    
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_grd_consumo.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.txt_4c_Get_dCompos.Refresh
    
    ENDPROC

    *-- legado: Result.Pag_Etiqueta.Click
    PROCEDURE AbaPag_EtiquetaClick()
    THIS.Refresh()
    THIS.LockScreen = .T.
    
    THIS.MousePointer = 11
    
    If (THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_chkGrpOpe.Value = 1)
    	THIS.CarregaGrpOpe
    EndIf
    
    lGrdOk = THIS.mGrdEstoque()
    lGrdOk = IIf(Type('lGrdOk')='L',lGrdOk,.T.)
    If !lGrdOk Or !Used('CrSigMvEst') Or !Used('CrSigOpEtq1')
    	THIS.LockScreen = .T.
    	Return(.F.)
    EndIf
    
    If Not THIS.MontaEquivals(crTSigPro.CPros)
    	Return .f.
    EndIf
    
    Select crSigMvEtr
    Zap In crSigMvEtr
    
    *** mena - 14/11/2017 - excluir estoques invisiveis sem checar empresa ***
    *** mena - 07/10/2017 - excluir estoques invisiveis ***
    IF !fChecaAcesso('SIGOPCGP', 'ESTOQUEINV' )
    	Select CrSigMvEst
    	Go Top
    	SCAN
    		SELECT crEstInv
    		LOCATE for iclis = CrSigMvEst.estos
    		IF FOUND()
    			SELECT CrSigMvEst
    			DELETE
    		ELSE
    			SELECT CrSigMvEst
    		ENDIF
    	ENDSCAN
    ENDIF
    ********************************************************
    
    
    Select crSigMvEst
    Go Top
    Scan
    	*** Tiago   - 08/09/11 - Cleber pediu para não mostrar saldos que estiverm zerados
    	*** Richard - 17/10/11 - Coloquei como configuração nos parâmetros pois na Carat Precisam Ver os Barras
    	If (CrSigCdPac.SacGdus <> 1) And (SQtds = 0 and Qtdemphs = 0 and SPesos = 0)
    		Loop
    	EndIf
    	***
    	Scatter Memvar Memo
    	If Seek(crSigMvEst.Emps + crSigMvEst.Grupos + crSigMvEst.Estos + crSigMvEst.CodCors + crSigMvEst.CodTams, [crSigMvEtr], [EmpGruCon])
    		Replace SQtds    With SQtds + crSigMvEst.SQtds, ;
    				QtdEmpHs With QtdEmpHs + crSigMvEst.QtdEmpHs In crSigMvEtr
    	Else
    		Insert Into crSigMvEtr From Memvar
    	EndIf
    EndScan
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.opt_4c_Optiongroup1.Visible = .t.
    Select crSigMvEtr
    Sum SQtds, Qtdemphs, SPesos To lnEst, lnEmp, lnPes
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5
    	.opt_4c_Optiongroup1.Visible = (CrSigCdPac.SacGdus = 1)
    	.txt_4c_getTotEst.Value  = lnEst
    	.txt_4c_GetTotEmp.Value  = lnEmp
    	.txt_4c_Gettotpes.Value  = lnPes
    	.txt_4c_getTotEst.Refresh
    	.txt_4c_GetTotEmp.Refresh
    	.txt_4c_Gettotpes.Refresh
    EndWith
    	
    Select crSigMvEtr
    SET ORDER TO tag emps	&& mena 02/09/2016 - ordena por empresa para ficar igual ao estoque - Rosana Joias
    Go Top
    
    THIS.MousePointer = 0
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque
    	.AfterRowColChange
    	.Refresh
    	.SetFocus
    EndWith
    THIS.LockScreen = .F.
    ENDPROC

    *-- legado: Result.Composicao.Click
    PROCEDURE AbaComposicaoClick()
    Local lcCodPro
    
    * Rotina utilizada no formulário SigPrCpO
    custo = CrTSigPro.pcuss
    fpeso = CrTSigPro.pesoms * CrTSigPro.fcustos
    fator = CrTSigPro.margems
    moec  = 1
    moep  = 1
    moev  = 1
    moecf = 1
    moeda = 1
    If !IsEmpty(CrTSigPro.moecs)
    	Select CrSigCdMoe
    	Locate For (CrSigCdMoe.cmoes = CrTSigPro.moecs)
    	If Found() And CrSigCdMoe.cotas
    		Select CrSigCdCot
    		Locate For (CrSigCdCot.cmoes = CrTSigPro.moecs)
    		If Found()
    			moec = CrSigCdCot.valos
    		EndIf
    	EndIf
    EndIf
    If !IsEmpty(CrTSigPro.moepcs)
    	Select CrSigCdMoe
    	Locate For (CrSigCdMoe.cmoes = CrTSigPro.moepcs)
    	If Found() And CrSigCdMoe.cotas
    		Select CrSigCdCot
    		Locate For (CrSigCdCot.cmoes = CrTSigPro.moepcs)
    		If Found()
    			moep = CrSigCdCot.valos
    		EndIf
    	EndIf
    EndIf
    If !IsEmpty(CrTSigPro.moecusfs)
    	Select CrSigCdMoe
    	Locate For (CrSigCdMoe.cmoes = CrTSigPro.moecusfs)
    	If Found() And CrSigCdMoe.cotas
    		Select CrSigCdCot
    		Locate For (CrSigCdCot.cmoes = CrTSigPro.moecusfs)
    		If Found()
    			moecf = CrSigCdCot.valos
    		EndIf
    	EndIf
    EndIf
    If !IsEmpty(CrTSigPro.moedas)
    	Select CrSigCdMoe
    	Locate For (CrSigCdMoe.cmoes = CrTSigPro.moedas)
    	If Found() And CrSigCdMoe.cotas
    		Select CrSigCdCot
    		Locate For (CrSigCdCot.cmoes = CrTSigPro.moedas)
    		If Found()
    			moeda = CrSigCdCot.valos
    		EndIf
    	EndIf
    EndIf
    custof = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1.cnt_4c_Custo.txt_4c_Precop.Value
    If !IsEmpty(CrTSigPro.moevs)
    	Select CrSigCdMoe
    	Locate For (CrSigCdMoe.cmoes = CrTSigPro.moevs)
    	If Found() And CrSigCdMoe.cotas
    		Select CrSigCdCot
    		Locate For (CrSigCdCot.cmoes = CrTSigPro.moevs)
    		If Found()
    			moev = CrSigCdCot.valos
    		EndIf
    	EndIf
    EndIf
    
    lcCodPro = CrTSigPro.cpros
    
    If Used('CrSigPrCpo')
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.grd_4c_grdCompo.RecordSource = '' && grade da pagina atual
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1.grd_4c_grd_custo.RecordSource = ''	&& grade da pagina Custo
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_grd_consumo.RecordSource = ''	&& grade da pagina consumo
    	Use In CrSigPrCpo
    EndIf
    
    lnQueryOk = SQLEXEC(gnConnHandle, [Select a.cpros,a.mats,a.dcompos,a.unicompos,a.pcompos,a.qtds,]+;
    				[a.moeds,a.obscompos,a.qtscons,a.grupos,a.dscgrp,a.cats,a.cunips,a.pesos, a.Etiqs, a.Cgrus,]+;
    				[0 as TpCalcCus, a.Tipos, a.cgrus ]+;
    		   [From SigPrCpo a ]+;
    		  [Where a.cpros = ']+lcCodPro+[' ]+;
    		  [Order By a.Tipos,a.Mats],'CrSigPrCpo')
    If lnQueryOk < 1
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	RETURN .F.
    EndIf
    Select CrSigPrCpo
    Go Top
    
    * Acertando a Grade de Custo
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.grd_4c_grdCompo
    	.AllowHeaderSizing      = .F.
    	.AllowRowSizing         = .F.
    	.ColumnCount            =  13
    	.DeleteMark             = .F.
    	.RecordSource           = 'crSigPrCpo'
    
    	.Column1.ControlSource  = 'crSigPrCpo.Mats'
    	.Column2.ControlSource  = 'crSigPrCpo.DCompos'
    	.Column3.ControlSource  = 'crSigPrCpo.UniCompos'
    	.Column4.ControlSource  = 'crSigPrCpo.PCompos'
    	.Column5.ControlSource  = 'crSigPrCpo.Qtds'
    	.Column6.ControlSource  = 'crSigPrCpo.Qtds * crSigPrCpo.PCompos'
    	.Column7.ControlSource  = 'crSigPrCpo.Moeds'
    	.Column8.ControlSource  = 'crSigPrCpo.ObsCompos'
    	.Column9.ControlSource  = 'crSigPrCpo.Etiqs'
    	.Column10.ControlSource = 'crSigPrCpo.QtsCons'
    	.Column11.ControlSource = 'crSigPrCpo.Pesos'
    	.Column12.ControlSource = 'crSigPrCpo.cUniPs'
    	.Column13.ControlSource = 'crSigPrCpo.Tipos'
    
    	.Column11.Visible = .t.
    	.Column12.Visible = .t.
    	.Column4.Visible = .t.
    	.Column6.Visible = .t.
    	If Not THIS.HabilitaPeso
    *!*			.Column11.Width = 0
    *!*			.Column12.Width = 0
    *		.Column2.Width  = 135
    	EndIf
    *!*		.Column2.Width = 127
    *!*		.Column4.Width = 73
    *!*		.Column6.width = 58
    	If THIS.TpCalcP = 2
    *!*			.Column2.Width = 127 + 129
    *!*			.Column4.Width = 0
    *!*			.Column6.width = 0
    		.Column4.Visible = .f.
    		.Column6.Visible = .f.
    	Endif
    
    	For I=1 To .ColumnCount
    		lcCol = Alltrim(Str(I))
    		.Column&lcCol..Movable   = .f.
    		.Column&lcCol..Resizable = .f.
    		.Column&lcCol..ReadOnly  = .f.
    	Next
    
    	.Refresh	
    	.SetFocus
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.grd_4c_grdCompo.Column13.SetFocus
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.Refresh 
    EndWith
    
    THIS.TotalGrupo
    
    
    ENDPROC

    *-- legado: Result.Pag_CodPai.Click
    PROCEDURE AbaPag_CodPaiClick()
    THIS.Refresh()
    THIS.LockScreen = .T.
    
    THIS.MousePointer = 11
    
    lGrdOk = THIS.mGrdCodPai()
    lGrdOk = IIf(Type('lGrdOk')='L',lGrdOk,.T.)
    If !lGrdOk Or !Used('CrMvEst') Or !Used('crCpEtq1')
    	THIS.LockScreen = .T.
    	Return(.F.)
    EndIf
    
    If Not THIS.MontaEquivals(crTSigPro.CPros)
    	Return .f.
    EndIf
    
    Select crSigMvEtr
    Zap In crSigMvEtr
    
    
    Select CrMvEst
    Sum SQtds, Qtdemphs To lnEst, lnEmp
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7
    	.txt_4c_getTotEst.Value  = lnEst
    	.txt_4c_GetTotEmp.Value  = lnEmp
    EndWith 
    
    *** mena - 14/11/2017 - excluir estoques invisiveis sem checar empresa ***
    *** mena - 07/10/2017 - excluir estoques invisiveis ***
    IF !fChecaAcesso('SIGOPCGP', 'ESTOQUEINV' )
    	Select CrMvEst
    	Go Top
    	SCAN
    		SELECT crEstInv
    		LOCATE for iclis = CrMvEst.estos
    		IF FOUND()
    			SELECT CrMvEst
    			DELETE
    		ELSE
    			SELECT CrMvEst
    		ENDIF
    	ENDSCAN
    ENDIF
    
    THIS.MousePointer = 0
    
    THIS.LockScreen = .F.
    
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.AfterRowColChange
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.SetFocus
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Custo.grd_custo.AfterRowColChange
    PROCEDURE Ev_Custo_grd_custo_AfterRowColChange()
    LPARAMETERS nColIndex
    
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1.txt_4c_Tipos.Value = CrSigPrCpo.Tipos
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1.txt_4c_Tipos.Refresh
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Custo.cntValor.altpreco.Click
    PROCEDURE Ev_Custo_cntValor_altpreco_Click()
    If MessageBox('Confirma a Altera' + CHR(231) + '' + CHR(227) + 'o de Pre' + CHR(231) + 'o',4+32+256,'') = 6
    	THIS.AlteraPreco = .T.
    	THIS.AbrirTelaLegada("SIGCDPRO", 'CONGP',CrTSigPro.CPros)
    EndIf
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.Optiongroup1.Valid
    PROCEDURE Ev_Estoque_Optiongroup1_Valid()
    If Used ('CrSigMvEst')
    	Select CrSigMvEst
    EndIf
    lGrdOk = THIS.mGrdEstoque()
    lGrdOk = IIf(Type('lGrdOk')='L',lGrdOk,.T.)
    If !lGrdOk Or !Used('CrSigMvEst') Or !Used('CrSigOpEtq1')
    	Return(.F.)
    EndIf
    Go Top
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque
    	.AfterRowColChange
    	.Refresh
    	.SetFocus
    EndWith
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.opt_4c_Optiongroup1
    	.Value = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.opt_4c_Optiongroup1.Value
    	.Refresh
    ENDWITH
    
    *** mena - 14/11/2017 - incluida a checagem de estoques invisiveis sem checar empresa ***
    IF !fChecaAcesso('SIGOPCGP', 'ESTOQUEINV' )
    	Select CrSigMvEst
    	Go Top
    	SCAN
    		SELECT crEstInv
    		LOCATE for iclis = CrSigMvEst.estos
    		IF FOUND()
    			SELECT CrSigMvEst
    			DELETE
    		ELSE
    			SELECT CrSigMvEst
    		ENDIF
    	ENDSCAN
    ENDIF
    ********************************************************
    
    Return(.T.)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.grd_historico.AfterRowColChange
    PROCEDURE Ev_Estoque_grd_historico_AfterRowColChange()
    Lparameters nColIndex
    
    THIS.AtualizaCpoEst
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.grd_historico.col_data.Header1.Click
    PROCEDURE Ev_Estoque_grd_historico_col_data_Header1_Click()
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico.Column1.ControlSource)  
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.grd_historico.col_cdbarras.Header1.Click
    PROCEDURE Ev_Estoque_grd_historico_col_cdbarras_Header1_Click()
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico.Column7.ControlSource)  
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.Grd_Estoque.AfterRowColChange
    PROCEDURE Ev_Estoque_Grd_Estoque_AfterRowColChange()
    LParameters nColIndex
    Local lcChave, lcEmps, lcGrupos, lcEstos, lcCodCors, lcCodTams
    
    lcEmps    = CrSigMvEst.emps
    lcGrupos  = CrSigMvEst.grupos
    lcEstos   = CrSigMvEst.estos
    lcCodCors = CrSigMvEst.codcors
    lcCodTams = CrSigMvEst.codtams
    
    lcChave = IIf(!IsEmpty(lcEmps),[a.emps = ']+lcEmps+[' ],[a.emps = ' ' ])
    lcChave = lcChave + IIf(!IsEmpty(lcGrupos),[And a.grupos = ']+lcGrupos+[' ],[And a.grupos = ' ' ])
    lcChave = lcChave + IIf(!IsEmpty(lcEstos),[And a.estos = ']+lcEstos+[' ],[And a.estos = ' ' ])
    
    Do Case
    	Case CrTSigPro.tipoestos = 2     && Código/Cor
    		lcChave = lcChave + IIf(!IsEmpty(lcCodCors),[And a.codcors = ']+lcCodCors+[' ],[And Empty(a.codcors) ])
    	Case CrTSigPro.tipoestos = 3     && Código/Tamanho
    		lcChave = lcChave + IIf(!IsEmpty(lcCodTams),[And a.codtams = ']+lcCodTams+[' ],[And Empty(a.codtams) ])
    	Case CrTSigPro.tipoestos = 4     && Código/Cor/Tamanho
    		lcChave = lcChave + IIf(!IsEmpty(lcCodCors),[And a.codcors = ']+lcCodCors+[' ],[And Empty(a.codcors) ])
    		lcChave = lcChave + IIf(!IsEmpty(lcCodTams),[And a.codtams = ']+lcCodTams+[' ],[And Empty(a.codtams) ])
    EndCase
    
    If Not Empty(lcEstos)
    THIS.CursorQueryLeg([SigCdCli], [LocalCli], [IClis], lcEstos, [RClis])
    	If Not Used([LocalCli])
    		=MessageBox([Favor Reinicializar o Processo!!!], 16, [Falha na Conex] + CHR(227) + [o (CursorQuery - LocalCli 1.a)])
    		Return 0
    	EndIf
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.txt_4c_getDEstos.Value = LocalCli.RClis
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.txt_4c_getDEstos.Refresh 
    EndIf
    
    If Used('CrSigMvHst')
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico.RecordSource = ''
    	Use In CrSigMvHst
    EndIf
    
    If Used([Tmp_Hist])
    	Select a.Emps,a.cpros,a.datas,a.numes,a.dopes,a.qtds,a.opers,a.sqtds,a.codbarras,a.cidchaves,a.pesos,a.spesos,a.Seqs,a.empos, a.Fators ;
    	  From Tmp_Hist a ;
    	 Where &lcChave. ; 
         Order By a.cidchaves ;
          Into Cursor CrSigMvHst readwrite 
    	Index on Str(CodBarras)+Str(Seqs) Tag CodBarras
    	Index On CidChaves Tag Datas
    	Go Bottom
    
    	With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico
    		.RecordSource = 'CrSigMvHst'
    		.Column1.ControlSource     = 'CrSigMvHst.datas'
    		.Column2.ControlSource   = 'CrSigMvHst.numes'
    		.Column3.ControlSource = 'CrSigMvHst.dopes'
    		.Column4.ControlSource     = 'CrSigMvHst.qtds'
    		.Column4.Header1.caption  	= 'Qtd ('+CrTSigPro.CUnis+')'
    		.Column5.ControlSource        = 'CrSigMvHst.opers'
    		.Column6.ControlSource    = 'CrSigMvHst.sqtds'
    		.Column7.ControlSource = 'CrSigMvHst.codbarras'
    		.Column10.ControlSource 	= 'CrSigMvHst.Fators'
    		
    		*--Rafael - 02/08/2016 - Troca do Codigo de Barra Pelo Fator da Venda
    		If crSigCdPac.FatorBarra = 1
    			.Column7.Width = 0
    			.Column7.ColumnOrder = 10
    			
    			.Column10.Width = 100
    			.Column10.ColumnOrder = 7
    		Else
    			.Column7.Width = 80
    			.Column7.ColumnOrder = 7
    			
    			.Column10.Width = 0
    			.Column10.ColumnOrder = 10
    		EndIf 
    		
    		If Not IsEmpty(CrTSigPro.cestos) And CrTSigPro.cEstos = '3'
    			.Column8.controlsource = 'CrSigMvHst.Pesos'
    			.Column9.Controlsource= 'CrSigMvHst.sPesos'
    			.Column8.Header1.caption='Qtd ( '+CrTSigPro.CUniPs+' )'
    			.Column9.Header1.Caption='Saldo'
    		Else
    			.Column8.controlsource = ''
    			.Column9.Controlsource= ''
    			.Column8.Header1.caption=''
    			.Column9.Header1.Caption=''
    		EndIf
    	EndWith
    
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico.Refresh
    	THIS.AtualizaCpoEst
    	Go Top In CrSigMvHst
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico.Refresh
    	Go Bottom In CrSigMvHst
    EndIf
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico.Refresh
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.Grd_Estoque.Column1.Header1.Click
    PROCEDURE Ev_Estoque_Grd_Estoque_Column1_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column1.ControlSource)  
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.Grd_Estoque.Column2.Header1.Click
    PROCEDURE Ev_Estoque_Grd_Estoque_Column2_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column2.ControlSource)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.Grd_Estoque.Column3.Header1.Click
    PROCEDURE Ev_Estoque_Grd_Estoque_Column3_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column3.ControlSource)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.Grd_Estoque.Column4.Header1.Click
    PROCEDURE Ev_Estoque_Grd_Estoque_Column4_Header1_Click()
    If ! At('DOWN', Upper(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.Header1.Picture)) = 0
    	THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.ControlSource) 
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.Header1.Picture = [\VBMP\UP.JPG]
    Else
    	THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.ControlSource, .T.) 
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.Header1.Picture = [\VBMP\DOWN.JPG]
    EndIf
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.Grd_Estoque.Column5.Header1.Click
    PROCEDURE Ev_Estoque_Grd_Estoque_Column5_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column5.ControlSource)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.Grd_Estoque.Column6.Header1.Click
    PROCEDURE Ev_Estoque_Grd_Estoque_Column6_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column6.ControlSource)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.cmdOperacao.btnOperacao.Valid
    PROCEDURE Ev_Estoque_cmdOperacao_btnOperacao_Valid()
    If Empty(crSigMvHst.Empos) Or Empty(crSigMvHst.Dopes) Or Empty(crSigMvHst.Numes)
    	=MessageBox([Selecione Um Registro Na Grade de Hist] + CHR(243) + [rico!!!], 0+48, [Aten] + CHR(231) + [] + CHR(227) + [o!!!])
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico.Column1.SetFocus 
    Else
    	lcSql = [Select Dopes From SigCdOpe Where Dopes = ']+CrSigMvHst.Dopes+[']
    	If SQLEXEC(gnConnHandle, lcsql,'TmpOpe') > 0 And Reccount('TmpOpe') > 0
    		THIS.AbrirTelaLegada("SIGMVEXP", crSigMvHst.Dopes, 'C', crSigMvHst.Numes, crSigMvHst.Empos, .t.)
    	Else
    		lcSql = [Select Dopps From SigCdOpd Where Dopps = ']+CrSigMvHst.Dopes+[']
    		If SQLEXEC(gnConnHandle, lcsql,'TmpOpp') > 0 And Reccount('TmpOpp') > 0
    			THIS.AbrirTelaLegada("SIGMVPDT", crSigMvHst.Dopes, 'C', crSigMvHst.Numes, crSigMvHst.Empos, .t.)
    		EndIf
    	Endif
    EndIf
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.Periodo_Historico.Get_Histf.LostFocus
    PROCEDURE Ev_Estoque_Periodo_Historico_Get_Histf_LostFocus()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.Click()
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.cmdPendentes.btnPendentes.Valid
    PROCEDURE Ev_Estoque_cmdPendentes_btnPendentes_Valid()
    If (Not Used([crSigMvEstPd]) Or (Reccount([crSigMvEstPd]) < 0) Or Empty(crSigMvEst.Fk_Chave) Or ;
    	(Empty(crSigMvEst.Pedidos) And Empty(crSigMvEst.EntPends)))
    	=MessageBox([N] + CHR(227) + [o Existe Nenhum Produto Pendente No estoque Selecionado!!!], 16, [Opera] + CHR(231) + [] + CHR(227) + [o N] + CHR(227) + [o Permitida])
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column1.SetFocus
    Else
    	THIS.AbrirTelaLegada("SIGPDPNS", crSigMvEst.Fk_Chave)
    EndIf
    * Fim **************************************************************************************
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Estoque.Bot_Cotações.Click
    PROCEDURE Ev_Estoque_Bot_Cotacoes_Click()
    If THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.chk_4c_Bot_Cotacoes.Value 
    	THIS.atualizacot(CrSigMvHst.datas, 'Estoque') 	&& atualiza grade de cotacao na guia estoque
    Endif
    
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.cnt_4c_grdCot.Visible = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.chk_4c_Bot_Cotacoes.Value
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.cnt_4c_grdCot.Refresh
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.Cnt_Preco.cmd_sair.Click
    PROCEDURE Ev_Selecao_Cnt_Preco_cmd_sair_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cnt_4c_Preco.Visible = .F.
    THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Retornar.Cancel = .T.
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.grd_4c_Produtos.SetFocus
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.Command2.Click
    PROCEDURE Ev_Selecao_Command2_Click()
    If THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.lbl_4c_Consulte.Visible
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Bnt_Preco.Click()
    Endif
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.FigJpg.DblClick
    PROCEDURE Ev_Selecao_FigJpg_DblClick()
    Local lcArquivo
    
    lcArquivo = Sys(2023) + '\' + go_4c_Sistema.Sys2015Tmp + Sys(2015) + '.Jpg'
    
    Select CrProdutos
    lcCodPro  = CrProdutos.cpros
    
    lcSql = [Select a.cpros,a.FigJpgs From SigCdPro a Where a.cpros = ']+lcCodPro+[' ]
    SQLEXEC(gnConnHandle, lcsql,'CrTmpPro')
    
    * Figura no Campo Memo
    If Not Empty(crTmpPro.FigJpgs) And Not IsNull(crTmpPro.FigJpgs)
    	lcFoto=Strconv(Strtran(Strtran(Strtran(crTmpPro.FigJpgs,[data:image/png;base64,],[]),[data:image/jpeg;base64,],[]),[data:image/jpg;base64,],[]),14)
    	=StrToFile(lcFoto, lcArquivo)
    
    	If File(lcArquivo)
    		THIS.AbrirTelaLegada("SIGOPZOM", lcArquivo, 'Produto : ' + crProdutos.CPros + ' - ' + crProdutos.DPros, ' ')
    	EndIf
    EndIf
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.Command1.Click
    PROCEDURE Ev_Selecao_Command1_Click()
    lcArquivo2 = Sys(2023) + [\] + go_4c_Sistema.Sys2015Tmp + Sys(2015) + [.jpg]
    
    lcCodPro = CrTSigPro.cpros
    
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Visible = .F.
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Refresh
    
    If Used('Tmp_Img')
    	Use In Tmp_Img
    EndIf
    lnQueryOk = SQLEXEC(gnConnHandle, [Select i.FigJpgs ]+;
    				  [From SigCdPro i ]+;
    				 [Where i.cpros = ']+lcCodPro+[' ],'Tmp_Img')
    If lnQueryOk < 1
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	Return(.F.)
    EndIf
    
    Select Tmp_Img
    Go Top
    If !Eof() And !IsNull(Tmp_Img.FigJpgs) And !IsEmpty(Tmp_Img.FigJpgs)
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.img_4c_FigJpg.Visible                  = .F.
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.img_4c_FigJpg.Picture                  = ''
    	Clear Resources
    	lcFoto=Strconv(Strtran(Strtran(Strtran(Tmp_Img.FigJpgs,[data:image/png;base64,],[]),[data:image/jpeg;base64,],[]),[data:image/jpg;base64,],[]),14)
    	=StrToFile(lcFoto, lcArquivo2)
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.img_4c_FigJpg.Picture = (lcArquivo2)
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.img_4c_FigJpg.Visible = .T.
    Else
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.img_4c_FigJpg.Visible                  = .F.
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.img_4c_FigJpg.Picture                  = ''
    EndIf
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.Optiongroup1.Option1.Click
    PROCEDURE Ev_Selecao_Optiongroup1_Option1_Click()
    Select CrProdutos
    Set Filter To
    
    Go Bottom
    If Eof()
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Visible = .F.
    Else
    	If THIS.llUser
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Visible = .F.
    	Else
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Visible = .T.
    	EndIf
    EndIf
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.grd_4c_Produtos.AfterRowColChange
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3
    	.grd_4c_Produtos.Refresh
    	.grd_4c_Produtos.Column1.SetFocus
    EndWith
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.Optiongroup1.Option2.Click
    PROCEDURE Ev_Selecao_Optiongroup1_Option2_Click()
    Select CrProdutos
    Set Filter To Not CrProdutos.nTemSaldos = 0
    
    Go Bottom
    If Eof()
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Visible = .F.
    Else
    	If THIS.llUser
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Visible = .F.
    	Else
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Visible = .T.
    	EndIf
    EndIf
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.grd_4c_Produtos.AfterRowColChange
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3
    	.grd_4c_Produtos.Refresh
    	.grd_4c_Produtos.Column1.SetFocus
    EndWith
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.Optiongroup1.Option3.Click
    PROCEDURE Ev_Selecao_Optiongroup1_Option3_Click()
    Select CrProdutos
    Set Filter To CrProdutos.nTemSaldos = 0
    
    Go Bottom
    If Eof()
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Visible = .F.
    Else
    	If THIS.llUser
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Visible = .F.
    	Else
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Visible = .T.
    	EndIf
    EndIf
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.grd_4c_Produtos.AfterRowColChange
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3
    	.grd_4c_Produtos.Refresh
    	.grd_4c_Produtos.Column1.SetFocus
    EndWith
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.Bot_Fornecedor.Bot_Fornecedor.Valid
    PROCEDURE Ev_Selecao_Bot_Fornecedor_Bot_Fornecedor_Valid()
    THIS.AbrirTelaLegada("SIGCDFOP", THIS,THIS.DataSessionId,'CONSULTAR',CrTSigPro.Cpros)
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.btnProduto.Click
    PROCEDURE Ev_Selecao_btnProduto_Click()
    If IsNull(THIS.poObjExt2)
    	THIS.AbrirTelaLegada("SIGCDPRO", crTSigPro.CPros)
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.grd_4c_Produtos.SetFocus()
    EndIf
    * Fim **************************************************************************************
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.btnCaracters.Click
    PROCEDURE Ev_Selecao_btnCaracters_Click()
    THIS.AbrirTelaLegada("SIGPRPRO", THIS, crTSigPro.CPros)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.Bnt_Preco.Click
    PROCEDURE Ev_Selecao_Bnt_Preco_Click()
    If (THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cnt_4c_Preco.Visible)
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cnt_4c_Preco.Visible = .F.
    Else
    	Select ('crSigCdPam')
    	Locate 
    	*-- ConsultaPrecos (funcao global do legado) nao existe no acervo: sem ela a lista de precos nao e montada
    	THIS.AvisarTelaNaoMigrada("CONSULTAPRECOS", "Consulta de Pre" + CHR(231) + "os")
    	RETURN
    	
    	Select LpItem
    	Go Top
    	Scan
    		Select CsSigOpTdz
    		If Seek(LpItem.TabDs,'CsSigOpTdz','Codigos')
    			If CsSigOpTdz.ChkAcTb = 1 And CsSigOpTdz.Descos <> 0
    				If !THIS.Chklimite(0,0,0,CsSigOpTdz.Descos * -1)
    					Delete In LpItem
    				EndIf
    			EndIf
    		EndIf
    	EndScan
    
    	Select LpItem
    	Go Top
    	With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3
    		.cnt_4c_Preco.Visible = .T.
    		.cnt_4c_Preco.ZOrder(0)
    		THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Retornar.Cancel = .F.
    		.cnt_4c_Preco.grd_4c_Grd_Preco.Refresh
    		.cnt_4c_Preco.grd_4c_Grd_Preco.Column1.Text1.SetFocus
    	EndWith
    EndIf
    
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.Imagem.Click
    PROCEDURE Ev_Selecao_Imagem_Click()
    THIS.AbrirTelaLegada("SIGOPPEC", THIS)
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.Listar.Click
    PROCEDURE Ev_Selecao_Listar_Click()
    THIS.AbrirTelaLegada("SIGRECGP", THIS)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.btnMinimo.Click
    PROCEDURE Ev_Selecao_btnMinimo_Click()
    THIS.AbrirTelaLegada("SIGCDEMN", crTSigPro.CPros, [], [CONSULTAR], crTSigPro.DPros, crTSigPro.CGrus, crTSigPro.IFors, crTSigPro.Reffs, crTSigPro.QMins)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.btnExportaJpg.Click
    PROCEDURE Ev_Selecao_btnExportaJpg_Click()
    Local llRet, lcDir, lcPro, lcArq
    
    llRet = (MessageBox([Confirma a Exporta] + CHR(231) + [] + CHR(227) + [o de Imagens dos Produtos Selecionados?], 4+32+256, [Confima] + CHR(231) + [] + CHR(227) + [o de Processamento]) = 6)
    
    If llRet
    	lcAntPath = Sys(5) + Sys(2003)
    	If Directory(go_4c_Sistema.DirImagens)
    		Set Default To &go_4c_Sistema.DirImagens.
    	EndIf
    
    	lcDir = GetDir([C:\], [Informe o Diret] + CHR(243) + [rio Onde As Imagens Ser] + CHR(227) + [o Gravadas], [Selec] + CHR(231) + [] + CHR(227) + [o de Diret] + CHR(243) + [rio])
    
    	Select crProdutos
    	Scan
    		lcPro = crProdutos.CPros
    		
    		lnQueryOk = SQLEXEC(gnConnHandle, [Select FigJpgs From SigCdPro Where CPros = '] + lcPro + ['], [LocalImg])
    		If (lnQueryOk < 1)
    			=MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    			Return .f.
    		EndIf
    
    		Select LocalImg
    		Go Top In LocalImg
    		If Not Eof([LocalImg]) And Not Empty(LocalImg.FigJpgs) And Not IsNull(LocalImg.FigJpgs)
    			lcArq = Alltrim(lcDir) + Strtran(Alltrim(lcPro), [ ], [_]) + [.Jpg]
    			lcFoto=Strconv(Strtran(Strtran(Strtran(LocalImg.FigJpgs,[data:image/png;base64,],[]),[data:image/jpeg;base64,],[]),[data:image/jpg;base64,],[]),14)
    			=StrToFile(lcFoto, lcArq)
    		EndIf
    		Use In LocalImg
    	EndScan
    EndIf
    
    =MessageBox([Processo Finalizado!!!], 0+64, [Imagens ] + Iif(llRet, [], [N] + CHR(227) + [o ]) + [Exportadas])
    * Fim *********************************************************************************
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.cmdCaracts.btnCaracts.Valid
    PROCEDURE Ev_Selecao_cmdCaracts_btnCaracts_Valid()
    lcQuery = [Select a.*, b.Descrs From SigPrCar a Inner Join SigCrRap b On a.Codigos = b.Codigos And a.CPros = '] + crProdutos.CPros + [']
    
    lnQueryOk = SQLEXEC(gnConnHandle, lcQuery, [crSigPrCar])
    If (lnQueryOk < 1)
    	=MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o - crSigPrCar')
    	Return .f.
    EndIf
    
    THIS.AbrirTelaLegada("SIGPRCAR", THIS)
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.cmdServ.btnServ.Valid
    PROCEDURE Ev_Selecao_cmdServ_btnServ_Valid()
    lcQuery = [select a.cpros, a.cods, b.descs from sigserpr a join sigprser b on a.cods = b.cods join sigcdpro c on a.cpros = c.cpros Where a.cpros = '] + crProdutos.CPros + [']
    
    lnQueryOk = SQLEXEC(gnConnHandle, lcQuery, [crSigSerPr])
    If (lnQueryOk < 1)
    	=MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o - crSigSerPr')
    	Return .f.
    EndIf
    
    THIS.AbrirTelaLegada("SIGSERPR", THIS)
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.cmdTam.btnTam.Valid
    PROCEDURE Ev_Selecao_cmdTam_btnTam_Valid()
    THIS.AbrirTelaLegada("SIGPRTAM", THIS, THIS.DataSessionId, 'CONSULTAR', crProdutos.CPros)
    * Fim *********************************************************************************
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.BtnCadastroAlterar.Click
    PROCEDURE Ev_Selecao_BtnCadastroAlterar_Click()
    If IsNull(THIS.poObjExt2)
    	THIS.AbrirTelaLegada("SIGCDPRO", crTSigPro.CPros)
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.grd_4c_Produtos.SetFocus()
    EndIf
    * Fim **************************************************************************************
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Selecao.cmdDes.btnDes.Valid
    PROCEDURE Ev_Selecao_cmdDes_btnDes_Valid()
    lcQuery = [select a.cpros, isnull(a.ObsInsp,'') as ObsInsp, isnull(b.ObsTars,'') as ObsTars from sigcdpro a left join sigprtar b on a.cpros = b.cpros Where a.cpros = '] + crProdutos.CPros + [']
    lnQueryOk = SQLEXEC(gnConnHandle, lcQuery, [csTmpPrTar])
    If (lnQueryOk < 1)
    	=MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o - csTmpPrTar')
    	Return .f.
    EndIf
    
    THIS.AbrirTelaLegada("SIGPRTAR", THIS)
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Fase.Cnt_Zoom.Ok.Click
    PROCEDURE Ev_Fase_Cnt_Zoom_Ok_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.cnt_4c_Zoom.Visible = .F.
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_GradFase.SetFocus
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Fase.GradFase.AfterRowColChange
    PROCEDURE Ev_Fase_GradFase_AfterRowColChange()
    LParameters nColIndex
    Local lcArquivo2
    
    lcArquivo2 = Sys(2023) + [\] + go_4c_Sistema.Sys2015Tmp + Sys(2015) + [.jpg]
    
    If Not IsEmpty(CsFase.FigProcs)
    	Clear Resources
    	Copy Memo CsFase.FigProcs To (lcArquivo2)
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.img_4c_FigJpg.Picture   = (lcArquivo2)
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.img_4c_FigJpg.Visible   = .T.
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.obj_4c_Bot_Zoom.Visible = .T.
    Else
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.obj_4c_Bot_Zoom.Visible = .F.
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.img_4c_FigJpg.Picture   = []
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.img_4c_FigJpg.Visible   = .F.
    EndIf
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.edt_4c_Get_Obs.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.img_4c_FigJpg.ZOrder
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_GradFase.Refresh()
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Fase.GradFase.Valid
    PROCEDURE Ev_Fase_GradFase_Valid()
    If !Eof()
       Skip
       Skip -1
    EndIf
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Fase.Get_Obs.LostFocus
    PROCEDURE Ev_Fase_Get_Obs_LostFocus()
    If !THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.edt_4c_Get_Obs.ReadOnly
    	lc_Obs = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.edt_4c_Get_Obs.Value
    	lcUpdate = [Update SigCdPrf Set Obs = ?lc_Obs Where Produtos = ']+csFase.Produtos+[' And Ordems = ]+Str(CsFase.Ordems,2)
    	If SQLEXEC(gnConnHandle, lcUpdate,'') < 1
    		MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	Else
    		lcDelete = [Delete from SigPrPrt Where Cpros = ']+csFase.Produtos+[' ]
    		If SQLEXEC(gnConnHandle, lcDelete,'') < 1
    			MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    			Return .F.
    		EndIf 
    		
    *!*			lcDelete = [Delete from SigPrWeb Where Cpros = ']+csFase.Produtos+[' ]
    *!*			If SQLEXEC(gnConnHandle, lcDelete,'') < 1
    *!*				MessageBox('Favor reinicializar o processo.',16,'Falha na Conexão')
    *!*				Return .F.
    *!*			EndIf 	
    	EndIf
    EndIf
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.edt_4c_Get_Obs.ReadOnly = .T.
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_GradFase.SetFocus
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Fase.AltObs.Click
    PROCEDURE Ev_Fase_AltObs_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.edt_4c_Get_Obs.ReadOnly = .F.
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.edt_4c_Get_Obs.SetFocus
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Fase.grd_consumo.AfterRowColChange
    PROCEDURE Ev_Fase_grd_consumo_AfterRowColChange()
    LParameters nColIndex
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.txt_4c_Get_dCompos.Refresh
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Fase.Bot_Zoom.Zoom.Click
    PROCEDURE Ev_Fase_Bot_Zoom_Zoom_Click()
    LParameters nColIndex
    Local lcArquivo9
    lcArquivo9 = Sys(2023) + [\] + go_4c_Sistema.Sys2015Tmp + Sys(2015) + [.jpg]
    If Not IsEmpty(CsFase.FigProcs)
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.cnt_4c_Zoom.Visible = .T.
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.cnt_4c_Zoom.ZOrder
    	Copy Memo CsFase.FigProcs to (lcArquivo9)
    	Clear Resources
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.cnt_4c_Zoom.img_4c_FigJpg.Picture = (lcArquivo9)
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.cnt_4c_Zoom.img_4c_FigJpg.Visible = .T.
    Else
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.cnt_4c_Zoom.img_4c_FigJpg.Picture = ""
        THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.cnt_4c_Zoom.img_4c_FigJpg.Visible = .F.
    EndIf
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.obj_4c_Bot_Zoom.Command1.Refresh()
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Fase.cmdgFigura.Click
    PROCEDURE Ev_Fase_cmdgFigura_Click()
    Local lnConfirma,lcFigura,lcDiretorio,lcArquivo,lcFigJpg,llJpg,lcArquivo1
    
    Select csFase
    If Eof() Or Bof()
    	Return 0
    EndIf
    
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_GradFase.SetFocus()
    
    If THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.cmg_4c_cmdgFigura.Enabled
    	lcAntPath = Sys(5) + Sys(2003)
    	If Directory(go_4c_Sistema.DirImagens)
    		Set Default To &go_4c_Sistema.DirImagens.
    	EndIf
    	
    	lcFigura = Alltrim(GetPict('Formato Jpeg:JPG;Formato Bitmap:BMP', 'Nome do Arquivo:', 'Selecionar'))
    
    	Set Default To &lcAntPath.
    
    	If Not Empty(lcFigura) And File(lcFigura)
    
    		If (MessageBox('Confirma a Transfer' + CHR(234) + 'ncia da Imagem ?', 4+32+256, '') <> 6)
    			Return .t.
    		EndIf
    
    		Wait Window 'Aguarde!!! Transferindo a Imagem...' NoWait
    
    		Replace FigProcs With FileToStr(lcFigura) IN csFase
    				
    		Wait Clear
    
    		lcArquivo = Sys(2023) + [\] + go_4c_Sistema.Sys2015Tmp + Sys(2015) + [.jpg]
    
    		With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4
    			Clear Resources
    			.img_4c_FigJpg.Picture = ''
    			.img_4c_FigJpg.Visible = .f.
    
    			* Figura no Campo Memo
    			If Not Empty(csFase.FigProcs) And Not IsNull(csFase.FigProcs)
    				If (StrToFile(csFase.FigProcs, lcArquivo) > 0)
    					.img_4c_FigJpg.Visible = .t.
    					.img_4c_FigJpg.Picture = (lcArquivo)
    				EndIf
    			EndIf
    		EndWith
    		lcFigProcs = csFase.FigProcs
    		If SQLEXEC(gnConnHandle, [Update SigCdPrf Set FigProcs = ?lcFigProcs Where Produtos = '] + csFase.Produtos + [' And Ordems = ] + Str(CsFase.Ordems, 2)) < 1
    			MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    			Return .f.
    		Else
    			lcDelete = [Delete from SigPrPrt Where Cpros = ']+csFase.Produtos+[' ]
    			If SQLEXEC(gnConnHandle, lcDelete,'') < 1
    				MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    				Return .f.
    			EndIf
    			
    			*-- Produto Web - Ecommerce
    *!*				lcDelete = [Delete from SigPrWeb Where Cpros = ']+csFase.Produtos+[' ]
    *!*				If SQLEXEC(gnConnHandle, lcDelete,'') < 1
    *!*					MessageBox('Favor reinicializar o processo.',16,'Falha na Conexão')
    *!*					Return .f.
    *!*				EndIf
    		EndIf
    
    		If (MessageBox('Deseja Excluir a Imagem Original ?', 4+32+256, '') = 6)
    			Delete File (lcFigura)
    		EndIf
    	EndIf
    
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_GradFase.SetFocus()
    EndIf
    * Fim *********************************************************************************
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.grd_historico.AfterRowColChange
    PROCEDURE Ev_Pag_Etiqueta_grd_historico_AfterRowColChange()
    LPARAMETERS nColIndex
    *!*	If( gcTpInstalas == [S] )
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getRefs.Refresh() 
    *!*	Endif
    
    THIS.atualizacot(CsEtiqueta.datas, 'pag_Etiqueta')	&& atualiza a lista de cotações na guia da etiqueta
    
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.grd_historico.Column1.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_grd_historico_Column1_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO cbars In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column1.ControlSource) 
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.grd_historico.Column2.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_grd_historico_Column2_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO qtds In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column2.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.grd_historico.Column3.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_grd_historico_Column3_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO pesos In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column3.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.grd_historico.Column4.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_grd_historico_Column4_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO localizas In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column4.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.grd_historico.Column5.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_grd_historico_Column5_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO codtams In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column5.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.grd_historico.Column6.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_grd_historico_Column6_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO codcors In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column6.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.grd_historico.Column7.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_grd_historico_Column7_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO datas In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column7.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.cntGrpOpe.getGrpOpe.GotFocus
    PROCEDURE Ev_Pag_Etiqueta_cntGrpOpe_getGrpOpe_GotFocus()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.cnt_4c_GrpOpe.txt_4c_getGrpOpe.Tag = Padr(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.cnt_4c_GrpOpe.txt_4c_getGrpOpe.Value, 20)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.cntGrpOpe.getGrpOpe.Valid
    PROCEDURE Ev_Pag_Etiqueta_cntGrpOpe_getGrpOpe_Valid()
    If Not Empty(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.cnt_4c_GrpOpe.txt_4c_getGrpOpe.Value)
    	If Not Seek(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.cnt_4c_GrpOpe.txt_4c_getGrpOpe.Value, 'crMGOpe', 'DgOpes')
    		xBrow = CreateObject('FormBuscaAuxiliar')
    		xBrow.DefinirCursor('crMGOpe', 'DgOpes', 'DgOpes', 'Grupos Operacionais')
    		xBrow.Show()
    	EndIf
    
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.cnt_4c_GrpOpe.txt_4c_getGrpOpe.Value = Iif(Lastkey()=27, [], crMGOpe.DgOpes)
    EndIf
    
    If (Padr(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.cnt_4c_GrpOpe.txt_4c_getGrpOpe.Tag, 20) <> Padr(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.cnt_4c_GrpOpe.txt_4c_getGrpOpe.Value, 20))
    	THIS.CarregaGrpOpe
    EndIf
    * Fim **************************************************************************************
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.Optiongroup1.Valid
    PROCEDURE Ev_Pag_Etiqueta_Optiongroup1_Valid()
    THIS.Refresh()
    THIS.LockScreen = .T.
    
    If Used('CrSigMvEst')
    	Select CrSigMvEst
    EndIf
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.opt_4c_Optiongroup1.Value = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.opt_4c_Optiongroup1.Value
    lGrdOk = THIS.mGrdEstoque()
    lGrdOk = IIf(Type('lGrdOk')='L',lGrdOk,.T.)
    If !lGrdOk Or !Used('CrSigMvEst') Or !Used('CrSigOpEtq1')
    	Return(.F.)
    EndIf
    
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque
    	.AfterRowColChange
    	.Refresh
    	.SetFocus
    EndWith
    THIS.LockScreen = .F.
    Return(.T.)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.getCor.Valid
    PROCEDURE Ev_Pag_Etiqueta_getCor_Valid()
    
    Local loBrowse, lcCodCor, loLista
    
    lcCodCor = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getCor.Value
    
    lnQueryOk = SQLEXEC(gnConnHandle, [Select a.cods,a.descs ]+;
    	   [From SigCdCor a ]+;
    	  [Where a.cods = ']+lcCodCor+[' ],'CrSigCdCor')
    If lnQueryOk < 1
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	Return(.T.)
    EndIf
    If !IsEmpty(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getCor.Value)
    	Select CrSigCdCor
    	If !Eof()
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getCor.Value = Evaluate('CrSigCdCor.cods')
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getCor.Refresh
    		Return(.T.)
    	EndIf
    	m.loLista = CreateObject('FormBuscaAuxiliar',gnConnHandle,'SigCdCor','CrCores','cods',THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getCor.Value,'Cor',.T.)
    	If !(m.loLista.this_lAchouRegistro)
    		m.loLista.mAddColuna('Cods', 'XXXX', 'Cor')
    		m.loLista.mAddColuna('Descs', '', 'Descri' + CHR(231) + '' + CHR(227) + 'o')
    		m.loLista.Show()
    	EndIf
    	llSelBusca = m.loLista.this_lSelecionou Or m.loLista.this_lAchouRegistro
    	m.loLista = NULL
    	If llSelBusca And Used('CrCores')
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getCor.Value = Evaluate('CrCores.cods')
    	Else
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getCor.Value = ''
    	EndIf
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getCor.Refresh
    EndIf
    lGradeOk = THIS.AcertaGradeEti()
    If !lGradeOk
    	Return(.T.)
    EndIf
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5
    	.ZOrder
    	.txt_4c_getTam.ZOrder
    EndWith	
    Return(.T.)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.getTam.Valid
    PROCEDURE Ev_Pag_Etiqueta_getTam_Valid()
    
    Local loLista
    
    If !Empty(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getTam.Value)
    	m.loLista = CreateObject('FormBuscaAuxiliar',gnConnHandle,'SigCdTam','CrTamanhos','Cods',THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getTam.Value,'Tam',.T.)
    	If !(m.loLista.this_lAchouRegistro)
    		m.loLista.mAddColuna('Cods', 'XXXX', 'Tam')
    		m.loLista.mAddColuna('Descs', '', 'Descri' + CHR(231) + '' + CHR(227) + 'o')
    		m.loLista.Show()
    	EndIf
    	llSelBusca = m.loLista.this_lSelecionou Or m.loLista.this_lAchouRegistro
    	m.loLista = NULL
    	If llSelBusca And Used('CrTamanhos')
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getTam.Value = Evaluate('CrTamanhos.Cods')
    	Else
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getTam.Value = ''
    	EndIf
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getTam.Refresh
    EndIf
    lGradeOk = THIS.AcertaGradeEti()
    If !lGradeOk
    	Return(.T.)
    EndIf
    Return(.T.)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.getLoc.Valid
    PROCEDURE Ev_Pag_Etiqueta_getLoc_Valid()
    
    Local loLista
    
    If !Empty(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getLoc.Value)
    	m.loLista = CreateObject('FormBuscaAuxiliar',gnConnHandle,'SigPrLcl','CrLocaliza','Codigos',THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getLoc.Value,'Locais',.T.)
    	If !(m.loLista.this_lAchouRegistro)
    		m.loLista.mAddColuna('Codigos', 'XXXXXXXXXX', 'C' + CHR(243) + 'digos')
    		m.loLista.mAddColuna('Descricaos', '', 'Descri' + CHR(231) + '' + CHR(227) + 'o')
    		m.loLista.Show()
    	EndIf
    	llSelBusca = m.loLista.this_lSelecionou Or m.loLista.this_lAchouRegistro
    	m.loLista = NULL
    	If llSelBusca And Used('CrLocaliza')
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getLoc.Value = Evaluate('CrLocaliza.codigos')
    	Else
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getLoc.Value = ''
    	EndIf
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getLoc.Refresh
    EndIf
    lGradeOk = THIS.AcertaGradeEti()
    If !lGradeOk
    	Return(.T.)
    EndIf
    Return(.T.)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.chkGrpOpe.Click
    PROCEDURE Ev_Pag_Etiqueta_chkGrpOpe_Click()
    Local loPag
    
    loPag = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5
    
    loPag.lbl_4c_Label1.Enabled 		= (THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_chkGrpOpe.Value = 0)
    loPag.lbl_4c_Label1.Visible 		= (THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_chkGrpOpe.Value = 0)
    loPag.grd_4c_grd_historico.Enabled = (THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_chkGrpOpe.Value = 0)
    loPag.grd_4c_grd_historico.Visible = (THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_chkGrpOpe.Value = 0)
    loPag.txt_4c_getTotEti.Enabled 	= (THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_chkGrpOpe.Value = 0)
    loPag.txt_4c_getTotEti.Visible 	= (THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_chkGrpOpe.Value = 0)
    
    loPag.cnt_4c_GrpOpe.Visible 	= (THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_chkGrpOpe.Value = 1)
    loPag.cnt_4c_GrpOpe.Enabled 	= (THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_chkGrpOpe.Value = 1)
    loPag.cnt_4c_GrpOpe.ZOrder(0)
    
    THIS.CarregaGrpOpe
    
    If (THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_chkGrpOpe.Value = 0)
    	loPag.cnt_4c_GrpOpe.txt_4c_getTotGrpOpe.Value = 0.00
    	loPag.cnt_4c_GrpOpe.txt_4c_getGrpOpe.Value    = []
    Else
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.cnt_4c_GrpOpe.txt_4c_getGrpOpe.SetFocus
    EndIf
    * Fim **************************************************************************************
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.Grd_Estoque.AfterRowColChange
    PROCEDURE Ev_Pag_Etiqueta_Grd_Estoque_AfterRowColChange()
    LParameters nColIndex
    
    lcQuery = [Select Locals ] + ;
    		    [From SigCdMin ] + ;
    		   [Where CPros = '] 	+ Padr(crTSigPro.CPros,     14) + [' And ] + ;
    		   		 [Emps = '] 	+ Padr(crSigMvEtr.Emps,    03) + [' And ] + ;
    		   		 [CodCores = '] + Padr(crSigMvEtr.CodCors, 04) + [' And ] + ;
    		   		 [CodTams = '] 	+ Padr(crSigMvEtr.CodTams, 04) + [' And ] + ;
    		   		 [Grupos = '] 	+ Padr(crSigMvEtr.Grupos,  10) + [' And ] + ;
    		   		 [Contas = '] 	+ Padr(crSigMvEtr.Estos,   10) + [']
    
    If (SQLEXEC(gnConnHandle, lcQuery, [LocalPrEmp]) < 1)
    	=MessageBox([Favor Reinicializar o Processo!!!], 16, [Falha na Conex] + CHR(227) + [o (LocalPrEmp)])
    	Return .f.
    EndIf
    Select LocalPrEmp
    Go Top In LocalPrEmp
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getLocal.Value = Iif(Eof([LocalPrEmp]), [], LocalPrEmp.Locals)
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getLocal.Refresh 
    
    lGradeOk = THIS.AcertaGradeEti()
    If !lGradeOk
    	Return(.F.)
    EndIf
    THIS.Refresh
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.Grd_Estoque.Column1.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_Grd_Estoque_Column1_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column1.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.Grd_Estoque.Column2.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_Grd_Estoque_Column2_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column2.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.Grd_Estoque.Column3.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_Grd_Estoque_Column3_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column3.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.Grd_Estoque.Column4.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_Grd_Estoque_Column4_Header1_Click()
    If ! At('DOWN', Upper(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.Header1.Picture)) = 0
    	THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.ControlSource) 
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.Header1.Picture = [\VBMP\UP.JPG]
    Else
    	THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.ControlSource, .T.) 
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.Header1.Picture = [\VBMP\DOWN.JPG]
    Endif
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.Grd_Estoque.Column5.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_Grd_Estoque_Column5_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column5.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.Grd_Estoque.Column6.Header1.Click
    PROCEDURE Ev_Pag_Etiqueta_Grd_Estoque_Column6_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column6.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.Fwcheckbox1.Click
    PROCEDURE Ev_Pag_Etiqueta_Fwcheckbox1_Click()
    If Empty(crProdutos.CPros) Or Empty(crSigMvEtr.Emps) Or Empty(crSigMvEtr.Grupos) Or Empty(crSigMvEtr.Estos)
    	=MessageBox('Nenhum estoque foi selecionado na grade.', 64, 'Aviso')
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column1.SetFocus()
    Else
    	If Empty(crSigMvEtr.QtdEmpHs)
    		=MessageBox('O estoque selecionado n' + CHR(227) + 'o possui empenho.',64, 'Aviso')
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column1.SetFocus()
    	Else
    		
    		Select crEmpenhado
    		Select distinct * from crEmpenhado Into Cursor csEmpenho ReadWrite
    		Select csEmpenho
    		Locate For .F.
    		If Reccount([csEmpenho])>0
    			Zap In crEmpenhado
    			Select * from csEmpenho Into Cursor crEmpenhado ReadWrite
    		EndIf 
    	
    		THIS.AbrirTelaLegada("SIGOPEMP", THIS, THIS.datasessionid)
    	EndIf
    EndIf
    * Fim **************************************************************************************
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_Etiqueta.Bot_Cotações.Click
    PROCEDURE Ev_Pag_Etiqueta_Bot_Cotacoes_Click()
    If THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_Bot_Cotacoes.Value 
    	THIS.atualizacot(CsEtiqueta.datas, 'pag_Etiqueta')	&& atualiza a lista de cotações na guia da etiqueta
    Endif
    
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.cnt_4c_grdCot.Visible = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_Bot_Cotacoes.Value
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.cnt_4c_grdCot.Refresh
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Composicao.grdCompo.AfterRowColChange
    PROCEDURE Ev_Composicao_grdCompo_AfterRowColChange()
    Lparameters nColIndex
    
    THIS.CursorQueryLeg([SigCdGrp], [LocalGru], [CGrus], crSigPrCpo.CGrus, [DGrus])
    If Not Used([LocalGru])
    	=MessageBox([Favor Reinicializar o Processo!!!], 16, [Falha na Conex] + CHR(227) + [o (grdCompo - CursorQuery - LocalGru)])
    	Return 0
    EndIf
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.txt_4c_getDGruCompos.Value = LocalGru.DGrus
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.txt_4c_getDGruCompos.Refresh
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.txt_4c_Get_Desc.Refresh
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Composicao.grdCompo.Column1.Text1.GotFocus
    PROCEDURE Ev_Composicao_grdCompo_Column1_Text1_GotFocus()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.grd_4c_grdCompo.Column1.Text1.Tag = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.grd_4c_grdCompo.Column1.Text1.Value
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.Grd_Estoque.AfterRowColChange
    PROCEDURE Ev_Pag_CodPai_Grd_Estoque_AfterRowColChange()
    LParameters nColIndex
    lGradeOk =.T.
    lGradeOk = THIS.AcertaGradeEtiCodPai()
    If !lGradeOk
    	Return(.F.)
    EndIf
    THIS.Refresh
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.Grd_Estoque.Column1.Header1.Click
    PROCEDURE Ev_Pag_CodPai_Grd_Estoque_Column1_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column1.ControlSource)  
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.Grd_Estoque.Column2.Header1.Click
    PROCEDURE Ev_Pag_CodPai_Grd_Estoque_Column2_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column2.ControlSource)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.Grd_Estoque.Column3.Header1.Click
    PROCEDURE Ev_Pag_CodPai_Grd_Estoque_Column3_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column3.ControlSource)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.Grd_Estoque.Column4.Header1.Click
    PROCEDURE Ev_Pag_CodPai_Grd_Estoque_Column4_Header1_Click()
    If ! At('DOWN', Upper(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column4.Header1.Picture)) = 0
    	THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column4.ControlSource) 
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column4.Header1.Picture = [\VBMP\UP.JPG]
    Else
    	THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column4.ControlSource, .T.) 
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column4.Header1.Picture = [\VBMP\DOWN.JPG]
    EndIf
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.Grd_Estoque.Column5.Header1.Click
    PROCEDURE Ev_Pag_CodPai_Grd_Estoque_Column5_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column5.ControlSource)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.Grd_Estoque.Column6.Header1.Click
    PROCEDURE Ev_Pag_CodPai_Grd_Estoque_Column6_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column6.ControlSource)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.Grd_Estoque.Column11.Header1.Click
    PROCEDURE Ev_Pag_CodPai_Grd_Estoque_Column11_Header1_Click()
    THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column4.Header1.Picture = []
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column11.ControlSource)  
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.grd_historico.AfterRowColChange
    PROCEDURE Ev_Pag_CodPai_grd_historico_AfterRowColChange()
    LPARAMETERS nColIndex
    *!*	If( gcTpInstalas == [S] )
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getRefs.Refresh() 
    *!*	Endif
    
    THIS.atualizacot(CsEtiqueta.datas, 'pag_Etiqueta')	&& atualiza a lista de cotações na guia da etiqueta
    
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.grd_historico.Column1.Header1.Click
    PROCEDURE Ev_Pag_CodPai_grd_historico_Column1_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO cbars In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column1.ControlSource) 
    
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.grd_historico.Column2.Header1.Click
    PROCEDURE Ev_Pag_CodPai_grd_historico_Column2_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO qtds In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column2.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.grd_historico.Column3.Header1.Click
    PROCEDURE Ev_Pag_CodPai_grd_historico_Column3_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO pesos In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column3.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.grd_historico.Column4.Header1.Click
    PROCEDURE Ev_Pag_CodPai_grd_historico_Column4_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO localizas In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column4.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.grd_historico.Column5.Header1.Click
    PROCEDURE Ev_Pag_CodPai_grd_historico_Column5_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO codtams In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column5.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.grd_historico.Column6.Header1.Click
    PROCEDURE Ev_Pag_CodPai_grd_historico_Column6_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO codcors In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column6.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.grd_historico.Column7.Header1.Click
    PROCEDURE Ev_Pag_CodPai_grd_historico_Column7_Header1_Click()
    *** Mena 12/07/2013 - seta ordernacao por esta coluna ***
    *!*	SET ORDER TO datas In ('csEtiqueta')
    *!*	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Refresh
    THIS.AcertaOrdemGrade(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico,THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column7.ControlSource) 
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.Optiongroup1.Valid
    PROCEDURE Ev_Pag_CodPai_Optiongroup1_Valid()
    If Used ('CrMvEst')
    	Select CrMvEst
    EndIf
    lGrdOk = THIS.mgrdcodpai()
    lGrdOk = IIf(Type('lGrdOk')='L',lGrdOk,.T.)
    If !lGrdOk Or !Used('CrMvEst') Or !Used('CrOpEtq1')
    	Return(.F.)
    EndIf
    Go Top
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque
    	.AfterRowColChange
    	.Refresh
    	.SetFocus
    EndWith
    
    *** mena - 14/11/2017 - incluida a checagem de estoques invisiveis sem checar empresa ***
    IF !fChecaAcesso('SIGOPCGP', 'ESTOQUEINV' )
    	Select CrMvEst
    	Go Top
    	Scan
    		Select crEstInv
    		Locate For iclis = CrMvEst.estos
    		If Found()
    			Select CrMvEst
    			Delete
    		Else
    			Select CrMvEst
    		Endif
    	Endscan
    	Endif
    	********************************************************
    
    Return(.T.)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.getCor.Valid
    PROCEDURE Ev_Pag_CodPai_getCor_Valid()
    Local loBrowse, lcCodCor, loLista
    lcCodCor = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getCor.Value
    If SQLEXEC(gnConnHandle, [Select a.cods,a.descs From SigCdCor a Where a.cods = ']+lcCodCor+[' ],'CrSigCdCor') < 1
    	MessageBox('Favor reinicializar o processo.',16,'Falha na Conex' + CHR(227) + 'o')
    	Return(.T.)
    EndIf
    If !IsEmpty(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getCor.Value)
    	Select CrSigCdCor
    	If !Eof()
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getCor.Value = Evaluate('CrSigCdCor.cods')
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getCor.Refresh
    		Return(.T.)
    	EndIf
    	m.loLista = CreateObject('FormBuscaAuxiliar',gnConnHandle,'SigCdCor','CrCores','cods',THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getCor.Value,'Cor',.T.)
    	If !(m.loLista.this_lAchouRegistro)
    		m.loLista.mAddColuna('Cods', 'XXXX', 'Cor')
    		m.loLista.mAddColuna('Descs', '', 'Descri' + CHR(231) + '' + CHR(227) + 'o')
    		m.loLista.Show()
    	EndIf
    	llSelBusca = m.loLista.this_lSelecionou Or m.loLista.this_lAchouRegistro
    	m.loLista = NULL
    	If llSelBusca And Used('CrCores')
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getCor.Value = Evaluate('CrCores.cods')
    	Else
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getCor.Value = ''
    	EndIf
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getCor.Refresh
    EndIf
    lGradeOk = THIS.AcertaGradeEtiCodPai()
    If !lGradeOk
    	Return(.T.)
    EndIf
    With THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7
    	.ZOrder
    	.txt_4c_getTam.ZOrder
    EndWith	
    Return(.T.)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.getTam.Valid
    PROCEDURE Ev_Pag_CodPai_getTam_Valid()
    
    Local loLista
    
    If !Empty(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getTam.Value)
    	m.loLista = CreateObject('FormBuscaAuxiliar',gnConnHandle,'SigCdTam','CrTamanhos','Cods',THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getTam.Value,'Tam',.T.)
    	If !(m.loLista.this_lAchouRegistro)
    		m.loLista.mAddColuna('Cods', 'XXXX', 'Tam')
    		m.loLista.mAddColuna('Descs', '', 'Descri' + CHR(231) + '' + CHR(227) + 'o')
    		m.loLista.Show()
    	EndIf
    	llSelBusca = m.loLista.this_lSelecionou Or m.loLista.this_lAchouRegistro
    	m.loLista = NULL
    	If llSelBusca And Used('CrTamanhos')
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getTam.Value = Evaluate('CrTamanhos.Cods')
    	Else
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getTam.Value = ''
    	EndIf
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getTam.Refresh
    EndIf
    lGradeOk = THIS.AcertaGradeEtiCodPai()
    If !lGradeOk
    	Return(.T.)
    EndIf
    Return(.T.)
    ENDPROC

    *-- legado: SIGOPCGP.fld_principal.Pag_Resultado.Result.Pag_CodPai.getLoc.Valid
    PROCEDURE Ev_Pag_CodPai_getLoc_Valid()
    
    Local loLista
    
    If !Empty(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getLoc.Value)
    	m.loLista = CreateObject('FormBuscaAuxiliar',gnConnHandle,'SigPrLcl','CrLocaliza','Codigos',THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getLoc.Value,'Locais',.T.)
    	If !(m.loLista.this_lAchouRegistro)
    		m.loLista.mAddColuna('Codigos', 'XXXXXXXXXX', 'C' + CHR(243) + 'digos')
    		m.loLista.mAddColuna('Descricaos', '', 'Descri' + CHR(231) + '' + CHR(227) + 'o')
    		m.loLista.Show()
    	EndIf
    	llSelBusca = m.loLista.this_lSelecionou Or m.loLista.this_lAchouRegistro
    	m.loLista = NULL
    	If llSelBusca And Used('CrLocaliza')
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getLoc.Value = Evaluate('CrLocaliza.codigos')
    	Else
    		THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getLoc.Value = ''
    	EndIf
    	THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getLoc.Refresh
    EndIf
    lGradeOk = THIS.AcertaGradeEtiCodPai()
    If !lGradeOk
    	Return(.T.)
    EndIf
    Return(.T.)
    ENDPROC

    *-- liga os eventos dos controles das abas de resultado (transcritos do legado)
    PROTECTED PROCEDURE LigarEventosResultado()
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1.grd_4c_grd_custo, "AfterRowColChange", "Ev_Custo_grd_custo_AfterRowColChange")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page1.cnt_4c_Valor.cmd_4c_altpreco, "Click", "Ev_Custo_cntValor_altpreco_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.opt_4c_Optiongroup1, "InteractiveChange", "Ev_Estoque_Optiongroup1_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico, "AfterRowColChange", "Ev_Estoque_grd_historico_AfterRowColChange")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico.Column1.Header1, "Click", "Ev_Estoque_grd_historico_col_data_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_grd_historico.Column7.Header1, "Click", "Ev_Estoque_grd_historico_col_cdbarras_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque, "AfterRowColChange", "Ev_Estoque_Grd_Estoque_AfterRowColChange")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column1.Header1, "Click", "Ev_Estoque_Grd_Estoque_Column1_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column2.Header1, "Click", "Ev_Estoque_Grd_Estoque_Column2_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column3.Header1, "Click", "Ev_Estoque_Grd_Estoque_Column3_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column4.Header1, "Click", "Ev_Estoque_Grd_Estoque_Column4_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column5.Header1, "Click", "Ev_Estoque_Grd_Estoque_Column5_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.grd_4c_Grd_Estoque.Column6.Header1, "Click", "Ev_Estoque_Grd_Estoque_Column6_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.cmg_4c_cmdOperacao.Command1, "Click", "Ev_Estoque_cmdOperacao_btnOperacao_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.cnt_4c_Periodo_Historico.txt_4c_Get_Histf, "LostFocus", "Ev_Estoque_Periodo_Historico_Get_Histf_LostFocus")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.cmg_4c_cmdPendentes.Command1, "Click", "Ev_Estoque_cmdPendentes_btnPendentes_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page2.chk_4c_Bot_Cotacoes, "Click", "Ev_Estoque_Bot_Cotacoes_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cnt_4c_Preco.cmd_4c_cmd_sair, "Click", "Ev_Selecao_Cnt_Preco_cmd_sair_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command2, "Click", "Ev_Selecao_Command2_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.img_4c_FigJpg, "DblClick", "Ev_Selecao_FigJpg_DblClick")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Command1, "Click", "Ev_Selecao_Command1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.obj_4c_Optiongroup1.Option1, "Click", "Ev_Selecao_Optiongroup1_Option1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.obj_4c_Optiongroup1.Option2, "Click", "Ev_Selecao_Optiongroup1_Option2_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.obj_4c_Optiongroup1.Option3, "Click", "Ev_Selecao_Optiongroup1_Option3_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmg_4c_Bot_Fornecedor.Command1, "Click", "Ev_Selecao_Bot_Fornecedor_Bot_Fornecedor_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_btnProduto, "Click", "Ev_Selecao_btnProduto_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_btnCaracters, "Click", "Ev_Selecao_btnCaracters_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Bnt_Preco, "Click", "Ev_Selecao_Bnt_Preco_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Imagem, "Click", "Ev_Selecao_Imagem_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_Listar, "Click", "Ev_Selecao_Listar_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_btnMinimo, "Click", "Ev_Selecao_btnMinimo_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_btnExportaJpg, "Click", "Ev_Selecao_btnExportaJpg_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmg_4c_cmdCaracts.Command1, "Click", "Ev_Selecao_cmdCaracts_btnCaracts_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmg_4c_cmdServ.Command1, "Click", "Ev_Selecao_cmdServ_btnServ_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmg_4c_cmdTam.Command1, "Click", "Ev_Selecao_cmdTam_btnTam_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmd_4c_BtnCadastroAlterar, "Click", "Ev_Selecao_BtnCadastroAlterar_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page3.cmg_4c_cmdDes.Command1, "Click", "Ev_Selecao_cmdDes_btnDes_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.cnt_4c_Zoom.cmd_4c_Ok, "Click", "Ev_Fase_Cnt_Zoom_Ok_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_GradFase, "AfterRowColChange", "Ev_Fase_GradFase_AfterRowColChange")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_GradFase, "Valid", "Ev_Fase_GradFase_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.edt_4c_Get_Obs, "LostFocus", "Ev_Fase_Get_Obs_LostFocus")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.cmd_4c_AltObs, "Click", "Ev_Fase_AltObs_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.grd_4c_grd_consumo, "AfterRowColChange", "Ev_Fase_grd_consumo_AfterRowColChange")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.obj_4c_Bot_Zoom.Command1, "Click", "Ev_Fase_Bot_Zoom_Zoom_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page4.cmg_4c_cmdgFigura, "Click", "Ev_Fase_cmdgFigura_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico, "AfterRowColChange", "Ev_Pag_Etiqueta_grd_historico_AfterRowColChange")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column1.Header1, "Click", "Ev_Pag_Etiqueta_grd_historico_Column1_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column2.Header1, "Click", "Ev_Pag_Etiqueta_grd_historico_Column2_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column3.Header1, "Click", "Ev_Pag_Etiqueta_grd_historico_Column3_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column4.Header1, "Click", "Ev_Pag_Etiqueta_grd_historico_Column4_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column5.Header1, "Click", "Ev_Pag_Etiqueta_grd_historico_Column5_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column6.Header1, "Click", "Ev_Pag_Etiqueta_grd_historico_Column6_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_grd_historico.Column7.Header1, "Click", "Ev_Pag_Etiqueta_grd_historico_Column7_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.cnt_4c_GrpOpe.txt_4c_getGrpOpe, "GotFocus", "Ev_Pag_Etiqueta_cntGrpOpe_getGrpOpe_GotFocus")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.cnt_4c_GrpOpe.txt_4c_getGrpOpe, "LostFocus", "Ev_Pag_Etiqueta_cntGrpOpe_getGrpOpe_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.opt_4c_Optiongroup1, "InteractiveChange", "Ev_Pag_Etiqueta_Optiongroup1_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getCor, "LostFocus", "Ev_Pag_Etiqueta_getCor_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getTam, "LostFocus", "Ev_Pag_Etiqueta_getTam_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.txt_4c_getLoc, "LostFocus", "Ev_Pag_Etiqueta_getLoc_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_chkGrpOpe, "Click", "Ev_Pag_Etiqueta_chkGrpOpe_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque, "AfterRowColChange", "Ev_Pag_Etiqueta_Grd_Estoque_AfterRowColChange")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column1.Header1, "Click", "Ev_Pag_Etiqueta_Grd_Estoque_Column1_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column2.Header1, "Click", "Ev_Pag_Etiqueta_Grd_Estoque_Column2_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column3.Header1, "Click", "Ev_Pag_Etiqueta_Grd_Estoque_Column3_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column4.Header1, "Click", "Ev_Pag_Etiqueta_Grd_Estoque_Column4_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column5.Header1, "Click", "Ev_Pag_Etiqueta_Grd_Estoque_Column5_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.grd_4c_Grd_Estoque.Column6.Header1, "Click", "Ev_Pag_Etiqueta_Grd_Estoque_Column6_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_Fwcheckbox1, "Click", "Ev_Pag_Etiqueta_Fwcheckbox1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page5.chk_4c_Bot_Cotacoes, "Click", "Ev_Pag_Etiqueta_Bot_Cotacoes_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.grd_4c_grdCompo, "AfterRowColChange", "Ev_Composicao_grdCompo_AfterRowColChange")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page6.grd_4c_grdCompo.Column1.Text1, "GotFocus", "Ev_Composicao_grdCompo_Column1_Text1_GotFocus")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque, "AfterRowColChange", "Ev_Pag_CodPai_Grd_Estoque_AfterRowColChange")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column1.Header1, "Click", "Ev_Pag_CodPai_Grd_Estoque_Column1_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column2.Header1, "Click", "Ev_Pag_CodPai_Grd_Estoque_Column2_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column3.Header1, "Click", "Ev_Pag_CodPai_Grd_Estoque_Column3_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column4.Header1, "Click", "Ev_Pag_CodPai_Grd_Estoque_Column4_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column5.Header1, "Click", "Ev_Pag_CodPai_Grd_Estoque_Column5_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column6.Header1, "Click", "Ev_Pag_CodPai_Grd_Estoque_Column6_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_Grd_Estoque.Column11.Header1, "Click", "Ev_Pag_CodPai_Grd_Estoque_Column11_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico, "AfterRowColChange", "Ev_Pag_CodPai_grd_historico_AfterRowColChange")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column1.Header1, "Click", "Ev_Pag_CodPai_grd_historico_Column1_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column2.Header1, "Click", "Ev_Pag_CodPai_grd_historico_Column2_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column3.Header1, "Click", "Ev_Pag_CodPai_grd_historico_Column3_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column4.Header1, "Click", "Ev_Pag_CodPai_grd_historico_Column4_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column5.Header1, "Click", "Ev_Pag_CodPai_grd_historico_Column5_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column6.Header1, "Click", "Ev_Pag_CodPai_grd_historico_Column6_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.grd_4c_grd_historico.Column7.Header1, "Click", "Ev_Pag_CodPai_grd_historico_Column7_Header1_Click")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.opt_4c_Optiongroup1, "InteractiveChange", "Ev_Pag_CodPai_Optiongroup1_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getCor, "LostFocus", "Ev_Pag_CodPai_getCor_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getTam, "LostFocus", "Ev_Pag_CodPai_getTam_Valid")
        THIS.LigarEvento(THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado.Page7.txt_4c_getLoc, "LostFocus", "Ev_Pag_CodPai_getLoc_Valid")
    ENDPROC

    *===========================================================================
    * PrepararAbasResultado - Load + trechos do Init legado que as abas de
    * resultado usam (cursores de trabalho, parametros, operacoes, acessos,
    * cores das grades). Chamado no InicializarForm, depois dos controles.
    *===========================================================================
    PROTECTED PROCEDURE PrepararAbasResultado()
        LOCAL loc_oRes, loc_cSql, loc_lOk, llAltPreco, llcusto, llEstoque, llRelPecas, llListar, llrcusto
        LOCAL llValor, llVCusto, llVValor, llProducao, llEtiquetas, llAltObs, llAcRefForec, llAcO
        PRIVATE pcdope, pcdope2
        loc_lOk  = .T.
        loc_oRes = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado

        THIS.CriarCursoresLegado()

        IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
            RETURN .T.
        ENDIF

        *-- parametros e operacoes (Init: AddCursor/Requery do poDataMgr1)
        SQLEXEC(gnConnHandle, "SELECT a.cemps, a.razas FROM SigCdEmp a WHERE a.cemps = " + EscaparSQL(go_4c_Sistema.cCodEmpresa), "CrSigCdEmp")
        SQLEXEC(gnConnHandle, "SELECT * FROM SigCdPac", "CrSigCdPac")
        SQLEXEC(gnConnHandle, "SELECT lPrecos FROM SigCdLpc WHERE emps = " + EscaparSQL(go_4c_Sistema.cCodEmpresa), "CrSigCdLpc")
        IF !USED("crSigCdPam")
            SQLEXEC(gnConnHandle, "SELECT * FROM SigCdPam", "crSigCdPam")
        ENDIF
        pcdope  = IIF(USED("crSigCdPam") AND TYPE("crSigCdPam.transfres") = "C", crSigCdPam.transfres, "")
        pcdope2 = IIF(USED("CrSigCdPac") AND TYPE("CrSigCdPac.MovEmpEco") = "C", CrSigCdPac.MovEmpEco, "")
        SQLEXEC(gnConnHandle, "SELECT a.dopes, a.ndopes, a.estoqs FROM SigCdOpe a WHERE a.dopes = ?pcdope OR a.dopes = ?pcdope2", "CrSigCdOpe")
        SQLEXEC(gnConnHandle, "SELECT * FROM SigCdPrf WHERE 0 = 1", "CrSigCdPrf")
        SQLEXEC(gnConnHandle, "SELECT iclis FROM SigCdCli a, SigCdGcr b WHERE b.invisivel = 1 AND a.grupos = b.codigos AND a.invisivel = 1", "crEstInv")
        SQLEXEC(gnConnHandle, "SELECT TpInstalas FROM SigCdPam", "csTmpParam")

        loc_cSql = "SELECT a.*, b.Padraos FROM SigOpTdz a, SigOpTde b WHERE a.Codigos = b.CodTabDs AND b.Emps = " + EscaparSQL(go_4c_Sistema.cCodEmpresa)
        IF SQLEXEC(gnConnHandle, loc_cSql, "CsSigOpTdz") > 0 AND RECCOUNT("CsSigOpTdz") = 0
            SQLEXEC(gnConnHandle, "SELECT a.*, 0 AS Padraos FROM SigOpTdz a", "CsSigOpTdz")
        ENDIF
        IF USED("CsSigOpTdz")
            SELECT CsSigOpTdz
            INDEX ON Codigos TAG Codigos
        ENDIF
        IF SQLEXEC(gnConnHandle, "SELECT * FROM SigCdCrg", "CrSigCdCrg") > 0
            SELECT CrSigCdCrg
            INDEX ON CCargs TAG CCargs
        ENDIF
        IF SQLEXEC(gnConnHandle, "SELECT a.Tipos, a.Custos, b.CGrus FROM SigCdTpc a, SigCdCom b WHERE a.Tipos = b.Tipos", "crSigCdCom") > 0
            SELECT crSigCdCom
            INDEX ON Tipos + CGrus TAG Tipos
        ENDIF
        IF SQLEXEC(gnConnHandle, "SELECT Tipos FROM SigCdTpc WHERE Custos = 2", "crSigCdTpc") > 0
            SELECT crSigCdTpc
            INDEX ON Tipos TAG Tipos
        ENDIF
        IF SQLEXEC(gnConnHandle, "SELECT a.Cods, a.Descs FROM SigCdCls a", "crSigCdCls") > 0
            SELECT crSigCdCls
            INDEX ON Cods TAG Cods
        ENDIF
        IF SQLEXEC(gnConnHandle, "SELECT COUNT(1) AS Qt FROM SigCdUni WHERE cEstos = '3'", "CstmpUni") > 0
            THIS.HabilitaPeso = (NVL(CstmpUni.Qt, 0) > 0)
        ENDIF

        *-- grupos operacionais (filtro de etiquetas por grupo)
        IF fChecaAcesso("SIGOPCGP", "GRPOPE")
            IF THIS.CursorQueryLeg("SigCdGpe", "LocalGope", .F., .F., "DgOpes, NGopes") > 0
                SELECT LocalGope
                SCAN
                    IF fChecaAcesso("GE" + PADL(LocalGope.NGopes, 8, "0"))
                        INSERT INTO crMGOpe (DgOpes) VALUES (LocalGope.DgOpes)
                    ENDIF
                ENDSCAN
            ENDIF
        ELSE
            loc_oRes.Page5.chk_4c_chkGrpOpe.Visible = .F.
            loc_oRes.Page5.chk_4c_chkGrpOpe.Enabled = .F.
        ENDIF

        *-- periodo do historico de estoque
        IF USED("CrSigCdPac") AND NVL(CrSigCdPac.ddCongps, 0) > 0
            loc_oRes.Page2.cnt_4c_Periodo_Historico.Visible = .T.
            loc_oRes.Page2.cnt_4c_Periodo_Historico.txt_4c_Get_HistI.Value = DATE() - CrSigCdPac.ddCongps
            loc_oRes.Page2.cnt_4c_Periodo_Historico.txt_4c_Get_HistF.Value = DATE()
        ENDIF

        *-- acessos (Init legado)
        llAltPreco   = fChecaAcesso("SIGOPCGP", "ALTPRECO") AND fChecaAcesso("SigCdPro", "ALTERAR")
        llcusto      = fChecaAcesso("SIGOPCGP", "COMPLETO") OR fChecaAcesso("SIGOPCGP", "CUSTO") OR fChecaAcesso("SIGOPCGP", "FCUSTO")
        llEstoque    = fChecaAcesso("SIGOPCGP", "COMPLETO") OR fChecaAcesso("SIGOPCGP", "ESTOQUE")
        llRelPecas   = fChecaAcesso("SIGOPCGP", "RELPECAS")
        llListar     = fChecaAcesso("SIGOPCGP", "LISTAR")
        llrcusto     = fChecaAcesso("SIGOPCGP", "COMPLETO") OR fChecaAcesso("SIGOPCGP", "CUSTO") OR fChecaAcesso("SIGOPCGP", "RCUSTO")
        llValor      = fChecaAcesso("SIGOPCGP", "VALOR")
        llVCusto     = fChecaAcesso("SIGOPCGP", "VCUSTO")
        llVValor     = fChecaAcesso("SIGOPCGP", "VVALOR")
        llProducao   = fChecaAcesso("SIGOPCGP", "COMPLETO") OR fChecaAcesso("SIGOPCGP", "PRODUCAO")
        llEtiquetas  = IIF(llEstoque, .T., fChecaAcesso("SIGOPCGP", "ETIQUETAS"))
        llAltObs     = fChecaAcesso("SIGOPCGP", "ALTOBS")
        llAcRefForec = fChecaAcesso("SIGOPCGP", "REFFORNEC")
        THIS.llUser  = fChecaAcesso("SIGOPCGP", "IMAGEM")
        *-- o BO so traz a.FigJpgs para usuario com acesso IMAGEM (legado: Iif(ThisForm.llUser,...))
        THIS.this_oBusinessObject.this_lUsuario = THIS.llUser
        THIS.Habvalor = llVCusto

        loc_oRes.Page1.cnt_4c_Valor.cmd_4c_altpreco.Visible = llAltPreco
        loc_oRes.Page1.cnt_4c_Valor.cmd_4c_altpreco.Enabled = llAltPreco
        IF !llrcusto
            loc_oRes.Page1.Enabled = .F.
            loc_oRes.Page1.Caption = ""
        ENDIF
        IF !llEstoque
            loc_oRes.Page2.Enabled = .F.
            loc_oRes.Page2.Caption = ""
            IF !llEtiquetas
                loc_oRes.Page5.Enabled = .F.
                loc_oRes.Page5.Caption = ""
            ENDIF
        ENDIF
        WITH loc_oRes.Page3
            .cmd_4c_Imagem.Enabled = llRelPecas
            .cmd_4c_Imagem.Visible = llRelPecas
            .cmd_4c_Listar.Enabled = llListar
            .cmd_4c_Listar.Visible = llListar
            .cmg_4c_Bot_Fornecedor.Visible = llcusto
            .cmd_4c_btnProduto.Visible = fChecaAcesso("SigCdPro")
        ENDWITH
        loc_oRes.Page1.cnt_4c_Custo2.Visible = llVCusto
        loc_oRes.Page1.cnt_4c_Custo.Visible  = llVCusto
        loc_oRes.Page1.cnt_4c_Valor.Visible  = llVValor
        loc_oRes.Page4.cmd_4c_AltObs.Enabled     = llAltObs
        loc_oRes.Page4.cmg_4c_cmdgFigura.Enabled = llAltObs
        loc_oRes.Page4.Enabled = llProducao AND USED("crSigCdPam") AND NVL(crSigCdPam.gesind, 0) = 1
        loc_oRes.Page6.Enabled = fChecaAcesso("SigCdPro", "COMPOSICAO")
        IF !loc_oRes.Page6.Enabled
            loc_oRes.Page1.Caption = "Composi" + CHR(231) + CHR(227) + "o"
            loc_oRes.Page6.Caption = ""
        ENDIF

        *-- grade de precos (Cnt_Preco) sobre o cursor LpItem
        WITH loc_oRes.Page3.cnt_4c_Preco.grd_4c_Grd_Preco
            .ColumnCount = 5
            .RecordSource = "LpItem"
            .Column1.ControlSource = "LpItem.lprecos"
            .Column2.ControlSource = "LpItem.tabds"
            .Column3.ControlSource = "LpItem.units"
            .Column4.ControlSource = "LpItem.moedas"
            .Column5.ControlSource = "LpItem.Parcelas"
            .SetAll("ReadOnly", .T., "Column")
        ENDWITH

        *-- cores das grades (Init legado)
        loc_oRes.Page5.grd_4c_grd_historico.SetAll("DynamicForeColor", ;
            "IIF(csetiqueta.cps1s == '1', RGB(255,0,0), IIF(csEtiqueta.cps1s == '2', RGB(185,185,0), RGB(0,0,0)))", "Column")
        loc_oRes.Page5.grd_4c_grd_historico.SetAll("DynamicBackColor", ;
            "IIF(INLIST(csetiqueta.Locals, 'OSCLIE','PBAIXA','BAL','SUP','SP1','SP2','SP3','SP4','FAZ','ASS','PDF','CC1'), RGB(255,0,255), RGB(255,255,255))", "Column")

        THIS.VincularGradesAbas()
        RETURN loc_lOk
    ENDPROC

    *-- Load legado: cursores de trabalho das abas de resultado
    PROTECTED PROCEDURE CriarCursoresLegado()
        
        * Cria o Cursor das matérias primas para filtro
        Create Cursor CsEtiqueta (CPros c(14), CBars n(14), Qtds n(10,3), Pesos n(9,2), Localizas c(10), CodTams c(4), ;
        						  CodCors c(4), Datas d(8), Cps1s c(1), Locals c(3))
        Index on cBars Tag cBars
        
        Create Cursor CsEtiqCodP (CPros c(14), CBars n(14), Qtds n(10,3), Pesos n(9,2), Localizas c(10), CodTams c(4), ;
        						  CodCors c(4), Datas d(8), Cps1s c(1), Locals c(3))
        Index on cBars Tag cBars
        
        Create Cursor CsFase (ordems n(2,0),grupos c(10),etiquetas l,descrs c(20),obs m)
        
        Create Cursor CrSigPrCpo (mats c(14),dcompos c(30),unicompos c(3),pcompos n(12,2),qtds n(9,3),;
        				moeds c(3),obscompos c(10),qtscons n(9,3),grupos c(10),dscgrp c(20),cats c(6), cUniPs c(3), Pesos n(9,3) ,TpCalcCus n(1),Tipos C(20))
        
        Create Cursor CrSigMvEst (CPros c(14), Emps c(3), Grupos c(10), Estos c(10), SQtds n(12,3), CodCors c(4), CodTams c(4), ;
        						QtdEmphs n(12,3), SPesos n(16,3), Pedidos n(12,3), Qtds n(12,3), QtBaixas n(12,3), ;
        						EntPends n(12,3), EmpDs c(3), Fk_Chave c(20), DContas char(40))
        Index On Emps + Grupos + Estos + CodCors + CodTams Tag EmpGruCon
        Index On Emps + Grupos + Estos + CodCors + CodTams Tag Emps
        Index on Grupos + Estos + Emps Tag Grupos
        Index on Estos + Grupos + Emps Tag Estos
        Index on Sqtds Tag Sqtds
        Index on Sqtds Tag Sqtdsd Descending 
        Index on CodCors Tag CodCors
        Index on CodTams Tag CodTams
        
        
        Create Cursor CrMvEst (CPros c(14), Emps c(3), Grupos c(10), Estos c(10), SQtds n(12,3), CodCors c(4), CodTams c(4), ;
        						QtdEmphs n(12,3), SPesos n(16,3), Pedidos n(12,3), Qtds n(12,3), QtBaixas n(12,3), ;
        						EntPends n(12,3), EmpDs c(3), Fk_Chave c(20), DContas char(40))
        Index On Emps + Grupos + Estos + CodCors + CodTams Tag EmpGruCon
        Index On Emps + Grupos + Estos + CodCors + CodTams Tag Emps
        Index on Grupos + Estos + Emps Tag Grupos
        Index on Estos + Grupos + Emps Tag Estos
        index on Cpros + Emps + Grupos + Estos + CodCors + CodTams tag Cpros
        Index on Sqtds Tag Sqtds
        Index on Sqtds Tag Sqtdsd Descending 
        Index on CodCors Tag CodCors
        Index on CodTams Tag CodTams
        
        Create Cursor crSigMvEstPd (Fk_Chave c(20), EmpDopNums c(29), Qtds n(12,3))
        
        Create Cursor crMvEstPd (Fk_Chave c(20), EmpDopNums c(29), Qtds n(12,3))
        
        Create Cursor crSigMvEtr (CPros c(14), Emps c(3), Grupos c(10), Estos c(10), SQtds n(12,3), CodCors c(4), CodTams c(4), ;
        						 QtdEmphs n(12,3), SPesos n(16,3), Pedidos n(12,3), DContas c(40))
        Index On Emps + Grupos + Estos + CodCors + CodTams Tag EmpGruCon
        Index On Emps + Grupos + Estos + CodCors + CodTams Tag Emps
        Index on Grupos + Estos + Emps Tag Grupos
        Index on Estos + Grupos + Emps Tag Estos
        Index on Sqtds Tag Sqtds
        Index on Sqtds Tag Sqtdsd Descending 
        Index on CodCors Tag CodCors
        Index on CodTams Tag CodTams
        
        Create Cursor CrSigMvHst (datas d,numes n(6,0),dopes c(20),qtds n(10,3),sqtds n(12,3),opers c(1),;
        				codbarras n(8,0), pesos n(12,3), spesos n(12,3), emps c(3), empos c(3), Fators n(9,3))				
        
        Create Cursor Tmp_EstPro (cpros c(14), saldo n(16,4), nTemSaldos n(10))
        Index On CPros Tag CPros
        
        Create Cursor Tmp_CompoF (cpros c(14),compos c(10),mats c(14),qtds n(12,4), Cgrus c(3), Tipos c(10))
        Index On Compos + CPros + Mats + Tipos + Transform(Qtds * 10000,'@L 999999999999') Tag skGroup1
        Index On CPros Tag CPros
        
        Create Cursor crGrpOpe (Emps c(3), Dopes c(20), Numes n(6), Qtds n(10, 3))
        
        Create Cursor crMGOpe (DgOpes c(20))
        Index On DgOpes Tag DgOpes
        
        Create Cursor TotGrupo2 (Grupo c(3), ValGrupo n(12,3), Moeda c(3), Estimado n(1))
        Index On Grupo + Moeda Tag GruMoe
        CREATE CURSOR creesti (CPROS C(14), EMPS C(3), DOPES C(20), NUMES N(6, 0), UNITS N(12, 6), MOEDAS C(3), ;
            CUNIS C(3), MOEFATS C(3), PESOS N(9, 2), UNIVALS N(12, 6), MOEVALS N(12, 6), TPESOS N(12, 2), TOTAS N(12, 2), ;
            QTDS N(10, 3), FATORS N(8, 3), FATVALS N(12, 6), DESCVALS N(8, 2), CIDCHAVES C(20), parcelas N(12, 2), ;
            Tabds C(10), lPrecos C(30), Compris N(6, 2))
        LOCAL loc_aCampos[1]
        = AFIELDS(loc_aCampos, "creesti")
        CREATE CURSOR LpItem FROM ARRAY loc_aCampos
        INDEX ON LPrecos + Tabds TAG LPreco
    ENDPROC

    *-- liga as grades das abas aos cursores que ja existem (Vincular_* gerados do SCX)
    PROCEDURE VincularGradesAbas()
        LOCAL loc_oRes
        loc_oRes = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado
        IF USED("CrSigPrCpo")
            THIS.Vincular_custo_grd_4c_grd_custo(loc_oRes.Page1.grd_4c_grd_custo)
        ENDIF
        IF USED("CrSigMvHst")
            THIS.Vincular_estoque_grd_4c_grd_historico(loc_oRes.Page2.grd_4c_grd_historico)
        ENDIF
        IF USED("crSigMvEst")
            THIS.Vincular_estoque_grd_4c_Grd_Estoque(loc_oRes.Page2.grd_4c_Grd_Estoque)
        ENDIF
        IF USED("CsFase")
            THIS.Vincular_Fase_grd_4c_GradFase(loc_oRes.Page4.grd_4c_GradFase)
        ENDIF
        IF USED("crSigPrCpo")
            THIS.Vincular_Fase_grd_4c_grd_consumo(loc_oRes.Page4.grd_4c_grd_consumo)
        ENDIF
        IF USED("crMvEst")
            THIS.Vincular_Pag_CodPai_grd_4c_Grd_Estoque(loc_oRes.Page7.grd_4c_Grd_Estoque)
        ENDIF
        IF USED("CsEtiqCodP")
            THIS.Vincular_Pag_CodPai_grd_4c_grd_historico(loc_oRes.Page7.grd_4c_grd_historico)
        ENDIF
        IF USED("CrSigPrCpo")
            THIS.Vincular_Composicao_grd_4c_grdCompo(loc_oRes.Page6.grd_4c_grdCompo)
        ENDIF
        IF USED("TotGrupo2")
            THIS.Vincular_Composicao_grd_4c_GradeGRUPO2(loc_oRes.Page6.grd_4c_GradeGRUPO2)
        ENDIF
        IF USED("CsEtiqueta")
            THIS.Vincular_Pag_Etiqueta_grd_4c_grd_historico(loc_oRes.Page5.grd_4c_grd_historico)
        ENDIF
        IF USED("crGrpOpe")
            THIS.Vincular_Pag_Etiqueta_grd_4c_grdGrpOpe(loc_oRes.Page5.cnt_4c_GrpOpe.grd_4c_grdGrpOpe)
        ENDIF
        IF USED("crSigMvEtr")
            THIS.Vincular_Pag_Etiqueta_grd_4c_Grd_Estoque(loc_oRes.Page5.grd_4c_Grd_Estoque)
        ENDIF
    ENDPROC

    *-- fSqlConector.CursorQuery do legado: SELECT <campos> FROM <tabela> [WHERE <campo> = <valor>]
    PROCEDURE CursorQueryLeg(par_cTabela, par_cCursor, par_cCampo, par_uValor, par_cCampos, par_cOrdem)
        LOCAL loc_cSql, loc_cCampos
        loc_cCampos = IIF(VARTYPE(par_cCampos) = "C" AND !EMPTY(par_cCampos), par_cCampos, "*")
        loc_cSql = "SELECT " + loc_cCampos + " FROM " + par_cTabela
        IF VARTYPE(par_cCampo) = "C" AND !EMPTY(par_cCampo)
            loc_cSql = loc_cSql + " WHERE " + par_cCampo + " = " + ;
                IIF(VARTYPE(par_uValor) $ "NY", FormatarNumeroSQL(par_uValor, 6), EscaparSQL(TRANSFORM(par_uValor)))
        ENDIF
        IF VARTYPE(par_cOrdem) = "C" AND !EMPTY(par_cOrdem)
            loc_cSql = loc_cSql + " ORDER BY " + par_cOrdem
        ENDIF
        RETURN SQLEXEC(gnConnHandle, loc_cSql, par_cCursor)
    ENDPROC

    *-- Do Form do legado: abre a tela migrada correspondente (ou avisa)
    PROCEDURE AbrirTelaLegada(par_cTela, par_u1, par_u2, par_u3, par_u4, par_u5, par_u6)
        LOCAL loc_cClasse, loc_nPar, loc_oTela, loc_oErro, loc_cDesc
        loc_nPar  = PCOUNT() - 1
        loc_oTela = .NULL.
        DO CASE
            CASE par_cTela == "SIGCDPRO"
                loc_cClasse = "FormProduto"
                loc_nPar = 0
            CASE par_cTela == "SIGCDFOP"
                loc_cClasse = "FormFop"
            CASE par_cTela == "SIGPRPRO"
                loc_cClasse = "FormSIGPRPRO"
            CASE par_cTela == "SIGRECGP"
                loc_cClasse = "Formsigrecgp"
            CASE par_cTela == "SIGCDEMN"
                loc_cClasse = "FormEmn"
                loc_nPar = 0
            CASE par_cTela == "SIGPRTAM"
                loc_cClasse = "Formsigprtam"
            CASE par_cTela == "SIGPRTAR"
                loc_cClasse = "FormSigPrTar"
            CASE par_cTela == "SIGMVEXP"
                loc_cClasse = "FormSigMvExp"
            CASE par_cTela == "SIGMVPDT"
                loc_cClasse = "FormSigMvPdt"
            CASE par_cTela == "SIGPDPNS"
                loc_cClasse = "FormSIGPDPNS"
                loc_nPar = 0
            OTHERWISE
                loc_cClasse = ""
        ENDCASE
        IF EMPTY(loc_cClasse)
            THIS.AvisarTelaNaoMigrada(par_cTela, "")
            THIS.Enabled = .T.
            RETURN .F.
        ENDIF
        TRY
            GarantirClasse(loc_cClasse)
            DO CASE
                CASE loc_nPar <= 0
                    loc_oTela = CREATEOBJECT(loc_cClasse)
                CASE loc_nPar = 1
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_u1)
                CASE loc_nPar = 2
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_u1, par_u2)
                CASE loc_nPar = 3
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_u1, par_u2, par_u3)
                CASE loc_nPar = 4
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_u1, par_u2, par_u3, par_u4)
                CASE loc_nPar = 5
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_u1, par_u2, par_u3, par_u4, par_u5)
                OTHERWISE
                    loc_oTela = CREATEOBJECT(loc_cClasse, par_u1, par_u2, par_u3, par_u4, par_u5, par_u6)
            ENDCASE
        CATCH TO loc_oErro
            MsgErro("Erro ao abrir " + par_cTela + ": " + loc_oErro.Message, "Erro")
            loc_oTela = .NULL.
        ENDTRY
        IF VARTYPE(loc_oTela) = "O"
            loc_oTela.Show()
        ENDIF
        THIS.Enabled = .T.
        RETURN .T.
    ENDPROC

    PROCEDURE AvisarTelaNaoMigrada(par_cTela, par_cDescricao)
        MsgAviso("A tela " + par_cTela + IIF(EMPTY(par_cDescricao), "", " (" + par_cDescricao + ")") + ;
            " ainda n" + CHR(227) + "o foi migrada.", "Aten" + CHR(231) + CHR(227) + "o")
    ENDPROC

    *-- eventos das abas de resultado (Click/Activate das Pages no legado)
    PROTECTED PROCEDURE LigarEventosAbas()
        LOCAL loc_oRes
        loc_oRes = THIS.pgf_4c_Paginas.Page2.pgf_4c_Resultado
        BINDEVENT(loc_oRes.Page1, "Click",    THIS, "AbaCustoClick")
        BINDEVENT(loc_oRes.Page2, "Click",    THIS, "AbaEstoqueClick")
        BINDEVENT(loc_oRes.Page3, "Activate", THIS, "AbaSelecaoActivate")
        BINDEVENT(loc_oRes.Page4, "Activate", THIS, "AbaFaseActivate")
        BINDEVENT(loc_oRes.Page4, "Click",    THIS, "AbaFaseClick")
        BINDEVENT(loc_oRes.Page5, "Click",    THIS, "AbaPag_EtiquetaClick")
        BINDEVENT(loc_oRes.Page6, "Click",    THIS, "AbaComposicaoClick")
        BINDEVENT(loc_oRes.Page7, "Click",    THIS, "AbaPag_CodPaiClick")
        THIS.LigarEventosResultado()
    ENDPROC

    *-- BINDEVENT so quando o objeto tem o evento (evento ausente derrubaria o Init)
    PROCEDURE LigarEvento(par_oObj, par_cEvento, par_cMetodo)
        IF VARTYPE(par_oObj) = "O" AND PEMSTATUS(par_oObj, par_cEvento, 5)
            BINDEVENT(par_oObj, par_cEvento, THIS, par_cMetodo)
        ELSE
            IF TYPE("gc_4c_ArquivoErroTeste") = "C"
                STRTOFILE("evento nao ligado: " + par_cMetodo + " (" + par_cEvento + ")" + CHR(13) + CHR(10), gc_4c_ArquivoErroTeste, .T.)
            ENDIF
        ENDIF
    ENDPROC


    *-- nome da aba de resultado do legado -> numero da Page migrada
    PROCEDURE PaginaResultadoLeg(par_cNome)
        LOCAL loc_nPag
        DO CASE
            CASE UPPER(ALLTRIM(par_cNome)) == "CUSTO"
                loc_nPag = 1
            CASE UPPER(ALLTRIM(par_cNome)) == "ESTOQUE"
                loc_nPag = 2
            CASE UPPER(ALLTRIM(par_cNome)) == "SELECAO"
                loc_nPag = 3
            CASE UPPER(ALLTRIM(par_cNome)) == "FASE"
                loc_nPag = 4
            CASE UPPER(ALLTRIM(par_cNome)) == "PAG_ETIQUETA"
                loc_nPag = 5
            CASE UPPER(ALLTRIM(par_cNome)) == "COMPOSICAO"
                loc_nPag = 6
            OTHERWISE
                loc_nPag = 7
        ENDCASE
        RETURN loc_nPag
    ENDPROC

    *--------------------------------------------------------------------------
    PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_nP, loc_oControle, loc_cNome, loc_cBase, loc_lFlutuante

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oControle = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oControle) = "O"
                loc_cNome = UPPER(loc_oControle.Name)
                loc_cBase = UPPER(loc_oControle.BaseClass)

                *-- Flutuantes do legado (Visible = .F. no SCX):
                *-- Cnt_Preco, Cnt_Zoom, cntGrpOpe, grdCot (Estoque e Etiqueta),
                *-- Periodo_Historico, Consulte, Bot_Zoom, get_ContaO, get_NContaO
                *-- Commandgroup1 (Limpar): botao recortado no legado, nunca aparece
                *-- (Init legado: .Get_ContaO/.Get_NContaO.Visible = .F.)
                loc_lFlutuante = INLIST(loc_cNome, ;
                    "CNT_4C_PRECO", "CNT_4C_ZOOM", "CNT_4C_GRPOPE", ;
                    "CNT_4C_GRDCOT", "CNT_4C_PERIODO_HISTORICO", ;
                    "LBL_4C_CONSULTE", "OBJ_4C_BOT_ZOOM", ;
                    "TXT_4C__CONTAO", "TXT_4C__NCONTAO", ;
                    "LBL_4C__CONTA", "TXT_4C_CPF", "CMD_4C_CONJUGE", "CMD_4C_LIMPAR")

                *-- comparacao EXATA: com SET EXACT OFF, "PAGEFRAME" != "PAGE" eh .F. e os
                *-- PageFrames internos (Filtro/Resultado) ficavam invisiveis (tela em branco)
                IF !loc_lFlutuante AND !(loc_cBase == "PAGE") AND !(loc_cBase == "CUSTOM")
                    loc_oControle.Visible = .T.
                ENDIF

                DO CASE
                    CASE loc_cBase = "PAGEFRAME"
                        FOR loc_nP = 1 TO loc_oControle.PageCount
                            THIS.TornarControlesVisiveis(loc_oControle.Pages(loc_nP))
                        ENDFOR
                    CASE INLIST(loc_cBase, "CONTAINER", "PAGE")
                        THIS.TornarControlesVisiveis(loc_oControle)
                ENDCASE
            ENDIF
        ENDFOR

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - libera o BO e chama DODEFAULT() por ULTIMO (FormBase.Destroy
    * reconstroi os popups do menu principal apos o fechamento do form)
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_nI, loc_aCursores[12], loc_cCursor

        loc_aCursores[1]  = "CrTSigPro"
        loc_aCursores[2]  = "CrProdutos"
        loc_aCursores[3]  = "CrSigPrCpo"
        loc_aCursores[4]  = "CrSigMvEst"
        loc_aCursores[5]  = "CrSigOpEtq1"
        loc_aCursores[6]  = "CsEtiqueta"
        loc_aCursores[7]  = "CsFase"
        loc_aCursores[8]  = "CsMatPrima"
        loc_aCursores[9]  = "CsEtiqCodP"
        loc_aCursores[10] = "crSigMvHst"
        loc_aCursores[11] = "crSigCdTom"
        loc_aCursores[12] = "crSigCrRap"

        FOR loc_nI = 1 TO 12
            loc_cCursor = loc_aCursores[loc_nI]
            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF
        ENDFOR

        DODEFAULT()
    ENDPROC

ENDDEFINE

*==============================================================================
* LookupBinder_4c - objeto auxiliar (um por campo de lookup do filtro): recebe
* o LostFocus (= Valid do legado) e o KeyPress do TextBox via BINDEVENT e
* delega ao form com a chave do lookup. F4 (115) abre o picker direto.
* Metodos PUBLIC (BINDEVENT nao enxerga PROTECTED).
*==============================================================================
DEFINE CLASS LookupBinder_4c AS Custom

    this_cChave = ""

    PROCEDURE LostFocusHandler()
        THIS.Parent.ProcessarLookupFiltro(THIS.this_cChave, .F.)
    ENDPROC

    PROCEDURE KeyPressHandler(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115
            THIS.Parent.ProcessarLookupFiltro(THIS.this_cChave, .T.)
        ENDIF
    ENDPROC

ENDDEFINE

*==============================================================================
* TextBoxComposicao_4c - TextBox das celulas de lookup da grd_composicao
* (When/Valid do legado delegados ao form; o Valid de TextBox de Column eh
* confiavel, ao contrario do BINDEVENT em Valid).
*==============================================================================
DEFINE CLASS TextBoxComposicao_4c AS TextBox

    this_cChave = ""

    PROCEDURE When()
        RETURN THISFORM.PodeEditarComposicao(THIS.this_cChave)
    ENDPROC

    PROCEDURE Valid()
        RETURN THISFORM.ValidarCelulaComposicao(THIS.this_cChave, THIS)
    ENDPROC

    PROCEDURE InteractiveChange()
        THISFORM.InvalidarConsulta()
    ENDPROC

    PROCEDURE LostFocus()
        IF THIS.this_cChave == "TIPOS"
            THISFORM.AdicionarLinhaComposicao()
        ENDIF
    ENDPROC

ENDDEFINE