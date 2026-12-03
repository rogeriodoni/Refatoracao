*==============================================================================
* ProvisionarBaseTesteSIGPREST.prg
*
* Cria a pasta basededados\ com alguns .DBF de teste para que a tela
* "Gerar Estrutura" (FormSIGPREST / SIGPRESTBO) tenha o que processar.
*
* POR QUE EXISTE: o legado SIGPREST.SCX fazia "Set Default To .\basededados\"
* e varria a base .DBF da aplicacao Fortyus, que sempre existia ao lado do
* executavel. No sistema novo os dados estao em SQL Server e essa pasta NAO
* veio no acervo (conferido em 2026-12-02: nao ha nenhuma pasta basededados\
* nem um unico .DBF em projeto\). Sem ela, o SET DEFAULT do BO dispara o erro
* 202 "Invalid path or file name." e nao ha como exercitar a tela.
*
* O caminho eh o MESMO que SIGPRESTBO.Init() monta:
*     gc_4c_CaminhoBase + "basededados\"  ->  projeto\app\start\basededados\
*
* Os .DBF aqui sao de TESTE (nomes TST*), nao sao dado de producao: servem
* so para a varredura ter arquivos com campos e tags de indice. Os dois
* arquivos que o proprio utilitario GRAVA (ArqDBF.DBF / ArqInd.DBF) sao
* ignorados pela varredura, como no legado.
*
* Uso:  vfp9.exe -T automation\ProvisionarBaseTesteSIGPREST.prg
* Para desfazer: apagar a pasta projeto\app\start\basededados\ inteira.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

LOCAL loc_cDir, loc_cRaiz, loc_cLog, loc_oErro

loc_cRaiz = FULLPATH(CURDIR())
loc_cDir  = "C:\4c\projeto\app\start\basededados\"
loc_cLog  = "C:\4c\automation\ProvisionarBaseTesteSIGPREST.txt"

STRTOFILE("Alvo: " + loc_cDir + CHR(13) + CHR(10), loc_cLog)

TRY
    IF !DIRECTORY(loc_cDir)
        MKDIR (loc_cDir)
        STRTOFILE("Pasta criada." + CHR(13) + CHR(10), loc_cLog, 1)
    ELSE
        STRTOFILE("Pasta ja existia." + CHR(13) + CHR(10), loc_cLog, 1)
    ENDIF

    SET DEFAULT TO (loc_cDir)

    *-- Um .DBF por tipo de campo que o AFIELDS() do BO precisa reportar
    *-- (C/N/D/L), com mais de uma tag para o bloco de indices ter o que ler.
    IF !FILE("TSTCLI.DBF")
        CREATE TABLE TSTCLI FREE (Cods C(6), Nomes C(40), Valors N(12,2), Datas D, Ativos L)
        INDEX ON Cods  TAG Cods
        INDEX ON Nomes TAG Nomes
        USE
        STRTOFILE("TSTCLI.DBF criado (5 campos, 2 tags)." + CHR(13) + CHR(10), loc_cLog, 1)
    ENDIF

    IF !FILE("TSTPRO.DBF")
        CREATE TABLE TSTPRO FREE (Prods C(10), Descs C(50), Qtds N(8,3))
        INDEX ON Prods TAG Prods
        USE
        STRTOFILE("TSTPRO.DBF criado (3 campos, 1 tag)." + CHR(13) + CHR(10), loc_cLog, 1)
    ENDIF

    CLOSE TABLES ALL
    STRTOFILE("OK" + CHR(13) + CHR(10), loc_cLog, 1)
CATCH TO loc_oErro
    STRTOFILE("ERRO: " + loc_oErro.Message + CHR(13) + CHR(10), loc_cLog, 1)
ENDTRY

*-- SET DEFAULT eh GLOBAL: repor sempre (mesmo motivo documentado em
*-- SIGPRESTBO.ExecutarProcessamento).
IF !EMPTY(loc_cRaiz) AND DIRECTORY(loc_cRaiz)
    SET DEFAULT TO (loc_cRaiz)
ENDIF

QUIT
