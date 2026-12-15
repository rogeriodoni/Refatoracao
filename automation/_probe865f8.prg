* _probe865f8.prg - prova que o FormSIGIMPFU abre e que os metodos da Fase 8
* (FormParaBO / BOParaForm / LimparCampos / HabilitarCampos /
* AjustarBotoesPorModo / BtnCancelarClick) fazem o que prometem.
SET SAFETY OFF
SET RESOURCE OFF

LOCAL loc_cOut, loc_oForm, loc_oErro, loc_oCel1, loc_oCel2, loc_cCur

loc_cOut = ""

TRY
    CD C:\4c\projeto\app\start
    DO config.prg

    PUBLIC gb_4c_ValidandoUI, gb_4c_ModoTeste, gnConnHandle, gc_4c_ArquivoErroTeste
    gb_4c_ValidandoUI = .T.
    gb_4c_ModoTeste   = .T.
    gnConnHandle      = -1
    gc_4c_ArquivoErroTeste = "C:\4c\automation\_probe865f8_erros.txt"

    SET PATH TO (gc_4c_CaminhoBase + "," + gc_4c_CaminhoClasses + "," + ;
                 gc_4c_CaminhoUtils + "," + gc_4c_CaminhoForms + "," + ;
                 gc_4c_CaminhoIcones)

    SET PROCEDURE TO (gc_4c_CaminhoUtils   + "functions.prg")    ADDITIVE
    SET PROCEDURE TO (gc_4c_CaminhoUtils   + "messages.prg")     ADDITIVE
    SET PROCEDURE TO (gc_4c_CaminhoUtils   + "validators.prg")   ADDITIVE
    SET PROCEDURE TO (gc_4c_CaminhoClasses + "dataaccess.prg")   ADDITIVE
    SET PROCEDURE TO (gc_4c_CaminhoClasses + "businessbase.prg") ADDITIVE
    SET PROCEDURE TO (gc_4c_CaminhoClasses + "formbase.prg")     ADDITIVE
    SET PROCEDURE TO (gc_4c_CaminhoClasses + "gridbase.prg")     ADDITIVE
    SET PROCEDURE TO (gc_4c_CaminhoClasses + "FormErro.prg")     ADDITIVE
    SET PROCEDURE TO (gc_4c_CaminhoClasses + "textboxgridlookup.PRG") ADDITIVE
    SET PROCEDURE TO (gc_4c_CaminhoClasses + "SIGIMPFUBO.prg")   ADDITIVE
    SET PROCEDURE TO (gc_4c_CaminhoForms + "operacionais\FormSIGIMPFU.prg") ADDITIVE

    loc_oForm = CREATEOBJECT("ProbeImpFu865")

    loc_cOut = loc_cOut + "VARTYPE=" + VARTYPE(loc_oForm) + CHR(13) + CHR(10)

    IF VARTYPE(loc_oForm) = "O"
        loc_cCur  = loc_oForm.this_oBusinessObject.this_cCursorContas
        loc_oCel1 = loc_oForm.grd_4c_Dados.Column1.txt_4c_CelConta
        loc_oCel2 = loc_oForm.grd_4c_Dados.Column2.txt_4c_CelConta

        loc_cOut = loc_cOut + ;
            "Caption=["   + loc_oForm.Caption + "]" + CHR(13) + CHR(10) + ;
            "Modo=["      + loc_oForm.this_cModoAtual + "]" + CHR(13) + CHR(10) + ;
            "GridCols=["  + TRANSFORM(loc_oForm.grd_4c_Dados.ColumnCount) + "]" + CHR(13) + CHR(10) + ;
            "RecSrc=["    + loc_oForm.grd_4c_Dados.RecordSource + "]" + CHR(13) + CHR(10) + ;
            "CS1=["       + loc_oForm.grd_4c_Dados.Column1.ControlSource + "]" + CHR(13) + CHR(10) + ;
            "CS2=["       + loc_oForm.grd_4c_Dados.Column2.ControlSource + "]" + CHR(13) + CHR(10) + ;
            "Cursor=["    + loc_cCur + "] used=" + TRANSFORM(USED(loc_cCur)) + ;
                            " recs=" + TRANSFORM(RECCOUNT(loc_cCur)) + CHR(13) + CHR(10) + ;
            "MsgErro=["   + loc_oForm.this_cMensagemErro + "]" + CHR(13) + CHR(10)

        *-- AjustarBotoesPorModo ja rodou no Init: grade tem de estar editavel
        loc_cOut = loc_cOut + "--- apos Init (AjustarBotoesPorModo) ---" + CHR(13) + CHR(10) + ;
            "GridReadOnly=["  + TRANSFORM(loc_oForm.grd_4c_Dados.ReadOnly) + "]" + CHR(13) + CHR(10) + ;
            "Col1ReadOnly=["  + TRANSFORM(loc_oForm.grd_4c_Dados.Column1.ReadOnly) + "]" + CHR(13) + CHR(10) + ;
            "Cel1ReadOnly=["  + TRANSFORM(loc_oCel1.ReadOnly) + "]" + CHR(13) + CHR(10) + ;
            "Cel1Papel=["     + loc_oCel1.this_cPapel + "] Cel2Papel=[" + loc_oCel2.this_cPapel + "]" + CHR(13) + CHR(10)

        *-- HabilitarCampos(.F.) -> tranca; (.T.) -> destranca
        loc_cOut = loc_cOut + "HabFalso=[" + TRANSFORM(loc_oForm.HabilitarCampos(.F.)) + "]" + CHR(13) + CHR(10) + ;
            "  GridRO=["  + TRANSFORM(loc_oForm.grd_4c_Dados.ReadOnly) + "]" + ;
            " Col2RO=["   + TRANSFORM(loc_oForm.grd_4c_Dados.Column2.ReadOnly) + "]" + ;
            " Cel2RO=["   + TRANSFORM(loc_oCel2.ReadOnly) + "]" + CHR(13) + CHR(10)

        loc_cOut = loc_cOut + "HabVerd=[" + TRANSFORM(loc_oForm.HabilitarCampos(.T.)) + "]" + CHR(13) + CHR(10) + ;
            "  GridRO=["  + TRANSFORM(loc_oForm.grd_4c_Dados.ReadOnly) + "]" + ;
            " Col2RO=["   + TRANSFORM(loc_oForm.grd_4c_Dados.Column2.ReadOnly) + "]" + ;
            " Cel2RO=["   + TRANSFORM(loc_oCel2.ReadOnly) + "]" + CHR(13) + CHR(10)

        *-- FormParaBO: o que esta DIGITADO na celula tem de chegar ao cursor,
        *-- com o codigo de barras derivado (fAltBar2de5)
        loc_oCel1.Value = "0000000123"
        loc_oCel2.Value = "FUNCIONARIO TESTE"

        loc_cOut = loc_cOut + "--- FormParaBO ---" + CHR(13) + CHR(10) + ;
            "ret=[" + TRANSFORM(loc_oForm.ExporFormParaBO()) + "]" + CHR(13) + CHR(10)

        SELECT (loc_cCur)
        GO TOP IN (loc_cCur)
        loc_cOut = loc_cOut + ;
            "  cur.iclis=["   + ALLTRIM(iclis) + "]" + CHR(13) + CHR(10) + ;
            "  cur.rclis=["   + ALLTRIM(rclis) + "]" + CHR(13) + CHR(10) + ;
            "  cur.idconta=[" + ALLTRIM(idconta) + "]" + CHR(13) + CHR(10) + ;
            "  BO.iclis=["    + loc_oForm.this_oBusinessObject.this_cIclis + "]" + CHR(13) + CHR(10) + ;
            "  BO.rclis=["    + loc_oForm.this_oBusinessObject.this_cRclis + "]" + CHR(13) + CHR(10) + ;
            "  BO.idconta=["  + loc_oForm.this_oBusinessObject.this_cIdConta + "]" + CHR(13) + CHR(10)

        *-- BOParaForm: zera as celulas na mao e prova que elas voltam do cursor
        loc_oForm.this_oBusinessObject.this_cIclis = ""
        loc_oForm.this_oBusinessObject.this_cRclis = ""

        loc_cOut = loc_cOut + "--- BOParaForm ---" + CHR(13) + CHR(10) + ;
            "ret=[" + TRANSFORM(loc_oForm.ExporBOParaForm()) + "]" + CHR(13) + CHR(10) + ;
            "  Cel1=[" + ALLTRIM(loc_oCel1.Value) + "]" + CHR(13) + CHR(10) + ;
            "  Cel2=[" + ALLTRIM(loc_oCel2.Value) + "]" + CHR(13) + CHR(10) + ;
            "  BO.iclis=[" + loc_oForm.this_oBusinessObject.this_cIclis + "]" + CHR(13) + CHR(10)

        *-- ContarContas tem de enxergar a linha preenchida (guard do Imprimir)
        loc_cOut = loc_cOut + "ContarContas=[" + ;
            TRANSFORM(loc_oForm.this_oBusinessObject.ContarContas()) + "]" + CHR(13) + CHR(10)

        *-- LimparCampos: par de celulas + linha (inclusive idconta)
        loc_cOut = loc_cOut + "--- LimparCampos ---" + CHR(13) + CHR(10) + ;
            "ret=[" + TRANSFORM(loc_oForm.ExporLimparCampos()) + "]" + CHR(13) + CHR(10)

        SELECT (loc_cCur)
        GO TOP IN (loc_cCur)
        loc_cOut = loc_cOut + ;
            "  Cel1=["        + ALLTRIM(loc_oCel1.Value) + "]" + CHR(13) + CHR(10) + ;
            "  Cel2=["        + ALLTRIM(loc_oCel2.Value) + "]" + CHR(13) + CHR(10) + ;
            "  cur.iclis=["   + ALLTRIM(iclis) + "]" + CHR(13) + CHR(10) + ;
            "  cur.idconta=[" + ALLTRIM(idconta) + "]" + CHR(13) + CHR(10) + ;
            "  ContarContas=[" + TRANSFORM(loc_oForm.this_oBusinessObject.ContarContas()) + "]" + CHR(13) + CHR(10)

        *-- AjustarBotoesPorModo chamado de fora (como o harness faz)
        loc_cOut = loc_cOut + "AjustarBotoesPorModo=[" + ;
            TRANSFORM(loc_oForm.AjustarBotoesPorModo()) + "] Modo=[" + ;
            loc_oForm.this_cModoAtual + "] GridRO=[" + ;
            TRANSFORM(loc_oForm.grd_4c_Dados.ReadOnly) + "]" + CHR(13) + CHR(10)

        *-- BtnCancelarClick por ULTIMO: ele DESTROI o form (Release)
        loc_oForm.BtnCancelarClick()
        loc_cOut = loc_cOut + "AposCancelar_VARTYPE=[" + VARTYPE(loc_oForm) + ;
            "] CursorUsed=[" + TRANSFORM(USED(loc_cCur)) + "]" + CHR(13) + CHR(10)
    ENDIF

