*-- Compila menu.prg (apos a integracao do item Muda Vendedor) e grava o log.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

LOCAL loc_cMenu, loc_cErr, loc_cLog

loc_cMenu = "C:\4c\projeto\app\menu\menu.prg"
loc_cErr  = "C:\4c\projeto\app\menu\menu.err"

IF FILE("C:\4c\projeto\app\menu\menu.fxp")
    DELETE FILE "C:\4c\projeto\app\menu\menu.fxp"
ENDIF
IF FILE(loc_cErr)
    DELETE FILE (loc_cErr)
ENDIF

COMPILE (loc_cMenu)

loc_cLog = "=== COMPILE menu.prg " + TTOC(DATETIME()) + " ===" + CHR(13) + CHR(10) + ;
    "menu.fxp gerado: " + IIF(FILE("C:\4c\projeto\app\menu\menu.fxp"), "SIM", "NAO") + CHR(13) + CHR(10)

IF FILE(loc_cErr)
    loc_cLog = loc_cLog + "--- menu.err ---" + CHR(13) + CHR(10) + FILETOSTR(loc_cErr)
ELSE
    loc_cLog = loc_cLog + "menu.err: AUSENTE (sem erros)" + CHR(13) + CHR(10)
ENDIF

STRTOFILE(loc_cLog, "C:\4c\automation\logs_task859\f8_menu_compile.txt")
QUIT
