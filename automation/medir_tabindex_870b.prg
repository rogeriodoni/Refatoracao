SET SAFETY OFF
SET RESOURCE OFF
LOCAL loc_cOut, loF, loc_cFile, loc_nI
loc_cOut = ""

*-- PARTE B: TODOS os AddObject primeiro, e so DEPOIS o passe de TabIndex
*-- em ordem ASCENDENTE do literal do SCX (1..23). Mede se a permutacao
*-- completa que o SCX grava eh ALCANCAVEL, ou se o VFP a deforma.
loF = CREATEOBJECT("Form")

*-- ordem de criacao = a do MIGRADO (cabecalho, moldura, botoes, campos, aguarde)
loF.AddObject("cntSombra", "Container")
loF.AddObject("Shape1", "Shape")
loF.AddObject("Processa", "CommandButton")
loF.AddObject("Cancela", "CommandButton")
loF.AddObject("Label2", "Label")
loF.AddObject("getDatai", "TextBox")
loF.AddObject("Label1", "Label")
loF.AddObject("getDataf", "TextBox")
loF.AddObject("lbl_empresa", "Label")
loF.AddObject("getCdEmpresa", "TextBox")
loF.AddObject("getDsEmpresa", "TextBox")
loF.AddObject("Label6", "Label")
loF.AddObject("getCmoeda", "TextBox")
loF.AddObject("getDmoeda", "TextBox")
loF.AddObject("Say8", "Label")
loF.AddObject("get_cd_ggrupo", "TextBox")
loF.AddObject("get_ds_ggrupo", "TextBox")
loF.AddObject("lbl_grupo", "Label")
loF.AddObject("get_grupo", "TextBox")
loF.AddObject("get_grupo_desc", "TextBox")
loF.AddObject("Say16", "Label")
loF.AddObject("get_cd_sgrupo", "TextBox")
loF.AddObject("get_ds_sgrupo", "TextBox")
loF.AddObject("Label3", "Label")
loF.AddObject("Opt_Ordem", "OptionGroup")
loF.AddObject("cntAguarde", "Container")

*-- passe ascendente pelo literal do SCX
loF.Label2.TabIndex         = 1
loF.getDatai.TabIndex       = 2
loF.Label1.TabIndex         = 3
loF.getDataf.TabIndex       = 4
loF.lbl_empresa.TabIndex    = 5
loF.getCdEmpresa.TabIndex   = 6
loF.getDsEmpresa.TabIndex   = 7
loF.Label6.TabIndex         = 8
loF.getCmoeda.TabIndex      = 9
loF.getDmoeda.TabIndex      = 10
loF.Say8.TabIndex           = 11
loF.get_cd_ggrupo.TabIndex  = 12
loF.get_ds_ggrupo.TabIndex  = 13
loF.lbl_grupo.TabIndex      = 14
loF.get_grupo.TabIndex      = 15
loF.get_grupo_desc.TabIndex = 16
loF.Say16.TabIndex          = 17
loF.get_cd_sgrupo.TabIndex  = 18
loF.get_ds_sgrupo.TabIndex  = 19
loF.Label3.TabIndex         = 20
loF.Opt_Ordem.TabIndex      = 21
loF.Processa.TabIndex       = 22
loF.Cancela.TabIndex        = 23

loc_cOut = loc_cOut + "=== PARTE B: passe ASCENDENTE apos todos os AddObject ===" + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "ControlCount = " + TRANSFORM(loF.ControlCount) + CHR(13) + CHR(10) + CHR(13) + CHR(10)
FOR loc_nI = 1 TO loF.ControlCount
    IF PEMSTATUS(loF.Controls(loc_nI), "TabIndex", 5)
        loc_cOut = loc_cOut + PADR(loF.Controls(loc_nI).Name, 18) + " = " + ;
                   TRANSFORM(loF.Controls(loc_nI).TabIndex) + CHR(13) + CHR(10)
    ENDIF
ENDFOR

*-- PARTE C: so os FOCALIZAVEIS numerados por contador proprio (1..15),
*-- na ordem relativa que o literal do SCX pede. Labels/containers ficam fora.
LOCAL loG
loG = CREATEOBJECT("Form")
loG.AddObject("cntSombra", "Container")
loG.AddObject("Processa", "CommandButton")
loG.AddObject("Cancela", "CommandButton")
loG.AddObject("getDatai", "TextBox")
loG.AddObject("getDataf", "TextBox")
loG.AddObject("getCdEmpresa", "TextBox")
loG.AddObject("getDsEmpresa", "TextBox")
loG.AddObject("getCmoeda", "TextBox")
loG.AddObject("getDmoeda", "TextBox")
loG.AddObject("get_cd_ggrupo", "TextBox")
loG.AddObject("get_ds_ggrupo", "TextBox")
loG.AddObject("get_grupo", "TextBox")
loG.AddObject("get_grupo_desc", "TextBox")
loG.AddObject("get_cd_sgrupo", "TextBox")
loG.AddObject("get_ds_sgrupo", "TextBox")
loG.AddObject("Opt_Ordem", "OptionGroup")

loG.getDatai.TabIndex       = 1
loG.getDataf.TabIndex       = 2
loG.getCdEmpresa.TabIndex   = 3
loG.getDsEmpresa.TabIndex   = 4
loG.getCmoeda.TabIndex      = 5
loG.getDmoeda.TabIndex      = 6
loG.get_cd_ggrupo.TabIndex  = 7
loG.get_ds_ggrupo.TabIndex  = 8
loG.get_grupo.TabIndex      = 9
loG.get_grupo_desc.TabIndex = 10
loG.get_cd_sgrupo.TabIndex  = 11
loG.get_ds_sgrupo.TabIndex  = 12
loG.Opt_Ordem.TabIndex      = 13
loG.Processa.TabIndex       = 14
loG.Cancela.TabIndex        = 15

loc_cOut = loc_cOut + CHR(13) + CHR(10) + "=== PARTE C: contador proprio so nos focalizaveis ===" + CHR(13) + CHR(10)
FOR loc_nI = 1 TO loG.ControlCount
    IF PEMSTATUS(loG.Controls(loc_nI), "TabIndex", 5)
        loc_cOut = loc_cOut + PADR(loG.Controls(loc_nI).Name, 18) + " = " + ;
                   TRANSFORM(loG.Controls(loc_nI).TabIndex) + CHR(13) + CHR(10)
    ENDIF
ENDFOR

loF = .NULL.
loG = .NULL.
loc_cFile = "C:\4c\automation\medir_tabindex_870b.txt"
STRTOFILE(loc_cOut, loc_cFile)
QUIT
