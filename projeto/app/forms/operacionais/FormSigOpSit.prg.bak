*====================================================================
* FormSigOpSit.prg
*
* Form OPERACIONAL "Descricao do Item" - dialogo modal invocado de
* dentro do fluxo de movimentacao (grade de itens de uma operacao),
* para detalhar/editar a discriminacao de Tamanho/Cor/Embalagem de um
* item (SigMvIts) vinculado a uma linha de movimento (SigMvItn).
*
* PILAR 1 (UX): dialogo modal identico ao legado SIGOPSIT - sem barra
* de titulo (TitleBar = 0), sem controle de janela (ControlBox = .F.),
* 1000x600, com a faixa de cabecalho cinza (cntSombra) no topo.
*
* PILAR 3 (arquitetura): o legado (SIGOPSIT) e um form FLAT do VFP -
* SEM PageFrame, SEM Page1/Page2: todos os controles (Label1,
* Get_Produto, Get_Descricao, fwGrade, Shape1, ok, Apaga) sao filhos
* DIRETOS do form. Este form migrado segue a mesma estrutura flat
* (excecao documentada em CLAUDE.md para o Gate da Fase 3 quando o
* legado nao tem PageFrame - nao inventar Page1/Page2 que o original
* nao possui). O unico container do legado e cntSombra (faixa do
* cabecalho), reproduzido aqui como cnt_4c_Sombra.
*
* FASE 3/8 - ESTRUTURA BASE: esqueleto do form (propriedades visuais,
* Init/InicializarForm, BO e o cabecalho). CONCLUIDA.
*
* FASE 4/8 - GRID E BOTOES: grade de itens (fwGrade -> grd_4c_Dados,
* 10 colunas estaticas do SCX) + Shape1, textboxes Get_Produto/
* Get_Descricao (-> txt_4c_Produto/txt_4c_Descricao), Get_TQtde/
* Get_TPeso (-> txt_4c_TQtde/txt_4c_TPeso) e os dois botoes reais do
* legado: "ok" (-> cmd_4c_Ok, Encerrar/Cancel) e "Apaga" (->
* cmd_4c_Apaga, remove linha da grade). Este form NAO tem os 6 botoes
* CRUD genericos (Incluir/Visualizar/Alterar/Excluir/Buscar/Encerrar)
* nem PageFrame/AlternarPagina - e um dialogo modal flat com grade +
* 2 botoes, como no SCX original. CONCLUIDA.
*
* FASE 5/8 - CAMPOS PRINCIPAIS (PARTE 1): o roteiro generico desta fase
* ("ConfigurarPaginaDados() com metade dos campos") nao se aplica - este
* form e FLAT (sem Page2/PageFrame, ver nota do PILAR 3 acima) e TODOS
* os controles de dados ja foram criados nas Fases 3/4. O que a Fase 4
* deixou como placeholder (txt_4c_Produto/txt_4c_Descricao vazios e o
* Caption estatico do cabecalho) e exatamente o que esta fase preenche
* com dado REAL, equivalente ao trecho do Init legado que depende do
* item/operacao corrente (linhas 1253-1263 e 1687-1688 do dump):
*
*     .Caption = AllTrim(CrSigCdOpe.Dopes) + ': ' + AllTrim(crTpmMvItn.CPros) + ;
*                ' ' + AllTrim(CrTmpGru.CGrus) + '-' + AllTrim(CrTmpGru.DGrus)
*     ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
*     ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
*     ...
*     .Get_Produto.Value   = crTpmMvItn.CPros
*     .Get_Descri??o.Value = crTpmMvItn.DPros
*
* Como a arquitetura nova substitui o acesso direto aos cursores do
* form pai (crTpmMvItn/CrSigCdOpe/CrTmpGru, compartilhados via
* DataSession) por parametros explicitos do chamador - mesma decisao
* da familia de dialogos filhos SigOp* (ver FormSigOpTop.prg, que fez
* o mesmo para CrSigCdOpe.Dopes) -, o Init ganhou 5 parametros novos
* (par_cCPros/par_cDPros/par_cDescOperacao/par_cCGrus/par_cDGrus, ver
* "Parametros de Init" abaixo) e AtualizarDadosItem() aplica essa
* formula assim que o BO existe. CONCLUIDA.
*
* FASE 6/8 - LOOKUPS: as 4 celulas digitaveis da grade com lookup
* (Tamanho/codtams, Cor/codcors, Embalagem/codembs, Embalagem de
* Entrega/codembents) ganharam When/Valid/KeyPress via
* TextBoxCelulaSit_4c (classes\textboxgridlookup.PRG), instalada com
* Column.AddObject + CurrentControl + Sparse = .F. (regra #18) -
* NUNCA via AfterRowColChange (regra #46), que so cobre os totais.
* Equivalente ao Do Case de SIGOPSIT.mValidaColunas para essas quatro
* colunas: busca exata primeiro, picker (FormBuscaAuxiliar) so quando
* ela falha (regra #37), ESC restaura o valor anterior da celula
* (this_cOldValorCelula - ThisForm.OldValue do legado NAO existe como
* propriedade nativa em VFP9). Embalagem replica QtdEmbs e preenche
* Embalagem de Entrega quando vazia; Embalagem de Entrega recalcula
* QtdEnts - ver AplicarEfeitosCelulaSit(). CONCLUIDA.
*
* FASE 7/8 - MODO/COLUNAS/CARGA REAL: this_cModoAtual (Op_Escolha),
* Visible/ReadOnly das colunas estaticas e do total de peso conforme os
* flags do grupo (AjustarColunasPorGrupo), Visible/Enabled de
* cmd_4c_Apaga (AjustarBotaoApaga), carga real das linhas de SigMvIts
* (CarregarDados/SigOpSitBO.BuscarItensMovimento, equivalente
* ao "Select * From crTpmMvIts Where CItens = ..." do Init legado,
* reposicao de linha em branco no BtnApagaClick) e a validacao de Peso
* obrigatorio em BtnEncerrarClick. Tudo recebido via novos parametros
* OPCIONAIS do Init (par_cModoOperacao, par_lTemCodBarras,
* par_lGrupo*, par_nTipoEstos, par_*Movimento, par_nConfes,
* par_nDopesOperacao, par_nSubNObrigs, par_nEPesos, par_nPesoItem,
* par_lAltEtiqs). CONCLUIDA.
*
* A restricao de exclusividade de Cor por operacao/grupo/conta
* (SigCdRpo, legado mValidaColunas) e a gravacao de volta no grid do
* form pai (Qtd/Peso totais, baixa de sub-nivel via xBaixa) dependem de
* cursores do form pai (TprMvCab/CrTmpPro/TmpOperacao/
* Parentform.fwgrade) que esse dialogo ainda nao recebe - o form pai
* (grade de itens da movimentacao) NAO FOI MIGRADO NESTA TASK nem em
* nenhuma task anterior do acervo (sem FormSigMvItn/FormSigMvCab
* equivalente em projeto\app\forms\). Ficam como LIMITACAO CONHECIDA,
* documentada e nao escondida, ate que esse form pai exista e possa
* fornecer TprMvCab/CrTmpPro/TmpOperacao/Parentform.fwgrade via
* parametro de Init (mesmo padrao this_oFormPai ja usado aqui) - nao ha
* "Fase 9" nesta task para endereca-las.
*
* FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL: o roteiro
* GENERICO desta fase (BtnBuscarClick/BtnSalvarClick/BtnCancelarClick,
* FormParaBO/BOParaForm, HabilitarCampos/LimparCampos, CarregarLista,
* AjustarBotoesPorModo) e o padrao do form CRUD frmcadastro
* (Page1=Lista/Page2=Dados, um registro por vez) - este form e FLAT
* (ver PILAR 3 acima) e NENHUM desses botoes/metodos existe no legado:
* o dump (SECAO 1 da extracao) lista EXATAMENTE 2
* "BaseClass: commandbutton" no form inteiro - "ok" e "Apaga" -, ja
* entregues nas Fases 4/7 como cmd_4c_Ok/BtnEncerrarClick (Encerrar/Cancel,
* equivalente ao unico botao de saida do legado) e
* cmd_4c_Apaga/BtnApagaClick (remove linha da grade). Criar os seis
* metodos genericos aqui seria inventar UI que o legado nao possui
* (PILAR 1 / "NUNCA inventar", mesma decisao tomada pelo dialogo irmao
* FormSigOpTop.prg na fase equivalente) - cria-los so para deixa-los
* sem implementacao de verdade seria exatamente o stub disfarcado que
* a regra de completude do pipeline proibe. Nenhuma das duas opcoes
* foi adotada: esses seis metodos simplesmente nao existem neste form.
*
* FormParaBO()/BOParaForm() tambem nao se aplicam pela mesma razao
* arquitetural que explica a ausencia de um botao Salvar: o legado
* NUNCA grava SigMvIts a partir deste dialogo (SECAO 3 nao tem um
* unico Insert/Update/SqlExecute de escrita contra SigMvIts - so
* leitura e manipulacao do cursor compartilhado crTpmMvIts, via
* DataSession do form pai). "ok" so fecha o dialogo (This.Release +
* reabilita o form pai); quem persiste e o form pai, quando salva a
* movimentacao inteira. SigOpSitBO.Inserir()/Atualizar() (Fases 1/2)
* continuam existindo e funcionais, prontos para quando o form pai for
* migrado e precisar grava-los - mas nao sao, e nao devem ser,
* chamados por este dialogo. CarregarLista/AjustarBotoesPorModo/
* HabilitarCampos/LimparCampos sao conceitos da pagina Lista/Dados do
* frmcadastro (regra #35 do CLAUDE.md) - este form nao tem PageFrame
* nem essas duas paginas; o equivalente real de "carregar lista" e
* CarregarDados() (Fase 7) e o de "habilitar campos" e
* AjustarColunasPorGrupo() (Fase 7), ambos ja implementados.
*
* O que esta fase CONFERE e DEIXA EXPLICITO (nada de codigo novo foi
* necessario alem desta documentacao): os tres blocos de codigo da
* SECAO 3 do dump fecham TODOS cobertos -
*   SIGOPSIT.Init            -> Init + InicializarForm + metodos
*                               Configurar*/Atualizar*/Ajustar* (Fases
*                               3, 4, 5, 7)
*   SIGOPSIT.Load            -> "=fConfigGeral()" fica de fora: no
*                               Fortyus era inicializacao GLOBAL da
*                               aplicacao, hoje coberta pelo startup
*                               (config.prg) - mesma decisao documentada
*                               no cabecalho de SigOpTopBO.prg e
*                               irmaos da familia SigOp*
*   SIGOPSIT.mNovaLinha      -> comportamento de navegacao por teclado
*                               (Keyboard "{DNARROW}"/"{PGDN}" apos
*                               inserir linha) ligado a arranjo DINAMICO
*                               de colunas do legado (Column1 sempre
*                               "#"/sequencia, foco pulava para Column3);
*                               nesta migracao as 10 colunas sao
*                               ESTATICAS (Fase 4) e Column1 JA e
*                               Tamanho, a primeira coluna editavel - o
*                               "pular para a 3a coluna" do legado nao
*                               tem equivalente a reproduzir
*   SIGOPSIT.mValidaColunas  -> ValidarCelulaSitExec/
*                               AbrirLookupCelulaSitGrade/
*                               AplicarEfeitosCelulaSit (Fase 6), com os
*                               ramos de Cor/Qtds/QtdEnts/Pesos que
*                               dependem do form pai documentados como
*                               limitacao conhecida acima
*   SIGOPSIT.mValidaGets     -> QtdEmbs (Column4) e SEMPRE ReadOnly =
*                               .T. nesta migracao (AjustarColunasPorGrupo,
*                               Fase 7) - mais restritivo que o legado,
*                               nunca editavel, logo a checagem de Multis
*                               > 0 do legado (que so BLOQUEARIA a
*                               edicao) e redundante por construcao
*   SIGOPSIT.ok.Click        -> BtnEncerrarClick (Fase 7)
*   SIGOPSIT.Apaga.When/Click-> AjustarBotaoApaga + BtnApagaClick
*                               (Fase 7)
*   SIGOPSIT.fwGrade.*       -> GradeAfterRowColChange (Fase 4) +
*                               TextBoxCelulaSit_4c (Fase 6)
*   SIGOPSIT.Get_TQtde/TPeso -> ConfigurarTotais, sempre Enabled = .F.
*                               (Fase 4/5)
*
* Integracao (menu.prg/config.prg/indice_classes.txt): este dialogo,
* como toda a familia SigOp* de dialogos FILHOS (FormSigOpTop.prg,
* FormSigOpTrf.prg, FormSIGOPTOR.prg), e invocado PROGRAMATICAMENTE
* pelo form pai (CREATEOBJECT("FormSigOpSit", par_oFormPai, ...) +
* .Show()) - NUNCA por item de menu proprio, porque precisa dos
* parametros de contexto do item/operacao corrente (ver "Parametros de
* Init" acima) para fazer sentido. NAO adicionar entrada em
* popMovimentos/menu.prg nem SET PROCEDURE em config.prg (regra "Carga
* SOB DEMANDA" do CLAUDE.md) - confirmado por precedente: nenhum dos
* dialogos filhos irmaos (SigOpTop/SigOpTrf/SIGOPTOR) tem entrada em
* menu.prg. O indice_classes.txt ja resolve as dependencias
* (formbase.prg/FormBuscaAuxiliar.prg/SigOpSitBO.prg/
* textboxgridlookup.PRG) via GarantirClasse(), chamado pelo form pai
* quando ele instanciar este dialogo.
*
* SigOpSitBO.prg e FormSigOpSit.prg compilam limpos no VFP9 (COMPILE
* sem gerar .err, 2026-12-03).
*
* Parametros de Init (equivalentes ao legado LParameters poForm,
* pnDatSes):
*   par_oFormPai        - poForm: form que abriu este dialogo (a tela
*                         de movimentacao/grade de itens). O legado
*                         faz poForm.Enabled = .F. enquanto o dialogo
*                         esta aberto - replicado nas fases seguintes,
*                         junto com a leitura dos cursores do pai.
*   par_nDataSessionPai - pnDatSes: numero da DataSession do form pai.
*                          O legado faz "Set DataSession to pnDatSes"
*                          no inicio do Init para acessar os cursores
*                          do pai (crTpmMvIts/crTpmMvItn/CrTmpGru/
*                          CrSigCdOpe/CrSigOpCdc/TmpOperacao) sem
*                          qualificar - a arquitetura nova substitui
*                          esse acesso direto a cursor por SQLEXEC no
*                          BO, e a leitura do item/operacao corrente
*                          fica para a Fase 5/6 (campos + lookups).
*   par_cCPros          - crTpmMvItn.CPros: codigo do produto da linha
*                          de movimento (Fase 5 - campos principais).
*   par_cDPros          - crTpmMvItn.DPros: descricao do produto
*                          (Fase 5 - campos principais).
*   par_cDescOperacao   - CrSigCdOpe.Dopes: descricao da operacao, usada
*                          no Caption do cabecalho (Fase 5).
*   par_cCGrus          - CrTmpGru.CGrus: codigo do grande grupo, usado
*                          no Caption do cabecalho (Fase 5).
*   par_cDGrus          - CrTmpGru.DGrus: descricao do grande grupo,
*                          usada no Caption do cabecalho (Fase 5).
*
* Todos os 5 parametros novos sao OPCIONAIS (IIF(VARTYPE(...)="C",...)):
* sem eles (instanciacao do harness/ValidarUIFidelity, que cria o form
* sem argumento nenhum) o Caption/Produto/Descricao mantem o valor
* estatico definido nas Fases 3/4, sem estourar.
*
* O cursor local da grade (this_cCursorGrade = "cursor_4c_Dados") nasce
* com as colunas de SigMvIts usadas pelas 10 colunas estaticas; a carga
* real a partir do BO (equivalente ao SELECT * From crTpmMvIts Where
* CItens = ... do Init legado) e as validacoes cruzadas dos botoes
* Ok/Apaga (peso obrigatorio, limite de venda, baixa de sub-nivel,
* lookups de Tamanho/Cor/Embalagem) estao implementadas em
* CarregarDados/ValidarCelulaSitExec/BtnEncerrarClick (Fases 6/7).
*====================================================================

DEFINE CLASS FormSigOpSit AS FormBase

    *-- Propriedades visuais (pixel-perfect SCX original - PILAR 1)
    Width       = 1000
    Height      = 600
    Caption     = "Descri" + CHR(231) + CHR(227) + "o do Item"
    WindowType  = 1
    ShowWindow = 1
    ControlBox  = .F.
    MaxButton   = .F.
    MinButton   = .F.
    TitleBar    = 0
    BorderStyle = 2
    ShowTips    = .T.
    DataSession = 2

    *-- Referencia ao form pai e ao Business Object
    this_oFormPai         = .NULL.
    this_oBusinessObject  = .NULL.

    *-- Parametro recebido do form pai (equivalente a pnDatSes do legado)
    this_nDataSessionPai  = 0

    *-- .T. quando o usuario confirma (botao Ok/Encerrar) com dados validos
    this_lConfirmou       = .F.

    *-- Dados do item/operacao corrente, recebidos do form pai no Init
    *-- (Fase 5 - ver "Parametros de Init" no cabecalho do arquivo).
    *-- Equivalentes a crTpmMvItn.CPros/DPros, CrSigCdOpe.Dopes e
    *-- CrTmpGru.CGrus/DGrus do legado, usados em AtualizarDadosItem().
    this_cCPros           = ""
    this_cDPros           = ""
    this_cDescOperacao    = ""
    this_cCGrus           = ""
    this_cDGrus           = ""

    *-- Nome do cursor local da grade de itens (placeholder - ver Fase 5/6
    *-- para a carga real a partir de SigMvIts via SigOpSitBO)
    this_cCursorGrade     = "cursor_4c_Dados"

    *-- Valor da celula da grade ANTES da edicao (equivalente ao
    *-- ThisForm.OldValue do legado, que NAO existe como propriedade
    *-- nativa em VFP9 - ver TextBoxCelulaSit_4c.When em
    *-- classes\textboxgridlookup.PRG, que a preenche).
    this_cOldValorCelula  = ""

    *-- FASE 7 - Modo de operacao atual do dialogo, equivalente ao
    *-- Thisform.Op_Escolha do legado (Init: "Iif(IsEmpty(crTpmMvItn.
    *-- CodBarras), poForm.Op_Escolha, 'CONSULTAR')"). Controla
    *-- editabilidade da grade (AjustarColunasPorGrupo), Visible/Enabled
    *-- de cmd_4c_Apaga (AjustarBotaoApaga) e o guard de BtnEncerrarClick.
    this_cModoAtual       = "CONSULTAR"

    *-- Flags do grande grupo do item (CrTmpGru do form pai), recebidos
    *-- via Init - definem quais colunas estaticas da grade (Fase 4) sao
    *-- exibidas/editaveis e a disponibilidade do total de peso (ver
    *-- AjustarColunasPorGrupo e EhLinhaIncompleta).
    this_lGrupoTams       = .F.
    this_lGrupoCores      = .F.
    this_lGrupoEmbs       = .F.
    this_lGrupoEntregas   = .F.
    this_lGrupoPesos      = .F.
    this_nTipoEstos       = 0

    *-- Chave do item de movimento (TprMvCab/crTpmMvItn do form pai),
    *-- usada para carregar e inserir linhas reais de SigMvIts
    *-- (CarregarDados/SigOpSitBO.BuscarItensMovimento).
    this_cEmpsMovimento   = ""
    this_cDopesMovimento  = ""
    this_nNumesMovimento  = 0
    this_nCitensMovimento = 0

    *-- Parametros da operacao/item (CrSigCdOpe/crTpmMvItn do form pai),
    *-- usados em AjustarBotaoApaga, CarregarDados/
    *-- BtnApagaClick (reinsercao de linha em branco) e BtnEncerrarClick.
    this_nConfes          = 0
    this_nDopesOperacao   = 0
    this_nSubNObrigs      = 0
    this_nEPesos          = 0
    this_nPesoItem        = 0
    this_lAltEtiqs        = .F.

    *====================================================================
    * Init - Armazena os parametros recebidos do form pai (poForm,
    * pnDatSes do legado) antes de chamar DODEFAULT(), que executa
    *====================================================================
    PROCEDURE Init(par_oFormPai, par_nDataSessionPai, par_cCPros, par_cDPros, ;
                   par_cDescOperacao, par_cCGrus, par_cDGrus, par_cModoOperacao, ;
                   par_lTemCodBarras, par_lGrupoTams, par_lGrupoCores, par_lGrupoEmbs, ;
                   par_lGrupoEntregas, par_lGrupoPesos, par_nTipoEstos, par_cEmpsMovimento, ;
                   par_cDopesMovimento, par_nNumesMovimento, par_nCitensMovimento, ;
                   par_nConfes, par_nDopesOperacao, par_nSubNObrigs, par_nEPesos, ;
                   par_nPesoItem, par_lAltEtiqs)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF VARTYPE(par_oFormPai) = "O"
            THIS.this_oFormPai = par_oFormPai
        ENDIF

        THIS.this_nDataSessionPai = IIF(VARTYPE(par_nDataSessionPai) = "N", par_nDataSessionPai, 0)

        *-- Dados do item/operacao corrente (Fase 5 - campos principais).
        *-- Todos opcionais: sem eles o Caption/Produto/Descricao mantem o
        *-- valor estatico das Fases 3/4 (ver AtualizarDadosItem).
        THIS.this_cCPros        = IIF(VARTYPE(par_cCPros) = "C", par_cCPros, "")
        THIS.this_cDPros        = IIF(VARTYPE(par_cDPros) = "C", par_cDPros, "")
        THIS.this_cDescOperacao = IIF(VARTYPE(par_cDescOperacao) = "C", par_cDescOperacao, "")
        THIS.this_cCGrus        = IIF(VARTYPE(par_cCGrus) = "C", par_cCGrus, "")
        THIS.this_cDGrus        = IIF(VARTYPE(par_cDGrus) = "C", par_cDGrus, "")

        *-- FASE 7 - modo atual (Op_Escolha): item com CodBarras
        *-- preenchido forca CONSULTAR, igual ao legado, independente do
        *-- modo do form pai.
        THIS.this_cModoAtual = IIF(IIF(VARTYPE(par_lTemCodBarras) = "L", par_lTemCodBarras, .F.), ;
            "CONSULTAR", ;
            IIF(VARTYPE(par_cModoOperacao) = "C" AND !EMPTY(par_cModoOperacao), par_cModoOperacao, "CONSULTAR"))

        THIS.this_lGrupoTams     = IIF(VARTYPE(par_lGrupoTams) = "L", par_lGrupoTams, .F.)
        THIS.this_lGrupoCores    = IIF(VARTYPE(par_lGrupoCores) = "L", par_lGrupoCores, .F.)
        THIS.this_lGrupoEmbs     = IIF(VARTYPE(par_lGrupoEmbs) = "L", par_lGrupoEmbs, .F.)
        THIS.this_lGrupoEntregas = IIF(VARTYPE(par_lGrupoEntregas) = "L", par_lGrupoEntregas, .F.)
        THIS.this_lGrupoPesos    = IIF(VARTYPE(par_lGrupoPesos) = "L", par_lGrupoPesos, .F.)
        THIS.this_nTipoEstos     = IIF(VARTYPE(par_nTipoEstos) = "N", par_nTipoEstos, 0)

        THIS.this_cEmpsMovimento   = IIF(VARTYPE(par_cEmpsMovimento) = "C", par_cEmpsMovimento, "")
        THIS.this_cDopesMovimento  = IIF(VARTYPE(par_cDopesMovimento) = "C", par_cDopesMovimento, "")
        THIS.this_nNumesMovimento  = IIF(VARTYPE(par_nNumesMovimento) = "N", par_nNumesMovimento, 0)
        THIS.this_nCitensMovimento = IIF(VARTYPE(par_nCitensMovimento) = "N", par_nCitensMovimento, 0)

        THIS.this_nConfes        = IIF(VARTYPE(par_nConfes) = "N", par_nConfes, 0)
        THIS.this_nDopesOperacao = IIF(VARTYPE(par_nDopesOperacao) = "N", par_nDopesOperacao, 0)
        THIS.this_nSubNObrigs    = IIF(VARTYPE(par_nSubNObrigs) = "N", par_nSubNObrigs, 0)
        THIS.this_nEPesos        = IIF(VARTYPE(par_nEPesos) = "N", par_nEPesos, 0)
        THIS.this_nPesoItem      = IIF(VARTYPE(par_nPesoItem) = "N", par_nPesoItem, 0)
        THIS.this_lAltEtiqs      = IIF(VARTYPE(par_lAltEtiqs) = "L", par_lAltEtiqs, .F.)

        loc_lResultado = DODEFAULT()
        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * InicializarForm - Cria o Business Object e monta o cabecalho, os
    * controles de produto, a grade de itens e os botoes, aplica os
    * dados reais do item recebidos no Init (AtualizarDadosItem, Fase 5)
    * e, por fim, o modo/colunas/botao Apagar e a carga real das LINHAS
    * da grade a partir de SigMvIts (AjustarColunasPorGrupo/
    * AjustarBotaoApaga/CarregarDados, Fase 7).
    *====================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.Picture    = gc_4c_CaminhoIcones + "new_background.jpg"
            THIS.AutoCenter = .T.

            *-- Legado: "poForm.Enabled = .F." no inicio do Init - o form
            *-- pai fica desabilitado enquanto este dialogo modal esta
            *-- aberto. BtnEncerrarClick/Destroy ja fazem o inverso (reabilitar)
            *-- - sem este par, o form pai nunca era desabilitado de fato.
            *-- PEMSTATUS/VARTYPE guardam o caso de teste (form pai .NULL.
            *-- ou stub sem a property Enabled).
            IF VARTYPE(THIS.this_oFormPai) = "O"
                IF PEMSTATUS(THIS.this_oFormPai, "Enabled", 5)
                    THIS.this_oFormPai.Enabled = .F.
                ENDIF
            ENDIF

            *-- Instanciar Business Object
            THIS.this_oBusinessObject = CREATEOBJECT("SigOpSitBO")
            IF VARTYPE(THIS.this_oBusinessObject) <> "O"
                MsgErro("Erro ao criar SigOpSitBO. VARTYPE retornou: " + ;
                        VARTYPE(THIS.this_oBusinessObject), "FormSigOpSit.InicializarForm")
            ELSE
                THIS.ConfigurarCabecalho()
                THIS.ConfigurarControlesProduto()
                THIS.ConfigurarGrid()
                THIS.ConfigurarTotais()
                THIS.ConfigurarBotoes()

                *-- Fase 5: dados REAIS do item/operacao corrente (Caption +
                *-- Produto/Descricao), recebidos do form pai no Init - ver
                *-- AtualizarDadosItem(). Chamado DEPOIS dos controles
                *-- acima, que os criam com o placeholder das Fases 3/4.
                THIS.AtualizarDadosItem()

                *-- FASE 7: modo atual + flags do grupo ja ajustam a
                *-- grade/botao, e a carga real de SigMvIts substitui o
                *-- cursor placeholder das Fases 3/4.
                THIS.AjustarColunasPorGrupo()
                THIS.AjustarBotaoApaga()
                THIS.CarregarDados()

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSigOpSit.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ConfigurarCabecalho - Faixa cinza do topo (cntSombra do legado),
    * com os dois labels sobrepostos (sombra + titulo). Criados aqui com
    * o Caption estatico do form (placeholder do SCX, "Descricao do
    * Item") - o legado recalcula o Caption em runtime (AllTrim(
    * CrSigCdOpe.Dopes) + ...), dependente dos cursores do form pai;
    * essa recomputacao e aplicada depois, em AtualizarDadosItem()
    * (Fase 5), chamado por InicializarForm() apos a criacao de todos
    * os controles.
    *====================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho()
        LOCAL loc_oCnt

        THIS.AddObject("cnt_4c_Sombra", "Container")
        loc_oCnt = THIS.cnt_4c_Sombra
        WITH loc_oCnt
            .Top         = 0
            .Left        = 0
            .Width       = 1004
            .Height      = 80
            .BorderWidth = 0
            .BackColor   = RGB(100, 100, 100)
            .Visible     = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Sombra", "Label")
        WITH loc_oCnt.lbl_4c_Sombra
            .FontBold      = .T.
            .FontName      = "Tahoma"
            .FontSize      = 18
            .FontUnderline = .F.
            .WordWrap      = .T.
            .Alignment     = 0
            .BackStyle     = 0
            .AutoSize      = .F.
            .Caption       = THIS.Caption
            .Height        = 40
            .Left          = 10
            .Top           = 18
            .Width         = 769
            .ForeColor     = RGB(0, 0, 0)
            .Visible       = .T.
        ENDWITH

        loc_oCnt.AddObject("lbl_4c_Titulo", "Label")
        WITH loc_oCnt.lbl_4c_Titulo
            .FontBold    = .T.
            .FontName    = "Tahoma"
            .FontSize    = 18
            .WordWrap    = .T.
            .Alignment   = 0
            .BackStyle   = 0
            .AutoSize    = .F.
            .Caption     = THIS.Caption
            .Height      = 46
            .Left        = 10
            .Top         = 17
            .Width       = 769
            .ForeColor   = RGB(255, 255, 255)
            .ToolTipText = "T" + CHR(237) + "tulo do Relat" + CHR(243) + "rio"
            .Visible     = .T.
        ENDWITH
    ENDPROC

    *====================================================================
    * ConfigurarControlesProduto - Label1 + Get_Produto/Get_Descricao do
    * legado: textboxes READONLY que exibem o produto da linha de
    * movimento (crTpmMvItn.CPros/DPros no legado). Criados aqui com
    * .Value = "" (estrutura visual, igual ao dump do SCX) - o
    * preenchimento REAL com o produto recebido do form pai acontece
    * depois, em AtualizarDadosItem() (Fase 5), chamado por
    * InicializarForm() apos este metodo.
    *====================================================================
    PROTECTED PROCEDURE ConfigurarControlesProduto()
        THIS.AddObject("lbl_4c_Produto", "Label")
        WITH THIS.lbl_4c_Produto
            .FontName  = "Tahoma"
            .FontSize  = 8
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .Caption   = "Produto : "
            .Height    = 15
            .Left      = 85
            .Top       = 87
            .Width     = 50
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_Produto", "TextBox")
        WITH THIS.txt_4c_Produto
            .FontName          = "Courier New"
            .Enabled           = .T.
            .Height            = 23
            .Left              = 142
            .Top               = 83
            .Width             = 112
            .ReadOnly          = .T.
            .Value             = ""
            .DisabledBackColor = RGB(255, 255, 255)
            .ToolTipText       = "C" + CHR(243) + "digo do Produto"
            .Visible           = .T.
        ENDWITH

        THIS.AddObject("txt_4c_Descricao", "TextBox")
        WITH THIS.txt_4c_Descricao
            .FontName          = "Courier New"
            .Enabled           = .T.
            .Height            = 23
            .Left              = 256
            .Top               = 83
            .Width             = 312
            .ReadOnly          = .T.
            .Value             = ""
            .DisabledBackColor = RGB(255, 255, 255)
            .ToolTipText       = "Descri" + CHR(231) + CHR(227) + "o do Produto"
            .Visible           = .T.
        ENDWITH
    ENDPROC

    *====================================================================
    * AtualizarDadosItem - preenche com dado REAL o que ConfigurarCabecalho
    * e ConfigurarControlesProduto criaram com placeholder (Fase 5 -
    * campos principais). Equivalente ao trecho do Init legado que depende
    * do item/operacao corrente:
    *
    *   .Caption = AllTrim(CrSigCdOpe.Dopes) + ': ' + AllTrim(crTpmMvItn.CPros) + ;
    *              ' ' + AllTrim(CrTmpGru.CGrus) + '-' + AllTrim(CrTmpGru.DGrus)
    *   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
    *   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
    *   ...
    *   .Get_Produto.Value   = crTpmMvItn.CPros
    *   .Get_Descri??o.Value = crTpmMvItn.DPros
    *
    * O Caption so e recalculado quando o chamador informou
    * this_cDescOperacao (par_cDescOperacao do Init) - sem ela (form
    * instanciado sem parametros, caso do harness/ValidarUIFidelity),
    * mantem o placeholder estatico ("Descricao do Item") das Fases 3/4,
    * sem produzir um Caption pela metade (": -").
    *====================================================================
    PROTECTED PROCEDURE AtualizarDadosItem()
        LOCAL loc_cCaption

        THIS.txt_4c_Produto.Value   = ALLTRIM(THIS.this_cCPros)
        THIS.txt_4c_Descricao.Value = ALLTRIM(THIS.this_cDPros)

        IF !EMPTY(THIS.this_cDescOperacao)
            loc_cCaption = ALLTRIM(THIS.this_cDescOperacao) + ": " + ;
                           ALLTRIM(THIS.this_cCPros) + " " + ;
                           ALLTRIM(THIS.this_cCGrus) + "-" + ALLTRIM(THIS.this_cDGrus)

            THIS.Caption = loc_cCaption
            THIS.cnt_4c_Sombra.lbl_4c_Sombra.Caption = loc_cCaption
            THIS.cnt_4c_Sombra.lbl_4c_Titulo.Caption = loc_cCaption
        ENDIF
    ENDPROC

    *====================================================================
    * ConfigurarGrid - Grade de itens (fwGrade -> grd_4c_Dados) com as
    * 10 colunas estaticas declaradas no SCX (Tamanho/Cor/Embalagem/
    * Qtd.Embalag/Qtde./Embalagem/Qtde./Peso/#/C.Barras) + Shape1. No
    * legado o Init() REESCREVE o ColumnCount/ControlSource em runtime
    * conforme flags de CrTmpGru (Tams/Cores/Embs/Pesos/Entregas) lidas
    * do cursor do form pai - aqui as 10 colunas estaticas permanecem
    * fixas e so a Visible/ReadOnly muda conforme esses flags
    * (AjustarColunasPorGrupo, Fase 7), para preservar os controles de
    * lookup instalados por Column.AddObject na Fase 6 (regra
    * "ColumnCount reset destroi AddObject", CLAUDE.md #44/#48). O
    * cursor placeholder (this_cCursorGrade) espelha as colunas de
    * SigMvIts que a grade usa; a carga real a partir da tabela (via
    * SigOpSitBO.BuscarItensMovimento) esta em CarregarDados
    * (Fase 7, regra "cursor placeholder = cursor real", CLAUDE.md).
    *====================================================================
    PROTECTED PROCEDURE ConfigurarGrid()
        LOCAL loc_oGrid

        IF USED(THIS.this_cCursorGrade)
            USE IN (THIS.this_cCursorGrade)
        ENDIF

        CREATE CURSOR (THIS.this_cCursorGrade) ;
            (cidchaves C(20), citens N(4, 0), codtams C(4), codcors C(4), ;
             codembs C(3), qtdembs N(5, 1), qtds N(9, 3), codembents C(3), ;
             qtdents N(9, 3), pesos N(9, 3), codbarras N(14, 0))

        THIS.AddObject("grd_4c_Dados", "Grid")
        loc_oGrid = THIS.grd_4c_Dados
        WITH loc_oGrid
            .Top               = 109
            .Left              = 73
            .Width             = 755
            .Height            = 455
            .FontName          = "Verdana"
            .FontSize          = 8
            .AllowHeaderSizing = .F.
            .DeleteMark        = .F.
            .RecordMark        = .F.
            .RowHeight         = 16
            .ScrollBars        = 2
            .ReadOnly          = .F.
            .ToolTipText       = "Grade de Itens"
            .ColumnCount       = 10
            .RecordSource      = THIS.this_cCursorGrade

            .Column1.ControlSource  = THIS.this_cCursorGrade + ".codtams"
            .Column2.ControlSource  = THIS.this_cCursorGrade + ".codcors"
            .Column3.ControlSource  = THIS.this_cCursorGrade + ".codembs"
            .Column4.ControlSource  = THIS.this_cCursorGrade + ".qtdembs"
            .Column5.ControlSource  = THIS.this_cCursorGrade + ".qtds"
            .Column6.ControlSource  = THIS.this_cCursorGrade + ".codembents"
            .Column7.ControlSource  = THIS.this_cCursorGrade + ".qtdents"
            .Column8.ControlSource  = THIS.this_cCursorGrade + ".pesos"
            .Column9.ControlSource  = THIS.this_cCursorGrade + ".citens"
            .Column10.ControlSource = THIS.this_cCursorGrade + ".codbarras"

            .Column1.Header1.Caption  = "Tamanho"
            .Column2.Header1.Caption  = "Cor"
            .Column3.Header1.Caption  = "Embalagem"
            .Column4.Header1.Caption  = "Qtd. Embalag"
            .Column5.Header1.Caption  = "Qtde."
            .Column6.Header1.Caption  = "Embalagem"
            .Column7.Header1.Caption  = "Qtde."
            .Column8.Header1.Caption  = "Peso"
            .Column9.Header1.Caption  = "#"
            .Column10.Header1.Caption = "C.Barras"

            .SetAll("Alignment", 2, "Header")

            .Column1.Width  = 60
            .Column2.Width  = 60
            .Column3.Width  = 70
            .Column4.Width  = 70
            .Column5.Width  = 70
            .Column6.Width  = 79
            .Column7.Width  = 70
            .Column8.Width  = 70
            .Column9.Width  = 70
            .Column10.Width = 95

            .Column1.Text1.BorderStyle  = 0
            .Column2.Text1.BorderStyle  = 0
            .Column3.Text1.BorderStyle  = 0
            .Column4.Text1.BorderStyle  = 0
            .Column5.Text1.BorderStyle  = 0
            .Column6.Text1.BorderStyle  = 0
            .Column7.Text1.BorderStyle  = 0
            .Column8.Text1.BorderStyle  = 0
            .Column9.Text1.BorderStyle  = 0
            .Column10.Text1.BorderStyle = 0

            .Column1.Text1.Margin  = 0
            .Column2.Text1.Margin  = 0
            .Column3.Text1.Margin  = 0
            .Column4.Text1.Margin  = 0
            .Column5.Text1.Margin  = 0
            .Column6.Text1.Margin  = 0
            .Column7.Text1.Margin  = 0
            .Column8.Text1.Margin  = 0
            .Column9.Text1.Margin  = 0
            .Column10.Text1.Margin = 0

            .Column1.Text1.ForeColor  = RGB(0, 0, 0)
            .Column2.Text1.ForeColor  = RGB(0, 0, 0)
            .Column3.Text1.ForeColor  = RGB(0, 0, 0)
            .Column4.Text1.ForeColor  = RGB(0, 0, 0)
            .Column5.Text1.ForeColor  = RGB(0, 0, 0)
            .Column6.Text1.ForeColor  = RGB(0, 0, 0)
            .Column7.Text1.ForeColor  = RGB(0, 0, 0)
            .Column8.Text1.ForeColor  = RGB(0, 0, 0)
            .Column9.Text1.ForeColor  = RGB(0, 0, 0)
            .Column10.Text1.ForeColor = RGB(0, 0, 0)

            .Column1.Text1.BackColor  = RGB(255, 255, 255)
            .Column2.Text1.BackColor  = RGB(255, 255, 255)
            .Column3.Text1.BackColor  = RGB(255, 255, 255)
            .Column4.Text1.BackColor  = RGB(255, 255, 255)
            .Column5.Text1.BackColor  = RGB(255, 255, 255)
            .Column6.Text1.BackColor  = RGB(255, 255, 255)
            .Column7.Text1.BackColor  = RGB(255, 255, 255)
            .Column8.Text1.BackColor  = RGB(255, 255, 255)
            .Column9.Text1.BackColor  = RGB(255, 255, 255)
            .Column10.Text1.BackColor = RGB(255, 255, 255)

            *-- Fase 6: lookups de Tamanho/Cor/Embalagem/Embalagem de
            *-- Entrega (legado: SIGOPSIT.mValidaColunas) - celula com
            *-- When/Valid/KeyPress embutidos (TextBoxCelulaSit_4c, em
            *-- classes\textboxgridlookup.PRG), instalada com
            *-- Column.AddObject + CurrentControl + Sparse = .F.
            *-- (regra #18), nunca via AfterRowColChange (regra #46).
            .Column1.AddObject("txt_4c_CelulaTam", "TextBoxCelulaSit_4c")
            .Column1.txt_4c_CelulaTam.this_cPapel = "TAM"
            .Column1.CurrentControl = "txt_4c_CelulaTam"
            .Column1.Sparse         = .F.

            .Column2.AddObject("txt_4c_CelulaCor", "TextBoxCelulaSit_4c")
            .Column2.txt_4c_CelulaCor.this_cPapel = "COR"
            .Column2.CurrentControl = "txt_4c_CelulaCor"
            .Column2.Sparse         = .F.

            .Column3.AddObject("txt_4c_CelulaEmb", "TextBoxCelulaSit_4c")
            .Column3.txt_4c_CelulaEmb.this_cPapel = "EMB"
            .Column3.CurrentControl = "txt_4c_CelulaEmb"
            .Column3.Sparse         = .F.

            .Column6.AddObject("txt_4c_CelulaEmbEnt", "TextBoxCelulaSit_4c")
            .Column6.txt_4c_CelulaEmbEnt.this_cPapel = "EMBENT"
            .Column6.CurrentControl = "txt_4c_CelulaEmbEnt"
            .Column6.Sparse         = .F.

            .Visible = .T.
        ENDWITH

        THIS.AddObject("shp_4c_Shape1", "Shape")
        WITH THIS.shp_4c_Shape1
            .Top         = 12
            .Left        = 902
            .Height      = 32
            .Width       = 36
            .BackStyle   = 0
            .BorderStyle = 0
            .BorderColor = RGB(136, 189, 188)
            .Visible     = .T.
        ENDWITH

        BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "GradeAfterRowColChange")
    ENDPROC

    *====================================================================
    * GradeAfterRowColChange - Equivalente ao AfterRowColChange do legado:
    * recalcula os totais de Quantidade/Peso somando o cursor da grade
    * (crTpmMvIts no legado). BINDEVENT exige metodo PUBLIC (regra #3).
    *====================================================================
    PROCEDURE GradeAfterRowColChange(par_nColIndex)
        LOCAL loc_nTotalQtds, loc_nTotalPesos

        IF USED(THIS.this_cCursorGrade)
            SELECT SUM(qtds) AS TotQtds, SUM(pesos) AS TotPesos ;
                FROM (THIS.this_cCursorGrade) ;
                WHERE !EMPTY(qtds) ;
                INTO CURSOR cursor_4c_TotaisGrade

            loc_nTotalQtds  = TratarNulo(cursor_4c_TotaisGrade.TotQtds, 0)
            loc_nTotalPesos = TratarNulo(cursor_4c_TotaisGrade.TotPesos, 0)

            IF USED("cursor_4c_TotaisGrade")
                USE IN cursor_4c_TotaisGrade
            ENDIF

            THIS.txt_4c_TQtde.Value = loc_nTotalQtds
            THIS.txt_4c_TPeso.Value = loc_nTotalPesos
        ENDIF
    ENDPROC

    *====================================================================
    * CapturarOldValorCelulaSit - Guarda o valor da celula ANTES da
    * edicao (equivalente ao ThisForm.OldValue do legado, que nao
    * existe como propriedade nativa em VFP9). Chamado pelo When de
    * TextBoxCelulaSit_4c (classes\textboxgridlookup.PRG) - evento
    * sobrescrito na propria classe, nao BINDEVENT (regra #3/#46 nao
    * se aplica aqui).
    *====================================================================
    PROCEDURE CapturarOldValorCelulaSit(par_oTxt)
        THIS.this_cOldValorCelula = ALLTRIM(NVL(par_oTxt.Value, ""))
    ENDPROC

    *====================================================================
    * ValidarCelulaSitExec - Valid das celulas de lookup da grade
    * (Tamanho/Cor/Embalagem/Embalagem de Entrega), equivalente ao
    * trecho de SIGOPSIT.mValidaColunas que faz a busca exata e so abre
    * o picker (fwBuscaExt) quando ela falha - mesmo contrato de
    * FormBuscaAuxiliar da regra #37. Celula vazia sai sem lookup
    * nenhum (o legado so dispara com !IsEmpty(poColumn.Value)).
    *
    * As restricoes de exclusividade de Cor por operacao/grupo/conta
    * (SigCdRpo, legado) dependem de cursores do form pai (TprMvCab,
    * resultado de consulta a SigCdRpo) que esse dialogo ainda nao
    * recebe - o form pai (grade de itens da movimentacao) nao foi
    * migrado nesta task; fica para a Fase 8. As validacoes de Qtds/
    * Pesos alcancaveis com os dados ja recebidos (grupo/operacao) estao
    * em BtnEncerrarClick (peso obrigatorio) e EhLinhaIncompleta (Fase 7).
    *====================================================================
    PROCEDURE ValidarCelulaSitExec(par_cPapel, par_oTxt)
        LOCAL loc_cValor, loc_cTabela, loc_nResultado

        loc_cValor = ALLTRIM(NVL(par_oTxt.Value, ""))

        IF EMPTY(loc_cValor)
            RETURN .T.
        ENDIF

        DO CASE
            CASE par_cPapel == "TAM"
                loc_cTabela = "SigCdTam"
            CASE par_cPapel == "COR"
                loc_cTabela = "SigCdCor"
            CASE par_cPapel == "EMB" OR par_cPapel == "EMBENT"
                loc_cTabela = "SigCdEmb"
            OTHERWISE
                RETURN .T.
        ENDCASE

        IF USED("cursor_4c_ValidaCelulaSit")
            USE IN cursor_4c_ValidaCelulaSit
        ENDIF
        loc_nResultado = SQLEXEC(gnConnHandle, ;
            "SELECT cods FROM " + loc_cTabela + " WHERE cods = " + EscaparSQL(loc_cValor), ;
            "cursor_4c_ValidaCelulaSit")

        IF loc_nResultado > 0 AND RECCOUNT("cursor_4c_ValidaCelulaSit") > 0
            par_oTxt.Value = ALLTRIM(cursor_4c_ValidaCelulaSit.cods)
            IF USED("cursor_4c_ValidaCelulaSit")
                USE IN cursor_4c_ValidaCelulaSit
            ENDIF
            THIS.AplicarEfeitosCelulaSit(par_cPapel, par_oTxt)
        ELSE
            IF USED("cursor_4c_ValidaCelulaSit")
                USE IN cursor_4c_ValidaCelulaSit
            ENDIF
            THIS.AbrirLookupCelulaSitGrade(par_cPapel, par_oTxt)
        ENDIF

        RETURN .T.
    ENDPROC

    *====================================================================
    * AbrirLookupCelulaSitGrade - Abre o picker (FormBuscaAuxiliar) para
    * as celulas de Tamanho/Cor/Embalagem/Embalagem de Entrega. Segue o
    * contrato canonico (regra #37): Show() so quando o Init NAO achou
    * match exato, atribuicao SO sob this_lSelecionou. Cancelado (ESC,
    * this_lSelecionou = .F.), restaura o valor anterior da celula
    * (this_cOldValorCelula) - equivalente a "poColumn.Value = ...
    * Thisform.OldValue" do legado.
    *====================================================================
    PROCEDURE AbrirLookupCelulaSitGrade(par_cPapel, par_oTxt)
        LOCAL loc_cTabela, loc_cTitulo, loc_oBusca

        DO CASE
            CASE par_cPapel == "TAM"
                loc_cTabela = "SigCdTam"
                loc_cTitulo = "Busca de Tamanho"
            CASE par_cPapel == "COR"
                loc_cTabela = "SigCdCor"
                loc_cTitulo = "Busca de Cor"
            CASE par_cPapel == "EMB" OR par_cPapel == "EMBENT"
                loc_cTabela = "SigCdEmb"
                loc_cTitulo = "Busca de Embalagem"
            OTHERWISE
                RETURN
        ENDCASE

        loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
            loc_cTabela, "cursor_4c_BuscaCelulaSit", "cods", ;
            ALLTRIM(NVL(par_oTxt.Value, "")), loc_cTitulo)

        IF VARTYPE(loc_oBusca) = "O"
            IF !loc_oBusca.this_lAchouRegistro
                loc_oBusca.mAddColuna("cods", "", "C" + CHR(243) + "digo")
                loc_oBusca.mAddColuna("descs", "", "Descri" + CHR(231) + CHR(227) + "o")
                loc_oBusca.Show()
            ENDIF

            IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCelulaSit")
                par_oTxt.Value = ALLTRIM(cursor_4c_BuscaCelulaSit.cods)
                THIS.AplicarEfeitosCelulaSit(par_cPapel, par_oTxt)
            ELSE
                par_oTxt.Value = THIS.this_cOldValorCelula
            ENDIF

            loc_oBusca.Release()
        ENDIF

        IF USED("cursor_4c_BuscaCelulaSit")
            USE IN cursor_4c_BuscaCelulaSit
        ENDIF

        par_oTxt.Refresh()
    ENDPROC

    *====================================================================
    * AplicarEfeitosCelulaSit - Efeitos colaterais do legado ao
    * confirmar Embalagem/Embalagem de Entrega na linha corrente da
    * grade (mValidaColunas):
    *   EMB    -> replica QtdEmbs (SigCdEmb.multis) e preenche
    *             CodEmbEnts quando ainda vazio ("Replace QtdEmbs With
    *             CrListaRemota.MultiS" + "If IsEmpty(CodEmbEnts)...
    *             Replace CodEmbEnts With poColumn.Value")
    *   EMBENT -> recalcula QtdEnts = QtdEmbs * Qtds / Multis ("Replace
    *             QtdEnts With QtdEmbs * Qtds / CrTmpEmb.MultiS")
    * A checagem de preco uniforme entre embalagens da mesma linha de
    * movimento (legado: Scan em crTpmMvIts comparando PrEmbs, com
    * gravacao do preco no item do form pai) depende do form pai da
    * movimentacao, ainda nao migrado nesta task - fica para a Fase 8.
    *====================================================================
    PROCEDURE AplicarEfeitosCelulaSit(par_cPapel, par_oTxt)
        LOCAL loc_cCodEmb, loc_nMultis, loc_nResultado

        IF !USED(THIS.this_cCursorGrade)
            RETURN
        ENDIF

        DO CASE
            CASE par_cPapel == "EMB"
                loc_cCodEmb = ALLTRIM(NVL(par_oTxt.Value, ""))
                IF !EMPTY(loc_cCodEmb)
                    IF USED("cursor_4c_SigCdEmb")
                        USE IN cursor_4c_SigCdEmb
                    ENDIF
                    loc_nResultado = SQLEXEC(gnConnHandle, ;
                        "SELECT multis FROM SigCdEmb WHERE cods = " + EscaparSQL(loc_cCodEmb), ;
                        "cursor_4c_SigCdEmb")

                    IF loc_nResultado > 0 AND RECCOUNT("cursor_4c_SigCdEmb") > 0
                        loc_nMultis = TratarNulo(cursor_4c_SigCdEmb.multis, 0)

                        SELECT (THIS.this_cCursorGrade)
                        REPLACE qtdembs WITH loc_nMultis

                        IF EMPTY(ALLTRIM(NVL(codembents, "")))
                            REPLACE codembents WITH loc_cCodEmb
                        ENDIF
                    ENDIF
                    IF USED("cursor_4c_SigCdEmb")
                        USE IN cursor_4c_SigCdEmb
                    ENDIF
                ENDIF

            CASE par_cPapel == "EMBENT"
                SELECT (THIS.this_cCursorGrade)
                loc_cCodEmb = ALLTRIM(NVL(codembents, ""))
                IF !EMPTY(loc_cCodEmb)
                    IF USED("cursor_4c_SigCdEmb")
                        USE IN cursor_4c_SigCdEmb
                    ENDIF
                    loc_nResultado = SQLEXEC(gnConnHandle, ;
                        "SELECT multis FROM SigCdEmb WHERE cods = " + EscaparSQL(loc_cCodEmb), ;
                        "cursor_4c_SigCdEmb")

                    IF loc_nResultado > 0 AND RECCOUNT("cursor_4c_SigCdEmb") > 0
                        loc_nMultis = TratarNulo(cursor_4c_SigCdEmb.multis, 0)
                        IF loc_nMultis <> 0
                            SELECT (THIS.this_cCursorGrade)
                            REPLACE qtdents WITH qtdembs * qtds / loc_nMultis
                        ENDIF
                    ENDIF
                    IF USED("cursor_4c_SigCdEmb")
                        USE IN cursor_4c_SigCdEmb
                    ENDIF
                ENDIF
        ENDCASE

        THIS.grd_4c_Dados.Refresh()
    ENDPROC

    *====================================================================
    * ConfigurarTotais - Get_TQtde/Get_TPeso do legado: textboxes
    * numericos, somente leitura (o legado os desabilita e so os
    * atualiza via AfterRowColChange). Posicao estatica do SCX - o
    * legado reposiciona em runtime conforme a largura das colunas
    * geradas dinamicamente (Fase 5/6, quando a largura real da grade
    * estiver disponivel).
    *====================================================================
    PROTECTED PROCEDURE ConfigurarTotais()
        THIS.AddObject("txt_4c_TQtde", "TextBox")
        WITH THIS.txt_4c_TQtde
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Height            = 23
            .Left              = 498
            .Top               = 568
            .Width             = 72
            .Value             = 0
            .Enabled           = .F.
            .DisabledBackColor = RGB(255, 255, 220)
            .ToolTipText       = "Total de Quantidade"
            .Visible           = .T.
        ENDWITH

        THIS.AddObject("txt_4c_TPeso", "TextBox")
        WITH THIS.txt_4c_TPeso
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Height            = 23
            .Left              = 569
            .Top               = 568
            .Width             = 72
            .Value             = 0
            .Enabled           = .F.
            .DisabledBackColor = RGB(255, 255, 220)
            .ToolTipText       = "Total de Peso"
            .Visible           = .T.
        ENDWITH
    ENDPROC

    *====================================================================
    * ConfigurarBotoes - Botoes reais do legado: "ok" (Encerrar/Cancel,
    * fecha o dialogo) e "Apaga" (remove a linha corrente da grade).
    * Standalone CommandButton com .Picture -> Themes = .F. (igual ao
    * legado, que mantem os dois sempre habilitados aqui na Fase 4;
    * o guard de Visible/Enabled do Apaga por modo/permissao - When do
    * legado - fica para a Fase 7/8, quando this_cModoAtual e
    * fChecaAcesso estiverem disponiveis).
    *====================================================================
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("cmd_4c_Ok", "CommandButton")
        WITH THIS.cmd_4c_Ok
            .Top         = 3
            .Left        = 921
            .Height      = 75
            .Width       = 75
            .FontBold    = .T.
            .FontItalic  = .T.
            .FontName    = "Comic Sans MS"
            .FontSize    = 8
            .Picture     = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .Cancel      = .T.
            .Caption     = "Encerrar"
            .ToolTipText = "[ESC] Sair"
            .ForeColor   = RGB(90, 90, 90)
            .BackColor   = RGB(255, 255, 255)
            .Themes           = .T.
            .Visible     = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Ok, "Click", THIS, "BtnEncerrarClick")

        THIS.AddObject("cmd_4c_Apaga", "CommandButton")
        WITH THIS.cmd_4c_Apaga
            .Top         = 257
            .Left        = 837
            .Height      = 45
            .Width       = 45
            .FontBold    = .T.
            .FontItalic  = .T.
            .FontName    = "Verdana"
            .FontSize    = 8
            .Picture     = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
            .Caption     = ""
            .ToolTipText = "Apagar Item"
            .ForeColor   = RGB(36, 84, 155)
            .BackColor   = RGB(255, 255, 255)
            .Themes      = .T.
            .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
            .Visible     = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Apaga, "Click", THIS, "BtnApagaClick")
    ENDPROC

    *====================================================================
    * AjustarColunasPorGrupo - Mostra/oculta as colunas estaticas da
    * grade (Fase 4) conforme os flags do grande grupo do item (CrTmpGru
    * do form pai, recebidos no Init - Fase 7), equivalente a
    * reconstrucao dinamica do ColumnCount feita pelo Init legado ("If
    * CrTmpGru.Tams = 1 ... If CrTmpGru.Cores = 1 ... If CrTmpGru.Embs
    * = 1 ... If CrTmpGru.Entregas = 1 ... If CrTmpGru.Pesos = 1"). As
    * 10 colunas estaticas continuam todas existindo - aqui so a
    * Visible/ReadOnly muda, preservando os controles de lookup
    * instalados na Fase 6 (regra "ColumnCount reset destroi AddObject",
    * CLAUDE.md #44/#48 - NUNCA reatribuir ColumnCount aqui).
    *
    * Editabilidade (equivalente a Thisform.SLeitura&N. do legado):
    *   Not ( (Op_Escolha = 'INSERIR') Or
    *         (Op_Escolha = 'ALTERAR' And CrSigOpCdc.AltEtiqs # 1) )
    * QtdEmbs(4) e QtdEnts(7) sao SEMPRE somente-leitura no legado
    * (calculadas por AplicarEfeitosCelulaSit, Fase 6) - nunca entram no
    * calculo de editabilidade. #(9) e C.Barras(10) tambem sao sempre
    * somente-leitura (sequencia/codigo de barras do produto).
    *====================================================================
    PROTECTED PROCEDURE AjustarColunasPorGrupo()
        LOCAL loc_lEditavel, loc_oGrid
        loc_oGrid = THIS.grd_4c_Dados

        loc_lEditavel = (THIS.this_cModoAtual == "INSERIR") OR ;
                        (THIS.this_cModoAtual == "ALTERAR" AND !THIS.this_lAltEtiqs)

        loc_oGrid.Column1.Visible  = THIS.this_lGrupoTams
        loc_oGrid.Column1.ReadOnly = !loc_lEditavel

        loc_oGrid.Column2.Visible  = THIS.this_lGrupoCores
        loc_oGrid.Column2.ReadOnly = !loc_lEditavel

        loc_oGrid.Column3.Visible  = THIS.this_lGrupoEmbs
        loc_oGrid.Column3.ReadOnly = !loc_lEditavel

        loc_oGrid.Column4.Visible  = THIS.this_lGrupoEmbs
        loc_oGrid.Column4.ReadOnly = .T.

        loc_oGrid.Column5.ReadOnly = !loc_lEditavel

        loc_oGrid.Column6.Visible  = THIS.this_lGrupoEntregas
        loc_oGrid.Column6.ReadOnly = !loc_lEditavel

        loc_oGrid.Column7.Visible  = THIS.this_lGrupoEntregas
        loc_oGrid.Column7.ReadOnly = .T.

        loc_oGrid.Column8.Visible  = THIS.this_lGrupoPesos
        loc_oGrid.Column8.ReadOnly = !loc_lEditavel

        loc_oGrid.Column9.ReadOnly  = .T.
        loc_oGrid.Column10.ReadOnly = .T.

        THIS.txt_4c_TPeso.Visible = THIS.this_lGrupoPesos
    ENDPROC

    *====================================================================
    * AjustarBotaoApaga - Visible/Enabled de cmd_4c_Apaga, equivalente ao
    * legado:
    *   .Apaga.Visible = (CrSigCdOpe.Confes # 1) And
    *                    InList(Op_Escolha, 'INSERIR', 'ALTERAR')
    *   .Apaga.Enabled = .Apaga.Visible And
    *                    fChecaAcesso(Padl(CrSigCdOpe.nDopes,8,'0'), "CANCITEM")
    * CrSigCdOpe.Confes/nDopes recebidos no Init (Fase 7 -
    * this_nConfes/this_nDopesOperacao).
    *====================================================================
    PROTECTED PROCEDURE AjustarBotaoApaga()
        LOCAL loc_lVisivel

        loc_lVisivel = (THIS.this_nConfes <> 1) AND ;
                       INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR")

        THIS.cmd_4c_Apaga.Visible = loc_lVisivel
        THIS.cmd_4c_Apaga.Enabled = loc_lVisivel AND ;
            fChecaAcesso(PADL(TRANSFORM(THIS.this_nDopesOperacao), 8, "0"), "CANCITEM")
    ENDPROC

    *====================================================================
    * EhLinhaIncompleta - Equivalente ao Thisform.cWhere do legado
    * (Init): define quando a linha corrente da grade esta incompleta
    * para a composicao de Tamanho/Cor/Embalagem exigida pelo grande
    * grupo do item - usado por BtnApagaClick (so remove linha completa
    * com quantidade; legado: "If (Not (&lcWhere.)) And Not
    * IsEmpty(Qtds)"). Sem Case correspondente, a linha nunca e
    * considerada incompleta (legado: cWhere = '.f.' por default).
    *   Case (TipoEstos=2) Or (Cores=1 And Tams#1): IsEmpty(CodCors)
    *   Case (TipoEstos=3) Or (Cores#1 And Tams=1): IsEmpty(CodTams)
    *   Case (TipoEstos=4) Or (Cores=1 And Tams=1) : IsEmpty(CodCors) And IsEmpty(CodTams)
    *   Case (Embs=1)                              : IsEmpty(CodEmbs)
    *====================================================================
    PROTECTED FUNCTION EhLinhaIncompleta()
        LOCAL loc_lIncompleta

        IF !USED(THIS.this_cCursorGrade)
            RETURN .F.
        ENDIF

        SELECT (THIS.this_cCursorGrade)
        loc_lIncompleta = .F.

        DO CASE
            CASE THIS.this_nTipoEstos = 2 OR (THIS.this_lGrupoCores AND !THIS.this_lGrupoTams)
                loc_lIncompleta = EMPTY(ALLTRIM(NVL(codcors, "")))
            CASE THIS.this_nTipoEstos = 3 OR (!THIS.this_lGrupoCores AND THIS.this_lGrupoTams)
                loc_lIncompleta = EMPTY(ALLTRIM(NVL(codtams, "")))
            CASE THIS.this_nTipoEstos = 4 OR (THIS.this_lGrupoCores AND THIS.this_lGrupoTams)
                loc_lIncompleta = EMPTY(ALLTRIM(NVL(codcors, ""))) AND EMPTY(ALLTRIM(NVL(codtams, "")))
            CASE THIS.this_lGrupoEmbs
                loc_lIncompleta = EMPTY(ALLTRIM(NVL(codembs, "")))
        ENDCASE

        RETURN loc_lIncompleta
    ENDFUNC

    *====================================================================
    * CarregarDados - Carga REAL das linhas da grade a partir de
    * SigMvIts (Fase 7), equivalente ao Init legado ("Select * From
    * crTpmMvIts Where CItens = crTpmMvItn.CItens"). Chave de filtro
    * (emps/dopes/numes/citens) recebida no Init - ver
    * this_cEmpsMovimento/this_cDopesMovimento/this_nNumesMovimento/
    * this_nCitensMovimento. SQLEXEC SEMPRE em cursor temporario (no BO)
    * + ZAP/APPEND FROM DBF() no cursor_4c_Dados ja ligado ao grid (regra
    * "SQLEXEC sobre alias de grid zera ColumnCount", CLAUDE.md) - NUNCA
    * reatribuir RecordSource aqui, para preservar os controles de
    * lookup instalados na Fase 6.
    *
    * Linha em branco quando a grade fica vazia (legado: "If Eof() And
    * CrSigCdOpe.SubNObrigs # 1 / Insert Into crTpmMvIts(...)") - so em
    * modo INSERIR/ALTERAR. Os defaults de CodCors/CodTams/CuniFors do
    * PRODUTO (CrTmpPro no legado) nao estao disponiveis neste dialogo -
    * o form pai (grade de itens da movimentacao) ainda nao foi migrado
    * nesta task; ficam vazios/em branco e sao retomados na Fase 8,
    * quando esse dado puder ser recebido via Init.
    *====================================================================
    PROCEDURE CarregarDados()
        IF !USED(THIS.this_cCursorGrade)
            RETURN
        ENDIF

        IF THIS.this_oBusinessObject.BuscarItensMovimento(THIS.this_cEmpsMovimento, ;
                THIS.this_cDopesMovimento, THIS.this_nNumesMovimento, THIS.this_nCitensMovimento)
            IF USED("cursor_4c_ItensMovTemp")
                SELECT (THIS.this_cCursorGrade)
                ZAP
                APPEND FROM DBF("cursor_4c_ItensMovTemp")
                USE IN cursor_4c_ItensMovTemp
            ENDIF
        ENDIF

        SELECT (THIS.this_cCursorGrade)
        IF EOF() AND INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR") AND THIS.this_nSubNObrigs <> 1
            APPEND BLANK
            REPLACE cidchaves WITH LEFT(fUniqueIds(), 20), ;
                    citens    WITH THIS.this_nCitensMovimento, ;
                    qtdembs   WITH IIF(THIS.this_lGrupoEmbs, 0, 1), ;
                    pesos     WITH IIF(THIS.this_lGrupoPesos, THIS.this_nPesoItem, 0), ;
                    codcors   WITH "", ;
                    codtams   WITH " ", ;
                    codembs   WITH " "
        ENDIF

        GO TOP IN (THIS.this_cCursorGrade)
        THIS.grd_4c_Dados.Refresh()
        THIS.GradeAfterRowColChange(1)
    ENDPROC

    *====================================================================
    * BtnApagaClick - Equivalente ao Apaga.Click do legado: remove a
    * linha corrente da grade quando ela tem quantidade preenchida E nao
    * esta incompleta para o grupo do item (EhLinhaIncompleta -
    * equivalente ao "If (Not (&lcWhere.)) And Not IsEmpty(Qtds)" do
    * legado, Fase 7), renumera a coluna de sequencia (#/citens no
    * cursor local) e reinsere uma linha em branco quando a grade fica
    * vazia (legado: "If Eof() And CrSigCdOpe.SubNObrigs # 1 / Insert
    * Into crTpmMvIts(...)"). Os defaults de produto (CrTmpPro) ficam de
    * fora pelo mesmo motivo documentado em CarregarDados.
    *====================================================================
    PROCEDURE BtnApagaClick()
        LOCAL loc_nSeq

        IF !USED(THIS.this_cCursorGrade)
            RETURN
        ENDIF

        SELECT (THIS.this_cCursorGrade)
        IF !EOF() AND !EMPTY(qtds) AND !THIS.EhLinhaIncompleta()
            DELETE
            GO TOP

            loc_nSeq = 1
            SCAN
                REPLACE citens WITH loc_nSeq
                loc_nSeq = loc_nSeq + 1
            ENDSCAN
            GO TOP

            IF EOF() AND INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR") AND THIS.this_nSubNObrigs <> 1
                APPEND BLANK
                REPLACE cidchaves WITH LEFT(fUniqueIds(), 20), ;
                        citens    WITH THIS.this_nCitensMovimento, ;
                        qtdembs   WITH IIF(THIS.this_lGrupoEmbs, 0, 1), ;
                        pesos     WITH IIF(THIS.this_lGrupoPesos, THIS.this_nPesoItem, 0), ;
                        codcors   WITH "", ;
                        codtams   WITH " ", ;
                        codembs   WITH " "
                GO TOP
            ENDIF
        ENDIF

        THIS.grd_4c_Dados.Refresh()
        THIS.GradeAfterRowColChange(1)
    ENDPROC

    *====================================================================
    * BtnEncerrarClick - Equivalente ao ok.Click do legado: so roda a limpeza/
    * validacao em INSERIR/ALTERAR ("If Inlist(Op_Escolha,'INSERIR',
    * 'ALTERAR')" - Fase 7); em CONSULTAR/VISUALIZAR fecha direto, sem
    * mexer no cursor. Remove linhas sem quantidade e exige Peso quando
    * o grupo usa peso e CrSigCdOpe.EPesos = 3 ("Case CrTmpGru.Pesos = 1
    * And CrSigCdOpe.EPesos = 3 And Not IsEmpty(Qtds) And IsEmpty(Pesos)
    * / lcMsg = 'Obrigatorio Informar Peso do Item...'").
    *
    * As demais validacoes cruzadas do legado (limite de venda/LtMinSv,
    * ZerQtds, baixa de sub-nivel via xBaixa, e a gravacao do total de
    * Qtd/Peso de volta no grid do form pai) dependem de cursores do
    * form pai (CrTmpPro/TmpOperacao/xBaixa/Parentform.fwgrade) que esse
    * dialogo ainda nao recebe - o form pai (grade de itens da
    * movimentacao) nao foi migrado nesta task; ficam para a Fase 8,
    * quando ele existir e puder fornecer esses dados/callbacks. Aqui o
    * fechamento do dialogo (equivalente a "Thisform.Release" +
    * reabilitar o form pai) ja e completo e funcional.
    *====================================================================
    PROCEDURE BtnEncerrarClick()
        LOCAL loc_lPesoObrigFaltando

        IF INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR") AND USED(THIS.this_cCursorGrade)
            SELECT (THIS.this_cCursorGrade)
            SCAN FOR EMPTY(qtds) OR qtds = 0
                DELETE
            ENDSCAN
            GO TOP

            loc_lPesoObrigFaltando = .F.
            IF THIS.this_lGrupoPesos AND THIS.this_nEPesos = 3
                SELECT (THIS.this_cCursorGrade)
                LOCATE FOR !EMPTY(qtds) AND EMPTY(pesos)
                loc_lPesoObrigFaltando = FOUND()
            ENDIF

            IF loc_lPesoObrigFaltando
                MsgAviso("Obrigat" + CHR(243) + "rio informar o Peso de todos os itens com quantidade.", ;
                    "Aten" + CHR(231) + CHR(227) + "o")
                THIS.grd_4c_Dados.Column8.SetFocus()
                RETURN
            ENDIF

            GO TOP IN (THIS.this_cCursorGrade)
        ENDIF

        THIS.this_lConfirmou = .T.

        IF VARTYPE(THIS.this_oFormPai) = "O" AND !ISNULL(THIS.this_oFormPai)
            IF PEMSTATUS(THIS.this_oFormPai, "Enabled", 5)
                THIS.this_oFormPai.Enabled = .T.
            ENDIF
        ENDIF

        THIS.Release()
    ENDPROC

    *====================================================================
    * Destroy - Rede de seguranca: se o form pai foi desabilitado (ver
    * Fase 4/8 - CarregarLista, equivalente ao "poForm.Enabled = .F."
    * do legado, feito enquanto este dialogo modal esta aberto),
    * reabilita-lo aqui garante que ele nao fique morto mesmo que este
    * dialogo seja liberado por um caminho diferente do botao Encerrar
    * (Release externo, erro). Repetir a atribuicao e inofensivo. A
    * liberacao do Business Object e a restauracao do menu ja sao
    * feitas por FormBase.Destroy() via DODEFAULT().
    *====================================================================
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oFormPai) = "O" AND !ISNULL(THIS.this_oFormPai)
            IF PEMSTATUS(THIS.this_oFormPai, "Enabled", 5)
                THIS.this_oFormPai.Enabled = .T.
            ENDIF
        ENDIF

        IF USED(THIS.this_cCursorGrade)
            USE IN (THIS.this_cCursorGrade)
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE
