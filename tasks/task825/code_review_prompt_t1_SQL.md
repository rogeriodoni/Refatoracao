# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (5)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIDCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: PCDELTP, CNIDENTS, CSTATUS, IMPS, CCOMPROVS, LNCONTAQTDVIA, CIDENTS, PAFECFS, CNDTTRANSI, CTIPOS, CHEADERS, COPIAS, CEMPS, TPLECHQS, BOMPARA, CMODELOS, IMPMFDS, DATAS, TIPOS, SERIFAB, INDRED2
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CRSIGFIF' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: PCDELTP, CNIDENTS, CSTATUS, IMPS, CCOMPROVS, LNCONTAQTDVIA, CIDENTS, PAFECFS, CNDTTRANSI, CTIPOS, CHEADERS, COPIAS, CEMPS, TPLECHQS, BOMPARA, CMODELOS, IMPMFDS, DATAS, TIPOS, SERIFAB, INDRED2
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIMPFABS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: PCDELTP, CNIDENTS, CSTATUS, IMPS, CCOMPROVS, LNCONTAQTDVIA, CIDENTS, PAFECFS, CNDTTRANSI, CTIPOS, CHEADERS, COPIAS, CEMPS, TPLECHQS, BOMPARA, CMODELOS, IMPMFDS, DATAS, TIPOS, SERIFAB, INDRED2
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'PORTAS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: PCDELTP, CNIDENTS, CSTATUS, IMPS, CCOMPROVS, LNCONTAQTDVIA, CIDENTS, PAFECFS, CNDTTRANSI, CTIPOS, CHEADERS, COPIAS, CEMPS, TPLECHQS, BOMPARA, CMODELOS, IMPMFDS, DATAS, TIPOS, SERIFAB, INDRED2
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'VALUE' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: PCDELTP, CNIDENTS, CSTATUS, IMPS, CCOMPROVS, LNCONTAQTDVIA, CIDENTS, PAFECFS, CNDTTRANSI, CTIPOS, CHEADERS, COPIAS, CEMPS, TPLECHQS, BOMPARA, CMODELOS, IMPMFDS, DATAS, TIPOS, SERIFAB, INDRED2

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
  ControlSource = "crSigFiRod.rodape1"
  ControlSource = "crSigFiRod.rodape2"
  ControlSource = "crSigFiRod.rodape3"
  ControlSource = "crSigFiRod.rodape4"
  ControlSource = "crSigFiRod.rodape5"
  ControlSource = "crSigFiRod.rodape6"
  ControlSource = "crSigFiRod.rodape7"
  ControlSource = "crSigFiRod.rodape8"
  DeleteMark = .F.
  Column2.ControlSource = ""
  Column3.ControlSource = ""
  Column4.ControlSource = ""
PROCEDURE deletesigtef
=seek('R'+SPACE(3)+SPACE(20)+pcIdent,'SigTef','Ident')
Select SigTef
	Delete in SigTef
	Select CrTefImp
	DELETE all for cnIdents = pcIdent And !IsEmpty(pcIdent)
PROCEDURE deletetef
=seek('R'+_empr+Thisform.cOperacao+pcIdent,'SigTef','Ident')
Select SigTef
	Delete in SigTef
	Delete For Empty(cIdents) In SigTef
Select SigTef
count For ! Deleted() to lnQtdTef
		SqlCanTef = [Update SigFiTef Set cStatus = 'CNC' Where cnIdents = ']+SigTef.cnIdents+[']
		ThisForm.poDatamgr.SqlExecute(SqlCanTef)
		Select SigTef
		Delete
			Select SigTef
					ThisForm.poDatamgr.SqlExecute([Select * From SigFiNfs Where Imps = ']+CrSigFiFis.Imps+[' And cComprovs = ']+SigTef.cCupomnvs+['],'crTmpNFis')
					SqlCanTef = [Update SigFiTef Set cStatus = 'CNC' Where cnIdents = ']+SigTef.cnIdents+[']
					ThisForm.poDatamgr.SqlExecute(SqlCanTef)
						Select CrTefImp
						Delete all 
						Select CrTefResp
						Delete All
						Append From &lcarquivo. SDF
								Select CrTefResp
										Select CrTefResp
										Insert into CrTefImp from Memvar
										Select CrTefResp
									Select crTefImp
									Delete
				Select SigTef
				Delete
			Select SigTef
			Select SigTef
				SqlCanTef = [Update SigFiTef Set cStatus = 'CNC' Where cnIdents = ']+SigTef.cnIdents+[']
				ThisForm.poDatamgr.SqlExecute(SqlCanTef)
				Select SigTef
				Delete
Select CrTefImp
	Thisform.DeleteTef(crSigFiTef.cnIdents)
		lcSql = [Select * From SigFiTef Where cIdents = ']+lcident+[']
		=Thisform.Podatamgr.Sqlexecute(lcsql,'CrSigFiTef')
		Thisform.DeleteTef(crSigFiTef.cnIdents)
Select crSigFiFis
		Select cbSigFiMpf
Select crSigFiFis
		Select CrTefImp
			Thisform.DeleteTef(crSigFiTef.cnIdents)
						Thisform.DeleteTef(crSigFiTef.cnIdents)
				Thisform.DeleteTef(crSigFiTef.cnIdents)
Select crSigFiFis
PROCEDURE insertsigtef
=seek('R'+SPACE(20)+SPACE(20)+pcIdent,'SigTef','Ident')
Select SigTef
	Select SigTef
	vSql=[Select Distinct a.Cemps, a.cDopes, a.cncupoms, a.cnIdents, a.cCupomNvs, a.cNnsus, a.cNValors, ]+;
	     [From SigFiTef a ]+;
	.SqlExecute(vSql,"Selecao")
Select Selecao
	Select Transacao
Select Transacao
	.Column1.ControlSource     = 'Transacao.cnValors'
	.Column2.ControlSource     = 'Transacao.cnmredes'
	.Column3.ControlSource     = 'Transacao.ctptrans'
	.Column4.ControlSource     = 'Transacao.cnnsus'
	.Column5.ControlSource     = 'Transacao.cnautoriza'
	.Column6.ControlSource     = 'Transacao.cqtdparcs'
	.Column7.ControlSource     = 'Transacao.CnDtTrans'
	.Column8.ControlSource     = 'Transacao.CnHrTrans'
	.Column9.ControlSource     = 'Transacao.CnBandeira'
	.Column10.ControlSource     = 'Transacao.cCupomnvs'
	.Column11.ControlSource     = 'Transacao.CnCupoms'
	.Column12.ControlSource     = 'Transacao.cDopes'
		.SqlExecute([Select ncchequeps,Sistef,NumIps From SigCdPam],"crSigCdPam")
		.SqlExecute([Select VerSitefs, PafEcfs From SigCdPac],"crSigCdPac")
		.SqlExecute([Select Count(*) As Qtds from SigFiRx Where Copias = 0],'csSigFiRx')
		.SqlExecute([Select estas From SigCdemp where cemps = ']+_empr+['],"crEmp")
	Select csSigFiRX
SELECT crSigFiRod
			Select CrCfComItc
			Select CrCfComItc
		m.lnErro1 = Iif(.poDataMgr.UpDate('crSigFiRod'),1,-1)
	Select crSigFiMpf
