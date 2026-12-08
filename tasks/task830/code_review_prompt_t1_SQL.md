# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (1)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CEMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: NUMES, DOPES, EMPS, NEMPS, NOPS, CODOBS, _QTDE, MARCA, CPROS, ICLIS, SERVICOS, GRUPOOS, CONTAOS, GRUPODS, CONTADS, NOTAS, CODTGOPS, IF, MATS, IMPOPS, LCFASESA, CGRUS, SGRUS, LCCLASS, LCCLASSIS, PRODUTOS, LCNEWFAS, CCLASS, CRAVCERS, EMPDNPS, CMATS, GRCOMPS, QTDS, JOBS, EMPDOPNUMS, LNTIPO2, DOPPS, LNFOTO, VARIAS, CUNIS, CODPDS, CPROEQS, LINHAS, COLECOES, REFFS, LCSETOR, LCPRODUTO, 0, GERBALS, GLOBALIZAS, ACESSO, PROMOS, CHKDESTS, LNOPENV, TMPTOTA, TOTA, CODS, ORDEMS, CHKSUBN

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
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = "CsMatPrima.mats"
  Column2.ControlSource = "CsMatPrima.dcompos"
  Column3.ControlSource = "CsMatPrima.Cgrus"
  ControlSource = "CsMatPrima.mats"
  ControlSource = "CsMatPrima.dcompos"
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  DeleteMark = .F.
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  ControlSource = ""
Select TmpRelat
lcQuery = [Select distinct a.Nops, a.Qtds, a.DataEs, convert(varchar(max),a.obss) as obss, a.codtgops, b.codobs, convert(varchar(max),b.obses) as obses, ] +;
			[isnull((select m.prazoents from sigmvcab m where m.numes = a.nops-(ROUND(a.nops/10000000,0)*10000000)-2000000 and m.dopes = ']+crSigCdPam.opconsljs+[' ]+;
			[and m.emps = (select e.cemps from sigcdemp e where e.nemps = ROUND(a.nops/10000000,0))),b.prazoents) as prazoEnts, ] +;  
		    [From SigOpPic a, SigMvCab b ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigOpPic') < 1)
Select crSigOpPic
	Select CsOperacao
	If ( LnMarcado > 0 And Seek(CrSigOpPic.Dopes,'CsOperacao','Dopes') And CsOperacao.Marca = 0 )
	Select crSigPdMvf
	lcQuery = [Select a.CPros, a.Dpros, a.PesoMs, a.CUnis, a.colecoes, b.descs ]+;
				[From SigCdPro a Left Join SigCdCol b On a.colecoes = b.colecoes ]+;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdPro') < 1)
	=Seek(crSigPdMvf.ContaDs, 'crSigCdCli', 'IClis')
	=Seek(crSigOpPic.Dopes, 'crSigCdOpe', 'Dopes')
		Select CsOperacao
			( LnMarcado = 0 Or ( Seek(CrSigOpPic.Dopes,'CsOperacao','Dopes') And CsOperacao.Marca = 1  ) )
			lcSql = [Select Iclis, Rclis From SigCdCli Where Iclis = ']+lcConta+[']
			=Thisform.Podatamgr.Sqlexecute(lcsql,'LocalCli')
			Select TmpRelat
			If Not Seek(CrSigOpPic.Dopes + Str(CrSigOpPic.Numes,6))
		Select TmpRelat
		If Not Seek(&lcChave.)
			Insert Into TmpRelat (Tipo, Op, Sequencia, CPros, Envelope, Fase, Data, IClis, RClis, Prevs, Unids, ;
lcQuery = [Select a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, a.CodCors, a.CodTgOps, ] + ;
		    [From SigOpPic a, SigMvCab b ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigOpPic') < 1)
Select crSigOpPic
	=Seek(crSigOpPic.Dopes, 'crSigCdOpe', 'Dopes')
	Select CsOperacao
	If ( LnMarcado > 0 And Seek(CrSigOpPic.Dopes,'CsOperacao','Dopes') And CsOperacao.Marca = 0 )
	Select crSigPdMvf
	lcQuery = [Select CPros, PesoMs, CUnis, cproeqs]+;
			  [From SigCdPro Where Cpros = ']+CrSigPdMvf.codPds+[']
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdPro') < 1)
	=Seek(crSigPdMvf.ContaDs, 'crSigCdCli', 'IClis')
		Insert Into TmpRelat (Tipo, Op, Sequencia, CPros, Envelope, Qtde, Peso, Fase, Data, IClis, RClis, ;
			lcSql = [Select a.Mats,b.Dpros,a.qtds,a.unicompos,a.pesos,a.cunips From SigPrCpo a, SigCdPro b ]+;
			ThisForm.Podatamgr.Sqlexecute(lcSql,'CrSigPrCpo')
			Select crSigPrCpo
lcQuery = [Select a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, a.CodTgOps, ] + ;
		    [From SigOpPic a,SigMvCab b ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigOpPic') < 1)
Select crSigOpPic
	=Seek(crSigOpPic.Dopes, 'crSigCdOpe', 'Dopes')
	Select CsOperacao
	If ( LnMarcado > 0 And Seek(CrSigOpPic.Dopes,'CsOperacao','Dopes') And CsOperacao.Marca = 0 )
	Select CrSigOpPic
	Select crSigPdMvf
	lcQuery = [Select CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, ]+;
			  [From SigCdPro Where Cpros = ']+CrSigPdMvf.codPds+[']
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdPro') < 1)
	=Seek(crSigPdMvf.ContaDs, 'crSigCdCli', 'IClis')
	Select TmpRelat
	If Not Seek(Dtos(DtPrev) + lcOp + lcSeq + lcPro + lcCodTam)
		Insert Into TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, Fase, Contas, dfuncs, Linhas, DtEncerra, Dpros, envelope, CodTams) ;
Select TmpRelat
lcQuery = [Select a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.Notas, a.cIdChaves, a.CodCors, a.CodTgOps, ] + ;
		    [From SigOpPic a,SigMvCab b ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigOpPic') < 1)
Select crSigOpPic
	Select CsOperacao
	If ( LnMarcado > 0 And Seek(CrSigOpPic.Dopes,'CsOperacao','Dopes') And CsOperacao.Marca = 0 )
	Select crSigPdMvf
	lcQuery = [Select CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, ]+;
			  [From SigCdPro Where Cpros = ']+CrSigPdMvf.codPds+[']
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdPro') < 1)
	=Seek(lcFase, 'crSigCdGcr', 'Codigos')
	=Seek(crSigOpPic.Dopes, 'crSigCdOpe', 'Dopes')
		=Seek(lcCliente, 'LocalCli', 'IClis')
			lcQuery = [Select a.Mats, a.Qtds, a.QtsCons, b.CUnis, b.CGrus, ] + ;
					    [From SigPrCpo a ] + ;
					    	 [Left Join SigCdPro b On a.Mats  = b.CPros ] + ;
					    	 [Left Join SigCdUni c On b.CUnis = c.CUnis ] + ;
					    	 [Left Join SigCdGrp d On b.CGrus = d.CGrus ] + ;
			If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crDados') < 1)
			Select Mats, Qtds, QtsCons, Nvl(CUnis, '') as CUnis, Nvl(CGrus, '') as CGrus, ;
			  From crDados ;
			Select CrSigPrCpo
				lcQuery = [Select CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, ]+;
						  [From SigCdPro Where Cpros = ']+CrSigPrCpo.Mats+[']
				If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdPro') < 1)
				=Seek(CrSigCdPro.Cgrus,'CrSigCdGrp','Cgrus')
				Select TmpRelat
				If Not Seek(lcFase + '1' + lcClassis + CrSigPrCpo.Mats)
					Insert Into TmpRelat (Fase, cFuncs, dFuncs, Cpros, Dpros, Unids, dFase, Nivel, Classis, CodCors, CodTams ) ;
			lcQuery = [Select Produtos, Ordems, Grupos, Ordem2 ] + ;
					    [From SigCdPrf ] + ;
			If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'LocalProF') < 1)
			Select LocalProF
		Select TmpRelat
		If Not Seek(&lcChave.)
			=Seek(crSigPdMvf.ContaDs, 'crSigCdCli', 'IClis')
			Insert Into TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, Fase, Iclis, RClis, ;
				=Seek(lcNewFas, 'crSigCdGcr', 'Codigos')
Select TmpRelat
lcQuery = [Select a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, a.CodTgOps, ] + ;
		    [From SigOpPic a,SigMvCab b ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigOpPic') < 1)
Select crSigOpPic
	=Seek(crSigOpPic.Dopes, 'crSigCdOpe', 'Dopes')
	Select CsOperacao
	If ( LnMarcado > 0 And Seek(CrSigOpPic.Dopes,'CsOperacao','Dopes') And CsOperacao.Marca = 0 )
	Select crSigPdMvf
	lcQuery = [Select CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, ]+;
			  [From SigCdPro Where Cpros = ']+CrSigPdMvf.codPds+[']
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdPro') < 1)
	=Seek(CrSigCdPro.Cgrus,'CrSigCdGrp','Cgrus')
	=Seek(CrSigCdGrp.Mercs,'CrSigCdGpr','Codigos')
	=Seek(lcFase, 'crSigCdGcr', 'Codigos')
	Select TmpRelat
	If Not Seek(_MatP + lcFase,'TmpRelat','Fase')
		=Seek(crSigPdMvf.ContaDs, 'crSigCdCli', 'IClis')
		Insert Into TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, ;
	lcQuery = [Select a.mats, a.QtScons, a.cIdChaves, b.Cgrus ] + ;
			    [From SigPrCpo a, SigCdPro b ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigPrCpo') < 1)
	Select CrSigPrCpo
		=Seek(CrSigPrCpo.Cgrus,'CrSigCdGrp','Cgrus')
		Select crSigPrCpo
	Select TmpRelat
Select TmpRelat
lcQuery = [Select Dopes, CodTgOps, Sum(Qtds) as Qtds ] + ;
		    [From SigOpPic ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigOpPic') < 1)
Select crSigOpPic
	Select CsOperacao
	If ( LnMarcado > 0 And Seek(CrSigOpPic.Dopes,'CsOperacao','Dopes') And CsOperacao.Marca = 0 ) Or _Qtde = 0
	Select crSigPdMvf
	=Seek(crSigPdMvf.ContaDs, 'crSigCdCli', 'IClis')
	=Seek(CrSigPdMvf.GrupoDs, 'CrSigCdGcr','Codigos')
	=Seek(crSigOpPic.Dopes, 'crSigCdOpe', 'Dopes')
	lcQuery = [Select a.emps, a.Dopps, a.Numps, a.Cmats, a.qtds, a.pesos, a.peso2s, a.CodCors, a.CodTams, ]+;
			  [From SigCdNei a, SigCdNec b, SigCdPro c ]+;
	ThisForm.poDataMgr.SqlExecute(lcQuery,'LocalNensi')
	Select LocalNensi
		=Seek(LocalNensi.Dopps, 'crSigCdOpd', 'Dopps')
		=Seek(LocalNensi.Cgrus,'CrSigCdGrp','Cgrus')
		=Seek(CrSigCdGrp.Mercs,'CrSigCdGpr','Codigos')
			Select TmpRelat
			If Not Seek(Str(1,2) + lcFase + lcFunc + CrSigCdGrp.Mercs + LocalNensi.Cunis + LocalNensi.cUniPs)
				Insert Into TmpRelat (Tipo,Fase,Dfase,Cfuncs,dFuncs,Mercs,dMercs,cUnis,cUniPs ) Values ;
			Select TmpRelat
			If Not Seek(Str(1,2) + lcFase + lcFunc + LocalNensi.cMats)
				Insert Into TmpRelat (Tipo,Fase,Dfase,Cfuncs,dFuncs,cUnis,cUniPs,Cpros,Dpros ) Values ;
Select TmpRelat
lcQuery = [Select a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.DtGeras, a.cIdChaves, a.CodTgOps, ] + ;
		    [From SigOpPic a, SigMvCab b ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigOpPic') < 1)
Select crSigOpPic
	Select CsOperacao
	If ( LnMarcado > 0 And Seek(CrSigOpPic.Dopes,'CsOperacao','Dopes') And CsOperacao.Marca = 0 )
	Select crSigPdMvf
	=Seek(lcFase, 'crSigCdGcr', 'Codigos')
	lcQuery = [Select CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, ]+;
			  [From SigCdPro Where Cpros = ']+CrSigPdMvf.codPds+[']
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdPro') < 1)
	=Seek(crSigOpPic.Dopes, 'crSigCdOpe', 'Dopes')
			=Seek(lcCliente, 'LocalCli', 'IClis')
		lcSql = [Select a.Nops From SigCdNei a, SigCdOpd b Where a.NOps = ]+Str(CrSigPdMvf.NOps)+[ ]+;
		ThisForm.Podatamgr.Sqlexecute(lcsql,'TmpNensi')
		Select CrSigOpPic
		=Seek(CrSigPdMvf.Dopps, 'crSigCdOpd', 'Dopps')
	Select TmpRelat
	If Not Seek(&lcChave.)
		=Seek(crSigPdMvf.ContaDs, 'crSigCdCli', 'IClis')
		Insert Into TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, Fase, Iclis, RClis, Envelope, Dopes, ;
			lcSql = [Select FigJpgs From SigCdPro Where Cpros = ']+CrSigPdMvf.codPds+[']
			=ThisForm.Podatamgr.Sqlexecute(lcSql,'TmpPro')
			lcQuery = [Select b.CMats, b.Pesos, b.Peso2s, b.Qtds, b.CUnis ] + ;
						[From SigPdMvf a, SigCdNei b, SigCdPro c ] + ;
			If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'LocalAgregados') < 1)
			Select TmpRelat
			Select LocalAgregados
				Select TmpRelat
				Gather From Memvar Memo
	Select CrSigOpPic
lcQuery = [Select a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.cIdChaves, a.CodCors, a.CodTgOps, ] + ;
		    [From SigOpPic a, SigMvCab b ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigOpPic') < 1)
Select crSigOpPic
		Select CsOperacao
		If ( LnMarcado > 0 And Seek(CrSigOpPic.Dopes,'CsOperacao','Dopes') And CsOperacao.Marca = 0 )
		lcQuery = [Select CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, ]+;
				  [From SigCdPro Where Cpros = ']+CrSigPdMvf.codPds+[']
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdPro') < 1)
			(Empty(lcPromo) Or Seek(CrSigPdMvf.CodPds,'CsPromocao','Cpros')) And ;
			Select csMatPrima
				lcQuery = [Select a.Mats, b.CGrus ] + ;
						  [From SigPrCpo a ] + ;
						  [Left Join SigCdPro b On a.Mats  = b.CPros ] + ;
				If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crDados') < 1)
				Select CrDados
				Select csMatPrima
						If Seek(CsMatPrima.Cgrus,'CrDados','Cgrus')
							If Seek('   '+CsMatPrima.Mats,'CrDados','Mats')
		If Empty(lcDope) And (Seek(CrSigOpPic.Dopes,'CsOperacao','Dopes') And CsOperacao.Marca = 1 ) ;
		lcQuery = [Select CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, ]+;
				  [From SigCdPro Where Cpros = ']+CrSigPdMvf.codPds+[']
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdPro') < 1)
		=Seek(crSigPdMvf.ContaDs, 'crSigCdCli', 'IClis')
		=Seek(crSigOpPic.Dopes, 'crSigCdOpe', 'Dopes')
		=Seek(CrSigPdMvf.GrupoDs,'crSigCdGcr', 'Codigos')
		Select TmpRelat
		If Not Seek(CrSigOpPic.Dopes + Str(CrSigOpPic.Numes,6) + lcOp + lcSeq + crSigPdMvf.CodPds)
			Insert Into TmpRelat (Tipo, Op, Sequencia, CPros, Envelope, Fase, Data, IClis, RClis, Abrevs, ;
				lcSql = [Select FigJpgs From SigCdPro Where Cpros = ']+CrSigPdMvf.codPds+[']
				=ThisForm.Podatamgr.Sqlexecute(lcSql,'TmpPro')
Select TmpRelat
lcQuery = [Select a.Cpros, a.Dopes, a.CodTgOps, Sum(a.Qtds) as Qtds From SigOpPic a  ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigOpPic') < 1)
Select crSigOpPic
	Select CsOperacao
	If ( LnMarcado > 0 And Seek(CrSigOpPic.Dopes,'CsOperacao','Dopes') And CsOperacao.Marca = 0 )
	Select crSigPdMvf
	=Seek(lcFase, 'crSigCdGcr', 'Codigos')
	lcQuery = [Select a.Mats, a.Qtds, a.QtsCons, b.CUnis, b.CGrus, ] + ;
			    [From SigPrCpo a ] + ;
			    	 [Left Join SigCdPro b On a.Mats  = b.CPros ] + ;
			    	 [Left Join SigCdUni c On b.CUnis = c.CUnis ] + ;
			    	 [Left Join SigCdGrp d On b.CGrus = d.CGrus ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crDados') < 1)
	Select Mats, Qtds, QtsCons, Nvl(CUnis, '') as CUnis, Nvl(CGrus, '') as CGrus, ;
	  From crDados ;
	Select CrSigPrCpo
		=Seek(CrSigPrCpo.Cgrus,'CrSigCdGrp','Cgrus')
		=Seek(lcConta, 'crSigCdCli', 'IClis')
		Select TmpRelat
			If Not Seek(lcFase + '1' + lcConta + CrSigPrCpo.Mats)
				Insert Into TmpRelat (Fase, cFuncs, dFuncs, Cpros, Dpros, Unids, dFase, Nivel ) ;
			If Not Seek(lcFase + lcConta + '1' + lcOp + lcSeq + lcPro + CrSigPrCpo.Mats )
				Insert Into TmpRelat (Fase, cFuncs, dFuncs, Cpros, Dpros, Unids, dFase, Nivel, Op, Sequencia, Mats ) ;
lcQuery = [Select a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, ] + ;
	[From SigOpPic a ] + ;
	[join SigMvCab b on a.EmpDopNums = b.EmpDopNums ] + ;
	[join SigCdEmp d on d.nemps = ROUND(a.Numps/10000000,0) ] + ;
	[join Sigmvcab c on c.empdopnums = d.cemps + ']+crSigCdPam.opconsljs+[' + str(rtrim(ltrim(a.Numps-(ROUND(a.Numps/10000000,0)*10000000)-2000000)),6) ] + ;
	[join SigCdEmp e on b.Emps = e.cemps ] + ;
If (Thisform.poDataMgr.SqlExecute(lcQuery, 'crSigOpPic') < 1)
Select crSigOpPic
	=Seek(crSigOpPic.Dopes, 'crSigCdOpe', 'Dopes')
	Select CsOperacao
	If ( lnMarcado > 0 And Seek(crSigOpPic.Dopes,'CsOperacao','Dopes') And CsOperacao.Marca = 0 )
	Select crSigOpPic
	Select crSigPdMvf
	lcQuery = [Select CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, ]+;
		[From SigCdPro Where Cpros = ']+crSigPdMvf.codPds+[']
	If (Thisform.poDataMgr.SqlExecute(lcQuery, 'crSigCdPro') < 1)
	=Seek(crSigPdMvf.ContaDs, 'crSigCdCli', 'IClis')
	Select TmpRelat
	If Not Seek(Dtos(DtPrev) + lcOp + lcSeq)
		Insert Into TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, Fase, Contas, dfuncs, Linhas, DtEncerra, Dpros, envelope) ;
		Select crSigCdOpe
		Select crSigCdOpd
		lcQuery = [Select Codigos, Descrs, OsAlfuns ] + ;
				    [From SigCdGcr ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdGcr') < 1)
		Select crSigCdGcr
		lcQuery = [Select Cgrus, SemiAcabs, Mercs From SigCdGrp ]
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdGrp') < 1)
		Select crSigCdGrp
		lcQuery = [Select Codigos, Descs, MatPrincs From SigCdGpr ]
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdGpr') < 1)
		Select crSigCdGpr
		lcQuery = [Select IClis, RClis, GruProds, Inativas ] + ;
				    [From SigCdCli ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdCli') < 1)
		Select crSigCdCli
		lcQuery = [Select a.Cods, a.Descs, b.CGrus ] + ;
					[From SigCdCls a ] + ;
					[Left Join SigCdCla b On a.Cods = b.Cods]
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, [crSigCdCls]) < 1)
		Select crSigCdCls
		Update crSigCdCls Set CGrus = [] Where IsNull(CGrus )
		Select 0 as Marca, Abrevs, Dopes From CrSigCdOpe ;
		Select CsOperacao
			.Pedido.GrdTipo.Column1.ControlSource = 'CsOperacao.Marca'
			.Pedido.GrdTipo.Column2.ControlSource = 'CsOperacao.Abrevs'
			.Pedido.GrdTipo.Column3.ControlSource = 'CsOperacao.Dopes'
			.Conta.GrdTipo.Column1.ControlSource = 'CsOperacao.Marca'
			.Conta.GrdTipo.Column2.ControlSource = 'CsOperacao.Abrevs'
			.Conta.GrdTipo.Column3.ControlSource = 'CsOperacao.Dopes'
			.Produto.GrdTipo.Column1.ControlSource = 'CsOperacao.Marca'
			.Produto.GrdTipo.Column2.ControlSource = 'CsOperacao.Abrevs'
			.Produto.GrdTipo.Column3.ControlSource = 'CsOperacao.Dopes'
			.Envelope.GrdTipo.Column1.ControlSource = 'CsOperacao.Marca'
			.Envelope.GrdTipo.Column2.ControlSource = 'CsOperacao.Abrevs'
			.Envelope.GrdTipo.Column3.ControlSource = 'CsOperacao.Dopes'
			.fSintetico.GrdTipo.Column1.ControlSource = 'CsOperacao.Marca'
			.fSintetico.GrdTipo.Column2.ControlSource = 'CsOperacao.Abrevs'
			.fSintetico.GrdTipo.Column3.ControlSource = 'CsOperacao.Dopes'
			.Geral.GrdTipo.Column1.ControlSource = 'CsOperacao.Marca'
			.Geral.GrdTipo.Column2.ControlSource = 'CsOperacao.Abrevs'
			.Geral.GrdTipo.Column3.ControlSource = 'CsOperacao.Dopes'
			.FaseSa.GrdTipo.Column1.ControlSource = 'CsOperacao.Marca'
			.FaseSa.GrdTipo.Column2.ControlSource = 'CsOperacao.Abrevs'
			.FaseSa.GrdTipo.Column3.ControlSource = 'CsOperacao.Dopes'
			.Previsao.GrdTipo.Column1.ControlSource = 'CsOperacao.Marca'
			.Previsao.GrdTipo.Column2.ControlSource = 'CsOperacao.Abrevs'
			.Previsao.GrdTipo.Column3.ControlSource = 'CsOperacao.Dopes'
			.Resumo.GrdTipo.Column1.ControlSource = 'CsOperacao.Marca'
			.Resumo.GrdTipo.Column2.ControlSource = 'CsOperacao.Abrevs'
			.Resumo.GrdTipo.Column3.ControlSource = 'CsOperacao.Dopes'
			.GrdGrupo.GrdTipo.Column1.ControlSource = 'CsOperacao.Marca'
			.GrdGrupo.GrdTipo.Column2.ControlSource = 'CsOperacao.Abrevs'
			.GrdGrupo.GrdTipo.Column3.ControlSource = 'CsOperacao.Dopes'
		lcSql = [Select 0 as Acesso, * From SigInTgo ]
		If (ThisForm.poDataMgr.SqlExecute(lcSql, 'TmpTpGop') < 1)
		Select TmpTpGop
		Select * From TmpTpGop Where Acesso = 1 Into Cursor CrTmpTpGop ReadWrite
		Select CrTmpTpGop
Select CsMatPrima
Select crBranco
Append Memo Branco From (lcBrancos) Overwrite
	lcQuery = [Select Numps, Dopps, cIdChaves ] + ;
				[From SigCdNec ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'OpPendente1') < 1)
	lcQuery = [Select Numps, Dopps, cIdChaves ] + ;
			    [From SigCdNec ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'OpPendente2') < 1)
Select Numps, Dopps ;
  From OpPendente1 ;
Select Numps, Dopps ;
  From OpPendente2 ;
	lcsql = [Select Cpros From SigPrPmi Where Promos = ']+ThisForm.Produto.Get_Promo.Value+[']
	ThisForm.Podatamgr.Sqlexecute(lcSql,'CsPromocao')
	Select CsPromocao
	Select Nops From CsOpPend Where Marca = 1 Into Cursor NopPend ReadWrite
	lcSql = [Select Nops, max(Datas) as Datas From SigPdMvf group by nops ]
	ThisForm.Podatamgr.SqlExecute(lcSql,'LocalMfas')
	Select LocalMfas
Select OpPendente
	oProg.Update(.t.)
		=Seek(opPendente.Numps,'LocalMfas','Nops')
	lcQuery = [Select Nops, cIdChaves, Emps, Dopps, Numps, GrupoOs, Pesos, Qtds, ] + ;
			  [From SigPdMvf Where Nops = ]+Str(OpPendente.Numps)+[ ]+;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigPdMvf') < 1)
	=Seek(crSigPdMvf.Dopps, 'crSigCdOpd', 'Dopps')
	Select crSigCdOpd
				If Not llSelOp Or Seek(lnNumOp,'NopPend','Nops')
			If Not llSelOp Or Seek(lnNumOp,'NopPend','Nops')
Select CsOperacao
Select NopPend
Select TmpRelat
		Select TmpRelat
		Select TmpRelat
		=Seek(Left(lcPedido, 20), 'crSigCdOpe', 'Dopes')
				=Seek(crSigMvCab.ContaOs, 'LocalCli', 'IClis')
				=Seek(crSigMvCab.ContaDs, 'LocalCli', 'IClis')
		Select TmpRelat
		lcQuery = [Select DPros From SigCdPro Where Cpros = ']+lcProduto+[']
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdPro') < 1)
		Select TmpRelat
		Select MatPrincs,Sum(Peso) as gPesos, Sum(Qtde) as GQtdes ;
		From TmpRelat Group by 1 Into Cursor TmpTotais
		Select TmpTotais
		Select TmpRelat
			=Seek(TmpRelat.MatPrincs,'TmpTotais')
			Select Fase, dFase, Cpros, Unids, Dpros, 2 as Nivel , sum(Qtde) as Qtde, Sum(Peso) as Peso, Sum(QtConsumo) as QtConsumo;
				From TmpRelat Group by 1,2,3,4,5,6 ;
			Select Replicate(Chr(254),10) as Fase, Space(30) as dFase, Cpros, Unids, Dpros, 3 as Nivel, sum(Qtde) as Qtde, Sum(Peso) as Peso, Sum(QtConsumo) as QtConsumo;
				From TmpRelat Group by 1,2,3,4,5,6 ;
			Select Totais
				Insert Into TmpRelat (Fase, Cpros, Dpros, Unids, Nivel, Peso, Qtde, QtConsumo, dFase ) ;
			Select TmpRelat
				Select Substr(Classis,2,10) as Cpros, Sum(Qtde) as Qtde, Sum(Peso) as Peso ;
					From TmpRelat Into Cursor Temporario Group by 1
				Select Temporario
					Insert Into TmpRelat (Tipo, Tipo2, CPros, Peso, Qtde );
			Select TmpRelat
			Select Fase, dFase, cFuncs, Dfuncs, Cpros, Unids, Dpros, 2 as Nivel, sum(Qtde) as Qtde, Sum(Peso) as Peso, Sum(QtConsumo) as QtConsumo ;
				From TmpRelat Group by 1,2,3,4,5,6,7,8 ;
			Select Replicate(Chr(254),10) as Fase, Space(30) as dFase, Space(10) as cfuncs, Space(30) as dFuncs, Cpros, Unids, Dpros, 3 as Nivel, sum(Qtde) as Qtde, Sum(Peso) as Peso, Sum(QtConsumo) as QtConsumo;
				From TmpRelat Group by 1,2,3,4,5,6,7,8 ;
			Select Totais
				Insert Into TmpRelat (Fase, Cpros, Dpros, Unids, Nivel, Peso, Qtde, QtConsumo, dFase, cFuncs, dfuncs ) ;
			Select TmpRelat
			Select Fase, dFase, Cpros, Unids, Dpros, 2 as Nivel, sum(Qtde) as Qtde, Sum(Peso) as Peso, Sum(QtConsumo) as QtConsumo ;
				From TmpRelat Group by 1,2,3,4,5,6 ;
			Select Replicate(Chr(254),10) as Fase, Space(30) as dFase, Cpros, Unids, Dpros, 3 as Nivel, sum(Qtde) as Qtde, Sum(Peso) as Peso, Sum(QtConsumo) as QtConsumo;
				From TmpRelat Group by 1,2,3,4,5,6 ;
			Select Totais
				Insert Into TmpRelat (Fase, Cpros, Dpros, Unids, Nivel, Peso, Qtde, QtConsumo, dFase ) ;
		Select 2 as Tipo, Padr('TOTAL GERAL',30) as dfuncs, Mercs, dMercs, cUnis, cUnips,;
				Sum(Qtd2s) as Qtd2s, sum(Peso) as Peso From TmpRelat Into Cursor Totais;
		Select Totais
			Select TmpRelat
		Select TmpRelat
Insert Into dbCabecalho (Titulo, SubTitulo, Subtitulo2, NomeEmpresa, Tipo, Tipo2, Encerra,;
		Delete From TmpRelat Where Not Numes = ThisForm.FaseSA.getPedido.Value
		Delete From TmpRelat Where Not CFuncs = Padr(ThisForm.FaseSA.getCFuncs.Value, 10)
		Delete From TmpRelat Where Not IClis = Padr(ThisForm.FaseSA.get_Conta.Value, 10)
			Delete From TmpRelat Where Not Alltrim(lcRef) $ Reffs
			Delete From TmpRelat Where Not Reffs = lcRef
		Select CFuncs, DFuncs, Sum(Qtde) as Qtde ;
		  From TmpRelat ;
		Select crResumoF
Select TmpRelat
Delete File &lcApagar.
Select CsMatPrima
If Not Seek(cChave)
	Select CsMatPrima
	If Not Seek(cChave)
	Select CsMatPrima
	If Not Seek(cChave)
Select CsOperacao
Select CsOperacao
Select CsOperacao
Select CsOperacao
	lcQuery = [Select Codigos, Descrs From SigCdObs ]
	If (loCnx.SqlExecute(lcQuery, 'crLocalObs') < 1)
	Select crLocalObs
	If Not Seek(This.Value, 'crLocalObs', 'Codigos')
Select CsOperacao
Select CsOperacao
Select CsOpPend
Select CsOpPend
Select CsOperacao
Select CsOperacao
	Select crSigCdGcr
	If Not Seek(This.Value)
	Select crSigCdCli
	If Not Seek(This.Value)
		Select crSigCdCli
		If Not Seek(This.Value)
Select CsOperacao
Select CsOperacao
Select CsOperacao
Select CsOperacao
	Select * ;
	  From crSigCdCls ;
	Select LocalClas
	Select LocalClas
Select CsOpPend
Select CsOpPend
Select CsOperacao
Select CsOperacao
	Select crSigCdGcr
	If Not Seek(This.Value)
		Select crSigCdGcr
		If Not Seek(This.Value)
		Select crSigCdCli
		If Not Seek(This.Value)
		Select crSigCdCli
		If Not Seek(This.Value)
Select CsOperacao
Select CsOperacao
	Select crSigCdGcr
	If Not Seek(This.Value)
	Select crSigCdGcr
	If Not Seek(This.Value)
Select CsOperacao
Select CsOperacao
	Select crSigCdCli
	If Not Seek(This.Value)
		Select crSigCdCli
		If Not Seek(This.Value)
	Update CsOperacao Set Marca = 0
			Select CsMatPrima
			lcQuery = [Select Numps, Dopps, cIdChaves ] + ;
						[From SigCdNec ] + ;
			If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'OpPendente1') < 1)
			lcQuery = [Select Numps, Dopps, cIdChaves ] + ;
					    [From SigCdNec ] + ;
			If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'OpPendente2') < 1)
			Select 0 as Marca, Int(Numps/10000) as Nops ;
			  From OpPendente1 Group by 2 ;
			Select 0 as Marca, Int(Numps/10000) as Nops ;
			  From OpPendente2 Group by 2 ;
				.Envelope.GrdNop.Column1.ControlSource = 'CsOpPend.Marca'
				.Envelope.GrdNop.Column2.ControlSource = 'CsOpPend.Nops'
			lcQuery = [Select Numps, Dopps, cIdChaves ] + ;
						[From SigCdNec ] + ;
			If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'OpPendente1') < 1)
			lcQuery = [Select Numps, Dopps, cIdChaves ] + ;
					    [From SigCdNec ] + ;
			If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'OpPendente2') < 1)
			Select 0 as Marca, Int(Numps/10000) as Nops ;
			  From OpPendente1 Group by 2 ;
			Select 0 as Marca, Int(Numps/10000) as Nops ;
			  From OpPendente2 Group by 2 ;
				.fSintetico.GrdNop.Column1.ControlSource = 'CsOpPend.Marca'
				.fSintetico.GrdNop.Column2.ControlSource = 'CsOpPend.Nops'
	Select crSigCdGcr
	If Not Seek(This.Value)
