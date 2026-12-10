*------------------------------------------------------------------------------
* FormSigCnTit.prg - Form Operacional: Pesquisa Global de Titulos
* Migrado de: tasks/task840/SigCnTit.SCX
* Tabela principal: SigMvCpv (UNION com SigMvCcr) - tela de CONSULTA (sem CRUD)
*
* SIGCNTIT eh tela unica (filtros + grade de titulos), sem a estrutura
* Pagina.Lista/Pagina.Dados do frmcadastro legado. Layout 1198x700 conforme
* o SCX original (cntSombra + filtros + grdTitulos + botoes de acao).
*
* Por ser CONSULTA (sem Incluir/Alterar/Excluir nem modo de edicao), este
* form NAO tem: AjustarBotoesPorModo (nao ha alternancia de pagina/modo -
* a tela inteira e um unico estado), BtnSalvarClick/BtnCancelarClick (nao
* ha registro em edicao para salvar/descartar) e HabilitarCampos/
* LimparCampos genericos (o unico Enabled condicional - txt_4c_DConta - e
* alternado pontualmente em ValidarContaLostFocus, e nao ha botao de
* "limpar filtros" no legado para justificar um LimparCampos). O
* equivalente funcional de BtnBuscarClick/BtnEncerrarClick do padrao CRUD
* sao, respectivamente, BtnProcessarClick (CmdProcessar.Click legado) e
* BtnSairClick (SAIDA.CANCELA.Click legado) - nomeados pela ACAO do
* legado, nao pelo nome generico do template.
*------------------------------------------------------------------------------