lcQuery = [Select a.Estas, b.nCotepe52s, a.pplinha1s From SigCdEmp a Inner Join SigCdUfs b on a.Estas = b.estados Where cEmps = '] + _empr + [']
ThisForm.podatamgr.SqlExecute(lcQuery, [crTmpEmp])
		Select crSigFiMpf
		lcQuery = [Select * From SigFiMpM Where cModelos = '] + crSigFiMpF.cModelos + [']
		ThisForm.poDatamgr.SqlExecute(lcQuery, [crTmpImpM])
	Select crSigFiFis
			lcSqlRelX = [Select * From SigFiRX Where Datas Like ']+lcDate+[%' And ]+;
			ThisForm.poDatamgr.SqlExecute(lcSqlRelX,'vrSigFiRx')
			Select vrSigFiRx
			lcSqlRelX = [Select top 1 dtredzs From SigFiRX Where Datas Like ']+lcDate+[%' And ]+;
			ThisForm.poDatamgr.SqlExecute(lcSqlRelX,'vrSigFiRx')
		.SqlExecute([Select * from SigFiRx Where Copias = 0],'csSigFiRx')
	Select csSigFiRX
Select crSigFiFis
Select crSigFiFis
Select * From crSigSyCom Where Tipos = 'Gaveta Serial' Into Cursor CfComGVTS
Select CfComGVTS
	Select crSigFiFis
Select * From crSigSyCom Where Tipos = 'Leitora Cheques' Into Cursor CrCfcomItc
Select CrCfComItc
Select crSigFiFis
	Select crSigFiFis
	ThisForm.poDatamgr.SqlExecute([Select * From SigFiNal Where Imps = ']+CrSigFiFis.Imps+[' order by Ordems],"crSigFiNal")
	Select crSigFiNal
Select * From crSigSyCom Where Tipos = 'Leitora Cheques' Into Cursor CrCfcomItc
Select CrCfComItc
	Select crSigCdPam
		SELECT crSigFiMpF
Select SigTef
count For ! Deleted() to lnQtdTef
SELECT * from crSigFiTef into cursor crTefAux 
			ThisForm.DeleteSigTef(crTefAux.cnIdents,lcTipo)
				ThisForm.DeleteSigTef(crTefAux.cnIdents,lcTipo)

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\Formsigmefis.prg) - TRECHOS RELEVANTES PARA PASS SQL (2652 linhas total):

