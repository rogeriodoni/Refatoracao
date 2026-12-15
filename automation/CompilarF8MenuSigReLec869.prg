* CompilarF8MenuSigReLec869.prg
* Compila menu\menu.prg depois das duas entradas de SigReLec (Fase 8, task869).
* A PROVA vem do arquivo de saida: exit=0 nao prova nada, e .fxp PREEXISTENTE
* pode nao ser reescrito pelo COMPILE - por isso o DELETE FILE antes.
SET SAFETY OFF
SET RESOURCE OFF

LOCAL loc_cMenu, loc_cFxp, loc_cErr, loc_cOut, loc_cRel

loc_cMenu = "C:\4c\projeto\app\menu\menu.prg"
loc_cFxp  = "C:\4c\projeto\app\menu\menu.fxp"
loc_cErr  = "C:\4c\projeto\app\menu\menu.err"
loc_cOut  = "C:\4c\automation\_f8menu_sigrelec869_compile.txt"

IF FILE(loc_cFxp)
    DELETE FILE (loc_cFxp)
ENDIF
IF FILE(loc_cErr)
    DELETE FILE (loc_cErr)
ENDIF

COMPILE (loc_cMenu)

loc_cRel = "MENU FXP=" + IIF(FILE(loc_cFxp), "SIM", "NAO") + ;
           " ERR=" + IIF(FILE(loc_cErr), "SIM", "NAO") + CHR(13) + CHR(10)

IF FILE(loc_cErr)
    loc_cRel = loc_cRel + FILETOSTR(loc_cErr) + CHR(13) + CHR(10)
ENDIF

STRTOFILE(loc_cRel, loc_cOut)

QUIT
