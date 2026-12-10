# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06_testForm
- Tentativa: 3/10
- Mensagem: Teste de formulario falhou com exit code 1.

## CONTEXTO DO ERRO

### LOG DA ETAPA (06_testForm):
[2026-12-09 18:09:09] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-09 18:09:09] [INFO] Config FPW: (nao fornecido)
[2026-12-09 18:09:09] [INFO] Script PRG: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-09 18:09:09] [INFO] Timeout: 300 segundos
[2026-12-09 18:09:09] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_ednem3xm.prg
[2026-12-09 18:09:09] [INFO] Conteudo do wrapper:
[2026-12-09 18:09:09] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
* Parameters: 'FormSigLcPesI', 'C:\4c\tasks\task855\logs\06_testForm.log'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSigLcPesI', 'C:\4c\tasks\task855\logs\06_testForm.log'
QUIT

[2026-12-09 18:09:09] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_ednem3xm.prg
[2026-12-09 18:09:09] [INFO] VFP output esperado em: C:\4c\tasks\task855\vfp_output.txt
[2026-12-09 18:09:09] [INFO] Executando Visual FoxPro 9...
[2026-12-09 18:09:09] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_ednem3xm.prg
[2026-12-09 18:09:09] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_ednem3xm.prg
[2026-12-09 18:09:09] [INFO] Timeout configurado: 300 segundos
=== TESTE DE FORMULARIO ===
Classe: FormSigLcPesI
Inicio: 09/12/2026 18:09:09

[ETAPA 1] Carregando dependencias...
OK - Dependencias carregadas

[ETAPA 1B] Conectando ao banco de dados...
ERRO - Falha na conexao SQL:
       Codigo: 1526
       Mensagem: Connectivity error: [Microsoft][ODBC SQL Server Driver][DBNETLIB]SQL Server inexistente ou acesso negado.

=== RESULTADO DO TESTE ===
Fim: 09/12/2026 18:10:18
Duracao: 69 segundos
Return Code: 1
Status: ERRO AO CRIAR OBJETO

