*====================================================================
* SigMdMllBO.prg
*
* Business Object para Selecao Manual de Mailing
* Tabela: SigMlItn (cabecalho/criterios da selecao de mailing)
* Herda de: BusinessBase
*
* NOTA: A tabela SigMlItn tem ~90 colunas NOT NULL que nao sao
* expostas na tela deste form (sao criterios de selecao automatica
* de outro fluxo). O legado grava o registro INTEIRO via AddCursor
* (SELECT * + Update do cursor), entao essas colunas sempre foram
* persistidas com os valores BLANK do APPEND BLANK. Inserir() replica
* isso explicitamente (regra CLAUDE.md #22), senao o INSERT inteiro
* eh rejeitado pelo SQL Server (coluna NOT NULL sem valor).
*====================================================================

DEFINE CLASS SigMdMllBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigMlItn)
    this_cCodigo             = ""    && codigos char(10) - PK
    this_cDescricao          = ""    && descs char(30)
    this_lAtivo              = .F.   && ativos bit
    this_cUsuarioInsercao    = ""    && usuins char(10)
    this_dDataInsercao       = {}    && datins datetime
    this_cUsuarioAlteracao   = ""    && usualts char(10)
    this_dDataAlteracao      = {}    && datalts datetime
    this_dUltimaAtualizacao  = {}    && ults datetime
    this_dDataEntrada        = {}    && dtents datetime
    this_cUnificado          = ""    && unificas text
    this_cEspelho            = ""    && espelhos char(8)
    this_nNumeroRegistros    = 0     && nregis numeric(8,0)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMlItn"
            THIS.this_cCampoChave = "codigos"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigMdMllBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCodigo)
    ENDPROC

    *====================================================================
    * Buscar - Popula cursor_4c_Dados para a grade da pagina Lista.
    *
    * SEM este override o BO caía no BusinessBase.Buscar(), que usa
    * this_oDataAccess - e esse objeto so eh criado quando o nome da
    * tabela chega como PARAMETRO de BusinessBase.Init(pcTabela). Como
    * o Init daqui chama DODEFAULT() sem argumento e so depois atribui
    * this_cTabela (padrao de todos os BOs do projeto), o DataAccess
    * fica .NULL. e Buscar devolvia SEMPRE .F. com "Objeto de acesso a
    * dados nao inicializado". Resultado: CarregarLista() saía pelo
    * ramo de falha ANTES de ligar a grade, e a pagina Lista aparecia
    * como uma caixa branca sem nem os titulos das colunas (erro416).
    *
    * Colunas e ordem transcritas do Init legado (regra #35b):
    *   .AddCursor('SigMlItn', 'Codigos', 'crSigMlItn', '', Grade)
    *   .pColuna('Codigos','','','Codigo',       080, .t.)
    *   .pColuna('Descs',  '','','Descricao',    220, .t.)
    *   .pColuna('UsuIns', '','','Usuario',      080, .f.)
    *   .pColuna('DatIns', '','','Data Entrada', 080, .f.)
    *   .pColuna('nRegis', '','','No Registros', 080, .f.)
    * O AddCursor nao recebe query: o legado lista a tabela INTEIRA,
    * sem WHERE, ordenada pelo campo-chave do 2o argumento (Codigos).
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                IF !USED("cursor_4c_Dados")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Dados ;
                        (codigos C(10), descs C(30), ativos L, usuins C(10), ;
                         datins T, usualts C(10), datalts T, ults T, ;
                         dtents T, unificas M, espelhos C(8), nregis N(8, 0))
                    SET NULL OFF
                ENDIF
                loc_lSucesso = .T.
            ELSE
                *-- A grade exibe 5 colunas, mas o cursor precisa das 12 que
                *-- CarregarDoCursor() le - Alterar/Visualizar/Excluir chamam
                *-- CarregarDoCursor("cursor_4c_Dados") e um campo ausente
                *-- estoura "Variable 'X' is not found" em runtime. No legado
                *-- o AddCursor sem query traz a tabela inteira (SELECT *).
                loc_cSQL = "SELECT codigos, descs, ativos, usuins, datins," + ;
                    " usualts, datalts, ults, dtents, unificas, espelhos, nregis" + ;
                    " FROM SigMlItn"

                IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
                    loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
                ENDIF

                loc_cSQL = loc_cSQL + " ORDER BY codigos"

                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF

                SET NULL ON
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
                SET NULL OFF

                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao buscar crit" + CHR(233) + "rios de mailing:" + ;
                        CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao buscar:" + CHR(13) + loException.Message, ;
                "SigMdMllBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cCodigo            = TratarNulo(codigos, "")
                THIS.this_cDescricao         = TratarNulo(descs,   "")
                THIS.this_lAtivo             = ConverterParaLogico(ativos)
                THIS.this_cUsuarioInsercao   = TratarNulo(usuins,  "")
                THIS.this_dDataInsercao      = TratarNulo(datins,  {})
                THIS.this_cUsuarioAlteracao  = TratarNulo(usualts, "")
                THIS.this_dDataAlteracao     = TratarNulo(datalts, {})
                THIS.this_dUltimaAtualizacao = TratarNulo(ults,    {})
                THIS.this_dDataEntrada       = TratarNulo(dtents,  {})
                THIS.this_cUnificado         = TratarNulo(unificas, "")
                THIS.this_cEspelho           = TratarNulo(espelhos, "")
                THIS.this_nNumeroRegistros   = TratarNulo(nregis,   0)
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigMdMllBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigMlItn
    *
    * Cobre TODA coluna NOT NULL da tabela (regra #22): as colunas sem
    * property no BO sao criterios de selecao automatica que este form
    * nao expoe - recebem o mesmo valor BLANK que o legado gravava via
    * AddCursor/Append Blank. cidchaves (NOT NULL, nao-PK) recebe
    * fUniqueIds() porque o legado usa esse padrao para colunas-chave
    * Fortyus sem valor de tela (nunca string vazia, senao colide).
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigMlItn (
                    codigos, descs, ativos, usuins, datins, usualts, datalts, ults, dtents, unificas,
                    espelhos, nregis, anivfs, anivis, cadas, cemps, cepfs, cepis, cidades, ckanis,
                    ckcads, ckceps, ckcids, ckemps, ckests, ckfnoms, cknomes, ckprofs, ckrsocs, cksexs,
                    ckults, demps, destis, ests, faixafs, faixais, nomes, opsexs, optceps, optnrs,
                    optults, profs, rsocs, ckclass, cksituas, classifis, classifss, situas, ckregis, cksitua,
                    opsitua, regifs, regiis, situa, linhas, ckcivils, opanis, ckdtents, cklinhas, tabufs,
                    opcivis, bairs, ckbairs, estados, ckvends, vends, cidchaves, ckidade, idadefs, idadeis,
                    opidade, cparents, ckdtatus, opendes, cktlmk, optlmk, ckncomp, ckultcom, ckpais, paises,
                    ckmov, dopes, endigual, valosf, valosi, ckconjuge, conjuge, ckpubls, cksegs, fpubls,
                    codsegs
                )
                VALUES (
                    <<EscaparSQL(THIS.this_cCodigo)>>, <<EscaparSQL(THIS.this_cDescricao)>>, <<IIF(THIS.this_lAtivo, 1, 0)>>, <<EscaparSQL(THIS.this_cUsuarioInsercao)>>, <<FormatarDataSQL(THIS.this_dDataInsercao)>>, <<EscaparSQL(THIS.this_cUsuarioAlteracao)>>, <<FormatarDataSQL(THIS.this_dDataAlteracao)>>, <<FormatarDataSQL(THIS.this_dUltimaAtualizacao)>>, <<FormatarDataSQL(THIS.this_dDataEntrada)>>, <<IIF(EMPTY(THIS.this_cUnificado), "NULL", EscaparSQL(THIS.this_cUnificado))>>,
                    <<EscaparSQL(THIS.this_cEspelho)>>, <<FormatarNumeroSQL(THIS.this_nNumeroRegistros, 0)>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0,
                    0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
                    0, <<EscaparSQL("")>>, 0, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0, 0, 0,
                    0, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0, 0, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0, 0, 0,
                    0, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, <<EscaparSQL("")>>, 0, 0, 0, 0, <<EscaparSQL("")>>,
                    0, <<EscaparSQL("")>>, 0, <<EscaparSQL("")>>, 0, <<EscaparSQL("")>>, <<EscaparSQL(fUniqueIds())>>, 0, 0, 0,
                    0, <<EscaparSQL("")>>, 0, 0, 0, 0, 0, 0, 0, <<EscaparSQL("")>>,
                    0, <<EscaparSQL("")>>, 0, <<FormatarNumeroSQL(0, 2)>>, <<FormatarNumeroSQL(0, 2)>>, 0, <<EscaparSQL("")>>, 0, 0, <<EscaparSQL("")>>,
                    <<EscaparSQL("")>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir sele" + CHR(231) + CHR(227) + "o de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigMdMllBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigMlItn
    *
    * Atualiza apenas as colunas editaveis por este form (as mesmas que
    * tem property no BO). codigos (PK), usuins e datins sao definidos
    * so na insercao e nunca retocados no Update, igual ao legado
    * (Replace UsuAlts/DatAlts no Click do Grupo_op; Replace NRegis em
    * mAtivapagina1).
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigMlItn
                SET descs    = <<EscaparSQL(THIS.this_cDescricao)>>,
                    ativos   = <<IIF(THIS.this_lAtivo, 1, 0)>>,
                    usualts  = <<EscaparSQL(THIS.this_cUsuarioAlteracao)>>,
                    datalts  = <<FormatarDataSQL(THIS.this_dDataAlteracao)>>,
                    ults     = <<FormatarDataSQL(THIS.this_dUltimaAtualizacao)>>,
                    dtents   = <<FormatarDataSQL(THIS.this_dDataEntrada)>>,
                    unificas = <<IIF(EMPTY(THIS.this_cUnificado), "NULL", EscaparSQL(THIS.this_cUnificado))>>,
                    espelhos = <<EscaparSQL(THIS.this_cEspelho)>>,
                    nregis   = <<FormatarNumeroSQL(THIS.this_nNumeroRegistros, 0)>>
                WHERE codigos = <<EscaparSQL(THIS.this_cCodigo)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar sele" + CHR(231) + CHR(227) + "o de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigMdMllBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui o criterio de mailing (SigMlItn) e os
    * clientes ja selecionados para ele (SigMlCab). Legado: Grupo_Salva.
    * Salva.Click fazia "Delete From SigMlCab Where Codigos = ?pCod"
    * quando ThisForm.Excluiu, e a classe base do Grupo_op.Click excluia
    * o registro de crSigMlItn via TableUpdate - aqui os dois DELETEs sao
    * explicitos, na mesma ordem (filho antes do pai).
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigMlCab WHERE codigos = " + EscaparSQL(THIS.this_cCodigo)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                loc_cSQL = "DELETE FROM SigMlItn WHERE codigos = " + EscaparSQL(THIS.this_cCodigo)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("DELETE")
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao excluir sele" + CHR(231) + CHR(227) + "o de mailing:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ELSE
                MostrarErro("Erro ao excluir clientes da sele" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "SigMdMllBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
