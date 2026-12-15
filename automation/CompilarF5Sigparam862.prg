* CompilarF5Sigparam862.prg
* Compila Formsigparam.prg + sigparamBO.prg (Fase 5 da task862) SEM executar
* o form. A PROVA vem do arquivo de saida (_f5sigparam862_compile.txt): .fxp
* nao prova execucao e exit=0 nao prova nada.
*
* CONTROLE NEGATIVO no fim: compila um .prg com erro GARANTIDO
* (PUBLIC PROCEDURE dentro de DEFINE CLASS - CLAUDE.md #9.1) e exige .err.
* Sem ele, ".err ausente" nao prova compilacao limpa.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

LOCAL loc_cOut, loc_cRel, loc_cNeg, loc_cNegFxp, loc_cNegErr
loc_cOut = "C:\4c\automation\_f5sigparam862_compile.txt"
STRTOFILE("SMOKE_OK - script executou" + CHR(13) + CHR(10), loc_cOut)

ON ERROR STRTOFILE("ERRO VFP: " + MESSAGE() + " / linha " + TRANSFORM(LINENO()) + ;
                   CHR(13) + CHR(10), loc_cOut, 1)

LOCAL ARRAY laAlvos[2, 3]
laAlvos[1, 1] = "C:\4c\projeto\app\forms\operacionais\Formsigparam.prg"
laAlvos[1, 2] = "C:\4c\projeto\app\forms\operacionais\Formsigparam.fxp"
laAlvos[1, 3] = "C:\4c\projeto\app\forms\operacionais\Formsigparam.err"
laAlvos[2, 1] = "C:\4c\projeto\app\classes\sigparamBO.prg"
laAlvos[2, 2] = "C:\4c\projeto\app\classes\sigparamBO.fxp"
laAlvos[2, 3] = "C:\4c\projeto\app\classes\sigparamBO.err"

LOCAL loc_nI
FOR loc_nI = 1 TO 2
    IF FILE(laAlvos[loc_nI, 2])
        DELETE FILE (laAlvos[loc_nI, 2])
    ENDIF
    IF FILE(laAlvos[loc_nI, 3])
        DELETE FILE (laAlvos[loc_nI, 3])
    ENDIF

    COMPILE (laAlvos[loc_nI, 1])

    loc_cRel = JUSTFNAME(laAlvos[loc_nI, 1]) + ;
               "  FXP=" + IIF(FILE(laAlvos[loc_nI, 2]), "SIM", "NAO") + ;
               "  ERR=" + IIF(FILE(laAlvos[loc_nI, 3]), "SIM", "NAO")
    IF FILE(laAlvos[loc_nI, 3])
        loc_cRel = loc_cRel + CHR(13) + CHR(10) + FILETOSTR(laAlvos[loc_nI, 3])
    ENDIF
    STRTOFILE(loc_cRel + CHR(13) + CHR(10), loc_cOut, 1)
ENDFOR

*-- CONTROLE NEGATIVO
loc_cNeg    = "C:\4c\automation\_f5neg862.prg"
loc_cNegFxp = "C:\4c\automation\_f5neg862.fxp"
loc_cNegErr = "C:\4c\automation\_f5neg862.err"
IF FILE(loc_cNegFxp)
    DELETE FILE (loc_cNegFxp)
ENDIF
IF FILE(loc_cNegErr)
    DELETE FILE (loc_cNegErr)
ENDIF

STRTOFILE("DEFINE CLASS ClasseErradaDeProposito AS Custom" + CHR(13) + CHR(10) + ;
          "    PUBLIC PROCEDURE Quebra()" + CHR(13) + CHR(10) + ;
          "    ENDPROC" + CHR(13) + CHR(10) + ;
          "ENDDEFINE" + CHR(13) + CHR(10), loc_cNeg)

COMPILE (loc_cNeg)

STRTOFILE("CONTROLE NEGATIVO  ERR=" + IIF(FILE(loc_cNegErr), "SIM (bom)", "NAO (RUIM: o COMPILE nao esta rodando)") + ;
          CHR(13) + CHR(10), loc_cOut, 1)

STRTOFILE("FIM" + CHR(13) + CHR(10), loc_cOut, 1)
QUIT
