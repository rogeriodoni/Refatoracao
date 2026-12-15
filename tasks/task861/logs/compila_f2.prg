SET SAFETY OFF
SET RESOURCE OFF
LOCAL lcPrg, lcFxp, lcErr, lcOut
lcPrg = "C:\4c\projeto\app\classes\SigNfcCtBO.prg"
lcFxp = "C:\4c\projeto\app\classes\SigNfcCtBO.fxp"
lcErr = "C:\4c\projeto\app\classes\SigNfcCtBO.err"
IF FILE(lcFxp)
    ERASE (lcFxp)
ENDIF
IF FILE(lcErr)
    ERASE (lcErr)
ENDIF
COMPILE (lcPrg)
lcOut = "FXP=" + IIF(FILE(lcFxp), "SIM", "NAO") + " ERR=" + IIF(FILE(lcErr), "SIM", "NAO") + CHR(13) + CHR(10)
IF FILE(lcErr)
    lcOut = lcOut + FILETOSTR(lcErr)
ENDIF
STRTOFILE(lcOut, "C:\4c\tasks\task861\logs\compila_f2.txt")
QUIT
