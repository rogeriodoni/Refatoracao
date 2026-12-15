SET SAFETY OFF
SET RESOURCE OFF
LOCAL loc_cOut, loF, loc_cFile, loc_nI
loc_cOut = ""

*-- Simula o LOAD do SCX legado SIGRELPF (task870).
*-- Ordem dos REGISTROS do SCX (SECAO 1 do dump), filhos DIRETOS do form,
*-- com o TabIndex literal aplicado LOGO APOS cada AddObject - que eh o que
*-- o VFP faz ao carregar o .scx (clamp por container).
loF = CREATEOBJECT("Form")

loF.AddObject("cntSombra", "Container")
loF.AddObject("Shape1", "Shape")
loF.AddObject("Cancela", "CommandButton")
loF.Cancela.TabIndex        = 23
loF.AddObject("getDatai", "TextBox")
loF.getDatai.TabIndex       = 2
loF.AddObject("getDataf", "TextBox")
loF.getDataf.TabIndex       = 4
loF.AddObject("Label2", "Label")
loF.Label2.TabIndex         = 1
loF.AddObject("Label1", "Label")
loF.Label1.TabIndex         = 3
loF.AddObject("lbl_empresa", "Label")
loF.lbl_empresa.TabIndex    = 5
loF.AddObject("getDsEmpresa", "TextBox")
loF.getDsEmpresa.TabIndex   = 7
loF.AddObject("Say8", "Label")
loF.Say8.TabIndex           = 11
loF.AddObject("get_ds_ggrupo", "TextBox")
loF.get_ds_ggrupo.TabIndex  = 13
loF.AddObject("get_cd_ggrupo", "TextBox")
loF.get_cd_ggrupo.TabIndex  = 12
loF.AddObject("getCdEmpresa", "TextBox")
loF.getCdEmpresa.TabIndex   = 6
loF.AddObject("getDmoeda", "TextBox")
loF.getDmoeda.TabIndex      = 10
loF.AddObject("Label6", "Label")
loF.Label6.TabIndex         = 8
loF.AddObject("getCmoeda", "TextBox")
loF.getCmoeda.TabIndex      = 9
loF.AddObject("Label3", "Label")
loF.Label3.TabIndex         = 20
loF.AddObject("Processa", "CommandButton")
loF.Processa.TabIndex       = 22
loF.AddObject("Opt_Ordem", "OptionGroup")
loF.Opt_Ordem.TabIndex      = 21
loF.AddObject("Say16", "Label")
loF.Say16.TabIndex          = 17
loF.AddObject("get_ds_sgrupo", "TextBox")
loF.get_ds_sgrupo.TabIndex  = 19
loF.AddObject("lbl_grupo", "Label")
loF.lbl_grupo.TabIndex      = 14
loF.AddObject("get_grupo_desc", "TextBox")
loF.get_grupo_desc.TabIndex = 16
loF.AddObject("get_grupo", "TextBox")
loF.get_grupo.TabIndex      = 15
loF.AddObject("get_cd_sgrupo", "TextBox")
loF.get_cd_sgrupo.TabIndex  = 18
loF.AddObject("cntAguarde", "Container")

loc_cOut = loc_cOut + "=== SIGRELPF: TabIndex EFETIVO apos o load do SCX ===" + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "ControlCount = " + TRANSFORM(loF.ControlCount) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "Shape tem TabIndex? = " + ;
           TRANSFORM(PEMSTATUS(loF.Shape1, "TabIndex", 5)) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + CHR(13) + CHR(10)

FOR loc_nI = 1 TO loF.ControlCount
    IF PEMSTATUS(loF.Controls(loc_nI), "TabIndex", 5)
        loc_cOut = loc_cOut + PADR(loF.Controls(loc_nI).Name, 18) + " = " + ;
                   TRANSFORM(loF.Controls(loc_nI).TabIndex) + CHR(13) + CHR(10)
    ELSE
        loc_cOut = loc_cOut + PADR(loF.Controls(loc_nI).Name, 18) + " = (sem TabIndex)" + CHR(13) + CHR(10)
    ENDIF
ENDFOR

loF = .NULL.

loc_cFile = "C:\4c\automation\medir_tabindex_870.txt"
STRTOFILE(loc_cOut, loc_cFile)
QUIT
