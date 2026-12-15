# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 05d_validarCompletude
- Tentativa: 1/10
- Mensagem: Validacao de completude falhou. Procedures vazias/TODOs encontrados:
[FormSigIdRpr.prg] Indicador de pendencia: * digitando (e faria o valor pendente
[FormSigIdRpr.prg] Indicador de pendencia: * gravacao pendente

IMPORTANTE: Preencha TODAS as procedures vazias com codigo funcional REAL. NAO use TODO, FIXME, PLACEHOLDER ou comentarios de pendencia. Cada procedure deve ter implementacao completa.

## CONTEXTO DO ERRO


## ERROS COMUNS E SOLUCOES (Consultar CLAUDE.md)
- "Property PAGE1 is not found" -> Definir .PageCount ANTES de acessar .Page1
- "Property BACKCOLOR is not found" em PageFrame -> Remover BackColor do PageFrame, usar Page1.BackColor
- "RETURN/RETRY not allowed in TRY/CATCH" -> Usar variavel loc_lResultado e RETURN fora do TRY
- "Property ALLOWDELETE is not found" -> Grid VFP9 nao tem AllowDelete/AllowEdit/AllowAddNew
- "Property VISIBLE is not found" em Page -> Pages NAO tem .Visible, apenas PageFrame tem
- "Property ERASEPAGE is not found" -> PageFrame NAO tem ErasePage
- "Unknown member BUTTON1" -> OptionGroup: usar .Buttons(1) ao inves de .Button1
- "Property FONTNAME is not found" em OptionGroup -> OptionGroup NAO tem FontName/FontSize, definir nas Buttons(N)
- "Property FONTNAME is not found" em Grid -> SetAll("FontName",...,"Column") invalido, usar Grid.FontName diretamente
- "Alias XXX is not found" -> Criar cursor ANTES de definir ControlSource
- "Property THIS_CNOMETABELA is not found" -> Usar this_cTabela (nao this_cNomeTabela)
- "Property OBTERTODOS is not found" -> Usar Buscar("") (nao ObterTodos)
- "Property RELEASE is not found" -> Custom/BO NAO tem Release(), usar = .NULL.
- "Function argument value, type, or count is invalid" em FormParaBO -> Se TextBox.Value ja eh numerico, NAO usar VAL()
- "Unknown member PAGE1" apos WITH PageFrame -> Mover config das Pages para FORA do WITH block
- "PAGE1" ou "COLUMN1" apos .Name -> NUNCA usar .Name em Pages ou Columns (rename quebra TODAS as referencias .Page1/.Column1 no resto do codigo)
- BINDEVENT nao funciona -> Metodo deve ser PUBLIC (sem PROTECTED)
- "Incorrect syntax near" em SQL com EscaparSQL/FormatarDataSQL -> Estas funcoes JA INCLUEM aspas. NUNCA adicionar aspas extras: usar campo = " + EscaparSQL(val), NAO campo = '" + EscaparSQL(val) + "'"
- TIMEOUT sem mensagem de erro visivel -> Provavelmente dialog modal de erro travando VFP

## REGRAS OBRIGATORIAS
- Corrigir APENAS o erro indicado, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- NAO alterar nomes de tabelas/colunas do banco (PILAR 2)
- Manter nomenclatura padronizada _4c_ (PILAR 3)
- Strings SQL longas DEVEM ser quebradas com `+;` (continuation) a cada 3-4 campos - NUNCA numa unica linha
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.prg):
*==============================================================================
* FORMSIGIDRPR.PRG - Formulario Operacional: Conferencia e Reserva de Producao
* Tipo: OPERACIONAL (tela flat 514x342, SEM PageFrame)
* Migrado de SigIdRpr.SCX (objeto raiz SIGIDRPR, Class: form generico)
* Herda de: FormBase          BO: SigIdRprBO (Fases 1-2)
*
* Pilares:
*   UX   -> layout identico ao legado (514x342, TitleBar = 0, faixa cinza no
*           topo, grade de 2 colunas no centro, campo "Data :" no rodape e os
*           dois botoes - Processar / Encerrar - sobre a faixa)
*   BD   -> SigCdNec / SigCdOpd / SigCdPam / SigCdPac via SigIdRprBO
*   CODE -> arquitetura em camadas (FormBase / SigIdRprBO), nomes _4c_
*
* O QUE A TELA FAZ (legado): o usuario digita na grade uma ou mais operacoes
* de producao (TmpEnc: Dopps + Numps). Cada linha eh resolvida contra
* SigCdOpd (catalogo de operacoes - precisa ter Etiqs = 1) e contra SigCdNec
* (ordem de producao - precisa existir e ter Datas <= a data informada no
* campo "Data :"). O botao Processar descarta as linhas incompletas e abre o
* dialogo de conferencia por codigo de barras (Do Form SigPrCpr with ThisForm
* -> FormSIGPRCPR), que eh quem gera os documentos. Por isso esta tela nao
* grava documento nenhum: ela monta o CONTEXTO que o dialogo filho consome.
*
*------------------------------------------------------------------------------
* ESTRUTURA: o legado NAO tem PageFrame
*
*   A arvore de objetos do SCX pendura TODOS os controles direto na Form
*   (Parent: SIGIDRPR) - nao existe Page1(Lista)/Page2(Dados) nem PageFrame
*   nenhum. Por isso esta classe NAO tem metodo de montagem de PageFrame nem
*   de pagina de Lista/Dados, e nenhum objeto pgf_4c_*: criar um PageFrame que
*   o legado nao declara violaria o PILAR 1 e a regra "NUNCA inventar", e
*   criar o metodo vazio violaria a regra de completude.
*   A estrutura base desta tela eh a faixa de cabecalho (cntSombra do legado),
*   que eh o unico Container da arvore.
*
*   Ordem de criacao (regra #11): a faixa do cabecalho eh o PRIMEIRO AddObject
*   do form. Os dois botoes do legado ficam em Top = 3, ou seja DENTRO da area
*   da faixa (Top = 0..80), e so aparecem se forem criados DEPOIS dela.
*------------------------------------------------------------------------------
* ROTEIRO DAS FASES (nomes ja fixados em tasks\task864\mapeamento.json)
*   Fase 4 -> FEITA: grd_4c_Dados (GradeEncerra: ColumnCount = 2, Top 132,
*                               Left 137, 240x156, Arial 8, RowHeight 17,
*                               headers "Operacao"/"Numero" em Verdana 8
*                               ForeColor 36,84,155) + cmd_4c_Processar
*                               (Top 3, Left 361) e cmd_4c_Sair (Top 3,
*                               Left 436, Cancel = .T.), ambos criados DEPOIS
*                               do cabecalho, com os respectivos handlers
*                               (BtnProcessarClick / BtnSairClick) e o funil
*                               de carga/repintura CarregarDados
*   Fase 5 -> FEITA: lbl_4c_Label2 ("Data : ", Top 298, Left 141, 35x15,
*                               Tahoma 8, ForeColor 90,90,90) + txt_4c_Data
*                               (Get_Data: Top 295, Left 178, 80x23,
*                               SpecialEffect 1, Value = {}), criados em
*                               ConfigurarCampoData, mais o PAR DE FUNIS que
*                               substitui o "le ThisForm.Get_Data.Value ao
*                               vivo" do legado: CarregarDataConferencia
*                               (BO -> campo, equivale ao .Get_Data.Value =
*                               Datetime() do Init legado) e
*                               SincronizarDataConferencia (campo -> BO,
*                               chamado no LostFocus do campo e antes de toda
*                               validacao que compara datas)
*   Fase 6 -> FEITA: lookup das celulas da grade - os dois Valid do legado
*                               (GradeEncerra.Column1.Text1.Valid e
*                               Column2.Text1.Valid) em TextBoxOperacaoRpr_4c
*                               posto como CurrentControl das duas colunas
*                               (InstalarCelulasGrade), delegando a
*                               ValidarCelulaGrade -> ValidarCelulaOperacao /
*                               ValidarCelulaNumero; o browse fwBuscaSel do
*                               legado vira FormBuscaAuxiliar sobre o cursor de
*                               SigCdOpd ja populado pelo BO
*                               (AbrirLookupOperacao + ...Exec, com a guarda de
*                               reentrancia this_lEmLookup), mais
*                               GarantirLinhaEmBranco (Skip/Append Blank/
*                               {DnArrow}) e RepintarGrade
*   Fase 7 -> FEITA: eventos principais dos botoes - ver o bloco FASE 7
*                               logo abaixo
*   Fase 8/8 -> FEITA: consolidacao final - os funis canonicos
*                               FormParaBO / BOParaForm / CarregarLista /
*                               LimparCampos / HabilitarCampos (bloco FASE 8)
*------------------------------------------------------------------------------
* FASE 6: O QUE NAO FOI CRIADO, E POR QUE
*   - "ultimos 50% dos campos": nao sobrou campo. A arvore do SCX tem DOIS
*     controles de dados fora da grade (Label2 + Get_Data), ambos entregues na
*     Fase 5; o resto da captura desta tela acontece nas CELULAS da grade, que
*     eh o que esta fase implementa. Inventar campo que o legado nao declara
*     violaria o PILAR 1.
*   - cnt_4c_BotoesAcao com Salvar/Cancelar: esta tela NAO eh CRUD e nao tem
*     esses botoes. O legado declara exatamente dois CommandButton (Processar e
*     Sair/Encerrar), ja criados na Fase 4 como cmd_4c_Processar e cmd_4c_Sair
*     - e quem grava eh o dialogo de conferencia, nao esta tela. Criar
*     Salvar/Cancelar seria inventar controle inexistente e, pior, prometer uma
*     gravacao que nao existe aqui.
*------------------------------------------------------------------------------
* FASE 7: EVENTOS PRINCIPAIS DOS BOTOES
*
* OS QUATRO NOMES QUE O TEMPLATE PEDE NAO EXISTEM AQUI, E NAO PODEM EXISTIR
*   BtnIncluirClick / BtnAlterarClick / BtnVisualizarClick / BtnExcluirClick
*   sao a barra CRUD do frmcadastro. Este legado NAO TEM CRUD: o SCX herda de
*   "form" PURO (nao de frmcadastro), nao tem Grupo_Op, nao tem pcEscolha, nao
*   tem nenhum <Verbo>.Click e declara EXATAMENTE DOIS CommandButton - Processar
*   e Sair. Criar os quatro aqui seria INVENTAR botao que o legado nao tem
*   (viola o PILAR 1 e a regra "NUNCA inventar") ou gerar quatro metodos vazios
*   (proibido pela regra de completude). Os eventos de botao desta tela sao
*   BtnProcessarClick e BtnSairClick - nem poderia haver um terceiro.
*
* O QUE ESTA FASE ACRESCENTOU, por serem lacunas REAIS do caminho dos botoes:
*   - AbrirDialogoConferencia: funil unico do "ThisForm.Enabled = .f." +
*     "Do Form SigPrCpr with ThisForm". Alem de concentrar a abertura, ele
*     ESTABELECE O CONTRATO que faltava - passa ao dialogo filho o NOME do
*     cursor da grade (SIGPRCPRBO.this_cCursorOperacoes, o TmpEnc do legado),
*     que ate aqui so coincidia por os dois lados declararem o mesmo literal
*     default. E confere que o alias esta ABERTO NESTA sessao antes de
*     entregar o processamento: sem o cursor, o dialogo abriria vazio e CALADO
*     ("Nenhuma operacao selecionada para conferencia" fica na property de
*     mensagem do BO dele, nao na tela).
*   - FinalizarProcessamento: ponto UNICO de reset do estado que a abertura
*     liga (Enabled = .F. + as duas flags de conferencia em andamento), usado
*     pelo caminho de volta do Processar, pelo Encerrar e pelo Destroy. Quem
*     desabilita tem de reabilitar no FUNIL, nao no botao que entra
*     (CLAUDE.md #40) - e nesta tela ficar com Enabled = .F. eh terminal,
*     porque TitleBar = 0 / ControlBox = .F. / Closable = .F. nao deixam
*     NENHUMA outra saida: desabilitado, nem o Encerrar responde.
*   - InstalarCelulasGrade: o .Value das celulas passou a ser atribuido SO na
*     CRIACAO. Este metodo roda em TODO CarregarDados (o revinculo reseta
*     CurrentControl/Sparse), e nessa passada o ControlSource da coluna ja esta
*     ligado - entao ".Value = 0" / "= '' " na celula, que eh o CurrentControl,
*     GRAVA no cursor e apaga a coluna da LINHA CORRENTE, sem erro e sem log.
*     Consequencia medida no VFP9 em 2026-12-14: com UMA operacao digitada,
*     ContarOperacoesValidas caia de 1 para 0 exatamente no CarregarDados que o
*     Processar faz logo depois de RemoverLinhasIncompletas, e o Processar
*     respondia "Ao Menos Uma Operacao Deve Ser Informada!!!" com a grade
*     preenchida - o dialogo de conferencia NUNCA era alcancado e a tela nao
*     processava nada. Todas as demais propriedades sao idempotentes e seguem
*     reaplicadas em toda passada.
*   - BtnSairClick: guarda de processamento. O legado se protegia com o
*     "ThisForm.Enabled = .f.", que no VFP9 bloqueia o Click do botao mas NAO a
*     chamada do handler por codigo; liberar este form no meio da conferencia
*     deixaria o dialogo filho com this_oParent apontando para objeto morto -
*     e eh justamente nele que o filho faz "this_oParent.Enabled = .T." ao sair.
*------------------------------------------------------------------------------
* FASE 8: CONSOLIDACAO FINAL
*
* OS FUNIS QUE ESTA FASE ACRESCENTOU (todos com call site real - ver o bloco
* "FASE 8/8 - OS FUNIS CANONICOS DESTA TELA", no corpo da classe):
*   - FormParaBO / BOParaForm: o par de transferencia tela <-> BO. A UNICA
*     captura desta tela fora da grade eh o campo "Data :" (o SCX declara dois
*     controles de dados: Label2 e Get_Data); o que o usuario digita na GRADE
*     nao eh copiado, porque a grade edita DIRETAMENTE o cursor do BO - a mesma
*     estrutura dos dois lados. SincronizarDataConferencia /
*     CarregarDataConferencia, da Fase 5, continuam sendo o ponto de entrada dos
*     call sites que falam de DATA, agora com UMA unica implementacao por tras.
*   - CarregarLista: o "CursorQuery('SigCdOpd','crSigCdOpd')" do Init legado -
*     a LISTA desta tela eh o CATALOGO de operacoes de producao, nao a grade.
*     Tinha DOIS chamadores com criterios diferentes (Init = lista completa,
*     lookup da celula = filtrado pelo prefixo digitado) e agora os dois passam
*     pela mesma porta; a decisao de pular a carga remota em modo
*     validacao/harness passou a morar SO aqui.
*   - LimparCampos: o "Append Blank" do Processar legado (limpar o cursor +
*     repintar, que nao se separam - CLAUDE.md #21).
*   - HabilitarCampos: o "ThisForm.Enabled" do legado, com os DOIS lados do par
*     passando pelo mesmo ponto (CLAUDE.md #40).
*
* OS NOMES CANONICOS DE CRUD QUE NAO EXISTEM AQUI, E POR QUE
*   Pelo mesmo motivo ja registrado na Fase 7: este SCX herda de "form" PURO
*   (nao de frmcadastro), nao tem Grupo_Op nem pcEscolha e declara EXATAMENTE
*   DOIS CommandButton - Processar e Sair. Criar os nomes abaixo seria inventar
*   botao/modo que o legado nao tem (viola o PILAR 1 e a regra "NUNCA
*   inventar") ou gerar metodo vazio (proibido pela regra de completude).
*     - BtnIncluirClick / BtnAlterarClick / BtnVisualizarClick /
*       BtnExcluirClick / BtnBuscarClick: a barra CRUD e o Procurar do
*       frmcadastro. Nao ha barra, nao ha lista de registros para procurar - a
*       grade eh area de digitacao.
*     - BtnSalvarClick: esta tela NAO GRAVA. O Processar so monta o contexto e
*       entrega ao dialogo de conferencia, que eh quem gera os documentos (ver
*       o cabecalho do BO). O dump do legado confirma: os unicos dois objetos
*       de botao sao "Processar" e "Sair", e nao ha nenhum metodo de gravacao.
*       O botao de ACAO desta tela eh cmd_4c_Processar, com o handler
*       BtnProcessarClick - esse existe e esta completo.
*     - BtnCancelarClick / BtnEncerrarClick: o caminho de abortar desta tela eh
*       o botao do legado chamado "Sair" (Caption "Encerrar", Cancel = .T.,
*       logo tambem acionado pelo ESC), ja entregue na Fase 4 como
*       cmd_4c_Sair + BtnSairClick. O handler leva o nome do OBJETO do legado,
*       que eh o que o mapeamento.json desta task fixou; um segundo nome para o
*       mesmo caminho so criaria duas portas para uma coisa so.
*     - AjustarBotoesPorModo: esta tela nao tem MODO. Nao ha
*       INCLUIR/ALTERAR/VISUALIZAR (nem pcEscolha no legado), e nenhum dos dois
*       botoes tem clausula When no SCX - os dois ficam sempre acionaveis. O
*       unico estado que existe eh "conferencia em andamento", e ele desliga o
*       FORM INTEIRO, como no legado: quem cuida disso eh HabilitarCampos.
*       Ligar e desligar botao por conta propria mudaria a tela e ainda
*       esbarraria no icone que nao desenha com Enabled = .F.
*------------------------------------------------------------------------------
* NAO-PORT DELIBERADO
*   Load (=fConfigGeral()) - fConfigGeral era funcao GLOBAL da aplicacao legado
*   (sig.prg/SIGFUNCS.PRG) que nao veio no acervo; o wrapper NO-OP em
*   projeto\app\utils\fconfiggeral.prg existe so para o p-code dos VCX legado
*   (nao editavel) continuar resolvendo o nome - em codigo NOSSO nunca se
*   chama fConfigGeral. O que ela fazia ja ocorre ANTES desta tela abrir:
*   config.prg (SETs/paths/aliases), main.prg (conexao) e o proprio
*   SigIdRprBO (seus cursores).
*
*   Init legado: poDataMgr = CreateObject('fSqlConector', ...) +
*   AddCursor('SigMvCab'/'SigMvItn'/'SigMvHst') - o gerenciador de conexao do
*   Fortyus vira o par SigIdRprBO/DataAccess sobre gnConnHandle, e os tres
*   cursores de MOVIMENTO nao sao pre-abertos: quem grava documento eh o
*   dialogo de conferencia, que faz o proprio acesso (ver cabecalho do BO).
*
*   TmpBaixa (Create Cursor do Load legado) - cursor de trabalho da CONFERENCIA
*   (codigo de barras lido x quantidade), consumido pelo dialogo filho. Fica
*   com ele (SIGPRCPRBO.this_cCursorBaixa), nao aqui.
*==============================================================================
* FASE 3/8: estrutura base - DEFINE CLASS + propriedades + Init /
*           InicializarForm / ConfigurarCabecalho / TornarControlesVisiveis /
*           Destroy.
* FASE 4/8: grade de operacoes + botoes de acao - ConfigurarGradeOperacoes /
*           VincularGradeOperacoes / CarregarDados / ConfigurarBotoesAcao /
*           BtnProcessarClick / BtnSairClick / FocarPrimeiraCelulaGrade.
* FASE 5/8: campo "Data :" do rodape - ConfigurarCampoData /
*           CarregarDataConferencia / SincronizarDataConferencia /
*           TxtDataLostFocus. O lookup das celulas da grade entra na Fase 6.
* FASE 6/8: lookup das celulas da grade - InstalarCelulasGrade /
*           ValidarCelulaGrade / ValidarCelulaOperacao / ValidarCelulaNumero /
*           AbrirLookupOperacao(+Exec) / GarantirLinhaEmBranco / RepintarGrade
*           e a classe TextBoxOperacaoRpr_4c no fim do arquivo.
* FASE 7/8: eventos principais dos botoes - AbrirDialogoConferencia /
*           FinalizarProcessamento e a revisao de BtnProcessarClick /
*           BtnSairClick / Destroy (ver o bloco FASE 7 acima).
* FASE 8/8: consolidacao final - os funis canonicos FormParaBO / BOParaForm /
*           CarregarLista / LimparCampos / HabilitarCampos, mais o religamento
*           dos call sites que ja faziam esse trabalho espalhado
*           (InicializarForm, AbrirLookupOperacaoExec, BtnProcessarClick,
*           AbrirDialogoConferencia, FinalizarProcessamento e
*           SincronizarDataConferencia). Ver o bloco FASE 8 acima para os nomes
*           canonicos de CRUD que esta tela nao tem, e por que.
*==============================================================================

DEFINE CLASS FormSigIdRpr AS FormBase

    *==========================================================================
    * PROPRIEDADES VISUAIS (PILAR 1 - transcritas do SCX legado)
    *
    * NAO escalonar para 1000x600: esta eh uma tela operacional pequena, e o
    * SCX declara 514x342. As dimensoes do analise.json (1000x600) sao o
    * default generico do analisador, nao o legado.
    *==========================================================================
    this_cMensagemErro = ""
    Height       = 342
    Width        = 514
    BorderStyle  = 2
    AutoCenter   = .T.
    ControlBox   = .F.
    Closable     = .F.
    TitleBar     = 0
    ClipControls = .F.

    *-- ContinuousScroll = .F. esta declarado no SCX (o default do VFP9 eh .T.)
    ContinuousScroll = .F.

    *-- MaxButton / MinButton NAO sao declarados no SCX: ficam como estao em
    *-- FormBase. Sem TitleBar eles nem desenham, mas as cinco propriedades
    *-- (TitleBar/ControlBox/Closable/MaxButton/MinButton) sao INDEPENDENTES -
    *-- fixar .F. "por coerencia" muda comportamento e nao eh transcricao.
    *-- Closable = .F. aqui eh fiel (o SCX declara) e nao tranca o usuario: o
    *-- botao Encerrar (Sair, Cancel = .T.) eh caminho de abortar que NAO
    *-- processa nada.

    *-- WindowType / ShowWindow: o SCX nao declara WindowType, logo valeria o
    *-- default do baseclass form (0 = MODELESS). Transcrever esse 0 QUEBRA a
    *-- tela no sistema novo, onde o menu abre com CREATEOBJECT + variavel
    *-- LOCAL + Show(): o Show() modeless retorna na hora, a ultima referencia
    *-- cai e o form eh destruido ("clico no menu e nada acontece"). Por isso
    *-- vale o canonico do projeto.
    ShowWindow   = 1
    WindowType   = 1

    *-- DataSession PRIVADA (2) - declarada no SCX. Isola os cursores de
    *-- trabalho desta tela (a grade de operacoes) dos cursores da sessao 1.
    *-- Consequencia tratada em InicializarForm: sessao privada nasce com os
    *-- SETs no DEFAULT do VFP, nao com os do config.prg.
    DataSession  = 2

    Caption = "Confer" + CHR(234) + "ncia e Reserva de Produ" + CHR(231) + CHR(227) + "o"

    *==========================================================================
    * PROPRIEDADES DE ESTADO
    *==========================================================================
    *-- Business Object (SigIdRprBO) - instanciado em InicializarForm
    this_oBusinessObject = .NULL.

    *-- Nome do cursor da grade de operacoes (espelho de
    *-- SigIdRprBO.this_cCursorOperacoes, sincronizado em InicializarForm).
    *-- A grade da Fase 4 amarra o RecordSource por este nome, e o dialogo de
    *-- conferencia resolve o mesmo cursor pelo nome.
    this_cCursorOperacoes = "cursor_4c_Operacoes"

    *-- Guarda de reentrancia do lookup das celulas da grade (Fase 6): o
    *-- picker eh MODAL, tira o foco do campo e pode redisparar o proprio
    *-- evento que o abriu, empilhando um segundo dialogo.
    this_lEmLookup = .F.

    *-- Processamento em andamento (Fase 7): o Processar legado faz
    *-- ThisForm.Enabled = .f. antes de abrir o dialogo de conferencia; esta
    *-- flag impede reentrada enquanto o filho esta aberto.
    this_lProcessando = .F.

    *--------------------------------------------------------------------------
    * Init - FormBase.Init() ja chama InicializarForm()
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - equivalente ao Init + Load do SCX legado
    *
    * Legado:
    *   Load  -> Create Cursor TmpEnc (Dopps c(20), Numps n(10))
    *            Index On Dopps + Str(Numps, 10) Tag TmpEnc / Append Blank
    *   Init  -> cntSombra.lblSombra.Caption = ThisForm.Caption
    *            cntSombra.lblTitulo.Caption = ThisForm.Caption
    *            CursorQuery('SigCdPam', 'crSigCdPam')
    *            CursorQuery('SigCdPac', 'crSigCdPac')
    *            CursorQuery('SigCdOpd', 'crSigCdOpd') + Index On Dopps/NDopps
    *            .Get_Data.Value = Datetime()   (a data base fica no BO; o
    *            TextBox que a exibe entra na Fase 5)
    *
    * Retorna .T./.F. - FormBase.Init() cancela a criacao do form com .F.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_oErro, loc_lModoValidacaoOuTeste

        loc_lSucesso = .F.

        *-- ValidarUIFidelity (gb_4c_ValidandoUI) e o harness de teste
        *-- (gb_4c_ModoTeste) instanciam o form SEM conexao SQL: toda carga
        *-- remota eh pulada nesses modos, para o Init montar a UI e devolver
        *-- .T. em vez de abrir MsgErro modal e pendurar o processo.
        loc_lModoValidacaoOuTeste = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
                                    (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)

        TRY
            *-- DataSession = 2 nasce com os SETs no DEFAULT do VFP, NAO com os
            *-- do config.prg (sessao 1 tem DELETED = ON / EXACT = ON; a sessao
            *-- privada vem com os dois OFF). O FormBase.Init() ja repoe
            *-- DATE/CENTURY, mas so esses dois.
            *-- Sem DELETED ON, o DELETE ALL que o BO usa para limpar a grade
            *-- (LimparCursorOperacoes) marca as linhas e elas CONTINUAM
            *-- aparecendo na grade - o usuario limpa e nada some. EXACT ON
            *-- repoe a semantica de "=" em string da sessao 1 (o BO ja compara
            *-- com "==", logo nao depende do SET, mas as Fases 4-8 escrevem
            *-- sobre esta sessao).
            SET DELETED ON
            SET EXACT ON

            *-- Fundo do form (legado: Picture = ..\framework\imagens\new_background.jpg).
            *-- O TYPE() guarda contra a global ausente em probe/harness - nao
            *-- eh guard de FILE(), que mascararia arquivo inexistente.
            IF TYPE("gc_4c_CaminhoIcones") = "C"
                THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
            ENDIF

            *-- Business Object
            THIS.this_oBusinessObject = CREATEOBJECT("SigIdRprBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MsgErro("Falha ao criar SigIdRprBO.", ;
                        "Erro ao inicializar FormSigIdRpr")
            ELSE
                *-- Nome do cursor da grade vem do BO (fonte unica)
                IF !EMPTY(THIS.this_oBusinessObject.this_cCursorOperacoes)
                    THIS.this_cCursorOperacoes = THIS.this_oBusinessObject.this_cCursorOperacoes
                ENDIF

                *-- Faixa cinza do cabecalho (cntSombra do legado) - PRIMEIRO
                *-- AddObject do form, para que os botoes da Fase 4 (Top = 3,
                *-- dentro da faixa) sejam criados depois e desenhem por cima
                THIS.ConfigurarCabecalho()

                *-- Init legado: os dois labels recebem o Caption do form
                THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
                THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption

                *-- Cursor da grade (Create Cursor TmpEnc + Append Blank do
                *-- Load legado). Local, sem SQL - roda tambem em modo teste,
                *-- senao a grade nasceria sem RecordSource.
                IF !THIS.this_oBusinessObject.CriarCursorOperacoes()
                    MsgErro("Falha ao criar o cursor da grade de opera" + ;
                            CHR(231) + CHR(245) + "es.", ;
                            "Erro ao inicializar FormSigIdRpr")
                ELSE
                    *-- Grade de operacoes (GradeEncerra do legado). Criada
                    *-- DEPOIS do cursor: ControlSource de cursor inexistente
                    *-- estoura dentro deste TRY e a tela nao abriria.
                    THIS.ConfigurarGradeOperacoes()

                    *-- Botoes Processar / Encerrar. Criados DEPOIS da faixa do
                    *-- cabecalho (Top = 3 cai DENTRO dela), senao o cabecalho
                    *-- os cobre.
                    THIS.ConfigurarBotoesAcao()

                    *-- Campo "Data :" do rodape (Label2 + Get_Data do legado).
                    *-- Fica em Top = 295, FORA da area da faixa do cabecalho
                    *-- (0..80), entao a ordem em relacao a ela eh indiferente.
                    THIS.ConfigurarCampoData()

                    *-- ".Get_Data.Value = Datetime()" do Init legado, com a data
                    *-- vindo do BO (fonte unica). Nao faz SQL: roda tambem em
                    *-- modo teste/validacao, senao o campo abriria em branco.
                    THIS.CarregarDataConferencia()

                    *-- Cargas remotas do Init legado (parametros do sistema e
                    *-- catalogo de operacoes de producao). Falha de carga NAO
                    *-- impede a tela de abrir: o legado tambem segue em frente
                    *-- (cada consulta eh verificada no ponto de uso, por linha
                    *-- digitada), e o BO ja reporta o erro de SQL.
                    IF !loc_lModoValidacaoOuTeste
                        THIS.this_oBusinessObject.CarregarParametros()
                    ENDIF

                    *-- CursorQuery('SigCdOpd', 'crSigCdOpd') do Init legado,
                    *-- pelo FUNIL de carga de lista (Fase 8). Fica FORA do IF
                    *-- de modo de proposito: a decisao de pular a carga remota
                    *-- mora dentro do proprio funil, que eh o MESMO caminho
                    *-- usado pelo lookup da celula - assim a carga do Init e a
                    *-- do picker nunca divergem.
                    THIS.CarregarLista("")

                    *-- AddObject cria controles com Visible = .F.
                    THIS.TornarControlesVisiveis()

                    *-- Funil de carga/repintura da grade. DEPOIS do
                    *-- TornarControlesVisiveis: Refresh em controle ainda
                    *-- invisivel nao pinta.
                    THIS.CarregarDados()

                    loc_lSucesso = .T.
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro ao inicializar FormSigIdRpr")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCabecalho - faixa cinza do topo (cntSombra do legado)
    *
    * Legado: cntSombra Top = 0, Left = 0, Width = 800, Height = 80,
    *         BorderWidth = 0, BackColor = 100,100,100
    *         lblSombra  Top = 18, Left = 10, 769x40, Tahoma 18 bold, preto
    *         lblTitulo  Top = 17, Left = 10, 769x46, Tahoma 18 bold, branco
    *
    * LARGURAS: o SCX declara o container com Width = 800 e os labels com
    * Width = 769 - MAIS LARGOS que o proprio form (514). Eh artefato do Form
    * Designer (container desenhado alem da borda da janela). Copiar o literal
    * faria o label ultrapassar a area visivel e o titulo sairia cortado, e o
    * controle fora da area do pai eh RECORTADO sem erro e sem log. Por isso o
    * container usa THIS.Width e os labels THIS.Width - 20 (preservando os 10px
    * de margem de cada lado que o Left = 10 do legado pressupoe).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCabecalho()
        *-- Container da faixa (opaco: eh ele que pinta o cinza)
        THIS.AddObject("cnt_4c_Sombra", "Container")
        WITH THIS.cnt_4c_Sombra
            .Top         = 0
            .Left        = 0
            .Width       = THIS.Width
            .Height      = 80
            .BorderWidth = 0
            .BackStyle   = 1
            .BackColor   = RGB(100, 100, 100)
            .Visible     = .T.
        ENDWITH

        *-- Label de sombra (preto, 1px abaixo do titulo - efeito de relevo).
        *-- AutoSize = .F. explicito: com WordWrap = .T. o AutoSize DESCARTA a
        *-- Height e colapsa o texto para uma linha so.
        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
            .AutoSize      = .F.
            .FontName      = "Tahoma"
            .FontSize      = 18
            .FontBold      = .T.
            .FontUnderline = .F.
            .WordWrap      = .T.
            .Alignment     = 0
            .BackStyle     = 0
            .Caption       = THIS.Caption
            .Top           = 18
            .Left          = 10
            .Width         = THIS.Width - 20
            .Height        = 40
            .ForeColor     = RGB(0, 0, 0)
            .Visible       = .T.
        ENDWITH

        *-- Label do titulo (branco sobre o cinza da faixa) - criado DEPOIS da
        *-- sombra para desenhar por cima dela
        THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
        WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
            .AutoSize      = .F.
            .FontName      = "Tahoma"
            .FontSize      = 18
            .FontBold      = .T.
            .WordWrap      = .T.
            .Alignment     = 0
            .BackStyle     = 0
            .Caption       = THIS.Caption
            .Top           = 17
            .Left          = 10
            .Width         = THIS.Width - 20
            .Height        = 46
            .ForeColor     = RGB(255, 255, 255)
            .ToolTipText   = "T" + CHR(237) + "tulo do Relat" + CHR(243) + "rio"
            .Visible       = .T.
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * TornarControlesVisiveis - AddObject cria controle com Visible = .F.
    *
    * Percorre recursivamente (filhos ANTES do pai, para que container recem
    * exibido ja tenha os filhos visiveis). Sem parametro, varre o proprio form.
    * Esta tela nao tem container flutuante (nenhum objeto nasce oculto no
    * SCX), por isso nao ha lista de excecao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
        LOCAL loc_oContainer, loc_i, loc_oControl

        IF VARTYPE(par_oContainer) = "O"
            loc_oContainer = par_oContainer
        ELSE
            loc_oContainer = THIS
        ENDIF

        FOR loc_i = 1 TO loc_oContainer.ControlCount
            loc_oControl = loc_oContainer.Controls(loc_i)
            IF VARTYPE(loc_oControl) = "O"
                IF PEMSTATUS(loc_oControl, "ControlCount", 5)
                    IF loc_oControl.ControlCount > 0
                        THIS.TornarControlesVisiveis(loc_oControl)
                    ENDIF
                ENDIF
                IF PEMSTATUS(loc_oControl, "Visible", 5)
                    loc_oControl.Visible = .T.
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarGradeOperacoes - GradeEncerra do legado (grd_4c_Dados)
    *
    * Legado (SCX): Class fwgrade, ColumnCount = 2, Top = 132, Left = 137,
    *   240x156, FontName "Arial" FontSize 8, RowHeight = 17, Panel = 1,
    *   TabIndex = 2, RecordSource = "TmpEnc"
    *   Column1: Arial 8, Width 142, Movable = .F., Resizable = .F.
    *   Column2: Arial 8, Width  65, Movable = .F., Resizable = .F.
    *   Header1 das duas: Verdana 8, Alignment = 2, ForeColor 36,84,155
    *   Text1   das duas: Arial 8, BorderStyle = 0, Margin = 0,
    *                     ForeColor 0,0,0, BackColor 255,255,255
    *
    * Herdado da CLASSE fwgrade (framework.vcx), que o SCX nao sobrescreve e
    * por isso NAO aparece no dump: AllowHeaderSizing = .F.,
    * AllowRowSizing = .F., DeleteMark = .F., ScrollBars = 2,
    * GridLineColor = 238,238,238, HighlightBackColor = 90,90,90.
    * HighlightForeColor NAO eh declarado em lugar nenhum - medido no VFP9
    * (2026-12-14): o default do Grid eh 16777215 = RGB(255,255,255), isto eh,
    * texto BRANCO sobre o cinza do realce, que eh legivel. Por isso a
    * propriedade nao eh tocada aqui (declarar branco seria redundante e
    * declarar outra cor inventaria o que o legado nao tem).
    *
    * RecordMark = .F. eh desvio DELIBERADO do legado (fwgrade declara so
    * DeleteMark = .F., logo o RecordMark fica no default .T.): eh a convencao
    * do projeto para grade de form OPERACIONAL criada por AddObject, para a
    * barra de marcacao nao aparecer na lateral esquerda. A linha corrente
    * continua identificada pelo realce (HighlightBackColor acima).
    *
    * A grade eh EDITAVEL (o usuario digita as operacoes nela): ReadOnly = .F.
    * explicito, igual ao default da classe legado.
    *
    * A divisao com VincularGradeOperacoes nao eh enfeite: so entram aqui as
    * propriedades que NAO dependem do cursor. Tudo o que se perde quando
    * RecordSource/ControlSource sao reatribuidos (Column.Width e
    * Header1.Caption) mora no Vincular, e so la - assim a reaplicacao nunca
    * diverge do bloco inicial.
    *
    * ColumnCount eh definido UMA unica vez, aqui: reatribuir ColumnCount
    * recria os objetos Column e destroi o que for posto nas colunas por
    * AddObject (o lookup de celula da Fase 6 depende disso).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarGradeOperacoes()
        THIS.AddObject("grd_4c_Dados", "Grid")
        WITH THIS.grd_4c_Dados
            .Top                = 132
            .Left               = 137
            .Width              = 240
            .Height             = 156
            .ColumnCount        = 2
            .FontName           = "Arial"
            .FontSize           = 8
            .RowHeight          = 17
            .Panel              = 1
            .TabIndex           = 2
            .AllowHeaderSizing  = .F.
            .AllowRowSizing     = .F.
            .DeleteMark         = .F.
            .RecordMark         = .F.
            .ScrollBars         = 2
            .GridLineColor      = RGB(238, 238, 238)
            .HighlightBackColor = RGB(90, 90, 90)
            .ReadOnly           = .F.
            .Visible            = .T.
        ENDWITH

        *-- Column.ReadOnly vem DEPOIS do Grid.ReadOnly acima, senao o do grid
        *-- sobrescreve o das colunas.
        WITH THIS.grd_4c_Dados.Column1
            .FontName          = "Arial"
            .FontSize          = 8
            .Movable           = .F.
            .Resizable         = .F.
            .ReadOnly          = .F.
            .Header1.FontName  = "Verdana"
            .Header1.FontSize  = 8
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.FontName    = "Arial"
            .Text1.FontSize    = 8
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        WITH THIS.grd_4c_Dados.Column2
            .FontName          = "Arial"
            .FontSize          = 8
            .Movable           = .F.
            .Resizable         = .F.
            .ReadOnly          = .F.
            .Header1.FontName  = "Verdana"
            .Header1.FontSize  = 8
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(36, 84, 155)
            .Text1.FontName    = "Arial"
            .Text1.FontSize    = 8
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        THIS.VincularGradeOperacoes()
    ENDPROC

    *--------------------------------------------------------------------------
    * VincularGradeOperacoes - liga a grade ao cursor de operacoes (TmpEnc do
    * legado). Equivalente ao RecordSource = "TmpEnc" que o SCX declara, com os
    * ControlSource que o legado resolve sozinho (ele desenha a grade sobre o
    * cursor no Form Designer; aqui o bind eh explicito).
    *
    * Metodo SEPARADO de proposito, chamado por CarregarDados: todo caminho que
    * recria o cursor derruba o binding do Grid, e grade desvinculada vira um
    * retangulo branco sem coluna nenhuma - sem erro, sem log.
    *
    * ORDEM CANONICA obrigatoria: RecordSource -> ControlSource -> Width ->
    * Header1.Caption. Atribuir RecordSource/ControlSource RECALCULA a largura
    * das colunas para o default (~90) e reseta os captions para "Header1"; por
    * isso Width e Caption sao reaplicados DEPOIS - senao a grade abre com
    * colunas quadradas e cabecalho generico.
    *
    * ColumnCount NAO eh tocado aqui (ver ConfigurarGradeOperacoes).
    *
    * Devolve .F. - sem tocar em nada - quando o cursor ainda nao existe:
    * atribuir ControlSource de cursor inexistente estoura "Alias is not found"
    * dentro do TRY do InicializarForm, e a tela nao abriria.
    *--------------------------------------------------------------------------
    PROCEDURE VincularGradeOperacoes()
        LOCAL loc_cCursor

        IF !PEMSTATUS(THIS, "grd_4c_Dados", 5)
            RETURN .F.
        ENDIF

        IF VARTYPE(THIS.grd_4c_Dados) != "O"
            RETURN .F.
        ENDIF

        loc_cCursor = THIS.this_cCursorOperacoes

        IF EMPTY(loc_cCursor)
            RETURN .F.
        ENDIF

        IF !USED(loc_cCursor)
            RETURN .F.
        ENDIF

        THIS.grd_4c_Dados.RecordSource = loc_cCursor

        THIS.grd_4c_Dados.Column1.ControlSource = loc_cCursor + ".Dopps"
        THIS.grd_4c_Dados.Column2.ControlSource = loc_cCursor + ".Numps"

        *-- Larguras EXATAS do SCX, DEPOIS do RecordSource/ControlSource
        THIS.grd_4c_Dados.Column1.Width = 142
        THIS.grd_4c_Dados.Column2.Width = 65

        *-- Captions DEPOIS do RecordSource (senao voltam a "Header1")
        THIS.grd_4c_Dados.Column1.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
        THIS.grd_4c_Dados.Column2.Header1.Caption = "N" + CHR(250) + "mero"

        *-- Celulas de lookup da Fase 6. Por ULTIMO, e dentro deste metodo:
        *-- atribuir RecordSource/ControlSource RESETA Column.CurrentControl e
        *-- Column.Sparse, entao todo caminho que re-vincula a grade precisa
        *-- reinstalar - instalar so no ConfigurarGradeOperacoes deixaria a
        *-- coluna voltando a desenhar o Text1 (sem lookup) na primeira
        *-- recarga, sem erro e sem log.
        THIS.InstalarCelulasGrade()

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDados - FUNIL unico de carga/repintura da grade de operacoes.
    *
    * A "carga" desta tela nao vem de SQL: as linhas sao DIGITADAS pelo usuario
    * sobre o cursor local que o Load legado cria (TmpEnc + Append Blank). O que
    * este metodo faz eh garantir que o cursor exista, que a grade esteja
    * vinculada a ele e que ela esteja REPINTADA - exatamente o "Go Top" +
    * "ThisForm.GradeEncerra.Refresh" que o legado repete em todo caminho que
    * mexe no cursor (os dois Valid da grade e o Processar).
    *
    * Existe como metodo unico porque popular/apagar linha de cursor NAO
    * repinta a grade sozinho: sem isto a grade fica visualmente defasada com o
    * cursor correto, e o sintoma ("a tela nao traz os dados") manda o
    * diagnostico para o SQL.
    *
    * Chamado por: InicializarForm (depois de a grade estar visivel - Refresh em
    * controle ainda invisivel nao pinta) e BtnProcessarClick.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDados()
        LOCAL loc_lSucesso, loc_cCursor

        loc_lSucesso = .F.
        loc_cCursor  = THIS.this_cCursorOperacoes

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            *-- Idempotente: com o alias ja aberto o BO nao recria nada (recriar
            *-- fecharia o alias que o Grid usa como RecordSource).
            THIS.this_oBusinessObject.CriarCursorOperacoes()
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorOperacoes
            THIS.this_cCursorOperacoes = loc_cCursor
        ENDIF

        IF !EMPTY(loc_cCursor) AND USED(loc_cCursor)
            THIS.VincularGradeOperacoes()

            SELECT (loc_cCursor)
            GO TOP

            *-- A repintura em si eh delegada a RepintarGrade: assim o funil de
            *-- recarga (este) e o de validacao de celula (que NAO pode mover o
            *-- ponteiro) usam exatamente o mesmo codigo de repintura, e os dois
            *-- nunca divergem.
            THIS.RepintarGrade()

            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * RepintarGrade - "ThisForm.GradeEncerra.Refresh" do legado, e SO isso.
    *
    * Nao mexe no ponteiro do cursor de proposito: eh chamado de dentro do Valid
    * das celulas, onde um GO TOP tiraria o usuario da linha que ele esta
    * digitando (e faria o valor pendente da celula ser gravado na linha
    * errada). Quem reposiciona eh o funil de recarga (CarregarDados), que faz
    * GO TOP e DEPOIS chama este metodo.
    *
    * Popular/alterar linha de cursor NAO repinta a grade sozinho: sem esta
    * chamada a grade fica visualmente defasada com o cursor correto, e o
    * sintoma ("a tela nao traz os dados") manda o diagnostico para o SQL.
    *--------------------------------------------------------------------------
    PROCEDURE RepintarGrade()
        IF !PEMSTATUS(THIS, "grd_4c_Dados", 5)
            RETURN .F.
        ENDIF

        IF VARTYPE(THIS.grd_4c_Dados) != "O"
            RETURN .F.
        ENDIF

        THIS.grd_4c_Dados.Refresh()

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * InstalarCelulasGrade - poe TextBoxOperacaoRpr_4c como controle DESENHADO
    * das duas colunas da grade, que eh onde moram os dois Valid do legado
    * (GradeEncerra.Column1.Text1.Valid e Column2.Text1.Valid).
    *
    * POR QUE UM TEXTBOX PROPRIO, e nao BINDEVENT:
    *   - a validacao de CELULA tem de rodar ao SAIR da celula (Valid), e
    *     AfterRowColChange nao serve: o nColIndex dele eh a coluna de DESTINO,
    *     entao sair da coluna 1 entrega 2, o lookup nunca roda e, quando roda,
    *     valida a linha para onde o usuario FOI (CLAUDE.md #46);
    *   - BINDEVENT em "Valid" de TextBox dentro de Column nao dispara de forma
    *     confiavel, por isso os eventos ficam EMBUTIDOS na classe, delegando a
    *     metodos PUBLIC deste form.
    *
    * As tres linhas que fazem o controle APARECER (CLAUDE.md #18):
    *   CurrentControl -> sem ele a coluna continua desenhando o Text1 dela, o
    *                     objeto existe, responde a PEMSTATUS e nunca aparece;
    *   Sparse = .F.   -> sem ele o controle so aparece na linha ATIVA;
    *   Column.ReadOnly = .F. -> depois do Grid.ReadOnly (que propaga para as
    *                     colunas e sobrescreve), senao a celula nao aceita
    *                     digitacao.
    *
    * IDEMPOTENTE: chamado por VincularGradeOperacoes, que roda em toda
    * recarga. O AddObject so acontece quando o objeto ainda nao existe (criar
    * duas vezes com o mesmo nome estoura "Object is already defined" e mata o
    * Init); as propriedades e o CurrentControl/Sparse sao REAPLICADOS sempre,
    * porque sao justamente o que o RecordSource reseta.
    *
    * PROPRIEDADES: transcritas do Text1 de cada coluna no SCX (Arial 8,
    * BorderStyle = 0, Margin = 0, ForeColor 0,0,0, BackColor 255,255,255) -
    * sao as mesmas do Text1 que o controle substitui, para a celula ficar
    * visualmente identica ao legado.
    *   MaxLength = 20 na coluna da operacao vem da LARGURA DA COLUNA
    *   (Dopps C(20) no cursor, dopps char(20) em SigCdOpd), nunca do Width em
    *   pixels (CLAUDE.md #19). A coluna do numero eh NUMERICA (Numps N(10)) e
    *   nao leva MaxLength - nela o que define o tipo eh o .Value = 0 da
    *   CRIACAO, para o controle nascer numerico igual ao campo a que sera
    *   ligado.
    *
    * O .Value eh a UNICA propriedade que nao pode ser reaplicada na passada de
    * revinculo - ver o comentario no proprio bloco, abaixo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InstalarCelulasGrade()
        LOCAL loc_nCol, loc_oCol, loc_lNumerica, loc_lNova

        IF !PEMSTATUS(THIS, "grd_4c_Dados", 5)
            RETURN .F.
        ENDIF

        IF VARTYPE(THIS.grd_4c_Dados) != "O"
            RETURN .F.
        ENDIF

        FOR loc_nCol = 1 TO 2
            loc_oCol      = THIS.grd_4c_Dados.Columns(loc_nCol)
            loc_lNumerica = (loc_nCol = 2)

            *-- "De nascimento" x "re-aplicavel": a celula so eh CRIADA uma vez,
            *-- e eh nessa passada - a unica em que ela ainda nao tem
            *-- ControlSource - que o .Value pode ser atribuido (ver o bloco
            *-- ".Value" abaixo).
            loc_lNova = !PEMSTATUS(loc_oCol, "txt_4c_Celula", 5)

            IF loc_lNova
                loc_oCol.AddObject("txt_4c_Celula", "TextBoxOperacaoRpr_4c")
            ENDIF

            WITH loc_oCol.txt_4c_Celula
                .this_cCampo = IIF(loc_lNumerica, "Numps", "Dopps")
                .FontName    = "Arial"
                .FontSize    = 8
                .BorderStyle = 0
                .Margin      = 0
                .ForeColor   = RGB(0, 0, 0)
                .BackColor   = RGB(255, 255, 255)

                IF !loc_lNumerica
                    .MaxLength = 20
                ENDIF

                *-- .Value SO na criacao. Reatribuir na passada de REVINCULO
                *-- (este metodo roda em todo CarregarDados, depois de o
                *-- ControlSource ja estar ligado) GRAVA no cursor: a celula eh
                *-- o CurrentControl da coluna, entao ".Value = 0" / "= '' "
                *-- apaga a coluna da LINHA CORRENTE - sem erro e sem aviso.
                *-- Medido no VFP9 em 2026-12-14: com uma operacao digitada,
                *-- ContarOperacoesValidas caia de 1 para 0 na chamada de
                *-- CarregarDados que o Processar faz logo apos
                *-- RemoverLinhasIncompletas, e o Processar acusava "Ao Menos
                *-- Uma Operacao Deve Ser Informada!!!" com a grade preenchida -
                *-- ou seja, o dialogo de conferencia NUNCA era alcancado.
                *-- Todas as outras propriedades (inclusive MaxLength,
                *-- CurrentControl e Sparse) sao idempotentes e continuam sendo
                *-- reaplicadas sempre: so o .Value corrompe dado.
                *-- Na criacao a atribuicao eh OBRIGATORIA: eh ela que da o TIPO
                *-- ao controle (celula de coluna numerica que nascesse
                *-- caracter faria a primeira comparacao estourar type
                *-- mismatch).
                IF loc_lNova
                    IF loc_lNumerica
                        .Value = 0
                    ELSE
                        .Value = ""
                    ENDIF
                ENDIF

                .Visible = .T.
            ENDWITH

            loc_oCol.CurrentControl = "txt_4c_Celula"
            loc_oCol.Sparse         = .F.
            loc_oCol.ReadOnly       = .F.
        ENDFOR

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCelulaGrade - porta de entrada unica do Valid das celulas.
    *
    * A classe TextBoxOperacaoRpr_4c nao sabe qual coluna ela esta desenhando:
    * quem decide eh o this_cCampo que o InstalarCelulasGrade gravou nela. Este
    * despachante existe para a classe continuar generica (um unico Valid) e
    * para os dois Valid do legado ficarem em metodos SEPARADOS - eles tem
    * logica diferente, e misturar os dois num IF gigante esconderia qual
    * validacao pertence a qual coluna.
    *
    * PUBLIC (sem PROTECTED): eh chamado de FORA da classe do form, pelo Valid
    * do TextBox da celula. PROTECTED estouraria em runtime com "Property
    * VALIDARCELULAGRADE is not found", e o PEMSTATUS que cerca a chamada NAO
    * protege - ele devolve .T. so por o metodo existir, sem olhar escopo
    * (CLAUDE.md #3/#51).
    *
    * Retorno: .T. libera a saida da celula, .F. mantem o cursor nela - eh o
    * equivalente do "Return 0" do legado.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCelulaGrade(par_oTxt)
        LOCAL loc_lRetorno

        loc_lRetorno = .T.

        IF VARTYPE(par_oTxt) = "O"
            IF UPPER(ALLTRIM(TratarNulo(par_oTxt.this_cCampo, ""))) == "NUMPS"
                loc_lRetorno = THIS.ValidarCelulaNumero(par_oTxt)
            ELSE
                loc_lRetorno = THIS.ValidarCelulaOperacao(par_oTxt)
            ENDIF
        ENDIF

        RETURN loc_lRetorno
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCelulaOperacao - transcricao do GradeEncerra.Column1.Text1.Valid
    *
    * Legado, linha a linha:
    *   If Not Empty(This.Value)
    *       _Oper = Left(Alltrim(This.Value), 2)
    *       Select crSigCdOpd
    *       If IsDigit(..) And IsDigit(..) And Len(Alltrim(This.Value)) = 12
    *           Set Order To NDopps / _Chave = _Oper / _Numes = Val(Right(..,10))
    *       Else
    *           Set Order To Dopps  / _Chave = This.Value / _Numes = 0
    *       EndIf
    *       If Not Seek(_Chave)
    *           loBrowse = CreateObject('fwBuscaSel', 'crSigCdOpd', 'Dopps', ...)
    *           loBrowse.AddColuna('Dopps', '', 'Movimentacao', .t., 'Dopps')
    *           loBrowse.Show()
    *           This.Value = crSigCdOpd.Dopps
    *           If crSigCdOpd.Etiqs <> 1
    *               =Messagebox('Operacao Invalida!!!', 32, '') / Return 0
    *           EndIf
    *       EndIf
    *       If (_Numes <> 0)
    *           Replace Dopps With crSigCdOpd.Dopps, Numps With _Numes In TmpEnc
    *           (procura duplicata pelo TAG TmpEnc ignorando o proprio RECNO)
    *           If duplicada -> 'Operacao Ja Digitada!!!' / limpa a linha / Return 0
    *           Go lnRecno / ThisForm.GradeEncerra.Refresh
    *           CursorQuery('SigCdNec','crSigCdNec','EmpDNps', _Empr+Dopps+Str(_Numes,10))
    *           If Eof() -> 'Operacao Nao Cadastrada!!!' / Return 0
    *           Skip / If Eof() Append Blank / KeyBoard '{DnArrow}' / Return .t.
    *       EndIf
    *   Else
    *       KeyBoard '{Ctrl+Tab}'
    *   EndIf
    *
    * A interpretacao do valor digitado (os 2 primeiros caracteres decidindo
    * entre busca por ndopps e por dopps) e o Seek nas duas ordens moram no BO
    * (InterpretarValorDigitado / CarregarOperacaoProducao) - aqui fica so o
    * FLUXO, que eh o que pertence a tela.
    *
    * DUAS CONDICOES QUE CERCAM VALIDACAO E SAO ELAS MESMAS REGRA (CLAUDE.md #21b):
    *   1. "If crSigCdOpd.Etiqs <> 1" roda SO no ramo em que o Seek FALHOU e o
    *      browse foi aberto. Operacao digitada com acerto exato NAO passa por
    *      essa checagem no legado - por isso a chamada a ValidarEtiquetasOperacao
    *      fica DENTRO do IF do browse, e nao solta depois dele.
    *   2. "If (_Numes <> 0)" - so o formato de 12 caracteres (ndopps + numero)
    *      grava a linha inteira e valida a ordem de producao. Digitando o Dopps
    *      puro, a celula apenas resolve o codigo e o usuario informa o numero
    *      na coluna ao lado, que eh quem valida (ValidarCelulaNumero).
    *
    * _Numes EH CAPTURADO ANTES DO BROWSE, de proposito: o legado calcula
    * _Numes a partir do valor DIGITADO e o browse nao o recalcula. Aqui o
    * AbrirLookupOperacao termina chamando CarregarOperacaoProducao com o codigo
    * ESCOLHIDO, e esse metodo reinterpreta o valor - zerando
    * this_nNumeroDigitado. Ler a property depois do browse perderia o numero
    * que o usuario digitou e a linha nunca seria gravada.
    *
    * O valor resolvido VOLTA para par_oTxt.Value ("This.Value =
    * crSigCdOpd.Dopps" do legado): dentro do Valid o valor digitado esta no
    * CONTROLE, e o cursor so recebe depois (CLAUDE.md #46) - sem devolver, o
    * texto digitado sobrescreveria o codigo escolhido no browse.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCelulaOperacao(par_oTxt)
        LOCAL loc_lRetorno, loc_cValor, loc_cCursor, loc_cDopps
        LOCAL loc_nNumes, loc_nRecno, loc_lAchou

        loc_lRetorno = .T.
        loc_cCursor  = THIS.this_cCursorOperacoes
        loc_cValor   = ALLTRIM(TratarNulo(par_oTxt.Value, ""))

        *-- Else do legado: celula vazia nao valida nada, so devolve o foco para
        *-- fora da grade. KEYBOARD enfileira a tecla - ela so eh processada
        *-- DEPOIS que este Valid retorna, que eh exatamente o que o legado faz.
        IF EMPTY(loc_cValor)
            KEYBOARD "{CTRL+TAB}"
            RETURN .T.
        ENDIF

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .T.
        ENDIF

        IF !USED(loc_cCursor)
            RETURN .T.
        ENDIF

        *-- O legado le ThisForm.Get_Data.Value AO VIVO; aqui quem compara eh o
        *-- BO, entao a data informada precisa chegar la antes de qualquer
        *-- validacao (funil unico - ver SincronizarDataConferencia).
        THIS.SincronizarDataConferencia()

        *-- Interpreta o valor digitado e faz o Seek(_Chave) na ordem certa
        loc_lAchou = THIS.this_oBusinessObject.CarregarOperacaoProducao(loc_cValor)

        *-- _Numes do legado, capturado ANTES do browse (ver cabecalho)
        loc_nNumes = THIS.this_oBusinessObject.this_nNumeroDigitado

        IF !loc_lAchou
            *-- "If Not Seek(_Chave)" -> browse de selecao (fwBuscaSel)
            IF !THIS.AbrirLookupOperacao(par_oTxt)
                *-- Nada escolhido: fica na celula com o que o usuario digitou.
                *-- NAO apagar o digitado e NAO avisar "nada encontrado" - o
                *-- legado tambem nao faz nenhuma das duas coisas, e apagar
                *-- impediria o usuario de corrigir o que escreveu (CLAUDE.md #50).
                RETURN .F.
            ENDIF

            *-- "If crSigCdOpd.Etiqs <> 1" - SO neste ramo (ver cabecalho)
            IF !THIS.this_oBusinessObject.ValidarEtiquetasOperacao()
                MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
                         "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
        ENDIF

        *-- "This.Value = crSigCdOpd.Dopps"
        loc_cDopps = RTRIM(TratarNulo(THIS.this_oBusinessObject.this_cOpdOperacao, ""))

        IF EMPTY(loc_cDopps)
            RETURN .F.
        ENDIF

        par_oTxt.Value = loc_cDopps

        *-- "If (_Numes <> 0)": sem numero embutido no que foi digitado, a
        *-- celula para por aqui e a coluna do numero assume (ver cabecalho)
        IF loc_nNumes = 0
            RETURN .T.
        ENDIF

        SELECT (loc_cCursor)
        loc_nRecno = RECNO()

        *-- "Replace Dopps With crSigCdOpd.Dopps, Numps With _Numes In TmpEnc"
        THIS.this_oBusinessObject.GravarOperacaoNaGrade(loc_cDopps, loc_nNumes, loc_nRecno)

        *-- "Operacao Ja Digitada!!!" (Seek no TAG TmpEnc ignorando o proprio RECNO)
        IF THIS.this_oBusinessObject.OperacaoJaDigitada(loc_cDopps, loc_nNumes, loc_nRecno)
            MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
                     "Aten" + CHR(231) + CHR(227) + "o")

            *-- "Replace Dopps With ' ', Numps With 0 In TmpEnc" - aqui limpar a
            *-- celula EH o legado (duplicata), diferente do caso de lookup sem
            *-- resultado logo acima, em que apagar seria defeito.
            THIS.this_oBusinessObject.LimparOperacaoDaGrade(loc_nRecno)
            par_oTxt.Value = ""
            THIS.RepintarGrade()
            RETURN .F.
        ENDIF

        *-- "Go lnRecno / ThisForm.GradeEncerra.Refresh"
        THIS.RepintarGrade()

        *-- CursorQuery('SigCdNec', ...) + "If Eof()" -> "Operacao Nao Cadastrada!!!"
        IF !THIS.this_oBusinessObject.CarregarNecessidade(loc_cDopps, loc_nNumes)
            MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
                     "Aten" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        *-- "Skip / If Eof() Append Blank / KeyBoard '{DnArrow}' / Return .t."
        THIS.GarantirLinhaEmBranco(loc_nRecno)

        RETURN loc_lRetorno
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarCelulaNumero - transcricao do GradeEncerra.Column2.Text1.Valid
    *
    * Legado, linha a linha:
    *   If Not Empty(This.Value)
    *       CursorQuery('SigCdNec','crSigCdNec','EmpDNps',
    *                   _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10))
    *       If Eof() -> 'Operacao Nao Cadastrada!!!' / Return 0
    *       If (Dtos(crSigCdNec.Datas) > Dtos(ThisForm.Get_Data.Value))
    *           -> 'Data do Encerramento Maior Que a Data Informada!!!' / Return 0
    *       (procura duplicata pelo TAG TmpEnc ignorando o proprio RECNO)
    *       If duplicada -> 'Operacao Ja Digitada!!!' / limpa a linha / Return 0
    *       If (Lastkey() = 13)
    *           Skip / If Eof() Append Blank / Keyboard '{DnArrow}' / Return 1
    *       EndIf
    *   EndIf
    *
    * A ORDEM das tres validacoes eh regra: existencia em SigCdNec, depois a
    * data, depois a duplicata. So a duplicata limpa a linha - as duas
    * primeiras deixam o que foi digitado na tela para o usuario corrigir.
    *
    * POR QUE A GRAVACAO VEM ANTES DAS VALIDACOES: o legado le TmpEnc.Numps, ou
    * seja a coluna JA gravada no cursor. Dentro do Valid, porem, o valor
    * digitado esta no CONTROLE e o cursor so recebe DEPOIS (CLAUDE.md #46) -
    * ler o cursor aqui validaria o numero ANTERIOR. Gravar explicitamente na
    * linha antes de validar eh o que torna as duas leituras equivalentes, e eh
    * tambem o que o legado faz na coluna irma (o Replace do Column1.Valid).
    *
    * O Dopps vem da LINHA (o "TmpEnc.Dopps" do legado), nao da ultima operacao
    * resolvida pela coluna ao lado: editando o numero de uma linha ANTIGA, o
    * estado da ultima operacao resolvida apontaria para outra linha e a
    * validacao correria sobre a ordem de producao errada.
    *
    * Sem "KeyBoard '{Ctrl+Tab}'" no Else: o legado so tem esse desvio na
    * coluna da operacao; celula de numero vazia aqui simplesmente nao valida.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCelulaNumero(par_oTxt)
        LOCAL loc_lRetorno, loc_nNumero, loc_cCursor, loc_cDopps, loc_nRecno

        loc_lRetorno = .T.
        loc_cCursor  = THIS.this_cCursorOperacoes

        *-- A celula eh numerica (.Value = 0 no InstalarCelulasGrade), mas o
        *-- VARTYPE eh conferido assim mesmo: celula de grade pode chegar como
        *-- caracter conforme o momento do bind, e VAL de numerico estoura.
        IF VARTYPE(par_oTxt.Value) = "N"
            loc_nNumero = par_oTxt.Value
        ELSE
            loc_nNumero = VAL(ALLTRIM(TratarNulo(par_oTxt.Value, "")))
        ENDIF

        *-- "If Not Empty(This.Value)"
        IF loc_nNumero = 0
            RETURN .T.
        ENDIF

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .T.
        ENDIF

        IF !USED(loc_cCursor)
            RETURN .T.
        ENDIF

        SELECT (loc_cCursor)
        loc_nRecno = RECNO()
        loc_cDopps = RTRIM(TratarNulo(Dopps, ""))

        *-- Sem a operacao na linha nao ha o que validar: o usuario tem de
        *-- preencher a coluna ao lado primeiro, que eh quem resolve o codigo.
        IF EMPTY(loc_cDopps)
            RETURN .T.
        ENDIF

        *-- Grava o numero digitado na linha ANTES de validar (ver cabecalho)
        THIS.this_oBusinessObject.GravarOperacaoNaGrade(loc_cDopps, loc_nNumero, loc_nRecno)

        *-- "Dtos(ThisForm.Get_Data.Value)": a data informada tem de chegar ao
        *-- BO antes da comparacao
        THIS.SincronizarDataConferencia()

        *-- CursorQuery('SigCdNec', ...) + "If Eof()"
        IF !THIS.this_oBusinessObject.CarregarNecessidade(loc_cDopps, loc_nNumero)
            MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
                     "Aten" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        *-- "If (Dtos(crSigCdNec.Datas) > Dtos(ThisForm.Get_Data.Value))"
        IF !THIS.this_oBusinessObject.ValidarDataEncerramento()
            MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
                     "Aten" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        *-- "Operacao Ja Digitada!!!"
        IF THIS.this_oBusinessObject.OperacaoJaDigitada(loc_cDopps, loc_nNumero, loc_nRecno)
            MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
                     "Aten" + CHR(231) + CHR(227) + "o")

            *-- "Replace Dopps With ' ', Numps With 0 In TmpEnc" - limpa as DUAS
            *-- colunas da linha, igual ao legado
            THIS.this_oBusinessObject.LimparOperacaoDaGrade(loc_nRecno)
            par_oTxt.Value = 0
            THIS.RepintarGrade()
            RETURN .F.
        ENDIF

        THIS.RepintarGrade()

        *-- "If (Lastkey() = 13)" - so o ENTER avanca de linha; TAB sai da celula
        *-- sem criar linha nova. A condicao eh do legado e eh ela que distingue
        *-- "terminei esta operacao" de "vou corrigir a coluna ao lado".
        IF LASTKEY() = 13
            THIS.GarantirLinhaEmBranco(loc_nRecno)
        ENDIF

        RETURN loc_lRetorno
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirLookupOperacao - WRAPPER do browse de selecao de operacao, com a
    * guarda de reentrancia.
    *
    * O picker eh MODAL: ele tira o foco da celula, o que pode redisparar o
    * proprio evento que o abriu e empilhar um segundo dialogo. A guarda
    * (this_lEmLookup) fica NESTE wrapper e o corpo vai em
    * AbrirLookupOperacaoExec porque o corpo tem saidas antecipadas - marcar e
    * limpar a flag dentro dele deixaria a flag TRAVADA ligada no primeiro
    * RETURN, e o lookup morreria pelo resto da vida do form (CLAUDE.md #37/#47).
    *
    * O RETURN de reentrancia fica ANTES do TRY (CLAUDE.md #1: nunca RETURN
    * dentro de TRY/CATCH), e o TRY existe para que uma excecao no dialogo nao
    * deixe a flag ligada.
    *
    * Devolve .T. somente quando o usuario escolheu uma operacao E ela foi
    * carregada no BO - eh o que o chamador usa para decidir entre seguir ou
    * ficar na celula.
    *--------------------------------------------------------------------------
    PROCEDURE AbrirLookupOperacao(par_oTxt)
        LOCAL loc_lResultado, loc_oErro

        loc_lResultado = .F.

        IF THIS.this_lEmLookup
            RETURN .F.
        ENDIF

        IF VARTYPE(par_oTxt) != "O"
            RETURN .F.
        ENDIF

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .F.
        ENDIF

        THIS.this_lEmLookup = .T.

        TRY
            loc_lResultado = THIS.AbrirLookupOperacaoExec(par_oTxt)
        CATCH TO loc_oErro
            loc_lResultado = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em AbrirLookupOperacao")
        ENDTRY

        THIS.this_lEmLookup = .F.

        RETURN loc_lResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirLookupOperacaoExec - corpo do browse de selecao de operacao.
    *
    * Legado:
    *   loBrowse = CreateObject('fwBuscaSel', 'crSigCdOpd', 'Dopps',
    *                           This.Value, 'Movimentacoes de producao')
    *   loBrowse.AddColuna('Dopps', '', 'Movimentacao', .t., 'Dopps')
    *   loBrowse.Show()
    *   This.Value = crSigCdOpd.Dopps
    *
    * UMA COLUNA SO, igual ao legado: SigCdOpd nao tem coluna de descricao - o
    * proprio dopps char(20) eh codigo e rotulo ao mesmo tempo. Acrescentar uma
    * segunda coluna faria o picker ligar um ControlSource para campo
    * inexistente e estourar "Variable is not found" ao montar a grade. Por isso
    * as propriedades sao setadas a mao em vez de usar DefinirCursor(), que
    * sempre registra DUAS colunas.
    *
    * CURSOR PRE-POPULADO (Pattern A), nao o Init com parametros: o fwBuscaSel
    * do legado navega o crSigCdOpd JA carregado, e eh o BO
    * (CarregarListaOperacoesProducao) que reproduz isso - filtrando pelo
    * prefixo digitado e caindo na lista COMPLETA quando o prefixo nao casa
    * nada, para o usuario nunca ver o picker vazio.
    *
    * SEM aviso de "nada encontrado": universo de lookup vazio nao eh erro, e
    * avisar + apagar o campo impediria o usuario de preencher (CLAUDE.md #50).
    *
    * O Release() do picker vem ANTES de recarregar a operacao escolhida: o
    * CarregarOperacaoProducao reconsulta o MESMO alias (fecha e reabre), e
    * fazer isso com o dialogo ainda vivo derrubaria o RecordSource da grade
    * dele.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AbrirLookupOperacaoExec(par_oTxt)
        LOCAL loc_lSucesso, loc_oBusca, loc_cCursor, loc_cValor, loc_cEscolhido

        loc_lSucesso   = .F.
        loc_cEscolhido = ""
        loc_cValor     = ALLTRIM(TratarNulo(par_oTxt.Value, ""))
        loc_cCursor    = THIS.this_oBusinessObject.this_cCursorOperacoesProducao

        *-- Repopula o catalogo de operacoes (prefixo digitado, com fallback
        *-- para a lista completa). Falha de carga ja foi reportada pelo BO.
        IF THIS.CarregarLista(loc_cValor)
            IF USED(loc_cCursor)
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")

                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino  = loc_cCursor
                    loc_oBusca.this_cCampoCodigo    = "dopps"
                    loc_oBusca.this_cCampoDescricao = "dopps"
                    loc_oBusca.this_cTitulo         = "Movimenta" + CHR(231) + CHR(245) + ;
                                                      "es de produ" + CHR(231) + CHR(227) + "o"

                    *-- Coluna unica, com o rotulo do AddColuna legado
                    loc_oBusca.mAddColuna("dopps", "", ;
                        "Movimenta" + CHR(231) + CHR(227) + "o", 150)

                    IF loc_oBusca.Mostrar()
                        loc_cEscolhido = ALLTRIM(TratarNulo(loc_oBusca.cCodigoSelecionado, ""))
                    ENDIF

                    loc_oBusca.Release()
                ENDIF
            ENDIF
        ENDIF

        IF !EMPTY(loc_cEscolhido)
            *-- "This.Value = crSigCdOpd.Dopps"
            par_oTxt.Value = loc_cEscolhido

            *-- Recarrega as properties da operacao ESCOLHIDA (etiqs/tipos), que
            *-- eh o que o legado ja tinha de graca com o ponteiro do crSigCdOpd
            *-- posicionado pelo browse. ATENCAO: este metodo reinterpreta o
            *-- valor e ZERA this_nNumeroDigitado - por isso o chamador captura
            *-- o numero ANTES de abrir o picker (ver ValidarCelulaOperacao).
            loc_lSucesso = THIS.this_oBusinessObject.CarregarOperacaoProducao(loc_cEscolhido)
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GarantirLinhaEmBranco - "Select TmpEnc / Skip / If Eof() Append Blank /
    * KeyBoard '{DnArrow}'" que as DUAS colunas executam ao concluir uma linha.
    *
    * E o que mantem a grade sempre com uma linha livre no fim, pronta para a
    * proxima operacao - sem isso o usuario digita a primeira e nao tem onde
    * digitar a segunda.
    *
    * O PONTEIRO VOLTA para a linha editada antes de sair: este metodo roda
    * DENTRO do Valid, e o valor da celula so eh gravado no cursor DEPOIS que o
    * Valid retorna (CLAUDE.md #46) - deixando o ponteiro na linha nova, essa
    * gravacao pendente cairia na linha ERRADA. Quem move a grade eh o
    * {DnArrow}, que so eh processado depois do retorno, exatamente como no
    * legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE GarantirLinhaEmBranco(par_nRecno)
        LOCAL loc_cCursor, loc_nRecno

        loc_cCursor = THIS.this_cCursorOperacoes

        IF !USED(loc_cCursor)
            RETURN .F.
        ENDIF

        SELECT (loc_cCursor)

        loc_nRecno = IIF(VARTYPE(par_nRecno) = "N", par_nRecno, RECNO())

        IF BETWEEN(loc_nRecno, 1, RECCOUNT(loc_cCursor))
            GO (loc_nRecno) IN (loc_cCursor)
        ENDIF

        *-- "Skip / If Eof() Append Blank"
        SKIP IN (loc_cCursor)

        IF EOF(loc_cCursor)
            APPEND BLANK IN (loc_cCursor)
        ENDIF

        *-- Devolve o ponteiro a linha em edicao (ver cabecalho)
        IF BETWEEN(loc_nRecno, 1, RECCOUNT(loc_cCursor))
            GO (loc_nRecno) IN (loc_cCursor)
        ENDIF

        THIS.RepintarGrade()

        *-- "KeyBoard '{DnArrow}'" - enfileirado, processado so apos o Valid
        KEYBOARD "{DNARROW}"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarBotoesAcao - os dois CommandButton do legado (Processar e Sair)
    *
    * Legado (SCX): ambos Class fwbtng, Top = 3
    *   Processar: Left = 361, Caption "\<Processar", Picture geral_processar_60.jpg
    *   Sair     : Left = 436, Caption "Encerrar",    Picture cadastro_sair_60.jpg,
    *              Cancel = .T. (ESC aciona o Encerrar)
    *
    * Criados DEPOIS do cnt_4c_Sombra de proposito: com Top = 3 eles ficam
    * DENTRO da area da faixa do cabecalho (Top 0..80) e so aparecem se forem
    * criados depois dela - invertida a ordem, a faixa COBRE os dois botoes.
    *
    * GEOMETRIA (75x75) - o SCX nao declara Width/Height, e a classe fwbtng
    * declara 80x100 (medido no .VCT: "Height = 100 / Width = 80"). Nao eh o que
    * esta tela usa:
    *   - os Left do legado vem espacados de 75 em 75 (361 -> 436), o mesmo
    *     passo do bloco canonico de botoes do framework (5/80/155/230/305);
    *   - com Width = 80 os dois se SOBREPORIAM em 5px e o Encerrar passaria da
    *     borda do form (436 + 80 = 516 > Width = 514), sendo recortado;
    *   - com Height = 100 eles passariam 23px abaixo da faixa de 80px.
    * O mesmo vale no form IRMAO desta familia (SIGPRCPR, o dialogo que o
    * Processar abre): la os Left sao 575/650/725 num form de Width = 800, ou
    * seja 725 + 75 = 800 EXATO na borda - e o FormSIGPRCPR migrado usa 75x75.
    * Conclusao: a classe fwbtng foi alterada depois que estes SCX foram
    * desenhados; 75x75 eh a geometria que o autor posicionou e a unica que
    * mantem as duas telas coerentes entre si.
    *
    * As demais propriedades vem da classe fwbtng (FontBold / FontItalic /
    * "Comic Sans MS" / FontSize 8 / WordWrap / MousePointer 15 /
    * ForeColor 90,90,90 / BackColor 255,255,255). PicturePosition nao eh
    * declarado em lugar nenhum: medido no VFP9 (2026-12-14), o default do
    * CommandButton JA eh 13 (icone acima do texto, centralizado) - declarar 13
    * aqui so deixa explicito o que o legado tambem usa.
    *
    * Themes = .T. + DisabledPicture sao desvio DELIBERADO do legado (fwbtng tem
    * Themes = .F.): o Processar desabilita o form inteiro enquanto o dialogo de
    * conferencia esta aberto, e com Themes = .F. + Enabled = .F. o VFP9 NAO
    * desenha o icone - os dois botoes virariam retangulos so com texto. Mesmo
    * tratamento do FormSIGPRCPR.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoesAcao()
        THIS.AddObject("cmd_4c_Processar", "CommandButton")
        WITH THIS.cmd_4c_Processar
            .Top             = 3
            .Left            = 361
            .Width           = 75
            .Height          = 75
            .Caption         = "\<Processar"
            .Picture         = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
            .FontName        = "Comic Sans MS"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .SpecialEffect   = 0
            .PicturePosition = 13
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Processar, "Click", THIS, "BtnProcessarClick")

        THIS.AddObject("cmd_4c_Sair", "CommandButton")
        WITH THIS.cmd_4c_Sair
            .Top             = 3
            .Left            = 436
            .Width           = 75
            .Height          = 75
            .Caption         = "Encerrar"
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .Cancel          = .T.
            .FontName        = "Comic Sans MS"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .Themes          = .T.
            .SpecialEffect   = 0
            .PicturePosition = 13
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Sair, "Click", THIS, "BtnSairClick")
    ENDPROC

    *--------------------------------------------------------------------------
    * ConfigurarCampoData - campo "Data :" do rodape (Label2 + Get_Data)
    *
    * Legado (SCX):
    *   Label2    AutoSize = .T., Tahoma 8, BackStyle = 0, Caption "Data : ",
    *             Top 298, Left 141, 35x15, TabIndex 1, ForeColor 90,90,90
    *   Get_Data  Alignment = 3, Value = {}, Top 295, Left 178, 80x23,
    *             SpecialEffect = 1, TabIndex 3, InputMask = ""
    *
    * Este eh o metodo que entrega a superficie de DADOS desta tela. Nao existe
    * ConfigurarPaginaDados nesta classe porque o SCX legado nao tem PageFrame
    * (ver o bloco ESTRUTURA no topo do arquivo): nao ha "pagina de Dados" para
    * montar. Inventar uma violaria o PILAR 1 e a regra "NUNCA inventar", e
    * criar o metodo vazio so para existir violaria a regra de completude.
    *
    * O label eh criado ANTES do TextBox de proposito: com BackStyle = 0 a caixa
    * do label nao PINTA, mas continua interceptando o clique - criado depois,
    * ficaria por cima e poderia bloquear o clique no campo. Aqui a caixa nem
    * alcanca o campo (141 + 35 = 176 contra Left = 178) e o texto mede 33px
    * (TXTWIDTH("Data : ", "Tahoma", 8), medido no VFP9 em 2026-12-14, ou seja
    * cabe nos 35 com 2px de folga), entao a ordem eh garantia, nao conserto.
    *
    * AutoSize = .F. EXPLICITO, apesar de o dump declarar .T.: em Label criado
    * por AddObject o AutoSize eh NO-OP (a Width fica nos 100 do default,
    * medido) e, com WordWrap, chega a DESCARTAR a Height e colapsar o texto.
    * Os 35x15 do dump JA SAO o auto-size que o Form Designer calculou - fixa-los
    * eh reproducao fiel, nao desvio.
    *
    * O QUE NAO SE ESCREVE AQUI, e por que (medido no VFP9 em 2026-12-14):
    *   - Alignment: o SCX nao declara no Label e declara 3 no TextBox. Os dois
    *     valores SAO o default do VFP9 (Label nasce 0, TextBox nasce 3), logo
    *     escrever seria repetir o default e escrever OUTRA coisa seria desviar.
    *   - FontName/FontSize do TextBox: o SCX nao declara, e AddObject("TextBox")
    *     nasce Arial 9 - exatamente a fonte que a tabela de fontes do SCX
    *     registra para ele (as outras tres entradas sao da grade, dos headers e
    *     dos botoes). O Label declara Tahoma 8 e por isso ESSE eh transcrito.
    *   - InputMask: o dump traz InputMask = "", que eh override VAZIO do Form
    *     Designer - nao se transcreve.
    *   - Margin: nao declarado, fica nos 2px do default. Com Height = 23 (2 a
    *     mais que os 21 do default) o conteudo cabe folgado - nao eh o caso da
    *     caixa de 18px, que exige Margin = 0 junto com o Height.
    *
    * SEM ControlSource: o legado tambem nao tem. Este campo nao espelha coluna
    * nenhuma - eh a data BASE que o usuario informa, lida ao vivo pelos Valid da
    * grade. O par de funis abaixo (CarregarDataConferencia /
    * SincronizarDataConferencia) eh o que liga o campo ao BO.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarCampoData()
        THIS.AddObject("lbl_4c_Label2", "Label")
        WITH THIS.lbl_4c_Label2
            .AutoSize  = .F.
            .FontName  = "Tahoma"
            .FontSize  = 8
            .BackStyle = 0
            .Caption   = "Data : "
            .Top       = 298
            .Left      = 141
            .Width     = 35
            .Height    = 15
            .TabIndex  = 1
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        THIS.AddObject("txt_4c_Data", "TextBox")
        WITH THIS.txt_4c_Data
            .Top           = 295
            .Left          = 178
            .Width         = 80
            .Height        = 23
            .SpecialEffect = 1
            .TabIndex      = 3
            .Value         = {}
            .Visible       = .T.
        ENDWITH

        *-- LostFocus, nao KeyPress: o equivalente do Valid legado eh "ao SAIR
        *-- do campo". Handler sem parametro - LostFocus nao passa nenhum.
        BINDEVENT(THIS.txt_4c_Data, "LostFocus", THIS, "TxtDataLostFocus")
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDataConferencia - BO -> campo (equivale ao ".Get_Data.Value =
    * Datetime()" que o Init legado executa assim que a conexao sobe).
    *
    * A data base mora no BO (this_dDataConferencia, inicializada com DATE() no
    * Init dele) e o campo eh so a VISTA dela - fonte unica, para o campo e a
    * validacao nunca divergirem.
    *
    * DATE e nao DATETIME: o legado grava Datetime() no campo, mas TODA
    * comparacao que ele faz com esse valor eh DTOS(...) > DTOS(...), isto eh,
    * com precisao de DIA - a hora nunca pesa. Manter DATE evita o erro 11 de
    * TTOD() com DATE em runtime e ainda faz o valor caber nos 80px do campo
    * (DATETIME exibiria "14/12/2026 10:23:45").
    *
    * PUBLIC porque o harness de teste chama os funis de FORA da classe:
    * PROTECTED estouraria em runtime com "Property is not found", e o
    * PEMSTATUS que cerca essas chamadas nao protege - ele devolve .T. so por o
    * metodo existir, sem olhar escopo.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDataConferencia()
        LOCAL loc_lSucesso, loc_dData

        loc_lSucesso = .F.

        IF PEMSTATUS(THIS, "txt_4c_Data", 5)
            loc_dData = DATE()

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                loc_dData = ConverterParaData(THIS.this_oBusinessObject.this_dDataConferencia)

                *-- BO sem data: o legado SEMPRE abre com a data do dia, nunca
                *-- com o campo em branco (e campo em branco faria toda linha da
                *-- grade ser recusada pela comparacao DTOS do BO).
                IF EMPTY(loc_dData)
                    loc_dData = DATE()
                    THIS.this_oBusinessObject.this_dDataConferencia = loc_dData
                ENDIF
            ENDIF

            THIS.txt_4c_Data.Value = loc_dData
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * SincronizarDataConferencia - campo -> BO.
    *
    * O legado le ThisForm.Get_Data.Value AO VIVO, dentro do Valid de cada
    * celula da grade. No sistema novo quem compara eh o BO
    * (ValidarDataEncerramento, sobre this_dDataConferencia), entao o valor
    * digitado precisa chegar la ANTES de qualquer validacao - no LostFocus do
    * campo e no inicio de todo caminho que valida datas (o Valid das celulas da
    * grade, da Fase 6, e o Processar).
    *
    * A TRANSFERENCIA EM SI mora em FormParaBO (Fase 8), que eh o funil canonico
    * tela -> BO desta classe; este nome continua sendo o ponto de entrada dos
    * call sites que falam de DATA, com UMA unica implementacao por tras - assim
    * os dois nomes nao podem divergir.
    *
    * Passa por ConverterParaData nos dois funis para que campo e property
    * tenham SEMPRE o mesmo tipo (DATE) nas duas pontas.
    *
    * Campo em branco NAO eh recusado aqui: o legado nao tem Valid no Get_Data,
    * e quem barra eh a propria comparacao DTOS no BO - com data vazia, DTOS({})
    * devolve brancos, qualquer encerramento fica "maior" e sai a mensagem do
    * legado ("Data do Encerramento Maior Que a Data Informada!!!"). Inventar
    * validacao propria aqui mudaria o comportamento e a mensagem.
    *--------------------------------------------------------------------------
    PROCEDURE SincronizarDataConferencia()
        RETURN THIS.FormParaBO()
    ENDPROC

    *--------------------------------------------------------------------------
    * TxtDataLostFocus - LostFocus do campo "Data :" (BINDEVENT).
    *
    * PUBLIC: BINDEVENT com metodo PROTECTED falha EM SILENCIO. Sem parametro:
    * LostFocus nao passa nenhum (declarar par_nKeyCode aqui seria assinatura de
    * KeyPress, que nao eh o evento certo para este campo).
    *
    * So faz duas coisas, e nenhuma delas eh validacao: normaliza o tipo exibido
    * para DATE e transfere o valor ao BO. O legado nao tem Valid no Get_Data -
    * nao ha mensagem nem limpeza de campo a reproduzir, e acrescentar uma
    * recusaria data que o legado aceita.
    *--------------------------------------------------------------------------
    PROCEDURE TxtDataLostFocus()
        IF !PEMSTATUS(THIS, "txt_4c_Data", 5)
            RETURN
        ENDIF

        *-- O campo nasce DATE ({}) e nada no fluxo atribui DATETIME, mas a
        *-- normalizacao garante o MESMO tipo nas duas pontas do funil: eh o que
        *-- mantem o caminho desta data livre de TTOD() com DATE (erro 11).
        IF VARTYPE(THIS.txt_4c_Data.Value) != "D"
            THIS.txt_4c_Data.Value = ConverterParaData(THIS.txt_4c_Data.Value)
        ENDIF

        THIS.SincronizarDataConferencia()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnProcessarClick - Click do botao Processar do legado
    *
    * Legado, linha a linha:
    *   Select TmpEnc
    *   Delete All For Empty(Dopps) Or Empty(Numps)
    *   Go Top
    *   If Eof()
    *       =Messagebox('Ao Menos Uma Operacao Deve Ser Informada!!!', 32, '')
    *       Append Blank
    *       ThisForm.GradeEncerra.Column1.Text1.SetFocus
    *       Return 0
    *   EndIf
    *   ThisForm.Enabled = .f.
    *   Do Form SigPrCpr with ThisForm
    *
    * A mensagem eh a do legado, palavra por palavra (eh a que o usuario
    * conhece), e sai por MsgAviso - eh validacao de uso, nao erro tecnico.
    *
    * "Do Form SigPrCpr with ThisForm" vira CREATEOBJECT(<classe>, THIS): o
    * FormSIGPRCPR migrado recebe o form pai em Init(par_oParent), le dele a
    * data da conferencia e, no Ok/Encerrar, devolve Enabled = .T. ao pai -
    * mesmo contrato do legado. A abertura em si (o "ThisForm.Enabled = .f." e
    * o Do Form) mora no funil AbrirDialogoConferencia logo abaixo, junto com o
    * contrato e o reset de estado; aqui fica so a parte do Click que o legado
    * escreve ANTES dele.
    *--------------------------------------------------------------------------
    PROCEDURE BtnProcessarClick()
        LOCAL loc_nValidas

        *-- Guarda de reentrancia: enquanto o dialogo de conferencia esta aberto
        *-- o form fica Enabled = .F., mas a tecla de atalho ainda alcanca o
        *-- botao.
        IF THIS.this_lProcessando
            RETURN
        ENDIF

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            MsgErro("Objeto de neg" + CHR(243) + "cio indispon" + CHR(237) + "vel.", ;
                    "Confer" + CHR(234) + "ncia e Reserva de Produ" + CHR(231) + CHR(227) + "o")
            RETURN
        ENDIF

        *-- O legado le ThisForm.Get_Data.Value AO VIVO dentro do Valid de cada
        *-- celula da grade. Aqui a validacao mora no BO e le
        *-- this_dDataConferencia, entao o valor digitado tem de ser transferido
        *-- ANTES de validar: sem isto, alterar a data e clicar direto em
        *-- Processar validaria contra a data anterior, sem erro na tela.
        *-- Pelo funil canonico tela -> BO da Fase 8 (FormParaBO), que eh onde a
        *-- transferencia mora; SincronizarDataConferencia, usado pelos Valid da
        *-- grade e pelo LostFocus do campo, chega ao mesmo codigo.
        THIS.FormParaBO()

        *-- Delete All For Empty(Dopps) Or Empty(Numps) + Go Top
        THIS.this_oBusinessObject.RemoverLinhasIncompletas()
        THIS.CarregarDados()

        loc_nValidas = THIS.this_oBusinessObject.ContarOperacoesValidas()

        IF loc_nValidas = 0
            MsgAviso("Ao Menos Uma Opera" + CHR(231) + CHR(227) + "o Deve Ser Informada!!!", ;
                     "Aten" + CHR(231) + CHR(227) + "o")

            *-- Append Blank do legado: a grade volta com a unica linha em
            *-- branco, pronta para digitacao (funil LimparCampos da Fase 8 -
            *-- limpar o cursor NAO repinta a grade sozinho, por isso os dois
            *-- passos moram juntos num ponto so)
            THIS.LimparCampos()
            THIS.FocarPrimeiraCelulaGrade()
            RETURN
        ENDIF

        *-- Revalida a grade INTEIRA antes de entregar o processamento ao
        *-- dialogo: cada linha tem de existir em SigCdNec ("Operacao Nao
        *-- Cadastrada!!!") e a data de encerramento nao pode ser maior que a
        *-- data informada ("Data do Encerramento Maior Que a Data
        *-- Informada!!!"). O legado faz essas duas checagens no Valid de cada
        *-- celula, no momento da digitacao; repeti-las aqui cobre o caso real
        *-- de o usuario alterar o campo "Data :" DEPOIS de digitar as linhas, e
        *-- nunca recusa uma linha que o Valid teria aprovado.
        IF !THIS.this_oBusinessObject.ValidarDados()
            IF !EMPTY(THIS.this_oBusinessObject.this_cMensagemErro)
                MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
                         "Aten" + CHR(231) + CHR(227) + "o")
            ENDIF
            THIS.FocarPrimeiraCelulaGrade()
            RETURN
        ENDIF

        *-- "ThisForm.Enabled = .f." + "Do Form SigPrCpr with ThisForm"
        THIS.AbrirDialogoConferencia()
    ENDPROC

    *--------------------------------------------------------------------------
    * AbrirDialogoConferencia - FUNIL unico do "Do Form SigPrCpr with ThisForm"
    * do Processar legado.
    *
    * Esta aqui, e nao inline no Click, porque TRES coisas tem de acontecer
    * sempre juntas e na mesma ordem - desabilitar o form, abrir o dialogo e
    * REABILITAR o form -, e porque o reset tem de ficar no funil de chamadas,
    * nunca espalhado pelo botao que entra (CLAUDE.md #31/#40). Quem abre a
    * conferencia chama este metodo; quem precisa desfazer o estado chama
    * FinalizarProcessamento. O Click nao mexe mais em Enabled nem nas flags.
    *
    * O CONTRATO COM O DIALOGO FILHO, que faltava:
    *   O FormSIGPRCPR le a grade PELO NOME do cursor
    *   (SIGPRCPRBO.this_cCursorOperacoes, "SELECT (THIS.this_cCursorOperacoes)"
    *   + "SCAN FOR !EMPTY(Dopps) AND !EMPTY(Numps)" - o TmpEnc do legado) e o
    *   proprio comentario dele diz que "o CALLER deve popular este cursor ANTES
    *   de chamar o metodo de carga de etiquetas". Nada no caminho anterior
    *   TRANSFERIA esse nome: funcionava apenas porque as duas classes declaram
    *   por acaso o MESMO literal default ("cursor_4c_Operacoes"). Qualquer
    *   renomeacao de um lado so - e o nome aqui eh property, nao literal -
    *   faria o dialogo abrir com "Nenhuma opera" + "cao selecionada para
    *   conferencia", sem erro e sem log, porque o USED() dele daria .F. sobre
    *   um nome que nao existe. Passar o nome explicitamente mantem a FONTE
    *   UNICA no BO deste form.
    *
    * DATA SESSION: o dialogo nao declara DataSession, logo roda na "Default
    * Data Session", que significa a sessao CORRENTE. Criado DAQUI, de dentro de
    * um metodo deste form (DataSession = 2), ele herda a sessao privada onde o
    * cursor da grade vive. Remedido no VFP9 em 2026-12-14 com dois forms
    * (pai DataSession = 2 criando filho DataSession = 1 de dentro de um metodo):
    * o filho recebeu DataSessionId = 2 e enxergou o cursor do pai. Criado da
    * sessao 1 o mesmo filho recebe 1 e NAO enxerga nada - por isso a abertura
    * tem de continuar partindo de um metodo deste form, e por isso o USED()
    * abaixo eh conferido AQUI, onde a sessao corrente ja eh a certa.
    *
    * O Show() fica FORA do TRY: form MODAL bloqueia ali dentro, entao a tela
    * filha INTEIRA viveria dentro do bloco e qualquer erro de runtime nela
    * saltaria para o CATCH, derrubando a referencia LOCAL e destruindo o
    * dialogo no meio do uso (CLAUDE.md #29).
    *--------------------------------------------------------------------------
    PROCEDURE AbrirDialogoConferencia()
        LOCAL loc_cClasseDialogo, loc_cCursor, loc_oDialogo, loc_oErro, loc_lAbrir

        loc_oDialogo = .NULL.
        loc_lAbrir   = .F.
        loc_cCursor  = THIS.this_cCursorOperacoes

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            MsgErro("Objeto de neg" + CHR(243) + "cio indispon" + CHR(237) + "vel.", ;
                    "Confer" + CHR(234) + "ncia e Reserva de Produ" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        *-- O dialogo resolve a grade pelo NOME, e so enxerga o alias se ele
        *-- estiver aberto NESTA sessao. Sem o alias ele abriria vazio e
        *-- CALADO; reportar aqui troca uma tela muda por um erro legivel.
        IF EMPTY(loc_cCursor) OR !USED(loc_cCursor)
            MsgErro("Grade de opera" + CHR(231) + CHR(245) + "es indispon" + CHR(237) + ;
                    "vel para a confer" + CHR(234) + "ncia.", ;
                    "Confer" + CHR(234) + "ncia e Reserva de Produ" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        *-- Nome da classe do dialogo: fonte unica no BO. Passa por
        *-- GarantirClasse porque a carga sob demanda nao enxerga classe que
        *-- chega em VARIAVEL (so a citada como literal no CREATEOBJECT).
        loc_cClasseDialogo = ALLTRIM(TratarNulo(THIS.this_oBusinessObject.this_cClasseDialogoConferencia, ""))

        IF EMPTY(loc_cClasseDialogo)
            loc_cClasseDialogo = "FormSIGPRCPR"
        ENDIF

        TRY
            GarantirClasse(loc_cClasseDialogo)
            loc_oDialogo = CREATEOBJECT(loc_cClasseDialogo, THIS)

            IF VARTYPE(loc_oDialogo) = "O"
                *-- CONTRATO: diz ao dialogo QUAL cursor tem as operacoes (ver
                *-- cabecalho). PEMSTATUS em cada nivel porque a classe do
                *-- dialogo vem de property: quem a trocar nao precisa expor as
                *-- mesmas propriedades, e property inexistente derrubaria a
                *-- abertura inteira dentro deste TRY.
                IF PEMSTATUS(loc_oDialogo, "this_oBusinessObject", 5)
                    IF VARTYPE(loc_oDialogo.this_oBusinessObject) = "O"
                        IF PEMSTATUS(loc_oDialogo.this_oBusinessObject, "this_cCursorOperacoes", 5)
                            loc_oDialogo.this_oBusinessObject.this_cCursorOperacoes = loc_cCursor
                        ENDIF
                    ENDIF
                ENDIF

                loc_lAbrir = .T.
            ELSE
                loc_oDialogo = .NULL.
                MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel abrir a Confer" + ;
                        CHR(234) + "ncia de Etiquetas.", ;
                        "Confer" + CHR(234) + "ncia e Reserva de Produ" + CHR(231) + CHR(227) + "o")
            ENDIF
        CATCH TO loc_oErro
            loc_oDialogo = .NULL.
            loc_lAbrir   = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro ao abrir a Confer" + CHR(234) + "ncia de Etiquetas")
        ENDTRY

        IF loc_lAbrir
            THIS.this_lProcessando = .T.
            THIS.this_oBusinessObject.this_lConferenciaEmAndamento = .T.

            *-- ThisForm.Enabled = .f. do legado, pelo funil HabilitarCampos -
            *-- o MESMO que FinalizarProcessamento usa para reabilitar, para os
            *-- dois lados nunca divergirem (CLAUDE.md #40)
            THIS.HabilitarCampos(.F.)

            loc_oDialogo.Show()

            *-- O dialogo devolve Enabled = .T. ao pai no Ok e no Encerrar
            *-- (igual ao legado); o funil repoe o estado INTEIRO, cobrindo o
            *-- fechamento por qualquer outro caminho.
            THIS.FinalizarProcessamento()

            *-- A conferencia consome a grade: refletir o BO na tela pelo funil
            *-- BO -> tela da Fase 8 (data + grade) e devolver o foco a primeira
            *-- celula, pronta para o proximo lote
            THIS.BOParaForm()
            THIS.FocarPrimeiraCelulaGrade()
        ENDIF

        RETURN loc_lAbrir
    ENDPROC

    *--------------------------------------------------------------------------
    * FinalizarProcessamento - ponto UNICO que desfaz o estado ligado por
    * AbrirDialogoConferencia (Enabled = .F. + as duas flags de "conferencia em
    * andamento").
    *
    * Existe porque quem DESABILITA tem de REABILITAR no funil de volta, nao no
    * botao que entrou (CLAUDE.md #40): com o reset escrito so depois do Show(),
    * qualquer caminho novo que encerrasse o processamento (o Encerrar abaixo, o
    * Destroy) deixaria o form com Enabled = .F. - e nesta tela isso eh terminal,
    * porque TitleBar = 0, ControlBox = .F. e Closable = .F.: desabilitado, nem o
    * proprio botao Encerrar responde e nao sobra saida nenhuma.
    *
    * Idempotente: chamar com o processamento ja encerrado nao muda nada (o
    * estado de repouso da tela eh exatamente Enabled = .T. com as flags em .F.),
    * entao pode ser chamado de qualquer ponto sem precisar testar antes.
    *--------------------------------------------------------------------------
    PROCEDURE FinalizarProcessamento()
        THIS.this_lProcessando = .F.

        *-- "ThisForm.Enabled = .T." pelo MESMO funil que a abertura usa para
        *-- desabilitar (CLAUDE.md #40)
        THIS.HabilitarCampos(.T.)

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject.this_lConferenciaEmAndamento = .F.
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSairClick - Click do botao Sair/Encerrar do legado ("ThisForm.Release")
    *
    * Nao grava nem processa nada: eh o caminho de abortar. Como o botao tem
    * Cancel = .T., a tecla ESC chega aqui tambem - eh por isso que o
    * Closable = .F. do SCX nao tranca o usuario na tela.
    *
    * GUARDA DE PROCESSAMENTO, pelo mesmo motivo que o Processar tem a dele: no
    * legado quem protegia era o "ThisForm.Enabled = .f.", que no VFP9 impede o
    * Click do botao mas NAO impede a chamada do handler por codigo. Liberar o
    * form no meio da conferencia eh pior do que parece: o dialogo filho guarda
    * referencia a este form (this_oParent) e, ao sair, faz
    * "this_oParent.Enabled = .T." - com o pai ja liberado essa linha cai sobre
    * objeto morto. Aqui o Encerrar so repoe o estado e devolve o controle a
    * conferencia, que continua sendo a unica dona do fechamento.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSairClick()
        IF THIS.this_lProcessando
            RETURN
        ENDIF

        THIS.FinalizarProcessamento()
        THIS.Release()
    ENDPROC

    *--------------------------------------------------------------------------
    * FocarPrimeiraCelulaGrade - "ThisForm.GradeEncerra.Column1.Text1.SetFocus"
    * do Processar legado.
    *
    * Reproduzido com Grid.SetFocus() SEGUIDO de ActivateCell(<linha>, 1), e nao
    * com Text1.SetFocus() direto: SetFocus no controle de uma celula que nao
    * esta ativa estoura em runtime, e na Fase 6 a coluna 1 passa a ter um
    * TextBox proprio como CurrentControl - o nome "Text1" deixaria de ser o
    * controle desenhado. ActivateCell usa coordenadas RELATIVAS (linha e coluna
    * VISIVEIS) e a coluna visivel 1 eh a Column1 porque nenhuma coluna eh
    * Movable (ver ConfigurarGradeOperacoes).
    *
    * Guarda de Visible/Enabled: SetFocus em controle invisivel, desabilitado ou
    * de form que ainda nao foi exibido (harness/probe e ValidarUIFidelity
    * instanciam sem Show()) dispara erro de runtime. Depois do Show modal as
    * tres condicoes sao verdadeiras, entao a guarda nao muda nada do que o
    * usuario ve.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FocarPrimeiraCelulaGrade()
        LOCAL loc_oGrid, loc_nLinha, loc_oErro

        TRY
            IF THIS.Visible AND THIS.Enabled AND PEMSTATUS(THIS, "grd_4c_Dados", 5)
                loc_oGrid = THIS.grd_4c_Dados

                IF VARTYPE(loc_oGrid) = "O"
                    IF loc_oGrid.Visible AND loc_oGrid.Enabled
                        loc_oGrid.SetFocus()

                        *-- RelativeRow eh 0 enquanto nenhuma celula foi ativada
                        *-- (grade recem-montada); ActivateCell exige linha >= 1
                        loc_nLinha = MAX(loc_oGrid.RelativeRow, 1)
                        loc_oGrid.ActivateCell(loc_nLinha, 1)
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FocarPrimeiraCelulaGrade")
        ENDTRY
    ENDPROC

    *==========================================================================
    * FASE 8/8 - OS FUNIS CANONICOS DESTA TELA
    *
    * Cada um destes metodos existe porque o caminho que ele concentra JA era
    * executado em mais de um ponto do arquivo (ou passou a ser), e nenhum deles
    * inventa campo, botao ou comportamento que o SCX legado nao tem.
    *
    * ESCOPO - os cinco NAO sao iguais, e a diferenca nao eh escolha desta
    * classe. FormParaBO, BOParaForm e LimparCampos sao HOOKS que a FormBase ja
    * declara PROTECTED (formbase.prg, bloco "METODOS PROTEGIDOS (a serem
    * implementados nas subclasses)"), e em VFP9 um metodo fica protegido se
    * QUALQUER classe da cadeia o declarar assim - a subclasse nao consegue
    * alargar o escopo (CLAUDE.md #51). Por isso os tres vao declarados
    * PROTECTED aqui: eh o escopo REAL, e deixa-lo implicito esconderia no
    * arquivo da classe-mae a razao de uma chamada externa falhar. Os tres so
    * sao chamados por THIS.<metodo>, de dentro desta classe.
    *
    * CarregarLista e HabilitarCampos nao existem na FormBase, logo sao PUBLIC -
    * e CarregarLista PRECISA ser: o harness de teste a chama como
    * THIS.oForm.CarregarLista() de FORA da classe, e PROTECTED estouraria em
    * runtime com "Property is not found". O PEMSTATUS que cerca essas chamadas
    * nao protege, porque so verifica EXISTENCIA, sem olhar escopo
    * (CLAUDE.md #3/#51).
    *==========================================================================

    *--------------------------------------------------------------------------
    * FormParaBO - FUNIL unico tela -> BO.
    *
    * A UNICA captura desta tela fora da grade eh o campo "Data :" - o SCX
    * declara exatamente dois controles de dados (Label2 e Get_Data). O que o
    * usuario digita na GRADE nao passa por aqui: a grade edita DIRETAMENTE o
    * cursor que o BO criou (o TmpEnc do legado), que eh a mesma estrutura dos
    * dois lados - nao ha o que copiar, e copiar criaria uma segunda verdade.
    *
    * Equivale ao "ThisForm.Get_Data.Value" que o legado le AO VIVO dentro do
    * Valid de cada celula: no sistema novo quem compara datas eh o BO
    * (ValidarDataEncerramento, sobre this_dDataConferencia), entao o valor
    * digitado tem de CHEGAR la antes de qualquer validacao.
    *
    * ConverterParaData mantem o MESMO tipo (DATE) nas duas pontas. O campo
    * nasce {} e a property do BO tambem, mas normalizar aqui eh o que mantem
    * este caminho livre do erro 11 de TTOD() com DATE (CLAUDE.md #16) caso o
    * campo receba DATETIME por qualquer via.
    *
    * Campo em branco NAO eh recusado: o legado nao tem Valid no Get_Data, e
    * quem barra eh a propria comparacao DTOS no BO - com data vazia, DTOS({})
    * devolve brancos, qualquer encerramento fica "maior" e sai a mensagem que o
    * usuario ja conhece ("Data do Encerramento Maior Que a Data Informada!!!").
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .F.
        ENDIF

        IF PEMSTATUS(THIS, "txt_4c_Data", 5)
            THIS.this_oBusinessObject.this_dDataConferencia = ;
                ConverterParaData(THIS.txt_4c_Data.Value)
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - FUNIL unico BO -> tela (o inverso de FormParaBO, mais a
    * grade).
    *
    * Reflete na tela TODO o estado que o BO guarda e que a tela exibe:
    *   1. o nome do cursor da grade - FONTE UNICA no BO, e renomear la nao pode
    *      deixar a grade apontando para um alias que nao existe mais;
    *   2. a data base, pelo funil BO -> campo da Fase 5;
    *   3. a propria grade, pelo funil de carga/repintura - popular ou apagar
    *      linha de cursor NAO repinta a grade sozinho (CLAUDE.md #21).
    *
    * Chamado no caminho de VOLTA do dialogo de conferencia, que roda na MESMA
    * data session desta tela e consome a grade: sem este passo a tela ficaria
    * visualmente defasada do cursor, e o sintoma ("a tela nao traz os dados")
    * mandaria o diagnostico para o SQL.
    *
    * InicializarForm NAO usa este funil, de proposito: la a grade ainda esta
    * invisivel quando a data eh carregada (AddObject cria com Visible = .F.) e
    * Refresh em controle invisivel nao pinta. Por isso o Init chama
    * CarregarDataConferencia na posicao em que o legado carrega a data, e deixa
    * a carga da grade para DEPOIS do TornarControlesVisiveis.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .F.
        ENDIF

        IF !EMPTY(THIS.this_oBusinessObject.this_cCursorOperacoes)
            THIS.this_cCursorOperacoes = THIS.this_oBusinessObject.this_cCursorOperacoes
        ENDIF

        THIS.CarregarDataConferencia()

        loc_lSucesso = THIS.CarregarDados()

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - FUNIL unico de carga da LISTA de operacoes de producao (o
    * catalogo SigCdOpd), que eh o "CursorQuery('SigCdOpd', 'crSigCdOpd') +
    * Index On Dopps + Index On NDopps" do Init legado.
    *
    * A LISTA desta tela eh esse catalogo - nao a grade. A grade (TmpEnc) nao eh
    * lista de registros: eh a area de DIGITACAO do usuario, criada VAZIA pelo
    * Load legado e alimentada tecla a tecla; quem cuida dela eh CarregarDados.
    *
    * Dois call sites, e eh por isso que o funil existe: o Init (lista completa)
    * e o browse de selecao da celula, que recarrega filtrando pelo prefixo
    * digitado. O legado tinha os dois de graca sobre o MESMO crSigCdOpd ja
    * aberto; aqui os dois passam pela mesma porta, entao nao ha como um
    * carregar com criterio diferente do outro.
    *
    * O par de indices do legado (Dopps / NDopps) nao vira INDEX ON: o cursor vem
    * de SQLEXEC, e as duas ordens existiam para o Seek do legado, que no sistema
    * novo virou consulta parametrizada no BO (InterpretarValorDigitado +
    * CarregarOperacaoProducao).
    *
    * O MODO VALIDACAO/HARNESS eh decidido AQUI, e so aqui: ValidarUIFidelity e o
    * harness instanciam o form sem conexao SQL, e a carga remota tem de ser
    * pulada sem MsgErro modal (que penduraria o processo). Com a decisao dentro
    * do funil, nenhum call site precisa repetir o teste - e nenhum pode
    * esquecer dele.
    *
    * Devolver .F. nao eh erro: universo de lookup vazio tambem nao eh
    * (CLAUDE.md #50), e o BO ja reporta falha REAL de SQL. Falha de carga nao
    * impede a tela de abrir - o legado tambem segue em frente e confere cada
    * consulta no ponto de uso, por linha digitada.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista(par_cFiltro)
        LOCAL loc_lSucesso, loc_cFiltro

        loc_lSucesso = .F.
        loc_cFiltro  = IIF(VARTYPE(par_cFiltro) = "C", par_cFiltro, "")

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .F.
        ENDIF

        IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
           (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)
            RETURN .F.
        ENDIF

        loc_lSucesso = THIS.this_oBusinessObject.CarregarListaOperacoesProducao(loc_cFiltro)

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - FUNIL unico de reset da grade: o "Append Blank" que o
    * Processar legado executa quando nenhuma operacao foi informada.
    *
    *   Select TmpEnc / Delete All For Empty(Dopps) Or Empty(Numps) / Go Top
    *   If Eof() / Messagebox(...) / Append Blank / SetFocus / Return 0
    *
    * O BO faz o Delete All + Append Blank + Go Top (e zera as properties de
    * trabalho da linha); a REPINTURA vem logo em seguida porque limpar o cursor
    * NAO repinta a grade sozinho - sem ela o usuario limparia a grade e
    * continuaria vendo as linhas antigas (CLAUDE.md #21).
    *
    * O CAMPO "Data :" NAO EH LIMPO, de proposito: o legado tambem nao o toca em
    * caminho nenhum depois do Init. Ele eh a data BASE do lote inteiro, nao dado
    * de uma linha - zera-lo faria toda operacao digitada em seguida ser recusada
    * pela comparacao DTOS do BO, com a mensagem de data do legado, e o usuario
    * nao teria como saber que a tela apagou o campo.
    *
    * O FOCO tambem nao mora aqui: o SetFocus do legado eh navegacao, nao
    * limpeza, e FocarPrimeiraCelulaGrade eh chamado por caminhos que NAO limpam
    * nada (a volta do dialogo de conferencia). Mantendo os dois separados,
    * nenhum deles arrasta o outro para onde nao foi pedido.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCampos()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .F.
        ENDIF

        IF THIS.this_oBusinessObject.LimparCursorOperacoes()
            loc_lSucesso = THIS.CarregarDados()
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * HabilitarCampos - FUNIL unico do "ThisForm.Enabled" do legado.
    *
    * O legado liga e desliga o FORM INTEIRO (ThisForm.Enabled = .f. antes de
    * abrir o dialogo de conferencia), e eh isso que este metodo faz. Percorrer
    * controle a controle seria INVENTAR comportamento que o SCX nao tem - e
    * mudaria a tela, porque com Enabled = .F. no form a grade e o campo de data
    * ja ficam inertes sem perder a aparencia.
    *
    * Existe como funil porque os DOIS lados do par (desabilitar na abertura do
    * dialogo, reabilitar no fim) tem de passar pelo mesmo ponto: quem desabilita
    * tem de reabilitar no FUNIL, nunca no botao que entra (CLAUDE.md #40). Nesta
    * tela isso eh terminal, nao cosmetico - com TitleBar = 0, ControlBox = .F. e
    * Closable = .F., um form que fique Enabled = .F. nao responde nem ao proprio
    * botao Encerrar, e nao sobra saida nenhuma.
    *
    * Parametro ausente (chamada vinda do harness) vale .T. - o estado de REPOUSO
    * da tela -, nunca .F.: o default errado aqui deixaria a tela MORTA, porque
    * com TitleBar = 0 / ControlBox = .F. / Closable = .F. nao ha outra saida.
    *
    * E o teste do ausente tem de ser PCOUNT(), nao VARTYPE(): em VFP9 parametro
    * logico OMITIDO chega como .F., nao como indefinido - VARTYPE() devolve "L"
    * e o IIF cai no ramo "veio .F.", desabilitando a tela justamente na chamada
    * que queria reabilita-la. Medido no VFP9 em 2026-12-14 com este form:
    * HabilitarCampos() sem argumento deixava Enabled = .F., e so PCOUNT() = 0
    * distingue "nao passaram nada" de "passaram .F.".
    *
    * Os dois botoes continuam desenhando o icone com o form desabilitado por
    * causa do par Themes = .T. + DisabledPicture aplicado em
    * ConfigurarBotoesAcao; com Themes = .F. eles virariam retangulos so com
    * texto.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHabilitar

        loc_lHabilitar = IIF(PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L", ;
                             par_lHabilitar, .T.)

        THIS.Enabled = loc_lHabilitar

        RETURN loc_lHabilitar
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - equivalente ao Release legado (ThisForm.poDataMgr.Release)
    *
    * O BO fecha os proprios cursores no Destroy dele (inclusive o da grade,
    * por ultimo, porque eh o RecordSource do Grid) - aqui basta soltar a
    * referencia. DODEFAULT() eh a ULTIMA linha: sem ele o FormBase.Destroy nao
    * roda e os popups do menu principal ficam com cache visual encolhido.
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        *-- Mesmo funil do caminho de volta do Processar: desfaz o estado de
        *-- "conferencia em andamento" em vez de zerar a flag na mao, para o
        *-- reset nunca divergir entre os dois pontos (CLAUDE.md #40).
        THIS.FinalizarProcessamento()

        THIS.this_lEmLookup = .F.

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject = .NULL.
        ENDIF

        DODEFAULT()
    ENDPROC

ENDDEFINE

*==============================================================================
* TextBoxOperacaoRpr_4c - celulas das colunas Operacao (Dopps) e Numero (Numps)
* da grade de FormSigIdRpr (GradeEncerra do legado SigIdRpr.SCX).
*
* POR QUE UMA CLASSE, e nao BINDEVENT: a validacao destas celulas mora no
* Valid de GradeEncerra.Column1.Text1 e Column2.Text1 do legado, e BINDEVENT em
* "Valid" de TextBox dentro de Column nao dispara de forma confiavel no VFP9
* (ver classes\TextBoxGridLookup.prg). Por isso os eventos ficam EMBUTIDOS aqui
* e delegam a metodos PUBLIC do form - que eh onde o fluxo de verdade esta
* escrito, linha a linha contra o dump do legado.
*
* NAO decide nada sozinha: a unica informacao que carrega eh this_cCampo
* ("Dopps" ou "Numps"), gravado pelo InstalarCelulasGrade, que eh o que permite
* a MESMA classe desenhar as duas colunas. Toda a regra esta no form.
*
* Os metodos sao chamados por THISFORM.<nome>: PEMSTATUS antes de cada chamada
* porque o mesmo arquivo eh carregado por probe/harness, que instanciam a
* classe fora do form - sem o guard, a ausencia do metodo estouraria no lugar
* errado. PEMSTATUS so verifica EXISTENCIA, nao escopo, e por isso os metodos
* do form tem de ser PUBLIC (CLAUDE.md #3/#51).
*==============================================================================
DEFINE CLASS TextBoxOperacaoRpr_4c AS TextBox

    *-- Coluna da grade que esta celula desenha: "Dopps" (operacao) ou "Numps"
    *-- (numero). Gravado por FormSigIdRpr.InstalarCelulasGrade.
    this_cCampo = "Dopps"

    *--------------------------------------------------------------------------
    * Valid - os dois Valid do legado, despachados pelo form conforme a coluna.
    *
    * Retorno .F. mantem o cursor na celula, que eh o "Return 0" do legado.
    *--------------------------------------------------------------------------
    PROCEDURE Valid()
        LOCAL loc_lRetorno

        loc_lRetorno = .T.

        IF PEMSTATUS(THISFORM, "ValidarCelulaGrade", 5)
            loc_lRetorno = THISFORM.ValidarCelulaGrade(THIS)
        ENDIF

        RETURN loc_lRetorno
    ENDPROC

    *--------------------------------------------------------------------------
    * KeyPress - F4 abre o browse de selecao de operacao.
    *
    * DESVIO DECLARADO do legado: no SCX o browse abre SO pelo Valid, quando o
    * Seek falha. O F4 eh acrescimo de conveniencia do sistema novo (e a
    * convencao do projeto para lookup), apontando para o MESMO funil
    * (AbrirLookupOperacao) - assim ele nunca diverge do caminho do Valid, e a
    * guarda de reentrancia de la vale para as duas entradas.
    *
    * O teste da tecla eh obrigatorio: handler ligado a KeyPress que abre picker
    * sem olhar o par_nKeyCode dispara o dialogo a CADA caractere digitado, e o
    * usuario nao consegue terminar de escrever o codigo (CLAUDE.md #47).
    *
    * So na coluna da operacao - a coluna do numero nao tem lookup no legado.
    *--------------------------------------------------------------------------
    PROCEDURE KeyPress(par_nKeyCode, par_nShiftAltCtrl)
        IF par_nKeyCode = 115 AND UPPER(ALLTRIM(THIS.this_cCampo)) != "NUMPS"
            IF PEMSTATUS(THISFORM, "AbrirLookupOperacao", 5)
                THISFORM.AbrirLookupOperacao(THIS)
                NODEFAULT
            ENDIF
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * DblClick - mesma entrada de conveniencia do F4, pelo mouse, sobre o mesmo
    * funil. Tambem so na coluna da operacao.
    *--------------------------------------------------------------------------
    PROCEDURE DblClick()
        IF UPPER(ALLTRIM(THIS.this_cCampo)) != "NUMPS"
            IF PEMSTATUS(THISFORM, "AbrirLookupOperacao", 5)
                THISFORM.AbrirLookupOperacao(THIS)
            ENDIF
        ENDIF
    ENDPROC

ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigIdRprBO.prg):
*==============================================================================
* SIGIDRPRBO.PRG
* Business Object para Conferencia e Reserva de Producao (SigIdRpr)
* Origem legada: SIGIDRPR.SCX
* Herda de: BusinessBase
*
* O form legado eh OPERACIONAL: o usuario digita na grade uma ou mais
* operacoes de producao (TmpEnc: Dopps + Numps), cada linha eh validada
* contra SigCdOpd (catalogo de operacoes de producao - a operacao precisa
* ter Etiqs = 1) e contra SigCdNec (ordem/necessidade de producao - precisa
* existir e ter Datas <= a data informada no campo "Data :"); ao clicar em
* "Processar" o legado abre o dialogo SigPrCpr (migrado como FormSIGPRCPR +
* SIGPRCPRBO), que faz a conferencia por leitura de codigo de barras e gera
* os documentos (SigMvCab / SigMvItn / SigMvHst) e a movimentacao das
* etiquetas em SigOpEtq.
*
* Por isso este BO nao grava documento nenhum por conta propria: ele
* resolve/valida as operacoes digitadas e monta o CONTEXTO que o dialogo
* filho consome (cursor de operacoes, data base e SigKeys). Os
* AddCursor('SigMvCab'/'SigMvItn'/'SigMvHst') do Init legado existiam para
* deixar esses cursores remotos ja ligados na data session privada que o
* dialogo filho herdava - na arquitetura nova o SIGPRCPRBO faz o proprio
* acesso, por isso as tabelas de movimento aparecem aqui apenas como
* CONTRATO documentado, nao como cursores pre-abertos.
*
* FASE 1/8: declaracao de TODAS as propriedades + Init().
*==============================================================================

DEFINE CLASS SigIdRprBO AS BusinessBase

    *==========================================================================
    * IDENTIFICACAO DA ENTIDADE
    *
    * A entidade que esta tela resolve eh a ordem/necessidade de producao
    * (SigCdNec) - eh a unica tabela que o legado consulta por chave para
    * cada linha digitada na grade (CursorQuery('SigCdNec', 'crSigCdNec',
    * 'EmpDNps', _Empr + Dopps + Str(Numps, 10))). A PK real de SigCdNec eh
    * "cidchaves" char(20) (constraint sigcdnec_cidchaves), NAO "cods".
    *==========================================================================
    this_cTabela     = "SigCdNec"
    this_cCampoChave = "cidchaves"

    *==========================================================================
    * CONTEXTO DA SESSAO (globais Fortyus que o startup novo nao pre-carrega)
    *==========================================================================
    *-- _Empr do legado -> go_4c_Sistema.cCodEmpresa (SigCdNec.Emps char(3)).
    *-- Entra CRU (sem ALLTRIM) na montagem de EmpDNps, que eh chave
    *-- POSICIONAL char(33) = Emps(3) + Dopps(20) + Str(Numps, 10).
    this_cEmpresa = ""

    *-- Usuar do legado -> gc_4c_UsuarioLogado (SigCdNec.Usuars char(10))
    this_cUsuario = ""

    *==========================================================================
    * CAMPO "Data :" (SIGIDRPR.Get_Data)
    *
    * O legado inicializa com Datetime() e compara sempre via
    * Dtos(crSigCdNec.Datas) > Dtos(ThisForm.Get_Data.Value), ou seja, com
    * precisao de DIA. Declarada como DATE ({}) porque o TextBox migrado
    * nasce com .Value = {} (DATE) e so vira DATETIME quando o valor vem do
    * SQL Server - toda leitura passa por ConverterParaData() (CLAUDE.md #16:
    * TTOD() com DATE dispara erro 11 em runtime).
    *==========================================================================
    this_dDataConferencia = {}

    *==========================================================================
    * GRADE DE OPERACOES - equivalente a TmpEnc do legado
    *
    * Legado (Load):
    *   Create Cursor TmpEnc (Dopps c(20), Numps n(10))
    *   Index On Dopps + Str(Numps, 10) Tag TmpEnc
    *
    * O nome "cursor_4c_Operacoes" eh CONTRATO com o dialogo filho:
    * SIGPRCPRBO.this_cCursorOperacoes tem esse mesmo default e o
    * SCAN FOR !EMPTY(Dopps) AND !EMPTY(Numps) la dentro le exatamente as
    * colunas Dopps e Numps - renomear qualquer um dos dois quebra a
    * conferencia sem erro nenhum na tela.
    *==========================================================================
    this_cCursorOperacoes = "cursor_4c_Operacoes"

    *-- Linha CORRENTE da grade (espelho do registro em foco em TmpEnc)
    this_cOperacao       = ""    && Dopps  c(20)
    this_nNumeroOperacao = 0     && Numps  n(10)

    *-- Total de linhas validas (Dopps e Numps preenchidos) na grade. O
    *-- "Processar" do legado faz Delete All For Empty(Dopps) Or Empty(Numps)
    *-- e exige "Ao Menos Uma Operacao Deve Ser Informada".
    this_nTotalOperacoes = 0

    *==========================================================================
    * VALOR DIGITADO NA COLUNA "Operacao" (GradeEncerra.Column1.Text1.Valid)
    *
    * O legado decide a forma de busca pelos 2 primeiros caracteres:
    *   - os dois sao digitos E o valor tem 12 caracteres -> busca por NDopps
    *     (_Chave = os 2 primeiros, _Numes = Val dos 10 ultimos)
    *   - caso contrario -> busca por Dopps (_Chave = valor inteiro, _Numes = 0)
    *==========================================================================
    this_cValorDigitado     = ""    && This.Value cru do TextBox da coluna
    this_cChaveBusca        = ""    && _Chave do legado
    this_nNumeroDigitado    = 0     && _Numes do legado
    this_lBuscaPorNumeroDop = .F.   && .T. = ordem NDopps, .F. = ordem Dopps

    *-- .T. quando a operacao/numero ja existe em outra linha da grade
    *-- ("Operacao Ja Digitada!!!" do legado, presente nas duas colunas)
    this_lOperacaoJaDigitada = .F.

    *==========================================================================
    * SigCdOpd - CATALOGO DE OPERACOES DE PRODUCAO (crSigCdOpd do legado)
    *
    * Legado (Init): CursorQuery('SigCdOpd', 'crSigCdOpd')
    *                Index On Dopps  Tag Dopps
    *                Index On NDopps Tag NDopps
    *==========================================================================
    this_cCursorOperacoesProducao = "cursor_4c_OperacoesProducao"

    this_cOpdOperacao  = ""   && dopps     char(20)
    this_nOpdNumeroDop = 0    && ndopps    numeric(3,0)
    *-- etiqs numeric(1,0): precisa ser 1, senao "Operacao Invalida!!!"
    this_nOpdEtiquetas = 0
    this_cOpdTipo      = ""   && tipos     char(10)
    this_cOpdCidChave  = ""   && cidchaves char(20)

    *==========================================================================
    * SigCdNec - ORDEM / NECESSIDADE DE PRODUCAO (crSigCdNec do legado)
    *
    * Legado (nas duas colunas da grade):
    *   CursorQuery('SigCdNec', 'crSigCdNec', 'EmpDNps',
    *               _Empr + Dopps + Str(Numps, 10))
    *   If Eof() -> "Operacao Nao Cadastrada!!!"
    *   If Dtos(Datas) > Dtos(Get_Data.Value) ->
    *               "Data do Encerramento Maior Que a Data Informada!!!"
    *==========================================================================
    this_cCursorNecessidade = "cursor_4c_Necessidade"

    *-- Chave POSICIONAL char(33) = Emps(3) + Dopps(20) + Str(Numps, 10).
    *-- O padding FAZ PARTE da chave (CLAUDE.md #42): montar com PADR
    *-- explicito, NUNCA com ALLTRIM nas partes, senao o SELECT devolve
    *-- ZERO linhas em silencio.
    this_cEmpDnps = ""         && empdnps char(33)

    this_cNecEmpresa      = ""   && emps      char(3)
    this_cNecOperacao     = ""   && dopps     char(20)
    this_nNecNumero       = 0    && numps     numeric(10,0)
    this_dNecDataEncerra  = {}   && datas     datetime (data do encerramento)
    this_nNecNumeroOP     = 0    && nops      numeric(10,0)
    this_cNecGrupoOrigem  = ""   && grupoos   char(10)
    this_cNecContaOrigem  = ""   && contaos   char(10)
    this_cNecGrupoDestino = ""   && grupods   char(10)
    this_cNecContaDestino = ""   && contads   char(10)
    this_cNecCidChave     = ""   && cidchaves char(20)

    *==========================================================================
    * SigCdPam - PARAMETROS DO SISTEMA (crSigCdPam do legado)
    *
    * Legado (Init): CursorQuery('SigCdPam', 'crSigCdPam')
    *
    * Tabela de LINHA UNICA (PK cidchaves) - NAO filtrar por empresa.
    * Estes sao os parametros que a cadeia de conferencia/reserva consome
    * (os mesmos lidos por SIGPRCPRBO.CarregarParametrosSistema).
    *==========================================================================
    this_cCursorParametros = "cursor_4c_Parametros"

    this_cGrupoConfirmacao  = ""   && gruconfs    char(10)
    this_cContaConfirmacao  = ""   && conconfs    char(10)
    this_cGrupoReserva      = ""   && grureservs  char(10)
    this_cContaReserva      = ""   && conreservs  char(10)
    this_cGrupoEstoque      = ""   && grupoests   char(10)
    this_cContaEstoque      = ""   && contaests   char(10)
    this_cOperacaoCiteItens = ""   && dopecitens  char(20)
    this_cOperacaoTransfEnc = ""   && transfencs  char(20)

    *==========================================================================
    * SigCdPac - PARAMETROS COMPLEMENTARES (crSigCdPac do legado)
    *
    * Legado (Init): CursorQuery('SigCdPac', 'crSigCdPac')
    *
    * SigKeys eh o sufixo da chave cidchaves dos documentos gerados pela
    * conferencia - o dialogo filho monta
    * DTOS(DATE()) + "S"/"E" + sequencia + SigKeys.
    *==========================================================================
    this_cCursorParametrosComplementares = "cursor_4c_ParametrosComplementares"

    this_cSigKey = ""   && sigkeys char(3)

    *==========================================================================
    * CONTRATO COM O DIALOGO FILHO (SigPrCpr -> FormSIGPRCPR / SIGPRCPRBO)
    *
    * Legado (Processar.Click): ThisForm.Enabled = .f.
    *                           Do Form SigPrCpr with ThisForm
    *
    * O cursor de leitura/baixa das etiquetas (TmpBaixa do Load legado:
    * CodBarra n(8), CPros c(14), Dopes c(20), Numes n(6), Qtde n(12,3),
    * QtdeLido n(12,3), Nops n(10), Grupods c(10), Contads c(10)) eh criado
    * e consumido pelo proprio SIGPRCPRBO (this_cCursorBaixa). O nome fica
    * declarado aqui porque eh o mesmo CONTRATO e precisa continuar batendo.
    *==========================================================================
    this_cClasseDialogoConferencia = "FormSIGPRCPR"
    this_cCursorBaixa              = "cursor_4c_Baixa"

    *-- .T. enquanto o dialogo de conferencia esta aberto (o legado desabilita
    *-- o form pai e so o reabilita quando o filho eh liberado)
    this_lConferenciaEmAndamento = .F.

    *==========================================================================
    * TABELAS DE MOVIMENTO PRE-LIGADAS PELO Init LEGADO (AddCursor)
    *
    * Legado (Init):
    *   .AddCursor('SigMvCab', 'cIdChaves', 'crSigMvCab')
    *   .AddCursor('SigMvItn', 'cIdChaves', 'crSigMvItn')
    *   .AddCursor('SigMvHst', 'cIdChaves', 'crSigMvHst')
    *
    * Sao os tres destinos de gravacao da conferencia, que na arquitetura
    * nova sao escritos por SIGPRCPRBO. Ficam declarados como contrato
    * (nome de tabela + chave) para que a cadeia nao perca a referencia.
    *==========================================================================
    this_cTabelaMovimentoCabecalho = "SigMvCab"
    this_cTabelaMovimentoItens     = "SigMvItn"
    this_cTabelaMovimentoHistorico = "SigMvHst"
    this_cChaveMovimento           = "cidchaves"

    *--------------------------------------------------------------------------
    * Init - Inicializa o Business Object
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()

        *-- Nomes CORRETOS das propriedades herdadas de BusinessBase
        THIS.this_cTabela     = "SigCdNec"
        THIS.this_cCampoChave = "cidchaves"

        *-- Contexto da sessao (equivalente a _Empr / Usuar do legado).
        *-- Os IF ficam ANINHADOS de proposito: VFP9 nao faz short-circuit em
        *-- AND/OR, entao "TYPE(...) = 'O' AND !ISNULL(go_4c_Sistema)" avaliaria
        *-- o segundo termo mesmo com a global inexistente e estouraria
        *-- "Variable GO_4C_SISTEMA is not found".
        IF TYPE("go_4c_Sistema") = "O"
            IF !ISNULL(go_4c_Sistema)
                THIS.this_cEmpresa = TratarNulo(go_4c_Sistema.cCodEmpresa, "")
            ENDIF
        ENDIF

        IF TYPE("gc_4c_UsuarioLogado") = "C"
            THIS.this_cUsuario = TratarNulo(gc_4c_UsuarioLogado, "")
        ENDIF

        *-- Data base da conferencia: o legado faz .Get_Data.Value = Datetime()
        *-- no Init. Todas as comparacoes usam DTOS(), logo DATE eh equivalente
        *-- e evita o erro 11 de TTOD() com DATE (CLAUDE.md #16).
        THIS.this_dDataConferencia = DATE()

        *-- Nomes de cursor nunca podem ficar vazios: o dialogo filho resolve o
        *-- cursor de operacoes pelo NOME (SELECT (this_cCursorOperacoes)).
        IF EMPTY(THIS.this_cCursorOperacoes)
            THIS.this_cCursorOperacoes = "cursor_4c_Operacoes"
        ENDIF

        IF EMPTY(THIS.this_cCursorOperacoesProducao)
            THIS.this_cCursorOperacoesProducao = "cursor_4c_OperacoesProducao"
        ENDIF

        IF EMPTY(THIS.this_cCursorNecessidade)
            THIS.this_cCursorNecessidade = "cursor_4c_Necessidade"
        ENDIF

        IF EMPTY(THIS.this_cCursorParametros)
            THIS.this_cCursorParametros = "cursor_4c_Parametros"
        ENDIF

        IF EMPTY(THIS.this_cCursorParametrosComplementares)
            THIS.this_cCursorParametrosComplementares = "cursor_4c_ParametrosComplementares"
        ENDIF

        IF EMPTY(THIS.this_cCursorBaixa)
            THIS.this_cCursorBaixa = "cursor_4c_Baixa"
        ENDIF

        *-- Tela de processamento: nasce fora de edicao de registro
        THIS.this_lEmEdicao               = .F.
        THIS.this_lNovoRegistro           = .F.
        THIS.this_lDadosAlterados         = .F.
        THIS.this_cMensagemErro           = ""
        THIS.this_lErroExibido            = .F.
        THIS.this_nTotalOperacoes         = 0
        THIS.this_lOperacaoJaDigitada     = .F.
        THIS.this_lConferenciaEmAndamento = .F.

        RETURN .T.
    ENDPROC

    *==========================================================================
    * FASE 2/8 - ACESSO A DADOS E CONTRATO CRUD
    *==========================================================================

    *--------------------------------------------------------------------------
    * MontarEmpDnps - chave POSICIONAL de SigCdNec.empdnps char(33)
    *
    * Legado (nas duas colunas da grade):
    *   ThisForm.poDataMgr.CursorQuery('SigCdNec', 'crSigCdNec', 'EmpDNps',
    *                                  _Empr + Dopps + Str(Numps, 10))
    *
    * Emps char(3) + Dopps char(20) + Str(Numps, 10) = 33, que bate com
    * empdnps char(33) do schema. O padding FAZ PARTE da chave (CLAUDE.md #42):
    * ALLTRIM nas partes encurta a chave, o SELECT devolve ZERO linhas em
    * silencio e a tela passa a dizer "Operacao Nao Cadastrada" para operacao
    * que existe. Por isso PADR explicito, NUNCA ALLTRIM.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE MontarEmpDnps(par_cEmps, par_cDopps, par_nNumps)
        RETURN PADR(par_cEmps, 3) + PADR(par_cDopps, 20) + STR(par_nNumps, 10)
    ENDPROC

    *--------------------------------------------------------------------------
    * ConsultarRegistro - equivalente ao
    * ThisForm.poDataMgr.CursorQuery(tabela, alias, campoChave, valor, campos)
    * do legado: SELECT <campos> FROM <tabela> WHERE <condicao> INTO <alias>.
    *
    * Fecha o alias anterior ANTES do SQLEXEC: reconsultar por cima de um alias
    * aberto com buffer sujo estoura "Table buffer contains uncommitted
    * changes". O fechamento eh so USE IN - TABLEREVERT sem buffering dispara
    * o erro 1586 (CLAUDE.md #52), e USE IN fecha o alias mesmo com buffer
    * sujo, entao o TABLEREVERT nunca foi necessario aqui.
    *
    * Devolve .T. apenas quando a consulta teve sucesso E trouxe pelo menos 1
    * linha - eh o equivalente ao "If Not Eof()" que cerca cada CursorQuery no
    * legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConsultarRegistro(par_cTabela, par_cAlias, par_cWhere, par_cCampos)
        LOCAL loc_cSQL, loc_nResultado, loc_cCampos, loc_lSucesso

        loc_lSucesso = .F.

        *-- Handle invalido dispara EXCECAO no SQLEXEC (nao devolve -1), por
        *-- isso o guard vem antes e nao depois. Os IF ficam ANINHADOS porque
        *-- VFP9 nao faz short-circuit em AND.
        IF TYPE("gnConnHandle") = "N"
            IF gnConnHandle > 0
                IF USED(par_cAlias)
                    USE IN (par_cAlias)
                ENDIF

                loc_cCampos = IIF(VARTYPE(par_cCampos) = "C" AND !EMPTY(par_cCampos), par_cCampos, "*")

                loc_cSQL = "SELECT " + loc_cCampos + ;
                           " FROM " + par_cTabela + ;
                           " WHERE " + par_cWhere

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cAlias)

                IF loc_nResultado < 0
                    THIS.this_cMensagemErro = "Erro ao consultar " + par_cTabela + CHR(13) + CapturarErroSQL()
                ELSE
                    IF USED(par_cAlias)
                        loc_lSucesso = (RECCOUNT(par_cAlias) > 0)
                    ENDIF
                ENDIF
            ELSE
                THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados indispon" + CHR(237) + "vel."
            ENDIF
        ELSE
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados indispon" + CHR(237) + "vel."
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarCursorOperacoes - equivalente ao Load legado:
    *   Create Cursor TmpEnc (Dopps c(20), Numps n(10))
    *   Index On Dopps + Str(Numps, 10) Tag TmpEnc
    *   Set Order To
    *   Append Blank
    *
    * Os nomes das colunas (Dopps / Numps) sao CONTRATO: o SIGPRCPRBO le este
    * cursor com SCAN FOR !EMPTY(Dopps) AND !EMPTY(Numps) e monta a chave do
    * documento a partir delas - renomear qualquer uma quebra a conferencia
    * sem erro nenhum na tela.
    *
    * Idempotente de proposito: com o alias JA aberto o metodo nao recria nada.
    * Recriar fecharia o alias que o Grid usa como RecordSource, o que zera o
    * ColumnCount e destroi o que foi posto nas Columns por AddObject.
    *--------------------------------------------------------------------------
    PROCEDURE CriarCursorOperacoes()
        LOCAL loc_lSucesso, loc_oErro, loc_cAlias

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoes

        TRY
            IF USED(loc_cAlias)
                *-- Alias ja ligado ao Grid: preservar
                loc_lSucesso = .T.
            ELSE
                CREATE CURSOR (loc_cAlias) (Dopps C(20), Numps N(10))
                SELECT (loc_cAlias)
                INDEX ON Dopps + STR(Numps, 10) TAG TmpEnc
                SET ORDER TO
                APPEND BLANK
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CriarCursorOperacoes")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCursorOperacoes - devolve a grade ao estado inicial do Load legado
    * (uma unica linha em branco), SEM fechar o alias, para nao derrubar o
    * RecordSource do Grid.
    *
    * Usa DELETE ALL + APPEND BLANK, e nao ZAP: ZAP em data session privada
    * (o form eh DataSession = 2) trava o VFP9.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCursorOperacoes()
        LOCAL loc_lSucesso, loc_oErro, loc_cAlias

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoes

        TRY
            IF USED(loc_cAlias)
                SELECT (loc_cAlias)
                SET DELETED ON
                DELETE ALL
                APPEND BLANK
                GO TOP
                loc_lSucesso = .T.
            ELSE
                loc_lSucesso = THIS.CriarCursorOperacoes()
            ENDIF

            THIS.this_cOperacao           = ""
            THIS.this_nNumeroOperacao     = 0
            THIS.this_nTotalOperacoes     = 0
            THIS.this_lOperacaoJaDigitada = .F.
            THIS.this_cValorDigitado      = ""
            THIS.this_cChaveBusca         = ""
            THIS.this_nNumeroDigitado     = 0
            THIS.this_lBuscaPorNumeroDop  = .F.
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em LimparCursorOperacoes")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarParametros - equivalente aos dois CursorQuery do Init legado:
    *   ThisForm.poDataMgr.CursorQuery('SigCdPam', 'crSigCdPam')
    *   ThisForm.poDataMgr.CursorQuery('SigCdPac', 'crSigCdPac')
    *
    * SigCdPam e SigCdPac sao tabelas de LINHA UNICA (PK cidchaves) - NAO
    * levam filtro por empresa, igual ao legado, que consulta sem Where.
    * Sao os mesmos parametros que o dialogo de conferencia consome.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarParametros()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF THIS.ConsultarRegistro("SigCdPam", THIS.this_cCursorParametros, "1 = 1", ;
                    "GruConfs, ConConfs, GruReservs, ConReservs, GrupoEsts, ContaEsts, DopeCitens, TransfEncs")

                SELECT (THIS.this_cCursorParametros)
                THIS.this_cGrupoConfirmacao  = TratarNulo(GruConfs, "")
                THIS.this_cContaConfirmacao  = TratarNulo(ConConfs, "")
                THIS.this_cGrupoReserva      = TratarNulo(GruReservs, "")
                THIS.this_cContaReserva      = TratarNulo(ConReservs, "")
                THIS.this_cGrupoEstoque      = TratarNulo(GrupoEsts, "")
                THIS.this_cContaEstoque      = TratarNulo(ContaEsts, "")
                THIS.this_cOperacaoCiteItens = TratarNulo(DopeCitens, "")
                THIS.this_cOperacaoTransfEnc = TratarNulo(TransfEncs, "")
                loc_lSucesso = .T.
            ELSE
                IF EMPTY(THIS.this_cMensagemErro)
                    THIS.this_cMensagemErro = "Configura" + CHR(231) + CHR(227) + "o de Par" + CHR(226) + ;
                        "metros do Sistema N" + CHR(227) + "o Encontrado!!!"
                ENDIF
            ENDIF

            *-- SigKeys (SigCdPac) eh o sufixo da chave cidchaves dos documentos
            *-- gerados pela conferencia. No legado o Init le crSigCdPac logo
            *-- depois de crSigCdPam.
            IF loc_lSucesso
                IF THIS.ConsultarRegistro("SigCdPac", THIS.this_cCursorParametrosComplementares, "1 = 1", "SigKeys")
                    SELECT (THIS.this_cCursorParametrosComplementares)
                    THIS.this_cSigKey = TratarNulo(SigKeys, "")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CarregarParametros")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * InterpretarValorDigitado - reproduz o cabecalho do Column1.Text1.Valid
    * legado, que decide a FORMA de busca pelos 2 primeiros caracteres:
    *
    *   _Oper = Left(Alltrim(This.Value), 2)
    *   If IsDigit(Left(_Oper,1)) And IsDigit(Right(_Oper,1)) And Len(...) = 12
    *       Set Order To NDopps
    *       _Chave = _Oper
    *       _Numes = Val(Right(Alltrim(This.Value), 10))
    *   Else
    *       Set Order To Dopps
    *       _Chave = This.Value
    *       _Numes = 0
    *   EndIf
    *
    * Ou seja: 12 caracteres comecando por 2 digitos sao lidos como
    * <ndopps de 2 digitos> + <numps de 10 digitos>; qualquer outra coisa eh o
    * proprio Dopps. O estado fica nas properties this_cChaveBusca /
    * this_nNumeroDigitado / this_lBuscaPorNumeroDop, que o
    * CarregarOperacaoProducao consome logo em seguida.
    *--------------------------------------------------------------------------
    PROCEDURE InterpretarValorDigitado(par_cValor)
        LOCAL loc_cValor, loc_cOper

        loc_cValor = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), "")
        loc_cOper  = LEFT(loc_cValor, 2)

        THIS.this_cValorDigitado = loc_cValor

        IF LEN(loc_cValor) = 12 AND ISDIGIT(LEFT(loc_cOper, 1)) AND ISDIGIT(RIGHT(loc_cOper, 1))
            THIS.this_lBuscaPorNumeroDop = .T.
            THIS.this_cChaveBusca        = loc_cOper
            THIS.this_nNumeroDigitado    = VAL(RIGHT(loc_cValor, 10))
        ELSE
            THIS.this_lBuscaPorNumeroDop = .F.
            THIS.this_cChaveBusca        = loc_cValor
            THIS.this_nNumeroDigitado    = 0
        ENDIF

        RETURN THIS.this_lBuscaPorNumeroDop
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarOperacaoProducao - equivalente ao Seek(_Chave) sobre crSigCdOpd
    * do Column1.Text1.Valid legado, nas duas ordens que ele usa:
    *
    *   Set Order To NDopps -> procura pelo numero da operacao (ndopps)
    *   Set Order To Dopps  -> procura pelo codigo da operacao (dopps)
    *
    * No legado os dois SEEK correm sobre o cursor crSigCdOpd inteiro, trazido
    * por CursorQuery('SigCdOpd','crSigCdOpd') SEM filtro - SigCdOpd nao tem
    * coluna de empresa, eh catalogo global, por isso aqui tambem nao entra
    * filtro de empresa.
    *
    * O ramo NDopps consulta por NUMERO: ndopps eh numeric(3,0) no schema, e o
    * que o legado le dos 2 primeiros caracteres eh justamente esse numero -
    * por isso o valor entra como VAL(), que eh a unica forma com tipo correto
    * contra a coluna numerica.
    *
    * Devolve .T. quando achou e carregou as properties this_cOpd*/this_nOpd*.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarOperacaoProducao(par_cValor)
        LOCAL loc_lSucesso, loc_oErro, loc_cWhere, loc_cAlias

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoesProducao

        TRY
            THIS.InterpretarValorDigitado(par_cValor)

            IF EMPTY(THIS.this_cChaveBusca)
                THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
            ELSE
                IF THIS.this_lBuscaPorNumeroDop
                    loc_cWhere = "ndopps = " + FormatarNumeroSQL(VAL(THIS.this_cChaveBusca), 0)
                ELSE
                    loc_cWhere = "RTRIM(dopps) = " + EscaparSQL(RTRIM(THIS.this_cChaveBusca))
                ENDIF

                IF THIS.ConsultarRegistro("SigCdOpd", loc_cAlias, loc_cWhere, ;
                        "dopps, ndopps, etiqs, tipos, cidchaves")

                    SELECT (loc_cAlias)
                    GO TOP

                    THIS.this_cOpdOperacao  = TratarNulo(dopps, "")
                    THIS.this_nOpdNumeroDop = TratarNulo(ndopps, 0)
                    THIS.this_nOpdEtiquetas = TratarNulo(etiqs, 0)
                    THIS.this_cOpdTipo      = TratarNulo(tipos, "")
                    THIS.this_cOpdCidChave  = TratarNulo(cidchaves, "")

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CarregarOperacaoProducao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarListaOperacoesProducao - popula o cursor que alimenta o browse
    * de selecao do legado:
    *
    *   loBrowse = CreateObject('fwBuscaSel', 'crSigCdOpd', 'Dopps',
    *                           This.Value, 'Movimentacoes de producao')
    *   loBrowse.AddColuna('Dopps', '', 'Movimentacao', .t., 'Dopps')
    *
    * O fwBuscaSel do legado navega o crSigCdOpd JA carregado (sem filtro) e
    * posiciona pelo valor digitado; aqui o filtro vira prefixo no SQL, com
    * fallback para a lista completa quando o prefixo nao casa nada - assim o
    * usuario nunca ve o picker vazio.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarListaOperacoesProducao(par_cFiltro)
        LOCAL loc_lSucesso, loc_oErro, loc_cFiltro, loc_cAlias, loc_cWhere

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoesProducao
        loc_cFiltro  = IIF(VARTYPE(par_cFiltro) = "C", ALLTRIM(par_cFiltro), "")

        TRY
            IF !EMPTY(loc_cFiltro)
                loc_cWhere = "dopps LIKE " + EscaparSQL(RTRIM(loc_cFiltro) + "%")
                loc_lSucesso = THIS.ConsultarRegistro("SigCdOpd", loc_cAlias, loc_cWhere, ;
                                   "dopps, ndopps, etiqs, tipos, cidchaves")
            ENDIF

            IF !loc_lSucesso
                loc_lSucesso = THIS.ConsultarRegistro("SigCdOpd", loc_cAlias, "1 = 1", ;
                                   "dopps, ndopps, etiqs, tipos, cidchaves")
            ENDIF

            IF loc_lSucesso
                SELECT (loc_cAlias)
                GO TOP
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CarregarListaOperacoesProducao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarEtiquetasOperacao - "Operacao Invalida!!!" do legado.
    *
    *   If crSigCdOpd.Etiqs <> 1
    *       =Messagebox('Operacao Invalida!!!', 32, '')
    *       Return 0
    *   EndIf
    *
    * Fica em metodo proprio porque no legado esta checagem roda SO no ramo em
    * que o SEEK falhou e o browse foi aberto - operacao digitada com acerto
    * exato NAO passa por ela. A condicao que CERCA a validacao tambem eh
    * regra, por isso quem decide chamar eh o caminho do browse, no Form.
    *
    * etiqs eh numeric(1,0) no schema, logo chega SEMPRE como numerico - a
    * comparacao eh com 1, nunca com .T.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarEtiquetasOperacao()
        LOCAL loc_lValido

        loc_lValido = (THIS.this_nOpdEtiquetas = 1)

        IF !loc_lValido
            THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarNecessidade - equivalente ao CursorQuery('SigCdNec',
    * 'crSigCdNec', 'EmpDNps', _Empr + Dopps + Str(Numps,10)) que as DUAS
    * colunas da grade executam, seguido do "If Eof()".
    *
    * Devolve .F. e deixa a mensagem "Operacao Nao Cadastrada!!!" quando a
    * ordem de producao nao existe para a empresa corrente.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarNecessidade(par_cDopps, par_nNumps)
        LOCAL loc_lSucesso, loc_oErro, loc_cChave, loc_cAlias

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorNecessidade

        TRY
            loc_cChave = THIS.MontarEmpDnps(THIS.this_cEmpresa, par_cDopps, par_nNumps)
            THIS.this_cEmpDnps = loc_cChave

            IF THIS.ConsultarRegistro("SigCdNec", loc_cAlias, ;
                    "empdnps = " + EscaparSQL(loc_cChave), ;
                    "emps, dopps, numps, datas, nops, grupoos, contaos, grupods, contads, cidchaves, empdnps")

                loc_lSucesso = THIS.CarregarDoCursor(loc_cAlias)
            ELSE
                THIS.LimparDadosNecessidade()
                THIS.this_cEmpDnps = loc_cChave
                THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o N" + CHR(227) + ;
                    "o Cadastrada!!!"
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CarregarNecessidade")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - mapeia a linha CORRENTE do cursor de SigCdNec para as
    * properties this_cNec*/this_nNec*/this_dNec*.
    *
    * SELECT (alias) ANTES de ler os campos, e campo acessado direto (sem
    * alias e sem parenteses): (variavel).campo eh sintaxe invalida em VFP9.
    * O guard de EOF eh obrigatorio - ler campo com o cursor em EOF devolve
    * valor vazio e faz o registro parecer carregado.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF VARTYPE(par_cAliasCursor) = "C" AND !EMPTY(par_cAliasCursor)
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                IF RECCOUNT(par_cAliasCursor) > 0
                    IF EOF(par_cAliasCursor) OR BOF(par_cAliasCursor)
                        GO TOP
                    ENDIF
                ENDIF

                IF !EOF(par_cAliasCursor)
                    THIS.this_cNecEmpresa      = TratarNulo(emps, "")
                    THIS.this_cNecOperacao     = TratarNulo(dopps, "")
                    THIS.this_nNecNumero       = TratarNulo(numps, 0)
                    *-- datas eh datetime NULL: ConverterParaData normaliza
                    *-- DATE/DATETIME/CHAR. TTOD() aqui dispararia o erro 11
                    *-- quando o valor chega como DATE (CLAUDE.md #16).
                    THIS.this_dNecDataEncerra  = ConverterParaData(TratarNulo(datas, {}))
                    THIS.this_nNecNumeroOP     = TratarNulo(nops, 0)
                    THIS.this_cNecGrupoOrigem  = TratarNulo(grupoos, "")
                    THIS.this_cNecContaOrigem  = TratarNulo(contaos, "")
                    THIS.this_cNecGrupoDestino = TratarNulo(grupods, "")
                    THIS.this_cNecContaDestino = TratarNulo(contads, "")
                    THIS.this_cNecCidChave     = TratarNulo(cidchaves, "")
                    THIS.this_cEmpDnps         = TratarNulo(empdnps, "")

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDadosNecessidade - zera so o bloco de SigCdNec, usado quando a
    * consulta por EmpDNps nao acha a ordem de producao. Sem isso as
    * properties ficariam com o resultado da linha ANTERIOR da grade e a
    * validacao de data compararia a data errada.
    *--------------------------------------------------------------------------
    PROCEDURE LimparDadosNecessidade()
        THIS.this_cNecEmpresa      = ""
        THIS.this_cNecOperacao     = ""
        THIS.this_nNecNumero       = 0
        THIS.this_dNecDataEncerra  = {}
        THIS.this_nNecNumeroOP     = 0
        THIS.this_cNecGrupoOrigem  = ""
        THIS.this_cNecContaOrigem  = ""
        THIS.this_cNecGrupoDestino = ""
        THIS.this_cNecContaDestino = ""
        THIS.this_cNecCidChave     = ""
        THIS.this_cEmpDnps         = ""

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDataEncerramento - "Data do Encerramento Maior Que a Data
    * Informada!!!" do Column2.Text1.Valid legado:
    *
    *   If (Dtos(crSigCdNec.Datas) > Dtos(ThisForm.Get_Data.Value))
    *
    * Comparacao com precisao de DIA (eh o que DTOS faz), sobre a data que o
    * usuario informou no campo "Data :". Os dois lados passam por
    * ConverterParaData porque o valor do campo chega como DATE e o da coluna
    * como DATETIME.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDataEncerramento()
        LOCAL loc_lValido, loc_dEncerramento, loc_dInformada

        loc_dEncerramento = ConverterParaData(THIS.this_dNecDataEncerra)
        loc_dInformada    = ConverterParaData(THIS.this_dDataConferencia)

        loc_lValido = !(DTOS(loc_dEncerramento) > DTOS(loc_dInformada))

        IF !loc_lValido
            THIS.this_cMensagemErro = "Data do Encerramento Maior Que a Data Informada!!!"
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *--------------------------------------------------------------------------
    * OperacaoJaDigitada - "Operacao Ja Digitada!!!" do legado, presente nas
    * DUAS colunas da grade: procura na propria grade outra linha com o mesmo
    * par Dopps/Numps, ignorando a linha corrente.
    *
    * O legado faz Seek sobre o TAG TmpEnc e compara o RECNO com o da linha em
    * edicao; aqui o SCAN cobre o mesmo caso sem depender da ordem ativa, e o
    * RECNO corrente eh REPOSTO ao final - metodo que navega o cursor da grade
    * sem repor a posicao move a linha em foco do usuario.
    *--------------------------------------------------------------------------
    PROCEDURE OperacaoJaDigitada(par_cDopps, par_nNumps, par_nRecnoAtual)
        LOCAL loc_lAchou, loc_nRecnoOrigem, loc_nRecnoIgnorar, loc_cAlias, loc_cDopps, loc_nNumps

        loc_lAchou = .F.
        loc_cAlias = THIS.this_cCursorOperacoes
        loc_cDopps = IIF(VARTYPE(par_cDopps) = "C", RTRIM(par_cDopps), "")
        loc_nNumps = IIF(VARTYPE(par_nNumps) = "N", par_nNumps, 0)

        THIS.this_lOperacaoJaDigitada = .F.

        IF USED(loc_cAlias) AND !EMPTY(loc_cDopps)
            SELECT (loc_cAlias)
            loc_nRecnoOrigem  = RECNO()
            loc_nRecnoIgnorar = IIF(VARTYPE(par_nRecnoAtual) = "N", par_nRecnoAtual, loc_nRecnoOrigem)

            SCAN FOR RTRIM(Dopps) == loc_cDopps AND Numps = loc_nNumps
                IF RECNO() != loc_nRecnoIgnorar
                    loc_lAchou = .T.
                    EXIT
                ENDIF
            ENDSCAN

            *-- Repor a posicao da grade (vale inclusive quando o SCAN terminou
            *-- em EOF, que eh o caso em que nada foi encontrado)
            IF BETWEEN(loc_nRecnoOrigem, 1, RECCOUNT(loc_cAlias))
                GO (loc_nRecnoOrigem) IN (loc_cAlias)
            ENDIF
        ENDIF

        IF loc_lAchou
            THIS.this_lOperacaoJaDigitada = .T.
            THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o J" + CHR(225) + " Digitada!!!"
        ENDIF

        RETURN loc_lAchou
    ENDPROC

    *--------------------------------------------------------------------------
    * GravarOperacaoNaGrade - equivalente ao
    *   Replace Dopps With crSigCdOpd.Dopps, Numps With _Numes In TmpEnc
    * do Column1.Text1.Valid legado. Grava na linha indicada (default: a
    * corrente) e repoe o RECNO.
    *
    * O Dopps entra com PADR(.,20) porque a coluna da grade eh C(20) e eh ela
    * que forma a chave do documento no dialogo de conferencia.
    *--------------------------------------------------------------------------
    PROCEDURE GravarOperacaoNaGrade(par_cDopps, par_nNumps, par_nRecno)
        LOCAL loc_lSucesso, loc_cAlias, loc_nRecnoOrigem, loc_nRecnoAlvo
        LOCAL loc_cDopps, loc_nNumps

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoes
        loc_cDopps   = PADR(IIF(VARTYPE(par_cDopps) = "C", par_cDopps, ""), 20)
        loc_nNumps   = IIF(VARTYPE(par_nNumps) = "N", par_nNumps, 0)

        IF USED(loc_cAlias)
            SELECT (loc_cAlias)
            loc_nRecnoOrigem = RECNO()
            loc_nRecnoAlvo   = IIF(VARTYPE(par_nRecno) = "N", par_nRecno, loc_nRecnoOrigem)

            IF BETWEEN(loc_nRecnoAlvo, 1, RECCOUNT(loc_cAlias))
                GO (loc_nRecnoAlvo) IN (loc_cAlias)

                REPLACE Dopps WITH loc_cDopps, ;
                        Numps WITH loc_nNumps ;
                    IN (loc_cAlias)

                THIS.this_cOperacao       = RTRIM(loc_cDopps)
                THIS.this_nNumeroOperacao = loc_nNumps

                IF BETWEEN(loc_nRecnoOrigem, 1, RECCOUNT(loc_cAlias))
                    GO (loc_nRecnoOrigem) IN (loc_cAlias)
                ENDIF

                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparOperacaoDaGrade - equivalente ao
    *   Replace Dopps With ' ', Numps With 0 In TmpEnc
    * que o legado executa nas DUAS colunas logo apos "Operacao Ja Digitada".
    *--------------------------------------------------------------------------
    PROCEDURE LimparOperacaoDaGrade(par_nRecno)
        RETURN THIS.GravarOperacaoNaGrade("", 0, par_nRecno)
    ENDPROC

    *--------------------------------------------------------------------------
    * ContarOperacoesValidas - conta as linhas da grade com Dopps E Numps
    * preenchidos, que eh o criterio do Processar legado
    * (Delete All For Empty(Dopps) Or Empty(Numps) seguido de Go Top / If Eof)
    * e o MESMO criterio do SCAN FOR !EMPTY(Dopps) AND !EMPTY(Numps) do
    * dialogo de conferencia. Repoe o RECNO corrente ao final.
    *--------------------------------------------------------------------------
    PROCEDURE ContarOperacoesValidas()
        LOCAL loc_nTotal, loc_cAlias, loc_nRecnoOrigem

        loc_nTotal = 0
        loc_cAlias = THIS.this_cCursorOperacoes

        IF USED(loc_cAlias)
            SELECT (loc_cAlias)
            loc_nRecnoOrigem = RECNO()

            COUNT FOR !EMPTY(Dopps) AND !EMPTY(Numps) TO loc_nTotal

            IF BETWEEN(loc_nRecnoOrigem, 1, RECCOUNT(loc_cAlias))
                GO (loc_nRecnoOrigem) IN (loc_cAlias)
            ENDIF
        ENDIF

        THIS.this_nTotalOperacoes = loc_nTotal

        RETURN loc_nTotal
    ENDPROC

    *--------------------------------------------------------------------------
    * RemoverLinhasIncompletas - equivalente ao
    *   Select TmpEnc / Delete All For Empty(Dopps) Or Empty(Numps) / Go Top
    * do Processar legado.
    *
    * SET DELETED ON acompanha o DELETE de proposito: no legado quem liga isso
    * eh o fConfigGeral do startup, e sem ele as linhas apagadas continuariam
    * visiveis na grade e seriam lidas de novo pelo dialogo filho. Nao eh
    * restaurado depois justamente para que a grade nao volte a exibi-las.
    *--------------------------------------------------------------------------
    PROCEDURE RemoverLinhasIncompletas()
        LOCAL loc_lSucesso, loc_oErro, loc_cAlias

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoes

        TRY
            IF USED(loc_cAlias)
                SELECT (loc_cAlias)
                SET DELETED ON
                DELETE ALL FOR EMPTY(Dopps) OR EMPTY(Numps)
                GO TOP
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Grade de opera" + CHR(231) + CHR(245) + "es indispon" + ;
                    CHR(237) + "vel."
            ENDIF

            THIS.ContarOperacoesValidas()
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em RemoverLinhasIncompletas")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDados - reune as validacoes que o legado exige ANTES de entregar o
    * processamento ao dialogo de conferencia:
    *
    *   (1) Processar.Click: "Ao Menos Uma Operacao Deve Ser Informada!!!"
    *   (2) Column2.Text1.Valid, por linha: a ordem de producao tem de existir
    *       em SigCdNec ("Operacao Nao Cadastrada!!!") e a data de
    *       encerramento nao pode ser maior que a data informada
    *       ("Data do Encerramento Maior Que a Data Informada!!!")
    *
    * As mensagens sao as do legado, palavra por palavra, porque sao elas que o
    * usuario conhece. O RECNO da grade eh reposto ao final.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_cAlias, loc_nRecnoOrigem
        LOCAL loc_cDopps, loc_nNumps

        THIS.this_cMensagemErro = ""
        loc_lValido = .T.
        loc_cAlias  = THIS.this_cCursorOperacoes

        IF THIS.ContarOperacoesValidas() = 0
            loc_lValido = .F.
            THIS.this_cMensagemErro = "Ao Menos Uma Opera" + CHR(231) + CHR(227) + ;
                "o Deve Ser Informada!!!"
        ENDIF

        IF loc_lValido AND USED(loc_cAlias)
            SELECT (loc_cAlias)
            loc_nRecnoOrigem = RECNO()

            SCAN FOR !EMPTY(Dopps) AND !EMPTY(Numps)
                loc_cDopps = Dopps
                loc_nNumps = Numps

                IF THIS.CarregarNecessidade(loc_cDopps, loc_nNumps)
                    IF !THIS.ValidarDataEncerramento()
                        loc_lValido = .F.
                    ENDIF
                ELSE
                    loc_lValido = .F.
                ENDIF

                *-- CarregarNecessidade troca a area corrente (SQLEXEC) - voltar
                *-- para a grade antes de o SCAN avancar
                SELECT (loc_cAlias)

                IF !loc_lValido
                    EXIT
                ENDIF
            ENDSCAN

            IF BETWEEN(loc_nRecnoOrigem, 1, RECCOUNT(loc_cAlias))
                GO (loc_nRecnoOrigem) IN (loc_cAlias)
            ENDIF
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDados - reset completo do BO (chamado pelo Encerrar e pelo reinicio
    * do processo). Mantem o contexto de sessao (empresa/usuario) e os
    * parametros do sistema, que nao mudam durante a vida do form.
    *--------------------------------------------------------------------------
    PROCEDURE LimparDados()
        DODEFAULT()

        THIS.LimparDadosNecessidade()

        THIS.this_cOpdOperacao            = ""
        THIS.this_nOpdNumeroDop           = 0
        THIS.this_nOpdEtiquetas           = 0
        THIS.this_cOpdTipo                = ""
        THIS.this_cOpdCidChave            = ""
        THIS.this_cValorDigitado          = ""
        THIS.this_cChaveBusca             = ""
        THIS.this_nNumeroDigitado         = 0
        THIS.this_lBuscaPorNumeroDop      = .F.
        THIS.this_lOperacaoJaDigitada     = .F.
        THIS.this_cOperacao               = ""
        THIS.this_nNumeroOperacao         = 0
        THIS.this_nTotalOperacoes         = 0
        THIS.this_lConferenciaEmAndamento = .F.

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - chave do registro de SigCdNec que a grade resolveu
    * por ultimo (cidchaves char(20), constraint sigcdnec_cidchaves).
    *
    * Quando o registro ainda nao foi carregado, devolve a chave posicional
    * EmpDNps, que eh o que identifica a ordem de producao procurada. Eh este
    * valor que o RegistrarAuditoria herdado de BusinessBase grava na coluna
    * ChaveRegistro de LogAuditoria - por isso a base nao precisa ser
    * sobrescrita aqui: com a chave certa, o comportamento herdado ja esta
    * correto.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave

        loc_cChave = ALLTRIM(NVL(THIS.this_cNecCidChave, ""))

        IF EMPTY(loc_cChave)
            loc_cChave = ALLTRIM(NVL(THIS.this_cEmpDnps, ""))
        ENDIF

        RETURN loc_cChave
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir / Atualizar / ExecutarExclusao
    *
    * Esta tela NAO mantem o cadastro de SigCdNec: o legado so CONSULTA a ordem
    * de producao (CursorQuery por EmpDNps) para validar cada linha digitada, e
    * nenhum Replace/Insert/Update do dump tem SigCdNec como destino. A
    * gravacao da conferencia (SigMvCab / SigMvItn / SigMvHst e o
    * reposicionamento das etiquetas em SigOpEtq) acontece no dialogo filho
    * FormSIGPRCPR / SIGPRCPRBO, que o Processar abre com
    * "Do Form SigPrCpr with ThisForm" - e eh la que a auditoria eh registrada.
    *
    * Escrever um INSERT/UPDATE de SigCdNec aqui seria INVENTAR gravacao que o
    * legado nao faz: a lista de colunas viria de adivinhacao e um unico
    * registro gravado por engano corrompe a ordem de producao, violando o
    * PILAR 2. Por isso os tres metodos RECUSAM a operacao, explicitamente.
    *
    * O motivo de sobrescrever em vez de herdar eh a MENSAGEM: o texto herdado
    * de BusinessBase eh de desenvolvedor, e o ExibirFalha o levaria cru ate o
    * usuario. Aqui ele vira uma frase que diz o que fazer.
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        THIS.this_cMensagemErro = "A Ordem de Produ" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o " + ;
            CHR(233) + " cadastrada por esta tela." + CHR(13) + ;
            "Use o Processar para efetuar a Confer" + CHR(234) + "ncia e Reserva de Produ" + ;
            CHR(231) + CHR(227) + "o."
        RETURN .F.
    ENDPROC

    PROCEDURE Atualizar()
        THIS.this_cMensagemErro = "A Ordem de Produ" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o " + ;
            CHR(233) + " alterada por esta tela." + CHR(13) + ;
            "Use o Processar para efetuar a Confer" + CHR(234) + "ncia e Reserva de Produ" + ;
            CHR(231) + CHR(227) + "o."
        RETURN .F.
    ENDPROC

    PROTECTED PROCEDURE ExecutarExclusao()
        THIS.this_cMensagemErro = "A Ordem de Produ" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o " + ;
            CHR(233) + " exclu" + CHR(237) + "da por esta tela."
        RETURN .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - fecha os cursores que este BO abriu, equivalente ao
    * ThisForm.poDataMgr.Release do Release legado. O cursor da grade
    * (this_cCursorOperacoes) eh fechado por ULTIMO porque eh o RecordSource do
    * Grid. DODEFAULT() eh a ultima linha: sem ele a cadeia de heranca eh
    * quebrada e o BusinessBase.Destroy nao roda.
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_oErro

        TRY
            IF USED(THIS.this_cCursorNecessidade)
                USE IN (THIS.this_cCursorNecessidade)
            ENDIF

            IF USED(THIS.this_cCursorOperacoesProducao)
                USE IN (THIS.this_cCursorOperacoesProducao)
            ENDIF

            IF USED(THIS.this_cCursorParametros)
                USE IN (THIS.this_cCursorParametros)
            ENDIF

            IF USED(THIS.this_cCursorParametrosComplementares)
                USE IN (THIS.this_cCursorParametrosComplementares)
            ENDIF

            IF USED(THIS.this_cCursorOperacoes)
                USE IN (THIS.this_cCursorOperacoes)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em Destroy")
        ENDTRY

        DODEFAULT()
    ENDPROC
ENDDEFINE

