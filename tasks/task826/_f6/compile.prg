SET SAFETY OFF
SET RESOURCE OFF
LOCAL lcPrg, lcFxp, lcErr, lcOut
lcPrg = "C:\4c\projeto\app\forms\relatorios\FormSigReLcq.prg"
lcFxp = "C:\4c\projeto\app\forms\relatorios\FormSigReLcq.fxp"
lcErr = "C:\4c\projeto\app\forms\relatorios\FormSigReLcq.err"
IF FILE(lcFxp)
    ERASE (lcFxp)
ENDIF
IF FILE(lcErr)
    ERASE (lcErr)
ENDIF
COMPILE (lcPrg)
lcOut = "FXP=" + IIF(FILE(lcFxp), "SIM", "NAO") + " ERR=" + IIF(FILE(lcErr), "SIM", "NAO") + CHR(13) + CHR(10)
IF FILE(lcFxp)
    lcOut = lcOut + "FXP_TS=" + TTOC(FDATE(lcFxp, 1)) + CHR(13) + CHR(10)
ENDIF
IF FILE(lcErr)
    lcOut = lcOut + FILETOSTR(lcErr)
ENDIF
= STRTOFILE(lcOut, "C:\4c\tasks\task826\_f6\compile.txt")
QUIT
