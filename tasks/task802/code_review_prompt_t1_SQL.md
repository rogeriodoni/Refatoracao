# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (5)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DOPES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: VALUE, CPROS, CODTAMS, DOPPS, CONTAS, CONTAORIG, CODCORS, EXCLUS, CHKQTDSS, LNI, LNNOCOLS, CODS, TAMS, CITENS, CORES, ALTETIQS, EPESOS, _QTDS, LTMINSV, OPERS, NCITEM2, MERCS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'NUMES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: VALUE, CPROS, CODTAMS, DOPPS, CONTAS, CONTAORIG, CODCORS, EXCLUS, CHKQTDSS, LNI, LNNOCOLS, CODS, TAMS, CITENS, CORES, ALTETIQS, EPESOS, _QTDS, LTMINSV, OPERS, NCITEM2, MERCS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIDCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: VALUE, CPROS, CODTAMS, DOPPS, CONTAS, CONTAORIG, CODCORS, EXCLUS, CHKQTDSS, LNI, LNNOCOLS, CODS, TAMS, CITENS, CORES, ALTETIQS, EPESOS, _QTDS, LTMINSV, OPERS, NCITEM2, MERCS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'PLACEHOLDER' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: VALUE, CPROS, CODTAMS, DOPPS, CONTAS, CONTAORIG, CODCORS, EXCLUS, CHKQTDSS, LNI, LNNOCOLS, CODS, TAMS, CITENS, CORES, ALTETIQS, EPESOS, _QTDS, LTMINSV, OPERS, NCITEM2, MERCS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'QTDS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: VALUE, CPROS, CODTAMS, DOPPS, CONTAS, CONTAORIG, CODCORS, EXCLUS, CHKQTDSS, LNI, LNNOCOLS, CODS, TAMS, CITENS, CORES, ALTETIQS, EPESOS, _QTDS, LTMINSV, OPERS, NCITEM2, MERCS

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
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  Column3.ControlSource = ""
  Column4.ControlSource = ""
  Column5.ControlSource = ""
  Column6.ControlSource = ""
  Column7.ControlSource = ""
  Column10.ControlSource = ""
	Select crTpmMvIts
Select CrTmpGru
Case poColumn.ControlSource = 'crTpmMvIts.CodTams'
			lcQuery = [Select PesoMs, Percs, Valor from SigPrTam where Cpros = '] + crTpmMvIts.Cpros + [' And CodTams = '] + CrListaRemota.Cods + [']
			If Thisform.Parentform.Parentform.poDataMgr.SqlExecute(lcQuery,[LocalPrTam]) < 1
		Select csTmpDesc
