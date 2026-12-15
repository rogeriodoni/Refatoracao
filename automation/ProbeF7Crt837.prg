*-- ProbeF7Crt837.prg - prova a Fase 7 do FormSigAtCrt (task837):
*   instancia o form, confere os BINDEVENT dos 4 botoes, o escopo PUBLIC dos
*   handlers e o guard de datas do BtnVisualizarClick. Nao imprime nada.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
PUBLIC gcLog
gcLog = "C:\4c\automation\_probe_f7crt837.txt"
STRTOFILE("INICIO" + CHR(13) + CHR(10), gcLog)

DO ("C:\4c\projeto\app\start\config.prg")
ConfigurarAmbiente()

*-- Flags de teste DEPOIS do ConfigurarAmbiente (declaradas antes, o
*   config.prg as perde e o MESSAGEBOX volta a bloquear o processo)
PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
gb_4c_ModoTeste = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\_probe_f7crt837_msg.txt"
STRTOFILE("", gc_4c_ArquivoErroTeste)
PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
LogF7("gnConnHandle=" + TRANSFORM(gnConnHandle))
IF gnConnHandle > 0
    SQLSETPROP(gnConnHandle, "QueryTimeOut", 60)
    SQLSETPROP(gnConnHandle, "DispWarnings", .F.)
    IF TYPE("go_4c_Sistema") = "O"
        go_4c_Sistema.cCodEmpresa = "001"
    ENDIF
ENDIF
GarantirClasse("FormSigAtCrt")

LOCAL loF, loE, lnI, lnQtd
LOCAL ARRAY laB[1, 1]

TRY
    loF = CREATEOBJECT("FormSigAtCrt")
CATCH TO loE
    loF = .NULL.
    LogF7("CREATEOBJECT ERRO: " + loE.Message + " LN=" + TRANSFORM(loE.LineNo) + " PROC=" + loE.Procedure)
ENDTRY

LogF7("form VARTYPE=" + VARTYPE(loF))

IF VARTYPE(loF) = "O"
    LogF7("Caption=[" + loF.Caption + "] ButtonCount=" + TRANSFORM(loF.cmg_4c_Botoes.ButtonCount))

    *-- 1) Handlers existem e sao PUBLIC (PEMSTATUS atributo 2 = Protected)
    FOR lnI = 1 TO 4
        LOCAL lcM
        lcM = GETWORDNUM("BtnVisualizarClick BtnImprimirClick BtnExcelClick BtnEncerrarClick", lnI)
        LogF7("metodo " + lcM + " existe=" + TRANSFORM(PEMSTATUS(loF, lcM, 5)) + ;
              " protected=" + TRANSFORM(PEMSTATUS(loF, lcM, 2)))
    ENDFOR

    *-- 2) BINDEVENT de cada botao
    FOR lnI = 1 TO 4
        lnQtd = AEVENTS(laB, loF.cmg_4c_Botoes.Buttons(lnI))
        IF lnQtd > 0
            LogF7("Buttons(" + TRANSFORM(lnI) + ") bindings=" + TRANSFORM(lnQtd) + ;
                  " evento=" + TRANSFORM(laB[1, 2]) + " delegate=" + TRANSFORM(laB[1, 4]))
        ELSE
            LogF7("Buttons(" + TRANSFORM(lnI) + ") bindings=0  <<< SEM BINDEVENT")
        ENDIF
    ENDFOR

    *-- 3) Guard de datas: zerar as datas e acionar Visualizar
    loF.pgf_4c_Paginas.Page1.txt_4c_DtInicial.Value = {}
    loF.pgf_4c_Paginas.Page1.txt_4c_DtFinal.Value   = {}
    TRY
        loF.BtnVisualizarClick()
        LogF7("BtnVisualizarClick com datas vazias: retornou sem excecao")
    CATCH TO loE
        LogF7("BtnVisualizarClick ERRO: " + loE.Message + " LN=" + TRANSFORM(loE.LineNo) + " PROC=" + loE.Procedure)
    ENDTRY
    IF FILE(gc_4c_ArquivoErroTeste)
        LogF7("MSG=[" + STRTRAN(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13), " "), CHR(10), "") + "]")
    ELSE
        LogF7("MSG=<arquivo de mensagem nao criado>")
    ENDIF

    loF.Release()
ENDIF

LogF7("FIM")
QUIT

PROCEDURE LogF7(pcTexto)
    STRTOFILE(pcTexto + CHR(13) + CHR(10), gcLog, 1)
ENDPROC
