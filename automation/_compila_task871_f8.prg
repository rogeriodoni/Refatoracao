*-- Compilacao de verificacao da Fase 8 - task871 (Formsigrem3s + BO + menu)
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

LOCAL loc_cLog, loc_cSaida, loc_nI, loc_cArq
LOCAL ARRAY loc_aArquivos[3]

loc_aArquivos[1] = "C:\4c\projeto\app\forms\relatorios\Formsigrem3s.prg"
loc_aArquivos[2] = "C:\4c\projeto\app\classes\sigrem3sBO.prg"
loc_aArquivos[3] = "C:\4c\projeto\app\menu\menu.prg"

loc_cLog   = "C:\4c\automation\_compila_task871_f8.log"
loc_cSaida = ""

FOR loc_nI = 1 TO ALEN(loc_aArquivos)
    loc_cArq = loc_aArquivos[loc_nI]

    *-- Apagar .fxp/.err antigos: COMPILE pode NAO reescrever um .fxp existente
    IF FILE(FORCEEXT(loc_cArq, "fxp"))
        DELETE FILE (FORCEEXT(loc_cArq, "fxp"))
    ENDIF
    IF FILE(FORCEEXT(loc_cArq, "err"))
        DELETE FILE (FORCEEXT(loc_cArq, "err"))
    ENDIF

    COMPILE (loc_cArq)

    loc_cSaida = loc_cSaida + JUSTFNAME(loc_cArq) + ;
        " -> FXP " + IIF(FILE(FORCEEXT(loc_cArq, "fxp")), "OK", "AUSENTE")

    IF FILE(FORCEEXT(loc_cArq, "err"))
        loc_cSaida = loc_cSaida + " | ERROS:" + CHR(13) + CHR(10) + ;
            FILETOSTR(FORCEEXT(loc_cArq, "err"))
    ELSE
        loc_cSaida = loc_cSaida + " | sem .err"
    ENDIF
    loc_cSaida = loc_cSaida + CHR(13) + CHR(10)
ENDFOR

STRTOFILE(loc_cSaida, loc_cLog)

QUIT
