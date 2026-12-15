SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET CONSOLE OFF
LOCAL loc_cRes
loc_cRes = "C:\4c\automation\vfp_helpers\chk_dirfiscais.txt"
CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()
STRTOFILE("PEMSTATUS(go_4c_Sistema,'DirFiscais',5) = " + TRANSFORM(PEMSTATUS(go_4c_Sistema, "DirFiscais", 5)) + CHR(13)+CHR(10), loc_cRes)
STRTOFILE("TYPE = [" + TYPE("go_4c_Sistema.DirFiscais") + "]" + CHR(13)+CHR(10), loc_cRes, 1)
STRTOFILE("VALOR = [" + go_4c_Sistema.DirFiscais + "]" + CHR(13)+CHR(10), loc_cRes, 1)
STRTOFILE("goSistema.DirFiscais = [" + goSistema.DirFiscais + "]" + CHR(13)+CHR(10), loc_cRes, 1)
CD C:\4c\automation
STRTOFILE("--- apos CD para outro dir (desambigua fallback) ---" + CHR(13)+CHR(10), loc_cRes, 1)
SET PROCEDURE TO C:\4c\projeto\app\classes\SigNfcCtBO.prg ADDITIVE
LOCAL loc_oBO
loc_oBO = CREATEOBJECT("SigNfcCtBO")
STRTOFILE("CURDIR = [" + FULLPATH(CURDIR()) + "]" + CHR(13)+CHR(10), loc_cRes, 1)
STRTOFILE("BO.this_cDirFiscais = [" + loc_oBO.this_cDirFiscais + "]" + CHR(13)+CHR(10), loc_cRes, 1)
QUIT
