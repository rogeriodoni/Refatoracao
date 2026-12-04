*-- Mede: Timer criado por AddObject + BINDEVENT dispara durante modal e o
*-- Hide() dentro dele devolve o Show()? (padrao do projeto: FormSigOpZom)
SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gcLogProbe
gcLogProbe = "C:\Users\roger\AppData\Local\Temp\probe824c.txt"
=STRTOFILE("INICIO" + CHR(13) + CHR(10), gcLogProbe)

LOCAL loF
loF = CREATEOBJECT("TesteTimerBindevent")
=STRTOFILE("C-ANTES-SHOW" + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Show()
=STRTOFILE("C-DEPOIS-SHOW vartype=" + VARTYPE(loF) + " visible=" + TRANSFORM(loF.Visible) + CHR(13) + CHR(10), gcLogProbe, 1)
=STRTOFILE("C-handler rodou=" + TRANSFORM(loF.this_nDisparos) + " marca=[" + loF.this_cMarca + "]" + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Release()
=STRTOFILE("C-RELEASE-OK / FIM" + CHR(13) + CHR(10), gcLogProbe, 1)
QUIT

DEFINE CLASS TesteTimerBindevent AS Form
    WindowType   = 1
    Caption      = "Teste BINDEVENT Timer"
    this_nDisparos = 0
    this_cMarca    = ""

    PROCEDURE Init()
        THIS.AddObject("tmr_4c_Fecha", "Timer")
        WITH THIS.tmr_4c_Fecha
            .Interval = 0
            .Enabled  = .F.
        ENDWITH
        BINDEVENT(THIS.tmr_4c_Fecha, "Timer", THIS, "TimerFecha")
        RETURN .T.
    ENDPROC

    PROCEDURE Activate()
        IF THIS.this_nDisparos > 0
            RETURN
        ENDIF
        =STRTOFILE("   [Activate] arma timer" + CHR(13) + CHR(10), gcLogProbe, 1)
        THIS.tmr_4c_Fecha.Interval = 10
        THIS.tmr_4c_Fecha.Enabled  = .T.
    ENDPROC

    PROCEDURE TimerFecha()
        THIS.tmr_4c_Fecha.Enabled = .F.
        THIS.this_nDisparos = THIS.this_nDisparos + 1
        =STRTOFILE("   [TimerFecha] antes do Hide" + CHR(13) + CHR(10), gcLogProbe, 1)
        THIS.Hide()
        =STRTOFILE("   [TimerFecha] depois do Hide" + CHR(13) + CHR(10), gcLogProbe, 1)
        THIS.this_cMarca = "PASSOU"
    ENDPROC
ENDDEFINE
