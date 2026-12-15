*==============================================================================
* _probe870f3.prg - Probe de instanciacao do Formsigrelpf (Fase 3/task870)
* Descartavel. NAO chama ConfigurarAmbiente() (bloqueia nesta maquina).
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

#DEFINE LOGF "C:\4c\automation\_probe870f3.txt"

STRTOFILE("PROBE870F3 INICIO " + TTOC(DATETIME()) + CHR(13) + CHR(10), LOGF)

LOCAL loc_oForm, loc_oErro

DO config.prg
=STRTOFILE("CK01 config.prg OK" + CHR(13) + CHR(10), LOGF, 1)

SET PATH TO (gc_4c_CaminhoBase + "," + gc_4c_CaminhoClasses + "," + gc_4c_CaminhoUtils + ;
             "," + gc_4c_CaminhoForms + "," + gc_4c_CaminhoIcones)
SET PROCEDURE TO (gc_4c_CaminhoClasses + "dataaccess.prg")   ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "businessbase.prg") ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "formbase.prg")     ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "formerro.prg")     ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "functions.prg")    ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "messages.prg")     ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "validators.prg")   ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "sigrelpfBO.prg")   ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoForms + "operacionais\Formsigrelpf.prg") ADDITIVE
=STRTOFILE("CK02 SET PROCEDURE OK" + CHR(13) + CHR(10), LOGF, 1)

PUBLIC gnConnHandle, gb_4c_ModoTeste, gb_4c_ValidandoUI, gc_4c_ArquivoErroTeste
gnConnHandle           = 0
gb_4c_ValidandoUI      = .T.
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\_probe870f3_erros.txt"
gc_4c_UsuarioLogado    = "PROBE870"
=STRTOFILE("CK03 globais OK" + CHR(13) + CHR(10), LOGF, 1)

loc_oForm = .NULL.
TRY
    loc_oForm = CREATEOBJECT("Formsigrelpf")
    =STRTOFILE("CK04 CREATEOBJECT -> VARTYPE=" + VARTYPE(loc_oForm) + CHR(13) + CHR(10), LOGF, 1)
CATCH TO loc_oErro
    =STRTOFILE("CK04 CREATEOBJECT FALHOU: " + loc_oErro.Message + " LN=" + ;
        TRANSFORM(loc_oErro.LineNo) + " PROC=" + loc_oErro.Procedure + CHR(13) + CHR(10), LOGF, 1)
ENDTRY

IF VARTYPE(loc_oForm) = "O"
    =STRTOFILE("CK05 Caption=[" + loc_oForm.Caption + "] BaseClass=[" + loc_oForm.BaseClass + ;
        "] W=" + TRANSFORM(loc_oForm.Width) + " H=" + TRANSFORM(loc_oForm.Height) + ;
        " TitleBar=" + TRANSFORM(loc_oForm.TitleBar) + CHR(13) + CHR(10), LOGF, 1)

    *-- WindowType tem de continuar ESCRITIVEL (nada de THIS.Visible no Init)
    TRY
        loc_oForm.WindowType = 0
        =STRTOFILE("CK06 WindowType gravavel = SIM" + CHR(13) + CHR(10), LOGF, 1)
        loc_oForm.WindowType = 1
    CATCH TO loc_oErro
        =STRTOFILE("CK06 WindowType READ-ONLY: " + loc_oErro.Message + CHR(13) + CHR(10), LOGF, 1)
    ENDTRY

    *-- Casca visual criada
    =STRTOFILE("CK07 objetos:" + ;
        " cnt_4c_Sombra="   + TRANSFORM(PEMSTATUS(loc_oForm, "cnt_4c_Sombra", 5)) + ;
        " shp_4c_Shape1="   + TRANSFORM(PEMSTATUS(loc_oForm, "shp_4c_Shape1", 5)) + ;
        " cnt_4c_Aguarde="  + TRANSFORM(PEMSTATUS(loc_oForm, "cnt_4c_Aguarde", 5)) + ;
        " ControlCount="    + TRANSFORM(loc_oForm.ControlCount) + CHR(13) + CHR(10), LOGF, 1)

    *-- NENHUM PageFrame deve existir (o legado nao tem)
    =STRTOFILE("CK08 pgf_4c_Paginas existe = " + ;
        TRANSFORM(PEMSTATUS(loc_oForm, "pgf_4c_Paginas", 5)) + CHR(13) + CHR(10), LOGF, 1)

    *-- Faixa do cabecalho: visivel, cinza, com os dois Captions preenchidos
    =STRTOFILE("CK09 faixa: Visible=" + TRANSFORM(loc_oForm.cnt_4c_Sombra.Visible) + ;
        " BackColor=" + TRANSFORM(loc_oForm.cnt_4c_Sombra.BackColor) + ;
        " esperado=" + TRANSFORM(RGB(100,100,100)) + ;
        " W=" + TRANSFORM(loc_oForm.cnt_4c_Sombra.Width) + ;
        " H=" + TRANSFORM(loc_oForm.cnt_4c_Sombra.Height) + CHR(13) + CHR(10), LOGF, 1)

    =STRTOFILE("CK10 titulo: Sombra=[" + loc_oForm.cnt_4c_Sombra.lbl_4c_LblSombra.Caption + ;
        "] Titulo=[" + loc_oForm.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption + "]" + ;
        " AutoSizeS=" + TRANSFORM(loc_oForm.cnt_4c_Sombra.lbl_4c_LblSombra.AutoSize) + ;
        " HS=" + TRANSFORM(loc_oForm.cnt_4c_Sombra.lbl_4c_LblSombra.Height) + ;
        " HT=" + TRANSFORM(loc_oForm.cnt_4c_Sombra.lbl_4c_LblTitulo.Height) + ;
        " VisS=" + TRANSFORM(loc_oForm.cnt_4c_Sombra.lbl_4c_LblSombra.Visible) + ;
        " VisT=" + TRANSFORM(loc_oForm.cnt_4c_Sombra.lbl_4c_LblTitulo.Visible) + CHR(13) + CHR(10), LOGF, 1)

    *-- Painel Aguarde nasce OCULTO mas com os FILHOS visiveis
    =STRTOFILE("CK11 aguarde: Visible=" + TRANSFORM(loc_oForm.cnt_4c_Aguarde.Visible) + ;
        " esperado=.F. filho1=" + TRANSFORM(loc_oForm.cnt_4c_Aguarde.lbl_4c_Label1.Visible) + ;
        " filho2=" + TRANSFORM(loc_oForm.cnt_4c_Aguarde.lbl_4c_Label2.Visible) + ;
        " cap1=[" + loc_oForm.cnt_4c_Aguarde.lbl_4c_Label1.Caption + ;
        "] cap2=[" + loc_oForm.cnt_4c_Aguarde.lbl_4c_Label2.Caption + "]" + CHR(13) + CHR(10), LOGF, 1)

    *-- O funil MostrarAguarde liga e desliga
    loc_oForm.MostrarAguarde(.T.)
    =STRTOFILE("CK12 MostrarAguarde .T. -> Visible=" + ;
        TRANSFORM(loc_oForm.cnt_4c_Aguarde.Visible), LOGF, 1)
    loc_oForm.MostrarAguarde(.F.)
    =STRTOFILE(" / .F. -> Visible=" + TRANSFORM(loc_oForm.cnt_4c_Aguarde.Visible), LOGF, 1)
    loc_oForm.MostrarAguarde()
    =STRTOFILE(" / sem arg -> Visible=" + TRANSFORM(loc_oForm.cnt_4c_Aguarde.Visible) + ;
        CHR(13) + CHR(10), LOGF, 1)

    *-- Shape dentro da area do form (regra #30)
    =STRTOFILE("CK13 shape: T=" + TRANSFORM(loc_oForm.shp_4c_Shape1.Top) + ;
        " L=" + TRANSFORM(loc_oForm.shp_4c_Shape1.Left) + ;
        " W=" + TRANSFORM(loc_oForm.shp_4c_Shape1.Width) + ;
        " H=" + TRANSFORM(loc_oForm.shp_4c_Shape1.Height) + ;
        " L+W=" + TRANSFORM(loc_oForm.shp_4c_Shape1.Left + loc_oForm.shp_4c_Shape1.Width) + ;
        " FormW=" + TRANSFORM(loc_oForm.Width) + CHR(13) + CHR(10), LOGF, 1)

    *-- BO instanciado e escopo dos metodos chamados de fora
    =STRTOFILE("CK14 BO VARTYPE=" + VARTYPE(loc_oForm.this_oBusinessObject) + ;
        " ValidarParametros=" + TRANSFORM(PEMSTATUS(loc_oForm, "ValidarParametros", 5)) + ;
        " MostrarAguarde=" + TRANSFORM(PEMSTATUS(loc_oForm, "MostrarAguarde", 5)) + ;
        " TornarControlesVisiveis=" + TRANSFORM(PEMSTATUS(loc_oForm, "TornarControlesVisiveis", 5)) + ;
        CHR(13) + CHR(10), LOGF, 1)

    *-- Metodo do BO que o FORM chama de fora NAO pode ser PROTECTED (regra #51)
    IF VARTYPE(loc_oForm.this_oBusinessObject) = "O"
        =STRTOFILE("CK15 escopo BO 2=Protected: CarregarCursoresCambio=" + ;
            TRANSFORM(PEMSTATUS(loc_oForm.this_oBusinessObject, "CarregarCursoresCambio", 2)) + ;
            " LimparCursores=" + ;
            TRANSFORM(PEMSTATUS(loc_oForm.this_oBusinessObject, "LimparCursores", 2)) + ;
            CHR(13) + CHR(10), LOGF, 1)
    ENDIF

    *-- Destroy tem de rodar sem estourar
    TRY
        loc_oForm.Release()
        =STRTOFILE("CK16 Release OK" + CHR(13) + CHR(10), LOGF, 1)
    CATCH TO loc_oErro
        =STRTOFILE("CK16 Release FALHOU: " + loc_oErro.Message + " LN=" + ;
            TRANSFORM(loc_oErro.LineNo) + " PROC=" + loc_oErro.Procedure + CHR(13) + CHR(10), LOGF, 1)
    ENDTRY
ENDIF

=STRTOFILE("PROBE870F3 FIM" + CHR(13) + CHR(10), LOGF, 1)
QUIT
