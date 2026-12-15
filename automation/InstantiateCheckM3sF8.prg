*==============================================================================
* InstantiateCheckM3sF8.prg - Prova da Fase 8 de task871 (Formsigrem3s)
*
* NAO chama ConfigurarAmbiente() (bloqueia nesta maquina): carrega a mao so as
* dependencias do form. SQL Server 192.168.200.10 eh inalcancavel aqui, entao
* gb_4c_ValidandoUI/gb_4c_ModoTeste ficam ligados e gnConnHandle = -1.
*
* O que mede:
*   1. CREATEOBJECT do form (Init -> InicializarForm -> LimparCampos)
*   2. WindowType = 0 depois do CREATEOBJECT (o que o TestFormWrapper faz) -
*      so passa porque InicializarForm nao exibe mais o form
*   3. Escopo dos metodos da Fase 8 (PEMSTATUS atributo 2 = PROTECTED): os que
*      o harness chama de FORA tem de ser PUBLIC
*   4. LimparCampos: os 11 filtros nos valores declarados no SCX legado
*   5. HabilitarCampos(.F./.T.) nos 11 campos
*   6. AjustarBotoesPorModo: Buttons(3) segue oculto/desabilitado
*   7. BOParaForm: propriedades do BO voltando para a tela (via subclasse,
*      porque BOParaForm eh PROTECTED na FormBase)
*   8. BtnCancelarClick: limpa os filtros depois de preenchidos
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET EXCLUSIVE OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gb_4c_ValidandoUI
PUBLIC gnConnHandle, gc_4c_UsuarioLogado, go_4c_Sistema

gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\_m3s_f8_dialogs.txt"
gb_4c_ValidandoUI      = .T.
gnConnHandle           = -1
gc_4c_UsuarioLogado    = "TESTE"

LOCAL loc_cLog, loc_cRes, loc_oForm, loc_oErro, loc_oPg
loc_cLog = "C:\4c\automation\_m3s_f8_resultado.txt"
loc_cRes = ""

STRTOFILE("", gc_4c_ArquivoErroTeste)
STRTOFILE("INICIO" + CHR(13) + CHR(10), loc_cLog)

*-- Bootstrap: config.prg so define as globais gc_4c_Caminho*
CD C:\4c\projeto\app\start
DO config.prg

*-- config.prg:118 REDEFINE gb_4c_ValidandoUI = .F. - repor DEPOIS dele, senao
*-- o Init do BO tenta o SELECT de SigCdPam e loga "Connection handle is
*-- invalid" (o BO trata como nao-fatal, mas polui o diagnostico do probe).
gb_4c_ValidandoUI = .T.

SET PATH TO (gcCaminhoBase + "," + gcCaminhoClasses + "," + gcCaminhoUtils + ;
             "," + gcCaminhoForms + "," + gcCaminhoIcones)

SET PROCEDURE TO (gcCaminhoUtils   + "functions.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "messages.prg")      ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "validators.prg")    ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "dataaccess.prg")    ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "businessbase.prg")  ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "relatoriobase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "formbase.prg")      ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "gridbase.prg")      ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormErro.prg")      ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormBuscaAuxiliar.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "sigrem3sBO.prg")    ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "relatorios\Formsigrem3s.prg") ADDITIVE

loc_cRes = loc_cRes + "[1] bootstrap OK" + CHR(13) + CHR(10)
STRTOFILE(loc_cRes, loc_cLog)

*-- 1. Instanciar (usa a subclasse para alcancar os metodos PROTECTED)
loc_oForm = .NULL.
TRY
    loc_oForm = CREATEOBJECT("FormProbeM3sF8")
CATCH TO loc_oErro
    loc_cRes = loc_cRes + "[1] FALHA CREATEOBJECT: " + loc_oErro.Message + ;
        " LN=" + TRANSFORM(loc_oErro.LineNo) + " PROC=" + loc_oErro.Procedure + CHR(13) + CHR(10)
ENDTRY

loc_cRes = loc_cRes + "[1] CREATEOBJECT VARTYPE=" + VARTYPE(loc_oForm) + CHR(13) + CHR(10)
STRTOFILE(loc_cRes, loc_cLog)

