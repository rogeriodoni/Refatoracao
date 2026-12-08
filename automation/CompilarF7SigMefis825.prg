* CompilarF7SigMefis825.prg
* Compila Formsigmefis.prg + sigmefisBO.prg (Fase 7, task825) sem executar.
* Inclui CONTROLE NEGATIVO: .ERR ausente sem ele nao distingue "compilou limpo"
* de "COMPILE nao rodou".
SET SAFETY OFF
SET RESOURCE OFF

LOCAL loc_cForm, loc_cBO, loc_cNeg

loc_cForm = "C:\4c\projeto\app\forms\operacionais\Formsigmefis.prg"
loc_cBO   = "C:\4c\projeto\app\classes\sigmefisBO.prg"
loc_cNeg  = "C:\4c\automation\_negctrl_f7_825.prg"

*-- controle negativo: IF ... THEN DO eh sintaxe invalida em VFP9
STRTOFILE("IF 1 = 1 THEN DO" + CHR(13) + CHR(10) + "ENDIF" + CHR(13) + CHR(10), loc_cNeg)

LOCAL ARRAY loc_aArq[3]
loc_aArq[1] = loc_cForm
loc_aArq[2] = loc_cBO
loc_aArq[3] = loc_cNeg

LOCAL loc_nI, loc_cBase
FOR loc_nI = 1 TO 3
    loc_cBase = loc_aArq[loc_nI]
    IF FILE(STRTRAN(loc_cBase, ".prg", ".fxp"))
        DELETE FILE (STRTRAN(loc_cBase, ".prg", ".fxp"))
    ENDIF
    IF FILE(STRTRAN(loc_cBase, ".prg", ".err"))
        DELETE FILE (STRTRAN(loc_cBase, ".prg", ".err"))
    ENDIF
    COMPILE (loc_cBase)
ENDFOR

QUIT
