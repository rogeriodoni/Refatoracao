# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (3)
- [GRID-SQL] Campo 'descs' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIDCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: 1, CODS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CURSOR_4C_NIVE' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: 1, CODS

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
  ControlSource = "crSigLcNv3.Descs"
  DeleteMark = .F.
  Column2.ControlSource = ""
  ControlSource = "crSigLcNv3.Cods"
lnOldSel = Select()
Select CrSigLcNv2
Select Marcas, Cods, Descs From CrSigLcNv2 Where 1=0 Into Cursor CrAux ReadWrite
Select CrSigLcNv3				
	Select CrAux
		Update CrSigLcNv2 set Marcas =  CrAux.Marcas Where Cods = CrAux.Cods
		Select CrAux	
Select CrSigLcNv2
Select(lnOldSel)
lcQuery = [Select 0 as Marcas, Cods, Descs, cidchaves, Space(20) As PkChaves from SigLcNv2 ]
Thisform.poDatamgr.SqlExecute(lcQuery,[crSigLcNv2])
	.column1.ControlSource = [crSigLcNv2.Descs]
	.column2.ControlSource = [crSigLcNv2.Cods]
	.column3.ControlSource = [crSigLcNv2.Marcas]
		lcQuery = [Select Cods ] + ;
				    [From SigLcNv3 ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, [LocalBus]) < 1)
	Select CrSigLcNv2
	Select CrSigLcNv3

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcNv3.prg) - TRECHOS RELEVANTES PARA PASS SQL (1096 linhas total):

