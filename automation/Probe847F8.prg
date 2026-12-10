* Probe847F8.prg - Fase 8 da task847 (FormSigIdIsr / SigIdIsrBO)
* Instancia o form e exercita os fluxos da Fase 8 SEM banco (gnConnHandle=0:
* Buscar cai no cursor placeholder e nenhum SQLEXEC real roda).
* A PROVA eh o arquivo de saida - exit=0 nao prova nada.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gnConnHandle, gb_4c_ValidandoUI, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
PUBLIC gc_4c_UsuarioLogado
gnConnHandle           = 0
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe847f8_dialogs.txt"
gc_4c_UsuarioLogado    = "TESTE"

LOCAL lcLog, loForm, loErr, loPg1, loPg2, loG
lcLog = "C:\4c\automation\probe847f8.txt"
STRTOFILE("CK00 inicio" + CHR(13) + CHR(10), lcLog)
STRTOFILE("", gc_4c_ArquivoErroTeste)

DO ("C:\4c\projeto\app\start\config.prg")
gb_4c_ValidandoUI = .F.
STRTOFILE("CK01 config ok" + CHR(13) + CHR(10), lcLog, .T.)

SET PATH TO (gc_4c_CaminhoBase + "," + gc_4c_CaminhoClasses + "," + ;
             gc_4c_CaminhoUtils + "," + gc_4c_CaminhoForms + "," + gc_4c_CaminhoIcones)

SET PROCEDURE TO (gc_4c_CaminhoUtils   + "functions.prg")          ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "messages.prg")           ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "validators.prg")         ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "dataaccess.prg")         ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "businessbase.prg")       ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "formbase.prg")           ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "gridbase.prg")           ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "FormErro.prg")           ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "FormBuscaAuxiliar.prg")  ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "SigIdIsrBO.prg")         ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoForms   + "cadastros\FormSigIdIsr.prg") ADDITIVE
STRTOFILE("CK02 set procedure ok" + CHR(13) + CHR(10), lcLog, .T.)

loForm = .NULL.
TRY
    loForm = CREATEOBJECT("Probe847Form")
CATCH TO loErr
    STRTOFILE("CK03 EXCECAO " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
              " PROC=" + loErr.Procedure + CHR(13) + CHR(10), lcLog, .T.)
ENDTRY
STRTOFILE("CK03 VARTYPE(loForm)=" + VARTYPE(loForm) + CHR(13) + CHR(10), lcLog, .T.)

IF VARTYPE(loForm) = "O"
    loPg1 = loForm.pgf_4c_Paginas.Page1
    loPg2 = loForm.pgf_4c_Paginas.Page2
    loG   = loPg1.grd_4c_Lista

    *-- CK04: metodos exigidos pela Fase 8 existem? (5 = existe, 2 = protected)
    STRTOFILE("CK04 BtnBuscar=" + TRANSFORM(PEMSTATUS(loForm, "BtnBuscarClick", 5)) + ;
        " BtnEncerrar=" + TRANSFORM(PEMSTATUS(loForm, "BtnEncerrarClick", 5)) + ;
        " BtnSalvar=" + TRANSFORM(PEMSTATUS(loForm, "BtnSalvarClick", 5)) + ;
        " BtnCancelar=" + TRANSFORM(PEMSTATUS(loForm, "BtnCancelarClick", 5)) + ;
        " FormParaBO=" + TRANSFORM(PEMSTATUS(loForm, "FormParaBO", 5)) + ;
        " BOParaForm=" + TRANSFORM(PEMSTATUS(loForm, "BOParaForm", 5)) + ;
        " Ajustar=" + TRANSFORM(PEMSTATUS(loForm, "AjustarBotoesPorModo", 5)) + ;
        " ExecutarBusca=" + TRANSFORM(PEMSTATUS(loForm, "ExecutarBusca", 5)) + ;
        CHR(13) + CHR(10), lcLog, .T.)

    *-- CK05: os que o harness chama de FORA tem de ser PUBLIC (protected = .F.)
    STRTOFILE("CK05 protected? CarregarLista=" + TRANSFORM(PEMSTATUS(loForm, "CarregarLista", 2)) + ;
        " AlternarPagina=" + TRANSFORM(PEMSTATUS(loForm, "AlternarPagina", 2)) + ;
        " Ajustar=" + TRANSFORM(PEMSTATUS(loForm, "AjustarBotoesPorModo", 2)) + ;
        " BtnIncluir=" + TRANSFORM(PEMSTATUS(loForm, "BtnIncluirClick", 2)) + ;
        " BtnCancelar=" + TRANSFORM(PEMSTATUS(loForm, "BtnCancelarClick", 2)) + ;
        " BtnSalvar=" + TRANSFORM(PEMSTATUS(loForm, "BtnSalvarClick", 2)) + ;
        " BtnBuscar=" + TRANSFORM(PEMSTATUS(loForm, "BtnBuscarClick", 2)) + ;
        "  (esperado tudo .F.)" + CHR(13) + CHR(10), lcLog, .T.)

    *-- CK06: metodos PUBLIC do BO que o Form chama de fora
    STRTOFILE("CK06 BO protected? Buscar=" + TRANSFORM(PEMSTATUS(loForm.this_oBusinessObject, "Buscar", 2)) + ;
        " Excluir=" + TRANSFORM(PEMSTATUS(loForm.this_oBusinessObject, "Excluir", 2)) + ;
        " ExisteChave=" + TRANSFORM(PEMSTATUS(loForm.this_oBusinessObject, "ExisteChave", 2)) + ;
        " ValidarDados=" + TRANSFORM(PEMSTATUS(loForm.this_oBusinessObject, "ValidarDados", 2)) + ;
        " LimparDados=" + TRANSFORM(PEMSTATUS(loForm.this_oBusinessObject, "LimparDados", 2)) + ;
        " CarregarPorCodigo=" + TRANSFORM(PEMSTATUS(loForm.this_oBusinessObject, "CarregarPorCodigo", 2)) + ;
        "  (esperado tudo .F.)" + CHR(13) + CHR(10), lcLog, .T.)

    *-- CK07: estado inicial - modo LISTA, grade ligada, 5 botoes CRUD ativos
    STRTOFILE("CK07 modo=[" + loForm.this_cModoAtual + "] ActivePage=" + ;
        TRANSFORM(loForm.pgf_4c_Paginas.ActivePage) + ;
        " ColumnCount=" + TRANSFORM(loG.ColumnCount) + ;
        " RecordSource=[" + loG.RecordSource + "]" + ;
        " CRUD=" + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Incluir.Enabled) + ;
        TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Visualizar.Enabled) + ;
        TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Alterar.Enabled) + ;
        TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Excluir.Enabled) + ;
        TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Buscar.Enabled) + ;
        " Confirmar=" + TRANSFORM(loPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled) + ;
        CHR(13) + CHR(10), lcLog, .T.)

    STRTOFILE("CK08 Headers=[" + ALLTRIM(loG.Column1.Header1.Caption) + "][" + ;
        ALLTRIM(loG.Column2.Header1.Caption) + "][" + ALLTRIM(loG.Column3.Header1.Caption) + "][" + ;
        ALLTRIM(loG.Column4.Header1.Caption) + "][" + ALLTRIM(loG.Column5.Header1.Caption) + "][" + ;
        ALLTRIM(loG.Column6.Header1.Caption) + "]" + ;
        " W=" + TRANSFORM(loG.Column1.Width) + "/" + TRANSFORM(loG.Column4.Width) + ;
        CHR(13) + CHR(10), lcLog, .T.)

    *-- CK09: INCLUIR - chave editavel, CRUD da Lista desligado (regra #40)
    TRY
        loForm.BtnIncluirClick()
        STRTOFILE("CK09 INCLUIR modo=[" + loForm.this_cModoAtual + "] page=" + ;
            TRANSFORM(loForm.pgf_4c_Paginas.ActivePage) + ;
            " RO Emps/Tipos/Series=" + TRANSFORM(loPg2.txt_4c_Emps.ReadOnly) + ;
            TRANSFORM(loPg2.txt_4c_Tipos.ReadOnly) + TRANSFORM(loPg2.txt_4c_Series.ReadOnly) + ;
            " RO Descs/Prox/OpR/OpE=" + TRANSFORM(loPg2.txt_4c_Descricao.ReadOnly) + ;
            TRANSFORM(loPg2.txt_4c_ProxRps.ReadOnly) + TRANSFORM(loPg2.txt_4c_OperRets.ReadOnly) + ;
            TRANSFORM(loPg2.txt_4c_OperEnts.ReadOnly) + ;
            " CRUD=" + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Incluir.Enabled) + ;
            TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Buscar.Enabled) + ;
            " Confirmar=" + TRANSFORM(loPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled) + ;
            "  (esperado RO=FFF FFFF, CRUD=FF, Confirmar=T)" + CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK09 FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK10: ValidarPreAcao com a ficha VAZIA -> recusa no 1o campo
    TRY
        STRTOFILE("CK10 ValidarPreAcao(vazio)=" + TRANSFORM(loForm.ProbeValidarPreAcao()) + ;
            "  (esperado .F.)" + CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK10 FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK11: operacao de entrada IGUAL a de retorno -> recusa
    TRY
        loPg2.txt_4c_Emps.Value      = "001"
        loPg2.txt_4c_Tipos.Value     = "RPS"
        loPg2.txt_4c_Series.Value    = "1"
        loPg2.txt_4c_Descricao.Value = "SERIE DE TESTE"
        loPg2.txt_4c_OperRets.Value  = "RETORNO"
        loPg2.txt_4c_OperEnts.Value  = "RETORNO"
        loPg2.txt_4c_ProxRps.Value   = 7
        STRTOFILE("CK11 ValidarPreAcao(oper iguais)=" + TRANSFORM(loForm.ProbeValidarPreAcao()) + ;
            "  (esperado .F.)" + CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK11 FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK12: ficha valida -> ValidarPreAcao passa (ExisteChave sem banco = .F.)
    TRY
        loPg2.txt_4c_OperEnts.Value = "ENTRADA"
        STRTOFILE("CK12 ValidarPreAcao(valido)=" + TRANSFORM(loForm.ProbeValidarPreAcao()) + ;
            "  (esperado .T.)" + CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK12 FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK13: FormParaBO leva os 7 campos (+ ProxRps) para o BO
    TRY
        loForm.ProbeFormParaBO()
        STRTOFILE("CK13 BO Emps=[" + ALLTRIM(loForm.this_oBusinessObject.this_cEmps) + "]" + ;
            " Tipos=[" + ALLTRIM(loForm.this_oBusinessObject.this_cTipos) + "]" + ;
            " Series=[" + ALLTRIM(loForm.this_oBusinessObject.this_cSeries) + "]" + ;
            " Descs=[" + ALLTRIM(loForm.this_oBusinessObject.this_cDescs) + "]" + ;
            " OperRets=[" + ALLTRIM(loForm.this_oBusinessObject.this_cOperRets) + "]" + ;
            " OperEnts=[" + ALLTRIM(loForm.this_oBusinessObject.this_cOperEnts) + "]" + ;
            " ProxRps=" + TRANSFORM(loForm.this_oBusinessObject.this_nProxRps) + ;
            CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK13 FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK14: chave POSICIONAL tem de ter 13 chars (3+5+5)
    TRY
        STRTOFILE("CK14 chave=[" + loForm.this_oBusinessObject.MontarChaveEmpTipoSer() + "]" + ;
            " LEN=" + TRANSFORM(LEN(loForm.this_oBusinessObject.MontarChaveEmpTipoSer())) + ;
            "  (esperado 13)" + CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK14 FALHOU: " + loErr.Message + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK15: ValidarDados do BO - com a ficha cheia passa; zerando OperEnts recusa
    TRY
        STRTOFILE("CK15a BO.ValidarDados(cheio)=" + TRANSFORM(loForm.this_oBusinessObject.ValidarDados()) + ;
            "  (esperado .T.)" + CHR(13) + CHR(10), lcLog, .T.)
        loForm.this_oBusinessObject.this_cOperEnts = ""
        STRTOFILE("CK15b BO.ValidarDados(sem OperEnts)=" + ;
            TRANSFORM(loForm.this_oBusinessObject.ValidarDados()) + ;
            " msg=[" + ALLTRIM(loForm.this_oBusinessObject.this_cMensagemErro) + "]" + ;
            "  (esperado .F.)" + CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK15 FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK16: LimparDados do BO zera as 8 propriedades
    TRY
        loForm.this_oBusinessObject.LimparDados()
        STRTOFILE("CK16 pos-LimparDados Emps=[" + ALLTRIM(loForm.this_oBusinessObject.this_cEmps) + "]" + ;
            " Descs=[" + ALLTRIM(loForm.this_oBusinessObject.this_cDescs) + "]" + ;
            " ProxRps=" + TRANSFORM(loForm.this_oBusinessObject.this_nProxRps) + ;
            CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK16 FALHOU: " + loErr.Message + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK17: BUSCAR - mesma habilitacao de chave do INSERIR (When do legado)
    TRY
        loForm.BtnBuscarClick()
        STRTOFILE("CK17 BUSCAR modo=[" + loForm.this_cModoAtual + "] page=" + ;
            TRANSFORM(loForm.pgf_4c_Paginas.ActivePage) + ;
            " RO Emps/Tipos/Series=" + TRANSFORM(loPg2.txt_4c_Emps.ReadOnly) + ;
            TRANSFORM(loPg2.txt_4c_Tipos.ReadOnly) + TRANSFORM(loPg2.txt_4c_Series.ReadOnly) + ;
            " RO Descs/Prox=" + TRANSFORM(loPg2.txt_4c_Descricao.ReadOnly) + ;
            TRANSFORM(loPg2.txt_4c_ProxRps.ReadOnly) + ;
            " Confirmar=" + TRANSFORM(loPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled) + ;
            "  (esperado chave FFF, dados TT, Confirmar T)" + CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK17 FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK18: ExecutarBusca posiciona o cursor (LocateCursor do legado).
    *-- Popula o cursor placeholder com 3 linhas e procura a 3a.
    TRY
        IF USED("cursor_4c_Dados")
            INSERT INTO cursor_4c_Dados (emps, tipos, series, descs, operrets, operents, emptiposer) ;
                VALUES ("001", "RPS", "1", "PRIMEIRA", "RETORNO", "ENTRADA", "001RPS  1    ")
            INSERT INTO cursor_4c_Dados (emps, tipos, series, descs, operrets, operents, emptiposer) ;
                VALUES ("001", "RPS", "2", "SEGUNDA", "RETORNO", "ENTRADA", "001RPS  2    ")
            INSERT INTO cursor_4c_Dados (emps, tipos, series, descs, operrets, operents, emptiposer) ;
                VALUES ("002", "NFS", "9", "TERCEIRA", "RETORNO", "ENTRADA", "002NFS  9    ")
            GO TOP IN cursor_4c_Dados
        ENDIF
        STRTOFILE("CK18a RECCOUNT=" + TRANSFORM(RECCOUNT("cursor_4c_Dados")) + CHR(13) + CHR(10), lcLog, .T.)

        loForm.this_cModoAtual   = "BUSCAR"
        loPg2.txt_4c_Emps.Value  = "002"
        loPg2.txt_4c_Tipos.Value = ""
        loPg2.txt_4c_Series.Value = "9"
        STRTOFILE("CK18b ExecutarBusca=" + TRANSFORM(loForm.ExecutarBusca()) + ;
            " RECNO=" + TRANSFORM(RECNO("cursor_4c_Dados")) + ;
            " descs=[" + ALLTRIM(cursor_4c_Dados.descs) + "]" + ;
            " modo=[" + loForm.this_cModoAtual + "]" + ;
            " page=" + TRANSFORM(loForm.pgf_4c_Paginas.ActivePage) + ;
            "  (esperado TERCEIRA, modo LISTA, page 1)" + CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK18 FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK19: BtnSalvarClick em modo BUSCAR nao grava, executa a busca
    TRY
        IF USED("cursor_4c_Dados")
            INSERT INTO cursor_4c_Dados (emps, tipos, series, descs, operrets, operents, emptiposer) ;
                VALUES ("003", "RPS", "5", "QUARTA", "RETORNO", "ENTRADA", "003RPS  5    ")
        ENDIF
        loForm.this_cModoAtual    = "BUSCAR"
        loPg2.txt_4c_Emps.Value   = "003"
        loPg2.txt_4c_Tipos.Value  = ""
        loPg2.txt_4c_Series.Value = ""
        STRTOFILE("CK19 BtnSalvarClick(BUSCAR)=" + TRANSFORM(loForm.BtnSalvarClick()) + ;
            " descs=[" + ALLTRIM(cursor_4c_Dados.descs) + "]" + ;
            "  (esperado QUARTA)" + CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK19 FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK20: Cancelar volta para a Lista e REABILITA os 5 botoes CRUD (regra #40)
    TRY
        loForm.BtnIncluirClick()
        STRTOFILE("CK20a antes do Cancelar CRUD=" + ;
            TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Incluir.Enabled) + ;
            TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Visualizar.Enabled) + ;
            TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Alterar.Enabled) + ;
            TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Excluir.Enabled) + ;
            TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Buscar.Enabled) + CHR(13) + CHR(10), lcLog, .T.)
        loForm.BtnCancelarClick()
        STRTOFILE("CK20b depois do Cancelar modo=[" + loForm.this_cModoAtual + "] page=" + ;
            TRANSFORM(loForm.pgf_4c_Paginas.ActivePage) + ;
            " CRUD=" + TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Incluir.Enabled) + ;
            TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Visualizar.Enabled) + ;
            TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Alterar.Enabled) + ;
            TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Excluir.Enabled) + ;
            TRANSFORM(loPg1.cnt_4c_Botoes.cmd_4c_Buscar.Enabled) + ;
            " Confirmar=" + TRANSFORM(loPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled) + ;
            "  (esperado CRUD=TTTTT, Confirmar=F)" + CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK20 FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK21: CarregarLista reconfigura a grade (ColumnCount/Width/Headers)
    TRY
        STRTOFILE("CK21 CarregarLista=" + TRANSFORM(loForm.CarregarLista()) + ;
            " ColumnCount=" + TRANSFORM(loG.ColumnCount) + ;
            " RecordSource=[" + loG.RecordSource + "]" + ;
            " CtrlSrc1=[" + loG.Column1.ControlSource + "]" + ;
            " W=" + TRANSFORM(loG.Column1.Width) + "/" + TRANSFORM(loG.Column4.Width) + ;
            " Cap1=[" + ALLTRIM(loG.Column1.Header1.Caption) + "]" + CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK21 FALHOU: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY

    *-- CK22: Encerrar (Release)
    TRY
        loForm.BtnEncerrarClick()
        STRTOFILE("CK22 BtnEncerrarClick ok" + CHR(13) + CHR(10), lcLog, .T.)
    CATCH TO loErr
        STRTOFILE("CK22 FALHOU: " + loErr.Message + CHR(13) + CHR(10), lcLog, .T.)
    ENDTRY
ENDIF

STRTOFILE("CK98 dialogos=[" + STRTRAN(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13), " "), CHR(10), " ") + "]" + ;
    CHR(13) + CHR(10), lcLog, .T.)
STRTOFILE("CK99 fim" + CHR(13) + CHR(10), lcLog, .T.)
QUIT

DEFINE CLASS Probe847Form AS FormSigIdIsr
    PROCEDURE ProbeValidarPreAcao()
        RETURN THIS.ValidarPreAcao()
    ENDPROC
    PROCEDURE ProbeFormParaBO()
        RETURN THIS.FormParaBO()
    ENDPROC
ENDDEFINE
