* ProbeF5SigCOMM841.prg
* Fase 5 da task841: prova em RUNTIME que os dois CAMPOS do legado existem no
* FormSigCOMM com a geometria do dump, que o EditBox nasce com .Value
* CARACTERE e SEM ControlSource, que o label NAO colapsou (AutoSize eh no-op
* em Label criado por AddObject - regra #23) e que a superficie das Fases 3-4
* continua intacta (cabecalho, ListBox, botao, CarregarLista alcancavel de
* fora).
*
* NAO roda ConfigurarAmbiente(): so carrega as dependencias diretas.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gb_4c_ValidandoUI, gnConnHandle
PUBLIC gc_4c_CaminhoFramework, gc_4c_CaminhoIcones, gc_4c_ArquivoErroTeste
PUBLIC gc_4c_UsuarioLogado
gb_4c_ModoTeste        = .T.
gb_4c_ValidandoUI      = .F.
gnConnHandle           = -1
gc_4c_CaminhoFramework = "C:\4c\Framework\"
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_UsuarioLogado    = "TESTE"
gc_4c_ArquivoErroTeste = "C:\4c\automation\_erro_f5_sigcomm841.txt"

IF FILE(gc_4c_ArquivoErroTeste)
    DELETE FILE (gc_4c_ArquivoErroTeste)
ENDIF

LOCAL loc_cS, loc_oForm, loc_oErro, loc_lRet
loc_cS = ""

*-- Bloco 1: compilacao limpa do form e do BO
TRY
    COMPILE "C:\4c\projeto\app\classes\SigCOMMBO.prg"
    COMPILE "C:\4c\projeto\app\forms\operacionais\FormSigCOMM.prg"
    loc_cS = loc_cS + "CK00 COMPILE  FXP_BO=[" + ;
        TRANSFORM(FILE("C:\4c\projeto\app\classes\SigCOMMBO.fxp")) + "] FXP_FORM=[" + ;
        TRANSFORM(FILE("C:\4c\projeto\app\forms\operacionais\FormSigCOMM.fxp")) + "] ERR_FORM=[" + ;
        TRANSFORM(FILE("C:\4c\projeto\app\forms\operacionais\FormSigCOMM.err")) + "]" + CHR(13) + CHR(10)
    IF FILE("C:\4c\projeto\app\forms\operacionais\FormSigCOMM.err")
        loc_cS = loc_cS + "     ERR: " + FILETOSTR("C:\4c\projeto\app\forms\operacionais\FormSigCOMM.err") + CHR(13) + CHR(10)
    ENDIF
CATCH TO loc_oErro
    loc_cS = loc_cS + "CK00 EXCECAO COMPILE: " + loc_oErro.Message + CHR(13) + CHR(10)
ENDTRY

*-- Bloco 2: instanciacao + medicao dos campos
TRY
    SET PROCEDURE TO "C:\4c\projeto\app\utils\messages.prg" ADDITIVE
    SET PROCEDURE TO "C:\4c\projeto\app\utils\functions.prg" ADDITIVE
    SET PROCEDURE TO "C:\4c\projeto\app\classes\dataaccess.prg" ADDITIVE
    SET PROCEDURE TO "C:\4c\projeto\app\classes\businessbase.prg" ADDITIVE
    SET PROCEDURE TO "C:\4c\projeto\app\classes\formbase.prg" ADDITIVE
    SET PROCEDURE TO "C:\4c\projeto\app\classes\SigCOMMBO.prg" ADDITIVE
    SET PROCEDURE TO "C:\4c\projeto\app\forms\operacionais\FormSigCOMM.prg" ADDITIVE

    loc_oForm = CREATEOBJECT("FormSigCOMM")

    IF VARTYPE(loc_oForm) != "O"
        loc_cS = loc_cS + "CK01 FALHA: CREATEOBJECT devolveu [" + VARTYPE(loc_oForm) + "]" + CHR(13) + CHR(10)
    ELSE
        loc_cS = loc_cS + "CK01 instanciou = OK  ControlCount=[" + TRANSFORM(loc_oForm.ControlCount) + "]" + CHR(13) + CHR(10)

        *-- CK02: os dois campos da Fase 5 existem
        loc_cS = loc_cS + "CK02 obj_4c_GetCommand=[" + TRANSFORM(PEMSTATUS(loc_oForm, "obj_4c_GetCommand", 5)) + ;
            "] lbl_4c_LblCommand=[" + TRANSFORM(PEMSTATUS(loc_oForm, "lbl_4c_LblCommand", 5)) + "]" + CHR(13) + CHR(10)

        *-- CK03: geometria do EditBox (dump: 83/345/290/100, SpecialEffect 1, TabIndex 1)
        WITH loc_oForm.obj_4c_GetCommand
            loc_cS = loc_cS + "CK03 EditBox T=[" + TRANSFORM(.Top) + "] L=[" + TRANSFORM(.Left) + ;
                "] W=[" + TRANSFORM(.Width) + "] H=[" + TRANSFORM(.Height) + ;
                "] SE=[" + TRANSFORM(.SpecialEffect) + "] TI=[" + TRANSFORM(.TabIndex) + ;
                "] BC=[" + TRANSFORM(.BorderColor) + "] Font=[" + .FontName + "/" + TRANSFORM(.FontSize) + ;
                "] Vis=[" + TRANSFORM(.Visible) + "]" + CHR(13) + CHR(10)
            *-- CK04: .Value CARACTERE e ControlSource VAZIO (sem binding inventado)
            loc_cS = loc_cS + "CK04 EditBox VARTYPE(.Value)=[" + VARTYPE(.Value) + ;
                "] LEN(.ControlSource)=[" + TRANSFORM(LEN(ALLTRIM(.ControlSource))) + "]" + CHR(13) + CHR(10)
            *-- CK05: aceita texto digitado por codigo e devolve igual
            .Value = "DISPLAY STATUS"
            loc_cS = loc_cS + "CK05 EditBox roundtrip=[" + ALLTRIM(.Value) + "]" + CHR(13) + CHR(10)
            .Value = ""
        ENDWITH

        *-- CK06: Label NAO colapsou (dump 199x15); AutoSize tem de estar .F.
        WITH loc_oForm.lbl_4c_LblCommand
            loc_cS = loc_cS + "CK06 Label T=[" + TRANSFORM(.Top) + "] L=[" + TRANSFORM(.Left) + ;
                "] W=[" + TRANSFORM(.Width) + "] H=[" + TRANSFORM(.Height) + ;
                "] AutoSize=[" + TRANSFORM(.AutoSize) + "] BackStyle=[" + TRANSFORM(.BackStyle) + ;
                "] FC=[" + TRANSFORM(.ForeColor) + "] TI=[" + TRANSFORM(.TabIndex) + ;
                "] Vis=[" + TRANSFORM(.Visible) + "]" + CHR(13) + CHR(10)
            loc_cS = loc_cS + "CK07 Label Caption=[" + ALLTRIM(.Caption) + "]" + CHR(13) + CHR(10)
        ENDWITH

        *-- CK08: ForeColor do label NAO eh branco (seria invisivel - regra #12)
        loc_cS = loc_cS + "CK08 Label eh branco? [" + ;
            TRANSFORM(loc_oForm.lbl_4c_LblCommand.ForeColor = RGB(255,255,255)) + "] (esperado .F.)" + CHR(13) + CHR(10)

        *-- CK09: nenhum campo invade a faixa do cabecalho (0..80)
        loc_cS = loc_cS + "CK09 faixa=[0..80] EditBox Top=[" + TRANSFORM(loc_oForm.obj_4c_GetCommand.Top) + ;
            "] (esperado >= 80)  Label Top=[" + TRANSFORM(loc_oForm.lbl_4c_LblCommand.Top) + "]" + CHR(13) + CHR(10)

        *-- CK10: EditBox nao se sobrepoe ao Label nem ao ListBox (mesma coluna Left=345)
        loc_cS = loc_cS + "CK10 EditBox fim=[" + TRANSFORM(loc_oForm.obj_4c_GetCommand.Top + loc_oForm.obj_4c_GetCommand.Height) + ;
            "] Label ini=[" + TRANSFORM(loc_oForm.lbl_4c_LblCommand.Top) + ;
            "] Label fim=[" + TRANSFORM(loc_oForm.lbl_4c_LblCommand.Top + loc_oForm.lbl_4c_LblCommand.Height) + ;
            "] Lista ini=[" + TRANSFORM(loc_oForm.obj_4c_LstCommand.Top) + "]" + CHR(13) + CHR(10)

        *-- CK11: superficie das Fases 3-4 intacta
        loc_cS = loc_cS + "CK11 cnt_4c_Sombra=[" + TRANSFORM(PEMSTATUS(loc_oForm, "cnt_4c_Sombra", 5)) + ;
            "] obj_4c_LstCommand=[" + TRANSFORM(PEMSTATUS(loc_oForm, "obj_4c_LstCommand", 5)) + ;
            "] cmd_4c_BtnSair=[" + TRANSFORM(PEMSTATUS(loc_oForm, "cmd_4c_BtnSair", 5)) + "]" + CHR(13) + CHR(10)

        *-- CK12: ConfigurarCampos eh PROTECTED (nao eh chamado de fora)
        loc_cS = loc_cS + "CK12 ConfigurarCampos PROTECTED=[" + ;
            TRANSFORM(PEMSTATUS(loc_oForm, "ConfigurarCampos", 2)) + "] (esperado .T.)" + CHR(13) + CHR(10)

        *-- CK13: CarregarLista (Fase 4) continua PUBLIC e funcional
        loc_lRet = loc_oForm.CarregarLista("DISPLAY STATUS")
        loc_cS = loc_cS + "CK13 CarregarLista()=[" + TRANSFORM(loc_lRet) + ;
            "] ListCount=[" + TRANSFORM(loc_oForm.obj_4c_LstCommand.ListCount) + ;
            "] ListIndex=[" + TRANSFORM(loc_oForm.obj_4c_LstCommand.ListIndex) + "]" + CHR(13) + CHR(10)

        loc_oForm = .NULL.
    ENDIF
CATCH TO loc_oErro
    loc_cS = loc_cS + "EXCECAO: " + loc_oErro.Message + ;
        " | Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
        " | Proc: " + loc_oErro.Procedure + CHR(13) + CHR(10)
ENDTRY

IF FILE(gc_4c_ArquivoErroTeste)
    loc_cS = loc_cS + "--- DIALOGOS CAPTURADOS ---" + CHR(13) + CHR(10) + ;
        FILETOSTR(gc_4c_ArquivoErroTeste) + CHR(13) + CHR(10)
ELSE
    loc_cS = loc_cS + "--- nenhum dialogo capturado ---" + CHR(13) + CHR(10)
ENDIF

= STRTOFILE(loc_cS, "C:\4c\automation\_probe841f5.txt")
QUIT
