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

### FORM (C:\4c\projeto\app\forms\cadastros\Formsigatsac.prg) - TRECHOS RELEVANTES PARA PASS SQL (3598 linhas total):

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

*-- Linhas 384 a 469:
384:             .HighlightBackColor = RGB(255, 255, 255)
385:             .HighlightForeColor = RGB(15, 41, 104)
386:             .HighlightStyle     = 2
387:             .DeleteMark         = .F.
388:             .RecordMark         = .F.
389:             .RowHeight          = 16
390:             .ScrollBars         = 2
391:             .GridLines          = 3
392:             .Visible            = .T.
393:         ENDWITH
394: 
395:         THIS.TornarControlesVisiveis(loc_oPagina)
396:     ENDPROC
397: 
398:     *==========================================================================
399:     * CarregarLista - Carrega dados no grid da Page1 (grd_4c_Lista)
400:     * Colunas/legendas EXATAS do pColuna do Init legado (regra #35b)
401:     * OBRIGATORIO: ControlSource/Width/Headers APOS RecordSource (regras #2/#48)
402:     *==========================================================================
403:     PROCEDURE CarregarLista()
404:         LOCAL loc_lResultado, loc_oGrid
405:         loc_lResultado = .F.
406: 
407:         TRY
408:             IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
409:                 loc_lResultado = .T.
410:             ELSE
411:                 IF !THIS.this_oBusinessObject.Buscar("")
412:                     loc_lResultado = .F.
413:                 ELSE
414:                     loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
415: 
416:                     *-- RecordSource FORA do WITH, ANTES do ControlSource
417:                     loc_oGrid.ColumnCount  = 10
418:                     loc_oGrid.RecordSource = "cursor_4c_Dados"
419: 
420:                     loc_oGrid.Column1.ControlSource  = "cursor_4c_Dados.Numos"
421:                     loc_oGrid.Column2.ControlSource  = "cursor_4c_Dados.DtAberts"
422:                     loc_oGrid.Column3.ControlSource  = "cursor_4c_Dados.Cpfs"
423:                     loc_oGrid.Column4.ControlSource  = "cursor_4c_Dados.Rclis"
424:                     loc_oGrid.Column5.ControlSource  = "cursor_4c_Dados.Atends"
425:                     loc_oGrid.Column6.ControlSource  = "cursor_4c_Dados.CodDeps"
426:                     loc_oGrid.Column7.ControlSource  = "cursor_4c_Dados.Class"
427:                     loc_oGrid.Column8.ControlSource  = "cursor_4c_Dados.ChkOpe"
428:                     loc_oGrid.Column9.ControlSource  = "cursor_4c_Dados.Priors"
429:                     loc_oGrid.Column10.ControlSource = "cursor_4c_Dados.UltAtends"
430: 
431:                     loc_oGrid.Column1.Width  = 63
432:                     loc_oGrid.Column2.Width  = 75
433:                     loc_oGrid.Column3.Width  = 105
434:                     loc_oGrid.Column4.Width  = 200
435:                     loc_oGrid.Column5.Width  = 80
436:                     loc_oGrid.Column6.Width  = 80
437:                     loc_oGrid.Column7.Width  = 133
438:                     loc_oGrid.Column8.Width  = 30
439:                     loc_oGrid.Column9.Width  = 45
440:                     loc_oGrid.Column10.Width = 75
441: 
442:                     *-- Headers APOS RecordSource (RecordSource reseta captions)
443:                     loc_oGrid.Column1.Header1.Caption  = "Atendimento"
444:                     loc_oGrid.Column2.Header1.Caption  = "Abertura"
445:                     loc_oGrid.Column3.Header1.Caption  = "Cpf"
446:                     loc_oGrid.Column4.Header1.Caption  = "Nome"
447:                     loc_oGrid.Column5.Header1.Caption  = "Atendente"
448:                     loc_oGrid.Column6.Header1.Caption  = "Depto."
449:                     loc_oGrid.Column7.Header1.Caption  = "Classifica" + CHR(231) + CHR(227) + "o"
450:                     loc_oGrid.Column8.Header1.Caption  = "Op"
451:                     loc_oGrid.Column9.Header1.Caption  = "Prio."
452:                     loc_oGrid.Column10.Header1.Caption = "Ult. Atend."
453: 
454:                     GO TOP IN cursor_4c_Dados
455:                     loc_oGrid.Refresh()
456: 
457:                     loc_lResultado = .T.
458:                 ENDIF
459:             ENDIF
460: 
461:         CATCH TO loException
462:             MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
463:                 "Linha: " + TRANSFORM(loException.LineNo), ;
464:                 "Formsigatsac.CarregarLista")
465:             loc_lResultado = .F.
466:         ENDTRY
467: 
468:         RETURN loc_lResultado
469:     ENDPROC

*-- Linhas 1878 a 1919:
1878:     * leitura (legado: Grid1, top=8/left=193/width=491/height=419) com as
1879:     * movimentacoes geradas pelo atendimento, e o CommandGroup de 1 botao
1880:     * (cmdSubnivel/btnSubNivel, top=172/left=683/width=85/height=85) que
1881:     * abre o Acompanhamento Operacional (SigMvMvt) para a linha
1882:     * selecionada. ControlSource/Width/Header das colunas ficam para
1883:     * CarregarGradeGerada() - a cursor_4c_Gerada ainda nao existe aqui
1884:     * (regra #41: Column.ControlSource de cursor inexistente derruba o
1885:     * Init). CmdSubnivel nasce oculto - legado so mostra com Eof()=.F.
1886:     *==========================================================================
1887:     PROTECTED PROCEDURE ConfigurarPgPgGerada()
1888:         LOCAL loc_oAba
1889:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page4
1890: 
1891:         *-- Grid1 (legado: ColumnCount=5, ReadOnly=.T., RowHeight=16,
1892:         *-- ScrollBars=2, DeleteMark=.F., GridLineColor=238,238,238)
1893:         loc_oAba.AddObject("grd_4c_Dados", "Grid")
1894:         *-- ColumnCount FORA do WITH (Problema 36)
1895:         loc_oAba.grd_4c_Dados.ColumnCount = 5
1896:         WITH loc_oAba.grd_4c_Dados
1897:             .Top           = 8
1898:             .Left          = 193
1899:             .Width         = 491
1900:             .Height        = 419
1901:             .FontName      = "Tahoma"
1902:             .FontSize      = 8
1903:             .ReadOnly      = .T.
1904:             .DeleteMark    = .F.
1905:             .RowHeight     = 16
1906:             .ScrollBars    = 2
1907:             .GridLineColor = RGB(238, 238, 238)
1908:             .Visible       = .T.
1909:             .RecordMark   = .F.
1910:         ENDWITH
1911: 
1912:         *-- CommandGroup Subniveis (legado: AutoSize=.T. - no-op em
1913:         *-- CommandGroup, regra #31 - a geometria do botao INTERNO eh quem
1914:         *-- importa; BorderColor/SpecialEffect do grupo sao do dump)
1915:         loc_oAba.AddObject("obj_4c_CmdSubnivel", "CommandGroup")
1916:         WITH loc_oAba.obj_4c_CmdSubnivel
1917:             .ButtonCount   = 1
1918:             .Top           = 172
1919:             .Left          = 683

*-- Linhas 1949 a 2020:
1949: 
1950:     *==========================================================================
1951:     * CarregarGradeGerada - Popula a grade da aba Gerada (legado:
1952:     * PgGerada.Activate) com SigCdSLg LEFT JOIN SigMvCab filtrado pelo
1953:     * numero do atendimento (txt_4c_OS). obj_4c_CmdSubnivel so aparece
1954:     * com linhas (legado: Eof() -> CmdSubnivel.Visible = .F.).
1955:     * OBRIGATORIO: ControlSource/Width/Headers APOS RecordSource
1956:     * (regras #2/#48 - RecordSource reseta cabecalhos e larguras).
1957:     *==========================================================================
1958:     PROTECTED PROCEDURE CarregarGradeGerada()
1959:         LOCAL loc_oAbaDados, loc_oAbaGerada, loc_oGrid, loc_nNumos, loc_cSQL, loc_nResultado
1960: 
1961:         TRY
1962:             loc_oAbaDados  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
1963:             loc_oAbaGerada = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page4
1964:             loc_oGrid      = loc_oAbaGerada.grd_4c_Dados
1965:             loc_nNumos     = loc_oAbaDados.txt_4c_OS.Value
1966: 
1967:             IF USED("cursor_4c_Gerada")
1968:                 USE IN cursor_4c_Gerada
1969:             ENDIF
1970: 
1971:             loc_oGrid.RecordSource = ""
1972: 
1973:             IF VARTYPE(loc_nNumos) = "N" AND loc_nNumos > 0
1974:                 loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, b.Datas, b.Usuars" + ;
1975:                     " FROM SigCdSLg a" + ;
1976:                     " LEFT JOIN SigMvCab b ON a.Emps = b.Emps AND a.Dopes = b.Dopes AND a.Numes = b.Numes" + ;
1977:                     " WHERE a.NumOs = " + FormatarNumeroSQL(loc_nNumos, 0)
1978:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Gerada")
1979:             ELSE
1980:                 loc_nResultado = -1
1981:             ENDIF
1982: 
1983:             IF loc_nResultado >= 0 AND USED("cursor_4c_Gerada") AND RECCOUNT("cursor_4c_Gerada") > 0
1984:                 loc_oGrid.ColumnCount  = 5
1985:                 loc_oGrid.RecordSource = "cursor_4c_Gerada"
1986: 
1987:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Gerada.Emps"
1988:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Gerada.Dopes"
1989:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Gerada.Numes"
1990:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Gerada.Datas"
1991:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Gerada.Usuars"
1992: 
1993:                 loc_oGrid.Column1.Width = 31
1994:                 loc_oGrid.Column2.Width = 150
1995:                 loc_oGrid.Column3.Width = 52
1996:                 loc_oGrid.Column4.Width = 140
1997:                 loc_oGrid.Column5.Width = 80
1998: 
1999:                 loc_oGrid.Column1.Header1.Caption = "Emp"
2000:                 loc_oGrid.Column2.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
2001:                 loc_oGrid.Column3.Header1.Caption = "Numero"
2002:                 loc_oGrid.Column4.Header1.Caption = "Data"
2003:                 loc_oGrid.Column5.Header1.Caption = "Usu" + CHR(225) + "rio"
2004: 
2005:                 GO TOP IN cursor_4c_Gerada
2006:                 loc_oGrid.Refresh()
2007: 
2008:                 loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .T.
2009:             ELSE
2010:                 loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .F.
2011:             ENDIF
2012: 
2013:         CATCH TO loException
2014:             MostrarErro("Erro ao carregar grade de movimenta" + CHR(231) + CHR(245) + "es geradas:" + CHR(13) + ;
2015:                 loException.Message, "Formsigatsac.CarregarGradeGerada")
2016:             IF VARTYPE(loc_oAbaGerada) = "O"
2017:                 loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .F.
2018:             ENDIF
2019:         ENDTRY
2020:     ENDPROC

*-- Linhas 2055 a 2094:
2055:                 ENDIF
2056: 
2057:                 IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
2058:                     SELECT (loc_cCursor)
2059:                     IF VARTYPE(par_oTxtCod) = "O"
2060:                         par_oTxtCod.Value = ALLTRIM(EVALUATE(par_cCampoCod))
2061:                     ENDIF
2062:                     IF VARTYPE(par_oTxtDesc) = "O"
2063:                         par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCampoDesc))
2064:                     ENDIF
2065:                 ENDIF
2066: 
2067:                 loc_oBusca.Release()
2068:             ENDIF
2069: 
2070:             IF USED(loc_cCursor)
2071:                 USE IN (loc_cCursor)
2072:             ENDIF
2073:         ENDIF
2074:     ENDPROC
2075: 
2076:     *==========================================================================
2077:     * AbrirBuscaCliente - lookup de cliente (SigCdCli) por Codigo/Nome/CPF.
2078:     * Replica getCodCli/getNomCli/GetCpf.Valid (regra #49: fwbuscaext +
2079:     * fAcessoContas no legado); como o FormBuscaAuxiliar faz SELECT *, o
2080:     * cursor ja traz ddd/telefones/cpf do cliente encontrado.
2081:     *==========================================================================
2082:     PROTECTED PROCEDURE AbrirBuscaCliente(par_oTxtBusca, par_cCampoBusca)
2083:         LOCAL loc_oAba, loc_cValor, loc_cCursor, loc_oBusca
2084:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2085:         loc_cValor = ALLTRIM(par_oTxtBusca.Value)
2086: 
2087:         IF !EMPTY(loc_cValor)
2088:             loc_cCursor = "cursor_4c_BuscaCliente"
2089: 
2090:             IF USED(loc_cCursor)
2091:                 USE IN (loc_cCursor)
2092:             ENDIF
2093: 
2094:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;

*-- Linhas 2103 a 2478:
2103:                 ENDIF
2104: 
2105:                 IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
2106:                     SELECT (loc_cCursor)
2107:                     loc_oAba.txt_4c_CodCli.Value = ALLTRIM(TratarNulo(Iclis, ""))
2108:                     loc_oAba.txt_4c_NomCli.Value = ALLTRIM(TratarNulo(Rclis, ""))
2109:                     loc_oAba.txt_4c_Cpf.Value    = ALLTRIM(TratarNulo(Cpfs,  ""))
2110:                     loc_oAba.txt_4c_Ddd.Value    = ALLTRIM(TratarNulo(Ddds,  ""))
2111:                     loc_oAba.txt_4c_Tel1.Value   = ALLTRIM(TratarNulo(Tel1s, ""))
2112:                     loc_oAba.txt_4c_Tel2.Value   = ALLTRIM(TratarNulo(Tel2s, ""))
2113:                 ENDIF
2114: 
2115:                 loc_oBusca.Release()
2116:             ENDIF
2117: 
2118:             IF USED(loc_cCursor)
2119:                 USE IN (loc_cCursor)
2120:             ENDIF
2121:         ENDIF
2122:     ENDPROC
2123: 
2124:     *==========================================================================
2125:     * AbrirLookupClasse - Select Distinct Codigos,Descs,Prazos From SigCdSCl
2126:     * (getClass.Valid). Preenche Class e Prazos (regra #39: transcrever a
2127:     * query do legado literalmente).
2128:     *==========================================================================
2129:     PROTECTED PROCEDURE AbrirLookupClasse()
2130:         LOCAL loc_oAba, loc_cSQL, loc_nResultado, loc_oBusca
2131:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2132: 
2133:         IF USED("cursor_4c_BuscaClasse")
2134:             USE IN cursor_4c_BuscaClasse
2135:         ENDIF
2136: 
2137:         loc_cSQL = "SELECT DISTINCT Codigos, Descs, Prazos FROM SigCdSCl ORDER BY Codigos"
2138:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaClasse")
2139: 
2140:         IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaClasse") OR RECCOUNT("cursor_4c_BuscaClasse") = 0
2141:             MsgAviso("Nenhuma classifica" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel.")
2142:             IF USED("cursor_4c_BuscaClasse")
2143:                 USE IN cursor_4c_BuscaClasse
2144:             ENDIF
2145:         ELSE
2146:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2147:             IF VARTYPE(loc_oBusca) = "O"
2148:                 loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaClasse"
2149:                 loc_oBusca.this_cTitulo        = "Classifica" + CHR(231) + CHR(227) + "o"
2150:                 loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
2151:                 loc_oBusca.mAddColuna("Descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
2152:                 loc_oBusca.Show()
2153: 
2154:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaClasse")
2155:                     SELECT cursor_4c_BuscaClasse
2156:                     loc_oAba.txt_4c_Class.Value  = ALLTRIM(cursor_4c_BuscaClasse.Codigos)
2157:                     loc_oAba.txt_4c_Prazos.Value = TratarNulo(cursor_4c_BuscaClasse.Prazos, 0)
2158:                 ENDIF
2159: 
2160:                 loc_oBusca.Release()
2161:             ENDIF
2162: 
2163:             IF USED("cursor_4c_BuscaClasse")
2164:                 USE IN cursor_4c_BuscaClasse
2165:             ENDIF
2166:         ENDIF
2167:     ENDPROC
2168: 
2169:     *==========================================================================
2170:     * AbrirLookupSubClasse - Select cSubClas,Texto From SigCdSCl Where
2171:     * Codigos=<classe> And nChkFols=1 (GetSubClass.Valid). Exige classe
2172:     * preenchida (mesma dependencia do legado).
2173:     *==========================================================================
2174:     PROTECTED PROCEDURE AbrirLookupSubClasse()
2175:         LOCAL loc_oAba, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
2176:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2177:         loc_cClasse = ALLTRIM(loc_oAba.txt_4c_Class.Value)
2178: 
2179:         IF EMPTY(loc_cClasse)
2180:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar a Subclassifica" + CHR(231) + CHR(227) + "o.")
2181:         ELSE
2182:             IF USED("cursor_4c_BuscaSubClasse")
2183:                 USE IN cursor_4c_BuscaSubClasse
2184:             ENDIF
2185: 
2186:             loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
2187:                 " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
2188:                 " AND nChkFols = 1 ORDER BY cSubClas"
2189:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasse")
2190: 
2191:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasse") OR RECCOUNT("cursor_4c_BuscaSubClasse") = 0
2192:                 MsgAviso("Nenhuma subclassifica" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2193:                 IF USED("cursor_4c_BuscaSubClasse")
2194:                     USE IN cursor_4c_BuscaSubClasse
2195:                 ENDIF
2196:             ELSE
2197:                 IF RECCOUNT("cursor_4c_BuscaSubClasse") = 1
2198:                     SELECT cursor_4c_BuscaSubClasse
2199:                     loc_oAba.txt_4c_SubClass.Value = ALLTRIM(cursor_4c_BuscaSubClasse.cSubClas)
2200:                     USE IN cursor_4c_BuscaSubClasse
2201:                 ELSE
2202:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2203:                     IF VARTYPE(loc_oBusca) = "O"
2204:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasse"
2205:                         loc_oBusca.this_cTitulo        = "Subclassifica" + CHR(231) + CHR(227) + "o"
2206:                         loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
2207:                         loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
2208:                         loc_oBusca.Show()
2209: 
2210:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasse")
2211:                             SELECT cursor_4c_BuscaSubClasse
2212:                             loc_oAba.txt_4c_SubClass.Value = ALLTRIM(cursor_4c_BuscaSubClasse.cSubClas)
2213:                         ENDIF
2214: 
2215:                         loc_oBusca.Release()
2216:                     ENDIF
2217: 
2218:                     IF USED("cursor_4c_BuscaSubClasse")
2219:                         USE IN cursor_4c_BuscaSubClasse
2220:                     ENDIF
2221:                 ENDIF
2222:             ENDIF
2223:         ENDIF
2224:     ENDPROC
2225: 
2226:     *==========================================================================
2227:     * AbrirLookupDepartamento - Select a.CodDep, b.Descricaos From SigCdSDp a
2228:     * Inner Join SigCdDpt b On a.CodDep=b.Codigos Where a.Codigos=<classe>
2229:     * And a.cSubClas=<subclasse> (GetCodDep/GetDesDep.Valid). Exige classe
2230:     * e subclasse preenchidas.
2231:     *==========================================================================
2232:     PROTECTED PROCEDURE AbrirLookupDepartamento()
2233:         LOCAL loc_oAba, loc_cClasse, loc_cSubClasse, loc_cSQL, loc_nResultado, loc_oBusca
2234:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2235:         loc_cClasse    = ALLTRIM(loc_oAba.txt_4c_Class.Value)
2236:         loc_cSubClasse = ALLTRIM(loc_oAba.txt_4c_SubClass.Value)
2237: 
2238:         IF EMPTY(loc_cClasse) OR EMPTY(loc_cSubClasse)
2239:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o e a Subclassifica" + CHR(231) + CHR(227) + "o antes de selecionar o Departamento.")
2240:         ELSE
2241:             IF USED("cursor_4c_BuscaDep")
2242:                 USE IN cursor_4c_BuscaDep
2243:             ENDIF
2244: 
2245:             loc_cSQL = "SELECT a.CodDep, b.Descricaos FROM SigCdSDp a" + ;
2246:                 " INNER JOIN SigCdDpt b ON a.CodDep = b.Codigos" + ;
2247:                 " WHERE a.Codigos = " + EscaparSQL(loc_cClasse) + ;
2248:                 " AND a.cSubClas = " + EscaparSQL(loc_cSubClasse)
2249:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaDep")
2250: 
2251:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaDep") OR RECCOUNT("cursor_4c_BuscaDep") = 0
2252:                 MsgAviso("Nenhum departamento dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2253:                 IF USED("cursor_4c_BuscaDep")
2254:                     USE IN cursor_4c_BuscaDep
2255:                 ENDIF
2256:             ELSE
2257:                 IF RECCOUNT("cursor_4c_BuscaDep") = 1
2258:                     SELECT cursor_4c_BuscaDep
2259:                     loc_oAba.txt_4c_CodDep.Value = ALLTRIM(cursor_4c_BuscaDep.CodDep)
2260:                     loc_oAba.txt_4c_DesDep.Value = ALLTRIM(cursor_4c_BuscaDep.Descricaos)
2261:                     USE IN cursor_4c_BuscaDep
2262:                 ELSE
2263:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2264:                     IF VARTYPE(loc_oBusca) = "O"
2265:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaDep"
2266:                         loc_oBusca.this_cTitulo        = "Departamento"
2267:                         loc_oBusca.mAddColuna("CodDep",     "", "C" + CHR(243) + "digo")
2268:                         loc_oBusca.mAddColuna("Descricaos", "", "Descri" + CHR(231) + CHR(227) + "o")
2269:                         loc_oBusca.Show()
2270: 
2271:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDep")
2272:                             SELECT cursor_4c_BuscaDep
2273:                             loc_oAba.txt_4c_CodDep.Value = ALLTRIM(cursor_4c_BuscaDep.CodDep)
2274:                             loc_oAba.txt_4c_DesDep.Value = ALLTRIM(cursor_4c_BuscaDep.Descricaos)
2275:                         ENDIF
2276: 
2277:                         loc_oBusca.Release()
2278:                     ENDIF
2279: 
2280:                     IF USED("cursor_4c_BuscaDep")
2281:                         USE IN cursor_4c_BuscaDep
2282:                     ENDIF
2283:                 ENDIF
2284:             ENDIF
2285:         ENDIF
2286:     ENDPROC
2287: 
2288:     *==========================================================================
2289:     * AbrirLookupSubClasseEntrada - Select cSubClas,Texto From SigCdSCl Where
2290:     * Codigos=<classe> And nChkAbes=1 (GetSubClassE.Valid - "Motivo da
2291:     * Abertura"). Exige classe preenchida (mesma dependencia do legado).
2292:     *==========================================================================
2293:     PROTECTED PROCEDURE AbrirLookupSubClasseEntrada()
2294:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
2295:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2296:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2297:         loc_cClasse   = ALLTRIM(loc_oAbaDados.txt_4c_Class.Value)
2298: 
2299:         IF EMPTY(loc_cClasse)
2300:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar o Motivo da Abertura.")
2301:         ELSE
2302:             IF USED("cursor_4c_BuscaSubClasseE")
2303:                 USE IN cursor_4c_BuscaSubClasseE
2304:             ENDIF
2305: 
2306:             loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
2307:                 " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
2308:                 " AND nChkAbes = 1 ORDER BY cSubClas"
2309:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasseE")
2310: 
2311:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasseE") OR RECCOUNT("cursor_4c_BuscaSubClasseE") = 0
2312:                 MsgAviso("Nenhum motivo de abertura dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2313:                 IF USED("cursor_4c_BuscaSubClasseE")
2314:                     USE IN cursor_4c_BuscaSubClasseE
2315:                 ENDIF
2316:             ELSE
2317:                 IF RECCOUNT("cursor_4c_BuscaSubClasseE") = 1
2318:                     SELECT cursor_4c_BuscaSubClasseE
2319:                     loc_oAbaOper.txt_4c_SubClassE.Value = ALLTRIM(cursor_4c_BuscaSubClasseE.cSubClas)
2320:                     USE IN cursor_4c_BuscaSubClasseE
2321:                 ELSE
2322:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2323:                     IF VARTYPE(loc_oBusca) = "O"
2324:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasseE"
2325:                         loc_oBusca.this_cTitulo        = "Motivo da Abertura"
2326:                         loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
2327:                         loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
2328:                         loc_oBusca.Show()
2329: 
2330:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasseE")
2331:                             SELECT cursor_4c_BuscaSubClasseE
2332:                             loc_oAbaOper.txt_4c_SubClassE.Value = ALLTRIM(cursor_4c_BuscaSubClasseE.cSubClas)
2333:                         ENDIF
2334: 
2335:                         loc_oBusca.Release()
2336:                     ENDIF
2337: 
2338:                     IF USED("cursor_4c_BuscaSubClasseE")
2339:                         USE IN cursor_4c_BuscaSubClasseE
2340:                     ENDIF
2341:                 ENDIF
2342:             ENDIF
2343:         ENDIF
2344:     ENDPROC
2345: 
2346:     *==========================================================================
2347:     * AbrirLookupSubClasseSaida - Select cSubClas,Texto From SigCdSCl Where
2348:     * Codigos=<classe> And nChkPars=1 (GetSubClassS.Valid - "Parecer Final").
2349:     * Exige classe preenchida (mesma dependencia do legado).
2350:     *==========================================================================
2351:     PROTECTED PROCEDURE AbrirLookupSubClasseSaida()
2352:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
2353:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2354:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2355:         loc_cClasse   = ALLTRIM(loc_oAbaDados.txt_4c_Class.Value)
2356: 
2357:         IF EMPTY(loc_cClasse)
2358:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar o Parecer Final.")
2359:         ELSE
2360:             IF USED("cursor_4c_BuscaSubClasseS")
2361:                 USE IN cursor_4c_BuscaSubClasseS
2362:             ENDIF
2363: 
2364:             loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
2365:                 " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
2366:                 " AND nChkPars = 1 ORDER BY cSubClas"
2367:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasseS")
2368: 
2369:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasseS") OR RECCOUNT("cursor_4c_BuscaSubClasseS") = 0
2370:                 MsgAviso("Nenhum parecer final dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2371:                 IF USED("cursor_4c_BuscaSubClasseS")
2372:                     USE IN cursor_4c_BuscaSubClasseS
2373:                 ENDIF
2374:             ELSE
2375:                 IF RECCOUNT("cursor_4c_BuscaSubClasseS") = 1
2376:                     SELECT cursor_4c_BuscaSubClasseS
2377:                     loc_oAbaOper.txt_4c_SubClassS.Value = ALLTRIM(cursor_4c_BuscaSubClasseS.cSubClas)
2378:                     USE IN cursor_4c_BuscaSubClasseS
2379:                 ELSE
2380:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2381:                     IF VARTYPE(loc_oBusca) = "O"
2382:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasseS"
2383:                         loc_oBusca.this_cTitulo        = "Parecer Final"
2384:                         loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
2385:                         loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
2386:                         loc_oBusca.Show()
2387: 
2388:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasseS")
2389:                             SELECT cursor_4c_BuscaSubClasseS
2390:                             loc_oAbaOper.txt_4c_SubClassS.Value = ALLTRIM(cursor_4c_BuscaSubClasseS.cSubClas)
2391:                         ENDIF
2392: 
2393:                         loc_oBusca.Release()
2394:                     ENDIF
2395: 
2396:                     IF USED("cursor_4c_BuscaSubClasseS")
2397:                         USE IN cursor_4c_BuscaSubClasseS
2398:                     ENDIF
2399:                 ENDIF
2400:             ENDIF
2401:         ENDIF
2402:     ENDPROC
2403: 
2404:     *==========================================================================
2405:     * AbrirLookupOperacao - Select Dopes From SigCdSOp Where Codigos=<coddep>
2406:     * (GetDopes.Valid). Exige departamento preenchido (mesma dependencia do
2407:     * legado - "Departamento invalido!!!").
2408:     *==========================================================================
2409:     PROTECTED PROCEDURE AbrirLookupOperacao()
2410:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cCodDep, loc_cSQL, loc_nResultado, loc_oBusca
2411:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2412:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2413:         loc_cCodDep   = ALLTRIM(loc_oAbaDados.txt_4c_CodDep.Value)
2414: 
2415:         IF EMPTY(loc_cCodDep)
2416:             MsgAviso("Departamento inv" + CHR(225) + "lido !!!")
2417:         ELSE
2418:             IF USED("cursor_4c_BuscaOperacao")
2419:                 USE IN cursor_4c_BuscaOperacao
2420:             ENDIF
2421: 
2422:             loc_cSQL = "SELECT Dopes FROM SigCdSOp" + ;
2423:                 " WHERE Codigos = " + EscaparSQL(loc_cCodDep) + ;
2424:                 " ORDER BY Dopes"
2425:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaOperacao")
2426: 
2427:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaOperacao") OR RECCOUNT("cursor_4c_BuscaOperacao") = 0
2428:                 MsgAviso("Nenhuma opera" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel para este departamento.")
2429:                 IF USED("cursor_4c_BuscaOperacao")
2430:                     USE IN cursor_4c_BuscaOperacao
2431:                 ENDIF
2432:             ELSE
2433:                 IF RECCOUNT("cursor_4c_BuscaOperacao") = 1
2434:                     SELECT cursor_4c_BuscaOperacao
2435:                     loc_oAbaOper.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
2436:                     USE IN cursor_4c_BuscaOperacao
2437:                 ELSE
2438:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2439:                     IF VARTYPE(loc_oBusca) = "O"
2440:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaOperacao"
2441:                         loc_oBusca.this_cTitulo        = "Opera" + CHR(231) + CHR(227) + "o"
2442:                         loc_oBusca.mAddColuna("Dopes", "", "C" + CHR(243) + "digo")
2443:                         loc_oBusca.Show()
2444: 
2445:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaOperacao")
2446:                             SELECT cursor_4c_BuscaOperacao
2447:                             loc_oAbaOper.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
2448:                         ENDIF
2449: 
2450:                         loc_oBusca.Release()
2451:                     ENDIF
2452: 
2453:                     IF USED("cursor_4c_BuscaOperacao")
2454:                         USE IN cursor_4c_BuscaOperacao
2455:                     ENDIF
2456:                 ENDIF
2457:             ENDIF
2458:         ENDIF
2459:     ENDPROC
2460: 
2461:     *==========================================================================
2462:     * AbrirLookupNumeroTransacao - Select a.Emps,a.Dopes,a.Numes,a.Datas,
2463:     * a.Notas,b.Series,b.nFis,b.Emis From SigMvCab a Left Join SigMvNfi b On
2464:     * a.EmpDopNums=b.EmpDopNums Where a.Emps=<emp> And a.Dopes=<operacao> And
2465:     * (a.ContaOs=<conta> Or a.Contads=<conta>), com os filtros adicionais de
2466:     * ChkSubn/ChkPagos conforme nOPtBxas/nOPtPagos de SigCdSOp (GetNumes.Valid
2467:     * - regra #17: transcrever a formula/condicoes do legado literalmente).
2468:     * Preenche Numes + os 3 campos so-leitura (Serie/Nota/Data).
2469:     *==========================================================================
2470:     PROTECTED PROCEDURE AbrirLookupNumeroTransacao()
2471:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cCodDep, loc_cDopes, loc_cEmp, loc_cConta
2472:         LOCAL loc_cSQL, loc_nResultado, loc_oBusca, loc_cFiltroBxa, loc_cFiltroPag
2473:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2474:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2475:         loc_cCodDep   = ALLTRIM(loc_oAbaDados.txt_4c_CodDep.Value)
2476:         loc_cDopes    = ALLTRIM(loc_oAbaOper.txt_4c_Dopes.Value)
2477:         loc_cEmp      = ALLTRIM(loc_oAbaDados.txt_4c_Emp.Value)
2478:         loc_cConta    = ALLTRIM(loc_oAbaDados.txt_4c_CodCli.Value)

*-- Linhas 2490 a 2510:
2490:                         USE IN cursor_4c_BuscaSOpNum
2491:                     ENDIF
2492: 
2493:                     loc_cSQL = "SELECT * FROM SigCdSOp WHERE Codigos = " + EscaparSQL(loc_cCodDep) + ;
2494:                         " AND Dopes = " + EscaparSQL(loc_cDopes)
2495:                     SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSOpNum")
2496: 
2497:                     IF !USED("cursor_4c_BuscaSOpNum") OR RECCOUNT("cursor_4c_BuscaSOpNum") = 0
2498:                         MsgAviso("Opera" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida !!!")
2499:                         IF USED("cursor_4c_BuscaSOpNum")
2500:                             USE IN cursor_4c_BuscaSOpNum
2501:                         ENDIF
2502:                     ELSE
2503:                         loc_cFiltroBxa = ""
2504:                         DO CASE
2505:                             CASE cursor_4c_BuscaSOpNum.nOPtBxas = 1
2506:                                 loc_cFiltroBxa = " AND a.ChkSubn = 1"
2507:                             CASE cursor_4c_BuscaSOpNum.nOPtBxas = 2
2508:                                 loc_cFiltroBxa = " AND a.ChkSubn = 0"
2509:                         ENDCASE
2510: 

*-- Linhas 2522 a 2574:
2522:                             USE IN cursor_4c_BuscaNumes
2523:                         ENDIF
2524: 
2525:                         loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Datas, a.Notas, b.Series, b.nFis, b.Emis" + ;
2526:                             " FROM SigMvCab a LEFT JOIN SigMvNfi b ON a.EmpDopNums = b.EmpDopNums" + ;
2527:                             " WHERE a.Emps = " + EscaparSQL(loc_cEmp) + ;
2528:                             " AND a.Dopes = " + EscaparSQL(loc_cDopes) + ;
2529:                             " AND (a.ContaOs = " + EscaparSQL(loc_cConta) + ;
2530:                             " OR a.Contads = " + EscaparSQL(loc_cConta) + ")" + ;
2531:                             loc_cFiltroBxa + loc_cFiltroPag + ;
2532:                             " ORDER BY a.Numes"
2533:                         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaNumes")
2534: 
2535:                         IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaNumes") OR RECCOUNT("cursor_4c_BuscaNumes") = 0
2536:                             MsgAviso("Nenhuma transa" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel.")
2537:                             IF USED("cursor_4c_BuscaNumes")
2538:                                 USE IN cursor_4c_BuscaNumes
2539:                             ENDIF
2540:                         ELSE
2541:                             IF RECCOUNT("cursor_4c_BuscaNumes") = 1
2542:                                 SELECT cursor_4c_BuscaNumes
2543:                                 loc_oAbaOper.txt_4c_Numes.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Numes, ""))
2544:                                 loc_oAbaOper.txt_4c_Nota.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.nFis,  ""))
2545:                                 loc_oAbaOper.txt_4c_Serie.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Series, ""))
2546:                                 loc_oAbaOper.txt_4c_Data.Value  = IIF(ISNULL(cursor_4c_BuscaNumes.Emis), "", DTOC(cursor_4c_BuscaNumes.Emis))
2547:                                 USE IN cursor_4c_BuscaNumes
2548:                             ELSE
2549:                                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2550:                                 IF VARTYPE(loc_oBusca) = "O"
2551:                                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaNumes"
2552:                                     loc_oBusca.this_cTitulo        = "Transa" + CHR(231) + CHR(245) + "es"
2553:                                     loc_oBusca.mAddColuna("Numes", "", "C" + CHR(243) + "digo")
2554:                                     loc_oBusca.mAddColuna("Datas", "", "Data")
2555:                                     loc_oBusca.mAddColuna("Notas", "", "Docto")
2556:                                     loc_oBusca.Show()
2557: 
2558:                                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaNumes")
2559:                                         SELECT cursor_4c_BuscaNumes
2560:                                         loc_oAbaOper.txt_4c_Numes.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Numes, ""))
2561:                                         loc_oAbaOper.txt_4c_Nota.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.nFis,  ""))
2562:                                         loc_oAbaOper.txt_4c_Serie.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Series, ""))
2563:                                         loc_oAbaOper.txt_4c_Data.Value  = IIF(ISNULL(cursor_4c_BuscaNumes.Emis), "", DTOC(cursor_4c_BuscaNumes.Emis))
2564:                                     ENDIF
2565: 
2566:                                     loc_oBusca.Release()
2567:                                 ENDIF
2568: 
2569:                                 IF USED("cursor_4c_BuscaNumes")
2570:                                     USE IN cursor_4c_BuscaNumes
2571:                                 ENDIF
2572:                             ENDIF
2573:                         ENDIF
2574:                     ENDIF

