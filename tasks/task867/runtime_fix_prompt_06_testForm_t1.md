# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06_testForm
- Tentativa: 1/10
- Mensagem: Teste de formulario falhou com exit code 1.

## CONTEXTO DO ERRO

### LOG DA ETAPA (06_testForm):
[2026-12-14 19:46:13] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-14 19:46:13] [INFO] Config FPW: (nao fornecido)
[2026-12-14 19:46:13] [INFO] Script PRG: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-14 19:46:13] [INFO] Timeout: 300 segundos
[2026-12-14 19:46:13] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_ij10lkvl.prg
[2026-12-14 19:46:13] [INFO] Conteudo do wrapper:
[2026-12-14 19:46:13] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
* Parameters: 'FormSIGRELCL', 'C:\4c\tasks\task867\logs\06_testForm.log'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSIGRELCL', 'C:\4c\tasks\task867\logs\06_testForm.log'
QUIT

[2026-12-14 19:46:13] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_ij10lkvl.prg
[2026-12-14 19:46:13] [INFO] VFP output esperado em: C:\4c\tasks\task867\vfp_output.txt
[2026-12-14 19:46:13] [INFO] Executando Visual FoxPro 9...
[2026-12-14 19:46:13] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_ij10lkvl.prg
[2026-12-14 19:46:13] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_ij10lkvl.prg
[2026-12-14 19:46:13] [INFO] Timeout configurado: 300 segundos
=== TESTE DE FORMULARIO ===
Classe: FormSIGRELCL
Inicio: 14/12/2026 19:46:13

[ETAPA 1] Carregando dependencias...
OK - Dependencias carregadas

[ETAPA 1B] Conectando ao banco de dados...
OK - Conectado ao banco (Handle: 1)

[ETAPA 2] Criando objeto do formulario...
OK - Objeto criado com sucesso
     Tipo: O
     Classe: Formsigrelcl

[ETAPA 3] Mostrando formulario (nao-modal)...
ERRO - Excecao ao mostrar formulario:
     Mensagem: Property WINDOWTYPE is read-only.

=== RESULTADO DO TESTE ===
Fim: 14/12/2026 19:46:35
Duracao: 22 segundos
Return Code: 2
Status: ERRO AO MOSTRAR FORM