===========================
[2026-12-09 18:10:19] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-09 18:10:19] [INFO] VFP9 finalizado em 69.2281585 segundos
[2026-12-09 18:10:19] [INFO] Exit Code: 
[2026-12-09 18:10:19] [INFO] 
[2026-12-09 18:10:19] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-09 18:10:19] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_ednem3xm.prg
[2026-12-09 18:10:19] [INFO] 
[2026-12-09 18:10:19] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-09 18:10:19] [INFO] * Auto-generated wrapper for parameters
[2026-12-09 18:10:19] [INFO] * Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-09 18:10:19] [INFO] * Parameters: 'FormSigLcPesI', 'C:\4c\tasks\task855\logs\06_testForm.log'
[2026-12-09 18:10:19] [INFO] 
[2026-12-09 18:10:19] [INFO] * Anti-dialog protections for unattended execution
[2026-12-09 18:10:19] [INFO] SET SAFETY OFF
[2026-12-09 18:10:19] [INFO] SET RESOURCE OFF
[2026-12-09 18:10:19] [INFO] SET TALK OFF
[2026-12-09 18:10:19] [INFO] SET NOTIFY OFF
[2026-12-09 18:10:19] [INFO] SYS(2335, 0)
[2026-12-09 18:10:19] [INFO] 
[2026-12-09 18:10:19] [INFO] DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSigLcPesI', 'C:\4c\tasks\task855\logs\06_testForm.log'
[2026-12-09 18:10:19] [INFO] QUIT
[2026-12-09 18:10:19] [INFO] 
[2026-12-09 18:10:19] [INFO] === Fim do Wrapper.prg ===
[2026-12-09 18:10:19] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)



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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigLcPesI.prg):
*==============================================================================
* FormSigLcPesI.prg
*
* Form OPERACIONAL migrado de Forms_origem\SigLcPesI.SCX
*
* FASE 3/8 - Estrutura base: classe sobre FormBase, propriedades visuais
*            transcritas do dump, propriedades de estado e o trio
*            Init / InicializarForm / Destroy com o BO das Fases 1-2.
*
* FASE 8/8 - Bloco de saida canonico (cnt_4c_Saida + cmd_4c_Encerrar +
*            BtnEncerrarClick), unico item da Fase 8 que este legado
*            admite. Ver "ESCOPO DA FASE 8" mais abaixo: as Fases 4 a 7
*            NAO produziram codigo (os prompts nao chegaram ao CLI) e o
*            SCX nao tem grade, campo nem botao CRUD a que os demais
*            metodos da Fase 8 pudessem se ligar.
*
*------------------------------------------------------------------------------
* EVIDENCIA DO LEGADO (o que o acervo de fato tem)
*
* Dump: tasks\task855\SigLcPesI_form_codigo_fonte.txt, extraido do SCX em
* 09/12/2026. Cabecalho do dump: "Total de registros: 4"; rodape:
* "Total de metodos/eventos com codigo: 0". A arvore de objetos INTEIRA eh:
*
*     Objeto: Dataenvironment   Class: dataenvironment   (nenhum cursor)
*     Objeto: Form1             Class: form   BaseClass: form
*         Top = 0 / Left = 0 / Height = 250 / Width = 375
*         DoCreate = .T. / Caption = "Form1" / TitleBar = 0
*
* Ou seja: o SCX NAO declara PageFrame, NAO declara Container, NAO declara
* controle algum e nao traz uma linha de codigo - Forms_origem\SigLcPesI.SCX
* tem 1.469 bytes contra 5.938 bytes do SigLcPes.SCX irmao (task854, migrado
* como FormSigLcPes, cadastro de "Pesagem").
*
* A estrutura base deste formulario eh, por isso, a propria classe: DEFINE
* CLASS sobre FormBase + as propriedades visuais que o dump declara + as
* propriedades de estado + Init/InicializarForm/Destroy, instanciando o
* SigLcPesIBO entregue nas Fases 1-2. Eh o mesmo criterio ja aplicado a
* FormSIGMVMVT (task574), legado de raiz "form" generico sem PageFrame e sem
* Container: a superficie de controles entra nas Fases 4 a 8, a partir do que
* o legado tiver.
*
*------------------------------------------------------------------------------
* O QUE NAO SE INVENTA AQUI (PILAR 1 + regra "NUNCA inventar")
*
*   - pgf_4c_Paginas com Page1 "Lista" / Page2 "Dados": o legado nao tem Page
*     nenhuma. Esse par eh o padrao do frmcadastro (CRUD) do Framework, e este
*     form herda de "form" GENERICO - criar o PageFrame seria desenhar uma
*     tela que o original nao possui.
*
*   - cnt_4c_Cabecalho / cnt_4c_Botoes: o dump nao declara "BaseClass:
*     container" em lugar nenhum, logo nao ha faixa de cabecalho nem barra
*     de botoes CRUD a reproduzir. (cnt_4c_Saida eh a EXCECAO e foi criado
*     na Fase 8: a regra #10 do CLAUDE.md manda cria-lo pelo canonico do
*     sistema novo, com precedencia explicita sobre o PILAR 1.)
*
*   - WindowType: o SCX nao declara, portanto valeria o default 0 (modeless)
*     do baseclass "form". Transcrever esse 0 QUEBRARIA a tela: o menu abre o
*     form com CREATEOBJECT em variavel LOCAL seguido de Show(), e o Show()
*     modeless retorna na hora - a procedure termina, a ultima referencia cai
*     e o form eh destruido (o dialogo "pisca e some", sem erro e sem log).
*     Usa-se o canonico do projeto: WindowType = 1 + ShowWindow = 1.
*
*   - ControlBox / Closable / MaxButton / MinButton: o dump NAO as declara, e
*     as cinco propriedades sao INDEPENDENTES de TitleBar (medido: sem barra
*     de titulo os botoes nao desenham, mas Closable continua .T. e o Alt+F4
*     continua funcionando). Ficam no default, somando-se ao cmd_4c_Encerrar
*     da Fase 8 (que ainda responde a ESC, por .Cancel = .T.).
*
*   - DataSession: o dump nao declara - fica no default (1, sessao corrente).
*
*------------------------------------------------------------------------------
* ESCOPO DA FASE 8 - o que foi entregue e o que NAO cabe neste legado
*
* A Fase 8 pede, no texto do prompt: BtnBuscarClick, BtnEncerrarClick,
* BtnSalvarClick, BtnCancelarClick, FormParaBO, BOParaForm, HabilitarCampos,
* LimparCampos, CarregarLista e AjustarBotoesPorModo.
*
* ENTREGUE: cnt_4c_Saida + cmd_4c_Encerrar + BtnEncerrarClick.
*   Eh o unico item da lista que NAO depende de superficie legada, porque a
*   regra #10 do CLAUDE.md o define pelo canonico do sistema novo e lhe da
*   precedencia explicita sobre o PILAR 1. Verificado em runtime no VFP9
*   (09/12/2026): o form instancia, o botao nasce visivel dentro da area do
*   form (direita 360 <= 375, base 235 <= 250), o .Picture existe em disco e
*   o Click libera a tela.
*
* NAO ENTREGUE (e por que): os outros nove metodos pressupoem uma grade, um
*   conjunto de campos e os cinco botoes CRUD. Nada disso existe no legado -
*   o SCX/SCT de SigLcPesI tem SO dataenvironment + Form1 (confirmado tanto
*   pelo dump quanto pela leitura direta do binario). Alem disso as Fases 4 a
*   7 nao geraram codigo algum (os prompts nao chegaram ao CLI; ver
*   tasks	ask855ase_[4-7]_output.txt), portanto nao ha nem controle nem
*   cursor a que esses metodos se liguem. Escrever CarregarLista para uma
*   grade inexistente, ou FormParaBO/BOParaForm para campos inexistentes,
*   seria inventar tela - o que o PILAR 1 e a regra "NUNCA inventar"
*   proibem - e cairia na proibicao de stub disfarcado.
*
* PONTO EM ABERTO (escolha do usuario, nao da migracao): o acervo NAO prova o
*   que SigLcPesI deveria ser. Levantado em 09/12/2026:
*     - grep por "SigLcPesI" em Framework e projeto devolve SOMENTE os
*       arquivos gerados pela propria task855. sigmen.prg nao esta no repo,
*       logo a citacao do menu legado que consta no cabecalho de
*       SigLcPesIBO.prg ("Do Form SigLcPes With .t.") NAO esta verificada.
*     - menu.prg NAO tem AbrirFormSigLcPesI: a unica entrada do assunto eh a
*       BAR 214 de popCadastros -> AbrirFormSigLcPes. Esta tela, hoje, eh
*       inalcancavel pelo usuario.
*     - FormSigLcPes.Init() NAO recebe parametro e nao tem nocao de
*       PulaCheckOS. Transformar FormSigLcPesI numa entrada fina que abra
*       FormSigLcPes "pulando o check da O.S." exigiria INVENTAR esse
*       parametro e a logica dele.
*   Enquanto isso nao for decidido, nao se acrescenta superficie aqui.
*
*------------------------------------------------------------------------------
* NOTA SOBRE O TEXTO DO Caption
*
* O Caption vai transcrito LITERALMENTE do dump ("Form1"), que eh tambem o que
* o ValidarUIFidelity compara contra o mapeamento da task (Form1 -> Form). Com
* TitleBar = 0 esse texto nao aparece na tela. Trocar por um titulo de negocio
* eh decisao de produto - nao se escolhe por palpite na migracao.
*==============================================================================

