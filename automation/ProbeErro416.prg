*==============================================================================
* ProbeErro416.prg - FormSigMdMll ("Selecao Manual de Mailing")
*   1) a grade da Lista aparece VAZIA, sem nem os titulos das colunas
*   2) layout: faixa cinza x barras de botao
*   3) testes basicos de Incluir / Alterar / Excluir
*
* As gravacoes (INSERT/UPDATE/DELETE) rodam sob SET NOEXEC ON: o SQL Server
* compila e valida cada statement e NAO executa nenhum. O banco eh PRODUCAO
* com usuarios ativos - nada eh inserido, alterado ou apagado.
*==============================================================================
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida, gp_nOff
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oForm, loc_oGrid, loc_oPg1, loc_oPg2, loc_nFim, loc_i, loc_lOk
LOCAL ARRAY loc_aC[1]

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
SQLSETPROP(gnConnHandle, "QueryTimeOut", 30)
SQLSETPROP(gnConnHandle, "Transactions", 1)
ON ERROR Reg("ERRO VFP: " + MESSAGE() + " / linha " + TRANSFORM(LINENO()))
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle))
Reg("SigMlItn no banco: " + TRANSFORM(Numero( ;
    "SELECT COUNT(*) AS n FROM SigMlItn WITH (NOLOCK)")) + " linha(s)")
Reg("SigMlCab no banco: " + TRANSFORM(Numero( ;
    "SELECT COUNT(*) AS n FROM SigMlCab WITH (NOLOCK)")) + " linha(s)")

GarantirClasse("FormSigMdMll")
loc_oForm = CREATEOBJECT("FormSigMdMll")
IF VARTYPE(loc_oForm) != "O"
    Reg("CREATEOBJECT devolveu NAO-OBJETO - o Init falhou <<<<")
    Reg("FIM")
    QUIT
ENDIF
loc_oForm.WindowType = 0
loc_oForm.Show()
loc_oPg1 = loc_oForm.pgf_4c_Paginas.Page1
loc_oPg2 = loc_oForm.pgf_4c_Paginas.Page2
gp_nOff  = loc_oForm.pgf_4c_Paginas.Top

*==============================================================================
Reg("")
Reg("===== 1. GRADE DA LISTA")
Reg("  ANTES de CarregarLista: ColumnCount=" + TRANSFORM(loc_oPg1.grd_4c_Lista.ColumnCount) + ;
    "  RecordSource=[" + ALLTRIM(loc_oPg1.grd_4c_Lista.RecordSource) + "]")

TRY
    loc_lOk = loc_oForm.CarregarLista()
    Reg("  CarregarLista -> " + IIF(loc_lOk, ".T.", ".F. <<<<"))
CATCH TO loEx
    Reg("  CarregarLista EXCECAO: " + loEx.Message)
ENDTRY
Reg("  BO.ObterMensagemErro=[" + ALLTRIM(loc_oForm.this_oBusinessObject.ObterMensagemErro()) + "]")

IF !USED("cursor_4c_Dados")
    Reg("  cursor_4c_Dados NAO existe <<<<")
ELSE
    = AFIELDS(loc_aC, "cursor_4c_Dados")
    Reg("  cursor_4c_Dados: " + TRANSFORM(RECCOUNT("cursor_4c_Dados")) + " linha(s), " + ;
        TRANSFORM(ALEN(loc_aC, 1)) + " coluna(s)")
    FOR loc_i = 1 TO MIN(ALEN(loc_aC, 1), 12)
        Reg("    " + ALLTRIM(loc_aC[loc_i, 1]) + " " + loc_aC[loc_i, 2] + TRANSFORM(loc_aC[loc_i, 3]))
    ENDFOR
ENDIF

loc_oGrid = loc_oPg1.grd_4c_Lista
Reg("  DEPOIS: ColumnCount=" + TRANSFORM(loc_oGrid.ColumnCount) + ;
    "  RecordSource=[" + ALLTRIM(loc_oGrid.RecordSource) + "]")
IF loc_oGrid.ColumnCount > 0
    FOR loc_i = 1 TO loc_oGrid.ColumnCount
        Reg("    Column" + TRANSFORM(loc_i) + ;
            " ControlSource=[" + ALLTRIM(loc_oGrid.Columns(loc_i).ControlSource) + "]" + ;
            " Width=" + TRANSFORM(loc_oGrid.Columns(loc_i).Width) + ;
            " Header=[" + ALLTRIM(loc_oGrid.Columns(loc_i).Header1.Caption) + "]")
    ENDFOR
ENDIF

*==============================================================================
Reg("")
Reg("===== 2. LAYOUT (coordenada do form = Top da pagina " + TRANSFORM(gp_nOff) + ")")
loc_nFim = 0
Faixa(loc_oPg1, "Page1", @loc_nFim)
Faixa(loc_oPg2, "Page2", @loc_nFim)
Reg("  fim da faixa = " + TRANSFORM(loc_nFim))
Barra(loc_oPg1, "Page1", "cnt_4c_Botoes", loc_nFim)
Barra(loc_oPg1, "Page1", "cnt_4c_Saida", loc_nFim)
Barra(loc_oPg2, "Page2", "cnt_4c_BotoesAcao", loc_nFim)
Reg("  grd_4c_Lista: Top=" + TRANSFORM(loc_oPg1.grd_4c_Lista.Top) + ;
    " (form y=" + TRANSFORM(loc_oPg1.grd_4c_Lista.Top + gp_nOff) + ")" + ;
    " Height=" + TRANSFORM(loc_oPg1.grd_4c_Lista.Height) + ;
    " fundo=" + TRANSFORM(loc_oPg1.grd_4c_Lista.Top + gp_nOff + loc_oPg1.grd_4c_Lista.Height) + ;
    " (Form.Height=" + TRANSFORM(loc_oForm.Height) + ")")

*==============================================================================
Reg("")
Reg("===== 3. CRUD (gravacao sob SET NOEXEC ON - nada eh persistido)")

*-- INCLUIR
TRY
    loc_lOk = loc_oForm.BtnIncluirClick()
    Reg("  BtnIncluirClick -> " + IIF(loc_lOk, ".T.", ".F. <<<<") + ;
        "  modo=" + ALLTRIM(loc_oForm.this_cModoAtual) + ;
        "  ActivePage=" + TRANSFORM(loc_oForm.pgf_4c_Paginas.ActivePage) + ;
        "  codigo=[" + ALLTRIM(loc_oForm.this_oBusinessObject.this_cCodigo) + "]")
CATCH TO loEx
    Reg("  BtnIncluirClick EXCECAO: " + loEx.Message)
ENDTRY
loc_oPg2.txt_4c_Descricao.Value = "PROBE416"
SQLEXEC(gnConnHandle, "SET NOEXEC ON")
TRY
    loc_lOk = loc_oForm.BtnSalvarClick()
    Reg("  Confirmar (INCLUIR) -> " + IIF(loc_lOk, ".T.", ".F. <<<<") + ;
        "  erroBO=[" + ALLTRIM(loc_oForm.this_oBusinessObject.ObterMensagemErro()) + "]")
CATCH TO loEx
    Reg("  Confirmar (INCLUIR) EXCECAO: " + loEx.Message)
ENDTRY
SQLEXEC(gnConnHandle, "SET NOEXEC OFF")

*-- ALTERAR (sobre a 1a linha da lista)
loc_oForm.AlternarPagina(1)

*-- SigMlItn esta VAZIA no banco (0 linhas): sem nenhum criterio cadastrado
*-- nao ha o que alterar/excluir. Para exercitar o caminho mesmo assim,
*-- acrescenta uma linha SINTETICA ao cursor LOCAL (nada vai para o banco) -
*-- ela passa por CarregarDoCursor/EditarRegistro como uma linha real.
IF USED("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") = 0
    INSERT INTO cursor_4c_Dados ;
        (codigos, descs, ativos, usuins, datins, usualts, datalts, ults, ;
         dtents, unificas, espelhos, nregis) ;
        VALUES ("PROBE41600", "CRITERIO SINTETICO", .T., "PROBE", DATETIME(), ;
                "", {}, {}, {}, "", "SigMdMll", 0)
    GO TOP IN cursor_4c_Dados
    Reg("  (SigMlItn vazia no banco - linha SINTETICA no cursor local para" + ;
        " exercitar Alterar/Excluir)")
ENDIF

IF USED("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
    GO TOP IN cursor_4c_Dados
    TRY
        loc_lOk = loc_oForm.BtnAlterarClick()
        Reg("  BtnAlterarClick -> " + IIF(loc_lOk, ".T.", ".F. <<<<") + ;
            "  modo=" + ALLTRIM(loc_oForm.this_cModoAtual) + ;
            "  descricao=[" + ALLTRIM(TRANSFORM(loc_oPg2.txt_4c_Descricao.Value)) + "]" + ;
            "  clientes na grade=" + TRANSFORM(IIF(USED("cursor_4c_Selecao"), ;
                RECCOUNT("cursor_4c_Selecao"), -1)))
    CATCH TO loEx
        Reg("  BtnAlterarClick EXCECAO: " + loEx.Message)
    ENDTRY
    SQLEXEC(gnConnHandle, "SET NOEXEC ON")
    TRY
        loc_lOk = loc_oForm.BtnSalvarClick()
        Reg("  Confirmar (ALTERAR) -> " + IIF(loc_lOk, ".T.", ".F. <<<<") + ;
            "  erroBO=[" + ALLTRIM(loc_oForm.this_oBusinessObject.ObterMensagemErro()) + "]")
    CATCH TO loEx
        Reg("  Confirmar (ALTERAR) EXCECAO: " + loEx.Message)
    ENDTRY
    SQLEXEC(gnConnHandle, "SET NOEXEC OFF")

    *-- EXCLUIR
    loc_oForm.AlternarPagina(1)
    GO TOP IN cursor_4c_Dados
    TRY
        loc_lOk = loc_oForm.BtnExcluirClick()
        Reg("  BtnExcluirClick -> " + IIF(loc_lOk, ".T.", ".F. <<<<") + ;
            "  modo=" + ALLTRIM(loc_oForm.this_cModoAtual))
    CATCH TO loEx
        Reg("  BtnExcluirClick EXCECAO: " + loEx.Message)
    ENDTRY
    SQLEXEC(gnConnHandle, "SET NOEXEC ON")
    TRY
        loc_lOk = loc_oForm.BtnSalvarClick()
        Reg("  Confirmar (EXCLUIR) -> " + IIF(loc_lOk, ".T.", ".F. <<<<") + ;
            "  erroBO=[" + ALLTRIM(loc_oForm.this_oBusinessObject.ObterMensagemErro()) + "]")
    CATCH TO loEx
        Reg("  Confirmar (EXCLUIR) EXCECAO: " + loEx.Message)
    ENDTRY
    SQLEXEC(gnConnHandle, "SET NOEXEC OFF")
ELSE
    Reg("  lista VAZIA - Alterar/Excluir nao tem registro para operar")
ENDIF

*-- prova que nada foi persistido
Reg("  SigMlItn apos os testes: " + TRANSFORM(Numero( ;
    "SELECT COUNT(*) AS n FROM SigMlItn WITH (NOLOCK)")) + " linha(s)")
Reg("  descricao PROBE416 gravada? " + TRANSFORM(Numero( ;
    "SELECT COUNT(*) AS n FROM SigMlItn WITH (NOLOCK) WHERE descs LIKE 'PROBE416%'")) + ;
    "  (tem de ser 0)")

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("")
    Reg("DIALOGOS" + CHR(9) + LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 1500))
ELSE
    Reg("")
    Reg("DIALOGOS" + CHR(9) + "(nenhum)")
ENDIF
Reg("FIM")
QUIT

*------------------------------------------------------------------------------
PROCEDURE Faixa(par_oPg, par_cNome, par_nFim)
    LOCAL loc_i, loc_oC
    FOR loc_i = 1 TO par_oPg.ControlCount
        loc_oC = par_oPg.Controls(loc_i)
        IF PEMSTATUS(loc_oC, "BackColor", 5) AND PEMSTATUS(loc_oC, "Height", 5)
            IF loc_oC.BackColor = RGB(100, 100, 100) AND loc_oC.Height >= 60
                Reg("  " + par_cNome + " faixa " + ALLTRIM(loc_oC.Name) + ;
                    ": pagina Top=" + TRANSFORM(loc_oC.Top) + ;
                    " form y=" + TRANSFORM(loc_oC.Top + gp_nOff) + ".." + ;
                    TRANSFORM(loc_oC.Top + gp_nOff + loc_oC.Height))
                IF loc_oC.Top + gp_nOff + loc_oC.Height > par_nFim
                    par_nFim = loc_oC.Top + gp_nOff + loc_oC.Height
                ENDIF
            ENDIF
        ENDIF
    ENDFOR
ENDPROC

PROCEDURE Barra(par_oPg, par_cPg, par_cNome, par_nFim)
    LOCAL loc_oC, loc_i, loc_oB, loc_nFundo, loc_nTopo
    IF !PEMSTATUS(par_oPg, par_cNome, 5)
        Reg("  " + par_cPg + "." + par_cNome + ": nao existe")
        RETURN
    ENDIF
    loc_oC = EVALUATE("par_oPg." + par_cNome)
    loc_nTopo  = loc_oC.Top + gp_nOff
    loc_nFundo = loc_nTopo
    FOR loc_i = 1 TO loc_oC.ControlCount
        loc_oB = loc_oC.Controls(loc_i)
        IF PEMSTATUS(loc_oB, "Top", 5) AND PEMSTATUS(loc_oB, "Height", 5)
            IF loc_nTopo + loc_oB.Top + loc_oB.Height > loc_nFundo
                loc_nFundo = loc_nTopo + loc_oB.Top + loc_oB.Height
            ENDIF
        ENDIF
    ENDFOR
    Reg("  " + par_cPg + "." + par_cNome + ": pagina Top=" + TRANSFORM(loc_oC.Top) + ;
        "  BackStyle=" + TRANSFORM(loc_oC.BackStyle) + ;
        "  fundo do botao=" + TRANSFORM(loc_nFundo) + ;
        "  -> " + IIF(loc_nFundo > par_nFim, ;
            "ABAIXO da faixa em " + TRANSFORM(loc_nFundo - par_nFim) + "px" + ;
            IIF(loc_oC.BackStyle = 1, " + PAINEL OPACO <<<<", " <<<<"), ;
            "dentro da faixa"))
ENDPROC

FUNCTION Numero(par_cSQL)
    LOCAL loc_n
    loc_n = -1
    IF USED("cursor_4c_Probe")
        USE IN cursor_4c_Probe
    ENDIF
    IF SQLEXEC(gnConnHandle, par_cSQL, "cursor_4c_Probe") > 0
        IF !EOF("cursor_4c_Probe")
            loc_n = cursor_4c_Probe.n
        ENDIF
        USE IN cursor_4c_Probe
    ENDIF
    RETURN loc_n
ENDFUNC

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
