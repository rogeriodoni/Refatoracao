*-- Confere o botao da lixeira do Formsigprcom (BtnExcluirItemClick), que
*-- tinha o MESMO PACK em cursor do erro412. Somente leitura.
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oForm

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
SQLSETPROP(gnConnHandle, "QueryTimeOut", 30)
ON ERROR Reg("ERRO VFP: " + MESSAGE() + " / linha " + TRANSFORM(LINENO()))
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle))

GarantirClasse("Formsigprcom")
loc_oForm = CREATEOBJECT("Formsigprcom")
loc_oForm.WindowType = 0
loc_oForm.Show()
loc_oForm.BtnIncluirClick()
loc_oForm.CarregarProdutoSelecionado("036")

IF !USED("cursor_4c_Itens")
    Reg("cursor_4c_Itens nao abriu (produto ja cadastrado?)")
    Reg("FIM")
    QUIT
ENDIF

SELECT cursor_4c_Itens
GO TOP
REPLACE emps WITH "001", qmaxs WITH 500 IN cursor_4c_Itens
Reg("linha preenchida" + CHR(9) + "emps=001 qmaxs=500  visiveis=" + TRANSFORM(Visiveis()))

TRY
    loc_oForm.BtnExcluirItemClick()
    Reg("BtnExcluirItemClick" + CHR(9) + "executou SEM erro  visiveis=" + TRANSFORM(Visiveis()))
CATCH TO loEx
    Reg("BtnExcluirItemClick" + CHR(9) + "EXCECAO: " + loEx.Message)
ENDTRY

TRY
    loc_oForm.BtnExcluirItemClick()
    loc_oForm.BtnExcluirItemClick()
    Reg("mais 2 cliques" + CHR(9) + "sem erro  visiveis=" + TRANSFORM(Visiveis()))
CATCH TO loEx
    Reg("mais 2 cliques" + CHR(9) + "EXCECAO: " + loEx.Message)
ENDTRY

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("DIALOGOS" + CHR(9) + LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 500))
ELSE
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
