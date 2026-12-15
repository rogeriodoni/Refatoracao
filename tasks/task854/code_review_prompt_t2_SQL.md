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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcPes.prg) - TRECHOS RELEVANTES PARA PASS SQL (2269 linhas total):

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

*-- Linhas 1142 a 1201:
1142:                 loc_dDtFin = DATE()
1143:             ENDIF
1144: 
1145:             loc_cSQL = "SELECT Codigos, Datas, Grupos, Contas, ProcBals" + ;
1146:                 " FROM SigCdPsc" + ;
1147:                 " WHERE Emps = " + EscaparSQL(loc_cEmp) + ;
1148:                 " AND Datas >= " + FormatarDataSQL(loc_dDtIni) + ;
1149:                 " AND Datas < "  + FormatarDataSQL(loc_dDtFin + 1)
1150: 
1151:             *-- SQLEXEC em cursor TEMPORARIO - escrever direto em cursor_4c_Dados
1152:             *-- destruiria as colunas do grd_4c_Lista (CLAUDE.md: GRID-SQLEXEC)
1153:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DadosTemp")
1154: 
1155:             IF loc_nResultado < 0
1156:                 MsgErro("Erro ao carregar lista de pesagens:" + CHR(13) + ;
1157:                     CapturarErroSQL(), "Erro SQL")
1158:                 IF USED("cursor_4c_DadosTemp")
1159:                     USE IN cursor_4c_DadosTemp
1160:                 ENDIF
1161:                 loc_lResultado = .F.
1162:             ELSE
1163:                 *-- Mescla o resultado no cursor original sem recriar o alias -
1164:                 *-- preserva as colunas ja configuradas no grd_4c_Lista
1165:                 IF USED("cursor_4c_Dados")
1166:                     SELECT cursor_4c_Dados
1167:                     ZAP
1168:                     APPEND FROM DBF("cursor_4c_DadosTemp")
1169:                 ELSE
1170:                     SELECT * FROM cursor_4c_DadosTemp INTO CURSOR cursor_4c_Dados READWRITE
1171:                 ENDIF
1172: 
1173:                 IF USED("cursor_4c_DadosTemp")
1174:                     USE IN cursor_4c_DadosTemp
1175:                 ENDIF
1176: 
1177:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1178: 
1179:                 *-- RecordSource ANTES de ControlSource (regra ja conhecida)
1180:                 loc_oGrid.ColumnCount  = 4
1181:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
1182: 
1183:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.Codigos"
1184:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.Datas"
1185:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.Grupos"
1186:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.Contas"
1187: 
1188:                 loc_oGrid.Column1.Width = 80
1189:                 loc_oGrid.Column2.Width = 80
1190:                 loc_oGrid.Column3.Width = 150
1191:                 loc_oGrid.Column4.Width = 150
1192: 
1193:                 *-- Headers APOS RecordSource (RecordSource reseta captions)
1194:                 loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
1195:                 loc_oGrid.Column2.Header1.Caption = "Data"
1196:                 loc_oGrid.Column3.Header1.Caption = "Grupo"
1197:                 loc_oGrid.Column4.Header1.Caption = "Conta"
1198: 
1199:                 *-- Realce verde nas sessoes com fechamento de balanco
1200:                 *-- (legado: SetAll('DynamicBackColor', 'Iif(CrSigCdPsc.ProcBals,...)'))
1201:                 loc_oGrid.SetAll("DynamicBackColor", ;

*-- Linhas 1306 a 1331:
1306:     *      Balanco (ProcBals) e bloqueio de periodo contra SigCdFcx+SigCdPac
1307:     *      (regra #17 - formula do legado transcrita literal, inclusive a
1308:     *      carencia em dias de SigCdPac.ndFechas).
1309:     *   3) ALTERAR/EXCLUIR: "touch-lock" otimista (legado: UpDate SigCdPsc
1310:     *      Set NumBals = NumBals Where Codigos = ... - 0 linhas afetadas
1311:     *      significa que o registro foi alterado/removido por outro usuario).
1312:     *   4) Carrega os itens da sessao (ALTERAR/EXCLUIR/VISUALIZAR) ou reserva
1313:     *      um novo codigo (INCLUIR), carrega o cabecalho na Pagina Dados e
1314:     *      navega para ela.
1315:     * NAO persiste nada (exceto o touch-lock) - a gravacao real (INSERT/
1316:     * UPDATE/DELETE de SigCdPsc/SigCdPsi) fica em BtnSalvarClick (Fase 8/8),
1317:     * exatamente como no legado (Grupo_Salva.Salva.Click).
1318:     *===========================================================================
1319:     PROTECTED PROCEDURE ProcessarOpcaoCrud(par_cModo)
1320:         LOCAL loc_lProsseguir, loc_cEmp, loc_cGrupo, loc_cConta, loc_cSQL
1321:         LOCAL loc_nResultado, loc_dDtFecha, loc_nDiasCarencia, loc_oPagina
1322:         loc_lProsseguir = .T.
1323:         loc_oPagina      = THIS.pgf_4c_Paginas.Page2
1324: 
1325:         TRY
1326:             *-- Alterar/Excluir/Visualizar exigem sessao selecionada na Lista
1327:             IF INLIST(par_cModo, "ALTERAR", "EXCLUIR", "VISUALIZAR")
1328:                 IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados")
1329:                     MsgAviso("Selecione uma sess" + CHR(227) + "o de pesagem na lista!")
1330:                     loc_lProsseguir = .F.
1331:                 ENDIF

