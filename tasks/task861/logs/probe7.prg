SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
LOCAL loc_cLog, loc_cA, loc_cB, loc_nH1, loc_nH2
loc_cLog = "C:\4c\tasks\task861\logs\probe7.txt"
loc_cA   = "C:\4c\tasks\task861\logs\probe7_a.txt"
loc_cB   = "C:\4c\tasks\task861\logs\probe7_b.txt"
STRTOFILE("INICIO" + CHR(13) + CHR(10), loc_cLog)

*-- T1: ambiente REAL carregado (como no pipeline), depois FOPEN
CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()
STRTOFILE("T1 ambiente carregado" + CHR(13) + CHR(10), loc_cLog, 1)

STRTOFILE("", loc_cA)
loc_nH1 = FOPEN(loc_cA, 1)
STRTOFILE("T2 FOPEN com ambiente real -> handle=" + TRANSFORM(loc_nH1) + CHR(13) + CHR(10), loc_cLog, 1)

*-- handle 0 eh VALIDO: escrever e fechar usando >= 0
IF loc_nH1 >= 0
    =FSEEK(loc_nH1, 0, 2)
    =FPUTS(loc_nH1, "escrito com handle " + TRANSFORM(loc_nH1))
    =FCLOSE(loc_nH1)
    STRTOFILE("T3 com >=0: escreveu e fechou; bytes=" + TRANSFORM(LEN(FILETOSTR(loc_cA))) + CHR(13) + CHR(10), loc_cLog, 1)
ELSE
    STRTOFILE("T3 FOPEN falhou de verdade" + CHR(13) + CHR(10), loc_cLog, 1)
ENDIF

*-- T4: FCREATE em arquivo novo tambem devolve 0?
IF FILE(loc_cB)
    ERASE (loc_cB)
ENDIF
loc_nH2 = FCREATE(loc_cB)
STRTOFILE("T4 FCREATE arquivo novo -> handle=" + TRANSFORM(loc_nH2) + CHR(13) + CHR(10), loc_cLog, 1)
IF loc_nH2 >= 0
    =FPUTS(loc_nH2, "via fcreate")
    =FCLOSE(loc_nH2)
    STRTOFILE("T5 bytes=" + TRANSFORM(LEN(FILETOSTR(loc_cB))) + CHR(13) + CHR(10), loc_cLog, 1)
ENDIF

STRTOFILE("FIM" + CHR(13) + CHR(10), loc_cLog, 1)
QUIT
