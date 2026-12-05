*==============================================================================
* InstantiateCheckSigReppdF4.prg - Probe da Fase 4/8 do FormSIGREPPD
* (grades de selecao da pagina de filtros: Movimentacao / OP / Componentes,
*  botoes de marcacao e AlternarPagina).
*
* SQL Server 192.168.200.10 eh inalcancavel nesta maquina, entao o probe roda
* com gb_4c_ValidandoUI = .T. (CarregarLista pulado) e exercita a LIGACAO das
* grades contra cursores locais criados na subclasse de teste, de dentro da
* hierarquia (os metodos Vincular* sao PROTECTED).
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
CLOSE ALL
CLEAR ALL

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gc_4c_ProbeLog
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\InstantiateCheckSigReppdF4_err.txt"
gc_4c_ProbeLog         = "C:\4c\automation\InstantiateCheckSigReppdF4.txt"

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
    goForm = CREATEOBJECT("FormSIGREPPD_Probe")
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

    *-- As 10 grades "Movimentacao" existem e tem 3 colunas
    = ProbeAnota("2 Movimentacao Cols: Produto=" + TRANSFORM(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao.ColumnCount) + ;
        " Geral="      + TRANSFORM(loc_oPg.cnt_4c_Geral.grd_4c_Movimentacao.ColumnCount) + ;
        " Envelope="   + TRANSFORM(loc_oPg.cnt_4c_Envelope.grd_4c_Movimentacao.ColumnCount) + ;
        " Pedido="     + TRANSFORM(loc_oPg.cnt_4c_Pedido.grd_4c_Movimentacao.ColumnCount) + ;
        " GrdGrupo="   + TRANSFORM(loc_oPg.cnt_4c_GrdGrupo.grd_4c_Movimentacao.ColumnCount) + ;
        " FSintetico=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.grd_4c_Movimentacao.ColumnCount) + ;
        " Resumo="     + TRANSFORM(loc_oPg.cnt_4c_Resumo.grd_4c_Movimentacao.ColumnCount) + ;
        " Conta="      + TRANSFORM(loc_oPg.cnt_4c_Conta.grd_4c_Movimentacao.ColumnCount) + ;
        " FaseSA="     + TRANSFORM(loc_oPg.cnt_4c_FaseSA.grd_4c_Movimentacao.ColumnCount) + ;
        " Previsao="   + TRANSFORM(loc_oPg.cnt_4c_Previsao.grd_4c_Movimentacao.ColumnCount) + ;
        "  (esperado 3 em todas)")

    *-- As 2 grades "OP" e a grade "Componentes"
    = ProbeAnota("3 OP Cols: Envelope=" + TRANSFORM(loc_oPg.cnt_4c_Envelope.grd_4c_OpPendente.ColumnCount) + ;
        " FSintetico=" + TRANSFORM(loc_oPg.cnt_4c_FSintetico.grd_4c_OpPendente.ColumnCount) + ;
        " | Composicao Cols=" + TRANSFORM(loc_oPg.cnt_4c_Produto.grd_4c_Composicao.ColumnCount) + ;
        "  (esperado 2 / 2 / 3)")

    *-- Geometria transcrita do dump (Produto)
    = ProbeAnota("4 Produto grade Top/Left/W/H = " + ;
        TRANSFORM(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao.Top) + "/" + ;
        TRANSFORM(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao.Left) + "/" + ;
        TRANSFORM(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao.Width) + "/" + ;
        TRANSFORM(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao.Height) + ;
        "  (esperado 48/374/265/158)")

    = ProbeAnota("5 Produto HeaderHeight=" + TRANSFORM(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao.HeaderHeight) + ;
        " RowHeight=" + TRANSFORM(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao.RowHeight) + ;
        " GridLines=" + TRANSFORM(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao.GridLines) + ;
        " RecordMark=" + TRANSFORM(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao.RecordMark) + ;
        "  (esperado 0/18/3/.F.)")

    *-- CheckBox instalado na Column1 (AddObject + CurrentControl + Sparse)
    = ProbeAnota("6 Column1 CurrentControl=[" + loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao.Column1.CurrentControl + ;
        "] Sparse=" + TRANSFORM(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao.Column1.Sparse) + ;
        " chkExiste=" + TRANSFORM(PEMSTATUS(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao.Column1, "chk_4c_Marca", 5)) + ;
        "  (esperado chk_4c_Marca / .F. / .T.)")

    *-- Botoes de marcacao: 10 pares Movimentacao + 2 pares OP = 24 botoes
    LOCAL loc_nBtn, loc_cFaltando
    loc_nBtn      = 0
    loc_cFaltando = ""
    = ProbeAnota(goForm.ProbeContarBotoes())

    *-- Labels do dump
    = ProbeAnota("8 Labels: Produto.Mov=[" + loc_oPg.cnt_4c_Produto.lbl_4c_Movimentacao.Caption + ;
        "] AutoSize=" + TRANSFORM(loc_oPg.cnt_4c_Produto.lbl_4c_Movimentacao.AutoSize) + ;
        " W/H=" + TRANSFORM(loc_oPg.cnt_4c_Produto.lbl_4c_Movimentacao.Width) + "/" + ;
        TRANSFORM(loc_oPg.cnt_4c_Produto.lbl_4c_Movimentacao.Height) + ;
        " | Envelope.OP=[" + loc_oPg.cnt_4c_Envelope.lbl_4c_OpPendente.Caption + "]" + ;
        " | Produto.Compo=[" + loc_oPg.cnt_4c_Produto.lbl_4c_Composicao.Caption + "]")

    *-- Icones realmente existem em disco (Picture inexistente falha em silencio)
    = ProbeAnota("9 Picture SelTudo=[" + loc_oPg.cnt_4c_Produto.cmd_4c_SelTudoMov.Picture + "] FILE=" + ;
        TRANSFORM(FILE(loc_oPg.cnt_4c_Produto.cmd_4c_SelTudoMov.Picture)) + ;
        " | Apaga FILE=" + TRANSFORM(FILE(loc_oPg.cnt_4c_Produto.cmd_4c_ApagaMov.Picture)) + ;
        "  (esperado .T. / .T.)")

    *-- Ligacao das grades contra cursores locais + os 4 botoes de marcacao
    = ProbeAnota(goForm.ProbeVincular())

    *-- AlternarPagina
    = ProbeAnota("20 AlternarPagina(1)=" + TRANSFORM(goForm.AlternarPagina(1)) + ;
        " ActivePage=" + TRANSFORM(goForm.pgf_4c_Paginas.ActivePage) + ;
        " | AlternarPagina(9)=" + TRANSFORM(goForm.AlternarPagina(9)) + ;
        " ActivePage=" + TRANSFORM(goForm.pgf_4c_Paginas.ActivePage) + ;
        "  (esperado .T./1/.F./1)")

    goForm = .NULL.
    = ProbeAnota("21 LIBERADO")
