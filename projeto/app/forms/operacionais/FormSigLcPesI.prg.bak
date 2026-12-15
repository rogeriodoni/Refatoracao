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
