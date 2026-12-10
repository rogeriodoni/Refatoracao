SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
LOCAL lcMenu, lcSaida
lcMenu = "C:\4c\projeto\app\menu\menu.prg"
IF FILE(FORCEEXT(lcMenu, "fxp"))
    DELETE FILE (FORCEEXT(lcMenu, "fxp"))
ENDIF
IF FILE("C:\4c\projeto\app\menu\menu.err")
    DELETE FILE "C:\4c\projeto\app\menu\menu.err"
ENDIF
COMPILE (lcMenu)
lcSaida = "MENU FXP: " + IIF(FILE(FORCEEXT(lcMenu,"fxp")), "OK", "AUSENTE") + CHR(13) + CHR(10)
IF FILE("C:\4c\projeto\app\menu\menu.err")
    lcSaida = lcSaida + "ERROS MENU:" + CHR(13)+CHR(10) + FILETOSTR("C:\4c\projeto\app\menu\menu.err")
ELSE
    lcSaida = lcSaida + "ERROS MENU: nenhum" + CHR(13)+CHR(10)
ENDIF
STRTOFILE(lcSaida, "C:\4c\automation\compile_fase8_siglcnv2_menu.log")
QUIT
