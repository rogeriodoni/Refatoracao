*==============================================================================
* CompilarFormSigCoPcpF4.prg
* Smoke test de compilacao do FormSigCoPcp.prg (Fase 4 - task842)
* Grava o .ERR (ou "SEM ERROS") em tasks\task842\logs\fase4_compile.txt
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

LOCAL loc_cPrg, loc_cErr, loc_cFxp, loc_cSaida, loc_cLog

loc_cPrg = "C:\4c\projeto\app\forms\relatorios\FormSigCoPcp.prg"
loc_cErr = "C:\4c\projeto\app\forms\relatorios\FormSigCoPcp.err"
loc_cFxp = "C:\4c\projeto\app\forms\relatorios\FormSigCoPcp.fxp"
loc_cLog = "C:\4c\tasks\task842\logs\fase4_compile.txt"

IF FILE(loc_cErr)
    DELETE FILE (loc_cErr)
ENDIF
IF FILE(loc_cFxp)
    DELETE FILE (loc_cFxp)
ENDIF

COMPILE (loc_cPrg)

loc_cSaida = ""
IF FILE(loc_cErr)
    loc_cSaida = "ERROS:" + CHR(13) + CHR(10) + FILETOSTR(loc_cErr)
ELSE
    loc_cSaida = "SEM ERROS"
ENDIF

loc_cSaida = loc_cSaida + CHR(13) + CHR(10) + ;
    "FXP gerado: " + IIF(FILE(loc_cFxp), "SIM", "NAO")

STRTOFILE(loc_cSaida, loc_cLog)

QUIT
