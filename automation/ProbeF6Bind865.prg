*==============================================================================
* ProbeF6Bind865.prg - complemento do ProbeF6SigImpFu865: confere SO os
* BINDEVENT das celulas da grade do FormSIGIMPFU.
*
* AEVENTS com TRES argumentos estoura "Too many arguments" neste VFP9 - a
* forma que funciona eh AEVENTS(ArrayName, 0), que devolve TODAS as ligacoes
* da sessao: col 1 = objeto de origem, col 2 = evento, col 3 = objeto de
* destino, col 4 = metodo de destino.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gb_4c_ValidandoUI, gc_4c_ArquivoErroTeste
PUBLIC gl_4c_CargaSobDemanda, gnConnHandle

gc_4c_ArquivoErroTeste = "C:\4c\automation\_f6bind865_erros.txt"
STRTOFILE("", gc_4c_ArquivoErroTeste)

LOCAL lcOut, loForm, loErro, lcPath, lnTotal, lnI, lcNomeOrigem, loCelA, loCelB
LOCAL ARRAY laEv[1]
lcOut = ""

ON ERROR STRTOFILE("ON ERROR: " + MESSAGE() + " LN=" + TRANSFORM(LINENO()) + CHR(13) + CHR(10), ;
    "C:\4c\automation\_f6bind865_erros.txt", 1)

CD C:\4c\projeto\app\start
DO config.prg

gb_4c_ModoTeste       = .T.
gb_4c_ValidandoUI     = .T.
gl_4c_CargaSobDemanda = .F.
gnConnHandle          = -1

lcPath = gcCaminhoBase + "," + gcCaminhoClasses + "," + gcCaminhoUtils + "," + ;
         gcCaminhoForms + "," + gcCaminhoIcones + "," + gcCaminhoReports
SET PATH TO (lcPath)

SET PROCEDURE TO (gcCaminhoClasses + "dataaccess.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "businessbase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "formbase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "gridbase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormBuscaAuxiliar.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormErro.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "textboxgridlookup.PRG") ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils + "functions.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils + "messages.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils + "validators.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "SIGIMPFUBO.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSIGIMPFU.prg") ADDITIVE

TRY
    loForm = CREATEOBJECT("FormSIGIMPFU")
CATCH TO loErro
    lcOut = lcOut + "CREATEOBJECT ERRO=" + loErro.Message + CHR(13) + CHR(10)
ENDTRY

IF VARTYPE(loForm) = "O"
    *-- chama o instalador de novo: quantidade de ligacoes NAO pode dobrar
    loForm.InstalarCelulasGrade()
    loForm.CarregarLista()

    *-- AEVENTS(ArrayName, oObjeto) eh a forma que funciona neste VFP9 (medido
    *-- em MedirAeventsBind865.prg): devolve as ligacoes DAQUELE objeto, com o
    *-- nome do metodo de destino na coluna 4.
    loCelA = loForm.grd_4c_Dados.Column1.txt_4c_CelConta
    loCelB = loForm.grd_4c_Dados.Column2.txt_4c_CelConta

    lnTotal = AEVENTS(laEv, loCelA)
    lcOut = lcOut + "Col1 (papel " + loCelA.this_cPapel + ") ligacoes=" + ;
        TRANSFORM(lnTotal) + CHR(13) + CHR(10)
    FOR lnI = 1 TO lnTotal
        lcOut = lcOut + "   -> metodo=[" + TRANSFORM(laEv[lnI, 4]) + "]" + CHR(13) + CHR(10)
    ENDFOR

    lnTotal = AEVENTS(laEv, loCelB)
    lcOut = lcOut + "Col2 (papel " + loCelB.this_cPapel + ") ligacoes=" + ;
        TRANSFORM(lnTotal) + CHR(13) + CHR(10)
    FOR lnI = 1 TO lnTotal
        lcOut = lcOut + "   -> metodo=[" + TRANSFORM(laEv[lnI, 4]) + "]" + CHR(13) + CHR(10)
    ENDFOR

    *-- os handlers DISPARAM mesmo? RAISEEVENT simula o evento na origem.
    *-- Sem conexao o picker nao abre, entao basta nao estourar.
    lcOut = lcOut + "RAISEEVENT KeyPress(F4) Col1=" + ;
        TRANSFORM(RAISEEVENT(loCelA, "KeyPress", 115, 0)) + ;
        " DblClick Col2=" + TRANSFORM(RAISEEVENT(loCelB, "DblClick")) + CHR(13) + CHR(10)

    loForm.Release()
    loForm = .NULL.
ENDIF

lcOut = lcOut + "[FIM] erros: [" + FILETOSTR("C:\4c\automation\_f6bind865_erros.txt") + "]" + CHR(13) + CHR(10)
STRTOFILE(lcOut, "C:\4c\automation\_f6bind865_out.txt")
QUIT
