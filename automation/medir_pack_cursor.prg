*==============================================================================
* medir_pack_cursor.prg - mede o que o VFP9 faz com PACK / DELETE / RECCOUNT
* num cursor criado por CREATE CURSOR (que eh o caso de cursor_4c_Itens do
* FormSigLcPes). Serve para decidir o conserto do erro412
* ("Invalid operation for the cursor" em BtnLimparItensClick).
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
LOCAL loc_cOut
loc_cOut = "C:\4c\automation\_med_pack.txt"
STRTOFILE("", loc_cOut, 0)

CREATE CURSOR cTeste (noss N(6), produto C(10))
INSERT INTO cTeste VALUES (1, "AAA")
INSERT INTO cTeste VALUES (1, "BBB")
INSERT INTO cTeste VALUES (2, "CCC")

Reg("SET DELETED esta: " + SET("DELETED"))
Reg("RECCOUNT inicial = " + TRANSFORM(RECCOUNT("cTeste")))

*-- 1) DELETE funciona em cursor?
TRY
    SELECT cTeste
    GO TOP
    DELETE FOR noss = 1
    Reg("DELETE FOR          -> OK, marcados=" + TRANSFORM(RECCOUNT("cTeste")) + ;
        " registros no RECCOUNT (RECCOUNT conta EXCLUIDO)")
CATCH TO loE
    Reg("DELETE FOR          -> ERRO: " + loE.Message)
ENDTRY

*-- quantos VISIVEIS sobraram
LOCAL loc_nVis
loc_nVis = 0
SELECT cTeste
GO TOP
SCAN
    loc_nVis = loc_nVis + 1
ENDSCAN
Reg("   visiveis no SCAN   = " + TRANSFORM(loc_nVis) + "  (SET DELETED ON esconde os marcados)")

*-- 2) PACK funciona em cursor?
TRY
    SELECT cTeste
    PACK
    Reg("PACK                -> OK, RECCOUNT=" + TRANSFORM(RECCOUNT("cTeste")))
CATCH TO loE
    Reg("PACK                -> ERRO: [" + loE.Message + "]  (erro " + TRANSFORM(loE.ErrorNo) + ")")
ENDTRY

*-- 3) e com o cursor vindo de SELECT ... INTO CURSOR READWRITE?
SELECT * FROM cTeste INTO CURSOR cTeste2 READWRITE
TRY
    SELECT cTeste2
    PACK
    Reg("PACK (INTO CURSOR)  -> OK")
CATCH TO loE
    Reg("PACK (INTO CURSOR)  -> ERRO: [" + loE.Message + "]")
ENDTRY

*-- 4) alternativa sem PACK: recriar o cursor so com os visiveis
TRY
    SELECT * FROM cTeste INTO CURSOR cLimpo READWRITE
    Reg("recriar via SELECT  -> OK, RECCOUNT=" + TRANSFORM(RECCOUNT("cLimpo")) + ;
        "  (so os NAO excluidos entram)")
CATCH TO loE
    Reg("recriar via SELECT  -> ERRO: " + loE.Message)
ENDTRY

*-- 5) ZAP funciona em cursor? (para o caso "apagar TUDO")
TRY
    SELECT cTeste2
    ZAP
    Reg("ZAP                 -> OK, RECCOUNT=" + TRANSFORM(RECCOUNT("cTeste2")))
CATCH TO loE
    Reg("ZAP                 -> ERRO: [" + loE.Message + "]")
ENDTRY

*-- 6) APPEND BLANK depois do ZAP
TRY
    APPEND BLANK IN cTeste2
    Reg("APPEND BLANK pos-ZAP-> OK, RECCOUNT=" + TRANSFORM(RECCOUNT("cTeste2")))
CATCH TO loE
    Reg("APPEND BLANK pos-ZAP-> ERRO: " + loE.Message)
ENDTRY

Reg("FIM")
QUIT

PROCEDURE Reg(par_c)
    SET SAFETY OFF
    STRTOFILE(par_c + CHR(13) + CHR(10), "C:\4c\automation\_med_pack.txt", 1)
ENDPROC
