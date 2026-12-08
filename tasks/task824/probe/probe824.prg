SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gb_4c_ValidandoUI, gnConnHandle
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\tasks\task824\probe\probe824_dialogs.txt"
gb_4c_ValidandoUI      = .T.
gnConnHandle           = 0

LOCAL lcSaida, lcRes
lcSaida = "C:\4c\tasks\task824\probe\probe824.txt"
STRTOFILE("ETAPA 1 - config.prg" + CHR(13) + CHR(10), lcSaida)

DO config.prg

STRTOFILE("ETAPA 2 - SET PATH / SET PROCEDURE" + CHR(13) + CHR(10), lcSaida, 1)

SET PATH TO (gcCaminhoBase + "," + gcCaminhoClasses + "," + gcCaminhoUtils + ;
             "," + gcCaminhoForms + "," + gcCaminhoIcones)

SET PROCEDURE TO (gcCaminhoClasses + "dataaccess.prg")   ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "businessbase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "formbase.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "gridbase.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormErro.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "functions.prg")    ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "messages.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "validators.prg")   ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "SIGIMAGEBO.prg")   ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSIGIMAGE.prg") ADDITIVE

STRTOFILE("ETAPA 3 - CREATEOBJECT SIGIMAGEBO" + CHR(13) + CHR(10), lcSaida, 1)

LOCAL loBO, loErro
TRY
    loBO = CREATEOBJECT("SIGIMAGEBO")
    STRTOFILE("BO VARTYPE=" + VARTYPE(loBO) + CHR(13) + CHR(10), lcSaida, 1)
CATCH TO loErro
    STRTOFILE("BO ERRO=" + loErro.Message + " LN=" + TRANSFORM(loErro.LineNo) + CHR(13) + CHR(10), lcSaida, 1)
ENDTRY

STRTOFILE("ETAPA 4 - CREATEOBJECT FormSIGIMAGE" + CHR(13) + CHR(10), lcSaida, 1)

LOCAL loForm, loErro2
TRY
    loForm = CREATEOBJECT("FormSIGIMAGE")
    STRTOFILE("FORM VARTYPE=" + VARTYPE(loForm) + CHR(13) + CHR(10), lcSaida, 1)
CATCH TO loErro2
    STRTOFILE("FORM ERRO=" + loErro2.Message + " LN=" + TRANSFORM(loErro2.LineNo) + ;
        " PROC=" + loErro2.Procedure + CHR(13) + CHR(10), lcSaida, 1)
ENDTRY

STRTOFILE("ETAPA 5 - inspecao" + CHR(13) + CHR(10), lcSaida, 1)

TRY
    IF VARTYPE(loForm) = "O"
        lcRes = "Caption=[" + loForm.Caption + "]" + CHR(13) + CHR(10) + ;
            "BaseClass=[" + loForm.BaseClass + "]" + CHR(13) + CHR(10) + ;
            "Width=" + TRANSFORM(loForm.Width) + " Height=" + TRANSFORM(loForm.Height) + CHR(13) + CHR(10) + ;
            "TitleBar=" + TRANSFORM(loForm.TitleBar) + " ControlBox=" + TRANSFORM(loForm.ControlBox) + ;
            " WindowType=" + TRANSFORM(loForm.WindowType) + " DataSession=" + TRANSFORM(loForm.DataSession) + CHR(13) + CHR(10) + ;
            "Picture=[" + loForm.Picture + "]" + CHR(13) + CHR(10) + ;
            "ControlCount=" + TRANSFORM(loForm.ControlCount) + CHR(13) + CHR(10) + ;
            "BO VARTYPE=" + VARTYPE(loForm.this_oBusinessObject) + CHR(13) + CHR(10) + ;
            "ObterArquivoImagem=[" + loForm.ObterArquivoImagem() + "]" + CHR(13) + CHR(10)
        STRTOFILE(lcRes, lcSaida, 1)
    ENDIF
CATCH TO loErro3
    STRTOFILE("INSPECAO ERRO=" + loErro3.Message + CHR(13) + CHR(10), lcSaida, 1)
ENDTRY

TRY
    IF VARTYPE(loForm) = "O"
        lcRes = "cnt VARTYPE=" + VARTYPE(loForm.cnt_4c_Sombra) + ;
            " Visible=" + TRANSFORM(loForm.cnt_4c_Sombra.Visible) + ;
            " Top=" + TRANSFORM(loForm.cnt_4c_Sombra.Top) + ;
            " Width=" + TRANSFORM(loForm.cnt_4c_Sombra.Width) + ;
            " Height=" + TRANSFORM(loForm.cnt_4c_Sombra.Height) + ;
            " BackStyle=" + TRANSFORM(loForm.cnt_4c_Sombra.BackStyle) + ;
            " BackColor=" + TRANSFORM(loForm.cnt_4c_Sombra.BackColor) + CHR(13) + CHR(10)
        lcRes = lcRes + "lblSombra Cap=[" + loForm.cnt_4c_Sombra.lbl_4c_LblSombra.Caption + "]" + ;
            " Vis=" + TRANSFORM(loForm.cnt_4c_Sombra.lbl_4c_LblSombra.Visible) + ;
            " W=" + TRANSFORM(loForm.cnt_4c_Sombra.lbl_4c_LblSombra.Width) + ;
            " H=" + TRANSFORM(loForm.cnt_4c_Sombra.lbl_4c_LblSombra.Height) + ;
            " AutoSize=" + TRANSFORM(loForm.cnt_4c_Sombra.lbl_4c_LblSombra.AutoSize) + CHR(13) + CHR(10)
        lcRes = lcRes + "lblTitulo Cap=[" + loForm.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption + "]" + ;
            " Vis=" + TRANSFORM(loForm.cnt_4c_Sombra.lbl_4c_LblTitulo.Visible) + ;
            " W=" + TRANSFORM(loForm.cnt_4c_Sombra.lbl_4c_LblTitulo.Width) + ;
            " H=" + TRANSFORM(loForm.cnt_4c_Sombra.lbl_4c_LblTitulo.Height) + ;
            " FC=" + TRANSFORM(loForm.cnt_4c_Sombra.lbl_4c_LblTitulo.ForeColor) + ;
            " FS=" + TRANSFORM(loForm.cnt_4c_Sombra.lbl_4c_LblTitulo.FontSize) + CHR(13) + CHR(10)
        STRTOFILE(lcRes, lcSaida, 1)
    ENDIF
CATCH TO loErro4
    STRTOFILE("CABECALHO ERRO=" + loErro4.Message + CHR(13) + CHR(10), lcSaida, 1)
ENDTRY

TRY
    IF VARTYPE(loForm) = "O"
        loForm.Release()
        STRTOFILE("RELEASE OK" + CHR(13) + CHR(10), lcSaida, 1)
    ENDIF
CATCH TO loErro5
    STRTOFILE("RELEASE ERRO=" + loErro5.Message + CHR(13) + CHR(10), lcSaida, 1)
ENDTRY

STRTOFILE("FIM" + CHR(13) + CHR(10), lcSaida, 1)
QUIT
