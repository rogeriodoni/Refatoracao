* CompilarF6Sigmdemp856.prg
* Compila FormSigmdemp.prg e SigmdempBO.prg (Fase 6 da task856) sem executar
* nada - so para provar sintaxe. A PROVA vem do arquivo de saida
* (_f6mdemp856_compile.txt): .fxp nao prova execucao e exit=0 nao prova nada.
SET SAFETY OFF
SET RESOURCE OFF

LOCAL loc_cForm, loc_cBO, loc_cOut, loc_cRel
LOCAL loc_cFxpForm, loc_cErrForm, loc_cFxpBO, loc_cErrBO

loc_cForm    = "C:\4c\projeto\app\forms\operacionais\FormSigmdemp.prg"
loc_cFxpForm = "C:\4c\projeto\app\forms\operacionais\FormSigmdemp.fxp"
loc_cErrForm = "C:\4c\projeto\app\forms\operacionais\FormSigmdemp.err"

loc_cBO    = "C:\4c\projeto\app\classes\SigmdempBO.prg"
loc_cFxpBO = "C:\4c\projeto\app\classes\SigmdempBO.fxp"
loc_cErrBO = "C:\4c\projeto\app\classes\SigmdempBO.err"

loc_cOut = "C:\4c\automation\_f6mdemp856_compile.txt"

IF FILE(loc_cFxpForm)
    DELETE FILE (loc_cFxpForm)
ENDIF
IF FILE(loc_cErrForm)
    DELETE FILE (loc_cErrForm)
ENDIF
IF FILE(loc_cFxpBO)
    DELETE FILE (loc_cFxpBO)
ENDIF
IF FILE(loc_cErrBO)
    DELETE FILE (loc_cErrBO)
ENDIF

COMPILE (loc_cBO)
COMPILE (loc_cForm)

loc_cRel = "BO   FXP=" + IIF(FILE(loc_cFxpBO), "SIM", "NAO") + ;
           " ERR=" + IIF(FILE(loc_cErrBO), "SIM", "NAO") + CHR(13) + CHR(10)

IF FILE(loc_cErrBO)
    loc_cRel = loc_cRel + FILETOSTR(loc_cErrBO) + CHR(13) + CHR(10)
ENDIF

loc_cRel = loc_cRel + "FORM FXP=" + IIF(FILE(loc_cFxpForm), "SIM", "NAO") + ;
           " ERR=" + IIF(FILE(loc_cErrForm), "SIM", "NAO") + CHR(13) + CHR(10)

IF FILE(loc_cErrForm)
    loc_cRel = loc_cRel + FILETOSTR(loc_cErrForm) + CHR(13) + CHR(10)
ENDIF

STRTOFILE(loc_cRel, loc_cOut)

QUIT
