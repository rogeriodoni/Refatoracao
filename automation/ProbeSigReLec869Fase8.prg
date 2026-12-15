*==============================================================================
* ProbeSigReLec869Fase8.prg - Probe da Fase 8 de FormSigReLec (task869)
*
* Prova, MEDINDO em VFP9 (nao lendo o codigo):
*   1) o form INSTANCIA nos DOIS modos do Init legado (_NotEncer .F. e .T.) -
*      CREATEOBJECT devolve objeto, nao .F.
*   2) a superficie visual tem os NOVE objetos do SCX, com a grade de 2 colunas
*      ligada ao cursor local e as celulas instaladas (CurrentControl/Sparse)
*   3) ESCOPOS: os metodos chamados de FORA da classe (handlers de botao,
*      Valid de celula, funil de carga) sao PUBLIC - PROTECTED estouraria em
*      runtime e o PEMSTATUS(...,5) que os cerca NAO protege (CLAUDE.md #3/#51)
*   4) DELETED = ON na datasession privada - sem isso o gate de entrada aprova
*      a grade TODA em branco (ver InicializarForm)
*   5) "If .NotEncer -> .GradeEncerra.Enabled = .f." do Init legado
*   6) ValidarGradeParaSaida: grade so com a linha em branco do Append Blank
*      RECUSA, devolve a linha digitavel e esconde o Aguarde; com uma operacao
*      informada, APROVA
*   7) SincronizarOrdem le o combo ("lnOrdem = ThisForm.Cmb_Ordem.Value")
*   8) HabilitarBotoesAcao liga/desliga os tres botoes (reposicao de estado)
*   9) BtnSairClick NAO fecha durante o processamento (guarda this_lProcessando)
*
* NAO chama Show(): o form eh modal (WindowType = 1) e Show() BLOQUEARIA o
* harness headless. gb_4c_ModoTeste tambem impede as consultas do Init, que
* nesta maquina nao alcancam o SQL Server.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gnConnHandle, gc_4c_UsuarioLogado
gb_4c_ModoTeste = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\vfp_err_sigrelec869.txt"
#DEFINE OUT "C:\4c\automation\probe_sigrelec869_f8.txt"

LOCAL loc_oForm, loc_oBO, loc_nFalhas, loc_oE, loc_lOk, loc_cGrade, loc_nI
LOCAL loc_nSessaoProbe, loc_cDeletedForm
LOCAL ARRAY loc_aPub[11]
loc_nFalhas = 0

STRTOFILE("=== PROBE Fase 8 - FormSigReLec (Relacao por Encerramento) ===" + CHR(13) + CHR(10), OUT)