ENDIF

IF FILE(gc_4c_ArquivoErroTeste)
    = ProbeAnota("--- ArquivoErroTeste ---" + CHR(13) + CHR(10) + ;
                 FILETOSTR(gc_4c_ArquivoErroTeste))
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

*==============================================================================
* FormSIGREPPD_Probe - subclasse SO do probe: alcanca os metodos PROTECTED
* (Vincular*) de dentro da hierarquia, com cursores locais no lugar do SQL.
*==============================================================================
DEFINE CLASS FormSIGREPPD_Probe AS FormSIGREPPD

    PROCEDURE ProbeContarBotoes()
        LOCAL loc_nMov, loc_nOp, loc_oPg, loc_aCnt, loc_nI, loc_oC
        loc_oPg = THIS.pgf_4c_Paginas.Page1
        loc_nMov = 0
        loc_nOp  = 0

        DIMENSION loc_aCnt[10]
        loc_aCnt[1]  = loc_oPg.cnt_4c_Produto
        loc_aCnt[2]  = loc_oPg.cnt_4c_Geral
        loc_aCnt[3]  = loc_oPg.cnt_4c_Envelope
        loc_aCnt[4]  = loc_oPg.cnt_4c_Pedido
        loc_aCnt[5]  = loc_oPg.cnt_4c_GrdGrupo
        loc_aCnt[6]  = loc_oPg.cnt_4c_FSintetico
        loc_aCnt[7]  = loc_oPg.cnt_4c_Resumo
        loc_aCnt[8]  = loc_oPg.cnt_4c_Conta
        loc_aCnt[9]  = loc_oPg.cnt_4c_FaseSA
        loc_aCnt[10] = loc_oPg.cnt_4c_Previsao

        FOR loc_nI = 1 TO 10
            loc_oC = loc_aCnt[loc_nI]
            IF PEMSTATUS(loc_oC, "cmd_4c_SelTudoMov", 5)
                loc_nMov = loc_nMov + 1
            ENDIF
            IF PEMSTATUS(loc_oC, "cmd_4c_ApagaMov", 5)
                loc_nMov = loc_nMov + 1
            ENDIF
        ENDFOR

        IF PEMSTATUS(loc_oPg.cnt_4c_Envelope, "cmd_4c_SelTudoOp", 5)
            loc_nOp = loc_nOp + 1
        ENDIF
        IF PEMSTATUS(loc_oPg.cnt_4c_Envelope, "cmd_4c_ApagaOp", 5)
            loc_nOp = loc_nOp + 1
        ENDIF
        IF PEMSTATUS(loc_oPg.cnt_4c_FSintetico, "cmd_4c_SelTudoOp", 5)
            loc_nOp = loc_nOp + 1
        ENDIF
        IF PEMSTATUS(loc_oPg.cnt_4c_FSintetico, "cmd_4c_ApagaOp", 5)
            loc_nOp = loc_nOp + 1
        ENDIF

        RETURN "7 Botoes de marcacao: Movimentacao=" + TRANSFORM(loc_nMov) + ;
               " OP=" + TRANSFORM(loc_nOp) + "  (esperado 20 / 4)"
    ENDPROC

    PROCEDURE ProbeVincular()
        LOCAL loc_cOut, loc_oPg, loc_oGrd, loc_nAntes, loc_nDepois

        loc_cOut = ""
        loc_oPg  = THIS.pgf_4c_Paginas.Page1

        *-- Cursor com a MESMA estrutura de CsOperacao (0 as Marca, Abrevs, Dopes)
        IF USED("cursor_4c_TipoOp")
            USE IN cursor_4c_TipoOp
        ENDIF
        CREATE CURSOR cursor_4c_TipoOp (Marca n(1), Abrevs c(10), Dopes c(20))
        INSERT INTO cursor_4c_TipoOp (Marca, Abrevs, Dopes) VALUES (0, "OP1", "MONTAGEM")
        INSERT INTO cursor_4c_TipoOp (Marca, Abrevs, Dopes) VALUES (0, "OP2", "ACABAMENTO")
        GO TOP

        THIS.VincularGradeMovimentacao(loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao, "cursor_4c_TipoOp")
        loc_oGrd = loc_oPg.cnt_4c_Produto.grd_4c_Movimentacao
        loc_cOut = loc_cOut + "10 Mov ligada RecordSource=[" + loc_oGrd.RecordSource + ;
            "] Col1.CS=[" + loc_oGrd.Column1.ControlSource + ;
            "] Col2.CS=[" + loc_oGrd.Column2.ControlSource + ;
            "] Col3.CS=[" + loc_oGrd.Column3.ControlSource + "]" + CHR(13) + CHR(10)
        loc_cOut = loc_cOut + "11 Mov larguras Col1/2/3 = " + ;
            TRANSFORM(loc_oGrd.Column1.Width) + "/" + TRANSFORM(loc_oGrd.Column2.Width) + "/" + ;
            TRANSFORM(loc_oGrd.Column3.Width) + "  (esperado 15/180/40)" + CHR(13) + CHR(10)
        loc_cOut = loc_cOut + "12 Mov pos-bind CurrentControl=[" + loc_oGrd.Column1.CurrentControl + ;
            "] Sparse=" + TRANSFORM(loc_oGrd.Column1.Sparse) + ;
            " Col1.RO=" + TRANSFORM(loc_oGrd.Column1.ReadOnly) + ;
            " Col2.RO=" + TRANSFORM(loc_oGrd.Column2.ReadOnly) + ;
            "  (esperado chk_4c_Marca/.F./.F./.T.)" + CHR(13) + CHR(10)

        *-- Botoes de marcacao sobre o cursor Movimentacao
        THIS.BtnMarcarTudoMovimentacaoClick()
        SELECT cursor_4c_TipoOp
        GO TOP
        loc_nDepois = cursor_4c_TipoOp.Marca
        loc_cOut = loc_cOut + "13 MarcarTudo Marca(1a linha)=" + TRANSFORM(loc_nDepois) + ;
            "  (esperado 1)" + CHR(13) + CHR(10)

        THIS.BtnDesmarcarTudoMovimentacaoClick()
        SELECT cursor_4c_TipoOp
        GO TOP
        loc_nDepois = cursor_4c_TipoOp.Marca
        loc_cOut = loc_cOut + "14 DesmarcarTudo Marca(1a linha)=" + TRANSFORM(loc_nDepois) + ;
            "  (esperado 0)" + CHR(13) + CHR(10)

        *-- Cursor com a estrutura de CsOpPend (0 as Marca, Nops)
        IF USED("cursor_4c_OpPendente")
            USE IN cursor_4c_OpPendente
        ENDIF
        CREATE CURSOR cursor_4c_OpPendente (Marca n(1), Nops n(10))
        INSERT INTO cursor_4c_OpPendente (Marca, Nops) VALUES (0, 1234)
        GO TOP

        THIS.VincularGradeOpPendente(loc_oPg.cnt_4c_Envelope.grd_4c_OpPendente, "cursor_4c_OpPendente")
        loc_oGrd = loc_oPg.cnt_4c_Envelope.grd_4c_OpPendente
        loc_cOut = loc_cOut + "15 OP ligada RecordSource=[" + loc_oGrd.RecordSource + ;
            "] Col1.CS=[" + loc_oGrd.Column1.ControlSource + ;
            "] Col2.CS=[" + loc_oGrd.Column2.ControlSource + ;
            "] W=" + TRANSFORM(loc_oGrd.Column1.Width) + "/" + TRANSFORM(loc_oGrd.Column2.Width) + ;
            "  (esperado 15/72)" + CHR(13) + CHR(10)

        THIS.BtnMarcarTudoOpClick()
        SELECT cursor_4c_OpPendente
        GO TOP
        loc_cOut = loc_cOut + "16 MarcarTudoOp Marca=" + TRANSFORM(cursor_4c_OpPendente.Marca) + ;
            "  (esperado 1)" + CHR(13) + CHR(10)

        THIS.BtnDesmarcarTudoOpClick()
        SELECT cursor_4c_OpPendente
        GO TOP
        loc_cOut = loc_cOut + "17 DesmarcarTudoOp Marca=" + TRANSFORM(cursor_4c_OpPendente.Marca) + ;
            "  (esperado 0)" + CHR(13) + CHR(10)

        *-- Cursor de Componentes: criado pelo proprio form (CsMatPrima do Load)
        THIS.CriarCursorComposicao()
        loc_cOut = loc_cOut + "18 Composicao USED=" + TRANSFORM(USED("cursor_4c_Composicao")) + ;
            " RecCount=" + TRANSFORM(RECCOUNT("cursor_4c_Composicao")) + ;
            " FCount=" + TRANSFORM(FCOUNT("cursor_4c_Composicao")) + ;
            "  (esperado .T./1/3)" + CHR(13) + CHR(10)

        THIS.VincularGradeComposicao(loc_oPg.cnt_4c_Produto.grd_4c_Composicao, "cursor_4c_Composicao")
        loc_oGrd = loc_oPg.cnt_4c_Produto.grd_4c_Composicao
        loc_cOut = loc_cOut + "19 Compo ligada Col1.CS=[" + loc_oGrd.Column1.ControlSource + ;
            "] Col2.CS=[" + loc_oGrd.Column2.ControlSource + ;
            "] Col3.CS=[" + loc_oGrd.Column3.ControlSource + ;
            "] W=" + TRANSFORM(loc_oGrd.Column1.Width) + "/" + TRANSFORM(loc_oGrd.Column2.Width) + "/" + ;
            TRANSFORM(loc_oGrd.Column3.Width) + ;
            " Ordem=" + TRANSFORM(loc_oGrd.Column1.ColumnOrder) + "/" + ;
            TRANSFORM(loc_oGrd.Column2.ColumnOrder) + "/" + TRANSFORM(loc_oGrd.Column3.ColumnOrder) + ;
            " Hdr1=[" + loc_oGrd.Column1.Header1.Caption + "]" + ;
            "  (esperado 80/256/33 e ordem 2/3/1)"

        RETURN loc_cOut
    ENDPROC

ENDDEFINE