*-- Linhas 349 a 367:
349:             .HighlightBackColor = RGB(255, 255, 255)
350:             .HighlightForeColor = RGB(15, 41, 104)
351:             .HighlightStyle     = 2
352:             .DeleteMark         = .F.
353:             .RecordMark         = .F.
354:             .RowHeight          = 16
355:             .ScrollBars         = 2
356:             .GridLines          = 3
357:             .Visible            = .T.
358:         ENDWITH
359:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
360: 
361:         THIS.TornarControlesVisiveis(loc_oPagina)
362:     ENDPROC
363: 
364:     *===========================================================================
365:     * ConfigurarPaginaDados - Page2 (Dados): faixa de cabecalho (identica a
366:     * Page1, regra #11) + container de botoes de acao (Confirmar/Cancelar) +
367:     * campos Codigo/Descricao + grade de niveis de localizacao (marcacao via

*-- Linhas 553 a 591:
553:         *-- checkbox. Posicao transcrita do SCX (Top=190/Left=357 +29 compensacao).
554:         *-- NOTA: form sem lookups (fwbuscaext/sigacess) - comportamento.json
555:         *-- confirma temLookup=false em todos os metodos; a unica "busca" eh
556:         *-- LocateCursor no modo PROCURAR (ja tratado em BtnBuscarClick).
557:         *-- RecordSource/ControlSource NAO sao ligados aqui (regra #41: o
558:         *-- cursor_4c_Niveis so existe apos BO.CarregarGradeNiveis, chamado
559:         *-- por THIS.VincularGradeNiveis() ao entrar em Incluir/Alterar/
560:         *-- Visualizar) - aqui so a estrutura estatica das colunas.
561:         loc_oPagina.AddObject("grd_4c_Nivel", "Grid")
562:         loc_oPagina.grd_4c_Nivel.ColumnCount = 3
563:         WITH loc_oPagina.grd_4c_Nivel
564:             .Top                = 219
565:             .Left               = 357
566:             .Width              = 320
567:             .Height             = 387
568:             .FontName           = "Verdana"
569:             .FontSize           = 8
570:             .ForeColor          = RGB(90, 90, 90)
571:             .BackColor          = RGB(255, 255, 255)
572:             .GridLineColor      = RGB(238, 238, 238)
573:             .HighlightBackColor = RGB(255, 255, 255)
574:             .HighlightForeColor = RGB(15, 41, 104)
575:             .HighlightStyle     = 2
576:             .DeleteMark         = .F.
577:             .RecordMark         = .F.
578:             .RowHeight          = 16
579:             .ScrollBars         = 2
580:             .GridLines          = 3
581:             .Visible            = .T.
582:         ENDWITH
583: 
584:         *-- Column1 (Localizacao/descs) e Column2 (Codigo/cods) somente leitura
585:         *-- (legado: Column1.Text1.When / Column2.Text1.When = Return .F.)
586:         loc_oPagina.grd_4c_Nivel.Column1.ReadOnly = .T.
587:         loc_oPagina.grd_4c_Nivel.Column2.ReadOnly = .T.
588: 
589:         *-- Column3 (Marcas) - checkbox de marcacao (regra #18: AddObject +
590:         *-- CurrentControl + Sparse=.F. + ReadOnly=.F. DEPOIS do Grid.ReadOnly)
591:         loc_oPagina.grd_4c_Nivel.Column3.AddObject("chk_4c_Check1", "CheckBox")

*-- Linhas 605 a 644:
605: 
606:         THIS.TornarControlesVisiveis(loc_oPagina)
607:     ENDPROC
608: 
609:     *===========================================================================
610:     * CarregarLista - Popula cursor_4c_Dados (CorBO.Buscar) e liga o Grid da
611:     * Page1. ControlSource/Header APOS RecordSource (regras #41/#48: ligar
612:     * antes do cursor existir estoura "Alias is not found" no Init; o
613:     * RecordSource reseta Header/ControlSource atribuidos antes dele).
614:     *===========================================================================
615:     PROCEDURE CarregarLista()
616:         LOCAL loc_lResultado, loc_oGrid
617:         loc_lResultado = .F.
618: 
619:         TRY
620:             IF !THIS.this_oBusinessObject.Buscar("")
621:                 loc_lResultado = .F.
622:             ELSE
623:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
624: 
625:                 loc_oGrid.ColumnCount  = 2
626:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
627: 
628:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.cods"
629:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"
630: 
631:                 loc_oGrid.Column1.Width = 80
632:                 loc_oGrid.Column2.Width = 795
633: 
634:                 loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
635:                 loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
636: 
637:                 THIS.FormatarGridLista(loc_oGrid)
638:                 loc_lResultado = .T.
639:             ENDIF
640: 
641:         CATCH TO loException
642:             MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
643:                 "Linha: " + TRANSFORM(loException.LineNo), ;
644:                 "FormSigLcNv3.CarregarLista")

*-- Linhas 682 a 724:
682: 
683:         RETURN loc_lResultado
684:     ENDPROC
685: 
686:     *===========================================================================
687:     * VincularGradeNiveis - Popula cursor_4c_Niveis (BO.CarregarGradeNiveis,
688:     * que ja mescla this_cNivel/XML nas marcas) e liga o Grid de niveis de
689:     * localizacao da Page2. RecordSource/ControlSource/Header SO depois de
690:     * o cursor existir (regra #41) - por isso nao entra em ConfigurarPagina-
691:     * Dados. Chamado por BtnIncluirClick/BtnAlterarClick/BtnVisualizarClick,
692:     * sempre com a Page2 ja ativa.
693:     *===========================================================================
694:     PROCEDURE VincularGradeNiveis()
695:         LOCAL loc_lResultado, loc_oGrid
696:         loc_lResultado = .F.
697: 
698:         TRY
699:             IF !THIS.this_oBusinessObject.CarregarGradeNiveis()
700:                 loc_lResultado = .F.
701:             ELSE
702:                 loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel
703: 
704:                 loc_oGrid.ColumnCount  = 3
705:                 loc_oGrid.RecordSource = "cursor_4c_Niveis"
706: 
707:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Niveis.descs"
708:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Niveis.cods"
709:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Niveis.marcas"
710: 
711:                 loc_oGrid.Column1.Width = 190
712:                 loc_oGrid.Column2.Width = 60
713:                 loc_oGrid.Column3.Width = 50
714: 
715:                 loc_oGrid.Column1.Header1.Caption = "Localiza" + CHR(231) + CHR(227) + "o"
716:                 loc_oGrid.Column2.Header1.Caption = "C" + CHR(243) + "digo"
717:                 loc_oGrid.Column3.Header1.Caption = ""
718: 
719:                 *-- Column3.ReadOnly: so marca em INCLUIR/ALTERAR (legado:
720:                 *-- Check1.When = InList(pcEscolha,'INSERIR','ALTERAR'))
721:                 loc_oGrid.Column3.CurrentControl = "chk_4c_Check1"
722:                 loc_oGrid.Column3.Sparse         = .F.
723:                 loc_oGrid.Column3.ReadOnly       = !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
724: 

*-- Linhas 779 a 799:
779:     ENDPROC
780: 
781:     *===========================================================================
782:     * FormParaBO - Override de FormBase (hook PROTECTED vazio). Transfere
783:     * os campos digitados da Page2 para o BO antes de Salvar(). A marcacao
784:     * dos niveis (cursor_4c_Niveis) ja esta no BO.MontarXMLNiveis(), chamada
785:     * internamente por Inserir()/Atualizar() - nao precisa repetir aqui.
786:     *===========================================================================
787:     PROTECTED PROCEDURE FormParaBO()
788:         LOCAL loc_oPagina
789:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
790: 
791:         THIS.this_oBusinessObject.this_cCodigo    = ALLTRIM(loc_oPagina.txt_4c_Codigo.Value)
792:         THIS.this_oBusinessObject.this_cDescricao = ALLTRIM(loc_oPagina.txt_4c_Descricao.Value)
793:     ENDPROC
794: 
795:     *===========================================================================
796:     * HabilitarCampos - Habilita/desabilita os campos editaveis da Page2.
797:     * Transcrito do When de cada campo (SIGLCNV3.SCX):
798:     *   getCods.When  = InList(pcEscolha,'INSERIR','PROCURAR')   (plprocurar=.T.)
799:     *   getDescs.When = generico fwget (plProcurar nao setado)  = InList(pcEscolha,'INSERIR','ALTERAR')

*-- Linhas 855 a 904:
855:     *===========================================================================
856:     PROCEDURE BtnVisualizarClick()
857:         LOCAL loc_cChave
858:         loc_cChave = ""
859: 
860:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
861:             SELECT cursor_4c_Dados
862:             loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
863:         ENDIF
864: 
865:         IF EMPTY(loc_cChave)
866:             MsgAviso("Selecione um registro para visualizar.")
867:         ELSE
868:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
869:                 THIS.this_cModoAtual = "VISUALIZAR"
870:                 THIS.BOParaForm()
871:                 THIS.HabilitarCampos(.F.)
872:                 THIS.AjustarBotoesPorModo()
873:                 THIS.AlternarPagina(2)
874:                 THIS.VincularGradeNiveis()
875:             ENDIF
876:         ENDIF
877:     ENDPROC
878: 
879:     *===========================================================================
880:     * BtnAlterarClick - Abre Page2 para alterar o registro selecionado
881:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
882:     *===========================================================================
883:     PROCEDURE BtnAlterarClick()
884:         LOCAL loc_cChave
885:         loc_cChave = ""
886: 
887:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
888:             SELECT cursor_4c_Dados
889:             loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
890:         ENDIF
891: 
892:         IF EMPTY(loc_cChave)
893:             MsgAviso("Selecione um registro para alterar.")
894:         ELSE
895:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
896:                 THIS.this_oBusinessObject.EditarRegistro()
897:                 THIS.this_cModoAtual = "ALTERAR"
898:                 THIS.BOParaForm()
899:                 THIS.HabilitarCampos(.T.)
900:                 THIS.AjustarBotoesPorModo()
901:                 THIS.AlternarPagina(2)
902:                 THIS.VincularGradeNiveis()
903:             ENDIF
904:         ENDIF

*-- Linhas 911 a 934:
911:     PROCEDURE BtnExcluirClick()
912:         LOCAL loc_cChave, loc_cCodigo
913:         loc_cChave  = ""
914:         loc_cCodigo = ""
915: 
916:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
917:             SELECT cursor_4c_Dados
918:             loc_cChave  = ALLTRIM(cursor_4c_Dados.cidchaves)
919:             loc_cCodigo = ALLTRIM(cursor_4c_Dados.cods)
920:         ENDIF
921: 
922:         IF EMPTY(loc_cChave)
923:             MsgAviso("Selecione um registro para excluir.")
924:         ELSE
925:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
926:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do n" + CHR(237) + "vel [" + loc_cCodigo + "]?", ;
927:                     "Confirmar Exclus" + CHR(227) + "o")
928:                     IF THIS.this_oBusinessObject.Excluir()
929:                         MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
930:                         THIS.CarregarLista()
931:                     ENDIF
932:                 ENDIF
933:             ENDIF
934:         ENDIF

*-- Linhas 964 a 997:
964:     ENDPROC
965: 
966:     *===========================================================================
967:     * BtnSalvarClick - Confirma a acao atual (Pagina.Dados). Transcrito de
968:     * Grupo_Salva.Salva.Click (SIGLCNV3.SCX): em modo PROCURAR nao grava -
969:     * localiza o Codigo digitado em cursor_4c_Dados (msv_procurar faz
970:     * LocateCursor por Cods) e volta para a Lista. Em INCLUIR/ALTERAR,
971:     * valida e salva via BO.
972:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
973:     *===========================================================================
974:     PROCEDURE BtnSalvarClick()
975:         LOCAL loc_cCodigo
976: 
977:         IF THIS.this_cModoAtual == "PROCURAR"
978:             loc_cCodigo = ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c_Codigo.Value)
979:             THIS.AlternarPagina(1)
980: 
981:             IF !EMPTY(loc_cCodigo) AND USED("cursor_4c_Dados")
982:                 SELECT cursor_4c_Dados
983:                 LOCATE FOR ALLTRIM(cods) == loc_cCodigo
984:                 THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
985:             ENDIF
986: 
987:             RETURN
988:         ENDIF
989: 
990:         IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
991:             RETURN
992:         ENDIF
993: 
994:         THIS.FormParaBO()
995: 
996:         IF THIS.this_oBusinessObject.Salvar()
997:             MsgInfo("Registro salvo com sucesso!")

