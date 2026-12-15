*==============================================================================
* Probe841F6.prg - Compila e INSTANCIA o FormSigCOMM (task841, Fase 6/8) para
* provar que a entrega da fase funciona em RUNTIME, nao so no gate.
*
* O que prova:
*   1. COMPILE sem .ERR do BO e do Form
*   2. CREATEOBJECT("FormSigCOMM") devolve OBJETO (o Init nao estoura)
*   3. os controles das Fases 3-5 existem e estao visiveis
*   4. os BINDEVENT da Fase 6 estao LIGADOS (AEVENTS) - handler PROTECTED
*      falharia em SILENCIO no bind (regra #3)
*   5. os handlers da Fase 6 RODAM: ESC limpa o campo, o caminho BLOQUEADO
*      avisa sem executar, a selecao na lista devolve o texto ao campo
*
* NAO exercita o caminho EXECUTAR (macro-execucao de comando arbitrario) nem o
* ENCERRA (destroi o form): o primeiro rodaria texto livre no VFP, o segundo
* mataria o objeto antes das demais medicoes.
*
* SET SAFETY OFF + SET RESOURCE OFF: o pipeline roda sem supervisao.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET DATE TO BRITISH
SET CENTURY ON

PUBLIC gnConnHandle, gb_4c_ModoTeste, gb_4c_ValidandoUI
PUBLIC gc_4c_CaminhoIcones, gc_4c_CaminhoFramework, gc_4c_ArquivoErroTeste
PUBLIC gc_4c_UsuarioLogado, go_4c_Sistema

gnConnHandle           = -1
gb_4c_ModoTeste        = .T.
gb_4c_ValidandoUI      = .F.
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_CaminhoFramework = "C:\4c\Framework\"
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe_841_f6_dialogs.txt"
gc_4c_UsuarioLogado    = "TESTE"

ERASE C:\4c\automation\probe_841_f6_dialogs.txt
ERASE C:\4c\projeto\app\classes\SigCOMMBO.fxp
ERASE C:\4c\projeto\app\classes\SigCOMMBO.err
ERASE C:\4c\projeto\app\forms\operacionais\FormSigCOMM.fxp
ERASE C:\4c\projeto\app\forms\operacionais\FormSigCOMM.err

LOCAL lcOut, lcSaida, loF, loErr, lnI, lnN, lcEsperado
LOCAL ARRAY laEv[1,5]
lcSaida = "C:\4c\automation\probe_841_f6.txt"
lcOut   = ""

*------------------------------------------------------------------------------
* 1. COMPILE - o .FXP prova que compilou; o .ERR ausente prova que saiu limpo
*------------------------------------------------------------------------------
COMPILE C:\4c\projeto\app\classes\SigCOMMBO.prg
COMPILE C:\4c\projeto\app\forms\operacionais\FormSigCOMM.prg

lcOut = lcOut + "=== 1. COMPILE ===" + CHR(13) + CHR(10)
lcOut = lcOut + "BO    FXP=" + IIF(FILE("C:\4c\projeto\app\classes\SigCOMMBO.fxp"), "SIM", "NAO") + ;
        " ERR=" + IIF(FILE("C:\4c\projeto\app\classes\SigCOMMBO.err"), "SIM", "NAO") + CHR(13) + CHR(10)
IF FILE("C:\4c\projeto\app\classes\SigCOMMBO.err")
    lcOut = lcOut + FILETOSTR("C:\4c\projeto\app\classes\SigCOMMBO.err") + CHR(13) + CHR(10)
ENDIF
lcOut = lcOut + "FORM  FXP=" + IIF(FILE("C:\4c\projeto\app\forms\operacionais\FormSigCOMM.fxp"), "SIM", "NAO") + ;
        " ERR=" + IIF(FILE("C:\4c\projeto\app\forms\operacionais\FormSigCOMM.err"), "SIM", "NAO") + CHR(13) + CHR(10)
IF FILE("C:\4c\projeto\app\forms\operacionais\FormSigCOMM.err")
    lcOut = lcOut + FILETOSTR("C:\4c\projeto\app\forms\operacionais\FormSigCOMM.err") + CHR(13) + CHR(10)
ENDIF

SET PROCEDURE TO C:\4c\projeto\app\utils\functions.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\utils\messages.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\utils\validators.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\dataaccess.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\businessbase.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\formbase.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\gridbase.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\SigCOMMBO.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\forms\operacionais\FormSigCOMM.prg ADDITIVE

*------------------------------------------------------------------------------
* 2. INSTANCIACAO
*------------------------------------------------------------------------------
lcOut = lcOut + CHR(13) + CHR(10) + "=== 2. CREATEOBJECT ===" + CHR(13) + CHR(10)
loF = .NULL.
TRY
    loF = CREATEOBJECT("FormSigCOMM")
CATCH TO loErr
    lcOut = lcOut + "EXCECAO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10)
ENDTRY
lcOut = lcOut + "VARTYPE(form) = " + VARTYPE(loF) + CHR(13) + CHR(10)

IF VARTYPE(loF) = "O"
    lcOut = lcOut + "BaseClass = [" + loF.BaseClass + "]  Caption = [" + loF.Caption + "]" + CHR(13) + CHR(10)
    lcOut = lcOut + "W x H     = " + TRANSFORM(loF.Width) + "x" + TRANSFORM(loF.Height) + CHR(13) + CHR(10)
    lcOut = lcOut + "BO        = " + VARTYPE(loF.this_oBusinessObject) + CHR(13) + CHR(10)

    *--------------------------------------------------------------------------
    * 3. CONTROLES (Fases 3-5)
    *--------------------------------------------------------------------------
    lcOut = lcOut + CHR(13) + CHR(10) + "=== 3. CONTROLES ===" + CHR(13) + CHR(10)
    lcOut = lcOut + "cnt_4c_Sombra      = " + IIF(PEMSTATUS(loF, "cnt_4c_Sombra", 5), "SIM", "NAO") + CHR(13) + CHR(10)
    lcOut = lcOut + "obj_4c_GetCommand  = " + IIF(PEMSTATUS(loF, "obj_4c_GetCommand", 5), "SIM", "NAO") + ;
            "  Visible=" + TRANSFORM(loF.obj_4c_GetCommand.Visible) + ;
            "  VARTYPE(.Value)=" + VARTYPE(loF.obj_4c_GetCommand.Value) + CHR(13) + CHR(10)
    lcOut = lcOut + "lbl_4c_LblCommand  = " + IIF(PEMSTATUS(loF, "lbl_4c_LblCommand", 5), "SIM", "NAO") + ;
            "  Visible=" + TRANSFORM(loF.lbl_4c_LblCommand.Visible) + CHR(13) + CHR(10)
    lcOut = lcOut + "obj_4c_LstCommand  = " + IIF(PEMSTATUS(loF, "obj_4c_LstCommand", 5), "SIM", "NAO") + ;
            "  Visible=" + TRANSFORM(loF.obj_4c_LstCommand.Visible) + ;
            "  RowSourceType=" + TRANSFORM(loF.obj_4c_LstCommand.RowSourceType) + CHR(13) + CHR(10)
    lcOut = lcOut + "cmd_4c_BtnSair     = " + IIF(PEMSTATUS(loF, "cmd_4c_BtnSair", 5), "SIM", "NAO") + ;
            "  Visible=" + TRANSFORM(loF.cmd_4c_BtnSair.Visible) + CHR(13) + CHR(10)

    *--------------------------------------------------------------------------
    * 4. BINDEVENT (Fase 6) - handler PROTECTED falharia em silencio no bind
    *--------------------------------------------------------------------------
    *-- AEVENTS tem DOIS argumentos (3 estoura "Too many arguments") e a
    *-- consulta eh pelo objeto de ORIGEM. Colunas: 1 = Logico, 2 = objeto
    *-- DELEGATE, 3 = nome do EVENTO de origem, 4 = nome do METODO delegate,
    *-- 5 = flags. A intuicao "col 2 = evento" erra por uma coluna.
    lcOut = lcOut + CHR(13) + CHR(10) + "=== 4. BINDEVENT (AEVENTS por objeto de ORIGEM) ===" + CHR(13) + CHR(10)
    lnN = AEVENTS(laEv, loF.obj_4c_GetCommand)
    lcOut = lcOut + "obj_4c_GetCommand : " + TRANSFORM(lnN) + " binding(s)" + CHR(13) + CHR(10)
    FOR lnI = 1 TO lnN
        lcOut = lcOut + "  evento=" + TRANSFORM(laEv[lnI, 3]) + "  metodo=" + TRANSFORM(laEv[lnI, 4]) + CHR(13) + CHR(10)
    ENDFOR
    lnN = AEVENTS(laEv, loF.obj_4c_LstCommand)
    lcOut = lcOut + "obj_4c_LstCommand : " + TRANSFORM(lnN) + " binding(s)" + CHR(13) + CHR(10)
    FOR lnI = 1 TO lnN
        lcOut = lcOut + "  evento=" + TRANSFORM(laEv[lnI, 3]) + "  metodo=" + TRANSFORM(laEv[lnI, 4]) + CHR(13) + CHR(10)
    ENDFOR
    lnN = AEVENTS(laEv, loF.cmd_4c_BtnSair)
    lcOut = lcOut + "cmd_4c_BtnSair    : " + TRANSFORM(lnN) + " binding(s)" + CHR(13) + CHR(10)
    FOR lnI = 1 TO lnN
        lcOut = lcOut + "  evento=" + TRANSFORM(laEv[lnI, 3]) + "  metodo=" + TRANSFORM(laEv[lnI, 4]) + CHR(13) + CHR(10)
    ENDFOR

    *-- Escopo dos metodos chamados de FORA da classe (regras #3 e #51):
    *-- 1 = Visible/Public. PEMSTATUS(.., 2) = Protected tem de dar .F.
    lcOut = lcOut + "escopo PROTECTED (tem de ser .F. em todos):" + CHR(13) + CHR(10)
    lcOut = lcOut + "  GetCommandKeyPress  = " + TRANSFORM(PEMSTATUS(loF, "GetCommandKeyPress", 2)) + CHR(13) + CHR(10)
    lcOut = lcOut + "  ValidarComando      = " + TRANSFORM(PEMSTATUS(loF, "ValidarComando", 2)) + CHR(13) + CHR(10)
    lcOut = lcOut + "  LstCommandClick     = " + TRANSFORM(PEMSTATUS(loF, "LstCommandClick", 2)) + CHR(13) + CHR(10)
    lcOut = lcOut + "  LstCommandDblClick  = " + TRANSFORM(PEMSTATUS(loF, "LstCommandDblClick", 2)) + CHR(13) + CHR(10)
    lcOut = lcOut + "  LstCommandKeyPress  = " + TRANSFORM(PEMSTATUS(loF, "LstCommandKeyPress", 2)) + CHR(13) + CHR(10)
    lcOut = lcOut + "  BtnSairClick        = " + TRANSFORM(PEMSTATUS(loF, "BtnSairClick", 2)) + CHR(13) + CHR(10)
    lcOut = lcOut + "  CarregarLista       = " + TRANSFORM(PEMSTATUS(loF, "CarregarLista", 2)) + CHR(13) + CHR(10)
    lcOut = lcOut + "escopo PROTECTED no BO (metodos que o form chama de fora):" + CHR(13) + CHR(10)
    lcOut = lcOut + "  ClassificarComando         = " + TRANSFORM(PEMSTATUS(loF.this_oBusinessObject, "ClassificarComando", 2)) + CHR(13) + CHR(10)
    lcOut = lcOut + "  ObterMensagemBloqueio      = " + TRANSFORM(PEMSTATUS(loF.this_oBusinessObject, "ObterMensagemBloqueio", 2)) + CHR(13) + CHR(10)
    lcOut = lcOut + "  ObterTituloMensagem        = " + TRANSFORM(PEMSTATUS(loF.this_oBusinessObject, "ObterTituloMensagem", 2)) + CHR(13) + CHR(10)
    lcOut = lcOut + "  MontarMensagemErroExecucao = " + TRANSFORM(PEMSTATUS(loF.this_oBusinessObject, "MontarMensagemErroExecucao", 2)) + CHR(13) + CHR(10)
    lcOut = lcOut + "  RegistrarComandoExecutado  = " + TRANSFORM(PEMSTATUS(loF.this_oBusinessObject, "RegistrarComandoExecutado", 2)) + CHR(13) + CHR(10)

    *--------------------------------------------------------------------------
    * 5. HANDLERS RODANDO
    *--------------------------------------------------------------------------
    lcOut = lcOut + CHR(13) + CHR(10) + "=== 5. HANDLERS ===" + CHR(13) + CHR(10)

    *-- 5a. ESC limpa o campo (legado: If nkeyCode = 27 / This.Value = [])
    loF.obj_4c_GetCommand.Value = "LIXO DIGITADO"
    TRY
        loF.GetCommandKeyPress(27, 0)
        lcOut = lcOut + "5a ESC  -> Value = [" + loF.obj_4c_GetCommand.Value + "] (esperado vazio)" + CHR(13) + CHR(10)
    CATCH TO loErr
        lcOut = lcOut + "5a EXCECAO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
                " PROC=" + loErr.Procedure + CHR(13) + CHR(10)
    ENDTRY

    *-- 5b. Classificacao dos 4 ramos do Do Case legado (so o BO, sem executar)
    lcOut = lcOut + "5b ClassificarComando:" + CHR(13) + CHR(10)
    lcOut = lcOut + "   [QUIT]            -> " + loF.this_oBusinessObject.ClassificarComando("QUIT") + CHR(13) + CHR(10)
    lcOut = lcOut + "   [CLOSE ALL EXTRA] -> " + loF.this_oBusinessObject.ClassificarComando("CLOSE ALL EXTRA") + CHR(13) + CHR(10)
    lcOut = lcOut + "   [CLEAR]           -> " + loF.this_oBusinessObject.ClassificarComando("CLEAR") + CHR(13) + CHR(10)
    lcOut = lcOut + "   [? 1+1]           -> " + loF.this_oBusinessObject.ClassificarComando("? 1+1") + CHR(13) + CHR(10)

    *-- 5c. caminho BLOQUEADO: avisa, NAO executa, e o campo eh limpo no fim
    loF.obj_4c_GetCommand.Value = "CLOSE ALL EXTRA"
    TRY
        loF.ValidarComando()
        lcOut = lcOut + "5c BLOQUEADO -> Value = [" + loF.obj_4c_GetCommand.Value + "]" + ;
                "  linhas na lista = " + TRANSFORM(loF.obj_4c_LstCommand.ListCount) + ;
                " (esperado 0: bloqueado nao entra no historico)" + CHR(13) + CHR(10)
    CATCH TO loErr
        lcOut = lcOut + "5c EXCECAO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
                " PROC=" + loErr.Procedure + CHR(13) + CHR(10)
    ENDTRY

    *-- 5d. CarregarLista: AddItem + ListIndex = ListCount + Visible (regra #21)
    TRY
        loF.CarregarLista("? 1+1")
        loF.CarregarLista("? DATE()")
        lcOut = lcOut + "5d CarregarLista -> ListCount = " + TRANSFORM(loF.obj_4c_LstCommand.ListCount) + ;
                "  ListIndex = " + TRANSFORM(loF.obj_4c_LstCommand.ListIndex) + ;
                "  Visible = " + TRANSFORM(loF.obj_4c_LstCommand.Visible) + CHR(13) + CHR(10)
        *-- chamada SEM argumento: so repinta (PCOUNT() guard - ALLTRIM(.F.) daria erro 11)
        loF.CarregarLista()
        lcOut = lcOut + "   sem argumento -> ListCount = " + TRANSFORM(loF.obj_4c_LstCommand.ListCount) + ;
                " (esperado 2: nao acrescenta linha)" + CHR(13) + CHR(10)
    CATCH TO loErr
        lcOut = lcOut + "5d EXCECAO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
                " PROC=" + loErr.Procedure + CHR(13) + CHR(10)
    ENDTRY

    *-- 5e. selecao na lista devolve o texto ao campo (legado: lstCommand.Click)
    loF.obj_4c_GetCommand.Value = ""
    TRY
        loF.obj_4c_LstCommand.ListIndex = 1
        loF.LstCommandClick()
        lcOut = lcOut + "5e Click(item 1) -> Value = [" + loF.obj_4c_GetCommand.Value + "]" + CHR(13) + CHR(10)
    CATCH TO loErr
        lcOut = lcOut + "5e EXCECAO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
                " PROC=" + loErr.Procedure + CHR(13) + CHR(10)
    ENDTRY

    *-- 5f. Enter na lista delega para o Click (legado: KeyPress -> This.Click())
    loF.obj_4c_GetCommand.Value = ""
    TRY
        loF.obj_4c_LstCommand.ListIndex = 2
        loF.LstCommandKeyPress(13, 0)
        lcOut = lcOut + "5f KeyPress(13) -> Value = [" + loF.obj_4c_GetCommand.Value + "]" + CHR(13) + CHR(10)
        loF.obj_4c_GetCommand.Value = ""
        loF.LstCommandDblClick()
        lcOut = lcOut + "   DblClick     -> Value = [" + loF.obj_4c_GetCommand.Value + "]" + CHR(13) + CHR(10)
    CATCH TO loErr
        lcOut = lcOut + "5f EXCECAO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
                " PROC=" + loErr.Procedure + CHR(13) + CHR(10)
    ENDTRY

    *-- 5g. BtnSairClick fecha (por ultimo: destroi o objeto)
    TRY
        loF.BtnSairClick()
        lcOut = lcOut + "5g BtnSairClick -> VARTYPE(form) = " + VARTYPE(loF) + CHR(13) + CHR(10)
    CATCH TO loErr
        lcOut = lcOut + "5g EXCECAO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
                " PROC=" + loErr.Procedure + CHR(13) + CHR(10)
    ENDTRY
ENDIF

lcOut = lcOut + CHR(13) + CHR(10) + "=== DIALOGOS SUPRIMIDOS (modo teste) ===" + CHR(13) + CHR(10)
IF FILE(gc_4c_ArquivoErroTeste)
    lcOut = lcOut + FILETOSTR(gc_4c_ArquivoErroTeste) + CHR(13) + CHR(10)
ELSE
    lcOut = lcOut + "(nenhum)" + CHR(13) + CHR(10)
ENDIF

lcOut = lcOut + CHR(13) + CHR(10) + "FIM" + CHR(13) + CHR(10)
STRTOFILE(lcOut, lcSaida)
QUIT
