*==============================================================================
* Probe826SigReLcqF8.prg
* Probe de INSTANCIACAO + exercicio dos metodos da FASE 8 do FormSigReLcq
* (task826). Grava o resultado em arquivo: a prova vem do ARQUIVO DE SAIDA,
* nunca do exit code (vfp9.exe pode compilar e sair sem executar).
*
* TRY/CATCH POR CHAMADA: sem isso um Program Error abre dialogo que ninguem
* fecha e o vfp9.exe -T PENDURA ate o timeout, sem log nenhum.
*
* FormParaBO/BOParaForm sao PROTECTED (herdado de FormBase, que a subclasse
* NAO pode alargar) - sao exercitados por uma subclasse de probe com wrappers
* publicos, que mora NESTE arquivo e nunca em projeto\app\.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gcLogProbe, gnConnHandle, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
PUBLIC gc_4c_CaminhoIcones, gc_4c_CaminhoFramework, gc_4c_UsuarioLogado, gc_4c_CaminhoReports
gcLogProbe = "C:\Users\roger\AppData\Local\Temp\probe826f8.txt"
=STRTOFILE("INICIO" + CHR(13) + CHR(10), gcLogProbe)

gnConnHandle           = -1
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\Users\roger\AppData\Local\Temp\probe826f8_erros.txt"
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_CaminhoFramework = "C:\4c\Framework\"
gc_4c_CaminhoReports   = "C:\4c\projeto\app\reports\"
gc_4c_UsuarioLogado    = "TESTE"

SET PATH TO ("C:\4c\projeto\app\utils,C:\4c\projeto\app\classes,C:\4c\projeto\app\forms\relatorios")
SET PROCEDURE TO "C:\4c\projeto\app\utils\functions.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\utils\messages.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\dataaccess.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\relatoriobase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\formbase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\SigReLcqBO.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\forms\relatorios\FormSigReLcq.prg" ADDITIVE
=STRTOFILE("DEPS-OK" + CHR(13) + CHR(10), gcLogProbe, 1)

