* Probe862F4Offset.prg - Mede o OFFSET real entre o Top de um controle dentro
* de uma Page e a sua posicao no FORM, para provar se o PageFrame.Top = -48 do
* dump deixa a area de cliente das paginas comecando em y = 0 (offset ZERO,
* que eh o que as Fases 5-8 vao assumir ao transcrever os Top crus do dump).
* OBJTOCLIENT(obj, 1) devolve o Top do objeto relativo ao form.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gcOut, gb_4c_ModoTeste, gb_4c_ValidandoUI, gc_4c_ArquivoErroTeste
gcOut = "C:\4c\automation\probe862f4offset.txt"
STRTOFILE("PROBE INICIO" + CHR(13) + CHR(10), gcOut)

gb_4c_ModoTeste        = .T.
gb_4c_ValidandoUI      = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe862f4offset_erro.txt"

DO ("C:\4c\projeto\app\start\config.prg")
ConfigurarAmbiente()
GarantirClasse("Formsigparam")

LOCAL loForm, loPgf, loPg, lnI
loForm = CREATEOBJECT("Formsigparam")
LogOff("CREATEOBJECT -> VARTYPE=" + VARTYPE(loForm))

IF VARTYPE(loForm) = "O"
    loPgf = loForm.pgf_4c_Paginas
    LogOff("PageFrame: Top=" + TRANSFORM(loPgf.Top) + " Height=" + TRANSFORM(loPgf.Height) + ;
           " Width=" + TRANSFORM(loPgf.Width) + ;
           " PageHeight=" + TRANSFORM(loPgf.PageHeight) + ;
           " PageWidth=" + TRANSFORM(loPgf.PageWidth) + ;
           " -> faixa de abas = Height - PageHeight = " + ;
           TRANSFORM(loPgf.Height - loPgf.PageHeight))

    *-- Sonda: Label no Top legado do PRIMEIRO campo da page1 (get_cd_unidade
    *-- esta em Top = 152 no dump) - onde ela cai no FORM?
    loPg = loPgf.Page1
    loPg.AddObject("lbl_4c_Sonda152", "Label")
    WITH loPg.lbl_4c_Sonda152
        .Caption = "SONDA"
        .Top     = 152
        .Left    = 181
        .Width   = 60
        .Height  = 17
        .Visible = .T.
    ENDWITH
    loPg.AddObject("lbl_4c_Sonda0", "Label")
    WITH loPg.lbl_4c_Sonda0
        .Caption = "SONDA0"
        .Top     = 0
        .Left    = 0
        .Width   = 60
        .Height  = 17
        .Visible = .T.
    ENDWITH

    loForm.Show(0)

    LogOff("Form.Visible=" + TRANSFORM(loForm.Visible))
    LogOff("Sonda Top=0   -> OBJTOCLIENT top no form = " + ;
           TRANSFORM(OBJTOCLIENT(loPg.lbl_4c_Sonda0, 1)))
    LogOff("Sonda Top=152 -> OBJTOCLIENT top no form = " + ;
           TRANSFORM(OBJTOCLIENT(loPg.lbl_4c_Sonda152, 1)))
    LogOff("Cabecalho (0..80)   -> OBJTOCLIENT top = " + ;
           TRANSFORM(OBJTOCLIENT(loForm.cnt_4c_Cabecalho, 1)) + ;
           " height = " + TRANSFORM(OBJTOCLIENT(loForm.cnt_4c_Cabecalho, 3)))
    LogOff("SelPagina (76..149) -> OBJTOCLIENT top = " + ;
           TRANSFORM(OBJTOCLIENT(loForm.opt_4c_SelPagina, 1)) + ;
           " height = " + TRANSFORM(OBJTOCLIENT(loForm.opt_4c_SelPagina, 3)))
    LogOff("SelPagina Bt7 (T=39) -> OBJTOCLIENT top = " + ;
           TRANSFORM(OBJTOCLIENT(loForm.opt_4c_SelPagina.Buttons(7), 1)) + ;
           " height = " + TRANSFORM(OBJTOCLIENT(loForm.opt_4c_SelPagina.Buttons(7), 3)))

    loForm.Hide()
    loForm.Release()
ENDIF

IF FILE(gc_4c_ArquivoErroTeste)
    LogOff("ARQUIVO DE ERRO DO FORMBASE: " + FILETOSTR(gc_4c_ArquivoErroTeste))
ELSE
    LogOff("Sem arquivo de erro do FormBase")
ENDIF

LogOff("PROBE FIM")
QUIT

PROCEDURE LogOff(par_cTexto)
    STRTOFILE(par_cTexto + CHR(13) + CHR(10), gcOut, 1)
ENDPROC
