SET SAFETY OFF
SET RESOURCE OFF
LOCAL loc_cOut, loF
loc_cOut = ""

*-- ====== PARTE B: ordem de criacao do MIGRADO FormSIGMDVND ======
*-- cabecalho -> shapes -> CommandGroup -> labels/campos -> btnCarregar,
*-- e so DEPOIS de todos os AddObject o passe ascendente de TabIndex.
loF = CREATEOBJECT("Form")
loF.AddObject("cnt_4c_Sombra", "Container")
loF.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
loF.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
loF.AddObject("shp_4c_Shape1", "Shape")
loF.AddObject("shp_4c_Shape3", "Shape")
loF.AddObject("shp_4c_Shape4", "Shape")
loF.AddObject("shp_4c_Shape2", "Shape")
loF.AddObject("cmg_4c_Botoes", "CommandGroup")
loF.cmg_4c_Botoes.ButtonCount = 2
loF.AddObject("lbl_4c_Say1", "Label")
loF.AddObject("txt_4c_Dopes", "TextBox")
loF.AddObject("txt_4c_Emps", "TextBox")
loF.AddObject("txt_4c_Numes", "TextBox")
loF.AddObject("lbl_4c_Label1", "Label")
loF.AddObject("lbl_4c_Label2", "Label")
loF.AddObject("lbl_4c_Label3", "Label")
loF.AddObject("lbl_4c_Label5", "Label")
loF.AddObject("txt_4c_VndAnt", "TextBox")
loF.txt_4c_VndAnt.ReadOnly = .T.
loF.txt_4c_VndAnt.TabStop  = .F.
loF.AddObject("txt_4c_VndNew", "TextBox")
loF.AddObject("cmd_4c_BtnCarregar", "CommandButton")

loc_cOut = loc_cOut + "B0 ControlCount = " + TRANSFORM(loF.ControlCount) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "B1 SEM atribuicao (ordem natural):" + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   cnt_4c_Sombra/cmg_4c_Botoes/txt_4c_VndNew/cmd_4c_BtnCarregar = " + ;
    TRANSFORM(loF.cnt_4c_Sombra.TabIndex) + " / " + TRANSFORM(loF.cmg_4c_Botoes.TabIndex) + " / " + ;
    TRANSFORM(loF.txt_4c_VndNew.TabIndex) + " / " + TRANSFORM(loF.cmd_4c_BtnCarregar.TabIndex) + ;
    CHR(13) + CHR(10)

*-- Passe ASCENDENTE com os valores EFETIVOS medidos na PARTE A
loF.cnt_4c_Sombra.TabIndex      = 1
loF.txt_4c_VndNew.TabIndex      = 2
loF.cmg_4c_Botoes.TabIndex      = 3
loF.lbl_4c_Say1.TabIndex        = 4
loF.txt_4c_Dopes.TabIndex       = 5
loF.txt_4c_Emps.TabIndex        = 6
loF.lbl_4c_Label1.TabIndex      = 7
loF.lbl_4c_Label2.TabIndex      = 8
loF.lbl_4c_Label3.TabIndex      = 9
loF.txt_4c_Numes.TabIndex       = 10
loF.lbl_4c_Label5.TabIndex      = 11
loF.txt_4c_VndAnt.TabIndex      = 12
loF.cmd_4c_BtnCarregar.TabIndex = 13

loc_cOut = loc_cOut + "B2 APOS o passe ascendente:" + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   cnt_4c_Sombra      = " + TRANSFORM(loF.cnt_4c_Sombra.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   txt_4c_VndNew      = " + TRANSFORM(loF.txt_4c_VndNew.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   cmg_4c_Botoes      = " + TRANSFORM(loF.cmg_4c_Botoes.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   lbl_4c_Say1        = " + TRANSFORM(loF.lbl_4c_Say1.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   txt_4c_Dopes       = " + TRANSFORM(loF.txt_4c_Dopes.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   txt_4c_Emps        = " + TRANSFORM(loF.txt_4c_Emps.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   lbl_4c_Label1      = " + TRANSFORM(loF.lbl_4c_Label1.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   lbl_4c_Label2      = " + TRANSFORM(loF.lbl_4c_Label2.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   lbl_4c_Label3      = " + TRANSFORM(loF.lbl_4c_Label3.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   txt_4c_Numes       = " + TRANSFORM(loF.txt_4c_Numes.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   lbl_4c_Label5      = " + TRANSFORM(loF.lbl_4c_Label5.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   txt_4c_VndAnt      = " + TRANSFORM(loF.txt_4c_VndAnt.TabIndex) + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   cmd_4c_BtnCarregar = " + TRANSFORM(loF.cmd_4c_BtnCarregar.TabIndex) + CHR(13) + CHR(10)

*-- B3: AutoSize eh no-op em Label por AddObject? (regra #23)
loF.lbl_4c_Say1.AutoSize = .T.
loF.lbl_4c_Say1.Caption  = "Movimenta" + CHR(231) + CHR(227) + "o :"
loc_cOut = loc_cOut + "B3 Say1 com AutoSize=.T. -> Width/Height = " + ;
    TRANSFORM(loF.lbl_4c_Say1.Width) + " x " + TRANSFORM(loF.lbl_4c_Say1.Height) + CHR(13) + CHR(10)

*-- B4: largura real do texto dos labels em Tahoma 8 / Tahoma 10 bold
loF.AddObject("lbl_4c_Med", "Label")
WITH loF.lbl_4c_Med
    .FontName = "Tahoma"
    .FontSize = 8
    .FontBold = .F.
ENDWITH
loc_cOut = loc_cOut + "B4 Tahoma 8  'Movimentacao :' = " + ;
    TRANSFORM(ROUND(TXTWIDTH("Movimenta" + CHR(231) + CHR(227) + "o :", "Tahoma", 8) * ;
                    FONTMETRIC(6, "Tahoma", 8), 0)) + " px" + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   Tahoma 8  'Vendedor :'     = " + ;
    TRANSFORM(ROUND(TXTWIDTH("Vendedor :", "Tahoma", 8) * FONTMETRIC(6, "Tahoma", 8), 0)) + ;
    " px (Width do dump = 55)" + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   Tahoma 10B 'Antigo'        = " + ;
    TRANSFORM(ROUND(TXTWIDTH("Antigo", "Tahoma", 10, "B") * FONTMETRIC(6, "Tahoma", 10, "B"), 0)) + ;
    " px (Width do dump = 45)" + CHR(13) + CHR(10)
loc_cOut = loc_cOut + "   Tahoma 10B 'Novo'          = " + ;
    TRANSFORM(ROUND(TXTWIDTH("Novo", "Tahoma", 10, "B") * FONTMETRIC(6, "Tahoma", 10, "B"), 0)) + ;
    " px (Width do dump = 34)" + CHR(13) + CHR(10)
loF = .NULL.

STRTOFILE(loc_cOut, "C:\4c\automation\medir_tabindex_859b.txt")
QUIT
