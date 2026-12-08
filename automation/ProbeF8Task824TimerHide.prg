*-- Mede DUAS alternativas ao Hide() dentro do Activate (que PENDURA o modal):
*--   B) Hide() a partir de um Timer armado pelo Activate
*--   D) QueryUnload -> Hide + NODEFAULT sob WM_CLOSE (Alt+F4)
SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gcLogProbe
gcLogProbe = "C:\Users\roger\AppData\Local\Temp\probe824b.txt"
=STRTOFILE("INICIO" + CHR(13) + CHR(10), gcLogProbe)

LOCAL loF

*== CASO B: Activate arma Timer; o Timer chama Hide()
loF = CREATEOBJECT("TesteHideViaTimer")
=STRTOFILE("B-ANTES-SHOW" + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Show()
=STRTOFILE("B-DEPOIS-SHOW vartype=" + VARTYPE(loF) + CHR(13) + CHR(10), gcLogProbe, 1)
=STRTOFILE("B-visible=" + TRANSFORM(loF.Visible) + " marca=[" + loF.this_cMarca + "]" + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Release()
=STRTOFILE("B-RELEASE-OK" + CHR(13) + CHR(10), gcLogProbe, 1)

*== CASO B2: segundo Show() na MESMA instancia (reabertura)
loF = CREATEOBJECT("TesteHideViaTimer")
loF.Show()
=STRTOFILE("B2-SHOW1 ativou=" + TRANSFORM(loF.this_nAtivou) + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Show()
=STRTOFILE("B2-SHOW2 ativou=" + TRANSFORM(loF.this_nAtivou) + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Release()
=STRTOFILE("B2-RELEASE-OK" + CHR(13) + CHR(10), gcLogProbe, 1)

*== CASO D: Alt+F4 (WM_CLOSE) com QueryUnload -> Hide + NODEFAULT
DECLARE INTEGER SendMessage IN user32 INTEGER hWnd, INTEGER Msg, INTEGER wParam, INTEGER lParam
loF = CREATEOBJECT("TesteQueryUnloadHide")
=STRTOFILE("D-ANTES-SHOW" + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Show()
=STRTOFILE("D-DEPOIS-SHOW vartype=" + VARTYPE(loF) + " isnull=" + TRANSFORM(ISNULL(loF)) + CHR(13) + CHR(10), gcLogProbe, 1)
=STRTOFILE("D-visible=" + TRANSFORM(loF.Visible) + " passouQU=" + TRANSFORM(loF.this_lPassouQueryUnload) + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Release()
=STRTOFILE("D-RELEASE-OK" + CHR(13) + CHR(10), gcLogProbe, 1)

=STRTOFILE("FIM" + CHR(13) + CHR(10), gcLogProbe, 1)
QUIT

DEFINE CLASS TesteHideViaTimer AS Form
    WindowType = 1
    Caption    = "Teste Timer"
    this_nAtivou = 0
    this_cMarca  = ""
    ADD OBJECT tmr_fecha AS Timer WITH Interval = 0, Enabled = .F.

    PROCEDURE Activate()
        THIS.this_nAtivou = THIS.this_nAtivou + 1
        =STRTOFILE("   [Activate #" + TRANSFORM(THIS.this_nAtivou) + "] arma timer" + CHR(13) + CHR(10), gcLogProbe, 1)
        THIS.tmr_fecha.Interval = 10
        THIS.tmr_fecha.Enabled  = .T.
    ENDPROC

    PROCEDURE tmr_fecha.Timer()
        THIS.Enabled = .F.
        =STRTOFILE("   [Timer antes Hide]" + CHR(13) + CHR(10), gcLogProbe, 1)
        THISFORM.Hide()
        =STRTOFILE("   [Timer depois Hide]" + CHR(13) + CHR(10), gcLogProbe, 1)
        THISFORM.this_cMarca = "PASSOU"
    ENDPROC
ENDDEFINE

DEFINE CLASS TesteQueryUnloadHide AS Form
    WindowType  = 1
    Caption     = "Teste QueryUnload"
    TitleBar    = 0
    ControlBox  = .F.
    this_lPassouQueryUnload = .F.
    ADD OBJECT tmr_close AS Timer WITH Interval = 0, Enabled = .F.

    PROCEDURE Activate()
        =STRTOFILE("   [D-Activate] arma timer do WM_CLOSE" + CHR(13) + CHR(10), gcLogProbe, 1)
        THIS.tmr_close.Interval = 10
        THIS.tmr_close.Enabled  = .T.
    ENDPROC

    PROCEDURE tmr_close.Timer()
        THIS.Enabled = .F.
        =STRTOFILE("   [D-Timer] envia WM_CLOSE" + CHR(13) + CHR(10), gcLogProbe, 1)
        =SendMessage(THISFORM.HWnd, 0x0010, 0, 0)
        =STRTOFILE("   [D-Timer] WM_CLOSE enviado" + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDPROC

    PROCEDURE QueryUnload()
        THIS.this_lPassouQueryUnload = .T.
        =STRTOFILE("   [D-QueryUnload] Hide + NODEFAULT" + CHR(13) + CHR(10), gcLogProbe, 1)
        THIS.Hide()
        NODEFAULT
    ENDPROC
ENDDEFINE
