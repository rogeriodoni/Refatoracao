SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
PUBLIC lcLog
lcLog = "C:" + CHR(92) + "4c" + CHR(92) + "automation" + CHR(92) + "probe_gridfont_width.log"
ON ERROR STRTOFILE("ERRO VFP SOLTO: " + MESSAGE(), lcLog, 1)
= STRTOFILE("SMOKE_OK" + CHR(13)+CHR(10), lcLog)

CREATE CURSOR cur_teste (cods C(2), descs C(20))
INSERT INTO cur_teste VALUES ("01", "PRATELEIRA")

LOCAL loF, loG
loF = CREATEOBJECT("Form")
loF.AddObject("grd", "Grid")
loG = loF.grd
loG.ColumnCount  = 2
loG.RecordSource = "cur_teste"
loG.Column1.ControlSource = "cur_teste.cods"
loG.Column2.ControlSource = "cur_teste.descs"
loG.Column1.Width = 80
loG.Column2.Width = 150
= STRTOFILE("apos Width         : C1=" + TRANSFORM(loG.Column1.Width) + " C2=" + TRANSFORM(loG.Column2.Width) + CHR(13)+CHR(10), lcLog, 1)

*-- FormatarGridLista faz exatamente isto
loG.FontName = "Tahoma"
loG.FontSize = 8
= STRTOFILE("apos Grid.FontName : C1=" + TRANSFORM(loG.Column1.Width) + " C2=" + TRANSFORM(loG.Column2.Width) + CHR(13)+CHR(10), lcLog, 1)

*-- e tambem o SetAll por Column (variante usada por outros forms)
loG.SetAll("FontName", "Tahoma", "Column")
loG.SetAll("FontSize", 8, "Column")
= STRTOFILE("apos SetAll Column : C1=" + TRANSFORM(loG.Column1.Width) + " C2=" + TRANSFORM(loG.Column2.Width) + CHR(13)+CHR(10), lcLog, 1)

USE IN cur_teste
QUIT
