*====================================================================
* sigatsacBO.prg
*
* Business Object para Cadastro de Atendimentos
* Tabela: SigCdSos
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS sigatsacBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigCdSos)
    this_nPrazocls   = 0     && prazocls  numeric(3,0)
    this_nNumos      = 0     && numos     numeric(10,0) - PK
    this_cCodClis    = ""    && codclis   char(10)
    this_cOcors      = ""    && ocors     char(40)
    this_cPubls      = ""    && publs     char(3)
    this_cClass      = ""    && class     char(20)
    this_dDtAberts   = {}    && dtaberts  datetime
    this_cHrAberts   = ""    && hraberts  char(5)
    this_cAtends     = ""    && atends    char(10)
    this_cObss       = ""    && obss      text
    this_cAtdEncs    = ""    && atdencs   char(10)
    this_dDtEncs     = {}    && dtencs    datetime
    this_cHrEncs     = ""    && hrencs    char(5)
    this_cEmps       = ""    && emps      char(3)
    this_cOperas     = ""    && operas    char(10)
    this_nTpOpes     = 0     && tpopes    numeric(1,0)
    this_cCidChaves  = ""    && cidchaves char(20)
    this_cCodDeps    = ""    && coddeps   char(10)
    this_cCodGers    = ""    && codgers   char(10)
    this_cCodVens    = ""    && codvens   char(10)
    this_cColecoes   = ""    && colecoes  char(10)
    this_cCPros      = ""    && cpros     char(14)
    this_cSubClass   = ""    && subclass  char(50)
    this_cDopes      = ""    && dopes     char(20)
    this_nNQtdes     = 0     && nqtdes    numeric(9,3)
    this_nNumes      = 0     && numes     numeric(6,0)
    this_cSubClassE  = ""    && subclasse char(50)
    this_cSubClassS  = ""    && subclasss char(50)
    this_cPriors     = ""    && priors    char(10)
    this_cRespEnv    = ""    && respenv   char(10)
    this_cDepEnv     = ""    && depenv    char(10)
    this_cCodigos    = ""    && codigos   char(15)
    this_nNumLotes   = 0     && numlotes  numeric(8,0)
    this_cMotivos    = ""    && motivos   char(10)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSos"
            THIS.this_cCampoChave = "numos"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "sigatsacBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Popula cursor_4c_Dados para a grade da Pagina Lista
    * Colunas/legendas EXATAS do AddCursor + pColuna do Init legado
    * (SIGATSAC.SCX, linhas ~4081-4093): Numos, DtAberts, Cpfs, Rclis,
    * Atends, CodDeps, Class, ChkOpe, Priors, UltAtends.
    *
    * Legado (Init, modo normal): pcFiltro inicia em "1" e o SELECT so
    * devolve linha quando ?m.pcFiltro = "0" - a grade abre VAZIA de
    * proposito, esperando o usuario informar um filtro e acionar Buscar
    * (regra #35a). Sem par_cFiltro, reproduz-se isso com WHERE 1 = 0.
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_cWhere, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
            loc_cWhere = ALLTRIM(par_cFiltro)
        ELSE
            loc_cWhere = "1 = 0"
        ENDIF

        TRY
            IF USED("cursor_4c_Dados")
                USE IN cursor_4c_Dados
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT a.Numos, a.DtAberts, b.Cpfs, b.RClis AS Rclis,
                    a.Atends, a.CodDeps, a.Class,
                    SPACE(3) AS ChkOpe, a.Priors, SPACE(10) AS UltAtends
                FROM SigCdSOs a
                INNER JOIN SigCdCli b ON a.CodClis = b.Iclis
                WHERE <<loc_cWhere>>
                ORDER BY a.Numos
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")

            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao buscar atendimentos:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar:" + CHR(13) + loException.Message, "sigatsacBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN TRANSFORM(THIS.this_nNumos)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *====================================================================
    PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_nPrazocls   = TratarNulo(prazocls,  0)
                THIS.this_nNumos      = TratarNulo(numos,     0)
                THIS.this_cCodClis    = TratarNulo(codclis,   "")
                THIS.this_cOcors      = TratarNulo(ocors,     "")
                THIS.this_cPubls      = TratarNulo(publs,     "")
                THIS.this_cClass      = TratarNulo(class,     "")
                THIS.this_dDtAberts   = TratarNulo(dtaberts,  {})
                THIS.this_cHrAberts   = TratarNulo(hraberts,  "")
                THIS.this_cAtends     = TratarNulo(atends,    "")
                THIS.this_cObss       = TratarNulo(obss,      "")
                THIS.this_cAtdEncs    = TratarNulo(atdencs,   "")
                THIS.this_dDtEncs     = TratarNulo(dtencs,    {})
                THIS.this_cHrEncs     = TratarNulo(hrencs,    "")
                THIS.this_cEmps       = TratarNulo(emps,      "")
                THIS.this_cOperas     = TratarNulo(operas,    "")
                THIS.this_nTpOpes     = TratarNulo(tpopes,    0)
                THIS.this_cCidChaves  = TratarNulo(cidchaves, "")
                THIS.this_cCodDeps    = TratarNulo(coddeps,   "")
                THIS.this_cCodGers    = TratarNulo(codgers,   "")
                THIS.this_cCodVens    = TratarNulo(codvens,   "")
                THIS.this_cColecoes   = TratarNulo(colecoes,  "")
                THIS.this_cCPros      = TratarNulo(cpros,     "")
                THIS.this_cSubClass   = TratarNulo(subclass,  "")
                THIS.this_cDopes      = TratarNulo(dopes,     "")
                THIS.this_nNQtdes     = TratarNulo(nqtdes,    0)
                THIS.this_nNumes      = TratarNulo(numes,     0)
                THIS.this_cSubClassE  = TratarNulo(subclasse, "")
                THIS.this_cSubClassS  = TratarNulo(subclasss, "")
                THIS.this_cPriors     = TratarNulo(priors,    "")
                THIS.this_cRespEnv    = TratarNulo(respenv,   "")
                THIS.this_cDepEnv     = TratarNulo(depenv,    "")
                THIS.this_cCodigos    = TratarNulo(codigos,   "")
                THIS.this_nNumLotes   = TratarNulo(numlotes,  0)
                THIS.this_cMotivos    = TratarNulo(motivos,   "")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "sigatsacBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigCdSos
    * cidchaves (char(20) NOT NULL) recebe chave unica via fUniqueIds()
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(THIS.this_cCidChaves))
                THIS.this_cCidChaves = fUniqueIds()
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigCdSos (
                    prazocls, numos, codclis, ocors, publs, class, dtaberts, hraberts,
                    atends, obss, atdencs, dtencs, hrencs, emps, operas, tpopes,
                    cidchaves, coddeps, codgers, codvens, colecoes, cpros, subclass,
                    dopes, nqtdes, numes, subclasse, subclasss, priors, respenv,
                    depenv, codigos, numlotes, motivos
                )
                VALUES (
                    <<FormatarNumeroSQL(THIS.this_nPrazocls, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nNumos, 0)>>,
                    <<EscaparSQL(THIS.this_cCodClis)>>,
                    <<EscaparSQL(THIS.this_cOcors)>>,
                    <<EscaparSQL(THIS.this_cPubls)>>,
                    <<EscaparSQL(THIS.this_cClass)>>,
                    <<FormatarDataSQL(THIS.this_dDtAberts)>>,
                    <<EscaparSQL(THIS.this_cHrAberts)>>,
                    <<EscaparSQL(THIS.this_cAtends)>>,
                    <<EscaparSQL(THIS.this_cObss)>>,
                    <<EscaparSQL(THIS.this_cAtdEncs)>>,
                    <<FormatarDataSQL(THIS.this_dDtEncs)>>,
                    <<EscaparSQL(THIS.this_cHrEncs)>>,
                    <<EscaparSQL(THIS.this_cEmps)>>,
                    <<EscaparSQL(THIS.this_cOperas)>>,
                    <<FormatarNumeroSQL(THIS.this_nTpOpes, 0)>>,
                    <<EscaparSQL(THIS.this_cCidChaves)>>,
                    <<EscaparSQL(THIS.this_cCodDeps)>>,
                    <<EscaparSQL(THIS.this_cCodGers)>>,
                    <<EscaparSQL(THIS.this_cCodVens)>>,
                    <<EscaparSQL(THIS.this_cColecoes)>>,
                    <<EscaparSQL(THIS.this_cCPros)>>,
                    <<EscaparSQL(THIS.this_cSubClass)>>,
                    <<EscaparSQL(THIS.this_cDopes)>>,
                    <<FormatarNumeroSQL(THIS.this_nNQtdes, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nNumes, 0)>>,
                    <<EscaparSQL(THIS.this_cSubClassE)>>,
                    <<EscaparSQL(THIS.this_cSubClassS)>>,
                    <<EscaparSQL(THIS.this_cPriors)>>,
                    <<EscaparSQL(THIS.this_cRespEnv)>>,
                    <<EscaparSQL(THIS.this_cDepEnv)>>,
                    <<EscaparSQL(THIS.this_cCodigos)>>,
                    <<FormatarNumeroSQL(THIS.this_nNumLotes, 0)>>,
                    <<EscaparSQL(THIS.this_cMotivos)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir atendimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "sigatsacBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigCdSos
    * cidchaves NAO eh atualizado (chave gerada apenas na inclusao)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigCdSos
                SET prazocls  = <<FormatarNumeroSQL(THIS.this_nPrazocls, 0)>>,
                    codclis   = <<EscaparSQL(THIS.this_cCodClis)>>,
                    ocors     = <<EscaparSQL(THIS.this_cOcors)>>,
                    publs     = <<EscaparSQL(THIS.this_cPubls)>>,
                    class     = <<EscaparSQL(THIS.this_cClass)>>,
                    dtaberts  = <<FormatarDataSQL(THIS.this_dDtAberts)>>,
                    hraberts  = <<EscaparSQL(THIS.this_cHrAberts)>>,
                    atends    = <<EscaparSQL(THIS.this_cAtends)>>,
                    obss      = <<EscaparSQL(THIS.this_cObss)>>,
                    atdencs   = <<EscaparSQL(THIS.this_cAtdEncs)>>,
                    dtencs    = <<FormatarDataSQL(THIS.this_dDtEncs)>>,
                    hrencs    = <<EscaparSQL(THIS.this_cHrEncs)>>,
                    emps      = <<EscaparSQL(THIS.this_cEmps)>>,
                    operas    = <<EscaparSQL(THIS.this_cOperas)>>,
                    tpopes    = <<FormatarNumeroSQL(THIS.this_nTpOpes, 0)>>,
                    coddeps   = <<EscaparSQL(THIS.this_cCodDeps)>>,
                    codgers   = <<EscaparSQL(THIS.this_cCodGers)>>,
                    codvens   = <<EscaparSQL(THIS.this_cCodVens)>>,
                    colecoes  = <<EscaparSQL(THIS.this_cColecoes)>>,
                    cpros     = <<EscaparSQL(THIS.this_cCPros)>>,
                    subclass  = <<EscaparSQL(THIS.this_cSubClass)>>,
                    dopes     = <<EscaparSQL(THIS.this_cDopes)>>,
                    nqtdes    = <<FormatarNumeroSQL(THIS.this_nNQtdes, 3)>>,
                    numes     = <<FormatarNumeroSQL(THIS.this_nNumes, 0)>>,
                    subclasse = <<EscaparSQL(THIS.this_cSubClassE)>>,
                    subclasss = <<EscaparSQL(THIS.this_cSubClassS)>>,
                    priors    = <<EscaparSQL(THIS.this_cPriors)>>,
                    respenv   = <<EscaparSQL(THIS.this_cRespEnv)>>,
                    depenv    = <<EscaparSQL(THIS.this_cDepEnv)>>,
                    codigos   = <<EscaparSQL(THIS.this_cCodigos)>>,
                    numlotes  = <<FormatarNumeroSQL(THIS.this_nNumLotes, 0)>>,
                    motivos   = <<EscaparSQL(THIS.this_cMotivos)>>
                WHERE numos = <<FormatarNumeroSQL(THIS.this_nNumos, 0)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar atendimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "sigatsacBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui registro da tabela SigCdSos pela chave numos
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSos WHERE numos = " + FormatarNumeroSQL(THIS.this_nNumos, 0)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao excluir atendimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "sigatsacBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega registro de SigCdSos pela chave numos
    * Chamado por BtnAlterarClick/BtnVisualizarClick/BtnExcluirClick
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_nCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF

            loc_cSQL = "SELECT prazocls, numos, codclis, ocors, publs, class, dtaberts," + ;
                " hraberts, atends, obss, atdencs, dtencs, hrencs, emps, operas, tpopes," + ;
                " cidchaves, coddeps, codgers, codvens, colecoes, cpros, subclass, dopes," + ;
                " nqtdes, numes, subclasse, subclasss, priors, respenv, depenv, codigos," + ;
                " numlotes, motivos" + ;
                " FROM SigCdSos WHERE numos = " + FormatarNumeroSQL(par_nCodigo, 0)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Carrega") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                    THIS.this_lNovoRegistro = .F.
                ELSE
                    MsgAviso("Atendimento n" + CHR(227) + "o encontrado!")
                ENDIF

                IF USED("cursor_4c_Carrega")
                    USE IN cursor_4c_Carrega
                ENDIF
            ELSE
                MostrarErro("Erro ao carregar atendimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar:" + CHR(13) + loException.Message, "sigatsacBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
