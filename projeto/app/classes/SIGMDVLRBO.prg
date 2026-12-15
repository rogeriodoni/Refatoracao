*====================================================================
* SIGMDVLRBO.prg
*
* Business Object: Muda Valor
* Form legado de origem: SIGMDSTS (SIGMDVLR.SCX)
* Herda de: BusinessBase
*
* Tabela principal (log da alteracao): SigMdVlr
*   cidchaves  char(20)      NOT NULL  (PK)
*   data       datetime      NULL
*   empdopnums char(29)      NOT NULL
*   motivo     char(20)      NOT NULL
*   usuars     char(10)      NOT NULL
*   valorant   numeric(11,2) NOT NULL
*   valornew   numeric(11,2) NOT NULL
*
* Tabelas alteradas pelo processamento (btnConfirmar.Click do legado):
*   SigMvCab.valos  / SigMvItp.totas / SigMvPar.valos
*
* Tabela de parametros lida no Init: SigCdPam.opconsljs char(20)
*   (operacao padrao que o legado carrega em getDopes)
*
* BO completo: propriedades, Init(), MontarChaveEmpDopNums(),
* ObterChavePrimaria(), CarregarDoCursor(), Inserir() e Atualizar().
*====================================================================

DEFINE CLASS SIGMDVLRBO AS BusinessBase

    *----------------------------------------------------------------
    * Colunas da tabela SigMdVlr
    * Os nomes das propriedades espelham os nomes REAIS das colunas
    * (inclusive o sufixo "s"), para evitar divergencia Form x BO.
    *----------------------------------------------------------------

    *-- cidchaves char(20) NOT NULL - PK gerada por fUniqueIds()
    this_cCidChaves  = ""

    *-- empdopnums char(29) NOT NULL - chave POSICIONAL da movimentacao
    *-- Montada por THIS.MontarChaveEmpDopNums(): emps(3) + dopes(20) + numes(6)
    this_cEmpDopNums = ""

    *-- motivo char(20) NOT NULL - item escolhido no ComboBox cmbMotivos
    *-- Legado: RowSource "ORCAMENTO,DESC. FUNCIONARIO,RETORNO,GARANTIA,DESISTENCIA"
    *-- (o 1o item leva cedilha: ORCAMENTO -> "OR" + CHR(199) + "AMENTO")
    this_cMotivo     = ""

    *-- usuars char(10) NOT NULL - usuario logado (gc_4c_UsuarioLogado)
    this_cUsuars     = ""

    *-- valorant numeric(11,2) NOT NULL - valor ATUAL lido de SigMvCab.valos
    this_nValorAnt   = 0

    *-- valornew numeric(11,2) NOT NULL - valor NOVO digitado pelo usuario
    this_nValorNew   = 0

    *-- data datetime NULL - momento da alteracao (legado: _pData = Datetime())
    *-- O tipo DATETIME eh fixado no Init(); ver comentario naquele metodo.
    this_dData       = {}

    *----------------------------------------------------------------
    * Componentes da chave posicional (colunas de SigMvCab)
    * Nao sao colunas de SigMdVlr: existem para montar empdopnums e
    * para os UPDATE em SigMvCab / SigMvItp / SigMvPar.
    *----------------------------------------------------------------

    *-- SigMvCab.emps char(3) - codigo da empresa (getEmps)
    this_cEmps       = ""

    *-- SigMvCab.dopes char(20) - descricao/codigo da operacao (getDopes)
    this_cDopes      = ""

    *-- SigMvCab.numes numeric(6,0) - numero da movimentacao (getNumes)
    this_nNumes      = 0

    *----------------------------------------------------------------
    * Parametros do sistema
    *----------------------------------------------------------------

    *-- SigCdPam.opconsljs char(20) - operacao padrao exibida em getDopes
    *-- Legado: .poDataMgr.CursorQuery([SigCdPam],[crSigCdPam])
    *--         .getDopes.Value = crSigCdPam.opConsLJs
    this_cOpConsLJs  = ""

    *====================================================================
    * Init - Configura tabela, campo chave e estado inicial
    *
    * DODEFAULT() vem PRIMEIRO (BusinessBase.Init zera os flags de edicao);
    * o RETURN fica FORA do TRY/CATCH (regra #1 do CLAUDE.md).
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            DODEFAULT()

            THIS.this_cTabela     = "SigMdVlr"
            THIS.this_cCampoChave = "cidchaves"

            *-- Fixa o TIPO de this_dData como DATETIME desde a criacao do BO.
            *-- A coluna data eh datetime e o legado grava Datetime(); declarar
            *-- a propriedade com {} a deixaria DATE, e DATE x DATETIME no mesmo
            *-- campo eh a origem do erro 11 descrito na regra #16 do CLAUDE.md.
            *-- O valor definitivo eh reatribuido no momento do processamento.
            THIS.this_dData = DATETIME()

            *-- Usuario logado: o legado usa a PUBLIC Usuar do framework Fortyus
            IF TYPE("gc_4c_UsuarioLogado") = "C"
                THIS.this_cUsuars = ALLTRIM(gc_4c_UsuarioLogado)
            ENDIF

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            MostrarErro(loc_oErro, "SIGMDVLRBO.Init")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * MontarChaveEmpDopNums - Monta a chave POSICIONAL empdopnums
    *
    * Legado (btnConfirmar.Click e btnCarregar.Click):
    *   lcEdn = Padr(getEmps.Value, 3) + Padr(getDopes.Value, 20) + ;
    *           Str(getNumes.Value, 6)
    *
    * A chave eh POSICIONAL: 3 + 20 + 6 = 29 = a largura de empdopnums
    * char(29). O padding FAZ PARTE da chave - usar ALLTRIM nas partes
    * encurta a chave, o WHERE nao casa e o SELECT devolve ZERO linhas
    * SEM erro nenhum (regra #42 do CLAUDE.md). Por isso o PADR eh
    * explicito aqui e nao se confia no padding que o cursor trouxer.
    *
    * Os parametros sao opcionais: omitidos, valem as propriedades do BO.
    * REUSAR este metodo em todo WHERE/UPDATE por empdopnums - nao
    * remontar a chave no corpo de outro metodo.
    *====================================================================
    FUNCTION MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cEmps, loc_cDopes, loc_nNumes

        loc_cEmps  = IIF(VARTYPE(par_cEmps)  = "C", par_cEmps,  THIS.this_cEmps)
        loc_cDopes = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, THIS.this_cDopes)
        loc_nNumes = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, THIS.this_nNumes)

        RETURN PADR(loc_cEmps, 3) + PADR(loc_cDopes, 20) + STR(loc_nNumes, 6)
    ENDFUNC

    *====================================================================
    * ObterChavePrimaria - Chave primaria do registro, para a auditoria
    * PROTECTED porque a base tambem declara assim (regra #51): quem
    * chama eh RegistrarAuditoria, nunca o formulario.
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega as propriedades a partir do registro
    * corrente de crSigMdVlr (ou de outro alias que tenha as mesmas
    * colunas). REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar
    * os campos - campo NAO eh sintaxe valida em VFP9.
    *
    * Todas as colunas de SigMdVlr sao NOT NULL exceto "data" - por isso
    * so "data" usa um default proprio (DATETIME() ao inves de "C"/"N"
    * literal, que so vale como default de verdade quando o valor vem
    * nulo - regra: 2o argumento de TratarNulo() eh VALOR, nao tipo).
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF VARTYPE(par_cAliasCursor) = "C" AND !EMPTY(par_cAliasCursor) AND USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                THIS.this_cCidChaves  = TratarNulo(cidchaves,  "")
                THIS.this_cEmpDopNums = TratarNulo(empdopnums, "")
                THIS.this_cMotivo     = TratarNulo(motivo,     "")
                THIS.this_cUsuars     = TratarNulo(usuars,     "")
                THIS.this_nValorAnt   = TratarNulo(valorant,   0)
                THIS.this_nValorNew   = TratarNulo(valornew,   0)
                THIS.this_dData       = IIF(ISNULL(data), DATETIME(), data)

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MostrarErro(loc_oErro, "SIGMDVLRBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Grava o registro de log da alteracao em SigMdVlr
    * (equivalente ao "Select crSigMdVlr / Append Blank / Replace ... /
    * Update('crSigMdVlr')" do btnConfirmar.Click legado).
    *
    * CidChaves eh gerado aqui por fUniqueIds() quando ainda nao foi
    * atribuido - igual ao legado (regra #22: PK Fortyus NUNCA fica
    * vazia, senao o proximo INSERT colide no indice unico). EmpDopNums
    * eh remontado por MontarChaveEmpDopNums() quando ausente, para
    * reusar sempre o mesmo PADR (regra #42).
    *
    * Metodo PUBLIC de proposito (regra #51): este eh um form OPERACIONAL
    * e o botao Processar chama Inserir() direto, sem passar por
    * Salvar()/NovoRegistro().
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso

        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidChaves)
                THIS.this_cCidChaves = fUniqueIds()
            ENDIF

            IF EMPTY(THIS.this_cEmpDopNums)
                THIS.this_cEmpDopNums = THIS.MontarChaveEmpDopNums()
            ENDIF

            IF EMPTY(ALLTRIM(NVL(THIS.this_cUsuars, ""))) AND TYPE("gc_4c_UsuarioLogado") = "C"
                THIS.this_cUsuars = ALLTRIM(gc_4c_UsuarioLogado)
            ENDIF

            IF EMPTY(THIS.this_dData)
                THIS.this_dData = DATETIME()
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigMdVlr (cidchaves, empdopnums, motivo, usuars, valorant, valornew, data)
                VALUES (
                    <<EscaparSQL(THIS.this_cCidChaves)>>,
                    <<EscaparSQL(THIS.this_cEmpDopNums)>>,
                    <<EscaparSQL(THIS.this_cMotivo)>>,
                    <<EscaparSQL(THIS.this_cUsuars)>>,
                    <<FormatarNumeroSQL(THIS.this_nValorAnt, 2)>>,
                    <<FormatarNumeroSQL(THIS.this_nValorNew, 2)>>,
                    <<FormatarDataSQL(THIS.this_dData)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao gravar o log de altera" + CHR(231) + CHR(227) + "o de valor:" + CHR(13) + CapturarErroSQL()
                MostrarErro(THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro ao inserir: " + loc_oErro.Message
            MostrarErro(loc_oErro, "SIGMDVLRBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza o registro de log ja gravado em SigMdVlr.
    *
    * O legado NUNCA atualiza SigMdVlr (cada alteracao gera um Append
    * Blank novo - a tabela eh so log), mas o metodo precisa existir com
    * logica real: BusinessBase.Salvar() chama Atualizar() sempre que
    * this_lNovoRegistro = .F., e o contrato da camada BO nao pode ficar
    * com o stub da base (que so devolve .F.).
    *
    * NUNCA RETURN dentro de TRY/CATCH (regra #1): a falta de chave usa
    * flag + IF para pular o bloco, com RETURN unico no fim do metodo.
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_lProsseguir

        loc_lSucesso    = .F.
        loc_lProsseguir = !EMPTY(THIS.this_cCidChaves)

        IF !loc_lProsseguir
            THIS.this_cMensagemErro = "Registro sem chave (cidchaves) para atualizar."
        ENDIF

        IF loc_lProsseguir
            TRY
                IF EMPTY(THIS.this_cEmpDopNums)
                    THIS.this_cEmpDopNums = THIS.MontarChaveEmpDopNums()
                ENDIF

                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    UPDATE SigMdVlr
                    SET empdopnums = <<EscaparSQL(THIS.this_cEmpDopNums)>>,
                        motivo     = <<EscaparSQL(THIS.this_cMotivo)>>,
                        usuars     = <<EscaparSQL(THIS.this_cUsuars)>>,
                        valorant   = <<FormatarNumeroSQL(THIS.this_nValorAnt, 2)>>,
                        valornew   = <<FormatarNumeroSQL(THIS.this_nValorNew, 2)>>,
                        data       = <<FormatarDataSQL(THIS.this_dData)>>
                    WHERE cidchaves = <<EscaparSQL(THIS.this_cCidChaves)>>
                ENDTEXT

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("UPDATE")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Erro ao atualizar o log de altera" + CHR(231) + CHR(227) + "o de valor:" + CHR(13) + CapturarErroSQL()
                    MostrarErro(THIS.this_cMensagemErro, "Erro SQL")
                ENDIF

            CATCH TO loc_oErro
                THIS.this_cMensagemErro = "Erro ao atualizar: " + loc_oErro.Message
                MostrarErro(loc_oErro, "SIGMDVLRBO.Atualizar")
            ENDTRY
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
