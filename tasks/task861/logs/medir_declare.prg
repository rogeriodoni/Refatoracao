*==============================================================================
* medir_declare.prg - Controle NEGATIVO: DECLARE de funcao numa DLL que NAO
* existe. Mede se o DECLARE falha no momento da declaracao ou so na CHAMADA.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

LOCAL lcOut, lnRet, loErr
lcOut = ""

TRY
    DECLARE Integer fNaoExisteNaoExiste IN "DllQueNaoExisteMesmo" Integer iX
    lcOut = lcOut + "DECLARE_DLL_INEXISTENTE=OK (nao estourou)" + CHR(13) + CHR(10)
CATCH TO loErr
    lcOut = lcOut + "DECLARE_DLL_INEXISTENTE=ERRO: " + loErr.Message + CHR(13) + CHR(10)
ENDTRY

TRY
    lnRet = fNaoExisteNaoExiste(1)
    lcOut = lcOut + "CHAMADA_DLL_INEXISTENTE=OK ret=" + TRANSFORM(lnRet) + CHR(13) + CHR(10)
CATCH TO loErr
    lcOut = lcOut + "CHAMADA_DLL_INEXISTENTE=ERRO: " + loErr.Message + CHR(13) + CHR(10)
ENDTRY

*-- Agora a DarumaFramework de verdade, com o CWD sem a DLL
TRY
    DECLARE Integer regAlterarValor_Daruma IN "DarumaFramework" ;
        String StrTagNFCe, String StrValorTagNFCe
    lcOut = lcOut + "DECLARE_DARUMA=OK" + CHR(13) + CHR(10)
CATCH TO loErr
    lcOut = lcOut + "DECLARE_DARUMA=ERRO: " + loErr.Message + CHR(13) + CHR(10)
ENDTRY

TRY
    lnRet = regAlterarValor_Daruma("NFCE\SepararCtgOfflineRejeitado", ".\bkp\")
    lcOut = lcOut + "CHAMADA_DARUMA=OK ret=" + TRANSFORM(lnRet) + CHR(13) + CHR(10)
CATCH TO loErr
    lcOut = lcOut + "CHAMADA_DARUMA=ERRO: " + loErr.Message + CHR(13) + CHR(10)
ENDTRY

lcOut = lcOut + "CWD=" + FULLPATH(CURDIR()) + CHR(13) + CHR(10)
lcOut = lcOut + "DLL_NO_CWD=" + IIF(FILE("DarumaFramework.dll"), "SIM", "NAO") + CHR(13) + CHR(10)

STRTOFILE(lcOut, "C:\4c\tasks\task861\logs\medir_declare.txt")
QUIT
