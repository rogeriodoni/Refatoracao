* ProbeF5SigCnTit840.prg
* Prova que FormSigCnTit INSTANCIA de verdade depois da Fase 5 e que os
* controles de filtro criados por ConfigurarPaginaDados existem com a
* geometria/propriedades do dump legado.
*
* "Compila limpo" nao prova nada: Init de form grande falha em CADEIA e cada
* defeito esconde o proximo - a unica prova eh CREATEOBJECT (CLAUDE.md).
* Nao abre conexao: o Init do SigCnTitBO nao toca em gnConnHandle e o
* InicializarForm do form nao chama CarregarLista, logo nao ha SQL.
*
* A PROVA eh o arquivo de saida - exit=0 e .fxp nao provam nada.
SET SAFETY OFF
SET RESOURCE OFF
SET EXCLUSIVE OFF

PUBLIC gb_4c_ModoTeste, gb_4c_ValidandoUI, gc_4c_ArquivoErroTeste
PUBLIC gnConnHandle, gc_4c_UsuarioLogado, gc_4c_CaminhoIcones, go_4c_Sistema

gb_4c_ModoTeste        = .T.
gb_4c_ValidandoUI      = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\_f5probe840_erro.txt"
gnConnHandle           = -1
gc_4c_UsuarioLogado    = "4CONTROL"
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"

*-- go_4c_Sistema SEM a property PerFiltros, que eh o estado real do
*-- config.prg hoje: serve para provar que o guard de ObterPeriodoFiltros
*-- segura a leitura em vez de estourar "Property PERFILTROS is not found".
go_4c_Sistema = CREATEOBJECT("Empty")
ADDPROPERTY(go_4c_Sistema, "cCodEmpresa", "001")

LOCAL loc_cOut, loc_cRel, loc_oForm

loc_cOut = "C:\4c\automation\_f5probe840.txt"
loc_cRel = ""

IF FILE(gc_4c_ArquivoErroTeste)
    DELETE FILE (gc_4c_ArquivoErroTeste)
ENDIF

SET DATE TO BRITISH
SET CENTURY ON

SET PROCEDURE TO "C:\4c\projeto\app\utils\functions.prg"      ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\utils\messages.prg"       ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\utils\validators.prg"     ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\formbase.prg"     ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\businessbase.prg" ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\classes\SigCnTitBO.prg"   ADDITIVE
SET PROCEDURE TO "C:\4c\projeto\app\forms\operacionais\FormSigCnTit.prg" ADDITIVE

loc_oForm = .NULL.
loc_oForm = CREATEOBJECT("FormSigCnTit")

loc_cRel = loc_cRel + "=== INSTANCIACAO ===" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "VARTYPE=" + VARTYPE(loc_oForm) + " (esperado O)" + CHR(13) + CHR(10)

IF VARTYPE(loc_oForm) != "O"
    loc_cRel = loc_cRel + "FALHA: CREATEOBJECT nao devolveu objeto" + CHR(13) + CHR(10)
    IF FILE(gc_4c_ArquivoErroTeste)
        loc_cRel = loc_cRel + FILETOSTR(gc_4c_ArquivoErroTeste)
    ENDIF
    STRTOFILE(loc_cRel, loc_cOut)
    QUIT
ENDIF

loc_cRel = loc_cRel + "BaseClass=[" + loc_oForm.BaseClass + "] Caption=[" + loc_oForm.Caption + "]" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "Width=" + TRANSFORM(loc_oForm.Width) + " Height=" + TRANSFORM(loc_oForm.Height) + ;
           " ControlCount=" + TRANSFORM(loc_oForm.ControlCount) + CHR(13) + CHR(10)

*-- (1) Todo controle de filtro existe?
loc_cRel = loc_cRel + CHR(13) + CHR(10) + "=== (1) CONTROLES DA FASE 5 ===" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "shp_4c_Shape3")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "shp_4c_Shape2")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "shp_4c_Shape1")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "cnt_4c_Legenda")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "lbl_4c_Label1")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "lbl_4c_Say1")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "txt_4c_Dt_inicial")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "lbl_4c_Say2")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "txt_4c_Dt_final")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "lbl_4c_Label2")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "txt_4c_TxtEmissor")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "lbl_4c_Label7")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm, "txt_4c_TxtUsuario")

