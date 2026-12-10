*==============================================================================
* ProbeErro414.prg - FormSigLcPes (Pesagem), erro ao clicar Confirmar
*
* O bug: SigLcPesBO.Inserir() so gerava cidchaves "se estivesse vazia" e nada
* limpava a property entre as linhas da grade, entao a 2a linha reusava a PK
* da 1a e o SQL Server recusava com "Violacao da restricao PRIMARY KEY
* 'sigcdpsi_cidchaves'".
*
* O banco eh PRODUCAO com usuarios ativos: o caminho de gravacao roda sob
* SET NOEXEC ON - o SQL Server compila/valida cada statement e NAO executa
* nenhum. Nada eh inserido, atualizado ou apagado.
*==============================================================================
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oBO, loc_cK1, loc_cK2, loc_cK3, loc_oForm, loc_oPg

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
SQLSETPROP(gnConnHandle, "QueryTimeOut", 30)
ON ERROR Reg("ERRO VFP: " + MESSAGE() + " / linha " + TRANSFORM(LINENO()))
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle))

*==============================================================================
* 1) O BO: tres Salvar() seguidos tem de produzir TRES chaves distintas
*==============================================================================
Reg("")
Reg("===== 1. CHAVE POR LINHA (SigLcPesBO)")
GarantirClasse("SigLcPesBO")
loc_oBO = CREATEOBJECT("SigLcPesBO")

Reg("  LimparDados sobrescrito no BO? " + ;
    IIF(PEMSTATUS(loc_oBO, "LimparDados", 5), "sim", "NAO <<<<"))

*-- a partir daqui NADA eh executado no servidor
SQLEXEC(gnConnHandle, "SET NOEXEC ON")
Reg("  SET NOEXEC ON" + CHR(9) + "nenhum statement sera executado daqui em diante")

loc_cK1 = Linha(loc_oBO, "AU 750", 10, 1)
loc_cK2 = Linha(loc_oBO, "036",    20, 2)
loc_cK3 = Linha(loc_oBO, "AU 750", 30, 3)

Reg("  chaves distintas? " + ;
    IIF(loc_cK1 != loc_cK2 AND loc_cK2 != loc_cK3 AND loc_cK1 != loc_cK3, ;
        "SIM - sem colisao de PK", "NAO - AINDA COLIDE <<<<"))

*-- LimparDados tem de zerar a entidade INTEIRA, nao so a chave
loc_oBO.NovoRegistro()
Reg("  apos NovoRegistro(): cidchaves=[" + ALLTRIM(loc_oBO.this_cCidchaves) + "]" + ;
    " cpros=[" + ALLTRIM(loc_oBO.this_cCpros) + "]" + ;
    " qtds=" + TRANSFORM(loc_oBO.this_nQtds) + ;
    " pesos=" + TRANSFORM(loc_oBO.this_nPesos) + ;
    "  -> " + IIF(EMPTY(loc_oBO.this_cCidchaves) AND EMPTY(loc_oBO.this_cCpros) ;
        AND loc_oBO.this_nQtds = 0 AND loc_oBO.this_nPesos = 0, "LIMPO", "SUJO <<<<"))

*==============================================================================
* 2) O form: Confirmar com DUAS linhas na grade
*==============================================================================
SQLEXEC(gnConnHandle, "SET NOEXEC OFF")
Reg("")
Reg("===== 2. CONFIRMAR COM 2 LINHAS (FormSigLcPes)")

GarantirClasse("FormSigLcPes")
loc_oForm = CREATEOBJECT("FormSigLcPes")
loc_oForm.WindowType = 0
loc_oForm.Show()
loc_oForm.BtnIncluirClick()
loc_oPg = loc_oForm.pgf_4c_Paginas.Page2
Reg("  modo=" + ALLTRIM(loc_oForm.this_cModoAtual) + ;
    "  grupo=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_CdGrupo.Value)) + "]" + ;
    "  conta=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_CdConta.Value)) + "]" + ;
    "  data=[" + TRANSFORM(loc_oPg.txt_4c_Datas.Value) + "]")

IF !USED("cursor_4c_Itens")
    Reg("  cursor_4c_Itens nao abriu - nao da para seguir")
