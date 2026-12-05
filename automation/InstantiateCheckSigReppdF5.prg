*==============================================================================
* InstantiateCheckSigReppdF5.prg - Probe da Fase 5/8 do FormSIGREPPD
* (campos dos containers de filtro criados por ConfigurarPaginaDados).
*
* SQL Server 192.168.200.10 eh inalcancavel nesta maquina, entao o probe roda
* com gb_4c_ValidandoUI = .T. (CarregarLista pulado). O que se prova aqui eh
* que o Init nao quebra em cadeia e que cada campo nasceu com a geometria, o
* tipo de Value e as propriedades de entrada que o dump legado declara.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
CLOSE ALL
CLEAR ALL

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gc_4c_ProbeLog
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\InstantiateCheckSigReppdF5_err.txt"
gc_4c_ProbeLog         = "C:\4c\automation\InstantiateCheckSigReppdF5.txt"

STRTOFILE("CK1 pre-config" + CHR(13) + CHR(10), gc_4c_ProbeLog)

ON ERROR DO ProbeErro WITH ERROR(), MESSAGE(), LINENO(), PROGRAM()

CD C:\4c\projeto\app\start
DO config.prg
= ProbeAnota("CK2 pos-config")

PUBLIC gb_4c_ValidandoUI
gb_4c_ValidandoUI = .T.

LOCAL loc_cPath
loc_cPath = gcCaminhoBase + "," + gcCaminhoClasses + "," + gcCaminhoUtils + "," + ;
            gcCaminhoForms + "," + gcCaminhoIcones
SET PATH TO (loc_cPath)

SET PROCEDURE TO (gcCaminhoClasses + "dataaccess.prg")        ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "businessbase.prg")      ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "relatoriobase.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "formbase.prg")          ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "gridbase.prg")          ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormBuscaAuxiliar.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormErro.prg")          ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "functions.prg")         ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "messages.prg")          ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "validators.prg")        ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "SIGREPPDBO.prg")        ADDITIVE
SET PROCEDURE TO (gcCaminhoForms   + "relatorios\FormSIGREPPD.prg") ADDITIVE
= ProbeAnota("CK3 pos-setprocedure")

PUBLIC gnConnHandle
gnConnHandle = -1

PUBLIC goForm
goForm = .NULL.

TRY
    goForm = CREATEOBJECT("FormSIGREPPD")
CATCH TO loErr
    = ProbeAnota("EXCECAO CREATEOBJECT: " + loErr.Message + " Ln=" + ;
                 TRANSFORM(loErr.LineNo) + " Proc=" + loErr.Procedure)
ENDTRY

IF VARTYPE(goForm) != "O"
    = ProbeAnota("1 INSTANCIA FALHOU VARTYPE=" + VARTYPE(goForm))
