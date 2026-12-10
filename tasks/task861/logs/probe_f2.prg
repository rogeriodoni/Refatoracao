*==============================================================================
* probe_f2.prg - Probe FUNCIONAL dos metodos da Fase 2 do SigNfcCtBO
*
* Exercita de verdade CarregarConfiguracaoContingencia (os 3 ramos do legado),
* GarantirPastaRejeitados, ExecutarProcessamento e ObterResumoProcessamento.
* Grava checkpoint a cada passo: se o VFP pendurar, o ultimo CK em disco diz
* onde parou.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gnConnHandle
PUBLIC gc_4c_UsuarioLogado, go_4c_Sistema

LOCAL lcSaida, lcErro, lcBase, lcFiscal, lcScratch, loBO, lcRes, lcEsperado

lcBase    = "C:\4c\tasks\task861\logs\"
lcSaida   = lcBase + "probe_f2.txt"
lcErro    = lcBase + "probe_f2_erros.txt"
lcFiscal  = lcBase + "fiscal\"
lcScratch = lcBase + "scratch\"

gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = lcErro
gnConnHandle           = -1
gc_4c_UsuarioLogado    = "PROBE"

go_4c_Sistema = CREATEOBJECT("Empty")
ADDPROPERTY(go_4c_Sistema, "DirFiscais", lcFiscal)

IF !DIRECTORY(lcBase + "fiscal")
    MD (lcBase + "fiscal")
ENDIF
IF !DIRECTORY(lcBase + "scratch")
    MD (lcBase + "scratch")
ENDIF

STRTOFILE("CK01 ambiente" + CHR(13) + CHR(10), lcSaida)

SET PROCEDURE TO C:\4c\projeto\app\utils\functions.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\utils\messages.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\businessbase.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\SigNfcCtBO.prg ADDITIVE

STRTOFILE("CK02 procedures carregadas" + CHR(13) + CHR(10), lcSaida, 1)

loBO = CREATEOBJECT("SigNfcCtBO")
STRTOFILE("CK03 VARTYPE(loBO)=" + VARTYPE(loBO) + CHR(13) + CHR(10), lcSaida, 1)

