*===========================================================================
* cnlBO.prg - Contagem de Produtos por Localizacao (SIGCDCNL)
* Tabelas: SigCdCnL (cabecalho, PK cidchaves) + SigCdCnI (itens)
* O legado grava pelo fSqlConector com Update + Commit/RollBack: aqui
* tudo que escreve roda numa transacao manual (Transactions = 2).
*===========================================================================

DEFINE CLASS cnlBO AS BusinessBase

    this_cTabela      = "SigCdCnL"
    this_cCampoChave  = "cidchaves"
    this_cCursorDados = "cursor_4c_Dados"
    this_cCursorItens = "csSigCdCnI"

    *-- SigCdCnL
    this_cCidChaves  = ""
    this_cCodigo     = ""      && cods char(10)
    this_cEmps       = ""      && emps char(3)
    this_cVends      = ""      && vends char(10)
    this_cLocals     = ""      && locals char(10)
    this_dDatas      = {}      && datas datetime
    this_nQtds       = 0       && qtds numeric(5,0) = OptOrdem (ControlSource)
    this_nConferido  = 0       && conferido numeric(1,0)

    *-- exibicao (JOIN do lcQryCnl)
    this_cDesVends   = ""
    this_cDLocals    = ""

    *-- SigCdPam.GrPadVens (LocalPam do legado)
    this_cGrPadVens  = ""
    this_nModoTransacao = 1

    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = "SigCdCnL"
        THIS.this_cCampoChave = "cidchaves"
        RETURN .T.
    ENDPROC

    FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCodigo)
    ENDFUNC

    *==========================================================================
    * Buscar - lcQryCnl do Init legado (Where a.Emps = _Empr)
    *==========================================================================
    FUNCTION Buscar(par_cFiltro, par_cAlias)
        LOCAL loc_cSQL, loc_lOk
        loc_cSQL = "SELECT a.cidchaves, a.cods, a.conferido, a.datas, a.locals, a.qtds, a.vends, a.emps," + ;
                   " b.rclis AS desvends, c.descricaos AS dlocals" + ;
                   " FROM sigcdcnl a" + ;
                   " JOIN sigcdcli b ON a.vends = b.iclis" + ;
                   " LEFT JOIN SigPrLcl c ON a.locals = c.codigos" + ;
                   " WHERE a.Emps = " + EscaparSQL(go_4c_Sistema.cCodEmpresa) + ;
                   IIF(VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro), " AND (" + par_cFiltro + ")", "") + ;
                   " ORDER BY a.cidchaves"
        loc_lOk = THIS.ExecutarSQL(loc_cSQL, IIF(VARTYPE(par_cAlias) = "C" AND !EMPTY(par_cAlias), par_cAlias, THIS.this_cCursorDados))
        IF !loc_lOk
            MsgErro("Erro ao carregar as contagens:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    FUNCTION CarregarPorCodigo(par_cCidChaves)
        LOCAL loc_lOk
        loc_lOk = .F.
        *-- cursor proprio: o da Lista continua intacto
        IF THIS.Buscar("a.cidchaves = " + EscaparSQL(par_cCidChaves), "cursor_4c_Carrega") AND RECCOUNT("cursor_4c_Carrega") > 0
            loc_lOk = THIS.CarregarDoCursor("cursor_4c_Carrega")
            THIS.this_lNovoRegistro = .F.
        ENDIF
        IF USED("cursor_4c_Carrega")
            USE IN cursor_4c_Carrega
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *-- cursor posicionado -> properties (NVL: TratarNulo(x,"C") devolve a letra)
    FUNCTION CarregarDoCursor(par_cAlias)
        IF !USED(par_cAlias) OR EOF(par_cAlias)
            RETURN .F.
        ENDIF
        SELECT (par_cAlias)
        THIS.this_cCidChaves = NVL(cidchaves, "")
        THIS.this_cCodigo    = NVL(cods, "")
        THIS.this_nConferido = NVL(conferido, 0)
        THIS.this_dDatas     = NVL(datas, {})
        THIS.this_cLocals    = NVL(locals, "")
        THIS.this_nQtds      = NVL(qtds, 0)
        THIS.this_cVends     = NVL(vends, "")
        THIS.this_cEmps      = NVL(emps, "")
        THIS.this_cDesVends  = NVL(desvends, "")
        THIS.this_cDLocals   = NVL(dlocals, "")
        RETURN .T.
    ENDFUNC

    *-- Grupo_op.Click (INSERIR): Cods = fGerUniqueKey('SigCdCnl'), Emps = _Empr
    PROCEDURE NovaContagem()
        THIS.NovoRegistro()
        THIS.this_cCidChaves = ""
        THIS.this_cCodigo    = ALLTRIM(STR(THIS.GerarCodigo(), 10))
        THIS.this_cEmps      = go_4c_Sistema.cCodEmpresa
        THIS.this_cVends     = ""
        THIS.this_cDesVends  = ""
        THIS.this_cLocals    = ""
        THIS.this_cDLocals   = ""
        THIS.this_dDatas     = {}
        THIS.this_nQtds      = 0
        THIS.this_nConferido = 0
    ENDPROC

    PROCEDURE GerarCodigo()
        RETURN fGerUniqueKey("SigCdCnl")
    ENDPROC

    *==========================================================================
    * CarregarParametros - CursorQuery([SigCdPam], [LocalPam], .f., .f., [GrPadVens])
    *==========================================================================
    FUNCTION CarregarParametros()
        LOCAL loc_lOk
        loc_lOk = .F.
        IF !THIS.ExecutarSQL("SELECT GrPadVens FROM SigCdPam", "cursor_4c_LocalPam")
            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (CursorQuery - LocalPam)")
        ELSE
            GO TOP IN cursor_4c_LocalPam
            THIS.this_cGrPadVens = IIF(EOF("cursor_4c_LocalPam"), "", NVL(cursor_4c_LocalPam.GrPadVens, ""))
            USE IN cursor_4c_LocalPam
            IF EMPTY(THIS.this_cGrPadVens)
                MsgAviso("O Grupo Padr" + CHR(227) + "o de Vendedores N" + CHR(227) + "o Est" + CHR(225) + " Configurado Nos" + CHR(13) + ;
                    "Par" + CHR(226) + "metros do Sistema. Configure Antes de Prosseguir", "Configura" + CHR(231) + CHR(227) + "o Incorreta")
            ELSE
                loc_lOk = .T.
            ENDIF
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *-- Select * From SigLcNv1..4 -> csNivel1..4 (descricoes do painel de niveis)
    FUNCTION CarregarNiveis()
        LOCAL loc_nI, loc_lOk
        loc_lOk = .T.
        FOR loc_nI = 1 TO 4
            IF !THIS.ExecutarSQL("SELECT cidchaves, cods, descs FROM SigLcNv" + STR(loc_nI, 1), "csNivel" + STR(loc_nI, 1))
                loc_lOk = .F.
            ENDIF
        ENDFOR
        IF !loc_lOk
            MsgErro("Erro ao carregar os n" + CHR(237) + "veis de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
                THIS.this_cMensagemErro, "Erro SQL")
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *-- csNivelN: descricao do codigo (Locate For Cods = x do AfterRowColChange)
    FUNCTION DescricaoNivel(par_nNivel, par_cCodigo)
        LOCAL loc_cAlias, loc_cDesc, loc_nSel
        loc_cAlias = "csNivel" + STR(par_nNivel, 1)
        loc_cDesc  = ""
        IF USED(loc_cAlias) AND !EMPTY(par_cCodigo)
            loc_nSel = SELECT()
            SELECT (loc_cAlias)
            LOCATE FOR ALLTRIM(cods) == ALLTRIM(par_cCodigo)
            IF FOUND()
                loc_cDesc = ALLTRIM(NVL(descs, ""))
            ENDIF
            SELECT (loc_nSel)
        ENDIF
        RETURN loc_cDesc
    ENDFUNC

    *==========================================================================
    * TabelaVendedores - consulta do getConta.Valid (par_lPorNome = getDConta.Valid)
    * como tabela derivada para o FormBuscaAuxiliar (fwbuscaint do legado)
    *==========================================================================
    FUNCTION TabelaVendedores(par_cUsuars, par_lPorNome)
        LOCAL loc_cSQL, loc_cEmp
        loc_cEmp = go_4c_Sistema.cCodEmpresa
        IF par_lPorNome
            loc_cSQL = "SELECT a.iclis, a.rclis, a.grupos, a.situas, a.Cpfs, a.inativas, a.ContaMats, a.Emps" + ;
                " FROM SigCdCli a" + ;
                " INNER JOIN SigCdGcr b ON a.Grupos = b.Codigos" + ;
                " AND (NOT b.Coletors = 10 OR (b.Coletors = 10" + ;
                " AND a.IClis NOT IN (SELECT DISTINCT c.Jobs FROM SigCdAcJ c" + ;
                " WHERE c.Jobs NOT IN (SELECT DISTINCT d.Jobs FROM SigCdAcJ d WHERE d.Usuars = " + EscaparSQL(par_cUsuars) + "))))" + ;
                " AND a.grupos = " + EscaparSQL(THIS.this_cGrPadVens) + ;
                " AND a.Inativas <> 2 AND a.Emps = " + EscaparSQL(loc_cEmp)
        ELSE
            loc_cSQL = "SELECT a.iclis, a.rclis, a.grupos, a.situas, a.Cpfs, a.inativas, a.ContaMats, a.Emps" + ;
                " FROM SigCdCli a" + ;
                " INNER JOIN SigCdGcr b ON a.Grupos = b.Codigos" + ;
                " INNER JOIN SigCdAce c ON a.Iclis = c.Usuarios" + ;
                " WHERE (NOT b.Coletors = 10 OR (b.Coletors = 10" + ;
                " AND a.IClis NOT IN (SELECT DISTINCT c.Jobs FROM SigCdAcJ c" + ;
                " WHERE c.Jobs NOT IN (SELECT DISTINCT d.Jobs FROM SigCdAcJ d WHERE d.Usuars = " + EscaparSQL(par_cUsuars) + "))))" + ;
                " AND a.grupos = " + EscaparSQL(THIS.this_cGrPadVens) + ;
                " AND a.Inativas <> 2" + ;
                " AND c.Emps = " + EscaparSQL(loc_cEmp)
        ENDIF
        RETURN "(" + loc_cSQL + ") v"
    ENDFUNC

    *==========================================================================
    * MontarItens - Grupo_op.Click do legado (transcrito)
    *   csSigCdCnI = estoque por localizacao (SigOpEtq + SigMvesl) com a
    *   quantidade contada gravada em SigCdCnI; na consulta (e em contagem
    *   encerrada) so as localizacoes gravadas, com o estoque gravado.
    *==========================================================================
    FUNCTION MontarItens(par_cCods, par_cModo, par_nConferido, par_nQtds)
        LOCAL loc_cSQL, loc_cEmp, loc_lOk, loc_nSel, loc_lSoGravadas
        loc_nSel = SELECT()
        loc_cEmp = EscaparSQL(go_4c_Sistema.cCodEmpresa)

        loc_cSQL = "Select localizas as Locals, Sum(Qtde) As qtde, convert(numeric(5,0),0) as QtdCtg, Nivel1s, Nivel2s, Nivel3s, Nivel4s" + ;
            " From ( Select localizas, a.grupos, a.contas, a.empos, Count(1) As qtde," + ;
            " Left(localizas,2) as Nivel1s, Substring(localizas,3,2) as Nivel2s, Substring(localizas,5,2) as Nivel3s, Substring(localizas,7,3) as Nivel4s" + ;
            " From SigOpEtq A" + ;
            " left join (Select Cpros,Cgrus,Mercs,Colecoes,SGrus from SigCdPro) B on b.cpros = a.cpros" + ;
            " Where a.empos = " + loc_cEmp + ;
            " And a.contas not in('15000100','15000141')" + ;
            " Group By A.localizas, a.grupos, a.contas, a.empos" + ;
            " union all" + ;
            " Select a.locals, a.grupos, a.estos, a.emps, sum(sqtds) as Total," + ;
            " Left(a.Locals,2) as Nivel1s, Substring(a.Locals,3,2) as Nivel2s, Substring(a.Locals,5,2) as Nivel3s, Substring(a.Locals,7,3) as Nivel4s" + ;
            " From SigMvesl a, SigCdpro b" + ;
            " Where a.CPros = b.Cpros" + ;
            " And a.emps = " + loc_cEmp + ;
            " And a.estos not in('15000100','15000141')" + ;
            " And a.cpros + a.locals not in(select cpros + localizas from sigopetq)" + ;
            " group by a.locals, a.grupos, a.estos, a.emps ) a" + ;
            " Where grupos <> space(10)" + ;
            " Group by localizas, Nivel1s, Nivel2s, Nivel3s, Nivel4s" + ;
            " Having sum(qtde) <> 0"

        loc_lOk = THIS.ExecutarSQL(loc_cSQL, "cursor_4c_CnIEstoque")
        IF !loc_lOk
            MsgAviso("Favor reiniciar o Processo!!!", "Falha de Conex" + CHR(227) + "o (csSigCdCnI)")
        ENDIF
        IF loc_lOk
            loc_lOk = THIS.ExecutarSQL("Select * From SigCdCnI Where Cods = " + EscaparSQL(par_cCods), "cursor_4c_CnIGravados")
            IF !loc_lOk
                MsgErro("Erro ao carregar os itens da contagem:" + CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
            ENDIF
        ENDIF

        IF loc_lOk
            *-- cursor editavel com a estrutura do legado (Qtde/QtdCtg numericos)
            IF USED(THIS.this_cCursorItens)
                USE IN (THIS.this_cCursorItens)
            ENDIF
            SELECT PADR(NVL(Locals, ""), 10) AS Locals, CAST(NVL(qtde, 0) AS N(10, 0)) AS Qtde, ;
                CAST(NVL(QtdCtg, 0) AS N(5, 0)) AS QtdCtg, PADR(NVL(Nivel1s, ""), 2) AS Nivel1s, ;
                PADR(NVL(Nivel2s, ""), 2) AS Nivel2s, PADR(NVL(Nivel3s, ""), 2) AS Nivel3s, ;
                PADR(NVL(Nivel4s, ""), 3) AS Nivel4s ;
                FROM cursor_4c_CnIEstoque INTO CURSOR csTmpCnI READWRITE
            USE IN cursor_4c_CnIEstoque
            SELECT csTmpCnI
            INDEX ON Locals TAG Locals

            *-- Seek de cada item gravado: QtdCtg = qtds; na consulta Qtde = estoque gravado
            SELECT cursor_4c_CnIGravados
            SCAN
                IF SEEK(cursor_4c_CnIGravados.locals, "csTmpCnI", "Locals")
                    REPLACE QtdCtg WITH cursor_4c_CnIGravados.qtds IN csTmpCnI
                    IF par_cModo = "VISUALIZAR"
                        REPLACE Qtde WITH cursor_4c_CnIGravados.estoque IN csTmpCnI
                    ENDIF
                ENDIF
            ENDSCAN

            *-- Conferido = 1 ou CONSULTAR: fica so o que esta gravado
            loc_lSoGravadas = (par_nConferido = 1 OR par_cModo = "VISUALIZAR")
            SELECT cursor_4c_CnIGravados
            INDEX ON locals TAG locals
            SELECT * FROM csTmpCnI ;
                WHERE !loc_lSoGravadas OR SEEK(csTmpCnI.Locals, "cursor_4c_CnIGravados", "locals") ;
                INTO CURSOR (THIS.this_cCursorItens) READWRITE
            USE IN csTmpCnI
            USE IN cursor_4c_CnIGravados

            SELECT (THIS.this_cCursorItens)
            INDEX ON Locals TAG Locals
            INDEX ON Nivel1s TAG Nivel1s
            INDEX ON Nivel2s TAG Nivel2s
            INDEX ON Nivel3s TAG Nivel3s
            INDEX ON Nivel4s TAG Nivel4s
            THIS.OrdenarItens(par_nQtds)
        ENDIF

        IF !USED(THIS.this_cCursorItens)
            CREATE CURSOR (THIS.this_cCursorItens) (Locals C(10), Qtde N(10, 0), QtdCtg N(5, 0), ;
                Nivel1s C(2), Nivel2s C(2), Nivel3s C(2), Nivel4s C(3))
        ENDIF
        SELECT (loc_nSel)
        RETURN loc_lOk
    ENDFUNC

    *-- Set Order To pelo crSigCdCnL.Qtds / OptOrdem.Valid (0 ou 1 = Locals)
    PROCEDURE OrdenarItens(par_nOrdem)
        IF !USED(THIS.this_cCursorItens)
            RETURN
        ENDIF
        SELECT (THIS.this_cCursorItens)
        SET ORDER TO
        DO CASE
            CASE INLIST(par_nOrdem, 0, 1)
                SET ORDER TO Locals
            CASE par_nOrdem = 2
                SET ORDER TO Nivel2s
            CASE par_nOrdem = 3
                SET ORDER TO Nivel3s
            CASE par_nOrdem = 4
                SET ORDER TO Nivel4s
        ENDCASE
        GO TOP
    ENDPROC

    *==========================================================================
    * GRAVACAO - msv_inserir / msv_alterar do legado
    *   Salva.Click: cIdChaves = fUniqueIds(), Datas = Date(); cada linha de
    *   csSigCdCnI vira um SigCdCnI (Qtds = QtdCtg, Estoque = Qtde).
    *   ALTERAR apaga cabecalho e itens pelo Cods e regrava os dois.
    *==========================================================================
    PROCEDURE Inserir()
        RETURN THIS.Gravar(.F.)
    ENDPROC

    PROCEDURE Atualizar()
        RETURN THIS.Gravar(.T.)
    ENDPROC

    PROTECTED FUNCTION Gravar(par_lAlterar)
        LOCAL loc_lOk, loc_cCods, loc_oErro, loc_cCidChaves
        loc_cCods = PADR(ALLTRIM(THIS.this_cCodigo), 10)
        THIS.this_cMensagemErro = ""
        loc_cCidChaves = fUniqueIds()
        THIS.IniciarTransacao()
        TRY
            loc_lOk = .T.
            IF par_lAlterar
                loc_lOk = THIS.ExecutarSQL("Delete From SigCdCnl Where Cods = " + EscaparSQL(loc_cCods)) AND ;
                          THIS.ExecutarSQL("Delete From SigCdCnI Where Cods = " + EscaparSQL(loc_cCods))
            ENDIF
            IF loc_lOk
                loc_lOk = THIS.ExecutarSQL("Insert Into SigCdCnL (cidchaves, conferido, datas, locals, qtds, vends, cods, emps) Values (" + ;
                    EscaparSQL(loc_cCidChaves) + ", " + ;
                    FormatarNumeroSQL(THIS.this_nConferido, 0) + ", " + ;
                    FormatarDataSQL(DATE()) + ", " + ;
                    EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ", " + ;
                    FormatarNumeroSQL(THIS.this_nQtds, 0) + ", " + ;
                    EscaparSQL(LEFT(THIS.this_cVends, 10)) + ", " + ;
                    EscaparSQL(loc_cCods) + ", " + ;
                    EscaparSQL(LEFT(THIS.this_cEmps, 3)) + ")")
            ENDIF
            IF loc_lOk AND USED(THIS.this_cCursorItens)
                SELECT (THIS.this_cCursorItens)
                SCAN WHILE loc_lOk
                    loc_lOk = THIS.ExecutarSQL("Insert Into SigCdCnI (cidchaves, cods, locals, qtds, estoque, mercs) Values (" + ;
                        EscaparSQL(fUniqueIds()) + ", " + ;
                        EscaparSQL(loc_cCods) + ", " + ;
                        EscaparSQL(EVALUATE(THIS.this_cCursorItens + ".Locals")) + ", " + ;
                        FormatarNumeroSQL(EVALUATE(THIS.this_cCursorItens + ".QtdCtg"), 0) + ", " + ;
                        FormatarNumeroSQL(EVALUATE(THIS.this_cCursorItens + ".Qtde"), 0) + ", " + ;
                        EscaparSQL("") + ")")
                    SELECT (THIS.this_cCursorItens)
                ENDSCAN
                GO TOP IN (THIS.this_cCursorItens)
            ENDIF
            IF loc_lOk
                *-- dentro da transacao: o log vai junto com o commit
                THIS.RegistrarAuditoria(IIF(par_lAlterar, "UPDATE", "INSERT"))
            ENDIF
        CATCH TO loc_oErro
            loc_lOk = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        loc_lOk = THIS.FinalizarTransacao(loc_lOk)
        IF loc_lOk
            THIS.this_cCidChaves = loc_cCidChaves
        ELSE
            MsgErro("Favor Reinicializar o Processo!!!" + CHR(13) + THIS.this_cMensagemErro, ;
                "Falha na Conex" + CHR(227) + "o (Update - crSigCdCnl)")
            THIS.this_cMensagemErro = ""
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *-- msv_excluir: apaga cabecalho e itens pelo Cods
    PROTECTED FUNCTION ExecutarExclusao()
        LOCAL loc_lOk, loc_cCods, loc_oErro
        loc_cCods = PADR(ALLTRIM(THIS.this_cCodigo), 10)
        THIS.this_cMensagemErro = ""
        THIS.IniciarTransacao()
        TRY
            loc_lOk = THIS.ExecutarSQL("Delete From SigCdCnl Where Cods = " + EscaparSQL(loc_cCods)) AND ;
                      THIS.ExecutarSQL("Delete From SigCdCnI Where Cods = " + EscaparSQL(loc_cCods))
            IF loc_lOk
                THIS.RegistrarAuditoria("DELETE")
            ENDIF
        CATCH TO loc_oErro
            loc_lOk = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        loc_lOk = THIS.FinalizarTransacao(loc_lOk)
        IF !loc_lOk
            MsgErro("Favor Reinicializar o Processo!!!" + CHR(13) + THIS.this_cMensagemErro, ;
                "Falha na Conex" + CHR(227) + "o (msv_excluir - 1)")
            THIS.this_cMensagemErro = ""
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *-- Fecha.Click / Abre.Click: Replace Conferido + Update + Commit
    FUNCTION MarcarConferido(par_cCidChaves, par_nConferido)
        LOCAL loc_lOk
        THIS.this_cMensagemErro = ""
        THIS.IniciarTransacao()
        loc_lOk = THIS.ExecutarSQL("Update SigCdCnL Set conferido = " + FormatarNumeroSQL(par_nConferido, 0) + ;
            " Where cidchaves = " + EscaparSQL(par_cCidChaves))
        loc_lOk = THIS.FinalizarTransacao(loc_lOk)
        IF !loc_lOk
            MsgErro("Erro na Grava" + CHR(231) + CHR(227) + "o dos Dados da Contagem." + CHR(13) + THIS.this_cMensagemErro, "")
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *==========================================================================
    * cmdEspelho.Click - estoque por localizacao com a descricao do 3o nivel
    *==========================================================================
    FUNCTION MontarEspelho(par_cCursor)
        LOCAL loc_cSQL, loc_cEmp, loc_lOk, loc_cNvl3
        loc_cEmp = EscaparSQL(go_4c_Sistema.cCodEmpresa)
        loc_cSQL = "Select localizas as Locals, grupos, contas, empos, Sum(Qtde) As qtde, convert(numeric(5,0),0) as QtdCtg, Space(100) as Descr" + ;
            " From ( Select localizas, Space(10) as grupos, Space(10) as contas, a.empos, Count(1) As qtde" + ;
            " From SigOpEtq A" + ;
            " left join (Select Cpros,Cgrus,Mercs,Colecoes,SGrus from SigCdPro) B on b.cpros = a.cpros" + ;
            " Where a.empos = " + loc_cEmp + ;
            " And a.contas not in('15000100','15000141')" + ;
            " Group By A.localizas, a.empos" + ;
            " union all" + ;
            " Select a.locals, Space(10) as grupos, Space(10) as estos, a.emps, sum(sqtds) as Total" + ;
            " From SigMvesl a, SigCdpro b" + ;
            " Where a.CPros = b.Cpros" + ;
            " And a.emps = " + loc_cEmp + ;
            " And a.estos not in('15000100','15000141')" + ;
            " group by a.locals, a.emps ) a" + ;
            " Group by localizas, grupos, contas, empos" + ;
            " Having sum(qtde) <> 0"
        loc_lOk = THIS.ExecutarSQL(loc_cSQL, "cursor_4c_EspelhoSQL")
        IF !loc_lOk
            MsgAviso("Favor reiniciar o Processo!!!", "Falha de Conex" + CHR(227) + "o (csTmpCdCnI)")
        ELSE
            IF USED(par_cCursor)
                USE IN (par_cCursor)
            ENDIF
            SELECT * FROM cursor_4c_EspelhoSQL INTO CURSOR (par_cCursor) READWRITE
            USE IN cursor_4c_EspelhoSQL
            SELECT (par_cCursor)
            INDEX ON Locals TAG Locals
            SCAN
                loc_cNvl3 = SUBSTR(NVL(Locals, ""), 5, 2)
                IF !EMPTY(loc_cNvl3)
                    REPLACE Descr WITH THIS.DescricaoNivel(3, loc_cNvl3) IN (par_cCursor)
                ENDIF
            ENDSCAN
            GO TOP
        ENDIF
        RETURN loc_lOk
    ENDFUNC

    *==========================================================================
    * INFRAESTRUTURA (mesmo padrao do cheBO)
    *==========================================================================
    PROTECTED FUNCTION ExecutarSQL(par_cSQL, par_cAlias)
        LOCAL loc_nRet
        IF VARTYPE(par_cAlias) = "C" AND !EMPTY(par_cAlias)
            IF USED(par_cAlias)
                USE IN (par_cAlias)
            ENDIF
            loc_nRet = SQLEXEC(gnConnHandle, par_cSQL, par_cAlias)
        ELSE
            loc_nRet = SQLEXEC(gnConnHandle, par_cSQL)
        ENDIF
        IF loc_nRet < 1
            THIS.this_cMensagemErro = CapturarErroSQL()
        ENDIF
        RETURN (loc_nRet >= 1)
    ENDFUNC

    PROTECTED FUNCTION IniciarTransacao()
        THIS.this_nModoTransacao = SQLGETPROP(gnConnHandle, "Transactions")
        IF THIS.this_nModoTransacao <> 2
            = SQLSETPROP(gnConnHandle, "Transactions", 2)
        ENDIF
        RETURN .T.
    ENDFUNC

    PROTECTED FUNCTION FinalizarTransacao(par_lConfirmar)
        LOCAL loc_lOk
        loc_lOk = par_lConfirmar
        IF par_lConfirmar
            loc_lOk = (SQLCOMMIT(gnConnHandle) > 0)
            IF !loc_lOk
                THIS.this_cMensagemErro = CapturarErroSQL()
                = SQLROLLBACK(gnConnHandle)
            ENDIF
        ELSE
            = SQLROLLBACK(gnConnHandle)
        ENDIF
        IF THIS.this_nModoTransacao <> 2
            = SQLSETPROP(gnConnHandle, "Transactions", THIS.this_nModoTransacao)
        ENDIF
        RETURN loc_lOk
    ENDFUNC

ENDDEFINE
