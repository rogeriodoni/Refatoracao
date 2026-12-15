# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (4)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIDCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPS, 0, CODIGOS, CPROS, NOSS, GRUPOS, DATAS, VALUE, _NVEZES, CEMPS, DOPPS, NUMPS, CHKDESTS, NOPS, EMPDNPS, SERVICOS, CGRUS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'GERBALS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPS, 0, CODIGOS, CPROS, NOSS, GRUPOS, DATAS, VALUE, _NVEZES, CEMPS, DOPPS, NUMPS, CHKDESTS, NOPS, EMPDNPS, SERVICOS, CGRUS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ICLIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPS, 0, CODIGOS, CPROS, NOSS, GRUPOS, DATAS, VALUE, _NVEZES, CEMPS, DOPPS, NUMPS, CHKDESTS, NOPS, EMPDNPS, SERVICOS, CGRUS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ICL' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPS, 0, CODIGOS, CPROS, NOSS, GRUPOS, DATAS, VALUE, _NVEZES, CEMPS, DOPPS, NUMPS, CHKDESTS, NOPS, EMPDNPS, SERVICOS, CGRUS, CONTAS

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
  ControlSource = "crSigCdPsc.codigos"
  ControlSource = "crSigCdPsc.grupos"
  ControlSource = "crSigCdPsc.contas"
  ControlSource = "crSigCdPsc.datas"
  Column2.ControlSource = ""
  Column3.ControlSource = ""
  Column4.ControlSource = ""
  ControlSource = "XPESAI.TPOPS"
	.Column1.ControlSource  = 'xPesaI.CPros'
	.Column2.ControlSource  = 'xPesaI.Qtds'
	.Column3.ControlSource  = 'xPesaI.Obs'
	.Column4.ControlSource  = 'xPesaI.TpOps'
	.Column5.Controlsource  = 'xPesaI.Noss'
	.Column6.ControlSource  = 'xPesaI.Usuars'
	.Column7.ControlSource  = 'xPesaI.Pesos'
Select crSigCdPsc
lcQuery = [Delete From SigCdPsi ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, '') < 1)
lcQryPesa = [Select * ] + ;
			  [From SigCdPsc ] + ;
		Select *,'   ' as Mercs From CrSigCdPsi Where 0 = 1 Into Cursor xPesaI ReadWrite
		.Pagina.Lista.Grade.Column2.ControlSource = [Nvl(crSigCdPsc.Datas, Ctot(''))]
		lcSql = [Select * From SigCdGpr ]
		ThisForm.Podatamgr.Sqlexecute(lcSql,'PesaGgrp')
		Select PesaGgrp
	lcQuery = [Select Top 1 Datas ] + ;
			    [From SigCdFcx ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'LocalFecha') < 1)
	Select LocalFecha
	lcUpdate = [UpDate SigCdPsc Set NumBals = NumBals Where Codigos = ]+Str(CrSigCdPsc.Codigos)
	If (ThisForm.poDataMgr.SqlExecute(lcUpDate, '') < 1)
		lcQuery = [Select a.*, b.Mercs ] + ;
				    [From SigCdPsi a, SigCdPro b ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'LocalPesaI') < 1)
		Select LocalPesaI
			Insert Into xPesai From Array Memvar
	Select xPesaI
				Select crSigCdPsc
	Select crSigCdPsc
		lcQuery = [Select Top 1 Datas ] + ;
				    [From SigCdFcx ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'LocalFecha') < 1)
		Select LocalFecha
			lcSql = [Select a.Noss,b.codigos,b.datas From SigCdPsi a, SigCdPsc b Where a.Noss > 0 And ]+;
			If (ThisForm.poDataMgr.SqlExecute(lcSql, 'LocalPesa') < 1)
			Select LocalPesa
			Select xPesai
					If xPesai.Noss > 0 And Seek(xPesai.noss,'LocalPesa')
					=Seek(xPesaI.Mercs,'PesaGgrp','Codigos')
		lcQuery = [Delete From SigCdPsi ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, '') < 1)
		Select xPesaI
				Select xPesaI
				Select crSigCdPsi
		If Not ThisForm.poDataMgr.Update('crSigCdPsc')
			=MessageBox('Favor Reinicializar o Processo!!!', 16, 'Falha na Conexão (Update - crSigCdPsc)')
			If Not ThisForm.poDataMgr.Update('crSigCdPsi')
				=MessageBox('Favor Reinicializar o Processo!!!', 16, 'Falha na Conexão (Update - crSigCdPsi)')
		Insert Into xPesaI (Emps, Codigos, Cpros, Qtds, Obs) ;
	lcQuery = [Select Cods, Descs, pFalhas, Grupos ] + ;
				[From SigOpOpt ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'TmpOpt') < 1)
	Select TmpOpt
	If Not Seek(This.Value)
			Select LocalNens
	lcSql = [Select Cemps, EmpBals From SigCdEmp Where Cemps = ']+_Empr+[']
	ThisForm.Podatamgr.Sqlexecute(lcSql,'LocalEmp')
	lcSql = [Select Nenvs, cIdChaves, GrupoDs, ContaDs ] + ;
			[From SigPdMvf ] + ;
	=Thisform.Podatamgr.Sqlexecute(lcSql,'TmpMfas')
	Select TmpMfas
		lcSql = [Select dopps From SigCdOpd where ChkDests = 1 ]
		ThisForm.Podatamgr.Sqlexecute(lcsql,'TmpOpp')
		Select LocalMfas
			lcQuery = [Select Nops, Datas, Dopps, GrupoOs, ContaOs, GrupoDs, ContaDs, CodPds, Ordems, cIdChaves, Qtds ] + ;
					  [From SigPdMvf ] + ;
			ThisForm.Podatamgr.Sqlexecute(lcquery,'TmpMfas')
	Select TmpMfas
	Select Noss, Sum(1) as Qtde From xPesai Where noSs = _Nenv And Recno() <> xRegistro Into Cursor ChkDupl group by 1
	Select chkDupl
	=Seek(xPesaI.Mercs,'PesaGgrp','Codigos')
			Select LocalNens
	lcSql = [Select Cemps, EmpBals From SigCdEmp Where Cemps = ']+_Empr+[']
	ThisForm.Podatamgr.Sqlexecute(lcSql,'LocalEmp')
	lcSql = [Select Nenvs, cIdChaves, GrupoDs, ContaDs, EmpDNPs ] + ;
			[From SigPdMvf ] + ;
	=Thisform.Podatamgr.Sqlexecute(lcSql,'TmpMfas')
	Select TmpMfas
		lcSql = [Select dopps From SigCdOpd where ChkDests = 1 ]
		ThisForm.Podatamgr.Sqlexecute(lcsql,'TmpOpp')
		Select LocalMfas
			lcQuery = [Select Nops, Datas, Dopps, GrupoOs, ContaOs, GrupoDs, ContaDs, CodPds, Ordems, cIdChaves, Qtds, EmpDNPs ] + ;
					  [From SigPdMvf ] + ;
			ThisForm.Podatamgr.Sqlexecute(lcquery,'TmpMfas')
	Select TmpMfas
	Select Noss, Sum(1) as Qtde From xPesai Where noSs = _Nenv Into Cursor ChkDupl group by 1
	Select chkDupl
