# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (9)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CEMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CPROS, EMPGRUESTS, DATAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'EMPDOPNUMS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CPROS, EMPGRUESTS, DATAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'NDOPES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CPROS, EMPGRUESTS, DATAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DOPES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CPROS, EMPGRUESTS, DATAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CODIGOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CPROS, EMPGRUESTS, DATAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'IPIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CPROS, EMPGRUESTS, DATAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'COTAS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CPROS, EMPGRUESTS, DATAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'GRUPOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CPROS, EMPGRUESTS, DATAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ICLIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CPROS, EMPGRUESTS, DATAS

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
Select TmpRelat 
lcQuery = [Select CPros, DPros, CUnis, ClFiscals, AliqIpis ] + ;
		    [From SigCdPro ] + ;
If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigCdPro') < 1)
Select crSigCdPro
	oProg.Update(.t.)
	lcQuery = [Select Top 1 EmpGruEsts, Cpros, cIdChaves, Sqtds ] + ;
			    [From SigMvHst ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigMvHst') < 1)
	Select crSigMvHst
		Insert Into TmpRelat (Ordem, Cpros, DPros, Datas, SQtds, Observa, Cunis, Ficha, ImpFicha) ;
	lcQuery = [Select EmpGruEsts, Cpros, cIdChaves, EmpOs, Dopes, Numes, ] + ;
			    [From SigMvHst ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigMvHst') < 1)
	Select crSigMvHst
		Select crSigMvCab
		Insert Into TmpRelat (Ordem, Cpros, DPros, Datas, Qtds, Opers, SQtds, Notas, CFis, ;
Select TmpRelat

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\relatorios\Formsigrem3s.prg) - TRECHOS RELEVANTES PARA PASS SQL (1963 linhas total):

*-- Linhas 990 a 1008:
990:     *  Conta   : fAcessoContas(Usuar, Grupo, "C"/"D", ...) -> SigCdCli
991:     *            FILTRADO pelo Grupo de Estoque (a.Grupos = PADR(grupo, 10)),
992:     *            que eh o vinculo real Grupo Contabil -> Conta (ver
993:     *            utils\functions.prg, fAcessoContas: Inner Join SigCdGcr b
994:     *            On a.Grupos = b.Codigos And a.Grupos = <grupo>).
995:     *==========================================================================
996: 
997:     *--------------------------------------------------------------------------
998:     * DescricaoBloqueada - Reproduz o PROCEDURE When dos campos de DESCRICAO
999:     *   Legado: "Return Empty(<campo de codigo>.Value)" em
1000:     *   MatInicial.Get_dproduto, MatFinal.Get_dproduto, get_Ds_GrEstoque e
1001:     *   get_ds_estoque. Com o codigo preenchido a descricao eh apenas
1002:     *   EXIBICAO: nao valida e nao abre picker.
1003:     *--------------------------------------------------------------------------
1004:     PROTECTED FUNCTION DescricaoBloqueada(par_oTxtCod)
1005:         LOCAL loc_lBloqueada
1006:         loc_lBloqueada = .F.
1007:         IF VARTYPE(par_oTxtCod) = "O"
1008:             loc_lBloqueada = !EMPTY(ALLTRIM(par_oTxtCod.Value))

*-- Linhas 1035 a 1060:
1035:                 USE IN (par_cCursor)
1036:             ENDIF
1037: 
1038:             loc_cSQL = "SELECT TOP 1 " + par_cColCod + ", " + par_cColDesc + ;
1039:                        " FROM " + par_cTabela + ;
1040:                        " WHERE " + par_cCampoBusca + " = " + EscaparSQL(par_cValor) + ;
1041:                        loc_cWhere
1042:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)
1043: 
1044:             IF loc_nResult > 0 AND USED(par_cCursor) AND RECCOUNT(par_cCursor) > 0
1045:                 SELECT (par_cCursor)
1046:                 GO TOP
1047:                 par_oTxtCod.Value  = ALLTRIM(EVALUATE(par_cCursor + "." + par_cColCod))
1048:                 par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCursor + "." + par_cColDesc))
1049:                 *-- O legado fecha todo Valid com Refresh nos dois campos do par
1050:                 par_oTxtCod.Refresh()
1051:                 par_oTxtDesc.Refresh()
1052:                 loc_lAchou = .T.
1053:             ENDIF
1054: 
1055:             IF USED(par_cCursor)
1056:                 USE IN (par_cCursor)
1057:             ENDIF
1058:         CATCH TO loc_oErro
1059:             MsgErro(loc_oErro.Message + CHR(13) + ;
1060:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;

*-- Linhas 1099 a 1117:
1099:                 ENDIF
1100: 
1101:                 IF loc_oBusca.this_lSelecionou AND USED(par_cCursor)
1102:                     SELECT (par_cCursor)
1103:                     par_oTxtCod.Value  = ALLTRIM(EVALUATE(par_cCursor + "." + par_cColCod))
1104:                     par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCursor + "." + par_cColDesc))
1105:                     par_oTxtCod.Refresh()
1106:                     par_oTxtDesc.Refresh()
1107:                 ENDIF
1108: 
1109:                 loc_oBusca.Release()
1110:             ENDIF
1111:         CATCH TO loc_oErro
1112:             MsgErro(loc_oErro.Message + CHR(13) + ;
1113:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1114:                 "Procedure: " + loc_oErro.Procedure, "Erro")
1115:         ENDTRY
1116: 
1117:         IF USED(par_cCursor)

