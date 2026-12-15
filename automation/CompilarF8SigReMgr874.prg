SET SAFETY OFF
SET RESOURCE OFF
LOCAL lcErr, lcPrg, lcFxp, lcErrFile, lcOut
lcPrg     = "C:\4c\projeto\app\forms\relatorios\FormSIGREMGR.prg"
lcFxp     = "C:\4c\projeto\app\forms\relatorios\FormSIGREMGR.fxp"
lcErrFile = "C:\4c\projeto\app\forms\relatorios\FormSIGREMGR.err"
IF FILE(lcFxp)
    DELETE FILE (lcFxp)
ENDIF
IF FILE(lcErrFile)
    DELETE FILE (lcErrFile)
ENDIF
COMPILE (lcPrg)
lcErr = "OK"
IF FILE(lcErrFile)
    lcErr = FILETOSTR(lcErrFile)
ENDIF
lcOut = "FORM_FXP=" + IIF(FILE(lcFxp), "SIM", "NAO") + CHR(13) + CHR(10) + ;
        "FORM_ERR=" + lcErr + CHR(13) + CHR(10)

lcPrg     = "C:\4c\projeto\app\classes\SIGREMGRBO.prg"
lcFxp     = "C:\4c\projeto\app\classes\SIGREMGRBO.fxp"
lcErrFile = "C:\4c\projeto\app\classes\SIGREMGRBO.err"
IF FILE(lcFxp)
    DELETE FILE (lcFxp)
ENDIF
IF FILE(lcErrFile)
    DELETE FILE (lcErrFile)
ENDIF
COMPILE (lcPrg)
lcErr = "OK"
IF FILE(lcErrFile)
    lcErr = FILETOSTR(lcErrFile)
ENDIF
lcOut = lcOut + "BO_FXP=" + IIF(FILE(lcFxp), "SIM", "NAO") + CHR(13) + CHR(10) + ;
        "BO_ERR=" + lcErr + CHR(13) + CHR(10)

lcPrg     = "C:\4c\projeto\app\menu\menu.prg"
lcFxp     = "C:\4c\projeto\app\menu\menu.fxp"
lcErrFile = "C:\4c\projeto\app\menu\menu.err"
IF FILE(lcFxp)
    DELETE FILE (lcFxp)
ENDIF
IF FILE(lcErrFile)
    DELETE FILE (lcErrFile)
ENDIF
COMPILE (lcPrg)
lcErr = "OK"
IF FILE(lcErrFile)
    lcErr = FILETOSTR(lcErrFile)
ENDIF
lcOut = lcOut + "MENU_FXP=" + IIF(FILE(lcFxp), "SIM", "NAO") + CHR(13) + CHR(10) + ;
        "MENU_ERR=" + lcErr

STRTOFILE(lcOut, "C:\4c\automation\res_f8_sigremgr874.txt")
QUIT
