SET SAFETY OFF
SET RESOURCE OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gb_4c_ValidandoUI, gnConnHandle
PUBLIC gcCkFile
LOCAL loForm, lnI, lcM, lnQtd, lcDlg

gcCkFile = "C:\4c\automation\_probe866f7b_ck.txt"
lcDlg    = "C:\4c\automation\_probe866f7b_dialogs.txt"
STRTOFILE("CK inicio" + CHR(13) + CHR(10), gcCkFile)
IF FILE(lcDlg)
    DELETE FILE (lcDlg)
ENDIF

ON ERROR DO pCk WITH "ON-ERROR " + TRANSFORM(ERROR()) + " " + MESSAGE() + " LN=" + TRANSFORM(LINENO()) + " PROG=" + PROGRAM()

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()
DO pCk WITH "ambiente"

gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = lcDlg
gb_4c_ValidandoUI      = .F.
gnConnHandle           = 0

GarantirClasse("Formsigmdsen")
loForm = CREATEOBJECT("Formsigmdsen")
DO pCk WITH "CREATEOBJECT VARTYPE=" + VARTYPE(loForm)

IF VARTYPE(loForm) = "O"
    FOR lnI = 1 TO 6
        lcM = ICASE(lnI = 1, "BtnConfirmarClick", ;
                    lnI = 2, "BtnCancelarClick", ;
                    lnI = 3, "FormParaBO", ;
                    lnI = 4, "TratarRecusaGravacao", ;
                    lnI = 5, "FecharDialogo", ;
                            "ConfigurarEventosBotoesAcao")
        DO pCk WITH "metodo " + PADR(lcM, 30) + " existe=" + ;
            IIF(PEMSTATUS(loForm, lcM, 5), "T", "F") + " protected=" + ;
            IIF(PEMSTATUS(loForm, lcM, 2), "T", "F")
    ENDFOR
    DO pCk WITH "fim metodos"

    LOCAL ARRAY laEv[1, 5]
    FOR lnI = 1 TO loForm.cmg_4c_Saida.ButtonCount
        lnQtd = AEVENTS(laEv, loForm.cmg_4c_Saida.Buttons(lnI))
        DO pCk WITH "Buttons(" + TRANSFORM(lnI) + ") bindings=" + TRANSFORM(lnQtd) + ;
            IIF(lnQtd > 0, " ev=" + TRANSFORM(laEv[1, 2]) + " delegate=" + TRANSFORM(laEv[1, 4]), "")
    ENDFOR
    lnQtd = AEVENTS(laEv, loForm.cmg_4c_Saida)
    DO pCk WITH "grupo bindings=" + TRANSFORM(lnQtd)

    loForm.AplicarEstadoSenhaConferida(.T.)
    DO pCk WITH "libera ok"

    loForm.txt_4c_USUARIO.Value = "TESTE"
    loForm.txt_4c_SENHA.Value   = "SENHAVELHA"
    loForm.txt_4c_NSENHA1.Value = "NOVA123456"
    loForm.txt_4c_NSENHA2.Value = "NOVA123456"
    DO pCk WITH "campos preenchidos"

    DO pCk WITH "FormParaBO()=" + IIF(loForm.FormParaBO(), "T", "F")
    DO pCk WITH "BO N1=[" + loForm.this_oBusinessObject.this_cSenhaNova1 + "] N2=[" + ;
        loForm.this_oBusinessObject.this_cSenhaNova2 + "] Dig=[" + ;
        loForm.this_oBusinessObject.this_cSenhaDigitada + "] Usu=[" + ;
        ALLTRIM(loForm.this_oBusinessObject.this_cUsuario) + "] Conf=" + ;
        IIF(loForm.this_oBusinessObject.this_lSenhaConferida, "T", "F") + " UsuOk=" + ;
        IIF(loForm.this_oBusinessObject.this_lUsuarioValido, "T", "F")

    DO pCk WITH "antes BtnConfirmarClick"
    loForm.BtnConfirmarClick()
    DO pCk WITH "apos BtnConfirmarClick VARTYPE=" + VARTYPE(loForm)

    IF VARTYPE(loForm) = "O"
        DO pCk WITH "N1=[" + loForm.txt_4c_NSENHA1.Value + "] N2=[" + ;
            loForm.txt_4c_NSENHA2.Value + "] N1.Ena=" + ;
            IIF(loForm.txt_4c_NSENHA1.Enabled, "T", "F") + " OK.Ena=" + ;
            IIF(loForm.cmg_4c_Saida.Buttons(1).Enabled, "T", "F") + " Msg=[" + ;
            ALLTRIM(loForm.this_oBusinessObject.this_cMensagemErro) + "] ErrExib=" + ;
            IIF(loForm.this_oBusinessObject.this_lErroExibido, "T", "F") + " Foco=[" + ;
            ALLTRIM(loForm.this_oBusinessObject.this_cCampoFoco) + "]"

        loForm.this_cTipo1 = "1"
        DO pCk WITH "antes BtnCancelarClick"
        loForm.BtnCancelarClick()
        DO pCk WITH "apos BtnCancelarClick VARTYPE=" + VARTYPE(loForm)
    ENDIF
ENDIF

DO pCk WITH "dialogs=[" + IIF(FILE(lcDlg), STRTRAN(STRTRAN(FILETOSTR(lcDlg), CHR(13), " "), CHR(10), " "), "nenhum") + "]"
DO pCk WITH "FIM"
QUIT

PROCEDURE pCk(pcTexto)
    STRTOFILE(pcTexto + CHR(13) + CHR(10), gcCkFile, .T.)
ENDPROC
