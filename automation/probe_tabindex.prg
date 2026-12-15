SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
LOCAL loF, lcOut
lcOut = ""

loF = CREATEOBJECT("Form")
loF.AddObject("cntCab",  "Container")
loF.AddObject("cntBtn",  "Container")
loF.AddObject("lbl1",    "Label")
loF.AddObject("txtCod",  "TextBox")
loF.AddObject("lbl2",    "Label")
loF.AddObject("txtDesc", "TextBox")
loF.AddObject("grdDad",  "Grid")

lcOut = lcOut + "--- ANTES (ordem de criacao) ---" + CHR(13)+CHR(10)
lcOut = lcOut + "cntCab=" + TRANSFORM(loF.cntCab.TabIndex) + " cntBtn=" + TRANSFORM(loF.cntBtn.TabIndex) + ;
    " lbl1=" + TRANSFORM(loF.lbl1.TabIndex) + " txtCod=" + TRANSFORM(loF.txtCod.TabIndex) + ;
    " lbl2=" + TRANSFORM(loF.lbl2.TabIndex) + " txtDesc=" + TRANSFORM(loF.txtDesc.TabIndex) + ;
    " grdDad=" + TRANSFORM(loF.grdDad.TabIndex) + CHR(13)+CHR(10)

*-- atribuicao em ordem CRESCENTE do valor alvo
loF.txtCod.TabIndex  = 1
loF.txtDesc.TabIndex = 2
loF.grdDad.TabIndex  = 3
loF.cntBtn.TabIndex  = 4

lcOut = lcOut + "--- DEPOIS (atribuicao crescente 1..4) ---" + CHR(13)+CHR(10)
lcOut = lcOut + "cntCab=" + TRANSFORM(loF.cntCab.TabIndex) + " cntBtn=" + TRANSFORM(loF.cntBtn.TabIndex) + ;
    " lbl1=" + TRANSFORM(loF.lbl1.TabIndex) + " txtCod=" + TRANSFORM(loF.txtCod.TabIndex) + ;
    " lbl2=" + TRANSFORM(loF.lbl2.TabIndex) + " txtDesc=" + TRANSFORM(loF.txtDesc.TabIndex) + ;
    " grdDad=" + TRANSFORM(loF.grdDad.TabIndex) + CHR(13)+CHR(10)

STRTOFILE(lcOut, "C:\4c\automation\probe_tabindex.log")
QUIT
