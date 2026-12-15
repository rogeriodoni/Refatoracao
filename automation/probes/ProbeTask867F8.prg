SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
#DEFINE CKD "C:\4c\automation\tmp867\probe867f8.out"

PUBLIC gnConnHandle, gc_4c_CaminhoIcones, gc_4c_CaminhoReports, gc_4c_UsuarioLogado
PUBLIC gb_4c_ValidandoUI, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
gnConnHandle           = -1
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_CaminhoReports   = "C:\4c\projeto\app\reports\"
gc_4c_UsuarioLogado    = "PROBE"
gb_4c_ValidandoUI      = .T.
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\tmp867\probe867f8_erros.txt"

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

LOCAL lcLog, loForm, lnQtd, loPg
LOCAL ARRAY laEv[1, 5]

lcLog = "[1] deps ok" + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

loForm = CREATEOBJECT("ProbeFormSIGRELCL")
lcLog = lcLog + "[2] VARTYPE(loForm)=" + VARTYPE(loForm) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- Metodos chamados de FORA da classe pelo harness: NAO podem ser PROTECTED
lcLog = lcLog + "[3] CarregarLista        existe=" + TRANSFORM(PEMSTATUS(loForm, "CarregarLista", 5)) + ;
    " protected=" + TRANSFORM(PEMSTATUS(loForm, "CarregarLista", 2)) + CHR(13) + CHR(10)
lcLog = lcLog + "[3] AjustarBotoesPorModo existe=" + TRANSFORM(PEMSTATUS(loForm, "AjustarBotoesPorModo", 5)) + ;
    " protected=" + TRANSFORM(PEMSTATUS(loForm, "AjustarBotoesPorModo", 2)) + CHR(13) + CHR(10)
lcLog = lcLog + "[3] BtnCancelarClick     existe=" + TRANSFORM(PEMSTATUS(loForm, "BtnCancelarClick", 5)) + ;
    " protected=" + TRANSFORM(PEMSTATUS(loForm, "BtnCancelarClick", 2)) + CHR(13) + CHR(10)
lcLog = lcLog + "[3] BtnEncerrarClick     existe=" + TRANSFORM(PEMSTATUS(loForm, "BtnEncerrarClick", 5)) + ;
    " protected=" + TRANSFORM(PEMSTATUS(loForm, "BtnEncerrarClick", 2)) + CHR(13) + CHR(10)
lcLog = lcLog + "[3] BtnSalvarClick       existe=" + TRANSFORM(PEMSTATUS(loForm, "BtnSalvarClick", 5)) + CHR(13) + CHR(10)
lcLog = lcLog + "[3] BtnBuscarClick       existe=" + TRANSFORM(PEMSTATUS(loForm, "BtnBuscarClick", 5)) + CHR(13) + CHR(10)
lcLog = lcLog + "[3] HabilitarCampos      existe=" + TRANSFORM(PEMSTATUS(loForm, "HabilitarCampos", 5)) + ;
    " protected=" + TRANSFORM(PEMSTATUS(loForm, "HabilitarCampos", 2)) + CHR(13) + CHR(10)
lcLog = lcLog + "[3] LimparCampos         existe=" + TRANSFORM(PEMSTATUS(loForm, "LimparCampos", 5)) + ;
    " protected=" + TRANSFORM(PEMSTATUS(loForm, "LimparCampos", 2)) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- Buttons(4) tem de delegar para BtnEncerrarClick (renomeado nesta fase)
lnQtd = AEVENTS(laEv, loForm.cmg_4c_Botoes.Buttons(4))
lcLog = lcLog + "[4] binds Buttons(4)=" + TRANSFORM(lnQtd)
IF lnQtd > 0
    lcLog = lcLog + " evento=" + laEv[1, 3] + " delegate=" + laEv[1, 4]
ENDIF
lcLog = lcLog + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

loPg = loForm.pgf_4c_Paginas.Page1

