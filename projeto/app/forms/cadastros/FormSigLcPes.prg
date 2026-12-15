*==============================================================================
* FormSigLcPes.prg - Formulario de Pesagem
* Migrado de: SIGLCPES.SCX (frmcadastro)
*
* FASE 3/8 - Form: Estrutura Base
*   - DEFINE CLASS com propriedades visuais (PILAR 1) e de estado
*   - Init() / InicializarForm() (cria SigLcPesBO, monta o PageFrame)
*   - ConfigurarPageFrame() com Page1 (Lista) e Page2 (Dados), Top=-29
*   - Containers principais VAZIOS: cnt_4c_Cabecalho (nas duas paginas -
*     CLAUDE.md regra #11), cnt_4c_Botoes (Page1) e cnt_4c_BotoesAcao
*     (Page2) - botoes/grid/campos entram nas proximas fases.
*   - Destroy()
*
* FASE 4/8 - Form: Grid e Botoes CRUD (Page1)
*   - cnt_4c_Botoes recebe os 5 botoes CRUD (Incluir/Visualizar/Alterar/
*     Excluir/Buscar - legado: Grupo_op.Inserir/Consultar/Alterar/Excluir/
*     procurar), layout canonico do framework (CLAUDE.md regra #10).
*   - cnt_4c_Saida + cmd_4c_Encerrar (canonico - regra #10; o legado tem
*     Grupo_Saida.SAIR em posicao propria, IGNORADA de proposito).
*   - grd_4c_Lista: a Pagina Lista do legado NAO lista os itens de
*     SigCdPsi (entidade do BO) e sim as SESSOES de pesagem (SigCdPsc) -
*     a grade e as colunas vem do AddCursor/pColuna do Init legado
*     (CLAUDE.md regra #35), nao do BO. Colunas: Codigos/Datas/Grupos/
*     Contas, filtradas por Emps+periodo (regra #35a). Os campos de
*     filtro (Cnt_periodo: Dt_inicial/Dt_final/Get_cd_empresa) entram na
*     Fase 5/6 - por ora CarregarLista() usa os mesmos defaults do Init
*     legado (Date()/Date()/empresa logada).
*   - CarregarLista() e AlternarPagina() PUBLIC (regra #3 - chamados
*     direto por TesteAutomatico/BINDEVENT futuro).
*   - Sem BINDEVENT dos botoes ainda: os handlers (BtnIncluirClick etc.)
*     pertencem a Fase 7/8 - bind "adiantado" para metodo inexistente
*     estoura no proprio BINDEVENT() e derruba o InicializarForm.
*
* FASE 5/8 - Form: Campos Principais (Page2 - Parte 1)
*   - Primeira metade dos campos de cabecalho da sessao de pesagem
*     (legado: Say2/getCodigos, Say3/getDatas, Say1/getCdGrupo/getDsGrupo,
*     lbl_estoque/getCdConta/getDsConta) - visual apenas (Top compensado
*     +29 - regra #11). Esses campos sao ligados a crSigCdPsc (cabecalho
*     da SESSAO de pesagem), nao ao SigLcPesBO (que modela os ITENS,
*     SigCdPsi) - lookups (SigCdGcr/SigCdCli) e o carregamento real do
*     cabecalho entram nas proximas fases.
*
* FASE 6/8 - Form: Campos Restantes e Lookups (Page2 - Parte 2)
*   - Lookups COMPLETOS para Grupo (SigCdGcr, filtro gerbals=1 - legado:
*     getCdGrupo.Valid/getDsGrupo.Valid) e Conta (SigCdCli - legado:
*     getCdConta.Valid/getDsConta.Valid, SEM filtro: o "GerBals" que o
*     legado passa em laFiltro para SigCdCli NAO existe nessa tabela no
*     schema canonico - manter o filtro quebraria a consulta; omitido de
*     proposito). BINDEVENT em LostFocus (regra #47 - o legado valida no
*     Valid/ao sair do campo, nunca a cada tecla), com guarda de valor-
*     nao-mudou (regra #45) e de reentrancia (regra #37).
*   - Ultimos campos de cabecalho da sessao (legado: Label3+GetOP "O.P.",
*     Label2+getPesoFab "Peso") - estrutura visual; a validacao de O.S.
*     (encadeamento SigPdMvf/SigCdNec/SigCdOpd) e a integracao com a
*     balanca (controle "Balanca" - hardware serial, sem equivalente
*     portavel) ficam para Fase 7/8 (eventos) ou ausentes de proposito,
*     como outras integracoes de hardware do legado (CLAUDE.md: funcoes
*     "nao portadas").
*   - Label1 "Itens da Pesagem" + grd_4c_Itens (fwgrade1 no legado): grid
*     de edicao em memoria dos itens da sessao, ligado a cursor_4c_Itens
*     (cursor local, equivalente ao xPesaI legado - NAO e SQL, por isso
*     pode ser criado aqui, ao contrario do cursor_4c_Dados de Page1 -
*     regra #41). Colunas/ordem/headers transcritos do fwgrade1.montagrades
*     do legado (Produto/Quantidade/Peso/Tipo Material/N.O.S./Observacao/
*     Usuario - ColumnOrder customizado). Valid de cada coluna (lookup de
*     produto/tipo de operacao, cadeia de validacao de O.S.) fica para
*     Fase 7/8 - aqui so a estrutura (regra #46: a lookup de celula vai no
*     Valid do TextBox da coluna, nunca em AfterRowColChange).
*   - btnExcluir (legado: "Apaga Tudo" - limpa a grade de itens) - criado
*     aqui visualmente; o Click fica para Fase 7/8.
*   - cnt_4c_BotoesAcao recebe cmd_4c_Confirmar/cmd_4c_Cancelar (layout
*     canonico do framework - docs/framework_frmcadastro_layout.md).
*
* FASE 7/8 - Form: Eventos Principais (Botoes CRUD da Pagina Lista)
*   - BtnIncluirClick/BtnVisualizarClick/BtnAlterarClick/BtnExcluirClick
*     (PUBLIC - regra #17) + BINDEVENT no Click dos 4 botoes correspondentes
*     de cnt_4c_Botoes (cmd_4c_Buscar/procurar fica para a Fase 8/8).
*   - Transcritos de Pagina.Lista.Grupo_op.Click (CommandGroup de 5 opcoes
*     do legado: Inserir=1/Consultar=2/Alterar=3/Excluir=4/procurar=5), via
*     o nucleo comum ProcessarOpcaoCrud(): exige sessao selecionada na
*     grade para Alterar/Excluir/Visualizar; bloqueia Alterar/Excluir por
*     Fechamento de Balanco (ProcBals) e por periodo contra SigCdFcx+
*     SigCdPac.ndFechas (formula do legado transcrita literal - regra #17);
*     aplica o touch-lock otimista (UpDate SigCdPsc Set NumBals=NumBals);
*     carrega os itens da sessao (CarregarItensSessao - SigCdPsi+SigCdPro,
*     cursor temporario + ZAP + APPEND, regra #34) e o cabecalho
*     (CarregarCabecalhoSessao - Codigos/Datas/Grupo/Conta + descricoes via
*     SigCdGcr/SigCdCli); navega para a Pagina Dados.
*   - INCLUIR reserva Codigos (fGerUniqueKey) e cidchaves (fUniqueIds) da
*     NOVA sessao (this_nCodigoSessao/this_cCidchavesSessao) - consumidos
*     pelo INSERT de SigCdPsc em BtnSalvarClick (Fase 8/8); se o usuario
*     cancelar, a Fase 8/8 devolve o numero com fCanUniqueKey (legado:
*     Grupo_Salva.Cancelar.Click).
*   - NAO inclui (ficam para a Fase 8/8, por fora do escopo desta fase):
*     BtnBuscarClick (procurar), BtnSalvarClick/BtnCancelarClick (Grupo_
*     Salva - persistencia real de SigCdPsc/SigCdPsi), Valid das colunas do
*     grid de itens (regra #46 - lookup de produto/tipo, cadeia de O.S.),
*     GetOP/getPesoFab, FormParaBO/BOParaForm, AjustarBotoesPorModo.
*   - CProAnt (legado: ultimo produto usado, default da 1a linha em branco
*     da grade - vem de SigCdPam.Ouros) NAO portado: SigCdPam eh config. de
*     balanca serial, fora de escopo (ver Fase 6/8) - a linha em branco sai
*     com Cpros vazio, usuario digita/busca o produto normalmente.
*==============================================================================

DEFINE CLASS FormSigLcPes AS FormBase

    *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Caption EXATO do original)
    Height      = 600
    Width       = 1000
    Caption     = "Pesagem"
    AutoCenter  = .T.
    ShowWindow  = 1
    WindowType  = 1
    ControlBox  = .F.
    TitleBar    = 0
    Themes      = .F.
    BorderStyle = 2

    *-- Propriedades de estado
    this_oBusinessObject = .NULL.
    this_cModoAtual       = "LISTA"

    *-- Guardas dos lookups de Grupo/Conta (regra #37 reentrancia, #45 valor-nao-mudou)
    this_lEmLookupGrupo = .F.
    this_cUltimoCdGrupo = ""
    this_cUltimoDsGrupo = ""
    this_lEmLookupConta = .F.
    this_cUltimoCdConta = ""
    this_cUltimoDsConta = ""

    *-- Grade de itens: ultimo produto escolhido (legado: ThisForm.CProAnt -
    *-- a linha nova nasce ja com ele) e o valor que a celula Produto tinha ao
    *-- receber o foco (legado: ThisForm.AntPro, usado no LostFocus para
    *-- limpar Usuars quando o produto muda). this_lEmLookupProduto eh a
    *-- guarda de reentrancia do picker (regra #37): ele eh MODAL, tira o foco
    *-- da celula e redispararia o proprio Valid.
    this_cProdutoAnterior  = ""
    this_cProdutoAoEntrar  = ""
    this_lEmLookupProduto  = .F.

    *-- Estado da sessao de pesagem (SigCdPsc) em edicao na Pagina Dados
    *-- (legado: crSigCdPsc/ThisForm.pEmps). O item (SigLcPesBO/SigCdPsi) e o
    *-- cabecalho da sessao (SigCdPsc) sao entidades DIFERENTES - ver nota de
    *-- CarregarLista(). this_nCodigoSessao/this_cCidchavesSessao sao
    *-- reservados em BtnIncluirClick (legado: Grupo_op.Click - fGerUniqueKey/
    *-- fUniqueIds) e consumidos pelo INSERT de SigCdPsc em BtnSalvarClick
    *-- (Fase 8/8).
    this_nCodigoSessao    = 0
    this_cCidchavesSessao = ""
    this_cEmpsSessao      = ""

    *-- "Ant*" do legado (ThisForm.AntDtIni/AntDtFin/AntEmpr) - ultimo filtro
    *-- usado para popular cursor_4c_Dados; compara no LostFocus de Dt_final
    *-- (legado) para so reconsultar quando o filtro de fato mudou.
    this_dUltimoDtIni     = {}
    this_dUltimoDtFin     = {}
    this_cUltimoEmpFiltro = ""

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
            THIS.this_oBusinessObject = CREATEOBJECT("SigLcPesBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SigLcPesBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSigLcPes.InicializarForm")
            ELSE
                THIS.ConfigurarPageFrame()
                THIS.pgf_4c_Paginas.Visible   = .T.
                THIS.pgf_4c_Paginas.ActivePage = 1
                THIS.this_cModoAtual = "LISTA"

                IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                    THIS.CarregarLista()
                ENDIF

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inicializar FormSigLcPes:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcPes.InicializarForm")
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
    * ConfigurarPaginaLista - Configura Page1: cabecalho (faixa cinza), os
    * 5 botoes CRUD (cnt_4c_Botoes), o Encerrar (cnt_4c_Saida) e o Grid de
    * listagem (grd_4c_Lista) - ver nota de CarregarLista() sobre a origem
    * dos dados da grade.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Container Cabecalho (cntSombra no legado) - CLAUDE.md regra #11
        loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
        WITH loc_oPagina.cnt_4c_Cabecalho
            .Top         = 29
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

        *-- Container Botoes CRUD (Grupo_op no legado)
        *-- (layout canonico do framework: Left=542, Width=390, Height=85)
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

        *-- Botao Incluir (legado: Grupo_op.Inserir, Left=5)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Incluir", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir
            .Caption         = "Incluir"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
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

        *-- Botao Visualizar (legado: Grupo_op.Consultar, Left=80)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
            .Caption         = "Visualizar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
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

        *-- Botao Alterar (legado: Grupo_op.Alterar, Left=155)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
            .Caption         = "Alterar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 155
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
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

        *-- Botao Excluir (legado: Grupo_op.Excluir, Left=230)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
            .Caption         = "Excluir"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 230
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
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

        *-- Botao Buscar (legado: Grupo_op.procurar, Left=305)
        loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
            .Caption         = "Buscar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 305
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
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

        *-- Container Saida - PADRAO CANONICO (CLAUDE.md regra #10),
        *-- prevalece sobre o legado (Grupo_Saida.SAIR em posicao propria)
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

        loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
        WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
            .Caption         = "Encerrar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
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

        *-- Container de filtro (legado: Cnt_periodo) - Empresa + Periodo que
        *-- alimentam CarregarLista()/BtnBuscarClick (regra #35a). Posicao do
        *-- dump (Top=87,Left=12,Width=371,Height=36) + compensacao +29.
        loc_oPagina.AddObject("cnt_4c_Periodo", "Container")
        WITH loc_oPagina.cnt_4c_Periodo
            .Top       = 116
            .Left      = 12
            .Width     = 371
            .Height    = 36
            .BackStyle = 0
            .Visible   = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Periodo.AddObject("lbl_4c_Empresa", "Label")
        WITH loc_oPagina.cnt_4c_Periodo.lbl_4c_Empresa
            .Caption   = "\<Empresa : "
            .Top       = 9
            .Left      = 10
            .Width     = 58
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- Get_cd_empresa (legado: default = _Empr -> go_4c_Sistema.cCodEmpresa)
        loc_oPagina.cnt_4c_Periodo.AddObject("txt_4c_CdEmpresa", "TextBox")
        WITH loc_oPagina.cnt_4c_Periodo.txt_4c_CdEmpresa
            .Top           = 6
            .Left          = 71
            .Width         = 35
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .Format        = "!"
            .MaxLength     = 3
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .Value         = go_4c_Sistema.cCodEmpresa
            .Visible       = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Periodo.AddObject("lbl_4c_Periodo", "Label")
        WITH loc_oPagina.cnt_4c_Periodo.lbl_4c_Periodo
            .Caption   = "\<Per" + CHR(237) + "odo : "
            .Top       = 9
            .Left      = 123
            .Width     = 58
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Periodo.AddObject("txt_4c_DtInicial", "TextBox")
        WITH loc_oPagina.cnt_4c_Periodo.txt_4c_DtInicial
            .Top           = 6
            .Left          = 182
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .Value         = DATE()
            .Visible       = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Periodo.AddObject("lbl_4c_A", "Label")
        WITH loc_oPagina.cnt_4c_Periodo.lbl_4c_A
            .Caption   = "a"
            .Top       = 9
            .Left      = 267
            .Width     = 10
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.cnt_4c_Periodo.AddObject("txt_4c_DtFinal", "TextBox")
        WITH loc_oPagina.cnt_4c_Periodo.txt_4c_DtFinal
            .Top           = 6
            .Left          = 280
            .Width         = 80
            .Height        = 23
            .FontName      = "Tahoma"
            .FontSize      = 8
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .Value         = DATE()
            .Visible       = .T.
        ENDWITH

        *-- Cadeia LostFocus do legado (Get_cd_empresa.LostFocus -> foca
        *-- Dt_inicial; Dt_inicial.LostFocus -> foca Dt_final; Dt_final.
        *-- LostFocus -> reconsulta SE o filtro mudou e volta o foco pra grade)
        BINDEVENT(loc_oPagina.cnt_4c_Periodo.txt_4c_CdEmpresa, "LostFocus", THIS, "CdEmpresaLostFocus")
        BINDEVENT(loc_oPagina.cnt_4c_Periodo.txt_4c_DtInicial, "LostFocus", THIS, "DtInicialLostFocus")
        BINDEVENT(loc_oPagina.cnt_4c_Periodo.txt_4c_DtFinal, "LostFocus", THIS, "DtFinalLostFocus")

        *-- Grid de listagem das sessoes de pesagem (legado: Pagina.Lista.Grade)
        *-- ColumnCount/RecordSource/ControlSource entram em CarregarLista()
        *-- (regra #41 - o cursor ainda nao existe aqui).
        loc_oPagina.AddObject("grd_4c_Lista", "Grid")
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

        *-- BINDEVENT dos 4 botoes CRUD principais (legado: Grupo_op.Click,
        *-- opcoes 1/2/3/4 - Inserir/Consultar/Alterar/Excluir). cmd_4c_Buscar
        *-- (opcao 5/procurar) fica para a Fase 8/8 (regra: nao fazer BINDEVENT
        *-- para metodo ainda inexistente - estoura no proprio BINDEVENT()).
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")

        *-- Fase 8/8: opcao 5/procurar (Grupo_op) e Encerrar (cnt_4c_Saida)
        BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
        BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * ConfigurarPaginaDados - Configura Page2: cabecalho (identico ao da
    * pagina Lista - CLAUDE.md regra #11), a primeira metade dos campos de
    * cabecalho da sessao (Codigo/Data/Grupo/Conta - Fase 5/8) e o
    * container de botoes de acao (cnt_4c_BotoesAcao), ainda VAZIO -
    * restante dos campos, grid de itens e botoes entram na Fase 6/8.
    *===========================================================================
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

        *-- Cabecalho cinza (identico ao da pagina Lista - regra #11)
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

        *-- Campos principais - Parte 1/2 (CLAUDE.md regra #41: sem
        *-- ControlSource direto para cursor_4c_Dados aqui - o cursor so
        *-- existe depois de CarregarLista(). Estes campos pertencem ao
        *-- cabecalho da SESSAO (crSigCdPsc), nao ao SigLcPesBO (SigCdPsi) -
        *-- FormParaBO/BOParaForm e o carregamento real entram depois.

        *-- Campo Codigo (legado: Say2 + getCodigos, ControlSource=crSigCdPsc.codigos)
        loc_oPagina.AddObject("lbl_4c_Codigo", "Label")
        WITH loc_oPagina.lbl_4c_Codigo
            .Caption   = "C" + CHR(243) + "digo :"
            .Top       = 136
            .Left      = 82
            .Width     = 42
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Codigos", "TextBox")
        WITH loc_oPagina.txt_4c_Codigos
            .Top           = 132
            .Left          = 134
            .Width         = 79
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 8
            .InputMask     = "999,999"
            .MaxLength     = 7
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .Value         = 0
            .Visible       = .T.
        ENDWITH

        *-- Campo Data (legado: Say3 + getDatas, ControlSource=crSigCdPsc.datas)
        loc_oPagina.AddObject("lbl_4c_Data", "Label")
        WITH loc_oPagina.lbl_4c_Data
            .Caption   = "Data :"
            .Top       = 136
            .Left      = 385
            .Width     = 32
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_Datas", "TextBox")
        WITH loc_oPagina.txt_4c_Datas
            .Top           = 132
            .Left          = 426
            .Width         = 79
            .Height        = 25
            .FontName      = "Tahoma"
            .FontSize      = 8
            .MaxLength     = 10
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .Value         = {}
            .Visible       = .T.
        ENDWITH

        *-- Campo Grupo (legado: Say1 + getCdGrupo/getDsGrupo - lookup
        *-- completo em SigCdGcr implementado em ValidarGrupo(), com
        *-- BINDEVENT logo abaixo (CdGrupoLostFocus/DsGrupoLostFocus)
        loc_oPagina.AddObject("lbl_4c_Grupo", "Label")
        WITH loc_oPagina.lbl_4c_Grupo
            .Caption   = "Grupo :"
            .Top       = 163
            .Left      = 87
            .Width     = 38
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_CdGrupo", "TextBox")
        WITH loc_oPagina.txt_4c_CdGrupo
            .Top           = 159
            .Left          = 134
            .Width         = 79
            .Height        = 25
            .FontName      = "Courier New"
            .FontSize      = 8
            .Format        = "K"
            .MaxLength     = 10
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .Value         = ""
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_DsGrupo", "TextBox")
        WITH loc_oPagina.txt_4c_DsGrupo
            .Top           = 159
            .Left          = 215
            .Width         = 290
            .Height        = 25
            .FontName      = "Courier New"
            .FontSize      = 8
            .Format        = "K"
            .MaxLength     = 20
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .Value         = ""
            .Visible       = .T.
        ENDWITH

        *-- Lookup Grupo (legado: getCdGrupo.Valid/getDsGrupo.Valid - fwBuscaExt
        *-- em SigCdGcr filtrado por GerBals=1). BINDEVENT em LostFocus, nao
        *-- KeyPress (regra #47 - o legado valida ao SAIR do campo).
        BINDEVENT(loc_oPagina.txt_4c_CdGrupo, "LostFocus", THIS, "CdGrupoLostFocus")
        BINDEVENT(loc_oPagina.txt_4c_DsGrupo, "LostFocus", THIS, "DsGrupoLostFocus")

        *-- Campo Conta (legado: lbl_estoque + getCdConta/getDsConta - lookup
        *-- completo em SigCdCli implementado em ValidarConta(), com
        *-- BINDEVENT logo abaixo (CdContaLostFocus/DsContaLostFocus)
        loc_oPagina.AddObject("lbl_4c_Conta", "Label")
        WITH loc_oPagina.lbl_4c_Conta
            .Caption   = "Conta :"
            .Top       = 191
            .Left      = 88
            .Width     = 38
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_CdConta", "TextBox")
        WITH loc_oPagina.txt_4c_CdConta
            .Top           = 186
            .Left          = 134
            .Width         = 79
            .Height        = 25
            .FontName      = "Courier New"
            .FontSize      = 9
            .Format        = "K"
            .MaxLength     = 10
            .Alignment     = 0
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .ForeColor     = RGB(0, 0, 0)
            .Value         = ""
            .Visible       = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_DsConta", "TextBox")
        WITH loc_oPagina.txt_4c_DsConta
            .Top           = 186
            .Left          = 215
            .Width         = 290
            .Height        = 25
            .FontName      = "Courier New"
            .FontSize      = 8
            .Format        = "K"
            .MaxLength     = 40
            .SpecialEffect = 1
            .BorderColor   = RGB(90, 90, 90)
            .Value         = ""
            .Visible       = .T.
        ENDWITH

        *-- Lookup Conta (legado: getCdConta.Valid/getDsConta.Valid - fwBuscaExt
        *-- em SigCdCli). O legado passa laFiltro GerBals=1 tambem aqui, mas
        *-- SigCdCli NAO TEM essa coluna no schema canonico (regra #14/#48) -
        *-- filtro omitido de proposito para nao quebrar a consulta.
        BINDEVENT(loc_oPagina.txt_4c_CdConta, "LostFocus", THIS, "CdContaLostFocus")
        BINDEVENT(loc_oPagina.txt_4c_DsConta, "LostFocus", THIS, "DsContaLostFocus")

        *-- Campo O.P. (legado: Label3 "O.P. :" + GetOP - numero da ordem de
        *-- producao associada ao item em edicao na grade; a cadeia de
        *-- validacao (SigPdMvf/SigCdNec/SigCdOpd) fica para Fase 7/8)
        loc_oPagina.AddObject("lbl_4c_OP", "Label")
        WITH loc_oPagina.lbl_4c_OP
            .Caption   = "O.P. :"
            .Top       = 239
            .Left      = 334
            .Width     = 31
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_OP", "TextBox")
        WITH loc_oPagina.txt_4c_OP
            .Top               = 235
            .Left              = 371
            .Width             = 86
            .Height            = 23
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Alignment         = 3
            .Format            = "R"
            .InputMask         = "9999999999"
            .MaxLength         = 10
            .SpecialEffect     = 1
            .BorderColor       = RGB(90, 90, 90)
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 128)
            .Value             = 0
            .Visible           = .T.
        ENDWITH

        *-- Campo Peso (legado: Label2 "Peso :" + getPesoFab - peso aferido
        *-- manualmente/pela balanca; integracao com a balanca serial (controle
        *-- "Balanca" do legado) nao portavel, sem equivalente em VFP9/.NET -
        *-- campo fica habilitado para digitacao manual do peso)
        loc_oPagina.AddObject("lbl_4c_Peso", "Label")
        WITH loc_oPagina.lbl_4c_Peso
            .Caption   = "Peso :"
            .Top       = 239
            .Left      = 474
            .Width     = 32
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPagina.AddObject("txt_4c_PesoFab", "TextBox")
        WITH loc_oPagina.txt_4c_PesoFab
            .Top               = 235
            .Left              = 514
            .Width             = 86
            .Height            = 23
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Alignment         = 3
            .Format            = "R"
            .InputMask         = "999.999999"
            .SpecialEffect     = 1
            .BorderColor       = RGB(90, 90, 90)
            .DisabledBackColor = RGB(255, 255, 255)
            .DisabledForeColor = RGB(0, 0, 128)
            .Value             = 0
            .Visible           = .T.
        ENDWITH

        *-- Botao "Apaga Tudo" (legado: btnExcluir - limpa a grade de itens;
        *-- Click fica para Fase 7/8)
        loc_oPagina.AddObject("cmd_4c_LimparItens", "CommandButton")
        WITH loc_oPagina.cmd_4c_LimparItens
            .Top          = 221
            .Left         = 736
            .Width        = 26
            .Height       = 26
            .Caption      = ""
            .Picture      = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
            .ToolTipText  = "Apaga Tudo"
            .Themes       = .F.
            .SpecialEffect = 0
            .Visible      = .T.
        ENDWITH

        *-- Label "Itens da Pesagem" (legado: Label1, acima da grade)
        loc_oPagina.AddObject("lbl_4c_ItensPesagem", "Label")
        WITH loc_oPagina.lbl_4c_ItensPesagem
            .Caption   = " " + CHR(205) + "tens da Pesagem "
            .Top       = 242
            .Left      = 8
            .Width     = 94
            .Height    = 15
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .BackStyle = 0
            .AutoSize  = .F.
            .Visible   = .T.
        ENDWITH

        *-- Grid de itens da pesagem (legado: fwgrade1, ligado ao cursor local
        *-- xPesaI). Aqui liga a cursor_4c_Itens - cursor LOCAL (nao SQL),
        *-- entao pode ser criado e vinculado diretamente aqui (regra #41 so
        *-- se aplica a cursor que vem de SQLEXEC). ColumnOrder/Width/Caption
        *-- transcritos do montagrades + dump de Header1 do legado. Valid de
        *-- cada coluna (lookup de produto/tipo, cadeia de O.S.) fica para
        *-- Fase 7/8 (regra #46).
        THIS.CriarCursorItens()

        loc_oPagina.AddObject("grd_4c_Itens", "Grid")
        WITH loc_oPagina.grd_4c_Itens
            .Top        = 262
            .Left       = 4
            .Width      = 785
            .Height     = 362
            .FontName   = "Courier New"
            .FontSize   = 8
            .ReadOnly   = .F.
            .DeleteMark = .F.
            .RecordMark = .F.
            .ScrollBars = 2
            .GridLines  = 3
            .Visible    = .T.
        ENDWITH

        loc_oPagina.grd_4c_Itens.ColumnCount  = 7
        loc_oPagina.grd_4c_Itens.RecordSource = "cursor_4c_Itens"

        WITH loc_oPagina.grd_4c_Itens
            .Column1.ControlSource = "cursor_4c_Itens.cpros"
            .Column2.ControlSource = "cursor_4c_Itens.qtds"
            .Column3.ControlSource = "cursor_4c_Itens.obs"
            .Column4.ControlSource = "cursor_4c_Itens.tpops"
            .Column5.ControlSource = "cursor_4c_Itens.noss"
            .Column6.ControlSource = "cursor_4c_Itens.usuars"
            .Column7.ControlSource = "cursor_4c_Itens.pesos"

            .Column1.Width = 108
            .Column2.Width = 73
            .Column3.Width = 240
            .Column4.Width = 100
            .Column5.Width = 79
            .Column6.Width = 75
            .Column7.Width = 73

            *-- ColumnOrder (ordem visual - legado: fwgrade1.ColumnN.ColumnOrder)
            .Column3.ColumnOrder = 6
            .Column4.ColumnOrder = 4
            .Column5.ColumnOrder = 5
            .Column6.ColumnOrder = 7
            .Column7.ColumnOrder = 3

            *-- MaxLength 14, nao 10: SigCdPsi.cpros e SigCdPro.cpros sao
            *-- char(14). A largura vem da COLUNA do banco (regra #19); com 10
            *-- o usuario nao conseguia digitar codigo de produto mais longo.
            .Column1.Text1.MaxLength = 14
            .Column3.Text1.MaxLength = 50
            .Column2.Text1.InputMask = "999,999.999"

            *-- Headers APOS RecordSource/ControlSource (reseta captions)
            .Column1.Header1.Caption = "Produto"
            .Column2.Header1.Caption = "Quantidade"
            .Column3.Header1.Caption = "Observa" + CHR(231) + CHR(227) + "o"
            .Column4.Header1.Caption = "Tipo Material"
            .Column5.Header1.Caption = "N" + CHR(250) + "mero O.S."
            .Column6.Header1.Caption = "Usu" + CHR(225) + "rio"
            .Column7.Header1.Caption = "Peso"

            .FontName = "Courier New"
            .FontSize = 8
        ENDWITH

        *-----------------------------------------------------------------
        *-- Celulas com comportamento proprio (regra #18 + #46): o legado
        *-- valida no Valid do TextBox DA COLUNA, e BINDEVENT em "Valid" de
        *-- TextBox de Column nao eh confiavel - por isso subclasse com o
        *-- comportamento embutido, instalada com Column.AddObject +
        *-- CurrentControl + Sparse = .F., delegando a metodo PUBLIC do form.
        *--
        *--   Column1 (cpros) -> lookup de Produto em SigCdPro. Sem isto,
        *--   digitar o codigo nao abria lista nenhuma (erro413).
        *--   Column3 (obs)   -> ULTIMA coluna na ordem visual; ENTER nela
        *--   cria a linha seguinte (legado: Column3.Text1.Valid). Sem isto
        *--   nao havia como inserir um 2o produto (erro413).
        *--
        *-- Depois do bloco de Width/FontName acima de proposito: mexer na
        *-- fonte do Grid recalcula Column.Width (regra #35c).
        *-----------------------------------------------------------------
        THIS.GarantirCelulasGradeItens()

        *-- Container BotoesAcao (Grupo_Salva no legado, Top=22 Left=610 no
        *-- SCX; o form migrado tem Width=1000 contra 794 do legado, por isso
        *-- a barra vai para a direita, alinhada com a da pagina Lista).
        *-- Top = 29 e BackStyle = 0 sao o canonico (regra #11), NAO Top = 33
        *-- com painel branco: a faixa cinza ocupa Top 29..109, e com Top=33
        *-- +Height=85 o container terminava em 118 - os 9px que sobravam
        *-- apareciam como uma tira BRANCA abaixo da borda cinza, levando os
        *-- botoes Confirmar/Encerrar com ela. Com Top=29 e o container
        *-- TRANSPARENTE, os botoes (Top=5, Height=75) encostam exatamente no
        *-- fim da faixa, como os 5 botoes CRUD e o Encerrar da Page1.
        loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
        WITH loc_oPagina.cnt_4c_BotoesAcao
            .Top         = 29
            .Left        = 842
            .Width       = 160
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- Botao Confirmar (legado: Grupo_Salva.Salva, Left=5)
        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
            .Caption         = "Confirmar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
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

        *-- Botao Cancelar (legado: Grupo_Salva.Cancelar, Left=80)
        loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
        WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
            .Caption         = "Encerrar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
            .PicturePosition = 13
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .FontName        = "Comic Sans MS"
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

        *-- Fase 8/8: BINDEVENT dos botoes de acao (Confirmar/Cancelar) e do
        *-- "Apaga Tudo" da grade de itens
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
        BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
        BINDEVENT(loc_oPagina.cmd_4c_LimparItens, "Click", THIS, "BtnLimparItensClick")

        THIS.TornarControlesVisiveis(loc_oPagina)
    ENDPROC

    *===========================================================================
    * CriarCursorItens - Cria o cursor LOCAL (em memoria) que alimenta a grade
    * de itens da pesagem (legado: xPesaI). NAO e SQL (regra #41 nao se aplica)
    * - pode ser criado aqui, direto no ConfigurarPaginaDados.
    *===========================================================================
    PROTECTED PROCEDURE CriarCursorItens()
        IF USED("cursor_4c_Itens")
            RETURN
        ENDIF

        SET NULL ON
        CREATE CURSOR cursor_4c_Itens ;
            (cpros C(14), qtds N(11,3), obs C(50), tpops C(15), ;
             noss N(10,0), usuars C(10), pesos N(11,3), ;
             cunips C(3), peso2s N(11,3), mercs C(3))
        SET NULL OFF
    ENDPROC

    *===========================================================================
    * CarregarLista - Carrega a grade da Pagina Lista.
    * O legado (SIGLCPES.Init) lista SESSOES de pesagem (SigCdPsc), nao os
    * itens de SigCdPsi (entidade do SigLcPesBO) - transcrito do AddCursor/
    * pColuna do Init legado (CLAUDE.md regra #35):
    *   .AddCursor('SigCdPsc', 'CidChaves', 'crSigCdPsc', '', Grade, lcQryPesa)
    *   .pColuna('Codigos','','','Codigo',080,.t.) / Datas / Grupos / Contas
    * Filtro por Emps+periodo sempre aplicado (regra #35a). Os campos de
    * filtro (Cnt_periodo) entram na Fase 5/6 - por ora usa os mesmos
    * defaults do Init legado: Dt_inicial=Date(), Dt_Final=Date(),
    * Get_cd_empresa=_Empr (-> go_4c_Sistema.cCodEmpresa).
    * PUBLIC (regra #3): chamado por AlternarPagina()/TesteAutomatico.
    *===========================================================================
    PROCEDURE CarregarLista()
        LOCAL loc_lResultado, loc_oGrid, loc_cSQL, loc_nResultado
        LOCAL loc_cEmp, loc_dDtIni, loc_dDtFin, loc_oPaginaLista
        loc_lResultado = .F.

        TRY
            loc_oPaginaLista = THIS.pgf_4c_Paginas.Page1

            *-- Le o filtro (legado: Cnt_periodo) se ja estiver montado; senao
            *-- (1a chamada, dentro de ConfigurarPageFrame) usa os defaults do
            *-- Init legado (Date()/Date()/empresa logada) - regra #35a.
            IF PEMSTATUS(loc_oPaginaLista, "cnt_4c_Periodo", 5)
                loc_cEmp   = ALLTRIM(loc_oPaginaLista.cnt_4c_Periodo.txt_4c_CdEmpresa.Value)
                loc_dDtIni = loc_oPaginaLista.cnt_4c_Periodo.txt_4c_DtInicial.Value
                loc_dDtFin = loc_oPaginaLista.cnt_4c_Periodo.txt_4c_DtFinal.Value
            ELSE
                loc_cEmp   = go_4c_Sistema.cCodEmpresa
                loc_dDtIni = DATE()
                loc_dDtFin = DATE()
            ENDIF

            *-- Emps FAZ PARTE da lista de colunas, nao so do WHERE: a grade
            *-- mostra 4 colunas (Codigos/Datas/Grupos/Contas), mas o form le
            *-- cursor_4c_Dados.Emps em ProcessarOpcaoCrud (bloqueio de
            *-- periodo), CarregarItensSessao e CarregarCabecalhoSessao. Sem
            *-- ela, Alterar/Excluir morriam com "Variable 'EMPS' is not
            *-- found" (erro415). No legado a consulta eh "Select * From
            *-- SigCdPsc Where Emps = ?pEmp And Datas BetWeen ?pDtI And ?pDtF"
            *-- - o cursor tem TODAS as colunas e a grade escolhe 4 pelo
            *-- pColuna; estreitar o SELECT foi desvio da migracao.
            loc_cSQL = "SELECT Codigos, Datas, Grupos, Contas, ProcBals, Emps" + ;
                " FROM SigCdPsc" + ;
                " WHERE Emps = " + EscaparSQL(loc_cEmp) + ;
                " AND Datas >= " + FormatarDataSQL(loc_dDtIni) + ;
                " AND Datas < "  + FormatarDataSQL(loc_dDtFin + 1)

            *-- SQLEXEC em cursor TEMPORARIO - escrever direto em cursor_4c_Dados
            *-- destruiria as colunas do grd_4c_Lista (CLAUDE.md: GRID-SQLEXEC)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DadosTemp")

            IF loc_nResultado < 0
                MsgErro("Erro ao carregar lista de pesagens:" + CHR(13) + ;
                    CapturarErroSQL(), "Erro SQL")
                IF USED("cursor_4c_DadosTemp")
                    USE IN cursor_4c_DadosTemp
                ENDIF
                loc_lResultado = .F.
            ELSE
                *-- Mescla o resultado no cursor original sem recriar o alias -
                *-- preserva as colunas ja configuradas no grd_4c_Lista
                IF USED("cursor_4c_Dados")
                    SELECT cursor_4c_Dados
                    ZAP
                    APPEND FROM DBF("cursor_4c_DadosTemp")
                ELSE
                    SELECT * FROM cursor_4c_DadosTemp INTO CURSOR cursor_4c_Dados READWRITE
                ENDIF

                IF USED("cursor_4c_DadosTemp")
                    USE IN cursor_4c_DadosTemp
                ENDIF

                loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista

                *-- RecordSource ANTES de ControlSource (regra ja conhecida)
                loc_oGrid.ColumnCount  = 4
                loc_oGrid.RecordSource = "cursor_4c_Dados"

                loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.Codigos"
                loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.Datas"
                loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.Grupos"
                loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.Contas"

                loc_oGrid.Column1.Width = 80
                loc_oGrid.Column2.Width = 80
                loc_oGrid.Column3.Width = 150
                loc_oGrid.Column4.Width = 150

                *-- Headers APOS RecordSource (RecordSource reseta captions)
                loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
                loc_oGrid.Column2.Header1.Caption = "Data"
                loc_oGrid.Column3.Header1.Caption = "Grupo"
                loc_oGrid.Column4.Header1.Caption = "Conta"

                *-- Realce verde nas sessoes com fechamento de balanco
                *-- (legado: SetAll('DynamicBackColor', 'Iif(CrSigCdPsc.ProcBals,...)'))
                loc_oGrid.SetAll("DynamicBackColor", ;
                    "IIF(ConverterParaLogico(cursor_4c_Dados.ProcBals), " + ;
                    "RGB(220,255,220), RGB(255,255,255))", "Column")

                IF USED("cursor_4c_Dados")
                    GO TOP IN cursor_4c_Dados
                ENDIF
                loc_oGrid.Refresh()

                THIS.FormatarGridLista(loc_oGrid)

                *-- Normaliza o "Ant*" do legado (regra #35a - fonte unica)
                THIS.this_dUltimoDtIni     = loc_dDtIni
                THIS.this_dUltimoDtFin     = loc_dDtFin
                THIS.this_cUltimoEmpFiltro = loc_cEmp

                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar lista:" + CHR(13) + ;
                loException.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loException.LineNo), ;
                "FormSigLcPes.CarregarLista")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * FormatarGridLista - Formata visual do grid da lista
    *===========================================================================
    PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
        WITH par_oGrid
            .FontName = "Verdana"
            .FontSize = 8
        ENDWITH
    ENDPROC

    *===========================================================================
    * AlternarPagina - Alterna entre Page1 (Lista) e Page2 (Dados).
    * Ao voltar para a Lista (par_nPagina=1), normaliza o modo e recarrega
    * a grade (regra #40 - reabilitar/recarregar no funil de volta).
    * PUBLIC (regra #3): chamado por BtnIncluirClick/BtnSalvarClick/etc.
    * (handlers entram na Fase 7/8) e por TesteAutomatico.
    *===========================================================================
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
                MsgAviso("P" + CHR(225) + "gina inv" + CHR(225) + "lida: " + ;
                    TRANSFORM(par_nPagina))
            ELSE
                THIS.pgf_4c_Paginas.ActivePage = par_nPagina

                IF par_nPagina = 1
                    THIS.this_cModoAtual = "LISTA"
                    THIS.CarregarLista()
                ENDIF

                *-- regra #40: a chamada mora no FUNIL, nao em cada caller
                THIS.AjustarBotoesPorModo()

                loc_lResultado = .T.
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + ;
                loException.Message, "FormSigLcPes.AlternarPagina")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *===========================================================================
    * BtnIncluirClick / BtnVisualizarClick / BtnAlterarClick / BtnExcluirClick
    * - Transcritos do legado (Pagina.Lista.Grupo_op.Click, CommandGroup com
    * 5 opcoes - Inserir=1/Consultar=2/Alterar=3/Excluir=4/procurar=5): cada
    * botao so troca o modo e delega para ProcessarOpcaoCrud(). PUBLIC
    * (regra #17 - BINDEVENT exige metodo nao-PROTECTED).
    *===========================================================================
    PROCEDURE BtnIncluirClick()
        THIS.ProcessarOpcaoCrud("INCLUIR")
    ENDPROC

    PROCEDURE BtnVisualizarClick()
        THIS.ProcessarOpcaoCrud("VISUALIZAR")
    ENDPROC

    PROCEDURE BtnAlterarClick()
        THIS.ProcessarOpcaoCrud("ALTERAR")
    ENDPROC

    PROCEDURE BtnExcluirClick()
        THIS.ProcessarOpcaoCrud("EXCLUIR")
    ENDPROC

    *===========================================================================
    * ProcessarOpcaoCrud - Nucleo transcrito do legado (Grupo_op.Click):
    *   1) ALTERAR/EXCLUIR/VISUALIZAR exigem sessao selecionada na grade da
    *      Lista (legado: o Click so roda com CrSigCdPsc posicionado).
    *   2) ALTERAR/EXCLUIR: bloqueio se a sessao ja teve Fechamento de
    *      Balanco (ProcBals) e bloqueio de periodo contra SigCdFcx+SigCdPac
    *      (regra #17 - formula do legado transcrita literal, inclusive a
    *      carencia em dias de SigCdPac.ndFechas).
    *   3) ALTERAR/EXCLUIR: "touch-lock" otimista (legado: UpDate SigCdPsc
    *      Set NumBals = NumBals Where Codigos = ... - 0 linhas afetadas
    *      significa que o registro foi alterado/removido por outro usuario).
    *   4) Carrega os itens da sessao (ALTERAR/EXCLUIR/VISUALIZAR) ou reserva
    *      um novo codigo (INCLUIR), carrega o cabecalho na Pagina Dados e
    *      navega para ela.
    * NAO persiste nada (exceto o touch-lock) - a gravacao real (INSERT/
    * UPDATE/DELETE de SigCdPsc/SigCdPsi) fica em BtnSalvarClick (Fase 8/8),
    * exatamente como no legado (Grupo_Salva.Salva.Click).
    *===========================================================================
    PROTECTED PROCEDURE ProcessarOpcaoCrud(par_cModo)
        LOCAL loc_lProsseguir, loc_cEmp, loc_cGrupo, loc_cConta, loc_cSQL
        LOCAL loc_nResultado, loc_dDtFecha, loc_nDiasCarencia, loc_oPagina
        loc_lProsseguir = .T.
        loc_oPagina      = THIS.pgf_4c_Paginas.Page2

        TRY
            *-- Alterar/Excluir/Visualizar exigem sessao selecionada na Lista
            IF INLIST(par_cModo, "ALTERAR", "EXCLUIR", "VISUALIZAR")
                IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados")
                    MsgAviso("Selecione uma sess" + CHR(227) + "o de pesagem na lista!")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            *-- Bloqueio por Fechamento de Balanco (legado: InList(This.Value, 3, 4))
            IF loc_lProsseguir AND INLIST(par_cModo, "ALTERAR", "EXCLUIR")
                IF ConverterParaLogico(cursor_4c_Dados.ProcBals)
                    MsgAviso("Opera" + CHR(231) + CHR(227) + "o com Fechamento de Balan" + ;
                        CHR(231) + "o No " + TRANSFORM(cursor_4c_Dados.Codigos) + " !!!")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            *-- Bloqueio de periodo contra o ultimo fechamento da conta de
            *-- origem (legado: SigCdFcx Order By Datas Desc + CrSigCdPac.ndFechas
            *-- como carencia em dias - formula transcrita literal, regra #17)
            IF loc_lProsseguir AND INLIST(par_cModo, "ALTERAR", "EXCLUIR")
                loc_cEmp   = ALLTRIM(cursor_4c_Dados.Emps)
                loc_cGrupo = ALLTRIM(cursor_4c_Dados.Grupos)
                loc_cConta = ALLTRIM(cursor_4c_Dados.Contas)

                loc_cSQL = "SELECT TOP 1 Datas FROM SigCdFcx" + ;
                    " WHERE Emps = "   + EscaparSQL(loc_cEmp) + ;
                    " AND Grupos = "   + EscaparSQL(loc_cGrupo) + ;
                    " AND Contas = "   + EscaparSQL(loc_cConta) + ;
                    " ORDER BY Datas DESC"

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Fecha")

                IF loc_nResultado < 0
                    MsgErro("Erro ao verificar fechamento de balan" + CHR(231) + "o:" + ;
                        CHR(13) + CapturarErroSQL(), "Erro SQL")
                    loc_lProsseguir = .F.
                ELSE
                    IF USED("cursor_4c_Fecha") AND RECCOUNT("cursor_4c_Fecha") > 0
                        loc_nDiasCarencia = 0

                        IF SQLEXEC(gnConnHandle, "SELECT TOP 1 ndFechas FROM SigCdPac", ;
                                "cursor_4c_Parms") >= 0
                            IF USED("cursor_4c_Parms") AND RECCOUNT("cursor_4c_Parms") > 0
                                loc_nDiasCarencia = TratarNulo(cursor_4c_Parms.ndFechas, 0)
                            ENDIF
                        ENDIF
                        IF USED("cursor_4c_Parms")
                            USE IN cursor_4c_Parms
                        ENDIF

                        loc_dDtFecha = ConverterParaData(cursor_4c_Fecha.Datas) + loc_nDiasCarencia

                        IF DTOS(cursor_4c_Dados.Datas) < DTOS(loc_dDtFecha)
                            MsgAviso("Per" + CHR(237) + "odo Bloqueado Para a Conta de Origem...")
                            loc_lProsseguir = .F.
                        ENDIF
                    ENDIF

                    IF USED("cursor_4c_Fecha")
                        USE IN cursor_4c_Fecha
                    ENDIF
                ENDIF
            ENDIF

            *-- Touch-lock otimista (legado: UpDate SigCdPsc Set NumBals = NumBals)
            IF loc_lProsseguir AND INLIST(par_cModo, "ALTERAR", "EXCLUIR")
                loc_cSQL = "UPDATE SigCdPsc SET NumBals = NumBals WHERE Codigos = " + ;
                    FormatarNumeroSQL(cursor_4c_Dados.Codigos, 0)

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado < 1
                    MsgErro("Movimenta" + CHR(231) + CHR(227) + "o sendo utilizada por outro usu" + ;
                        CHR(225) + "rio!")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                IF par_cModo = "INCLUIR"
                    THIS.LimparCampos()
                ENDIF

                THIS.CarregarItensSessao(par_cModo)
                THIS.CarregarCabecalhoSessao(par_cModo)
                THIS.HabilitarCampos(!INLIST(par_cModo, "VISUALIZAR", "EXCLUIR"))

                THIS.this_cModoAtual = par_cModo
                THIS.AlternarPagina(2)

                DO CASE
                    CASE par_cModo = "VISUALIZAR"
                        loc_oPagina.grd_4c_Itens.SetFocus()
                        loc_oPagina.grd_4c_Itens.Column1.Text1.SetFocus()
                    CASE par_cModo = "EXCLUIR"
                        loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.SetFocus()
                    OTHERWISE
                        loc_oPagina.txt_4c_Datas.SetFocus()
                ENDCASE
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao processar opera" + CHR(231) + CHR(227) + "o de pesagem:" + ;
                CHR(13) + loException.Message, "FormSigLcPes.ProcessarOpcaoCrud")
        ENDTRY
    ENDPROC

    *===========================================================================
    * CarregarItensSessao - (Re)carrega cursor_4c_Itens (legado: xPesaI) para
    * a sessao em edicao. ALTERAR/EXCLUIR/VISUALIZAR leem SigCdPsi+SigCdPro
    * (regra #34 - cursor TEMPORARIO + ZAP + APPEND, pois cursor_4c_Itens ja
    * esta ligado ao grd_4c_Itens); INCLUIR comeca vazio. Sem linha nenhuma,
    * acrescenta uma em branco (legado: If Reccount()=0 / Append Blank) - sem
    * preencher Cpros com o "ultimo produto" (legado: CProAnt, vindo de
    * SigCdPam.Ouros - configuracao de balanca fora do escopo desta fase).
    *===========================================================================
    PROTECTED PROCEDURE CarregarItensSessao(par_cModo)
        LOCAL loc_cSQL, loc_nResultado

        IF USED("cursor_4c_Itens")
            ZAP IN cursor_4c_Itens
        ENDIF

        IF INLIST(par_cModo, "ALTERAR", "EXCLUIR", "VISUALIZAR")
            loc_cSQL = "SELECT a.cpros, a.qtds, a.obs, a.tpops, a.noss," + ;
                " a.usuars, a.pesos, a.cunips, a.peso2s, b.mercs" + ;
                " FROM SigCdPsi a, SigCdPro b" + ;
                " WHERE a.emps = "  + EscaparSQL(ALLTRIM(cursor_4c_Dados.Emps)) + ;
                " AND a.codigos = " + FormatarNumeroSQL(cursor_4c_Dados.Codigos, 0) + ;
                " AND a.cpros = b.cpros" + ;
                " ORDER BY a.cpros, a.noss"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ItensTemp")

            IF loc_nResultado < 0
                MsgErro("Erro ao carregar itens da pesagem:" + CHR(13) + ;
                    CapturarErroSQL(), "Erro SQL")
            ELSE
                IF USED("cursor_4c_ItensTemp")
                    SELECT cursor_4c_ItensTemp
                    SCAN
                        SCATTER MEMVAR
                        INSERT INTO cursor_4c_Itens FROM MEMVAR
                    ENDSCAN
                    USE IN cursor_4c_ItensTemp
                ENDIF
            ENDIF
        ENDIF

        *-- Legado: "Select xPesaI / If (Reccount() = 0) / Append Blank".
        *-- Teste por registro VISIVEL, nao por RECCOUNT: RECCOUNT conta os
        *-- marcados como excluidos, e ai a grade pode abrir sem nenhuma linha
        *-- editavel (mesma causa do erro412 no BtnLimparItensClick).
        IF USED("cursor_4c_Itens")
            GO TOP IN cursor_4c_Itens
            IF EOF("cursor_4c_Itens")
                APPEND BLANK IN cursor_4c_Itens
            ENDIF
            GO TOP IN cursor_4c_Itens
        ENDIF

        THIS.pgf_4c_Paginas.Page2.grd_4c_Itens.Refresh()
    ENDPROC

    *===========================================================================
    * CarregarCabecalhoSessao - Preenche os campos de cabecalho da sessao na
    * Pagina Dados. INCLUIR: reserva Codigos/cidchaves novos (legado:
    * fGerUniqueKey/fUniqueIds) e limpa Grupo/Conta. ALTERAR/EXCLUIR/
    * VISUALIZAR: copia da linha selecionada em cursor_4c_Dados e busca as
    * descricoes de Grupo (SigCdGcr) e Conta (SigCdCli) - mesmas tabelas/
    * colunas de ValidarGrupo()/ValidarConta().
    *===========================================================================
    PROTECTED PROCEDURE CarregarCabecalhoSessao(par_cModo)
        LOCAL loc_oPagina, loc_cSQL
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        IF par_cModo = "INCLUIR"
            THIS.this_cEmpsSessao      = go_4c_Sistema.cCodEmpresa
            THIS.this_nCodigoSessao    = fGerUniqueKey(THIS.this_cEmpsSessao + "SigCdPsc")
            THIS.this_cCidchavesSessao = fUniqueIds()

            loc_oPagina.txt_4c_Codigos.Value = THIS.this_nCodigoSessao
            loc_oPagina.txt_4c_Datas.Value   = DATE()
            loc_oPagina.txt_4c_CdGrupo.Value = ""
            loc_oPagina.txt_4c_DsGrupo.Value = ""
            loc_oPagina.txt_4c_CdConta.Value = ""
            loc_oPagina.txt_4c_DsConta.Value = ""
        ELSE
            THIS.this_nCodigoSessao    = cursor_4c_Dados.Codigos
            THIS.this_cCidchavesSessao = ""
            THIS.this_cEmpsSessao      = ALLTRIM(cursor_4c_Dados.Emps)

            loc_oPagina.txt_4c_Codigos.Value = cursor_4c_Dados.Codigos
            loc_oPagina.txt_4c_Datas.Value   = ConverterParaData(cursor_4c_Dados.Datas)
            loc_oPagina.txt_4c_CdGrupo.Value = ALLTRIM(cursor_4c_Dados.Grupos)
            loc_oPagina.txt_4c_CdConta.Value = ALLTRIM(cursor_4c_Dados.Contas)

            loc_cSQL = "SELECT descrs FROM SigCdGcr WHERE codigos = " + ;
                EscaparSQL(ALLTRIM(cursor_4c_Dados.Grupos))
            loc_oPagina.txt_4c_DsGrupo.Value = ""
            IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescGrupo") >= 0 ;
                    AND USED("cursor_4c_DescGrupo") AND RECCOUNT("cursor_4c_DescGrupo") > 0
                loc_oPagina.txt_4c_DsGrupo.Value = ALLTRIM(cursor_4c_DescGrupo.descrs)
            ENDIF
            IF USED("cursor_4c_DescGrupo")
                USE IN cursor_4c_DescGrupo
            ENDIF

            loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + ;
                EscaparSQL(ALLTRIM(cursor_4c_Dados.Contas))
            loc_oPagina.txt_4c_DsConta.Value = ""
            IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescConta") >= 0 ;
                    AND USED("cursor_4c_DescConta") AND RECCOUNT("cursor_4c_DescConta") > 0
                loc_oPagina.txt_4c_DsConta.Value = ALLTRIM(cursor_4c_DescConta.rclis)
            ENDIF
            IF USED("cursor_4c_DescConta")
                USE IN cursor_4c_DescConta
            ENDIF
        ENDIF

        *-- Normaliza as guardas de lookup (regra #45) com o valor recem-carregado,
        *-- senao o primeiro LostFocus em Grupo/Conta reabre o picker sem necessidade
        THIS.this_cUltimoCdGrupo = ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value)
        THIS.this_cUltimoDsGrupo = ALLTRIM(loc_oPagina.txt_4c_DsGrupo.Value)
        THIS.this_cUltimoCdConta = ALLTRIM(loc_oPagina.txt_4c_CdConta.Value)
        THIS.this_cUltimoDsConta = ALLTRIM(loc_oPagina.txt_4c_DsConta.Value)
    ENDPROC

    *===========================================================================
    * CdGrupoLostFocus / DsGrupoLostFocus - Disparam a validacao/lookup do
    * Grupo ao sair do campo Codigo ou Descricao (legado: getCdGrupo.Valid/
    * getDsGrupo.Valid). PUBLIC - obrigatorio para BINDEVENT (regra #3/#17).
    *===========================================================================
    PROCEDURE CdGrupoLostFocus()
        THIS.ValidarGrupo("CODIGO")
    ENDPROC

    PROCEDURE DsGrupoLostFocus()
        THIS.ValidarGrupo("DESCRICAO")
    ENDPROC

    *===========================================================================
    * ValidarGrupo - Lookup completo do Grupo (SigCdGcr), transcrito do
    * legado (getCdGrupo.Valid/getDsGrupo.Valid): busca por Codigos ou por
    * Descrs conforme o campo de origem, filtrado por gerbals=1 (coluna
    * REAL em SigCdGcr - regra #14/#48). Guarda de reentrancia (regra #37)
    * e de valor-nao-mudou (regra #45): LostFocus dispara em toda perda de
    * foco, nao so quando o valor mudou como o Valid legado.
    *===========================================================================
    PROCEDURE ValidarGrupo(par_cOrigem)
        LOCAL loc_oPagina, loc_cValor, loc_oBusca, loc_cCampoBusca, loc_lProsseguir

        IF THIS.this_lEmLookupGrupo
            RETURN
        ENDIF
        THIS.this_lEmLookupGrupo = .T.
        loc_lProsseguir = .T.

        TRY
            loc_oPagina = THIS.pgf_4c_Paginas.Page2

            IF par_cOrigem = "CODIGO"
                loc_cValor = ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value)
                loc_cCampoBusca = "codigos"
                IF loc_cValor == THIS.this_cUltimoCdGrupo
                    loc_lProsseguir = .F.
                ELSE
                    THIS.this_cUltimoCdGrupo = loc_cValor
                ENDIF
            ELSE
                loc_cValor = ALLTRIM(loc_oPagina.txt_4c_DsGrupo.Value)
                loc_cCampoBusca = "descrs"
                IF loc_cValor == THIS.this_cUltimoDsGrupo
                    loc_lProsseguir = .F.
                ELSE
                    THIS.this_cUltimoDsGrupo = loc_cValor
                ENDIF
            ENDIF

            IF loc_lProsseguir
                IF EMPTY(loc_cValor)
                    loc_oPagina.txt_4c_CdGrupo.Value = ""
                    loc_oPagina.txt_4c_DsGrupo.Value = ""
                    THIS.this_cUltimoCdGrupo = ""
                    THIS.this_cUltimoDsGrupo = ""
                ELSE
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                        "SigCdGcr", "cursor_4c_BuscaGrupo", loc_cCampoBusca, loc_cValor, ;
                        "Sele" + CHR(231) + CHR(227) + "o", .F., .F., "gerbals = 1")

                    IF VARTYPE(loc_oBusca) = "O"
                        IF !loc_oBusca.this_lAchouRegistro
                            loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
                            loc_oBusca.mAddColuna("descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
                            loc_oBusca.Show()
                        ENDIF

                        IF (loc_oBusca.this_lAchouRegistro OR loc_oBusca.this_lSelecionou) ;
                                AND USED("cursor_4c_BuscaGrupo")
                            SELECT cursor_4c_BuscaGrupo
                            loc_oPagina.txt_4c_CdGrupo.Value = ALLTRIM(codigos)
                            loc_oPagina.txt_4c_DsGrupo.Value = ALLTRIM(descrs)
                            THIS.this_cUltimoCdGrupo = ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value)
                            THIS.this_cUltimoDsGrupo = ALLTRIM(loc_oPagina.txt_4c_DsGrupo.Value)
                        ENDIF

                        IF USED("cursor_4c_BuscaGrupo")
                            USE IN cursor_4c_BuscaGrupo
                        ENDIF
                        loc_oBusca.Release()
                    ENDIF

                    loc_oPagina.txt_4c_CdGrupo.Refresh()
                    loc_oPagina.txt_4c_DsGrupo.Refresh()
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao validar grupo:" + CHR(13) + ;
                loException.Message, "FormSigLcPes.ValidarGrupo")
        ENDTRY

        THIS.this_lEmLookupGrupo = .F.
    ENDPROC

    *===========================================================================
    * CdContaLostFocus / DsContaLostFocus - Disparam a validacao/lookup da
    * Conta ao sair do campo Codigo ou Descricao (legado: getCdConta.Valid/
    * getDsConta.Valid). PUBLIC - obrigatorio para BINDEVENT (regra #3/#17).
    *===========================================================================
    PROCEDURE CdContaLostFocus()
        THIS.ValidarConta("CODIGO")
    ENDPROC

    PROCEDURE DsContaLostFocus()
        THIS.ValidarConta("DESCRICAO")
    ENDPROC

    *===========================================================================
    * ValidarConta - Lookup completo da Conta (SigCdCli), transcrito do
    * legado (getCdConta.Valid/getDsConta.Valid): busca por IClis ou por
    * RClis conforme o campo de origem. O legado filtra por GerBals=1
    * tambem aqui, mas SigCdCli NAO TEM essa coluna no schema canonico
    * (regra #14/#48) - filtro omitido de proposito.
    *===========================================================================
    PROCEDURE ValidarConta(par_cOrigem)
        LOCAL loc_oPagina, loc_cValor, loc_oBusca, loc_cCampoBusca, loc_lProsseguir

        IF THIS.this_lEmLookupConta
            RETURN
        ENDIF
        THIS.this_lEmLookupConta = .T.
        loc_lProsseguir = .T.

        TRY
            loc_oPagina = THIS.pgf_4c_Paginas.Page2

            IF par_cOrigem = "CODIGO"
                loc_cValor = ALLTRIM(loc_oPagina.txt_4c_CdConta.Value)
                loc_cCampoBusca = "iclis"
                IF loc_cValor == THIS.this_cUltimoCdConta
                    loc_lProsseguir = .F.
                ELSE
                    THIS.this_cUltimoCdConta = loc_cValor
                ENDIF
            ELSE
                loc_cValor = ALLTRIM(loc_oPagina.txt_4c_DsConta.Value)
                loc_cCampoBusca = "rclis"
                IF loc_cValor == THIS.this_cUltimoDsConta
                    loc_lProsseguir = .F.
                ELSE
                    THIS.this_cUltimoDsConta = loc_cValor
                ENDIF
            ENDIF

            IF loc_lProsseguir
                IF EMPTY(loc_cValor)
                    loc_oPagina.txt_4c_CdConta.Value = ""
                    loc_oPagina.txt_4c_DsConta.Value = ""
                    THIS.this_cUltimoCdConta = ""
                    THIS.this_cUltimoDsConta = ""
                ELSE
                    loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                        "SigCdCli", "cursor_4c_BuscaConta", loc_cCampoBusca, loc_cValor, ;
                        "Sele" + CHR(231) + CHR(227) + "o")

                    IF VARTYPE(loc_oBusca) = "O"
                        IF !loc_oBusca.this_lAchouRegistro
                            loc_oBusca.mAddColuna("iclis", "", "C" + CHR(243) + "digo")
                            loc_oBusca.mAddColuna("rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
                            loc_oBusca.Show()
                        ENDIF

                        IF (loc_oBusca.this_lAchouRegistro OR loc_oBusca.this_lSelecionou) ;
                                AND USED("cursor_4c_BuscaConta")
                            SELECT cursor_4c_BuscaConta
                            loc_oPagina.txt_4c_CdConta.Value = ALLTRIM(iclis)
                            loc_oPagina.txt_4c_DsConta.Value = ALLTRIM(rclis)
                            THIS.this_cUltimoCdConta = ALLTRIM(loc_oPagina.txt_4c_CdConta.Value)
                            THIS.this_cUltimoDsConta = ALLTRIM(loc_oPagina.txt_4c_DsConta.Value)
                        ENDIF

                        IF USED("cursor_4c_BuscaConta")
                            USE IN cursor_4c_BuscaConta
                        ENDIF
                        loc_oBusca.Release()
                    ENDIF

                    loc_oPagina.txt_4c_CdConta.Refresh()
                    loc_oPagina.txt_4c_DsConta.Refresh()
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao validar conta:" + CHR(13) + ;
                loException.Message, "FormSigLcPes.ValidarConta")
        ENDTRY

        THIS.this_lEmLookupConta = .F.
    ENDPROC

    *===========================================================================
    * CdEmpresaLostFocus / DtInicialLostFocus / DtFinalLostFocus - Cadeia de
    * filtro da Pagina Lista (legado: Cnt_periodo.Get_cd_empresa/Dt_inicial/
    * Dt_final). PUBLIC - obrigatorio para BINDEVENT (regra #3/#17).
    *===========================================================================
    PROCEDURE CdEmpresaLostFocus()
        LOCAL loc_oCnt, loc_cValor

        TRY
            loc_oCnt   = THIS.pgf_4c_Paginas.Page1.cnt_4c_Periodo
            loc_cValor = ALLTRIM(loc_oCnt.txt_4c_CdEmpresa.Value)

            *-- legado: getCdEmpresa.Valid - "Preenchimento Obrigatorio!!!"
            IF EMPTY(loc_cValor)
                MsgAviso("Preenchimento Obrigat" + CHR(243) + "rio!!!")
                loc_oCnt.txt_4c_CdEmpresa.SetFocus()
            ELSE
                *-- legado: fAcessoEmpresa(Usuar,'C',This.Value,...) modo CHECK
                *-- (3 args) - substituido por VerificarAcessoEmpresa (funcao
                *-- global fAcessoEmpresa NAO foi portada)
                IF !VerificarAcessoEmpresa(gc_4c_UsuarioLogado, loc_cValor)
                    MsgAviso("Usu" + CHR(225) + "rio sem acesso " + CHR(224) + " empresa " + loc_cValor + "!!!")
                    loc_oCnt.txt_4c_CdEmpresa.SetFocus()
                ELSE
                    loc_oCnt.txt_4c_DtInicial.SetFocus()
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao validar empresa:" + CHR(13) + ;
                loException.Message, "FormSigLcPes.CdEmpresaLostFocus")
        ENDTRY
    ENDPROC

    PROCEDURE DtInicialLostFocus()
        LOCAL loc_oCnt

        TRY
            loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Periodo

            *-- legado: Dt_inicial.Valid - se inicio > fim, empurra o fim
            IF !EMPTY(loc_oCnt.txt_4c_DtInicial.Value) ;
                    AND loc_oCnt.txt_4c_DtInicial.Value > loc_oCnt.txt_4c_DtFinal.Value
                loc_oCnt.txt_4c_DtFinal.Value = loc_oCnt.txt_4c_DtInicial.Value
            ENDIF

            loc_oCnt.txt_4c_DtFinal.SetFocus()

        CATCH TO loException
            MostrarErro("Erro ao validar per" + CHR(237) + "odo:" + CHR(13) + ;
                loException.Message, "FormSigLcPes.DtInicialLostFocus")
        ENDTRY
    ENDPROC

    PROCEDURE DtFinalLostFocus()
        LOCAL loc_oCnt, loc_dDtIni, loc_dDtFin, loc_cEmp

        TRY
            loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Periodo

            *-- legado: Dt_final.Valid - se fim < inicio, empurra o inicio
            IF !EMPTY(loc_oCnt.txt_4c_DtFinal.Value) ;
                    AND loc_oCnt.txt_4c_DtFinal.Value < loc_oCnt.txt_4c_DtInicial.Value
                loc_oCnt.txt_4c_DtInicial.Value = loc_oCnt.txt_4c_DtFinal.Value
            ENDIF

            *-- legado: Dt_final.LostFocus - so reconsulta se o filtro mudou
            loc_dDtIni = loc_oCnt.txt_4c_DtInicial.Value
            loc_dDtFin = loc_oCnt.txt_4c_DtFinal.Value
            loc_cEmp   = ALLTRIM(loc_oCnt.txt_4c_CdEmpresa.Value)

            IF loc_dDtIni != THIS.this_dUltimoDtIni ;
                    OR loc_dDtFin != THIS.this_dUltimoDtFin ;
                    OR loc_cEmp   != THIS.this_cUltimoEmpFiltro
                THIS.CarregarLista()
            ENDIF

            THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.SetFocus()

        CATCH TO loException
            MostrarErro("Erro ao validar per" + CHR(237) + "odo:" + CHR(13) + ;
                loException.Message, "FormSigLcPes.DtFinalLostFocus")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnBuscarClick - Opcao 5/procurar do legado (Grupo_op): forca a
    * reconsulta da Lista com o filtro atual de Cnt_periodo.
    *===========================================================================
    PROCEDURE BtnBuscarClick()
        THIS.CarregarLista()
    ENDPROC

    *===========================================================================
    * BtnEncerrarClick - Fecha o formulario (cnt_4c_Saida.cmd_4c_Encerrar)
    *===========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *===========================================================================
    * BtnLimparItensClick - "Apaga Tudo" (legado: btnExcluir.Click). Apesar do
    * ToolTipText, o legado NAO limpa a grade inteira: remove so a linha
    * corrente (ou, se ela tem numero de O.S., TODAS as linhas com o mesmo
    * Noss - transcrito literalmente de "Delete For Noss = lnOP").
    *===========================================================================
    PROCEDURE BtnLimparItensClick()
        LOCAL loc_nOP

        TRY
            IF USED("cursor_4c_Itens")
                *-- Transcricao do legado (btnApagaTudo.Click, SIGLCPES.SCX):
                *--   Select xPesai / If !Eof()
                *--     If Empty(xPesai.Noss) / Delete
                *--     Else / lnOP = xPesai.Noss / Delete For Noss = lnOP
                *--   Go top / fwgrade1.Refresh
                *-- O legado NAO tem PACK: PACK eh ILEGAL em cursor. Medido no
                *-- VFP9 (automation\medir_pack_cursor.prg): PACK num cursor -
                *-- tanto CREATE CURSOR quanto SELECT ... INTO CURSOR READWRITE
                *-- - estoura "Invalid operation for the cursor." (erro 1115),
                *-- que era a mensagem do erro412. E como o CATCH abortava o
                *-- resto do metodo, nao sobrava nem o GO TOP nem a linha em
                *-- branco: a grade ficava vazia e sem onde digitar.
                *-- Nao eh preciso compactar: com SET DELETED ON (medido: ON) o
                *-- registro marcado some do SCAN e da grade.
                SELECT cursor_4c_Itens
                IF !EOF()
                    IF EMPTY(noss)
                        DELETE
                    ELSE
                        loc_nOP = noss
                        DELETE FOR noss = loc_nOP
                    ENDIF
                ENDIF

                *-- Linha em branco para o usuario digitar (legado, na carga:
                *-- "Select xPesaI / If (Reccount() = 0) / Append Blank").
                *-- O teste tem de ser por registro VISIVEL, nao por RECCOUNT:
                *-- medido que RECCOUNT CONTA os marcados como excluidos, entao
                *-- "RECCOUNT = 0" nunca era verdade depois do DELETE e a grade
                *-- ficava sem nenhuma linha editavel. GO TOP com SET DELETED ON
                *-- para no 1o NAO excluido; se todos foram, da EOF.
                GO TOP IN cursor_4c_Itens
                IF EOF("cursor_4c_Itens")
                    APPEND BLANK IN cursor_4c_Itens
                ENDIF
                GO TOP IN cursor_4c_Itens
            ENDIF

            THIS.pgf_4c_Paginas.Page2.grd_4c_Itens.Refresh()

        CATCH TO loException
            MostrarErro("Erro ao apagar item da pesagem:" + CHR(13) + ;
                loException.Message, "FormSigLcPes.BtnLimparItensClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * GarantirCelulasGradeItens - Instalador IDEMPOTENTE das celulas com
    * comportamento proprio da grade de itens (regra #18): Produto (Column1) e
    * Observacao (Column3). Chamado na criacao e a cada revinculo da grade -
    * mexer em RecordSource/ColumnCount derruba os filhos criados por
    * Column.AddObject. PEMSTATUS eh o gate: AddObject repetido estouraria.
    *===========================================================================
    PROCEDURE GarantirCelulasGradeItens()
        LOCAL loc_oGrid, loc_oCol1, loc_oCol3

        loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Itens

        loc_oCol1 = loc_oGrid.Columns(1)
        IF !PEMSTATUS(loc_oCol1, "txt_4c_Produto", 5)
            loc_oCol1.AddObject("txt_4c_Produto", "TextBoxProdutoPesagem_4c")
            loc_oCol1.txt_4c_Produto.Visible = .T.
        ENDIF
        loc_oCol1.CurrentControl = "txt_4c_Produto"
        loc_oCol1.Sparse         = .F.

        loc_oCol3 = loc_oGrid.Columns(3)
        IF !PEMSTATUS(loc_oCol3, "txt_4c_Obs", 5)
            loc_oCol3.AddObject("txt_4c_Obs", "TextBoxObsPesagem_4c")
            loc_oCol3.txt_4c_Obs.Visible = .T.
        ENDIF
        loc_oCol3.CurrentControl = "txt_4c_Obs"
        loc_oCol3.Sparse         = .F.
    ENDPROC

    *===========================================================================
    * GuardarProdutoAnteriorGrade - When da celula Produto
    * Legado: fwgrade1.Column1.Text1.When -> ThisForm.AntPro = This.Value
    * PUBLIC: chamado pela subclasse da celula.
    *===========================================================================
    PROCEDURE GuardarProdutoAnteriorGrade(par_oTxt)
        IF VARTYPE(par_oTxt) = "O"
            THIS.this_cProdutoAoEntrar = ALLTRIM(TRANSFORM(par_oTxt.Value))
        ENDIF
        RETURN .T.
    ENDPROC

    *===========================================================================
    * ValidarProdutoGradeExec - Valid da celula Produto da grade de itens.
    * Legado: fwgrade1.Column1.Text1.Valid
    *   If Not Empty(This.Value)
    *      loLista = CreateObject('fwBuscaExt', ..., 'SigCdPro', 'crListaRemota',
    *                             'CPros', This.Value, 'Selecao', 500)
    *      If Not loLista.plAchouRegistro -> mAddColuna CPros/DPros + Show
    *      This.Value       = crListaRemota.CPros
    *      ThisForm.CProAnt = crListaRemota.CPros
    *      Replace Mercs With CrListaRemota.Mercs In xPesaI
    *   Else
    *      This.Value = ''
    * PUBLIC: chamado pela subclasse da celula.
    *===========================================================================
    PROCEDURE ValidarProdutoGradeExec(par_oTxt)
        *-- Guarda de reentrancia (regra #37): o picker eh MODAL e redispara
        *-- o Valid ao devolver o foco.
        IF THIS.this_lEmLookupProduto
            RETURN .T.
        ENDIF
        THIS.this_lEmLookupProduto = .T.
        THIS.AbrirLookupProdutoGrade(par_oTxt)
        THIS.this_lEmLookupProduto = .F.

        RETURN .T.
    ENDPROC

    *===========================================================================
    * AbrirLookupProdutoGrade - Resolve o codigo digitado na celula Produto
    * contra SigCdPro; sem correspondencia exata abre o picker. Tambem eh o
    * handler do F4/F5 da celula.
    * PUBLIC: chamado pela subclasse da celula.
    *===========================================================================
    PROCEDURE AbrirLookupProdutoGrade(par_oTxt)
        LOCAL loc_cValor, loc_oBusca, loc_cCodigo, loc_cMercs

        IF VARTYPE(par_oTxt) != "O"
            RETURN
        ENDIF

        loc_cValor = ALLTRIM(TRANSFORM(par_oTxt.Value))

        *-- Codigo em branco: o legado so limpa a celula, sem abrir nada
        IF EMPTY(loc_cValor)
            par_oTxt.Value = ""
            RETURN
        ENDIF

        loc_cCodigo = ""
        loc_cMercs  = ""

        TRY
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdPro", "cursor_4c_BuscaProduto", "cpros", loc_cValor, ;
                "Sele" + CHR(231) + CHR(227) + "o")

            IF VARTYPE(loc_oBusca) = "O"
                *-- Show SO se o Init nao resolveu sozinho (regra #37): com
                *-- codigo exato o picker nao deve subir por cima da tela.
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("cpros", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("dpros", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaProduto")
                    SELECT cursor_4c_BuscaProduto
                    loc_cCodigo = ALLTRIM(NVL(cursor_4c_BuscaProduto.cpros, ""))
                    *-- mercs acompanha o produto (legado: Replace Mercs With
                    *-- CrListaRemota.Mercs In xPesaI) - eh o que decide depois
                    *-- se a O.S. eh obrigatoria para o produto.
                    IF TYPE("cursor_4c_BuscaProduto.mercs") = "C"
                        loc_cMercs = ALLTRIM(NVL(cursor_4c_BuscaProduto.mercs, ""))
                    ENDIF
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaProduto")
                USE IN cursor_4c_BuscaProduto
            ENDIF

            *-- Nada escolhido: NAO apagar o que o usuario digitou (regra #50)
            IF !EMPTY(loc_cCodigo)
                par_oTxt.Value              = loc_cCodigo
                THIS.this_cProdutoAnterior  = loc_cCodigo

                IF USED("cursor_4c_Itens") AND !EOF("cursor_4c_Itens")
                    REPLACE cpros WITH loc_cCodigo IN cursor_4c_Itens
                    IF !EMPTY(loc_cMercs)
                        REPLACE mercs WITH loc_cMercs IN cursor_4c_Itens
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao buscar o produto:" + CHR(13) + loException.Message, ;
                "FormSigLcPes.AbrirLookupProdutoGrade")
        ENDTRY
    ENDPROC

    *===========================================================================
    * ProdutoGradeLostFocus - LostFocus da celula Produto
    * Legado: If ThisForm.AntPro <> This.Value -> Replace usuars With ' '
    * (o item deixa de estar "conferido" quando o produto muda)
    * PUBLIC: chamado pela subclasse da celula.
    *===========================================================================
    PROCEDURE ProdutoGradeLostFocus(par_oTxt)
        IF VARTYPE(par_oTxt) != "O"
            RETURN
        ENDIF

        IF THIS.this_cProdutoAoEntrar != ALLTRIM(TRANSFORM(par_oTxt.Value))
            IF USED("cursor_4c_Itens") AND !EOF("cursor_4c_Itens")
                REPLACE usuars WITH " " IN cursor_4c_Itens
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * NovaLinhaItemSeEnter - Valid da celula Observacao (ULTIMA coluna na ordem
    * visual): com ENTER, cria a linha seguinte ja com o ultimo produto.
    * Legado: fwgrade1.Column3.Text1.Valid
    *   If InList(pcEscolha,'INSERIR','ALTERAR')
    *      IF LASTKEY() = 13
    *         Insert Into xPesaI (Emps, Codigos, Cpros, Qtds, Obs) ;
    *               Values (crSigCdPsc.Emps, crSigCdPsc.Codigos,
    *                       ThisForm.CProAnt, 0, '')
    *         KeyBoard '{DnArrow}' Plain
    *      Endif
    *      This.Parent.Parent.Refresh
    * Emps/Codigos nao entram aqui porque cursor_4c_Itens nao tem essas
    * colunas: a sessao vive nas properties this_cEmpsSessao/this_nCodigoSessao
    * e eh aplicada na gravacao.
    * PUBLIC: chamado pela subclasse da celula.
    *===========================================================================
    PROCEDURE NovaLinhaItemSeEnter()
        IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
            RETURN .T.
        ENDIF

        IF LASTKEY() = 13 AND USED("cursor_4c_Itens")
            INSERT INTO cursor_4c_Itens (cpros, qtds, obs) ;
                VALUES (THIS.this_cProdutoAnterior, 0, "")
            KEYBOARD "{DNARROW}" PLAIN
        ENDIF

        THIS.pgf_4c_Paginas.Page2.grd_4c_Itens.Refresh()

        RETURN .T.
    ENDPROC

    *===========================================================================
    * AjustarBotoesPorModo - Habilita/desabilita Confirmar/Cancelar (Page2)
    * conforme o modo atual. PUBLIC: chamado direto por TesteAutomatico
    * (CLAUDE.md regra #3) e pelo funil AlternarPagina() (regra #40).
    *===========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oPagina, loc_lEditando
        loc_oPagina   = THIS.pgf_4c_Paginas.Page2
        loc_lEditando = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "EXCLUIR")

        IF PEMSTATUS(loc_oPagina, "cnt_4c_BotoesAcao", 5)
            IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Confirmar", 5)
                loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = loc_lEditando OR (THIS.this_cModoAtual = "EXCLUIR")
            ENDIF
            IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Cancelar", 5)
                loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled = .T.
            ENDIF
        ENDIF
    ENDPROC

    *===========================================================================
    * HabilitarCampos - Habilita/desabilita os campos de cabecalho e a grade
    * de itens da Pagina Dados conforme o modo (VISUALIZAR/EXCLUIR = somente
    * leitura). txt_4c_Codigos nunca eh editavel (legado: getCodigos.When =
    * Return(pcEscolha='PROCURAR') - modo PROCURAR nao suportado nesta
    * migracao, regra #50 - apenas lookup por F4/digitacao, nao edicao livre).
    *===========================================================================
    PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Codigos.ReadOnly = .T.
        loc_oPagina.txt_4c_Datas.ReadOnly   = !par_lHabilitar
        loc_oPagina.txt_4c_CdGrupo.ReadOnly = !par_lHabilitar
        loc_oPagina.txt_4c_DsGrupo.ReadOnly = !par_lHabilitar
        loc_oPagina.txt_4c_CdConta.ReadOnly = !par_lHabilitar
        loc_oPagina.txt_4c_DsConta.ReadOnly = !par_lHabilitar
        loc_oPagina.txt_4c_OP.Enabled       = par_lHabilitar
        loc_oPagina.txt_4c_PesoFab.Enabled  = par_lHabilitar

        loc_oPagina.grd_4c_Itens.ReadOnly = !par_lHabilitar
        loc_oPagina.grd_4c_Itens.SetAll("ReadOnly", !par_lHabilitar, "Column")
        loc_oPagina.grd_4c_Itens.SetAll("ReadOnly", !par_lHabilitar, "TextBox")

    ENDPROC

    *===========================================================================
    * LimparCampos - Limpa os campos da Pagina Dados e reinicia a grade de
    * itens com uma linha em branco (legado: If Reccount()=0/Append Blank).
    * Chamado no caminho de INCLUIR (ProcessarOpcaoCrud), antes de
    * CarregarCabecalhoSessao reservar os novos Codigos/cidchaves.
    *===========================================================================
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page2

        loc_oPagina.txt_4c_Codigos.Value = 0
        loc_oPagina.txt_4c_Datas.Value   = {}
        loc_oPagina.txt_4c_CdGrupo.Value = ""
        loc_oPagina.txt_4c_DsGrupo.Value = ""
        loc_oPagina.txt_4c_CdConta.Value = ""
        loc_oPagina.txt_4c_DsConta.Value = ""
        loc_oPagina.txt_4c_OP.Value      = 0
        loc_oPagina.txt_4c_PesoFab.Value = 0

        THIS.this_cUltimoCdGrupo = ""
        THIS.this_cUltimoDsGrupo = ""
        THIS.this_cUltimoCdConta = ""
        THIS.this_cUltimoDsConta = ""

        IF USED("cursor_4c_Itens")
            ZAP IN cursor_4c_Itens
            APPEND BLANK IN cursor_4c_Itens
            GO TOP IN cursor_4c_Itens
            loc_oPagina.grd_4c_Itens.Refresh()
        ENDIF
    ENDPROC

    *===========================================================================
    * FormParaBO / BOParaForm - Transferem dados entre o SigLcPesBO (entidade
    * ITEM - SigCdPsi) e a linha CORRENTE de cursor_4c_Itens. Diferente do
    * padrao de form CRUD simples (1 registro <-> 1 BO): aqui cada linha da
    * grade de itens EH um registro de SigCdPsi, entao FormParaBO/BOParaForm
    * operam sobre a linha ativa, chamados de dentro de GravarItens() (regra
    * de completude - TODAS as properties do BO mapeadas, exceto this_cCid-
    * chaves, que eh tecnico/PK gerado - nunca vem do form).
    *===========================================================================
    PROTECTED PROCEDURE FormParaBO()
        IF USED("cursor_4c_Itens")
            SELECT cursor_4c_Itens
            THIS.this_oBusinessObject.this_cEmps    = THIS.this_cEmpsSessao
            THIS.this_oBusinessObject.this_nCodigos = THIS.this_nCodigoSessao
            THIS.this_oBusinessObject.this_cCpros   = ALLTRIM(cpros)
            THIS.this_oBusinessObject.this_nQtds    = qtds
            THIS.this_oBusinessObject.this_cObs     = ALLTRIM(obs)
            THIS.this_oBusinessObject.this_cTpops   = ALLTRIM(tpops)
            THIS.this_oBusinessObject.this_nNoss    = noss
            *-- Legado: o Scatter/Gather COPIA o Usuars da linha e so repoe o
            *-- usuario corrente quando ele esta vazio ("If Empty(m.Usuars) /
            *-- Replace Usuars With Usuar in CrSigCdPsi"). Sobrescrever sempre
            *-- apagaria, no ALTERAR, quem de fato pesou cada linha.
            IF EMPTY(ALLTRIM(usuars))
                THIS.this_oBusinessObject.this_cUsuars = gc_4c_UsuarioLogado
            ELSE
                THIS.this_oBusinessObject.this_cUsuars = ALLTRIM(usuars)
            ENDIF
            THIS.this_oBusinessObject.this_nPesos   = pesos
            THIS.this_oBusinessObject.this_cCunips  = ALLTRIM(cunips)
            THIS.this_oBusinessObject.this_nPeso2s  = peso2s
        ENDIF
    ENDPROC

    PROTECTED PROCEDURE BOParaForm()
        IF USED("cursor_4c_Itens")
            REPLACE cpros  WITH THIS.this_oBusinessObject.this_cCpros, ;
                    qtds   WITH THIS.this_oBusinessObject.this_nQtds, ;
                    obs    WITH THIS.this_oBusinessObject.this_cObs, ;
                    tpops  WITH THIS.this_oBusinessObject.this_cTpops, ;
                    noss   WITH THIS.this_oBusinessObject.this_nNoss, ;
                    usuars WITH THIS.this_oBusinessObject.this_cUsuars, ;
                    pesos  WITH THIS.this_oBusinessObject.this_nPesos, ;
                    cunips WITH THIS.this_oBusinessObject.this_cCunips, ;
                    peso2s WITH THIS.this_oBusinessObject.this_nPeso2s ;
                IN cursor_4c_Itens
        ENDIF
    ENDPROC

    *===========================================================================
    * BtnCancelarClick - Transcrito quase literal do legado (Grupo_Salva.
    * Cancelar.Click): INCLUIR devolve o numero reservado (fCanUniqueKey) e
    * volta para a Lista. O "DoDefault()"/"plCancelar" do legado (confirmacao
    * de saida da base class) nao tem equivalente nesta arquitetura - o botao
    * ja eh uma acao explicita do usuario, entao cancela direto.
    *===========================================================================
    PROCEDURE BtnCancelarClick()
        TRY
            IF THIS.this_cModoAtual = "INCLUIR"
                fCanUniqueKey(THIS.this_nCodigoSessao, THIS.this_cEmpsSessao + "SigCdPsc")
            ENDIF

            THIS.AlternarPagina(1)

        CATCH TO loException
            MostrarErro("Erro ao cancelar:" + CHR(13) + ;
                loException.Message, "FormSigLcPes.BtnCancelarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * BtnSalvarClick - Transcrito do legado (Grupo_Salva.Salva.Click): Do Case
    * de validacoes (Data/Grupo/Conta invalidos - CHR(13) nas 3 primeiras
    * linhas do dump; Conta acrescentada por simetria com Grupo, pois ambas
    * sao FK obrigatorias preenchidas pelo mesmo mecanismo de lookup - o dump
    * truncou logo apos "Case Empty(.getCdGrupo.Value)", regra de nunca
    * omitir silenciosamente) + grava dentro de transacao (legado cita
    * SqlExecute/Update/Commit/RollBack nos metodosFormChamados).
    *===========================================================================
    PROCEDURE BtnSalvarClick()
        LOCAL loc_oPagina, loc_lValido, loc_lSucesso, loc_nItensValidos

        loc_oPagina  = THIS.pgf_4c_Paginas.Page2
        loc_lValido  = .T.
        loc_lSucesso = .F.

        TRY
            IF THIS.this_cModoAtual != "EXCLUIR"
                DO CASE
                    CASE EMPTY(loc_oPagina.txt_4c_Datas.Value)
                        MsgAviso("C" + CHR(243) + "digo Inv" + CHR(225) + "lido!!!")
                        loc_oPagina.txt_4c_Datas.SetFocus()
                        loc_lValido = .F.

                    CASE EMPTY(ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value))
                        MsgAviso("Grupo Inv" + CHR(225) + "lido!!!")
                        loc_oPagina.txt_4c_CdGrupo.SetFocus()
                        loc_lValido = .F.

                    CASE EMPTY(ALLTRIM(loc_oPagina.txt_4c_CdConta.Value))
                        MsgAviso("Conta Inv" + CHR(225) + "lida!!!")
                        loc_oPagina.txt_4c_CdConta.SetFocus()
                        loc_lValido = .F.
                ENDCASE

                IF loc_lValido
                    loc_nItensValidos = 0
                    IF USED("cursor_4c_Itens")
                        SELECT cursor_4c_Itens
                        SCAN
                            *-- MESMO criterio do GravarItens e do laco de
                            *-- validacao do legado ("Not Empty(Cpros) And
                            *-- (Qtds > 0)"): contar linha que nao sera
                            *-- gravada faria o Confirmar passar e salvar
                            *-- sessao sem item nenhum.
                            IF !EMPTY(ALLTRIM(cpros)) AND qtds > 0
                                loc_nItensValidos = loc_nItensValidos + 1
                            ENDIF
                        ENDSCAN
                    ENDIF

                    IF loc_nItensValidos = 0
                        MsgAviso("Informe ao menos um produto na grade de itens!")
                        loc_oPagina.grd_4c_Itens.SetFocus()
                        loc_lValido = .F.
                    ENDIF
                ENDIF
            ENDIF

            IF loc_lValido
                SQLEXEC(gnConnHandle, "BEGIN TRANSACTION")

                DO CASE
                    CASE THIS.this_cModoAtual = "EXCLUIR"
                        loc_lSucesso = THIS.ExcluirSessao()
                    CASE THIS.this_cModoAtual = "INCLUIR"
                        loc_lSucesso = THIS.GravarSessao(.T.)
                    OTHERWISE  && ALTERAR
                        loc_lSucesso = THIS.GravarSessao(.F.)
                ENDCASE

                IF loc_lSucesso
                    SQLEXEC(gnConnHandle, "COMMIT TRANSACTION")
                    MsgInfo("Registro salvo com sucesso!", "Confirmar")
                    THIS.AlternarPagina(1)
                ELSE
                    SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
                ENDIF
            ENDIF

        CATCH TO loException
            SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
            MostrarErro("Erro ao salvar pesagem:" + CHR(13) + ;
                loException.Message, "FormSigLcPes.BtnSalvarClick")
        ENDTRY
    ENDPROC

    *===========================================================================
    * GravarSessao - INSERT/UPDATE em SigCdPsc (cabecalho) seguido da gravacao
    * dos itens. par_lNovo=.T. (INCLUIR): INSERT usando Codigos/cidchaves
    * reservados em CarregarCabecalhoSessao (fGerUniqueKey/fUniqueIds, regra
    * #22 - cidchaves eh a PK Fortyus, codigos eh a chave de negocio). par_l-
    * Novo=.F. (ALTERAR): UPDATE pela chave de negocio (codigos+emps).
    *===========================================================================
    PROTECTED PROCEDURE GravarSessao(par_lNovo)
        LOCAL loc_oPagina, loc_cSQL, loc_nResultado, loc_lSucesso
        loc_oPagina  = THIS.pgf_4c_Paginas.Page2
        loc_lSucesso = .F.

        IF par_lNovo
            loc_cSQL = "INSERT INTO SigCdPsc" + ;
                " (cidchaves, emps, codigos, datas, grupos, contas," + ;
                "  numbals, procbals)" + ;
                " VALUES (" + ;
                EscaparSQL(ALLTRIM(THIS.this_cCidchavesSessao))         + ", " + ;
                EscaparSQL(THIS.this_cEmpsSessao)                       + ", " + ;
                FormatarNumeroSQL(THIS.this_nCodigoSessao, 0)           + ", " + ;
                FormatarDataSQL(loc_oPagina.txt_4c_Datas.Value)         + ", " + ;
                EscaparSQL(ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value))   + ", " + ;
                EscaparSQL(ALLTRIM(loc_oPagina.txt_4c_CdConta.Value))   + ", 0, 0)"
        ELSE
            loc_cSQL = "UPDATE SigCdPsc SET" + ;
                " datas = "  + FormatarDataSQL(loc_oPagina.txt_4c_Datas.Value)       + "," + ;
                " grupos = " + EscaparSQL(ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value)) + "," + ;
                " contas = " + EscaparSQL(ALLTRIM(loc_oPagina.txt_4c_CdConta.Value)) + ;
                " WHERE codigos = " + FormatarNumeroSQL(THIS.this_nCodigoSessao, 0) + ;
                " AND emps = "      + EscaparSQL(THIS.this_cEmpsSessao)
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

        IF loc_nResultado < 0
            MsgErro("Erro ao gravar sess" + CHR(227) + "o de pesagem:" + CHR(13) + ;
                CapturarErroSQL(), "Erro SQL")
        ELSE
            *-- ALTERAR: apaga e regrava os itens - cursor_4c_Itens nao
            *-- rastreia a PK (cidchaves) linha a linha, so os campos visiveis
            *-- na grade, entao delete+reinsert eh o padrao coerente com o
            *-- cursor (regra #34/#48 - nao ha "diff" possivel sem a PK).
            IF !par_lNovo
                loc_cSQL = "DELETE FROM SigCdPsi WHERE codigos = " + ;
                    FormatarNumeroSQL(THIS.this_nCodigoSessao, 0) + ;
                    " AND emps = " + EscaparSQL(THIS.this_cEmpsSessao)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
            ENDIF

            IF loc_nResultado >= 0
                loc_lSucesso = THIS.GravarItens()
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * GravarItens - Persiste cada linha valida (Cpros preenchido) de
    * cursor_4c_Itens via SigLcPesBO (FormParaBO + NovoRegistro + Salvar -
    * sempre INSERT, pois GravarSessao ja apagou os itens antigos no caso de
    * ALTERAR).
    *===========================================================================
    PROTECTED PROCEDURE GravarItens()
        LOCAL loc_lSucesso
        loc_lSucesso = .T.

        IF USED("cursor_4c_Itens")
            SELECT cursor_4c_Itens
            SCAN
                *-- Legado: "If Not Empty(Cpros) And (Qtds > 0)" - linha com
                *-- quantidade zero NAO vira item de pesagem.
                IF loc_lSucesso AND !EMPTY(ALLTRIM(cpros)) AND qtds > 0
                    *-- NovoRegistro() ANTES do FormParaBO(): ele chama
                    *-- LimparDados(), que zera as properties da entidade -
                    *-- invertido, a cada linha o estado recem-copiado seria
                    *-- descartado e o INSERT iria em branco.
                    THIS.this_oBusinessObject.NovoRegistro()
                    THIS.FormParaBO()
                    IF !THIS.this_oBusinessObject.Salvar()
                        loc_lSucesso = .F.
                    ENDIF
                ENDIF
            ENDSCAN
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * ExcluirSessao - DELETE dos itens (SigCdPsi) e do cabecalho (SigCdPsc)
    * da sessao em edicao.
    *===========================================================================
    PROTECTED PROCEDURE ExcluirSessao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        loc_cSQL = "DELETE FROM SigCdPsi WHERE codigos = " + ;
            FormatarNumeroSQL(THIS.this_nCodigoSessao, 0) + ;
            " AND emps = " + EscaparSQL(THIS.this_cEmpsSessao)
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

        IF loc_nResultado < 0
            MsgErro("Erro ao excluir itens da pesagem:" + CHR(13) + ;
                CapturarErroSQL(), "Erro SQL")
        ELSE
            loc_cSQL = "DELETE FROM SigCdPsc WHERE codigos = " + ;
                FormatarNumeroSQL(THIS.this_nCodigoSessao, 0) + ;
                " AND emps = " + EscaparSQL(THIS.this_cEmpsSessao)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado < 0
                MsgErro("Erro ao excluir sess" + CHR(227) + "o de pesagem:" + CHR(13) + ;
                    CapturarErroSQL(), "Erro SQL")
            ELSE
                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *===========================================================================
    * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
    * (Pages de PageFrames e Controls de Containers)
    *===========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_nI, loc_oObjeto, loc_nP

        IF VARTYPE(par_oContainer) != "O"
            RETURN
        ENDIF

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
    * Destroy - Libera referencia do Business Object
    *===========================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        IF USED("cursor_4c_Dados")
            USE IN cursor_4c_Dados
        ENDIF

        IF USED("cursor_4c_Itens")
            USE IN cursor_4c_Itens
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