*-- Linhas 1024 a 1045:
1024:     *   Replace crSigLcNv2.Marcas With IIf(crSigLcNv2.Marcas == 0,1,0)
1025:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1026:     *===========================================================================
1027:     PROCEDURE ChkNivelKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1028:         IF INLIST(par_nKeyCode, 13, 32)
1029:             IF USED("cursor_4c_Niveis")
1030:                 SELECT cursor_4c_Niveis
1031:                 REPLACE Marcas WITH IIF(Marcas == 0, 1, 0)
1032:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel.Refresh()
1033:             ENDIF
1034:             NODEFAULT
1035:         ENDIF
1036:     ENDPROC
1037: 
1038:     *===========================================================================
1039:     * ChkNivelDblClick - Duplo clique equivale a Enter (legado: o MouseUp
1040:     * do Check1 chama o proprio evento de tecla com codigo 13 e shift 0,
1041:     * seguido de NoDefault)
1042:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1043:     *===========================================================================
1044:     PROCEDURE ChkNivelDblClick()
1045:         THIS.ChkNivelKeyPress(13, 0)

*-- Linhas 1080 a 1096:
1080:     PROCEDURE Destroy()
1081:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1082:             THIS.this_oBusinessObject = .NULL.
1083:         ENDIF
1084: 
1085:         IF USED("cursor_4c_Dados")
1086:             USE IN cursor_4c_Dados
1087:         ENDIF
1088: 
1089:         IF USED("cursor_4c_Niveis")
1090:             USE IN cursor_4c_Niveis
1091:         ENDIF
1092: 
1093:         DODEFAULT()
1094:     ENDPROC
1095: 
1096: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigLcNv3BO.prg):
*====================================================================
* SigLcNv3BO.prg
*
* Business Object para Cadastro de Nivel de Localizacao
* Tabela principal: SigLcNv3 (cidchaves PK)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcNv3BO AS BusinessBase

	*-- Propriedades da entidade (SigLcNv3)
	this_cCidchaves   = ""   && cidchaves char(20) - PK (gerado por fUniqueIds)
	this_cCodigo      = ""   && cods char(2)       - Codigo do nivel
	this_cDescricao   = ""   && descs char(20)     - Descricao do nivel
	this_cNivel       = ""   && nivel text         - XML com marcacoes do cursor SigLcNv2 (crSigLcNv2.Marcas)

	*====================================================================
	* Init - Inicializa Business Object
	*====================================================================
	PROCEDURE Init()
		DODEFAULT()
		THIS.this_cTabela     = "SigLcNv3"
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
		THIS.this_cCodigo    = ""
		THIS.this_cDescricao = ""
		THIS.this_cNivel     = ""
	ENDPROC

	*====================================================================
	* CarregarDoCursor - Mapeia campos do cursor crSigLcNv3 para as
	* propriedades do BO
	*====================================================================
	PROCEDURE CarregarDoCursor(par_cAliasCursor)
		LOCAL loc_lResultado
		loc_lResultado = .F.

		IF USED(par_cAliasCursor)
			SELECT (par_cAliasCursor)
			THIS.this_cCidchaves = NVL(cidchaves, "")
			THIS.this_cCodigo    = NVL(cods, "")
			THIS.this_cDescricao = NVL(descs, "")
			THIS.this_cNivel     = NVL(nivel, "")
			loc_lResultado = .T.
		ENDIF

		RETURN loc_lResultado
	ENDPROC

	*====================================================================
	* ValidarDados - Transcrito de Pagina.Dados.Grupo_Salva.Salva.Click
	* (SIGLCNV3.SCX):
	*   1) Codigo obrigatorio ("Codigo Invalido!!!")
	*   2) Descricao obrigatoria ("Descricao Invalida!!!")
	*   3) Em INSERIR, nao pode existir outro registro com o mesmo Codigo
	*      (lcQuery "Select Cods From SigLcNv3 Where Cods = ...")
	*====================================================================
	PROCEDURE ValidarDados()
		LOCAL loc_lValido, loc_cSQL, loc_nResultado
		loc_lValido = .T.

		IF EMPTY(ALLTRIM(THIS.this_cCodigo))
			THIS.this_cMensagemErro = "C" + CHR(243) + "digo Inv" + CHR(225) + "lido!!!"
			loc_lValido = .F.
		ENDIF

		IF loc_lValido AND EMPTY(ALLTRIM(THIS.this_cDescricao))
			THIS.this_cMensagemErro = "Descri" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
			loc_lValido = .F.
		ENDIF

		IF loc_lValido AND THIS.this_lNovoRegistro
			TRY
				loc_cSQL = "SELECT Cods FROM SigLcNv3 WHERE Cods = " + EscaparSQL(ALLTRIM(THIS.this_cCodigo))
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
	* de Pagina.Dados.Grupo_Salva.Salva.Click (SIGLCNV3.SCX):
	*   Replace all PkChaves With lcChaves in CrSigLcNv2
	*   = fCursorToXml('CrSigLcNv2', @lcXML, .f., .f., 0)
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
			CURSORTOXML("cursor_4c_Niveis", "loc_cXML", 1, 512, 1, "SchNiveis")
		ENDIF

		THIS.this_cNivel = loc_cXML
	ENDPROC

	*====================================================================
	* Inserir - INSERT em SigLcNv3. Gera cidchaves via fUniqueIds()
	*====================================================================
	PROTECTED PROCEDURE Inserir()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.this_cCidchaves = fUniqueIds()
			THIS.MontarXMLNiveis()

			loc_cSQL = "INSERT INTO SigLcNv3 (cidchaves, cods, descs, nivel) VALUES (" + ;
				EscaparSQL(THIS.this_cCidchaves)         + ", " + ;
				EscaparSQL(ALLTRIM(THIS.this_cCodigo))   + ", " + ;
				EscaparSQL(ALLTRIM(THIS.this_cDescricao)) + ", " + ;
				EscaparSQL(THIS.this_cNivel)              + ")"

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
	* Atualizar - UPDATE em SigLcNv3 pela chave primaria (cidchaves)
	*====================================================================
	PROTECTED PROCEDURE Atualizar()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.MontarXMLNiveis()

			loc_cSQL = "UPDATE SigLcNv3 SET" + ;
				" cods = "  + EscaparSQL(ALLTRIM(THIS.this_cCodigo))    + "," + ;
				" descs = " + EscaparSQL(ALLTRIM(THIS.this_cDescricao)) + "," + ;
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
	* ExecutarExclusao - DELETE em SigLcNv3 pela chave primaria (cidchaves)
	*====================================================================
	PROTECTED PROCEDURE ExecutarExclusao()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "DELETE FROM SigLcNv3 WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))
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
			loc_cSQL = "SELECT cidchaves, cods, descs FROM SigLcNv3"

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
	* (cidchaves). Inclui Nivel (XML das marcas de SigLcNv2) para
	* reconstruir a grade de marcacao no form.
	*====================================================================
	PROCEDURE CarregarPorCodigo(par_cCidchaves)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves, cods, descs, nivel FROM SigLcNv3" + ;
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
	* de SigLcNv2 (Marcas=0) e sobrepoe as marcas gravadas em
	* this_cNivel (XML). Transcrito de montagradenivel +
	* Pagina.Lista.Grupo_op.Click (SIGLCNV3.SCX):
	*   Select 0 as Marcas, Cods, Descs, cidchaves, Space(20) as PkChaves
	*       from SigLcNv2
	*   (If Not Empty(Nivel)) fXmlToCursor + Update ... Set Marcas Where Cods
	* Chamado pelo Form ao entrar na Page2 (Incluir/Alterar/Visualizar).
	*====================================================================
	PROCEDURE CarregarGradeNiveis()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cCods, loc_lMarcado
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT CAST(0 AS INT) AS Marcas, cods, descs, cidchaves," + ;
				" CAST(SPACE(20) AS CHAR(20)) AS pkchaves FROM SigLcNv2 ORDER BY cods"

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

