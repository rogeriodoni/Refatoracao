*============================================================================
* SigPrMluBO.prg - Business Object para Unificacao de Mala Direta (SIGPRMLU)
*
* Form OPERACIONAL (SIGPRMLU / FormSigPrMlu): lista as malas diretas
* cadastradas (SigMlItn, grid com checkbox de selecao), permite ao usuario
* marcar duas ou mais e "Processar" a unificacao delas numa mala NOVA:
*   - gera um codigo novo (equivalente a Substr(Sys(2015),3,10) do legado)
*   - duplica, deduplicando por chave logica (Desti+Ceps+Endes+Nums+Compls),
*     os registros de SigMlCab (Where Codigos = <malaSelecionada>) na mala
*     nova
*   - insere o cabecalho da mala nova em SigMlItn (Codigos/Descs/Ativos/
*     UsuIns/DatIns/NRegis/Espelhos/Unificas)
*
* this_cTabela/this_cCampoChave apontam para SigMlItn (cabecalho da mala,
* entidade listada na grade principal do form - equivalente ao
* AddCursor('SigMlItn', 'Codigos', 'crSigMlItn', ...) do Init legado).
* SigMlCab (registros/clientes dentro de cada mala, PK cidchaves) e
* manipulada em bloco durante o Processamento (Fase 2+), sem mapeamento
* propriedade-a-propriedade, pois o legado faz Select * / Scatter Memvar /
* Gather Memvar (copia integral do registro, nao campo a campo).
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*============================================================================

