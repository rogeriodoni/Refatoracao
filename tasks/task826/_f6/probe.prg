SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
LOCAL loc_cOut, loc_oForm, loc_oPai, loc_oErro, loc_cCRLF

loc_cCRLF = CHR(13) + CHR(10)
loc_cOut  = ""
CD C:\4c\projeto\app\start
DO config.prg

gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\tasks\task826\_f6\probe_erros.txt"

TRY
    ConfigurarAmbiente()
    GarantirClasse("FormSigReLcq")

    *-- CENARIO 1: sem argumento nenhum (como o harness instancia)
    loc_oForm = CREATEOBJECT("FormSigReLcq")
    loc_cOut = loc_cOut + "C1 VARTYPE=" + VARTYPE(loc_oForm) + loc_cCRLF
    IF VARTYPE(loc_oForm) = "O"
        loc_cOut = loc_cOut + "C1 LockScreen=" + TRANSFORM(loc_oForm.LockScreen) + ;
                   " NumLote=" + TRANSFORM(loc_oForm.this_nNumLote) + ;
                   " PaiVARTYPE=" + VARTYPE(loc_oForm.this_oFormPai) + ;
                   " Visible=" + TRANSFORM(loc_oForm.Visible) + loc_cCRLF
        loc_cOut = loc_cOut + "C1 Caption=[" + loc_oForm.Caption + "]" + loc_cCRLF
        loc_oForm.Release()
    ENDIF

    *-- CENARIO 2: com form pai + lote (contrato do chamador)
    loc_oPai = CREATEOBJECT("Form")
    loc_cOut = loc_cOut + "C2 PaiEnabled_antes=" + TRANSFORM(loc_oPai.Enabled) + loc_cCRLF
    loc_oForm = CREATEOBJECT("FormSigReLcq", loc_oPai, 1234)
    loc_cOut = loc_cOut + "C2 VARTYPE=" + VARTYPE(loc_oForm) + loc_cCRLF
    IF VARTYPE(loc_oForm) = "O"
        loc_cOut = loc_cOut + "C2 NumLote=" + TRANSFORM(loc_oForm.this_nNumLote) + ;
                   " PaiVARTYPE=" + VARTYPE(loc_oForm.this_oFormPai) + ;
                   " LockScreen=" + TRANSFORM(loc_oForm.LockScreen) + loc_cCRLF
        loc_cOut = loc_cOut + "C2 PaiEnabled_aberto=" + TRANSFORM(loc_oPai.Enabled) + loc_cCRLF
        loc_oForm.Release()
        loc_cOut = loc_cOut + "C2 PaiEnabled_fechado=" + TRANSFORM(loc_oPai.Enabled) + loc_cCRLF
    ENDIF
    loc_oPai.Release()

    *-- CENARIO 3: lote invalido/ausente nao sobrescreve property ja preenchida
    loc_oForm = CREATEOBJECT("FormSigReLcq")
    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.this_nNumLote = 777
        loc_cOut = loc_cOut + "C3 NumLote_prop=" + TRANSFORM(loc_oForm.this_nNumLote) + loc_cCRLF
        loc_oForm.Release()
    ENDIF

CATCH TO loc_oErro
    loc_cOut = loc_cOut + "ERRO=" + loc_oErro.Message + ;
               " LN=" + TRANSFORM(loc_oErro.LineNo) + ;
               " PROC=" + loc_oErro.Procedure + loc_cCRLF
ENDTRY

= STRTOFILE(loc_cOut, "C:\4c\tasks\task826\_f6\probe.txt")
QUIT
