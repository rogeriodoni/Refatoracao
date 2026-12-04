*-- Probe dos CAMINHOS DE FECHAMENTO do FormSIGIMAGE com a tela EXIBIDA
*-- (instanciar prova o Init, nao prova o fechamento).
*--   E1) Alt+F4 / WM_CLOSE  -> QueryUnload -> funil -> Hide
*--   E2) botao Encerrar     -> CmdEncerrarClick -> funil -> Hide
*--   E3) reabertura         -> segundo Show() na MESMA instancia
SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gcLogProbe, gnConnHandle, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
PUBLIC gc_4c_CaminhoIcones, gc_4c_CaminhoFramework, gc_4c_UsuarioLogado, gc_4c_CaminhoReports
gcLogProbe = "C:\Users\roger\AppData\Local\Temp\probe824e.txt"
=STRTOFILE("INICIO" + CHR(13) + CHR(10), gcLogProbe)

gnConnHandle           = -1
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\Users\roger\AppData\Local\Temp\probe824e_erros.txt"
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_CaminhoFramework = "C:\4c\Framework\"
gc_4c_CaminhoReports   = "C:\4c\projeto\app\reports\"
gc_4c_UsuarioLogado    = "TESTE"

SET PATH TO ("C:\4c\projeto\app\utils,C:\4c\projeto\app\classes,C:\4c\projeto\app\forms\operacionais")
SET PROCEDURE TO "C:\4c\projeto\app\utils\functions.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\utils\messages.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\dataaccess.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\businessbase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\formbase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\SIGIMAGEBO.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\forms\operacionais\FormSIGIMAGE.prg" ADDITIVE
DECLARE INTEGER SendMessage IN user32 INTEGER hWnd, INTEGER Msg, INTEGER wParam, INTEGER lParam

LOCAL loF, loW

*== E1: WM_CLOSE (o caminho do Alt+F4)
loF = CREATEOBJECT("FormSIGIMAGE")
loW = CREATEOBJECT("ProbeWatchdog")
loW.oForm  = loF
loW.cModo  = "WMCLOSE"
loW.tmr.Interval = 400
loW.tmr.Enabled  = .T.
=STRTOFILE("E1-ANTES-SHOW" + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Show()
=STRTOFILE("E1-DEPOIS-SHOW vartype=" + VARTYPE(loF) + " isnull=" + TRANSFORM(ISNULL(loF)) + CHR(13) + CHR(10), gcLogProbe, 1)
=STRTOFILE("E1-visible=" + TRANSFORM(loF.Visible) + " encerrada=" + TRANSFORM(loF.this_lSessaoEncerrada) + ;
    " resultado=[" + loF.ObterArquivoImagem() + "]" + CHR(13) + CHR(10), gcLogProbe, 1)

*== E3: reabertura da MESMA instancia (o reset do Activate)
loF.this_oBusinessObject.this_cArquivoImagem = "C:\TEMP\ANTERIOR.jpg"
loW2 = CREATEOBJECT("ProbeWatchdog")
loW2.oForm = loF
loW2.cModo = "WMCLOSE"
loW2.tmr.Interval = 400
loW2.tmr.Enabled  = .T.
=STRTOFILE("E3-ANTES-SHOW2" + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Show()
=STRTOFILE("E3-DEPOIS-SHOW2 vartype=" + VARTYPE(loF) + " caption=[" + loF.Caption + "]" + ;
    " encerrada=" + TRANSFORM(loF.this_lSessaoEncerrada) + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Release()
=STRTOFILE("E1E3-RELEASE-OK" + CHR(13) + CHR(10), gcLogProbe, 1)

*== E2: botao Encerrar
loF = CREATEOBJECT("FormSIGIMAGE")
loW = CREATEOBJECT("ProbeWatchdog")
loW.oForm  = loF
loW.cModo  = "ENCERRAR"
loW.tmr.Interval = 400
loW.tmr.Enabled  = .T.
=STRTOFILE("E2-ANTES-SHOW" + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Show()
=STRTOFILE("E2-DEPOIS-SHOW vartype=" + VARTYPE(loF) + " visible=" + TRANSFORM(loF.Visible) + ;
    " encerrada=" + TRANSFORM(loF.this_lSessaoEncerrada) + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Release()
=STRTOFILE("E2-RELEASE-OK" + CHR(13) + CHR(10), gcLogProbe, 1)

=STRTOFILE("FIM" + CHR(13) + CHR(10), gcLogProbe, 1)
QUIT

DEFINE CLASS ProbeWatchdog AS Custom
    oForm = .NULL.
    cModo = ""
    ADD OBJECT tmr AS Timer WITH Interval = 0, Enabled = .F.

    PROCEDURE tmr.Timer()
        THIS.Enabled = .F.
        IF VARTYPE(THIS.Parent.oForm) != "O"
            RETURN
        ENDIF
        IF THIS.Parent.cModo = "WMCLOSE"
            =STRTOFILE("   [watchdog] WM_CLOSE" + CHR(13) + CHR(10), gcLogProbe, 1)
            =SendMessage(THIS.Parent.oForm.HWnd, 0x0010, 0, 0)
        ELSE
            =STRTOFILE("   [watchdog] CmdEncerrarClick" + CHR(13) + CHR(10), gcLogProbe, 1)
            THIS.Parent.oForm.CmdEncerrarClick()
        ENDIF
        =STRTOFILE("   [watchdog] disparado" + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDPROC
ENDDEFINE
