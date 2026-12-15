*==============================================================================
* ProbeErro407Shot.prg - abre o FormSIGPRINT ja na pagina Dados (modo Incluir)
* e segura a tela aberta por alguns segundos para que o PowerShell capture a
* imagem. Somente leitura: nao grava nada.
*==============================================================================
LPARAMETERS par_cSaida, par_nSegundos

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oForm, loc_nSeg
loc_nSeg = IIF(VARTYPE(par_nSegundos) = "N" AND par_nSegundos > 0, par_nSegundos, 12)

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
Reg("CONEXAO " + TRANSFORM(gnConnHandle))

GarantirClasse("FormSIGPRINT")
loc_oForm = CREATEOBJECT("FormSIGPRINT")
loc_oForm.WindowType = 0
loc_oForm.Show()
DOEVENTS

*-- vai para a pagina Dados pelo mesmo caminho do usuario (botao Incluir)
TRY
    loc_oForm.BtnIncluirClick()
    Reg("BtnIncluirClick OK - ActivePage=" + TRANSFORM(loc_oForm.pgf_4c_Paginas.ActivePage))
CATCH TO loEx
    Reg("BtnIncluirClick ERRO: " + loEx.Message)
    TRY
        loc_oForm.pgf_4c_Paginas.ActivePage = 2
        Reg("fallback ActivePage=2")
    CATCH TO loEx2
        Reg("fallback ERRO: " + loEx2.Message)
    ENDTRY
ENDTRY

DOEVENTS
loc_oForm.Refresh()
DOEVENTS

Reg("AGUARDANDO " + TRANSFORM(loc_nSeg) + "s com a tela aberta")
= INKEY(loc_nSeg, "H")

Reg("FIM")
QUIT

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
