*-- Probe da Fase 8 do FormSigAtCla: exercita os caminhos NOVOS sem banco.
*-- gb_4c_ModoTeste + gc_4c_ArquivoErroTeste suprimem os modais (messages.prg),
*-- senao MsgAviso penduraria o VFP headless.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
PUBLIC gcL, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gnConnHandle
gcL = "C:\4c\automation\probe_fase8_sigatcla.txt"
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe_fase8_avisos.txt"
ERASE (gc_4c_ArquivoErroTeste)
gb_4c_ModoTeste = .T.
STRTOFILE("INICIO" + CHR(13)+CHR(10), gcL)
*-- SET ALTERNATE captura o "? ERRO_TESTE:" de messages.prg EM ORDEM.
*-- O arquivo de erro em si nao serve para varias mensagens:
*-- EscreverErroParaArquivo faz FOPEN(arq, 1) = READ-ONLY quando o arquivo
*-- JA existe, e o FPUTS seguinte nao grava (so a 1a mensagem entra).
SET ALTERNATE TO "C:\4c\automation\probe_fase8_console.txt"
SET ALTERNATE ON

DO ("C:\4c\projeto\app\start\config.prg")
ConfigurarAmbiente()
gnConnHandle = -1
GarantirClasse("FormSigAtCla")

LOCAL loF, loPg, loBO, loE
loF = .NULL.
TRY
    loF = CREATEOBJECT("FormSigAtCla")
CATCH TO loE
    L8("EXCEPTION no CREATEOBJECT: " + loE.Message + " linha " + TRANSFORM(loE.LineNo))
ENDTRY

L8("form VARTYPE=" + VARTYPE(loF))

