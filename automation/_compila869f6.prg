SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
LOCAL lcLog, lcBO, lcForm
lcLog  = "C:\4c\automation\_compila869f6.log"
lcBO   = "C:\4c\projeto\app\classes\SigReLecBO.prg"
lcForm = "C:\4c\projeto\app\forms\operacionais\FormSigReLec.prg"

IF FILE(FORCEEXT(lcBO,   "fxp"))
    DELETE FILE (FORCEEXT(lcBO,   "fxp"))
ENDIF
IF FILE(FORCEEXT(lcForm, "fxp"))
    DELETE FILE (FORCEEXT(lcForm, "fxp"))
ENDIF
IF FILE("C:\4c\projeto\app\classes\SigReLecBO.err")
    DELETE FILE "C:\4c\projeto\app\classes\SigReLecBO.err"
ENDIF
IF FILE("C:\4c\projeto\app\forms\operacionais\FormSigReLec.err")
    DELETE FILE "C:\4c\projeto\app\forms\operacionais\FormSigReLec.err"
ENDIF

COMPILE (lcBO)
COMPILE (lcForm)

LOCAL lcSaida
lcSaida = "BO  FXP: "   + IIF(FILE(FORCEEXT(lcBO,  "fxp")), "SIM", "NAO") + CHR(13) + CHR(10) + ;
          "FORM FXP: "  + IIF(FILE(FORCEEXT(lcForm,"fxp")), "SIM", "NAO") + CHR(13) + CHR(10)

IF FILE("C:\4c\projeto\app\classes\SigReLecBO.err")
    lcSaida = lcSaida + "--- ERR BO ---" + CHR(13) + CHR(10) + ;
              FILETOSTR("C:\4c\projeto\app\classes\SigReLecBO.err") + CHR(13) + CHR(10)
ENDIF
IF FILE("C:\4c\projeto\app\forms\operacionais\FormSigReLec.err")
    lcSaida = lcSaida + "--- ERR FORM ---" + CHR(13) + CHR(10) + ;
              FILETOSTR("C:\4c\projeto\app\forms\operacionais\FormSigReLec.err") + CHR(13) + CHR(10)
ENDIF

STRTOFILE(lcSaida, lcLog)
QUIT
