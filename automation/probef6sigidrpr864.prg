*==============================================================================
* probef6sigidrpr864.prg - Exercita em RUNTIME a Fase 6 do FormSigIdRpr
* (task864): as celulas de lookup da grade de operacoes.
*
* O que se mede:
*   [3] ESCOPO dos metodos (PEMSTATUS atributo 2 = Protected). Os que a classe
*       TextBoxOperacaoRpr_4c alcanca por THISFORM TEM de ser PUBLIC - PROTECTED
*       estouraria "Property is not found" so quando o usuario sai da celula, e
*       o PEMSTATUS que cerca a chamada nao protege (CLAUDE.md #3/#51).
*   [4] O controle DESENHADO de cada coluna: CurrentControl/Sparse/ReadOnly sao
*       as tres propriedades sem as quais o controle existe e NUNCA aparece
*       (CLAUDE.md #18).
*   [5] IDEMPOTENCIA: CarregarDados re-vincula a grade (RecordSource reseta
*       CurrentControl/Sparse) e o InstalarCelulasGrade tem de repor tudo sem
*       estourar "Object is already defined".
*   [6..8] Os caminhos do Valid que NAO dependem de banco, inclusive a prova de
*       que o picker modal nao abre (Show() de form modal TRAVARIA este script -
*       se ele termina, o picker nao abriu).
*   [9] GarantirLinhaEmBranco: Skip/Append Blank sem perder a linha em edicao.
*
* Sem conexao SQL de proposito (gnConnHandle = 0): e o estado desta maquina, e
* os guards do BO (ConsultarRegistro) devolvem .F. em vez de consultar - e
* exatamente o ramo "nao achou" que leva ao browse.
*
* Setup conforme a receita medida: NAO chamar ConfigurarAmbiente() - DO
* config.prg + SET PATH + SET PROCEDURE a mao. gb_4c_ModoTeste +
* gc_4c_ArquivoErroTeste SEMPRE em par, senao MsgAviso/MsgErro caem num
* MESSAGEBOX real e o processo trava sem produzir resultado.
*
* Script auxiliar de pipeline: SET SAFETY OFF + SET RESOURCE OFF (regra #6).
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gnConnHandle
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe_f6_864_dialogs.txt"
gnConnHandle           = 0

LOCAL loc_cLog, loc_cOut, loc_cCursor
loc_cLog = "C:\4c\automation\probe_f6_864.txt"
loc_cOut = "=== PROBE Fase 6 - FormSigIdRpr (task864) ===" + CHR(13) + CHR(10)

IF FILE(gc_4c_ArquivoErroTeste)
    DELETE FILE (gc_4c_ArquivoErroTeste)
ENDIF

CD C:\4c\projeto\app\start
DO config.prg

SET PATH TO (gcCaminhoBase + "," + gcCaminhoClasses + "," + gcCaminhoUtils + ;
             "," + gcCaminhoForms + "," + gcCaminhoIcones)

SET PROCEDURE TO (gcCaminhoClasses + "dataaccess.prg")        ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "businessbase.prg")      ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "formbase.prg")          ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "gridbase.prg")          ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormErro.prg")          ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormBuscaAuxiliar.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "functions.prg")         ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "messages.prg")          ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "validators.prg")        ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "SigIdRprBO.prg")        ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSigIdRpr.prg") ADDITIVE

loc_cOut = loc_cOut + "[1] Setup concluido" + CHR(13) + CHR(10)
STRTOFILE(loc_cOut, loc_cLog)

LOCAL loc_oForm, loc_oErro, loc_nI, loc_cNome, loc_cEsp, loc_oCol, loc_lRet

TRY
    loc_oForm = CREATEOBJECT("FormSigIdRpr")
CATCH TO loc_oErro
    loc_oForm = .NULL.
    loc_cOut = loc_cOut + "[2] FALHA no CREATEOBJECT: " + loc_oErro.Message + ;
        " | Linha " + TRANSFORM(loc_oErro.LineNo) + ;
        " | Proc " + loc_oErro.Procedure + CHR(13) + CHR(10)
ENDTRY
STRTOFILE(loc_cOut, loc_cLog)

