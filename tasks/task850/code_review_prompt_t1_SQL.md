# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (2)
- [GRID-SQL] Campo 'descs' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIDCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODS

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES SQL
- [GRID-SQL] Campos no ControlSource que nao existem no CREATE CURSOR/SELECT
- [SQL-COLUNA] Nomes de colunas que NAO existem na tabela (validado contra banco real)
  - A mensagem mostra colunas VALIDAS - usar nome EXATO
  - Se sugere "voce quis dizer 'X'?", usar X
- [SQL-TABELA] Tabela inventada que nao existe no original
- [SQL-ASPAS] Aspas duplicadas ou concatenacao sem EscaparSQL
  - EscaparSQL() JA retorna com aspas. FormatarDataSQL() idem.
- [SQL-FILTRO-INVENTADO] Condicao WHERE inventada pela LLM - REMOVER
- [TRANSACAO-AVULSA] COMMIT/ROLLBACK sem BEGIN TRANSACTION - REMOVER

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos

### LINHAS SQL/CONTROLSOURCE DO CODIGO ORIGINAL (referencia):
  ControlSource = "crSigLcNv1.Descs"
  ControlSource = "crSigLcNv1.Cods"
		lcQuery = [Select Cods ] + ;
				    [From SigLcNv1 ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, [LocalBus]) < 1)

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcNv1.prg) - TRECHOS RELEVANTES PARA PASS SQL (1047 linhas total):

*-- Linhas 33 a 53:
33: * FASE 7/8 - Eventos Principais (Page1): BtnIncluirClick/BtnVisualizarClick/
34: *   BtnAlterarClick/BtnExcluirClick, ligados por BINDEVENT aos botoes
35: *   cmd_4c_Incluir/Visualizar/Alterar/Excluir em ConfigurarBotoesCrud (bind
36: *   junto com o handler, mesma regra da Fase 6). A chave lida da grade para
37: *   CarregarPorCodigo() eh cidchaves (PK tecnica), nao cods (chave de
38: *   negocio) - cursor_4c_Dados traz cidchaves mesmo sem Column ligada a ela.
39: *==============================================================================
40: 
41: DEFINE CLASS FormSigLcNv1 AS FormBase
42: 
43:     *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
44:     Height      = 600
45:     Width       = 1000
46:     Caption     = "Cadastro de Base de Localiza" + CHR(231) + CHR(227) + "o"
47:     AutoCenter  = .T.
48:     ShowWindow  = 1
49:     WindowType  = 1
50:     ControlBox  = .F.
51:     TitleBar    = 0
52:     Themes      = .F.
53:     BorderStyle = 2

*-- Linhas 234 a 252:
234:             .HighlightBackColor = RGB(255, 255, 255)
235:             .HighlightForeColor = RGB(15, 41, 104)
236:             .HighlightStyle    = 2
237:             .DeleteMark        = .F.
238:             .RecordMark        = .F.
239:             .RowHeight         = 16
240:             .ScrollBars        = 2
241:             .ReadOnly          = .T.
242:             .Visible           = .T.
243: 
244:             .Column1.Width = 80
245:             .Column1.Header1.Caption = "C" + CHR(243) + "digo"
246: 
247:             .Column2.Width = 150
248:             .Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
249:         ENDWITH
250: 
251:         THIS.TornarControlesVisiveis(loc_oPagina)
252:     ENDPROC

*-- Linhas 436 a 454:
436:             .Visible   = .T.
437:         ENDWITH
438: 
439:         *-- getCods -> txt_4c_Codigo (ControlSource = "crSigLcNv1.Cods" no legado,
440:         *-- cods char(2); Format="K!", SpecialEffect=1, Height=24, Width=31)
441:         loc_oPagina.AddObject("txt_4c_Codigo", "TextBox")
442:         WITH loc_oPagina.txt_4c_Codigo
443:             .Value         = ""
444:             .Format        = "K!"
445:             .MaxLength     = 2
446:             .Top           = 166
447:             .Left          = 443
448:             .Width         = 31
449:             .Height        = 24
450:             .FontName      = "Tahoma"
451:             .FontSize      = 8
452:             .ForeColor     = RGB(90, 90, 90)
453:             .BackColor     = RGB(255, 255, 255)
454:             .SpecialEffect = 1

*-- Linhas 474 a 492:
474:             .Visible   = .T.
475:         ENDWITH
476: 
477:         *-- getDescs -> txt_4c_Descricao (ControlSource = "crSigLcNv1.Descs" no legado,
478:         *-- descs char(20); Format="K!", SpecialEffect=1, Height=24, Width=179)
479:         loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
480:         WITH loc_oPagina.txt_4c_Descricao
481:             .Value         = ""
482:             .Format        = "K!"
483:             .MaxLength     = 20
484:             .Top           = 192
485:             .Left          = 443
486:             .Width         = 179
487:             .Height        = 24
488:             .FontName      = "Tahoma"
489:             .FontSize      = 8
490:             .ForeColor     = RGB(90, 90, 90)
491:             .BackColor     = RGB(255, 255, 255)
492:             .SpecialEffect = 1

*-- Linhas 563 a 596:
563:                 loc_lResultado = .T.
564:             ELSE
565:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
566: 
567:                 IF THIS.this_oBusinessObject.Buscar("")
568:                     loc_oGrid.RecordSource = "cursor_4c_Dados"
569:                     loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.cods"
570:                     loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"
571: 
572:                     loc_oGrid.Column1.Width = 80
573:                     loc_oGrid.Column2.Width = 150
574: 
575:                     loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
576:                     loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
577: 
578:                     THIS.FormatarGridLista(loc_oGrid)
579: 
580:                     IF USED("cursor_4c_Dados")
581:                         GO TOP IN cursor_4c_Dados
582:                     ENDIF
583:                     loc_oGrid.Refresh()
584: 
585:                     loc_lResultado = .T.
586:                 ELSE
587:                     loc_lResultado = .F.
588:                 ENDIF
589:             ENDIF
590:         CATCH TO loException
591:             MostrarErro("Erro ao carregar lista de Base de Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + ;
592:                 loException.Message, "FormSigLcNv1.CarregarLista")
593:             loc_lResultado = .F.
594:         ENDTRY
595: 
596:         RETURN loc_lResultado

*-- Linhas 696 a 752:
696:     * registro selecionado na grade (Grupo_op.Click do legado, ramo
697:     * PROCURAR/visualizacao). PUBLIC: exigido pelo BINDEVENT (regra #3/#17).
698:     *
699:     * A chave usada em CarregarPorCodigo() eh cidchaves (PK tecnica), nao
700:     * cods (chave de negocio) - SigLcNv1BO.CarregarPorCodigo espera
701:     * par_cCidchaves, e cursor_4c_Dados traz a coluna cidchaves mesmo sem
702:     * ela estar ligada a nenhuma Column do Grid.
703:     *===========================================================================
704:     PROCEDURE BtnVisualizarClick()
705:         LOCAL loc_cCidchaves
706:         loc_cCidchaves = ""
707: 
708:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
709:             SELECT cursor_4c_Dados
710:             loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
711:         ENDIF
712: 
713:         IF EMPTY(loc_cCidchaves)
714:             MsgAviso("Selecione um registro para visualizar.")
715:         ELSE
716:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
717:                 THIS.this_cModoAtual = "VISUALIZAR"
718:                 THIS.BOParaForm()
719:                 THIS.HabilitarCampos(.F.)
720:                 THIS.AjustarBotoesPorModo()
721:                 THIS.AlternarPagina(2)
722:             ENDIF
723:         ENDIF
724:     ENDPROC
725: 
726:     *===========================================================================
727:     * BtnAlterarClick - Abre a Page2 para alterar o registro selecionado na
728:     * grade (Grupo_op.Click do legado, ramo ALTERAR). PUBLIC: exigido pelo
729:     * BINDEVENT (regra #3/#17).
730:     *===========================================================================
731:     PROCEDURE BtnAlterarClick()
732:         LOCAL loc_cCidchaves
733:         loc_cCidchaves = ""
734: 
735:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
736:             SELECT cursor_4c_Dados
737:             loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
738:         ENDIF
739: 
740:         IF EMPTY(loc_cCidchaves)
741:             MsgAviso("Selecione um registro para alterar.")
742:         ELSE
743:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
744:                 THIS.this_oBusinessObject.EditarRegistro()
745:                 THIS.this_cModoAtual = "ALTERAR"
746:                 THIS.BOParaForm()
747:                 THIS.HabilitarCampos(.T.)
748:                 THIS.AjustarBotoesPorModo()
749:                 THIS.AlternarPagina(2)
750:             ENDIF
751:         ENDIF
752:     ENDPROC

*-- Linhas 759 a 782:
759:     PROCEDURE BtnExcluirClick()
760:         LOCAL loc_cCidchaves, loc_cCods
761:         loc_cCidchaves = ""
762:         loc_cCods      = ""
763: 
764:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
765:             SELECT cursor_4c_Dados
766:             loc_cCidchaves = ALLTRIM(cursor_4c_Dados.cidchaves)
767:             loc_cCods      = ALLTRIM(cursor_4c_Dados.cods)
768:         ENDIF
769: 
770:         IF EMPTY(loc_cCidchaves)
771:             MsgAviso("Selecione um registro para excluir.")
772:         ELSE
773:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cCidchaves)
774:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o da Base de Localiza" + ;
775:                     CHR(231) + CHR(227) + "o [" + loc_cCods + "]?", ;
776:                     "Confirmar Exclus" + CHR(227) + "o")
777:                     IF THIS.this_oBusinessObject.Excluir()
778:                         MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
779:                         THIS.CarregarLista()
780:                     ENDIF
781:                 ENDIF
782:             ENDIF

*-- Linhas 882 a 914:
882: 
883:         *-- Voltar para a Lista PRIMEIRO: AlternarPagina(1) recarrega o Grid
884:         *-- e faz GO TOP, entao posicionar antes seria descartado.
885:         THIS.AlternarPagina(1)
886: 
887:         IF !EMPTY(loc_cBusca) AND USED("cursor_4c_Dados")
888:             SELECT cursor_4c_Dados
889:             loc_nRecAnterior = RECNO("cursor_4c_Dados")
890: 
891:             LOCATE FOR UPPER(ALLTRIM(cursor_4c_Dados.cods)) == UPPER(loc_cBusca)
892: 
893:             IF !FOUND()
894:                 *-- Nao achou: devolve o cursor a posicao anterior em vez de
895:                 *-- deixar a grade em EOF.
896:                 IF BETWEEN(loc_nRecAnterior, 1, RECCOUNT("cursor_4c_Dados"))
897:                     GO loc_nRecAnterior IN cursor_4c_Dados
898:                 ELSE
899:                     GO TOP IN cursor_4c_Dados
900:                 ENDIF
901:             ENDIF
902: 
903:             THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
904:         ENDIF
905:     ENDPROC
906: 
907:     *===========================================================================
908:     * FormParaBO - Transfere os campos da Page2 para o Business Object
909:     *
910:     * cidchaves (PK tecnica) NAO vem da tela: no Incluir o proprio
911:     * SigLcNv1BO.Inserir() a gera com fUniqueIds(); no Alterar ela ja foi
912:     * carregada por CarregarPorCodigo().
913:     *===========================================================================
914:     PROTECTED PROCEDURE FormParaBO()


### BO (C:\4c\projeto\app\classes\SigLcNv1BO.prg):
*====================================================================
* SigLcNv1BO.prg
*
* Business Object para Cadastro de Base de Localizacao
* Tabela principal: SigLcNv1 (cidchaves PK Fortyus, cods chave de negocio)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcNv1BO AS BusinessBase

    *-- Propriedades da entidade (SigLcNv1)
    this_cCidchaves = ""   && cidchaves char(20) - PK tecnica (UUID fUniqueIds)
    this_cCods      = ""   && cods char(2)       - codigo
    this_cDescs     = ""   && descs char(20)     - descricao

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = "SigLcNv1"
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
    * CarregarDoCursor - Mapeia campos do cursor crSigLcNv1 para as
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
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * ValidarDados - Transcrito de Pagina.Dados.Grupo_Salva.Salva.Click
    * (SIGLCNV1.SCX):
    *   1) Codigo obrigatorio ("Codigo Invalido!!!")
    *   2) Descricao obrigatoria ("Descricao Invalida!!!")
    *   3) Em INSERIR, nao pode existir outro registro com o mesmo Codigo
    *      (lcQuery "Select Cods From SigLcNv1 Where Cods = ...")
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
                loc_cSQL = "SELECT Cods FROM SigLcNv1 WHERE Cods = " + EscaparSQL(ALLTRIM(THIS.this_cCods))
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
    * Inserir - INSERT em SigLcNv1. Gera cidchaves via fUniqueIds()
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cCidchaves = fUniqueIds()

            loc_cSQL = "INSERT INTO SigLcNv1 (cidchaves, cods, descs) VALUES (" + ;
                EscaparSQL(THIS.this_cCidchaves)      + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCods))  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cDescs)) + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE em SigLcNv1 pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigLcNv1 SET" + ;
                " cods = "  + EscaparSQL(ALLTRIM(THIS.this_cCods))  + "," + ;
                " descs = " + EscaparSQL(ALLTRIM(THIS.this_cDescs)) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - DELETE em SigLcNv1 pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigLcNv1 WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao excluir Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao excluir Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Lista registros no cursor_4c_Dados (grid da Lista).
    * Fiel ao legado (AddCursor sem filtro), ordenado por Cods (campo de
    * busca/procura - getCods.plprocurar = .T., msv_procurar faz
    * LocateCursor por Cods)
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, cods, descs FROM SigLcNv1"

            IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
                loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
            ENDIF

            loc_cSQL = loc_cSQL + " ORDER BY cods"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao buscar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao buscar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega um registro pela chave primaria
    * (cidchaves)
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cCidchaves)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "SELECT cidchaves, cods, descs FROM SigLcNv1" + ;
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
            MsgErro("Erro ao carregar Base de Localiza" + CHR(231) + CHR(227) + "o:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

