*====================================================================
* SigLcNv2BO.prg
*
* Business Object para Cadastro de Nivel de Localizacao
* Tabela principal: SigLcNv2 (cidchaves PK Fortyus, cods chave de negocio)
* Nivel (text) guarda em XML os registros marcados de SigLcNv1
* (fCursorToXml/fXmlToCursor - ver MontaGradeNivel no form)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcNv2BO AS BusinessBase

    *-- Propriedades da entidade (SigLcNv2)
    this_cCidchaves = ""   && cidchaves char(20) - PK tecnica (UUID fUniqueIds)
    this_cCods      = ""   && cods char(2)       - codigo
    this_cDescs     = ""   && descs char(20)     - descricao
    this_cNivel     = ""   && nivel text         - XML dos niveis marcados (CrSigLcNv1)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = "SigLcNv2"
        THIS.this_cCampoChave = "cidchaves"
        RETURN .T.
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidchaves)
    ENDPROC

    *====================================================================
    * LimparDados - Limpa propriedades da entidade (chamado por
    * NovoRegistro/CancelarEdicao da BusinessBase). Sem este override,
    * this_cCidchaves/this_cNivel de um registro anterior (Alterar/
    * Visualizar) vazam para o proximo Incluir.
    *====================================================================
    PROCEDURE LimparDados()
        DODEFAULT()
        THIS.this_cCidchaves = ""
        THIS.this_cCods      = ""
        THIS.this_cDescs     = ""
        THIS.this_cNivel     = ""
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Mapeia campos do cursor crSigLcNv2 para as
    * propriedades do BO
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidchaves = NVL(cidchaves, "")
            THIS.this_cCods      = NVL(cods, "")
            THIS.this_cDescs     = NVL(descs, "")
            THIS.this_cNivel     = NVL(nivel, "")
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * ValidarDados - Transcrito de Pagina.Dados.Grupo_Salva.Salva.Click
    * (SIGLCNV2.SCX):
    *   1) Codigo obrigatorio ("Codigo Invalido!!!")
    *   2) Descricao obrigatoria ("Descricao Invalida!!!")
    *   3) Em INSERIR, nao pode existir outro registro com o mesmo Codigo
    *      (lcQuery "Select Cods From SigLcNv2 Where Cods = ...")
    *====================================================================
    PROCEDURE ValidarDados()
        LOCAL loc_lValido, loc_cSQL, loc_nResultado
        loc_lValido = .T.

        IF EMPTY(ALLTRIM(THIS.this_cCods))
            THIS.this_cMensagemErro = "C" + CHR(243) + "digo Inv" + CHR(225) + "lido!!!"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND EMPTY(ALLTRIM(THIS.this_cDescs))
            THIS.this_cMensagemErro = "Descri" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
            loc_lValido = .F.
        ENDIF

        IF loc_lValido AND THIS.this_lNovoRegistro
            TRY
                loc_cSQL = "SELECT Cods FROM SigLcNv2 WHERE Cods = " + EscaparSQL(ALLTRIM(THIS.this_cCods))
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Duplicata")

                IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Duplicata") > 0
                    THIS.this_cMensagemErro = "C" + CHR(243) + "digo J" + CHR(225) + " Cadastrado!!!"
                    loc_lValido = .F.
                ENDIF
            CATCH TO loc_oErro
                THIS.this_cMensagemErro = loc_oErro.Message
                loc_lValido = .F.
            ENDTRY

            IF USED("cursor_4c_Duplicata")
                USE IN cursor_4c_Duplicata
            ENDIF
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *====================================================================
    * MontarXMLNiveis - Serializa cursor_4c_Niveis (grade de marcacao da
    * Page2, montada por CarregarGradeNiveis) para this_cNivel. Transcrito
    * de Pagina.Dados.Grupo_Salva.Salva.Click (SIGLCNV2.SCX):
    *   Replace all PkChaves With lcChaves in CrSigLcNv1
    *   = fCursorToXml('CrSigLcNv1', @lcXML, .f., .f., 0)
    * CURSORTOXML com SCHEMA (nSchemaFlag=1): sem schema, XMLTOCURSOR
    * (fxmltocursor.prg, regra #27) infere tipo pelo conteudo e estraga
    * zero a esquerda / vira Logico - quem grava tem de gravar com schema.
    *====================================================================
    PROTECTED PROCEDURE MontarXMLNiveis()
        LOCAL loc_cXML
        loc_cXML = ""

        IF USED("cursor_4c_Niveis")
            SELECT cursor_4c_Niveis
            REPLACE ALL pkchaves WITH PADR(THIS.this_cCidchaves, 20)
            GO TOP
            *-- nFlags = 0 e nRecords = 0 sao OBRIGATORIOS. MEDIDO no VFP9
            *-- (automation\medir_cursortoxml_flags.prg), cursor de 3 linhas:
            *--
            *--   nFlags  nRecords  resultado
            *--   ------  --------  ------------------------------------------
            *--   512     0 ou 1    len = 0  -> XML **VAZIO**, nada eh gravado
            *--     0        1      344 chars, **1 linha** so
            *--     0        0      658 chars, 3 linhas, schema OK, round-trip
            *--
            *-- Estava (1, 512, 1): o 512 fazia a funcao devolver string vazia
            *-- EM SILENCIO - compila limpo, nao estoura, e a marcacao de
            *-- niveis do usuario nunca chegava ao banco (coluna <nivel> em
            *-- branco). Ao Alterar nao havia o que remarcar na grade
            *-- (erro410). O nRecords = 1 ainda serializaria so a 1a linha.
            CURSORTOXML("cursor_4c_Niveis", "loc_cXML", 1, 0, 0, "SchNiveis")

            *-- A atribuicao fica DENTRO do IF: com o cursor fechado,
            *-- escrever "" aqui faria o UPDATE de Atualizar() APAGAR o
            *-- XML ja gravado do registro (perda silenciosa).
            THIS.this_cNivel = loc_cXML
        ENDIF
    ENDPROC

    *====================================================================
    * Inserir - INSERT em SigLcNv2. Gera cidchaves via fUniqueIds()
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cCidchaves = fUniqueIds()
            THIS.MontarXMLNiveis()

            loc_cSQL = "INSERT INTO SigLcNv2 (cidchaves, cods, descs, nivel) VALUES (" + ;
                EscaparSQL(THIS.this_cCidchaves)      + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCods))  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cDescs)) + ", " + ;
                EscaparSQL(THIS.this_cNivel)          + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE em SigLcNv2 pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.MontarXMLNiveis()

            loc_cSQL = "UPDATE SigLcNv2 SET" + ;
                " cods = "  + EscaparSQL(ALLTRIM(THIS.this_cCods))  + "," + ;
                " descs = " + EscaparSQL(ALLTRIM(THIS.this_cDescs)) + "," + ;
                " nivel = " + EscaparSQL(THIS.this_cNivel) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - DELETE em SigLcNv2 pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigLcNv2 WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao excluir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Lista registros no cursor_4c_Dados (grid da Lista).
    * Fiel ao legado (AddCursor), ordenado por Cods (campo de
    * busca/procura - getCods.plprocurar = .T., msv_procurar faz
    * LocateCursor por Cods). Nivel (memo XML) nao entra na lista.
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, cods, descs FROM SigLcNv2"

            IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
                loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
            ENDIF

            loc_cSQL = loc_cSQL + " ORDER BY cods"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao buscar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega um registro pela chave primaria
    * (cidchaves). Inclui Nivel (XML das marcas de SigLcNv1) para
    * reconstruir a grade de marcacao no form.
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCidchaves)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, cods, descs, nivel FROM SigLcNv2" + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(par_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
                loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                THIS.this_lNovoRegistro = .F.
            ENDIF

            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarGradeNiveis - Monta cursor_4c_Niveis com TODOS os niveis
    * de SigLcNv1 (Marcas=0) e sobrepoe as marcas gravadas em
    * this_cNivel (XML). Transcrito de montagradenivel +
    * Pagina.Lista.Grupo_op.Click (SIGLCNV2.SCX):
    *   Select 0 as Marcas, Cods, Descs, cidchaves, Space(20) as PkChaves
    *       from SigLcNv1
    *   (If Not Empty(Nivel)) fXmlToCursor + Update ... Set Marcas Where Cods
    * Chamado pelo Form ao entrar na Page2 (Incluir/Alterar/Visualizar).
    *====================================================================
    PROCEDURE CarregarGradeNiveis()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cCods, loc_lMarcado
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT CAST(0 AS INT) AS Marcas, cods, descs, cidchaves," + ;
                " CAST(SPACE(20) AS CHAR(20)) AS pkchaves FROM SigLcNv1 ORDER BY cods"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_NiveisSQL")

            IF loc_nResultado >= 0
                *-- Cursor de SQL pass-through nasce SOMENTE-LEITURA: o
                *-- CheckBox da Column3 (Marcas) renderiza mas a celula nunca
                *-- entra em edicao, e o UPDATE das marcas abaixo, o REPLACE
                *-- do toggle (ChkNivelKeyPress) e o REPLACE ALL de pkchaves
                *-- em MontarXMLNiveis estourariam "cursor is read-only".
                *-- Converter para cursor LOCAL READWRITE (a grade eh
                *-- desvinculada pelo Form ANTES desta chamada, senao fechar
                *-- o alias destruiria o chk_4c_Check1 da Column3).
                IF USED("cursor_4c_Niveis")
                    USE IN cursor_4c_Niveis
                ENDIF

                SELECT * FROM cursor_4c_NiveisSQL ;
                    INTO CURSOR cursor_4c_Niveis READWRITE

                IF USED("cursor_4c_NiveisSQL")
                    USE IN cursor_4c_NiveisSQL
                ENDIF

                IF !EMPTY(ALLTRIM(NVL(THIS.this_cNivel, ""))) ;
                    AND fXmlToCursor(THIS.this_cNivel, "cursor_4c_NiveisAux", .F.) >= 0 ;
                    AND USED("cursor_4c_NiveisAux")

                    SELECT cursor_4c_NiveisAux
                    SCAN
                        loc_cCods = PADR(NVL(cursor_4c_NiveisAux.Cods, ""), 2)

                        IF VARTYPE(cursor_4c_NiveisAux.Marcas) = "L"
                            loc_lMarcado = cursor_4c_NiveisAux.Marcas
                        ELSE
                            loc_lMarcado = (NVL(cursor_4c_NiveisAux.Marcas, 0) <> 0)
                        ENDIF

                        IF loc_lMarcado
                            UPDATE cursor_4c_Niveis SET Marcas = 1 WHERE cods = m.loc_cCods
                        ENDIF

                        SELECT cursor_4c_NiveisAux
                    ENDSCAN
                ENDIF

                IF USED("cursor_4c_NiveisAux")
                    USE IN cursor_4c_NiveisAux
                ENDIF

                SELECT cursor_4c_Niveis
                GO TOP
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao carregar n" + CHR(237) + "veis:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao carregar n" + CHR(237) + "veis:" + CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_NiveisAux")
                USE IN cursor_4c_NiveisAux
            ENDIF
            IF USED("cursor_4c_NiveisSQL")
                USE IN cursor_4c_NiveisSQL
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE
