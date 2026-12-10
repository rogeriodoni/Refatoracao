*==============================================================================
* ProbeErro407Crud.prg - prova que Alterar/Excluir/Visualizar do FormSIGPRINT
* voltaram a encontrar o registro depois de o SIGPRINTBO passar a chavear por
* cidchaves (PK real) em vez de cods (indice nao-unico).
*
* NAO EXCLUI NADA: em gb_4c_ModoTeste o MsgConfirma devolve .F., entao o
* BtnExcluirClick percorre o caminho inteiro e para na confirmacao. O DELETE e
* o UPDATE sao validados com SET NOEXEC ON (o servidor compila e nao executa).
*==============================================================================
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oForm, loc_oBO, loc_cChave, loc_cCods, loc_n, loc_cSQL, loc_nAntes

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
SQLSETPROP(gnConnHandle, "QueryTimeOut", 20)
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle))

loc_nAntes = ContarLinhas()
Reg("LINHAS EM SigOpIns (antes)" + CHR(9) + TRANSFORM(loc_nAntes))

GarantirClasse("FormSIGPRINT")
loc_oForm = CREATEOBJECT("FormSIGPRINT")
loc_oForm.WindowType = 0
loc_oForm.Show()
loc_oBO = loc_oForm.this_oBusinessObject
Reg("BO" + CHR(9) + "tabela=" + ALLTRIM(loc_oBO.this_cTabela) + ;
    " chave=" + ALLTRIM(loc_oBO.this_cCampoChave))

*-- carrega a lista e posiciona numa linha REAL
loc_oForm.CarregarLista()
IF !USED("cursor_4c_Dados")
    Reg("LISTA" + CHR(9) + "cursor_4c_Dados nao abriu")
    Reg("FIM")
    QUIT
ENDIF
SELECT cursor_4c_Dados
Reg("LISTA" + CHR(9) + TRANSFORM(RECCOUNT("cursor_4c_Dados")) + " linhas na grade")

LOCATE FOR ALLTRIM(cursor_4c_Dados.cods) == "BAIXA"
IF !FOUND()
    GO TOP
ENDIF
loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
loc_cCods  = ALLTRIM(cursor_4c_Dados.cods)
Reg("LINHA ESCOLHIDA" + CHR(9) + "cods=[" + loc_cCods + "] cidchaves=[" + loc_cChave + "]")

*-- 1) ALTERAR
TRY
    loc_oForm.BtnAlterarClick()
    Reg("BtnAlterarClick" + CHR(9) + "modo=" + ALLTRIM(loc_oForm.this_cModoAtual) + ;
        " ActivePage=" + TRANSFORM(loc_oForm.pgf_4c_Paginas.ActivePage))
    WITH loc_oForm.pgf_4c_Paginas.Page2
        Reg("  campos na tela" + CHR(9) + ;
            "Codigo=[" + ALLTRIM(TRANSFORM(.txt_4c_Codigo.Value)) + "]" + ;
            " Descricao=[" + ALLTRIM(TRANSFORM(.txt_4c_Descrs.Value)) + "]" + ;
            " Tipo=" + TRANSFORM(.obj_4c_OptTipo.Value) + ;
            " len(Mensagem)=" + TRANSFORM(LEN(ALLTRIM(TRANSFORM(.obj_4c_GetMensas.Value)))))
        Reg("  Codigo.Enabled" + CHR(9) + TRANSFORM(.txt_4c_Codigo.Enabled) + ;
            " (esperado .F. em ALTERAR - legado getCods.When)")
    ENDWITH
CATCH TO loEx
    Reg("BtnAlterarClick" + CHR(9) + "ERRO: " + loEx.Message + " (linha " + TRANSFORM(loEx.LineNo) + ")")
ENDTRY

TRY
    loc_oForm.BtnCancelarClick()
    Reg("BtnCancelarClick" + CHR(9) + "OK - voltou para ActivePage=" + ;
        TRANSFORM(loc_oForm.pgf_4c_Paginas.ActivePage))
CATCH TO loEx
    Reg("BtnCancelarClick" + CHR(9) + "ERRO: " + loEx.Message)
ENDTRY

*-- 2) VISUALIZAR
SELECT cursor_4c_Dados
LOCATE FOR ALLTRIM(cursor_4c_Dados.cods) == loc_cCods
TRY
    loc_oForm.BtnVisualizarClick()
    Reg("BtnVisualizarClick" + CHR(9) + "modo=" + ALLTRIM(loc_oForm.this_cModoAtual) + ;
        " ActivePage=" + TRANSFORM(loc_oForm.pgf_4c_Paginas.ActivePage) + ;
        " Descricao=[" + ALLTRIM(TRANSFORM(loc_oForm.pgf_4c_Paginas.Page2.txt_4c_Descrs.Value)) + "]")
    loc_oForm.BtnCancelarClick()
CATCH TO loEx
    Reg("BtnVisualizarClick" + CHR(9) + "ERRO: " + loEx.Message)
ENDTRY

*-- 3) EXCLUIR - percorre tudo e PARA na confirmacao (MsgConfirma = .F. em teste)
SELECT cursor_4c_Dados
LOCATE FOR ALLTRIM(cursor_4c_Dados.cods) == loc_cCods
TRY
    loc_oForm.BtnExcluirClick()
    Reg("BtnExcluirClick" + CHR(9) + "percorreu sem erro (parou na confirmacao)")
CATCH TO loEx
    Reg("BtnExcluirClick" + CHR(9) + "ERRO: " + loEx.Message + " (linha " + TRANSFORM(loEx.LineNo) + ")")
ENDTRY

*-- 4) CarregarPorCodigo direto com o cidchaves - o ponto que falhava
TRY
    IF loc_oBO.CarregarPorCodigo(loc_cChave)
        Reg("CarregarPorCodigo(cidchaves)" + CHR(9) + "OK -> cods=[" + ;
            ALLTRIM(loc_oBO.this_cCodigo) + "] descricao=[" + ALLTRIM(loc_oBO.this_cDescricao) + "]")
    ELSE
        Reg("CarregarPorCodigo(cidchaves)" + CHR(9) + "DEVOLVEU .F. <<<<")
    ENDIF
CATCH TO loEx
    Reg("CarregarPorCodigo(cidchaves)" + CHR(9) + "ERRO: " + loEx.Message)
ENDTRY

*-- 5) UPDATE e DELETE por cidchaves, compilados no servidor sem executar
loc_cSQL = "SET NOEXEC ON" + CHR(13) + CHR(10) + ;
           "UPDATE SigOpIns SET descrs = " + EscaparSQL("X") + ", mensas = " + EscaparSQL("X") + ;
           ", tipos = 1 WHERE cidchaves = " + EscaparSQL(loc_cChave) + CHR(13) + CHR(10) + ;
           "SET NOEXEC OFF"
loc_n = SQLEXEC(gnConnHandle, loc_cSQL)
Reg("UPDATE por cidchaves (NOEXEC)" + CHR(9) + TRANSFORM(loc_n) + ;
    IIF(loc_n < 0, " -> " + CapturarErroSQL(), " (compilou)"))

loc_cSQL = "SET NOEXEC ON" + CHR(13) + CHR(10) + ;
           "DELETE FROM SigOpIns WHERE cidchaves = " + EscaparSQL(loc_cChave) + CHR(13) + CHR(10) + ;
           "SET NOEXEC OFF"
loc_n = SQLEXEC(gnConnHandle, loc_cSQL)
Reg("DELETE por cidchaves (NOEXEC)" + CHR(9) + TRANSFORM(loc_n) + ;
    IIF(loc_n < 0, " -> " + CapturarErroSQL(), " (compilou)"))

*-- 6) quantas linhas o DELETE pegaria por cods x por cidchaves
Reg("ALCANCE DO DELETE" + CHR(9) + ;
    "por cods=[" + loc_cCods + "] -> " + TRANSFORM(ContarPor("cods", loc_cCods)) + " linha(s)" + ;
    "   por cidchaves -> " + TRANSFORM(ContarPor("cidchaves", loc_cChave)) + " linha(s)")

Reg("LINHAS EM SigOpIns (depois)" + CHR(9) + TRANSFORM(ContarLinhas()) + ;
    "  (antes=" + TRANSFORM(loc_nAntes) + ")")

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("DIALOGOS SUPRIMIDOS" + CHR(9) + ;
        LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 900))
ENDIF
Reg("FIM")
QUIT

FUNCTION ContarLinhas()
    LOCAL loc_n
    loc_n = -1
    IF USED("cursor_4c_Cnt")
        USE IN cursor_4c_Cnt
    ENDIF
    IF SQLEXEC(gnConnHandle, "SELECT COUNT(*) AS n FROM SigOpIns WITH (NOLOCK)", "cursor_4c_Cnt") > 0
        SELECT cursor_4c_Cnt
        loc_n = cursor_4c_Cnt.n
        USE IN cursor_4c_Cnt
    ENDIF
    RETURN loc_n
ENDFUNC

FUNCTION ContarPor(par_cCol, par_cVal)
    LOCAL loc_n
    loc_n = -1
    IF USED("cursor_4c_Cnt2")
        USE IN cursor_4c_Cnt2
    ENDIF
    IF SQLEXEC(gnConnHandle, "SELECT COUNT(*) AS n FROM SigOpIns WITH (NOLOCK) WHERE " + par_cCol + ;
               " = " + EscaparSQL(par_cVal), "cursor_4c_Cnt2") > 0
        SELECT cursor_4c_Cnt2
        loc_n = cursor_4c_Cnt2.n
        USE IN cursor_4c_Cnt2
    ENDIF
    RETURN loc_n
ENDFUNC

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC

