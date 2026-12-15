*==============================================================================
* ProbeF4SigIdRpr864.prg - Fase 4 de FormSigIdRpr (task864)
* Compila e INSTANCIA o form (gb_4c_ModoTeste) e confere a grade/botoes.
* Execucao unattended: SET SAFETY OFF + SET RESOURCE OFF obrigatorios.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gb_4c_ValidandoUI, gc_4c_ArquivoErroTeste
gb_4c_ModoTeste        = .T.
gb_4c_ValidandoUI      = .F.
gc_4c_ArquivoErroTeste = "C:\4c\automation\_f4sigidrpr864_erros.txt"

LOCAL lcOut, loForm, loErro, lcPrg, lcFxp, loG

lcOut = ""

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

*-- Compilar o form (apagar o .fxp antes: COMPILE pode nao reescrever)
lcPrg = "C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.prg"
lcFxp = "C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.fxp"
IF FILE(lcFxp)
    DELETE FILE (lcFxp)
ENDIF
COMPILE (lcPrg)
lcOut = lcOut + "FXP gerado: " + TRANSFORM(FILE(lcFxp)) + CHR(13) + CHR(10)
IF FILE("C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.err")
    lcOut = lcOut + "ERR: " + FILETOSTR("C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.err") + CHR(13) + CHR(10)
ELSE
    lcOut = lcOut + "ERR: (nenhum)" + CHR(13) + CHR(10)
ENDIF