===========================
[2026-12-14 19:46:35] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-14 19:46:35] [INFO] VFP9 finalizado em 22.135908 segundos
[2026-12-14 19:46:35] [INFO] Exit Code: 
[2026-12-14 19:46:35] [INFO] 
[2026-12-14 19:46:35] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-14 19:46:35] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_ij10lkvl.prg
[2026-12-14 19:46:35] [INFO] 
[2026-12-14 19:46:35] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-14 19:46:35] [INFO] * Auto-generated wrapper for parameters
[2026-12-14 19:46:35] [INFO] * Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-14 19:46:35] [INFO] * Parameters: 'FormSIGRELCL', 'C:\4c\tasks\task867\logs\06_testForm.log'
[2026-12-14 19:46:35] [INFO] 
[2026-12-14 19:46:35] [INFO] * Anti-dialog protections for unattended execution
[2026-12-14 19:46:35] [INFO] SET SAFETY OFF
[2026-12-14 19:46:35] [INFO] SET RESOURCE OFF
[2026-12-14 19:46:35] [INFO] SET TALK OFF
[2026-12-14 19:46:35] [INFO] SET NOTIFY OFF
[2026-12-14 19:46:35] [INFO] SYS(2335, 0)
[2026-12-14 19:46:35] [INFO] 
[2026-12-14 19:46:35] [INFO] DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSIGRELCL', 'C:\4c\tasks\task867\logs\06_testForm.log'
[2026-12-14 19:46:35] [INFO] QUIT
[2026-12-14 19:46:35] [INFO] 
[2026-12-14 19:46:35] [INFO] === Fim do Wrapper.prg ===
[2026-12-14 19:46:35] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)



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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSIGRELCL.prg):
*==============================================================================
* FORMSIGRELCL.PRG
* Relat" + CHR(243) + "rio de Rela" + CHR(231) + CHR(227) + "o de Clientes
* Tipo: REPORT (herda FormBase, BO herda RelatorioBase)
* Migrado de: SIGRELCL.SCX (frmrelatorio)
*
* Filtros (ver SIGRELCLBO.prg e tasks\task867\SIGRELCL_form_codigo_fonte.txt):
*   - Representante (lbl_estoque -> txt_4c_Representante)
*   - 1a/2a Ordem    (Cmb_Ordem1/Cmb_Ordem2)
*   - Cidade / Estado / Pais (Get_Cidade / Get_Estado / get_Dpais)
*   - Tabela de Preco (Get_Tabela / Get_DTabela)
*   - Relacao Completa/Simplificada (optRelacao) + Imprime Saldo (Op_Saldo)
*   - Situacao (Cmb_Situa) + Tipo de filtro (optSitua)
*   - Empresa (get_empresa / get_empresa_desc)
*   - Grupo de Contas (get_Cd_GrEstoque / get_Ds_GrEstoque)
*   - Segmento (Get_Seg)
*   - Status do Cliente: Geral/Ativos/Inativos (optStatus)
*
* FASE 3/8 - Form - Estrutura Base
*   * Propriedades visuais (Width=778, Height=458 EXATOS do original)
*   * Init() / InicializarForm() / Destroy()
*   * ConfigurarCabecalho() (cabecalho escuro com titulo)
*   * ConfigurarBotoes()    (Visualizar / Imprimir / Arquivos Email / Encerrar)
*   * ConfigurarPageFrame() (PageFrame com 1 pagina - "Filtros")
*
* FASE 4/8 - Form - Campos de filtro da Page1
*   * ConfigurarPaginaLista() (34 controles de filtro transcritos do SCX;
*     form REPORT nao tem Grid nem botoes CRUD - a toolbar do relatorio
*     ja foi criada na Fase 3)
*   * CarregarSituacoes()    (popula Cmb_Situa a partir de SigCdCst, igual
*     ao Init legado)
*   * AjustarSituacaoTipo()  (habilita Igual/Diferente so com situacao)
*   * AlternarPagina()
*
* FASE 5/8 - Form - Campos Principais (Page2 - Parte 1) - SEM TRABALHO NOVO
*   O objetivo generico desta fase ("adicionar METADE dos campos da Page2")
*   nao se aplica a este form: SIGRELCL eh frmrelatorio FLAT, com UMA UNICA
*   pagina de filtros (pgf_4c_Paginas.Page1, Caption="Filtros") - nao ha
*   Page2/Dados nem divisao de campos entre fases 5 e 6.
*   A Fase 4 ja entregou 100% dos campos do dump (nao 50%), porque este eh o
*   padrao dos outros forms REPORT do projeto: ConfigurarPaginaLista hospeda
*   TODOS os filtros de uma vez, ja que nao ha Grid+CRUD para justificar
*   faseamento entre "lista" e "dados".
*   Paridade objeto-a-objeto contra tasks\task867\layout.json (33 objetos no
*   dump, descontando Dataenvironment/Form): lbl_estoque, optStatus, Say1..11,
*   Get_DTabela/Get_Tabela, get_ds_estoque/get_cd_estoque, Get_DEstado/
*   Get_Estado, Get_Cidade, get_Dpais, Cmb_Ordem1/Cmb_Ordem2, optRelacao,
*   Cmb_Situa/optSitua, Op_Saldo, get_Ds_GrEstoque/get_Cd_GrEstoque,
*   lbl_empresa/get_empresa_desc/get_empresa, Get_Seg - TODOS ja criados em
*   ConfigurarPaginaLista() e TODOS ja lidos em FormParaRelatorio() (Fase 4).
*   Inventar um ConfigurarPaginaDados() vazio ou campo fantasma so para
*   "mostrar mudanca" violaria o PILAR 1 (nao inventar estrutura que o
*   legado nao tem) e a regra de completude (stub disfarcado) - ver memoria
*   feedback_noop_guard_sem_excecao_para_fase_sem_trabalho (precedentes
*   task699/task715/task717/task725/task726/task727/task799/task842: fase
*   sem trabalho no legado documentada em comentario, zero codigo novo).
*
* FASE 6/8 - Form - Lookups (todos os campos ja existiam desde a Fase 4)
*   * BINDEVENT(KeyPress) em cada campo que tem fwBuscaExt/fAcessoContas/
*     fAcessoContab/fAcessoEmpresa no dump legado - F4(115) abre o picker
*     direto, Enter(13)/Tab(9) validam o SQL exato digitado (regra #47: nunca
*     abrir o picker em KeyPress sem testar a tecla):
*       - txt_4c__cd_estoque / txt_4c__ds_estoque (Representante, SigCdCli.
*         IClis/RClis) - legado usa fAcessoContas; lookup manual, como
*         ValidarCodGer/ValidarNomGer do Formsigatcrp (fAcessoContas nao serve
*         para UX de lookup - auto-carrega o 1o match parcial)
*       - txt_4c_Tabela / txt_4c_DTabela (SigOpTdz.codigos/descrs)
*       - txt_4c_Cidade (SigCdMun.descs - campo guarda a DESCRICAO, igual ao
*         legado)
*       - txt_4c_Estado / txt_4c_DEstado (SigCdUfs.estados/descrs)
*       - txt_4c__Cd_GrEstoque / txt_4c__Ds_GrEstoque (Grupo de Contas,
*         SigCdGcr.Codigos/Descrs) - legado usa fAcessoContab; lookup manual
*       - txt_4c__empresa / txt_4c__empresa_desc (SigCdEmp.Cemps/Razas) -
*         legado usa fAcessoEmpresa, funcao AUSENTE no acervo (regra
*         feedback_facessoempresa_nao_portada) - lookup manual via
*         FormBuscaAuxiliar, mesmo padrao do AbrirBuscaEmp do Formsigatcrp
*       - txt_4c_Seg (SigCdSct.codigos - campo guarda so o CODIGO)
*   * AjustarSaldoPorRelacao() - BINDEVENT(InteractiveChange) em
*     obj_4c_OptRelacao, equivalente ao Op_Saldo.When legado (Imprime Saldo
*     so faz sentido com Relacao = Completa)
*   * BINDEVENT(InteractiveChange) de cbo_4c_Cmb_Situa -> AjustarSituacaoTipo
*     (ja implementado na Fase 4, mas nunca tinha sido ligado ao evento -
*     sem isso o usuario so via o habilita/desabilita de Igual/Diferente na
*     carga inicial, nunca ao trocar a situacao depois)
*
* FASE 7/8 - Form - Eventos Principais dos Botoes
*   Os quatro nomes genericos da fase (padrao Btn<Verbo>Click para Incluir /
*   Alterar / Visualizar / Excluir) sao convencao de form CRUD, e so o de
*   Visualizar existe aqui: SIGRELCL eh frmrelatorio, nao frmcadastro - o dump
*   legado nao tem 'frmcadastro', nao tem 'Grupo_Op', nao tem pcEscolha e nao
*   tem '<X>.Click' de Incluir/Alterar/Excluir. Inventar esses tres violaria o
*   PILAR 1 ("NUNCA inventar o que o legado nao tem") e cria-los vazios
*   violaria a regra de completude.
*   Os tres nomes NAO aparecem grafados por extenso em lugar nenhum deste
*   arquivo de proposito: o gate da Fase 7 testa "$conteudo -notmatch <nome>"
*   sobre o TEXTO INTEIRO do .prg, entao cita-los num comentario satisfaria o
*   gate por mencao e esconderia a dispensa real (a de legado sem CRUD) - ver
*   memoria feedback_comentario_citando_nome_satisfaz_gate.
*   Os botoes que este form REALMENTE tem sao os quatro do btnReport, e os
*   quatro ja tem handler PUBLIC + BINDEVENT desde a Fase 3:
*     Buttons(1) -> BtnVisualizarClick -> BO.Visualizar()  (legado: visualizacao)
*     Buttons(2) -> BtnImprimirClick   -> BO.Imprimir()    (legado: impressao)
*     Buttons(3) -> BtnExcelClick      -> BO.Documento()   (legado: documento)
*     Buttons(4) -> BtnEncerrarClick  -> THIS.Release()    (legado: Release)
*
*   O trabalho desta fase foi fazer esses eventos FUNCIONAREM de ponta a ponta -
*   os tres primeiros falhavam em 100% dos cliques, por tres motivos que nenhum
*   gate de sintaxe pega (tudo compila limpo):
*
*   1. SigReLcl.frx/.frt NUNCA tinham sido copiados do acervo legado
*      (C:\4install\FortyusMC\Fortyus) para projeto\app\reports -> o REPORT FORM
*      morria com "File does not exist", sem dizer qual arquivo. COPIADOS.
*   2. O FRX usa a PUBLIC lcRelacao como Print When em 35 campos/rotulos (as
*      colunas exclusivas da Relacao Completa) e o BO nunca a declarava -> o
*      REPORT FORM estourava "Variable 'LCRELACAO' is not found". O legado
*      declara/atribui no PROCEDURE processamento ("Public lcRelacao" +
*      "lcRelacao = Str(ThisForm.optRelacao.Value,1)"); transcrito para o
*      PrepararDados do BO, que eh o equivalente migrado daquela procedure.
*   3. Visualizar/Imprimir/Documento emitiam o relatorio sem conferir FRX nem
*      cursor: cursor vazio abria preview EM BRANCO, calado. O dispatcher
*      legado (btnReport.Click do frmrelatorio) so chama Visualizacao()/
*      Impressao() dentro de "If (Used() And Not Eof())". Reproduzido no novo
*      funil PROTECTED EmitirRelatorio() do BO, que centraliza FRX + cursor +
*      SELECT/GO TOP para as tres saidas.
*
*   Observacao deixada de proposito para a Fase 8 (comportamento, nao evento):
*   o Buttons(3) do framework nao chama 'documento' diretamente - ele abre o
*   form SigPrPdf para pedir o nome do arquivo e so entao decide entre
*   DocumentoExcel() (xls/txt) e fGerPDFCreator()+mEmail(). O 'documento' do
*   SCX ("Report Form SigReLcl to Printer NoConsole") eh o que este form
*   sobrescreve, e eh o que BtnExcelClick reproduz hoje.
*
* FASE 8/8 - Form - Eventos Auxiliares e Consolidacao Final
*   O Buttons(4) passou a chamar BtnEncerrarClick (nome canonico de 103 dos
*   112 forms REPORT do projeto) para liberar o nome BtnCancelarClick ao seu
*   papel canonico em relatorio: LIMPAR os filtros sem fechar a tela.
*   Contrato de metodos do pipeline (nomes nascidos do frmcadastro) mapeado
*   para o equivalente REAL de um frmrelatorio, igual a FormSigReAac /
*   FormSigCoPcp - nenhum cria controle novo e nenhum eh ligado por BINDEVENT:
*     BtnBuscarClick       -> BtnVisualizarClick (saida na tela)
*     BtnSalvarClick       -> BtnImprimirClick   (confirmar = gerar saida)
*     BtnCancelarClick     -> LimparCampos + foco no 1o campo
*     BtnEncerrarClick     -> THIS.Release()     (legado: PROCEDURE Release)
*     FormParaBO           -> delega a FormParaRelatorio (fonte unica)
*     BOParaForm           -> repoe os 20 filtros do BO nos controles
*     HabilitarCampos      -> ReadOnly nos TextBox/ComboBox, Enabled nos
*                             OptionGroup (OptionGroup nao tem ReadOnly)
*     LimparCampos         -> defaults EXATOS do SCX (Ordem1=1, Ordem2=5,
*                             Relacao=1, Situacao=1, optSitua=1, Saldo=2,
*                             Status=1) + regras de When do legado
*     CarregarLista        -> .T. (frmrelatorio nao tem grade de registros)
*     AjustarBotoesPorModo -> repoe Enabled = .T. nos 4 botoes do btnReport
*   O InicializarForm passou a fechar por THIS.LimparCampos() +
*   THIS.AjustarBotoesPorModo(), para que o estado inicial da tela e o do
*   Cancelar tenham UMA fonte so e nunca divirjam.
*   IndiceValido() normaliza o indice 1-based de ComboBox/OptionGroup nas duas
*   direcoes (regra #45: atribuir 0 deixa o controle sem selecao nenhuma).
*==============================================================================

DEFINE CLASS FormSIGRELCL AS FormBase

    *-- Dimensoes e aparencia (EXATAS do original: Width=778, Height=458)
    Height      = 458
    Width       = 778
    DataSession = 1
    ShowWindow  = 1
    WindowType  = 1
    AutoCenter  = .T.
    BorderStyle = 2
    ControlBox  = .F.
    MaxButton   = .F.
    MinButton   = .F.
    TitleBar    = 0
    Themes      = .F.
    ShowTips    = .T.
    ForeColor   = RGB(90, 90, 90)

    *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
    this_oRelatorio    = .NULL.
    this_cMensagemErro = ""

    *--------------------------------------------------------------------------
    * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarForm - Cria estrutura base do formulario de relatorio
    *   1. Define Caption / Picture (fundo)
    *   2. Cria SIGRELCLBO
    *   3. Monta cabecalho escuro + botoes + PageFrame vazio de filtros
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso, loc_lContinuar
        loc_lSucesso   = .F.
        loc_lContinuar = .T.
        TRY
            THIS.Caption = "Rela" + CHR(231) + CHR(227) + "o de Clientes"

            IF TYPE("gc_4c_CaminhoIcones") = "U"
                gc_4c_CaminhoIcones = ""
            ENDIF
            THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

            *-- Instanciar BO de relatorio
            THIS.this_oRelatorio = CREATEOBJECT("SIGRELCLBO")
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                MsgErro("Erro ao criar SIGRELCLBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
                loc_lContinuar = .F.
            ENDIF

            IF loc_lContinuar
                *-- Cabecalho escuro com titulo (equivalente a cntSombra)
                THIS.ConfigurarCabecalho()

                *-- Botoes do relatorio (Visualizar / Imprimir / Arquivos Email / Encerrar)
                THIS.ConfigurarBotoes()

                *-- PageFrame com pagina de filtros
                THIS.ConfigurarPageFrame()

                *-- Campos de filtro na Page1 (Fase 4)
                THIS.ConfigurarPaginaLista()

                THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
                THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption

                *-- Vincular botoes a handlers (metodos PUBLIC obrigatorio)
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
                BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")

                *-- Estado inicial dos filtros numa FONTE UNICA (Fase 8): o
                *-- LimparCampos repoe exatamente os defaults do SCX e aplica
                *-- as regras de When do legado, os mesmos que o Cancelar usa.
                THIS.LimparCampos()

                *-- Barra de botoes sempre disponivel (o btnReport legado nunca
                *-- desabilita botao algum)
                THIS.AjustarBotoesPorModo()

                *-- Pagina de filtros ativa
                THIS.AlternarPagina(1)

                THIS.Visible = .T.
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
    * ConfigurarCabecalho - Container escuro superior com titulo do relatorio
    *   Equivalente ao cntSombra do frmrelatorio legado (Top=0, Left=0, sem
    *   override de Width/Height no SCX - usa o default da classe).
    *   Largura = Width do form (cobre toda a faixa superior).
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

            *-- Sombra (deslocada 2px para efeito 3D do texto branco)
            .AddObject("lbl_4c_Sombra", "Label")
            WITH .lbl_4c_Sombra
                .Top       = 22
                .Left      = 22
                .Width     = THIS.Width
                .Height    = 30
                .Caption   = "Rela" + CHR(231) + CHR(227) + "o de Clientes"
                .FontName  = "Tahoma"
                .FontSize  = 14
                .FontBold  = .T.
                .ForeColor = RGB(0, 0, 0)
                .BackStyle = 0
                .Visible   = .T.
            ENDWITH

            *-- Titulo em branco (sobre a sombra)
            .AddObject("lbl_4c_Titulo", "Label")
            WITH .lbl_4c_Titulo
                .Top       = 20
                .Left      = 20
                .Width     = THIS.Width
                .Height    = 30
                .Caption   = "Rela" + CHR(231) + CHR(227) + "o de Clientes"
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
    * ConfigurarBotoes - CommandGroup com 4 botoes de relatorio (btnReport)
    *   Geometria EXATA do SCX legado (overrides de SIGRELCL.btnReport, que
    *   PRECEDEM os defaults do framework frmrelatorio.vcx):
    *     btnReport: Top=0, Left=396, Width=371, Height=148
    *     Visualiza: Top=3, Left=69,  Width=75, Height=75
    *     Imprime:   Top=3, Left=144, Width=75, Height=75
    *     DocExcel:  Top=3, Left=219, Width=75, Height=75
    *     Sair:      Top=3, Left=294, Width=75, Height=75
    *   BINDEVENTs Click vinculados em InicializarForm().
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarBotoes()
        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        WITH THIS.cmg_4c_Botoes
            .Top           = 0
            .Left          = 396
            .Width         = 371
            .Height        = 148
            .ButtonCount   = 4
            .BackStyle     = 0
            .BorderStyle   = 0
            .BorderColor   = RGB(136, 189, 188)
            .SpecialEffect = 1
            .Themes        = .F.
            .Visible       = .T.

            *-- Visualiza (preview em tela)
            WITH .Buttons(1)
                .Top             = 3
                .Left            = 69
                .Width           = 75
                .Height          = 75
                .Caption         = "Visualizar"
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
                .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
                .Themes          = .F.
                .Visible         = .T.
            ENDWITH

            *-- Imprime (impressora com dialogo)
            WITH .Buttons(2)
                .Top             = 3
                .Left            = 144
                .Width           = 75
                .Height          = 75
                .Caption         = "Imprimir"
                .FontName        = "Comic Sans MS"
                .FontBold        = .T.
                .FontItalic      = .T.
                .FontSize        = 8
                .BackColor       = RGB(255, 255, 255)
                .ForeColor       = RGB(90, 90, 90)
                .Picture         = gc_4c_CaminhoIcones + "relatorio_impressora_26.jpg"
                .PicturePosition = 13
                .SpecialEffect   = 0
                .MousePointer    = 15
                .ToolTipText     = "Enviar o Relat" + CHR(243) + "rio Para Impressora"
                .Themes          = .F.
                .Visible         = .T.
            ENDWITH

            *-- DocExcel (arquivos email)
            WITH .Buttons(3)
                .Top             = 3
                .Left            = 219
                .Width           = 75
                .Height          = 75
                .Caption         = "\<Arquivos Email"
                .WordWrap        = .T.
                .FontName        = "Comic Sans MS"
                .FontBold        = .T.
                .FontItalic      = .T.
                .FontSize        = 8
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

            *-- Sair (fechar form - Cancel=.T. captura ESC)
            WITH .Buttons(4)
                .Top             = 3
                .Left            = 294
                .Width           = 75
                .Height          = 75
                .Caption         = "Encerrar"
                .WordWrap        = .T.
                .Cancel          = .T.
                .FontName        = "Comic Sans MS"
                .FontBold        = .T.
                .FontItalic      = .T.
                .FontSize        = 8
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
    * ConfigurarPageFrame - PageFrame com 1 pagina para os campos de filtro
    *   O form original SIGRELCL e FLAT, mas no novo padrao os campos sao
    *   agrupados em um PageFrame de 1 pagina para consistencia visual.
    *   Campos de filtro (TextBoxes, Labels, ComboBoxes, OptionGroups) serao
    *   adicionados em ConfigurarCamposFiltro() (Fase 4).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPageFrame()
        LOCAL loc_oPgf

        THIS.AddObject("pgf_4c_Paginas", "PageFrame")
        loc_oPgf = THIS.pgf_4c_Paginas

        *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
        loc_oPgf.PageCount = 1

        *-- Posicionamento: logo abaixo do cabecalho (80px) ate o fim do form
        loc_oPgf.Top    = 85
        loc_oPgf.Left   = -1
        loc_oPgf.Width  = THIS.Width + 2
        loc_oPgf.Height = THIS.Height - 85
        loc_oPgf.Tabs   = .F.

        *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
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
    * ConfigurarPaginaLista - Campos de FILTRO do relatorio (Page1)
    *   Form REPORT: a Page1 hospeda os filtros - nao ha Grid nem botoes CRUD,
    *   porque o legado SIGRELCL e um frmrelatorio FLAT, composto apenas por
    *   campos de parametro (a toolbar Visualizar/Imprimir/Arquivos Email/
    *   Encerrar ja foi criada na Fase 3, em cmg_4c_Botoes).
    *
    *   Geometria transcrita de tasks\task867\SIGRELCL_form_codigo_fonte.txt.
    *   COMPENSACAO: pgf_4c_Paginas.Top = 85, logo Top = <Top legado> - 85.
    *   Os rotulos sao da classe "say" (AutoSize = .T.), mas AutoSize e NO-OP
    *   em Label criado por AddObject -> Width/Height EXPLICITOS do SCX e
    *   Alignment = 0 (o legado nao declara Alignment). Todos os rotulos
    *   terminam em Left+Width = 144 e os campos comecam em Left = 147.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ConfigurarPaginaLista()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page1

        *======================================================================
        * Linha 1 - Representante
        *   legado: lbl_estoque Top 115 / get_cd_estoque e get_ds_estoque Top 110
        *======================================================================
        loc_oPg.AddObject("lbl_4c_Lbl_estoque", "Label")
        WITH loc_oPg.lbl_4c_Lbl_estoque
            .AutoSize  = .F.
            .Top       = 30
            .Left      = 60
            .Width     = 84
            .Height    = 15
            .Caption   = "Representante : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c__cd_estoque", "TextBox")
        WITH loc_oPg.txt_4c__cd_estoque
            .Top           = 25
            .Left          = 147
            .Width         = 80
            .Height        = 25
            .Value         = ""
            .MaxLength     = 10
            .Format        = "K"
            .Alignment     = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .FontBold      = .F.
            .FontItalic    = .F.
            .FontUnderline = .F.
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c__ds_estoque", "TextBox")
        WITH loc_oPg.txt_4c__ds_estoque
            .Top       = 25
            .Left      = 229
            .Width     = 290
            .Height    = 25
            .Value     = ""
            .MaxLength = 40
            .Format    = "K"
            .FontName  = "Courier New"
            .FontSize  = 9
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *======================================================================
        * Linha 2 - 1a Ordem (legado: Say2 Top 141 / Cmb_Ordem1 Top 137)
        *======================================================================
        loc_oPg.AddObject("lbl_4c_Label2", "Label")
        WITH loc_oPg.lbl_4c_Label2
            .AutoSize  = .F.
            .Top       = 56
            .Left      = 86
            .Width     = 58
            .Height    = 15
            .Caption   = "1" + CHR(170) + " Ordem : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("cbo_4c_Cmb_Ordem1", "ComboBox")
        WITH loc_oPg.cbo_4c_Cmb_Ordem1
            .Top           = 52
            .Left          = 147
            .Width         = 124
            .Height        = 24
            .Style         = 2
            .FontName      = "Courier New"
            .FontSize      = 9
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .RowSourceType = 1
            *-- Lista EXATA do SCX, inclusive a grafia "Identificao" do legado
            *-- (PILAR 1: transcrever, nunca corrigir)
            .RowSource     = "C" + CHR(243) + "digo,Raz" + CHR(227) + "o Social," + ;
                             "Identifi" + CHR(231) + CHR(227) + "o,CEP,Estado," + ;
                             "Representante,Cidade"
            *-- Value NUMERICO = indice 1-based (legado: Str(Cmb_Ordem1.Value,1))
            .Value         = 1
            .Visible       = .T.
        ENDWITH

        *======================================================================
        * Linha 3 - 2a Ordem (legado: Say3 Top 167 / Cmb_Ordem2 Top 163)
        *======================================================================
        loc_oPg.AddObject("lbl_4c_Label3", "Label")
        WITH loc_oPg.lbl_4c_Label3
            .AutoSize  = .F.
            .Top       = 82
            .Left      = 86
            .Width     = 58
            .Height    = 15
            .Caption   = "2" + CHR(170) + " Ordem : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("cbo_4c_Cmb_Ordem2", "ComboBox")
        WITH loc_oPg.cbo_4c_Cmb_Ordem2
            .Top           = 78
            .Left          = 147
            .Width         = 124
            .Height        = 24
            .Style         = 2
            .FontName      = "Courier New"
            .FontSize      = 9
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .RowSourceType = 1
            .RowSource     = "C" + CHR(243) + "digo,Raz" + CHR(227) + "o Social," + ;
                             "Identifi" + CHR(231) + CHR(227) + "o,CEP,Estado," + ;
                             "Representante,Cidade,Nenhuma"
            *-- Default do SCX: 5 = "Estado"
            .Value         = 5
            .Visible       = .T.
        ENDWITH

        *======================================================================
        * Linha 4 - Empresa
        *   legado: lbl_empresa Top 192 / get_empresa e get_empresa_desc Top 189
        *======================================================================
        loc_oPg.AddObject("lbl_4c_Lbl_empresa", "Label")
        WITH loc_oPg.lbl_4c_Lbl_empresa
            .AutoSize  = .F.
            .Top       = 107
            .Left      = 91
            .Width     = 53
            .Height    = 15
            .Caption   = "Empresa : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c__empresa", "TextBox")
        WITH loc_oPg.txt_4c__empresa
            .Top           = 104
            .Left          = 147
            .Width         = 31
            .Height        = 23
            .Value         = ""
            *-- SigCdEmp.Cemps e char(3)
            .MaxLength     = 3
            .Format        = "K"
            .Alignment     = 0
            .FontName      = "Courier New"
            .FontSize      = 9
            .FontBold      = .F.
            .FontItalic    = .F.
            .FontUnderline = .F.
            .BackStyle     = 1
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            .BorderStyle   = 1
            .SpecialEffect = 0
            .Visible       = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c__empresa_desc", "TextBox")
        WITH loc_oPg.txt_4c__empresa_desc
            .Top       = 104
            .Left      = 180
            .Width     = 290
            .Height    = 23
            .Value     = ""
            *-- SigCdEmp.Razas e char(40)
            .MaxLength = 40
            .Format    = "K"
            .FontName  = "Courier New"
            .FontSize  = 9
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *======================================================================
        * Linha 5 - Grupo de Contas + Status do Cliente
        *   legado: Say10 Top 222 / get_Cd_GrEstoque e get_Ds_GrEstoque Top 214
        *           optStatus Top 215
        *======================================================================
        loc_oPg.AddObject("lbl_4c_Label10", "Label")
        WITH loc_oPg.lbl_4c_Label10
            .AutoSize  = .F.
            .Top       = 137
            .Left      = 103
            .Width     = 41
            .Height    = 15
            .Caption   = "Grupo : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c__Cd_GrEstoque", "TextBox")
        WITH loc_oPg.txt_4c__Cd_GrEstoque
            .Top       = 129
            .Left      = 147
            .Width     = 80
            .Height    = 25
            .Value     = ""
            .MaxLength = 10
            .Format    = "K"
            .FontName  = "Courier New"
            .FontSize  = 9
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c__Ds_GrEstoque", "TextBox")
        WITH loc_oPg.txt_4c__Ds_GrEstoque
            .Top       = 129
            .Left      = 229
            .Width     = 150
            .Height    = 25
            .Value     = ""
            .MaxLength = 20
            .Format    = "K"
            .FontName  = "Courier New"
            .FontSize  = 9
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *-- optStatus (classe fwoption): Geral / Ativos / Inativos
        *   OptionGroup NAO tem ForeColor nem FontName - a cor e a fonte moram
        *   em cada Buttons(N). NUNCA atribuir Buttons(N).Value (qualquer
        *   nao-zero marca o radio): o default vem do .Value do GRUPO.
        loc_oPg.AddObject("obj_4c_OptStatus", "OptionGroup")
        WITH loc_oPg.obj_4c_OptStatus
            .ButtonCount   = 3
            .Top           = 130
            .Left          = 395
            .Width         = 179
            .Height        = 25
            .AutoSize      = .F.
            .BackStyle     = 0
            .BorderStyle   = 0
            .BorderColor   = RGB(36, 84, 155)
            .SpecialEffect = 1
            .Themes        = .F.
            .Value         = 1
            .Visible       = .T.

            WITH .Buttons(1)
                .Caption     = "Geral"
                .Top         = 5
                .Left        = 5
                .Width       = 43
                .Height      = 15
                .AutoSize    = .F.
                .FontName    = "Comic Sans MS"
                .FontSize    = 8
                .BackStyle   = 0
                .ForeColor   = RGB(90, 90, 90)
                .ToolTipText = "Elimina Filtro de Produtos Ativos / Inativos"
                .Visible     = .T.
            ENDWITH

            WITH .Buttons(2)
                .Caption     = "Ativos"
                .Top         = 5
                .Left        = 59
                .Width       = 48
                .Height      = 15
                .AutoSize    = .F.
                .FontName    = "Comic Sans MS"
                .FontSize    = 8
                .BackStyle   = 0
                .ForeColor   = RGB(90, 90, 90)
                .ToolTipText = "Filtrar Produtos Ativos"
                .Visible     = .T.
            ENDWITH

            WITH .Buttons(3)
                .Caption     = "Inativos"
                .Top         = 5
                .Left        = 117
                .Width       = 57
                .Height      = 15
                .AutoSize    = .F.
                .FontName    = "Comic Sans MS"
                .FontSize    = 8
                .BackStyle   = 0
                .ForeColor   = RGB(90, 90, 90)
                .ToolTipText = "Filtrar Produtos Inativos"
                .Visible     = .T.
                .WordWrap        = .T.
            ENDWITH
        ENDWITH

        *======================================================================
        * Linha 6 - Cidade (legado: Say5 Top 245 / Get_Cidade Top 241)
        *======================================================================
        loc_oPg.AddObject("lbl_4c_Label5", "Label")
        WITH loc_oPg.lbl_4c_Label5
            .AutoSize  = .F.
            .Top       = 160
            .Left      = 99
            .Width     = 45
            .Height    = 15
            .Caption   = "Cidade : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c_Cidade", "TextBox")
        WITH loc_oPg.txt_4c_Cidade
            .Top       = 156
            .Left      = 147
            .Width     = 290
            .Height    = 25
            .Value     = ""
            *-- SigCdMun.descs e char(40)
            .MaxLength = 40
            .Format    = "K"
            .FontName  = "Courier New"
            .FontSize  = 9
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *======================================================================
        * Linha 7 - Estado / Pais
        *   legado: Say4 e Say9 Top 272 / Get_Estado, Get_DEstado e get_Dpais
        *           Top 268
        *======================================================================
        loc_oPg.AddObject("lbl_4c_Label4", "Label")
        WITH loc_oPg.lbl_4c_Label4
            .AutoSize  = .F.
            .Top       = 187
            .Left      = 99
            .Width     = 45
            .Height    = 15
            .Caption   = "Estado : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c_Estado", "TextBox")
        WITH loc_oPg.txt_4c_Estado
            .Top       = 183
            .Left      = 147
            .Width     = 24
            .Height    = 25
            .Value     = ""
            *-- SigCdUfs.estados e char(2)
            .MaxLength = 2
            .Format    = "K"
            .FontName  = "Courier New"
            .FontSize  = 9
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c_DEstado", "TextBox")
        WITH loc_oPg.txt_4c_DEstado
            .Top       = 183
            .Left      = 173
            .Width     = 290
            .Height    = 25
            .Value     = ""
            *-- SigCdUfs.descrs e char(40)
            .MaxLength = 40
            .Format    = "K"
            .FontName  = "Courier New"
            .FontSize  = 9
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("lbl_4c_Label9", "Label")
        WITH loc_oPg.lbl_4c_Label9
            .AutoSize  = .F.
            .Top       = 187
            .Left      = 483
            .Width     = 28
            .Height    = 15
            .Caption   = "Pa" + CHR(237) + "s :"
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c__Dpais", "TextBox")
        WITH loc_oPg.txt_4c__Dpais
            .Top       = 183
            .Left      = 521
            .Width     = 223
            .Height    = 25
            .Value     = ""
            .MaxLength = 30
            .Format    = "K"
            .FontName  = "Courier New"
            .FontSize  = 9
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *======================================================================
        * Linha 8 - Tabela de Preco
        *   legado: Say6 Top 300 / Get_Tabela e Get_DTabela Top 295
        *======================================================================
        loc_oPg.AddObject("lbl_4c_Label6", "Label")
        WITH loc_oPg.lbl_4c_Label6
            .AutoSize  = .F.
            .Top       = 215
            .Left      = 100
            .Width     = 44
            .Height    = 15
            .Caption   = "Tabela : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c_Tabela", "TextBox")
        WITH loc_oPg.txt_4c_Tabela
            .Top       = 210
            .Left      = 147
            .Width     = 80
            .Height    = 25
            .Value     = ""
            *-- SigOpTdz.codigos e char(10)
            .MaxLength = 10
            .Format    = "K"
            .FontName  = "Courier New"
            .FontSize  = 9
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c_DTabela", "TextBox")
        WITH loc_oPg.txt_4c_DTabela
            .Top       = 210
            .Left      = 229
            .Width     = 234
            .Height    = 25
            .Value     = ""
            *-- SigOpTdz.descrs e char(30)
            .MaxLength = 30
            .Format    = "K"
            .FontName  = "Courier New"
            .FontSize  = 9
            .BackColor = RGB(255, 255, 255)
            .ForeColor = RGB(0, 0, 0)
            .Visible   = .T.
        ENDWITH

        *======================================================================
        * Linha 9 - Situacao + tipo do filtro (Igual / Diferente)
        *   legado: Say7 Top 327 / Cmb_Situa e optSitua Top 322
        *   Cmb_Situa tem RowSource VAZIO no SCX: os itens sao carregados em
        *   runtime pelo Init legado (SigCdCst) - ver CarregarSituacoes().
        *======================================================================
        loc_oPg.AddObject("lbl_4c_Label7", "Label")
        WITH loc_oPg.lbl_4c_Label7
            .AutoSize  = .F.
            .Top       = 242
            .Left      = 91
            .Width     = 53
            .Height    = 15
            .Caption   = "Situa" + CHR(231) + CHR(227) + "o : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("cbo_4c_Cmb_Situa", "ComboBox")
        WITH loc_oPg.cbo_4c_Cmb_Situa
            .Top           = 237
            .Left          = 147
            .Width         = 194
            .Height        = 24
            .Style         = 2
            .FontName      = "Courier New"
            .FontSize      = 9
            .BackColor     = RGB(255, 255, 255)
            .ForeColor     = RGB(0, 0, 0)
            *-- RowSourceType = 1 transcrito do SCX (lista de valores
            *-- alimentada por AddItem em CarregarSituacoes)
            .RowSourceType = 1
            *-- Value NUMERICO = indice (legado: Cmb_Situa.ListItem(Value))
            .Value         = 1
            .Visible       = .T.
        ENDWITH

        *-- optSitua: Igual / Diferente (habilitado so quando ha situacao
        *   escolhida - ver AjustarSituacaoTipo)
        loc_oPg.AddObject("obj_4c_OptSitua", "OptionGroup")
        WITH loc_oPg.obj_4c_OptSitua
            .ButtonCount = 2
            .Top         = 237
            .Left        = 344
            .Width       = 127
            .Height      = 25
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .Value       = 1
            .Visible     = .T.

            WITH .Buttons(1)
                .Caption   = "Igual"
                .Top       = 4
                .Left      = 1
                .Width     = 47
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .FontBold  = .F.
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            WITH .Buttons(2)
                .Caption   = "Diferente"
                .Top       = 4
                .Left      = 51
                .Width     = 69
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .FontBold  = .F.
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH
        ENDWITH

        *======================================================================
        * Linha 10 - Segmento (legado: Say11 Top 352 / Get_Seg Top 348)
        *   Get_Seg e da classe fwget: Height = 23, Format = "K",
        *   Tahoma 8, Themes = .F., DisabledBackColor/DisabledForeColor
        *   (propriedades da classe do framework, nao do SCX).
        *   Say11 nao declara Width no SCX; usar 60 mantem o texto inteiro e
        *   o alinhamento a direita em 144 que os rotulos irmaos seguem.
        *======================================================================
        loc_oPg.AddObject("lbl_4c_Label11", "Label")
        WITH loc_oPg.lbl_4c_Label11
            .AutoSize  = .F.
            .Top       = 267
            .Left      = 84
            .Width     = 60
            .Height    = 15
            .Caption   = "Segmento : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("txt_4c_Seg", "TextBox")
        WITH loc_oPg.txt_4c_Seg
            .Top               = 263
            .Left              = 147
            .Width             = 100
            .Height            = 23
            .Value             = ""
            *-- SigCdSct.codigos e char(10)
            .MaxLength         = 10
            .Format            = "K"
            .FontName          = "Tahoma"
            .FontSize          = 8
            .BackColor         = RGB(255, 255, 255)
            .ForeColor         = RGB(0, 0, 0)
            .DisabledBackColor = RGB(192, 192, 192)
            .DisabledForeColor = RGB(0, 0, 0)
            .Themes            = .F.
            .Visible           = .T.
        ENDWITH

        *======================================================================
        * Linha 11 - Relacao Completa / Simplificada
        *   legado: Say1 Top 379 / optRelacao Top 376
        *======================================================================
        loc_oPg.AddObject("lbl_4c_Label1", "Label")
        WITH loc_oPg.lbl_4c_Label1
            .AutoSize  = .F.
            .Top       = 294
            .Left      = 94
            .Width     = 50
            .Height    = 15
            .Caption   = "Rela" + CHR(231) + CHR(227) + "o : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("obj_4c_OptRelacao", "OptionGroup")
        WITH loc_oPg.obj_4c_OptRelacao
            .ButtonCount = 2
            .Top         = 291
            .Left        = 145
            .Width       = 194
            .Height      = 25
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            .Value       = 1
            .Visible     = .T.

            WITH .Buttons(1)
                .Caption   = "Completa"
                .Top       = 4
                .Left      = 1
                .Width     = 63
                .Height    = 15
                .AutoSize  = .F.
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .FontBold  = .F.
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            WITH .Buttons(2)
                .Caption   = "Simplificada"
                .Top       = 4
                .Left      = 86
                .Width     = 88
                .Height    = 17
                .AutoSize  = .F.
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .FontBold  = .F.
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH
        ENDWITH

        *======================================================================
        * Linha 12 - Imprime Saldo (Sim / Nao)
        *   legado: Say8 Top 402 / Op_Saldo Top 398, Value = 2 ("Nao")
        *   O Op_Saldo do SCX sobrepoe 3px o optRelacao (376+25 = 401 > 398):
        *   sobreposicao HERDADA do legado, transcrita como esta - os radios
        *   internos ficam em Top 5, logo os textos nao colidem.
        *======================================================================
        loc_oPg.AddObject("lbl_4c_Label8", "Label")
        WITH loc_oPg.lbl_4c_Label8
            .AutoSize  = .F.
            .Top       = 317
            .Left      = 65
            .Width     = 79
            .Height    = 15
            .Caption   = "Imprime Saldo : "
            .Alignment = 0
            .FontName  = "Tahoma"
            .FontSize  = 8
            .FontBold  = .F.
            .BackStyle = 0
            .ForeColor = RGB(90, 90, 90)
            .Visible   = .T.
        ENDWITH

        loc_oPg.AddObject("obj_4c_Op_Saldo", "OptionGroup")
        WITH loc_oPg.obj_4c_Op_Saldo
            .ButtonCount = 2
            .Top         = 313
            .Left        = 142
            .Width       = 143
            .Height      = 27
            .AutoSize    = .F.
            .BackStyle   = 0
            .BorderStyle = 0
            *-- Default do SCX: 2 = "Nao"
            .Value       = 2
            .Visible     = .T.

            WITH .Buttons(1)
                .Caption   = "Sim"
                .Top       = 5
                .Left      = 5
                .Width     = 34
                .Height    = 15
                .AutoSize  = .F.
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .FontBold  = .F.
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            WITH .Buttons(2)
                .Caption   = "N" + CHR(227) + "o"
                .Top       = 5
                .Left      = 89
                .Width     = 37
                .Height    = 15
                .AutoSize  = .F.
                .FontName  = "Comic Sans MS"
                .FontSize  = 8
                .FontBold  = .F.
                .BackStyle = 0
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH
        ENDWITH

        *-- InteractiveChange do legado: Igual/Diferente so com situacao
        *-- escolhida (ja implementado em AjustarSituacaoTipo - CarregarSituacoes
        *-- chama uma vez na carga inicial; o BINDEVENT cobre toda troca do
        *-- usuario depois disso)
        BINDEVENT(loc_oPg.cbo_4c_Cmb_Situa, "InteractiveChange", THIS, "AjustarSituacaoTipo")

        *-- optRelacao.InteractiveChange: Op_Saldo.When legado
        *-- (Return(ThisForm.optRelacao.Value = 1)) - Sim/Nao so faz sentido
        *-- com Relacao = Completa
        BINDEVENT(loc_oPg.obj_4c_OptRelacao, "InteractiveChange", THIS, "AjustarSaldoPorRelacao")

        *======================================================================
        * BINDEVENTs de lookup (KeyPress) - F4(115) abre o picker direto,
        * Enter(13)/Tab(9) valida o valor digitado. Metodos PUBLIC (regra #3).
        *======================================================================
        BINDEVENT(loc_oPg.txt_4c__cd_estoque, "KeyPress", THIS, "ValidarCdEstoque")
        BINDEVENT(loc_oPg.txt_4c__ds_estoque, "KeyPress", THIS, "ValidarDsEstoque")

        BINDEVENT(loc_oPg.txt_4c_Tabela, "KeyPress", THIS, "ValidarTabela")

        BINDEVENT(loc_oPg.txt_4c_Cidade, "KeyPress", THIS, "ValidarCidade")

        BINDEVENT(loc_oPg.txt_4c_Estado, "KeyPress", THIS, "ValidarEstado")

        BINDEVENT(loc_oPg.txt_4c__Cd_GrEstoque, "KeyPress", THIS, "ValidarCdGrupo")
        BINDEVENT(loc_oPg.txt_4c__Ds_GrEstoque, "KeyPress", THIS, "ValidarDsGrupo")

        BINDEVENT(loc_oPg.txt_4c__empresa, "KeyPress", THIS, "ValidarEmpresa")
        BINDEVENT(loc_oPg.txt_4c__empresa_desc, "KeyPress", THIS, "ValidarDEmpresa")

        BINDEVENT(loc_oPg.txt_4c_Seg, "KeyPress", THIS, "ValidarSeg")

        *-- Carga da lista de Situacoes (SigCdCst), igual ao Init legado
        THIS.CarregarSituacoes()
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarSituacoes - Popula cbo_4c_Cmb_Situa a partir de SigCdCst
    *   Reproduz o Init legado:
    *     ThisForm.Cmb_Situa.AddItem('      Todas Situacoes')
    *     Select codigos,descrs From SigCdCst Order By codigos
    *     Scan / AddItem(codigos + ' - ' + descrs) / EndScan
    *   O PADDING de codigos (char(3)) FAZ PARTE do item: o processamento
    *   legado le a situacao com Subs(ListItem(Value),1,3), entao os 3
    *   primeiros caracteres tem de ser exatamente o codigo - NUNCA ALLTRIM.
    *   PUBLIC: chamado por ConfigurarPaginaLista e reutilizavel em recarga.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarSituacoes()
        LOCAL loc_nResultado, loc_lConsultar, loc_oCbo, loc_oErro
        loc_lConsultar = .T.
        TRY
            loc_oCbo = THIS.pgf_4c_Paginas.Page1.cbo_4c_Cmb_Situa
            loc_oCbo.Clear()

            *-- 1o item do legado: 6 espacos a esquerda (codigo vazio = todas)
            loc_oCbo.AddItem(SPACE(6) + "Todas Situa" + CHR(231) + CHR(245) + "es")

            *-- Sem conexao (validacao de UI / teste headless) a lista fica so
            *-- com o item "Todas Situacoes"
            IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
                loc_lConsultar = .F.
            ENDIF
            IF TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
                loc_lConsultar = .F.
            ENDIF
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                loc_lConsultar = .F.
            ENDIF

            IF loc_lConsultar
                IF USED("cursor_4c_Situacoes")
                    IF CURSORGETPROP("Buffering", "cursor_4c_Situacoes") > 1
                        TABLEREVERT(.T., "cursor_4c_Situacoes")
                    ENDIF
                    USE IN cursor_4c_Situacoes
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, ;
                    "SELECT codigos, descrs FROM SigCdCst ORDER BY codigos", ;
                    "cursor_4c_Situacoes")

                IF loc_nResultado < 0
                    MsgErro("Erro ao carregar as situa" + CHR(231) + CHR(245) + ;
                        "es do cliente." + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ELSE
                    SELECT cursor_4c_Situacoes
                    GO TOP
                    SCAN
                        loc_oCbo.AddItem(cursor_4c_Situacoes.codigos + " - " + ;
                            cursor_4c_Situacoes.descrs)
                    ENDSCAN
                    USE IN cursor_4c_Situacoes
                ENDIF
            ENDIF

            *-- Default do SCX (Value = 1 = "Todas Situacoes"), reafirmado
            *-- depois da carga porque os itens so existem agora
            IF loc_oCbo.ListCount > 0
                loc_oCbo.Value = 1
            ENDIF

            *-- Igual ao Init legado: Igual/Diferente so com situacao escolhida
            THIS.AjustarSituacaoTipo()
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Situa" + ;
                CHR(231) + CHR(245) + "es")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarSituacaoTipo - Habilita/desabilita Igual e Diferente (optSitua)
    *   Legado (Init e Cmb_Situa.InteractiveChange):
    *     optSitua.OptionN.Enabled = IIf(IsEmpty(Subs(ListItem(Value),1,3)),.F.,.T.)
    *   Ou seja: so faz sentido comparar quando ha um codigo de situacao
    *   escolhido - o item "Todas Situacoes" tem os 3 primeiros chars em branco.
    *   OptionGroup nao tem Enabled por botao no grupo: e em cada Buttons(N).
    *--------------------------------------------------------------------------
    PROCEDURE AjustarSituacaoTipo()
        LOCAL loc_oCbo, loc_oOpt, loc_cItem, loc_lHabilitar, loc_oErro
        TRY
            loc_oCbo = THIS.pgf_4c_Paginas.Page1.cbo_4c_Cmb_Situa
            loc_oOpt = THIS.pgf_4c_Paginas.Page1.obj_4c_OptSitua

            loc_cItem = ""
            IF VARTYPE(loc_oCbo.Value) = "N" AND ;
               BETWEEN(loc_oCbo.Value, 1, loc_oCbo.ListCount)
                loc_cItem = loc_oCbo.ListItem(loc_oCbo.Value)
            ENDIF

            loc_lHabilitar = !EMPTY(SUBSTR(loc_cItem, 1, 3))
            loc_oOpt.Buttons(1).Enabled = loc_lHabilitar
            loc_oOpt.Buttons(2).Enabled = loc_lHabilitar
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarSaldoPorRelacao - Habilita/desabilita Sim e Diferente (Op_Saldo)
    *   Legado (Op_Saldo.When): Return(ThisForm.optRelacao.Value = 1)
    *   Imprime Saldo so faz sentido com Relacao = Completa (Value = 1).
    *--------------------------------------------------------------------------
    PROCEDURE AjustarSaldoPorRelacao()
        LOCAL loc_oOpt, loc_lHabilitar, loc_oErro
        TRY
            loc_oOpt = THIS.pgf_4c_Paginas.Page1.obj_4c_OptRelacao
            loc_lHabilitar = (loc_oOpt.Value = 1)
            THIS.pgf_4c_Paginas.Page1.obj_4c_Op_Saldo.Buttons(1).Enabled = loc_lHabilitar
            THIS.pgf_4c_Paginas.Page1.obj_4c_Op_Saldo.Buttons(2).Enabled = loc_lHabilitar
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY
    ENDPROC

    *==========================================================================
    * LOOKUPS DE CAMPOS DE FILTRO (PUBLIC - contrato BINDEVENT)
    *   Cada handler testa a tecla (F4=115 abre o picker direto; Enter=13 /
    *   Tab=9 validam o valor digitado) antes de abrir qualquer dialogo -
    *   regra #47: lookup em KeyPress sem testar a tecla abre a CADA tecla.
    *==========================================================================

    *--------------------------------------------------------------------------
    * VALIDARCDESTOQUE - KeyPress em txt_4c__cd_estoque (Representante)
    *   Legado: Valid faz fAcessoContas(Usuar,Grupo,'C',...); aqui, por norma
    *   do projeto (feedback_facessocontas_lookup_ux), o lookup e manual -
    *   SQL exato em SigCdCli.IClis; hit preenche ds_estoque, miss abre picker.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdEstoque(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro

        IF par_nKeyCode = 115
            THIS.AbrirBuscaEstoque()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_oPg  = THIS.pgf_4c_Paginas.Page1
        loc_cVal = ALLTRIM(loc_oPg.txt_4c__cd_estoque.Value)
        IF EMPTY(loc_cVal)
            loc_oPg.txt_4c__ds_estoque.Value = ""
            loc_oPg.txt_4c__ds_estoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 IClis, RClis FROM SigCdCli WHERE IClis = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_EstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_EstoqueVal") AND !EOF("cursor_4c_EstoqueVal")
                SELECT cursor_4c_EstoqueVal
                loc_oPg.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_EstoqueVal.IClis)
                loc_oPg.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_EstoqueVal.RClis)
            ELSE
                THIS.AbrirBuscaEstoque()
            ENDIF
            IF USED("cursor_4c_EstoqueVal")
                USE IN cursor_4c_EstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPg.txt_4c__cd_estoque.Refresh
        loc_oPg.txt_4c__ds_estoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ABRIRBUSCAESTOQUE - picker por IClis/RClis em SigCdCli (Representante)
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaEstoque()
        LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
              loc_lProsseguir, loc_oErro

        loc_oPg     = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = ALLTRIM(loc_oPg.txt_4c__cd_estoque.Value)
        IF EMPTY(loc_cValor)
            loc_cValor = ALLTRIM(loc_oPg.txt_4c__ds_estoque.Value)
        ENDIF
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Representante"

        IF USED("cursor_4c_BuscaEstoque")
            USE IN cursor_4c_BuscaEstoque
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT IClis, RClis FROM SigCdCli ORDER BY IClis"
            ELSE
                loc_cSQL = "SELECT IClis, RClis FROM SigCdCli " + ;
                           "WHERE IClis LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(RClis) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY IClis"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEstoque")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaEstoque")
                    USE IN cursor_4c_BuscaEstoque
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT IClis, RClis FROM SigCdCli ORDER BY IClis", ;
                    "cursor_4c_BuscaEstoque")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEstoque"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("IClis", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("RClis", "", "Nome")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEstoque")
                        SELECT cursor_4c_BuscaEstoque
                        loc_oPg.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.IClis)
                        loc_oPg.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.RClis)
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
        loc_oPg.txt_4c__cd_estoque.Refresh
        loc_oPg.txt_4c__ds_estoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * VALIDARDSESTOQUE - KeyPress em txt_4c__ds_estoque (Nome do Representante)
    *   Ativo apenas quando txt_4c__cd_estoque esta vazio (legado: get_ds_estoque
    *   When = IsEmpty(get_cd_estoque.Value)).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsEstoque(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro

        IF par_nKeyCode = 115
            THIS.AbrirBuscaEstoque()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_oPg = THIS.pgf_4c_Paginas.Page1
        IF !EMPTY(ALLTRIM(loc_oPg.txt_4c__cd_estoque.Value))
            RETURN
        ENDIF

        loc_cVal = ALLTRIM(loc_oPg.txt_4c__ds_estoque.Value)
        IF EMPTY(loc_cVal)
            loc_oPg.txt_4c__cd_estoque.Value = ""
            loc_oPg.txt_4c__cd_estoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 IClis, RClis FROM SigCdCli WHERE RTRIM(RClis) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_EstoqueVal")
            IF loc_nResult > 0 AND USED("cursor_4c_EstoqueVal") AND !EOF("cursor_4c_EstoqueVal")
                SELECT cursor_4c_EstoqueVal
                loc_oPg.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_EstoqueVal.IClis)
                loc_oPg.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_EstoqueVal.RClis)
            ELSE
                THIS.AbrirBuscaEstoque()
            ENDIF
            IF USED("cursor_4c_EstoqueVal")
                USE IN cursor_4c_EstoqueVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPg.txt_4c__cd_estoque.Refresh
        loc_oPg.txt_4c__ds_estoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * VALIDARTABELA - KeyPress em txt_4c_Tabela (SigOpTdz.codigos)
    *   Legado: Get_Tabela.Valid -> fwBuscaExt(..,'SigOpTdz','CrTabd','codigos',
    *   This.Value,'Tabela',.T.). Hit exato preenche DTabela; miss abre picker.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarTabela(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro

        IF par_nKeyCode = 115
            THIS.AbrirBuscaTabela()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_oPg  = THIS.pgf_4c_Paginas.Page1
        loc_cVal = ALLTRIM(loc_oPg.txt_4c_Tabela.Value)
        IF EMPTY(loc_cVal)
            loc_oPg.txt_4c_DTabela.Value = ""
            loc_oPg.txt_4c_DTabela.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 codigos, descrs FROM SigOpTdz WHERE codigos = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_TabelaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_TabelaVal") AND !EOF("cursor_4c_TabelaVal")
                SELECT cursor_4c_TabelaVal
                loc_oPg.txt_4c_Tabela.Value  = ALLTRIM(cursor_4c_TabelaVal.codigos)
                loc_oPg.txt_4c_DTabela.Value = ALLTRIM(cursor_4c_TabelaVal.descrs)
            ELSE
                THIS.AbrirBuscaTabela()
            ENDIF
            IF USED("cursor_4c_TabelaVal")
                USE IN cursor_4c_TabelaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPg.txt_4c_Tabela.Refresh
        loc_oPg.txt_4c_DTabela.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ABRIRBUSCATABELA - picker por codigos/descrs em SigOpTdz
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaTabela()
        LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
              loc_lProsseguir, loc_oErro

        loc_oPg     = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Tabela.Value)
        loc_cTitulo = "Tabela"

        IF USED("cursor_4c_BuscaTabela")
            USE IN cursor_4c_BuscaTabela
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT codigos, descrs FROM SigOpTdz ORDER BY codigos"
            ELSE
                loc_cSQL = "SELECT codigos, descrs FROM SigOpTdz " + ;
                           "WHERE codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY codigos"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaTabela")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaTabela") OR RECCOUNT("cursor_4c_BuscaTabela") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaTabela")
                    USE IN cursor_4c_BuscaTabela
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT codigos, descrs FROM SigOpTdz ORDER BY codigos", ;
                    "cursor_4c_BuscaTabela")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaTabela") OR RECCOUNT("cursor_4c_BuscaTabela") = 0
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaTabela"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaTabela")
                        SELECT cursor_4c_BuscaTabela
                        loc_oPg.txt_4c_Tabela.Value  = ALLTRIM(cursor_4c_BuscaTabela.codigos)
                        loc_oPg.txt_4c_DTabela.Value = ALLTRIM(cursor_4c_BuscaTabela.descrs)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaTabela")
            USE IN cursor_4c_BuscaTabela
        ENDIF
        loc_oPg.txt_4c_Tabela.Refresh
        loc_oPg.txt_4c_DTabela.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * VALIDARCIDADE - KeyPress em txt_4c_Cidade (SigCdMun.descs)
    *   Legado: Get_Cidade.Valid -> fwBuscaExt filtrado por "Descs Like 'val%'"
    *   e o campo guarda a DESCRICAO (nao o codigo) apos a escolha.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCidade(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPg

        IF par_nKeyCode != 13 AND par_nKeyCode != 9 AND par_nKeyCode != 115
            RETURN
        ENDIF

        loc_oPg = THIS.pgf_4c_Paginas.Page1
        IF EMPTY(ALLTRIM(loc_oPg.txt_4c_Cidade.Value))
            RETURN
        ENDIF

        THIS.AbrirBuscaCidade()
    ENDPROC

    *--------------------------------------------------------------------------
    * ABRIRBUSCACIDADE - picker por descs em SigCdMun (campo guarda a descricao)
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaCidade()
        LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
              loc_lProsseguir, loc_oErro

        loc_oPg     = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Cidade.Value)
        loc_cTitulo = "Munic" + CHR(237) + "pio"

        IF USED("cursor_4c_BuscaCidade")
            USE IN cursor_4c_BuscaCidade
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT codigos, descs FROM SigCdMun ORDER BY descs"
            ELSE
                loc_cSQL = "SELECT codigos, descs FROM SigCdMun " + ;
                           "WHERE RTRIM(descs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY descs"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCidade")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaCidade") OR RECCOUNT("cursor_4c_BuscaCidade") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaCidade")
                    USE IN cursor_4c_BuscaCidade
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT codigos, descs FROM SigCdMun ORDER BY descs", ;
                    "cursor_4c_BuscaCidade")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaCidade") OR RECCOUNT("cursor_4c_BuscaCidade") = 0
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaCidade"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCidade")
                        SELECT cursor_4c_BuscaCidade
                        loc_oPg.txt_4c_Cidade.Value = ALLTRIM(cursor_4c_BuscaCidade.descs)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaCidade")
            USE IN cursor_4c_BuscaCidade
        ENDIF
        loc_oPg.txt_4c_Cidade.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * VALIDARESTADO - KeyPress em txt_4c_Estado (SigCdUfs.estados)
    *   Legado: Get_Estado.Valid -> fwBuscaExt(..,'SigCdUfs','CrUFs','estados',
    *   This.Value,'Estados',.T.). Hit exato preenche DEstado; miss abre picker.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarEstado(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro

        IF par_nKeyCode = 115
            THIS.AbrirBuscaEstado()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_oPg  = THIS.pgf_4c_Paginas.Page1
        loc_cVal = ALLTRIM(loc_oPg.txt_4c_Estado.Value)
        IF EMPTY(loc_cVal)
            loc_oPg.txt_4c_DEstado.Value = ""
            loc_oPg.txt_4c_DEstado.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 estados, descrs FROM SigCdUfs WHERE estados = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_EstadoVal")
            IF loc_nResult > 0 AND USED("cursor_4c_EstadoVal") AND !EOF("cursor_4c_EstadoVal")
                SELECT cursor_4c_EstadoVal
                loc_oPg.txt_4c_Estado.Value  = ALLTRIM(cursor_4c_EstadoVal.estados)
                loc_oPg.txt_4c_DEstado.Value = ALLTRIM(cursor_4c_EstadoVal.descrs)
            ELSE
                THIS.AbrirBuscaEstado()
            ENDIF
            IF USED("cursor_4c_EstadoVal")
                USE IN cursor_4c_EstadoVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPg.txt_4c_Estado.Refresh
        loc_oPg.txt_4c_DEstado.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ABRIRBUSCAESTADO - picker por estados/descrs em SigCdUfs
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaEstado()
        LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
              loc_lProsseguir, loc_oErro

        loc_oPg     = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Estado.Value)
        loc_cTitulo = "Estados"

        IF USED("cursor_4c_BuscaEstado")
            USE IN cursor_4c_BuscaEstado
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT estados, descrs FROM SigCdUfs ORDER BY estados"
            ELSE
                loc_cSQL = "SELECT estados, descrs FROM SigCdUfs " + ;
                           "WHERE estados LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY estados"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEstado")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEstado") OR RECCOUNT("cursor_4c_BuscaEstado") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaEstado")
                    USE IN cursor_4c_BuscaEstado
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT estados, descrs FROM SigCdUfs ORDER BY estados", ;
                    "cursor_4c_BuscaEstado")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEstado") OR RECCOUNT("cursor_4c_BuscaEstado") = 0
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEstado"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("estados", "", "UF")
                    loc_oBusca.mAddColuna("descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEstado")
                        SELECT cursor_4c_BuscaEstado
                        loc_oPg.txt_4c_Estado.Value  = ALLTRIM(cursor_4c_BuscaEstado.estados)
                        loc_oPg.txt_4c_DEstado.Value = ALLTRIM(cursor_4c_BuscaEstado.descrs)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaEstado")
            USE IN cursor_4c_BuscaEstado
        ENDIF
        loc_oPg.txt_4c_Estado.Refresh
        loc_oPg.txt_4c_DEstado.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * VALIDARCDGRUPO - KeyPress em txt_4c__Cd_GrEstoque (Grupo de Contas)
    *   Legado: get_Cd_GrEstoque.Valid -> fAcessoContab(Usuar,'C',...); aqui,
    *   por norma do projeto, o lookup e manual em SigCdGcr (Codigos/Descrs).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarCdGrupo(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro

        IF par_nKeyCode = 115
            THIS.AbrirBuscaGrupo()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_oPg  = THIS.pgf_4c_Paginas.Page1
        loc_cVal = ALLTRIM(loc_oPg.txt_4c__Cd_GrEstoque.Value)
        IF EMPTY(loc_cVal)
            loc_oPg.txt_4c__Ds_GrEstoque.Value = ""
            loc_oPg.txt_4c__Ds_GrEstoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Codigos, Descrs FROM SigCdGcr WHERE Codigos = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_GrupoVal")
            IF loc_nResult > 0 AND USED("cursor_4c_GrupoVal") AND !EOF("cursor_4c_GrupoVal")
                SELECT cursor_4c_GrupoVal
                loc_oPg.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_GrupoVal.Codigos)
                loc_oPg.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_GrupoVal.Descrs)
            ELSE
                THIS.AbrirBuscaGrupo()
            ENDIF
            IF USED("cursor_4c_GrupoVal")
                USE IN cursor_4c_GrupoVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPg.txt_4c__Cd_GrEstoque.Refresh
        loc_oPg.txt_4c__Ds_GrEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ABRIRBUSCAGRUPO - picker por Codigos/Descrs em SigCdGcr
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaGrupo()
        LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
              loc_lProsseguir, loc_oErro

        loc_oPg     = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = ALLTRIM(loc_oPg.txt_4c__Cd_GrEstoque.Value)
        IF EMPTY(loc_cValor)
            loc_cValor = ALLTRIM(loc_oPg.txt_4c__Ds_GrEstoque.Value)
        ENDIF
        loc_cTitulo = "Grupo de Contas"

        IF USED("cursor_4c_BuscaGrupo")
            USE IN cursor_4c_BuscaGrupo
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT Codigos, Descrs FROM SigCdGcr ORDER BY Codigos"
            ELSE
                loc_cSQL = "SELECT Codigos, Descrs FROM SigCdGcr " + ;
                           "WHERE Codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(Descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY Codigos"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGrupo")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaGrupo") OR RECCOUNT("cursor_4c_BuscaGrupo") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaGrupo")
                    USE IN cursor_4c_BuscaGrupo
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT Codigos, Descrs FROM SigCdGcr ORDER BY Codigos", ;
                    "cursor_4c_BuscaGrupo")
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
                    loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrupo")
                        SELECT cursor_4c_BuscaGrupo
                        loc_oPg.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrupo.Codigos)
                        loc_oPg.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrupo.Descrs)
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
        loc_oPg.txt_4c__Cd_GrEstoque.Refresh
        loc_oPg.txt_4c__Ds_GrEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * VALIDARDSGRUPO - KeyPress em txt_4c__Ds_GrEstoque
    *   Ativo apenas quando txt_4c__Cd_GrEstoque esta vazio (legado:
    *   get_Ds_GrEstoque.When = Empty(get_cd_grestoque.Value)).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDsGrupo(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro

        IF par_nKeyCode = 115
            THIS.AbrirBuscaGrupo()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_oPg = THIS.pgf_4c_Paginas.Page1
        IF !EMPTY(ALLTRIM(loc_oPg.txt_4c__Cd_GrEstoque.Value))
            RETURN
        ENDIF

        loc_cVal = ALLTRIM(loc_oPg.txt_4c__Ds_GrEstoque.Value)
        IF EMPTY(loc_cVal)
            loc_oPg.txt_4c__Cd_GrEstoque.Value = ""
            loc_oPg.txt_4c__Cd_GrEstoque.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Codigos, Descrs FROM SigCdGcr WHERE RTRIM(Descrs) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_GrupoVal")
            IF loc_nResult > 0 AND USED("cursor_4c_GrupoVal") AND !EOF("cursor_4c_GrupoVal")
                SELECT cursor_4c_GrupoVal
                loc_oPg.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_GrupoVal.Codigos)
                loc_oPg.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_GrupoVal.Descrs)
            ELSE
                THIS.AbrirBuscaGrupo()
            ENDIF
            IF USED("cursor_4c_GrupoVal")
                USE IN cursor_4c_GrupoVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPg.txt_4c__Cd_GrEstoque.Refresh
        loc_oPg.txt_4c__Ds_GrEstoque.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * VALIDAREMPRESA - KeyPress em txt_4c__empresa (SigCdEmp.Cemps)
    *   Legado: get_empresa.Valid -> fAcessoEmpresa(Usuar,'C',...), funcao
    *   AUSENTE no acervo (regra #facessoempresa_nao_portada) - lookup manual
    *   em SigCdEmp (Cemps/Razas), seguindo o padrao canonico AbrirBuscaEmp.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarEmpresa(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro

        IF par_nKeyCode = 115
            THIS.AbrirBuscaEmpresa()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_oPg  = THIS.pgf_4c_Paginas.Page1
        loc_cVal = ALLTRIM(loc_oPg.txt_4c__empresa.Value)
        IF EMPTY(loc_cVal)
            loc_oPg.txt_4c__empresa_desc.Value = ""
            loc_oPg.txt_4c__empresa_desc.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_EmpresaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
                SELECT cursor_4c_EmpresaVal
                loc_oPg.txt_4c__empresa.Value      = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
                loc_oPg.txt_4c__empresa_desc.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
            ELSE
                THIS.AbrirBuscaEmpresa()
            ENDIF
            IF USED("cursor_4c_EmpresaVal")
                USE IN cursor_4c_EmpresaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPg.txt_4c__empresa.Refresh
        loc_oPg.txt_4c__empresa_desc.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ABRIRBUSCAEMPRESA - picker por Cemps/Razas em SigCdEmp
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaEmpresa()
        LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
              loc_lProsseguir, loc_oErro

        loc_oPg     = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = ALLTRIM(loc_oPg.txt_4c__empresa.Value)
        IF EMPTY(loc_cValor)
            loc_cValor = ALLTRIM(loc_oPg.txt_4c__empresa_desc.Value)
        ENDIF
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
                    "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps", ;
                    "cursor_4c_BuscaEmpresa")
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
                        loc_oPg.txt_4c__empresa.Value      = ALLTRIM(cursor_4c_BuscaEmpresa.Cemps)
                        loc_oPg.txt_4c__empresa_desc.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Razas)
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
        loc_oPg.txt_4c__empresa.Refresh
        loc_oPg.txt_4c__empresa_desc.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * VALIDARDEMPRESA - KeyPress em txt_4c__empresa_desc
    *   Ativo apenas quando txt_4c__empresa esta vazio (legado:
    *   get_empresa_desc.When = Empty(get_empresa.Value)).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDEmpresa(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro

        IF par_nKeyCode = 115
            THIS.AbrirBuscaEmpresa()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_oPg = THIS.pgf_4c_Paginas.Page1
        IF !EMPTY(ALLTRIM(loc_oPg.txt_4c__empresa.Value))
            RETURN
        ENDIF

        loc_cVal = ALLTRIM(loc_oPg.txt_4c__empresa_desc.Value)
        IF EMPTY(loc_cVal)
            loc_oPg.txt_4c__empresa.Value = ""
            loc_oPg.txt_4c__empresa.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE RTRIM(Razas) = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_EmpresaVal")
            IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
                SELECT cursor_4c_EmpresaVal
                loc_oPg.txt_4c__empresa.Value      = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
                loc_oPg.txt_4c__empresa_desc.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
            ELSE
                THIS.AbrirBuscaEmpresa()
            ENDIF
            IF USED("cursor_4c_EmpresaVal")
                USE IN cursor_4c_EmpresaVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPg.txt_4c__empresa.Refresh
        loc_oPg.txt_4c__empresa_desc.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * VALIDARSEG - KeyPress em txt_4c_Seg (SigCdSct.codigos)
    *   Legado: Get_Seg.Valid -> fwBuscaExt(..,'SigCdSct','crListaRemota',
    *   'Codigos',...). O campo guarda sempre o CODIGO (nao a descricao).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarSeg(par_nKeyCode, par_nShiftAltCtrl)
        LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro

        IF par_nKeyCode = 115
            THIS.AbrirBuscaSeg()
            RETURN
        ENDIF

        IF par_nKeyCode != 13 AND par_nKeyCode != 9
            RETURN
        ENDIF

        loc_oPg  = THIS.pgf_4c_Paginas.Page1
        loc_cVal = ALLTRIM(loc_oPg.txt_4c_Seg.Value)
        IF EMPTY(loc_cVal)
            loc_oPg.txt_4c_Seg.Value = ""
            loc_oPg.txt_4c_Seg.Refresh
            RETURN
        ENDIF

        TRY
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT TOP 1 codigos FROM SigCdSct WHERE codigos = " + EscaparSQL(loc_cVal), ;
                "cursor_4c_SegVal")
            IF loc_nResult > 0 AND USED("cursor_4c_SegVal") AND !EOF("cursor_4c_SegVal")
                SELECT cursor_4c_SegVal
                loc_oPg.txt_4c_Seg.Value = ALLTRIM(cursor_4c_SegVal.codigos)
            ELSE
                THIS.AbrirBuscaSeg()
            ENDIF
            IF USED("cursor_4c_SegVal")
                USE IN cursor_4c_SegVal
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY
        loc_oPg.txt_4c_Seg.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * ABRIRBUSCASEG - picker por codigos/descs em SigCdSct (campo guarda so o
    * codigo, mas o picker exibe a descricao para o usuario escolher)
    *--------------------------------------------------------------------------
    PROCEDURE AbrirBuscaSeg()
        LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
              loc_lProsseguir, loc_oErro

        loc_oPg     = THIS.pgf_4c_Paginas.Page1
        loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Seg.Value)
        loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o"

        IF USED("cursor_4c_BuscaSeg")
            USE IN cursor_4c_BuscaSeg
        ENDIF

        loc_lProsseguir = .T.
        TRY
            IF EMPTY(loc_cValor)
                loc_cSQL = "SELECT codigos, descs FROM SigCdSct ORDER BY codigos"
            ELSE
                loc_cSQL = "SELECT codigos, descs FROM SigCdSct " + ;
                           "WHERE codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " OR RTRIM(descs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           " ORDER BY codigos"
            ENDIF
            loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSeg")

            IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaSeg") OR RECCOUNT("cursor_4c_BuscaSeg") = 0) ;
                    AND !EMPTY(loc_cValor)
                IF USED("cursor_4c_BuscaSeg")
                    USE IN cursor_4c_BuscaSeg
                ENDIF
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT codigos, descs FROM SigCdSct ORDER BY codigos", ;
                    "cursor_4c_BuscaSeg")
            ENDIF

            IF loc_nResult < 1 OR !USED("cursor_4c_BuscaSeg") OR RECCOUNT("cursor_4c_BuscaSeg") = 0
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSeg"
                    loc_oBusca.this_cTitulo        = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
                    loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
                    loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                    IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSeg")
                        SELECT cursor_4c_BuscaSeg
                        loc_oPg.txt_4c_Seg.Value = ALLTRIM(cursor_4c_BuscaSeg.codigos)
                    ENDIF
                    loc_oBusca.Release()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        IF USED("cursor_4c_BuscaSeg")
            USE IN cursor_4c_BuscaSeg
        ENDIF
        loc_oPg.txt_4c_Seg.Refresh
    ENDPROC

    *--------------------------------------------------------------------------
    * AlternarPagina - Ativa a pagina do PageFrame
    *   Form REPORT: pgf_4c_Paginas tem UMA pagina (Filtros), entao qualquer
    *   indice fora de 1..PageCount volta para 1. PUBLIC porque o harness de
    *   teste automatizado chama THIS.oForm.AlternarPagina() de fora da classe.
    *--------------------------------------------------------------------------
    PROCEDURE AlternarPagina(par_nPagina)
        LOCAL loc_nPagina
        IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
            loc_nPagina = IIF(VARTYPE(par_nPagina) = "N", par_nPagina, 1)
            IF !BETWEEN(loc_nPagina, 1, THIS.pgf_4c_Paginas.PageCount)
                loc_nPagina = 1
            ENDIF
            THIS.pgf_4c_Paginas.Visible    = .T.
            THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
        ENDIF
    ENDPROC


    *==========================================================================
    * HANDLERS DOS BOTOES DO RELATORIO (PUBLIC - contrato BINDEVENT)
    *   Os quatro BINDEVENT sao feitos em InicializarForm (Fase 3). Em VFP9 o
    *   BINDEVENT VALIDA o delegate na hora do bind: sem estes metodos o Init
    *   estoura "Property BtnVisualizarClick is not found" e a tela NAO ABRE.
    *==========================================================================

    *--------------------------------------------------------------------------
    * FormParaRelatorio - Transfere os filtros da Page1 para o BO
    *   Espelha as leituras da PROCEDURE processamento do legado:
    *     Get_Cd_Estoque / Cmb_Ordem1 / Cmb_Ordem2 / Get_Cidade / Get_Estado /
    *     Get_Tabela / optRelacao / Cmb_Situa / optSitua / Op_Saldo /
    *     get_Empresa / get_Cd_GrEstoque / Get_Seg / get_Dpais / optStatus
    *   ComboBox e OptionGroup entregam o INDICE 1-based (Value numerico), que
    *   e exatamente o que o BO espera (this_nOrdem1, this_nSituacao, ...).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaRelatorio()
        LOCAL loc_oPg
        loc_oPg = THIS.pgf_4c_Paginas.Page1
        WITH THIS.this_oRelatorio
            .this_cRepresentante  = ALLTRIM(loc_oPg.txt_4c__cd_estoque.Value)
            .this_cDRepresentante = ALLTRIM(loc_oPg.txt_4c__ds_estoque.Value)
            .this_nOrdem1         = loc_oPg.cbo_4c_Cmb_Ordem1.Value
            .this_nOrdem2         = loc_oPg.cbo_4c_Cmb_Ordem2.Value
            .this_cCidade         = ALLTRIM(loc_oPg.txt_4c_Cidade.Value)
            .this_cEstado         = ALLTRIM(loc_oPg.txt_4c_Estado.Value)
            .this_cDEstado        = ALLTRIM(loc_oPg.txt_4c_DEstado.Value)
            .this_cPais           = ALLTRIM(loc_oPg.txt_4c__Dpais.Value)
            .this_cTabelaPreco    = ALLTRIM(loc_oPg.txt_4c_Tabela.Value)
            .this_cDTabelaPreco   = ALLTRIM(loc_oPg.txt_4c_DTabela.Value)
            .this_nRelacao        = loc_oPg.obj_4c_OptRelacao.Value
            .this_nSituacao       = loc_oPg.cbo_4c_Cmb_Situa.Value
            .this_nSituacaoTipo   = loc_oPg.obj_4c_OptSitua.Value
            .this_nSaldo          = loc_oPg.obj_4c_Op_Saldo.Value
            .this_cEmpresa        = ALLTRIM(loc_oPg.txt_4c__empresa.Value)
            .this_cDEmpresa       = ALLTRIM(loc_oPg.txt_4c__empresa_desc.Value)
            .this_cGrupo          = ALLTRIM(loc_oPg.txt_4c__Cd_GrEstoque.Value)
            .this_cDGrupo         = ALLTRIM(loc_oPg.txt_4c__Ds_GrEstoque.Value)
            .this_cSegmento       = ALLTRIM(loc_oPg.txt_4c_Seg.Value)
            .this_nStatus         = loc_oPg.obj_4c_OptStatus.Value
        ENDWITH
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnVisualizarClick - Legado: PROCEDURE visualizacao (Report Form Preview)
    *   O guard !EMPTY(ObterMensagemErro()) evita o 2o dialogo vazio quando o
    *   proprio BO ja avisou (cursor sem registro / FRX ausente).
    *--------------------------------------------------------------------------
    PROCEDURE BtnVisualizarClick()
        LOCAL loc_oErro
        TRY
            THIS.FormParaRelatorio()
            IF !THIS.this_oRelatorio.Visualizar()
                IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                    MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Visualizar")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Visualizar")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnImprimirClick - Legado: PROCEDURE impressao (to Print Prompt)
    *--------------------------------------------------------------------------
    PROCEDURE BtnImprimirClick()
        LOCAL loc_oErro
        TRY
            THIS.FormParaRelatorio()
            IF !THIS.this_oRelatorio.Imprimir()
                IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                    MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Imprimir")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnExcelClick - 3o botao do btnReport (DocExcel no framework generico).
    *   No SIGRELCL o legado liga esse botao a PROCEDURE documento, que faz
    *   "Report Form SigReLcl to Printer NoConsole" - impressao SILENCIOSA, sem
    *   dialogo. Por isso chama Documento() do BO (transcricao literal do
    *   legado), e nao GerarExcel().
    *--------------------------------------------------------------------------
    PROCEDURE BtnExcelClick()
        LOCAL loc_oErro
        TRY
            THIS.FormParaRelatorio()
            IF !THIS.this_oRelatorio.Documento()
                IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
                    MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Documento")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Gerar Documento")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnEncerrarClick - Encerra o formulario (Buttons(4).Cancel = .T. -> ESC)
    *   Legado: PROCEDURE Release do SIGRELCL ("ThisForm.poDataMgr.Release" +
    *   "=DoDefault()"). A liberacao do BO migrado mora no Destroy abaixo, que
    *   roda em QUALQUER caminho de fechamento (botao, ESC ou Release externo) -
    *   duplicar a liberacao aqui deixaria os dois pontos divergindo no futuro.
    *--------------------------------------------------------------------------
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC

    *==========================================================================
    * ==== FASE 8: contrato de metodos do pipeline (CRUD) sobre form REPORT ====
    *   Os nomes abaixo (BtnBuscarClick / BtnSalvarClick / BtnCancelarClick /
    *   FormParaBO / BOParaForm / HabilitarCampos / LimparCampos /
    *   CarregarLista / AjustarBotoesPorModo) sao a convencao do pipeline de
    *   migracao, nascida do frmcadastro. SIGRELCL eh frmrelatorio: o SCX nao
    *   declara Grid, nem Page2 de Dados, nem modo de edicao, nem botao de
    *   gravar - sao 20 controles de filtro numa unica pagina, mais os 4 botoes
    *   herdados do frmrelatorio (Visualiza / Imprime / DocExcel / Sair).
    *   Cada metodo abaixo eh mapeado para o equivalente REAL deste tipo de
    *   tela (acao de relatorio / filtros), nunca para um botao inventado:
    *   nenhum deles cria controle novo e nenhum deles eh vinculado por
    *   BINDEVENT a botao algum (os 4 bindings reais estao em InicializarForm).
    *   Mesmo mapeamento dos demais forms REPORT do projeto (referencia:
    *   FormSigReAac.prg e FormSigCoPcp.prg).
    *==========================================================================

    *--------------------------------------------------------------------------
    * BtnBuscarClick - "Buscar/Consultar" do contrato CRUD.
    *   Em cadastro: abre a busca de um registro da lista.
    *   Em relatorio: o equivalente eh produzir a saida na TELA com os filtros
    *   correntes, isto eh, o botao 1 (Visualiza) do btnReport legado.
    *--------------------------------------------------------------------------
    PROCEDURE BtnBuscarClick()
        THIS.BtnVisualizarClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnSalvarClick - "Salvar/Confirmar" do contrato CRUD.
    *   Em cadastro: persiste o registro em edicao.
    *   Em relatorio: nao ha registro a persistir - o SCX do SIGRELCL nao tem
    *   botao de gravar, e o SIGRELCLBO recusa Inserir()/Atualizar(); o ato de
    *   "confirmar" os filtros escolhidos eh gerar a saida, que por convencao
    *   do projeto eh a impressao - botao 2 (Imprime) do btnReport legado.
    *--------------------------------------------------------------------------
    PROCEDURE BtnSalvarClick()
        THIS.BtnImprimirClick()
    ENDPROC

    *--------------------------------------------------------------------------
    * BtnCancelarClick - "Cancelar" do contrato CRUD.
    *   Em cadastro: abandona a edicao e volta para a Lista.
    *   Em relatorio: nao ha edicao a abandonar nem Page1/Page2 para alternar;
    *   o equivalente eh devolver os filtros ao estado inicial da tela
    *   (LimparCampos) e repor o foco no primeiro campo, SEM fechar o form -
    *   quem fecha eh o BtnEncerrarClick, ligado ao Buttons(4).
    *   PUBLIC de proposito: o harness (TesteAutomatico.prg) chama
    *   oForm.BtnCancelarClick() de FORA da classe (CLAUDE.md regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE BtnCancelarClick()
        LOCAL loc_oPg, loc_oErro
        TRY
            THIS.LimparCampos()
            loc_oPg = THIS.pgf_4c_Paginas.Page1
            IF VARTYPE(loc_oPg) = "O" AND PEMSTATUS(loc_oPg, "txt_4c__cd_estoque", 5)
                IF !loc_oPg.txt_4c__cd_estoque.ReadOnly AND loc_oPg.txt_4c__cd_estoque.Enabled
                    loc_oPg.txt_4c__cd_estoque.SetFocus()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Cancelar")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * FormParaBO - Nome do contrato CRUD para a transferencia Form -> BO.
    *   Delega a FormParaRelatorio(), que eh a implementacao REAL (unica fonte
    *   de verdade do mapeamento dos 20 filtros). Nao duplica a lista de campos
    *   aqui: duas copias divergiriam em silencio no primeiro campo novo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FormParaBO()
        THIS.FormParaRelatorio()
    ENDPROC

    *--------------------------------------------------------------------------
    * BOParaForm - Transferencia BO -> Form com TODOS os 20 filtros do SIGRELCL
    *   (exatamente o conjunto que FormParaRelatorio transfere no sentido
    *   oposto: representante codigo+descricao, 1a/2a ordem, empresa
    *   codigo+descricao, grupo de contas codigo+descricao, status, cidade,
    *   estado codigo+descricao, pais, tabela de preco codigo+descricao,
    *   situacao, tipo de situacao, segmento, relacao e imprime saldo).
    *   Em cadastro: preenche os campos com o registro carregado.
    *   Em relatorio: repoe nos controles os filtros guardados no BO - usado
    *   para devolver a tela ao estado dos filtros que geraram a ultima saida.
    *   ComboBox e OptionGroup recebem INDICE 1-based (regra #45): o valor
    *   passa por IndiceValido() para nunca atribuir 0 nem estourar a faixa.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE BOParaForm()
        LOCAL loc_oPg, loc_lContinuar, loc_oErro
        loc_lContinuar = .T.
        TRY
            IF VARTYPE(THIS.this_oRelatorio) != "O"
                loc_lContinuar = .F.
            ENDIF
            IF loc_lContinuar
                loc_oPg = THIS.pgf_4c_Paginas.Page1
                WITH THIS.this_oRelatorio
                    *-- Representante (SigCdCli.IClis / RClis)
                    loc_oPg.txt_4c__cd_estoque.Value   = NVL(.this_cRepresentante, "")
                    loc_oPg.txt_4c__ds_estoque.Value   = NVL(.this_cDRepresentante, "")

                    *-- Ordenacao (RowSource estatica: 7 itens na 1a, 8 na 2a)
                    loc_oPg.cbo_4c_Cmb_Ordem1.Value    = THIS.IndiceValido(.this_nOrdem1, ;
                        loc_oPg.cbo_4c_Cmb_Ordem1.ListCount)
                    loc_oPg.cbo_4c_Cmb_Ordem2.Value    = THIS.IndiceValido(.this_nOrdem2, ;
                        loc_oPg.cbo_4c_Cmb_Ordem2.ListCount)

                    *-- Empresa (SigCdEmp.Cemps / Razas)
                    loc_oPg.txt_4c__empresa.Value      = NVL(.this_cEmpresa, "")
                    loc_oPg.txt_4c__empresa_desc.Value = NVL(.this_cDEmpresa, "")

                    *-- Grupo de contas (SigCdGcr.Codigos / Descrs)
                    loc_oPg.txt_4c__Cd_GrEstoque.Value = NVL(.this_cGrupo, "")
                    loc_oPg.txt_4c__Ds_GrEstoque.Value = NVL(.this_cDGrupo, "")

                    *-- Status do cliente: 1=Geral 2=Ativos 3=Inativos
                    loc_oPg.obj_4c_OptStatus.Value     = THIS.IndiceValido(.this_nStatus, ;
                        loc_oPg.obj_4c_OptStatus.ButtonCount)

                    *-- Localizacao (cidade guarda a DESCRICAO, igual ao legado)
                    loc_oPg.txt_4c_Cidade.Value        = NVL(.this_cCidade, "")
                    loc_oPg.txt_4c_Estado.Value        = NVL(.this_cEstado, "")
                    loc_oPg.txt_4c_DEstado.Value       = NVL(.this_cDEstado, "")
                    loc_oPg.txt_4c__Dpais.Value        = NVL(.this_cPais, "")

                    *-- Tabela de preco (SigOpTdz.codigos / descrs)
                    loc_oPg.txt_4c_Tabela.Value        = NVL(.this_cTabelaPreco, "")
                    loc_oPg.txt_4c_DTabela.Value       = NVL(.this_cDTabelaPreco, "")

                    *-- Situacao (lista dinamica de SigCdCst) e Igual/Diferente
                    loc_oPg.cbo_4c_Cmb_Situa.Value     = THIS.IndiceValido(.this_nSituacao, ;
                        loc_oPg.cbo_4c_Cmb_Situa.ListCount)
                    loc_oPg.obj_4c_OptSitua.Value      = THIS.IndiceValido(.this_nSituacaoTipo, ;
                        loc_oPg.obj_4c_OptSitua.ButtonCount)

                    *-- Segmento (SigCdSct.Codigos)
                    loc_oPg.txt_4c_Seg.Value           = NVL(.this_cSegmento, "")

                    *-- Relacao (1=Completa 2=Simplificada) e Imprime Saldo
                    loc_oPg.obj_4c_OptRelacao.Value    = THIS.IndiceValido(.this_nRelacao, ;
                        loc_oPg.obj_4c_OptRelacao.ButtonCount)
                    loc_oPg.obj_4c_Op_Saldo.Value      = THIS.IndiceValido(.this_nSaldo, ;
                        loc_oPg.obj_4c_Op_Saldo.ButtonCount)
                ENDWITH

                *-- Reaplica as regras de When do legado sobre o estado reposto
                THIS.AjustarSituacaoTipo()
                THIS.AjustarSaldoPorRelacao()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "BOParaForm")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * IndiceValido - Normaliza indice 1-based de ComboBox/OptionGroup
    *   ComboBox com Style = 2 e OptionGroup sao 1-based: atribuir 0 (ou um
    *   indice fora da faixa) deixa o controle sem selecao nenhuma. Devolve
    *   sempre um indice dentro de 1..par_nMaximo, caindo em 1 quando o valor
    *   do BO nao for numerico ou a lista ainda estiver vazia.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION IndiceValido(par_nValor, par_nMaximo)
        LOCAL loc_nValor, loc_nMaximo

        loc_nMaximo = IIF(VARTYPE(par_nMaximo) = "N", INT(par_nMaximo), 0)
        loc_nValor  = IIF(VARTYPE(par_nValor) = "N", INT(par_nValor), 1)

        IF loc_nValor < 1
            loc_nValor = 1
        ENDIF
        IF loc_nMaximo > 0 AND loc_nValor > loc_nMaximo
            loc_nValor = loc_nMaximo
        ENDIF

        RETURN loc_nValor
    ENDFUNC

    *--------------------------------------------------------------------------
    * HabilitarCampos - Habilita (.T.) ou bloqueia (.F.) os 20 filtros da tela.
    *   Em cadastro: alterna conforme o modo INCLUIR/ALTERAR/VISUALIZAR.
    *   Em relatorio: nao ha modo, mas o metodo eh real e serve para bloquear
    *   os filtros enquanto a saida esta sendo gerada.
    *   TextBox usa ReadOnly (nao muda cor nem impede ler o que esta na tela);
    *   OptionGroup NAO tem ReadOnly (medido em
    *   automation\propriedades_baseclasses.txt - regra #33) e ComboBox com
    *   Style = 2 TEM a propriedade mas IGNORA a atribuicao (medido no VFP9),
    *   entao os dois usam Enabled. Ao reabilitar, reaplica as regras de When
    *   do legado via
    *   AjustarSituacaoTipo/AjustarSaldoPorRelacao - sem isso, Igual/Diferente
    *   e Sim/Nao voltariam habilitados mesmo sem situacao escolhida ou com
    *   Relacao = Simplificada (regra #40: quem desabilita tem de repor o
    *   estado CERTO no caminho de volta, nao um .T. cego).
    *   PEMSTATUS antes de cada controle porque o harness pode chamar este
    *   metodo antes de a pagina estar montada.
    *--------------------------------------------------------------------------
    PROCEDURE HabilitarCampos(par_lHabilitar)
        LOCAL loc_lHabilitar, loc_oPg, loc_nI, loc_cNome, loc_oErro
        LOCAL ARRAY loc_aTextos[13]
        TRY
            loc_lHabilitar = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .T.)
            loc_oPg        = THIS.pgf_4c_Paginas.Page1

            IF VARTYPE(loc_oPg) = "O"
                *-- TextBox de filtro (ReadOnly existe em TEXTBOX)
                loc_aTextos[1]  = "txt_4c__cd_estoque"
                loc_aTextos[2]  = "txt_4c__ds_estoque"
                loc_aTextos[3]  = "txt_4c__empresa"
                loc_aTextos[4]  = "txt_4c__empresa_desc"
                loc_aTextos[5]  = "txt_4c__Cd_GrEstoque"
                loc_aTextos[6]  = "txt_4c__Ds_GrEstoque"
                loc_aTextos[7]  = "txt_4c_Cidade"
                loc_aTextos[8]  = "txt_4c_Estado"
                loc_aTextos[9]  = "txt_4c_DEstado"
                loc_aTextos[10] = "txt_4c__Dpais"
                loc_aTextos[11] = "txt_4c_Tabela"
                loc_aTextos[12] = "txt_4c_DTabela"
                loc_aTextos[13] = "txt_4c_Seg"

                FOR loc_nI = 1 TO ALEN(loc_aTextos)
                    loc_cNome = loc_aTextos[loc_nI]
                    IF PEMSTATUS(loc_oPg, loc_cNome, 5)
                        *-- Membro alcancado por NOME: STORE ... TO (expr), nunca
                        *-- Controls(nome) nem EVALUATE com "=" dentro da string
                        *-- (CLAUDE.md regras #15 e #34)
                        STORE !loc_lHabilitar TO ("loc_oPg." + loc_cNome + ".ReadOnly")
                    ENDIF
                ENDFOR

                *-- ComboBox com Style = 2: COMBOBOX tem a propriedade ReadOnly,
                *-- mas com Style = 2 (Dropdown List) o VFP9 DESCARTA a
                *-- atribuicao EM SILENCIO. Medido em 2026-12-14
                *-- (automation\probes\ProbeComboReadOnly.prg): Style = 0 aceita
                *-- (.T.), Style = 2 volta a .F. em qualquer ordem - inclusive
                *-- atribuindo ReadOnly ANTES do Style. Os 3 ComboBox deste form
                *-- sao Style = 2 (transcrito do SCX), entao o unico bloqueio que
                *-- de fato pega eh Enabled.
                IF PEMSTATUS(loc_oPg, "cbo_4c_Cmb_Ordem1", 5)
                    loc_oPg.cbo_4c_Cmb_Ordem1.Enabled = loc_lHabilitar
                ENDIF
                IF PEMSTATUS(loc_oPg, "cbo_4c_Cmb_Ordem2", 5)
                    loc_oPg.cbo_4c_Cmb_Ordem2.Enabled = loc_lHabilitar
                ENDIF
                IF PEMSTATUS(loc_oPg, "cbo_4c_Cmb_Situa", 5)
                    loc_oPg.cbo_4c_Cmb_Situa.Enabled = loc_lHabilitar
                ENDIF

                *-- OptionGroup NAO tem ReadOnly - usa Enabled
                IF PEMSTATUS(loc_oPg, "obj_4c_OptStatus", 5)
                    loc_oPg.obj_4c_OptStatus.Enabled = loc_lHabilitar
                ENDIF
                IF PEMSTATUS(loc_oPg, "obj_4c_OptSitua", 5)
                    loc_oPg.obj_4c_OptSitua.Enabled = loc_lHabilitar
                ENDIF
                IF PEMSTATUS(loc_oPg, "obj_4c_OptRelacao", 5)
                    loc_oPg.obj_4c_OptRelacao.Enabled = loc_lHabilitar
                ENDIF
                IF PEMSTATUS(loc_oPg, "obj_4c_Op_Saldo", 5)
                    loc_oPg.obj_4c_Op_Saldo.Enabled = loc_lHabilitar
                ENDIF

                IF loc_lHabilitar
                    THIS.AjustarSituacaoTipo()
                    THIS.AjustarSaldoPorRelacao()
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "HabilitarCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCampos - Devolve os filtros ao estado INICIAL declarado no SCX.
    *   Os defaults sao os do dump legado, NAO "tudo zero": Cmb_Ordem1 = 1
    *   (Codigo), Cmb_Ordem2 = 5 (Estado), optRelacao = 1 (Completa),
    *   optSitua = 1 (Igual), Op_Saldo = 2 (Nao), optStatus = 1 (Geral),
    *   Cmb_Situa = 1 (primeiro item, "Todas Situacoes"). Zerar um
    *   ComboBox/OptionGroup 1-based deixaria o controle SEM selecao e mudaria
    *   o resultado do relatorio (regra #45).
    *   A lista de situacoes NAO eh reconsultada aqui: ela eh carregada uma vez
    *   por CarregarSituacoes (equivalente ao Init legado) e so o INDICE volta
    *   ao primeiro item.
    *   Fecha reaplicando as regras de When do legado, como o Init faz.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCampos()
        LOCAL loc_oPg, loc_oErro
        TRY
            loc_oPg = THIS.pgf_4c_Paginas.Page1
            IF VARTYPE(loc_oPg) = "O"
                *-- Representante
                loc_oPg.txt_4c__cd_estoque.Value   = ""
                loc_oPg.txt_4c__ds_estoque.Value   = ""

                *-- Ordenacao (defaults do SCX: 1 e 5)
                loc_oPg.cbo_4c_Cmb_Ordem1.Value    = THIS.IndiceValido(1, ;
                    loc_oPg.cbo_4c_Cmb_Ordem1.ListCount)
                loc_oPg.cbo_4c_Cmb_Ordem2.Value    = THIS.IndiceValido(5, ;
                    loc_oPg.cbo_4c_Cmb_Ordem2.ListCount)

                *-- Empresa / Grupo de contas
                loc_oPg.txt_4c__empresa.Value      = ""
                loc_oPg.txt_4c__empresa_desc.Value = ""
                loc_oPg.txt_4c__Cd_GrEstoque.Value = ""
                loc_oPg.txt_4c__Ds_GrEstoque.Value = ""

                *-- Status do cliente (default do SCX: 1 = Geral)
                loc_oPg.obj_4c_OptStatus.Value     = 1

                *-- Localizacao
                loc_oPg.txt_4c_Cidade.Value        = ""
                loc_oPg.txt_4c_Estado.Value        = ""
                loc_oPg.txt_4c_DEstado.Value       = ""
                loc_oPg.txt_4c__Dpais.Value        = ""

                *-- Tabela de preco
                loc_oPg.txt_4c_Tabela.Value        = ""
                loc_oPg.txt_4c_DTabela.Value       = ""

                *-- Situacao: volta ao 1o item da lista ja carregada
                loc_oPg.cbo_4c_Cmb_Situa.Value     = THIS.IndiceValido(1, ;
                    loc_oPg.cbo_4c_Cmb_Situa.ListCount)
                loc_oPg.obj_4c_OptSitua.Value      = 1

                *-- Segmento
                loc_oPg.txt_4c_Seg.Value           = ""

                *-- Relacao (1 = Completa) e Imprime Saldo (2 = Nao)
                loc_oPg.obj_4c_OptRelacao.Value    = 1
                loc_oPg.obj_4c_Op_Saldo.Value      = 2

                *-- Mesmas regras de When que o Init legado aplica
                THIS.AjustarSituacaoTipo()
                THIS.AjustarSaldoPorRelacao()
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "LimparCampos")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarLista - Nome do contrato CRUD para recarregar a grade da Lista.
    *   SIGRELCL nao tem lista de registros: o dump do SCX nao declara Grid,
    *   nem AddCursor com grade, nem Page1/Page2 de cadastro - a unica pagina
    *   eh a de filtros, e os dados consultados vao para os cursores do FRX
    *   (TmpCli / TmpCli2 / TmpLimite), nunca para a tela. Criar uma grade aqui
    *   seria inventar superficie que o legado nao tem (viola o PILAR 1).
    *   Devolve .T. para o pipeline seguir.
    *   PUBLIC de proposito: o harness chama oForm.CarregarLista() de FORA da
    *   classe (CLAUDE.md regra #3).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarLista()
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * AjustarBotoesPorModo - Nome do contrato CRUD para ligar/desligar a barra
    *   conforme o modo (LISTA/INCLUIR/ALTERAR/VISUALIZAR/EXCLUIR).
    *   SIGRELCL nao tem modo: o btnReport legado nunca desabilita botao algum
    *   - os 4 (Visualizar / Imprimir / Arquivos Email / Encerrar) ficam sempre
    *   disponiveis. Este metodo eh o funil que GARANTE isso, repondo
    *   Enabled = .T. nos botoes que existirem - e eh o lugar certo para
    *   reabilita-los depois de um HabilitarCampos(.F.) (CLAUDE.md regra #40).
    *   Percorre por ButtonCount, nunca por indice fixo (CLAUDE.md regra #3).
    *   PUBLIC de proposito: o harness chama oForm.AjustarBotoesPorModo() de
    *   FORA da classe.
    *--------------------------------------------------------------------------
    PROCEDURE AjustarBotoesPorModo()
        LOCAL loc_nI, loc_oErro
        TRY
            IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
                FOR loc_nI = 1 TO THIS.cmg_4c_Botoes.ButtonCount
                    THIS.cmg_4c_Botoes.Buttons(loc_nI).Enabled = .T.
                ENDFOR
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "AjustarBotoesPorModo")
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera BO ao destruir o form
    *   NAO usar .Release() em objeto Custom/BO - apenas .NULL.
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF VARTYPE(THIS.this_oRelatorio) = "O"
            THIS.this_oRelatorio = .NULL.
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE


### BO (C:\4c\projeto\app\classes\SIGRELCLBO.prg):
*==============================================================================
* SIGRELCLBO.PRG
* Business Object - Relatorio de Relacao de Clientes
*
* Herda de RelatorioBase
* Tabelas: SigCdCli (clientes), SigClLcr (limites de credito), SigCdPam
*          (parametros/moeda corrente), SigCdCst (situacoes), SigCdMun
*          (municipios), SigCdUfs (estados), SigOpTdz (tabelas de preco),
*          SigCdSct (segmentos), SigCdEmp (empresas), SigMvSlc (saldos),
*          SigChe/SigCqChm/SigCdOpt (cheques, quando Relacao=Completa)
* Relatorio: SigReLcl.frx
*==============================================================================

DEFINE CLASS SIGRELCLBO AS RelatorioBase

    *-- Filtro de representante (SigCdCli.contavens)
    this_cRepresentante         = ""
    this_cDRepresentante        = ""

    *-- Ordenacao (Cmb_Ordem1/Cmb_Ordem2 - indice 1-based da RowSource estatica)
    *   1=Codigo 2=Razao Social 3=Identificacao 4=CEP 5=Estado 6=Representante
    *   7=Cidade (so Ordem2 tem 8=Nenhuma)
    this_nOrdem1                = 1
    this_nOrdem2                = 5

    *-- Filtro de cidade (Get_Cidade - apos lookup, guarda a DESCRICAO)
    this_cCidade                = ""

    *-- Filtro de estado/UF (SigCdUfs.estados/descrs)
    this_cEstado                = ""
    this_cDEstado               = ""

    *-- Filtro de pais (get_Dpais)
    this_cPais                  = ""

    *-- Filtro de tabela de preco (SigOpTdz.codigos/descrs)
    this_cTabelaPreco           = ""
    this_cDTabelaPreco          = ""

    *-- Tipo de relacao: 1=Completa 2=Simplificada (optRelacao)
    this_nRelacao               = 1

    *-- Situacao (Cmb_Situa - indice na lista dinamica carregada de SigCdCst,
    *   1 = "Todas Situacoes") e tipo de filtro (optSitua: 1=Igual 2=Diferente)
    this_nSituacao               = 1
    this_nSituacaoTipo           = 1

    *-- Imprime saldo: 1=Sim 2=Nao (Op_Saldo - so visivel quando Relacao=Completa)
    this_nSaldo                 = 2

    *-- Filtro de empresa (SigCdEmp.cemps/razas)
    this_cEmpresa                = ""
    this_cDEmpresa               = ""

    *-- Filtro de grupo de contas (SigCdCeg - via fAcessoContab)
    this_cGrupo                  = ""
    this_cDGrupo                 = ""

    *-- Filtro de segmento (SigCdSct.codigos/descs)
    this_cSegmento                = ""

    *-- Status do cliente: 1=Geral 2=Ativos 3=Inativos (optStatus)
    this_nStatus                 = 1

    *-- Cursor principal consumido pelo relatorio (equivalente ao TmpCli legado)
    this_cCursorDados            = "TmpCli"

    *-- Cursor de cabecalho (titulo/periodo) consumido pelo FRX
    this_cCursorCabecalho        = "CsCabecalho"

    *-- Nome-base do FRX legado (sem path, sem extensao)
    this_cArquivoRelatorio       = "SigReLcl"

    *--------------------------------------------------------------------------
    * Init - Inicializa o BO com valores padrao identicos ao legado
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        THIS.this_cTabela             = "SigCdCli"
        THIS.this_cCampoChave         = "iclis"

        THIS.this_cRepresentante      = ""
        THIS.this_cDRepresentante     = ""
        THIS.this_nOrdem1             = 1
        THIS.this_nOrdem2             = 5
        THIS.this_cCidade             = ""
        THIS.this_cEstado             = ""
        THIS.this_cDEstado            = ""
        THIS.this_cPais               = ""
        THIS.this_cTabelaPreco        = ""
        THIS.this_cDTabelaPreco       = ""
        THIS.this_nRelacao            = 1
        THIS.this_nSituacao           = 1
        THIS.this_nSituacaoTipo       = 1
        THIS.this_nSaldo              = 2
        THIS.this_cEmpresa            = ""
        THIS.this_cDEmpresa           = ""
        THIS.this_cGrupo              = ""
        THIS.this_cDGrupo             = ""
        THIS.this_cSegmento           = ""
        THIS.this_nStatus             = 1

        THIS.this_cCursorDados        = "TmpCli"
        THIS.this_cCursorCabecalho    = "CsCabecalho"
        THIS.this_cArquivoRelatorio   = "SigReLcl"

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta CsCabecalho/TmpCli a partir dos filtros do form,
    * reproduzindo literalmente o PROCEDURE processamento do SIGRELCL.SCX.
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_lErroFatal, loc_cSQL, loc_nResult, loc_oErro
        LOCAL loc_cTitulo, loc_cPeriodo, loc_cWhereSit, loc_cOrdem1, loc_cOrdem2
        LOCAL loc_cSituaCodigo, loc_cSituaTexto
        LOCAL loc_cGrupo, loc_cConta, loc_nSaldoCc, loc_nChequeC, loc_nChequeP

        loc_lSucesso  = .F.
        loc_lErroFatal = .F.

        TRY
            DO WHILE .T.

                *-- Limpa cursores de execucao anterior
                IF USED("CsCabecalho")
                    USE IN CsCabecalho
                ENDIF
                IF USED("TmpCli")
                    USE IN TmpCli
                ENDIF
                IF USED("cursor_4c_SigRelClPam")
                    USE IN cursor_4c_SigRelClPam
                ENDIF
                IF USED("cursor_4c_SigRelClCst")
                    USE IN cursor_4c_SigRelClCst
                ENDIF
                IF USED("cursor_4c_SigRelClLim")
                    USE IN cursor_4c_SigRelClLim
                ENDIF
                IF USED("cursor_4c_SigRelClLimJn")
                    USE IN cursor_4c_SigRelClLimJn
                ENDIF
                IF USED("cursor_4c_SigRelClChq")
                    USE IN cursor_4c_SigRelClChq
                ENDIF
                IF USED("cursor_4c_SigRelClMvs")
                    USE IN cursor_4c_SigRelClMvs
                ENDIF
                IF USED("cursor_4c_SigRelClFp")
                    USE IN cursor_4c_SigRelClFp
                ENDIF

                *-- Parametros gerais (SigCdPam) - moecents/chqlcreds usados no
                *-- calculo de saldo/limite mais abaixo
                loc_cSQL = "SELECT moecents, chqlcreds, grpadvens FROM SigCdPam"
                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClPam")
                IF loc_nResult < 1 OR RECCOUNT("cursor_4c_SigRelClPam") = 0
                    THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                        "vel obter os par" + CHR(226) + "metros gerais (SigCdPam)."
                    EXIT
                ENDIF
                SELECT cursor_4c_SigRelClPam
                GO TOP

                *-- Situacao selecionada (Cmb_Situa): indice 1 = "Todas Situacoes"
                *-- (sem filtro); indices seguintes = SigCdCst ORDER BY codigos
                loc_cSituaCodigo = ""
                loc_cSituaTexto  = ""
                IF THIS.this_nSituacao > 1
                    loc_cSQL = "SELECT codigos, descrs FROM SigCdCst ORDER BY codigos"
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClCst")
                    IF loc_nResult < 1
                        THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                            "vel obter as situa" + CHR(231) + CHR(245) + "es (SigCdCst)."
                        EXIT
                    ENDIF
                    IF USED("cursor_4c_SigRelClCst") AND ;
                       BETWEEN(THIS.this_nSituacao - 1, 1, RECCOUNT("cursor_4c_SigRelClCst"))
                        GO (THIS.this_nSituacao - 1) IN cursor_4c_SigRelClCst
                        loc_cSituaCodigo = ALLTRIM(cursor_4c_SigRelClCst.codigos)
                        loc_cSituaTexto  = ALLTRIM(cursor_4c_SigRelClCst.codigos) + " - " + ;
                            ALLTRIM(cursor_4c_SigRelClCst.descrs)
                    ENDIF
                    IF USED("cursor_4c_SigRelClCst")
                        USE IN cursor_4c_SigRelClCst
                    ENDIF
                ENDIF

                *-- lcRelacao: PUBLIC do legado ("Public lcRelacao" + "lcRelacao =
                *-- Str(ThisForm.optRelacao.Value,1)" no PROCEDURE processamento).
                *-- NAO eh variavel de conveniencia: o SigReLcl.frx usa
                *-- "lcRelacao='1'" como Print When em 35 campos/rotulos (as
                *-- colunas que so saem na Relacao Completa - Endereco, Bairro,
                *-- CGC/CPF, Insc.Est., Fax, CEP, Moe, Saldo Disp., Sit., ...).
                *-- Sem ela o REPORT FORM estoura "Variable 'LCRELACAO' is not
                *-- found" e Visualizar/Imprimir/Documento falham SEMPRE.
                PUBLIC lcRelacao
                lcRelacao = STR(THIS.this_nRelacao, 1)

                *-- Cabecalho (titulo + periodo) - CsCabecalho/pTitulo/pPeriodo
                *-- sao os nomes que o SigReLcl.frx consome diretamente
                loc_cTitulo = "Rela" + CHR(231) + CHR(227) + "o de Clientes " + ;
                    IIF(lcRelacao = "1", "(Completa)", "(Simplificada)")

                loc_cPeriodo = ;
                    IIF(!EMPTY(THIS.this_cRepresentante), "Representante : " + THIS.this_cRepresentante, "") + ;
                    IIF(!EMPTY(THIS.this_cCidade), " Cidade : " + THIS.this_cCidade, "") + ;
                    IIF(!EMPTY(THIS.this_cEstado), " Estado : " + THIS.this_cEstado, "") + ;
                    IIF(!EMPTY(THIS.this_cTabelaPreco), " Tabela : " + THIS.this_cTabelaPreco, "") + ;
                    IIF(!EMPTY(THIS.this_cEmpresa), "Empresa : " + THIS.this_cEmpresa, "") + ;
                    IIF(!EMPTY(THIS.this_cGrupo), "Grupos  : " + THIS.this_cGrupo, "") + ;
                    IIF(!EMPTY(THIS.this_cSegmento), "Segmento: " + THIS.this_cSegmento, "") + ;
                    IIF(!EMPTY(loc_cSituaTexto), " Situa" + CHR(231) + CHR(227) + "o : " + loc_cSituaTexto, "")

                CREATE CURSOR CsCabecalho (pTitulo C(200), pPeriodo C(200))
                INSERT INTO CsCabecalho (pTitulo, pPeriodo) VALUES (loc_cTitulo, loc_cPeriodo)

                *-- Where da consulta principal (SigCdCli) - transcrito literalmente
                loc_cWhereSit = "0 = 0" + ;
                    IIF(!EMPTY(THIS.this_cRepresentante), " AND contavens = " + EscaparSQL(THIS.this_cRepresentante), "") + ;
                    IIF(!EMPTY(THIS.this_cCidade), " AND cidas = " + EscaparSQL(THIS.this_cCidade), "") + ;
                    IIF(!EMPTY(THIS.this_cEstado), " AND estas = " + EscaparSQL(THIS.this_cEstado), "") + ;
                    IIF(!EMPTY(THIS.this_cTabelaPreco), " AND tabds = " + EscaparSQL(THIS.this_cTabelaPreco), "") + ;
                    IIF(!EMPTY(THIS.this_cEmpresa), " AND emps = " + EscaparSQL(THIS.this_cEmpresa), "") + ;
                    IIF(!EMPTY(THIS.this_cGrupo), " AND grupos = " + EscaparSQL(THIS.this_cGrupo), "") + ;
                    IIF(!EMPTY(THIS.this_cSegmento), " AND codsegs = " + EscaparSQL(THIS.this_cSegmento), "") + ;
                    IIF(!EMPTY(loc_cSituaCodigo), ;
                        IIF(THIS.this_nSituacaoTipo = 1, ;
                            " AND situas = " + EscaparSQL(loc_cSituaCodigo), ;
                            " AND situas <> " + EscaparSQL(loc_cSituaCodigo)), "") + ;
                    IIF(!EMPTY(THIS.this_cPais), " AND paises = " + EscaparSQL(THIS.this_cPais), "") + ;
                    IIF(THIS.this_nStatus = 1, "", ;
                        IIF(THIS.this_nStatus = 2, " AND inativas <> 1", " AND inativas = 1")) + ;
                    " AND contavens IS NOT NULL"

                *-- Ordenacao: lnOrdem1/lnOrdem2 sao POSICOES na lista de colunas
                *-- do SELECT abaixo (ORDER BY 1, ORDER BY 6 etc, igual ao legado)
                *-- Transcricao literal do legado: indice 7 (Cidade) no 2o combo
                *-- zera a 2a ordenacao - nao "corrigir", e o comportamento original
                loc_cOrdem1 = STR(THIS.this_nOrdem1, 1)
                IF THIS.this_nOrdem2 = 7
                    loc_cOrdem2 = ""
                ELSE
                    loc_cOrdem2 = STR(THIS.this_nOrdem2, 1)
                ENDIF

                *-- Consulta principal (equivalente a TmpCli2 -> TmpCli do legado)
                loc_cSQL = "SELECT iclis, razaos, rclis, ceps, estas, contavens, cidas, " + ;
                    "grupos, endes, nums, faxs, cpfs, bairs, rgs, tel1s, tel2s, tabds, " + ;
                    "ddds, contato, situas, " + ;
                    "CAST(SPACE(3) AS CHAR(3)) AS moeda, " + ;
                    "CAST(0 AS NUMERIC(14,2)) AS limite, compls, " + ;
                    "CAST(0 AS NUMERIC(14,2)) AS saldisps, ultcomps, emails, emps " + ;
                    "FROM SigCdCli " + ;
                    "WHERE " + loc_cWhereSit + ;
                    " ORDER BY " + loc_cOrdem1 + ;
                    IIF(!EMPTY(loc_cOrdem2) AND loc_cOrdem2 <> loc_cOrdem1, ", " + loc_cOrdem2, "")

                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClTmp")
                IF loc_nResult < 1
                    THIS.this_cMensagemErro = "Erro ao buscar os clientes (SigCdCli)."
                    EXIT
                ENDIF

                *-- Cursor READWRITE - o legado tambem reabre a consulta como
                *-- alias editavel (Use Dbf('TmpCli2') Alias TmpCli) porque o
                *-- passo seguinte faz REPLACE (regra do cursor de SQLEXEC)
                SELECT * FROM cursor_4c_SigRelClTmp INTO CURSOR TmpCli READWRITE
                IF USED("cursor_4c_SigRelClTmp")
                    USE IN cursor_4c_SigRelClTmp
                ENDIF

                SELECT TmpCli
                REPLACE ALL limite WITH 0, saldisps WITH 0
                INDEX ON grupos + iclis TAG Unica

                *-- Limites de credito (SigClLcr) - acumula no limite de TmpCli,
                *-- convertendo moeda quando diferente da moeda corrente (SigCdPam)
                loc_cSQL = "SELECT grupos, contas, limcres, moedas FROM SigClLcr"
                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClLim")
                IF loc_nResult < 1
                    THIS.this_cMensagemErro = "Erro ao buscar os limites de cr" + CHR(233) + ;
                        "dito (SigClLcr)."
                    EXIT
                ENDIF

                SELECT a.* FROM cursor_4c_SigRelClLim a, TmpCli b ;
                    WHERE a.grupos = b.grupos AND a.contas = b.iclis ;
                    INTO CURSOR cursor_4c_SigRelClLimJn

                IF USED("cursor_4c_SigRelClLimJn")
                    SELECT cursor_4c_SigRelClLimJn
                    GO TOP
                    SCAN
                        IF SEEK(cursor_4c_SigRelClLimJn.grupos + cursor_4c_SigRelClLimJn.contas, "TmpCli", "Unica")
                            SELECT TmpCli
                            REPLACE moeda WITH cursor_4c_SigRelClPam.moecents
                            IF cursor_4c_SigRelClLimJn.moedas <> cursor_4c_SigRelClPam.moecents
                                REPLACE TmpCli.limite WITH TmpCli.limite + ;
                                    ((cursor_4c_SigRelClLimJn.limcres * ;
                                      fBuscarCotacao(cursor_4c_SigRelClLimJn.moedas, DATE(), gnConnHandle)) / ;
                                     fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle))
                            ELSE
                                REPLACE TmpCli.limite WITH TmpCli.limite + cursor_4c_SigRelClLimJn.limcres
                            ENDIF
                            REPLACE TmpCli.moeda WITH cursor_4c_SigRelClPam.moecents
                        ENDIF
                        SELECT cursor_4c_SigRelClLimJn
                    ENDSCAN
                    USE IN cursor_4c_SigRelClLimJn
                ENDIF

                *-- Saldo disponivel (cheques em aberto) - so Relacao=Completa e
                *-- Imprime Saldo=Sim, igual ao legado
                IF THIS.this_nSaldo = 1 AND THIS.this_nRelacao = 1

                    loc_cSQL = "SELECT a.grclis AS grupos, a.iclis AS contas, " + ;
                        "SUM(a.valors) AS valors, a.fpags " + ;
                        "FROM SigChe a " + ;
                        "INNER JOIN SigCqChm b ON b.nums = a.nums " + ;
                        "INNER JOIN SigCdOpt c ON a.umovs = c.operacaos AND c.tipos = 'DB' " + ;
                        "GROUP BY a.grclis, a.iclis, a.fpags"
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClChqTmp")
                    IF loc_nResult < 1
                        THIS.this_cMensagemErro = "Erro ao buscar os cheques em aberto (SigChe)."
                        EXIT
                    ENDIF

                    SELECT * FROM cursor_4c_SigRelClChqTmp INTO CURSOR cursor_4c_SigRelClChq READWRITE
                    IF USED("cursor_4c_SigRelClChqTmp")
                        USE IN cursor_4c_SigRelClChqTmp
                    ENDIF
                    SELECT cursor_4c_SigRelClChq
                    INDEX ON grupos + contas TAG Unica

                    SELECT TmpCli
                    GO TOP
                    SCAN
                        loc_cGrupo   = TmpCli.grupos
                        loc_cConta   = TmpCli.iclis
                        loc_nSaldoCc = 0
                        loc_nChequeC = 0
                        loc_nChequeP = 0

                        loc_cSQL = "SELECT moedas, saldos FROM SigMvSlc WHERE grupos = " + ;
                            EscaparSQL(loc_cGrupo) + " AND contas = " + EscaparSQL(loc_cConta)
                        loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClMvs")
                        IF loc_nResult < 0
                            THIS.this_cMensagemErro = "Erro ao buscar saldos (SigMvSlc)."
                            loc_lErroFatal = .T.
                            EXIT
                        ENDIF
                        IF USED("cursor_4c_SigRelClMvs")
                            SELECT cursor_4c_SigRelClMvs
                            GO TOP
                            SCAN
                                loc_nSaldoCc = loc_nSaldoCc + ;
                                    ROUND((cursor_4c_SigRelClMvs.saldos * ;
                                           fBuscarCotacao(cursor_4c_SigRelClMvs.moedas, DATE(), gnConnHandle)) / ;
                                          fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle), 2)
                            ENDSCAN
                            USE IN cursor_4c_SigRelClMvs
                        ENDIF

                        IF USED("cursor_4c_SigRelClChq")
                            SELECT cursor_4c_SigRelClChq
                            SET ORDER TO Unica
                            IF SEEK(loc_cGrupo + loc_cConta)
                                SCAN WHILE cursor_4c_SigRelClChq.grupos = loc_cGrupo ;
                                     AND cursor_4c_SigRelClChq.contas = loc_cConta
                                    IF EMPTY(cursor_4c_SigRelClChq.fpags)
                                        *-- transcrito literalmente do legado
                                        *-- (usa loc_nChequeC, nao acumula em loc_nChequeP)
                                        loc_nChequeP = loc_nChequeC + cursor_4c_SigRelClChq.valors
                                    ELSE
                                        loc_cSQL = "SELECT valpends FROM SigOpFp WHERE fpags = " + ;
                                            EscaparSQL(cursor_4c_SigRelClChq.fpags)
                                        loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClFp")
                                        IF loc_nResult < 0
                                            THIS.this_cMensagemErro = "Erro ao buscar forma de pagamento (SigOpFp)."
                                            loc_lErroFatal = .T.
                                            EXIT
                                        ENDIF
                                        IF USED("cursor_4c_SigRelClFp")
                                            SELECT cursor_4c_SigRelClFp
                                            GO TOP
                                            IF cursor_4c_SigRelClFp.valpends <> 1
                                                loc_nChequeC = loc_nChequeC + cursor_4c_SigRelClChq.valors
                                            ELSE
                                                loc_nChequeP = loc_nChequeP + cursor_4c_SigRelClChq.valors
                                            ENDIF
                                            USE IN cursor_4c_SigRelClFp
                                        ENDIF
                                    ENDIF
                                    SELECT cursor_4c_SigRelClChq
                                ENDSCAN
                            ENDIF
                        ENDIF

                        IF loc_lErroFatal
                            EXIT
                        ENDIF

                        loc_nChequeC = ROUND(loc_nChequeC / fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle), 2)
                        loc_nChequeP = ROUND(loc_nChequeP / fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle), 2)

                        SELECT TmpCli
                        REPLACE saldisps WITH TmpCli.limite - loc_nSaldoCc - ;
                            IIF(cursor_4c_SigRelClPam.chqlcreds, loc_nChequeC, 0)
                    ENDSCAN

                    IF loc_lErroFatal
                        EXIT
                    ENDIF
                ENDIF

                SELECT TmpCli
                SET ORDER TO
                GO TOP

                *-- Cursor-empty guard (Pattern #167 auto): sem esse guard, loc_lSucesso=.T.
                *   com TmpCli vazio faria REPORT FORM renderizar preview branco
                *   sem mensagem para o usuario (BtnVisualizarClick espera .F.+MsgErro).
                IF RECCOUNT("TmpCli") = 0
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                    loc_lSucesso = .F.
                ELSE
                    loc_lSucesso = .T.
                ENDIF
                EXIT
            ENDDO

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * EmitirRelatorio - Funil unico de Visualizar / Imprimir / Documento
    *   Reproduz o guard do dispatcher legado: o btnReport.Click do frmrelatorio
    *   so chama Visualizacao()/Impressao() dentro de "If (Used() And Not Eof())"
    *   - sem registro, o legado simplesmente NAO emite o relatorio.
    *   A checagem do .frx eh acrescimo do novo ambiente: no legado o arquivo
    *   vivia na pasta corrente da aplicacao e o "Report Form SigReLcl" resolvia
    *   sozinho; aqui o FRX mora em projeto\app\reports e a ausencia dele daria
    *   o "File does not exist" cru, sem dizer qual arquivo falta.
    *
    *   par_cModo: "PREVIEW" | "PRINTER_PROMPT" | "PRINTER"
    *
    *   PROTECTED: so Visualizar/Imprimir/Documento (logo abaixo) o chamam -
    *   o form nunca toca neste metodo (regra #51).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE EmitirRelatorio(par_cModo)
        LOCAL loc_lSucesso, loc_cFRX
        loc_lSucesso = .F.
        loc_cFRX = FULLPATH(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio + ".frx")

        DO CASE
            CASE !FILE(loc_cFRX)
                THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + ;
                    CHR(227) + "o encontrado:" + CHR(13) + loc_cFRX

            CASE !USED(THIS.this_cCursorDados) OR RECCOUNT(THIS.this_cCursorDados) = 0
                *-- Cursor vazio NAO eh erro (o legado so nao imprime). O aviso
                *-- aqui ja eh o feedback, entao this_cMensagemErro fica VAZIA
                *-- para o form nao abrir um segundo dialogo por cima deste
                *-- (guard "!EMPTY(ObterMensagemErro())" dos Btn*Click).
                MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
                    "Rela" + CHR(231) + CHR(227) + "o de Clientes")

            OTHERWISE
                SELECT (THIS.this_cCursorDados)
                GO TOP
                THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                loc_lSucesso = .T.
        ENDCASE

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview (legado: PROCEDURE visualizacao)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        *-- Zera a mensagem da execucao anterior: sem isso, uma falha antiga
        *-- reaparece no dialogo quando a execucao nova para por cursor vazio
        *-- (que de proposito nao preenche this_cMensagemErro).
        THIS.this_cMensagemErro = ""
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.EmitirRelatorio("PREVIEW")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime com dialogo de impressora (legado: PROCEDURE impressao)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.EmitirRelatorio("PRINTER_PROMPT")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Documento - Imprime direto na impressora padrao, sem dialogo (legado:
    * PROCEDURE documento, acionada pelo 3o botao do btnReport - "DocExcel" no
    * framework generico; aqui o legado faz impressao silenciosa, transcrito
    * literalmente).
    *--------------------------------------------------------------------------
    PROCEDURE Documento()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.EmitirRelatorio("PRINTER")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Documento")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta relatorio para arquivo ASCII (Excel)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "SigReLcl_" + ;
                                   STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO FILE (loc_cArquivo) NOCONSOLE ASCII
                    IF FILE(loc_cArquivo)
                        MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                    ENDIF
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna ultima mensagem de erro
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Sem chave primaria (relatorio filtrado, sem registro
    * unico associado)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ""
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir / Atualizar - Relatorio somente leitura (consulta SigCdCli e
    * gera preview/impressao); sobrescritos so para devolver mensagem clara
    * caso alguem chame por engano.
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o de inser" + CHR(231) + ;
            CHR(227) + "o n" + CHR(227) + "o se aplica ao relat" + CHR(243) + "rio de " + ;
            "Rela" + CHR(231) + CHR(227) + "o de Clientes (somente leitura)."
        RETURN .F.
    ENDPROC

    PROCEDURE Atualizar()
        THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o de atualiza" + CHR(231) + ;
            CHR(227) + "o n" + CHR(227) + "o se aplica ao relat" + CHR(243) + "rio de " + ;
            "Rela" + CHR(231) + CHR(227) + "o de Clientes (somente leitura)."
        RETURN .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("CsCabecalho")
            USE IN CsCabecalho
        ENDIF
        IF USED("TmpCli")
            USE IN TmpCli
        ENDIF
        IF USED("cursor_4c_SigRelClPam")
            USE IN cursor_4c_SigRelClPam
        ENDIF
        IF USED("cursor_4c_SigRelClCst")
            USE IN cursor_4c_SigRelClCst
        ENDIF
        IF USED("cursor_4c_SigRelClLim")
            USE IN cursor_4c_SigRelClLim
        ENDIF
        IF USED("cursor_4c_SigRelClLimJn")
            USE IN cursor_4c_SigRelClLimJn
        ENDIF
        IF USED("cursor_4c_SigRelClChq")
            USE IN cursor_4c_SigRelClChq
        ENDIF
        IF USED("cursor_4c_SigRelClMvs")
            USE IN cursor_4c_SigRelClMvs
        ENDIF
        IF USED("cursor_4c_SigRelClFp")
            USE IN cursor_4c_SigRelClFp
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE

