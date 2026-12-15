*-- Probe de instanciacao - Formsigrelpf (Fase 8 / task870)
*-- Headless: nao chama ConfigurarAmbiente() (bloqueia nesta maquina).
*--
*-- FormParaBO/BOParaForm/LimparCampos sao PROTECTED (FormBase os declara assim
*-- e VFP9 nao deixa a subclasse alargar - regra #51), entao sao exercitados
*-- por uma SUBCLASSE de teste: subclasse PODE chamar membro protegido do pai.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gb_4c_ModoTeste, gc_4c_ArquivoErroTeste, gnConnHandle
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\_probe870inst_dialogs.txt"
gnConnHandle           = 0

PUBLIC gcOut
gcOut = "C:\4c\automation\_probe870inst.txt"
ON ERROR STRTOFILE("ERRO VFP SOLTO: " + MESSAGE() + " | LINHA " + ;
    TRANSFORM(LINENO()) + " | " + PROGRAM() + CHR(13) + CHR(10), gcOut, 1)

STRTOFILE("SMOKE_OK" + CHR(13) + CHR(10), gcOut)
STRTOFILE("", gc_4c_ArquivoErroTeste)

LOCAL loc_oErro, loc_oForm, loc_cMsg

TRY
    DO LOCFILE("C:\4c\projeto\app\start\config.prg")
    STRTOFILE("CONFIG_OK" + CHR(13) + CHR(10), gcOut, 1)
CATCH TO loc_oErro
    STRTOFILE("CONFIG_FALHOU: " + loc_oErro.Message + CHR(13) + CHR(10), gcOut, 1)
ENDTRY

TRY
    SET PATH TO (gcCaminhoBase + "," + gcCaminhoClasses + "," + gcCaminhoUtils + ;
                 "," + gcCaminhoForms + "," + gcCaminhoIcones)
    SET PROCEDURE TO (gcCaminhoClasses + "dataaccess.prg")    ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "businessbase.prg")  ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "formbase.prg")      ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "gridbase.prg")      ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "FormErro.prg")      ADDITIVE
    SET PROCEDURE TO (gcCaminhoUtils   + "functions.prg")     ADDITIVE
    SET PROCEDURE TO (gcCaminhoUtils   + "messages.prg")      ADDITIVE
    SET PROCEDURE TO (gcCaminhoUtils   + "validators.prg")    ADDITIVE
    SET PROCEDURE TO (gcCaminhoClasses + "sigrelpfBO.prg")    ADDITIVE
    SET PROCEDURE TO (gcCaminhoForms + "operacionais\Formsigrelpf.prg") ADDITIVE
    STRTOFILE("SETPROC_OK" + CHR(13) + CHR(10), gcOut, 1)
CATCH TO loc_oErro
    STRTOFILE("SETPROC_FALHOU: " + loc_oErro.Message + CHR(13) + CHR(10), gcOut, 1)
ENDTRY

*-- 1) INSTANCIACAO DA CLASSE REAL (prova que o Init nao regrediu)
TRY
    loc_oForm = CREATEOBJECT("Formsigrelpf")
    STRTOFILE("CREATEOBJECT(real) -> VARTYPE=" + VARTYPE(loc_oForm) + CHR(13) + CHR(10), gcOut, 1)
CATCH TO loc_oErro
    STRTOFILE("CREATEOBJECT_FALHOU: " + loc_oErro.Message + " | LINHA " + ;
        TRANSFORM(loc_oErro.LineNo) + " | " + loc_oErro.Procedure + CHR(13) + CHR(10), gcOut, 1)
ENDTRY

IF VARTYPE(loc_oForm) = "O"
    *-- Escopo REAL dos tres hooks (2 = Protected). Confirma a regra #51.
    STRTOFILE("ESCOPO: FormParaBO prot=" + TRANSFORM(PEMSTATUS(loc_oForm, "FormParaBO", 2)) + ;
              " BOParaForm prot=" + TRANSFORM(PEMSTATUS(loc_oForm, "BOParaForm", 2)) + ;
              " LimparCampos prot=" + TRANSFORM(PEMSTATUS(loc_oForm, "LimparCampos", 2)) + ;
              " HabilitarCampos prot=" + TRANSFORM(PEMSTATUS(loc_oForm, "HabilitarCampos", 2)) + ;
              CHR(13) + CHR(10), gcOut, 1)

    TRY
        loc_oForm.Release()
    CATCH TO loc_oErro
        STRTOFILE("RELEASE_FALHOU: " + loc_oErro.Message + CHR(13) + CHR(10), gcOut, 1)
    ENDTRY
    loc_oForm = .NULL.
ENDIF

