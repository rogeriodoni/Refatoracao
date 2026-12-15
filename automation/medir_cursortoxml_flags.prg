SET SAFETY OFF
SET RESOURCE OFF
LOCAL loc_cOut, loc_cX, loc_nI, loc_aF
loc_cOut = "C:\4c\automation\tmp853\med2_853.txt"
ON ERROR STRTOFILE("ERRO VFP: " + MESSAGE() + " / linha " + TRANSFORM(LINENO()), loc_cOut, 1)
STRTOFILE("SMOKE_OK" + CHR(13) + CHR(10), loc_cOut, 0)

CREATE CURSOR cursor_4c_Niveis (Marcas N(1), Cods C(2), Descs C(20), cidchaves C(20), pkchaves C(20))
INSERT INTO cursor_4c_Niveis VALUES (1, "01", "NIVEL UM",   "K1", SPACE(20))
INSERT INTO cursor_4c_Niveis VALUES (0, "02", "NIVEL DOIS", "K2", SPACE(20))
INSERT INTO cursor_4c_Niveis VALUES (1, "03", "NIVEL TRES", "K3", SPACE(20))

*-- Varredura de nFlags x nRecords, com e sem cSchemaName
LOCAL loc_aFlags, loc_nJ
DIMENSION loc_aFlags[4]
loc_aFlags[1] = 0
loc_aFlags[2] = 512
loc_aFlags[3] = 1
loc_aFlags[4] = 8

FOR loc_nJ = 1 TO 4
    FOR loc_nI = 0 TO 1
        loc_cX = ""
        TRY
            SELECT cursor_4c_Niveis
            GO TOP
            CURSORTOXML("cursor_4c_Niveis", "loc_cX", 1, loc_aFlags[loc_nJ], loc_nI, "SchNiveis")
            STRTOFILE("flags=" + TRANSFORM(loc_aFlags[loc_nJ]) + " recs=" + TRANSFORM(loc_nI) + ;
                " len=" + TRANSFORM(LEN(loc_cX)) + ;
                " linhas=" + TRANSFORM(OCCURS("cidchaves", loc_cX)) + ;
                " schema=" + IIF("schema" $ LOWER(loc_cX), "SIM", "NAO") + CHR(13) + CHR(10), loc_cOut, 1)
        CATCH TO loc_oE
            STRTOFILE("flags=" + TRANSFORM(loc_aFlags[loc_nJ]) + " recs=" + TRANSFORM(loc_nI) + ;
                " EXCECAO: " + loc_oE.Message + CHR(13) + CHR(10), loc_cOut, 1)
        ENDTRY
    ENDFOR
ENDFOR

*-- XML completo de flags=0 recs=0 com schema
loc_cX = ""
SELECT cursor_4c_Niveis
GO TOP
CURSORTOXML("cursor_4c_Niveis", "loc_cX", 1, 0, 0, "SchNiveis")
STRTOFILE(CHR(13) + CHR(10) + "=== XML (1,0,0,SchNiveis) ===" + CHR(13) + CHR(10) + loc_cX + CHR(13) + CHR(10), loc_cOut, 1)

*-- round trip
TRY
    XMLTOCURSOR(loc_cX, "cVolta", 0)
    SELECT cVolta
    STRTOFILE(CHR(13) + CHR(10) + "VOLTA: RECCOUNT=" + TRANSFORM(RECCOUNT("cVolta")) + ;
        " FCOUNT=" + TRANSFORM(FCOUNT("cVolta")) + ;
        " tMarcas=" + VARTYPE(cVolta.Marcas) + " tCods=" + VARTYPE(cVolta.Cods) + ;
        " cods1=[" + TRANSFORM(cVolta.Cods) + "]" + CHR(13) + CHR(10), loc_cOut, 1)
CATCH TO loc_oE
    STRTOFILE("VOLTA EXCECAO: " + loc_oE.Message + CHR(13) + CHR(10), loc_cOut, 1)
ENDTRY

*-- mesmo teste via o wrapper fXmlToCursor do projeto
SET PATH TO C:\4c\projeto\app\utils
TRY
    LOCAL loc_nR
    loc_nR = fXmlToCursor(loc_cX, "cVolta2", .F.)
    STRTOFILE("WRAPPER: ret=" + TRANSFORM(loc_nR) + " RECCOUNT=" + TRANSFORM(RECCOUNT("cVolta2")) + ;
        " tMarcas=" + VARTYPE(cVolta2.Marcas) + " tCods=" + VARTYPE(cVolta2.Cods) + ;
        " cods1=[" + TRANSFORM(cVolta2.Cods) + "]" + CHR(13) + CHR(10), loc_cOut, 1)
CATCH TO loc_oE
    STRTOFILE("WRAPPER EXCECAO: " + loc_oE.Message + CHR(13) + CHR(10), loc_cOut, 1)
ENDTRY

STRTOFILE("FIM" + CHR(13) + CHR(10), loc_cOut, 1)
QUIT