DEFINE CLASS SigPrMluBO AS BusinessBase

    *==========================================================================
    * Propriedades de registro - espelham as colunas de SigMlItn (docs/
    * schema.sql) efetivamente usadas pelo SIGPRMLU.scx (cabecalho da mala
    * direta exibido na grade e gravado ao final da unificacao). As demais
    * colunas de SigMlItn (filtros de geracao da mala: anivfs/cepfs/faixafs/
    * opsexs/etc.) pertencem ao cadastro de Mala Direta (outro form) e NAO
    * sao tocadas por SIGPRMLU - nao sao declaradas aqui.
    *==========================================================================
    this_cCodigos    = SPACE(10)  && SigMlItn.codigos  - char(10) NOT NULL (PK) - grdselecoes.Column2
    this_cDescs      = SPACE(30)  && SigMlItn.descs    - char(30) NOT NULL - grdselecoes.Column3 / nome da unificacao
    this_lAtivos     = .F.        && SigMlItn.ativos   - bit NOT NULL - sempre .T. na mala resultante da unificacao
    this_cUsuIns     = SPACE(10)  && SigMlItn.usuins   - char(10) NOT NULL - grdselecoes.Column4 (Usuar do legado)
    this_dDatIns     = {}         && SigMlItn.datins   - datetime NULL - grdselecoes.Column5 (DateTime() na gravacao)
    this_dDatAlts    = {}         && SigMlItn.datalts  - datetime NULL - nao gravado por este form (.NULL. no Insert legado)
    this_dUlts       = {}         && SigMlItn.ults     - datetime NULL - nao gravado por este form (.NULL. no Insert legado)
    this_dDtEnts     = {}         && SigMlItn.dtents   - datetime NULL - nao gravado por este form (.NULL. no Insert legado)
    this_nNRegis     = 0          && SigMlItn.nregis   - numeric(8,0) NOT NULL - grdselecoes.Column6 (Reccount da mala unificada)
    this_cEspelhos   = SPACE(8)   && SigMlItn.espelhos - char(8) NOT NULL - origem fixa 'SigPrMlu' (Insert legado)
    this_cUnificas   = ""         && SigMlItn.unificas - text NULL - lista "codigo1; codigo2; " das malas de origem

    *==========================================================================
    * Estado de processamento - nao sao colunas persistidas isoladamente;
    * controlam a unificacao (Processamento() legado) e espelham o estado da
    * tela (txt_4c_Nova/getNova e os resultados intermediarios do calculo)
    *==========================================================================
    this_cNomeUnificacao        = SPACE(20)  && cntNova.getNova.Value - MaxLength=20 no SCX legado
    this_cCodigoGerado          = SPACE(10)  && lcNew  - Substr(Sys(2015),3,10), codigo da mala resultante
    this_nTotalRegistrosOrigem  = 0          && lnTot  - soma de Reccount('crTmp') de cada mala selecionada
    this_cCodigosSelecionados   = ""         && lcUni  - "codigo1; codigo2; " das malas marcadas (SelImp = 1)
    this_nTotalMalasSelecionadas = 0         && Reccount('csMalasSelecionadas') - quantidade de malas marcadas

    *==========================================================================
    * Init - Inicializa o Business Object configurando a tabela/chave
    * primaria de referencia (SigMlItn/codigos - equivalente ao AddCursor(
    * 'SigMlItn', 'Codigos', 'crSigMlItn', ...) do Init legado, que define
    * qual entidade a grade principal do form lista e processa)
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado, loc_oErro
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMlItn"
            THIS.this_cCampoChave = "codigos"

            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - Mapeia as colunas do cursor (crSigMlItn, populado via
    * SQLEXEC/AddCursor equivalente) para as propriedades this_* deste BO.
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)

            THIS.this_cCodigos  = TratarNulo(codigos, "")
            THIS.this_cDescs    = TratarNulo(descs, "")
            IF VARTYPE(ativos) = "L"
                THIS.this_lAtivos = TratarNulo(ativos, .F.)
            ELSE
                THIS.this_lAtivos = (TratarNulo(ativos, 0) = 1)
            ENDIF
            THIS.this_cUsuIns   = TratarNulo(usuins, "")
            THIS.this_dDatIns   = TratarNulo(datins, {})
            THIS.this_dDatAlts  = TratarNulo(datalts, {})
            THIS.this_dUlts     = TratarNulo(ults, {})
            THIS.this_dDtEnts   = TratarNulo(dtents, {})
            THIS.this_nNRegis   = TratarNulo(nregis, 0)
            THIS.this_cEspelhos = TratarNulo(espelhos, "")
            THIS.this_cUnificas = TratarNulo(unificas, "")

            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Inserir - INSERT do cabecalho da mala direta unificada em SigMlItn
    * (equivalente ao "Insert Into crSigMlItn (Codigos, Descs, Ativos, UsuIns,
    * DatIns, DatAlts, Ults, DtEnts, NRegis, Espelhos, Unificas) Values (...)"
    * do Processamento legado).
    *
    * SigMlItn tem dezenas de colunas NOT NULL sem DEFAULT que pertencem aos
    * FILTROS de geracao de mala direta (cadastro de Mala Direta - outro form)
    * e NUNCA sao tocadas pelo SIGPRMLU. O legado grava o registro INTEIRO
    * (AddCursor sem query = Select * + Gather Memvar/TableUpdate), entao essas
    * colunas vao em branco/zero junto das que a tela de fato edita. A lista
    * abaixo vem do docs/schema.sql (regra #22 do CLAUDE.md - a lista de
    * colunas NOT NULL vem do SCHEMA, nunca do dump do legado).
    *==========================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro, loc_cIdChaves
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(THIS.this_cCodigos))
                THIS.this_cCodigoGerado = PADR(SUBSTR(SYS(2015), 3, 10), 10)
                THIS.this_cCodigos      = THIS.this_cCodigoGerado
            ENDIF

            IF EMPTY(ALLTRIM(THIS.this_cUsuIns))
                THIS.this_cUsuIns = gc_4c_UsuarioLogado
            ENDIF

            IF EMPTY(ALLTRIM(THIS.this_cEspelhos))
                THIS.this_cEspelhos = "SigPrMlu"
            ENDIF

            * Legado grava Ativos = .t. incondicionalmente na mala resultante
            THIS.this_lAtivos = .T.

            loc_cIdChaves = fUniqueIds()

            loc_cSQL = "INSERT INTO SigMlItn (" + ;
                "anivfs, anivis, ativos, cadas, cemps, cepfs, cepis, cidades, " + ;
                "ckanis, ckcads, ckceps, ckcids, ckemps, ckests, ckfnoms, cknomes, " + ;
                "ckprofs, ckrsocs, cksexs, ckults, codigos, datins, demps, descs, " + ;
                "destis, espelhos, ests, faixafs, faixais, nomes, nregis, opsexs, " + ;
                "optceps, optnrs, optults, profs, rsocs, usualts, usuins, ckclass, " + ;
                "cksituas, classifis, classifss, situas, ckregis, cksitua, opsitua, regifs, " + ;
                "regiis, situa, linhas, ckcivils, opanis, ckdtents, cklinhas, tabufs, " + ;
                "opcivis, bairs, ckbairs, estados, unificas, ckvends, vends, cidchaves, " + ;
                "ckidade, idadefs, idadeis, opidade, cparents, ckdtatus, opendes, cktlmk, " + ;
                "optlmk, ckncomp, ckultcom, ckpais, paises, ckmov, dopes, endigual, " + ;
                "valosf, valosi, ckconjuge, conjuge, ckpubls, cksegs, fpubls, codsegs" + ;
                ") VALUES (" + ;
                EscaparSQL("") + ", " + EscaparSQL("") + ", " + IIF(THIS.this_lAtivos, "1", "0") + ", " + ;
                    EscaparSQL("") + ", " + EscaparSQL("") + ", " + EscaparSQL("") + ", " + ;
                    EscaparSQL("") + ", " + EscaparSQL("") + ", " + ;
                "0, 0, 0, 0, 0, 0, 0, 0, " + ;
                "0, 0, 0, 0, " + ;
                    EscaparSQL(PADR(ALLTRIM(THIS.this_cCodigos), 10)) + ", " + ;
                    FormatarDataSQL(IIF(EMPTY(THIS.this_dDatIns), DATETIME(), THIS.this_dDatIns)) + ", " + ;
                    EscaparSQL("") + ", " + ;
                    EscaparSQL(PADR(ALLTRIM(THIS.this_cDescs), 30)) + ", " + ;
                "0, " + EscaparSQL(PADR(ALLTRIM(THIS.this_cEspelhos), 8)) + ", " + ;
                    EscaparSQL("") + ", " + EscaparSQL("") + ", " + EscaparSQL("") + ", " + EscaparSQL("") + ", " + ;
                    FormatarNumeroSQL(THIS.this_nNRegis, 0) + ", 0, " + ;
                "0, 0, 0, " + EscaparSQL("") + ", " + EscaparSQL("") + ", " + ;
                    EscaparSQL(PADR(ALLTRIM(gc_4c_UsuarioLogado), 10)) + ", " + ;
                    EscaparSQL(PADR(ALLTRIM(THIS.this_cUsuIns), 10)) + ", 0, " + ;
                "0, " + EscaparSQL("") + ", " + EscaparSQL("") + ", 0, 0, 0, 0, " + EscaparSQL("") + ", " + ;
                EscaparSQL("") + ", " + EscaparSQL("") + ", " + EscaparSQL("") + ", 0, 0, 0, 0, " + EscaparSQL("") + ", " + ;
                "0, " + EscaparSQL("") + ", 0, " + EscaparSQL("") + ", " + ;
                    EscaparSQL(NVL(THIS.this_cUnificas, "")) + ", 0, " + EscaparSQL("") + ", " + ;
                    EscaparSQL(LEFT(loc_cIdChaves, 20)) + ", " + ;
                "0, 0, 0, 0, " + EscaparSQL("") + ", 0, 0, 0, " + ;
                "0, 0, 0, 0, " + EscaparSQL("") + ", 0, " + EscaparSQL("") + ", 0, " + ;
                FormatarNumeroSQL(0, 2) + ", " + FormatarNumeroSQL(0, 2) + ", 0, " + EscaparSQL("") + ", 0, 0, " + ;
                    EscaparSQL("") + ", " + EscaparSQL("") + ;
                ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir mala direta unificada:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir mala direta unificada:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Atualizar - UPDATE do cabecalho da mala direta em SigMlItn (apenas as
    * colunas que este form mantem - as demais colunas NOT NULL de SigMlItn
    * pertencem ao cadastro de Mala Direta e nao sao alteradas aqui)
    *==========================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(THIS.this_cCodigos))
                MsgAviso("C" + CHR(243) + "digo n" + CHR(227) + "o definido para atualiza" + ;
                    CHR(231) + CHR(227) + "o", "SigPrMluBO.Atualizar")
            ELSE
                loc_cSQL = "UPDATE SigMlItn SET " + ;
                    "descs = "    + EscaparSQL(PADR(ALLTRIM(THIS.this_cDescs), 30)) + ", " + ;
                    "ativos = "   + IIF(THIS.this_lAtivos, "1", "0") + ", " + ;
                    "nregis = "   + FormatarNumeroSQL(THIS.this_nNRegis, 0) + ", " + ;
                    "unificas = " + EscaparSQL(NVL(THIS.this_cUnificas, "")) + ", " + ;
                    "usualts = "  + EscaparSQL(PADR(ALLTRIM(gc_4c_UsuarioLogado), 10)) + ", " + ;
                    "datalts = GETDATE() " + ;
                    "WHERE codigos = " + EscaparSQL(PADR(ALLTRIM(THIS.this_cCodigos), 10))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("UPDATE")
                    loc_lSucesso = .T.
                ELSE
                    MsgErro("Erro ao atualizar mala direta:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar mala direta:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * LimparDados - Zera as properties deste BO. Sobrescreve o stub da
    * BusinessBase (que limpa apenas this_cMensagemErro) porque este form NAO
    * eh modal-por-registro como o legado: ele fica aberto e o usuario pode
    * fazer uma unificacao depois da outra. Sem o reset, o estado da anterior
    * (nome, codigo gerado, totais e a lista de malas de origem) sobrevive na
    * instancia e qualquer caminho que deixe de reatribuir uma dessas
    * properties gravaria o valor da unificacao PASSADA - o mesmo risco de
    * ciclo de vida da regra #32 do CLAUDE.md.
    *
    * PUBLIC (sem modificador) obrigatoriamente: LimparDados eh PUBLIC na
    * BusinessBase, o Form a chama de fora em LimparCampos, e VFP9 nao permite
    * REDUZIR o escopo sem quebrar o chamador (regra #51).
    *==========================================================================
    PROCEDURE LimparDados()
        DODEFAULT()

        *-- Colunas de SigMlItn mantidas por este form
        THIS.this_cCodigos  = SPACE(10)
        THIS.this_cDescs    = SPACE(30)
        THIS.this_lAtivos   = .F.
        THIS.this_cUsuIns   = SPACE(10)
        THIS.this_dDatIns   = {}
        THIS.this_dDatAlts  = {}
        THIS.this_dUlts     = {}
        THIS.this_dDtEnts   = {}
        THIS.this_nNRegis   = 0
        THIS.this_cEspelhos = SPACE(8)
        THIS.this_cUnificas = ""

        *-- Estado de processamento (espelho da tela e resultados do calculo)
        THIS.this_cNomeUnificacao          = SPACE(20)
        THIS.this_cCodigoGerado            = SPACE(10)
        THIS.this_nTotalRegistrosOrigem    = 0
        THIS.this_cCodigosSelecionados     = ""
        THIS.this_nTotalMalasSelecionadas  = 0

        RETURN .T.
    ENDPROC

    *==========================================================================
    * BuscarMalas - Init/MontaGrades legado: "Select 0 as SelImp, * From
    * SigMlItn" -> cursor_4c_Itn (grade de selecao do form)
    *==========================================================================
    PROCEDURE BuscarMalas()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF USED("cursor_4c_Itn")
                USE IN cursor_4c_Itn
            ENDIF
            IF SQLEXEC(gnConnHandle, "SELECT 0 AS SelImp, * FROM SigMlItn", "cursor_4c_Itn") > 0
                *-- indices da ordenacao por cabecalho (MontaGrades legado)
                SELECT cursor_4c_Itn
                INDEX ON Codigos TAG Codigos
                INDEX ON Descs   TAG Descs
                INDEX ON UsuIns  TAG UsuIns
                INDEX ON DatIns  TAG DatIns
                SET ORDER TO Codigos
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao carregar as malas diretas:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "SigPrMluBO.BuscarMalas")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ProcessarUnificacao - transcricao do Processamento legado:
    *   1. copia os registros de SigMlCab de cada mala marcada (SelImp = 1)
    *   2. deduplica pela ChaveUnica = Upper(StrTran(Desti+Ceps+Endes+Nums+Compls,' ',''))
    *      mantendo a PRIMEIRA ocorrencia (mesma ordem do legado)
    *   3. grava os registros na mala nova (Codigos = Substr(Sys(2015),3,10),
    *      cIdChaves = fUniqueIds()) e o cabecalho em SigMlItn - tudo numa transacao
    *   4. mensagem final com os mesmos totais do legado
    *==========================================================================
    PROCEDURE ProcessarUnificacao(par_cNome)
        LOCAL loc_lOk, loc_oErro, loc_nModoAnt, loc_lAbriu, loc_cNovo, loc_nTot, loc_cUni
        LOCAL loc_cCampos, loc_cCod, loc_nMalas, loc_nUnicos
        loc_lOk    = .F.
        loc_lAbriu = .F.
        loc_nTot   = 0
        loc_cUni   = ""
        loc_nModoAnt = SQLGETPROP(gnConnHandle, "Transactions")
        loc_cCampos = "a.Cidchaves, a.IClis, a.Codigos, a.Bairs, a.Ceps, a.Compls, a.Estas, a.Faxs, a.Grupos, " + ;
            "a.Mes, a.Nums, a.Rclis, a.Tel1S, a.Tel2S, a.Cidas, a.Endes, a.Nascs, a.Profiss, a.Sexos, " + ;
            "a.Ultcomps, a.Aptos, a.Opdest, a.Desti, a.Opini, a.Dtncons, a.Conjuges, " + ;
            "a.Dtcasas, a.Situas, a.Dataincs, a.Opani, a.Quebras, a.Cpfs"
        TRY
            loc_cNovo = PADR(SUBSTR(SYS(2015), 3, 10), 10)

            SELECT Codigos FROM cursor_4c_Itn WHERE SelImp = 1 INTO CURSOR cursor_4c_MalasSel
            loc_nMalas = RECCOUNT("cursor_4c_MalasSel")

            IF USED("cursor_4c_MalaDup")
                USE IN cursor_4c_MalaDup
            ENDIF
            loc_lOk = .T.
            SELECT cursor_4c_MalasSel
            SCAN WHILE loc_lOk
                loc_cCod = cursor_4c_MalasSel.Codigos
                loc_cUni = loc_cUni + loc_cCod + "; "
                loc_lOk = SQLEXEC(gnConnHandle, "SELECT " + loc_cCampos + " FROM SigMlCab a WHERE a.Codigos = " + ;
                    EscaparSQL(loc_cCod) + " ORDER BY " + loc_cCampos, "cursor_4c_MalaTmp") > 0
                IF loc_lOk
                    loc_nTot = loc_nTot + RECCOUNT("cursor_4c_MalaTmp")
                    IF !USED("cursor_4c_MalaDup")
                        SELECT * FROM cursor_4c_MalaTmp WHERE .F. INTO CURSOR cursor_4c_MalaDup READWRITE
                    ENDIF
                    SELECT cursor_4c_MalaDup
                    APPEND FROM DBF("cursor_4c_MalaTmp")
                    USE IN cursor_4c_MalaTmp
                ENDIF
                SELECT cursor_4c_MalasSel
            ENDSCAN

            IF loc_lOk AND USED("cursor_4c_MalaDup")
                *-- deduplica mantendo a primeira ocorrencia (Seek/Insert do legado)
                SELECT PADR(UPPER(STRTRAN(NVL(a.Desti, "") + NVL(a.Ceps, "") + NVL(a.Endes, "") + ;
                    NVL(a.Nums, "") + NVL(a.Compls, ""), " ", "")), 200) AS ChaveUnica, a.* ;
                    FROM cursor_4c_MalaDup a INTO CURSOR cursor_4c_MalaUni1
                SELECT * FROM cursor_4c_MalaUni1 WHERE .F. INTO CURSOR cursor_4c_MalaUni READWRITE
                INDEX ON ChaveUnica TAG idxmalauni
                SELECT cursor_4c_MalaUni1
                SCAN
                    SCATTER MEMVAR MEMO
                    IF !SEEK(cursor_4c_MalaUni1.ChaveUnica, "cursor_4c_MalaUni", "idxmalauni")
                        INSERT INTO cursor_4c_MalaUni FROM MEMVAR
                    ENDIF
                ENDSCAN
                loc_nUnicos = RECCOUNT("cursor_4c_MalaUni")

                SQLSETPROP(gnConnHandle, "Transactions", 2)
                loc_lAbriu = .T.
                SELECT cursor_4c_MalaUni
                SCAN WHILE loc_lOk
                    loc_lOk = SQLEXEC(gnConnHandle, THIS.MontarInsertMalaCab(loc_cNovo)) > 0
                    IF !loc_lOk
                        MsgErro("Erro ao gravar a mala unificada:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                    ENDIF
                ENDSCAN
                IF loc_lOk
                    THIS.LimparDados()
                    THIS.this_cCodigos  = loc_cNovo
                    THIS.this_cDescs    = PADR(ALLTRIM(par_cNome), 30)
                    THIS.this_cUsuIns   = gc_4c_UsuarioLogado
                    THIS.this_dDatIns   = DATETIME()
                    THIS.this_nNRegis   = loc_nUnicos
                    THIS.this_cEspelhos = "SigPrMlu"
                    THIS.this_cUnificas = loc_cUni
                    loc_lOk = THIS.Inserir()
                ENDIF
                IF loc_lOk
                    loc_lOk = SQLCOMMIT(gnConnHandle) > 0
                ENDIF
                IF !loc_lOk
                    SQLROLLBACK(gnConnHandle)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            IF loc_lAbriu
                SQLROLLBACK(gnConnHandle)
            ENDIF
            loc_lOk = .F.
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "SigPrMluBO.ProcessarUnificacao")
        ENDTRY
        IF loc_lAbriu
            SQLSETPROP(gnConnHandle, "Transactions", loc_nModoAnt)
        ENDIF
        IF loc_lOk
            MsgInfo("Unifica" + CHR(231) + CHR(227) + "o " + CHR(34) + ALLTRIM(par_cNome) + CHR(34) + " Conclu" + CHR(237) + "da!!! " + CHR(13) + ;
                "Foram Selecionados " + ALLTRIM(STR(loc_nUnicos)) + " Registros," + CHR(13) + ;
                "Retirados de " + ALLTRIM(STR(loc_nMalas)) + " Malas Diretas," + CHR(13) + ;
                "Que Continham Um Total de " + ALLTRIM(STR(loc_nTot)) + " Registros.", "")
            THIS.BuscarMalas()
        ENDIF
        IF USED("cursor_4c_MalasSel")
            USE IN cursor_4c_MalasSel
        ENDIF
        IF USED("cursor_4c_MalaDup")
            USE IN cursor_4c_MalaDup
        ENDIF
        IF USED("cursor_4c_MalaUni1")
            USE IN cursor_4c_MalaUni1
        ENDIF
        IF USED("cursor_4c_MalaUni")
            USE IN cursor_4c_MalaUni
        ENDIF
        RETURN loc_lOk
    ENDPROC

    *-- INSERT de UM registro de cursor_4c_MalaUni (posicionado) na mala nova.
    *-- Grava o registro inteiro como o legado (Gather no crSigMlCab = Select *):
    *-- os campos copiados + DesDtCom/TelDtCom (NOT NULL) em branco.
    PROTECTED FUNCTION MontarInsertMalaCab(par_cNovo)
        LOCAL loc_cSQL, loc_cVal, loc_nI, loc_aCampos[1], loc_nCampos, loc_cNome
        loc_cSQL = ""
        loc_cVal = ""
        loc_nCampos = AFIELDS(loc_aCampos, "cursor_4c_MalaUni")
        FOR loc_nI = 1 TO loc_nCampos
            loc_cNome = LOWER(loc_aCampos[loc_nI, 1])
            IF INLIST(loc_cNome, "chaveunica", "cidchaves", "codigos")
                LOOP
            ENDIF
            loc_cSQL = loc_cSQL + loc_cNome + ", "
            loc_cVal = loc_cVal + THIS.ValorSQL(EVALUATE("cursor_4c_MalaUni." + loc_cNome)) + ", "
        ENDFOR
        RETURN "INSERT INTO SigMlCab (" + loc_cSQL + "cidchaves, codigos, desdtcom, teldtcom) VALUES (" + ;
            loc_cVal + EscaparSQL(fUniqueIds()) + ", " + EscaparSQL(par_cNovo) + ", '', '')"
    ENDFUNC

    *-- valor VFP -> literal SQL (preserva NULL)
    PROTECTED FUNCTION ValorSQL(par_uValor)
        LOCAL loc_cRet
        DO CASE
            CASE ISNULL(par_uValor)
                loc_cRet = "NULL"
            CASE INLIST(VARTYPE(par_uValor), "C", "M")
                loc_cRet = EscaparSQL(RTRIM(par_uValor))
            CASE INLIST(VARTYPE(par_uValor), "D", "T")
                loc_cRet = FormatarDataSQL(par_uValor)
            CASE VARTYPE(par_uValor) = "L"
                loc_cRet = IIF(par_uValor, "1", "0")
            CASE INLIST(VARTYPE(par_uValor), "N", "Y")
                loc_cRet = FormatarNumeroSQL(par_uValor, 4)
            OTHERWISE
                loc_cRet = "NULL"
        ENDCASE
        RETURN loc_cRet
    ENDFUNC

    *==========================================================================
    * ObterChavePrimaria - Retorna o codigo (char(10), PK de SigMlItn) do
    * registro atual
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCodigos)
    ENDPROC

ENDDEFINE