TRY
    GarantirClasse("FormSigIdRpr")
    loForm = CREATEOBJECT("FormSigIdRpr")

    lcOut = lcOut + "VARTYPE(form)=" + VARTYPE(loForm) + CHR(13) + CHR(10)

    IF VARTYPE(loForm) = "O"
        lcOut = lcOut + "Form " + TRANSFORM(loForm.Width) + "x" + TRANSFORM(loForm.Height) + ;
            " DataSessionId=" + TRANSFORM(loForm.DataSessionId) + CHR(13) + CHR(10)
        lcOut = lcOut + "Caption=[" + loForm.Caption + "]" + CHR(13) + CHR(10)

        lcOut = lcOut + "grd_4c_Dados existe=" + TRANSFORM(PEMSTATUS(loForm, "grd_4c_Dados", 5)) + CHR(13) + CHR(10)
        loG = loForm.grd_4c_Dados
        lcOut = lcOut + "  Top/Left/W/H=" + TRANSFORM(loG.Top) + "/" + TRANSFORM(loG.Left) + "/" + ;
            TRANSFORM(loG.Width) + "/" + TRANSFORM(loG.Height) + CHR(13) + CHR(10)
        lcOut = lcOut + "  ColumnCount=" + TRANSFORM(loG.ColumnCount) + ;
            " RecordSource=[" + loG.RecordSource + "]" + ;
            " RowHeight=" + TRANSFORM(loG.RowHeight) + ;
            " Visible=" + TRANSFORM(loG.Visible) + CHR(13) + CHR(10)
        lcOut = lcOut + "  Col1 CS=[" + loG.Column1.ControlSource + "] W=" + TRANSFORM(loG.Column1.Width) + ;
            " Hdr=[" + loG.Column1.Header1.Caption + "] HdrFont=" + loG.Column1.Header1.FontName + CHR(13) + CHR(10)
        lcOut = lcOut + "  Col2 CS=[" + loG.Column2.ControlSource + "] W=" + TRANSFORM(loG.Column2.Width) + ;
            " Hdr=[" + loG.Column2.Header1.Caption + "] HdrFont=" + loG.Column2.Header1.FontName + CHR(13) + CHR(10)
        lcOut = lcOut + "  RecordMark=" + TRANSFORM(loG.RecordMark) + " DeleteMark=" + TRANSFORM(loG.DeleteMark) + ;
            " ReadOnly=" + TRANSFORM(loG.ReadOnly) + " Panel=" + TRANSFORM(loG.Panel) + CHR(13) + CHR(10)

        lcOut = lcOut + "cmd_4c_Processar existe=" + TRANSFORM(PEMSTATUS(loForm, "cmd_4c_Processar", 5)) + CHR(13) + CHR(10)
        lcOut = lcOut + "  T/L/W/H=" + TRANSFORM(loForm.cmd_4c_Processar.Top) + "/" + ;
            TRANSFORM(loForm.cmd_4c_Processar.Left) + "/" + TRANSFORM(loForm.cmd_4c_Processar.Width) + "/" + ;
            TRANSFORM(loForm.cmd_4c_Processar.Height) + " Cap=[" + loForm.cmd_4c_Processar.Caption + "]" + CHR(13) + CHR(10)
        lcOut = lcOut + "  Picture existe=" + TRANSFORM(FILE(loForm.cmd_4c_Processar.Picture)) + ;
            " [" + loForm.cmd_4c_Processar.Picture + "]" + CHR(13) + CHR(10)

        lcOut = lcOut + "cmd_4c_Sair existe=" + TRANSFORM(PEMSTATUS(loForm, "cmd_4c_Sair", 5)) + CHR(13) + CHR(10)
        lcOut = lcOut + "  T/L/W/H=" + TRANSFORM(loForm.cmd_4c_Sair.Top) + "/" + ;
            TRANSFORM(loForm.cmd_4c_Sair.Left) + "/" + TRANSFORM(loForm.cmd_4c_Sair.Width) + "/" + ;
            TRANSFORM(loForm.cmd_4c_Sair.Height) + " Cap=[" + loForm.cmd_4c_Sair.Caption + "]" + ;
            " Cancel=" + TRANSFORM(loForm.cmd_4c_Sair.Cancel) + CHR(13) + CHR(10)
        lcOut = lcOut + "  Picture existe=" + TRANSFORM(FILE(loForm.cmd_4c_Sair.Picture)) + ;
            " [" + loForm.cmd_4c_Sair.Picture + "]" + CHR(13) + CHR(10)

        *-- Ordem de criacao: a faixa tem de ser o 1o controle (desenha por baixo)
        lcOut = lcOut + "ControlCount=" + TRANSFORM(loForm.ControlCount) + CHR(13) + CHR(10)
        FOR lnI = 1 TO loForm.ControlCount
            lcOut = lcOut + "  [" + TRANSFORM(lnI) + "] " + loForm.Controls(lnI).Name + CHR(13) + CHR(10)
        ENDFOR

        *-- Cursor da grade e funil de carga. O PROBE roda na sessao 1 e o form
        *-- eh DataSession = 2: sem entrar na sessao privada, USED/RECCOUNT
        *-- devolvem .F./"Alias is not found" - artefato do probe, nao do form.
        lnDsProbe = SET("Datasession")
        SET DATASESSION TO (loForm.DataSessionId)
        lcOut = lcOut + "cursor=[" + loForm.this_cCursorOperacoes + "] USED=" + ;
            TRANSFORM(USED(loForm.this_cCursorOperacoes)) + " RECCOUNT=" + ;
            TRANSFORM(RECCOUNT(loForm.this_cCursorOperacoes)) + CHR(13) + CHR(10)
        SET DATASESSION TO (lnDsProbe)
        lcOut = lcOut + "CarregarDados()=" + TRANSFORM(loForm.CarregarDados()) + CHR(13) + CHR(10)
        lcOut = lcOut + "VincularGradeOperacoes()=" + TRANSFORM(loForm.VincularGradeOperacoes()) + CHR(13) + CHR(10)
        lcOut = lcOut + "  apos rebind: Col1.W=" + TRANSFORM(loG.Column1.Width) + ;
            " Col2.W=" + TRANSFORM(loG.Column2.Width) + ;
            " Hdr1=[" + loG.Column1.Header1.Caption + "] Hdr2=[" + loG.Column2.Header1.Caption + "]" + CHR(13) + CHR(10)

        *-- BtnProcessarClick com a grade VAZIA: tem de avisar e NAO abrir dialogo
        *-- (MsgAviso fica suprimido em modo teste; se o dialogo abrisse, o
        *-- Show modal penduraria o processo e este arquivo nunca seria gravado)
        loForm.BtnProcessarClick()
        lnDsProbe = SET("Datasession")
        SET DATASESSION TO (loForm.DataSessionId)
        lcOut = lcOut + "apos Processar(grade vazia): RECCOUNT=" + ;
            TRANSFORM(RECCOUNT(loForm.this_cCursorOperacoes)) + ;
            " Enabled=" + TRANSFORM(loForm.Enabled) + ;
            " Processando=" + TRANSFORM(loForm.this_lProcessando) + CHR(13) + CHR(10)
        SET DATASESSION TO (lnDsProbe)

        loForm.Release()
        loForm = .NULL.
        lcOut = lcOut + "RESULTADO: OK" + CHR(13) + CHR(10)
    ELSE
        lcOut = lcOut + "RESULTADO: FALHA - CREATEOBJECT nao devolveu objeto" + CHR(13) + CHR(10)
    ENDIF
CATCH TO loErro
    lcOut = lcOut + "EXCECAO: " + loErro.Message + CHR(13) + CHR(10) + ;
        "  Linha: " + TRANSFORM(loErro.LineNo) + CHR(13) + CHR(10) + ;
        "  Procedure: " + loErro.Procedure + CHR(13) + CHR(10)
ENDTRY

STRTOFILE(lcOut, "C:\4c\automation\_f4sigidrpr864_probe.txt")
QUIT
