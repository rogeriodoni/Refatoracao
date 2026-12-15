*==============================================================================
* MedirAeventsBind865.prg - mede, no VFP9 desta maquina:
*   (a) qual forma de AEVENTS() funciona
*   (b) se BINDEVENT em TextBox posto por Column.AddObject + CurrentControl
*       realmente registra a ligacao
*   (c) se o handler ligado por BINDEVENT de fato DISPARA no evento
* Sem dependencia do projeto: classes locais.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

LOCAL lcOut, loForm, lnR, lnI, loCel, loErro
LOCAL ARRAY laEv[1]
lcOut = ""

PUBLIC gnDisparos
gnDisparos = 0

loForm = CREATEOBJECT("frmMedir")
loForm.AddObject("grdX", "Grid")
loForm.grdX.ColumnCount = 2
loForm.grdX.Column1.AddObject("txt_4c_CelConta", "txtMedir")
loForm.grdX.Column1.CurrentControl = "txt_4c_CelConta"
loForm.grdX.Column1.Sparse = .F.
loCel = loForm.grdX.Column1.txt_4c_CelConta

lcOut = lcOut + "BINDEVENT retorno=" + ;
    TRANSFORM(BINDEVENT(loCel, "KeyPress", loForm, "CelKeyPress")) + CHR(13) + CHR(10)

*-- (a) formas de AEVENTS
TRY
    lnR = AEVENTS(laEv, 0)
    lcOut = lcOut + "AEVENTS(a,0)=" + TRANSFORM(lnR) + ;
        " tipo=" + VARTYPE(lnR) + CHR(13) + CHR(10)
CATCH TO loErro
    lcOut = lcOut + "AEVENTS(a,0) ERRO=" + loErro.Message + CHR(13) + CHR(10)
ENDTRY

TRY
    lnR = AEVENTS(laEv, loCel, "KeyPress")
    lcOut = lcOut + "AEVENTS(a,obj,evt)=" + TRANSFORM(lnR) + CHR(13) + CHR(10)
CATCH TO loErro
    lcOut = lcOut + "AEVENTS(a,obj,evt) ERRO=" + loErro.Message + CHR(13) + CHR(10)
ENDTRY

TRY
    lnR = AEVENTS(laEv, loCel)
    lcOut = lcOut + "AEVENTS(a,obj)=" + TRANSFORM(lnR) + CHR(13) + CHR(10)
    IF VARTYPE(lnR) = "N" AND lnR > 0
        FOR lnI = 1 TO ALEN(laEv, 1)
            lcOut = lcOut + "   linha " + TRANSFORM(lnI) + ": evt=[" + ;
                TRANSFORM(laEv[lnI, 2]) + "] metodo=[" + ;
                TRANSFORM(laEv[lnI, 4]) + "]" + CHR(13) + CHR(10)
        ENDFOR
    ENDIF
CATCH TO loErro
    lcOut = lcOut + "AEVENTS(a,obj) ERRO=" + loErro.Message + CHR(13) + CHR(10)
ENDTRY

*-- (c) o handler DISPARA? RAISEEVENT simula o evento na origem
TRY
    RAISEEVENT(loCel, "KeyPress", 115, 0)
    lcOut = lcOut + "RAISEEVENT KeyPress -> disparos=" + ;
        TRANSFORM(gnDisparos) + CHR(13) + CHR(10)
CATCH TO loErro
    lcOut = lcOut + "RAISEEVENT ERRO=" + loErro.Message + CHR(13) + CHR(10)
ENDTRY

*-- ligar DUAS vezes o MESMO par: conta como uma ou duas?
BINDEVENT(loCel, "KeyPress", loForm, "CelKeyPress")
gnDisparos = 0
RAISEEVENT(loCel, "KeyPress", 115, 0)
lcOut = lcOut + "apos BINDEVENT repetido -> disparos=" + ;
    TRANSFORM(gnDisparos) + CHR(13) + CHR(10)

STRTOFILE(lcOut, "C:\4c\automation\_medir_aevents865.txt")
QUIT

DEFINE CLASS frmMedir AS Form
    PROCEDURE CelKeyPress(par_nKeyCode, par_nShiftAltCtrl)
        gnDisparos = gnDisparos + 1
    ENDPROC
ENDDEFINE

DEFINE CLASS txtMedir AS TextBox
    this_cPapel = "COD"
ENDDEFINE
