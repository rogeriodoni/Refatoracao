*==============================================================================
* FORMBUSCASIMPLES.PRG
* Formulario simples para exibir cursor ja carregado e permitir selecao
*
* Diferente do FormBuscaAuxiliar, este form NAO faz consultas SQL.
* O cursor deve ser carregado ANTES de criar o objeto.
*
* Uso:
*   SQLEXEC(gnConnHandle, "SELECT...", "cursor_4c_Busca")
*   loc_oForm = CREATEOBJECT("FormBuscaSimples", "cursor_4c_Busca", "Titulo")
*   loc_oForm.mAddColuna("campo1", "", "Coluna 1")
*   loc_oForm.mAddColuna("campo2", "", "Coluna 2")
*   loc_oForm.Show(1)
*   IF loc_oForm.this_lSelecionou
*       ? cursor_4c_Busca.campo1
*   ENDIF
*   loc_oForm.Release()
*==============================================================================

DEFINE CLASS FormBuscaSimples AS Form

    *-- Propriedades do form
    Height = 335      && fwbuscaint.Init: This.Height = 335 (largura recalculada no Show)
    Width = 374
    KeyPreview = .T.  && Enter escolhe / ESC sai (fwbuscaint.KeyPress)
    Caption = "Procura"
    AutoCenter = .T.
    BorderStyle = 2
    MaxButton = .F.
    MinButton = .F.
    WindowType = 1      && Modal
    ShowWindow = 1      && In Top-Level Form
    ControlBox = .F.    && Sem menu de controle
    TitleBar = 0        && Sem barra de titulo
    Themes = .F.        && Sem temas do Windows
    FontName = "Verdana"
    FontSize = 8

    *-- Propriedades de controle
    this_cCursorOrigem = ""
    this_cTitulo = "Procura"
    this_lSelecionou = .F.

    *-- Array de colunas [nome, mascara, titulo]
    DIMENSION this_aColunas[1, 3]
    this_nColunas = 0

    *--------------------------------------------------------------------------
    * INIT - Construtor
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_cCursor, par_cTitulo)
        LOCAL loc_cIconPath

        loc_cIconPath = gc_4c_CaminhoIcones

        * Guarda parametros
        THIS.this_cCursorOrigem = par_cCursor

        IF VARTYPE(par_cTitulo) = "C" AND !EMPTY(par_cTitulo)
            THIS.this_cTitulo = par_cTitulo
        ENDIF

        * Configura aparencia visual
        THIS.Picture = loc_cIconPath + "fundo_cadastro.jpg"

        * Cria controles
        THIS.CriarControles()

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarControles - aparencia do fwbuscaint (framework.vcx): faixa
    * cntSombra e GridProc, SEM botoes (Enter/duplo clique escolhe, ESC sai)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarControles()

        THIS.AddObject("cnt_4c_Cabecalho", "Container")
        WITH THIS.cnt_4c_Cabecalho
            .Top = 0
            .Left = 0
            .Width = 1164
            .Height = 80
            .BackColor = RGB(100, 100, 100)
            .BorderWidth = 0
        ENDWITH

        THIS.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
        WITH THIS.cnt_4c_Cabecalho.lbl_4c_Sombra
            .Caption = THIS.this_cTitulo
            .FontName = "Tahoma"
            .FontSize = 18
            .FontBold = .T.
            .WordWrap = .T.
            .Alignment = 0
            .ForeColor = RGB(0, 0, 0)
            .BackStyle = 0
            .AutoSize = .F.
            .Left = 10
            .Top = 18
            .Width = 769
            .Height = 40
            .Visible = .T.
        ENDWITH

        THIS.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
        WITH THIS.cnt_4c_Cabecalho.lbl_4c_Titulo
            .Caption = THIS.this_cTitulo
            .FontName = "Tahoma"
            .FontSize = 18
            .FontBold = .T.
            .WordWrap = .T.
            .Alignment = 0
            .ForeColor = RGB(255, 255, 255)
            .BackStyle = 0
            .AutoSize = .F.
            .Left = 10
            .Top = 17
            .Width = 769
            .Height = 46
            .Visible = .T.
        ENDWITH

        *-- GridProc do fwbuscaint (Init: Height 240; Show: cabecalho/linha 16)
        THIS.AddObject("grd_4c_Lista", "Grid")
        WITH THIS.grd_4c_Lista
            .Left = 3
            .Top = 82
            .Width = THIS.Width - 6
            .Height = 240
            .FontName = "Verdana"
            .FontSize = 8
            .RecordSourceType = 1
            .ReadOnly = .T.
            .DeleteMark = .F.
            .AllowHeaderSizing = .F.
            .AllowRowSizing = .F.
            .HeaderHeight = 16
            .RowHeight = 16
            .ScrollBars = 2
            .GridLineColor = RGB(238, 238, 238)
            .HighlightStyle = 2
            .HighlightBackColor = RGB(0, 255, 255)
            .HighlightForeColor = RGB(0, 0, 0)
            .Visible = .T.
        ENDWITH

        BINDEVENT(THIS.grd_4c_Lista, "DblClick", THIS, "GridDblClick")

        THIS.cnt_4c_Cabecalho.Visible = .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * mAddColuna - Adiciona coluna ao grid
    *--------------------------------------------------------------------------
    PROCEDURE mAddColuna(par_cCampo, par_cMascara, par_cTitulo)
        THIS.this_nColunas = THIS.this_nColunas + 1

        DIMENSION THIS.this_aColunas[THIS.this_nColunas, 3]
        THIS.this_aColunas[THIS.this_nColunas, 1] = par_cCampo
        THIS.this_aColunas[THIS.this_nColunas, 2] = IIF(VARTYPE(par_cMascara) = "C", par_cMascara, "")
        THIS.this_aColunas[THIS.this_nColunas, 3] = IIF(VARTYPE(par_cTitulo) = "C", par_cTitulo, "")
    ENDPROC

    *--------------------------------------------------------------------------
    * Show - Exibe o formulario
    *--------------------------------------------------------------------------
    PROCEDURE Show(par_nStyle)
        THIS.ConfigurarGrid()
        *-- sombra preta sempre com o MESMO texto do titulo branco
        THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption
        *-- grade nunca passa do form (fwbuscaint nao tem botoes; nada fica por tras dela)
        THIS.Height = MAX(THIS.Height, THIS.grd_4c_Lista.Top + THIS.grd_4c_Lista.Height + 13)
        DODEFAULT(par_nStyle)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarGrid - colunas como o fwbuscaint.mAddColuna (Courier New 9,
    * cabecalho Arial 8 centralizado, largura = tamanho * 7 + 10) e tamanho do
    * form como o fwbuscaint.Show: grade = 45 + soma das colunas, form = grade + 5,
    * altura 335 (Init).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarGrid()
        LOCAL loc_nI, loc_cCampo, loc_cTitulo, loc_cMascara, loc_nLargura, loc_nLarguraGrade

        IF !USED(THIS.this_cCursorOrigem)
            RETURN
        ENDIF

        THIS.LockScreen = .T.
        loc_nLarguraGrade = 45
        WITH THIS.grd_4c_Lista
            .RecordSource = THIS.this_cCursorOrigem
            .ColumnCount = THIS.this_nColunas

            FOR loc_nI = 1 TO THIS.this_nColunas
                loc_cCampo   = THIS.this_aColunas[loc_nI, 1]
                loc_cMascara = THIS.this_aColunas[loc_nI, 2]
                loc_cTitulo  = THIS.this_aColunas[loc_nI, 3]
                loc_nLargura = THIS.LarguraColunaLegado(THIS.this_cCursorOrigem, loc_cCampo, loc_cMascara)

                WITH .Columns(loc_nI)
                    .ControlSource = THIS.this_cCursorOrigem + "." + loc_cCampo
                    .Movable   = .F.
                    .Resizable = .F.
                    .FontName  = "Courier New"
                    .FontSize  = 9
                    .Alignment = 3
                    IF !EMPTY(loc_cMascara) AND (TYPE(THIS.this_cCursorOrigem + "." + loc_cCampo) != "N" OR LEFT(loc_cMascara, 1) = "9")
                        .InputMask = loc_cMascara
                    ENDIF
                    .Header1.Caption   = ALLTRIM(loc_cTitulo)
                    .Header1.FontName  = "Arial"
                    .Header1.FontSize  = 8
                    .Header1.Alignment = 2
                    .Text1.SelectedBackColor = RGB(0, 255, 255)   && celula corrente ciano (legado)
                    .Text1.SelectedForeColor = RGB(0, 0, 0)
                    .Width = loc_nLargura
                ENDWITH
                *-- duplo clique na CELULA chega ao Text1, nao ao Grid
                IF PEMSTATUS(.Columns(loc_nI), "Text1", 5)
                    BINDEVENT(.Columns(loc_nI).Text1, "DblClick", THIS, "GridDblClick")
                ENDIF
                loc_nLarguraGrade = loc_nLarguraGrade + loc_nLargura
            ENDFOR
            .Width = loc_nLarguraGrade
        ENDWITH

        THIS.Width  = THIS.grd_4c_Lista.Width + 5
        THIS.Height = 335
        THIS.AutoCenter = .T.
        THIS.grd_4c_Lista.Refresh()
        THIS.LockScreen = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * LarguraColunaLegado - mesma formula do fwbuscaint.mAddColuna
    * (ver FormBuscaAuxiliar.LarguraColunaLegado para os desvios)
    *--------------------------------------------------------------------------
    PROCEDURE LarguraColunaLegado(par_cCursor, par_cCampo, par_cMascara)
        LOCAL loc_cTipo, loc_nTam, loc_oErro
        loc_nTam = 10
        TRY
            loc_cTipo = TYPE(par_cCursor + "." + par_cCampo)
            DO CASE
                CASE LEN(par_cMascara) > 2 OR (!INLIST(loc_cTipo, "C", "D") AND !EMPTY(par_cMascara))
                    loc_nTam = LEN(par_cMascara)
                CASE loc_cTipo = "C"
                    loc_nTam = FSIZE(par_cCampo, par_cCursor)
                CASE loc_cTipo = "D"
                    loc_nTam = 10
                CASE loc_cTipo = "T"
                    loc_nTam = 19
                CASE INLIST(loc_cTipo, "N", "I", "Y", "B", "F")
                    loc_nTam = MAX(FSIZE(par_cCampo, par_cCursor), 4)
                CASE loc_cTipo = "L"
                    loc_nTam = 3
            ENDCASE
        CATCH TO loc_oErro
            loc_nTam = 10
        ENDTRY
        loc_nTam = MIN(MAX(loc_nTam, 1), 80)
        RETURN INT(loc_nTam * 7) + 10
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSelecionarClick - Usuario selecionou registro
    *--------------------------------------------------------------------------
    PROCEDURE BtnSelecionarClick()
        THIS.this_lSelecionou = .T.
        THIS.Hide()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Usuario cancelou
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        THIS.this_lSelecionou = .F.
        THIS.Hide()
    ENDPROC

    *--------------------------------------------------------------------------
    * GridDblClick - Duplo clique seleciona
    *--------------------------------------------------------------------------
    PROCEDURE GridDblClick()
        THIS.this_lSelecionou = .T.
        THIS.Hide()
    ENDPROC

    *--------------------------------------------------------------------------
    * KeyPress - Trata ESC
    *--------------------------------------------------------------------------
    PROCEDURE KeyPress(par_nKeyCode, par_nShiftAltCtrl)
        *-- fwbuscaint.KeyPress: Enter e ESC (sem Shift/Alt/Ctrl) fecham; Enter fica com a linha
        IF par_nShiftAltCtrl = 0 AND INLIST(par_nKeyCode, 13, 27)
            NODEFAULT
            THIS.this_lSelecionou = (par_nKeyCode = 13)
            THIS.Hide()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * QueryUnload - Trata fechamento
    *--------------------------------------------------------------------------
    PROCEDURE QueryUnload()
        THIS.this_lSelecionou = .F.
        THIS.Hide()
        NODEFAULT
    ENDPROC

ENDDEFINE