*-- Linhas 1131 a 1149:
1131:         loc_cFiltro = ""
1132:         loc_cGrupo  = ALLTRIM(THIS.pgf_4c_Paginas.Page1.txt_4c__Cd_GrEstoque.Value)
1133:         IF !EMPTY(loc_cGrupo)
1134:             loc_cFiltro = "grupos = " + EscaparSQL(PADR(loc_cGrupo, 10))
1135:         ENDIF
1136:         RETURN loc_cFiltro
1137:     ENDFUNC
1138: 
1139:     *==========================================================================
1140:     *  HANDLERS DE TECLADO
1141:     *  F4(115) abre o picker; Enter(13)/Tab(9) valida o que foi digitado
1142:     *  (equivalente ao Valid do legado). Regra #47: handler ligado a "KeyPress"
1143:     *  SEMPRE testa par_nKeyCode antes de abrir o dialogo - sem esse teste o
1144:     *  picker subiria a cada tecla digitada.
1145:     *==========================================================================
1146: 
1147:     PROCEDURE TeclaProdInicialCod(par_nKeyCode, par_nShiftAltCtrl)
1148:         IF par_nKeyCode = 115
1149:             THIS.AbrirBuscaProdInicial()

*-- Linhas 1525 a 1545:
1525:                 IF USED("cursor_4c_Sigrem3sCliChk")
1526:                     USE IN cursor_4c_Sigrem3sCliChk
1527:                 ENDIF
1528:                 loc_cSQL = "SELECT TOP 1 iclis FROM SigCdCli WHERE iclis = " + ;
1529:                            EscaparSQL(loc_cConta) + " AND (" + loc_cFiltro + ")"
1530:                 loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Sigrem3sCliChk")
1531:                 IF loc_nResult > 0 AND USED("cursor_4c_Sigrem3sCliChk")
1532:                     loc_lValida = (RECCOUNT("cursor_4c_Sigrem3sCliChk") > 0)
1533:                 ENDIF
1534:                 IF USED("cursor_4c_Sigrem3sCliChk")
1535:                     USE IN cursor_4c_Sigrem3sCliChk
1536:                 ENDIF
1537:             CATCH TO loc_oErro
1538:                 MsgErro(loc_oErro.Message + CHR(13) + ;
1539:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1540:                     "Procedure: " + loc_oErro.Procedure, "Erro")
1541:             ENDTRY
1542: 
1543:             IF !loc_lValida
1544:                 loc_oPagina.txt_4c__cd_estoque.Value = ""
1545:                 loc_oPagina.txt_4c__ds_estoque.Value = ""


