SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\tasks\task861\logs\probe8_msg.txt"

LOCAL loc_cLog
loc_cLog = "C:\4c\tasks\task861\logs\probe8.txt"
STRTOFILE("INICIO" + CHR(13) + CHR(10), loc_cLog)

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()
GarantirClasse("FormSigNfcCt")

*-- S01: o canal de captura funciona agora?
MsgErro("SONDA_CANAL", "Sonda")
STRTOFILE("S01 canal: bytes=" + TRANSFORM(LEN(FILETOSTR(gc_4c_ArquivoErroTeste))) + CHR(13) + CHR(10), loc_cLog, 1)

LOCAL loc_oForm, loc_nAntes, loc_nDepois
loc_oForm = CREATEOBJECT("FormSigNfcCt")
STRTOFILE("S02 form VARTYPE=" + VARTYPE(loc_oForm) + CHR(13) + CHR(10), loc_cLog, 1)

*-- S03: handler DIRETO (como o TesteAutomatico chama)
loc_nAntes  = LEN(FILETOSTR(gc_4c_ArquivoErroTeste))
loc_oForm.BtnProcessarClick()
loc_nDepois = LEN(FILETOSTR(gc_4c_ArquivoErroTeste))
STRTOFILE("S03 BtnProcessarClick DIRETO: reportou=" + TRANSFORM(loc_nDepois > loc_nAntes) + ;
    " | Processando=" + TRANSFORM(loc_oForm.this_lProcessando) + CHR(13) + CHR(10), loc_cLog, 1)

*-- S04: RAISEEVENT - como o VFP sinaliza o evento de verdade (BINDEVENT)
loc_nAntes  = LEN(FILETOSTR(gc_4c_ArquivoErroTeste))
RAISEEVENT(loc_oForm.cmd_4c_OK, "Click")
loc_nDepois = LEN(FILETOSTR(gc_4c_ArquivoErroTeste))
STRTOFILE("S04 RAISEEVENT cmd_4c_OK Click: delegou=" + TRANSFORM(loc_nDepois > loc_nAntes) + CHR(13) + CHR(10), loc_cLog, 1)

*-- S05: chamada programatica do metodo Click
loc_nAntes  = LEN(FILETOSTR(gc_4c_ArquivoErroTeste))
loc_oForm.cmd_4c_OK.Click()
loc_nDepois = LEN(FILETOSTR(gc_4c_ArquivoErroTeste))
STRTOFILE("S05 cmd_4c_OK.Click() programatico: delegou=" + TRANSFORM(loc_nDepois > loc_nAntes) + CHR(13) + CHR(10), loc_cLog, 1)

*-- S06: guarda de reentrancia nao travou ligada
STRTOFILE("S06 Processando final=" + TRANSFORM(loc_oForm.this_lProcessando) + CHR(13) + CHR(10), loc_cLog, 1)

STRTOFILE("FIM" + CHR(13) + CHR(10), loc_cLog, 1)
QUIT
