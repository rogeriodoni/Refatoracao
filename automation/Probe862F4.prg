* Probe862F4.prg - Instancia Formsigparam (Fase 4 da task862) e mede o que a
* fase entregou: PageFrame com a geometria do dump, barra de navegacao
* opt_4c_SelPagina (11 botoes com as legendas das paginas) e o funil
* AlternarPagina. A PROVA vem do arquivo de saida - .fxp e exit=0 nao provam
* execucao.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gcOut, gb_4c_ModoTeste, gb_4c_ValidandoUI, gc_4c_ArquivoErroTeste
gcOut = "C:\4c\automation\probe862f4.txt"
STRTOFILE("PROBE INICIO" + CHR(13) + CHR(10), gcOut)

gb_4c_ModoTeste        = .T.
gb_4c_ValidandoUI      = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe862f4_erro.txt"
IF FILE(gc_4c_ArquivoErroTeste)
    DELETE FILE (gc_4c_ArquivoErroTeste)
ENDIF

DO ("C:\4c\projeto\app\start\config.prg")
Log862("config.prg carregado")

ConfigurarAmbiente()
Log862("ConfigurarAmbiente OK")

GarantirClasse("Formsigparam")
Log862("GarantirClasse OK")

LOCAL loForm, loPgf, loOpt, lnI, lcLinha
loForm = CREATEOBJECT("Formsigparam")
Log862("CREATEOBJECT -> VARTYPE=" + VARTYPE(loForm))

