* ProbeF6PickerSigIdVfn849.prg
* Prova, DENTRO da datasession privada do FormSigIdVfn (DataSession=2), que
* o FormBuscaAuxiliar aberto por AbrirLookupCanonico ENXERGA o cursor criado
* pelo chamador: a sessao do picker tem de ser a MESMA do form pai.
* Nao chama Show() - o picker eh MODAL e travaria o headless.
SET SAFETY OFF
SET RESOURCE OFF
SET CONSOLE OFF
SET DEFAULT TO C:\4c\projeto\app\start

PUBLIC gb_4c_ModoTeste, gcLogProbe
gb_4c_ModoTeste = .T.
gcLogProbe = "C:\4c\automation\_f6picker.log"
STRTOFILE("=== PROBE PICKER x DATASESSION - FormSigIdVfn ===" + CHR(13) + CHR(10), gcLogProbe)

DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
STRTOFILE("Handle: " + TRANSFORM(gnConnHandle) + CHR(13) + CHR(10), gcLogProbe, 1)

GarantirClasse("FormSigIdVfn")

LOCAL loForm
loForm = CREATEOBJECT("ProbeSigIdVfnPicker")
IF VARTYPE(loForm) = "O"
    loForm.ProvarPicker()
ELSE
    STRTOFILE("FALHA ao criar a subclasse de teste" + CHR(13) + CHR(10), gcLogProbe, 1)
ENDIF

STRTOFILE("=== FIM (sem travar em picker modal) ===" + CHR(13) + CHR(10), gcLogProbe, 1)
QUIT

DEFINE CLASS ProbeSigIdVfnPicker AS FormSigIdVfn
    PROCEDURE ProvarPicker()
        LOCAL loc_cSQL, loc_nRes, loc_oBusca

        STRTOFILE("pai (FormSigIdVfn).DataSessionId = " + ;
            TRANSFORM(THIS.DataSessionId) + CHR(13) + CHR(10), gcLogProbe, 1)

        *-- mesma 1a query do AbrirLookupCanonico, no cursor dele
        loc_cSQL = "SELECT codigos AS Cods, descrs AS Descs FROM SigCdGcr" + ;
                   " WHERE (codigos LIKE '111%' OR descrs LIKE '111%') ORDER BY codigos"
        loc_nRes = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LkpCanonico")
        STRTOFILE("cursor do CHAMADOR: res=" + TRANSFORM(loc_nRes) + " USED=" + ;
            TRANSFORM(USED("cursor_4c_LkpCanonico")) + " rows=" + ;
            TRANSFORM(IIF(USED("cursor_4c_LkpCanonico"), RECCOUNT("cursor_4c_LkpCanonico"), -1)) + ;
            CHR(13) + CHR(10), gcLogProbe, 1)

        loc_oBusca = CREATEOBJECT("ProbePickerAux")
        IF VARTYPE(loc_oBusca) = "O"
            STRTOFILE("picker.DataSessionId = " + TRANSFORM(loc_oBusca.DataSessionId) + ;
                "   (igual ao pai? " + ;
                TRANSFORM(loc_oBusca.DataSessionId = THIS.DataSessionId) + ")" + ;
                CHR(13) + CHR(10), gcLogProbe, 1)
            loc_oBusca.DefinirCursor("cursor_4c_LkpCanonico", "Cods", "Descs", "Grupo de Estoque")
            STRTOFILE("picker ENXERGA o cursor do chamador = " + ;
                TRANSFORM(loc_oBusca.PickerVeCursor()) + "  rows=" + ;
                TRANSFORM(loc_oBusca.PickerConta()) + CHR(13) + CHR(10), gcLogProbe, 1)
            loc_oBusca.Release()
        ENDIF

        IF USED("cursor_4c_LkpCanonico")
            USE IN cursor_4c_LkpCanonico
        ENDIF
    ENDPROC
ENDDEFINE

DEFINE CLASS ProbePickerAux AS FormBuscaAuxiliar
    *-- Metodos de MEDICAO: rodam DENTRO da datasession do picker
    PROCEDURE PickerVeCursor()
        RETURN USED(THIS.this_cCursorDestino)
    ENDPROC
    PROCEDURE PickerConta()
        RETURN IIF(USED(THIS.this_cCursorDestino), RECCOUNT(THIS.this_cCursorDestino), -1)
    ENDPROC
ENDDEFINE
