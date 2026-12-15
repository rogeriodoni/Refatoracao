* ProbeF8SigIdVfn849.prg - Fase 8 da task849 (SIGIDVFN -> FormSigIdVfn).
* Instancia o form DE VERDADE (regra "a tela abriu so se prova instanciando")
* e mede o que esta fase acrescentou:
*   1) o form AINDA ABRE depois das mudancas (CREATEOBJECT devolve objeto);
*   2) CarregarLista eh PUBLICO e, com cursor_4c_Enc em branco, apenas esvazia
*      a grade e repinta - sem consultar SigOpEtq (nao ha banco nesta maquina);
*   3) FormParaBO / BOParaForm fazem round-trip real pelo buffer do BO. Sao
*      PROTECTED (herdado de FormBase, que nao se alarga), por isso vao pela
*      SUBCLASSE no fim do arquivo - PEMSTATUS(...,5) responde "existe?", nao
*      "da para chamar daqui?";
*   4) LimparCampos deixa a tela e o BO no estado inicial do legado;
*   5) BtnCancelarClick descarta a conferencia (zap da grade + leitura vazia)
*      PRESERVANDO grupo/conta, como o ramo "If Not llRetorno" do Ok.Click;
*   6) HabilitarCampos reproduz os quatro When() do legado.
*
* Nao chama ConfigurarAmbiente() (bloqueia nesta maquina) - carrega a mao so
* as dependencias do form. SET SAFETY OFF / SET RESOURCE OFF: roda unattended.
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

loc_cOut = "C:\4c\automation\_f8vfn849_probe.txt"
ON ERROR STRTOFILE("ERRO VFP: " + MESSAGE() + " / LINHA " + TRANSFORM(LINENO()) + CHR(13) + CHR(10), loc_cOut, 1)
STRTOFILE("SMOKE_OK" + CHR(13) + CHR(10), loc_cOut)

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
SET PROCEDURE TO (gcCaminhoClasses + "SigIdVfnBO.prg")   ADDITIVE
SET PROCEDURE TO (gcCaminhoForms + "operacionais\FormSigIdVfn.prg") ADDITIVE

PUBLIC gnConnHandle, gb_4c_ModoTeste, gc_4c_ArquivoErroTeste
gnConnHandle           = -1
gb_4c_ModoTeste        = .T.
gc_4c_ArquivoErroTeste = "C:\4c\automation\_f8vfn849_initerr.txt"
STRTOFILE("", gc_4c_ArquivoErroTeste)

STRTOFILE("DEPS_OK" + CHR(13) + CHR(10), loc_cOut, 1)

LOCAL loForm, loc_cRel, loc_cNL, loc_oBO
loc_cNL  = CHR(13) + CHR(10)
loc_cRel = ""
loForm   = .NULL.

TRY
    loForm = CREATEOBJECT("ProbeFormSigIdVfn849")
CATCH TO loEx
    STRTOFILE("CREATEOBJECT EXCECAO: " + loEx.Message + " / LINHA " + ;
              TRANSFORM(loEx.LineNo) + " / PROC " + loEx.Procedure + loc_cNL, loc_cOut, 1)
ENDTRY

loc_cRel = "VARTYPE(loForm)=" + VARTYPE(loForm) + loc_cNL

