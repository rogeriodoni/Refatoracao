*==============================================================================
* ProbeErro411.prg - FormSigLcNv3 (Cadastro de Nivel de Localizacao)
*
* O bug: ao clicar Alterar, "Error with Column3 - CurrentControl : Expression
* evaluated to an illegal value" em VincularGradeNiveis. Acontece da 2a
* entrada na Page2 em diante: o BO fecha/recria cursor_4c_Niveis com a grade
* AINDA VINCULADA, o que arrasa a celula da Column3 (e pode destruir o
* chk_4c_Check1 criado por Column.AddObject).
*
* Este probe entra na Page2 VARIAS vezes seguidas - 1a passagem sempre
* funcionou; o que prova a correcao eh a 2a e a 3a.
* Somente leitura: nada eh gravado em SigLcNv3.
*==============================================================================
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oForm, loc_i, loc_lOk

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
SQLSETPROP(gnConnHandle, "QueryTimeOut", 30)
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle))

GarantirClasse("FormSigLcNv3")
loc_oForm = CREATEOBJECT("FormSigLcNv3")
loc_oForm.WindowType = 0
loc_oForm.Show()
Reg("INSTANCIA" + CHR(9) + "OK")

loc_oForm.CarregarLista()
Reg("LISTA" + CHR(9) + IIF(USED("cursor_4c_Dados"), ;
    TRANSFORM(RECCOUNT("cursor_4c_Dados")) + " registro(s) de SigLcNv3", "sem cursor"))

*-- tres entradas seguidas na Page2, que eh o que reproduz o erro
FOR loc_i = 1 TO 3
    Reg("")
    Reg("===== ENTRADA " + TRANSFORM(loc_i) + " na pagina de Dados")
    TRY
        loc_lOk = loc_oForm.VincularGradeNiveis()
        Reg("  VincularGradeNiveis" + CHR(9) + "retorno=" + TRANSFORM(loc_lOk))
        Estado(loc_oForm)
    CATCH TO loEx
        Reg("  VincularGradeNiveis" + CHR(9) + "EXCECAO: " + loEx.Message + ;
            " (linha " + TRANSFORM(loEx.LineNo) + ")")
    ENDTRY
ENDFOR

*-- e agora pelo caminho real do usuario: Alterar sobre uma linha da lista
Reg("")
Reg("===== CAMINHO REAL: BtnAlterarClick")
IF USED("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
    SELECT cursor_4c_Dados
    GO TOP
    TRY
        loc_oForm.BtnAlterarClick()
        Reg("  BtnAlterarClick" + CHR(9) + "modo=" + ALLTRIM(loc_oForm.this_cModoAtual) + ;
            " ActivePage=" + TRANSFORM(loc_oForm.pgf_4c_Paginas.ActivePage))
        Estado(loc_oForm)
    CATCH TO loEx
        Reg("  BtnAlterarClick" + CHR(9) + "EXCECAO: " + loEx.Message)
    ENDTRY
    TRY
        loc_oForm.BtnCancelarClick()
        *-- segunda vez: era exatamente aqui que estourava
        SELECT cursor_4c_Dados
        GO TOP
        loc_oForm.BtnAlterarClick()
        Reg("  BtnAlterarClick (2a vez)" + CHR(9) + "modo=" + ALLTRIM(loc_oForm.this_cModoAtual))
        Estado(loc_oForm)
    CATCH TO loEx
        Reg("  BtnAlterarClick (2a vez)" + CHR(9) + "EXCECAO: " + loEx.Message)
    ENDTRY
ELSE
    Reg("  (sem registros em SigLcNv3 para alterar)")
ENDIF

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("")
    Reg("DIALOGOS SUPRIMIDOS" + CHR(9) + ;
        LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 1200))
ELSE
    Reg("")
    Reg("DIALOGOS SUPRIMIDOS" + CHR(9) + "(nenhum - sem mensagem de erro na tela)")
ENDIF
Reg("FIM")
QUIT

PROCEDURE Estado(par_oForm)
    LOCAL loc_oCol
    loc_oCol = par_oForm.pgf_4c_Paginas.Page2.grd_4c_Nivel.Columns(3)
    Reg("    Column3: objeto chk_4c_Check1=" + ;
        IIF(PEMSTATUS(loc_oCol, "chk_4c_Check1", 5), "EXISTE", "DESTRUIDO") + ;
        "  CurrentControl=[" + ALLTRIM(loc_oCol.CurrentControl) + "]" + ;
        "  Sparse=" + TRANSFORM(loc_oCol.Sparse) + ;
        "  ReadOnly=" + TRANSFORM(loc_oCol.ReadOnly))
    Reg("    grade: " + IIF(USED("cursor_4c_Niveis"), ;
        TRANSFORM(RECCOUNT("cursor_4c_Niveis")) + " nivel(is) de SigLcNv2", "cursor fechado"))
ENDPROC

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
