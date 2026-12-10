*==============================================================================
* ProbeErro414Layout.prg - FormSigLcPes, barra Confirmar/Encerrar "abaixo da
* borda" da faixa cinza.
*
* Mede em coordenada do FORM (pageTop + pgf.Top, com pgf.Top = -29) a faixa
* do cabecalho e cada container de botao das DUAS paginas: a Page1 (5 botoes
* CRUD + Encerrar) eh a referencia canonica, a Page2 (Confirmar/Encerrar) eh
* a que estava errada. Tambem lista controle de dados soterrado pela faixa
* (regra #11: nada de dados com Top < 109 em coordenada de pagina).
* Somente leitura: nenhum acesso de gravacao ao banco.
*==============================================================================
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida, gp_nOff
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oForm, loc_nFimFaixa

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
SQLSETPROP(gnConnHandle, "QueryTimeOut", 30)
ON ERROR Reg("ERRO VFP: " + MESSAGE() + " / linha " + TRANSFORM(LINENO()))

GarantirClasse("FormSigLcPes")
loc_oForm = CREATEOBJECT("FormSigLcPes")
loc_oForm.WindowType = 0
loc_oForm.Show()

gp_nOff = loc_oForm.pgf_4c_Paginas.Top
Reg("Form " + TRANSFORM(loc_oForm.Width) + "x" + TRANSFORM(loc_oForm.Height) + ;
    "   pgf_4c_Paginas.Top=" + TRANSFORM(gp_nOff) + ;
    " (coordenada do form = Top da pagina " + TRANSFORM(gp_nOff) + ")")

loc_nFimFaixa = loc_oForm.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.Top + ;
                loc_oForm.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.Height + gp_nOff
Reg("")
Reg("===== FAIXA CINZA (cnt_4c_Cabecalho)")
Caixa("Page1.faixa", loc_oForm.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho, 0)
Caixa("Page2.faixa", loc_oForm.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho, 0)
Reg("  fim da faixa (coord. do form) = " + TRANSFORM(loc_nFimFaixa))

Reg("")
Reg("===== PAGE1 - LISTA (referencia canonica)")
Caixa("cnt_4c_Botoes      ", loc_oForm.pgf_4c_Paginas.Page1.cnt_4c_Botoes, loc_nFimFaixa)
Botao("  cmd_4c_Incluir   ", loc_oForm.pgf_4c_Paginas.Page1.cnt_4c_Botoes, ;
      loc_oForm.pgf_4c_Paginas.Page1.cnt_4c_Botoes.cmd_4c_Incluir, loc_nFimFaixa)
Caixa("cnt_4c_Saida       ", loc_oForm.pgf_4c_Paginas.Page1.cnt_4c_Saida, loc_nFimFaixa)
Botao("  cmd_4c_Encerrar  ", loc_oForm.pgf_4c_Paginas.Page1.cnt_4c_Saida, ;
      loc_oForm.pgf_4c_Paginas.Page1.cnt_4c_Saida.cmd_4c_Encerrar, loc_nFimFaixa)

Reg("")
Reg("===== PAGE2 - DADOS (o que o usuario reportou)")
Caixa("cnt_4c_BotoesAcao  ", loc_oForm.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao, loc_nFimFaixa)
Botao("  cmd_4c_Confirmar ", loc_oForm.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao, ;
      loc_oForm.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar, loc_nFimFaixa)
Botao("  cmd_4c_Encerrar  ", loc_oForm.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao, ;
      loc_oForm.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Cancelar, loc_nFimFaixa)

*-- controle de dados soterrado pela faixa (regra #11)
Reg("")
Reg("===== CONTROLE DE DADOS SOB A FAIXA (Top < 109 na pagina)")
Soterrados(loc_oForm.pgf_4c_Paginas.Page2, "Page2")
Soterrados(loc_oForm.pgf_4c_Paginas.Page1, "Page1")

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("")
    Reg("DIALOGOS" + CHR(9) + LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 600))
ELSE
    Reg("")
    Reg("DIALOGOS" + CHR(9) + "(nenhum)")
ENDIF
Reg("FIM")
QUIT

*------------------------------------------------------------------------------
PROCEDURE Caixa(par_cNome, par_oObj, par_nFimFaixa)
    LOCAL loc_nTopo, loc_nFim, loc_cNota
    loc_nTopo = par_oObj.Top + gp_nOff
    loc_nFim  = loc_nTopo + par_oObj.Height
    loc_cNota = ""
    IF par_nFimFaixa > 0
        loc_cNota = "  " + IIF(loc_nFim > par_nFimFaixa, ;
            "passa " + TRANSFORM(loc_nFim - par_nFimFaixa) + "px do fim da faixa" + ;
            IIF(par_oObj.BackStyle = 0, " (invisivel - transparente)", " <<<< VISIVEL (BackStyle=1)"), ;
            "dentro da faixa")
    ENDIF
    Reg("  " + par_cNome + " pagina Top=" + PADL(TRANSFORM(par_oObj.Top), 4) + ;
        "  form y=" + PADL(TRANSFORM(loc_nTopo), 4) + ".." + PADL(TRANSFORM(loc_nFim), 4) + ;
        "  Left=" + PADL(TRANSFORM(par_oObj.Left), 4) + ;
        "  BackStyle=" + TRANSFORM(par_oObj.BackStyle) + loc_cNota)
ENDPROC

PROCEDURE Botao(par_cNome, par_oPai, par_oBtn, par_nFimFaixa)
    LOCAL loc_nTopo, loc_nFim
    loc_nTopo = par_oPai.Top + par_oBtn.Top + gp_nOff
    loc_nFim  = loc_nTopo + par_oBtn.Height
    Reg("  " + par_cNome + " form y=" + PADL(TRANSFORM(loc_nTopo), 4) + ".." + ;
        PADL(TRANSFORM(loc_nFim), 4) + ;
        "  x=" + PADL(TRANSFORM(par_oPai.Left + par_oBtn.Left), 4) + ".." + ;
        PADL(TRANSFORM(par_oPai.Left + par_oBtn.Left + par_oBtn.Width), 4) + ;
        "  [" + ALLTRIM(par_oBtn.Caption) + "]" + ;
        "  " + IIF(loc_nFim > par_nFimFaixa, ;
            "ABAIXO da faixa em " + TRANSFORM(loc_nFim - par_nFimFaixa) + "px <<<<", ;
            "dentro da faixa"))
ENDPROC

PROCEDURE Soterrados(par_oPagina, par_cNome)
    LOCAL loc_i, loc_oC, loc_n
    loc_n = 0
    FOR loc_i = 1 TO par_oPagina.ControlCount
        loc_oC = par_oPagina.Controls(loc_i)
        *-- as barras de botao e a propria faixa ficam em Top=29 de proposito
        *-- (regra #11) - nao sao "soterradas"
        IF "CNT_4C_BOT" $ UPPER(loc_oC.Name) OR ;
           "CNT_4C_SALVA" $ UPPER(loc_oC.Name) OR ;
           "CNT_4C_SAIDA" $ UPPER(loc_oC.Name) OR ;
           "CNT_4C_CABECALHO" $ UPPER(loc_oC.Name)
            LOOP
        ENDIF
        IF PEMSTATUS(loc_oC, "Top", 5) AND loc_oC.Top < 109
            Reg("  " + par_cNome + "." + ALLTRIM(loc_oC.Name) + ;
                "  Top=" + TRANSFORM(loc_oC.Top) + " <<<<")
            loc_n = loc_n + 1
        ENDIF
    ENDFOR
    IF loc_n = 0
        Reg("  " + par_cNome + ": nenhum")
    ENDIF
ENDPROC

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
