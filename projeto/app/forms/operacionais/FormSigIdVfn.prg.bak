*============================================================================
* FormSigIdVfn.prg - Conferencia de Encerramento (Baixa de Etiquetas)
* Migracao de: SigIdVfn.SCX (SIGIDVFN) | Tipo: OPERACIONAL (dialogo plano)
* Herda: FormBase | Sem PageFrame - layout plano identico ao legado
* Tabela principal: SigMvHst (historico) | BO: SigIdVfnBO
*============================================================================

DEFINE CLASS FormSigIdVfn AS FormBase

    *--------------------------------------------------------------------------
    * Propriedades visuais identicas ao SCX legado (PILAR 1)
    *--------------------------------------------------------------------------
    Width       = 690
    Height      = 463
    AutoCenter  = .T.
    TitleBar    = 0
    ShowWindow  = 1
    ControlBox  = .F.
    Closable    = .F.
    MaxButton   = .F.
    MinButton   = .F.
    WindowType  = 1
    DataSession = 2
    BorderStyle = 2
    ShowTips    = .T.
    Caption     = "Confer" + CHR(234) + "ncia de Encerramento"

    *--------------------------------------------------------------------------
    * Business Object
    *--------------------------------------------------------------------------
    this_oBusinessObject = .NULL.

    *--------------------------------------------------------------------------
    * Guardas de reentrancia dos lookups (CLAUDE.md regra #37/#47): os
    * handlers de LostFocus abrem picker MODAL (FormBuscaAuxiliar); o picker
    * tira e devolve o foco, o que poderia redisparar o proprio LostFocus -
    * sem a guarda, abriria um segundo dialogo empilhado.
    *--------------------------------------------------------------------------
    this_lEmLookupCdGrEstoque = .F.
    this_lEmLookupDsGrEstoque = .F.
    this_lEmLookupCdEstoque   = .F.
    this_lEmLookupDsEstoque   = .F.
    this_lEmValidacaoLeitura  = .F.

    *--------------------------------------------------------------------------
    * Guarda de reentrancia da gravacao (botao Ok). O handler abre dialogos
    * MODAIS (confirmacao e, nas falhas, aviso de etiqueta ja movimentada):
    * enquanto um deles esta aberto o VFP segue processando a fila de eventos,
    * e um segundo clique no Ok reentraria no mesmo metodo - gravando a
    * conferencia DUAS vezes. Liberada no wrapper, nunca no corpo, para que
    * saida antecipada nao deixe a flag presa e mate o botao (regra #37).
    *--------------------------------------------------------------------------
    this_lEmGravacao          = .F.

    *--------------------------------------------------------------------------
    * Par codigo/descricao devolvido pelo match exato dos lookups (BuscarExato)
    *--------------------------------------------------------------------------
    this_cLkpCod  = ""
    this_cLkpDesc = ""

    *==========================================================================
    * Init
    * DODEFAULT() -> FormBase.Init() -> InicializarForm()
    * FormBase.Init() tambem corrige SET DATE/CENTURY para DataSession=2
    *==========================================================================
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *==========================================================================
    * InicializarForm
    * Cria o Business Object, os cursores locais (legado: PROCEDURE Load) e
    * monta a estrutura visual: cabecalho, grade de etiquetas e botoes de acao.
    *
    * CriarCursores() roda ANTES de ConfigurarPageFrame() porque a grade liga
    * RecordSource / Column.ControlSource / DynamicForeColor em
    * cursor_4c_Dados: alias inexistente estoura "Alias ... is not found"
    * dentro deste TRY e a tela nao abre (CLAUDE.md regra #41).
    *==========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigIdVfnBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Erro ao criar SigIdVfnBO." + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                        "Erro em FormSigIdVfn.InicializarForm")
            ELSE
                IF FILE(gc_4c_CaminhoIcones + "new_background.jpg")
                    THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
                ENDIF

                THIS.CriarCursores()
                THIS.CarregarOperacoes()
                THIS.ConfigurarPageFrame()
                THIS.TornarControlesVisiveis(THIS)

                *-- Estado inicial do legado (fim do Init: Get_Leitura.Value =
                *-- '' / Load: TmpEnc com um registro em branco e TmpBaixa
                *-- vazio). Fecha com HabilitarCampos, que aplica os When().
                THIS.LimparCampos()

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSigIdVfn.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ConfigurarPageFrame
    * SIGIDVFN (SCX legado, Width=690 Height=463) eh dialogo PLANO sem
    * PageFrame. PILAR 1 (UX pixel-perfect): manter layout flat identico ao
    * legado ao inves de introduzir abas artificialmente. Por isso o form NAO
    * tem os metodos de configuracao/alternancia de Page: nao existe Page de
    * Lista nem de Dados a alternar, e criar um PageFrame com 6 botoes CRUD
    * seria inventar superficie que o legado nao tem (o SCX tem exatamente
    * DOIS botoes de acao - Ok e Encerrar).
    *
    * ORDEM IMPORTA: os botoes de acao ficam em Top = 3 com Height = 100 (da
    * classe fwbtng), portanto DENTRO da area da faixa do cabecalho
    * (Top 0..80). Eles tem de ser criados DEPOIS dela para desenhar por cima
    * (CLAUDE.md regra #11).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.ConfigurarCabecalho()
        THIS.ConfigurarCampos()
        THIS.ConfigurarGrade()
        THIS.ConfigurarBotoesAcao()
    ENDPROC

    *==========================================================================
    * ConfigurarCabecalho
    * Container cinza escuro com titulos sobrepostos (cntSombra do legado)
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho()
        THIS.AddObject("cnt_4c_Sombra", "Container")
        WITH THIS.cnt_4c_Sombra
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BorderWidth = 0
            .BackStyle   = 1
            .BackColor   = RGB(100,100,100)
            .Visible     = .T.
        ENDWITH

        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
            .FontBold      = .T.
            .FontName      = "Tahoma"
            .FontSize      = 18
            .FontUnderline = .F.
            .WordWrap      = .T.
            .Alignment     = 0
            .AutoSize      = .F.
            .BackStyle     = 0
            .Height        = 40
            .Left          = 10
            .Top           = 18
            .Width         = 769
            .ForeColor     = RGB(0,0,0)
            .Caption       = THIS.Caption   && legado Init: lblSombra.Caption = ThisForm.Caption
        ENDWITH

        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
            .FontBold      = .T.
            .FontName      = "Tahoma"
            .FontSize      = 18
            .WordWrap      = .T.
            .Alignment     = 0
            .AutoSize      = .F.
            .BackStyle     = 0
            .Height        = 46
            .Left          = 10
            .Top           = 17
            .Width         = 769
            .ForeColor     = RGB(255,255,255)
            .Caption       = THIS.Caption   && legado Init: lblTitulo.Caption = ThisForm.Caption
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarCampos
    * Campos de dados do dialogo plano (SIGIDVFN - sem PageFrame, regra ja
    * documentada em ConfigurarPageFrame). Geometria e captions transcritos
    * do dump (tasks\task849\layout.json); MaxLength de cada codigo/descricao
    * vem do schema.sql (CLAUDE.md regra #19), NUNCA do Width em pixels:
    *   - Conta de Estoque  -> SigCdCli.iclis char(10) / rclis char(50)
    *   - Grupo de Estoque  -> SigCdGrp.cgrus char(3)  / dgrus char(20)
    *
    * Fase 6 completa os ultimos campos (Get_Leitura/Label1 + Shapes
    * decorativos) e cabeia os lookups (fAcessoContab/fAcessoContas) e a
    * validacao do codigo de barras via BINDEVENT. O equivalente aos When()
    * do legado (Get_Cd/Ds_Estoque e Get_Cd/Ds_GrEstoque so editaveis depois
    * que Get_Leitura foi preenchido) vira AtualizarHabilitacaoCampos(),
    * chamado sempre que algum desses campos muda - .Enabled = .F. impede o
    * foco/edicao, que eh o efeito pratico do When retornar .F.
    *
    * ForeColor RGB(90,90,90): a classe say do legado nao declara ForeColor
    * (CLAUDE.md regra #12) - as Pages/Page do form (aqui, o proprio form)
    * usam Picture clara (new_background.jpg) sobre BackColor escuro.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCampos()
        *-- Say1: "Grupo Estoque :"
        THIS.AddObject("lbl_4c_LblGrEstoque", "Label")
        WITH THIS.lbl_4c_LblGrEstoque
            .Top        = 136
            .Left       = 116
            .Width      = 80
            .Height     = 15
            .FontName   = "Tahoma"
            .FontSize   = 8
            .Alignment  = 0
            .AutoSize   = .F.
            .BackStyle  = 0
            .ForeColor  = RGB(90, 90, 90)
            .Caption    = "Grupo Estoque :"
            .Visible    = .T.
        ENDWITH

        *-- Get_Cd_GrEstoque: codigo do grupo contabil de estoque
        *-- (SigCdGcr.codigos char(10)) - MaxLength do dump legado
        THIS.AddObject("txt_4c_Cd_GrEstoque", "TextBox")
        WITH THIS.txt_4c_Cd_GrEstoque
            .Top        = 132
            .Left       = 208
            .Width      = 80
            .Height     = 25
            .FontName   = "Courier New"
            .FontSize   = 8
            .Format     = "K"
            .MaxLength  = 10
            .Value      = ""
            .Visible    = .T.
        ENDWITH

        *-- Get_Ds_GrEstoque: descricao do grupo contabil de estoque
        *-- (SigCdGcr.descrs char(40)) - MaxLength 20 vem do dump legado
        THIS.AddObject("txt_4c_Ds_GrEstoque", "TextBox")
        WITH THIS.txt_4c_Ds_GrEstoque
            .Top        = 132
            .Left       = 289
            .Width      = 150
            .Height     = 25
            .FontName   = "Courier New"
            .FontSize   = 8
            .Format     = "K"
            .MaxLength  = 20
            .Value      = ""
            .Visible    = .T.
        ENDWITH

        *-- lbl_estoque: "Estoque :"
        THIS.AddObject("lbl_4c_LblEstoque", "Label")
        WITH THIS.lbl_4c_LblEstoque
            .Top        = 163
            .Left       = 148
            .Width      = 48
            .Height     = 15
            .FontName   = "Tahoma"
            .FontSize   = 8
            .Alignment  = 0
            .AutoSize   = .F.
            .BackStyle  = 0
            .ForeColor  = RGB(90, 90, 90)
            .Caption    = "Estoque :"
            .Visible    = .T.
        ENDWITH

        *-- Get_Cd_Estoque: codigo da conta de estoque (SigCdCli.iclis char(10))
        THIS.AddObject("txt_4c_Cd_Estoque", "TextBox")
        WITH THIS.txt_4c_Cd_Estoque
            .Top          = 158
            .Left         = 208
            .Width        = 80
            .Height       = 25
            .FontName     = "Courier New"
            .FontSize     = 9
            .FontBold     = .F.
            .FontItalic   = .F.
            .FontUnderline = .F.
            .Alignment    = 0
            .BackStyle    = 1
            .BorderStyle  = 1
            .SpecialEffect = 0
            .ForeColor    = RGB(0, 0, 0)
            .Format       = "K"
            .MaxLength    = 10
            .Value        = ""
            .Visible      = .T.
        ENDWITH

        *-- Get_Ds_Estoque: descricao da conta de estoque
        *-- (SigCdCli.rclis char(50)) - MaxLength 40 vem do dump legado
        THIS.AddObject("txt_4c_Ds_Estoque", "TextBox")
        WITH THIS.txt_4c_Ds_Estoque
            .Top        = 158
            .Left       = 289
            .Width      = 241
            .Height     = 25
            .FontName   = "Courier New"
            .FontSize   = 8
            .Format     = "K"
            .MaxLength  = 40
            .Value      = ""
            .Visible    = .T.
        ENDWITH

        *-- Label1: "Operacao :"
        THIS.AddObject("lbl_4c_Leitura", "Label")
        WITH THIS.lbl_4c_Leitura
            .Top        = 111
            .Left       = 140
            .Width      = 56
            .Height     = 15
            .FontName   = "Tahoma"
            .FontSize   = 8
            .Alignment  = 0
            .AutoSize   = .F.
            .BackStyle  = 0
            .ForeColor  = RGB(90, 90, 90)
            .Caption    = "Opera" + CHR(231) + CHR(227) + "o :"
            .Visible    = .T.
        ENDWITH

        *-- Get_Leitura: codigo de barras lido na conferencia (12 digitos)
        THIS.AddObject("txt_4c_Leitura", "TextBox")
        WITH THIS.txt_4c_Leitura
            .Top        = 108
            .Left       = 208
            .Width      = 99
            .Height     = 23
            .FontName   = "Tahoma"
            .FontSize   = 8
            .Alignment  = 3
            .InputMask  = "999999999999"
            .MaxLength  = 12
            .TabIndex   = 1
            .Value      = ""
            .Visible    = .T.
        ENDWITH

        *-- Shape3: acento decorativo ao lado do cabecalho (legado - so visual)
        THIS.AddObject("shp_4c_Acento", "Shape")
        WITH THIS.shp_4c_Acento
            .Top         = 14
            .Left        = 497
            .Width       = 19
            .Height      = 22
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(136, 189, 188)
            .Visible     = .T.
        ENDWITH

        *-- Shape1: linha separadora entre os campos de filtro e a grade
        THIS.AddObject("shp_4c_Separador", "Shape")
        WITH THIS.shp_4c_Separador
            .Top           = 196
            .Left          = 93
            .Width         = 502
            .Height        = 2
            .SpecialEffect = 0
            .BackColor     = RGB(136, 189, 188)
            .BorderColor   = RGB(136, 189, 188)
            .Visible       = .T.
        ENDWITH

        *-- Lookups (Grupo/Conta de Estoque) e validacao do codigo de barras:
        *-- LostFocus (CLAUDE.md regra #47 - NUNCA KeyPress sem testar a
        *-- tecla, o picker abriria a cada caractere digitado)
        BINDEVENT(THIS.txt_4c_Cd_GrEstoque, "LostFocus", THIS, "ValidarCdGrEstoque")
        BINDEVENT(THIS.txt_4c_Ds_GrEstoque, "LostFocus", THIS, "ValidarDsGrEstoque")
        BINDEVENT(THIS.txt_4c_Cd_Estoque,   "LostFocus", THIS, "ValidarCdEstoque")
        BINDEVENT(THIS.txt_4c_Ds_Estoque,   "LostFocus", THIS, "ValidarDsEstoque")
        BINDEVENT(THIS.txt_4c_Leitura,      "LostFocus", THIS, "ValidarLeitura")
    ENDPROC

    *==========================================================================
    * CriarCursores
    * Equivale a PROCEDURE Load do SCX legado, que cria os dois cursores de
    * trabalho ANTES do Init. Estrutura, larguras e TAGs transcritos campo a
    * campo do legado:
    *
    *   Create Cursor TmpEnc   (Dopps c(20), Numps n(10))
    *   Index On Dopps + Str(Numps, 10) Tag TmpEnc
    *   Append Blank
    *
    *   Create Cursor TmpBaixa (CodBarra n(8), CPros c(14), Dopes c(20),
    *                           Numes n(6), Qtde n(12,3), QtdeLido n(12,3),
    *                           Nops n(10), Grupods c(10), Contads c(10),
    *                           GrupoOs c(10), ContaOs c(10))
    *   Index On Grupods + Contads Tag GruConta
    *   Index On CodBarra          Tag CodBarra
    *
    * TmpEnc  -> cursor_4c_Enc   (operacao/numero lidos no codigo de barras)
    * TmpBaixa-> cursor_4c_Dados (linhas exibidas na grade)
    *
    * O legado NAO chama fConfigGeral() aqui por nossa conta: o wrapper
    * utils\fconfiggeral.prg existe apenas para o p-code dos VCX Fortyus - a
    * configuracao global do sistema novo vem de config.prg / main.prg.
    *==========================================================================
    PROTECTED PROCEDURE CriarCursores()
        IF !USED("cursor_4c_Enc")
            SET NULL ON
            CREATE CURSOR cursor_4c_Enc (Dopps C(20), Numps N(10))
            SET NULL OFF
            INDEX ON Dopps + STR(Numps, 10) TAG cur4cEnc
            SET ORDER TO
            APPEND BLANK
        ENDIF

        IF !USED("cursor_4c_Dados")
            SET NULL ON
            CREATE CURSOR cursor_4c_Dados ( ;
                CodBarra N(8),    CPros    C(14),  Dopes   C(20), ;
                Numes    N(6),    Qtde     N(12,3), ;
                QtdeLido N(12,3), Nops     N(10), ;
                Grupods  C(10),   Contads  C(10), ;
                GrupoOs  C(10),   ContaOs  C(10))
            SET NULL OFF
            INDEX ON Grupods + Contads TAG GruConta
            INDEX ON CodBarra          TAG CodBarra
        ENDIF
    ENDPROC

    *==========================================================================
    * CarregarOperacoes
    * Cache local de SigCdOpd (legado: crSigCdOpd), usado pela validacao do
    * codigo de barras em ValidarLeitura. Indexado por Dopps (codigo alfa da
    * operacao, nao usado nesta fase) e por Ndopps (codigo numerico de 2
    * digitos lido no inicio do codigo de barras - legado:
    * Set Order To NDopps / Seek(_Chave)).
    *==========================================================================
    PROTECTED PROCEDURE CarregarOperacoes()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF THIS.this_oBusinessObject.BuscarOperacoes()
            IF USED("cursor_4c_Opd")
                SELECT cursor_4c_Opd
                INDEX ON Dopps  TAG c4cOpdDps
                INDEX ON Ndopps TAG c4cOpdNds
                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ConfigurarGrade
    * Grade de etiquetas conferidas (SIGIDVFN.Grade no legado).
    * Geometria, fontes, cores e larguras de coluna transcritas do dump.
    *
    * Ordem canonica do bind (CLAUDE.md regra #41 / Problema 48): fontes e
    * propriedades do GRID -> ColumnCount -> RecordSource -> ControlSource ->
    * Width -> Header1.Caption. Mexer em RecordSource (ou na fonte do grid)
    * DEPOIS de definir as larguras faz o VFP9 recalcular tudo para o default
    * 90 e a grade abre fora do tamanho do SCX.
    *
    * Column.ReadOnly vai DEPOIS de Grid.ReadOnly, que propaga para as colunas
    * e sobrescreveria o valor (CLAUDE.md regra #18).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarGrade()
        LOCAL loc_oGrid, loc_cDynForeColor

        *-- DynamicForeColor do legado: linha ja lida sai em azul
        *-- Iif( TmpBaixa.QtdeLido#0, Rgb( 0,0,255 ), Rgb( 0,0,0 ) )
        loc_cDynForeColor = "IIF(cursor_4c_Dados.QtdeLido <> 0, " + ;
                            "RGB(0, 0, 255), RGB(0, 0, 0))"

        THIS.AddObject("grd_4c_Dados", "Grid")
        loc_oGrid = THIS.grd_4c_Dados

        WITH loc_oGrid
            .Top               = 202
            .Left              = 91
            .Width             = 507
            .Height            = 242
            .FontName          = "Tahoma"
            .FontSize          = 8
            .AllowHeaderSizing = .F.
            .AllowRowSizing    = .F.
            *-- RecordMark/DeleteMark = .F.: padrao obrigatorio das grades
            *-- criadas por AddObject em form OPERACIONAL (o legado nao
            *-- declara RecordMark, herdando .T. do grid base)
            .RecordMark        = .F.
            .DeleteMark        = .F.
            .Panel             = 1
            .ReadOnly          = .T.
            .RowHeight         = 17
            .ScrollBars        = 2
            .TabIndex          = 6
            .GridLineColor     = RGB(238, 238, 238)
            .ColumnCount       = 5
            .RecordSource      = "cursor_4c_Dados"
            .Visible           = .T.
        ENDWITH

        *-- Coluna 1: Codigo de Barras
        WITH loc_oGrid.Column1
            .ControlSource     = "cursor_4c_Dados.CodBarra"
            .Width             = 75
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Movable           = .F.
            .Resizable         = .F.
            .ReadOnly          = .T.
            .Visible           = .T.
            .DynamicForeColor  = loc_cDynForeColor
            .Header1.Caption   = "C" + CHR(243) + "d. Barra"
            .Header1.Alignment = 2
            .Header1.FontName  = "Tahoma"
            .Header1.FontSize  = 8
            .Header1.ForeColor = RGB(36, 84, 155)
            WITH .Text1
                .FontName    = "Tahoma"
                .FontSize    = 8
                .BorderStyle = 0
                .Margin      = 0
                .ReadOnly    = .T.
                .ForeColor   = RGB(0, 0, 0)
                .BackColor   = RGB(255, 255, 255)
                .Visible     = .T.
            ENDWITH
        ENDWITH

        *-- Coluna 2: Produto
        WITH loc_oGrid.Column2
            .ControlSource     = "cursor_4c_Dados.CPros"
            .Width             = 108
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Movable           = .F.
            .Resizable         = .F.
            .ReadOnly          = .T.
            .Visible           = .T.
            .DynamicForeColor  = loc_cDynForeColor
            .Header1.Caption   = "Produto"
            .Header1.Alignment = 2
            .Header1.FontName  = "Tahoma"
            .Header1.FontSize  = 8
            .Header1.ForeColor = RGB(36, 84, 155)
            WITH .Text1
                .FontName    = "Tahoma"
                .FontSize    = 8
                .BorderStyle = 0
                .Margin      = 0
                .ReadOnly    = .T.
                .ForeColor   = RGB(0, 0, 0)
                .BackColor   = RGB(255, 255, 255)
                .Visible     = .T.
            ENDWITH
        ENDWITH

        *-- Coluna 3: Operacao de origem da etiqueta
        WITH loc_oGrid.Column3
            .ControlSource     = "cursor_4c_Dados.Dopes"
            .Width             = 154
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Movable           = .F.
            .Resizable         = .F.
            .ReadOnly          = .T.
            .Visible           = .T.
            .DynamicForeColor  = loc_cDynForeColor
            .Header1.Caption   = "Opera" + CHR(231) + CHR(227) + "o"
            .Header1.Alignment = 2
            .Header1.FontName  = "Tahoma"
            .Header1.FontSize  = 8
            .Header1.ForeColor = RGB(36, 84, 155)
            WITH .Text1
                .FontName    = "Tahoma"
                .FontSize    = 8
                .BorderStyle = 0
                .Margin      = 0
                .ReadOnly    = .T.
                .ForeColor   = RGB(0, 0, 0)
                .BackColor   = RGB(255, 255, 255)
                .Visible     = .T.
            ENDWITH
        ENDWITH

        *-- Coluna 4: Numero da operacao de origem
        WITH loc_oGrid.Column4
            .ControlSource     = "cursor_4c_Dados.Numes"
            .Width             = 61
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Movable           = .F.
            .Resizable         = .F.
            .ReadOnly          = .T.
            .Visible           = .T.
            .DynamicForeColor  = loc_cDynForeColor
            .Header1.Caption   = "N" + CHR(250) + "mero"
            .Header1.Alignment = 2
            .Header1.FontName  = "Tahoma"
            .Header1.FontSize  = 8
            .Header1.ForeColor = RGB(36, 84, 155)
            WITH .Text1
                .FontName    = "Tahoma"
                .FontSize    = 8
                .BorderStyle = 0
                .Margin      = 0
                .ReadOnly    = .T.
                .ForeColor   = RGB(0, 0, 0)
                .BackColor   = RGB(255, 255, 255)
                .Visible     = .T.
            ENDWITH
        ENDWITH

        *-- Coluna 5: Quantidade lida
        WITH loc_oGrid.Column5
            .ControlSource     = "cursor_4c_Dados.QtdeLido"
            .Width             = 75
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Movable           = .F.
            .Resizable         = .F.
            .ReadOnly          = .T.
            .Visible           = .T.
            .DynamicForeColor  = loc_cDynForeColor
            .Header1.Caption   = "Qtde."
            .Header1.Alignment = 2
            .Header1.FontName  = "Tahoma"
            .Header1.FontSize  = 8
            .Header1.ForeColor = RGB(36, 84, 155)
            WITH .Text1
                .FontName    = "Tahoma"
                .FontSize    = 8
                .BorderStyle = 0
                .Margin      = 0
                .ReadOnly    = .T.
                .ForeColor   = RGB(0, 0, 0)
                .BackColor   = RGB(255, 255, 255)
                .Visible     = .T.
            ENDWITH
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarBotoesAcao
    * Botoes de acao do legado (SIGIDVFN.Ok e SIGIDVFN.Sair), ambos da classe
    * fwbtng do Framework. O SCX so sobrescreve Top/Left/Picture/Caption/
    * Cancel/TabIndex; Width, Height, fontes e cores vem da CLASSE:
    *   fwbtng -> Height = 100, Width = 80, Comic Sans MS 8 bold italic,
    *             WordWrap = .T., MousePointer = 15,
    *             ForeColor = 90,90,90  BackColor = 255,255,255
    *
    * Sao CommandButton soltos no form (nao ha cnt_4c_Saida aqui), por isso o
    * Left eh o do dump - 538 e 613 - e nao o canonico da regra #10, que eh
    * relativo ao container de saida dos forms CRUD.
    *
    * Themes = .T. + DisabledPicture: CommandButton standalone com .Picture
    * nao desenha o icone quando Themes = .F. e Enabled = .F. (padrao do
    * projeto para botao com caption e imagem).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesAcao()
        *-- Ok: confirma a conferencia das etiquetas
        THIS.AddObject("cmd_4c_Ok", "CommandButton")
        WITH THIS.cmd_4c_Ok
            .Top             = 3
            .Left            = 538
            .Width           = 80
            .Height          = 100
            .Caption         = "Ok"
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .WordWrap        = .T.
            .MousePointer    = 15
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .TabIndex        = 7
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
            .Visible         = .T.
        ENDWITH

        *-- Encerrar: fecha a tela (Sair no legado, com Cancel = .T. para ESC)
        THIS.AddObject("cmd_4c_Encerrar", "CommandButton")
        WITH THIS.cmd_4c_Encerrar
            .Top             = 3
            .Left            = 613
            .Width           = 75
            .Height          = 75
            .Caption         = "Encerrar"
            .Cancel          = .T.
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .WordWrap        = .T.
            .MousePointer    = 15
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .TabIndex        = 8
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .Visible         = .T.
        ENDWITH

        BINDEVENT(THIS.cmd_4c_Ok,       "Click", THIS, "BtnOkClick")
        BINDEVENT(THIS.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *==========================================================================
    * CarregarDados
    * Transcricao de SIGIDVFN.CarregaBars: le as etiquetas da operacao
    * informada em cursor_4c_Enc e popula a grade.
    *
    * A chave de SigOpEtq eh POSICIONAL (CLAUDE.md regra #42):
    *   empdopnums char(29) = emps char(3) + dopes char(20) + Str(numes, 6)
    * PADR explicito em cada parte - ALLTRIM encurtaria a chave, o SELECT
    * devolveria ZERO linhas sem erro nenhum e a grade ficaria sempre vazia.
    *
    * ZAP (e nao USE IN + CREATE CURSOR) preserva a estrutura do cursor e,
    * com ela, RecordSource / ControlSource / DynamicForeColor da grade. Nao
    * precisa de guarda de SAFETY porque FormBase.Init() ja executa
    * SET SAFETY OFF dentro da datasession privada deste form.
    *==========================================================================
    PROCEDURE CarregarDados()
        LOCAL loc_lSucesso, loc_cChave, loc_nQtEti, loc_oErro
        loc_lSucesso = .F.

        TRY
            SELECT cursor_4c_Dados
            ZAP

            SELECT cursor_4c_Enc
            GO TOP

            loc_cChave = PADR(go_4c_Sistema.cCodEmpresa, 3) + ;
                         PADR(cursor_4c_Enc.Dopps, 20) + ;
                         STR(cursor_4c_Enc.Numps, 6)

            IF THIS.this_oBusinessObject.BuscarEtiquetas(loc_cChave)
                IF USED("cursor_4c_Etiquetas")
                    SELECT cursor_4c_Etiquetas
                    SCAN
                        loc_nQtEti = TratarNulo(cursor_4c_Etiquetas.qtds, 0)

                        IF loc_nQtEti <> 0
                            INSERT INTO cursor_4c_Dados ;
                                (CodBarra, CPros, Dopes, Numes, Qtde, Nops, ;
                                 QtdeLido, GrupoOs, ContaOs) ;
                                VALUES ( ;
                                 TratarNulo(cursor_4c_Etiquetas.cbars,  0), ;
                                 TratarNulo(cursor_4c_Etiquetas.cpros,  ""), ;
                                 TratarNulo(cursor_4c_Etiquetas.dopeos, ""), ;
                                 TratarNulo(cursor_4c_Etiquetas.numeos, 0), ;
                                 loc_nQtEti, ;
                                 TratarNulo(cursor_4c_Etiquetas.nops,   0), ;
                                 loc_nQtEti, ;
                                 TratarNulo(cursor_4c_Etiquetas.grupos, ""), ;
                                 TratarNulo(cursor_4c_Etiquetas.contas, ""))

                            *-- INSERT INTO troca a area de trabalho corrente:
                            *-- voltar ao cursor de origem para o SCAN seguir
                            SELECT cursor_4c_Etiquetas
                        ENDIF
                    ENDSCAN
                ENDIF

                loc_lSucesso = .T.
            ENDIF

            THIS.AtualizarGrade()

            SELECT cursor_4c_Dados
            IF EOF()
                MsgAviso("Nenhuma Etiqueta Selecionada Nesta Opera" + ;
                         CHR(231) + CHR(227) + "o!!!", ;
                         "Aten" + CHR(231) + CHR(227) + "o")
            ELSE
                THIS.cmd_4c_Ok.Enabled = .T.
            ENDIF

        CATCH TO loc_oErro
            loc_lSucesso = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSigIdVfn.CarregarDados")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * AtualizarGrade
    * Funil unico de repintura (legado: Select TmpBaixa / Go Top /
    * ThisForm.Grade.Refresh em Get_Leitura.LostFocus).
    *
    * Grade ligada a cursor nao passa a exibir sozinha as linhas inseridas
    * depois: sem GO TOP + Refresh ela fica visualmente VAZIA com o cursor
    * cheio (CLAUDE.md regra #21).
    *==========================================================================
    PROCEDURE AtualizarGrade()
        IF USED("cursor_4c_Dados")
            GO TOP IN cursor_4c_Dados
        ENDIF

        IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
            THIS.grd_4c_Dados.Refresh()
        ENDIF
    ENDPROC

    *==========================================================================
    * ValidarLeitura
    * Legado: Get_Leitura.Valid + Get_Leitura.LostFocus (combinados num unico
    * handler de LostFocus - CLAUDE.md regra #47).
    *
    *   _Oper = Left(Alltrim(This.Value), 2)
    *   Set Order To NDopps / Seek(_Chave) / Etiqs <> 1 -> "Operacao Invalida"
    *   _Numes = Val(Right(Alltrim(This.Value), 10))
    *   Zap + Append Blank em TmpEnc com Dopps/Numps, chama CarregaBars()
    *
    * cursor_4c_Opd.Ndopps eh numeric(3,0) (CLAUDE.md regra #42/schema.sql) -
    * VAL(loc_cOper) converte o prefixo de 2 digitos antes do SEEK.
    *==========================================================================
    PROCEDURE ValidarLeitura()
        LOCAL loc_cValor, loc_cOper, loc_nNumes, loc_lValido, loc_oErro

        IF THIS.this_lEmValidacaoLeitura
            RETURN
        ENDIF
        THIS.this_lEmValidacaoLeitura = .T.

        TRY
            loc_cValor = ALLTRIM(THIS.txt_4c_Leitura.Value)

            IF !EMPTY(loc_cValor)
                loc_lValido = .F.
                loc_nNumes  = 0

                IF LEN(loc_cValor) = 12
                    loc_cOper = LEFT(loc_cValor, 2)

                    IF ISDIGIT(LEFT(loc_cOper, 1)) AND ISDIGIT(RIGHT(loc_cOper, 1)) ;
                            AND USED("cursor_4c_Opd")
                        IF SEEK(VAL(loc_cOper), "cursor_4c_Opd", "c4cOpdNds") ;
                                AND cursor_4c_Opd.Etiqs = 1
                            loc_nNumes = VAL(RIGHT(loc_cValor, 10))
                            loc_lValido = .T.
                        ENDIF
                    ENDIF
                ENDIF

                IF !loc_lValido
                    MsgAviso("Opera" + CHR(231) + CHR(227) + "o Inv" + ;
                             CHR(225) + "lida!!!", "")
                ELSE
                    IF loc_nNumes <> 0
                        SELECT cursor_4c_Enc
                        ZAP
                        APPEND BLANK
                        REPLACE Dopps WITH cursor_4c_Opd.Dopps, ;
                                Numps WITH loc_nNumes IN cursor_4c_Enc

                        THIS.CarregarLista()
                    ENDIF
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSigIdVfn.ValidarLeitura")
        ENDTRY

        THIS.this_lEmValidacaoLeitura = .F.
        THIS.AtualizarHabilitacaoCampos()
    ENDPROC

    *==========================================================================
    * ValidarCdGrEstoque / ValidarDsGrEstoque  (Grupo de Estoque - SigCdGcr)
    * Legado: Get_Cd_GrEstoque.Valid / Get_Ds_GrEstoque.Valid
    *   If !Empty(This.Value)
    *       fAcessoContab(Usuar,'C'|'D',This.Value,Get_Cd_GrEstoque,Get_Ds_GrEstoque)
    *   Else
    *       <limpa o campo irmao> / Refresh
    *   EndIf
    *   Return(.T.)
    *
    * No legado fAcessoContab recebia os DOIS TextBox e fazia o lookup inteiro.
    * Nesse modo ele roda SEEK com SET NEAR ON e grava no campo o registro
    * MAIS PROXIMO mesmo que o usuario nao escolha nada - o que CLAUDE.md
    * proibe para lookup de UX. Aqui ele eh chamado SEM os TextBox, que eh o
    * modo de CHECAGEM (sem UI, sem auto-preenchimento, devolve so .T./.F.) e
    * preserva a restricao de acesso do usuario ao grupo; o lookup em si segue
    * o padrao canonico (AbrirBusca* -> AbrirLookupCanonico/FormBuscaAuxiliar).
    *
    * Ligados em "LostFocus" (regra #47 - em KeyPress o picker abriria a cada
    * tecla) com guarda de reentrancia (regra #37): o picker eh MODAL, tira e
    * devolve o foco e redispararia o proprio LostFocus. O corpo fica em
    * <Nome>Exec() e o wrapper fino libera a flag, para que RETURN antecipado
    * no corpo nao deixe a flag presa e mate o lookup.
    *==========================================================================
    PROCEDURE ValidarCdGrEstoque()
        IF THIS.this_lEmLookupCdGrEstoque
            RETURN
        ENDIF
        THIS.this_lEmLookupCdGrEstoque = .T.
        THIS.ValidarCdGrEstoqueExec()
        THIS.this_lEmLookupCdGrEstoque = .F.
        THIS.AtualizarHabilitacaoCampos()
    ENDPROC

    PROCEDURE ValidarCdGrEstoqueExec()
        LOCAL loc_cDigitado, loc_lSegue

        loc_cDigitado = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
        loc_lSegue    = .T.

        *-- Legado: codigo em branco limpa a descricao e nada mais
        IF EMPTY(loc_cDigitado)
            THIS.txt_4c_Ds_GrEstoque.Value = ""
            THIS.txt_4c_Ds_GrEstoque.Refresh()
            loc_lSegue = .F.
        ENDIF

        IF loc_lSegue AND !THIS.ConexaoDisponivel()
            loc_lSegue = .F.
        ENDIF

        IF loc_lSegue
            *-- Match EXATO: achou e o usuario tem acesso -> preenche os dois
            IF THIS.BuscarExato("SigCdGcr", "codigos", "descrs", "codigos", ;
                                loc_cDigitado, "") ;
               AND THIS.TemAcessoGrupo(THIS.this_cLkpCod)
                THIS.txt_4c_Cd_GrEstoque.Value = THIS.this_cLkpCod
                THIS.txt_4c_Cd_GrEstoque.Refresh()
                THIS.txt_4c_Ds_GrEstoque.Value = THIS.this_cLkpDesc
                THIS.txt_4c_Ds_GrEstoque.Refresh()
            ELSE
                *-- Nao achou (ou esta fora do universo acessivel): abre o
                *-- picker com o que foi digitado como prefixo. NUNCA apagar o
                *-- codigo digitado nem avisar "nao encontrado" (regra #50).
                THIS.AbrirBuscaGrEstoque(loc_cDigitado)
            ENDIF
        ENDIF
    ENDPROC

    PROCEDURE ValidarDsGrEstoque()
        IF THIS.this_lEmLookupDsGrEstoque
            RETURN
        ENDIF
        THIS.this_lEmLookupDsGrEstoque = .T.
        THIS.ValidarDsGrEstoqueExec()
        THIS.this_lEmLookupDsGrEstoque = .F.
        THIS.AtualizarHabilitacaoCampos()
    ENDPROC

    PROCEDURE ValidarDsGrEstoqueExec()
        LOCAL loc_cDigitado, loc_lSegue

        loc_cDigitado = ALLTRIM(THIS.txt_4c_Ds_GrEstoque.Value)
        loc_lSegue    = .T.

        *-- Legado: descricao em branco limpa o codigo e nada mais
        IF EMPTY(loc_cDigitado)
            THIS.txt_4c_Cd_GrEstoque.Value = ""
            THIS.txt_4c_Cd_GrEstoque.Refresh()
            loc_lSegue = .F.
        ENDIF

        IF loc_lSegue AND !THIS.ConexaoDisponivel()
            loc_lSegue = .F.
        ENDIF

        IF loc_lSegue
            IF THIS.BuscarExato("SigCdGcr", "codigos", "descrs", "descrs", ;
                                loc_cDigitado, "") ;
               AND THIS.TemAcessoGrupo(THIS.this_cLkpCod)
                THIS.txt_4c_Cd_GrEstoque.Value = THIS.this_cLkpCod
                THIS.txt_4c_Cd_GrEstoque.Refresh()
                THIS.txt_4c_Ds_GrEstoque.Value = THIS.this_cLkpDesc
                THIS.txt_4c_Ds_GrEstoque.Refresh()
            ELSE
                THIS.AbrirBuscaGrEstoque(loc_cDigitado)
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirBuscaGrEstoque - picker do Grupo de Estoque (SigCdGcr)
    * Padrao canonico: AbrirLookupCanonico (FormBase) encapsula a Pattern A do
    * FormBuscaAuxiliar - LIKE 'prefixo%' em codigo OU descricao, fallback
    * SHOW-ALL quando o prefixo nao casa, e grava codigo+descricao nos dois
    * TextBox somente quando o usuario SELECIONA (regra #37).
    *
    * O picker canonico lista SigCdGcr inteira, enquanto o legado listava so o
    * universo que o usuario acessa; por isso a selecao passa pelo mesmo
    * fAcessoContab (modo checagem) antes de ficar no campo - sem esse gate a
    * migracao ALARGARIA a permissao em relacao ao legado.
    *==========================================================================
    PROCEDURE AbrirBuscaGrEstoque(par_cFiltro)
        LOCAL loc_cFiltro, loc_cSelecionado

        loc_cFiltro = IIF(VARTYPE(par_cFiltro) = "C", ALLTRIM(par_cFiltro), "")

        IF THIS.AbrirLookupCanonico("SigCdGcr", "codigos", "descrs", ;
                "Grupo de Estoque", loc_cFiltro, ;
                THIS.txt_4c_Cd_GrEstoque, THIS.txt_4c_Ds_GrEstoque)

            loc_cSelecionado = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)

            IF !THIS.TemAcessoGrupo(loc_cSelecionado)
                MsgAviso("Acesso Negado !!", "")
                THIS.txt_4c_Cd_GrEstoque.Value = ""
                THIS.txt_4c_Cd_GrEstoque.Refresh()
                THIS.txt_4c_Ds_GrEstoque.Value = ""
                THIS.txt_4c_Ds_GrEstoque.Refresh()
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * ValidarCdEstoque / ValidarDsEstoque  (Conta de Estoque - SigCdCli)
    * Legado: Get_Cd_Estoque.Valid / Get_Ds_Estoque.Valid
    *   Grupo = ThisForm.Get_Cd_GrEstoque.Value
    *   If !Empty(This.Value)
    *       If !fAcessoContas(Usuar,Grupo,'C'|'D',This.Value,Get_Cd_Estoque,Get_Ds_Estoque)
    *           MessageBox('Acesso Negado !!',48,'')
    *           This.Value = '' / Refresh
    *           <limpa o campo irmao> / Refresh
    *           Return 0
    *       EndIf
    *   Else
    *       <limpa o campo irmao> / Refresh
    *       Return(.T.)
    *   EndIf
    *
    * O "Acesso Negado !!" (com a limpeza dos dois campos) eh literal do
    * legado e vale para conta EXISTENTE sem permissao - NAO para conta
    * inexistente, caso em que o legado abria o browse. Mesma divisao aqui:
    * existe sem acesso -> aviso; nao existe -> picker.
    *==========================================================================
    PROCEDURE ValidarCdEstoque()
        IF THIS.this_lEmLookupCdEstoque
            RETURN
        ENDIF
        THIS.this_lEmLookupCdEstoque = .T.
        THIS.ValidarCdEstoqueExec()
        THIS.this_lEmLookupCdEstoque = .F.
        THIS.AtualizarHabilitacaoCampos()
    ENDPROC

    PROCEDURE ValidarCdEstoqueExec()
        LOCAL loc_cDigitado, loc_cGrupo, loc_lSegue

        loc_cDigitado = ALLTRIM(THIS.txt_4c_Cd_Estoque.Value)
        loc_cGrupo    = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
        loc_lSegue    = .T.

        *-- Legado: codigo em branco limpa a descricao e nada mais
        IF EMPTY(loc_cDigitado)
            THIS.txt_4c_Ds_Estoque.Value = ""
            THIS.txt_4c_Ds_Estoque.Refresh()
            loc_lSegue = .F.
        ENDIF

        IF loc_lSegue AND !THIS.ConexaoDisponivel()
            loc_lSegue = .F.
        ENDIF

        IF loc_lSegue
            IF THIS.BuscarExato("SigCdCli", "iclis", "rclis", "iclis", ;
                                loc_cDigitado, THIS.FiltroGrupoConta(loc_cGrupo))
                IF THIS.TemAcessoConta(loc_cGrupo, THIS.this_cLkpCod)
                    THIS.txt_4c_Cd_Estoque.Value = THIS.this_cLkpCod
                    THIS.txt_4c_Cd_Estoque.Refresh()
                    THIS.txt_4c_Ds_Estoque.Value = THIS.this_cLkpDesc
                    THIS.txt_4c_Ds_Estoque.Refresh()
                ELSE
                    *-- Conta existe mas o usuario nao a acessa (legado literal)
                    MsgAviso("Acesso Negado !!", "")
                    THIS.txt_4c_Cd_Estoque.Value = ""
                    THIS.txt_4c_Cd_Estoque.Refresh()
                    THIS.txt_4c_Ds_Estoque.Value = ""
                    THIS.txt_4c_Ds_Estoque.Refresh()
                ENDIF
            ELSE
                THIS.AbrirBuscaEstoque(loc_cDigitado)
            ENDIF
        ENDIF
    ENDPROC

    PROCEDURE ValidarDsEstoque()
        IF THIS.this_lEmLookupDsEstoque
            RETURN
        ENDIF
        THIS.this_lEmLookupDsEstoque = .T.
        THIS.ValidarDsEstoqueExec()
        THIS.this_lEmLookupDsEstoque = .F.
        THIS.AtualizarHabilitacaoCampos()
    ENDPROC

    PROCEDURE ValidarDsEstoqueExec()
        LOCAL loc_cDigitado, loc_cGrupo, loc_lSegue

        loc_cDigitado = ALLTRIM(THIS.txt_4c_Ds_Estoque.Value)
        loc_cGrupo    = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
        loc_lSegue    = .T.

        *-- Legado: descricao em branco limpa o codigo e nada mais
        IF EMPTY(loc_cDigitado)
            THIS.txt_4c_Cd_Estoque.Value = ""
            THIS.txt_4c_Cd_Estoque.Refresh()
            loc_lSegue = .F.
        ENDIF

        IF loc_lSegue AND !THIS.ConexaoDisponivel()
            loc_lSegue = .F.
        ENDIF

        IF loc_lSegue
            IF THIS.BuscarExato("SigCdCli", "iclis", "rclis", "rclis", ;
                                loc_cDigitado, THIS.FiltroGrupoConta(loc_cGrupo))
                IF THIS.TemAcessoConta(loc_cGrupo, THIS.this_cLkpCod)
                    THIS.txt_4c_Cd_Estoque.Value = THIS.this_cLkpCod
                    THIS.txt_4c_Cd_Estoque.Refresh()
                    THIS.txt_4c_Ds_Estoque.Value = THIS.this_cLkpDesc
                    THIS.txt_4c_Ds_Estoque.Refresh()
                ELSE
                    MsgAviso("Acesso Negado !!", "")
                    THIS.txt_4c_Cd_Estoque.Value = ""
                    THIS.txt_4c_Cd_Estoque.Refresh()
                    THIS.txt_4c_Ds_Estoque.Value = ""
                    THIS.txt_4c_Ds_Estoque.Refresh()
                ENDIF
            ELSE
                THIS.AbrirBuscaEstoque(loc_cDigitado)
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * AbrirBuscaEstoque - picker da Conta de Estoque (SigCdCli)
    * O legado restringia o browse ao Grupo informado (pGrp de fAcessoContas);
    * o filtro extra reproduz isso, e a selecao passa pelo mesmo
    * fAcessoContas (modo checagem) antes de ficar no campo.
    *==========================================================================
    PROCEDURE AbrirBuscaEstoque(par_cFiltro)
        LOCAL loc_cFiltro, loc_cGrupo, loc_cSelecionado

        loc_cFiltro = IIF(VARTYPE(par_cFiltro) = "C", ALLTRIM(par_cFiltro), "")
        loc_cGrupo  = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)

        IF THIS.AbrirLookupCanonico("SigCdCli", "iclis", "rclis", ;
                "Conta de Estoque", loc_cFiltro, ;
                THIS.txt_4c_Cd_Estoque, THIS.txt_4c_Ds_Estoque, ;
                THIS.FiltroGrupoConta(loc_cGrupo))

            loc_cSelecionado = ALLTRIM(THIS.txt_4c_Cd_Estoque.Value)

            IF !THIS.TemAcessoConta(loc_cGrupo, loc_cSelecionado)
                MsgAviso("Acesso Negado !!", "")
                THIS.txt_4c_Cd_Estoque.Value = ""
                THIS.txt_4c_Cd_Estoque.Refresh()
                THIS.txt_4c_Ds_Estoque.Value = ""
                THIS.txt_4c_Ds_Estoque.Refresh()
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * FiltroGrupoConta - WHERE extra das consultas em SigCdCli
    * O legado passava o Grupo (Get_Cd_GrEstoque.Value) para fAcessoContas, que
    * usava esse valor para restringir as contas. Grupo em branco = sem
    * restricao, igual ao legado (pGrp vazio).
    *==========================================================================
    PROTECTED FUNCTION FiltroGrupoConta(par_cGrupo)
        LOCAL loc_cFiltro
        loc_cFiltro = ""

        IF VARTYPE(par_cGrupo) = "C" AND !EMPTY(ALLTRIM(par_cGrupo))
            loc_cFiltro = "grupos = " + EscaparSQL(ALLTRIM(par_cGrupo))
        ENDIF

        RETURN loc_cFiltro
    ENDFUNC

    *==========================================================================
    * BuscarExato - match EXATO de codigo/descricao na tabela de lookup
    * Devolve .T. e deixa o par encontrado em this_cLkpCod / this_cLkpDesc.
    * Cursor proprio (cursor_4c_LkpExato) para nao tocar nos cursores da grade.
    *==========================================================================
    PROTECTED FUNCTION BuscarExato(par_cTabela, par_cCampoCod, par_cCampoDesc, ;
                                   par_cCampoBusca, par_cValor, par_cFiltroExtra)
        LOCAL loc_cSQL, loc_nResultado, loc_lAchou, loc_oErro

        loc_lAchou         = .F.
        THIS.this_cLkpCod  = ""
        THIS.this_cLkpDesc = ""

        TRY
            IF USED("cursor_4c_LkpExato")
                USE IN SELECT("cursor_4c_LkpExato")
            ENDIF

            loc_cSQL = "SELECT TOP 1 " + par_cCampoCod + " AS Cods, " + ;
                       par_cCampoDesc + " AS Descs" + ;
                       " FROM " + par_cTabela + ;
                       " WHERE " + par_cCampoBusca + " = " + ;
                       EscaparSQL(ALLTRIM(par_cValor))

            IF VARTYPE(par_cFiltroExtra) = "C" AND !EMPTY(par_cFiltroExtra)
                loc_cSQL = loc_cSQL + " AND (" + par_cFiltroExtra + ")"
            ENDIF

            loc_cSQL = loc_cSQL + " ORDER BY " + par_cCampoCod

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LkpExato")

            IF loc_nResultado > 0 AND USED("cursor_4c_LkpExato") ;
               AND RECCOUNT("cursor_4c_LkpExato") > 0
                SELECT cursor_4c_LkpExato
                GO TOP
                THIS.this_cLkpCod  = ALLTRIM(NVL(cursor_4c_LkpExato.Cods, ""))
                THIS.this_cLkpDesc = ALLTRIM(NVL(cursor_4c_LkpExato.Descs, ""))
                loc_lAchou = .T.
            ENDIF

            IF USED("cursor_4c_LkpExato")
                USE IN SELECT("cursor_4c_LkpExato")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSigIdVfn.BuscarExato")
            IF USED("cursor_4c_LkpExato")
                USE IN SELECT("cursor_4c_LkpExato")
            ENDIF
        ENDTRY

        RETURN loc_lAchou
    ENDFUNC

    *==========================================================================
    * TemAcessoGrupo / TemAcessoConta - checagem de permissao do legado
    * fAcessoContab / fAcessoContas chamadas SEM os TextBox: nesse modo nao ha
    * UI nem auto-preenchimento, apenas o cruzamento SigSyAgc/SigCdAcG/SigCdAcc
    * que decide o que o usuario enxerga. Falha ao avaliar a permissao NEGA o
    * acesso (nunca libera em silencio) e o erro eh exibido (regra #9).
    *==========================================================================
    PROTECTED FUNCTION TemAcessoGrupo(par_cGrupo)
        LOCAL loc_lTem, loc_cUsuario, loc_oErro
        loc_lTem = .F.

        IF VARTYPE(par_cGrupo) = "C" AND !EMPTY(ALLTRIM(par_cGrupo))
            loc_cUsuario = THIS.UsuarioCorrente()
            TRY
                loc_lTem = fAcessoContab(loc_cUsuario, "C", ALLTRIM(par_cGrupo))
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                        "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure, ;
                        "Erro em FormSigIdVfn.TemAcessoGrupo")
                loc_lTem = .F.
            ENDTRY
        ENDIF

        RETURN loc_lTem
    ENDFUNC

    PROTECTED FUNCTION TemAcessoConta(par_cGrupo, par_cConta)
        LOCAL loc_lTem, loc_cUsuario, loc_cGrupo, loc_oErro
        loc_lTem   = .F.
        loc_cGrupo = IIF(VARTYPE(par_cGrupo) = "C", ALLTRIM(par_cGrupo), "")

        IF VARTYPE(par_cConta) = "C" AND !EMPTY(ALLTRIM(par_cConta))
            loc_cUsuario = THIS.UsuarioCorrente()
            TRY
                loc_lTem = fAcessoContas(loc_cUsuario, loc_cGrupo, "C", ;
                                         ALLTRIM(par_cConta))
            CATCH TO loc_oErro
                MsgErro(loc_oErro.Message + CHR(13) + ;
                        "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure, ;
                        "Erro em FormSigIdVfn.TemAcessoConta")
                loc_lTem = .F.
            ENDTRY
        ENDIF

        RETURN loc_lTem
    ENDFUNC

    *==========================================================================
    * UsuarioCorrente - usuario logado para as funcoes fAcesso*
    * Usuar eh a PUBLIC do legado Fortyus declarada em start\config.prg;
    * gc_4c_UsuarioLogado eh a variavel da nova arquitetura (mesmo valor).
    *==========================================================================
    PROTECTED FUNCTION UsuarioCorrente()
        LOCAL loc_cUsuario
        loc_cUsuario = ""

        IF TYPE("Usuar") = "C"
            loc_cUsuario = ALLTRIM(Usuar)
        ENDIF

        IF EMPTY(loc_cUsuario) AND TYPE("gc_4c_UsuarioLogado") = "C"
            loc_cUsuario = ALLTRIM(gc_4c_UsuarioLogado)
        ENDIF

        RETURN loc_cUsuario
    ENDFUNC

    *==========================================================================
    * ConexaoDisponivel - handle de conexao valido?
    * Sem conexao nao ha lookup possivel; o form segue aberto (modo teste e
    * ValidarUIFidelity rodam com gnConnHandle = -1).
    *==========================================================================
    PROTECTED FUNCTION ConexaoDisponivel()
        RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
    ENDFUNC

    *==========================================================================
    * AtualizarHabilitacaoCampos
    * Nome usado pelos pontos que disparam a reavaliacao dos When() do legado
    * (os tres gatilhos: Leitura, Cd_GrEstoque e Cd_Estoque). A regra em si
    * vive em HabilitarCampos, que eh o dono unico dela.
    *==========================================================================
    PROTECTED PROCEDURE AtualizarHabilitacaoCampos()
        THIS.HabilitarCampos()
    ENDPROC

    *==========================================================================
    * BtnEncerrarClick
    * Legado: SIGIDVFN.Sair.Click -> ThisForm.Release
    * PUBLIC (sem PROTECTED) porque eh alvo de BINDEVENT, que falha em
    * silencio com metodo protegido (CLAUDE.md regra #3).
    *==========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    * BtnOkClick
    * Legado: SIGIDVFN.Ok.Click - confirma a Conferencia de Encerramento.
    *
    * PUBLIC (sem PROTECTED) porque eh alvo de BINDEVENT, que falha em
    * silencio com metodo protegido (CLAUDE.md regra #3).
    *
    * Wrapper fino + <Nome>Exec() com a guarda de reentrancia liberada AQUI:
    * o corpo tem varias saidas antecipadas e, se ele liberasse a flag, uma
    * delas poderia deixa-la presa e o botao morreria pelo resto da vida do
    * form (regra #37).
    *==========================================================================
    PROCEDURE BtnOkClick()
        IF THIS.this_lEmGravacao
            RETURN
        ENDIF
        THIS.this_lEmGravacao = .T.
        THIS.BtnOkClickExec()
        THIS.this_lEmGravacao = .F.
    ENDPROC

    *==========================================================================
    * BtnOkClickExec - corpo do Ok.Click legado, na ordem do legado:
    *
    *   1) Grupo / conta de Estoque em branco -> aviso + SetFocus + aborta
    *   2) MessageBox('Confirma a Conferencia das Etiquetas?', 4+32+256) = 7
    *      -> SetFocus(Get_Leitura) + aborta
    *   3) lcEDN  = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10)
    *      lcNota = Transform(TmpEnc.Numps, "@L 999999")
    *      Select GrupoDs, ContaDs From SigCdNec Where EmpDnPs = lcEDN
    *   4) Scan em TmpBaixa validando cada etiqueta e marcando o destino
    *   5) Falhou -> Zap TmpBaixa, limpa Get_Leitura, SetFocus, aborta
    *   6) Gravacao (SigMvCab/SigMvItn/SigMvHst + Update SigOpEtq) e Release
    *
    * NENHUM RETURN dentro do TRY (CLAUDE.md regra #1): os "Return 0" do
    * legado viram o encadeamento de IF loc_lSegue, e o RETURN unico fica
    * depois do ENDTRY.
    *
    * PASSO 1.5 (acrescimo ao legado, exigido pela regra do projeto "NUNCA
    * reportar sucesso quando nao houve o que gravar" - Erro148): com a grade
    * sem nenhuma linha de QtdeLido <> 0, o legado percorria o Scan sem
    * reprovar nada, montava um xCabec VAZIO, nao gravava NADA e ainda assim
    * fechava a tela - o usuario saia convencido de ter gravado. Aqui a
    * contagem eh feita ANTES da confirmacao, para nao perguntar ao usuario
    * sobre uma gravacao que nao tem conteudo.
    *==========================================================================
    PROCEDURE BtnOkClickExec()
        LOCAL loc_lSegue, loc_cGrupo, loc_cConta, loc_cEmpDnPs, loc_cNota
        LOCAL loc_nLinhas, loc_nRecAnt, loc_oErro

        loc_lSegue = .T.
        loc_cGrupo = ""
        loc_cConta = ""

        TRY
            *-- 1) Grupo / conta de Estoque obrigatorios
            *-- FormParaBO eh a fonte UNICA do que vai para a gravacao: a
            *-- tela abastece o BO e os passos seguintes leem do BO, para que
            *-- os dois nao possam divergir no meio do fluxo.
            IF !THIS.FormParaBO()
                loc_lSegue = .F.
            ENDIF

            IF loc_lSegue
                loc_cGrupo = ALLTRIM(THIS.this_oBusinessObject.this_cCdGrEstoque)
                loc_cConta = ALLTRIM(THIS.this_oBusinessObject.this_cCdEstoque)
            ENDIF

            IF loc_lSegue AND (EMPTY(loc_cConta) OR EMPTY(loc_cGrupo))
                MsgAviso("Grupo / conta de Estoque n" + CHR(227) + "o pode " + ;
                         "estar em branco!!!", ;
                         "Aten" + CHR(231) + CHR(227) + "o")
                THIS.txt_4c_Cd_GrEstoque.SetFocus()
                loc_lSegue = .F.
            ENDIF

            *-- 1.5) Ha etiqueta conferida para gravar?
            IF loc_lSegue
                loc_nLinhas = 0

                IF USED("cursor_4c_Dados")
                    SELECT cursor_4c_Dados
                    loc_nRecAnt = RECNO()
                    COUNT FOR QtdeLido <> 0 TO loc_nLinhas

                    *-- COUNT deixa o ponteiro em EOF: repor para a grade nao
                    *-- mudar de linha por causa da contagem
                    IF BETWEEN(loc_nRecAnt, 1, RECCOUNT())
                        GO loc_nRecAnt
                    ELSE
                        GO TOP
                    ENDIF
                ENDIF

                IF loc_nLinhas = 0
                    MsgAviso("Nenhuma Etiqueta conferida para gravar!!!", ;
                             "Aten" + CHR(231) + CHR(227) + "o")
                    THIS.txt_4c_Leitura.SetFocus()
                    loc_lSegue = .F.
                ENDIF
            ENDIF

            *-- 2) Confirmacao do usuario
            *-- MsgConfirma devolve LOGICAL, nunca 6/7 (CLAUDE.md regra #7)
            IF loc_lSegue
                IF !MsgConfirma("Confirma a Confer" + CHR(234) + "ncia das " + ;
                                "Etiquetas?", ;
                                "Confirma" + CHR(231) + CHR(227) + "o")
                    THIS.txt_4c_Leitura.SetFocus()
                    loc_lSegue = .F.
                ENDIF
            ENDIF

            *-- 3) Chave e numero da nota da operacao conferida
            IF loc_lSegue
                SELECT cursor_4c_Enc
                GO TOP

                *-- Chave POSICIONAL de SigCdNec (CLAUDE.md regra #42):
                *--   empdnps char(33) = emps char(3) + dopes char(20) +
                *--                      Str(numps, 10)
                *-- 3 + 20 + 10 = 33. PADR explicito em cada parte: com
                *-- ALLTRIM a chave encurta, o SELECT devolve ZERO linhas sem
                *-- erro nenhum e TODA etiqueta seria recusada como
                *-- "ja foi Movimentada".
                loc_cEmpDnPs = PADR(go_4c_Sistema.cCodEmpresa, 3) + ;
                               PADR(cursor_4c_Enc.Dopps, 20) + ;
                               STR(cursor_4c_Enc.Numps, 10)

                *-- lcNota = Transform(TmpEnc.Numps, "@L 999999") - 6 digitos
                *-- com zeros a esquerda, que eh a largura de SigMvCab.notas
                loc_cNota = TRANSFORM(cursor_4c_Enc.Numps, "@L 999999")

                IF !THIS.this_oBusinessObject.BuscarDestinoEncerramento(loc_cEmpDnPs)
                    *-- Falha de SQL: o BO ja exibiu a mensagem
                    loc_lSegue = .F.
                ENDIF
            ENDIF

            *-- 4) e 5) Validacao etiqueta a etiqueta
            IF loc_lSegue
                IF !THIS.ValidarEtiquetasConferencia(loc_cGrupo, loc_cConta)
                    *-- Legado: Select TmpBaixa / Zap / Get_Leitura.Value = ""
                    *-- / Get_Leitura.SetFocus / Return 0 - a conferencia
                    *-- inteira eh descartada e o operador recomeca lendo a
                    *-- operacao de novo. Esse ramo eh o BtnCancelarClick.
                    THIS.BtnCancelarClick()
                    THIS.txt_4c_Leitura.SetFocus()
                    loc_lSegue = .F.
                ENDIF
            ENDIF

            *-- 6) Gravacao
            IF loc_lSegue
                IF THIS.this_oBusinessObject.GravarConferencia(loc_cGrupo, ;
                                                               loc_cConta, ;
                                                               loc_cNota)
                    *-- Legado: ThisForm.Release (sem mensagem de sucesso)
                    THIS.Release()
                ELSE
                    *-- O BO reporta a falha sozinho (CLAUDE.md regra #20);
                    *-- a mensagem so eh completada aqui quando sobrou sem
                    *-- ser exibida.
                    IF !THIS.this_oBusinessObject.this_lErroExibido
                        MsgErro(IIF(EMPTY(THIS.this_oBusinessObject.this_cMensagemErro), ;
                                    "Favor Reinicializar o Processo!!!", ;
                                    THIS.this_oBusinessObject.this_cMensagemErro), ;
                                "Falha na Conex" + CHR(227) + "o")
                    ENDIF

                    THIS.txt_4c_Leitura.SetFocus()
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            loc_lSegue = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSigIdVfn.BtnOkClickExec")
        ENDTRY

        RETURN loc_lSegue
    ENDPROC

    *==========================================================================
    * ValidarEtiquetasConferencia
    * Transcricao do Scan de validacao do Ok.Click legado:
    *
    *   Select TmpBaixa
    *   Scan
    *       If ( GrupoOs + ContaOs = _lcGrupo + _lcConta )
    *           MessageBox('A Etiqueta '+Str(CodBarra)+' ja esta no Estoque
    *                       Informado!!!')  / llRetorno = .f. / Exit
    *       If ( Grupoos + Contaos <> TmpNens.GrupoDs + TmpNens.ContaDs)
    *           MessageBox('A Etiqueta '+Str(CodBarra)+' ja foi
    *                       Movimentada!!!') / llRetorno = .f. / Exit
    *       Replace GrupoDs With _lcGrupo, ContaDs With _lcConta In TmpBaixa
    *   EndScan
    *
    * As DUAS comparacoes sao de chave POSICIONAL (grupo char(10) + conta
    * char(10) = 20): PADR nas partes e o operador == (comparacao exata,
    * imune a SET EXACT). No legado os dois lados ja vinham padronizados em
    * char(10) porque os TextBox eram preenchidos a partir do cursor; aqui os
    * lookups gravam o valor com ALLTRIM, e form com DataSession = 2 nasce com
    * SET EXACT OFF - com "=" cru a comparacao mediria 20 caracteres contra 6
    * e nunca casaria, liberando etiqueta que o legado recusa.
    *
    * O Replace eh o que marca o DESTINO de cada etiqueta, e eh por ele que a
    * gravacao agrupa depois (Select Distinct Grupods, Contads); por isso roda
    * aqui e nao no BO.
    *
    * PUBLIC: chamado por BtnOkClickExec e sem motivo para ser protegido
    * (regra #51 - metodo chamado de fora nunca pode ser PROTECTED em nivel
    * nenhum da heranca).
    *==========================================================================
    FUNCTION ValidarEtiquetasConferencia(par_cGrupo, par_cConta)
        LOCAL loc_lRetorno, loc_cDestino, loc_cPrevisto, loc_cAtual, loc_cBarra

        loc_lRetorno = .T.

        IF !USED("cursor_4c_Dados")
            RETURN .F.
        ENDIF

        *-- Estoque escolhido na tela (destino da conferencia)
        loc_cDestino  = PADR(ALLTRIM(par_cGrupo), 10) + ;
                        PADR(ALLTRIM(par_cConta), 10)

        *-- Destino previsto pelo encerramento (SigCdNec, legado TmpNens).
        *-- Cursor vazio deixa as duas properties em branco e TODA etiqueta
        *-- com origem preenchida eh recusada - mesmo comportamento do legado,
        *-- que comparava contra os campos em branco do cursor em EOF.
        loc_cPrevisto = PADR(ALLTRIM(THIS.this_oBusinessObject.this_cGrupoNec), 10) + ;
                        PADR(ALLTRIM(THIS.this_oBusinessObject.this_cContaNec), 10)

        SELECT cursor_4c_Dados
        SCAN
            loc_cAtual = PADR(cursor_4c_Dados.GrupoOs, 10) + ;
                         PADR(cursor_4c_Dados.ContaOs, 10)
            loc_cBarra = ALLTRIM(STR(cursor_4c_Dados.CodBarra))

            IF loc_cAtual == loc_cDestino
                MsgAviso("A Etiqueta " + loc_cBarra + " j" + CHR(225) + ;
                         " est" + CHR(225) + " no Estoque Informado!!!", ;
                         "Aten" + CHR(231) + CHR(227) + "o")
                loc_lRetorno = .F.
                EXIT
            ENDIF

            IF !(loc_cAtual == loc_cPrevisto)
                MsgAviso("A Etiqueta " + loc_cBarra + " j" + CHR(225) + ;
                         " foi Movimentada!!!", ;
                         "Aten" + CHR(231) + CHR(227) + "o")
                loc_lRetorno = .F.
                EXIT
            ENDIF

            REPLACE GrupoDs WITH ALLTRIM(par_cGrupo), ;
                    ContaDs WITH ALLTRIM(par_cConta) IN cursor_4c_Dados
        ENDSCAN

        GO TOP IN cursor_4c_Dados

        RETURN loc_lRetorno
    ENDFUNC

    *==========================================================================
    * CarregarLista
    * FUNIL UNICO de carga e repintura da grade de etiquetas.
    *
    * Quem popula de fato eh CarregarDados (transcricao de
    * SIGIDVFN.CarregaBars); CarregarLista eh o ponto por onde TODO caminho da
    * tela passa, e resolve o que CarregarDados sozinho nao trata:
    *
    *   1) cursores ausentes (o form pode ter sido instanciado com a
    *      datasession ja limpa por um Destroy anterior) - CriarCursores();
    *   2) operacao AINDA NAO LIDA (cursor_4c_Enc em branco, que eh o estado
    *      do form recem-aberto e o estado depois do descarte): CarregarDados
    *      montaria a chave posicional com Dopps/Numps vazios, consultaria
    *      SigOpEtq com chave que nao casa nada e exibiria "Nenhuma Etiqueta
    *      Selecionada Nesta Operacao!!!" sem o usuario ter pedido carga
    *      alguma. Aqui esse estado so limpa a grade;
    *   3) repintura garantida nos dois ramos (CLAUDE.md regra #21 - popular o
    *      cursor NAO repinta a grade: sem GO TOP + Refresh ela fica
    *      visualmente vazia com o cursor cheio).
    *
    * Chamado por ValidarLeitura (unico ponto do legado que dispara a carga -
    * Get_Leitura.Valid -> CarregaBars) e por LimparCampos.
    *==========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lSucesso, loc_cDopps, loc_nNumps, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF !USED("cursor_4c_Enc") OR !USED("cursor_4c_Dados")
                THIS.CriarCursores()
            ENDIF

            SELECT cursor_4c_Enc
            GO TOP
            loc_cDopps = ALLTRIM(cursor_4c_Enc.Dopps)
            loc_nNumps = TratarNulo(cursor_4c_Enc.Numps, 0)

            IF EMPTY(loc_cDopps) OR loc_nNumps = 0
                *-- Sem operacao lida: a grade fica vazia, sem consultar nada
                SELECT cursor_4c_Dados
                ZAP
                loc_lSucesso = .T.
            ELSE
                loc_lSucesso = THIS.CarregarDados()
            ENDIF

            THIS.AtualizarGrade()

        CATCH TO loc_oErro
            loc_lSucesso = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSigIdVfn.CarregarLista")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * FormParaBO
    * Transfere os campos da tela para as propriedades do Business Object.
    *
    * O SCX legado tem exatamente CINCO campos, e todos tem property no BO:
    *
    *   Get_Leitura      -> this_cLeitura       (operacao + numero lidos)
    *   Get_Cd_GrEstoque -> this_cCdGrEstoque   (SigCdGcr.codigos)
    *   Get_Ds_GrEstoque -> this_cDsGrEstoque   (SigCdGcr.descrs)
    *   Get_Cd_Estoque   -> this_cCdEstoque     (SigCdCli.iclis)
    *   Get_Ds_Estoque   -> this_cDsEstoque     (SigCdCli.rclis)
    *
    * Fonte UNICA do grupo/conta usados na gravacao: BtnOkClickExec le os
    * valores DESTE metodo (e nao do TextBox direto), para que a tela e o BO
    * nao possam divergir no meio do fluxo de gravacao.
    *
    * Os cinco TextBox nascem com .Value = "" (Caractere), por isso ALLTRIM eh
    * seguro em todos - nenhum deles eh numerico (CLAUDE.md: ALLTRIM nao
    * aceita numerico).
    *
    * PROTECTED porque FormBase declara PROTECTED PROCEDURE FormParaBO e o
    * VFP9 nao deixa a subclasse ALARGAR o escopo herdado: escrever o metodo
    * sem o modificador nao o tornaria publico - so esconderia o fato de que
    * ele continua protegido.
    *==========================================================================
    PROTECTED FUNCTION FormParaBO()
        LOCAL loc_lSucesso, loc_oBO, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_oBO = THIS.this_oBusinessObject

            IF VARTYPE(loc_oBO) != "O"
                MsgErro("Business Object n" + CHR(227) + "o dispon" + ;
                        CHR(237) + "vel.", ;
                        "Erro em FormSigIdVfn.FormParaBO")
            ELSE
                loc_oBO.this_cLeitura     = ALLTRIM(THIS.txt_4c_Leitura.Value)
                loc_oBO.this_cCdGrEstoque = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
                loc_oBO.this_cDsGrEstoque = ALLTRIM(THIS.txt_4c_Ds_GrEstoque.Value)
                loc_oBO.this_cCdEstoque   = ALLTRIM(THIS.txt_4c_Cd_Estoque.Value)
                loc_oBO.this_cDsEstoque   = ALLTRIM(THIS.txt_4c_Ds_Estoque.Value)

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            loc_lSucesso = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSigIdVfn.FormParaBO")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * BOParaForm
    * Espelha as propriedades do Business Object nos campos da tela - inverso
    * exato de FormParaBO, com os MESMOS cinco campos.
    *
    * Caminho em que isso importa nesta tela: LimparCampos pede
    * BO.LimparDados() e manda o resultado para a tela por aqui, de modo que o
    * estado limpo tenha uma origem so (o BO) em vez de duas listas de campos
    * para manter em sincronia.
    *
    * .Refresh() em cada controle porque o form tem DataSession = 2 e os
    * TextBox nao tem ControlSource: sem Refresh o valor novo so apareceria no
    * proximo repaint da janela.
    *
    * PROTECTED pelo mesmo motivo de FormParaBO - hook herdado de FormBase.
    *==========================================================================
    PROTECTED FUNCTION BOParaForm()
        LOCAL loc_lSucesso, loc_oBO, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_oBO = THIS.this_oBusinessObject

            IF VARTYPE(loc_oBO) != "O"
                MsgErro("Business Object n" + CHR(227) + "o dispon" + ;
                        CHR(237) + "vel.", ;
                        "Erro em FormSigIdVfn.BOParaForm")
            ELSE
                THIS.txt_4c_Leitura.Value      = loc_oBO.this_cLeitura
                THIS.txt_4c_Cd_GrEstoque.Value = loc_oBO.this_cCdGrEstoque
                THIS.txt_4c_Ds_GrEstoque.Value = loc_oBO.this_cDsGrEstoque
                THIS.txt_4c_Cd_Estoque.Value   = loc_oBO.this_cCdEstoque
                THIS.txt_4c_Ds_Estoque.Value   = loc_oBO.this_cDsEstoque

                THIS.txt_4c_Leitura.Refresh()
                THIS.txt_4c_Cd_GrEstoque.Refresh()
                THIS.txt_4c_Ds_GrEstoque.Refresh()
                THIS.txt_4c_Cd_Estoque.Refresh()
                THIS.txt_4c_Ds_Estoque.Refresh()

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            loc_lSucesso = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSigIdVfn.BOParaForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * LimparCampos
    * Estado inicial da tela, equivalente ao fim do Init legado
    * (ThisForm.Get_Leitura.Value = '') somado ao Load (Zap/Append Blank em
    * TmpEnc e cursor TmpBaixa vazio):
    *
    *   - zera as CINCO propriedades de tela do BO e espelha na tela
    *     (BOParaForm), que eh a fonte unica do estado limpo;
    *   - devolve cursor_4c_Enc ao registro em branco e esvazia a grade;
    *   - reaplica a habilitacao dos campos (os When() do legado dependem de
    *     Get_Leitura estar preenchido, e ele acabou de ser limpo).
    *
    * NAO chama SetFocus: eh usado tambem no InicializarForm, antes do Show(),
    * onde SetFocus em controle de form ainda nao exibido dispara erro.
    *
    * PROTECTED pelo mesmo motivo de FormParaBO - hook herdado de FormBase.
    *==========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject.LimparDados()
                THIS.BOParaForm()
            ENDIF

            IF !USED("cursor_4c_Enc") OR !USED("cursor_4c_Dados")
                THIS.CriarCursores()
            ENDIF

            *-- Legado (Load): TmpEnc com UM registro em branco
            SELECT cursor_4c_Enc
            ZAP
            APPEND BLANK

            *-- Com cursor_4c_Enc em branco, CarregarLista apenas esvazia a
            *-- grade e repinta - sem consultar SigOpEtq
            THIS.CarregarLista()
            THIS.HabilitarCampos()

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSigIdVfn.LimparCampos")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnCancelarClick
    * Descarta a conferencia em andamento.
    *
    * O SCX legado tem exatamente DOIS botoes (Ok e Sair) - NAO existe botao
    * Cancelar na tela, e inventar um violaria o PILAR 1. O caminho de
    * abandono existe no legado DENTRO do Ok.Click, no ramo em que alguma
    * etiqueta eh recusada:
    *
    *   If Not llRetorno
    *       Select TmpBaixa
    *       Zap
    *       Thisform.Get_Leitura.Value = ''
    *       ThisForm.Get_Leitura.SetFocus
    *       Return 0
    *   EndIf
    *
    * Esse ramo esta aqui, nomeado e com um unico dono, e eh chamado por
    * BtnOkClickExec. Grupo e conta de estoque NAO sao limpos - o legado so
    * limpa a leitura, mantendo na tela o estoque que o operador escolheu para
    * que ele apenas releia a operacao.
    *
    * PUBLIC (sem PROTECTED) porque eh chamado de fora da classe pelo harness
    * de teste (CLAUDE.md regra #3/#51).
    *==========================================================================
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oErro

        TRY
            IF USED("cursor_4c_Dados")
                SELECT cursor_4c_Dados
                ZAP
            ENDIF

            THIS.txt_4c_Leitura.Value = ""
            THIS.txt_4c_Leitura.Refresh()

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                THIS.this_oBusinessObject.this_cLeitura = ""
            ENDIF

            *-- Repinta a grade esvaziada (regra #21). NAO usa CarregarLista:
            *-- cursor_4c_Enc continua com a operacao lida (o legado nao o
            *-- zera aqui) e a carga seria refeita, desfazendo o descarte.
            THIS.AtualizarGrade()
            THIS.HabilitarCampos()

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSigIdVfn.BtnCancelarClick")
        ENDTRY
    ENDPROC

    *==========================================================================
    * HabilitarCampos
    * Reproduz os When() do legado, que o VFP9 nao reexpoe via BINDEVENT (o
    * When eh decidido ANTES do foco entrar no controle). .Enabled = .F.
    * produz o mesmo efeito pratico: o usuario nao consegue focar nem editar.
    *
    *   Get_Cd_GrEstoque.When -> Not Empty(Get_Leitura.Value)
    *   Get_Cd_Estoque.When   -> Not Empty(Get_Leitura.Value)
    *   Get_Ds_GrEstoque.When -> Empty(Get_Cd_GrEstoque.Value) And
    *                            Not Empty(Get_Leitura.Value)
    *   Get_Ds_Estoque.When   -> Empty(Get_Cd_Estoque.Value) And
    *                            Not Empty(Get_Leitura.Value)
    *
    * par_lHabilitar eh OPCIONAL: omitido (o uso normal), o estado vem da
    * propria tela, exatamente como no legado. Informado, forca o estado -
    * usado quando o chamador precisa travar os campos independentemente do
    * conteudo. PCOUNT() distingue "omitido" de ".F. informado", que VFP9
    * entrega identicos ao ler o parametro (memoria: parametro logico omitido
    * exige PCOUNT).
    *
    * PUBLIC (sem PROTECTED) porque eh chamado de fora da classe pelo harness
    * de teste (CLAUDE.md regra #3/#51).
    *==========================================================================
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lTemLeitura

        *-- Chamado por AtualizarHabilitacaoCampos a partir de varios pontos,
        *-- inclusive antes de ConfigurarCampos ter criado os controles
        IF !PEMSTATUS(THIS, "txt_4c_Leitura", 5)
            RETURN
        ENDIF

        IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
            loc_lTemLeitura = par_lHabilitar
        ELSE
            loc_lTemLeitura = !EMPTY(ALLTRIM(THIS.txt_4c_Leitura.Value))
        ENDIF

        THIS.txt_4c_Cd_GrEstoque.Enabled = loc_lTemLeitura
        THIS.txt_4c_Cd_Estoque.Enabled   = loc_lTemLeitura
        THIS.txt_4c_Ds_GrEstoque.Enabled = loc_lTemLeitura ;
            AND EMPTY(ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value))
        THIS.txt_4c_Ds_Estoque.Enabled   = loc_lTemLeitura ;
            AND EMPTY(ALLTRIM(THIS.txt_4c_Cd_Estoque.Value))
    ENDPROC

    *==========================================================================
    * TornarControlesVisiveis
    * Torna todos os controles visiveis recursivamente (AddObject cria com
    * Visible = .F. por padrao)
    *==========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oObjeto = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oObjeto) = "O"
                IF PEMSTATUS(loc_oObjeto, "Visible", 5)
                    loc_oObjeto.Visible = .T.
                ENDIF

                IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
                    LOCAL loc_nP
                    FOR loc_nP = 1 TO loc_oObjeto.PageCount
                        THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
                    ENDFOR
                ENDIF

                IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
                    IF loc_oObjeto.ControlCount > 0
                        THIS.TornarControlesVisiveis(loc_oObjeto)
                    ENDIF
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *==========================================================================
    * Destroy
    * Fecha os cursores de trabalho e libera a referencia ao Business Object.
    *
    * USE IN fecha o alias mesmo com buffer sujo; TABLEREVERT so eh valido com
    * buffering ligado e aqui os cursores nascem com Buffering = 1 (default de
    * CREATE CURSOR / SELECT ... INTO CURSOR), onde ele dispara o erro 1586 -
    * CLAUDE.md regra #52.
    *==========================================================================
    PROCEDURE Destroy()
        IF USED("cursor_4c_Etiquetas")
            USE IN cursor_4c_Etiquetas
        ENDIF

        *-- Cursores de apoio da gravacao (SigCdNec/SigCdPam/SigCdPac/SigCdOpe/
        *-- SigCdPro/SigOpEtq). Os metodos do BO ja os fecham no caminho
        *-- normal; aqui eh a rede de seguranca para quando um deles abortar
        *-- com o alias aberto.
        IF USED("cursor_4c_Nec")
            USE IN cursor_4c_Nec
        ENDIF

        IF USED("cursor_4c_Pam")
            USE IN cursor_4c_Pam
        ENDIF

        IF USED("cursor_4c_Pac")
            USE IN cursor_4c_Pac
        ENDIF

        IF USED("cursor_4c_Ope")
            USE IN cursor_4c_Ope
        ENDIF

        IF USED("cursor_4c_Pro")
            USE IN cursor_4c_Pro
        ENDIF

        IF USED("cursor_4c_EtqCt")
            USE IN cursor_4c_EtqCt
        ENDIF

        IF USED("cursor_4c_Opd")
            USE IN cursor_4c_Opd
        ENDIF

        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF

        IF USED("cursor_4c_Enc")
            USE IN cursor_4c_Enc
        ENDIF

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
