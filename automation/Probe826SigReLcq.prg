*-- Probe de instanciacao do FormSigReLcq (task826, fase 4).
SET SAFETY OFF
SET RESOURCE OFF
PUBLIC gcLogProbe, gnConnHandle, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
PUBLIC gc_4c_CaminhoIcones, gc_4c_CaminhoFramework, gc_4c_UsuarioLogado, gc_4c_CaminhoReports
gcLogProbe = "C:\Users\roger\AppData\Local\Temp\probe826.txt"
=STRTOFILE("INICIO" + CHR(13) + CHR(10), gcLogProbe)

gnConnHandle           = -1
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\Users\roger\AppData\Local\Temp\probe826_erros.txt"
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_CaminhoFramework = "C:\4c\Framework\"
gc_4c_CaminhoReports   = "C:\4c\projeto\app\reports\"
gc_4c_UsuarioLogado    = "TESTE"

SET PATH TO ("C:\4c\projeto\app\utils,C:\4c\projeto\app\classes,C:\4c\projeto\app\forms\relatorios")
SET PROCEDURE TO "C:\4c\projeto\app\utils\functions.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\utils\messages.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\dataaccess.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\relatoriobase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\formbase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\SigReLcqBO.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\forms\relatorios\FormSigReLcq.prg" ADDITIVE
=STRTOFILE("DEPS-OK" + CHR(13) + CHR(10), gcLogProbe, 1)

LOCAL loF, loErr
TRY
    loF = CREATEOBJECT("FormSigReLcq")
CATCH TO loErr
    =STRTOFILE("CREATEOBJECT ERRO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
        " PROC=" + loErr.Procedure + CHR(13) + CHR(10), gcLogProbe, 1)
ENDTRY

=STRTOFILE("CRIADO vartype=" + VARTYPE(loF) + CHR(13) + CHR(10), gcLogProbe, 1)

IF VARTYPE(loF) = "O"
    =STRTOFILE("MEMBROS: cmg_4c_Botoes=" + TRANSFORM(PEMSTATUS(loF, "cmg_4c_Botoes", 5)) + ;
        " pgf_4c_Paginas=" + TRANSFORM(PEMSTATUS(loF, "pgf_4c_Paginas", 5)) + ;
        " AlternarPagina=" + TRANSFORM(PEMSTATUS(loF, "AlternarPagina", 5)) + ;
        " BtnVisualizarClick=" + TRANSFORM(PEMSTATUS(loF, "BtnVisualizarClick", 5)) + CHR(13) + CHR(10), gcLogProbe, 1)

    =STRTOFILE("ESCOPO: AlternarPagina prot=" + TRANSFORM(PEMSTATUS(loF, "AlternarPagina", 2)) + ;
        " BtnVisualizarClick prot=" + TRANSFORM(PEMSTATUS(loF, "BtnVisualizarClick", 2)) + ;
        " BtnImprimirClick prot=" + TRANSFORM(PEMSTATUS(loF, "BtnImprimirClick", 2)) + ;
        " BtnDocExcelClick prot=" + TRANSFORM(PEMSTATUS(loF, "BtnDocExcelClick", 2)) + ;
        " BtnSairClick prot=" + TRANSFORM(PEMSTATUS(loF, "BtnSairClick", 2)) + ;
        " LimparCampos prot=" + TRANSFORM(PEMSTATUS(loF, "LimparCampos", 2)) + CHR(13) + CHR(10), gcLogProbe, 1)

    *-- Buttons do CommandGroup (4) e icones
    =STRTOFILE("BOTOES: Count=" + TRANSFORM(loF.cmg_4c_Botoes.ButtonCount) + ;
        " B1=[" + loF.cmg_4c_Botoes.Buttons(1).Caption + "]" + ;
        " B2=[" + loF.cmg_4c_Botoes.Buttons(2).Caption + "]" + ;
        " B3=[" + loF.cmg_4c_Botoes.Buttons(3).Caption + "]" + ;
        " B4=[" + loF.cmg_4c_Botoes.Buttons(4).Caption + "]" + CHR(13) + CHR(10), gcLogProbe, 1)

    *-- Filtros criados na Page1
    LOCAL loCnt
    loCnt = loF.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
    =STRTOFILE("FILTROS: cbo=[" + loCnt.cbo_4c_CmbOrdem.Value + "]" + ;
        " chkImprimir=" + TRANSFORM(loCnt.chk_4c_ChkImprimir.Value) + ;
        " chkEmissor=" + TRANSFORM(loCnt.chk_4c_ChkEmissor.Value) + CHR(13) + CHR(10), gcLogProbe, 1)

    *-- Exercitar FormParaRelatorio (PROTECTED - chamar via BtnVisualizarClick
    *-- sem numero de lote, deve recusar via ValidarFiltros/MsgAviso suprimido
    *-- em modo teste) e AlternarPagina (PUBLIC, chamado direto pelo harness)
    loF.AlternarPagina(1)
    =STRTOFILE("ALTERNARPAGINA-OK ActivePage=" + TRANSFORM(loF.pgf_4c_Paginas.ActivePage) + CHR(13) + CHR(10), gcLogProbe, 1)

    loF.this_nNumLote = 0
    loF.BtnVisualizarClick()
    =STRTOFILE("BTNVISUALIZAR-SEM-LOTE-OK (nao travou)" + CHR(13) + CHR(10), gcLogProbe, 1)

    *-- LimparCampos eh PROTECTED (herdado de FormBase) - chamar de fora
    *-- do form estoura "Property LIMPARCAMPOS is not found" mesmo sem o
    *-- modificador explicito no override (feedback_formbase_hooks...).
    *-- Ja foi exercitado indiretamente via InicializarForm -> THIS.LimparCampos().

    loF.Release()
    =STRTOFILE("RELEASE-OK" + CHR(13) + CHR(10), gcLogProbe, 1)
ENDIF

=STRTOFILE("FIM" + CHR(13) + CHR(10), gcLogProbe, 1)
QUIT
