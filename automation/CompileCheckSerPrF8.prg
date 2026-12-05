SET SAFETY OFF
SET RESOURCE OFF
LOCAL lcForm, lcBO, lcOut, lcFxpF, lcFxpB, lcErrF, lcErrB
lcForm = "C:\4c\projeto\app\forms\operacionais\FormSigSerPr.prg"
lcBO   = "C:\4c\projeto\app\classes\SigSerPrBO.prg"
lcFxpF = "C:\4c\projeto\app\forms\operacionais\FormSigSerPr.fxp"
lcFxpB = "C:\4c\projeto\app\classes\SigSerPrBO.fxp"
lcErrF = "C:\4c\projeto\app\forms\operacionais\FormSigSerPr.err"
lcErrB = "C:\4c\projeto\app\classes\SigSerPrBO.err"
COMPILE (lcForm)
COMPILE (lcBO)
lcOut = "FORM  FXP=" + IIF(FILE(lcFxpF),"SIM","NAO") + " ERR=" + IIF(FILE(lcErrF),"SIM","NAO") + CHR(13)+CHR(10)
IF FILE(lcErrF)
   lcOut = lcOut + "--- ERR FORM ---" + CHR(13)+CHR(10) + FILETOSTR(lcErrF) + CHR(13)+CHR(10)
ENDIF
lcOut = lcOut + "BO    FXP=" + IIF(FILE(lcFxpB),"SIM","NAO") + " ERR=" + IIF(FILE(lcErrB),"SIM","NAO") + CHR(13)+CHR(10)
IF FILE(lcErrB)
   lcOut = lcOut + "--- ERR BO ---" + CHR(13)+CHR(10) + FILETOSTR(lcErrB) + CHR(13)+CHR(10)
ENDIF
STRTOFILE(lcOut, "C:\4c\automation\compile_serpr_f8.txt")
QUIT
