*==============================================================================
* ProbeF6SigReLec869.prg - Exercita em RUNTIME a Fase 6 do FormSigReLec
* (task869): as celulas da grade e o lookup de operacao (fwBuscaSel sobre TmpOpp).
*
* O que se mede:
*   [3] ESCOPO dos metodos (PEMSTATUS atributo 2 = Protected). Os que a classe
*       TextBoxOperacaoLec_4c alcanca por THISFORM TEM de ser PUBLIC - PROTECTED
*       estouraria "Property is not found" so quando o usuario sai da celula, e
*       o PEMSTATUS que cerca a chamada nao protege (CLAUDE.md #3/#51).
*   [4] O controle DESENHADO de cada coluna: CurrentControl/Sparse/ReadOnly sao
*       as tres propriedades sem as quais o controle existe e NUNCA aparece
*       (CLAUDE.md #18).
*   [5] IDEMPOTENCIA: CarregarDados re-vincula a grade (RecordSource reseta
*       CurrentControl/Sparse/Width) e o InstalarCelulasGrade tem de repor tudo
*       sem estourar "Object is already defined".
*   [6..8] Os caminhos do Valid que NAO dependem de banco, inclusive a prova de
*       que o picker modal nao abre (Show() de form modal TRAVARIA este script -
*       se ele termina, o picker nao abriu).
*   [8d] O ramo EXCLUSIVO deste SCX: codigo de 12 posicoes iniciado por 2
*        digitos tem _Numes diferente de 0 e o legado RECUSA com
*        "Operacao Invalida!!!" em vez de abrir o browse (condicao _Numes = 0).
*   [9] Gravacao/limpeza da linha e deteccao de duplicata, com reposicao do RECNO.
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
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe_f6_869_dialogs.txt"
gnConnHandle           = 0

LOCAL loc_cLog, loc_cOut, loc_cCursor
loc_cLog = "C:\4c\automation\probe_f6_869.txt"
loc_cOut = "=== PROBE Fase 6 - FormSigReLec (task869) ===" + CHR(13) + CHR(10)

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
SET PROCEDURE TO (gcCaminhoClasses + "SigReLecBO.prg")        ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSigReLec.prg") ADDITIVE

loc_cOut = loc_cOut + "[1] Setup concluido" + CHR(13) + CHR(10)
STRTOFILE(loc_cOut, loc_cLog)

LOCAL loc_oForm, loc_oErro, loc_nI, loc_cNome, loc_cEsp, loc_oCol, loc_lRet

TRY
    loc_oForm = CREATEOBJECT("FormSigReLec")
CATCH TO loc_oErro
    loc_oForm = .NULL.
    loc_cOut = loc_cOut + "[2] FALHA no CREATEOBJECT: " + loc_oErro.Message + ;
        " | Linha " + TRANSFORM(loc_oErro.LineNo) + ;
        " | Proc " + loc_oErro.Procedure + CHR(13) + CHR(10)
ENDTRY
STRTOFILE(loc_cOut, loc_cLog)

IF VARTYPE(loc_oForm) = "O"
    loc_cCursor = loc_oForm.this_oBusinessObject.this_cCursorGrade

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
    FOR loc_nI = 1 TO 10
        loc_cNome = ICASE(loc_nI = 1, "ValidarCelulaGrade", ;
                          loc_nI = 2, "ValidarCelulaOperacao", ;
                          loc_nI = 3, "ValidarCelulaNumero", ;
                          loc_nI = 4, "AbrirLookupOperacao", ;
                          loc_nI = 5, "RepintarGrade", ;
                          loc_nI = 6, "CarregarListaOperacoes", ;
                          loc_nI = 7, "CarregarCursoresReferencia", ;
                          loc_nI = 8, "InstalarCelulasGrade", ;
                          loc_nI = 9, "AbrirLookupOperacaoExec", ;
                          "GarantirLinhaEmBranco")
        loc_cEsp  = IIF(loc_nI <= 7, "PUBLIC", "PROTECTED")

        loc_cOut = loc_cOut + "[3] " + PADR(loc_cNome, 28) + ;
            " existe=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_cNome, 5)) + ;
            " protected=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_cNome, 2)) + ;
            " esperado=" + loc_cEsp + CHR(13) + CHR(10)
    ENDFOR
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [3b] ESCOPO dos metodos do BO que o Form chama de fora (CLAUDE.md #51)
    FOR loc_nI = 1 TO 8
        loc_cNome = ICASE(loc_nI = 1, "CarregarParametros", ;
                          loc_nI = 2, "CarregarOperacao", ;
                          loc_nI = 3, "OperacaoValidaParaEtiqueta", ;
                          loc_nI = 4, "CarregarListaBuscaOperacao", ;
                          loc_nI = 5, "CarregarNecessidade", ;
                          loc_nI = 6, "OperacaoJaDigitada", ;
                          loc_nI = 7, "GravarOperacaoNaGrade", ;
                          "LimparOperacaoDaGrade")
        loc_cOut = loc_cOut + "[3b] BO." + PADR(loc_cNome, 28) + ;
            " existe=" + TRANSFORM(PEMSTATUS(loc_oForm.this_oBusinessObject, loc_cNome, 5)) + ;
            " protected=" + TRANSFORM(PEMSTATUS(loc_oForm.this_oBusinessObject, loc_cNome, 2)) + ;
            " esperado=PUBLIC" + CHR(13) + CHR(10)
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
            " Format=[" + IIF(PEMSTATUS(loc_oCol, "txt_4c_Celula", 5), ;
                              ALLTRIM(loc_oCol.txt_4c_Celula.Format), "") + "]" + ;
            " MaxLength=" + IIF(PEMSTATUS(loc_oCol, "txt_4c_Celula", 5), ;
                                TRANSFORM(loc_oCol.txt_4c_Celula.MaxLength), "?") + ;
            " CurrentControl=[" + ALLTRIM(loc_oCol.CurrentControl) + "]" + ;
            " Sparse=" + TRANSFORM(loc_oCol.Sparse) + ;
            " ReadOnly=" + TRANSFORM(loc_oCol.ReadOnly) + ;
            " ControlSource=[" + ALLTRIM(loc_oCol.ControlSource) + "]" + ;
            " Width=" + TRANSFORM(loc_oCol.Width) + CHR(13) + CHR(10)
    ENDFOR
    loc_cOut = loc_cOut + "[4] esperado: classe TextBoxOperacaoLec_4c, campos " + ;
        "Dopps/Numps, tipoValue C/N, Format ! na Col1, MaxLength 20 na Col1, " + ;
        "CurrentControl txt_4c_Celula, Sparse .F., ReadOnly .F., Width 142/65" + ;
        CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [5] IDEMPOTENCIA: CarregarDados re-vincula (RecordSource reseta
    *--     CurrentControl/Sparse/Width) e reinstala. Rodar duas vezes prova que
    *--     o AddObject nao duplica ("Object is already defined" mataria aqui).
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

    *-- [6] Celula de OPERACAO vazia: Else do legado (KeyBoard Ctrl+Tab) -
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

    *-- [8] Celula de OPERACAO preenchida SEM banco e SEM numero embutido: o
    *--     Seek falha, _Numes = 0, o browse eh chamado,
    *--     CarregarListaBuscaOperacao nao consulta (gnConnHandle=0) e NADA eh
    *--     exibido -> retorno .F. (fica na celula) com o valor DIGITADO
    *--     preservado. Se o picker modal tivesse aberto, este script TRAVARIA
    *--     aqui: chegar ao [9] eh a prova de que nao abriu.
    loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula.Value = "XX-NAO-EXISTE"
    loc_lRet = loc_oForm.ValidarCelulaGrade(loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula)
    loc_cOut = loc_cOut + "[8] Column1 sem banco (_Numes=0) -> retorno=" + TRANSFORM(loc_lRet) + ;
        " valor=[" + ALLTRIM(loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula.Value) + "]" + ;
        " flagLookup=" + TRANSFORM(loc_oForm.this_lEmLookup) + ;
        " (esperado: .F., valor PRESERVADO, flag .F.)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [8b] Guarda de reentrancia: com a flag JA ligada o funil devolve .F.
    *--      sem abrir nada, e o wrapper NAO pode limpar flag que nao foi dele.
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

    *-- [8d] RAMO EXCLUSIVO DESTE SCX: 12 posicoes iniciadas por 2 digitos ->
    *--      _Numes <> 0 -> o legado RECUSA (Operacao Invalida) e NAO abre
    *--      browse. Mede tambem a interpretacao do valor (chave de 2 digitos +
    *--      numero de 10 posicoes).
    loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula.Value = "120000000007"
    loc_lRet = loc_oForm.ValidarCelulaGrade(loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula)
    loc_cOut = loc_cOut + "[8d] Column1 codigo 12 pos -> retorno=" + TRANSFORM(loc_lRet) + ;
        " chave=[" + ALLTRIM(loc_oForm.this_oBusinessObject.this_cChaveBusca) + "]" + ;
        " numero=" + TRANSFORM(loc_oForm.this_oBusinessObject.this_nNumeroDigitado) + ;
        " porNumero=" + TRANSFORM(loc_oForm.this_oBusinessObject.this_lBuscaPorNumero) + ;
        " valor=[" + ALLTRIM(loc_oForm.grd_4c_Dados.Column1.txt_4c_Celula.Value) + "]" + ;
        " (esperado: .F., chave 12, numero 7, porNumero .T., valor PRESERVADO)" + ;
        CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [9] Gravacao/duplicata/limpeza da linha, com reposicao do RECNO (os tres
    *--     metodos que os dois Valid usam).
    IF USED(loc_cCursor)
        SELECT (loc_cCursor)
        GO TOP
        REPLACE Dopps WITH PADR("PROBE-OPER", 20), Numps WITH 7 IN (loc_cCursor)

        loc_cOut = loc_cOut + "[9] cursor: linhas=" + TRANSFORM(RECCOUNT(loc_cCursor)) + ;
            " recno=" + TRANSFORM(RECNO(loc_cCursor)) + CHR(13) + CHR(10)

        *-- Duplicata IGNORANDO a propria linha: tem de devolver .F. (so ha uma)
        loc_lRet = loc_oForm.this_oBusinessObject.OperacaoJaDigitada("PROBE-OPER", 7, RECNO(loc_cCursor))
        loc_cOut = loc_cOut + "[9] duplicata ignorando a propria linha=" + ;
            TRANSFORM(loc_lRet) + " recno_apos=" + TRANSFORM(RECNO(loc_cCursor)) + ;
            " (esperado: .F. e recno REPOSTO em 1)" + CHR(13) + CHR(10)

        *-- Mesma consulta fingindo outra linha corrente: tem de ACHAR
        loc_lRet = loc_oForm.this_oBusinessObject.OperacaoJaDigitada("PROBE-OPER", 7, 99)
        loc_cOut = loc_cOut + "[9] duplicata com outro recno=" + TRANSFORM(loc_lRet) + ;
            " msg=[" + ALLTRIM(loc_oForm.this_oBusinessObject.this_cMensagemErro) + "]" + ;
            " (esperado: .T. + Operacao Ja Digitada)" + CHR(13) + CHR(10)

        *-- Gravacao com PADR ate 20 (chave posicional EmpDNps, CLAUDE.md #42)
        loc_oForm.this_oBusinessObject.GravarOperacaoNaGrade("PROBE-OPER", 7, 1)
        loc_cOut = loc_cOut + "[9] gravou: Dopps=[" + ALLTRIM(EVALUATE(loc_cCursor + ".Dopps")) + ;
            "] Numps=" + TRANSFORM(EVALUATE(loc_cCursor + ".Numps")) + ;
            " len_Dopps=" + TRANSFORM(LEN(EVALUATE(loc_cCursor + ".Dopps"))) + ;
            " (esperado: PROBE-OPER / 7 / 20)" + CHR(13) + CHR(10)

        loc_oForm.this_oBusinessObject.LimparOperacaoDaGrade(1)
        loc_cOut = loc_cOut + "[9] apos limpar: Dopps=[" + ;
            ALLTRIM(EVALUATE(loc_cCursor + ".Dopps")) + "] Numps=" + ;
            TRANSFORM(EVALUATE(loc_cCursor + ".Numps")) + ;
            " (esperado: vazio / 0)" + CHR(13) + CHR(10)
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
