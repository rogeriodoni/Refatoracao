SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
LOCAL loc_cOut, loc_oForm, loc_oErro, loc_cCRLF, loc_nI, loc_oB, loc_oG, loc_nQ, loc_nJ
LOCAL ARRAY laE[1]

loc_cCRLF = CHR(13) + CHR(10)
loc_cOut  = ""
CD C:\4c\projeto\app\start
DO config.prg

gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\tasks\task826\_f7\probe_erros.txt"

TRY
    ConfigurarAmbiente()
    GarantirClasse("FormSigReLcq")

    loc_oForm = CREATEOBJECT("FormSigReLcq")
    loc_cOut = loc_cOut + "VARTYPE=" + VARTYPE(loc_oForm) + loc_cCRLF

    IF VARTYPE(loc_oForm) = "O"
        loc_oG = loc_oForm.cmg_4c_Botoes
        loc_cOut = loc_cOut + "FORM  W=" + TRANSFORM(loc_oForm.Width) + ;
                   " H=" + TRANSFORM(loc_oForm.Height) + loc_cCRLF
        loc_cOut = loc_cOut + "GRUPO Top=" + TRANSFORM(loc_oG.Top) + ;
                   " Left=" + TRANSFORM(loc_oG.Left) + ;
                   " W=" + TRANSFORM(loc_oG.Width) + ;
                   " H=" + TRANSFORM(loc_oG.Height) + ;
                   " BtnCount=" + TRANSFORM(loc_oG.ButtonCount) + loc_cCRLF

        FOR loc_nI = 1 TO loc_oG.ButtonCount
            loc_oB = loc_oG.Buttons(loc_nI)
            loc_cOut = loc_cOut + "  B" + TRANSFORM(loc_nI) + ;
                " Top=" + TRANSFORM(loc_oB.Top) + ;
                " Left=" + TRANSFORM(loc_oB.Left) + ;
                " W=" + TRANSFORM(loc_oB.Width) + ;
                " H=" + TRANSFORM(loc_oB.Height) + ;
                " AbsDir=" + TRANSFORM(loc_oG.Left + loc_oB.Left + loc_oB.Width) + ;
                " Cap=[" + ALLTRIM(loc_oB.Caption) + "]" + ;
                " PicOK=" + IIF(EMPTY(loc_oB.Picture), "VAZIO", IIF(FILE(loc_oB.Picture), "SIM", "NAO")) + ;
                " Vis=" + TRANSFORM(loc_oB.Visible) + loc_cCRLF

        ENDFOR

        loc_nQ = AEVENTS(laE, 0)
        loc_cOut = loc_cOut + "TOTAL BINDEVENT ativos = " + TRANSFORM(loc_nQ) + loc_cCRLF
        FOR loc_nJ = 1 TO loc_nQ
            loc_cOut = loc_cOut + "  BIND evento=[" + TRANSFORM(laE[loc_nJ, 2]) + ;
                "] metodo=[" + TRANSFORM(laE[loc_nJ, 4]) + "]" + loc_cCRLF
        ENDFOR

        *-- mensagem de erro do BO zerada pelo funil FormParaRelatorio
        loc_oForm.this_oRelatorio.this_cMensagemErro = "MENSAGEM VELHA"
        loc_oForm.this_nNumLote = 1234567
        loc_oForm.BtnVisualizarClick()
        loc_cOut = loc_cOut + "MsgErroBO apos clique lote inexistente = [" + ;
                   ALLTRIM(loc_oForm.this_oRelatorio.this_cMensagemErro) + "]" + loc_cCRLF

        loc_oForm.Release()
    ENDIF
CATCH TO loc_oErro
    loc_cOut = loc_cOut + "EXCECAO: " + loc_oErro.Message + ;
               " LN=" + TRANSFORM(loc_oErro.LineNo) + ;
               " PROC=" + loc_oErro.Procedure + loc_cCRLF
ENDTRY

= STRTOFILE(loc_cOut, "C:\4c\tasks\task826\_f7\probe.txt")
QUIT
