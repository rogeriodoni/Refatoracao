# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (7)
- [GRID-SQL] Campo 'Cpfs' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'Rclis' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'ChkOpe' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'UltAtends' usado em ControlSource de cursor_4c_Dados mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'Datas' usado em ControlSource de cursor_4c_Gerada mas NAO aparece no SELECT SQL
- [GRID-SQL] Campo 'Usuars' usado em ControlSource de cursor_4c_Gerada mas NAO aparece no SELECT SQL
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna '1' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: AUTOS, AUTOS1, CODIGOS, CEMPS, DOPES, I, NUMOS, DTABERTS, CODCLIS, PRIORS, DTENCS, DEPENV, RESPENV, DTPREVS, CSUBCLAS, CPROS, ICLIS, EMPDOPNUMS, NCHKPRIOS, CPFS, NUMES, CODDEP, DESCRICAOS, NCHKFOLS, USUARIOS, VALUE, NCHKABES, NCHKPARS, EMPS, CONTADS, CHKSUBN, CHKPAGOS, GEROPERS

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
  ControlSource = "crSigCdSos.Class"
  ControlSource = "crSigCdSos.CodClis"
  ControlSource = "crSigCdSos.numos"
  ControlSource = "crSigCdSos.codclis"
  ControlSource = "crSigCdSos.class"
  ControlSource = "crSigCdSos.dtaberts"
  ControlSource = "crSigCdSos.hraberts"
  ControlSource = "crSigCdSos.atends"
  ControlSource = "crSigCdSos.emps"
  ControlSource = "crSigCdSos.dtencs"
  ControlSource = "crSigCdSos.hrencs"
  ControlSource = "crSigCdSos.atdencs"
  ControlSource = "crSigCdSos.publs"
  ControlSource = "crSigCdSos.Priors"
  ControlSource = "crSigCdSos.coddeps"
  ControlSource = "crSigCdSos.DepEnv"
  ControlSource = ""
  ControlSource = "crSigCdSos.codvens"
  ControlSource = ""
  ControlSource = ""
  ControlSource = "crSigCdSos.codgers"
  ControlSource = "crSigCdSos.codvens"
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = "crSigCdSos.RespEnv"
  ControlSource = "crSigCdSos.cpros"
  ControlSource = "crSigCdSos.colecoes"
  ControlSource = "crSigCdSos.obss"
  ControlSource = "crSigCdSos.Prazocls"
  ControlSource = "crSigCdSos.Subclass"
  ControlSource = "crSigCdSos.nQtdes"
  ControlSource = "crSigCdSos.Motivos"
  Column1.ControlSource = ""
  Column2.ControlSource = ""
  Column3.ControlSource = ""
  Column4.ControlSource = ""
  Column5.ControlSource = ""
  ControlSource = "crSigCdSoi.obss"
  ControlSource = "crSigCdSoi.dtprevs"
  ControlSource = "crSigCdSos.SubclassE"
  ControlSource = "crSigCdSos.SubclassS"
  ControlSource = "crSigCdSos.Dopes"
  ControlSource = "crSigCdSos.Numes"
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  DeleteMark = .F.
	lcQuery = [Select * from sigcddpt Where autos = 1]
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, [LocalSel]) < 1)
	lcQuery = [Select * from sigcdscl Where autos = 1]
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, [LocalSel]) < 1)
	lcQuery = [Select * from sigcdscl Where autos1 = 1 and codigos = ']+Localsel.codigos+[']
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, [LocalSel1]) < 1)
	lcQuery = [select sigcdemp.cemps, sigcdemp.razas from sigcdemp where sigcdemp.cemps = ']+_Empr+[']
    If (ThisForm.poDataMgr.SqlExecute(lcQuery, [LocalSel]) < 1)
lcQuery = [Select 0 as Selecionada, Dopes, GerOpServs, cCodServs, nVlServs, nAliIss, fPags ] + ;
		    [From SigCdSOp ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, [LocalSacOp]) < 1)
