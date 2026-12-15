SET SAFETY OFF
SET RESOURCE OFF
LOCAL loc_cOut, loc_cTxt
loc_cOut = "C:\4c\automation\_comp865f8.txt"
ON ERROR STRTOFILE("ERRO VFP: " + MESSAGE() + " / LINHA " + TRANSFORM(LINENO()), loc_cOut, 0)
=STRTOFILE("SMOKE_OK" + CHR(13) + CHR(10), loc_cOut, 0)

COMPILE C:\4c\projeto\app\forms\operacionais\FormSIGIMPFU.prg
COMPILE C:\4c\projeto\app\classes\SIGIMPFUBO.prg

loc_cTxt = "FORM_FXP=" + IIF(FILE("C:\4c\projeto\app\forms\operacionais\FormSIGIMPFU.fxp"), "SIM", "NAO") + ;
    " FORM_ERR=" + IIF(FILE("C:\4c\projeto\app\forms\operacionais\FormSIGIMPFU.err"), "SIM", "NAO") + CHR(13) + CHR(10) + ;
    "BO_FXP=" + IIF(FILE("C:\4c\projeto\app\classes\SIGIMPFUBO.fxp"), "SIM", "NAO") + ;
    " BO_ERR=" + IIF(FILE("C:\4c\projeto\app\classes\SIGIMPFUBO.err"), "SIM", "NAO") + CHR(13) + CHR(10)

IF FILE("C:\4c\projeto\app\forms\operacionais\FormSIGIMPFU.err")
    loc_cTxt = loc_cTxt + "--- FORM ERR ---" + CHR(13) + CHR(10) + ;
        FILETOSTR("C:\4c\projeto\app\forms\operacionais\FormSIGIMPFU.err") + CHR(13) + CHR(10)
ENDIF
IF FILE("C:\4c\projeto\app\classes\SIGIMPFUBO.err")
    loc_cTxt = loc_cTxt + "--- BO ERR ---" + CHR(13) + CHR(10) + ;
        FILETOSTR("C:\4c\projeto\app\classes\SIGIMPFUBO.err") + CHR(13) + CHR(10)
ENDIF

=STRTOFILE(loc_cTxt, loc_cOut, 1)
QUIT
