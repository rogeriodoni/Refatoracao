*==============================================================================
* test_fase8_sigrelcq.prg - Harness da Fase 8 do FormSigReLcq (task868)
*
* Prova que o form INSTANCIA e que os metodos acrescentados na Fase 8 existem,
* tem o ESCOPO certo e FUNCIONAM em runtime. Compilar limpo nao prova nada:
* metodo inexistente, propriedade que a classe nao tem e chamada de metodo
* PROTECTED de fora so estouram ao serem ACIONADOS (regras #13, #33, #51).
*
* Bootstrap MINIMO (sem ConfigurarAmbiente, que abre conexao SQL). O
* gnConnHandle fica em -1 de proposito: nenhum metodo exercitado aqui consulta
* o banco, e o unico caminho que consultaria (BO.PrepararDados) eh acionado
* SOMENTE com this_nNumLotes = 0, que o BO recusa ANTES do SQLEXEC.
*
* A subclasse ProbeFormSigReLcq existe para alcancar os tres metodos
* PROTECTED por dentro: de FORA eles tem de ser RECUSADOS (e isso tambem eh
* testado), mas o CORPO deles precisa ser provado.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET DATE TO BRITISH
SET CENTURY ON

LOCAL lcLog, loForm, loErr, lcCls, lcUtl, lcCRLF, lnI
LOCAL lcNome, lnFalhas, lcRet, loCnt, loBO
lcCRLF   = CHR(13) + CHR(10)
lcLog    = "C:\4c\automation\vfp_helpers\test_fase8_sigrelcq_resultado.txt"
lcCls    = "C:\4c\projeto\app\classes\"
lcUtl    = "C:\4c\projeto\app\utils\"
lnFalhas = 0

STRTOFILE("=== TESTE FASE 8 FormSigReLcq (contrato de metodos) ===" + lcCRLF, lcLog, 0)

PUBLIC gb_4c_ModoTeste, gb_4c_ValidandoUI, gnConnHandle
PUBLIC gc_4c_CaminhoIcones, gc_4c_CaminhoReports, gc_4c_CaminhoFramework
PUBLIC gc_4c_UsuarioLogado, go_4c_Sistema, gc_4c_ArquivoErroTeste
gb_4c_ModoTeste        = .T.
gb_4c_ValidandoUI      = .F.
gnConnHandle           = -1

*-- OBRIGATORIO junto com gb_4c_ModoTeste: EscreverErroParaArquivo exige as
*-- DUAS coisas (flag + nome de arquivo). Sem esta linha MsgErro/MsgAviso caem
*-- num MESSAGEBOX real e o teste TRAVA sem produzir resultado.
gc_4c_ArquivoErroTeste = "C:\4c\automation\vfp_helpers\test_fase8_sigrelcq_dialogs.txt"
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_CaminhoReports   = "C:\4c\projeto\app\reports\"
gc_4c_CaminhoFramework = "C:\4c\Framework\"
gc_4c_UsuarioLogado    = "TESTE"

go_4c_Sistema = CREATEOBJECT("Empty")
ADDPROPERTY(go_4c_Sistema, "cCodEmpresa", "001")
ADDPROPERTY(go_4c_Sistema, "cEmpresa", "TESTE")

STRTOFILE("dialogs suprimidos em: " + gc_4c_ArquivoErroTeste + lcCRLF, lcLog, 1)
STRTOFILE("" + lcCRLF, gc_4c_ArquivoErroTeste, 0)

SET PATH TO ("C:\4c\projeto\app\classes,C:\4c\projeto\app\utils,C:\4c\projeto\app\forms\relatorios")

TRY
    SET PROCEDURE TO (lcUtl + "functions.prg")  ADDITIVE
    SET PROCEDURE TO (lcUtl + "messages.prg")   ADDITIVE
    SET PROCEDURE TO (lcUtl + "validators.prg") ADDITIVE
    SET PROCEDURE TO (lcCls + "businessbase.prg")  ADDITIVE
    SET PROCEDURE TO (lcCls + "dataaccess.prg")    ADDITIVE
    SET PROCEDURE TO (lcCls + "relatoriobase.prg") ADDITIVE
    SET PROCEDURE TO (lcCls + "formbase.prg")      ADDITIVE
    SET PROCEDURE TO (lcCls + "SigReLcqBO.prg")    ADDITIVE
    SET PROCEDURE TO "C:\4c\projeto\app\forms\relatorios\FormSigReLcq.prg" ADDITIVE
    STRTOFILE("SET PROCEDURE           : OK" + lcCRLF, lcLog, 1)
CATCH TO loErr
    STRTOFILE("SET PROCEDURE           : FALHA - " + loErr.Message + lcCRLF, lcLog, 1)
    lnFalhas = lnFalhas + 1
ENDTRY

*==============================================================================
* 1) INSTANCIACAO - o Init inteiro (BO + cabecalho + botoes + PageFrame +
*    filtros + TabIndex + BINDEVENT + LimparCampos + AjustarBotoesPorModo)
*==============================================================================
loForm = .NULL.
TRY
    loForm = CREATEOBJECT("ProbeFormSigReLcq")
