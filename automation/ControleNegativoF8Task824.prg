*-- CONTROLE NEGATIVO do QueryUnload do FormSIGIMAGE (Fase 8).
*-- Subclasse identica, com o override de QueryUnload DESFEITO (volta ao
*-- comportamento de FormBase: RETURN .T., sem Hide + NODEFAULT). Se o Alt+F4
*-- aqui DESTRUIR o objeto, o override eh o que esta segurando o contrato -
*-- "o positivo passou" sozinho nao distingue conserto de coincidencia.
SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gcLogProbe, gnConnHandle, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
PUBLIC gc_4c_CaminhoIcones, gc_4c_CaminhoFramework, gc_4c_UsuarioLogado, gc_4c_CaminhoReports
gcLogProbe = "C:\Users\roger\AppData\Local\Temp\probe824f.txt"
=STRTOFILE("INICIO" + CHR(13) + CHR(10), gcLogProbe)

gnConnHandle           = -1
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\Users\roger\AppData\Local\Temp\probe824f_erros.txt"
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

LOCAL loF, loW, loErr
loF = CREATEOBJECT("SemQueryUnloadNegativo")
loW = CREATEOBJECT("ProbeWatchdog")
loW.oForm = loF
loW.tmr.Interval = 400
loW.tmr.Enabled  = .T.
=STRTOFILE("F-ANTES-SHOW" + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Show()
=STRTOFILE("F-DEPOIS-SHOW vartype=" + VARTYPE(loF) + CHR(13) + CHR(10), gcLogProbe, 1)

TRY
    =STRTOFILE("F-LEITURA resultado=[" + loF.ObterArquivoImagem() + "]" + CHR(13) + CHR(10), gcLogProbe, 1)
CATCH TO loErr
    =STRTOFILE("F-LEITURA FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
ENDTRY

TRY
    loF.Release()
    =STRTOFILE("F-RELEASE-OK" + CHR(13) + CHR(10), gcLogProbe, 1)
CATCH TO loErr
    =STRTOFILE("F-RELEASE FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
ENDTRY

=STRTOFILE("FIM" + CHR(13) + CHR(10), gcLogProbe, 1)
QUIT

DEFINE CLASS SemQueryUnloadNegativo AS FormSIGIMAGE
    *-- Desfaz o override: este eh o corpo de FormBase.QueryUnload para um form
    *-- sem edicao em andamento (sem Hide(), sem NODEFAULT)
    PROCEDURE QueryUnload()
        RETURN .T.
    ENDPROC
ENDDEFINE

DEFINE CLASS ProbeWatchdog AS Custom
    oForm = .NULL.
    ADD OBJECT tmr AS Timer WITH Interval = 0, Enabled = .F.

    PROCEDURE tmr.Timer()
        THIS.Enabled = .F.
        IF VARTYPE(THIS.Parent.oForm) != "O"
            RETURN
        ENDIF
        =STRTOFILE("   [watchdog] WM_CLOSE" + CHR(13) + CHR(10), gcLogProbe, 1)
        =SendMessage(THIS.Parent.oForm.HWnd, 0x0010, 0, 0)
    ENDPROC
ENDDEFINE
