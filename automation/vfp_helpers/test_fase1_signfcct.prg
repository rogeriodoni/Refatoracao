*==============================================================================
* test_fase1_signfcct.prg - Probe da Fase 1 de SigNfcCtBO
* Compila o BO, instancia e confere as propriedades declaradas + o Init.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET CONSOLE OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\vfp_helpers\fase1_signfcct_dialogs.txt"

LOCAL loc_cRes, loc_cArq, loc_cErr, loc_oBO, loc_nI
loc_cRes = "C:\4c\automation\vfp_helpers\fase1_signfcct_resultado.txt"
loc_cArq = "C:\4c\projeto\app\classes\SigNfcCtBO.prg"
loc_cErr = "C:\4c\automation\vfp_helpers\fase1_signfcct_compile.err"

STRTOFILE("CK01 inicio" + CHR(13) + CHR(10), loc_cRes)

*-- Ambiente minimo (carga sob demanda)
CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()
STRTOFILE("CK02 ambiente ok" + CHR(13) + CHR(10), loc_cRes, 1)

*-- Apagar o .fxp antes de compilar, senao roda codigo velho
IF FILE("C:\4c\projeto\app\classes\SigNfcCtBO.fxp")
    DELETE FILE "C:\4c\projeto\app\classes\SigNfcCtBO.fxp"
ENDIF
IF FILE(loc_cErr)
    DELETE FILE (loc_cErr)
ENDIF

COMPILE (loc_cArq)
STRTOFILE("CK03 compile rodou" + CHR(13) + CHR(10), loc_cRes, 1)

IF FILE(loc_cErr)
    STRTOFILE("ERRO-COMPILACAO:" + CHR(13) + CHR(10) + FILETOSTR(loc_cErr) + CHR(13) + CHR(10), loc_cRes, 1)
ELSE
    STRTOFILE("COMPILE: sem .ERR" + CHR(13) + CHR(10), loc_cRes, 1)
ENDIF

STRTOFILE("FXP gerado: " + IIF(FILE("C:\4c\projeto\app\classes\SigNfcCtBO.fxp"), "SIM", "NAO") + CHR(13) + CHR(10), loc_cRes, 1)

*-- Instanciar
SET PROCEDURE TO C:\4c\projeto\app\classes\SigNfcCtBO.prg ADDITIVE
loc_oBO = .NULL.
TRY
    loc_oBO = CREATEOBJECT("SigNfcCtBO")
CATCH TO loc_oEx
    STRTOFILE("EXCECAO CREATEOBJECT: " + loc_oEx.Message + CHR(13) + CHR(10), loc_cRes, 1)
ENDTRY

STRTOFILE("VARTYPE(BO) = " + VARTYPE(loc_oBO) + CHR(13) + CHR(10), loc_cRes, 1)

IF VARTYPE(loc_oBO) = "O"
    STRTOFILE("--- propriedades esperadas ---" + CHR(13) + CHR(10), loc_cRes, 1)

    LOCAL ARRAY loc_aProps[29]
    loc_aProps[ 1] = "this_lParametrizado"
    loc_aProps[ 2] = "this_nIdConexao"
    loc_aProps[ 3] = "this_cUsuario"
    loc_aProps[ 4] = "this_lOnline"
    loc_aProps[ 5] = "this_cCnpjEmitente"
    loc_aProps[ 6] = "this_cSerie"
    loc_aProps[ 7] = "this_cNumeroNf"
    loc_aProps[ 8] = "this_cProtocolo"
    loc_aProps[ 9] = "this_cChaveAcesso"
    loc_aProps[10] = "this_cSituacao"
    loc_aProps[11] = "this_cDirFiscais"
    loc_aProps[12] = "this_cXmlConfig"
    loc_aProps[13] = "this_cPathArquivos"
    loc_aProps[14] = "this_cPathRejeitados"
    loc_aProps[15] = "this_cDataInicial"
    loc_aProps[16] = "this_cDataFinal"
    loc_aProps[17] = "this_cStatusNf"
    loc_aProps[18] = "this_cPathXml"
    loc_aProps[19] = "this_nQtdArquivos"
    loc_aProps[20] = "this_nRetorno"
    loc_aProps[21] = "this_nProcessados"
    loc_aProps[22] = "this_nComErro"
    loc_aProps[23] = "this_cUltimoErro"
    loc_aProps[24] = "this_lDarumaDisponivel"
    loc_aProps[25] = "this_cTabela"
    loc_aProps[26] = "this_cCampoChave"
    loc_aProps[27] = "this_cMensagemErro"
    loc_aProps[28] = "ResolverDirFiscais"
    loc_aProps[29] = "InicializarBuffers"

    FOR loc_nI = 1 TO ALEN(loc_aProps)
        STRTOFILE(PADR(loc_aProps[loc_nI], 26) + " = " + ;
            IIF(PEMSTATUS(loc_oBO, loc_aProps[loc_nI], 5), "OK", "AUSENTE") + CHR(13) + CHR(10), loc_cRes, 1)
    ENDFOR

    STRTOFILE("--- valores pos-Init ---" + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("this_cTabela          = [" + loc_oBO.this_cTabela + "]" + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("this_cCampoChave      = [" + loc_oBO.this_cCampoChave + "]" + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("LEN(this_cCnpjEmitente) = " + TRANSFORM(LEN(loc_oBO.this_cCnpjEmitente)) + " (esperado 14)" + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("LEN(this_cSerie)        = " + TRANSFORM(LEN(loc_oBO.this_cSerie)) + " (esperado 3)" + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("LEN(this_cNumeroNf)     = " + TRANSFORM(LEN(loc_oBO.this_cNumeroNf)) + " (esperado 9)" + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("LEN(this_cProtocolo)    = " + TRANSFORM(LEN(loc_oBO.this_cProtocolo)) + " (esperado 15)" + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("LEN(this_cChaveAcesso)  = " + TRANSFORM(LEN(loc_oBO.this_cChaveAcesso)) + " (esperado 44)" + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("LEN(this_cSituacao)     = " + TRANSFORM(LEN(loc_oBO.this_cSituacao)) + " (esperado 30)" + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("this_cDirFiscais      = [" + loc_oBO.this_cDirFiscais + "]" + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("this_cPathRejeitados  = [" + loc_oBO.this_cPathRejeitados + "]" + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("this_lDarumaDisponivel= " + TRANSFORM(loc_oBO.this_lDarumaDisponivel) + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("this_cMensagemErro    = [" + loc_oBO.this_cMensagemErro + "]" + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("this_nIdConexao       = " + TRANSFORM(loc_oBO.this_nIdConexao) + CHR(13) + CHR(10), loc_cRes, 1)
    STRTOFILE("this_cUsuario         = [" + loc_oBO.this_cUsuario + "]" + CHR(13) + CHR(10), loc_cRes, 1)

    *-- Escopo: DeclararFuncoesDaruma eh PROTECTED (2 = Protected)
    STRTOFILE("DeclararFuncoesDaruma PROTECTED = " + ;
        TRANSFORM(PEMSTATUS(loc_oBO, "DeclararFuncoesDaruma", 2)) + " (esperado .T.)" + CHR(13) + CHR(10), loc_cRes, 1)

    *-- Metodos de apoio chamaveis de FORA (regra #51)
    TRY
        STRTOFILE("ResolverDirFiscais() de fora = [" + loc_oBO.ResolverDirFiscais() + "]" + CHR(13) + CHR(10), loc_cRes, 1)
        STRTOFILE("InicializarBuffers() de fora = " + TRANSFORM(loc_oBO.InicializarBuffers()) + CHR(13) + CHR(10), loc_cRes, 1)
    CATCH TO loc_oEx2
        STRTOFILE("EXCECAO metodo de apoio: " + loc_oEx2.Message + CHR(13) + CHR(10), loc_cRes, 1)
    ENDTRY

    loc_oBO = .NULL.
ENDIF

STRTOFILE("CK99 fim" + CHR(13) + CHR(10), loc_cRes, 1)
QUIT
