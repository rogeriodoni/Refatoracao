*==============================================================================
* Probe839F7.prg - Instancia o FormSIGCFMQF (Fase 7, task839) e exercita os
* eventos principais: guards sem registro selecionado, modo INCLUIR, modo
* BUSCAR (busca por exemplo do msv_procurar), reabilitacao dos botoes no
* funil AlternarPagina (regra #40) e o LocalizarNaLista (LocateCursor).
* Script auxiliar de pipeline: SET SAFETY OFF + SET RESOURCE OFF (regra #6).
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gnConnHandle, gb_4c_ModoTeste, gb_4c_ValidandoUI
PUBLIC gc_4c_CaminhoIcones, gc_4c_CaminhoFramework, gc_4c_ArquivoErroTeste
PUBLIC gc_4c_UsuarioLogado

gnConnHandle           = -1
gb_4c_ModoTeste        = .T.
gb_4c_ValidandoUI      = .F.
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_CaminhoFramework = "C:\4c\Framework\"
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe_839_f7_dialogs.txt"
gc_4c_UsuarioLogado    = "TESTE"

ERASE C:\4c\automation\probe_839_f7_dialogs.txt

SET PROCEDURE TO C:\4c\projeto\app\utils\functions.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\utils\messages.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\utils\validators.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\dataaccess.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\businessbase.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\formbase.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\gridbase.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\FormErro.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\SIGCFMQFBO.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\forms\cadastros\FormSIGCFMQF.prg ADDITIVE

LOCAL loF, loErr, lnI, llR, loPg1, loPg2
LOCAL ARRAY laEv[1, 5]

#DEFINE CPO "C:\4c\automation\probe_839_f7_out.txt"
#DEFINE NL  CHR(13) + CHR(10)

STRTOFILE("=== 1. ABERTURA ===" + NL, CPO)
TRY
    loF = CREATEOBJECT("FormSIGCFMQF")
CATCH TO loErr
    loF = .NULL.
    STRTOFILE("  EXCECAO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
        " PROC=" + loErr.Procedure + NL, CPO, 1)
ENDTRY

IF VARTYPE(loF) != "O"
    STRTOFILE("  FORM NAO ABRIU - abortando" + NL, CPO, 1)
    QUIT
ENDIF

loPg1 = loF.pgf_4c_Paginas.Page1
loPg2 = loF.pgf_4c_Paginas.Page2

STRTOFILE("  VARTYPE(loF)        = " + VARTYPE(loF) + " (esperado O)" + NL + ;
    "  modo inicial        = [" + loF.this_cModoAtual + "] (esperado LISTA)" + NL + ;
    "  ActivePage          = " + TRANSFORM(loF.pgf_4c_Paginas.ActivePage) + " (esperado 1)" + NL + ;
    "  cursor_4c_Dados     = " + TRANSFORM(USED("cursor_4c_Dados")) + " (esperado .T.)" + NL, CPO, 1)

*-- Escopo: handler chamado de fora (BINDEVENT/harness) NAO pode ser PROTECTED
STRTOFILE("  PROTECTED? (todos esperados .F.)" + NL + ;
    "    BtnIncluirClick      = " + TRANSFORM(PEMSTATUS(loF, "BtnIncluirClick", 2)) + NL + ;
    "    BtnVisualizarClick   = " + TRANSFORM(PEMSTATUS(loF, "BtnVisualizarClick", 2)) + NL + ;
    "    BtnAlterarClick      = " + TRANSFORM(PEMSTATUS(loF, "BtnAlterarClick", 2)) + NL + ;
    "    BtnExcluirClick      = " + TRANSFORM(PEMSTATUS(loF, "BtnExcluirClick", 2)) + NL + ;
    "    BtnBuscarClick       = " + TRANSFORM(PEMSTATUS(loF, "BtnBuscarClick", 2)) + NL + ;
    "    BtnEncerrarClick     = " + TRANSFORM(PEMSTATUS(loF, "BtnEncerrarClick", 2)) + NL + ;
    "    AjustarBotoesPorModo = " + TRANSFORM(PEMSTATUS(loF, "AjustarBotoesPorModo", 2)) + NL + ;
    "    LocalizarNaLista     = " + TRANSFORM(PEMSTATUS(loF, "LocalizarNaLista", 2)) + NL, CPO, 1)

*------------------------------------------------------------------------------
STRTOFILE(NL + "=== 2. BINDEVENT dos 6 botoes + grade ===" + NL, CPO, 1)
lnI = AEVENTS(laEv, loPg1.cnt_4c_Botoes.cmd_4c_Incluir)
STRTOFILE("  Incluir    binds=" + TRANSFORM(lnI) + IIF(lnI > 0, " ev=" + laEv[1,3] + " dg=" + laEv[1,4], "") + NL, CPO, 1)
lnI = AEVENTS(laEv, loPg1.cnt_4c_Botoes.cmd_4c_Visualizar)
STRTOFILE("  Visualizar binds=" + TRANSFORM(lnI) + IIF(lnI > 0, " ev=" + laEv[1,3] + " dg=" + laEv[1,4], "") + NL, CPO, 1)
lnI = AEVENTS(laEv, loPg1.cnt_4c_Botoes.cmd_4c_Alterar)
STRTOFILE("  Alterar    binds=" + TRANSFORM(lnI) + IIF(lnI > 0, " ev=" + laEv[1,3] + " dg=" + laEv[1,4], "") + NL, CPO, 1)
lnI = AEVENTS(laEv, loPg1.cnt_4c_Botoes.cmd_4c_Excluir)
STRTOFILE("  Excluir    binds=" + TRANSFORM(lnI) + IIF(lnI > 0, " ev=" + laEv[1,3] + " dg=" + laEv[1,4], "") + NL, CPO, 1)
lnI = AEVENTS(laEv, loPg1.cnt_4c_Botoes.cmd_4c_Buscar)
STRTOFILE("  Buscar     binds=" + TRANSFORM(lnI) + IIF(lnI > 0, " ev=" + laEv[1,3] + " dg=" + laEv[1,4], "") + NL, CPO, 1)
lnI = AEVENTS(laEv, loPg1.cnt_4c_Saida.cmd_4c_Encerrar)
STRTOFILE("  Encerrar   binds=" + TRANSFORM(lnI) + IIF(lnI > 0, " ev=" + laEv[1,3] + " dg=" + laEv[1,4], "") + NL, CPO, 1)
lnI = AEVENTS(laEv, loPg1.grd_4c_Lista)
STRTOFILE("  Grade      binds=" + TRANSFORM(lnI) + IIF(lnI > 0, " ev=" + laEv[1,3] + " dg=" + laEv[1,4], "") + NL, CPO, 1)

*------------------------------------------------------------------------------
STRTOFILE(NL + "=== 3. GUARDS com a lista VAZIA ===" + NL, CPO, 1)
STRTOFILE("  RECCOUNT(cursor) = " + TRANSFORM(RECCOUNT("cursor_4c_Dados")) + NL, CPO, 1)
TRY
    llR = loF.BtnVisualizarClick()
    STRTOFILE("  Visualizar -> " + TRANSFORM(llR) + " (esperado .F.)" + NL, CPO, 1)
CATCH TO loErr
    STRTOFILE("  EXCECAO Visualizar: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + NL, CPO, 1)
ENDTRY
TRY
    llR = loF.BtnAlterarClick()
    STRTOFILE("  Alterar    -> " + TRANSFORM(llR) + " (esperado .F.)" + NL, CPO, 1)
CATCH TO loErr
    STRTOFILE("  EXCECAO Alterar: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + NL, CPO, 1)
ENDTRY
TRY
    llR = loF.BtnExcluirClick()
    STRTOFILE("  Excluir    -> " + TRANSFORM(llR) + " (esperado .F.)" + NL, CPO, 1)
CATCH TO loErr
    STRTOFILE("  EXCECAO Excluir: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + NL, CPO, 1)
ENDTRY
STRTOFILE("  modo apos guards = [" + loF.this_cModoAtual + "] (esperado LISTA)" + NL + ;
    "  ActivePage       = " + TRANSFORM(loF.pgf_4c_Paginas.ActivePage) + " (esperado 1)" + NL, CPO, 1)

*------------------------------------------------------------------------------
STRTOFILE(NL + "=== 4. MODO INCLUIR ===" + NL, CPO, 1)
TRY
    llR = loF.BtnIncluirClick()
    STRTOFILE("  Incluir -> " + TRANSFORM(llR) + " (esperado .T.)" + NL, CPO, 1)
CATCH TO loErr
    STRTOFILE("  EXCECAO Incluir: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + NL, CPO, 1)
ENDTRY
STRTOFILE("  modo              = [" + loF.this_cModoAtual + "] (esperado INCLUIR)" + NL + ;
    "  ActivePage        = " + TRANSFORM(loF.pgf_4c_Paginas.ActivePage) + " (esperado 2)" + NL + ;
    "  txt_4c_Codigo.Val = [" + loPg2.txt_4c_Codigo.Value + "] (esperado vazio)" + NL + ;
    "  txt Enabled       = " + TRANSFORM(loPg2.txt_4c_Codigo.Enabled) + " (esperado .T.)" + NL + ;
    "  spn_4c_Tubos.Val  = " + TRANSFORM(loPg2.spn_4c_Tubos.Value) + " (esperado 1)" + NL + ;
    "  spn Enabled       = " + TRANSFORM(loPg2.spn_4c_Tubos.Enabled) + " (esperado .T.)" + NL + ;
    "  BO novoRegistro   = " + TRANSFORM(loF.this_oBusinessObject.this_lNovoRegistro) + " (esperado .T.)" + NL + ;
    "  CRUD desabilitado (todos esperados .F.):" + NL + ;
    "    Incluir    = " + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Incluir.Enabled) + NL + ;
    "    Visualizar = " + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Visualizar.Enabled) + NL + ;
    "    Alterar    = " + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Alterar.Enabled) + NL + ;
    "    Excluir    = " + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Excluir.Enabled) + NL + ;
    "    Buscar     = " + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Buscar.Enabled) + NL + ;
    "  Encerrar continua = " + TRANSFORM(loPg1.cnt_4c_Saida.cmd_4c_Encerrar.Enabled) + " (esperado .T.)" + NL, CPO, 1)

*------------------------------------------------------------------------------
STRTOFILE(NL + "=== 5. VOLTA PARA A LISTA (regra #40) ===" + NL, CPO, 1)
TRY
    llR = loF.AlternarPagina(1)
    STRTOFILE("  AlternarPagina(1) -> " + TRANSFORM(llR) + " (esperado .T.)" + NL, CPO, 1)
CATCH TO loErr
    STRTOFILE("  EXCECAO AlternarPagina: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + NL, CPO, 1)
ENDTRY
STRTOFILE("  modo             = [" + loF.this_cModoAtual + "] (esperado LISTA)" + NL + ;
    "  CRUD reabilitado (todos esperados .T.):" + NL + ;
    "    Incluir    = " + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Incluir.Enabled) + NL + ;
    "    Visualizar = " + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Visualizar.Enabled) + NL + ;
    "    Alterar    = " + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Alterar.Enabled) + NL + ;
    "    Excluir    = " + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Excluir.Enabled) + NL + ;
    "    Buscar     = " + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Buscar.Enabled) + NL, CPO, 1)