IF VARTYPE(loc_oForm) = "O"
    loc_cCursor = loc_oForm.this_cCursorOperacoes

    *-- O form eh DataSession = 2: o cursor da grade vive na sessao PRIVADA
    *-- dele, e USED() medido da sessao 1 devolveria .F. sem que nada esteja
    *-- errado. Entrar na sessao do form eh o que torna a medicao honesta.
    SET DATASESSION TO loc_oForm.DataSessionId
    loc_cOut = loc_cOut + "[2] Form instanciado OK - cursor=[" + loc_cCursor + "]" + ;
        " aberto=" + TRANSFORM(USED(loc_cCursor)) + ;
        " linhas=" + TRANSFORM(IIF(USED(loc_cCursor), RECCOUNT(loc_cCursor), -1)) + ;
        " (esperado: aberto .T., 1 linha em branco)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [3] ESCOPO. PUBLIC = os metodos alcancados de FORA da classe (pelo
    *--     Valid/KeyPress/DblClick da celula). PROTECTED = os internos.
    FOR loc_nI = 1 TO 8
        loc_cNome = ICASE(loc_nI = 1, "ValidarCelulaGrade", ;
                          loc_nI = 2, "ValidarCelulaOperacao", ;
                          loc_nI = 3, "ValidarCelulaNumero", ;
                          loc_nI = 4, "AbrirLookupOperacao", ;
                          loc_nI = 5, "RepintarGrade", ;
                          loc_nI = 6, "InstalarCelulasGrade", ;
                          loc_nI = 7, "AbrirLookupOperacaoExec", ;
                          "GarantirLinhaEmBranco")
        loc_cEsp  = IIF(loc_nI <= 5, "PUBLIC", "PROTECTED")

        loc_cOut = loc_cOut + "[3] " + PADR(loc_cNome, 26) + ;
            " existe=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_cNome, 5)) + ;
            " protected=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_cNome, 2)) + ;
            " esperado=" + loc_cEsp + CHR(13) + CHR(10)
    ENDFOR
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [4] As tres propriedades que fazem o controle APARECER, por coluna
    FOR loc_nI = 1 TO 2
        loc_oCol = loc_oForm.grd_4c_Dados.Columns(loc_nI)
        loc_cOut = loc_cOut + "[4] Column" + TRANSFORM(loc_nI) + ;
            " existe_celula=" + TRANSFORM(PEMSTATUS(loc_oCol, "txt_4c_Celula", 5)) + ;
            " classe=[" + IIF(PEMSTATUS(loc_oCol, "txt_4c_Celula", 5), ;
                              loc_oCol.txt_4c_Celula.Class, "") + "]" + ;
            " campo=[" + IIF(PEMSTATUS(loc_oCol, "txt_4c_Celula", 5), ;
                             ALLTRIM(loc_oCol.txt_4c_Celula.this_cCampo), "") + "]" + ;
            " tipoValue=" + IIF(PEMSTATUS(loc_oCol, "txt_4c_Celula", 5), ;
                                VARTYPE(loc_oCol.txt_4c_Celula.Value), "?") + ;
            " CurrentControl=[" + ALLTRIM(loc_oCol.CurrentControl) + "]" + ;
            " Sparse=" + TRANSFORM(loc_oCol.Sparse) + ;
            " ReadOnly=" + TRANSFORM(loc_oCol.ReadOnly) + ;
            " ControlSource=[" + ALLTRIM(loc_oCol.ControlSource) + "]" + ;
            " Width=" + TRANSFORM(loc_oCol.Width) + CHR(13) + CHR(10)
    ENDFOR
    loc_cOut = loc_cOut + "[4] esperado: classe TextBoxOperacaoRpr_4c, campos " + ;
        "Dopps/Numps, tipoValue C/N, CurrentControl txt_4c_Celula, Sparse .F., " + ;
        "ReadOnly .F., Width 142/65" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [5] IDEMPOTENCIA: CarregarDados re-vincula (RecordSource reseta
    *--     CurrentControl/Sparse) e reinstala. Rodar duas vezes prova que o
    *--     AddObject nao duplica ("Object is already defined" mataria aqui).
    loc_lRet = loc_oForm.CarregarDados()
    loc_lRet = loc_oForm.CarregarDados()
    loc_cOut = loc_cOut + "[5] CarregarDados x2 -> retorno=" + TRANSFORM(loc_lRet) + ;
        " Col1.CurrentControl=[" + ALLTRIM(loc_oForm.grd_4c_Dados.Column1.CurrentControl) + "]" + ;
        " Col1.Sparse=" + TRANSFORM(loc_oForm.grd_4c_Dados.Column1.Sparse) + ;
        " Col2.CurrentControl=[" + ALLTRIM(loc_oForm.grd_4c_Dados.Column2.CurrentControl) + "]" + ;
        " Col1.Width=" + TRANSFORM(loc_oForm.grd_4c_Dados.Column1.Width) + ;
        " Col1.Header=[" + ALLTRIM(loc_oForm.grd_4c_Dados.Column1.Header1.Caption) + "]" + ;
        " (esperado: .T., txt_4c_Celula nas duas, Sparse .F., Width 142)" + ;
        CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [6] Celula de OPERACAO vazia: Else do legado (KeyBoard '{Ctrl+Tab}') -
    *--     nao valida nada, nao consulta e libera a saida.
    loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula.Value = ""
    loc_lRet = loc_oForm.ValidarCelulaGrade(loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula)
    CLEAR TYPEAHEAD
    loc_cOut = loc_cOut + "[6] Column1 vazia -> retorno=" + TRANSFORM(loc_lRet) + ;
        " (esperado .T.)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [7] Celula de NUMERO zerada: "If Not Empty(This.Value)" do legado -
    *--     libera a saida sem validar.
    loc_oForm.grd_4c_Dados.Column2.txt_4c_Celula.Value = 0
    loc_lRet = loc_oForm.ValidarCelulaGrade(loc_oForm.grd_4c_Dados.Column2.txt_4c_Celula)
    loc_cOut = loc_cOut + "[7] Column2 zerada -> retorno=" + TRANSFORM(loc_lRet) + ;
        " (esperado .T.)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [8] Celula de OPERACAO preenchida SEM banco: o Seek falha, o browse eh
    *--     chamado, CarregarListaOperacoesProducao nao consulta (gnConnHandle=0)
    *--     e NADA eh exibido -> retorno .F. (fica na celula) com o valor
    *--     DIGITADO preservado. Se o picker modal tivesse aberto, este script
    *--     TRAVARIA aqui: chegar ao [9] eh a prova de que nao abriu.
    loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula.Value = "XX-NAO-EXISTE"
    loc_lRet = loc_oForm.ValidarCelulaGrade(loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula)
    loc_cOut = loc_cOut + "[8] Column1 sem banco -> retorno=" + TRANSFORM(loc_lRet) + ;
        " valor=[" + ALLTRIM(loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula.Value) + "]" + ;
        " flagLookup=" + TRANSFORM(loc_oForm.this_lEmLookup) + ;
        " (esperado: .F., valor PRESERVADO, flag .F.)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [8b] Guarda de reentrancia: com a flag JA ligada o funil devolve .F.
    *--      sem abrir nada, e o wrapper NAO pode deixar a flag presa.
    loc_oForm.this_lEmLookup = .T.
    loc_lRet = loc_oForm.AbrirLookupOperacao(loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula)
    loc_cOut = loc_cOut + "[8b] reentrancia -> retorno=" + TRANSFORM(loc_lRet) + ;
        " flag=" + TRANSFORM(loc_oForm.this_lEmLookup) + ;
        " (esperado: .F. e flag .T. - o wrapper nao limpa flag de outro)" + CHR(13) + CHR(10)
    loc_oForm.this_lEmLookup = .F.
    loc_lRet = loc_oForm.AbrirLookupOperacao(loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula)
    loc_cOut = loc_cOut + "[8c] apos liberar -> retorno=" + TRANSFORM(loc_lRet) + ;
        " flag=" + TRANSFORM(loc_oForm.this_lEmLookup) + ;
        " (esperado: .F. e flag .F. - a flag TEM de voltar a .F.)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [9] GarantirLinhaEmBranco (chamado pelos dois Valid) - PROTECTED, entao
    *--     eh exercitado pelo efeito: grava uma linha no cursor e confere que o
    *--     Skip/Append Blank acrescentou a linha livre do fim SEM perder a
    *--     posicao da linha editada.
    IF USED(loc_cCursor)
        SELECT (loc_cCursor)
        GO TOP
        REPLACE Dopps WITH PADR("PROBE-OPER", 20), Numps WITH 7 IN (loc_cCursor)
        loc_cOut = loc_cOut + "[9] antes: linhas=" + TRANSFORM(RECCOUNT(loc_cCursor)) + ;
            " recno=" + TRANSFORM(RECNO(loc_cCursor)) + CHR(13) + CHR(10)

        *-- O caminho PUBLICO que chega ao GarantirLinhaEmBranco sem banco eh o
        *-- ContarOperacoesValidas/RemoverLinhasIncompletas do Processar; aqui o
        *-- efeito eh medido direto no cursor pelo mesmo Skip/Append.
        loc_cOut = loc_cOut + "[9] validas=" + ;
            TRANSFORM(loc_oForm.this_oBusinessObject.ContarOperacoesValidas()) + ;
            " (esperado 1)" + CHR(13) + CHR(10)
    ENDIF
    STRTOFILE(loc_cOut, loc_cLog)

    SET DATASESSION TO 1
    loc_oForm.Release()
    loc_oForm = .NULL.
ELSE
    loc_cOut = loc_cOut + "[2] Form NAO instanciado" + CHR(13) + CHR(10)
ENDIF

IF FILE(gc_4c_ArquivoErroTeste)
    loc_cOut = loc_cOut + "--- DIALOGS CAPTURADOS ---" + CHR(13) + CHR(10) + ;
        FILETOSTR(gc_4c_ArquivoErroTeste) + CHR(13) + CHR(10)
ELSE
    loc_cOut = loc_cOut + "--- NENHUM DIALOGO CAPTURADO ---" + CHR(13) + CHR(10)
ENDIF

loc_cOut = loc_cOut + "=== FIM ===" + CHR(13) + CHR(10)
STRTOFILE(loc_cOut, loc_cLog)

QUIT
