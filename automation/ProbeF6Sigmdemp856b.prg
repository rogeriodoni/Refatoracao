* ProbeF6Sigmdemp856b.prg
* Complemento do ProbeF6Sigmdemp856: prova que os BINDEVENT da Fase 6 ficaram
* REGISTRADOS. AEVENTS(a, 0) voltou 0 no primeiro probe - aqui mede a forma
* AEVENTS(a, oObjetoFonte), que eh a que lista os bindings POR OBJETO, e
* tambem o DataSessionId do form (binding fica na datasession do form).
SET SAFETY OFF
SET RESOURCE OFF

LOCAL loc_cOut, loc_oForm, loc_oErro, loc_cRel, loc_nI, loc_nEv, loc_nJ
LOCAL ARRAY loc_aEv[1, 5]
LOCAL ARRAY loc_aCtl[5]

loc_cOut = "C:\4c\automation\_f6mdemp856_probeb.txt"
STRTOFILE("[1] inicio" + CHR(13) + CHR(10), loc_cOut)

PUBLIC gnConnHandle, gb_4c_ValidandoUI, gb_4c_ModoTeste
gnConnHandle      = 0
gb_4c_ValidandoUI = .T.
gb_4c_ModoTeste   = .T.

DO (("C:\4c\projeto\app\start\config.prg"))

SET PATH TO (gc_4c_CaminhoBase + "," + gc_4c_CaminhoClasses + "," + ;
             gc_4c_CaminhoUtils + "," + gc_4c_CaminhoForms + "," + ;
             gc_4c_CaminhoIcones)

SET PROCEDURE TO (gc_4c_CaminhoClasses + "dataaccess.prg")        ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "businessbase.prg")      ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "formbase.prg")          ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "gridbase.prg")          ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "FormErro.prg")          ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "FormBuscaAuxiliar.prg") ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "functions.prg")         ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "messages.prg")          ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "validators.prg")        ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "SigmdempBO.prg")        ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoForms + "operacionais\FormSigmdemp.prg") ADDITIVE

loc_cRel = ""

TRY
    loc_oForm = CREATEOBJECT("FormSigmdemp")

    loc_cRel = loc_cRel + "DataSession   = " + TRANSFORM(loc_oForm.DataSession) + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "DataSessionId = " + TRANSFORM(loc_oForm.DataSessionId) + CHR(13) + CHR(10)
    loc_cRel = loc_cRel + "SET DATASESSION do probe = " + TRANSFORM(SET("DATASESSION")) + ;
               CHR(13) + CHR(10) + CHR(13) + CHR(10)

    loc_aCtl[1] = loc_oForm.txt_4c_Emps
    loc_aCtl[2] = loc_oForm.txt_4c_Dopes
    loc_aCtl[3] = loc_oForm.txt_4c_Numes
    loc_aCtl[4] = loc_oForm.txt_4c_EmpAnt
    loc_aCtl[5] = loc_oForm.txt_4c_EmpNew

    FOR loc_nJ = 1 TO 5
        loc_nEv = AEVENTS(loc_aEv, loc_aCtl[loc_nJ])
        loc_cRel = loc_cRel + PADR(loc_aCtl[loc_nJ].Name, 16) + " bindings = " + ;
                   TRANSFORM(loc_nEv) + CHR(13) + CHR(10)
        FOR loc_nI = 1 TO loc_nEv
            loc_cRel = loc_cRel + "    evento [" + ALLTRIM(loc_aEv[loc_nI, 3]) + ;
                       "] -> delegate [" + ALLTRIM(loc_aEv[loc_nI, 4]) + "]" + CHR(13) + CHR(10)
        ENDFOR
    ENDFOR

    *-- Dispara o evento REAL (nao o metodo) para provar que o binding
    *-- encaminha: InteractiveChange do campo Numes limpa EmpAnt/EmpNew.
    loc_oForm.txt_4c_EmpAnt.Value = "002"
    loc_oForm.txt_4c_EmpNew.Value = "003"
    RAISEEVENT(loc_oForm.txt_4c_Numes, "InteractiveChange")
    loc_cRel = loc_cRel + CHR(13) + CHR(10) + ;
               "RAISEEVENT(txt_4c_Numes, InteractiveChange): EmpAnt=[" + ;
               ALLTRIM(loc_oForm.txt_4c_EmpAnt.Value) + "] EmpNew=[" + ;
               ALLTRIM(loc_oForm.txt_4c_EmpNew.Value) + "]" + CHR(13) + CHR(10)

    *-- E o LostFocus do campo Emps: sem conexao o handler sai no guard, mas o
    *-- binding tem de ENCAMINHAR sem estourar (prova que o delegate existe).
    RAISEEVENT(loc_oForm.txt_4c_Emps, "LostFocus")
    loc_cRel = loc_cRel + "RAISEEVENT(txt_4c_Emps, LostFocus): encaminhou sem erro" + CHR(13) + CHR(10)

    loc_oForm.Release()
CATCH TO loc_oErro
    loc_cRel = loc_cRel + CHR(13) + CHR(10) + "*** EXCECAO ***" + CHR(13) + CHR(10) + ;
               "Message   : " + loc_oErro.Message + CHR(13) + CHR(10) + ;
               "LineNo    : " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + CHR(10) + ;
               "Procedure : " + loc_oErro.Procedure + CHR(13) + CHR(10)
ENDTRY

STRTOFILE("[2] fim" + CHR(13) + CHR(10) + CHR(13) + CHR(10) + loc_cRel, loc_cOut, 1)

QUIT