Select CsOperacao
Select CsOperacao

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\relatorios\FormSIGREPPD.prg) - TRECHOS RELEVANTES PARA PASS SQL (3489 linhas total):

*-- Linhas 1876 a 1896:
1876:     *   compensacao -85 do PageFrame em ConfigurarFiltros), portanto NAO levam
1877:     *   subtracao nenhuma aqui.
1878:     *
1879:     *   RecordSource/ControlSource/Column.Width NAO sao definidos aqui: os
1880:     *   cursores so existem depois de CarregarLista(), e atribuir
1881:     *   Column.ControlSource com o alias ainda inexistente derruba o Init.
1882:     *--------------------------------------------------------------------------
1883:     PROTECTED PROCEDURE ConfigurarPaginaLista()
1884:         LOCAL loc_oPg
1885:         loc_oPg = THIS.pgf_4c_Paginas.Page1
1886: 
1887:         *-- Grades "Movimentacao" (GrdTipo do legado) - 10 containers.
1888:         *   Parametros: container, label(Top/Left/Width/Height),
1889:         *               grade(Top/Left/Width/Height),
1890:         *               SelTudo(Top/Left), apaga(Top/Left),
1891:         *               FontSize dos botoes, PicturePosition declarado no dump
1892:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Produto,     33, 374, 108, 17,  48, 374, 265, 158,  88, 645, 127, 645, 8, .F.)
1893:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Geral,        7, 242, 108, 17,  22, 242, 268, 158,  62, 519, 101, 519, 8, .F.)
1894:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Envelope,    29, 262,  86, 15,  45, 262, 268, 146,  76, 539, 115, 539, 7, .T.)
1895:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_Pedido,       7, 318, 108, 17,  23, 318, 268, 158,  62, 591, 101, 591, 8, .F.)
1896:         THIS.CriarGradeMovimentacao(loc_oPg.cnt_4c_GrdGrupo,     9, 464, 108, 17,  25, 464, 268, 158,  73, 737, 112, 737, 8, .F.)

