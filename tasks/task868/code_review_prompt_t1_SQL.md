# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (4)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'NUMOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: ICLIS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'NUMLOTES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: ICLIS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'OPERACAOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: ICLIS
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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSigReLcq.prg) - TRECHOS RELEVANTES PARA PASS SQL (1293 linhas total):

*-- Linhas 12 a 30:
12: * SIGRELCQ herdava a DataSessionId para enxergar os cursores privados do
13: * chamador (TempChq / xPar). A nova arquitetura substitui essa dependencia
14: * implicita pelas properties de contexto abaixo, que o SigReLcqBO consulta
15: * por SQLEXEC (PILAR 3 - ver nota de arquitetura no cabecalho do BO).
16: *
17: * CONTRATO COM O FORM CHAMADOR (duas formas equivalentes):
18: *   loForm = CREATEOBJECT("FormSigReLcq", THISFORM, <SigChLcq.numlotes>, ;
19: *                         <SigChLcq.codigos>, <SigChLcq.numlotefps>)
20: *   -- ou --
21: *   loForm = CREATEOBJECT("FormSigReLcq")
22: *   loForm.this_nNumLotes   = <SigChLcq.numlotes>
23: *   loForm.this_cCodigos    = <SigChLcq.codigos>
24: *   loForm.this_nNumLoteFPs = <SigChLcq.numlotefps>
25: * TODOS os argumentos sao OPCIONAIS. Passar o form pai serve para ele ser
26: * desabilitado enquanto o dialogo esta aberto e REABILITADO no Destroy
27: * (legado: ThisForm.FormParent). O THIS.Show() do chamador fica FORA do TRY
28: * que cria o objeto (regra #29).
29: *
30: * Filtros do formulario (SIGRELCQ.cntMvt1 -> pgf_4c_Paginas.Page1.cnt_4c_Mvt1):

*-- Linhas 999 a 1017:
999:     * BtnSalvarClick - Em form REPORT equivale a Imprimir
1000:     *   Nome CANONICO do pipeline, nao o de um objeto do legado: o SIGRELCQ nao
1001:     *   tem botao de gravar nenhum (nao ha registro a persistir - o dump nao tem
1002:     *   Insert/Update/Delete em tabela alguma), e "materializar o relatorio" eh
1003:     *   a impressao. Delega ao mesmo handler do Buttons(2).
1004:     *--------------------------------------------------------------------------
1005:     PROCEDURE BtnSalvarClick()
1006:         THIS.BtnImprimirClick()
1007:     ENDPROC
1008: 
1009:     *--------------------------------------------------------------------------
1010:     * BtnCancelarClick - Em form REPORT equivale a descartar os filtros
1011:     *   Em CRUD o Cancelar abandona a edicao do registro; aqui a "edicao" sao
1012:     *   os tres filtros (Ordem mais os dois CheckBox), entao o equivalente eh
1013:     *   devolve-los ao padrao do legado e por o foco de volta no primeiro campo.
1014:     *
1015:     *   NAO fecha o form: quem fecha eh o Buttons(4) (Encerrar/ESC), que eh a
1016:     *   UNICA saida deste dialogo (TitleBar = 0, ControlBox = .F.) - juntar as
1017:     *   duas coisas num botao so tiraria do usuario a chance de recomecar os

*-- Linhas 1206 a 1224:
1206:     *   BO (contrapartida exata de FormParaRelatorio).
1207:     *
1208:     *   cmbOrdem guarda o TEXTO do item escolhido (o cmbOrdem legado nao tem
1209:     *   ControlSource), entao a volta eh uma BUSCA pelo item correspondente -
1210:     *   atribuir .Value as cegas deixaria o combo em BRANCO se o texto do BO nao
1211:     *   casasse item nenhum, sem erro e sem log. Nao achando, cai no item 1
1212:     *   ("Vencimento"), que eh o default do Init legado (ListIndex = 1).
1213:     *
1214:     *   CheckBox.Value eh NUMERICO (0/1) e as duas properties do BO sao LOGICAS:
1215:     *   a conversao vai EXPLICITA nos dois sentidos, nunca por atribuicao direta
1216:     *   - CheckBox assume o tipo do que for atribuido, e o "= 1" seguinte do
1217:     *   FormParaRelatorio passaria a comparar Logico com Numerico.
1218:     *
1219:     *   O contexto do LOTE tambem volta: quem recebeu o valor efetivo foi o BO
1220:     *   (InicializarForm e FormParaRelatorio o reenviam), entao devolve-lo as
1221:     *   properties do form mantem as duas pontas em sincronia. So sobrescreve
1222:     *   quando o BO tem valor util, para a volta nunca ZERAR o que o form
1223:     *   chamador acabou de preencher.
1224:     *


### BO (C:\4c\projeto\app\classes\SigReLcqBO.prg):
*==============================================================================
* SigReLcqBO.prg
* Business Object para o relatorio "Impressao do Lote de Cheques" (SIGRELCQ)
*
* Tela de parametros de impressao acionada a partir do Cadastro de Lote de
* Cheques (Formlch.prg / lchBO.prg) para imprimir os cheques do lote
* corrente usando o FRX legado SigMvChq.frx (REPORT FORM SigMvChq - NAO
* "SigReLcq", que eh apenas o nome do SCX/BO desta tela de parametros).
*
* Herda de RelatorioBase
*==============================================================================

DEFINE CLASS SigReLcqBO AS RelatorioBase

    *-- Contexto recebido do form pai (Formlch) - identifica o lote cujos
    *   cheques serao impressos. Mesma nomenclatura ja usada em lchBO.prg
    *   para as propriedades equivalentes do mesmo registro.
    this_nNumLotes      = 0    && SigChLcq.NumLotes - lote corrente
    this_cCodigos       = ""   && SigChLcq.Codigos (Codigo da Operacao) - localiza SigCdOpt.Parcelas
    this_nNumLoteFPs    = 0    && SigChLcq.NumLoteFPs - lote de parcelas vinculado (quando SigCdOpt.Parcelas = 'S')

    *-- Propriedades de filtro (Container cntMvt1 do legado)
    this_cOrdem                     = "Vencimento"  && cmbOrdem.Value: "Vencimento" | "Empresa/Vencimento"
    this_lImprimirCmc7              = .F.           && chkImprimir.Value
    this_lImprimirDestinoEmissor    = .F.           && chkEmissor.Value

    *-- Nome do cursor PRINCIPAL consumido pelo FRX (legado: ao final da
    *   PROCEDURE processamento faz "Select TmpRelat" + "Go Top" antes do
    *   Report Form chamado em visualizacao/impressao/documento)
    this_cCursorDados       = "TmpRelat"

    *-- Nome-base do arquivo de relatorio (SEM path, SEM extensao)
    this_cArquivoRelatorio  = "SigMvChq"

    *--------------------------------------------------------------------------
    * Init - Construtor
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()

        THIS.this_cTabela            = "SigChLcq"
        THIS.this_cCampoChave        = ""
        THIS.this_cCursorDados       = "TmpRelat"
        THIS.this_cArquivoRelatorio  = "SigMvChq"

        THIS.this_nNumLotes               = 0
        THIS.this_cCodigos                = ""
        THIS.this_nNumLoteFPs             = 0
        THIS.this_cOrdem                  = "Vencimento"
        THIS.this_lImprimirCmc7           = .F.
        THIS.this_lImprimirDestinoEmissor = .F.

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta o cursor TmpRelat consumido pelo FRX SigMvChq
    *
    * Legado (PROCEDURE processamento): concatena os cheques do lote corrente
    * (Ps = "1", SIGCHE.numos = NumLotes) com os cheques do lote de parcelas
    * vinculado (Ps = "2", SIGCHE.numos = NumLoteFPs) quando a Operacao
    * (SigCdOpt.Parcelas) trabalha com parcelas - replicado via SQLEXEC/UNION
    * ALL em vez de depender dos cursores privados TempChq/xPar do form pai
    * (Formlch), que nao sao alcancaveis a partir desta tela.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE PrepararDados()
        LOCAL loc_cSQL, loc_cOrderBy, loc_cImprime, loc_cImprime2, loc_cParcelas, ;
              loc_nResult, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF THIS.this_nNumLotes <= 0
                THIS.this_cMensagemErro = "Informe o lote de cheques antes de imprimir."
            ELSE
                *-- Ordem de impressao (cmbOrdem do legado: "Vencimento" | "Empresa/Vencimento")
                *   Polaridade TRANSCRITA do legado (regra #17): la o teste eh
                *   "If cmbOrdem.Value = 'Vencimento' -> Set Order To vencs /
                *   Else -> Set Order To vencs_emps", ou seja o indice de
                *   VENCIMENTO eh o caso positivo e TODO o resto cai no ELSE.
                *   Testar "Empresa/Vencimento" inverte o default: qualquer
                *   valor fora das duas opcoes (texto digitado no ComboBox
                *   Style = 0) ordenaria por Vencs onde o legado ordena por
                *   Emps + Vencs. O FormSigReLcq ja colapsa o valor nas duas
                *   strings canonicas, entao hoje isso nao chega aqui - a
                *   transcricao existe para o par nao divergir se outro
                *   chamador setar this_cOrdem direto.
                IF ALLTRIM(THIS.this_cOrdem) == "Vencimento"
                    loc_cOrderBy = " ORDER BY Ps, Vencs"
                ELSE
                    loc_cOrderBy = " ORDER BY Ps, Emps, Vencs"
                ENDIF

                loc_cImprime  = "CAST(" + IIF(THIS.this_lImprimirCmc7, "1", "0") + " AS bit)"
                loc_cImprime2 = "CAST(" + IIF(THIS.this_lImprimirDestinoEmissor, "1", "0") + " AS bit)"

                *-- Cursores de CABECALHO que o FRX SigMvChq consome por ALIAS
                *   (crSigChLcq / crSigCdOpt / crtmpCli / crSigCdCli). Sem eles
                *   o REPORT FORM estoura "Alias 'CRSIGCHLCQ' is not found."
                THIS.CriarCursoresFRX()

                *-- Confere se a Operacao do lote trabalha com parcelas
                *   vinculadas. Legado: "=Seek(crSigChLcq.Codigos,
                *   'crSigCdOpt', 'Operacao')" seguido de
                *   "If crSigCdOpt.Parcelas = 'S'" - a MESMA linha que o FRX
                *   depois le, entao a leitura sai do cursor recem-criado em
                *   vez de repetir a consulta num cursor proprio.
                loc_cParcelas = ""
                IF USED("crSigCdOpt") AND RECCOUNT("crSigCdOpt") > 0
                    SELECT crSigCdOpt
                    GO TOP
                    loc_cParcelas = ALLTRIM(NVL(crSigCdOpt.parcelas, ""))
                ENDIF

                *-- Cheques do lote principal (Ps = "1")
                loc_cSQL = ;
                    "SELECT '1' AS Ps, a.bancos AS Bancos, a.agencias AS Agencias," + ;
                    " a.ncontas AS NContas, a.ncheques AS NCheques, a.grclis AS Grclis," + ;
                    " a.iclis AS Iclis, CAST(ISNULL(b.rclis, '') AS char(40)) AS Rclis," + ;
                    " a.valors AS Valors, a.protocolos AS Protocolos, a.vencs AS Vencs," + ;
                    " a.fpags AS FPags, a.numeros AS Numeros, a.emps AS Emps," + ;
                    " CAST('' AS char(36)) AS Cmc7, " + loc_cImprime + " AS Imprime, " + loc_cImprime2 + " AS Imprime2" + ;
                    " FROM SIGCHE a" + ;
                    " LEFT JOIN SigCdCli b ON b.iclis = a.iclis" + ;
                    " WHERE a.numos = " + FormatarNumeroSQL(THIS.this_nNumLotes) + ;
                    " AND LTRIM(RTRIM(a.bancos + a.agencias + a.ncontas + a.ncheques)) <> ''"

                *-- Cheques do lote de parcelas vinculado (Ps = "2")
                IF loc_cParcelas == "S" AND THIS.this_nNumLoteFPs > 0
                    loc_cSQL = loc_cSQL + ;
                        " UNION ALL" + ;
                        " SELECT '2' AS Ps, a.bancos AS Bancos, a.agencias AS Agencias," + ;
                        " a.ncontas AS NContas, a.ncheques AS NCheques, a.grclis AS Grclis," + ;
                        " a.iclis AS Iclis, CAST(ISNULL(b.rclis, '') AS char(40)) AS Rclis," + ;
                        " a.valors AS Valors, a.protocolos AS Protocolos, a.vencs AS Vencs," + ;
                        " a.fpags AS FPags, a.numeros AS Numeros, a.emps AS Emps," + ;
                        " CAST('' AS char(36)) AS Cmc7, " + loc_cImprime + " AS Imprime, " + loc_cImprime2 + " AS Imprime2" + ;
                        " FROM SIGCHE a" + ;
                        " LEFT JOIN SigCdCli b ON b.iclis = a.iclis" + ;
                        " WHERE a.numos = " + FormatarNumeroSQL(THIS.this_nNumLoteFPs) + ;
                        " AND LTRIM(RTRIM(a.bancos + a.agencias + a.ncontas + a.ncheques)) <> ''"
                ENDIF

                loc_cSQL = loc_cSQL + loc_cOrderBy

                IF USED(THIS.this_cCursorDados)
                    USE IN (THIS.this_cCursorDados)
                ENDIF

                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorDados)

                IF loc_nResult < 0
                    THIS.this_cMensagemErro = "Erro ao buscar cheques do lote:" + CHR(13) + CapturarErroSQL()
                ELSE
                    IF RECCOUNT(THIS.this_cCursorDados) = 0
                        THIS.this_cMensagemErro = "Nenhum cheque encontrado para o lote informado."
                    ELSE
                        SELECT (THIS.this_cCursorDados)
                        GO TOP
                        loc_lSucesso = .T.
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarCursoresFRX - Cursores de CABECALHO consumidos pelo FRX SigMvChq
    *
    * O FRX legado nao le so o cursor de detalhe (TmpRelat): as bandas de
    * cabecalho/rodape referenciam por ALIAS mais QUATRO cursores, que no legado
    * existiam "de graca" porque o SIGRELCQ herdava a DataSessionId do form
    * chamador (Formlch), onde eles estavam abertos:
    *
    *   crSigChLcq -> NumLotes, codigos, cotas, dtents, moeds, valconvs,
    *                 valtots, Grupos/Contas (Destino), GruOrigs/ConOrigs (Origem)
    *   crSigCdOpt -> Parcelas, EmiCarts, EmiProts, Cabs (titulo), Rods (rodape)
    *   crtmpCli   -> Razaos, Rclis (Razao Social do titular do Destino)
    *   crSigCdCli -> Faxs (Fax do mesmo titular)
    *
    * Esta arquitetura NAO compartilha DataSession com o chamador (PILAR 3),
    * entao os quatro sao reconstruidos aqui por SQLEXEC. Sem eles o
    * REPORT FORM estoura "Alias 'CRSIGCHLCQ' is not found." - compila limpo e
    * so quebra ao clicar Visualizar/Imprimir.
    *
    * Os NOMES dos aliases sao CONTRATO com o FRX (regra do projeto: alias de
    * cursor de FRX legado nao se renomeia) - por isso nao levam o prefixo
    * cursor_4c_, ao contrario dos cursores internos deste BO.
    *
    * SELECT * de proposito em crSigChLcq/crSigCdOpt: o FRX le dezenas de
    * colunas dessas duas tabelas e listar so as conhecidas deixaria uma banda
    * quebrar em runtime se alguma expressao citar outra. Em crtmpCli a lista
    * eh a TRANSCRICAO do SELECT do legado (processamento), acrescida de nada.
    *
    * Ordem obrigatoria: crSigChLcq primeiro - crtmpCli e crSigCdCli dependem
    * do campo "contas" dele.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarCursoresFRX()
        LOCAL loc_cConta, loc_nResult

        THIS.LimparCursoresFRX()

        *-- Cabecalho do lote (legado: cursor crSigChLcq do form chamador,
        *   posicionado no lote corrente)
        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT * FROM SIGCHLCQ WHERE numlotes = " + ;
            FormatarNumeroSQL(THIS.this_nNumLotes), "crSigChLcq")
        IF loc_nResult >= 0 AND USED("crSigChLcq")
            SELECT crSigChLcq
            GO TOP
        ENDIF

        *-- Operacao do lote (legado: =Seek(crSigChLcq.Codigos, 'crSigCdOpt',
        *   'Operacao')). O codigo vem da property de contexto; quando ela
        *   chega vazia, cai para o codigos do proprio lote - eh o mesmo valor
        *   que o legado usa no Seek.
        loc_cConta = ALLTRIM(THIS.this_cCodigos)
        IF EMPTY(loc_cConta) AND USED("crSigChLcq") AND RECCOUNT("crSigChLcq") > 0
            loc_cConta = ALLTRIM(NVL(crSigChLcq.codigos, ""))
        ENDIF

        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT * FROM SigCdOpt WHERE operacaos = " + EscaparSQL(loc_cConta), ;
            "crSigCdOpt")
        IF loc_nResult >= 0 AND USED("crSigCdOpt")
            SELECT crSigCdOpt
            GO TOP
        ENDIF

        *-- Titular da conta de DESTINO do lote. Legado, no fim de
        *   processamento: lcCliente = crSigChLcq.contas +
        *   "Select Iclis,Rclis,Cpfs,grupos,RAZAOS From SigCdCli
        *    where Iclis = '" + lcCliente + "'" -> CrTmpcli + Go Top.
        loc_cConta = ""
        IF USED("crSigChLcq") AND RECCOUNT("crSigChLcq") > 0
            loc_cConta = ALLTRIM(NVL(crSigChLcq.contas, ""))
        ENDIF

        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT iclis AS Iclis, rclis AS Rclis, cpfs AS Cpfs," + ;
            " grupos AS grupos, razaos AS RAZAOS" + ;
            " FROM SigCdCli WHERE iclis = " + EscaparSQL(loc_cConta), "crtmpCli")
        IF loc_nResult >= 0 AND USED("crtmpCli")
            SELECT crtmpCli
            GO TOP
        ENDIF

        *-- crSigCdCli: no legado eh o AddCursor('SigCdCli','Iclis',
        *   'CrSigCdCli','','') do form chamador - a tabela inteira indexada
        *   por Iclis, posicionada no titular que a tela estava exibindo. O FRX
        *   le dele UMA coluna (Faxs), na mesma banda de cabecalho em que
        *   imprime crtmpCli.Razaos, entao o registro reproduzido eh o MESMO
        *   titular do Destino - nao a tabela inteira, que aqui so custaria
        *   trafego sem mudar o que eh impresso.
        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT iclis AS Iclis, rclis AS Rclis, razaos AS Razaos," + ;
            " faxs AS Faxs, cpfs AS Cpfs, grupos AS grupos" + ;
            " FROM SigCdCli WHERE iclis = " + EscaparSQL(loc_cConta), "crSigCdCli")
        IF loc_nResult >= 0 AND USED("crSigCdCli")
            SELECT crSigCdCli
            GO TOP
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCursoresFRX - Fecha os cursores de cabecalho do FRX
    *
    * Chamado no inicio de CriarCursoresFRX (cada acao parte de cursor novo, e
    * SQLEXEC sobre alias ja aberto erraria) e no Destroy. So USE IN - NUNCA
    * TABLEREVERT, que exige buffering e estoura o erro 1586 em cursor de
    * SQLEXEC (regra #52).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparCursoresFRX()
        LOCAL loc_nI, loc_aCursores[4]
        loc_aCursores[1] = "crSigChLcq"
        loc_aCursores[2] = "crSigCdOpt"
        loc_aCursores[3] = "crtmpCli"
        loc_aCursores[4] = "crSigCdCli"

        FOR loc_nI = 1 TO ALEN(loc_aCursores)
            IF USED(loc_aCursores[loc_nI])
                USE IN (loc_aCursores[loc_nI])
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Fecha os cursores que este BO abriu
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        THIS.LimparCursoresFRX()

        IF USED(THIS.this_cCursorDados)
            USE IN (THIS.this_cCursorDados)
        ENDIF

        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o lote de cheques em preview na tela (legado: visualizacao)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PREVIEW")
                THIS.RegistrarAuditoria("VISUALIZAR")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o lote de cheques com dialogo de impressora
    * (legado: impressao -> Report Form SigMvChq To Printer Prompt NoConsole)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER_PROMPT")
                THIS.RegistrarAuditoria("IMPRIMIR")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Documento - Imprime o lote de cheques diretamente, sem dialogo de
    * impressora (legado: documento -> Report Form SigMvChq To Printer
    * NoConsole - NAO gera planilha Excel, apesar do botao correspondente
    * no framework ser o "DocExcel"; este form sobrescreve o comportamento
    * padrao para impressao direta - transcrito literalmente do legado)
    *--------------------------------------------------------------------------
    PROCEDURE Documento()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER")
                THIS.RegistrarAuditoria("DOCUMENTO")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Documento")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a ultima mensagem de erro
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Nao ha registro proprio (tela de parametros de
    * impressao); devolve o lote corrente apenas como referencia de contexto
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(STR(THIS.this_nNumLotes, 10))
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

