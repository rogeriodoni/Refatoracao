SET SAFETY OFF
SET RESOURCE OFF
LOCAL lcOut, lcF, lcB
lcF = "C:\4c\projeto\app\forms\relatorios\Formsigremre.prg"
lcB = "C:\4c\projeto\app\classes\sigremreBO.prg"
COMPILE (lcF)
COMPILE (lcB)
lcOut = "FORM_FXP=" + IIF(FILE("C:\4c\projeto\app\forms\relatorios\Formsigremre.fxp"), "SIM", "NAO") + CHR(13) + CHR(10)
lcOut = lcOut + "FORM_ERR=" + IIF(FILE("C:\4c\projeto\app\forms\relatorios\Formsigremre.err"), "SIM", "NAO") + CHR(13) + CHR(10)
IF FILE("C:\4c\projeto\app\forms\relatorios\Formsigremre.err")
    lcOut = lcOut + FILETOSTR("C:\4c\projeto\app\forms\relatorios\Formsigremre.err") + CHR(13) + CHR(10)
ENDIF
lcOut = lcOut + "BO_FXP=" + IIF(FILE("C:\4c\projeto\app\classes\sigremreBO.fxp"), "SIM", "NAO") + CHR(13) + CHR(10)
lcOut = lcOut + "BO_ERR=" + IIF(FILE("C:\4c\projeto\app\classes\sigremreBO.err"), "SIM", "NAO") + CHR(13) + CHR(10)
IF FILE("C:\4c\projeto\app\classes\sigremreBO.err")
    lcOut = lcOut + FILETOSTR("C:\4c\projeto\app\classes\sigremreBO.err") + CHR(13) + CHR(10)
ENDIF
STRTOFILE(lcOut, "C:\4c\tmp\f6_827\compila.txt")
QUIT
