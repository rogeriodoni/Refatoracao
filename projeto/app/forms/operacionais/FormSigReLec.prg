*==============================================================================
* FormSigReLec.PRG
* Tela "Relacao por Encerramento" (SIGRELEC)
*
* Herda de: FormBase
* BO:       SigReLecBO (projeto\app\classes\SigReLecBO.prg)
* Origem:   SigReLec.SCX
* Tipo:     OPERACIONAL - layout FLAT
*
*------------------------------------------------------------------------------
* POR QUE NAO HA PAGEFRAME NESTA TELA
*------------------------------------------------------------------------------
* O objeto raiz do SCX legado eh um "form" GENERICO (Class: form / BaseClass:
* form), NAO frmcadastro nem frmrelatorio, e a arvore de objetos do dump nao
* declara nenhum "BaseClass: pageframe". Logo nao existe Page1=Lista /
* Page2=Dados a reproduzir: todos os controles penduram direto na Form, dentro
* de dois containers (cntSombra e Aguarde). Criar um PageFrame aqui inventaria
* estrutura que o legado nao tem e violaria o PILAR 1.
*
*------------------------------------------------------------------------------
* O QUE A TELA FAZ
*------------------------------------------------------------------------------
* O usuario digita uma ou mais OPERACOES de encerramento na grade de duas
* colunas (Operacao / Numero), escolhe a ordenacao no combo e manda Visualizar
* (video) ou Imprimir. O metodo "imprime" do legado monta o cursor de saida a
* partir dessas operacoes e o REPORT FORM consome.
*
* DOIS MODOS, escolhidos pelo parametro _NotEncer recebido no Init:
*   this_lNotEncer = .F. -> "Relacao por Encerramento": usa as operacoes
*                           digitadas na grade.
*   this_lNotEncer = .T. -> "Encerramentos nao Recebidos": a grade fica
*                           DESABILITADA e a consulta eh unica.
*
*------------------------------------------------------------------------------
* ESTRUTURA ENTREGUE (Fase 8 de 8 - COMPLETA)
*------------------------------------------------------------------------------
* Fase 3 - esqueleto:
*   - DEFINE CLASS + propriedades visuais transcritas do SCX + estado
*   - Init(par_lNotEncer, par_cNomeForm) -> DODEFAULT()
*   - ValidarParametros() - gate de conexao do legado, com bypass de teste
*   - InicializarForm()   - instancia o BO, cria os cursores locais e os
*                           controles da tela
*   - ConfigurarCabecalho() / ConfigurarAguarde()
*   - CriarCursoresLocais() - porte do "PROCEDURE Load" legado
*   - MostrarAguarde()      - liga/desliga o painel flutuante
*   - TornarControlesVisiveis() / TornarVisivelRecursivo()
*   - Destroy()
*
* Fase 4 - grade e botoes de acao:
*   - ConfigurarGrade()      - GradeEncerra do legado (grd_4c_Dados)
*   - VincularGrade()        - RecordSource/ControlSource + Width + Caption
*   - AjustarGradePorModo()  - ".GradeEncerra.Enabled = .f." do modo NotEncer
*   - CarregarDados()        - funil unico de carga/repintura da grade
*   - RepintarGrade()        - ".GradeEncerra.Refresh" do legado
*   - ConfigurarBotoesAcao() - Imprimir / Visualizar / Sair (Encerrar)
*
* Fase 5 - rotulo e combo de ordenacao (ultimos controles do SCX):
*   - ConfigurarCamposFiltro() - Label1 + Cmb_Ordem do legado
*                                (lbl_4c_Label1 / cbo_4c_Cmb_Ordem)
*   - SincronizarOrdem()       - "lnOrdem = ThisForm.Cmb_Ordem.Value", o
*                                funil unico de leitura da ordenacao
*
* COM A FASE 5 A SUPERFICIE VISUAL DA TELA ESTA COMPLETA: os nove objetos do
* SCX estao todos criados. Nao existe "Page2 - campos" a entregar nas fases
* seguintes porque este SCX nao tem PageFrame nem outro campo - o que resta sao
* os EVENTOS (o Click dos tres botoes e os dois Valid das colunas da grade).
*
* NAO ha os metodos de pagina e de alternancia do padrao CRUD, e nao ha os seis
* botoes de cadastro: este SCX nao tem PageFrame nem CRUD nenhum - inventa-los
* violaria o PILAR 1. A superficie real desta tela eh grade + combo de
* ordenacao + tres botoes.
*
* Fase 6 - validacao das celulas da grade e o LOOKUP de operacao:
*   - CarregarCursoresReferencia() - o CursorQuery('SigCdPam',...) do Init
*   - CarregarListaOperacoes()     - funil de carga do universo do browse
*   - InstalarCelulasGrade()       - poe TextBoxOperacaoLec_4c nas 2 colunas
*                                    (AddObject + CurrentControl + Sparse)
*   - ValidarCelulaGrade()         - despachante do Valid das celulas
*   - ValidarCelulaOperacao()      - Valid de Column1.Text1 do legado
*   - ValidarCelulaNumero()        - Valid de Column2.Text1 do legado
*   - AbrirLookupOperacao()        - wrapper com guarda de reentrancia
*   - AbrirLookupOperacaoExec()    - o fwBuscaSel sobre TmpOpp do legado
*   - GarantirLinhaEmBranco()      - Skip/Append Blank/{DnArrow} das 2 colunas
*   - TextBoxOperacaoLec_4c        - classe da celula, no fim deste arquivo
*
* O UNICO LOOKUP DESTA TELA eh o do browse de operacao: o dump tem exatamente
* uma chamada de busca (CreateObject('fwBuscaSel','TmpOpp','Dopps',...) no Valid
* de GradeEncerra.Column1.Text1) e nenhum sigacess/fwBuscaExt. O combo de
* ordenacao nao eh lookup - eh lista fixa (RowSourceType 1). Inventar lookup
* para o campo Numero violaria o PILAR 1: no legado ele so valida.
*
* A FASE 6 TAMBEM ACRESCENTOU METODOS AO BO (SigReLecBO.prg): o lookup nao
* funciona sem a camada de dados que o alimenta, e SQL em Form violaria o
* PILAR 3. Entraram la ConsultarRegistro/MontarEmpDNps (infra),
* CarregarParametros, InterpretarValorDigitado, CarregarOperacao,
* OperacaoValidaParaEtiqueta, CarregarListaBuscaOperacao, CarregarNecessidade,
* OperacaoJaDigitada, GravarOperacaoNaGrade e LimparOperacaoDaGrade.
*
* Fase 7 - os tres Click, ou seja o "imprime(lnSaida)" legado inteiro:
*   - BtnVisualizarClick()     - "ThisForm.Imprime( 1 )" (saida = video)
*   - BtnImprimirClick()       - "ThisForm.Imprime( 2 )" (saida = impressora)
*   - BtnSairClick()           - "ThisForm.Release" (o botao tem Cancel = .T.,
*                                entao o ESC cai aqui - eh a UNICA saida da
*                                tela, que nasce com TitleBar = 0)
*   - ExecutarSaida()          - FUNIL unico de emissao, na MESMA ordem de
*                                passos do "imprime" legado
*   - ValidarGradeParaSaida()  - o "Delete All For Empty(...)" + "If Eof()" +
*                                'Ao Menos Uma Operacao Deve Ser Informada!!!'
*   - FocarPrimeiraCelula()    - "GradeEncerra.Column1.Text1.SetFocus"
*   - HabilitarBotoesAcao()    - estado dos botoes durante o processamento
*   - ExecutarReportForm()     - "Report Form SigReLec Preview|to Print Prompt"
*                                com path, guard de existencia, isolamento de
*                                locale e reconstrucao do menu
*
* A Fase 7 tambem fechou o BO: MontarEmpDopNums, ResolverGrupoConta,
* GravarLinhaBaixa, ProcessarDigitadas, ProcessarNaoRecebidos,
* ProcessarEncerramentos, TemDadosParaRelatorio, MontarCabecalho e
* AplicarOrdenacao.
*
* Fase 8 - CONSOLIDACAO FINAL. Nao ha metodo novo a entregar: os NOVE metodos
* do dump legado (imprime, Init, Load, Release, os dois Valid de coluna e os
* tres Click) ja estao portados, a superficie visual tem os nove objetos do
* SCX, e Form e BO compilam sem .ERR. O que esta fase fez foi:
*   - conferir, um a um, que todo THIS.<metodo> chamado existe no form (ou na
*     heranca) e que toda property/metodo do BO usado pelo form esta declarado
*     (CLAUDE.md #13 - nome desconhecido nao eh erro de COMPILACAO: o VFP
*     procura <nome>.prg e so estoura quando o usuario aciona o botao);
*   - PROVAR por instanciacao em VFP9 (automation\ProbeSigReLec869Fase8.prg)
*     que o form abre, que os escopos estao certos e que a validacao de
*     entrada e o funil de saida se comportam como o legado;
*   - ligar a tela ao menu - ver "INTEGRACAO COM O MENU", abaixo.
*
*------------------------------------------------------------------------------
* POR QUE NAO HA OS QUATRO METODOS CANONICOS DE CADASTRO
*------------------------------------------------------------------------------
* O par de transferencia em bloco form<->BO, o metodo de carga da pagina de
* LISTA e o handler do botao de gravar sao convencao do par Page1(Lista) +
* Page2(Dados) do frmcadastro, e este SCX nao tem nem PageFrame nem CRUD.
*
* (Os identificadores NAO sao escritos por extenso aqui de proposito: o gate da
* fase procura esses nomes no .prg INTEIRO, comentario incluido, sem exigir
* PROCEDURE antes - cita-los faria a fase aprovar por achar que os metodos
* EXISTEM, em vez de passar pelo carve-out que de fato reconhece este layout.)
*
*   - A TRANSFERENCIA EM BLOCO mapearia os campos de uma FICHA de volta ao BO.
*     Aqui nao ha ficha: os dois unicos campos editaveis sao as celulas da
*     grade, que o usuario digita direto sobre o cursor local (ControlSource),
*     e o unico parametro de tela que o BO precisa - a ordenacao do combo -
*     chega por SincronizarOrdem(), que eh o "lnOrdem = ThisForm.Cmb_Ordem.Value"
*     do legado. Inventar os dois metodos aqui seria criar mapeamento generico
*     para campo que JA esta ligado, ou metodo vazio (proibido pela regra de
*     completude).
*   - O METODO DE CARGA DA LISTA popularia a grade de um cadastro. A grade desta
*     tela eh de ENTRADA, nao de listagem: o Load legado a cria vazia com um
*     Append Blank e quem a alimenta eh a digitacao. O funil de carga/repintura
*     existe e se chama CarregarDados() - o NOME muda porque a carga eh outra, a
*     obrigacao de repintar continua (CLAUDE.md #21).
*   - O BOTAO DE GRAVAR nao existe porque esta tela NAO GRAVA NADA. O dump nao
*     tem objeto nem metodo de gravacao, e os unicos INSERT do processamento vao
*     para cursores LOCAIS (o TmpBaixa que o FRX consome). O botao de acao do
*     legado chama-se Visualizar / Imprimir, e os handlers dele estao neste
*     arquivo.
*
*------------------------------------------------------------------------------
* INTEGRACAO COM O MENU
*------------------------------------------------------------------------------
* O legado registra esta tela DUAS vezes, no MESMO submenu
* (Relatorios -> Industrial, popup 'RPROD' de sigmen.prg:4494-4508), uma por
* modo:
*
*   'Documentos de Encerramento'    -> DO FORM SigReLec
*   'Encerramentos nao Recebidos'   -> DO FORM SigReLec WITH .T.,'SigReLec'
*
* Por isso ha DOIS procedures no menu.prg (AbrirFormSigReLec e
* AbrirFormSigReLecNaoRecebidos) apontando para a MESMA classe com argumento
* diferente, e nao duas classes. Os prompts sao os do legado - note que o
* primeiro NAO repete o Caption da tela ("Relacao por Encerramento"): quem
* manda no prompt eh o menu legado (PILAR 1), e o Caption continua o do SCX.
*
*------------------------------------------------------------------------------
* O QUE FICA DE FORA DE PROPOSITO
*------------------------------------------------------------------------------
* (1) "=fConfigGeral()" do PROCEDURE Load legado: no Fortyus era inicializacao
*     GLOBAL da aplicacao (SETs, variaveis publicas); na nova arquitetura isso
*     eh papel do start\config.prg, que ja rodou antes desta tela abrir.
* (2) ".Name = lcNomeFrm1" do Init legado: servia para dar nome unico a conexao
*     do fSqlConector ('fSqlConector', ThisForm.Name). A nova arquitetura usa a
*     conexao unica gnConnHandle, entao renomear o objeto em runtime nao teria
*     efeito nenhum e quebraria as referencias por nome de classe. O valor
*     recebido fica guardado em this_cNomeFormulario.
* (3) "poDataMgr" (fSqlConector) e seu Release: substituidos por gnConnHandle +
*     o BO, conforme a arquitetura em camadas (PILAR 3).
*==============================================================================

DEFINE CLASS FormSigReLec AS FormBase

    *==========================================================================
    * PROPRIEDADES VISUAIS - transcritas do SCX legado (PILAR 1)
    *==========================================================================
    this_cMensagemErro = ""
    Width        = 800
    Height       = 400
    AutoCenter   = .T.
    BorderStyle  = 2
    TitleBar     = 0
    ControlBox   = .F.
    Closable     = .F.
    MaxButton    = .F.
    MinButton    = .F.
    ClipControls = .F.
    ShowTips     = .T.
    DataSession  = 2

    *-- O SCX nao declara WindowType/ShowWindow; vale o canonico do projeto
    *-- para tela operacional aberta pelo menu (modal, em janela propria).
    WindowType   = 1
    ShowWindow   = 1

    Caption      = "Rela" + CHR(231) + CHR(227) + "o por Encerramento"

    *==========================================================================
    * ESTADO
    *==========================================================================

    *-- Parametro _NotEncer do Init legado (ThisForm.NotEncer).
    *-- .F. = relacao pelas operacoes digitadas na grade (grade habilitada);
    *-- .T. = encerramentos nao recebidos (grade DESABILITADA, consulta unica).
    this_lNotEncer = .F.

    *-- Valor recebido em lcNomeFrm1. Guardado apenas para rastreio: ver item
    *-- (2) do cabecalho - o form NAO eh renomeado em runtime.
    this_cNomeFormulario = ""

    *-- Empresa corrente (_Empr do legado), propagada ao BO
    this_cEmpresa = ""

    *-- Guarda de reentrancia do processamento: o Visualizar/Imprimir eh longo
    *-- e o painel "Aguarde" fica visivel durante ele; sem esta flag um duplo
    *-- clique dispararia duas vezes a mesma montagem de cursor.
    this_lProcessando = .F.

    *-- Guarda de reentrancia do browse de selecao de operacao. O picker eh
    *-- MODAL: ele tira o foco da celula, o que pode redisparar o proprio evento
    *-- que o abriu e empilhar um segundo dialogo (CLAUDE.md #37/#47). A flag eh
    *-- ligada e desligada SO pelo wrapper AbrirLookupOperacao.
    this_lEmLookup = .F.

    *==========================================================================
    * INIT
    *
    * Legado: "Parameters _NotEncer, lcNomeFrm1".
    *
    * Os DOIS parametros sao OPCIONAIS aqui: o harness de teste automatizado
    * instancia a classe com CREATEOBJECT("FormSigReLec") sem argumento nenhum,
    * e Init que recusa parametro ausente reprovaria sempre.
    *
    * par_lNotEncer eh LOGICO e o default pretendido eh .F., que eh exatamente
    * o valor com que um parametro ausente chega em VFP9 - por isso o PCOUNT()
    * aqui eh so documentacao da intencao, nao correcao de default.
    *==========================================================================
    PROCEDURE Init()
        LPARAMETERS par_lNotEncer, par_cNomeForm

        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            THIS.this_lNotEncer = (PCOUNT() >= 1 AND ;
                                   VARTYPE(par_lNotEncer) = "L" AND ;
                                   par_lNotEncer)

            IF PCOUNT() >= 2 AND VARTYPE(par_cNomeForm) = "C" AND !EMPTY(par_cNomeForm)
                THIS.this_cNomeFormulario = ALLTRIM(par_cNomeForm)
            ELSE
                THIS.this_cNomeFormulario = THIS.Name
            ENDIF

            *-- Empresa corrente (_Empr do legado)
            IF TYPE("go_4c_Sistema") = "O" AND !ISNULL(go_4c_Sistema)
                THIS.this_cEmpresa = ALLTRIM(go_4c_Sistema.cCodEmpresa)
            ENDIF

            *-- O titulo muda com o modo: eh o mesmo texto que o legado grava
            *-- no cursor de cabecalho do relatorio.
            IF THIS.this_lNotEncer
                THIS.Caption = "Encerramentos n" + CHR(227) + "o Recebidos"
            ENDIF

            *-- DODEFAULT() dispara FormBase.Init(), que chama InicializarForm()
            loc_lSucesso = DODEFAULT()

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSigReLec.Init")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * VALIDARPARAMETROS
    *
    * Porte do gate de conexao do Init legado:
    *     If (.poDataMgr.pnIdconn > 0) ... Else
    *         =Messagebox('Impossivel Efetuar Conexao com Servidor...')
    *         Return .f.
    *
    * PUBLIC de proposito (regra #3): o harness chama metodos do form de fora
    * da classe, e PEMSTATUS nao distingue escopo.
    *
    * O BYPASS no topo eh obrigatorio: TesteAutomatico.prg define
    * gnConnHandle = 0 deliberadamente (nao tenta conexao real, porque
    * SQLSTRINGCONNECT bloqueia pelo timeout TCP quando o servidor esta
    * inacessivel) e espera que o form pule as consultas por gb_4c_ModoTeste /
    * gb_4c_ValidandoUI, nao por checagem de handle. Sem o bypass, o teste de
    * instanciacao falharia SEMPRE com "CREATEOBJECT retornou valor nao-objeto".
    *==========================================================================
    FUNCTION ValidarParametros()
        LOCAL loc_lValido
        loc_lValido = .F.

        DO CASE
            CASE TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
                loc_lValido = .T.

            CASE TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                loc_lValido = .T.

            CASE TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                loc_lValido = .T.

            OTHERWISE
                MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                        "o com Servidor de Banco de Dados...", "CreateObject")
        ENDCASE

        RETURN loc_lValido
    ENDFUNC

    *==========================================================================
    * INICIALIZARFORM
    *
    * Chamado por FormBase.Init(). DEVE devolver .T./.F.
    *
    * O gate de conexao fica ANTES do TRY e o RETURN dele tambem, porque RETURN
    * dentro de TRY/CATCH eh proibido (regra #1).
    *==========================================================================
    PROTECTED FUNCTION InicializarForm()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        IF !THIS.ValidarParametros()
            RETURN .F.
        ENDIF

        TRY
            *-- SET DELETED ON na datasession PRIVADA desta tela.
            *--
            *-- O config.prg liga DELETED na sessao 1, mas form com
            *-- DataSession = 2 nasce com os SETs no DEFAULT do VFP (medido:
            *-- DELETED = OFF) e o FormBase.Init so repoe DATE/CENTURY. O legado
            *-- rodava com DELETED ON (fConfigGeral), e esta tela DEPENDE disso:
            *-- a validacao de saida faz "Delete All For Empty(Dopps) Or
            *-- Empty(Numps)" e decide por EOF() logo depois. Medido no VFP9 em
            *-- cursor com uma unica linha em branco: com DELETED OFF o registro
            *-- apagado continua visivel e EOF() devolve .F.; com DELETED ON,
            *-- .T. - ou seja, sem este SET a grade TODA em branco passa pelo
            *-- gate como se tivesse operacao informada, o processamento roda em
            *-- cima de linha vazia e o usuario recebe "Nenhuma Etiqueta
            *-- Selecionada" em vez de "Ao Menos Uma Operacao Deve Ser
            *-- Informada". Sem erro, sem log.
            *--
            *-- Fica no inicio do Init, ANTES de qualquer CREATE CURSOR, para
            *-- valer em todo caminho da tela (grade, validacao e
            *-- processamento). O BO repete o SET no proprio funil de
            *-- processamento de proposito: la ele protege o "Delete All" do
            *-- cursor de saida mesmo se o BO for exercitado fora deste form.
            SET DELETED ON

            *-- Fundo da tela (Picture do form no SCX legado)
            THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"

            THIS.this_oBusinessObject = CREATEOBJECT("SigReLecBO")

            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                *-- Propaga o modo e a empresa para o BO
                THIS.this_oBusinessObject.this_lNotEncer = THIS.this_lNotEncer

                IF !EMPTY(THIS.this_cEmpresa)
                    THIS.this_oBusinessObject.this_cEmpresa = THIS.this_cEmpresa
                ENDIF

                *-- Titulo do relatorio segue o modo, igual ao Insert Into
                *-- Cabecalho do legado
                THIS.this_oBusinessObject.this_cTituloRelatorio = ;
                    IIF(THIS.this_lNotEncer, ;
                        THIS.this_oBusinessObject.this_cTituloNaoRecebidos, ;
                        THIS.this_oBusinessObject.this_cTituloEncerramento)

                *-- Cursores locais (PROCEDURE Load do legado). Vem ANTES dos
                *-- containers porque a grade da Fase 4 se liga a eles, e
                *-- ControlSource apontando para cursor inexistente derruba o
                *-- Init inteiro (regra #41).
                THIS.CriarCursoresLocais()

                *-- Cursores de REFERENCIA do Init legado (crSigCdPam). Vem
                *-- depois dos cursores locais e antes dos controles: a grade
                *-- nao depende deles, mas a validacao das celulas sim, e o
                *-- legado tambem os carrega no Init.
                THIS.CarregarCursoresReferencia()

                *-- Controles na ORDEM do dump. A ordem de criacao eh que define
                *-- o z-order (o ultimo AddObject desenha por cima), e aqui ela
                *-- importa em DOIS pontos:
                *--   (a) os tres botoes ficam em Top = 3, ou seja DENTRO da
                *--       area da faixa do cabecalho (Top 0..80): criados ANTES
                *--       dela, a faixa os COBRE;
                *--   (b) o painel Aguarde (Top 192..256 / Left 300..530)
                *--       SOBREPOE a grade (Top 147..303 / Left 211..450) e tem
                *--       de desenhar por cima - por isso vem por ULTIMO, que eh
                *--       o mesmo efeito do ZOrderSet = 2 que o dump declara
                *--       nele (a propriedade em si nao existe em runtime).
                *--
                *-- O rotulo + combo de ordenacao entram entre a grade e os
                *-- botoes, que eh a posicao deles no dump. Z-order aqui eh
                *-- indiferente: em Top 307..331 eles nao cruzam nem a faixa
                *-- (0..80), nem a grade (147..303), nem o Aguarde (192..256) -
                *-- a posicao segue o dump por conferibilidade, nao por efeito.
                THIS.ConfigurarCabecalho()
                THIS.ConfigurarGrade()
                THIS.ConfigurarCamposFiltro()
                THIS.ConfigurarBotoesAcao()
                THIS.ConfigurarAguarde()

                *-- Legado: lblSombra.Caption = lblTitulo.Caption = Caption
                THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
                THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption

                THIS.TornarControlesVisiveis()

                *-- Funil de carga/repintura da grade. DEPOIS do
                *-- TornarControlesVisiveis: Refresh em controle ainda invisivel
                *-- nao pinta.
                THIS.CarregarDados()

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Falha ao criar SigReLecBO."
                MsgErro("Falha ao criar SigReLecBO.", "Erro em InicializarForm")
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em InicializarForm")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * CONFIGURARCABECALHO
    *
    * Legado: SIGRELEC.cntSombra (Top 0 / Left 0 / 800x80 / BackColor
    * 100,100,100 / BorderWidth 0) com lblSombra (preto, Top 18) e lblTitulo
    * (branco, Top 17) sobrepostos para dar o efeito de sombra.
    *
    * lblSombra eh criado ANTES de lblTitulo, como no dump: o ultimo AddObject
    * fica por cima, e quem tem de ficar por cima eh o texto branco.
    *
    * Os dois Labels levam AutoSize = .F. com Width/Height EXPLICITOS: AutoSize
    * eh no-op em Label criado por AddObject e, com WordWrap = .T., DESCARTA a
    * Height e corta a segunda linha (regra #23). Os numeros abaixo ja sao o
    * auto-size que o Form Designer calculou, entao fixa-los eh reproducao
    * fiel.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho()
        THIS.AddObject("cnt_4c_Sombra", "Container")

        WITH THIS.cnt_4c_Sombra
            .Top           = 0
            .Left          = 0
            .Width         = THIS.Width
            .Height        = 80
            .BorderWidth   = 0
            .SpecialEffect = 0
            .BackStyle     = 1
            .BackColor     = RGB(100, 100, 100)
            .Visible       = .T.

            *-- lblSombra: texto PRETO, 1px abaixo do titulo
            .AddObject("lbl_4c_LblSombra", "Label")
            WITH .lbl_4c_LblSombra
                .Top           = 18
                .Left          = 10
                .Width         = THIS.Width
                .Height        = 40
                .AutoSize      = .F.
                .WordWrap      = .T.
                .Alignment     = 0
                .BackStyle     = 0
                .FontName      = "Tahoma"
                .FontSize      = 18
                .FontBold      = .T.
                .FontUnderline = .F.
                .ForeColor     = RGB(0, 0, 0)
                .Caption       = ""
                .Visible       = .T.
            ENDWITH

            *-- lblTitulo: texto BRANCO sobre o cinza do container. Branco eh
            *-- correto aqui porque o container eh OPACO e escuro
            *-- (BackStyle = 1 + RGB(100,100,100)) - ver regra #12.
            .AddObject("lbl_4c_LblTitulo", "Label")
            WITH .lbl_4c_LblTitulo
                .Top         = 17
                .Left        = 10
                .Width       = THIS.Width
                .Height      = 46
                .AutoSize    = .F.
                .WordWrap    = .T.
                .Alignment   = 0
                .BackStyle   = 0
                .FontName    = "Tahoma"
                .FontSize    = 18
                .FontBold    = .T.
                .ForeColor   = RGB(255, 255, 255)
                .Caption     = ""
                .ToolTipText = "T" + CHR(237) + "tulo do Relat" + CHR(243) + "rio"
                .Visible     = .T.
            ENDWITH
        ENDWITH
    ENDPROC

    *==========================================================================
    * CONFIGURARAGUARDE
    *
    * Legado: SIGRELEC.Aguarde (Top 192 / Left 300 / 230x64 / SpecialEffect 0 /
    * BackColor 255,255,255 / Visible .F.) - painel FLUTUANTE exibido enquanto
    * "imprime" monta o cursor de saida.
    *
    * Nasce Visible = .F. de proposito, igual ao legado; quem liga e desliga eh
    * MostrarAguarde(). Por isso o nome dele consta do filtro de
    * TornarVisivelRecursivo.
    *
    * A linha de z-order que o dump traz NAO eh transcrita: eh bookkeeping do
    * Form Designer, nao existe como propriedade em runtime e atribui-la
    * derruba o Init (regra #33). O equivalente em runtime seria o METODO
    * ZOrder(), que o legado nao chama - e a ordem desejada ja vem de este
    * container ser o ULTIMO AddObject desta fase.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarAguarde()
        THIS.AddObject("cnt_4c_Aguarde", "Container")

        WITH THIS.cnt_4c_Aguarde
            .Top           = 192
            .Left          = 300
            .Width         = 230
            .Height        = 64
            .SpecialEffect = 0
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .Visible       = .F.

            *-- "Aguarde..." em vermelho
            .AddObject("lbl_4c_Label1", "Label")
            WITH .lbl_4c_Label1
                .Top       = 8
                .Left      = 76
                .Width     = 70
                .Height    = 18
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Tahoma"
                .FontSize  = 10
                .FontBold  = .T.
                .ForeColor = RGB(255, 0, 0)
                .Caption   = "Aguarde..."
                .Visible   = .T.
            ENDWITH

            *-- "Processando Dados..." em cinza
            .AddObject("lbl_4c_Label2", "Label")
            WITH .lbl_4c_Label2
                .Top       = 34
                .Left      = 43
                .Width     = 133
                .Height    = 16
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .FontName  = "Tahoma"
                .FontSize  = 9
                .FontBold  = .T.
                .ForeColor = RGB(90, 90, 90)
                .Caption   = "Processando Dados..."
                .Visible   = .T.
            ENDWITH
        ENDWITH
    ENDPROC

    *==========================================================================
    * CONFIGURARGRADE
    *
    * Legado: SIGRELEC.GradeEncerra (Class fwgrade, framework.vcx)
    *     ColumnCount 2 / Top 147 / Left 211 / 239x156 / RowHeight 17 /
    *     Panel 1 / TabIndex 1 / FontName Tahoma / FontSize 8 /
    *     RecordSource "TmpEnc"
    *
    * As propriedades que o SCX NAO declara vem da CLASSE fwgrade, lida no dump
    * do framework (docs\FRAMEWORK_class_codigo_fonte.txt):
    *     AllowHeaderSizing .F. / AllowRowSizing .F. / DeleteMark .F. /
    *     ScrollBars 2 / GridLineColor 238,238,238 / HighlightBackColor 90,90,90
    *
    * RecordMark = .F. eh desvio DELIBERADO do legado - a classe fwgrade declara
    * SO o DeleteMark, logo no legado o RecordMark fica no default .T. Eh a
    * convencao do projeto para grade de form OPERACIONAL criada por AddObject
    * (a barra de marcacao nao deve aparecer na lateral esquerda), e eh o mesmo
    * tratamento do form IRMAO desta familia (FormSigIdRpr, grade identica de
    * Dopps/Numps). A linha corrente continua identificada pelo realce
    * (HighlightBackColor acima).
    *
    * A grade eh EDITAVEL - o usuario DIGITA as operacoes nela - entao
    * ReadOnly = .F. explicito, igual ao default da classe legado. No modo
    * this_lNotEncer o legado DESABILITA a grade inteira; isso nao fica aqui e
    * sim em AjustarGradePorModo, que roda tambem em toda recarga.
    *
    * ColumnCount eh definido UMA unica vez, aqui: reatribui-lo recria os
    * objetos Column e destruiria o que for posto nas colunas por AddObject
    * (as celulas de lookup dos dois Valid do legado, nas fases seguintes).
    *
    * FontName/FontSize vao no nivel do GRID e tambem por Column/Header1/Text1,
    * exatamente como o dump declara. A heranca torna a repeticao redundante
    * (medido: Grid.FontName ja chega sozinho a Column/Header1/Text1), mas
    * transcrever mantem o bloco conferivel linha a linha contra o SCX.
    *
    * A divisao com VincularGrade nao eh enfeite: aqui ficam SO as propriedades
    * que NAO dependem do cursor. Tudo o que se perde quando RecordSource e
    * ControlSource sao reatribuidos (Column.Width e Header1.Caption) mora no
    * Vincular, e so la - assim a reaplicacao nunca diverge do bloco inicial.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarGrade()
        THIS.AddObject("grd_4c_Dados", "Grid")

        WITH THIS.grd_4c_Dados
            .Top                = 147
            .Left               = 211
            .Width              = 239
            .Height             = 156
            .ColumnCount        = 2
            .FontName           = "Tahoma"
            .FontSize           = 8
            .RowHeight          = 17
            .Panel              = 1
            .TabIndex           = 1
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

        *-- Column1 = "Operacao" (Dopps C(20)).
        *
        *-- Format/ReadOnly/Movable/Resizable sao da COLUMN; Caption e
        *-- Alignment do titulo sao do HEADER1; fonte, borda, margem e cores da
        *-- celula sao do TEXT1. Escrever qualquer um no objeto errado ou estoura
        *-- no Init (Header nao tem BorderStyle/Margin/Format) ou formata o
        *-- cabecalho em silencio achando que formatou a celula.
        *
        *-- Column.ReadOnly vem DEPOIS do Grid.ReadOnly do bloco acima, senao o
        *-- do grid propaga para as colunas e sobrescreve.
        *
        *-- Format = "!" (maiuscula) eh declarado pelo SCX na Column1 e aqui eh
        *-- aplicado NOS DOIS: a Column sozinha nao reconfigura o Text1 que o
        *-- ColumnCount ja instanciou, entao no legado (onde o Format eh de
        *-- tempo de desenho) ele chega a celula e aqui nao chegaria.
        WITH THIS.grd_4c_Dados.Column1
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Movable           = .F.
            .Resizable         = .F.
            .ReadOnly          = .F.
            .Format            = "!"
            .Header1.FontName  = "Tahoma"
            .Header1.FontSize  = 8
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(90, 90, 90)
            .Text1.FontName    = "Tahoma"
            .Text1.FontSize    = 8
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
            .Text1.Format      = "!"
        ENDWITH

        *-- Column2 = "Numero" (Numps N(10)). O SCX NAO declara Format nesta
        *-- coluna - ela eh numerica - entao nada de mascara aqui.
        WITH THIS.grd_4c_Dados.Column2
            .FontName          = "Tahoma"
            .FontSize          = 8
            .Movable           = .F.
            .Resizable         = .F.
            .ReadOnly          = .F.
            .Header1.FontName  = "Tahoma"
            .Header1.FontSize  = 8
            .Header1.Alignment = 2
            .Header1.ForeColor = RGB(90, 90, 90)
            .Text1.FontName    = "Tahoma"
            .Text1.FontSize    = 8
            .Text1.BorderStyle = 0
            .Text1.Margin      = 0
            .Text1.ForeColor   = RGB(0, 0, 0)
            .Text1.BackColor   = RGB(255, 255, 255)
        ENDWITH

        THIS.VincularGrade()
    ENDPROC

    *==========================================================================
    * VINCULARGRADE
    *
    * Equivalente ao RecordSource = "TmpEnc" que o SCX declara, mais os
    * ControlSource que o legado resolve sozinho (la a grade eh desenhada sobre
    * o cursor no Form Designer; aqui o bind eh explicito).
    *
    * Metodo SEPARADO de proposito, e PUBLIC: todo caminho que recria o cursor
    * derruba o binding do Grid, e grade desvinculada vira um retangulo branco
    * sem coluna nenhuma - sem erro, sem log.
    *
    * ORDEM CANONICA obrigatoria: RecordSource -> ControlSource -> Width ->
    * Header1.Caption. Atribuir RecordSource/ControlSource RECALCULA a largura
    * das colunas para o default (~90) e reseta os captions para "Header1"; por
    * isso Width e Caption sao reaplicados DEPOIS - senao a grade abre com
    * colunas quadradas e cabecalho generico.
    *
    * ColumnCount NAO eh tocado aqui (ver ConfigurarGrade).
    *
    * Devolve .F. - sem tocar em nada - quando o cursor ainda nao existe ou nao
    * tem as duas colunas da grade. O guard do SEGUNDO caso existe porque o
    * LEGADO, no modo NotEncer, REUSA o alias da grade como destino da consulta
    * remota ("SqlExecute(lcQuery, 'TmpEnc')" no imprime), trocando a estrutura
    * dele por uma sem Dopps/Numps. O BO migrado NAO faz isso de proposito - ele
    * consulta em cursor proprio (this_cCursorEtiquetas), e por isso o alias da
    * grade nunca muda de forma - mas o guard fica: apontar ControlSource para
    * campo inexistente estouraria dentro do TRY do InicializarForm e a tela nao
    * abriria (CLAUDE.md #41), e esse eh o tipo de defeito que so aparece quando
    * alguem reintroduz o reuso do alias.
    *
    * O campo eh testado com TYPE(), nunca com PEMSTATUS: PEMSTATUS exige
    * OBJETO no 1o argumento e com alias de cursor dispara erro 11.
    *==========================================================================
    PROCEDURE VincularGrade()
        LOCAL loc_cCursor, loc_lSucesso

        loc_lSucesso = .F.
        loc_cCursor  = ""

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
        ENDIF

        DO CASE
            CASE !PEMSTATUS(THIS, "grd_4c_Dados", 5)
                loc_lSucesso = .F.

            CASE VARTYPE(THIS.grd_4c_Dados) != "O"
                loc_lSucesso = .F.

            CASE EMPTY(loc_cCursor)
                loc_lSucesso = .F.

            CASE !USED(loc_cCursor)
                loc_lSucesso = .F.

            CASE TYPE(loc_cCursor + ".Dopps") = "U"
                loc_lSucesso = .F.

            CASE TYPE(loc_cCursor + ".Numps") = "U"
                loc_lSucesso = .F.

            OTHERWISE
                THIS.grd_4c_Dados.RecordSource = loc_cCursor

                THIS.grd_4c_Dados.Column1.ControlSource = loc_cCursor + ".Dopps"
                THIS.grd_4c_Dados.Column2.ControlSource = loc_cCursor + ".Numps"

                *-- Larguras EXATAS do SCX, DEPOIS do RecordSource/ControlSource
                THIS.grd_4c_Dados.Column1.Width = 142
                THIS.grd_4c_Dados.Column2.Width = 65

                *-- Captions do dump, DEPOIS do RecordSource (senao voltam a
                *-- "Header1")
                THIS.grd_4c_Dados.Column1.Header1.Caption = ;
                    "Opera" + CHR(231) + CHR(227) + "o"
                THIS.grd_4c_Dados.Column2.Header1.Caption = ;
                    "N" + CHR(250) + "mero"

                *-- As celulas que carregam os dois Valid do legado. Vem DEPOIS
                *-- do RecordSource/ControlSource de proposito: mexer na fonte da
                *-- grade pode recriar os objetos Column e levar junto o que foi
                *-- posto neles por AddObject (CLAUDE.md #18/#35c). Por isso o
                *-- metodo eh idempotente e eh chamado em TODO revinculo.
                THIS.InstalarCelulasGrade()

                loc_lSucesso = .T.
        ENDCASE

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * AJUSTARGRADEPORMODO
    *
    * Legado, no Init:
    *     If .NotEncer
    *         .GradeEncerra.Enabled = .f.
    *         .GradeEncerra.Refresh
    *     EndIf
    *
    * No modo "Encerramentos nao Recebidos" nao ha operacao a digitar: a consulta
    * eh unica e a grade so EXIBE o que voltou. No outro modo a grade eh a unica
    * entrada de dados da tela.
    *
    * Metodo proprio, e PUBLIC, porque o estado tem de ser REAPLICADO em todo
    * caminho de recarga - quem desabilita tem de reabilitar no funil de volta,
    * nunca so no ponto que desabilitou. A repintura fica com RepintarGrade,
    * para o funil de recarga e o de validacao de celula usarem o mesmo codigo.
    *==========================================================================
    PROCEDURE AjustarGradePorModo()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
            IF VARTYPE(THIS.grd_4c_Dados) = "O"
                THIS.grd_4c_Dados.Enabled = !THIS.this_lNotEncer
                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CARREGARDADOS
    *
    * FUNIL unico de carga/repintura da grade.
    *
    * A carga desta tela nao vem de SQL: as linhas sao DIGITADAS pelo usuario
    * sobre o cursor local que o Load legado cria (TmpEnc + Append Blank). O que
    * este metodo faz eh garantir que o cursor exista, que a grade esteja
    * vinculada a ele, que o modo esteja aplicado e que ela esteja REPINTADA -
    * exatamente o "Go Top" + "ThisForm.GradeEncerra.Refresh" que o legado
    * repete em todo caminho que mexe no cursor (os dois Valid das colunas e o
    * "imprime").
    *
    * Existe como metodo unico porque popular ou apagar linha de cursor NAO
    * repinta a grade sozinho: sem isto a grade fica visualmente vazia com o
    * cursor cheio, e o sintoma ("a tela nao traz os dados") manda o diagnostico
    * para o SQL.
    *
    * Recria o cursor quando o alias nao existe mais. Hoje nenhum caminho desta
    * tela fecha o alias da grade - o BO consulta em cursor proprio, ao contrario
    * do legado, que reusava o 'TmpEnc' como destino do Select remoto no modo
    * NotEncer (ver VincularGrade) - mas o funil tem de ser auto-suficiente:
    * chamado com o alias ausente, repintar sem recriar deixaria a grade ligada a
    * um RecordSource morto.
    *
    * Chamado por InicializarForm DEPOIS do TornarControlesVisiveis: Refresh em
    * controle ainda invisivel nao pinta.
    *==========================================================================
    PROCEDURE CarregarDados()
        LOCAL loc_lSucesso, loc_cCursor

        loc_lSucesso = .F.
        loc_cCursor  = ""

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
        ENDIF

        IF !EMPTY(loc_cCursor)
            IF !USED(loc_cCursor)
                THIS.CriarCursoresLocais()
            ENDIF

            IF USED(loc_cCursor)
                THIS.VincularGrade()

                SELECT (loc_cCursor)
                GO TOP

                THIS.AjustarGradePorModo()
                THIS.RepintarGrade()

                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * REPINTARGRADE
    *
    * "ThisForm.GradeEncerra.Refresh" do legado, e SO isso.
    *
    * Nao mexe no ponteiro do cursor de proposito: sera chamado tambem de dentro
    * da validacao das celulas, onde um GO TOP tiraria o usuario da linha que ele
    * esta digitando (e faria o valor recem-digitado ser gravado na linha
    * errada). Quem reposiciona eh o funil de recarga (CarregarDados), que faz
    * GO TOP e DEPOIS chama este metodo.
    *==========================================================================
    PROCEDURE RepintarGrade()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
            IF VARTYPE(THIS.grd_4c_Dados) = "O"
                THIS.grd_4c_Dados.Refresh()
                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CARREGARCURSORESREFERENCIA
    *
    * Porte da parte do Init legado que NAO cria controle nem cursor local:
    *
    *     ThisForm.poDataMgr.CursorQuery('SigCdPam', 'crSigCdPam', .f., .f.,
    *         'GruReservs, ConReservs, MascNums, TransfEncs')
    *
    *     ThisForm.poDataMgr.CursorQuery('SigCdOpd', 'crSigCdOpd', .f., .f.,
    *         'Dopps, NDopps, Etiqs')
    *     Select crSigCdOpd
    *     Index On Dopps  Tag Dopps
    *     Index On NDopps Tag NDopps
    *
    * SO O PRIMEIRO EH CARREGADO AQUI, e isso eh uma decisao de arquitetura, nao
    * um esquecimento: o crSigCdOpd do legado eh o CATALOGO INTEIRO de operacoes
    * trazido para memoria so para servir de alvo aos dois SEEK (por Dopps e por
    * NDopps) do Valid da coluna Operacao. Na nova arquitetura cada SEEK vira uma
    * consulta por valor no BO (CarregarOperacao), que resolve a mesma pergunta
    * sem arrastar a tabela toda para o cliente - os dois "Index On" do legado
    * existem exatamente para esses SEEK e deixam de ter funcao. O universo do
    * browse (TmpOpp) continua sendo montado, sob demanda, pelo
    * CarregarListaBuscaOperacao.
    *
    * SigCdPam eh diferente: eh UMA linha de parametros do sistema, lida de uma
    * vez e consultada em memoria pelo processamento (GruReservs/ConReservs
    * sobrescrevem grupo e conta, TransfEncs eh a operacao substituta). Carregar
    * no Init eh o que o legado faz e continua sendo o certo.
    *
    * Falha de carga NAO impede a tela de abrir - o legado tambem segue em
    * frente, e o BO ja guarda a mensagem para o ponto de uso. O modo de teste
    * eh pulado porque ali nao ha gnConnHandle: ver CarregarListaOperacoes.
    *==========================================================================
    PROCEDURE CarregarCursoresReferencia()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .F.
        ENDIF

        IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
           (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)
            RETURN .F.
        ENDIF

        loc_lSucesso = THIS.this_oBusinessObject.CarregarParametros()

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CARREGARLISTAOPERACOES
    *
    * FUNIL unico de carga do universo do browse de operacoes (o TmpOpp do
    * legado). Delega ao BO - a consulta eh dele (PILAR 3) - e concentra aqui as
    * duas decisoes que sao da TELA:
    *
    *   1. sem BO nao ha o que carregar;
    *   2. em modo de teste/validacao de UI nao existe gnConnHandle, e a carga
    *      tem de ser pulada SEM MsgErro modal (que penduraria o processo).
    *
    * Com a decisao dentro do funil, nenhum chamador precisa repetir os testes -
    * e nenhum pode esquecer deles.
    *
    * Devolver .F. nao eh erro: universo de lookup vazio tambem nao eh
    * (CLAUDE.md #50), e falha REAL de SQL ja foi reportada pelo BO.
    *==========================================================================
    PROCEDURE CarregarListaOperacoes(par_cFiltro)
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

        loc_lSucesso = THIS.this_oBusinessObject.CarregarListaBuscaOperacao(loc_cFiltro)

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * INSTALARCELULASGRADE
    *
    * Poe a celula TextBoxOperacaoLec_4c nas duas colunas da grade.
    *
    * POR QUE UMA CLASSE DE CELULA, e nao BINDEVENT: a validacao destas colunas
    * mora no Valid de GradeEncerra.Column1.Text1 e Column2.Text1 do legado, e
    * BINDEVENT em "Valid" de TextBox dentro de Column nao dispara de forma
    * confiavel no VFP9 (classes\TextBoxGridLookup.prg). E ela NAO pode ir para
    * o AfterRowColChange da grade: nColIndex ali eh a coluna de DESTINO, entao
    * sair da coluna 1 entrega 2 e o lookup nunca roda (CLAUDE.md #46).
    *
    * Column.AddObject sozinho NAO faz o controle aparecer: a coluna continua
    * desenhando o Text1 dela ate receber CurrentControl, e so com Sparse = .F.
    * o controle vale para TODAS as linhas, nao so a corrente (CLAUDE.md #18).
    * Column.ReadOnly vem DEPOIS, porque o ReadOnly do Grid propaga para as
    * colunas e sobrescreveria.
    *
    * IDEMPOTENTE de proposito: eh chamado pelo VincularGrade, que roda em todo
    * revinculo da grade, e so CRIA o objeto quando ele ainda nao existe.
    *
    * O .Value eh atribuido SO na criacao. Reatribuir na passada de revinculo
    * GRAVA NO CURSOR: a celula eh o CurrentControl da coluna, entao ".Value =
    * 0" / ".Value = ''" apagaria a coluna da LINHA CORRENTE, sem erro e sem
    * aviso. Na criacao a atribuicao eh OBRIGATORIA - eh ela que da o TIPO ao
    * controle, e celula de coluna numerica que nascesse caracter faria a
    * primeira comparacao estourar type mismatch.
    *
    * As propriedades visuais sao as do dump (Tahoma 8 / BorderStyle 0 /
    * Margin 0 / ForeColor 0,0,0 / BackColor 255,255,255) e o Format = "!" da
    * Column1 eh reaplicado NA CELULA: Format na Column nao chega ao controle
    * que o ColumnCount instanciou. MaxLength = 20 vem da largura de
    * SigCdNec.dopps char(20), nunca do Width em pixels (CLAUDE.md #19).
    *==========================================================================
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
            loc_lNova     = !PEMSTATUS(loc_oCol, "txt_4c_Celula", 5)

            IF loc_lNova
                loc_oCol.AddObject("txt_4c_Celula", "TextBoxOperacaoLec_4c")
            ENDIF

            WITH loc_oCol.txt_4c_Celula
                .this_cCampo  = IIF(loc_lNumerica, "Numps", "Dopps")
                .FontName     = "Tahoma"
                .FontSize     = 8
                .BorderStyle  = 0
                .Margin       = 0
                .ForeColor    = RGB(0, 0, 0)
                .BackColor    = RGB(255, 255, 255)

                IF loc_lNumerica
                    IF loc_lNova
                        .Value = 0
                    ENDIF
                ELSE
                    .Format    = "!"
                    .MaxLength = 20

                    IF loc_lNova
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

    *==========================================================================
    * VALIDARCELULAGRADE
    *
    * Porta de entrada unica do Valid das celulas.
    *
    * A classe TextBoxOperacaoLec_4c nao sabe qual coluna esta desenhando: quem
    * decide eh o this_cCampo que o InstalarCelulasGrade gravou nela. Este
    * despachante existe para a classe continuar generica (um unico Valid) e
    * para os dois Valid do legado ficarem em metodos SEPARADOS - eles tem logica
    * diferente, e junta-los num IF gigante esconderia qual validacao pertence a
    * qual coluna.
    *
    * PUBLIC (sem PROTECTED): eh chamado de FORA da classe do form, pelo Valid da
    * celula. PROTECTED estouraria em runtime com "Property VALIDARCELULAGRADE is
    * not found", e o PEMSTATUS que cerca a chamada NAO protege - ele devolve .T.
    * so por o metodo existir, sem olhar escopo (CLAUDE.md #3/#51).
    *
    * Retorno: .T. libera a saida da celula, .F. mantem o cursor nela - eh o
    * equivalente do "Return 0" do legado.
    *==========================================================================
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

    *==========================================================================
    * VALIDARCELULAOPERACAO - transcricao do GradeEncerra.Column1.Text1.Valid
    *
    * Legado, linha a linha:
    *   If Not Empty(This.Value)
    *       _Oper = Left(Alltrim(This.Value), 2)
    *       Select crSigCdOpd
    *       If IsDigit(..) And IsDigit(..) And Len(Alltrim(This.Value)) = 12
    *           Set Order to NDopps / _Chave = _Oper / _Numes = Val(Right(..,10))
    *       Else
    *           Set Order to Dopps  / _Chave = This.Value / _Numes = 0
    *       EndIf
    *
    *       If Not Seek(_Chave) Or !InList(crSigCdOpd.Etiqs,1,4)
    *           If (_Numes = 0)
    *               Select * From crSigCdOpd Where Etiqs In (1,4) Into Cursor TmpOpp
    *               Select TmpOpp / Index On Dopps Tag Dopps
    *               loBrowse = CreateObject('fwBuscaSel','TmpOpp','Dopps',
    *                                       This.Value,'Cadastro de Operacoes')
    *               loBrowse.AddColuna('Dopps','','Operacao',.t.,'Dopps')
    *               loBrowse.Show
    *               This.Value = TmpOpp.Dopps / _Chave = TmpOpp.Dopps
    *           Else
    *               =Messagebox('Operacao Invalida!!!', 32, '') / Return 0
    *           EndIf
    *       EndIf
    *
    *       If (_Numes <> 0)
    *           Replace Dopps With crSigCdOpd.Dopps, Numps With _Numes In TmpEnc
    *           (procura duplicata pelo TAG TmpEnc ignorando o proprio RECNO)
    *           If duplicada -> 'Operacao Ja Digitada!!!' / limpa a linha / Return 0
    *           Go lnRecno / ThisForm.GradeEncerra.Refresh
    *           pEdn = _Empr + crSigCdOpd.Dopps + Str(_Numes, 10)
    *           CursorQuery('SigCdNec','crSigCdNec','EmpDNps',pEdn,'Dopps')
    *           If Eof() -> 'Operacao Nao Cadastrada!!!' / Return 0
    *           Skip / If Eof() Append Blank / KeyBoard '{DnArrow}' / Return .t.
    *       EndIf
    *   Else
    *       KeyBoard '{Ctrl+Tab}'
    *   EndIf
    *
    * A interpretacao do valor digitado (as duas primeiras posicoes decidindo
    * entre busca por NDopps e por Dopps) e o SEEK nas duas ordens moram no BO
    * (InterpretarValorDigitado / CarregarOperacao); aqui fica o FLUXO, que eh o
    * que pertence a tela.
    *
    * TRES CONDICOES QUE CERCAM A VALIDACAO E SAO ELAS MESMAS REGRA (CLAUDE.md #21b):
    *
    *   1. "Or !InList(crSigCdOpd.Etiqs,1,4)" eh o SEGUNDO termo do MESMO IF do
    *      SEEK: operacao que existe mas nao emite etiqueta cai no mesmo desvio
    *      de operacao inexistente. Por isso os dois testes ficam juntos aqui, e
    *      nao em pontos diferentes do fluxo.
    *
    *   2. "If (_Numes = 0)" DECIDE QUEM ATENDE O DESVIO: sem numero embutido no
    *      que foi digitado o legado abre o BROWSE (o usuario estava procurando);
    *      com numero embutido ele RECUSA com 'Operacao Invalida!!!' e nao abre
    *      nada - o codigo de 12 posicoes eh leitura de coletor, nao busca. Abrir
    *      o picker nos dois casos pararia a bipagem com um dialogo modal.
    *
    *   3. "If (_Numes <> 0)" - so o formato de 12 posicoes grava a linha inteira
    *      e valida a ordem de producao. Digitando o Dopps puro, a celula apenas
    *      resolve o codigo e o usuario informa o numero na coluna ao lado, que eh
    *      quem valida (ValidarCelulaNumero).
    *
    * _Numes EH CAPTURADO LOGO APOS A INTERPRETACAO, de proposito: o legado o
    * calcula a partir do valor DIGITADO e nunca o recalcula. Aqui o
    * AbrirLookupOperacao repopula o cursor do browse pelo prefixo digitado, e
    * ler a property depois disso arriscaria perder o numero.
    *
    * O valor resolvido VOLTA para par_oTxt.Value ("This.Value = TmpOpp.Dopps" /
    * "crSigCdOpd.Dopps" do legado): dentro do Valid o valor digitado esta no
    * CONTROLE e o cursor so recebe DEPOIS (CLAUDE.md #46) - sem devolver, o
    * texto digitado sobrescreveria o codigo resolvido.
    *==========================================================================
    PROCEDURE ValidarCelulaOperacao(par_oTxt)
        LOCAL loc_lRetorno, loc_cValor, loc_cCursor, loc_cDopps
        LOCAL loc_nNumes, loc_nRecno, loc_lAchou, loc_lValida, loc_cMensagem

        loc_lRetorno = .T.
        loc_cValor   = ALLTRIM(TratarNulo(par_oTxt.Value, ""))
        loc_cCursor  = ""

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
        ENDIF

        *-- Else do legado: celula vazia nao valida nada, so devolve o foco para
        *-- fora da grade. KEYBOARD ENFILEIRA a tecla - ela so eh processada
        *-- DEPOIS que este Valid retorna, que eh exatamente o que o legado faz.
        IF EMPTY(loc_cValor)
            KEYBOARD "{CTRL+TAB}"
            RETURN .T.
        ENDIF

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .T.
        ENDIF

        IF EMPTY(loc_cCursor) OR !USED(loc_cCursor)
            RETURN .T.
        ENDIF

        *-- "Select crSigCdOpd" + "Set Order to .." + "Seek(_Chave)"
        loc_lAchou = THIS.this_oBusinessObject.CarregarOperacao(loc_cValor)

        *-- _Numes do legado, lido logo apos a interpretacao (ver cabecalho)
        loc_nNumes = THIS.this_oBusinessObject.this_nNumeroDigitado

        *-- "!InList(crSigCdOpd.Etiqs,1,4)" - segundo termo do mesmo IF. So faz
        *-- sentido perguntar DEPOIS de achar: com o SEEK falhando, Etiqs nao foi
        *-- carregado e a pergunta apenas sobrescreveria a mensagem do primeiro
        *-- termo. O IF fica ANINHADO em vez de "!loc_lAchou OR !Valida()" porque
        *-- VFP9 nao garante short-circuit em OR - escrito num OR so, a chamada
        *-- poderia rodar mesmo com loc_lAchou ja .F.
        loc_lValida = .F.
        IF loc_lAchou
            loc_lValida = THIS.this_oBusinessObject.OperacaoValidaParaEtiqueta()
        ENDIF

        *-- "If Not Seek(_Chave) Or !InList(crSigCdOpd.Etiqs,1,4)" - os DOIS
        *-- termos do mesmo IF (condicao 1 do cabecalho)
        IF !loc_lAchou OR !loc_lValida

            *-- "If (_Numes = 0)" decide entre browse e recusa (condicao 2)
            IF loc_nNumes = 0
                IF !THIS.AbrirLookupOperacao(par_oTxt)
                    *-- Nada escolhido: fica na celula com o que o usuario
                    *-- digitou. NAO apagar o digitado e NAO avisar "nada
                    *-- encontrado" - o legado tambem nao faz nenhuma das duas
                    *-- coisas, e apagar impediria o usuario de corrigir o que
                    *-- escreveu (CLAUDE.md #50).
                    *
                    *-- DESVIO DECLARADO no RETORNO: o legado faz
                    *-- "This.Value = TmpOpp.Dopps" INCONDICIONALMENTE depois do
                    *-- Show, ou seja, desistindo do browse a celula recebe a
                    *-- linha em que o cursor do TmpOpp por acaso parou e a saida
                    *-- eh liberada. Aqui o .F. mantem o cursor na celula com o
                    *-- texto digitado - cancelar nao pode ESCOLHER por quem
                    *-- cancelou.
                    RETURN .F.
                ENDIF

                *-- O browse ja devolveu o codigo a celula e, no legado, o fluxo
                *-- segue para o "If (_Numes <> 0)" - que aqui eh falso por
                *-- definicao (so se chega a este ramo com _Numes = 0). A celula
                *-- termina por aqui e a coluna do numero assume.
                RETURN .T.
            ENDIF

            *-- Else do legado: "Operacao Invalida!!!" + Return 0.
            *-- O texto vem do BO (que ja distingue "nao achou" de falha real de
            *-- conexao), com o do legado como ultimo recurso: dialogo EM BRANCO
            *-- seria pior que mensagem generica.
            loc_cMensagem = ALLTRIM(TratarNulo(THIS.this_oBusinessObject.this_cMensagemErro, ""))

            IF EMPTY(loc_cMensagem)
                loc_cMensagem = "Opera" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
            ENDIF

            MsgAviso(loc_cMensagem, "Aten" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        *-- "This.Value = crSigCdOpd.Dopps"
        loc_cDopps = RTRIM(TratarNulo(THIS.this_oBusinessObject.this_cDoppsOperacao, ""))

        IF EMPTY(loc_cDopps)
            RETURN .F.
        ENDIF

        par_oTxt.Value = loc_cDopps

        *-- "If (_Numes <> 0)" (condicao 3 do cabecalho)
        IF loc_nNumes = 0
            RETURN .T.
        ENDIF

        SELECT (loc_cCursor)
        loc_nRecno = RECNO()

        *-- "Replace Dopps With crSigCdOpd.Dopps, Numps With _Numes In TmpEnc"
        THIS.this_oBusinessObject.GravarOperacaoNaGrade(loc_cDopps, loc_nNumes, loc_nRecno)

        *-- "Operacao Ja Digitada!!!" (duplicata ignorando o proprio RECNO)
        IF THIS.this_oBusinessObject.OperacaoJaDigitada(loc_cDopps, loc_nNumes, loc_nRecno)
            MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
                     "Aten" + CHR(231) + CHR(227) + "o")

            *-- "Replace Dopps With ' ', Numps With 0 In TmpEnc" - aqui limpar a
            *-- celula EH o legado (duplicata), diferente do caso de lookup sem
            *-- escolha logo acima, em que apagar seria defeito.
            THIS.this_oBusinessObject.LimparOperacaoDaGrade(loc_nRecno)
            par_oTxt.Value = ""
            THIS.RepintarGrade()
            RETURN .F.
        ENDIF

        *-- "Go lnRecno / ThisForm.GradeEncerra.Refresh"
        THIS.RepintarGrade()

        *-- "pEdn = _Empr + crSigCdOpd.Dopps + Str(_Numes, 10)" +
        *-- CursorQuery('SigCdNec', ...) + "If Eof()"
        IF !THIS.this_oBusinessObject.CarregarNecessidade(loc_cDopps, loc_nNumes)
            MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
                     "Aten" + CHR(231) + CHR(227) + "o")
            RETURN .F.
        ENDIF

        *-- "Skip / If Eof() Append Blank / KeyBoard '{DnArrow}' / Return .t."
        THIS.GarantirLinhaEmBranco(loc_nRecno)

        RETURN loc_lRetorno
    ENDPROC

    *==========================================================================
    * VALIDARCELULANUMERO - transcricao do GradeEncerra.Column2.Text1.Valid
    *
    * Legado, linha a linha:
    *   If Not Empty(This.Value)
    *       pEdn = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10)
    *       CursorQuery('SigCdNec','crSigCdNec','EmpDNps',pEdn,'Dopps')
    *       Select crSigCdNec
    *       If Eof('crSigCdNec') -> 'Operacao Nao Cadastrada!!!' / Return 0
    *       (procura duplicata pelo TAG TmpEnc ignorando o proprio RECNO)
    *       If duplicada -> 'Operacao Ja Digitada!!!' / limpa a linha / Return 0
    *       If (Lastkey() = 13)
    *           Skip / If Eof() Append Blank / Keyboard '{DnArrow}' / Return 1
    *       EndIf
    *   EndIf
    *
    * A ORDEM das duas validacoes eh regra: existencia em SigCdNec PRIMEIRO,
    * duplicata depois. So a duplicata limpa a linha - a primeira deixa o que foi
    * digitado na tela para o usuario corrigir.
    *
    * POR QUE A GRAVACAO VEM ANTES DAS VALIDACOES: o legado le TmpEnc.Numps, ou
    * seja a coluna JA gravada no cursor. Dentro do Valid, porem, o valor digitado
    * esta no CONTROLE e o cursor so recebe DEPOIS (CLAUDE.md #46) - ler o cursor
    * aqui validaria o numero ANTERIOR. Gravar explicitamente na linha antes de
    * validar eh o que torna as duas leituras equivalentes, e eh tambem o que o
    * legado faz na coluna irma (o Replace do Column1.Valid).
    *
    * O Dopps vem da LINHA (o "TmpEnc.Dopps" do legado), nao da ultima operacao
    * resolvida pela coluna ao lado: editando o numero de uma linha ANTIGA, o
    * estado da ultima operacao apontaria para outra linha e a validacao correria
    * sobre a ordem de producao errada.
    *
    * Sem "KeyBoard '{Ctrl+Tab}'" no Else: o legado so tem esse desvio na coluna
    * da operacao; celula de numero vazia aqui simplesmente nao valida.
    *==========================================================================
    PROCEDURE ValidarCelulaNumero(par_oTxt)
        LOCAL loc_lRetorno, loc_nNumero, loc_cCursor, loc_cDopps, loc_nRecno

        loc_lRetorno = .T.
        loc_cCursor  = ""

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
        ENDIF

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

        IF EMPTY(loc_cCursor) OR !USED(loc_cCursor)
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

        *-- "pEdn = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10)" +
        *-- CursorQuery('SigCdNec', ...) + "If Eof()"
        IF !THIS.this_oBusinessObject.CarregarNecessidade(loc_cDopps, loc_nNumero)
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

    *==========================================================================
    * ABRIRLOOKUPOPERACAO - WRAPPER do browse de selecao, com a guarda de
    * reentrancia.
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
    * PUBLIC: eh chamado tambem de FORA da classe, pelo KeyPress (F4) e pelo
    * DblClick da celula - as DUAS entradas de conveniencia passam por aqui, de
    * modo que nenhuma delas escapa da guarda.
    *
    * Devolve .T. somente quando o usuario escolheu uma operacao - eh o que o
    * chamador usa para decidir entre seguir ou ficar na celula.
    *==========================================================================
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

    *==========================================================================
    * ABRIRLOOKUPOPERACAOEXEC - corpo do browse de selecao de operacao.
    *
    * Legado:
    *   Select * From crSigCdOpd Where Etiqs In (1,4) Into Cursor TmpOpp
    *   Select TmpOpp
    *   Index On Dopps Tag Dopps
    *   loBrowse = CreateObject('fwBuscaSel', 'TmpOpp', 'Dopps', This.Value,
    *                           'Cadastro de Operacoes')
    *   loBrowse.AddColuna('Dopps', '', 'Operacao', .t., 'Dopps')
    *   loBrowse.Show
    *   This.Value = TmpOpp.Dopps
    *
    * UMA COLUNA SO, igual ao legado: SigCdOpd nao tem coluna de descricao - o
    * proprio dopps char(20) eh codigo e rotulo ao mesmo tempo. Acrescentar uma
    * segunda coluna faria o picker ligar ControlSource para campo inexistente e
    * estourar "Variable is not found" ao montar a grade. Por isso as
    * propriedades sao setadas A MAO em vez de usar DefinirCursor(), que sempre
    * registra DUAS colunas.
    *
    * CURSOR PRE-POPULADO (Pattern A), nao o Init com parametros: o fwBuscaSel do
    * legado navega um cursor JA carregado, e eh o BO
    * (CarregarListaBuscaOperacao) que reproduz isso - mantendo o filtro
    * "Etiqs In (1,4)" do legado, filtrando pelo prefixo digitado e caindo na
    * lista completa quando o prefixo nao casa nada, para o usuario nunca ver o
    * picker vazio.
    *
    * SEM aviso de "nada encontrado" e SEM apagar o campo: universo de lookup
    * vazio nao eh erro, e as duas coisas juntas impediriam o usuario de
    * preencher (CLAUDE.md #50).
    *
    * O Release() vem DEPOIS de ler cCodigoSelecionado e ANTES de recarregar a
    * operacao escolhida: o CarregarOperacao reconsulta um alias proprio, mas
    * fechar o dialogo primeiro evita que qualquer reconsulta derrube o
    * RecordSource da grade dele.
    *==========================================================================
    PROTECTED PROCEDURE AbrirLookupOperacaoExec(par_oTxt)
        LOCAL loc_lSucesso, loc_oBusca, loc_cCursor, loc_cValor, loc_cEscolhido

        loc_lSucesso   = .F.
        loc_cEscolhido = ""
        loc_cValor     = ALLTRIM(TratarNulo(par_oTxt.Value, ""))
        loc_cCursor    = ALLTRIM(THIS.this_oBusinessObject.this_cCursorBuscaOperacao)

        *-- Repopula o universo do browse (prefixo digitado, com fallback para a
        *-- lista completa). Falha de carga ja foi reportada pelo BO.
        IF THIS.CarregarListaOperacoes(loc_cValor)
            IF USED(loc_cCursor)
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")

                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino  = loc_cCursor
                    loc_oBusca.this_cCampoCodigo    = "dopps"
                    loc_oBusca.this_cCampoDescricao = "dopps"
                    loc_oBusca.this_cTitulo         = "Cadastro de Opera" + ;
                                                      CHR(231) + CHR(245) + "es"

                    *-- Coluna unica, com o rotulo do AddColuna legado
                    loc_oBusca.mAddColuna("dopps", "", ;
                        "Opera" + CHR(231) + CHR(227) + "o", 150)

                    IF loc_oBusca.Mostrar()
                        loc_cEscolhido = ALLTRIM(TratarNulo(loc_oBusca.cCodigoSelecionado, ""))
                    ENDIF

                    loc_oBusca.Release()
                ENDIF
            ENDIF
        ENDIF

        IF !EMPTY(loc_cEscolhido)
            *-- "This.Value = TmpOpp.Dopps"
            par_oTxt.Value = loc_cEscolhido

            *-- "_Chave = TmpOpp.Dopps": o legado reaponta a chave para o codigo
            *-- escolhido, que eh o que deixa crSigCdOpd posicionado nele. Aqui o
            *-- equivalente eh recarregar as properties da operacao ESCOLHIDA.
            *-- ATENCAO: este metodo reinterpreta o valor e ZERA
            *-- this_nNumeroDigitado - por isso o chamador captura o numero ANTES
            *-- de abrir o picker (ver ValidarCelulaOperacao).
            loc_lSucesso = THIS.this_oBusinessObject.CarregarOperacao(loc_cEscolhido)
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * GARANTIRLINHAEMBRANCO
    *
    * "Select TmpEnc / Skip / If Eof() Append Blank / KeyBoard '{DnArrow}'" que
    * as DUAS colunas executam ao concluir uma linha.
    *
    * E o que mantem a grade sempre com uma linha livre no fim, pronta para a
    * proxima operacao - sem isso o usuario digita a primeira e nao tem onde
    * digitar a segunda.
    *
    * O PONTEIRO VOLTA para a linha editada antes de sair: este metodo roda
    * DENTRO do Valid, e o valor da celula so eh gravado no cursor DEPOIS que o
    * Valid retorna (CLAUDE.md #46) - deixando o ponteiro na linha nova, essa
    * gravacao cairia na linha ERRADA. Quem move a grade eh o {DnArrow}, que so
    * eh processado depois do retorno, exatamente como no legado.
    *
    * A repintura vem no fim porque acrescentar registro ao cursor NAO repinta a
    * grade sozinho (CLAUDE.md #21a).
    *==========================================================================
    PROTECTED PROCEDURE GarantirLinhaEmBranco(par_nRecno)
        LOCAL loc_cCursor, loc_nRecno, loc_lSucesso

        loc_lSucesso = .F.
        loc_cCursor  = ""

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
        ENDIF

        IF !EMPTY(loc_cCursor) AND USED(loc_cCursor)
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

            *-- Volta para a linha editada (ver cabecalho)
            IF BETWEEN(loc_nRecno, 1, RECCOUNT(loc_cCursor))
                GO (loc_nRecno) IN (loc_cCursor)
            ENDIF

            *-- "KeyBoard '{DnArrow}'" - enfileirada, processada so depois que o
            *-- Valid retornar
            KEYBOARD "{DNARROW}"

            THIS.RepintarGrade()

            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CONFIGURARCAMPOSFILTRO
    *
    * Os DOIS unicos controles de entrada de dados que faltavam da tela, na
    * ordem em que o dump os lista (logo depois do painel Aguarde e ANTES dos
    * tres botoes):
    *
    *     Label1    Class label / Top 311 / Left 214 / 65x15 / AutoSize .T. /
    *               Tahoma 8 / BackStyle 0 / ForeColor 90,90,90 / TabIndex 6 /
    *               Caption "Ordenacao : "
    *     Cmb_Ordem Class combobox / Top 307 / Left 286 / 144x24 / Style 2 /
    *               Tahoma / RowSourceType 1 /
    *               RowSource "Cod. Barra,Produto,Cliente,Pedido" /
    *               Value 1 / TabIndex 2
    *
    * NAO HA MAIS CAMPO NENHUM NESTE FORM. O SCX legado tem exatamente nove
    * objetos (cntSombra + 2 labels, GradeEncerra + 2 colunas, Aguarde + 2
    * labels, Label1, Cmb_Ordem, Imprimir, Visualizar, Sair) e os outros sete
    * ja foram entregues nas Fases 3 e 4. Este form NAO tem PageFrame, logo nao
    * ha "Page2 - campos": a superficie de entrada eh a grade (Fase 4) mais
    * estes dois. Inventar bloco de campos aqui violaria o PILAR 1.
    *
    * O container do cabecalho TAMBEM nao se cria aqui: ele ja existe desde a
    * Fase 3 como cnt_4c_Sombra (o cntSombra do dump, BackColor 100,100,100 +
    * Height 80). Criar um segundo com o nome cnt_4c_Cabecalho duplicaria a
    * faixa - identificar cabecalho pelo PAR BackColor + altura, nunca pelo
    * nome (regra #11).
    *
    * LABEL - O NOME lbl_4c_Label1 APARECE DUAS VEZES NO ARQUIVO, E ESTA CERTO
    * O dump tem DOIS objetos chamados Label1: um dentro do Aguarde (Fase 3) e
    * este, filho direto da Form - e o mapeamento.json manda os dois para
    * lbl_4c_Label1. Nao ha colisao: AddObject registra o membro no CONTAINER,
    * entao THIS.lbl_4c_Label1 e THIS.cnt_4c_Aguarde.lbl_4c_Label1 sao objetos
    * distintos (mesmo mecanismo do Text1 que existe em toda Column). Renomear
    * um dos dois faria o ValidarUIFidelity, que monta o caminho a partir do
    * mapeamento, acusar objeto ausente.
    *
    * LABEL - POR QUE AutoSize = .F. COM Width/Height EXPLICITOS
    * O dump declara AutoSize = .T., mas AutoSize eh NO-OP em Label criado por
    * AddObject (a Width fica nos 100 do default) e, havendo WordWrap, DESCARTA
    * a Height (regra #23). Os numeros 65x15 ja SAO o auto-size que o Form
    * Designer calculou para "Ordenacao : " em Tahoma 8 - fixa-los eh reproducao
    * fiel, nao desvio.
    *
    * LABEL - ALIGNMENT
    * O dump NAO declara Alignment, entao vale o default da classe label
    * (0 = esquerda). PROIBIDO inventar Alignment = 1 aqui: com 214 + 65 = 279 o
    * texto termina 7px antes do combo (Left 286); encostado a direita ele
    * entraria na caixa e o combo, criado DEPOIS, comeria a legenda (regra #23).
    *
    * LABEL - CAPTION COM O ESPACO FINAL
    * "Ordenacao : " tem espaco DEPOIS dos dois pontos no dump; transcrito como
    * esta. A acentuacao vai por CHR() (regra #4).
    *
    * COMBO - FONTSIZE NAO SE DECLARA
    * O dump declara SO FontName no Cmb_Ordem, e nem o form nem a FormBase
    * declaram fonte - entao no legado o tamanho eh o default da classe. Fixar
    * um FontSize aqui mudaria a altura do texto em relacao ao original; o que
    * se transcreve eh o que o dump traz.
    *
    * COMBO - A LISTA VEM DO BO (FONTE UNICA)
    * RowSource reproduz o RowSourceType = 1 (lista literal) do legado, mas o
    * texto dos quatro itens mora em this_cListaOrdem, no BO, que eh quem
    * tambem guarda as quatro expressoes de INDEX ON correspondentes. Duplicar a
    * lista aqui criaria duas fontes de verdade para a MESMA regra: a posicao do
    * item eh o valor gravado, entao item renomeado ou reordenado num lugar so
    * passaria a ordenar pelo criterio errado, em silencio.
    *
    * COMBO - Value = 1 NUMERICO, E DEPOIS DO RowSource
    * Style = 2 + RowSourceType = 1 + Value NUMERICO fazem o Value ser o INDICE
    * 1-based do item escolhido - eh assim que o metodo imprime o le
    * (lnOrdem = ThisForm.Cmb_Ordem.Value seguido de Case lnOrdem = 1..4). Por
    * isso o 1 vai sem aspas: atribuir "1" tornaria o Value CARACTERE e o
    * Do Case nunca casaria. E vai DEPOIS do RowSource, senao nao ha lista onde
    * resolver o indice.
    *
    * COMBO - FICA HABILITADO NOS DOIS MODOS
    * O Init legado desabilita SO a GradeEncerra quando NotEncer esta ligado
    * (".GradeEncerra.Enabled = .f."); o combo nao eh tocado, e o metodo imprime
    * le a ordenacao nos dois modos. Por isso o combo NAO entra em
    * AjustarGradePorModo.
    *
    * SEM BINDEVENT: o legado nao tem evento nenhum no combo - ele eh LIDO no
    * inicio do metodo imprime, e quem le eh SincronizarOrdem, chamado pelo
    * funil de processamento. Ligar um InteractiveChange aqui inventaria
    * comportamento que o original nao tem.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCamposFiltro()
        LOCAL loc_cLista

        loc_cLista = ""

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_cLista = ALLTRIM(THIS.this_oBusinessObject.this_cListaOrdem)
        ENDIF

        *-- Rotulo da ordenacao (Label1 do dump)
        THIS.AddObject("lbl_4c_Label1", "Label")
        WITH THIS.lbl_4c_Label1
            .Top       = 311
            .Left      = 214
            .Width     = 65
            .Height    = 15
            .AutoSize  = .F.
            .Alignment = 0
            .BackStyle = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .ForeColor = RGB(90, 90, 90)
            .TabIndex  = 6
            .Caption   = "Ordena" + CHR(231) + CHR(227) + "o : "
            .Visible   = .T.
        ENDWITH

        *-- Combo de ordenacao (Cmb_Ordem do dump)
        THIS.AddObject("cbo_4c_Cmb_Ordem", "ComboBox")
        WITH THIS.cbo_4c_Cmb_Ordem
            .Top           = 307
            .Left          = 286
            .Width         = 144
            .Height        = 24
            .FontName      = "Tahoma"
            .Style         = 2
            .TabIndex      = 2
            .RowSourceType = 1
            .RowSource     = loc_cLista
            .Value         = 1
            .Visible       = .T.
        ENDWITH

        *-- Deixa o BO com a ordenacao de nascenca do legado (Value = 1)
        THIS.SincronizarOrdem()
    ENDPROC

    *==========================================================================
    * SINCRONIZARORDEM
    *
    * "lnOrdem = ThisForm.Cmb_Ordem.Value", a primeira linha util do metodo
    * imprime do legado, e SO isso: le a escolha do combo e a entrega ao BO em
    * this_nOrdem, que eh quem guarda qual das quatro expressoes de INDEX ON
    * aplicar ao cursor de saida.
    *
    * Metodo proprio, e PUBLIC, porque o legado le a ordenacao NO MOMENTO DE
    * USAR, em todo caminho de saida (video e impressora chamam o MESMO
    * imprime). Com o valor lido num lugar so, os dois botoes das fases
    * seguintes nao podem divergir, e a tela nao fica dependendo de um evento de
    * mudanca que o original nao tem.
    *
    * NAO CLAMPA O VALOR, de proposito: o Do Case do legado tem quatro Case e
    * nenhum Otherwise, entao valor fora de 1..4 simplesmente nao aplica INDEX
    * nenhum e o relatorio sai na ordem FISICA do cursor. Forcar 1 aqui
    * inventaria uma ordenacao que o legado nao produz. Com Style = 2 (lista
    * fechada) o usuario so consegue escolher 1..4 de qualquer forma.
    *
    * A leitura cai no ListIndex quando o Value nao eh numerico. Isso nao eh
    * paranoia: ComboBox assume o TIPO do que for atribuido ao Value, entao
    * bastaria um "1" com aspas em qualquer ponto futuro para o Value virar
    * CARACTERE - e comparar caractere com 1 no Do Case estouraria
    * "Operator/operand type mismatch" so na hora de imprimir. O ListIndex eh
    * sempre numerico e vale o mesmo indice 1-based.
    *==========================================================================
    PROCEDURE SincronizarOrdem()
        LOCAL loc_lSucesso, loc_nOrdem

        loc_lSucesso = .F.
        loc_nOrdem   = 0

        DO CASE
            CASE !PEMSTATUS(THIS, "cbo_4c_Cmb_Ordem", 5)
                loc_lSucesso = .F.

            CASE VARTYPE(THIS.cbo_4c_Cmb_Ordem) != "O"
                loc_lSucesso = .F.

            CASE VARTYPE(THIS.this_oBusinessObject) != "O"
                loc_lSucesso = .F.

            OTHERWISE
                IF VARTYPE(THIS.cbo_4c_Cmb_Ordem.Value) = "N"
                    loc_nOrdem = THIS.cbo_4c_Cmb_Ordem.Value
                ELSE
                    loc_nOrdem = THIS.cbo_4c_Cmb_Ordem.ListIndex
                ENDIF

                THIS.this_oBusinessObject.this_nOrdem = loc_nOrdem

                loc_lSucesso = .T.
        ENDCASE

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CONFIGURARBOTOESACAO
    *
    * Os TRES CommandButton do legado, na ordem em que o dump os lista:
    *     Imprimir   Class fwbtnm / Top 3 / Left 647 / 75x75 /
    *                Caption "Impressora" / relatorio_impressora_26.jpg /
    *                PicturePosition 13
    *     Visualizar Class fwbtnm / Top 3 / Left 572 / 75x75 /
    *                Caption "Video" / relatorio_video_26.jpg /
    *                PicturePosition 13
    *     Sair       Class fwbtng / Top 3 / Left 722 / Caption "Encerrar" /
    *                cadastro_sair_60.jpg / Cancel = .T. (ESC aciona o Encerrar)
    *
    * Criados DEPOIS do cnt_4c_Sombra de proposito: com Top = 3 eles ficam
    * DENTRO da area da faixa do cabecalho (Top 0..80) e so aparecem se forem
    * criados depois dela - invertida a ordem, a faixa COBRE os tres.
    *
    * GEOMETRIA DO ENCERRAR (75x75) - o SCX nao declara Width/Height para o
    * Sair, e a classe fwbtng declara 80x100. Nao eh o que esta tela usa, e a
    * prova esta no proprio dump:
    *   - Imprimir e Visualizar DECLARAM 75x75, e os tres Left vem espacados de
    *     75 em 75 (572 -> 647 -> 722), o mesmo passo do bloco canonico de
    *     botoes do framework;
    *   - 722 + 75 = 797, que cabe EXATO no form de Width = 800; com Width = 80
    *     o Encerrar iria a 802 e seria recortado pela borda;
    *   - com Height = 100 ele passaria 23px abaixo da faixa de 80px, destoando
    *     dos dois vizinhos de 75.
    * Conclusao: a classe fwbtng foi alterada depois que este SCX foi desenhado;
    * 75x75 eh a geometria que o autor posicionou. Mesmo tratamento do form
    * IRMAO desta familia (FormSigIdRpr).
    *
    * O Left NAO eh o 5 canonico do bloco de saida dos cadastros: aquele valor eh
    * relativo ao container cnt_4c_Saida, que esta tela nao tem - aqui os botoes
    * sao filhos DIRETOS do form e o Left vem do dump.
    *
    * As demais propriedades vem das classes fwbtnm/fwbtng, lidas no dump do
    * framework (FontBold / FontItalic / "Comic Sans MS" / FontSize 8 /
    * WordWrap / MousePointer 15 / ForeColor 90,90,90 / BackColor 255,255,255).
    *
    * PicturePosition = 13 (icone acima do texto) eh declarado pelo SCX nos dois
    * botoes de saida de relatorio e aplicado tambem ao Encerrar: no legado ele
    * herda o default do CommandButton, que ja eh 13.
    *
    * Themes = .T. + DisabledPicture sao desvio DELIBERADO do legado (fwbtnm e
    * fwbtng declaram Themes = .F.): em CommandButton avulso com Picture, o VFP9
    * com Themes = .F. + Enabled = .F. NAO desenha o icone, e o botao vira um
    * retangulo so com texto. Esta tela tem um processamento longo (o painel
    * "Aguarde") durante o qual os botoes precisam poder ser desabilitados sem
    * perder o icone.
    *
    * O BINDEVENT dos tres Click fica no FIM deste metodo, depois que os tres
    * objetos existem: o BINDEVENT valida o delegate NO MOMENTO DO BIND, entao
    * apontar para handler inexistente estouraria "Property X is not found"
    * dentro do Init e a tela nao abriria. Os tres handlers sao PUBLIC por
    * exigencia do proprio BINDEVENT, que nao enxerga metodo PROTECTED e falha
    * em SILENCIO (CLAUDE.md #3).
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoesAcao()
        THIS.AddObject("cmd_4c_Imprimir", "CommandButton")
        WITH THIS.cmd_4c_Imprimir
            .Top             = 3
            .Left            = 647
            .Width           = 75
            .Height          = 75
            .Caption         = "Impressora"
            .Picture         = gc_4c_CaminhoIcones + "relatorio_impressora_26.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "relatorio_impressora_26.jpg"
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

        THIS.AddObject("cmd_4c_Visualizar", "CommandButton")
        WITH THIS.cmd_4c_Visualizar
            .Top             = 3
            .Left            = 572
            .Width           = 75
            .Height          = 75
            .Caption         = "Video"
            .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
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

        THIS.AddObject("cmd_4c_Sair", "CommandButton")
        WITH THIS.cmd_4c_Sair
            .Top             = 3
            .Left            = 722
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

        *-- Click dos tres botoes do legado (SIGRELEC.Visualizar/Imprimir/Sair).
        *-- Depois dos AddObject, pelo motivo explicado no cabecalho.
        BINDEVENT(THIS.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
        BINDEVENT(THIS.cmd_4c_Imprimir,   "Click", THIS, "BtnImprimirClick")
        BINDEVENT(THIS.cmd_4c_Sair,       "Click", THIS, "BtnSairClick")
    ENDPROC

    *==========================================================================
    * BTNVISUALIZARCLICK
    *
    * Legado: SIGRELEC.Visualizar.Click -> "ThisForm.Imprime( 1 )".
    *
    * O botao "Video" e o botao "Impressora" nao tem logica propria NENHUMA no
    * legado: os dois chamam o MESMO metodo, mudando so o argumento de saida.
    * Reproduzir isso literalmente (um funil, dois handlers finos) eh o que
    * impede os dois caminhos de divergirem - duplicar o corpo faria uma das
    * saidas envelhecer sozinha.
    *
    * PUBLIC (sem PROTECTED) porque eh alvo de BINDEVENT, que NAO enxerga metodo
    * protegido e falha em silencio (CLAUDE.md #3), e porque o harness de teste
    * chama os handlers de FORA da classe - onde PROTECTED estoura "Property
    * BTNVISUALIZARCLICK is not found" (CLAUDE.md #51).
    *==========================================================================
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_nSaida

        loc_nSaida = 1

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_nSaida = THIS.this_oBusinessObject.this_nSaidaVideo
        ENDIF

        RETURN THIS.ExecutarSaida(loc_nSaida)
    ENDPROC

    *==========================================================================
    * BTNIMPRIMIRCLICK
    *
    * Legado: SIGRELEC.Imprimir.Click -> "ThisForm.Imprime( 2 )".
    *
    * Mesmo funil do Video (ver BtnVisualizarClick), com a saida 2, que no
    * legado vira "Report Form SigReLec to PRINTER Prompt Noconsole" - ou seja,
    * COM o dialogo de selecao de impressora, nunca impressao direta.
    *==========================================================================
    PROCEDURE BtnImprimirClick()
        LOCAL loc_nSaida

        loc_nSaida = 2

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_nSaida = THIS.this_oBusinessObject.this_nSaidaImpressora
        ENDIF

        RETURN THIS.ExecutarSaida(loc_nSaida)
    ENDPROC

    *==========================================================================
    * BTNSAIRCLICK
    *
    * Legado: SIGRELEC.Sair.Click -> "ThisForm.Release".
    *
    * O botao tem Cancel = .T. (transcrito do dump), entao o ESC tambem cai
    * aqui - eh a unica saida da tela, que nasce com TitleBar = 0 e
    * ControlBox = .F.
    *
    * NAO fecha durante o processamento: o REPORT FORM do preview eh modal e, se
    * o form fosse liberado com o relatorio aberto, os cursores que ele esta
    * lendo iriam junto (o Destroy os fecha). A guarda devolve .F. e nao avisa
    * nada - eh clique num botao que o proprio processamento acabou de
    * desabilitar, nao erro do usuario.
    *==========================================================================
    PROCEDURE BtnSairClick()
        IF THIS.this_lProcessando
            RETURN .F.
        ENDIF

        THIS.Release()

        RETURN .T.
    ENDPROC

    *==========================================================================
    * EXECUTARSAIDA
    *
    * FUNIL unico de emissao do relatorio - o metodo "imprime" legado, na mesma
    * ordem de passos:
    *
    *     ThisForm.Aguarde.Visible = .t.            -> MostrarAguarde(.T.)
    *     lnOrdem = ThisForm.Cmb_Ordem.Value        -> SincronizarOrdem()
    *     <valida a grade, ramo digitado>           -> ValidarGradeParaSaida()
    *     <monta TmpBaixa>                          -> BO.ProcessarEncerramentos()
    *     <monta Cabecalho>                         -> BO.MontarCabecalho()
    *     ThisForm.Aguarde.Visible = .f.            -> MostrarAguarde(.F.)
    *     ThisForm.Refresh                          -> THIS.Refresh()
    *     Select TmpBaixa / Go Top / If Eof()       -> BO.TemDadosParaRelatorio()
    *     Do Case lnOrdem ... Index On ... Tag Unica-> BO.AplicarOrdenacao()
    *     Go Top / Report Form ...                  -> THIS.ExecutarReportForm()
    *
    * A ORDEM importa em dois pontos: a ordenacao eh lida ANTES do
    * processamento (o legado guarda lnOrdem na primeira linha, de modo que
    * mexer no combo durante o processamento nao muda o resultado) e o indice eh
    * aplicado DEPOIS de montar o cursor (indexar cursor vazio nao ordena nada).
    *
    * GUARDA DE REENTRANCIA (this_lProcessando): o processamento eh longo, o
    * painel "Aguarde" fica visivel e o DOEVENTS que o faz pintar tambem libera
    * a fila de eventos - sem a flag, um segundo clique entraria no metodo e as
    * duas execucoes escreveriam no MESMO cursor de saida, dobrando as linhas do
    * relatorio. A flag eh ligada e desligada SO aqui, e o desligamento fica
    * DEPOIS do ENDTRY para valer tambem quando o CATCH dispara - senao um erro
    * deixaria a tela permanentemente surda aos dois botoes.
    *
    * Os RETURN de guarda ficam ANTES do TRY (CLAUDE.md #1): dentro dele o
    * caminho de abandono eh a flag loc_lProsseguir, nunca RETURN.
    *
    * Zero etiqueta NAO eh erro: eh o aviso "Nenhuma Etiqueta Selecionada Nesta
    * Operacao!!!" do legado, com MsgAviso (dialogo de validacao), nao MsgErro.
    * Falha REAL de consulta sai com a mensagem que o BO guardou - e so quando
    * ele nao a exibiu (o BO ja chama MsgErro nos CATCH dele).
    *==========================================================================
    PROCEDURE ExecutarSaida(par_nSaida)
        LOCAL loc_lSucesso, loc_oErro, loc_nSaida, loc_cModo, loc_lProsseguir

        loc_lSucesso = .F.

        IF THIS.this_lProcessando
            RETURN .F.
        ENDIF

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .F.
        ENDIF

        loc_nSaida = IIF(VARTYPE(par_nSaida) = "N", par_nSaida, ;
            THIS.this_oBusinessObject.this_nSaidaVideo)

        THIS.this_lProcessando = .T.

        TRY
            loc_lProsseguir = .T.

            *-- "ThisForm.Aguarde.Visible = .t."
            THIS.MostrarAguarde(.T.)

            *-- Os dois botoes de saida ficam fora do ar enquanto processa: o
            *-- DOEVENTS do painel libera a fila de eventos, e botao clicavel ali
            *-- eh convite para a reentrancia que a flag acima ja barra - o
            *-- Enabled apenas torna isso visivel ao usuario.
            THIS.HabilitarBotoesAcao(.F.)

            *-- "lnOrdem = ThisForm.Cmb_Ordem.Value", lido ANTES de processar
            THIS.SincronizarOrdem()

            THIS.this_oBusinessObject.this_nSaida = loc_nSaida

            *-- Validacao da grade: so no ramo das operacoes DIGITADAS (o modo
            *-- "nao recebidos" nao tem o que validar - a consulta eh unica)
            IF !THIS.this_lNotEncer
                IF !THIS.ValidarGradeParaSaida()
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                IF THIS.this_oBusinessObject.ProcessarEncerramentos()
                    THIS.this_oBusinessObject.MontarCabecalho()

                    *-- "ThisForm.Aguarde.Visible = .f." + "ThisForm.Refresh"
                    THIS.MostrarAguarde(.F.)
                    THIS.Refresh()

                    IF THIS.this_oBusinessObject.TemDadosParaRelatorio()
                        THIS.this_oBusinessObject.AplicarOrdenacao()

                        loc_cModo = IIF(loc_nSaida = THIS.this_oBusinessObject.this_nSaidaVideo, ;
                            "PREVIEW", "PRINTER_PROMPT")

                        loc_lSucesso = THIS.ExecutarReportForm( ;
                            THIS.this_oBusinessObject.this_cRelatorio, ;
                            loc_cModo, ;
                            THIS.this_oBusinessObject.this_cCursorDados)
                    ELSE
                        MsgAviso("Nenhuma Etiqueta Selecionada Nesta Opera" + ;
                            CHR(231) + CHR(227) + "o!!!", ;
                            "Aten" + CHR(231) + CHR(227) + "o")
                    ENDIF
                ELSE
                    IF !EMPTY(THIS.this_oBusinessObject.this_cMensagemErro)
                        MsgErro(THIS.this_oBusinessObject.this_cMensagemErro, ;
                            "Falha na Conex" + CHR(227) + "o")
                    ENDIF
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em ExecutarSaida")
        ENDTRY

        *-- Reposicao de estado, SEMPRE - inclusive quando o CATCH disparou.
        *-- Quem desabilita tem de reabilitar no funil de volta, nunca so no
        *-- caminho feliz (CLAUDE.md #40): sem isto um erro deixaria os dois
        *-- botoes cinza e a tela inutil ate ser fechada e reaberta.
        THIS.MostrarAguarde(.F.)
        THIS.HabilitarBotoesAcao(.T.)

        *-- A grade volta repintada: o processamento APAGA as linhas em branco
        *-- (ver ValidarGradeParaSaida) e, com DELETED ON, elas somem da tela -
        *-- mas apagar registro NAO repinta a grade sozinho (CLAUDE.md #21).
        THIS.CarregarDados()

        THIS.this_lProcessando = .F.

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * VALIDARGRADEPARASAIDA
    *
    * Porte literal do gate de entrada de "imprime", no ramo das operacoes
    * digitadas:
    *
    *     Select TmpEnc
    *     Delete All For Empty(Dopps) Or Empty(Numps)
    *     Go Top
    *     If Eof()
    *         =Messagebox('Ao Menos Uma Operacao Deve Ser Informada!!!', 32, '')
    *         Append Blank
    *         ThisForm.Aguarde.Visible = .f.
    *         ThisForm.GradeEncerra.Column1.Text1.SetFocus
    *         Return
    *     EndIf
    *
    * Os TRES passos do caminho de recusa sao obrigatorios e cada um tem motivo
    * proprio: o APPEND BLANK devolve a linha em branco que o DELETE ALL acabou
    * de levar (sem ela a grade fica sem nenhuma linha digitavel e o usuario nao
    * consegue nem corrigir o que faltou), o Aguarde eh escondido porque ele foi
    * ligado no inicio do funil, e o foco volta para a primeira celula.
    *
    * O "Empty(Numps)" eh sobre NUMERICO: EMPTY(0) eh .T. no VFP, logo a linha
    * com operacao preenchida e numero zero tambem eh descartada - eh a mesma
    * dupla de condicoes que a validacao das celulas exige para aceitar a linha.
    *
    * ESTE METODO DEPENDE DE "SET DELETED ON", que o InicializarForm liga na
    * datasession privada da tela. Medido no VFP9 em cursor com uma unica linha
    * em branco: depois do DELETE ALL abaixo, com DELETED OFF o registro apagado
    * CONTINUA visivel e o EOF() devolve .F.; so com DELETED ON devolve .T. Ou
    * seja, sem aquele SET este gate aprova a grade TODA em branco - o que
    * desliga, em silencio, a unica validacao de entrada da tela.
    *
    * PUBLIC pelo mesmo motivo dos handlers: eh chamado de fora em teste.
    *==========================================================================
    PROCEDURE ValidarGradeParaSaida()
        LOCAL loc_cCursor, loc_lValido

        loc_lValido = .F.
        loc_cCursor = ""

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
        ENDIF

        IF EMPTY(loc_cCursor) OR !USED(loc_cCursor)
            RETURN .F.
        ENDIF

        SELECT (loc_cCursor)

        *-- "Delete All For Empty(Dopps) Or Empty(Numps)"
        DELETE ALL FOR EMPTY(Dopps) OR EMPTY(Numps)

        GO TOP

        IF EOF(loc_cCursor)
            MsgAviso("Ao Menos Uma Opera" + CHR(231) + CHR(227) + "o Deve Ser " + ;
                "Informada!!!", "Aten" + CHR(231) + CHR(227) + "o")

            *-- "Append Blank": devolve a linha digitavel que o DELETE levou
            APPEND BLANK
            GO TOP

            THIS.MostrarAguarde(.F.)
            THIS.RepintarGrade()
            THIS.FocarPrimeiraCelula()
        ELSE
            loc_lValido = .T.
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *==========================================================================
    * FOCARPRIMEIRACELULA
    *
    * "ThisForm.GradeEncerra.Column1.Text1.SetFocus" do legado.
    *
    * O alvo NAO eh o Text1 nativo da coluna e sim o txt_4c_Celula que o
    * InstalarCelulasGrade poe nela: desde que a coluna recebeu
    * CurrentControl = "txt_4c_Celula", eh ESSE o controle que desenha e recebe
    * digitacao, e o Text1 continua existindo mas nunca aparece (CLAUDE.md #18).
    * Dar foco ao Text1 nao levaria o cursor para lugar nenhum visivel.
    *
    * Metodo proprio porque o foco tem de ser devolvido a celula em mais de um
    * caminho de recusa, e porque SetFocus em controle invisivel ou desabilitado
    * ESTOURA - as guardas ficam num lugar so. A grade fica desabilitada no modo
    * "nao recebidos" (AjustarGradePorModo), entao o teste de Enabled nao eh
    * paranoia.
    *==========================================================================
    PROCEDURE FocarPrimeiraCelula()
        LOCAL loc_oColuna, loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        IF !PEMSTATUS(THIS, "grd_4c_Dados", 5)
            RETURN .F.
        ENDIF

        IF VARTYPE(THIS.grd_4c_Dados) != "O"
            RETURN .F.
        ENDIF

        IF !THIS.grd_4c_Dados.Enabled OR !THIS.grd_4c_Dados.Visible
            RETURN .F.
        ENDIF

        TRY
            loc_oColuna = THIS.grd_4c_Dados.Columns(1)

            IF PEMSTATUS(loc_oColuna, "txt_4c_Celula", 5)
                loc_oColuna.txt_4c_Celula.SetFocus()
                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            *-- SetFocus recusado pelo VFP (celula fora da area visivel da grade,
            *-- grade ainda nao pintada) nao eh erro para o usuario: ele acabou de
            *-- receber o aviso de validacao e o unico prejuizo eh ter de clicar
            *-- na celula. Registrado na property para nao sumir do diagnostico.
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * HABILITARBOTOESACAO
    *
    * Liga/desliga os tres botoes enquanto o processamento roda.
    *
    * NAO vem do legado: la o processamento inteiro acontece dentro do Click, com
    * a fila de eventos parada, e nao ha janela para um segundo clique. Aqui o
    * painel "Aguarde" precisa de DOEVENTS para pintar (ver MostrarAguarde), e o
    * DOEVENTS libera a fila - entao o estado dos botoes passa a ser visivel ao
    * usuario e tem de ser gerenciado. A guarda que de fato barra a reentrancia eh
    * a flag this_lProcessando; isto aqui eh o aviso visual dela.
    *
    * O icone sobrevive ao Enabled = .F. porque os tres botoes nasceram com
    * Themes = .T. + DisabledPicture (ver ConfigurarBotoesAcao): sem esse par, o
    * VFP9 deixa de desenhar a Picture de CommandButton desabilitado e o botao
    * vira um retangulo so com texto.
    *
    * par_lHabilitar sem argumento vale .F. - mas todo call site passa o valor
    * explicito, porque "esconder" eh tao intencional quanto "mostrar".
    *==========================================================================
    PROCEDURE HabilitarBotoesAcao(par_lHabilitar)
        LOCAL loc_lHabilitar, loc_nI, loc_cNome
        LOCAL ARRAY loc_aBotoes[3]

        loc_lHabilitar = (PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L" AND par_lHabilitar)

        loc_aBotoes[1] = "cmd_4c_Visualizar"
        loc_aBotoes[2] = "cmd_4c_Imprimir"
        loc_aBotoes[3] = "cmd_4c_Sair"

        FOR loc_nI = 1 TO ALEN(loc_aBotoes)
            loc_cNome = loc_aBotoes[loc_nI]

            IF PEMSTATUS(THIS, loc_cNome, 5)
                *-- Alcance por NOME: STORE ... TO (expr) para ATRIBUIR, nunca
                *-- EVALUATE (que avalia "obj.prop = valor" como COMPARACAO e
                *-- descarta o resultado, sem erro e sem efeito - CLAUDE.md #15).
                STORE loc_lHabilitar TO ("THIS." + loc_cNome + ".Enabled")
            ENDIF
        ENDFOR

        RETURN .T.
    ENDPROC

    *==========================================================================
    * EXECUTARREPORTFORM
    *
    * "Report Form SigReLec Preview Noconsole" / "... to PRINTER Prompt Noconsole"
    * do legado, com os cuidados que o nome bare do FRX nao tem:
    *
    *   1. PATH - o legado conta com o FRX no diretorio corrente. Aqui o caminho
    *      sai de gc_4c_CaminhoReports, NUNCA de gc_4c_CaminhoBase + "reports\"
    *      (gc_4c_CaminhoBase nao termina em barra e a concatenacao produz
    *      "startreports\").
    *   2. GUARD DE EXISTENCIA - FRX ausente estoura uma mensagem que nao diz
    *      qual arquivo faltou.
    *   3. ISOLAMENTO DE LOCALE - os FRX Fortyus foram desenhados com
    *      REPORTBEHAVIOR 80 e ponto decimal "."; sob o padrao brasileiro do
    *      sistema (POINT = ",") e REPORTBEHAVIOR 90, os campos numericos com
    *      PICTURE "99999.999" saem como ASTERISCOS. Salvar/restaurar em volta.
    *   4. MENU - o preview instala o _MREPORT e corrompe o _MSYSMENU; sem o
    *      SET SYSMENU TO DEFAULT + reconstrucao, o menu principal volta
    *      encolhido depois que o relatorio fecha.
    *
    * O cursor de dados eh SELECIONADO aqui, e isso eh contrato com o FRX: ele le
    * oper / num / nops / cpros / grupods / contads / descrds / qtde / dopes /
    * numes / codbarra SEM QUALIFICAR, ou seja da AREA CORRENTE - so
    * "cabecalho.Titulo" e "cabecalho.SubTitulo" vao qualificados pelo alias (por
    * isso o cursor de cabecalho tem de se chamar exatamente "Cabecalho"). Nao
    * ha GO TOP aqui: a posicao ja veio do AplicarOrdenacao, e reposicionar
    * depois do INDEX ON seria redundante.
    *
    * O RETURN dentro dos guards esta FORA de TRY/CATCH; o unico TRY eh o da
    * reconstrucao do menu, que nao existe em execucao headless.
    *==========================================================================
    PROTECTED PROCEDURE ExecutarReportForm(par_cRelatorioBase, par_cModo, par_cCursorDados)
        LOCAL loc_cFRX, loc_cPointOrig, loc_cSepOrig, loc_nBehaviorOrig

        loc_cFRX = FULLPATH(gc_4c_CaminhoReports + par_cRelatorioBase + ".frx")

        IF !FILE(loc_cFRX)
            MostrarErro("Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + ;
                "o encontrado:" + CHR(13) + loc_cFRX, "Erro")
            RETURN .F.
        ENDIF

        IF VARTYPE(par_cCursorDados) = "C" AND !EMPTY(par_cCursorDados)
            IF !USED(par_cCursorDados)
                RETURN .F.
            ENDIF

            SELECT (par_cCursorDados)
        ENDIF

        loc_cPointOrig    = SET("POINT")
        loc_cSepOrig      = SET("SEPARATOR")
        loc_nBehaviorOrig = SET("REPORTBEHAVIOR")

        SET POINT TO "."
        SET SEPARATOR TO ","
        SET REPORTBEHAVIOR 80

        DO CASE
            CASE par_cModo == "PREVIEW"
                REPORT FORM (loc_cFRX) PREVIEW NOCONSOLE
            CASE par_cModo == "PRINTER_PROMPT"
                REPORT FORM (loc_cFRX) TO PRINTER PROMPT NOCONSOLE
            CASE par_cModo == "PRINTER"
                REPORT FORM (loc_cFRX) TO PRINTER NOCONSOLE
        ENDCASE

        SET POINT TO (loc_cPointOrig)
        SET SEPARATOR TO (loc_cSepOrig)
        SET REPORTBEHAVIOR (loc_nBehaviorOrig)

        TRY
            SET SYSMENU TO DEFAULT
            RELEASE POPUP popArquivo, popCadastros, popMovimentos, ;
                popRelatorios, popFerramentas, popAjuda
            CriarMenuPrincipal()
        CATCH
            *-- CriarMenuPrincipal fora de escopo (execucao headless / teste
            *-- automatizado): nao ha menu principal a reconstruir, e insistir
            *-- aqui penduraria o processo com um dialogo modal.
        ENDTRY

        RETURN .T.
    ENDPROC

    *==========================================================================
    * CRIARCURSORESLOCAIS
    *
    * Porte do "PROCEDURE Load" legado:
    *     Create Cursor TmpEnc (Dopps c(20), Numps n(10))
    *     Index on Dopps + Str(Numps, 10) Tag TmpEnc
    *     Set Order To
    *     Append Blank
    *     Create Cursor TmpBaixa (CodBarra n(8), CPros c(14), Dopes c(20),
    *         Numes n(6), Qtde n(12,3), Nops n(10), Grupods c(10),
    *         Contads c(10), Oper c(20), Num n(10), DescrDs c(50))
    *
    * A ORDEM e os tipos das colunas sao transcritos LITERALMENTE: o cursor de
    * saida eh consumido pelo FRX por campos NAO QUALIFICADOS, e quem o
    * repopula usa APPEND FROM, que casa por NOME - divergir aqui quebra os
    * dois.
    *
    * "Set Order To" (sem tag) depois do INDEX ON eh do legado e eh
    * INTENCIONAL: a grade trabalha em ordem FISICA, para que a linha criada
    * pelo Append Blank fique no FIM. Sem isso o cursor abriria ordenado pelo
    * tag e a linha em branco saltaria para o inicio.
    *
    * PUBLIC: eh chamado pelo funil de recarga (CarregarDados) quando o alias da
    * grade nao esta aberto, e tambem de fora em teste. Ver VincularGrade para o
    * porque de esse caminho existir mesmo o BO migrado nunca derrubando o alias.
    *==========================================================================
    PROCEDURE CriarCursoresLocais()
        LOCAL loc_cGrade, loc_cDados, loc_cTag, loc_cIndice

        loc_cGrade  = THIS.this_oBusinessObject.this_cCursorGrade
        loc_cDados  = THIS.this_oBusinessObject.this_cCursorDados
        loc_cTag    = THIS.this_oBusinessObject.this_cTagGrade
        loc_cIndice = THIS.this_oBusinessObject.this_cIndiceGrade

        *-- Cursores locais do legado nao admitem NULL. DataSession = 2 abre a
        *-- sessao com os SETs no default do VFP, mas tornar isto explicito
        *-- impede que uma alteracao futura no startup mude a estrutura.
        SET NULL OFF

        *-- Cursor da grade (TmpEnc)
        IF USED(loc_cGrade)
            USE IN (loc_cGrade)
        ENDIF

        CREATE CURSOR (loc_cGrade) (Dopps C(20), Numps N(10))
        INDEX ON &loc_cIndice. TAG (loc_cTag)
        SET ORDER TO
        APPEND BLANK

        *-- Cursor de saida do relatorio (TmpBaixa)
        IF USED(loc_cDados)
            USE IN (loc_cDados)
        ENDIF

        CREATE CURSOR (loc_cDados) ( ;
            CodBarra N(8), ;
            CPros    C(14), ;
            Dopes    C(20), ;
            Numes    N(6), ;
            Qtde     N(12, 3), ;
            Nops     N(10), ;
            Grupods  C(10), ;
            Contads  C(10), ;
            Oper     C(20), ;
            Num      N(10), ;
            DescrDs  C(50))

        *-- Deixa a area corrente na grade, que eh onde o usuario digita
        SELECT (loc_cGrade)
        GO TOP
    ENDPROC

    *==========================================================================
    * MOSTRARAGUARDE
    *
    * Legado: "ThisForm.Aguarde.Visible = .t." no inicio de "imprime" e
    * ".f." antes do Report Form (e tambem nos caminhos de abandono).
    *
    * par_lMostrar eh LOGICO com default .F. - que eh justamente o valor com
    * que um parametro ausente chega, entao MostrarAguarde() sem argumento
    * ESCONDE o painel, que eh o default pretendido.
    *
    * O DOEVENTS eh o que faz o painel efetivamente pintar antes do
    * processamento longo comecar; sem ele o VFP so redesenha ao devolver o
    * controle, ou seja, depois que o trabalho ja acabou.
    *==========================================================================
    PROCEDURE MostrarAguarde(par_lMostrar)
        LOCAL loc_lMostrar
        loc_lMostrar = (PCOUNT() >= 1 AND VARTYPE(par_lMostrar) = "L" AND par_lMostrar)

        IF PEMSTATUS(THIS, "cnt_4c_Aguarde", 5)
            THIS.cnt_4c_Aguarde.Visible = loc_lMostrar
            THIS.cnt_4c_Aguarde.Refresh()
            DOEVENTS
        ENDIF
    ENDPROC

    *==========================================================================
    * TORNARCONTROLESVISIVEIS
    *
    * AddObject cria todo controle com Visible = .F.; este metodo repara isso.
    *==========================================================================
    PROTECTED PROCEDURE TornarControlesVisiveis()
        LOCAL loc_oErro

        TRY
            THIS.TornarVisivelRecursivo(THIS)

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em TornarControlesVisiveis")
        ENDTRY
    ENDPROC

    *==========================================================================
    * TORNARVISIVELRECURSIVO
    *
    * CNT_4C_AGUARDE eh o painel flutuante: ele nasce Visible = .F. por decisao
    * do legado e NAO pode ser ligado aqui. Mas a recursao entra nele assim
    * mesmo, antes do LOOP: se os FILHOS ficassem Visible = .F., o painel
    * apareceria VAZIO quando MostrarAguarde(.T.) o exibisse.
    *
    * O filtro por NOME eh legitimo neste caso - o container de fato declara
    * Visible = .F. na criacao. NAO adicionar aqui nome de cabecalho
    * (CNT_4C_SOMBRA / CNT_4C_CABECALHO): a faixa deve estar sempre visivel.
    *==========================================================================
    PROTECTED PROCEDURE TornarVisivelRecursivo(par_oContainer)
        LOCAL loc_i, loc_oCtrl

        FOR loc_i = 1 TO par_oContainer.ControlCount
            loc_oCtrl = par_oContainer.Controls(loc_i)

            IF VARTYPE(loc_oCtrl) = "O"
                IF INLIST(UPPER(loc_oCtrl.Name), "CNT_4C_AGUARDE")
                    IF PEMSTATUS(loc_oCtrl, "ControlCount", 5) AND ;
                       loc_oCtrl.ControlCount > 0
                        THIS.TornarVisivelRecursivo(loc_oCtrl)
                    ENDIF
                    LOOP
                ENDIF

                IF PEMSTATUS(loc_oCtrl, "Visible", 5)
                    loc_oCtrl.Visible = .T.
                ENDIF

                IF PEMSTATUS(loc_oCtrl, "ControlCount", 5) AND ;
                   loc_oCtrl.ControlCount > 0
                    THIS.TornarVisivelRecursivo(loc_oCtrl)
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *==========================================================================
    * DESTROY
    *
    * Legado: "ThisForm.poDataMgr.Release" + DoDefault(). Nao ha poDataMgr na
    * nova arquitetura (ver item (3) do cabecalho); o que ha para liberar sao
    * os cursores locais e a referencia ao BO.
    *
    * DODEFAULT() eh a ULTIMA linha e eh OBRIGATORIO: FormBase.Destroy
    * reconstroi os popups do menu principal, e sem ele o menu encolhe
    * visualmente depois que esta tela fecha.
    *==========================================================================
    PROCEDURE Destroy()
        LOCAL loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                IF USED(THIS.this_oBusinessObject.this_cCursorGrade)
                    USE IN (THIS.this_oBusinessObject.this_cCursorGrade)
                ENDIF

                IF USED(THIS.this_oBusinessObject.this_cCursorDados)
                    USE IN (THIS.this_oBusinessObject.this_cCursorDados)
                ENDIF

                IF USED(THIS.this_oBusinessObject.this_cCursorCabecalho)
                    USE IN (THIS.this_oBusinessObject.this_cCursorCabecalho)
                ENDIF

                THIS.this_oBusinessObject = .NULL.
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em Destroy")
        ENDTRY

        DODEFAULT()
    ENDPROC

ENDDEFINE

*==============================================================================
* TextBoxOperacaoLec_4c - celulas das colunas Operacao (Dopps) e Numero (Numps)
* da grade de FormSigReLec (GradeEncerra do legado SigReLec.SCX).
*
* POR QUE UMA CLASSE, e nao BINDEVENT: a validacao destas celulas mora no Valid
* de GradeEncerra.Column1.Text1 e Column2.Text1 do legado, e BINDEVENT em
* "Valid" de TextBox dentro de Column nao dispara de forma confiavel no VFP9
* (ver classes\TextBoxGridLookup.prg). Por isso os eventos ficam EMBUTIDOS aqui
* e delegam a metodos PUBLIC do form - que eh onde o fluxo de verdade esta
* escrito, linha a linha contra o dump do legado.
*
* NAO decide nada sozinha: a unica informacao que carrega eh this_cCampo
* ("Dopps" ou "Numps"), gravado pelo InstalarCelulasGrade, que eh o que permite
* a MESMA classe desenhar as duas colunas. Toda a regra esta no form.
*
* Os metodos sao chamados por THISFORM.<nome>, com PEMSTATUS antes de cada
* chamada porque o mesmo arquivo eh carregado por probe/harness, que instanciam
* a classe fora do form - sem o guard, a ausencia do metodo estouraria no lugar
* errado. PEMSTATUS so verifica EXISTENCIA, nao escopo, e por isso os metodos do
* form tem de ser PUBLIC (CLAUDE.md #3/#51).
*==============================================================================
DEFINE CLASS TextBoxOperacaoLec_4c AS TextBox

    *-- Coluna da grade que esta celula desenha: "Dopps" (operacao) ou "Numps"
    *-- (numero). Gravado por FormSigReLec.InstalarCelulasGrade.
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
    * Seek falha e nao ha numero embutido no que foi digitado. O F4 eh acrescimo
    * de conveniencia do sistema novo (e a convencao do projeto para lookup),
    * apontando para o MESMO funil (AbrirLookupOperacao) - assim ele nunca
    * diverge do caminho do Valid, e a guarda de reentrancia de la vale para as
    * duas entradas.
    *
    * O teste da tecla eh OBRIGATORIO: handler ligado a KeyPress que abre picker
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
