* CompilarF4SigIdVfn849.prg
* Compila SigIdVfnBO.prg e FormSigIdVfn.prg (Fase 4 da task849) sem executar
* nada - so para provar sintaxe. A PROVA vem do arquivo de saida
* (_f4vfn849_compile.txt): .fxp nao prova execucao e exit=0 nao prova nada.
* Inclui controle NEGATIVO: um .prg com erro garantido tem de gerar .err no
* MESMO run, senao ".err ausente" nos alvos nao prova nada.
SET SAFETY OFF
SET RESOURCE OFF

loc_cOut = "C:\4c\automation\_f4vfn849_compile.txt"
ON ERROR STRTOFILE("ERRO VFP: " + MESSAGE() + " / LINHA " + TRANSFORM(LINENO()) + CHR(13) + CHR(10), loc_cOut, 1)

STRTOFILE("SMOKE_OK" + CHR(13) + CHR(10), loc_cOut)

loc_cForm    = "C:\4c\projeto\app\forms\operacionais\FormSigIdVfn.prg"
loc_cFxpForm = "C:\4c\projeto\app\forms\operacionais\FormSigIdVfn.fxp"
loc_cErrForm = "C:\4c\projeto\app\forms\operacionais\FormSigIdVfn.err"

loc_cBO    = "C:\4c\projeto\app\classes\SigIdVfnBO.prg"
loc_cFxpBO = "C:\4c\projeto\app\classes\SigIdVfnBO.fxp"
loc_cErrBO = "C:\4c\projeto\app\classes\SigIdVfnBO.err"

loc_cNeg    = "C:\4c\automation\_erroOK849.prg"
loc_cErrNeg = "C:\4c\automation\_erroOK849.err"

COMPILE (loc_cBO)
COMPILE (loc_cForm)
COMPILE (loc_cNeg)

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

loc_cRel = loc_cRel + "CTRL-NEG ERR=" + IIF(FILE(loc_cErrNeg), "SIM", "NAO") + CHR(13) + CHR(10)

STRTOFILE(loc_cRel, loc_cOut, 1)
QUIT
