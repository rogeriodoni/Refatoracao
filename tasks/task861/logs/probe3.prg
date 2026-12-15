SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\tasks\task861\logs\probe3_msg.txt"
STRTOFILE("", gc_4c_ArquivoErroTeste)

LOCAL loc_cLog
loc_cLog = "C:\4c\tasks\task861\logs\probe3.txt"
STRTOFILE("INICIO" + CHR(13) + CHR(10), loc_cLog)

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()
GarantirClasse("FormSigNfcCt")

LOCAL loc_oForm, loc_oBO
loc_oForm = CREATEOBJECT("FormSigNfcCt")
STRTOFILE("Q01 VARTYPE=" + VARTYPE(loc_oForm) + CHR(13) + CHR(10), loc_cLog, 1)

loc_oBO = loc_oForm.this_oBusinessObject
STRTOFILE("Q02 Daruma=" + TRANSFORM(loc_oBO.this_lDarumaDisponivel) + CHR(13) + CHR(10), loc_cLog, 1)
STRTOFILE("Q03 DirFiscais=[" + loc_oBO.this_cDirFiscais + "]" + CHR(13) + CHR(10), loc_cLog, 1)
STRTOFILE("Q04 Online=" + TRANSFORM(loc_oBO.this_lOnline) + " IdConexao=" + TRANSFORM(loc_oBO.this_nIdConexao) + CHR(13) + CHR(10), loc_cLog, 1)
STRTOFILE("Q05 UltimoErro=[" + ALLTRIM(loc_oBO.this_cUltimoErro) + "]" + CHR(13) + CHR(10), loc_cLog, 1)
STRTOFILE("Q06 Resumo=[" + STRTRAN(loc_oBO.ObterResumoProcessamento(), CHR(13), " | ") + "]" + CHR(13) + CHR(10), loc_cLog, 1)
STRTOFILE("Q07 MsgAusente=[" + STRTRAN(loc_oBO.ObterMensagemBibliotecaAusente(), CHR(13), " | ") + "]" + CHR(13) + CHR(10), loc_cLog, 1)

*-- Encerrar: prova que o BINDEVENT do botao Sair delega ao handler do form
LOCAL loc_oErro
TRY
    loc_oForm.cmd_4c_Sair.Click()
    STRTOFILE("Q08 Sair.Click() delegou sem erro" + CHR(13) + CHR(10), loc_cLog, 1)
CATCH TO loc_oErro
    STRTOFILE("Q08 Sair.Click() ERRO: " + loc_oErro.Message + ;
        " LN=" + TRANSFORM(loc_oErro.LineNo) + " PROC=" + loc_oErro.Procedure + CHR(13) + CHR(10), loc_cLog, 1)
ENDTRY

STRTOFILE("FIM" + CHR(13) + CHR(10), loc_cLog, 1)
QUIT
