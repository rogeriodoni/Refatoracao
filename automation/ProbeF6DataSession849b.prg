* ProbeF6DataSession849b.prg
* Direcao INVERSA: form DataSession=1 (como FormBuscaAuxiliar) cria o cursor
* no proprio Init. O chamador DataSession=2 consegue ler esse cursor?
SET SAFETY OFF
SET RESOURCE OFF
SET CONSOLE OFF

LOCAL lcLog
lcLog = "C:\4c\automation\_f6datasession_b.log"
STRTOFILE("=== MEDICAO: filho DS=1 cria cursor, pai DS=2 le ===" + CHR(13) + CHR(10), lcLog)

PUBLIC gcLogProbe
gcLogProbe = lcLog

LOCAL loPai
loPai = CREATEOBJECT("ProbePaiPrivado")
loPai.Rodar()
STRTOFILE("=== FIM ===" + CHR(13) + CHR(10), lcLog, 1)
QUIT

DEFINE CLASS ProbePaiPrivado AS Form
    DataSession = 2
    PROCEDURE Rodar()
        LOCAL loFilho, lcTxt
        STRTOFILE("pai.DataSessionId = " + TRANSFORM(THIS.DataSessionId) + CHR(13) + CHR(10), gcLogProbe, 1)
        loFilho = CREATEOBJECT("ProbeFilhoCompartilhado")
        STRTOFILE("filho.DataSessionId = " + TRANSFORM(loFilho.DataSessionId) + CHR(13) + CHR(10), gcLogProbe, 1)
        STRTOFILE("USED visto DENTRO do filho = " + TRANSFORM(loFilho.VerUsado()) + CHR(13) + CHR(10), gcLogProbe, 1)
        STRTOFILE("USED visto pelo PAI (DS=2) = " + TRANSFORM(USED("cursor_4c_ProbeB")) + CHR(13) + CHR(10), gcLogProbe, 1)
        STRTOFILE("valor lido via property do filho = [" + loFilho.cValorCapturado + "]" + CHR(13) + CHR(10), gcLogProbe, 1)
    ENDPROC
ENDDEFINE

DEFINE CLASS ProbeFilhoCompartilhado AS Form
    cValorCapturado = ""
    PROCEDURE Init()
        CREATE CURSOR cursor_4c_ProbeB (Cods C(10), Descs C(40))
        INSERT INTO cursor_4c_ProbeB (Cods, Descs) VALUES ("11101", "CAIXAS")
        GO TOP
        THIS.cValorCapturado = ALLTRIM(cursor_4c_ProbeB.Cods) + "/" + ALLTRIM(cursor_4c_ProbeB.Descs)
    ENDPROC
    PROCEDURE VerUsado()
        RETURN USED("cursor_4c_ProbeB")
    ENDPROC
ENDDEFINE
