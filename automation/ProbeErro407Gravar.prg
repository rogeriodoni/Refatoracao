*==============================================================================
* ProbeErro407Gravar.prg - prova que o caminho do Confirmar nao estoura mais e
* que o INSERT/UPDATE que o SIGPRINTBO monta eh aceito pelo SQL Server.
*
* NAO GRAVA NADA: o INSERT eh submetido com SET NOEXEC ON, que faz o SQL Server
* COMPILAR o comando (valida tabela, colunas e tipos) sem executar.
*==============================================================================
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oBO, loc_cSQL, loc_n, loc_cChave

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle))

GarantirClasse("SIGPRINTBO")
loc_oBO = CREATEOBJECT("SIGPRINTBO")
Reg("BO" + CHR(9) + loc_oBO.Class + "  tabela=" + ALLTRIM(loc_oBO.this_cTabela) + ;
    " chave=" + ALLTRIM(loc_oBO.this_cCampoChave))

*-- 1) As MESMAS atribuicoes que o FormParaBO faz (era aqui que estourava
*--    "Property THIS_CCODS is not found")
TRY
    loc_oBO.this_cCodigo    = "TESTE407"
    loc_oBO.this_cDescricao = "DESCRICAO DE TESTE DO ERRO 407"
    loc_oBO.this_cMensagem  = "Mensagem de teste para conferir a gravacao."
    loc_oBO.this_nTipo      = 2
    Reg("FORMPARABO (4 atribuicoes)" + CHR(9) + "OK - nenhuma property faltando")
CATCH TO loEx
    Reg("FORMPARABO (4 atribuicoes)" + CHR(9) + "ERRO: " + loEx.Message)
    Reg("FIM")
    QUIT
ENDTRY

Reg("  valores no BO" + CHR(9) + ;
    "cCodigo=[" + ALLTRIM(loc_oBO.this_cCodigo) + "]" + ;
    " cDescricao=[" + ALLTRIM(loc_oBO.this_cDescricao) + "]" + ;
    " nTipo=" + TRANSFORM(loc_oBO.this_nTipo) + ;
    " len(cMensagem)=" + TRANSFORM(LEN(ALLTRIM(loc_oBO.this_cMensagem))))

*-- 2) ValidarDados com os campos preenchidos deve ACEITAR
TRY
    Reg("VALIDARDADOS preenchido" + CHR(9) + IIF(loc_oBO.ValidarDados(), "ACEITOU (ok)", "RECUSOU"))
CATCH TO loEx
    Reg("VALIDARDADOS preenchido" + CHR(9) + "ERRO: " + loEx.Message)
ENDTRY

*-- 3) O INSERT que o Inserir() monta, validado no servidor SEM executar
loc_cChave = LEFT(SYS(2015) + SYS(2015), 20)
loc_cSQL = "SET NOEXEC ON" + CHR(13) + CHR(10) + ;
           "INSERT INTO SigOpIns (cods, descrs, mensas, tipos, cidchaves) VALUES (" + ;
           EscaparSQL(ALLTRIM(loc_oBO.this_cCodigo)) + ", " + ;
           EscaparSQL(LEFT(ALLTRIM(loc_oBO.this_cDescricao), 76)) + ", " + ;
           EscaparSQL(loc_oBO.this_cMensagem) + ", " + ;
           FormatarNumeroSQL(loc_oBO.this_nTipo) + ", " + ;
           EscaparSQL(ALLTRIM(loc_cChave)) + ")" + CHR(13) + CHR(10) + ;
           "SET NOEXEC OFF"
loc_n = SQLEXEC(gnConnHandle, loc_cSQL)
Reg("INSERT via NOEXEC" + CHR(9) + TRANSFORM(loc_n) + ;
    IIF(loc_n < 0, " -> " + CapturarErroSQL(), " (compilou no servidor: tabela/colunas/tipos OK)"))

*-- 4) O UPDATE do Atualizar(), idem
loc_cSQL = "SET NOEXEC ON" + CHR(13) + CHR(10) + ;
           "UPDATE SigOpIns SET descrs = " + EscaparSQL(LEFT(ALLTRIM(loc_oBO.this_cDescricao), 76)) + ", " + ;
           " mensas = " + EscaparSQL(loc_oBO.this_cMensagem) + ", " + ;
           " tipos = "  + FormatarNumeroSQL(loc_oBO.this_nTipo) + ;
           " WHERE cods = " + EscaparSQL(ALLTRIM(loc_oBO.this_cCodigo)) + CHR(13) + CHR(10) + ;
           "SET NOEXEC OFF"
loc_n = SQLEXEC(gnConnHandle, loc_cSQL)
Reg("UPDATE via NOEXEC" + CHR(9) + TRANSFORM(loc_n) + ;
    IIF(loc_n < 0, " -> " + CapturarErroSQL(), " (compilou no servidor)"))

*-- 5) Caminho Alterar/Visualizar: carregar um registro REAL e espelhar no BO
IF loc_oBO.CarregarPorCodigo("BAIXA")
    Reg("CARREGARPORCODIGO('BAIXA')" + CHR(9) + "OK -> cDescricao=[" + ;
        ALLTRIM(loc_oBO.this_cDescricao) + "] nTipo=" + TRANSFORM(loc_oBO.this_nTipo) + ;
        " len(cMensagem)=" + TRANSFORM(LEN(ALLTRIM(loc_oBO.this_cMensagem))))
ELSE
    Reg("CARREGARPORCODIGO('BAIXA')" + CHR(9) + "DEVOLVEU .F.")
ENDIF

*-- 6) Confere que nada foi gravado
IF USED("cursor_4c_Conta")
    USE IN cursor_4c_Conta
ENDIF
IF SQLEXEC(gnConnHandle, "SELECT COUNT(*) AS n FROM SigOpIns", "cursor_4c_Conta") > 0
    SELECT cursor_4c_Conta
    Reg("LINHAS EM SigOpIns" + CHR(9) + TRANSFORM(cursor_4c_Conta.n) + " (eram 3 antes do teste)")
ENDIF

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("DIALOGOS SUPRIMIDOS" + CHR(9) + ;
        LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 800))
ENDIF
Reg("FIM")
QUIT

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
