*-- Mede: Hide() chamado DENTRO do Activate de um form MODAL devolve o Show()?
*-- E o objeto sobrevive (contrato de dialogo que entrega resultado)?
SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gcLogProbe
gcLogProbe = "C:\Users\roger\AppData\Local\Temp\probe824.txt"
=STRTOFILE("INICIO" + CHR(13) + CHR(10), gcLogProbe)

LOCAL loF

*-- CASO A: Hide() dentro do Activate (o ramo de FALHA de conexao)
loF = CREATEOBJECT("TesteHideNoActivate")
=STRTOFILE("A-ANTES-SHOW" + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Show()
=STRTOFILE("A-DEPOIS-SHOW vartype=" + VARTYPE(loF) + CHR(13) + CHR(10), gcLogProbe, 1)
=STRTOFILE("A-visible=" + TRANSFORM(loF.Visible) + " marca=" + TRANSFORM(loF.this_cMarca) + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Release()
=STRTOFILE("A-DEPOIS-RELEASE-OK" + CHR(13) + CHR(10), gcLogProbe, 1)

*-- CASO B: Hide() num metodo chamado de fora, depois do Show() (reabertura)
loF = CREATEOBJECT("TesteHideNoActivate")
loF.this_lSoFecharNoSegundo = .T.
=STRTOFILE("B-ANTES-SHOW1" + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Show()
=STRTOFILE("B-DEPOIS-SHOW1 ativou=" + TRANSFORM(loF.this_nAtivou) + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Show()
=STRTOFILE("B-DEPOIS-SHOW2 ativou=" + TRANSFORM(loF.this_nAtivou) + CHR(13) + CHR(10), gcLogProbe, 1)
loF.Release()
=STRTOFILE("B-FIM-OK" + CHR(13) + CHR(10), gcLogProbe, 1)

QUIT

DEFINE CLASS TesteHideNoActivate AS Form
    WindowType = 1
    Caption    = "Teste"
    this_nAtivou            = 0
    this_cMarca             = ""
    this_lSoFecharNoSegundo = .F.
    this_lJaFechou          = .F.

    PROCEDURE Activate()
        THIS.this_nAtivou = THIS.this_nAtivou + 1
        =STRTOFILE("   [Activate #" + TRANSFORM(THIS.this_nAtivou) + "]" + CHR(13) + CHR(10), gcLogProbe, 1)

        IF THIS.this_lJaFechou
            RETURN
        ENDIF

        IF THIS.this_lSoFecharNoSegundo AND THIS.this_nAtivou = 1
            *-- fecha mesmo assim, mas marca para o 2o Show() poder reentrar
            THIS.this_lJaFechou = .F.
        ENDIF

        =STRTOFILE("   [antes do Hide]" + CHR(13) + CHR(10), gcLogProbe, 1)
        THIS.Hide()
        =STRTOFILE("   [depois do Hide]" + CHR(13) + CHR(10), gcLogProbe, 1)
        THIS.this_cMarca = "PASSOU"
    ENDPROC
ENDDEFINE
