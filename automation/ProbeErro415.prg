*==============================================================================
* ProbeErro415.prg - FormSigLcPes, "erro ao clicar no botao alterar"
*
* O bug: CarregarLista montava cursor_4c_Dados com SELECT de 5 colunas e sem
* Emps (o legado faz "Select * From SigCdPsc"), mas ProcessarOpcaoCrud,
* CarregarItensSessao e CarregarCabecalhoSessao leem cursor_4c_Dados.Emps -
* dai "Variable 'EMPS' is not found" ao clicar Alterar/Excluir.
*
* Gravacao: o unico statement de escrita no caminho do Alterar eh o
* "touch-lock" do legado (UPDATE SigCdPsc SET NumBals = NumBals WHERE
* Codigos = N) - auto-atribuicao, nao muda valor nenhum. O probe le NumBals
* antes e depois para provar isso. Nada mais eh gravado.
*==============================================================================
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oForm, loc_oPg, loc_nCod, loc_cEmp, loc_nAntes, loc_nDepois, loc_i
LOCAL ARRAY loc_aCampos[1]

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
SQLSETPROP(gnConnHandle, "QueryTimeOut", 30)
SQLSETPROP(gnConnHandle, "Transactions", 1)   && autocommit: nada fica preso
ON ERROR Reg("ERRO VFP: " + MESSAGE() + " / linha " + TRANSFORM(LINENO()))
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle) + ;
    "  Transactions=" + TRANSFORM(SQLGETPROP(gnConnHandle, "Transactions")))

GarantirClasse("FormSigLcPes")
loc_oForm = CREATEOBJECT("FormSigLcPes")
loc_oForm.WindowType = 0
loc_oForm.Show()
loc_oPg = loc_oForm.pgf_4c_Paginas.Page2

*-- 1) a lista traz a coluna Emps?
*-- sem login, go_4c_Sistema.cCodEmpresa vem vazia e o filtro Emps+periodo
*-- (fiel ao legado) nao casa nada. Alimenta o filtro com uma sessao REAL.
LOCAL loc_cEmpAlvo, loc_dDtAlvo, loc_oFiltro
loc_cEmpAlvo = ""
IF USED("cursor_4c_Probe")
    USE IN cursor_4c_Probe
ENDIF
IF SQLEXEC(gnConnHandle, "SELECT TOP 1 RTRIM(Emps) AS e, Datas FROM SigCdPsc" + ;
        " WITH (NOLOCK) ORDER BY Datas DESC, Codigos DESC", "cursor_4c_Probe") > 0
    IF !EOF("cursor_4c_Probe")
        loc_cEmpAlvo = ALLTRIM(cursor_4c_Probe.e)
        loc_dDtAlvo  = ConverterParaData(cursor_4c_Probe.Datas)
    ENDIF
    USE IN cursor_4c_Probe
ENDIF
Reg("  sessao mais recente no banco: emps=[" + loc_cEmpAlvo + "]" + ;
    " data=" + IIF(EMPTY(loc_cEmpAlvo), "(nenhuma)", TRANSFORM(loc_dDtAlvo)))

IF !EMPTY(loc_cEmpAlvo) AND PEMSTATUS(loc_oForm.pgf_4c_Paginas.Page1, "cnt_4c_Periodo", 5)
    loc_oFiltro = loc_oForm.pgf_4c_Paginas.Page1.cnt_4c_Periodo
    loc_oFiltro.txt_4c_CdEmpresa.Value = loc_cEmpAlvo
    loc_oFiltro.txt_4c_DtInicial.Value = loc_dDtAlvo
    loc_oFiltro.txt_4c_DtFinal.Value   = loc_dDtAlvo
ENDIF

Reg("")
Reg("===== 1. ESTRUTURA DE cursor_4c_Dados")
IF !loc_oForm.CarregarLista()
    Reg("  CarregarLista retornou .F.")
ENDIF
IF !USED("cursor_4c_Dados")
    Reg("  cursor_4c_Dados NAO abriu <<<<")
ELSE
    = AFIELDS(loc_aCampos, "cursor_4c_Dados")
    FOR loc_i = 1 TO ALEN(loc_aCampos, 1)
        Reg("  coluna " + TRANSFORM(loc_i) + ": " + ALLTRIM(loc_aCampos[loc_i, 1]) + ;
            " " + loc_aCampos[loc_i, 2] + TRANSFORM(loc_aCampos[loc_i, 3]))
    ENDFOR
    Reg("  tem EMPS? " + IIF(TYPE("cursor_4c_Dados.Emps") != "U", "SIM", "NAO <<<<"))
    Reg("  linhas na lista: " + TRANSFORM(RECCOUNT("cursor_4c_Dados")))
ENDIF

