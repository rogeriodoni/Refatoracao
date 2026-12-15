*==============================================================================
* FormSIGFIRLG.prg - Formulario de Cadastro de Relatorio Gerencial
* Migrado de: SIGFIRLG.SCX (frmcadastro)
*==============================================================================

DEFINE CLASS FormSIGFIRLG AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
    Height      = 600
    Width       = 1000
    Caption     = "Relat" + CHR(243) + "rio Gerencial"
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
            THIS.this_oBusinessObject = CREATEOBJECT("SIGFIRLGBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SIGFIRLGBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSIGFIRLG.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
                THIS.pgf_4c_Paginas.Visible = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar FormSIGFIRLG:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSIGFIRLG.InicializarForm")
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
    * ConfigurarPaginaLista - Configura Page1 com Grid e botoes CRUD completos
    * Colunas do grid: imps, ordems, descrs, fixos (cursor_4c_Dados do SIGFIRLGBO.Buscar)
    * Legado: pfSqlTabela(1).pColuna('Imps',...,'Impressora',160,.t.) / ('ordems',...,'Ordem',80,.t.)
    *         / ('descrs',...,'Descricao',337,.t.) / (Iif(nfixos=1,'SIM','NAO'),...,'Fixo',50,.t.)
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado)
        *-- Original: Top=1. Com compensacao +29: Top=31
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

        *-- Container Botoes CRUD (Grupo_op no legado: Left=538, Top=-1, Width=389, Height=85)
        *-- Canonico: Left=542, Top=29 (-1+29 compensacao), Width=390, Height=85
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

        *-- Container Saida - PADRAO CANONICO (prevalece sobre legado - CLAUDE.md regra #10)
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

        *-- Grid de listagem (legado: pColuna Imps/160, ordems/80, descrs/337, fixo-calc/50)
        *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
        *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
        loc_oPagina.grd_4c_Lista.ColumnCount = 4
        WITH loc_oPagina.grd_4c_Lista
            .Top                = 117
            .Left               = 26
            .Width              = 880
            .Height             = 498
            .FontName           = "Verdana"
            .FontSize           = 8
            .ForeColor          = RGB(90, 90, 90)
            .BackColor          = RGB(255, 255, 255)
            .GridLineColor      = RGB(238, 238, 238)
            .HighlightBackColor = RGB(255, 255, 255)
            .HighlightForeColor = RGB(15, 41, 104)
            .HighlightStyle     = 2
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .RowHeight          = 16
            .ScrollBars         = 2
            .GridLines          = 3
            .Visible            = .T.
        ENDWITH
        BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * CarregarLista - Carrega dados no grid da Page1
    * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
    * OBRIGATORIO: RecordSource FORA do WITH (Problema 36)
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid
        loc_lResultado = .F.

        TRY
            IF !THIS.this_oBusinessObject.Buscar("")
                loc_lResultado = .F.
            ELSE
                loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH per Problema 36)
                loc_oGrid.ColumnCount = 4
                loc_oGrid.RecordSource = "cursor_4c_Dados"

                *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.imps"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.ordems"
                loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.descrs"
                loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.fixos"

                loc_oGrid.Column1.Width = 160
                loc_oGrid.Column2.Width = 80
                loc_oGrid.Column3.Width = 337
                loc_oGrid.Column4.Width = 50

                *-- PROBLEMA 2/32: Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
                loc_oGrid.Column1.Header1.Caption = "Impressora"
                loc_oGrid.Column2.Header1.Caption = "Ordem"
                loc_oGrid.Column3.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
                loc_oGrid.Column4.Header1.Caption = "Fixo"

                THIS.FormatarGridLista(loc_oGrid)
                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSIGFIRLG.CarregarLista")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
    * Ao voltar para Page1, recarrega a lista
    * CLAUDE.md regra #40: AjustarBotoesPorModo() mora no FUNIL, nao em cada botao -
    * senao quem desabilita ao ENTRAR em edicao nunca reabilita ao VOLTAR para a lista.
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

                THIS.AjustarBotoesPorModo()

                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
                "FormSIGFIRLG.AlternarPagina")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Habilita os 5 botoes CRUD da Lista apenas em modo LISTA
    * Chamado pelo funil AlternarPagina() - CLAUDE.md regra #40
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oBotoes, loc_lHabilitarLista

        TRY
            loc_oBotoes = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
            loc_lHabilitarLista = (THIS.this_cModoAtual == "LISTA")

            loc_oBotoes.cmd_4c_Incluir.Enabled    = loc_lHabilitarLista
            loc_oBotoes.cmd_4c_Visualizar.Enabled = loc_lHabilitarLista
            loc_oBotoes.cmd_4c_Alterar.Enabled    = loc_lHabilitarLista
            loc_oBotoes.cmd_4c_Excluir.Enabled    = loc_lHabilitarLista
            loc_oBotoes.cmd_4c_Buscar.Enabled     = loc_lHabilitarLista
        CATCH TO loException
            MostrarErro("Erro ao ajustar bot" + CHR(245) + "es:" + CHR(13) + loException.Message, ;
                "FormSIGFIRLG.AjustarBotoesPorModo")
        ENDTRY
    ENDPROC

    *===========================================================================
    * FormParaBO - Transfere os campos da Page2 para as propriedades do BO
    * Mapeamento DIRETO de OptionGroup.Value para nfixos/nrecebes (sem +1/-1,
    * conforme ControlSource do legado - ver comentarios em ConfigurarPaginaDados)
    *===========================================================================
    PROCEDURE FormParaBO()
        LOCAL loc_oPagina

        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        THIS.this_oBusinessObject.this_cImps     = ALLTRIM(loc_oPagina.cbo_4c_Impressora.Value)
        THIS.this_oBusinessObject.this_nOrdems   = loc_oPagina.txt_4c_Ordem.Value
        THIS.this_oBusinessObject.this_cDescrs   = ALLTRIM(loc_oPagina.txt_4c_Descricao.Value)
        THIS.this_oBusinessObject.this_nNfixos   = loc_oPagina.opt_4c_Fixo.Value
        THIS.this_oBusinessObject.this_nNrecebes = loc_oPagina.opt_4c_Recebimento.Value
        THIS.this_oBusinessObject.this_cTexto    = loc_oPagina.edt_4c_TextoFinanciamento.Value
        THIS.this_oBusinessObject.this_cTextor   = loc_oPagina.edt_4c_TextoRecebimento.Value
    ENDPROC

    *===========================================================================
    * BOParaForm - Transfere as propriedades do BO para os campos da Page2
    *===========================================================================
    PROCEDURE BOParaForm()
        LOCAL loc_oPagina

        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.cbo_4c_Impressora.Value      = PADR(ALLTRIM(THIS.this_oBusinessObject.this_cImps), 12)
        loc_oPagina.txt_4c_Ordem.Value            = THIS.this_oBusinessObject.this_nOrdems
        loc_oPagina.txt_4c_Descricao.Value        = ALLTRIM(THIS.this_oBusinessObject.this_cDescrs)
        loc_oPagina.opt_4c_Fixo.Value              = IIF(THIS.this_oBusinessObject.this_nNfixos = 1, 1, 2)
        loc_oPagina.opt_4c_Recebimento.Value       = IIF(THIS.this_oBusinessObject.this_nNrecebes = 1, 1, 2)
        loc_oPagina.edt_4c_TextoFinanciamento.Value = NVL(THIS.this_oBusinessObject.this_cTexto, "")
        loc_oPagina.edt_4c_TextoRecebimento.Value   = NVL(THIS.this_oBusinessObject.this_cTextor, "")
    ENDPROC

    *===========================================================================
    * LimparCampos - Reseta os campos da Page2 para o estado vazio (modo INCLUIR)
    *===========================================================================
    PROCEDURE LimparCampos()
        LOCAL loc_oPagina

        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.cbo_4c_Impressora.Value         = ""
        loc_oPagina.txt_4c_Ordem.Value               = 0
        loc_oPagina.txt_4c_Descricao.Value           = ""
        loc_oPagina.opt_4c_Fixo.Value                 = 2
        loc_oPagina.opt_4c_Recebimento.Value          = 2
        loc_oPagina.edt_4c_TextoFinanciamento.Value   = ""
        loc_oPagina.edt_4c_TextoRecebimento.Value     = ""
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita/desabilita os campos editaveis da Page2
    * Legado (comportamento.json - EdtTxtFinanc.When / EdtTxtRec.When):
    *   return(inlist(thisform.pcescolha,'INSERIR','ALTERAR'))
    * -> campos editaveis apenas em INCLUIR/ALTERAR; somente leitura em VISUALIZAR
    *===========================================================================
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPagina

        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.cbo_4c_Impressora.Enabled        = par_lHabilitar
        loc_oPagina.txt_4c_Ordem.Enabled              = par_lHabilitar
        loc_oPagina.txt_4c_Descricao.Enabled          = par_lHabilitar
        loc_oPagina.opt_4c_Fixo.Enabled                = par_lHabilitar
        loc_oPagina.opt_4c_Recebimento.Enabled         = par_lHabilitar
        loc_oPagina.edt_4c_TextoFinanciamento.Enabled  = par_lHabilitar
        loc_oPagina.edt_4c_TextoRecebimento.Enabled    = par_lHabilitar
    ENDPROC

    *===========================================================================
    * BtnIncluirClick - Prepara o BO e o form para incluir um novo registro
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        TRY
            THIS.this_oBusinessObject.NovoRegistro()
            THIS.LimparCampos()
            THIS.this_cModoAtual = "INCLUIR"
            THIS.HabilitarCampos(.T.)
            THIS.AlternarPagina(2)
        CATCH TO loException
            MostrarErro("Erro ao incluir registro:" + CHR(13) + loException.Message, ;
                "FormSIGFIRLG.BtnIncluirClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnAlterarClick - Carrega o registro selecionado na grade para alteracao
    *===========================================================================
    PROCEDURE BtnAlterarClick()
        LOCAL loc_cCidChaves

        TRY
            IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados")
                MsgAviso("Selecione um registro para alterar!")
            ELSE
                SELECT cursor_4c_Dados
                loc_cCidChaves = ALLTRIM(cursor_4c_Dados.cidchaves)

                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidChaves)
                    THIS.this_oBusinessObject.EditarRegistro()
                    THIS.BOParaForm()
                    THIS.this_cModoAtual = "ALTERAR"
                    THIS.HabilitarCampos(.T.)
                    THIS.AlternarPagina(2)
                ELSE
                    MsgErro("Registro n" + CHR(227) + "o encontrado!", "Erro")
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao alterar registro:" + CHR(13) + loException.Message, ;
                "FormSIGFIRLG.BtnAlterarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnVisualizarClick - Carrega o registro selecionado na grade somente leitura
    * Tambem acionado por DblClick no grid (ver BINDEVENT em ConfigurarPaginaLista)
    *===========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_cCidChaves

        TRY
            IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados")
                MsgAviso("Selecione um registro para visualizar!")
            ELSE
                SELECT cursor_4c_Dados
                loc_cCidChaves = ALLTRIM(cursor_4c_Dados.cidchaves)

                IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidChaves)
                    THIS.BOParaForm()
                    THIS.this_cModoAtual = "VISUALIZAR"
                    THIS.HabilitarCampos(.F.)
                    THIS.AlternarPagina(2)
                ELSE
                    MsgErro("Registro n" + CHR(227) + "o encontrado!", "Erro")
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao visualizar registro:" + CHR(13) + loException.Message, ;
                "FormSIGFIRLG.BtnVisualizarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnExcluirClick - Exclui o registro selecionado na grade (apos confirmacao)
    * Legado (Grupo_op.Click, opcao=4): bloqueia exclusao se a Ordem estiver
    * referenciada em SigFiNal.nrelgers - validacao transcrita em
    * SIGFIRLGBO.ExecutarExclusao(). CLAUDE.md regra #20: sem ELSE - o BO ja exibe.
    *===========================================================================
    PROCEDURE BtnExcluirClick()
        LOCAL loc_cCidChaves

        TRY
            IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados")
                MsgAviso("Selecione um registro para excluir!")
            ELSE
                IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do registro selecionado?", "Confirmar")
                    SELECT cursor_4c_Dados
                    loc_cCidChaves = ALLTRIM(cursor_4c_Dados.cidchaves)

                    IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidChaves)
                        IF THIS.this_oBusinessObject.Excluir()
                            MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!", "Confirmar")
                            THIS.CarregarLista()
                        ELSE
                            IF !THIS.this_oBusinessObject.this_lErroExibido
                                MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel excluir o registro.", "Confirmar")
                            ENDIF
                        ENDIF
                    ELSE
                        MsgErro("Registro n" + CHR(227) + "o encontrado!", "Erro")
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao excluir registro:" + CHR(13) + loException.Message, ;
                "FormSIGFIRLG.BtnExcluirClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnBuscarClick - Entra no modo BUSCAR (legado: Grupo_op.Procurar)
    * Legado (dump: Get_ordem.plprocurar = .T. - UNICO campo marcado para busca):
    * so a Ordem e usada como criterio; os demais campos ficam desabilitados.
    * A consulta propriamente dita e executada pelo Confirmar (legado: msv_procurar).
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        TRY
            THIS.LimparCampos()
            THIS.this_cModoAtual = "BUSCAR"
            THIS.HabilitarCampos(.F.)
            THIS.pgf_4c_Paginas.Page2.txt_4c_Ordem.Enabled = .T.
            THIS.AjustarBotoesPorModo()
            THIS.AlternarPagina(2)
            THIS.pgf_4c_Paginas.Page2.txt_4c_Ordem.SetFocus()
        CATCH TO loException
            MostrarErro("Erro ao preparar busca:" + CHR(13) + loException.Message, ;
                "FormSIGFIRLG.BtnBuscarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario (legado: Grupo_Saida.Sair)
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Confirma a operacao atual (legado: Grupo_Salva.Salva.Click)
    * - Modo BUSCAR: filtra o grid da Lista pela Ordem digitada (legado: msv_procurar
    *   so age se Get_ordem nao estiver vazio) e volta para a Lista.
    * - Modo INCLUIR/ALTERAR: THIS.FormParaBO() + Salvar() (BO.ValidarDados() ja
    *   transcreve a checagem de duplicidade Impressora+Ordem do legado).
    * CLAUDE.md regra #20: sem ELSE no caminho de sucesso - o BO ja exibe a falha.
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_oPg2, loc_oGrid, loc_nOrdem, loc_cFiltro

        TRY
            loc_oPg2 = THIS.pgf_4c_Paginas.Page2

            IF THIS.this_cModoAtual == "BUSCAR"
                loc_nOrdem  = loc_oPg2.txt_4c_Ordem.Value
                loc_cFiltro = IIF(EMPTY(loc_nOrdem), "", "ordems = " + FormatarNumeroSQL(loc_nOrdem, 0))

                IF THIS.this_oBusinessObject.Buscar(loc_cFiltro)
                    loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                    *-- Re-bind completo (Problema 41/48): RecordSource reseta
                    *-- ControlSource/Headers, por isso o bloco e repetido aqui
                    *-- igual ao de CarregarLista().
                    loc_oGrid.ColumnCount  = 4
                    loc_oGrid.RecordSource = "cursor_4c_Dados"

                    loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.imps"
                    loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.ordems"
                    loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.descrs"
                    loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.fixos"

                    loc_oGrid.Column1.Width = 160
                    loc_oGrid.Column2.Width = 80
                    loc_oGrid.Column3.Width = 337
                    loc_oGrid.Column4.Width = 50

                    loc_oGrid.Column1.Header1.Caption = "Impressora"
                    loc_oGrid.Column2.Header1.Caption = "Ordem"
                    loc_oGrid.Column3.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
                    loc_oGrid.Column4.Header1.Caption = "Fixo"

                    THIS.FormatarGridLista(loc_oGrid)
                ENDIF

                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual           = "LISTA"
                THIS.AjustarBotoesPorModo()
            ELSE
                IF INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
                    THIS.FormParaBO()

                    IF THIS.this_oBusinessObject.Salvar()
                        MsgInfo("Registro salvo com sucesso!", "Confirmar")
                        THIS.AlternarPagina(1)
                    ELSE
                        IF !THIS.this_oBusinessObject.this_lErroExibido
                            MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel gravar o registro.", "Confirmar")
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao salvar registro:" + CHR(13) + loException.Message, ;
                "FormSIGFIRLG.BtnSalvarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Cancela a operacao atual e retorna para a Lista
    * (legado: Grupo_Salva.Cancelar.Click -> mAtivapagina1)
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        THIS.this_cModoAtual = "LISTA"
        THIS.AlternarPagina(1)
    ENDPROC

    *===========================================================================
    * FormatarGridLista - Formata visual do grid de lista (FontName/FontSize)
    *===========================================================================
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        TRY
            WITH par_oGrid
                .FontName = "Tahoma"
                .FontSize = 8
            ENDWITH
        CATCH TO loException
            MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
                "FormSIGFIRLG.FormatarGridLista")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - Campos da Page2 (Dados): Impressora, Ordem,
    * Descricao, Fixo, Texto Financiamento, Texto Recebimento, Recebimento.
    * Sem lookup (Cmb_Imp e combobox de itens fixos, nao busca em tabela).
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Cabecalho cinza (identico ao da pagina Lista) - CLAUDE.md regra #11
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top           = 29
            .Left          = 0
            .Width         = THIS.Width
            .Height        = 80
            .BackColor     = RGB(100, 100, 100)
            .BorderWidth   = 0
            .SpecialEffect = 0
            .Visible       = .T.

            .AddObject("lbl_4c_Sombra", "Label")
            WITH .lbl_4c_Sombra
                .Caption   = THIS.Caption
                .Top       = 15
                .Left      = 10
                .Width     = THIS.Width
                .Height    = 40
                .FontName  = "Tahoma"
                .FontSize  = 16
                .FontBold  = .T.
                .ForeColor = RGB(0, 0, 0)
                .BackStyle = 0
                .AutoSize  = .F.
                .Visible   = .T.
            ENDWITH

            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Caption   = THIS.Caption
                .Top       = 18
                .Left      = 10
                .Width     = THIS.Width
                .Height    = 46
                .FontName  = "Tahoma"
                .FontSize  = 16
                .FontBold  = .T.
                .ForeColor = RGB(255, 255, 255)
                .BackStyle = 0
                .AutoSize  = .F.
                .Visible   = .T.
            ENDWITH
        ENDWITH

        *-- Container BotoesAcao (Grupo_Salva legado: Left=819, Top=9, Width=160, Height=85)
        *-- Com compensacao PageFrame +29: Top=33 (4+29), Left=842
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 33
            .Left        = 842
            .Width       = 160
            .Height      = 85
            .BackStyle = 1
            .BackColor   = RGB(255, 255, 255)
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Confirmar (Salva no legado, Left=5)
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

        *-- Botao Cancelar (Left=80)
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

        *-- Label Impressora (Say6) + ComboBox Impressora (Cmb_Imp)
        *-- Legado: Say6.Top=101,Left=171 / Cmb_Imp.Top=97,Left=251,Width=105,Height=24
        *-- Cmb_Imp.RowSourceType=0: itens fixos populados via AddItem no Init legado
        loc_oPagina.AddObject("lbl_4c_Impressora", "Label")
        WITH loc_oPagina.lbl_4c_Impressora
            .Caption   = "Impressora :"
            .Top       = 130
            .Left      = 171
            .Width     = 75
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("cbo_4c_Impressora", "ComboBox")
        WITH loc_oPagina.cbo_4c_Impressora
            .RowSourceType = 0
            .Top           = 126
            .Left          = 251
            .Width         = 105
            .Height        = 24
            .FontName      = "Verdana"
            .FontSize      = 8
            .TabIndex      = 1
            .Value         = ""
            .Visible       = .T.
            .Clear
            .AddItem("DATAREGIS   ")
            .AddItem("SWEDA       ")
            .AddItem("BEMATECH    ")
            .AddItem("BEMA8501    ")
            .AddItem("NDATAREGIS  ")
            .AddItem("EPSON       ")
            .AddItem("DARUMA      ")
            .AddItem("NSWEDA      ")
            .AddItem("Em Branco   ")
        ENDWITH

        *-- Label Ordem (Say1) + TextBox Ordem (Get_ordem)
        *-- Legado: Say1.Top=127,Left=198 / Get_ordem.Top=124,Left=251,Width=24,InputMask="99"
        loc_oPagina.AddObject("lbl_4c_Ordem", "Label")
        WITH loc_oPagina.lbl_4c_Ordem
            .Caption   = "Ordem :"
            .Top       = 156
            .Left      = 198
            .Width     = 48
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Ordem", "TextBox")
        WITH loc_oPagina.txt_4c_Ordem
            .Top       = 153
            .Left      = 251
            .Width     = 24
            .Height    = 23
            .FontName  = "Verdana"
            .FontSize  = 8
            .InputMask = "99"
            .TabIndex  = 2
            .Value     = 0
            .Visible   = .T.
        ENDWITH

        *-- Label Descricao (Say2) + TextBox Descricao (Get_descr)
        *-- Legado: Say2.Top=152,Left=181 / Get_descr.Top=149,Left=251,Width=360 (descrs char(50))
        loc_oPagina.AddObject("lbl_4c_Descricao", "Label")
        WITH loc_oPagina.lbl_4c_Descricao
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o :"
            .Top       = 181
            .Left      = 181
            .Width     = 65
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
        WITH loc_oPagina.txt_4c_Descricao
            .Top       = 178
            .Left      = 251
            .Width     = 360
            .Height    = 23
            .FontName  = "Verdana"
            .FontSize  = 8
            .MaxLength = 50
            .TabIndex  = 3
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Label Fixo (Say3) + OptionGroup Fixo (Opc_fixo)
        *-- Legado ControlSource: crSigFiRlg.nfixos - mapeamento DIRETO na coluna (sem +1/-1)
        *-- Option1="Sim" (Value=1=nfixos SIM) / Option2="Nao" (Value=2=nfixos NAO), conforme
        *-- Init legado: Iif(CrSigFiRlg.nfixos=1,'SIM','NAO')
        loc_oPagina.AddObject("lbl_4c_Fixo", "Label")
        WITH loc_oPagina.lbl_4c_Fixo
            .Caption   = "Fixo :"
            .Top       = 209
            .Left      = 214
            .Width     = 32
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("opt_4c_Fixo", "OptionGroup")
        WITH loc_oPagina.opt_4c_Fixo
            .ButtonCount = 2
            .Top         = 204
            .Left        = 251
            .Width       = 93
            .Height      = 23
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 4
            .Value       = 2
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.opt_4c_Fixo.Buttons(1)
            .Caption   = "Sim"
            .Left      = 5
            .Top       = 3
            .AutoSize  = .T.
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
        ENDWITH
        WITH loc_oPagina.opt_4c_Fixo.Buttons(2)
            .Caption   = "N" + CHR(227) + "o"
            .Left      = 47
            .Top       = 3
            .AutoSize  = .T.
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
        ENDWITH

        *-- Label Texto Financiamento (Say4) + EditBox (EdtTxtFinanc)
        *-- Legado: Say4.Top=203,Left=119 / EdtTxtFinanc.Top=200,Left=251,Width=363,Height=107
        *-- ControlSource legado: crSigFiRlg.Texto (memo) - When: INSERIR/ALTERAR (regra em HabilitarCampos)
        loc_oPagina.AddObject("lbl_4c_TextoFinanciamento", "Label")
        WITH loc_oPagina.lbl_4c_TextoFinanciamento
            .Caption   = "Texto Financiamento :"
            .Top       = 232
            .Left      = 119
            .Width     = 127
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("edt_4c_TextoFinanciamento", "EditBox")
        WITH loc_oPagina.edt_4c_TextoFinanciamento
            .Top       = 229
            .Left      = 251
            .Width     = 363
            .Height    = 107
            .FontName  = "Courier New"
            .TabIndex  = 5
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Label Texto Recebimento (Say5) + EditBox (EdtTxtRec)
        *-- Legado: Say5.Top=313,Left=127 / EdtTxtRec.Top=310,Left=251,Width=363,Height=107
        *-- ControlSource legado: crSigFiRlg.Textor (memo) - When: INSERIR/ALTERAR (regra em HabilitarCampos)
        loc_oPagina.AddObject("lbl_4c_TextoRecebimento", "Label")
        WITH loc_oPagina.lbl_4c_TextoRecebimento
            .Caption   = "Texto Recebimento :"
            .Top       = 342
            .Left      = 127
            .Width     = 119
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("edt_4c_TextoRecebimento", "EditBox")
        WITH loc_oPagina.edt_4c_TextoRecebimento
            .Top       = 339
            .Left      = 251
            .Width     = 363
            .Height    = 107
            .FontName  = "Courier New"
            .TabIndex  = 6
            .Value     = ""
            .Visible   = .T.
        ENDWITH

        *-- Label Recebimento (Say7) + OptionGroup Recebimento (fwoption1)
        *-- Legado ControlSource: crSigFiRlg.nRecebes - mapeamento DIRETO na coluna (sem +1/-1)
        *-- Option1="Sim" (Value=0=nao marcado) / Option2="Nao" (Value=1=marcado), Group.Value=2 (default "Nao")
        loc_oPagina.AddObject("lbl_4c_Recebimento", "Label")
        WITH loc_oPagina.lbl_4c_Recebimento
            .Caption   = "Recebimento :"
            .Top       = 452
            .Left      = 163
            .Width     = 83
            .Height    = 17
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
            .Alignment = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("opt_4c_Recebimento", "OptionGroup")
        WITH loc_oPagina.opt_4c_Recebimento
            .ButtonCount = 2
            .Top         = 448
            .Left        = 251
            .Width       = 93
            .Height      = 23
            .BackStyle   = 0
            .BorderStyle = 0
            .TabIndex    = 7
            .Value       = 2
            .Visible     = .T.
        ENDWITH
        WITH loc_oPagina.opt_4c_Recebimento.Buttons(1)
            .Caption   = "Sim"
            .Left      = 5
            .Top       = 3
            .AutoSize  = .T.
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
        ENDWITH
        WITH loc_oPagina.opt_4c_Recebimento.Buttons(2)
            .Caption   = "N" + CHR(227) + "o"
            .Left      = 47
            .Top       = 3
            .AutoSize  = .T.
            .FontName  = "Verdana"
            .FontSize  = 8
            .ForeColor = RGB(36, 84, 155)
            .BackStyle = 0
        ENDWITH

        *-- SEM LOOKUP: comportamento.json (fase de analise) nao identificou fwbuscaext/fwBuscaSel/
        *-- sigacess em nenhum metodo deste form (temLookup=false em todos). Cmb_Imp eh combobox de
        *-- itens fixos (AddItem no Init legado), nao lookup em tabela - ja implementado na Fase 5.

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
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
    * Destroy - Libera BO e cursores abertos pelo form
    *===========================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