Case poColumn.ControlSource = 'crTpmMvIts.CodCors'
		lcQuery = [Select Cgrus, Opers, Mercs, Contas, CodCors, ContaOrig From SigCdRpo Where Dopps = ']+TprMvCab.Dopes+[']
		If (Thisform.Parentform.Parentform.poDataMgr.SqlExecute(lcQuery, 'LocalRopt') < 1)
		Select LocalRopt
			Select Cgrus, Mercs, CodCors From LocalRopt Where Contas = ' ' And ContaOrig = ' ' Into Cursor Selecao
			Select Selecao
				Select Cgrus, Mercs, CodCors From LocalRopt Where Contas = TprMvCab.ContaDs Into Cursor Selecao2
				Select Selecao2
				Select Cgrus, Mercs, CodCors From LocalRopt Where ContaOrig = TprMvCab.ContaOs Into Cursor Selecao3
				Select Selecao3
			lcQuery = [Select distinct dopps From SigCdRpo Where Exclus = 1 And (Cgrus = ']+CrTmpGru.Cgrus+[' Or ]+;
			If (Thisform.Parentform.Parentform.poDataMgr.SqlExecute(lcQuery, 'LocalRoptG') < 1)
			Select LocalRoptG
		Select csTmpDesc
Case poColumn.ControlSource = 'crTpmMvIts.CodEmbs'
		Select csTmpDesc
		Select crTpmMvIts
					Select crTpmMvIts
			Select crTpmMvIts
				Select crTpmMvItn
				Select crTpmMvIts
				Select crTpmMvIts
Case poColumn.ControlSource = 'crTpmMvIts.Qtds'
				Select crTpmMvIts
						If Not Seek( crTpmMvIts.Cpros + crTpmMvIts.CodCors + crTpmMvIts.CodTams, 'xBaixa2', 'CPros' )
				lcQuery = [select b.blqqtdfrac, a.cunis from SigCdPro a join sigcduni b on a.cunis = b.cunis where cpros = ']+crTpmMvIts.Cpros+[' ]
				If Thisform.Parentform.Parentform.poDataMgr.SqlExecute(lcQuery,[crQtdFrac]) > 0
				Select crTpmMvIts
						Select crTpmMvIts
Case poColumn.ControlSource = 'crTpmMvIts.CodEmbEnts'
				Select crTpmMvIts
Case poColumn.ControlSource = 'crTpmMvIts.QtdEnts'
		Select crTpmMvIts
			Select CrTmpGru
			Insert Into crTpmMvIts( emps, Dopes, numes, Cpros, citens, QtdEmbs, Pesos, CodCors, CodTams, CodEmbs ) ;
			Insert Into csTmpDesc ( nControle, nLinhas ) Values ( Recno('crTpmMvIts'), ;
			Select crTpmMvIts
Case poColumn.ControlSource = 'crTpmMvIts.Pesos'
Select crTpmMvIts
	Select crTpmMvIts
			Select csTmpDesc
			Select crTpmMvIts
			Select crTpmMvIts
				Insert Into crTpmMvIts From Memvar
				Insert Into csTmpDesc ( nControle, nLinhas, cDescTams, cDescCors, cDescEmbs ) ;
			Select crTpmMvIts
	Select crTpmMvIts
			Delete
			Select csTmpDesc
	Insert Into crTpmMvIts ( citens, Cpros, emps, Dopes, numes, QtdEmbs, Pesos, CodCors, CodTams, CodEmbs ) ;
	Insert Into csTmpDesc ( nControle, nLinhas ) Values ( Recno('crTpmMvIts'), Thisform.nCItem2 )
If poColumn.ControlSource = 'crTpmMvIts.QtdEmbs' And Inlist( ThisForm.Op_Escolha, 'INSERIR', 'ALTERAR' )
	lcQuery = [Select Multis From SigCdEmb Where Cods = ']+crTpmMvIts.CodEmbs+[']
	If ThisForm.parentForm.parentform.PodataMgr.sqlexecute(lcquery,'TmpEmb') < 1
Select TmpOperacao
	Select * From crTpmMvIts Where CItens = crTpmMvItn.CItens Into Cursor csTemp
		Insert Into crTpmMvIts (Emps, Dopes, Numes, CItens, QtdEmbs, Pesos, CodCors, CodTams, CodEmbs ) ;
	Select crTpmMvIts
Select crTpmMvIts
	.DeleteMark = .F.
		.ControlSource = "csTmpDesc.nLinhas"
		.ControlSource = "crTpmMvIts.CodBarras"
			.ControlSource = "crTpmMvIts.CodTams"
				.ControlSource = "csTmpDesc.cDescTams"
			.ControlSource = "crTpmMvIts.CodCors"
				.ControlSource = "csTmpDesc.cDescCors"
			.ControlSource = "crTpmMvIts.CodEmbs"
				.ControlSource = "csTmpDesc.cDescEmbs"
			.ControlSource = "crTpmMvIts.QtdEmbs"
			.ControlSource = "crTpmMvIts.Pesos"
		.ControlSource = "crTpmMvIts.Qtds"
			.ControlSource = "crTpmMvIts.CodEmbEnts"
			.ControlSource = "crTpmMvIts.QtdEnts"
Select crTpmMvIts 
	Insert Into csTmpDesc ( nControle, cDescTams, cDescCors, cDescEmbs, nLinhas ) Values ;
	Insert Into crTpmMvIts ( Emps, Dopes, Numes, CPros, CItens, QtdEmbs, Pesos, CodCors, CodTams, CodEmbs ) ;
	Insert Into csTmpDesc ( nControle, nLinhas ) Values ( RecNo('crTpmMvIts'), Thisform.nCItem2 )
Select crTpmMvIts
Select crTpmMvIts
	Select crTpmMvIts
				Delete
			Select crTpmMvIts
		Select crTpmMvIts
		Select TmpOperacao
			Select xBaixa
			If !Seek( crTpmMvItn.CPros )
		Select crTpmMvIts
		Select crTpmMvItn
Select crTpmMvIts
	Select crTpmMvIts
	Delete
	Select csTmpDesc
	Seek (lcControle)
		Delete
	Select csTmpDesc
	Select crTpmMvIts
Select crTpmMvIts
	Insert Into crTpmMvIts( emps, dopes, numes, cpros, citens, QtdEmbs, Pesos, CodCors, CodTams, CodEmbs ) ;
	Insert Into csTmpDesc ( nControle, nLInhas ) Values ( RecNo('crTpmMvIts'), Thisform.nCItem2 )
Select [ ] as Agrupar, Sum(Qtds) As TQtdes, Sum(Pesos) As TPesos ;
	From crTpmMvIts Where crTpmMvIts.CItens = crTpmMvItn.CItens And Not IsEmpty(crTpmMvIts.Qtds) ;
Select crTpmMvIts

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigOpSit.prg) - TRECHOS RELEVANTES PARA PASS SQL (1386 linhas total):

*-- Linhas 77 a 95:
77: * flags do grupo (AjustarColunasPorGrupo), Visible/Enabled de
78: * cmd_4c_Apaga (AjustarBotaoApaga), carga real das linhas de SigMvIts
79: * (CarregarItensMovimento/SigOpSitBO.BuscarItensMovimento, equivalente
80: * ao "Select * From crTpmMvIts Where CItens = ..." do Init legado,
81: * reposicao de linha em branco no BtnApagaClick) e a validacao de Peso
82: * obrigatorio em BtnOkClick. Tudo recebido via novos parametros
83: * OPCIONAIS do Init (par_cModoOperacao, par_lTemCodBarras,
84: * par_lGrupo*, par_nTipoEstos, par_*Movimento, par_nConfes,
85: * par_nDopesOperacao, par_nSubNObrigs, par_nEPesos, par_nPesoItem,
86: * par_lAltEtiqs). CONCLUIDA.
87: *
88: * A restricao de exclusividade de Cor por operacao/grupo/conta
89: * (SigCdRpo, legado mValidaColunas) e a gravacao de volta no grid do
90: * form pai (Qtd/Peso totais, baixa de sub-nivel via xBaixa) dependem de
91: * cursores do form pai (TprMvCab/CrTmpPro/TmpOperacao/
92: * Parentform.fwgrade) que esse dialogo ainda nao recebe - o form pai
93: * (grade de itens da movimentacao) NAO FOI MIGRADO NESTA TASK nem em
94: * nenhuma task anterior do acervo (sem FormSigMvItn/FormSigMvCab
95: * equivalente em projeto\app\forms\). Ficam como LIMITACAO CONHECIDA,

*-- Linhas 119 a 137:
119: * FormParaBO()/BOParaForm() tambem nao se aplicam pela mesma razao
120: * arquitetural que explica a ausencia de um botao Salvar: o legado
121: * NUNCA grava SigMvIts a partir deste dialogo (SECAO 3 nao tem um
122: * unico Insert/Update/SqlExecute de escrita contra SigMvIts - so
123: * leitura e manipulacao do cursor compartilhado crTpmMvIts, via
124: * DataSession do form pai). "ok" so fecha o dialogo (This.Release +
125: * reabilita o form pai); quem persiste e o form pai, quando salva a
126: * movimentacao inteira. SigOpSitBO.Inserir()/Atualizar() (Fases 1/2)
127: * continuam existindo e funcionais, prontos para quando o form pai for
128: * migrado e precisar grava-los - mas nao sao, e nao devem ser,
129: * chamados por este dialogo. CarregarLista/AjustarBotoesPorModo/
130: * HabilitarCampos/LimparCampos sao conceitos da pagina Lista/Dados do
131: * frmcadastro (regra #35 do CLAUDE.md) - este form nao tem PageFrame
132: * nem essas duas paginas; o equivalente real de "carregar lista" e
133: * CarregarItensMovimento() (Fase 7) e o de "habilitar campos" e
134: * AjustarColunasPorGrupo() (Fase 7), ambos ja implementados.
135: *
136: * O que esta fase CONFERE e DEIXA EXPLICITO (nada de codigo novo foi
137: * necessario alem desta documentacao): os tres blocos de codigo da

*-- Linhas 206 a 245:
206: *                          do pai (crTpmMvIts/crTpmMvItn/CrTmpGru/
207: *                          CrSigCdOpe/CrSigOpCdc/TmpOperacao) sem
208: *                          qualificar - a arquitetura nova substitui
209: *                          esse acesso direto a cursor por SQLEXEC no
210: *                          BO, e a leitura do item/operacao corrente
211: *                          fica para a Fase 5/6 (campos + lookups).
212: *   par_cCPros          - crTpmMvItn.CPros: codigo do produto da linha
213: *                          de movimento (Fase 5 - campos principais).
214: *   par_cDPros          - crTpmMvItn.DPros: descricao do produto
215: *                          (Fase 5 - campos principais).
216: *   par_cDescOperacao   - CrSigCdOpe.Dopes: descricao da operacao, usada
217: *                          no Caption do cabecalho (Fase 5).
218: *   par_cCGrus          - CrTmpGru.CGrus: codigo do grande grupo, usado
219: *                          no Caption do cabecalho (Fase 5).
220: *   par_cDGrus          - CrTmpGru.DGrus: descricao do grande grupo,
221: *                          usada no Caption do cabecalho (Fase 5).
222: *
223: * Todos os 5 parametros novos sao OPCIONAIS (IIF(VARTYPE(...)="C",...)):
224: * sem eles (instanciacao do harness/ValidarUIFidelity, que cria o form
225: * sem argumento nenhum) o Caption/Produto/Descricao mantem o valor
226: * estatico definido nas Fases 3/4, sem estourar.
227: *
228: * O cursor local da grade (this_cCursorGrade = "cursor_4c_Dados") nasce
229: * com as colunas de SigMvIts usadas pelas 10 colunas estaticas; a carga
230: * real a partir do BO (equivalente ao SELECT * From crTpmMvIts Where
231: * CItens = ... do Init legado) e as validacoes cruzadas dos botoes
232: * Ok/Apaga (peso obrigatorio, limite de venda, baixa de sub-nivel,
233: * lookups de Tamanho/Cor/Embalagem) estao implementadas em
234: * CarregarItensMovimento/ValidarCelulaSitExec/BtnOkClick (Fases 6/7).
235: *====================================================================
236: 
237: DEFINE CLASS FormSigOpSit AS FormBase
238: 
239:     *-- Propriedades visuais (pixel-perfect SCX original - PILAR 1)
240:     Width       = 1000
241:     Height      = 600
242:     Caption     = "Descri" + CHR(231) + CHR(227) + "o do Item"
243:     WindowType  = 1
244:     ShowWindow = 1
245:     ControlBox  = .F.

*-- Linhas 602 a 672:
602:     * ConfigurarGrid - Grade de itens (fwGrade -> grd_4c_Dados) com as
603:     * 10 colunas estaticas declaradas no SCX (Tamanho/Cor/Embalagem/
604:     * Qtd.Embalag/Qtde./Embalagem/Qtde./Peso/#/C.Barras) + Shape1. No
605:     * legado o Init() REESCREVE o ColumnCount/ControlSource em runtime
606:     * conforme flags de CrTmpGru (Tams/Cores/Embs/Pesos/Entregas) lidas
607:     * do cursor do form pai - aqui as 10 colunas estaticas permanecem
608:     * fixas e so a Visible/ReadOnly muda conforme esses flags
609:     * (AjustarColunasPorGrupo, Fase 7), para preservar os controles de
610:     * lookup instalados por Column.AddObject na Fase 6 (regra
611:     * "ColumnCount reset destroi AddObject", CLAUDE.md #44/#48). O
612:     * cursor placeholder (this_cCursorGrade) espelha as colunas de
613:     * SigMvIts que a grade usa; a carga real a partir da tabela (via
614:     * SigOpSitBO.BuscarItensMovimento) esta em CarregarItensMovimento
615:     * (Fase 7, regra "cursor placeholder = cursor real", CLAUDE.md).
616:     *====================================================================
617:     PROTECTED PROCEDURE ConfigurarGrid()
618:         LOCAL loc_oGrid
619: 
620:         IF USED(THIS.this_cCursorGrade)
621:             USE IN (THIS.this_cCursorGrade)
622:         ENDIF
623: 
624:         CREATE CURSOR (THIS.this_cCursorGrade) ;
625:             (cidchaves C(20), citens N(4, 0), codtams C(4), codcors C(4), ;
626:              codembs C(3), qtdembs N(5, 1), qtds N(9, 3), codembents C(3), ;
627:              qtdents N(9, 3), pesos N(9, 3), codbarras N(14, 0))
628: 
629:         THIS.AddObject("grd_4c_Dados", "Grid")
630:         loc_oGrid = THIS.grd_4c_Dados
631:         WITH loc_oGrid
632:             .Top               = 109
633:             .Left              = 73
634:             .Width             = 755
635:             .Height            = 455
636:             .FontName          = "Verdana"
637:             .FontSize          = 8
638:             .AllowHeaderSizing = .F.
639:             .DeleteMark        = .F.
640:             .RecordMark        = .F.
641:             .RowHeight         = 16
642:             .ScrollBars        = 2
643:             .ReadOnly          = .F.
644:             .ToolTipText       = "Grade de Itens"
645:             .ColumnCount       = 10
646:             .RecordSource      = THIS.this_cCursorGrade
647: 
648:             .Column1.ControlSource  = THIS.this_cCursorGrade + ".codtams"
649:             .Column2.ControlSource  = THIS.this_cCursorGrade + ".codcors"
650:             .Column3.ControlSource  = THIS.this_cCursorGrade + ".codembs"
651:             .Column4.ControlSource  = THIS.this_cCursorGrade + ".qtdembs"
652:             .Column5.ControlSource  = THIS.this_cCursorGrade + ".qtds"
653:             .Column6.ControlSource  = THIS.this_cCursorGrade + ".codembents"
654:             .Column7.ControlSource  = THIS.this_cCursorGrade + ".qtdents"
655:             .Column8.ControlSource  = THIS.this_cCursorGrade + ".pesos"
656:             .Column9.ControlSource  = THIS.this_cCursorGrade + ".citens"
657:             .Column10.ControlSource = THIS.this_cCursorGrade + ".codbarras"
658: 
659:             .Column1.Header1.Caption  = "Tamanho"
660:             .Column2.Header1.Caption  = "Cor"
661:             .Column3.Header1.Caption  = "Embalagem"
662:             .Column4.Header1.Caption  = "Qtd. Embalag"
663:             .Column5.Header1.Caption  = "Qtde."
664:             .Column6.Header1.Caption  = "Embalagem"
665:             .Column7.Header1.Caption  = "Qtde."
666:             .Column8.Header1.Caption  = "Peso"
667:             .Column9.Header1.Caption  = "#"
668:             .Column10.Header1.Caption = "C.Barras"
669: 
670:             .Column1.Width  = 60
671:             .Column2.Width  = 60
672:             .Column3.Width  = 70

*-- Linhas 779 a 798:
779:         LOCAL loc_nTotalQtds, loc_nTotalPesos
780: 
781:         IF USED(THIS.this_cCursorGrade)
782:             SELECT SUM(qtds) AS TotQtds, SUM(pesos) AS TotPesos ;
783:                 FROM (THIS.this_cCursorGrade) ;
784:                 WHERE !EMPTY(qtds) ;
785:                 INTO CURSOR cursor_4c_TotaisGrade
786: 
787:             loc_nTotalQtds  = TratarNulo(cursor_4c_TotaisGrade.TotQtds, 0)
788:             loc_nTotalPesos = TratarNulo(cursor_4c_TotaisGrade.TotPesos, 0)
789: 
790:             IF USED("cursor_4c_TotaisGrade")
791:                 USE IN cursor_4c_TotaisGrade
792:             ENDIF
793: 
794:             THIS.txt_4c_TQtde.Value = loc_nTotalQtds
795:             THIS.txt_4c_TPeso.Value = loc_nTotalPesos
796:         ENDIF
797:     ENDPROC
798: 

*-- Linhas 847 a 866:
847:         IF USED("cursor_4c_ValidaCelulaSit")
848:             USE IN cursor_4c_ValidaCelulaSit
849:         ENDIF
850:         loc_nResultado = SQLEXEC(gnConnHandle, ;
851:             "SELECT cods FROM " + loc_cTabela + " WHERE cods = " + EscaparSQL(loc_cValor), ;
852:             "cursor_4c_ValidaCelulaSit")
853: 
854:         IF loc_nResultado > 0 AND RECCOUNT("cursor_4c_ValidaCelulaSit") > 0
855:             par_oTxt.Value = ALLTRIM(cursor_4c_ValidaCelulaSit.cods)
856:             IF USED("cursor_4c_ValidaCelulaSit")
857:                 USE IN cursor_4c_ValidaCelulaSit
858:             ENDIF
859:             THIS.AplicarEfeitosCelulaSit(par_cPapel, par_oTxt)
860:         ELSE
861:             IF USED("cursor_4c_ValidaCelulaSit")
862:                 USE IN cursor_4c_ValidaCelulaSit
863:             ENDIF
864:             THIS.AbrirLookupCelulaSitGrade(par_cPapel, par_oTxt)
865:         ENDIF
866: 

*-- Linhas 950 a 1001:
950:                     IF USED("cursor_4c_SigCdEmb")
951:                         USE IN cursor_4c_SigCdEmb
952:                     ENDIF
953:                     loc_nResultado = SQLEXEC(gnConnHandle, ;
954:                         "SELECT multis FROM SigCdEmb WHERE cods = " + EscaparSQL(loc_cCodEmb), ;
955:                         "cursor_4c_SigCdEmb")
956: 
957:                     IF loc_nResultado > 0 AND RECCOUNT("cursor_4c_SigCdEmb") > 0
958:                         loc_nMultis = TratarNulo(cursor_4c_SigCdEmb.multis, 0)
959: 
960:                         SELECT (THIS.this_cCursorGrade)
961:                         REPLACE qtdembs WITH loc_nMultis
962: 
963:                         IF EMPTY(ALLTRIM(NVL(codembents, "")))
964:                             REPLACE codembents WITH loc_cCodEmb
965:                         ENDIF
966:                     ENDIF
967:                     IF USED("cursor_4c_SigCdEmb")
968:                         USE IN cursor_4c_SigCdEmb
969:                     ENDIF
970:                 ENDIF
971: 
972:             CASE par_cPapel == "EMBENT"
973:                 SELECT (THIS.this_cCursorGrade)
974:                 loc_cCodEmb = ALLTRIM(NVL(codembents, ""))
975:                 IF !EMPTY(loc_cCodEmb)
976:                     IF USED("cursor_4c_SigCdEmb")
977:                         USE IN cursor_4c_SigCdEmb
978:                     ENDIF
979:                     loc_nResultado = SQLEXEC(gnConnHandle, ;
980:                         "SELECT multis FROM SigCdEmb WHERE cods = " + EscaparSQL(loc_cCodEmb), ;
981:                         "cursor_4c_SigCdEmb")
982: 
983:                     IF loc_nResultado > 0 AND RECCOUNT("cursor_4c_SigCdEmb") > 0
984:                         loc_nMultis = TratarNulo(cursor_4c_SigCdEmb.multis, 0)
985:                         IF loc_nMultis <> 0
986:                             SELECT (THIS.this_cCursorGrade)
987:                             REPLACE qtdents WITH qtdembs * qtds / loc_nMultis
988:                         ENDIF
989:                     ENDIF
990:                     IF USED("cursor_4c_SigCdEmb")
991:                         USE IN cursor_4c_SigCdEmb
992:                     ENDIF
993:                 ENDIF
994:         ENDCASE
995: 
996:         THIS.grd_4c_Dados.Refresh()
997:     ENDPROC
998: 
999:     *====================================================================
1000:     * ConfigurarTotais - Get_TQtde/Get_TPeso do legado: textboxes
1001:     * numericos, somente leitura (o legado os desabilita e so os

*-- Linhas 1186 a 1256:
1186:             RETURN .F.
1187:         ENDIF
1188: 
1189:         SELECT (THIS.this_cCursorGrade)
1190:         loc_lIncompleta = .F.
1191: 
1192:         DO CASE
1193:             CASE THIS.this_nTipoEstos = 2 OR (THIS.this_lGrupoCores AND !THIS.this_lGrupoTams)
1194:                 loc_lIncompleta = EMPTY(ALLTRIM(NVL(codcors, "")))
1195:             CASE THIS.this_nTipoEstos = 3 OR (!THIS.this_lGrupoCores AND THIS.this_lGrupoTams)
1196:                 loc_lIncompleta = EMPTY(ALLTRIM(NVL(codtams, "")))
1197:             CASE THIS.this_nTipoEstos = 4 OR (THIS.this_lGrupoCores AND THIS.this_lGrupoTams)
1198:                 loc_lIncompleta = EMPTY(ALLTRIM(NVL(codcors, ""))) AND EMPTY(ALLTRIM(NVL(codtams, "")))
1199:             CASE THIS.this_lGrupoEmbs
1200:                 loc_lIncompleta = EMPTY(ALLTRIM(NVL(codembs, "")))
1201:         ENDCASE
1202: 
1203:         RETURN loc_lIncompleta
1204:     ENDFUNC
1205: 
1206:     *====================================================================
1207:     * CarregarItensMovimento - Carga REAL das linhas da grade a partir de
1208:     * SigMvIts (Fase 7), equivalente ao Init legado ("Select * From
1209:     * crTpmMvIts Where CItens = crTpmMvItn.CItens"). Chave de filtro
1210:     * (emps/dopes/numes/citens) recebida no Init - ver
1211:     * this_cEmpsMovimento/this_cDopesMovimento/this_nNumesMovimento/
1212:     * this_nCitensMovimento. SQLEXEC SEMPRE em cursor temporario (no BO)
1213:     * + ZAP/APPEND FROM DBF() no cursor_4c_Dados ja ligado ao grid (regra
1214:     * "SQLEXEC sobre alias de grid zera ColumnCount", CLAUDE.md) - NUNCA
1215:     * reatribuir RecordSource aqui, para preservar os controles de
1216:     * lookup instalados na Fase 6.
1217:     *
1218:     * Linha em branco quando a grade fica vazia (legado: "If Eof() And
1219:     * CrSigCdOpe.SubNObrigs # 1 / Insert Into crTpmMvIts(...)") - so em
1220:     * modo INSERIR/ALTERAR. Os defaults de CodCors/CodTams/CuniFors do
1221:     * PRODUTO (CrTmpPro no legado) nao estao disponiveis neste dialogo -
1222:     * o form pai (grade de itens da movimentacao) ainda nao foi migrado
1223:     * nesta task; ficam vazios/em branco e sao retomados na Fase 8,
1224:     * quando esse dado puder ser recebido via Init.
1225:     *====================================================================
1226:     PROTECTED PROCEDURE CarregarItensMovimento()
1227:         IF !USED(THIS.this_cCursorGrade)
1228:             RETURN
1229:         ENDIF
1230: 
1231:         IF THIS.this_oBusinessObject.BuscarItensMovimento(THIS.this_cEmpsMovimento, ;
1232:                 THIS.this_cDopesMovimento, THIS.this_nNumesMovimento, THIS.this_nCitensMovimento)
1233:             IF USED("cursor_4c_ItensMovTemp")
1234:                 SELECT (THIS.this_cCursorGrade)
1235:                 ZAP
1236:                 APPEND FROM DBF("cursor_4c_ItensMovTemp")
1237:                 USE IN cursor_4c_ItensMovTemp
1238:             ENDIF
1239:         ENDIF
1240: 
1241:         SELECT (THIS.this_cCursorGrade)
1242:         IF EOF() AND INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR") AND THIS.this_nSubNObrigs <> 1
1243:             APPEND BLANK
1244:             REPLACE cidchaves WITH LEFT(fUniqueIds(), 20), ;
1245:                     citens    WITH THIS.this_nCitensMovimento, ;
1246:                     qtdembs   WITH IIF(THIS.this_lGrupoEmbs, 0, 1), ;
1247:                     pesos     WITH IIF(THIS.this_lGrupoPesos, THIS.this_nPesoItem, 0), ;
1248:                     codcors   WITH "", ;
1249:                     codtams   WITH " ", ;
1250:                     codembs   WITH " "
1251:         ENDIF
1252: 
1253:         GO TOP IN (THIS.this_cCursorGrade)
1254:         THIS.grd_4c_Dados.Refresh()
1255:         THIS.GradeAfterRowColChange(1)
1256:     ENDPROC

*-- Linhas 1262 a 1293:
1262:     * equivalente ao "If (Not (&lcWhere.)) And Not IsEmpty(Qtds)" do
1263:     * legado, Fase 7), renumera a coluna de sequencia (#/citens no
1264:     * cursor local) e reinsere uma linha em branco quando a grade fica
1265:     * vazia (legado: "If Eof() And CrSigCdOpe.SubNObrigs # 1 / Insert
1266:     * Into crTpmMvIts(...)"). Os defaults de produto (CrTmpPro) ficam de
1267:     * fora pelo mesmo motivo documentado em CarregarItensMovimento.
1268:     *====================================================================
1269:     PROCEDURE BtnApagaClick()
1270:         LOCAL loc_nSeq
1271: 
1272:         IF !USED(THIS.this_cCursorGrade)
1273:             RETURN
1274:         ENDIF
1275: 
1276:         SELECT (THIS.this_cCursorGrade)
1277:         IF !EOF() AND !EMPTY(qtds) AND !THIS.EhLinhaIncompleta()
1278:             DELETE
1279:             GO TOP
1280: 
1281:             loc_nSeq = 1
1282:             SCAN
1283:                 REPLACE citens WITH loc_nSeq
1284:                 loc_nSeq = loc_nSeq + 1
1285:             ENDSCAN
1286:             GO TOP
1287: 
1288:             IF EOF() AND INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR") AND THIS.this_nSubNObrigs <> 1
1289:                 APPEND BLANK
1290:                 REPLACE cidchaves WITH LEFT(fUniqueIds(), 20), ;
1291:                         citens    WITH THIS.this_nCitensMovimento, ;
1292:                         qtdembs   WITH IIF(THIS.this_lGrupoEmbs, 0, 1), ;
1293:                         pesos     WITH IIF(THIS.this_lGrupoPesos, THIS.this_nPesoItem, 0), ;

*-- Linhas 1325 a 1351:
1325:         LOCAL loc_lPesoObrigFaltando
1326: 
1327:         IF INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR") AND USED(THIS.this_cCursorGrade)
1328:             SELECT (THIS.this_cCursorGrade)
1329:             SCAN FOR EMPTY(qtds) OR qtds = 0
1330:                 DELETE
1331:             ENDSCAN
1332:             GO TOP
1333: 
1334:             loc_lPesoObrigFaltando = .F.
1335:             IF THIS.this_lGrupoPesos AND THIS.this_nEPesos = 3
1336:                 SELECT (THIS.this_cCursorGrade)
1337:                 LOCATE FOR !EMPTY(qtds) AND EMPTY(pesos)
1338:                 loc_lPesoObrigFaltando = FOUND()
1339:             ENDIF
1340: 
1341:             IF loc_lPesoObrigFaltando
1342:                 MsgAviso("Obrigat" + CHR(243) + "rio informar o Peso de todos os itens com quantidade.", ;
1343:                     "Aten" + CHR(231) + CHR(227) + "o")
1344:                 THIS.grd_4c_Dados.Column8.SetFocus()
1345:                 RETURN
1346:             ENDIF
1347: 
1348:             GO TOP IN (THIS.this_cCursorGrade)
1349:         ENDIF
1350: 
1351:         THIS.this_lConfirmou = .T.


### BO (C:\4c\projeto\app\classes\SigOpSitBO.prg):
*====================================================================
* SigOpSitBO.prg
*
* Business Object para discriminacao de item (Tamanho/Cor/Embalagem)
* movimentado em operacoes (SigOpSit - Descricao do Item)
* Tabela: SigMvIts
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigOpSitBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigMvIts)
    this_cCidChaves     = ""    && cidchaves char(20) - PK
    this_nCitens        = 0     && citens numeric(4,0)
    this_cEmps          = ""    && emps char(3)
    this_cDopes         = ""    && dopes char(20)
    this_nNumes         = 0     && numes numeric(6,0)
    this_cCpros         = ""    && cpros char(14)
    this_cCodEmbs       = ""    && codembs char(3)
    this_cCodTams       = ""    && codtams char(4)
    this_cCodCors       = ""    && codcors char(4)
    this_nQtds          = 0     && qtds numeric(9,3)
    this_nAQtds         = 0     && aqtds numeric(9,3)
    this_nQtdEmbs       = 0     && qtdembs numeric(5,1)
    this_nAQtdEmbs      = 0     && aqtdembs numeric(5,1)
    this_nQtBaixas      = 0     && qtbaixas numeric(9,3)
    this_nPrEmbs        = 0     && prembs numeric(9,3)
    this_cCodEmbEnts    = ""    && codembents char(3)
    this_nQtdEnts       = 0     && qtdents numeric(9,3)
    this_nCodBarras     = 0     && codbarras numeric(14,0)
    this_nPesos         = 0     && pesos numeric(9,3)
    this_nQtBxProds     = 0     && qtbxprods numeric(9,3)
    this_nQtProds       = 0     && qtprods numeric(9,3)
    this_dDataTrans     = {}    && datatrans datetime NULL
    this_cLocals        = ""    && locals char(10)
    this_nNTrans        = 0     && ntrans numeric(6,0)
    this_nQtReservas    = 0     && qtreservas numeric(9,3)
    this_cEmpDopNums    = ""    && empdopnums char(29)
    this_lChkSubN       = .F.   && chksubn bit
    this_nCompris       = 0     && compris numeric(6,2)
    this_dDtAlts        = {}    && dtalts datetime NULL
    this_cChaveExterna  = ""    && chaveexterna char(33)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMvIts"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigOpSitBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Chave real da tabela (cidchaves, PK fisica)
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Carrega do cursor SQL para as propriedades do BO.
    * SEMPRE usa SELECT (par_cAliasCursor) antes de acessar os campos -
    * "campo" fora disso eh sintaxe invalida em VFP9 (regra #9 CLAUDE.md).
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                THIS.this_cCidChaves    = TratarNulo(cidchaves, "")
                THIS.this_nCitens       = TratarNulo(citens, 0)
                THIS.this_cEmps         = TratarNulo(emps, "")
                THIS.this_cDopes        = TratarNulo(dopes, "")
                THIS.this_nNumes        = TratarNulo(numes, 0)
                THIS.this_cCpros        = TratarNulo(cpros, "")
                THIS.this_cCodEmbs      = TratarNulo(codembs, "")
                THIS.this_cCodTams      = TratarNulo(codtams, "")
                THIS.this_cCodCors      = TratarNulo(codcors, "")
                THIS.this_nQtds         = TratarNulo(qtds, 0)
                THIS.this_nAQtds        = TratarNulo(aqtds, 0)
                THIS.this_nQtdEmbs      = TratarNulo(qtdembs, 0)
                THIS.this_nAQtdEmbs     = TratarNulo(aqtdembs, 0)
                THIS.this_nQtBaixas     = TratarNulo(qtbaixas, 0)
                THIS.this_nPrEmbs       = TratarNulo(prembs, 0)
                THIS.this_cCodEmbEnts   = TratarNulo(codembents, "")
                THIS.this_nQtdEnts      = TratarNulo(qtdents, 0)
                THIS.this_nCodBarras    = TratarNulo(codbarras, 0)
                THIS.this_nPesos        = TratarNulo(pesos, 0)
                THIS.this_nQtBxProds    = TratarNulo(qtbxprods, 0)
                THIS.this_nQtProds      = TratarNulo(qtprods, 0)
                THIS.this_dDataTrans    = TratarNulo(datatrans, {})
                THIS.this_cLocals       = TratarNulo(locals, "")
                THIS.this_nNTrans       = TratarNulo(ntrans, 0)
                THIS.this_nQtReservas   = TratarNulo(qtreservas, 0)
                THIS.this_cEmpDopNums   = TratarNulo(empdopnums, "")
                THIS.this_nCompris      = TratarNulo(compris, 0)
                THIS.this_dDtAlts       = TratarNulo(dtalts, {})
                THIS.this_cChaveExterna = TratarNulo(chaveexterna, "")

                IF VARTYPE(chksubn) = "L"
                    THIS.this_lChkSubN = chksubn
                ELSE
                    THIS.this_lChkSubN = (NVL(chksubn, 0) = 1)
                ENDIF

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * BuscarItensMovimento - Carrega as linhas de SigMvIts do item de
    * movimento informado (emps/dopes/numes/citens), equivalente ao Init
    * legado ("Select * From crTpmMvIts Where CItens = crTpmMvItn.CItens",
    * Fase 7). SQLEXEC SEMPRE em cursor temporario (cursor_4c_ItensMovTemp)
    * - o form faz ZAP + APPEND FROM DBF() no cursor_4c_Dados ja ligado ao
    * grid (regra "SQLEXEC sobre alias de grid zera ColumnCount",
    * CLAUDE.md), nunca SQLEXEC direto nele. A lista de colunas do SELECT
    * fica na MESMA ORDEM do CREATE CURSOR de
    * FormSigOpSit.ConfigurarGrid (regra "ordem identica em todos os
    * locais").
    *====================================================================
    PROCEDURE BuscarItensMovimento(par_cEmps, par_cDopes, par_nNumes, par_nCitens)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cEmps, loc_cDopes, loc_nNumes, loc_nCitens
        loc_lSucesso = .F.

        TRY
            loc_cEmps   = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, "")
            loc_cDopes  = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, "")
            loc_nNumes  = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, 0)
            loc_nCitens = IIF(VARTYPE(par_nCitens) = "N", par_nCitens, 0)

            loc_cSQL = "SELECT cidchaves, citens, codtams, codcors, codembs, qtdembs, qtds,"
            loc_cSQL = loc_cSQL + " codembents, qtdents, pesos, codbarras FROM SigMvIts WHERE"
            loc_cSQL = loc_cSQL + " emps = "     + EscaparSQL(LEFT(loc_cEmps, 3))
            loc_cSQL = loc_cSQL + " AND dopes = "  + EscaparSQL(LEFT(loc_cDopes, 20))
            loc_cSQL = loc_cSQL + " AND numes = "  + FormatarNumeroSQL(loc_nNumes, 0)
            loc_cSQL = loc_cSQL + " AND citens = " + FormatarNumeroSQL(loc_nCitens, 0)
            loc_cSQL = loc_cSQL + " ORDER BY cidchaves"

            IF USED("cursor_4c_ItensMovTemp")
                USE IN cursor_4c_ItensMovTemp
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ItensMovTemp")

            IF loc_nResultado < 0
                MsgErro("Erro ao buscar itens do movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.BuscarItensMovimento")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro em SigMvIts (PROTECTED, chamado por
    * BusinessBase.Salvar() quando this_lNovoRegistro = .T.). cidchaves eh
    * a PK real da tabela - NUNCA string vazia, senao o 2o registro colide
    * no indice unico (regra #22 CLAUDE.md). empdopnums eh chave POSICIONAL
    * (Emps char(3) + Dopes char(20) + Str(Numes,6) = 29) - NUNCA ALLTRIM
    * nas partes internas, o padding faz parte da chave (regra #42).
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_cCidchaves, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cCidchaves = LEFT(fUniqueIds(), 20)
            THIS.this_cCidChaves  = loc_cCidchaves
            THIS.this_cEmpDopNums = PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cDopes, 20) + STR(THIS.this_nNumes, 6)

            loc_cSQL = "INSERT INTO SigMvIts ("
            loc_cSQL = loc_cSQL + "cidchaves, citens, emps, dopes, numes, cpros, codembs, codtams,"
            loc_cSQL = loc_cSQL + "codcors, qtds, aqtds, qtdembs, aqtdembs, qtbaixas, prembs, codembents,"
            loc_cSQL = loc_cSQL + "qtdents, codbarras, pesos, qtbxprods, qtprods, datatrans, locals, ntrans,"
            loc_cSQL = loc_cSQL + "qtreservas, empdopnums, chksubn, compris, dtalts, chaveexterna"
            loc_cSQL = loc_cSQL + ") VALUES ("
            loc_cSQL = loc_cSQL + EscaparSQL(loc_cCidchaves) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nCitens, 0) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cEmps, 3)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cDopes, 20)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nNumes, 0) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCpros, 14)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodEmbs, 3)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodTams, 4)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodCors, 4)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nAQtds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nAQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtBaixas, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nPrEmbs, 3) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodEmbEnts, 3)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtdEnts, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nCodBarras, 0) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nPesos, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtBxProds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtProds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarDataSQL(THIS.this_dDataTrans) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nNTrans, 0) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtReservas, 3) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cEmpDopNums, 29)) + ","
            loc_cSQL = loc_cSQL + IIF(THIS.this_lChkSubN, 1, 0) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nCompris, 2) + ","
            loc_cSQL = loc_cSQL + FormatarDataSQL(THIS.this_dDtAlts) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cChaveExterna, 33)) + ")"

            IF USED("cursor_4c_Insert")
                USE IN cursor_4c_Insert
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Insert")

            IF loc_nResultado < 0
                MsgErro("Erro ao inserir item do movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                THIS.RegistrarAuditoria("INSERT")
                IF USED("cursor_4c_Insert")
                    USE IN cursor_4c_Insert
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente em SigMvIts (WHERE cidchaves,
    * PK fisica real da tabela - regra #22 CLAUDE.md).
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cEmpDopNums = PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cDopes, 20) + STR(THIS.this_nNumes, 6)

            loc_cSQL = "UPDATE SigMvIts SET"
            loc_cSQL = loc_cSQL + " citens = "     + FormatarNumeroSQL(THIS.this_nCitens, 0) + ","
            loc_cSQL = loc_cSQL + " emps = "       + EscaparSQL(LEFT(THIS.this_cEmps, 3)) + ","
            loc_cSQL = loc_cSQL + " dopes = "      + EscaparSQL(LEFT(THIS.this_cDopes, 20)) + ","
            loc_cSQL = loc_cSQL + " numes = "      + FormatarNumeroSQL(THIS.this_nNumes, 0) + ","
            loc_cSQL = loc_cSQL + " cpros = "      + EscaparSQL(LEFT(THIS.this_cCpros, 14)) + ","
            loc_cSQL = loc_cSQL + " codembs = "    + EscaparSQL(LEFT(THIS.this_cCodEmbs, 3)) + ","
            loc_cSQL = loc_cSQL + " codtams = "    + EscaparSQL(LEFT(THIS.this_cCodTams, 4)) + ","
            loc_cSQL = loc_cSQL + " codcors = "    + EscaparSQL(LEFT(THIS.this_cCodCors, 4)) + ","
            loc_cSQL = loc_cSQL + " qtds = "       + FormatarNumeroSQL(THIS.this_nQtds, 3) + ","
            loc_cSQL = loc_cSQL + " aqtds = "      + FormatarNumeroSQL(THIS.this_nAQtds, 3) + ","
            loc_cSQL = loc_cSQL + " qtdembs = "    + FormatarNumeroSQL(THIS.this_nQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + " aqtdembs = "   + FormatarNumeroSQL(THIS.this_nAQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + " qtbaixas = "   + FormatarNumeroSQL(THIS.this_nQtBaixas, 3) + ","
            loc_cSQL = loc_cSQL + " prembs = "     + FormatarNumeroSQL(THIS.this_nPrEmbs, 3) + ","
            loc_cSQL = loc_cSQL + " codembents = " + EscaparSQL(LEFT(THIS.this_cCodEmbEnts, 3)) + ","
            loc_cSQL = loc_cSQL + " qtdents = "    + FormatarNumeroSQL(THIS.this_nQtdEnts, 3) + ","
            loc_cSQL = loc_cSQL + " codbarras = "  + FormatarNumeroSQL(THIS.this_nCodBarras, 0) + ","
            loc_cSQL = loc_cSQL + " pesos = "      + FormatarNumeroSQL(THIS.this_nPesos, 3) + ","
            loc_cSQL = loc_cSQL + " qtbxprods = "  + FormatarNumeroSQL(THIS.this_nQtBxProds, 3) + ","
            loc_cSQL = loc_cSQL + " qtprods = "    + FormatarNumeroSQL(THIS.this_nQtProds, 3) + ","
            loc_cSQL = loc_cSQL + " datatrans = "  + FormatarDataSQL(THIS.this_dDataTrans) + ","
            loc_cSQL = loc_cSQL + " locals = "     + EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ","
            loc_cSQL = loc_cSQL + " ntrans = "     + FormatarNumeroSQL(THIS.this_nNTrans, 0) + ","
            loc_cSQL = loc_cSQL + " qtreservas = " + FormatarNumeroSQL(THIS.this_nQtReservas, 3) + ","
            loc_cSQL = loc_cSQL + " empdopnums = " + EscaparSQL(LEFT(THIS.this_cEmpDopNums, 29)) + ","
            loc_cSQL = loc_cSQL + " chksubn = "    + IIF(THIS.this_lChkSubN, 1, 0) + ","
            loc_cSQL = loc_cSQL + " compris = "    + FormatarNumeroSQL(THIS.this_nCompris, 2) + ","
            loc_cSQL = loc_cSQL + " dtalts = "     + FormatarDataSQL(THIS.this_dDtAlts) + ","
            loc_cSQL = loc_cSQL + " chaveexterna = " + EscaparSQL(LEFT(THIS.this_cChaveExterna, 33))
            loc_cSQL = loc_cSQL + " WHERE cidchaves = " + EscaparSQL(THIS.this_cCidChaves)

            IF USED("cursor_4c_Update")
                USE IN cursor_4c_Update
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Update")

            IF loc_nResultado < 0
                MsgErro("Erro ao atualizar item do movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                THIS.RegistrarAuditoria("UPDATE")
                IF USED("cursor_4c_Update")
                    USE IN cursor_4c_Update
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