IF !USED("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
    Reg("")
    Reg("  SEM SESSAO NA LISTA no periodo do filtro - nao da para clicar Alterar")
    Reg("FIM")
    QUIT
ENDIF

GO TOP IN cursor_4c_Dados
loc_nCod = cursor_4c_Dados.Codigos
loc_cEmp = ALLTRIM(cursor_4c_Dados.Emps)
Reg("  sessao selecionada: codigos=" + TRANSFORM(loc_nCod) + " emps=[" + loc_cEmp + "]")

*-- 2) NumBals antes do touch-lock
loc_nAntes = Numero("SELECT NumBals FROM SigCdPsc WITH (NOLOCK) WHERE Codigos = " + ;
    TRANSFORM(loc_nCod) + " AND Emps = " + CHR(39) + loc_cEmp + CHR(39))

*-- 3) o clique que estourava
Reg("")
Reg("===== 2. BOTAO ALTERAR")
TRY
    loc_oForm.BtnAlterarClick()
    Reg("  BtnAlterarClick" + CHR(9) + "executou SEM excecao")
CATCH TO loEx
    Reg("  BtnAlterarClick" + CHR(9) + "EXCECAO: " + loEx.Message)
ENDTRY
Reg("  modo=" + ALLTRIM(loc_oForm.this_cModoAtual) + ;
    "  ActivePage=" + TRANSFORM(loc_oForm.pgf_4c_Paginas.ActivePage) + ;
    "  (esperado ALTERAR / 2)")
Reg("  cabecalho carregado:")
Reg("    Codigo=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_Codigos.Value)) + "]" + ;
    "  Data=[" + TRANSFORM(loc_oPg.txt_4c_Datas.Value) + "]")
Reg("    Grupo=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_CdGrupo.Value)) + "]" + ;
    " - [" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_DsGrupo.Value)) + "]")
Reg("    Conta=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_CdConta.Value)) + "]" + ;
    " - [" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_DsConta.Value)) + "]")
Reg("    this_cEmpsSessao=[" + ALLTRIM(loc_oForm.this_cEmpsSessao) + "]" + ;
    "  this_nCodigoSessao=" + TRANSFORM(loc_oForm.this_nCodigoSessao))
Reg("  itens carregados na grade: " + TRANSFORM(Visiveis()))
IF USED("cursor_4c_Itens")
    SELECT cursor_4c_Itens
    GO TOP
    SCAN
        Reg("    cpros=[" + ALLTRIM(cpros) + "] qtds=" + TRANSFORM(qtds) + ;
            " pesos=" + TRANSFORM(pesos) + " obs=[" + ALLTRIM(obs) + "]")
    ENDSCAN
ENDIF

*-- 4) o touch-lock nao mudou valor nenhum
loc_nDepois = Numero("SELECT NumBals FROM SigCdPsc WITH (NOLOCK) WHERE Codigos = " + ;
    TRANSFORM(loc_nCod) + " AND Emps = " + CHR(39) + loc_cEmp + CHR(39))
Reg("  NumBals antes=" + TRANSFORM(loc_nAntes) + " depois=" + TRANSFORM(loc_nDepois) + ;
    "  -> " + IIF(loc_nAntes = loc_nDepois, "inalterado (touch-lock e no-op)", "MUDOU <<<<"))

*-- 5) Visualizar (mesmo caminho, sem touch-lock)
Reg("")
Reg("===== 3. BOTAO VISUALIZAR")
loc_oForm.AlternarPagina(1)
GO TOP IN cursor_4c_Dados
TRY
    loc_oForm.BtnVisualizarClick()
    Reg("  BtnVisualizarClick" + CHR(9) + "executou SEM excecao  modo=" + ;
        ALLTRIM(loc_oForm.this_cModoAtual) + ;
        "  itens=" + TRANSFORM(Visiveis()))
CATCH TO loEx
    Reg("  BtnVisualizarClick" + CHR(9) + "EXCECAO: " + loEx.Message)
ENDTRY

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("")
    Reg("DIALOGOS" + CHR(9) + LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 900))
ELSE
    Reg("")
    Reg("DIALOGOS" + CHR(9) + "(nenhum)")
ENDIF
Reg("FIM")
QUIT

*------------------------------------------------------------------------------
FUNCTION Numero(par_cSQL)
    LOCAL loc_n, loc_aC
    loc_n = -1
    IF USED("cursor_4c_Probe")
        USE IN cursor_4c_Probe
    ENDIF
    IF SQLEXEC(gnConnHandle, par_cSQL, "cursor_4c_Probe") > 0
        IF !EOF("cursor_4c_Probe")
            loc_n = EVALUATE("cursor_4c_Probe." + FIELD(1, "cursor_4c_Probe"))
        ENDIF
        USE IN cursor_4c_Probe
    ENDIF
    RETURN loc_n
ENDFUNC

FUNCTION Visiveis()
    LOCAL loc_n
    loc_n = 0
    IF USED("cursor_4c_Itens")
        SELECT cursor_4c_Itens
        GO TOP
        SCAN
            loc_n = loc_n + 1
        ENDSCAN
    ENDIF
    RETURN loc_n
ENDFUNC

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
