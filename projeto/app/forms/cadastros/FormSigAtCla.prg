*==============================================================================
* FormSigAtCla.prg - Formulario de Cadastro de Classificacao de Atendimento
* Migrado de: SIGATCLA.SCX (frmcadastro)
*
* FASE 6/8 - Page2 (Dados) completa: campos de cabecalho restantes (prazo,
* Inibir Bloqueio, Automatico), os dois grids filhos do legado (Gradei =
* sub-classificacoes/cursor_4c_SubClasses; Grid1 = departamentos da
* sub-classificacao corrente/cursor_4c_Deptos, com lookup fwBuscaExt contra
* SigCdDpt - TextBoxDepartamentoAtCla_4c em textboxgridlookup.PRG), os
* campos por LINHA do Gradei (MemoTexto/Check1-3/OptionGroup2-3, vinculados
* via ControlSource direto ao cursor_4c_SubClasses - regra #41), o container
* cnt_4c_BotoesAcao (Confirmar/Cancelar) e os metodos de orquestracao
* FormParaBO/BOParaForm/HabilitarCampos/LimparCampos/BtnSalvarClick/
* BtnCancelarClick. Persistencia dos grids filhos via SigAtClaBO.
* SalvarSubClasses()/SalvarDeptos() (delete-and-reinsert, sem buffering -
* padrao do projeto, ver PrmBO.SalvarItens).
* Page1 (Lista) completa desde a Fase 4: grid + 5 botoes CRUD + saida.
*
* FASE 7/8 - Eventos principais: AUDITADO e CONFIRMADO ja entregue pela
* Fase 6 (a conclusao de Page2 exigia BtnAlterarClick/BtnVisualizarClick
* chamando HabilitarCampos/BOParaForm/AlternarPagina(2), entao os 4
* handlers nasceram junto, nao depois). Os 4 metodos pedidos pela Fase 7
* ja existem com logica real e completa:
*   - BtnIncluirClick: NovoRegistro() + modo INCLUIR + LimparCampos +
*     HabilitarCampos(.T.) + AlternarPagina(2)
*   - BtnAlterarClick: ObterCodigoSelecionado + CarregarPorCodigo +
*     EditarRegistro() + modo ALTERAR + HabilitarCampos(.T.) + BOParaForm +
*     AlternarPagina(2)
*   - BtnVisualizarClick: idem Alterar, modo VISUALIZAR + HabilitarCampos(.F.)
*     (somente leitura); tambem vinculado ao DblClick do grd_4c_Lista
*   - BtnExcluirClick: ObterCodigoSelecionado + MsgConfirma + CarregarPorCodigo +
*     this_oBusinessObject.Excluir() (regra #20 - sem ELSE, a base ja reporta
*     falha) + CarregarLista()
* Nenhum metodo novo foi acrescentado nesta fase para nao duplicar definicao
* (erro "member already exists") nem reescrever logica ja funcional.
*
* FASE 8/8 - Eventos auxiliares e consolidacao. BtnBuscarClick/
* BtnEncerrarClick/BtnSalvarClick/BtnCancelarClick/FormParaBO/BOParaForm/
* HabilitarCampos/LimparCampos/CarregarLista/AjustarBotoesPorModo foram
* AUDITADOS um a um contra o dump do legado. FormParaBO e BOParaForm cobrem
* as 6 properties de cabecalho do SigAtClaBO (codigos/descs/utilizas/prazos/
* nchkblos/autos) - 6 de 6, conferido por contagem. O que estava FALTANDO e
* entrou nesta fase:
*
*  1) AjustarBotoesPorModo estava DEFINIDO e nunca CHAMADO: os botoes
*     Visualizar/Alterar/Excluir nunca refletiam "ha linha selecionada".
*     Chamada injetada no FUNIL (AlternarPagina) e no fim de CarregarLista,
*     nao em cada caller - regra #10/#40 do CLAUDE.md.
*  2) As 3 validacoes do Grupo_Salva.Salva.Click do legado que a migracao
*     havia descartado (todas compilam limpo e so se notam GRAVANDO):
*       a) codigo de classificacao JA cadastrado (INCLUIR)
*       b) "Ja existe registro com codigo automatico!" - so UMA
*          classificacao pode ter autos = 1
*       c) "Ja existe registro de sub-classe com codigo automatico!" -
*          so UMA linha da classificacao pode ter autos1 = 1
*     (a) e (b) consultam o banco pelos metodos somente-leitura novos
*     SigAtClaBO.ContarPorCodigo()/ContarOutrosAutomaticos(); (c) conta no
*     proprio cursor_4c_SubClasses, repondo o RECNO depois do SCAN
*     (ReporPonteiroSubClasses - o ponteiro do cursor EH a linha
*     selecionada da grade e a fonte dos campos de detalhe).
*  3) get_codigo.Valid do legado (codigo duplicado ao SAIR do campo) ->
*     ValidarCodigoLostFocus, ligado a "LostFocus" e NAO a "KeyPress"
*     (regra #47), com guarda de valor-nao-mudou.
*  4) O Do Case de foco inicial do Pagina.Lista.Grupo_op.Click ->
*     PosicionarFocoInicial (INCLUIR=codigo, ALTERAR=descricao,
*     VISUALIZAR=Cancelar, porque nesse modo o Confirmar do legado fica
*     desabilitado aqui).
*==============================================================================

DEFINE CLASS FormSigAtCla AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Cadastro de Classifica" + CHR(231) + CHR(227) + "o"
    AutoCenter  = .T.
    ShowWindow  = 1
    WindowType  = 1
    ControlBox  = .F.
    TitleBar    = 0
    Themes      = .F.
    BorderStyle = 2

    *-- Propriedades de estado
    this_oBusinessObject = .NULL.
    this_cModoAtual      = "LISTA"

    *-- Ultimo codigo conferido pelo ValidarCodigoLostFocus. BINDEVENT em
    *-- "LostFocus" dispara a CADA perda de foco, nao so quando o valor muda
    *-- (ao contrario do Valid do legado): sem esta guarda, cada clique em
    *-- outro campo repetiria a consulta de duplicidade no banco.
    this_cUltimoCodigoValidado = ""

    *===========================================================================
    * Init - Inicializa o formulario
    * REGRA CRITICA: Apenas RETURN DODEFAULT()
    * FormBase.Init() ja chama InicializarForm() - NAO duplicar a chamada!
    *===========================================================================
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *===========================================================================
    * InicializarForm - Configura estrutura completa
    * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
    *===========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigAtClaBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SigAtClaBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSigAtCla.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar FormSigAtCla:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigAtCla.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * ConfigurarPageFrame - Cria PageFrame com Page1 (Lista) e Page2 (Dados)
    * Top=-29 para esconder abas; controles compensam +29 no Top
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.AddObject("pgf_4c_Paginas", "PageFrame")

        WITH THIS.pgf_4c_Paginas
            .PageCount = 2
            .Top       = -29
            .Left      = 0
            .Width     = THIS.Width
            .Height    = THIS.Height + 29
            .Tabs      = .F.
            .Visible   = .T.

            .Page1.Caption   = "Lista"
            .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
            .Page1.BackColor = RGB(255, 255, 255)

            .Page2.Caption   = "Dados"
            .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
            .Page2.BackColor = RGB(255, 255, 255)
        ENDWITH

        THIS.ConfigurarPaginaLista()
        THIS.ConfigurarPaginaDados()
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaLista - Estrutura completa da Page1 (Lista)
    * Cria faixa do cabecalho (PRIMEIRO AddObject, regra #11), botoes CRUD,
    * container de saida (regra #10 - canonico, prevalece sobre o legado) e
    * o grid que lista as classificacoes (cursor_4c_Dados, populado por
    * SigAtClaBO.Buscar()).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado) - PRIMEIRO AddObject da pagina
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top         = 31
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
        WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
            .Caption   = THIS.Caption
            .Top       = 15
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

        loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
        WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
            .Caption   = THIS.Caption
            .Top       = 18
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

        *-- Container Botoes CRUD (Grupo_op no legado) - canonico Left=542
        loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
        WITH loc_oPagina.cnt_4c_Botoes
            .Top         = 29
            .Left        = 542
            .Width       = 390
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Incluir (Left=5)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Incluir", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir
            .Caption         = "Incluir"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")

        *-- Botao Visualizar (Left=80)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
            .Caption         = "Visualizar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")

        *-- Botao Alterar (Left=155)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
            .Caption         = "Alterar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 155
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")

        *-- Botao Excluir (Left=230)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
            .Caption         = "Excluir"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 230
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")

        *-- Botao Buscar (Left=305)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
            .Caption         = "Buscar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 305
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")

        *-- Container Saida - PADRAO CANONICO (regra #10, prevalece sobre o legado)
        loc_oPagina.AddObject("cnt_4c_Saida", "Container")
        WITH loc_oPagina.cnt_4c_Saida
            .Top         = 29
            .Left        = 917
            .Width       = 90
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
        loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
            .Caption         = "Encerrar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")

        *-- Grid de listagem (cursor_4c_Dados: SigAtClaBO.Buscar() - Select
        *-- Distinct codigos, descs, prazos, nChkBlos From SigCdScl, equivalente
        *-- ao crClas do legado). Legado declara FontName="Tahoma" explicito
        *-- no Grade/Column (nao o canonico Verdana do framework) - transcrito.
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
        loc_oPagina.grd_4c_Lista.ColumnCount = 2
        WITH loc_oPagina.grd_4c_Lista
            .Top                = 117
            .Left               = 12
            .Width              = 950
            .Height             = 476
            .FontName           = "Tahoma"
            .FontSize           = 8
            .ForeColor          = RGB(90, 90, 90)
            .BackColor          = RGB(255, 255, 255)
            .GridLineColor      = RGB(238, 238, 238)
            .HighlightBackColor = RGB(255, 255, 255)
            .HighlightForeColor = RGB(15, 41, 104)
            .HighlightStyle     = 2
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .ReadOnly           = .T.
            .RowHeight          = 16
            .ScrollBars         = 2
            .GridLines          = 3
            .Visible            = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - Configura Page2 (Dados) completa: cabecalho,
    * campos (codigo/descricao/utilizacao/prazo/Inibir Bloqueio/Automatico),
    * os dois grids filhos (sub-classificacoes e departamentos) com seus
    * botoes Incluir/Excluir, e o container de acoes (Confirmar/Cancelar).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado, replicado na pagina Dados
        *-- por decisao do time - CLAUDE.md regra #11) - PRIMEIRO AddObject
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top         = 31
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BackColor   = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
        WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
            .Caption   = THIS.Caption
            .Top       = 15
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

        loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
        WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
            .Caption   = THIS.Caption
            .Top       = 18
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

        *-- Campo Codigo (get_codigo no legado) - SigCdSCl.codigos char(20),
        *-- chave de negocio da Page Lista/Dados. Dump: Top=137/Left=76(label),
        *-- Format="K!" (K=seleciona ao entrar, !=forca maiuscula - regra #49).
        *-- Compensacao PageFrame +29: 137+29=166, label 140+29=169.
        loc_oPagina.AddObject("lbl_4c_LblFunc", "Label")
        WITH loc_oPagina.lbl_4c_LblFunc
            .Caption   = "C" + CHR(243) + "digo : "
            .Top       = 169
            .Left      = 76
            .Width     = 45
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__codigo", "TextBox")
        WITH loc_oPagina.txt_4c__codigo
            .Top       = 166
            .Left      = 124
            .Width     = 150
            .Height    = 23
            .MaxLength = 20
            .Format    = "K!"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Legado: get_codigo.Valid recusa codigo JA cadastrado no INSERIR.
        *-- Regra #47: validacao de campo vai em "LostFocus" (equivalente ao
        *-- Valid do legado), NUNCA em "KeyPress" - ali o handler dispararia
        *-- a cada caractere digitado.
        BINDEVENT(loc_oPagina.txt_4c__codigo, "LostFocus", THIS, "ValidarCodigoLostFocus")

        *-- Campo Descricao (get_desc no legado) - SigCdSCl.descs char(40).
        *-- Dump: Top=164/Left=63(label), Format="K!". Compensacao +29:
        *-- 164+29=193, label 167+29=196.
        loc_oPagina.AddObject("lbl_4c_LblNome", "Label")
        WITH loc_oPagina.lbl_4c_LblNome
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o : "
            .Top       = 196
            .Left      = 63
            .Width     = 58
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__desc", "TextBox")
        WITH loc_oPagina.txt_4c__desc
            .Top       = 193
            .Left      = 124
            .Width     = 290
            .Height    = 23
            .MaxLength = 40
            .Format    = "K!"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Campo Utilizacao (Memo_utiliza no legado) - SigCdSCl.utilizas
        *-- (memo). Dump: Top=191/Left=67(label). Compensacao +29:
        *-- 191+29=220, label 196+29=225.
        loc_oPagina.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPagina.lbl_4c_Label1
            .Caption   = "Utiliza" + CHR(231) + CHR(227) + "o :"
            .Top       = 225
            .Left      = 67
            .Width     = 54
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("obj_4c_Memo_utiliza", "EditBox")
        WITH loc_oPagina.obj_4c_Memo_utiliza
            .Top       = 220
            .Left      = 124
            .Width     = 344
            .Height    = 58
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Campo Prazo de Atendimento (get_prazo no legado) - SigCdSCl.prazos
        *-- numeric(3,0). Dump: Top=167(label)/164(campo), Left=446(label)/
        *-- 564(campo). Compensacao +29: 196/193.
        loc_oPagina.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPagina.lbl_4c_Label2
            .Caption   = "Prazo de Atendimento :"
            .Top       = 196
            .Left      = 446
            .Width     = 115
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c__prazo", "TextBox")
        WITH loc_oPagina.txt_4c__prazo
            .Top       = 193
            .Left      = 564
            .Width     = 25
            .Height    = 23
            .Format    = "99"
            .Alignment = 3
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPagina.lbl_4c_Label3
            .Caption   = "Dia(s)"
            .Top       = 196
            .Left      = 593
            .Width     = 40
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- OptionGroup Inibir Bloqueio (Optiongroup1 no legado) - SigCdSCl.
        *-- nChkBlos (campo de cabecalho, replicado por Atualizar() - regra
        *-- do agrupamento no topo do arquivo). Dump: Top=194(label)/191(grupo),
        *-- Left=485(label)/565(grupo). Compensacao +29: 223/220. Valores
        *-- 1=Sim/2=Nao (Option1.Value=1 explicito, Option2 default=2).
        loc_oPagina.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPagina.lbl_4c_Label5
            .Caption   = "Inibir Bloqueio :"
            .Top       = 223
            .Left      = 485
            .Width     = 76
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("opt_4c_InibirBloqueio", "OptionGroup")
        WITH loc_oPagina.opt_4c_InibirBloqueio
            .ButtonCount = 2
            .Top         = 220
            .Left        = 565
            .Width       = 88
            .Height      = 22
            .BackStyle   = 0
            .BorderStyle = 0
            .Value       = 1
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.opt_4c_InibirBloqueio.Buttons(1)
            .Caption   = "Sim"
            .Value     = 1
            .Left      = 3
            .Top       = 3
            .Width     = 34
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
        ENDWITH
        WITH loc_oPagina.opt_4c_InibirBloqueio.Buttons(2)
            .Caption   = "N" + CHR(227) + "o"
            .Value     = 2
            .Left      = 46
            .Top       = 3
            .Width     = 37
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
        ENDWITH

        *-- OptionGroup Automatico (OptAuto no legado) - SigCdSCl.autos
        *-- (campo de cabecalho). Dump: Top=213(label)/210(grupo), Left=501
        *-- (label)/565(grupo). Compensacao +29: 242/239. Convencao do BO
        *-- (SigAtClaBO.prg, this_nAutos): 1=Sim/2=Nao.
        loc_oPagina.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oPagina.lbl_4c_Label8
            .Caption   = "Autom" + CHR(225) + "tico:"
            .Top       = 242
            .Left      = 501
            .Width     = 60
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("opt_4c_Automatico", "OptionGroup")
        WITH loc_oPagina.opt_4c_Automatico
            .ButtonCount = 2
            .Top         = 239
            .Left        = 565
            .Width       = 88
            .Height      = 22
            .BackStyle   = 0
            .BorderStyle = 0
            .Value       = 2
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.opt_4c_Automatico.Buttons(1)
            .Caption   = "Sim"
            .Value     = 1
            .Left      = 3
            .Top       = 3
            .Width     = 34
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
        ENDWITH
        WITH loc_oPagina.opt_4c_Automatico.Buttons(2)
            .Caption   = "N" + CHR(227) + "o"
            .Value     = 2
            .Left      = 46
            .Top       = 3
            .Width     = 37
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
        ENDWITH

        *-- Shape3 (decorativa, legado) - moldura em torno de Check1/2/3.
        *-- Dump: Top=407,Left=214,W=85,H=63. Compensacao +29: Top=436.
        loc_oPagina.AddObject("shp_4c_Shape3", "Shape")
        WITH loc_oPagina.shp_4c_Shape3
            .Top       = 436
            .Left      = 214
            .Width     = 85
            .Height    = 63
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Checkboxes por sub-classificacao (Check1/2/3 no legado) -
        *-- SigCdSCl.nChkFols/nChkAbes/nChkPars, por LINHA do Gradei.
        *-- ControlSource vinculado depois, em VincularGradeSubClasses()
        *-- (regra #41 - cursor_4c_SubClasses ainda nao existe aqui).
        loc_oPagina.AddObject("chk_4c_FollowUp", "CheckBox")
        WITH loc_oPagina.chk_4c_FollowUp
            .Caption   = "FollowUp"
            .Top       = 439
            .Left      = 221
            .Width     = 61
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .T.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Abertura", "CheckBox")
        WITH loc_oPagina.chk_4c_Abertura
            .Caption   = "Abertura"
            .Top       = 458
            .Left      = 221
            .Width     = 61
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .T.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("chk_4c_Parecer", "CheckBox")
        WITH loc_oPagina.chk_4c_Parecer
            .Caption   = "Parecer"
            .Top       = 478
            .Left      = 221
            .Width     = 55
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .T.
            .Visible   = .T.
        ENDWITH

        *-- OptionGroup Prioridade (Optiongroup2 no legado) - SigCdSCl.
        *-- nChkPrios, por LINHA do Gradei (NAO confundir com a coluna "P" =
        *-- nChkDess do proprio Gradei). Dump: Top=409(label)/406(grupo),
        *-- Left=67(label)/124(grupo). Compensacao +29: 438/435. Valores
        *-- 1=Sim/2=Nao (dump: Option1.Value=1, Option2 default=2).
        loc_oPagina.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPagina.lbl_4c_Label6
            .Caption   = "Prioridade :"
            .Top       = 438
            .Left      = 67
            .Width     = 55
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("opt_4c_Prioridade", "OptionGroup")
        WITH loc_oPagina.opt_4c_Prioridade
            .ButtonCount = 2
            .Top         = 435
            .Left        = 124
            .Width       = 88
            .Height      = 22
            .BackStyle   = 0
            .BorderStyle = 0
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.opt_4c_Prioridade.Buttons(1)
            .Caption   = "Sim"
            .Value     = 1
            .Left      = 3
            .Top       = 3
            .Width     = 34
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
        ENDWITH
        WITH loc_oPagina.opt_4c_Prioridade.Buttons(2)
            .Caption   = "N" + CHR(227) + "o"
            .Value     = 2
            .Left      = 46
            .Top       = 3
            .Width     = 37
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
        ENDWITH

        *-- OptionGroup Previsao de Agendamento (Optiongroup3 no legado) -
        *-- SigCdSCl.nChkAges, por LINHA do Gradei. Dump: Top=475(label)/471
        *-- (grupo), Left=72(label)/213(grupo). Compensacao +29: 504/500.
        *-- Valores 0=Sim/1=Nao (dump: Option1.Value=0, Option2.Value=1 -
        *-- sem Click override no legado, logo o binding nativo usa os
        *-- valores EXATOS declarados - regra #45).
        loc_oPagina.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oPagina.lbl_4c_Label7
            .Caption   = "Previs" + CHR(227) + "o de Agendamento :"
            .Top       = 504
            .Left      = 72
            .Width     = 160
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("opt_4c_PrevisaoAgendamento", "OptionGroup")
        WITH loc_oPagina.opt_4c_PrevisaoAgendamento
            .ButtonCount = 2
            .Top         = 500
            .Left        = 213
            .Width       = 88
            .Height      = 22
            .BackStyle   = 0
            .BorderStyle = 0
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.opt_4c_PrevisaoAgendamento.Buttons(1)
            .Caption   = "Sim"
            .Value     = 0
            .Left      = 3
            .Top       = 3
            .Width     = 34
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
        ENDWITH
        WITH loc_oPagina.opt_4c_PrevisaoAgendamento.Buttons(2)
            .Caption   = "N" + CHR(227) + "o"
            .Value     = 1
            .Left      = 46
            .Top       = 3
            .Width     = 37
            .Height    = 15
            .AutoSize  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
        ENDWITH

        *-- Campo Texto (MemoTexto no legado) - SigCdSCl.texto (memo), por
        *-- LINHA do Gradei. Dump: Top=495(label)/510(memo), Left=53(label)/
        *-- 48(memo). Compensacao +29: 524/539.
        loc_oPagina.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPagina.lbl_4c_Label4
            .Caption   = "Texto"
            .Top       = 524
            .Left      = 53
            .Width     = 30
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("obj_4c_MemoTexto", "EditBox")
        WITH loc_oPagina.obj_4c_MemoTexto
            .Top       = 539
            .Left      = 48
            .Width     = 409
            .Height    = 58
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(0, 0, 0)
            .BackColor = RGB(255, 255, 255)
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Shape2 (decorativa) - moldura em torno de cmd_4c_IncluirSub/
        *-- ExcluirSub. Dump: Top=409,Left=333,W=90,H=50. Compensacao +29:
        *-- Top=438. Precisa ser criada ANTES dos botoes para desenhar
        *-- por baixo deles.
        loc_oPagina.AddObject("shp_4c_Shape2", "Shape")
        WITH loc_oPagina.shp_4c_Shape2
            .Top       = 438
            .Left      = 333
            .Width     = 90
            .Height    = 50
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Grid de Sub-Classificacoes (Gradei no legado) - SigCdSCl, uma
        *-- linha por sub-classificacao do cabecalho atual (cursor_4c_
        *-- SubClasses). RecordSource/ControlSource adiados para
        *-- VincularGradeSubClasses() (regra #41 - cursor ainda nao existe).
        *-- Column1 = csubclas (texto livre); Column2 = nchkdess ("P", 0..3,
        *-- validado - TextBoxPrioridadeSubClasseAtCla_4c); Column3 = autos1
        *-- ("A", checkbox - regra #18: AddObject + CurrentControl + Sparse).
        loc_oPagina.AddObject("grd_4c_SubClasses", "Grid")
        loc_oPagina.grd_4c_SubClasses.ColumnCount = 3
        WITH loc_oPagina.grd_4c_SubClasses
            .Top                = 283
            .Left               = 98
            .Width              = 318
            .Height             = 148
            .FontName           = "Tahoma"
            .FontSize           = 8
            .GridLineColor      = RGB(238, 238, 238)
            .RowHeight          = 16
            .DeleteMark         = .F.
            .ReadOnly           = .F.
            .Visible            = .T.
            .RecordMark   = .F.
        ENDWITH

        *-- MaxLength eh do TEXTBOX, nao da Column: medido na tabela de
        *-- propriedades reais das base classes (automation\propriedades_
        *-- baseclasses.txt), COLUMN nao tem MAXLENGTH. "Column1.MaxLength"
        *-- compilava limpo e estourava "Property MAXLENGTH is not found" no
        *-- Init, dentro do TRY do InicializarForm -> CREATEOBJECT devolvia
        *-- .F. e a tela NAO ABRIA (regra #33). Column1 nao recebe AddObject,
        *-- entao o controle dela eh o Text1 default.
        *-- 50 = largura de SigCdSCl.csubclas char(50) no docs\schema.sql,
        *-- nunca o Width em pixels (regra #19).
        loc_oPagina.grd_4c_SubClasses.Column1.Text1.MaxLength = 50

        loc_oPagina.grd_4c_SubClasses.Column2.AddObject("txt_4c_Prioridade", "TextBoxPrioridadeSubClasseAtCla_4c")
        loc_oPagina.grd_4c_SubClasses.Column2.CurrentControl = "txt_4c_Prioridade"
        loc_oPagina.grd_4c_SubClasses.Column2.Sparse         = .F.

        loc_oPagina.grd_4c_SubClasses.Column3.AddObject("chk_4c_Auto1", "CheckBox")
        loc_oPagina.grd_4c_SubClasses.Column3.CurrentControl = "chk_4c_Auto1"
        loc_oPagina.grd_4c_SubClasses.Column3.Sparse         = .F.

        BINDEVENT(loc_oPagina.grd_4c_SubClasses, "AfterRowColChange", THIS, "SubClasseAfterRowColChange")

        *-- Botao Incluir Sub-Classificacao (Inserir no legado) - Top=414,
        *-- Left=338. Compensacao +29: Top=443.
        loc_oPagina.AddObject("cmd_4c_IncluirSub", "CommandButton")
        WITH loc_oPagina.cmd_4c_IncluirSub
            .Caption       = ""
            .Picture       = gc_4c_CaminhoIcones + "WZNEW.BMP"
            .ToolTipText   = "Incluir Sub-Classifica" + CHR(231) + CHR(227) + "o"
            .Top           = 443
            .Left          = 338
            .Width         = 24
            .Height        = 24
            .Themes        = .F.
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cmd_4c_IncluirSub, "Click", THIS, "BtnIncluirSubClasseClick")

        *-- Botao Excluir Sub-Classificacao (Delete no legado) - Top=414,
        *-- Left=378. Compensacao +29: Top=443.
        loc_oPagina.AddObject("cmd_4c_ExcluirSub", "CommandButton")
        WITH loc_oPagina.cmd_4c_ExcluirSub
            .Caption       = ""
            .Picture       = gc_4c_CaminhoIcones + "WZDELETE.BMP"
            .ToolTipText   = "Excluir"
            .Top           = 443
            .Left          = 378
            .Width         = 24
            .Height        = 24
            .Themes        = .F.
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cmd_4c_ExcluirSub, "Click", THIS, "BtnExcluirSubClasseClick")

        *-- Shape4 (decorativa) - moldura em torno de cmd_4c_IncluirDepto/
        *-- ExcluirDepto. Dump: Top=409,Left=622,W=90,H=50. Compensacao +29:
        *-- Top=438.
        loc_oPagina.AddObject("shp_4c_Shape4", "Shape")
        WITH loc_oPagina.shp_4c_Shape4
            .Top       = 438
            .Left      = 622
            .Width     = 90
            .Height    = 50
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        *-- Grid de Departamentos (Grid1 no legado) - SigCdSDp, uma linha
        *-- por departamento da sub-classificacao corrente (cursor_4c_
        *-- Deptos, filtrado localmente por csubclas em
        *-- AtualizarCamposSubClasseCorrente() - regra #35a). Column1 exibe
        *-- a descricao do departamento (lookup fwBuscaExt no Valid -
        *-- TextBoxDepartamentoAtCla_4c, regra #46).
        loc_oPagina.AddObject("grd_4c_Deptos", "Grid")
        loc_oPagina.grd_4c_Deptos.ColumnCount = 1
        WITH loc_oPagina.grd_4c_Deptos
            .Top           = 282
            .Left          = 430
            .Width         = 282
            .Height        = 148
            .FontName      = "Tahoma"
            .FontSize      = 8
            .GridLineColor = RGB(238, 238, 238)
            .RowHeight     = 16
            .DeleteMark    = .F.
            .ScrollBars    = 2
            .ReadOnly      = .F.
            .Visible       = .T.
            .RecordMark   = .F.
        ENDWITH

        loc_oPagina.grd_4c_Deptos.Column1.AddObject("txt_4c_Departamento", "TextBoxDepartamentoAtCla_4c")
        loc_oPagina.grd_4c_Deptos.Column1.CurrentControl = "txt_4c_Departamento"
        loc_oPagina.grd_4c_Deptos.Column1.Sparse         = .F.

        *-- Botao Incluir Departamento (Command1 no legado) - Top=414,
        *-- Left=627. Compensacao +29: Top=443.
        loc_oPagina.AddObject("cmd_4c_IncluirDepto", "CommandButton")
        WITH loc_oPagina.cmd_4c_IncluirDepto
            .Caption       = ""
            .Picture       = gc_4c_CaminhoIcones + "WZNEW.BMP"
            .ToolTipText   = "Incluir Departamento"
            .Top           = 443
            .Left          = 627
            .Width         = 24
            .Height        = 24
            .Themes        = .F.
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cmd_4c_IncluirDepto, "Click", THIS, "BtnIncluirDeptoClick")

        *-- Botao Excluir Departamento (Command2 no legado) - Top=414,
        *-- Left=667. Compensacao +29: Top=443.
        loc_oPagina.AddObject("cmd_4c_ExcluirDepto", "CommandButton")
        WITH loc_oPagina.cmd_4c_ExcluirDepto
            .Caption       = ""
            .Picture       = gc_4c_CaminhoIcones + "WZDELETE.BMP"
            .ToolTipText   = "Excluir"
            .Top           = 443
            .Left          = 667
            .Width         = 24
            .Height        = 24
            .Themes        = .F.
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cmd_4c_ExcluirDepto, "Click", THIS, "BtnExcluirDeptoClick")

        *-- Container de Acoes (Grupo_Salva no legado) - canonico
        *-- framework_frmcadastro_layout.md.
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 33
            .Left        = 842
            .Width       = 160
            .Height      = 85
            .BackStyle = 1
            .BackColor = RGB(255, 255, 255)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
            .Caption         = "Confirmar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")

        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
            .Caption         = "Encerrar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .SpecialEffect   = 0
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * CarregarLista - Carrega dados no grid da Page1
    * (cursor_4c_Dados via SigAtClaBO.Buscar())
    * OBRIGATORIO: ControlSource e Headers APOS RecordSource (RecordSource
    * reseta captions - Problema 2/48); RecordSource FORA do WITH (Problema 36)
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        TRY
            IF !THIS.this_oBusinessObject.Buscar("")
                loc_lResultado = .F.
            ELSE
                loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                loc_oGrid.ColumnCount  = 2
                loc_oGrid.RecordSource = "cursor_4c_Dados"

                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.codigos"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"

                loc_oGrid.Column1.Width = 150
                loc_oGrid.Column2.Width = 290

                loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
                loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"

                THIS.FormatarGridLista(loc_oGrid)

                *-- Regra #40: quem desabilita botao por ausencia de selecao
                *-- tem de REABILITAR sempre que a lista eh repovoada; a lista
                *-- recem-carregada eh justamente o momento em que "ha ou nao
                *-- registro selecionado" muda.
                THIS.AjustarBotoesPorModo()
                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigAtCla.CarregarLista")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * FormatarGridLista - Formata visual do grid da lista (colunas, cores,
    * alinhamento dos headers - transcrito do dump: Column.ForeColor=90,90,90
    * e Header1.Alignment=2)
    *===========================================================================
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        WITH par_oGrid
            .FontName = "Tahoma"
            .FontSize = 8

            .Column1.Movable           = .F.
            .Column1.Resizable         = .F.
            .Column1.ReadOnly          = .T.
            .Column1.ForeColor         = RGB(90, 90, 90)
            .Column1.Header1.Alignment = 2

            .Column2.Movable           = .F.
            .Column2.Resizable         = .F.
            .Column2.ReadOnly          = .T.
            .Column2.ForeColor         = RGB(90, 90, 90)
            .Column2.Header1.Alignment = 2
        ENDWITH
    ENDPROC

    *===========================================================================
    * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
    * Ao voltar para Page1, normaliza o modo e recarrega a lista (regra #40 -
    * o funil de volta eh o lugar certo para repor estado, nao cada caller)
    *===========================================================================
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
                MsgAviso("P" + CHR(225) + "gina inv" + CHR(225) + "lida: " + TRANSFORM(par_nPagina))
            ELSE
                THIS.pgf_4c_Paginas.ActivePage = par_nPagina

                IF par_nPagina = 1
                    THIS.this_cModoAtual = "LISTA"
                    THIS.CarregarLista()
                ENDIF

                *-- Regra #40: a chamada mora no FUNIL, nao em cada caller
                *-- (Salvar/Cancelar voltam por aqui). CarregarLista() ja
                *-- chamou; repetir aqui cobre o caminho que vai para a
                *-- pagina 2 e o caso de CarregarLista() ter falhado.
                THIS.AjustarBotoesPorModo()

                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
                "FormSigAtCla.AlternarPagina")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Habilita/desabilita botoes CRUD da Lista conforme
    * haja ou nao registro selecionado. PUBLIC: o harness de teste automatico
    * chama este metodo direto de fora da classe (regra #3).
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oBotoes, loc_lTemSelecao
        loc_oBotoes     = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
        loc_lTemSelecao = USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0

        TRY
            WITH loc_oBotoes
                .cmd_4c_Incluir.Enabled    = .T.
                .cmd_4c_Visualizar.Enabled = loc_lTemSelecao
                .cmd_4c_Alterar.Enabled    = loc_lTemSelecao
                .cmd_4c_Excluir.Enabled    = loc_lTemSelecao
                .cmd_4c_Buscar.Enabled     = .T.
            ENDWITH
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtCla.AjustarBotoesPorModo")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ObterCodigoSelecionado - Codigo (chave de negocio) da linha corrente
    * do grid da lista (cursor_4c_Dados.codigos)
    *===========================================================================
    PROTECTED PROCEDURE ObterCodigoSelecionado()
        LOCAL loc_cCodigo
        loc_cCodigo = ""

        IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
            SELECT cursor_4c_Dados
            loc_cCodigo = ALLTRIM(codigos)
        ENDIF

        RETURN loc_cCodigo
    ENDPROC

    *===========================================================================
    * BtnIncluirClick - Inicia inclusao de uma nova classificacao
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        TRY
            THIS.this_oBusinessObject.NovoRegistro()
            THIS.this_cModoAtual = "INCLUIR"
            THIS.LimparCampos()
            THIS.HabilitarCampos(.T.)
            THIS.AlternarPagina(2)
            THIS.PosicionarFocoInicial()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtCla.BtnIncluirClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnAlterarClick - Altera o registro selecionado na lista (codigos)
    *===========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_cCodigo

        TRY
            loc_cCodigo = THIS.ObterCodigoSelecionado()

            IF EMPTY(loc_cCodigo)
                MsgAviso("Selecione um registro para alterar!")
            ELSE
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                    THIS.this_oBusinessObject.EditarRegistro()
                    THIS.this_cModoAtual = "ALTERAR"
                    THIS.HabilitarCampos(.T.)
                    THIS.BOParaForm()
                    THIS.AlternarPagina(2)
                    THIS.PosicionarFocoInicial()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtCla.BtnAlterarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnVisualizarClick - Visualiza o registro selecionado (somente leitura)
    * Vinculado tambem ao DblClick do grd_4c_Lista (ConfigurarPaginaLista)
    *===========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_cCodigo

        TRY
            loc_cCodigo = THIS.ObterCodigoSelecionado()

            IF EMPTY(loc_cCodigo)
                MsgAviso("Selecione um registro para visualizar!")
            ELSE
                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                    THIS.this_cModoAtual = "VISUALIZAR"
                    THIS.HabilitarCampos(.F.)
                    THIS.BOParaForm()
                    THIS.AlternarPagina(2)
                    THIS.PosicionarFocoInicial()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtCla.BtnVisualizarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnExcluirClick - Exclui o registro (codigos) selecionado na lista
    * Regra #20: BusinessBase.Excluir() ja reporta falha - sem ELSE aqui.
    *===========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_cCodigo

        TRY
            loc_cCodigo = THIS.ObterCodigoSelecionado()

            IF EMPTY(loc_cCodigo)
                MsgAviso("Selecione um registro para excluir!")
            ELSE
                IF MsgConfirma("Confirma a exclus" + CHR(227) + "o da classifica" + CHR(231) + CHR(227) + "o " + ;
                        loc_cCodigo + "?", "Confirmar Exclus" + CHR(227) + "o")
                    IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCodigo)
                        IF THIS.this_oBusinessObject.Excluir()
                            MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!", "Confirmar")
                            THIS.CarregarLista()
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtCla.BtnExcluirClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnBuscarClick - Lookup em SigCdScl para localizar classificacao na lista
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        LOCAL loc_oBusca, loc_cFiltro, loc_oGrid

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdScl", "cursor_4c_BuscaCla", "codigos", "", ;
                "Buscar Classifica" + CHR(231) + CHR(227) + "o")

            IF VARTYPE(loc_oBusca) = "O"
                loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
                loc_oBusca.mAddColuna("descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
                loc_oBusca.Show()

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCla")
                    SELECT cursor_4c_BuscaCla
                    loc_cFiltro = ALLTRIM(cursor_4c_BuscaCla.codigos)
                    loc_oGrid   = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
                    IF USED("cursor_4c_Dados")
                        SELECT cursor_4c_Dados
                        LOCATE FOR ALLTRIM(codigos) = loc_cFiltro
                        loc_oGrid.Refresh()
                    ENDIF
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaCla")
                USE IN cursor_4c_BuscaCla
            ENDIF
        CATCH TO loc_oErro
            IF VARTYPE(loc_oBusca) = "O"
                loc_oBusca.Release()
            ENDIF
            IF USED("cursor_4c_BuscaCla")
                USE IN cursor_4c_BuscaCla
            ENDIF
            MsgErro(loc_oErro.Message, "FormSigAtCla.BtnBuscarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * ValidarCodigoLostFocus - Recusa codigo de classificacao JA cadastrado
    * ao sair do campo, no modo INCLUIR (legado: get_codigo.Valid faz
    * "Count To lnNreg1 For crClas.codigos == upper(This.Value)" e, com
    * lnNreg1 > 1, avisa e LIMPA o campo - "this.value = '' / return 0").
    * So valida no INCLUIR: no ALTERAR o codigo eh a chave do registro
    * carregado (e o campo esta desabilitado - ver HabilitarCampos).
    * PUBLIC: chamado via BINDEVENT (regra #3).
    *===========================================================================
    PROCEDURE ValidarCodigoLostFocus()
        LOCAL loc_oPagina, loc_cCodigo, loc_nQtde

        TRY
            loc_oPagina = THIS.pgf_4c_Paginas.Page2
            loc_cCodigo = ALLTRIM(loc_oPagina.txt_4c__codigo.Value)

            IF THIS.this_cModoAtual = "INCLUIR" AND !EMPTY(loc_cCodigo) ;
                    AND loc_cCodigo != ALLTRIM(THIS.this_cUltimoCodigoValidado)

                THIS.this_cUltimoCodigoValidado = loc_cCodigo
                loc_nQtde = THIS.this_oBusinessObject.ContarPorCodigo(loc_cCodigo)

                IF loc_nQtde > 0
                    MsgAviso("C" + CHR(243) + "digo de Classifica" + CHR(231) + CHR(227) + "o j" + CHR(225) + " cadastrado!!")
                    *-- Legado limpa o campo para o usuario digitar outro
                    loc_oPagina.txt_4c__codigo.Value = ""
                    THIS.this_cUltimoCodigoValidado  = ""
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtCla.ValidarCodigoLostFocus")
        ENDTRY
    ENDPROC

    *===========================================================================
    * FormParaBO - Transfere os campos de cabecalho da Page2 para o BO
    * (chamado por BtnSalvarClick, antes de this_oBusinessObject.Salvar())
    *===========================================================================
    PROCEDURE FormParaBO()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        THIS.this_oBusinessObject.this_cCodigos  = ALLTRIM(loc_oPagina.txt_4c__codigo.Value)
        THIS.this_oBusinessObject.this_cDescs    = ALLTRIM(loc_oPagina.txt_4c__desc.Value)
        THIS.this_oBusinessObject.this_cUtilizas = ALLTRIM(loc_oPagina.obj_4c_Memo_utiliza.Value)
        THIS.this_oBusinessObject.this_nPrazos   = loc_oPagina.txt_4c__prazo.Value
        THIS.this_oBusinessObject.this_nChkBlos  = loc_oPagina.opt_4c_InibirBloqueio.Value
        THIS.this_oBusinessObject.this_nAutos    = loc_oPagina.opt_4c_Automatico.Value
    ENDPROC

    *===========================================================================
    * BOParaForm - Transfere os campos de cabecalho do BO para a Page2 e
    * carrega as linhas de sub-classificacao/departamento (chamado por
    * BtnAlterarClick/BtnVisualizarClick, apos CarregarPorCodigo())
    *===========================================================================
    PROCEDURE BOParaForm()
        LOCAL loc_oPagina, loc_cCodigo
        loc_oPagina = THIS.pgf_4c_Paginas.Page2
        loc_cCodigo = ALLTRIM(THIS.this_oBusinessObject.this_cCodigos)

        *-- Registro carregado: o codigo ja eh conhecido/valido, nao cabe
        *-- conferir duplicidade dele (ALTERAR/VISUALIZAR)
        THIS.this_cUltimoCodigoValidado = loc_cCodigo

        loc_oPagina.txt_4c__codigo.Value        = loc_cCodigo
        loc_oPagina.txt_4c__desc.Value          = THIS.this_oBusinessObject.this_cDescs
        loc_oPagina.obj_4c_Memo_utiliza.Value   = THIS.this_oBusinessObject.this_cUtilizas
        loc_oPagina.txt_4c__prazo.Value         = THIS.this_oBusinessObject.this_nPrazos
        loc_oPagina.opt_4c_InibirBloqueio.Value = IIF(THIS.this_oBusinessObject.this_nChkBlos = 2, 2, 1)
        loc_oPagina.opt_4c_Automatico.Value     = IIF(THIS.this_oBusinessObject.this_nAutos = 2, 2, 1)

        THIS.this_oBusinessObject.BuscarSubClasses(loc_cCodigo)
        THIS.this_oBusinessObject.BuscarDeptos(loc_cCodigo)
        THIS.VincularGradeSubClasses()
        THIS.VincularGradeDeptos()
    ENDPROC

    *===========================================================================
    * LimparCampos - Limpa a Page2 e cria cursores de detalhe vazios
    * (chamado por BtnIncluirClick, antes de ir para a Page2)
    *===========================================================================
    PROCEDURE LimparCampos()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c__codigo.Value        = ""
        loc_oPagina.txt_4c__desc.Value          = ""
        loc_oPagina.obj_4c_Memo_utiliza.Value   = ""
        loc_oPagina.txt_4c__prazo.Value         = 0
        loc_oPagina.opt_4c_InibirBloqueio.Value = 1
        loc_oPagina.opt_4c_Automatico.Value     = 2

        *-- Ficha nova: nenhum codigo conferido ainda (senao o 1o LostFocus
        *-- de uma inclusao com o MESMO codigo da anterior seria ignorado
        *-- pela guarda do ValidarCodigoLostFocus)
        THIS.this_cUltimoCodigoValidado = ""

        THIS.this_oBusinessObject.CriarCursoresVaziosDetalhe()
        THIS.VincularGradeSubClasses()
        THIS.VincularGradeDeptos()
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita/desabilita os campos da Page2 conforme o
    * modo (INCLUIR/ALTERAR = .T., VISUALIZAR = .F.). Equivalente ao
    * Pagina.Dados.Activate do legado (desabilita os OptionGroups e o
    * optAuto em CONSULTAR/EXCLUIR).
    *===========================================================================
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c__codigo.Enabled             = par_lHabilitar AND THIS.this_cModoAtual = "INCLUIR"
        loc_oPagina.txt_4c__desc.Enabled               = par_lHabilitar
        loc_oPagina.obj_4c_Memo_utiliza.Enabled        = par_lHabilitar
        loc_oPagina.txt_4c__prazo.Enabled              = par_lHabilitar
        loc_oPagina.opt_4c_InibirBloqueio.Enabled      = par_lHabilitar
        loc_oPagina.opt_4c_Automatico.Enabled          = par_lHabilitar
        loc_oPagina.opt_4c_Prioridade.Enabled          = par_lHabilitar
        loc_oPagina.opt_4c_PrevisaoAgendamento.Enabled = par_lHabilitar
        loc_oPagina.chk_4c_FollowUp.Enabled            = par_lHabilitar
        loc_oPagina.chk_4c_Abertura.Enabled            = par_lHabilitar
        loc_oPagina.chk_4c_Parecer.Enabled             = par_lHabilitar
        loc_oPagina.obj_4c_MemoTexto.Enabled           = par_lHabilitar
        loc_oPagina.grd_4c_SubClasses.ReadOnly         = !par_lHabilitar
        loc_oPagina.grd_4c_Deptos.ReadOnly              = !par_lHabilitar
        loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = par_lHabilitar
    ENDPROC

    *===========================================================================
    * VincularGradeSubClasses - Vincula grd_4c_SubClasses e os controles de
    * linha (MemoTexto/Check1-3/OptionGroup2-3) ao cursor_4c_SubClasses.
    * Chamado DEPOIS do cursor existir (regra #41 - ControlSource de cursor
    * inexistente derruba o Init).
    *===========================================================================
    PROTECTED PROCEDURE VincularGradeSubClasses()
        LOCAL loc_oPagina, loc_oGrid
        loc_oPagina = THIS.pgf_4c_Paginas.Page2
        loc_oGrid   = loc_oPagina.grd_4c_SubClasses

        loc_oGrid.ColumnCount = 3
        loc_oGrid.RecordSource = "cursor_4c_SubClasses"

        loc_oGrid.Column1.ControlSource = "cursor_4c_SubClasses.csubclas"
        loc_oGrid.Column2.ControlSource = "cursor_4c_SubClasses.nchkdess"
        loc_oGrid.Column3.ControlSource = "cursor_4c_SubClasses.autos1"

        loc_oGrid.Column1.Width = 250
        loc_oGrid.Column2.Width = 20
        loc_oGrid.Column3.Width = 15

        loc_oGrid.Column1.Header1.Caption = "Sub-Classifica" + CHR(231) + CHR(227) + "o"
        loc_oGrid.Column2.Header1.Caption = "P"
        loc_oGrid.Column3.Header1.Caption = "A"

        loc_oPagina.obj_4c_MemoTexto.ControlSource          = "cursor_4c_SubClasses.texto"
        loc_oPagina.chk_4c_FollowUp.ControlSource            = "cursor_4c_SubClasses.nchkfols"
        loc_oPagina.chk_4c_Abertura.ControlSource            = "cursor_4c_SubClasses.nchkabes"
        loc_oPagina.chk_4c_Parecer.ControlSource             = "cursor_4c_SubClasses.nchkpars"
        loc_oPagina.opt_4c_Prioridade.ControlSource          = "cursor_4c_SubClasses.nchkprios"
        loc_oPagina.opt_4c_PrevisaoAgendamento.ControlSource = "cursor_4c_SubClasses.nchkages"

        IF USED("cursor_4c_SubClasses")
            GO TOP IN cursor_4c_SubClasses
        ENDIF
        loc_oGrid.Refresh()
        THIS.AtualizarCamposSubClasseCorrente()
    ENDPROC

    *===========================================================================
    * VincularGradeDeptos - Vincula grd_4c_Deptos ao cursor_4c_Deptos.
    * Chamado DEPOIS do cursor existir (regra #41).
    *===========================================================================
    PROTECTED PROCEDURE VincularGradeDeptos()
        LOCAL loc_oGrid
        loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Deptos

        loc_oGrid.ColumnCount = 1
        loc_oGrid.RecordSource          = "cursor_4c_Deptos"
        loc_oGrid.Column1.ControlSource = "cursor_4c_Deptos.descricaos"
        loc_oGrid.Column1.Width         = 250
        loc_oGrid.Column1.Header1.Caption = "Departamentos"

        loc_oGrid.Refresh()
    ENDPROC

    *===========================================================================
    * SubClasseAfterRowColChange - ao navegar entre linhas do grd_4c_
    * SubClasses, repinta os controles de linha e refiltra o grd_4c_Deptos
    * pela sub-classificacao corrente (equivalente ao Gradei.AfterRowColChange
    * do legado)
    *===========================================================================
    PROCEDURE SubClasseAfterRowColChange(par_nColIndex)
        THIS.AtualizarCamposSubClasseCorrente()
    ENDPROC

    PROTECTED PROCEDURE AtualizarCamposSubClasseCorrente()
        LOCAL loc_oPagina, loc_cSubClas
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.obj_4c_MemoTexto.Refresh()
        loc_oPagina.chk_4c_FollowUp.Refresh()
        loc_oPagina.chk_4c_Abertura.Refresh()
        loc_oPagina.chk_4c_Parecer.Refresh()
        loc_oPagina.opt_4c_Prioridade.Refresh()
        loc_oPagina.opt_4c_PrevisaoAgendamento.Refresh()

        loc_cSubClas = ""
        IF USED("cursor_4c_SubClasses") AND !EOF("cursor_4c_SubClasses") AND RECCOUNT("cursor_4c_SubClasses") > 0
            loc_cSubClas = ALLTRIM(cursor_4c_SubClasses.csubclas)
        ENDIF

        IF USED("cursor_4c_Deptos")
            SELECT cursor_4c_Deptos
            SET FILTER TO ALLTRIM(csubclas) == loc_cSubClas
            GO TOP
        ENDIF
        loc_oPagina.grd_4c_Deptos.Refresh()
    ENDPROC

    *===========================================================================
    * BtnIncluirSubClasseClick / BtnExcluirSubClasseClick - botoes Inserir/
    * Delete do Gradei (sub-classificacoes)
    *===========================================================================
    PROCEDURE BtnIncluirSubClasseClick()
        LOCAL loc_cCodigo

        TRY
            loc_cCodigo = ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c__codigo.Value)

            IF EMPTY(loc_cCodigo)
                MsgAviso("Informe o c" + CHR(243) + "digo da classifica" + CHR(231) + CHR(227) + "o antes de incluir sub-classifica" + CHR(231) + CHR(245) + "es!")
            ELSE
                THIS.this_oBusinessObject.IncluirLinhaSubClasse(loc_cCodigo)
                THIS.pgf_4c_Paginas.Page2.grd_4c_SubClasses.Refresh()
                THIS.AtualizarCamposSubClasseCorrente()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtCla.BtnIncluirSubClasseClick")
        ENDTRY
    ENDPROC

    PROCEDURE BtnExcluirSubClasseClick()
        TRY
            IF !USED("cursor_4c_SubClasses") OR RECCOUNT("cursor_4c_SubClasses") = 0
                MsgAviso("N" + CHR(227) + "o h" + CHR(225) + " sub-classifica" + CHR(231) + CHR(227) + "o selecionada!")
            ELSE
                IF MsgConfirma("Confirma a exclus" + CHR(227) + "o desta sub-classifica" + CHR(231) + CHR(227) + "o?", "Confirmar Exclus" + CHR(227) + "o")
                    THIS.this_oBusinessObject.ExcluirLinhaSubClasse()
                    THIS.pgf_4c_Paginas.Page2.grd_4c_SubClasses.Refresh()
                    THIS.AtualizarCamposSubClasseCorrente()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtCla.BtnExcluirSubClasseClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnIncluirDeptoClick / BtnExcluirDeptoClick - botoes Command1/Command2
    * do Grid1 (departamentos da sub-classificacao corrente)
    *===========================================================================
    PROCEDURE BtnIncluirDeptoClick()
        LOCAL loc_cCodigo, loc_cSubClas

        TRY
            loc_cCodigo  = ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c__codigo.Value)
            loc_cSubClas = ""

            IF USED("cursor_4c_SubClasses") AND !EOF("cursor_4c_SubClasses") AND RECCOUNT("cursor_4c_SubClasses") > 0
                loc_cSubClas = ALLTRIM(cursor_4c_SubClasses.csubclas)
            ENDIF

            IF EMPTY(loc_cCodigo) OR EMPTY(loc_cSubClas)
                MsgAviso("Selecione uma sub-classifica" + CHR(231) + CHR(227) + "o antes de incluir departamentos!")
            ELSE
                THIS.this_oBusinessObject.IncluirLinhaDepto(loc_cCodigo, loc_cSubClas)
                THIS.pgf_4c_Paginas.Page2.grd_4c_Deptos.Refresh()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtCla.BtnIncluirDeptoClick")
        ENDTRY
    ENDPROC

    PROCEDURE BtnExcluirDeptoClick()
        TRY
            IF !USED("cursor_4c_Deptos") OR EOF("cursor_4c_Deptos")
                MsgAviso("N" + CHR(227) + "o h" + CHR(225) + " departamento selecionado!")
            ELSE
                THIS.this_oBusinessObject.ExcluirLinhaDepto()
                THIS.pgf_4c_Paginas.Page2.grd_4c_Deptos.Refresh()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtCla.BtnExcluirDeptoClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ValidarDepartamentoGradeExec - Valid da celula "Departamentos" do
    * grd_4c_Deptos (TextBoxDepartamentoAtCla_4c -> textboxgridlookup.PRG).
    * Legado: fwBuscaExt contra SigCdDpt (campo Descricaos); grava a
    * descricao na celula e o Codigos escolhido em CodDep.
    *===========================================================================
    PROCEDURE ValidarDepartamentoGradeExec(par_oTxt)
        LOCAL loc_cValor, loc_oBusca

        TRY
            loc_cValor = ALLTRIM(par_oTxt.Value)

            IF !EMPTY(loc_cValor)
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                    "SigCdDpt", "cursor_4c_BuscaDepto", "Descricaos", loc_cValor, ;
                    "Sele" + CHR(231) + CHR(227) + "o")

                IF VARTYPE(loc_oBusca) = "O"
                    IF !loc_oBusca.this_lAchouRegistro
                        loc_oBusca.mAddColuna("Descricaos", "", "Depto")
                        loc_oBusca.Show()
                    ENDIF

                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDepto")
                        par_oTxt.Value = ALLTRIM(cursor_4c_BuscaDepto.Descricaos)
                        IF USED("cursor_4c_Deptos")
                            SELECT cursor_4c_Deptos
                            REPLACE coddep WITH cursor_4c_BuscaDepto.Codigos, ;
                                    descricaos WITH ALLTRIM(cursor_4c_BuscaDepto.Descricaos)
                        ENDIF
                    ELSE
                        par_oTxt.Value = ""
                        IF USED("cursor_4c_Deptos")
                            SELECT cursor_4c_Deptos
                            REPLACE coddep WITH "", descricaos WITH ""
                        ENDIF
                    ENDIF

                    loc_oBusca.Release()
                ENDIF

                IF USED("cursor_4c_BuscaDepto")
                    USE IN cursor_4c_BuscaDepto
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtCla.ValidarDepartamentoGradeExec")
        ENDTRY

        RETURN .T.
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Confirma a gravacao do cabecalho e das linhas de
    * sub-classificacao/departamento (Grupo_Salva.Salva no legado)
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_oPagina, loc_cCodigo, loc_lProsseguir, loc_lTemSubClasse
        LOCAL loc_nQtde, loc_nAutos1, loc_nRecNo

        TRY
            loc_oPagina     = THIS.pgf_4c_Paginas.Page2
            loc_cCodigo     = ALLTRIM(loc_oPagina.txt_4c__codigo.Value)
            loc_lProsseguir = .T.

            *--------------------------------------------------------------
            * 1) Codigo obrigatorio
            *    Legado: If IsEmpty(get_codigo.value) -> msg + setfocus
            *--------------------------------------------------------------
            IF EMPTY(loc_cCodigo)
                MsgAviso("C" + CHR(243) + "digo de Classifica" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lido !!")
                IF loc_oPagina.txt_4c__codigo.Enabled
                    loc_oPagina.txt_4c__codigo.SetFocus()
                ENDIF
                loc_lProsseguir = .F.
            ENDIF

            *--------------------------------------------------------------
            * 2) Codigo DUPLICADO
            *    Legado: Count To lnNreg1 For crClas.codigos == upper(
            *    get_codigo.Value) / if lnNreg1 > 1 -> "ja cadastrado".
            *    crClas eh o DISTINCT de SigCdScl por codigos e no INSERIR
            *    recebe um Append Blank que o ControlSource preenche com o
            *    codigo digitado; por isso ">1" = o codigo JA EXISTE na
            *    tabela. No ALTERAR a linha corrente eh a propria (count=1)
            *    e a checagem nunca dispara - logo vale so no INCLUIR.
            *--------------------------------------------------------------
            IF loc_lProsseguir AND THIS.this_cModoAtual = "INCLUIR"
                loc_nQtde = THIS.this_oBusinessObject.ContarPorCodigo(loc_cCodigo)

                IF loc_nQtde < 0
                    *-- Consulta falhou (o BO ja exibiu o erro): nao gravar
                    loc_lProsseguir = .F.
                ELSE
                    IF loc_nQtde > 0
                        MsgAviso("C" + CHR(243) + "digo de Classifica" + CHR(231) + CHR(227) + "o j" + CHR(225) + " cadastrado!!")
                        loc_lProsseguir = .F.
                    ENDIF
                ENDIF
            ENDIF

            *--------------------------------------------------------------
            * 3) AUTOMATICO de cabecalho: so UMA classificacao pode ser a
            *    automatica (usada pela tela de atendimento).
            *    Legado: Select * from SigCdSCl Where autos = 1 And
            *    codigos <> '<codigo>' / If Reccount(..)>0 And
            *    optAuto.Value = 1 -> msg + setfocus optAuto.option2
            *--------------------------------------------------------------
            IF loc_lProsseguir AND loc_oPagina.opt_4c_Automatico.Value = 1
                loc_nQtde = THIS.this_oBusinessObject.ContarOutrosAutomaticos(loc_cCodigo)

                IF loc_nQtde < 0
                    loc_lProsseguir = .F.
                ELSE
                    IF loc_nQtde > 0
                        MsgAviso("J" + CHR(225) + " existe registro com c" + CHR(243) + "digo autom" + CHR(225) + "tico!")
                        IF loc_oPagina.opt_4c_Automatico.Enabled
                            loc_oPagina.opt_4c_Automatico.SetFocus()
                        ENDIF
                        loc_lProsseguir = .F.
                    ENDIF
                ENDIF
            ENDIF

            *--------------------------------------------------------------
            * 4) Pelo menos UMA sub-classificacao
            *    Legado: count to lnclass / If lnclass = 0 -> msg + setfocus
            *    Inserir. As linhas com csubclas vazio sao descartadas pelo
            *    legado antes da contagem ("If IsEmpty(csubclas) delete"),
            *    o mesmo criterio do SCAN de SigAtClaBO.SalvarSubClasses().
            *--------------------------------------------------------------
            IF loc_lProsseguir
                loc_lTemSubClasse = .F.

                IF USED("cursor_4c_SubClasses")
                    loc_nRecNo = RECNO("cursor_4c_SubClasses")
                    SELECT cursor_4c_SubClasses
                    SCAN FOR !DELETED() AND !EMPTY(ALLTRIM(csubclas))
                        loc_lTemSubClasse = .T.
                        EXIT
                    ENDSCAN
                    THIS.ReporPonteiroSubClasses(loc_nRecNo)
                ENDIF

                IF !loc_lTemSubClasse
                    MsgAviso("Sub-Classifica" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida !!, Necess" + CHR(225) + "rio pelo menos uma Sub-Classifica" + CHR(231) + CHR(227) + "o")
                    IF loc_oPagina.cmd_4c_IncluirSub.Enabled
                        loc_oPagina.cmd_4c_IncluirSub.SetFocus()
                    ENDIF
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            *--------------------------------------------------------------
            * 5) AUTOMATICO de sub-classificacao (autos1): so UMA linha da
            *    classificacao pode estar marcada.
            *    Legado: SCAN IF codigos = get_codigo.Value / IF AUTOS1=1 ->
            *    lnchecked+1 / IF lnchecked > 1 -> msg + RETURN 0.
            *    O cursor_4c_SubClasses ja contem SO as linhas deste
            *    codigo, entao o IF de codigos eh implicito.
            *--------------------------------------------------------------
            IF loc_lProsseguir AND USED("cursor_4c_SubClasses")
                loc_nAutos1 = 0
                loc_nRecNo  = RECNO("cursor_4c_SubClasses")

                SELECT cursor_4c_SubClasses
                SCAN FOR !DELETED() AND !EMPTY(ALLTRIM(csubclas))
                    IF autos1 = 1
                        loc_nAutos1 = loc_nAutos1 + 1
                    ENDIF
                ENDSCAN
                THIS.ReporPonteiroSubClasses(loc_nRecNo)

                IF loc_nAutos1 > 1
                    MsgAviso("J" + CHR(225) + " existe registro de sub-classe com c" + CHR(243) + "digo autom" + CHR(225) + "tico!")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            *--------------------------------------------------------------
            * 6) Gravacao: cabecalho + linhas de sub-classificacao +
            *    linhas de departamento
            *--------------------------------------------------------------
            IF loc_lProsseguir
                THIS.FormParaBO()

                IF THIS.this_oBusinessObject.Salvar()
                    loc_cCodigo = ALLTRIM(THIS.this_oBusinessObject.this_cCodigos)

                    IF THIS.this_oBusinessObject.SalvarSubClasses(loc_cCodigo) AND THIS.this_oBusinessObject.SalvarDeptos(loc_cCodigo)
                        MsgInfo("Registro salvo com sucesso!", "Confirmar")
                        THIS.AlternarPagina(1)
                    ENDIF
                ELSE
                    IF !THIS.this_oBusinessObject.this_lErroExibido
                        MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel gravar o registro.", "Confirmar")
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "FormSigAtCla.BtnSalvarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ReporPonteiroSubClasses - Devolve o ponteiro do cursor_4c_SubClasses ao
    * registro recebido. SCAN/COUNT movem o ponteiro, e a LINHA CORRENTE do
    * cursor eh o que o grd_4c_SubClasses exibe como selecionada e o que os
    * controles de linha (MemoTexto/Check1-3/OptionGroup2-3) leem pelo
    * ControlSource: contar sem repor pula a selecao do usuario para a ultima
    * linha e troca o conteudo dos campos de detalhe.
    *===========================================================================
    *===========================================================================
    * PosicionarFocoInicial - Da o foco ao campo que o legado escolhe ao
    * entrar na pagina de Dados (Pagina.Lista.Grupo_op.Click, Do Case):
    *   INSERIR               -> get_codigo
    *   ALTERAR               -> get_desc
    *   CONSULTAR / EXCLUIR   -> Grupo_Salva.Salva (aqui cmd_4c_Confirmar)
    * Chamado DEPOIS de AlternarPagina(2): SetFocus em controle de pagina
    * inativa nao pega. Controle desabilitado nao aceita foco - por isso
    * cada ramo confere .Enabled antes (em VISUALIZAR o Confirmar esta
    * desabilitado, e ai o foco fica onde o VFP puser).
    *===========================================================================
    PROTECTED PROCEDURE PosicionarFocoInicial()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        TRY
            DO CASE
                CASE THIS.this_cModoAtual = "INCLUIR"
                    IF loc_oPagina.txt_4c__codigo.Enabled
                        loc_oPagina.txt_4c__codigo.SetFocus()
                    ENDIF

                CASE THIS.this_cModoAtual = "ALTERAR"
                    IF loc_oPagina.txt_4c__desc.Enabled
                        loc_oPagina.txt_4c__desc.SetFocus()
                    ENDIF

                CASE THIS.this_cModoAtual = "VISUALIZAR"
                    IF loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled
                        loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar.SetFocus()
                    ENDIF
            ENDCASE
        CATCH TO loc_oErro
            *-- Regra #9: CATCH nunca silencioso. Falhar o foco nao impede
            *-- usar a ficha, entao o aviso eh informativo e o fluxo segue.
            MsgAviso("N" + CHR(227) + "o foi poss" + CHR(237) + "vel posicionar o foco: " + loc_oErro.Message)
        ENDTRY
    ENDPROC

    PROTECTED PROCEDURE ReporPonteiroSubClasses(par_nRecNo)
        IF USED("cursor_4c_SubClasses") AND VARTYPE(par_nRecNo) = "N"
            IF BETWEEN(par_nRecNo, 1, RECCOUNT("cursor_4c_SubClasses"))
                GO par_nRecNo IN cursor_4c_SubClasses
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Cancela a edicao e volta para a Lista (Grupo_Salva.
    * Cancelar no legado)
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        THIS.AlternarPagina(1)
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * Percorre Pages de PageFrames e Controls de Containers
    *===========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto, loc_nP

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                IF PEMSTATUS(loc_oObjeto, "Visible", 5)
                    loc_oObjeto.Visible = .T.
                ENDIF

                IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
                    FOR loc_nP = 1 TO loc_oObjeto.PageCount
                        THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
                    ENDFOR
                ENDIF

                IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
                    THIS.TornarControlesVisiveis(loc_oObjeto)
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *===========================================================================
    * Destroy - Finaliza o formulario
    *===========================================================================
    PROCEDURE Destroy()
        RETURN DODEFAULT()
    ENDPROC

ENDDEFINE
