*-- Compila o Form e o BO da task837 (Fase 8) e GRAVA a prova em arquivo:
*-- FXP=SIM/NAO, ERR=SIM/NAO e o conteudo do .ERR quando existir.
SET SAFETY OFF
SET RESOURCE OFF

LOCAL loc_cRes, loc_cForm, loc_cBO, loc_cFxp, loc_cErr, loc_cNeg

loc_cRes  = "COMPILE F8 task837 - " + TTOC(DATETIME()) + CHR(13) + CHR(10)
loc_cForm = "C:\4c\projeto\app\forms\relatorios\FormSigAtCrt.prg"
loc_cBO   = "C:\4c\projeto\app\classes\SigAtCrtBO.prg"
loc_cNeg  = "C:\4c\automation\tmp_neg_f8_837.prg"

*-- Controle NEGATIVO: um .prg com erro de sintaxe TEM de gerar .ERR.
STRTOFILE("DEFINE CLASS X AS Custom" + CHR(13) + CHR(10) + ;
          "    PUBLIC FUNCTION Y()" + CHR(13) + CHR(10) + ;
          "    ENDFUNC" + CHR(13) + CHR(10) + ;
          "ENDDEFINE" + CHR(13) + CHR(10), loc_cNeg)

*-- FORM
loc_cFxp = STRTRAN(UPPER(loc_cForm), ".PRG", ".FXP")
loc_cErr = STRTRAN(UPPER(loc_cForm), ".PRG", ".ERR")
ERASE (loc_cFxp)
ERASE (loc_cErr)
COMPILE (loc_cForm)
loc_cRes = loc_cRes + "FORM  FXP=" + IIF(FILE(loc_cFxp), "SIM", "NAO") + ;
    " ERR=" + IIF(FILE(loc_cErr), "SIM", "NAO") + CHR(13) + CHR(10)
IF FILE(loc_cErr)
    loc_cRes = loc_cRes + "--- ERR FORM ---" + CHR(13) + CHR(10) + ;
        FILETOSTR(loc_cErr) + CHR(13) + CHR(10)
ENDIF

*-- BO
loc_cFxp = STRTRAN(UPPER(loc_cBO), ".PRG", ".FXP")
loc_cErr = STRTRAN(UPPER(loc_cBO), ".PRG", ".ERR")
ERASE (loc_cFxp)
ERASE (loc_cErr)
COMPILE (loc_cBO)
loc_cRes = loc_cRes + "BO    FXP=" + IIF(FILE(loc_cFxp), "SIM", "NAO") + ;
    " ERR=" + IIF(FILE(loc_cErr), "SIM", "NAO") + CHR(13) + CHR(10)
IF FILE(loc_cErr)
    loc_cRes = loc_cRes + "--- ERR BO ---" + CHR(13) + CHR(10) + ;
        FILETOSTR(loc_cErr) + CHR(13) + CHR(10)
ENDIF

*-- CONTROLE NEGATIVO
loc_cFxp = STRTRAN(UPPER(loc_cNeg), ".PRG", ".FXP")
loc_cErr = STRTRAN(UPPER(loc_cNeg), ".PRG", ".ERR")
ERASE (loc_cFxp)
ERASE (loc_cErr)
COMPILE (loc_cNeg)
loc_cRes = loc_cRes + "NEGAT ERR=" + IIF(FILE(loc_cErr), "SIM", "NAO") + ;
    " (SIM = o COMPILE realmente roda)" + CHR(13) + CHR(10)

STRTOFILE(loc_cRes, "C:\4c\automation\compile_f8_837.txt")
QUIT
