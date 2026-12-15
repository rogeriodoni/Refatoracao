*==============================================================================
* ProbeErro414b.prg - separa artefato do probe de defeito real.
*
* No ProbeErro414 o "Alias is not found / Linha 1199" apareceu DENTRO do
* SET NOEXEC ON: o SELECT da lista nao executou, nenhum cursor foi criado e o
* APPEND FROM DBF("cursor_4c_DadosTemp") caiu em alias inexistente. Aqui o
* mesmo CarregarLista() roda com NOEXEC OFF (consulta real, somente leitura).
*==============================================================================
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

GarantirClasse("FormSigLcPes")
loc_oForm = CREATEOBJECT("FormSigLcPes")
loc_oForm.WindowType = 0
loc_oForm.Show()

TRY
    Reg("CarregarLista (NOEXEC OFF)" + CHR(9) + ;
        IIF(loc_oForm.CarregarLista(), "retornou .T.", "retornou .F."))
CATCH TO loEx
    Reg("CarregarLista (NOEXEC OFF)" + CHR(9) + "EXCECAO: " + loEx.Message)
ENDTRY
Reg("  cursor_4c_Dados " + IIF(USED("cursor_4c_Dados"), ;
    "aberto, RECCOUNT=" + TRANSFORM(RECCOUNT("cursor_4c_Dados")), "NAO aberto <<<<"))
Reg("  grd_4c_Lista.RecordSource=[" + ;
    ALLTRIM(loc_oForm.pgf_4c_Paginas.Page1.grd_4c_Lista.RecordSource) + "]")

*-- segunda chamada: o ZAP/APPEND FROM do caminho "cursor ja existe"
TRY
    Reg("CarregarLista 2a vez" + CHR(9) + ;
        IIF(loc_oForm.CarregarLista(), "retornou .T.", "retornou .F."))
CATCH TO loEx
    Reg("CarregarLista 2a vez" + CHR(9) + "EXCECAO: " + loEx.Message)
ENDTRY

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("DIALOGOS" + CHR(9) + LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 800))
ELSE
    Reg("DIALOGOS" + CHR(9) + "(nenhum)")
ENDIF
Reg("FIM")
QUIT

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
