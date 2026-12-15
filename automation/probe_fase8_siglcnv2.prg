SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
PUBLIC lcLog
lcLog = "C:" + CHR(92) + "4c" + CHR(92) + "automation" + CHR(92) + "probe_fase8_siglcnv2.log"
ON ERROR STRTOFILE("ERRO VFP SOLTO: " + MESSAGE() + " | " + MESSAGE(1), lcLog, 1)
= STRTOFILE("SMOKE_OK" + CHR(13) + CHR(10), lcLog)

LOCAL lcOut, lcBase, lcCls, lcUtl, loF, loEx
lcOut = ""
lcBase = "C:\4c\projeto\app\"
lcCls  = lcBase + "classes\"
lcUtl  = lcBase + "utils\"

PUBLIC gnConnHandle, gb_4c_ModoTeste, gb_4c_ValidandoUI, gc_4c_UsuarioLogado
PUBLIC gc_4c_CaminhoIcones, gc_4c_CaminhoBase, gc_4c_CaminhoClasses, gc_4c_CaminhoUtils
gnConnHandle          = -1
gb_4c_ModoTeste       = .T.
gb_4c_ValidandoUI     = .T.
gc_4c_UsuarioLogado   = "PROBE"
gc_4c_CaminhoBase     = lcBase + "start\"
gc_4c_CaminhoClasses  = lcCls
gc_4c_CaminhoUtils    = lcUtl
gc_4c_CaminhoIcones   = "C:\4c\vbmp\"

SET PATH TO ("C:\4c\projeto\app\start\,C:\4c\projeto\app\classes\,C:\4c\projeto\app\utils\,C:\4c\projeto\app\forms\cadastros\,C:\4c\vbmp\")

TRY
    SET PROCEDURE TO (lcUtl + "functions.prg")  ADDITIVE
    SET PROCEDURE TO (lcUtl + "messages.prg")   ADDITIVE
    SET PROCEDURE TO (lcUtl + "validators.prg") ADDITIVE
    SET PROCEDURE TO (lcCls + "dataaccess.prg")   ADDITIVE
    SET PROCEDURE TO (lcCls + "businessbase.prg") ADDITIVE
    SET PROCEDURE TO (lcCls + "formbase.prg")     ADDITIVE
    SET PROCEDURE TO (lcCls + "gridbase.prg")     ADDITIVE
    SET PROCEDURE TO (lcCls + "FormErro.prg")     ADDITIVE
    SET PROCEDURE TO (lcCls + "SigLcNv2BO.prg")   ADDITIVE
    SET PROCEDURE TO (lcBase + "forms\cadastros\FormSigLcNv2.prg") ADDITIVE
    = STRTOFILE("CARGA: OK" + CHR(13)+CHR(10), lcLog, 1)
CATCH TO loEx
    = STRTOFILE("CARGA: ERRO " + loEx.Message + CHR(13)+CHR(10), lcLog, 1)
ENDTRY

loF = .NULL.
TRY
    loF = CREATEOBJECT("FormSigLcNv2")
CATCH TO loEx
    = STRTOFILE("CREATEOBJECT: ERRO " + loEx.Message + " (linha " + TRANSFORM(loEx.LineNo) + ")" + CHR(13)+CHR(10), lcLog, 1)
ENDTRY

= STRTOFILE("VARTYPE(loF) = " + VARTYPE(loF) + CHR(13)+CHR(10), lcLog, 1)

IF VARTYPE(loF) = "O"
    = STRTOFILE("BaseClass = [" + loF.BaseClass + "]  Caption = [" + loF.Caption + "]" + CHR(13)+CHR(10), lcLog, 1)
    = STRTOFILE("PageCount = " + TRANSFORM(loF.pgf_4c_Paginas.PageCount) + CHR(13)+CHR(10), lcLog, 1)

    = STRTOFILE("--- escopo (attr 2: .T. = PROTECTED = QUEBRA) ---" + CHR(13)+CHR(10), lcLog, 1)
    = STRTOFILE("CarregarLista        prot=" + TRANSFORM(PEMSTATUS(loF,"CarregarLista",2)) + CHR(13)+CHR(10), lcLog, 1)
    = STRTOFILE("AlternarPagina       prot=" + TRANSFORM(PEMSTATUS(loF,"AlternarPagina",2)) + CHR(13)+CHR(10), lcLog, 1)
    = STRTOFILE("AjustarBotoesPorModo prot=" + TRANSFORM(PEMSTATUS(loF,"AjustarBotoesPorModo",2)) + CHR(13)+CHR(10), lcLog, 1)
    = STRTOFILE("BtnIncluirClick      prot=" + TRANSFORM(PEMSTATUS(loF,"BtnIncluirClick",2)) + CHR(13)+CHR(10), lcLog, 1)
    = STRTOFILE("BtnCancelarClick     prot=" + TRANSFORM(PEMSTATUS(loF,"BtnCancelarClick",2)) + CHR(13)+CHR(10), lcLog, 1)
    = STRTOFILE("BtnSalvarClick       prot=" + TRANSFORM(PEMSTATUS(loF,"BtnSalvarClick",2)) + CHR(13)+CHR(10), lcLog, 1)
    = STRTOFILE("FormParaBO           prot=" + TRANSFORM(PEMSTATUS(loF,"FormParaBO",2)) + CHR(13)+CHR(10), lcLog, 1)
    = STRTOFILE("BOParaForm           prot=" + TRANSFORM(PEMSTATUS(loF,"BOParaForm",2)) + CHR(13)+CHR(10), lcLog, 1)

    = STRTOFILE("--- TabIndex efetivo Page2 ---" + CHR(13)+CHR(10), lcLog, 1)
    WITH loF.pgf_4c_Paginas.Page2
        = STRTOFILE("Codigo=" + TRANSFORM(.txt_4c_Codigo.TabIndex) + ;
            " Descricao=" + TRANSFORM(.txt_4c_Descricao.TabIndex) + ;
            " Grade=" + TRANSFORM(.grd_4c_Dados.TabIndex) + ;
            " Botoes=" + TRANSFORM(.cnt_4c_BotoesAcao.TabIndex) + CHR(13)+CHR(10), lcLog, 1)
        = STRTOFILE("Col1.Text1.ReadOnly=" + TRANSFORM(.grd_4c_Dados.Column1.Text1.ReadOnly) + ;
            " Col2.Text1.ReadOnly=" + TRANSFORM(.grd_4c_Dados.Column2.Text1.ReadOnly) + ;
            " Col3.CurrentControl=[" + .grd_4c_Dados.Column3.CurrentControl + "]" + CHR(13)+CHR(10), lcLog, 1)
    ENDWITH

    TRY
        loF.this_cModoAtual = "LISTA"
        loF.AjustarBotoesPorModo()
        WITH loF.pgf_4c_Paginas.Page1.cnt_4c_Botoes
            = STRTOFILE("LISTA: Incluir=" + TRANSFORM(.cmd_4c_Incluir.Enabled) + ;
                " Visualizar=" + TRANSFORM(.cmd_4c_Visualizar.Enabled) + ;
                " Alterar=" + TRANSFORM(.cmd_4c_Alterar.Enabled) + ;
                " Excluir=" + TRANSFORM(.cmd_4c_Excluir.Enabled) + ;
                " Buscar=" + TRANSFORM(.cmd_4c_Buscar.Enabled) + CHR(13)+CHR(10), lcLog, 1)
        ENDWITH
        = STRTOFILE("       Encerrar=" + TRANSFORM(loF.pgf_4c_Paginas.Page1.cnt_4c_Saida.cmd_4c_Encerrar.Enabled) + ;
            " Confirmar=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled) + ;
            " Cancelar=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled) + CHR(13)+CHR(10), lcLog, 1)

        loF.this_cModoAtual = "INCLUIR"
        loF.AjustarBotoesPorModo()
        = STRTOFILE("INCLUIR: Incluir=" + TRANSFORM(loF.pgf_4c_Paginas.Page1.cnt_4c_Botoes.cmd_4c_Incluir.Enabled) + ;
            " Buscar=" + TRANSFORM(loF.pgf_4c_Paginas.Page1.cnt_4c_Botoes.cmd_4c_Buscar.Enabled) + ;
            " Confirmar=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled) + ;
            " Grade.ReadOnly=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.grd_4c_Dados.ReadOnly) + ;
            " Col3.ReadOnly=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.grd_4c_Dados.Column3.ReadOnly) + CHR(13)+CHR(10), lcLog, 1)

        loF.this_cModoAtual = "VISUALIZAR"
        loF.AjustarBotoesPorModo()
        = STRTOFILE("VISUALIZAR: Confirmar=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled) + ;
            " Cancelar=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled) + ;
            " Col3.ReadOnly=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.grd_4c_Dados.Column3.ReadOnly) + CHR(13)+CHR(10), lcLog, 1)

        loF.pgf_4c_Paginas.ActivePage = 2
        loF.AlternarPagina(1)
        = STRTOFILE("FUNIL AlternarPagina(1): Modo=[" + loF.this_cModoAtual + "]" + ;
            " ActivePage=" + TRANSFORM(loF.pgf_4c_Paginas.ActivePage) + ;
            " Incluir=" + TRANSFORM(loF.pgf_4c_Paginas.Page1.cnt_4c_Botoes.cmd_4c_Incluir.Enabled) + ;
            " Buscar=" + TRANSFORM(loF.pgf_4c_Paginas.Page1.cnt_4c_Botoes.cmd_4c_Buscar.Enabled) + ;
            " Confirmar=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled) + CHR(13)+CHR(10), lcLog, 1)
    CATCH TO loEx
        = STRTOFILE("AJUSTE: ERRO " + loEx.Message + " (linha " + TRANSFORM(loEx.LineNo) + ")" + CHR(13)+CHR(10), lcLog, 1)
    ENDTRY

    *-- FormParaBO/BOParaForm sao PROTECTED na FormBase (hooks chamados so
    *-- por THIS.) - medido acima: prot=.T. Chamar de FORA daria "Property
    *-- FORMPARABO is not found" (regra #51), entao a probe exercita so a
    *-- superficie PUBLICA: LimparCamposDados + HabilitarCamposDados.
    TRY
        loF.pgf_4c_Paginas.Page2.txt_4c_Codigo.Value    = "AB"
        loF.pgf_4c_Paginas.Page2.txt_4c_Descricao.Value = "PRATELEIRA"
        loF.LimparCamposDados()
        = STRTOFILE("LimparCampos: Cod=[" + loF.pgf_4c_Paginas.Page2.txt_4c_Codigo.Value + ;
            "] Desc=[" + loF.pgf_4c_Paginas.Page2.txt_4c_Descricao.Value + "]" + CHR(13)+CHR(10), lcLog, 1)
        loF.this_cModoAtual = "ALTERAR"
        loF.HabilitarCamposDados(.T.)
        = STRTOFILE("HabilitarCampos(ALTERAR): Cod.Enabled=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.txt_4c_Codigo.Enabled) + ;
            " Desc.Enabled=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.txt_4c_Descricao.Enabled) + CHR(13)+CHR(10), lcLog, 1)
        loF.this_cModoAtual = "BUSCAR"
        loF.HabilitarCamposDados(.T.)
        = STRTOFILE("HabilitarCampos(BUSCAR) : Cod.Enabled=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.txt_4c_Codigo.Enabled) + ;
            " Desc.Enabled=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.txt_4c_Descricao.Enabled) + CHR(13)+CHR(10), lcLog, 1)
        loF.this_cModoAtual = "VISUALIZAR"
        loF.HabilitarCamposDados(.F.)
        = STRTOFILE("HabilitarCampos(VISUAL): Cod.Enabled=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.txt_4c_Codigo.Enabled) + ;
            " Desc.Enabled=" + TRANSFORM(loF.pgf_4c_Paginas.Page2.txt_4c_Descricao.Enabled) + CHR(13)+CHR(10), lcLog, 1)
    CATCH TO loEx
        = STRTOFILE("PUBLICOS: ERRO " + loEx.Message + " (linha " + TRANSFORM(loEx.LineNo) + ")" + CHR(13)+CHR(10), lcLog, 1)
    ENDTRY

    loF.Release()
    loF = .NULL.
ENDIF

QUIT