ELSE
    *-- preenche os campos obrigatorios do cabecalho (leitura real, NOEXEC OFF)
    IF EMPTY(ALLTRIM(TRANSFORM(loc_oPg.txt_4c_CdGrupo.Value)))
        loc_oPg.txt_4c_CdGrupo.Value = PrimeiroCod("SELECT TOP 1 RTRIM(codigos) AS c FROM SigCdGcr WITH (NOLOCK) WHERE gerbals = 1 ORDER BY codigos")
    ENDIF
    IF EMPTY(ALLTRIM(TRANSFORM(loc_oPg.txt_4c_CdConta.Value)))
        loc_oPg.txt_4c_CdConta.Value = PrimeiroCod("SELECT TOP 1 RTRIM(iclis) AS c FROM SigCdCli WITH (NOLOCK) ORDER BY iclis")
    ENDIF
    IF EMPTY(loc_oPg.txt_4c_Datas.Value)
        loc_oPg.txt_4c_Datas.Value = DATE()
    ENDIF
    Reg("  cabecalho: grupo=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_CdGrupo.Value)) + "]" + ;
        " conta=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_CdConta.Value)) + "]" + ;
        " data=[" + TRANSFORM(loc_oPg.txt_4c_Datas.Value) + "]")

    *-- duas linhas, como na tela do erro414
    SELECT cursor_4c_Itens
    GO TOP
    IF EOF()
        APPEND BLANK
    ENDIF
    REPLACE cpros WITH "AU 750", qtds WITH 1, pesos WITH 10, obs WITH "LINHA 1" ;
        IN cursor_4c_Itens
    APPEND BLANK IN cursor_4c_Itens
    REPLACE cpros WITH "036", qtds WITH 2, pesos WITH 20, obs WITH "LINHA 2" ;
        IN cursor_4c_Itens
    Reg("  linhas na grade: " + TRANSFORM(Visiveis()))

    *-- Confirmar: TUDO sob NOEXEC, inclusive o BEGIN/COMMIT e o DELETE
    SQLEXEC(gnConnHandle, "SET NOEXEC ON")
    Reg("  SET NOEXEC ON" + CHR(9) + "o Confirmar abaixo NAO grava nada")
    TRY
        loc_oForm.BtnSalvarClick()
        Reg("  BtnSalvarClick" + CHR(9) + "executou SEM excecao")
    CATCH TO loEx
        Reg("  BtnSalvarClick" + CHR(9) + "EXCECAO: " + loEx.Message)
    ENDTRY
    SQLEXEC(gnConnHandle, "SET NOEXEC OFF")

    *-- prova que nada entrou (a sessao reservada nao pode ter itens)
    Reg("  SigCdPsi da sessao reservada (codigos=" + ;
        ALLTRIM(TRANSFORM(loc_oForm.this_nCodigoSessao)) + "): " + ;
        TRANSFORM(Contar("SELECT COUNT(*) AS n FROM SigCdPsi WITH (NOLOCK) WHERE codigos = " + ;
            ALLTRIM(TRANSFORM(loc_oForm.this_nCodigoSessao)) + ;
            " AND emps = " + CHR(39) + ALLTRIM(loc_oForm.this_cEmpsSessao) + CHR(39))) + ;
        " item(ns)  (tem de ser 0 - NOEXEC)")
    Reg("  SigCdPsc da sessao reservada: " + ;
        TRANSFORM(Contar("SELECT COUNT(*) AS n FROM SigCdPsc WITH (NOLOCK) WHERE codigos = " + ;
            ALLTRIM(TRANSFORM(loc_oForm.this_nCodigoSessao)) + ;
            " AND emps = " + CHR(39) + ALLTRIM(loc_oForm.this_cEmpsSessao) + CHR(39))) + ;
        " cabecalho(s)  (tem de ser 0 - NOEXEC)")
ENDIF

*==============================================================================
* 3) Linha com quantidade ZERO nao vira item (legado: "And (Qtds > 0)")
*==============================================================================
Reg("")
Reg("===== 3. LINHA COM QTDS = 0")
IF USED("cursor_4c_Itens")
    SELECT cursor_4c_Itens
    GO TOP
    REPLACE ALL qtds WITH 0 IN cursor_4c_Itens
    SQLEXEC(gnConnHandle, "SET NOEXEC ON")
    TRY
        loc_oForm.BtnSalvarClick()
        Reg("  Confirmar com todas as qtds=0 -> sem excecao" + ;
            " (esperado: aviso 'Informe ao menos um produto')")
    CATCH TO loEx
        Reg("  EXCECAO: " + loEx.Message)
    ENDTRY
    SQLEXEC(gnConnHandle, "SET NOEXEC OFF")
ENDIF

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("")
    Reg("DIALOGOS" + CHR(9) + LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 1200))
ELSE
    Reg("")
    Reg("DIALOGOS" + CHR(9) + "(nenhum)")
ENDIF
Reg("FIM")
QUIT

*------------------------------------------------------------------------------
FUNCTION Linha(par_oBO, par_cPro, par_nQtd, par_nSeq)
    LOCAL loc_lOk
    par_oBO.NovoRegistro()
    par_oBO.this_cEmps    = "001"
    par_oBO.this_nCodigos = 999999
    par_oBO.this_cCpros   = par_cPro
    par_oBO.this_nQtds    = par_nQtd
    par_oBO.this_cObs     = "PROBE414"
    par_oBO.this_cUsuars  = "PROBE"
    par_oBO.this_nPesos   = par_nQtd * 10
    par_oBO.this_cCunips  = "GR"
    loc_lOk = par_oBO.Salvar()
    Reg("  linha " + TRANSFORM(par_nSeq) + " cpros=[" + par_cPro + "]" + ;
        "  Salvar=" + IIF(loc_lOk, "OK", "FALHOU <<<<") + ;
        "  cidchaves=[" + ALLTRIM(par_oBO.this_cCidchaves) + "]")
    RETURN ALLTRIM(par_oBO.this_cCidchaves)
ENDFUNC

FUNCTION PrimeiroCod(par_cSQL)
    LOCAL loc_c
    loc_c = ""
    IF USED("cursor_4c_Probe")
        USE IN cursor_4c_Probe
    ENDIF
    IF SQLEXEC(gnConnHandle, par_cSQL, "cursor_4c_Probe") > 0
        IF !EOF("cursor_4c_Probe")
            loc_c = ALLTRIM(cursor_4c_Probe.c)
        ENDIF
        USE IN cursor_4c_Probe
    ENDIF
    RETURN loc_c
ENDFUNC

FUNCTION Contar(par_cSQL)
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