TRY
    CD C:\4c\projeto\app\start
    DO config.prg
    gc_4c_UsuarioLogado = "TESTE"
    gb_4c_ModoTeste     = .T.
    SET PATH TO (gcCaminhoBase + "," + gcCaminhoClasses + "," + gcCaminhoUtils + "," + gcCaminhoForms + "," + gcCaminhoIcones)
    SET PROCEDURE TO (gcCaminhoClasses + "dataaccess.prg")        ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "businessbase.prg")      ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "formbase.prg")          ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "FormErro.prg")          ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "FormBuscaAuxiliar.prg") ADDITIVE
    SET PROCEDURE TO (gcCaminhoUtils   + "functions.prg")         ADDITIVE
    SET PROCEDURE TO (gcCaminhoUtils   + "messages.prg")          ADDITIVE
    SET PROCEDURE TO (gcCaminhoUtils   + "validators.prg")        ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "SigReLecBO.prg")        ADDITIVE
    SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSigReLec.prg") ADDITIVE

    gnConnHandle = -1

    *-- 1a) modo DIGITADO (_NotEncer = .F.) - a chamada do menu "Documentos de
    *--     Encerramento", que no legado eh "DO FORM SigReLec" sem argumento
    loc_oForm = CREATEOBJECT("FormSigReLec")
    STRTOFILE("1a) CREATEOBJECT() sem argumento -> VARTYPE=" + VARTYPE(loc_oForm) + CHR(13) + CHR(10), OUT, 1)

    IF VARTYPE(loc_oForm) != "O"
        loc_nFalhas = loc_nFalhas + 1
        STRTOFILE("    FALHA: form nao instanciou" + CHR(13) + CHR(10), OUT, 1)
    ELSE
        loc_oBO    = loc_oForm.this_oBusinessObject
        loc_cGrade = loc_oBO.this_cCursorGrade

        STRTOFILE("    BO VARTYPE=" + VARTYPE(loc_oBO) + ;
                  "  NotEncer=" + TRANSFORM(loc_oForm.this_lNotEncer) + ;
                  "  Caption=[" + loc_oForm.Caption + "]" + CHR(13) + CHR(10), OUT, 1)

        *-- O form eh DataSession = 2: os cursores locais dele (e os SETs da
        *-- sessao) NAO sao visiveis do escopo do probe - USED() devolveria .F.
        *-- e SELECT estouraria "Alias not found", que eh defeito do PROBE e nao
        *-- do form (memoria probe_stub_bo_nao_ve_cursor_datasession2). Por isso
        *-- tudo que toca cursor ou le SET() roda DENTRO da sessao do form.
        loc_nSessaoProbe = SET("Datasession")
        SET DATASESSION TO loc_oForm.DataSessionId
        STRTOFILE("    DataSessionId do form=" + TRANSFORM(loc_oForm.DataSessionId) + ;
                  "  (sessao do probe=" + TRANSFORM(loc_nSessaoProbe) + ")" + CHR(13) + CHR(10), OUT, 1)

        *-- 2) superficie visual: os nove objetos do SCX
        STRTOFILE(CHR(13) + CHR(10) + "2) superficie visual (nove objetos do SCX):" + CHR(13) + CHR(10), OUT, 1)
        loc_lOk = PEMSTATUS(loc_oForm, "cnt_4c_Sombra", 5) AND ;
                  PEMSTATUS(loc_oForm.cnt_4c_Sombra, "lbl_4c_LblSombra", 5) AND ;
                  PEMSTATUS(loc_oForm.cnt_4c_Sombra, "lbl_4c_LblTitulo", 5) AND ;
                  PEMSTATUS(loc_oForm, "grd_4c_Dados", 5) AND ;
                  PEMSTATUS(loc_oForm, "cnt_4c_Aguarde", 5) AND ;
                  PEMSTATUS(loc_oForm, "lbl_4c_Label1", 5) AND ;
                  PEMSTATUS(loc_oForm, "cbo_4c_Cmb_Ordem", 5) AND ;
                  PEMSTATUS(loc_oForm, "cmd_4c_Imprimir", 5) AND ;
                  PEMSTATUS(loc_oForm, "cmd_4c_Visualizar", 5) AND ;
                  PEMSTATUS(loc_oForm, "cmd_4c_Sair", 5)
        STRTOFILE("    todos presentes = " + TRANSFORM(loc_lOk) + CHR(13) + CHR(10), OUT, 1)
        IF !loc_lOk
            loc_nFalhas = loc_nFalhas + 1
        ENDIF

        STRTOFILE("    titulo espelha o Caption = " + ;
            TRANSFORM(loc_oForm.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption == loc_oForm.Caption) + CHR(13) + CHR(10), OUT, 1)
        IF loc_oForm.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption != loc_oForm.Caption
            loc_nFalhas = loc_nFalhas + 1
        ENDIF

        STRTOFILE("    Aguarde nasce invisivel = " + TRANSFORM(!loc_oForm.cnt_4c_Aguarde.Visible) + ;
                  "  (filhos visiveis = " + TRANSFORM(loc_oForm.cnt_4c_Aguarde.Controls(1).Visible) + ")" + CHR(13) + CHR(10), OUT, 1)
        IF loc_oForm.cnt_4c_Aguarde.Visible OR !loc_oForm.cnt_4c_Aguarde.Controls(1).Visible
            loc_nFalhas = loc_nFalhas + 1
            STRTOFILE("    FALHA: painel flutuante com visibilidade errada" + CHR(13) + CHR(10), OUT, 1)
        ENDIF

        *-- grade ligada ao cursor local + celulas instaladas
        STRTOFILE("    grade: cursor=[" + loc_cGrade + "] USED=" + TRANSFORM(USED(loc_cGrade)) + ;
                  "  RecordSource=[" + loc_oForm.grd_4c_Dados.RecordSource + "]" + ;
                  "  ColumnCount=" + TRANSFORM(loc_oForm.grd_4c_Dados.ColumnCount) + CHR(13) + CHR(10), OUT, 1)
        STRTOFILE("    Col1 CS=[" + loc_oForm.grd_4c_Dados.Column1.ControlSource + "]" + ;
                  " W=" + TRANSFORM(loc_oForm.grd_4c_Dados.Column1.Width) + ;
                  " Cap=[" + loc_oForm.grd_4c_Dados.Column1.Header1.Caption + "]" + ;
                  " CurrentControl=[" + loc_oForm.grd_4c_Dados.Column1.CurrentControl + "]" + ;
                  " Sparse=" + TRANSFORM(loc_oForm.grd_4c_Dados.Column1.Sparse) + CHR(13) + CHR(10), OUT, 1)
        STRTOFILE("    Col2 CS=[" + loc_oForm.grd_4c_Dados.Column2.ControlSource + "]" + ;
                  " W=" + TRANSFORM(loc_oForm.grd_4c_Dados.Column2.Width) + ;
                  " Cap=[" + loc_oForm.grd_4c_Dados.Column2.Header1.Caption + "]" + ;
                  " CurrentControl=[" + loc_oForm.grd_4c_Dados.Column2.CurrentControl + "]" + ;
                  " Sparse=" + TRANSFORM(loc_oForm.grd_4c_Dados.Column2.Sparse) + CHR(13) + CHR(10), OUT, 1)
        loc_lOk = USED(loc_cGrade) AND ;
                  UPPER(loc_oForm.grd_4c_Dados.RecordSource) == UPPER(loc_cGrade) AND ;
                  loc_oForm.grd_4c_Dados.ColumnCount = 2 AND ;
                  loc_oForm.grd_4c_Dados.Column1.Width = 142 AND ;
                  loc_oForm.grd_4c_Dados.Column2.Width = 65 AND ;
                  UPPER(loc_oForm.grd_4c_Dados.Column1.CurrentControl) == "TXT_4C_CELULA" AND ;
                  UPPER(loc_oForm.grd_4c_Dados.Column2.CurrentControl) == "TXT_4C_CELULA" AND ;
                  !loc_oForm.grd_4c_Dados.Column1.Sparse AND ;
                  !loc_oForm.grd_4c_Dados.Column2.Sparse
        STRTOFILE("    grade conforme o dump = " + TRANSFORM(loc_lOk) + CHR(13) + CHR(10), OUT, 1)
        IF !loc_lOk
            loc_nFalhas = loc_nFalhas + 1
        ENDIF

        *-- tipo das celulas: Dopps caracter, Numps numerico
        STRTOFILE("    celula Col1 campo=[" + loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula.this_cCampo + "]" + ;
                  " tipo=" + VARTYPE(loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula.Value) + ;
                  " / Col2 campo=[" + loc_oForm.grd_4c_Dados.Column2.txt_4c_Celula.this_cCampo + "]" + ;
                  " tipo=" + VARTYPE(loc_oForm.grd_4c_Dados.Column2.txt_4c_Celula.Value) + CHR(13) + CHR(10), OUT, 1)

        *-- 3) ESCOPOS (atributo 2 = PROTECTED): chamados de FORA tem de ser PUBLIC
        STRTOFILE(CHR(13) + CHR(10) + "3) escopos - tem de ser PUBLIC (PROTECTED = .F.):" + CHR(13) + CHR(10), OUT, 1)
        loc_aPub[1]  = "BtnVisualizarClick"
        loc_aPub[2]  = "BtnImprimirClick"
        loc_aPub[3]  = "BtnSairClick"
        loc_aPub[4]  = "ExecutarSaida"
        loc_aPub[5]  = "ValidarGradeParaSaida"
        loc_aPub[6]  = "ValidarCelulaGrade"
        loc_aPub[7]  = "AbrirLookupOperacao"
        loc_aPub[8]  = "CarregarDados"
        loc_aPub[9]  = "SincronizarOrdem"
        loc_aPub[10] = "HabilitarBotoesAcao"
        loc_aPub[11] = "FocarPrimeiraCelula"
        FOR loc_nI = 1 TO ALEN(loc_aPub)
            loc_lOk = PEMSTATUS(loc_oForm, loc_aPub[loc_nI], 5) AND ;
                      !PEMSTATUS(loc_oForm, loc_aPub[loc_nI], 2)
            STRTOFILE("    " + PADR(loc_aPub[loc_nI], 24) + " existe=" + ;
                      TRANSFORM(PEMSTATUS(loc_oForm, loc_aPub[loc_nI], 5)) + ;
                      " PROTECTED=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_aPub[loc_nI], 2)) + CHR(13) + CHR(10), OUT, 1)
            IF !loc_lOk
                loc_nFalhas = loc_nFalhas + 1
                STRTOFILE("      FALHA: chamado de FORA da classe nao pode ser PROTECTED" + CHR(13) + CHR(10), OUT, 1)
            ENDIF
        ENDFOR

        *-- 4) DELETED na datasession PRIVADA. Medido DENTRO da sessao do form:
        *--    lido do escopo do probe devolveria o DELETED da sessao 1, que o
        *--    config.prg liga, e o teste passaria sem provar nada.
        loc_cDeletedForm = SET("DELETED")
        STRTOFILE(CHR(13) + CHR(10) + "4) SET('DELETED') na datasession privada = [" + loc_cDeletedForm + "]" + CHR(13) + CHR(10), OUT, 1)
        IF loc_cDeletedForm != "ON"
            loc_nFalhas = loc_nFalhas + 1
            STRTOFILE("    FALHA: sem DELETED ON o gate de entrada aprova grade em branco" + CHR(13) + CHR(10), OUT, 1)
        ENDIF

        *-- 5) grade HABILITADA no modo digitado
        STRTOFILE(CHR(13) + CHR(10) + "5) grade Enabled (modo digitado) = " + ;
                  TRANSFORM(loc_oForm.grd_4c_Dados.Enabled) + CHR(13) + CHR(10), OUT, 1)
        IF !loc_oForm.grd_4c_Dados.Enabled
            loc_nFalhas = loc_nFalhas + 1
        ENDIF

        *-- 6) ValidarGradeParaSaida: RECUSA com so a linha em branco
        STRTOFILE(CHR(13) + CHR(10) + "6) ValidarGradeParaSaida:" + CHR(13) + CHR(10), OUT, 1)
        SELECT (loc_cGrade)
        STRTOFILE("    antes: RECCOUNT=" + TRANSFORM(RECCOUNT(loc_cGrade)) + CHR(13) + CHR(10), OUT, 1)
        loc_lOk = loc_oForm.ValidarGradeParaSaida()
        STRTOFILE("    grade so com linha em branco -> retorno=" + TRANSFORM(loc_lOk) + ;
                  "  RECCOUNT depois=" + TRANSFORM(RECCOUNT(loc_cGrade)) + ;
                  "  Aguarde=" + TRANSFORM(loc_oForm.cnt_4c_Aguarde.Visible) + CHR(13) + CHR(10), OUT, 1)
        IF loc_lOk
            loc_nFalhas = loc_nFalhas + 1
            STRTOFILE("    FALHA: aprovou grade em branco" + CHR(13) + CHR(10), OUT, 1)
        ENDIF
        *-- o Append Blank do caminho de recusa tem de ter devolvido a linha
        SELECT (loc_cGrade)
        GO TOP
        IF EOF(loc_cGrade)
            loc_nFalhas = loc_nFalhas + 1
            STRTOFILE("    FALHA: recusa nao devolveu a linha digitavel (Append Blank)" + CHR(13) + CHR(10), OUT, 1)
        ELSE
            STRTOFILE("    linha digitavel devolvida = .T." + CHR(13) + CHR(10), OUT, 1)
        ENDIF

        *-- agora COM operacao informada: tem de APROVAR
        SELECT (loc_cGrade)
        GO TOP
        REPLACE Dopps WITH "CORTE", Numps WITH 123 IN (loc_cGrade)
        loc_lOk = loc_oForm.ValidarGradeParaSaida()
        STRTOFILE("    com uma operacao informada -> retorno=" + TRANSFORM(loc_lOk) + ;
                  "  RECCOUNT=" + TRANSFORM(RECCOUNT(loc_cGrade)) + CHR(13) + CHR(10), OUT, 1)
        IF !loc_lOk
            loc_nFalhas = loc_nFalhas + 1
            STRTOFILE("    FALHA: recusou grade com operacao informada" + CHR(13) + CHR(10), OUT, 1)
        ENDIF

        *-- 7) SincronizarOrdem le o combo
        STRTOFILE(CHR(13) + CHR(10) + "7) SincronizarOrdem (lnOrdem = Cmb_Ordem.Value):" + CHR(13) + CHR(10), OUT, 1)
        STRTOFILE("    RowSource=[" + loc_oForm.cbo_4c_Cmb_Ordem.RowSource + "]" + ;
                  " ListCount=" + TRANSFORM(loc_oForm.cbo_4c_Cmb_Ordem.ListCount) + CHR(13) + CHR(10), OUT, 1)
        loc_oForm.cbo_4c_Cmb_Ordem.ListIndex = 3
        loc_oForm.SincronizarOrdem()
        STRTOFILE("    ListIndex=3 -> BO.this_nOrdem=" + TRANSFORM(loc_oBO.this_nOrdem) + CHR(13) + CHR(10), OUT, 1)
        IF loc_oBO.this_nOrdem != 3
            loc_nFalhas = loc_nFalhas + 1
            STRTOFILE("    FALHA: a ordenacao do combo nao chegou ao BO" + CHR(13) + CHR(10), OUT, 1)
        ENDIF
        loc_oForm.cbo_4c_Cmb_Ordem.ListIndex = 1
        loc_oForm.SincronizarOrdem()

        *-- 8) HabilitarBotoesAcao
        STRTOFILE(CHR(13) + CHR(10) + "8) HabilitarBotoesAcao:" + CHR(13) + CHR(10), OUT, 1)
        loc_oForm.HabilitarBotoesAcao(.F.)
        STRTOFILE("    (.F.) -> Vis=" + TRANSFORM(loc_oForm.cmd_4c_Visualizar.Enabled) + ;
                  " Imp=" + TRANSFORM(loc_oForm.cmd_4c_Imprimir.Enabled) + ;
                  " Sair=" + TRANSFORM(loc_oForm.cmd_4c_Sair.Enabled) + CHR(13) + CHR(10), OUT, 1)
        IF loc_oForm.cmd_4c_Visualizar.Enabled OR loc_oForm.cmd_4c_Imprimir.Enabled OR loc_oForm.cmd_4c_Sair.Enabled
            loc_nFalhas = loc_nFalhas + 1
        ENDIF
        loc_oForm.HabilitarBotoesAcao(.T.)
        STRTOFILE("    (.T.) -> Vis=" + TRANSFORM(loc_oForm.cmd_4c_Visualizar.Enabled) + ;
                  " Imp=" + TRANSFORM(loc_oForm.cmd_4c_Imprimir.Enabled) + ;
                  " Sair=" + TRANSFORM(loc_oForm.cmd_4c_Sair.Enabled) + CHR(13) + CHR(10), OUT, 1)
        IF !loc_oForm.cmd_4c_Visualizar.Enabled OR !loc_oForm.cmd_4c_Imprimir.Enabled OR !loc_oForm.cmd_4c_Sair.Enabled
            loc_nFalhas = loc_nFalhas + 1
            STRTOFILE("    FALHA: quem desabilita tem de reabilitar (CLAUDE.md #40)" + CHR(13) + CHR(10), OUT, 1)
        ENDIF

        *-- 9) guarda de reentrancia
        STRTOFILE(CHR(13) + CHR(10) + "9) guarda de reentrancia:" + CHR(13) + CHR(10), OUT, 1)
        loc_oForm.this_lProcessando = .T.
        loc_lOk = loc_oForm.BtnSairClick()
        STRTOFILE("    BtnSairClick com this_lProcessando=.T. -> " + TRANSFORM(loc_lOk) + ;
                  " (form ainda vivo = " + TRANSFORM(VARTYPE(loc_oForm) = "O") + ")" + CHR(13) + CHR(10), OUT, 1)
        IF loc_lOk
            loc_nFalhas = loc_nFalhas + 1
            STRTOFILE("    FALHA: fechou a tela com o relatorio em processamento" + CHR(13) + CHR(10), OUT, 1)
        ENDIF
        loc_lOk = loc_oForm.ExecutarSaida(1)
        STRTOFILE("    ExecutarSaida reentrante -> " + TRANSFORM(loc_lOk) + CHR(13) + CHR(10), OUT, 1)
        IF loc_lOk
            loc_nFalhas = loc_nFalhas + 1
        ENDIF
        loc_oForm.this_lProcessando = .F.

        SET DATASESSION TO loc_nSessaoProbe
        loc_oForm = .NULL.
    ENDIF

    *-- 1b) modo NAO RECEBIDOS (_NotEncer = .T., 'SigReLec') - a 2a chamada do
    *--     menu legado: "DO FORM SigReLec WITH .T.,'SigReLec'"
    STRTOFILE(CHR(13) + CHR(10) + "1b) CREATEOBJECT(.T., 'SigReLec') - modo nao recebidos:" + CHR(13) + CHR(10), OUT, 1)
    loc_oForm = CREATEOBJECT("FormSigReLec", .T., "SigReLec")
    STRTOFILE("    VARTYPE=" + VARTYPE(loc_oForm) + CHR(13) + CHR(10), OUT, 1)

    IF VARTYPE(loc_oForm) != "O"
        loc_nFalhas = loc_nFalhas + 1
        STRTOFILE("    FALHA: form nao instanciou no modo nao recebidos" + CHR(13) + CHR(10), OUT, 1)
    ELSE
        loc_oBO = loc_oForm.this_oBusinessObject
        STRTOFILE("    NotEncer=" + TRANSFORM(loc_oForm.this_lNotEncer) + ;
                  "  NomeFormulario=[" + loc_oForm.this_cNomeFormulario + "]" + ;
                  "  BO.NotEncer=" + TRANSFORM(loc_oBO.this_lNotEncer) + CHR(13) + CHR(10), OUT, 1)
        STRTOFILE("    titulo do relatorio=[" + ALLTRIM(loc_oBO.this_cTituloRelatorio) + "]" + CHR(13) + CHR(10), OUT, 1)
        STRTOFILE("    grade Enabled = " + TRANSFORM(loc_oForm.grd_4c_Dados.Enabled) + ;
                  "  (legado: .GradeEncerra.Enabled = .f.)" + CHR(13) + CHR(10), OUT, 1)

        loc_lOk = loc_oForm.this_lNotEncer AND loc_oBO.this_lNotEncer AND ;
                  !loc_oForm.grd_4c_Dados.Enabled AND ;
                  loc_oForm.this_cNomeFormulario == "SigReLec"
        STRTOFILE("    modo aplicado conforme o Init legado = " + TRANSFORM(loc_lOk) + CHR(13) + CHR(10), OUT, 1)
        IF !loc_lOk
            loc_nFalhas = loc_nFalhas + 1
        ENDIF

        loc_oForm = .NULL.
    ENDIF

    STRTOFILE(CHR(13) + CHR(10) + IIF(loc_nFalhas = 0, "PROBE_OK", ;
              "PROBE_FALHOU falhas=" + TRANSFORM(loc_nFalhas)) + CHR(13) + CHR(10), OUT, 1)
CATCH TO loc_oE
    STRTOFILE(CHR(13) + CHR(10) + "EXCECAO: " + loc_oE.Message + ;
              "  Linha=" + TRANSFORM(loc_oE.LineNo) + ;
              "  Proc=" + loc_oE.Procedure + CHR(13) + CHR(10), OUT, 1)
ENDTRY

QUIT
