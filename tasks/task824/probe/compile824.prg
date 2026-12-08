SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
LOCAL lcOut, lcPrg, lcFxp, lcErr
lcPrg = "C:\4c\projeto\app\forms\operacionais\FormSIGIMAGE.prg"
lcFxp = "C:\4c\projeto\app\forms\operacionais\FormSIGIMAGE.FXP"
lcErr = "C:\4c\projeto\app\forms\operacionais\FormSIGIMAGE.err"
lcOut = ""
TRY
    COMPILE (lcPrg)
    lcOut = lcOut + "COMPILE_CHAMADO=SIM" + CHR(13) + CHR(10)
CATCH TO loE
    lcOut = lcOut + "COMPILE_EXCECAO=" + loE.Message + CHR(13) + CHR(10)
ENDTRY
lcOut = lcOut + "FXP=" + IIF(FILE(lcFxp), "SIM", "NAO") + CHR(13) + CHR(10)
lcOut = lcOut + "ERR=" + IIF(FILE(lcErr), "SIM", "NAO") + CHR(13) + CHR(10)
IF FILE(lcErr)
    lcOut = lcOut + "--- CONTEUDO ERR ---" + CHR(13) + CHR(10) + FILETOSTR(lcErr)
ENDIF
STRTOFILE(lcOut, "C:\4c\tasks\task824\probe\compile824.txt")
QUIT
