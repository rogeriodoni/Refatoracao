SET SAFETY OFF
SET RESOURCE OFF

LOCAL lcBO, lcFO, lcOut

lcBO = "C:\4c\projeto\app\classes\SigMdMllBO.prg"
lcFO = "C:\4c\projeto\app\forms\cadastros\FormSigMdMll.prg"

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

COMPILE (lcBO)
COMPILE (lcFO)

lcOut = "BO.FXP="   + TRANSFORM(FILE("C:\4c\projeto\app\classes\SigMdMllBO.FXP")) + ;
        " BO.ERR="  + TRANSFORM(FILE("C:\4c\projeto\app\classes\SigMdMllBO.ERR")) + ;
        " FORM.FXP="+ TRANSFORM(FILE("C:\4c\projeto\app\forms\cadastros\FormSigMdMll.FXP")) + ;
        " FORM.ERR="+ TRANSFORM(FILE("C:\4c\projeto\app\forms\cadastros\FormSigMdMll.ERR")) + CHR(13) + CHR(10)

IF FILE("C:\4c\projeto\app\classes\SigMdMllBO.ERR")
    lcOut = lcOut + "--- BO.ERR ---" + CHR(13) + CHR(10) + FILETOSTR("C:\4c\projeto\app\classes\SigMdMllBO.ERR")
ENDIF
IF FILE("C:\4c\projeto\app\forms\cadastros\FormSigMdMll.ERR")
    lcOut = lcOut + "--- FORM.ERR ---" + CHR(13) + CHR(10) + FILETOSTR("C:\4c\projeto\app\forms\cadastros\FormSigMdMll.ERR")
ENDIF

STRTOFILE(lcOut, "C:\4c\automation\compile_check_857_f6.txt")
QUIT
