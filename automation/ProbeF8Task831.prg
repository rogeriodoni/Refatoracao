*==============================================================================
* ProbeF8Task831.prg - FASE 8 de FormSigSerPr: MEDE no VFP9 (nao por leitura)
*
*   1. o form INSTANCIA de verdade depois das mudancas da fase, com as
*      dimensoes do SCX (480x540) e o Caption do legado;
*   2. ESCOPO REAL dos metodos chamados DE FORA da classe. PEMSTATUS(o,m,5)
*      devolve .T. mesmo para metodo PROTECTED (so testa existencia) - o
*      atributo que mede escopo eh o 2. Metodo protegido chamado de fora
*      estoura "Property X is not found" em runtime (regras #3 / #51);
*   3. o BINDEVENT dos 5 eventos aponta para os handlers certos - binding
*      errado deixa o controle MUDO sem erro nenhum;
*   4. a grade nasceu com as 2 colunas do legado e os headers do dump;
*   5. o estado de tranca das celulas eh o do legado: pcEscolha = CONSULTAR
*      faz InList(...,'INSERIR','ALTERAR') = .F. e as DUAS colunas ficam
*      ReadOnly, com o Grid.ReadOnly = .F. por baixo (celula SELECIONAVEL,
*      nao editavel - regra #18: o do Grid propaga e tem de vir ANTES);
*   6. os dois labels da faixa receberam o Caption (label "pelado" sai
*      minusculo e preto sobre cinza - regra #11).
*
* Cada passo eh GRAVADO EM DISCO assim que termina: se o processo travar, o
* log mostra onde parou. Show() NAO eh chamado - form modal BLOQUEIA.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gc_4c_LogF8831
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe_f8_831_dialogs.txt"
gc_4c_LogF8831         = "C:\4c\automation\probe_f8_831.txt"

LOCAL loc_oForm, loc_oErro
LogF8("INICIO " + TTOC(DATETIME()))

TRY
    CD C:\4c\projeto\app\start
    DO config.prg
    ConfigurarAmbiente()
    GarantirClasse("FormSigSerPr")
    *-- TYPE() ANTES de usar: sem SQL Server alcancavel gnConnHandle nao chega a
    *-- ser declarada, e referenciar o nome cru aborta o TRY DEPOIS de o ambiente
    *-- ja estar pronto - o log sairia "0 AMBIENTE FALHOU" com o ambiente OK, o
    *-- que leria como defeito do form (mesmo cuidado que o proprio form toma
    *-- com gc_4c_CaminhoIcones / gc_4c_CaminhoFramework).
    LogF8("0 AMBIENTE OK (gnConnHandle=" + ;
          IIF(TYPE("gnConnHandle") = "N", TRANSFORM(gnConnHandle), "<nao declarada>") + ")")
CATCH TO loc_oErro
    LogF8("0 AMBIENTE FALHOU: " + loc_oErro.Message + " LN=" + TRANSFORM(loc_oErro.LineNo))
ENDTRY

TRY
    loc_oForm = CREATEOBJECT("FormSigSerPr")
    LogF8("1 INSTANCIA VARTYPE=" + VARTYPE(loc_oForm))
    IF VARTYPE(loc_oForm) = "O"
        LogF8("1b W=" + TRANSFORM(loc_oForm.Width) + " H=" + TRANSFORM(loc_oForm.Height) + ;
              " TitleBar=" + TRANSFORM(loc_oForm.TitleBar) + ;
              " WindowType=" + TRANSFORM(loc_oForm.WindowType) + ;
              " DataSession=" + TRANSFORM(loc_oForm.DataSession) + ;
              " Caption=[" + ALLTRIM(loc_oForm.Caption) + "]")
    ENDIF
CATCH TO loc_oErro
    LogF8("1 INSTANCIA FALHOU: " + loc_oErro.Message + ;
          " LN=" + TRANSFORM(loc_oErro.LineNo) + " PROC=" + loc_oErro.Procedure)
ENDTRY

IF VARTYPE(loc_oForm) = "O"

    *-- 2. ESCOPO dos metodos chamados de FORA (atributo 2 = Protected)
    TRY
        LOCAL ARRAY loc_aMet[6]
        LOCAL loc_nI, loc_cLin
        loc_aMet[1] = "CarregarLista"
        loc_aMet[2] = "RepintarGrade"
        loc_aMet[3] = "HabilitarCampos"
        loc_aMet[4] = "BtnSairClick"
        loc_aMet[5] = "FormatarColunasGrid"
        loc_aMet[6] = "GrdColumn1KeyPress"
        FOR loc_nI = 1 TO ALEN(loc_aMet)
            loc_cLin = "2 ESCOPO " + PADR(loc_aMet[loc_nI], 22) + ;
                       " existe=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_aMet[loc_nI], 5)) + ;
                       " PROTECTED=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_aMet[loc_nI], 2))
            LogF8(loc_cLin)
        ENDFOR
    CATCH TO loc_oErro
        LogF8("2 ESCOPO FALHOU: " + loc_oErro.Message)
    ENDTRY

    *-- 3. BINDEVENT dos 5 eventos
    TRY
        LogF8("3a cmd_4c_Sair        " + DumpEv(loc_oForm.cmd_4c_Sair))
        LogF8("3b Col1.Text1         " + DumpEv(loc_oForm.grd_4c_Dados.Column1.Text1))
        LogF8("3c Col2.Text1         " + DumpEv(loc_oForm.grd_4c_Dados.Column2.Text1))
    CATCH TO loc_oErro
        LogF8("3 BINDEVENT FALHOU: " + loc_oErro.Message)
    ENDTRY

    *-- 4/5. grade: colunas, headers e estado de tranca
    TRY
        LogF8("4 GRID ColumnCount=" + TRANSFORM(loc_oForm.grd_4c_Dados.ColumnCount) + ;
              " H1=[" + ALLTRIM(loc_oForm.grd_4c_Dados.Column1.Header1.Caption) + "]" + ;
              " H2=[" + ALLTRIM(loc_oForm.grd_4c_Dados.Column2.Header1.Caption) + "]" + ;
              " W1=" + TRANSFORM(loc_oForm.grd_4c_Dados.Column1.Width) + ;
              " W2=" + TRANSFORM(loc_oForm.grd_4c_Dados.Column2.Width))
        LogF8("5 TRANCA pcEscolha=[" + ALLTRIM(loc_oForm.this_cPcEscolha) + "]" + ;
              " Grid.ReadOnly=" + TRANSFORM(loc_oForm.grd_4c_Dados.ReadOnly) + ;
              " Col1.ReadOnly=" + TRANSFORM(loc_oForm.grd_4c_Dados.Column1.ReadOnly) + ;
              " Col2.ReadOnly=" + TRANSFORM(loc_oForm.grd_4c_Dados.Column2.ReadOnly) + ;
              " AllowCellSel=" + TRANSFORM(loc_oForm.grd_4c_Dados.AllowCellSelection))
    CATCH TO loc_oErro
        LogF8("4/5 GRID FALHOU: " + loc_oErro.Message)
    ENDTRY

    *-- 6. labels da faixa com Caption
    TRY
        LogF8("6 FAIXA BackColor=" + TRANSFORM(loc_oForm.cnt_4c_Cabecalho.BackColor) + ;
              " H=" + TRANSFORM(loc_oForm.cnt_4c_Cabecalho.Height) + ;
              " Titulo=[" + ALLTRIM(loc_oForm.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption) + "]" + ;
              " FS=" + TRANSFORM(loc_oForm.cnt_4c_Cabecalho.lbl_4c_Titulo.FontSize) + ;
              " Sombra=[" + ALLTRIM(loc_oForm.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption) + "]")
    CATCH TO loc_oErro
        LogF8("6 FAIXA FALHOU: " + loc_oErro.Message)
    ENDTRY

    *-- 7. metodo PUBLIC chamado DE FORA de verdade (nao so PEMSTATUS)
    TRY
        LOCAL loc_lRep
        loc_lRep = loc_oForm.RepintarGrade(.T.)
        LogF8("7 CHAMADA EXTERNA RepintarGrade = " + TRANSFORM(loc_lRep) + ;
              " (.F. esperado: sem conexao o cursor nao existe)")
        loc_oForm.HabilitarCampos(.F.)
        LogF8("7b CHAMADA EXTERNA HabilitarCampos OK")
    CATCH TO loc_oErro
        LogF8("7 CHAMADA EXTERNA FALHOU: " + loc_oErro.Message)
    ENDTRY

    TRY
        loc_oForm.Release()
        LogF8("8 RELEASE OK vartype_pos=" + VARTYPE(loc_oForm))
    CATCH TO loc_oErro
        LogF8("8 RELEASE FALHOU: " + loc_oErro.Message)
    ENDTRY
ENDIF

LogF8("FIM")
QUIT


PROCEDURE LogF8(par_cTexto)
    STRTOFILE(par_cTexto + CHR(13) + CHR(10), gc_4c_LogF8831, 1)
ENDPROC

FUNCTION DumpEv(par_oObj)
    LOCAL ARRAY loc_aEv[1, 5]
    LOCAL loc_nEv, loc_nI, loc_cAch
    loc_cAch = ""
    loc_nEv  = AEVENTS(loc_aEv, par_oObj)
    FOR loc_nI = 1 TO loc_nEv
        loc_cAch = loc_cAch + ALLTRIM(loc_aEv[loc_nI, 3]) + "->" + ALLTRIM(loc_aEv[loc_nI, 4]) + " "
    ENDFOR
    RETURN "n=" + TRANSFORM(loc_nEv) + " [" + loc_cAch + "]"
ENDFUNC
