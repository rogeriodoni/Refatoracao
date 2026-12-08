# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (6)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CEMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: FLAG, CPROS, I, ETIQS, EMPDOPNUMS, CGRUS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CMOES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: FLAG, CPROS, I, ETIQS, EMPDOPNUMS, CGRUS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DATAS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: FLAG, CPROS, I, ETIQS, EMPDOPNUMS, CGRUS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'COPERS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: FLAG, CPROS, I, ETIQS, EMPDOPNUMS, CGRUS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'OPERS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: FLAG, CPROS, I, ETIQS, EMPDOPNUMS, CGRUS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'LLERR' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: FLAG, CPROS, I, ETIQS, EMPDOPNUMS, CGRUS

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
Delete File &DelArq
Delete File &DelArq
Insert Into crCab5 (Dopes, Numes, Emps) ;
Select CrSigCdEmp
Insert Into CsCabecalho (cb_empresa, cb_titulo, impdesc, imppeso, Emps, Dopes, Numes, ImpObsC, ImpReff) ;
Select a.cpros,a.dpros,a.linhas,a.colecoes,a.pvens,a.moevs,a.pesoms,a.moepvs,a.fvendas,a.pcuss,a.moecs,a.cbars,;
  From CrImagens a Left Join crMemo b On a.CPros = b.CPros ;
Select Tmp_Imgs
	Select a.cpros,a.dpros,a.linhas,a.colecoes,a.pvens,a.moevs,a.pesoms,a.moepvs,a.fvendas,a.pcuss,a.moecs,a.cbars,;
	  From CrImagens a Left Join crMemo b On a.CPros = b.CPros ;
Update Tmp_Imgs Set Estoque = 0
ThisForm.poDataMgr.SqlExecute([Select a.cpros,a.unicompos,a.etiqs,a.qtds,a.qtscons,a.mats,a.obscompos,a.DCompos ]+;
		[From SigPrCpo a ],'Tmp_Compos')
		Select p.CPros, c.DCompos, c.UniCompos, Sum(c.Qtds) as Qtds ; 
		  From Tmp_Compos c, Tmp_Imgs p ;
	  	Select crCompo1
		  		Insert Into crCompo (CPros) Values (lcPro)
		Select c.unicompos, sum(c.qtds) as qtd, p.cpros, 000.000 as qtd1, 000.000 as qtd2, ;
		  From Tmp_Compos c, Tmp_Imgs p ;
		Select CrCompo2
			 Select c.cpros,uni1,uni2,uni3,sum(c.qtd1) as qtd1,sum(c.qtd2) as qtd2,sum(c.qtd3) as qtd3;
			   From CrCompo2 c ;
			 Select c.unicompos,sum(c.qtds) as qtds,p.colecoes as obscompos,sum(c.qtscons) as qtscons,p.cpros,;
			   From Tmp_Compos c, Tmp_Imgs p ;
		Select CrCompo2
			 Select c.cpros,c.uni1,c.uni2,c.uni3 ;
			   From CrCompo2 c ;
			 Select c.unicompos,sum(c.qtds) as qtds,c.mats as obscompos,sum(c.qtscons) as qtscons,p.cpros,;
			   From Tmp_Compos c, Tmp_Imgs p ;
		Select Crcompo1
				Insert Into CrCompo2 (cpros) values (CrCompo1.Cpros)
		Select c.cpros,c.uni1,c.uni2,c.uni3, c.Uni4  ;
		From CrCompo2 c ;
Select CrCompo
Select Tmp_Imgs
Select CrBranco
Append Memo Branco From (lcFigJpg) Overwrite
Select Tmp_Imgs
	Select Tmp_Imgs
	Select Tmp_Imgs
	Select Tmp_Imgs
	Select Space(10) as Linhas, Space(40) as DLinhas, Space(3) as CGrus, Space(20) as DGrus, Space(40) as Reffs, ;
	  From Tmp_Imgs a Left Join crMemo b On a.CPros = b.CPros ;
	Select crImpressao
		lcQuery = [Select a.Linhas, b.Descs as DLinhas, a.PVens, a.MoeVs, a.Reffs ] + ;
				    [From SigCdPro a Left Join SigCdLin b On a.Linhas = b.Linhas ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'LocalLin') < 1)
		lcQuery = [Select a.CGrus, a.Reffs, b.DGrus ] + ;
				    [From SigCdPro a, SigCdGrp b ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'LocalGru') < 1)
		lcQuery = [Select CPros, Qtds - QtBaixas as Qtds ] + ;
				    [From SigMvItn ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'LocalEestI') < 1)
			Select LocalEestI
				Select crImpressao
		lcQuery = [Select c.RClis, c.Conjuges, a.] + Iif(lnTip=1, [ContaOs], [ContaDs]) + [ as Contas, a.Obses ] + ;
					[From SigMvCab a, SigCdCli c ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'LocalEest') < 1)
	Select crImpressao
	Select Tmp_Imgs
	Select a.*, b.dGrus from &lcAlias a inner join crTmpGru b on b.cGrus = a.cGrus into cursor &lcAlias readwrite
	Select &lcAlias 
	Select &lcAlias
Select &lcAlias
Delete File &DelArq

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\relatorios\Formsigrepca.prg) - TRECHOS RELEVANTES PARA PASS SQL (1526 linhas total):

