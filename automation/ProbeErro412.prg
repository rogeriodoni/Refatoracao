*==============================================================================
* ProbeErro412.prg - FormSigLcPes (Pesagem), botao "Apaga Tudo"
*
* O bug: BtnLimparItensClick estourava "Invalid operation for the cursor"
* (PACK em cursor, erro 1115) e, como o CATCH abortava o metodo, a grade
* ficava sem nenhuma linha editavel - dai "nao consigo inserir o produto".
* Somente leitura: nada eh gravado em SigCdPsi/SigCdPsc.
*==============================================================================
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oForm, loc_oGrid, loc_nVis

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
SQLSETPROP(gnConnHandle, "QueryTimeOut", 30)
ON ERROR Reg("ERRO VFP: " + MESSAGE() + " / linha " + TRANSFORM(LINENO()))
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle))
Reg("SET DELETED" + CHR(9) + SET("DELETED"))

GarantirClasse("FormSigLcPes")
loc_oForm = CREATEOBJECT("FormSigLcPes")
loc_oForm.WindowType = 0
loc_oForm.Show()
loc_oForm.BtnIncluirClick()
loc_oGrid = loc_oForm.pgf_4c_Paginas.Page2.grd_4c_Itens
Reg("INCLUIR" + CHR(9) + "modo=" + ALLTRIM(loc_oForm.this_cModoAtual) + ;
    " ActivePage=" + TRANSFORM(loc_oForm.pgf_4c_Paginas.ActivePage))
Estado("apos Incluir")

*-- simula o usuario digitando um produto na linha em branco
IF USED("cursor_4c_Itens")
    SELECT cursor_4c_Itens
    GO TOP
    IF !EOF()
        REPLACE cpros WITH "AU 750", qtds WITH 10 IN cursor_4c_Itens
        Reg("DIGITADO na linha" + CHR(9) + "cpros=AU 750 qtds=10")
    ELSE
        Reg("DIGITADO na linha" + CHR(9) + "NAO HA LINHA PARA DIGITAR <<<<")
    ENDIF
ENDIF
Estado("apos digitar")

*-- o botao que estourava
Reg("")
TRY
    loc_oForm.BtnLimparItensClick()
    Reg("BtnLimparItensClick" + CHR(9) + "executou SEM erro")
CATCH TO loEx
    Reg("BtnLimparItensClick" + CHR(9) + "EXCECAO: " + loEx.Message)
ENDTRY
Estado("apos Apaga Tudo")

*-- e o usuario consegue digitar de novo?
IF USED("cursor_4c_Itens")
    GO TOP IN cursor_4c_Itens
    IF !EOF("cursor_4c_Itens")
        SELECT cursor_4c_Itens
        REPLACE cpros WITH "036" IN cursor_4c_Itens
        Reg("REDIGITAR apos Apaga Tudo" + CHR(9) + "OK - cpros=[" + ;
            ALLTRIM(cursor_4c_Itens.cpros) + "]")
    ELSE
        Reg("REDIGITAR apos Apaga Tudo" + CHR(9) + "SEM LINHA EDITAVEL <<<<")
    ENDIF
ENDIF

*-- clicar duas vezes seguidas tambem tem de aguentar
TRY
    loc_oForm.BtnLimparItensClick()
    loc_oForm.BtnLimparItensClick()
    Reg("Apaga Tudo 2x seguidas" + CHR(9) + "sem erro")
CATCH TO loEx
    Reg("Apaga Tudo 2x seguidas" + CHR(9) + "EXCECAO: " + loEx.Message)
ENDTRY
Estado("apos 2 cliques")

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("")
    Reg("DIALOGOS SUPRIMIDOS" + CHR(9) + ;
        LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 900))
ELSE
    Reg("")
    Reg("DIALOGOS SUPRIMIDOS" + CHR(9) + "(nenhum)")
ENDIF
Reg("FIM")
QUIT

PROCEDURE Estado(par_cQuando)
    LOCAL loc_n
    loc_n = 0
    IF USED("cursor_4c_Itens")
        SELECT cursor_4c_Itens
        GO TOP
        SCAN
            loc_n = loc_n + 1
        ENDSCAN
    ENDIF
    Reg("  [" + par_cQuando + "]" + CHR(9) + ;
        "RECCOUNT=" + TRANSFORM(IIF(USED("cursor_4c_Itens"), RECCOUNT("cursor_4c_Itens"), -1)) + ;
        "  linhas VISIVEIS=" + TRANSFORM(loc_n) + ;
        IIF(loc_n > 0, "  (ha linha para digitar)", "  (SEM linha editavel <<<<)"))
ENDPROC

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC

