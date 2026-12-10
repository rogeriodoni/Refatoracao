*==============================================================================
* Probe859F7.prg - Instancia o FormSIGMDVND (Fase 7, task859) e exercita os
* tres Click entregues: BtnCarregarClick, BtnProcessarClick e BtnCancelarClick,
* mais os helpers do funil (ValidarCamposObrigatorios / ObterNumeroInformado /
* LimparCampos). Script auxiliar de pipeline: SET SAFETY OFF + SET RESOURCE OFF
* obrigatorios (regra #6 - execucao unattended).
*
* gnConnHandle = -1 de proposito: ConexaoAtiva() devolve .F. e NENHUM caminho
* chega a SQLEXEC - probe que dispara consulta real pendura o VFP9 headless
* (o servidor 192.168.200.10 nao eh alcancavel desta maquina).
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF

PUBLIC gnConnHandle, gb_4c_ModoTeste, gb_4c_ValidandoUI
PUBLIC gc_4c_CaminhoIcones, gc_4c_CaminhoFramework, gc_4c_ArquivoErroTeste
PUBLIC gc_4c_UsuarioLogado

gnConnHandle           = -1
gb_4c_ModoTeste        = .T.
gb_4c_ValidandoUI      = .F.
gc_4c_CaminhoIcones    = "C:\4c\vbmp\"
gc_4c_CaminhoFramework = "C:\4c\Framework\"
gc_4c_ArquivoErroTeste = "C:\4c\automation\probe_859_f7_dialogs.txt"
gc_4c_UsuarioLogado    = "TESTE"

ERASE C:\4c\automation\probe_859_f7_dialogs.txt
ERASE C:\4c\automation\probe_859_f7_out.txt

SET PROCEDURE TO C:\4c\projeto\app\utils\functions.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\utils\messages.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\utils\validators.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\dataaccess.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\businessbase.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\formbase.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\gridbase.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\classes\SIGMDVNDBO.prg ADDITIVE
SET PROCEDURE TO C:\4c\projeto\app\forms\operacionais\FormSIGMDVND.prg ADDITIVE

#DEFINE CPO "C:\4c\automation\probe_859_f7_out.txt"

LOCAL loF, loErr, lnI
LOCAL ARRAY laEv[1, 5]

STRTOFILE("=== 1. ABERTURA ===" + CHR(13) + CHR(10), CPO)

loF = .NULL.
TRY
    *-- Subclasse do PROBE (nao do projeto): so acrescenta um atalho PUBLIC
    *-- para o LimparCampos PROTECTED. Tudo mais eh o FormSIGMDVND real.
    loF = CREATEOBJECT("ProbeFormSIGMDVND")
CATCH TO loErr
    loF = .NULL.
    STRTOFILE("  EXCECAO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
        " PROC=" + loErr.Procedure + CHR(13) + CHR(10), CPO, 1)
ENDTRY

STRTOFILE("  VARTYPE(loF) = " + VARTYPE(loF) + " (esperado O)" + CHR(13) + CHR(10), CPO, 1)

IF VARTYPE(loF) = "O"
    *-- 2. os sete membros da Fase 7 existem
    STRTOFILE("=== 2. MEMBROS DA FASE 7 ===" + CHR(13) + CHR(10) + ;
        "  BtnCarregarClick             = " + TRANSFORM(PEMSTATUS(loF, "BtnCarregarClick", 5)) + CHR(13) + CHR(10) + ;
        "  BtnProcessarClick            = " + TRANSFORM(PEMSTATUS(loF, "BtnProcessarClick", 5)) + CHR(13) + CHR(10) + ;
        "  BtnCancelarClick             = " + TRANSFORM(PEMSTATUS(loF, "BtnCancelarClick", 5)) + CHR(13) + CHR(10) + ;
        "  ValidarCamposObrigatorios    = " + TRANSFORM(PEMSTATUS(loF, "ValidarCamposObrigatorios", 5)) + CHR(13) + CHR(10) + ;
        "  ObterNumeroInformado         = " + TRANSFORM(PEMSTATUS(loF, "ObterNumeroInformado", 5)) + CHR(13) + CHR(10) + ;
        "  AvisarMovimentoNaoLocalizado = " + TRANSFORM(PEMSTATUS(loF, "AvisarMovimentoNaoLocalizado", 5)) + CHR(13) + CHR(10) + ;
        "  LimparCampos                 = " + TRANSFORM(PEMSTATUS(loF, "LimparCampos", 5)) + CHR(13) + CHR(10), CPO, 1)

    *-- Escopo: PEMSTATUS(...,2) = Protected. Metodo chamado por BINDEVENT ou
    *-- de fora da classe NAO pode ser PROTECTED (regra #3/#51).
    STRTOFILE("=== 3. ESCOPO (esperado .F. em todos) ===" + CHR(13) + CHR(10) + ;
        "  BtnCarregarClick protegido          = " + TRANSFORM(PEMSTATUS(loF, "BtnCarregarClick", 2)) + CHR(13) + CHR(10) + ;
        "  BtnProcessarClick protegido         = " + TRANSFORM(PEMSTATUS(loF, "BtnProcessarClick", 2)) + CHR(13) + CHR(10) + ;
        "  BtnCancelarClick protegido          = " + TRANSFORM(PEMSTATUS(loF, "BtnCancelarClick", 2)) + CHR(13) + CHR(10) + ;
        "  ValidarCamposObrigatorios protegido = " + TRANSFORM(PEMSTATUS(loF, "ValidarCamposObrigatorios", 2)) + CHR(13) + CHR(10) + ;
        "  LimparCampos protegido              = " + TRANSFORM(PEMSTATUS(loF, "LimparCampos", 2)) + CHR(13) + CHR(10), CPO, 1)

    *-- 4. os tres BINDEVENT de Click resolveram
    STRTOFILE("=== 4. BINDS DE CLICK (esperado 1 em cada) ===" + CHR(13) + CHR(10), CPO, 1)
    lnI = AEVENTS(laEv, loF.cmd_4c_BtnCarregar)
    STRTOFILE("  cmd_4c_BtnCarregar   = " + TRANSFORM(lnI) + CHR(13) + CHR(10), CPO, 1)
    lnI = AEVENTS(laEv, loF.cmg_4c_Botoes.Buttons(1))
    STRTOFILE("  Buttons(1) Processar = " + TRANSFORM(lnI) + CHR(13) + CHR(10), CPO, 1)
    lnI = AEVENTS(laEv, loF.cmg_4c_Botoes.Buttons(2))
    STRTOFILE("  Buttons(2) Cancelar  = " + TRANSFORM(lnI) + CHR(13) + CHR(10), CPO, 1)

    *-- 5. guard das tres validacoes com a tela VAZIA
    STRTOFILE("=== 5. GUARD COM TELA VAZIA ===" + CHR(13) + CHR(10), CPO, 1)
    STRTOFILE("  ValidarCamposObrigatorios = " + TRANSFORM(loF.ValidarCamposObrigatorios()) + ;
        " (esperado .F.)" + CHR(13) + CHR(10), CPO, 1)

    TRY
        loF.BtnCarregarClick()
        STRTOFILE("  BtnCarregarClick vazio  = OK (sem excecao)" + CHR(13) + CHR(10), CPO, 1)
    CATCH TO loErr
        STRTOFILE("  BtnCarregarClick vazio  = EXCECAO: " + loErr.Message + ;
            " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + CHR(13) + CHR(10), CPO, 1)
    ENDTRY

    TRY
        loF.BtnProcessarClick()
        STRTOFILE("  BtnProcessarClick vazio = OK (sem excecao)" + CHR(13) + CHR(10), CPO, 1)
    CATCH TO loErr
        STRTOFILE("  BtnProcessarClick vazio = EXCECAO: " + loErr.Message + ;
            " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + CHR(13) + CHR(10), CPO, 1)
    ENDTRY

    *-- 6. campos preenchidos: ConexaoAtiva() = .F. barra antes do SQLEXEC
    STRTOFILE("=== 6. CAMPOS PREENCHIDOS, SEM CONEXAO ===" + CHR(13) + CHR(10), CPO, 1)
    loF.txt_4c_Emps.Value   = "001"
    loF.txt_4c_Dopes.Value  = "MALOTE"
    loF.txt_4c_Numes.Value  = 3
    loF.txt_4c_VndNew.Value = "0000000123"

    STRTOFILE("  ObterNumeroInformado      = " + TRANSFORM(loF.ObterNumeroInformado()) + ;
        " tipo=" + VARTYPE(loF.ObterNumeroInformado()) + " (esperado 3 / N)" + CHR(13) + CHR(10), CPO, 1)
    STRTOFILE("  ValidarCamposObrigatorios = " + TRANSFORM(loF.ValidarCamposObrigatorios()) + ;
        " (esperado .T.)" + CHR(13) + CHR(10), CPO, 1)

    TRY
        loF.BtnCarregarClick()
        STRTOFILE("  BtnCarregarClick  = OK (sem excecao, sem SQL)" + CHR(13) + CHR(10), CPO, 1)
    CATCH TO loErr
        STRTOFILE("  BtnCarregarClick  = EXCECAO: " + loErr.Message + ;
            " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + CHR(13) + CHR(10), CPO, 1)
    ENDTRY

    TRY
        loF.BtnProcessarClick()
        STRTOFILE("  BtnProcessarClick = OK (sem excecao, sem SQL)" + CHR(13) + CHR(10), CPO, 1)
    CATCH TO loErr
        STRTOFILE("  BtnProcessarClick = EXCECAO: " + loErr.Message + ;
            " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + CHR(13) + CHR(10), CPO, 1)
    ENDTRY

    *-- 7. chave posicional de 29 chars (regra #42) com os valores da tela
    STRTOFILE("=== 7. CHAVE POSICIONAL ===" + CHR(13) + CHR(10), CPO, 1)
    STRTOFILE("  [" + loF.this_oBusinessObject.MontarChaveEmpDopNums("001", "MALOTE", 3) + "]" + ;
        " len=" + TRANSFORM(LEN(loF.this_oBusinessObject.MontarChaveEmpDopNums("001", "MALOTE", 3))) + ;
        " (esperado 29)" + CHR(13) + CHR(10), CPO, 1)

    *-- 8. LimparCampos: PROTECTED (ponto de extensao da FormBase - regra #51),
    *--    entao so se alcanca por DENTRO. O caminho interno eh o OTHERWISE do
    *--    BtnProcessarClick; aqui o equivalente eh forcar o estado "movimento
    *--    localizado + gravacao recusada" e chamar o handler.
    STRTOFILE("=== 8. LIMPARCAMPOS (via caminho interno) ===" + CHR(13) + CHR(10), CPO, 1)
    STRTOFILE("  chamada EXTERNA protegida = " + TRANSFORM(PEMSTATUS(loF, "LimparCampos", 2)) + ;
        " (esperado .T.)" + CHR(13) + CHR(10), CPO, 1)
    loF.txt_4c_Emps.Value        = "001"
    loF.txt_4c_Dopes.Value       = "MALOTE"
    loF.txt_4c_Numes.Value       = 3
    loF.txt_4c_VndAnt.Value      = "0000000111"
    loF.txt_4c_VndNew.Value      = "0000000123"
    loF.this_cUltimoEmpsValidado = "001"
    loF.this_oBusinessObject.this_lVendedorAnteriorCarregado = .T.
    TRY
        loF.ChamarLimparCampos()
        STRTOFILE("  Emps=[" + loF.txt_4c_Emps.Value + "] Dopes=[" + loF.txt_4c_Dopes.Value + ;
            "] Numes=" + TRANSFORM(loF.txt_4c_Numes.Value) + " tipo=" + VARTYPE(loF.txt_4c_Numes.Value) + ;
            " VndAnt=[" + loF.txt_4c_VndAnt.Value + "] VndNew=[" + loF.txt_4c_VndNew.Value + "]" + CHR(13) + CHR(10) + ;
            "  guardaEmps=[" + loF.this_cUltimoEmpsValidado + "]" + ;
            " BO.carregado=" + TRANSFORM(loF.this_oBusinessObject.this_lVendedorAnteriorCarregado) + CHR(13) + CHR(10), CPO, 1)
    CATCH TO loErr
        STRTOFILE("  LimparCampos = EXCECAO: " + loErr.Message + ;
            " LN=" + TRANSFORM(loErr.LineNo) + " PROC=" + loErr.Procedure + CHR(13) + CHR(10), CPO, 1)
    ENDTRY

    *-- 9. Cancelar: ThisForm.Release do legado
    STRTOFILE("=== 9. BTNCANCELARCLICK ===" + CHR(13) + CHR(10), CPO, 1)
    TRY
        loF.BtnCancelarClick()
        STRTOFILE("  Release OK - VARTYPE(loF) = " + VARTYPE(loF) + CHR(13) + CHR(10), CPO, 1)
    CATCH TO loErr
        STRTOFILE("  EXCECAO: " + loErr.Message + " LN=" + TRANSFORM(loErr.LineNo) + ;
            " PROC=" + loErr.Procedure + CHR(13) + CHR(10), CPO, 1)
    ENDTRY
ENDIF

STRTOFILE("=== FIM ===" + CHR(13) + CHR(10), CPO, 1)
QUIT

*==============================================================================
* Subclasse SO DO PROBE: expoe o LimparCampos PROTECTED do form (PROTECTED eh
* acessivel a subclasse, ao contrario de HIDDEN). Nenhuma linha de teste entra
* no codigo de producao por causa disto.
*==============================================================================
DEFINE CLASS ProbeFormSIGMDVND AS FormSIGMDVND

    PROCEDURE ChamarLimparCampos()
        THIS.LimparCampos()
    ENDPROC

ENDDEFINE