Select LocalSacOp
Select LocalSacOp
	Select LocalSacOp
				Select LocalSacOI
				Delete All For IsEmpty(DtAtends) Or IsEmpty(Obss)
				lcQuery = [Select a.GruDests, a.ConDests, a.Opers, a.BxPagos, a.Cfos, a.Series, ] + ;
							[From SigCdOpe a ] + ;
				If (ThisForm.poDataMgr.SqlExecute(lcQuery, [LocalOpe]) < 1)
				Insert Into crGrvEest (Emps, Dopes, Numes, MascNum, Usuars, Datas, DtAlts, Datars, GrupoDs, ;
					Insert Into crGrvEestI (Emps, Dopes, Numes, CItens, CPros, DPros, CUnis, Opers, ;
					Insert into crGrvEstIs(Emps, Dopes, Numes, CItens, CPros, DPros, CUnis, Qtds, ;
						Insert into crGrvPar(Emps, Dopes, Numes, Datas, DtAlts, fPags, MoeFpgs, Parcs, Valos, ;
					Insert into crGrvNFis(Emps, Dopes, Numes, CFis, CliFors, Emis, Fretes, NFis, Operas, Qtdes, ;
				Insert Into crSigCdSLg (Emps, Dopes, Numes, NumOs, cIdChaves) ;
	If Not ThisForm.poDataMgr.Update([crGrvEest])
	If Not ThisForm.poDataMgr.Update([crGrvEestI])
	If not ThisForm.poDataMgr.Update([crGrvEstIS])
	If not ThisForm.poDataMgr.Update([crGrvPar])
	If not ThisForm.poDataMgr.Update([crGrvNFis])
	If Not ThisForm.poDataMgr.Update([crSigCdSLg])
Insert Into crCabecalho (NumOs, CodClis, Class, DtAberts, HrAberts, Atends, Publs, Obss, Emps, CodDeps, ;
Select crCabecalho
	Select LocalSacOI
	Delete From LocalSacOI Where IsEmpty(DtAtends)
	Select LocalSacOI
			Insert Into crCabecalho From Memvar
	Insert Into crCabecalho From Memvar
Select crCabecalho
Select crSigCdSOs
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdSOs'),1,-1)
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdSOi'),1,-1)
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdClh'),1,-1)
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdSOs'),1,-1)
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdSOi'),1,-1)
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdSOs'),1,-1)
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdSOi'),1,-1)
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigCdClh'),1,-1)
m.lcMcrsql1 = ([Select a.numos,count(*) as nReg1s From SigCdSOi a ]+;
				[ Where a.Numos In (select b.Numos From SigCdSOs b Where ?m.pcFiltro = "0" ]+;
	m.lnErro1 = ThisForm.poDataMgr.SQLExecute(m.lcMcrSql1,'crChkSacOi')
Select crSigCdSOs
lcQuery = [Select a.NumOs, Sum(1) As QtdOpe From SigCdSOS a ] + ;
          [Inner Join SigCdSLg b on a.numos = b.numos ] + ;
ThisForm.poDatamgr.SqlExecute(lcQuery, [csTmpSacOs])
Select csTmpSacOs
	Select crSigCdSOs
Select crSigCdSOs
		lcQrySacOi = [Select Numos From SigCdSOi Where Numos = ] + Alltrim(Str(crSigCdSOs.Numos)) + [ And DtPrevs Between ?ptPrevIni And ?ptPrevFin]
		ThisForm.poDataMgr.SqlExecute(lcQrySacOi, [crTmpSacOi])
			Select crSigCdSOs
			Delete
ThisForm.poDatamgr.SqlExecute(ThisForm.pcMcrSql2, [csSigCdSOi])
Select crSigCdSOs
	Select csSigCdSOi
		Select crSigCdSOs
		Select crSigCdSOs
	Select crSigCdSOs
Select crSigCdSOs
	lcQrySacOi = [select top 1 atends  from SigCdSoi where numos = ] + Alltrim(Str(crSigCdSOs.Numos)) + [ order by dtatends desc]
	ThisForm.poDataMgr.SqlExecute(lcQrySacOi, [crTmpCdSoi])
Select crSigCdSOs
		lcQuery = [Select * ] + ;
				    [From SigCdSOs ] + ;
		If (.poDataMgr.SqlExecute(lcQuery, 'LocalSacOs') < 1)
		Select LocalSacOs
		lcMcrsql1 = [Select a.*,b.Cpfs,b.RClis,999999999 As nChkDess, '   ' As ChkOpe, Space(10) as UltAtends ] + ;
					[From SigCdSOs a ] + ;
					[inner join SigCdCli b on a.CodClis = b.Iclis ] + ;
		lcMcrSql2 = [Select a.NumOs, a.DtAtends, a.cIdChaves, c.nChkDess, a.Atends ] + ;
					[From SigCdSOi a  ] + ;
					[Inner Join SigCdSOs b On a.NumOs = b.NumOs ] + ;
					[Inner Join SigCdSCl c On b.Class = c.Codigos And a.cSubClas = c.cSubClas ] + ;
		lcMcrsql1 = [Select a.*, b.Cpfs, b.RClis, 999999999 As nChkDess, '   ' As ChkOpe, Space(10) as UltAtends ] + ;
					  [From SigCdSOs a ] + ;
					 [Inner Join SigCdCli b On ] + ;
		lcMcrSql2 = [Select a.NumOs, a.DtAtends, a.cIdChaves, c.nChkDess, a.Atends From SigCdSOi a ] + ;
					[Inner Join SigCdSOs b On a.NumOs = b.NumOs ] + ;
					[Inner Join SigCdSCl c On b.Class = c.Codigos And a.cSubClas = c.cSubClas ] + ;
	lcQrySacOI = [Select *, 0 as Inserindo ] + ;
				  [From SigCdSOI ] + ;
		.SqlExecute([Select GrPadClis,TpInstalas,MascNums From SigCdPam],'crSigCdPam')
		lcQuery = [Select a.NumOs, Sum(1) As QtdOpe From SigCdSOS a ] + ;
		          [Inner Join SigCdSLg b on a.numos = b.numos ] + ;
		ThisForm.poDatamgr.SqlExecute(lcQuery, [csTmpSacOs])
		Select csTmpSacOs
			Select crSigCdSOs
		Select crSigCdSOs
	Select crSigCdSOs
	.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column1.ControlSource="crSigCdSoi.dtatends"
	.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column2.ControlSource="crSigCdSoi.atends"
	.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column3.ControlSource="crSigCdSoi.hratends"
	.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column4.ControlSource="crSigCdSoi.csubclas"
	.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column5.ControlSource="crSigCdSoi.coddeps"
		lcQuery = [Select nChkBlos From SigCdSCl Where Codigos = '] + crSigCdSOs.Class + [']
		ThisForm.poDatamgr.SqlExecute(lcQuery, [crTmpSacCl])
		lcQuery = [Select nChkBlos From SigCdSCl Where Codigos = '] + crSigCdSOs.Class + [']
		ThisForm.poDatamgr.SqlExecute(lcQuery, [crTmpSacCl])
lcQuery = [Select nChkDess From SigCdSCl Where Codigos = '] + crSigCdSOs.class + [' ] + ;
ThisForm.poDatamgr.SqlExecute(lcQuery, [csSigCdSCl])
	Select crSigCdSOs
Select crSigCdPam
	Select crSigCdSOs
	ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column1.ControlSource=""
	ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column2.ControlSource=""
	ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column3.ControlSource=""
	ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column4.ControlSource=""
	Select crSigCdSOI
	ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column1.ControlSource="crSigCdSoi.dtatends"
	ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column2.ControlSource="crSigCdSoi.atends"
	ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column3.ControlSource="crSigCdSoi.hratends"
	ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column4.ControlSource="crSigCdSoi.csubclas"
	ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column5.ControlSource="crSigCdSoi.coddeps"
		ThisForm.poDatamgr.SqlExecute([Select iFors From SigCdPro Where cPros = ']+crSigCdSOs.cPros+['],'csSigCdPro')
		ThisForm.poDatamgr.SqlExecute([Select rClis From SigCdCli Where iClis = ']+csSigCdPro.IFors+['],'crTSigFor')
Select crSigCdSOs
	lcSql = [Select Series, nFis, Emis From SigMvNfi Where EmpDopNums = '] + crSigCdSOs.Emps + crSigCdSOs.Dopes + Transform(crSigCdSOs.Numes,'999999') + [']
	ThisForm.poDatamgr.SqlExecute(lcSql,'csSigMvNfi')
		Select crSigCdSOi
		Delete From crSigCdSOi Where Numos = 0
		Select crSigCdSOi
		SELECT crSigCdClh
		Select crSigCdSOi
				Insert Into crSigCdClh (iclis, datas, grupos, hists, emps, grucontas, cIdChaves) ;
	Select crSigCdSOi
	lcQuery = [Select * from SigCdScl ] + ;
	ThisForm.poDatamgr.SqlExecute(lcQuery, [crTmpSacCl])
	Select crSigCdSOi
			Select crTmpSacCl
		lcQryOi = [Select nChkAges From SigCdSCl ] + ;
		ThisForm.poDatamgr.SqlExecute(lcQryOi, [crTmpSacOi])
	Select crSigCdSOs
	Delete
	ThisForm.poDatamgr.SqlExecute([Select GrPadClis From SigCdPam],'crSigCdPam')
Select crSigCdPam
Select crSigCdSOs
	ThisForm.poDataMgr.SqlExecute([Select GrPadClis From SigCdPam], [csSigCdPam])
		lcQuery = [Select * From SigCdCli Where ] + Iif(Len(RetCli)=10, [ Iclis = '], [ Cpfs = ']) + RetCli + [']
		ThisForm.poDataMgr.SqlExecute(lcQuery, 'crCli')
		Select crCli
ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column1.ControlSource=""
ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column2.ControlSource=""
ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column3.ControlSource=""
ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column4.ControlSource=""
Select crSigCdSOI
ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column1.ControlSource="crSigCdSoi.dtatends"
ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column2.ControlSource="crSigCdSoi.atends"
ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column3.ControlSource="crSigCdSoi.hratends"
ThisForm.Pagina.Dados.Pageframe1.PagSolucoes.Gradei.Column4.ControlSource="crSigCdSoi.csubclas"
Select crSigCdSOi
Insert Into crSigCdSOi (HrAtends, Numos, DtAtends, Atends, cIdChaves, Inserindo, Coddeps, Obss) ;
	ThisForm.poDatamgr.SqlExecute([Select GrPadClis From SigCdPam],'crSigCdPam')
Select crSigCdPam
	Select crSigCdCli
Select crSigCdSOs
	ThisForm.poDatamgr.SqlExecute([Select GrPadClis From SigCdPam],'crSigCdPam')
Select crSigCdPam
	lcQuery = [Select IClis, Cpfs, RClis ] + ;
			    [From SigCdCli ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'LocalCli') < 1)
	Select LocalCli
Select crSigCdSOs
	Insert Into crSigCdSOi (HrAtends, Numos, DtAtends, Atends, cIdChaves, Inserindo, Coddeps, Obss) ;
lcQuery = [Select a.*, b.Datas, b.Usuars ] + ;
          [from SigCdSLg a ] + ;
          [Left Join SigMvCab b on a.emps = b.emps And a.Dopes = b.Dopes And a.Numes = b.Numes ] + ;
ThisForm.Podatamgr.SqlExecute(lcQuery, [crTmpSacLg])
This.Grid1.Column1.ControlSource = [crTmpSacLg.Emps]
This.Grid1.Column2.ControlSource = [crTmpSacLg.Dopes]
This.Grid1.Column3.ControlSource = [crTmpSacLg.Numes]
This.Grid1.Column4.ControlSource = [crTmpSacLg.Datas]
This.Grid1.Column5.ControlSource = [crTmpSacLg.Usuars]
Select crSigCdPam
	SELECT crSigCdCli
Select crSigCdPam
lcQuery = [Select Distinct Codigos, Descs, Prazos ] + ;
		    [From SigCdSCl ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crListaRemota') < 1)
Select crListaRemota
	If Not Seek(This.Value, 'crListaRemota', 'Codigos')
Select crSigCdPam
	Select crSigCdCli
Select crSigCdSOs
	SELECT crSigCdFpb
	lcQuery = [Select a.CodDep, b.Descricaos From SigCdSDp a ] + ;
			  [Inner Join SigCdDpt b on a.CodDep = b.Codigos ] +;
	ThisForm.poDatamgr.SqlExecute(lcQuery, [crTmpSacDp])
		Select crTmpSacDp
	lcQuery = [Select a.CodDep, b.Descricaos From SigCdSDp a ] + ;
			  [Inner Join SigCdDpt b on a.CodDep = b.Codigos ] +;
	ThisForm.poDatamgr.SqlExecute(lcQuery, [crTmpSacDp])
		Select crTmpSacDp
	SELECT crSigCdFpb
	ThisForm.poDatamgr.SqlExecute([Select * From SigCdCli Where iClis = ']+crListaRemota.IFors+['],'crTSigFor')
	ThisForm.poDatamgr.SqlExecute([Select * From SigCdCli Where iClis = ']+crListaRemota.IFors+['],'crTSigFor')
lcQuery = [Select cSubClas, Texto, nChkDess ] + ;
		    [From SigCdSCl Where Codigos = '] + This.Parent.GetClass.Value + [' And nChkFols = 1 ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crListaRemota') < 1)
Select crListaRemota
	If Not Seek(This.Value, 'crListaRemota', 'cSubClas')
		lcQuery = [Select * From SigCdSOs Where NumOs = ']+Alltrim(Str(ThisForm.pcNumos))+[']
		ThisForm.poDatamgr.SqlExecute(lcQuery,'csSigCdSOs')
		Select csSigCdSOS
		Select crSigCdSOS
		Select crSigCdPam
	lcQuery = [Select Top 1 * From SigCdSOs Where CodClis = '] + ThisForm.PcCliente + [' Order By DtAberts Desc ]
	ThisForm.poDatamgr.SqlExecute(lcQuery, 'csSigCdSOS')
	Select csSigCdSOS
	Select crSigCdSOS
	Select crSigCdPam
lcQryOi = [Select nChkAges From SigCdSCl ] + ;
ThisForm.poDatamgr.SqlExecute(lcQryOi, [crTmpSacOi])
	lcQuery = [select a.usuarios, a.senhas, a.ncomps, a.ccargs from SigCdUsu a where Not a.cAtivos='N' and a.usuarios='] + lcUser + [' order by 1]
	ThisForm.poDataMgr.SQLExecute(lcQuery, 'crSigCdUsu')
	SELECT crSigCdUsu
	lcQuery = [Select cSubClas, Codigos ] + ;
			    [From SigCdSCl Where Codigos = '] + crSigCdSOs.Class + [' And nChkFols = 1 ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSubClass') < 1)
	Select crSubClass
		Select crSubClass
	   	If Not Seek(This.Value)
	lcQryOi = [Select nChkAges From SigCdSCl ] + ;
	ThisForm.poDatamgr.SqlExecute(lcQryOi, [crTmpSacOi])
		lcQuery = [Select a.CodDep, b.Descricaos From SigCdSDp a ] + ;
				  [Inner Join SigCdDpt b on a.CodDep = b.Codigos ] + ;
		ThisForm.poDatamgr.SqlExecute(lcQuery, [crTmpSacDp])
			Select crTmpSacDp
	Select crSigCdSos
	Select crSigCdSOi
	Insert into crSigCdSOi (HrAtends, Numos, DtAtends, Atends, cIdChaves, Inserindo, Coddeps) ;
Select crSigCdSOi
select crSigCdSOi
	DELETE
Select crSigCdSOi
lcQuery = [Select * From SigCdDpt Where Codigos = '] + This.Parent.Parent.pagDados.GetCodDep.Value + [' ]
ThisForm.poDatamgr.SqlExecute(lcQuery,'csSigCdDpt')
Select crSigCdSOs
lcQuery = [Select cSubClas, Texto ] + ;
		    [From SigCdSCl Where Codigos = '] + Thisform.Pagina.Dados.Pageframe1.PagDados.GetClass.Value + [' ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crListaRemota') < 1)
Select crListaRemota
	If Not Seek(This.Value, 'crListaRemota', 'cSubClas')
lcQuery = [Select cSubClas, Texto ] + ;
		    [From SigCdSCl Where Codigos = '] + Thisform.Pagina.Dados.Pageframe1.PagDados.GetClass.Value + [' ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crListaRemota') < 1)
Select crListaRemota
	If Not Seek(This.Value, 'crListaRemota', 'cSubClas')
	lcQuery = [Select * From SigCdSOp Where Codigos = '] + This.Parent.Parent.pagDados.GetCodDep.Value + [']
	ThisForm.poDatamgr.SqlExecute(lcQuery,'csSigCdSOp')
	Select csSigCdSOp
	lcQuery = [Select * From SigCdSOp Where Codigos = '] + This.Parent.Parent.pagDados.GetCodDep.Value + ;
	ThisForm.poDatamgr.SqlExecute(lcQuery,'csSigCdSOp')
	lcQuery = [Select a.Emps, a.Dopes, a.Numes, a.Datas, a.Notas, b.series, b.nFis, b.Emis ] + ;
			    [From SigMvCab a Left Join SigMvNfi b on a.EmpDopNums = b.EmpDopNums ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crListaRemota') < 1)
	Select crListaRemota

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\Formsigatsac.prg) - TRECHOS RELEVANTES PARA PASS SQL (3514 linhas total):

*-- Linhas 12 a 30:
12: * Transacao/Serie/Nota/Data (ConfigurarPgPageOper + lookups dependentes).
13: * Fase 10: Sub-pagina pgf_4c_1.Page4 (PgGerada - aba "Gerada" do legado
14: * Pageframe1) - grade somente-leitura das movimentacoes geradas pelo
15: * atendimento (SigCdSLg LEFT JOIN SigMvCab) + botao Subniveis que abre o
16: * Acompanhamento Operacional (FormSIGMVMVT) para a transacao selecionada.
17: *==============================================================================
18: 
19: DEFINE CLASS Formsigatsac AS FormBase
20: 
21:     *-- Propriedades visuais (PILAR 1 - UX FIDELITY: Height/Width/Caption EXATOS do original)
22:     Height      = 651
23:     Width       = 997
24:     Caption     = "Atendimento"
25:     AutoCenter  = .T.
26:     ShowWindow  = 1
27:     WindowType  = 1
28:     ControlBox  = .F.
29:     TitleBar    = 0
30:     Themes      = .F.

*-- Linhas 369 a 454:
369:             .HighlightBackColor = RGB(255, 255, 255)
370:             .HighlightForeColor = RGB(15, 41, 104)
371:             .HighlightStyle     = 2
372:             .DeleteMark         = .F.
373:             .RecordMark         = .F.
374:             .RowHeight          = 16
375:             .ScrollBars         = 2
376:             .GridLines          = 3
377:             .Visible            = .T.
378:         ENDWITH
379: 
380:         THIS.TornarControlesVisiveis(loc_oPagina)
381:     ENDPROC
382: 
383:     *==========================================================================
384:     * CarregarLista - Carrega dados no grid da Page1 (grd_4c_Lista)
385:     * Colunas/legendas EXATAS do pColuna do Init legado (regra #35b)
386:     * OBRIGATORIO: ControlSource/Width/Headers APOS RecordSource (regras #2/#48)
387:     *==========================================================================
388:     PROCEDURE CarregarLista()
389:         LOCAL loc_lResultado, loc_oGrid
390:         loc_lResultado = .F.
391: 
392:         TRY
393:             IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
394:                 loc_lResultado = .T.
395:             ELSE
396:                 IF !THIS.this_oBusinessObject.Buscar("")
397:                     loc_lResultado = .F.
398:                 ELSE
399:                     loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
400: 
401:                     *-- RecordSource FORA do WITH, ANTES do ControlSource
402:                     loc_oGrid.ColumnCount  = 10
403:                     loc_oGrid.RecordSource = "cursor_4c_Dados"
404: 
405:                     loc_oGrid.Column1.ControlSource  = "cursor_4c_Dados.Numos"
406:                     loc_oGrid.Column2.ControlSource  = "cursor_4c_Dados.DtAberts"
407:                     loc_oGrid.Column3.ControlSource  = "cursor_4c_Dados.Cpfs"
408:                     loc_oGrid.Column4.ControlSource  = "cursor_4c_Dados.Rclis"
409:                     loc_oGrid.Column5.ControlSource  = "cursor_4c_Dados.Atends"
410:                     loc_oGrid.Column6.ControlSource  = "cursor_4c_Dados.CodDeps"
411:                     loc_oGrid.Column7.ControlSource  = "cursor_4c_Dados.Class"
412:                     loc_oGrid.Column8.ControlSource  = "cursor_4c_Dados.ChkOpe"
413:                     loc_oGrid.Column9.ControlSource  = "cursor_4c_Dados.Priors"
414:                     loc_oGrid.Column10.ControlSource = "cursor_4c_Dados.UltAtends"
415: 
416:                     loc_oGrid.Column1.Width  = 63
417:                     loc_oGrid.Column2.Width  = 75
418:                     loc_oGrid.Column3.Width  = 105
419:                     loc_oGrid.Column4.Width  = 200
420:                     loc_oGrid.Column5.Width  = 80
421:                     loc_oGrid.Column6.Width  = 80
422:                     loc_oGrid.Column7.Width  = 133
423:                     loc_oGrid.Column8.Width  = 30
424:                     loc_oGrid.Column9.Width  = 45
425:                     loc_oGrid.Column10.Width = 75
426: 
427:                     *-- Headers APOS RecordSource (RecordSource reseta captions)
428:                     loc_oGrid.Column1.Header1.Caption  = "Atendimento"
429:                     loc_oGrid.Column2.Header1.Caption  = "Abertura"
430:                     loc_oGrid.Column3.Header1.Caption  = "Cpf"
431:                     loc_oGrid.Column4.Header1.Caption  = "Nome"
432:                     loc_oGrid.Column5.Header1.Caption  = "Atendente"
433:                     loc_oGrid.Column6.Header1.Caption  = "Depto."
434:                     loc_oGrid.Column7.Header1.Caption  = "Classifica" + CHR(231) + CHR(227) + "o"
435:                     loc_oGrid.Column8.Header1.Caption  = "Op"
436:                     loc_oGrid.Column9.Header1.Caption  = "Prio."
437:                     loc_oGrid.Column10.Header1.Caption = "Ult. Atend."
438: 
439:                     GO TOP IN cursor_4c_Dados
440:                     loc_oGrid.Refresh()
441: 
442:                     loc_lResultado = .T.
443:                 ENDIF
444:             ENDIF
445: 
446:         CATCH TO loException
447:             MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
448:                 "Linha: " + TRANSFORM(loException.LineNo), ;
449:                 "Formsigatsac.CarregarLista")
450:             loc_lResultado = .F.
451:         ENDTRY
452: 
453:         RETURN loc_lResultado
454:     ENDPROC

*-- Linhas 1863 a 1904:
1863:     * leitura (legado: Grid1, top=8/left=193/width=491/height=419) com as
1864:     * movimentacoes geradas pelo atendimento, e o CommandGroup de 1 botao
1865:     * (cmdSubnivel/btnSubNivel, top=172/left=683/width=85/height=85) que
1866:     * abre o Acompanhamento Operacional (SigMvMvt) para a linha
1867:     * selecionada. ControlSource/Width/Header das colunas ficam para
1868:     * CarregarGradeGerada() - a cursor_4c_Gerada ainda nao existe aqui
1869:     * (regra #41: Column.ControlSource de cursor inexistente derruba o
1870:     * Init). CmdSubnivel nasce oculto - legado so mostra com Eof()=.F.
1871:     *==========================================================================
1872:     PROTECTED PROCEDURE ConfigurarPgPgGerada()
1873:         LOCAL loc_oAba
1874:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page4
1875: 
1876:         *-- Grid1 (legado: ColumnCount=5, ReadOnly=.T., RowHeight=16,
1877:         *-- ScrollBars=2, DeleteMark=.F., GridLineColor=238,238,238)
1878:         loc_oAba.AddObject("grd_4c_Dados", "Grid")
1879:         *-- ColumnCount FORA do WITH (Problema 36)
1880:         loc_oAba.grd_4c_Dados.ColumnCount = 5
1881:         WITH loc_oAba.grd_4c_Dados
1882:             .Top           = 8
1883:             .Left          = 193
1884:             .Width         = 491
1885:             .Height        = 419
1886:             .FontName      = "Tahoma"
1887:             .FontSize      = 8
1888:             .ReadOnly      = .T.
1889:             .DeleteMark    = .F.
1890:             .RowHeight     = 16
1891:             .ScrollBars    = 2
1892:             .GridLineColor = RGB(238, 238, 238)
1893:             .Visible       = .T.
1894:             .RecordMark   = .F.
1895:         ENDWITH
1896: 
1897:         *-- CommandGroup Subniveis (legado: AutoSize=.T. - no-op em
1898:         *-- CommandGroup, regra #31 - a geometria do botao INTERNO eh quem
1899:         *-- importa; BorderColor/SpecialEffect do grupo sao do dump)
1900:         loc_oAba.AddObject("obj_4c_CmdSubnivel", "CommandGroup")
1901:         WITH loc_oAba.obj_4c_CmdSubnivel
1902:             .ButtonCount   = 1
1903:             .Top           = 172
1904:             .Left          = 683

*-- Linhas 1934 a 2005:
1934: 
1935:     *==========================================================================
1936:     * CarregarGradeGerada - Popula a grade da aba Gerada (legado:
1937:     * PgGerada.Activate) com SigCdSLg LEFT JOIN SigMvCab filtrado pelo
1938:     * numero do atendimento (txt_4c_OS). obj_4c_CmdSubnivel so aparece
1939:     * com linhas (legado: Eof() -> CmdSubnivel.Visible = .F.).
1940:     * OBRIGATORIO: ControlSource/Width/Headers APOS RecordSource
1941:     * (regras #2/#48 - RecordSource reseta cabecalhos e larguras).
1942:     *==========================================================================
1943:     PROTECTED PROCEDURE CarregarGradeGerada()
1944:         LOCAL loc_oAbaDados, loc_oAbaGerada, loc_oGrid, loc_nNumos, loc_cSQL, loc_nResultado
1945: 
1946:         TRY
1947:             loc_oAbaDados  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
1948:             loc_oAbaGerada = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page4
1949:             loc_oGrid      = loc_oAbaGerada.grd_4c_Dados
1950:             loc_nNumos     = loc_oAbaDados.txt_4c_OS.Value
1951: 
1952:             IF USED("cursor_4c_Gerada")
1953:                 USE IN cursor_4c_Gerada
1954:             ENDIF
1955: 
1956:             loc_oGrid.RecordSource = ""
1957: 
1958:             IF VARTYPE(loc_nNumos) = "N" AND loc_nNumos > 0
1959:                 loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, b.Datas, b.Usuars" + ;
1960:                     " FROM SigCdSLg a" + ;
1961:                     " LEFT JOIN SigMvCab b ON a.Emps = b.Emps AND a.Dopes = b.Dopes AND a.Numes = b.Numes" + ;
1962:                     " WHERE a.NumOs = " + FormatarNumeroSQL(loc_nNumos, 0)
1963:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Gerada")
1964:             ELSE
1965:                 loc_nResultado = -1
1966:             ENDIF
1967: 
1968:             IF loc_nResultado >= 0 AND USED("cursor_4c_Gerada") AND RECCOUNT("cursor_4c_Gerada") > 0
1969:                 loc_oGrid.ColumnCount  = 5
1970:                 loc_oGrid.RecordSource = "cursor_4c_Gerada"
1971: 
1972:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Gerada.Emps"
1973:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Gerada.Dopes"
1974:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Gerada.Numes"
1975:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Gerada.Datas"
1976:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Gerada.Usuars"
1977: 
1978:                 loc_oGrid.Column1.Width = 31
1979:                 loc_oGrid.Column2.Width = 150
1980:                 loc_oGrid.Column3.Width = 52
1981:                 loc_oGrid.Column4.Width = 140
1982:                 loc_oGrid.Column5.Width = 80
1983: 
1984:                 loc_oGrid.Column1.Header1.Caption = "Emp"
1985:                 loc_oGrid.Column2.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
1986:                 loc_oGrid.Column3.Header1.Caption = "Numero"
1987:                 loc_oGrid.Column4.Header1.Caption = "Data"
1988:                 loc_oGrid.Column5.Header1.Caption = "Usu" + CHR(225) + "rio"
1989: 
1990:                 GO TOP IN cursor_4c_Gerada
1991:                 loc_oGrid.Refresh()
1992: 
1993:                 loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .T.
1994:             ELSE
1995:                 loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .F.
1996:             ENDIF
1997: 
1998:         CATCH TO loException
1999:             MostrarErro("Erro ao carregar grade de movimenta" + CHR(231) + CHR(245) + "es geradas:" + CHR(13) + ;
2000:                 loException.Message, "Formsigatsac.CarregarGradeGerada")
2001:             IF VARTYPE(loc_oAbaGerada) = "O"
2002:                 loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .F.
2003:             ENDIF
2004:         ENDTRY
2005:     ENDPROC

*-- Linhas 2040 a 2079:
2040:                 ENDIF
2041: 
2042:                 IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
2043:                     SELECT (loc_cCursor)
2044:                     IF VARTYPE(par_oTxtCod) = "O"
2045:                         par_oTxtCod.Value = ALLTRIM(EVALUATE(par_cCampoCod))
2046:                     ENDIF
2047:                     IF VARTYPE(par_oTxtDesc) = "O"
2048:                         par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCampoDesc))
2049:                     ENDIF
2050:                 ENDIF
2051: 
2052:                 loc_oBusca.Release()
2053:             ENDIF
2054: 
2055:             IF USED(loc_cCursor)
2056:                 USE IN (loc_cCursor)
2057:             ENDIF
2058:         ENDIF
2059:     ENDPROC
2060: 
2061:     *==========================================================================
2062:     * AbrirBuscaCliente - lookup de cliente (SigCdCli) por Codigo/Nome/CPF.
2063:     * Replica getCodCli/getNomCli/GetCpf.Valid (regra #49: fwbuscaext +
2064:     * fAcessoContas no legado); como o FormBuscaAuxiliar faz SELECT *, o
2065:     * cursor ja traz ddd/telefones/cpf do cliente encontrado.
2066:     *==========================================================================
2067:     PROTECTED PROCEDURE AbrirBuscaCliente(par_oTxtBusca, par_cCampoBusca)
2068:         LOCAL loc_oAba, loc_cValor, loc_cCursor, loc_oBusca
2069:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2070:         loc_cValor = ALLTRIM(par_oTxtBusca.Value)
2071: 
2072:         IF !EMPTY(loc_cValor)
2073:             loc_cCursor = "cursor_4c_BuscaCliente"
2074: 
2075:             IF USED(loc_cCursor)
2076:                 USE IN (loc_cCursor)
2077:             ENDIF
2078: 
2079:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;

*-- Linhas 2088 a 2463:
2088:                 ENDIF
2089: 
2090:                 IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
2091:                     SELECT (loc_cCursor)
2092:                     loc_oAba.txt_4c_CodCli.Value = ALLTRIM(TratarNulo(Iclis, ""))
2093:                     loc_oAba.txt_4c_NomCli.Value = ALLTRIM(TratarNulo(Rclis, ""))
2094:                     loc_oAba.txt_4c_Cpf.Value    = ALLTRIM(TratarNulo(Cpfs,  ""))
2095:                     loc_oAba.txt_4c_Ddd.Value    = ALLTRIM(TratarNulo(Ddds,  ""))
2096:                     loc_oAba.txt_4c_Tel1.Value   = ALLTRIM(TratarNulo(Tel1s, ""))
2097:                     loc_oAba.txt_4c_Tel2.Value   = ALLTRIM(TratarNulo(Tel2s, ""))
2098:                 ENDIF
2099: 
2100:                 loc_oBusca.Release()
2101:             ENDIF
2102: 
2103:             IF USED(loc_cCursor)
2104:                 USE IN (loc_cCursor)
2105:             ENDIF
2106:         ENDIF
2107:     ENDPROC
2108: 
2109:     *==========================================================================
2110:     * AbrirLookupClasse - Select Distinct Codigos,Descs,Prazos From SigCdSCl
2111:     * (getClass.Valid). Preenche Class e Prazos (regra #39: transcrever a
2112:     * query do legado literalmente).
2113:     *==========================================================================
2114:     PROTECTED PROCEDURE AbrirLookupClasse()
2115:         LOCAL loc_oAba, loc_cSQL, loc_nResultado, loc_oBusca
2116:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2117: 
2118:         IF USED("cursor_4c_BuscaClasse")
2119:             USE IN cursor_4c_BuscaClasse
2120:         ENDIF
2121: 
2122:         loc_cSQL = "SELECT DISTINCT Codigos, Descs, Prazos FROM SigCdSCl ORDER BY Codigos"
2123:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaClasse")
2124: 
2125:         IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaClasse") OR RECCOUNT("cursor_4c_BuscaClasse") = 0
2126:             MsgAviso("Nenhuma classifica" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel.")
2127:             IF USED("cursor_4c_BuscaClasse")
2128:                 USE IN cursor_4c_BuscaClasse
2129:             ENDIF
2130:         ELSE
2131:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2132:             IF VARTYPE(loc_oBusca) = "O"
2133:                 loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaClasse"
2134:                 loc_oBusca.this_cTitulo        = "Classifica" + CHR(231) + CHR(227) + "o"
2135:                 loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
2136:                 loc_oBusca.mAddColuna("Descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
2137:                 loc_oBusca.Show()
2138: 
2139:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaClasse")
2140:                     SELECT cursor_4c_BuscaClasse
2141:                     loc_oAba.txt_4c_Class.Value  = ALLTRIM(cursor_4c_BuscaClasse.Codigos)
2142:                     loc_oAba.txt_4c_Prazos.Value = TratarNulo(cursor_4c_BuscaClasse.Prazos, 0)
2143:                 ENDIF
2144: 
2145:                 loc_oBusca.Release()
2146:             ENDIF
2147: 
2148:             IF USED("cursor_4c_BuscaClasse")
2149:                 USE IN cursor_4c_BuscaClasse
2150:             ENDIF
2151:         ENDIF
2152:     ENDPROC
2153: 
2154:     *==========================================================================
2155:     * AbrirLookupSubClasse - Select cSubClas,Texto From SigCdSCl Where
2156:     * Codigos=<classe> And nChkFols=1 (GetSubClass.Valid). Exige classe
2157:     * preenchida (mesma dependencia do legado).
2158:     *==========================================================================
2159:     PROTECTED PROCEDURE AbrirLookupSubClasse()
2160:         LOCAL loc_oAba, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
2161:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2162:         loc_cClasse = ALLTRIM(loc_oAba.txt_4c_Class.Value)
2163: 
2164:         IF EMPTY(loc_cClasse)
2165:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar a Subclassifica" + CHR(231) + CHR(227) + "o.")
2166:         ELSE
2167:             IF USED("cursor_4c_BuscaSubClasse")
2168:                 USE IN cursor_4c_BuscaSubClasse
2169:             ENDIF
2170: 
2171:             loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
2172:                 " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
2173:                 " AND nChkFols = 1 ORDER BY cSubClas"
2174:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasse")
2175: 
2176:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasse") OR RECCOUNT("cursor_4c_BuscaSubClasse") = 0
2177:                 MsgAviso("Nenhuma subclassifica" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2178:                 IF USED("cursor_4c_BuscaSubClasse")
2179:                     USE IN cursor_4c_BuscaSubClasse
2180:                 ENDIF
2181:             ELSE
2182:                 IF RECCOUNT("cursor_4c_BuscaSubClasse") = 1
2183:                     SELECT cursor_4c_BuscaSubClasse
2184:                     loc_oAba.txt_4c_SubClass.Value = ALLTRIM(cursor_4c_BuscaSubClasse.cSubClas)
2185:                     USE IN cursor_4c_BuscaSubClasse
2186:                 ELSE
2187:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2188:                     IF VARTYPE(loc_oBusca) = "O"
2189:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasse"
2190:                         loc_oBusca.this_cTitulo        = "Subclassifica" + CHR(231) + CHR(227) + "o"
2191:                         loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
2192:                         loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
2193:                         loc_oBusca.Show()
2194: 
2195:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasse")
2196:                             SELECT cursor_4c_BuscaSubClasse
2197:                             loc_oAba.txt_4c_SubClass.Value = ALLTRIM(cursor_4c_BuscaSubClasse.cSubClas)
2198:                         ENDIF
2199: 
2200:                         loc_oBusca.Release()
2201:                     ENDIF
2202: 
2203:                     IF USED("cursor_4c_BuscaSubClasse")
2204:                         USE IN cursor_4c_BuscaSubClasse
2205:                     ENDIF
2206:                 ENDIF
2207:             ENDIF
2208:         ENDIF
2209:     ENDPROC
2210: 
2211:     *==========================================================================
2212:     * AbrirLookupDepartamento - Select a.CodDep, b.Descricaos From SigCdSDp a
2213:     * Inner Join SigCdDpt b On a.CodDep=b.Codigos Where a.Codigos=<classe>
2214:     * And a.cSubClas=<subclasse> (GetCodDep/GetDesDep.Valid). Exige classe
2215:     * e subclasse preenchidas.
2216:     *==========================================================================
2217:     PROTECTED PROCEDURE AbrirLookupDepartamento()
2218:         LOCAL loc_oAba, loc_cClasse, loc_cSubClasse, loc_cSQL, loc_nResultado, loc_oBusca
2219:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2220:         loc_cClasse    = ALLTRIM(loc_oAba.txt_4c_Class.Value)
2221:         loc_cSubClasse = ALLTRIM(loc_oAba.txt_4c_SubClass.Value)
2222: 
2223:         IF EMPTY(loc_cClasse) OR EMPTY(loc_cSubClasse)
2224:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o e a Subclassifica" + CHR(231) + CHR(227) + "o antes de selecionar o Departamento.")
2225:         ELSE
2226:             IF USED("cursor_4c_BuscaDep")
2227:                 USE IN cursor_4c_BuscaDep
2228:             ENDIF
2229: 
2230:             loc_cSQL = "SELECT a.CodDep, b.Descricaos FROM SigCdSDp a" + ;
2231:                 " INNER JOIN SigCdDpt b ON a.CodDep = b.Codigos" + ;
2232:                 " WHERE a.Codigos = " + EscaparSQL(loc_cClasse) + ;
2233:                 " AND a.cSubClas = " + EscaparSQL(loc_cSubClasse)
2234:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaDep")
2235: 
2236:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaDep") OR RECCOUNT("cursor_4c_BuscaDep") = 0
2237:                 MsgAviso("Nenhum departamento dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2238:                 IF USED("cursor_4c_BuscaDep")
2239:                     USE IN cursor_4c_BuscaDep
2240:                 ENDIF
2241:             ELSE
2242:                 IF RECCOUNT("cursor_4c_BuscaDep") = 1
2243:                     SELECT cursor_4c_BuscaDep
2244:                     loc_oAba.txt_4c_CodDep.Value = ALLTRIM(cursor_4c_BuscaDep.CodDep)
2245:                     loc_oAba.txt_4c_DesDep.Value = ALLTRIM(cursor_4c_BuscaDep.Descricaos)
2246:                     USE IN cursor_4c_BuscaDep
2247:                 ELSE
2248:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2249:                     IF VARTYPE(loc_oBusca) = "O"
2250:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaDep"
2251:                         loc_oBusca.this_cTitulo        = "Departamento"
2252:                         loc_oBusca.mAddColuna("CodDep",     "", "C" + CHR(243) + "digo")
2253:                         loc_oBusca.mAddColuna("Descricaos", "", "Descri" + CHR(231) + CHR(227) + "o")
2254:                         loc_oBusca.Show()
2255: 
2256:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDep")
2257:                             SELECT cursor_4c_BuscaDep
2258:                             loc_oAba.txt_4c_CodDep.Value = ALLTRIM(cursor_4c_BuscaDep.CodDep)
2259:                             loc_oAba.txt_4c_DesDep.Value = ALLTRIM(cursor_4c_BuscaDep.Descricaos)
2260:                         ENDIF
2261: 
2262:                         loc_oBusca.Release()
2263:                     ENDIF
2264: 
2265:                     IF USED("cursor_4c_BuscaDep")
2266:                         USE IN cursor_4c_BuscaDep
2267:                     ENDIF
2268:                 ENDIF
2269:             ENDIF
2270:         ENDIF
2271:     ENDPROC
2272: 
2273:     *==========================================================================
2274:     * AbrirLookupSubClasseEntrada - Select cSubClas,Texto From SigCdSCl Where
2275:     * Codigos=<classe> And nChkAbes=1 (GetSubClassE.Valid - "Motivo da
2276:     * Abertura"). Exige classe preenchida (mesma dependencia do legado).
2277:     *==========================================================================
2278:     PROTECTED PROCEDURE AbrirLookupSubClasseEntrada()
2279:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
2280:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2281:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2282:         loc_cClasse   = ALLTRIM(loc_oAbaDados.txt_4c_Class.Value)
2283: 
2284:         IF EMPTY(loc_cClasse)
2285:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar o Motivo da Abertura.")
2286:         ELSE
2287:             IF USED("cursor_4c_BuscaSubClasseE")
2288:                 USE IN cursor_4c_BuscaSubClasseE
2289:             ENDIF
2290: 
2291:             loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
2292:                 " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
2293:                 " AND nChkAbes = 1 ORDER BY cSubClas"
2294:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasseE")
2295: 
2296:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasseE") OR RECCOUNT("cursor_4c_BuscaSubClasseE") = 0
2297:                 MsgAviso("Nenhum motivo de abertura dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2298:                 IF USED("cursor_4c_BuscaSubClasseE")
2299:                     USE IN cursor_4c_BuscaSubClasseE
2300:                 ENDIF
2301:             ELSE
2302:                 IF RECCOUNT("cursor_4c_BuscaSubClasseE") = 1
2303:                     SELECT cursor_4c_BuscaSubClasseE
2304:                     loc_oAbaOper.txt_4c_SubClassE.Value = ALLTRIM(cursor_4c_BuscaSubClasseE.cSubClas)
2305:                     USE IN cursor_4c_BuscaSubClasseE
2306:                 ELSE
2307:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2308:                     IF VARTYPE(loc_oBusca) = "O"
2309:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasseE"
2310:                         loc_oBusca.this_cTitulo        = "Motivo da Abertura"
2311:                         loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
2312:                         loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
2313:                         loc_oBusca.Show()
2314: 
2315:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasseE")
2316:                             SELECT cursor_4c_BuscaSubClasseE
2317:                             loc_oAbaOper.txt_4c_SubClassE.Value = ALLTRIM(cursor_4c_BuscaSubClasseE.cSubClas)
2318:                         ENDIF
2319: 
2320:                         loc_oBusca.Release()
2321:                     ENDIF
2322: 
2323:                     IF USED("cursor_4c_BuscaSubClasseE")
2324:                         USE IN cursor_4c_BuscaSubClasseE
2325:                     ENDIF
2326:                 ENDIF
2327:             ENDIF
2328:         ENDIF
2329:     ENDPROC
2330: 
2331:     *==========================================================================
2332:     * AbrirLookupSubClasseSaida - Select cSubClas,Texto From SigCdSCl Where
2333:     * Codigos=<classe> And nChkPars=1 (GetSubClassS.Valid - "Parecer Final").
2334:     * Exige classe preenchida (mesma dependencia do legado).
2335:     *==========================================================================
2336:     PROTECTED PROCEDURE AbrirLookupSubClasseSaida()
2337:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
2338:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2339:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2340:         loc_cClasse   = ALLTRIM(loc_oAbaDados.txt_4c_Class.Value)
2341: 
2342:         IF EMPTY(loc_cClasse)
2343:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar o Parecer Final.")
2344:         ELSE
2345:             IF USED("cursor_4c_BuscaSubClasseS")
2346:                 USE IN cursor_4c_BuscaSubClasseS
2347:             ENDIF
2348: 
2349:             loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
2350:                 " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
2351:                 " AND nChkPars = 1 ORDER BY cSubClas"
2352:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasseS")
2353: 
2354:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasseS") OR RECCOUNT("cursor_4c_BuscaSubClasseS") = 0
2355:                 MsgAviso("Nenhum parecer final dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2356:                 IF USED("cursor_4c_BuscaSubClasseS")
2357:                     USE IN cursor_4c_BuscaSubClasseS
2358:                 ENDIF
2359:             ELSE
2360:                 IF RECCOUNT("cursor_4c_BuscaSubClasseS") = 1
2361:                     SELECT cursor_4c_BuscaSubClasseS
2362:                     loc_oAbaOper.txt_4c_SubClassS.Value = ALLTRIM(cursor_4c_BuscaSubClasseS.cSubClas)
2363:                     USE IN cursor_4c_BuscaSubClasseS
2364:                 ELSE
2365:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2366:                     IF VARTYPE(loc_oBusca) = "O"
2367:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasseS"
2368:                         loc_oBusca.this_cTitulo        = "Parecer Final"
2369:                         loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
2370:                         loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
2371:                         loc_oBusca.Show()
2372: 
2373:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasseS")
2374:                             SELECT cursor_4c_BuscaSubClasseS
2375:                             loc_oAbaOper.txt_4c_SubClassS.Value = ALLTRIM(cursor_4c_BuscaSubClasseS.cSubClas)
2376:                         ENDIF
2377: 
2378:                         loc_oBusca.Release()
2379:                     ENDIF
2380: 
2381:                     IF USED("cursor_4c_BuscaSubClasseS")
2382:                         USE IN cursor_4c_BuscaSubClasseS
2383:                     ENDIF
2384:                 ENDIF
2385:             ENDIF
2386:         ENDIF
2387:     ENDPROC
2388: 
2389:     *==========================================================================
2390:     * AbrirLookupOperacao - Select Dopes From SigCdSOp Where Codigos=<coddep>
2391:     * (GetDopes.Valid). Exige departamento preenchido (mesma dependencia do
2392:     * legado - "Departamento invalido!!!").
2393:     *==========================================================================
2394:     PROTECTED PROCEDURE AbrirLookupOperacao()
2395:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cCodDep, loc_cSQL, loc_nResultado, loc_oBusca
2396:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2397:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2398:         loc_cCodDep   = ALLTRIM(loc_oAbaDados.txt_4c_CodDep.Value)
2399: 
2400:         IF EMPTY(loc_cCodDep)
2401:             MsgAviso("Departamento inv" + CHR(225) + "lido !!!")
2402:         ELSE
2403:             IF USED("cursor_4c_BuscaOperacao")
2404:                 USE IN cursor_4c_BuscaOperacao
2405:             ENDIF
2406: 
2407:             loc_cSQL = "SELECT Dopes FROM SigCdSOp" + ;
2408:                 " WHERE Codigos = " + EscaparSQL(loc_cCodDep) + ;
2409:                 " ORDER BY Dopes"
2410:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaOperacao")
2411: 
2412:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaOperacao") OR RECCOUNT("cursor_4c_BuscaOperacao") = 0
2413:                 MsgAviso("Nenhuma opera" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel para este departamento.")
2414:                 IF USED("cursor_4c_BuscaOperacao")
2415:                     USE IN cursor_4c_BuscaOperacao
2416:                 ENDIF
2417:             ELSE
2418:                 IF RECCOUNT("cursor_4c_BuscaOperacao") = 1
2419:                     SELECT cursor_4c_BuscaOperacao
2420:                     loc_oAbaOper.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
2421:                     USE IN cursor_4c_BuscaOperacao
2422:                 ELSE
2423:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2424:                     IF VARTYPE(loc_oBusca) = "O"
2425:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaOperacao"
2426:                         loc_oBusca.this_cTitulo        = "Opera" + CHR(231) + CHR(227) + "o"
2427:                         loc_oBusca.mAddColuna("Dopes", "", "C" + CHR(243) + "digo")
2428:                         loc_oBusca.Show()
2429: 
2430:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaOperacao")
2431:                             SELECT cursor_4c_BuscaOperacao
2432:                             loc_oAbaOper.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
2433:                         ENDIF
2434: 
2435:                         loc_oBusca.Release()
2436:                     ENDIF
2437: 
2438:                     IF USED("cursor_4c_BuscaOperacao")
2439:                         USE IN cursor_4c_BuscaOperacao
2440:                     ENDIF
2441:                 ENDIF
2442:             ENDIF
2443:         ENDIF
2444:     ENDPROC
2445: 
2446:     *==========================================================================
2447:     * AbrirLookupNumeroTransacao - Select a.Emps,a.Dopes,a.Numes,a.Datas,
2448:     * a.Notas,b.Series,b.nFis,b.Emis From SigMvCab a Left Join SigMvNfi b On
2449:     * a.EmpDopNums=b.EmpDopNums Where a.Emps=<emp> And a.Dopes=<operacao> And
2450:     * (a.ContaOs=<conta> Or a.Contads=<conta>), com os filtros adicionais de
2451:     * ChkSubn/ChkPagos conforme nOPtBxas/nOPtPagos de SigCdSOp (GetNumes.Valid
2452:     * - regra #17: transcrever a formula/condicoes do legado literalmente).
2453:     * Preenche Numes + os 3 campos so-leitura (Serie/Nota/Data).
2454:     *==========================================================================
2455:     PROTECTED PROCEDURE AbrirLookupNumeroTransacao()
2456:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cCodDep, loc_cDopes, loc_cEmp, loc_cConta
2457:         LOCAL loc_cSQL, loc_nResultado, loc_oBusca, loc_cFiltroBxa, loc_cFiltroPag
2458:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2459:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2460:         loc_cCodDep   = ALLTRIM(loc_oAbaDados.txt_4c_CodDep.Value)
2461:         loc_cDopes    = ALLTRIM(loc_oAbaOper.txt_4c_Dopes.Value)
2462:         loc_cEmp      = ALLTRIM(loc_oAbaDados.txt_4c_Emp.Value)
2463:         loc_cConta    = ALLTRIM(loc_oAbaDados.txt_4c_CodCli.Value)

*-- Linhas 2475 a 2495:
2475:                         USE IN cursor_4c_BuscaSOpNum
2476:                     ENDIF
2477: 
2478:                     loc_cSQL = "SELECT * FROM SigCdSOp WHERE Codigos = " + EscaparSQL(loc_cCodDep) + ;
2479:                         " AND Dopes = " + EscaparSQL(loc_cDopes)
2480:                     SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSOpNum")
2481: 
2482:                     IF !USED("cursor_4c_BuscaSOpNum") OR RECCOUNT("cursor_4c_BuscaSOpNum") = 0
2483:                         MsgAviso("Opera" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida !!!")
2484:                         IF USED("cursor_4c_BuscaSOpNum")
2485:                             USE IN cursor_4c_BuscaSOpNum
2486:                         ENDIF
2487:                     ELSE
2488:                         loc_cFiltroBxa = ""
2489:                         DO CASE
2490:                             CASE cursor_4c_BuscaSOpNum.nOPtBxas = 1
2491:                                 loc_cFiltroBxa = " AND a.ChkSubn = 1"
2492:                             CASE cursor_4c_BuscaSOpNum.nOPtBxas = 2
2493:                                 loc_cFiltroBxa = " AND a.ChkSubn = 0"
2494:                         ENDCASE
2495: 

*-- Linhas 2507 a 2559:
2507:                             USE IN cursor_4c_BuscaNumes
2508:                         ENDIF
2509: 
2510:                         loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Datas, a.Notas, b.Series, b.nFis, b.Emis" + ;
2511:                             " FROM SigMvCab a LEFT JOIN SigMvNfi b ON a.EmpDopNums = b.EmpDopNums" + ;
2512:                             " WHERE a.Emps = " + EscaparSQL(loc_cEmp) + ;
2513:                             " AND a.Dopes = " + EscaparSQL(loc_cDopes) + ;
2514:                             " AND (a.ContaOs = " + EscaparSQL(loc_cConta) + ;
2515:                             " OR a.Contads = " + EscaparSQL(loc_cConta) + ")" + ;
2516:                             loc_cFiltroBxa + loc_cFiltroPag + ;
2517:                             " ORDER BY a.Numes"
2518:                         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaNumes")
2519: 
2520:                         IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaNumes") OR RECCOUNT("cursor_4c_BuscaNumes") = 0
2521:                             MsgAviso("Nenhuma transa" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel.")
2522:                             IF USED("cursor_4c_BuscaNumes")
2523:                                 USE IN cursor_4c_BuscaNumes
2524:                             ENDIF
2525:                         ELSE
2526:                             IF RECCOUNT("cursor_4c_BuscaNumes") = 1
2527:                                 SELECT cursor_4c_BuscaNumes
2528:                                 loc_oAbaOper.txt_4c_Numes.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Numes, ""))
2529:                                 loc_oAbaOper.txt_4c_Nota.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.nFis,  ""))
2530:                                 loc_oAbaOper.txt_4c_Serie.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Series, ""))
2531:                                 loc_oAbaOper.txt_4c_Data.Value  = IIF(ISNULL(cursor_4c_BuscaNumes.Emis), "", DTOC(cursor_4c_BuscaNumes.Emis))
2532:                                 USE IN cursor_4c_BuscaNumes
2533:                             ELSE
2534:                                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2535:                                 IF VARTYPE(loc_oBusca) = "O"
2536:                                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaNumes"
2537:                                     loc_oBusca.this_cTitulo        = "Transa" + CHR(231) + CHR(245) + "es"
2538:                                     loc_oBusca.mAddColuna("Numes", "", "C" + CHR(243) + "digo")
2539:                                     loc_oBusca.mAddColuna("Datas", "", "Data")
2540:                                     loc_oBusca.mAddColuna("Notas", "", "Docto")
2541:                                     loc_oBusca.Show()
2542: 
2543:                                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaNumes")
2544:                                         SELECT cursor_4c_BuscaNumes
2545:                                         loc_oAbaOper.txt_4c_Numes.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Numes, ""))
2546:                                         loc_oAbaOper.txt_4c_Nota.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.nFis,  ""))
2547:                                         loc_oAbaOper.txt_4c_Serie.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Series, ""))
2548:                                         loc_oAbaOper.txt_4c_Data.Value  = IIF(ISNULL(cursor_4c_BuscaNumes.Emis), "", DTOC(cursor_4c_BuscaNumes.Emis))
2549:                                     ENDIF
2550: 
2551:                                     loc_oBusca.Release()
2552:                                 ENDIF
2553: 
2554:                                 IF USED("cursor_4c_BuscaNumes")
2555:                                     USE IN cursor_4c_BuscaNumes
2556:                                 ENDIF
2557:                             ENDIF
2558:                         ENDIF
2559:                     ENDIF

*-- Linhas 2854 a 2878:
2854:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2855:     *==========================================================================
2856:     PROCEDURE BtnSubnivelClick()
2857:         LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_oForm
2858: 
2859:         IF USED("cursor_4c_Gerada") AND !EOF("cursor_4c_Gerada")
2860:             SELECT cursor_4c_Gerada
2861:             loc_cEmps  = ALLTRIM(cursor_4c_Gerada.Emps)
2862:             loc_cDopes = ALLTRIM(cursor_4c_Gerada.Dopes)
2863:             loc_nNumes = cursor_4c_Gerada.Numes
2864: 
2865:             TRY
2866:                 loc_oForm = CREATEOBJECT("FormSIGMVMVT", .F., loc_cEmps, loc_cDopes, loc_nNumes)
2867:                 IF VARTYPE(loc_oForm) = "O"
2868:                     loc_oForm.Show()
2869:                 ENDIF
2870:             CATCH TO loException
2871:                 MostrarErro("Erro ao abrir o Acompanhamento Operacional:" + CHR(13) + ;
2872:                     loException.Message, "Formsigatsac.BtnSubnivelClick")
2873:             ENDTRY
2874:         ENDIF
2875:     ENDPROC
2876: 
2877:     *==========================================================================
2878:     * BtnIncluirClick - Prepara BO/Form para INCLUSAO e vai para a Page2

*-- Linhas 2887 a 2971:
2887:         THIS.AlternarPagina(2)
2888:     ENDPROC
2889: 
2890:     *==========================================================================
2891:     * BtnVisualizarClick - Carrega o atendimento selecionado na grade em
2892:     * modo somente leitura (coluna Numos de cursor_4c_Dados eh a chave)
2893:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2894:     *==========================================================================
2895:     PROCEDURE BtnVisualizarClick()
2896:         LOCAL loc_nNumos
2897:         loc_nNumos = 0
2898: 
2899:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
2900:             SELECT cursor_4c_Dados
2901:             loc_nNumos = cursor_4c_Dados.Numos
2902:         ENDIF
2903: 
2904:         IF loc_nNumos = 0
2905:             MsgAviso("Selecione um atendimento para visualizar.")
2906:         ELSE
2907:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
2908:                 THIS.this_cModoAtual = "VISUALIZAR"
2909:                 THIS.BOParaForm()
2910:                 THIS.HabilitarCampos(.F.)
2911:                 THIS.AjustarBotoesPorModo()
2912:                 THIS.AlternarPagina(2)
2913:             ENDIF
2914:         ENDIF
2915:     ENDPROC
2916: 
2917:     *==========================================================================
2918:     * BtnAlterarClick - Carrega o atendimento selecionado na grade para
2919:     * edicao (coluna Numos de cursor_4c_Dados eh a chave)
2920:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2921:     *==========================================================================
2922:     PROCEDURE BtnAlterarClick()
2923:         LOCAL loc_nNumos
2924:         loc_nNumos = 0
2925: 
2926:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
2927:             SELECT cursor_4c_Dados
2928:             loc_nNumos = cursor_4c_Dados.Numos
2929:         ENDIF
2930: 
2931:         IF loc_nNumos = 0
2932:             MsgAviso("Selecione um atendimento para alterar.")
2933:         ELSE
2934:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
2935:                 THIS.this_oBusinessObject.EditarRegistro()
2936:                 THIS.this_cModoAtual = "ALTERAR"
2937:                 THIS.BOParaForm()
2938:                 THIS.HabilitarCampos(.T.)
2939:                 THIS.AjustarBotoesPorModo()
2940:                 THIS.AlternarPagina(2)
2941:             ENDIF
2942:         ENDIF
2943:     ENDPROC
2944: 
2945:     *==========================================================================
2946:     * BtnExcluirClick - Exclui o atendimento selecionado na grade, com
2947:     * confirmacao previa (coluna Numos de cursor_4c_Dados eh a chave)
2948:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2949:     *==========================================================================
2950:     PROCEDURE BtnExcluirClick()
2951:         LOCAL loc_nNumos
2952:         loc_nNumos = 0
2953: 
2954:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
2955:             SELECT cursor_4c_Dados
2956:             loc_nNumos = cursor_4c_Dados.Numos
2957:         ENDIF
2958: 
2959:         IF loc_nNumos = 0
2960:             MsgAviso("Selecione um atendimento para excluir.")
2961:         ELSE
2962:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
2963:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do atendimento [" + ;
2964:                         TRANSFORM(loc_nNumos) + "]?", "Confirmar Exclus" + CHR(227) + "o")
2965:                     IF THIS.this_oBusinessObject.Excluir()
2966:                         MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
2967:                         THIS.CarregarLista()
2968:                     ENDIF
2969:                 ENDIF
2970:             ENDIF
2971:         ENDIF

*-- Linhas 3016 a 3037:
3016:                     USE IN cursor_4c_BuscaOS
3017:                 ENDIF
3018: 
3019:                 loc_cSQL = "SELECT TOP 1 Numos FROM SigCdSos" + ;
3020:                     " WHERE CodClis = " + EscaparSQL(loc_cCodCli) + ;
3021:                     " ORDER BY Numos DESC"
3022:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaOS")
3023: 
3024:                 IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaOS") AND RECCOUNT("cursor_4c_BuscaOS") > 0
3025:                     loc_nNumos = cursor_4c_BuscaOS.Numos
3026:                 ELSE
3027:                     loc_nNumos = 0
3028:                 ENDIF
3029: 
3030:                 IF USED("cursor_4c_BuscaOS")
3031:                     USE IN cursor_4c_BuscaOS
3032:                 ENDIF
3033:             ENDIF
3034: 
3035:             IF VARTYPE(loc_nNumos) != "N" OR loc_nNumos = 0
3036:                 MsgAviso("Informe o n" + CHR(250) + "mero do atendimento ou o c" + CHR(243) + ;
3037:                     "digo do cliente para procurar.")

*-- Linhas 3173 a 3191:
3173:     * BOParaForm - Transfere dados do BO para a aba Dados (Page2.pgf_4c_1.
3174:     * Page1) apos CarregarPorCodigo. Campos que SigCdSos nao guarda (nome/
3175:     * cpf/telefone do cliente, descricoes de depto/produto/etc.) sao
3176:     * re-obtidos aqui por JOIN, pois vem de outras tabelas (regra PILAR 2:
3177:     * SigCdSos so tem o codigo).
3178:     *==========================================================================
3179:     PROTECTED PROCEDURE BOParaForm()
3180:         LOCAL loc_oAba, loc_cPrior
3181:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3182: 
3183:         loc_oAba.txt_4c_OS.Value        = THIS.this_oBusinessObject.this_nNumos
3184:         loc_oAba.txt_4c_CodCli.Value    = THIS.this_oBusinessObject.this_cCodClis
3185:         loc_oAba.txt_4c_Class.Value     = THIS.this_oBusinessObject.this_cClass
3186:         loc_oAba.txt_4c_Prazos.Value    = THIS.this_oBusinessObject.this_nPrazocls
3187:         loc_oAba.obj_4c_MemObs.Value    = THIS.this_oBusinessObject.this_cObss
3188:         loc_oAba.txt_4c_SubClass.Value  = THIS.this_oBusinessObject.this_cSubClass
3189:         loc_oAba.txt_4c_DtAbert.Value   = ConverterParaData(THIS.this_oBusinessObject.this_dDtAberts)
3190:         loc_oAba.txt_4c_HrAbert.Value   = THIS.this_oBusinessObject.this_cHrAberts
3191:         loc_oAba.txt_4c_Atend.Value     = THIS.this_oBusinessObject.this_cAtends

*-- Linhas 3219 a 3237:
3219:         ENDCASE
3220: 
3221:         *-- Campos de descricao: SigCdSos so guarda o codigo - recarregar
3222:         *-- a descricao via JOIN com a tabela de origem
3223:         THIS.CarregarDescricaoCliente(loc_oAba.txt_4c_CodCli.Value)
3224: 
3225:         loc_oAba.txt_4c_DPubl.Value    = THIS.ObterDescricaoPorCodigo("SigCdFpb", "Cods", loc_oAba.txt_4c_Publ.Value, "Descs")
3226:         loc_oAba.txt_4c_DDepEnv.Value  = THIS.ObterDescricaoPorCodigo("SigCdDpt", "Codigos", loc_oAba.txt_4c_DepEnv.Value, "Descricaos")
3227:         loc_oAba.txt_4c_DRespEnv.Value = THIS.ObterDescricaoPorCodigo("SigCdUsu", "Usuarios", loc_oAba.txt_4c_RespEnv.Value, "ncomps")
3228:         loc_oAba.txt_4c_DesDep.Value   = THIS.ObterDescricaoPorCodigo("SigCdDpt", "Codigos", loc_oAba.txt_4c_CodDep.Value, "Descricaos")
3229:         loc_oAba.txt_4c_NomGer.Value   = THIS.ObterDescricaoPorCodigo("SigCdCli", "Iclis", loc_oAba.txt_4c_CodGer.Value, "Rclis")
3230:         loc_oAba.txt_4c_NomVen.Value   = THIS.ObterDescricaoPorCodigo("SigCdCli", "Iclis", loc_oAba.txt_4c_CodVen.Value, "Rclis")
3231:         loc_oAba.txt_4c_DesProd.Value  = THIS.ObterDescricaoPorCodigo("SigCdPro", "CPros", loc_oAba.txt_4c_CodProd.Value, "DPros")
3232:         loc_oAba.txt_4c_DesCol.Value   = THIS.ObterDescricaoPorCodigo("SigCdCol", "colecoes", loc_oAba.txt_4c_CodCol.Value, "descs")
3233:         loc_oAba.txt_4c_Demp.Value     = THIS.ObterDescricaoPorCodigo("SigCdEmp", "Cemps", loc_oAba.txt_4c_Emp.Value, "Razas")
3234: 
3235:         *-- Aba Gerada (legado: PgGerada.Activate) - depende do numero do
3236:         *-- atendimento ja atribuido acima
3237:         THIS.CarregarGradeGerada()

*-- Linhas 3257 a 3280:
3257:                     USE IN cursor_4c_DescCliente
3258:                 ENDIF
3259: 
3260:                 loc_cSQL = "SELECT Rclis, Cpfs, Ddds, Tel1s, Tel2s FROM SigCdCli" + ;
3261:                     " WHERE Iclis = " + EscaparSQL(ALLTRIM(par_cCodigo))
3262:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescCliente")
3263: 
3264:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescCliente") AND RECCOUNT("cursor_4c_DescCliente") > 0
3265:                     SELECT cursor_4c_DescCliente
3266:                     loc_oAba.txt_4c_NomCli.Value = ALLTRIM(TratarNulo(Rclis, ""))
3267:                     loc_oAba.txt_4c_Cpf.Value    = ALLTRIM(TratarNulo(Cpfs,  ""))
3268:                     loc_oAba.txt_4c_Ddd.Value    = ALLTRIM(TratarNulo(Ddds,  ""))
3269:                     loc_oAba.txt_4c_Tel1.Value   = ALLTRIM(TratarNulo(Tel1s, ""))
3270:                     loc_oAba.txt_4c_Tel2.Value   = ALLTRIM(TratarNulo(Tel2s, ""))
3271:                 ENDIF
3272: 
3273:                 IF USED("cursor_4c_DescCliente")
3274:                     USE IN cursor_4c_DescCliente
3275:                 ENDIF
3276:             ENDIF
3277:         CATCH TO loException
3278:             MostrarErro("Erro ao carregar descri" + CHR(231) + CHR(227) + "o do cliente:" + CHR(13) + ;
3279:                 loException.Message, "Formsigatsac.CarregarDescricaoCliente")
3280:         ENDTRY

*-- Linhas 3296 a 3319:
3296:                     USE IN (loc_cCursor)
3297:                 ENDIF
3298: 
3299:                 loc_cSQL = "SELECT " + par_cCampoDesc + " FROM " + par_cTabela + ;
3300:                     " WHERE " + par_cCampoCod + " = " + EscaparSQL(ALLTRIM(par_cValor))
3301:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
3302: 
3303:                 IF loc_nResultado >= 0 AND USED(loc_cCursor) AND RECCOUNT(loc_cCursor) > 0
3304:                     SELECT (loc_cCursor)
3305:                     loc_cDescricao = ALLTRIM(TratarNulo(EVALUATE(par_cCampoDesc), ""))
3306:                 ENDIF
3307: 
3308:                 IF USED(loc_cCursor)
3309:                     USE IN (loc_cCursor)
3310:                 ENDIF
3311:             ENDIF
3312:         CATCH TO loException
3313:             MostrarErro("Erro ao obter descri" + CHR(231) + CHR(227) + "o (" + par_cTabela + "):" + CHR(13) + ;
3314:                 loException.Message, "Formsigatsac.ObterDescricaoPorCodigo")
3315:             loc_cDescricao = ""
3316:         ENDTRY
3317: 
3318:         RETURN loc_cDescricao
3319:     ENDPROC

*-- Linhas 3490 a 3514:
3490:     PROCEDURE Destroy()
3491:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
3492:             THIS.this_oBusinessObject = .NULL.
3493:         ENDIF
3494: 
3495:         IF USED("cursor_4c_Dados")
3496:             USE IN cursor_4c_Dados
3497:         ENDIF
3498: 
3499:         IF USED("cursor_4c_DescCliente")
3500:             USE IN cursor_4c_DescCliente
3501:         ENDIF
3502: 
3503:         IF USED("cursor_4c_Descricao")
3504:             USE IN cursor_4c_Descricao
3505:         ENDIF
3506: 
3507:         IF USED("cursor_4c_Gerada")
3508:             USE IN cursor_4c_Gerada
3509:         ENDIF
3510: 
3511:         DODEFAULT()
3512:     ENDPROC
3513: 
3514: ENDDEFINE


### BO (C:\4c\projeto\app\classes\sigatsacBO.prg):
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