*-- Linhas 2935 a 2959:
2935:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2936:     *==========================================================================
2937:     PROCEDURE BtnSubnivelClick()
2938:         LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_oForm
2939: 
2940:         IF USED("cursor_4c_Gerada") AND !EOF("cursor_4c_Gerada")
2941:             SELECT cursor_4c_Gerada
2942:             loc_cEmps  = ALLTRIM(cursor_4c_Gerada.Emps)
2943:             loc_cDopes = ALLTRIM(cursor_4c_Gerada.Dopes)
2944:             loc_nNumes = cursor_4c_Gerada.Numes
2945: 
2946:             TRY
2947:                 loc_oForm = CREATEOBJECT("FormSIGMVMVT", .F., loc_cEmps, loc_cDopes, loc_nNumes)
2948:                 IF VARTYPE(loc_oForm) = "O"
2949:                     loc_oForm.Show()
2950:                 ENDIF
2951:             CATCH TO loException
2952:                 MostrarErro("Erro ao abrir o Acompanhamento Operacional:" + CHR(13) + ;
2953:                     loException.Message, "Formsigatsac.BtnSubnivelClick")
2954:             ENDTRY
2955:         ENDIF
2956:     ENDPROC
2957: 
2958:     *==========================================================================
2959:     * BtnIncluirClick - Prepara BO/Form para INCLUSAO e vai para a Page2

*-- Linhas 2968 a 3052:
2968:         THIS.AlternarPagina(2)
2969:     ENDPROC
2970: 
2971:     *==========================================================================
2972:     * BtnVisualizarClick - Carrega o atendimento selecionado na grade em
2973:     * modo somente leitura (coluna Numos de cursor_4c_Dados eh a chave)
2974:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2975:     *==========================================================================
2976:     PROCEDURE BtnVisualizarClick()
2977:         LOCAL loc_nNumos
2978:         loc_nNumos = 0
2979: 
2980:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
2981:             SELECT cursor_4c_Dados
2982:             loc_nNumos = cursor_4c_Dados.Numos
2983:         ENDIF
2984: 
2985:         IF loc_nNumos = 0
2986:             MsgAviso("Selecione um atendimento para visualizar.")
2987:         ELSE
2988:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
2989:                 THIS.this_cModoAtual = "VISUALIZAR"
2990:                 THIS.BOParaForm()
2991:                 THIS.HabilitarCampos(.F.)
2992:                 THIS.AjustarBotoesPorModo()
2993:                 THIS.AlternarPagina(2)
2994:             ENDIF
2995:         ENDIF
2996:     ENDPROC
2997: 
2998:     *==========================================================================
2999:     * BtnAlterarClick - Carrega o atendimento selecionado na grade para
3000:     * edicao (coluna Numos de cursor_4c_Dados eh a chave)
3001:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3002:     *==========================================================================
3003:     PROCEDURE BtnAlterarClick()
3004:         LOCAL loc_nNumos
3005:         loc_nNumos = 0
3006: 
3007:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
3008:             SELECT cursor_4c_Dados
3009:             loc_nNumos = cursor_4c_Dados.Numos
3010:         ENDIF
3011: 
3012:         IF loc_nNumos = 0
3013:             MsgAviso("Selecione um atendimento para alterar.")
3014:         ELSE
3015:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
3016:                 THIS.this_oBusinessObject.EditarRegistro()
3017:                 THIS.this_cModoAtual = "ALTERAR"
3018:                 THIS.BOParaForm()
3019:                 THIS.HabilitarCampos(.T.)
3020:                 THIS.AjustarBotoesPorModo()
3021:                 THIS.AlternarPagina(2)
3022:             ENDIF
3023:         ENDIF
3024:     ENDPROC
3025: 
3026:     *==========================================================================
3027:     * BtnExcluirClick - Exclui o atendimento selecionado na grade, com
3028:     * confirmacao previa (coluna Numos de cursor_4c_Dados eh a chave)
3029:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3030:     *==========================================================================
3031:     PROCEDURE BtnExcluirClick()
3032:         LOCAL loc_nNumos
3033:         loc_nNumos = 0
3034: 
3035:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
3036:             SELECT cursor_4c_Dados
3037:             loc_nNumos = cursor_4c_Dados.Numos
3038:         ENDIF
3039: 
3040:         IF loc_nNumos = 0
3041:             MsgAviso("Selecione um atendimento para excluir.")
3042:         ELSE
3043:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
3044:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do atendimento [" + ;
3045:                         TRANSFORM(loc_nNumos) + "]?", "Confirmar Exclus" + CHR(227) + "o")
3046:                     IF THIS.this_oBusinessObject.Excluir()
3047:                         MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
3048:                         THIS.CarregarLista()
3049:                     ENDIF
3050:                 ENDIF
3051:             ENDIF
3052:         ENDIF

