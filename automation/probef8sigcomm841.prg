*==============================================================================
* probef8sigcomm841.prg - Exercita em RUNTIME a Fase 8 do FormSigCOMM
* (task841): os funis de consolidacao FormParaBO / BOParaForm / LimparCampos /
* AlternarVisibilidadeCampos e os caminhos de evento que passaram a usa-los
* (ValidarComando, GetCommandKeyPress no ESC e LstCommandClick).
*
* Os tres primeiros sao PROTECTED (FormBase os declara assim e VFP9 nao
* permite alargar escopo herdado), logo NAO podem ser chamados daqui - sao
* exercitados pelos caminhos PUBLICOS que os consomem, que eh exatamente como
* o usuario os alcanca. O que se mede diretamente eh o ESCOPO (PEMSTATUS
* atributo 2 = Protected) e o EFEITO (valor do campo, property do BO,
* historico da lista e Visible dos tres controles).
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
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe_f8_841_dialogs.txt"
gnConnHandle           = 0

LOCAL loc_cLog, loc_cOut
loc_cLog = "C:\4c\automation\probe_f8_841.txt"
loc_cOut = "=== PROBE Fase 8 - FormSigCOMM (task841) ===" + CHR(13) + CHR(10)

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

LOCAL loc_oForm, loc_oErro, loc_nI, loc_cNome, loc_cEsp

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

    *-- [3] Existencia e ESCOPO dos metodos da fase. PEMSTATUS atributo 2 =
    *--     Protected. Os tres hooks herdados de FormBase TEM de ser
    *--     PROTECTED (.T.); os funis alcancados de fora TEM de ser PUBLIC
    *--     (.F.) - AlternarVisibilidadeCampos eh chamado pelo Resultado, que
    *--     o ON KEY LABEL F11 dispara de fora da classe.
    FOR loc_nI = 1 TO 6
        loc_cNome = ICASE(loc_nI = 1, "FormParaBO", ;
                          loc_nI = 2, "BOParaForm", ;
                          loc_nI = 3, "LimparCampos", ;
                          loc_nI = 4, "AlternarVisibilidadeCampos", ;
                          loc_nI = 5, "CarregarLista", ;
                          "ValidarComando")
        loc_cEsp  = ICASE(loc_nI <= 3, "PROTECTED", "PUBLIC")

        loc_cOut = loc_cOut + "[3] " + PADR(loc_cNome, 28) + ;
            " existe=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_cNome, 5)) + ;
            " protected=" + TRANSFORM(PEMSTATUS(loc_oForm, loc_cNome, 2)) + ;
            " esperado=" + loc_cEsp + CHR(13) + CHR(10)
    ENDFOR
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [4] Campo VAZIO: FormParaBO devolve .F., ValidarComando aborta pelo
    *--     guard do legado e NADA entra no historico.
    loc_oForm.obj_4c_GetCommand.Value = ""
    loc_oForm.ValidarComando()
    loc_cOut = loc_cOut + "[4] vazio -> campo=[" + ;
        ALLTRIM(loc_oForm.obj_4c_GetCommand.Value) + "]" + ;
        " bo.this_cComando=[" + ALLTRIM(loc_oForm.this_oBusinessObject.this_cComando) + "]" + ;
        " historico=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.ListCount) + ;
        " (esperado: campo vazio, historico 0)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [5] Comando VALIDO: FormParaBO leva o texto ao BO, o comando eh
    *--     macro-executado, RegistrarComandoExecutado guarda o historico,
    *--     CarregarLista acrescenta a linha e o LimparCampos final zera o
    *--     campo E a property.
    PUBLIC gn_4c_ProbeF8
    gn_4c_ProbeF8 = 0
    loc_oForm.obj_4c_GetCommand.Value = "gn_4c_ProbeF8 = 42"
    loc_oForm.ValidarComando()
    loc_cOut = loc_cOut + "[5] valido -> gn_4c_ProbeF8=" + TRANSFORM(gn_4c_ProbeF8) + ;
        " campo=[" + ALLTRIM(loc_oForm.obj_4c_GetCommand.Value) + "]" + ;
        " bo.this_cComando=[" + ALLTRIM(loc_oForm.this_oBusinessObject.this_cComando) + "]" + ;
        " bo.this_cUltimoComando=[" + ALLTRIM(loc_oForm.this_oBusinessObject.this_cUltimoComando) + "]" + ;
        " historico=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.ListCount) + ;
        " vis=" + TRANSFORM(loc_oForm.obj_4c_GetCommand.Visible) + ;
        TRANSFORM(loc_oForm.lbl_4c_LblCommand.Visible) + ;
        TRANSFORM(loc_oForm.obj_4c_LstCommand.Visible) + ;
        " (esperado: 42, campo vazio, ultimo=o comando, historico 1, vis TTT)" + ;
        CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [6] Comando BLOQUEADO (CLOSE com mais de 5 chars): aviso, NAO executa
    *--     e NAO entra no historico.
    loc_oForm.obj_4c_GetCommand.Value = "CLOSE DATABASES ALL"
    loc_oForm.ValidarComando()
    loc_cOut = loc_cOut + "[6] bloqueado -> tipo=[" + ;
        ALLTRIM(loc_oForm.this_oBusinessObject.this_cTipoComando) + "]" + ;
        " campo=[" + ALLTRIM(loc_oForm.obj_4c_GetCommand.Value) + "]" + ;
        " historico=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.ListCount) + ;
        " vis=" + TRANSFORM(loc_oForm.obj_4c_GetCommand.Visible) + ;
        TRANSFORM(loc_oForm.lbl_4c_LblCommand.Visible) + ;
        TRANSFORM(loc_oForm.obj_4c_LstCommand.Visible) + ;
        " (esperado: BLOQUEADO, campo vazio, historico 1, vis TTT)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [7] LIMPARTELA (CLS): Cls no lugar de macro-executar, mas ENTRA no
    *--     historico (o legado alimenta a lista nesse mesmo ramo).
    loc_oForm.obj_4c_GetCommand.Value = "CLS"
    loc_oForm.ValidarComando()
    loc_cOut = loc_cOut + "[7] limpartela -> tipo=[" + ;
        ALLTRIM(loc_oForm.this_oBusinessObject.this_cTipoComando) + "]" + ;
        " historico=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.ListCount) + ;
        " vis=" + TRANSFORM(loc_oForm.obj_4c_GetCommand.Visible) + ;
        TRANSFORM(loc_oForm.lbl_4c_LblCommand.Visible) + ;
        TRANSFORM(loc_oForm.obj_4c_LstCommand.Visible) + ;
        " (esperado: LIMPARTELA, historico 2, vis TTT)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [8] Comando que FALHA: o CATCH interno chama TratarErroComando e os
    *--     tres controles TEM de voltar visiveis - era o defeito que esta
    *--     fase fechou (a lista ficava invisivel para sempre).
    loc_oForm.obj_4c_GetCommand.Value = "USE NaoExisteTabelaAlguma_4c"
    loc_oForm.ValidarComando()
    loc_cOut = loc_cOut + "[8] comando que falha -> campo=[" + ;
        ALLTRIM(loc_oForm.obj_4c_GetCommand.Value) + "]" + ;
        " historico=" + TRANSFORM(loc_oForm.obj_4c_LstCommand.ListCount) + ;
        " vis=" + TRANSFORM(loc_oForm.obj_4c_GetCommand.Visible) + ;
        TRANSFORM(loc_oForm.lbl_4c_LblCommand.Visible) + ;
        TRANSFORM(loc_oForm.obj_4c_LstCommand.Visible) + ;
        " (esperado: campo vazio, historico 3, vis TTT)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [9] LstCommandClick: o item escolhido no historico passa pela property
    *--     do BO e volta ao campo pelo BOParaForm - os DOIS tem de bater.
    loc_oForm.obj_4c_LstCommand.ListIndex = 1
    loc_oForm.LstCommandClick()
    loc_cOut = loc_cOut + "[9] LstCommandClick -> lista=[" + ;
        ALLTRIM(TRANSFORM(loc_oForm.obj_4c_LstCommand.Value)) + "]" + ;
        " bo.this_cComando=[" + ALLTRIM(loc_oForm.this_oBusinessObject.this_cComando) + "]" + ;
        " campo=[" + ALLTRIM(loc_oForm.obj_4c_GetCommand.Value) + "]" + ;
        " (esperado: os tres iguais)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [10] ESC (KeyPress 27) -> LimparCampos: campo E property zerados.
    *--      Limpar so o controle deixaria this_cComando com o texto antigo.
    loc_oForm.GetCommandKeyPress(27, 0)
    loc_cOut = loc_cOut + "[10] ESC -> campo=[" + ;
        ALLTRIM(loc_oForm.obj_4c_GetCommand.Value) + "]" + ;
        " bo.this_cComando=[" + ALLTRIM(loc_oForm.this_oBusinessObject.this_cComando) + "]" + ;
        " tipo_campo=" + VARTYPE(loc_oForm.obj_4c_GetCommand.Value) + ;
        " (esperado: os dois vazios, tipo C)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [11] AlternarVisibilidadeCampos: funil PUBLIC, nos dois sentidos, e
    *--      com argumento OMITIDO (que por PCOUNT() tem de valer "mostrar",
    *--      nunca o .F. que um parametro ausente entrega).
    loc_oForm.AlternarVisibilidadeCampos(.F.)
    loc_cOut = loc_cOut + "[11a] (.F.) vis=" + ;
        TRANSFORM(loc_oForm.obj_4c_GetCommand.Visible) + ;
        TRANSFORM(loc_oForm.lbl_4c_LblCommand.Visible) + ;
        TRANSFORM(loc_oForm.obj_4c_LstCommand.Visible) + " (esperado FFF)" + CHR(13) + CHR(10)
    loc_oForm.AlternarVisibilidadeCampos()
    loc_cOut = loc_cOut + "[11b] (omitido) vis=" + ;
        TRANSFORM(loc_oForm.obj_4c_GetCommand.Visible) + ;
        TRANSFORM(loc_oForm.lbl_4c_LblCommand.Visible) + ;
        TRANSFORM(loc_oForm.obj_4c_LstCommand.Visible) + " (esperado TTT)" + CHR(13) + CHR(10)
    STRTOFILE(loc_cOut, loc_cLog)

    *-- [12] ENCERRA (EXIT): ultimo teste, porque da Release no form. O
    *--      ValidarComando NAO pode tocar nos controles depois do Release.
    loc_oForm.obj_4c_GetCommand.Value = "EXIT"
    loc_oForm.ValidarComando()
    loc_cOut = loc_cOut + "[12] EXIT -> form=" + VARTYPE(loc_oForm) + ;
        " ON KEY F11=[" + ON("KEY", "F11") + "]" + ;
        " global=" + TYPE("go_4c_JanelaComando") + ;
        " (esperado: ON KEY e global limpos)" + CHR(13) + CHR(10)
    loc_oForm = .NULL.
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
