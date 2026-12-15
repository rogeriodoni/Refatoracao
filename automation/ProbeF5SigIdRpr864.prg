*==============================================================================
* ProbeF5SigIdRpr864.prg - Fase 5 de FormSigIdRpr (task864)
* Compila e INSTANCIA o form (gb_4c_ModoTeste) e confere o campo "Data :"
* (lbl_4c_Label2 + txt_4c_Data) e o par de funis Carregar/Sincronizar.
* Execucao unattended: SET SAFETY OFF + SET RESOURCE OFF obrigatorios.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gb_4c_ValidandoUI, gc_4c_ArquivoErroTeste
gb_4c_ModoTeste        = .T.
gb_4c_ValidandoUI      = .F.
gc_4c_ArquivoErroTeste = "C:\4c\automation\_f5sigidrpr864_erros.txt"

LOCAL lcOut, loForm, loErro, lcPrg, lcFxp, loT, loL, lnI, ldHoje

lcOut = ""

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

lcPrg = "C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.prg"
lcFxp = "C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.fxp"
IF FILE(lcFxp)
    DELETE FILE (lcFxp)
ENDIF
COMPILE (lcPrg)
lcOut = lcOut + "FXP gerado: " + TRANSFORM(FILE(lcFxp)) + CHR(13) + CHR(10)
IF FILE("C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.err")
    lcOut = lcOut + "ERR: " + FILETOSTR("C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.err") + CHR(13) + CHR(10)
ELSE
    lcOut = lcOut + "ERR: (nenhum)" + CHR(13) + CHR(10)
ENDIF

TRY
    GarantirClasse("FormSigIdRpr")
    loForm = CREATEOBJECT("FormSigIdRpr")
    lcOut = lcOut + "VARTYPE(form)=" + VARTYPE(loForm) + CHR(13) + CHR(10)

    IF VARTYPE(loForm) = "O"
        ldHoje = DATE()

        *-- ORDEM DE CRIACAO: a faixa 1o, o label ANTES do TextBox
        lcOut = lcOut + "ControlCount=" + TRANSFORM(loForm.ControlCount) + CHR(13) + CHR(10)
        FOR lnI = 1 TO loForm.ControlCount
            lcOut = lcOut + "  [" + TRANSFORM(lnI) + "] " + loForm.Controls(lnI).Name + CHR(13) + CHR(10)
        ENDFOR

        lcOut = lcOut + "lbl_4c_Label2 existe=" + TRANSFORM(PEMSTATUS(loForm, "lbl_4c_Label2", 5)) + CHR(13) + CHR(10)
        loL = loForm.lbl_4c_Label2
        lcOut = lcOut + "  T/L/W/H=" + TRANSFORM(loL.Top) + "/" + TRANSFORM(loL.Left) + "/" + ;
            TRANSFORM(loL.Width) + "/" + TRANSFORM(loL.Height) + ;
            " Cap=[" + loL.Caption + "]" + CHR(13) + CHR(10)
        lcOut = lcOut + "  Font=" + loL.FontName + " " + TRANSFORM(loL.FontSize) + ;
            " AutoSize=" + TRANSFORM(loL.AutoSize) + " BackStyle=" + TRANSFORM(loL.BackStyle) + ;
            " Align=" + TRANSFORM(loL.Alignment) + " TabIndex=" + TRANSFORM(loL.TabIndex) + ;
            " Fore=" + TRANSFORM(loL.ForeColor) + " Visible=" + TRANSFORM(loL.Visible) + CHR(13) + CHR(10)
        lcOut = lcOut + "  texto renderizado=" + ;
            TRANSFORM(TXTWIDTH(loL.Caption, loL.FontName, loL.FontSize) * FONTMETRIC(6, loL.FontName, loL.FontSize)) + ;
            "px ; Width=" + TRANSFORM(loL.Width) + ;
            " ; fim da caixa=" + TRANSFORM(loL.Left + loL.Width) + CHR(13) + CHR(10)

        lcOut = lcOut + "txt_4c_Data existe=" + TRANSFORM(PEMSTATUS(loForm, "txt_4c_Data", 5)) + CHR(13) + CHR(10)
        loT = loForm.txt_4c_Data
        lcOut = lcOut + "  T/L/W/H=" + TRANSFORM(loT.Top) + "/" + TRANSFORM(loT.Left) + "/" + ;
            TRANSFORM(loT.Width) + "/" + TRANSFORM(loT.Height) + CHR(13) + CHR(10)
        lcOut = lcOut + "  Align=" + TRANSFORM(loT.Alignment) + " SpecialEffect=" + TRANSFORM(loT.SpecialEffect) + ;
            " Margin=" + TRANSFORM(loT.Margin) + " TabIndex=" + TRANSFORM(loT.TabIndex) + ;
            " Font=" + loT.FontName + " " + TRANSFORM(loT.FontSize) + ;
            " Visible=" + TRANSFORM(loT.Visible) + CHR(13) + CHR(10)
        lcOut = lcOut + "  ControlSource=[" + loT.ControlSource + "] (legado tambem nao tem)" + CHR(13) + CHR(10)
        lcOut = lcOut + "  InputMask=[" + loT.InputMask + "] Format=[" + loT.Format + "]" + CHR(13) + CHR(10)

        *-- SEED: CarregarDataConferencia rodou no Init (equivale ao Datetime() legado)
        lcOut = lcOut + "SEED Value=[" + TRANSFORM(loT.Value) + "] VARTYPE=" + VARTYPE(loT.Value) + ;
            " ; BO=[" + TRANSFORM(loForm.this_oBusinessObject.this_dDataConferencia) + "]" + ;
            " VARTYPE=" + VARTYPE(loForm.this_oBusinessObject.this_dDataConferencia) + CHR(13) + CHR(10)
        lcOut = lcOut + "SEED bate com DATE()=" + TRANSFORM(loT.Value = ldHoje) + ;
            " ; exibicao=[" + DTOC(loT.Value) + "]" + CHR(13) + CHR(10)

        *-- FUNIL campo -> BO: usuario digita outra data e sai do campo
        loT.Value = ldHoje - 10
        lcOut = lcOut + "apos digitar " + DTOC(loT.Value) + " (antes do LostFocus): BO=[" + ;
            TRANSFORM(loForm.this_oBusinessObject.this_dDataConferencia) + "]" + CHR(13) + CHR(10)
        loForm.TxtDataLostFocus()
        lcOut = lcOut + "apos TxtDataLostFocus: BO=[" + ;
            TRANSFORM(loForm.this_oBusinessObject.this_dDataConferencia) + "]" + ;
            " VARTYPE=" + VARTYPE(loForm.this_oBusinessObject.this_dDataConferencia) + ;
            " sincronizou=" + TRANSFORM(loForm.this_oBusinessObject.this_dDataConferencia = ldHoje - 10) + CHR(13) + CHR(10)

        *-- SincronizarDataConferencia direto (eh o que BtnProcessarClick faz)
        loT.Value = ldHoje + 5
        lcOut = lcOut + "SincronizarDataConferencia()=" + TRANSFORM(loForm.SincronizarDataConferencia()) + ;
            " -> BO=[" + TRANSFORM(loForm.this_oBusinessObject.this_dDataConferencia) + "]" + ;
            " ok=" + TRANSFORM(loForm.this_oBusinessObject.this_dDataConferencia = ldHoje + 5) + CHR(13) + CHR(10)

        *-- Campo APAGADO: o legado nao valida aqui - o vazio chega ao BO
        loT.Value = {}
        loForm.TxtDataLostFocus()
        lcOut = lcOut + "campo vazio -> BO EMPTY=" + ;
            TRANSFORM(EMPTY(loForm.this_oBusinessObject.this_dDataConferencia)) + ;
            " ; Value continua vazio=" + TRANSFORM(EMPTY(loT.Value)) + CHR(13) + CHR(10)

        *-- FUNIL BO -> campo: com o BO vazio, CarregarDataConferencia repoe o dia
        lcOut = lcOut + "CarregarDataConferencia()=" + TRANSFORM(loForm.CarregarDataConferencia()) + ;
            " -> Value=[" + TRANSFORM(loT.Value) + "] BO=[" + ;
            TRANSFORM(loForm.this_oBusinessObject.this_dDataConferencia) + "]" + ;
            " repos o dia=" + TRANSFORM(loT.Value = ldHoje) + CHR(13) + CHR(10)

        lcOut = lcOut + "tipos finais: campo=" + VARTYPE(loT.Value) + " BO=" + ;
            VARTYPE(loForm.this_oBusinessObject.this_dDataConferencia) + CHR(13) + CHR(10)

        *-- Vizinhanca: grade acima, borda do form abaixo/a direita
        lcOut = lcOut + "grade fim Top=" + TRANSFORM(loForm.grd_4c_Dados.Top + loForm.grd_4c_Dados.Height) + ;
            " ; label Top=" + TRANSFORM(loL.Top) + " ; campo Top=" + TRANSFORM(loT.Top) + ;
            " ; campo fim=" + TRANSFORM(loT.Top + loT.Height) + " ; Form.Height=" + TRANSFORM(loForm.Height) + CHR(13) + CHR(10)
        lcOut = lcOut + "campo fim Left=" + TRANSFORM(loT.Left + loT.Width) + ;
            " ; Form.Width=" + TRANSFORM(loForm.Width) + CHR(13) + CHR(10)

        loForm.Release()
        loForm = .NULL.
        lcOut = lcOut + "RESULTADO: OK" + CHR(13) + CHR(10)
    ELSE
        lcOut = lcOut + "RESULTADO: FALHA - CREATEOBJECT nao devolveu objeto" + CHR(13) + CHR(10)
    ENDIF
CATCH TO loErro
    lcOut = lcOut + "EXCECAO: " + loErro.Message + CHR(13) + CHR(10) + ;
        "  Linha: " + TRANSFORM(loErro.LineNo) + CHR(13) + CHR(10) + ;
        "  Procedure: " + loErro.Procedure + CHR(13) + CHR(10)
ENDTRY

STRTOFILE(lcOut, "C:\4c\automation\_f5sigidrpr864_probe.txt")
QUIT
