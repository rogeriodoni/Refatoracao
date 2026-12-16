*====================================================================
* FerBO.prg
*
* Business Object para Cadastro de Feriados
* Tabela: SigCdFer
* Herda de: BusinessBase
*
* Colunas (docs/schema.sql):
*   datas     datetime  NULL
*   descrs    char(30)  NOT NULL
*   cidchaves char(20)  NOT NULL  - PK (gerada por fUniqueIds)
*   chktrbesc numeric(1,0) NOT NULL - 1 = nao se aplica ao escritorio
*   emps      char(3)   NOT NULL  - empresa (space(3) = todas)
*====================================================================

DEFINE CLASS FerBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigCdFer)
    this_cIdChave       = ""    && cidchaves char(20) - PK
    this_dData          = {}    && datas datetime
    this_cDescricao     = ""    && descrs char(30)
    this_nNaoEscritorio = 0     && chktrbesc numeric(1,0) - 0/1
    this_cEmpresa       = ""    && emps char(3)

    *-- Apoio (SigCdEmp) - descricao da empresa exibida na tela
    this_cNomeEmpresa   = ""    && razas (SigCdEmp.razas)

    *-- Empresas marcadas na grade de copia (codigos separados por virgula).
    *-- Usado so no ALTERAR: Atualizar() replica o feriado para cada uma.
    this_cEmpresasCopia = ""

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdFer"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro("Erro em FerBO.Init: " + loc_oErro.Message, "Erro")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cIdChave)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    * datas eh nullable: ConverterParaData normaliza DATETIME/NULL -> DATE
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cIdChave       = TratarNulo(cidchaves, "")
                THIS.this_dData          = ConverterParaData(datas)
                THIS.this_cDescricao     = TratarNulo(descrs,    "")
                THIS.this_nNaoEscritorio = TratarNulo(chktrbesc, 0)
                THIS.this_cEmpresa       = TratarNulo(emps,      "")
                IF TYPE("razas") <> "U"
                    THIS.this_cNomeEmpresa = IIF(ISNULL(razas), "", ALLTRIM(razas))
                ELSE
                    THIS.this_cNomeEmpresa = ""
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar do cursor: " + loc_oErro.Message, "FerBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ValidarDados - Validacoes do Click de Confirmar do legado
    *   1) Data obrigatoria  2) Ano >= 1900  3) Data+Empresa unicas
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_dData, loc_cSQL, loc_nResultado, loc_nQtd, loc_oErro
        loc_lValido = .T.
        loc_dData   = ConverterParaData(THIS.this_dData)

        IF EMPTY(loc_dData)
            MsgAviso("Obrigat" + CHR(243) + "rio Informar a Data!!!")
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND YEAR(loc_dData) < 1900
            MsgAviso("Data Inv" + CHR(225) + "lida!!!")
            loc_lValido = .F.
        ENDIF

        *-- Checa se data+empresa ja estao cadastradas (outro registro)
        IF loc_lValido
            loc_nQtd = 0
            TRY
                loc_cSQL = "SELECT COUNT(*) AS qtd FROM SigCdFer" + ;
                    " WHERE emps = " + EscaparSQL(PADR(THIS.this_cEmpresa, 3)) + ;
                    " AND LEFT(CONVERT(VARCHAR, datas, 120), 10) = " + FormatarDataSQL(loc_dData) + ;
                    " AND cidchaves <> " + EscaparSQL(THIS.this_cIdChave)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ChkFer")
                IF loc_nResultado >= 0
                    IF USED("cursor_4c_ChkFer")
                        SELECT cursor_4c_ChkFer
                        loc_nQtd = NVL(cursor_4c_ChkFer.qtd, 0)
                        USE IN cursor_4c_ChkFer
                    ENDIF
                ELSE
                    MostrarErro("Erro ao verificar data e empresa:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                    loc_lValido = .F.
                ENDIF
            CATCH TO loc_oErro
                MsgErro("Erro ao validar: " + loc_oErro.Message, "FerBO.ValidarDados")
                loc_lValido = .F.
            ENDTRY

            IF loc_lValido AND loc_nQtd > 0
                MsgAviso("Data e Empresa j" + CHR(225) + " cadastradas.")
                loc_lValido = .F.
            ENDIF
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigCdFer
    * Todas as colunas NOT NULL cobertas (descrs, cidchaves, chktrbesc, emps)
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cIdChave)
                THIS.this_cIdChave = fUniqueIds()
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigCdFer (datas, descrs, cidchaves, chktrbesc, emps)
                VALUES (
                    <<FormatarDataSQL(ConverterParaData(THIS.this_dData))>>,
                    <<EscaparSQL(LEFT(THIS.this_cDescricao, 30))>>,
                    <<EscaparSQL(THIS.this_cIdChave)>>,
                    <<FormatarNumeroSQL(THIS.this_nNaoEscritorio, 0)>>,
                    <<EscaparSQL(PADR(THIS.this_cEmpresa, 3))>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir feriado:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loc_oErro
            MsgErro("Erro ao inserir: " + loc_oErro.Message, "FerBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro e replica para as empresas marcadas
    * (legado: "Replica o Feriado para as empresas Selecionadas na Grade")
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_lReplica, loc_oErro
        loc_lSucesso = .F.
        loc_lReplica = !EMPTY(THIS.this_cEmpresasCopia)

        TRY
            IF loc_lReplica
                SQLEXEC(gnConnHandle, "BEGIN TRANSACTION")
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigCdFer
                SET datas     = <<FormatarDataSQL(ConverterParaData(THIS.this_dData))>>,
                    descrs    = <<EscaparSQL(LEFT(THIS.this_cDescricao, 30))>>,
                    chktrbesc = <<FormatarNumeroSQL(THIS.this_nNaoEscritorio, 0)>>,
                    emps      = <<EscaparSQL(PADR(THIS.this_cEmpresa, 3))>>
                WHERE cidchaves = <<EscaparSQL(THIS.this_cIdChave)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
                IF loc_lReplica
                    loc_lSucesso = THIS.ReplicarParaEmpresas()
                ENDIF
            ELSE
                MostrarErro("Erro ao atualizar feriado:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

            IF loc_lReplica
                IF loc_lSucesso
                    SQLEXEC(gnConnHandle, "COMMIT TRANSACTION")
                ELSE
                    SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            IF loc_lReplica
                SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
            ENDIF
            loc_lSucesso = .F.
            MsgErro("Erro ao atualizar: " + loc_oErro.Message, "FerBO.Atualizar")
        ENDTRY

        THIS.this_cEmpresasCopia = ""

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ReplicarParaEmpresas - Insere copia do feriado atual para cada
    * empresa de this_cEmpresasCopia (mesma data, descricao e chktrbesc)
    *====================================================================
    PROCEDURE ReplicarParaEmpresas()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_nI, loc_nQtd, loc_cEmp, loc_oErro
        loc_lSucesso = .T.

        TRY
            loc_nQtd = GETWORDCOUNT(THIS.this_cEmpresasCopia, ",")
            FOR loc_nI = 1 TO loc_nQtd
                loc_cEmp = ALLTRIM(GETWORDNUM(THIS.this_cEmpresasCopia, loc_nI, ","))
                IF EMPTY(loc_cEmp)
                    LOOP
                ENDIF

                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    INSERT INTO SigCdFer (datas, descrs, cidchaves, chktrbesc, emps)
                    VALUES (
                        <<FormatarDataSQL(ConverterParaData(THIS.this_dData))>>,
                        <<EscaparSQL(LEFT(THIS.this_cDescricao, 30))>>,
                        <<EscaparSQL(fUniqueIds())>>,
                        <<FormatarNumeroSQL(THIS.this_nNaoEscritorio, 0)>>,
                        <<EscaparSQL(PADR(loc_cEmp, 3))>>
                    )
                ENDTEXT

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
                IF loc_nResultado < 0
                    MostrarErro("Erro ao replicar feriado para a empresa " + loc_cEmp + ":" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                    loc_lSucesso = .F.
                    EXIT
                ENDIF
            ENDFOR
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            MsgErro("Erro ao replicar: " + loc_oErro.Message, "FerBO.ReplicarParaEmpresas")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui registro da tabela SigCdFer
    * (legado nao faz verificacao de dependencia para feriados)
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdFer WHERE cidchaves = " + EscaparSQL(THIS.this_cIdChave)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao excluir feriado:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir: " + loc_oErro.Message, "FerBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Lista para a grade (legado: Datas, Emps, Descrs)
    * Retorna cursor_4c_Dados
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                IF !USED("cursor_4c_Dados")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Dados (cidchaves C(20), datas T, emps C(3), descrs C(30), chktrbesc N(1,0))
                    SET NULL OFF
                ENDIF
                loc_lSucesso = .T.
            ELSE
                loc_cSQL = "SELECT cidchaves, datas, emps, descrs, chktrbesc FROM SigCdFer"

                IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
                    loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
                ENDIF

                loc_cSQL = loc_cSQL + " ORDER BY datas, emps"

                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao buscar feriados:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro("Erro ao buscar: " + loc_oErro.Message, "FerBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega registro pela PK (cidchaves) e a razao
    * social da empresa (SigCdEmp.razas) que o legado exibe em ALTERAR
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT a.datas, a.descrs, a.cidchaves, a.chktrbesc, a.emps, b.razas" + ;
                " FROM SigCdFer a LEFT JOIN SigCdEmp b ON RTRIM(b.Cemps) = RTRIM(a.emps)" + ;
                " WHERE a.cidchaves = " + EscaparSQL(par_cCodigo)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Carrega") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                    THIS.this_lNovoRegistro = .F.
                ELSE
                    MsgAviso("Feriado n" + CHR(227) + "o encontrado!")
                ENDIF

                IF USED("cursor_4c_Carrega")
                    USE IN cursor_4c_Carrega
                ENDIF
            ELSE
                MostrarErro("Erro ao carregar feriado:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loc_oErro
            MsgErro("Erro ao carregar: " + loc_oErro.Message, "FerBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * BuscarEmpresasParaCopia - Empresas que ainda NAO tem o feriado na
    * data informada (legado: cmdCopia.Click). Cursor: Marcas, Empresa, Nome
    *====================================================================
    PROCEDURE BuscarEmpresasParaCopia(par_dData, par_cCursor)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cCursor, loc_oErro
        loc_lSucesso = .F.
        loc_cCursor  = IIF(VARTYPE(par_cCursor) = "C" AND !EMPTY(par_cCursor), par_cCursor, "cursor_4c_CopiaEmp")

        TRY
            loc_cSQL = "SELECT 0 AS Marcas, cemps AS Empresa, razas AS Nome" + ;
                " FROM SigCdEmp" + ;
                " WHERE cemps NOT IN (SELECT emps FROM SigCdFer" + ;
                " WHERE datas = " + FormatarDataSQL(ConverterParaData(par_dData)) + ;
                " AND emps <> " + EscaparSQL(SPACE(3)) + ")" + ;
                " ORDER BY cemps"

            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Favor Reiniciar o Processo." + CHR(13) + CapturarErroSQL(), "Falha de Conex" + CHR(227) + "o")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar empresas: " + loc_oErro.Message, "FerBO.BuscarEmpresasParaCopia")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterNomeEmpresa - Razao social (SigCdEmp.razas) de um codigo cemps
    *====================================================================
    PROCEDURE ObterNomeEmpresa(par_cEmpresa)
        LOCAL loc_cSQL, loc_nResultado, loc_cNome, loc_oErro
        loc_cNome = ""

        TRY
            IF !EMPTY(par_cEmpresa)
                loc_cSQL = "SELECT razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(PADR(par_cEmpresa, 3))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_NomEmp")
                IF loc_nResultado >= 0 AND USED("cursor_4c_NomEmp")
                    SELECT cursor_4c_NomEmp
                    IF RECCOUNT("cursor_4c_NomEmp") > 0
                        loc_cNome = IIF(ISNULL(cursor_4c_NomEmp.razas), "", ALLTRIM(cursor_4c_NomEmp.razas))
                    ENDIF
                    USE IN cursor_4c_NomEmp
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao obter empresa: " + loc_oErro.Message, "FerBO.ObterNomeEmpresa")
        ENDTRY

        RETURN loc_cNome
    ENDPROC

    *====================================================================
    * FiltroEmpresas - universo do fAcessoEmpresa (Framework\sigacess.PRG):
    * empresas do usuario em SigCdAcE; sem nenhuma (ou usuario 4CONTROL) libera
    * todas; SigCdPam.BlqmEmps restringe a empresa logada (mesma regra do EmnBO)
    * Devolve a condicao WHERE (sem a palavra WHERE) para o FormBuscaAuxiliar
    *====================================================================
    FUNCTION FiltroEmpresas(par_cUsuario)
        LOCAL loc_cUsu, loc_lBlq, loc_cBlq, loc_nQtd, loc_cFiltro
        loc_cUsu = PADR(IIF(VARTYPE(par_cUsuario) = "C", par_cUsuario, ""), 10)
        loc_lBlq = .F.
        IF SQLEXEC(gnConnHandle, "SELECT BlqmEmps FROM SigCdPam", "cursor_4c_PamEmp") > 0
            IF !EOF("cursor_4c_PamEmp")
                loc_lBlq = IIF(VARTYPE(cursor_4c_PamEmp.BlqmEmps) = "L", cursor_4c_PamEmp.BlqmEmps, ;
                    NVL(cursor_4c_PamEmp.BlqmEmps, 0) = 1)
            ENDIF
            USE IN cursor_4c_PamEmp
        ENDIF
        loc_cBlq = IIF(loc_lBlq AND TYPE("go_4c_Sistema.cCodEmpresa") = "C", ;
            "Cemps = " + EscaparSQL(go_4c_Sistema.cCodEmpresa), "")

        loc_nQtd = 0
        IF UPPER(ALLTRIM(loc_cUsu)) <> "4CONTROL"
            IF SQLEXEC(gnConnHandle, "SELECT COUNT(*) AS qtd FROM SigCdEmp a INNER JOIN SigCdAcE b ON b.Emps = a.Cemps" + ;
                    " WHERE b.Usuarios = " + EscaparSQL(loc_cUsu) + ;
                    IIF(EMPTY(loc_cBlq), "", " AND a." + loc_cBlq), "cursor_4c_AcEmp") > 0
                loc_nQtd = NVL(cursor_4c_AcEmp.qtd, 0)
                USE IN cursor_4c_AcEmp
            ENDIF
        ENDIF

        IF loc_nQtd < 1
            loc_cFiltro = loc_cBlq
        ELSE
            loc_cFiltro = "Cemps IN (SELECT Emps FROM SigCdAcE WHERE Usuarios = " + EscaparSQL(loc_cUsu) + ")" + ;
                IIF(EMPTY(loc_cBlq), "", " AND " + loc_cBlq)
        ENDIF
        RETURN loc_cFiltro
    ENDFUNC

ENDDEFINE
