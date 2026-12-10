*============================================================================
* SigmdempBO.prg - Business Object para Muda Empresa de Destino
*
* Tabela principal : SigMdEmp  (PK: pkchave char(20) - gerada via fUniqueIds())
* Tabela movimento  : SigMvCab (EmpDopNums = chave posicional Emps+Dopes+Numes)
* Tabela parametros : SigCdPam (default de Dopes = opConsLJs)
*
* Form OPERACIONAL (sem grid/lista): altera a Empresa de Destino (EmpDs) de
* um registro de SigMvCab identificado pela chave posicional EmpDopNums, e
* grava um registro de log em SigMdEmp com o valor anterior e o novo valor.
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*============================================================================

DEFINE CLASS SigmdempBO AS BusinessBase

    *==========================================================================
    * Propriedades da entidade SigMdEmp (campos do banco - registro de log)
    *==========================================================================
    this_cPkChave    = ""    && char(20) NOT NULL - Chave primaria (fUniqueIds())
    this_dData       = {}    && datetime NULL     - Data/hora da alteracao
    this_cEmpDopNums = ""    && char(29) NOT NULL - Chave posicional Emps(3)+Dopes(20)+Str(Numes,6)
    this_cUsuars     = ""    && char(10) NOT NULL - Usuario que executou a alteracao
    this_cEmpDsAnt   = ""    && char(3)  NOT NULL - Empresa de Destino ANTERIOR
    this_cEmpDsAtu   = ""    && char(3)  NOT NULL - Empresa de Destino NOVA (atual)

    *==========================================================================
    * Propriedades de trabalho - identificam o movimento em SigMvCab
    * (nao sao persistidas em SigMdEmp; compoem a chave posicional EmpDopNums)
    *==========================================================================
    this_cEmps  = ""    && char(3)  - Empresa do movimento (SigMvCab.Emps)
    this_cDopes = ""    && char(20) - Operacao do movimento (SigMvCab.Dopes) - default de SigCdPam.opConsLJs
    this_nNumes = 0     && numeric(6,0) - Numero do movimento (SigMvCab.Numes)

    *==========================================================================
    * Init - Inicializa o Business Object configurando tabela e chave primaria
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMdEmp"
            THIS.this_cCampoChave = "pkchave"
            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria - Chave primaria para RegistrarAuditoria (regra do
    * CLAUDE.md "Audit System": cada BO sobrescreve com a propria PK)
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(NVL(THIS.this_cPkChave, ""))
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - Mapeia TODAS as colunas de SigMdEmp (cursor de log)
    * para as propriedades do BO.
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cPkChave    = TratarNulo(pkchave, "")
            THIS.this_dData       = TratarNulo(data, {})
            THIS.this_cEmpDopNums = TratarNulo(empdopnums, "")
            THIS.this_cUsuars     = TratarNulo(usuars, "")
            THIS.this_cEmpDsAnt   = TratarNulo(empdsant, "")
            THIS.this_cEmpDsAtu   = TratarNulo(empdsatu, "")
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * MontarChaveEmpDopNums - Chave POSICIONAL de SigMvCab.EmpDopNums
    * char(29): Emps char(3) + Dopes char(20) + Str(Numes,6). O padding FAZ
    * PARTE da chave - PADR() nas partes, NUNCA ALLTRIM (regra CLAUDE.md #42:
    * ALLTRIM nas partes internas quebra a busca em silencio - zero linhas,
    * sem erro). Transcrito de SIGMDEMP.btnConfirmar.Click / btnCarregar.Click:
    *   lcEdn = Padr(Emps,3) + Padr(Dopes,20) + Str(Numes,6)
    *==========================================================================
    PROTECTED FUNCTION MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        RETURN PADR(ALLTRIM(NVL(par_cEmps, "")), 3) + ;
               PADR(ALLTRIM(NVL(par_cDopes, "")), 20) + ;
               STR(NVL(par_nNumes, 0), 6)
    ENDFUNC

    *==========================================================================
    * CarregarMovimento - Localiza o movimento (SigMvCab) pela chave
    * posicional Emps+Dopes+Numes e devolve a Empresa de Destino ATUAL
    * (EmpDs), para o Form exibir em getEmpAnt. Transcrito de
    * SIGMDEMP.btnCarregar.Click:
    *   lcEdn = Padr(Emps,3)+Padr(Dopes,20)+Str(Numes,6)
    *   CursorQuery('SigMvCab','LocalMvCab','EmpDopNums',lcEdn,'EmpDs')
    *   If Not Used(LocalMvCab) Or Reccount(LocalMvCab) < 1 -> nao localizado
    * As validacoes de campo vazio e o SetFocus do legado continuam no Form
    * (UI) - aqui so a consulta e a chave calculada.
    *==========================================================================
    PROCEDURE CarregarMovimento(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        TRY
            THIS.this_cEmps       = LEFT(ALLTRIM(NVL(par_cEmps, "")), 3)
            THIS.this_cDopes      = LEFT(ALLTRIM(NVL(par_cDopes, "")), 20)
            THIS.this_nNumes      = NVL(par_nNumes, 0)
            THIS.this_cEmpDopNums = THIS.MontarChaveEmpDopNums(THIS.this_cEmps, THIS.this_cDopes, THIS.this_nNumes)

            loc_cSQL = "SELECT empds FROM SigMvCab WHERE empdopnums = " + ;
                       EscaparSQL(THIS.this_cEmpDopNums)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Movimento")

            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Movimento") > 0
                THIS.this_cEmpDsAnt = TratarNulo(cursor_4c_Movimento.empds, "")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "A Opera" + CHR(231) + CHR(227) + "o Informada N" + ;
                    CHR(227) + "o foi localizada!!!"
            ENDIF

            IF USED("cursor_4c_Movimento")
                USE IN cursor_4c_Movimento
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            IF USED("cursor_4c_Movimento")
                USE IN cursor_4c_Movimento
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Inserir - Transcricao INTEGRAL de SIGMDEMP.btnConfirmar.Click: atualiza
    * a Empresa de Destino do movimento (SigMvCab.EmpDs) E grava a linha de
    * log (SigMdEmp), como UMA UNICA operacao atomica.
    *
    * As DUAS gravacoes vao num LOTE UNICO de T-SQL (SET NOCOUNT ON + TRY/
    * CATCH + THROW), em vez de BEGIN TRANSACTION/COMMIT por SQLEXEC
    * separados: a conexao pode nascer com Transactions manual e
    * @@TRANCOUNT ja em 1, e nesse caso um "BEGIN TRANSACTION" enviado por
    * SQLEXEC apenas ANINHA - o COMMIT correspondente devolveria ao nivel
    * anterior sem efetivar nada, e um ROLLBACK sem nome desfaria a
    * transacao do RESTO da aplicacao na mesma conexao (mesmo padrao de
    * SigIdVfnBO.GravarConferencia).
    *
    * SigMdEmp eh tabela de log SOMENTE-INSERCAO (cada confirmacao gera uma
    * linha NOVA, nunca edita uma existente) - por isso o Form sempre chama
    * NovoRegistro() antes de Salvar(), que roteia para Inserir()
    * (BusinessBase.Salvar() -> this_lNovoRegistro). Atualizar() NAO eh
    * sobrescrito: o comportamento padrao herdado de BusinessBase ja eh o
    * correto, porque esta tela nunca edita uma linha de SigMdEmp existente.
    *==========================================================================
    PROCEDURE Inserir()
        LOCAL loc_cBatch, loc_cEmpDsAtu, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(NVL(THIS.this_cEmpDopNums, "")))
                THIS.this_cEmpDopNums = THIS.MontarChaveEmpDopNums(THIS.this_cEmps, THIS.this_cDopes, THIS.this_nNumes)
            ENDIF

            IF EMPTY(ALLTRIM(NVL(THIS.this_cPkChave, "")))
                THIS.this_cPkChave = LEFT(fUniqueIds(), 20)
            ENDIF

            IF EMPTY(ALLTRIM(NVL(THIS.this_cUsuars, "")))
                THIS.this_cUsuars = LEFT(ALLTRIM(IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "SISTEMA")), 10)
            ENDIF

            loc_cEmpDsAtu = LEFT(ALLTRIM(NVL(THIS.this_cEmpDsAtu, "")), 3)

            TEXT TO loc_cBatch TEXTMERGE NOSHOW
