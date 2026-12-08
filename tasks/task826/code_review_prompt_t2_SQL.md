# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (4)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'NUMLOTES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: ICLIS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'OPERACAOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: ICLIS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'NUMLOTECHS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: ICLIS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DO' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: ICLIS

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
=Seek(crSigChLcq.Codigos, 'crSigCdOpt', 'Operacao')
Select TempChq
		Insert Into TmpRelat From MemVar
	Select xPar
			lcSql = [Select Iclis,Rclis,Cpfs,grupos From SigCdCli where Iclis = ']+lcCliente+[']
			=ThisForm.poForm1.Podatamgr.Sqlexecute(lcsql,'CrTmpcli')
			Select CrTmpCli
			Insert Into TmpRelat From MemVar
lcSql = [Select Iclis,Rclis,Cpfs,grupos,RAZAOS From SigCdCli where Iclis = ']+lcCliente+[']
=ThisForm.poForm1.Podatamgr.Sqlexecute(lcsql,'CrTmpcli')
Select CrTmpCli
Select TmpRelat
Select TempChq

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\relatorios\FormSigReLcq.prg) - TRECHOS RELEVANTES PARA PASS SQL (1053 linhas total):

*-- Linhas 10 a 28:
10: * Cheques (SigChLcq/Formlch) passando o form pai (LPARAMETERS loForm1); a
11: * nova arquitetura substitui essa dependencia implicita de DataSession
12: * compartilhada pelo lote na property THIS.this_nNumLote, que guarda o valor
13: * de SigChLcq.numlotes e que o BO consulta por SQLEXEC.
14: *
15: * CONTRATO COM O FORM CHAMADOR (duas formas equivalentes):
16: *   loForm = CREATEOBJECT("FormSigReLcq", THISFORM, <SigChLcq.numlotes>)
17: *   -- ou --
18: *   loForm = CREATEOBJECT("FormSigReLcq")
19: *   loForm.this_nNumLote = <SigChLcq.numlotes>
20: * Passar o form pai eh OPCIONAL e serve para ele ser desabilitado enquanto
21: * o dialogo esta aberto e REABILITADO no Destroy (legado: FormParent).
22: * O Show() fica FORA do TRY que cria o objeto (regra #29).
23: *
24: * Filtros do formulario (SIGRELCQ.cntMvt1):
25: *   - cmbOrdem    -> Ordem de impressao: "Vencimento" / "Empresa/Vencimento"
26: *   - chkImprimir -> Imprimir CMC7
27: *   - chkEmissor  -> Imprimir Destino/Emissor
28: *

*-- Linhas 1006 a 1024:
1006:     *   BO (contrapartida exata de FormParaRelatorio).
1007:     *
1008:     *   cmbOrdem guarda o TEXTO do item escolhido (o cmbOrdem legado nao tem
1009:     *   ControlSource), entao a volta eh uma BUSCA pelo item correspondente -
1010:     *   atribuir .Value as cegas deixaria o combo em BRANCO se o texto do BO
1011:     *   nao casasse item nenhum, sem erro e sem log. Nao achando, cai no item
1012:     *   1 ("Vencimento"), que eh o default do Init legado (ListIndex = 1).
1013:     *
1014:     *   CheckBox.Value eh NUMERICO (0/1) e a property do BO eh LOGICA: a
1015:     *   conversao vai EXPLICITA nos dois sentidos, nunca por atribuicao direta.
1016:     *
1017:     *   PROTECTED EXPLICITO pelo mesmo motivo de FormParaBO.
1018:     *--------------------------------------------------------------------------
1019:     PROTECTED PROCEDURE BOParaForm()
1020:         LOCAL loc_oBO, loc_oCnt, loc_cOrdem, loc_nI, loc_nIndice, loc_oErro
1021:         TRY
1022:             loc_oBO = THIS.this_oRelatorio
1023:             IF VARTYPE(loc_oBO) = "O" AND VARTYPE(THIS.pgf_4c_Paginas) = "O"
1024:                 loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1


### BO (C:\4c\projeto\app\classes\SigReLcqBO.prg):
*==============================================================================
* SigReLcqBO.prg
*
* Business Object de Relatorio - Movimentacao de Cheques
* Form legado: SIGRELCQ (frmrelatorio) - dialogo de parametros de impressao
*   chamado pela tela de Lote de Cheques (SigChLcq / Formlch) para gerar o
*   relatorio "SigMvChq" (REPORT FORM) com os cheques e, quando a operacao
*   usa pagamento parcelado, as parcelas do lote ja gravado no banco.
*
* Herda de RelatorioBase (NAO BusinessBase - este form nao tem CRUD).
*
* NOTA DE ARQUITETURA (fase 1): o legado nao faz nenhuma consulta propria -
* ele so FORMATA o que a tela chamadora ja deixava pronto em cursores
* compartilhados pelo mesmo DataSessionId (crSigChLcq, TempChq, xPar,
* crSigCdOpt). Essa dependencia implicita de estado do form pai nao existe
* na nova arquitetura (PILAR 3): o BO recebe apenas THIS.this_nNumLote
* (SigChLcq.numlotes, chave do lote) e busca tudo via SQLEXEC - preservando
* os MESMOS nomes de cursor que o FRX legado espera no Dataenvironment
* (crSigChLcq, crSigCdOpt, crtmpCli, crSigCdCli, TmpRelat - confirmado lendo
* o .frt: a banda de detalhe le TmpRelat sem alias e o cabecalho le
* crSigChLcq.*/crSigCdOpt.Cabs/crtmpCli.Rclis/crSigCdCli.Faxs diretamente).
*
* Mapeamento tabela-a-tabela (contra docs/schema.sql):
*   - crSigChLcq -> SigChLcq (PK numlotes)                  cabecalho do lote
*   - crSigCdOpt -> SigCdOpt (PK operacaos = SigChLcq.codigos)   operacao
*   - TmpRelat Ps='1' -> SIGCQCHM (FK numlotes)              equivalente ao
*     TempChq legado (cheques do lote)
*   - TmpRelat Ps='2' -> SigMvPar (FK numlotechs), so quando
*     crSigCdOpt.Parcelas='S'                                equivalente ao
*     xPar legado (parcelas do lote)
*   - crtmpCli / crSigCdCli -> SigCdCli, Iclis = SigChLcq.contas (igual ao
*     legado: busca SEM filtro de grupo, mesma semantica)
*==============================================================================

DEFINE CLASS SigReLcqBO AS RelatorioBase

    *-- Filtros/opcoes do formulario (SIGRELCQ.cntMvt1)
    this_cOrdem             = "Vencimento"
    this_lImprimeCmc7       = .F.
    this_lImprimeEmissor    = .F.

    *-- Parametro obrigatorio: lote de cheques a imprimir (SigChLcq.numlotes)
    this_nNumLote           = 0

    *-- Configuracao do relatorio (FRX legado + cursor consumido pelo REPORT FORM)
    this_cArquivoRelatorio  = "SigMvChq"
    this_cCursorDados       = "TmpRelat"
    this_cTituloRelatorio   = ""

    *--------------------------------------------------------------------------
    * Init - Inicializa Business Object de Relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()

        THIS.this_cArquivoRelatorio = "SigMvChq"
        THIS.this_cCursorDados      = "TmpRelat"
        THIS.this_cTituloRelatorio  = "Movimenta" + CHR(231) + CHR(227) + "o de Cheques"

        THIS.this_cOrdem          = "Vencimento"
        THIS.this_lImprimeCmc7    = .F.
        THIS.this_lImprimeEmissor = .F.
        THIS.this_nNumLote        = 0

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta crSigChLcq/crSigCdOpt/crtmpCli/crSigCdCli/TmpRelat
    * a partir do lote informado em THIS.this_nNumLote, reproduzindo a logica
    * do PROCEDURE processamento do legado (SIGRELCQ.SCX).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_cSQL, loc_nResult, loc_oErro
        LOCAL loc_cContaCliente, loc_cOrderBy, loc_dVenc, loc_cNome

        loc_lSucesso = .F.

        TRY
            DO WHILE .T.

                IF THIS.this_nNumLote <= 0
                    THIS.this_cMensagemErro = "Informe o Lote de Cheques a ser impresso."
                    EXIT
                ENDIF

                *-- Limpar cursores de execucao anterior
                IF USED("crSigChLcq")
                    USE IN crSigChLcq
                ENDIF
                IF USED("crSigCdOpt")
                    USE IN crSigCdOpt
                ENDIF
                IF USED("crtmpCli")
                    USE IN crtmpCli
                ENDIF
                IF USED("crSigCdCli")
                    USE IN crSigCdCli
                ENDIF
                IF USED("TmpRelat")
                    USE IN TmpRelat
                ENDIF
                IF USED("cursor_4c_SigReLcqChq")
                    USE IN cursor_4c_SigReLcqChq
                ENDIF
                IF USED("cursor_4c_SigReLcqPar")
                    USE IN cursor_4c_SigReLcqPar
                ENDIF

                *-- Cabecalho do lote (SigChLcq)
                loc_cSQL = "SELECT * FROM SigChLcq WHERE numlotes = " + ;
                           FormatarNumeroSQL(THIS.this_nNumLote, 0)
                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "crSigChLcq")

                IF loc_nResult < 1 OR RECCOUNT("crSigChLcq") = 0
                    THIS.this_cMensagemErro = "Lote de Cheques n" + CHR(227) + "o encontrado."
                    EXIT
                ENDIF

                *-- Operacao do lote (SigCdOpt, seek pelo codigo gravado no lote -
                *-- equivalente ao "Seek(crSigChLcq.Codigos,'crSigCdOpt','Operacao')")
                loc_cSQL = "SELECT * FROM SigCdOpt WHERE operacaos = " + ;
                           EscaparSQL(ALLTRIM(crSigChLcq.codigos))
                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdOpt")

                IF loc_nResult < 1 OR RECCOUNT("crSigCdOpt") = 0
                    THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + ;
                        "o n" + CHR(227) + "o encontrada (SigCdOpt) para o lote informado."
                    EXIT
                ENDIF

                *-- Cliente do lote - mesma busca feita duas vezes no legado,
                *-- SEM filtro de grupo (transcrito literalmente, regra #17)
                loc_cContaCliente = EscaparSQL(ALLTRIM(crSigChLcq.contas))

                loc_cSQL = "SELECT Iclis, Rclis, Cpfs, Grupos, Razaos " + ;
                           "FROM SigCdCli WHERE Iclis = " + loc_cContaCliente
                SQLEXEC(gnConnHandle, loc_cSQL, "crtmpCli")

                loc_cSQL = "SELECT Iclis, Rclis, Faxs " + ;
                           "FROM SigCdCli WHERE Iclis = " + loc_cContaCliente
                SQLEXEC(gnConnHandle, loc_cSQL, "crSigCdCli")

                *-- Cheques do lote (SIGCQCHM - equivalente ao TempChq legado)
                loc_cOrderBy = IIF(UPPER(ALLTRIM(THIS.this_cOrdem)) == "VENCIMENTO", ;
                                    "c.Vencs", "c.Emps, c.Vencs")

                loc_cSQL = "SELECT c.Bancos, c.Agencias, c.NContas, c.NCheques, " + ;
                           "c.Grclis, c.Iclis, ISNULL(cli.Rclis,'') AS NomeCli, " + ;
                           "c.Valors, c.Protocolos, c.Vencs, c.Numeros, c.Emps, c.Cmc7 " + ;
                           "FROM SIGCQCHM c " + ;
                           "LEFT JOIN SigCdCli cli ON cli.Iclis = c.Iclis " + ;
                           "WHERE c.Numlotes = " + FormatarNumeroSQL(THIS.this_nNumLote, 0) + ;
                           " ORDER BY " + loc_cOrderBy

                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigReLcqChq")

                IF loc_nResult < 0
                    THIS.this_cMensagemErro = "Erro ao buscar os cheques do lote (SIGCQCHM)."
                    EXIT
                ENDIF

                *-- Parcelas do lote, quando a operacao e parcelada (SigMvPar -
                *-- equivalente ao xPar legado, condicionado a crSigCdOpt.Parcelas='S')
                IF ALLTRIM(crSigCdOpt.Parcelas) == "S"
                    loc_cSQL = "SELECT p.FPags, p.Contas, p.Numeros, p.Valos, p.Iclis, " + ;
                               "ISNULL(cli2.Rclis,'') AS NomeCli " + ;
                               "FROM SigMvPar p " + ;
                               "LEFT JOIN SigCdCli cli2 ON cli2.Iclis = p.Iclis " + ;
                               "WHERE p.Numlotechs = " + FormatarNumeroSQL(THIS.this_nNumLote, 0)
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigReLcqPar")

                    IF loc_nResult < 0
                        THIS.this_cMensagemErro = "Erro ao buscar as parcelas do lote (SigMvPar)."
                        EXIT
                    ENDIF
                ENDIF

                *-- TmpRelat - estrutura IDENTICA ao TempChq/xPar consolidados do
                *-- legado (PROCEDURE processamento do SIGRELCQ.SCX)
                CREATE CURSOR TmpRelat (Ps C(1), Bancos C(3), Agencias C(4), NContas C(10), NCheques C(6), ;
                    Grclis C(10), Iclis C(10), Rclis C(40), Valors N(12,2), Protocolos C(8), ;
                    Vencs D(8) NULL, FPags C(12), Numeros C(6), Emps C(3), Cmc7 C(36), ;
                    Imprime L, Imprime2 L)

                *-- Ps='1': cheques do lote
                SELECT cursor_4c_SigReLcqChq
                GO TOP
                SCAN
                    IF !EMPTY(Bancos + Agencias + NContas + NCheques)
                        loc_dVenc = IIF(ISNULL(Vencs), {}, TTOD(Vencs))
                        loc_cNome = NomeCli
                        INSERT INTO TmpRelat (Ps, Bancos, Agencias, NContas, NCheques, ;
                                Grclis, Iclis, Rclis, Valors, Protocolos, Vencs, Numeros, ;
                                Emps, Cmc7, Imprime, Imprime2) ;
                            VALUES ("1", cursor_4c_SigReLcqChq.Bancos, cursor_4c_SigReLcqChq.Agencias, ;
                                cursor_4c_SigReLcqChq.NContas, cursor_4c_SigReLcqChq.NCheques, ;
                                cursor_4c_SigReLcqChq.Grclis, cursor_4c_SigReLcqChq.Iclis, ;
                                loc_cNome, cursor_4c_SigReLcqChq.Valors, ;
                                cursor_4c_SigReLcqChq.Protocolos, loc_dVenc, ;
                                cursor_4c_SigReLcqChq.Numeros, cursor_4c_SigReLcqChq.Emps, ;
                                cursor_4c_SigReLcqChq.Cmc7, THIS.this_lImprimeCmc7, THIS.this_lImprimeEmissor)
                    ENDIF
                    SELECT cursor_4c_SigReLcqChq
                ENDSCAN
                USE IN cursor_4c_SigReLcqChq

                *-- Ps='2': parcelas do lote (quando houver)
                IF USED("cursor_4c_SigReLcqPar")
                    SELECT cursor_4c_SigReLcqPar
                    GO TOP
                    SCAN
                        IF !EMPTY(FPags)
                            loc_cNome = NomeCli
                            INSERT INTO TmpRelat (Ps, NContas, NCheques, Valors, Iclis, Rclis, ;
                                    FPags, Imprime, Imprime2) ;
                                VALUES ("2", cursor_4c_SigReLcqPar.Contas, cursor_4c_SigReLcqPar.Numeros, ;
                                    cursor_4c_SigReLcqPar.Valos, cursor_4c_SigReLcqPar.Iclis, ;
                                    loc_cNome, cursor_4c_SigReLcqPar.FPags, ;
                                    THIS.this_lImprimeCmc7, THIS.this_lImprimeEmissor)
                        ENDIF
                        SELECT cursor_4c_SigReLcqPar
                    ENDSCAN
                    USE IN cursor_4c_SigReLcqPar
                ENDIF

                SELECT TmpRelat
                INDEX ON Ps + DTOS(Vencs) TAG Vencs
                INDEX ON Ps + Emps + DTOS(Vencs) TAG Vencs_Emps

                IF UPPER(ALLTRIM(THIS.this_cOrdem)) == "VENCIMENTO"
                    SET ORDER TO Vencs
                ELSE
                    SET ORDER TO Vencs_Emps
                ENDIF
                GO TOP

                IF RECCOUNT("TmpRelat") = 0
                    THIS.this_cMensagemErro = "Nenhum cheque encontrado para o lote informado."
                    EXIT
                ENDIF

                loc_lSucesso = .T.
                EXIT
            ENDDO

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview na tela (legado: visualizacao)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PREVIEW")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio com dialogo de impressora (legado: impressao)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER_PROMPT")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Documento - Imprime direto na impressora padrao, sem dialogo (legado:
    * PROCEDURE documento do SIGRELCQ.SCX, acionada pelo 3o botao do
    * btnReport - "DocExcel" no framework generico, mas aqui o legado faz
    * impressao silenciosa e nao exportacao/email; transcrito literalmente).
    *--------------------------------------------------------------------------
    PROCEDURE Documento()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Documento")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna ultima mensagem de erro
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir / Atualizar - Este relatorio eh somente leitura (consulta
    * SigChLcq/SIGCQCHM/SigMvPar e gera preview/impressao); sobrescritos so
    * para devolver mensagem clara caso alguem chame por engano.
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o de inser" + CHR(231) + ;
            CHR(227) + "o n" + CHR(227) + "o se aplica ao relat" + CHR(243) + "rio de " + ;
            "Movimenta" + CHR(231) + CHR(227) + "o de Cheques (somente leitura)."
        RETURN .F.
    ENDPROC

    PROCEDURE Atualizar()
        THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o de atualiza" + CHR(231) + ;
            CHR(227) + "o n" + CHR(227) + "o se aplica ao relat" + CHR(243) + "rio de " + ;
            "Movimenta" + CHR(231) + CHR(227) + "o de Cheques (somente leitura)."
        RETURN .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Identificador do relatorio para fins de auditoria
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        RETURN "LOTECHQ|" + TRANSFORM(THIS.this_nNumLote)
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("TmpRelat")
            USE IN TmpRelat
        ENDIF
        IF USED("crSigChLcq")
            USE IN crSigChLcq
        ENDIF
        IF USED("crSigCdOpt")
            USE IN crSigCdOpt
        ENDIF
        IF USED("crtmpCli")
            USE IN crtmpCli
        ENDIF
        IF USED("crSigCdCli")
            USE IN crSigCdCli
        ENDIF
        IF USED("cursor_4c_SigReLcqChq")
            USE IN cursor_4c_SigReLcqChq
        ENDIF
        IF USED("cursor_4c_SigReLcqPar")
            USE IN cursor_4c_SigReLcqPar
        ENDIF
        DODEFAULT()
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
                    loc_cArquivo = SYS(5) + CURDIR() + "SigReLcq_" + ;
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