*-- 2) SUBCLASSE DE TESTE - exercita os hooks protegidos
LOCAL loc_oProbe
loc_oProbe = .NULL.
TRY
    loc_oProbe = CREATEOBJECT("ProbeSigRelPf")
    STRTOFILE("CREATEOBJECT(probe) -> VARTYPE=" + VARTYPE(loc_oProbe) + CHR(13) + CHR(10), gcOut, 1)
CATCH TO loc_oErro
    STRTOFILE("PROBE_CREATE_FALHOU: " + loc_oErro.Message + " | LINHA " + ;
        TRANSFORM(loc_oErro.LineNo) + " | " + loc_oErro.Procedure + CHR(13) + CHR(10), gcOut, 1)
ENDTRY

IF VARTYPE(loc_oProbe) = "O"
    loc_oProbe.RodarTestes()

    TRY
        loc_oProbe.Release()
    CATCH TO loc_oErro
        STRTOFILE("PROBE_RELEASE_FALHOU: " + loc_oErro.Message + CHR(13) + CHR(10), gcOut, 1)
    ENDTRY
    loc_oProbe = .NULL.
ENDIF

STRTOFILE("FIM" + CHR(13) + CHR(10), gcOut, 1)
QUIT


DEFINE CLASS ProbeSigRelPf AS Formsigrelpf

    PROCEDURE RodarTestes()
        LOCAL loc_oErro, loc_cMsg

        *-- (a) ESTADO INICIAL - prova que LimparCampos rodou dentro do Init
        TRY
            loc_cMsg = "DataI=[" + DTOC(THIS.txt_4c_Datai.Value) + "]" + ;
                       " DataF=[" + DTOC(THIS.txt_4c_Dataf.Value) + "]" + ;
                       " Ordem=" + TRANSFORM(THIS.obj_4c_Opt_Ordem.Value) + ;
                       " CMoeda=[" + THIS.txt_4c_Cmoeda.Value + "]" + ;
                       " BO.DataI=[" + DTOC(THIS.this_oBusinessObject.this_dDataInicial) + "]" + ;
                       " BO.Ordem=" + TRANSFORM(THIS.this_oBusinessObject.this_nOrdem)
            STRTOFILE("ESTADO_INICIAL: " + loc_cMsg + CHR(13) + CHR(10), gcOut, 1)
        CATCH TO loc_oErro
            STRTOFILE("ESTADO_FALHOU: " + loc_oErro.Message + CHR(13) + CHR(10), gcOut, 1)
        ENDTRY

        *-- (b) FORMPARABO - digita na tela e confere no BO
        TRY
            THIS.txt_4c_Cmoeda.Value     = "US"
            THIS.txt_4c_CdEmpresa.Value  = "001"
            THIS.txt_4c__grupo.Value     = "A1"
            THIS.obj_4c_Opt_Ordem.Value  = 3

            loc_cMsg = "retorno=" + TRANSFORM(THIS.FormParaBO())
            WITH THIS.this_oBusinessObject
                loc_cMsg = loc_cMsg + " CMoeda=[" + .this_cCMoeda + "] len=" + ;
                           TRANSFORM(LEN(.this_cCMoeda)) + ;
                           " DMoeda_len=" + TRANSFORM(LEN(.this_cDMoeda)) + ;
                           " CdEmp=[" + .this_cCdEmpresa + "]" + ;
                           " CdGrupo=[" + .this_cCdGrupo + "]" + ;
                           " Ordem=" + TRANSFORM(.this_nOrdem)
            ENDWITH
            STRTOFILE("FORMPARABO: " + loc_cMsg + CHR(13) + CHR(10), gcOut, 1)
        CATCH TO loc_oErro
            STRTOFILE("FORMPARABO_FALHOU: " + loc_oErro.Message + " | LINHA " + ;
                TRANSFORM(loc_oErro.LineNo) + CHR(13) + CHR(10), gcOut, 1)
        ENDTRY

        *-- (c) BOPARAFORM - muda o BO e confere a tela (ALLTRIM e IIF do Ordem)
        TRY
            THIS.this_oBusinessObject.this_cCMoeda  = "BRL"
            THIS.this_oBusinessObject.this_cCdGrupo = "Z9 "
            THIS.this_oBusinessObject.this_nOrdem   = 0

            loc_cMsg = "retorno=" + TRANSFORM(THIS.BOParaForm()) + ;
                       " CMoeda=[" + THIS.txt_4c_Cmoeda.Value + "]" + ;
                       " Grupo=[" + THIS.txt_4c__grupo.Value + "] len=" + ;
                       TRANSFORM(LEN(THIS.txt_4c__grupo.Value)) + ;
                       " Ordem=" + TRANSFORM(THIS.obj_4c_Opt_Ordem.Value) + ;
                       " DsGrupoEnabled=" + TRANSFORM(THIS.txt_4c__grupo_desc.Enabled)
            STRTOFILE("BOPARAFORM: " + loc_cMsg + CHR(13) + CHR(10), gcOut, 1)
        CATCH TO loc_oErro
            STRTOFILE("BOPARAFORM_FALHOU: " + loc_oErro.Message + " | LINHA " + ;
                TRANSFORM(loc_oErro.LineNo) + CHR(13) + CHR(10), gcOut, 1)
        ENDTRY

        *-- (d) HABILITARCAMPOS - trava, destrava e reaplica o When
        TRY
            THIS.HabilitarCampos(.F.)
            loc_cMsg = "apos(.F.) Datai=" + TRANSFORM(THIS.txt_4c_Datai.Enabled) + ;
                       " DsEmpresa=" + TRANSFORM(THIS.txt_4c_DsEmpresa.Enabled) + ;
                       " Processa=" + TRANSFORM(THIS.cmd_4c_Processa.Enabled) + ;
                       " Cancela=" + TRANSFORM(THIS.cmd_4c_Cancela.Enabled)

            THIS.HabilitarCampos(.T.)
            loc_cMsg = loc_cMsg + " | apos(.T.) Datai=" + TRANSFORM(THIS.txt_4c_Datai.Enabled) + ;
                       " Processa=" + TRANSFORM(THIS.cmd_4c_Processa.Enabled) + ;
                       " DsGrupoEnabled=" + TRANSFORM(THIS.txt_4c__grupo_desc.Enabled) + ;
                       " (Grupo=[" + ALLTRIM(THIS.txt_4c__grupo.Value) + "])"
            STRTOFILE("HABILITARCAMPOS: " + loc_cMsg + CHR(13) + CHR(10), gcOut, 1)
        CATCH TO loc_oErro
            STRTOFILE("HABILITARCAMPOS_FALHOU: " + loc_oErro.Message + " | LINHA " + ;
                TRANSFORM(loc_oErro.LineNo) + CHR(13) + CHR(10), gcOut, 1)
        ENDTRY

        *-- (e) LIMPARCAMPOS - volta ao estado do Init legado
        TRY
            THIS.LimparCampos()
            loc_cMsg = "DataI=[" + DTOC(THIS.txt_4c_Datai.Value) + "]" + ;
                       " CMoeda=[" + THIS.txt_4c_Cmoeda.Value + "]" + ;
                       " CdEmp=[" + THIS.txt_4c_CdEmpresa.Value + "]" + ;
                       " Grupo=[" + THIS.txt_4c__grupo.Value + "]" + ;
                       " Ordem=" + TRANSFORM(THIS.obj_4c_Opt_Ordem.Value) + ;
                       " BO.CMoeda_len=" + TRANSFORM(LEN(THIS.this_oBusinessObject.this_cCMoeda))
            STRTOFILE("LIMPARCAMPOS: " + loc_cMsg + CHR(13) + CHR(10), gcOut, 1)
        CATCH TO loc_oErro
            STRTOFILE("LIMPARCAMPOS_FALHOU: " + loc_oErro.Message + " | LINHA " + ;
                TRANSFORM(loc_oErro.LineNo) + CHR(13) + CHR(10), gcOut, 1)
        ENDTRY

        *-- (f) BTNPROCESSACLICK - guarda de moeda vazia (nao chega ao BO)
        TRY
            THIS.BtnProcessaClick()
            STRTOFILE("BTNPROCESSA_GUARDA_MOEDA: retornou sem excecao" + ;
                CHR(13) + CHR(10), gcOut, 1)
        CATCH TO loc_oErro
            STRTOFILE("BTNPROCESSA_FALHOU: " + loc_oErro.Message + " | LINHA " + ;
                TRANSFORM(loc_oErro.LineNo) + CHR(13) + CHR(10), gcOut, 1)
        ENDTRY

        *-- (g) BTNPROCESSACLICK com moeda preenchida: Processar() FALHA (sem
        *--     conexao), e o que se mede eh se a tela DESTRAVOU mesmo assim
        TRY
            THIS.txt_4c_Cmoeda.Value = "US"
            THIS.BtnProcessaClick()
            loc_cMsg = "apos processar-com-falha: Datai=" + TRANSFORM(THIS.txt_4c_Datai.Enabled) + ;
                       " Processa=" + TRANSFORM(THIS.cmd_4c_Processa.Enabled) + ;
                       " Aguarde=" + TRANSFORM(THIS.cnt_4c_Aguarde.Visible)
            STRTOFILE("DESTRAVA_APOS_FALHA: " + loc_cMsg + CHR(13) + CHR(10), gcOut, 1)
        CATCH TO loc_oErro
            STRTOFILE("DESTRAVA_FALHOU: " + loc_oErro.Message + " | LINHA " + ;
                TRANSFORM(loc_oErro.LineNo) + CHR(13) + CHR(10), gcOut, 1)
        ENDTRY
    ENDPROC

ENDDEFINE
