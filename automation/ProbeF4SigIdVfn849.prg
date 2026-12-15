* ProbeF4SigIdVfn849.prg - instancia FormSigIdVfn (Fase 4 da task849) e mede
* o que a Fase 4 entregou: grade ligada, colunas, botoes e o funil de carga.
* Nao chama ConfigurarAmbiente() (bloqueia nesta maquina) - carrega a mao
* apenas as dependencias do form.
SET SAFETY OFF
SET RESOURCE OFF

loc_cOut = "C:\4c\automation\_f4vfn849_probe.txt"
ON ERROR STRTOFILE("ERRO VFP: " + MESSAGE() + " / LINHA " + TRANSFORM(LINENO()) + CHR(13) + CHR(10), loc_cOut, 1)
STRTOFILE("SMOKE_OK" + CHR(13) + CHR(10), loc_cOut)

CD C:\4c\projeto\app\start
DO config.prg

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
SET PROCEDURE TO (gcCaminhoClasses + "SigIdVfnBO.prg")   ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSigIdVfn.prg") ADDITIVE

PUBLIC gnConnHandle, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
gnConnHandle           = -1
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\_f4vfn849_initerr.txt"

STRTOFILE("DEPS_OK" + CHR(13) + CHR(10), loc_cOut, 1)

LOCAL loForm, loc_cRel, loc_nI, loc_oG
loForm = .NULL.
TRY
    loForm = CREATEOBJECT("FormSigIdVfn")
CATCH TO loEx
    STRTOFILE("CREATEOBJECT EXCECAO: " + loEx.Message + " / LINHA " + ;
              TRANSFORM(loEx.LineNo) + " / PROC " + loEx.Procedure + CHR(13) + CHR(10), loc_cOut, 1)
ENDTRY

loc_cRel = "VARTYPE(loForm)=" + VARTYPE(loForm) + CHR(13) + CHR(10)

