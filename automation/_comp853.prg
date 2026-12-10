SET SAFETY OFF
SET RESOURCE OFF
LOCAL loc_cOut, loc_cTxt
loc_cOut = "C:\4c\automation\_comp853.txt"
ON ERROR STRTOFILE("ERRO VFP: " + MESSAGE() + " / LINHA " + TRANSFORM(LINENO()), loc_cOut, 0)
=STRTOFILE("SMOKE_OK" + CHR(13) + CHR(10), loc_cOut, 0)

COMPILE C:\4c\projeto\app\forms\cadastros\FormSigLcNv4.prg
COMPILE C:\4c\projeto\app\classes\SigLcNv4BO.prg
COMPILE C:\4c\automation\_neg853.prg

loc_cTxt = "FORM_FXP=" + IIF(FILE("C:\4c\projeto\app\forms\cadastros\FormSigLcNv4.fxp"), "SIM", "NAO") + ;
    " FORM_ERR=" + IIF(FILE("C:\4c\projeto\app\forms\cadastros\FormSigLcNv4.err"), "SIM", "NAO") + CHR(13) + CHR(10) + ;
    "BO_FXP=" + IIF(FILE("C:\4c\projeto\app\classes\SigLcNv4BO.fxp"), "SIM", "NAO") + ;
    " BO_ERR=" + IIF(FILE("C:\4c\projeto\app\classes\SigLcNv4BO.err"), "SIM", "NAO") + CHR(13) + CHR(10) + ;
    "NEG_ERR=" + IIF(FILE("C:\4c\automation\_neg853.err"), "SIM", "NAO") + CHR(13) + CHR(10)

IF FILE("C:\4c\projeto\app\forms\cadastros\FormSigLcNv4.err")
    loc_cTxt = loc_cTxt + "--- FORM ERR ---" + CHR(13) + CHR(10) + ;
        FILETOSTR("C:\4c\projeto\app\forms\cadastros\FormSigLcNv4.err") + CHR(13) + CHR(10)
ENDIF
IF FILE("C:\4c\projeto\app\classes\SigLcNv4BO.err")
    loc_cTxt = loc_cTxt + "--- BO ERR ---" + CHR(13) + CHR(10) + ;
        FILETOSTR("C:\4c\projeto\app\classes\SigLcNv4BO.err") + CHR(13) + CHR(10)
ENDIF

=STRTOFILE(loc_cTxt, loc_cOut, 1)
QUIT