*-- Linhas 3097 a 3118:
3097:                     USE IN cursor_4c_BuscaOS
3098:                 ENDIF
3099: 
3100:                 loc_cSQL = "SELECT TOP 1 Numos FROM SigCdSos" + ;
3101:                     " WHERE CodClis = " + EscaparSQL(loc_cCodCli) + ;
3102:                     " ORDER BY Numos DESC"
3103:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaOS")
3104: 
3105:                 IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaOS") AND RECCOUNT("cursor_4c_BuscaOS") > 0
3106:                     loc_nNumos = cursor_4c_BuscaOS.Numos
3107:                 ELSE
3108:                     loc_nNumos = 0
3109:                 ENDIF
3110: 
3111:                 IF USED("cursor_4c_BuscaOS")
3112:                     USE IN cursor_4c_BuscaOS
3113:                 ENDIF
3114:             ENDIF
3115: 
3116:             IF VARTYPE(loc_nNumos) != "N" OR loc_nNumos = 0
3117:                 MsgAviso("Informe o n" + CHR(250) + "mero do atendimento ou o c" + CHR(243) + ;
3118:                     "digo do cliente para procurar.")

*-- Linhas 3254 a 3272:
3254:     * BOParaForm - Transfere dados do BO para a aba Dados (Page2.pgf_4c_1.
3255:     * Page1) apos CarregarPorCodigo. Campos que SigCdSos nao guarda (nome/
3256:     * cpf/telefone do cliente, descricoes de depto/produto/etc.) sao
3257:     * re-obtidos aqui por JOIN, pois vem de outras tabelas (regra PILAR 2:
3258:     * SigCdSos so tem o codigo).
3259:     *==========================================================================
3260:     PROTECTED PROCEDURE BOParaForm()
3261:         LOCAL loc_oAba, loc_cPrior
3262:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3263: 
3264:         loc_oAba.txt_4c_OS.Value        = THIS.this_oBusinessObject.this_nNumos
3265:         loc_oAba.txt_4c_CodCli.Value    = THIS.this_oBusinessObject.this_cCodClis
3266:         loc_oAba.txt_4c_Class.Value     = THIS.this_oBusinessObject.this_cClass
3267:         loc_oAba.txt_4c_Prazos.Value    = THIS.this_oBusinessObject.this_nPrazocls
3268:         loc_oAba.obj_4c_MemObs.Value    = THIS.this_oBusinessObject.this_cObss
3269:         loc_oAba.txt_4c_SubClass.Value  = THIS.this_oBusinessObject.this_cSubClass
3270:         loc_oAba.txt_4c_DtAbert.Value   = ConverterParaData(THIS.this_oBusinessObject.this_dDtAberts)
3271:         loc_oAba.txt_4c_HrAbert.Value   = THIS.this_oBusinessObject.this_cHrAberts
3272:         loc_oAba.txt_4c_Atend.Value     = THIS.this_oBusinessObject.this_cAtends