LOCAL loF, loErr, loCnt, loBtn
TRY
    *-- Instancia a SUBCLASSE de probe no lugar do form (herda Init e tudo)
    loF = CREATEOBJECT("ProbeFormSigReLcq")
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

    loCnt = loF.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
    loBtn = loF.cmg_4c_Botoes

    *-- 2. HabilitarCampos() SEM argumento: o default tem de ser .T.
    *--    (parametro logico ausente chega como .F. - a armadilha do PCOUNT)
    TRY
        loF.HabilitarCampos()
        =STRTOFILE("HAB-SEM-ARG: cbo=" + TRANSFORM(loCnt.cbo_4c_CmbOrdem.Enabled) + ;
            " chkI=" + TRANSFORM(loCnt.chk_4c_ChkImprimir.Enabled) + ;
            " chkE=" + TRANSFORM(loCnt.chk_4c_ChkEmissor.Enabled) + ;
            " B1=" + TRANSFORM(loBtn.Buttons(1).Enabled) + ;
            " B4=" + TRANSFORM(loBtn.Buttons(4).Enabled) + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("HAB-SEM-ARG FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    *-- 3. HabilitarCampos(.F.): desabilita tudo MENOS o Buttons(4) (unica saida)
    TRY
        loF.HabilitarCampos(.F.)
        =STRTOFILE("HAB-FALSO: cbo=" + TRANSFORM(loCnt.cbo_4c_CmbOrdem.Enabled) + ;
            " chkI=" + TRANSFORM(loCnt.chk_4c_ChkImprimir.Enabled) + ;
            " B1=" + TRANSFORM(loBtn.Buttons(1).Enabled) + ;
            " B2=" + TRANSFORM(loBtn.Buttons(2).Enabled) + ;
            " B3=" + TRANSFORM(loBtn.Buttons(3).Enabled) + ;
            " B4=" + TRANSFORM(loBtn.Buttons(4).Enabled) + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("HAB-FALSO FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    TRY
        loF.HabilitarCampos(.T.)
        =STRTOFILE("HAB-VERDADE: cbo=" + TRANSFORM(loCnt.cbo_4c_CmbOrdem.Enabled) + ;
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
    *--    (a) mexer nos controles, (b) FormParaBO, (c) ler o BO,
    *--    (d) zerar os controles, (e) BOParaForm, (f) conferir a volta
    TRY
        loF.this_nNumLote = 777
        loCnt.cbo_4c_CmbOrdem.ListIndex    = 2
        loCnt.chk_4c_ChkImprimir.Value     = 1
        loCnt.chk_4c_ChkEmissor.Value      = 1

        loF.ProbeFormParaBO()
        =STRTOFILE("FORMPARABO: Ordem=[" + loF.this_oRelatorio.this_cOrdem + "]" + ;
            " Cmc7=" + TRANSFORM(loF.this_oRelatorio.this_lImprimeCmc7) + ;
            " Emissor=" + TRANSFORM(loF.this_oRelatorio.this_lImprimeEmissor) + ;
            " Lote=" + TRANSFORM(loF.this_oRelatorio.this_nNumLote) + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("FORMPARABO FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    TRY
        loCnt.cbo_4c_CmbOrdem.ListIndex = 1
        loCnt.chk_4c_ChkImprimir.Value  = 0
        loCnt.chk_4c_ChkEmissor.Value   = 0
        loF.this_nNumLote               = 0

        loF.ProbeBOParaForm()
        =STRTOFILE("BOPARAFORM: ListIndex=" + TRANSFORM(loCnt.cbo_4c_CmbOrdem.ListIndex) + ;
            " cbo=[" + loCnt.cbo_4c_CmbOrdem.Value + "]" + ;
            " chkI=" + TRANSFORM(loCnt.chk_4c_ChkImprimir.Value) + ;
            " chkE=" + TRANSFORM(loCnt.chk_4c_ChkEmissor.Value) + ;
            " Lote=" + TRANSFORM(loF.this_nNumLote) + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("BOPARAFORM FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    *-- 7. BOParaForm com texto de ordem INVALIDO no BO: tem de cair no item 1,
    *--    nunca deixar o combo em branco
    TRY
        loF.this_oRelatorio.this_cOrdem = "XXXX-INEXISTENTE"
        loCnt.cbo_4c_CmbOrdem.ListIndex = 2
        loF.ProbeBOParaForm()
        =STRTOFILE("BOPARAFORM-ORDEM-INVALIDA: ListIndex=" + TRANSFORM(loCnt.cbo_4c_CmbOrdem.ListIndex) + ;
            " cbo=[" + loCnt.cbo_4c_CmbOrdem.Value + "]" + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("BOPARAFORM-ORDEM-INVALIDA FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    *-- 8. BtnBuscarClick/BtnSalvarClick sem lote: ValidarFiltros tem de recusar
    *--    SEM travar (MsgAviso suprimido em modo teste) e sem REPORT FORM
    TRY
        loF.this_nNumLote = 0
        loF.BtnBuscarClick()
        =STRTOFILE("BTNBUSCAR-SEM-LOTE-OK (nao travou)" + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("BTNBUSCAR FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    TRY
        loF.BtnSalvarClick()
        =STRTOFILE("BTNSALVAR-SEM-LOTE-OK (nao travou)" + CHR(13) + CHR(10), gcLogProbe, 1)
    CATCH TO loErr
        =STRTOFILE("BTNSALVAR FALHOU: " + loErr.Message + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDTRY

    *-- 9. BtnCancelarClick: devolve os filtros ao padrao e NAO fecha o form
    TRY
        loCnt.cbo_4c_CmbOrdem.ListIndex = 2
        loCnt.chk_4c_ChkImprimir.Value  = 1
        loCnt.chk_4c_ChkEmissor.Value   = 1
        loF.BtnCancelarClick()
        =STRTOFILE("BTNCANCELAR: ListIndex=" + TRANSFORM(loCnt.cbo_4c_CmbOrdem.ListIndex) + ;
            " chkI=" + TRANSFORM(loCnt.chk_4c_ChkImprimir.Value) + ;
            " chkE=" + TRANSFORM(loCnt.chk_4c_ChkEmissor.Value) + ;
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
* ProbeFormSigReLcq - subclasse de probe: wrappers PUBLICOS para os hooks
* PROTECTED do FormBase (FormParaBO/BOParaForm). Subclasse alcanca membro
* protegido; script solto NAO - chamar de fora estoura "Property FORMPARABO is
* not found" e, em vfp9.exe -T, PENDURA o processo em dialogo mudo.
*==============================================================================
DEFINE CLASS ProbeFormSigReLcq AS FormSigReLcq

    PROCEDURE ProbeFormParaBO()
        THIS.FormParaBO()
    ENDPROC

    PROCEDURE ProbeBOParaForm()
        THIS.BOParaForm()
    ENDPROC

ENDDEFINE
