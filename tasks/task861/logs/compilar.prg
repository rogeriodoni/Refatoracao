SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
LOCAL loc_cLog, loc_cErr
loc_cLog = "C:\4c\tasks\task861\logs\compilacao.txt"
loc_cErr = "C:\4c\tasks\task861\logs\compilacao_erros.txt"
STRTOFILE("", loc_cErr)
SET ALTERNATE TO (loc_cLog)
SET ALTERNATE ON

COMPILE C:\4c\projeto\app\classes\SigNfcCtBO.prg
COMPILE C:\4c\projeto\app\forms\operacionais\FormSigNfcCt.prg
COMPILE C:\4c\projeto\app\menu\menu.prg

SET ALTERNATE OFF
SET ALTERNATE TO

LOCAL loc_cTxt
loc_cTxt = ""
IF FILE("C:\4c\projeto\app\classes\SigNfcCtBO.err")
    loc_cTxt = loc_cTxt + "=== SigNfcCtBO.err ===" + CHR(13) + CHR(10) + FILETOSTR("C:\4c\projeto\app\classes\SigNfcCtBO.err") + CHR(13) + CHR(10)
ENDIF
IF FILE("C:\4c\projeto\app\forms\operacionais\FormSigNfcCt.err")
    loc_cTxt = loc_cTxt + "=== FormSigNfcCt.err ===" + CHR(13) + CHR(10) + FILETOSTR("C:\4c\projeto\app\forms\operacionais\FormSigNfcCt.err") + CHR(13) + CHR(10)
ENDIF
IF FILE("C:\4c\projeto\app\menu\menu.err")
    loc_cTxt = loc_cTxt + "=== menu.err ===" + CHR(13) + CHR(10) + FILETOSTR("C:\4c\projeto\app\menu\menu.err") + CHR(13) + CHR(10)
ENDIF
loc_cTxt = loc_cTxt + "=== FXP gerados ===" + CHR(13) + CHR(10) + ;
    "SigNfcCtBO.fxp="   + TRANSFORM(FILE("C:\4c\projeto\app\classes\SigNfcCtBO.fxp")) + CHR(13) + CHR(10) + ;
    "FormSigNfcCt.fxp=" + TRANSFORM(FILE("C:\4c\projeto\app\forms\operacionais\FormSigNfcCt.fxp")) + CHR(13) + CHR(10) + ;
    "menu.fxp="         + TRANSFORM(FILE("C:\4c\projeto\app\menu\menu.fxp")) + CHR(13) + CHR(10)
STRTOFILE(loc_cTxt, loc_cErr)
QUIT
