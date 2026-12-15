* ProbeF3SigIdRpr864.prg
* Instancia FormSigIdRpr (Fase 3 da task864) headless e LE os observaveis.
* Compilar nao prova que o Init roda: propriedade inexistente, AddObject
* duplicado e metodo ausente so estouram em RUNTIME, dentro do TRY do form.
*
* NAO chama ConfigurarAmbiente() - ela nao retorna nesta maquina; carrega a
* mao so as dependencias do form.
SET SAFETY OFF
SET RESOURCE OFF

PUBLIC gnConnHandle, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
gnConnHandle           = 0
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\_f3sigidrpr864_dialogs.txt"

LOCAL loc_cOut, loc_cRel, loc_oForm, loc_oErro, loc_oCnt, loc_nSessao

loc_cOut = "C:\4c\automation\_f3sigidrpr864_probe.txt"
STRTOFILE("ETAPA 1 - carregando dependencias" + CHR(13) + CHR(10), loc_cOut)

DO ("C:\4c\projeto\app\start\config.prg")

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
SET PROCEDURE TO (gcCaminhoClasses + "SigIdRprBO.prg")   ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSigIdRpr.prg") ADDITIVE

STRTOFILE("ETAPA 2 - CREATEOBJECT(FormSigIdRpr)" + CHR(13) + CHR(10), loc_cOut, 1)

loc_oForm = .NULL.
TRY
    loc_oForm = CREATEOBJECT("FormSigIdRpr")
CATCH TO loc_oErro
    STRTOFILE("EXCECAO: " + loc_oErro.Message + " | LN=" + ;
              TRANSFORM(loc_oErro.LineNo) + " | PROC=" + loc_oErro.Procedure + ;
              CHR(13) + CHR(10), loc_cOut, 1)
ENDTRY

STRTOFILE("VARTYPE(loForm) = [" + VARTYPE(loc_oForm) + "]" + CHR(13) + CHR(10), loc_cOut, 1)

IF VARTYPE(loc_oForm) = "O"
    loc_cRel = ""
    loc_cRel = loc_cRel + "Name          = [" + loc_oForm.Name + "]" + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "Caption       = [" + loc_oForm.Caption + "]" + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "Width/Height  = " + TRANSFORM(loc_oForm.Width) + " x " + ;
                          TRANSFORM(loc_oForm.Height) + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "WindowType    = " + TRANSFORM(loc_oForm.WindowType) + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "TitleBar      = " + TRANSFORM(loc_oForm.TitleBar) + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "DataSessionId = " + TRANSFORM(loc_oForm.DataSessionId) + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "Picture       = [" + loc_oForm.Picture + "]" + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "ControlCount  = " + TRANSFORM(loc_oForm.ControlCount) + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "MsgErroInit   = [" + loc_oForm.this_cMensagemErro + "]" + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "BO            = [" + VARTYPE(loc_oForm.this_oBusinessObject) + "]" + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "CursorGrade   = [" + loc_oForm.this_cCursorOperacoes + "]" + CHR(13) + CHR(10)
    STRTOFILE(loc_cRel, loc_cOut, 1)

    *-- Cabecalho
    IF PEMSTATUS(loc_oForm, "cnt_4c_Sombra", 5)
        loc_oCnt = loc_oForm.cnt_4c_Sombra
        loc_cRel = "cnt_4c_Sombra: Top=" + TRANSFORM(loc_oCnt.Top) + ;
                   " Left=" + TRANSFORM(loc_oCnt.Left) + ;
                   " W=" + TRANSFORM(loc_oCnt.Width) + ;
                   " H=" + TRANSFORM(loc_oCnt.Height) + ;
                   " BackColor=" + TRANSFORM(loc_oCnt.BackColor) + ;
                   " BackStyle=" + TRANSFORM(loc_oCnt.BackStyle) + ;
                   " Visible=" + TRANSFORM(loc_oCnt.Visible) + ;
                   " Filhos=" + TRANSFORM(loc_oCnt.ControlCount) + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "  lbl_4c_LblSombra: Cap=[" + loc_oCnt.lbl_4c_LblSombra.Caption + ;
                   "] Top=" + TRANSFORM(loc_oCnt.lbl_4c_LblSombra.Top) + ;
                   " W=" + TRANSFORM(loc_oCnt.lbl_4c_LblSombra.Width) + ;
                   " H=" + TRANSFORM(loc_oCnt.lbl_4c_LblSombra.Height) + ;
                   " Fonte=" + loc_oCnt.lbl_4c_LblSombra.FontName + "/" + ;
                   TRANSFORM(loc_oCnt.lbl_4c_LblSombra.FontSize) + ;
                   " Fore=" + TRANSFORM(loc_oCnt.lbl_4c_LblSombra.ForeColor) + ;
                   " Visible=" + TRANSFORM(loc_oCnt.lbl_4c_LblSombra.Visible) + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "  lbl_4c_LblTitulo: Cap=[" + loc_oCnt.lbl_4c_LblTitulo.Caption + ;
                   "] Top=" + TRANSFORM(loc_oCnt.lbl_4c_LblTitulo.Top) + ;
                   " W=" + TRANSFORM(loc_oCnt.lbl_4c_LblTitulo.Width) + ;
                   " H=" + TRANSFORM(loc_oCnt.lbl_4c_LblTitulo.Height) + ;
                   " Fonte=" + loc_oCnt.lbl_4c_LblTitulo.FontName + "/" + ;
                   TRANSFORM(loc_oCnt.lbl_4c_LblTitulo.FontSize) + ;
                   " Fore=" + TRANSFORM(loc_oCnt.lbl_4c_LblTitulo.ForeColor) + ;
                   " Visible=" + TRANSFORM(loc_oCnt.lbl_4c_LblTitulo.Visible) + CHR(13) + CHR(10)
        STRTOFILE(loc_cRel, loc_cOut, 1)
    ELSE
        STRTOFILE("FALHA: cnt_4c_Sombra NAO existe" + CHR(13) + CHR(10), loc_cOut, 1)
    ENDIF

    *-- Cursor da grade vive na datasession PRIVADA do form
    loc_nSessao = SET("DATASESSION")
    SET DATASESSION TO loc_oForm.DataSessionId
    STRTOFILE("USED(cursor grade) = " + ;
              TRANSFORM(USED(loc_oForm.this_cCursorOperacoes)) + ;
              " RECCOUNT = " + TRANSFORM(IIF(USED(loc_oForm.this_cCursorOperacoes), ;
              RECCOUNT(loc_oForm.this_cCursorOperacoes), -1)) + ;
              " DELETED = " + SET("DELETED") + " EXACT = " + SET("EXACT") + ;
              " DATE = " + SET("DATE") + CHR(13) + CHR(10), loc_cOut, 1)
    SET DATASESSION TO loc_nSessao

    loc_oForm.Release()
    loc_oForm = .NULL.
    STRTOFILE("ETAPA 3 - Release OK" + CHR(13) + CHR(10), loc_cOut, 1)
ENDIF

STRTOFILE("FIM" + CHR(13) + CHR(10), loc_cOut, 1)

QUIT
