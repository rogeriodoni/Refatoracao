*-- Probe da Fase 3 do task859 (FormSIGMDVND) - compilacao + instanciacao
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

LOCAL lcRes, lcOut
lcOut = "C:\4c\automation\vfp_helpers\probe859_f3_resultado.txt"
lcRes = ""

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\vfp_helpers\probe859_f3_dialogs.txt"

PUBLIC gnConnHandle
gnConnHandle = 0

*-- config.prg define SO as globais gc_4c_Caminho* e retorna.
*-- ConfigurarAmbiente() NAO eh chamado: ele pendura nesta maquina.
CD C:\4c\projeto\app\start
DO config.prg

SET PATH TO (gc_4c_CaminhoBase + "," + gc_4c_CaminhoClasses + "," + ;
             gc_4c_CaminhoUtils + "," + gc_4c_CaminhoForms + "," + ;
             gc_4c_CaminhoIcones)

SET PROCEDURE TO (gc_4c_CaminhoClasses + "dataaccess.prg")   ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "businessbase.prg") ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "formbase.prg")     ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "gridbase.prg")     ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "FormErro.prg")     ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "functions.prg")    ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "messages.prg")     ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "validators.prg")   ADDITIVE

lcRes = lcRes + "=== COMPILACAO ===" + CHR(13) + CHR(10)

LOCAL lcBO, lcForm
lcBO   = gc_4c_CaminhoClasses + "SIGMDVNDBO.prg"
lcForm = gc_4c_CaminhoForms + "operacionais\FormSIGMDVND.prg"

ERASE (STRTRAN(UPPER(lcBO),   ".PRG", ".FXP"))
ERASE (STRTRAN(UPPER(lcBO),   ".PRG", ".ERR"))
ERASE (STRTRAN(UPPER(lcForm), ".PRG", ".FXP"))
ERASE (STRTRAN(UPPER(lcForm), ".PRG", ".ERR"))

COMPILE (lcBO)
COMPILE (lcForm)

lcRes = lcRes + "BO.FXP   = " + TRANSFORM(FILE(STRTRAN(UPPER(lcBO),   ".PRG", ".FXP"))) + CHR(13) + CHR(10)
lcRes = lcRes + "BO.ERR   = " + TRANSFORM(FILE(STRTRAN(UPPER(lcBO),   ".PRG", ".ERR"))) + CHR(13) + CHR(10)
lcRes = lcRes + "FORM.FXP = " + TRANSFORM(FILE(STRTRAN(UPPER(lcForm), ".PRG", ".FXP"))) + CHR(13) + CHR(10)
lcRes = lcRes + "FORM.ERR = " + TRANSFORM(FILE(STRTRAN(UPPER(lcForm), ".PRG", ".ERR"))) + CHR(13) + CHR(10)

IF FILE(STRTRAN(UPPER(lcForm), ".PRG", ".ERR"))
    lcRes = lcRes + "--- conteudo do FORM.ERR ---" + CHR(13) + CHR(10)
    lcRes = lcRes + FILETOSTR(STRTRAN(UPPER(lcForm), ".PRG", ".ERR")) + CHR(13) + CHR(10)
ENDIF
IF FILE(STRTRAN(UPPER(lcBO), ".PRG", ".ERR"))
    lcRes = lcRes + "--- conteudo do BO.ERR ---" + CHR(13) + CHR(10)
    lcRes = lcRes + FILETOSTR(STRTRAN(UPPER(lcBO), ".PRG", ".ERR")) + CHR(13) + CHR(10)
ENDIF

STRTOFILE(lcRes, lcOut)

*-- Carrega as classes recem-compiladas
SET PROCEDURE TO (lcBO)   ADDITIVE
SET PROCEDURE TO (lcForm) ADDITIVE

lcRes = lcRes + CHR(13) + CHR(10) + "=== INSTANCIACAO ===" + CHR(13) + CHR(10)
STRTOFILE(lcRes, lcOut)

LOCAL loForm, loErr
loForm = .NULL.
TRY
    loForm = CREATEOBJECT("FormSIGMDVND")
CATCH TO loErr
    lcRes = lcRes + "EXCECAO: " + loErr.Message + " | LN=" + TRANSFORM(loErr.LineNo) + ;
            " | PROC=" + loErr.Procedure + CHR(13) + CHR(10)
ENDTRY

lcRes = lcRes + "VARTYPE(loForm) = [" + VARTYPE(loForm) + "]  (esperado O)" + CHR(13) + CHR(10)

