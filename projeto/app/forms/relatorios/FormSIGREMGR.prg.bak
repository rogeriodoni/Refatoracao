*==============================================================================
* FORMSIGREMGR.PRG
* Relatorio de Movimentacao por Grupo
* Tipo: REPORT (Form herda FormBase, BO herda RelatorioBase)
* Migrado de: SIGREMGR.SCX (classe legada frmrelatorio)
*
* FASE 3/8 - Form - Estrutura Base
*   * Propriedades visuais da classe (Width=800, Height=300, ControlBox=.F. -
*     exatos do SCX legado, secao "PROPRIEDADES DE: SIGREMGR")
*   * Init()                - delega para FormBase.Init(), que chama
*                             THIS.InicializarForm() (NUNCA chamar duas vezes)
*   * InicializarForm()     - Caption + Picture de fundo, instancia o
*                             SIGREMGRBO e executa a carga auxiliar que o
*                             PROCEDURE Init legado fazia (CrSigCdEmp e
*                             CrSigCdPam), montando em seguida a casca visual
*   * ConfigurarCabecalho() - cnt_4c_Cabecalho, equivalente ao cntSombra que o
*                             frmrelatorio legado herda do framework.vcx
*                             (Top=0, Height=80, BackColor 100,100,100)
*   * ConfigurarBotoes()    - cmg_4c_Botoes, equivalente ao btnReport legado
*                             (Visualizar / Imprimir / Arquivos Email /
*                             Encerrar)
*   * ConfigurarPageFrame() - pgf_4c_Paginas com UMA pagina ("Filtros"), a
*                             superficie em que os campos de filtro do legado
*                             sao recriados
*   * AlternarPagina()      - funil unico de navegacao entre as Pages
*   * Destroy()             - libera o BO e delega para FormBase.Destroy()
*
* OFFSET DE TOP PARA OS CONTROLES DE FILTRO (Fases 4 a 6)
*   pgf_4c_Paginas.Top = 80, logo todo controle criado em
*   pgf_4c_Paginas.Page1 usa:  Top_migrado = Top_legado - 80
*   O valor 80 (e nao 85) vem do proprio SCX: o controle mais alto da tela
*   legada eh get_cd_moeda / get_ds_moeda em Top = 84, que com offset 85
*   cairia em Top = -1 e seria RECORTADO pela Page. Com offset 80 ele fica em
*   Top = 4, logo abaixo da faixa do cabecalho (que tem Height = 80).
*   Conferencia do rodape: fwoption1 (Top=268, Height=25) -> 188..213, dentro
*   dos 220px de altura util da Page.
*
* FASE 4/8 - Form - Filtros (1a metade: Moeda / Empresa / Periodo / Grupo de
*   Estoque contabil)
*   SIGREMGR eh um frmrelatorio FLAT (analise.json: "temGrid": false) - nao
*   ha Page de Lista nem botoes CRUD a acrescentar aqui. O que esta fase
*   entrega eh ConfigurarPaginaLista(), que povoa pgf_4c_Paginas.Page1 com a
*   PRIMEIRA metade dos campos de filtro do legado (layout.json, Top ja com
*   o offset -80 aplicado). A segunda metade (Conta de Estoque, Grupo de
*   Produto, Fornecedor, Preco) fica para a Fase 5; os lookups (fwBuscaExt/
*   fAcessoContab/fAcessoContas/fAcessoEmpresa do comportamento.json) ficam
*   para a Fase 6.
*
* FASE 5/8 - Form - Filtros (2a metade: Conta de Estoque / Grupo de Produto /
*   Fornecedor / Preco)
*   Entrega ConfigurarPaginaDados(), chamado no InicializarForm logo depois de
*   ConfigurarPaginaLista. Como o form eh FLAT (sem Page de Dados), os dois
*   metodos povoam a MESMA pgf_4c_Paginas.Page1 - a divisao eh so a das fases
*   da migracao, nao de superficie. Os 11 controles restantes do layout.json
*   entram aqui (lbl_estoque, get_cd_estoque, get_ds_estoque, lbl_grupo,
*   get_grupo, get_grupo_desc, Say3, getFornecedor, getDesFornecedor, Say2 e
*   fwoption1), fechando os 26 objetos do SCX legado.
*   Format/MaxLength/FontSize/Alignment/BackStyle/BorderStyle/SpecialEffect
*   transcritos do dump controle a controle; os mesmos pares que faltavam nos
*   campos da Fase 4 foram acrescentados la tambem, para a tela inteira ficar
*   com o comportamento de digitacao do legado.
*   Lookups e BINDEVENT -> Fase 6. FormParaRelatorio -> Fase 7.
*
* FASE 6/8 - Form - Lookups dos 6 pares codigo/descricao
*   Nenhuma das tres familias de funcao global do legado (fwBuscaExt, usada em
*   Moeda e Grupo de Produto; fAcessoEmpresa, usada em Empresa; fAcessoContab/
*   fAcessoContas, usadas em Grupo do Estoque e, dentro dele, Conta do
*   Estoque, e em Fornecedor dentro do grupo padrao SigCdPam.grpadfors) foi
*   portada (regra CLAUDE.md #27) - cada par virou SQL exato (SELECT TOP 1)
*   no LostFocus do codigo e da descricao, com picker FormBuscaAuxiliar no
*   miss (LIKE prefix do valor digitado, nunca MsgAviso + apagar o digitado -
*   regra #50), no mesmo molde ja usado em Formsigremef.prg/FormSIGREMCD.prg
*   (mesma familia de telas REM):
*     ValidarCdMoeda/ValidarDsMoeda/AbrirBuscaMoeda           -> SigCdMoe
*     ValidarCdEmpresa/ValidarDsEmpresa/AbrirBuscaEmpresa     -> SigCdEmp
*     ValidarCdGrEstoque/ValidarDsGrEstoque/AbrirBuscaGrEstoque -> SigCdGcr
*     ValidarCdEstoque/ValidarDsEstoque/AbrirBuscaEstoque     -> SigCdCli
*       (filtrado por Grupos = Grupo do Estoque)
*     ValidarCdGrupo/ValidarDsGrupo/AbrirBuscaGrupo           -> SigCdGrp
*     ValidarCdFornecedor/ValidarDsFornecedor/AbrirBuscaFornecedor -> SigCdCli
*       (filtrado por Grupos = this_oRelatorio.this_cGrupoFornecedorPadrao,
*       carregado por CarregarAuxiliares no InicializarForm)
*   ConfigurarEventosLookup() concentra os 12 BINDEVENT (chamado no
*   InicializarForm, logo depois de ConfigurarPaginaDados). AtualizarEstadoDe
*   scricoes() reproduz os 6 PROCEDURE When do legado (campo de descricao so
*   digitavel enquanto o codigo esta vazio), chamado no InicializarForm e no
*   fim de cada Validar*.
*   BtnVisualizarClick/BtnImprimirClick/BINDEVENT dos 4 Buttons do
*   cmg_4c_Botoes e FormParaRelatorio -> Fase 7.
*
* FASE 7/8 - Form - Eventos Principais
*   ConfigurarEventosBotoes() liga os 4 Buttons(N) do cmg_4c_Botoes
*   (BINDEVENT no Buttons(N), nunca no CommandGroup - regra do framework
*   frmrelatorio: btnReport eh CommandGroup, cada botao eh um Buttons(N)):
*     Buttons(1) Visualizar -> BtnVisualizarClick (PROCEDURE visualizacao legado)
*     Buttons(2) Imprimir   -> BtnImprimirClick   (PROCEDURE impressao legado)
*     Buttons(3) Arquivos Email -> BtnEmailClick  (This.Value=3 do btnReport.Click
*       do framework.vcx - fGerPDFCreator/SigPrPdf nao portados, regra CLAUDE.md
*       #27; usa o GerarExcel canonico do BO, mesmo padrao de Formsigremef.prg)
*     Buttons(4) Encerrar   -> BtnEncerrarClick (This.Value=4 do btnReport.Click:
*       ThisForm.Release)
*   FormParaRelatorio() espelha os 11 filtros da tela para o SIGREMGRBO,
*   equivalente ao bloco de variaveis lido no inicio do PROCEDURE processamento
*   legado (GrEsto/GrCont/GrProd/lcMoed/lcEmpr/lcForn/TipVal/DatIni/DatFin).
*
* FASE 8/8 - Form - Eventos Auxiliares e Consolidacao Final
*   SIGREMGR eh frmrelatorio FLAT (analise.json: "temGrid": false) - nao ha
*   Page de Lista/Dados nem operacoes CRUD. Os metodos de consolidacao
*   existem assim mesmo, MAPEADOS sobre a superficie real do relatorio, no
*   mesmo molde dos demais frmrelatorio ja migrados (107 dos 116 forms de
*   projeto\app\forms\relatorios, referencia direta FormSIGREMCD.prg - mesma
*   familia de telas REM). Cada um tem trabalho REAL; nenhum eh stub:
*     LimparCampos()       - zera os 11 filtros da tela e devolve o
*                            OptionGroup de Preco ao Value = 1 (default da
*                            classe fwoption legada), que eh o estado em que o
*                            Init legado deixa a tela (ele so pre-carrega
*                            CrSigCdEmp/CrSigCdPam, sem preencher filtro algum).
*                            PROTECTED (herdado do FormBase, regra #51) -
*                            chamado de dentro, por BtnCancelarClick
*     HabilitarCampos()    - liga/desliga os campos de filtro em bloco,
*                            respeitando os PROCEDURE When do legado (campo de
*                            descricao so digitavel com o codigo vazio) por
*                            delegacao a AtualizarEstadoDescricoes
*     AjustarBotoesPorModo() - estado dos 4 Buttons(N) do cmg_4c_Botoes;
*                            Encerrar NUNCA eh desabilitado (eh a unica saida
*                            da tela, que nao tem ControlBox)
*     CarregarLista()      - carga auxiliar do PROCEDURE Init legado
*                            (CrSigCdEmp = empresa logada, CrSigCdPam =
*                            grpadfors) via SIGREMGRBO.CarregarAuxiliares, mais
*                            o estado inicial dos campos de descricao. Em
*                            gb_4c_ValidandoUI/gb_4c_ModoTeste nao toca no SQL
*     FormParaBO()         - nome canonico do projeto para o mapeamento
*                            tela -> BO; delega para FormParaRelatorio (Fase 7),
*                            que eh a transferencia de verdade (fonte unica)
*     BOParaForm()         - caminho inverso (BO -> tela), usado por
*                            BtnCancelarClick e por quem precise repor na tela
*                            os filtros que o BO esta carregando
*     BtnCancelarClick()   - limpa os filtros, reabilita os campos e devolve o
*                            foco ao primeiro campo da tela (Moeda)
*     BtnSalvarClick()     - nome canonico do botao de acao; num frmrelatorio a
*                            acao que "efetiva" a tela eh IMPRIMIR, entao
*                            delega para BtnImprimirClick (mesmo padrao de
*                            FormSIGREMCD.prg e de outros 74 forms REPORT) -
*                            NAO existe botao novo na tela, os 4 Buttons(N) do
*                            cmg_4c_Botoes continuam sendo os unicos (PILAR 1)
*   Item final desta fase: integracao no menu (migration_guide.md
*   "Integracao") - DEFINE BAR 189 + ON SELECTION BAR 189 OF popRelatorios +
*   PROCEDURE AbrirFormSIGREMGR() (GarantirClasse + CREATEOBJECT + Show fora
*   do TRY, regra #29), no mesmo padrao de AbrirFormSIGREMCD em
*   projeto\app\menu\menu.prg.
*==============================================================================

DEFINE CLASS FormSIGREMGR AS FormBase

    *-- Dimensoes e aparencia (Width=800/Height=300 exatos do SCX legado)
    Height       = 300
    Width        = 800
    DataSession  = 2
    ShowWindow   = 1
    WindowType   = 1
    AutoCenter   = .T.
    BorderStyle  = 2
    ControlBox   = .F.
    MaxButton    = .F.
    MinButton    = .F.
    TitleBar     = 0
    ClipControls = .F.
    Themes       = .F.
    ShowTips     = .T.

    *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
    this_oRelatorio    = .NULL.
    this_cMensagemErro = ""

    *-- Guarda de reentrancia dos lookups: FormBuscaAuxiliar eh MODAL, tira o
    *-- foco do campo que o abriu e pode redisparar o proprio evento - sem
    *-- esta flag dois pickers sobem empilhados.
    this_lEmLookup     = .F.

    *--------------------------------------------------------------------------
    * Init - Delega para FormBase.Init(), que por sua vez chama
    *   THIS.InicializarForm(). NAO chamar InicializarForm aqui tambem: a
    *   segunda passagem refaz os AddObject e estoura "A member object with
    *   this name already exists".
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Monta a estrutura base da tela de filtros
    *   1. Caption e textura de fundo
    *   2. Instancia o SIGREMGRBO
    *   3. Carga auxiliar do PROCEDURE Init legado (razao social da empresa
    *      logada em SigCdEmp e grupo padrao de fornecedor em SigCdPam). O
    *      legado abortava a abertura da tela quando qualquer das duas
    *      consultas falhava (MessageBox "Favor reinicializar o processo." +
    *      Return .F.) - mesmo comportamento aqui.
    *   4. Cabecalho escuro + botoes do relatorio + PageFrame de filtros
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar, loc_lPularSQL, loc_oErro

        loc_lSucesso   = .F.
        loc_lContinuar = .T.

        TRY
            THIS.Caption = "Relat" + CHR(243) + "rio de Movimenta" + ;
                           CHR(231) + CHR(227) + "o por Grupo"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- BO de relatorio (equivalente ao ThisForm.poDataMgr legado)
            THIS.this_oRelatorio = CREATEOBJECT("SIGREMGRBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                THIS.this_cMensagemErro = "Erro ao criar SIGREMGRBO"
                MsgErro("Erro ao criar SIGREMGRBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                loc_lContinuar = .F.
            ENDIF

            *-- Carga auxiliar do Init legado. Pulada quando so a UI esta sendo
            *-- validada ou em modo de teste: nesses cenarios gnConnHandle nao
            *-- aponta para uma conexao real e o SQLEXEC falharia a toa.
            IF loc_lContinuar
                loc_lPularSQL = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
                                (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)

                *-- Handle de conexao conferido em IF aninhado, nunca no mesmo
                *-- AND da expressao acima: VFP9 avalia os dois lados do AND, e
                *-- ler gnConnHandle quando ele nem existe estouraria
                *-- "Variable GNCONNHANDLE is not found."
                IF !loc_lPularSQL
                    IF TYPE("gnConnHandle") != "N"
                        loc_lPularSQL = .T.
                    ELSE
                        IF gnConnHandle < 1
                            loc_lPularSQL = .T.
                        ENDIF
                    ENDIF
                ENDIF

                IF !loc_lPularSQL
                    IF !THIS.this_oRelatorio.CarregarAuxiliares()
                        THIS.this_cMensagemErro = THIS.this_oRelatorio.ObterMensagemErro()
                        loc_lContinuar = .F.
                    ENDIF
                ENDIF
            ENDIF

            IF loc_lContinuar
                *-- Faixa escura superior com o titulo (cntSombra legado)
                THIS.ConfigurarCabecalho()

                *-- Botoes do relatorio (btnReport legado)
                THIS.ConfigurarBotoes()

                *-- Superficie dos campos de filtro
                THIS.ConfigurarPageFrame()

                *-- Primeira metade dos campos de filtro (Moeda/Empresa/
                *-- Periodo/Grupo de Estoque contabil) - ver cabecalho FASE 4/8
                THIS.ConfigurarPaginaLista()

                *-- Segunda metade dos campos de filtro (Conta de Estoque/
                *-- Grupo de Produto/Fornecedor/Preco) - ver cabecalho FASE 5/8
                THIS.ConfigurarPaginaDados()

                *-- BINDEVENT dos 6 pares de lookup (Moeda/Empresa/Grupo do
                *-- Estoque/Conta do Estoque/Grupo de Produto/Fornecedor) -
                *-- ver cabecalho FASE 6/8
                THIS.ConfigurarEventosLookup()
                THIS.AtualizarEstadoDescricoes()

                *-- BINDEVENT dos 4 botoes do relatorio (Visualizar/Imprimir/
                *-- Arquivos Email/Encerrar) - ver cabecalho FASE 7/8
                THIS.ConfigurarEventosBotoes()

                *-- Estado inicial dos 4 Buttons(N) pelo funil unico, em vez de
                *-- deixar cada botao no Enabled que o AddObject deu - ver
                *-- cabecalho FASE 8/8
                THIS.AjustarBotoesPorModo()

                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                THIS.AlternarPagina(1)

                *-- NUNCA atribuir THIS.Visible = .T. aqui: InicializarForm roda
                *-- DENTRO do CREATEOBJECT, antes do Show(), e exibir a janela
                *-- neste ponto torna WindowType READ-ONLY (medido no VFP9) - o
                *-- harness de teste, que faz loForm.WindowType = 0 antes de
                *-- mostrar em modo nao-modal, estouraria "Property WINDOWTYPE
                *-- is read-only." Quem exibe a tela eh o Show(). Os containers
                *-- internos (cnt_/cmg_/pgf_) sim levam .Visible = .T. explicito,
                *-- porque AddObject os cria invisiveis.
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
    * ConfigurarCabecalho - Faixa escura superior com o titulo do relatorio
    *   Equivalente ao cntSombra que o frmrelatorio legado herda do
    *   framework.vcx (Top=0, Left=-1, Width=800, Height=80,
    *   BackColor=100,100,100, BorderWidth=0) - por isso nao aparece na secao
    *   de propriedades do SCX especifico do SIGREMGR, que so renomeia os dois
    *   labels. O label de sombra fica 2px deslocado para dar relevo ao titulo
    *   branco desenhado por cima.
    *   AutoSize fica em .F.: com AutoSize=.T. o Label criado por AddObject
    *   ignora a Width e caption longo passaria por tras dos botoes.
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

            *-- Sombra (preta, deslocada 2px) - lblSombra legado
            .AddObject("lbl_4c_Sombra", "Label")
            WITH .lbl_4c_Sombra
                .Top       = 22
                .Left      = 22
                .Width     = THIS.Width
                .Height    = 30
                .AutoSize  = .F.
                .Caption   = "Relat" + CHR(243) + "rio de Movimenta" + ;
                             CHR(231) + CHR(227) + "o por Grupo"
                .FontName  = "Tahoma"
                .FontSize  = 14
                .FontBold  = .T.
                .ForeColor = RGB(0, 0, 0)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH

            *-- Titulo (branco, sobre a sombra) - lblTitulo legado
            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Top       = 20
                .Left      = 20
                .Width     = THIS.Width
                .Height    = 30
                .AutoSize  = .F.
                .Caption   = "Relat" + CHR(243) + "rio de Movimenta" + ;
                             CHR(231) + CHR(227) + "o por Grupo"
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
    * ConfigurarBotoes - CommandGroup dos botoes do relatorio (btnReport legado)
    *   Geometria do grupo transcrita do SCX (btnReport.Left=526,
    *   btnReport.Top=3); Width/Height nao sao sobrescritos pelo SCX, entao
    *   valem os do framework (273 x 80). Os quatro botoes tambem vem do SCX:
    *   Visualiza/Imprime/DocExcel/Sair em Top=2 e Left=6/72/138/204, com a
    *   Width/Height do framework (65 x 70) - 204+65 = 269, dentro dos 273 do
    *   grupo (nenhum botao sai cortado).
    *   O rotulo visual canonico do terceiro botao eh "Arquivos Email" (o nome
    *   interno legado "DocExcel" eh apenas o Name do objeto).
    *   Os eventos Click sao vinculados nas fases de eventos.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        WITH THIS.cmg_4c_Botoes
            .Top           = 3
            .Left          = 526
            .Width         = 273
            .Height        = 80
            .ButtonCount   = 4
            .BackStyle     = 0
            .BorderStyle   = 0
            .BorderColor   = RGB(136, 189, 188)
            .SpecialEffect = 1
            .Themes        = .F.
            .Visible       = .T.

            *-- Visualiza - PROCEDURE visualizacao legado (Report Form Preview)
            WITH .Buttons(1)
                .Top             = 2
                .Left            = 6
                .Width           = 65
                .Height          = 70
                .Caption         = "\<Visualizar"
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
                .WordWrap        = .F.
                .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + ;
                                   CHR(237) + "deo"
                .Themes          = .F.
                .Visible         = .T.
            ENDWITH

            *-- Imprime - PROCEDURE impressao legado (To Printer Prompt)
            WITH .Buttons(2)
                .Top             = 2
                .Left            = 72
                .Width           = 65
                .Height          = 70
                .Caption         = "\<Imprimir"
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
                .BackColor       = RGB(255, 255, 255)
                .ForeColor       = RGB(90, 90, 90)
                .Picture         = gc_4c_CaminhoIcones + "relatorio_impressora_26.jpg"
                .PicturePosition = 13
                .SpecialEffect   = 0
                .MousePointer    = 15
                .WordWrap        = .F.
                .ToolTipText     = "Enviar o Relat" + CHR(243) + "rio Para Impressora"
                .Themes          = .F.
                .Visible         = .T.
            ENDWITH

            *-- DocExcel - geracao do arquivo para envio (rotulo "Arquivos Email")
            WITH .Buttons(3)
                .Top             = 2
                .Left            = 138
                .Width           = 65
                .Height          = 70
                .Caption         = "\<Arquivos Email"
                .WordWrap        = .T.
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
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

            *-- Sair - PROCEDURE sair legado (Cancel=.T. para responder ao ESC)
            WITH .Buttons(4)
                .Top             = 2
                .Left            = 204
                .Width           = 65
                .Height          = 70
                .Caption         = "\<Encerrar"
                .WordWrap        = .T.
                .Cancel          = .T.
                .FontName        = "Comic Sans MS"
                .FontSize        = 8
                .FontBold        = .T.
                .FontItalic      = .T.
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
    * ConfigurarPageFrame - Superficie dos campos de filtro
    *   O SIGREMGR legado eh um frmrelatorio FLAT: tem UMA unica tela de
    *   parametros, sem aba nenhuma. Por isso o PageFrame nasce com
    *   PageCount = 1 e Tabs = .F. - acrescentar uma segunda Page "Dados"
    *   inventaria uma superficie que o legado nao tem.
    *   Top = 80 encosta a Page no rodape da faixa do cabecalho, que eh o
    *   offset usado para transcrever o Top de cada filtro (ver o cabecalho
    *   deste arquivo). Left = -1 / Width = Width + 2 escondem a moldura
    *   lateral do PageFrame, igual ao cntSombra legado (Left = -1).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        LOCAL loc_oPgf

        THIS.AddObject("pgf_4c_Paginas", "PageFrame")
        loc_oPgf = THIS.pgf_4c_Paginas

        *-- PageCount OBRIGATORIAMENTE antes de referenciar Page1
        loc_oPgf.PageCount = 1

        loc_oPgf.Top    = 80
        loc_oPgf.Left   = -1
        loc_oPgf.Width  = THIS.Width + 2
        loc_oPgf.Height = THIS.Height - 80
        loc_oPgf.Tabs   = .F.

        *-- Page1 configurada FORA de WITH (referencia direta). PageFrame nao
        *-- tem BackColor/ForeColor/BackStyle; a Page tem - por isso a cor e a
        *-- textura de fundo vao na Page, nunca no PageFrame.
        loc_oPgf.Page1.Caption   = "Filtros"
        loc_oPgf.Page1.FontName  = "Tahoma"
        loc_oPgf.Page1.FontSize  = 8
        loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
        loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
        loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)

        loc_oPgf.Visible    = .T.
        loc_oPgf.ActivePage = 1
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaLista - Primeira metade dos campos de filtro do legado
    *   (layout.json, secao "objects"): Moeda (get_cd_moeda/get_ds_moeda),
    *   Empresa (getCdEmpresa/getDsEmpresa), Periodo (get_dt_inicial/
    *   get_dt_final) e Grupo de Estoque contabil (get_Cd_GrEstoque/
    *   get_Ds_GrEstoque). Nomes dos objetos conforme mapeamento.json.
    *   Top de cada controle = Top do legado - 80 (offset do pgf_4c_Paginas,
    *   ver cabecalho do arquivo). Os lookups (fwBuscaExt/fAcessoContab/
    *   fAcessoEmpresa) e os BINDEVENT de Valid/LostFocus ficam para a Fase 6.
    *   A segunda metade dos campos (Conta de Estoque, Grupo de Produto,
    *   Fornecedor, Preco) fica para a Fase 5.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPag

        loc_oPag = THIS.pgf_4c_Paginas.Page1

        *-- Moeda (lookup SigCdMoe: get_cd_moeda / get_ds_moeda do legado)
        loc_oPag.AddObject("lbl_4c_Lbl_moeda", "Label")
        WITH loc_oPag.lbl_4c_Lbl_moeda
            .Top       = 8
            .Left      = 233
            .Width     = 41
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Moeda :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPag.AddObject("txt_4c__cd_moeda", "TextBox")
        WITH loc_oPag.txt_4c__cd_moeda
            .Top           = 4
            .Left          = 278
            .Width         = 31
            .Height        = 23
            .Value         = ""
            .FontName      = "Tahoma"
            .FontSize      = 9
            .Alignment     = 0
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Format        = "K"
            .MaxLength     = 3
            .ForeColor     = RGB(0, 0, 0)
            .Visible       = .T.
        ENDWITH

        loc_oPag.AddObject("txt_4c__ds_moeda", "TextBox")
        WITH loc_oPag.txt_4c__ds_moeda
            .Top       = 4
            .Left      = 360
            .Width     = 115
            .Height    = 23
            .Value     = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Format    = "K"
            .MaxLength = 15
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *-- Empresa (lookup SigCdEmp: getCdEmpresa / getDsEmpresa do legado)
        loc_oPag.AddObject("lbl_4c_Lbl_empresa", "Label")
        WITH loc_oPag.lbl_4c_Lbl_empresa
            .Top       = 34
            .Left      = 224
            .Width     = 50
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Empresa :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- MaxLength = 3 obrigatorio: SigCdEmp.Cemps eh char(3) e codigo mais
        *-- curto nao casa o WHERE da consulta do relatorio.
        loc_oPag.AddObject("txt_4c_CdEmpresa", "TextBox")
        WITH loc_oPag.txt_4c_CdEmpresa
            .Top       = 29
            .Left      = 278
            .Width     = 31
            .Height    = 25
            .Value     = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 0
            .Format    = "K"
            .MaxLength = 3
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        loc_oPag.AddObject("txt_4c_DsEmpresa", "TextBox")
        WITH loc_oPag.txt_4c_DsEmpresa
            .Top       = 29
            .Left      = 360
            .Width     = 290
            .Height    = 25
            .Value     = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Format    = "K"
            .MaxLength = 40
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *-- Periodo (get_dt_inicial / get_dt_final do legado - classe
        *-- fweditdata; sem lookup, so par de datas)
        loc_oPag.AddObject("lbl_4c_Lbl_periodo", "Label")
        WITH loc_oPag.lbl_4c_Lbl_periodo
            .Top       = 61
            .Left      = 229
            .Width     = 45
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Per" + CHR(237) + "odo :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- Alignment = 3 (centralizado) vem da classe fweditdata do framework,
        *-- que eh a classe dos dois campos de data no SCX; o default do
        *-- TextBox base eh 0 e deixaria a data encostada a esquerda.
        loc_oPag.AddObject("txt_4c__dt_inicial", "TextBox")
        WITH loc_oPag.txt_4c__dt_inicial
            .Top       = 56
            .Left      = 278
            .Width     = 80
            .Height    = 25
            .Value     = {}
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 3
            .Format    = "K"
            .MaxLength = 10
            .ForeColor = RGB(0, 0, 0)
            .Themes    = .F.
            .Visible   = .T.
        ENDWITH

        loc_oPag.AddObject("lbl_4c_Lbl_periodo_a", "Label")
        WITH loc_oPag.lbl_4c_Lbl_periodo_a
            .Top       = 61
            .Left      = 363
            .Width     = 8
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "a"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPag.AddObject("txt_4c__dt_final", "TextBox")
        WITH loc_oPag.txt_4c__dt_final
            .Top       = 56
            .Left      = 378
            .Width     = 80
            .Height    = 25
            .Value     = {}
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Alignment = 3
            .Format    = "K"
            .MaxLength = 10
            .ForeColor = RGB(0, 0, 0)
            .Themes    = .F.
            .Visible   = .T.
        ENDWITH

        *-- Grupo de Estoque contabil (lookup fAcessoContab: get_Cd_GrEstoque
        *-- / get_Ds_GrEstoque do legado - grupo do plano de contas, nivel
        *-- acima da Conta de Estoque que a Fase 5 acrescenta)
        loc_oPag.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPag.lbl_4c_Label1
            .Top       = 88
            .Left      = 179
            .Width     = 95
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Grupo de Estoque :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPag.AddObject("txt_4c__Cd_GrEstoque", "TextBox")
        WITH loc_oPag.txt_4c__Cd_GrEstoque
            .Top       = 83
            .Left      = 278
            .Width     = 80
            .Height    = 25
            .Value     = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Format    = "!"
            .MaxLength = 10
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        loc_oPag.AddObject("txt_4c__Ds_GrEstoque", "TextBox")
        WITH loc_oPag.txt_4c__Ds_GrEstoque
            .Top       = 83
            .Left      = 360
            .Width     = 290
            .Height    = 25
            .Value     = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Format    = "!"
            .MaxLength = 20
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarPaginaDados - Segunda metade dos campos de filtro do legado
    *   Complementa ConfigurarPaginaLista (Fase 4) na MESMA superficie
    *   (pgf_4c_Paginas.Page1): SIGREMGR eh um frmrelatorio FLAT, nao ha Page
    *   de Dados separada. Campos entregues aqui, de cima para baixo
    *   (layout.json + secao "PROPRIEDADES DE:" do dump legado):
    *     Conta de Estoque  lbl_estoque / get_cd_estoque / get_ds_estoque
    *     Grupo de Produto  lbl_grupo   / get_grupo      / get_grupo_desc
    *     Fornecedor        Say3        / getFornecedor  / getDesFornecedor
    *     Preco             Say2        / fwoption1 (3 opcoes)
    *   Nomes dos objetos conforme mapeamento.json.
    *
    *   Top de cada controle = Top do legado - 80 (offset do pgf_4c_Paginas,
    *   ver cabecalho do arquivo). Conferencia do rodape: obj_4c_Fwoption1
    *   fica em 188..213, dentro dos 220px de altura util da Page.
    *
    *   Format / MaxLength / FontSize / Alignment / BackStyle / BorderStyle /
    *   SpecialEffect sao TRANSCRITOS do dump, controle a controle - Format
    *   "!" forca MAIUSCULA e MaxLength limita o que o usuario digita, logo
    *   descartar qualquer um dos dois muda o comportamento da tela. Override
    *   VAZIO do Form Designer (InputMask = "" / ToolTipText = "") NAO eh
    *   transcrito. Campo sem FontSize proprio no dump herda os 8 do
    *   frmrelatorio; get_cd_estoque e get_grupo declaram 9.
    *
    *   getFornecedor / getDesFornecedor sao da classe fwget do framework
    *   (Height = 23, Format = "K", Themes = .F., DisabledBackColor
    *   192,192,192) - os valores de classe entram explicitos porque o SCX so
    *   sobrescreve Left/Top/Width/MaxLength/ForeColor. getDesFornecedor NAO
    *   declara MaxLength no legado e a classe tambem nao impoe nenhum: fica
    *   sem limite, como no original (campo de filtro, nunca gravado).
    *
    *   Os lookups (fAcessoContas no Fornecedor e na Conta de Estoque,
    *   fwBuscaExt sobre SigCdGrp no Grupo de Produto) e os BINDEVENT de
    *   LostFocus/KeyPress ficam para a Fase 6; o espelhamento destes campos
    *   para o SIGREMGRBO (FormParaRelatorio) fica para a Fase 7.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaDados()
        LOCAL loc_oPag

        loc_oPag = THIS.pgf_4c_Paginas.Page1

        *-- Conta de Estoque (lookup fAcessoContas, nivel abaixo do Grupo de
        *-- Estoque entregue na Fase 4: get_cd_estoque / get_ds_estoque do
        *-- legado - alimenta SigMvHst.Grupos no processamento)
        *-- O label vem ANTES do campo de proposito: a caixa do Label eh
        *-- transparente (BackStyle = 0) e, criada depois, bloquearia o clique
        *-- no TextBox vizinho.
        loc_oPag.AddObject("lbl_4c_Lbl_estoque", "Label")
        WITH loc_oPag.lbl_4c_Lbl_estoque
            .Top       = 115
            .Left      = 179
            .Width     = 95
            .Height    = 15
            *-- AutoSize = .F. mesmo o dump declarando .T.: em Label criado por
            *-- AddObject o AutoSize eh no-op (a Width fica nos 100 do default)
            *-- e, com WordWrap, ainda descarta a Height. Width/Height acima
            *-- sao os que o Form Designer ja calculou, logo fixa-los eh
            *-- reproducao fiel. Alignment = 0 porque a classe say desenha da
            *-- esquerda - encostar o texto a direita o jogaria dentro do campo.
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Conta de Estoque :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPag.AddObject("txt_4c__cd_estoque", "TextBox")
        WITH loc_oPag.txt_4c__cd_estoque
            .Top           = 110
            .Left          = 278
            .Width         = 80
            .Height        = 25
            .Value         = ""
            .FontName      = "Tahoma"
            .FontSize      = 9
            .Alignment     = 0
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Format        = "!"
            .MaxLength     = 10
            .ForeColor     = RGB(0, 0, 0)
            .Visible       = .T.
        ENDWITH

        loc_oPag.AddObject("txt_4c__ds_estoque", "TextBox")
        WITH loc_oPag.txt_4c__ds_estoque
            .Top       = 110
            .Left      = 360
            .Width     = 290
            .Height    = 25
            .Value     = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Format    = "!"
            .MaxLength = 40
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *-- Grupo de Produto (lookup fwBuscaExt sobre SigCdGrp: get_grupo /
        *-- get_grupo_desc do legado - alimenta SigCdPro.Cgrus no
        *-- processamento; MaxLength 3 = largura de SigCdGrp.cgrus)
        loc_oPag.AddObject("lbl_4c_Lbl_grupo", "Label")
        WITH loc_oPag.lbl_4c_Lbl_grupo
            .Top       = 142
            .Left      = 180
            .Width     = 94
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Grupo de Produto :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPag.AddObject("txt_4c__grupo", "TextBox")
        WITH loc_oPag.txt_4c__grupo
            .Top           = 137
            .Left          = 278
            .Width         = 31
            .Height        = 25
            .Value         = ""
            .FontName      = "Tahoma"
            .FontSize      = 9
            .Alignment     = 0
            .BackStyle     = 1
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Format        = "!"
            .MaxLength     = 3
            .ForeColor     = RGB(0, 0, 0)
            .Visible       = .T.
        ENDWITH

        loc_oPag.AddObject("txt_4c__grupo_desc", "TextBox")
        WITH loc_oPag.txt_4c__grupo_desc
            .Top       = 137
            .Left      = 360
            .Width     = 290
            .Height    = 25
            .Value     = ""
            .FontName  = "Tahoma"
            .FontSize  = 8
            .Format    = "!"
            .MaxLength = 20
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *-- Fornecedor (lookup fAcessoContas contra o grupo padrao de
        *-- SigCdPam.grpadfors carregado em CarregarAuxiliares: getFornecedor
        *-- / getDesFornecedor do legado, ambos da classe fwget)
        *-- Say3 nao declara Width nem Height no SCX (herdaria os 27x15 da
        *-- classe say, que cortariam "Fornecedor :"). Width = 64 eh o que
        *-- cabe o texto e ainda termina em 274, 4px antes do campo em 278 -
        *-- o mesmo vao que os labels irmaos deixam.
        loc_oPag.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPag.lbl_4c_Label3
            .Top       = 167
            .Left      = 210
            .Width     = 64
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Fornecedor :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPag.AddObject("txt_4c_Fornecedor", "TextBox")
        WITH loc_oPag.txt_4c_Fornecedor
            .Top               = 164
            .Left              = 278
            .Width             = 80
            .Height            = 23
            .Value             = ""
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .MaxLength         = 10
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        loc_oPag.AddObject("txt_4c_DesFornecedor", "TextBox")
        WITH loc_oPag.txt_4c_DesFornecedor
            .Top               = 164
            .Left              = 360
            .Width             = 290
            .Height            = 23
            .Value             = ""
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Format            = "K"
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        *-- Preco (fwoption1 do legado - OptionGroup de 3 opcoes lido no
        *-- processamento como TipVal = ThisForm.fwoption1.Value, ou seja o
        *-- INDICE 1-based do botao marcado: 1 = Custo (b.pcuss), 2 = Venda
        *-- (b.pvens), 3 = Valor Medio (a.unitmeds / a.moedmeds). A ORDEM dos
        *-- botoes EH o valor usado no calculo - captions e posicoes
        *-- transcritos literalmente do dump, nunca reordenados.
        *-- Say2 declara Width = 36 / Left = 238, terminando em 274, 1px
        *-- sobre a borda do grupo em 273. Sobreposicao HERDADA do SCX e
        *-- inofensiva: o grupo eh transparente (BackStyle = 0) e o primeiro
        *-- radio comeca em 273+5 = 278.
        loc_oPag.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPag.lbl_4c_Label2
            .Top       = 192
            .Left      = 238
            .Width     = 36
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .Caption   = "Pre" + CHR(231) + "o :"
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPag.AddObject("obj_4c_Fwoption1", "OptionGroup")
        WITH loc_oPag.obj_4c_Fwoption1
            *-- ButtonCount ANTES de qualquer referencia a Buttons(N):
            *-- alterar ButtonCount recria os OptionButton e descartaria tudo
            *-- o que ja tivesse sido configurado neles.
            .ButtonCount = 3
            .Top         = 188
            .Left        = 273
            .Width       = 234
            .Height      = 25
            .BackStyle   = 0
            .BorderStyle = 0
            .Themes      = .F.
            .AutoSize    = .F.
            *-- OptionGroup NAO tem ForeColor (medido no VFP9) - a cor mora em
            *-- cada Buttons(N), exatamente como o dump legado declara.
            *-- Value = 1 (default da classe fwoption) deixa "Custo" marcado;
            *-- NUNCA atribuir Buttons(N).Value = N, que acenderia todos.
            .Value       = 1

            WITH .Buttons(1)
                .Caption           = "\<Custo"
                .Top               = 4
                .Left              = 5
                .Width             = 63
                .Height            = 17
                .FontName          = "Comic Sans MS"
                .FontSize          = 8
                .BackStyle         = 0
                .ForeColor         = RGB(90, 90, 90)
                .DisabledForeColor = RGB(128, 128, 128)
                .Themes            = .F.
            ENDWITH

            WITH .Buttons(2)
                .Caption           = "\<Venda"
                .Top               = 4
                .Left              = 72
                .Width             = 63
                .Height            = 17
                .FontName          = "Comic Sans MS"
                .FontSize          = 8
                .BackStyle         = 0
                .ForeColor         = RGB(90, 90, 90)
                .DisabledForeColor = RGB(128, 128, 128)
                .Themes            = .F.
            ENDWITH

            WITH .Buttons(3)
                .Caption           = "Valor \<M" + CHR(233) + "dio"
                .Top               = 4
                .Left              = 140
                .Width             = 83
                .Height            = 17
                .FontName          = "Comic Sans MS"
                .FontSize          = 8
                .BackStyle         = 0
                .ForeColor         = RGB(90, 90, 90)
                .DisabledForeColor = RGB(128, 128, 128)
                .Themes            = .F.
                .WordWrap        = .T.
            ENDWITH

            .Visible = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * FASE 6/8 - LOOKUPS
    *
    * Os seis pares codigo/descricao da tela usam, no legado, tres familias de
    * funcao global nao portadas (comportamento.json): fwBuscaExt (Moeda e
    * Grupo de Produto - picker direto, sem acesso condicionado por usuario),
    * fAcessoEmpresa (Empresa) e fAcessoContab/fAcessoContas (Grupo do Estoque
    * e, dentro dele, Conta do Estoque; e Fornecedor, dentro do grupo padrao
    * SigCdPam.grpadfors). Nenhuma delas foi portada (regra CLAUDE.md #27) -
    * cada par vira SQL exato em SELECT TOP 1 + picker no miss, no mesmo molde
    * ja usado em Formsigremef.prg/FormSIGREMCD.prg (mesma familia de telas):
    *   - fAcessoContab(Usuar, pTip, pTxt, pCod, pDsc) opera sobre SigCdGcr
    *     (codigos/descrs) - ver Framework\sigacess.PRG:1029
    *   - fAcessoContas(Usuar, pGrp, pTip, pTxt, pCod, pDsc) opera sobre
    *     SigCdCli (IClis/RClis) filtrado por Grupos = pGrp, mesmo quando pGrp
    *     eh um grupo de estoque (nao so de clientes/fornecedores) - ver
    *     Framework\sigacess.PRG:270-277
    *
    * Cada par tem:
    *   ValidarCdX/ValidarCdXExec   - LostFocus do campo CODIGO (Valid modo 'C')
    *   ValidarDsX/ValidarDsXExec   - LostFocus do campo DESCRICAO (Valid modo
    *                                 'D'); descricao vazia LIMPA o codigo
    *   AbrirBuscaX(par_cValor)     - picker FormBuscaAuxiliar no miss, com
    *                                 LIKE prefix do valor digitado (regra #50
    *                                 - nunca MsgAviso + apagar o digitado)
    * this_lEmLookup (guarda de reentrancia, ja declarado na classe) evita que
    * o picker modal, ao tirar o foco do campo, redispare o proprio LostFocus.
    *
    * AtualizarEstadoDescricoes() reproduz os quatro PROCEDURE When do legado
    * (Return(IsEmpty(<campo de codigo>.Value))) como Enabled do campo de
    * descricao - chamado no InicializarForm e no fim de cada ValidarCdX/
    * ValidarDsX, nunca via BINDEVENT em "When" (nao dispara de forma
    * confiavel em TextBox).
    *==========================================================================

    *--------------------------------------------------------------------------
    * ConfigurarEventosLookup - BINDEVENT dos 6 pares de lookup da tela.
    *   PUBLIC (sem PROTECTED) - regra #3, BINDEVENT exige metodo alvo PUBLIC.
    *--------------------------------------------------------------------------
    PROCEDURE ConfigurarEventosLookup()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        *-- Moeda (SigCdMoe.cmoes/dmoes)
        BINDEVENT(loc_oPagina.txt_4c__cd_moeda, "LostFocus", THIS, "ValidarCdMoeda")
        BINDEVENT(loc_oPagina.txt_4c__ds_moeda, "LostFocus", THIS, "ValidarDsMoeda")

        *-- Empresa (SigCdEmp.Cemps/Razas)
        BINDEVENT(loc_oPagina.txt_4c_CdEmpresa, "LostFocus", THIS, "ValidarCdEmpresa")
        BINDEVENT(loc_oPagina.txt_4c_DsEmpresa, "LostFocus", THIS, "ValidarDsEmpresa")

        *-- Grupo do Estoque (SigCdGcr.codigos/descrs)
        BINDEVENT(loc_oPagina.txt_4c__Cd_GrEstoque, "LostFocus", THIS, "ValidarCdGrEstoque")
        BINDEVENT(loc_oPagina.txt_4c__Ds_GrEstoque, "LostFocus", THIS, "ValidarDsGrEstoque")

        *-- Conta do Estoque (SigCdCli.IClis/RClis, filtrado por Grupos = Grupo do Estoque)
        BINDEVENT(loc_oPagina.txt_4c__cd_estoque, "LostFocus", THIS, "ValidarCdEstoque")
        BINDEVENT(loc_oPagina.txt_4c__ds_estoque, "LostFocus", THIS, "ValidarDsEstoque")

        *-- Grupo de Produto (SigCdGrp.cgrus/dgrus)
        BINDEVENT(loc_oPagina.txt_4c__grupo, "LostFocus", THIS, "ValidarCdGrupo")
        BINDEVENT(loc_oPagina.txt_4c__grupo_desc, "LostFocus", THIS, "ValidarDsGrupo")

        *-- Fornecedor (SigCdCli.IClis/RClis, filtrado por Grupos = grupo padrao de fornecedores)
        BINDEVENT(loc_oPagina.txt_4c_Fornecedor, "LostFocus", THIS, "ValidarCdFornecedor")
        BINDEVENT(loc_oPagina.txt_4c_DesFornecedor, "LostFocus", THIS, "ValidarDsFornecedor")
    ENDPROC

    *--------------------------------------------------------------------------
    * AtualizarEstadoDescricoes - equivalente aos 6 PROCEDURE When do legado:
    *   <campo de descricao>.Enabled = EMPTY(<campo de codigo>.Value)
    *   PUBLIC: chamado pelo InicializarForm e pelos funis de Validar*.
    *--------------------------------------------------------------------------
    PROCEDURE AtualizarEstadoDescricoes()
        LOCAL loc_oPagina

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        IF VARTYPE(loc_oPagina.txt_4c__ds_moeda) = "O" AND VARTYPE(loc_oPagina.txt_4c__cd_moeda) = "O"
            loc_oPagina.txt_4c__ds_moeda.Enabled = EMPTY(loc_oPagina.txt_4c__cd_moeda.Value)
        ENDIF

        IF VARTYPE(loc_oPagina.txt_4c_DsEmpresa) = "O" AND VARTYPE(loc_oPagina.txt_4c_CdEmpresa) = "O"
            loc_oPagina.txt_4c_DsEmpresa.Enabled = EMPTY(loc_oPagina.txt_4c_CdEmpresa.Value)
        ENDIF

        IF VARTYPE(loc_oPagina.txt_4c__Ds_GrEstoque) = "O" AND VARTYPE(loc_oPagina.txt_4c__Cd_GrEstoque) = "O"
            loc_oPagina.txt_4c__Ds_GrEstoque.Enabled = EMPTY(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
        ENDIF

        IF VARTYPE(loc_oPagina.txt_4c__ds_estoque) = "O" AND VARTYPE(loc_oPagina.txt_4c__cd_estoque) = "O"
            loc_oPagina.txt_4c__ds_estoque.Enabled = EMPTY(loc_oPagina.txt_4c__cd_estoque.Value)
        ENDIF

        IF VARTYPE(loc_oPagina.txt_4c__grupo_desc) = "O" AND VARTYPE(loc_oPagina.txt_4c__grupo) = "O"
            loc_oPagina.txt_4c__grupo_desc.Enabled = EMPTY(loc_oPagina.txt_4c__grupo.Value)
        ENDIF

        IF VARTYPE(loc_oPagina.txt_4c_DesFornecedor) = "O" AND VARTYPE(loc_oPagina.txt_4c_Fornecedor) = "O"
            loc_oPagina.txt_4c_DesFornecedor.Enabled = EMPTY(loc_oPagina.txt_4c_Fornecedor.Value)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCdMoeda / ValidarCdMoedaExec - LostFocus de txt_4c__cd_moeda
    *   Equivalente a get_cd_moeda.Valid (fwBuscaExt sobre SigCdMoe, campo
    *   cmoes) do legado.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdMoeda()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarCdMoedaExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarCdMoedaExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__cd_moeda.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__ds_moeda.Value = ""
            loc_oPagina.txt_4c__ds_moeda.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 cmoes, dmoes FROM SigCdMoe WHERE cmoes = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_MoedaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_MoedaVal") AND !EOF("cursor_4c_MoedaVal")
                SELECT cursor_4c_MoedaVal
                loc_oPagina.txt_4c__cd_moeda.Value = ALLTRIM(cursor_4c_MoedaVal.cmoes)
                loc_oPagina.txt_4c__ds_moeda.Value = ALLTRIM(cursor_4c_MoedaVal.dmoes)
            ELSE
                THIS.AbrirBuscaMoeda()
            ENDIF
            IF USED("cursor_4c_MoedaVal")
                USE IN cursor_4c_MoedaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__cd_moeda.Refresh
        loc_oPagina.txt_4c__ds_moeda.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsMoeda / ValidarDsMoedaExec - LostFocus de txt_4c__ds_moeda
    *   Equivalente a get_ds_moeda.Valid (fwBuscaExt sobre SigCdMoe, campo
    *   dmoes) do legado - busca pela DESCRICAO. Descricao vazia limpa o
    *   codigo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsMoeda()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDsMoedaExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDsMoedaExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__ds_moeda.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__cd_moeda.Value = ""
            loc_oPagina.txt_4c__cd_moeda.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 cmoes, dmoes FROM SigCdMoe WHERE RTRIM(dmoes) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DsMoedaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DsMoedaVal") AND !EOF("cursor_4c_DsMoedaVal")
                SELECT cursor_4c_DsMoedaVal
                loc_oPagina.txt_4c__cd_moeda.Value = ALLTRIM(cursor_4c_DsMoedaVal.cmoes)
                loc_oPagina.txt_4c__ds_moeda.Value = ALLTRIM(cursor_4c_DsMoedaVal.dmoes)
            ELSE
                THIS.AbrirBuscaMoeda(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DsMoedaVal")
                USE IN cursor_4c_DsMoedaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__cd_moeda.Refresh
        loc_oPagina.txt_4c__ds_moeda.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaMoeda - picker por cmoes/dmoes em SigCdMoe.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaMoeda(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c__cd_moeda.Value))
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Moeda"

        IF USED("cursor_4c_BuscaMoeda")
            USE IN cursor_4c_BuscaMoeda
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT cmoes, dmoes FROM SigCdMoe ORDER BY cmoes"
            ELSE
                loc_cSQL = "SELECT cmoes, dmoes FROM SigCdMoe " + ;
                           "WHERE cmoes LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(dmoes) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY cmoes"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaMoeda")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaMoeda") OR RECCOUNT("cursor_4c_BuscaMoeda") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaMoeda")
                    USE IN cursor_4c_BuscaMoeda
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT cmoes, dmoes FROM SigCdMoe ORDER BY cmoes", "cursor_4c_BuscaMoeda")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaMoeda") OR RECCOUNT("cursor_4c_BuscaMoeda") = 0
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaMoeda"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("cmoes", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("dmoes", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaMoeda")
                        SELECT cursor_4c_BuscaMoeda
                        loc_oPagina.txt_4c__cd_moeda.Value = ALLTRIM(cursor_4c_BuscaMoeda.cmoes)
                        loc_oPagina.txt_4c__ds_moeda.Value = ALLTRIM(cursor_4c_BuscaMoeda.dmoes)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaMoeda")
            USE IN cursor_4c_BuscaMoeda
        ENDIF
        loc_oPagina.txt_4c__cd_moeda.Refresh
        loc_oPagina.txt_4c__ds_moeda.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCdEmpresa / ValidarCdEmpresaExec - LostFocus de txt_4c_CdEmpresa
    *   Equivalente a getCdEmpresa.Valid (fAcessoEmpresa(Usuar,'C',...)) do
    *   legado - fAcessoEmpresa NAO foi portada (regra CLAUDE.md feedback
    *   facessoempresa_nao_portada), refeito como SQL exato em SigCdEmp +
    *   picker no miss.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdEmpresa()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarCdEmpresaExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarCdEmpresaExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c_CdEmpresa.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_DsEmpresa.Value = ""
            loc_oPagina.txt_4c_DsEmpresa.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_EmpresaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
                SELECT cursor_4c_EmpresaVal
                loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
                loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
            ELSE
                THIS.AbrirBuscaEmpresa()
            ENDIF
            IF USED("cursor_4c_EmpresaVal")
                USE IN cursor_4c_EmpresaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c_CdEmpresa.Refresh
        loc_oPagina.txt_4c_DsEmpresa.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsEmpresa / ValidarDsEmpresaExec - LostFocus de txt_4c_DsEmpresa
    *   Equivalente a getDsEmpresa.Valid (fAcessoEmpresa(Usuar,'D',...)) do
    *   legado - busca pela RAZAO SOCIAL. Descricao vazia limpa o codigo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsEmpresa()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDsEmpresaExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDsEmpresaExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c_DsEmpresa.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_CdEmpresa.Value = ""
            loc_oPagina.txt_4c_CdEmpresa.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE RTRIM(Razas) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DsEmpresaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DsEmpresaVal") AND !EOF("cursor_4c_DsEmpresaVal")
                SELECT cursor_4c_DsEmpresaVal
                loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_DsEmpresaVal.Cemps)
                loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_DsEmpresaVal.Razas)
            ELSE
                THIS.AbrirBuscaEmpresa(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DsEmpresaVal")
                USE IN cursor_4c_DsEmpresaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c_CdEmpresa.Refresh
        loc_oPagina.txt_4c_DsEmpresa.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaEmpresa - picker por Cemps/Razas em SigCdEmp.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaEmpresa(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c_CdEmpresa.Value))
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Empresa"

        IF USED("cursor_4c_BuscaEmpresa")
            USE IN cursor_4c_BuscaEmpresa
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps"
            ELSE
                loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp " + ;
                           "WHERE Cemps LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(Razas) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY Cemps"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEmpresa")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaEmpresa")
                    USE IN cursor_4c_BuscaEmpresa
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps", "cursor_4c_BuscaEmpresa")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEmpresa"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpresa")
                        SELECT cursor_4c_BuscaEmpresa
                        loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Cemps)
                        loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Razas)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaEmpresa")
            USE IN cursor_4c_BuscaEmpresa
        ENDIF
        loc_oPagina.txt_4c_CdEmpresa.Refresh
        loc_oPagina.txt_4c_DsEmpresa.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCdGrEstoque / ValidarCdGrEstoqueExec - LostFocus de
    *   txt_4c__Cd_GrEstoque. Equivalente a get_Cd_GrEstoque.Valid
    *   (fAcessoContab(Usuar,'C',...)) do legado - fAcessoContab NAO foi
    *   portada, refeito como SQL exato em SigCdGcr + picker no miss.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdGrEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarCdGrEstoqueExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarCdGrEstoqueExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__Ds_GrEstoque.Value = ""
            loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 codigos, descrs FROM SigCdGcr WHERE codigos = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_GrEstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_GrEstoqueVal") AND !EOF("cursor_4c_GrEstoqueVal")
                SELECT cursor_4c_GrEstoqueVal
                loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_GrEstoqueVal.codigos)
                loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_GrEstoqueVal.descrs)
            ELSE
                THIS.AbrirBuscaGrEstoque()
            ENDIF
            IF USED("cursor_4c_GrEstoqueVal")
                USE IN cursor_4c_GrEstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
        loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsGrEstoque / ValidarDsGrEstoqueExec - LostFocus de
    *   txt_4c__Ds_GrEstoque. Equivalente a get_Ds_GrEstoque.Valid
    *   (fAcessoContab(Usuar,'D',...)): busca o grupo do estoque pela
    *   DESCRICAO em SigCdGcr. Descricao vazia limpa o codigo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsGrEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDsGrEstoqueExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDsGrEstoqueExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__Ds_GrEstoque.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__Cd_GrEstoque.Value = ""
            loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 codigos, descrs FROM SigCdGcr WHERE RTRIM(descrs) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DsGrEstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DsGrEstoqueVal") AND !EOF("cursor_4c_DsGrEstoqueVal")
                SELECT cursor_4c_DsGrEstoqueVal
                loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_DsGrEstoqueVal.codigos)
                loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_DsGrEstoqueVal.descrs)
            ELSE
                THIS.AbrirBuscaGrEstoque(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DsGrEstoqueVal")
                USE IN cursor_4c_DsGrEstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
        loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaGrEstoque - picker por codigos/descrs em SigCdGcr.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaGrEstoque(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value))
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Grupo do Estoque"

        IF USED("cursor_4c_BuscaGrEstoque")
            USE IN cursor_4c_BuscaGrEstoque
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT codigos, descrs FROM SigCdGcr ORDER BY codigos"
            ELSE
                loc_cSQL = "SELECT codigos, descrs FROM SigCdGcr " + ;
                           "WHERE codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY codigos"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGrEstoque")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaGrEstoque") OR RECCOUNT("cursor_4c_BuscaGrEstoque") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaGrEstoque")
                    USE IN cursor_4c_BuscaGrEstoque
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT codigos, descrs FROM SigCdGcr ORDER BY codigos", ;
                    "cursor_4c_BuscaGrEstoque")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaGrEstoque") OR RECCOUNT("cursor_4c_BuscaGrEstoque") = 0
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaGrEstoque"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrEstoque")
                        SELECT cursor_4c_BuscaGrEstoque
                        loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrEstoque.codigos)
                        loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrEstoque.descrs)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaGrEstoque")
            USE IN cursor_4c_BuscaGrEstoque
        ENDIF
        loc_oPagina.txt_4c__Cd_GrEstoque.Refresh
        loc_oPagina.txt_4c__Ds_GrEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCdEstoque / ValidarCdEstoqueExec - LostFocus de txt_4c__cd_estoque
    *   Equivalente a get_cd_estoque.Valid (fAcessoContas(Usuar,Grupo,'C',...),
    *   Grupo = ThisForm.get_cd_grestoque.Value) do legado - fAcessoContas NAO
    *   foi portada, refeito como SQL exato em SigCdCli filtrado por
    *   Grupos = Grupo do Estoque + picker no miss.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarCdEstoqueExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarCdEstoqueExec()
        LOCAL loc_oPagina, loc_cVal, loc_cGrupo, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__cd_estoque.Value)
        loc_cGrupo  = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__ds_estoque.Value = ""
            loc_oPagina.txt_4c__ds_estoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
                " AND Iclis = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_CdEstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_CdEstoqueVal") AND !EOF("cursor_4c_CdEstoqueVal")
                SELECT cursor_4c_CdEstoqueVal
                loc_oPagina.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_CdEstoqueVal.Iclis)
                loc_oPagina.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_CdEstoqueVal.Rclis)
            ELSE
                THIS.AbrirBuscaEstoque()
            ENDIF
            IF USED("cursor_4c_CdEstoqueVal")
                USE IN cursor_4c_CdEstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__cd_estoque.Refresh
        loc_oPagina.txt_4c__ds_estoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsEstoque / ValidarDsEstoqueExec - LostFocus de txt_4c__ds_estoque
    *   Equivalente a get_ds_estoque.Valid (fAcessoContas(Usuar,Grupo,'D',...),
    *   Grupo = get_Cd_GrEstoque.Value): busca a conta do estoque pela
    *   DESCRICAO em SigCdCli, SEMPRE dentro do grupo do estoque informado
    *   (filtro de regra de negocio, igual ao lookup por codigo). Descricao
    *   vazia limpa o codigo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsEstoque()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDsEstoqueExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDsEstoqueExec()
        LOCAL loc_oPagina, loc_cVal, loc_cGrupo, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__ds_estoque.Value)
        loc_cGrupo  = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__cd_estoque.Value = ""
            loc_oPagina.txt_4c__cd_estoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
                " AND RTRIM(Rclis) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DsEstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DsEstoqueVal") AND !EOF("cursor_4c_DsEstoqueVal")
                SELECT cursor_4c_DsEstoqueVal
                loc_oPagina.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_DsEstoqueVal.Iclis)
                loc_oPagina.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_DsEstoqueVal.Rclis)
            ELSE
                THIS.AbrirBuscaEstoque(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DsEstoqueVal")
                USE IN cursor_4c_DsEstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__cd_estoque.Refresh
        loc_oPagina.txt_4c__ds_estoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaEstoque - picker por Iclis/Rclis em SigCdCli, filtrado por
    *   Grupos = Grupo do Estoque (filtro de regra de negocio - preservado
    *   tambem no fallback "mostra tudo", nunca descartado).
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaEstoque(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cGrupo, loc_cFiltroGrupo, ;
              loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c__cd_estoque.Value))
        loc_cGrupo  = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Conta do Estoque"
        loc_cFiltroGrupo = "Grupos = " + EscaparSQL(loc_cGrupo)

        IF USED("cursor_4c_BuscaEstoque")
            USE IN cursor_4c_BuscaEstoque
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis"
            ELSE
                loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli " + ;
                           "WHERE " + loc_cFiltroGrupo + ;
                           " AND (Iclis LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(Rclis) LIKE " + EscaparSQL(loc_cValor + "%") + ") " + ;
                           "ORDER BY Iclis"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEstoque")

            *-- Fallback mantem SEMPRE o filtro de Grupos - nao eh busca
            *-- textual, eh regra de negocio (contas pertencem a um grupo)
            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaEstoque")
                    USE IN cursor_4c_BuscaEstoque
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis", ;
                    "cursor_4c_BuscaEstoque")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0
                MsgAviso("Nenhuma conta do estoque encontrada para o grupo informado.", "Conta do Estoque")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEstoque"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEstoque")
                        SELECT cursor_4c_BuscaEstoque
                        loc_oPagina.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.Iclis)
                        loc_oPagina.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.Rclis)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaEstoque")
            USE IN cursor_4c_BuscaEstoque
        ENDIF
        loc_oPagina.txt_4c__cd_estoque.Refresh
        loc_oPagina.txt_4c__ds_estoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCdGrupo / ValidarCdGrupoExec - LostFocus de txt_4c__grupo
    *   Equivalente a get_grupo.Valid (fwBuscaExt sobre SigCdGrp, campo cgrus)
    *   do legado.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdGrupo()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarCdGrupoExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarCdGrupoExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__grupo.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__grupo_desc.Value = ""
            loc_oPagina.txt_4c__grupo_desc.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 cgrus, dgrus FROM SigCdGrp WHERE cgrus = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_GrupoVal")
            IF loc_nResult > 0 AND USED("cursor_4c_GrupoVal") AND !EOF("cursor_4c_GrupoVal")
                SELECT cursor_4c_GrupoVal
                loc_oPagina.txt_4c__grupo.Value      = ALLTRIM(cursor_4c_GrupoVal.cgrus)
                loc_oPagina.txt_4c__grupo_desc.Value = ALLTRIM(cursor_4c_GrupoVal.dgrus)
            ELSE
                THIS.AbrirBuscaGrupo()
            ENDIF
            IF USED("cursor_4c_GrupoVal")
                USE IN cursor_4c_GrupoVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__grupo.Refresh
        loc_oPagina.txt_4c__grupo_desc.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsGrupo / ValidarDsGrupoExec - LostFocus de txt_4c__grupo_desc
    *   Equivalente a get_grupo_desc.Valid (fwBuscaExt sobre SigCdGrp, campo
    *   dgrus) do legado - busca pela DESCRICAO. Descricao vazia limpa o
    *   codigo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsGrupo()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDsGrupoExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDsGrupoExec()
        LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c__grupo_desc.Value)

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c__grupo.Value = ""
            loc_oPagina.txt_4c__grupo.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 cgrus, dgrus FROM SigCdGrp WHERE RTRIM(dgrus) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DsGrupoVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DsGrupoVal") AND !EOF("cursor_4c_DsGrupoVal")
                SELECT cursor_4c_DsGrupoVal
                loc_oPagina.txt_4c__grupo.Value      = ALLTRIM(cursor_4c_DsGrupoVal.cgrus)
                loc_oPagina.txt_4c__grupo_desc.Value = ALLTRIM(cursor_4c_DsGrupoVal.dgrus)
            ELSE
                THIS.AbrirBuscaGrupo(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DsGrupoVal")
                USE IN cursor_4c_DsGrupoVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c__grupo.Refresh
        loc_oPagina.txt_4c__grupo_desc.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaGrupo - picker por cgrus/dgrus em SigCdGrp.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaGrupo(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c__grupo.Value))
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Grupo de Produto"

        IF USED("cursor_4c_BuscaGrupo")
            USE IN cursor_4c_BuscaGrupo
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT cgrus, dgrus FROM SigCdGrp ORDER BY cgrus"
            ELSE
                loc_cSQL = "SELECT cgrus, dgrus FROM SigCdGrp " + ;
                           "WHERE cgrus LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(dgrus) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY cgrus"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGrupo")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaGrupo") OR RECCOUNT("cursor_4c_BuscaGrupo") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaGrupo")
                    USE IN cursor_4c_BuscaGrupo
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT cgrus, dgrus FROM SigCdGrp ORDER BY cgrus", "cursor_4c_BuscaGrupo")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaGrupo") OR RECCOUNT("cursor_4c_BuscaGrupo") = 0
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaGrupo"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("cgrus", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("dgrus", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrupo")
                        SELECT cursor_4c_BuscaGrupo
                        loc_oPagina.txt_4c__grupo.Value      = ALLTRIM(cursor_4c_BuscaGrupo.cgrus)
                        loc_oPagina.txt_4c__grupo_desc.Value = ALLTRIM(cursor_4c_BuscaGrupo.dgrus)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaGrupo")
            USE IN cursor_4c_BuscaGrupo
        ENDIF
        loc_oPagina.txt_4c__grupo.Refresh
        loc_oPagina.txt_4c__grupo_desc.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCdFornecedor / ValidarCdFornecedorExec - LostFocus de
    *   txt_4c_Fornecedor. Equivalente a getFornecedor.Valid
    *   (fAcessoContas(Usuar,Grupo,'C',...), Grupo = CrSigCdPam.grpadfors) do
    *   legado - refeito como SQL exato em SigCdCli filtrado por
    *   Grupos = grupo padrao de fornecedores (carregado em
    *   THIS.this_oRelatorio.this_cGrupoFornecedorPadrao via
    *   CarregarAuxiliares, no InicializarForm) + picker no miss.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdFornecedor()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarCdFornecedorExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarCdFornecedorExec()
        LOCAL loc_oPagina, loc_cVal, loc_cGrupo, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c_Fornecedor.Value)
        loc_cGrupo  = ""
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            loc_cGrupo = ALLTRIM(THIS.this_oRelatorio.this_cGrupoFornecedorPadrao)
        ENDIF

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_DesFornecedor.Value = ""
            loc_oPagina.txt_4c_DesFornecedor.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
                " AND Iclis = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_CdFornVal")
            IF loc_nResult > 0 AND USED("cursor_4c_CdFornVal") AND !EOF("cursor_4c_CdFornVal")
                SELECT cursor_4c_CdFornVal
                loc_oPagina.txt_4c_Fornecedor.Value    = ALLTRIM(cursor_4c_CdFornVal.Iclis)
                loc_oPagina.txt_4c_DesFornecedor.Value = ALLTRIM(cursor_4c_CdFornVal.Rclis)
            ELSE
                THIS.AbrirBuscaFornecedor()
            ENDIF
            IF USED("cursor_4c_CdFornVal")
                USE IN cursor_4c_CdFornVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c_Fornecedor.Refresh
        loc_oPagina.txt_4c_DesFornecedor.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDsFornecedor / ValidarDsFornecedorExec - LostFocus de
    *   txt_4c_DesFornecedor. Equivalente a getDesFornecedor.Valid
    *   (fAcessoContas(Usuar,Grupo,'D',...), Grupo = CrSigCdPam.grpadfors):
    *   busca o fornecedor pela DESCRICAO em SigCdCli, SEMPRE dentro do grupo
    *   padrao de fornecedores. Descricao vazia limpa o codigo.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsFornecedor()
        IF THIS.this_lEmLookup
            RETURN
        ENDIF
        THIS.this_lEmLookup = .T.
        THIS.ValidarDsFornecedorExec()
        THIS.this_lEmLookup = .F.
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    PROCEDURE ValidarDsFornecedorExec()
        LOCAL loc_oPagina, loc_cVal, loc_cGrupo, loc_nResult, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cVal    = ALLTRIM(loc_oPagina.txt_4c_DesFornecedor.Value)
        loc_cGrupo  = ""
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            loc_cGrupo = ALLTRIM(THIS.this_oRelatorio.this_cGrupoFornecedorPadrao)
        ENDIF

        IF EMPTY(loc_cVal)
            loc_oPagina.txt_4c_Fornecedor.Value = ""
            loc_oPagina.txt_4c_Fornecedor.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Iclis, Rclis FROM SigCdCli WHERE Grupos = " + EscaparSQL(loc_cGrupo) + ;
                " AND RTRIM(Rclis) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_DsFornVal")
            IF loc_nResult > 0 AND USED("cursor_4c_DsFornVal") AND !EOF("cursor_4c_DsFornVal")
                SELECT cursor_4c_DsFornVal
                loc_oPagina.txt_4c_Fornecedor.Value    = ALLTRIM(cursor_4c_DsFornVal.Iclis)
                loc_oPagina.txt_4c_DesFornecedor.Value = ALLTRIM(cursor_4c_DsFornVal.Rclis)
            ELSE
                THIS.AbrirBuscaFornecedor(loc_cVal)
            ENDIF
            IF USED("cursor_4c_DsFornVal")
                USE IN cursor_4c_DsFornVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        loc_oPagina.txt_4c_Fornecedor.Refresh
        loc_oPagina.txt_4c_DesFornecedor.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirBuscaFornecedor - picker por Iclis/Rclis em SigCdCli, filtrado por
    *   Grupos = grupo padrao de fornecedores (filtro de regra de negocio -
    *   preservado tambem no fallback "mostra tudo", nunca descartado).
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaFornecedor(par_cValor)
        LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cGrupo, loc_cFiltroGrupo, ;
              loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro

        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), ALLTRIM(loc_oPagina.txt_4c_Fornecedor.Value))
        loc_cGrupo  = ""
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            loc_cGrupo = ALLTRIM(THIS.this_oRelatorio.this_cGrupoFornecedorPadrao)
        ENDIF
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Fornecedor"
        loc_cFiltroGrupo = "Grupos = " + EscaparSQL(loc_cGrupo)

        IF USED("cursor_4c_BuscaForn")
            USE IN cursor_4c_BuscaForn
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis"
            ELSE
                loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli " + ;
                           "WHERE " + loc_cFiltroGrupo + ;
                           " AND (Iclis LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(Rclis) LIKE " + EscaparSQL(loc_cValor + "%") + ") " + ;
                           "ORDER BY Iclis"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaForn")

            *-- Fallback mantem SEMPRE o filtro de Grupos - eh o grupo padrao
            *-- de fornecedores (SigCdPam.grpadfors), nao busca textual
            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaForn") OR RECCOUNT("cursor_4c_BuscaForn") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaForn")
                    USE IN cursor_4c_BuscaForn
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT Iclis, Rclis FROM SigCdCli WHERE " + loc_cFiltroGrupo + " ORDER BY Iclis", ;
                    "cursor_4c_BuscaForn")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaForn") OR RECCOUNT("cursor_4c_BuscaForn") = 0
                MsgAviso("Nenhum fornecedor encontrado para o grupo padr" + CHR(227) + "o.", "Fornecedor")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaForn"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Rclis", "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaForn")
                        SELECT cursor_4c_BuscaForn
                        loc_oPagina.txt_4c_Fornecedor.Value    = ALLTRIM(cursor_4c_BuscaForn.Iclis)
                        loc_oPagina.txt_4c_DesFornecedor.Value = ALLTRIM(cursor_4c_BuscaForn.Rclis)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaForn")
            USE IN cursor_4c_BuscaForn
        ENDIF
        loc_oPagina.txt_4c_Fornecedor.Refresh
        loc_oPagina.txt_4c_DesFornecedor.Refresh
    ENDPROC

    *==========================================================================
    * FASE 7/8 - EVENTOS PRINCIPAIS
    *==========================================================================

    *--------------------------------------------------------------------------
    * ConfigurarEventosBotoes - BINDEVENT dos 4 botoes do relatorio.
    *   PUBLIC (sem PROTECTED) - regra #3, BINDEVENT exige metodo alvo PUBLIC.
    *--------------------------------------------------------------------------
    PROCEDURE ConfigurarEventosBotoes()
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnEmailClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaRelatorio - Copia os filtros digitados para o SIGREMGRBO.
    *   Equivalente ao bloco de variaveis lido no inicio do PROCEDURE
    *   processamento legado (GrEsto/GrCont/GrProd/lcMoed/lcEmpr/lcForn/
    *   TipVal/DatIni/DatFin - ver comentario da FASE 7/8 no cabecalho).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_oPagina
        loc_oPagina = THIS.pgf_4c_Paginas.Page1

        WITH THIS.this_oRelatorio
            .this_cCdMoeda          = ALLTRIM(loc_oPagina.txt_4c__cd_moeda.Value)
            .this_cDsMoeda          = ALLTRIM(loc_oPagina.txt_4c__ds_moeda.Value)
            .this_cCdEmpresa        = ALLTRIM(loc_oPagina.txt_4c_CdEmpresa.Value)
            .this_cDsEmpresa        = ALLTRIM(loc_oPagina.txt_4c_DsEmpresa.Value)
            .this_dDtInicial        = loc_oPagina.txt_4c__dt_inicial.Value
            .this_dDtFinal          = loc_oPagina.txt_4c__dt_final.Value
            .this_cGrupoEstoque     = ALLTRIM(loc_oPagina.txt_4c__Cd_GrEstoque.Value)
            .this_cGrupoEstoqueDesc = ALLTRIM(loc_oPagina.txt_4c__Ds_GrEstoque.Value)
            .this_cContaEstoque     = ALLTRIM(loc_oPagina.txt_4c__cd_estoque.Value)
            .this_cContaEstoqueDesc = ALLTRIM(loc_oPagina.txt_4c__ds_estoque.Value)
            .this_cGrupoProduto     = ALLTRIM(loc_oPagina.txt_4c__grupo.Value)
            .this_cGrupoProdutoDesc = ALLTRIM(loc_oPagina.txt_4c__grupo_desc.Value)
            .this_cFornecedor       = ALLTRIM(loc_oPagina.txt_4c_Fornecedor.Value)
            .this_cDesFornecedor    = ALLTRIM(loc_oPagina.txt_4c_DesFornecedor.Value)
            .this_nTipoValor        = loc_oPagina.obj_4c_Fwoption1.Value
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Preview do relatorio na tela
    *   Equivalente ao PROCEDURE visualizacao do legado
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Visualizar()
            IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Visualizar")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Envia o relatorio para a impressora (com dialogo)
    *   Equivalente ao PROCEDURE impressao do legado
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.Imprimir()
            IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEmailClick - Gera arquivo (planilha) do relatorio para envio por email
    *   Equivalente ao ramo This.Value=3 do btnReport.Click legado (Excel) -
    *   fGerPDFCreator/SigPrPdf nao foram portados (regra CLAUDE.md #27), entao
    *   o botao gera o arquivo pelo GerarExcel canonico do BO.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEmailClick()
        THIS.FormParaRelatorio()
        IF !THIS.this_oRelatorio.GerarExcel()
            IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Arquivos Email")
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Fecha o formulario
    *   Equivalente ao ramo This.Value=4 do btnReport.Click legado
    *   (ThisForm.Release)
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - Funil unico de navegacao entre as Pages do pgf_4c_Paginas
    *   PUBLIC de proposito: o TesteAutomatico.prg chama
    *   oForm.AlternarPagina(N) de FORA da classe, e PROTECTED falharia em
    *   runtime com "Property ALTERNARPAGINA is not found" (PEMSTATUS devolve
    *   .T. mesmo para metodo protegido, entao o teste entra no ramo).
    *   O limite superior vem de PageCount lido em runtime, nunca fixado em 2:
    *   pedido fora de faixa cai de volta na Page1 em vez de estourar
    *   "Invalid subscript reference".
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_nPagina

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF

        loc_nPagina = 1
        IF VARTYPE(par_nPagina) = "N" AND par_nPagina >= 1 AND ;
           par_nPagina <= THIS.pgf_4c_Paginas.PageCount
            loc_nPagina = par_nPagina
        ENDIF

        THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
        THIS.pgf_4c_Paginas.Refresh()
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera o BO e delega para FormBase.Destroy()
    *   SIGREMGRBO herda de RelatorioBase (Custom): soltar a referencia com
    *   .NULL., NUNCA chamar .Release() (que so existe em Form).
    *   O DODEFAULT() final eh obrigatorio - eh o FormBase.Destroy que
    *   reconstroi os popups do menu principal depois que um form modal fecha.
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.this_oRelatorio = .NULL.
        ENDIF
        DODEFAULT()
    ENDPROC


    *==========================================================================
    * FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
    *
    * Os nomes canonicos do projeto (LimparCampos/HabilitarCampos/
    * AjustarBotoesPorModo/CarregarLista/FormParaBO/BOParaForm/
    * BtnCancelarClick/BtnSalvarClick) aqui NAO criam tela nova nem botao novo:
    * cada um eh mapeado sobre a superficie que o SIGREMGR legado realmente tem
    * (os 11 filtros da Page1 e os 4 Buttons(N) do cmg_4c_Botoes), exatamente
    * como nos demais frmrelatorio ja migrados - referencia direta
    * FormSIGREMCD.prg, da mesma familia de telas REM. Ver o bloco FASE 8/8 do
    * cabecalho para o mapeamento metodo a metodo.
    *==========================================================================

    *--------------------------------------------------------------------------
    * LimparCampos - Devolve a tela ao estado inicial do Init legado.
    *   O PROCEDURE Init do SIGREMGR so pre-carrega CrSigCdEmp e CrSigCdPam -
    *   nao preenche filtro nenhum -, entao o estado inicial eh: os 10 campos
    *   de texto vazios, as duas datas em branco ({}) e o OptionGroup de Preco
    *   em Value = 1 ("Custo", default da classe fwoption legada; NUNCA 0, que
    *   eh um controle 1-based e nao acenderia botao algum).
    *   PROTECTED de proposito, e declarado assim EXPLICITAMENTE: o FormBase ja
    *   declara LimparCampos como PROTECTED e a protecao eh HERDADA - override
    *   sem modificador continua protegido (regra #51), entao omitir a palavra
    *   aqui so faria a declaracao MENTIR sobre o escopo. Quem chama eh
    *   BtnCancelarClick, de DENTRO da classe; o harness de teste nao chama
    *   este nome (ele chama BtnCancelarClick/CarregarLista/
    *   AjustarBotoesPorModo/AlternarPagina). Medido no VFP9 em 2026-12-15:
    *   chamada externa estoura "Property LIMPARCAMPOS is not found."
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_oPagina

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) != "O"
            RETURN
        ENDIF

        WITH loc_oPagina
            .txt_4c__cd_moeda.Value      = ""
            .txt_4c__ds_moeda.Value      = ""
            .txt_4c_CdEmpresa.Value      = ""
            .txt_4c_DsEmpresa.Value      = ""
            .txt_4c__dt_inicial.Value    = {}
            .txt_4c__dt_final.Value      = {}
            .txt_4c__Cd_GrEstoque.Value  = ""
            .txt_4c__Ds_GrEstoque.Value  = ""
            .txt_4c__cd_estoque.Value    = ""
            .txt_4c__ds_estoque.Value    = ""
            .txt_4c__grupo.Value         = ""
            .txt_4c__grupo_desc.Value    = ""
            .txt_4c_Fornecedor.Value     = ""
            .txt_4c_DesFornecedor.Value  = ""
            .obj_4c_Fwoption1.Value      = 1
        ENDWITH

        *-- Com os codigos vazios, os seis campos de descricao voltam a ser
        *-- digitaveis (os PROCEDURE When do legado).
        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Liga/desliga em bloco os campos de filtro da tela.
    *   par_lHabilitar ausente eh tratado como .T. (conferido por PCOUNT, nunca
    *   por VARTYPE sobre parametro que pode nem ter sido passado).
    *   Ao RE-habilitar, o estado dos campos de DESCRICAO nao eh .T. cego: ele
    *   volta a depender de o codigo correspondente estar vazio, que eh a regra
    *   dos PROCEDURE When do legado - por isso a delegacao final a
    *   AtualizarEstadoDescricoes, e nao uma atribuicao direta.
    *   PUBLIC: chamado por BtnCancelarClick e pelo harness de teste.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHabilitar, loc_oPagina

        loc_lHabilitar = .T.
        IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
            loc_lHabilitar = par_lHabilitar
        ENDIF

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) != "O"
            RETURN
        ENDIF

        WITH loc_oPagina
            .txt_4c__cd_moeda.Enabled     = loc_lHabilitar
            .txt_4c__ds_moeda.Enabled     = loc_lHabilitar
            .txt_4c_CdEmpresa.Enabled     = loc_lHabilitar
            .txt_4c_DsEmpresa.Enabled     = loc_lHabilitar
            .txt_4c__dt_inicial.Enabled   = loc_lHabilitar
            .txt_4c__dt_final.Enabled     = loc_lHabilitar
            .txt_4c__Cd_GrEstoque.Enabled = loc_lHabilitar
            .txt_4c__Ds_GrEstoque.Enabled = loc_lHabilitar
            .txt_4c__cd_estoque.Enabled   = loc_lHabilitar
            .txt_4c__ds_estoque.Enabled   = loc_lHabilitar
            .txt_4c__grupo.Enabled        = loc_lHabilitar
            .txt_4c__grupo_desc.Enabled   = loc_lHabilitar
            .txt_4c_Fornecedor.Enabled    = loc_lHabilitar
            .txt_4c_DesFornecedor.Enabled = loc_lHabilitar
            .obj_4c_Fwoption1.Enabled     = loc_lHabilitar
        ENDWITH

        IF loc_lHabilitar
            THIS.AtualizarEstadoDescricoes()
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - Estado dos 4 Buttons(N) do cmg_4c_Botoes.
    *   O frmrelatorio nao tem modo INCLUIR/ALTERAR/EXCLUIR: o unico estado que
    *   muda eh "da para emitir o relatorio". Visualizar/Imprimir/Arquivos
    *   Email dependem de o BO estar vivo; Encerrar fica SEMPRE habilitado,
    *   porque eh a unica saida da tela (ControlBox = .F. / TitleBar = 0 -
    *   desabilita-lo prenderia o usuario, o mesmo defeito que a regra #40
    *   registra para os botoes da pagina Lista).
    *   PUBLIC: o harness de teste chama oForm.AjustarBotoesPorModo() de FORA
    *   da classe, e PROTECTED estouraria "Property AJUSTARBOTOESPORMODO is not
    *   found." em runtime - PEMSTATUS(oForm, <metodo>, 5) devolve .T. mesmo
    *   para metodo protegido, entao o teste entra no ramo (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_lPodeEmitir

        IF VARTYPE(THIS.cmg_4c_Botoes) != "O"
            RETURN
        ENDIF

        loc_lPodeEmitir = (VARTYPE(THIS.this_oRelatorio) = "O")

        WITH THIS.cmg_4c_Botoes
            .Buttons(1).Enabled = loc_lPodeEmitir
            .Buttons(2).Enabled = loc_lPodeEmitir
            .Buttons(3).Enabled = loc_lPodeEmitir
            .Buttons(4).Enabled = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - Carga auxiliar da tela.
    *   Nao ha grade de LISTA neste form (analise.json: "temGrid": false); o
    *   equivalente eh a carga que o PROCEDURE Init legado faz antes de a tela
    *   ficar usavel: CrSigCdEmp (razao social da empresa logada) e CrSigCdPam
    *   (grpadfors, o grupo padrao de fornecedor que o lookup de Fornecedor
    *   consome). Quem executa o SQL eh SIGREMGRBO.CarregarAuxiliares, que ja
    *   eh idempotente (this_lAuxiliaresCarregados) - chamar de novo nao
    *   reconsulta o banco.
    *   Em gb_4c_ValidandoUI/gb_4c_ModoTeste o SQL eh PULADO: nesses cenarios
    *   gnConnHandle nao aponta para conexao real (mesma guarda do
    *   InicializarForm). O handle vai em IF aninhado, nunca no mesmo AND -
    *   VFP9 avalia os dois lados do AND e ler gnConnHandle inexistente
    *   estouraria "Variable GNCONNHANDLE is not found."
    *   PUBLIC: o harness de teste chama oForm.CarregarLista() de FORA da
    *   classe (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        LOCAL loc_lSucesso, loc_lPularSQL

        loc_lSucesso = .T.

        loc_lPularSQL = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
                        (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)

        IF !loc_lPularSQL
            IF TYPE("gnConnHandle") != "N"
                loc_lPularSQL = .T.
            ELSE
                IF gnConnHandle < 1
                    loc_lPularSQL = .T.
                ENDIF
            ENDIF
        ENDIF

        IF !loc_lPularSQL AND VARTYPE(THIS.this_oRelatorio) = "O"
            IF !THIS.this_oRelatorio.CarregarAuxiliares()
                THIS.this_cMensagemErro = THIS.this_oRelatorio.ObterMensagemErro()
                loc_lSucesso = .F.
            ENDIF
        ENDIF

        *-- Estado inicial dos campos de descricao (PROCEDURE When do legado)
        THIS.AtualizarEstadoDescricoes()

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Nome canonico do projeto para o mapeamento tela -> BO.
    *   Delega para FormParaRelatorio (Fase 7), que eh a transferencia de
    *   verdade. FONTE UNICA de proposito: duplicar aqui as 15 atribuicoes
    *   faria as duas copias divergirem em silencio no primeiro filtro novo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        THIS.FormParaRelatorio()
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - Caminho inverso de FormParaRelatorio (BO -> tela).
    *   Repoe na tela os 11 filtros que o SIGREMGRBO esta carregando. As datas
    *   passam por ConverterParaData (regra #16: TTOD() so aceita DATETIME e
    *   estoura erro 11 com DATE, e this_dDtInicial/this_dDtFinal chegam ora
    *   como DATE do TextBox ora como DATETIME do SQL Server); os caracteres
    *   passam por TratarNulo, porque coluna que permite NULL chega como
    *   .NULL. e ALLTRIM(.NULL.) estouraria.
    *   O OptionGroup eh 1-based: valor fora de 1..3 volta ao default 1 em vez
    *   de apagar a marcacao (regra #45).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPagina, loc_nTipoValor

        IF VARTYPE(THIS.this_oRelatorio) != "O" OR VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) != "O"
            RETURN
        ENDIF

        WITH THIS.this_oRelatorio
            loc_nTipoValor = .this_nTipoValor

            loc_oPagina.txt_4c__cd_moeda.Value     = ALLTRIM(TratarNulo(.this_cCdMoeda, ""))
            loc_oPagina.txt_4c__ds_moeda.Value     = ALLTRIM(TratarNulo(.this_cDsMoeda, ""))
            loc_oPagina.txt_4c_CdEmpresa.Value     = ALLTRIM(TratarNulo(.this_cCdEmpresa, ""))
            loc_oPagina.txt_4c_DsEmpresa.Value     = ALLTRIM(TratarNulo(.this_cDsEmpresa, ""))
            loc_oPagina.txt_4c__dt_inicial.Value   = ConverterParaData(.this_dDtInicial)
            loc_oPagina.txt_4c__dt_final.Value     = ConverterParaData(.this_dDtFinal)
            loc_oPagina.txt_4c__Cd_GrEstoque.Value = ALLTRIM(TratarNulo(.this_cGrupoEstoque, ""))
            loc_oPagina.txt_4c__Ds_GrEstoque.Value = ALLTRIM(TratarNulo(.this_cGrupoEstoqueDesc, ""))
            loc_oPagina.txt_4c__cd_estoque.Value   = ALLTRIM(TratarNulo(.this_cContaEstoque, ""))
            loc_oPagina.txt_4c__ds_estoque.Value   = ALLTRIM(TratarNulo(.this_cContaEstoqueDesc, ""))
            loc_oPagina.txt_4c__grupo.Value        = ALLTRIM(TratarNulo(.this_cGrupoProduto, ""))
            loc_oPagina.txt_4c__grupo_desc.Value   = ALLTRIM(TratarNulo(.this_cGrupoProdutoDesc, ""))
            loc_oPagina.txt_4c_Fornecedor.Value    = ALLTRIM(TratarNulo(.this_cFornecedor, ""))
            loc_oPagina.txt_4c_DesFornecedor.Value = ALLTRIM(TratarNulo(.this_cDesFornecedor, ""))
        ENDWITH

        loc_oPagina.obj_4c_Fwoption1.Value = IIF(VARTYPE(loc_nTipoValor) = "N" AND ;
                                                BETWEEN(loc_nTipoValor, 1, 3), loc_nTipoValor, 1)

        THIS.AtualizarEstadoDescricoes()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - Abandona os filtros digitados e recomeca.
    *   Limpa os campos, reabilita a tela, reacerta os botoes e devolve o foco
    *   ao PRIMEIRO campo (Moeda), como o usuario esperaria ao reiniciar o
    *   preenchimento. NAO fecha a tela: quem fecha eh o Encerrar
    *   (BtnEncerrarClick), que eh o Buttons(4) do btnReport legado.
    *   SetFocus so com o controle Visible E Enabled - SetFocus em controle
    *   desabilitado estoura em runtime.
    *   PUBLIC: o harness de teste chama oForm.BtnCancelarClick() de FORA da
    *   classe (regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oPagina

        THIS.LimparCampos()
        THIS.HabilitarCampos(.T.)
        THIS.AjustarBotoesPorModo()

        IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
            RETURN
        ENDIF
        loc_oPagina = THIS.pgf_4c_Paginas.Page1
        IF VARTYPE(loc_oPagina) = "O" AND PEMSTATUS(loc_oPagina, "txt_4c__cd_moeda", 5)
            IF loc_oPagina.txt_4c__cd_moeda.Visible AND loc_oPagina.txt_4c__cd_moeda.Enabled
                loc_oPagina.txt_4c__cd_moeda.SetFocus()
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - Nome canonico do botao de ACAO do projeto.
    *   Num frmrelatorio nao ha registro a gravar: a acao que "efetiva" a tela
    *   eh EMITIR o relatorio, e o legado trata Imprimir como a emissao
    *   definitiva (Buttons(2), "Report Form SigReMgr to Printer Prompt
    *   NoConsole") contra o Visualizar, que eh so preview. Por isso este
    *   metodo DELEGA para BtnImprimirClick - mesmo padrao de FormSIGREMCD.prg
    *   e dos demais forms REPORT do projeto.
    *   NAO existe botao novo na tela por causa deste metodo: os 4 Buttons(N)
    *   do cmg_4c_Botoes continuam sendo os unicos, exatamente como o btnReport
    *   legado (PILAR 1 - nada inventado).
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnImprimirClick()
    ENDPROC
ENDDEFINE
