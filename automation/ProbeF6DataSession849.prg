* ProbeF6DataSession849.prg
* MEDE se um form DataSession=1 (FormBuscaAuxiliar) enxerga cursor criado
* dentro da datasession PRIVADA de um form DataSession=2 (FormSigIdVfn).
SET SAFETY OFF
SET RESOURCE OFF
SET CONSOLE OFF

LOCAL lcLog, loPai, loFilho
lcLog = "C:\4c\automation\_f6datasession.log"
STRTOFILE("=== MEDICAO DataSession 2 -> 1 ===" + CHR(13) + CHR(10), lcLog)

loPai = CREATEOBJECT("ProbeFormPrivado")
STRTOFILE("pai.DataSessionId = " + TRANSFORM(loPai.DataSessionId) + CHR(13) + CHR(10), lcLog, 1)
STRTOFILE("pai criou cursor, USED dentro do pai = " + TRANSFORM(loPai.VerUsado()) + CHR(13) + CHR(10), lcLog, 1)

loFilho = CREATEOBJECT("ProbeFormCompartilhado")
STRTOFILE("filho.DataSessionId = " + TRANSFORM(loFilho.DataSessionId) + CHR(13) + CHR(10), lcLog, 1)
STRTOFILE("USED do cursor do pai VISTO PELO FILHO = " + TRANSFORM(loFilho.VerUsado()) + CHR(13) + CHR(10), lcLog, 1)

STRTOFILE("USED no escopo raiz (sessao 1) = " + TRANSFORM(USED("cursor_4c_ProbeLkp")) + CHR(13) + CHR(10), lcLog, 1)
STRTOFILE("=== FIM ===" + CHR(13) + CHR(10), lcLog, 1)
QUIT

DEFINE CLASS ProbeFormPrivado AS Form
    DataSession = 2
    PROCEDURE Init()
        CREATE CURSOR cursor_4c_ProbeLkp (Cods C(10), Descs C(40))
        INSERT INTO cursor_4c_ProbeLkp (Cods, Descs) VALUES ("11101", "CAIXAS")
    ENDPROC
    PROCEDURE VerUsado()
        RETURN USED("cursor_4c_ProbeLkp")
    ENDPROC
ENDDEFINE

DEFINE CLASS ProbeFormCompartilhado AS Form
    PROCEDURE VerUsado()
        RETURN USED("cursor_4c_ProbeLkp")
    ENDPROC
ENDDEFINE
