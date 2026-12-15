SET SAFETY OFF
SET RESOURCE OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gb_4c_ValidandoUI, gnConnHandle
LOCAL lcOut, lcCk, loForm, lnI, loC, lcR

lcCk  = "C:\4c\automation\_probe866f6_ck.txt"
lcOut = "C:\4c\automation\_probe866f6_out.txt"
STRTOFILE("CK1 inicio" + CHR(13) + CHR(10), lcCk)

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()
STRTOFILE("CK2 ambiente ok" + CHR(13) + CHR(10), lcCk, .T.)

gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\_probe866f6_dialogs.txt"
gb_4c_ValidandoUI      = .F.
gnConnHandle           = 0

GarantirClasse("Formsigmdsen")
STRTOFILE("CK3 GarantirClasse ok" + CHR(13) + CHR(10), lcCk, .T.)

loForm = CREATEOBJECT("Formsigmdsen")
STRTOFILE("CK4 CREATEOBJECT VARTYPE=" + VARTYPE(loForm) + CHR(13) + CHR(10), lcCk, .T.)

lcR = "VARTYPE(loForm)=" + VARTYPE(loForm) + CHR(13) + CHR(10)

IF VARTYPE(loForm) = "O"
    lcR = lcR + "Caption=[" + loForm.Caption + "] WxH=" + TRANSFORM(loForm.Width) + ;
          "x" + TRANSFORM(loForm.Height) + " ControlCount=" + ;
          TRANSFORM(loForm.ControlCount) + CHR(13) + CHR(10)
    lcR = lcR + "--- controles (ordem de AddObject = ordem de TAB) ---" + CHR(13) + CHR(10)
    FOR lnI = 1 TO loForm.ControlCount
        loC = loForm.Controls(lnI)
        lcR = lcR + PADR(TRANSFORM(lnI), 3) + PADR(loC.Name, 20) + PADR(loC.BaseClass, 14) + ;
              "T=" + PADL(TRANSFORM(loC.Top), 4) + " L=" + PADL(TRANSFORM(loC.Left), 4) + ;
              " W=" + PADL(TRANSFORM(loC.Width), 4) + " H=" + PADL(TRANSFORM(loC.Height), 4) + ;
              " Vis=" + IIF(loC.Visible, "T", "F") + ;
              IIF(PEMSTATUS(loC, "Enabled", 5), " Ena=" + IIF(loC.Enabled, "T", "F"), "") + ;
              CHR(13) + CHR(10)
    ENDFOR

    lcR = lcR + "--- classe dos campos de senha nova ---" + CHR(13) + CHR(10)
    lcR = lcR + "NSENHA1 Class=[" + loForm.txt_4c_NSENHA1.Class + "] Base=[" + ;
          loForm.txt_4c_NSENHA1.BaseClass + "] PwdChar=[" + loForm.txt_4c_NSENHA1.PasswordChar + ;
          "] MaxLen=" + TRANSFORM(loForm.txt_4c_NSENHA1.MaxLength) + ;
          " Mask=[" + loForm.txt_4c_NSENHA1.InputMask + "]" + ;
          " DisBack=" + TRANSFORM(loForm.txt_4c_NSENHA1.DisabledBackColor) + ;
          " DisFore=" + TRANSFORM(loForm.txt_4c_NSENHA1.DisabledForeColor) + CHR(13) + CHR(10)
    lcR = lcR + "NSENHA2 Class=[" + loForm.txt_4c_NSENHA2.Class + "] PwdChar=[" + ;
          loForm.txt_4c_NSENHA2.PasswordChar + "] MaxLen=" + ;
          TRANSFORM(loForm.txt_4c_NSENHA2.MaxLength) + CHR(13) + CHR(10)

    lcR = lcR + "--- labels: texto cabe na caixa? (Comic Sans MS 12 bold) ---" + CHR(13) + CHR(10)
    FOR lnI = 3 TO 4
        loC = EVALUATE("loForm.lbl_4c_Label" + TRANSFORM(lnI))
        lcR = lcR + "Label" + TRANSFORM(lnI) + " [" + ALLTRIM(loC.Caption) + "] Left=" + ;
              TRANSFORM(loC.Left) + " Width=" + TRANSFORM(loC.Width) + ;
              " TXTWIDTH*FONTMETRIC(6)=" + ;
              TRANSFORM(ROUND(TXTWIDTH(ALLTRIM(loC.Caption), "Comic Sans MS", 12, "B") * ;
                  FONTMETRIC(6, "Comic Sans MS", 12, "B"), 0)) + ;
              " AutoSize=" + IIF(loC.AutoSize, "T", "F") + ;
              " Align=" + TRANSFORM(loC.Alignment) + CHR(13) + CHR(10)
    ENDFOR

    lcR = lcR + "--- CommandGroup de saida ---" + CHR(13) + CHR(10)
    lcR = lcR + "cmg_4c_Saida ButtonCount=" + TRANSFORM(loForm.cmg_4c_Saida.ButtonCount) + ;
          " AutoSize=" + IIF(loForm.cmg_4c_Saida.AutoSize, "T", "F") + ;
          " WxH=" + TRANSFORM(loForm.cmg_4c_Saida.Width) + "x" + ;
          TRANSFORM(loForm.cmg_4c_Saida.Height) + CHR(13) + CHR(10)
    FOR lnI = 1 TO loForm.cmg_4c_Saida.ButtonCount
        loC = loForm.cmg_4c_Saida.Buttons(lnI)
        lcR = lcR + "  Buttons(" + TRANSFORM(lnI) + ") Name=" + PADR(loC.Name, 10) + ;
              " Cap=[" + loC.Caption + "] T=" + TRANSFORM(loC.Top) + " L=" + ;
              TRANSFORM(loC.Left) + " W=" + TRANSFORM(loC.Width) + " H=" + ;
              TRANSFORM(loC.Height) + " Ena=" + IIF(loC.Enabled, "T", "F") + ;
              " Cancel=" + IIF(loC.Cancel, "T", "F") + ;
              " FILE(Pic)=" + IIF(FILE(loC.Picture), "T", "F") + CHR(13) + CHR(10)
    ENDFOR

    lcR = lcR + "--- funil AplicarEstadoSenhaConferida ---" + CHR(13) + CHR(10)
    lcR = lcR + "antes  : N1=" + IIF(loForm.txt_4c_NSENHA1.Enabled, "T", "F") + ;
          " N2=" + IIF(loForm.txt_4c_NSENHA2.Enabled, "T", "F") + ;
          " OK=" + IIF(loForm.cmg_4c_Saida.Buttons(1).Enabled, "T", "F") + ;
          " Cancel=" + IIF(loForm.cmg_4c_Saida.Buttons(2).Enabled, "T", "F") + CHR(13) + CHR(10)
    loForm.AplicarEstadoSenhaConferida(.T.)
    lcR = lcR + "libera : N1=" + IIF(loForm.txt_4c_NSENHA1.Enabled, "T", "F") + ;
          " N2=" + IIF(loForm.txt_4c_NSENHA2.Enabled, "T", "F") + ;
          " OK=" + IIF(loForm.cmg_4c_Saida.Buttons(1).Enabled, "T", "F") + ;
          " Cancel=" + IIF(loForm.cmg_4c_Saida.Buttons(2).Enabled, "T", "F") + CHR(13) + CHR(10)
    loForm.AplicarEstadoSenhaConferida(.F.)
    lcR = lcR + "fecha  : N1=" + IIF(loForm.txt_4c_NSENHA1.Enabled, "T", "F") + ;
          " N2=" + IIF(loForm.txt_4c_NSENHA2.Enabled, "T", "F") + ;
          " OK=" + IIF(loForm.cmg_4c_Saida.Buttons(1).Enabled, "T", "F") + ;
          " Cancel=" + IIF(loForm.cmg_4c_Saida.Buttons(2).Enabled, "T", "F") + CHR(13) + CHR(10)

    lcR = lcR + "--- escopo dos metodos chamados de FORA ---" + CHR(13) + CHR(10)
    lcR = lcR + "ValidarEntradaNovaSenha  exists=" + ;
          IIF(PEMSTATUS(loForm, "ValidarEntradaNovaSenha", 5), "T", "F") + ;
          " protected=" + IIF(PEMSTATUS(loForm, "ValidarEntradaNovaSenha", 2), "T", "F") + CHR(13) + CHR(10)
    lcR = lcR + "AplicarEstadoSenhaConferida protected=" + ;
          IIF(PEMSTATUS(loForm, "AplicarEstadoSenhaConferida", 2), "T", "F") + CHR(13) + CHR(10)

    lcR = lcR + "--- When: chamada direta do delegate ---" + CHR(13) + CHR(10)
    lcR = lcR + "ValidarEntradaNovaSenha() sem senha conferida = " + ;
          IIF(loForm.ValidarEntradaNovaSenha(), "T (libera)", "F (barra)") + CHR(13) + CHR(10)

    loForm.Release()
    STRTOFILE("CK5 Release ok" + CHR(13) + CHR(10), lcCk, .T.)
ENDIF

STRTOFILE(lcR, lcOut)
STRTOFILE("CK6 fim" + CHR(13) + CHR(10), lcCk, .T.)
QUIT
