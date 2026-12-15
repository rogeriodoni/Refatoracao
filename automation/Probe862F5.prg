* Probe862F5.prg - Instancia Formsigparam (Fase 5 da task862) e MEDE o que a
* fase entregou: os controles das 8 paginas de layout plano.
* A PROVA vem do arquivo de saida - .fxp e exit=0 nao provam execucao.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gcOut, gb_4c_ModoTeste, gb_4c_ValidandoUI, gc_4c_ArquivoErroTeste
gcOut = "C:\4c\automation\probe862f5.txt"
STRTOFILE("SMOKE_OK - probe executou" + CHR(13) + CHR(10), gcOut)

ON ERROR STRTOFILE("ERRO VFP: " + MESSAGE() + " / " + MESSAGE(1) + ;
                   " / linha " + TRANSFORM(LINENO()) + CHR(13) + CHR(10), gcOut, 1)

gb_4c_ModoTeste        = .T.
gb_4c_ValidandoUI      = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe862f5_erro.txt"
IF FILE(gc_4c_ArquivoErroTeste)
    DELETE FILE (gc_4c_ArquivoErroTeste)
ENDIF

DO ("C:\4c\projeto\app\start\config.prg")
Log862("config.prg carregado")

ConfigurarAmbiente()
GarantirClasse("Formsigparam")
Log862("Ambiente + GarantirClasse OK")

LOCAL loForm, loPgf, loPag, lnP, lnI, loC
LOCAL lnTxt, lnLbl, lnCbo, lnChk, lnOpt, lnShp, lnSpn, lnCmd, lnOutro
LOCAL lnOcultos, lnAcimaFaixa, lnForaPagina, lcFora, lcOcultos, lnTotTxt

loForm = CREATEOBJECT("Formsigparam")
Log862("CREATEOBJECT -> VARTYPE=" + VARTYPE(loForm))

IF VARTYPE(loForm) # "O"
    Log862("FALHOU: form nao instanciou")
    IF FILE(gc_4c_ArquivoErroTeste)
        Log862("ERRO FORMBASE: " + FILETOSTR(gc_4c_ArquivoErroTeste))
    ENDIF
    Log862("PROBE FIM")
    QUIT
ENDIF

loPgf = loForm.pgf_4c_Paginas
Log862("PageFrame PageCount=" + TRANSFORM(loPgf.PageCount) + ;
       " ActivePage=" + TRANSFORM(loPgf.ActivePage))

lnTotTxt     = 0
lnOcultos    = 0
lnAcimaFaixa = 0
lnForaPagina = 0
lcFora       = ""
lcOcultos    = ""

