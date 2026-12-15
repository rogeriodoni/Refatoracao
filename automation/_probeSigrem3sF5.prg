SET SAFETY OFF
SET RESOURCE OFF
CLOSE ALL
CLEAR ALL

PUBLIC gb_4c_ModoTeste, gb_4c_ValidandoUI
gb_4c_ModoTeste   = .T.
gb_4c_ValidandoUI = .T.

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()
GarantirClasse("Formsigrem3s")

LOCAL loc_oForm, loc_oErro, loc_cMsg
loc_cMsg = ""

TRY
    loc_oForm = CREATEOBJECT("Formsigrem3s")
    IF VARTYPE(loc_oForm) = "O"
        loc_cMsg = "INSTANCIOU_OK"
        IF PEMSTATUS(loc_oForm, "BtnVisualizarClick", 5)
            loc_cMsg = loc_cMsg + "|TEM_BTNVISUALIZAR"
        ENDIF
        IF PEMSTATUS(loc_oForm, "pgf_4c_Paginas", 5) AND VARTYPE(loc_oForm.pgf_4c_Paginas) = "O"
            IF VARTYPE(loc_oForm.pgf_4c_Paginas.Page1.cnt_4c_MatInicial.txt_4c_Produto) = "O"
                loc_cMsg = loc_cMsg + "|TEM_TXT_PRODUTO_INICIAL"
            ENDIF
            IF VARTYPE(loc_oForm.pgf_4c_Paginas.Page1.txt_4c__Cd_GrEstoque) = "O"
                loc_cMsg = loc_cMsg + "|TEM_TXT_GRESTOQUE"
            ENDIF
        ENDIF
        loc_oForm.Release()
    ELSE
        loc_cMsg = "INSTANCIOU_FALSE: " + VARTYPE(loc_oForm)
    ENDIF
CATCH TO loc_oErro
    loc_cMsg = "ERRO: " + loc_oErro.Message + " LN=" + TRANSFORM(loc_oErro.LineNo) + " PROC=" + loc_oErro.Procedure
ENDTRY

STRTOFILE(loc_cMsg, "C:\4c\automation\_probeSigrem3sF5_result.txt")
QUIT