*-- Linhas 1348 a 1382:
1348:                 loc_cGrupo = ALLTRIM(cursor_4c_Dados.Grupos)
1349:                 loc_cConta = ALLTRIM(cursor_4c_Dados.Contas)
1350: 
1351:                 loc_cSQL = "SELECT TOP 1 Datas FROM SigCdFcx" + ;
1352:                     " WHERE Emps = "   + EscaparSQL(loc_cEmp) + ;
1353:                     " AND Grupos = "   + EscaparSQL(loc_cGrupo) + ;
1354:                     " AND Contas = "   + EscaparSQL(loc_cConta) + ;
1355:                     " ORDER BY Datas DESC"
1356: 
1357:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Fecha")
1358: 
1359:                 IF loc_nResultado < 0
1360:                     MsgErro("Erro ao verificar fechamento de balan" + CHR(231) + "o:" + ;
1361:                         CHR(13) + CapturarErroSQL(), "Erro SQL")
1362:                     loc_lProsseguir = .F.
1363:                 ELSE
1364:                     IF USED("cursor_4c_Fecha") AND RECCOUNT("cursor_4c_Fecha") > 0
1365:                         loc_nDiasCarencia = 0
1366: 
1367:                         IF SQLEXEC(gnConnHandle, "SELECT TOP 1 ndFechas FROM SigCdPac", ;
1368:                                 "cursor_4c_Parms") >= 0
1369:                             IF USED("cursor_4c_Parms") AND RECCOUNT("cursor_4c_Parms") > 0
1370:                                 loc_nDiasCarencia = TratarNulo(cursor_4c_Parms.ndFechas, 0)
1371:                             ENDIF
1372:                         ENDIF
1373:                         IF USED("cursor_4c_Parms")
1374:                             USE IN cursor_4c_Parms
1375:                         ENDIF
1376: 
1377:                         loc_dDtFecha = ConverterParaData(cursor_4c_Fecha.Datas) + loc_nDiasCarencia
1378: 
1379:                         IF DTOS(cursor_4c_Dados.Datas) < DTOS(loc_dDtFecha)
1380:                             MsgAviso("Per" + CHR(237) + "odo Bloqueado Para a Conta de Origem...")
1381:                             loc_lProsseguir = .F.
1382:                         ENDIF

*-- Linhas 1388 a 1411:
1388:                 ENDIF
1389:             ENDIF
1390: 
1391:             *-- Touch-lock otimista (legado: UpDate SigCdPsc Set NumBals = NumBals)
1392:             IF loc_lProsseguir AND INLIST(par_cModo, "ALTERAR", "EXCLUIR")
1393:                 loc_cSQL = "UPDATE SigCdPsc SET NumBals = NumBals WHERE Codigos = " + ;
1394:                     FormatarNumeroSQL(cursor_4c_Dados.Codigos, 0)
1395: 
1396:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
1397: 
1398:                 IF loc_nResultado < 1
1399:                     MsgErro("Movimenta" + CHR(231) + CHR(227) + "o sendo utilizada por outro usu" + ;
1400:                         CHR(225) + "rio!")
1401:                     loc_lProsseguir = .F.
1402:                 ENDIF
1403:             ENDIF
1404: 
1405:             IF loc_lProsseguir
1406:                 IF par_cModo = "INCLUIR"
1407:                     THIS.LimparCampos()
1408:                 ENDIF
1409: 
1410:                 THIS.CarregarItensSessao(par_cModo)
1411:                 THIS.CarregarCabecalhoSessao(par_cModo)

*-- Linhas 1448 a 1484:
1448:         ENDIF
1449: 
1450:         IF INLIST(par_cModo, "ALTERAR", "EXCLUIR", "VISUALIZAR")
1451:             loc_cSQL = "SELECT a.cpros, a.qtds, a.obs, a.tpops, a.noss," + ;
1452:                 " a.usuars, a.pesos, a.cunips, a.peso2s, b.mercs" + ;
1453:                 " FROM SigCdPsi a, SigCdPro b" + ;
1454:                 " WHERE a.emps = "  + EscaparSQL(ALLTRIM(cursor_4c_Dados.Emps)) + ;
1455:                 " AND a.codigos = " + FormatarNumeroSQL(cursor_4c_Dados.Codigos, 0) + ;
1456:                 " AND a.cpros = b.cpros" + ;
1457:                 " ORDER BY a.cpros, a.noss"
1458: 
1459:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ItensTemp")
1460: 
1461:             IF loc_nResultado < 0
1462:                 MsgErro("Erro ao carregar itens da pesagem:" + CHR(13) + ;
1463:                     CapturarErroSQL(), "Erro SQL")
1464:             ELSE
1465:                 IF USED("cursor_4c_ItensTemp")
1466:                     SELECT cursor_4c_ItensTemp
1467:                     SCAN
1468:                         SCATTER MEMVAR
1469:                         INSERT INTO cursor_4c_Itens FROM MEMVAR
1470:                     ENDSCAN
1471:                     USE IN cursor_4c_ItensTemp
1472:                 ENDIF
1473:             ENDIF
1474:         ENDIF
1475: 
1476:         IF USED("cursor_4c_Itens") AND RECCOUNT("cursor_4c_Itens") = 0
1477:             APPEND BLANK IN cursor_4c_Itens
1478:         ENDIF
1479: 
1480:         IF USED("cursor_4c_Itens")
1481:             GO TOP IN cursor_4c_Itens
1482:         ENDIF
1483: 
1484:         THIS.pgf_4c_Paginas.Page2.grd_4c_Itens.Refresh()

*-- Linhas 1517 a 1549:
1517:             loc_oPagina.txt_4c_CdGrupo.Value = ALLTRIM(cursor_4c_Dados.Grupos)
1518:             loc_oPagina.txt_4c_CdConta.Value = ALLTRIM(cursor_4c_Dados.Contas)
1519: 
1520:             loc_cSQL = "SELECT descrs FROM SigCdGcr WHERE codigos = " + ;
1521:                 EscaparSQL(ALLTRIM(cursor_4c_Dados.Grupos))
1522:             loc_oPagina.txt_4c_DsGrupo.Value = ""
1523:             IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescGrupo") >= 0 ;
1524:                     AND USED("cursor_4c_DescGrupo") AND RECCOUNT("cursor_4c_DescGrupo") > 0
1525:                 loc_oPagina.txt_4c_DsGrupo.Value = ALLTRIM(cursor_4c_DescGrupo.descrs)
1526:             ENDIF
1527:             IF USED("cursor_4c_DescGrupo")
1528:                 USE IN cursor_4c_DescGrupo
1529:             ENDIF
1530: 
1531:             loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + ;
1532:                 EscaparSQL(ALLTRIM(cursor_4c_Dados.Contas))
1533:             loc_oPagina.txt_4c_DsConta.Value = ""
1534:             IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescConta") >= 0 ;
1535:                     AND USED("cursor_4c_DescConta") AND RECCOUNT("cursor_4c_DescConta") > 0
1536:                 loc_oPagina.txt_4c_DsConta.Value = ALLTRIM(cursor_4c_DescConta.rclis)
1537:             ENDIF
1538:             IF USED("cursor_4c_DescConta")
1539:                 USE IN cursor_4c_DescConta
1540:             ENDIF
1541:         ENDIF
1542: 
1543:         *-- Normaliza as guardas de lookup (regra #45) com o valor recem-carregado,
1544:         *-- senao o primeiro LostFocus em Grupo/Conta reabre o picker sem necessidade
1545:         THIS.this_cUltimoCdGrupo = ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value)
1546:         THIS.this_cUltimoDsGrupo = ALLTRIM(loc_oPagina.txt_4c_DsGrupo.Value)
1547:         THIS.this_cUltimoCdConta = ALLTRIM(loc_oPagina.txt_4c_CdConta.Value)
1548:         THIS.this_cUltimoDsConta = ALLTRIM(loc_oPagina.txt_4c_DsConta.Value)
1549:     ENDPROC

*-- Linhas 1619 a 1637:
1619: 
1620:                         IF (loc_oBusca.this_lAchouRegistro OR loc_oBusca.this_lSelecionou) ;
1621:                                 AND USED("cursor_4c_BuscaGrupo")
1622:                             SELECT cursor_4c_BuscaGrupo
1623:                             loc_oPagina.txt_4c_CdGrupo.Value = ALLTRIM(codigos)
1624:                             loc_oPagina.txt_4c_DsGrupo.Value = ALLTRIM(descrs)
1625:                             THIS.this_cUltimoCdGrupo = ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value)
1626:                             THIS.this_cUltimoDsGrupo = ALLTRIM(loc_oPagina.txt_4c_DsGrupo.Value)
1627:                         ENDIF
1628: 
1629:                         IF USED("cursor_4c_BuscaGrupo")
1630:                             USE IN cursor_4c_BuscaGrupo
1631:                         ENDIF
1632:                         loc_oBusca.Release()
1633:                     ENDIF
1634: 
1635:                     loc_oPagina.txt_4c_CdGrupo.Refresh()
1636:                     loc_oPagina.txt_4c_DsGrupo.Refresh()
1637:                 ENDIF

*-- Linhas 1715 a 1733:
1715: 
1716:                         IF (loc_oBusca.this_lAchouRegistro OR loc_oBusca.this_lSelecionou) ;
1717:                                 AND USED("cursor_4c_BuscaConta")
1718:                             SELECT cursor_4c_BuscaConta
1719:                             loc_oPagina.txt_4c_CdConta.Value = ALLTRIM(iclis)
1720:                             loc_oPagina.txt_4c_DsConta.Value = ALLTRIM(rclis)
1721:                             THIS.this_cUltimoCdConta = ALLTRIM(loc_oPagina.txt_4c_CdConta.Value)
1722:                             THIS.this_cUltimoDsConta = ALLTRIM(loc_oPagina.txt_4c_DsConta.Value)
1723:                         ENDIF
1724: 
1725:                         IF USED("cursor_4c_BuscaConta")
1726:                             USE IN cursor_4c_BuscaConta
1727:                         ENDIF
1728:                         loc_oBusca.Release()
1729:                     ENDIF
1730: 
1731:                     loc_oPagina.txt_4c_CdConta.Refresh()
1732:                     loc_oPagina.txt_4c_DsConta.Refresh()
1733:                 ENDIF

*-- Linhas 1845 a 1876:
1845:     * BtnLimparItensClick - "Apaga Tudo" (legado: btnExcluir.Click). Apesar do
1846:     * ToolTipText, o legado NAO limpa a grade inteira: remove so a linha
1847:     * corrente (ou, se ela tem numero de O.S., TODAS as linhas com o mesmo
1848:     * Noss - transcrito literalmente de "Delete For Noss = lnOP").
1849:     *===========================================================================
1850:     PROCEDURE BtnLimparItensClick()
1851:         LOCAL loc_nOP
1852: 
1853:         TRY
1854:             IF USED("cursor_4c_Itens")
1855:                 SELECT cursor_4c_Itens
1856:                 IF !EOF()
1857:                     IF EMPTY(noss)
1858:                         DELETE
1859:                     ELSE
1860:                         loc_nOP = noss
1861:                         DELETE FOR noss = loc_nOP
1862:                     ENDIF
1863:                     PACK
1864:                 ENDIF
1865: 
1866:                 IF RECCOUNT("cursor_4c_Itens") = 0
1867:                     APPEND BLANK IN cursor_4c_Itens
1868:                 ENDIF
1869:                 GO TOP IN cursor_4c_Itens
1870:             ENDIF
1871: 
1872:             THIS.pgf_4c_Paginas.Page2.grd_4c_Itens.Refresh()
1873: 
1874:         CATCH TO loException
1875:             MostrarErro("Erro ao apagar item da pesagem:" + CHR(13) + ;
1876:                 loException.Message, "FormSigLcPes.BtnLimparItensClick")

*-- Linhas 1966 a 1984:
1966:     *===========================================================================
1967:     PROTECTED PROCEDURE FormParaBO()
1968:         IF USED("cursor_4c_Itens")
1969:             SELECT cursor_4c_Itens
1970:             THIS.this_oBusinessObject.this_cEmps    = THIS.this_cEmpsSessao
1971:             THIS.this_oBusinessObject.this_nCodigos = THIS.this_nCodigoSessao
1972:             THIS.this_oBusinessObject.this_cCpros   = ALLTRIM(cpros)
1973:             THIS.this_oBusinessObject.this_nQtds    = qtds
1974:             THIS.this_oBusinessObject.this_cObs     = ALLTRIM(obs)
1975:             THIS.this_oBusinessObject.this_cTpops   = ALLTRIM(tpops)
1976:             THIS.this_oBusinessObject.this_nNoss    = noss
1977:             THIS.this_oBusinessObject.this_cUsuars  = gc_4c_UsuarioLogado
1978:             THIS.this_oBusinessObject.this_nPesos   = pesos
1979:             THIS.this_oBusinessObject.this_cCunips  = ALLTRIM(cunips)
1980:             THIS.this_oBusinessObject.this_nPeso2s  = peso2s
1981:         ENDIF
1982:     ENDPROC
1983: 
1984:     PROTECTED PROCEDURE BOParaForm()

*-- Linhas 2024 a 2042:
2024:     * sao FK obrigatorias preenchidas pelo mesmo mecanismo de lookup - o dump
2025:     * truncou logo apos "Case Empty(.getCdGrupo.Value)", regra de nunca
2026:     * omitir silenciosamente) + grava dentro de transacao (legado cita
2027:     * SqlExecute/Update/Commit/RollBack nos metodosFormChamados).
2028:     *===========================================================================
2029:     PROCEDURE BtnSalvarClick()
2030:         LOCAL loc_oPagina, loc_lValido, loc_lSucesso, loc_nItensValidos
2031: 
2032:         loc_oPagina  = THIS.pgf_4c_Paginas.Page2
2033:         loc_lValido  = .T.
2034:         loc_lSucesso = .F.
2035: 
2036:         TRY
2037:             IF THIS.this_cModoAtual != "EXCLUIR"
2038:                 DO CASE
2039:                     CASE EMPTY(loc_oPagina.txt_4c_Datas.Value)
2040:                         MsgAviso("C" + CHR(243) + "digo Inv" + CHR(225) + "lido!!!")
2041:                         loc_oPagina.txt_4c_Datas.SetFocus()
2042:                         loc_lValido = .F.

*-- Linhas 2055 a 2220:
2055:                 IF loc_lValido
2056:                     loc_nItensValidos = 0
2057:                     IF USED("cursor_4c_Itens")
2058:                         SELECT cursor_4c_Itens
2059:                         SCAN
2060:                             IF !EMPTY(ALLTRIM(cpros))
2061:                                 loc_nItensValidos = loc_nItensValidos + 1
2062:                             ENDIF
2063:                         ENDSCAN
2064:                     ENDIF
2065: 
2066:                     IF loc_nItensValidos = 0
2067:                         MsgAviso("Informe ao menos um produto na grade de itens!")
2068:                         loc_oPagina.grd_4c_Itens.SetFocus()
2069:                         loc_lValido = .F.
2070:                     ENDIF
2071:                 ENDIF
2072:             ENDIF
2073: 
2074:             IF loc_lValido
2075:                 SQLEXEC(gnConnHandle, "BEGIN TRANSACTION")
2076: 
2077:                 DO CASE
2078:                     CASE THIS.this_cModoAtual = "EXCLUIR"
2079:                         loc_lSucesso = THIS.ExcluirSessao()
2080:                     CASE THIS.this_cModoAtual = "INCLUIR"
2081:                         loc_lSucesso = THIS.GravarSessao(.T.)
2082:                     OTHERWISE  && ALTERAR
2083:                         loc_lSucesso = THIS.GravarSessao(.F.)
2084:                 ENDCASE
2085: 
2086:                 IF loc_lSucesso
2087:                     SQLEXEC(gnConnHandle, "COMMIT TRANSACTION")
2088:                     MsgInfo("Registro salvo com sucesso!", "Confirmar")
2089:                     THIS.AlternarPagina(1)
2090:                 ELSE
2091:                     SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
2092:                 ENDIF
2093:             ENDIF
2094: 
2095:         CATCH TO loException
2096:             SQLEXEC(gnConnHandle, "ROLLBACK TRANSACTION")
2097:             MostrarErro("Erro ao salvar pesagem:" + CHR(13) + ;
2098:                 loException.Message, "FormSigLcPes.BtnSalvarClick")
2099:         ENDTRY
2100:     ENDPROC
2101: 
2102:     *===========================================================================
2103:     * GravarSessao - INSERT/UPDATE em SigCdPsc (cabecalho) seguido da gravacao
2104:     * dos itens. par_lNovo=.T. (INCLUIR): INSERT usando Codigos/cidchaves
2105:     * reservados em CarregarCabecalhoSessao (fGerUniqueKey/fUniqueIds, regra
2106:     * #22 - cidchaves eh a PK Fortyus, codigos eh a chave de negocio). par_l-
2107:     * Novo=.F. (ALTERAR): UPDATE pela chave de negocio (codigos+emps).
2108:     *===========================================================================
2109:     PROTECTED PROCEDURE GravarSessao(par_lNovo)
2110:         LOCAL loc_oPagina, loc_cSQL, loc_nResultado, loc_lSucesso
2111:         loc_oPagina  = THIS.pgf_4c_Paginas.Page2
2112:         loc_lSucesso = .F.
2113: 
2114:         IF par_lNovo
2115:             loc_cSQL = "INSERT INTO SigCdPsc" + ;
2116:                 " (cidchaves, emps, codigos, datas, grupos, contas," + ;
2117:                 "  numbals, procbals)" + ;
2118:                 " VALUES (" + ;
2119:                 EscaparSQL(ALLTRIM(THIS.this_cCidchavesSessao))         + ", " + ;
2120:                 EscaparSQL(THIS.this_cEmpsSessao)                       + ", " + ;
2121:                 FormatarNumeroSQL(THIS.this_nCodigoSessao, 0)           + ", " + ;
2122:                 FormatarDataSQL(loc_oPagina.txt_4c_Datas.Value)         + ", " + ;
2123:                 EscaparSQL(ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value))   + ", " + ;
2124:                 EscaparSQL(ALLTRIM(loc_oPagina.txt_4c_CdConta.Value))   + ", 0, 0)"
2125:         ELSE
2126:             loc_cSQL = "UPDATE SigCdPsc SET" + ;
2127:                 " datas = "  + FormatarDataSQL(loc_oPagina.txt_4c_Datas.Value)       + "," + ;
2128:                 " grupos = " + EscaparSQL(ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value)) + "," + ;
2129:                 " contas = " + EscaparSQL(ALLTRIM(loc_oPagina.txt_4c_CdConta.Value)) + ;
2130:                 " WHERE codigos = " + FormatarNumeroSQL(THIS.this_nCodigoSessao, 0) + ;
2131:                 " AND emps = "      + EscaparSQL(THIS.this_cEmpsSessao)
2132:         ENDIF
2133: 
2134:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
2135: 
2136:         IF loc_nResultado < 0
2137:             MsgErro("Erro ao gravar sess" + CHR(227) + "o de pesagem:" + CHR(13) + ;
2138:                 CapturarErroSQL(), "Erro SQL")
2139:         ELSE
2140:             *-- ALTERAR: apaga e regrava os itens - cursor_4c_Itens nao
2141:             *-- rastreia a PK (cidchaves) linha a linha, so os campos visiveis
2142:             *-- na grade, entao delete+reinsert eh o padrao coerente com o
2143:             *-- cursor (regra #34/#48 - nao ha "diff" possivel sem a PK).
2144:             IF !par_lNovo
2145:                 loc_cSQL = "DELETE FROM SigCdPsi WHERE codigos = " + ;
2146:                     FormatarNumeroSQL(THIS.this_nCodigoSessao, 0) + ;
2147:                     " AND emps = " + EscaparSQL(THIS.this_cEmpsSessao)
2148:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
2149:             ENDIF
2150: 
2151:             IF loc_nResultado >= 0
2152:                 loc_lSucesso = THIS.GravarItens()
2153:             ENDIF
2154:         ENDIF
2155: 
2156:         RETURN loc_lSucesso
2157:     ENDPROC
2158: 
2159:     *===========================================================================
2160:     * GravarItens - Persiste cada linha valida (Cpros preenchido) de
2161:     * cursor_4c_Itens via SigLcPesBO (FormParaBO + NovoRegistro + Salvar -
2162:     * sempre INSERT, pois GravarSessao ja apagou os itens antigos no caso de
2163:     * ALTERAR).
2164:     *===========================================================================
2165:     PROTECTED PROCEDURE GravarItens()
2166:         LOCAL loc_lSucesso
2167:         loc_lSucesso = .T.
2168: 
2169:         IF USED("cursor_4c_Itens")
2170:             SELECT cursor_4c_Itens
2171:             SCAN
2172:                 IF loc_lSucesso AND !EMPTY(ALLTRIM(cpros))
2173:                     THIS.FormParaBO()
2174:                     THIS.this_oBusinessObject.NovoRegistro()
2175:                     IF !THIS.this_oBusinessObject.Salvar()
2176:                         loc_lSucesso = .F.
2177:                     ENDIF
2178:                 ENDIF
2179:             ENDSCAN
2180:         ENDIF
2181: 
2182:         RETURN loc_lSucesso
2183:     ENDPROC
2184: 
2185:     *===========================================================================
2186:     * ExcluirSessao - DELETE dos itens (SigCdPsi) e do cabecalho (SigCdPsc)
2187:     * da sessao em edicao.
2188:     *===========================================================================
2189:     PROTECTED PROCEDURE ExcluirSessao()
2190:         LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
2191:         loc_lSucesso = .F.
2192: 
2193:         loc_cSQL = "DELETE FROM SigCdPsi WHERE codigos = " + ;
2194:             FormatarNumeroSQL(THIS.this_nCodigoSessao, 0) + ;
2195:             " AND emps = " + EscaparSQL(THIS.this_cEmpsSessao)
2196:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
2197: 
2198:         IF loc_nResultado < 0
2199:             MsgErro("Erro ao excluir itens da pesagem:" + CHR(13) + ;
2200:                 CapturarErroSQL(), "Erro SQL")
2201:         ELSE
2202:             loc_cSQL = "DELETE FROM SigCdPsc WHERE codigos = " + ;
2203:                 FormatarNumeroSQL(THIS.this_nCodigoSessao, 0) + ;
2204:                 " AND emps = " + EscaparSQL(THIS.this_cEmpsSessao)
2205:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
2206: 
2207:             IF loc_nResultado < 0
2208:                 MsgErro("Erro ao excluir sess" + CHR(227) + "o de pesagem:" + CHR(13) + ;
2209:                     CapturarErroSQL(), "Erro SQL")
2210:             ELSE
2211:                 loc_lSucesso = .T.
2212:             ENDIF
2213:         ENDIF
2214: 
2215:         RETURN loc_lSucesso
2216:     ENDPROC
2217: 
2218:     *===========================================================================
2219:     * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
2220:     * (Pages de PageFrames e Controls de Containers)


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

