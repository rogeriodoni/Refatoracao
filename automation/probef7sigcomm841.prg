*==============================================================================
* probef7sigcomm841.prg - Exercita em RUNTIME a Fase 7 do FormSigCOMM
* (task841): Resultado, ArmarAtalhoF11, DesarmarAtalhoF11, TratarErroComando
* e Resize - os eventos do FORM que o legado SIGCOMM tem (resultado/Load/
* Unload/erro/Resize) e que esta fase portou.
*
* Setup conforme a receita medida nesta maquina: NAO chamar
* ConfigurarAmbiente() - DO config.prg + SET PATH + SET PROCEDURE a mao.
* gb_4c_ModoTeste + gc_4c_ArquivoErroTeste SEMPRE em par, senao MsgAviso/
* MsgErro caem num MESSAGEBOX real e o processo trava sem produzir resultado.
*
* Script auxiliar de pipeline: SET SAFETY OFF + SET RESOURCE OFF (regra #6).
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gnConnHandle
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe_f7_841_dialogs.txt"
gnConnHandle           = 0

LOCAL loc_cLog, loc_cOut
loc_cLog = "C:\4c\automation\probe_f7_841.txt"
loc_cOut = "=== PROBE Fase 7 - FormSigCOMM (task841) ===" + CHR(13) + CHR(10)

IF FILE(gc_4c_ArquivoErroTeste)
    DELETE FILE (gc_4c_ArquivoErroTeste)
ENDIF

CD C:\4c\projeto\app\start
DO config.prg

SET PATH TO (gcCaminhoBase + "," + gcCaminhoClasses + "," + gcCaminhoUtils + ;
             "," + gcCaminhoForms + "," + gcCaminhoIcones)

SET PROCEDURE TO (gcCaminhoClasses + "dataaccess.prg")   ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "businessbase.prg") ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "formbase.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "gridbase.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "FormErro.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "functions.prg")    ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "messages.prg")     ADDITIVE
SET PROCEDURE TO (gcCaminhoUtils   + "validators.prg")   ADDITIVE
SET PROCEDURE TO (gcCaminhoClasses + "SigCOMMBO.prg")    ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSigCOMM.prg") ADDITIVE

loc_cOut = loc_cOut + "[1] Setup concluido" + CHR(13) + CHR(10)
STRTOFILE(loc_cOut, loc_cLog)

LOCAL loc_oForm, loc_oErro, loc_nI, loc_cNome

TRY
    loc_oForm = CREATEOBJECT("FormSigCOMM")
CATCH TO loc_oErro
    loc_oForm = .NULL.
    loc_cOut = loc_cOut + "[2] FALHA no CREATEOBJECT: " + loc_oErro.Message + ;
        " | Linha " + TRANSFORM(loc_oErro.LineNo) + ;
        " | Proc " + loc_oErro.Procedure + CHR(13) + CHR(10)
ENDTRY
STRTOFILE(loc_cOut, loc_cLog)