*-- Linhas 3300 a 3318:
3300:         ENDCASE
3301: 
3302:         *-- Campos de descricao: SigCdSos so guarda o codigo - recarregar
3303:         *-- a descricao via JOIN com a tabela de origem
3304:         THIS.CarregarDescricaoCliente(loc_oAba.txt_4c_CodCli.Value)
3305: 
3306:         loc_oAba.txt_4c_DPubl.Value    = THIS.ObterDescricaoPorCodigo("SigCdFpb", "Cods", loc_oAba.txt_4c_Publ.Value, "Descs")
3307:         loc_oAba.txt_4c_DDepEnv.Value  = THIS.ObterDescricaoPorCodigo("SigCdDpt", "Codigos", loc_oAba.txt_4c_DepEnv.Value, "Descricaos")
3308:         loc_oAba.txt_4c_DRespEnv.Value = THIS.ObterDescricaoPorCodigo("SigCdUsu", "Usuarios", loc_oAba.txt_4c_RespEnv.Value, "ncomps")
3309:         loc_oAba.txt_4c_DesDep.Value   = THIS.ObterDescricaoPorCodigo("SigCdDpt", "Codigos", loc_oAba.txt_4c_CodDep.Value, "Descricaos")
3310:         loc_oAba.txt_4c_NomGer.Value   = THIS.ObterDescricaoPorCodigo("SigCdCli", "Iclis", loc_oAba.txt_4c_CodGer.Value, "Rclis")
3311:         loc_oAba.txt_4c_NomVen.Value   = THIS.ObterDescricaoPorCodigo("SigCdCli", "Iclis", loc_oAba.txt_4c_CodVen.Value, "Rclis")
3312:         loc_oAba.txt_4c_DesProd.Value  = THIS.ObterDescricaoPorCodigo("SigCdPro", "CPros", loc_oAba.txt_4c_CodProd.Value, "DPros")
3313:         loc_oAba.txt_4c_DesCol.Value   = THIS.ObterDescricaoPorCodigo("SigCdCol", "colecoes", loc_oAba.txt_4c_CodCol.Value, "descs")
3314:         loc_oAba.txt_4c_Demp.Value     = THIS.ObterDescricaoPorCodigo("SigCdEmp", "Cemps", loc_oAba.txt_4c_Emp.Value, "Razas")
3315: 
3316:         *-- Aba Gerada (legado: PgGerada.Activate) - depende do numero do
3317:         *-- atendimento ja atribuido acima
3318:         THIS.CarregarGradeGerada()

*-- Linhas 3338 a 3361:
3338:                     USE IN cursor_4c_DescCliente
3339:                 ENDIF
3340: 
3341:                 loc_cSQL = "SELECT Rclis, Cpfs, Ddds, Tel1s, Tel2s FROM SigCdCli" + ;
3342:                     " WHERE Iclis = " + EscaparSQL(ALLTRIM(par_cCodigo))
3343:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescCliente")
3344: 
3345:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescCliente") AND RECCOUNT("cursor_4c_DescCliente") > 0
3346:                     SELECT cursor_4c_DescCliente
3347:                     loc_oAba.txt_4c_NomCli.Value = ALLTRIM(TratarNulo(Rclis, ""))
3348:                     loc_oAba.txt_4c_Cpf.Value    = ALLTRIM(TratarNulo(Cpfs,  ""))
3349:                     loc_oAba.txt_4c_Ddd.Value    = ALLTRIM(TratarNulo(Ddds,  ""))
3350:                     loc_oAba.txt_4c_Tel1.Value   = ALLTRIM(TratarNulo(Tel1s, ""))
3351:                     loc_oAba.txt_4c_Tel2.Value   = ALLTRIM(TratarNulo(Tel2s, ""))
3352:                 ENDIF
3353: 
3354:                 IF USED("cursor_4c_DescCliente")
3355:                     USE IN cursor_4c_DescCliente
3356:                 ENDIF
3357:             ENDIF
3358:         CATCH TO loException
3359:             MostrarErro("Erro ao carregar descri" + CHR(231) + CHR(227) + "o do cliente:" + CHR(13) + ;
3360:                 loException.Message, "Formsigatsac.CarregarDescricaoCliente")
3361:         ENDTRY

