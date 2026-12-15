*==============================================================================
* test_fase8_sigremgr.prg - Harness da Fase 8 do FormSIGREMGR (task874)
* Prova que o form INSTANCIA e que os metodos de consolidacao da Fase 8
* existem, tem o ESCOPO certo e FUNCIONAM em runtime (compilar limpo nao prova
* nada - metodo/propriedade inexistente so estoura ao ser acionado).
* Bootstrap MINIMO (sem ConfigurarAmbiente, que abre conexao SQL).
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET DATE TO BRITISH
SET CENTURY ON

LOCAL lcLog, loForm, loErr, lcCls, lcUtl, lcCRLF, lnI
LOCAL lcNome, lnFalhas, lcRet, loPg
lcCRLF   = CHR(13) + CHR(10)
lcLog    = "C:\4c\automation\vfp_helpers\test_fase8_sigremgr_resultado.txt"
lcCls    = "C:\4c\projeto\app\classes\"
lcUtl    = "C:\4c\projeto\app\utils\"
lnFalhas = 0

STRTOFILE("=== TESTE FASE 8 FormSIGREMGR (consolidacao) ===" + lcCRLF, lcLog, 0)

PUBLIC gb_4c_ModoTeste, gb_4c_ValidandoUI, gnConnHandle
PUBLIC gc_4c_CaminhoIcones, gc_4c_CaminhoReports, gc_4c_CaminhoFramework
PUBLIC gc_4c_UsuarioLogado, go_4c_Sistema, gc_4c_ArquivoErroTeste
gb_4c_ModoTeste        = .T.
gb_4c_ValidandoUI      = .F.
gnConnHandle           = -1

*-- OBRIGATORIO junto com gb_4c_ModoTeste: EscreverErroParaArquivo exige as
*-- DUAS coisas (flag + nome de arquivo). Sem esta linha MsgErro/MsgAviso caem
*-- num MESSAGEBOX real e o teste TRAVA sem produzir resultado.
gc_4c_ArquivoErroTeste = "C:\4c\automation\vfp_helpers\test_fase8_sigremgr_dialogs.txt"
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_CaminhoReports   = "C:\4c\projeto\app\reports\"
gc_4c_CaminhoFramework = "C:\4c\Framework\"
gc_4c_UsuarioLogado    = "TESTE"

go_4c_Sistema = CREATEOBJECT("Empty")
ADDPROPERTY(go_4c_Sistema, "cCodEmpresa", "001")
ADDPROPERTY(go_4c_Sistema, "cEmpresa", "TESTE")

SET PATH TO ("C:\4c\projeto\app\classes,C:\4c\projeto\app\utils,C:\4c\projeto\app\forms\relatorios")

TRY
    SET PROCEDURE TO (lcUtl + "functions.prg")  ADDITIVE
    SET PROCEDURE TO (lcUtl + "messages.prg")   ADDITIVE
    SET PROCEDURE TO (lcUtl + "validators.prg") ADDITIVE
    SET PROCEDURE TO (lcCls + "businessbase.prg")  ADDITIVE
    SET PROCEDURE TO (lcCls + "dataaccess.prg")    ADDITIVE
    SET PROCEDURE TO (lcCls + "relatoriobase.prg") ADDITIVE
    SET PROCEDURE TO (lcCls + "formbase.prg")      ADDITIVE
    SET PROCEDURE TO (lcCls + "SIGREMGRBO.prg")    ADDITIVE
    SET PROCEDURE TO "C:\4c\projeto\app\forms\relatorios\FormSIGREMGR.prg" ADDITIVE
    STRTOFILE("SET PROCEDURE     : OK" + lcCRLF, lcLog, 1)
CATCH TO loErr
    STRTOFILE("SET PROCEDURE     : FALHA - " + loErr.Message + lcCRLF, lcLog, 1)
    lnFalhas = lnFalhas + 1
ENDTRY

*-- 1) INSTANCIACAO
loForm = .NULL.
TRY
    loForm = CREATEOBJECT("FormSIGREMGR")
CATCH TO loErr
    STRTOFILE("CREATEOBJECT      : FALHA - " + loErr.Message + ;
        " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
ENDTRY

IF VARTYPE(loForm) != "O"
    STRTOFILE("CREATEOBJECT      : FALHA - retornou " + VARTYPE(loForm) + lcCRLF, lcLog, 1)
    lnFalhas = lnFalhas + 1
ELSE
    STRTOFILE("CREATEOBJECT      : OK (form instanciado)" + lcCRLF, lcLog, 1)

    *==========================================================================
    * 2) EXISTENCIA dos nomes que o pipeline cobra
    *==========================================================================
    STRTOFILE(lcCRLF + "--- EXISTENCIA DOS METODOS DA FASE 8 ---" + lcCRLF, lcLog, 1)

    LOCAL ARRAY laNomes[8]
    laNomes[1] = "LimparCampos"
    laNomes[2] = "HabilitarCampos"
    laNomes[3] = "AjustarBotoesPorModo"
    laNomes[4] = "CarregarLista"
    laNomes[5] = "FormParaBO"
    laNomes[6] = "BOParaForm"
    laNomes[7] = "BtnCancelarClick"
    laNomes[8] = "BtnSalvarClick"

    FOR lnI = 1 TO ALEN(laNomes)
        lcNome = laNomes[lnI]
        IF PEMSTATUS(loForm, lcNome, 5)
            STRTOFILE(PADR(lcNome, 24) + ": EXISTE" + lcCRLF, lcLog, 1)
        ELSE
            STRTOFILE(PADR(lcNome, 24) + ": AUSENTE  <<< FALHA" + lcCRLF, lcLog, 1)
            lnFalhas = lnFalhas + 1
        ENDIF
    ENDFOR

    *==========================================================================
    * 3) ESCOPO: os 4 chamados de FORA da classe (harness/BINDEVENT) tem de
    *    ACEITAR chamada externa. PEMSTATUS(...,5) devolve .T. ate para metodo
    *    PROTECTED, entao so a CHAMADA real prova o escopo (regra #3).
    *==========================================================================
    STRTOFILE(lcCRLF + "--- ESCOPO PUBLIC (chamada externa tem de FUNCIONAR) ---" + lcCRLF, lcLog, 1)

    TRY
        loForm.HabilitarCampos(.F.)
        loForm.HabilitarCampos(.T.)
        STRTOFILE("HabilitarCampos()    : OK (PUBLIC, .F. e .T.)" + lcCRLF, lcLog, 1)
    CATCH TO loErr
        STRTOFILE("HabilitarCampos()    : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    *-- Sem argumento: o default .T. vem de PCOUNT, nao de VARTYPE
    TRY
        loForm.HabilitarCampos()
        STRTOFILE("HabilitarCampos() s/arg: OK (default .T. por PCOUNT)" + lcCRLF, lcLog, 1)
    CATCH TO loErr
        STRTOFILE("HabilitarCampos() s/arg: FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    TRY
        loForm.AjustarBotoesPorModo()
        STRTOFILE("AjustarBotoesPorModo(): OK (PUBLIC)" + lcCRLF, lcLog, 1)
    CATCH TO loErr
        STRTOFILE("AjustarBotoesPorModo(): FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    TRY
        lcRet = TRANSFORM(loForm.CarregarLista())
        STRTOFILE("CarregarLista()      : retornou " + lcRet + ;
            IIF(lcRet == ".T.", " (OK)", " <<< esperado .T.") + lcCRLF, lcLog, 1)
        IF lcRet != ".T."
            lnFalhas = lnFalhas + 1
        ENDIF
    CATCH TO loErr
        STRTOFILE("CarregarLista()      : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    TRY
        loForm.BtnCancelarClick()
        STRTOFILE("BtnCancelarClick()   : OK (PUBLIC)" + lcCRLF, lcLog, 1)
    CATCH TO loErr
        STRTOFILE("BtnCancelarClick()   : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    *==========================================================================
    * 4) EFEITO REAL: LimparCampos tem de zerar os campos e por o OptionGroup
    *    de Preco em 1 (1-based - nunca 0), e BtnCancelarClick tem de fazer o
    *    mesmo. Checar o VALOR, nao so a ausencia de excecao.
    *==========================================================================
    STRTOFILE(lcCRLF + "--- EFEITO REAL NA TELA ---" + lcCRLF, lcLog, 1)
    TRY
        loPg = loForm.pgf_4c_Paginas.Page1
        loPg.txt_4c__cd_moeda.Value   = "99"
        loPg.txt_4c__grupo.Value      = "ZZ"
        loPg.txt_4c__dt_inicial.Value = DATE()
        loPg.obj_4c_Fwoption1.Value   = 3

        *-- LimparCampos eh PROTECTED (herdado do FormBase, regra #51): exercitar
        *-- por BtnCancelarClick, que eh o funil PUBLIC que o chama por dentro.
        loForm.BtnCancelarClick()

        STRTOFILE("cd_moeda apos limpar : [" + TRANSFORM(loPg.txt_4c__cd_moeda.Value) + "]" + ;
            IIF(EMPTY(loPg.txt_4c__cd_moeda.Value), " (OK)", " <<< FALHA") + lcCRLF, lcLog, 1)
        IF !EMPTY(loPg.txt_4c__cd_moeda.Value)
            lnFalhas = lnFalhas + 1
        ENDIF

        STRTOFILE("grupo apos limpar    : [" + TRANSFORM(loPg.txt_4c__grupo.Value) + "]" + ;
            IIF(EMPTY(loPg.txt_4c__grupo.Value), " (OK)", " <<< FALHA") + lcCRLF, lcLog, 1)
        IF !EMPTY(loPg.txt_4c__grupo.Value)
            lnFalhas = lnFalhas + 1
        ENDIF

        STRTOFILE("dt_inicial apos limpar: [" + TRANSFORM(loPg.txt_4c__dt_inicial.Value) + "]" + ;
            IIF(EMPTY(loPg.txt_4c__dt_inicial.Value), " (OK)", " <<< FALHA") + lcCRLF, lcLog, 1)
        IF !EMPTY(loPg.txt_4c__dt_inicial.Value)
            lnFalhas = lnFalhas + 1
        ENDIF

        STRTOFILE("OptionGroup Preco    : " + TRANSFORM(loPg.obj_4c_Fwoption1.Value) + ;
            IIF(loPg.obj_4c_Fwoption1.Value = 1, " (OK, default fwoption)", " <<< esperado 1") + lcCRLF, lcLog, 1)
        IF loPg.obj_4c_Fwoption1.Value != 1
            lnFalhas = lnFalhas + 1
        ENDIF

        *-- When do legado: descricao digitavel so com o codigo vazio
        STRTOFILE("ds_moeda.Enabled     : " + TRANSFORM(loPg.txt_4c__ds_moeda.Enabled) + ;
            IIF(loPg.txt_4c__ds_moeda.Enabled, " (OK, codigo vazio)", " <<< esperado .T.") + lcCRLF, lcLog, 1)
        IF !loPg.txt_4c__ds_moeda.Enabled
            lnFalhas = lnFalhas + 1
        ENDIF

        loPg.txt_4c__cd_moeda.Value = "01"
        loForm.AtualizarEstadoDescricoes()
        STRTOFILE("ds_moeda.Enabled c/cod: " + TRANSFORM(loPg.txt_4c__ds_moeda.Enabled) + ;
            IIF(!loPg.txt_4c__ds_moeda.Enabled, " (OK, trava com codigo)", " <<< esperado .F.") + lcCRLF, lcLog, 1)
        IF loPg.txt_4c__ds_moeda.Enabled
            lnFalhas = lnFalhas + 1
        ENDIF

        *-- Encerrar NUNCA desabilitado (unica saida: ControlBox = .F.)
        loForm.AjustarBotoesPorModo()
        STRTOFILE("Buttons(4) Encerrar  : " + TRANSFORM(loForm.cmg_4c_Botoes.Buttons(4).Enabled) + ;
            IIF(loForm.cmg_4c_Botoes.Buttons(4).Enabled, " (OK)", " <<< tem de ficar .T.") + lcCRLF, lcLog, 1)
        IF !loForm.cmg_4c_Botoes.Buttons(4).Enabled
            lnFalhas = lnFalhas + 1
        ENDIF
    CATCH TO loErr
        STRTOFILE("EFEITO REAL          : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    *==========================================================================
    * 5) IDA E VOLTA: FormParaRelatorio (tela -> BO) e BOParaForm (BO -> tela).
    *    Os dois sao PROTECTED; a chamada externa tem de ser RECUSADA, e o
    *    caminho de volta eh exercitado por dentro, via BtnCancelarClick nao -
    *    aqui se mede escrevendo no BO e lendo de volta pelo proprio form.
    *==========================================================================
    STRTOFILE(lcCRLF + "--- ESCOPO PROTECTED (LimparCampos/FormParaBO/BOParaForm) ---" + lcCRLF, lcLog, 1)
    TRY
        loForm.LimparCampos()
        STRTOFILE("LimparCampos externo : ACEITOU <<< deveria ser PROTECTED" + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    CATCH TO loErr
        STRTOFILE("LimparCampos externo : RECUSADO (PROTECTED ok) - " + loErr.Message + lcCRLF, lcLog, 1)
    ENDTRY

    TRY
        loForm.FormParaBO()
        STRTOFILE("FormParaBO externo   : ACEITOU <<< deveria ser PROTECTED" + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    CATCH TO loErr
        STRTOFILE("FormParaBO externo   : RECUSADO (PROTECTED ok) - " + loErr.Message + lcCRLF, lcLog, 1)
    ENDTRY

    TRY
        loForm.BOParaForm()
        STRTOFILE("BOParaForm externo   : ACEITOU <<< deveria ser PROTECTED" + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    CATCH TO loErr
        STRTOFILE("BOParaForm externo   : RECUSADO (PROTECTED ok) - " + loErr.Message + lcCRLF, lcLog, 1)
    ENDTRY

    TRY
        loForm.Release()
    CATCH TO loErr
    ENDTRY
ENDIF

STRTOFILE(lcCRLF + "=== FALHAS: " + TRANSFORM(lnFalhas) + " ===" + lcCRLF, lcLog, 1)
STRTOFILE("=== FIM ===" + lcCRLF, lcLog, 1)
QUIT