IF VARTYPE(loc_oForm) = "O"
    loc_cOut = loc_cOut + "[2] Form instanciado OK" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [3] Os metodos da fase existem e sao PUBLIC (atributo 2 = PROTECTED):
    *--     Resultado eh chamado pelo ON KEY LABEL, de FORA da classe.
    FOR loc_nI = 1 TO 5
        loc_cNome = ICASE(loc_nI = 1, "Resultado", ;
                          loc_nI = 2, "ArmarAtalhoF11", ;
                          loc_nI = 3, "DesarmarAtalhoF11", ;
                          loc_nI = 4, "TratarErroComando", ;
                          "Resize")

        loc_cOut = loc_cOut + "[3] " + PADR(loc_cNome, 20) + ;
            " existe=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_cNome, 5)) + ;
            " protected=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_cNome, 2)) + ;
            CHR(13) + CHR(10)
    ENDFOR
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [4] O InicializarForm armou o trap global F11 apontando para o form
    loc_cOut = loc_cOut + "[4] this_lAtalhoArmado=" + ;
        TRANSFORM(loc_oForm.this_lAtalhoArmado) + ;
        " ON KEY F11=[" + ON("KEY", "F11") + "]" + ;
        " global=" + TYPE("go_4c_JanelaComando") + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [5] ArmarAtalhoF11 de novo eh no-op (nao empilha um 2o PUSH KEY)
    loc_oForm.ArmarAtalhoF11()
    loc_cOut = loc_cOut + "[5] apos 2o ArmarAtalhoF11: armado=" + ;
        TRANSFORM(loc_oForm.this_lAtalhoArmado) + ;
        " ON KEY F11=[" + ON("KEY", "F11") + "]" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [6] Resultado: oculta os tres controles, espera (TIMEOUT 1 em modo
    *--     teste) e os devolve. No fim os tres tem de estar VISIVEIS.
    loc_oForm.Resultado()
    loc_cOut = loc_cOut + "[6] apos Resultado: GetCommand=" + ;
        TRANSFORM(loc_oForm.obj_4c_GetCommand.Visible) + ;
        " LblCommand=" + TRANSFORM(loc_oForm.lbl_4c_LblCommand.Visible) + ;
        " LstCommand=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.Visible) + ;
        CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [7] Geometria de projeto: nada passa da borda do form
    loc_cOut = loc_cOut + "[7] projeto " + TRANSFORM(loc_oForm.Width) + "x" + ;
        TRANSFORM(loc_oForm.Height) + ;
        " | lista dir=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.Left + loc_oForm.obj_4c_LstCommand.Width) + ;
        " base=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.Top + loc_oForm.obj_4c_LstCommand.Height) + ;
        " | sair dir=" + TRANSFORM(loc_oForm.cmd_4c_BtnSair.Left + loc_oForm.cmd_4c_BtnSair.Width) + ;
        " base=" + TRANSFORM(loc_oForm.cmd_4c_BtnSair.Top + loc_oForm.cmd_4c_BtnSair.Height) + ;
        CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [8] Resize para MAIOR: o bloco vai para a metade direita e continua
    *--     inteiro dentro da janela
    loc_oForm.Width  = 1000
    loc_oForm.Height = 700
    loc_oForm.Resize()
    loc_cOut = loc_cOut + "[8] 1000x700 | GetCommand L=" + ;
        TRANSFORM(loc_oForm.obj_4c_GetCommand.Left) + " W=" + ;
        TRANSFORM(loc_oForm.obj_4c_GetCommand.Width) + ;
        " | lista L=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.Left) + ;
        " W=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.Width) + ;
        " H=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.Height) + ;
        " dir=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.Left + loc_oForm.obj_4c_LstCommand.Width) + ;
        " base=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.Top + loc_oForm.obj_4c_LstCommand.Height) + ;
        " | lbl L=" + TRANSFORM(loc_oForm.lbl_4c_LblCommand.Left) + ;
        " | sair L=" + TRANSFORM(loc_oForm.cmd_4c_BtnSair.Left) + ;
        " dir=" + TRANSFORM(loc_oForm.cmd_4c_BtnSair.Left + loc_oForm.cmd_4c_BtnSair.Width) + ;
        " base=" + TRANSFORM(loc_oForm.cmd_4c_BtnSair.Top + loc_oForm.cmd_4c_BtnSair.Height) + ;
        " | cab W=" + TRANSFORM(loc_oForm.cnt_4c_Sombra.Width) + ;
        CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [9] Resize no MINIMO (MinWidth 400 / MinHeight 200): os pisos impedem
    *--     Width/Height negativos, que o VFP recusaria
    loc_oForm.Width  = 400
    loc_oForm.Height = 200
    loc_oForm.Resize()
    loc_cOut = loc_cOut + "[9] 400x200 | GetCommand L=" + ;
        TRANSFORM(loc_oForm.obj_4c_GetCommand.Left) + " W=" + ;
        TRANSFORM(loc_oForm.obj_4c_GetCommand.Width) + ;
        " | lista W=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.Width) + ;
        " H=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.Height) + ;
        " | sair L=" + TRANSFORM(loc_oForm.cmd_4c_BtnSair.Left) + ;
        " | cab W=" + TRANSFORM(loc_oForm.cnt_4c_Sombra.Width) + ;
        CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [10] TratarErroComando (PROCEDURE erro do legado): com argumentos e
    *--      sem argumento nenhum - o legado admite as duas chamadas
    loc_oForm.TratarErroComando(1098, "Numeric overflow em campo")
    loc_oForm.TratarErroComando()
    loc_cOut = loc_cOut + "[10] TratarErroComando chamado com e sem argumento" + ;
        CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [11] ValidarComando num comando que FALHA: o CATCH tem de passar pelo
    *--      TratarErroComando e a tela tem de voltar ao normal
    loc_oForm.obj_4c_GetCommand.Value = "USE NaoExisteTabelaAlguma_4c"
    loc_oForm.ValidarComando()
    loc_cOut = loc_cOut + "[11] apos comando invalido: campo=[" + ;
        ALLTRIM(loc_oForm.obj_4c_GetCommand.Value) + "]" + ;
        " GetCommand.Visible=" + TRANSFORM(loc_oForm.obj_4c_GetCommand.Visible) + ;
        " LblCommand.Visible=" + TRANSFORM(loc_oForm.lbl_4c_LblCommand.Visible) + ;
        " LstCommand.Visible=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.Visible) + ;
        " historico=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.ListCount) + ;
        CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [12] Saida: Destroy -> DesarmarAtalhoF11. Nenhum F11 pode sobreviver
    loc_oForm.Release()
    loc_oForm = .NULL.
    loc_cOut = loc_cOut + "[12] apos Release: ON KEY F11=[" + ON("KEY", "F11") + "]" + ;
        " global=" + TYPE("go_4c_JanelaComando") + CHR(13) + CHR(10)
ELSE
    loc_cOut = loc_cOut + "[2] Form NAO instanciado" + CHR(13) + CHR(10)
ENDIF

IF FILE(gc_4c_ArquivoErroTeste)
    loc_cOut = loc_cOut + "--- DIALOGS CAPTURADOS ---" + CHR(13) + CHR(10) + ;
        FILETOSTR(gc_4c_ArquivoErroTeste) + CHR(13) + CHR(10)
ELSE
    loc_cOut = loc_cOut + "--- NENHUM DIALOGO CAPTURADO ---" + CHR(13) + CHR(10)
ENDIF

loc_cOut = loc_cOut + "=== FIM ===" + CHR(13) + CHR(10)
STRTOFILE(loc_cOut, loc_cLog)

QUIT