*-- (2) Labels da legenda (filhos do container)
loc_cRel = loc_cRel + CHR(13) + CHR(10) + "=== (2) LABELS DA LEGENDA ===" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + ProbeExiste(loc_oForm.cnt_4c_Legenda, "lbl_4c_Label3")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm.cnt_4c_Legenda, "lbl_4c_Label5")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm.cnt_4c_Legenda, "lbl_4c_Label4")
loc_cRel = loc_cRel + ProbeExiste(loc_oForm.cnt_4c_Legenda, "lbl_4c_Label6")

*-- (3) Visible = .F. tem de SOBREVIVER ao TornarControlesVisiveis
loc_cRel = loc_cRel + CHR(13) + CHR(10) + "=== (3) FILTRO EMISSOR CONTINUA OCULTO ===" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "lbl_4c_Label2.Visible=" + TRANSFORM(loc_oForm.lbl_4c_Label2.Visible) + ;
           " (esperado .F.)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "txt_4c_TxtEmissor.Visible=" + TRANSFORM(loc_oForm.txt_4c_TxtEmissor.Visible) + ;
           " (esperado .F.)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "lbl_4c_Say1.Visible=" + TRANSFORM(loc_oForm.lbl_4c_Say1.Visible) + ;
           " (esperado .T. - nao pode ter sido pego pelo filtro)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "lbl_4c_Label3(legenda).Visible=" + ;
           TRANSFORM(loc_oForm.cnt_4c_Legenda.lbl_4c_Label3.Visible) + ;
           " (esperado .T. - recursao no container)" + CHR(13) + CHR(10)

*-- (4) Valores iniciais / periodo default
loc_cRel = loc_cRel + CHR(13) + CHR(10) + "=== (4) VALORES INICIAIS ===" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "Dt_inicial.Value=" + TRANSFORM(loc_oForm.txt_4c_Dt_inicial.Value) + ;
           " VARTYPE=" + VARTYPE(loc_oForm.txt_4c_Dt_inicial.Value) + " (esperado D)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "Dt_final.Value  =" + TRANSFORM(loc_oForm.txt_4c_Dt_final.Value) + ;
           " VARTYPE=" + VARTYPE(loc_oForm.txt_4c_Dt_final.Value) + " (esperado D)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "intervalo em dias=" + ;
           TRANSFORM(loc_oForm.txt_4c_Dt_final.Value - loc_oForm.txt_4c_Dt_inicial.Value) + ;
           " (esperado 60 = 2 x 30 do fallback)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "TxtUsuario.Value=[" + TRANSFORM(loc_oForm.txt_4c_TxtUsuario.Value) + ;
           "] (esperado 4CONTROL = usuario logado)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "TxtEmissor.Value=[" + TRANSFORM(loc_oForm.txt_4c_TxtEmissor.Value) + ;
           "] VARTYPE=" + VARTYPE(loc_oForm.txt_4c_TxtEmissor.Value) + " (esperado C)" + CHR(13) + CHR(10)

*-- (5) Geometria contra o dump
loc_cRel = loc_cRel + CHR(13) + CHR(10) + "=== (5) GEOMETRIA (migrado x dump) ===" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.shp_4c_Shape3,     "shp_4c_Shape3",     83, 144, 552, 139)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.shp_4c_Shape2,     "shp_4c_Shape2",     -5, 703,  29,  41)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.shp_4c_Shape1,     "shp_4c_Shape1",     20,1056,  96, 119)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.cnt_4c_Legenda,    "cnt_4c_Legenda",    83,   9, 132,  84)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.lbl_4c_Label1,     "lbl_4c_Label1",     77, 161,  47,  16)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.lbl_4c_Say1,       "lbl_4c_Say1",       94, 183,  65,  15)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.txt_4c_Dt_inicial, "txt_4c_Dt_inicial", 90, 256,  80,  23)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.lbl_4c_Say2,       "lbl_4c_Say2",       94, 342,  28,  15)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.txt_4c_Dt_final,   "txt_4c_Dt_final",   90, 370,  80,  23)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.lbl_4c_Label2,     "lbl_4c_Label2",     94, 468,  48,  15)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.txt_4c_TxtEmissor, "txt_4c_TxtEmissor", 90, 520, 151,  23)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.lbl_4c_Label7,     "lbl_4c_Label7",    119, 189,  62,  15)
loc_cRel = loc_cRel + ProbeGeo(loc_oForm.txt_4c_TxtUsuario, "txt_4c_TxtUsuario",115, 256,  96,  23)