*-- Estado inicial depois do LimparCampos do InicializarForm (defaults do SCX)
lcLog = lcLog + "[5] Ordem1=" + TRANSFORM(loPg.cbo_4c_Cmb_Ordem1.Value) + ;
    " Ordem2=" + TRANSFORM(loPg.cbo_4c_Cmb_Ordem2.Value) + ;
    " Relacao=" + TRANSFORM(loPg.obj_4c_OptRelacao.Value) + ;
    " Situa=" + TRANSFORM(loPg.cbo_4c_Cmb_Situa.Value) + ;
    " OptSitua=" + TRANSFORM(loPg.obj_4c_OptSitua.Value) + ;
    " Saldo=" + TRANSFORM(loPg.obj_4c_Op_Saldo.Value) + ;
    " Status=" + TRANSFORM(loPg.obj_4c_OptStatus.Value) + CHR(13) + CHR(10)
*-- Regra do When legado: Igual/Diferente desabilitado sem situacao escolhida
lcLog = lcLog + "[5] OptSitua.Buttons(1).Enabled=" + TRANSFORM(loPg.obj_4c_OptSitua.Buttons(1).Enabled) + ;
    " Saldo.Buttons(1).Enabled=" + TRANSFORM(loPg.obj_4c_Op_Saldo.Buttons(1).Enabled) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- Ida e volta: Form -> BO (FormParaBO) -> Form (BOParaForm)
loPg.txt_4c__cd_estoque.Value   = "11101"
loPg.txt_4c__ds_estoque.Value   = "CLIENTE TESTE"
loPg.txt_4c_Cidade.Value        = "SALVADOR"
loPg.txt_4c_Estado.Value        = "BA"
loPg.txt_4c_DEstado.Value       = "BAHIA"
loPg.txt_4c__Dpais.Value        = "BRASIL"
loPg.txt_4c_Tabela.Value        = "001"
loPg.txt_4c_DTabela.Value       = "TABELA 1"
loPg.txt_4c__empresa.Value      = "001"
loPg.txt_4c__empresa_desc.Value = "EMPRESA 1"
loPg.txt_4c__Cd_GrEstoque.Value = "0001"
loPg.txt_4c__Ds_GrEstoque.Value = "GRUPO 1"
loPg.txt_4c_Seg.Value           = "SEG"
loPg.cbo_4c_Cmb_Ordem1.Value    = 3
loPg.cbo_4c_Cmb_Ordem2.Value    = 8
loPg.obj_4c_OptRelacao.Value    = 2
loPg.obj_4c_OptSitua.Value      = 2
loPg.obj_4c_Op_Saldo.Value      = 1
loPg.obj_4c_OptStatus.Value     = 3

*-- Exercita Visualizar sem conexao: tem de AVISAR, nunca derrubar o form
loForm.BtnBuscarClick()
lcLog = lcLog + "[6] BtnBuscarClick executou" + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

lcLog = lcLog + "[7] BO apos FormParaBO: Rep=[" + ALLTRIM(loForm.this_oRelatorio.this_cRepresentante) + ;
    "] Ordem1=" + TRANSFORM(loForm.this_oRelatorio.this_nOrdem1) + ;
    " Ordem2=" + TRANSFORM(loForm.this_oRelatorio.this_nOrdem2) + ;
    " Relacao=" + TRANSFORM(loForm.this_oRelatorio.this_nRelacao) + ;
    " Status=" + TRANSFORM(loForm.this_oRelatorio.this_nStatus) + ;
    " Seg=[" + ALLTRIM(loForm.this_oRelatorio.this_cSegmento) + "]" + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- Zera a tela e manda o BO repor tudo (BOParaForm cobre os 20 filtros)
loForm.ProbeLimparCampos()
lcLog = lcLog + "[8] apos LimparCampos: Rep=[" + ALLTRIM(loPg.txt_4c__cd_estoque.Value) + ;
    "] Ordem1=" + TRANSFORM(loPg.cbo_4c_Cmb_Ordem1.Value) + ;
    " Ordem2=" + TRANSFORM(loPg.cbo_4c_Cmb_Ordem2.Value) + ;
    " Saldo=" + TRANSFORM(loPg.obj_4c_Op_Saldo.Value) + ;
    " Status=" + TRANSFORM(loPg.obj_4c_OptStatus.Value) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