ELSE
    = ProbeAnota("1 INSTANCIA OK BaseClass=" + goForm.BaseClass + ;
                 " Caption=[" + goForm.Caption + "]")

    LOCAL loc_oPg
    loc_oPg = goForm.pgf_4c_Paginas.Page1

    *-- 2. Quantos controles cada container de filtro recebeu
    = ProbeAnota("2 ControlCount: Produto=" + TRANSFORM(loc_oPg.cnt_4c_Produto.ControlCount) + ;
        " Geral="       + TRANSFORM(loc_oPg.cnt_4c_Geral.ControlCount)        + ;
        " Observacao="  + TRANSFORM(loc_oPg.cnt_4c__Observacao.ControlCount)  + ;
        " SelTpGOp="    + TRANSFORM(loc_oPg.cnt_4c_SelTpGOp.ControlCount)     + ;
        " Envelope="    + TRANSFORM(loc_oPg.cnt_4c_Envelope.ControlCount)     + ;
        " Pedido="      + TRANSFORM(loc_oPg.cnt_4c_Pedido.ControlCount)       + ;
        " GrdGrupo="    + TRANSFORM(loc_oPg.cnt_4c_GrdGrupo.ControlCount)     + ;
        " FSintetico="  + TRANSFORM(loc_oPg.cnt_4c_FSintetico.ControlCount)   + ;
        " Resumo="      + TRANSFORM(loc_oPg.cnt_4c_Resumo.ControlCount)       + ;
        " Periodo="     + TRANSFORM(loc_oPg.cnt_4c__Periodo.ControlCount))

    *-- 3. Campos NUMERICOS do dump (Value = 0) - casam com this_n* do BO
    = ProbeAnota("3 Tipos numericos: CodObs=" + VARTYPE(loc_oPg.cnt_4c__Observacao.txt_4c_CodObs.Value) + ;
        " Envelope="     + VARTYPE(loc_oPg.cnt_4c_Envelope.txt_4c_Envelope.Value) + ;
        " PedidoNumero=" + VARTYPE(loc_oPg.cnt_4c_Pedido.txt_4c_Numero.Value) + ;
        " FSintNumero="  + VARTYPE(loc_oPg.cnt_4c_FSintetico.txt_4c_Numero.Value) + ;
        "  (esperado N em todos)")

    *-- 4. Campos de DATA do dump (Value = {}) - classe fweditdata
    = ProbeAnota("4 Tipos de data: FSint.dt_inicial=" + VARTYPE(loc_oPg.cnt_4c_FSintetico.txt_4c__dt_inicial.Value) + ;
        " FSint.dt_final=" + VARTYPE(loc_oPg.cnt_4c_FSintetico.txt_4c__dt_final.Value) + ;
        " Periodo.DtI="    + VARTYPE(loc_oPg.cnt_4c__Periodo.txt_4c_DtI.Value) + ;
        " Periodo.DtF="    + VARTYPE(loc_oPg.cnt_4c__Periodo.txt_4c_DtF.Value) + ;
        "  (esperado D em todos)")

    *-- 5. InputMask / Format / MaxLength transcritos (regras #49 e #19)
    = ProbeAnota("5 CodObs InputMask=[" + loc_oPg.cnt_4c__Observacao.txt_4c_CodObs.InputMask + ;
        "] Alignment=" + TRANSFORM(loc_oPg.cnt_4c__Observacao.txt_4c_CodObs.Alignment) + ;
        " Margin=" + TRANSFORM(loc_oPg.cnt_4c__Observacao.txt_4c_CodObs.Margin) + ;
        "  (esperado 999 / 3 / 0)")

    = ProbeAnota("6 Envelope Format=[" + loc_oPg.cnt_4c_Envelope.txt_4c_Envelope.Format + ;
        "] InputMask=[" + loc_oPg.cnt_4c_Envelope.txt_4c_Envelope.InputMask + ;
        "] Class MaxLength=" + TRANSFORM(loc_oPg.cnt_4c_Envelope.txt_4c_Class.MaxLength) + ;
        "  (esperado K / 999999 / 3)")

    = ProbeAnota("7 Produto cd_grupo Format=[" + loc_oPg.cnt_4c_Produto.txt_4c__cd_grupo.Format + ;
        "] MaxLength=" + TRANSFORM(loc_oPg.cnt_4c_Produto.txt_4c__cd_grupo.MaxLength) + ;
        " FontSize=" + TRANSFORM(loc_oPg.cnt_4c_Produto.txt_4c__cd_grupo.FontSize) + ;
        " | produto MaxLength=" + TRANSFORM(loc_oPg.cnt_4c_Produto.txt_4c_Produto.MaxLength) + ;
        "  (esperado K! / 3 / 9 / 14)")

    = ProbeAnota("8 SpecialEffect: Produto.produto=" + TRANSFORM(loc_oPg.cnt_4c_Produto.txt_4c_Produto.SpecialEffect) + ;
        " Periodo.DtI=" + TRANSFORM(loc_oPg.cnt_4c__Periodo.txt_4c_DtI.SpecialEffect) + ;
        "  (esperado 1 / 0)")

    *-- 9/10. Geometria de amostra, conferida contra o dump
    = ProbeAnota("9 FSint Grupo T/L/W/H=" + ;
        TRANSFORM(loc_oPg.cnt_4c_FSintetico.txt_4c_Grupo.Top) + "/" + ;
        TRANSFORM(loc_oPg.cnt_4c_FSintetico.txt_4c_Grupo.Left) + "/" + ;
        TRANSFORM(loc_oPg.cnt_4c_FSintetico.txt_4c_Grupo.Width) + "/" + ;
        TRANSFORM(loc_oPg.cnt_4c_FSintetico.txt_4c_Grupo.Height) + ;
        " | Dconta T/L/W=" + ;
        TRANSFORM(loc_oPg.cnt_4c_FSintetico.txt_4c_Dconta.Top) + "/" + ;
        TRANSFORM(loc_oPg.cnt_4c_FSintetico.txt_4c_Dconta.Left) + "/" + ;
        TRANSFORM(loc_oPg.cnt_4c_FSintetico.txt_4c_Dconta.Width) + ;
        "  (esperado 8/95/82/23 e 8/274/309)")

    = ProbeAnota("10 Periodo DtI T/L/W/H=" + ;
        TRANSFORM(loc_oPg.cnt_4c__Periodo.txt_4c_DtI.Top) + "/" + ;
        TRANSFORM(loc_oPg.cnt_4c__Periodo.txt_4c_DtI.Left) + "/" + ;
        TRANSFORM(loc_oPg.cnt_4c__Periodo.txt_4c_DtI.Width) + "/" + ;
        TRANSFORM(loc_oPg.cnt_4c__Periodo.txt_4c_DtI.Height) + ;
        " | DtF Left=" + TRANSFORM(loc_oPg.cnt_4c__Periodo.txt_4c_DtF.Left) + ;
        "  (esperado 19/8/80/23 e 99)")

    *-- 11. Separador de intervalo de datas = CHR(224) (a-grave)
    = ProbeAnota("11 Separadores: FSint asc=" + ;
        TRANSFORM(ASC(loc_oPg.cnt_4c_FSintetico.lbl_4c_Lbl_periodo_a.Caption)) + ;
        " Periodo asc=" + TRANSFORM(ASC(loc_oPg.cnt_4c__Periodo.lbl_4c_Lbl_periodo_a.Caption)) + ;
        "  (esperado 224 nos dois)")

    *-- 12/13/14. Labels: ForeColor canonico, AutoSize desligado (#12/#23)
    = ProbeAnota("12 FSint Say1 ForeColor=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.lbl_4c_Label1.ForeColor) + ;
        " AutoSize=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.lbl_4c_Label1.AutoSize) + ;
        " Alignment=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.lbl_4c_Label1.Alignment) + ;
        " Caption=[" + loc_oPg.cnt_4c_FSintetico.lbl_4c_Label1.Caption + "]" + ;
        "  (esperado " + TRANSFORM(RGB(90,90,90)) + " / .F. / 0 / Grupo/Conta :)")

    = ProbeAnota("13 Say_Conta FontSize=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.lbl_4c__Conta.FontSize) + ;
        " Caption=[" + loc_oPg.cnt_4c_FSintetico.lbl_4c__Conta.Caption + "]" + ;
        " | Periodo lbl FontBold=" + TRANSFORM(loc_oPg.cnt_4c__Periodo.lbl_4c_Lbl_periodo.FontBold) + ;
        " Caption=[" + loc_oPg.cnt_4c__Periodo.lbl_4c_Lbl_periodo.Caption + "]" + ;
        "  (esperado 14 / barra / .T. / Periodo de Encerramento)")

    = ProbeAnota("14 Say5 opaco BackStyle=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.lbl_4c_Label5.BackStyle) + ;
        " BackColor=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.lbl_4c_Label5.BackColor) + ;
        "  (esperado 1 / " + TRANSFORM(RGB(255,255,255)) + ")")

    *-- 15..18. OptionGroups: ButtonCount / Value / SpecialEffect / Captions
    = ProbeAnota("15 opt_tppro Btn=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.obj_4c_Opt_tppro.ButtonCount) + ;
        " Value=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.obj_4c_Opt_tppro.Value) + ;
        " BorderStyle=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.obj_4c_Opt_tppro.BorderStyle) + ;
        " B1=[" + loc_oPg.cnt_4c_FSintetico.obj_4c_Opt_tppro.Buttons(1).Caption + ;
        "] B2=[" + loc_oPg.cnt_4c_FSintetico.obj_4c_Opt_tppro.Buttons(2).Caption + ;
        "] B3=[" + loc_oPg.cnt_4c_FSintetico.obj_4c_Opt_tppro.Buttons(3).Caption + "]" + ;
        "  (esperado 3 / 3 / 1)")

    = ProbeAnota("16 Opt_Ordem FSint Btn=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.obj_4c_Opt_Ordem.ButtonCount) + ;
        " Value=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.obj_4c_Opt_Ordem.Value) + ;
        " B1=[" + loc_oPg.cnt_4c_FSintetico.obj_4c_Opt_Ordem.Buttons(1).Caption + ;
        "] B2=[" + loc_oPg.cnt_4c_FSintetico.obj_4c_Opt_Ordem.Buttons(2).Caption + "]" + ;
        " B1ForeColor=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.obj_4c_Opt_Ordem.Buttons(1).ForeColor) + ;
        "  (esperado 2 / 1 / Fase / " + TRANSFORM(RGB(90,90,90)) + ")")

    = ProbeAnota("17 Opt_Foto Produto Btn=" + TRANSFORM(loc_oPg.cnt_4c_Produto.obj_4c_Opt_Foto.ButtonCount) + ;
        " Value=" + TRANSFORM(loc_oPg.cnt_4c_Produto.obj_4c_Opt_Foto.Value) + ;
        " SpecialEffect=" + TRANSFORM(loc_oPg.cnt_4c_Produto.obj_4c_Opt_Foto.SpecialEffect) + ;
        " B1=[" + loc_oPg.cnt_4c_Produto.obj_4c_Opt_Foto.Buttons(1).Caption + ;
        "] B2=[" + loc_oPg.cnt_4c_Produto.obj_4c_Opt_Foto.Buttons(2).Caption + "]" + ;
        " | Pedido Value=" + TRANSFORM(loc_oPg.cnt_4c_Pedido.obj_4c_Opt_Foto.Value) + ;
        "  (esperado 2 / 1 / 0 / Sim / Nao / 1)")

    = ProbeAnota("18 Opt_Geral Btn=" + TRANSFORM(loc_oPg.cnt_4c_Geral.obj_4c_Opt_Geral.ButtonCount) + ;
        " SE=" + TRANSFORM(loc_oPg.cnt_4c_Geral.obj_4c_Opt_Geral.SpecialEffect) + ;
        " | TipoOp Btn=" + TRANSFORM(loc_oPg.cnt_4c_Envelope.obj_4c_TipoOp.ButtonCount) + ;
        " | Opt_quebra Btn=" + TRANSFORM(loc_oPg.cnt_4c_GrdGrupo.obj_4c_Opt_quebra.ButtonCount) + ;
        " SE=" + TRANSFORM(loc_oPg.cnt_4c_GrdGrupo.obj_4c_Opt_quebra.SpecialEffect) + ;
        "  (esperado 4 / 1 / 5 / 4 / 0)")

    *-- 19. CheckBox: Value NUMERICO (0), nunca logico
    = ProbeAnota("19 chk Opt_ImpObs Value=" + VARTYPE(loc_oPg.cnt_4c_Geral.chk_4c_Opt_ImpObs.Value) + ;
        "=" + TRANSFORM(loc_oPg.cnt_4c_Geral.chk_4c_Opt_ImpObs.Value) + ;
        " | QuebraOp Value=" + VARTYPE(loc_oPg.cnt_4c_Resumo.chk_4c_Chk_QuebraOp.Value) + ;
        "=" + TRANSFORM(loc_oPg.cnt_4c_Resumo.chk_4c_Chk_QuebraOp.Value) + ;
        " AutoSize=" + TRANSFORM(loc_oPg.cnt_4c_Resumo.chk_4c_Chk_QuebraOp.AutoSize) + ;
        "  (esperado N=0 / N=0 / .F.)")

    *-- 20. Dobs eh o UNICO campo de descricao com ReadOnly permanente
    = ProbeAnota("20 ReadOnly: Dobs=" + TRANSFORM(loc_oPg.cnt_4c__Observacao.txt_4c_Dobs.ReadOnly) + ;
        " Prod.Dproduto=" + TRANSFORM(loc_oPg.cnt_4c_Produto.txt_4c_Dproduto.ReadOnly) + ;
        " Prod.ds_grupo=" + TRANSFORM(loc_oPg.cnt_4c_Produto.txt_4c__ds_grupo.ReadOnly) + ;
        " Env.Djob=" + TRANSFORM(loc_oPg.cnt_4c_Envelope.txt_4c_Djob.ReadOnly) + ;
        " Grd.Dconta=" + TRANSFORM(loc_oPg.cnt_4c_GrdGrupo.txt_4c_Dconta.ReadOnly) + ;
        " FSint.Dconta=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.txt_4c_Dconta.ReadOnly) + ;
        " Res.Dproduto=" + TRANSFORM(loc_oPg.cnt_4c_Resumo.txt_4c_Dproduto.ReadOnly) + ;
        "  (esperado .T. e .F. nos demais)")

    *-- 21. Todo controle novo nasceu VISIVEL dentro do container
    LOCAL loc_nI, loc_nInv, loc_cInv, loc_oC
    loc_nInv = 0
    loc_cInv = ""
    FOR loc_nI = 1 TO loc_oPg.cnt_4c_FSintetico.ControlCount
        loc_oC = loc_oPg.cnt_4c_FSintetico.Controls(loc_nI)
        IF PEMSTATUS(loc_oC, "Visible", 5)
            IF !loc_oC.Visible
                loc_nInv = loc_nInv + 1
                loc_cInv = loc_cInv + loc_oC.Name + " "
            ENDIF
        ENDIF
    ENDFOR
    = ProbeAnota("21 FSintetico invisiveis=" + TRANSFORM(loc_nInv) + " [" + loc_cInv + "]  (esperado 0)")

    *-- 22. Containers continuam OCULTOS (quem abre cada um e o Get_Tipo);
    *      Cnt_Periodo segue this_lEncerrada, que e .F. neste probe
    = ProbeAnota("22 Containers Visible: Produto=" + TRANSFORM(loc_oPg.cnt_4c_Produto.Visible) + ;
        " FSintetico=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.Visible) + ;
        " Resumo=" + TRANSFORM(loc_oPg.cnt_4c_Resumo.Visible) + ;
        " Periodo=" + TRANSFORM(loc_oPg.cnt_4c__Periodo.Visible) + ;
        "  (esperado .F. em todos neste modo)")

    *-- 23. As grades da Fase 4 sobreviveram a criacao dos campos
    = ProbeAnota("23 Grades apos Fase 5: FSint.Mov=" + ;
        TRANSFORM(loc_oPg.cnt_4c_FSintetico.grd_4c_Movimentacao.ColumnCount) + ;
        " FSint.OP=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.grd_4c_OpPendente.ColumnCount) + ;
        " Resumo.Mov=" + TRANSFORM(loc_oPg.cnt_4c_Resumo.grd_4c_Movimentacao.ColumnCount) + ;
        " Produto.Compo=" + TRANSFORM(loc_oPg.cnt_4c_Produto.grd_4c_Composicao.ColumnCount) + ;
        "  (esperado 3/2/3/3)")

    goForm = .NULL.
ENDIF

= ProbeAnota("FIM")
QUIT

PROCEDURE ProbeAnota(par_cTexto)
    STRTOFILE(par_cTexto + CHR(13) + CHR(10), gc_4c_ProbeLog, 1)
    RETURN .T.
ENDPROC

PROCEDURE ProbeErro(par_nErro, par_cMensagem, par_nLinha, par_cPrograma)
    STRTOFILE("ON ERROR #" + TRANSFORM(par_nErro) + " " + par_cMensagem + ;
              " Ln=" + TRANSFORM(par_nLinha) + " Prog=" + par_cPrograma + ;
              CHR(13) + CHR(10), gc_4c_ProbeLog, 1)
    RETURN
ENDPROC