*-- (6) O label cabe no texto? (rule #23: AutoSize eh no-op, Width tem de caber)
loc_cRel = loc_cRel + CHR(13) + CHR(10) + "=== (6) TEXTO x WIDTH DO LABEL ===" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + ProbeTexto(loc_oForm.lbl_4c_Label1, "lbl_4c_Label1")
loc_cRel = loc_cRel + ProbeTexto(loc_oForm.lbl_4c_Say1,   "lbl_4c_Say1")
loc_cRel = loc_cRel + ProbeTexto(loc_oForm.lbl_4c_Say2,   "lbl_4c_Say2")
loc_cRel = loc_cRel + ProbeTexto(loc_oForm.lbl_4c_Label2, "lbl_4c_Label2")
loc_cRel = loc_cRel + ProbeTexto(loc_oForm.lbl_4c_Label7, "lbl_4c_Label7")
loc_cRel = loc_cRel + ProbeTexto(loc_oForm.cnt_4c_Legenda.lbl_4c_Label3, "legenda.lbl_4c_Label3")
loc_cRel = loc_cRel + ProbeTexto(loc_oForm.cnt_4c_Legenda.lbl_4c_Label4, "legenda.lbl_4c_Label4")
loc_cRel = loc_cRel + ProbeTexto(loc_oForm.cnt_4c_Legenda.lbl_4c_Label5, "legenda.lbl_4c_Label5")
loc_cRel = loc_cRel + ProbeTexto(loc_oForm.cnt_4c_Legenda.lbl_4c_Label6, "legenda.lbl_4c_Label6")

*-- (7) Nenhum filtro invade a area da grade (Top 227) e nada passa da borda
loc_cRel = loc_cRel + CHR(13) + CHR(10) + "=== (7) LIMITES ===" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "shp_4c_Shape3 termina em Top=" + ;
           TRANSFORM(loc_oForm.shp_4c_Shape3.Top + loc_oForm.shp_4c_Shape3.Height) + ;
           " (grade comeca em 227)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "shp_4c_Shape1 termina em Left=" + ;
           TRANSFORM(loc_oForm.shp_4c_Shape1.Left + loc_oForm.shp_4c_Shape1.Width) + ;
           " (Form.Width=" + TRANSFORM(loc_oForm.Width) + ")" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "cnt_4c_Legenda termina em Top=" + ;
           TRANSFORM(loc_oForm.cnt_4c_Legenda.Top + loc_oForm.cnt_4c_Legenda.Height) + CHR(13) + CHR(10)

*-- (8) ORDEM de criacao: o indice em Controls() prova quem desenha por cima
loc_cRel = loc_cRel + CHR(13) + CHR(10) + "=== (8) ORDEM DE CRIACAO (Controls) ===" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + ProbeOrdem(loc_oForm)

*-- (9) TabIndex efetivo (VFP9 limita ao numero de controles do container)
loc_cRel = loc_cRel + CHR(13) + CHR(10) + "=== (9) TABINDEX APLICADO ===" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "lbl_4c_Label1=" + TRANSFORM(loc_oForm.lbl_4c_Label1.TabIndex) + " (dump 1)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "txt_4c_Dt_inicial=" + TRANSFORM(loc_oForm.txt_4c_Dt_inicial.TabIndex) + " (dump 3)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "txt_4c_Dt_final=" + TRANSFORM(loc_oForm.txt_4c_Dt_final.TabIndex) + " (dump 5)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "txt_4c_TxtUsuario=" + TRANSFORM(loc_oForm.txt_4c_TxtUsuario.TabIndex) + " (dump 9)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "cnt_4c_Legenda=" + TRANSFORM(loc_oForm.cnt_4c_Legenda.TabIndex) + " (dump 18)" + CHR(13) + CHR(10)
loc_cRel = loc_cRel + "grd_4c_Dados=" + TRANSFORM(loc_oForm.grd_4c_Dados.TabIndex) + ;
           " (dump 23 - VFP9 limita ao ControlCount=" + TRANSFORM(loc_oForm.ControlCount) + ")" + CHR(13) + CHR(10)

*-- (10) ObterPeriodoFiltros com a property PRESENTE
loc_cRel = loc_cRel + CHR(13) + CHR(10) + "=== (10) PerFiltros PRESENTE no go_4c_Sistema ===" + CHR(13) + CHR(10)
ADDPROPERTY(go_4c_Sistema, "PerFiltros", 7)
loc_oForm.Release()
loc_oForm = .NULL.
loc_oForm = CREATEOBJECT("FormSigCnTit")
IF VARTYPE(loc_oForm) = "O"
    loc_cRel = loc_cRel + "reinstanciou com PerFiltros=7: intervalo em dias=" + ;
        TRANSFORM(loc_oForm.txt_4c_Dt_final.Value - loc_oForm.txt_4c_Dt_inicial.Value) + ;
        " (esperado 14 = 2 x 7)" + CHR(13) + CHR(10)
    loc_oForm.Release()
ELSE
    loc_cRel = loc_cRel + "FALHA: nao reinstanciou com PerFiltros presente" + CHR(13) + CHR(10)
ENDIF

IF FILE(gc_4c_ArquivoErroTeste)
    loc_cRel = loc_cRel + CHR(13) + CHR(10) + "!!! ERROS CAPTURADOS:" + CHR(13) + CHR(10) + ;
        FILETOSTR(gc_4c_ArquivoErroTeste)
ELSE
    loc_cRel = loc_cRel + CHR(13) + CHR(10) + "NENHUM ERRO CAPTURADO" + CHR(13) + CHR(10)
ENDIF

STRTOFILE(loc_cRel, loc_cOut)
QUIT


*=============================================================================
PROCEDURE ProbeExiste(par_oPai, par_cNome)
    LOCAL loc_c, loc_o
    IF !PEMSTATUS(par_oPai, par_cNome, 5)
        RETURN "  AUSENTE: " + par_cNome + CHR(13) + CHR(10)
    ENDIF
    loc_o = EVALUATE("par_oPai." + par_cNome)
    IF VARTYPE(loc_o) != "O"
        RETURN "  NAO-OBJETO: " + par_cNome + CHR(13) + CHR(10)
    ENDIF
    loc_c = "  OK " + PADR(par_cNome, 20) + " BaseClass=" + PADR(loc_o.BaseClass, 14) + ;
            " Visible=" + TRANSFORM(loc_o.Visible)
    RETURN loc_c + CHR(13) + CHR(10)
ENDPROC

PROCEDURE ProbeGeo(par_oObj, par_cNome, par_nTop, par_nLeft, par_nWidth, par_nHeight)
    LOCAL loc_lOk
    loc_lOk = (par_oObj.Top = par_nTop) AND (par_oObj.Left = par_nLeft) AND ;
              (par_oObj.Width = par_nWidth) AND (par_oObj.Height = par_nHeight)
    RETURN "  " + IIF(loc_lOk, "OK   ", "DIFF ") + PADR(par_cNome, 20) + ;
           " T/L/W/H=" + TRANSFORM(par_oObj.Top) + "/" + TRANSFORM(par_oObj.Left) + "/" + ;
           TRANSFORM(par_oObj.Width) + "/" + TRANSFORM(par_oObj.Height) + ;
           " esperado=" + TRANSFORM(par_nTop) + "/" + TRANSFORM(par_nLeft) + "/" + ;
           TRANSFORM(par_nWidth) + "/" + TRANSFORM(par_nHeight) + CHR(13) + CHR(10)
ENDPROC

PROCEDURE ProbeTexto(par_oLbl, par_cNome)
    LOCAL loc_nPix, loc_lCabe
    *-- TXTWIDTH devolve a largura em CARACTERES medios; FONTMETRIC(6) eh a
    *-- largura media do caractere na fonte, logo o produto eh em PIXELS.
    loc_nPix  = TXTWIDTH(par_oLbl.Caption, par_oLbl.FontName, par_oLbl.FontSize, ;
                IIF(par_oLbl.FontBold, "B", "")) * ;
                FONTMETRIC(6, par_oLbl.FontName, par_oLbl.FontSize, ;
                IIF(par_oLbl.FontBold, "B", ""))
    loc_lCabe = (loc_nPix <= par_oLbl.Width)
    RETURN "  " + IIF(loc_lCabe, "CABE  ", "CORTA ") + PADR(par_cNome, 22) + ;
           " texto=" + PADL(TRANSFORM(loc_nPix), 4) + "px Width=" + ;
           PADL(TRANSFORM(par_oLbl.Width), 4) + "px AutoSize=" + ;
           TRANSFORM(par_oLbl.AutoSize) + " [" + par_oLbl.Caption + "]" + CHR(13) + CHR(10)
ENDPROC

PROCEDURE ProbeOrdem(par_oForm)
    LOCAL loc_nI, loc_c
    loc_c = ""
    FOR loc_nI = 1 TO par_oForm.ControlCount
        loc_c = loc_c + "  [" + PADL(TRANSFORM(loc_nI), 2) + "] " + ;
                par_oForm.Controls(loc_nI).Name + CHR(13) + CHR(10)
    ENDFOR
    RETURN loc_c
ENDPROC