CATCH TO loErr
    STRTOFILE("CREATEOBJECT            : FALHA - " + loErr.Message + ;
        " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
ENDTRY

IF VARTYPE(loForm) != "O"
    STRTOFILE("CREATEOBJECT            : FALHA - retornou " + VARTYPE(loForm) + lcCRLF, lcLog, 1)
    lnFalhas = lnFalhas + 1
ELSE
    STRTOFILE("CREATEOBJECT            : OK (form instanciado)" + lcCRLF, lcLog, 1)

    *==========================================================================
    * 2) EXISTENCIA dos nomes que o pipeline cobra. PEMSTATUS(...,5) so diz que
    *    EXISTE, nao diz o escopo - o escopo vem das CHAMADAS mais abaixo.
    *==========================================================================
    STRTOFILE(lcCRLF + "--- EXISTENCIA DOS METODOS DA FASE 8 ---" + lcCRLF, lcLog, 1)

    LOCAL ARRAY laNomes[11]
    laNomes[1]  = "BtnBuscarClick"
    laNomes[2]  = "BtnSalvarClick"
    laNomes[3]  = "BtnCancelarClick"
    laNomes[4]  = "BtnEncerrarClick"
    laNomes[5]  = "HabilitarCampos"
    laNomes[6]  = "LimparCampos"
    laNomes[7]  = "CarregarLista"
    laNomes[8]  = "AjustarBotoesPorModo"
    laNomes[9]  = "FormParaBO"
    laNomes[10] = "BOParaForm"
    laNomes[11] = "AlternarPagina"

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
    * 3) ESCOPO: FormParaBO / BOParaForm / LimparCampos sao PROTECTED (o
    *    FormBase os declara assim e VFP9 nao alarga escopo herdado - #51).
    *    Chamada de FORA tem de ser RECUSADA.
    *==========================================================================
    STRTOFILE(lcCRLF + "--- ESCOPO (os tres devem RECUSAR chamada externa) ---" + lcCRLF, lcLog, 1)

    LOCAL ARRAY laProt[3]
    laProt[1] = "FormParaBO"
    laProt[2] = "BOParaForm"
    laProt[3] = "LimparCampos"
    FOR lnI = 1 TO ALEN(laProt)
        lcNome = laProt[lnI]
        TRY
            DO CASE
                CASE lnI = 1
                    loForm.FormParaBO()
                CASE lnI = 2
                    loForm.BOParaForm()
                OTHERWISE
                    loForm.LimparCampos()
            ENDCASE
            STRTOFILE(PADR(lcNome, 24) + ": ACEITOU de fora  <<< deveria ser PROTECTED" + lcCRLF, lcLog, 1)
            lnFalhas = lnFalhas + 1
        CATCH TO loErr
            STRTOFILE(PADR(lcNome, 24) + ": RECUSADO (PROTECTED ok) - " + loErr.Message + lcCRLF, lcLog, 1)
        ENDTRY
    ENDFOR

    *==========================================================================
    * 4) ESTADO INICIAL - o LimparCampos chamado pelo Init aplicou os padroes
    *    do legado (cmbOrdem.ListIndex = 1 e os dois CheckBox em 0)
    *==========================================================================
    STRTOFILE(lcCRLF + "--- ESTADO INICIAL (padroes do Init legado) ---" + lcCRLF, lcLog, 1)
    TRY
        loCnt = loForm.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
        STRTOFILE("cmbOrdem.ListIndex      : " + TRANSFORM(loCnt.cbo_4c_CmbOrdem.ListIndex) + ;
            IIF(loCnt.cbo_4c_CmbOrdem.ListIndex = 1, " OK", " <<< FALHA (esperado 1)") + lcCRLF, lcLog, 1)
        STRTOFILE("cmbOrdem.Value          : [" + TRANSFORM(loCnt.cbo_4c_CmbOrdem.Value) + "]" + ;
            IIF(ALLTRIM(TRANSFORM(loCnt.cbo_4c_CmbOrdem.Value)) == "Vencimento", " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("chkImprimir.Value       : " + TRANSFORM(loCnt.chk_4c_ChkImprimir.Value) + ;
            IIF(loCnt.chk_4c_ChkImprimir.Value = 0, " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("chkEmissor.Value        : " + TRANSFORM(loCnt.chk_4c_ChkEmissor.Value) + ;
            IIF(loCnt.chk_4c_ChkEmissor.Value = 0, " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        IF loCnt.cbo_4c_CmbOrdem.ListIndex != 1 OR loCnt.chk_4c_ChkImprimir.Value != 0 OR ;
           loCnt.chk_4c_ChkEmissor.Value != 0
            lnFalhas = lnFalhas + 1
        ENDIF
    CATCH TO loErr
        STRTOFILE("ESTADO INICIAL          : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    *==========================================================================
    * 5) CarregarLista() - tem de devolver .T. (repinta a pagina de filtros)
    *==========================================================================
    STRTOFILE(lcCRLF + "--- CarregarLista() ---" + lcCRLF, lcLog, 1)
    TRY
        lcRet = TRANSFORM(loForm.CarregarLista())
        STRTOFILE("CarregarLista()         : retornou " + lcRet + ;
            IIF(lcRet == ".T.", " (OK)", " <<< esperado .T.") + lcCRLF, lcLog, 1)
        IF lcRet != ".T."
            lnFalhas = lnFalhas + 1
        ENDIF
    CATCH TO loErr
        STRTOFILE("CarregarLista()         : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    *==========================================================================
    * 6) AjustarBotoesPorModo() - os 4 botoes do btnReport habilitados
    *==========================================================================
    STRTOFILE(lcCRLF + "--- AjustarBotoesPorModo() ---" + lcCRLF, lcLog, 1)
    TRY
        loForm.AjustarBotoesPorModo()
        FOR lnI = 1 TO 4
            STRTOFILE("Buttons(" + TRANSFORM(lnI) + ").Enabled     : " + ;
                TRANSFORM(loForm.cmg_4c_Botoes.Buttons(lnI).Enabled) + ;
                IIF(loForm.cmg_4c_Botoes.Buttons(lnI).Enabled, " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
            IF !loForm.cmg_4c_Botoes.Buttons(lnI).Enabled
                lnFalhas = lnFalhas + 1
            ENDIF
        ENDFOR
    CATCH TO loErr
        STRTOFILE("AjustarBotoesPorModo()  : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    *==========================================================================
    * 7) HabilitarCampos SEM argumento - o default do parametro AUSENTE eh .T.
    *    (PCOUNT). Era aqui que a tela inteira seria DESABILITADA em silencio
    *    se o default viesse so de VARTYPE.
    *==========================================================================
    STRTOFILE(lcCRLF + "--- HabilitarCampos() SEM argumento (default .T. via PCOUNT) ---" + lcCRLF, lcLog, 1)
    TRY
        loForm.HabilitarCampos()
        loCnt = loForm.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
        STRTOFILE("cmbOrdem.Enabled        : " + TRANSFORM(loCnt.cbo_4c_CmbOrdem.Enabled) + ;
            IIF(loCnt.cbo_4c_CmbOrdem.Enabled, " OK", " <<< FALHA (tela desabilitada)") + lcCRLF, lcLog, 1)
        STRTOFILE("chkImprimir.Enabled     : " + TRANSFORM(loCnt.chk_4c_ChkImprimir.Enabled) + ;
            IIF(loCnt.chk_4c_ChkImprimir.Enabled, " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("chkEmissor.Enabled      : " + TRANSFORM(loCnt.chk_4c_ChkEmissor.Enabled) + ;
            IIF(loCnt.chk_4c_ChkEmissor.Enabled, " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        IF !loCnt.cbo_4c_CmbOrdem.Enabled OR !loCnt.chk_4c_ChkImprimir.Enabled OR ;
           !loCnt.chk_4c_ChkEmissor.Enabled
            lnFalhas = lnFalhas + 1
        ENDIF
    CATCH TO loErr
        STRTOFILE("HabilitarCampos()       : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    *==========================================================================
    * 8) HabilitarCampos(.F.) - filtros e botoes de geracao desligados, mas o
    *    Buttons(4) (Encerrar/ESC) CONTINUA ligado: eh a unica saida do dialogo
    *==========================================================================
    STRTOFILE(lcCRLF + "--- HabilitarCampos(.F.) (Encerrar fica FORA) ---" + lcCRLF, lcLog, 1)
    TRY
        loForm.HabilitarCampos(.F.)
        loCnt = loForm.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
        STRTOFILE("cmbOrdem.Enabled        : " + TRANSFORM(loCnt.cbo_4c_CmbOrdem.Enabled) + ;
            IIF(!loCnt.cbo_4c_CmbOrdem.Enabled, " OK (desligado)", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("Buttons(1).Enabled      : " + TRANSFORM(loForm.cmg_4c_Botoes.Buttons(1).Enabled) + ;
            IIF(!loForm.cmg_4c_Botoes.Buttons(1).Enabled, " OK (desligado)", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("Buttons(4).Enabled      : " + TRANSFORM(loForm.cmg_4c_Botoes.Buttons(4).Enabled) + ;
            IIF(loForm.cmg_4c_Botoes.Buttons(4).Enabled, " OK (saida preservada)", " <<< FALHA") + lcCRLF, lcLog, 1)
        IF loCnt.cbo_4c_CmbOrdem.Enabled OR loForm.cmg_4c_Botoes.Buttons(1).Enabled OR ;
           !loForm.cmg_4c_Botoes.Buttons(4).Enabled
            lnFalhas = lnFalhas + 1
        ENDIF

        *-- devolve ao estado normal
        loForm.HabilitarCampos(.T.)
        STRTOFILE("apos HabilitarCampos(.T.): cmbOrdem.Enabled = " + ;
            TRANSFORM(loCnt.cbo_4c_CmbOrdem.Enabled) + ;
            IIF(loCnt.cbo_4c_CmbOrdem.Enabled, " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        IF !loCnt.cbo_4c_CmbOrdem.Enabled
            lnFalhas = lnFalhas + 1
        ENDIF
    CATCH TO loErr
        STRTOFILE("HabilitarCampos(.F.)    : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    *==========================================================================
    * 9) BtnCancelarClick - muda os tres filtros e confere que o Cancelar os
    *    devolve ao padrao do legado SEM fechar a tela
    *==========================================================================
    STRTOFILE(lcCRLF + "--- BtnCancelarClick() (reset dos filtros) ---" + lcCRLF, lcLog, 1)
    TRY
        loCnt = loForm.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
        loCnt.cbo_4c_CmbOrdem.ListIndex   = 2
        loCnt.chk_4c_ChkImprimir.Value    = 1
        loCnt.chk_4c_ChkEmissor.Value     = 1
        STRTOFILE("antes: ListIndex=" + TRANSFORM(loCnt.cbo_4c_CmbOrdem.ListIndex) + ;
            " Cmc7=" + TRANSFORM(loCnt.chk_4c_ChkImprimir.Value) + ;
            " Emissor=" + TRANSFORM(loCnt.chk_4c_ChkEmissor.Value) + lcCRLF, lcLog, 1)

        loForm.BtnCancelarClick()

        STRTOFILE("depois: ListIndex=" + TRANSFORM(loCnt.cbo_4c_CmbOrdem.ListIndex) + ;
            " Cmc7=" + TRANSFORM(loCnt.chk_4c_ChkImprimir.Value) + ;
            " Emissor=" + TRANSFORM(loCnt.chk_4c_ChkEmissor.Value) + ;
            IIF(loCnt.cbo_4c_CmbOrdem.ListIndex = 1 AND loCnt.chk_4c_ChkImprimir.Value = 0 ;
                AND loCnt.chk_4c_ChkEmissor.Value = 0, " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("form continua vivo      : " + TRANSFORM(VARTYPE(loForm) = "O") + lcCRLF, lcLog, 1)
        IF loCnt.cbo_4c_CmbOrdem.ListIndex != 1 OR loCnt.chk_4c_ChkImprimir.Value != 0 OR ;
           loCnt.chk_4c_ChkEmissor.Value != 0
            lnFalhas = lnFalhas + 1
        ENDIF
    CATCH TO loErr
        STRTOFILE("BtnCancelarClick()      : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    *==========================================================================
    * 10) FormParaBO (por dentro) - TRANSFERE os filtros para o BO.
    *     Polaridade da ORDEM transcrita do legado: so "Vencimento" vai para o
    *     indice de vencimento, TODO o resto cai no outro. Com ListIndex = 2 o
    *     BO tem de receber "Empresa/Vencimento".
    *==========================================================================
    STRTOFILE(lcCRLF + "--- FormParaBO() por dentro (tela -> BO) ---" + lcCRLF, lcLog, 1)
    TRY
        loCnt = loForm.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
        loCnt.cbo_4c_CmbOrdem.ListIndex = 2
        loCnt.chk_4c_ChkImprimir.Value  = 1
        loCnt.chk_4c_ChkEmissor.Value   = 0
        loForm.this_nNumLotes   = 0
        loForm.this_cCodigos    = "OPX"
        loForm.this_nNumLoteFPs = 7

        loForm.ProbeFormParaBO()

        loBO = loForm.this_oRelatorio
        STRTOFILE("BO.this_cOrdem          : [" + loBO.this_cOrdem + "]" + ;
            IIF(loBO.this_cOrdem == "Empresa/Vencimento", " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("BO.this_lImprimirCmc7   : " + TRANSFORM(loBO.this_lImprimirCmc7) + ;
            IIF(VARTYPE(loBO.this_lImprimirCmc7) = "L" AND loBO.this_lImprimirCmc7, " OK (LOGICO)", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("BO.this_lImprimirDestinoEmissor: " + TRANSFORM(loBO.this_lImprimirDestinoEmissor) + ;
            IIF(VARTYPE(loBO.this_lImprimirDestinoEmissor) = "L" AND !loBO.this_lImprimirDestinoEmissor, " OK (LOGICO)", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("BO.this_cCodigos        : [" + loBO.this_cCodigos + "]" + ;
            IIF(ALLTRIM(loBO.this_cCodigos) == "OPX", " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("BO.this_nNumLoteFPs     : " + TRANSFORM(loBO.this_nNumLoteFPs) + ;
            IIF(loBO.this_nNumLoteFPs = 7, " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("BO.this_cMensagemErro   : [" + loBO.this_cMensagemErro + "]" + ;
            IIF(EMPTY(loBO.this_cMensagemErro), " OK (zerada a cada acao)", " <<< FALHA") + lcCRLF, lcLog, 1)

        IF loBO.this_cOrdem != "Empresa/Vencimento" OR ;
           VARTYPE(loBO.this_lImprimirCmc7) != "L" OR !loBO.this_lImprimirCmc7 OR ;
           VARTYPE(loBO.this_lImprimirDestinoEmissor) != "L" OR loBO.this_lImprimirDestinoEmissor OR ;
           ALLTRIM(loBO.this_cCodigos) != "OPX" OR loBO.this_nNumLoteFPs != 7
            lnFalhas = lnFalhas + 1
        ENDIF
    CATCH TO loErr
        STRTOFILE("FormParaBO()            : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    *==========================================================================
    * 11) BOParaForm (por dentro) - a VOLTA. Zera a tela, poe outros valores no
    *     BO e confere que o combo acha o item pelo TEXTO e que os CheckBox
    *     voltam NUMERICOS.
    *==========================================================================
    STRTOFILE(lcCRLF + "--- BOParaForm() por dentro (BO -> tela) ---" + lcCRLF, lcLog, 1)
    TRY
        loCnt = loForm.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
        loCnt.cbo_4c_CmbOrdem.ListIndex = 1
        loCnt.chk_4c_ChkImprimir.Value  = 0
        loCnt.chk_4c_ChkEmissor.Value   = 0

        loBO = loForm.this_oRelatorio
        loBO.this_cOrdem                  = "Empresa/Vencimento"
        loBO.this_lImprimirCmc7           = .F.
        loBO.this_lImprimirDestinoEmissor = .T.
        loBO.this_nNumLotes               = 55

        loForm.ProbeBOParaForm()

        STRTOFILE("cmbOrdem.ListIndex      : " + TRANSFORM(loCnt.cbo_4c_CmbOrdem.ListIndex) + ;
            IIF(loCnt.cbo_4c_CmbOrdem.ListIndex = 2, " OK (achou pelo texto)", " <<< FALHA (esperado 2)") + lcCRLF, lcLog, 1)
        STRTOFILE("chkImprimir.Value       : " + TRANSFORM(loCnt.chk_4c_ChkImprimir.Value) + ;
            " tipo " + VARTYPE(loCnt.chk_4c_ChkImprimir.Value) + ;
            IIF(VARTYPE(loCnt.chk_4c_ChkImprimir.Value) = "N" AND loCnt.chk_4c_ChkImprimir.Value = 0, " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("chkEmissor.Value        : " + TRANSFORM(loCnt.chk_4c_ChkEmissor.Value) + ;
            " tipo " + VARTYPE(loCnt.chk_4c_ChkEmissor.Value) + ;
            IIF(VARTYPE(loCnt.chk_4c_ChkEmissor.Value) = "N" AND loCnt.chk_4c_ChkEmissor.Value = 1, " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        STRTOFILE("form.this_nNumLotes     : " + TRANSFORM(loForm.this_nNumLotes) + ;
            IIF(loForm.this_nNumLotes = 55, " OK (lote devolvido)", " <<< FALHA") + lcCRLF, lcLog, 1)

        IF loCnt.cbo_4c_CmbOrdem.ListIndex != 2 OR ;
           VARTYPE(loCnt.chk_4c_ChkImprimir.Value) != "N" OR loCnt.chk_4c_ChkImprimir.Value != 0 OR ;
           VARTYPE(loCnt.chk_4c_ChkEmissor.Value) != "N" OR loCnt.chk_4c_ChkEmissor.Value != 1 OR ;
           loForm.this_nNumLotes != 55
            lnFalhas = lnFalhas + 1
        ENDIF

        *-- Texto que NAO casa item nenhum cai no item 1 (default do Init legado)
        loBO.this_cOrdem = "ORDEM INEXISTENTE"
        loForm.ProbeBOParaForm()
        STRTOFILE("ordem desconhecida      : ListIndex = " + TRANSFORM(loCnt.cbo_4c_CmbOrdem.ListIndex) + ;
            IIF(loCnt.cbo_4c_CmbOrdem.ListIndex = 1, " OK (cai no item 1)", " <<< FALHA") + lcCRLF, lcLog, 1)
        IF loCnt.cbo_4c_CmbOrdem.ListIndex != 1
            lnFalhas = lnFalhas + 1
        ENDIF
    CATCH TO loErr
        STRTOFILE("BOParaForm()            : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    *==========================================================================
    * 12) BtnSalvarClick / BtnBuscarClick - os dois adaptadores DELEGAM para os
    *     handlers reais. Com this_nNumLotes = 0 o BO recusa ANTES do SQLEXEC
    *     (handle -1 nunca eh usado) e preenche a mensagem propria: eh essa
    *     mensagem que prova que a cadeia inteira rodou.
    *==========================================================================
    STRTOFILE(lcCRLF + "--- BtnBuscarClick / BtnSalvarClick (delegacao) ---" + lcCRLF, lcLog, 1)
    TRY
        loForm.this_nNumLotes = 0
        loForm.BtnBuscarClick()
        loBO = loForm.this_oRelatorio
        STRTOFILE("apos BtnBuscarClick  BO.msg: [" + loBO.this_cMensagemErro + "]" + ;
            IIF("lote" $ LOWER(loBO.this_cMensagemErro), " OK (chegou ao BO)", " <<< FALHA") + lcCRLF, lcLog, 1)
        IF !("lote" $ LOWER(loBO.this_cMensagemErro))
            lnFalhas = lnFalhas + 1
        ENDIF

        loForm.BtnSalvarClick()
        STRTOFILE("apos BtnSalvarClick  BO.msg: [" + loBO.this_cMensagemErro + "]" + ;
            IIF("lote" $ LOWER(loBO.this_cMensagemErro), " OK (chegou ao BO)", " <<< FALHA") + lcCRLF, lcLog, 1)
        IF !("lote" $ LOWER(loBO.this_cMensagemErro))
            lnFalhas = lnFalhas + 1
        ENDIF
    CATCH TO loErr
        STRTOFILE("DELEGACAO               : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    *==========================================================================
    * 13) AlternarPagina - form REPORT tem UMA pagina: indice fora da faixa
    *     volta para 1
    *==========================================================================
    STRTOFILE(lcCRLF + "--- AlternarPagina() ---" + lcCRLF, lcLog, 1)
    TRY
        loForm.AlternarPagina(2)
        STRTOFILE("AlternarPagina(2)       : ActivePage = " + ;
            TRANSFORM(loForm.pgf_4c_Paginas.ActivePage) + ;
            IIF(loForm.pgf_4c_Paginas.ActivePage = 1, " OK", " <<< FALHA") + lcCRLF, lcLog, 1)
        IF loForm.pgf_4c_Paginas.ActivePage != 1
            lnFalhas = lnFalhas + 1
        ENDIF
    CATCH TO loErr
        STRTOFILE("AlternarPagina()        : FALHA - " + loErr.Message + ;
            " | Linha " + TRANSFORM(loErr.LineNo) + " | " + loErr.Procedure + lcCRLF, lcLog, 1)
        lnFalhas = lnFalhas + 1
    ENDTRY

    loForm.Release()
    loForm = .NULL.
ENDIF

STRTOFILE(lcCRLF + "=== FALHAS: " + TRANSFORM(lnFalhas) + " ===" + lcCRLF, lcLog, 1)
STRTOFILE(IIF(lnFalhas = 0, "RESULTADO: SUCESSO", "RESULTADO: FALHA") + lcCRLF, lcLog, 1)

QUIT

*==============================================================================
* Subclasse de teste: expoe os metodos PROTECTED por DENTRO.
* Os wrappers so delegam - nao reimplementam nada -, para o que esta sendo
* provado ser o corpo REAL do metodo do form, nao uma copia do harness.
*==============================================================================
DEFINE CLASS ProbeFormSigReLcq AS FormSigReLcq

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
