*==============================================================================
* ProbeErro407Layout.prg - mede em RUNTIME a geometria da faixa do cabecalho e
* dos containers de botao do FormSIGPRINT nas duas paginas, para decidir se os
* botoes Confirmar/Encerrar ficam DENTRO ou FORA da barra superior.
* Somente leitura: nao grava nada, nao chama Salvar/Excluir.
*==============================================================================
LPARAMETERS par_cSaida

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gp_cSaida
gp_cSaida              = par_cSaida
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = par_cSaida + ".vfperr"

LOCAL loc_oForm, loc_oPg

CD C:\4c\projeto\app\start
DO config.prg
ConfigurarAmbiente()

PUBLIC gnConnHandle
gnConnHandle = SQLSTRINGCONNECT(ObterStringConexao())
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle))

GarantirClasse("FormSIGPRINT")
loc_oForm = CREATEOBJECT("FormSIGPRINT")
IF VARTYPE(loc_oForm) # "O"
    Reg("INSTANCIA ERRO - CREATEOBJECT devolveu " + VARTYPE(loc_oForm))
    Reg("FIM")
    QUIT
ENDIF
loc_oForm.WindowType = 0
loc_oForm.Show()
DOEVENTS

Reg("FORM" + CHR(9) + "Width=" + TRANSFORM(loc_oForm.Width) + " Height=" + TRANSFORM(loc_oForm.Height))
WITH loc_oForm.pgf_4c_Paginas
    Reg("PAGEFRAME" + CHR(9) + "Top=" + TRANSFORM(.Top) + " Left=" + TRANSFORM(.Left) + ;
        " Width=" + TRANSFORM(.Width) + " Height=" + TRANSFORM(.Height) + ;
        " Tabs=" + TRANSFORM(.Tabs) + " PageHeight=" + TRANSFORM(.PageHeight) + ;
        " PageWidth=" + TRANSFORM(.PageWidth))
ENDWITH

Medir(loc_oForm.pgf_4c_Paginas.Page1, "PAGE1 (Lista)", "cnt_4c_Saida")
Medir(loc_oForm.pgf_4c_Paginas.Page2, "PAGE2 (Dados)", "cnt_4c_BotoesAcao")

Reg("FIM")
QUIT

*------------------------------------------------------------------------------
PROCEDURE Medir(par_oPg, par_cRotulo, par_cCntBotoes)
    LOCAL loc_nBarTop, loc_nBarBot, loc_nBarDir, loc_i, loc_o

    Reg("")
    Reg("===== " + par_cRotulo)
    Reg("  PAGE" + CHR(9) + "Width=" + TRANSFORM(par_oPg.Width) + " Height=" + TRANSFORM(par_oPg.Height))

    loc_nBarTop = -1
    loc_nBarBot = -1
    loc_nBarDir = -1
    IF PEMSTATUS(par_oPg, "cnt_4c_Cabecalho", 5)
        WITH par_oPg.cnt_4c_Cabecalho
            loc_nBarTop = .Top
            loc_nBarBot = .Top + .Height
            loc_nBarDir = .Left + .Width
            Reg("  FAIXA cnt_4c_Cabecalho" + CHR(9) + ;
                "Top=" + TRANSFORM(.Top) + " Left=" + TRANSFORM(.Left) + ;
                " Width=" + TRANSFORM(.Width) + " Height=" + TRANSFORM(.Height) + ;
                "  -> ocupa X " + TRANSFORM(.Left) + ".." + TRANSFORM(.Left + .Width) + ;
                " / Y " + TRANSFORM(.Top) + ".." + TRANSFORM(.Top + .Height) + ;
                "  Visible=" + TRANSFORM(.Visible) + " BackColor=" + TRANSFORM(.BackColor))
        ENDWITH
    ELSE
        Reg("  FAIXA cnt_4c_Cabecalho" + CHR(9) + "NAO EXISTE NESTA PAGINA")
    ENDIF

    IF !PEMSTATUS(par_oPg, par_cCntBotoes, 5)
        Reg("  " + par_cCntBotoes + CHR(9) + "NAO EXISTE")
        RETURN
    ENDIF

    loc_o = EVALUATE("par_oPg." + par_cCntBotoes)
    WITH loc_o
        Reg("  CONTAINER " + par_cCntBotoes + CHR(9) + ;
            "Top=" + TRANSFORM(.Top) + " Left=" + TRANSFORM(.Left) + ;
            " Width=" + TRANSFORM(.Width) + " Height=" + TRANSFORM(.Height) + ;
            "  -> ocupa X " + TRANSFORM(.Left) + ".." + TRANSFORM(.Left + .Width) + ;
            " / Y " + TRANSFORM(.Top) + ".." + TRANSFORM(.Top + .Height))

        FOR loc_i = 1 TO .ControlCount
            LOCAL loc_oB, loc_nAbsT, loc_nAbsL
            loc_oB = .Controls(loc_i)
            loc_nAbsT = loc_o.Top + loc_oB.Top
            loc_nAbsL = loc_o.Left + loc_oB.Left
            Reg("    botao " + PADR(loc_oB.Name, 18) + ;
                " Caption=[" + ALLTRIM(TRANSFORM(loc_oB.Caption)) + "]" + ;
                " abs X " + TRANSFORM(loc_nAbsL) + ".." + TRANSFORM(loc_nAbsL + loc_oB.Width) + ;
                " / Y " + TRANSFORM(loc_nAbsT) + ".." + TRANSFORM(loc_nAbsT + loc_oB.Height))
            IF loc_nBarBot > 0
                IF (loc_nAbsT + loc_oB.Height) > loc_nBarBot
                    Reg("      >>> ULTRAPASSA A FAIXA EMBAIXO em " + ;
                        TRANSFORM((loc_nAbsT + loc_oB.Height) - loc_nBarBot) + " px")
                ENDIF
                IF loc_nAbsT < loc_nBarTop
                    Reg("      >>> ULTRAPASSA A FAIXA EM CIMA em " + ;
                        TRANSFORM(loc_nBarTop - loc_nAbsT) + " px")
                ENDIF
            ENDIF
            IF (loc_nAbsL + loc_oB.Width) > par_oPg.Width
                Reg("      >>> RECORTADO PELA PAGINA na direita em " + ;
                    TRANSFORM((loc_nAbsL + loc_oB.Width) - par_oPg.Width) + " px")
            ENDIF
        ENDFOR
    ENDWITH

    IF loc_nBarDir > 0 AND loc_nBarDir > par_oPg.Width
        Reg("  OBS: a FAIXA passa " + TRANSFORM(loc_nBarDir - par_oPg.Width) + ;
            " px da borda direita da Page (recortada, inofensivo)")
    ENDIF
ENDPROC

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
