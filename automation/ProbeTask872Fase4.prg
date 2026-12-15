*==============================================================================
* ProbeTask872Fase4.prg - FormSIGREMCD, grade de selecao de Grupos (Fase 4)
*   Maquina sem acesso ao SQL Server 192.168.200.10 (ver memoria
*   P~sqlserver_200_10_inalcancavel_maquina_pipeline) - usa gb_4c_ValidandoUI
*   para instanciar SEM conexao, igual ao ValidarUIFidelity.prg, e prova:
*   1) o form instancia sem erro (estrutura do AddObject/BINDEVENT valida)
*   2) a grade grd_4c_Dados existe, Column1=CheckBox(Check1)/Sparse=.F.
*   3) cursor_4c_Grupos (placeholder) eh GRAVAVEL (REPLACE funciona)
*   4) MarcarDispClick / DesmarcarDispClick alteram todas as linhas
*==============================================================================
PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = "C:\4c\automation\probe_task872_fase4.txt"
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = gp_cSaida + ".vfperr"

LOCAL loc_oForm, loc_oGrid

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

*-- Sem conexao nesta maquina (192.168.200.10 inalcancavel) - forca o
*-- caminho de validacao de UI, que o CarregarGrupos() da Fase 4 respeita
PUBLIC gnConnHandle, gb_4c_ValidandoUI
gnConnHandle      = -1
gb_4c_ValidandoUI = .T.
ON ERROR Reg("ERRO VFP: " + MESSAGE() + " / linha " + TRANSFORM(LINENO()))

GarantirClasse("FormSIGREMCD")
TRY
    loc_oForm = CREATEOBJECT("FormSIGREMCD")
CATCH TO loEx
    Reg("CREATEOBJECT EXCECAO: " + loEx.Message + " / linha " + TRANSFORM(loEx.LineNo) + " / proc " + loEx.Procedure)
    Reg("FIM")
    QUIT
ENDTRY

Reg("VARTYPE(form)=" + VARTYPE(loc_oForm))
IF VARTYPE(loc_oForm) != "O"
    Reg("FIM")
    QUIT
ENDIF

Reg("")
Reg("===== GRADE grd_4c_Dados")
IF PEMSTATUS(loc_oForm.pgf_4c_Paginas.Page1, "grd_4c_Dados", 5)
    loc_oGrid = loc_oForm.pgf_4c_Paginas.Page1.grd_4c_Dados
    Reg("  ColumnCount=" + TRANSFORM(loc_oGrid.ColumnCount))
    Reg("  Column1.CurrentControl=[" + loc_oGrid.Column1.CurrentControl + "]" + ;
        "  Sparse=" + TRANSFORM(loc_oGrid.Column1.Sparse) + ;
        "  ReadOnly=" + TRANSFORM(loc_oGrid.Column1.ReadOnly) + ;
        "  ControlSource=[" + loc_oGrid.Column1.ControlSource + "]")
    Reg("  Column2.ReadOnly=" + TRANSFORM(loc_oGrid.Column2.ReadOnly) + ;
        "  ControlSource=[" + loc_oGrid.Column2.ControlSource + "]")
    Reg("  Column3.ReadOnly=" + TRANSFORM(loc_oGrid.Column3.ReadOnly) + ;
        "  ControlSource=[" + loc_oGrid.Column3.ControlSource + "]")
    Reg("  HeaderHeight=" + TRANSFORM(loc_oGrid.HeaderHeight) + "  RowHeight=" + TRANSFORM(loc_oGrid.RowHeight))
ELSE
    Reg("  grd_4c_Dados AUSENTE <<<<")
ENDIF

Reg("")
Reg("===== BOTOES cmd_4c_MarcarDisp / cmd_4c_DesmarcarDisp")
Reg("  MarcarDisp existe=" + TRANSFORM(PEMSTATUS(loc_oForm.pgf_4c_Paginas.Page1, "cmd_4c_MarcarDisp", 5)))
Reg("  DesmarcarDisp existe=" + TRANSFORM(PEMSTATUS(loc_oForm.pgf_4c_Paginas.Page1, "cmd_4c_DesmarcarDisp", 5)))

*-- Form tem DataSession=2 (privada) - o cursor criado nela so e visivel
*-- entrando nessa sessao (regra "probe_stub_bo_nao_ve_cursor_datasession2").
LOCAL loc_nSessaoAnterior
loc_nSessaoAnterior = SET("DATASESSION")
SET DATASESSION TO (loc_oForm.DataSessionId)

Reg("")
Reg("===== CURSOR cursor_4c_Grupos (placeholder - ValidandoUI, dentro da sessao privada do form)")
IF USED("cursor_4c_Grupos")
    SELECT cursor_4c_Grupos
    Reg("  RECCOUNT=" + TRANSFORM(RECCOUNT()) + "  Buffering=" + TRANSFORM(CURSORGETPROP("Buffering")))

    *-- insere uma linha manualmente, so para testar REPLACE/toggle (nao ha SQL aqui)
    APPEND BLANK
    REPLACE marca WITH 1, codigos WITH "G01", descrs WITH "Grupo Teste"
    GO TOP
    Reg("  apos APPEND BLANK: RECCOUNT=" + TRANSFORM(RECCOUNT()))
ELSE
    Reg("  cursor_4c_Grupos AUSENTE <<<<")
ENDIF

Reg("")
Reg("===== DesmarcarDispClick / MarcarDispClick")
IF USED("cursor_4c_Grupos")
    TRY
        loc_oForm.DesmarcarDispClick()
        SELECT cursor_4c_Grupos
        Reg("  apos Desmarcar: SUM(marca)=" + TRANSFORM(SUM_MARCA()))
    CATCH TO loEx
        Reg("  DesmarcarDispClick EXCECAO: " + loEx.Message)
    ENDTRY

    TRY
        loc_oForm.MarcarDispClick()
        SELECT cursor_4c_Grupos
        Reg("  apos Marcar: SUM(marca)=" + TRANSFORM(SUM_MARCA()))
    CATCH TO loEx
        Reg("  MarcarDispClick EXCECAO: " + loEx.Message)
    ENDTRY
ENDIF

SET DATASESSION TO (loc_nSessaoAnterior)

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("")
    Reg("DIALOGOS" + CHR(9) + LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 800))
ELSE
    Reg("")
    Reg("DIALOGOS" + CHR(9) + "(nenhum)")
ENDIF
Reg("FIM")
QUIT

FUNCTION SUM_MARCA()
    LOCAL loc_nSoma
    loc_nSoma = 0
    SELECT cursor_4c_Grupos
    GO TOP
    SCAN
        loc_nSoma = loc_nSoma + marca
    ENDSCAN
    RETURN loc_nSoma
ENDFUNC

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