IF VARTYPE(loForm) = "O"
    Log862("Caption=[" + loForm.Caption + "] Width=" + TRANSFORM(loForm.Width) + ;
           " Height=" + TRANSFORM(loForm.Height))

    *-- Z-order dos filhos diretos do form
    lcLinha = ""
    FOR lnI = 1 TO loForm.ControlCount
        lcLinha = lcLinha + IIF(EMPTY(lcLinha), "", " | ") + UPPER(loForm.Controls(lnI).Name)
    ENDFOR
    Log862("Form z-order: " + lcLinha)

    loPgf = loForm.pgf_4c_Paginas
    Log862("PageFrame: Top=" + TRANSFORM(loPgf.Top) + " Left=" + TRANSFORM(loPgf.Left) + ;
           " W=" + TRANSFORM(loPgf.Width) + " H=" + TRANSFORM(loPgf.Height) + ;
           " PageCount=" + TRANSFORM(loPgf.PageCount) + ;
           " Tabs=" + TRANSFORM(loPgf.Tabs) + " TabStretch=" + TRANSFORM(loPgf.TabStretch) + ;
           " ActivePage=" + TRANSFORM(loPgf.ActivePage) + ;
           " Visible=" + TRANSFORM(loPgf.Visible))

    *-- A barra de navegacao existe e tem um botao por pagina?
    Log862("opt_4c_SelPagina existe=" + TRANSFORM(PEMSTATUS(loForm, "opt_4c_SelPagina", 5)))
    loOpt = loForm.opt_4c_SelPagina
    Log862("SelPagina: Top=" + TRANSFORM(loOpt.Top) + " Left=" + TRANSFORM(loOpt.Left) + ;
           " W=" + TRANSFORM(loOpt.Width) + " H=" + TRANSFORM(loOpt.Height) + ;
           " ButtonCount=" + TRANSFORM(loOpt.ButtonCount) + ;
           " Value=" + TRANSFORM(loOpt.Value) + ;
           " BackStyle=" + TRANSFORM(loOpt.BackStyle) + ;
           " BorderStyle=" + TRANSFORM(loOpt.BorderStyle) + ;
           " Visible=" + TRANSFORM(loOpt.Visible))

    *-- Legenda/geometria de CADA botao x Caption da pagina correspondente
    FOR lnI = 1 TO loOpt.ButtonCount
        Log862("  Bt" + TRANSFORM(lnI) + ": Cap=[" + loOpt.Buttons(lnI).Caption + "]" + ;
               " PagCap=[" + loPgf.Pages(lnI).Caption + "]" + ;
               " L=" + TRANSFORM(loOpt.Buttons(lnI).Left) + ;
               " T=" + TRANSFORM(loOpt.Buttons(lnI).Top) + ;
               " W=" + TRANSFORM(loOpt.Buttons(lnI).Width) + ;
               " H=" + TRANSFORM(loOpt.Buttons(lnI).Height) + ;
               " Style=" + TRANSFORM(loOpt.Buttons(lnI).Style) + ;
               " Vis=" + TRANSFORM(loOpt.Buttons(lnI).Visible) + ;
               " Font=" + loOpt.Buttons(lnI).FontName + ;
               " Fore=" + TRANSFORM(loOpt.Buttons(lnI).ForeColor))
    ENDFOR

    *-- O ultimo botao cabe dentro do grupo?
    Log862("Ultimo botao: Left+Width=" + ;
           TRANSFORM(loOpt.Buttons(loOpt.ButtonCount).Left + loOpt.Buttons(loOpt.ButtonCount).Width) + ;
           " <= Grupo.Width=" + TRANSFORM(loOpt.Width))


    *-- Escopo dos metodos chamados de fora (regras #3 e #51): 2 = PROTECTED
    Log862("PROTECTED? AlternarPagina=" + TRANSFORM(PEMSTATUS(loForm, "AlternarPagina", 2)) + ;
           " SelPagina1Click="  + TRANSFORM(PEMSTATUS(loForm, "SelPagina1Click", 2)) + ;
           " SelPagina11Click=" + TRANSFORM(PEMSTATUS(loForm, "SelPagina11Click", 2)) + ;
           " BtnConfirmarClick="+ TRANSFORM(PEMSTATUS(loForm, "BtnConfirmarClick", 2)) + ;
           " BtnCancelarClick=" + TRANSFORM(PEMSTATUS(loForm, "BtnCancelarClick", 2)))

    *-- O funil navega por todas as paginas e sincroniza a barra?
    FOR lnI = 1 TO loPgf.PageCount
        Log862("AlternarPagina(" + TRANSFORM(lnI) + ")=" + TRANSFORM(loForm.AlternarPagina(lnI)) + ;
               " -> ActivePage=" + TRANSFORM(loPgf.ActivePage) + ;
               " SelPagina.Value=" + TRANSFORM(loOpt.Value))
    ENDFOR

    *-- Limites: fora da faixa nao troca de pagina e nao estoura
    Log862("AlternarPagina(0)=" + TRANSFORM(loForm.AlternarPagina(0)) + ;
           " AlternarPagina(12)=" + TRANSFORM(loForm.AlternarPagina(12)) + ;
           " AlternarPagina('x')=" + TRANSFORM(loForm.AlternarPagina("x")) + ;
           " -> ActivePage=" + TRANSFORM(loPgf.ActivePage))

    *-- Os handlers de cada botao disparam o funil?
    loForm.AlternarPagina(1)
    loForm.SelPagina7Click()
    Log862("SelPagina7Click -> ActivePage=" + TRANSFORM(loPgf.ActivePage) + ;
           " Value=" + TRANSFORM(loOpt.Value))
    loForm.SelPagina11Click()
    Log862("SelPagina11Click -> ActivePage=" + TRANSFORM(loPgf.ActivePage) + ;
           " Value=" + TRANSFORM(loOpt.Value))

    *-- Grupo Confirmar/Cancelar da Fase 3 segue de pe
    Log862("cmg_4c_Botoes: ButtonCount=" + TRANSFORM(loForm.cmg_4c_Botoes.ButtonCount) + ;
           " Bt1=[" + loForm.cmg_4c_Botoes.Buttons(1).Caption + "]" + ;
           " PicOK=" + TRANSFORM(FILE(loForm.cmg_4c_Botoes.Buttons(1).Picture)) + ;
           " Bt2=[" + loForm.cmg_4c_Botoes.Buttons(2).Caption + "]" + ;
           " PicOK=" + TRANSFORM(FILE(loForm.cmg_4c_Botoes.Buttons(2).Picture)))

    loForm.Release()
    Log862("Release OK")
ENDIF

IF FILE(gc_4c_ArquivoErroTeste)
    Log862("ARQUIVO DE ERRO DO FORMBASE: " + FILETOSTR(gc_4c_ArquivoErroTeste))
ELSE
    Log862("Sem arquivo de erro do FormBase")
ENDIF

Log862("PROBE FIM")
QUIT

PROCEDURE Log862(par_cTexto)
    STRTOFILE(par_cTexto + CHR(13) + CHR(10), gcOut, 1)
ENDPROC