*------------------------------------------------------------------------------
STRTOFILE(NL + "=== 6. MODO BUSCAR (msv_procurar) ===" + NL, CPO, 1)
TRY
    llR = loF.BtnBuscarClick()
    STRTOFILE("  Buscar -> " + TRANSFORM(llR) + " (esperado .T.)" + NL, CPO, 1)
CATCH TO loErr
    STRTOFILE("  EXCECAO Buscar: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + NL, CPO, 1)
ENDTRY
STRTOFILE("  modo        = [" + loF.this_cModoAtual + "] (esperado BUSCAR)" + NL + ;
    "  ActivePage  = " + TRANSFORM(loF.pgf_4c_Paginas.ActivePage) + " (esperado 2)" + NL + ;
    "  txt Enabled = " + TRANSFORM(loPg2.txt_4c_Codigo.Enabled) + " (esperado .T. - get_Cod digitavel em PROCURAR)" + NL + ;
    "  spn Enabled = " + TRANSFORM(loPg2.spn_4c_Tubos.Enabled) + " (esperado .F. - fora do LocateCursor)" + NL, CPO, 1)

*------------------------------------------------------------------------------
STRTOFILE(NL + "=== 7. LocalizarNaLista (LocateCursor) ===" + NL, CPO, 1)
loF.this_cModoAtual = "LISTA"
llR = loF.AlternarPagina(1)
INSERT INTO cursor_4c_Dados (codigos, tubos) VALUES ("MQ01", 4)
INSERT INTO cursor_4c_Dados (codigos, tubos) VALUES ("MQ02", 8)
INSERT INTO cursor_4c_Dados (codigos, tubos) VALUES ("MQ03", 12)
GO TOP IN cursor_4c_Dados
STRTOFILE("  RECCOUNT = " + TRANSFORM(RECCOUNT("cursor_4c_Dados")) + " (esperado 3)" + NL, CPO, 1)

TRY
    llR = loF.LocalizarNaLista("MQ02")
    SELECT cursor_4c_Dados
    STRTOFILE("  exato MQ02     -> " + TRANSFORM(llR) + " (esperado .T.) RECNO=" + ;
        TRANSFORM(RECNO("cursor_4c_Dados")) + " (esperado 2) codigos=[" + ALLTRIM(cursor_4c_Dados.codigos) + "]" + NL, CPO, 1)
CATCH TO loErr
    STRTOFILE("  EXCECAO exato: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + NL, CPO, 1)
ENDTRY

TRY
    GO TOP IN cursor_4c_Dados
    llR = loF.LocalizarNaLista("MQ0")
    SELECT cursor_4c_Dados
    STRTOFILE("  prefixo MQ0    -> " + TRANSFORM(llR) + " (esperado .T.) RECNO=" + ;
        TRANSFORM(RECNO("cursor_4c_Dados")) + " (esperado 1)" + NL, CPO, 1)
CATCH TO loErr
    STRTOFILE("  EXCECAO prefixo: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + NL, CPO, 1)
ENDTRY

TRY
    llR = loF.LocalizarNaLista("ZZ99")
    STRTOFILE("  inexistente    -> " + TRANSFORM(llR) + " (esperado .F.)" + NL, CPO, 1)
CATCH TO loErr
    STRTOFILE("  EXCECAO inexistente: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + NL, CPO, 1)
ENDTRY

TRY
    llR = loF.LocalizarNaLista("")
    STRTOFILE("  vazio          -> " + TRANSFORM(llR) + " (esperado .F.)" + NL, CPO, 1)
CATCH TO loErr
    STRTOFILE("  EXCECAO vazio: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + NL, CPO, 1)
ENDTRY

*------------------------------------------------------------------------------
STRTOFILE(NL + "=== 8. VISUALIZAR com registro selecionado ===" + NL, CPO, 1)
SELECT cursor_4c_Dados
GO 2 IN cursor_4c_Dados
TRY
    llR = loF.BtnVisualizarClick()
    STRTOFILE("  Visualizar -> " + TRANSFORM(llR) + " (.F. esperado SEM banco: CarregarPorCodigo falha)" + NL + ;
        "  modo = [" + loF.this_cModoAtual + "]  ActivePage = " + TRANSFORM(loF.pgf_4c_Paginas.ActivePage) + NL, CPO, 1)
CATCH TO loErr
    STRTOFILE("  EXCECAO Visualizar: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + NL, CPO, 1)
ENDTRY

STRTOFILE(NL + "=== FIM ===" + NL, CPO, 1)
QUIT
