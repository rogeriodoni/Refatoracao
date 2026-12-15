*==============================================================================
* ProbeF8SigMdVnd859.prg
*
* Prova, INSTANCIANDO de verdade (regra "a tela abriu so se prova
* instanciando"), que a Fase 8 de SIGMDVND -> FormSIGMDVND entrega:
*   1) o form ABRE (CREATEOBJECT devolve objeto, nao .F.);
*   2) os tres handlers de InteractiveChange sao PUBLIC (BINDEVENT exige) e
*      executam a CASCATA do legado - cada um limpando exatamente os campos
*      que o dump manda limpar, e nenhum a mais;
*   3) FormParaBO / BOParaForm existem, sao PROTECTED como em FormBase
*      (PROTECTED na base vale para a subclasse - regra #51) e FUNCIONAM:
*      round-trip real pelas properties do BO;
*   4) CarregarDadosMovimento() devolve .F. SEM travar nem estourar quando
*      nao ha conexao (gnConnHandle invalido) - o guard de ConexaoAtiva
*      impede o SQLEXEC que dispararia excecao;
*   5) Activate() eh idempotente: a guarda this_lFocoInicialAplicado impede
*      o segundo SetFocus (que roubaria o foco ao fechar um picker modal);
*   6) os metodos que o harness de teste chama de FORA da classe sao PUBLIC.
*
* Os hooks PROTECTED sao exercitados por uma SUBCLASSE (ProbeFormSIGMDVND, no
* fim deste arquivo), nunca direto do script: PEMSTATUS(...,5) responde
* "existe?", nao "da para chamar daqui?".
*
* SET SAFETY OFF / SET RESOURCE OFF: o pipeline roda sem supervisao.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

IF !DIRECTORY("C:\4c\automation\logs_task859")
    MD "C:\4c\automation\logs_task859"
ENDIF

PUBLIC gb_4c_ModoTeste, gb_4c_ValidandoUI, gc_4c_ArquivoErroTeste
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\logs_task859\probe_f8_erros.txt"
STRTOFILE("", gc_4c_ArquivoErroTeste)

CD C:\4c\projeto\app\start
DO config.prg

*-- config.prg reseta as flags: religar DEPOIS dele
gb_4c_ValidandoUI = .T.
gb_4c_ModoTeste   = .T.

*-- Garantir que NENHUM caminho alcance o SQL Server neste probe
PUBLIC gnConnHandle
gnConnHandle = -1

SET PATH TO (gcCaminhoBase + "," + gcCaminhoClasses + "," + gcCaminhoUtils + "," + gcCaminhoForms + "," + gcCaminhoIcones)
SET PROCEDURE TO (gcCaminhoClasses + "dataaccess.prg")   ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "businessbase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "formbase.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "gridbase.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormErro.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "functions.prg")    ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "messages.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "validators.prg")   ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "SIGMDVNDBO.prg")   ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSIGMDVND.prg") ADDITIVE

LOCAL loc_oForm, loc_oErro, loc_cOut, loc_lOk, loc_cNL, loc_nI
loc_cNL  = CHR(13) + CHR(10)
loc_cOut = "=== PROBE FASE 8 - FormSIGMDVND - " + TTOC(DATETIME()) + " ===" + loc_cNL
loc_lOk  = .T.

*------------------------------------------------------------------------------
* 1) O form ABRE
*------------------------------------------------------------------------------
TRY
    loc_oForm = CREATEOBJECT("ProbeFormSIGMDVND")
CATCH TO loc_oErro
    loc_oForm = .NULL.
    loc_cOut = loc_cOut + "[1] CREATEOBJECT ESTOUROU: " + loc_oErro.Message + ;
        " (linha " + TRANSFORM(loc_oErro.LineNo) + ", proc " + loc_oErro.Procedure + ")" + loc_cNL
    loc_lOk = .F.
ENDTRY

IF VARTYPE(loc_oForm) = "O"
    loc_cOut = loc_cOut + "[1] form ABRE: OK (BaseClass=" + loc_oForm.BaseClass + ;
        ", Caption=[" + loc_oForm.Caption + "], Width=" + TRANSFORM(loc_oForm.Width) + ;
        ", Height=" + TRANSFORM(loc_oForm.Height) + ")" + loc_cNL
