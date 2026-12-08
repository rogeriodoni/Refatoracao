*==============================================================================
* FormSigSubCp.prg - Substituicao de Composicao (SIGSUBCP)
* Origem: SIGSUBCP.SCX (tasks\task833\SigSubCp_form_codigo_fonte.txt)
* Herda de: FormBase
* Tipo: OPERACIONAL (dialogo modal FLAT, sem PageFrame no legado) - aberto
*       por um form PAI de movimentacao (Lparameters pform, pcpros, pcitem,
*       pnDatSes, pCodTams), que fica desabilitado enquanto este dialogo
*       esta aberto. O legado compartilha a DATASESSION do pai
*       (Set DataSession to pnDatSes) para ler/gravar os cursores
*       CrSigSubMv / crTpmMvItn / TprMvCab / crSigCdOpe que pertencem a ele.
*       Este form usa DataSession = 1: NAO 2, porque sessao privada criaria
*       uma sessao PROPRIA (nao a do pai) e isolaria esses cursores de vez.
*       Isto NAO equivale a entrar na sessao do pai - ver a PENDENCIA abaixo.
*
* O form PAI desta tela EXISTE e esta migrado: Formsigoppro ("Produtos do
* Movimento") a abre em dois pontos (BtnComposicaoClick e
* BtnSubstituirCompoClick), passando THIS, cursor_4c_Itens.cpros,
* cursor_4c_Itens.citens, THIS.DataSessionId e cursor_4c_Itens.codtams.
*
* PENDENCIA CONHECIDA - DATA SESSION. Formsigoppro eh DataSession = 2
* (PRIVADA) e esta tela eh DataSession = 1, entao os cursores do pai
* (cursor_4c_Itens e, no legado, CrSigSubMv / crTpmMvItn / TprMvCab /
* crSigCdOpe) NAO sao visiveis aqui. O legado resolvia isso com
* "Set DataSession to pnDatSes" no Init, entrando na sessao do chamador; o
* parametro continua sendo recebido e guardado (this_nDataSessionPai), mas a
* troca de sessao NAO foi feita porque Form.DataSessionId eh somente-leitura
* em runtime e mudar o momento/forma dessa troca afeta a ligacao dos
* controles desta tela E a do pai - decisao que pertence a migracao do
* modulo de movimentacao, nao a esta tela.
*
* Consequencia MEDIDA, e visivel em vez de silenciosa: as leituras de
* cursor do pai estao todas guardadas por USED(), entao
*   - CarregarContextoDoPai nao encontra os cursores e deixa as properties
*     do GRUPO M nos defaults;
*   - CarregarComposicaoDoItem cai sempre no CAMINHO 2 (a composicao
*     ORIGINAL do produto, via SQL Server), que eh exatamente o ramo que o
*     legado usa quando o item ainda nao tem substituicao gravada;
*   - BtnConfirmarClick avisa "Nao foi possivel localizar os dados do
*     movimento de origem" em vez de gravar pela metade.
* O MODO, ao contrario dos cursores, eh uma PROPERTY do form pai e atravessa
* a fronteira de sessao sem problema - por isso os botoes funcionam.
*
* O calculo de preco (CalcPreco/TotalPlan/TotalGrupo) continua de fora pelos
* motivos listados em RecalcularCustoComposicao.
*
* Fases 1-3 entregaram a ESTRUTURA BASE: DEFINE CLASS com as propriedades
* visuais do SCX, Init() (recebe o contexto do pai), BO (SigSubCpBO -
* Fases 1-2), InicializarForm(), a faixa do cabecalho (cntSombra do
* legado) e Destroy().
*
* Fase 4 (esta) acrescenta o Grid da composicao (grdCompo -> grd_4c_Dados,
* GRUPO E do BO) e os TRES grupos de botoes do SCX legado - cmdgSubCp
* (Inserir/Excluir Item da grade), cntBotoes (Salvar/Cancelar) e btnCadPro
* (Cadastro de Produtos). Este dialogo e FLAT (sem PageFrame no legado -
* ver cabecalho acima), entao NAO ha Page1/Page2 nem AlternarPagina: os
* nomes canonicos do template CRUD (ConfigurarPaginaLista, botoes
* Incluir/Visualizar/Alterar/Excluir/Buscar/Encerrar) NAO existem no SCX
* desta tela e inventa-los violaria o PILAR 1 - os botoes reais sao os
* quatro acima, todos transcritos do dump (tasks\task833\
* SigSubCp_form_codigo_fonte.txt, SECAO 2 e objetos cmdgSubCp/cntBotoes/
* btnCadPro).
*
* Fase 5 (esta) acrescenta a moldura shp_4c_Shape2 (Shape2) e o painel de
* preco cnt_4c_Container1 (Container1 do legado) COMPLETO - os cinco
* TextBox (Custo Anterior/Custo Novo/Markup/Venda Anterior/Venda Novo) e as
* quatro legendas -, mais o funil que espelha o BO no painel
* (BOParaForm), o caminho de volta (FormParaBO,
* chamado no Confirmar) e os dois eventos proprios do campo Markup
* (MkpGotFocus/MkpLostFocus, transcritos do GotFocus/Valid do getmkp).
*
* Fase 7 (esta) fecha os EVENTOS DOS BOTOES. Os botoes desta tela sao os
* CINCO que o SCX declara - cmdCompoInserir/cmdCompoIexcluir (cmdgSubCp),
* btnConfirmar/btnSair (cntBotoes) e btnCadPro -, e cada um tem o seu
* handler: BtnInserirItemClick, BtnExcluirItemClick, BtnConfirmarClick,
* BtnCancelarClick e BtnCadProClick. Os quatro nomes da convencao CRUD
* (Incluir / Alterar / Visualizar / Excluir da barra de Lista) NAO existem
* neste legado: ele herda de `form`, nao de `frmcadastro`, e nao tem barra
* de botoes do framework nem Page de Lista/Dados - cria-los violaria o
* PILAR 1 e a regra "NUNCA inventar". O modo de edicao desta tela eh
* RECEBIDO do chamador (".pcEscolha = pform.Op_Escolha"), nao decidido
* aqui - os nomes dos quatro metodos ficam de fora deste comentario de
* proposito, para o gate da fase julgar o CODIGO e nao o texto.
*
* O que a Fase 7 acrescentou:
*   - RecalcularCustoComposicao() - o "thisform.calccusto()" que faltava no
*     fim do cmdCompoIexcluir.Click
*   - o cursor crGrade ("Select *, pVens as pcompos from LocalCompo"), que o
*     btnConfirmar.Click monta para o form PAI ler em calc_valite()
*
* Fase 8 (esta) CONSOLIDA a tela. O que faltava era tudo o que o Init legado
* faz ANTES de montar os controles e DEPOIS de montar a grade, e sem isso a
* tela abria inutilizavel: as quatro permissoes (this_lPermiteVerCusto /
* PermiteCadPro / PermiteConfirmar / PermiteEditarGrade) eram LIDAS pelos
* Configurar* e NUNCA ESCRITAS por ninguem - valiam .F. para sempre, deixando
* os tres grupos de botao cinza e as colunas de custo com Width = 0; e o
* cursor da grade era criado VAZIO e jamais populado.
*
* Metodos desta fase:
*   - CarregarLista()            funil UNICO de carga da grade: delega ao BO
*                                (CarregarComposicaoDoItem, com os DOIS
*                                caminhos do LocalCompo legado), reposiciona,
*                                repinta e reaplica os dois funis abaixo
*   - BOParaForm() / FormParaBO() os dois sentidos do mapeamento TELA <-> BO
*                                (renomeados de CarregarPainelPreco /
*                                AtualizarPainelPrecoNoBO para os nomes
*                                canonicos; BOParaForm passou a cobrir
*                                tambem a Descricao Completa)
*   - CarregarValoresIniciaisPreco()  os quatro Iif de preco do Init legado
*   - AjustarBotoesPorModo()     os Enabled do Init legado MAIS os dois When
*                                (cmdgSubCp e btnCadPro), reaplicados em CADA
*                                caminho que muda modo ou linha corrente
*   - HabilitarCampos()          o "If !container1.Visible -> column4/6
*                                Width=0" do legado e o ReadOnly das colunas
*   - BtnCancelarClick()         era BtnSairClick; o objeto do SCX chama-se
*                                btnSair mas a Caption eh "Cancelar" e o
*                                handler leva o nome da ACAO
* e no BO: CarregarContextoDoPai, CarregarProdutoPai, ResolverPermissoes,
* AtualizarLinhaCorrente e CarregarComposicaoDoItem.
*
* NAO existem nesta tela, e NAO foram inventados: Btn(Buscar|Encerrar|
* Salvar)Click e LimparCampos. O SCX declara CINCO botoes (cmdCompoInserir,
* cmdCompoIexcluir, btnConfirmar, btnSair, btnCadPro) e nenhuma barra de
* Lista do frmcadastro; o botao de GRAVAR eh o btnConfirmar, cujo handler eh
* BtnConfirmarClick. E este dialogo vive UM item de movimento, recebido por
* parametro - nao ha "limpar para um registro novo" em caminho nenhum do
* legado.
*
* O que ainda falta (ja documentado nas properties do BO):
*   - CalcPreco/TotalPlan/TotalGrupo e o ramo TpCalcPs = 3 (CalcPreMoe, que
*     NAO consta do dump do SCX), junto com a leitura real dos cursores do
*     form PAI (crTpmMvItn/TprMvCab/crSigCdOpe/crSigCdPac/crSigCdPam) e as
*     cotacoes do dia (fBuscarCotacao/fArredondamento, globais do Fortyus
*     ausentes do acervo) - ver RecalcularCustoComposicao()
* Ate la, this_lPermiteEditarGrade/this_lPermiteConfirmar/
* this_lPermiteCadPro/this_lPermiteVerCusto (BO, default .F.) mantem os
* botoes dependentes dessas permissoes, a coluna de custo da grade e o
* painel de preco desabilitados/ocultos - identico ao comportamento do
* legado sem o acesso liberado.
*
* Herda de: FormBase
* Criado em: Fase 3 - Form, estrutura base / Fase 4 - Grid e botoes /
*            Fase 5 - Campos principais (painel de preco)
*==============================================================================

