* ProbeF6Sigmdemp856.prg
* PROVA de instanciacao da Fase 6 do FormSigmdemp (task856), headless.
* NAO chama ConfigurarAmbiente() - ela nao retorna nesta maquina; carrega a
* mao so o que o form usa (memoria configurarambiente_bloqueia_probe_de_form).
* Checkpoints com STRTOFILE(...,1) para saber QUAL chamada pendurou, caso o
* processo seja morto por timeout.
SET SAFETY OFF
SET RESOURCE OFF

LOCAL loc_cOut, loc_oForm, loc_oErro, loc_nI, loc_cRel, loc_nEv
LOCAL ARRAY loc_aEv[1, 5]

loc_cOut = "C:\4c\automation\_f6mdemp856_probe.txt"
STRTOFILE("[1] inicio" + CHR(13) + CHR(10), loc_cOut)

PUBLIC gnConnHandle, gb_4c_ValidandoUI, gb_4c_ModoTeste
gnConnHandle      = 0
gb_4c_ValidandoUI = .T.
gb_4c_ModoTeste   = .T.

DO (("C:\4c\projeto\app\start\config.prg"))
STRTOFILE("[2] config.prg OK" + CHR(13) + CHR(10), loc_cOut, 1)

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
STRTOFILE("[3] SET PROCEDURE OK" + CHR(13) + CHR(10), loc_cOut, 1)

loc_cRel = ""