ELSE
    loc_cOut = loc_cOut + "[1] form NAO abre - VARTYPE=" + VARTYPE(loc_oForm) + loc_cNL
    loc_lOk = .F.
ENDIF

IF VARTYPE(loc_oForm) = "O"
    *--------------------------------------------------------------------------
    * 2) Cascata dos tres InteractiveChange
    *--------------------------------------------------------------------------
    LOCAL ARRAY loc_aPub[9]
    loc_aPub[1] = "EmpsInteractiveChange"
    loc_aPub[2] = "DopesInteractiveChange"
    loc_aPub[3] = "NumesInteractiveChange"
    loc_aPub[4] = "InvalidarMovimentoLocalizado"
    loc_aPub[5] = "CarregarDadosMovimento"
    loc_aPub[6] = "BtnCarregarClick"
    loc_aPub[7] = "BtnProcessarClick"
    loc_aPub[8] = "BtnCancelarClick"
    loc_aPub[9] = "ValidarCamposObrigatorios"

    FOR loc_nI = 1 TO 9
        *-- atributo 2 = PROTECTED. Handler de BINDEVENT e metodo chamado pelo
        *-- harness NAO podem ser PROTECTED (regra #3/#51).
        IF PEMSTATUS(loc_oForm, loc_aPub[loc_nI], 2)
            loc_cOut = loc_cOut + "[2] " + loc_aPub[loc_nI] + " esta PROTECTED - FALHA" + loc_cNL
            loc_lOk = .F.
        ELSE
            loc_cOut = loc_cOut + "[2] " + loc_aPub[loc_nI] + ": PUBLIC OK" + loc_cNL
        ENDIF
    ENDFOR

    *-- getEmps: limpa Operacao + Numero + Antigo + Novo (Empresa fica)
    loc_oForm.txt_4c_Emps.Value   = "001"
    loc_oForm.txt_4c_Dopes.Value  = "MALOTE"
    loc_oForm.txt_4c_Numes.Value  = 3
    loc_oForm.txt_4c_VndAnt.Value = "0000000011"
    loc_oForm.txt_4c_VndNew.Value = "0000000022"
    loc_oForm.EmpsInteractiveChange()
    loc_cOut = loc_cOut + "[2a] getEmps cascata -> Emps=[" + loc_oForm.txt_4c_Emps.Value + ;
        "] Dopes=[" + loc_oForm.txt_4c_Dopes.Value + "] Numes=" + TRANSFORM(loc_oForm.txt_4c_Numes.Value) + ;
        " VndAnt=[" + loc_oForm.txt_4c_VndAnt.Value + "] VndNew=[" + loc_oForm.txt_4c_VndNew.Value + "]" + loc_cNL
    IF !(loc_oForm.txt_4c_Emps.Value == "001" AND EMPTY(loc_oForm.txt_4c_Dopes.Value) AND ;
         loc_oForm.txt_4c_Numes.Value = 0 AND EMPTY(loc_oForm.txt_4c_VndAnt.Value) AND ;
         EMPTY(loc_oForm.txt_4c_VndNew.Value))
        loc_cOut = loc_cOut + "[2a] FALHA - cascata de getEmps divergiu do legado" + loc_cNL
        loc_lOk = .F.
    ENDIF
    *-- VARTYPE do Numero tem de continuar NUMERICO (InputMask 999999)
    IF VARTYPE(loc_oForm.txt_4c_Numes.Value) != "N"
        loc_cOut = loc_cOut + "[2a] FALHA - txt_4c_Numes.Value virou " + ;
            VARTYPE(loc_oForm.txt_4c_Numes.Value) + " (deveria ser N)" + loc_cNL
        loc_lOk = .F.
    ENDIF

    *-- getDopes: limpa Numero + Antigo + Novo (Empresa E Operacao ficam)
    loc_oForm.txt_4c_Emps.Value   = "001"
    loc_oForm.txt_4c_Dopes.Value  = "MALOTE"
    loc_oForm.txt_4c_Numes.Value  = 3
    loc_oForm.txt_4c_VndAnt.Value = "0000000011"
    loc_oForm.txt_4c_VndNew.Value = "0000000022"
    loc_oForm.DopesInteractiveChange()
    loc_cOut = loc_cOut + "[2b] getDopes cascata -> Emps=[" + loc_oForm.txt_4c_Emps.Value + ;
        "] Dopes=[" + loc_oForm.txt_4c_Dopes.Value + "] Numes=" + TRANSFORM(loc_oForm.txt_4c_Numes.Value) + ;
        " VndAnt=[" + loc_oForm.txt_4c_VndAnt.Value + "] VndNew=[" + loc_oForm.txt_4c_VndNew.Value + "]" + loc_cNL
    IF !(loc_oForm.txt_4c_Emps.Value == "001" AND loc_oForm.txt_4c_Dopes.Value == "MALOTE" AND ;
         loc_oForm.txt_4c_Numes.Value = 0 AND EMPTY(loc_oForm.txt_4c_VndAnt.Value) AND ;
         EMPTY(loc_oForm.txt_4c_VndNew.Value))
        loc_cOut = loc_cOut + "[2b] FALHA - cascata de getDopes divergiu do legado" + loc_cNL
        loc_lOk = .F.
    ENDIF

    *-- getNumes: limpa so Antigo + Novo
    loc_oForm.txt_4c_Emps.Value   = "001"
    loc_oForm.txt_4c_Dopes.Value  = "MALOTE"
    loc_oForm.txt_4c_Numes.Value  = 3
    loc_oForm.txt_4c_VndAnt.Value = "0000000011"
    loc_oForm.txt_4c_VndNew.Value = "0000000022"
    loc_oForm.NumesInteractiveChange()
    loc_cOut = loc_cOut + "[2c] getNumes cascata -> Emps=[" + loc_oForm.txt_4c_Emps.Value + ;
        "] Dopes=[" + loc_oForm.txt_4c_Dopes.Value + "] Numes=" + TRANSFORM(loc_oForm.txt_4c_Numes.Value) + ;
        " VndAnt=[" + loc_oForm.txt_4c_VndAnt.Value + "] VndNew=[" + loc_oForm.txt_4c_VndNew.Value + "]" + loc_cNL
    IF !(loc_oForm.txt_4c_Emps.Value == "001" AND loc_oForm.txt_4c_Dopes.Value == "MALOTE" AND ;
         loc_oForm.txt_4c_Numes.Value = 3 AND EMPTY(loc_oForm.txt_4c_VndAnt.Value) AND ;
         EMPTY(loc_oForm.txt_4c_VndNew.Value))
        loc_cOut = loc_cOut + "[2c] FALHA - cascata de getNumes divergiu do legado" + loc_cNL
        loc_lOk = .F.
    ENDIF

    *--------------------------------------------------------------------------
    * 3) FormParaBO / BOParaForm - PROTECTED e funcionando
    *--------------------------------------------------------------------------
    FOR loc_nI = 1 TO 2
        LOCAL loc_cHook
        loc_cHook = IIF(loc_nI = 1, "FormParaBO", "BOParaForm")
        IF PEMSTATUS(loc_oForm, loc_cHook, 2)
            loc_cOut = loc_cOut + "[3] " + loc_cHook + ": PROTECTED OK (igual a FormBase)" + loc_cNL
        ELSE
            loc_cOut = loc_cOut + "[3] " + loc_cHook + " NAO esta PROTECTED - divergiu de FormBase" + loc_cNL
            loc_lOk = .F.
        ENDIF
    ENDFOR

    loc_oForm.txt_4c_Emps.Value   = "001"
    loc_oForm.txt_4c_Dopes.Value  = "MALOTE              "
    loc_oForm.txt_4c_Numes.Value  = 3
    loc_oForm.txt_4c_VndNew.Value = "0000000022"

    IF loc_oForm.ProbeFormParaBO()
        loc_cOut = loc_cOut + "[3a] FormParaBO -> BO: Emps=[" + loc_oForm.ProbeBOProp("this_cEmps") + ;
            "] Dopes=[" + loc_oForm.ProbeBOProp("this_cDopes") + ;
            "] Numes=" + loc_oForm.ProbeBOProp("this_nNumes") + ;
            " VndNovo=[" + loc_oForm.ProbeBOProp("this_cVendedorNovo") + "]" + loc_cNL
        IF !(loc_oForm.ProbeBOProp("this_cEmps") == "001" AND ;
             loc_oForm.ProbeBOProp("this_cDopes") == "MALOTE" AND ;
             loc_oForm.ProbeBOProp("this_cVendedorNovo") == "0000000022")
            loc_cOut = loc_cOut + "[3a] FALHA - FormParaBO nao transferiu os campos" + loc_cNL
            loc_lOk = .F.
        ENDIF
        *-- A CHAVE eh POSICIONAL: 3 + 20 + 6 = 29 (regra #42). Provar aqui que
        *-- o ALLTRIM do FormParaBO NAO encurtou nada, porque o PADR eh do BO.
        LOCAL loc_cChave
        loc_cChave = loc_oForm.ProbeMontarChave()
        loc_cOut = loc_cOut + "[3b] chave EmpDopNums=[" + loc_cChave + "] LEN=" + ;
            TRANSFORM(LEN(loc_cChave)) + " (esperado 29)" + loc_cNL
        IF LEN(loc_cChave) != 29
            loc_cOut = loc_cOut + "[3b] FALHA - chave posicional com tamanho errado" + loc_cNL
            loc_lOk = .F.
        ENDIF
    ELSE
        loc_cOut = loc_cOut + "[3a] FALHA - FormParaBO devolveu .F." + loc_cNL
        loc_lOk = .F.
    ENDIF

    *-- BOParaForm escreve SO o vendedor anterior, e NAO mexe nos campos de entrada
    loc_oForm.ProbeSetBOProp("this_cVendedorAnterior", "0000000099")
    loc_oForm.txt_4c_VndAnt.Value = ""
    loc_oForm.ProbeBOParaForm()
    loc_cOut = loc_cOut + "[3c] BOParaForm -> VndAnt=[" + loc_oForm.txt_4c_VndAnt.Value + ;
        "] (entrada preservada: Emps=[" + loc_oForm.txt_4c_Emps.Value + ;
        "] VndNew=[" + loc_oForm.txt_4c_VndNew.Value + "])" + loc_cNL
    IF !(loc_oForm.txt_4c_VndAnt.Value == "0000000099" AND ;
         loc_oForm.txt_4c_Emps.Value == "001" AND ;
         loc_oForm.txt_4c_VndNew.Value == "0000000022")
        loc_cOut = loc_cOut + "[3c] FALHA - BOParaForm nao espelhou VndAnt ou apagou a entrada" + loc_cNL
        loc_lOk = .F.
    ENDIF

    *--------------------------------------------------------------------------
    * 4) CarregarDadosMovimento sem conexao: .F. sem travar nem estourar
    *--------------------------------------------------------------------------
    LOCAL loc_lCarregou
    loc_lCarregou = .T.
    TRY
        loc_lCarregou = loc_oForm.CarregarDadosMovimento()
        loc_cOut = loc_cOut + "[4] CarregarDadosMovimento sem conexao devolveu " + ;
            IIF(loc_lCarregou, ".T.", ".F.") + loc_cNL
        IF loc_lCarregou
            loc_cOut = loc_cOut + "[4] FALHA - deveria devolver .F. sem conexao" + loc_cNL
            loc_lOk = .F.
        ENDIF
    CATCH TO loc_oErro
        loc_cOut = loc_cOut + "[4] FALHA - estourou: " + loc_oErro.Message + loc_cNL
        loc_lOk = .F.
    ENDTRY

    *--------------------------------------------------------------------------
    * 5) Activate idempotente (guarda do foco inicial)
    *--------------------------------------------------------------------------
    IF PEMSTATUS(loc_oForm, "this_lFocoInicialAplicado", 5)
        loc_cOut = loc_cOut + "[5] this_lFocoInicialAplicado antes=" + ;
            IIF(loc_oForm.this_lFocoInicialAplicado, ".T.", ".F.") + loc_cNL
        TRY
            loc_oForm.Activate()
            loc_oForm.Activate()
            loc_cOut = loc_cOut + "[5] Activate() x2 sem excecao; flag=" + ;
                IIF(loc_oForm.this_lFocoInicialAplicado, ".T.", ".F.") + loc_cNL
            IF !loc_oForm.this_lFocoInicialAplicado
                loc_cOut = loc_cOut + "[5] FALHA - a guarda nao foi marcada" + loc_cNL
                loc_lOk = .F.
            ENDIF
        CATCH TO loc_oErro
            loc_cOut = loc_cOut + "[5] FALHA - Activate estourou: " + loc_oErro.Message + loc_cNL
            loc_lOk = .F.
        ENDTRY
    ELSE
        loc_cOut = loc_cOut + "[5] FALHA - this_lFocoInicialAplicado nao existe" + loc_cNL
        loc_lOk = .F.
    ENDIF

    *--------------------------------------------------------------------------
    * 6) LimparCampos (PROTECTED, via subclasse) zera tudo
    *--------------------------------------------------------------------------
    loc_oForm.ProbeLimparCampos()
    loc_cOut = loc_cOut + "[6] apos LimparCampos -> Emps=[" + loc_oForm.txt_4c_Emps.Value + ;
        "] Dopes=[" + loc_oForm.txt_4c_Dopes.Value + "] Numes=" + TRANSFORM(loc_oForm.txt_4c_Numes.Value) + ;
        " VndAnt=[" + loc_oForm.txt_4c_VndAnt.Value + "] VndNew=[" + loc_oForm.txt_4c_VndNew.Value + ;
        "] BO.carregado=" + IIF(loc_oForm.ProbeBOFlagCarregado(), ".T.", ".F.") + loc_cNL
    IF !(EMPTY(loc_oForm.txt_4c_Emps.Value) AND EMPTY(loc_oForm.txt_4c_Dopes.Value) AND ;
         loc_oForm.txt_4c_Numes.Value = 0 AND EMPTY(loc_oForm.txt_4c_VndAnt.Value) AND ;
         EMPTY(loc_oForm.txt_4c_VndNew.Value) AND !loc_oForm.ProbeBOFlagCarregado())
        loc_cOut = loc_cOut + "[6] FALHA - LimparCampos deixou residuo" + loc_cNL
        loc_lOk = .F.
    ENDIF

    loc_oForm.Release()
ENDIF

loc_cOut = loc_cOut + loc_cNL + "RESULTADO: " + IIF(loc_lOk, "SUCESSO", "FALHA") + loc_cNL

IF FILE(gc_4c_ArquivoErroTeste)
    loc_cOut = loc_cOut + "--- erros capturados em modo teste ---" + loc_cNL + ;
        FILETOSTR(gc_4c_ArquivoErroTeste) + loc_cNL
ENDIF

STRTOFILE(loc_cOut, "C:\4c\automation\logs_task859\probe_f8_resultado.txt")
QUIT


*==============================================================================
* Subclasse do probe: abre os hooks PROTECTED para o script.
* PROTECTED herdado NAO pode ser alargado, mas a SUBCLASSE pode chama-los
* (chamada interna) e expor o resultado por um metodo publico proprio.
*==============================================================================
DEFINE CLASS ProbeFormSIGMDVND AS FormSIGMDVND

    FUNCTION ProbeFormParaBO()
        RETURN THIS.FormParaBO()
    ENDFUNC

    PROCEDURE ProbeBOParaForm()
        THIS.BOParaForm()
    ENDPROC

    PROCEDURE ProbeLimparCampos()
        THIS.LimparCampos()
    ENDPROC

    FUNCTION ProbeBOProp(par_cProp)
        LOCAL loc_uValor
        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN "<sem BO>"
        ENDIF
        loc_uValor = EVALUATE("THIS.this_oBusinessObject." + par_cProp)
        RETURN IIF(VARTYPE(loc_uValor) = "C", ALLTRIM(loc_uValor), TRANSFORM(loc_uValor))
    ENDFUNC

    PROCEDURE ProbeSetBOProp(par_cProp, par_uValor)
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            STORE par_uValor TO ("THIS.this_oBusinessObject." + par_cProp)
        ENDIF
    ENDPROC

    FUNCTION ProbeBOFlagCarregado()
        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .F.
        ENDIF
        RETURN THIS.this_oBusinessObject.this_lVendedorAnteriorCarregado
    ENDFUNC

    FUNCTION ProbeMontarChave()
        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN ""
        ENDIF
        RETURN THIS.this_oBusinessObject.MontarChaveEmpDopNums()
    ENDFUNC

ENDDEFINE