SET NOCOUNT ON;
DECLARE @nivel4c int = @@TRANCOUNT;
IF @nivel4c = 0 BEGIN TRANSACTION
ELSE SAVE TRANSACTION Mdemp4c;
BEGIN TRY
    UPDATE SigMvCab SET empds = <<EscaparSQL(loc_cEmpDsAtu)>> WHERE empdopnums = <<EscaparSQL(THIS.this_cEmpDopNums)>>;
    INSERT INTO SigMdEmp (pkchave, data, empdopnums, usuars, empdsant, empdsatu)
        VALUES (<<EscaparSQL(THIS.this_cPkChave)>>, GETDATE(), <<EscaparSQL(THIS.this_cEmpDopNums)>>, <<EscaparSQL(THIS.this_cUsuars)>>, <<EscaparSQL(LEFT(ALLTRIM(NVL(THIS.this_cEmpDsAnt, "")), 3))>>, <<EscaparSQL(loc_cEmpDsAtu)>>);
    IF @nivel4c = 0 COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @nivel4c = 0
    BEGIN
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    END
    ELSE
    BEGIN
        IF XACT_STATE() = 1 ROLLBACK TRANSACTION Mdemp4c;
    END;
    THROW;
END CATCH
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cBatch)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao gravar a altera" + CHR(231) + CHR(227) + "o de empresa de destino:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao gravar a altera" + CHR(231) + CHR(227) + "o de empresa de destino:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
