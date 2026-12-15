*==============================================================================
* ProbeErro409.prg - Formsigprcom (Estoque Maximo), grade de itens:
*   1) larguras das colunas x largura util da grade (a 5a coluna,
*      Departamento, estava fora da vista)
*   2) a qual EVENTO a celula Empresa esta ligada (era KeyPress, tem de ser
*      LostFocus) e com qual delegate
*   3) o mecanismo de nova linha: com a Empresa preenchida,
*      AdicionarNovaLinhaItem tem de acrescentar uma linha em branco
* Somente leitura: nada eh gravado em SigCdMax.
*==============================================================================
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oForm, loc_oGrid, loc_i, loc_nSoma, loc_nAntes, loc_nDepois
LOCAL ARRAY loc_aEv[1]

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
loc_oForm.CarregarProdutoSelecionado("AU 750")

loc_oGrid = loc_oForm.pgf_4c_Paginas.Page2.grd_4c_Itens

*-- 1) larguras -------------------------------------------------------------
Reg("")
Reg("===== GRADE DE ITENS")
Reg("  Grid Width=" + TRANSFORM(loc_oGrid.Width) + ;
    "  ColumnCount=" + TRANSFORM(loc_oGrid.ColumnCount) + ;
    "  RecordMark=" + TRANSFORM(loc_oGrid.RecordMark) + ;
    "  ScrollBars=" + TRANSFORM(loc_oGrid.ScrollBars))
loc_nSoma = 0
FOR loc_i = 1 TO loc_oGrid.ColumnCount
    LOCAL loc_oCol
    loc_oCol = EVALUATE("loc_oGrid.Column" + TRANSFORM(loc_i))
    loc_nSoma = loc_nSoma + loc_oCol.Width
    Reg("   Column" + TRANSFORM(loc_i) + " " + PADR(ALLTRIM(loc_oCol.Header1.Caption), 14) + ;
        " Width=" + PADL(TRANSFORM(loc_oCol.Width), 4) + ;
        "  ColumnOrder=" + TRANSFORM(loc_oCol.ColumnOrder) + ;
        "  Enabled=" + TRANSFORM(loc_oCol.Enabled) + ;
        "  ControlSource=" + ALLTRIM(loc_oCol.ControlSource))
ENDFOR
Reg("  SOMA das colunas = " + TRANSFORM(loc_nSoma) + ;
    "   Width da grade = " + TRANSFORM(loc_oGrid.Width) + ;
    "   folga = " + TRANSFORM(loc_oGrid.Width - loc_nSoma) + " px" + ;
    " (precisa cobrir record mark ~11 + barra de rolagem ~16)")
Reg("  VEREDITO" + CHR(9) + IIF(loc_oGrid.Width - loc_nSoma >= 27, ;
    "as 5 colunas cabem - Departamento alcancavel", ;
    "ESTOURA - a ultima coluna fica fora da vista <<<<"))

*-- 2) a quem a celula Empresa esta ligada -----------------------------------
Reg("")
LOCAL loc_nQtd
loc_nQtd = AEVENTS(loc_aEv, loc_oGrid.Column1.Text1)
Reg("  BINDEVENT em Column1.Text1 (Empresa): " + TRANSFORM(loc_nQtd) + " ligacao(oes)")
FOR loc_i = 1 TO loc_nQtd
    Reg("    evento=[" + ALLTRIM(TRANSFORM(loc_aEv[loc_i, 3])) + "]" + ;
        "  delegate=[" + ALLTRIM(TRANSFORM(loc_aEv[loc_i, 4])) + "]")
ENDFOR

*-- 3) nova linha ------------------------------------------------------------
Reg("")
IF !USED("cursor_4c_Itens")
    Reg("  cursor_4c_Itens NAO ABRIU")
ELSE
    SELECT cursor_4c_Itens
    loc_nAntes = RECCOUNT("cursor_4c_Itens")
    Reg("  linhas na grade ao escolher o produto: " + TRANSFORM(loc_nAntes))

    *-- sem Empresa preenchida a nova linha NAO deve nascer (ja existe uma em branco)
    loc_oForm.AdicionarNovaLinhaItem()
    Reg("  AdicionarNovaLinhaItem com a linha em BRANCO -> " + ;
        TRANSFORM(RECCOUNT("cursor_4c_Itens")) + " linha(s)  " + ;
        IIF(RECCOUNT("cursor_4c_Itens") = loc_nAntes, "(correto: reaproveita a em branco)", "(duplicou <<<<)"))

    *-- agora com a Empresa preenchida, como ficaria depois de o usuario digitar
    SELECT cursor_4c_Itens
    GO TOP
    REPLACE emps WITH "001", qmaxs WITH 1000.00 IN cursor_4c_Itens
    loc_oForm.AdicionarNovaLinhaItem()
    loc_nDepois = RECCOUNT("cursor_4c_Itens")
    Reg("  AdicionarNovaLinhaItem com Empresa=001 -> " + TRANSFORM(loc_nDepois) + " linha(s)  " + ;
        IIF(loc_nDepois > loc_nAntes, "(correto: linha nova criada)", "(NAO criou <<<<)"))
ENDIF

*-- 4) a Empresa 001 passa na validacao de acesso? ---------------------------
Reg("")
Reg("  VerificarAcessoEmpresa(usuario, '001') = " + ;
    TRANSFORM(VerificarAcessoEmpresa(gc_4c_UsuarioLogado, "001")) + ;
    "   (usuario=" + ALLTRIM(TRANSFORM(gc_4c_UsuarioLogado)) + ")")

*-- 5) Fornecedor: so digitavel em BUSCAR, como no legado --------------------
WITH loc_oForm.pgf_4c_Paginas.Page2
    Reg("  txt_4c_Ifor.ReadOnly no modo " + ALLTRIM(loc_oForm.this_cModoAtual) + ;
        " = " + TRANSFORM(.txt_4c_Ifor.ReadOnly) + ;
        "  (legado: Enabled=.F. e When so em PROCURAR)")
ENDWITH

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

