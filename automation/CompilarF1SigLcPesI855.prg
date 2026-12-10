SET SAFETY OFF
SET RESOURCE OFF
LOCAL lcErr, lcPrg, lcFxp
lcPrg = "C:\4c\projeto\app\classes\SigLcPesIBO.prg"
lcFxp = "C:\4c\projeto\app\classes\SigLcPesIBO.fxp"
IF FILE(lcFxp)
    DELETE FILE (lcFxp)
ENDIF
COMPILE (lcPrg)
lcErr = "OK"
IF FILE("C:\4c\projeto\app\classes\SigLcPesIBO.err")
    lcErr = FILETOSTR("C:\4c\projeto\app\classes\SigLcPesIBO.err")
ENDIF
STRTOFILE("FXP=" + IIF(FILE(lcFxp), "SIM", "NAO") + CHR(13) + CHR(10) + "ERR=" + lcErr, "C:\4c\automation\res_f1_siglcpesi855.txt")
QUIT
