*-- Probe de instanciacao + contrato de retorno do FormSIGIMAGE (Fase 8).
*-- Carrega SO as dependencias do form (ConfigurarAmbiente PENDURA nesta maquina).
SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gcLogProbe, gnConnHandle, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
PUBLIC gc_4c_CaminhoIcones, gc_4c_CaminhoFramework, gc_4c_UsuarioLogado, gc_4c_CaminhoReports
gcLogProbe = "C:\Users\roger\AppData\Local\Temp\probe824d.txt"
=STRTOFILE("INICIO" + CHR(13) + CHR(10), gcLogProbe)

gnConnHandle           = -1
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\Users\roger\AppData\Local\Temp\probe824d_erros.txt"
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_CaminhoFramework = "C:\4c\Framework\"
gc_4c_CaminhoReports   = "C:\4c\projeto\app\reports\"
gc_4c_UsuarioLogado    = "TESTE"

SET PATH TO ("C:\4c\projeto\app\utils,C:\4c\projeto\app\classes,C:\4c\projeto\app\forms\operacionais")
SET PROCEDURE TO "C:\4c\projeto\app\utils\functions.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\utils\messages.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\dataaccess.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\businessbase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\formbase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\SIGIMAGEBO.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\forms\operacionais\FormSIGIMAGE.prg" ADDITIVE
=STRTOFILE("DEPS-OK" + CHR(13) + CHR(10), gcLogProbe, 1)

LOCAL loF, loErr
TRY
    loF = CREATEOBJECT("FormSIGIMAGE")
CATCH TO loErr
    =STRTOFILE("CREATEOBJECT ERRO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + CHR(13) + CHR(10), gcLogProbe, 1)
ENDTRY

=STRTOFILE("CRIADO vartype=" + VARTYPE(loF) + CHR(13) + CHR(10), gcLogProbe, 1)

IF VARTYPE(loF) = "O"
    =STRTOFILE("MEMBROS: FecharDialogo=" + TRANSFORM(PEMSTATUS(loF, "FecharDialogo", 5)) + ;
        " QueryUnload=" + TRANSFORM(PEMSTATUS(loF, "QueryUnload", 5)) + ;
        " LimparCampos=" + TRANSFORM(PEMSTATUS(loF, "LimparCampos", 5)) + ;
        " BOParaForm=" + TRANSFORM(PEMSTATUS(loF, "BOParaForm", 5)) + ;
        " Timer=" + TRANSFORM(PEMSTATUS(loF, "tmr_4c_FechaFalha", 5)) + ;
        " TimerFechaPorFalha=" + TRANSFORM(PEMSTATUS(loF, "TimerFechaPorFalha", 5)) + CHR(13) + CHR(10), gcLogProbe, 1)

    =STRTOFILE("ESCOPO: FecharDialogo prot=" + TRANSFORM(PEMSTATUS(loF, "FecharDialogo", 2)) + ;
        " TimerFechaPorFalha prot=" + TRANSFORM(PEMSTATUS(loF, "TimerFechaPorFalha", 2)) + ;
        " LimparCampos prot=" + TRANSFORM(PEMSTATUS(loF, "LimparCampos", 2)) + ;
        " BOParaForm prot=" + TRANSFORM(PEMSTATUS(loF, "BOParaForm", 2)) + CHR(13) + CHR(10), gcLogProbe, 1)

    =STRTOFILE("TIMER nasce: Interval=" + TRANSFORM(loF.tmr_4c_FechaFalha.Interval) + ;
        " Enabled=" + TRANSFORM(loF.tmr_4c_FechaFalha.Enabled) + CHR(13) + CHR(10), gcLogProbe, 1)

    =STRTOFILE("CAPTION base=[" + loF.this_cCaptionBase + "] atual=[" + loF.Caption + "]" + CHR(13) + CHR(10), gcLogProbe, 1)

    *-- Activate em modo teste: tem de sair sem montar sessao e sem pendurar
    loF.Activate()
    =STRTOFILE("ACTIVATE-OK iniciada=" + TRANSFORM(loF.this_lSessaoIniciada) + ;
        " encerrada=" + TRANSFORM(loF.this_lSessaoEncerrada) + CHR(13) + CHR(10), gcLogProbe, 1)

    *-- Simula o resultado produzido pelo BO e exercita o espelho + o funil
    loF.this_oBusinessObject.this_cArquivoImagem = "C:\TEMP\FOTO_TESTE.jpg"
    loF.FecharDialogo()
    =STRTOFILE("FUNIL-OK vartype=" + VARTYPE(loF) + " visible=" + TRANSFORM(loF.Visible) + ;
        " encerrada=" + TRANSFORM(loF.this_lSessaoEncerrada) + CHR(13) + CHR(10), gcLogProbe, 1)

    *-- O CONTRATO: ler o resultado DEPOIS de a tela fechar
    =STRTOFILE("RESULTADO=[" + loF.ObterArquivoImagem() + "]" + CHR(13) + CHR(10), gcLogProbe, 1)
    =STRTOFILE("UNLOAD=[" + loF.Unload() + "]" + CHR(13) + CHR(10), gcLogProbe, 1)

    *-- Fechar() herdado nao pode destruir o objeto
    loF.Fechar()
    =STRTOFILE("FECHAR-OK vartype=" + VARTYPE(loF) + " resultado=[" + loF.ObterArquivoImagem() + "]" + CHR(13) + CHR(10), gcLogProbe, 1)

    loF.Release()
    =STRTOFILE("RELEASE-OK (chamador destruiu)" + CHR(13) + CHR(10), gcLogProbe, 1)
ENDIF

=STRTOFILE("FIM" + CHR(13) + CHR(10), gcLogProbe, 1)
QUIT