FOR lnP = 1 TO 8
    loPag = loPgf.Pages(lnP)
    STORE 0 TO lnTxt, lnLbl, lnCbo, lnChk, lnOpt, lnShp, lnSpn, lnCmd, lnOutro

    FOR lnI = 1 TO loPag.ControlCount
        loC = loPag.Controls(lnI)
        DO CASE
            CASE UPPER(loC.BaseClass) == "TEXTBOX"       && campo de entrada
                lnTxt = lnTxt + 1
            CASE UPPER(loC.BaseClass) == "LABEL"
                lnLbl = lnLbl + 1
            CASE UPPER(loC.BaseClass) == "COMBOBOX"
                lnCbo = lnCbo + 1
            CASE UPPER(loC.BaseClass) == "CHECKBOX"
                lnChk = lnChk + 1
            CASE UPPER(loC.BaseClass) == "OPTIONGROUP"
                lnOpt = lnOpt + 1
            CASE UPPER(loC.BaseClass) == "SHAPE"
                lnShp = lnShp + 1
            CASE UPPER(loC.BaseClass) == "SPINNER"
                lnSpn = lnSpn + 1
            CASE UPPER(loC.BaseClass) == "COMMANDBUTTON"
                lnCmd = lnCmd + 1
            OTHERWISE
                lnOutro = lnOutro + 1
        ENDCASE

        *-- quem o SCX esconde continua escondido (Tag = OCULTO)
        IF !loC.Visible
            lnOcultos = lnOcultos + 1
            lcOcultos = lcOcultos + IIF(EMPTY(lcOcultos), "", ", ") + ;
                        "pg" + TRANSFORM(lnP) + "." + loC.Name + ;
                        "[Tag=" + ALLTRIM(loC.Tag) + "]"
        ENDIF

        *-- nenhum controle de dados pode ficar sob a faixa do cabecalho
        *-- (0..80) nem sob a barra de navegacao (76..149)
        IF loC.Top < 150
            lnAcimaFaixa = lnAcimaFaixa + 1
            lcFora = lcFora + IIF(EMPTY(lcFora), "", ", ") + ;
                     "pg" + TRANSFORM(lnP) + "." + loC.Name + "@" + TRANSFORM(loC.Top)
        ENDIF

        *-- e nenhum pode passar da largura UTIL da pagina (seria RECORTADO).
        *-- Page NAO expoe Width/Height (CLAUDE.md #9.2) - a medida eh
        *-- PageWidth/PageHeight do proprio PageFrame.
        IF (loC.Left + loC.Width) > loPgf.PageWidth
            lnForaPagina = lnForaPagina + 1
            lcFora = lcFora + IIF(EMPTY(lcFora), "", ", ") + ;
                     "pg" + TRANSFORM(lnP) + "." + loC.Name + ;
                     " L+W=" + TRANSFORM(loC.Left + loC.Width) + ;
                     ">" + TRANSFORM(loPgf.PageWidth)
            ENDIF
    ENDFOR

    lnTotTxt = lnTotTxt + lnTxt
    Log862("Pg" + PADL(TRANSFORM(lnP), 2) + " [" + PADR(loPag.Caption, 26) + "]" + ;
           " ctrls=" + PADL(TRANSFORM(loPag.ControlCount), 3) + ;
           " txt=" + PADL(TRANSFORM(lnTxt), 2) + ;
           " lbl=" + PADL(TRANSFORM(lnLbl), 3) + ;
           " cbo=" + PADL(TRANSFORM(lnCbo), 2) + ;
           " chk=" + PADL(TRANSFORM(lnChk), 2) + ;
           " opt=" + PADL(TRANSFORM(lnOpt), 2) + ;
           " shp=" + PADL(TRANSFORM(lnShp), 2) + ;
           " spn=" + PADL(TRANSFORM(lnSpn), 2) + ;
           " cmd=" + PADL(TRANSFORM(lnCmd), 2) + ;
           " outro=" + TRANSFORM(lnOutro))
ENDFOR

Log862("TOTAL TextBox nas 8 paginas = " + TRANSFORM(lnTotTxt))
Log862("Controles invisiveis = " + TRANSFORM(lnOcultos) + "  -> " + lcOcultos)
Log862("Controles com Top < 150 = " + TRANSFORM(lnAcimaFaixa))
Log862("Controles alem da largura da pagina = " + TRANSFORM(lnForaPagina))
IF !EMPTY(lcFora)
    Log862("  DETALHE: " + lcFora)
ENDIF

*-- As paginas 9/10/11 ficam para a Fase 6 - medir para registrar o que falta
FOR lnP = 9 TO loPgf.PageCount
    Log862("Pg" + TRANSFORM(lnP) + " [" + ALLTRIM(loPgf.Pages(lnP).Caption) + ;
           "] ctrls=" + TRANSFORM(loPgf.Pages(lnP).ControlCount) + " (Fase 6)")
ENDFOR

*-- Os alvos de foco de cada pagina existem de fato?
Log862("Foco pg1 txt_4c_Cd_unidade=" + TRANSFORM(PEMSTATUS(loPgf.Page1, "txt_4c_Cd_unidade", 5)) + ;
       " pg2 txt_4c_Cd_moeda="        + TRANSFORM(PEMSTATUS(loPgf.Page2, "txt_4c_Cd_moeda", 5)) + ;
       " pg3 opt_4c_Opcao_imp="       + TRANSFORM(PEMSTATUS(loPgf.Page3, "opt_4c_Opcao_imp", 5)) + ;
       " pg4 txt_4c_Cons1="           + TRANSFORM(PEMSTATUS(loPgf.Page4, "txt_4c_Cons1", 5)) + ;
       " pg6 txt_4c_Grupo="           + TRANSFORM(PEMSTATUS(loPgf.Page6, "txt_4c_Grupo", 5)))

*-- Amostra: o campo com Format = "M" aceita somente a lista do InputMask
*-- (regra #24 - testar por ATRIBUICAO, KEYBOARD nao dirige Format M)
loPgf.Page1.txt_4c_Prvenda.Value = "S"
Log862("Prvenda <- 'S' => [" + loPgf.Page1.txt_4c_Prvenda.Value + "]" + ;
       " Format=[" + loPgf.Page1.txt_4c_Prvenda.Format + "]" + ;
       " InputMask=[" + loPgf.Page1.txt_4c_Prvenda.InputMask + "]")

*-- Navegar por TODAS as paginas com os campos no lugar (Refresh de pagina
*-- oculta nao pinta - regra #21/#46): nenhuma pode estourar
FOR lnP = 1 TO loPgf.PageCount
    IF !loForm.AlternarPagina(lnP)
        Log862("AlternarPagina(" + TRANSFORM(lnP) + ") devolveu .F.")
    ENDIF
ENDFOR
Log862("AlternarPagina 1..11 OK -> ActivePage=" + TRANSFORM(loPgf.ActivePage))

loForm.Release()
Log862("Release OK")

IF FILE(gc_4c_ArquivoErroTeste)
    Log862("ERRO FORMBASE: " + FILETOSTR(gc_4c_ArquivoErroTeste))
ELSE
    Log862("Sem arquivo de erro do FormBase")
ENDIF

Log862("PROBE FIM")
QUIT

PROCEDURE Log862(par_cTexto)
    STRTOFILE(par_cTexto + CHR(13) + CHR(10), gcOut, 1)
ENDPROC
