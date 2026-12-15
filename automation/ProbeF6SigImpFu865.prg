*==============================================================================
* ProbeF6SigImpFu865.prg - Fase 6 de FormSIGIMPFU (task865)
*
* Prova o que a Fase 6 entrega: as celulas de lookup instaladas nas DUAS
* colunas da grade (CurrentControl/Sparse/ReadOnly), o escopo PUBLIC dos
* metodos chamados de fora (Valid da celula + BINDEVENT), a ligacao de
* KeyPress/DblClick, a IDEMPOTENCIA do instalador (chamar CarregarLista duas
* vezes NAO pode apagar a linha digitada) e o funil de validacao.
*
* Grade editavel exige probe com LINHA PREENCHIDA: com o cursor so com a linha
* em branco do Init o defeito ".Value reatribuido na 2a passada apaga o dado"
* eh INVISIVEL (licao da task864/FormSigIdRpr).
*
* NAO chama ConfigurarAmbiente(): nesta maquina ela BLOQUEIA (nunca retorna).
* gnConnHandle = -1 de proposito: todo caminho de SQL tem de degradar sem
* abrir dialogo nenhum - se um modal subir, o script trava e NAO termina.
*
* Execucao unattended: SET SAFETY OFF + SET RESOURCE OFF obrigatorios.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gb_4c_ValidandoUI, gc_4c_ArquivoErroTeste
PUBLIC gl_4c_CargaSobDemanda, gnConnHandle, gcCkp865

gcCkp865 = "C:\4c\automation\_f6ckp865.txt"
gc_4c_ArquivoErroTeste = "C:\4c\automation\_f6sigimpfu865_erros.txt"
STRTOFILE("", gc_4c_ArquivoErroTeste)
STRTOFILE("CKP inicio" + CHR(13) + CHR(10), gcCkp865)

LOCAL lcOut, loForm, loErro, lcCur, lcPath, loCel1, loCel2, lnBind, lcSaida
LOCAL lnLinhas, lcIclis, lcRclis, lcIdConta
LOCAL ARRAY laBind1[1], laBind2[1]
lcOut = ""

ON ERROR STRTOFILE("ON ERROR: " + MESSAGE() + " LN=" + TRANSFORM(LINENO()) + ;
    " PROG=" + PROGRAM() + CHR(13) + CHR(10), gcCkp865, 1)

CD C:\4c\projeto\app\start
DO config.prg
STRTOFILE("CKP config.prg ok" + CHR(13) + CHR(10), gcCkp865, 1)

gb_4c_ModoTeste       = .T.
gb_4c_ValidandoUI     = .T.
gl_4c_CargaSobDemanda = .F.
gnConnHandle          = -1

lcPath = gcCaminhoBase + "," + gcCaminhoClasses + "," + gcCaminhoUtils + "," + ;
         gcCaminhoForms + "," + gcCaminhoIcones + "," + gcCaminhoReports
SET PATH TO (lcPath)

SET PROCEDURE TO (gcCaminhoClasses + "dataaccess.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "businessbase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "formbase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "gridbase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormBuscaAuxiliar.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormErro.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "textboxgridlookup.PRG") ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils + "functions.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils + "messages.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils + "validators.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "SIGIMPFUBO.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSIGIMPFU.prg") ADDITIVE
STRTOFILE("CKP set procedure ok" + CHR(13) + CHR(10), gcCkp865, 1)

TRY
    loForm = CREATEOBJECT("FormSIGIMPFU")
    lcOut = lcOut + "[1] VARTYPE(form)=" + VARTYPE(loForm) + CHR(13) + CHR(10)
CATCH TO loErro
    lcOut = lcOut + "[1] CREATEOBJECT ERRO=" + loErro.Message + " LN=" + ;
        TRANSFORM(loErro.LineNo) + " PROC=" + loErro.Procedure + CHR(13) + CHR(10)