DEFINE CLASS FormSigLcPesI AS FormBase

    *--------------------------------------------------------------------------
    * Propriedades visuais - TRANSCRITAS do dump do SCX legado (PILAR 1)
    *--------------------------------------------------------------------------
    Height   = 250          && Form1.Height = 250
    Width    = 375          && Form1.Width  = 375
    Caption  = "Form1"      && Form1.Caption = "Form1" (invisivel: TitleBar = 0)
    TitleBar = 0            && Form1.TitleBar = 0

    *--------------------------------------------------------------------------
    * Propriedades de abertura - canonico do projeto para form chamado pelo
    * menu via CREATEOBJECT + Show() (ver nota sobre WindowType no cabecalho).
    * O legado declara Top = 0 / Left = 0; aqui vale o AutoCenter do FormBase,
    * que eh como todas as telas migradas se posicionam.
    *--------------------------------------------------------------------------
    ShowWindow = 1
    WindowType = 1
    AutoCenter = .T.

    *--------------------------------------------------------------------------
    * Propriedades de estado
    *--------------------------------------------------------------------------
    this_oBusinessObject = .NULL.    && SigLcPesIBO (Fases 1-2)
    this_cModoAtual      = "LISTA"   && LISTA / INCLUIR / ALTERAR / VISUALIZAR

    *-- Modo de operacao da pesagem. A FONTE UNICA eh o BO
    *-- (SigLcPesIBO.this_lPulaCheckOS); este espelho existe para os controles
    *-- e validacoes das fases seguintes lerem o modo sem reconsultar o BO a
    *-- cada evento. Carregado em InicializarForm.
    this_lPulaCheckOS = .T.

    *==========================================================================
    * Init - Inicializa o formulario
    * REGRA CRITICA: apenas RETURN DODEFAULT(). O FormBase.Init() ja chama
    * duplicidade ("A member object with this name already exists").
    *==========================================================================
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *==========================================================================
    * InicializarForm - Estrutura base do formulario
    * Chamado pelo FormBase.Init() atraves do DODEFAULT().
    * Retorna .T. em caso de sucesso e .F. em caso de falha (o FormBase usa
    * esse retorno para cancelar a abertura e gravar o diagnostico).
    *==========================================================================
    PROTECTED PROCEDURE InicializarForm()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            *-- Business Object da sessao de pesagem (SigCdPsc / SigCdPsi)
            THIS.this_oBusinessObject = CREATEOBJECT("SigLcPesIBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                MostrarErro("Erro ao criar SigLcPesIBO" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
                    "FormSigLcPesI.InicializarForm")
            ELSE
                *-- Modo de operacao lido do BO (fonte unica). O PEMSTATUS
                *-- mantem o default .T. caso a propriedade nao esteja na
                *-- classe, em vez de derrubar a abertura da tela.
                IF PEMSTATUS(THIS.this_oBusinessObject, "this_lPulaCheckOS", 5)
                    THIS.this_lPulaCheckOS = THIS.this_oBusinessObject.this_lPulaCheckOS
                ENDIF

                THIS.this_cModoAtual = "LISTA"

                *-- Bloco de saida canonico (regra #10 do CLAUDE.md, que
                *-- PREVALECE sobre o PILAR 1). Obrigatorio aqui porque o
                *-- dump traz TitleBar = 0: sem ele a tela nao tem botao
                *-- de fechar e so sairia por Alt+F4.
                THIS.ConfigurarShellSaida()

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            MostrarErro("Erro ao inicializar FormSigLcPesI:" + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "FormSigLcPesI.InicializarForm")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Destroy - Libera a referencia do Business Object e devolve o controle ao
    * FormBase, que refaz os popups do menu principal (SET SYSMENU / RELEASE
    * POPUP / CriarMenuPrincipal). O DODEFAULT() eh obrigatorio: sem ele a
    * cadeia de heranca eh quebrada e os popups do menu ficam encolhidos.
    *==========================================================================
    PROCEDURE Destroy()
        THIS.this_oBusinessObject = .NULL.

        DODEFAULT()
    ENDPROC


    *==========================================================================
    * ConfigurarShellSaida - Bloco de saida (container + botao Encerrar)
    *
    * POR QUE ESTE BLOCO EXISTE num form cujo SCX nao declara controle algum:
    * a regra #10 do CLAUDE.md ("Padrao Canonico Saida/Encerrar") determina que
    * o bloco de saida segue o padrao canonico do SISTEMA NOVO e NAO o SCX
    * legado, e tem PRECEDENCIA EXPLICITA sobre o PILAR 1. Nao eh, portanto,
    * invencao de superficie: eh o unico bloco que a regra manda criar
    * independentemente do que o dump do legado traz.
    *
    * E aqui ele eh indispensavel: o dump declara TitleBar = 0, logo a tela nao
    * tem barra de titulo nem botao de fechar do Windows. Sem este botao o
    * unico caminho de saida seria Alt+F4.
    *
    * GEOMETRIA - o canonico da regra #10 eh Left = 917 / Width = 90 (termina
    * em 1007), dimensionado para form de 1000px. Este form tem Width = 375
    * (transcrito do dump) e o 917 deixaria o botao INTEIRAMENTE fora da area
    * visivel: eh o defeito do Erro141 (FormSrv) e da reincidencia do
    * FormSigPrCfn. Para form legitimamente pequeno vale o Left que CABE:
    *
    *     cnt_4c_Saida.Left = 280  ->  280 + 90 = 370 <= 375 (Form.Width)
    *     cnt_4c_Saida.Top  = 155  ->  155 + 85 = 240 <= 250 (Form.Height)
    *
    * O botao mantem as dimensoes canonicas 75x75 com Left/Top = 5/5, que sao
    * RELATIVOS ao container (regra #10 / Erro143 - usar o 917 absoluto aqui
    * jogaria o botao para fora do proprio container).
    *
    * .Cancel = .T. faz a tecla ESC acionar o botao, dando uma segunda saida
    * por teclado numa tela sem barra de titulo.
    *==========================================================================
    PROTECTED PROCEDURE ConfigurarShellSaida()
        THIS.AddObject("cnt_4c_Saida", "Container")
        WITH THIS.cnt_4c_Saida
            .Top         = 155
            .Left        = 917
            .Width       = 90
            .Height      = 85
            .BackStyle   = 0
            .BorderWidth = 0
            .Visible     = .T.
        ENDWITH

        THIS.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
        WITH THIS.cnt_4c_Saida.cmd_4c_Encerrar
            .Top             = 5
            .Left            = 5
            .Width           = 75
            .Height          = 75
            .Caption         = "Encerrar"
            .Cancel          = .T.
            .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .Themes          = .T.
            .FontName        = "Tahoma"
            .FontBold        = .T.
            .FontItalic      = .T.
            .FontSize        = 8
            .ForeColor       = RGB(90, 90, 90)
            .BackColor       = RGB(255, 255, 255)
            .SpecialEffect   = 0
            .PicturePosition = 13
            .MousePointer    = 15
            .WordWrap        = .T.
            .AutoSize        = .F.
            .Visible         = .T.
        ENDWITH

        BINDEVENT(THIS.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
    ENDPROC

    *==========================================================================
    * BtnEncerrarClick - Fecha o formulario
    *
    * PUBLIC de proposito (sem PROTECTED): BINDEVENT so despacha para metodo
    * PUBLIC (regra #3). Marcado PROTECTED, o despacho falharia em SILENCIO e
    * o botao - unica saida da tela - nao faria nada.
    *==========================================================================
    PROCEDURE BtnEncerrarClick()
        THIS.Release()
    ENDPROC


ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigLcPesIBO.prg):
*====================================================================
* SigLcPesIBO.prg
*
* Business Object para "Lanca Peso Simples" (chave de acesso SigLcPesI)
*
* ORIGEM NO LEGADO (sigmen.prg, popup de Movimentos):
*     If fChecaAcesso('SigLcPesI')
*         Define Bar ... Prompt 'Lanca Peso Simples' Skip For WExist('SigLcPesI')
*         On Selection Bar ... Do Form SigLcPes With .t.
*     Endif
*
* Ou seja: SigLcPesI NAO tem tela propria. O arquivo SigLcPesI.SCX do
* acervo eh um form em branco (so Dataenvironment + Form1 375x250, zero
* controles, zero metodos - identico nas copias de 2020, 2022 e 2024) que
* o sistema legado nunca abre. O nome SigLcPesI serve apenas como (a)
* chave de permissao em fChecaAcesso() e (b) nome de janela em WExist().
* A tela de fato eh SIGLCPES (SigLcPes.SCX), chamada com o parametro .T.
*
* Esse parametro cai em "PROCEDURE Init / Lparameters pCheckOS" e vira
* ThisForm.PulaCheckos. Com ele ligado, o Valid de GetOP e o de getPesoFab
* pulam a resolucao da O.S. contra SigCdNec (o laco de 10 tentativas
* guardado por "If Not Empty(crSigCdPam.DopEnvels) And Not
* ThisForm.PulaCheckOS"). Dai o rotulo "Simples": mesma pesagem, sem a
* amarracao com a O.S./subnota.
*
* Entidade (identica a de SigLcPes, por ser a mesma tela):
*   SigCdPsc - cabecalho da sessao de pesagem (PK tecnica cidchaves,
*              chave de negocio emps + codigos) - grade da pagina Lista
*   SigCdPsi - itens pesados (PK tecnica cidchaves, ligados ao cabecalho
*              por emps + codigos) - grade da pagina Dados
*
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcPesIBO AS BusinessBase

    *-- Tabela de detalhe (o cabecalho vai em this_cTabela, no Init)
    this_cTabelaItens = "SigCdPsi"

    *-- Nomes dos cursores usados pelas grades do formulario
    this_cCursorLista = "cursor_4c_Dados"    && grade da pagina Lista (SigCdPsc)
    this_cCursorItens = "cursor_4c_Itens"    && grade da pagina Dados (SigCdPsi)

    *====================================================================
    * MODO DE OPERACAO
    * Transcrito de "ThisForm.PulaCheckos = pCheckOs" (Init do SIGLCPES).
    * Em SigLcPesI o menu legado chama "Do Form SigLcPes With .t.",
    * portanto o padrao desta classe eh .T. (pula a checagem da O.S.).
    *====================================================================
    this_lPulaCheckOS = .T.

    *====================================================================
    * Cabecalho da pesagem - SigCdPsc
    *====================================================================
    this_cCidchaves = ""   && cidchaves char(20) NOT NULL - PK tecnica (fUniqueIds)
    this_nCodigos   = 0    && codigos numeric(6,0) NOT NULL - numero da pesagem
    this_cEmps      = ""   && emps char(3) NOT NULL - empresa
    this_dDatas     = {}   && datas datetime NULL - data da pesagem
    this_cGrupos    = ""   && grupos char(10) NOT NULL - grupo da conta
    this_cContas    = ""   && contas char(10) NOT NULL - conta
    this_nNumbals   = 0    && numbals numeric(6,0) NOT NULL - numero do balanco
    this_lProcbals  = .F.  && procbals bit NOT NULL - ja processado no balanco

    *-- Descricoes dos lookups do cabecalho (getDsGrupo / getDsConta no
    *-- legado). Nao sao colunas de SigCdPsc - vem de SigCdGcr / SigCdCli.
    this_cDsGrupo = ""
    this_cDsConta = ""

    *====================================================================
    * Item pesado - SigCdPsi (linha corrente da grade de itens)
    *====================================================================
    this_cItemCidchaves = ""   && cidchaves char(20) NOT NULL - PK tecnica (fUniqueIds)
    this_nItemCodigos   = 0    && codigos numeric(6,0) NOT NULL - pesagem (SigCdPsc.codigos)
    this_cItemEmps      = ""   && emps char(3) NOT NULL - empresa
    this_cItemCpros     = ""   && cpros char(14) NOT NULL - codigo do produto
    this_nItemQtds      = 0    && qtds numeric(11,3) NOT NULL - quantidade
    this_cItemObs       = ""   && obs char(50) NOT NULL - observacao
    this_cItemTpops     = ""   && tpops char(15) NOT NULL - tipo de operacao
    this_nItemNoss      = 0    && noss numeric(10,0) NOT NULL - numero da O.S.
    this_cItemUsuars    = ""   && usuars char(10) NOT NULL - usuario
    this_nItemPesos     = 0    && pesos numeric(11,3) NOT NULL - peso lido na balanca
    this_cItemCunips    = ""   && cunips char(3) NOT NULL - unidade de peso
    this_nItemPeso2s    = 0    && peso2s numeric(11,3) NOT NULL - segundo peso (tara)

    *-- Coluna que existe apenas no cursor de trabalho do legado
    *-- ("Select *,'   ' as Mercs From CrSigCdPsi ... Into Cursor xPesaI"):
    *-- grande grupo do produto, usado na validacao contra SigCdGpr.PesEnvs.
    *-- Nao existe em SigCdPsi e nao entra em INSERT/UPDATE.
    this_cItemMercs = ""

    *====================================================================
    * Filtro da pagina Lista
    * Init do legado: Dt_inicial = Date(), Dt_Final = Date(),
    * Get_cd_empresa = _Empr; a consulta da grade eh
    * "Select * From SigCdPsc Where Emps = ?pEmp And Datas Between ?pDtI And ?pDtF"
    *====================================================================
    this_cFiltroEmpresa     = ""
    this_dFiltroDataInicial = {}
    this_dFiltroDataFinal   = {}

    *====================================================================
    * Parametros gerais lidos no Init do legado
    * SigCdPam (CursorQuery 'Ouros, BalPortas, BalVelocs, BalTppars,
    * BalBits, BalParids, DopEnvels') e SigCdPac (CursorQuery 'ndFechas')
    *====================================================================
    this_cParOuros     = ""   && ouros char(14) - produto padrao da balanca
    this_nParBalPortas = 0    && balportas numeric(1,0) - porta serial (0 = leitura manual)
    this_nParBalVelocs = 0    && balvelocs numeric(5,0) - velocidade
    this_cParBalTppars = ""   && baltppars char(1) - tipo de paridade
    this_nParBalBits   = 0    && balbits numeric(2,0) - bits
    this_nParBalParids = 0    && balparids numeric(2,0) - paridade
    this_cParDopEnvels = ""   && dopenvels char(20) - operacao de envelope (checagem da O.S.)
    this_nParNdFechas  = 0    && ndfechas numeric(1,0) - dias de fechamento (SigCdPac)

    *-- "ThisForm.CProAnt = crSigCdPam.Ouros" - produto anterior/corrente
    this_cCproAnt = ""

    *====================================================================
    * Init - Inicializa Business Object
    * Tabela principal = cabecalho da pesagem (SigCdPsc), que eh o que a
    * grade da pagina Lista exibe e o que Alterar/Excluir localizam.
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()

        THIS.this_cTabela     = "SigCdPsc"
        THIS.this_cCampoChave = "cidchaves"

        THIS.this_cEmps              = IIF(TYPE("go_4c_Sistema") = "O", go_4c_Sistema.cCodEmpresa, "")
        THIS.this_cFiltroEmpresa     = THIS.this_cEmps
        THIS.this_dFiltroDataInicial = DATE()
        THIS.this_dFiltroDataFinal   = DATE()
        THIS.this_cItemUsuars        = IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")

        RETURN .T.
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna a chave primaria do cabecalho para a
    * auditoria (cidchaves de SigCdPsc)
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidchaves)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Mapeia as colunas do cabecalho (SigCdPsc) do
    * cursor (cursor_4c_Dados ou equivalente) para as propriedades do BO.
    * PUBLIC (regra #51 - forms chamam este metodo de fora).
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidchaves = ALLTRIM(TratarNulo(cidchaves, ""))
            THIS.this_nCodigos   = TratarNulo(codigos, 0)
            THIS.this_cEmps      = ALLTRIM(TratarNulo(emps, ""))
            THIS.this_dDatas     = ConverterParaData(TratarNulo(datas, {}))
            THIS.this_cGrupos    = ALLTRIM(TratarNulo(grupos, ""))
            THIS.this_cContas    = ALLTRIM(TratarNulo(contas, ""))
            THIS.this_nNumbals   = TratarNulo(numbals, 0)
            THIS.this_lProcbals  = ConverterParaLogico(TratarNulo(procbals, .F.))
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * Inserir - INSERT em SigCdPsc (cabecalho da sessao de pesagem).
    * Gera cidchaves via fUniqueIds() (PK tecnica Fortyus), igual ao
    * padrao do item (SigLcPesBO.Inserir).
    * PUBLIC (regra #51 - nao leva PROTECTED no BO).
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(THIS.this_cCidchaves))
                THIS.this_cCidchaves = fUniqueIds()
            ENDIF

            loc_cSQL = "INSERT INTO SigCdPsc" + ;
                " (cidchaves, codigos, emps, datas, grupos, contas, numbals, procbals)" + ;
                " VALUES (" + ;
                EscaparSQL(ALLTRIM(THIS.this_cCidchaves)) + ", " + ;
                FormatarNumeroSQL(THIS.this_nCodigos, 0)  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cEmps))      + ", " + ;
                FormatarDataSQL(THIS.this_dDatas)         + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cGrupos))    + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cContas))    + ", " + ;
                FormatarNumeroSQL(THIS.this_nNumbals, 0)  + ", " + ;
                IIF(THIS.this_lProcbals, "1", "0") + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir sess" + CHR(227) + "o de pesagem:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir sess" + CHR(227) + "o de pesagem:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE em SigCdPsc pela chave primaria (cidchaves)
    * PUBLIC (regra #51 - nao leva PROTECTED no BO).
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigCdPsc SET" + ;
                " codigos = "  + FormatarNumeroSQL(THIS.this_nCodigos, 0) + "," + ;
                " emps = "     + EscaparSQL(ALLTRIM(THIS.this_cEmps))     + "," + ;
                " datas = "    + FormatarDataSQL(THIS.this_dDatas)        + "," + ;
                " grupos = "   + EscaparSQL(ALLTRIM(THIS.this_cGrupos))   + "," + ;
                " contas = "   + EscaparSQL(ALLTRIM(THIS.this_cContas))   + "," + ;
                " numbals = "  + FormatarNumeroSQL(THIS.this_nNumbals, 0) + "," + ;
                " procbals = " + IIF(THIS.this_lProcbals, "1", "0") + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar sess" + CHR(227) + "o de pesagem:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar sess" + CHR(227) + "o de pesagem:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

