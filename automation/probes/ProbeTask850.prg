SET SAFETY OFF
SET RESOURCE OFF
#DEFINE CKD "C:\4c\automation\tmp850\probe850d.out"

PUBLIC gnConnHandle, gc_4c_CaminhoIcones, gc_4c_UsuarioLogado
PUBLIC gb_4c_ValidandoUI, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
gnConnHandle           = -1
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_UsuarioLogado    = "PROBE"
gb_4c_ValidandoUI      = .T.
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\tmp850\probe850d_erros.txt"

SET PATH TO ("C:\4c\projeto\app\classes,C:\4c\projeto\app\utils,C:\4c\projeto\app\forms\cadastros")
SET PROCEDURE TO "C:\4c\projeto\app\utils\messages.prg"       ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\utils\functions.prg"      ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\utils\validators.prg"     ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\dataaccess.prg"   ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\businessbase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\FormErro.prg"     ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\gridbase.prg"     ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\formbase.prg"     ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\SigLcNv1BO.prg"   ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\forms\cadastros\FormSigLcNv1.prg" ADDITIVE

LOCAL lcLog, loForm, lnQtd
LOCAL ARRAY laEv[1, 5]

lcLog = "[1] deps ok" + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- CREATEOBJECT FORA de TRY (o probe anterior pendurou com ele dentro)
loForm = CREATEOBJECT("FormSigLcNv1")
lcLog = lcLog + "[2] VARTYPE(loForm)=" + VARTYPE(loForm) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- Delegates do BINDEVENT desta fase: existencia (5) e escopo PROTECTED (2)
lcLog = lcLog + "[3] BtnSalvarClick   existe=" + TRANSFORM(PEMSTATUS(loForm, "BtnSalvarClick", 5)) + ;
    " protected=" + TRANSFORM(PEMSTATUS(loForm, "BtnSalvarClick", 2)) + CHR(13) + CHR(10)
lcLog = lcLog + "[3] BtnCancelarClick existe=" + TRANSFORM(PEMSTATUS(loForm, "BtnCancelarClick", 5)) + ;
    " protected=" + TRANSFORM(PEMSTATUS(loForm, "BtnCancelarClick", 2)) + CHR(13) + CHR(10)
lcLog = lcLog + "[3] AjustarBotoesPorModo protected=" + TRANSFORM(PEMSTATUS(loForm, "AjustarBotoesPorModo", 2)) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- Binds de fato registrados (AEVENTS aceita 2 args; col 3 = evento, col 4 = metodo delegate)
lnQtd = AEVENTS(laEv, loForm.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar)
lcLog = lcLog + "[4] binds Confirmar=" + TRANSFORM(lnQtd)
IF lnQtd > 0
    lcLog = lcLog + " evento=" + laEv[1, 3] + " delegate=" + laEv[1, 4]
ENDIF
lcLog = lcLog + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

lnQtd = AEVENTS(laEv, loForm.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Cancelar)
lcLog = lcLog + "[5] binds Cancelar=" + TRANSFORM(lnQtd)
IF lnQtd > 0
    lcLog = lcLog + " evento=" + laEv[1, 3] + " delegate=" + laEv[1, 4]
ENDIF
lcLog = lcLog + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- Campos entregues pelas Fases 5 e 6
lcLog = lcLog + "[6] txt_4c_Codigo    MaxLength=" + TRANSFORM(loForm.pgf_4c_Paginas.Page2.txt_4c_Codigo.MaxLength) + ;
    " Format=" + loForm.pgf_4c_Paginas.Page2.txt_4c_Codigo.Format + CHR(13) + CHR(10)
lcLog = lcLog + "[6] txt_4c_Descricao MaxLength=" + TRANSFORM(loForm.pgf_4c_Paginas.Page2.txt_4c_Descricao.MaxLength) + ;
    " Format=" + loForm.pgf_4c_Paginas.Page2.txt_4c_Descricao.Format + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- Regra #11: faixa do cabecalho nas DUAS paginas, RGB(100,100,100) e Height>=60
lcLog = lcLog + "[7] cabecalho Page1 BackColor=" + TRANSFORM(loForm.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.BackColor) + ;
    " Height=" + TRANSFORM(loForm.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.Height) + CHR(13) + CHR(10)
lcLog = lcLog + "[7] cabecalho Page2 BackColor=" + TRANSFORM(loForm.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.BackColor) + ;
    " Height=" + TRANSFORM(loForm.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.Height) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- HabilitarCampos/AjustarBotoesPorModo nos 4 modos (getCods.When do legado)
LOCAL lnI, lcModo
FOR lnI = 1 TO 4
    lcModo = ICASE(lnI = 1, "INCLUIR", lnI = 2, "ALTERAR", lnI = 3, "VISUALIZAR", "BUSCAR")
    loForm.this_cModoAtual = lcModo
    loForm.AjustarBotoesPorModo()
    lcLog = lcLog + "[8] modo=" + PADR(lcModo, 11) + ;
        " Confirmar.Enabled=" + TRANSFORM(loForm.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled) + ;
        " Cancelar.Enabled="  + TRANSFORM(loForm.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled) + CHR(13) + CHR(10)
ENDFOR
STRTOFILE(lcLog, CKD)

lcLog = lcLog + "[9] FIM OK" + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)
QUIT
