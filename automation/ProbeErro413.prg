*==============================================================================
* ProbeErro413.prg - FormSigLcPes (Pesagem), grade de itens
*   1) a celula Produto (Column1) passou a ter comportamento proprio e o
*      lookup resolve o codigo contra SigCdPro
*   2) ENTER na celula Observacao (Column3, ultima na ordem visual) cria a
*      linha seguinte ja com o ultimo produto
* Somente leitura: nada eh gravado em SigCdPsi/SigCdPsc.
*==============================================================================
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oForm, loc_oGrid, loc_oCel

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
SQLSETPROP(gnConnHandle, "QueryTimeOut", 30)
ON ERROR Reg("ERRO VFP: " + MESSAGE() + " / linha " + TRANSFORM(LINENO()))
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle))

GarantirClasse("FormSigLcPes")
loc_oForm = CREATEOBJECT("FormSigLcPes")
loc_oForm.WindowType = 0
loc_oForm.Show()
loc_oForm.BtnIncluirClick()
loc_oGrid = loc_oForm.pgf_4c_Paginas.Page2.grd_4c_Itens
Reg("INCLUIR" + CHR(9) + "modo=" + ALLTRIM(loc_oForm.this_cModoAtual))

*-- 1) as celulas foram instaladas?
Reg("")
Reg("===== CELULAS DA GRADE")
Reg("  Column1 (Produto)   CurrentControl=[" + ALLTRIM(loc_oGrid.Columns(1).CurrentControl) + "]" + ;
    "  Sparse=" + TRANSFORM(loc_oGrid.Columns(1).Sparse) + ;
    "  objeto=" + IIF(PEMSTATUS(loc_oGrid.Columns(1), "txt_4c_Produto", 5), "EXISTE", "AUSENTE <<<<"))
Reg("  Column3 (Observacao) CurrentControl=[" + ALLTRIM(loc_oGrid.Columns(3).CurrentControl) + "]" + ;
    "  Sparse=" + TRANSFORM(loc_oGrid.Columns(3).Sparse) + ;
    "  objeto=" + IIF(PEMSTATUS(loc_oGrid.Columns(3), "txt_4c_Obs", 5), "EXISTE", "AUSENTE <<<<"))
IF PEMSTATUS(loc_oGrid.Columns(1), "txt_4c_Produto", 5)
    Reg("  Produto.MaxLength=" + TRANSFORM(loc_oGrid.Columns(1).txt_4c_Produto.MaxLength) + ;
        "  (SigCdPsi.cpros eh char(14))")
ENDIF

*-- 2) o lookup resolve um codigo EXATO sem abrir picker?
Reg("")
Reg("===== LOOKUP DE PRODUTO")
IF !USED("cursor_4c_Itens")
    Reg("  cursor_4c_Itens nao abriu")
ELSE
    SELECT cursor_4c_Itens
    GO TOP
    loc_oCel = loc_oGrid.Columns(1).txt_4c_Produto
    loc_oCel.Value = "AU 750"
    TRY
        loc_oForm.AbrirLookupProdutoGrade(loc_oCel)
        Reg("  codigo EXATO 'AU 750' -> celula=[" + ALLTRIM(TRANSFORM(loc_oCel.Value)) + "]" + ;
            "  cursor.cpros=[" + ALLTRIM(cursor_4c_Itens.cpros) + "]" + ;
            "  mercs=[" + ALLTRIM(cursor_4c_Itens.mercs) + "]")
        Reg("  this_cProdutoAnterior=[" + ALLTRIM(loc_oForm.this_cProdutoAnterior) + "]")
    CATCH TO loEx
        Reg("  AbrirLookupProdutoGrade EXCECAO: " + loEx.Message)
    ENDTRY

    *-- codigo em branco: nao abre nada e nao estoura
    TRY
        loc_oCel.Value = ""
        loc_oForm.AbrirLookupProdutoGrade(loc_oCel)
        Reg("  codigo VAZIO -> sem picker, celula=[" + ALLTRIM(TRANSFORM(loc_oCel.Value)) + "]")
    CATCH TO loEx
        Reg("  codigo VAZIO EXCECAO: " + loEx.Message)
    ENDTRY
ENDIF

*-- 3) ENTER na Observacao cria a linha seguinte
Reg("")
Reg("===== NOVA LINHA PELA OBSERVACAO")
IF USED("cursor_4c_Itens")
    SELECT cursor_4c_Itens
    GO TOP
    REPLACE cpros WITH "AU 750", qtds WITH 10 IN cursor_4c_Itens
    loc_oForm.this_cProdutoAnterior = "AU 750"
    Reg("  antes: " + TRANSFORM(Visiveis()) + " linha(s)")

    *-- sem ENTER (LASTKEY diferente de 13) nao pode criar linha
    KEYBOARD "{TAB}" PLAIN
    = INKEY(0)
    TRY
        loc_oForm.NovaLinhaItemSeEnter()
        Reg("  sem ENTER (LASTKEY=" + TRANSFORM(LASTKEY()) + ") -> " + ;
            TRANSFORM(Visiveis()) + " linha(s)")
    CATCH TO loEx
        Reg("  sem ENTER EXCECAO: " + loEx.Message)
    ENDTRY

    *-- com ENTER
    KEYBOARD "{ENTER}" PLAIN
    = INKEY(0)
    TRY
        loc_oForm.NovaLinhaItemSeEnter()
        Reg("  com ENTER (LASTKEY=" + TRANSFORM(LASTKEY()) + ") -> " + ;
            TRANSFORM(Visiveis()) + " linha(s)")
    CATCH TO loEx
        Reg("  com ENTER EXCECAO: " + loEx.Message)
    ENDTRY

    SELECT cursor_4c_Itens
    GO TOP
    SCAN
        Reg("     linha " + TRANSFORM(RECNO()) + ": cpros=[" + ALLTRIM(cpros) + "]" + ;
            " qtds=" + TRANSFORM(qtds) + " obs=[" + ALLTRIM(obs) + "]")
    ENDSCAN
ENDIF

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("")
    Reg("DIALOGOS" + CHR(9) + LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 800))
ELSE
    Reg("")
    Reg("DIALOGOS" + CHR(9) + "(nenhum)")
ENDIF
Reg("FIM")
QUIT

FUNCTION Visiveis()
    LOCAL loc_n
    loc_n = 0
    IF USED("cursor_4c_Itens")
        SELECT cursor_4c_Itens
        GO TOP
        SCAN
            loc_n = loc_n + 1
        ENDSCAN
    ENDIF
    RETURN loc_n
ENDFUNC

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
