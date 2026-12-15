SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
COMPILE C:\4c\projeto\app\utils\messages.prg
COMPILE C:\4c\projeto\app\classes\formbase.prg
COMPILE C:\4c\projeto\app\classes\SigNfcCtBO.prg
COMPILE C:\4c\projeto\app\forms\operacionais\FormSigNfcCt.prg
COMPILE C:\4c\projeto\app\menu\menu.prg
LOCAL loc_cT
loc_cT = "=== .ERR (vazio = zero erro) ===" + CHR(13) + CHR(10)
loc_cT = loc_cT + "messages.err="     + TRANSFORM(FILE("C:\4c\projeto\app\utils\messages.err")) + CHR(13) + CHR(10)
loc_cT = loc_cT + "formbase.err="     + TRANSFORM(FILE("C:\4c\projeto\app\classes\formbase.err")) + CHR(13) + CHR(10)
loc_cT = loc_cT + "SigNfcCtBO.err="   + TRANSFORM(FILE("C:\4c\projeto\app\classes\SigNfcCtBO.err")) + CHR(13) + CHR(10)
loc_cT = loc_cT + "FormSigNfcCt.err=" + TRANSFORM(FILE("C:\4c\projeto\app\forms\operacionais\FormSigNfcCt.err")) + CHR(13) + CHR(10)
loc_cT = loc_cT + "menu.err="         + TRANSFORM(FILE("C:\4c\projeto\app\menu\menu.err")) + CHR(13) + CHR(10)
loc_cT = loc_cT + "=== .FXP gerados ===" + CHR(13) + CHR(10)
loc_cT = loc_cT + "messages.fxp="     + TRANSFORM(FILE("C:\4c\projeto\app\utils\messages.fxp")) + CHR(13) + CHR(10)
loc_cT = loc_cT + "formbase.fxp="     + TRANSFORM(FILE("C:\4c\projeto\app\classes\formbase.fxp")) + CHR(13) + CHR(10)
loc_cT = loc_cT + "SigNfcCtBO.fxp="   + TRANSFORM(FILE("C:\4c\projeto\app\classes\SigNfcCtBO.fxp")) + CHR(13) + CHR(10)
loc_cT = loc_cT + "FormSigNfcCt.fxp=" + TRANSFORM(FILE("C:\4c\projeto\app\forms\operacionais\FormSigNfcCt.fxp")) + CHR(13) + CHR(10)
loc_cT = loc_cT + "menu.fxp="         + TRANSFORM(FILE("C:\4c\projeto\app\menu\menu.fxp")) + CHR(13) + CHR(10)
STRTOFILE(loc_cT, "C:\4c\tasks\task861\logs\compilacao2.txt")
QUIT