DEFINE CLASS FormSigCnTit AS FormBase

    Width        = 1198
    Height       = 700
    AutoCenter   = .T.
    TitleBar     = 0
    ShowWindow   = 1
    WindowType   = 1
    ControlBox   = .F.
    Closable     = .F.
    MaxButton    = .F.
    MinButton    = .F.
    BorderStyle  = 2
    ClipControls = .F.
    Themes       = .F.
    FontName     = "Tahoma"
    FontSize     = 8

    this_oBusinessObject = .NULL.

    *-- Guarda de reentrancia unica para os lookups de filtro (CLAUDE.md
    *-- regra #47): FormBuscaAuxiliar eh modal e rouba o foco, redisparando o
    *-- LostFocus do campo que o abriu; como o modal bloqueia o resto da
    *-- aplicacao, uma unica flag compartilhada basta (nao ha concorrencia
    *-- entre campos diferentes).
    this_lEmLookupFiltro = .F.

    *-- Cache do ultimo valor JA validado pelos LostFocus de Grupo/Conta/
    *-- DConta - evita reabrir o picker quando o foco sai e volta sem o
    *-- usuario alterar o texto (LostFocus dispara sempre; o Valid do legado
    *-- so revalida quando o valor MUDA).
    this_cUltimoValidarGrupoLostFocusValidado  = ""
    this_cUltimoValidarContaLostFocusValidado  = ""
    this_cUltimoValidarDContaLostFocusValidado = ""

    *-- Cache do caso identificado pela ultima GradeAfterRowColChange (0..6,
    *-- ver SigCnTitBO.ObterCasoMovimento), reusado por BtnMovimentoClick para
    *-- nao reconsultar o SQL Server a cada clique.
    this_nCasoMovimento = 0

    *==========================================================================
    * Init - define Caption com CHR() antes de delegar ao FormBase
    *==========================================================================
    PROCEDURE Init()
        THIS.Caption = "Pesquisa global de t" + CHR(237) + "tulos"
        RETURN DODEFAULT()
    ENDPROC

    *==========================================================================
    * InicializarForm - cria o Business Object e monta a estrutura visual
    *==========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_oBusinessObject = CREATEOBJECT("SigCnTitBO")
            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Erro ao criar objeto de neg" + CHR(243) + "cio SigCnTitBO.", ;
                        "Erro em InicializarForm")
                loc_lSucesso = .F.
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.TornarControlesVisiveis(THIS)
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ConfigurarPageFrame - orquestra a montagem visual do form OPERACIONAL.
    * SIGCNTIT eh de layout FLAT: o SCX legado nao tem PageFrame, entao nao ha
    * pagina de Lista nem de Dados do padrao CRUD - a tela inteira eh faixa de
    * cabecalho + filtros + grade de titulos + botoes de acao.
    *
    * ORDEM OBRIGATORIA: a faixa do cabecalho ocupa Top = 0..80 e os botoes de
    * acao ficam em Top = 1..78, DENTRO dessa area. Os botoes tem de ser
    * criados DEPOIS da faixa para desenhar POR CIMA dela (CLAUDE.md regra
    * #11); invertido, o cabecalho cobre Processar/Movimento/Impressao/Excel/
    * Sair. A grade (Top = 227) nao disputa area com nenhum dos dois.
    *
    * Os FILTROS entram entre a faixa e os botoes: o lbl_4c_Label1
    * (" Filtros ") eh opaco e invade 3px da faixa, logo precisa vir DEPOIS
    * dela; e os shapes decorativos (shp_4c_Shape1/Shape2), que cruzam a area
    * do cmg_4c_Saida, precisam vir ANTES dos botoes para nao ficar na frente
    * deles. Ver o cabecalho de ConfigurarPaginaDados.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPageFrame()
        THIS.ConfigurarCabecalho()
        THIS.ConfigurarPaginaDados()
        THIS.ConfigurarBotoesAcao()
        THIS.ConfigurarPaginaLista()
        THIS.AplicarOrdemTabulacao()
    ENDPROC

    *==========================================================================
    * ConfigurarCabecalho - cria a faixa escura superior (cntSombra do legado)
    * com os labels de sombra/titulo, conforme mapeamento.json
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
            .BackColor   = RGB(100,100,100)
            .BackStyle   = 1
            .BorderWidth = 0
        ENDWITH

        loc_oCab.AddObject("lbl_4c_LblSombra", "Label")
        WITH loc_oCab.lbl_4c_LblSombra
            .AutoSize  = .F.
            .Width     = loc_oCab.Width - 20
            .Height    = 40
            .Top       = 25
            .Left      = 10
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .Alignment = 0
            .BackStyle = 0
            .WordWrap  = .T.
            .ForeColor = RGB(0,0,0)
            .Caption   = THIS.Caption
        ENDWITH

        loc_oCab.AddObject("lbl_4c_LblTitulo", "Label")
        WITH loc_oCab.lbl_4c_LblTitulo
            .AutoSize  = .F.
            .Width     = loc_oCab.Width - 20
            .Height    = 46
            .Top       = 24
            .Left      = 10
            .FontName  = "Tahoma"
            .FontSize  = 16
            .FontBold  = .T.
            .Alignment = 0
            .BackStyle = 0
            .WordWrap  = .T.
            .ForeColor = RGB(255,255,255)
            .Caption   = THIS.Caption
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarPaginaDados - cria a area de FILTROS do form (parte 1).
    *
    * SIGCNTIT eh de layout FLAT: nao existe pgf_4c_Paginas e portanto nao
    * existe "pagina Dados" do padrao CRUD. O equivalente funcional desta tela
    * eh o bloco de FILTROS entre o cabecalho (Top 0..80) e a grade
    * (Top = 227) - todos os controles sao filhos DIRETOS do form, como no SCX
    * legado, e os Top/Left vem CRUS do dump (nao ha PageFrame com Top = -29,
    * logo nao ha compensacao +29 a aplicar).
    *
    * ORDEM DE CRIACAO (importa, e nesta sequencia):
    *   1. Shapes - sao a moldura/decoracao de fundo; tudo desenha POR CIMA.
    *      shp_4c_Shape1/Shape2 tem BorderStyle = 0 + BackStyle = 0 (invisiveis
    *      ja no legado) e cruzam a area do cmg_4c_Saida e da faixa; criados
    *      ANTES dos botoes, o botao fica na frente e nenhum clique eh
    *      interceptado.
    *   2. cnt_4c_Legenda e lbl_4c_Label1 - lbl_4c_Label1 (" Filtros ") eh
    *      OPACO branco e ocupa Top 77..93, isto eh, invade 3px da faixa do
    *      cabecalho; tem de ser criado DEPOIS de cnt_4c_Sombra (CLAUDE.md
    *      regra #11) para pintar sobre ela, e DEPOIS de shp_4c_Shape3 para
    *      "abrir" a moldura do grupo, exatamente como no legado.
    *   3. Cada label ANTES do campo que ele rotula - a caixa do label eh
    *      transparente (BackStyle = 0) e pode sobrar sobre o campo; criado
    *      antes, o campo desenha por cima e continua clicavel (regra #23).
    *
    * Fonte: o SCX declara FontName/FontSize explicitos na maioria dos
    * controles; onde declara so o FontName (os 4 labels da legenda) vale o
    * FontSize 9 default do VFP9 - confirmado pelo getConta, que declara
    * FontSize = 9 explicito e fica na MESMA linha dos campos que o omitem.
    *
    * AutoSize: os labels que o dump declara com AutoSize = .T. sao migrados
    * com AutoSize = .F. + Width/Height do dump, porque AutoSize eh NO-OP em
    * Label criado por AddObject (regra #23) - com ele a Width ficaria nos 100
    * do default e, com WordWrap, a Height seria descartada.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oLeg, loc_nPeriodo, loc_cUsuario

        *----------------------------------------------------------------------
        * 1. Shapes (legado Shape3 / Shape2 / Shape1)
        *----------------------------------------------------------------------

        *-- Shape3: moldura do grupo "Filtros". Unico shape visivel: o dump
        *-- declara so BackStyle = 0, entao ficam os defaults BorderStyle = 1 e
        *-- BorderColor preto - a borda de 1px em volta dos filtros.
        THIS.AddObject("shp_4c_Shape3", "Shape")
        WITH THIS.shp_4c_Shape3
            .Top       = 83
            .Left      = 144
            .Width     = 552
            .Height    = 139
            .BackStyle = 0
        ENDWITH

        *-- Shape2 e Shape1: BorderStyle = 0 + BackStyle = 0, ou seja sem
        *-- borda e sem preenchimento - invisiveis ja no legado (residuo de
        *-- layout). Transcritos por fidelidade; o BorderColor fica declarado
        *-- como no dump, mesmo sem efeito com BorderStyle = 0.
        *-- Shape NAO tem ForeColor (CLAUDE.md regra #33), e o ZOrderSet que
        *-- aparece no dump eh bookkeeping do Form Designer - nao existe em
        *-- runtime e nao se transcreve.
        THIS.AddObject("shp_4c_Shape2", "Shape")
        WITH THIS.shp_4c_Shape2
            .Top         = -5
            .Left        = 703
            .Width       = 29
            .Height      = 41
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(136, 189, 188)
        ENDWITH

        THIS.AddObject("shp_4c_Shape1", "Shape")
        WITH THIS.shp_4c_Shape1
            .Top         = 20
            .Left        = 1056
            .Width       = 96
            .Height      = 119
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(136, 189, 188)
        ENDWITH

        *----------------------------------------------------------------------
        * 2. cntLegenda - legenda de cores da grade. Cada label repete na
        *    propria cor/fundo o que o DynamicForeColor/DynamicBackColor da
        *    grade faz: letra vermelha = cancelado, letra verde = pago, fundo
        *    azul claro = em atraso, fundo marrom = conferido (VincularGrade).
        *----------------------------------------------------------------------
        THIS.AddObject("cnt_4c_Legenda", "Container")
        loc_oLeg = THIS.cnt_4c_Legenda
        WITH loc_oLeg
            .Top          = 83
            .Left         = 9
            .Width        = 132
            .Height       = 84
            .BackStyle    = 1
            .BackColor    = RGB(255, 255, 255)
            .MousePointer = 1
        ENDWITH

        loc_oLeg.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oLeg.lbl_4c_Label3
            .AutoSize    = .F.
            .Top         = 5
            .Left        = 6
            .Width       = 120
            .Height      = 17
            .FontName    = "Tahoma"
            .FontSize    = 9
            .Alignment   = 2
            .BorderStyle = 1
            .BackStyle   = 1
            .ForeColor   = RGB(255, 0, 0)
            .BackColor   = RGB(255, 255, 255)
            .Caption     = "T" + CHR(237) + "tulo Cancelado"
            .ToolTipText = "Letra Vermelha - T" + CHR(237) + "tulo Cancelado"
        ENDWITH

        loc_oLeg.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oLeg.lbl_4c_Label5
            .AutoSize    = .F.
            .Top         = 25
            .Left        = 6
            .Width       = 120
            .Height      = 17
            .FontName    = "Tahoma"
            .FontSize    = 9
            .Alignment   = 2
            .BorderStyle = 1
            .BackStyle   = 1
            .ForeColor   = RGB(0, 128, 0)
            .BackColor   = RGB(255, 255, 255)
            .Caption     = "T" + CHR(237) + "tulo Pago"
            .ToolTipText = "Letra Verde - T" + CHR(237) + "tulo Pago"
        ENDWITH

        loc_oLeg.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oLeg.lbl_4c_Label4
            .AutoSize    = .F.
            .Top         = 44
            .Left        = 6
            .Width       = 120
            .Height      = 17
            .FontName    = "Tahoma"
            .FontSize    = 9
            .Alignment   = 2
            .BorderStyle = 1
            .BackStyle   = 1
            .ForeColor   = RGB(0, 0, 0)
            .BackColor   = RGB(207, 241, 241)
            .Caption     = "T" + CHR(237) + "tulo Em Atraso"
            .ToolTipText = "Fundo Azul - T" + CHR(237) + "tulo em Atraso"
        ENDWITH

        loc_oLeg.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oLeg.lbl_4c_Label6
            .AutoSize    = .F.
            .Top         = 63
            .Left        = 6
            .Width       = 120
            .Height      = 17
            .FontName    = "Tahoma"
            .FontSize    = 9
            .Alignment   = 2
            .BorderStyle = 1
            .BackStyle   = 1
            .ForeColor   = RGB(0, 0, 0)
            .BackColor   = RGB(189, 173, 140)
            .Caption     = "T" + CHR(237) + "tulo Conferido"
            .ToolTipText = "Fundo Marrom - T" + CHR(237) + "tulo Conferido"
        ENDWITH

        *-- lbl_4c_Label1 (legado Label1): titulo " Filtros " sobre a moldura
        *-- do shp_4c_Shape3. OPACO branco de proposito - eh ele que "corta" a
        *-- borda do shape. Criado depois do shape e depois do cabecalho.
        THIS.AddObject("lbl_4c_Label1", "Label")
        WITH THIS.lbl_4c_Label1
            .AutoSize   = .F.
            .Top        = 77
            .Left       = 161
            .Width      = 47
            .Height     = 16
            .FontName   = "Tahoma"
            .FontSize   = 9
            .FontBold   = .T.
            .FontItalic = .F.
            .Alignment  = 0
            .BackStyle  = 1
            .ForeColor  = RGB(90, 90, 90)
            .BackColor  = RGB(255, 255, 255)
            .Caption    = " Filtros "
        ENDWITH

        *----------------------------------------------------------------------
        * 3. Filtro de VENCIMENTO (legado Say1 / Dt_inicial / Say2 / Dt_final)
        *
        *    Dt_inicial e Dt_final sao da classe fweditdata (framework.vcx),
        *    migrada para TextBox base: Alignment = 3 (direita), Value = {} e
        *    Height = 23 estao no dump; Width = 80 e Themes = .F. vem da
        *    classe, que o SCX nao sobrepoe.
        *
        *    Este par eh o unico filtro OBRIGATORIO: o CmdProcessar do legado
        *    recusa o processamento com qualquer um dos dois vazio.
        *----------------------------------------------------------------------

        *-- Say1 "Vencimento :" - o dump JA declara AutoSize = .F. + 65x15
        THIS.AddObject("lbl_4c_Say1", "Label")
        WITH THIS.lbl_4c_Say1
            .AutoSize   = .F.
            .Top        = 94
            .Left       = 183
            .Width      = 65
            .Height     = 15
            .FontName   = "Tahoma"
            .FontSize   = 8
            .FontItalic = .F.
            .Alignment  = 0
            .BackStyle  = 0
            .ForeColor  = RGB(90, 90, 90)
            .Caption    = "Vencimento :"
        ENDWITH

        *-- Periodo padrao do legado: Dt_inicial = data - goSistema.PerFiltros
        *-- e Dt_final = data + goSistema.PerFiltros (ver ObterPeriodoFiltros).
        loc_nPeriodo = THIS.ObterPeriodoFiltros()

        THIS.AddObject("txt_4c_Dt_inicial", "TextBox")
        WITH THIS.txt_4c_Dt_inicial
            .Top           = 90
            .Left          = 256
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .Alignment     = 3
            .SpecialEffect = 1
            .Themes        = .F.
            .ForeColor     = RGB(0, 0, 0)
            .Value         = DATE() - loc_nPeriodo
            .ToolTipText   = "Vencimento inicial do per" + CHR(237) + "odo"
        ENDWITH

        *-- Say2 "Ate: " - o dump NAO declara AutoSize/Width/Height, entao
        *-- valeria a classe say (AutoSize = .T., 27x15). Como AutoSize eh
        *-- no-op em AddObject (regra #23), fica AutoSize = .F. com a Width do
        *-- vao disponivel (Left 342 ate o campo em 370 = 28px): o texto
        *-- "At" + CHR(233) + ":" mede menos que isso e nao eh cortado.
        THIS.AddObject("lbl_4c_Say2", "Label")
        WITH THIS.lbl_4c_Say2
            .AutoSize   = .F.
            .Top        = 94
            .Left       = 342
            .Width      = 28
            .Height     = 15
            .FontName   = "Tahoma"
            .FontSize   = 8
            .FontItalic = .F.
            .Alignment  = 0
            .BackStyle  = 0
            .ForeColor  = RGB(90, 90, 90)
            .Caption    = "At" + CHR(233) + ": "
        ENDWITH

        THIS.AddObject("txt_4c_Dt_final", "TextBox")
        WITH THIS.txt_4c_Dt_final
            .Top           = 90
            .Left          = 370
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .Alignment     = 3
            .SpecialEffect = 1
            .Themes        = .F.
            .ForeColor     = RGB(0, 0, 0)
            .Value         = DATE() + loc_nPeriodo
            .ToolTipText   = "Vencimento final do per" + CHR(237) + "odo"
        ENDWITH

        *----------------------------------------------------------------------
        * 4. Filtro EMISSOR (legado Label2 / txtEmissor) - OCULTO no legado.
        *
        *    Os dois tem Visible = .F. no SCX e o Valid do txtEmissor esta
        *    inteiro comentado (*!*) no dump: o filtro foi aposentado e o
        *    metodo atualizagrade NAO le este campo. Migrados por fidelidade
        *    (PILAR 1) e mantidos ocultos - TornarControlesVisiveis tem de
        *    pula-los, senao o Visible = .T. generico RESSUSCITA um filtro que
        *    o legado esconde.
        *----------------------------------------------------------------------
        THIS.AddObject("lbl_4c_Label2", "Label")
        WITH THIS.lbl_4c_Label2
            .AutoSize   = .F.
            .Top        = 94
            .Left       = 468
            .Width      = 48
            .Height     = 15
            .FontName   = "Tahoma"
            .FontSize   = 8
            .FontItalic = .F.
            .Alignment  = 0
            .BackStyle  = 0
            .ForeColor  = RGB(90, 90, 90)
            .Caption    = "Emissor : "
            .Visible    = .F.
        ENDWITH

        THIS.AddObject("txt_4c_TxtEmissor", "TextBox")
        WITH THIS.txt_4c_TxtEmissor
            .Top           = 90
            .Left          = 520
            .Width         = 151
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 10
            .SpecialEffect = 1
            .ForeColor     = RGB(0, 0, 0)
            .Value         = ""
            .Visible       = .F.
        ENDWITH

        *----------------------------------------------------------------------
        * 5. Filtro ORIGINADOR (legado Label7 / txtUsuario)
        *
        *    Alimenta "a.usualts = COALESCE(NULLIF(?lcUsuario,''),a.usualts)"
        *    na query do BO (this_cUsuario). Default do Init legado:
        *    Thisform.txtUsuario.Value = Usuar, isto eh, o usuario logado -
        *    no sistema novo gc_4c_UsuarioLogado. MaxLength = 10 porque
        *    SigCdUsu.Usuarios eh char(10).
        *----------------------------------------------------------------------
        THIS.AddObject("lbl_4c_Label7", "Label")
        WITH THIS.lbl_4c_Label7
            .AutoSize   = .F.
            .Top        = 119
            .Left       = 189
            .Width      = 62
            .Height     = 15
            .FontName   = "Tahoma"
            .FontSize   = 8
            .FontItalic = .F.
            .Alignment  = 0
            .BackStyle  = 0
            .ForeColor  = RGB(90, 90, 90)
            .Caption    = "Originador : "
        ENDWITH

        loc_cUsuario = ""
        IF TYPE("gc_4c_UsuarioLogado") = "C"
            loc_cUsuario = ALLTRIM(gc_4c_UsuarioLogado)
        ENDIF

        THIS.AddObject("txt_4c_TxtUsuario", "TextBox")
        WITH THIS.txt_4c_TxtUsuario
            .Top           = 115
            .Left          = 256
            .Width         = 96
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 10
            .SpecialEffect = 1
            .ForeColor     = RGB(0, 0, 0)
            .Value         = loc_cUsuario
            .ToolTipText   = "Usu" + CHR(225) + "rio originador do t" + CHR(237) + "tulo"
        ENDWITH

        *-- Lookup do Originador: o legado valida contra a lista de usuarios
        *-- cadastrados ao SAIR do campo (Valid), nunca por tecla (regra #47).
        BINDEVENT(THIS.txt_4c_TxtUsuario, "LostFocus", THIS, "ValidarUsuarioLostFocus")

        *----------------------------------------------------------------------
        * 6. Filtro RESPONSAVEL (legado Label8 / txtUsuResp)
        *
        *    Alimenta "a.rcontas = COALESCE(NULLIF(?lcResp,''),a.rcontas)" na
        *    query do BO (this_cResponsavel). O Valid do legado faz
        *    "Select Distinct resp From crSigCdVca Into Cursor Selecao" -
        *    SigCdVca.Resp char(20) eh o responsavel pelo titulo.
        *----------------------------------------------------------------------
        THIS.AddObject("lbl_4c_Label8", "Label")
        WITH THIS.lbl_4c_Label8
            .AutoSize   = .F.
            .Top        = 145
            .Left       = 178
            .Width      = 73
            .Height     = 15
            .FontName   = "Tahoma"
            .FontSize   = 8
            .FontItalic = .F.
            .Alignment  = 0
            .BackStyle  = 0
            .ForeColor  = RGB(90, 90, 90)
            .Caption    = "Respons" + CHR(225) + "vel : "
        ENDWITH

        THIS.AddObject("txt_4c_TxtUsuResp", "TextBox")
        WITH THIS.txt_4c_TxtUsuResp
            .Top           = 140
            .Left          = 256
            .Width         = 96
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 20
            .SpecialEffect = 1
            .ForeColor     = RGB(0, 0, 0)
            .Value         = ""
            .ToolTipText   = "Respons" + CHR(225) + "vel pelo t" + CHR(237) + "tulo"
        ENDWITH
        BINDEVENT(THIS.txt_4c_TxtUsuResp, "LostFocus", THIS, "ValidarUsuRespLostFocus")

        *----------------------------------------------------------------------
        * 7. Filtro DEPARTAMENTO (legado Label10 / txtDptResp)
        *
        *    Alimenta "a.bcontas = COALESCE(NULLIF(?lcDptResp,''),a.bcontas)"
        *    na query do BO (this_cDepartamento). O Valid do legado faz
        *    "Select Distinct Deptos From crSigCdUsu Into Cursor Selecao" -
        *    SigCdUsu.Deptos char(10).
        *----------------------------------------------------------------------
        THIS.AddObject("lbl_4c_Label10", "Label")
        WITH THIS.lbl_4c_Label10
            .AutoSize   = .F.
            .Top        = 169
            .Left       = 170
            .Width      = 81
            .Height     = 15
            .FontName   = "Tahoma"
            .FontSize   = 8
            .FontItalic = .F.
            .Alignment  = 0
            .BackStyle  = 0
            .ForeColor  = RGB(90, 90, 90)
            .Caption    = "Departamento : "
        ENDWITH

        THIS.AddObject("txt_4c_TxtDptResp", "TextBox")
        WITH THIS.txt_4c_TxtDptResp
            .Top           = 165
            .Left          = 256
            .Width         = 96
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 10
            .SpecialEffect = 1
            .ForeColor     = RGB(0, 0, 0)
            .Value         = ""
            .ToolTipText   = "Departamento respons" + CHR(225) + "vel pelo t" + CHR(237) + "tulo"
        ENDWITH
        BINDEVENT(THIS.txt_4c_TxtDptResp, "LostFocus", THIS, "ValidarDptRespLostFocus")

        *----------------------------------------------------------------------
        * 8. Filtro CENTRO DE CUSTO (legado Label3 / getGrupo / getConta /
        *    getDConta / Get_class3)
        *
        *    Grupo (SigCdGcr.Codigos/Descrs) e Conta (SigCdCli.Iclis/Rclis,
        *    ligada a SigCdGcr por SigCdCli.Grupos) sao DUAS tabelas, nao uma
        *    so - confirmado em Framework\sigacess.PRG (fAcessoContab le
        *    SigCdGcr; fAcessoContas le SigCdCli) e no proprio
        *    SigCnTitBO.MontarSqlTitulos (scontas/sGrupos/contems/grupems sao
        *    colunas de SigMvCpv/SigMvCcr, nao de SigCdGcr/SigCdCli).
        *
        *    getConta e getDConta sao um PAR com ControlSource compartilhado
        *    (o legado resolve um a partir do outro via fAcessoContas) -
        *    resolvidos aqui nos handlers de LostFocus de cada campo.
        *
        *    Get_class3 (1o digito da classe, usado so para agilizar a
        *    pesquisa) tem When = Return .F. no legado - o campo NUNCA recebe
        *    foco, e por isso nasce com Enabled = .F. e so exibe o valor
        *    default de THIS.this_oBusinessObject.this_nDigitoClasse.
        *----------------------------------------------------------------------
        THIS.AddObject("lbl_4c_Label3", "Label")
        WITH THIS.lbl_4c_Label3
            .AutoSize   = .F.
            .Top        = 194
            .Left       = 160
            .Width      = 91
            .Height     = 15
            .FontName   = "Tahoma"
            .FontSize   = 8
            .FontItalic = .F.
            .Alignment  = 0
            .BackStyle  = 0
            .ForeColor  = RGB(90, 90, 90)
            .Caption    = "Centro de Custo : "
        ENDWITH

        THIS.AddObject("txt_4c_Grupo", "TextBox")
        WITH THIS.txt_4c_Grupo
            .Top           = 191
            .Left          = 256
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 10
            .SpecialEffect = 1
            .ForeColor     = RGB(0, 0, 0)
            .Value         = ""
            .ToolTipText   = "Grupo da conta"
        ENDWITH
        BINDEVENT(THIS.txt_4c_Grupo, "LostFocus", THIS, "ValidarGrupoLostFocus")

        THIS.AddObject("txt_4c_Conta", "TextBox")
        WITH THIS.txt_4c_Conta
            .Top           = 191
            .Left          = 338
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 10
            .SpecialEffect = 1
            .ForeColor     = RGB(0, 0, 0)
            .Value         = ""
            .ToolTipText   = "Conta (emitente do t" + CHR(237) + "tulo)"
        ENDWITH
        BINDEVENT(THIS.txt_4c_Conta, "LostFocus", THIS, "ValidarContaLostFocus")

        THIS.AddObject("txt_4c_DConta", "TextBox")
        WITH THIS.txt_4c_DConta
            .Top           = 191
            .Left          = 420
            .Width         = 228
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 50
            .SpecialEffect = 1
            .ForeColor     = RGB(0, 0, 0)
            .Value         = ""
            .Enabled       = .T.
            .ToolTipText   = "Descri" + CHR(231) + CHR(227) + "o da conta"
        ENDWITH
        BINDEVENT(THIS.txt_4c_DConta, "LostFocus", THIS, "ValidarDContaLostFocus")

        THIS.AddObject("txt_4c_Class3", "TextBox")
        WITH THIS.txt_4c_Class3
            .Top           = 191
            .Left          = 650
            .Width         = 27
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 1
            .SpecialEffect = 1
            .ForeColor     = RGB(0, 0, 0)
            .Enabled       = .F.
            .Value         = TRANSFORM(IIF(VARTYPE(THIS.this_oBusinessObject) = "O", ;
                THIS.this_oBusinessObject.this_nDigitoClasse, 5))
            .ToolTipText   = "D" + CHR(237) + "gito da classe (somente leitura)"
        ENDWITH
    ENDPROC

    *==========================================================================
    * ObterPeriodoFiltros - numero de dias que o legado soma/subtrai da data
    * corrente para montar o periodo inicial de vencimento:
    *
    *     Thisform.Dt_inicial.Value = Ttod(pData) - goSistema.PerFiltros
    *     Thisform.Dt_Final.Value   = Ttod(pData) + goSistema.PerFiltros
    *
    * DIVERGENCIA DOCUMENTADA: a property PerFiltros do goSistema legado nao
    * foi portada para o go_4c_Sistema (start\config.prg) e nao ha coluna
    * equivalente no schema, entao nao existe de onde ler o valor configurado.
    * Enquanto ela nao existir vale o fallback de 30 dias - os dois campos sao
    * editaveis e o filtro so eh aplicado no Processar, logo o impacto eh o
    * periodo que a tela SUGERE ao abrir, nunca o resultado da consulta.
    * Assim que PerFiltros for acrescentado ao go_4c_Sistema, este metodo passa
    * a usa-lo sem precisar de alteracao.
    *
    * A leitura eh guardada por PEMSTATUS porque ler property ausente de um
    * objeto Empty estoura "Property PERFILTROS is not found" em runtime.
    *
    * Tambem ha divergencia de FONTE da data: o legado usa a data do SERVIDOR
    * (podatamgr.GetDatetime()) e aqui vale DATE() (data da estacao), porque
    * nao existe helper de data do servidor no sistema novo - eh o padrao
    * adotado nos outros forms migrados com filtro de periodo.
    *==========================================================================
    PROTECTED FUNCTION ObterPeriodoFiltros()
        LOCAL loc_nPeriodo
        loc_nPeriodo = 30

        IF TYPE("go_4c_Sistema") = "O" AND !ISNULL(go_4c_Sistema)
            IF PEMSTATUS(go_4c_Sistema, "PerFiltros", 5)
                IF VARTYPE(go_4c_Sistema.PerFiltros) = "N" AND go_4c_Sistema.PerFiltros > 0
                    loc_nPeriodo = go_4c_Sistema.PerFiltros
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_nPeriodo
    ENDFUNC

    *==========================================================================
    * ExisteValorDistinto - confere se par_cValor existe em par_cCampo de
    * par_cTabela (match exato). Usado pelos Valid dos filtros de texto livre
    * (Originador/Responsavel/Departamento), que no legado fazem "Seek"
    * contra a lista de valores distintos antes de abrir o browse
    * (fwbuscasel) - aqui a existencia eh conferida direto no SQL Server.
    *==========================================================================
    PROTECTED FUNCTION ExisteValorDistinto(par_cTabela, par_cCampo, par_cValor)
        LOCAL loc_cTemp, loc_lExiste

        loc_lExiste = .F.
        loc_cTemp   = "cursor_4c_TitExisteTemp"

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0 OR EMPTY(par_cValor)
            RETURN .F.
        ENDIF

        IF USED(loc_cTemp)
            USE IN (loc_cTemp)
        ENDIF

        IF SQLEXEC(gnConnHandle, "SELECT TOP 1 " + par_cCampo + " FROM " + par_cTabela + ;
                " WHERE " + par_cCampo + " = " + EscaparSQL(par_cValor), loc_cTemp) > 0
            loc_lExiste = USED(loc_cTemp) AND RECCOUNT(loc_cTemp) > 0
        ENDIF

        IF USED(loc_cTemp)
            USE IN (loc_cTemp)
        ENDIF

        RETURN loc_lExiste
    ENDFUNC

    *==========================================================================
    * AbrirListaDistinta - equivalente ao fwbuscasel do legado: monta
    * "Select Distinct <campo> From <tabela>" num cursor temporario e exibe o
    * FormBuscaAuxiliar no modo "cursor ja populado" (API manual, sem segunda
    * consulta - CLAUDE.md regra #37/#166). Devolve o valor escolhido, ou ""
    * se o usuario cancelou.
    *==========================================================================
    PROTECTED FUNCTION AbrirListaDistinta(par_cTabela, par_cCampo, par_cWhereExtra, par_cTitulo)
        LOCAL loc_cTemp, loc_cSQL, loc_oBusca, loc_cResultado

        loc_cResultado = ""
        loc_cTemp      = "cursor_4c_TitListaTemp"

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN loc_cResultado
        ENDIF

        IF USED(loc_cTemp)
            USE IN (loc_cTemp)
        ENDIF

        loc_cSQL = "SELECT DISTINCT " + par_cCampo + " FROM " + par_cTabela + ;
            " WHERE " + par_cCampo + " <> " + EscaparSQL("") + ;
            IIF(VARTYPE(par_cWhereExtra) = "C" AND !EMPTY(par_cWhereExtra), ;
                " AND " + par_cWhereExtra, "") + ;
            " ORDER BY " + par_cCampo

        IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) > 0 AND USED(loc_cTemp) AND RECCOUNT(loc_cTemp) > 0
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
            loc_oBusca.this_cCursorDestino  = loc_cTemp
            loc_oBusca.this_cCampoCodigo    = par_cCampo
            loc_oBusca.this_cCampoDescricao = par_cCampo
            loc_oBusca.this_cTitulo         = par_cTitulo
            loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = par_cTitulo
            loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = par_cTitulo
            loc_oBusca.mAddColuna(par_cCampo, "", par_cCampo)

            IF loc_oBusca.Mostrar()
                loc_cResultado = loc_oBusca.cCodigoSelecionado
            ENDIF
            loc_oBusca.Release()
        ENDIF

        IF USED(loc_cTemp)
            USE IN (loc_cTemp)
        ENDIF

        RETURN loc_cResultado
    ENDFUNC

    *==========================================================================
    * ValidarUsuarioLostFocus - filtro Originador (txtUsuario do legado).
    * Equivalente ao Valid: confere o valor digitado contra SigCdUsu.Usuarios
    * e, nao achando, abre a lista de usuarios distintos.
    *==========================================================================
    PROTECTED PROCEDURE ValidarUsuarioLostFocus()
        LOCAL loc_cValor, loc_cEscolhido

        IF THIS.this_lEmLookupFiltro
            RETURN
        ENDIF
        THIS.this_lEmLookupFiltro = .T.

        loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_TxtUsuario.Value))
        IF !EMPTY(loc_cValor) AND !THIS.ExisteValorDistinto("SigCdUsu", "Usuarios", loc_cValor)
            loc_cEscolhido = THIS.AbrirListaDistinta("SigCdUsu", "Usuarios", "", ;
                "Selecao de Usuario")
            IF !EMPTY(loc_cEscolhido)
                THIS.txt_4c_TxtUsuario.Value = loc_cEscolhido
            ENDIF
        ENDIF

        THIS.this_lEmLookupFiltro = .F.
    ENDPROC

    *==========================================================================
    * ValidarUsuRespLostFocus - filtro Responsavel (txtUsuResp do legado).
    * Equivalente ao Valid: SigCdVca.Resp.
    *==========================================================================
    PROTECTED PROCEDURE ValidarUsuRespLostFocus()
        LOCAL loc_cValor, loc_cEscolhido

        IF THIS.this_lEmLookupFiltro
            RETURN
        ENDIF
        THIS.this_lEmLookupFiltro = .T.

        loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_TxtUsuResp.Value))
        IF !EMPTY(loc_cValor) AND !THIS.ExisteValorDistinto("SigCdVca", "Resp", loc_cValor)
            loc_cEscolhido = THIS.AbrirListaDistinta("SigCdVca", "Resp", "", ;
                "Selecao de Responsavel")
            IF !EMPTY(loc_cEscolhido)
                THIS.txt_4c_TxtUsuResp.Value = loc_cEscolhido
            ENDIF
        ENDIF

        THIS.this_lEmLookupFiltro = .F.
    ENDPROC

    *==========================================================================
    * ValidarDptRespLostFocus - filtro Departamento (txtDptResp do legado).
    * Equivalente ao Valid: SigCdUsu.Deptos.
    *==========================================================================
    PROTECTED PROCEDURE ValidarDptRespLostFocus()
        LOCAL loc_cValor, loc_cEscolhido

        IF THIS.this_lEmLookupFiltro
            RETURN
        ENDIF
        THIS.this_lEmLookupFiltro = .T.

        loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_TxtDptResp.Value))
        IF !EMPTY(loc_cValor) AND !THIS.ExisteValorDistinto("SigCdUsu", "Deptos", loc_cValor)
            loc_cEscolhido = THIS.AbrirListaDistinta("SigCdUsu", "Deptos", "", ;
                "Selecao de Departamento")
            IF !EMPTY(loc_cEscolhido)
                THIS.txt_4c_TxtDptResp.Value = loc_cEscolhido
            ENDIF
        ENDIF

        THIS.this_lEmLookupFiltro = .F.
    ENDPROC

    *==========================================================================
    * AbrirBuscaGrupo - picker de Grupo (SigCdGcr.Codigos/Descrs - tabela
    * DIFERENTE de SigCdCli, confirmado em Framework\sigacess.PRG). Preenche
    * so getGrupo: esta tela nao exibe a descricao do grupo.
    *==========================================================================
    PROTECTED PROCEDURE AbrirBuscaGrupo(par_cValorBusca)
        LOCAL loc_oBusca

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN
        ENDIF

        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, "SigCdGcr", ;
            "cursor_4c_BuscaGrupo", "Codigos", ;
            ALLTRIM(IIF(VARTYPE(par_cValorBusca) = "C", par_cValorBusca, "")), ;
            "Selecao de Grupo")

        IF VARTYPE(loc_oBusca) = "O"
            IF !loc_oBusca.this_lAchouRegistro
                loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
                loc_oBusca.mAddColuna("Descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
                loc_oBusca.Show()
            ENDIF

            IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrupo")
                THIS.txt_4c_Grupo.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaGrupo.Codigos, ""))
            ENDIF

            IF USED("cursor_4c_BuscaGrupo")
                USE IN cursor_4c_BuscaGrupo
            ENDIF
            loc_oBusca.Release()
        ENDIF
    ENDPROC

    *==========================================================================
    * ValidarGrupoLostFocus - filtro Grupo da conta (getGrupo do legado).
    * Equivalente ao Valid (fAcessoContab): SigCdGcr.Codigos.
    *==========================================================================
    PROTECTED PROCEDURE ValidarGrupoLostFocus()
        LOCAL loc_cValor

        IF THIS.this_lEmLookupFiltro
            RETURN
        ENDIF

        loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_Grupo.Value))
        IF loc_cValor == THIS.this_cUltimoValidarGrupoLostFocusValidado
            RETURN
        ENDIF
        THIS.this_lEmLookupFiltro = .T.

        IF !EMPTY(loc_cValor) AND !THIS.ExisteValorDistinto("SigCdGcr", "Codigos", loc_cValor)
            THIS.AbrirBuscaGrupo(loc_cValor)
        ENDIF

        THIS.this_cUltimoValidarGrupoLostFocusValidado = ALLTRIM(UPPER(THIS.txt_4c_Grupo.Value))
        THIS.this_lEmLookupFiltro = .F.
    ENDPROC

    *==========================================================================
    * ObterCampoConta - devolve par_cCampoRetorno de SigCdCli onde
    * par_cCampoFiltro = par_cValor (e Grupos = par_cGrupo, quando
    * informado). Usado pelos dois lados do par Conta/DConta para resolver um
    * a partir do outro, igual ao fAcessoContas(...,'C'|'D',...) do legado.
    *==========================================================================
    PROTECTED FUNCTION ObterCampoConta(par_cCampoFiltro, par_cValor, par_cCampoRetorno, par_cGrupo)
        LOCAL loc_cTemp, loc_cSQL, loc_cResultado

        loc_cResultado = ""
        loc_cTemp      = "cursor_4c_TitContaTemp"

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0 OR EMPTY(par_cValor)
            RETURN loc_cResultado
        ENDIF

        IF USED(loc_cTemp)
            USE IN (loc_cTemp)
        ENDIF

        loc_cSQL = "SELECT TOP 1 " + par_cCampoRetorno + " FROM SigCdCli WHERE " + ;
            par_cCampoFiltro + " = " + EscaparSQL(par_cValor)
        IF VARTYPE(par_cGrupo) = "C" AND !EMPTY(par_cGrupo)
            loc_cSQL = loc_cSQL + " AND Grupos = " + EscaparSQL(par_cGrupo)
        ENDIF

        IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) > 0 AND USED(loc_cTemp) AND RECCOUNT(loc_cTemp) > 0
            loc_cResultado = ALLTRIM(TratarNulo(EVALUATE(loc_cTemp + "." + par_cCampoRetorno), ""))
        ENDIF

        IF USED(loc_cTemp)
            USE IN (loc_cTemp)
        ENDIF

        RETURN loc_cResultado
    ENDFUNC

    *==========================================================================
    * AbrirBuscaConta - abre o picker de Conta (SigCdCli) buscando por
    * par_cCampoBusca = par_cValorBusca, restrito ao Grupo corrente quando
    * preenchido. Preenche getConta E getDConta com a linha escolhida -
    * reproduz o 5o/6o parametro por-referencia do fAcessoContas legado.
    *==========================================================================
    PROTECTED PROCEDURE AbrirBuscaConta(par_cCampoBusca, par_cValorBusca)
        LOCAL loc_oBusca, loc_cFiltro, loc_cCampo, loc_cValor

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN
        ENDIF

        loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), par_cCampoBusca, "Iclis")
        loc_cValor = IIF(VARTYPE(par_cValorBusca) = "C", par_cValorBusca, "")

        loc_cFiltro = ""
        IF !EMPTY(ALLTRIM(THIS.txt_4c_Grupo.Value))
            loc_cFiltro = "Grupos = " + EscaparSQL(ALLTRIM(THIS.txt_4c_Grupo.Value))
        ENDIF

        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, "SigCdCli", ;
            "cursor_4c_BuscaConta", loc_cCampo, loc_cValor, "Selecao de Conta", ;
            .F., .F., loc_cFiltro)

        IF VARTYPE(loc_oBusca) = "O"
            IF !loc_oBusca.this_lAchouRegistro
                loc_oBusca.mAddColuna("Iclis", "", "Conta")
                loc_oBusca.mAddColuna("Rclis", "", "Descricao")
                loc_oBusca.Show()
            ENDIF

            IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaConta")
                THIS.txt_4c_Conta.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaConta.Iclis, ""))
                THIS.txt_4c_DConta.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaConta.Rclis, ""))
            ENDIF

            IF USED("cursor_4c_BuscaConta")
                USE IN cursor_4c_BuscaConta
            ENDIF
            loc_oBusca.Release()
        ENDIF
    ENDPROC

    *==========================================================================
    * ValidarContaLostFocus - getConta.Valid do legado. Resolve a descricao
    * (getDConta) a partir do codigo digitado, restrito ao Grupo corrente;
    * nao achando, abre o picker. getDConta so aceita digitacao quando
    * getConta esta vazio (equivalente ao getDConta.When do legado).
    *==========================================================================
    PROTECTED PROCEDURE ValidarContaLostFocus()
        LOCAL loc_cValor, loc_cDesc

        IF THIS.this_lEmLookupFiltro
            RETURN
        ENDIF

        loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_Conta.Value))
        IF loc_cValor == THIS.this_cUltimoValidarContaLostFocusValidado
            RETURN
        ENDIF
        THIS.this_lEmLookupFiltro = .T.

        IF EMPTY(loc_cValor)
            THIS.txt_4c_DConta.Value = ""
        ELSE
            loc_cDesc = THIS.ObterCampoConta("Iclis", loc_cValor, "Rclis", ALLTRIM(THIS.txt_4c_Grupo.Value))
            IF !EMPTY(loc_cDesc)
                THIS.txt_4c_DConta.Value = loc_cDesc
            ELSE
                THIS.txt_4c_DConta.Value = ""
                THIS.AbrirBuscaConta("Iclis", loc_cValor)
            ENDIF
        ENDIF

        THIS.txt_4c_DConta.Enabled = EMPTY(ALLTRIM(THIS.txt_4c_Conta.Value))

        THIS.this_cUltimoValidarContaLostFocusValidado = ALLTRIM(UPPER(THIS.txt_4c_Conta.Value))
        THIS.this_lEmLookupFiltro = .F.
    ENDPROC

    *==========================================================================
    * ValidarDContaLostFocus - getDConta.Valid do legado (busca reversa pela
    * descricao). So roda quando o campo esta habilitado (getConta vazio).
    *==========================================================================
    PROTECTED PROCEDURE ValidarDContaLostFocus()
        LOCAL loc_cValor, loc_cCodigo

        IF THIS.this_lEmLookupFiltro OR !THIS.txt_4c_DConta.Enabled
            RETURN
        ENDIF

        loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_DConta.Value))
        IF loc_cValor == THIS.this_cUltimoValidarDContaLostFocusValidado
            RETURN
        ENDIF
        THIS.this_lEmLookupFiltro = .T.

        IF EMPTY(loc_cValor)
            THIS.txt_4c_Conta.Value = ""
        ELSE
            loc_cCodigo = THIS.ObterCampoConta("Rclis", loc_cValor, "Iclis", ALLTRIM(THIS.txt_4c_Grupo.Value))
            IF !EMPTY(loc_cCodigo)
                THIS.txt_4c_Conta.Value = loc_cCodigo
            ELSE
                THIS.AbrirBuscaConta("Rclis", loc_cValor)
            ENDIF
        ENDIF

        THIS.this_cUltimoValidarDContaLostFocusValidado = ALLTRIM(UPPER(THIS.txt_4c_DConta.Value))
        THIS.this_lEmLookupFiltro = .F.
    ENDPROC

    *==========================================================================
    * ConfigurarBotoesAcao - cria os botoes de acao do legado, todos filhos
    * DIRETOS do form (o SCX nao tem container de botoes).
    *
    * O SCX legado tem CommandButton Processar / Movimento / Impressao / Excel
    * e o CommandGroup SAIDA (1 botao, Cancel = .T.). Nao existe Incluir /
    * Visualizar / Alterar / Excluir / Buscar nesta tela: ela eh de CONSULTA,
    * e inventar os botoes CRUD canonicos violaria o PILAR 1 (alem de cairem
    * em Left = 542..932, por cima dos botoes reais).
    *
    * Geometria, fonte, icone e tooltip transcritos do dump (Top = 3, 75x75,
    * Comic Sans MS 8 bold italic, PicturePosition = 13, ForeColor 90,90,90
    * sobre BackColor branco). CommandButton SOLTO com .Picture leva
    * .Themes = .T. + .DisabledPicture (CorretorAutomatico #99) - sem isso o
    * icone some quando o botao eh desabilitado; Buttons(N) DENTRO de
    * CommandGroup mantem .Themes = .F., que eh o canonico do framework.
    *
    * Os handlers de Click entram nas fases de eventos.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesAcao()

        *-- CmdProcessar (legado SIGCNTIT.CmdProcessar) - recarrega a grade
        THIS.AddObject("cmd_4c_CmdProcessar", "CommandButton")
        WITH THIS.cmd_4c_CmdProcessar
            .Top             = 3
            .Left            = 817
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Caption         = "\<Processar"
            .Picture         = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
            .PicturePosition = 13
            .Alignment       = 2
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .WordWrap        = .T.
            .AutoSize        = .F.
            .MousePointer    = 15
            .ToolTipText     = "Processamento"
        ENDWITH

        *-- CmdMovimento (legado SIGCNTIT.CmdMovimento) - abre o movimento do titulo
        THIS.AddObject("cmd_4c_CmdMovimento", "CommandButton")
        WITH THIS.cmd_4c_CmdMovimento
            .Top             = 3
            .Left            = 893
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Caption         = "\<Movimento"
            .Picture         = gc_4c_CaminhoIcones + "geral_configuracao_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "geral_configuracao_60.jpg"
            .PicturePosition = 13
            .Alignment       = 2
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .WordWrap        = .T.
            .AutoSize        = .F.
            .MousePointer    = 15
            .ToolTipText     = "Processamento"
        ENDWITH

        *-- iDoc (legado SIGCNTIT.iDoc) - impressao do documento do titulo
        THIS.AddObject("cmd_4c_IDoc", "CommandButton")
        WITH THIS.cmd_4c_IDoc
            .Top             = 3
            .Left            = 969
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Caption         = "Im\<press" + CHR(227) + "o"
            .Picture         = gc_4c_CaminhoIcones + "geral_impressora_normal_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "geral_impressora_normal_60.jpg"
            .PicturePosition = 13
            .Alignment       = 2
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .WordWrap        = .T.
            .AutoSize        = .F.
            .MousePointer    = 15
            .ToolTipText     = "Impress" + CHR(227) + "o"
        ENDWITH

        *-- btnExcel (legado SIGCNTIT.btnExcel) - exporta a grade para planilha
        THIS.AddObject("cmd_4c_BtnExcel", "CommandButton")
        WITH THIS.cmd_4c_BtnExcel
            .Top             = 3
            .Left            = 1045
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .FontBold        = .T.
            .FontItalic      = .T.
            .Caption         = "\<Excel"
            .Picture         = gc_4c_CaminhoIcones + "geral_excel_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "geral_excel_60.jpg"
            .PicturePosition = 13
            .Alignment       = 2
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .WordWrap        = .T.
            .AutoSize        = .F.
            .MousePointer    = 15
            .ToolTipText     = "Gera Excel do Resultado da Grade de T" + CHR(237) + "tulos"
        ENDWITH

        *-- SAIDA (legado SIGCNTIT.SAIDA) - CommandGroup de 1 botao com o
        *-- CANCELA (Cancel = .T., atende ao ESC). O canonico do projeto para
        *-- CommandGroup eh o prefixo cmg_4c_ (o obj_4c_ do mapeamento.json vem
        *-- do tipo nao reconhecido pelo GeradorMapeamento).
        THIS.AddObject("cmg_4c_Saida", "CommandGroup")
        WITH THIS.cmg_4c_Saida
            .Top         = 1
            .Left        = 1120
            .Width       = 84
            .Height      = 108
            .ButtonCount = 1
            .BackStyle   = 0
            .BorderStyle = 0
            .Value       = 0
            WITH .Buttons(1)
                .Top             = 2
                .Left            = 1
                .Width           = 75
                .Height          = 75
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .Caption         = "\<Sair"
                .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
                .PicturePosition = 13
                .ForeColor       = RGB(90, 90, 90)
                .BackColor       = RGB(255, 255, 255)
                .Themes          = .F.
                .WordWrap        = .T.
                .AutoSize        = .F.
                .MousePointer    = 15
                .Cancel          = .T.
                .ToolTipText     = "[ESC] Sair"
            ENDWITH
        ENDWITH

        *-- Handlers de Click dos botoes de acao (regra CLAUDE.md #8/BINDEVENT
        *-- requer metodo PUBLIC - nenhum destes leva PROTECTED).
        BINDEVENT(THIS.cmd_4c_CmdProcessar, "Click", THIS, "BtnProcessarClick")
        BINDEVENT(THIS.cmd_4c_CmdMovimento, "Click", THIS, "BtnMovimentoClick")
        BINDEVENT(THIS.cmd_4c_IDoc, "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmd_4c_BtnExcel, "Click", THIS, "BtnExcelClick")
        BINDEVENT(THIS.cmg_4c_Saida.Buttons(1), "Click", THIS, "BtnSairClick")
    ENDPROC

    *==========================================================================
    * ConfigurarPaginaLista - cria a grade de titulos (legado grdTitulos), que
    * eh a LISTA desta tela. Como o legado nao tem PageFrame, a grade eh filha
    * DIRETA do form, com a geometria do dump (Top 227 / Left 26 / 1146x428).
    *
    * Aqui entram SO as propriedades que nao dependem de dado: RecordSource,
    * ControlSource, Width das colunas e Caption dos headers ficam em
    * VincularGrade(), chamada depois que o cursor existe. Amarrar
    * ControlSource a um cursor inexistente derruba o Init e a tela nao abre
    * (CLAUDE.md regra #41).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oGrid, loc_nCol, loc_oColuna

        THIS.AddObject("grd_4c_Dados", "Grid")
        loc_oGrid = THIS.grd_4c_Dados

        WITH loc_oGrid
            .Top                = 227
            .Left               = 26
            .Width              = 1146
            .Height             = 428
            .ColumnCount        = 15
            .RowHeight          = 17
            .ScrollBars         = 3
            .FontName           = "Tahoma"
            .FontSize           = 8
            .GridLineColor      = RGB(238, 238, 238)
            .AllowAutoColumnFit = 2
            *-- Grade de consulta: sem as barras laterais de marcacao
            .RecordMark         = .F.
            .DeleteMark         = .F.
        ENDWITH

        *-- Propriedades comuns a TODAS as 15 colunas, conforme o dump:
        *-- colunas travadas (Movable/Resizable = .F.), somente leitura, e o
        *-- Text1 sem borda e sem margem sobre fundo branco.
        FOR loc_nCol = 1 TO 15
            loc_oColuna = EVALUATE("loc_oGrid.Column" + TRANSFORM(loc_nCol))
            WITH loc_oColuna
                .FontName  = "Tahoma"
                .FontSize  = 8
                .Movable   = .F.
                .Resizable = .F.
                .ReadOnly  = .T.
                .Visible   = .T.
                WITH .Header1
                    .FontName  = "Tahoma"
                    .FontSize  = 8
                    .Alignment = 2
                    .ForeColor = RGB(90, 90, 90)
                ENDWITH
                WITH .Text1
                    .FontName    = "Tahoma"
                    .FontSize    = 8
                    .BorderStyle = 0
                    .Margin      = 0
                    .ReadOnly    = .T.
                    .ForeColor   = RGB(0, 0, 0)
                    .BackColor   = RGB(255, 255, 255)
                ENDWITH
            ENDWITH
        ENDFOR

        *-- colDepto (Column14) eh a unica que o dump declara Sparse = .T.
        loc_oGrid.Column14.Sparse = .T.

        *-- AfterRowColChange do legado (grdTitulos): materializa o titulo
        *-- corrente no BO e recalcula a disponibilidade do botao Movimento.
        BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "GradeAfterRowColChange")
    ENDPROC

    *==========================================================================
    * FormatarGridLista - formatacao visual da grade. Chamada SEMPRE antes de
    * reaplicar Column.Width: o SetAll de fonte faz o VFP9 recalcular as
    * larguras para o default, entao as larguras do dump tem de vir DEPOIS
    * (CLAUDE.md regra #35c).
    *==========================================================================
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        WITH par_oGrid
            .FontName = "Tahoma"
            .FontSize = 8
        ENDWITH
    ENDPROC

    *==========================================================================
    * VincularGrade - liga a grade ao cursor_4c_Titulos (legado crTitulos) e
    * reaplica tudo o que o rebind reseta. Transcreve o bloco
    * "With Thisform.grdTitulos" do metodo atualizagrade do legado.
    *
    * ORDEM (CLAUDE.md regras #35c e #41): RecordSource -> ControlSource ->
    * formatacao de fonte -> Width -> Header1.Caption -> cores dinamicas.
    * A coluna Juros nao tem coluna no cursor: o ControlSource dela eh a
    * EXPRESSAO de calculo do legado, transcrita literalmente.
    *==========================================================================
    PROTECTED PROCEDURE VincularGrade()
        LOCAL loc_oGrid, loc_cDinForeColor, loc_cDinBackColor

        IF !USED("cursor_4c_Titulos")
            RETURN .F.
        ENDIF

        loc_oGrid = THIS.grd_4c_Dados

        loc_oGrid.RecordSource = ""
        loc_oGrid.ColumnCount  = 15
        loc_oGrid.RecordSource = "cursor_4c_Titulos"

        WITH loc_oGrid
            .Column1.ControlSource  = "cursor_4c_Titulos.Emps"
            .Column2.ControlSource  = "cursor_4c_Titulos.Titulos"
            .Column3.ControlSource  = "cursor_4c_Titulos.Emissor"
            .Column4.ControlSource  = "cursor_4c_Titulos.Vencs"
            .Column5.ControlSource  = "cursor_4c_Titulos.Valors"
            .Column6.ControlSource  = "cursor_4c_Titulos.VlPagar"
            .Column7.ControlSource  = "cursor_4c_Titulos.Moedas"
            .Column8.ControlSource  = "cursor_4c_Titulos.TitBans"
            .Column9.ControlSource  = "cursor_4c_Titulos.Dias"
            *-- Legado: Iif(Valors - ValPags = 0, 0, Round((Valors * (1 + (Juros/100))
            *-- ^ (date() - Ttod(Vencs))) - Valors, 2)) - juros compostos por dia de
            *-- atraso. TTOD aqui eh valido: Vencs eh coluna datetime vinda do SQLEXEC.
            .Column10.ControlSource = "IIF(cursor_4c_Titulos.Valors - cursor_4c_Titulos.ValPags = 0, 0, " + ;
                "ROUND((cursor_4c_Titulos.Valors * (1 + (cursor_4c_Titulos.Juros / 100)) ^ " + ;
                "(DATE() - TTOD(cursor_4c_Titulos.Vencs))) - cursor_4c_Titulos.Valors, 2))"
            .Column11.ControlSource = "cursor_4c_Titulos.UsuConfs"
            .Column12.ControlSource = "cursor_4c_Titulos.Dopcs"
            .Column13.ControlSource = "cursor_4c_Titulos.UsuAlts"
            .Column14.ControlSource = "cursor_4c_Titulos.bContas"
            .Column15.ControlSource = "cursor_4c_Titulos.rContas"
        ENDWITH

        *-- Fonte ANTES das larguras (o SetAll reseta Column.Width)
        THIS.FormatarGridLista(loc_oGrid)

        WITH loc_oGrid
            .Column1.Width  = 31
            .Column2.Width  = 76
            .Column3.Width  = 190
            .Column4.Width  = 67
            .Column5.Width  = 80
            .Column6.Width  = 80
            .Column7.Width  = 30
            .Column8.Width  = 68
            .Column9.Width  = 31
            .Column10.Width = 60
            .Column11.Width = 130
            .Column12.Width = 105
            .Column13.Width = 74
            .Column14.Width = 80
            .Column15.Width = 80

            .Column1.Header1.Caption  = "Emp"
            .Column2.Header1.Caption  = "T" + CHR(237) + "tulo"
            .Column3.Header1.Caption  = "Emissor"
            .Column4.Header1.Caption  = "Vencimento"
            .Column5.Header1.Caption  = "Valor Original"
            .Column6.Header1.Caption  = "Valor a Pagar"
            .Column7.Header1.Caption  = "Moe"
            .Column8.Header1.Caption  = "Tit. Banco"
            .Column9.Header1.Caption  = "Dias"
            .Column10.Header1.Caption = "Juros"
            .Column11.Header1.Caption = "Conferente"
            .Column12.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
            .Column13.Header1.Caption = "Originador"
            .Column14.Header1.Caption = "Departamento"
            .Column15.Header1.Caption = "Respons" + CHR(225) + "vel"
        ENDWITH

        *-- Legenda de cores do legado (cntLegenda): cancelado = vermelho,
        *-- pago = verde, conferido = fundo bege, em atraso = fundo azul claro.
        loc_cDinForeColor = "IIF(cursor_4c_Titulos.TitCancs = 1, RGB(255,0,0), " + ;
            "IIF(cursor_4c_Titulos.Valors - cursor_4c_Titulos.ValPags = 0, RGB(0,128,0), RGB(0,0,0)))"

        loc_cDinBackColor = "IIF(NOT cursor_4c_Titulos.UsuConfs = [ ], RGB(189,173,140), " + ;
            "IIF(cursor_4c_Titulos.TitCancs <> 1 AND " + ;
            "cursor_4c_Titulos.Valors - cursor_4c_Titulos.ValPags <> 0 AND " + ;
            "cursor_4c_Titulos.Vencs < DATE(), RGB(207,241,241), RGB(255,255,255)))"

        WITH loc_oGrid
            .SetAll("DynamicForeColor", loc_cDinForeColor, "Column")
            .SetAll("DynamicBackColor", loc_cDinBackColor, "Column")
        ENDWITH

        *-- Popular o cursor NAO repinta a grade sozinho (CLAUDE.md regra #21a):
        *-- o legado fecha com Go Top + Refresh, e sem isso a grade fica
        *-- visualmente vazia com o cursor cheio.
        GO TOP IN cursor_4c_Titulos
        loc_oGrid.Refresh()

        RETURN .T.
    ENDPROC

    *==========================================================================
    * FormParaBO - copia os FILTROS da tela (Vencimento/Originador/
    * Responsavel/Departamento/Grupo/Conta/Descricao da conta/Digito da
    * classe) para as propriedades de filtro do BO, ANTES de qualquer busca.
    *
    * Sem este passo, BuscarTitulos() rodaria sempre com as propriedades no
    * estado em que CREATEOBJECT("SigCnTitBO") as inicializa ({} / ""),
    * ignorando tudo o que o usuario digitou nos filtros - a grade sempre
    * devolveria o mesmo resultado (so pelo periodo default), nao importa o
    * que o usuario preenchesse em Originador/Responsavel/Departamento/
    * Grupo/Conta. Chamado pelo funil unico CarregarLista(), nunca pelos
    * handlers de Click direto (regra #40/#41 - a sincronizacao mora no
    * funil, nao em cada caller).
    *
    * NAO ha BOParaForm() correspondente: diferente do padrao CRUD (onde o
    * BO guarda o registro carregado e o form espelha de volta os campos),
    * aqui os filtros SO existem na tela - a BO nunca "possui" um estado de
    * filtro persistido para refletir de volta, e os defaults de abertura
    * (periodo de vencimento, Originador = usuario logado) ja sao escritos
    * DIRETO nos controles por ConfigurarPaginaDados(), uma unica vez.
    *==========================================================================
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_oBO
        loc_oBO = THIS.this_oBusinessObject

        IF VARTYPE(loc_oBO) != "O"
            RETURN
        ENDIF

        loc_oBO.this_dDataInicial  = ConverterParaData(THIS.txt_4c_Dt_inicial.Value)
        loc_oBO.this_dDataFinal    = ConverterParaData(THIS.txt_4c_Dt_final.Value)
        loc_oBO.this_cUsuario      = ALLTRIM(THIS.txt_4c_TxtUsuario.Value)
        loc_oBO.this_cResponsavel  = ALLTRIM(THIS.txt_4c_TxtUsuResp.Value)
        loc_oBO.this_cDepartamento = ALLTRIM(THIS.txt_4c_TxtDptResp.Value)
        loc_oBO.this_cGrupo        = ALLTRIM(THIS.txt_4c_Grupo.Value)
        loc_oBO.this_cConta        = ALLTRIM(THIS.txt_4c_Conta.Value)
        loc_oBO.this_cDescConta    = ALLTRIM(THIS.txt_4c_DConta.Value)
        loc_oBO.this_nDigitoClasse = IIF(VARTYPE(THIS.txt_4c_Class3.Value) = "N", ;
            THIS.txt_4c_Class3.Value, VAL(THIS.txt_4c_Class3.Value))
    ENDPROC

    *==========================================================================
    * CarregarLista - funil UNICO de carga da grade (legado: metodo
    * atualizagrade). Copia os filtros da tela para o BO (FormParaBO) e manda
    * executar a UNION SigMvCpv + SigMvCcr com os filtros correntes, religando
    * a grade ao cursor resultante.
    *
    * PUBLIC de proposito: o harness de teste chama THIS.oForm.CarregarLista()
    * de FORA da classe (CLAUDE.md regra #3).
    *==========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Objeto de neg" + CHR(243) + "cio n" + CHR(227) + ;
                        "o dispon" + CHR(237) + "vel.", "Erro em CarregarLista")
            ELSE
                THIS.FormParaBO()
                *-- O BO resolve sozinho a lista de empresas com acesso
                *-- (CapturarEmpresasAcesso) quando ela ainda nao foi montada.
                IF THIS.this_oBusinessObject.BuscarTitulos()
                    loc_lSucesso = THIS.VincularGrade()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em CarregarLista")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * GradeAfterRowColChange - AfterRowColChange do legado (grdTitulos).
    * Materializa o titulo da linha corrente no BO (equivalente ao bloco
    * "lcEmpr = crTitulos.Emps / ..." repetido no legado) e recalcula se o
    * botao Movimento deve ficar habilitado, cacheando o caso identificado em
    * THIS.this_nCasoMovimento para BtnMovimentoClick reusar sem reconsultar.
    *
    * PUBLIC: exigido por BINDEVENT (CLAUDE.md regra #3); recebe o parametro
    * do evento mesmo sem usa-lo (a leitura eh sempre da linha CORRENTE).
    *==========================================================================
    PROCEDURE GradeAfterRowColChange(par_nColIndex)
        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN
        ENDIF

        THIS.this_oBusinessObject.CarregarDoCursor("cursor_4c_Titulos")

        THIS.this_nCasoMovimento = THIS.this_oBusinessObject.ObterCasoMovimento( ;
            THIS.this_oBusinessObject.this_cEmps, THIS.this_oBusinessObject.this_cDopes, ;
            THIS.this_oBusinessObject.this_nNumes, THIS.this_oBusinessObject.this_cDopcs, ;
            THIS.this_oBusinessObject.this_nNumcs, THIS.this_oBusinessObject.this_cVOpers, ;
            THIS.this_oBusinessObject.this_nNopers)

        THIS.cmd_4c_CmdMovimento.Enabled = (THIS.this_nCasoMovimento > 0)
    ENDPROC

    *==========================================================================
    * BtnProcessarClick - CmdProcessar.Click do legado: so recarrega a grade
    * se o periodo de vencimento (Dt_inicial/Dt_final) estiver preenchido.
    *==========================================================================
    PROCEDURE BtnProcessarClick()
        IF EMPTY(THIS.txt_4c_Dt_inicial.Value) OR EMPTY(THIS.txt_4c_Dt_final.Value)
            MsgAviso("Favor informar o Vencimento.", "Aten" + CHR(231) + CHR(227) + "o")
            RETURN
        ENDIF

        THIS.CarregarLista()
    ENDPROC

    *==========================================================================
    * BtnMovimentoClick - CmdMovimento.Click do legado: abre a tela que
    * "anexou" o titulo corrente, conforme o caso identificado pela ultima
    * GradeAfterRowColChange() (cacheado em THIS.this_nCasoMovimento, mesma
    * ordem de prioridade do Case legado - SigCnTitBO.ObterCasoMovimento).
    *
    * Formpgr/Formsigmvcab/Formlch (casos 1/2/4) foram migrados como
    * cadastros CRUD genericos e seu Init() nao aceita parametros - abrem na
    * Lista, sem navegar direto ao registro que o legado abriria. FormPgb/
    * FormSigMvExp/FormSigMvPdt (casos 2-sem-acesso/5/6) aceitam os mesmos
    * parametros do "Do Form" legado e navegam direto ao registro.
    *
    * O caso 3 (acesso liberado por operacao) abriria SigPgTit no legado, que
    * ainda nao foi migrada - mensagem honesta em vez de tela quebrada.
    *
    * O WExist('FORM_') do legado (impede abrir SigMvCab com outra tela de
    * Movimentacao de Estoque ja aberta) usa convencao de nome de janela que
    * o sistema novo nao tem - omitido.
    *==========================================================================
    PROCEDURE BtnMovimentoClick()
        LOCAL loc_oForm, loc_oErro, loc_oBO

        IF !THIS.cmd_4c_CmdMovimento.Enabled
            RETURN
        ENDIF

        loc_oBO   = THIS.this_oBusinessObject
        loc_oForm = .NULL.

        TRY
            DO CASE
            CASE THIS.this_nCasoMovimento = 1
                *-- Ja gerou pagamento/recebimento (SigCdPgr)
                loc_oForm = CREATEOBJECT("Formpgr")

            CASE THIS.this_nCasoMovimento = 2
                *-- Ja gerou lancamento de estoque (SigMvCab)
                IF fChecaAcesso("SIGOPIND", "ALTMOV")
                    loc_oForm = CREATEOBJECT("Formsigmvcab")
                    THIS.cmd_4c_CmdMovimento.Enabled = .F.
                ELSE
                    loc_oForm = CREATEOBJECT("FormSigMvExp", loc_oBO.this_cDopes, "C", ;
                        loc_oBO.this_nNumes, loc_oBO.this_cEmps, .T.)
                ENDIF

            CASE THIS.this_nCasoMovimento = 3
                *-- Acesso liberado por operacao - destino legado SigPgTit
                MsgAviso("Tela de Baixa de T" + CHR(237) + "tulos (SigPgTit) ainda n" + CHR(227) + ;
                    "o foi migrada.", "Indispon" + CHR(237) + "vel")

            CASE THIS.this_nCasoMovimento = 4
                *-- Cheque emitido para a operacao (SigCqChm)
                loc_oForm = CREATEOBJECT("Formlch")

            CASE THIS.this_nCasoMovimento = 5
                *-- Lancamento de contabilidade (SigPrCtb)
                loc_oForm = CREATEOBJECT("FormPgb", loc_oBO.this_cEmps, loc_oBO.this_cDopes, loc_oBO.this_nNumes)

            CASE THIS.this_nCasoMovimento = 6
                *-- Necessidade de caixa (SigCdNec)
                loc_oForm = CREATEOBJECT("FormSigMvPdt", loc_oBO.this_cDopes, "C", ;
                    loc_oBO.this_nNumes, loc_oBO.this_cEmps, .T.)
            ENDCASE
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BtnMovimentoClick")
            loc_oForm = .NULL.
        ENDTRY

        *-- Show() FORA do TRY (CLAUDE.md regra #29): form filho modal
        *-- bloqueia, e erro de runtime dentro dele nao pode derrubar esta
        *-- referencia local e fechar FormSigCnTit sozinho.
        IF VARTYPE(loc_oForm) = "O"
            loc_oForm.Show()
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnImprimirClick - iDoc.Click do legado: abre a impressao do documento
    * do titulo corrente (FormSigReIdt), exigindo Emps/Dopcs/Numcs validos.
    *==========================================================================
    PROCEDURE BtnImprimirClick()
        LOCAL loc_oForm, loc_oErro, loc_oBO

        loc_oBO = THIS.this_oBusinessObject

        IF VARTYPE(loc_oBO) != "O" OR EMPTY(loc_oBO.this_cEmps) OR ;
                EMPTY(loc_oBO.this_cDopcs) OR loc_oBO.this_nNumcs = 0
            RETURN
        ENDIF

        loc_oForm = .NULL.
        TRY
            loc_oForm = CREATEOBJECT("FormSigReIdt", THIS, loc_oBO.this_cEmps, ;
                loc_oBO.this_cDopcs, loc_oBO.this_cTitulos, loc_oBO.this_nNumcs, "")
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em BtnImprimirClick")
            loc_oForm = .NULL.
        ENDTRY

        IF VARTYPE(loc_oForm) = "O"
            loc_oForm.Show()
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnExcelClick - btnExcel.Click do legado: exporta a grade corrente para
    * planilha (XLS) ou texto delimitado, conforme a extensao escolhida no
    * dialogo de salvar (PUTFILE() eh o equivalente nativo do PutFile legado).
    * A gravacao real (COPY TO) fica em SigCnTitBO.ExportarParaExcel().
    *==========================================================================
    PROCEDURE BtnExcelClick()
        LOCAL loc_cArquivo, loc_oBO

        loc_oBO = THIS.this_oBusinessObject

        IF VARTYPE(loc_oBO) != "O" OR !USED("cursor_4c_Titulos") OR RECCOUNT("cursor_4c_Titulos") = 0
            MsgAviso("N" + CHR(227) + "o h" + CHR(225) + " dados para exportar.", ;
                "Aten" + CHR(231) + CHR(227) + "o")
            RETURN
        ENDIF

        loc_cArquivo = PUTFILE("Nome da Planilha", "", "XLS;TXT")
        IF EMPTY(loc_cArquivo)
            RETURN
        ENDIF

        IF !fVerificaPasta(loc_cArquivo, 2)
            MsgErro("Falha na Gera" + CHR(231) + CHR(227) + "o da Planilha. Verifique o Diret" + ;
                CHR(243) + "rio.", "Gera" + CHR(231) + CHR(227) + "o de Planilha")
            RETURN
        ENDIF

        IF loc_oBO.ExportarParaExcel(loc_cArquivo)
            MsgInfo("Planilha Gerada Com Sucesso", "Gera" + CHR(231) + CHR(227) + "o de Planilha")
        ELSE
            *-- ExportarParaExcel ja exibe o MsgErro tecnico no CATCH dele
            *-- (this_cMensagemErro preenchido); so avisar aqui se NAO exibiu.
            IF EMPTY(loc_oBO.this_cMensagemErro)
                MsgErro("Falha na Gera" + CHR(231) + CHR(227) + "o da Planilha. Verifique o Diret" + ;
                    CHR(243) + "rio.", "Gera" + CHR(231) + CHR(227) + "o de Planilha")
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * BtnSairClick - SAIDA.CANCELA.Click do legado: fecha a tela.
    *==========================================================================
    PROCEDURE BtnSairClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    * AplicarOrdemTabulacao - reproduz o TabIndex do dump legado.
    *
    * Roda como ULTIMO passo da montagem, depois de TODO AddObject: o VFP9
    * limita o TabIndex ao numero de controles ja existentes no container,
    * entao atribuir junto com a criacao de cada controle deixaria os indices
    * altos silenciosamente achatados.
    *==========================================================================
    PROTECTED PROCEDURE AplicarOrdemTabulacao()
        *-- Bloco de filtros (TabIndex 1..18 do dump). lbl_4c_Label2 e
        *-- txt_4c_TxtEmissor (6 e 7) tambem recebem o indice do legado mesmo
        *-- ocultos: Visible = .F. ja os tira da navegacao, e manter o numero
        *-- evita renumerar o resto quando o filtro for reativado.
        THIS.lbl_4c_Label1.TabIndex        = 1
        THIS.lbl_4c_Say1.TabIndex          = 2
        THIS.txt_4c_Dt_inicial.TabIndex    = 3
        THIS.lbl_4c_Say2.TabIndex          = 4
        THIS.txt_4c_Dt_final.TabIndex      = 5
        THIS.lbl_4c_Label2.TabIndex        = 6
        THIS.txt_4c_TxtEmissor.TabIndex    = 7
        THIS.lbl_4c_Label7.TabIndex        = 8
        THIS.txt_4c_TxtUsuario.TabIndex    = 9
        THIS.lbl_4c_Label8.TabIndex        = 10
        THIS.txt_4c_TxtUsuResp.TabIndex    = 11
        THIS.lbl_4c_Label10.TabIndex       = 12
        THIS.txt_4c_TxtDptResp.TabIndex    = 13
        THIS.lbl_4c_Label3.TabIndex        = 14
        THIS.txt_4c_Grupo.TabIndex         = 15
        THIS.txt_4c_Conta.TabIndex         = 16
        THIS.txt_4c_DConta.TabIndex        = 17
        *-- Get_class3 compartilha o ultimo indice do bloco: o campo nasce
        *-- Enabled = .F. (regra do When = Return .F. do legado) e nunca
        *-- entra na navegacao por TAB de verdade.
        THIS.txt_4c_Class3.TabIndex        = 17
        THIS.cnt_4c_Legenda.TabIndex       = 18

        THIS.cmd_4c_CmdProcessar.TabIndex  = 19
        THIS.cmd_4c_BtnExcel.TabIndex      = 20
        THIS.cmd_4c_IDoc.TabIndex          = 21
        THIS.cmg_4c_Saida.TabIndex         = 22
        THIS.grd_4c_Dados.TabIndex         = 23
        *-- CmdMovimento compartilha o TabIndex 19 com CmdProcessar no dump;
        *-- aplicado por ultimo para ficar imediatamente apos ele.
        THIS.cmd_4c_CmdMovimento.TabIndex  = 19
    ENDPROC

    *==========================================================================
    * TornarControlesVisiveis - torna todos os controles visiveis
    * recursivamente (Pages de PageFrame + Controls de Container).
    *
    * EXCECAO: os controles que o SCX legado declara Visible = .F. NAO podem
    * ser ligados aqui - o Visible = .T. generico RESSUSCITARIA um filtro que
    * o legado esconde. Hoje sao o rotulo e a caixa do filtro EMISSOR, cujo
    * Valid esta inteiro comentado (*!*) no dump e que o atualizagrade nem le -
    * sao controles folha, mas se um dia o oculto-por-design for um CONTAINER,
    * a recursao PARA nele: forcar Visible nos filhos de um container ainda
    * oculto ressuscitaria o mesmo filtro, so que por dentro.
    *==========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_i, loc_oControl, loc_nP, loc_lOcultoPorDesign

        FOR loc_i = 1 TO par_oContainer.ControlCount
            loc_oControl = par_oContainer.Controls(loc_i)
            IF VARTYPE(loc_oControl) = "O"
                loc_lOcultoPorDesign = INLIST(UPPER(loc_oControl.Name), ;
                    "LBL_4C_LABEL2", "TXT_4C_TXTEMISSOR")

                IF PEMSTATUS(loc_oControl, "Visible", 5) AND !loc_lOcultoPorDesign
                    loc_oControl.Visible = .T.
                ENDIF
                IF !loc_lOcultoPorDesign AND UPPER(loc_oControl.BaseClass) = "PAGEFRAME"
                    FOR loc_nP = 1 TO loc_oControl.PageCount
                        THIS.TornarControlesVisiveis(loc_oControl.Pages(loc_nP))
                    ENDFOR
                ENDIF
                IF !loc_lOcultoPorDesign AND PEMSTATUS(loc_oControl, "ControlCount", 5) AND loc_oControl.ControlCount > 0
                    THIS.TornarControlesVisiveis(loc_oControl)
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *==========================================================================
    * Destroy - libera o Business Object e os cursores abertos pelo form
    *==========================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF
        IF USED("cursor_4c_Titulos")
            USE IN cursor_4c_Titulos
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE
