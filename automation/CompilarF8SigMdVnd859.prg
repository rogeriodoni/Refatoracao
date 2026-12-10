*-- Compila Form + BO da task859 (Fase 8) e grava o resultado em arquivo.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

LOCAL loc_cLog, loc_cForm, loc_cBO, loc_cSaida

loc_cForm = "C:\4c\projeto\app\forms\operacionais\FormSIGMDVND.prg"
loc_cBO   = "C:\4c\projeto\app\classes\SIGMDVNDBO.prg"
loc_cSaida = "C:\4c\automation\f8_sigmdvnd_compile.txt"

*-- Apagar .fxp antigos: COMPILE pode NAO reescrever um .fxp existente
IF FILE(STRTRAN(loc_cForm, ".prg", ".fxp"))
    DELETE FILE (STRTRAN(loc_cForm, ".prg", ".fxp"))
ENDIF
IF FILE(STRTRAN(loc_cBO, ".prg", ".fxp"))
    DELETE FILE (STRTRAN(loc_cBO, ".prg", ".fxp"))
ENDIF

loc_cLog = "=== COMPILE " + TTOC(DATETIME()) + " ===" + CHR(13) + CHR(10)

COMPILE (loc_cBO)
loc_cLog = loc_cLog + "BO .fxp gerado: " + ;
    IIF(FILE(STRTRAN(loc_cBO, ".prg", ".fxp")), "SIM", "NAO") + CHR(13) + CHR(10)

COMPILE (loc_cForm)
loc_cLog = loc_cLog + "FORM .fxp gerado: " + ;
    IIF(FILE(STRTRAN(loc_cForm, ".prg", ".fxp")), "SIM", "NAO") + CHR(13) + CHR(10)

*-- ERR files: COMPILE grava os erros em <nome>.err
IF FILE("C:\4c\projeto\app\classes\SIGMDVNDBO.err")
    loc_cLog = loc_cLog + "--- SIGMDVNDBO.err ---" + CHR(13) + CHR(10) + ;
        FILETOSTR("C:\4c\projeto\app\classes\SIGMDVNDBO.err") + CHR(13) + CHR(10)
ELSE
    loc_cLog = loc_cLog + "SIGMDVNDBO.err: AUSENTE (sem erros)" + CHR(13) + CHR(10)
ENDIF

IF FILE("C:\4c\projeto\app\forms\operacionais\FormSIGMDVND.err")
    loc_cLog = loc_cLog + "--- FormSIGMDVND.err ---" + CHR(13) + CHR(10) + ;
        FILETOSTR("C:\4c\projeto\app\forms\operacionais\FormSIGMDVND.err") + CHR(13) + CHR(10)
ELSE
    loc_cLog = loc_cLog + "FormSIGMDVND.err: AUSENTE (sem erros)" + CHR(13) + CHR(10)
ENDIF

STRTOFILE(loc_cLog, loc_cSaida)
QUIT