loForm.ProbeBOParaForm()
lcLog = lcLog + "[9] apos BOParaForm: Rep=[" + ALLTRIM(loPg.txt_4c__cd_estoque.Value) + ;
    "] Desc=[" + ALLTRIM(loPg.txt_4c__ds_estoque.Value) + ;
    "] Cid=[" + ALLTRIM(loPg.txt_4c_Cidade.Value) + ;
    "] UF=[" + ALLTRIM(loPg.txt_4c_Estado.Value) + ;
    "] Pais=[" + ALLTRIM(loPg.txt_4c__Dpais.Value) + ;
    "] Tab=[" + ALLTRIM(loPg.txt_4c_Tabela.Value) + ;
    "] Emp=[" + ALLTRIM(loPg.txt_4c__empresa.Value) + ;
    "] Gru=[" + ALLTRIM(loPg.txt_4c__Cd_GrEstoque.Value) + ;
    "] Seg=[" + ALLTRIM(loPg.txt_4c_Seg.Value) + ;
    "] Ordem1=" + TRANSFORM(loPg.cbo_4c_Cmb_Ordem1.Value) + ;
    " Ordem2=" + TRANSFORM(loPg.cbo_4c_Cmb_Ordem2.Value) + ;
    " Relacao=" + TRANSFORM(loPg.obj_4c_OptRelacao.Value) + ;
    " OptSitua=" + TRANSFORM(loPg.obj_4c_OptSitua.Value) + ;
    " Saldo=" + TRANSFORM(loPg.obj_4c_Op_Saldo.Value) + ;
    " Status=" + TRANSFORM(loPg.obj_4c_OptStatus.Value) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- HabilitarCampos nos dois sentidos
loForm.HabilitarCampos(.F.)
lcLog = lcLog + "[10] bloqueado: txtRep.ReadOnly=" + TRANSFORM(loPg.txt_4c__cd_estoque.ReadOnly) + ;
    " cboOrdem1.Enabled=" + TRANSFORM(loPg.cbo_4c_Cmb_Ordem1.Enabled) + ;
    " optStatus.Enabled=" + TRANSFORM(loPg.obj_4c_OptStatus.Enabled) + ;
    " txtSeg.ReadOnly=" + TRANSFORM(loPg.txt_4c_Seg.ReadOnly) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

loForm.HabilitarCampos(.T.)
lcLog = lcLog + "[11] liberado: txtRep.ReadOnly=" + TRANSFORM(loPg.txt_4c__cd_estoque.ReadOnly) + ;
    " cboSitua.Enabled=" + TRANSFORM(loPg.cbo_4c_Cmb_Situa.Enabled) + ;
    " optRelacao.Enabled=" + TRANSFORM(loPg.obj_4c_OptRelacao.Enabled) + ;
    " Saldo.Buttons(1).Enabled=" + TRANSFORM(loPg.obj_4c_Op_Saldo.Buttons(1).Enabled) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

*-- CarregarLista / AjustarBotoesPorModo / BtnCancelarClick (limpa, nao fecha)
lcLog = lcLog + "[12] CarregarLista=" + TRANSFORM(loForm.CarregarLista()) + CHR(13) + CHR(10)
loForm.AjustarBotoesPorModo()
lcLog = lcLog + "[12] Buttons Enabled=" + TRANSFORM(loForm.cmg_4c_Botoes.Buttons(1).Enabled) + ;
    "/" + TRANSFORM(loForm.cmg_4c_Botoes.Buttons(4).Enabled) + CHR(13) + CHR(10)
loForm.BtnCancelarClick()
lcLog = lcLog + "[12] apos BtnCancelarClick: form vivo=" + TRANSFORM(VARTYPE(loForm) = "O") + ;
    " Rep=[" + ALLTRIM(loPg.txt_4c__cd_estoque.Value) + ;
    "] Ordem2=" + TRANSFORM(loPg.cbo_4c_Cmb_Ordem2.Value) + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)

loForm.Release()
loForm = .NULL.
lcLog = lcLog + "[13] FIM OK" + CHR(13) + CHR(10)
STRTOFILE(lcLog, CKD)
QUIT

*-- Subclasse so do probe: BOParaForm/FormParaBO sao PROTECTED (contrato do
*-- pipeline), entao so da para exercita-los de DENTRO da classe.
DEFINE CLASS ProbeFormSIGRELCL AS FormSIGRELCL
    PROCEDURE ProbeBOParaForm()
        THIS.BOParaForm()
    ENDPROC
    PROCEDURE ProbeLimparCampos()
        THIS.LimparCampos()
    ENDPROC
    PROCEDURE ProbeFormParaBO()
        THIS.FormParaBO()
    ENDPROC
ENDDEFINE
