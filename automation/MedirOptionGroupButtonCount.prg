* MedirOptionGroupButtonCount.prg - mede o ButtonCount DEFAULT de um
* OptionGroup/CommandGroup criado por AddObject, e se WITH aninhado alcanca
* .Buttons(N) quando o alvo do WITH externo eh uma EXPRESSAO com dois pontos.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gcOut
gcOut = "C:\4c\automation\medir_optiongroup.txt"
STRTOFILE("SMOKE_OK" + CHR(13) + CHR(10), gcOut)
ON ERROR STRTOFILE("ERRO VFP: " + MESSAGE() + " / linha " + TRANSFORM(LINENO()) + ;
                   CHR(13) + CHR(10), gcOut, 1)

LOCAL loFrm, loPag
loFrm = CREATEOBJECT("Form")
loFrm.AddObject("pgf1", "PageFrame")
loFrm.pgf1.PageCount = 1
loPag = loFrm.pgf1.Page1

*-- 1) ButtonCount default de OptionGroup e CommandGroup via AddObject
loPag.AddObject("og1", "OptionGroup")
loPag.AddObject("cg1", "CommandGroup")
LogMed("OptionGroup  ButtonCount default = " + TRANSFORM(loPag.og1.ButtonCount))
LogMed("CommandGroup ButtonCount default = " + TRANSFORM(loPag.cg1.ButtonCount))

*-- 2) WITH aninhado com alvo externo = EXPRESSAO de dois pontos
loPag.AddObject("og2", "OptionGroup")
TRY
    WITH loPag.og2
        .ButtonCount = 2
        WITH .Buttons(1)
            .Caption = "A"
        ENDWITH
    ENDWITH
    LogMed("WITH loPag.og2 + WITH .Buttons(1) com ButtonCount ANTES -> OK, Cap=[" + ;
        loPag.og2.Buttons(1).Caption + "]")
CATCH TO loE
    LogMed("WITH aninhado com ButtonCount ANTES -> ERRO: " + loE.Message)
ENDTRY

*-- 3) WITH aninhado SEM declarar ButtonCount (o caso do dump)
loPag.AddObject("og3", "OptionGroup")
TRY
    WITH loPag.og3
        .Top = 10
        WITH .Buttons(1)
            .Caption = "B"
        ENDWITH
    ENDWITH
    LogMed("WITH aninhado SEM ButtonCount -> OK, Cap=[" + loPag.og3.Buttons(1).Caption + "]")
CATCH TO loE
    LogMed("WITH aninhado SEM ButtonCount -> ERRO: " + loE.Message)
ENDTRY

*-- 4) caminho EXPLICITO sem WITH aninhado, tambem sem ButtonCount
loPag.AddObject("og4", "OptionGroup")
TRY
    loPag.og4.Top = 10
    WITH loPag.og4.Buttons(1)
        .Caption = "C"
    ENDWITH
    LogMed("Caminho explicito SEM ButtonCount -> OK, Cap=[" + loPag.og4.Buttons(1).Caption + "]")
CATCH TO loE
    LogMed("Caminho explicito SEM ButtonCount -> ERRO: " + loE.Message)
ENDTRY

*-- 5) ButtonCount = 2 explicito + caminho explicito
loPag.AddObject("og5", "OptionGroup")
TRY
    loPag.og5.ButtonCount = 2
    WITH loPag.og5.Buttons(2)
        .Caption = "D"
    ENDWITH
    LogMed("Explicito COM ButtonCount=2 -> OK, Bt2=[" + loPag.og5.Buttons(2).Caption + "]")
CATCH TO loE
    LogMed("Explicito COM ButtonCount=2 -> ERRO: " + loE.Message)
ENDTRY

LogMed("FIM")
QUIT

PROCEDURE LogMed(par_cTexto)
    STRTOFILE(par_cTexto + CHR(13) + CHR(10), gcOut, 1)
ENDPROC
