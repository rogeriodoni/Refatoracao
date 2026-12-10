* CompilarF8SigIdIsr847.prg
* Compila SigIdIsrBO.prg, FormSigIdIsr.prg e menu.prg (Fase 8 da task847)
* SEM executar nada - so para provar SINTAXE. A PROVA vem do arquivo de
* saida (_f8sigidisr847_compile.txt): .fxp nao prova execucao e exit=0
* nao prova nada. O .fxp velho eh APAGADO antes (CLAUDE.md regra #29:
* COMPILE pode nao reescrever um .fxp existente).
SET SAFETY OFF
SET RESOURCE OFF

LOCAL loc_cRel, loc_nI, loc_cPrg, loc_cFxp, loc_cErr
LOCAL ARRAY loc_aPrg[3]

loc_aPrg[1] = "C:\4c\projeto\app\classes\SigIdIsrBO.prg"
loc_aPrg[2] = "C:\4c\projeto\app\forms\cadastros\FormSigIdIsr.prg"
loc_aPrg[3] = "C:\4c\projeto\app\menu\menu.prg"

loc_cRel = ""

FOR loc_nI = 1 TO ALEN(loc_aPrg)
    loc_cPrg = loc_aPrg[loc_nI]
    loc_cFxp = STRTRAN(UPPER(loc_cPrg), ".PRG", ".FXP")
    loc_cErr = STRTRAN(UPPER(loc_cPrg), ".PRG", ".ERR")

    IF FILE(loc_cFxp)
        DELETE FILE (loc_cFxp)
    ENDIF
    IF FILE(loc_cErr)
        DELETE FILE (loc_cErr)
    ENDIF

    COMPILE (loc_cPrg)

    loc_cRel = loc_cRel + JUSTFNAME(loc_cPrg) + ;
        " FXP=" + IIF(FILE(loc_cFxp), "SIM", "NAO") + ;
        " ERR=" + IIF(FILE(loc_cErr), "SIM", "NAO") + CHR(13) + CHR(10)

    IF FILE(loc_cErr)
        loc_cRel = loc_cRel + FILETOSTR(loc_cErr) + CHR(13) + CHR(10)
    ENDIF
ENDFOR

STRTOFILE(loc_cRel, "C:\4c\automation\_f8sigidisr847_compile.txt")

QUIT
