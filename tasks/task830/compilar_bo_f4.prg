SET SAFETY OFF
SET RESOURCE OFF
SET CONSOLE OFF
LOCAL lcBO, lcErr
lcBO  = "C:\4c\projeto\app\classes\SIGREPPDBO.prg"
lcErr = "C:\4c\projeto\app\classes\SIGREPPDBO.err"
IF FILE(lcErr)
    DELETE FILE (lcErr)
ENDIF
IF FILE("C:\4c\projeto\app\classes\sigreppdbo.fxp")
    DELETE FILE "C:\4c\projeto\app\classes\sigreppdbo.fxp"
ENDIF
COMPILE (lcBO)
IF FILE(lcErr)
    STRTOFILE("ERROS:" + CHR(13) + CHR(10) + FILETOSTR(lcErr), "C:\4c\tasks\task830\compila_bo_f4.txt")
ELSE
    STRTOFILE("COMPILACAO OK - nenhum erro", "C:\4c\tasks\task830\compila_bo_f4.txt")
ENDIF
QUIT