CATCH TO loc_oErro
    loc_cOut = loc_cOut + "ERRO=" + loc_oErro.Message + CHR(13) + CHR(10) + ;
        "LINHA=" + TRANSFORM(loc_oErro.LineNo) + CHR(13) + CHR(10) + ;
        "PROC=" + loc_oErro.Procedure + CHR(13) + CHR(10)
ENDTRY

= STRTOFILE(loc_cOut, "C:\4c\automation\_probe865f8.txt")
QUIT

*==============================================================================
* Subclasse SO DO PROBE: FormParaBO/BOParaForm/LimparCampos sao hooks
* PROTECTED herdados de FormBase (regra #51) e nao podem ser chamados de fora.
* Esta subclasse expoe os tres por metodos publicos, de DENTRO da hierarquia,
* para que o probe consiga exercita-los. Nao faz parte do form migrado.
*==============================================================================
DEFINE CLASS ProbeImpFu865 AS FormSIGIMPFU
    PROCEDURE ExporFormParaBO()
        RETURN THIS.FormParaBO()
    ENDPROC
    PROCEDURE ExporBOParaForm()
        RETURN THIS.BOParaForm()
    ENDPROC
    PROCEDURE ExporLimparCampos()
        RETURN THIS.LimparCampos()
    ENDPROC
ENDDEFINE
