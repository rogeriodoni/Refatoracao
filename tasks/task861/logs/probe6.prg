SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
LOCAL loc_cLog, loc_cArq, loc_nH
loc_cLog = "C:\4c\tasks\task861\logs\probe6.txt"
loc_cArq = "C:\4c\tasks\task861\logs\probe6_msg.txt"
STRTOFILE("A inicio" + CHR(13) + CHR(10), loc_cLog)

STRTOFILE("", loc_cArq)
STRTOFILE("B STRTOFILE vazio ok, FILE=" + TRANSFORM(FILE(loc_cArq)) + CHR(13) + CHR(10), loc_cLog, 1)

loc_nH = FOPEN(loc_cArq, 1)
STRTOFILE("C FOPEN handle=" + TRANSFORM(loc_nH) + CHR(13) + CHR(10), loc_cLog, 1)
IF loc_nH > 0
    =FSEEK(loc_nH, 0, 2)
    =FPUTS(loc_nH, "linha de teste")
    =FCLOSE(loc_nH)
    STRTOFILE("D FPUTS/FCLOSE ok" + CHR(13) + CHR(10), loc_cLog, 1)
ENDIF
STRTOFILE("E bytes=" + TRANSFORM(LEN(FILETOSTR(loc_cArq))) + CHR(13) + CHR(10), loc_cLog, 1)

STRTOFILE("F antes do ?" + CHR(13) + CHR(10), loc_cLog, 1)
? "SAIDA COM INTERROGACAO"
STRTOFILE("G depois do ?" + CHR(13) + CHR(10), loc_cLog, 1)

STRTOFILE("H TTOC=" + TTOC(DATETIME()) + CHR(13) + CHR(10), loc_cLog, 1)
STRTOFILE("FIM" + CHR(13) + CHR(10), loc_cLog, 1)
QUIT