Select xPesai
		Delete
		Delete For Noss = lnOP
			Select LocalNens
	lcSql = [Select Cemps, EmpBals From SigCdEmp Where Cemps = ']+_Empr+[']
	ThisForm.Podatamgr.Sqlexecute(lcSql,'LocalEmp')
	lcSql = [Select Nenvs, cIdChaves, GrupoDs, ContaDs, EmpDNPs, Codpds ] + ;
			[From SigPdMvf ] + ;
	=Thisform.Podatamgr.Sqlexecute(lcSql,'TmpMfas')
	Select TmpMfas
		lcSql = [Select dopps From SigCdOpd where ChkDests = 1 ]
		ThisForm.Podatamgr.Sqlexecute(lcsql,'TmpOpp')
		Select LocalMfas
			lcQuery = [Select Nops, Datas, Dopps, GrupoOs, ContaOs, GrupoDs, ContaDs, CodPds, Ordems, cIdChaves, Qtds, EmpDNPs ] + ;
					  [From SigPdMvf ] + ;
			ThisForm.Podatamgr.Sqlexecute(lcquery,'TmpMfas')
	Select TmpMfas
	Select Noss, Sum(1) as Qtde From xPesai Where noSs = _Nenv Into Cursor ChkDupl group by 1
	Select chkDupl
	lcsql = [Select MatPrincs,Cgrus From SigCdPro Where Cpros = ']+TmpMfas.codpds+[']
	ThisForm.Podatamgr.SqlExecute(lcsql,'LocalPro')
	lcsql = [Select Mercs From SigCdGrp Where Cgrus = ']+LocalPro.Cgrus+[']
	ThisForm.PodataMgr.SqlExecute(lcsql,'LocalGru')
	lcsql = [Select MatPrincs From SigCdGpr Where Codigos = ']+LocalGru.Mercs+[']
	ThisForm.PodataMgr.Sqlexecute(lcsql,'LocalGgrp')
	lcQuery = [SELECT a.cmats, b.dpros, a.Qtds, b.cunis, a.peso2s, b.cunips, a.Pesos, b.Varias, a.Nops as Nenvs ] +;
			  [from SigCdNei a Inner Join SigCdPro b On a.CMats = b.Cpros ] +;
			  [SELECT a.cmats, b.dpros, a.Qtds, b.cunis, a.peso2s, b.cunips, a.Pesos, b.Varias, a.Nenvs ] +;
			  [from SigCdNei a Inner Join SigCdPro b On a.CMats = b.Cpros ] +;
	If ThisForm.poDataMgr.SqlExecute(lcQuery,'TmpNensi') < 1
	Select TmpNensi
	Select TmpNensi
		Select TmpNensi
		If Seek(_Nenv)
			Insert Into xPesaI (Emps, Codigos, Cpros, Qtds, Pesos, Obs, Noss) ;
		Select TmpNensi	
			Insert Into xPesaI (Emps, Codigos, Cpros, Qtds, Pesos, Obs, Noss) ;
		Select xPesaI

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcPes.prg) - TRECHOS RELEVANTES PARA PASS SQL (2250 linhas total):

*-- Linhas 81 a 106:
81: *     grade para Alterar/Excluir/Visualizar; bloqueia Alterar/Excluir por
82: *     Fechamento de Balanco (ProcBals) e por periodo contra SigCdFcx+
83: *     SigCdPac.ndFechas (formula do legado transcrita literal - regra #17);
84: *     aplica o touch-lock otimista (UpDate SigCdPsc Set NumBals=NumBals);
85: *     carrega os itens da sessao (CarregarItensSessao - SigCdPsi+SigCdPro,
86: *     cursor temporario + ZAP + APPEND, regra #34) e o cabecalho
87: *     (CarregarCabecalhoSessao - Codigos/Datas/Grupo/Conta + descricoes via
88: *     SigCdGcr/SigCdCli); navega para a Pagina Dados.
89: *   - INCLUIR reserva Codigos (fGerUniqueKey) e cidchaves (fUniqueIds) da
90: *     NOVA sessao (this_nCodigoSessao/this_cCidchavesSessao) - consumidos
91: *     pelo INSERT de SigCdPsc em BtnSalvarClick (Fase 8/8); se o usuario
92: *     cancelar, a Fase 8/8 devolve o numero com fCanUniqueKey (legado:
93: *     Grupo_Salva.Cancelar.Click).
94: *   - NAO inclui (ficam para a Fase 8/8, por fora do escopo desta fase):
95: *     BtnBuscarClick (procurar), BtnSalvarClick/BtnCancelarClick (Grupo_
96: *     Salva - persistencia real de SigCdPsc/SigCdPsi), Valid das colunas do
97: *     grid de itens (regra #46 - lookup de produto/tipo, cadeia de O.S.),
98: *     GetOP/getPesoFab, FormParaBO/BOParaForm, AjustarBotoesPorModo.
99: *   - CProAnt (legado: ultimo produto usado, default da 1a linha em branco
100: *     da grade - vem de SigCdPam.Ouros) NAO portado: SigCdPam eh config. de
101: *     balanca serial, fora de escopo (ver Fase 6/8) - a linha em branco sai
102: *     com Cpros vazio, usuario digita/busca o produto normalmente.
103: *==============================================================================
104: 
105: DEFINE CLASS FormSigLcPes AS FormBase
106: 

*-- Linhas 133 a 151:
133:     *-- cabecalho da sessao (SigCdPsc) sao entidades DIFERENTES - ver nota de
134:     *-- CarregarLista(). this_nCodigoSessao/this_cCidchavesSessao sao
135:     *-- reservados em BtnIncluirClick (legado: Grupo_op.Click - fGerUniqueKey/
136:     *-- fUniqueIds) e consumidos pelo INSERT de SigCdPsc em BtnSalvarClick
137:     *-- (Fase 8/8).
138:     this_nCodigoSessao    = 0
139:     this_cCidchavesSessao = ""
140:     this_cEmpsSessao      = ""
141: 
142:     *-- "Ant*" do legado (ThisForm.AntDtIni/AntDtFin/AntEmpr) - ultimo filtro
143:     *-- usado para popular cursor_4c_Dados; compara no LostFocus de Dt_final
144:     *-- (legado) para so reconsultar quando o filtro de fato mudou.
145:     this_dUltimoDtIni     = {}
146:     this_dUltimoDtFin     = {}
147:     this_cUltimoEmpFiltro = ""
148: 
149:     *===========================================================================
150:     * Init - Inicializa o formulario
151:     * REGRA CRITICA: Apenas RETURN DODEFAULT()

*-- Linhas 558 a 592:
558:         BINDEVENT(loc_oPagina.cnt_4c_Periodo.txt_4c_DtFinal, "LostFocus", THIS, "DtFinalLostFocus")
559: 
560:         *-- Grid de listagem das sessoes de pesagem (legado: Pagina.Lista.Grade)
561:         *-- ColumnCount/RecordSource/ControlSource entram em CarregarLista()
562:         *-- (regra #41 - o cursor ainda nao existe aqui).
563:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
564:         WITH loc_oPagina.grd_4c_Lista
565:             .Top                = 117
566:             .Left               = 26
567:             .Width              = 880
568:             .Height             = 498
569:             .FontName           = "Verdana"
570:             .FontSize           = 8
571:             .ForeColor          = RGB(90, 90, 90)
572:             .BackColor          = RGB(255, 255, 255)
573:             .GridLineColor      = RGB(238, 238, 238)
574:             .HighlightBackColor = RGB(255, 255, 255)
575:             .HighlightForeColor = RGB(15, 41, 104)
576:             .HighlightStyle     = 2
577:             .DeleteMark         = .F.
578:             .RecordMark         = .F.
579:             .RowHeight          = 16
580:             .ScrollBars         = 2
581:             .GridLines          = 3
582:             .Visible            = .T.
583:         ENDWITH
584: 
585:         *-- BINDEVENT dos 4 botoes CRUD principais (legado: Grupo_op.Click,
586:         *-- opcoes 1/2/3/4 - Inserir/Consultar/Alterar/Excluir). cmd_4c_Buscar
587:         *-- (opcao 5/procurar) fica para a Fase 8/8 (regra: nao fazer BINDEVENT
588:         *-- para metodo ainda inexistente - estoura no proprio BINDEVENT()).
589:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
590:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
591:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
592:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")

*-- Linhas 657 a 680:
657:         ENDWITH
658: 
659:         *-- Campos principais - Parte 1/2 (CLAUDE.md regra #41: sem
660:         *-- ControlSource direto para cursor_4c_Dados aqui - o cursor so
661:         *-- existe depois de CarregarLista(). Estes campos pertencem ao
662:         *-- cabecalho da SESSAO (crSigCdPsc), nao ao SigLcPesBO (SigCdPsi) -
663:         *-- FormParaBO/BOParaForm e o carregamento real entram depois.
664: 
665:         *-- Campo Codigo (legado: Say2 + getCodigos, ControlSource=crSigCdPsc.codigos)
666:         loc_oPagina.AddObject("lbl_4c_Codigo", "Label")
667:         WITH loc_oPagina.lbl_4c_Codigo
668:             .Caption   = "C" + CHR(243) + "digo :"
669:             .Top       = 136
670:             .Left      = 82
671:             .Width     = 42
672:             .Height    = 15
673:             .FontName  = "Tahoma"
674:             .FontSize  = 8
675:             .ForeColor = RGB(90, 90, 90)
676:             .BackStyle = 0
677:             .AutoSize  = .F.
678:             .Visible   = .T.
679:         ENDWITH
680: 

*-- Linhas 694 a 712:
694:             .Visible       = .T.
695:         ENDWITH
696: 
697:         *-- Campo Data (legado: Say3 + getDatas, ControlSource=crSigCdPsc.datas)
698:         loc_oPagina.AddObject("lbl_4c_Data", "Label")
699:         WITH loc_oPagina.lbl_4c_Data
700:             .Caption   = "Data :"
701:             .Top       = 136
702:             .Left      = 385
703:             .Width     = 32
704:             .Height    = 15
705:             .FontName  = "Tahoma"
706:             .FontSize  = 8
707:             .ForeColor = RGB(90, 90, 90)
708:             .BackStyle = 0
709:             .AutoSize  = .F.
710:             .Visible   = .T.
711:         ENDWITH
712: 

*-- Linhas 953 a 1024:
953:         *-- Grid de itens da pesagem (legado: fwgrade1, ligado ao cursor local
954:         *-- xPesaI). Aqui liga a cursor_4c_Itens - cursor LOCAL (nao SQL),
955:         *-- entao pode ser criado e vinculado diretamente aqui (regra #41 so
956:         *-- se aplica a cursor que vem de SQLEXEC). ColumnOrder/Width/Caption
957:         *-- transcritos do montagrades + dump de Header1 do legado. Valid de
958:         *-- cada coluna (lookup de produto/tipo, cadeia de O.S.) fica para
959:         *-- Fase 7/8 (regra #46).
960:         THIS.CriarCursorItens()
961: 
962:         loc_oPagina.AddObject("grd_4c_Itens", "Grid")
963:         WITH loc_oPagina.grd_4c_Itens
964:             .Top        = 262
965:             .Left       = 4
966:             .Width      = 785
967:             .Height     = 362
968:             .FontName   = "Courier New"
969:             .FontSize   = 8
970:             .ReadOnly   = .F.
971:             .DeleteMark = .F.
972:             .RecordMark = .F.
973:             .ScrollBars = 2
974:             .GridLines  = 3
975:             .Visible    = .T.
976:         ENDWITH
977: 
978:         loc_oPagina.grd_4c_Itens.ColumnCount  = 7
979:         loc_oPagina.grd_4c_Itens.RecordSource = "cursor_4c_Itens"
980: 
981:         WITH loc_oPagina.grd_4c_Itens
982:             .Column1.ControlSource = "cursor_4c_Itens.cpros"
983:             .Column2.ControlSource = "cursor_4c_Itens.qtds"
984:             .Column3.ControlSource = "cursor_4c_Itens.obs"
985:             .Column4.ControlSource = "cursor_4c_Itens.tpops"
986:             .Column5.ControlSource = "cursor_4c_Itens.noss"
987:             .Column6.ControlSource = "cursor_4c_Itens.usuars"
988:             .Column7.ControlSource = "cursor_4c_Itens.pesos"
989: 
990:             .Column1.Width = 108
991:             .Column2.Width = 73
992:             .Column3.Width = 240
993:             .Column4.Width = 100
994:             .Column5.Width = 79
995:             .Column6.Width = 75
996:             .Column7.Width = 73
997: 
998:             *-- ColumnOrder (ordem visual - legado: fwgrade1.ColumnN.ColumnOrder)
999:             .Column3.ColumnOrder = 6
1000:             .Column4.ColumnOrder = 4
1001:             .Column5.ColumnOrder = 5
1002:             .Column6.ColumnOrder = 7
1003:             .Column7.ColumnOrder = 3
1004: 
1005:             .Column1.Text1.MaxLength = 10
1006:             .Column3.Text1.MaxLength = 50
1007:             .Column2.Text1.InputMask = "999,999.999"
1008: 
1009:             *-- Headers APOS RecordSource/ControlSource (reseta captions)
1010:             .Column1.Header1.Caption = "Produto"
1011:             .Column2.Header1.Caption = "Quantidade"
1012:             .Column3.Header1.Caption = "Observa" + CHR(231) + CHR(227) + "o"
1013:             .Column4.Header1.Caption = "Tipo Material"
1014:             .Column5.Header1.Caption = "N" + CHR(250) + "mero O.S."
1015:             .Column6.Header1.Caption = "Usu" + CHR(225) + "rio"
1016:             .Column7.Header1.Caption = "Peso"
1017: 
1018:             .FontName = "Courier New"
1019:             .FontSize = 8
1020:         ENDWITH
1021: 
1022:         *-- Container BotoesAcao (Grupo_Salva no legado)
1023:         *-- (layout canonico do framework: Top=33, Left=842, Width=160, Height=85)
1024:         loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")

*-- Linhas 1101 a 1119:
1101:         ENDIF
1102: 
1103:         SET NULL ON
1104:         CREATE CURSOR cursor_4c_Itens ;
1105:             (cpros C(14), qtds N(11,3), obs C(50), tpops C(15), ;
1106:              noss N(10,0), usuars C(10), pesos N(11,3), ;
1107:              cunips C(3), peso2s N(11,3), mercs C(3))
1108:         SET NULL OFF
1109:     ENDPROC
1110: 
1111:     *===========================================================================
1112:     * CarregarLista - Carrega a grade da Pagina Lista.
1113:     * O legado (SIGLCPES.Init) lista SESSOES de pesagem (SigCdPsc), nao os
1114:     * itens de SigCdPsi (entidade do SigLcPesBO) - transcrito do AddCursor/
1115:     * pColuna do Init legado (CLAUDE.md regra #35):
1116:     *   .AddCursor('SigCdPsc', 'CidChaves', 'crSigCdPsc', '', Grade, lcQryPesa)
1117:     *   .pColuna('Codigos','','','Codigo',080,.t.) / Datas / Grupos / Contas
1118:     * Filtro por Emps+periodo sempre aplicado (regra #35a). Os campos de
1119:     * filtro (Cnt_periodo) entram na Fase 5/6 - por ora usa os mesmos

*-- Linhas 1142 a 1182:
1142:                 loc_dDtFin = DATE()
1143:             ENDIF
1144: 
1145:             loc_cSQL = "SELECT Codigos, Datas, Grupos, Contas, ProcBals" + ;
1146:                 " FROM SigCdPsc" + ;
1147:                 " WHERE Emps = " + EscaparSQL(loc_cEmp) + ;
1148:                 " AND Datas >= " + FormatarDataSQL(loc_dDtIni) + ;
1149:                 " AND Datas < "  + FormatarDataSQL(loc_dDtFin + 1)
1150: 
1151:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
1152: 
1153:             IF loc_nResultado < 0
1154:                 MsgErro("Erro ao carregar lista de pesagens:" + CHR(13) + ;
1155:                     CapturarErroSQL(), "Erro SQL")
1156:                 loc_lResultado = .F.
1157:             ELSE
1158:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1159: 
1160:                 *-- RecordSource ANTES de ControlSource (regra ja conhecida)
1161:                 loc_oGrid.ColumnCount  = 4
1162:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
1163: 
1164:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.Codigos"
1165:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.Datas"
1166:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.Grupos"
1167:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.Contas"
1168: 
1169:                 loc_oGrid.Column1.Width = 80
1170:                 loc_oGrid.Column2.Width = 80
1171:                 loc_oGrid.Column3.Width = 150
1172:                 loc_oGrid.Column4.Width = 150
1173: 
1174:                 *-- Headers APOS RecordSource (RecordSource reseta captions)
1175:                 loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
1176:                 loc_oGrid.Column2.Header1.Caption = "Data"
1177:                 loc_oGrid.Column3.Header1.Caption = "Grupo"
1178:                 loc_oGrid.Column4.Header1.Caption = "Conta"
1179: 
1180:                 *-- Realce verde nas sessoes com fechamento de balanco
1181:                 *-- (legado: SetAll('DynamicBackColor', 'Iif(CrSigCdPsc.ProcBals,...)'))
1182:                 loc_oGrid.SetAll("DynamicBackColor", ;

*-- Linhas 1287 a 1312:
1287:     *      Balanco (ProcBals) e bloqueio de periodo contra SigCdFcx+SigCdPac
1288:     *      (regra #17 - formula do legado transcrita literal, inclusive a
1289:     *      carencia em dias de SigCdPac.ndFechas).
1290:     *   3) ALTERAR/EXCLUIR: "touch-lock" otimista (legado: UpDate SigCdPsc
1291:     *      Set NumBals = NumBals Where Codigos = ... - 0 linhas afetadas
1292:     *      significa que o registro foi alterado/removido por outro usuario).
1293:     *   4) Carrega os itens da sessao (ALTERAR/EXCLUIR/VISUALIZAR) ou reserva
1294:     *      um novo codigo (INCLUIR), carrega o cabecalho na Pagina Dados e
1295:     *      navega para ela.
1296:     * NAO persiste nada (exceto o touch-lock) - a gravacao real (INSERT/
1297:     * UPDATE/DELETE de SigCdPsc/SigCdPsi) fica em BtnSalvarClick (Fase 8/8),
1298:     * exatamente como no legado (Grupo_Salva.Salva.Click).
1299:     *===========================================================================
1300:     PROTECTED PROCEDURE ProcessarOpcaoCrud(par_cModo)
1301:         LOCAL loc_lProsseguir, loc_cEmp, loc_cGrupo, loc_cConta, loc_cSQL
1302:         LOCAL loc_nResultado, loc_dDtFecha, loc_nDiasCarencia, loc_oPagina
1303:         loc_lProsseguir = .T.
1304:         loc_oPagina      = THIS.pgf_4c_Paginas.Page2
1305: 
1306:         TRY
1307:             *-- Alterar/Excluir/Visualizar exigem sessao selecionada na Lista
1308:             IF INLIST(par_cModo, "ALTERAR", "EXCLUIR", "VISUALIZAR")
1309:                 IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados")
1310:                     MsgAviso("Selecione uma sess" + CHR(227) + "o de pesagem na lista!")
1311:                     loc_lProsseguir = .F.
1312:                 ENDIF

*-- Linhas 1329 a 1363:
1329:                 loc_cGrupo = ALLTRIM(cursor_4c_Dados.Grupos)
1330:                 loc_cConta = ALLTRIM(cursor_4c_Dados.Contas)
1331: 
1332:                 loc_cSQL = "SELECT TOP 1 Datas FROM SigCdFcx" + ;
1333:                     " WHERE Emps = "   + EscaparSQL(loc_cEmp) + ;
1334:                     " AND Grupos = "   + EscaparSQL(loc_cGrupo) + ;
1335:                     " AND Contas = "   + EscaparSQL(loc_cConta) + ;
1336:                     " ORDER BY Datas DESC"
1337: 
1338:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Fecha")
1339: 
1340:                 IF loc_nResultado < 0
1341:                     MsgErro("Erro ao verificar fechamento de balan" + CHR(231) + "o:" + ;
1342:                         CHR(13) + CapturarErroSQL(), "Erro SQL")
1343:                     loc_lProsseguir = .F.
1344:                 ELSE
1345:                     IF USED("cursor_4c_Fecha") AND RECCOUNT("cursor_4c_Fecha") > 0
1346:                         loc_nDiasCarencia = 0
1347: 
1348:                         IF SQLEXEC(gnConnHandle, "SELECT TOP 1 ndFechas FROM SigCdPac", ;
1349:                                 "cursor_4c_Parms") >= 0
1350:                             IF USED("cursor_4c_Parms") AND RECCOUNT("cursor_4c_Parms") > 0
1351:                                 loc_nDiasCarencia = TratarNulo(cursor_4c_Parms.ndFechas, 0)
1352:                             ENDIF
1353:                         ENDIF
1354:                         IF USED("cursor_4c_Parms")
1355:                             USE IN cursor_4c_Parms
1356:                         ENDIF
1357: 
1358:                         loc_dDtFecha = ConverterParaData(cursor_4c_Fecha.Datas) + loc_nDiasCarencia
1359: 
1360:                         IF DTOS(cursor_4c_Dados.Datas) < DTOS(loc_dDtFecha)
1361:                             MsgAviso("Per" + CHR(237) + "odo Bloqueado Para a Conta de Origem...")
1362:                             loc_lProsseguir = .F.
1363:                         ENDIF

*-- Linhas 1369 a 1392:
1369:                 ENDIF
1370:             ENDIF
1371: 
1372:             *-- Touch-lock otimista (legado: UpDate SigCdPsc Set NumBals = NumBals)
1373:             IF loc_lProsseguir AND INLIST(par_cModo, "ALTERAR", "EXCLUIR")
1374:                 loc_cSQL = "UPDATE SigCdPsc SET NumBals = NumBals WHERE Codigos = " + ;
1375:                     FormatarNumeroSQL(cursor_4c_Dados.Codigos, 0)
1376: 
1377:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
1378: 
1379:                 IF loc_nResultado < 1
1380:                     MsgErro("Movimenta" + CHR(231) + CHR(227) + "o sendo utilizada por outro usu" + ;
1381:                         CHR(225) + "rio!")
1382:                     loc_lProsseguir = .F.
1383:                 ENDIF
1384:             ENDIF
1385: 
1386:             IF loc_lProsseguir
1387:                 IF par_cModo = "INCLUIR"
1388:                     THIS.LimparCampos()
1389:                 ENDIF
1390: 
1391:                 THIS.CarregarItensSessao(par_cModo)
1392:                 THIS.CarregarCabecalhoSessao(par_cModo)

*-- Linhas 1429 a 1465:
1429:         ENDIF
1430: 
1431:         IF INLIST(par_cModo, "ALTERAR", "EXCLUIR", "VISUALIZAR")
1432:             loc_cSQL = "SELECT a.cpros, a.qtds, a.obs, a.tpops, a.noss," + ;
1433:                 " a.usuars, a.pesos, a.cunips, a.peso2s, b.mercs" + ;
1434:                 " FROM SigCdPsi a, SigCdPro b" + ;
1435:                 " WHERE a.emps = "  + EscaparSQL(ALLTRIM(cursor_4c_Dados.Emps)) + ;
1436:                 " AND a.codigos = " + FormatarNumeroSQL(cursor_4c_Dados.Codigos, 0) + ;
1437:                 " AND a.cpros = b.cpros" + ;
1438:                 " ORDER BY a.cpros, a.noss"
1439: 
1440:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ItensTemp")
1441: 
1442:             IF loc_nResultado < 0
1443:                 MsgErro("Erro ao carregar itens da pesagem:" + CHR(13) + ;
1444:                     CapturarErroSQL(), "Erro SQL")
1445:             ELSE
1446:                 IF USED("cursor_4c_ItensTemp")
1447:                     SELECT cursor_4c_ItensTemp
1448:                     SCAN
1449:                         SCATTER MEMVAR
1450:                         INSERT INTO cursor_4c_Itens FROM MEMVAR
1451:                     ENDSCAN
1452:                     USE IN cursor_4c_ItensTemp
1453:                 ENDIF
1454:             ENDIF
1455:         ENDIF
1456: 
1457:         IF USED("cursor_4c_Itens") AND RECCOUNT("cursor_4c_Itens") = 0
1458:             APPEND BLANK IN cursor_4c_Itens
1459:         ENDIF
1460: 
1461:         IF USED("cursor_4c_Itens")
1462:             GO TOP IN cursor_4c_Itens
1463:         ENDIF
1464: 
1465:         THIS.pgf_4c_Paginas.Page2.grd_4c_Itens.Refresh()

*-- Linhas 1498 a 1530:
1498:             loc_oPagina.txt_4c_CdGrupo.Value = ALLTRIM(cursor_4c_Dados.Grupos)
1499:             loc_oPagina.txt_4c_CdConta.Value = ALLTRIM(cursor_4c_Dados.Contas)
1500: 
1501:             loc_cSQL = "SELECT descrs FROM SigCdGcr WHERE codigos = " + ;
1502:                 EscaparSQL(ALLTRIM(cursor_4c_Dados.Grupos))
1503:             loc_oPagina.txt_4c_DsGrupo.Value = ""
1504:             IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescGrupo") >= 0 ;
1505:                     AND USED("cursor_4c_DescGrupo") AND RECCOUNT("cursor_4c_DescGrupo") > 0
1506:                 loc_oPagina.txt_4c_DsGrupo.Value = ALLTRIM(cursor_4c_DescGrupo.descrs)
1507:             ENDIF
1508:             IF USED("cursor_4c_DescGrupo")
1509:                 USE IN cursor_4c_DescGrupo
1510:             ENDIF
1511: 
1512:             loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + ;
1513:                 EscaparSQL(ALLTRIM(cursor_4c_Dados.Contas))
1514:             loc_oPagina.txt_4c_DsConta.Value = ""
1515:             IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescConta") >= 0 ;
1516:                     AND USED("cursor_4c_DescConta") AND RECCOUNT("cursor_4c_DescConta") > 0
1517:                 loc_oPagina.txt_4c_DsConta.Value = ALLTRIM(cursor_4c_DescConta.rclis)
1518:             ENDIF
1519:             IF USED("cursor_4c_DescConta")
1520:                 USE IN cursor_4c_DescConta
1521:             ENDIF
1522:         ENDIF
1523: 
1524:         *-- Normaliza as guardas de lookup (regra #45) com o valor recem-carregado,
1525:         *-- senao o primeiro LostFocus em Grupo/Conta reabre o picker sem necessidade
1526:         THIS.this_cUltimoCdGrupo = ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value)
1527:         THIS.this_cUltimoDsGrupo = ALLTRIM(loc_oPagina.txt_4c_DsGrupo.Value)
1528:         THIS.this_cUltimoCdConta = ALLTRIM(loc_oPagina.txt_4c_CdConta.Value)
1529:         THIS.this_cUltimoDsConta = ALLTRIM(loc_oPagina.txt_4c_DsConta.Value)
1530:     ENDPROC

*-- Linhas 1600 a 1618:
1600: 
1601:                         IF (loc_oBusca.this_lAchouRegistro OR loc_oBusca.this_lSelecionou) ;
1602:                                 AND USED("cursor_4c_BuscaGrupo")
1603:                             SELECT cursor_4c_BuscaGrupo
1604:                             loc_oPagina.txt_4c_CdGrupo.Value = ALLTRIM(codigos)
1605:                             loc_oPagina.txt_4c_DsGrupo.Value = ALLTRIM(descrs)
1606:                             THIS.this_cUltimoCdGrupo = ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value)
1607:                             THIS.this_cUltimoDsGrupo = ALLTRIM(loc_oPagina.txt_4c_DsGrupo.Value)
1608:                         ENDIF
1609: 
1610:                         IF USED("cursor_4c_BuscaGrupo")
1611:                             USE IN cursor_4c_BuscaGrupo
1612:                         ENDIF
1613:                         loc_oBusca.Release()
1614:                     ENDIF
1615: 
1616:                     loc_oPagina.txt_4c_CdGrupo.Refresh()
1617:                     loc_oPagina.txt_4c_DsGrupo.Refresh()
1618:                 ENDIF

*-- Linhas 1696 a 1714:
1696: 
1697:                         IF (loc_oBusca.this_lAchouRegistro OR loc_oBusca.this_lSelecionou) ;
1698:                                 AND USED("cursor_4c_BuscaConta")
1699:                             SELECT cursor_4c_BuscaConta
1700:                             loc_oPagina.txt_4c_CdConta.Value = ALLTRIM(iclis)
1701:                             loc_oPagina.txt_4c_DsConta.Value = ALLTRIM(rclis)
1702:                             THIS.this_cUltimoCdConta = ALLTRIM(loc_oPagina.txt_4c_CdConta.Value)
1703:                             THIS.this_cUltimoDsConta = ALLTRIM(loc_oPagina.txt_4c_DsConta.Value)
1704:                         ENDIF
1705: 
1706:                         IF USED("cursor_4c_BuscaConta")
1707:                             USE IN cursor_4c_BuscaConta
1708:                         ENDIF
1709:                         loc_oBusca.Release()
1710:                     ENDIF
1711: 
1712:                     loc_oPagina.txt_4c_CdConta.Refresh()
1713:                     loc_oPagina.txt_4c_DsConta.Refresh()
1714:                 ENDIF

*-- Linhas 1826 a 1857:
1826:     * BtnLimparItensClick - "Apaga Tudo" (legado: btnExcluir.Click). Apesar do
1827:     * ToolTipText, o legado NAO limpa a grade inteira: remove so a linha
1828:     * corrente (ou, se ela tem numero de O.S., TODAS as linhas com o mesmo
1829:     * Noss - transcrito literalmente de "Delete For Noss = lnOP").
1830:     *===========================================================================
1831:     PROCEDURE BtnLimparItensClick()
1832:         LOCAL loc_nOP
1833: 
1834:         TRY
1835:             IF USED("cursor_4c_Itens")
1836:                 SELECT cursor_4c_Itens
1837:                 IF !EOF()
1838:                     IF EMPTY(noss)
1839:                         DELETE
1840:                     ELSE
1841:                         loc_nOP = noss
1842:                         DELETE FOR noss = loc_nOP
1843:                     ENDIF
1844:                     PACK
1845:                 ENDIF
1846: 
1847:                 IF RECCOUNT("cursor_4c_Itens") = 0
1848:                     APPEND BLANK IN cursor_4c_Itens
1849:                 ENDIF
1850:                 GO TOP IN cursor_4c_Itens
1851:             ENDIF
1852: 
1853:             THIS.pgf_4c_Paginas.Page2.grd_4c_Itens.Refresh()
1854: 
1855:         CATCH TO loException
1856:             MostrarErro("Erro ao apagar item da pesagem:" + CHR(13) + ;
1857:                 loException.Message, "FormSigLcPes.BtnLimparItensClick")

*-- Linhas 1947 a 1965:
1947:     *===========================================================================
1948:     PROTECTED PROCEDURE FormParaBO()
1949:         IF USED("cursor_4c_Itens")
1950:             SELECT cursor_4c_Itens
1951:             THIS.this_oBusinessObject.this_cEmps    = THIS.this_cEmpsSessao
1952:             THIS.this_oBusinessObject.this_nCodigos = THIS.this_nCodigoSessao
1953:             THIS.this_oBusinessObject.this_cCpros   = ALLTRIM(cpros)
1954:             THIS.this_oBusinessObject.this_nQtds    = qtds
1955:             THIS.this_oBusinessObject.this_cObs     = ALLTRIM(obs)
1956:             THIS.this_oBusinessObject.this_cTpops   = ALLTRIM(tpops)
1957:             THIS.this_oBusinessObject.this_nNoss    = noss
1958:             THIS.this_oBusinessObject.this_cUsuars  = gc_4c_UsuarioLogado
1959:             THIS.this_oBusinessObject.this_nPesos   = pesos
1960:             THIS.this_oBusinessObject.this_cCunips  = ALLTRIM(cunips)
1961:             THIS.this_oBusinessObject.this_nPeso2s  = peso2s
1962:         ENDIF
1963:     ENDPROC
1964: 
1965:     PROTECTED PROCEDURE BOParaForm()

*-- Linhas 2005 a 2023:
2005:     * sao FK obrigatorias preenchidas pelo mesmo mecanismo de lookup - o dump
2006:     * truncou logo apos "Case Empty(.getCdGrupo.Value)", regra de nunca
2007:     * omitir silenciosamente) + grava dentro de transacao (legado cita
2008:     * SqlExecute/Update/Commit/RollBack nos metodosFormChamados).
2009:     *===========================================================================
2010:     PROCEDURE BtnSalvarClick()
2011:         LOCAL loc_oPagina, loc_lValido, loc_lSucesso, loc_nItensValidos
2012: 
2013:         loc_oPagina  = THIS.pgf_4c_Paginas.Page2
2014:         loc_lValido  = .T.
2015:         loc_lSucesso = .F.
2016: 
2017:         TRY
2018:             IF THIS.this_cModoAtual != "EXCLUIR"
2019:                 DO CASE
2020:                     CASE EMPTY(loc_oPagina.txt_4c_Datas.Value)
2021:                         MsgAviso("C" + CHR(243) + "digo Inv" + CHR(225) + "lido!!!")
2022:                         loc_oPagina.txt_4c_Datas.SetFocus()
2023:                         loc_lValido = .F.

*-- Linhas 2036 a 2201:
2036:                 IF loc_lValido
2037:                     loc_nItensValidos = 0
2038:                     IF USED("cursor_4c_Itens")
2039:                         SELECT cursor_4c_Itens
2040:                         SCAN
2041:                             IF !EMPTY(ALLTRIM(cpros))
2042:                                 loc_nItensValidos = loc_nItensValidos + 1
2043:                             ENDIF
2044:                         ENDSCAN
2045:                     ENDIF
2046: 
2047:                     IF loc_nItensValidos = 0
2048:                         MsgAviso("Informe ao menos um produto na grade de itens!")
2049:                         loc_oPagina.grd_4c_Itens.SetFocus()
2050:                         loc_lValido = .F.
2051:                     ENDIF
2052:                 ENDIF
2053:             ENDIF
2054: 
2055:             IF loc_lValido
2056:                 SQLEXEC(gnConnHandle, "BEGIN TRANSACTION")
2057: 
2058:                 DO CASE
2059:                     CASE THIS.this_cModoAtual = "EXCLUIR"
2060:                         loc_lSucesso = THIS.ExcluirSessao()
2061:                     CASE THIS.this_cModoAtual = "INCLUIR"
2062:                         loc_lSucesso = THIS.GravarSessao(.T.)
2063:                     OTHERWISE  && ALTERAR
2064:                         loc_lSucesso = THIS.GravarSessao(.F.)
2065:                 ENDCASE
2066: 
2067:                 IF loc_lSucesso
2068:                     SQLEXEC(gnConnHandle, "COMMIT TRANSACTION")
2069:                     MsgInfo("Registro salvo com sucesso!", "Confirmar")
2070:                     THIS.AlternarPagina(1)
2071:                 ELSE
2072:                     SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
2073:                 ENDIF
2074:             ENDIF
2075: 
2076:         CATCH TO loException
2077:             SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
2078:             MostrarErro("Erro ao salvar pesagem:" + CHR(13) + ;
2079:                 loException.Message, "FormSigLcPes.BtnSalvarClick")
2080:         ENDTRY
2081:     ENDPROC
2082: 
2083:     *===========================================================================
2084:     * GravarSessao - INSERT/UPDATE em SigCdPsc (cabecalho) seguido da gravacao
2085:     * dos itens. par_lNovo=.T. (INCLUIR): INSERT usando Codigos/cidchaves
2086:     * reservados em CarregarCabecalhoSessao (fGerUniqueKey/fUniqueIds, regra
2087:     * #22 - cidchaves eh a PK Fortyus, codigos eh a chave de negocio). par_l-
2088:     * Novo=.F. (ALTERAR): UPDATE pela chave de negocio (codigos+emps).
2089:     *===========================================================================
2090:     PROTECTED PROCEDURE GravarSessao(par_lNovo)
2091:         LOCAL loc_oPagina, loc_cSQL, loc_nResultado, loc_lSucesso
2092:         loc_oPagina  = THIS.pgf_4c_Paginas.Page2
2093:         loc_lSucesso = .F.
2094: 
2095:         IF par_lNovo
2096:             loc_cSQL = "INSERT INTO SigCdPsc" + ;
2097:                 " (cidchaves, emps, codigos, datas, grupos, contas," + ;
2098:                 "  numbals, procbals)" + ;
2099:                 " VALUES (" + ;
2100:                 EscaparSQL(ALLTRIM(THIS.this_cCidchavesSessao))         + ", " + ;
2101:                 EscaparSQL(THIS.this_cEmpsSessao)                       + ", " + ;
2102:                 FormatarNumeroSQL(THIS.this_nCodigoSessao, 0)           + ", " + ;
2103:                 FormatarDataSQL(loc_oPagina.txt_4c_Datas.Value)         + ", " + ;
2104:                 EscaparSQL(ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value))   + ", " + ;
2105:                 EscaparSQL(ALLTRIM(loc_oPagina.txt_4c_CdConta.Value))   + ", 0, 0)"
2106:         ELSE
2107:             loc_cSQL = "UPDATE SigCdPsc SET" + ;
2108:                 " datas = "  + FormatarDataSQL(loc_oPagina.txt_4c_Datas.Value)       + "," + ;
2109:                 " grupos = " + EscaparSQL(ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value)) + "," + ;
2110:                 " contas = " + EscaparSQL(ALLTRIM(loc_oPagina.txt_4c_CdConta.Value)) + ;
2111:                 " WHERE codigos = " + FormatarNumeroSQL(THIS.this_nCodigoSessao, 0) + ;
2112:                 " AND emps = "      + EscaparSQL(THIS.this_cEmpsSessao)
2113:         ENDIF
2114: 
2115:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
2116: 
2117:         IF loc_nResultado < 0
2118:             MsgErro("Erro ao gravar sess" + CHR(227) + "o de pesagem:" + CHR(13) + ;
2119:                 CapturarErroSQL(), "Erro SQL")
2120:         ELSE
2121:             *-- ALTERAR: apaga e regrava os itens - cursor_4c_Itens nao
2122:             *-- rastreia a PK (cidchaves) linha a linha, so os campos visiveis
2123:             *-- na grade, entao delete+reinsert eh o padrao coerente com o
2124:             *-- cursor (regra #34/#48 - nao ha "diff" possivel sem a PK).
2125:             IF !par_lNovo
2126:                 loc_cSQL = "DELETE FROM SigCdPsi WHERE codigos = " + ;
2127:                     FormatarNumeroSQL(THIS.this_nCodigoSessao, 0) + ;
2128:                     " AND emps = " + EscaparSQL(THIS.this_cEmpsSessao)
2129:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
2130:             ENDIF
2131: 
2132:             IF loc_nResultado >= 0
2133:                 loc_lSucesso = THIS.GravarItens()
2134:             ENDIF
2135:         ENDIF
2136: 
2137:         RETURN loc_lSucesso
2138:     ENDPROC
2139: 
2140:     *===========================================================================
2141:     * GravarItens - Persiste cada linha valida (Cpros preenchido) de
2142:     * cursor_4c_Itens via SigLcPesBO (FormParaBO + NovoRegistro + Salvar -
2143:     * sempre INSERT, pois GravarSessao ja apagou os itens antigos no caso de
2144:     * ALTERAR).
2145:     *===========================================================================
2146:     PROTECTED PROCEDURE GravarItens()
2147:         LOCAL loc_lSucesso
2148:         loc_lSucesso = .T.
2149: 
2150:         IF USED("cursor_4c_Itens")
2151:             SELECT cursor_4c_Itens
2152:             SCAN
2153:                 IF loc_lSucesso AND !EMPTY(ALLTRIM(cpros))
2154:                     THIS.FormParaBO()
2155:                     THIS.this_oBusinessObject.NovoRegistro()
2156:                     IF !THIS.this_oBusinessObject.Salvar()
2157:                         loc_lSucesso = .F.
2158:                     ENDIF
2159:                 ENDIF
2160:             ENDSCAN
2161:         ENDIF
2162: 
2163:         RETURN loc_lSucesso
2164:     ENDPROC
2165: 
2166:     *===========================================================================
2167:     * ExcluirSessao - DELETE dos itens (SigCdPsi) e do cabecalho (SigCdPsc)
2168:     * da sessao em edicao.
2169:     *===========================================================================
2170:     PROTECTED PROCEDURE ExcluirSessao()
2171:         LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
2172:         loc_lSucesso = .F.
2173: 
2174:         loc_cSQL = "DELETE FROM SigCdPsi WHERE codigos = " + ;
2175:             FormatarNumeroSQL(THIS.this_nCodigoSessao, 0) + ;
2176:             " AND emps = " + EscaparSQL(THIS.this_cEmpsSessao)
2177:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
2178: 
2179:         IF loc_nResultado < 0
2180:             MsgErro("Erro ao excluir itens da pesagem:" + CHR(13) + ;
2181:                 CapturarErroSQL(), "Erro SQL")
2182:         ELSE
2183:             loc_cSQL = "DELETE FROM SigCdPsc WHERE codigos = " + ;
2184:                 FormatarNumeroSQL(THIS.this_nCodigoSessao, 0) + ;
2185:                 " AND emps = " + EscaparSQL(THIS.this_cEmpsSessao)
2186:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
2187: 
2188:             IF loc_nResultado < 0
2189:                 MsgErro("Erro ao excluir sess" + CHR(227) + "o de pesagem:" + CHR(13) + ;
2190:                     CapturarErroSQL(), "Erro SQL")
2191:             ELSE
2192:                 loc_lSucesso = .T.
2193:             ENDIF
2194:         ENDIF
2195: 
2196:         RETURN loc_lSucesso
2197:     ENDPROC
2198: 
2199:     *===========================================================================
2200:     * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
2201:     * (Pages de PageFrames e Controls de Containers)


### BO (C:\4c\projeto\app\classes\SigLcPesBO.prg):
*====================================================================
* SigLcPesBO.prg
*
* Business Object para Pesagem - item de pesagem (linha do produto pesado)
* Tabela principal: SigCdPsi (cidchaves PK Fortyus, Codigos+Emps ligam ao
* cabecalho da sessao de pesagem - SigCdPsc)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcPesBO AS BusinessBase

    *-- Propriedades da entidade (SigCdPsi)
    this_cCidchaves = ""   && cidchaves char(20) - PK tecnica (UUID fUniqueIds)
    this_cEmps      = ""   && emps char(3)       - empresa
    this_nCodigos   = 0    && codigos numeric(6,0) - codigo da sessao de pesagem (SigCdPsc)
    this_cCpros     = ""   && cpros char(14)     - codigo do produto
    this_nQtds      = 0    && qtds numeric(11,3) - quantidade
    this_cObs       = ""   && obs char(50)       - observacao
    this_cTpops     = ""   && tpops char(15)     - tipo de material/operacao
    this_nNoss      = 0    && noss numeric(10,0) - numero da O.S.
    this_cUsuars    = ""   && usuars char(10)    - usuario
    this_nPesos     = 0    && pesos numeric(11,3) - peso
    this_cCunips    = ""   && cunips char(3)     - unidade de peso
    this_nPeso2s    = 0    && peso2s numeric(11,3) - segundo peso (tara)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = "SigCdPsi"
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
    * CarregarDoCursor - Mapeia campos do cursor crSigCdPsi (ou
    * cursor_4c_* equivalente) para as propriedades do BO
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidchaves = TratarNulo(cidchaves, "C")
            THIS.this_cEmps      = TratarNulo(emps, "C")
            THIS.this_nCodigos   = TratarNulo(codigos, "N")
            THIS.this_cCpros     = TratarNulo(cpros, "C")
            THIS.this_nQtds      = TratarNulo(qtds, "N")
            THIS.this_cObs       = TratarNulo(obs, "C")
            THIS.this_cTpops     = TratarNulo(tpops, "C")
            THIS.this_nNoss      = TratarNulo(noss, "N")
            THIS.this_cUsuars    = TratarNulo(usuars, "C")
            THIS.this_nPesos     = TratarNulo(pesos, "N")
            THIS.this_cCunips    = TratarNulo(cunips, "C")
            THIS.this_nPeso2s    = TratarNulo(peso2s, "N")
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * Inserir - INSERT em SigCdPsi. Gera cidchaves via fUniqueIds()
    * (PK tecnica Fortyus - transcrito de Grupo_Salva.Salva.Click:
    * "Replace ... cIdChaves With fUniqueIds()")
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(THIS.this_cCidchaves))
                THIS.this_cCidchaves = fUniqueIds()
            ENDIF

            loc_cSQL = "INSERT INTO SigCdPsi" + ;
                " (cidchaves, emps, codigos, cpros, qtds, obs," + ;
                "  tpops, noss, usuars, pesos, cunips, peso2s)" + ;
                " VALUES (" + ;
                EscaparSQL(ALLTRIM(THIS.this_cCidchaves)) + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cEmps))      + ", " + ;
                FormatarNumeroSQL(THIS.this_nCodigos, 0)  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCpros))     + ", " + ;
                FormatarNumeroSQL(THIS.this_nQtds, 3)     + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cObs))       + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cTpops))     + ", " + ;
                FormatarNumeroSQL(THIS.this_nNoss, 0)     + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cUsuars))    + ", " + ;
                FormatarNumeroSQL(THIS.this_nPesos, 3)    + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCunips))    + ", " + ;
                FormatarNumeroSQL(THIS.this_nPeso2s, 3)   + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir item de Pesagem:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir item de Pesagem:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE em SigCdPsi pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigCdPsi SET" + ;
                " emps = "    + EscaparSQL(ALLTRIM(THIS.this_cEmps))   + "," + ;
                " codigos = " + FormatarNumeroSQL(THIS.this_nCodigos, 0) + "," + ;
                " cpros = "   + EscaparSQL(ALLTRIM(THIS.this_cCpros))  + "," + ;
                " qtds = "    + FormatarNumeroSQL(THIS.this_nQtds, 3)  + "," + ;
                " obs = "     + EscaparSQL(ALLTRIM(THIS.this_cObs))    + "," + ;
                " tpops = "   + EscaparSQL(ALLTRIM(THIS.this_cTpops))  + "," + ;
                " noss = "    + FormatarNumeroSQL(THIS.this_nNoss, 0)  + "," + ;
                " usuars = "  + EscaparSQL(ALLTRIM(THIS.this_cUsuars)) + "," + ;
                " pesos = "   + FormatarNumeroSQL(THIS.this_nPesos, 3) + "," + ;
                " cunips = "  + EscaparSQL(ALLTRIM(THIS.this_cCunips)) + "," + ;
                " peso2s = "  + FormatarNumeroSQL(THIS.this_nPeso2s, 3) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar item de Pesagem:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar item de Pesagem:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