IF VARTYPE(loBO) = "O"
    STRTOFILE("CK04 DarumaDisponivel=" + TRANSFORM(loBO.this_lDarumaDisponivel) + ;
        " | DirFiscais=[" + loBO.this_cDirFiscais + "]" + ;
        " | PathRejeitados=[" + loBO.this_cPathRejeitados + "]" + CHR(13) + CHR(10), lcSaida, 1)

    *-- RAMO 1: sem darumaframework.xml -> fallback DirFiscais + *.CTG
    IF FILE(lcFiscal + "darumaframework.xml")
        ERASE (lcFiscal + "darumaframework.xml")
    ENDIF
    lcRes     = TRANSFORM(loBO.CarregarConfiguracaoContingencia())
    lcEsperado = lcFiscal + "*.CTG"
    STRTOFILE("CK05 ramo SEM XML ret=" + lcRes + ;
        " path=[" + loBO.this_cPathArquivos + "]" + ;
        " OK=" + IIF(loBO.this_cPathArquivos == lcEsperado, "SIM", "NAO") + CHR(13) + CHR(10), lcSaida, 1)

    *-- RAMO 2: tag RELATIVA -> DirFiscais + resto + *.CTG (Substr(...,3))
    STRTOFILE("<Configuracao><NFCE><PathArquivosCtgOffline>.\ctg\</PathArquivosCtgOffline>" + ;
        "</NFCE></Configuracao>", lcFiscal + "darumaframework.xml")
    lcRes      = TRANSFORM(loBO.CarregarConfiguracaoContingencia())
    lcEsperado = lcFiscal + "ctg\*.CTG"
    STRTOFILE("CK06 ramo RELATIVO ret=" + lcRes + ;
        " path=[" + loBO.this_cPathArquivos + "]" + ;
        " OK=" + IIF(loBO.this_cPathArquivos == lcEsperado, "SIM", "NAO") + CHR(13) + CHR(10), lcSaida, 1)

    *-- RAMO 3: tag ABSOLUTA -> usada AS-IS, sem acrescentar *.CTG
    STRTOFILE("<Configuracao><NFCE><PathArquivosCtgOffline>C:\fiscal\nfce\*.CTG" + ;
        "</PathArquivosCtgOffline></NFCE></Configuracao>", lcFiscal + "darumaframework.xml")
    lcRes      = TRANSFORM(loBO.CarregarConfiguracaoContingencia())
    lcEsperado = "C:\fiscal\nfce\*.CTG"
    STRTOFILE("CK07 ramo ABSOLUTO ret=" + lcRes + ;
        " path=[" + loBO.this_cPathArquivos + "]" + ;
        " OK=" + IIF(loBO.this_cPathArquivos == lcEsperado, "SIM", "NAO") + CHR(13) + CHR(10), lcSaida, 1)

    *-- GarantirPastaRejeitados: a pasta .\bkp eh RELATIVA ao diretorio corrente
    CD (lcScratch)
    IF DIRECTORY(".\bkp")
        RD ('.\bkp')
    ENDIF
    lcRes = TRANSFORM(loBO.GarantirPastaRejeitados())
    STRTOFILE("CK08 GarantirPastaRejeitados ret=" + lcRes + ;
        " bkp_criada=" + IIF(DIRECTORY(".\bkp"), "SIM", "NAO") + CHR(13) + CHR(10), lcSaida, 1)

    *-- ExecutarProcessamento: com a biblioteca ausente tem de RECUSAR (.F.)
    *-- e reportar - o arquivo de erro do modo teste prova o report.
    lcRes = TRANSFORM(loBO.ExecutarProcessamento())
    STRTOFILE("CK09 ExecutarProcessamento ret=" + lcRes + ;
        " QtdArq=" + TRANSFORM(loBO.this_nQtdArquivos) + ;
        " Proc=" + TRANSFORM(loBO.this_nProcessados) + ;
        " Erro=" + TRANSFORM(loBO.this_nComErro) + CHR(13) + CHR(10), lcSaida, 1)

    *-- ADIR de verdade: dois arquivos .CTG no diretorio fiscal
    STRTOFILE("doc1", lcFiscal + "TESTE1.CTG")
    STRTOFILE("doc2", lcFiscal + "TESTE2.CTG")
    IF FILE(lcFiscal + "darumaframework.xml")
        ERASE (lcFiscal + "darumaframework.xml")
    ENDIF
    lcRes = TRANSFORM(loBO.CarregarConfiguracaoContingencia())
    LOCAL ARRAY laArq[1]
    STRTOFILE("CK10 ADIR sobre [" + loBO.this_cPathArquivos + "] = " + ;
        TRANSFORM(ADIR(laArq, loBO.this_cPathArquivos)) + " arquivo(s)" + CHR(13) + CHR(10), lcSaida, 1)

    STRTOFILE("CK11 Resumo:" + CHR(13) + CHR(10) + loBO.ObterResumoProcessamento() + CHR(13) + CHR(10), lcSaida, 1)
    STRTOFILE("CK12 MsgBibliotecaAusente:" + CHR(13) + CHR(10) + ;
        loBO.ObterMensagemBibliotecaAusente() + CHR(13) + CHR(10), lcSaida, 1)
    STRTOFILE("CK13 RelatarRetornoDaruma ret=" + ;
        TRANSFORM(loBO.RelatarRetornoDaruma("probe", 42)) + CHR(13) + CHR(10), lcSaida, 1)

    loBO = .NULL.
ENDIF

STRTOFILE("CK99 FIM" + CHR(13) + CHR(10), lcSaida, 1)
QUIT