*-- Linhas 3377 a 3400:
3377:                     USE IN (loc_cCursor)
3378:                 ENDIF
3379: 
3380:                 loc_cSQL = "SELECT " + par_cCampoDesc + " FROM " + par_cTabela + ;
3381:                     " WHERE " + par_cCampoCod + " = " + EscaparSQL(ALLTRIM(par_cValor))
3382:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
3383: 
3384:                 IF loc_nResultado >= 0 AND USED(loc_cCursor) AND RECCOUNT(loc_cCursor) > 0
3385:                     SELECT (loc_cCursor)
3386:                     loc_cDescricao = ALLTRIM(TratarNulo(EVALUATE(par_cCampoDesc), ""))
3387:                 ENDIF
3388: 
3389:                 IF USED(loc_cCursor)
3390:                     USE IN (loc_cCursor)
3391:                 ENDIF
3392:             ENDIF
3393:         CATCH TO loException
3394:             MostrarErro("Erro ao obter descri" + CHR(231) + CHR(227) + "o (" + par_cTabela + "):" + CHR(13) + ;
3395:                 loException.Message, "Formsigatsac.ObterDescricaoPorCodigo")
3396:             loc_cDescricao = ""
3397:         ENDTRY
3398: 
3399:         RETURN loc_cDescricao
3400:     ENDPROC

*-- Linhas 3574 a 3598:
3574:     PROCEDURE Destroy()
3575:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
3576:             THIS.this_oBusinessObject = .NULL.
3577:         ENDIF
3578: 
3579:         IF USED("cursor_4c_Dados")
3580:             USE IN cursor_4c_Dados
3581:         ENDIF
3582: 
3583:         IF USED("cursor_4c_DescCliente")
3584:             USE IN cursor_4c_DescCliente
3585:         ENDIF
3586: 
3587:         IF USED("cursor_4c_Descricao")
3588:             USE IN cursor_4c_Descricao
3589:         ENDIF
3590: 
3591:         IF USED("cursor_4c_Gerada")
3592:             USE IN cursor_4c_Gerada
3593:         ENDIF
3594: 
3595:         DODEFAULT()
3596:     ENDPROC
3597: 
3598: ENDDEFINE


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

