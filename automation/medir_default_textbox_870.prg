SET SAFETY OFF
SET RESOURCE OFF
LOCAL loc_oF, loc_nH
loc_oF = CREATEOBJECT("Form")
loc_oF.AddObject("t1", "TextBox")
loc_oF.AddObject("o1", "OptionGroup")
loc_oF.AddObject("l1", "Label")
loc_nH = FCREATE("C:\4c\automation\medir_default_textbox_870.txt")
FPUTS(loc_nH, "TextBox FontName=[" + loc_oF.t1.FontName + "] FontSize=" + TRANSFORM(loc_oF.t1.FontSize))
FPUTS(loc_nH, "TextBox Margin=" + TRANSFORM(loc_oF.t1.Margin) + " SpecialEffect=" + TRANSFORM(loc_oF.t1.SpecialEffect))
FPUTS(loc_nH, "Label   FontName=[" + loc_oF.l1.FontName + "] FontSize=" + TRANSFORM(loc_oF.l1.FontSize))
FPUTS(loc_nH, "OptGrp  BackStyle=" + TRANSFORM(loc_oF.o1.BackStyle) + " BorderStyle=" + TRANSFORM(loc_oF.o1.BorderStyle) + " ButtonCount=" + TRANSFORM(loc_oF.o1.ButtonCount))
FPUTS(loc_nH, "OptGrp  TabIndex ok=" + TRANSFORM(PEMSTATUS(loc_oF.o1, "TabIndex", 5)) + " ForeColor ok=" + TRANSFORM(PEMSTATUS(loc_oF.o1, "ForeColor", 5)))
FPUTS(loc_nH, "OptBtn1 BackStyle ok=" + TRANSFORM(PEMSTATUS(loc_oF.o1.Buttons(1), "BackStyle", 5)) + " SpecialEffect ok=" + TRANSFORM(PEMSTATUS(loc_oF.o1.Buttons(1), "SpecialEffect", 5)) + " Themes ok=" + TRANSFORM(PEMSTATUS(loc_oF.o1.Buttons(1), "Themes", 5)))
*-- AutoSize em OptionButton criado por AddObject: eh no-op?
loc_oF.o1.ButtonCount = 2
WITH loc_oF.o1.Buttons(2)
    .AutoSize = .T.
    .Caption  = "% S/ Total"
ENDWITH
FPUTS(loc_nH, "OptBtn2 AutoSize=.T. -> Width=" + TRANSFORM(loc_oF.o1.Buttons(2).Width) + " Height=" + TRANSFORM(loc_oF.o1.Buttons(2).Height))
WITH loc_oF.o1.Buttons(1)
    .AutoSize = .F.
    .Caption  = "% S/ Total"
    .Width    = 69
    .Height   = 15
ENDWITH
FPUTS(loc_nH, "OptBtn1 AutoSize=.F.+69x15 -> Width=" + TRANSFORM(loc_oF.o1.Buttons(1).Width) + " Height=" + TRANSFORM(loc_oF.o1.Buttons(1).Height))
FCLOSE(loc_nH)
QUIT