IF VARTYPE(loc_oForm) = "O"

    *-- 2. WindowType = 0 (o que o TestFormWrapper faz antes do Show)
    TRY
        loc_oForm.WindowType = 0
        loc_cRes = loc_cRes + "[2] WindowType=0 OK (form nao foi exibido no Init)" + CHR(13) + CHR(10)
    CATCH TO loc_oErro
        loc_cRes = loc_cRes + "[2] FALHA WindowType: " + loc_oErro.Message + CHR(13) + CHR(10)
    ENDTRY

    *-- 3. Escopo dos metodos (atributo 2 = PROTECTED)
    loc_cRes = loc_cRes + "[3] escopo (.T. = PROTECTED):" + CHR(13) + CHR(10) + ;
        "    CarregarLista        = " + TRANSFORM(PEMSTATUS(loc_oForm, "CarregarLista", 2)) + CHR(13) + CHR(10) + ;
        "    HabilitarCampos      = " + TRANSFORM(PEMSTATUS(loc_oForm, "HabilitarCampos", 2)) + CHR(13) + CHR(10) + ;
        "    AjustarBotoesPorModo = " + TRANSFORM(PEMSTATUS(loc_oForm, "AjustarBotoesPorModo", 2)) + CHR(13) + CHR(10) + ;
        "    BtnCancelarClick     = " + TRANSFORM(PEMSTATUS(loc_oForm, "BtnCancelarClick", 2)) + CHR(13) + CHR(10) + ;
        "    BtnBuscarClick       = " + TRANSFORM(PEMSTATUS(loc_oForm, "BtnBuscarClick", 2)) + CHR(13) + CHR(10) + ;
        "    BtnSalvarClick       = " + TRANSFORM(PEMSTATUS(loc_oForm, "BtnSalvarClick", 2)) + CHR(13) + CHR(10) + ;
        "    AlternarPagina       = " + TRANSFORM(PEMSTATUS(loc_oForm, "AlternarPagina", 2)) + CHR(13) + CHR(10)
    STRTOFILE(loc_cRes, loc_cLog)

    *-- 4. Estado dos filtros logo apos o Init (LimparCampos rodou la)
    loc_cRes = loc_cRes + "[4] " + loc_oForm.DumpFiltros("pos-Init") + CHR(13) + CHR(10)
    STRTOFILE(loc_cRes, loc_cLog)

    *-- 5. HabilitarCampos nos dois sentidos
    TRY
        loc_oForm.HabilitarCampos(.F.)
        loc_cRes = loc_cRes + "[5] apos HabilitarCampos(.F.): habilitados=" + ;
            TRANSFORM(loc_oForm.ContarCamposHabilitados()) + " de 11" + CHR(13) + CHR(10)
        loc_oForm.HabilitarCampos(.T.)
        loc_cRes = loc_cRes + "[5] apos HabilitarCampos(.T.): habilitados=" + ;
            TRANSFORM(loc_oForm.ContarCamposHabilitados()) + " de 11" + CHR(13) + CHR(10)
        loc_oForm.HabilitarCampos()
        loc_cRes = loc_cRes + "[5] apos HabilitarCampos() sem arg: habilitados=" + ;
            TRANSFORM(loc_oForm.ContarCamposHabilitados()) + " de 11" + CHR(13) + CHR(10)
    CATCH TO loc_oErro
        loc_cRes = loc_cRes + "[5] FALHA HabilitarCampos: " + loc_oErro.Message + ;
            " LN=" + TRANSFORM(loc_oErro.LineNo) + CHR(13) + CHR(10)
    ENDTRY
    STRTOFILE(loc_cRes, loc_cLog)

    *-- 6. AjustarBotoesPorModo + CarregarLista
    TRY
        loc_oForm.AjustarBotoesPorModo()
        loc_cRes = loc_cRes + "[6] Buttons(1).Enabled=" + TRANSFORM(loc_oForm.cmg_4c_Botoes.Buttons(1).Enabled) + ;
            " Buttons(2).Enabled=" + TRANSFORM(loc_oForm.cmg_4c_Botoes.Buttons(2).Enabled) + ;
            " Buttons(3).Enabled=" + TRANSFORM(loc_oForm.cmg_4c_Botoes.Buttons(3).Enabled) + ;
            " Buttons(3).Visible=" + TRANSFORM(loc_oForm.cmg_4c_Botoes.Buttons(3).Visible) + ;
            " Buttons(4).Enabled=" + TRANSFORM(loc_oForm.cmg_4c_Botoes.Buttons(4).Enabled) + CHR(13) + CHR(10)
        loc_cRes = loc_cRes + "[6] CarregarLista retorno=" + TRANSFORM(loc_oForm.CarregarLista()) + ;
            " ActivePage=" + TRANSFORM(loc_oForm.pgf_4c_Paginas.ActivePage) + CHR(13) + CHR(10)
    CATCH TO loc_oErro
        loc_cRes = loc_cRes + "[6] FALHA: " + loc_oErro.Message + " LN=" + TRANSFORM(loc_oErro.LineNo) + CHR(13) + CHR(10)
    ENDTRY
    STRTOFILE(loc_cRes, loc_cLog)

    *-- 7. BOParaForm: povoar o BO e ver os 11 filtros voltarem para a tela
    TRY
        WITH loc_oForm.this_oRelatorio
            .this_cProdutoInicial   = "PRO0001"
            .this_cDsProdutoInicial = "PRODUTO INICIAL"
            .this_cProdutoFinal     = "PRO0009"
            .this_cDsProdutoFinal   = "PRODUTO FINAL"
            .this_cCdGrEstoque      = "GR1"
            .this_cDsGrEstoque      = "GRUPO ESTOQUE"
            .this_cCdEstoque        = "CT1"
            .this_cDsEstoque        = "CONTA ESTOQUE"
            .this_dDataInicial      = DATE() - 30
            .this_dDataFinal        = DATE()
            .this_nFicha            = 42
        ENDWITH
        loc_oForm.ChamarBOParaForm()
        loc_cRes = loc_cRes + "[7] " + loc_oForm.DumpFiltros("pos-BOParaForm") + CHR(13) + CHR(10)
    CATCH TO loc_oErro
        loc_cRes = loc_cRes + "[7] FALHA BOParaForm: " + loc_oErro.Message + ;
            " LN=" + TRANSFORM(loc_oErro.LineNo) + " PROC=" + loc_oErro.Procedure + CHR(13) + CHR(10)
    ENDTRY
    STRTOFILE(loc_cRes, loc_cLog)

    *-- 7b. FormParaBO (funil para FormParaRelatorio) le a tela de volta
    TRY
        loc_oForm.this_oRelatorio.this_nFicha = 0
        loc_oForm.ChamarFormParaBO()
        loc_cRes = loc_cRes + "[7b] FormParaBO -> BO.this_nFicha=" + ;
            TRANSFORM(loc_oForm.this_oRelatorio.this_nFicha) + ;
            " BO.this_cProdutoInicial=[" + loc_oForm.this_oRelatorio.this_cProdutoInicial + "]" + CHR(13) + CHR(10)
    CATCH TO loc_oErro
        loc_cRes = loc_cRes + "[7b] FALHA FormParaBO: " + loc_oErro.Message + ;
            " LN=" + TRANSFORM(loc_oErro.LineNo) + CHR(13) + CHR(10)
    ENDTRY
    STRTOFILE(loc_cRes, loc_cLog)

    *-- 8. BtnCancelarClick limpa a tela preenchida
    TRY
        loc_oForm.BtnCancelarClick()
        loc_cRes = loc_cRes + "[8] " + loc_oForm.DumpFiltros("pos-BtnCancelarClick") + CHR(13) + CHR(10)
    CATCH TO loc_oErro
        loc_cRes = loc_cRes + "[8] FALHA BtnCancelarClick: " + loc_oErro.Message + ;
            " LN=" + TRANSFORM(loc_oErro.LineNo) + " PROC=" + loc_oErro.Procedure + CHR(13) + CHR(10)
    ENDTRY
    STRTOFILE(loc_cRes, loc_cLog)

    loc_oForm.Release()