*-- Linhas 989 a 1007:
989:     *       lcTabela = Alias()
990:     *       Thisform.pcArqEmail = []
991:     *       Do form SigPrPdf With thisform        -> aqui: PUTFILE()
992:     *       Select (lcTabela)
993:     *       If !Empty(Thisform.pcArqEmail)
994:     *           If File(...) And Messagebox([Ja existe o arquivo ...],4+32+256) = 7
995:     *               Return .f.
996:     *           Endif
997:     *           If Inlist(Lower(Alltrim(JustExt(...))),[xls],[txt])
998:     *               ThisForm.DocumentoExcel()
999:     *           Else
1000:     *               lPrintPDFCreator = fGerPDFCreator(ThisForm)
1001:     *           Endif
1002:     *       Endif
1003:     *   O preparo dos dados vem antes (o Processamento do legado roda para os
1004:     *   tres ramos), e aqui ele eh explicito porque a exportacao acontece no
1005:     *   FORM e nao no BO - DocumentoExcel eh metodo do frmrelatorio, nao do
1006:     *   relatorio em si.
1007:     *   PUBLIC de proposito: ligado por BINDEVENT (regra CLAUDE.md #3).

*-- Linhas 1047 a 1065:
1047:             ENDIF
1048: 
1049:             IF loc_lProsseguir
1050:                 SELECT (loc_cCursor)
1051:                 GO TOP
1052: 
1053:                 *-- Legado: Thisform.pcArqEmail = [] + Do form SigPrPdf
1054:                 THIS.this_cArqEmail = PUTFILE("Salvar como...", "SigRePca", "XLS")
1055: 
1056:                 IF EMPTY(THIS.this_cArqEmail)
1057:                     loc_lProsseguir = .F.
1058:                 ENDIF
1059:             ENDIF
1060: 
1061:             IF loc_lProsseguir
1062:                 IF FILE(THIS.this_cArqEmail)
1063:                     IF !MsgConfirma("J" + CHR(225) + " existe o arquivo " + ;
1064:                             ALLTRIM(THIS.this_cArqEmail) + ". Deseja continuar?", ;
1065:                             "Gera" + CHR(231) + CHR(227) + "o Arquivo")

*-- Linhas 1071 a 1089:
1071:             IF loc_lProsseguir
1072:                 loc_cExt = LOWER(ALLTRIM(JUSTEXT(THIS.this_cArqEmail)))
1073:                 IF INLIST(loc_cExt, "xls", "txt")
1074:                     SELECT (loc_cCursor)
1075:                     IF THIS.DocumentoExcel()
1076:                         MsgInfo("Arquivo gerado:" + CHR(13) + ALLTRIM(THIS.this_cArqEmail), ;
1077:                             "Arquivos Email")
1078:                         THIS.this_oRelatorio.RegistrarAuditoria("ARQUIVO")
1079:                     ELSE
1080:                         MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel gravar o arquivo " + ;
1081:                             ALLTRIM(THIS.this_cArqEmail) + ".", "Arquivos Email")
1082:                     ENDIF
1083:                 ELSE
1084:                     *-- Ramo fGerPDFCreator do legado: o wrapper
1085:                     *   utils\fgerpdfcreator.prg NAO gera PDF (o PDFCreator nao
1086:                     *   foi portado). Avisar eh melhor que gravar arquivo com
1087:                     *   conteudo errado em silencio - a ausencia fica VISIVEL.
1088:                     MsgAviso("Gera" + CHR(231) + CHR(227) + "o de PDF n" + CHR(227) + ;
1089:                         "o dispon" + CHR(237) + "vel." + CHR(13) + ;


### BO (C:\4c\projeto\app\classes\sigrepcaBO.prg):
*==============================================================================
* SIGREPCABO.PRG
* Business Object para Relatorio de Impressoes (Etiquetas/Composicao de Produto)
*
* Herda de: RelatorioBase
* Form: Formsigrepca.prg
* Relatorio original: sigrepca.SCX / SigRePca.FRX (+ SigRePcd/Pcs/Pcb/Pcr/Pcz/
*   Pcg/Pcx/Pcy/Pc3.FRX, conforme a opcao escolhida em this_nTipoRelatorio)
*==============================================================================

DEFINE CLASS sigrepcaBO AS RelatorioBase

    *-- Identificacao do relatorio
    this_cTituloRelatorio   = ""

    *-- Parametros de entrada (Init legado: Lparameters pOpe, pNum, pEmp)
    this_cOperacao          = ""
    this_nNumero            = 0
    this_cEmpresa           = ""

    *-- Cursor de filtro (crCab5 no legado - preservado p/ as queries de SigMv*)
    this_cCursorFiltro      = "crCab5"

    *-- Opcao de relatorio (OpcRel.Value: 1 a 10)
    this_nTipoRelatorio     = 9

    *-- Checkboxes de opcoes de impressao (ThisForm.chkXxx.Value)
    this_lImpVenda          = .F.
    this_lImpCusto          = .F.
    this_lImpCompo          = .F.
    this_lImpRef            = .F.
    this_lDesc              = .F.
    this_lPeso              = .F.
    this_lImpFor            = .F.
    this_lImpObs            = .F.
    this_lCompo             = .F.

    *-- Cursor principal gerado por PrepararDados (varia conforme this_nTipoRelatorio)
    this_cCursorDados       = ""

    *-- Parametros carregados de SigCdPam/SigCdEmp (CarregarParametrosEtiqueta)
    this_cMoedaEtiqueta     = ""
    this_cNomeEmpresa       = ""

    *--------------------------------------------------------------------------
    * Init - Recebe os parametros de filtro (Operacao/Numero/Empresa) e monta
    *   o cursor crCab5, preservando o nome e as colunas do legado para as
    *   queries de SigMvCab/SigMvItn feitas nas fases seguintes.
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_cOperacao, par_nNumero, par_cEmpresa)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        THIS.this_cTabela          = ""
        THIS.this_cCampoChave      = ""
        THIS.this_cTituloRelatorio = "Impress" + CHR(245) + "es"

        THIS.this_cOperacao = IIF(TYPE("par_cOperacao") = "C", par_cOperacao, "")
        THIS.this_nNumero   = IIF(TYPE("par_nNumero") = "N", par_nNumero, 0)
        THIS.this_cEmpresa  = IIF(TYPE("par_cEmpresa") = "C", par_cEmpresa, "")

        TRY
            IF USED(THIS.this_cCursorFiltro)
                USE IN (THIS.this_cCursorFiltro)
            ENDIF

            CREATE CURSOR (THIS.this_cCursorFiltro) (Emps C(3), Dopes C(20), Numes N(6))

            INSERT INTO (THIS.this_cCursorFiltro) (Dopes, Numes, Emps) ;
                VALUES (THIS.this_cOperacao, THIS.this_nNumero, THIS.this_cEmpresa)

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigrepcaBO.Init")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        IF !loc_lSucesso
            RETURN .F.
        ENDIF

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera o cursor de filtro e todos os cursores de processamento
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED(THIS.this_cCursorFiltro)
            USE IN (THIS.this_cCursorFiltro)
        ENDIF
        IF !EMPTY(THIS.this_cCursorDados) AND USED(THIS.this_cCursorDados)
            USE IN (THIS.this_cCursorDados)
        ENDIF
        THIS.FecharCursoresProcessamento()
        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * FecharCursoresProcessamento - Fecha todos os cursores intermediarios
    * abertos por ExecutarProcessamento/MontarComposicao/MontarRelacaoSimplificada.
    * CrImagens NAO eh fechado aqui - pertence ao chamador (tela que seleciona
    * os produtos e abre este relatorio), nao a este BO.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FecharCursoresProcessamento()
        LOCAL loc_aCursores, loc_nI

        loc_aCursores = "crMemo,CsCabecalho,Tmp_Imgs,Tmp_Compos,CrCompo,CrCompo1,CrCompo2," + ;
            "CrBranco,crImpressao,crTmpGru,LocalLin,LocalGru,LocalEestI,LocalEest,LocalOpe," + ;
            "crSigCdProObs,cursor_4c_SigRepCaPam,cursor_4c_SigRepCaEmp,cursor_4c_SigRepCaCot"

        FOR loc_nI = 1 TO GETWORDCOUNT(loc_aCursores, ",")
            IF USED(GETWORDNUM(loc_aCursores, loc_nI, ","))
                USE IN (GETWORDNUM(loc_aCursores, loc_nI, ","))
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarParametrosEtiqueta - Le SigCdPam.moedetqs (moeda das etiquetas,
    * equivalente a crSigCdPam.MoedEtqs no legado) e SigCdEmp.razas (nome da
    * empresa informada no Init). SigCdPam e tabela de UMA linha, sem filtro
    * de empresa.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarParametrosEtiqueta()
        LOCAL loc_nResultado

        IF USED("cursor_4c_SigRepCaPam")
            USE IN cursor_4c_SigRepCaPam
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, "SELECT moedetqs FROM SigCdPam", "cursor_4c_SigRepCaPam")

        IF loc_nResultado >= 0 AND USED("cursor_4c_SigRepCaPam") AND RECCOUNT("cursor_4c_SigRepCaPam") > 0
            SELECT cursor_4c_SigRepCaPam
            GO TOP
            THIS.this_cMoedaEtiqueta = ALLTRIM(TratarNulo(moedetqs, ""))
            USE IN cursor_4c_SigRepCaPam
        ELSE
            THIS.this_cMensagemErro = "Par" + CHR(226) + "metros do sistema (SigCdPam) n" + CHR(227) + "o encontrados."
            RETURN .F.
        ENDIF

        THIS.this_cNomeEmpresa = ""
        IF !EMPTY(THIS.this_cEmpresa)
            IF USED("cursor_4c_SigRepCaEmp")
                USE IN cursor_4c_SigRepCaEmp
            ENDIF
            SQLEXEC(gnConnHandle, "SELECT razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(THIS.this_cEmpresa), "cursor_4c_SigRepCaEmp")
            IF USED("cursor_4c_SigRepCaEmp") AND RECCOUNT("cursor_4c_SigRepCaEmp") > 0
                SELECT cursor_4c_SigRepCaEmp
                GO TOP
                THIS.this_cNomeEmpresa = ALLTRIM(TratarNulo(razas, ""))
            ENDIF
            IF USED("cursor_4c_SigRepCaEmp")
                USE IN cursor_4c_SigRepCaEmp
            ENDIF
        ENDIF

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterCotacao - Cotacao da moeda, na data informada, em SigCdCot.
    * Equivalente a fBuscarCotacao(par_cMoeda, par_dData, poDataMgr) do legado.
    * Retorna 0 quando nao ha cotacao lancada - quem consome (ConverterValorMoeda)
    * e' responsavel por neutralizar o zero antes de dividir.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterCotacao(par_cMoeda, par_dData)
        LOCAL loc_nCotacao, loc_cMoeda, loc_dData, loc_cSQL, loc_nResultado
        loc_nCotacao = 0
        loc_cMoeda   = ALLTRIM(NVL(par_cMoeda, ""))
        loc_dData    = IIF(EMPTY(par_dData), DATE(), par_dData)

        IF EMPTY(loc_cMoeda)
            RETURN loc_nCotacao
        ENDIF

        IF USED("cursor_4c_SigRepCaCot")
            USE IN cursor_4c_SigRepCaCot
        ENDIF

        loc_cSQL = "SELECT valos, datas FROM SigCdCot WHERE cmoes = " + EscaparSQL(loc_cMoeda) + ;
            " AND datas <= " + FormatarDataSQL(loc_dData) + " ORDER BY datas DESC, horas DESC"

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRepCaCot")

        IF loc_nResultado > 0 AND USED("cursor_4c_SigRepCaCot") AND RECCOUNT("cursor_4c_SigRepCaCot") > 0
            SELECT cursor_4c_SigRepCaCot
            GO TOP
            loc_nCotacao = NVL(valos, 0)
        ENDIF

        IF USED("cursor_4c_SigRepCaCot")
            USE IN cursor_4c_SigRepCaCot
        ENDIF

        RETURN loc_nCotacao
    ENDFUNC

    *--------------------------------------------------------------------------
    * ConverterValorMoeda - Transcricao de Checagemvda (dump, linha 468-487).
    * Sem moeda de etiqueta configurada, devolve o valor/moeda original; com
    * moeda configurada, converte pela cotacao do dia. par_lRetornaValor = .T.
    * devolve o VALOR convertido; .F. devolve a MOEDA resultante.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ConverterValorMoeda(par_nValor, par_cMoedaOrigem, par_lRetornaValor)
        LOCAL loc_nValor, loc_cMoeda, loc_nCotacao, loc_nCotVen

        IF EMPTY(THIS.this_cMoedaEtiqueta)
            loc_nValor = par_nValor
            loc_cMoeda = par_cMoedaOrigem
        ELSE
            loc_nCotacao = THIS.ObterCotacao(THIS.this_cMoedaEtiqueta, DATE())
            loc_nCotVen  = THIS.ObterCotacao(par_cMoedaOrigem, DATE())
            loc_nValor = ROUND(par_nValor * IIF(loc_nCotVen = 0, 1, loc_nCotVen) / ;
                IIF(loc_nCotacao = 0, 1, loc_nCotacao), 2)
            loc_cMoeda = THIS.this_cMoedaEtiqueta
        ENDIF

        IF par_lRetornaValor
            RETURN loc_nValor
        ELSE
            RETURN loc_cMoeda
        ENDIF
    ENDFUNC

    *--------------------------------------------------------------------------
    * CursorQueryLocal - Equivalente a poDataMgr.CursorQuery(tabela, cursor,
    * campoFiltro, valorFiltro, campos). par_cCampoFiltro = .F. significa SEM
    * filtro (traz todas as linhas da tabela).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CursorQueryLocal(par_cTabela, par_cCursor, par_cCampoFiltro, par_uValorFiltro, par_cCampos)
        LOCAL loc_cSQL, loc_nResultado

        IF USED(par_cCursor)
            USE IN (par_cCursor)
        ENDIF

        IF VARTYPE(par_cCampoFiltro) = "L"
            loc_cSQL = "SELECT " + par_cCampos + " FROM " + par_cTabela
        ELSE
            DO CASE
            CASE VARTYPE(par_uValorFiltro) = "N"
                loc_cSQL = "SELECT " + par_cCampos + " FROM " + par_cTabela + ;
                    " WHERE " + par_cCampoFiltro + " = " + FormatarNumeroSQL(par_uValorFiltro, 0)
            OTHERWISE
                loc_cSQL = "SELECT " + par_cCampos + " FROM " + par_cTabela + ;
                    " WHERE " + par_cCampoFiltro + " = " + EscaparSQL(ALLTRIM(par_uValorFiltro))
            ENDCASE
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)

        RETURN (loc_nResultado >= 0 AND USED(par_cCursor))
    ENDFUNC

    *--------------------------------------------------------------------------
    * MontarCabecalho - Transcricao do bloco inicial de "processamento" (dump,
    * linha 576-602): cria crMemo (sempre vazio no legado - nunca populado) e
    * CsCabecalho, com o titulo/empresa/flags de impressao do cabecalho.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION MontarCabecalho()
        LOCAL loc_cTitulo

        IF USED("crMemo")
            USE IN crMemo
        ENDIF
        CREATE CURSOR crMemo (CPros C(14), ObsCompr M(4))

        IF USED("CsCabecalho")
            USE IN CsCabecalho
        ENDIF
        CREATE CURSOR CsCabecalho (cb_empresa C(80), cb_titulo C(80), ImpDesc L, ImpPeso L, Dopes C(20), ;
            Numes N(6), IClis C(10), RClis C(50), Conjuges C(50), Emps C(3), ;
            Obses M(4), ImpObsC L, ImpReff L)

        loc_cTitulo = IIF(THIS.this_nTipoRelatorio = 10, "Descritivo de Composi" + CHR(231) + CHR(227) + "o", "")

        INSERT INTO CsCabecalho (cb_empresa, cb_titulo, ImpDesc, ImpPeso, Emps, Dopes, Numes, ImpObsC, ImpReff) ;
            VALUES (THIS.this_cNomeEmpresa, loc_cTitulo, THIS.this_lDesc, THIS.this_lPeso, THIS.this_cEmpresa, ;
                    THIS.this_cOperacao, THIS.this_nNumero, THIS.this_lImpObs, THIS.this_lImpRef)

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * MontarCursorImagens - Transcricao do bloco Tmp_Imgs (dump, linha 604-627).
    * CrImagens e' cursor EXTERNO (populado por quem abre este relatorio, com
    * os produtos selecionados e Flag = 1) - este BO so' le.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION MontarCursorImagens()
        IF USED("Tmp_Imgs")
            USE IN Tmp_Imgs
        ENDIF

        SELECT a.cpros, a.dpros, a.linhas, a.colecoes, a.pvens, a.moevs, a.pesoms, a.moepvs, a.fvendas, a.pcuss, a.moecs, a.cbars, ;
               a.reffs, a.ifors, a.datas, a.cgrus, a.cunis, a.figjpgs, a.flag, a.tconvs, a.mconvs, a.imppreco, a.custofs, a.moecusfs, a.tpconvs, ;
               a.mpconvs, a.impcusto, a.impcompo, a.impreffor, a.ImpFor, a.dFors, 9999999999.99 AS Estoque, b.ObsCompr, 99999 AS pNum ;
          FROM CrImagens a LEFT JOIN crMemo b ON a.CPros = b.CPros ;
         WHERE a.flag = 1 ;
          INTO CURSOR Tmp_Imgs READWRITE

        SELECT Tmp_Imgs
        GO TOP
        IF EOF()
            USE IN Tmp_Imgs

            SELECT a.cpros, a.dpros, a.linhas, a.colecoes, a.pvens, a.moevs, a.pesoms, a.moepvs, a.fvendas, a.pcuss, a.moecs, a.cbars, ;
                   a.reffs, a.ifors, a.datas, a.cgrus, a.cunis, a.figjpgs, a.flag, a.tconvs, a.mconvs, a.imppreco, a.custofs, a.moecusfs, a.tpconvs, ;
                   a.mpconvs, a.impcusto, a.impcompo, a.impreffor, a.ImpFor, a.dFors, 9999999999.99 AS Estoque, b.ObsCompr, 99999 AS pNum ;
              FROM CrImagens a LEFT JOIN crMemo b ON a.CPros = b.CPros ;
              INTO CURSOR Tmp_Imgs READWRITE
        ENDIF

        UPDATE Tmp_Imgs SET Estoque = 0

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * MontarComposicao - Transcricao do DO CASE de composicao (dump, linha
    * 640-806): monta Tmp_Compos (SigPrCpo) e, conforme this_nTipoRelatorio,
    * a coluna CpComps/uni1..uni4 de crCompo. Indexa e relaciona com Tmp_Imgs.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION MontarComposicao()
        LOCAL loc_cPro, loc_cQtd, loc_nI, loc_cCpro, loc_nQtd, loc_cQtdIdx, ;
              loc_cUni1, loc_cUni2, loc_cUni3

        IF USED("Tmp_Compos")
            USE IN Tmp_Compos
        ENDIF
        IF USED("CrCompo")
            USE IN CrCompo
        ENDIF

        IF SQLEXEC(gnConnHandle, "SELECT a.cpros, a.unicompos, a.etiqs, a.qtds, a.qtscons, a.mats, a.obscompos, a.DCompos " + ;
                "FROM SigPrCpo a", "Tmp_Compos") < 0
            THIS.this_cMensagemErro = "Erro ao carregar composi" + CHR(231) + CHR(227) + "o (SigPrCpo)."
            RETURN .F.
        ENDIF

        DO CASE
        CASE THIS.this_nTipoRelatorio = 10
            SELECT p.CPros, c.DCompos, c.UniCompos, SUM(c.Qtds) AS Qtds ;
              FROM Tmp_Compos c, Tmp_Imgs p ;
             WHERE p.CPros = c.CPros AND c.Etiqs = "S" ;
             ORDER BY p.CPros, c.DCompos ;
             GROUP BY p.CPros, c.DCompos, c.UniCompos ;
              INTO CURSOR crCompo1

            CREATE CURSOR crCompo (CPros C(14), CpComps M(4))

            loc_cPro = REPLICATE(CHR(254), 14)
            SELECT crCompo1
            SCAN
                IF (loc_cPro <> crCompo1.CPros)
                    loc_cPro = crCompo1.CPros
                    INSERT INTO crCompo (CPros) VALUES (loc_cPro)
                ENDIF

                loc_cQtd = ALLTRIM(STR(crCompo1.Qtds, 9, 3))
                FOR loc_nI = 1 TO 2
                    IF (RIGHT(loc_cQtd, 1) = "0")
                        loc_cQtd = SUBSTR(loc_cQtd, 1, LEN(loc_cQtd) - 1)
                    ENDIF
                ENDFOR

                REPLACE CpComps WITH CpComps + PADR(loc_cQtd + " " + ALLTRIM(crCompo1.UniCompos) + ;
                    " - " + ALLTRIM(crCompo1.DCompos), 45) + CHR(13) IN crCompo
            ENDSCAN

            IF USED("crCompo1")
                USE IN crCompo1
            ENDIF

        CASE INLIST(THIS.this_nTipoRelatorio, 1, 2, 3, 7, 8, 9)
            SELECT c.unicompos, SUM(c.qtds) AS qtd, p.cpros, 000.000 AS qtd1, 000.000 AS qtd2, ;
                   000.000 AS qtd3, c.unicompos AS uni1, c.unicompos AS uni2, c.unicompos AS uni3 ;
              FROM Tmp_Compos c, Tmp_Imgs p ;
             WHERE p.cpros = c.cpros AND c.etiqs = "S" ;
             ORDER BY p.cpros ;
             GROUP BY 1, 3, 7, 8, 9 ;
              INTO CURSOR CrCompo2 READWRITE

            SELECT CrCompo2
            GO TOP

            loc_cCpro   = CrCompo2.cpros
            loc_nQtd    = 1
            loc_cQtdIdx = STR(loc_nQtd, 1)
            SCAN
                IF loc_cCpro <> CrCompo2.cpros
                    loc_nQtd    = 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                IF loc_nQtd < 4
                    REPLACE CrCompo2.qtd&loc_cQtdIdx WITH CrCompo2.qtd
                    REPLACE CrCompo2.uni&loc_cQtdIdx WITH CrCompo2.unicompos
                    IF loc_nQtd = 1
                        loc_cUni1 = CrCompo2.unicompos
                    ENDIF
                    IF loc_nQtd = 2
                        loc_cUni2 = CrCompo2.unicompos
                        REPLACE CrCompo2.uni1 WITH loc_cUni1
                    ENDIF
                    IF loc_nQtd = 3
                        loc_cUni3 = CrCompo2.unicompos
                        REPLACE CrCompo2.uni2 WITH loc_cUni2
                    ENDIF
                    loc_nQtd    = loc_nQtd + 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                loc_cCpro = CrCompo2.cpros
            ENDSCAN

            SELECT c.cpros, uni1, uni2, uni3, SUM(c.qtd1) AS qtd1, SUM(c.qtd2) AS qtd2, SUM(c.qtd3) AS qtd3 ;
              FROM CrCompo2 c ;
             GROUP BY 1, 2, 3, 4 ;
              INTO CURSOR CrCompo
            USE IN CrCompo2

        CASE INLIST(THIS.this_nTipoRelatorio, 4, 5)
            SELECT c.unicompos, SUM(c.qtds) AS qtds, p.colecoes AS obscompos, SUM(c.qtscons) AS qtscons, p.cpros, ;
                   SPACE(40) AS uni1, SPACE(40) AS uni2, SPACE(40) AS uni3 ;
              FROM Tmp_Compos c, Tmp_Imgs p ;
             WHERE p.cpros = c.cpros AND c.etiqs = "S" AND !EMPTY(p.colecoes) ;
             ORDER BY p.cpros ;
             GROUP BY 1, 3, 5 ;
              INTO CURSOR CrCompo1
            USE DBF("CrCompo1") ALIAS CrCompo2 AGAIN IN 0
            USE IN CrCompo1
            SELECT CrCompo2
            GO TOP

            loc_cCpro   = CrCompo2.cpros
            loc_nQtd    = 1
            loc_cQtdIdx = STR(loc_nQtd, 1)
            SCAN
                IF loc_cCpro <> CrCompo2.cpros
                    loc_nQtd    = 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                IF loc_nQtd < 4
                    REPLACE CrCompo2.uni&loc_cQtdIdx WITH (PADR(CrCompo2.obscompos, 10) + " " + ;
                        TRANSFORM(CrCompo2.qtds, "@Z 99999.999") + " " + PADR(CrCompo2.unicompos, 3) + " " + ;
                        TRANSFORM(CrCompo2.qtscons, "@Z 99999.999"))
                    IF loc_nQtd = 1
                        loc_cUni1 = (PADR(CrCompo2.obscompos, 10) + " " + TRANSFORM(CrCompo2.qtds, "@Z 99999.999") + ;
                            " " + PADR(CrCompo2.unicompos, 3) + " " + TRANSFORM(CrCompo2.qtscons, "@Z 99999.999"))
                    ENDIF
                    IF loc_nQtd = 2
                        loc_cUni2 = (PADR(CrCompo2.obscompos, 10) + " " + TRANSFORM(CrCompo2.qtds, "@Z 99999.999") + ;
                            " " + PADR(CrCompo2.unicompos, 3) + " " + TRANSFORM(CrCompo2.qtscons, "@Z 99999.999"))
                        REPLACE CrCompo2.uni1 WITH loc_cUni1
                    ENDIF
                    IF loc_nQtd = 3
                        loc_cUni3 = (PADR(CrCompo2.obscompos, 10) + " " + TRANSFORM(CrCompo2.qtds, "@Z 99999.999") + ;
                            " " + PADR(CrCompo2.unicompos, 3) + " " + TRANSFORM(CrCompo2.qtscons, "@Z 99999.999"))
                        REPLACE CrCompo2.uni2 WITH loc_cUni2
                    ENDIF
                    loc_nQtd    = loc_nQtd + 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                loc_cCpro = CrCompo2.cpros
            ENDSCAN

            SELECT c.cpros, c.uni1, c.uni2, c.uni3 ;
              FROM CrCompo2 c ;
             GROUP BY 1, 2, 3, 4 ;
              INTO CURSOR CrCompo
            USE IN CrCompo2

        CASE THIS.this_nTipoRelatorio = 6
            SELECT c.unicompos, SUM(c.qtds) AS qtds, c.mats AS obscompos, SUM(c.qtscons) AS qtscons, p.cpros, ;
                   SPACE(40) AS uni1, SPACE(40) AS uni2, SPACE(40) AS uni3, SPACE(40) AS uni4 ;
              FROM Tmp_Compos c, Tmp_Imgs p ;
             WHERE p.cpros = c.cpros AND c.etiqs = "S" ;
             ORDER BY p.cpros ;
             GROUP BY 1, 3, 5 ;
              INTO CURSOR CrCompo1

            CREATE CURSOR CrCompo2 (cpros C(14), Unicompos C(3), qtds N(8,3), uni1 C(40), ;
                Uni2 C(40), Uni3 C(40), uni4 C(40), qtscons N(8,3))
            INDEX ON cpros TAG cpros

            SELECT CrCompo1
            GO TOP
            loc_cCpro   = "  "
            loc_nQtd    = 1
            loc_cQtdIdx = STR(loc_nQtd, 1)
            SCAN
                IF loc_cCpro <> CrCompo1.cpros
                    loc_nQtd    = 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                    INSERT INTO CrCompo2 (cpros) VALUES (CrCompo1.Cpros)
                ENDIF
                IF loc_nQtd < 5 AND THIS.this_lCompo
                    REPLACE CrCompo2.uni&loc_cQtdIdx WITH (PADR(CrCompo1.obscompos, 10) + " " + ;
                        TRANSFORM(CrCompo1.qtds, "@Z 9999.999") + " " + PADR(CrCompo1.unicompos, 3) + " " + ;
                        TRANSFORM(CrCompo1.qtscons, "@Z 9999"))
                    loc_nQtd    = loc_nQtd + 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                loc_cCpro = CrCompo1.cpros
            ENDSCAN

            SELECT c.cpros, c.uni1, c.uni2, c.uni3, c.Uni4 ;
              FROM CrCompo2 c ;
             GROUP BY 1, 2, 3, 4, 5 ;
              INTO CURSOR CrCompo
            USE IN CrCompo2
            USE IN CrCompo1
        ENDCASE

        SELECT CrCompo
        INDEX ON Cpros TAG Cpros

        SELECT Tmp_Imgs
        SET RELATION TO cpros INTO CrCompo
        GO TOP

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * GerarImagensTemporarias - Transcricao do loop final de "processamento"
    * (dump, linha 811-849): converte valores/moeda de cada linha e grava a
    * foto (ou a imagem em branco) em Sys(2023)+"\TemprN.jpg", que o FRX
    * referencia pelo numero de sequencia (Tmp_Imgs.pNum).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE GerarImagensTemporarias()
        LOCAL loc_cFigJpg, loc_nNum, loc_cArquivo1, loc_nTConvs, loc_nTPConvs, ;
              loc_cMConvs, loc_cMPConvs, loc_cFoto

        loc_cFigJpg = gc_4c_CaminhoIcones + "brjpg.jpg"

        IF USED("CrBranco")
            USE IN CrBranco
        ENDIF
        CREATE CURSOR CrBranco (Branco M)
        SELECT CrBranco
        APPEND BLANK
        IF FILE(loc_cFigJpg)
            APPEND MEMO Branco FROM (loc_cFigJpg) OVERWRITE
        ENDIF

        SELECT Tmp_Imgs
        GO TOP
        loc_nNum = 1
        SCAN
            SELECT Tmp_Imgs
            loc_nTConvs  = THIS.ConverterValorMoeda(Tmp_Imgs.pvens, Tmp_Imgs.moevs, .T.)
            loc_nTPConvs = THIS.ConverterValorMoeda(Tmp_Imgs.custofs, Tmp_Imgs.moecusfs, .T.)
            loc_cMConvs  = THIS.ConverterValorMoeda(Tmp_Imgs.pvens, Tmp_Imgs.moevs, .F.)
            loc_cMPConvs = THIS.ConverterValorMoeda(Tmp_Imgs.custofs, Tmp_Imgs.moecusfs, .F.)

            SELECT Tmp_Imgs
            REPLACE Tmp_Imgs.tconvs    WITH loc_nTConvs ;
                    Tmp_Imgs.mconvs    WITH loc_cMConvs ;
                    Tmp_Imgs.tpconvs   WITH loc_nTPConvs ;
                    Tmp_Imgs.mpconvs   WITH loc_cMPConvs ;
                    Tmp_Imgs.imppreco  WITH IIF(THIS.this_lImpVenda, 1, 0) ;
                    Tmp_Imgs.impcusto  WITH IIF(THIS.this_lImpCusto, 1, 0) ;
                    Tmp_Imgs.impcompo  WITH IIF(THIS.this_lImpCompo, 1, 0) ;
                    Tmp_Imgs.impreffor WITH IIF(THIS.this_lImpRef, 1, 0) ;
                    Tmp_Imgs.ImpFor    WITH IIF(THIS.this_lImpFor, 1, 0) ;
                    Tmp_Imgs.pNum      WITH loc_nNum

            loc_cArquivo1 = SYS(2023) + "\Tempr" + ALLTRIM(STR(loc_nNum, 4)) + ".jpg"

            IF !EMPTY(Tmp_Imgs.figjpgs) AND !ISNULL(Tmp_Imgs.figjpgs) AND (LEN(ALLTRIM(Tmp_Imgs.figjpgs)) > 10)
                CLEAR RESOURCES
                loc_cFoto = STRCONV(STRTRAN(STRTRAN(STRTRAN(Tmp_Imgs.FigJpgs, ;
                    "data:image/png;base64,", ""), "data:image/jpeg;base64,", ""), "data:image/jpg;base64,", ""), 14)
                STRTOFILE(loc_cFoto, loc_cArquivo1)
            ELSE
                CLEAR RESOURCES
                IF USED("CrBranco")
                    COPY MEMO CrBranco.Branco TO (loc_cArquivo1)
                ENDIF
            ENDIF
            loc_nNum = loc_nNum + 1
        ENDSCAN
    ENDPROC

    *--------------------------------------------------------------------------
    * MontarRelacaoSimplificada - Transcricao do bloco "If (lnTpR = 5)" (dump,
    * linha 851-950): monta crImpressao enriquecido com Linha/Grande Grupo
    * (SigCdPro+SigCdLin+SigCdGrp) e, quando ha Operacao/Numero, com estoque
    * do pedido (SigMvItn) e cliente/conjuge (SigMvCab+SigCdCli).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION MontarRelacaoSimplificada()
        LOCAL loc_cQuery, loc_nResultado, loc_cEdn, loc_nTip, loc_nTvs, loc_cMvs

        IF USED("crImpressao")
            USE IN crImpressao
        ENDIF

        SELECT SPACE(10) AS Linhas, SPACE(40) AS DLinhas, SPACE(3) AS CGrus, SPACE(20) AS DGrus, SPACE(40) AS Reffs, ;
               a.CPros, a.DPros, 000000000.00 AS TConvs, SPACE(3) AS MConvs, 000000000.00 AS Qtds, b.ObsCompr ;
          FROM Tmp_Imgs a LEFT JOIN crMemo b ON a.CPros = b.CPros ;
         ORDER BY a.DPros ;
          INTO CURSOR crImpressao READWRITE

        SELECT crImpressao
        SCAN
            loc_cQuery = "SELECT a.Linhas, b.Descs AS DLinhas, a.PVens, a.MoeVs, a.Reffs " + ;
                "FROM SigCdPro a LEFT JOIN SigCdLin b ON a.Linhas = b.Linhas " + ;
                "WHERE a.CPros = " + EscaparSQL(crImpressao.CPros) + " ORDER BY a.Linhas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "LocalLin")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalLin)", "Erro")
                RETURN .F.
            ENDIF
            GO TOP IN LocalLin
            IF !EOF("LocalLin")
                loc_nTvs = THIS.ConverterValorMoeda(LocalLin.PVens, LocalLin.Moevs, .T.)
                loc_cMvs = THIS.ConverterValorMoeda(LocalLin.PVens, LocalLin.Moevs, .F.)

                REPLACE Linhas  WITH LocalLin.Linhas, ;
                        DLinhas WITH NVL(LocalLin.DLinhas, ""), ;
                        TConvs  WITH loc_nTvs, ;
                        MConvs  WITH loc_cMvs IN crImpressao
            ENDIF

            loc_cQuery = "SELECT a.CGrus, a.Reffs, b.DGrus " + ;
                "FROM SigCdPro a, SigCdGrp b " + ;
                "WHERE a.CPros = " + EscaparSQL(crImpressao.CPros) + " AND a.CGrus = b.CGrus ORDER BY a.CGrus"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "LocalGru")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalGru)", "Erro")
                RETURN .F.
            ENDIF
            GO TOP IN LocalGru
            IF !EOF("LocalGru")
                REPLACE CGrus WITH LocalGru.CGrus, ;
                        DGrus WITH LocalGru.DGrus, ;
                        Reffs WITH LocalGru.Reffs IN crImpressao
            ENDIF
        ENDSCAN

        IF !EMPTY(THIS.this_cOperacao) AND THIS.this_nNumero <> 0
            loc_cEdn = PADR(THIS.this_cEmpresa, 3) + PADR(THIS.this_cOperacao, 20) + STR(THIS.this_nNumero, 6)

            loc_cQuery = "SELECT CPros, Qtds - QtBaixas AS Qtds FROM SigMvItn WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "LocalEestI")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalEestI)", "Erro")
                RETURN .F.
            ENDIF
            GO TOP IN LocalEestI

            IF USED("LocalEestI") AND !EOF("LocalEestI")
                SELECT LocalEestI
                SCAN
                    SELECT crImpressao
                    GO TOP
                    LOCATE FOR CPros = LocalEestI.CPros
                    IF !EOF("crImpressao")
                        REPLACE Qtds WITH LocalEestI.Qtds IN crImpressao
                    ENDIF
                ENDSCAN
            ENDIF

            loc_nTip = 1
            IF !THIS.CursorQueryLocal("SigCdOpe", "LocalOpe", "Dopes", THIS.this_cOperacao, "Caixas, Opers, COpers")
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalOpe)", "Erro")
                RETURN .F.
            ENDIF
            IF (LocalOpe.Caixas = 1 AND LocalOpe.COpers = 1) OR ;
               (LocalOpe.Caixas <> 1 AND LocalOpe.Opers <> 1)
                loc_nTip = 2
            ENDIF

            loc_cQuery = "SELECT c.RClis, c.Conjuges, a." + IIF(loc_nTip = 1, "ContaOs", "ContaDs") + " AS Contas, a.Obses " + ;
                "FROM SigMvCab a, SigCdCli c " + ;
                "WHERE a.EmpDopNums = " + EscaparSQL(loc_cEdn) + " AND a." + IIF(loc_nTip = 1, "ContaOs", "ContaDs") + ;
                " = c.IClis ORDER BY c.RClis"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "LocalEest")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalEest)", "Erro")
                RETURN .F.
            ENDIF
            GO TOP IN LocalEest
            IF !EOF("LocalEest")
                REPLACE IClis    WITH LocalEest.Contas, ;
                        RClis    WITH LocalEest.RClis, ;
                        Conjuges WITH LocalEest.Conjuges, ;
                        Obses    WITH NVL(LocalEest.Obses, "") IN csCabecalho
            ENDIF
        ENDIF

        SELECT crImpressao
        INDEX ON Linhas + CGrus + DPros TAG Ordem

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * AplicarAgrupamentoGrandeGrupo - Transcricao do bloco "If (lnTpR = 9)"
    * (dump, linha 957-961): acrescenta a descricao do Grande Grupo (dGrus)
    * ao cursor final via INNER JOIN com SigCdGrp.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION AplicarAgrupamentoGrandeGrupo(par_cAlias)
        IF !THIS.CursorQueryLocal("SigCdGrp", "crTmpGru", .F., .F., "cGrus, dGrus")
            THIS.this_cMensagemErro = "Erro ao carregar Grande Grupo (SigCdGrp)."
            RETURN .F.
        ENDIF

        SELECT a.*, b.dGrus FROM &par_cAlias a INNER JOIN crTmpGru b ON b.cGrus = a.cGrus INTO CURSOR &par_cAlias READWRITE
        SELECT (par_cAlias)
        INDEX ON dGrus + dPros TAG Ordem

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * AplicarObservacoesCompra - Transcricao do bloco final de "processamento"
    * (dump, linha 963-976): le SigCdPro.ObsCompras linha a linha. A permissao
    * (fChecaAcesso/Visible) e' preocupacao do Form (PILAR 3); aqui so' o
    * criterio de dado (this_lImpObs) decide se o enriquecimento roda.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION AplicarObservacoesCompra(par_cAlias)
        LOCAL loc_cCprosObs

        SELECT (par_cAlias)
        SCAN
            loc_cCprosObs = EVALUATE(par_cAlias + ".Cpros")

            IF !THIS.CursorQueryLocal("SigCdPro", "crSigCdProObs", "cPros", loc_cCprosObs, "ObsCompras")
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - crSigCdProObs)", "Erro")
                RETURN .F.
            ENDIF

            SELECT (par_cAlias)
            REPLACE ObsCompr WITH NVL(crSigCdProObs.ObsCompras, "")
        ENDSCAN

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * ExecutarProcessamento - Orquestra a transcricao de "processamento"
    * (dump, linha 575-981). CrImagens tem de existir - e' populado por quem
    * abre este relatorio (tela de selecao de produtos), nao por este BO.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ExecutarProcessamento()
        LOCAL loc_cAliasFinal

        IF !USED("CrImagens")
            THIS.this_cMensagemErro = "Cursor CrImagens n" + CHR(227) + "o encontrado. Esta tela deve ser " + ;
                "aberta a partir da sele" + CHR(231) + CHR(227) + "o de produtos para impress" + CHR(227) + "o."
            RETURN .F.
        ENDIF

        IF !THIS.MontarCabecalho()
            RETURN .F.
        ENDIF

        IF !THIS.MontarCursorImagens()
            RETURN .F.
        ENDIF

        IF !THIS.MontarComposicao()
            RETURN .F.
        ENDIF

        THIS.GerarImagensTemporarias()

        IF THIS.this_nTipoRelatorio = 5
            IF !THIS.MontarRelacaoSimplificada()
                RETURN .F.
            ENDIF
            loc_cAliasFinal = "crImpressao"
        ELSE
            loc_cAliasFinal = "Tmp_Imgs"
        ENDIF

        IF THIS.this_nTipoRelatorio = 9
            IF !THIS.AplicarAgrupamentoGrandeGrupo(loc_cAliasFinal)
                RETURN .F.
            ENDIF
        ENDIF

        IF THIS.this_lImpObs
            IF !THIS.AplicarObservacoesCompra(loc_cAliasFinal)
                RETURN .F.
            ENDIF
        ENDIF

        SELECT (loc_cAliasFinal)
        GO TOP

        THIS.this_cCursorDados = loc_cAliasFinal
        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * PrepararDados - Override de RelatorioBase. Carrega os parametros de
    * moeda/empresa e executa o processamento completo (Checagemvda+Processamento
    * do legado), deixando o cursor final em THIS.this_cCursorDados.
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF THIS.CarregarParametrosEtiqueta()
                loc_lSucesso = THIS.ExecutarProcessamento()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro em PrepararDados")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterNomeFRX - FRX varia conforme a opcao de relatorio (OpcRel.Value no
    * legado, this_nTipoRelatorio aqui). Transcricao 1:1 dos Do Case de
    * documento/impressao/visualizacao (dump, linha 493-514/524-545/987-1008).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterNomeFRX()
        DO CASE
        CASE THIS.this_nTipoRelatorio = 1
            RETURN "SigRePca"
        CASE THIS.this_nTipoRelatorio = 2
            RETURN "SigRePcd"
        CASE THIS.this_nTipoRelatorio = 3
            RETURN "SigRePcs"
        CASE THIS.this_nTipoRelatorio = 4
            RETURN "SigRePcb"
        CASE THIS.this_nTipoRelatorio = 5
            RETURN "SigRePcr"
        CASE THIS.this_nTipoRelatorio = 6
            RETURN "SigRePcz"
        CASE THIS.this_nTipoRelatorio = 7
            RETURN "SigRePcg"
        CASE THIS.this_nTipoRelatorio = 8
            RETURN "SigRePcx"
        CASE THIS.this_nTipoRelatorio = 9
            RETURN "SigRePcy"
        CASE THIS.this_nTipoRelatorio = 10
            RETURN "SigRePc3"
        ENDCASE
        RETURN "SigRePcy"
    ENDFUNC

    *--------------------------------------------------------------------------
    * LimparArquivosTemporarios - Transcricao de "DelArq = Sys(2023)+'\Tempr*.jpg'
    * / Delete File &DelArq", repetido nas 3 rotinas de saida do legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparArquivosTemporarios()
        LOCAL loc_cPadrao
        loc_cPadrao = SYS(2023) + "\Tempr*.jpg"
        TRY
            DELETE FILE (loc_cPadrao)
        CATCH
            *-- nao ha arquivos temporarios a remover - ignora (mesmo criterio
            *   silencioso de RelatorioBase.ReportFormIsolado)
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarSaida - Funil unico das tres saidas (PREVIEW / PRINTER_PROMPT /
    * PRINTER). Reproduz o que o btnReport.Click do frmrelatorio faz ANTES de
    * chamar Visualizacao/Impressao: "llRet = ThisForm.Processamento()" e, so
    * se deu certo, "If (Used() And Not Eof())". Sem a guarda de cursor o
    * preview abre em branco e a impressora cospe pagina vazia, sem aviso.
    * O FRX vai com CAMINHO COMPLETO (gc_4c_CaminhoReports): os .frx vivem em
    * projeto\app\reports e "REPORT FORM SigRePcy" (nome nu) procura no
    * diretorio corrente, que eh projeto\app\start.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ExecutarSaida(par_cModo)
        LOCAL loc_lSucesso, loc_cFRX, loc_cCursor

        loc_lSucesso = .F.

        IF THIS.PrepararDados()
            loc_cCursor = THIS.this_cCursorDados

            IF EMPTY(loc_cCursor) OR !USED(loc_cCursor) OR RECCOUNT(loc_cCursor) = 0
                MsgAviso("Nenhum registro encontrado para as op" + CHR(231) + CHR(245) + ;
                    "es informadas.", THIS.this_cTituloRelatorio)
            ELSE
                loc_cFRX = FULLPATH(gc_4c_CaminhoReports + THIS.ObterNomeFRX() + ".frx")

                IF !FILE(loc_cFRX)
                    THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + ;
                        "rio n" + CHR(227) + "o encontrado: " + loc_cFRX
                ELSE
                    SELECT (loc_cCursor)
                    GO TOP
                    loc_lSucesso = THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                ENDIF
            ENDIF
        ENDIF

        THIS.LimparArquivosTemporarios()

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Transcricao de "visualizacao" (dump, linha 986-1012):
    * prepara os dados e exibe o relatorio em preview.
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        RETURN THIS.ExecutarSaida("PREVIEW")
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Transcricao de "impressao" (dump, linha 521-549): prepara os
    * dados e imprime com a caixa de dialogo de selecao de impressora.
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        RETURN THIS.ExecutarSaida("PRINTER_PROMPT")
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirSemDialogo - Transcricao de "documento" (dump, linha 490-518):
    * prepara os dados e imprime direto na impressora padrao, sem dialogo.
    * ATENCAO: no legado esse "PROCEDURE documento" eh codigo ORFAO - o
    * btnReport.Click do frmrelatorio so o chama em linhas COMENTADAS (*!*, no
    * bloco desativado do PDFCreator), e o botao 3 ("Arquivos Email") roda
    * DocumentoExcel. Por isso o form migrado NAO liga botao nenhum aqui; o
    * metodo fica disponivel para impressao direta programatica.
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirSemDialogo()
        RETURN THIS.ExecutarSaida("PRINTER")
    ENDPROC


    *--------------------------------------------------------------------------
    * GerarExcel - Exporta relatorio para arquivo ASCII (Excel) (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "sigrepca_" + ;
                                   STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO FILE (loc_cArquivo) NOCONSOLE ASCII
                    IF FILE(loc_cArquivo)
                        MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                    ENDIF
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