IF VARTYPE(loForm) = "O"
    lcRes = lcRes + CHR(13) + CHR(10) + "--- propriedades do FORM (dump: 718x195) ---" + CHR(13) + CHR(10)
    lcRes = lcRes + "BaseClass    = [" + loForm.BaseClass + "]" + CHR(13) + CHR(10)
    lcRes = lcRes + "Caption      = [" + loForm.Caption + "]" + CHR(13) + CHR(10)
    lcRes = lcRes + "Width/Height = " + TRANSFORM(loForm.Width) + "/" + TRANSFORM(loForm.Height) + CHR(13) + CHR(10)
    lcRes = lcRes + "BorderStyle  = " + TRANSFORM(loForm.BorderStyle) + CHR(13) + CHR(10)
    lcRes = lcRes + "AutoCenter   = " + TRANSFORM(loForm.AutoCenter) + CHR(13) + CHR(10)
    lcRes = lcRes + "WindowType   = " + TRANSFORM(loForm.WindowType) + "  (0 em ModoTeste)" + CHR(13) + CHR(10)
    lcRes = lcRes + "DataSession  = " + TRANSFORM(loForm.DataSession) + CHR(13) + CHR(10)
    lcRes = lcRes + "TitleBar     = " + TRANSFORM(loForm.TitleBar) + CHR(13) + CHR(10)
    lcRes = lcRes + "ControlBox   = " + TRANSFORM(loForm.ControlBox) + CHR(13) + CHR(10)
    lcRes = lcRes + "MaxButton    = " + TRANSFORM(loForm.MaxButton) + CHR(13) + CHR(10)
    lcRes = lcRes + "MinButton    = " + TRANSFORM(loForm.MinButton) + CHR(13) + CHR(10)
    lcRes = lcRes + "Closable     = " + TRANSFORM(loForm.Closable) + "  (nao declarado - esperado .T.)" + CHR(13) + CHR(10)
    lcRes = lcRes + "Picture      = [" + loForm.Picture + "]" + CHR(13) + CHR(10)
    lcRes = lcRes + "ControlCount = " + TRANSFORM(loForm.ControlCount) + CHR(13) + CHR(10)
    lcRes = lcRes + "BO VARTYPE   = [" + VARTYPE(loForm.this_oBusinessObject) + "]" + CHR(13) + CHR(10)

    IF VARTYPE(loForm.this_oBusinessObject) = "O"
        lcRes = lcRes + "BO.this_cTabela      = [" + loForm.this_oBusinessObject.this_cTabela + "]" + CHR(13) + CHR(10)
        lcRes = lcRes + "BO.this_cCampoChave  = [" + loForm.this_oBusinessObject.this_cCampoChave + "]" + CHR(13) + CHR(10)
        lcRes = lcRes + "BO chave 3+20+6      = [" + loForm.this_oBusinessObject.MontarChaveEmpDopNums("001", "MALOTE", 3) + "]" + CHR(13) + CHR(10)
        lcRes = lcRes + "LEN(chave)           = " + TRANSFORM(LEN(loForm.this_oBusinessObject.MontarChaveEmpDopNums("001", "MALOTE", 3))) + "  (esperado 29)" + CHR(13) + CHR(10)
    ENDIF

    lcRes = lcRes + CHR(13) + CHR(10) + "--- cabecalho (cnt_4c_Sombra) ---" + CHR(13) + CHR(10)
    IF PEMSTATUS(loForm, "cnt_4c_Sombra", 5)
        WITH loForm.cnt_4c_Sombra
            lcRes = lcRes + "cnt Top/Left/W/H  = " + TRANSFORM(.Top) + "/" + TRANSFORM(.Left) + ;
                    "/" + TRANSFORM(.Width) + "/" + TRANSFORM(.Height) + CHR(13) + CHR(10)
            lcRes = lcRes + "cnt BackColor     = " + TRANSFORM(.BackColor) + ;
                    "  (RGB(100,100,100)=" + TRANSFORM(RGB(100,100,100)) + ")" + CHR(13) + CHR(10)
            lcRes = lcRes + "cnt BackStyle     = " + TRANSFORM(.BackStyle) + CHR(13) + CHR(10)
            lcRes = lcRes + "cnt Visible       = " + TRANSFORM(.Visible) + CHR(13) + CHR(10)
            lcRes = lcRes + "cnt ControlCount  = " + TRANSFORM(.ControlCount) + CHR(13) + CHR(10)
        ENDWITH

        WITH loForm.cnt_4c_Sombra.lbl_4c_LblSombra
            lcRes = lcRes + "lblSombra Cap/T/L/W/H/Fore/Vis = [" + .Caption + "] " + ;
                    TRANSFORM(.Top) + "/" + TRANSFORM(.Left) + "/" + TRANSFORM(.Width) + ;
                    "/" + TRANSFORM(.Height) + "/" + TRANSFORM(.ForeColor) + "/" + ;
                    TRANSFORM(.Visible) + CHR(13) + CHR(10)
            lcRes = lcRes + "lblSombra AutoSize/WordWrap    = " + TRANSFORM(.AutoSize) + ;
                    "/" + TRANSFORM(.WordWrap) + CHR(13) + CHR(10)
        ENDWITH

        WITH loForm.cnt_4c_Sombra.lbl_4c_LblTitulo
            lcRes = lcRes + "lblTitulo Cap/T/L/W/H/Fore/Vis = [" + .Caption + "] " + ;
                    TRANSFORM(.Top) + "/" + TRANSFORM(.Left) + "/" + TRANSFORM(.Width) + ;
                    "/" + TRANSFORM(.Height) + "/" + TRANSFORM(.ForeColor) + "/" + ;
                    TRANSFORM(.Visible) + CHR(13) + CHR(10)
            lcRes = lcRes + "lblTitulo AutoSize/WordWrap    = " + TRANSFORM(.AutoSize) + ;
                    "/" + TRANSFORM(.WordWrap) + CHR(13) + CHR(10)
        ENDWITH
    ELSE
        lcRes = lcRes + "*** cnt_4c_Sombra AUSENTE ***" + CHR(13) + CHR(10)
    ENDIF

    *-- Nenhum PageFrame deve existir (layout FLAT - o legado nao tem)
    lcRes = lcRes + CHR(13) + CHR(10) + "--- layout FLAT ---" + CHR(13) + CHR(10)
    lcRes = lcRes + "pgf_4c_Paginas existe = " + ;
            TRANSFORM(PEMSTATUS(loForm, "pgf_4c_Paginas", 5)) + "  (esperado .F.)" + CHR(13) + CHR(10)
    lcRes = lcRes + "Controls(1).Name      = [" + loForm.Controls(1).Name + "]" + CHR(13) + CHR(10)

    *-- Regra #51/#3: metodos que o harness chama de fora tem de ser PUBLIC.
    *-- PEMSTATUS(...,2) devolve .T. quando o metodo eh PROTECTED
    lcRes = lcRes + CHR(13) + CHR(10) + "--- visibilidade (PEMSTATUS attr 2 = PROTECTED) ---" + CHR(13) + CHR(10)
    lcRes = lcRes + "ValidarParametros          PROTECTED = " + ;
            TRANSFORM(PEMSTATUS(loForm, "ValidarParametros", 2)) + "  (esperado .F.)" + CHR(13) + CHR(10)
    lcRes = lcRes + "CarregarParametrosSistema  PROTECTED = " + ;
            TRANSFORM(PEMSTATUS(loForm, "CarregarParametrosSistema", 2)) + "  (esperado .F.)" + CHR(13) + CHR(10)
    lcRes = lcRes + "TornarControlesVisiveis    PROTECTED = " + ;
            TRANSFORM(PEMSTATUS(loForm, "TornarControlesVisiveis", 2)) + "  (esperado .F.)" + CHR(13) + CHR(10)
    lcRes = lcRes + "BO.CarregarParametros      PROTECTED = " + ;
            TRANSFORM(PEMSTATUS(loForm.this_oBusinessObject, "CarregarParametros", 2)) + "  (esperado .F.)" + CHR(13) + CHR(10)

    *-- Chamadas externas reais dos metodos PUBLIC (o que o harness faz)
    lcRes = lcRes + CHR(13) + CHR(10) + "--- chamada externa dos metodos PUBLIC ---" + CHR(13) + CHR(10)
    LOCAL llVP, llCP, llTV
    llVP = loForm.ValidarParametros()
    llCP = loForm.CarregarParametrosSistema()
    llTV = loForm.TornarControlesVisiveis()
    lcRes = lcRes + "ValidarParametros()         = " + TRANSFORM(llVP) + CHR(13) + CHR(10)
    lcRes = lcRes + "CarregarParametrosSistema() = " + TRANSFORM(llCP) + CHR(13) + CHR(10)
    lcRes = lcRes + "TornarControlesVisiveis()   = " + TRANSFORM(llTV) + CHR(13) + CHR(10)

    loForm.Release()
    loForm = .NULL.
    lcRes = lcRes + CHR(13) + CHR(10) + "Release OK" + CHR(13) + CHR(10)
ENDIF

lcRes = lcRes + CHR(13) + CHR(10) + "FIM" + CHR(13) + CHR(10)
STRTOFILE(lcRes, lcOut)

QUIT
