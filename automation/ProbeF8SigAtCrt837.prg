*-- Probe da Fase 8 do FormSigAtCrt (task837): exercita os metodos NOVOS sem
*-- banco. gb_4c_ModoTeste + gc_4c_ArquivoErroTeste suprimem os modais de
*-- messages.prg (senao MsgAviso penduraria o VFP headless).
*-- FormParaBO / BOParaForm sao PROTECTED por heranca de FormBase: so dao para
*-- ser chamados de DENTRO da classe, por isso a subclasse ProbeSigAtCrt.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
PUBLIC gcL, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gnConnHandle
gcL = "C:\4c\automation\probe_f8_837.txt"
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe_f8_837_avisos.txt"
ERASE (gc_4c_ArquivoErroTeste)
gb_4c_ModoTeste = .T.
STRTOFILE("INICIO " + TTOC(DATETIME()) + CHR(13) + CHR(10), gcL)
SET ALTERNATE TO "C:\4c\automation\probe_f8_837_console.txt"
SET ALTERNATE ON

DO ("C:\4c\projeto\app\start\config.prg")
ConfigurarAmbiente()
gnConnHandle = -1
GarantirClasse("FormSigAtCrt")

LOCAL loF, loPg, loE
loF = .NULL.
TRY
    loF = CREATEOBJECT("ProbeSigAtCrt")
CATCH TO loE
    L8("EXCEPTION no CREATEOBJECT: " + loE.Message + " linha " + TRANSFORM(loE.LineNo))
ENDTRY

L8("form VARTYPE=" + VARTYPE(loF))