*-- Linhas 1914 a 1932:
1914:     *
1915:     *   Dump legado (identico nos 10 containers):
1916:     *     ColumnCount=3, HeaderHeight=0, RowHeight=18, GridLines=3,
1917:     *     ScrollBars=2, AllowRowSizing=.F., DeleteMark=.F., RecordMark=.F.,
1918:     *     TabStop=.F., GridLineColor=238,238,238, FontName="Tahoma"
1919:     *     Column1 = Marca (Check1, Sparse=.F., Width=15, Alignment=0)
1920:     *     Column2 = Dopes  (Width=180, ReadOnly=.T., Movable/Resizable=.F.)
1921:     *     Column3 = Abrevs (Width=40,  ReadOnly=.T., Movable/Resizable=.F.)
1922:     *
1923:     *   O legado nomeia a 2a coluna "Column3" e a 3a "Column2" (o PILAR 3 e a
1924:     *   regra de Column.Name proibem renomear Column no migrado), por isso a
1925:     *   ligacao segue a POSICAO FISICA: e a coluna de 180px que recebe Dopes e
1926:     *   a de 40px que recebe Abrevs - exatamente o que o Init legado faz ao
1927:     *   alcancar essas colunas pelos nomes trocados.
1928:     *--------------------------------------------------------------------------
1929:     PROTECTED PROCEDURE CriarGradeMovimentacao(par_oCnt, ;
1930:             par_nLblTop, par_nLblLeft, par_nLblWidth, par_nLblHeight, ;
1931:             par_nGrdTop, par_nGrdLeft, par_nGrdWidth, par_nGrdHeight, ;
1932:             par_nSelTop, par_nSelLeft, par_nApgTop, par_nApgLeft, ;

*-- Linhas 1969 a 1987:
1969:             .FontName       = "Tahoma"
1970:             .FontSize       = 8
1971:             .AllowRowSizing = .F.
1972:             .DeleteMark     = .F.
1973:             .RecordMark     = .F.
1974:             .GridLines      = 3
1975:             .HeaderHeight   = 0
1976:             .RowHeight      = 18
1977:             .ScrollBars     = 2
1978:             .TabStop        = .F.
1979:             .Panel          = 1
1980:             .GridLineColor  = RGB(238, 238, 238)
1981:             *-- Grid.ReadOnly propaga para as colunas: definir ANTES delas
1982:             .ReadOnly       = .F.
1983:             .Visible        = .T.
1984:         ENDWITH
1985: 
1986:         *-- Column1 = Marca: CheckBox exige AddObject + CurrentControl +
1987:         *   Sparse = .F. (sem CurrentControl a coluna segue desenhando o Text1;

*-- Linhas 2066 a 2084:
2066:     *
2067:     *   Dump legado (identico em Envelope e FSintetico):
2068:     *     ColumnCount=2, HeaderHeight=0, RowHeight=18, GridLines=3,
2069:     *     ScrollBars=2, AllowRowSizing=.F., DeleteMark/RecordMark=.F.,
2070:     *     TabStop=.F., GridLineColor=238,238,238
2071:     *     Column1 = Marca (Check1, Sparse=.F., Width=15)
2072:     *     Column2 = Nops  (Width=72, ReadOnly=.T.)
2073:     *--------------------------------------------------------------------------
2074:     PROTECTED PROCEDURE CriarGradeOpPendente(par_oCnt, ;
2075:             par_nLblTop, par_nLblLeft, par_nLblWidth, par_nLblHeight, ;
2076:             par_nGrdTop, par_nGrdLeft, par_nGrdWidth, par_nGrdHeight, ;
2077:             par_nSelTop, par_nSelLeft, par_nApgTop, par_nApgLeft, ;
2078:             par_nFontBtn)
2079: 
2080:         LOCAL loc_oGrd
2081: 
2082:         *-- Label "OP" (Label2 do dump)
2083:         par_oCnt.AddObject("lbl_4c_OpPendente", "Label")
2084:         WITH par_oCnt.lbl_4c_OpPendente

*-- Linhas 2110 a 2128:
2110:             .FontName       = "Tahoma"
2111:             .FontSize       = 8
2112:             .AllowRowSizing = .F.
2113:             .DeleteMark     = .F.
2114:             .RecordMark     = .F.
2115:             .GridLines      = 3
2116:             .HeaderHeight   = 0
2117:             .RowHeight      = 18
2118:             .ScrollBars     = 2
2119:             .TabStop        = .F.
2120:             .Panel          = 1
2121:             .GridLineColor  = RGB(238, 238, 238)
2122:             .ReadOnly       = .F.
2123:             .Visible        = .T.
2124:         ENDWITH
2125: 
2126:         loc_oGrd.Column1.AddObject("chk_4c_Marca", "CheckBox")
2127:         WITH loc_oGrd.Column1.chk_4c_Marca
2128:             .Caption   = ""

*-- Linhas 2227 a 2245:
2227:     *   (grd_composicao do legado, container Produto).
2228:     *
2229:     *   Dump legado: ColumnCount=3, Width=392, Height=92, ScrollBars=2,
2230:     *   DeleteMark/RecordMark=.F., AllowHeaderSizing=.T., ForeColor=90,90,90,
2231:     *   GridLineColor=238,238,238 e HEADER VISIVEL (nao tem HeaderHeight=0).
2232:     *
2233:     *   As tres colunas vem com ColumnOrder trocada no SCX (col_mats=2,
2234:     *   col_dcompos=3, Col_Grupo=1), de modo que a ordem EXIBIDA e
2235:     *   Grupo / Item / Descricao. Como nao se renomeia Column no migrado, a
2236:     *   ordem e reproduzida atribuindo a propria ColumnOrder do dump.
2237:     *--------------------------------------------------------------------------
2238:     PROTECTED PROCEDURE CriarGradeComposicao(par_oCnt)
2239:         LOCAL loc_oGrd
2240: 
2241:         *-- Label "Componentes do Produto" (lbl_composicao do dump)
2242:         par_oCnt.AddObject("lbl_4c_Composicao", "Label")
2243:         WITH par_oCnt.lbl_4c_Composicao
2244:             .Caption    = "Componentes do Produto"
2245:             .Top        = 209

*-- Linhas 2269 a 2287:
2269:             .FontName          = "Tahoma"
2270:             .FontSize          = 8
2271:             .AllowHeaderSizing = .T.
2272:             .DeleteMark        = .F.
2273:             .RecordMark        = .F.
2274:             .ScrollBars        = 2
2275:             .TabStop           = .F.
2276:             .Panel             = 1
2277:             .ForeColor         = RGB(90, 90, 90)
2278:             .GridLineColor     = RGB(238, 238, 238)
2279:             *-- grade de digitacao: Grid.ReadOnly ANTES das colunas
2280:             .ReadOnly          = .F.
2281:             .Visible           = .T.
2282:         ENDWITH
2283: 
2284:         *-- Column1 = mats ("Item", col_mats do dump)
2285:         WITH loc_oGrd.Column1
2286:             .FontName  = "Tahoma"
2287:             .Movable   = .F.

*-- Linhas 2476 a 2508:
2476: 
2477:     *--------------------------------------------------------------------------
2478:     * VincularGradeMovimentacao - liga uma grade "Movimentacao" ao cursor.
2479:     *   Ordem OBRIGATORIA: RecordSource -> ControlSource -> Width -> Header,
2480:     *   porque atribuir RecordSource recalcula as larguras para o default 90 e
2481:     *   zera os captions dos headers. RecordSource tambem recria os objetos
2482:     *   Column, por isso Sparse/CurrentControl/ReadOnly sao reaplicados.
2483:     *   Column2 (180px) = Dopes e Column3 (40px) = Abrevs - as posicoes fisicas
2484:     *   que o Init legado alcanca pelos nomes trocados.
2485:     *--------------------------------------------------------------------------
2486:     PROTECTED PROCEDURE VincularGradeMovimentacao(par_oGrade, par_cCursor)
2487:         WITH par_oGrade
2488:             .RecordSource = ""
2489:             .RecordSource = par_cCursor
2490: 
2491:             .Column1.ControlSource = par_cCursor + ".Marca"
2492:             .Column2.ControlSource = par_cCursor + ".Dopes"
2493:             .Column3.ControlSource = par_cCursor + ".Abrevs"
2494: 
2495:             *-- Larguras DEPOIS do bind (RecordSource reseta para 90)
2496:             .Column1.Width = 15
2497:             .Column2.Width = 180
2498:             .Column3.Width = 40
2499: 
2500:             *-- Headers do dump (HeaderHeight = 0 os mantem ocultos, mas o
2501:             *   legado declara estes captions)
2502:             .Column1.Header1.Caption   = ""
2503:             .Column1.Header1.ForeColor = RGB(90, 90, 90)
2504:             .Column2.Header1.Caption   = "Descrs"
2505:             .Column2.Header1.ForeColor = RGB(90, 90, 90)
2506:             .Column3.Header1.ForeColor = RGB(90, 90, 90)
2507: 
2508:             *-- Grid.ReadOnly propaga: as colunas vem DEPOIS dele

*-- Linhas 2517 a 2586:
2517:         ENDWITH
2518: 
2519:         *-- Popular cursor nao repinta a grade: fechar com Go Top + Refresh
2520:         SELECT (par_cCursor)
2521:         GO TOP
2522:         par_oGrade.Refresh()
2523:     ENDPROC
2524: 
2525:     *--------------------------------------------------------------------------
2526:     * VincularGradeOpPendente - liga uma grade "OP" (GrdNop) ao cursor CsOpPend.
2527:     *   Column2 = Nops (Width = 72 no dump).
2528:     *--------------------------------------------------------------------------
2529:     PROTECTED PROCEDURE VincularGradeOpPendente(par_oGrade, par_cCursor)
2530:         WITH par_oGrade
2531:             .RecordSource = ""
2532:             .RecordSource = par_cCursor
2533: 
2534:             .Column1.ControlSource = par_cCursor + ".Marca"
2535:             .Column2.ControlSource = par_cCursor + ".Nops"
2536: 
2537:             .Column1.Width = 15
2538:             .Column2.Width = 72
2539: 
2540:             .Column1.Header1.Caption   = ""
2541:             .Column1.Header1.ForeColor = RGB(90, 90, 90)
2542:             .Column2.Header1.Caption   = "Descrs"
2543:             .Column2.Header1.ForeColor = RGB(90, 90, 90)
2544: 
2545:             .ReadOnly = .F.
2546:             IF PEMSTATUS(.Column1, "chk_4c_Marca", 5)
2547:                 .Column1.Sparse         = .F.
2548:                 .Column1.CurrentControl = "chk_4c_Marca"
2549:             ENDIF
2550:             .Column1.ReadOnly = .F.
2551:             .Column2.ReadOnly = .T.
2552:         ENDWITH
2553: 
2554:         SELECT (par_cCursor)
2555:         GO TOP
2556:         par_oGrade.Refresh()
2557:     ENDPROC
2558: 
2559:     *--------------------------------------------------------------------------
2560:     * VincularGradeComposicao - liga a grade "Componentes do Produto" ao
2561:     *   cursor local de digitacao. Larguras, headers e ColumnOrder do dump
2562:     *   reaplicados DEPOIS do RecordSource.
2563:     *--------------------------------------------------------------------------
2564:     PROTECTED PROCEDURE VincularGradeComposicao(par_oGrade, par_cCursor)
2565:         WITH par_oGrade
2566:             .RecordSource = ""
2567:             .RecordSource = par_cCursor
2568: 
2569:             .Column1.ControlSource = par_cCursor + ".mats"
2570:             .Column2.ControlSource = par_cCursor + ".dcompos"
2571:             .Column3.ControlSource = par_cCursor + ".Cgrus"
2572: 
2573:             .Column1.Width = 80
2574:             .Column2.Width = 256
2575:             .Column3.Width = 33
2576: 
2577:             .Column1.Header1.Caption   = "Item"
2578:             .Column1.Header1.Alignment = 2
2579:             .Column1.Header1.ForeColor = RGB(90, 90, 90)
2580:             .Column2.Header1.Caption   = "Descri" + CHR(231) + CHR(227) + "o"
2581:             .Column2.Header1.Alignment = 2
2582:             .Column2.Header1.ForeColor = RGB(90, 90, 90)
2583:             .Column3.Header1.Caption   = "Grupo"
2584:             .Column3.Header1.ForeColor = RGB(90, 90, 90)
2585: 
2586:             .ReadOnly         = .F.

*-- Linhas 2593 a 2694:
2593:             .Column3.ColumnOrder = 1
2594:         ENDWITH
2595: 
2596:         SELECT (par_cCursor)
2597:         GO TOP
2598:         par_oGrade.Refresh()
2599:     ENDPROC
2600: 
2601:     *--------------------------------------------------------------------------
2602:     * CriarCursorComposicao - cursor local da grade de componentes.
2603:     *   Transcrito do Load legado:
2604:     *     Create Cursor CsMatPrima (mats c(14), dcompos c(40), Cgrus c(3))
2605:     *     Select CsMatPrima / Index On Cgrus + mats Tag mats
2606:     *     Append Blank / Set Order To
2607:     *   O nome e o literal da property this_cCursorComposicao do BO
2608:     *   ("cursor_4c_Composicao") - CREATE CURSOR nao aceita nome por expressao.
2609:     *   TABLEREVERT so e chamado com buffering ligado: sem buffering ele
2610:     *   dispara erro 1586 em vez de ser inocuo.
2611:     *--------------------------------------------------------------------------
2612:     PROTECTED PROCEDURE CriarCursorComposicao()
2613:         IF USED("cursor_4c_Composicao")
2614:             IF CURSORGETPROP("Buffering", "cursor_4c_Composicao") > 1
2615:                 TABLEREVERT(.T., "cursor_4c_Composicao")
2616:             ENDIF
2617:             USE IN cursor_4c_Composicao
2618:         ENDIF
2619: 
2620:         CREATE CURSOR cursor_4c_Composicao (mats c(14), dcompos c(40), Cgrus c(3))
2621:         SELECT cursor_4c_Composicao
2622:         INDEX ON Cgrus + mats TAG mats
2623:         APPEND BLANK
2624:         SET ORDER TO
2625:         GO TOP
2626:     ENDPROC
2627: 
2628:     *--------------------------------------------------------------------------
2629:     * BtnMarcarTudoMovimentacaoClick - SelTudo.Click do legado:
2630:     *     Select CsOperacao / Replace All Marca With 1 / Go Top / ThisForm.Refresh
2631:     *   Um unico handler atende os 10 botoes porque todos agem no MESMO cursor
2632:     *   e o legado fecha com ThisForm.Refresh (repinta as 10 grades).
2633:     *--------------------------------------------------------------------------
2634:     PROCEDURE BtnMarcarTudoMovimentacaoClick()
2635:         IF VARTYPE(THIS.this_oRelatorio) = "O"
2636:             THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorTipoOp, 1)
2637:         ENDIF
2638:     ENDPROC
2639: 
2640:     *--------------------------------------------------------------------------
2641:     * BtnDesmarcarTudoMovimentacaoClick - apaga.Click do legado:
2642:     *     Select CsOperacao / Replace All Marca With 0 / Go Top / ThisForm.Refresh
2643:     *--------------------------------------------------------------------------
2644:     PROCEDURE BtnDesmarcarTudoMovimentacaoClick()
2645:         IF VARTYPE(THIS.this_oRelatorio) = "O"
2646:             THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorTipoOp, 0)
2647:         ENDIF
2648:     ENDPROC
2649: 
2650:     *--------------------------------------------------------------------------
2651:     * BtnMarcarTudoOpClick - Command2.Click do legado:
2652:     *     Select CsOpPend / Replace All Marca With 1 / Go Top / ThisForm.Refresh
2653:     *--------------------------------------------------------------------------
2654:     PROCEDURE BtnMarcarTudoOpClick()
2655:         IF VARTYPE(THIS.this_oRelatorio) = "O"
2656:             THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorOpPendente, 1)
2657:         ENDIF
2658:     ENDPROC
2659: 
2660:     *--------------------------------------------------------------------------
2661:     * BtnDesmarcarTudoOpClick - Command1.Click do legado:
2662:     *     Select CsOpPend / Replace All Marca With 0 / Go Top / ThisForm.Refresh
2663:     *--------------------------------------------------------------------------
2664:     PROCEDURE BtnDesmarcarTudoOpClick()
2665:         IF VARTYPE(THIS.this_oRelatorio) = "O"
2666:             THIS.MarcarTudoCursor(THIS.this_oRelatorio.this_cCursorOpPendente, 0)
2667:         ENDIF
2668:     ENDPROC
2669: 
2670:     *--------------------------------------------------------------------------
2671:     * MarcarTudoCursor - corpo comum dos quatro botoes de marcacao.
2672:     *   par_nValor = 1 marca tudo, 0 desmarca tudo.
2673:     *--------------------------------------------------------------------------
2674:     PROTECTED PROCEDURE MarcarTudoCursor(par_cCursor, par_nValor)
2675:         LOCAL loc_oErro
2676: 
2677:         TRY
2678:             IF VARTYPE(par_cCursor) = "C" AND !EMPTY(par_cCursor) AND USED(par_cCursor)
2679:                 SELECT (par_cCursor)
2680:                 REPLACE ALL Marca WITH par_nValor
2681:                 GO TOP
2682:                 THIS.Refresh()
2683:             ENDIF
2684:         CATCH TO loc_oErro
2685:             MsgErro("Erro ao marcar os registros da grade:" + CHR(13) + ;
2686:                 loc_oErro.Message + CHR(13) + ;
2687:                 "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
2688:         ENDTRY
2689:     ENDPROC
2690: 
2691:     *--------------------------------------------------------------------------
2692:     * ObjGetTipoInteractiveChange - Do Case do Get_Tipo.InteractiveChange do
2693:     *   legado: alterna qual dos 13 containers de filtro fica visivel,
2694:     *   reposiciona cnt_4c__Observacao logo abaixo do container escolhido e

*-- Linhas 2702 a 2720:
2702:     *   Os ramos 7 e 9 ("Por OP" / "Por Fase Sintetico") tambem montam a
2703:     *   grade "OP" (CsOpPend do legado) - delegado para o funil
2704:     *   CarregarGradeOpPendente() (Fase 4). O ramo 3 ("Por Produto") reseta
2705:     *   a grade de Componentes (Select CsMatPrima/Zap/Append Blank do
2706:     *   legado) via CriarCursorComposicao() + VincularGradeComposicao().
2707:     *
2708:     *   Say_Grupo/Say_Conta (labels "Fase :"/"Funcion" + CHR(225) + "rio:"
2709:     *   que o container Conta reusa no modo "Por Funcionario", ramo 5) nao
2710:     *   foram criados nas fases anteriores - so Say2/Say3 ("Grupo :"/
2711:     *   "Conta :", migrados como lbl_4c_Label2/lbl_4c_Label3) existem. Os
2712:     *   dois toggles ficam guardados por PEMSTATUS para nao quebrar o Init
2713:     *   enquanto esse par nao for adicionado em ConfigurarCamposConta.
2714:     *--------------------------------------------------------------------------
2715:     PROCEDURE ObjGetTipoInteractiveChange()
2716:         LOCAL loc_oPg, loc_oConta, loc_oObs, loc_nTipo
2717: 
2718:         loc_oPg    = THIS.pgf_4c_Paginas.Page1
2719:         loc_oConta = loc_oPg.cnt_4c_Conta
2720:         loc_oObs   = loc_oPg.cnt_4c__Observacao

*-- Linhas 2741 a 2763:
2741:         loc_oConta.txt_4c_IClis.Enabled        = .F.
2742:         loc_oConta.txt_4c_RClis.Enabled        = .F.
2743: 
2744:         *-- Update CsOperacao Set Marca = 0 - zera a marcacao da grade
2745:         *   "Movimentacao" ao trocar de tipo de relatorio
2746:         IF VARTYPE(THIS.this_oRelatorio) = "O" AND ;
2747:            USED(THIS.this_oRelatorio.this_cCursorTipoOp)
2748:             SELECT (THIS.this_oRelatorio.this_cCursorTipoOp)
2749:             REPLACE ALL Marca WITH 0
2750:             GO TOP
2751:         ENDIF
2752: 
2753:         *-- Sincroniza o tipo escolhido com o BO - consumido por
2754:         *   PrepararDados/ObterNomeFRX em Visualizar/Imprimir/Arquivos Email
2755:         *   (Fase 8 completa a sincronizacao dos demais filtros em
2756:         *   FormParaRelatorio)
2757:         IF VARTYPE(THIS.this_oRelatorio) = "O"
2758:             THIS.this_oRelatorio.this_nTipo = loc_nTipo
2759:         ENDIF
2760: 
2761:         DO CASE
2762:             CASE loc_nTipo = 1
2763:                 loc_oConta.Visible = .T.

