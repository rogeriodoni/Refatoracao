*==============================================================================
* Probe829SigRePhiF8.prg
* Probe de INSTANCIACAO + exercicio dos metodos da FASE 8 do FormSigRePhi
* (task829). Grava o resultado em arquivo: a prova vem do ARQUIVO DE SAIDA,
* nunca do exit code (vfp9.exe pode compilar e sair sem executar).
*
* TRY/CATCH POR CHAMADA: sem isso um Program Error abre dialogo que ninguem
* fecha e o vfp9.exe -T PENDURA ate o timeout, sem log nenhum.
*
* FormParaBO/BOParaForm/LimparCampos sao PROTECTED - exercitados por uma
* subclasse de probe com wrappers publicos, que mora NESTE arquivo e nunca
* em projeto\app\.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gcLogProbe, gnConnHandle, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
PUBLIC gc_4c_CaminhoIcones, gc_4c_CaminhoFramework, gc_4c_UsuarioLogado, gc_4c_CaminhoReports
PUBLIC go_4c_Sistema
gcLogProbe = "C:\Users\roger\AppData\Local\Temp\probe829f8.txt"
=STRTOFILE("INICIO" + CHR(13) + CHR(10), gcLogProbe)

gnConnHandle           = -1
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\Users\roger\AppData\Local\Temp\probe829f8_erros.txt"
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_CaminhoFramework = "C:\4c\Framework\"
gc_4c_CaminhoReports   = "C:\4c\projeto\app\reports\"
gc_4c_UsuarioLogado    = "TESTE"

go_4c_Sistema = CREATEOBJECT("Empty")
=ADDPROPERTY(go_4c_Sistema, "cEmpresa", "EMPRESA TESTE")
=ADDPROPERTY(go_4c_Sistema, "cCodEmpresa", "001")

SET PATH TO ("C:\4c\projeto\app\utils,C:\4c\projeto\app\classes,C:\4c\projeto\app\forms\relatorios")
SET PROCEDURE TO "C:\4c\projeto\app\utils\functions.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\utils\messages.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\dataaccess.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\relatoriobase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\formbase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\SigRePhiBO.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\forms\relatorios\FormSigRePhi.prg" ADDITIVE
=STRTOFILE("DEPS-OK" + CHR(13) + CHR(10), gcLogProbe, 1)

LOCAL loF, loErr, loPag, loBtn
TRY
    *-- Instancia a SUBCLASSE de probe no lugar do form (herda Init e tudo)
    loF = CREATEOBJECT("ProbeFormSigRePhi")
CATCH TO loErr
    =STRTOFILE("CREATEOBJECT ERRO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
        " PROC=" + loErr.Procedure + CHR(13) + CHR(10), gcLogProbe, 1)
ENDTRY

=STRTOFILE("CRIADO vartype=" + VARTYPE(loF) + CHR(13) + CHR(10), gcLogProbe, 1)

