*==============================================================================
* ProbeF7Task831.prg - MEDE o roteamento do ESC em dialogo MODAL cujo botao
* Encerrar tem Cancel = .T. e o Click ligado por BINDEVENT (a forma do
* FormSigSerPr / task831, e de todo dialogo filho do projeto).
*
* PERGUNTA: "THIS.Release() dentro de um delegate de BINDEVENT" chega a rodar
* quando o usuario aperta ESC, ou o Cancel = .T. so aciona o Click NATIVO do
* botao (que no projeto esta vazio) e o ESC fica inerte?
*
* TECNICA (ver memoria medir_evento_vfp9_headless): enfileirar KEYBOARD
* "{ESC}" PLAIN ANTES do Show(1). Em form modal o Show BLOQUEIA; se o ESC
* acionar o delegate, o Show DEVOLVE e o script segue. O Timer de 4s existe
* para o probe SEMPRE terminar e o veredito sair do LOG, nao de um timeout:
*   log com DELEGATE_BINDEVENT_DISPAROU -> o ESC chega ao delegate
*   log com apenas TIMER_FECHOU         -> o ESC NAO chega (defeito)
*
* RESULTADO MEDIDO (2026-12-05, VFP9 9.0):
*   INICIO / CRIADO vartype=O / DELEGATE_BINDEVENT_DISPAROU /
*   SHOW_RETORNOU vartype_pos=X
* Isto e: o ESC ACIONA o delegate (o botao NAO fica inerte) e o Release()
* dentro dele MATA a referencia do chamador (vartype X) - os dois fatos que o
* comentario de FormSigSerPr.BtnSairClick cita.
*
* USO: vfp9.exe -T automation\ProbeF7Task831.prg
*      (apagar antes C:\tmp\probe831\esc.fxp e esc.FXP - FXP velho roda codigo
*       antigo) e ler C:\tmp\probe831\esc.txt
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

#DEFINE LOG_ESC "C:\tmp\probe831\esc.txt"

LOCAL loc_oF
STRTOFILE("INICIO" + CHR(13) + CHR(10), LOG_ESC)

loc_oF = CREATEOBJECT("ProbeEscForm")
STRTOFILE("CRIADO vartype=" + VARTYPE(loc_oF) + CHR(13) + CHR(10), LOG_ESC, 1)

*-- Enfileira o ESC ANTES do Show(1): em form MODAL o Show bloqueia, e se o
*-- Cancel = .T. acionar o delegate o Show DEVOLVE e o script segue.
KEYBOARD "{ESC}" PLAIN
loc_oF.Show(1)

STRTOFILE("SHOW_RETORNOU vartype_pos=" + VARTYPE(loc_oF) + CHR(13) + CHR(10), LOG_ESC, 1)
QUIT


DEFINE CLASS ProbeEscForm AS Form
    Height      = 200
    Width       = 300
    TitleBar    = 0
    ControlBox  = .F.
    WindowType  = 1
    AutoCenter  = .T.

    PROCEDURE Init
        THIS.AddObject("cmd_4c_Sair", "CommandButton")
        WITH THIS.cmd_4c_Sair
            .Top     = 10
            .Left    = 10
            .Width   = 80
            .Height  = 40
            .Caption = "Encerrar"
            .Cancel  = .T.
            .Visible = .T.
        ENDWITH
        BINDEVENT(THIS.cmd_4c_Sair, "Click", THIS, "BtnSairClick")

        THIS.AddObject("tmr_probe", "ProbeEscTimer")
        THIS.tmr_probe.Interval = 4000
        THIS.tmr_probe.Enabled  = .T.
    ENDPROC

    PROCEDURE BtnSairClick
        STRTOFILE("DELEGATE_BINDEVENT_DISPAROU" + CHR(13) + CHR(10), LOG_ESC, 1)
        THIS.Release()
    ENDPROC

    PROCEDURE FecharPorTimer
        STRTOFILE("TIMER_FECHOU (ESC NAO chegou ao delegate)" + CHR(13) + CHR(10), LOG_ESC, 1)
        THIS.Release()
    ENDPROC
ENDDEFINE


DEFINE CLASS ProbeEscTimer AS Timer
    Interval = 0
    Enabled  = .F.

    PROCEDURE Timer
        THIS.Enabled = .F.
        THISFORM.FecharPorTimer()
    ENDPROC
ENDDEFINE
