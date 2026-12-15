SET SAFETY OFF
SET RESOURCE OFF
ON ERROR STRTOFILE("ERRO VFP: " + MESSAGE() + " Linha: " + TRANSFORM(LINENO()), "C:\4c\automation\compile_check_857_f7.txt", 1)

LOCAL lcBO, lcFO, lcNeg, lcOut

STRTOFILE("SMOKE_OK", "C:\4c\automation\compile_check_857_f7.txt")

lcBO  = "C:\4c\projeto\app\classes\SigMdMllBO.prg"
lcFO  = "C:\4c\projeto\app\forms\cadastros\FormSigMdMll.prg"
lcNeg = "C:\4c\automation\NegControl857F7.prg"

IF FILE("C:\4c\projeto\app\classes\SigMdMllBO.FXP")
    DELETE FILE "C:\4c\projeto\app\classes\SigMdMllBO.FXP"
ENDIF
IF FILE("C:\4c\projeto\app\classes\SigMdMllBO.ERR")
    DELETE FILE "C:\4c\projeto\app\classes\SigMdMllBO.ERR"
ENDIF
IF FILE("C:\4c\projeto\app\forms\cadastros\FormSigMdMll.FXP")
    DELETE FILE "C:\4c\projeto\app\forms\cadastros\FormSigMdMll.FXP"
ENDIF
IF FILE("C:\4c\projeto\app\forms\cadastros\FormSigMdMll.ERR")
    DELETE FILE "C:\4c\projeto\app\forms\cadastros\FormSigMdMll.ERR"
ENDIF
IF FILE("C:\4c\automation\NegControl857F7.FXP")
    DELETE FILE "C:\4c\automation\NegControl857F7.FXP"
ENDIF
IF FILE("C:\4c\automation\NegControl857F7.ERR")
    DELETE FILE "C:\4c\automation\NegControl857F7.ERR"
ENDIF

COMPILE (lcBO)
COMPILE (lcFO)
COMPILE (lcNeg)

lcOut = "SMOKE=OK" + CHR(13) + CHR(10) + ;
        "BO.FXP="    + TRANSFORM(FILE("C:\4c\projeto\app\classes\SigMdMllBO.FXP")) + ;
        " BO.ERR="   + TRANSFORM(FILE("C:\4c\projeto\app\classes\SigMdMllBO.ERR")) + CHR(13) + CHR(10) + ;
        "FORM.FXP="  + TRANSFORM(FILE("C:\4c\projeto\app\forms\cadastros\FormSigMdMll.FXP")) + ;
        " FORM.ERR=" + TRANSFORM(FILE("C:\4c\projeto\app\forms\cadastros\FormSigMdMll.ERR")) + CHR(13) + CHR(10) + ;
        "NEG.FXP="   + TRANSFORM(FILE("C:\4c\automation\NegControl857F7.FXP")) + ;
        " NEG.ERR="  + TRANSFORM(FILE("C:\4c\automation\NegControl857F7.ERR")) + CHR(13) + CHR(10)

IF FILE("C:\4c\projeto\app\classes\SigMdMllBO.ERR")
    lcOut = lcOut + "--- BO.ERR ---" + CHR(13) + CHR(10) + FILETOSTR("C:\4c\projeto\app\classes\SigMdMllBO.ERR") + CHR(13) + CHR(10)
ENDIF
IF FILE("C:\4c\projeto\app\forms\cadastros\FormSigMdMll.ERR")
    lcOut = lcOut + "--- FORM.ERR ---" + CHR(13) + CHR(10) + FILETOSTR("C:\4c\projeto\app\forms\cadastros\FormSigMdMll.ERR") + CHR(13) + CHR(10)
ENDIF
IF FILE("C:\4c\automation\NegControl857F7.ERR")
    lcOut = lcOut + "--- NEG.ERR (esperado presente) ---" + CHR(13) + CHR(10) + FILETOSTR("C:\4c\automation\NegControl857F7.ERR") + CHR(13) + CHR(10)
ENDIF

STRTOFILE(lcOut, "C:\4c\automation\compile_check_857_f7.txt")
QUIT
