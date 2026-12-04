SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
LOCAL loc_cOut, loc_oForm, loc_oErro, loc_cCRLF, loc_nQ, loc_nJ, loc_nI, loc_oB
LOCAL ARRAY laE[1]
loc_cCRLF = CHR(13) + CHR(10)
loc_cOut  = ""
CD C:\4c\projeto\app\start
DO config.prg
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\tasks\task826\_f7\probe2_erros.txt"
TRY
    ConfigurarAmbiente()
    GarantirClasse("FormSigReLcq")
    loc_oForm = CREATEOBJECT("FormSigReLcq")
    FOR loc_nI = 1 TO loc_oForm.cmg_4c_Botoes.ButtonCount
        loc_oB = loc_oForm.cmg_4c_Botoes.Buttons(loc_nI)
        loc_nQ = AEVENTS(laE, loc_oB)
        loc_cOut = loc_cOut + "B" + TRANSFORM(loc_nI) + " [" + ALLTRIM(loc_oB.Caption) + ;
                   "] bindings=" + TRANSFORM(loc_nQ)
        FOR loc_nJ = 1 TO loc_nQ
            loc_cOut = loc_cOut + "  " + TRANSFORM(laE[loc_nJ,3]) + " -> " + TRANSFORM(laE[loc_nJ,4])
        ENDFOR
        loc_cOut = loc_cOut + loc_cCRLF
    ENDFOR
    loc_cOut = loc_cOut + "Buttons(4).Cancel (ESC) = " + ;
               TRANSFORM(loc_oForm.cmg_4c_Botoes.Buttons(4).Cancel) + loc_cCRLF
    loc_oForm.Release()
CATCH TO loc_oErro
    loc_cOut = loc_cOut + "EXCECAO: " + loc_oErro.Message + " LN=" + TRANSFORM(loc_oErro.LineNo) + loc_cCRLF
ENDTRY
= STRTOFILE(loc_cOut, "C:\4c\tasks\task826\_f7\probe2.txt")
QUIT