TRY
    loc_oForm = CREATEOBJECT("FormSigmdemp")
    STRTOFILE("[4] CREATEOBJECT retornou" + CHR(13) + CHR(10), loc_cOut, 1)

    loc_cRel = loc_cRel + "VARTYPE(oForm) = " + VARTYPE(loc_oForm) + CHR(13) + CHR(10)

    IF VARTYPE(loc_oForm) = "O"
        loc_cRel = loc_cRel + "BaseClass  = [" + loc_oForm.BaseClass + "]" + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "Caption    = [" + loc_oForm.Caption + "]" + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "Width      = " + TRANSFORM(loc_oForm.Width) + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "Height     = " + TRANSFORM(loc_oForm.Height) + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "ControlCount = " + TRANSFORM(loc_oForm.ControlCount) + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "MensagemErro = [" + ALLTRIM(loc_oForm.this_cMensagemErro) + "]" + ;
                   CHR(13) + CHR(10) + CHR(13) + CHR(10)

        *-- Os campos existem?
        loc_cRel = loc_cRel + "--- controles de campo ---" + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "txt_4c_Emps   = " + IIF(PEMSTATUS(loc_oForm, "txt_4c_Emps", 5), "SIM", "NAO") + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "txt_4c_Dopes  = " + IIF(PEMSTATUS(loc_oForm, "txt_4c_Dopes", 5), "SIM", "NAO") + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "txt_4c_Numes  = " + IIF(PEMSTATUS(loc_oForm, "txt_4c_Numes", 5), "SIM", "NAO") + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "txt_4c_EmpAnt = " + IIF(PEMSTATUS(loc_oForm, "txt_4c_EmpAnt", 5), "SIM", "NAO") + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "txt_4c_EmpNew = " + IIF(PEMSTATUS(loc_oForm, "txt_4c_EmpNew", 5), "SIM", "NAO") + ;
                   CHR(13) + CHR(10) + CHR(13) + CHR(10)

        *-- Os handlers de lookup existem e sao alcancaveis de FORA?
        loc_cRel = loc_cRel + "--- metodos de lookup (2 = PROTECTED) ---" + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "AbrirLookupEmps        existe=" + IIF(PEMSTATUS(loc_oForm, "AbrirLookupEmps", 5), "SIM", "NAO") + ;
                   " protected=" + IIF(PEMSTATUS(loc_oForm, "AbrirLookupEmps", 2), "SIM", "NAO") + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "AbrirLookupEmpNew      existe=" + IIF(PEMSTATUS(loc_oForm, "AbrirLookupEmpNew", 5), "SIM", "NAO") + ;
                   " protected=" + IIF(PEMSTATUS(loc_oForm, "AbrirLookupEmpNew", 2), "SIM", "NAO") + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "AbrirLookupDopes       existe=" + IIF(PEMSTATUS(loc_oForm, "AbrirLookupDopes", 5), "SIM", "NAO") + ;
                   " protected=" + IIF(PEMSTATUS(loc_oForm, "AbrirLookupDopes", 2), "SIM", "NAO") + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "ValidarEmpsLostFocus   existe=" + IIF(PEMSTATUS(loc_oForm, "ValidarEmpsLostFocus", 5), "SIM", "NAO") + ;
                   " protected=" + IIF(PEMSTATUS(loc_oForm, "ValidarEmpsLostFocus", 2), "SIM", "NAO") + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "ValidarEmpNewLostFocus existe=" + IIF(PEMSTATUS(loc_oForm, "ValidarEmpNewLostFocus", 5), "SIM", "NAO") + ;
                   " protected=" + IIF(PEMSTATUS(loc_oForm, "ValidarEmpNewLostFocus", 2), "SIM", "NAO") + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "ValidarDopesLostFocus  existe=" + IIF(PEMSTATUS(loc_oForm, "ValidarDopesLostFocus", 5), "SIM", "NAO") + ;
                   " protected=" + IIF(PEMSTATUS(loc_oForm, "ValidarDopesLostFocus", 2), "SIM", "NAO") + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "EmpsInteractiveChange  existe=" + IIF(PEMSTATUS(loc_oForm, "EmpsInteractiveChange", 5), "SIM", "NAO") + ;
                   " protected=" + IIF(PEMSTATUS(loc_oForm, "EmpsInteractiveChange", 2), "SIM", "NAO") + CHR(13) + CHR(10)
        loc_cRel = loc_cRel + "NumesInteractiveChange existe=" + IIF(PEMSTATUS(loc_oForm, "NumesInteractiveChange", 5), "SIM", "NAO") + ;
                   " protected=" + IIF(PEMSTATUS(loc_oForm, "NumesInteractiveChange", 2), "SIM", "NAO") + ;
                   CHR(13) + CHR(10) + CHR(13) + CHR(10)

        *-- Os BINDEVENT ficaram REGISTRADOS? (AEVENTS com 2 args = por objeto)
        loc_cRel = loc_cRel + "--- BINDEVENT registrados (AEVENTS) ---" + CHR(13) + CHR(10)
        loc_nEv = AEVENTS(loc_aEv, 0)
        loc_cRel = loc_cRel + "total de bindings na sessao = " + TRANSFORM(loc_nEv) + CHR(13) + CHR(10)
        FOR loc_nI = 1 TO loc_nEv
            IF VARTYPE(loc_aEv[loc_nI, 1]) = "O"
                loc_cRel = loc_cRel + "  " + PADR(loc_aEv[loc_nI, 1].Name, 16) + ;
                           " " + PADR(loc_aEv[loc_nI, 2], 20) + ;
                           " -> " + ALLTRIM(loc_aEv[loc_nI, 4]) + CHR(13) + CHR(10)
            ENDIF
        ENDFOR

        *-- Os handlers rodam sem estourar? (sem conexao, o guard ConexaoAtiva
        *-- tem de sair cedo; os InteractiveChange mexem so em .Value)
        loc_cRel = loc_cRel + CHR(13) + CHR(10) + "--- execucao dos handlers (headless, sem conexao) ---" + CHR(13) + CHR(10)

        loc_oForm.txt_4c_Emps.Value   = "001"
        loc_oForm.txt_4c_Numes.Value  = 123
        loc_oForm.txt_4c_EmpAnt.Value = "002"
        loc_oForm.txt_4c_EmpNew.Value = "003"

        loc_oForm.ValidarEmpsLostFocus()
        loc_cRel = loc_cRel + "ValidarEmpsLostFocus   OK (Emps=[" + ALLTRIM(loc_oForm.txt_4c_Emps.Value) + "])" + CHR(13) + CHR(10)

        loc_oForm.ValidarEmpNewLostFocus()
        loc_cRel = loc_cRel + "ValidarEmpNewLostFocus OK (EmpNew=[" + ALLTRIM(loc_oForm.txt_4c_EmpNew.Value) + "])" + CHR(13) + CHR(10)

        loc_oForm.ValidarDopesLostFocus()
        loc_cRel = loc_cRel + "ValidarDopesLostFocus  OK (Dopes=[" + ALLTRIM(loc_oForm.txt_4c_Dopes.Value) + "])" + CHR(13) + CHR(10)

        loc_oForm.EmpsKeyPress(115, 0)
        loc_oForm.EmpNewKeyPress(115, 0)
        loc_oForm.DopesKeyPress(115, 0)
        loc_cRel = loc_cRel + "KeyPress com 115 (letra s) nao abriu picker - OK" + CHR(13) + CHR(10)

        loc_oForm.NumesInteractiveChange()
        loc_cRel = loc_cRel + "NumesInteractiveChange OK (EmpAnt=[" + ALLTRIM(loc_oForm.txt_4c_EmpAnt.Value) + ;
                   "] EmpNew=[" + ALLTRIM(loc_oForm.txt_4c_EmpNew.Value) + "])" + CHR(13) + CHR(10)

        loc_oForm.txt_4c_EmpAnt.Value = "002"
        loc_oForm.txt_4c_EmpNew.Value = "003"
        loc_oForm.EmpsInteractiveChange()
        loc_cRel = loc_cRel + "EmpsInteractiveChange  OK (Numes=" + TRANSFORM(loc_oForm.txt_4c_Numes.Value) + ;
                   " EmpAnt=[" + ALLTRIM(loc_oForm.txt_4c_EmpAnt.Value) + ;
                   "] EmpNew=[" + ALLTRIM(loc_oForm.txt_4c_EmpNew.Value) + "])" + CHR(13) + CHR(10)

        loc_oForm.Release()
    ENDIF
CATCH TO loc_oErro
    loc_cRel = loc_cRel + CHR(13) + CHR(10) + "*** EXCECAO ***" + CHR(13) + CHR(10) + ;
               "Message   : " + loc_oErro.Message + CHR(13) + CHR(10) + ;
               "LineNo    : " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + CHR(10) + ;
               "Procedure : " + loc_oErro.Procedure + CHR(13) + CHR(10)
ENDTRY

STRTOFILE("[5] fim" + CHR(13) + CHR(10) + CHR(13) + CHR(10) + loc_cRel, loc_cOut, 1)

QUIT
