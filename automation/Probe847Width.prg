* Probe847Width.prg - mede se FormatarGridLista (FontName/FontSize no Grid)
* DESCARTA as Column.Width do pColuna legado (31/45/45/220/150/150).
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gnConnHandle, gb_4c_ValidandoUI, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
PUBLIC gc_4c_UsuarioLogado
gnConnHandle           = 0
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe847width_dialogs.txt"
gc_4c_UsuarioLogado    = "TESTE"

LOCAL lcLog, loForm, loErr, loG
lcLog = "C:\4c\automation\probe847width.txt"
STRTOFILE("CK00 inicio" + CHR(13) + CHR(10), lcLog)

DO ("C:\4c\projeto\app\start\config.prg")
gb_4c_ValidandoUI = .T.

SET PATH TO (gc_4c_CaminhoBase + "," + gc_4c_CaminhoClasses + "," + ;
             gc_4c_CaminhoUtils + "," + gc_4c_CaminhoForms + "," + gc_4c_CaminhoIcones)
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "functions.prg")          ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "messages.prg")           ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoUtils   + "validators.prg")         ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "dataaccess.prg")         ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "businessbase.prg")       ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "formbase.prg")           ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "gridbase.prg")           ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "FormErro.prg")           ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "FormBuscaAuxiliar.prg")  ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoClasses + "SigIdIsrBO.prg")         ADDITIVE
SET PROCEDURE TO (gc_4c_CaminhoForms   + "cadastros\FormSigIdIsr.prg") ADDITIVE

loForm = CREATEOBJECT("FormSigIdIsr")
loG    = loForm.pgf_4c_Paginas.Page1.grd_4c_Lista

STRTOFILE("CK01 recem-criado W=" + ProbeW(loG) + CHR(13) + CHR(10), lcLog, .T.)

*-- Reproduz a ordem de CarregarLista passo a passo
loForm.this_oBusinessObject.Buscar("")
loG.ColumnCount  = 6
loG.RecordSource = "cursor_4c_Dados"
STRTOFILE("CK02 pos-RecordSource W=" + ProbeW(loG) + CHR(13) + CHR(10), lcLog, .T.)

loG.Column1.ControlSource = "cursor_4c_Dados.Emps"
loG.Column2.ControlSource = "cursor_4c_Dados.Tipos"
loG.Column3.ControlSource = "cursor_4c_Dados.Series"
loG.Column4.ControlSource = "cursor_4c_Dados.Descs"
loG.Column5.ControlSource = "cursor_4c_Dados.OperRets"
loG.Column6.ControlSource = "cursor_4c_Dados.OperEnts"
STRTOFILE("CK03 pos-ControlSource W=" + ProbeW(loG) + CHR(13) + CHR(10), lcLog, .T.)

loG.Column1.Width = 31
loG.Column2.Width = 45
loG.Column3.Width = 45
loG.Column4.Width = 220
loG.Column5.Width = 150
loG.Column6.Width = 150
STRTOFILE("CK04 pos-Width (esperado 31/45/45/220/150/150) W=" + ProbeW(loG) + CHR(13) + CHR(10), lcLog, .T.)

loG.Column1.Header1.Caption = "Emp"
loG.Column4.Header1.Caption = "Descricao"
STRTOFILE("CK05 pos-Header W=" + ProbeW(loG) + CHR(13) + CHR(10), lcLog, .T.)

*-- O suspeito: FontName/FontSize no GRID recalcula as larguras
loG.FontName = "Tahoma"
STRTOFILE("CK06 pos-FontName W=" + ProbeW(loG) + CHR(13) + CHR(10), lcLog, .T.)
loG.FontSize = 8
STRTOFILE("CK07 pos-FontSize W=" + ProbeW(loG) + CHR(13) + CHR(10), lcLog, .T.)

*-- Reaplicar DEPOIS da fonte resolve?
loG.Column1.Width = 31
loG.Column4.Width = 220
STRTOFILE("CK08 reaplicando DEPOIS da fonte W=" + ProbeW(loG) + CHR(13) + CHR(10), lcLog, .T.)

STRTOFILE("CK99 fim" + CHR(13) + CHR(10), lcLog, .T.)
QUIT

FUNCTION ProbeW(par_oGrid)
    RETURN TRANSFORM(par_oGrid.Column1.Width) + "/" + TRANSFORM(par_oGrid.Column2.Width) + "/" + ;
           TRANSFORM(par_oGrid.Column3.Width) + "/" + TRANSFORM(par_oGrid.Column4.Width) + "/" + ;
           TRANSFORM(par_oGrid.Column5.Width) + "/" + TRANSFORM(par_oGrid.Column6.Width)
ENDFUNC