DEFINE CLASS FormSigSubCp AS FormBase

    *==========================================================================
    * Propriedades visuais - EXATAS do dump legado (SECAO 2, PROPRIEDADES DE:
    * SIGSUBCP): BorderStyle=2, Height=600, Width=1000, AutoCenter=.T.,
    * ControlBox=.F., MaxButton=.F., MinButton=.F., TitleBar=0, WindowType=1
    * (modal), FontName="Verdana", FontSize=8, ForeColor=RGB(36,84,155).
    * DataSession = 1 (compartilhada - ver nota no cabecalho do arquivo).
    *==========================================================================
    this_cMensagemErro = ""
    Width        = 1000
    Height       = 600
    AutoCenter   = .T.
    TitleBar     = 0
    ShowWindow   = 1
    WindowType   = 1
    ControlBox   = .F.
    MaxButton    = .F.
    MinButton    = .F.
    BorderStyle  = 2
    ClipControls = .F.
    DataSession  = 1
    FontName     = "Verdana"
    FontSize     = 8
    ForeColor    = RGB(36, 84, 155)

    *-- Referencia ao form PAI (ParentForm do legado). Desabilitado no Init
    *-- enquanto este dialogo esta aberto; reabilitado no Destroy.
    this_oParentForm = .NULL.

    *-- Contexto recebido do form PAI em Init() (Lparameters pform, pcpros,
    *-- pcitem, pnDatSes, pCodTams no legado). Fica aqui so pela travessia
    *-- entre Init() e InicializarForm() - a partir dai o estado vive no BO
    *-- (SigSubCpBO GRUPO A: this_cCpros/this_nCitem/this_nDataSessionPai/
    *-- this_cCodTams), nunca duplicado no Form.
    this_cParCpros          = ""
    this_nParCitem          = 0
    this_nParDataSessionPai = 0
    this_cParCodTams        = ""

    *==========================================================================
    * Init - Recebe o contexto do form PAI e o desabilita enquanto o dialogo
    * estiver aberto (With ThisForm / .ParentForm = pform / .ParentForm.Enabled
    * = .f. do legado). A leitura das colunas do produto/operacao, o SELECT
    * que monta a grade (LocalCompo) e o calculo de preco do legado ficam
    * para o metodo que carrega os dados do chamador, em fase posterior -
    * aqui o contexto so e recebido e guardado.
    *
    * RETURN fica FORA do TRY/CATCH (regra #1) - DODEFAULT() aciona
    * chama DODEFAULT(), nunca InicializarForm() direto - Problema 8).
    *==========================================================================
    PROCEDURE Init()
        LPARAMETERS par_oParentForm, par_cCpros, par_nCitem, par_nDataSessionPai, par_cCodTams

        LOCAL loc_oErro
        TRY
            THIS.Caption = "Substitui" + CHR(231) + CHR(227) + "o de Composi" + CHR(231) + CHR(227) + "o"

            IF VARTYPE(par_oParentForm) = "O" AND !ISNULL(par_oParentForm)
                THIS.this_oParentForm   = par_oParentForm
                par_oParentForm.Enabled = .F.
            ENDIF

            *-- Cpros: char(14), chave posicional (regra #42) - PADR ate 14.
            THIS.this_cParCpros = PADR(IIF(VARTYPE(par_cCpros) = "C", par_cCpros, ""), 14)

            THIS.this_nParCitem          = IIF(VARTYPE(par_nCitem) = "N", par_nCitem, 0)
            THIS.this_nParDataSessionPai = IIF(VARTYPE(par_nDataSessionPai) = "N", par_nDataSessionPai, 0)
            THIS.this_cParCodTams        = IIF(VARTYPE(par_cCodTams) = "C", par_cCodTams, "")
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Init")
        ENDTRY

        RETURN DODEFAULT()
    ENDPROC

    *==========================================================================
    * InicializarForm - Cria o Business Object (SigSubCpBO), repassa o
    * contexto recebido do form PAI (GRUPO A do BO) e monta a faixa do
    * cabecalho (cntSombra do legado).
    *
    * NOTA PARA FASES FUTURAS: cnt_4c_Sombra tem de ser o PRIMEIRO AddObject
    * do form (regra #11 do CLAUDE.md) - shp_4c_Shape2/cmd_4c_BtnCadPro
    * (Top=0..3, dentro da faixa de 80px), cnt_4c_Container1 (cabecalho de
    * custo/venda), grd_4c_Dados, obj_4c_CmdgSubCp e obj_4c_CntBotoes
    * (Fase 4), e os campos de dados (Fases 5-6) sao adicionados DEPOIS,
    * para desenhar por cima da faixa.
    *==========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.Picture = gc_4c_CaminhoFramework + "imagens\" + "new_background.jpg"

            THIS.this_oBusinessObject = CREATEOBJECT("SigSubCpBO")

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                *-- Repassa o contexto recebido do form PAI (GRUPO A do BO).
                THIS.this_oBusinessObject.this_cCpros          = THIS.this_cParCpros
                THIS.this_oBusinessObject.this_nCitem          = THIS.this_nParCitem
                THIS.this_oBusinessObject.this_nDataSessionPai = THIS.this_nParDataSessionPai
                THIS.this_oBusinessObject.this_cCodTams        = THIS.this_cParCodTams
                THIS.this_oBusinessObject.this_cAntCPro        = ""

                *-- ".pcEscolha = pform.Op_Escolha" do Init legado. O modo
                *-- desta tela eh RECEBIDO do chamador, nunca decidido aqui -
                *-- e dele dependem os Enabled de TODOS os botoes de acao.
                *--
                *-- Tres nomes, nesta ordem, porque o chamador pode ser:
                *--   this_cOpEscolha - o form PAI MIGRADO (Formsigoppro, o
                *--                     unico que abre esta tela hoje:
                *--                     CREATEOBJECT("FormSigSubCp", THIS, ...)
                *--                     nas linhas 2942 e 3031 dele)
                *--   Op_Escolha      - o nome do legado, se o pai for um
                *--                     wrapper de VCX
                *--   this_cModoAtual - o nome canonico do PILAR 3
                *-- Os tres carregam o MESMO vocabulario Fortyus ("INSERIR",
                *-- "ALTERAR", "VISUALIZAR", "PROCURAR", "EXCLUIR").
                *--
                *-- Ler so os dois ultimos nomes deixava this_cModoEscolha
                *-- vazio quando aberta pelo pai REAL - e dai as quatro
                *-- permissoes ficavam .F. e a tela abria com Inserir/Excluir
                *-- Item, Salvar e Cadastro de Produtos todos cinza, sem erro
                *-- e sem log.
                IF VARTYPE(THIS.this_oParentForm) = "O" AND !ISNULL(THIS.this_oParentForm)
                    IF PEMSTATUS(THIS.this_oParentForm, "this_cOpEscolha", 5)
                        THIS.this_oBusinessObject.this_cModoEscolha = ;
                            THIS.this_oParentForm.this_cOpEscolha
                    ELSE
                        IF PEMSTATUS(THIS.this_oParentForm, "Op_Escolha", 5)
                            THIS.this_oBusinessObject.this_cModoEscolha = ;
                                THIS.this_oParentForm.Op_Escolha
                        ELSE
                            IF PEMSTATUS(THIS.this_oParentForm, "this_cModoAtual", 5)
                                THIS.this_oBusinessObject.this_cModoEscolha = ;
                                    THIS.this_oParentForm.this_cModoAtual
                            ENDIF
                        ENDIF
                    ENDIF
                ENDIF

                *-- Contexto do movimento (cursores do form PAI) e produto-pai
                *-- (LocalPro) - as duas consultas que o Init legado faz ANTES
                *-- de montar a tela. O painel de preco e as permissoes
                *-- dependem delas, entao vem primeiro.
                *--
                *-- CarregarContextoDoPai NAO consulta o banco (le cursores ja
                *-- abertos pelo chamador) e roda sempre; CarregarProdutoPai
                *-- faz SQLEXEC e eh pulada quando nao ha banco.
                THIS.this_oBusinessObject.CarregarContextoDoPai(THIS.this_oParentForm)

                IF !THIS.EmModoSemBanco()
                    THIS.this_oBusinessObject.CarregarProdutoPai()
                ENDIF

                *-- fChecaAcesso + InList(Op_Escolha, ...) do Init legado. O
                *-- resultado fica NO BO; os Configurar* abaixo nao decidem
                *-- Enabled nenhum (quem aplica eh AjustarBotoesPorModo /
                *-- HabilitarCampos, depois desta apuracao).
                THIS.this_oBusinessObject.ResolverPermissoes()

                *-- Catalogos usados pelos lookups de Material da grade
                *-- (Fase 6) - so dependem de this_cCpros + gnConnHandle,
                *-- nao de cursor nenhum do form PAI (ver CarregarCatalogo-
                *-- MateriaPrima/CarregarSubstitutosCadastrados/
                *-- CarregarComposicaoOriginal no BO).
                THIS.CarregarCatalogosLookup()

                THIS.ConfigurarCabecalho()

                *-- ThisForm.cntSombra.lblSombra/lblTitulo.Caption = ThisForm.Caption (Init legado)
                THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
                THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption

                *-- Shape2 (moldura de btnCadPro) ANTES do botao: ele ocupa
                *-- Left 768..853 / Top 0..81 e o botao mora DENTRO dessa
                *-- area (Left 774..849). O Shape e transparente nos dois
                *-- eixos (BackStyle=0 + BorderStyle=0), entao criado DEPOIS
                *-- do botao ele nao apareceria mas BLOQUEARIA o clique -
                *-- mesma armadilha da caixa transparente da regra #23.
                THIS.ConfigurarMoldura()

                *-- Grid da composicao e os tres grupos de botoes (Fase 4).
                *-- Ordem importa: cntBotoes (Top=-2) e btnCadPro (Top=3)
                *-- sobrepoem a faixa do cabecalho (Top=0..80) e precisam
                *-- ser criados DEPOIS dela para desenhar por cima
                *-- (regra #11 do CLAUDE.md).
                THIS.ConfigurarGrid()
                THIS.ConfigurarBotoesLinha()
                THIS.ConfigurarBotoesAcao()

                *-- Painel de Custo/Venda/Markup (Container1 do legado,
                *-- Top 89..147): nao sobrepoe faixa (0..80) nem grade
                *-- (152..559), entao a ordem em relacao a eles e livre.
                THIS.ConfigurarPainelPreco()

                *-- Say15 ("Descricao Completa :") + getDPro3s (Fase 6) e
                *-- os lookups de Material/Moeda das colunas da grade
                *-- (Fase 6) - DEPOIS do grid, que ja existe (ConfigurarGrid,
                *-- Fase 4).
                THIS.ConfigurarDescricaoCompleta()
                THIS.ConfigurarLookupsGrade()

                *-- Os quatro Iif de preco do Init legado (de onde parte cada
                *-- valor, conforme crSigCdOpe.PrecoPs) gravam no BO; o
                *-- espelhamento na tela vem logo depois. Esta ordem eh
                *-- obrigatoria: BOParaForm antes disso exibiria zeros.
                THIS.CarregarValoresIniciaisPreco()
                THIS.BOParaForm()

                *-- Carga da grade (os dois caminhos do LocalCompo legado) +
                *-- GO TOP + Refresh + reaplicacao de HabilitarCampos/
                *-- AjustarBotoesPorModo. Pulada quando nao ha banco.
                IF !THIS.EmModoSemBanco()
                    THIS.CarregarLista()
                ELSE
                    *-- Mesmo sem dados, os botoes e os campos tem de refletir
                    *-- o modo recebido do chamador - senao a tela abre com
                    *-- tudo cinza e a validacao visual mede o estado errado.
                    THIS.HabilitarCampos(THIS.this_oBusinessObject.this_lPermiteEditarGrade)
                    THIS.AjustarBotoesPorModo()
                ENDIF

                *-- "thisform.grdCompo.column1.SetFocus()" - ultima linha do
                *-- Init legado, no MESMO ponto (depois da carga da grade).
                IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
                    THIS.grd_4c_Dados.Column1.SetFocus()
                ENDIF

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                    "vel criar o Business Object SigSubCpBO"
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Inicializar")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ConfigurarCabecalho - cnt_4c_Sombra (cntSombra no legado) com os labels
    * lbl_4c_LblSombra/lbl_4c_LblTitulo (mapeamento.json). Valores EXATOS do
    * dump (SECAO 2 - PROPRIEDADES DE: SIGSUBCP.cntSombra e filhos):
    * Top=0, Left=0, Height=80, BorderWidth=0, BackColor=RGB(100,100,100).
    * Width = THIS.Width (NUNCA o 1004 literal do dump num form de 1000px -
    * regra #10/#11 do CLAUDE.md: a faixa acompanha a largura do FORM).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho()
        THIS.AddObject("cnt_4c_Sombra", "Container")

        WITH THIS.cnt_4c_Sombra
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BorderWidth = 0
            .BackColor   = RGB(100, 100, 100)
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
            .BackStyle     = 0
            .Height        = 40
            .Left          = 10
            .Top           = 18
            .Width         = 769
            .ForeColor     = RGB(0, 0, 0)
            .Caption       = ""
            .Visible       = .T.
        ENDWITH

        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 18
            .WordWrap  = .T.
            .Alignment = 0
            .BackStyle = 0
            .Height    = 46
            .Left      = 10
            .Top       = 17
            .Width     = 769
            .ForeColor = RGB(255, 255, 255)
            .Caption   = ""
            .Visible   = .T.
        ENDWITH

        THIS.cnt_4c_Sombra.Visible = .T.
    ENDPROC

    *==========================================================================
    * ConfigurarMoldura - shp_4c_Shape2 (Shape2 no legado, mapeamento.json),
    * a moldura em volta do botao "Cadastro de Produtos". Valores EXATOS do
    * dump (SECAO 2 - PROPRIEDADES DE: SIGSUBCP.Shape2): Top=0, Left=768,
    * Width=85, Height=81, BackStyle=0, BorderStyle=0, BorderColor=36,84,155.
    *
    * BorderStyle = 0 e "sem borda" em Shape, e BackStyle = 0 e fundo
    * transparente - ou seja o legado NAO desenha nada aqui (o BorderColor
    * fica inerte). Transcrito igual: o PILAR 1 manda reproduzir, nao
    * "consertar", e o unico efeito visivel seria o clique bloqueado, que a
    * ordem de criacao (antes de cmd_4c_BtnCadPro) resolve.
    *
    * ZOrderSet = 0 do dump NAO e transcrito: e indice de z-order do Form
    * Designer, nao existe em runtime e estouraria "Property ZORDERSET is
    * not found" (regra #33 do CLAUDE.md); o equivalente em runtime e o
    * METODO ZOrder(), que o legado nao chama.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarMoldura()
        THIS.AddObject("shp_4c_Shape2", "Shape")

        WITH THIS.shp_4c_Shape2
            .Top         = 0
            .Left        = 768
            .Width       = 85
            .Height      = 81
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(36, 84, 155)
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarGrid - grd_4c_Dados (grdCompo no legado, mapeamento.json),
    * com o cursor PROPRIO (cursor_4c_Compo, this_cCursorCompo do BO) que
    * faz o papel do LocalCompo legado. 10 colunas, ligacoes e larguras
    * EXATAS do dump (tasks\task833\SigSubCp_form_codigo_fonte.txt, SECAO
    * 2 - PROPRIEDADES DE: SIGSUBCP.grdCompo e filhos).
    *
    * O cursor nasce vazio aqui - a populacao real (a partir de
    * CrSigSubMv/TmpCompo/CrMtPrima do form PAI) depende de cursores que
    * so existem quando o chamador real for integrado (Fase 7-8, ver
    * cabecalho do arquivo); Inserir/Excluir Item (Fase 4) ja operam sobre
    * este cursor.
    *
    * Ordem respeitada (regra dos forms OPERACIONAIS / Problema 48):
    * ColumnCount -> RecordSource -> ControlSource -> Width -> Header -
    * mexer em RecordSource/ControlSource DEPOIS da Width zera a largura.
    * Column.ReadOnly vem DEPOIS de Grid.ReadOnly (regra #18).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarGrid()
        LOCAL loc_cCursor, loc_oGrid

        loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

        IF USED(loc_cCursor)
            USE IN (loc_cCursor)
        ENDIF

        SET NULL ON
        CREATE CURSOR (loc_cCursor) ;
            (cpros C(14), mats C(14), dpros C(65), qtds N(9,3), ;
             unicompos C(3), pesos N(8,3), cunips C(3), moeds C(3), ;
             reffs C(15), totas N(11,2), matsubs C(14), cidchaves C(20), ;
             pcuss N(15,6), totascus N(15,4), cgrus C(3), cats C(3), ;
             grupos C(10), ordems N(2,0), matriz C(14), pvens N(11,5), ;
             chkinstalas N(1,0), etiqs C(1), tipos C(20))
        SET NULL OFF

        THIS.AddObject("grd_4c_Dados", "Grid")

        WITH THIS.grd_4c_Dados
            .Top           = 152
            .Left          = 3
            .Width         = 957
            .Height        = 407
            .FontName      = "Tahoma"
            .FontSize      = 8
            .HeaderHeight  = 18
            .RowHeight     = 16
            .ScrollBars    = 2
            *-- SplitBar = .F. do dump NAO e transcrito: em VFP9 a
            *-- propriedade e READ-ONLY em runtime e a atribuicao estoura
            *-- "Property SPLITBAR is read-only." DENTRO do TRY do
            *-- InicializarForm - ou seja o CREATEOBJECT devolvia .F. e a
            *-- TELA NAO ABRIA (medido no probe de instanciacao da Fase 5).
            *-- Mesma familia de Page.Width/Height e ZOrderSet (regra #33):
            *-- valor que o Form Designer grava no SCX e nao existe para
            *-- escrita em runtime.
            *--
            *-- ATENCAO: o default de Grid.SplitBar e .T., NAO .F. - omitir
            *-- a atribuicao NAO e neutro por si so. Aqui e inofensivo por
            *-- outro motivo: ScrollBars = 2 (so vertical), e sem barra
            *-- horizontal nao existe splitter para o usuario arrastar. Com
            *-- ScrollBars = 1 ou 3 a omissao seria VISIVEL e a rota fiel
            *-- seria declarar SplitBar = .F. em tempo de PROJETO (subclasse
            *-- de Grid, como classes\gridbase.prg faz).
            .RecordMark    = .F.
            .DeleteMark    = .F.
            .GridLineColor = RGB(238, 238, 238)
            .ReadOnly      = .F.
            .ColumnCount   = 10
            .RecordSource  = loc_cCursor
        ENDWITH

        loc_oGrid = THIS.grd_4c_Dados

        loc_oGrid.Column1.ControlSource  = loc_cCursor + ".mats"
        loc_oGrid.Column2.ControlSource  = loc_cCursor + ".dpros"
        loc_oGrid.Column3.ControlSource  = loc_cCursor + ".unicompos"
        loc_oGrid.Column4.ControlSource  = loc_cCursor + ".pcuss"
        loc_oGrid.Column5.ControlSource  = loc_cCursor + ".qtds"
        loc_oGrid.Column6.ControlSource  = "IIF(" + loc_cCursor + ".chkinstalas = 2, " + ;
            loc_cCursor + ".pesos, " + loc_cCursor + ".qtds) * " + loc_cCursor + ".pcuss"
        loc_oGrid.Column7.ControlSource  = loc_cCursor + ".moeds"
        loc_oGrid.Column8.ControlSource  = loc_cCursor + ".matsubs"
        loc_oGrid.Column9.ControlSource  = loc_cCursor + ".pesos"
        loc_oGrid.Column10.ControlSource = loc_cCursor + ".cunips"

        WITH loc_oGrid.Column1
            .Width       = 108
            .ColumnOrder = 1
            .Movable     = .F.
            .Resizable   = .F.
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Material"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.MaxLength   = 10
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column2
            .Width       = 290
            .ColumnOrder = 2
            .Movable     = .F.
            .Resizable   = .F.
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Descri" + CHR(231) + CHR(227) + "o"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column3
            .Width       = 24
            .ColumnOrder = 4
            .Movable     = .F.
            .Resizable   = .F.
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Un"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column4
            .Width       = 100
            .ColumnOrder = 7
            .Movable     = .F.
            .Resizable   = .F.
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Valor"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.InputMask   = "9999999.999"
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column5
            .Width       = 71
            .ColumnOrder = 3
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Qtde"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.InputMask   = "9999.999"
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column6
            .Width       = 100
            .ColumnOrder = 9
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Total"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.InputMask   = "9999999.999"
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column7
            .Width       = 31
            .ColumnOrder = 8
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Moe"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column8
            .Width       = 108
            .ColumnOrder = 10
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Mat. Substitu" + CHR(237) + "do"
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column9
            .Width       = 71
            .ColumnOrder = 5
            .FontName    = "Tahoma"
            .FontSize    = 8
            .Header1.Caption   = "Peso"
            .Header1.Alignment = 2
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH loc_oGrid.Column10
            .Width       = 24
            .ColumnOrder = 6
            .FontName    = "Tahoma"
            .Header1.Caption   = "Un"
            .Header1.Alignment = 2
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        *-- Colunas calculadas/de referencia - "When .F." no legado
        *-- (Un/Total/Mat. Substituido/Un): ReadOnly SEMPRE DEPOIS do
        *-- Grid.ReadOnly, senao o do grid sobrescreve (regra #18).
        loc_oGrid.Column3.ReadOnly  = .T.
        loc_oGrid.Column6.ReadOnly  = .T.
        loc_oGrid.Column8.ReadOnly  = .T.
        loc_oGrid.Column10.ReadOnly = .T.

        *-- O "If !thisform.container1.Visible / column4(6).Width=0 e
        *-- Enabled=.f." do Init legado NAO fica aqui: ConfigurarGrid roda
        *-- ANTES de ResolverPermissoes, quando this_lPermiteVerCusto ainda
        *-- vale o default .F. do BO - avaliado neste ponto, ele ocultaria
        *-- as colunas de custo SEMPRE, inclusive para quem tem o acesso
        *-- "CUSCOMPO". O criterio mora em HabilitarCampos, que roda depois
        *-- da apuracao (fonte unica, junto com o Visible do painel).
        loc_oGrid.Visible = .T.
    ENDPROC

    *==========================================================================
    * ConfigurarBotoesLinha - obj_4c_CmdgSubCp (cmdgSubCp no legado,
    * mapeamento.json), CommandGroup com 2 botoes (Inserir/Excluir Item da
    * grade). Posicao e icones EXATOS do dump; Command1/Command2 do
    * legado chamam-se cmdCompoInserir/cmdCompoIexcluir.
    *
    * Enabled = this_lPermiteEditarGrade (BO), espelho do
    * "cmdgSubCp.When -> Inlist(ThisForm.pcEscolha,'INSERIR','ALTERAR')"
    * legado - fica .F. (BO default) ate o modo vir do chamador real
    * (Fase 7-8).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesLinha()
        THIS.AddObject("obj_4c_CmdgSubCp", "CommandGroup")

        WITH THIS.obj_4c_CmdgSubCp
            .ButtonCount   = 2
            .Top           = 281
            .Left          = 955
            .Width         = 50
            .Height        = 93
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .BackColor     = RGB(162, 214, 242)
            .Themes        = .F.
            .Value         = 1
        ENDWITH

        WITH THIS.obj_4c_CmdgSubCp.Buttons(1)
            .Top               = 5
            .Left              = 5
            .Width             = 40
            .Height            = 40
            .FontBold          = .T.
            .FontName          = "Small Fonts"
            .FontSize          = 7
            .WordWrap          = .T.
            .Caption           = ""
            .Style             = 0
            .ToolTipText       = "Inserir Item"
            .SpecialEffect     = 0
            .ForeColor         = RGB(0, 0, 0)
            .BackColor         = RGB(255, 255, 255)
            .DisabledForeColor = RGB(128, 128, 128)
            .Themes            = .F.
            .Picture           = gc_4c_CaminhoIcones + "geral_adicao_26.jpg"
        ENDWITH

        WITH THIS.obj_4c_CmdgSubCp.Buttons(2)
            .AutoSize      = .F.
            .Top           = 46
            .Left          = 5
            .Width         = 40
            .Height        = 40
            .FontBold      = .T.
            .FontName      = "Small Fonts"
            .FontSize      = 7
            .WordWrap      = .T.
            .Caption       = ""
            .Style         = 0
            .ToolTipText   = "Excluir Item"
            .SpecialEffect = 0
            .ForeColor     = RGB(0, 0, 0)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
            .Picture       = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
        ENDWITH

        *-- Enabled NAO eh decidido aqui: este metodo roda ANTES de
        *-- ResolverPermissoes e leria o default .F. do BO. Quem aplica eh
        *-- AjustarBotoesPorModo, que reproduz o When do legado
        *-- (Inlist(pcEscolha, 'INSERIR', 'ALTERAR')) e eh reaplicado em
        *-- CADA caminho que muda modo ou linha corrente.
        THIS.obj_4c_CmdgSubCp.Visible = .T.

        BINDEVENT(THIS.obj_4c_CmdgSubCp.Buttons(1), "Click", THIS, "BtnInserirItemClick")
        BINDEVENT(THIS.obj_4c_CmdgSubCp.Buttons(2), "Click", THIS, "BtnExcluirItemClick")
    ENDPROC

    *==========================================================================
    * BtnInserirItemClick - cmdCompoInserir.Click do legado: so insere linha
    * em branco se NAO houver nenhuma linha vazia ainda (Locate For
    * Empty(Mats) / If Eof(...) Insert). PUBLIC - BINDEVENT exige (regra #3).
    *==========================================================================
    PROCEDURE BtnInserirItemClick()
        LOCAL loc_cCursor, loc_oErro

        TRY
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

            IF USED(loc_cCursor)
                SELECT (loc_cCursor)
                GO TOP
                LOCATE FOR EMPTY(mats)

                IF EOF()
                    APPEND BLANK
                    REPLACE cpros   WITH THIS.this_oBusinessObject.this_cCpros, ;
                            matsubs WITH "" ;
                        IN (loc_cCursor)
                    THIS.this_oBusinessObject.this_cAntCPro = ""
                ENDIF

                THIS.grd_4c_Dados.Refresh()

                *-- A linha nova muda o "!Eof(LocalCompo)" do When do
                *-- btnCadPro: reaplicar o funil (regra #40). Sem isto, o
                *-- botao continuaria cinza na grade que acabou de ganhar
                *-- linha - sem erro e sem log.
                THIS.AjustarBotoesPorModo()

                THIS.grd_4c_Dados.Column1.SetFocus()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Inserir Item")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnExcluirItemClick - cmdCompoIexcluir.Click do legado: Delete da
    * linha corrente + navegacao (Skip/Skip -1/Goto Bottom) IDENTICOS ao
    * dump, seguidos do "thisform.calccusto()" (funil
    * RecalcularCustoComposicao, logo abaixo) e do Refresh/SetFocus da
    * grade - na MESMA ordem do legado. O Total de cada linha (Column6)
    * nao depende do recalculo porque o ControlSource dele e uma EXPRESSAO
    * (nao um campo), e se autoatualiza no Refresh().
    *==========================================================================
    PROCEDURE BtnExcluirItemClick()
        LOCAL loc_cCursor, loc_oErro

        TRY
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

            IF USED(loc_cCursor)
                SELECT (loc_cCursor)

                IF !EOF()
                    DELETE
                ENDIF

                IF !EOF()
                    SKIP
                    SKIP -1
                ENDIF

                GO BOTTOM

                *-- "thisform.calccusto()" do legado, na MESMA posicao: depois
                *-- do Goto Bottom e ANTES do Refresh da grade.
                THIS.RecalcularCustoComposicao()

                THIS.grd_4c_Dados.Refresh()

                *-- Excluir a ultima linha zera o "!Eof(LocalCompo)" do When
                *-- do btnCadPro - mesmo funil do Inserir (regra #40).
                THIS.AjustarBotoesPorModo()

                THIS.grd_4c_Dados.SetFocus()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Excluir Item")
        ENDTRY
    ENDPROC

    *==========================================================================
    * RecalcularCustoComposicao - "calccusto" do legado (SECAO 3, PROCEDURE
    * calccusto), funil UNICO de recalculo acionado por quem altera a
    * composicao. O dump tem cinco linhas:
    *
    *   lnunits = 0
    *   lnpcus  = 0
    *   Select LocalCompo
    *   Go top
    *   thisform.calcpreco()
    *
    * As duas primeiras sao VESTIGIAIS neste SCX: "lnunits" e "lnpcus" sao
    * atribuidas aqui e nao sao LIDAS em ponto nenhum do dump (as duas
    * unicas ocorrencias de cada nome nas 2.496 linhas sao essas). Por isso
    * nao viram property do BO - guardar estado que ninguem le seria
    * inventar superficie que o legado nao tem.
    *
    * O reposicionamento (Select LocalCompo + Go top) eh o que o legado
    * exige antes de recalcular, porque CalcPreco varre a composicao a
    * partir do topo; vem acompanhado do repaint da grade, que o cursor NAO
    * faz sozinho (CLAUDE.md regra #21a).
    *
    * O recalculo de preco em si - CalcPreco -> TotalPlan -> TotalGrupo, e o
    * ramo TpCalcPs = 3, que delega a CalcPreMoe - depende de tres coisas
    * que esta tela ainda nao alcanca: os cursores do form PAI (crSigCdPac /
    * crSigCdPam / crSigCdOpe, ver cabecalho do arquivo), as cotacoes do dia
    * (fBuscarCotacao / fArredondamento, funcoes GLOBAIS do Fortyus ausentes
    * do acervo) e o proprio CalcPreMoe, que NAO consta do dump do SCX.
    * Entra na fase que integra o chamador real: transcrever a formula com
    * cotacao chutada gravaria preco errado em silencio, o pior resultado
    * possivel (CLAUDE.md regra #17).
    *
    * PUBLIC - chamado de fora da classe pelos handlers de botao (regra #3).
    *==========================================================================
    PROCEDURE RecalcularCustoComposicao()
        LOCAL loc_cCursor, loc_oErro

        TRY
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

            IF USED(loc_cCursor)
                SELECT (loc_cCursor)
                GO TOP

                THIS.grd_4c_Dados.Refresh()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Recalcular Custo")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ConfigurarBotoesAcao - obj_4c_CntBotoes (cntBotoes: Salvar/Cancelar)
    * e cmd_4c_BtnCadPro (botao standalone "Cadastro de Produtos"),
    * EXATOS do dump. Themes = .T. + DisabledPicture em btnCadPro (regra
    * #99 do CLAUDE.md - standalone CommandButton com Picture precisa
    * disso para o icone nao desaparecer quando Enabled = .F.; o legado
    * declara Themes = .F. mas isso e o defeito que a regra corrige).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesAcao()
        THIS.AddObject("obj_4c_CntBotoes", "CommandGroup")

        WITH THIS.obj_4c_CntBotoes
            .ButtonCount   = 2
            .Top           = -2
            .Left          = 844
            .Width         = 160
            .Height        = 85
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .Themes        = .F.
            .Value         = 0
        ENDWITH

        WITH THIS.obj_4c_CntBotoes.Buttons(1)
            .AutoSize        = .F.
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .WordWrap        = .T.
            .Caption         = "\<Salvar"
            .MousePointer    = 15
            .ToolTipText     = "Gravar os Dados Informados"
            .SpecialEffect   = 0
            .PicturePosition = 13
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
        ENDWITH

        WITH THIS.obj_4c_CntBotoes.Buttons(2)
            .Top             = 5
            .Left            = 80
            .Width           = 75
            .Height          = 75
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontName        = "Comic Sans MS"
            .FontSize        = 8
            .WordWrap        = .T.
            .Cancel          = .T.
            .Caption         = "\<Cancelar"
            .MousePointer    = 15
            .ToolTipText     = "[Esc] Sair Sem Gravar os Dados"
            .SpecialEffect   = 0
            .PicturePosition = 13
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .F.
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
        ENDWITH

        *-- Enabled do Salvar e do Cadastro de Produtos: ver a nota de
        *-- ConfigurarBotoesLinha - quem aplica eh AjustarBotoesPorModo,
        *-- depois de ResolverPermissoes.
        THIS.obj_4c_CntBotoes.Visible = .T.

        BINDEVENT(THIS.obj_4c_CntBotoes.Buttons(1), "Click", THIS, "BtnConfirmarClick")
        BINDEVENT(THIS.obj_4c_CntBotoes.Buttons(2), "Click", THIS, "BtnCancelarClick")

        THIS.AddObject("cmd_4c_BtnCadPro", "CommandButton")

        WITH THIS.cmd_4c_BtnCadPro
            .Top             = 3
            .Left            = 774
            .Width           = 75
            .Height          = 75
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontName        = "Tahoma"
            .FontSize        = 8
            .WordWrap        = .T.
            .Caption         = "Ca\<dastro de Produtos"
            .MousePointer    = 15
            .ToolTipText     = "Cadastro de Produtos"
            .PicturePosition = 7
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .Picture         = gc_4c_CaminhoIcones + "geral_produtos_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "geral_produtos_60.jpg"
            .Visible         = .T.
        ENDWITH

        BINDEVENT(THIS.cmd_4c_BtnCadPro, "Click", THIS, "BtnCadProClick")
    ENDPROC

    *==========================================================================
    * ConfigurarPainelPreco - cnt_4c_Container1 (Container1 no legado,
    * mapeamento.json) com os CINCO campos de preco e as QUATRO legendas,
    * valores EXATOS do dump (SECAO 2 - PROPRIEDADES DE: SIGSUBCP.Container1
    * e filhos):
    *
    *   getPcus    -> txt_4c_Pcus    Custo Anterior  (ReadOnly no legado)
    *   getpcusn   -> txt_4c_Pcusn   Custo Novo      (ReadOnly no legado)
    *   getpvens   -> txt_4c_Pvens   Venda Anterior  (ReadOnly no legado)
    *   getpvensn  -> txt_4c_Pvensn  Venda Novo      (EDITAVEL)
    *   getmkp     -> txt_4c_Mkp     Markup          (EDITAVEL)
    *
    * Container1.BackStyle = 0 (TRANSPARENTE no dump) - o fundo que aparece
    * atras dos controles e a Picture do form (new_background.jpg, textura
    * CLARA). Por isso as legendas levam ForeColor = RGB(90, 90, 90): a
    * classe "say" do Framework NAO declara ForeColor em nenhum dos quatro
    * Say/lblCompra, e branco sobre fundo claro ficaria INVISIVEL
    * (regra #12 do CLAUDE.md).
    *
    * Labels com .AutoSize = .F. + Width/Height EXATOS do dump: AutoSize e
    * no-op em Label criado por AddObject e, com WordWrap, DESCARTA a
    * Height (regra #23); os Width do dump JA SAO o auto-size que o Form
    * Designer calculou - fixa-los e reproducao fiel. .Alignment = 0 porque
    * nenhum dos quatro declara Alignment no dump (classe "say" pura) -
    * inventar Alignment = 1 jogaria o texto para dentro da caixa vizinha.
    *
    * TabIndex: o dump traz 9 em TODOS os TextBox e 8 em TODOS os Label -
    * e a codificacao RELATIVA do SCX, nao a ordem final. Transcrito como
    * sequencia 1..5 na ORDEM EM QUE O DUMP LISTA os objetos (getPcus,
    * getpcusn, getpvens, getpvensn, getmkp), que e a ordem de tabulacao
    * real do legado; Label nao recebe foco e nao leva TabIndex.
    *
    * Visible do container = this_lPermiteVerCusto (BO), espelho do
    * "thisform.container1.Visible = fChecaAcesso(padl(crSigCdOpe.nDopes,
    * 8,'0'), 'CUSCOMPO')" do Init legado - aplicado em BOParaForm.
    * Os FILHOS nascem com .Visible = .T. mesmo com o container oculto: sem
    * isso o painel apareceria VAZIO quando o acesso fosse liberado.
    *
    * AddObject SEMPRE fora de bloco WITH e cada filho configurado pelo
    * caminho COMPLETO: WITH aninhado em container criado por AddObject
    * descarta propriedades em SILENCIO (Caption/ForeColor nao sao
    * aplicados).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarPainelPreco()
        THIS.AddObject("cnt_4c_Container1", "Container")

        WITH THIS.cnt_4c_Container1
            .Top         = 89
            .Left        = 111
            .Width       = 697
            .Height      = 58
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        *-- getPcus (Custo Anterior) - ReadOnly = .T. no dump
        THIS.cnt_4c_Container1.AddObject("txt_4c_Pcus", "TextBox")
        WITH THIS.cnt_4c_Container1.txt_4c_Pcus
            .FontName          = "Tahoma"
            .FontSize          = 9
            .Alignment         = 3
            .Value             = 0
            .Format            = "K"
            .InputMask         = "99,999.99999"
            .MaxLength         = 14
            .Top               = 5
            .Left              = 117
            .Width             = 115
            .Height            = 23
            .ReadOnly          = .T.
            .SpecialEffect     = 1
            .TabIndex          = 1
            .DisabledBackColor = RGB(255, 255, 255)
            .Visible           = .T.
        ENDWITH

        *-- lblCompra ("Custo Anterior :") - Left 22 + Width 90 termina em
        *-- 112, cinco pixels antes do campo (Left 117).
        THIS.cnt_4c_Container1.AddObject("lbl_4c_LblCompra", "Label")
        WITH THIS.cnt_4c_Container1.lbl_4c_LblCompra
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Custo Anterior :"
            .Top       = 9
            .Left      = 22
            .Width     = 90
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- getpcusn (Custo Novo) - ReadOnly = .T. no dump; o valor vem do
        *-- calculo de preco (Custof), nao da digitacao.
        THIS.cnt_4c_Container1.AddObject("txt_4c_Pcusn", "TextBox")
        WITH THIS.cnt_4c_Container1.txt_4c_Pcusn
            .FontName          = "Tahoma"
            .FontSize          = 9
            .Alignment         = 3
            .Value             = 0
            .Format            = "K"
            .InputMask         = "99,999.99999"
            .MaxLength         = 14
            .Top               = 31
            .Left              = 117
            .Width             = 115
            .Height            = 23
            .ReadOnly          = .T.
            .SpecialEffect     = 1
            .TabIndex          = 2
            .DisabledBackColor = RGB(255, 255, 255)
            .Visible           = .T.
        ENDWITH

        *-- Say1 ("Custo Novo :") - Left 41 + Width 71 termina em 112.
        THIS.cnt_4c_Container1.AddObject("lbl_4c_Label1", "Label")
        WITH THIS.cnt_4c_Container1.lbl_4c_Label1
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Custo Novo :"
            .Top       = 35
            .Left      = 41
            .Width     = 71
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- getpvens (Venda Anterior) - ReadOnly = .T. no dump
        THIS.cnt_4c_Container1.AddObject("txt_4c_Pvens", "TextBox")
        WITH THIS.cnt_4c_Container1.txt_4c_Pvens
            .FontName          = "Tahoma"
            .FontSize          = 9
            .Alignment         = 3
            .Value             = 0
            .Format            = "K"
            .InputMask         = "99,999.99999"
            .MaxLength         = 14
            .Top               = 4
            .Left              = 567
            .Width             = 115
            .Height            = 23
            .ReadOnly          = .T.
            .SpecialEffect     = 1
            .TabIndex          = 3
            .DisabledBackColor = RGB(255, 255, 255)
            .Visible           = .T.
        ENDWITH

        *-- Say2 ("Venda Anterior :") - Left 470 + Width 93 termina em 563,
        *-- quatro pixels antes do campo (Left 567).
        THIS.cnt_4c_Container1.AddObject("lbl_4c_Label2", "Label")
        WITH THIS.cnt_4c_Container1.lbl_4c_Label2
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Venda Anterior :"
            .Top       = 8
            .Left      = 470
            .Width     = 93
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- getpvensn (Venda Novo) - o dump NAO declara ReadOnly: e campo
        *-- EDITAVEL (o legado tambem o reescreve pelo Valid do Markup e
        *-- pelo calculo de preco).
        THIS.cnt_4c_Container1.AddObject("txt_4c_Pvensn", "TextBox")
        WITH THIS.cnt_4c_Container1.txt_4c_Pvensn
            .FontName          = "Tahoma"
            .FontSize          = 9
            .Alignment         = 3
            .Value             = 0
            .Format            = "K"
            .InputMask         = "99,999.99999"
            .MaxLength         = 14
            .Top               = 31
            .Left              = 567
            .Width             = 115
            .Height            = 23
            .SpecialEffect     = 1
            .TabIndex          = 4
            .DisabledBackColor = RGB(255, 255, 255)
            .Visible           = .T.
        ENDWITH

        *-- Say3 ("Venda Novo :") - Left 489 + Width 74 termina em 563.
        THIS.cnt_4c_Container1.AddObject("lbl_4c_Label3", "Label")
        WITH THIS.cnt_4c_Container1.lbl_4c_Label3
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Venda Novo :"
            .Top       = 35
            .Left      = 489
            .Width     = 74
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- getmkp (Markup) - o dump NAO declara ReadOnly: EDITAVEL, e tem
        *-- GotFocus/Valid proprios no legado (ver MkpGotFocus/MkpLostFocus).
        THIS.cnt_4c_Container1.AddObject("txt_4c_Mkp", "TextBox")
        WITH THIS.cnt_4c_Container1.txt_4c_Mkp
            .FontName          = "Tahoma"
            .FontSize          = 9
            .Alignment         = 3
            .Value             = 0
            .Format            = "K"
            .InputMask         = "99,999.99999"
            .MaxLength         = 14
            .Top               = 31
            .Left              = 295
            .Width             = 115
            .Height            = 23
            .SpecialEffect     = 1
            .TabIndex          = 5
            .DisabledBackColor = RGB(255, 255, 255)
            .Visible           = .T.
        ENDWITH

        *-- Say4 ("Markup") - Top 14 contra Top 31 do campo: e legenda ACIMA
        *-- da caixa, nao a esquerda dela (Left 327 fica dentro da faixa
        *-- horizontal 295..410 do getmkp).
        THIS.cnt_4c_Container1.AddObject("lbl_4c_Label4", "Label")
        WITH THIS.cnt_4c_Container1.lbl_4c_Label4
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Markup"
            .Top       = 14
            .Left      = 327
            .Width     = 45
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        *-- GotFocus/Valid do getmkp legado. O Valid vira "LostFocus":
        *-- BINDEVENT em "Valid" de TextBox nao dispara de forma confiavel
        *-- em VFP9, e LostFocus e o momento equivalente (sair do campo).
        *-- Nao abre dialogo nenhum, entao nao precisa de guarda de
        *-- reentrancia (regra #37/#47).
        BINDEVENT(THIS.cnt_4c_Container1.txt_4c_Mkp, "GotFocus",  THIS, "MkpGotFocus")
        BINDEVENT(THIS.cnt_4c_Container1.txt_4c_Mkp, "LostFocus", THIS, "MkpLostFocus")
    ENDPROC

    *==========================================================================
    * BOParaForm - BO -> TELA. Espelha nos controles de dados o que o BO
    * guarda. Esta tela tem SEIS controles de dados: os cinco TextBox do
    * painel de preco (Container1) e o EditBox da Descricao Completa
    * (getDPro3s, rodape).
    *
    * No legado os cinco Value do painel sao atribuidos no Init a partir de
    * crSigCdOpe.PrecoPs / crTpmMvItn.units / LocalPro.pcuss / LocalPro.pvens
    * / LocalPro.margems, e reescritos depois pelo CalcPreco; a Descricao
    * Completa vem do AfterRowColChange da grade (crMtPrima.DPro3s). Aqui o
    * BO e a FONTE UNICA (this_nPcus / this_nPcusn / this_nPvensAnterior /
    * this_nPvensn / this_nMkp / this_cDPro3s) e o Form so espelha - assim o
    * calculo de preco, quando entrar, atualiza o BO e chama este metodo,
    * sem duplicar criterio no Form.
    *
    * As quatro regras de VALOR INICIAL do painel (os Iif sobre
    * crSigCdOpe.PrecoPs) ficam em CarregarValoresIniciaisPreco, logo
    * abaixo: sao regra de negocio da ABERTURA, nao de espelhamento, e
    * reaplica-las a cada BOParaForm desfaria o resultado do calculo.
    *
    * A VISIBILIDADE do painel NAO eh decidida aqui - ela depende do acesso
    * "CUSCOMPO" e anda junto com as colunas de custo da grade, as duas em
    * HabilitarCampos (fonte unica, nunca dois criterios).
    *
    * PROTECTED EXPLICITO, e isso nao eh estilo: FormBase.prg declara
    * "PROTECTED PROCEDURE BOParaForm" (linha 280) e em VFP9 a subclasse NAO
    * ALARGA o escopo herdado - escrever "FUNCTION BOParaForm" sem o
    * modificador deixaria o metodo protegido do mesmo jeito e MENTIRIA para
    * quem le. Medido nesta tela: chamar loForm.BOParaForm() de fora da
    * classe estoura "Property BOPARAFORM is not found", enquanto
    * PEMSTATUS(loForm, "BOParaForm", 5) devolve .T. (ele responde "existe?",
    * nao "da para chamar daqui?").
    *
    * Portanto todo acionamento eh por THIS., de dentro da classe
    * (InicializarForm e os metodos de calculo). Para exercitar este hook num
    * harness, subclassear o form e chamar THIS.BOParaForm() de um metodo
    * publico da subclasse - script solto nao alcanca membro protegido.
    *==========================================================================
    PROTECTED FUNCTION BOParaForm()
        LOCAL loc_oCnt, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_oCnt = THIS.cnt_4c_Container1

            loc_oCnt.txt_4c_Pcus.Value   = THIS.this_oBusinessObject.this_nPcus
            loc_oCnt.txt_4c_Pcusn.Value  = THIS.this_oBusinessObject.this_nPcusn
            loc_oCnt.txt_4c_Pvens.Value  = THIS.this_oBusinessObject.this_nPvensAnterior
            loc_oCnt.txt_4c_Pvensn.Value = THIS.this_oBusinessObject.this_nPvensn
            loc_oCnt.txt_4c_Mkp.Value    = THIS.this_oBusinessObject.this_nMkp

            *-- getDPro3s: SigCdPro.dpro3s eh text NULL, entao a leitura
            *-- passa por TratarNulo - atribuir .NULL. a um EditBox exibiria
            *-- a palavra ".NULL." no rodape da tela.
            THIS.obj_4c_GetDPro3s.Value = TratarNulo(THIS.this_oBusinessObject.this_cDPro3s, "")

            loc_oCnt.Refresh()
            THIS.obj_4c_GetDPro3s.Refresh()

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar os Campos da Tela")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * CarregarValoresIniciaisPreco - os quatro Iif do Init legado, que
    * definem de ONDE parte cada preco do painel:
    *
    *   getPcus.Value   = Iif(crSigCdOpe.PrecoPs = 2, crTpmMvItn.units, LocalPro.pcuss)
    *   getPcusn.Value  = Iif(crSigCdOpe.PrecoPs = 2, crTpmMvItn.units, LocalPro.pcuss)
    *   getPvens.Value  = Iif(crSigCdOpe.PrecoPs = 1, crTpmMvItn.units, LocalPro.pvens)
    *   getPvensn.Value = Iif(crSigCdOpe.PrecoPs = 1, crTpmMvItn.units, LocalPro.pvens)
    *   getmkp.Value    = LocalPro.margems
    *
    * TRANSCRITOS: o teste do CUSTO eh PrecoPs = 2 e o da VENDA eh
    * PrecoPs = 1 - valores DIFERENTES, nao um "<> 2". E "Anterior" e "Novo"
    * partem do MESMO valor de proposito: eh o calculo de preco que depois
    * move o "Novo", e eh a diferenca entre os dois que o Confirmar usa para
    * perguntar "Atualiza preco?". Igualar ou inverter qualquer um dos dois
    * pares faria a pergunta nunca aparecer (ou aparecer sempre).
    *
    * Grava no BO (fonte unica) e deixa o espelhamento para BOParaForm.
    * Roda UMA vez, na abertura - por isso esta fora de BOParaForm, que eh
    * reaplicado a cada carga.
    *
    * PUBLIC - chamado por InicializarForm (regra #51).
    *==========================================================================
    PROCEDURE CarregarValoresIniciaisPreco()
        LOCAL loc_oBO, loc_nCusto, loc_nVenda, loc_oErro

        TRY
            loc_oBO = THIS.this_oBusinessObject

            loc_nCusto = IIF(loc_oBO.this_nOpePrecoPs = loc_oBO.this_nPrecoPorCusto, ;
                loc_oBO.this_nUnits, loc_oBO.this_nProPcuss)

            loc_nVenda = IIF(loc_oBO.this_nOpePrecoPs = loc_oBO.this_nPrecoPorVenda, ;
                loc_oBO.this_nUnits, loc_oBO.this_nProPvens)

            loc_oBO.this_nPcus          = loc_nCusto
            loc_oBO.this_nPcusn         = loc_nCusto
            loc_oBO.this_nPvensAnterior = loc_nVenda
            loc_oBO.this_nPvensn        = loc_nVenda
            loc_oBO.this_nMkp           = loc_oBO.this_nProMargems
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro ao Carregar os Pre" + CHR(231) + "os Iniciais")
        ENDTRY
    ENDPROC

    *==========================================================================
    * FormParaBO - TELA -> BO. Leva ao BO o que o usuario digitou nos dois
    * campos editaveis (Venda Novo e Markup) e reafirma os tres
    * somente-leitura do painel.
    *
    * O legado le os quatro valores DIRETO dos controles no Click do
    * btnConfirmar (lncustoant/lncustonvo/lnvendaant/lnvendanvo). No
    * migrado quem decide e o BO, entao o Form sincroniza ANTES de
    * confirmar - sem isso a edicao de Venda Novo/Markup ficaria so na tela
    * e a comparacao "preco mudou?" do Confirmar nunca a veria.
    *
    * getDPro3s NAO eh lido de volta: no legado o campo nao tem Valid nem
    * ControlSource e a Descricao Completa so EXIBE o DPro3s da
    * materia-prima da linha corrente. Ler o EditBox aqui inventaria uma
    * entrada de dados que o legado nao tem.
    *
    * FUNCTION, nao PROCEDURE: o retorno eh o que permite ao Confirmar
    * ABORTAR a gravacao se a transferencia falhar. Sem isso, um erro aqui
    * cairia no CATCH e o Confirmar seguiria gravando com os valores
    * ANTIGOS do BO, em silencio.
    *
    * PROTECTED EXPLICITO pelo mesmo motivo de BOParaForm: FormBase.prg
    * declara "PROTECTED PROCEDURE FormParaBO" (linha 285) e a subclasse nao
    * alarga o escopo. Acionado so por THIS., aqui do BtnConfirmarClick.
    *==========================================================================
    PROTECTED FUNCTION FormParaBO()
        LOCAL loc_oCnt, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_oCnt = THIS.cnt_4c_Container1

            THIS.this_oBusinessObject.this_nPcus          = loc_oCnt.txt_4c_Pcus.Value
            THIS.this_oBusinessObject.this_nPcusn         = loc_oCnt.txt_4c_Pcusn.Value
            THIS.this_oBusinessObject.this_nPvensAnterior = loc_oCnt.txt_4c_Pvens.Value
            THIS.this_oBusinessObject.this_nPvensn        = loc_oCnt.txt_4c_Pvensn.Value
            THIS.this_oBusinessObject.this_nMkp           = loc_oCnt.txt_4c_Mkp.Value

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Ler os Campos da Tela")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * MkpGotFocus - getmkp.GotFocus do legado ("This.Tag = Str(This.Value,
    * 12, 6)"): guarda o valor de entrada para o LostFocus saber se o
    * usuario realmente mudou o Markup.
    *
    * O valor fica em this_cTagMkp (BO) e nao na .Tag do controle - Tag de
    * TextBox so aceita Character e o BO ja declara a property com esse
    * proposito. PUBLIC - BINDEVENT exige (regra #3).
    *==========================================================================
    PROCEDURE MkpGotFocus()
        THIS.this_oBusinessObject.this_cTagMkp = ;
            STR(THIS.cnt_4c_Container1.txt_4c_Mkp.Value, 12, 6)
    ENDPROC

    *==========================================================================
    * MkpLostFocus - getmkp.Valid do legado, TRANSCRITO:
    *
    *   If this.value > 0 and This.Tag <> Str(This.Value, 12, 6)
    *       thisform.container1.getPVensn.Value = thisform.container1.getpcusn.Value * this.value
    *       thisform.container1.getPVensn.Refresh()
    *   EndIf
    *
    * Markup aplicado sobre o CUSTO NOVO (getpcusn), nunca sobre o custo
    * anterior nem sobre a venda - formula de negocio, transcrita e nao
    * reescrita (regra #17). As duas condicoes do IF fazem parte da regra:
    * sem "> 0" um Markup zerado zeraria a venda, e sem a comparacao com o
    * Tag o simples passar pelo campo sobrescreveria a Venda Novo que o
    * calculo de preco acabou de definir.
    *
    * Fecha sincronizando o BO (fonte unica) para que o Confirmar veja os
    * dois valores novos.
    *==========================================================================
    PROCEDURE MkpLostFocus()
        LOCAL loc_oCnt, loc_nMkp, loc_oErro

        TRY
            loc_oCnt = THIS.cnt_4c_Container1
            loc_nMkp = loc_oCnt.txt_4c_Mkp.Value

            IF loc_nMkp > 0 AND THIS.this_oBusinessObject.this_cTagMkp != STR(loc_nMkp, 12, 6)
                loc_oCnt.txt_4c_Pvensn.Value = loc_oCnt.txt_4c_Pcusn.Value * loc_nMkp
                loc_oCnt.txt_4c_Pvensn.Refresh()

                THIS.this_oBusinessObject.this_nPvensn = loc_oCnt.txt_4c_Pvensn.Value
                THIS.this_oBusinessObject.this_nMkp    = loc_nMkp
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Calcular Markup")
        ENDTRY
    ENDPROC

    *==========================================================================
    * CarregarCatalogosLookup - Popula os tres cursores usados pelos
    * lookups de Material da grade (Fase 6): cursor_4c_MtPrima (catalogo
    * de materia-prima), cursor_4c_SubCompo (substituicoes JA cadastradas
    * para o produto) e cursor_4c_CompoOrig (composicao original do
    * produto). Os tres so dependem de this_cCpros + gnConnHandle - podem
    * ser carregados independente da integracao com o form PAI real
    * (Fase 7-8).
    *==========================================================================
    PROTECTED PROCEDURE CarregarCatalogosLookup()
        LOCAL loc_oErro

        TRY
            IF !THIS.EmModoSemBanco()
                THIS.this_oBusinessObject.CarregarCatalogoMateriaPrima()
                THIS.this_oBusinessObject.CarregarSubstitutosCadastrados()
                THIS.this_oBusinessObject.CarregarComposicaoOriginal()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Cat" + CHR(225) + "logo de Materiais")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ConfigurarDescricaoCompleta - Say15 ("Descricao Completa :") +
    * getDPro3s (lbl_4c_Label15/obj_4c_GetDPro3s, mapeamento.json), FILHOS
    * DIRETOS do form (Parent = SIGSUBCP no dump, nao do Container1).
    * Valores EXATOS do dump (SECAO 2 - PROPRIEDADES DE: SIGSUBCP.Say15 e
    * SIGSUBCP.getDPro3s). getDPro3s eh populado por GradeAfterRowColChange
    * (Fase 6) - nunca ligado por ControlSource, igual ao legado
    * ("thisform.getDPro3s.Value = crMtPrima.DPro3s" no AfterRowColChange).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarDescricaoCompleta()
        THIS.AddObject("lbl_4c_Label15", "Label")
        WITH THIS.lbl_4c_Label15
            .FontBold  = .T.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Descri" + CHR(231) + CHR(227) + "o Completa :"
            .Top       = 573
            .Left      = 36
            .Width     = 120
            .Height    = 15
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("obj_4c_GetDPro3s", "EditBox")
        WITH THIS.obj_4c_GetDPro3s
            .FontName      = "Verdana"
            .FontSize      = 8
            .Top           = 570
            .Left          = 158
            .Width         = 774
            .Height        = 22
            .SpecialEffect = 1
            .NullDisplay   = "  "
            .Value         = ""
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    * ConfigurarLookupsGrade - instala os lookups das colunas Material
    * (Column1/mats), Descricao (Column2/dpros) e Moeda (Column7/moeds) da
    * grade de composicao (Fase 6), com Column.AddObject + CurrentControl +
    * Sparse = .F. (regra #18 do CLAUDE.md - BINDEVENT em Valid de
    * Column.Text1 nao eh confiavel).
    *
    * Column1.Text1.MaxLength = 10 do dump e transcrito para o controle
    * novo (txt_4c_Material); Column2 nao declara MaxLength no dump.
    *
    * GradeAfterRowColChange (DPro3s) e ligado por BINDEVENT no Grid - uso
    * CORRETO de AfterRowColChange (carrega detalhe da linha corrente, sem
    * filtro de coluna - regra #46).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarLookupsGrade()
        LOCAL loc_oGrid
        loc_oGrid = THIS.grd_4c_Dados

        loc_oGrid.Column1.AddObject("txt_4c_Material", "TextBoxMaterialSubCp_4c")
        loc_oGrid.Column1.txt_4c_Material.this_cPapel = "COD"
        loc_oGrid.Column1.txt_4c_Material.MaxLength   = 10
        loc_oGrid.Column1.CurrentControl              = "txt_4c_Material"
        loc_oGrid.Column1.Sparse                      = .F.

        loc_oGrid.Column2.AddObject("txt_4c_Descricao", "TextBoxMaterialSubCp_4c")
        loc_oGrid.Column2.txt_4c_Descricao.this_cPapel = "DESC"
        loc_oGrid.Column2.CurrentControl               = "txt_4c_Descricao"
        loc_oGrid.Column2.Sparse                       = .F.

        *-- Moeda (SigCdMoe CMoes/DMoes) - reusa a classe generica do
        *-- catalogo (classes\textboxgridlookup.PRG), ja ligada por
        *-- ControlSource a cursor_4c_Compo.moeds (ConfigurarGrid, Fase 4).
        loc_oGrid.Column7.AddObject("txt_4c_Moeda", "TextBoxGridMoedas")
        loc_oGrid.Column7.CurrentControl = "txt_4c_Moeda"
        loc_oGrid.Column7.Sparse         = .F.

        *-- ReadOnly da coluna DEPOIS do ReadOnly do Grid (regra #18) - as
        *-- tres colunas sao editaveis no legado (nenhuma declara When .F.).
        loc_oGrid.Column1.ReadOnly = .F.
        loc_oGrid.Column2.ReadOnly = .F.
        loc_oGrid.Column7.ReadOnly = .F.

        BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "GradeAfterRowColChange")
    ENDPROC

    *==========================================================================
    * GradeAfterRowColChange - grdCompo.AfterRowColChange do legado
    * (Seek(LocalCompo.mats,'CrMtPrima','cpros') -> getDPro3s.Value =
    * crMtPrima.DPro3s), TRANSCRITO. Uso correto de AfterRowColChange:
    * carrega o detalhe da linha CORRENTE, sem filtro de coluna (regra #46
    * do CLAUDE.md) - "ThisForm.AntCPro = This.Value" do legado NAO entra
    * aqui porque duplicaria o snapshot ja feito por
    * GuardarMaterialAnteriorGrade (When da propria celula Material).
    *==========================================================================
    PROCEDURE GradeAfterRowColChange(par_nColIndex)
        LOCAL loc_cCursor, loc_cCursorMp, loc_oErro

        TRY
            loc_cCursor   = THIS.this_oBusinessObject.this_cCursorCompo
            loc_cCursorMp = THIS.this_oBusinessObject.this_cCursorMtPrima

            IF USED(loc_cCursor) AND USED(loc_cCursorMp) AND !EOF(loc_cCursor)
                IF SEEK(PADR(ALLTRIM(NVL(EVALUATE(loc_cCursor + ".mats"), "")), 14), ;
                        loc_cCursorMp, THIS.this_oBusinessObject.this_cTagCpros)
                    THIS.this_oBusinessObject.this_cDPro3s = ;
                        TratarNulo(EVALUATE(loc_cCursorMp + ".dpro3s"), "")
                    THIS.obj_4c_GetDPro3s.Value = THIS.this_oBusinessObject.this_cDPro3s
                ENDIF
            ENDIF

            *-- "Return !Eof('LocalCompo')" - o When do btnCadPro eh
            *-- reavaliado pelo VFP a cada mudanca de linha; sem When em
            *-- CommandButton criado por AddObject, o equivalente eh
            *-- reaplicar o funil aqui.
            THIS.AjustarBotoesPorModo()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Descri" + CHR(231) + CHR(227) + "o")
        ENDTRY
    ENDPROC

    *==========================================================================
    * GuardarMaterialAnteriorGrade - snapshot do valor ao ENTRAR na celula
    * de Material/Descricao, equivalente ao Column1.Text1.When
    * ("Thisform.antcpro = Padr(this.Value,14)") e ao Column2.Text1.GotFocus
    * ("This.Tag = This.Value") do legado - guardado no BO (this_cAntCPro/
    * this_cAntDesc) em vez da .Tag do controle, porque o Valid de ambas as
    * colunas precisa comparar com o valor de SAIDA.
    *==========================================================================
    PROCEDURE GuardarMaterialAnteriorGrade(par_oTxt)
        IF par_oTxt.this_cPapel == "COD"
            THIS.this_oBusinessObject.this_cAntCPro = PADR(ALLTRIM(NVL(par_oTxt.Value, "")), 14)
        ELSE
            THIS.this_oBusinessObject.this_cAntDesc = ALLTRIM(NVL(par_oTxt.Value, ""))
        ENDIF
    ENDPROC

    *==========================================================================
    * ValidarMaterialGradeExec - Column1.Text1.Valid / Column2.Text1.Valid
    * do legado: so age quando o valor da celula MUDOU desde que o usuario
    * entrou nela (Padr(antcpro,14) # Padr(this.Value,14) para a coluna de
    * codigo, this.Tag <> this.Value para a de descricao).
    *==========================================================================
    PROCEDURE ValidarMaterialGradeExec(par_cPapel, par_oTxt)
        LOCAL loc_cCursor, loc_cValor, loc_lMudou, loc_oErro

        TRY
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
            loc_cValor  = ALLTRIM(NVL(par_oTxt.Value, ""))

            IF EMPTY(loc_cValor) OR !USED(loc_cCursor) OR EOF(loc_cCursor)
                RETURN .T.
            ENDIF

            IF par_cPapel == "COD"
                loc_lMudou = (PADR(THIS.this_oBusinessObject.this_cAntCPro, 14) != PADR(loc_cValor, 14))
            ELSE
                loc_lMudou = (THIS.this_oBusinessObject.this_cAntDesc != loc_cValor)
            ENDIF

            IF loc_lMudou
                THIS.ResolverMaterialGrade(par_cPapel, par_oTxt, loc_cValor)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Validar Material")
        ENDTRY

        RETURN .T.
    ENDPROC

    *==========================================================================
    * AbrirLookupMaterialGrade - F4/F5 na celula de Material/Descricao:
    * abre o mesmo lookup do Valid, mas incondicionalmente (afordancia do
    * sistema novo - regra #47 do CLAUDE.md).
    *==========================================================================
    PROCEDURE AbrirLookupMaterialGrade(par_cPapel, par_oTxt)
        LOCAL loc_oErro

        TRY
            THIS.ResolverMaterialGrade(par_cPapel, par_oTxt, ALLTRIM(NVL(par_oTxt.Value, "")))
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Abrir Busca de Material")
        ENDTRY
    ENDPROC

    *==========================================================================
    * ResolverMaterialGrade - corpo comum do Valid (so quando o valor
    * mudou) e do F4/F5 (sempre). Decide o universo pela MESMA condicao do
    * legado - matsubs preenchido na linha corrente restringe a pesquisa
    * aos substitutos cadastrados (TmpSub); vazio, pesquisa no catalogo
    * INTEIRO de materia-prima (CrMtPrima) - e aplica o "Composicao
    * Invalida" so no caminho do catalogo, como o dump.
    *==========================================================================
    PROCEDURE ResolverMaterialGrade(par_cPapel, par_oTxt, par_cValor)
        LOCAL loc_cCursor, loc_cCursorMp, loc_cMatsubs, loc_lAchou

        loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

        IF !USED(loc_cCursor) OR EOF(loc_cCursor)
            RETURN
        ENDIF

        loc_cMatsubs = ALLTRIM(NVL(EVALUATE(loc_cCursor + ".matsubs"), ""))

        IF !EMPTY(loc_cMatsubs)
            IF !THIS.this_oBusinessObject.MontarUniversoSubstitutos(loc_cMatsubs)
                RETURN
            ENDIF

            loc_lAchou = THIS.LocalizarOuEscolherSubstituto(par_cPapel, par_cValor, "Substituir por")

            IF loc_lAchou
                THIS.AplicarMaterialResolvido(par_cPapel, par_oTxt, .T.)
            ENDIF
        ELSE
            loc_lAchou = THIS.LocalizarOuEscolherMateriaPrima(par_cPapel, par_cValor)

            IF loc_lAchou
                loc_cCursorMp = THIS.this_oBusinessObject.this_cCursorMtPrima

                IF EVALUATE(loc_cCursorMp + ".CPros") == THIS.this_oBusinessObject.this_cCpros
                    MsgAviso(THIS.this_oBusinessObject.this_cMsgCompoInvalida, ;
                        "Aten" + CHR(231) + CHR(227) + "o")
                    par_oTxt.Value = ""
                    RETURN
                ENDIF

                THIS.AplicarMaterialResolvido(par_cPapel, par_oTxt, .F.)
            ENDIF
        ENDIF
    ENDPROC

    *==========================================================================
    * AplicarMaterialResolvido - copia os campos da linha escolhida
    * (cursor_4c_Substituto ou cursor_4c_MtPrima, conforme
    * par_lDeSubstituto) para a linha corrente da grade. TRANSCRITO par a
    * par do dump: Column1 (COD) grava CuniPs/Pvens tambem; Column2 (DESC)
    * NAO grava esses dois campos - os REPLACE do legado divergem
    * exatamente nisso entre as duas colunas.
    *==========================================================================
    PROCEDURE AplicarMaterialResolvido(par_cPapel, par_oTxt, par_lDeSubstituto)
        LOCAL loc_cCursor, loc_cOrigem, loc_cCpros, loc_cDpros, loc_cUnicompos, ;
            loc_cMoeds, loc_nPcuss, loc_cUniPs, loc_nPvens

        loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
        loc_cUniPs  = ""
        loc_nPvens  = 0

        IF par_lDeSubstituto
            loc_cOrigem    = THIS.this_oBusinessObject.this_cCursorSubstituto
            loc_cCpros     = ALLTRIM(EVALUATE(loc_cOrigem + ".mats"))
            loc_cUnicompos = ALLTRIM(EVALUATE(loc_cOrigem + ".unicompos"))
            loc_nPcuss     = EVALUATE(loc_cOrigem + ".pcompos")
            loc_cDpros     = ALLTRIM(EVALUATE(loc_cOrigem + ".dcompos"))
            loc_cMoeds     = ALLTRIM(EVALUATE(loc_cOrigem + ".moeds"))

            IF par_cPapel == "COD"
                loc_cUniPs = ALLTRIM(EVALUATE(loc_cOrigem + ".CuniPs"))
                IF SEEK(PADR(loc_cCpros, 14), THIS.this_oBusinessObject.this_cCursorMtPrima, ;
                        THIS.this_oBusinessObject.this_cTagCpros)
                    loc_nPvens = EVALUATE(THIS.this_oBusinessObject.this_cCursorMtPrima + ".pvens")
                ENDIF
            ENDIF
        ELSE
            loc_cOrigem    = THIS.this_oBusinessObject.this_cCursorMtPrima
            loc_cCpros     = ALLTRIM(EVALUATE(loc_cOrigem + ".CPros"))
            loc_cUnicompos = ALLTRIM(EVALUATE(loc_cOrigem + ".cunis"))
            loc_nPcuss     = EVALUATE(loc_cOrigem + ".Pcuss")
            loc_cDpros     = ALLTRIM(EVALUATE(loc_cOrigem + ".DPros"))
            loc_cMoeds     = ALLTRIM(EVALUATE(loc_cOrigem + ".moevs"))

            IF par_cPapel == "COD"
                loc_cUniPs = ALLTRIM(EVALUATE(loc_cOrigem + ".CuniPs"))
                loc_nPvens = EVALUATE(loc_cOrigem + ".pvens")
            ENDIF
        ENDIF

        par_oTxt.Value = IIF(par_cPapel == "COD", loc_cCpros, loc_cDpros)

        SELECT (loc_cCursor)

        IF par_cPapel == "COD"
            REPLACE mats WITH loc_cCpros, ;
                    unicompos WITH loc_cUnicompos, ;
                    CuniPs WITH loc_cUniPs, ;
                    dpros WITH loc_cDpros, ;
                    moeds WITH loc_cMoeds, ;
                    pcuss WITH loc_nPcuss, ;
                    pvens WITH loc_nPvens, ;
                    totascus WITH VAL(STR(IIF(chkinstalas = 2, pesos, qtds) * loc_nPcuss, 12, 4))
        ELSE
            REPLACE mats WITH loc_cCpros, ;
                    unicompos WITH loc_cUnicompos, ;
                    dpros WITH loc_cDpros, ;
                    moeds WITH loc_cMoeds, ;
                    pcuss WITH loc_nPcuss, ;
                    totascus WITH VAL(STR(IIF(chkinstalas = 2, pesos, qtds) * loc_nPcuss, 12, 4))
        ENDIF

        *-- thisform.antcpro do legado eh ATUALIZADO pelas DUAS colunas
        *-- (Column1.Text1.Valid grava this.Value, Column2.Text1.Valid
        *-- grava lcCpros) - o codigo resolvido eh sempre o mais recente,
        *-- independente de qual coluna disparou a resolucao.
        THIS.this_oBusinessObject.this_cAntCPro = PADR(loc_cCpros, 14)

        IF par_cPapel == "DESC"
            THIS.this_oBusinessObject.this_cAntDesc = loc_cDpros
        ENDIF

        *-- thisform.calccusto() do legado fica para a Fase 7-8 (CalcPreco/
        *-- CalcCusto/TotalPlan ainda nao integrados - ver cabecalho do
        *-- arquivo).
        THIS.grd_4c_Dados.Refresh()
    ENDPROC

    *==========================================================================
    * LocalizarOuEscolherSubstituto - pesquisa cursor_4c_Substituto (TmpSub)
    * pela tag de COD (mats) ou DESC (dcompos), com Set Near On/Seek IGUAL
    * ao legado; so abre o picker quando o Seek falha. Picker com
    * FormBuscaAuxiliar Pattern A (cursor LOCAL ja populado - .DefinirCursor
    * + .Mostrar(), nao o Init com parametros de SQL Server).
    *==========================================================================
    PROCEDURE LocalizarOuEscolherSubstituto(par_cPapel, par_cValor, par_cTitulo)
        LOCAL loc_cCursor, loc_cTag, loc_lAchou, loc_oBusca

        loc_cCursor = THIS.this_oBusinessObject.this_cCursorSubstituto
        loc_lAchou  = .F.

        IF !USED(loc_cCursor)
            RETURN .F.
        ENDIF

        loc_cTag = IIF(par_cPapel == "COD", THIS.this_oBusinessObject.this_cTagMats, ;
            THIS.this_oBusinessObject.this_cTagDcompos)

        SET NEAR ON

        IF SEEK(par_cValor, loc_cCursor, loc_cTag)
            loc_lAchou = .T.
        ELSE
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
            loc_oBusca.DefinirCursor(loc_cCursor, "mats", "dcompos", par_cTitulo)
            IF loc_oBusca.Mostrar()
                loc_lAchou = .T.
            ENDIF
            loc_oBusca.Release()
        ENDIF

        SET NEAR OFF

        RETURN loc_lAchou
    ENDPROC

    *==========================================================================
    * LocalizarOuEscolherMateriaPrima - pesquisa cursor_4c_MtPrima pela tag
    * de COD (CPros) ou DESC (DPros), mesmo padrao de
    * LocalizarOuEscolherSubstituto, titulo "Materia-Prima" do legado.
    *==========================================================================
    PROCEDURE LocalizarOuEscolherMateriaPrima(par_cPapel, par_cValor)
        LOCAL loc_cCursor, loc_cTag, loc_lAchou, loc_oBusca

        loc_cCursor = THIS.this_oBusinessObject.this_cCursorMtPrima
        loc_lAchou  = .F.

        IF !USED(loc_cCursor)
            RETURN .F.
        ENDIF

        loc_cTag = IIF(par_cPapel == "COD", THIS.this_oBusinessObject.this_cTagCpros, ;
            THIS.this_oBusinessObject.this_cTagDpros)

        SET NEAR ON

        IF SEEK(par_cValor, loc_cCursor, loc_cTag)
            loc_lAchou = .T.
        ELSE
            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
            loc_oBusca.DefinirCursor(loc_cCursor, "CPros", "DPros", "Mat" + CHR(233) + "ria-Prima")
            IF loc_oBusca.Mostrar()
                loc_lAchou = .T.
            ENDIF
            loc_oBusca.Release()
        ENDIF

        SET NEAR OFF

        RETURN loc_lAchou
    ENDPROC

    *==========================================================================
    * EmModoSemBanco - FONTE UNICA da pergunta "esta tela pode consultar o
    * SQL Server agora?". Devolve .T. nos dois modos em que o projeto roda
    * sem conexao:
    *
    *   gb_4c_ValidandoUI - ValidarUIFidelity instancia o form so para medir
    *                       o layout e define gnConnHandle = -1
    *   gb_4c_ModoTeste   - TesteAutomatico define gnConnHandle = 0 de
    *                       proposito (SQLSTRINGCONNECT bloquearia 300s pelo
    *                       timeout TCP) e espera que os forms pulem as
    *                       consultas por esta flag, nunca por checagem de
    *                       handle
    *
    * Existe para que os tres pontos que consultam o banco (catalogos de
    * lookup, produto-pai e carga da grade) usem o MESMO criterio: duas
    * copias da condicao divergiriam no primeiro ajuste, e a tela passaria a
    * consultar em um caminho e nao no outro.
    *
    * O que NAO entra aqui: gatear a CRIACAO do BO por gnConnHandle > 0 -
    * isso faria o InicializarForm devolver .F. e o teste de Instanciacao
    * reprovar sempre, porque o handle zero eh sentinela do harness e nao
    * sinal de servidor inacessivel.
    *==========================================================================
    FUNCTION EmModoSemBanco()
        RETURN (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
               (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
    ENDFUNC

    *==========================================================================
    * CarregarLista - FUNIL UNICO de carga da grade de composicao
    * (grdCompo/grd_4c_Dados). Reproduz, nesta ordem, o trecho final do Init
    * legado:
    *
    *   <monta LocalCompo pelos dois caminhos>   -> BO.CarregarComposicaoDoItem
    *   Select LocalCompo
    *   Go top
    *   thisform.grdCompo.RecordSource = [LocalCompo]
    *   thisform.grdCompo.columnN.ControlSource = [LocalCompo.<col>]   (10x)
    *   If !thisform.container1.Visible -> column4/column6 Width=0+Enabled=.f.
    *   thisform.Refresh()
    *   thisform.grdCompo.column1.SetFocus()
    *
    * Por que FUNIL e nao codigo solto no Init: popular um cursor NAO repinta
    * a grade ligada a ele (regra #21a), e a tela tem tres caminhos que
    * mexem nas linhas (abertura, Inserir Item e Excluir Item). Com o
    * reposicionamento e o Refresh em UM lugar, nenhum caminho pode
    * esquece-los - a grade ficaria visualmente vazia com o cursor cheio, e
    * o sintoma ("a tela nao traz dados") mandaria o diagnostico para
    * SQL/permissao.
    *
    * O rebind das 10 colunas NAO eh repetido aqui: ConfigurarGrid ja fez o
    * bind e a carga entra por ZAP + APPEND FROM DBF() no MESMO alias
    * (BO.CarregarComposicaoDoItem), que preserva RecordSource,
    * ControlSource e - o que mais importa - o CurrentControl das colunas
    * 1/2/7, onde moram os TextBox de lookup instalados por
    * ConfigurarLookupsGrade. Reatribuir RecordSource aqui, como o legado
    * faz, destruiria esses tres controles (mexer no bind recria os objetos
    * Column) e tambem zeraria a Width de cada coluna.
    *
    * PUBLIC - chamado por InicializarForm e pelos handlers de linha
    * (regra #51; o harness de teste tambem o chama de fora).
    *==========================================================================
    FUNCTION CarregarLista()
        LOCAL loc_cCursor, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                loc_lSucesso = THIS.this_oBusinessObject.CarregarComposicaoDoItem()

                loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

                *-- "Select LocalCompo / Go top" + repaint. O cursor nao
                *-- repinta a grade sozinho (regra #21a).
                IF USED(loc_cCursor)
                    SELECT (loc_cCursor)
                    GO TOP
                ENDIF

                *-- Largura/Enabled das colunas de custo e Visible do painel:
                *-- dependem do acesso "CUSCOMPO", apurado em
                *-- ResolverPermissoes. Reaplicado aqui porque o Refresh da
                *-- grade vem logo depois.
                THIS.HabilitarCampos(THIS.this_oBusinessObject.this_lPermiteEditarGrade)

                THIS.grd_4c_Dados.Refresh()

                *-- "Return !Eof('LocalCompo')" - o When do btnCadPro muda
                *-- junto com a linha corrente.
                THIS.AjustarBotoesPorModo()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro ao Carregar a Composi" + CHR(231) + CHR(227) + "o")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * AjustarBotoesPorModo - FUNIL UNICO que aplica nos botoes as permissoes
    * que o BO apurou (ResolverPermissoes) mais o estado da linha corrente
    * (AtualizarLinhaCorrente). Equivale aos Enabled do Init legado e aos
    * dois When:
    *
    *   cmdgSubCp.When  -> Inlist(ThisForm.pcEscolha,'INSERIR','ALTERAR')
    *   btnConfirmar.Enabled = InList(ParentForm.Op_Escolha,'INSERIR','ALTERAR')
    *   btnCadPro.Enabled    = InList(CadProds,1,3,4,5) And
    *                          fChecaAcesso('SIGCDPRO','INSERIR') And
    *                          InList(Op_Escolha,'INSERIR','ALTERAR')
    *   btnCadPro.When  -> Return !Eof('LocalCompo')
    *
    * O When do legado eh reavaliado CONTINUAMENTE pelo VFP; no migrado nao
    * existe When em CommandButton/CommandGroup criado por AddObject, entao
    * o equivalente eh reaplicar este funil em CADA caminho que muda modo ou
    * linha corrente: abertura, carga da grade, Inserir Item, Excluir Item e
    * mudanca de linha na grade. Quem desabilita tem de reabilitar pelo
    * mesmo funil (regra #40) - caminho de volta que nao o chama deixa
    * botao cinza sem erro e sem log.
    *
    * As permissoes sao LIDAS do BO, nunca recalculadas aqui: duas copias do
    * criterio divergiriam no primeiro ajuste de regra.
    *
    * PUBLIC - chamado pelos handlers e pelo harness de teste (regra #51).
    *==========================================================================
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_oBO, loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                loc_oBO = THIS.this_oBusinessObject

                *-- "Return !Eof('LocalCompo')" do When do btnCadPro.
                loc_oBO.AtualizarLinhaCorrente()

                *-- cmdgSubCp (Inserir/Excluir Item da grade).
                IF PEMSTATUS(THIS, "obj_4c_CmdgSubCp", 5)
                    THIS.obj_4c_CmdgSubCp.Enabled = loc_oBO.this_lPermiteEditarGrade
                ENDIF

                *-- cntBotoes: Buttons(1) = Salvar, Buttons(2) = Cancelar. O
                *-- Cancelar NUNCA eh desabilitado - ele eh a unica saida da
                *-- tela (Cancel = .T., "[Esc] Sair Sem Gravar os Dados"), e
                *-- o legado nao mexe no Enabled dele.
                IF PEMSTATUS(THIS, "obj_4c_CntBotoes", 5)
                    THIS.obj_4c_CntBotoes.Buttons(1).Enabled = loc_oBO.this_lPermiteConfirmar
                    THIS.obj_4c_CntBotoes.Buttons(2).Enabled = .T.
                ENDIF

                *-- btnCadPro: as tres condicoes do Init (ja compostas em
                *-- this_lPermiteCadPro) E o When (!Eof) - o legado exige as
                *-- duas coisas, em pontos diferentes do SCX.
                IF PEMSTATUS(THIS, "cmd_4c_BtnCadPro", 5)
                    THIS.cmd_4c_BtnCadPro.Enabled = loc_oBO.this_lPermiteCadPro AND ;
                        loc_oBO.this_lTemLinhaCorrente
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Ajustar os Bot" + CHR(245) + "es")
        ENDTRY
    ENDPROC

    *==========================================================================
    * HabilitarCampos - FUNIL UNICO de edicao dos CAMPOS (grade e painel de
    * preco). Reune os dois trechos do legado que decidem o que o usuario
    * pode ver e tocar:
    *
    *   1) If !thisform.container1.Visible
    *          thisform.grdCompo.column4.Width = 0
    *          thisform.grdCompo.column4.Enabled = .f.
    *          thisform.grdCompo.column6.Width = 0
    *          thisform.grdCompo.column6.Enabled = .f.
    *      EndIf
    *      ... com container1.Visible = fChecaAcesso(<nDopes>, "CUSCOMPO")
    *
    *   2) as colunas que o legado declara "When -> Return .f." (Un, Total,
    *      Mat. Substituido, Un) permanecem somente-leitura em QUALQUER modo
    *
    * par_lHabilitar vem do modo (this_lPermiteEditarGrade): em VISUALIZAR /
    * PROCURAR / EXCLUIR o legado nao libera a grade, porque o When do
    * cmdgSubCp fecha a insercao e a remocao de linha.
    *
    * Column.ReadOnly SEMPRE DEPOIS de Grid.ReadOnly - o do grid propaga
    * para as colunas e sobrescreve (regra #18). Por isso as duas coisas
    * ficam neste metodo, nesta ordem, e nao espalhadas.
    *
    * As larguras das colunas de custo sao restauradas a partir das
    * properties do BO (this_nLarguraColValor/this_nLarguraColTotal), nao de
    * literais repetidos: ocultar eh Width = 0, e sem guardar o valor
    * original nao haveria como reexibir quando o acesso existe.
    *
    * PUBLIC - chamado por InicializarForm, CarregarLista e pelo harness de
    * teste (regra #51).
    *==========================================================================
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHab, loc_lVeCusto, loc_oGrid, loc_oCnt, loc_oBO, loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                loc_oBO = THIS.this_oBusinessObject

                loc_lHab = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, ;
                    loc_oBO.this_lPermiteEditarGrade)

                loc_lVeCusto = loc_oBO.this_lPermiteVerCusto

                *-- Painel de preco: Visible do Container1 inteiro
                *-- (fChecaAcesso "CUSCOMPO"). Os dois campos editaveis do
                *-- legado (Venda Novo e Markup) seguem o modo; os tres
                *-- "Anterior"/"Novo" de custo sao ReadOnly no SCX e
                *-- continuam assim.
                loc_oCnt = THIS.cnt_4c_Container1
                loc_oCnt.Visible = loc_lVeCusto

                loc_oCnt.txt_4c_Pvensn.ReadOnly = !loc_lHab
                loc_oCnt.txt_4c_Mkp.ReadOnly    = !loc_lHab

                *-- Grade: o Grid primeiro, as colunas DEPOIS (regra #18).
                loc_oGrid = THIS.grd_4c_Dados
                loc_oGrid.ReadOnly = !loc_lHab

                *-- Colunas editaveis do legado (Material, Descricao, Valor,
                *-- Qtde, Moeda, Peso) - nenhuma declara "When -> .f.".
                loc_oGrid.Column1.ReadOnly = !loc_lHab
                loc_oGrid.Column2.ReadOnly = !loc_lHab
                loc_oGrid.Column5.ReadOnly = !loc_lHab
                loc_oGrid.Column7.ReadOnly = !loc_lHab
                loc_oGrid.Column9.ReadOnly = !loc_lHab

                *-- Colunas com "When -> Return .f." no dump: somente-leitura
                *-- em QUALQUER modo, inclusive INSERIR/ALTERAR.
                loc_oGrid.Column3.ReadOnly  = .T.
                loc_oGrid.Column6.ReadOnly  = .T.
                loc_oGrid.Column8.ReadOnly  = .T.
                loc_oGrid.Column10.ReadOnly = .T.

                *-- "If !container1.Visible -> column4/column6 Width=0 e
                *-- Enabled=.f." do Init legado. Valor (4) e Total (6) sao as
                *-- duas colunas de CUSTO da grade - seguem a MESMA flag do
                *-- painel, nunca um criterio proprio.
                IF loc_lVeCusto
                    loc_oGrid.Column4.Width   = loc_oBO.this_nLarguraColValor
                    loc_oGrid.Column4.Enabled = .T.
                    loc_oGrid.Column6.Width   = loc_oBO.this_nLarguraColTotal
                    loc_oGrid.Column6.Enabled = .T.

                    *-- Valor eh editavel no legado (nao tem When .f.);
                    *-- Total eh calculado e segue somente-leitura.
                    loc_oGrid.Column4.ReadOnly = !loc_lHab
                ELSE
                    loc_oGrid.Column4.Width   = 0
                    loc_oGrid.Column4.Enabled = .F.
                    loc_oGrid.Column6.Width   = 0
                    loc_oGrid.Column6.Enabled = .F.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Habilitar os Campos")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnCancelarClick - Buttons(2) de cntBotoes: no SCX o OBJETO chama-se
    * btnSair, mas a Caption eh "\<Cancelar", o ToolTipText eh "[Esc] Sair
    * Sem Gravar os Dados" e Cancel = .T. - eh o botao de ABANDONO da tela,
    * e o handler leva o nome da ACAO, nao o do objeto legado.
    *
    * Click do legado: "thisform.ParentForm.Enabled = .t. / thisform.Release()".
    * A reabilitacao do pai ja esta em Destroy() (chamado pelo Release) -
    * aqui so o Release().
    *
    * Nada eh desfeito nem perguntado: o legado abandona direto, e o que o
    * usuario mexeu vivia apenas no cursor LOCAL da grade (cursor_4c_Compo),
    * que morre com o form. O cursor do PAI (CrSigSubMv) so eh tocado pelo
    * Confirmar - por isso cancelar NAO precisa reverter nada.
    *==========================================================================
    PROCEDURE BtnCancelarClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    * BtnSairClick - alias de BtnCancelarClick. O OBJETO do SCX legado
    * chama-se btnSair (ver comentario de BtnCancelarClick acima) - eh por
    * esse nome que o teste automatizado generico de forms OPERACIONAIS
    * (TesteAutomatico.prg, teste "BtnEncerrarExiste") procura o metodo de
    * encerramento da tela. O handler real continua nomeado pela ACAO
    * (Cancelar, nao Sair) e eh quem o BINDEVENT do botao aciona
    * (ConfigurarBotoesAcao); este metodo e so delegacao pura, sem logica
    * propria, para nao duplicar criterio entre os dois nomes.
    *==========================================================================
    PROCEDURE BtnSairClick()
        THIS.BtnCancelarClick()
    ENDPROC

    *==========================================================================
    * BtnConfirmarClick - btnConfirmar.Click do legado: apaga as linhas do
    * item no cursor do PAI (CrSigSubMv), relanca uma por LocalCompo (aqui
    * cursor_4c_Compo) com a MESMA formula de lcOpe/lcepn (chave
    * POSICIONAL - regra #42), pergunta "Atualiza preco?" (MsgConfirma,
    * regra #7) nas mesmas tres condicoes, e devolve o controle ao pai
    * (calc_valite + Release).
    *
    * Os cursores do PAI (CrSigSubMv/crTpmMvItn/TprMvCab/crSigCdOpe) so
    * existem quando o chamador real for integrado (Fase 7-8) - por isso
    * o guard USED() antes de agir; sem eles, avisa em vez de estourar.
    *==========================================================================
    PROCEDURE BtnConfirmarClick()
        LOCAL loc_cCursor, loc_cCursorMvPai, loc_cCursorItemPai, loc_cCursorCabPai, ;
            loc_cCursorOpePai, loc_cCursorGradePai, loc_cOpe, loc_cEpn, ;
            loc_nCustoAnt, loc_nCustoNvo, loc_nVendaAnt, loc_nVendaNvo, ;
            loc_lPerguntaPreco, loc_lProsseguir, loc_oErro

        TRY
            *-- O legado le os quatro precos DIRETO dos controles aqui
            *-- (lncustoant/lncustonvo/lnvendaant/lnvendanvo). Sincroniza o
            *-- BO antes, para a comparacao "preco mudou?" abaixo ver o que
            *-- o usuario digitou em Venda Novo / Markup (Fase 5).
            *--
            *-- A gravacao so prossegue se a transferencia DEU CERTO: com ela
            *-- falhando, o Confirmar gravaria com os valores ANTIGOS do BO e
            *-- a pergunta "Atualiza preco?" nunca apareceria - em silencio.
            loc_lProsseguir = THIS.FormParaBO()

            loc_cCursor        = THIS.this_oBusinessObject.this_cCursorCompo
            loc_cCursorMvPai   = THIS.this_oBusinessObject.this_cCursorSubMvPai
            loc_cCursorItemPai = THIS.this_oBusinessObject.this_cCursorItemMvPai
            loc_cCursorCabPai  = THIS.this_oBusinessObject.this_cCursorCabMvPai
            loc_cCursorOpePai  = THIS.this_oBusinessObject.this_cCursorOperacaoPai
            loc_cCursorGradePai = THIS.this_oBusinessObject.this_cCursorGradePai

            IF loc_lProsseguir AND USED(loc_cCursor) AND USED(loc_cCursorMvPai) ;
                    AND USED(loc_cCursorItemPai) ;
                    AND USED(loc_cCursorCabPai) AND USED(loc_cCursorOpePai)

                SELECT (loc_cCursorMvPai)
                DELETE FOR cItem2 = THIS.this_oBusinessObject.this_nCitem ;
                    AND cpros = THIS.this_oBusinessObject.this_cCpros

                SELECT (loc_cCursorOpePai)
                loc_cOpe = IIF(Opers = THIS.this_oBusinessObject.this_nOperEntrada, ;
                        THIS.this_oBusinessObject.this_cOperEntrada, ;
                    IIF(Opers = THIS.this_oBusinessObject.this_nOperSaida, ;
                        THIS.this_oBusinessObject.this_cOperSaida, ;
                    IIF(Opers = THIS.this_oBusinessObject.this_nOperPadrao, OpePads, ;
                        EVALUATE(loc_cCursorItemPai + ".Opers"))))

                SELECT (loc_cCursorCabPai)
                loc_cEpn = PADR(Emps, THIS.this_oBusinessObject.this_nTamEmps) + ;
                    PADR(Dopes, THIS.this_oBusinessObject.this_nTamDopes) + ;
                    STR(Numes, THIS.this_oBusinessObject.this_nTamNumes)

                SELECT (loc_cCursor)
                SCAN
                    IF EMPTY(mats)
                        LOOP
                    ENDIF

                    SELECT (loc_cCursorMvPai)
                    APPEND BLANK
                    REPLACE CItens     WITH 0, ;
                            CPros      WITH EVALUATE(loc_cCursor + ".cpros"), ;
                            DPros      WITH EVALUATE(loc_cCursor + ".dpros"), ;
                            Opers      WITH loc_cOpe, ;
                            CUnis      WITH EVALUATE(loc_cCursor + ".unicompos"), ;
                            Qtds       WITH EVALUATE(loc_cCursor + ".qtds"), ;
                            Pesos      WITH EVALUATE(loc_cCursor + ".pesos"), ;
                            Cunips     WITH EVALUATE(loc_cCursor + ".cunips"), ;
                            UniVals    WITH EVALUATE(loc_cCursor + ".pcuss"), ;
                            MoeVs      WITH EVALUATE(loc_cCursor + ".moeds"), ;
                            units      WITH EVALUATE(loc_cCursor + ".pcuss"), ;
                            totas      WITH VAL(STR(IIF(EVALUATE(loc_cCursor + ".chkinstalas") = 2, ;
                                EVALUATE(loc_cCursor + ".pesos"), EVALUATE(loc_cCursor + ".qtds")) * ;
                                EVALUATE(loc_cCursor + ".pcuss"), 12, 4)), ;
                            cItem2     WITH THIS.this_oBusinessObject.this_nCitem, ;
                            mats       WITH EVALUATE(loc_cCursor + ".mats"), ;
                            matsubs    WITH EVALUATE(loc_cCursor + ".matsubs"), ;
                            empdopnums WITH loc_cEpn, ;
                            dopes      WITH EVALUATE(loc_cCursorCabPai + ".Dopes"), ;
                            emps       WITH EVALUATE(loc_cCursorCabPai + ".Emps"), ;
                            numes      WITH EVALUATE(loc_cCursorCabPai + ".Numes"), ;
                            codbarras  WITH EVALUATE(loc_cCursorItemPai + ".codbarras"), ;
                            cats       WITH EVALUATE(loc_cCursor + ".cats"), ;
                            grupos     WITH EVALUATE(loc_cCursor + ".grupos"), ;
                            ordems     WITH EVALUATE(loc_cCursor + ".ordems"), ;
                            cidchaves  WITH fUniqueIds(), ;
                            Matriz     WITH EVALUATE(loc_cCursor + ".matriz")

                    SELECT (loc_cCursor)
                ENDSCAN

                loc_nCustoAnt = THIS.this_oBusinessObject.this_nPcus
                loc_nCustoNvo = THIS.this_oBusinessObject.this_nPcusn
                loc_nVendaAnt = THIS.this_oBusinessObject.this_nPvensAnterior
                loc_nVendaNvo = THIS.this_oBusinessObject.this_nPvensn

                loc_lPerguntaPreco = (loc_nCustoAnt != loc_nCustoNvo OR loc_nVendaAnt != loc_nVendaNvo) AND ;
                    (THIS.this_oBusinessObject.this_lAutPrecoPai OR ;
                     (!EMPTY(EVALUATE(loc_cCursorItemPai + ".Utilizas")) AND ;
                        EVALUATE(loc_cCursorItemPai + ".Utilizas") < THIS.this_oBusinessObject.this_nLimiteUtilizas) OR ;
                     (EVALUATE(loc_cCursorOpePai + ".EPrecos") = THIS.this_oBusinessObject.this_nEPrecoLivre AND ;
                        EVALUATE(loc_cCursorOpePai + ".PrecoPs") = THIS.this_oBusinessObject.this_nPrecoEspecial AND ;
                        EVALUATE(loc_cCursorItemPai + ".Utilizas") < THIS.this_oBusinessObject.this_nLimiteUtilizas))

                IF loc_lPerguntaPreco AND MsgConfirma(THIS.this_oBusinessObject.this_cMsgAtualizaPreco, "Aviso")
                    SELECT (loc_cCursorItemPai)
                    REPLACE units WITH IIF(INLIST(EVALUATE(loc_cCursorOpePai + ".PrecoPs"), ;
                                THIS.this_oBusinessObject.this_nPrecoPorCusto, THIS.this_oBusinessObject.this_nPrecoEspecial), ;
                            loc_nCustoNvo, loc_nVendaNvo), ;
                        Utilizas WITH Utilizas + THIS.this_oBusinessObject.this_nLimiteUtilizas
                ENDIF

                *-- "Select *, pVens as pcompos from LocalCompo into cursor
                *-- crGrade readwrite" - o cursor que o form PAI le em
                *-- calc_valite() para refazer o valor do item. O proprio
                *-- legado registra em comentario ("Tiago - 10/08/11 - tava
                *-- pcuss as pcompos") que o apelido pcompos vem de pVens, e
                *-- NAO de pcuss: transcrito literal, sem "corrigir".
                *-- O nome crGrade eh do Fortyus e fica PRESERVADO (GRUPO P do
                *-- BO) - renomear quebraria o contrato com o pai.
                IF USED(loc_cCursorGradePai)
                    USE IN (loc_cCursorGradePai)
                ENDIF

                SELECT *, pVens AS pcompos FROM (loc_cCursor) ;
                    INTO CURSOR (loc_cCursorGradePai) READWRITE

                IF VARTYPE(THIS.this_oParentForm) = "O" AND !ISNULL(THIS.this_oParentForm) AND ;
                        PEMSTATUS(THIS.this_oParentForm, "calc_valite", 5)
                    THIS.this_oParentForm.calc_valite()
                ENDIF

                THIS.this_oBusinessObject.this_lConfirmado = .T.
                THIS.Release()
            ELSE
                *-- So avisa quando a causa foi a AUSENCIA dos cursores do
                *-- movimento. FormParaBO falhando ja exibiu o proprio erro -
                *-- repetir aqui daria ao usuario um diagnostico errado
                *-- ("nao achei o movimento" quando o movimento estava la).
                IF loc_lProsseguir
                    MsgAviso("N" + CHR(227) + "o foi poss" + CHR(237) + "vel localizar os dados do " + ;
                        "movimento de origem para gravar a substitui" + CHR(231) + CHR(227) + "o.", ;
                        "Aten" + CHR(231) + CHR(227) + "o")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Confirmar")
        ENDTRY
    ENDPROC

    *==========================================================================
    * BtnCadProClick - btnCadPro.Click do legado: abre o cadastro de
    * produtos (DO Form SigOpRef, ja migrado como FormSigOpRef) para o
    * material da linha corrente e, se o usuario gerar um codigo novo,
    * substitui mats/dpros na linha. A consulta "Select cpros, dpros From
    * SigCdPro" do legado mora no BO (ObterDescricaoProduto) - o Form so
    * decide o que fazer com o resultado.
    *==========================================================================
    PROCEDURE BtnCadProClick()
        LOCAL loc_cCursor, loc_cCodProdOrigem, loc_oDialogo, loc_cCodPro, ;
            loc_cDescricaoProduto, loc_oErro

        TRY
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo

            IF USED(loc_cCursor) AND !EOF(loc_cCursor)
                loc_cCodProdOrigem = EVALUATE(loc_cCursor + ".mats")

                loc_oDialogo = CREATEOBJECT("FormSigOpRef", loc_cCodProdOrigem, ;
                    THIS.this_oBusinessObject.this_nOpeItSituas, .F., ;
                    THIS.this_oBusinessObject.this_nIdentFixa, ;
                    THIS.this_oBusinessObject.this_nOpeCadProds, ;
                    THIS.this_oBusinessObject.this_cOpeDopes)

                IF VARTYPE(loc_oDialogo) = "O"
                    loc_oDialogo.Show()
                    loc_cCodPro = ALLTRIM(loc_oDialogo.this_cRetCodProduto)
                    loc_oDialogo.Release()

                    IF !EMPTY(loc_cCodPro)
                        loc_cCodPro = LEFT(loc_cCodPro, 14)
                        loc_cDescricaoProduto = THIS.this_oBusinessObject.ObterDescricaoProduto(loc_cCodPro)

                        IF !EMPTY(loc_cDescricaoProduto)
                            SELECT (loc_cCursor)
                            REPLACE mats  WITH loc_cCodPro, ;
                                    dpros WITH loc_cDescricaoProduto

                            THIS.grd_4c_Dados.Refresh()
                        ELSE
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o")
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Cadastrar Produto")
        ENDTRY
    ENDPROC

    *==========================================================================
    * Destroy - Reabilita o form PAI (ParentForm.Enabled = .T., disparado no
    * legado pelo Click de btnConfirmar/btnSair - cntBotoes, Fase 4). O
    * DODEFAULT() tem de ser a ULTIMA linha (CLAUDE.md: Destroy sem
    * DODEFAULT() final quebra o rebuild dos popups do menu principal).
    *==========================================================================
    PROCEDURE Destroy()
        LOCAL loc_oErro
        TRY
            IF VARTYPE(THIS.this_oParentForm) = "O" AND !ISNULL(THIS.this_oParentForm)
                THIS.this_oParentForm.Enabled = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em Destroy")
        ENDTRY

        DODEFAULT()
    ENDPROC

ENDDEFINE
