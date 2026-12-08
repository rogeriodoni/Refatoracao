*====================================================================
* SigSerPrBO.prg
*
* Business Object para SigSerPr (Servicos do Produto)
* Tabela: sigserpr (cidchaves char(20) - PK, cods char(3), cpros char(14))
* Sub-formulario modal chamado de dentro do Cadastro de Produtos (SigCdPro)
* para gerenciar os servicos vinculados ao produto corrente.
* A descricao (Descs) nao existe na tabela sigserpr - vem do catalogo de
* servicos sigprser (cods char(3) + descs char(30)) pelo JOIN em Cods,
* conforme a query que o form PAI (SIGCDPRO) usa para montar crSigSerPr.
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigSerPrBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela sigserpr)
    this_cCidChaves = ""    && cidchaves char(20) - PK (fUniqueIds())
    this_cCpros     = ""    && cpros char(14) - FK para SigCdPro.CPros
    this_cCods      = ""    && cods char(3) - codigo do servico

    *-- Propriedade de apoio (NAO persistida em sigserpr - vem do lookup do catalogo de servicos)
    this_cDescs     = ""    && descs - descricao do servico

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigSerPr"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigSerPrBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna a chave primaria (cidchaves) para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Mapeia campos do cursor para as propriedades do BO
    * par_cAliasCursor: alias do cursor de origem (SELECT * do SQLEXEC)
    * this_cDescs eh de apoio (lookup no catalogo de servicos) e so eh
    * carregado quando o cursor de origem traz essa coluna
    *====================================================================
    PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidChaves = TratarNulo(cidchaves, "C")
            THIS.this_cCods      = TratarNulo(cods, "C")
            THIS.this_cCpros     = TratarNulo(cpros, "C")

            IF TYPE(par_cAliasCursor + ".descs") != "U"
                THIS.this_cDescs = TratarNulo(descs, "C")
            ELSE
                THIS.this_cDescs = ""
            ENDIF

            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - INSERT na tabela sigserpr
    * cidchaves eh gerado por fUniqueIds() (regra #22 - chave Fortyus)
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidChaves)
                THIS.this_cCidChaves = fUniqueIds()
            ENDIF

            loc_cSQL = "INSERT INTO sigserpr (cidchaves, cods, cpros)" + ;
                       " VALUES (" + ;
                       EscaparSQL(THIS.this_cCidChaves) + ", " + ;
                       EscaparSQL(THIS.this_cCods)      + ", " + ;
                       EscaparSQL(THIS.this_cCpros)      + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao incluir servi" + CHR(231) + "o do produto:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro em SigSerPrBO.Inserir:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE na tabela sigserpr (pela chave cidchaves)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE sigserpr SET" + ;
                       " cods  = " + EscaparSQL(THIS.this_cCods)  + "," + ;
                       " cpros = " + EscaparSQL(THIS.this_cCpros) + ;
                       " WHERE cidchaves = " + EscaparSQL(THIS.this_cCidChaves)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar servi" + CHR(231) + "o do produto:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro em SigSerPrBO.Atualizar:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Popula cursor_4c_Dados com os servicos do produto corrente
    *
    * TRANSCRICAO LITERAL da query do form PAI (SIGCDPRO). No legado este
    * cursor nao era montado pelo dialogo: o SIGCDPRO declarava
    *   lcQrySerPr = [select a.*, b.descs from sigserpr a join sigprser b
    *                 on a.cods = b.cods where a.cpros = ?pPro]
    *   .AddCursor('SigSerPr', 'cIdChaves', 'crSigSerPr', '', '', lcQrySerPr)
    * e o SIGSERPR.Init apenas ligava a grade a crSigSerPr. Como o form
    * migrado tem DataSession PRIVADA e fala com o banco pela propria camada
    * de dados, a consulta passa a morar AQUI - mesma adaptacao do dialogo
    * irmao SigPrCarBO.Buscar.
    *
    * POR QUE A DESCRICAO VEM DE sigprser (e NAO de SigCdSer):
    *   sigserpr so tem cidchaves/cods/cpros - descs nao existe la. O
    *   catalogo que o legado usa no JOIN eh sigprser (cods char(3) +
    *   descs char(30)), conforme a query acima. SigCdSer tambem tem
    *   cods + descs e por isso eh um sosia tentador, mas o legado NAO a
    *   usa - escolher por semelhanca de nome mudaria a origem do dado.
    *
    * JOIN (INNER) e SEM ORDER BY sao do legado: codigo de servico que nao
    * exista em sigprser nao aparece na grade, e a ordem eh a natural do
    * SELECT, como no "Select crSigSerPr / Go Top" do Init legado.
    *
    * Cursor SOMENTE-LEITURA do SQLEXEC eh suficiente: esta tela eh um
    * VISUALIZADOR (pcEscolha fixo em CONSULTAR no Init legado, When das
    * duas celulas sempre .F.), logo nenhuma celula da grade edita e nao ha
    * REPLACE/APPEND local a sustentar - a copia READWRITE exigida por grade
    * EDITAVEL nao se aplica aqui.
    *
    * PUBLIC (sem PROTECTED): o form chama THIS.this_oBusinessObject.Buscar()
    * de fora da classe - metodo protegido em qualquer nivel da heranca
    * estouraria "Property BUSCAR is not found" ao abrir a tela (regra #51).
    *====================================================================
    PROCEDURE Buscar(par_cCpros)
        LOCAL loc_cCpros, loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        *-- Produto pode vir por argumento (como o form chama) ou da propria
        *-- property, alimentada pelo InicializarForm
        loc_cCpros = IIF(VARTYPE(par_cCpros) = "C" AND !EMPTY(par_cCpros), ;
                         ALLTRIM(par_cCpros), ALLTRIM(THIS.this_cCpros))

        TRY
            *-- Fechar o alias ANTES do SQLEXEC: com o cursor ligado a grade,
            *-- SQLEXEC sobre buffer sujo falha com "Table buffer contains
            *-- uncommitted changes". O TABLEREVERT vai GUARDADO pelo
            *-- Buffering - sem buffering ele nao eh no-op, dispara o erro
            *-- 1586 "Function requires row or table buffering mode", e
            *-- cursor nascido de CREATE CURSOR/SQLEXEC tem Buffering = 1
            *-- (regra #52). USE IN fecha o alias mesmo com buffer sujo.
            IF USED("cursor_4c_Dados")
                IF CURSORGETPROP("Buffering", "cursor_4c_Dados") > 1
                    TABLEREVERT(.T., "cursor_4c_Dados")
                ENDIF
                USE IN cursor_4c_Dados
            ENDIF

            loc_cSQL = "SELECT a.cidchaves, a.cods, a.cpros, b.descs" + ;
                       "  FROM sigserpr a" + ;
                       "  JOIN sigprser b ON b.cods = a.cods" + ;
                       " WHERE a.cpros = " + EscaparSQL(loc_cCpros)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")

            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao buscar os servi" + CHR(231) + "os do produto:" + ;
                        CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro("Erro em SigSerPrBO.Buscar:" + CHR(13) + loc_oErro.Message + ;
                    " Ln=" + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
