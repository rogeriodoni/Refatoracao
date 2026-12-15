*==============================================================================
* ProbeF7SigIdRpr864.prg - Fase 7 de FormSigIdRpr (task864)
* Compila e INSTANCIA o form e exercita os eventos dos DOIS botoes que o legado
* tem (Processar / Encerrar), o funil AbrirDialogoConferencia, o reset
* FinalizarProcessamento e o contrato com o dialogo filho FormSIGPRCPR.
*
* NAO chama ConfigurarAmbiente(): nesta maquina ela BLOQUEIA (nunca retorna) e
* o probe morria por timeout antes do CREATEOBJECT. As dependencias sao
* carregadas na mao, e gl_4c_CargaSobDemanda = .F. transforma GarantirClasse
* em no-op (ver o cabecalho de utils\garantirclasse.prg).
*
* Execucao unattended: SET SAFETY OFF + SET RESOURCE OFF obrigatorios.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gb_4c_ValidandoUI, gc_4c_ArquivoErroTeste
PUBLIC gl_4c_CargaSobDemanda, gnConnHandle, gcCkp864

gcCkp864 = "C:\4c\automation\_f7ckp.txt"
gc_4c_ArquivoErroTeste = "C:\4c\automation\_f7sigidrpr864_erros.txt"
STRTOFILE("", gc_4c_ArquivoErroTeste)
STRTOFILE("CKP inicio" + CHR(13) + CHR(10), gcCkp864)

LOCAL lcOut, loForm, loErro, lcPrg, lcFxp, lcCur, loDlg, llAbriu, lcPath
lcOut = ""

*-- Sem ON ERROR, erro FORA de TRY abre o dialogo "Program Error" e PENDURA o
*-- VFP (o probe morre por timeout sem uma linha de diagnostico). Com ele, o
*-- erro vai para o arquivo de checkpoint e a execucao segue.
ON ERROR STRTOFILE("ON ERROR: " + MESSAGE() + " LN=" + TRANSFORM(LINENO()) + ;
    " PROG=" + PROGRAM() + CHR(13) + CHR(10), gcCkp864, 1)

CD C:\4c\projeto\app\start
DO config.prg
STRTOFILE("CKP config.prg ok" + CHR(13) + CHR(10), gcCkp864, 1)

gb_4c_ModoTeste       = .T.
gb_4c_ValidandoUI     = .T.
gl_4c_CargaSobDemanda = .F.
gnConnHandle          = -1

lcPath = gcCaminhoBase + "," + gcCaminhoClasses + "," + gcCaminhoUtils + "," + ;
         gcCaminhoForms + "," + gcCaminhoIcones + "," + gcCaminhoReports
SET PATH TO (lcPath)

*-- COMPILE ANTES do SET PROCEDURE: COMPILE regrava o .FXP e invalida o
*-- procedure file ja carregado ("Class definition ... is not found").
lcPrg = "C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.prg"
lcFxp = "C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.fxp"
IF FILE(lcFxp)
    DELETE FILE (lcFxp)
ENDIF
COMPILE (lcPrg)
lcOut = lcOut + "FXP=" + TRANSFORM(FILE(lcFxp)) + CHR(13) + CHR(10)
IF FILE("C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.err")
    lcOut = lcOut + "ERR: " + FILETOSTR("C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.err") + CHR(13) + CHR(10)
ELSE
    lcOut = lcOut + "ERR: (nenhum)" + CHR(13) + CHR(10)
ENDIF
STRTOFILE("CKP compile ok" + CHR(13) + CHR(10), gcCkp864, 1)

SET PROCEDURE TO (gcCaminhoClasses + "dataaccess.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "businessbase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "formbase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "gridbase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormBuscaAuxiliar.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormErro.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils + "functions.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils + "messages.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils + "validators.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "SigIdRprBO.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "SIGPRCPRBO.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSIGPRCPR.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSigIdRpr.prg") ADDITIVE
STRTOFILE("CKP set procedure ok" + CHR(13) + CHR(10), gcCkp864, 1)

TRY
    loForm = CREATEOBJECT("FormSigIdRpr")
    lcOut = lcOut + "VARTYPE(form)=" + VARTYPE(loForm) + CHR(13) + CHR(10)
CATCH TO loErro
    lcOut = lcOut + "CREATEOBJECT ERRO=" + loErro.Message + " LN=" + TRANSFORM(loErro.LineNo) + ;
        " PROC=" + loErro.Procedure + CHR(13) + CHR(10)
ENDTRY
STRTOFILE("CKP createobject ok" + CHR(13) + CHR(10), gcCkp864, 1)

