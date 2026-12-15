*-- Mede se SetFocus() num TextBox de form CRIADO mas NAO mostrado (sem Show())
*-- estoura excecao. Importa porque BtnCancelarClick chama SetFocus FORA de
*-- TRY/CATCH e um probe headless pendura no Program Error.
SET SAFETY OFF
SET RESOURCE OFF
LOCAL loc_cR, loc_oF, loc_oE
loc_cR = ""

loc_oF = CREATEOBJECT("FormMedirFoco")
loc_cR = loc_cR + "form criado VARTYPE=" + VARTYPE(loc_oF) + ;
    " Visible=" + TRANSFORM(loc_oF.Visible) + CHR(13) + CHR(10)

TRY
    loc_oF.txt1.SetFocus()
    loc_cR = loc_cR + "SetFocus SEM Show(): OK (sem excecao)" + CHR(13) + CHR(10)
CATCH TO loc_oE
    loc_cR = loc_cR + "SetFocus SEM Show(): EXCECAO " + TRANSFORM(loc_oE.ErrorNo) + ;
        " - " + loc_oE.Message + CHR(13) + CHR(10)
ENDTRY

*-- Controle: com o controle DESABILITADO (caminho que o guard do codigo evita)
TRY
    loc_oF.txt1.Enabled = .F.
    loc_oF.txt1.SetFocus()
    loc_cR = loc_cR + "SetFocus com Enabled=.F.: OK (sem excecao)" + CHR(13) + CHR(10)
CATCH TO loc_oE
    loc_cR = loc_cR + "SetFocus com Enabled=.F.: EXCECAO " + TRANSFORM(loc_oE.ErrorNo) + ;
        " - " + loc_oE.Message + CHR(13) + CHR(10)
ENDTRY

STRTOFILE(loc_cR, "C:\4c\automation\medir_setfocus_837.txt")
QUIT

DEFINE CLASS FormMedirFoco AS Form
    Height = 200
    Width  = 300
    ADD OBJECT txt1 AS TextBox WITH Top = 10, Left = 10, Value = ""
ENDDEFINE