IF VARTYPE(loF) = "O"
    loBO = loF.this_oBusinessObject
    loPg = loF.pgf_4c_Paginas.Page2

    *-- 1) Escopo dos metodos novos (regra #3/#51: o que eh chamado de FORA
    *--    nao pode ser PROTECTED). Atributo 2 = Protected.
    L8("--- escopo (esperado .F. = PUBLIC) ---")
    L8("form.AjustarBotoesPorModo PROTECTED=" + TRANSFORM(PEMSTATUS(loF, "AjustarBotoesPorModo", 2)))
    L8("form.ValidarCodigoLostFocus PROTECTED=" + TRANSFORM(PEMSTATUS(loF, "ValidarCodigoLostFocus", 2)))
    L8("form.CarregarLista PROTECTED=" + TRANSFORM(PEMSTATUS(loF, "CarregarLista", 2)))
    L8("form.AlternarPagina PROTECTED=" + TRANSFORM(PEMSTATUS(loF, "AlternarPagina", 2)))
    L8("form.BtnIncluirClick PROTECTED=" + TRANSFORM(PEMSTATUS(loF, "BtnIncluirClick", 2)))
    L8("form.BtnCancelarClick PROTECTED=" + TRANSFORM(PEMSTATUS(loF, "BtnCancelarClick", 2)))
    L8("bo.ContarPorCodigo PROTECTED=" + TRANSFORM(PEMSTATUS(loBO, "ContarPorCodigo", 2)))
    L8("bo.ContarOutrosAutomaticos PROTECTED=" + TRANSFORM(PEMSTATUS(loBO, "ContarOutrosAutomaticos", 2)))
    L8("form.PosicionarFocoInicial existe=" + TRANSFORM(PEMSTATUS(loF, "PosicionarFocoInicial", 5)))
    L8("form.ReporPonteiroSubClasses existe=" + TRANSFORM(PEMSTATUS(loF, "ReporPonteiroSubClasses", 5)))

    *-- 2) Sem conexao a lista nasce vazia -> AjustarBotoesPorModo (chamado
    *--    por CarregarLista no Init) tem de ter DESABILITADO os 3 botoes
    *--    que dependem de selecao, e deixado Incluir/Buscar vivos.
    L8("--- botoes apos Init (lista vazia) ---")
    WITH loF.pgf_4c_Paginas.Page1.cnt_4c_Botoes
        L8("Incluir="    + TRANSFORM(.cmd_4c_Incluir.Enabled) + ;
           " Visualizar=" + TRANSFORM(.cmd_4c_Visualizar.Enabled) + ;
           " Alterar="    + TRANSFORM(.cmd_4c_Alterar.Enabled) + ;
           " Excluir="    + TRANSFORM(.cmd_4c_Excluir.Enabled) + ;
           " Buscar="     + TRANSFORM(.cmd_4c_Buscar.Enabled))
    ENDWITH

    *-- 3) INCLUIR
    loF.BtnIncluirClick()
    L8("--- apos BtnIncluirClick ---")
    L8("modo=" + loF.this_cModoAtual + " ActivePage=" + TRANSFORM(loF.pgf_4c_Paginas.ActivePage))
    L8("opt_4c_Automatico.Value=" + TRANSFORM(loPg.opt_4c_Automatico.Value) + " (legado: 2 no INSERIR)")
    L8("cursor SubClasses USED=" + TRANSFORM(USED("cursor_4c_SubClasses")) + ;
       " RECCOUNT=" + TRANSFORM(IIF(USED("cursor_4c_SubClasses"), RECCOUNT("cursor_4c_SubClasses"), -1)))

    *-- 4) Validacao 1: codigo vazio
    loPg.txt_4c__codigo.Value = ""
    loF.BtnSalvarClick()
    L8("--- validacao codigo vazio: ver arquivo de avisos ---")

    *-- 5) Validacao 4: codigo preenchido mas SEM sub-classificacao
    loPg.txt_4c__codigo.Value = "ZZTESTE"
    loF.BtnSalvarClick()
    L8("--- validacao sem sub-classificacao: ver arquivo de avisos ---")

    *-- 6) Validacao 5: DUAS sub-classificacoes com autos1 = 1
    INSERT INTO cursor_4c_SubClasses (codigos, csubclas, autos1) VALUES ("ZZTESTE", "SUB-A", 1)
    INSERT INTO cursor_4c_SubClasses (codigos, csubclas, autos1) VALUES ("ZZTESTE", "SUB-B", 1)
    GO TOP IN cursor_4c_SubClasses
    L8("RECNO antes do BtnSalvarClick=" + TRANSFORM(RECNO("cursor_4c_SubClasses")))
    loF.BtnSalvarClick()
    L8("RECNO depois (reposto?)=" + TRANSFORM(RECNO("cursor_4c_SubClasses")))

    *-- 7) Com UMA so marcada, a validacao 5 passa e o fluxo chega no Salvar
    SELECT cursor_4c_SubClasses
    GO BOTTOM
    REPLACE autos1 WITH 0
    GO TOP
    L8("--- uma so autos1=1: deve passar da validacao 5 ---")
    loF.BtnSalvarClick()

    *-- 8) CANCELAR -> volta para a lista e REABILITA (regra #40)
    loF.BtnCancelarClick()
    L8("--- apos BtnCancelarClick ---")
    L8("modo=" + loF.this_cModoAtual + " ActivePage=" + TRANSFORM(loF.pgf_4c_Paginas.ActivePage))
    WITH loF.pgf_4c_Paginas.Page1.cnt_4c_Botoes
        L8("Incluir=" + TRANSFORM(.cmd_4c_Incluir.Enabled) + " Buscar=" + TRANSFORM(.cmd_4c_Buscar.Enabled))
    ENDWITH

    *-- 9) ValidarCodigoLostFocus nao pode estourar nem em modo LISTA
    loF.ValidarCodigoLostFocus()
    L8("ValidarCodigoLostFocus em modo LISTA: OK (sem excecao)")

    loF.Release()
    L8("Release OK")
ENDIF

SET ALTERNATE OFF
SET ALTERNATE TO
L8("FIM")
QUIT

PROCEDURE L8(pc)
    STRTOFILE(pc + CHR(13)+CHR(10), gcL, 1)
ENDPROC
