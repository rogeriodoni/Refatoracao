SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
LOCAL loc_cOut, loc_oForm, loc_oCnt, loc_oErro

loc_cOut = ""
CD C:\4c\projeto\app\start
DO config.prg

gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\tasks\task826\_f5\probe_erros.txt"

TRY
    ConfigurarAmbiente()
    GarantirClasse("FormSigReLcq")
    loc_oForm = CREATEOBJECT("FormSigReLcq")
    loc_cOut = loc_cOut + "VARTYPE=" + VARTYPE(loc_oForm) + CHR(13) + CHR(10)
    IF VARTYPE(loc_oForm) = "O"
        loc_cOut = loc_cOut + "Caption=[" + loc_oForm.Caption + "]" + CHR(13) + CHR(10)
        loc_cOut = loc_cOut + "FORM  pgf=" + TRANSFORM(loc_oForm.pgf_4c_Paginas.TabIndex) + ;
                   " cmg=" + TRANSFORM(loc_oForm.cmg_4c_Botoes.TabIndex) + ;
                   " cab=" + TRANSFORM(loc_oForm.cnt_4c_Cabecalho.TabIndex) + CHR(13) + CHR(10)
        loc_oCnt = loc_oForm.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
        loc_cOut = loc_cOut + "CNT   SpecialEffect=" + TRANSFORM(loc_oCnt.SpecialEffect) + CHR(13) + CHR(10)
        loc_cOut = loc_cOut + "CBO   TabIndex=" + TRANSFORM(loc_oCnt.cbo_4c_CmbOrdem.TabIndex) + ;
                   " ListCount=" + TRANSFORM(loc_oCnt.cbo_4c_CmbOrdem.ListCount) + ;
                   " Value=[" + TRANSFORM(loc_oCnt.cbo_4c_CmbOrdem.Value) + "]" + ;
                   " RowSourceType=" + TRANSFORM(loc_oCnt.cbo_4c_CmbOrdem.RowSourceType) + CHR(13) + CHR(10)
        loc_cOut = loc_cOut + "CHK1  TabIndex=" + TRANSFORM(loc_oCnt.chk_4c_ChkImprimir.TabIndex) + ;
                   " Align=" + TRANSFORM(loc_oCnt.chk_4c_ChkImprimir.Alignment) + ;
                   " Bold=" + TRANSFORM(loc_oCnt.chk_4c_ChkImprimir.FontBold) + ;
                   " W=" + TRANSFORM(loc_oCnt.chk_4c_ChkImprimir.Width) + ;
                   " H=" + TRANSFORM(loc_oCnt.chk_4c_ChkImprimir.Height) + CHR(13) + CHR(10)
        loc_cOut = loc_cOut + "CHK2  TabIndex=" + TRANSFORM(loc_oCnt.chk_4c_ChkEmissor.TabIndex) + ;
                   " Align=" + TRANSFORM(loc_oCnt.chk_4c_ChkEmissor.Alignment) + ;
                   " Bold=" + TRANSFORM(loc_oCnt.chk_4c_ChkEmissor.FontBold) + ;
                   " W=" + TRANSFORM(loc_oCnt.chk_4c_ChkEmissor.Width) + ;
                   " H=" + TRANSFORM(loc_oCnt.chk_4c_ChkEmissor.Height) + CHR(13) + CHR(10)
        loc_cOut = loc_cOut + "LBL   TabIndex=" + TRANSFORM(loc_oCnt.lbl_4c_Label1.TabIndex) + ;
                   " Align=" + TRANSFORM(loc_oCnt.lbl_4c_Label1.Alignment) + ;
                   " Bold=" + TRANSFORM(loc_oCnt.lbl_4c_Label1.FontBold) + ;
                   " W=" + TRANSFORM(loc_oCnt.lbl_4c_Label1.Width) + ;
                   " H=" + TRANSFORM(loc_oCnt.lbl_4c_Label1.Height) + CHR(13) + CHR(10)
        loc_oForm.Release()
    ENDIF
CATCH TO loc_oErro
    loc_cOut = loc_cOut + "ERRO=" + loc_oErro.Message + ;
               " LN=" + TRANSFORM(loc_oErro.LineNo) + ;
               " PROC=" + loc_oErro.Procedure + CHR(13) + CHR(10)
ENDTRY

= STRTOFILE(loc_cOut, "C:\4c\tasks\task826\_f5\probe.txt")
QUIT