### BO (C:\4c\projeto\app\classes\sigrem3sBO.prg):
*==============================================================================
* SIGREM3SBO.PRG
* Business Object para Impressao da Ficha Modelo 3 (RCPE)
*
* Herda de: RelatorioBase
* Form: Formsigrem3s.prg
* Relatorio original: sigrem3s.SCX / SigReM3s.FRX
*==============================================================================

DEFINE CLASS sigrem3sBO AS RelatorioBase

    *-- Identificacao do relatorio
    this_cArquivoRelatorio   = "SigReM3s"
    this_cTituloRelatorio    = ""

    *-- Filtros de parametro do formulario (SIGREM3S.MatInicial / MatFinal)
    this_cProdutoInicial     = ""
    this_cDsProdutoInicial   = ""
    this_cProdutoFinal       = ""
    this_cDsProdutoFinal     = ""

    *-- Filtros de parametro do formulario (SIGREM3S.DataInicial / DataFinal)
    this_dDataInicial        = {}
    this_dDataFinal          = {}

    *-- Filtros de parametro do formulario (SIGREM3S.get_Cd_GrEstoque / get_Ds_GrEstoque)
    this_cCdGrEstoque        = ""
    this_cDsGrEstoque        = ""

    *-- Filtros de parametro do formulario (SIGREM3S.get_cd_estoque / get_ds_estoque)
    this_cCdEstoque          = ""
    this_cDsEstoque          = ""

    *-- Filtro de parametro do formulario (SIGREM3S.Ficha.Get_Ficha)
    this_nFicha              = 0

    *-- Estado / controle - carregado de SigCdPam no Init, usado como fallback
    *-- quando this_cCdGrEstoque/this_cCdEstoque nao sao informados pelo usuario
    this_cGrupoEstPadrao     = ""
    this_cContaEstPadrao     = ""

    *-- Cursor principal gerado por PrepararDados - mesmo nome do legado
    *-- (TmpRelat), porque SigReM3s.FRX consome essas colunas diretamente
    this_cCursorDados        = "TmpRelat"

    *--------------------------------------------------------------------------
    * Init - Carrega GrupoEsts/ContaEsts de SigCdPam (fallback de filtro)
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_nResult, loc_oErro

        THIS.this_cTabela          = ""
        THIS.this_cCampoChave      = ""
        THIS.this_cTituloRelatorio = "Impress" + CHR(227) + "o da Ficha Modelo 3"

        TRY
            IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT TOP 1 grupoests, contaests FROM SigCdPam", ;
                    "cursor_4c_Sigrem3sPam")

                IF loc_nResult > 0
                    SELECT cursor_4c_Sigrem3sPam
                    IF !EOF()
                        THIS.this_cGrupoEstPadrao = ALLTRIM(grupoests)
                        THIS.this_cContaEstPadrao = ALLTRIM(contaests)
                    ENDIF
                    USE IN cursor_4c_Sigrem3sPam
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            *-- Falha ao buscar o parametro padrao nao e fatal: o filtro informado
            *-- pelo usuario (this_cCdGrEstoque/this_cCdEstoque) continua valendo
            MsgErro(loc_oErro.Message, "sigrem3sBO.Init")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Equivalente ao PROCEDURE processamento do legado.
    * Monta o cursor TmpRelat (mesmo nome/estrutura do legado, consumido
    * diretamente pelo SigReM3s.FRX) com o historico de movimentacao
    * (SigMvHst) do produto, encadeando Nota Fiscal/CFOP/IPI por operacao.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION PrepararDados()
        LOCAL loc_lSucesso, loc_cProdI, loc_cProdF, loc_dDataI, loc_dDataF
        LOCAL loc_cGrupo, loc_cConta, loc_nFicha, loc_cEmpresa, loc_cChave
        LOCAL loc_cSQL, loc_nResultado, loc_oBarra
        LOCAL loc_cCFis, loc_cSerie, loc_cEspecie, loc_cNota, loc_cEdn
        LOCAL loc_nTotal, loc_nTotCi, loc_nIpi, loc_nDig, loc_nNdp
        LOCAL loc_tLimiteAnt, loc_tDatFim

        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        loc_cProdI  = THIS.this_cProdutoInicial
        loc_cProdF  = THIS.this_cProdutoFinal
        loc_dDataI  = THIS.this_dDataInicial
        loc_dDataF  = THIS.this_dDataFinal
        loc_cGrupo  = THIS.this_cCdGrEstoque
        loc_cConta  = THIS.this_cCdEstoque
        loc_nFicha  = THIS.this_nFicha
        loc_cEmpresa = PADR(ALLTRIM(go_4c_Sistema.cCodEmpresa), 3)

        IF EMPTY(loc_dDataI) OR EMPTY(loc_dDataF)
            THIS.this_cMensagemErro = "Informe o per" + CHR(237) + "odo (Data Inicial e Data Final)."
            RETURN .F.
        ENDIF

        *-- Dados da empresa (cursor "SigCdEmp" - mesmo alias que o legado usa
        *-- e que o FRX consulta diretamente no cabecalho: Cgcs/Faxs/RazSocs/Tel1s)
        IF USED("SigCdEmp")
            USE IN SigCdEmp
        ENDIF
        loc_cSQL = "SELECT Cemps, Cgcs, Faxs, RazSocs, Tel1s FROM SigCdEmp" + ;
            " WHERE Cemps = " + EscaparSQL(loc_cEmpresa)
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "SigCdEmp")
        IF loc_nResultado < 0
            THIS.this_cMensagemErro = "Erro ao carregar dados da empresa."
            RETURN .F.
        ENDIF

        *-- Cursor principal - mesma estrutura/indice do legado (TmpRelat)
        IF USED("TmpRelat")
            USE IN TmpRelat
        ENDIF
        CREATE CURSOR TmpRelat (Ordem N(1), Cpros C(14), Dpros C(40), Datas D, Observa C(50), ;
            Qtds N(12,3), Opers C(1), SQtds N(12,3), Notas C(6), CFis C(5), ;
            Series C(3), Valor N(14,6), CUnis C(3), Ficha N(6), Ipi N(12,2), ;
            Especie C(6), Prod C(2), ImpFicha L, Quebra C(6), Peso N(12,2))
        SELECT TmpRelat
        INDEX ON Cpros + STR(Ordem, 1) + DTOS(Datas) TAG Ordem

        *-- Chave de busca (Empresa+Grupo+Conta) - cai no padrao do SigCdPam
        *-- quando Grupo/Conta nao sao informados pelo usuario (fallback do Init)
        IF !EMPTY(loc_cGrupo + loc_cConta)
            loc_cChave = loc_cEmpresa + PADR(loc_cGrupo, 10) + PADR(loc_cConta, 10)
        ELSE
            loc_cChave = loc_cEmpresa + PADR(THIS.this_cGrupoEstPadrao, 10) + ;
                PADR(THIS.this_cContaEstPadrao, 10)
        ENDIF

        *-- Produtos da faixa informada
        IF USED("crSigCdPro")
            USE IN crSigCdPro
        ENDIF
        loc_cSQL = "SELECT CPros, DPros, CUnis, ClFiscals, AliqIpis FROM SigCdPro" + ;
            " WHERE CPros BETWEEN " + EscaparSQL(loc_cProdI) + ;
            " AND " + EscaparSQL(loc_cProdF) + ;
            " ORDER BY CPros"
        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdPro")
        IF loc_nResultado < 1
            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdPro)")
            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdPro)"
            RETURN .F.
        ENDIF

        SELECT crSigCdPro
        loc_oBarra = CREATEOBJECT("fwprogressbar", "Processando Dados do Cursor...", RECCOUNT())
        IF VARTYPE(loc_oBarra) = "O"
            loc_oBarra.Show()
        ENDIF

        SCAN
            IF VARTYPE(loc_oBarra) = "O"
                loc_oBarra.Update(.T.)
            ENDIF

            *-- 1) Saldo de transporte - ultimo registro ANTES do periodo
            loc_tLimiteAnt = DATETIME(YEAR(loc_dDataI - 1), MONTH(loc_dDataI - 1), ;
                DAY(loc_dDataI - 1), 23, 59, 59)

            IF USED("crSigMvHst")
                USE IN crSigMvHst
            ENDIF
            loc_cSQL = "SELECT TOP 1 EmpGruEsts, Cpros, cIdChaves, Sqtds FROM SigMvHst" + ;
                " WHERE EmpGruEsts = " + EscaparSQL(loc_cChave) + ;
                " AND CPros = " + EscaparSQL(crSigCdPro.CPros) + ;
                " AND Datas < " + FormatarDataSQL(loc_tLimiteAnt) + ;
                " ORDER BY EmpGruEsts ASC, Cpros ASC, cIdChaves DESC"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvHst")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvHst)")
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvHst)"
                IF VARTYPE(loc_oBarra) = "O"
                    loc_oBarra.Release()
                ENDIF
                RETURN .F.
            ENDIF

            SELECT crSigMvHst
            GO TOP
            IF !EOF("crSigMvHst")
                INSERT INTO TmpRelat (Ordem, Cpros, DPros, Datas, SQtds, Observa, Cunis, Ficha, ImpFicha) ;
                    VALUES (1, crSigMvHst.Cpros, crSigCdPro.DPros, loc_dDataI - 1, crSigMvHst.SQtds, ;
                        "Saldo de Transporte", crSigCdPro.Cunis, loc_nFicha, .F.)
            ENDIF

            *-- 2) Movimentos DENTRO do periodo
            loc_tDatFim = DATETIME(YEAR(loc_dDataF), MONTH(loc_dDataF), DAY(loc_dDataF), 23, 59, 59)

            IF USED("crSigMvHst")
                USE IN crSigMvHst
            ENDIF
            loc_cSQL = "SELECT EmpGruEsts, Cpros, cIdChaves, EmpOs, Dopes, Numes," + ;
                " UnitMeds, Qtds, Units, MoedMeds, Datas, Opers, SQtds FROM SigMvHst" + ;
                " WHERE EmpGruEsts = " + EscaparSQL(loc_cChave) + ;
                " AND CPros = " + EscaparSQL(crSigCdPro.CPros) + ;
                " AND Datas BETWEEN " + FormatarDataSQL(loc_dDataI) + ;
                " AND " + FormatarDataSQL(loc_tDatFim) + ;
                " ORDER BY EmpGruEsts, Cpros, cIdChaves"
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvHst")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvHst)")
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvHst)"
                IF VARTYPE(loc_oBarra) = "O"
                    loc_oBarra.Release()
                ENDIF
                RETURN .F.
            ENDIF

            SELECT crSigMvHst
            SCAN
                loc_cCFis    = ""
                loc_cSerie   = ""
                loc_cEspecie = ""
                loc_cNota    = ""

                *-- Documento (EmpOs+Dopes+Numes) que originou o movimento
                loc_cEdn = PADR(crSigMvHst.EmpOs, 3) + PADR(crSigMvHst.Dopes, 20) + STR(crSigMvHst.Numes, 6)

                IF USED("crSigMvCab")
                    USE IN crSigMvCab
                ENDIF
                loc_cSQL = "SELECT Emps, Dopes, Numes, Notas FROM SigMvCab" + ;
                    " WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvCab")
                IF loc_nResultado < 0
                    MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvCab)")
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvCab)"
                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Release()
                    ENDIF
                    RETURN .F.
                ENDIF

                SELECT crSigMvCab
                GO TOP
                IF !EOF("crSigMvCab")
                    IF !EMPTY(crSigMvCab.Notas)
                        loc_cNota = crSigMvCab.Notas
                    ELSE
                        *-- Operacao com subnivel: busca a Nota Fiscal do subnivel
                        loc_cEdn = PADR(crSigMvCab.Emps, 3) + PADR(crSigMvCab.Dopes, 20) + STR(crSigMvCab.Numes, 6)

                        IF USED("crSigMvPec")
                            USE IN crSigMvPec
                        ENDIF
                        loc_cSQL = "SELECT Codigos, Numes FROM SigMvPec" + ;
                            " WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvPec")
                        IF loc_nResultado < 0
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvPec)")
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvPec)"
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Release()
                            ENDIF
                            RETURN .F.
                        ENDIF

                        loc_nNdp = INT(VAL(SUBSTR(crSigMvPec.Codigos, 1, 4)))

                        IF USED("crSigCdOpe")
                            USE IN crSigCdOpe
                        ENDIF
                        loc_cSQL = "SELECT Dopes FROM SigCdOpe WHERE NDopes = " + FormatarNumeroSQL(loc_nNdp, 0)
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdOpe")
                        IF loc_nResultado < 0
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdOpe)")
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdOpe)"
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Release()
                            ENDIF
                            RETURN .F.
                        ENDIF

                        loc_cEdn = PADR(crSigMvCab.Emps, 3) + PADR(crSigCdOpe.Dopes, 20) + ;
                            STR(VAL(SUBSTR(STR(crSigMvPec.Numes, 10), 5)), 6)

                        IF USED("crSigMvCab")
                            USE IN crSigMvCab
                        ENDIF
                        loc_cSQL = "SELECT Emps, Dopes, Numes, Notas FROM SigMvCab" + ;
                            " WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)
                        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvCab")
                        IF loc_nResultado < 0
                            MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvCab)")
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvCab)"
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Release()
                            ENDIF
                            RETURN .F.
                        ENDIF

                        loc_cNota = crSigMvCab.Notas
                    ENDIF
                ENDIF

                IF !EMPTY(loc_cNota)
                    loc_cEdn = PADR(crSigMvCab.Emps, 3) + PADR(crSigMvCab.Dopes, 20) + STR(crSigMvCab.Numes, 6)

                    IF USED("crSigMvNfi")
                        USE IN crSigMvNfi
                    ENDIF
                    loc_cSQL = "SELECT Cfis, Series, EspecieNfs FROM SigMvNfi" + ;
                        " WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigMvNfi")
                    IF loc_nResultado < 0
                        MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigMvNfi)")
                        THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigMvNfi)"
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Release()
                        ENDIF
                        RETURN .F.
                    ENDIF

                    SELECT crSigMvNfi
                    IF !EOF("crSigMvNfi")
                        loc_cCFis    = crSigMvNfi.CFis
                        loc_cSerie   = crSigMvNfi.Series
                        loc_cEspecie = crSigMvNfi.EspecieNfs
                    ENDIF
                ELSE
                    IF USED("crSigCdOpe")
                        USE IN crSigCdOpe
                    ENDIF
                    loc_cSQL = "SELECT Dopes, Abrevs FROM SigCdOpe WHERE Dopes = " + ;
                        EscaparSQL(crSigMvHst.Dopes)
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdOpe")
                    IF loc_nResultado < 0
                        MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdOpe)")
                        THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdOpe)"
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Release()
                        ENDIF
                        RETURN .F.
                    ENDIF

                    SELECT crSigCdOpe
                    IF !EOF("crSigCdOpe")
                        loc_cCFis    = ""
                        loc_cSerie   = ""
                        loc_cEspecie = crSigCdOpe.Abrevs
                        loc_cNota    = STR(crSigMvCab.Numes, 6)
                    ELSE
                        loc_cCFis    = ""
                        loc_cSerie   = ""
                        loc_cEspecie = SUBSTR(crSigMvHst.Dopes, 1, 2)
                        loc_cNota    = STR(crSigMvHst.Numes, 6)
                    ENDIF
                ENDIF

                loc_nTotal = crSigMvHst.UnitMeds * crSigMvHst.Qtds
                loc_nTotCi = crSigMvHst.Units * crSigMvHst.Qtds
                loc_nTotal = loc_nTotal * THIS.CarregarCambio(crSigMvHst.MoedMeds, crSigMvHst.Datas)
                loc_nIpi   = 0

                IF USED("crSigCdCfo")
                    USE IN crSigCdCfo
                ENDIF
                loc_cSQL = "SELECT Codigos, Ipis, Ndigitos FROM SigCdCfo WHERE Codigos = " + ;
                    EscaparSQL(loc_cCFis)
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdCfo")
                IF loc_nResultado < 0
                    MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdCfo)")
                    THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdCfo)"
                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Release()
                    ENDIF
                    RETURN .F.
                ENDIF

                SELECT crSigCdCfo
                IF !EOF("crSigCdCfo") AND crSigCdCfo.Ipis == "S"
                    IF USED("crSigCdClf")
                        USE IN crSigCdClf
                    ENDIF
                    loc_cSQL = "SELECT Codigos, AIpis FROM SigCdClf WHERE Codigos = " + ;
                        EscaparSQL(crSigCdPro.ClFiscals)
                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdClf")
                    IF loc_nResultado < 0
                        MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o (crSigCdClf)")
                        THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (crSigCdClf)"
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Release()
                        ENDIF
                        RETURN .F.
                    ENDIF

                    SELECT crSigCdClf
                    IF !EOF("crSigCdClf")
                        loc_nIpi = loc_nTotCi * IIF(crSigCdPro.AliqIpis > 0, crSigCdPro.AliqIpis, crSigCdClf.AIpis) / 100
                    ENDIF
                ENDIF
                loc_nDig = crSigCdCfo.Ndigitos

                INSERT INTO TmpRelat (Ordem, Cpros, DPros, Datas, Qtds, Opers, SQtds, Notas, CFis, ;
                        Series, Valor, CUnis, Ficha, IPI, ImpFicha, Especie) ;
                    VALUES (2, crSigMvHst.Cpros, crSigCdPro.DPros, crSigMvHst.Datas, crSigMvHst.Qtds, ;
                        crSigMvHst.Opers, crSigMvHst.SQtds, loc_cNota, ;
                        LEFT(loc_cCFis, IIF(loc_nDig < 5, 5, loc_nDig)), loc_cSerie, ;
                        loc_nTotal, crSigCdPro.CUnis, loc_nFicha, loc_nIpi, .F., loc_cEspecie)

                SELECT crSigMvHst
            ENDSCAN

            SELECT crSigCdPro
        ENDSCAN

        IF VARTYPE(loc_oBarra) = "O"
            loc_oBarra.Complete(.T.)
            loc_oBarra.Release()
        ENDIF

        SELECT TmpRelat
        GO TOP

        *-- Cursor-empty guard (Pattern #167 auto): sem esse guard, loc_lSucesso=.T.
        *   com TmpRelat vazio faria REPORT FORM renderizar preview branco
        *   sem mensagem para o usuario (BtnVisualizarClick espera .F.+MsgErro).
        IF RECCOUNT("TmpRelat") = 0
            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
            loc_lSucesso = .F.
        ELSE
            loc_lSucesso = .T.
        ENDIF
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * CarregarCambio - Retorna cotacao da moeda na data informada.
    * Equivalente a fBuscarCotacao(moeda, data, poDataMgr) do legado (nao
    * portado). Usa cursores crSigCdCot + crSigCdMoe, carregados sob demanda.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarCambio(par_cMoeda, par_dData)
        LOCAL loc_nCotacao, loc_cMoeda, loc_dData, loc_cSQL, loc_nResultado, loc_oErro
        loc_nCotacao = 0
        loc_cMoeda   = ALLTRIM(par_cMoeda)
        loc_dData    = IIF(EMPTY(par_dData), DATE(), par_dData)

        IF EMPTY(loc_cMoeda)
            RETURN 1
        ENDIF

        TRY
            IF !USED("crSigCdMoe")
                loc_cSQL = "SELECT CMoes, Cotas FROM SigCdMoe"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdMoe")
                IF loc_nResultado > 0
                    SELECT crSigCdMoe
                    INDEX ON CMoes TAG CMoes
                ENDIF
            ENDIF

            IF !USED("crSigCdCot")
                loc_cSQL = "SELECT CMoes, Datas, Valos FROM SigCdCot"
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdCot")
                IF loc_nResultado > 0
                    SELECT crSigCdCot
                    INDEX ON CMoes + DTOS(Datas) TAG CMoeData
                ENDIF
            ENDIF

            IF USED("crSigCdMoe")
                SELECT crSigCdMoe
                SET ORDER TO CMoes
                IF SEEK(loc_cMoeda) AND crSigCdMoe.Cotas <> 0
                    IF USED("crSigCdCot")
                        SELECT crSigCdCot
                        SET ORDER TO CMoeData DESCENDING
                        SET NEAR ON
                        SEEK loc_cMoeda + DTOS(loc_dData)
                        SET NEAR OFF
                        IF !EOF() AND ALLTRIM(crSigCdCot.CMoes) = loc_cMoeda
                            loc_nCotacao = crSigCdCot.Valos
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            SET NEAR OFF
        ENDTRY

        RETURN IIF(loc_nCotacao = 0, 1, loc_nCotacao)
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview na tela
    *--------------------------------------------------------------------------
    FUNCTION Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PREVIEW")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio com dialogo de selecao de impressora
    *--------------------------------------------------------------------------
    FUNCTION Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER_PROMPT")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio para arquivo ASCII (.xls)
    * Nota: o legado mantem este botao (DocExcel) Enabled=.F./Visible=.F. no
    * SigReM3s.SCX - o metodo existe por completude/consistencia com o
    * restante dos BOs REPORT, mas nao e exposto na tela (fidelidade PILAR 1).
    *--------------------------------------------------------------------------
    FUNCTION GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "SigReM3s_" + ;
                        STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                    THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "ASCII", loc_cArquivo)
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
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a mensagem do ultimo erro ocorrido
    *--------------------------------------------------------------------------
    FUNCTION ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDFUNC

    *--------------------------------------------------------------------------
    * Destroy - Fecha todos os cursores abertos pelo relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_aCursores, loc_nI
        loc_aCursores = "SigCdEmp,TmpRelat,crSigCdPro,crSigMvHst,crSigMvCab," + ;
            "crSigMvPec,crSigCdOpe,crSigMvNfi,crSigCdCfo,crSigCdClf," + ;
            "crSigCdCot,crSigCdMoe"
        FOR loc_nI = 1 TO GETWORDCOUNT(loc_aCursores, ",")
            IF USED(GETWORDNUM(loc_aCursores, loc_nI, ","))
                USE IN (GETWORDNUM(loc_aCursores, loc_nI, ","))
            ENDIF
        ENDFOR
        DODEFAULT()
    ENDPROC


    *--------------------------------------------------------------------------
    * Visualizar - Exibe relatorio em preview na tela (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        PREVIEW NOCONSOLE
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime relatorio com dialogo de impressora (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO PRINTER PROMPT NOCONSOLE
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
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
                    loc_cArquivo = SYS(5) + CURDIR() + "sigrem3s_" + ;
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

