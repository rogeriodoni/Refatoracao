*==============================================================================
* FORMSIGCOPCP.PRG
* Relatorio "Controle de Producao" (SIGCOPCP)
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: SigCoPcp.SCX (frmrelatorio - classe SIGCOPCP)
*
* FASE 3/8 - Form - Estrutura Base
*   * Propriedades visuais do form (Width=768, Height=193 - exatos do original)
*   * Init() / InicializarForm() / Destroy()
*   * ConfigurarCabecalho()  (cabecalho escuro com titulo)
*   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Arquivos Email/Encerrar)
*   * ConfigurarPageFrame()  (PageFrame com 1 pagina - "Filtros")
*
* FASE 4/8 - Form - Pagina de Filtros (Page1)
*   * ConfigurarPaginaLista() (4 labels + 6 TextBox de filtro do SIGCOPCP)
*   * AlternarPagina()        (troca de pagina ativa, limitada ao PageCount)
*
* FASE 5/8 - Form - Campos Principais / BINDEVENT dos botoes
*   NOTA DE ESCOPO: SIGCOPCP e frmrelatorio de pagina UNICA - os 6 campos de
*   filtro ja foram todos adicionados na Fase 4 (nao ha Page2/Dados separada).
*   O trabalho real desta fase, seguindo o padrao canonico de forms REPORT
*   (Formsigrecrf.prg), e:
*   * ConfigurarPaginaDados() - BINDEVENT dos 4 botoes do cmg_4c_Botoes
*   * CarregarPadroesIniciais() - espelha o Init do legado (Get_Mat.Value =
*     crSigCdPam.Ouros / getCmoeda.Value = 'AU ', ja carregados no BO.Init)
*   * FormParaRelatorio()    - copia os filtros do form para o BO
*   * ValidarFiltrosRelatorio() - transcricao literal do Grupo_op.Click legado
*   * BtnVisualizarClick/BtnImprimirClick/BtnEmailClick/BtnEncerrarClick
*
* FASE 6/8 - Form - Lookups de Material (SigCdPro) e Moeda (SigCdMoe)
*   Legado: Get_Mat.Valid / Get_DMat.Valid (fwBuscaExt sobre SigCdPro, campos
*   CPros/DPros) e getCmoeda.Valid / getDmoeda.Valid (fwBuscaExt sobre
*   SigCdMoe, campos CMoes/DMoes). Substituido por FormBuscaAuxiliar.
*   * ConfigurarPaginaDados() - acrescenta BINDEVENT LostFocus (equivalente ao
*     Valid legado) + KeyPress(F4)/DblClick (atalho direto) nos 4 campos
*   * ValidarMat/ValidarDMat/ValidarCmoeda/ValidarDmoeda - espelham o Valid
*     de cada campo legado (busca exata -> se nao achar, abre o picker;
*     campo vazio -> limpa o par codigo+descricao)
*   * AbrirBuscaMaterial/AbrirBuscaMoeda - helper comum que instancia
*     FormBuscaAuxiliar (contrato this_lAchouRegistro/this_lSelecionou -
*     regra #37) e preenche AMBOS os campos (codigo+descricao) do par
*   * *LookupKeyPress/*LookupDblClick - atalho F4/duplo-clique, com guarda de
*     reentrancia salva/restaurada (regra #47) para nao abrir o picker 2x
*     quando o proprio Show() modal dispara o LostFocus do campo
*   NOTA: o legado restringe Get_DMat/getDmoeda via When (so digitavel quando
*   o campo-codigo irmao esta vazio). Nao reproduzido como bloqueio de foco -
*   o Valid de qualquer um dos dois campos do par ja resolve e sincroniza os
*   dois, entao o resultado funcional (e o dado gravado) e identico, sem
*   risco de foco-trap entre LostFocus/GotFocus.
*
* FASE 7/8 - Form - Eventos Principais
*   NOTA DE ESCOPO: a Fase 7 pede BtnIncluirClick/BtnAlterarClick/
*   BtnVisualizarClick/BtnExcluirClick, que sao a barra CRUD do frmcadastro.
*   SIGCOPCP e frmrelatorio: o dump nao tem frmcadastro, nem Grupo_Op, nem
*   pcEscolha, nem nenhum objeto Incluir/Alterar/Excluir - os quatro botoes
*   da tela sao os do btnReport (Visualizar / Imprimir / Arquivos Email /
*   Encerrar), e os quatro handlers correspondentes ja existem. Criar os
*   nomes CRUD aqui exigiria INVENTAR botao (viola o PILAR 1) ou escrever
*   metodo vazio (proibido pela regra de completude).
*   O trabalho REAL desta fase foi auditar o despacho dos 4 botoes contra o
*   btnReport.Click do framework e contra o dump, e corrigir dois defeitos:
*   * BtnEmailClick (botao 3, "Arquivos Email"/envelope) chamava
*     ImprimirDireto() -> REPORT FORM ... TO PRINTER: clicar no envelope
*     mandava o relatorio para a impressora EM SILENCIO. O "PROCEDURE
*     documento" do SCX, de onde isso foi transcrito, eh codigo ORFAO - no
*     frmrelatorio o botao 3 chama DocumentoExcel() (gera ARQUIVO) e toda
*     chamada a ThisForm.Documento() esta comentada (*!*). Agora chama
*     SigCoPcpBO.GerarExcel(), que gera o arquivo sobre o cursor do
*     relatorio e informa o caminho ao usuario.
*   * *LookupKeyPress testavam par_nKeyCode = 115 comentado como "F4". 115
*     eh a letra "s" (medido no VFP9: F4 = -3, F5 = -4, F1 = 28): o picker
*     modal abria a cada "s" digitado nos campos de descricao de Material e
*     de Moeda, impedindo o usuario de terminar de digitar - mesma familia
*     da regra #47. Corrigido para -3 nos 4 handlers.
*   Os demais eventos foram conferidos e estao fieis: a validacao de
*   periodo roda nos botoes 1/2/3 e NAO no 4 (legado: "If (This.value <> 4)")
*   e o botao 4 apenas encerra (legado: ThisForm.Release).
*
* FASE 8/8 - Form - Eventos Auxiliares e Consolidacao Final
*   NOTA DE ESCOPO: a Fase 8 pede BtnBuscarClick / BtnSalvarClick /
*   BtnCancelarClick / FormParaBO / BOParaForm / HabilitarCampos /
*   LimparCampos / CarregarLista / AjustarBotoesPorModo - o contrato de
*   nomes do pipeline, nascido do frmcadastro. SIGCOPCP e frmrelatorio:
*   nao tem Page2 de Dados, nem grade de registros, nem modo de edicao,
*   nem botao de gravar (o dump do SCX declara 6 TextBox de filtro e herda
*   do frmrelatorio os 4 botoes Visualiza/Imprime/DocExcel/Sair). Cada
*   nome foi mapeado para o equivalente REAL deste tipo de tela, sem
*   inventar botao (PILAR 1) e sem metodo vazio (regra de completude):
*   * BtnBuscarClick()   -> acao de VER na tela  (BtnVisualizarClick)
*   * BtnSalvarClick()   -> acao de IMPRIMIR     (BtnImprimirClick)
*   * BtnCancelarClick() -> devolve os filtros ao estado inicial e refoca
*   * FormParaBO()       -> delega a FormParaRelatorio (fonte unica)
*   * BOParaForm()       -> repoe nos 6 TextBox os filtros guardados no BO
*   * HabilitarCampos()  -> ReadOnly nos 6 campos de filtro
*   * LimparCampos()     -> periodo vazio + defaults do Init legado
*   * CarregarLista()    -> sem lista de registros neste form; devolve .T.
*   * AjustarBotoesPorModo() -> repoe Enabled nos botoes do cmg_4c_Botoes
*   CORRECAO desta fase (defeito real, nao so contrato): os defaults de
*   Material/Moeda eram lidos de this_oRelatorio.this_cMaterial /
*   this_cMoeda, que FormParaRelatorio SOBRESCREVE com o que o usuario
*   digitou a cada Visualizar/Imprimir. Depois da primeira saida, o
*   "default" passava a ser o ultimo valor digitado - e LimparCampos
*   restauraria esse valor em vez do SigCdPam.Ouros / 'AU ' do legado.
*   Os defaults passaram a ser capturados UMA vez em InicializarForm
*   (this_cMaterialPadrao / this_cMoedaPadrao) e CarregarPadroesIniciais,
*   que ja era o funil de abertura da tela, virou o funil tambem do
*   Cancelar.
*==============================================================================

DEFINE CLASS FormSigCoPcp AS FormBase

    *-- Dimensoes e aparencia (Width=768 / Height=193 - exatos do SigCoPcp.SCX)
    Height      = 193
    Width       = 768
    DataSession = 2
    ShowWindow  = 1
    WindowType  = 1
    AutoCenter  = .T.
    BorderStyle = 2
    ControlBox  = .F.
    MaxButton   = .F.
    MinButton   = .F.
    TitleBar    = 0
    Themes      = .F.
    ShowTips    = .T.

    *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
    this_oRelatorio    = .NULL.
    this_cMensagemErro = ""

    *-- Guardas de reentrancia dos lookups (picker modal redispara LostFocus)
    this_lEmLookupMaterial = .F.
    this_lEmLookupMoeda    = .F.

    *-- Guardas de "valor nao mudou" dos lookups em LostFocus: no legado o
    *   Valid so dispara quando o Value MUDA, mas LostFocus dispara SEMPRE
    *   que o campo perde o foco, inclusive sem edicao nenhuma - sem isto o
    *   picker podia reabrir so por o usuario ter entrado e saido do campo.
    this_cUltimoValidarMatValidado    = ""
    this_cUltimoValidarDMatValidado   = ""
    this_cUltimoValidarCmoedaValidado = ""
    this_cUltimoValidarDmoedaValidado = ""

    *-- Defaults do Init legado (SigCdPam.Ouros e 'AU '), capturados do BO
    *   UMA vez em InicializarForm. Guardados aqui porque as properties do BO
    *   sao SOBRESCRITAS por FormParaRelatorio a cada acao de relatorio: ler o
    *   default de la depois da primeira saida devolveria o ultimo valor
    *   DIGITADO, nao o default do legado, e LimparCampos restauraria errado.
    this_cMaterialPadrao = ""
    this_cMoedaPadrao    = ""

    *--------------------------------------------------------------------------
    * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria estrutura base do formulario de relatorio
    *   1. Define Caption / Picture (fundo)
    *   2. Cria SigCoPcpBO
    *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
        loc_lSucesso   = .F.
        loc_lContinuar = .T.
        TRY
            THIS.Caption = "Controle de Produ" + CHR(231) + CHR(227) + "o"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("SigCoPcpBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar SigCoPcpBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                loc_lContinuar = .F.
            ENDIF

            IF loc_lContinuar
                *-- Captura os defaults que o BO.Init carregou (SigCdPam.Ouros
                *   e 'AU ') ANTES de qualquer FormParaRelatorio sobrescrever
                *   as properties do BO - fonte unica para CarregarPadroesIniciais
                THIS.this_cMaterialPadrao = THIS.this_oRelatorio.this_cMaterial
                THIS.this_cMoedaPadrao    = THIS.this_oRelatorio.this_cMoeda

                *-- Cabecalho escuro com titulo (equivalente a cntSombra)
                THIS.ConfigurarCabecalho()

                *-- Botoes do relatorio (Visualizar / Imprimir / Arquivos Email / Encerrar)
                THIS.ConfigurarBotoes()

                *-- PageFrame com pagina de filtros
                THIS.ConfigurarPageFrame()

                *-- Vincular eventos BINDEVENT dos botoes do relatorio
                THIS.ConfigurarPaginaDados()

                *-- Carregar defaults do BO nos campos (legado: Init copia
                *   crSigCdPam.Ouros e 'AU ' para Get_Mat/getCmoeda)
                THIS.CarregarPadroesIniciais()

                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCabecalho - Container escuro superior com titulo do relatorio
    *   Equivalente ao cntSombra do frmrelatorio legado.
    *   Largura = Width do form (cobre toda a faixa superior).
    *--------------------------------------------------------------------------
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
            .Visible     = .T.

            *-- Sombra deslocada 2px para efeito 3D do texto branco
            .AddObject("lbl_4c_Sombra", "Label")
            WITH .lbl_4c_Sombra
                .Top       = 22
                .Left      = 22
                .Width     = THIS.Width
                .Height    = 30
                .Caption   = "Controle de Produ" + CHR(231) + CHR(227) + "o"
                .FontName  = "Tahoma"
                .FontSize  = 14
                .FontBold  = .T.
                .ForeColor = RGB(0, 0, 0)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH

            *-- Titulo em branco (sobre a sombra)
            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Top       = 20
                .Left      = 20
                .Width     = THIS.Width
                .Height    = 30
                .Caption   = "Controle de Produ" + CHR(231) + CHR(227) + "o"
                .FontName  = "Tahoma"
                .FontSize  = 14
                .FontBold  = .T.
                .ForeColor = RGB(255, 255, 255)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoes - CommandGroup com botoes de relatorio (btnReport area)
    *   Original: btnReport.Top=0, Left=500, Width=270, Height=80, ButtonCount=4
    *   Botoes: Visualiza(5), Imprime(70), DocExcel(135), Sair(200) - W=65
    *   Eventos Click vinculados por BINDEVENT em ConfigurarPaginaDados().
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        WITH THIS.cmg_4c_Botoes
            .Top           = 0
            .Left          = 500
            .Width         = 270
            .Height        = 80
            .ButtonCount   = 4
            .BackStyle     = 0
            .BorderStyle   = 0
            .BorderColor   = RGB(136, 189, 188)
            .SpecialEffect = 1
            .Themes        = .F.
            .Visible       = .T.

            *-- Visualiza (preview em tela) - legado: PROCEDURE visualizacao
            WITH .Buttons(1)
                .Top             = 5
                .Left            = 5
                .Width           = 65
                .Height          = 70
                .Caption         = "Visualizar"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .BackColor       = RGB(255, 255, 255)
                .ForeColor       = RGB(90, 90, 90)
                .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
                .PicturePosition = 13
                .SpecialEffect   = 0
                .MousePointer    = 15
                .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
                .Themes          = .F.
                .Visible         = .T.
            ENDWITH

            *-- Imprime (impressora com dialogo) - legado: PROCEDURE impressao
            WITH .Buttons(2)
                .Top             = 5
                .Left            = 70
                .Width           = 65
                .Height          = 70
                .Caption         = "Imprimir"
                .FontName        = "Comic Sans MS"
                .FontBold        = .T.
                .FontItalic      = .T.
                .FontSize        = 8
                .BackColor       = RGB(255, 255, 255)
                .ForeColor       = RGB(90, 90, 90)
                .Picture         = gc_4c_CaminhoIcones + "relatorio_impressora_26.jpg"
                .PicturePosition = 13
                .SpecialEffect   = 0
                .MousePointer    = 15
                .ToolTipText     = "Enviar o Relat" + CHR(243) + "rio Para Impressora"
                .Themes          = .F.
                .Visible         = .T.
            ENDWITH

            *-- DocExcel (legado: PROCEDURE documento - impressao direta sem dialogo)
            WITH .Buttons(3)
                .Top             = 5
                .Left            = 135
                .Width           = 65
                .Height          = 70
                .Caption         = "\<Arquivos Email"
                .WordWrap        = .T.
                .FontName        = "Comic Sans MS"
                .FontBold        = .T.
                .FontItalic      = .T.
                .FontSize        = 8
                .BackColor       = RGB(255, 255, 255)
                .ForeColor       = RGB(90, 90, 90)
                .Picture         = gc_4c_CaminhoIcones + "geral_envelope_32.jpg"
                .PicturePosition = 13
                .SpecialEffect   = 0
                .MousePointer    = 15
                .ToolTipText     = "Arquivos Email"
                .Themes          = .F.
                .Visible         = .T.
            ENDWITH

            *-- Sair (fechar form - Cancel=.T. dispara no ESC)
            WITH .Buttons(4)
                .Top             = 5
                .Left            = 200
                .Width           = 65
                .Height          = 70
                .Caption         = "Encerrar"
                .WordWrap        = .T.
                .Cancel          = .T.
                .FontName        = "Comic Sans MS"
                .FontBold        = .T.
                .FontItalic      = .T.
                .FontSize        = 8
                .BackColor       = RGB(255, 255, 255)
                .ForeColor       = RGB(90, 90, 90)
                .Picture         = gc_4c_CaminhoIcones + "relatorio_sair_60.jpg"
                .PicturePosition = 13
                .SpecialEffect   = 0
                .MousePointer    = 15
                .ToolTipText     = "[Esc] Encerrar"
                .Themes          = .F.
                .Visible         = .T.
            ENDWITH
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
    *   Form REPORT FLAT: controles de filtro sao adicionados em Page1
    *   por ConfigurarPaginaLista(), chamada no fim deste metodo. Posicionado
    *   logo abaixo do cabecalho/botoes (Top=80).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        LOCAL loc_oPgf

        THIS.AddObject("pgf_4c_Paginas", "PageFrame")
        loc_oPgf = THIS.pgf_4c_Paginas

        *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
        loc_oPgf.PageCount = 1

        loc_oPgf.Top    = 80
        loc_oPgf.Left   = -1
        loc_oPgf.Width  = THIS.Width + 2
        loc_oPgf.Height = THIS.Height - 80
        loc_oPgf.Tabs   = .F.

        *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
        loc_oPgf.Page1.Caption   = "Filtros"
        loc_oPgf.Page1.FontName  = "Tahoma"
        loc_oPgf.Page1.FontSize  = 8
        loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
        loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
        loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)

        *-- Adicionar os controles de filtro na Page1 (pagina unica do REPORT)
        THIS.ConfigurarPaginaLista()

        loc_oPgf.Visible    = .T.
        loc_oPgf.ActivePage = 1
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - Adiciona os controles de filtro na Page1
    *   FORM REPORT: a Page1 eh a unica pagina e recebe os filtros do relatorio.
    *   O nome "ConfigurarPaginaLista" segue o padrao do pipeline multi-fase
    *   (em form CRUD seria a pagina de Lista; aqui eh a pagina de Filtros).
    *
    *   Migrado do layout flat do SIGCOPCP (form 768x193).
    *   Tops = Top do SCX - 80 (pgf_4c_Paginas.Top = 80).
    *   Linha 1 (SCX Top 96/99/100): Periodo - Get_Datai / Label1 / Get_Dataf
    *   Linha 2 (SCX Top 123/126)  : Material - Get_Mat / Get_DMat
    *   Linha 3 (SCX Top 148/153)  : Moeda - getCmoeda / getDmoeda
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        *----------------------------------------------------------------------
        *-- Linha 1: Periodo (data inicial ate data final)
        *   Legado: Label3 (Top=99) / Get_Datai (Top=96) / Label1 (Top=100) /
        *           Get_Dataf (Top=96)
        *----------------------------------------------------------------------
        *-- Label3 "Periodo :" (classe say: AutoSize=.F. + Width/Height do SCX)
        loc_oPagina.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPagina.lbl_4c_Label3
            .Top       = 19
            .Left      = 74
            .Width     = 45
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Per" + CHR(237) + "odo :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .TabIndex  = 8
            .Visible   = .T.
        ENDWITH

        *-- Get_Datai -> txt_4c_Datai (data inicial do periodo)
        loc_oPagina.AddObject("txt_4c_Datai", "TextBox")
        WITH loc_oPagina.txt_4c_Datai
            .Top           = 16
            .Left          = 124
            .Width         = 80
            .Height        = 25
            .Value         = {}
            .Format        = "K"
            .MaxLength     = 10
            .Alignment     = 0
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .F.
            .FontItalic    = .F.
            .ForeColor     = RGB(0, 0, 0)
            .TabIndex      = 1
            .Visible       = .T.
        ENDWITH

        *-- Label1 " ate " (separador entre as duas datas)
        loc_oPagina.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPagina.lbl_4c_Label1
            .Top       = 20
            .Left      = 207
            .Width     = 24
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = " at" + CHR(233) + " "
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .TabIndex  = 11
            .Visible   = .T.
        ENDWITH

        *-- Get_Dataf -> txt_4c_Dataf (data final do periodo)
        loc_oPagina.AddObject("txt_4c_Dataf", "TextBox")
        WITH loc_oPagina.txt_4c_Dataf
            .Top           = 16
            .Left          = 234
            .Width         = 80
            .Height        = 25
            .Value         = {}
            .Format        = "K"
            .MaxLength     = 10
            .Alignment     = 0
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .F.
            .FontItalic    = .F.
            .ForeColor     = RGB(0, 0, 0)
            .TabIndex      = 2
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        *-- Linha 2: Material (codigo + descricao - lookup SigCdPro)
        *   Legado: Label2 (Top=126) / Get_Mat (Top=123) / Get_DMat (Top=123)
        *----------------------------------------------------------------------
        *-- Label2 "Material :"
        loc_oPagina.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPagina.lbl_4c_Label2
            .Top       = 46
            .Left      = 72
            .Width     = 47
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Material :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .TabIndex  = 10
            .Visible   = .T.
        ENDWITH

        *-- Get_Mat -> txt_4c_Mat (codigo do produto - SigCdPro.CPros)
        loc_oPagina.AddObject("txt_4c_Mat", "TextBox")
        WITH loc_oPagina.txt_4c_Mat
            .Top           = 43
            .Left          = 124
            .Width         = 108
            .Height        = 23
            .Value         = ""
            .MaxLength     = 14
            .SpecialEffect = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .TabIndex      = 3
            .Visible       = .T.
        ENDWITH

        *-- Get_DMat -> txt_4c_DMat (descricao do produto - SigCdPro.DPros)
        loc_oPagina.AddObject("txt_4c_DMat", "TextBox")
        WITH loc_oPagina.txt_4c_DMat
            .Top           = 43
            .Left          = 234
            .Width         = 232
            .Height        = 23
            .Value         = ""
            .MaxLength     = 40
            .SpecialEffect = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .TabIndex      = 4
            .Visible       = .T.
        ENDWITH

        *----------------------------------------------------------------------
        *-- Linha 3: Moeda (codigo + descricao - lookup SigCdMoe)
        *   Legado: Label4 (Top=153) / getCmoeda (Top=148) / getDmoeda (Top=148)
        *----------------------------------------------------------------------
        *-- Label4 "Moeda :"
        loc_oPagina.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPagina.lbl_4c_Label4
            .Top       = 73
            .Left      = 78
            .Width     = 41
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Moeda :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .TabIndex  = 9
            .Visible   = .T.
        ENDWITH

        *-- getCmoeda -> txt_4c_Cmoeda (codigo da moeda - SigCdMoe.CMoes char(3))
        loc_oPagina.AddObject("txt_4c_Cmoeda", "TextBox")
        WITH loc_oPagina.txt_4c_Cmoeda
            .Top           = 68
            .Left          = 124
            .Width         = 31
            .Height        = 25
            .Value         = ""
            .Format        = "K!"
            .MaxLength     = 3
            .Alignment     = 0
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .FontBold      = .F.
            .FontItalic    = .F.
            .ForeColor     = RGB(0, 0, 0)
            .TabIndex      = 5
            .Visible       = .T.
        ENDWITH

        *-- getDmoeda -> txt_4c_Dmoeda (descricao da moeda - SigCdMoe.DMoes)
        loc_oPagina.AddObject("txt_4c_Dmoeda", "TextBox")
        WITH loc_oPagina.txt_4c_Dmoeda
            .Top           = 68
            .Left          = 157
            .Width         = 115
            .Height        = 25
            .Value         = ""
            .Format        = "K!"
            .MaxLength     = 15
            .SpecialEffect = 1
            .FontName      = "Tahoma"
            .FontSize      = 8
            .TabIndex      = 6
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - Vincula eventos BINDEVENT dos botoes do relatorio
    *   e dos lookups de Material/Moeda.
    *   FORM REPORT sem Page2: os 6 campos de filtro ja estao em Page1 (Fase 4).
    *   Esta fase conecta os 4 botoes do cmg_4c_Botoes (criados na Fase 3) aos
    *   handlers de Click, e os 4 campos de lookup (txt_4c_Mat/DMat/Cmoeda/
    *   Dmoeda) aos handlers de LostFocus (equivalente ao Valid legado) +
    *   KeyPress(F4)/DblClick (atalho direto ao picker). Chamado por
    *   InicializarForm apos ConfigurarPageFrame.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        *-- Botoes do relatorio (Visualizar / Imprimir / Arquivos Email / Encerrar)
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnEmailClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")

        *-- Lookup Material (SigCdPro) - Get_Mat.Valid / Get_DMat.Valid legado
        BINDEVENT(loc_oPagina.txt_4c_Mat,  "LostFocus", THIS, "ValidarMat")
        BINDEVENT(loc_oPagina.txt_4c_Mat,  "KeyPress",  THIS, "MatLookupKeyPress")
        BINDEVENT(loc_oPagina.txt_4c_Mat,  "DblClick",  THIS, "MatLookupDblClick")
        BINDEVENT(loc_oPagina.txt_4c_DMat, "LostFocus", THIS, "ValidarDMat")
        BINDEVENT(loc_oPagina.txt_4c_DMat, "KeyPress",  THIS, "DMatLookupKeyPress")
        BINDEVENT(loc_oPagina.txt_4c_DMat, "DblClick",  THIS, "DMatLookupDblClick")

        *-- Lookup Moeda (SigCdMoe) - getCmoeda.Valid / getDmoeda.Valid legado
        BINDEVENT(loc_oPagina.txt_4c_Cmoeda, "LostFocus", THIS, "ValidarCmoeda")
        BINDEVENT(loc_oPagina.txt_4c_Cmoeda, "KeyPress",  THIS, "CmoedaLookupKeyPress")
        BINDEVENT(loc_oPagina.txt_4c_Cmoeda, "DblClick",  THIS, "CmoedaLookupDblClick")
        BINDEVENT(loc_oPagina.txt_4c_Dmoeda, "LostFocus", THIS, "ValidarDmoeda")
        BINDEVENT(loc_oPagina.txt_4c_Dmoeda, "KeyPress",  THIS, "DmoedaLookupKeyPress")
        BINDEVENT(loc_oPagina.txt_4c_Dmoeda, "DblClick",  THIS, "DmoedaLookupDblClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarPadroesIniciais - Espelha o Init do legado (SIGCOPCP.Init):
    *   ThisForm.Get_Mat.Value = crSigCdPam.Ouros
    *   ThisForm.getCmoeda.Value = 'AU '
    *   Esses defaults foram carregados por SigCoPcpBO.Init() e capturados em
    *   InicializarForm (this_cMaterialPadrao / this_cMoedaPadrao); aqui apenas
    *   copiamos para os TextBox correspondentes. Le das properties do FORM, e
    *   NAO das do BO, porque FormParaRelatorio sobrescreve as do BO a cada
    *   acao de relatorio - ver o comentario na declaracao das duas.
    *   NAO inventa default para Datai/Dataf - o legado nao define nenhum
    *   (Get_Datai/Get_Dataf permanecem vazios ate o usuario digitar).
    *   FUNIL UNICO dos defaults: chamado por InicializarForm (abertura da
    *   tela) e por LimparCampos (Cancelar), para os dois caminhos nunca
    *   divergirem.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarPadroesIniciais()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.txt_4c_Mat.Value    = THIS.this_cMaterialPadrao
        loc_oPagina.txt_4c_Cmoeda.Value = THIS.this_cMoedaPadrao
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaRelatorio - Copia valores dos filtros do form para o BO
    *   Chamado em BtnVisualizarClick, BtnImprimirClick e BtnEmailClick.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        WITH THIS.this_oRelatorio
            .this_dDataInicial  = loc_oPagina.txt_4c_Datai.Value
            .this_dDataFinal    = loc_oPagina.txt_4c_Dataf.Value
            .this_cMaterial     = ALLTRIM(loc_oPagina.txt_4c_Mat.Value)
            .this_cDescMaterial = ALLTRIM(loc_oPagina.txt_4c_DMat.Value)
            .this_cMoeda        = ALLTRIM(loc_oPagina.txt_4c_Cmoeda.Value)
            .this_cDescMoeda    = ALLTRIM(loc_oPagina.txt_4c_Dmoeda.Value)
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarFiltrosRelatorio - Transcricao literal do Grupo_op.Click legado:
    *   If (This.value <> 4)
    *       If Empty(ThisForm.Get_Datai.Value)
    *           =MessageBox('Data inicial e obrigatoria!', 16, 'Aviso')
    *           ThisForm.get_datai.SetFocus() / Return .f.
    *       Else
    *           If (ThisForm.Get_Dataf.Value < ThisForm.Get_Datai.Value)
    *               =MessageBox('Data final e obrigatoria!', 16, 'Aviso')
    *               ThisForm.get_dataf.SetFocus() / Return .f.
    *           EndIf
    *       EndIf
    *   EndIf
    *   Chamada apenas pelos botoes 1/2/3 (Visualizar/Imprimir/Email) - o
    *   botao 4 (Encerrar) nunca valida, exatamente como no legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ValidarFiltrosRelatorio()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        IF EMPTY(loc_oPagina.txt_4c_Datai.Value)
            MsgAviso("Data inicial " + CHR(233) + " obrigat" + CHR(243) + "ria!", "Aviso")
            loc_oPagina.txt_4c_Datai.SetFocus()
            RETURN .F.
        ENDIF

        IF loc_oPagina.txt_4c_Dataf.Value < loc_oPagina.txt_4c_Datai.Value
            MsgAviso("Data final " + CHR(233) + " obrigat" + CHR(243) + "ria!", "Aviso")
            loc_oPagina.txt_4c_Dataf.SetFocus()
            RETURN .F.
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaMaterial - Abre FormBuscaAuxiliar sobre SigCdPro e preenche
    *   txt_4c_Mat (CPros) + txt_4c_DMat (DPros) com o registro escolhido.
    *   par_cCampoBusca: "CPros" (busca por codigo) ou "DPros" (por descricao)
    *   - segue o par de Valid do legado (Get_Mat busca por CPros, Get_DMat
    *   busca por DPros, ambos preenchem os dois campos).
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaMaterial(par_cCampoBusca, par_cValor)
        LOCAL loc_oBusca, loc_oPagina, loc_oErro
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdPro", "cursor_4c_BuscaMat", par_cCampoBusca, ;
                ALLTRIM(par_cValor), "Sele" + CHR(231) + CHR(227) + "o", ;
                .F., .T., "")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("CPros", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("DPros", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaMat")
                    SELECT cursor_4c_BuscaMat
                    loc_oPagina.txt_4c_Mat.Value  = ALLTRIM(cursor_4c_BuscaMat.CPros)
                    loc_oPagina.txt_4c_DMat.Value = ALLTRIM(cursor_4c_BuscaMat.DPros)
                ENDIF

                IF USED("cursor_4c_BuscaMat")
                    USE IN cursor_4c_BuscaMat
                ENDIF
                loc_oBusca.Release()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro ao buscar Material")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaMoeda - Abre FormBuscaAuxiliar sobre SigCdMoe e preenche
    *   txt_4c_Cmoeda (CMoes) + txt_4c_Dmoeda (DMoes) com o registro escolhido.
    *   par_cCampoBusca: "CMoes" (busca por codigo) ou "DMoes" (por descricao).
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaMoeda(par_cCampoBusca, par_cValor)
        LOCAL loc_oBusca, loc_oPagina, loc_oErro
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdMoe", "cursor_4c_BuscaMoeda", par_cCampoBusca, ;
                ALLTRIM(par_cValor), "Sele" + CHR(231) + CHR(227) + "o", ;
                .F., .T., "")

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("CMoes", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("DMoes", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaMoeda")
                    SELECT cursor_4c_BuscaMoeda
                    loc_oPagina.txt_4c_Cmoeda.Value = ALLTRIM(cursor_4c_BuscaMoeda.CMoes)
                    loc_oPagina.txt_4c_Dmoeda.Value = ALLTRIM(cursor_4c_BuscaMoeda.DMoes)
                ENDIF

                IF USED("cursor_4c_BuscaMoeda")
                    USE IN cursor_4c_BuscaMoeda
                ENDIF
                loc_oBusca.Release()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro ao buscar Moeda")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarMat - Equivalente ao Get_Mat.Valid legado.
    *   Vazio -> limpa codigo+descricao. Preenchido -> busca exata por CPros;
    *   se nao achar, abre o picker (filtrado pelo prefixo digitado).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarMat()
        LOCAL loc_oPagina, loc_cValor
        IF THIS.this_lEmLookupMaterial
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = loc_oPagina.txt_4c_Mat.Value
        IF loc_cValor == THIS.this_cUltimoValidarMatValidado
            RETURN
        ENDIF
        THIS.this_lEmLookupMaterial = .T.
        IF !EMPTY(loc_cValor)
            THIS.AbrirBuscaMaterial("CPros", loc_cValor)
        ELSE
            loc_oPagina.txt_4c_Mat.Value  = ""
            loc_oPagina.txt_4c_DMat.Value = ""
        ENDIF
        THIS.this_cUltimoValidarMatValidado = loc_oPagina.txt_4c_Mat.Value
        THIS.this_lEmLookupMaterial = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDMat - Equivalente ao Get_DMat.Valid legado (busca reversa por
    *   descricao). Vazio -> limpa codigo+descricao. Preenchido -> busca
    *   exata por DPros; se nao achar, abre o picker.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDMat()
        LOCAL loc_oPagina, loc_cValor
        IF THIS.this_lEmLookupMaterial
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = loc_oPagina.txt_4c_DMat.Value
        IF loc_cValor == THIS.this_cUltimoValidarDMatValidado
            RETURN
        ENDIF
        THIS.this_lEmLookupMaterial = .T.
        IF !EMPTY(loc_cValor)
            THIS.AbrirBuscaMaterial("DPros", loc_cValor)
        ELSE
            loc_oPagina.txt_4c_Mat.Value  = ""
            loc_oPagina.txt_4c_DMat.Value = ""
        ENDIF
        THIS.this_cUltimoValidarDMatValidado = loc_oPagina.txt_4c_DMat.Value
        THIS.this_lEmLookupMaterial = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCmoeda - Equivalente ao getCmoeda.Valid legado.
    *   Vazio -> limpa codigo+descricao. Preenchido -> busca exata por CMoes;
    *   se nao achar, abre o picker.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCmoeda()
        LOCAL loc_oPagina, loc_cValor
        IF THIS.this_lEmLookupMoeda
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = loc_oPagina.txt_4c_Cmoeda.Value
        IF loc_cValor == THIS.this_cUltimoValidarCmoedaValidado
            RETURN
        ENDIF
        THIS.this_lEmLookupMoeda = .T.
        IF !EMPTY(loc_cValor)
            THIS.AbrirBuscaMoeda("CMoes", loc_cValor)
        ELSE
            loc_oPagina.txt_4c_Cmoeda.Value = ""
            loc_oPagina.txt_4c_Dmoeda.Value = ""
        ENDIF
        THIS.this_cUltimoValidarCmoedaValidado = loc_oPagina.txt_4c_Cmoeda.Value
        THIS.this_lEmLookupMoeda = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDmoeda - Equivalente ao getDmoeda.Valid legado (busca reversa
    *   por descricao). Vazio -> limpa codigo+descricao. Preenchido -> busca
    *   exata por DMoes; se nao achar, abre o picker.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDmoeda()
        LOCAL loc_oPagina, loc_cValor
        IF THIS.this_lEmLookupMoeda
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = loc_oPagina.txt_4c_Dmoeda.Value
        IF loc_cValor == THIS.this_cUltimoValidarDmoedaValidado
            RETURN
        ENDIF
        THIS.this_lEmLookupMoeda = .T.
        IF !EMPTY(loc_cValor)
            THIS.AbrirBuscaMoeda("DMoes", loc_cValor)
        ELSE
            loc_oPagina.txt_4c_Cmoeda.Value = ""
            loc_oPagina.txt_4c_Dmoeda.Value = ""
        ENDIF
        THIS.this_cUltimoValidarDmoedaValidado = loc_oPagina.txt_4c_Dmoeda.Value
        THIS.this_lEmLookupMoeda = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * MatLookupKeyPress/DblClick - Atalho F4/duplo-clique: abre o picker de
    *   Material direto (busca por codigo), sem esperar o LostFocus. Guarda
    *   de reentrancia salva/restaurada (regra #47) - o Show() modal tira o
    *   foco do campo e redispara ValidarMat, que tem de ver a flag ligada
    *   e sair sem abrir um segundo picker.
    *--------------------------------------------------------------------------
    PROCEDURE MatLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_lEmLookupAnt
        IF par_nKeyCode = -3  && F4 (medido no VFP9: F4 = -3; 115 eh a letra "s")
            loc_lEmLookupAnt = THIS.this_lEmLookupMaterial
            THIS.this_lEmLookupMaterial = .T.
            THIS.AbrirBuscaMaterial("CPros", THIS.pgf_4c_Paginas.Page1.txt_4c_Mat.Value)
            THIS.this_lEmLookupMaterial = loc_lEmLookupAnt
        ENDIF
    ENDPROC

    PROCEDURE MatLookupDblClick()
        LOCAL loc_lEmLookupAnt
        loc_lEmLookupAnt = THIS.this_lEmLookupMaterial
        THIS.this_lEmLookupMaterial = .T.
        THIS.AbrirBuscaMaterial("CPros", THIS.pgf_4c_Paginas.Page1.txt_4c_Mat.Value)
        THIS.this_lEmLookupMaterial = loc_lEmLookupAnt
    ENDPROC

    *--------------------------------------------------------------------------
    * DMatLookupKeyPress/DblClick - Atalho F4/duplo-clique do campo descricao:
    *   abre o picker de Material buscando por DPros (descricao).
    *--------------------------------------------------------------------------
    PROCEDURE DMatLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_lEmLookupAnt
        IF par_nKeyCode = -3  && F4 (medido no VFP9: F4 = -3; 115 eh a letra "s")
            loc_lEmLookupAnt = THIS.this_lEmLookupMaterial
            THIS.this_lEmLookupMaterial = .T.
            THIS.AbrirBuscaMaterial("DPros", THIS.pgf_4c_Paginas.Page1.txt_4c_DMat.Value)
            THIS.this_lEmLookupMaterial = loc_lEmLookupAnt
        ENDIF
    ENDPROC

    PROCEDURE DMatLookupDblClick()
        LOCAL loc_lEmLookupAnt
        loc_lEmLookupAnt = THIS.this_lEmLookupMaterial
        THIS.this_lEmLookupMaterial = .T.
        THIS.AbrirBuscaMaterial("DPros", THIS.pgf_4c_Paginas.Page1.txt_4c_DMat.Value)
        THIS.this_lEmLookupMaterial = loc_lEmLookupAnt
    ENDPROC

    *--------------------------------------------------------------------------
    * CmoedaLookupKeyPress/DblClick - Atalho F4/duplo-clique: abre o picker
    *   de Moeda direto (busca por codigo).
    *--------------------------------------------------------------------------
    PROCEDURE CmoedaLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_lEmLookupAnt
        IF par_nKeyCode = -3  && F4 (medido no VFP9: F4 = -3; 115 eh a letra "s")
            loc_lEmLookupAnt = THIS.this_lEmLookupMoeda
            THIS.this_lEmLookupMoeda = .T.
            THIS.AbrirBuscaMoeda("CMoes", THIS.pgf_4c_Paginas.Page1.txt_4c_Cmoeda.Value)
            THIS.this_lEmLookupMoeda = loc_lEmLookupAnt
        ENDIF
    ENDPROC

    PROCEDURE CmoedaLookupDblClick()
        LOCAL loc_lEmLookupAnt
        loc_lEmLookupAnt = THIS.this_lEmLookupMoeda
        THIS.this_lEmLookupMoeda = .T.
        THIS.AbrirBuscaMoeda("CMoes", THIS.pgf_4c_Paginas.Page1.txt_4c_Cmoeda.Value)
        THIS.this_lEmLookupMoeda = loc_lEmLookupAnt
    ENDPROC

    *--------------------------------------------------------------------------
    * DmoedaLookupKeyPress/DblClick - Atalho F4/duplo-clique do campo
    *   descricao: abre o picker de Moeda buscando por DMoes (descricao).
    *--------------------------------------------------------------------------
    PROCEDURE DmoedaLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_lEmLookupAnt
        IF par_nKeyCode = -3  && F4 (medido no VFP9: F4 = -3; 115 eh a letra "s")
            loc_lEmLookupAnt = THIS.this_lEmLookupMoeda
            THIS.this_lEmLookupMoeda = .T.
            THIS.AbrirBuscaMoeda("DMoes", THIS.pgf_4c_Paginas.Page1.txt_4c_Dmoeda.Value)
            THIS.this_lEmLookupMoeda = loc_lEmLookupAnt
        ENDIF
    ENDPROC

    PROCEDURE DmoedaLookupDblClick()
        LOCAL loc_lEmLookupAnt
        loc_lEmLookupAnt = THIS.this_lEmLookupMoeda
        THIS.this_lEmLookupMoeda = .T.
        THIS.AbrirBuscaMoeda("DMoes", THIS.pgf_4c_Paginas.Page1.txt_4c_Dmoeda.Value)
        THIS.this_lEmLookupMoeda = loc_lEmLookupAnt
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Visualiza relatorio em tela (preview)
    *   Botao 1 do cmg_4c_Botoes. Legado: PROCEDURE visualizacao
    *   ("Report Form SigCoPcp Preview NoConsole").
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        IF !THIS.ValidarFiltrosRelatorio()
            RETURN
        ENDIF
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Visualizar()
            LOCAL loc_cMsg
            loc_cMsg = THIS.this_oRelatorio.ObterMensagemErro()
            IF !EMPTY(loc_cMsg)
                MsgErro(loc_cMsg, "Erro")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Imprime relatorio com dialogo de impressora
    *   Botao 2 do cmg_4c_Botoes. Legado: PROCEDURE impressao
    *   ("Report Form SigCoPcp To PRINTER Prompt NoConsole").
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        IF !THIS.ValidarFiltrosRelatorio()
            RETURN
        ENDIF
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Imprimir()
            LOCAL loc_cMsg
            loc_cMsg = THIS.this_oRelatorio.ObterMensagemErro()
            IF !EMPTY(loc_cMsg)
                MsgErro(loc_cMsg, "Erro")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEmailClick - Botao 3 do cmg_4c_Botoes ("Arquivos Email" / envelope):
    *   GERA ARQUIVO sobre o cursor do relatorio.
    *
    *   NAO chama ImprimirDireto(). O "PROCEDURE documento" do SCX
    *   ("Report Form SigCoPcp To PRINTER NoConsole") eh codigo ORFAO: medido em
    *   docs/FRAMEWORK_class_codigo_fonte.txt (frmrelatorio.btnReport.Click,
    *   linhas 16200-16255), o botao 3 do framework chama
    *   DocumentoExcel()/fGerPDFCreator, e todas as chamadas a
    *   ThisForm.Documento() estao COMENTADAS (*!*) no bloco desativado do
    *   PDFCreator. Liga-lo a impressao faria a impressora imprimir EM
    *   SILENCIO quando o usuario clica no envelope - divergencia de PILAR 1
    *   que compila, roda e nao da erro.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEmailClick()
        IF !THIS.ValidarFiltrosRelatorio()
            RETURN
        ENDIF
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.GerarExcel()
            LOCAL loc_cMsg
            loc_cMsg = THIS.this_oRelatorio.ObterMensagemErro()
            IF !EMPTY(loc_cMsg)
                MsgErro(loc_cMsg, "Erro")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Fecha o formulario de relatorio
    *   Botao 4 (Cancel=.T.) do cmg_4c_Botoes. Sem validacao de filtros -
    *   legado: If (This.value <> 4) pula a validacao para este botao.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - Troca a pagina ativa do pgf_4c_Paginas
    *   FORM REPORT: o PageFrame tem UMA pagina (Filtros), entao o indice eh
    *   limitado a PageCount - pedido fora da faixa cai na ultima pagina
    *   existente, e indice ausente/invalido cai na primeira.
    *   Garante tambem a visibilidade do PageFrame (AddObject cria Visible=.F.).
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_nPagina, loc_oPgf

        loc_oPgf = .NULL.
        IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
            loc_oPgf = THIS.pgf_4c_Paginas
        ENDIF

        IF VARTYPE(loc_oPgf) = "O"
            loc_nPagina = 1
            IF VARTYPE(par_nPagina) = "N" AND par_nPagina >= 1
                loc_nPagina = INT(par_nPagina)
            ENDIF

            IF loc_nPagina > loc_oPgf.PageCount
                loc_nPagina = loc_oPgf.PageCount
            ENDIF

            loc_oPgf.Visible    = .T.
            loc_oPgf.ActivePage = loc_nPagina
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ==== FASE 8: contrato de metodos do pipeline (CRUD) sobre form REPORT ====
    *   Os nomes abaixo (BtnBuscarClick / BtnSalvarClick / BtnCancelarClick /
    *   FormParaBO / BOParaForm / HabilitarCampos / LimparCampos /
    *   CarregarLista / AjustarBotoesPorModo) sao a convencao do pipeline de
    *   migracao, nascida do frmcadastro. SIGCOPCP eh frmrelatorio: nao tem
    *   Page2 de Dados, nem grade de registros, nem modo de edicao, nem botao
    *   de gravar - o SCX declara somente 6 TextBox de filtro e herda do
    *   frmrelatorio os 4 botoes (Visualiza / Imprime / DocExcel / Sair).
    *   Cada metodo abaixo eh mapeado para o equivalente REAL deste tipo de
    *   tela (acao de relatorio / filtros), nunca para um botao inventado -
    *   nenhum deles cria controle novo e nenhum deles eh vinculado por
    *   BINDEVENT a botao algum (os 4 bindings reais estao em
    *   ConfigurarPaginaDados). Mesmo mapeamento dos demais forms REPORT do
    *   projeto (referencia: FormSigReAac.prg).
    *--------------------------------------------------------------------------

    *--------------------------------------------------------------------------
    * BtnBuscarClick - "Buscar/Consultar" do contrato CRUD.
    *   Em cadastro: abre a busca de um registro da lista.
    *   Em relatorio: o equivalente eh produzir a saida na TELA com os filtros
    *   correntes, isto eh, o botao 1 (Visualiza) do btnReport legado.
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnVisualizarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - "Salvar/Confirmar" do contrato CRUD.
    *   Em cadastro: persiste o registro em edicao.
    *   Em relatorio: nao ha registro a persistir (o SCX nao tem botao de
    *   gravar, nem Insert/Update/Delete em metodo nenhum); o ato de
    *   "confirmar" os filtros escolhidos eh gerar a saida, que por convencao
    *   do projeto eh a impressao - botao 2 (Imprime) do btnReport legado.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnImprimirClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - "Cancelar" do contrato CRUD.
    *   Em cadastro: abandona a edicao e volta para a Lista.
    *   Em relatorio: nao ha edicao a abandonar nem Page1/Page2 para alternar;
    *   o equivalente eh devolver os filtros ao estado inicial da tela
    *   (LimparCampos) e repor o foco no primeiro campo, sem fechar o form.
    *   PUBLIC de proposito: o harness (TesteAutomatico.prg) chama
    *   oForm.BtnCancelarClick() de FORA da classe (CLAUDE.md regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oPagina, loc_oErro
        TRY
            THIS.LimparCampos()
            loc_oPagina = THIS.pgf_4c_Paginas.Page1
            IF VARTYPE(loc_oPagina) = "O" AND PEMSTATUS(loc_oPagina, "txt_4c_Datai", 5)
                IF !loc_oPagina.txt_4c_Datai.ReadOnly AND loc_oPagina.txt_4c_Datai.Enabled
                    loc_oPagina.txt_4c_Datai.SetFocus()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Cancelar")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Nome do contrato CRUD para a transferencia Form -> BO.
    *   Delega a FormParaRelatorio(), que eh a implementacao REAL (unica fonte
    *   de verdade do mapeamento dos 6 filtros). Nao duplica a lista de campos
    *   aqui: duas copias divergiriam em silencio no primeiro campo novo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        THIS.FormParaRelatorio()
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - Transferencia BO -> Form com TODOS os 6 filtros do SIGCOPCP
    *   (periodo inicial/final, material codigo+descricao, moeda codigo+
    *   descricao - exatamente o conjunto que FormParaRelatorio transfere no
    *   sentido oposto).
    *   Em cadastro: preenche os campos com o registro carregado.
    *   Em relatorio: repoe nos TextBox os filtros guardados no BO - usado
    *   para devolver a tela ao estado dos filtros que geraram a ultima saida.
    *   ConverterParaData (e nao TTOD) porque this_dDataInicial/this_dDataFinal
    *   chegam como DATE quando vem do TextBox e como DATETIME se algum dia
    *   vierem de coluna datetime do SQL Server (CLAUDE.md regra #16).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPagina, loc_lContinuar, loc_oErro
        loc_lContinuar = .T.
        TRY
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                loc_lContinuar = .F.
            ENDIF
            IF loc_lContinuar
                loc_oPagina = THIS.pgf_4c_Paginas.Page1
                WITH THIS.this_oRelatorio
                    loc_oPagina.txt_4c_Datai.Value  = ConverterParaData(.this_dDataInicial)
                    loc_oPagina.txt_4c_Dataf.Value  = ConverterParaData(.this_dDataFinal)
                    loc_oPagina.txt_4c_Mat.Value    = NVL(.this_cMaterial, "")
                    loc_oPagina.txt_4c_DMat.Value   = NVL(.this_cDescMaterial, "")
                    loc_oPagina.txt_4c_Cmoeda.Value = NVL(.this_cMoeda, "")
                    loc_oPagina.txt_4c_Dmoeda.Value = NVL(.this_cDescMoeda, "")
                ENDWITH
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "BOParaForm")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Habilita (.T.) ou bloqueia (.F.) os 6 campos de filtro.
    *   Em cadastro: alterna conforme o modo INCLUIR/ALTERAR/VISUALIZAR.
    *   Em relatorio: nao ha modo, mas o metodo eh real e usado para bloquear
    *   os filtros enquanto a saida esta sendo gerada. Usa ReadOnly (e nao
    *   Enabled) para nao mudar as cores dos campos nem impedir a leitura do
    *   que esta na tela. PEMSTATUS antes de cada campo porque o metodo pode
    *   ser chamado pelo harness antes de a pagina estar montada.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHabilitar, loc_oPagina, loc_oErro
        TRY
            loc_lHabilitar = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .T.)
            loc_oPagina    = THIS.pgf_4c_Paginas.Page1
            IF VARTYPE(loc_oPagina) = "O"
                IF PEMSTATUS(loc_oPagina, "txt_4c_Datai", 5)
                    loc_oPagina.txt_4c_Datai.ReadOnly = !loc_lHabilitar
                ENDIF
                IF PEMSTATUS(loc_oPagina, "txt_4c_Dataf", 5)
                    loc_oPagina.txt_4c_Dataf.ReadOnly = !loc_lHabilitar
                ENDIF
                IF PEMSTATUS(loc_oPagina, "txt_4c_Mat", 5)
                    loc_oPagina.txt_4c_Mat.ReadOnly = !loc_lHabilitar
                ENDIF
                IF PEMSTATUS(loc_oPagina, "txt_4c_DMat", 5)
                    loc_oPagina.txt_4c_DMat.ReadOnly = !loc_lHabilitar
                ENDIF
                IF PEMSTATUS(loc_oPagina, "txt_4c_Cmoeda", 5)
                    loc_oPagina.txt_4c_Cmoeda.ReadOnly = !loc_lHabilitar
                ENDIF
                IF PEMSTATUS(loc_oPagina, "txt_4c_Dmoeda", 5)
                    loc_oPagina.txt_4c_Dmoeda.ReadOnly = !loc_lHabilitar
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "HabilitarCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - Devolve os filtros ao estado INICIAL da tela.
    *   Periodo: vazio nos dois campos - o legado NAO define data nenhuma no
    *   Init (Get_Datai/Get_Dataf ficam {} ate o usuario digitar), entao
    *   inventar DATE() aqui mudaria o resultado do relatorio.
    *   Material / Moeda: voltam ao default do Init legado (SigCdPam.Ouros e
    *   'AU '), aplicado por CarregarPadroesIniciais - a MESMA rotina que
    *   InicializarForm chama, para os dois caminhos nunca divergirem.
    *   Descricoes: vazias, porque quem as preenche eh o lookup do par.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCampos()
        LOCAL loc_oPagina, loc_oErro
        TRY
            loc_oPagina = THIS.pgf_4c_Paginas.Page1
            IF VARTYPE(loc_oPagina) = "O"
                loc_oPagina.txt_4c_Datai.Value  = {}
                loc_oPagina.txt_4c_Dataf.Value  = {}
                loc_oPagina.txt_4c_DMat.Value   = ""
                loc_oPagina.txt_4c_Dmoeda.Value = ""
                THIS.CarregarPadroesIniciais()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "LimparCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - Nome do contrato CRUD para recarregar a grade da Lista.
    *   SIGCOPCP nao tem lista de registros: o dump do SCX nao declara Grid,
    *   nem AddCursor com grade, nem Page1/Page2 - a unica pagina eh a de
    *   filtros, e os dados consultados vao para o cursor do FRX (TmpImp), nao
    *   para a tela. Criar aqui uma grade seria inventar superficie que o
    *   legado nao tem (viola o PILAR 1). Devolve .T. para o pipeline seguir.
    *   PUBLIC de proposito: o harness chama oForm.CarregarLista() de FORA da
    *   classe (CLAUDE.md regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - Nome do contrato CRUD para ligar/desligar a barra
    *   conforme o modo (LISTA/INCLUIR/ALTERAR/VISUALIZAR/EXCLUIR).
    *   SIGCOPCP nao tem modo: o btnReport legado nunca desabilita botao algum
    *   - os 4 (Visualizar / Imprimir / Arquivos Email / Encerrar) ficam
    *   sempre disponiveis. Este metodo eh o funil que GARANTE isso, repondo
    *   Enabled = .T. nos botoes que existirem - e eh o lugar certo para
    *   reabilita-los depois de um HabilitarCampos(.F.) (CLAUDE.md regra #40).
    *   Percorre por ButtonCount, nunca por indice fixo (CLAUDE.md regra #3).
    *   PUBLIC de proposito: o harness chama oForm.AjustarBotoesPorModo() de
    *   FORA da classe.
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_nI, loc_oErro
        TRY
            IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
                FOR loc_nI = 1 TO THIS.cmg_4c_Botoes.ButtonCount
                    THIS.cmg_4c_Botoes.Buttons(loc_nI).Enabled = .T.
                ENDFOR
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "AjustarBotoesPorModo")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera BO de relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.this_oRelatorio = .NULL.
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE
