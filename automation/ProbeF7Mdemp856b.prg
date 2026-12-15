*-- ProbeF7Mdemp856.prg
*-- Instancia FormSigmdemp (Fase 7) carregando SO as dependencias dele, sem o
*-- ConfigurarAmbiente() completo e sem banco (o SQL Server 192.168.200.10 eh
*-- inalcancavel nesta maquina, e por isso o TestFormWrapper aborta antes de
*-- criar o form).
*-- Prova:
*--   (1) CREATEOBJECT devolve OBJETO - os metodos novos (Activate,
*--       CarregarDefaultOperacao chamado no Init) nao derrubam o Init;
*--   (2) os tres handlers de botao EXISTEM e sao PUBLIC (BINDEVENT falha em
*--       silencio com PROTECTED - regra #3);
*--   (3) os BINDEVENT dos tres botoes estao LIGADOS (AEVENTS);
*--   (4) ValidarPreAcao recusa a tela vazia com a mensagem do legado;
*--   (5) BtnProcessarClick com a tela vazia nao estoura, nao grava nada e
*--       DEVOLVE a flag de reentrancia (o defeito da flag presa em .T.);
*--   (6) BtnCarregarClick com a tela vazia tambem para na validacao.
*-- Regra #1 do CLAUDE.md vale para este script: nenhum RETURN dentro de
*-- TRY/CATCH - as funcoes acumulam o texto em loc_cOut e devolvem no fim.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gnConnHandle
gb_4c_ModoTeste        = .T.
gnConnHandle           = 0
gc_4c_ArquivoErroTeste = "C:\4c\automation\vfp_err_f7mdemp2.txt"
IF FILE(gc_4c_ArquivoErroTeste)
    DELETE FILE (gc_4c_ArquivoErroTeste)
ENDIF

#DEFINE SAIDA "C:\4c\automation\probe_f7mdemp2.txt"

LOCAL loc_oE
STRTOFILE("A: inicio" + CHR(13) + CHR(10), SAIDA)

TRY
    CD C:\4c\projeto\app\start
    DO config.prg
    STRTOFILE("B: config.prg OK" + CHR(13) + CHR(10), SAIDA, 1)

    SET PATH TO (gcCaminhoBase + "," + gcCaminhoClasses + "," + gcCaminhoUtils + "," + ;
                 gcCaminhoForms + "," + gcCaminhoIcones)
    SET PROCEDURE TO (gcCaminhoClasses + "dataaccess.prg")   ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "businessbase.prg") ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "formbase.prg")     ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "FormErro.prg")     ADDITIVE
    SET PROCEDURE TO (gcCaminhoUtils   + "functions.prg")    ADDITIVE
    SET PROCEDURE TO (gcCaminhoUtils   + "messages.prg")     ADDITIVE
    SET PROCEDURE TO (gcCaminhoUtils   + "validators.prg")   ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "SigmdempBO.prg")   ADDITIVE
    SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSigmdemp.prg") ADDITIVE
    STRTOFILE("C: deps carregadas" + CHR(13) + CHR(10), SAIDA, 1)

    STRTOFILE(ExercitarForm() + CHR(13) + CHR(10), SAIDA, 1)

CATCH TO loc_oE
    STRTOFILE("EXCEPTION: " + loc_oE.Message + " Linha:" + TRANSFORM(loc_oE.LineNo) + ;
              " Proc:" + loc_oE.Procedure + CHR(13) + CHR(10), SAIDA, 1)
ENDTRY

IF FILE(gc_4c_ArquivoErroTeste)
    STRTOFILE("DIALOGOS: " + FILETOSTR(gc_4c_ArquivoErroTeste) + CHR(13) + CHR(10), SAIDA, 1)
ENDIF
STRTOFILE("Z: fim" + CHR(13) + CHR(10), SAIDA, 1)
QUIT


FUNCTION ExercitarForm()
    LOCAL loc_oForm, loc_cOut, loc_oE2, loc_nI, loc_cNome
    LOCAL ARRAY loc_aEv[1, 5]
    loc_cOut = ""

    TRY
        loc_oForm = CREATEOBJECT("FormSigmdemp")

        loc_cOut = loc_cOut + "(1) CREATEOBJECT -> VARTYPE=" + VARTYPE(loc_oForm)
        IF VARTYPE(loc_oForm) != "O"
            loc_cOut = loc_cOut + " *** INIT FALHOU ***" + CHR(13) + CHR(10)
        ELSE
            loc_cOut = loc_cOut + " Caption=[" + loc_oForm.Caption + "]" + CHR(13) + CHR(10)

            *-- (2) existencia + ESCOPO dos handlers (2 = Protected)
            loc_cOut = loc_cOut + "(2) escopo dos handlers (Protected deve ser .F.):" + CHR(13) + CHR(10)
            FOR loc_nI = 1 TO 4
                loc_cNome = ICASE(loc_nI = 1, "BtnProcessarClick", ;
                                  loc_nI = 2, "BtnCancelarClick", ;
                                  loc_nI = 3, "BtnCarregarClick", ;
                                              "ValidarPreAcao")
                loc_cOut = loc_cOut + "    " + loc_cNome + ;
                    " existe=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_cNome, 5)) + ;
                    " protected=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_cNome, 2)) + CHR(13) + CHR(10)
            ENDFOR

            *-- (3) BINDEVENT dos tres botoes. AEVENTS aceita SO DOIS
            *-- argumentos; com o OBJETO no 2o, devolve os binds DELE (a forma
            *-- de tres argumentos estoura "Too many arguments", e a de modo
            *-- numerico 0/1 devolveu 0 aqui). O nome do evento esta na coluna
            *-- 3 e o metodo delegado na 5.
            loc_cOut = loc_cOut + "(3) BINDEVENT por objeto (AEVENTS com o objeto):" + CHR(13) + CHR(10)
            LOCAL loc_nQtd, loc_nJ
            loc_nQtd = AEVENTS(loc_aEv, loc_oForm.cmg_4c_Botoes.Buttons(2))
            loc_cOut = loc_cOut + "    Buttons(2): " + TRANSFORM(loc_nQtd) + " bind(s)"
            FOR loc_nJ = 1 TO loc_nQtd
                loc_cOut = loc_cOut + " [" + TRANSFORM(loc_aEv[loc_nJ, 3]) + ;
                    " -> " + TRANSFORM(loc_aEv[loc_nJ, 5]) + "]"
            ENDFOR
            loc_cOut = loc_cOut + CHR(13) + CHR(10)

            loc_nQtd = AEVENTS(loc_aEv, loc_oForm.cmd_4c_BtnCarregar)
            loc_cOut = loc_cOut + "    cmd_4c_BtnCarregar: " + TRANSFORM(loc_nQtd) + " bind(s)"
            FOR loc_nJ = 1 TO loc_nQtd
                loc_cOut = loc_cOut + " [" + TRANSFORM(loc_aEv[loc_nJ, 3]) + ;
                    " -> " + TRANSFORM(loc_aEv[loc_nJ, 5]) + "]"
            ENDFOR
            loc_cOut = loc_cOut + CHR(13) + CHR(10)

            *-- (3c) PROVA FUNCIONAL do bind: acionar o Click do BOTAO tem de
            *-- fazer o handler do FORM rodar. Com a tela vazia, o handler
            *-- para na validacao e grava a mensagem do legado no arquivo de
            *-- dialogos - se o bind nao existisse, nada seria gravado.
            IF FILE(gc_4c_ArquivoErroTeste)
                DELETE FILE (gc_4c_ArquivoErroTeste)
            ENDIF
            loc_oForm.cmg_4c_Botoes.Buttons(2).Click()
            loc_cOut = loc_cOut + "    Buttons(2).Click -> handler rodou? " + ;
                IIF(FILE(gc_4c_ArquivoErroTeste), "SIM", "NAO") + CHR(13) + CHR(10)

            IF FILE(gc_4c_ArquivoErroTeste)
                DELETE FILE (gc_4c_ArquivoErroTeste)
            ENDIF
            loc_oForm.cmd_4c_BtnCarregar.Click()
            loc_cOut = loc_cOut + "    cmd_4c_BtnCarregar.Click -> handler rodou? " + ;
                IIF(FILE(gc_4c_ArquivoErroTeste), "SIM", "NAO") + CHR(13) + CHR(10)

            *-- estado inicial dos campos
            loc_cOut = loc_cOut + "(3b) Dopes=[" + TRANSFORM(loc_oForm.txt_4c_Dopes.Value) + ;
                "] Emps=[" + TRANSFORM(loc_oForm.txt_4c_Emps.Value) + ;
                "] Numes=" + TRANSFORM(loc_oForm.txt_4c_Numes.Value) + ;
                " (sem banco, Dopes vazia eh o esperado)" + CHR(13) + CHR(10)

            *-- (4) ValidarPreAcao com a tela vazia
            loc_cOut = loc_cOut + "(4) ValidarPreAcao tela vazia = " + ;
                TRANSFORM(loc_oForm.ValidarPreAcao()) + " (esperado .F.)" + CHR(13) + CHR(10)

            *-- (5) BtnProcessarClick nao estoura e devolve a flag
            loc_oForm.BtnProcessarClick()
            loc_cOut = loc_cOut + "(5) BtnProcessarClick rodou; this_lProcessando = " + ;
                TRANSFORM(loc_oForm.this_lProcessando) + " (esperado .F.)" + CHR(13) + CHR(10)

            *-- (6) BtnCarregarClick nao estoura
            loc_oForm.BtnCarregarClick()
            loc_cOut = loc_cOut + "(6) BtnCarregarClick rodou sem estourar" + CHR(13) + CHR(10)

            *-- (7) com os 3 campos preenchidos, para na falta de conexao e
            *--     NAO na validacao (prova que a validacao deixa passar)
            loc_oForm.txt_4c_Emps.Value  = "001"
            loc_oForm.txt_4c_Dopes.Value = "MALOTE"
            loc_oForm.txt_4c_Numes.Value = 3
            loc_cOut = loc_cOut + "(7) ValidarPreAcao preenchida = " + ;
                TRANSFORM(loc_oForm.ValidarPreAcao()) + " (esperado .T.)" + CHR(13) + CHR(10)
            loc_oForm.BtnCarregarClick()
            loc_cOut = loc_cOut + "    BtnCarregarClick preenchido rodou; EmpAnt=[" + ;
                TRANSFORM(loc_oForm.txt_4c_EmpAnt.Value) + "]" + CHR(13) + CHR(10)

            *-- (7b) Activate com DODEFAULT: o foco inicial so pode rodar UMA
            *-- vez, e DODEFAULT em evento sem codigo de pai nao pode estourar
            loc_oForm.Activate()
            loc_cOut = loc_cOut + "(7b) 1a Activate -> this_lFocoInicial = " + ;
                TRANSFORM(loc_oForm.this_lFocoInicial) + " (esperado .T.)" + CHR(13) + CHR(10)
            loc_oForm.Activate()
            loc_cOut = loc_cOut + "    2a Activate rodou sem estourar (trava de uma vez)" + CHR(13) + CHR(10)

            *-- (7c) Processar DUAS vezes seguidas: a flag de reentrancia tem
            *-- de permitir a segunda (nao pode ter ficado presa na primeira)
            loc_oForm.BtnProcessarClick()
            loc_oForm.BtnProcessarClick()
            loc_cOut = loc_cOut + "(7c) Processar 2x; this_lProcessando = " + ;
                TRANSFORM(loc_oForm.this_lProcessando) + " (esperado .F.)" + CHR(13) + CHR(10)

            *-- (8) Buttons(1).Click (Cancelar) tem de LIBERAR o form - prova
            *-- o bind de Buttons(1) e o "ThisForm.Release" do legado de uma vez
            loc_oForm.cmg_4c_Botoes.Buttons(1).Click()
            loc_cOut = loc_cOut + "(8) Buttons(1).Click (Cancelar) -> VARTYPE do form depois = " + ;
                VARTYPE(loc_oForm) + " (X/U/L = liberado)" + CHR(13) + CHR(10)
        ENDIF
    CATCH TO loc_oE2
        loc_cOut = loc_cOut + " *** EXCEPTION: " + loc_oE2.Message + ;
            " Linha:" + TRANSFORM(loc_oE2.LineNo) + " Proc:" + loc_oE2.Procedure + ;
            CHR(13) + CHR(10)
    ENDTRY

    RETURN loc_cOut
ENDFUNC