IF VARTYPE(loForm) = "O"
    SET DATASESSION TO loForm.DataSessionId

    loc_cRel = loc_cRel + "Caption=[" + loForm.Caption + "]" + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "cursor_4c_Enc  USED=" + TRANSFORM(USED("cursor_4c_Enc")) + ;
               " RECCOUNT=" + TRANSFORM(IIF(USED("cursor_4c_Enc"), RECCOUNT("cursor_4c_Enc"), -1)) + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "cursor_4c_Dados USED=" + TRANSFORM(USED("cursor_4c_Dados")) + ;
               " FCOUNT=" + TRANSFORM(IIF(USED("cursor_4c_Dados"), FCOUNT("cursor_4c_Dados"), -1)) + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "TAGS Dados=" + TAG(1, "cursor_4c_Dados") + "/" + TAG(2, "cursor_4c_Dados") + CHR(13) + CHR(10)

    loc_cRel = loc_cRel + "grd_4c_Dados existe=" + TRANSFORM(PEMSTATUS(loForm, "grd_4c_Dados", 5)) + CHR(13) + CHR(10)

    IF PEMSTATUS(loForm, "grd_4c_Dados", 5)
        loc_oG = loForm.grd_4c_Dados
        loc_cRel = loc_cRel + "  Top/Left/W/H=" + TRANSFORM(loc_oG.Top) + "/" + TRANSFORM(loc_oG.Left) + ;
                   "/" + TRANSFORM(loc_oG.Width) + "/" + TRANSFORM(loc_oG.Height) + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "  ColumnCount=" + TRANSFORM(loc_oG.ColumnCount) + ;
                   " RecordSource=[" + loc_oG.RecordSource + "]" + ;
                   " RowHeight=" + TRANSFORM(loc_oG.RowHeight) + ;
                   " Visible=" + TRANSFORM(loc_oG.Visible) + ;
                   " RecordMark=" + TRANSFORM(loc_oG.RecordMark) + CHR(13) + CHR(10)
        FOR loc_nI = 1 TO loc_oG.ColumnCount
            loc_cRel = loc_cRel + "  Col" + TRANSFORM(loc_nI) + ;
                       " CS=[" + loc_oG.Columns(loc_nI).ControlSource + "]" + ;
                       " W=" + TRANSFORM(loc_oG.Columns(loc_nI).Width) + ;
                       " RO=" + TRANSFORM(loc_oG.Columns(loc_nI).ReadOnly) + ;
                       " Hdr=[" + loc_oG.Columns(loc_nI).Header1.Caption + "]" + ;
                       " Dyn=" + IIF(EMPTY(loc_oG.Columns(loc_nI).DynamicForeColor), "VAZIO", "SIM") + CHR(13) + CHR(10)
        ENDFOR
    ENDIF

    loc_cRel = loc_cRel + "cmd_4c_Ok existe=" + TRANSFORM(PEMSTATUS(loForm, "cmd_4c_Ok", 5)) + CHR(13) + CHR(10)
    IF PEMSTATUS(loForm, "cmd_4c_Ok", 5)
        loc_cRel = loc_cRel + "  Top/Left/W/H=" + TRANSFORM(loForm.cmd_4c_Ok.Top) + "/" + ;
                   TRANSFORM(loForm.cmd_4c_Ok.Left) + "/" + TRANSFORM(loForm.cmd_4c_Ok.Width) + "/" + ;
                   TRANSFORM(loForm.cmd_4c_Ok.Height) + " Cap=[" + loForm.cmd_4c_Ok.Caption + "]" + ;
                   " PicFILE=" + TRANSFORM(FILE(loForm.cmd_4c_Ok.Picture)) + ;
                   " Visible=" + TRANSFORM(loForm.cmd_4c_Ok.Visible) + CHR(13) + CHR(10)
    ENDIF

    loc_cRel = loc_cRel + "cmd_4c_Encerrar existe=" + TRANSFORM(PEMSTATUS(loForm, "cmd_4c_Encerrar", 5)) + CHR(13) + CHR(10)
    IF PEMSTATUS(loForm, "cmd_4c_Encerrar", 5)
        loc_cRel = loc_cRel + "  Top/Left/W/H=" + TRANSFORM(loForm.cmd_4c_Encerrar.Top) + "/" + ;
                   TRANSFORM(loForm.cmd_4c_Encerrar.Left) + "/" + TRANSFORM(loForm.cmd_4c_Encerrar.Width) + "/" + ;
                   TRANSFORM(loForm.cmd_4c_Encerrar.Height) + " Cap=[" + loForm.cmd_4c_Encerrar.Caption + "]" + ;
                   " Cancel=" + TRANSFORM(loForm.cmd_4c_Encerrar.Cancel) + ;
                   " PicFILE=" + TRANSFORM(FILE(loForm.cmd_4c_Encerrar.Picture)) + CHR(13) + CHR(10)
        LOCAL ARRAY laEv[1]
        loc_cRel = loc_cRel + "  BINDEVENT Click n=" + ;
                   TRANSFORM(AEVENTS(laEv, loForm.cmd_4c_Encerrar)) + " evento=[" + laEv[1,3] + "] metodo=[" + laEv[1,4] + "]" + CHR(13) + CHR(10)
    ENDIF

    *-- Funil de carga: sem conexao o BO devolve .F., mas o resto do caminho
    *-- (ZAP, montagem da chave de 29 chars, AtualizarGrade) tem de rodar limpo
    TRY
        loc_cRel = loc_cRel + "CarregarDados()=" + TRANSFORM(loForm.CarregarDados()) + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "  pos-carga: Dados RECCOUNT=" + TRANSFORM(RECCOUNT("cursor_4c_Dados")) + ;
                   " RecordSource=[" + loForm.grd_4c_Dados.RecordSource + "]" + ;
                   " ColumnCount=" + TRANSFORM(loForm.grd_4c_Dados.ColumnCount) + CHR(13) + CHR(10)
    CATCH TO loEx2
        loc_cRel = loc_cRel + "CarregarDados EXCECAO: " + loEx2.Message + " / LINHA " + ;
                   TRANSFORM(loEx2.LineNo) + " / PROC " + loEx2.Procedure + CHR(13) + CHR(10)
    ENDTRY

    *-- Chave posicional de 29 chars (SigOpEtq.empdopnums)
    loc_cRel = loc_cRel + "LEN(chave)=" + TRANSFORM(LEN(PADR(go_4c_Sistema.cCodEmpresa, 3) + ;
               PADR(cursor_4c_Enc.Dopps, 20) + STR(cursor_4c_Enc.Numps, 6))) + CHR(13) + CHR(10)

    SET DATASESSION TO 1
    loForm.Release()
    loc_cRel = loc_cRel + "Release OK" + CHR(13) + CHR(10)
ELSE
    IF FILE(gc_4c_ArquivoErroTeste)
        loc_cRel = loc_cRel + "INITERR: " + FILETOSTR(gc_4c_ArquivoErroTeste) + CHR(13) + CHR(10)
    ENDIF
ENDIF

STRTOFILE(loc_cRel, loc_cOut, 1)
QUIT
