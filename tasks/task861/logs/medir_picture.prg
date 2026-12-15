SET SAFETY OFF
SET RESOURCE OFF
LOCAL loc_cLog, loc_oF, loc_oE
loc_cLog = "C:\4c\tasks\task861\logs\medir_picture.txt"
STRTOFILE("INICIO" + CHR(13) + CHR(10), loc_cLog)

loc_oF = CREATEOBJECT("Form")

*-- caso 1: Picture inexistente
TRY
    loc_oF.Picture = "C:\4c\tasks\task861\NAO_EXISTE_XYZ.jpg"
    STRTOFILE("CASO1 inexistente: SEM ERRO, Picture=[" + loc_oF.Picture + "]" + CHR(13) + CHR(10), loc_cLog, 1)
CATCH TO loc_oE
    STRTOFILE("CASO1 inexistente: ERRO -> " + loc_oE.Message + CHR(13) + CHR(10), loc_cLog, 1)
ENDTRY

*-- caso 2: Picture existente
TRY
    loc_oF.Picture = "C:\4c\Framework\imagens\fundo_cadastro.jpg"
    STRTOFILE("CASO2 existente: OK, Picture=[" + loc_oF.Picture + "]" + CHR(13) + CHR(10), loc_cLog, 1)
CATCH TO loc_oE
    STRTOFILE("CASO2 existente: ERRO -> " + loc_oE.Message + CHR(13) + CHR(10), loc_cLog, 1)
ENDTRY

STRTOFILE("FIM" + CHR(13) + CHR(10), loc_cLog, 1)
QUIT
