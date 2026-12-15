SET SAFETY OFF
SET RESOURCE OFF
LOCAL loc_cOut, loF, loc_cFile
loc_cOut = ""

*-- ====== PARTE A: simular o LOAD do SCX legado SIGMDVND ======
*-- Ordem dos REGISTROS do SCX (SECAO 1), filhos DIRETOS do form,
*-- com o TabIndex literal aplicado LOGO APOS cada AddObject (que eh
*-- o que o VFP faz ao carregar o .scx).
loF = CREATEOBJECT("Form")
loF.AddObject("cntSombra", "Container")
loF.AddObject("Shape1", "Shape")
loF.AddObject("Shape3", "Shape")
loF.AddObject("Shape4", "Shape")
loF.AddObject("Shape2", "Shape")
loF.AddObject("cntBotoes", "CommandGroup")
loF.cntBotoes.TabIndex  = 4
loF.AddObject("Say1", "Label")
loF.Say1.TabIndex       = 5
loF.AddObject("getDopes", "TextBox")
loF.getDopes.TabIndex   = 12
loF.AddObject("getEmps", "TextBox")
loF.getEmps.TabIndex    = 10
loF.AddObject("getNumes", "TextBox")
loF.getNumes.TabIndex   = 14
loF.AddObject("Label1", "Label")
loF.Label1.TabIndex     = 6
loF.AddObject("Label2", "Label")
loF.Label2.TabIndex     = 7
loF.AddObject("Label3", "Label")
loF.Label3.TabIndex     = 8
loF.AddObject("Label5", "Label")
loF.Label5.TabIndex     = 10
loF.AddObject("getVndAnt", "TextBox")
loF.getVndAnt.TabIndex  = 12
loF.AddObject("getVndNew", "TextBox")
loF.getVndNew.TabIndex  = 2
loF.AddObject("btnCarregar", "CommandButton")
loF.btnCarregar.TabIndex = 15

loc_cOut = loc_cOut + "=== PARTE A: TabIndex EFETIVO apos o load do SCX ===" + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "ControlCount   = " + TRANSFORM(loF.ControlCount) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "cntSombra      = " + TRANSFORM(loF.cntSombra.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "cntBotoes      = " + TRANSFORM(loF.cntBotoes.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "Say1           = " + TRANSFORM(loF.Say1.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "getDopes       = " + TRANSFORM(loF.getDopes.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "getEmps        = " + TRANSFORM(loF.getEmps.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "getNumes       = " + TRANSFORM(loF.getNumes.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "Label1         = " + TRANSFORM(loF.Label1.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "Label2         = " + TRANSFORM(loF.Label2.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "Label3         = " + TRANSFORM(loF.Label3.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "Label5         = " + TRANSFORM(loF.Label5.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "getVndAnt      = " + TRANSFORM(loF.getVndAnt.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "getVndNew      = " + TRANSFORM(loF.getVndNew.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "btnCarregar    = " + TRANSFORM(loF.btnCarregar.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "Shape tem TabIndex? = " + ;
           TRANSFORM(PEMSTATUS(loF.Shape1, "TabIndex", 5)) + CHR(13) + CHR(10)
loF = .NULL.

loc_cFile = "C:\4c\automation\medir_tabindex_859.txt"
STRTOFILE(loc_cOut, loc_cFile)
QUIT
