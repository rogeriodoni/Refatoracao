SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
LOCAL lcArq, lcErr
lcArq = "C:\4c\projeto\app\forms\operacionais\Formsigmdsen.prg"
lcErr = "C:\4c\automation\_erros_f7_866.txt"
IF FILE(lcErr)
    DELETE FILE (lcErr)
ENDIF
COMPILE (lcArq) ENCRYPT NODEBUG
IF FILE("C:\4c\projeto\app\forms\operacionais\Formsigmdsen.err")
    STRTOFILE(FILETOSTR("C:\4c\projeto\app\forms\operacionais\Formsigmdsen.err"), lcErr)
ELSE
    STRTOFILE("SEM ERROS", lcErr)
ENDIF
STRTOFILE(IIF(FILE("C:\4c\projeto\app\forms\operacionais\Formsigmdsen.fxp"), "FXP OK", "FXP AUSENTE"), "C:\4c\automation\_fxp_f7_866.txt")
QUIT
