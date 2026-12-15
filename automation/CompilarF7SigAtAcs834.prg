* CompilarF7SigAtAcs834.prg
* Compila FormSigAtAcs.prg + SigAtAcsBO.prg (Fase 7 da task834) sem executar
* nada - so para provar sintaxe. A PROVA vem do arquivo de saida
* (_f7acs834_compile.txt): .fxp nao prova execucao e exit=0 nao prova nada.
SET SAFETY OFF
SET RESOURCE OFF

LOCAL loc_cForm, loc_cBO, loc_cOut, loc_cRel
LOCAL loc_cFxpF, loc_cErrF, loc_cFxpB, loc_cErrB

loc_cForm = "C:\4c\projeto\app\forms\operacionais\FormSigAtAcs.prg"
loc_cFxpF = "C:\4c\projeto\app\forms\operacionais\FormSigAtAcs.fxp"
loc_cErrF = "C:\4c\projeto\app\forms\operacionais\FormSigAtAcs.err"

loc_cBO   = "C:\4c\projeto\app\classes\SigAtAcsBO.prg"
loc_cFxpB = "C:\4c\projeto\app\classes\SigAtAcsBO.fxp"
loc_cErrB = "C:\4c\projeto\app\classes\SigAtAcsBO.err"

loc_cOut  = "C:\4c\automation\_f7acs834_compile.txt"

IF FILE(loc_cFxpF)
    DELETE FILE (loc_cFxpF)
ENDIF
IF FILE(loc_cErrF)
    DELETE FILE (loc_cErrF)
ENDIF
IF FILE(loc_cFxpB)
    DELETE FILE (loc_cFxpB)
ENDIF
IF FILE(loc_cErrB)
    DELETE FILE (loc_cErrB)
ENDIF

COMPILE (loc_cForm)
COMPILE (loc_cBO)

loc_cRel = "FORM FXP=" + IIF(FILE(loc_cFxpF), "SIM", "NAO") + ;
           " ERR=" + IIF(FILE(loc_cErrF), "SIM", "NAO") + CHR(13) + CHR(10)
IF FILE(loc_cErrF)
    loc_cRel = loc_cRel + FILETOSTR(loc_cErrF) + CHR(13) + CHR(10)
ENDIF

loc_cRel = loc_cRel + "BO FXP=" + IIF(FILE(loc_cFxpB), "SIM", "NAO") + ;
           " ERR=" + IIF(FILE(loc_cErrB), "SIM", "NAO") + CHR(13) + CHR(10)
IF FILE(loc_cErrB)
    loc_cRel = loc_cRel + FILETOSTR(loc_cErrB) + CHR(13) + CHR(10)
ENDIF

STRTOFILE(loc_cRel, loc_cOut)

QUIT