*-- Linhas 74 a 92:
74: *     InicializarForm - no legado "Thisform.HabilitaBotao" e a ultima linha do
75: *     Init, depois do DoDefault, e rodando antes de TornarControlesVisiveis o
76: *     "Visible = .T." em massa apagava as decisoes dele.
77: *  3. sigmefisBO.CarregarParametros reproduz os quatro SqlExecute do Init
78: *     legado (SigCdPam/SigCdPac/SigFiRx/SigCdEmp). As propriedades existiam
79: *     DECLARADAS e nunca eram escritas: PafEcfs valia sempre 0 e metade das
80: *     regras de acesso ficava invertida, sem erro nenhum.
81: *  4. fLerFiscal() - que NAO e hardware, le o SetFiscal.Ini local - virou
82: *     sigmefisBO.CarregarConfiguracaoFiscal, tirando os sete
83: *     "File 'flerfiscal.prg' does not exist" de runtime (regra #13).
84: *  5. sigmefisBO.IdentificarImpressora passou a ser a fonte unica da consulta
85: *     a SigFiMpF (antes duplicada em CmdTransacaoClick).
86: *  6. Guards de ambiente: alias local SigTef ausente passou a avisar em vez de
87: *     estourar Program Error cru, e AbrirFormMigrado ganhou GarantirClasse
88: *     (classe em VARIAVEL nao entra no indice de carga sob demanda).
89: *  7. Integracao: Movimentos > "Administracao da Impressora Fiscal" no
90: *     menu.prg (BAR 183 de popMovimentos) + AbrirFormsigmefis.
91: *==============================================================================
92: DEFINE CLASS Formsigmefis AS FormBase

*-- Linhas 147 a 165:
147:                 *-- tem como rodar).
148:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
149:                     IF TYPE("gb_4c_ModoTeste") != "L" OR !gb_4c_ModoTeste
150:                         *-- Os quatro SqlExecute do Init legado (SigCdPam,
151:                         *-- SigCdPac, SigFiRx e a UF da empresa) alimentam as
152:                         *-- regras de acesso de AjustarAcessoBotoes.
153:                         THIS.this_oBusinessObject.CarregarParametros()
154: 
155:                         *-- "=fLerFiscal()" do Init legado: modelo da ECF
156:                         *-- configurada, que decide o ramo do DO CASE de
157:                         *-- AjustarAcessoBotoes.
158:                         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
159: 
160:                         THIS.CarregarRodape()
161:                     ENDIF
162:                 ENDIF
163: 
164:                 *-- "Thisform.CmdTrans.Visible = .F." do Init legado: os DOIS
165:                 *-- ramos do IF sobre csSigFiRx escondem o botao (o

*-- Linhas 187 a 218:
187:     * CarregarRodape - "AddCursor('SigFiRod','cIdChaves','crSigFiRod',...)" +
188:     * "Requery" do Init legado: carrega a linha unica de configuracao do
189:     * rodape do cupom fiscal. Se nao existir (EOF do crSigFiRod legado),
190:     * cria a linha em branco - mesma regra do legado ("Select crSigFiRod /
191:     * Go Top / If Eof() / Append Blank / Replace cidchaves With
192:     * fUniqueIds()"), via sigmefisBO.Inserir() (que ja gera a chave quando
193:     * this_cCidChaves esta vazia).
194:     *--------------------------------------------------------------------------
195:     PROTECTED PROCEDURE CarregarRodape()
196:         LOCAL loc_nResultado, loc_lSucesso
197:         loc_lSucesso = .F.
198: 
199:         IF USED("cursor_4c_Rodape")
200:             USE IN cursor_4c_Rodape
201:         ENDIF
202: 
203:         loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigFiRod", "cursor_4c_Rodape")
204: 
205:         IF loc_nResultado >= 0 AND USED("cursor_4c_Rodape") AND !EOF("cursor_4c_Rodape")
206:             loc_lSucesso = THIS.this_oBusinessObject.CarregarDoCursor("cursor_4c_Rodape")
207:         ELSE
208:             loc_lSucesso = THIS.this_oBusinessObject.Inserir()
209:         ENDIF
210: 
211:         IF USED("cursor_4c_Rodape")
212:             USE IN cursor_4c_Rodape
213:         ENDIF
214: 
215:         RETURN loc_lSucesso
216:     ENDPROC
217: 
218:     *--------------------------------------------------------------------------

*-- Linhas 507 a 533:
507:     * Autorizacao/Qtde Parcs/Data/Hora/Bandeira/Rede/Cupom/Operacao) -
508:     * essa configuracao vem do metodo SqlDados() do legado, NAO do
509:     * desenho estatico do SCX (que so tinha 4 colunas de placeholder).
510:     * O cursor_4c_Transacoes nasce aqui, ANTES do Grid.ColumnN.ControlSource
511:     * ser atribuido (regra #41), com a MESMA estrutura usada por
512:     * sigmefisBO.BuscarTransacoes().
513:     *--------------------------------------------------------------------------
514:     PROTECTED PROCEDURE ConfigurarContainerTransa()
515:         IF USED("cursor_4c_Transacoes")
516:             USE IN cursor_4c_Transacoes
517:         ENDIF
518:         CREATE CURSOR cursor_4c_Transacoes ;
519:             (cDopes C(20), cnCupoms C(10), cCupomNvs C(20), cnNsus C(12), ;
520:              cnValors N(12,2), cnDtTrans D, cnHrTrans C(8), cStatus C(3), ;
521:              FPags C(12), lCancel L, CupFis N(1), EmpDopNums C(29), ;
522:              cnIdents C(10), cnMRedes C(8), cTpTrans C(2), cnAutoriza C(6), ;
523:              cnBandeira C(20), cQtdParcs C(10))
524:         INDEX ON cnDtTrans TAG Datas
525: 
526:         THIS.AddObject("cnt_4c_Transa", "Container")
527:         WITH THIS.cnt_4c_Transa
528:             .Top     = 159
529:             .Left    = 126
530:             .Width   = 547
531:             .Height  = 282
532:             .Visible = .F.
533:         ENDWITH

*-- Linhas 668 a 776:
668:             .ReadOnly     = .T.
669:             .FontSize     = 8
670: 
671:             .Column1.ControlSource     = "cursor_4c_Transacoes.cnValors"
672:             .Column1.Movable           = .F.
673:             .Column1.Resizable         = .F.
674:             .Column1.Width             = 75
675:             .Column1.Header1.Caption   = "Valor"
676:             .Column1.Header1.Alignment = 2
677: 
678:             .Column2.ControlSource     = "cursor_4c_Transacoes.cnMRedes"
679:             .Column2.Movable           = .F.
680:             .Column2.Resizable         = .F.
681:             .Column2.Width             = 75
682:             .Column2.Header1.Caption   = "Adquirente"
683:             .Column2.Header1.Alignment = 2
684: 
685:             .Column3.ControlSource     = "cursor_4c_Transacoes.cTpTrans"
686:             .Column3.Movable           = .F.
687:             .Column3.Resizable         = .F.
688:             .Column3.Width             = 75
689:             .Column3.Header1.Caption   = "Tipo Trans"
690:             .Column3.Header1.Alignment = 2
691: 
692:             .Column4.ControlSource     = "cursor_4c_Transacoes.cnNsus"
693:             .Column4.Movable           = .F.
694:             .Column4.Resizable         = .F.
695:             .Column4.Width             = 78
696:             .Column4.Header1.Caption   = "NSU"
697:             .Column4.Header1.Alignment = 2
698: 
699:             .Column5.ControlSource     = "cursor_4c_Transacoes.cnAutoriza"
700:             .Column5.Movable           = .F.
701:             .Column5.Resizable         = .F.
702:             .Column5.Width             = 78
703:             .Column5.Header1.Caption   = "Autoriza" + CHR(231) + CHR(227) + "o"
704:             .Column5.Header1.Alignment = 2
705: 
706:             .Column6.ControlSource     = "cursor_4c_Transacoes.cQtdParcs"
707:             .Column6.Movable           = .F.
708:             .Column6.Resizable         = .F.
709:             .Column6.Width             = 78
710:             .Column6.Header1.Caption   = "Qtde Parcs"
711:             .Column6.Header1.Alignment = 2
712: 
713:             .Column7.ControlSource     = "cursor_4c_Transacoes.cnDtTrans"
714:             .Column7.Movable           = .F.
715:             .Column7.Resizable         = .F.
716:             .Column7.Width             = 65
717:             .Column7.Alignment         = 2
718:             .Column7.Header1.Caption   = "Data"
719:             .Column7.Header1.Alignment = 2
720:             .Column7.Text1.Alignment   = 2
721: 
722:             .Column8.ControlSource     = "cursor_4c_Transacoes.cnHrTrans"
723:             .Column8.Movable           = .F.
724:             .Column8.Resizable         = .F.
725:             .Column8.Width             = 55
726:             .Column8.Header1.Caption   = "Hora"
727:             .Column8.Header1.Alignment = 2
728: 
729:             .Column9.ControlSource     = "cursor_4c_Transacoes.cnBandeira"
730:             .Column9.Movable           = .F.
731:             .Column9.Resizable         = .F.
732:             .Column9.Width             = 55
733:             .Column9.Header1.Caption   = "Bandeira"
734:             .Column9.Header1.Alignment = 2
735: 
736:             .Column10.ControlSource     = "cursor_4c_Transacoes.cCupomNvs"
737:             .Column10.Movable           = .F.
738:             .Column10.Resizable         = .F.
739:             .Column10.Width             = 70
740:             .Column10.Header1.Caption   = "Rede"
741:             .Column10.Header1.Alignment = 2
742: 
743:             .Column11.ControlSource     = "cursor_4c_Transacoes.cnCupoms"
744:             .Column11.Movable           = .F.
745:             .Column11.Resizable         = .F.
746:             .Column11.Width             = 60
747:             .Column11.Header1.Caption   = "Cupom"
748:             .Column11.Header1.Alignment = 2
749: 
750:             .Column12.ControlSource     = "cursor_4c_Transacoes.cDopes"
751:             .Column12.Movable           = .F.
752:             .Column12.Resizable         = .F.
753:             .Column12.Width             = 120
754:             .Column12.Header1.Caption   = "Opera" + CHR(231) + CHR(227) + "o"
755:             .Column12.Header1.Alignment = 2
756: 
757:             .FontSize = 8
758:             .SetAll("DynamicForeColor", ;
759:                 "IIF(cursor_4c_Transacoes.lCancel, RGB(255,0,0), RGB(0,0,0))", "Column")
760:             .RecordMark   = .F.
761:             .DeleteMark   = .F.
762:         ENDWITH
763:     ENDPROC
764: 
765:     *--------------------------------------------------------------------------
766:     * cnt_4c_Reducao - Confirmacao de Reducao Z (SIG.CntReducao, ocupa o form)
767:     *--------------------------------------------------------------------------
768:     PROTECTED PROCEDURE ConfigurarContainerReducao()
769:         THIS.AddObject("cnt_4c_Reducao", "Container")
770:         WITH THIS.cnt_4c_Reducao
771:             .Top     = 0
772:             .Left    = 0
773:             .Width   = THIS.Width
774:             .Height  = THIS.Height
775:             .Visible = .F.
776:         ENDWITH

*-- Linhas 1777 a 1795:
1777:                 RETURN
1778:             ENDIF
1779: 
1780:             loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigFiMpF WHERE cImpFabs = " + EscaparSQL(loc_cSenha), "cursor_4c_SigFiMpF")
1781:             IF loc_nResultado < 0 OR EOF("cursor_4c_SigFiMpF")
1782:                 MsgErro("Impressora Fiscal Inv" + CHR(225) + "lida Para Esta Loja !!" + CHR(13) + ;
1783:                     "Fabrica" + CHR(231) + CHR(227) + "o: " + loc_cSenha, "Erro")
1784:                 RETURN
1785:             ENDIF
1786: 
1787:             IF EMPTY(cursor_4c_SigFiMpF.cnCaixas)
1788:                 MsgAviso('Cadastro de Fabrica' + CHR(231) + CHR(227) + 'o com "NSEQ" Inv' + CHR(225) + 'lido !!')
1789:                 RETURN
1790:             ELSE
1791:                 WAIT WINDOW "Aguarde Leitura X !!" NOWAIT NOCLEAR
1792:                 RelatX(THIS.obj_4c_OModem, cursor_4c_SigFiMpF.cnCaixas)
1793:                 IF !(USED("crSigFiFis") AND crSigFiFis.Imps = "EPSON")
1794:                     loc_tDTime = DATETIME()
1795:                     DO WHILE DATETIME() - loc_tDTime <= 30 AND USED("crSigFiFis")

*-- Linhas 1816 a 1855:
1816:     * LeituraFab() sao hardware (regra #27 - ausentes de proposito).
1817:     *--------------------------------------------------------------------------
1818:     PROCEDURE CmdReducaoZClick()
1819:         LOCAL loc_cQuery, lnNoFabr, loc_cVerStatus, loc_lReducaoZ, loc_cDate, loc_cBemafi32, loc_nPos
1820: 
1821:         loc_cQuery = "SELECT a.Estas, b.nCotepe52s, a.pplinha1s FROM SigCdEmp a " + ;
1822:             "INNER JOIN SigCdUfs b ON a.Estas = b.estados WHERE cEmps = " + ;
1823:             EscaparSQL(go_4c_Sistema.cCodEmpresa)
1824:         SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TmpEmp")
1825: 
1826:         IF !MsgConfirma("Confirma a REDU" + CHR(199) + CHR(195) + "O FISCAL")
1827:             RETURN
1828:         ENDIF
1829: 
1830:         lnNoFabr = LeituraFab(THIS.obj_4c_OModem)
1831:         IF TYPE("lnNoFabr") = "C" AND !EMPTY(lnNoFabr)
1832:             SQLEXEC(gnConnHandle, "SELECT * FROM SigFiMpF WHERE cImpFabs = " + ;
1833:                 EscaparSQL(fDecriptografar(ALLTRIM(lnNoFabr))), "cursor_4c_SigFiMpF")
1834:             IF EOF("cursor_4c_SigFiMpF")
1835:                 MsgErro("Impressora Fiscal Inv" + CHR(225) + "lida para esta Loja !!", "Erro")
1836:                 RETURN
1837:             ENDIF
1838: 
1839:             SQLEXEC(gnConnHandle, "SELECT * FROM SigFiMpM WHERE cModelos = " + ;
1840:                 EscaparSQL(cursor_4c_SigFiMpF.cModelos), "cursor_4c_TmpImpM")
1841: 
1842:             IF cursor_4c_TmpImpM.cMarcas = "BEMATECH" AND cursor_4c_SigFiMpF.ImpMFDs = 1
1843:                 IF FILE("C:\Windows\System32\BemaFI32.ini")
1844:                     loc_cBemafi32 = FILETOSTR("C:\Windows\System32\BemaFI32.ini")
1845:                     loc_nPos = AT("Impressora=", loc_cBemafi32)
1846:                     IF !(SUBSTR(loc_cBemafi32, loc_nPos + 11, 1) = "1")
1847:                         MsgErro("Tipo da Impresora Inv" + CHR(225) + "lido !!!", "Erro")
1848:                         RETURN
1849:                     ENDIF
1850:                     IF cursor_4c_TmpEmp.nCotepe52s = 1
1851:                         loc_nPos = AT("UF=", loc_cBemafi32)
1852:                         IF !(SUBSTR(loc_cBemafi32, loc_nPos + 3, 2) = cursor_4c_TmpEmp.Estas)
1853:                             MsgErro("Estado Inv" + CHR(225) + "lido !!!", "Erro")
1854:                             RETURN
1855:                         ENDIF

*-- Linhas 1893 a 1912:
1893:             IF INLIST(crSigFiFis.Imps, "BEMATECH", "BEMA8501", "SWEDA", "NSWEDA")
1894:                 loc_cDate = DTOC(DATE())
1895:                 loc_cDate = LEFT(loc_cDate, 6) + RIGHT(loc_cDate, 2)
1896:                 SQLEXEC(gnConnHandle, "SELECT * FROM SigFiRX WHERE Datas LIKE " + EscaparSQL(loc_cDate + "%") + ;
1897:                     " AND SeriFab = " + EscaparSQL(lnNoFabr) + " AND IndRed2 = ' '", "cursor_4c_SigFiRx")
1898:                 IF !EOF("cursor_4c_SigFiRx")
1899:                     MsgAviso("Redu" + CHR(231) + CHR(227) + "o Z Realizada nesta data", "Aviso")
1900:                     RETURN
1901:                 ENDIF
1902:             ENDIF
1903: 
1904:             WITH THIS.cnt_4c_Txt
1905:                 .Visible = .T.
1906:                 .lbl_4c_Label1.Caption = "Aguarde Leitura Fiscal e Impress" + CHR(227) + "o Redu" + CHR(231) + CHR(227) + "o Z !!"
1907:                 .ZOrder()
1908:             ENDWITH
1909: 
1910:             loc_lReducaoZ = ReducaoZ(THIS.obj_4c_OModem)
1911: 
1912:             IF loc_lReducaoZ

*-- Linhas 2011 a 2029:
2011: 
2012:     *--------------------------------------------------------------------------
2013:     * CmdRodapeOkClick - "SIG.CntRodape.Ok.Click": grava as 8 linhas do
2014:     * rodape (sigmefisBO.Atualizar, equivalente ao poDataMgr.UpDate(
2015:     * 'crSigFiRod') + Commit/RollBack do legado) e fecha o painel. "Do
2016:     * Rodape with Thisform.oModem" do legado e a impressao de teste do
2017:     * rodape na impressora fiscal - hardware ausente de proposito, igual as
2018:     * demais rotinas de protocolo deste form (regra #27).
2019:     *--------------------------------------------------------------------------
2020:     PROCEDURE CmdRodapeOkClick()
2021:         LOCAL loc_oBO, loc_oPainel, loc_lSucesso
2022:         loc_oBO     = THIS.this_oBusinessObject
2023:         loc_oPainel = THIS.cnt_4c_Rodape
2024: 
2025:         loc_oBO.this_cRodape1 = loc_oPainel.txt_4c_Rodape1.Value
2026:         loc_oBO.this_cRodape2 = loc_oPainel.txt_4c_Rodape2.Value
2027:         loc_oBO.this_cRodape3 = loc_oPainel.txt_4c_Rodape3.Value
2028:         loc_oBO.this_cRodape4 = loc_oPainel.txt_4c_Rodape4.Value
2029:         loc_oBO.this_cRodape5 = loc_oPainel.txt_4c_Rodape5.Value

*-- Linhas 2072 a 2091:
2072:     PROCEDURE CmdAbreGavetaClick()
2073:         LOCAL loc_nResultado
2074: 
2075:         loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigSyCom WHERE Tipos = " + ;
2076:             EscaparSQL("Gaveta Serial"), "cursor_4c_SyComGvt")
2077: 
2078:         IF loc_nResultado < 0
2079:             MsgErro("Erro ao carregar configura" + CHR(231) + CHR(245) + "es de hardware (SigSyCom).", "Erro")
2080:             RETURN
2081:         ENDIF
2082: 
2083:         IF !EOF("cursor_4c_SyComGvt") AND cursor_4c_SyComGvt.Portas > 0
2084:             fAtivarSerial(cursor_4c_SyComGvt.Portas)
2085:         ELSE
2086:             THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
2087:             IF !USED("crSigFiFis") OR RECCOUNT("crSigFiFis") = 0
2088:                 MsgErro("Impressora Fiscal n" + CHR(227) + "o configurada!!!", "Erro")
2089:                 RETURN
2090:             ENDIF
2091:             AbreGaveta(THIS.obj_4c_OModem)

*-- Linhas 2098 a 2133:
2098:     PROCEDURE CmdImprCheClick()
2099:         LOCAL loc_nResultado
2100: 
2101:         loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigSyCom WHERE Tipos = " + ;
2102:             EscaparSQL("Leitora Cheques"), "cursor_4c_SyComChq")
2103: 
2104:         IF loc_nResultado < 0
2105:             MsgErro("Erro ao carregar configura" + CHR(231) + CHR(245) + "es de hardware (SigSyCom).", "Erro")
2106:             RETURN
2107:         ENDIF
2108: 
2109:         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
2110:         IF !USED("crSigFiFis") OR RECCOUNT("crSigFiFis") = 0
2111:             MsgErro("Impressora Fiscal n" + CHR(227) + "o configurada!!!", "Erro")
2112:             RETURN
2113:         ENDIF
2114: 
2115:         IF INLIST(crSigFiFis.Imps, "DATAREGIS", "NDATAREGIS", "BEMA8501", "DARUMA") OR ;
2116:                 (!EOF("cursor_4c_SyComChq") AND INLIST(cursor_4c_SyComChq.TpLeChqs, "K", "H"))
2117:             *-- Campos limpos a cada abertura - painel nao mantem estado entre
2118:             *-- um cheque e outro (o legado tambem nao tem ControlSource nesses
2119:             *-- campos, so sao lidos uma vez no Ok.Click)
2120:             THIS.cnt_4c_ImpChe.txt_4c_Banco.Value  = 0
2121:             THIS.cnt_4c_ImpChe.txt_4c_Valor.Value  = 0
2122:             THIS.cnt_4c_ImpChe.txt_4c_DtVenc.Value = {}
2123: 
2124:             *-- "Thisform.DesaBotao" do ImprChe.Click legado
2125:             THIS.DesabilitarBotoesPrincipais()
2126:             THIS.cnt_4c_ImpChe.Visible = .T.
2127:             THIS.cnt_4c_ImpChe.ZOrder()
2128:             THIS.cnt_4c_ImpChe.txt_4c_Banco.SetFocus()
2129:         ENDIF
2130:     ENDPROC
2131: 
2132:     *--------------------------------------------------------------------------
2133:     * ValidarParametrosCheque - primeiro guard do "SIG.CntImpChe.Ok.Click":

*-- Linhas 2217 a 2236:
2217:     PROCEDURE CmdExpulsarChequeClick()
2218:         LOCAL loc_nResultado
2219: 
2220:         loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigSyCom WHERE Tipos = " + ;
2221:             EscaparSQL("Leitora Cheques"), "cursor_4c_SyComChq")
2222: 
2223:         IF loc_nResultado < 0 OR EOF("cursor_4c_SyComChq")
2224:             RETURN
2225:         ENDIF
2226: 
2227:         IF cursor_4c_SyComChq.TpLeChqs = "K"
2228:             PertoHabilita(cursor_4c_SyComChq.Portas, cursor_4c_SyComChq.TpBarras = 3)
2229:             PertoExpulsa(cursor_4c_SyComChq.TpBarras = 3)
2230:             PertoDesabilita(cursor_4c_SyComChq.TpBarras = 3)
2231:         ELSE
2232:             ChronoHabilita(cursor_4c_SyComChq.Portas)
2233:             ChronoExpulsa(cursor_4c_SyComChq.Portas)
2234:             ChronoDesabilita(cursor_4c_SyComChq.Portas)
2235:         ENDIF
2236:     ENDPROC