ENDIF

loc_cRes = loc_cRes + "FIM" + CHR(13) + CHR(10)
STRTOFILE(loc_cRes, loc_cLog)

QUIT


*==============================================================================
* Subclasse de teste: expoe os metodos PROTECTED da Fase 8 e instrumenta a
* leitura dos 11 filtros. PROTECTED eh alcancavel de DENTRO da subclasse.
*==============================================================================
DEFINE CLASS FormProbeM3sF8 AS Formsigrem3s

    PROCEDURE ChamarBOParaForm()
        THIS.BOParaForm()
    ENDPROC

    PROCEDURE ChamarFormParaBO()
        THIS.FormParaBO()
    ENDPROC

    FUNCTION DumpFiltros(par_cQuando)
        LOCAL loc_oPg, loc_cTxt
        loc_oPg = THIS.pgf_4c_Paginas.Page1
        loc_cTxt = par_cQuando + ": " + ;
            "ProdI=[" + TRANSFORM(loc_oPg.cnt_4c_MatInicial.txt_4c_Produto.Value) + "]" + ;
            " DProdI=[" + TRANSFORM(loc_oPg.cnt_4c_MatInicial.txt_4c_Dproduto.Value) + "]" + ;
            " ProdF=[" + TRANSFORM(loc_oPg.cnt_4c_MatFinal.txt_4c_Produto.Value) + "]" + ;
            " DProdF=[" + TRANSFORM(loc_oPg.cnt_4c_MatFinal.txt_4c_Dproduto.Value) + "]" + ;
            " CdGr=[" + TRANSFORM(loc_oPg.txt_4c__Cd_GrEstoque.Value) + "]" + ;
            " DsGr=[" + TRANSFORM(loc_oPg.txt_4c__Ds_GrEstoque.Value) + "]" + ;
            " CdCt=[" + TRANSFORM(loc_oPg.txt_4c__cd_estoque.Value) + "]" + ;
            " DsCt=[" + TRANSFORM(loc_oPg.txt_4c__ds_estoque.Value) + "]" + ;
            " DtI=[" + TRANSFORM(loc_oPg.cnt_4c_DataInicial.txt_4c_Data.Value) + "]" + ;
            " tipoDtI=" + VARTYPE(loc_oPg.cnt_4c_DataInicial.txt_4c_Data.Value) + ;
            " DtF=[" + TRANSFORM(loc_oPg.cnt_4c_DataFinal.txt_4c_Data.Value) + "]" + ;
            " Ficha=[" + TRANSFORM(loc_oPg.cnt_4c_Ficha.txt_4c_Ficha.Value) + "]"
        RETURN loc_cTxt
    ENDFUNC

    FUNCTION ContarCamposHabilitados()
        LOCAL loc_oPg, loc_nCount
        loc_oPg    = THIS.pgf_4c_Paginas.Page1
        loc_nCount = 0
        loc_nCount = loc_nCount + IIF(loc_oPg.cnt_4c_MatInicial.txt_4c_Produto.Enabled, 1, 0)
        loc_nCount = loc_nCount + IIF(loc_oPg.cnt_4c_MatInicial.txt_4c_Dproduto.Enabled, 1, 0)
        loc_nCount = loc_nCount + IIF(loc_oPg.cnt_4c_MatFinal.txt_4c_Produto.Enabled, 1, 0)
        loc_nCount = loc_nCount + IIF(loc_oPg.cnt_4c_MatFinal.txt_4c_Dproduto.Enabled, 1, 0)
        loc_nCount = loc_nCount + IIF(loc_oPg.txt_4c__Cd_GrEstoque.Enabled, 1, 0)
        loc_nCount = loc_nCount + IIF(loc_oPg.txt_4c__Ds_GrEstoque.Enabled, 1, 0)
        loc_nCount = loc_nCount + IIF(loc_oPg.txt_4c__cd_estoque.Enabled, 1, 0)
        loc_nCount = loc_nCount + IIF(loc_oPg.txt_4c__ds_estoque.Enabled, 1, 0)
        loc_nCount = loc_nCount + IIF(loc_oPg.cnt_4c_DataInicial.txt_4c_Data.Enabled, 1, 0)
        loc_nCount = loc_nCount + IIF(loc_oPg.cnt_4c_DataFinal.txt_4c_Data.Enabled, 1, 0)
        loc_nCount = loc_nCount + IIF(loc_oPg.cnt_4c_Ficha.txt_4c_Ficha.Enabled, 1, 0)
        RETURN loc_nCount
    ENDFUNC

ENDDEFINE