IF VARTYPE(loF) = "O"
    *-- 1. Existencia dos metodos da Fase 8 (atributo 5) e ESCOPO (atributo 2)
    =STRTOFILE("EXISTE: BtnBuscarClick=" + TRANSFORM(PEMSTATUS(loF, "BtnBuscarClick", 5)) + ;
        " BtnSalvarClick="    + TRANSFORM(PEMSTATUS(loF, "BtnSalvarClick", 5)) + ;
        " BtnCancelarClick="  + TRANSFORM(PEMSTATUS(loF, "BtnCancelarClick", 5)) + ;
        " BtnEncerrarClick="  + TRANSFORM(PEMSTATUS(loF, "BtnEncerrarClick", 5)) + ;
        " HabilitarCampos="   + TRANSFORM(PEMSTATUS(loF, "HabilitarCampos", 5)) + ;
        " CarregarLista="     + TRANSFORM(PEMSTATUS(loF, "CarregarLista", 5)) + ;
        " AjustarBotoesPorModo=" + TRANSFORM(PEMSTATUS(loF, "AjustarBotoesPorModo", 5)) + ;
        " FormParaBO="        + TRANSFORM(PEMSTATUS(loF, "FormParaBO", 5)) + ;
        " BOParaForm="        + TRANSFORM(PEMSTATUS(loF, "BOParaForm", 5)) + CHR(13) + CHR(10), gcLogProbe, 1)

    *-- Protected = .T. so eh esperado em FormParaBO/BOParaForm/LimparCampos
    =STRTOFILE("PROTECTED: BtnBuscarClick=" + TRANSFORM(PEMSTATUS(loF, "BtnBuscarClick", 2)) + ;
        " BtnSalvarClick="    + TRANSFORM(PEMSTATUS(loF, "BtnSalvarClick", 2)) + ;
        " BtnCancelarClick="  + TRANSFORM(PEMSTATUS(loF, "BtnCancelarClick", 2)) + ;
        " BtnEncerrarClick="  + TRANSFORM(PEMSTATUS(loF, "BtnEncerrarClick", 2)) + ;
        " HabilitarCampos="   + TRANSFORM(PEMSTATUS(loF, "HabilitarCampos", 2)) + ;
        " CarregarLista="     + TRANSFORM(PEMSTATUS(loF, "CarregarLista", 2)) + ;
        " AjustarBotoesPorModo=" + TRANSFORM(PEMSTATUS(loF, "AjustarBotoesPorModo", 2)) + ;
        " FormParaBO="        + TRANSFORM(PEMSTATUS(loF, "FormParaBO", 2)) + ;
        " BOParaForm="        + TRANSFORM(PEMSTATUS(loF, "BOParaForm", 2)) + ;
        " LimparCampos="      + TRANSFORM(PEMSTATUS(loF, "LimparCampos", 2)) + CHR(13) + CHR(10), gcLogProbe, 1)

    loPag = loF.pgf_4c_Paginas.Page1
    loBtn = loF.cmg_4c_Botoes

    *-- 2. HabilitarCampos() SEM argumento: o default tem de ser .T.
    TRY
        loF.HabilitarCampos()
        =STRTOFILE("HAB-SEM-ARG: Op=" + TRANSFORM(loPag.txt_4c_Op.Enabled) + ;
            " TpGOp=" + TRANSFORM(loPag.txt_4c_TpGOp.Enabled) + ;
            " B1=" + TRANSFORM(loBtn.Buttons(1).Enabled) + ;
            " B4=" + TRANSFORM(loBtn.Buttons(4).Enabled) + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("HAB-SEM-ARG FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    *-- 3. HabilitarCampos(.F.): desabilita tudo MENOS o Buttons(4) (unica saida)
    TRY
        loF.HabilitarCampos(.F.)
        =STRTOFILE("HAB-FALSO: Op=" + TRANSFORM(loPag.txt_4c_Op.Enabled) + ;
            " TpGOp=" + TRANSFORM(loPag.txt_4c_TpGOp.Enabled) + ;
            " B1=" + TRANSFORM(loBtn.Buttons(1).Enabled) + ;
            " B2=" + TRANSFORM(loBtn.Buttons(2).Enabled) + ;
            " B3=" + TRANSFORM(loBtn.Buttons(3).Enabled) + ;
            " B4=" + TRANSFORM(loBtn.Buttons(4).Enabled) + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("HAB-FALSO FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    TRY
        loF.HabilitarCampos(.T.)
        =STRTOFILE("HAB-VERDADE: Op=" + TRANSFORM(loPag.txt_4c_Op.Enabled) + ;
            " B1=" + TRANSFORM(loBtn.Buttons(1).Enabled) + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("HAB-VERDADE FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    *-- 4. AjustarBotoesPorModo
    TRY
        loF.AjustarBotoesPorModo()
        =STRTOFILE("AJUSTABOTOES: B1=" + TRANSFORM(loBtn.Buttons(1).Enabled) + ;
            " B2=" + TRANSFORM(loBtn.Buttons(2).Enabled) + ;
            " B3=" + TRANSFORM(loBtn.Buttons(3).Enabled) + ;
            " B4=" + TRANSFORM(loBtn.Buttons(4).Enabled) + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("AJUSTABOTOES FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    *-- 5. CarregarLista
    TRY
        =STRTOFILE("CARREGARLISTA=" + TRANSFORM(loF.CarregarLista()) + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("CARREGARLISTA FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    *-- 6. Round-trip dos FILTROS: tela -> BO -> tela
    TRY
        loPag.txt_4c_Op.Value    = 12345
        loPag.txt_4c_TpGOp.Value = "TGOP01"

        loF.ProbeFormParaBO()
        =STRTOFILE("FORMPARABO: Op=" + TRANSFORM(loF.this_oRelatorio.this_nOp) + ;
            " TpGOp=[" + loF.this_oRelatorio.this_cTpGOp + "]" + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("FORMPARABO FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    TRY
        loPag.txt_4c_Op.Value    = 0
        loPag.txt_4c_TpGOp.Value = ""

        loF.ProbeBOParaForm()
        =STRTOFILE("BOPARAFORM: Op=" + TRANSFORM(loPag.txt_4c_Op.Value) + ;
            " TpGOp=[" + ALLTRIM(loPag.txt_4c_TpGOp.Value) + "]" + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("BOPARAFORM FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    *-- 7. LimparCampos (PROTECTED - via ProbeLimparCampos)
    TRY
        loPag.txt_4c_Op.Value    = 999
        loPag.txt_4c_TpGOp.Value = "ZZZZ"
        loF.ProbeLimparCampos()
        =STRTOFILE("LIMPARCAMPOS: Op=" + TRANSFORM(loPag.txt_4c_Op.Value) + ;
            " TpGOp=[" + ALLTRIM(loPag.txt_4c_TpGOp.Value) + "]" + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("LIMPARCAMPOS FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    *-- 8. BtnBuscarClick/BtnSalvarClick (delegam para Visualizar/Imprimir -
    *--    sem conexao real, PrepararDados falha dentro do TRY do BO e nao
    *--    deve travar nem lancar Program Error)
    TRY
        loF.BtnBuscarClick()
        =STRTOFILE("BTNBUSCAR-OK (nao travou)" + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("BTNBUSCAR FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    TRY
        loF.BtnSalvarClick()
        =STRTOFILE("BTNSALVAR-OK (nao travou)" + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("BTNSALVAR FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    *-- 9. BtnCancelarClick: devolve os filtros ao padrao e NAO fecha o form
    TRY
        loPag.txt_4c_Op.Value    = 555
        loPag.txt_4c_TpGOp.Value = "YYYY"
        loF.BtnCancelarClick()
        =STRTOFILE("BTNCANCELAR: Op=" + TRANSFORM(loPag.txt_4c_Op.Value) + ;
            " TpGOp=[" + ALLTRIM(loPag.txt_4c_TpGOp.Value) + "]" + ;
            " form_vivo=" + TRANSFORM(VARTYPE(loF) = "O") + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("BTNCANCELAR FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    *-- 10. BtnEncerrarClick: fecha o dialogo (ultimo teste - mata a referencia)
    TRY
        loF.BtnEncerrarClick()
        =STRTOFILE("BTNENCERRAR-OK vartype_depois=" + VARTYPE(loF) + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("BTNENCERRAR FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY
ENDIF

IF FILE(gc_4c_ArquivoErroTeste)
    =STRTOFILE("--- ERROS SUPRIMIDOS EM MODO TESTE ---" + CHR(13) + CHR(10) + ;
        FILETOSTR(gc_4c_ArquivoErroTeste) + CHR(13) + CHR(10), gcLogProbe, 1)
ELSE
    =STRTOFILE("--- NENHUM ERRO SUPRIMIDO REGISTRADO ---" + CHR(13) + CHR(10), gcLogProbe, 1)
ENDIF

=STRTOFILE("FIM" + CHR(13) + CHR(10), gcLogProbe, 1)
QUIT

*==============================================================================
* ProbeFormSigRePhi - subclasse de probe: wrappers PUBLICOS para os hooks
* PROTECTED (FormParaBO/BOParaForm/LimparCampos). Subclasse alcanca membro
* protegido; script solto NAO - chamar de fora estoura "Property FORMPARABO is
* not found" e, em vfp9.exe -T, PENDURA o processo em dialogo mudo.
*==============================================================================
DEFINE CLASS ProbeFormSigRePhi AS FormSigRePhi

    PROCEDURE ProbeFormParaBO()
        THIS.FormParaBO()
    ENDPROC

    PROCEDURE ProbeBOParaForm()
        THIS.BOParaForm()
    ENDPROC

    PROCEDURE ProbeLimparCampos()
        THIS.LimparCampos()
    ENDPROC

ENDDEFINE