IF VARTYPE(loForm) = "O"
    SET DATASESSION TO loForm.DataSessionId
    loc_oBO = loForm.this_oBusinessObject

    *-- (1) estado inicial deixado por InicializarForm -> LimparCampos
    loc_cRel = loc_cRel + "INICIAL Leitura=[" + loForm.txt_4c_Leitura.Value + "]" + ;
               " CdGr=[" + loForm.txt_4c_Cd_GrEstoque.Value + "]" + ;
               " Enc.RECCOUNT=" + TRANSFORM(RECCOUNT("cursor_4c_Enc")) + ;
               " Dados.RECCOUNT=" + TRANSFORM(RECCOUNT("cursor_4c_Dados")) + ;
               " RecordSource=[" + loForm.grd_4c_Dados.RecordSource + "]" + loc_cNL

    *-- (2) escopo dos metodos desta fase (2 = PROTECTED)
    loc_cRel = loc_cRel + "ESCOPO CarregarLista prot=" + ;
               TRANSFORM(PEMSTATUS(loForm, "CarregarLista", 2)) + ;
               " BtnCancelarClick prot=" + TRANSFORM(PEMSTATUS(loForm, "BtnCancelarClick", 2)) + ;
               " HabilitarCampos prot=" + TRANSFORM(PEMSTATUS(loForm, "HabilitarCampos", 2)) + ;
               " FormParaBO prot=" + TRANSFORM(PEMSTATUS(loForm, "FormParaBO", 2)) + ;
               " BOParaForm prot=" + TRANSFORM(PEMSTATUS(loForm, "BOParaForm", 2)) + loc_cNL

    *-- (3) CarregarLista de FORA da classe, com cursor_4c_Enc em branco:
    *--     nao pode consultar o banco (gnConnHandle = -1) nem estourar
    loc_cRel = loc_cRel + "CarregarLista(vazio)=" + TRANSFORM(loForm.CarregarLista()) + ;
               " Dados.RECCOUNT=" + TRANSFORM(RECCOUNT("cursor_4c_Dados")) + ;
               " ColumnCount=" + TRANSFORM(loForm.grd_4c_Dados.ColumnCount) + loc_cNL

    *-- (4) round-trip FormParaBO / BOParaForm (pela subclasse)
    loForm.txt_4c_Leitura.Value      = "011234567890"
    loForm.txt_4c_Cd_GrEstoque.Value = "1110"
    loForm.txt_4c_Ds_GrEstoque.Value = "GRUPO TESTE"
    loForm.txt_4c_Cd_Estoque.Value   = "22"
    loForm.txt_4c_Ds_Estoque.Value   = "CONTA TESTE"

    loc_cRel = loc_cRel + "FormParaBO()=" + TRANSFORM(loForm.ProbeFormParaBO()) + loc_cNL
    loc_cRel = loc_cRel + "  BO Leitura=[" + loc_oBO.this_cLeitura + "]" + ;
               " CdGr=[" + loc_oBO.this_cCdGrEstoque + "]" + ;
               " DsGr=[" + loc_oBO.this_cDsGrEstoque + "]" + ;
               " Cd=[" + loc_oBO.this_cCdEstoque + "]" + ;
               " Ds=[" + loc_oBO.this_cDsEstoque + "]" + loc_cNL

    loc_oBO.this_cCdGrEstoque = "9999"
    loc_oBO.this_cDsGrEstoque = "VINDO DO BO"
    loc_cRel = loc_cRel + "BOParaForm()=" + TRANSFORM(loForm.ProbeBOParaForm()) + loc_cNL
    loc_cRel = loc_cRel + "  TELA CdGr=[" + loForm.txt_4c_Cd_GrEstoque.Value + "]" + ;
               " DsGr=[" + loForm.txt_4c_Ds_GrEstoque.Value + "]" + loc_cNL

    *-- (5) HabilitarCampos: leitura preenchida + codigos preenchidos
    loForm.HabilitarCampos()
    loc_cRel = loc_cRel + "WHEN(leitura cheia, cods cheios) CdGr=" + ;
               TRANSFORM(loForm.txt_4c_Cd_GrEstoque.Enabled) + ;
               " DsGr=" + TRANSFORM(loForm.txt_4c_Ds_GrEstoque.Enabled) + ;
               " Cd=" + TRANSFORM(loForm.txt_4c_Cd_Estoque.Enabled) + ;
               " Ds=" + TRANSFORM(loForm.txt_4c_Ds_Estoque.Enabled) + loc_cNL

    loForm.txt_4c_Cd_GrEstoque.Value = ""
    loForm.txt_4c_Cd_Estoque.Value   = ""
    loForm.HabilitarCampos()
    loc_cRel = loc_cRel + "WHEN(leitura cheia, cods vazios) DsGr=" + ;
               TRANSFORM(loForm.txt_4c_Ds_GrEstoque.Enabled) + ;
               " Ds=" + TRANSFORM(loForm.txt_4c_Ds_Estoque.Enabled) + loc_cNL

    *-- (6) BtnCancelarClick: descarta a conferencia preservando o estoque
    loForm.txt_4c_Cd_GrEstoque.Value = "1110"
    loForm.txt_4c_Cd_Estoque.Value   = "22"
    loForm.txt_4c_Leitura.Value      = "011234567890"
    INSERT INTO cursor_4c_Dados (CodBarra, QtdeLido) VALUES (12345678, 3)
    INSERT INTO cursor_4c_Dados (CodBarra, QtdeLido) VALUES (12345679, 5)
    loc_cRel = loc_cRel + "ANTES Cancelar Dados.RECCOUNT=" + ;
               TRANSFORM(RECCOUNT("cursor_4c_Dados")) + loc_cNL

    loForm.BtnCancelarClick()
    loc_cRel = loc_cRel + "DEPOIS Cancelar Dados.RECCOUNT=" + ;
               TRANSFORM(RECCOUNT("cursor_4c_Dados")) + ;
               " Leitura=[" + loForm.txt_4c_Leitura.Value + "]" + ;
               " CdGr=[" + loForm.txt_4c_Cd_GrEstoque.Value + "]" + ;
               " Cd=[" + loForm.txt_4c_Cd_Estoque.Value + "]" + ;
               " BO.Leitura=[" + loc_oBO.this_cLeitura + "]" + loc_cNL

    *-- (7) LimparCampos (pela subclasse): estado inicial completo
    loForm.txt_4c_Leitura.Value = "011234567890"
    loForm.ProbeLimparCampos()
    loc_cRel = loc_cRel + "DEPOIS LimparCampos Leitura=[" + loForm.txt_4c_Leitura.Value + "]" + ;
               " CdGr=[" + loForm.txt_4c_Cd_GrEstoque.Value + "]" + ;
               " DsGr=[" + loForm.txt_4c_Ds_GrEstoque.Value + "]" + ;
               " Cd=[" + loForm.txt_4c_Cd_Estoque.Value + "]" + ;
               " Ds=[" + loForm.txt_4c_Ds_Estoque.Value + "]" + ;
               " Enc.RECCOUNT=" + TRANSFORM(RECCOUNT("cursor_4c_Enc")) + ;
               " Dados.RECCOUNT=" + TRANSFORM(RECCOUNT("cursor_4c_Dados")) + ;
               " BO.CdGr=[" + loc_oBO.this_cCdGrEstoque + "]" + loc_cNL

    *-- (8) Ok com a grade vazia: nao pode gravar nem fechar calado
    loForm.txt_4c_Cd_GrEstoque.Value = "1110"
    loForm.txt_4c_Cd_Estoque.Value   = "22"
    loc_cRel = loc_cRel + "BtnOkClickExec(grade vazia)=" + ;
               TRANSFORM(loForm.BtnOkClickExec()) + loc_cNL

    SET DATASESSION TO 1
    loForm.Release()
    loc_cRel = loc_cRel + "Release OK" + loc_cNL
ENDIF

STRTOFILE(loc_cRel, loc_cOut, 1)

IF FILE(gc_4c_ArquivoErroTeste)
    STRTOFILE("ERROS-INIT=[" + FILETOSTR(gc_4c_ArquivoErroTeste) + "]" + loc_cNL, loc_cOut, 1)
ENDIF

QUIT


*==============================================================================
* ProbeFormSigIdVfn849 - subclasse so do probe. FormParaBO / BOParaForm /
* LimparCampos sao PROTECTED (herdado de FormBase) e nao podem ser chamados de
* fora da hierarquia; estes tres wrappers chamam por THIS., que eh o unico
* caminho valido.
*==============================================================================
DEFINE CLASS ProbeFormSigIdVfn849 AS FormSigIdVfn

    FUNCTION ProbeFormParaBO()
        RETURN THIS.FormParaBO()
    ENDFUNC

    FUNCTION ProbeBOParaForm()
        RETURN THIS.BOParaForm()
    ENDFUNC

    PROCEDURE ProbeLimparCampos()
        THIS.LimparCampos()
    ENDPROC

ENDDEFINE
