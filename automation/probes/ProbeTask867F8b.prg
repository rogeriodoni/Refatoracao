SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
#DEFINE CKD "C:\4c\automation\tmp867\probe867f8b.out"

PUBLIC gnConnHandle, gc_4c_CaminhoIcones, gc_4c_CaminhoReports, gc_4c_UsuarioLogado
PUBLIC gb_4c_ValidandoUI, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
gnConnHandle           = -1
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_CaminhoReports   = "C:\4c\projeto\app\reports\"
gc_4c_UsuarioLogado    = "PROBE"
gb_4c_ValidandoUI      = .T.
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\tmp867\probe867f8b_erros.txt"

SET PATH TO ("C:\4c\projeto\app\classes,C:\4c\projeto\app\utils,C:\4c\projeto\app\forms\relatorios")
SET PROCEDURE TO "C:\4c\projeto\app\utils\messages.prg"        ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\utils\functions.prg"       ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\utils\validators.prg"      ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\dataaccess.prg"    ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\businessbase.prg"  ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\relatoriobase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\FormErro.prg"      ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\gridbase.prg"      ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\formbase.prg"      ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\SIGRELCLBO.prg"    ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\forms\relatorios\FormSIGRELCL.prg" ADDITIVE

LOCAL lcLog, loForm, loPg

lcLog = "[A] inicio" + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

loForm = CREATEOBJECT("ProbeFormSIGRELCL")
loPg   = loForm.pgf_4c_Paginas.Page1
lcLog = lcLog + "[B] form criado" + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- IndiceValido isolado (PROTECTED FUNCTION - via wrapper do probe)
lcLog = lcLog + "[C] IndiceValido(5, 8)=" + TRANSFORM(loForm.ProbeIndice(5, 8)) + ;
    " IndiceValido(0, 8)=" + TRANSFORM(loForm.ProbeIndice(0, 8)) + ;
    " IndiceValido(99, 8)=" + TRANSFORM(loForm.ProbeIndice(99, 8)) + ;
    " IndiceValido(1, 0)=" + TRANSFORM(loForm.ProbeIndice(1, 0)) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

lcLog = lcLog + "[D] ListCount Ordem1=" + TRANSFORM(loPg.cbo_4c_Cmb_Ordem1.ListCount) + ;
    " Ordem2=" + TRANSFORM(loPg.cbo_4c_Cmb_Ordem2.ListCount) + ;
    " Situa=" + TRANSFORM(loPg.cbo_4c_Cmb_Situa.ListCount) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

loPg.txt_4c__cd_estoque.Value = "11101"
loPg.cbo_4c_Cmb_Ordem1.Value  = 3

lcLog = lcLog + "[E0] antes de BtnBuscarClick" + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)
loForm.BtnBuscarClick()
lcLog = lcLog + "[E1] depois de BtnBuscarClick" + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)
lcLog = lcLog + "[E] antes de LimparCampos" + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

loForm.ProbeLimparCampos()

lcLog = lcLog + "[F] depois de LimparCampos: Rep=[" + ALLTRIM(loPg.txt_4c__cd_estoque.Value) + ;
    "] Ordem1=" + TRANSFORM(loPg.cbo_4c_Cmb_Ordem1.Value) + ;
    " Ordem2=" + TRANSFORM(loPg.cbo_4c_Cmb_Ordem2.Value) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

loForm.Release()
loForm = .NULL.
lcLog = lcLog + "[G] FIM OK" + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)
QUIT

DEFINE CLASS ProbeFormSIGRELCL AS FormSIGRELCL
    PROCEDURE ProbeLimparCampos()
        THIS.LimparCampos()
    ENDPROC
    FUNCTION ProbeIndice(par_nValor, par_nMaximo)
        RETURN THIS.IndiceValido(par_nValor, par_nMaximo)
    ENDFUNC
ENDDEFINE