*-- Linhas 2422 a 2443:
2422:         THIS.cnt_4c_Transa.ZOrder()
2423: 
2424:         *-- Popular o cursor NAO repinta a grade: o legado fecha com
2425:         *-- "Select Transacao / Go Bott" + "Grade.Refresh" (CLAUDE.md regra #21).
2426:         *-- Vai DEPOIS de exibir o painel - Refresh em container oculto nao pinta.
2427:         IF loc_lSucesso AND USED("cursor_4c_Transacoes")
2428:             SELECT cursor_4c_Transacoes
2429:             GO BOTTOM
2430:         ENDIF
2431:         THIS.cnt_4c_Transa.grd_4c_Dados.Refresh()
2432: 
2433:         *-- "Dt_inicial/Dt_Final.Enabled = fChecaAcesso('FISPERIODO')" do legado
2434:         IF loc_lTemPeriodo
2435:             THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Enabled = fChecaAcesso("FISPERIODO")
2436:             THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Enabled   = fChecaAcesso("FISPERIODO")
2437:         ENDIF
2438: 
2439:         RETURN loc_lSucesso
2440:     ENDPROC
2441: 
2442:     *--------------------------------------------------------------------------
2443:     * ValidarDtInicial - "SIG.CntTransa.Cnt_periodo.Dt_inicial.Valid" +

*-- Linhas 2611 a 2644:
2611:         ENDIF
2612: 
2613:         *-- SigTef e um .DBF LOCAL do PDV (goSistema.DirTefEcfs no legado). Sem
2614:         *-- a pasta configurada o alias nao abre, e SELECT sobre alias ausente
2615:         *-- estoura "Alias 'SIGTEF' is not found" como Program Error CRU, fora
2616:         *-- de qualquer TRY (CLAUDE.md regra #38). Sem a fila de pendencias nao
2617:         *-- ha como decidir, entao o metodo avisa e para.
2618:         IF !USED("SigTef")
2619:             MsgAviso("A fila de transa" + CHR(231) + CHR(245) + "es TEF (SigTef) n" + CHR(227) + ;
2620:                 "o est" + CHR(225) + " dispon" + CHR(237) + "vel nesta instala" + CHR(231) + CHR(227) + "o." + CHR(13) + ;
2621:                 "Configure o diret" + CHR(243) + "rio do TEF/ECF antes de executar os comandos ADM.", ;
2622:                 "Indispon" + CHR(237) + "vel")
2623:             RETURN
2624:         ENDIF
2625: 
2626:         verifTef(THIS)
2627: 
2628:         SELECT SigTef
2629:         COUNT FOR !DELETED() TO loc_nQtdTef
2630:         IF loc_nQtdTef > 0
2631:             MsgErro("Transa" + CHR(231) + CHR(227) + "o de TEF Pendente. Execute Incluir da Opera" + CHR(231) + CHR(227) + "o do Caixa Antes!!!", "Erro")
2632:             RETURN
2633:         ENDIF
2634: 
2635:         ApagarIntPos(gnConnHandle)
2636: 
2637:         IF USED("crSigFiFis") AND !INLIST(crSigFiFis.Imps, "S/IMPRESSORA")
2638:             FinFimVinc(THIS.obj_4c_OModem)
2639:         ENDIF
2640:     ENDPROC
2641: 
2642:     *--------------------------------------------------------------------------
2643:     PROCEDURE CmdEnviaEstoqueClick()
2644:         THIS.AbrirFormIndisponivel("Gera" + CHR(231) + CHR(227) + "o de XML ao Fisco - ESTOQUE (SigFiPaf)")


### BO (C:\4c\projeto\app\classes\sigmefisBO.prg):
*==============================================================================
* sigmefisBO.prg - Business Object para Administracao da Impressora Fiscal
* Herda de: BusinessBase
* Form original: SIGMEFIS.SCX ("SIG" - Administracao da Impressora Fiscal)
* Tipo: OPERACIONAL (painel de administracao PAF-ECF / TEF / impressora fiscal)
*
* Entidade persistida: SigFiRod (rodape de cupom fiscal, PK cidchaves)
* Demais propriedades espelham parametros de sistema (SigCdPam/SigCdPac) e
* estado de sessao (cOperacao/NoCaixa do legado) usados pelos metodos
* operacionais do painel (TEF, reducao Z, leitura X, cadastros auxiliares).
*==============================================================================
DEFINE CLASS sigmefisBO AS BusinessBase

    *-- Rodape do cupom fiscal (SigFiRod) - chave primaria
    this_cCidChaves    = ""   && cidchaves char(20) - PK Fortyus

    *-- Linhas do rodape (SigFiRod.rodape1..rodape8, char(40) cada)
    this_cRodape1      = ""
    this_cRodape2      = ""
    this_cRodape3      = ""
    this_cRodape4      = ""
    this_cRodape5      = ""
    this_cRodape6      = ""
    this_cRodape7      = ""
    this_cRodape8      = ""

    *-- Parametros de sistema (SigCdPam) carregados no Init
    this_nNcChequePs   = 0    && ncchequeps numeric(1,0) - permite impressao de cheque
    this_nSistef       = 0    && sistef numeric(1,0) - tipo de integracao TEF (0/3/4)
    this_cNumIps       = ""   && numips char(15) - numero de inscricao do PAF-ECF

    *-- Parametros de sistema (SigCdPac) carregados no Init
    this_cVerSitefs    = ""   && versitefs char(10) - versao do SiTef instalada
    this_nPafEcfs      = 0    && pafecfs numeric(1,0) - flag de operacao em PAF-ECF

    *-- Configuracao LOCAL da impressora fiscal (SetFiscal.Ini), lida por
    *-- CarregarConfiguracaoFiscal() - equivalente ao fLerFiscal() do legado,
    *-- que NAO e hardware: le um arquivo .INI do disco (mesmo caminho que
    *-- FisBO.CarregarDeArquivo ja porta para o Cadastro de Impressora Fiscal).
    this_cImpressora   = ""   && crSigFiFis.Imps - modelo da ECF configurada

    *-- Empresa corrente (SigCdEmp.estas) e contagem de SigFiRx sem copia,
    *-- ambas lidas no Init do legado e consumidas por HabilitaBotao
    this_cEstado         = ""  && estas char(2) - UF da empresa (EnviaESTOQUE so em SC)
    this_nQtdRxSemCopia  = 0   && Count(*) de SigFiRx Where Copias = 0

    *-- Caracteristicas da ECF identificada em SigFiMpF pelo numero de
    *-- fabricacao (IdentificarImpressora). Sem leitura de hardware o numero
    *-- vem vazio, a consulta nao casa e tudo fica no default - exatamente o
    *-- caminho "impressora nao identificada" que o legado tambem percorre.
    this_nImpMfds      = 0     && impmfds numeric(1,0) - ECF com MFD
    this_lPertos       = .F.   && pertos bit - leitora de cheque Perto instalada
    this_lImpChes      = .F.   && impches bit - ECF imprime cheque
    this_cNoCaixaEcf   = ""    && cncaixas char(3) - numero do caixa (PDV) da ECF

    *-- Estado de sessao da operacao (equivalente a Thisform.cOperacao/NoCaixa)
    this_cOperacao     = ""   && cOperacao - identifica a transacao TEF em andamento
    this_cNoCaixa      = "001" && NoCaixa - numero do caixa (PDV) corrente

    *--------------------------------------------------------------------------
    * Init - Define a entidade principal (SigFiRod) e carrega os parametros
    * de sistema (SigCdPam/SigCdPac) usados pelos metodos operacionais.
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        THIS.this_cTabela     = "SigFiRod"
        THIS.this_cCampoChave = "cidchaves"

        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Retorna a chave primaria (cidchaves) do rodape
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Carrega propriedades do BO a partir do cursor
    * crSigFiRod (unica linha de configuracao de rodape do cupom fiscal).
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cCidChaves = TratarNulo(cidchaves, "C")
                THIS.this_cRodape1   = TratarNulo(rodape1,   "C")
                THIS.this_cRodape2   = TratarNulo(rodape2,   "C")
                THIS.this_cRodape3   = TratarNulo(rodape3,   "C")
                THIS.this_cRodape4   = TratarNulo(rodape4,   "C")
                THIS.this_cRodape5   = TratarNulo(rodape5,   "C")
                THIS.this_cRodape6   = TratarNulo(rodape6,   "C")
                THIS.this_cRodape7   = TratarNulo(rodape7,   "C")
                THIS.this_cRodape8   = TratarNulo(rodape8,   "C")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "sigmefisBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir - Cria a linha unica de SigFiRod (regra do legado: se o cursor
    * vier vazio no Init, o form faz Append Blank + Replace cidchaves com
    * fUniqueIds() antes de editar). A chave e gerada aqui quando ausente.
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidChaves)
                THIS.this_cCidChaves = ALLTRIM(fUniqueIds())
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigFiRod (cidchaves, rodape1, rodape2, rodape3, rodape4, rodape5, rodape6, rodape7, rodape8)
                VALUES (
                    <<EscaparSQL(THIS.this_cCidChaves)>>,
                    <<EscaparSQL(THIS.this_cRodape1)>>,
                    <<EscaparSQL(THIS.this_cRodape2)>>,
                    <<EscaparSQL(THIS.this_cRodape3)>>,
                    <<EscaparSQL(THIS.this_cRodape4)>>,
                    <<EscaparSQL(THIS.this_cRodape5)>>,
                    <<EscaparSQL(THIS.this_cRodape6)>>,
                    <<EscaparSQL(THIS.this_cRodape7)>>,
                    <<EscaparSQL(THIS.this_cRodape8)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir rodap" + CHR(233) + " do cupom fiscal:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "sigmefisBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Atualizar - Grava as 8 linhas do rodape (equivalente ao
    * poDataMgr.UpDate('crSigFiRod') do CntRodape.Ok do legado)
    *--------------------------------------------------------------------------
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigFiRod
                SET rodape1 = <<EscaparSQL(THIS.this_cRodape1)>>,
                    rodape2 = <<EscaparSQL(THIS.this_cRodape2)>>,
                    rodape3 = <<EscaparSQL(THIS.this_cRodape3)>>,
                    rodape4 = <<EscaparSQL(THIS.this_cRodape4)>>,
                    rodape5 = <<EscaparSQL(THIS.this_cRodape5)>>,
                    rodape6 = <<EscaparSQL(THIS.this_cRodape6)>>,
                    rodape7 = <<EscaparSQL(THIS.this_cRodape7)>>,
                    rodape8 = <<EscaparSQL(THIS.this_cRodape8)>>
                WHERE cidchaves = <<EscaparSQL(THIS.this_cCidChaves)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar rodap" + CHR(233) + " do cupom fiscal:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "sigmefisBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarTransacoes - Equivalente ao metodo SqlDados() do legado: consulta
    * SigFiTef no periodo informado e repovoa cursor_4c_Transacoes (cursor de
    * grade do Formsigmefis, criado em ConfigurarContainerTransa). E a UNICA
    * parte de "Transacoes Efetuadas" que nao depende de porta serial/TEF -
    * o resto do painel fiscal e hardware (regra #27).
    *
    * SQLEXEC roda sobre um cursor TEMPORARIO (nunca sobre o alias que o Grid
    * usa como RecordSource - regra do Erro179/CLAUDE.md) e o resultado e
    * transformado linha a linha para o formato que a grade espera
    * (valor/100, data convertida, flag de cancelamento).
    *--------------------------------------------------------------------------
    PROCEDURE BuscarTransacoes(par_dInicio, par_dFim)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cValor, loc_cData
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_TransacoesTmp")
                USE IN cursor_4c_TransacoesTmp
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT DISTINCT a.cemps, a.cdopes, a.cncupoms, a.cnidents, a.ccupomnvs,
                       a.cnnsus, a.cnvalors, a.cndttrans, a.cnhrtrans, a.cstatus,
                       a.fpags, a.cnmredes, a.ctptrans, a.cnautoriza, a.cqtdparcs,
                       a.cnbandeira
                FROM SigFiTef a
                WHERE a.cndttransi BETWEEN <<EscaparSQL(DTOS(par_dInicio))>> AND <<EscaparSQL(DTOS(par_dFim))>>
                  AND a.ctipos = <<EscaparSQL("R")>>
                  AND (a.cheaders = <<EscaparSQL("CRT")>> OR a.cheaders = <<EscaparSQL("CHQ")>>)
                  AND NOT a.cnnsus = <<EscaparSQL(SPACE(3))>>
                ORDER BY a.cndttrans, a.cnhrtrans
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TransacoesTmp")

            IF USED("cursor_4c_Transacoes")
                SELECT cursor_4c_Transacoes
                ZAP
            ENDIF

            IF loc_nResultado >= 0 AND USED("cursor_4c_TransacoesTmp")
                SELECT cursor_4c_TransacoesTmp
                SCAN
                    loc_cValor = STRTRAN(TratarNulo(cnvalors, "C"), ",", "")
                    loc_cData  = TratarNulo(cndttrans, "C")

                    SELECT cursor_4c_Transacoes
                    APPEND BLANK
                    REPLACE cDopes      WITH TratarNulo(cursor_4c_TransacoesTmp.cdopes, "C"), ;
                            cnCupoms    WITH TratarNulo(cursor_4c_TransacoesTmp.cncupoms, "C"), ;
                            cCupomNvs   WITH TratarNulo(cursor_4c_TransacoesTmp.ccupomnvs, "C"), ;
                            cnNsus      WITH LEFT(TratarNulo(cursor_4c_TransacoesTmp.cnnsus, "C"), 12), ;
                            cnValors    WITH ROUND(VAL(loc_cValor) / 100, 2), ;
                            cnHrTrans   WITH TRANSFORM(TratarNulo(cursor_4c_TransacoesTmp.cnhrtrans, "C"), "@R xx:xx:xx"), ;
                            cStatus     WITH TratarNulo(cursor_4c_TransacoesTmp.cstatus, "C"), ;
                            FPags       WITH TratarNulo(cursor_4c_TransacoesTmp.fpags, "C"), ;
                            cnIdents    WITH TratarNulo(cursor_4c_TransacoesTmp.cnidents, "C"), ;
                            cnMRedes    WITH TratarNulo(cursor_4c_TransacoesTmp.cnmredes, "C"), ;
                            cTpTrans    WITH TratarNulo(cursor_4c_TransacoesTmp.ctptrans, "C"), ;
                            cnAutoriza  WITH TratarNulo(cursor_4c_TransacoesTmp.cnautoriza, "C"), ;
                            cnBandeira  WITH TratarNulo(cursor_4c_TransacoesTmp.cnbandeira, "C"), ;
                            cQtdParcs   WITH TratarNulo(cursor_4c_TransacoesTmp.cqtdparcs, "C"), ;
                            lCancel     WITH (TratarNulo(cursor_4c_TransacoesTmp.cstatus, "C") = "CNC")

                    IF LEN(ALLTRIM(loc_cData)) >= 8
                        REPLACE cnDtTrans WITH CTOD(SUBSTR(loc_cData, 1, 2) + "/" + ;
                            SUBSTR(loc_cData, 3, 2) + "/" + RIGHT(loc_cData, 4))
                    ENDIF
                ENDSCAN

                USE IN cursor_4c_TransacoesTmp
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao consultar transa" + CHR(231) + CHR(245) + "es TEF:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar transa" + CHR(231) + CHR(245) + "es:" + CHR(13) + loException.Message, "sigmefisBO.BuscarTransacoes")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarParametros - reproduz os QUATRO SqlExecute do Init legado, que a
    * migracao havia perdido: as propriedades existiam DECLARADAS e nunca eram
    * escritas, e HabilitaBotao as le - entao PafEcfs valia sempre 0 e metade
    * das regras de acesso do painel ficava invertida, sem erro nenhum.
    *
    *   .SqlExecute([Select ncchequeps,Sistef,NumIps From SigCdPam],"crSigCdPam")
    *   .SqlExecute([Select VerSitefs, PafEcfs From SigCdPac],"crSigCdPac")
    *   .SqlExecute([Select Count(*) As Qtds from SigFiRx Where Copias = 0],"csSigFiRx")
    *   .SqlExecute([Select estas From SigCdemp where cemps = <_EMPR>],"crEmp")
    *
    * SigCdPam e SigCdPac sao tabelas de linha UNICA de parametro - o legado
    * consulta as duas SEM WHERE e e assim que fica (nenhuma das duas tem
    * coluna de empresa). A de empresa usa go_4c_Sistema.cCodEmpresa, que
    * substitui _EMPR nesta arquitetura, e a coluna de codigo de SigCdEmp e
    * cemps, NAO emps (CLAUDE.md regra #48).
    *
    * Colunas numeric(1,0) chegam NUMERICAS: o 2o argumento de TratarNulo e o
    * VALOR PADRAO, nao um nome de tipo - por isso 0 e "" aqui.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarParametros()
        LOCAL loc_lSucesso, loc_nResultado, loc_cSQL
        loc_lSucesso = .F.

        TRY
            *-- SigCdPam: parametros de TEF / impressao de cheque
            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT ncchequeps, sistef, numips FROM SigCdPam", "cursor_4c_Pam")
            IF loc_nResultado >= 0 AND USED("cursor_4c_Pam") AND !EOF("cursor_4c_Pam")
                SELECT cursor_4c_Pam
                GO TOP
                THIS.this_nNcChequePs = TratarNulo(cursor_4c_Pam.ncchequeps, 0)
                THIS.this_nSistef     = TratarNulo(cursor_4c_Pam.sistef, 0)
                THIS.this_cNumIps     = ALLTRIM(TratarNulo(cursor_4c_Pam.numips, ""))
            ENDIF
            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF

            *-- SigCdPac: versao do SiTef e flag de operacao em PAF-ECF
            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT versitefs, pafecfs FROM SigCdPac", "cursor_4c_Pac")
            IF loc_nResultado >= 0 AND USED("cursor_4c_Pac") AND !EOF("cursor_4c_Pac")
                SELECT cursor_4c_Pac
                GO TOP
                THIS.this_cVerSitefs = ALLTRIM(TratarNulo(cursor_4c_Pac.versitefs, ""))
                THIS.this_nPafEcfs   = TratarNulo(cursor_4c_Pac.pafecfs, 0)
            ENDIF
            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF

            *-- SigFiRx sem copia: o legado usa a contagem para decidir a
            *-- visibilidade do botao de Transferencia entre Locais
            IF USED("cursor_4c_RxQtd")
                USE IN cursor_4c_RxQtd
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT COUNT(*) AS qtds FROM SigFiRx WHERE copias = 0", "cursor_4c_RxQtd")
            IF loc_nResultado >= 0 AND USED("cursor_4c_RxQtd") AND !EOF("cursor_4c_RxQtd")
                SELECT cursor_4c_RxQtd
                GO TOP
                THIS.this_nQtdRxSemCopia = TratarNulo(cursor_4c_RxQtd.qtds, 0)
            ENDIF
            IF USED("cursor_4c_RxQtd")
                USE IN cursor_4c_RxQtd
            ENDIF

            *-- UF da empresa corrente (EnviaESTOQUE so vale em Santa Catarina)
            IF USED("cursor_4c_EmpEst")
                USE IN cursor_4c_EmpEst
            ENDIF
            loc_cSQL = "SELECT estas FROM SigCdEmp WHERE cemps = " + ;
                EscaparSQL(ALLTRIM(go_4c_Sistema.cCodEmpresa))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpEst")
            IF loc_nResultado >= 0 AND USED("cursor_4c_EmpEst") AND !EOF("cursor_4c_EmpEst")
                SELECT cursor_4c_EmpEst
                GO TOP
                THIS.this_cEstado = ALLTRIM(TratarNulo(cursor_4c_EmpEst.estas, ""))
            ENDIF
            IF USED("cursor_4c_EmpEst")
                USE IN cursor_4c_EmpEst
            ENDIF

            loc_lSucesso = .T.

        CATCH TO loException
            MostrarErro("Erro ao carregar par" + CHR(226) + "metros do sistema:" + CHR(13) + ;
                loException.Message, "sigmefisBO.CarregarParametros")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarConfiguracaoFiscal - equivalente ao fLerFiscal() do legado.
    *
    * fLerFiscal() era funcao GLOBAL do Fortyus (SIGFUNCS.PRG) e nao veio no
    * acervo, mas NAO e rotina de hardware: ela le o arquivo LOCAL
    * SetFiscal.Ini (formato SDF) para o cursor crSigFiFis. A mesma leitura ja
    * esta portada em FisBO.CarregarDeArquivo (Cadastro de Impressora Fiscal) e
    * a estrutura do cursor e transcrita de la. Chamar fLerFiscal() direto
    * estourava "File does not exist" em RUNTIME (CLAUDE.md regra #13) nos sete
    * botoes do painel que dependiam dele.
    *
    * O cursor conserva o NOME legado crSigFiFis porque os metodos do painel
    * que o consultam o leem por esse alias, como o resto do acervo migrado.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarConfiguracaoFiscal()
        LOCAL loc_lSucesso, loc_cArquivo
        loc_lSucesso = .F.

        TRY
            loc_cArquivo = SYS(5) + SYS(2003) + "\SetFiscal.Ini"

            IF !USED("crSigFiFis")
                CREATE CURSOR crSigFiFis (Portas N(1), Hands C(20), Settings C(20), ;
                    Dtrs L, Rtss L, Imps C(20), Termicas L)
            ENDIF

            SELECT crSigFiFis
            ZAP

            IF FILE(loc_cArquivo)
                APPEND FROM (loc_cArquivo) TYPE SDF
            ENDIF

            SELECT crSigFiFis
            GO TOP
            IF EOF()
                APPEND BLANK
            ENDIF

            *-- Defaults do legado (mesmos de FisBO.CarregarDeArquivo): EMPTY()
            *-- em vez de "= Space(20)" para ficar imune a SET EXACT
            IF EMPTY(crSigFiFis.Settings)
                REPLACE crSigFiFis.Settings WITH "9600,n,8,1"
            ENDIF
            IF EMPTY(crSigFiFis.Imps)
                REPLACE crSigFiFis.Imps WITH "Em Branco   "
            ENDIF
            IF EMPTY(crSigFiFis.Hands)
                REPLACE crSigFiFis.Hands WITH "Em Branco   "
            ENDIF

            THIS.this_cImpressora = ALLTRIM(TratarNulo(crSigFiFis.Imps, ""))

            loc_lSucesso = .T.

        CATCH TO loException
            MostrarErro("Erro ao ler a configura" + CHR(231) + CHR(227) + "o da impressora fiscal" + ;
                " (SetFiscal.Ini):" + CHR(13) + loException.Message, ;
                "sigmefisBO.CarregarConfiguracaoFiscal")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * IdentificarImpressora - transcreve o bloco de SigFiMpF do HabilitaBotao
    * legado: com o numero de fabricacao lido da ECF, consulta SigFiMpF e
    * guarda as tres caracteristicas que decidem visibilidade de botao
    * (ImpMfds -> Visualizacao de Cupom / MFD, Pertos -> Expulsa Cheque,
    * ImpChes -> impressao de cheque) mais o numero do caixa.
    *
    * pertos/impches sao colunas bit: o driver ODBC devolve ora Logico, ora
    * Numerico, entao a leitura passa por ConverterParaLogico (regra #13).
    *
    * Sem leitura de hardware (LeituraFab devolve "" - ver utils\leiturafab.prg)
    * a consulta nao casa com nenhum numero real e tudo fica no default: e o
    * MESMO caminho "impressora nao identificada" que o legado percorre, e nao
    * um valor fabricado (regra #27).
    *--------------------------------------------------------------------------
    PROCEDURE IdentificarImpressora(par_cNoFabricacao)
        LOCAL loc_lAchou, loc_nResultado, loc_cSQL, loc_cFab
        loc_lAchou = .F.

        THIS.this_nImpMfds    = 0
        THIS.this_lPertos     = .F.
        THIS.this_lImpChes    = .F.
        THIS.this_cNoCaixaEcf = ""

        TRY
            loc_cFab = ALLTRIM(IIF(VARTYPE(par_cNoFabricacao) = "C", par_cNoFabricacao, ""))

            IF USED("cursor_4c_SigFiMpF")
                USE IN cursor_4c_SigFiMpF
            ENDIF

            loc_cSQL = "SELECT cncaixas, impmfds, pertos, impches FROM SigFiMpF" + ;
                " WHERE cimpfabs = " + EscaparSQL(loc_cFab)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigFiMpF")

            IF loc_nResultado >= 0 AND USED("cursor_4c_SigFiMpF") AND !EOF("cursor_4c_SigFiMpF")
                SELECT cursor_4c_SigFiMpF
                GO TOP
                THIS.this_cNoCaixaEcf = ALLTRIM(TratarNulo(cursor_4c_SigFiMpF.cncaixas, ""))
                THIS.this_nImpMfds    = TratarNulo(cursor_4c_SigFiMpF.impmfds, 0)
                THIS.this_lPertos     = ConverterParaLogico(cursor_4c_SigFiMpF.pertos)
                THIS.this_lImpChes    = ConverterParaLogico(cursor_4c_SigFiMpF.impches)
                loc_lAchou = .T.
            ENDIF

            IF USED("cursor_4c_SigFiMpF")
                USE IN cursor_4c_SigFiMpF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao identificar a impressora fiscal (SigFiMpF):" + CHR(13) + ;
                loException.Message, "sigmefisBO.IdentificarImpressora")
        ENDTRY

        RETURN loc_lAchou
    ENDPROC

ENDDEFINE