ENDTRY
STRTOFILE("CKP createobject ok" + CHR(13) + CHR(10), gcCkp865, 1)

IF VARTYPE(loForm) = "O"
    lcCur = loForm.this_oBusinessObject.this_cCursorContas

    *-- [2] escopo: .F. = PUBLIC (o que estes metodos TEM de ser - sao
    *--     chamados de fora, pelo Valid da celula e por BINDEVENT)
    lcOut = lcOut + "[2] PROTECTED? (.F. esperado em todos):" + ;
        " ValidarCelulaContaExec=" + TRANSFORM(PEMSTATUS(loForm,"ValidarCelulaContaExec",2)) + ;
        " CelulaCodigoKeyPress=" + TRANSFORM(PEMSTATUS(loForm,"CelulaCodigoKeyPress",2)) + ;
        " CelulaNomeKeyPress=" + TRANSFORM(PEMSTATUS(loForm,"CelulaNomeKeyPress",2)) + ;
        " CelulaCodigoDblClick=" + TRANSFORM(PEMSTATUS(loForm,"CelulaCodigoDblClick",2)) + ;
        " CelulaNomeDblClick=" + TRANSFORM(PEMSTATUS(loForm,"CelulaNomeDblClick",2)) + ;
        " AbrirLookupConta=" + TRANSFORM(PEMSTATUS(loForm,"AbrirLookupConta",2)) + ;
        " InstalarCelulasGrade=" + TRANSFORM(PEMSTATUS(loForm,"InstalarCelulasGrade",2)) + ;
        CHR(13) + CHR(10)

    *-- [3] celulas instaladas e DESENHADAS pelas colunas
    lcOut = lcOut + "[3] Col1: existe=" + ;
        TRANSFORM(PEMSTATUS(loForm.grd_4c_Dados.Column1,"txt_4c_CelConta",5)) + ;
        " CurrentControl=[" + loForm.grd_4c_Dados.Column1.CurrentControl + "]" + ;
        " Sparse=" + TRANSFORM(loForm.grd_4c_Dados.Column1.Sparse) + ;
        " ColReadOnly=" + TRANSFORM(loForm.grd_4c_Dados.Column1.ReadOnly) + ;
        " GridReadOnly=" + TRANSFORM(loForm.grd_4c_Dados.ReadOnly) + CHR(13) + CHR(10)
    lcOut = lcOut + "[3] Col2: existe=" + ;
        TRANSFORM(PEMSTATUS(loForm.grd_4c_Dados.Column2,"txt_4c_CelConta",5)) + ;
        " CurrentControl=[" + loForm.grd_4c_Dados.Column2.CurrentControl + "]" + ;
        " Sparse=" + TRANSFORM(loForm.grd_4c_Dados.Column2.Sparse) + ;
        " ColReadOnly=" + TRANSFORM(loForm.grd_4c_Dados.Column2.ReadOnly) + CHR(13) + CHR(10)

    IF PEMSTATUS(loForm.grd_4c_Dados.Column1,"txt_4c_CelConta",5)
        loCel1 = loForm.grd_4c_Dados.Column1.txt_4c_CelConta
        loCel2 = loForm.grd_4c_Dados.Column2.txt_4c_CelConta
        lcOut = lcOut + "[4] celula1: classe=" + loCel1.Class + ;
            " papel=[" + loCel1.this_cPapel + "]" + ;
            " MaxLength=" + TRANSFORM(loCel1.MaxLength) + ;
            " Visible=" + TRANSFORM(loCel1.Visible) + CHR(13) + CHR(10)
        lcOut = lcOut + "[4] celula2: classe=" + loCel2.Class + ;
            " papel=[" + loCel2.this_cPapel + "]" + ;
            " MaxLength=" + TRANSFORM(loCel2.MaxLength) + ;
            " Visible=" + TRANSFORM(loCel2.Visible) + CHR(13) + CHR(10)

        *-- [5] BINDEVENT de KeyPress/DblClick ligados na celula.
        *-- AEVENTS com TRES argumentos estoura "Too many arguments" neste
        *-- VFP9; a forma que funciona eh AEVENTS(ArrayName, oObjeto), e o
        *-- array tem de estar DECLARADO antes (medido em
        *-- MedirAeventsBind865.prg). O detalhamento por metodo esta em
        *-- ProbeF6Bind865.prg.
        lnBind = AEVENTS(laBind1, loCel1)
        lcOut = lcOut + "[5] Col1 ligacoes=" + TRANSFORM(lnBind)
        lnBind = AEVENTS(laBind2, loCel2)
        lcOut = lcOut + " | Col2 ligacoes=" + TRANSFORM(lnBind) + CHR(13) + CHR(10)
    ENDIF
    STRTOFILE("CKP 5 ok" + CHR(13) + CHR(10), gcCkp865, 1)

    *-- [6] IDEMPOTENCIA: grava uma linha VALIDA e manda recarregar duas
    *--     vezes. O instalador NAO pode reatribuir .Value (com ControlSource
    *--     ligado isso escreveria no cursor e apagaria a linha).
    TRY
        loForm.this_oBusinessObject.GravarLinhaConta("0000000011", "FUNCIONARIO TESTE")
        SELECT (lcCur)
        lcOut = lcOut + "[6pre] iclis=[" + ALLTRIM(iclis) + "] rclis=[" + ;
            ALLTRIM(rclis) + "] idconta=[" + ALLTRIM(idconta) + "] linhas=" + ;
            TRANSFORM(RECCOUNT(lcCur)) + CHR(13) + CHR(10)

        loForm.CarregarLista()
        loForm.CarregarLista()

        SELECT (lcCur)
        LOCATE FOR !DELETED() AND !EMPTY(iclis)
        lcIclis   = IIF(EOF(lcCur), "<SUMIU>", ALLTRIM(iclis))
        lcRclis   = IIF(EOF(lcCur), "<SUMIU>", ALLTRIM(rclis))
        lcIdConta = IIF(EOF(lcCur), "<SUMIU>", ALLTRIM(idconta))
        lcOut = lcOut + "[6pos] iclis=[" + lcIclis + "] rclis=[" + lcRclis + ;
            "] idconta=[" + lcIdConta + "] contadas=" + ;
            TRANSFORM(loForm.this_oBusinessObject.ContarContas()) + CHR(13) + CHR(10)
        lcOut = lcOut + "[6pos] Col1.CurrentControl=[" + ;
            loForm.grd_4c_Dados.Column1.CurrentControl + "] Sparse=" + ;
            TRANSFORM(loForm.grd_4c_Dados.Column1.Sparse) + ;
            " Col1.Width=" + TRANSFORM(loForm.grd_4c_Dados.Column1.Width) + ;
            " Header=[" + loForm.grd_4c_Dados.Column1.Header1.Caption + "]" + CHR(13) + CHR(10)
    CATCH TO loErro
        lcOut = lcOut + "[6] ERRO=" + loErro.Message + " LN=" + ;
            TRANSFORM(loErro.LineNo) + " PROC=" + loErro.Procedure + CHR(13) + CHR(10)
    ENDTRY
    STRTOFILE("CKP 6 ok" + CHR(13) + CHR(10), gcCkp865, 1)

    *-- [7] funil de validacao - ramo VAZIO do legado (zera o par)
    TRY
        SELECT (lcCur)
        GO TOP
        LOCATE FOR !DELETED() AND !EMPTY(iclis)
        loCel1 = loForm.grd_4c_Dados.Column1.txt_4c_CelConta
        loCel1.Value = ""
        lcOut = lcOut + "[7] Valid(vazio) retorno=" + ;
            TRANSFORM(loForm.ValidarCelulaContaExec(loCel1)) + CHR(13) + CHR(10)
        SELECT (lcCur)
        lcOut = lcOut + "[7] apos vazio: iclis=[" + ALLTRIM(iclis) + "] rclis=[" + ;
            ALLTRIM(rclis) + "] idconta=[" + ALLTRIM(idconta) + "]" + CHR(13) + CHR(10)
    CATCH TO loErro
        lcOut = lcOut + "[7] ERRO=" + loErro.Message + " LN=" + ;
            TRANSFORM(loErro.LineNo) + " PROC=" + loErro.Procedure + CHR(13) + CHR(10)
    ENDTRY
    STRTOFILE("CKP 7 ok" + CHR(13) + CHR(10), gcCkp865, 1)

    *-- [8] funil de validacao - valor PREENCHIDO sem conexao: nao pode
    *--     estourar nem abrir dialogo (se abrir, o script nao termina)
    TRY
        loCel1.Value = "0000000011"
        lcOut = lcOut + "[8] Valid(codigo) retorno=" + ;
            TRANSFORM(loForm.ValidarCelulaContaExec(loCel1)) + CHR(13) + CHR(10)
        loCel2 = loForm.grd_4c_Dados.Column2.txt_4c_CelConta
        loCel2.Value = "FUNCIONARIO TESTE"
        lcOut = lcOut + "[8] Valid(nome) retorno=" + ;
            TRANSFORM(loForm.ValidarCelulaContaExec(loCel2)) + CHR(13) + CHR(10)
        lcOut = lcOut + "[8] flag reentrancia (.F. esperado)=" + ;
            TRANSFORM(loForm.this_lEmLookupConta) + CHR(13) + CHR(10)
    CATCH TO loErro
        lcOut = lcOut + "[8] ERRO=" + loErro.Message + " LN=" + ;
            TRANSFORM(loErro.LineNo) + " PROC=" + loErro.Procedure + CHR(13) + CHR(10)
    ENDTRY
    STRTOFILE("CKP 8 ok" + CHR(13) + CHR(10), gcCkp865, 1)

    *-- [9] F4 e duplo clique pelos handlers de BINDEVENT (sem conexao nao
    *--     abrem picker nenhum) + guard de tecla: tecla comum eh IGNORADA
    TRY
        loForm.CelulaCodigoKeyPress(115, 0)
        loForm.CelulaNomeKeyPress(116, 0)
        loForm.CelulaCodigoKeyPress(65, 0)
        loForm.CelulaNomeKeyPress(13, 0)
        loForm.CelulaCodigoDblClick()
        loForm.CelulaNomeDblClick()
        lcOut = lcOut + "[9] KeyPress/DblClick sem excecao; flag=" + ;
            TRANSFORM(loForm.this_lEmLookupConta) + CHR(13) + CHR(10)
    CATCH TO loErro
        lcOut = lcOut + "[9] ERRO=" + loErro.Message + " LN=" + ;
            TRANSFORM(loErro.LineNo) + " PROC=" + loErro.Procedure + CHR(13) + CHR(10)
    ENDTRY
    STRTOFILE("CKP 9 ok" + CHR(13) + CHR(10), gcCkp865, 1)

    *-- [10] guarda de reentrancia: com a flag LIGADA o funil nao entra
    TRY
        loForm.this_lEmLookupConta = .T.
        lcOut = lcOut + "[10] AbrirLookupConta com flag ligada=" + ;
            TRANSFORM(loForm.AbrirLookupConta(loCel1)) + CHR(13) + CHR(10)
        loForm.this_lEmLookupConta = .F.
    CATCH TO loErro
        lcOut = lcOut + "[10] ERRO=" + loErro.Message + CHR(13) + CHR(10)
    ENDTRY

    loForm.Release()
    loForm = .NULL.
ENDIF

lcOut = lcOut + "[FIM] erros do harness: [" + ;
    FILETOSTR(gc_4c_ArquivoErroTeste) + "]" + CHR(13) + CHR(10)

STRTOFILE(lcOut, "C:\4c\automation\_f6sigimpfu865_out.txt")
QUIT
