SET SAFETY OFF
SET RESOURCE OFF
LOCAL lcOut, loF, loG, loE
lcOut = ""
loF = CREATEOBJECT("Form")
loF.AddObject("g", "Grid")
loG = loF.g
lcOut = lcOut + "Grid.HighlightForeColor=" + TRANSFORM(loG.HighlightForeColor) + CHR(13) + CHR(10)
lcOut = lcOut + "Grid.HighlightBackColor=" + TRANSFORM(loG.HighlightBackColor) + CHR(13) + CHR(10)
lcOut = lcOut + "Grid.HighlightStyle=" + TRANSFORM(loG.HighlightStyle) + CHR(13) + CHR(10)
lcOut = lcOut + "Grid.Partition=" + TRANSFORM(loG.Partition) + CHR(13) + CHR(10)
lcOut = lcOut + "Grid.Panel(antes)=" + TRANSFORM(loG.Panel) + CHR(13) + CHR(10)
TRY
    loG.Panel = 1
    lcOut = lcOut + "Panel=1 OK -> " + TRANSFORM(loG.Panel) + CHR(13) + CHR(10)
CATCH TO loE
    lcOut = lcOut + "Panel=1 ERRO: " + loE.Message + CHR(13) + CHR(10)
ENDTRY
loF.AddObject("b", "CommandButton")
lcOut = lcOut + "CommandButton.PicturePosition=" + TRANSFORM(loF.b.PicturePosition) + CHR(13) + CHR(10)
lcOut = lcOut + "CommandButton.AutoSize=" + TRANSFORM(loF.b.AutoSize) + CHR(13) + CHR(10)
lcOut = lcOut + "CommandButton.Width/Height=" + TRANSFORM(loF.b.Width) + "x" + TRANSFORM(loF.b.Height) + CHR(13) + CHR(10)
STRTOFILE(lcOut, "C:\4c\automation\_medir_grid864.txt")
QUIT