IF VARTYPE(loF) = "O"
    loPg = loF.pgf_4c_Paginas.Page1

    *-- 1) ESCOPO (atributo 2 = Protected). O que o TesteAutomatico chama de
    *--    FORA tem de dar .F.; os hooks de FormBase dao .T. (herdado).
    L8("--- escopo: esperado .F. ---")
    L8("CarregarLista PROTECTED="        + TRANSFORM(PEMSTATUS(loF, "CarregarLista", 2)))
    L8("HabilitarCampos PROTECTED="      + TRANSFORM(PEMSTATUS(loF, "HabilitarCampos", 2)))
    L8("AjustarBotoesPorModo PROTECTED=" + TRANSFORM(PEMSTATUS(loF, "AjustarBotoesPorModo", 2)))
    L8("BtnBuscarClick PROTECTED="       + TRANSFORM(PEMSTATUS(loF, "BtnBuscarClick", 2)))
    L8("BtnSalvarClick PROTECTED="       + TRANSFORM(PEMSTATUS(loF, "BtnSalvarClick", 2)))
    L8("BtnCancelarClick PROTECTED="     + TRANSFORM(PEMSTATUS(loF, "BtnCancelarClick", 2)))
    L8("--- escopo: esperado .T. (hooks de FormBase) ---")
    L8("FormParaBO existe=" + TRANSFORM(PEMSTATUS(loF, "FormParaBO", 5)) + ;
       " PROTECTED=" + TRANSFORM(PEMSTATUS(loF, "FormParaBO", 2)))
    L8("BOParaForm existe=" + TRANSFORM(PEMSTATUS(loF, "BOParaForm", 5)) + ;
       " PROTECTED=" + TRANSFORM(PEMSTATUS(loF, "BOParaForm", 2)))

    *-- 2) Estado inicial (LimparCampos do Init): mes ANTERIOR completo
    L8("--- estado inicial ---")
    L8("DtInicial=" + DTOC(loPg.txt_4c_DtInicial.Value) + ;
       " DtFinal="  + DTOC(loPg.txt_4c_DtFinal.Value) + ;
       " Ordem="    + TRANSFORM(loPg.obj_4c_OptOrdem.Value) + ;
       " Sint="     + TRANSFORM(loPg.obj_4c_OptSintetico.Value))

    *-- 3) CarregarLista (sem grid: reconsolida a pagina de filtros)
    L8("CarregarLista() = " + TRANSFORM(loF.CarregarLista()))
    L8("NomCli.Enabled apos CarregarLista (Cliente vazio -> .T.) = " + ;
       TRANSFORM(loPg.txt_4c_NomCli.Enabled))

    *-- 4) HabilitarCampos(.F.) -> todos fechados
    loF.HabilitarCampos(.F.)
    L8("--- HabilitarCampos(.F.) ---")
    L8("DtIni=" + TRANSFORM(loPg.txt_4c_DtInicial.Enabled) + ;
       " DtFim=" + TRANSFORM(loPg.txt_4c_DtFinal.Enabled) + ;
       " Cli="   + TRANSFORM(loPg.txt_4c_Cliente.Enabled) + ;
       " Nom="   + TRANSFORM(loPg.txt_4c_NomCli.Enabled) + ;
       " Tec="   + TRANSFORM(loPg.txt_4c_Tecnico.Enabled) + ;
       " Cla="   + TRANSFORM(loPg.txt_4c_Class.Enabled) + ;
       " Ord="   + TRANSFORM(loPg.obj_4c_OptOrdem.Enabled) + ;
       " Sin="   + TRANSFORM(loPg.obj_4c_OptSintetico.Enabled))

    *-- 5) HabilitarCampos(.T.) -> todos abertos (NomCli segue o When legado)
    loF.HabilitarCampos(.T.)
    L8("--- HabilitarCampos(.T.) com Cliente VAZIO ---")
    L8("DtIni=" + TRANSFORM(loPg.txt_4c_DtInicial.Enabled) + ;
       " Nom="   + TRANSFORM(loPg.txt_4c_NomCli.Enabled) + ;
       " Sin="   + TRANSFORM(loPg.obj_4c_OptSintetico.Enabled))

    *-- 6) When legado: Cliente preenchido FECHA o campo de nome
    loPg.txt_4c_Cliente.Value = "0000000123"
    loF.HabilitarCampos(.T.)
    L8("--- HabilitarCampos(.T.) com Cliente PREENCHIDO ---")
    L8("Nom.Enabled (esperado .F.) = " + TRANSFORM(loPg.txt_4c_NomCli.Enabled))

    *-- 7) Ordem 6 (OptOrdem.Valid legado): sintetico forcado em 1 e desabilitado,
    *--    e HabilitarCampos(.T.) NAO pode reabrir
    loPg.obj_4c_OptOrdem.Value     = 6
    loPg.obj_4c_OptSintetico.Value = 2
    loF.AjustarDependenciaSintetico()
    L8("--- ordem 6 ---")
    L8("Sint.Value (esperado 1) = " + TRANSFORM(loPg.obj_4c_OptSintetico.Value) + ;
       " Sint.Enabled (esperado .F.) = " + TRANSFORM(loPg.obj_4c_OptSintetico.Enabled))
    loF.HabilitarCampos(.T.)
    L8("apos HabilitarCampos(.T.): Sint.Enabled (esperado .F.) = " + ;
       TRANSFORM(loPg.obj_4c_OptSintetico.Enabled))

    *-- 8) AjustarBotoesPorModo: os 4 botoes do relatorio sempre vivos
    loF.cmg_4c_Botoes.Buttons(1).Enabled = .F.
    loF.AjustarBotoesPorModo()
    L8("--- AjustarBotoesPorModo ---")
    L8("B1=" + TRANSFORM(loF.cmg_4c_Botoes.Buttons(1).Enabled) + ;
       " B2=" + TRANSFORM(loF.cmg_4c_Botoes.Buttons(2).Enabled) + ;
       " B3=" + TRANSFORM(loF.cmg_4c_Botoes.Buttons(3).Enabled) + ;
       " B4=" + TRANSFORM(loF.cmg_4c_Botoes.Buttons(4).Enabled))

    *-- 9) FormParaBO (hook PROTECTED, via subclasse) -> BO recebe os 8 filtros
    loPg.txt_4c_Tecnico.Value      = "OPER01"
    loPg.txt_4c_Class.Value        = "CLS1"
    loPg.obj_4c_OptOrdem.Value     = 3
    loPg.obj_4c_OptSintetico.Value = 2
    L8("--- FormParaBO ---")
    L8("FormParaBO() = " + TRANSFORM(loF.ProbeFormParaBO()))
    WITH loF.this_oRelatorio
        L8("BO: DtIni=" + DTOC(.this_dDtInicial) + " DtFim=" + DTOC(.this_dDtFinal) + ;
           " Cli=["   + ALLTRIM(.this_cCliente) + "]" + ;
           " Nom=["   + ALLTRIM(.this_cNomCli) + "]" + ;
           " Tec=["   + ALLTRIM(.this_cTecnico) + "]" + ;
           " Cla=["   + ALLTRIM(.this_cClass) + "]" + ;
           " Ordem="  + TRANSFORM(.this_nOrdem) + ;
           " Sint="   + TRANSFORM(.this_nSintetico))
    ENDWITH

    *-- 10) BOParaForm: round-trip. Zera a tela, le do BO e confere que voltou
    loPg.txt_4c_Cliente.Value      = ""
    loPg.txt_4c_Tecnico.Value      = ""
    loPg.txt_4c_Class.Value        = ""
    loPg.obj_4c_OptOrdem.Value     = 1
    loPg.obj_4c_OptSintetico.Value = 1
    L8("--- BOParaForm (round-trip) ---")
    L8("BOParaForm() = " + TRANSFORM(loF.ProbeBOParaForm()))
    L8("tela: DtIni=" + DTOC(loPg.txt_4c_DtInicial.Value) + ;
       " Cli=["   + ALLTRIM(loPg.txt_4c_Cliente.Value) + "]" + ;
       " Tec=["   + ALLTRIM(loPg.txt_4c_Tecnico.Value) + "]" + ;
       " Cla=["   + ALLTRIM(loPg.txt_4c_Class.Value) + "]" + ;
       " Ordem="  + TRANSFORM(loPg.obj_4c_OptOrdem.Value) + ;
       " Sint="   + TRANSFORM(loPg.obj_4c_OptSintetico.Value))

    *-- 11) BOParaForm com BO VIRGEM nao pode APAGAR a tela
    loF.ProbeZerarBO()
    loPg.txt_4c_Cliente.Value = "9999999999"
    L8("--- BOParaForm com BO virgem ---")
    L8("BOParaForm() (esperado .F.) = " + TRANSFORM(loF.ProbeBOParaForm()))
    L8("Cliente preservado (esperado 9999999999) = [" + ;
       ALLTRIM(loPg.txt_4c_Cliente.Value) + "]")

    *-- 12) BtnCancelarClick: devolve a tela ao estado do Init e NAO fecha
    loF.BtnCancelarClick()
    L8("--- apos BtnCancelarClick ---")
    L8("DtInicial=" + DTOC(loPg.txt_4c_DtInicial.Value) + ;
       " DtFinal="  + DTOC(loPg.txt_4c_DtFinal.Value) + ;
       " Cli=["     + ALLTRIM(loPg.txt_4c_Cliente.Value) + "]" + ;
       " Tec=["     + ALLTRIM(loPg.txt_4c_Tecnico.Value) + "]" + ;
       " Ordem="    + TRANSFORM(loPg.obj_4c_OptOrdem.Value))
    L8("form ainda vivo apos Cancelar = " + TRANSFORM(VARTYPE(loF) = "O"))

    *-- 13) BtnBuscarClick / BtnSalvarClick: sem conexao, os guards tem de
    *--     barrar ANTES do REPORT FORM (nenhuma excecao, so aviso/erro)
    loPg.txt_4c_DtInicial.Value = {}
    L8("--- BtnBuscarClick com data VAZIA (deve barrar no ValidarFiltros) ---")
    loF.BtnBuscarClick()
    L8("BtnBuscarClick retornou sem excecao")
    L8("--- BtnSalvarClick com data VAZIA (deve barrar no ValidarFiltros) ---")
    loF.BtnSalvarClick()
    L8("BtnSalvarClick retornou sem excecao")

    *-- 14) AlternarPagina continua funcionando
    loF.AlternarPagina(1)
    L8("ActivePage=" + TRANSFORM(loF.pgf_4c_Paginas.ActivePage))

    loF.Release()
    L8("Release OK")
ENDIF

SET ALTERNATE OFF
SET ALTERNATE TO
L8("FIM")
QUIT

PROCEDURE L8(pc)
    STRTOFILE(pc + CHR(13) + CHR(10), gcL, 1)
ENDPROC

*-- Subclasse de teste: alcanca os hooks PROTECTED de FormBase que um script
*-- solto NAO alcanca (feedback_formbase_hooks_protected_nao_alargam).
DEFINE CLASS ProbeSigAtCrt AS FormSigAtCrt
    PROCEDURE ProbeFormParaBO()
        RETURN THIS.FormParaBO()
    ENDPROC

    PROCEDURE ProbeBOParaForm()
        RETURN THIS.BOParaForm()
    ENDPROC

    PROCEDURE ProbeZerarBO()
        WITH THIS.this_oRelatorio
            .this_dDtInicial = {}
            .this_dDtFinal   = {}
            .this_cCliente   = ""
            .this_cNomCli    = ""
            .this_cTecnico   = ""
            .this_cClass     = ""
        ENDWITH
    ENDPROC
ENDDEFINE
