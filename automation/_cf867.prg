SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
LOCAL lcArq, lcErr
lcArq = "C:\4c\projeto\app\forms\relatorios\FormSIGRELCL.prg"
lcErr = "C:\4c\projeto\app\forms\relatorios\FormSIGRELCL.err"
IF FILE(lcErr)
    ERASE (lcErr)
ENDIF
COMPILE (lcArq)
IF FILE(lcErr)
    STRTOFILE("ERROS:" + CHR(13) + CHR(10) + FILETOSTR(lcErr), "C:\4c\automation\_cf867_result.txt")
ELSE
    STRTOFILE("SEM ERROS. FXP=" + IIF(FILE(STRTRAN(lcArq,".prg",".fxp")), "OK", "AUSENTE"), "C:\4c\automation\_cf867_result.txt")
ENDIF
QUIT
