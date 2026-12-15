*==============================================================================
* medir_retorno.prg - Mede a CONVENCAO de retorno da DarumaFramework nesta
* maquina, usando SO funcoes de LEITURA (reg*Retornar* e rAvisoErro), para
* decidir qual codigo significa sucesso em regAlterarValor_Daruma.
*
* NAO chama nenhuma funcao de transmissao fiscal (t*).
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

LOCAL lcOut, lnRet, loErr, lcVal, lcCod, lcDes
lcOut = ""

TRY
    DECLARE Integer regAlterarValor_Daruma IN "DarumaFramework" ;
        String StrTagNFCe, String StrValorTagNFCe
    DECLARE Integer regRetornarValor_NFCe_Daruma IN "DarumaFramework" ;
        String StrTag, String @ StrValor
    DECLARE Integer rAvisoErro_NFCe_Daruma IN "DarumaFramework" ;
        String @ StrCodigo, String @ StrDescricao
    lcOut = lcOut + "DECLARES=OK" + CHR(13) + CHR(10)
CATCH TO loErr
    lcOut = lcOut + "DECLARES=ERRO: " + loErr.Message + CHR(13) + CHR(10)
ENDTRY

*-- (1) leitura de tag VALIDA
TRY
    lcVal = SPACE(100)
    lnRet = regRetornarValor_NFCe_Daruma("IDE\Serie", @lcVal)
    lcOut = lcOut + "LER_TAG_VALIDA ret=" + TRANSFORM(lnRet) + ;
        " valor=[" + ALLTRIM(lcVal) + "]" + CHR(13) + CHR(10)
CATCH TO loErr
    lcOut = lcOut + "LER_TAG_VALIDA=ERRO: " + loErr.Message + CHR(13) + CHR(10)
ENDTRY

*-- (2) leitura de tag INEXISTENTE
TRY
    lcVal = SPACE(100)
    lnRet = regRetornarValor_NFCe_Daruma("TAG\QueNaoExiste", @lcVal)
    lcOut = lcOut + "LER_TAG_INVALIDA ret=" + TRANSFORM(lnRet) + ;
        " valor=[" + ALLTRIM(lcVal) + "]" + CHR(13) + CHR(10)
CATCH TO loErr
    lcOut = lcOut + "LER_TAG_INVALIDA=ERRO: " + loErr.Message + CHR(13) + CHR(10)
ENDTRY

*-- (3) ultimo erro registrado pela biblioteca (eh o que o MostraErro do
*--     legado provavelmente consultava)
TRY
    lcCod = SPACE(10)
    lcDes = SPACE(300)
    lnRet = rAvisoErro_NFCe_Daruma(@lcCod, @lcDes)
    lcOut = lcOut + "AVISO_ERRO ret=" + TRANSFORM(lnRet) + ;
        " cod=[" + ALLTRIM(lcCod) + "] desc=[" + ALLTRIM(lcDes) + "]" + CHR(13) + CHR(10)
CATCH TO loErr
    lcOut = lcOut + "AVISO_ERRO=ERRO: " + loErr.Message + CHR(13) + CHR(10)
ENDTRY

*-- (4) a MESMA chamada que o legado faz (altera tag de configuracao). Ja foi
*--     executada pelo probe anterior e nao alterou XML nenhum em disco; aqui
*--     interessa so o codigo devolvido e o aviso de erro logo em seguida.
TRY
    lnRet = regAlterarValor_Daruma("NFCE\SepararCtgOfflineRejeitado", ".\bkp\")
    lcOut = lcOut + "ALTERAR_TAG ret=" + TRANSFORM(lnRet) + CHR(13) + CHR(10)
    lcCod = SPACE(10)
    lcDes = SPACE(300)
    lnRet = rAvisoErro_NFCe_Daruma(@lcCod, @lcDes)
    lcOut = lcOut + "ALTERAR_TAG_AVISO ret=" + TRANSFORM(lnRet) + ;
        " cod=[" + ALLTRIM(lcCod) + "] desc=[" + ALLTRIM(lcDes) + "]" + CHR(13) + CHR(10)
CATCH TO loErr
    lcOut = lcOut + "ALTERAR_TAG=ERRO: " + loErr.Message + CHR(13) + CHR(10)
ENDTRY

*-- (5) tag de ESCRITA invalida, para ver o codigo de falha
TRY
    lnRet = regAlterarValor_Daruma("TAG\QueNaoExisteMesmo", "x")
    lcOut = lcOut + "ALTERAR_TAG_INVALIDA ret=" + TRANSFORM(lnRet) + CHR(13) + CHR(10)
CATCH TO loErr
    lcOut = lcOut + "ALTERAR_TAG_INVALIDA=ERRO: " + loErr.Message + CHR(13) + CHR(10)
ENDTRY

lcOut = lcOut + "CWD=" + FULLPATH(CURDIR()) + CHR(13) + CHR(10)
lcOut = lcOut + "PATH=" + SET("PATH") + CHR(13) + CHR(10)

STRTOFILE(lcOut, "C:\4c\tasks\task861\logs\medir_retorno.txt")
QUIT