IF VARTYPE(loForm) = "O"
    *-- O form tem DataSession = 2: os cursores dele (inclusive o da grade) NAO
    *-- existem na sessao 1, e RECCOUNT sobre alias fechado estoura e PENDURA o
    *-- VFP no dialogo de Program Error. Entrar na sessao do form eh o que
    *-- reproduz a condicao real (o dialogo filho tambem roda nela).
    SET DATASESSION TO loForm.DataSessionId

    lcCur = loForm.this_cCursorOperacoes
    lcOut = lcOut + "[1] DataSessionId=" + TRANSFORM(loForm.DataSessionId) + ;
        " cursor=" + lcCur + " USED=" + TRANSFORM(USED(lcCur)) + ;
        " linhas=" + TRANSFORM(RECCOUNT(lcCur)) + CHR(13) + CHR(10)

    lcOut = lcOut + "[2] escopo (.F.=PUBLIC esperado nos quatro):" + ;
        " BtnProcessarClick=" + TRANSFORM(PEMSTATUS(loForm,"BtnProcessarClick",2)) + ;
        " BtnSairClick=" + TRANSFORM(PEMSTATUS(loForm,"BtnSairClick",2)) + ;
        " AbrirDialogoConferencia=" + TRANSFORM(PEMSTATUS(loForm,"AbrirDialogoConferencia",2)) + ;
        " FinalizarProcessamento=" + TRANSFORM(PEMSTATUS(loForm,"FinalizarProcessamento",2)) + CHR(13) + CHR(10)
    lcOut = lcOut + "[2] existem=" + ;
        TRANSFORM(PEMSTATUS(loForm,"AbrirDialogoConferencia",5)) + "/" + ;
        TRANSFORM(PEMSTATUS(loForm,"FinalizarProcessamento",5)) + CHR(13) + CHR(10)

    STRTOFILE("CKP 2 ok" + CHR(13) + CHR(10), gcCkp864, 1)

    *-- [3] passo a passo, para localizar bloqueio
    TRY
        loForm.SincronizarDataConferencia()
        STRTOFILE("CKP 3a Sincronizar ok" + CHR(13) + CHR(10), gcCkp864, 1)
        loForm.this_oBusinessObject.RemoverLinhasIncompletas()
        STRTOFILE("CKP 3b RemoverLinhas ok" + CHR(13) + CHR(10), gcCkp864, 1)
        loForm.CarregarDados()
        STRTOFILE("CKP 3c CarregarDados ok" + CHR(13) + CHR(10), gcCkp864, 1)
        lcOut = lcOut + "[3pre] validas=" + ;
            TRANSFORM(loForm.this_oBusinessObject.ContarOperacoesValidas()) + CHR(13) + CHR(10)
        STRTOFILE("CKP 3d Contar ok" + CHR(13) + CHR(10), gcCkp864, 1)
        MsgAviso("probe: teste de supressao de dialogo", "Probe")
        STRTOFILE("CKP 3e MsgAviso ok" + CHR(13) + CHR(10), gcCkp864, 1)
        loForm.this_oBusinessObject.LimparCursorOperacoes()
        STRTOFILE("CKP 3f LimparCursor ok" + CHR(13) + CHR(10), gcCkp864, 1)
    CATCH TO loErro
        lcOut = lcOut + "[3pre] ERRO=" + loErro.Message + " LN=" + TRANSFORM(loErro.LineNo) + ;
            " PROC=" + loErro.Procedure + CHR(13) + CHR(10)
    ENDTRY

    *-- [3] Processar com a grade so com a linha em branco do Load
    TRY
        loForm.BtnProcessarClick()
        lcOut = lcOut + "[3] Processar(vazio) sem excecao" + CHR(13) + CHR(10)
    CATCH TO loErro
        lcOut = lcOut + "[3] Processar(vazio) ERRO=" + loErro.Message + " LN=" + TRANSFORM(loErro.LineNo) + ;
            " PROC=" + loErro.Procedure + CHR(13) + CHR(10)
    ENDTRY
    lcOut = lcOut + "[3] estado: Enabled=" + TRANSFORM(loForm.Enabled) + ;
        " Processando=" + TRANSFORM(loForm.this_lProcessando) + ;
        " linhas=" + TRANSFORM(RECCOUNT(lcCur)) + " (esperado .T./.F./1)" + CHR(13) + CHR(10)
    STRTOFILE("CKP 3 ok" + CHR(13) + CHR(10), gcCkp864, 1)

    *-- [4] Processar com UMA linha preenchida (sem banco -> ValidarDados recusa)
    SELECT (lcCur)
    GO TOP
    REPLACE Dopps WITH "OP-TESTE", Numps WITH 7
    lcOut = lcOut + "[4pre] recno=" + TRANSFORM(RECNO()) + " deleted=" + TRANSFORM(DELETED()) + ;
        " Dopps=[" + Dopps + "] Numps=" + TRANSFORM(Numps) + ;
        " validas=" + TRANSFORM(loForm.this_oBusinessObject.ContarOperacoesValidas()) + ;
        " (esperado validas=1)" + CHR(13) + CHR(10)
    *-- [4b] cada passo do Click, para saber onde a linha valida se perde
    loForm.this_oBusinessObject.RemoverLinhasIncompletas()
    lcOut = lcOut + "[4b] apos RemoverLinhasIncompletas: validas=" + ;
        TRANSFORM(loForm.this_oBusinessObject.ContarOperacoesValidas()) + ;
        " reccount=" + TRANSFORM(RECCOUNT(lcCur)) + CHR(13) + CHR(10)
    loForm.CarregarDados()
    lcOut = lcOut + "[4b] apos CarregarDados: validas=" + ;
        TRANSFORM(loForm.this_oBusinessObject.ContarOperacoesValidas()) + CHR(13) + CHR(10)
    lcOut = lcOut + "[4b] ValidarDados=" + ;
        TRANSFORM(loForm.this_oBusinessObject.ValidarDados()) + " msg=[" + ;
        TRANSFORM(loForm.this_oBusinessObject.this_cMensagemErro) + "]" + CHR(13) + CHR(10)

    TRY
        loForm.BtnProcessarClick()
        lcOut = lcOut + "[4] Processar(1 linha) sem excecao" + CHR(13) + CHR(10)
    CATCH TO loErro
        lcOut = lcOut + "[4] Processar(1 linha) ERRO=" + loErro.Message + " LN=" + TRANSFORM(loErro.LineNo) + ;
            " PROC=" + loErro.Procedure + CHR(13) + CHR(10)
    ENDTRY
    lcOut = lcOut + "[4] estado: Enabled=" + TRANSFORM(loForm.Enabled) + ;
        " Processando=" + TRANSFORM(loForm.this_lProcessando) + CHR(13) + CHR(10)
    STRTOFILE("CKP 4 ok" + CHR(13) + CHR(10), gcCkp864, 1)

    *-- [5] guarda de reentrancia do Processar
    loForm.this_lProcessando = .T.
    TRY
        loForm.BtnProcessarClick()
        lcOut = lcOut + "[5] reentrancia Processar: sem excecao, Enabled=" + ;
            TRANSFORM(loForm.Enabled) + CHR(13) + CHR(10)
    CATCH TO loErro
        lcOut = lcOut + "[5] reentrancia Processar ERRO=" + loErro.Message + CHR(13) + CHR(10)
    ENDTRY

    *-- [6] guarda nova do Encerrar: com processamento em curso NAO pode liberar
    TRY
        loForm.BtnSairClick()
        lcOut = lcOut + "[6] Encerrar com Processando=.T. -> form vivo=" + ;
            TRANSFORM(VARTYPE(loForm) = "O") + " cursor ainda aberto=" + ;
            TRANSFORM(USED(lcCur)) + " (esperado .T./.T.)" + CHR(13) + CHR(10)
    CATCH TO loErro
        lcOut = lcOut + "[6] Encerrar(guarda) ERRO=" + loErro.Message + CHR(13) + CHR(10)
    ENDTRY

    *-- [7] FinalizarProcessamento: idempotente e repoe o estado
    loForm.Enabled = .F.
    TRY
        loForm.FinalizarProcessamento()
        loForm.FinalizarProcessamento()
        lcOut = lcOut + "[7] FinalizarProcessamento x2 -> Enabled=" + TRANSFORM(loForm.Enabled) + ;
            " Processando=" + TRANSFORM(loForm.this_lProcessando) + ;
            " BOemAndamento=" + TRANSFORM(loForm.this_oBusinessObject.this_lConferenciaEmAndamento) + ;
            " (esperado .T./.F./.F.)" + CHR(13) + CHR(10)
    CATCH TO loErro
        lcOut = lcOut + "[7] FinalizarProcessamento ERRO=" + loErro.Message + CHR(13) + CHR(10)
    ENDTRY
    STRTOFILE("CKP 7 ok" + CHR(13) + CHR(10), gcCkp864, 1)

    *-- [8] funil sem cursor: tem de recusar SEM abrir dialogo nenhum
    IF USED(lcCur)
        USE IN (lcCur)
    ENDIF
    TRY
        llAbriu = loForm.AbrirDialogoConferencia()
        lcOut = lcOut + "[8] AbrirDialogoConferencia sem cursor -> " + TRANSFORM(llAbriu) + ;
            " Enabled=" + TRANSFORM(loForm.Enabled) + " (esperado .F./.T.)" + CHR(13) + CHR(10)
    CATCH TO loErro
        lcOut = lcOut + "[8] AbrirDialogoConferencia sem cursor ERRO=" + loErro.Message + ;
            " LN=" + TRANSFORM(loErro.LineNo) + " PROC=" + loErro.Procedure + CHR(13) + CHR(10)
    ENDTRY

    *-- [9] contrato: filho criado na MESMA data session do pai enxerga a grade?
    loForm.this_oBusinessObject.CriarCursorOperacoes()
    lcOut = lcOut + "[9] cursor recriado USED=" + TRANSFORM(USED(lcCur)) + CHR(13) + CHR(10)
    SET DATASESSION TO loForm.DataSessionId
    TRY
        loDlg = CREATEOBJECT("FormSIGPRCPR", loForm)
        lcOut = lcOut + "[9] filho VARTYPE=" + VARTYPE(loDlg) + CHR(13) + CHR(10)
        IF VARTYPE(loDlg) = "O"
            lcOut = lcOut + "[9] filho.DataSessionId=" + TRANSFORM(loDlg.DataSessionId) + ;
                " pai=" + TRANSFORM(loForm.DataSessionId) + CHR(13) + CHR(10)
            lcOut = lcOut + "[9] filhoBO.cursor=[" + ;
                TRANSFORM(loDlg.this_oBusinessObject.this_cCursorOperacoes) + "]" + CHR(13) + CHR(10)
            lcOut = lcOut + "[9] filho enxerga o cursor do pai=" + ;
                TRANSFORM(USED(loDlg.this_oBusinessObject.this_cCursorOperacoes)) + CHR(13) + CHR(10)

            *-- [9b] a MESMA atribuicao guardada que AbrirDialogoConferencia faz
            *--      (o funil nao pode ser exercitado inteiro aqui: ele termina
            *--      em Show() modal, que pendura um probe headless)
            loDlg.this_oBusinessObject.this_cCursorOperacoes = "sentinela_4c_Contrato"
            IF PEMSTATUS(loDlg, "this_oBusinessObject", 5)
                IF VARTYPE(loDlg.this_oBusinessObject) = "O"
                    IF PEMSTATUS(loDlg.this_oBusinessObject, "this_cCursorOperacoes", 5)
                        loDlg.this_oBusinessObject.this_cCursorOperacoes = lcCur
                    ENDIF
                ENDIF
            ENDIF
            lcOut = lcOut + "[9b] contrato aplicado -> filhoBO.cursor=[" + ;
                TRANSFORM(loDlg.this_oBusinessObject.this_cCursorOperacoes) + ;
                "] (esperado [" + lcCur + "])" + CHR(13) + CHR(10)

            loDlg.Release()
            loDlg = .NULL.
        ENDIF
    CATCH TO loErro
        lcOut = lcOut + "[9] filho ERRO=" + loErro.Message + " LN=" + TRANSFORM(loErro.LineNo) + ;
            " PROC=" + loErro.Procedure + CHR(13) + CHR(10)
    ENDTRY
    STRTOFILE("CKP 9 ok" + CHR(13) + CHR(10), gcCkp864, 1)

    *-- [10] Encerrar de verdade (sem processamento) -> Release + Destroy
    TRY
        loForm.BtnSairClick()
        lcOut = lcOut + "[10] BtnSairClick sem excecao ; cursor fechado=" + ;
            TRANSFORM(!USED(lcCur)) + CHR(13) + CHR(10)
    CATCH TO loErro
        lcOut = lcOut + "[10] BtnSairClick ERRO=" + loErro.Message + " LN=" + TRANSFORM(loErro.LineNo) + ;
            " PROC=" + loErro.Procedure + CHR(13) + CHR(10)
    ENDTRY
    loForm = .NULL.
ENDIF

lcOut = lcOut + "--- DIALOGOS CAPTURADOS (modo teste) ---" + CHR(13) + CHR(10)
IF FILE(gc_4c_ArquivoErroTeste)
    lcOut = lcOut + FILETOSTR(gc_4c_ArquivoErroTeste) + CHR(13) + CHR(10)
ENDIF
lcOut = lcOut + "=== FIM ===" + CHR(13) + CHR(10)

STRTOFILE(lcOut, "C:\4c\automation\_f7sigidrpr864_probe.txt")
QUIT
