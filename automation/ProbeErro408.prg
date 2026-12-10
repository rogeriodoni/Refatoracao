*==============================================================================
* ProbeErro408.prg - Formsigprcom (Estoque Maximo)
*  1) mede a faixa do cabecalho x container dos botoes nas duas paginas
*  2) executa CarregarProdutoSelecionado("AU 750"), que era onde estourava
*     "Variable 'CPROS' is not found" ao escolher o produto
* Somente leitura: nao grava nada em SigCdMax.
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
SQLSETPROP(gnConnHandle, "QueryTimeOut", 30)
Reg("CONEXAO" + CHR(9) + TRANSFORM(gnConnHandle))

GarantirClasse("Formsigprcom")
loc_oForm = CREATEOBJECT("Formsigprcom")
IF VARTYPE(loc_oForm) # "O"
    Reg("INSTANCIA" + CHR(9) + "ERRO: CREATEOBJECT devolveu " + VARTYPE(loc_oForm))
    Reg("FIM")
    QUIT
ENDIF
loc_oForm.WindowType = 0
loc_oForm.Show()
DOEVENTS
Reg("FORM" + CHR(9) + "Width=" + TRANSFORM(loc_oForm.Width) + " Height=" + TRANSFORM(loc_oForm.Height))

Medir(loc_oForm.pgf_4c_Paginas.Page1, "PAGE1 (Lista)",  "cnt_4c_Saida")
Medir(loc_oForm.pgf_4c_Paginas.Page2, "PAGE2 (Dados)",  "cnt_4c_BotoesAcao")

*-- o fluxo do erro: entrar em Incluir e escolher o produto
Reg("")
TRY
    loc_oForm.BtnIncluirClick()
    Reg("BtnIncluirClick" + CHR(9) + "OK - ActivePage=" + ;
        TRANSFORM(loc_oForm.pgf_4c_Paginas.ActivePage))
CATCH TO loEx
    Reg("BtnIncluirClick" + CHR(9) + "ERRO: " + loEx.Message)
ENDTRY

TRY
    loc_oForm.CarregarProdutoSelecionado("AU 750")
    Reg("CarregarProdutoSelecionado('AU 750')" + CHR(9) + "percorreu sem erro")
    loc_oPg = loc_oForm.pgf_4c_Paginas.Page2
    Reg("  campos na tela" + CHR(9) + ;
        "Produto=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c__Produto.Value)) + "]" + ;
        " Descricao=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_Dpro.Value)) + "]" + ;
        " Grupo=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_Cgru.Value)) + "]" + ;
        " DescGrupo=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_Dgru.Value)) + "]")
    Reg("  mais campos" + CHR(9) + ;
        "Fornecedor=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_Ifor.Value)) + "]" + ;
        " NomeForn=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_Dfor.Value)) + "]" + ;
        " Ref=[" + ALLTRIM(TRANSFORM(loc_oPg.txt_4c_Refs.Value)) + "]" + ;
        " Situacao=" + TRANSFORM(loc_oPg.obj_4c_Opc_situacao.Value))
    Reg("  flags do grupo" + CHR(9) + ;
        "TipoEstos=" + TRANSFORM(loc_oForm.this_nTipoEstos) + ;
        " TemCor=" + TRANSFORM(loc_oForm.this_lTemCor) + ;
        " TemTam=" + TRANSFORM(loc_oForm.this_lTemTam) + ;
        "  -> colunas Tam/Cor da grade ficam " + ;
        IIF(loc_oForm.this_lTemTam OR loc_oForm.this_lTemCor, "habilitadas", "DESABILITADAS (produto sem grade)"))
    IF USED("cursor_4c_Itens")
        Reg("  grade de itens" + CHR(9) + TRANSFORM(RECCOUNT("cursor_4c_Itens")) + ;
            " linha(s) preparada(s) para digitacao")
    ENDIF
CATCH TO loEx
    Reg("CarregarProdutoSelecionado('AU 750')" + CHR(9) + "ERRO: " + loEx.Message + ;
        " (linha " + TRANSFORM(loEx.LineNo) + ")")
ENDTRY

IF FILE(gc_4c_ArquivoErroTeste)
    Reg("DIALOGOS SUPRIMIDOS" + CHR(9) + ;
        LEFT(STRTRAN(FILETOSTR(gc_4c_ArquivoErroTeste), CHR(13) + CHR(10), " | "), 900))
ENDIF
Reg("FIM")
QUIT

*------------------------------------------------------------------------------
PROCEDURE Medir(par_oPg, par_cRotulo, par_cCntBotoes)
    LOCAL loc_nBarTop, loc_nBarBot, loc_i, loc_o, loc_oB, loc_nAbsT, loc_nAbsL

    Reg("")
    Reg("===== " + par_cRotulo + "   (Page Width=" + TRANSFORM(par_oPg.Width) + ")")

    loc_nBarTop = -1
    loc_nBarBot = -1
    IF PEMSTATUS(par_oPg, "cnt_4c_Cabecalho", 5)
        WITH par_oPg.cnt_4c_Cabecalho
            loc_nBarTop = .Top
            loc_nBarBot = .Top + .Height
            Reg("  FAIXA" + CHR(9) + "Y " + TRANSFORM(.Top) + ".." + TRANSFORM(.Top + .Height) + ;
                "  (Top=" + TRANSFORM(.Top) + " Height=" + TRANSFORM(.Height) + ")")
        ENDWITH
    ELSE
        Reg("  FAIXA" + CHR(9) + "NAO EXISTE NESTA PAGINA")
    ENDIF

    IF !PEMSTATUS(par_oPg, par_cCntBotoes, 5)
        Reg("  " + par_cCntBotoes + CHR(9) + "NAO EXISTE")
        RETURN
    ENDIF

    loc_o = EVALUATE("par_oPg." + par_cCntBotoes)
    WITH loc_o
        Reg("  CONTAINER " + par_cCntBotoes + CHR(9) + ;
            "Y " + TRANSFORM(.Top) + ".." + TRANSFORM(.Top + .Height) + ;
            "  BackStyle=" + TRANSFORM(.BackStyle) + ;
            IIF(.BackStyle = 1, " (OPACO - pinta por cima da faixa)", " (transparente)"))
        IF .BackStyle = 1 AND loc_nBarBot > 0 AND (.Top + .Height) > loc_nBarBot
            Reg("    >>> o PAINEL opaco sobra " + TRANSFORM((.Top + .Height) - loc_nBarBot) + " px abaixo da faixa")
        ENDIF
        FOR loc_i = 1 TO .ControlCount
            loc_oB = .Controls(loc_i)
            loc_nAbsT = loc_o.Top + loc_oB.Top
            loc_nAbsL = loc_o.Left + loc_oB.Left
            Reg("    botao " + PADR(ALLTRIM(TRANSFORM(loc_oB.Caption)), 12) + ;
                " Y " + TRANSFORM(loc_nAbsT) + ".." + TRANSFORM(loc_nAbsT + loc_oB.Height))
            IF loc_nBarBot > 0 AND (loc_nAbsT + loc_oB.Height) > loc_nBarBot
                Reg("      >>> ULTRAPASSA A FAIXA EMBAIXO em " + ;
                    TRANSFORM((loc_nAbsT + loc_oB.Height) - loc_nBarBot) + " px")
            ENDIF
        ENDFOR
    ENDWITH
ENDPROC

PROCEDURE Reg(par_cLinha)
    SET SAFETY OFF
    STRTOFILE(par_cLinha + CHR(13) + CHR(10), gp_cSaida, 1)
ENDPROC
