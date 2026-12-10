*==============================================================================
* ProbeErro409b.prg - reproduz a SEQUENCIA REAL da grade de itens do
* Formsigprcom: escolher produto -> preencher a linha -> sair do Departamento,
* que eh o gatilho da linha nova (legado Column5.Text1.LostFocus -> mNovaLinha).
* Usa um produto que AINDA NAO tem registro em SigCdMax.
* Somente leitura: nada eh gravado no banco.
*==============================================================================
LPARAMETERS par_cSaida, par_cProduto

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oForm, loc_oGrid, loc_cProd, loc_i, loc_nSoma
loc_cProd = IIF(VARTYPE(par_cProduto) = "C" AND !EMPTY(par_cProduto), par_cProduto, "036")

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
SQLSETPROP(gnConnHandle, "QueryTimeOut", 30)
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle))

GarantirClasse("Formsigprcom")
loc_oForm = CREATEOBJECT("Formsigprcom")
loc_oForm.WindowType = 0
loc_oForm.Show()
loc_oForm.BtnIncluirClick()
loc_oForm.CarregarProdutoSelecionado(loc_cProd)
loc_oGrid = loc_oForm.pgf_4c_Paginas.Page2.grd_4c_Itens

Reg("PRODUTO" + CHR(9) + "[" + loc_cProd + "] -> " + ;
    ALLTRIM(TRANSFORM(loc_oForm.pgf_4c_Paginas.Page2.txt_4c_Dpro.Value)) + ;
    "  modo=" + ALLTRIM(loc_oForm.this_cModoAtual))

*-- larguras depois da correcao de ordem
loc_nSoma = 0
FOR loc_i = 1 TO loc_oGrid.ColumnCount
    LOCAL loc_oCol
    loc_oCol = EVALUATE("loc_oGrid.Column" + TRANSFORM(loc_i))
    loc_nSoma = loc_nSoma + loc_oCol.Width
    Reg("   Column" + TRANSFORM(loc_i) + " " + PADR(ALLTRIM(loc_oCol.Header1.Caption), 13) + ;
        " Width=" + PADL(TRANSFORM(loc_oCol.Width), 4) + ;
        " ColumnOrder=" + TRANSFORM(loc_oCol.ColumnOrder))
ENDFOR
Reg("  SOMA=" + TRANSFORM(loc_nSoma) + " / Grid Width=" + TRANSFORM(loc_oGrid.Width) + ;
    " -> folga " + TRANSFORM(loc_oGrid.Width - loc_nSoma) + " px  " + ;
    IIF(loc_oGrid.Width - loc_nSoma >= 27, "(cabe tudo)", "(ESTOURA <<<<)"))

IF !USED("cursor_4c_Itens")
    Reg("cursor_4c_Itens NAO ABRIU - produto provavelmente ja cadastrado")
    Reg("FIM")
    QUIT
ENDIF

Reg("")
Reg("LINHAS apos escolher o produto" + CHR(9) + TRANSFORM(RECCOUNT("cursor_4c_Itens")))

*-- o usuario preenche a 1a linha
SELECT cursor_4c_Itens
GO TOP
REPLACE emps WITH "001", qmaxs WITH 1000.00, deptos WITH "ABC" IN cursor_4c_Itens
Reg("linha 1 preenchida" + CHR(9) + "emps=001 qmaxs=1000.00 deptos=ABC")

*-- e SAI da coluna Departamento: eh o handler ligado a Column5.Text1.LostFocus
loc_oGrid.Column5.Text1.Value = "ABC"
TRY
    loc_oForm.GradeItensDepartamentoLostFocus()
    Reg("GradeItensDepartamentoLostFocus" + CHR(9) + "executou sem erro")
CATCH TO loEx
    Reg("GradeItensDepartamentoLostFocus" + CHR(9) + "ERRO: " + loEx.Message + ;
        " (linha " + TRANSFORM(loEx.LineNo) + ")")
ENDTRY

Reg("LINHAS depois de sair do Departamento" + CHR(9) + TRANSFORM(RECCOUNT("cursor_4c_Itens")) + ;
    "   " + IIF(RECCOUNT("cursor_4c_Itens") > 1, ">>> LINHA NOVA CRIADA (ok)", ">>> NAO CRIOU <<<<"))

*-- conteudo final da grade
SELECT cursor_4c_Itens
GO TOP
SCAN
    Reg("   linha " + TRANSFORM(RECNO()) + ": cpros=[" + ALLTRIM(cpros) + "]" + ;
        " emps=[" + ALLTRIM(emps) + "]" + ;
        " qmaxs=" + TRANSFORM(qmaxs) + ;
        " deptos=[" + ALLTRIM(deptos) + "]" + ;
        " cidchaves=[" + ALLTRIM(NVL(cidchaves, "")) + "]")
ENDSCAN

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("DIALOGOS SUPRIMIDOS" + CHR(9) + ;
        LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 900))
ENDIF
Reg("FIM")
QUIT

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
