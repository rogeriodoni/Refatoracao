*==============================================================================
* FORMBUSCAAUXILIAR.PRG
* Classe para busca em tabelas auxiliares/relacionadas
*
* Replica funcionalidade do fwbuscaext do framework antigo
* Aparencia visual identica ao legado
*
* REGRAS APLICADAS:
* - Nomenclatura: loc_ para locais, par_ para parametros, this_ para classe
* - Controles: tipo_4c_Nome (grd_4c_, cmd_4c_)
* - Init() SEMPRE retorna .T. para garantir criacao do objeto
* - Usa Hide() em vez de Release() para permitir leitura de propriedades
* - Caller deve chamar Release() apos ler valores
*==============================================================================

DEFINE CLASS FormBuscaAuxiliar AS FormBase

    *-- Propriedades do form (baseado no fwbuscaext do framework legado).
    *-- Width/Height sao RECALCULADOS no Show (ConfigurarGrid), como o
    *-- fwbuscaext.Show: largura = soma das colunas + 64 (+10 do form) e altura
    *-- = grade (82+225) + botao Mais (5+56) + 5 = 373.
    Height = 373
    Width = 374
    KeyPreview = .T.    && Enter seleciona / ESC sai (fwbuscaext.KeyPress)
    Caption = "Procura"
    AutoCenter = .T.
    BorderStyle = 2
    MaxButton = .F.
    MinButton = .F.
    WindowType = 1      && Modal
    ShowWindow = 1      && In Top-Level Form (compativel com modal)
    ControlBox = .F.    && Sem menu de controle (legado)
    TitleBar = 0        && Sem barra de titulo (legado)
    Themes = .F.        && Sem temas do Windows (legado)
    FontName = "Verdana"
    FontSize = 8

    *-- Propriedades de controle (nomenclatura: this_ + tipo)
    this_cTabela = ""
    this_cCursorDestino = ""
    this_cCampoBusca = ""
    this_cValorBusca = ""
    this_cTitulo = "Procura"
    this_cDynForeColor = ""

    *-- Propriedades de status
    this_lAchouRegistro = .F.
    this_lSelecionou = .F.

    *-- API DefinirCursor/Mostrar: campos de codigo e descricao + resultado
    this_cCampoCodigo     = ""
    this_cCampoDescricao  = ""
    cCodigoSelecionado    = ""
    cDescricaoSelecionada = ""

    *-- Array de colunas [nome, mascara, titulo]
    DIMENSION this_aColunas[1, 3]
    this_nColunas = 0

    *-- Botao "Mais" (cmdOk do fwbuscaext): recarrega com mais linhas quando a
    *-- busca foi limitada por par_nMaxLinhas
    this_nConn       = 0
    this_cSQLSemTop  = ""   && consulta sem o "SELECT [TOP n]" inicial
    this_nMaxLinhas  = 0
    this_nPassoLinhas = 0

    *--------------------------------------------------------------------------
    * INIT - Construtor
    * REGRA: SEMPRE retorna .T. para garantir criacao do objeto
    * Use propriedades this_lAchouRegistro e this_lSelecionou para verificar status
    *
    * Parametros:
    *   par_nConn - Handle da conexao SQL
    *   par_cTabela - Nome da tabela
    *   par_cCursor - Nome do cursor de destino
    *   par_cCampo - Campo de busca
    *   par_cValor - Valor a buscar
    *   par_cTitulo - Titulo da janela
    *   par_lBuscaExata - Se .T., busca apenas exata (opcional, default .F.)
    *   par_lMostraGrid - Se .T., mostra grid imediatamente (opcional, default .F.)
    *   par_cFiltro - Filtro WHERE adicional (opcional, ex: "campo = 'X'")
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_nConn, par_cTabela, par_cCursor, par_cCampo, par_cValor, par_cTitulo, par_lBuscaExata, par_lMostraGrid, par_cFiltro, par_nMaxLinhas)
        LOCAL loc_cSQL, loc_nResultado, loc_cIconPath, loc_cFiltro, loc_lBuscaExata, loc_cTop

        loc_cIconPath = gc_4c_CaminhoIcones

        * Trata parametros opcionais com valores padrao
        loc_lBuscaExata = IIF(VARTYPE(par_lBuscaExata) = "L", par_lBuscaExata, .F.)
        loc_cFiltro = IIF(VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro), par_cFiltro, "")
        *-- par_nMaxLinhas (opcional): limite de linhas da busca parcial e da lista completa,
        *-- como o 8o parametro do fwbuscaext legado (500/1000 em SigCdPro). Sem ele, tabela
        *-- grande (SigCdPro) com SELECT * estoura "File ...tmp is too large".
        loc_cTop = IIF(VARTYPE(par_nMaxLinhas) = "N" AND par_nMaxLinhas > 0, ;
            "TOP " + TRANSFORM(INT(par_nMaxLinhas)) + " ", "")

        * Configura aparencia visual (legado)
        THIS.Picture = loc_cIconPath + "fundo_cadastro.jpg"

        * Cria controles dinamicamente
        THIS.CriarControles()

        *-- Se chamado sem parametros (modo setar propriedades manualmente), retornar
        IF VARTYPE(par_cTabela) != "C"
            RETURN .T.
        ENDIF

        * Guarda parametros
        THIS.this_cTabela = par_cTabela
        THIS.this_cCursorDestino = IIF(VARTYPE(par_cCursor) = "C", par_cCursor, "cursor_4c_Busca")
        THIS.this_cCampoBusca = IIF(VARTYPE(par_cCampo) = "C", par_cCampo, "")
        THIS.this_cValorBusca = IIF(VARTYPE(par_cValor) = "C", UPPER(ALLTRIM(par_cValor)), "")

        IF VARTYPE(par_cTitulo) = "C" AND !EMPTY(par_cTitulo)
            *-- fwbuscaext.Init: .Caption = Proper(AllTrim(lcTitulo)), copiado nos dois labels da faixa
            THIS.this_cTitulo = PROPER(ALLTRIM(par_cTitulo))
            THIS.Caption = THIS.this_cTitulo
            THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.this_cTitulo
            THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.this_cTitulo
        ENDIF
        THIS.this_nConn = par_nConn
        THIS.this_nMaxLinhas = IIF(VARTYPE(par_nMaxLinhas) = "N" AND par_nMaxLinhas > 0, INT(par_nMaxLinhas), 0)
        THIS.this_nPassoLinhas = THIS.this_nMaxLinhas

        * Monta clausula WHERE com filtro adicional
        LOCAL loc_cWhere
        loc_cWhere = ""
        IF !EMPTY(loc_cFiltro)
            loc_cWhere = " AND (" + loc_cFiltro + ")"
        ENDIF

        * Primeiro tenta busca exata - usa CAST para evitar erro de conversao
        loc_cSQL = "SELECT * FROM " + par_cTabela + " " + ;
                "WHERE CAST(" + par_cCampo + " AS VARCHAR(50)) = " + EscaparSQL(THIS.this_cValorBusca) + ;
                loc_cWhere

        loc_nResultado = SQLEXEC(par_nConn, loc_cSQL, par_cCursor)

        IF loc_nResultado > 0 AND RECCOUNT(par_cCursor) = 1
            * Encontrou registro exato
            THIS.this_lAchouRegistro = .T.
            THIS.this_lSelecionou = .T.
            RETURN .T.  && REGRA: Sempre .T. para criar objeto
        ENDIF

        * Nao encontrou exato, busca parcial
        IF USED(par_cCursor)
            USE IN (par_cCursor)
        ENDIF

        THIS.this_cSQLSemTop = "* FROM " + par_cTabela + " " + ;
                "WHERE CAST(" + par_cCampo + " AS VARCHAR(50)) LIKE " + EscaparSQL(THIS.this_cValorBusca + "%") + ;
                loc_cWhere + " " + ;
                "ORDER BY " + par_cCampo
        loc_cSQL = "SELECT " + loc_cTop + THIS.this_cSQLSemTop

        loc_nResultado = SQLEXEC(par_nConn, loc_cSQL, par_cCursor)

        IF loc_nResultado < 0 OR RECCOUNT(par_cCursor) = 0
            *-- Fallback SHOW-ALL (Erro114 2026-08-13): busca parcial retornou 0
            *   rows (ou erro). Antes o cursor era FECHADO e o picker abria vazio.
            *   Agora: re-consulta SEM filtro do campo para exibir todos os
            *   registros disponiveis (respeitando par_cFiltro adicional).
            IF USED(par_cCursor)
                USE IN (par_cCursor)
            ENDIF
            LOCAL loc_cWhereAll
            loc_cWhereAll = ""
            IF !EMPTY(loc_cFiltro)
                loc_cWhereAll = " WHERE (" + loc_cFiltro + ")"
            ENDIF
            THIS.this_cSQLSemTop = "* FROM " + par_cTabela + " " + loc_cWhereAll + ;
                       " ORDER BY " + par_cCampo
            loc_cSQL = "SELECT " + loc_cTop + THIS.this_cSQLSemTop
            loc_nResultado = SQLEXEC(par_nConn, loc_cSQL, par_cCursor)
            THIS.this_lAchouRegistro = .F.
            THIS.this_lSelecionou = .F.
            IF loc_nResultado < 0 OR !USED(par_cCursor) OR RECCOUNT(par_cCursor) = 0
                *-- Tabela realmente vazia (ou erro): fecha cursor
                IF USED(par_cCursor)
                    USE IN (par_cCursor)
                ENDIF
            ENDIF
            RETURN .T.  && REGRA: Sempre .T. para criar objeto
        ENDIF

        THIS.this_lAchouRegistro = .F.
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarControles - Cria controles com a aparencia do fwbuscaext
    * (framework.vcx): faixa cntSombra, GridProc e o grupo cmdGprocessa so com
    * o botao "Mais" (cmdOk). O fwbuscaext NAO tem Selecionar/Cancelar:
    * Enter ou duplo clique escolhe, ESC sai (KeyPress/GridProc.DblClick).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarControles()

        *-- Faixa do titulo (cntSombra: 918 de largura, o form recorta)
        THIS.AddObject("cnt_4c_Cabecalho", "Container")
        WITH THIS.cnt_4c_Cabecalho
            .Top = 0
            .Left = 0
            .Width = 918
            .Height = 80
            .BackColor = RGB(100, 100, 100)
            .BorderWidth = 0
            .Visible     = .T.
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
            .AutoSize  = .F.
            .Left = 10
            .Top = 18
            .Width     = 769
            .Height    = 40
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
            .AutoSize  = .F.
            .Left = 10
            .Top = 17
            .Width     = 769
            .Height    = 46
            .Visible = .T.
        ENDWITH

        *-- GridProc: geometria do fwbuscaext.Show (Left 5, Height 225, cabecalho e linha 16)
        THIS.AddObject("grd_4c_Lista", "Grid")
        WITH THIS.grd_4c_Lista
            .Left = 5
            .Top = 82
            .Width = THIS.Width - 10
            .Height = 225
            .FontName = "Tahoma"
            .FontSize = 8
            .RecordSourceType = 1
            .ReadOnly = .T.
            .DeleteMark = .F.
            .AllowHeaderSizing = .F.
            .AllowRowSizing = .F.
            .HeaderHeight = 16
            .RowHeight = 16
            .ScrollBars = 2         && Somente vertical (legado)
            .GridLineColor = RGB(238, 238, 238)
            .HighlightStyle = 2
            .HighlightBackColor = RGB(0, 255, 255)   && linha corrente ciano, como no legado
            .HighlightForeColor = RGB(0, 0, 0)
            .Visible = .T.
        ENDWITH

        *-- cmdGprocessa: grupo transparente so com o "Mais" (cmdZoom so existe com coluna de imagem)
        THIS.AddObject("cnt_4c_Botoes", "Container")
        WITH THIS.cnt_4c_Botoes
            .Top = 312
            .Left = THIS.Width - 79
            .Width = 74
            .Height = 56
            .BackStyle = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        THIS.cnt_4c_Botoes.AddObject("cmd_4c_Mais", "CommandButton")
        WITH THIS.cnt_4c_Botoes.cmd_4c_Mais
            .Caption = "\<Mais"
            .Left = 5
            .Top = 5
            .Width = 64
            .Height = 46
            .FontName = "Comic Sans MS"
            .FontSize = 8
            .FontBold = .T.
            .WordWrap = .T.
            .Picture = gc_4c_CaminhoFramework + "imagens\a_save1.bmp"
            .MousePointer = 15
            .Themes = .F.
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(90, 90, 90)
            .Visible = .T.
        ENDWITH

        BINDEVENT(THIS.cnt_4c_Botoes.cmd_4c_Mais, "Click", THIS, "BtnMaisClick")
        BINDEVENT(THIS.grd_4c_Lista, "DblClick", THIS, "GridDblClick")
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
        THIS.PosicionarRodape()
        *-- sombra preta sempre com o MESMO texto do titulo branco (quem chama as vezes
        *-- troca so o lbl_4c_Titulo; a sombra ficava com o texto antigo por tras)
        THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption
        DODEFAULT(par_nStyle)
    ENDPROC

    *--------------------------------------------------------------------------
    * PosicionarRodape - "Mais" SEMPRE abaixo da grade e o form cresce para
    * caber (fwbuscaext.Show). Roda mesmo sem cursor e depois de qualquer
    * ajuste de altura da grade feito por quem chama.
    *--------------------------------------------------------------------------
    PROCEDURE PosicionarRodape()
        THIS.Width = MAX(THIS.Width, THIS.grd_4c_Lista.Left + THIS.grd_4c_Lista.Width + 5)
        THIS.cnt_4c_Botoes.Top  = THIS.grd_4c_Lista.Top + THIS.grd_4c_Lista.Height + 5
        THIS.cnt_4c_Botoes.Left = THIS.Width - THIS.cnt_4c_Botoes.Width - 5
        THIS.Height = THIS.cnt_4c_Botoes.Top + THIS.cnt_4c_Botoes.Height + 5
        THIS.AutoCenter = .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarGrid - colunas e tamanho do form como o fwbuscaext:
    *   mAddColuna: Courier New 9 nas celulas, cabecalho Arial 8 centralizado;
    *   mLeituraLista: largura = (tamanho * 7) + 10, grade = soma + 64 (min 128);
    *   Show: form = grade + 10, "Mais" no canto inferior direito, altura 373.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarGrid()
        LOCAL loc_nI, loc_cCampo, loc_cTitulo, loc_cMascara, loc_nLarguraGrade, loc_nLargura

        IF !USED(THIS.this_cCursorDestino)
            RETURN
        ENDIF

        THIS.LockScreen = .T.
        loc_nLarguraGrade = 0
        WITH THIS.grd_4c_Lista
            .RecordSource = THIS.this_cCursorDestino
            .ColumnCount = THIS.this_nColunas

            FOR loc_nI = 1 TO THIS.this_nColunas
                loc_cCampo   = THIS.this_aColunas[loc_nI, 1]
                loc_cMascara = THIS.this_aColunas[loc_nI, 2]
                loc_cTitulo  = THIS.this_aColunas[loc_nI, 3]
                loc_nLargura = THIS.LarguraColunaLegado(THIS.this_cCursorDestino, loc_cCampo, loc_cMascara)

                WITH .Columns(loc_nI)
                    .ControlSource = THIS.this_cCursorDestino + "." + loc_cCampo
                    .Movable   = .F.
                    .Resizable = .F.
                    .FontName  = "Courier New"
                    .FontSize  = 9
                    .Alignment = 3
                    IF !EMPTY(loc_cMascara) AND (TYPE(THIS.this_cCursorDestino + "." + loc_cCampo) != "N" OR LEFT(loc_cMascara, 1) = "9")
                        .InputMask = loc_cMascara
                    ENDIF
                    .Header1.Caption   = ALLTRIM(loc_cTitulo)
                    .Header1.FontName  = "Arial"
                    .Header1.FontSize  = 8
                    .Header1.Alignment = 2
                    .Text1.SelectedBackColor = RGB(0, 255, 255)   && celula corrente ciano (legado)
                    .Text1.SelectedForeColor = RGB(0, 0, 0)
                    .Width = loc_nLargura
                    *-- duplo clique na CELULA chega ao Text1, nao ao Grid
                    IF PEMSTATUS(THIS.grd_4c_Lista.Columns(loc_nI), "Text1", 5)
                        BINDEVENT(THIS.grd_4c_Lista.Columns(loc_nI).Text1, "DblClick", THIS, "GridDblClick")
                    ENDIF
                ENDWITH
                loc_nLarguraGrade = loc_nLarguraGrade + loc_nLargura
            ENDFOR

            *-- Cor dinamica opcional (ex.: conta inativa em vermelho); vazio = nao aplica
            IF !EMPTY(THIS.this_cDynForeColor)
                .SetAll("DynamicForeColor", THIS.this_cDynForeColor, "Column")
            ENDIF

            IF loc_nLarguraGrade > 0
                .Width = MAX(loc_nLarguraGrade + 64, 128)
            ENDIF
        ENDWITH

        THIS.Width  = THIS.grd_4c_Lista.Width + 10
        THIS.cnt_4c_Botoes.Left = THIS.Width - THIS.cnt_4c_Botoes.Width - 5
        THIS.cnt_4c_Botoes.Top  = THIS.grd_4c_Lista.Top + THIS.grd_4c_Lista.Height + 5
        THIS.Height = THIS.cnt_4c_Botoes.Top + THIS.cnt_4c_Botoes.Height + 5
        THIS.AutoCenter = .T.
        THIS.grd_4c_Lista.Refresh()
        THIS.LockScreen = .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * LarguraColunaLegado - formula do fwbuscaext/fwbuscaint:
    *   tamanho = Len(mascara) se mascara > 2 ou tipo nao C/D; senao Len(campo) (C) ou 10 (D)
    *   largura = Int(tamanho * 7) + 10
    * Desvios (para nao gerar coluna inutilizavel): numerico/datetime sem mascara usa a
    * largura do campo (o legado dava 10 px) e campo texto tem teto de 80 caracteres.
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
    * BtnMaisClick - cmdOk.Click do fwbuscaext: le mais um lote de linhas.
    * So tem efeito quando a busca foi limitada (par_nMaxLinhas); sem limite a
    * lista ja veio inteira.
    *--------------------------------------------------------------------------
    PROCEDURE BtnMaisClick()
        LOCAL loc_nRec
        IF THIS.this_nPassoLinhas > 0 AND !EMPTY(THIS.this_cSQLSemTop) AND USED(THIS.this_cCursorDestino)
            IF RECCOUNT(THIS.this_cCursorDestino) >= THIS.this_nMaxLinhas
                loc_nRec = RECNO(THIS.this_cCursorDestino)
                THIS.this_nMaxLinhas = THIS.this_nMaxLinhas + THIS.this_nPassoLinhas
                THIS.grd_4c_Lista.RecordSource = ""
                IF SQLEXEC(THIS.this_nConn, "SELECT TOP " + TRANSFORM(THIS.this_nMaxLinhas) + " " + ;
                        THIS.this_cSQLSemTop, THIS.this_cCursorDestino) > 0
                    THIS.ConfigurarGrid()
                    IF BETWEEN(loc_nRec, 1, RECCOUNT(THIS.this_cCursorDestino))
                        GOTO loc_nRec IN (THIS.this_cCursorDestino)
                    ENDIF
                ELSE
                    MsgErro(CapturarErroSQL(), "Procura")
                ENDIF
            ENDIF
        ENDIF
        THIS.grd_4c_Lista.SetFocus()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSelecionarClick - Usuario selecionou registro
    * REGRA: Usa Hide() para manter objeto acessivel para leitura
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
        *-- fwbuscaext.KeyPress: Enter e ESC (sem Shift/Alt/Ctrl) fecham a busca;
        *-- Enter fica com a linha corrente, ESC sai sem escolher
        IF par_nShiftAltCtrl = 0 AND INLIST(par_nKeyCode, 13, 27)
            NODEFAULT
            THIS.this_lSelecionou = (par_nKeyCode = 13)
            THIS.Hide()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * QueryUnload - Trata fechamento pelo X
    *--------------------------------------------------------------------------
    PROCEDURE QueryUnload()
        THIS.this_lSelecionou = .F.
        THIS.Hide()
        NODEFAULT
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - NAO chama o FormBase.Destroy: aquele reconstroi o menu principal
    * inteiro (SET SYSMENU TO DEFAULT + CriarMenuPrincipal) para as telas
    * principais, e na janela de busca isso fazia o menu "remontar" a cada
    * selecao. A tela que abriu a busca continua restaurando o menu ao fechar.
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF !ISNULL(THIS.this_oBusinessObject)
            THIS.this_oBusinessObject = .NULL.
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * DefinirCursor - Configura cursor pre-populado para exibicao na grid
    *   API alternativa ao Init: popula cursor via SQLEXEC antes, depois
    *   chama DefinirCursor(cursor, campoCod, campoDesc, titulo) + Mostrar()
    *--------------------------------------------------------------------------
    PROCEDURE DefinirCursor(par_cCursor, par_cCampoCod, par_cCampoDesc, par_cTitulo)
        THIS.this_cCursorDestino  = par_cCursor
        THIS.this_cCampoCodigo    = par_cCampoCod
        THIS.this_cCampoDescricao = par_cCampoDesc
        THIS.this_nColunas        = 0
        DIMENSION THIS.this_aColunas[1, 3]
        THIS.mAddColuna(par_cCampoCod,  "", par_cCampoCod)
        THIS.mAddColuna(par_cCampoDesc, "", par_cCampoDesc)
        IF VARTYPE(par_cTitulo) = "C" AND !EMPTY(par_cTitulo)
            THIS.this_cTitulo = par_cTitulo
            IF VARTYPE(THIS.cnt_4c_Cabecalho) = "O"
                *-- os DOIS labels: so o branco deixava a sombra preta com "Procura" por tras
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = par_cTitulo
                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = par_cTitulo
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * Mostrar - Exibe form modal e retorna .T. se usuario selecionou
    *   Popula cCodigoSelecionado e cDescricaoSelecionada apos selecao.
    *--------------------------------------------------------------------------
    FUNCTION Mostrar()
        THIS.Show()
        IF THIS.this_lSelecionou AND USED(THIS.this_cCursorDestino)
            SELECT (THIS.this_cCursorDestino)
            THIS.cCodigoSelecionado    = ALLTRIM(EVALUATE(THIS.this_cCampoCodigo))
            THIS.cDescricaoSelecionada = ALLTRIM(EVALUATE(THIS.this_cCampoDescricao))
        ENDIF
        RETURN THIS.this_lSelecionou
    ENDFUNC

ENDDEFINE
