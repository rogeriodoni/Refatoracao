*==============================================================================
* SIGREPPDBO.PRG
* BO do Relatorio: Analise de O.P. - em aberto / O.P. Encerrada
*
* Herda de: RelatorioBase
* Origem: SIGREPPD.SCX (frmrelatorio) - tasks\task830
*
* Este relatorio tem 17 VARIANTES (this_nTipo, o Get_Tipo do legado, seleciona
* qual container de filtros fica visivel) e cada variante imprime um FRX
* diferente - ver ObterNomeFRX(), transcrito do Do Case das PROCEDUREs
* visualizacao / impressao / documento do legado.
*
* this_lEncerrada eh o ThisForm.Flag do legado (parametro pFlag do Init):
*   .F. = "Analise de O.P." em aberto      (SigCdNec.ChkSubn = 0)
*   .T. = "Analise de O.P. Encerrada"  (SigCdNec.ChkSubn = 1) - so nesse caso o
*         periodo de encerramento (Cnt_Periodo) eh usado.
*
* CONTRATO DOS FRX (nao renomear - feedback_frx_alias_cursor_eh_contrato):
*   TmpRelat     -> cursor de dados (alias corrente no REPORT FORM)
*   dbCabecalho  -> cursor de cabecalho (os FRX citam dbCabecalho.Titulo,
*                   .SubTitulo, .SubTitulo2, .Tipo, .Tipo2, .Encerra,
*                   .lPesoReal, .llCompo, .ImpObs, .ImpVOp, .ResumoF e
*                   .ResumoFn - conferido byte a byte nos 14 .FRT)
*   imagem       -> a expressao do FRX eh Sys(2023)+backslash+alltrim(OrdImg)+
*                   '.Jpg' com Print When !Empty(OrdImg) And OrdImg#'FBRANCOS'
*
* CURSORES COMPARTILHADOS COM O FORM (grades de marcacao) - o Form cria/exibe,
* o BO le. Os nomes vivem nas properties this_cCursor* para que Form e BO
* tenham UMA fonte de verdade (evita o mismatch de nomes do Erro139):
*   this_cCursorTipoOp      <- CsOperacao do legado (grade Movimentacao)
*   this_cCursorOpPendente  <- CsOpPend   do legado (grade OP, tipos 7 e 9)
*   this_cCursorComposicao  <- CsMatPrima do legado (grade Componentes, tipo 3)
*==============================================================================

DEFINE CLASS SIGREPPDBO AS RelatorioBase

    *-- Selecao do Tipo de analise (Get_Tipo, optiongroup com 17 botoes)
    this_nTipo              = 0
    *-- Flag do legado (pFlag recebido no Init) - .T. = O.P. Encerrada
    this_lEncerrada         = .F.
    *-- ThisForm.Processou: o Form liga quando JA populou os cursores de OP
    *   em aberto (Get_Tipo.InteractiveChange dos tipos 7 e 9); PrepararDados
    *   reaproveita e desliga, igual ao legado.
    this_lProcessou         = .F.

    *-- Container Produto
    this_cProduto               = ""
    this_cDProduto              = ""
    this_cEquivalente           = ""
    this_cCdGrupoProduto        = ""
    this_cDsGrupoProduto        = ""
    this_cCdSgrupoProduto       = ""
    this_cDsSgrupoProduto       = ""
    this_nFotoProduto           = 0
    this_cLinhaProduto          = ""
    this_cColecaoProduto        = ""
    this_cPromocaoProduto       = ""
    this_cTgOpsProduto          = ""
    this_cRefFornecedorProduto  = ""

    *-- Container Geral
    this_nOrdemGeral        = 0
    this_lImpObsGeral       = .F.
    this_cTgOpsGeral        = ""

    *-- Container Cnt_Observacao (comum a todos os Tipos)
    this_nCodObs            = 0
    this_cDescObs           = ""

    *-- Container SelTpGOp
    this_cTgOpsSelTpGOp     = ""

    *-- Container Envelope
    *   Get_Envelope eh NUMERICO no SCX (Value = 0 / InputMask "999999")
    this_nEnvelope          = 0
    this_cClasseEnvelope    = ""
    this_nTipoOpEnvelope    = 0
    this_cTgOpsEnvelope     = ""
    this_cCodJob            = ""
    this_cDescJob           = ""

    *-- Container Pedido
    this_cPedido            = ""
    this_nNumeroPedido      = 0
    this_cDocumentoPedido   = ""
    this_nFotoPedido        = 0
    this_cTgOpsPedido       = ""

    *-- Container GrdGrupo (Fase + Funcionario)
    this_cFaseGrdGrupo          = ""
    this_cFuncionarioGrdGrupo   = ""
    this_cDFuncionarioGrdGrupo  = ""
    this_nQuebraGrdGrupo        = 0
    this_cTgOpsGrdGrupo         = ""

    *-- Container FSintetico (Grupo/Conta do cliente)
    this_cGrupoClienteFSintetico    = ""
    this_cContaClienteFSintetico    = ""
    this_cDContaClienteFSintetico   = ""
    this_cPedidoFSintetico          = ""
    this_dDtInicialFSintetico       = {}
    this_dDtFinalFSintetico         = {}
    this_nNumeroFSintetico          = 0
    this_cClasseFSintetico          = ""
    this_cProdutoFSintetico         = ""
    this_cDProdutoFSintetico        = ""
    this_nTpProFSintetico           = 0
    this_nOrdemFSintetico           = 0
    this_cTgOpsFSintetico           = ""

    *-- Container Resumo (Fase)
    this_lQuebraOpResumo    = .F.
    this_cTgOpsResumo       = ""
    this_cFaseResumo        = ""
    this_cProdutoResumo     = ""
    this_cDProdutoResumo    = ""

    *-- Container Conta (Grupo/Conta do cliente, periodos, vendedor)
    this_cGrupoConta        = ""
    this_cContaConta        = ""
    this_cDContaConta       = ""
    this_cDocumentoConta    = ""
    this_nCompoConta        = 0
    this_nFotoConta         = 0
    this_lPesoRealConta     = .F.
    this_nOrdemConta        = 0
    this_dDataiConta        = {}
    this_dDatafConta        = {}
    this_dVOpIConta         = {}
    this_dVOpfConta         = {}
    this_cTgOpsConta        = ""
    this_cProdutoConta      = ""
    this_cDProdutoConta     = ""
    this_lPesoVarsConta     = .F.
    this_cCuniConta         = ""
    this_cDuniConta         = ""
    this_cIClisConta        = ""
    this_cRClisConta        = ""
    *   Conta.Get_Envelope tambem eh NUMERICO no SCX
    this_nEnvelopeConta     = 0
    this_cVendsConta        = ""
    this_cDVendsConta       = ""

    *-- Container faseSA (Fase Atual/Seguinte, Cliente, Funcionario, Grupo
    *   e Subgrupo de Produto)
    this_cClienteFaseSA             = ""
    this_cDClienteFaseSA            = ""
    this_dDataiFaseSA               = {}
    this_dDatafFaseSA               = {}
    this_nNopFaseSA                 = 0
    this_nOrdemFaseSA               = 0
    this_lTipoMaterialFaseSA        = .F.
    this_lDescricaoFaseSA           = .F.
    this_cFaseAtualFaseSA           = ""
    this_lAnalisarSequenciaFaseSA   = .F.
    this_cFaseSeguinteFaseSA        = ""
    this_cTgOpsFaseSA               = ""
    this_dVOpIFaseSA                = {}
    this_dVOpfFaseSA                = {}
    this_lVencOpFaseSA              = .F.
    this_cGrupoProdutoFaseSA        = ""
    this_cDGrupoProdutoFaseSA       = ""
    this_cSubgrupoFaseSA            = ""
    this_cDSubgrupoFaseSA           = ""
    this_lResumoComposicaoFaseSA    = .F.
    *   faseSA.getPedido eh NUMERICO no SCX (comparado com TmpRelat.Numes n(6))
    this_nPedidoFaseSA              = 0
    this_cCFuncionarioFaseSA        = ""
    this_cDFuncionarioFaseSA        = ""
    this_cRefFornecedorFaseSA       = ""
    this_nTpReffsFaseSA             = 0
    *   faseSA.Opt_Foto eh CheckBox (Value numerico 0/1) - o legado compara
    *   "If lnFoto = 1", entao a property NAO pode ser logica
    this_nFotoFaseSA                = 0
    this_lResFuncionariosFaseSA     = .F.

    *-- Container Cnt_Periodo (visivel so quando this_lEncerrada = .T.)
    this_dDtIEncerramento   = {}
    this_dDtFEncerramento   = {}

    *-- Container Previsao (Fase, periodo, empresa, UF)
    this_lDescricaoPrevisao = .F.
    this_cFasePrevisao      = ""
    this_dDtInicialPrevisao = {}
    this_dDtFinalPrevisao   = {}
    this_cTgOpsPrevisao     = ""
    this_cEmpresaPrevisao   = ""
    this_cDEmpresaPrevisao  = ""
    this_cEstadoPrevisao    = ""

    *-- Cursores compartilhados com o Form (grades de marcacao)
    this_cCursorTipoOp      = "cursor_4c_TipoOp"
    this_cCursorOpPendente  = "cursor_4c_OpPendente"
    this_cCursorComposicao  = "cursor_4c_Composicao"
    *-- Cursor de tipos de geracao de OP a que o usuario tem acesso
    this_cCursorTgOps       = "cursor_4c_TgOpsAcesso"

    *-- CONTRATO DOS FRX: nomes fixos, nao renomear
    this_cCursorDados       = "TmpRelat"
    this_cCursorCabecalho   = "dbCabecalho"
    *-- Preenchido por ObterNomeFRX() a cada Visualizar/Imprimir
    this_cArquivoRelatorio  = ""

    *-- Diagnostico/estado
    this_lErroExibido       = .F.

    *--------------------------------------------------------------------------
    * Init - Construtor do BO
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigPdMvf"
            THIS.this_cCampoChave = "Nops"
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro("Erro ao inicializar SIGREPPDBO:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Equivalente da PROCEDURE processamento do legado.
    *
    * Monta TmpRelat (dados) e dbCabecalho (cabecalho) percorrendo as OPs
    * em aberto ou encerradas e delegando para o Tratar* do Tipo selecionado,
    * exatamente como o Do Case do legado.
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro, loc_oProg, loc_cOperacao, loc_cServico
        LOCAL loc_dEncerra, loc_dIniEnc, loc_dFimEnc, loc_lEnvelope, loc_lSelOp
        LOCAL loc_nTipo, loc_nTipo2, loc_nEnv, loc_nOpEnv, loc_nNumOp
        LOCAL loc_cGCliente, loc_cCCliente, loc_cFasePrev, loc_cGrp, loc_cCta
        LOCAL loc_cOpCompara, loc_lAbortar, loc_cExatoOrig, loc_cDeletedOrig

        loc_lSucesso = .F.
        loc_lAbortar = .F.
        loc_oProg    = .NULL.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        *-- SET EXACT OFF durante todo o processamento, restaurado no FINALLY.
        *   O algoritmo do legado depende de SEEK com chave PARCIAL em tags
        *   compostas de TmpRelat (ex.: Seek(lcOp + lcSeq) na tag NopSeq, que eh
        *   Op + Sequencia + Iclis). Com o SET EXACT ON global do config.prg o
        *   SEEK exige a chave INTEIRA e devolve .F. sempre - sem erro e sem log
        *   - entao a deduplicacao falha e o relatorio sai com linhas repetidas
        *   em vez de agrupadas (Erro23 / feedback_index_composto_seek_parcial).
        *   SEEK eh avaliado no comando, por isso salvar/restaurar em volta da
        *   regiao resolve (ao contrario de SET KEY, que eh avaliado na
        *   navegacao e nao admite esse remedio).
        loc_cExatoOrig = SET("EXACT")

        *-- SET DELETED ON pelo mesmo motivo, mas aqui SEM restaurar depois: o
        *   config.prg liga DELETED na sessao 1, porem form com DataSession = 2
        *   nasce com os SETs no DEFAULT do VFP (medido: deleted=OFF) e o
        *   FormBase so repoe DATE/CENTURY. Sem DELETED ON, os
        *   "DELETE FROM TmpRelat" dos filtros do Tipo 10 (pedido, funcionario,
        *   cliente, ref. fornecedor) marcam a linha e ela CONTINUA saindo no
        *   relatorio - filtro sem efeito, sem erro nenhum.
        *   NAO restaurar eh proposital: o REPORT FORM roda DEPOIS de
        *   PrepararDados, entao devolver o DELETED para OFF no fim daqui
        *   reexporia justamente as linhas que acabaram de ser filtradas. ON eh
        *   o estado que o config.prg define para a aplicacao.
        loc_cDeletedOrig = SET("DELETED")
        SET DELETED ON

        TRY
            SET EXACT OFF
            loc_nTipo  = THIS.this_nTipo
            loc_nTipo2 = 0

            *-- Filtros usados direto no laco (legado: variaveis locais do topo
            *   da PROCEDURE processamento)
            loc_cGCliente = ALLTRIM(THIS.this_cGrupoConta)
            loc_cCCliente = ALLTRIM(THIS.this_cContaConta)
            loc_nOpEnv    = THIS.this_nEnvelope
            loc_cFasePrev = ALLTRIM(THIS.this_cFasePrevisao)
            loc_cGrp      = ALLTRIM(THIS.this_cFaseGrdGrupo)
            loc_cCta      = ALLTRIM(THIS.this_cFuncionarioGrdGrupo)

            *-- Periodo de encerramento (so vale quando this_lEncerrada = .T.)
            loc_dIniEnc = fDtoSQL(THIS.this_dDtIEncerramento)
            loc_dFimEnc = fDtoSQL(THIS.this_dDtFEncerramento, "23:59:59")

            THIS.CriarCursorRelatorio()
            THIS.CopiarImagemBranca()

            IF !THIS.CarregarCadastrosBase()
                loc_lAbortar = .T.
            ENDIF

            IF !loc_lAbortar
                loc_cOperacao = ALLTRIM(NVL(cursor_4c_CdPam.DoppPads, ""))
                loc_cServico  = ALLTRIM(NVL(cursor_4c_CdPam.DoppServs, ""))

                IF !THIS.CarregarOpsPendentes(loc_cOperacao, loc_cServico)
                    loc_lAbortar = .T.
                ENDIF
            ENDIF

            IF !loc_lAbortar
                *-- Promocao (Tipo 3): lista de produtos da promocao informada
                THIS.FecharCursor("cursor_4c_Promocao")
                IF loc_nTipo = 3 AND !EMPTY(THIS.this_cPromocaoProduto)
                    IF THIS.ExecutarSQL("SELECT Cpros FROM SigPrPmi WHERE Promos = " + ;
                            EscaparSQL(ALLTRIM(THIS.this_cPromocaoProduto)), ;
                            "cursor_4c_Promocao", "cursor_4c_Promocao") < 0
                        loc_lAbortar = .T.
                    ELSE
                        SELECT cursor_4c_Promocao
                        INDEX ON Cpros TAG Cpros
                    ENDIF
                ELSE
                    CREATE CURSOR cursor_4c_Promocao (Cpros c(14))
                    SELECT cursor_4c_Promocao
                    INDEX ON Cpros TAG Cpros
                ENDIF
            ENDIF

            IF !loc_lAbortar
                *-- OPs marcadas na grade (tipos 7 e 9)
                loc_lSelOp = .F.
                THIS.FecharCursor("cursor_4c_NopSel")
                IF INLIST(loc_nTipo, 7, 9) AND USED(THIS.this_cCursorOpPendente)
                    SELECT Nops FROM (THIS.this_cCursorOpPendente) ;
                        WHERE Marca = 1 INTO CURSOR cursor_4c_NopSel READWRITE
                    SELECT cursor_4c_NopSel
                    INDEX ON Nops TAG Nops
                    loc_lSelOp = (RECCOUNT("cursor_4c_NopSel") > 0)
                ELSE
                    CREATE CURSOR cursor_4c_NopSel (Nops n(10))
                    SELECT cursor_4c_NopSel
                    INDEX ON Nops TAG Nops
                ENDIF

                *-- Datas de encerramento das OPs (so no modo Encerrada)
                THIS.FecharCursor("cursor_4c_Mfas")
                IF THIS.this_lEncerrada
                    IF THIS.ExecutarSQL("SELECT Nops, MAX(Datas) AS Datas FROM SigPdMvf GROUP BY Nops", ;
                            "cursor_4c_Mfas", "cursor_4c_Mfas") < 0
                        loc_lAbortar = .T.
                    ELSE
                        SELECT cursor_4c_Mfas
                        INDEX ON Nops TAG Nops
                    ENDIF
                ENDIF
            ENDIF

            IF !loc_lAbortar
                IF !THIS.EmModoHeadless()
                    loc_oProg = CREATEOBJECT("fwprogressbar", ;
                        "Processando Dados das OPs...", RECCOUNT("cursor_4c_OpPend"))
                    IF VARTYPE(loc_oProg) = "O"
                        loc_oProg.Show()
                    ENDIF
                ENDIF

                SELECT cursor_4c_OpPend
                SCAN
                    IF VARTYPE(loc_oProg) = "O"
                        loc_oProg.Update(.T.)
                    ENDIF

                    loc_dEncerra = {}

                    IF THIS.this_lEncerrada
                        IF !SEEK(cursor_4c_OpPend.Numps, "cursor_4c_Mfas", "Nops")
                            LOOP
                        ENDIF
                        IF !BETWEEN(NVL(cursor_4c_Mfas.Datas, {}), loc_dIniEnc, loc_dFimEnc)
                            LOOP
                        ENDIF
                        loc_dEncerra = ConverterParaData(cursor_4c_Mfas.Datas)
                    ENDIF

                    *-- Movimentacao de fase da OP corrente
                    THIS.FecharCursor("cursor_4c_PdMvf")
                    IF THIS.ExecutarSQL("SELECT Nops, cIdChaves, Emps, Dopps, Numps, GrupoOs, Pesos, Qtds, " + ;
                            "ContaOs, GrupoDs, ContaDs, Nenvs, CodPds, Datas, Ordems " + ;
                            "FROM SigPdMvf WHERE Nops = " + FormatarNumeroSQL(cursor_4c_OpPend.Numps, 0) + ;
                            " ORDER BY cIdChaves DESC", "cursor_4c_PdMvf", "cursor_4c_PdMvf") < 0
                        EXIT
                    ENDIF
                    IF RECCOUNT("cursor_4c_PdMvf") = 0
                        LOOP
                    ENDIF

                    loc_cOpCompara = IIF(ALLTRIM(cursor_4c_OpPend.Dopps) == loc_cOperacao, ;
                                         loc_cOperacao, loc_cServico)

                    =SEEK(cursor_4c_PdMvf.Dopps, "cursor_4c_CdOpd", "Dopps")
                    SELECT cursor_4c_CdOpd
                    loc_lEnvelope = (ALLTRIM(NVL(cursor_4c_CdOpd.Nivels, "")) != loc_cOpCompara) ;
                                    OR (NVL(cursor_4c_CdOpd.ChkDests, 0) = 1)

                    DO CASE
                        CASE loc_nTipo = 1      && Cliente
                            THIS.TratarCliente(loc_lEnvelope, loc_dEncerra)

                        CASE loc_nTipo = 2      && Pedido
                            THIS.TratarPedido(loc_lEnvelope, loc_dEncerra)

                        CASE loc_nTipo = 3      && Produto
                            THIS.TratarPedido(loc_lEnvelope, loc_dEncerra)

                        CASE loc_nTipo = 4      && Previsao
                            THIS.TratarOutros(loc_dEncerra)

                        CASE loc_nTipo = 5      && Funcionario
                            IF (EMPTY(loc_cGCliente) OR ALLTRIM(cursor_4c_PdMvf.GrupoDs) == loc_cGCliente) AND ;
                               (EMPTY(loc_cCCliente) OR ALLTRIM(cursor_4c_PdMvf.ContaDs) == loc_cCCliente)
                                THIS.TratarOutros(loc_dEncerra)
                            ENDIF

                        CASE loc_nTipo = 6      && Envelope
                            loc_nEnv = cursor_4c_PdMvf.Nenvs
                            IF cursor_4c_PdMvf.Nenvs = cursor_4c_PdMvf.Nops
                                loc_nEnv = cursor_4c_PdMvf.Numps
                            ENDIF
                            IF loc_nEnv = loc_nOpEnv OR loc_nOpEnv = 0
                                THIS.IncluirTmp(loc_nTipo, loc_lEnvelope, loc_dEncerra)
                            ENDIF

                        CASE loc_nTipo = 7      && OP
                            loc_nTipo2 = THIS.this_nTipoOpEnvelope
                            loc_nNumOp = INT(cursor_4c_PdMvf.Nops / 10000)
                            IF loc_nNumOp = loc_nOpEnv OR loc_nOpEnv = 0
                                IF !loc_lSelOp OR SEEK(loc_nNumOp, "cursor_4c_NopSel", "Nops")
                                    THIS.TratarOutros(loc_dEncerra)
                                ENDIF
                            ENDIF

                        CASE loc_nTipo = 8      && Geral
                            THIS.IncluirTmp(loc_nTipo, loc_lEnvelope, loc_dEncerra)
                            loc_nTipo2 = THIS.this_nOrdemGeral

                        CASE loc_nTipo = 9      && Fase Sintetico
                            loc_nTipo2 = THIS.this_nOrdemFSintetico
                            loc_nNumOp = INT(cursor_4c_PdMvf.Nops / 10000)
                            IF !loc_lSelOp OR SEEK(loc_nNumOp, "cursor_4c_NopSel", "Nops")
                                THIS.TratarFaseSintetico(loc_dEncerra)
                            ENDIF

                        CASE loc_nTipo = 10     && Fase Analitico
                            THIS.TratarFaseAnalitico(loc_dEncerra)

                        CASE loc_nTipo = 11     && Data Entrega do Pedido
                            IF EMPTY(loc_cFasePrev) OR ALLTRIM(cursor_4c_PdMvf.GrupoDs) == loc_cFasePrev
                                THIS.TratarEntrega(loc_dEncerra)
                            ENDIF

                        CASE loc_nTipo = 12     && Resumo de Produtos
                            THIS.TratarOutros(loc_dEncerra)

                        CASE loc_nTipo = 13     && Resumo de Pedras
                            THIS.TratarPedra()

                        CASE loc_nTipo = 14     && Por OP Sintetico
                            THIS.IncluirTmp(loc_nTipo, .F., {})

                        CASE loc_nTipo = 15     && Grande Grupo
                            IF (EMPTY(loc_cGrp) OR ALLTRIM(cursor_4c_PdMvf.GrupoDs) == loc_cGrp) AND ;
                               (EMPTY(loc_cCta) OR ALLTRIM(cursor_4c_PdMvf.ContaDs) == loc_cCta)
                                THIS.TratarGrandeGrupo()
                            ENDIF

                        CASE loc_nTipo = 16     && Resumo de Material Agregado
                            IF (EMPTY(loc_cGrp) OR ALLTRIM(cursor_4c_PdMvf.GrupoDs) == loc_cGrp) AND ;
                               (EMPTY(loc_cCta) OR ALLTRIM(cursor_4c_PdMvf.ContaDs) == loc_cCta)
                                THIS.TratarGrandeGrupo()
                            ENDIF

                        CASE loc_nTipo = 17     && Data Entrega do Pedido (Conserto)
                            IF EMPTY(loc_cFasePrev) OR ALLTRIM(cursor_4c_PdMvf.GrupoDs) == loc_cFasePrev
                                THIS.TratarEntregaConserto(loc_dEncerra)
                            ENDIF
                    ENDCASE

                    SELECT cursor_4c_OpPend
                ENDSCAN

                IF VARTYPE(loc_oProg) = "O"
                    loc_oProg.Complete(.T.)
                    loc_oProg.Release()
                    loc_oProg = .NULL.
                ENDIF

                *-- Cabecalho, ordenacao, totais e filtros finais
                THIS.MontarCabecalho(loc_nTipo, loc_nTipo2, loc_dIniEnc, loc_dFimEnc)
                THIS.AplicarFiltrosFaseAnalitico(loc_nTipo)

                SELECT (THIS.this_cCursorDados)
                GO TOP
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            IF VARTYPE(loc_oProg) = "O"
                loc_oProg.Release()
            ENDIF
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_lErroExibido  = .T.
            MsgErro("Erro ao preparar dados do relat" + CHR(243) + "rio:" + CHR(13) + ;
                    "Erro: " + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro")
        FINALLY
            IF loc_cExatoOrig == "ON"
                SET EXACT ON
            ELSE
                SET EXACT OFF
            ENDIF
            *-- loc_cDeletedOrig fica registrado so para diagnostico: DELETED
            *   permanece ON de proposito (ver comentario no topo do metodo)
            IF loc_cDeletedOrig == "OFF"
                SET DELETED ON
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CriarCursorRelatorio - Create Cursor TmpRelat + os 25 indices do legado.
    * Estrutura e tags transcritas LITERALMENTE da PROCEDURE processamento:
    * cada Tratar*/MontarCabecalho faz SET ORDER TO numa dessas tags, entao
    * perder uma tag quebra o Seek() de deduplicacao e duplica linhas.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CriarCursorRelatorio()
        THIS.FecharCursor(THIS.this_cCursorDados)

        CREATE CURSOR TmpRelat (Tipo n(2), Tipo2 n(1), Op c(6), Sequencia c(4), Fase c(10), ;
            Peso n(12,3), Qtde n(12,3), CPros c(14), Envelope n(10), Data t, IClis c(10), ;
            RClis c(40), Prevs d, Dopes c(20), Numes n(6), Grupos c(10), Contas c(10), ;
            Unids c(3), CFuncs c(10), DFuncs c(30), PercPeso n(7,2), PercQtde n(7,2), ;
            Linhas c(10), QtConsumo n(6), Colecoes c(10), Reffs c(40), Notas c(6), ;
            DtEncerra d, Classis c(12), PrazoEnts d, dpros c(40), dFase c(30), Nivel n(1), ;
            Obses M, DtEmis D, Mats c(14), cProEqs c(14), Ordimg c(15), Abrevs c(3), ;
            ndias n(6), PFase c(10), pDfase c(30), CodCors c(4), Mercs c(3), dMercs c(30), ;
            Qtd1s n(12,3), cUnis c(3), Qtd2s n(12,3), cUniPs c(3), QtOps n(6), Compos m, ;
            DesCols c(40), MatPrincs c(14), CodTams c(4))

        SELECT TmpRelat
        INDEX ON Op TAG Op
        INDEX ON DTOS(Prevs) + Op + Sequencia TAG PrevOp
        INDEX ON DTOS(Prevs) + Op + Sequencia + Cpros + CodTams TAG PrevOpPrTm
        INDEX ON Op + DTOS(Prevs) TAG OpPrev
        INDEX ON Fase + cFuncs + Op + Sequencia + Cpros TAG OpCpro
        INDEX ON Fase + cFuncs + cProEqs + Cpros + Op + Sequencia TAG OpCproEq
        INDEX ON Op + Sequencia + Iclis TAG NopSeq
        INDEX ON Op + Sequencia + Iclis + Cpros + CodTams TAG NopPrTm
        INDEX ON Op + Fase + Sequencia TAG OpFase
        INDEX ON MatPrincs + Fase TAG Fase
        INDEX ON Fase + STR(Envelope) TAG FaseEnv
        INDEX ON Envelope TAG Envelope
        INDEX ON Cpros TAG cpros
        INDEX ON STR(Tipo,2) + pFase + Fase + Classis + Op + Sequencia + STR(Tipo2,1) + Iclis TAG FaseOP
        INDEX ON STR(Tipo,2) + pFase + Fase + Classis + DTOS(Prevs) + Iclis + Cpros + Op + Sequencia + STR(Tipo2,1) TAG FaseAn
        INDEX ON STR(Tipo,2) + pFase + Fase + Classis + DTOS(Prevs) + Dopes + Op + Sequencia + STR(Tipo2,1) TAG FaseAn2
        INDEX ON STR(Tipo,2) + pFase + Fase + cfuncs + Iclis + cpros + STR(Tipo2,1) TAG FaseAn3
        INDEX ON STR(Tipo,2) + Op + Fase + cfuncs + Sequencia TAG FaseAn4
        INDEX ON Fase + STR(Nivel,1) + Cfuncs + Cpros TAG Pedra
        INDEX ON Fase + cFuncs + STR(Nivel,1) + Op + Sequencia + Mats + Cpros TAG PedraQ
        INDEX ON STR(Tipo,2) + Fase + cFuncs + Mercs + cUnis + cUniPs TAG GrdGrupo
        INDEX ON STR(Tipo,2) + Fase + cFuncs + Cpros TAG ResumoMat
        INDEX ON Dopes + STR(Numes,6) + Op + Sequencia + Cpros TAG Pedido
        INDEX ON MatPrincs + Dopes TAG MatDescFas
    ENDPROC

    *--------------------------------------------------------------------------
    * CopiarImagemBranca - Equivalente do bloco "Criacao da Imagem em Branco"
    * do legado. O legado le BrJpg.JPG da pasta do banco e grava
    * Sys(2023)\FBRANCOS.JPG; aqui o arquivo vem de vbmp\brjpg.jpg.
    * COPY FILE no lugar do Append Memo/Copy Memo: o resultado em disco eh o
    * mesmo e nao precisa do cursor crBranco intermediario.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CopiarImagemBranca()
        LOCAL loc_cOrigem, loc_cDestino

        loc_cOrigem  = gc_4c_CaminhoIcones + "brjpg.jpg"
        loc_cDestino = ADDBS(SYS(2023)) + "FBRANCOS.JPG"

        IF FILE(loc_cOrigem)
            SET SAFETY OFF
            COPY FILE (loc_cOrigem) TO (loc_cDestino)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarCadastrosBase - Cursores de apoio que o legado monta no Init do
    * form (crSigCdPam/Pac/Ope/Opd/Gcr/Grp/Gpr/Cli/Cls). Tanto o Form (grades
    * e lookups) quanto os Tratar* deste BO dependem deles, por isso eh PUBLIC
    * (regra #51 - metodo chamado de fora nunca pode ser PROTECTED).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarCadastrosBase()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        THIS.FecharCursor("cursor_4c_CdPam")
        IF THIS.ExecutarSQL("SELECT CGruEstPs, DoppPads, DoppServs, MascNums, DivOps, " + ;
                "TpInstalas, Ouros, OpConsljs FROM SigCdPam", ;
                "cursor_4c_CdPam", "cursor_4c_CdPam") >= 0

            THIS.FecharCursor("cursor_4c_CdPac")
            IF THIS.ExecutarSQL("SELECT acroppds FROM SigCdPac", ;
                    "cursor_4c_CdPac", "cursor_4c_CdPac") >= 0

                THIS.FecharCursor("cursor_4c_CdOpe")
                IF THIS.ExecutarSQL("SELECT Dopes, Globalizas, Servicos, Abrevs FROM SigCdOpe", ;
                        "cursor_4c_CdOpe", "cursor_4c_CdOpe") >= 0
                    SELECT cursor_4c_CdOpe
                    INDEX ON Dopes TAG Dopes

                    THIS.FecharCursor("cursor_4c_CdOpd")
                    IF THIS.ExecutarSQL("SELECT Dopps, Nivels, CravCers, GrComps, SepPedras, " + ;
                            "Origems, Destinos, EstOrigs, EstDests, ChkDests FROM SigCdOpd", ;
                            "cursor_4c_CdOpd", "cursor_4c_CdOpd") >= 0
                        SELECT cursor_4c_CdOpd
                        INDEX ON Dopps TAG Dopps

                        loc_lSucesso = THIS.CarregarCadastrosBase2()
                    ENDIF
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarCadastrosBase2 - Segunda metade de CarregarCadastrosBase.
    * Dividido em dois metodos apenas para nao empilhar 9 IFs aninhados
    * (VFP9 compila, mas o bloco fica ilegivel); a ordem e as queries sao as
    * mesmas do Init do legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarCadastrosBase2()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        THIS.FecharCursor("cursor_4c_CdGcr")
        IF THIS.ExecutarSQL("SELECT Codigos, Descrs, OsAlfuns FROM SigCdGcr WHERE GerBals = 1", ;
                "cursor_4c_CdGcr", "cursor_4c_CdGcr") >= 0
            SELECT cursor_4c_CdGcr
            INDEX ON Codigos TAG Codigos
            INDEX ON Descrs TAG Descrs

            THIS.FecharCursor("cursor_4c_CdGrp")
            IF THIS.ExecutarSQL("SELECT Cgrus, SemiAcabs, Mercs, CEstoqs, ImpOps, DGrus FROM SigCdGrp", ;
                    "cursor_4c_CdGrp", "cursor_4c_CdGrp") >= 0
                SELECT cursor_4c_CdGrp
                INDEX ON Cgrus TAG Cgrus

                THIS.FecharCursor("cursor_4c_CdGpr")
                IF THIS.ExecutarSQL("SELECT Codigos, Descs, MatPrincs FROM SigCdGpr", ;
                        "cursor_4c_CdGpr", "cursor_4c_CdGpr") >= 0
                    SELECT cursor_4c_CdGpr
                    INDEX ON Codigos TAG Codigos

                    THIS.FecharCursor("cursor_4c_CdCli")
                    IF THIS.ExecutarSQL("SELECT IClis, RClis, GruProds, Inativas FROM SigCdCli " + ;
                            "WHERE GerBals = 1", "cursor_4c_CdCli", "cursor_4c_CdCli") >= 0
                        SELECT cursor_4c_CdCli
                        INDEX ON IClis TAG BalCodigo
                        INDEX ON RClis TAG BalNome
                        INDEX ON IClis TAG Iclis
                        INDEX ON RClis TAG Rclis

                        THIS.FecharCursor("cursor_4c_CdCls")
                        IF THIS.ExecutarSQL("SELECT a.Cods, a.Descs, b.CGrus FROM SigCdCls a " + ;
                                "LEFT JOIN SigCdCla b ON a.Cods = b.Cods", ;
                                "cursor_4c_CdCls", "cursor_4c_CdCls") >= 0
                            SELECT cursor_4c_CdCls
                            INDEX ON Cods + CGrus TAG Cods
                            UPDATE cursor_4c_CdCls SET CGrus = "" WHERE ISNULL(CGrus)
                            GO TOP IN cursor_4c_CdCls
                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarCursorTipoOp - Monta a grade "Movimentacao" (CsOperacao do
    * legado): as operacoes de producao com uma coluna Marca para o usuario
    * marcar. Chamado pelo Form (PUBLIC - regra #51).
    *   Select 0 as Marca, Abrevs, Dopes From CrSigCdOpe
    *    Where Globalizas in(1,2) Or Servicos in(1,2) Into Cursor CsOperacao
    *--------------------------------------------------------------------------
    PROCEDURE CarregarCursorTipoOp()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF !USED("cursor_4c_CdOpe")
            IF !THIS.CarregarCadastrosBase()
                RETURN .F.
            ENDIF
        ENDIF

        THIS.FecharCursor(THIS.this_cCursorTipoOp)
        SELECT 0 AS Marca, Abrevs, Dopes FROM cursor_4c_CdOpe ;
            WHERE INLIST(Globalizas, 1, 2) OR INLIST(Servicos, 1, 2) ;
            INTO CURSOR (THIS.this_cCursorTipoOp) READWRITE
        SELECT (THIS.this_cCursorTipoOp)
        INDEX ON Dopes TAG dopes
        GO TOP
        loc_lSucesso = .T.

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarTiposGeracaoOp - Tipos de Geracao de OP a que o usuario logado
    * tem acesso (bloco "Checa os acessos de tipo de producao" do Init legado:
    * SigInTgo filtrado por fChecaAcesso('SIGPRGLOT', <codigo>)).
    * Chamado pelo Form (PUBLIC - regra #51).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarTiposGeracaoOp()
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        THIS.FecharCursor("cursor_4c_TgOpsTodos")
        IF THIS.ExecutarSQL("SELECT 0 AS Acesso, Codigos, Descs FROM SigInTgo", ;
                "cursor_4c_TgOpsTodos", "cursor_4c_TgOpsTodos") >= 0
            SELECT cursor_4c_TgOpsTodos
            SCAN
                IF fChecaAcesso("SIGPRGLOT", ALLTRIM(cursor_4c_TgOpsTodos.Codigos))
                    REPLACE Acesso WITH 1 IN cursor_4c_TgOpsTodos
                ENDIF
            ENDSCAN

            THIS.FecharCursor(THIS.this_cCursorTgOps)
            SELECT Codigos, Descs FROM cursor_4c_TgOpsTodos WHERE Acesso = 1 ;
                INTO CURSOR (THIS.this_cCursorTgOps) READWRITE
            SELECT (THIS.this_cCursorTgOps)
            INDEX ON Codigos TAG Codigos
            GO TOP
            THIS.FecharCursor("cursor_4c_TgOpsTodos")
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarOpsSelecionaveis - Monta a grade de OP (CsOpPend do legado) que
    * os Tipos 7 (OP) e 9 (Fase Sintetico) exibem para o usuario marcar.
    * Transcrito do Get_Tipo.InteractiveChange: agrupa Int(Numps/10000) das
    * OPs em aberto ou encerradas. Deixa this_lProcessou ligado para PrepararDados
    * reaproveitar os cursores, como o legado faz. PUBLIC (regra #51).
    *--------------------------------------------------------------------------
    PROCEDURE CarregarOpsSelecionaveis()
        LOCAL loc_lSucesso, loc_cOperacao, loc_cServico

        loc_lSucesso = .F.

        IF !USED("cursor_4c_CdPam")
            IF !THIS.CarregarCadastrosBase()
                RETURN .F.
            ENDIF
        ENDIF

        loc_cOperacao = ALLTRIM(NVL(cursor_4c_CdPam.DoppPads, ""))
        loc_cServico  = ALLTRIM(NVL(cursor_4c_CdPam.DoppServs, ""))

        IF THIS.CarregarNecessidades(loc_cOperacao, loc_cServico)
            THIS.FecharCursor(THIS.this_cCursorOpPendente)
            SELECT 0 AS Marca, INT(Numps / 10000) AS Nops ;
                FROM cursor_4c_OpPend1 GROUP BY 2 ;
                UNION ALL ;
                SELECT 0 AS Marca, INT(Numps / 10000) AS Nops ;
                FROM cursor_4c_OpPend2 GROUP BY 2 ;
                INTO CURSOR (THIS.this_cCursorOpPendente) READWRITE
            SELECT (THIS.this_cCursorOpPendente)
            GO TOP
            *-- o legado liga Processou aqui para o processamento nao repetir
            *   as duas consultas a SigCdNec
            THIS.this_lProcessou = .T.
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarNecessidades - As duas consultas a SigCdNec (operacao padrao e
    * operacao de servico) que alimentam cursor_4c_OpPend1/2.
    *   Where EmpDNps BetWeen '<empresa><dopp>0000000000'
    *                     And '<empresa><dopp>9999999999' And ChkSubn = <flag>
    * ChkSubn eh coluna bit: comparar com 1/0, nunca com .T./.F. (regra #13).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarNecessidades(par_cOperacao, par_cServico)
        LOCAL loc_lSucesso, loc_cEmpresa, loc_cFlag, loc_cSQL

        loc_lSucesso = .F.
        loc_cEmpresa = go_4c_Sistema.cCodEmpresa
        loc_cFlag    = IIF(THIS.this_lEncerrada, "1", "0")

        loc_cSQL = "SELECT Numps, Dopps, cIdChaves FROM SigCdNec " + ;
                   " WHERE EmpDNps BETWEEN " + ;
                   EscaparSQL(loc_cEmpresa + par_cOperacao + STR(0, 10)) + " AND " + ;
                   EscaparSQL(loc_cEmpresa + par_cOperacao + "9999999999") + ;
                   "   AND ChkSubn = " + loc_cFlag + ;
                   " ORDER BY Numps, Dopps, cIdChaves"

        THIS.FecharCursor("cursor_4c_OpPend1")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPend1", "cursor_4c_OpPend1") >= 0
            loc_cSQL = "SELECT Numps, Dopps, cIdChaves FROM SigCdNec " + ;
                       " WHERE EmpDNps BETWEEN " + ;
                       EscaparSQL(loc_cEmpresa + par_cServico + STR(0, 10)) + " AND " + ;
                       EscaparSQL(loc_cEmpresa + par_cServico + "9999999999") + ;
                       "   AND ChkSubn = " + loc_cFlag + ;
                       " ORDER BY Numps, Dopps, cIdChaves"

            THIS.FecharCursor("cursor_4c_OpPend2")
            IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPend2", "cursor_4c_OpPend2") >= 0
                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarOpsPendentes - Une cursor_4c_OpPend1 + cursor_4c_OpPend2 em
    * cursor_4c_OpPend (OpPendente do legado), que eh o laco principal de
    * PrepararDados. Respeita this_lProcessou: se o Form ja consultou
    * SigCdNec (tipos 7 e 9), reaproveita e desliga a flag, como o legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarOpsPendentes(par_cOperacao, par_cServico)
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        IF THIS.this_lProcessou AND USED("cursor_4c_OpPend1") AND USED("cursor_4c_OpPend2")
            loc_lSucesso = .T.
        ELSE
            loc_lSucesso = THIS.CarregarNecessidades(par_cOperacao, par_cServico)
        ENDIF
        THIS.this_lProcessou = .F.

        IF loc_lSucesso
            THIS.FecharCursor("cursor_4c_OpPend")
            SELECT Numps, Dopps FROM cursor_4c_OpPend1 ;
                UNION ALL ;
                SELECT Numps, Dopps FROM cursor_4c_OpPend2 ;
                INTO CURSOR cursor_4c_OpPend READWRITE
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * IncluirTmp - PROCEDURE incluitmp do legado.
    * Usada pelos Tipos 6 (Envelope), 8 (Geral) e 14 (Por OP Sintetico).
    * No legado lcChave eh sempre 'lcOp + lcSeq' com a tag NopSeq (o ramo que
    * definia 'lnEnv'/tag Envelope eh imediatamente sobrescrito pelo proprio
    * legado); o Tipo 14 nao usa lcChave - tem ramo proprio na tag Pedido.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE IncluirTmp(par_nTipo, par_lEnvelope, par_dEncerra)
        LOCAL loc_nTipo, loc_cTpGOps, loc_nCodObs, loc_cPedido, loc_nCodigo
        LOCAL loc_cOp, loc_cSeq, loc_nEnv, loc_nQtde, loc_nMarcado, loc_nDia
        LOCAL loc_cConta, loc_cSQL, loc_nPeso, loc_nQtdeGrav

        loc_nTipo    = par_nTipo
        loc_nCodObs  = THIS.this_nCodObs
        loc_cPedido  = ALLTRIM(THIS.this_cPedido)
        loc_nCodigo  = THIS.this_nNumeroPedido
        loc_cTpGOps  = ""

        DO CASE
            CASE loc_nTipo = 6
                loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsEnvelope)
            CASE loc_nTipo = 8
                loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsGeral)
            CASE loc_nTipo = 14
                loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsPedido)
        ENDCASE

        SELECT TmpRelat
        IF INLIST(loc_nTipo, 6, 8)
            SET ORDER TO NOpSeq
        ENDIF

        *-- Mena - 02/02/2018 - prazo de entrega do conserto quando a OP vem da
        *   loja: EMPRESA = ROUND(nops/10000000,0) e NUMES = resto - 2000000
        loc_cSQL = "SELECT DISTINCT a.Nops, a.Qtds, a.DataEs, " + ;
            "CONVERT(varchar(max), a.obss) AS obss, a.codtgops, b.codobs, " + ;
            "CONVERT(varchar(max), b.obses) AS obses, " + ;
            "ISNULL((SELECT m.prazoents FROM sigmvcab m " + ;
            "         WHERE m.numes = a.nops-(ROUND(a.nops/10000000,0)*10000000)-2000000 " + ;
            "           AND m.dopes = " + EscaparSQL(ALLTRIM(NVL(cursor_4c_CdPam.opconsljs, ""))) + ;
            "           AND m.emps = (SELECT e.cemps FROM sigcdemp e " + ;
            "                          WHERE e.nemps = ROUND(a.nops/10000000,0))), b.prazoents) AS prazoEnts, " + ;
            "b.dopes, b.numes, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.Datas " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            "ORDER BY a.Nops, a.qtds, a.dataes, b.codObs"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            loc_nQtde = cursor_4c_OpPic.Qtds
            IF (loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs) OR loc_nQtde = 0
                LOOP
            ENDIF

            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF

            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cOp  = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")

            IF par_lEnvelope
                loc_nEnv = cursor_4c_PdMvf.Nenvs
                IF cursor_4c_PdMvf.Nenvs = cursor_4c_PdMvf.Nops
                    loc_nEnv = cursor_4c_PdMvf.Numps
                ENDIF
            ELSE
                loc_nEnv = 0
            ENDIF

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT a.CPros, a.Dpros, a.PesoMs, a.CUnis, a.colecoes, b.descs " + ;
                    "FROM SigCdPro a LEFT JOIN SigCdCol b ON a.colecoes = b.colecoes " + ;
                    "WHERE a.Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")
            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")

            IF loc_nTipo = 14
                loc_nMarcado = THIS.ContarOperacoesMarcadas()

                IF (EMPTY(loc_cPedido) OR ALLTRIM(cursor_4c_OpPic.Dopes) == loc_cPedido) AND ;
                   (EMPTY(loc_nCodigo) OR cursor_4c_OpPic.numes = loc_nCodigo) AND ;
                   (loc_nMarcado = 0 OR THIS.OperacaoMarcada(cursor_4c_OpPic.Dopes))

                    IF NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR NVL(cursor_4c_CdOpe.Servicos, 0) = 1
                        loc_cConta = cursor_4c_OpPic.ContaOs
                    ELSE
                        loc_cConta = cursor_4c_OpPic.ContaDs
                    ENDIF

                    THIS.FecharCursor("cursor_4c_Cliente")
                    IF THIS.ExecutarSQL("SELECT Iclis, Rclis FROM SigCdCli WHERE Iclis = " + ;
                            EscaparSQL(loc_cConta), "cursor_4c_Cliente", "cursor_4c_Cliente") < 0
                        RETURN .F.
                    ENDIF

                    SELECT TmpRelat
                    SET ORDER TO Pedido
                    IF !SEEK(cursor_4c_OpPic.Dopes + STR(cursor_4c_OpPic.Numes, 6))
                        APPEND BLANK
                        REPLACE Dopes  WITH cursor_4c_OpPic.Dopes, ;
                                Numes  WITH cursor_4c_OpPic.Numes, ;
                                Iclis  WITH NVL(cursor_4c_Cliente.Iclis, ""), ;
                                Rclis  WITH NVL(cursor_4c_Cliente.Rclis, ""), ;
                                Op     WITH loc_cOp, ;
                                Prevs  WITH ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {})), ;
                                Obses  WITH NVL(cursor_4c_OpPic.Obses, ""), ;
                                Tipo   WITH loc_nTipo, ;
                                DtEmis WITH ConverterParaData(NVL(cursor_4c_OpPic.Datas, {})) ;
                             IN TmpRelat
                    ENDIF
                ENDIF
            ELSE
                SELECT TmpRelat
                IF !SEEK(loc_cOp + loc_cSeq)
                    *-- Mena - 02/02/2017 - no Tipo 8 a Data vem do prazo de
                    *   entrega do conserto, nao da data da movimentacao
                    INSERT INTO TmpRelat (Tipo, Op, Sequencia, CPros, Envelope, Fase, Data, ;
                            IClis, RClis, Prevs, Unids, DtEncerra, Dpros, Obses, DesCols) ;
                        VALUES (loc_nTipo, loc_cOp, loc_cSeq, cursor_4c_PdMvf.CodPds, loc_nEnv, ;
                            cursor_4c_PdMvf.GrupoDs, ;
                            IIF(INLIST(loc_nTipo, 8), NVL(cursor_4c_OpPic.PrazoEnts, {}), ;
                                NVL(cursor_4c_PdMvf.Datas, {})), ;
                            cursor_4c_PdMvf.ContaDs, cursor_4c_CdCli.RClis, ;
                            ConverterParaData(NVL(cursor_4c_OpPic.DataEs, {})), ;
                            cursor_4c_CdPro.CUnis, par_dEncerra, ;
                            cursor_4c_CdPro.Dpros, NVL(cursor_4c_OpPic.Obss, ""), ;
                            NVL(cursor_4c_CdPro.Descs, ""))
                ENDIF

                loc_nDia = IIF(!EMPTY(TmpRelat.Prevs), TmpRelat.Prevs - DATE(), 0)

                *-- No modo Encerrada o peso/qtde vem da movimentacao de fase;
                *   no modo em aberto, do peso medio do produto x quantidade
                loc_nPeso    = IIF(THIS.this_lEncerrada, cursor_4c_PdMvf.Pesos, ;
                                   cursor_4c_CdPro.PesoMs * loc_nQtde)
                loc_nQtdeGrav = IIF(THIS.this_lEncerrada, cursor_4c_PdMvf.Qtds, loc_nQtde)

                REPLACE ndias WITH loc_nDia, ;
                        Peso  WITH Peso + loc_nPeso, ;
                        Qtde  WITH Qtde + loc_nQtdeGrav IN TmpRelat
            ENDIF

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarCliente - PROCEDURE tratacliente do legado (Tipo 1 - por Conta).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarCliente(par_lEnvelope, par_dEncerra)
        LOCAL loc_cGrupoC, loc_cContaC, loc_nCodObs, loc_cDoc, loc_nFoto
        LOCAL loc_dDtIvp, loc_dDtFvp, loc_dDtIvo, loc_dDtFvo, loc_nCompo
        LOCAL loc_cTpGOps, loc_cCodPro, loc_nNumOp, loc_cSQL, loc_cOp, loc_cSeq
        LOCAL loc_nEnv, loc_nOpR, loc_cObs, loc_lExec, loc_cVend

        loc_cGrupoC = ALLTRIM(THIS.this_cGrupoConta)
        loc_cContaC = ALLTRIM(THIS.this_cContaConta)
        loc_nCodObs = THIS.this_nCodObs
        loc_cDoc    = ALLTRIM(THIS.this_cDocumentoConta)
        loc_nFoto   = THIS.this_nFotoConta
        loc_nCompo  = THIS.this_nCompoConta
        loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsConta)
        loc_cCodPro = ALLTRIM(THIS.this_cProdutoConta)
        loc_nNumOp  = THIS.this_nEnvelopeConta
        loc_cVend   = ALLTRIM(THIS.this_cVendsConta)

        loc_dDtIvp = fDtoSQL(THIS.this_dDataiConta)
        loc_dDtFvp = fDtoSQL(THIS.this_dDatafConta, "23:59:59")
        loc_dDtIvo = fDtoSQL(THIS.this_dVOpIConta)
        loc_dDtFvo = fDtoSQL(THIS.this_dVOpfConta, "23:59:59")

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, " + ;
            "a.CodCors, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts, " + ;
            "b.CodObs, b.Notas, b.Datas, CONVERT(varchar(max), a.Obss) AS Obss, b.Vends " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            IIF(!EMPTY(loc_cCodPro), "  AND a.cpros = " + EscaparSQL(loc_cCodPro) + " ", "") + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, " + ;
            "b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts, b.CodObs"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")
            IF !INLIST(NVL(cursor_4c_CdOpe.Globalizas, 0), 1, 2) AND ;
               !INLIST(NVL(cursor_4c_CdOpe.Servicos, 0), 1, 2)
                LOOP
            ENDIF

            IF NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR NVL(cursor_4c_CdOpe.Servicos, 0) = 1
                IF !((EMPTY(loc_cGrupoC) OR ALLTRIM(cursor_4c_OpPic.GrupoOs) == loc_cGrupoC) AND ;
                     (EMPTY(loc_cContaC) OR ALLTRIM(cursor_4c_OpPic.ContaOs) == loc_cContaC))
                    LOOP
                ENDIF
            ELSE
                IF !((EMPTY(loc_cGrupoC) OR ALLTRIM(cursor_4c_OpPic.GrupoDs) == loc_cGrupoC) AND ;
                     (EMPTY(loc_cContaC) OR ALLTRIM(cursor_4c_OpPic.ContaDs) == loc_cContaC))
                    LOOP
                ENDIF
            ENDIF

            IF loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs
                LOOP
            ENDIF
            IF !EMPTY(loc_cDoc) AND ALLTRIM(NVL(cursor_4c_OpPic.Notas, "")) != loc_cDoc
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF
            IF !(EMPTY(THIS.this_dDatafConta) OR ;
                 BETWEEN(NVL(cursor_4c_OpPic.PrazoEnts, {}), loc_dDtIvp, loc_dDtFvp))
                LOOP
            ENDIF
            IF !(EMPTY(THIS.this_dVOpfConta) OR ;
                 BETWEEN(NVL(cursor_4c_OpPic.DataEs, {}), loc_dDtIvo, loc_dDtFvo))
                LOOP
            ENDIF

            *-- Richard em 26/02/2014 - filtro por vendedor
            IF !EMPTY(loc_cVend) AND PADR(loc_cVend, 10) != NVL(cursor_4c_OpPic.Vends, "")
                LOOP
            ENDIF

            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cOp  = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
            IF par_lEnvelope
                loc_nEnv = cursor_4c_PdMvf.Nenvs
                IF cursor_4c_PdMvf.Nenvs = cursor_4c_PdMvf.Nops
                    loc_nEnv = cursor_4c_PdMvf.Numps
                ENDIF
            ELSE
                loc_nEnv = 0
            ENDIF

            *-- Tiago - 28/08/2012 - filtro por OP tambem no Tipo Conta
            IF loc_nNumOp > 0
                loc_nOpR = INT(cursor_4c_PdMvf.Nops / 10000)
                IF loc_nNumOp != loc_nOpR
                    LOOP
                ENDIF
            ENDIF

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT CPros, PesoMs, CUnis, cproeqs" + ;
                    IIF(loc_nFoto = 1, ", CONVERT(varchar(max), figjpgs) AS figjpgs", "") + ;
                    " FROM SigCdPro WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")

            IF cursor_4c_OpPic.Qtds != 0
                INSERT INTO TmpRelat (Tipo, Op, Sequencia, CPros, Envelope, Qtde, Peso, Fase, ;
                        Data, IClis, RClis, Dopes, Numes, Prevs, Unids, DtEncerra, Notas, ;
                        PrazoEnts, CodCors, DtEmis, cProEqs, Obses) ;
                    VALUES (1, loc_cOp, loc_cSeq, cursor_4c_PdMvf.CodPds, loc_nEnv, ;
                        cursor_4c_OpPic.Qtds, cursor_4c_CdPro.PesoMs * cursor_4c_OpPic.Qtds, ;
                        cursor_4c_PdMvf.GrupoDs, NVL(cursor_4c_PdMvf.Datas, {}), ;
                        cursor_4c_PdMvf.ContaDs, cursor_4c_CdCli.RClis, ;
                        cursor_4c_CdOpe.Abrevs, cursor_4c_OpPic.Numes, ;
                        ConverterParaData(NVL(cursor_4c_OpPic.Dataes, {})), ;
                        cursor_4c_CdPro.Cunis, par_dEncerra, NVL(cursor_4c_OpPic.Notas, ""), ;
                        ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {})), ;
                        NVL(cursor_4c_OpPic.CodCors, ""), ;
                        ConverterParaData(NVL(cursor_4c_OpPic.Datas, {})), ;
                        NVL(cursor_4c_CdPro.Cproeqs, ""), NVL(cursor_4c_OpPic.Obss, ""))

                REPLACE Peso WITH (cursor_4c_CdPro.PesoMs * cursor_4c_OpPic.Qtds) IN TmpRelat

                IF loc_nFoto = 1
                    THIS.GravarImagemProduto(cursor_4c_PdMvf.CodPds, ;
                        NVL(cursor_4c_CdPro.FigJpgs, ""))
                ENDIF

                IF loc_nCompo = 1
                    THIS.FecharCursor("cursor_4c_PrCpo")
                    IF THIS.ExecutarSQL("SELECT a.Mats, b.Dpros, a.qtds, a.unicompos, a.pesos, " + ;
                            "a.cunips FROM SigPrCpo a, SigCdPro b " + ;
                            "WHERE a.Cpros = " + EscaparSQL(cursor_4c_CdPro.Cpros) + ;
                            "  AND a.Mats = b.Cpros", "cursor_4c_PrCpo", "cursor_4c_PrCpo") < 0
                        RETURN .F.
                    ENDIF

                    SELECT cursor_4c_PrCpo
                    loc_cObs = "Material       Descri" + CHR(231) + CHR(227) + "o" + ;
                               SPACE(40) + "Qtd   Uni        Qtd   Uni "
                    loc_lExec = .F.
                    SCAN
                        THIS.FecharCursor("cursor_4c_CdProC")
                        IF THIS.ExecutarSQL("SELECT CPros, CGrus FROM SigCdPro WHERE CPros = " + ;
                                EscaparSQL(cursor_4c_PrCpo.Mats), ;
                                "cursor_4c_CdProC", "cursor_4c_CdProC") < 0
                            RETURN .F.
                        ENDIF
                        =SEEK(NVL(cursor_4c_CdProC.CGrus, ""), "cursor_4c_CdGrp", "Cgrus")

                        IF (NVL(cursor_4c_CdGrp.CEstoqs, 0) != 1 AND ;
                            NVL(cursor_4c_CdGrp.ImpOps, 0) != 3) OR ;
                           !INLIST(NVL(cursor_4c_CdGrp.ImpOps, 0), 1, 3)
                            LOOP
                        ENDIF

                        loc_cObs = loc_cObs + CHR(13) + cursor_4c_PrCpo.Mats + " " + ;
                            NVL(cursor_4c_PrCpo.Dpros, "") + " " + ;
                            STR(cursor_4c_PrCpo.Qtds * cursor_4c_OpPic.Qtds, 12, 3) + " " + ;
                            NVL(cursor_4c_PrCpo.UniCompos, "") + " " + ;
                            STR(cursor_4c_PrCpo.Pesos * cursor_4c_OpPic.Qtds, 12, 3) + " " + ;
                            NVL(cursor_4c_PrCpo.cUnips, "")
                        loc_lExec = .T.
                    ENDSCAN
                    IF loc_lExec
                        REPLACE Compos WITH loc_cObs IN TmpRelat
                    ENDIF
                ENDIF
            ENDIF

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarPedido - PROCEDURE tratapedido do legado.
    * Atende os Tipos 2 (por Pedido) e 3 (por Produto).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarPedido(par_lEnvelope, par_dEncerra)
        LOCAL loc_nTipo, loc_cProduto, loc_cPedido, loc_nNumero, loc_cDope
        LOCAL loc_cRefF, loc_nCodObs, loc_cCod, loc_nFoto, loc_cpEq, loc_cGru
        LOCAL loc_cSgru, loc_cLin, loc_cCol, loc_cPromo, loc_cTpGOps, loc_cSQL
        LOCAL loc_nQtde, loc_lSegue, loc_cOp, loc_cSeq, loc_nEnv, loc_nX
        LOCAL loc_cGrupo, loc_cConta, loc_nDia

        loc_nTipo    = THIS.this_nTipo
        loc_cProduto = ALLTRIM(THIS.this_cProduto)
        loc_cPedido  = go_4c_Sistema.cCodEmpresa + PADR(THIS.this_cPedido, 20) + ;
                       STR(THIS.this_nNumeroPedido, 6)
        loc_nNumero  = THIS.this_nNumeroPedido
        loc_cDope    = THIS.this_cPedido
        loc_cRefF    = ALLTRIM(THIS.this_cRefFornecedorProduto)
        loc_nCodObs  = THIS.this_nCodObs
        loc_cCod     = ALLTRIM(THIS.this_cDocumentoPedido)
        loc_nFoto    = IIF(loc_nTipo = 2, THIS.this_nFotoPedido, THIS.this_nFotoProduto)
        loc_cpEq     = ALLTRIM(THIS.this_cEquivalente)
        loc_cGru     = ALLTRIM(THIS.this_cCdGrupoProduto)
        loc_cSgru    = ALLTRIM(THIS.this_cCdSgrupoProduto)
        loc_cLin     = ALLTRIM(THIS.this_cLinhaProduto)
        loc_cCol     = ALLTRIM(THIS.this_cColecaoProduto)
        loc_cPromo   = ALLTRIM(THIS.this_cPromocaoProduto)
        loc_cTpGOps  = ALLTRIM(THIS.this_cTgOpsProduto)

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.cIdChaves, " + ;
            "a.CodCors, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, " + ;
            "b.PrazoEnts, b.CodObs, b.Notas " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            "  AND NOT a.Qtds = 0 " + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.Notas, " + ;
            "a.cIdChaves, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts, b.CodObs"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            loc_nQtde  = cursor_4c_OpPic.Qtds
            loc_lSegue = .F.

            IF loc_nTipo = 3
                IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                    LOOP
                ENDIF

                THIS.FecharCursor("cursor_4c_CdPro")
                IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, " + ;
                        "Reffs, Cgrus, CravCers, cproeqs, Sgrus, CuniPs FROM SigCdPro " + ;
                        "WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                        "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                    RETURN .F.
                ENDIF

                IF (EMPTY(loc_cProduto) OR ALLTRIM(cursor_4c_PdMvf.CodPds) == loc_cProduto) AND ;
                   (loc_nCodObs = 0 OR NVL(cursor_4c_OpPic.codObs, 0) = loc_nCodObs) AND ;
                   (EMPTY(loc_cpEq) OR ALLTRIM(NVL(cursor_4c_CdPro.CproEqs, "")) == loc_cpEq ;
                        OR ALLTRIM(cursor_4c_PdMvf.CodPds) == loc_cpEq) AND ;
                   (EMPTY(loc_cGru) OR ALLTRIM(NVL(cursor_4c_CdPro.Cgrus, "")) == loc_cGru) AND ;
                   (EMPTY(loc_cSGru) OR ALLTRIM(NVL(cursor_4c_CdPro.Sgrus, "")) == loc_cSGru) AND ;
                   (EMPTY(loc_cLin) OR ALLTRIM(NVL(cursor_4c_CdPro.Linhas, "")) == loc_cLin) AND ;
                   (EMPTY(loc_cCol) OR ALLTRIM(NVL(cursor_4c_CdPro.Colecoes, "")) == loc_cCol) AND ;
                   (EMPTY(loc_cPromo) OR SEEK(cursor_4c_PdMvf.CodPds, "cursor_4c_Promocao", "Cpros")) AND ;
                   (EMPTY(loc_cTpGOps) OR ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) == loc_cTpGOps) AND ;
                   (EMPTY(loc_cRefF) OR ALLTRIM(NVL(cursor_4c_CdPro.Reffs, "")) == loc_cRefF)
                    loc_lSegue = .T.
                ENDIF

                IF loc_lSegue
                    *-- Grade de componentes (CsMatPrima): se o usuario marcou
                    *   grupo/material, so passa produto que tenha componente
                    *   casando com alguma das linhas marcadas
                    loc_nX = 0
                    IF USED(THIS.this_cCursorComposicao)
                        SELECT (THIS.this_cCursorComposicao)
                        COUNT TO loc_nX FOR !EMPTY(Cgrus) OR !EMPTY(mats)
                    ENDIF

                    IF loc_nX > 0
                        loc_lSegue = .F.
                        THIS.FecharCursor("cursor_4c_Compo")
                        IF THIS.ExecutarSQL("SELECT a.Mats, b.CGrus FROM SigPrCpo a " + ;
                                "LEFT JOIN SigCdPro b ON a.Mats = b.CPros " + ;
                                "WHERE a.CPros = " + EscaparSQL(cursor_4c_CdPro.Cpros), ;
                                "cursor_4c_Compo", "cursor_4c_Compo") < 0
                            RETURN .F.
                        ENDIF
                        SELECT cursor_4c_Compo
                        INDEX ON Cgrus + Mats TAG Cgrus
                        INDEX ON "   " + Mats TAG Mats

                        SELECT (THIS.this_cCursorComposicao)
                        SCAN
                            IF !EMPTY(Cgrus)
                                IF SEEK(EVALUATE(THIS.this_cCursorComposicao + ".Cgrus"), ;
                                        "cursor_4c_Compo", "Cgrus")
                                    loc_lSegue = .T.
                                    EXIT
                                ENDIF
                            ELSE
                                IF !EMPTY(mats)
                                    IF SEEK("   " + EVALUATE(THIS.this_cCursorComposicao + ".Mats"), ;
                                            "cursor_4c_Compo", "Mats")
                                        loc_lSegue = .T.
                                        EXIT
                                    ENDIF
                                ENDIF
                            ENDIF
                        ENDSCAN
                        SELECT cursor_4c_OpPic
                    ENDIF
                ENDIF
            ENDIF

            IF loc_nTipo = 2
                IF !EMPTY(loc_cDope) AND ;
                   (cursor_4c_OpPic.Emps + cursor_4c_OpPic.Dopes + ;
                    STR(cursor_4c_OpPic.Numes, 6)) == loc_cPedido AND ;
                   (EMPTY(loc_cCod) OR ALLTRIM(NVL(cursor_4c_OpPic.Notas, "")) == loc_cCod)
                    loc_lSegue = .T.
                ENDIF
                IF EMPTY(loc_cDope) AND THIS.OperacaoMarcada(cursor_4c_OpPic.Dopes) AND ;
                   (EMPTY(loc_cCod) OR ALLTRIM(NVL(cursor_4c_OpPic.Notas, "")) == loc_cCod) AND ;
                   (loc_nNumero = 0 OR cursor_4c_OpPic.Numes = loc_nNumero)
                    loc_lSegue = .T.
                ENDIF
                IF loc_lSegue AND (EMPTY(loc_cTpGOps) OR ;
                        ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) == loc_cTpGOps)
                    loc_lSegue = .T.
                ENDIF
            ENDIF

            IF loc_lSegue
                loc_cOp  = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
                loc_cSeq = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
                IF par_lEnvelope
                    loc_nEnv = cursor_4c_PdMvf.Nenvs
                    IF cursor_4c_PdMvf.Nenvs = cursor_4c_PdMvf.Nops
                        loc_nEnv = cursor_4c_PdMvf.Numps
                    ENDIF
                ELSE
                    loc_nEnv = 0
                ENDIF

                THIS.FecharCursor("cursor_4c_CdPro")
                IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, " + ;
                        "Reffs, Cgrus, CravCers, cproeqs, Sgrus, CuniPs FROM SigCdPro " + ;
                        "WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                        "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                    RETURN .F.
                ENDIF

                =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")
                =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")
                =SEEK(cursor_4c_PdMvf.GrupoDs, "cursor_4c_CdGcr", "Codigos")

                IF NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR NVL(cursor_4c_CdOpe.Servicos, 0) = 1
                    loc_cGrupo = cursor_4c_OpPic.GrupoOs
                    loc_cConta = cursor_4c_OpPic.ContaOs
                ELSE
                    loc_cGrupo = cursor_4c_OpPic.GrupoDs
                    loc_cConta = cursor_4c_OpPic.ContaDs
                ENDIF

                *-- Tiago - 23/05/2012 - codigo e nome do cliente no layout por produto
                THIS.FecharCursor("cursor_4c_Cliente")
                IF THIS.ExecutarSQL("SELECT IClis, RClis FROM SigCdCli WHERE IClis = " + ;
                        EscaparSQL(loc_cConta), "cursor_4c_Cliente", "cursor_4c_Cliente") < 0
                    RETURN .F.
                ENDIF

                SELECT TmpRelat
                SET ORDER TO Pedido
                IF !SEEK(cursor_4c_OpPic.Dopes + STR(cursor_4c_OpPic.Numes, 6) + ;
                         loc_cOp + loc_cSeq + cursor_4c_PdMvf.CodPds)
                    INSERT INTO TmpRelat (Tipo, Op, Sequencia, CPros, Envelope, Fase, Data, ;
                            IClis, RClis, Abrevs, Dopes, Numes, Prevs, Grupos, Contas, Unids, ;
                            DtEncerra, Notas, PrazoEnts, dFase, cProeqs, codCors, Dfuncs) ;
                        VALUES (loc_nTipo, loc_cOp, loc_cSeq, cursor_4c_PdMvf.CodPds, loc_nEnv, ;
                            cursor_4c_PdMvf.GrupoDs, NVL(cursor_4c_PdMvf.Datas, {}), ;
                            cursor_4c_PdMvf.ContaDs, cursor_4c_CdCli.RClis, ;
                            cursor_4c_CdOpe.Abrevs, ;
                            IIF(loc_nTipo = 3, cursor_4c_CdOpe.Abrevs, cursor_4c_OpPic.Dopes), ;
                            cursor_4c_OpPic.Numes, ;
                            ConverterParaData(NVL(cursor_4c_OpPic.DataEs, {})), ;
                            loc_cGrupo, loc_cConta, cursor_4c_CdPro.Cunis, par_dEncerra, ;
                            NVL(cursor_4c_OpPic.Notas, ""), ;
                            ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {})), ;
                            cursor_4c_CdGcr.Descrs, NVL(cursor_4c_CdPro.Cproeqs, ""), ;
                            NVL(cursor_4c_OpPic.CodCors, ""), NVL(cursor_4c_Cliente.Rclis, ""))

                    loc_nDia = IIF(!EMPTY(TmpRelat.PrazoEnts), TmpRelat.PrazoEnts - DATE(), 0)
                    REPLACE nDias WITH loc_nDia IN TmpRelat

                    IF INLIST(loc_nTipo, 2, 3) AND loc_nFoto = 1
                        THIS.FecharCursor("cursor_4c_Foto")
                        IF THIS.ExecutarSQL("SELECT CONVERT(varchar(max), FigJpgs) AS FigJpgs " + ;
                                "FROM SigCdPro WHERE Cpros = " + ;
                                EscaparSQL(cursor_4c_PdMvf.codPds), ;
                                "cursor_4c_Foto", "cursor_4c_Foto") < 0
                            RETURN .F.
                        ENDIF
                        THIS.GravarImagemProduto(cursor_4c_PdMvf.CodPds, ;
                            NVL(cursor_4c_Foto.FigJpgs, ""))
                    ENDIF
                ENDIF

                REPLACE Peso WITH Peso + (cursor_4c_CdPro.PesoMs * loc_nQtde), ;
                        Qtde WITH Qtde + loc_nQtde IN TmpRelat
            ENDIF

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarOutros - PROCEDURE trataoutros do legado.
    * Atende os Tipos 4 (Previsao), 5 (Funcionario), 7 (OP), 12 (Resumo de
    * Produtos) e - no legado - tambem 9 e 10 (ramos que o Do Case do
    * processamento nunca alcanca, mas mantidos por fidelidade).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarOutros(par_dEncerra)
        LOCAL loc_nTipo, loc_nTipo2, loc_nCodObs, loc_lPReal, loc_nFoto
        LOCAL loc_cClass, loc_nNumOp, loc_cJob, loc_nPeso, loc_cTpGOps
        LOCAL loc_cSQL, loc_cChave, loc_lUsaChave, loc_cCli, loc_cDsc
        LOCAL loc_nQtde, loc_cOp, loc_cSeq, loc_cFase, loc_cCliente
        LOCAL loc_cNomeCliente, loc_nEnv, loc_nOpR, loc_nDia, loc_cEdp

        loc_nTipo   = THIS.this_nTipo
        loc_nTipo2  = THIS.this_nTipoOpEnvelope
        loc_nCodObs = THIS.this_nCodObs
        loc_lPReal  = THIS.this_lPesoRealConta
        loc_nFoto   = THIS.this_nFotoConta
        loc_cClass  = ALLTRIM(THIS.this_cClasseEnvelope)
        loc_nNumOp  = THIS.this_nEnvelopeConta
        loc_cJob    = ALLTRIM(THIS.this_cCodJob)
        loc_nPeso   = 0
        loc_cTpGOps = ""

        DO CASE
            CASE INLIST(loc_nTipo, 4, 12)
                loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsSelTpGOp)
            CASE loc_nTipo = 5
                loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsConta)
            CASE loc_nTipo = 7
                loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsEnvelope)
        ENDCASE

        *-- Ordem de TmpRelat por Tipo (e por Tipo2 dentro do Tipo 7), igual ao
        *   Do Case do legado. A chave de deduplicacao (lcChave, que o legado
        *   monta como macro) eh calculada dentro do SCAN, depois de lcOp/lcSeq.
        loc_lUsaChave = .T.
        SELECT TmpRelat
        DO CASE
            CASE loc_nTipo = 4
                SET ORDER TO PrevOp
            CASE loc_nTipo = 5
                SET ORDER TO OpCPro
            CASE loc_nTipo = 7
                DO CASE
                    CASE loc_nTipo2 = 1
                        SET ORDER TO Op
                    CASE loc_nTipo2 = 2
                        SET ORDER TO OpFase
                    CASE INLIST(loc_nTipo2, 3, 4)
                        SET ORDER TO NOpSeq
                    CASE loc_nTipo2 = 5
                        *-- O legado faz "Set Order To Envelope" e depois
                        *   Seek(lcOp + lcSeq): a tag Envelope eh NUMERICA e a
                        *   chave eh CARACTERE. Em VFP9 esse SEEK nao casa nada
                        *   (quando nao estoura por tipo), ou seja: nao ha
                        *   deduplicacao nesta opcao. Reproduzimos o efeito
                        *   pulando o SEEK, sem arriscar o erro de tipo.
                        SET ORDER TO Envelope
                        loc_lUsaChave = .F.
                ENDCASE
            CASE loc_nTipo = 9
                SET ORDER TO Fase
            CASE loc_nTipo = 10
                SET ORDER TO NopSeq
            CASE loc_nTipo = 12
                SET ORDER TO Cpros
        ENDCASE

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.DtGeras, " + ;
            "a.cIdChaves, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, " + ;
            "b.PrazoEnts, b.CodObs " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            IIF(EMPTY(loc_cJob), "", "  AND b.Jobs = " + EscaparSQL(loc_cJob) + " ") + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, " + ;
            "b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts, b.codObs"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            loc_cCli = PADR(IIF(NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR ;
                                NVL(cursor_4c_CdOpe.Servicos, 0) = 1, ;
                                cursor_4c_OpPic.ContaOs, cursor_4c_OpPic.ContaDs), 10)
            loc_cDsc = ""
            IF !EMPTY(loc_cCli) AND THIS.this_nCompoConta = 1
                THIS.FecharCursor("cursor_4c_Cliente")
                IF THIS.ExecutarSQL("SELECT IClis, RClis FROM SigCdCli WHERE IClis = " + ;
                        EscaparSQL(loc_cCli), "cursor_4c_Cliente", "cursor_4c_Cliente") < 0
                    RETURN .F.
                ENDIF
                loc_cDsc = NVL(cursor_4c_Cliente.RClis, "")
            ENDIF

            loc_nQtde = cursor_4c_OpPic.Qtds

            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cOp         = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq        = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
            loc_cFase       = cursor_4c_PdMvf.GrupoDs
            loc_cCliente    = SPACE(10)
            loc_cNomeCliente = SPACE(40)

            =SEEK(loc_cFase, "cursor_4c_CdGcr", "Codigos")

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, " + ;
                    "Cgrus, CravCers, cproeqs, Sgrus, CuniPs, Cclass FROM SigCdPro " + ;
                    "WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            IF !EMPTY(loc_cClass) AND loc_cClass != ALLTRIM(NVL(cursor_4c_CdPro.cclass, ""))
                LOOP
            ENDIF

            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")

            IF loc_nTipo = 10
                loc_cCliente = IIF(NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR ;
                                   NVL(cursor_4c_CdOpe.Servicos, 0) = 1, ;
                                   cursor_4c_OpPic.ContaOs, cursor_4c_OpPic.ContaDs)
                THIS.FecharCursor("cursor_4c_Cliente")
                IF THIS.ExecutarSQL("SELECT IClis, RClis, GruProds FROM SigCdCli " + ;
                        "WHERE IClis = " + EscaparSQL(loc_cCliente), ;
                        "cursor_4c_Cliente", "cursor_4c_Cliente") < 0
                    RETURN .F.
                ENDIF
                loc_cNomeCliente = NVL(cursor_4c_Cliente.Rclis, "")
                IF !EMPTY(NVL(cursor_4c_Cliente.GruProds, ""))
                    LOOP
                ENDIF
            ENDIF

            IF loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs
                LOOP
            ENDIF

            *-- Tipo 7 / Tipo2 4: "Sem Cravacao na Cera" - so produto com
            *   CravCers = 1 e que NAO tenha necessidade de operacao de cravacao
            IF loc_nTipo = 7 AND loc_nTipo2 = 4
                IF NVL(cursor_4c_CdPro.CravCers, 0) != 1
                    RETURN .T.
                ENDIF

                THIS.FecharCursor("cursor_4c_NeiCrav")
                IF THIS.ExecutarSQL("SELECT a.Nops FROM SigCdNei a, SigCdOpd b " + ;
                        "WHERE a.NOps = " + FormatarNumeroSQL(cursor_4c_PdMvf.NOps, 0) + ;
                        "  AND a.Dopps = b.Dopps AND b.CravCers = 1", ;
                        "cursor_4c_NeiCrav", "cursor_4c_NeiCrav") < 0
                    RETURN .F.
                ENDIF
                IF RECCOUNT("cursor_4c_NeiCrav") > 0
                    RETURN .T.
                ENDIF
            ENDIF

            loc_nPeso = (cursor_4c_CdPro.PesoMs * loc_nQtde)
            IF INLIST(loc_nTipo, 5, 7) AND loc_lPReal
                SELECT cursor_4c_OpPic
                SUM Qtds TO loc_nQtde
                loc_nPeso = 0
                =SEEK(cursor_4c_PdMvf.Dopps, "cursor_4c_CdOpd", "Dopps")
                IF (NVL(cursor_4c_CdOpd.Origems, 0) = 1 AND ;
                    INLIST(NVL(cursor_4c_CdOpd.EstOrigs, 0), 1, 2)) OR ;
                   (NVL(cursor_4c_CdOpd.Destinos, 0) = 1 AND ;
                    INLIST(NVL(cursor_4c_CdOpd.EstDests, 0), 1, 2)) OR ;
                   (ALLTRIM(cursor_4c_PdMvf.Dopps) == ALLTRIM(NVL(cursor_4c_CdPam.DivOps, "")))
                    loc_nPeso = cursor_4c_PdMvf.Pesos
                ENDIF
            ENDIF

            loc_nEnv = cursor_4c_PdMvf.Nenvs
            IF cursor_4c_PdMvf.Nenvs = cursor_4c_PdMvf.Nops
                loc_nEnv = cursor_4c_PdMvf.Numps
            ENDIF

            IF !EMPTY(THIS.this_cIClisConta) AND ;
               PADR(ALLTRIM(THIS.this_cIClisConta), 10) != loc_cCli
                LOOP
            ENDIF

            IF loc_nNumOp > 0
                loc_nOpR = INT(cursor_4c_PdMvf.Nops / 10000)
                IF loc_nNumOp != loc_nOpR
                    LOOP
                ENDIF
            ENDIF

            *-- Chave de deduplicacao: mesma expressao do macro lcChave legado
            loc_cChave = ""
            DO CASE
                CASE loc_nTipo = 4
                    loc_cChave = DTOS(ConverterParaData(NVL(cursor_4c_OpPic.Dataes, {}))) + loc_cOp
                CASE loc_nTipo = 5
                    loc_cChave = loc_cOp + loc_cSeq + cursor_4c_PdMvf.CodPds
                CASE loc_nTipo = 7
                    DO CASE
                        CASE loc_nTipo2 = 1
                            loc_cChave = loc_cOp
                        CASE loc_nTipo2 = 2
                            loc_cChave = loc_cOp + loc_cFase + loc_cSeq
                        OTHERWISE
                            loc_cChave = loc_cOp + loc_cSeq
                    ENDCASE
                CASE loc_nTipo = 9
                    loc_cChave = loc_cFase
                CASE loc_nTipo = 10
                    loc_cChave = loc_cOp + loc_cSeq
                CASE loc_nTipo = 12
                    loc_cChave = cursor_4c_PdMvf.CodPds
            ENDCASE

            SELECT TmpRelat
            IF !(loc_lUsaChave AND !EMPTY(loc_cChave) AND SEEK(loc_cChave))
                =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")

                INSERT INTO TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, ;
                        Fase, Iclis, RClis, Envelope, Dopes, Contas, cfuncs, dfuncs, Linhas, ;
                        DtEncerra, Dpros, cProEqs, dfase, Abrevs, PrazoEnts, Numes) ;
                    VALUES (loc_nTipo, loc_nTipo2, loc_cOp, loc_cSeq, ;
                        ConverterParaData(NVL(cursor_4c_OpPic.Dataes, {})), ;
                        cursor_4c_PdMvf.CodPds, NVL(cursor_4c_PdMvf.Datas, {}), ;
                        cursor_4c_CdPro.Cunis, cursor_4c_PdMvf.Grupods, loc_cCliente, ;
                        loc_cNomeCliente, loc_nEnv, cursor_4c_CdGcr.Descrs, loc_cCliente, ;
                        cursor_4c_PdMvf.Contads, cursor_4c_CdCli.RClis, ;
                        NVL(cursor_4c_CdPro.Linhas, ""), par_dEncerra, ;
                        NVL(cursor_4c_CdPro.Dpros, ""), NVL(cursor_4c_CdPro.cproeqs, ""), ;
                        cursor_4c_CdGcr.Descrs, cursor_4c_CdOpe.Abrevs, ;
                        ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {})), ;
                        cursor_4c_OpPic.Numes)

                IF loc_nTipo = 4 OR loc_nTipo = 7
                    REPLACE Data WITH NVL(cursor_4c_OpPic.Dtgeras, {}) IN TmpRelat
                ENDIF
                IF loc_nTipo = 4
                    REPLACE Fase WITH "" IN TmpRelat
                ENDIF
                IF loc_nTipo = 10
                    REPLACE Prevs WITH ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {})), ;
                            Dopes WITH cursor_4c_CdOpe.Abrevs + " " + ;
                                       STR(cursor_4c_OpPic.Numes, 6) IN TmpRelat
                ENDIF
                IF loc_nTipo = 12
                    REPLACE RClis WITH NVL(cursor_4c_CdPro.Dpros, ""), ;
                            Fase  WITH "  " IN TmpRelat
                ENDIF

                IF loc_nTipo = 5 AND loc_nFoto = 1
                    THIS.FecharCursor("cursor_4c_Foto")
                    IF THIS.ExecutarSQL("SELECT CONVERT(varchar(max), FigJpgs) AS FigJpgs " + ;
                            "FROM SigCdPro WHERE Cpros = " + ;
                            EscaparSQL(cursor_4c_PdMvf.codPds), ;
                            "cursor_4c_Foto", "cursor_4c_Foto") < 0
                        RETURN .F.
                    ENDIF
                    THIS.GravarImagemProduto(cursor_4c_PdMvf.CodPds, ;
                        NVL(cursor_4c_Foto.FigJpgs, ""))
                ENDIF

                IF THIS.this_nCompoConta = 1
                    loc_cEdp = cursor_4c_PdMvf.Emps + cursor_4c_PdMvf.Dopps + ;
                               STR(cursor_4c_PdMvf.Numps, 10)

                    loc_cSQL = "SELECT b.CMats, b.Pesos, b.Peso2s, b.Qtds, b.CUnis " + ;
                        "FROM SigPdMvf a, SigCdNei b, SigCdPro c " + ;
                        "WHERE a.EmpDnPs = " + EscaparSQL(loc_cEdp + " ") + ;
                        "  AND a.EmpDnPs = b.EmpdnPs " + ;
                        "  AND a.Nops = b.Nops " + ;
                        "  AND b.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
                        "  AND b.CMats = c.CPros" + ;
                        IIF(THIS.this_lPesoVarsConta, " AND c.Varias = 1", "") + ;
                        IIF(EMPTY(THIS.this_cCuniConta), "", ;
                            " AND b.CUnis = " + EscaparSQL(ALLTRIM(THIS.this_cCuniConta)))

                    THIS.FecharCursor("cursor_4c_Agregados")
                    IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_Agregados", "cursor_4c_Agregados") < 0
                        RETURN .F.
                    ENDIF

                    REPLACE IClis WITH loc_cCli, ;
                            RClis WITH loc_cDsc IN TmpRelat

                    SELECT TmpRelat
                    SCATTER MEMVAR MEMO
                    m.Tipo2 = 2

                    SELECT cursor_4c_Agregados
                    SCAN
                        SELECT TmpRelat
                        APPEND BLANK IN TmpRelat
                        GATHER MEMVAR MEMO
                        REPLACE Mats  WITH cursor_4c_Agregados.CMats, ;
                                Qtd1s WITH cursor_4c_Agregados.Qtds, ;
                                CUnis WITH cursor_4c_Agregados.CUnis, ;
                                Qtd2s WITH cursor_4c_Agregados.Pesos IN TmpRelat
                    ENDSCAN
                ENDIF
            ENDIF

            *-- Tiago - 08/05/2013 - fora do IF acima, senao nao soma a
            *   quantidade de todas as OPs iguais
            loc_nDia = IIF(!EMPTY(TmpRelat.Prevs), TmpRelat.Prevs - DATE(), 0)

            REPLACE Ndias WITH loc_nDia, ;
                    Peso  WITH Peso + loc_nPeso, ;
                    Qtde  WITH Qtde + loc_nQtde IN TmpRelat

            *-- Mena - 11/2012 - ajusta quantidade quando sintetico
            IF loc_nTipo = 7 AND loc_nTipo2 = 1
                REPLACE Qtde WITH 0 IN TmpRelat
                REPLACE Peso WITH 0 IN TmpRelat
            ENDIF

            SELECT cursor_4c_OpPic
        ENDSCAN

        *-- Mena - 11/2012 - ajusta quantidade quando sintetico
        IF loc_nTipo = 7 AND loc_nTipo2 = 1
            REPLACE Qtde WITH Qtde + loc_nQtde IN TmpRelat
            REPLACE Peso WITH Peso + loc_nPeso IN TmpRelat
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarFaseAnalitico - PROCEDURE tratafasan do legado (Tipo 10).
    * Tem dois ramos: Resumo de Composicao (explode SigPrCpo por fase) e o
    * analitico normal (uma linha por OP/sequencia/cliente/produto/tamanho).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarFaseAnalitico(par_dEncerra)
        LOCAL loc_nTipo, loc_nTipo2, loc_nOpSA, loc_lTipMat, loc_lDesc
        LOCAL loc_nCodObs, loc_lResumo, loc_cFaseSA, loc_nFoto, loc_lChkSeq
        LOCAL loc_cPFase, loc_cTpGOps, loc_lImpVcO, loc_cGrpPro, loc_cSgru
        LOCAL loc_cClass, loc_dDtI, loc_dDtF, loc_dDtIO, loc_dDtFO, loc_cSQL
        LOCAL loc_nQtde, loc_cOp, loc_cSeq, loc_cFase, loc_cPro, loc_cCodTams
        LOCAL loc_cCliente, loc_cNomeCliente, loc_cClassis, loc_cClassi2
        LOCAL loc_cNewFas, loc_nQtd, loc_nPeso, loc_nQtdePed

        loc_nTipo    = THIS.this_nTipo
        loc_nTipo2   = THIS.this_nOrdemFaseSA
        loc_nOpSA    = THIS.this_nNopFaseSA
        loc_lTipMat  = THIS.this_lTipoMaterialFaseSA
        loc_lDesc    = THIS.this_lDescricaoFaseSA
        loc_nCodObs  = THIS.this_nCodObs
        loc_lResumo  = THIS.this_lResumoComposicaoFaseSA
        loc_cFaseSA  = ALLTRIM(THIS.this_cFaseAtualFaseSA)
        loc_nFoto    = THIS.this_nFotoFaseSA
        loc_lChkSeq  = THIS.this_lAnalisarSequenciaFaseSA
        loc_cPFase   = ALLTRIM(THIS.this_cFaseSeguinteFaseSA)
        loc_cTpGOps  = ALLTRIM(THIS.this_cTgOpsFaseSA)
        loc_lImpVcO  = THIS.this_lVencOpFaseSA
        loc_cGrpPro  = ALLTRIM(THIS.this_cGrupoProdutoFaseSA)
        loc_cSgru    = ALLTRIM(THIS.this_cSubgrupoFaseSA)
        loc_cClass   = ALLTRIM(THIS.this_cClasseEnvelope)

        loc_dDtI  = fDtoSQL(THIS.this_dDataiFaseSA)
        loc_dDtF  = fDtoSQL(THIS.this_dDatafFaseSA, "23:59:59")
        loc_dDtIO = fDtoSQL(THIS.this_dVOpIFaseSA)
        loc_dDtFO = fDtoSQL(THIS.this_dVOpfFaseSA, "23:59:59")

        SELECT TmpRelat
        *-- Tiago - 25/06/2014 - o cliente entra na chave porque uma OP pode
        *   ter mais de um cliente
        SET ORDER TO NopPrTm

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.Notas, " + ;
            "a.cIdChaves, a.CodCors, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, " + ;
            "b.ContaDs, b.PrazoEnts, b.codObs, b.Datas, a.CodTams " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.Notas, " + ;
            "a.cIdChaves, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts, b.CodObs"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            IF cursor_4c_OpPic.Qtds <= 0
                LOOP
            ENDIF

            IF !EMPTY(loc_nOpSA)
                IF cursor_4c_OpPic.Numps != loc_nOpSA
                    LOOP
                ENDIF
            ENDIF

            IF !(EMPTY(THIS.this_dDatafFaseSA) OR ;
                 BETWEEN(NVL(cursor_4c_OpPic.PrazoEnts, {}), loc_dDtI, loc_dDtF))
                LOOP
            ENDIF
            IF !(EMPTY(THIS.this_dVOpfFaseSA) OR ;
                 BETWEEN(NVL(cursor_4c_OpPic.DataEs, {}), loc_dDtIO, loc_dDtFO))
                LOOP
            ENDIF
            IF loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF
            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF

            loc_nQtde = cursor_4c_OpPic.Qtds

            SELECT cursor_4c_PdMvf
            loc_cOp       = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq      = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
            loc_cFase     = cursor_4c_PdMvf.GrupoDs
            loc_cPro      = cursor_4c_PdMvf.CodPds
            loc_cCodTams  = NVL(cursor_4c_OpPic.CodTams, "")

            *-- O legado usa EXIT aqui (abandona a OP inteira, nao so a linha)
            IF !EMPTY(loc_cFaseSa) AND loc_cFaseSA != ALLTRIM(loc_cFase)
                EXIT
            ENDIF

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, " + ;
                    "Cgrus, CravCers, cproeqs, Sgrus, CuniPs, Cclass" + ;
                    IIF(loc_nFoto = 1, ", CONVERT(varchar(max), Figjpgs) AS Figjpgs", "") + ;
                    " FROM SigCdPro WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            IF (!EMPTY(loc_cGrpPro) AND ALLTRIM(NVL(cursor_4c_CdPro.Cgrus, "")) != loc_cGrpPro) OR ;
               (!EMPTY(loc_cSgru) AND ALLTRIM(NVL(cursor_4c_CdPro.sGrus, "")) != loc_cSgru)
                LOOP
            ENDIF

            IF !EMPTY(loc_cClass) AND loc_cClass != ALLTRIM(NVL(cursor_4c_CdPro.cclass, ""))
                LOOP
            ENDIF

            =SEEK(loc_cFase, "cursor_4c_CdGcr", "Codigos")
            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")

            loc_cCliente = IIF(NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR ;
                               NVL(cursor_4c_CdOpe.Servicos, 0) = 1, ;
                               cursor_4c_OpPic.ContaOs, cursor_4c_OpPic.ContaDs)

            THIS.FecharCursor("cursor_4c_Cliente")
            IF THIS.ExecutarSQL("SELECT IClis, RClis, GruProds FROM SigCdCli WHERE IClis = " + ;
                    EscaparSQL(loc_cCliente), "cursor_4c_Cliente", "cursor_4c_Cliente") < 0
                RETURN .F.
            ENDIF
            loc_cNomeCliente = NVL(cursor_4c_Cliente.Rclis, "")

            loc_cClassis = PADC(IIF(!EMPTY(NVL(cursor_4c_CdPro.Colecoes, "")) AND ;
                                    NVL(cursor_4c_CdPro.Sgrus, "") != PADR("N", 6), ;
                                    "Fundi" + CHR(231) + CHR(227) + "o", ;
                                    IIF(!EMPTY(NVL(cursor_4c_OpPic.notas, "")), "Os", ;
                                        "Alian" + CHR(231) + "a")), 10)
            loc_cClassi2 = "[" + loc_cClassis + "]"

            IF loc_lResumo
                IF (SUBSTR(NVL(cursor_4c_CdGcr.OsAlFuns, ""), 1, 1) == "1" AND ;
                    loc_cClassis == PADC("Os", 10)) OR ;
                   (SUBSTR(NVL(cursor_4c_CdGcr.OsAlFuns, ""), 2, 1) == "1" AND ;
                    loc_cClassis == PADC("Alian" + CHR(231) + "a", 10)) OR ;
                   (SUBSTR(NVL(cursor_4c_CdGcr.OsAlFuns, ""), 3, 1) == "1" AND ;
                    loc_cClassis == PADC("Fundi" + CHR(231) + CHR(227) + "o", 10))

                    IF !THIS.CarregarComposicao(loc_cPro)
                        RETURN .F.
                    ENDIF

                    SELECT cursor_4c_PrCpo
                    SCAN
                        THIS.FecharCursor("cursor_4c_CdProC")
                        IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Cgrus " + ;
                                "FROM SigCdPro WHERE Cpros = " + ;
                                EscaparSQL(cursor_4c_PrCpo.Mats), ;
                                "cursor_4c_CdProC", "cursor_4c_CdProC") < 0
                            RETURN .F.
                        ENDIF
                        =SEEK(NVL(cursor_4c_CdProC.Cgrus, ""), "cursor_4c_CdGrp", "Cgrus")

                        IF !EMPTY(NVL(cursor_4c_CdPam.cGruEstPs, ""))
                            IF ALLTRIM(NVL(cursor_4c_CdProC.Cgrus, "")) != ;
                               ALLTRIM(NVL(cursor_4c_CdPam.cGruEstps, ""))
                                LOOP
                            ENDIF
                        ELSE
                            IF NVL(cursor_4c_CdGrp.SemiAcabs, 0) != 1
                                LOOP
                            ENDIF
                        ENDIF

                        loc_nQtd = loc_nQtde * cursor_4c_PrCpo.Qtds
                        IF cursor_4c_PrCpo.Fators = 0
                            loc_nPeso = loc_nQtde * cursor_4c_PrCpo.Qtds * cursor_4c_PrCpo.PesoMs
                        ELSE
                            loc_nPeso = loc_nQtde * cursor_4c_PrCpo.Qtds * cursor_4c_PrCpo.Fators
                        ENDIF
                        loc_nQtdePed = loc_nQtde * cursor_4c_PrCpo.QtsCons

                        SELECT TmpRelat
                        SET ORDER TO Pedra
                        IF !SEEK(loc_cFase + "1" + loc_cClassis + cursor_4c_PrCpo.Mats)
                            INSERT INTO TmpRelat (Fase, cFuncs, dFuncs, Cpros, Dpros, Unids, ;
                                    dFase, Nivel, Classis, CodCors, CodTams) ;
                                VALUES (loc_cFase, loc_cClassis, SPACE(40), ;
                                    cursor_4c_PrCpo.Mats, NVL(cursor_4c_CdProC.dpros, ""), ;
                                    NVL(cursor_4c_CdProC.Cunis, ""), cursor_4c_CdGcr.Descrs, ;
                                    1, loc_cClassi2, NVL(cursor_4c_OpPic.CodCors, ""), ;
                                    NVL(cursor_4c_OpPic.CodTams, ""))
                        ENDIF
                        REPLACE Qtde      WITH Qtde + loc_nQtd, ;
                                Peso      WITH Peso + loc_nPeso, ;
                                QtConsumo WITH QtConsumo + loc_nQtdePed IN TmpRelat

                        SELECT cursor_4c_PrCpo
                    ENDSCAN
                ENDIF
            ELSE
                loc_cNewFas = SPACE(10)
                IF loc_lChkSeq
                    THIS.FecharCursor("cursor_4c_ProFase")
                    IF THIS.ExecutarSQL("SELECT Produtos, Ordems, Grupos, Ordem2 " + ;
                            "FROM SigCdPrf WHERE Produtos = " + ;
                            EscaparSQL(cursor_4c_PdMvf.CodPds) + ;
                            "  AND Ordems >= " + FormatarNumeroSQL(cursor_4c_PdMvf.Ordems, 0) + ;
                            " ORDER BY Produtos, Ordems, ordem2, Grupos", ;
                            "cursor_4c_ProFase", "cursor_4c_ProFase") < 0
                        RETURN .F.
                    ENDIF
                    SELECT cursor_4c_ProFase
                    GO TOP
                    loc_cNewFas = SPACE(10)
                    IF !EOF()
                        DO WHILE !EOF() AND Ordems = cursor_4c_PdMvf.Ordems
                            SKIP
                        ENDDO
                        IF !EOF() AND cursor_4c_ProFase.Ordems = cursor_4c_PdMvf.Ordems + 1
                            loc_cNewFas = cursor_4c_ProFase.Grupos
                        ENDIF
                    ENDIF

                    IF !EMPTY(loc_cPFase) AND ALLTRIM(loc_cNewFas) != loc_cPFase
                        SELECT cursor_4c_OpPic
                        LOOP
                    ENDIF
                ENDIF

                SELECT TmpRelat
                SET ORDER TO NopPrTm
                IF !SEEK(loc_cOp + loc_cSeq + PADR(loc_cCliente, 10) + ;
                         PADR(loc_cPro, 14) + PADR(loc_cCodTams, 4))
                    =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")

                    INSERT INTO TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, ;
                            Unids, Fase, Iclis, RClis, Envelope, Dopes, Contas, cfuncs, ;
                            dfuncs, Colecoes, Reffs, Notas, DtEncerra, Dpros, DtEmis, ;
                            PrazoEnts, CproEqs, Abrevs, Numes, dFase, codCors, codTams) ;
                        VALUES (loc_nTipo, loc_nTipo2, loc_cOp, loc_cSeq, ;
                            ConverterParaData(NVL(cursor_4c_OpPic.DataEs, {})), ;
                            cursor_4c_PdMvf.CodPds, NVL(cursor_4c_PdMvf.Datas, {}), ;
                            cursor_4c_CdPro.Cunis, cursor_4c_PdMvf.Grupods, loc_cCliente, ;
                            loc_cNomeCliente, cursor_4c_PdMvf.Nenvs, cursor_4c_CdGcr.Descrs, ;
                            loc_cCliente, cursor_4c_PdMvf.Contads, cursor_4c_CdCli.Rclis, ;
                            NVL(cursor_4c_CdPro.Colecoes, ""), NVL(cursor_4c_CdPro.Reffs, ""), ;
                            NVL(cursor_4c_OpPic.Notas, ""), par_dEncerra, ;
                            IIF(loc_lDesc, NVL(cursor_4c_CdPro.Dpros, ""), ""), ;
                            ConverterParaData(NVL(cursor_4c_OpPic.Datas, {})), ;
                            ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {})), ;
                            NVL(cursor_4c_CdPro.Cproeqs, ""), cursor_4c_CdOpe.Abrevs, ;
                            cursor_4c_OpPic.Numes, cursor_4c_CdGcr.Descrs, ;
                            NVL(cursor_4c_OpPic.CodCors, ""), NVL(cursor_4c_OpPic.codTams, ""))

                    REPLACE Prevs WITH ConverterParaData(NVL(IIF(loc_lImpVcO, ;
                                            cursor_4c_OpPic.DataEs, ;
                                            cursor_4c_OpPic.PrazoEnts), {})), ;
                            Dopes WITH cursor_4c_CdOpe.Abrevs + " " + ;
                                       STR(cursor_4c_OpPic.Numes, 6) IN TmpRelat

                    IF loc_lTipMat
                        REPLACE Classis WITH loc_cClassi2 IN TmpRelat
                    ENDIF

                    IF loc_nFoto = 1
                        REPLACE Rclis WITH cursor_4c_CdCli.Rclis, ;
                                nDias WITH 0 IN TmpRelat
                        THIS.GravarImagemProduto(cursor_4c_PdMvf.CodPds, ;
                            NVL(cursor_4c_CdPro.FigJpgs, ""))
                    ENDIF

                    IF loc_lChkSeq
                        =SEEK(loc_cNewFas, "cursor_4c_CdGcr", "Codigos")
                        REPLACE pFase  WITH loc_cNewFas, ;
                                pDfase WITH cursor_4c_CdGcr.Descrs IN TmpRelat
                    ENDIF
                ENDIF

                REPLACE Peso WITH Peso + (cursor_4c_CdPro.PesoMs * loc_nQtde), ;
                        Qtde WITH Qtde + loc_nQtde IN TmpRelat
            ENDIF

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarFaseSintetico - PROCEDURE tratafasst do legado (Tipo 9).
    * Agrupa por material principal + fase e acumula a quantidade de consumo
    * dos componentes semiacabados.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarFaseSintetico(par_dEncerra)
        LOCAL loc_nTipo, loc_nTipo2, loc_cGru, loc_cCta, loc_cPedido
        LOCAL loc_nNPedido, loc_nCodObs, loc_cClas, loc_cTpGOps, loc_nTpp
        LOCAL loc_dDtIvp, loc_dDtFvp, loc_cSQL, loc_cOp, loc_cSeq, loc_cFase
        LOCAL loc_cMatP, loc_nQtde, loc_nQtC

        loc_nTipo    = THIS.this_nTipo
        loc_nTipo2   = 0
        loc_cGru     = ALLTRIM(THIS.this_cGrupoClienteFSintetico)
        loc_cCta     = ALLTRIM(THIS.this_cContaClienteFSintetico)
        loc_cPedido  = ALLTRIM(THIS.this_cPedidoFSintetico)
        loc_nNPedido = THIS.this_nNumeroFSintetico
        loc_nCodObs  = THIS.this_nCodObs
        loc_cClas    = ALLTRIM(THIS.this_cClasseFSintetico)
        loc_cTpGOps  = ALLTRIM(THIS.this_cTgOpsFSintetico)
        loc_nTpp     = THIS.this_nTpProFSintetico

        loc_dDtIvp = fDtoSQL(THIS.this_dDtInicialFSintetico)
        loc_dDtFvp = fDtoSQL(THIS.this_dDtFinalFSintetico, "23:59:59")

        SELECT TmpRelat
        SET ORDER TO Fase

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, " + ;
            "a.cIdChaves, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, " + ;
            "b.PrazoEnts, b.CodObs " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            IIF(EMPTY(loc_cPedido), "", "  AND a.Dopes = " + EscaparSQL(loc_cPedido) + " ") + ;
            IIF(EMPTY(loc_nNPedido), "", ;
                "  AND a.Numes = " + FormatarNumeroSQL(loc_nNPedido, 0) + " ") + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, " + ;
            "b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts, b.CodObs"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")
            IF !INLIST(NVL(cursor_4c_CdOpe.Globalizas, 0), 1, 2) AND ;
               !INLIST(NVL(cursor_4c_CdOpe.Servicos, 0), 1, 2)
                LOOP
            ENDIF

            *-- Richard 03/02/2011 - grupo e conta tratados separadamente
            IF !EMPTY(loc_cGru) AND ;
               ALLTRIM(IIF(NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR ;
                           NVL(cursor_4c_CdOpe.Servicos, 0) = 1, ;
                           cursor_4c_OpPic.GrupoOs, cursor_4c_OpPic.GrupoDs)) != loc_cGru
                LOOP
            ENDIF
            IF !EMPTY(loc_cCta) AND ;
               ALLTRIM(IIF(NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR ;
                           NVL(cursor_4c_CdOpe.Servicos, 0) = 1, ;
                           cursor_4c_OpPic.ContaOs, cursor_4c_OpPic.ContaDs)) != loc_cCta
                LOOP
            ENDIF
            IF loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF
            *-- Tiago - 30/01/2012 - filtro de data de entrega dos pedidos
            IF !(EMPTY(THIS.this_dDtFinalFSintetico) OR ;
                 BETWEEN(NVL(cursor_4c_OpPic.PrazoEnts, {}), loc_dDtIvp, loc_dDtFvp))
                LOOP
            ENDIF
            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cOp   = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq  = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
            loc_cFase = cursor_4c_PdMvf.GrupoDs

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, " + ;
                    "Cgrus, CravCers, cproeqs, Sgrus, CuniPs, cClass, MatPrincs " + ;
                    "FROM SigCdPro WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            IF !EMPTY(loc_cClas) AND ALLTRIM(NVL(cursor_4c_CdPro.cClass, "")) != loc_cClas
                LOOP
            ENDIF

            IF (loc_nTpp = 1 AND NVL(cursor_4c_CdPro.CravCers, 0) != 1) OR ;
               (loc_nTpp = 2 AND NVL(cursor_4c_CdPro.CravCers, 0) = 1)
                LOOP
            ENDIF

            =SEEK(NVL(cursor_4c_CdPro.Cgrus, ""), "cursor_4c_CdGrp", "Cgrus")
            =SEEK(NVL(cursor_4c_CdGrp.Mercs, ""), "cursor_4c_CdGpr", "Codigos")

            loc_cMatP = IIF(!EMPTY(NVL(cursor_4c_CdPro.MatPrincs, "")), ;
                            cursor_4c_CdPro.MatPrincs, ;
                            IIF(!EMPTY(NVL(cursor_4c_CdGpr.Matprincs, "")), ;
                                cursor_4c_CdGpr.MatPrincs, ;
                                NVL(cursor_4c_CdPam.Ouros, "")))

            =SEEK(loc_cFase, "cursor_4c_CdGcr", "Codigos")

            loc_nQtde = cursor_4c_OpPic.Qtds

            SELECT TmpRelat
            IF !SEEK(PADR(loc_cMatP, 14) + PADR(loc_cFase, 10), "TmpRelat", "Fase")
                =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")

                INSERT INTO TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, ;
                        Fase, Envelope, Dopes, Contas, cfuncs, dfuncs, Linhas, DtEncerra, ;
                        MatPrincs) ;
                    VALUES (loc_nTipo, loc_nTipo2, loc_cOp, loc_cSeq, ;
                        ConverterParaData(NVL(cursor_4c_OpPic.Dataes, {})), ;
                        cursor_4c_PdMvf.CodPds, NVL(cursor_4c_PdMvf.Datas, {}), ;
                        cursor_4c_CdPro.Cunis, cursor_4c_PdMvf.Grupods, ;
                        cursor_4c_PdMvf.Nenvs, cursor_4c_CdGcr.Descrs, loc_cGru + loc_cCta, ;
                        cursor_4c_PdMvf.Contads, cursor_4c_CdCli.Rclis, ;
                        NVL(cursor_4c_CdPro.Linhas, ""), par_dEncerra, loc_cMatP)
            ENDIF
            REPLACE Peso WITH Peso + (cursor_4c_CdPro.PesoMs * loc_nQtde), ;
                    Qtde WITH Qtde + loc_nQtde IN TmpRelat

            loc_nQtC = 0
            THIS.FecharCursor("cursor_4c_PrCpo")
            IF THIS.ExecutarSQL("SELECT a.mats, a.QtScons, a.cIdChaves, b.Cgrus " + ;
                    "FROM SigPrCpo a, SigCdPro b " + ;
                    "WHERE a.CPros = " + EscaparSQL(cursor_4c_PdMvf.CodPds) + ;
                    "  AND a.Mats = b.Cpros " + ;
                    "ORDER BY a.mats, a.QtScons, a.cIdChaves, b.Cgrus", ;
                    "cursor_4c_PrCpo", "cursor_4c_PrCpo") < 0
                RETURN .F.
            ENDIF

            SELECT cursor_4c_PrCpo
            SCAN
                =SEEK(NVL(cursor_4c_PrCpo.Cgrus, ""), "cursor_4c_CdGrp", "Cgrus")

                IF !EMPTY(NVL(cursor_4c_CdPam.cGruEstPs, ""))
                    IF ALLTRIM(NVL(cursor_4c_PrCpo.Cgrus, "")) != ;
                       ALLTRIM(NVL(cursor_4c_CdPam.cGruEstps, ""))
                        LOOP
                    ENDIF
                ELSE
                    IF NVL(cursor_4c_CdGrp.SemiAcabs, 0) != 1
                        LOOP
                    ENDIF
                ENDIF

                SELECT cursor_4c_PrCpo
                loc_nQtC = loc_nQtC + NVL(cursor_4c_PrCpo.QtScons, 0)
            ENDSCAN

            SELECT TmpRelat
            REPLACE QtConsumo WITH QtConsumo + (loc_nQtC * loc_nQtde) IN TmpRelat

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarComposicao - Bloco de composicao (SigPrCpo + SigCdPro + SigCdUni
    * + SigCdGrp) que o legado repete identico em tratafasan e tratapedra,
    * seguido do SELECT que normaliza os NULLs do LEFT JOIN.
    * Resultado em cursor_4c_PrCpo.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE CarregarComposicao(par_cProduto)
        LOCAL loc_lSucesso

        loc_lSucesso = .F.

        THIS.FecharCursor("cursor_4c_Compo")
        IF THIS.ExecutarSQL("SELECT a.Mats, a.Qtds, a.QtsCons, b.CUnis, b.CGrus, " + ;
                "b.PesoMs, b.DPros, c.Fators, d.DGrus, d.CEstoqs " + ;
                "FROM SigPrCpo a " + ;
                "     LEFT JOIN SigCdPro b ON a.Mats  = b.CPros " + ;
                "     LEFT JOIN SigCdUni c ON b.CUnis = c.CUnis " + ;
                "     LEFT JOIN SigCdGrp d ON b.CGrus = d.CGrus " + ;
                "WHERE a.CPros = " + EscaparSQL(par_cProduto), ;
                "cursor_4c_Compo", "cursor_4c_Compo") >= 0

            THIS.FecharCursor("cursor_4c_PrCpo")
            SELECT Mats, Qtds, QtsCons, NVL(CUnis, "") AS CUnis, NVL(CGrus, "") AS CGrus, ;
                   NVL(PesoMs, 0) AS PesoMs, NVL(DPros, "") AS DPros, ;
                   NVL(Fators, 0) AS Fators, NVL(DGrus, "") AS DGrus, ;
                   NVL(CEstoqs, 0) AS CEstoqs ;
                FROM cursor_4c_Compo ;
                INTO CURSOR cursor_4c_PrCpo READWRITE
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarEntrega - PROCEDURE trataentrega do legado (Tipo 11 - por Data de
    * Entrega do Pedido). O periodo eh o do container Previsao e o filtro eh
    * aplicado no VFP sobre o prazo de entrega de SigMvCab.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarEntrega(par_dEncerra)
        LOCAL loc_nTipo, loc_nTipo2, loc_lDesc, loc_nCodObs, loc_dDatai
        LOCAL loc_dDataf, loc_cTpGOps, loc_cSQL, loc_nQtde, loc_dPrev
        LOCAL loc_cOp, loc_cSeq, loc_cPro, loc_cCodTam, loc_nEnv

        loc_nTipo   = THIS.this_nTipo
        loc_nTipo2  = THIS.this_nOrdemGeral
        loc_lDesc   = THIS.this_lDescricaoPrevisao
        loc_nCodObs = THIS.this_nCodObs
        loc_dDatai  = THIS.this_dDtInicialPrevisao
        loc_dDataf  = THIS.this_dDtFinalPrevisao
        loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsPrevisao)

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, " + ;
            "a.cIdChaves, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, " + ;
            "b.PrazoEnts, b.codObs, a.CodTams " + ;
            "FROM SigOpPic a, SigMvCab b " + ;
            "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            "  AND NOT a.Qtds = 0 " + ;
            "  AND a.EmpDopNums = b.EmpDopNums " + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, " + ;
            "b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            loc_nQtde = cursor_4c_OpPic.Qtds

            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")
            IF !INLIST(NVL(cursor_4c_CdOpe.Globalizas, 0), 1, 2) AND ;
               !INLIST(NVL(cursor_4c_CdOpe.Servicos, 0), 1, 2)
                LOOP
            ENDIF
            IF loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF
            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF

            SELECT cursor_4c_OpPic
            *-- TTOD() aceita so DATETIME (regra #16): PrazoEnts eh datetime no
            *   schema, mas ConverterParaData normaliza qualquer um dos casos
            loc_dPrev = ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {}))

            IF !BETWEEN(loc_dPrev, loc_dDatai, loc_dDataf)
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cOp     = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq    = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
            loc_cPro    = cursor_4c_PdMvf.codPds
            loc_cCodTam = NVL(cursor_4c_OpPic.CodTams, "")
            loc_nEnv    = 0

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, " + ;
                    "Cgrus, CravCers, cproeqs, Sgrus, CuniPs FROM SigCdPro " + ;
                    "WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")

            SELECT TmpRelat
            SET ORDER TO PrevOpPrTm
            IF !SEEK(DTOS(loc_dPrev) + loc_cOp + loc_cSeq + PADR(loc_cPro, 14) + ;
                     PADR(loc_cCodTam, 4))
                INSERT INTO TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, ;
                        Fase, Contas, dfuncs, Linhas, DtEncerra, Dpros, envelope, CodTams) ;
                    VALUES (loc_nTipo, loc_nTipo2, loc_cOp, loc_cSeq, loc_dPrev, ;
                        cursor_4c_PdMvf.CodPds, NVL(cursor_4c_PdMvf.Datas, {}), ;
                        cursor_4c_CdPro.Cunis, cursor_4c_PdMvf.Grupods, ;
                        cursor_4c_PdMvf.Contads, cursor_4c_CdCli.Rclis, ;
                        NVL(cursor_4c_CdPro.Linhas, ""), par_dEncerra, ;
                        IIF(loc_lDesc, NVL(cursor_4c_CdPro.Dpros, ""), ""), ;
                        cursor_4c_PdMvf.Nenvs, NVL(cursor_4c_OpPic.CodTams, ""))
            ENDIF
            REPLACE Peso WITH Peso + (cursor_4c_CdPro.PesoMs * loc_nQtde), ;
                    Qtde WITH Qtde + loc_nQtde IN TmpRelat

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarEntregaConserto - PROCEDURE trataentregaconserto do legado
    * (Tipo 17 - Data de Entrega do Pedido de Conserto).
    * Rafael - 25/09/2017: o periodo entra direto na query (os joins amarram o
    * pedido da loja pela numeracao: empresa = ROUND(Numps/10000000,0) e
    * numero = resto - 2000000) e o filtro VFP por periodo fica comentado no
    * legado - transcrito assim, sem o Between em memoria.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarEntregaConserto(par_dEncerra)
        LOCAL loc_nTipo, loc_nTipo2, loc_lDesc, loc_nCodObs, loc_cTpGOps
        LOCAL loc_cEmps, loc_cUfs, loc_dDtI, loc_dDtF, loc_cSQL, loc_nQtde
        LOCAL loc_dPrev, loc_cOp, loc_cSeq, loc_nEnv

        loc_nTipo   = THIS.this_nTipo
        loc_nTipo2  = THIS.this_nOrdemGeral
        loc_lDesc   = THIS.this_lDescricaoPrevisao
        loc_nCodObs = THIS.this_nCodObs
        loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsPrevisao)
        loc_cEmps   = ALLTRIM(THIS.this_cEmpresaPrevisao)
        loc_cUfs    = ALLTRIM(THIS.this_cEstadoPrevisao)

        loc_dDtI = fDtoSQL(THIS.this_dDtInicialPrevisao)
        loc_dDtF = fDtoSQL(THIS.this_dDtFinalPrevisao, "23:59:59")

        loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, " + ;
            "a.cIdChaves, a.CodTgOps, b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, " + ;
            "ISNULL(c.prazoents, b.prazoents) AS prazoents, b.codObs, e.estas, " + ;
            "b.Emps AS Empresa " + ;
            "FROM SigOpPic a " + ;
            "JOIN SigMvCab b ON a.EmpDopNums = b.EmpDopNums " + ;
            "JOIN SigCdEmp d ON d.nemps = ROUND(a.Numps/10000000,0) " + ;
            "JOIN Sigmvcab c ON c.empdopnums = d.cemps + " + ;
            EscaparSQL(ALLTRIM(NVL(cursor_4c_CdPam.opconsljs, ""))) + ;
            " + str(rtrim(ltrim(a.Numps-(ROUND(a.Numps/10000000,0)*10000000)-2000000)),6) " + ;
            "JOIN SigCdEmp e ON b.Emps = e.cemps " + ;
            "WHERE 0 = 0 " + ;
            "  AND a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
            "  AND ISNULL(c.prazoents, b.prazoents) BETWEEN " + FormatarDataSQL(loc_dDtI) + ;
            " AND " + FormatarDataSQL(loc_dDtF) + " " + ;
            "  AND NOT a.Qtds = 0 " + ;
            "ORDER BY a.Emps, a.Dopes, a.Numes, a.Qtds, a.DataEs, a.Numps, a.cIdChaves, " + ;
            "b.GrupoOs, b.ContaOs, b.GrupoDs, b.ContaDs, b.PrazoEnts"

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL(loc_cSQL, "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            loc_nQtde = cursor_4c_OpPic.Qtds

            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")
            IF !INLIST(NVL(cursor_4c_CdOpe.Globalizas, 0), 1, 2) AND ;
               !INLIST(NVL(cursor_4c_CdOpe.Servicos, 0), 1, 2)
                LOOP
            ENDIF
            IF loc_nCodObs > 0 AND NVL(cursor_4c_OpPic.CodObs, 0) != loc_nCodObs
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF
            IF !EMPTY(loc_cEmps) AND ALLTRIM(NVL(cursor_4c_OpPic.Empresa, "")) != loc_cEmps
                LOOP
            ENDIF
            IF !EMPTY(loc_cUfs) AND ALLTRIM(NVL(cursor_4c_OpPic.estas, "")) != loc_cUfs
                LOOP
            ENDIF
            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF

            SELECT cursor_4c_OpPic
            loc_dPrev = ConverterParaData(NVL(cursor_4c_OpPic.PrazoEnts, {}))

            SELECT cursor_4c_PdMvf
            loc_cOp  = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")
            loc_nEnv = 0

            THIS.FecharCursor("cursor_4c_CdPro")
            IF THIS.ExecutarSQL("SELECT CPros, DPros, PesoMs, CUnis, Linhas, Colecoes, Reffs, " + ;
                    "Cgrus, CravCers, cproeqs, Sgrus, CuniPs FROM SigCdPro " + ;
                    "WHERE Cpros = " + EscaparSQL(cursor_4c_PdMvf.codPds), ;
                    "cursor_4c_CdPro", "cursor_4c_CdPro") < 0
                RETURN .F.
            ENDIF

            =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")

            SELECT TmpRelat
            SET ORDER TO PrevOp
            IF !SEEK(DTOS(loc_dPrev) + loc_cOp + loc_cSeq)
                INSERT INTO TmpRelat (Tipo, Tipo2, Op, Sequencia, Prevs, CPros, Data, Unids, ;
                        Fase, Contas, dfuncs, Linhas, DtEncerra, Dpros, envelope) ;
                    VALUES (loc_nTipo, loc_nTipo2, loc_cOp, loc_cSeq, loc_dPrev, ;
                        cursor_4c_PdMvf.codPds, NVL(cursor_4c_PdMvf.DataS, {}), ;
                        cursor_4c_CdPro.Cunis, cursor_4c_PdMvf.Grupods, ;
                        cursor_4c_PdMvf.ContaDs, cursor_4c_CdCli.Rclis, ;
                        NVL(cursor_4c_CdPro.Linhas, ""), par_dEncerra, ;
                        IIF(loc_lDesc, NVL(cursor_4c_CdPro.Dpros, ""), ""), ;
                        cursor_4c_PdMvf.Nenvs)
            ENDIF
            REPLACE Peso WITH Peso + (cursor_4c_CdPro.PesoMs * loc_nQtde), ;
                    Qtde WITH Qtde + loc_nQtde IN TmpRelat

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarGrandeGrupo - PROCEDURE tratagg do legado.
    * Atende os Tipos 15 (Grande Grupo) e 16 (Resumo por Material): rateia a
    * necessidade de material (SigCdNei) pelo percentual que cada operacao
    * representa na quantidade total da OP.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarGrandeGrupo()
        LOCAL loc_nQuebra, loc_cTpGOps, loc_nTipo, loc_nQT, loc_nQtde, loc_nPCT
        LOCAL loc_cOp, loc_cSeq, loc_cFase, loc_cFunc, loc_cChaveOrig

        loc_nQuebra = THIS.this_nQuebraGrdGrupo
        loc_cTpGOps = ALLTRIM(THIS.this_cTgOpsGrdGrupo)
        loc_nTipo   = THIS.this_nTipo

        SELECT TmpRelat
        SET ORDER TO GrdGrupo

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL("SELECT Dopes, CodTgOps, SUM(Qtds) AS Qtds FROM SigOpPic " + ;
                "WHERE Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
                "GROUP BY Dopes, CodTgOps", "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SUM Qtds TO loc_nQT
        SCAN
            loc_nQtde = cursor_4c_OpPic.Qtds
            *-- Guard de divisao por zero: quando loc_nQT eh 0 todas as linhas
            *   tem Qtds 0 e caem no LOOP abaixo, entao o resultado nao muda -
            *   so evita o erro de runtime que o legado nao previne.
            loc_nPCT  = loc_nQtde / IIF(loc_nQT = 0, 1, loc_nQT)

            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes) OR loc_nQtde = 0
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cOp   = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq  = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")

            loc_cFase = IIF(INLIST(loc_nQuebra, 1, 2), cursor_4c_PdMvf.GrupoDs, SPACE(10))
            loc_cFunc = IIF(INLIST(loc_nQuebra, 1, 3), cursor_4c_PdMvf.ContaDs, SPACE(10))

            =SEEK(cursor_4c_PdMvf.ContaDs, "cursor_4c_CdCli", "IClis")
            =SEEK(cursor_4c_PdMvf.GrupoDs, "cursor_4c_CdGcr", "Codigos")
            =SEEK(cursor_4c_OpPic.Dopes, "cursor_4c_CdOpe", "Dopes")

            THIS.FecharCursor("cursor_4c_Nensi")
            IF THIS.ExecutarSQL("SELECT a.emps, a.Dopps, a.Numps, a.Cmats, a.qtds, a.pesos, " + ;
                    "a.peso2s, a.CodCors, a.CodTams, c.Cgrus, c.Cunis, c.Cunips, c.dpros " + ;
                    "FROM SigCdNei a, SigCdNec b, SigCdPro c " + ;
                    "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
                    "  AND a.Empdnps = b.EmpDnps " + ;
                    "  AND a.cmats = c.cpros " + ;
                    "ORDER BY b.CidChaves DESC", "cursor_4c_Nensi", "cursor_4c_Nensi") < 0
                RETURN .F.
            ENDIF

            *-- Acha a primeira necessidade cuja operacao agrupa componentes
            SELECT cursor_4c_Nensi
            SCAN
                =SEEK(cursor_4c_Nensi.Dopps, "cursor_4c_CdOpd", "Dopps")
                IF !INLIST(NVL(cursor_4c_CdOpd.SepPedras, 0), 1, 3, 4) AND ;
                   NVL(cursor_4c_CdOpd.GrComps, 0) = 1
                    EXIT
                ENDIF
            ENDSCAN

            loc_cChaveOrig = cursor_4c_Nensi.Emps + cursor_4c_Nensi.Dopps + ;
                             STR(cursor_4c_Nensi.Numps, 10)

            SCAN WHILE Emps + Dopps + STR(Numps, 10) == loc_cChaveOrig
                IF cursor_4c_Nensi.Pesos = 0 AND cursor_4c_Nensi.Qtds = 0
                    LOOP
                ENDIF
                =SEEK(NVL(cursor_4c_Nensi.Cgrus, ""), "cursor_4c_CdGrp", "Cgrus")
                =SEEK(NVL(cursor_4c_CdGrp.Mercs, ""), "cursor_4c_CdGpr", "Codigos")

                IF loc_nTipo = 15
                    SELECT TmpRelat
                    SET ORDER TO GrdGrupo
                    IF !SEEK(STR(1, 2) + PADR(loc_cFase, 10) + PADR(loc_cFunc, 10) + ;
                             PADR(NVL(cursor_4c_CdGrp.Mercs, ""), 3) + ;
                             PADR(NVL(cursor_4c_Nensi.Cunis, ""), 3) + ;
                             PADR(NVL(cursor_4c_Nensi.cUniPs, ""), 3))
                        INSERT INTO TmpRelat (Tipo, Fase, Dfase, Cfuncs, dFuncs, Mercs, ;
                                dMercs, cUnis, cUniPs) ;
                            VALUES (1, loc_cFase, ;
                                IIF(!EMPTY(loc_cFase), cursor_4c_CdGcr.Descrs, ""), ;
                                loc_cFunc, ;
                                IIF(!EMPTY(loc_cFunc), cursor_4c_CdCli.Rclis, ""), ;
                                NVL(cursor_4c_CdGrp.Mercs, ""), NVL(cursor_4c_CdGpr.Descs, ""), ;
                                NVL(cursor_4c_Nensi.CUnis, ""), NVL(cursor_4c_Nensi.cUniPs, ""))
                    ENDIF
                ELSE
                    SELECT TmpRelat
                    SET ORDER TO ResumoMat
                    IF !SEEK(STR(1, 2) + PADR(loc_cFase, 10) + PADR(loc_cFunc, 10) + ;
                             PADR(NVL(cursor_4c_Nensi.cMats, ""), 14))
                        INSERT INTO TmpRelat (Tipo, Fase, Dfase, Cfuncs, dFuncs, cUnis, ;
                                cUniPs, Cpros, Dpros) ;
                            VALUES (1, loc_cFase, ;
                                IIF(!EMPTY(loc_cFase), cursor_4c_CdGcr.Descrs, ""), ;
                                loc_cFunc, ;
                                IIF(!EMPTY(loc_cFunc), cursor_4c_CdCli.Rclis, ""), ;
                                NVL(cursor_4c_Nensi.CUnis, ""), NVL(cursor_4c_Nensi.cUniPs, ""), ;
                                NVL(cursor_4c_Nensi.cMats, ""), NVL(cursor_4c_Nensi.Dpros, ""))
                    ENDIF
                ENDIF

                REPLACE Qtd1s WITH Qtd1s + (cursor_4c_Nensi.Qtds * loc_nPCT), ;
                        Qtd2s WITH Qtd2s + (cursor_4c_Nensi.Peso2s * loc_nPCT), ;
                        Peso  WITH Peso + (cursor_4c_Nensi.Pesos * loc_nPCT) IN TmpRelat

                SELECT cursor_4c_Nensi
            ENDSCAN

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * TratarPedra - PROCEDURE tratapedra do legado (Tipo 13 - Resumo de
    * Composicao / Pedras). Explode a composicao do produto por fase e conta,
    * opcionalmente quebrando por OP.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE TratarPedra()
        LOCAL loc_lQuebra, loc_cTpGOps, loc_cSetor, loc_cProduto, loc_nQtde
        LOCAL loc_cFase, loc_cConta, loc_cPro, loc_cOp, loc_cSeq
        LOCAL loc_nQtd, loc_nPeso, loc_nQtdePed

        loc_lQuebra  = THIS.this_lQuebraOpResumo
        loc_cTpGOps  = ALLTRIM(THIS.this_cTgOpsResumo)
        loc_cSetor   = ALLTRIM(THIS.this_cFaseResumo)
        loc_cProduto = ALLTRIM(THIS.this_cProdutoResumo)

        SELECT TmpRelat
        SET ORDER TO Pedra

        THIS.FecharCursor("cursor_4c_OpPic")
        IF THIS.ExecutarSQL("SELECT a.Cpros, a.Dopes, a.CodTgOps, SUM(a.Qtds) AS Qtds " + ;
                "FROM SigOpPic a " + ;
                "WHERE a.Nops = " + FormatarNumeroSQL(cursor_4c_PdMvf.Nops, 0) + " " + ;
                "GROUP BY a.Cpros, a.Dopes, a.CodTgOps ORDER BY a.Cpros", ;
                "cursor_4c_OpPic", "cursor_4c_OpPic") < 0
            RETURN .F.
        ENDIF

        SELECT cursor_4c_OpPic
        SCAN
            IF THIS.OperacaoBloqueada(cursor_4c_OpPic.Dopes)
                LOOP
            ENDIF
            IF !EMPTY(loc_cTpGOps) AND ALLTRIM(NVL(cursor_4c_OpPic.CodTgOps, "")) != loc_cTpGOps
                LOOP
            ENDIF

            SELECT cursor_4c_PdMvf
            loc_cFase  = cursor_4c_PdMvf.GrupoDs
            loc_cConta = cursor_4c_PdMvf.ContaDs
            loc_cPro   = cursor_4c_PdMvf.CodPds
            loc_cOp    = TRANSFORM(VAL(LEFT(STR(cursor_4c_PdMvf.Nops, 10), 6)), "@L 999999")
            loc_cSeq   = TRANSFORM(VAL(RIGHT(STR(cursor_4c_PdMvf.Nops, 10), 4)), "@L 9999")

            IF !EMPTY(loc_cSetor) AND loc_cSetor != ALLTRIM(loc_cFase)
                LOOP
            ENDIF

            =SEEK(loc_cFase, "cursor_4c_CdGcr", "Codigos")

            loc_nQtde = cursor_4c_OpPic.Qtds

            IF !THIS.CarregarComposicao(loc_cPro)
                RETURN .F.
            ENDIF

            SELECT cursor_4c_PrCpo
            SCAN
                =SEEK(NVL(cursor_4c_PrCpo.Cgrus, ""), "cursor_4c_CdGrp", "Cgrus")

                IF !EMPTY(NVL(cursor_4c_CdPam.cGruEstPs, ""))
                    IF ALLTRIM(NVL(cursor_4c_PrCpo.Cgrus, "")) != ;
                       ALLTRIM(NVL(cursor_4c_CdPam.cGruEstps, ""))
                        LOOP
                    ENDIF
                ENDIF
                *-- Tiago - 26/11/2015 - o legado comentou o filtro por
                *   SemiAcabs aqui de proposito: deve filtrar qualquer
                *   componente, nao so semiacabado

                IF !EMPTY(loc_cProduto) AND loc_cProduto != ALLTRIM(cursor_4c_PrCpo.mats)
                    LOOP
                ENDIF

                loc_nQtd = loc_nQtde * cursor_4c_PrCpo.Qtds
                IF cursor_4c_PrCpo.Fators = 0
                    loc_nPeso = loc_nQtde * cursor_4c_PrCpo.Qtds * cursor_4c_PrCpo.PesoMs
                ELSE
                    loc_nPeso = loc_nQtde * cursor_4c_PrCpo.Qtds * cursor_4c_PrCpo.Fators
                ENDIF
                loc_nQtdePed = loc_nQtde * cursor_4c_PrCpo.QtsCons

                =SEEK(loc_cConta, "cursor_4c_CdCli", "IClis")

                SELECT TmpRelat
                IF !loc_lQuebra
                    SET ORDER TO Pedra
                    IF !SEEK(PADR(loc_cFase, 10) + "1" + PADR(loc_cConta, 10) + ;
                             PADR(cursor_4c_PrCpo.Mats, 14))
                        INSERT INTO TmpRelat (Fase, cFuncs, dFuncs, Cpros, Dpros, Unids, ;
                                dFase, Nivel) ;
                            VALUES (loc_cFase, loc_cConta, cursor_4c_CdCli.Rclis, ;
                                cursor_4c_PrCpo.Mats, cursor_4c_PrCpo.dpros, ;
                                cursor_4c_PrCpo.Cunis, cursor_4c_CdGcr.Descrs, 1)
                    ENDIF
                ELSE
                    SET ORDER TO PedraQ
                    IF !SEEK(PADR(loc_cFase, 10) + PADR(loc_cConta, 10) + "1" + loc_cOp + ;
                             loc_cSeq + PADR(loc_cPro, 14) + PADR(cursor_4c_PrCpo.Mats, 14))
                        INSERT INTO TmpRelat (Fase, cFuncs, dFuncs, Cpros, Dpros, Unids, ;
                                dFase, Nivel, Op, Sequencia, Mats) ;
                            VALUES (loc_cFase, loc_cConta, cursor_4c_CdCli.Rclis, ;
                                cursor_4c_PrCpo.Mats, cursor_4c_PrCpo.dpros, ;
                                cursor_4c_PrCpo.Cunis, cursor_4c_CdGcr.Descrs, 1, ;
                                loc_cOp, loc_cSeq, loc_cPro)
                    ENDIF
                ENDIF
                REPLACE Qtde      WITH Qtde + loc_nQtd, ;
                        Peso      WITH Peso + loc_nPeso, ;
                        QtConsumo WITH QtConsumo + loc_nQtdePed IN TmpRelat

                SELECT cursor_4c_PrCpo
            ENDSCAN

            SELECT cursor_4c_OpPic
        ENDSCAN

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * MontarCabecalho - Segunda metade da PROCEDURE processamento do legado:
    * monta titulo/subtitulo, escolhe a ordem de TmpRelat por Tipo e dispara os
    * blocos de totalizacao, terminando no Create Cursor dbCabecalho + Insert.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE MontarCabecalho(par_nTipo, par_nTipo2, par_dIniEnc, par_dFimEnc)
        LOCAL loc_cOperacao, loc_cOperacao2, loc_nCont, loc_nCont2, loc_cSubO
        LOCAL loc_cCab, loc_cSub, loc_cSub2, loc_cEmp, loc_cCliente, loc_cPed
        LOCAL loc_cVdd, loc_dDatai, loc_dDataf, loc_dDatai2, loc_dDataf2
        LOCAL loc_cPedido, loc_cClas, loc_cNPedido

        *-- Lista das operacoes marcadas na grade Movimentacao
        loc_cOperacao  = ""
        loc_cOperacao2 = ""
        IF USED(THIS.this_cCursorTipoOp)
            SELECT (THIS.this_cCursorTipoOp)
            GO TOP
            LOCATE FOR Marca = 0
            IF EOF()
                loc_cOperacao  = "Movimen" + CHR(231) + CHR(227) + "o: Todas"
                loc_cOperacao2 = ""
            ELSE
                loc_nCont  = 0
                loc_nCont2 = IIF((par_nTipo = 2 AND EMPTY(THIS.this_cPedido)) OR ;
                                 (par_nTipo = 3 AND EMPTY(THIS.this_cProduto)), 1, 0)
                SCAN
                    IF Marca = 1
                        IF LEN(loc_cOperacao) > 230
                            loc_cOperacao2 = loc_cOperacao2 + ;
                                ALLTRIM(EVALUATE(THIS.this_cCursorTipoOp + ".Dopes")) + " / "
                            loc_nCont = loc_nCont + 1
                        ELSE
                            loc_cOperacao = loc_cOperacao + ;
                                ALLTRIM(EVALUATE(THIS.this_cCursorTipoOp + ".Dopes")) + " / "
                            loc_nCont = loc_nCont + 1
                        ENDIF
                    ENDIF
                ENDSCAN
            ENDIF
        ENDIF

        *-- Lista das OPs marcadas (tipos 7 e 9)
        loc_cSubO = ""
        IF USED("cursor_4c_NopSel")
            SELECT cursor_4c_NopSel
            SCAN
                loc_cSubO = loc_cSubO + ALLTRIM(STR(cursor_4c_NopSel.Nops)) + " / "
            ENDSCAN
        ENDIF

        loc_cSub2 = loc_cOperacao2
        loc_cSub  = ""

        SELECT TmpRelat
        loc_cCab = "OP's " + IIF(THIS.this_lEncerrada, ;
            "Encerradas [" + DTOC(ConverterParaData(par_dIniEnc)) + "-" + ;
                DTOC(ConverterParaData(par_dFimEnc)) + "] ", ;
            "Pendentes ")

        DO CASE
            CASE par_nTipo = 1
                SELECT TmpRelat
                DO CASE
                    CASE THIS.this_nOrdemConta = 1
                        SET ORDER TO FaseOp
                    CASE THIS.this_nOrdemConta = 2
                        SET ORDER TO FaseAn
                    CASE THIS.this_nOrdemConta = 3
                        SET ORDER TO FaseAn2
                    OTHERWISE
                        SET ORDER TO FaseAn3
                ENDCASE

                loc_cCab = loc_cCab + "por Conta"

                THIS.FecharCursor("cursor_4c_Cliente")
                =THIS.ExecutarSQL("SELECT IClis, RClis FROM SigCdCli WHERE IClis = " + ;
                    EscaparSQL(ALLTRIM(THIS.this_cContaConta)), ;
                    "cursor_4c_Cliente", "cursor_4c_Cliente")

                loc_dDatai  = THIS.this_dDataiConta
                loc_dDataf  = THIS.this_dDatafConta
                loc_dDatai2 = THIS.this_dVOpIConta
                loc_dDataf2 = THIS.this_dVOpfConta

                loc_cCliente = ALLTRIM(THIS.this_cGrupoConta) + ALLTRIM(THIS.this_cContaConta)
                loc_cVdd     = ALLTRIM(THIS.this_cVendsConta)

                SELECT TmpRelat
                loc_cSub = IIF(EMPTY(loc_cCliente), "", ;
                               "Conta : " + ALLTRIM(loc_cCliente) + "-" + ;
                               ALLTRIM(NVL(cursor_4c_Cliente.RClis, ""))) + ;
                           IIF(EMPTY(loc_cOperacao), "", ;
                               IIF(EMPTY(loc_cCliente), "", " - ") + ;
                               "Movimenta" + CHR(231) + CHR(227) + "o : " + ALLTRIM(loc_cOperacao)) + ;
                           IIF(EMPTY(loc_cVdd), "", ;
                               IIF(EMPTY(loc_cCliente), "", " - ") + "Vendedor : " + ;
                               ALLTRIM(loc_cVdd) + "-" + ALLTRIM(THIS.this_cDVendsConta))
                loc_cSub = loc_cSub + IIF(!EMPTY(loc_dDataf), ;
                    CHR(13) + "Vencto Ped:" + DTOC(loc_dDatai) + "-" + DTOC(loc_dDataf), "")
                loc_cSub = loc_cSub + IIF(!EMPTY(loc_dDataf2), ;
                    CHR(13) + "Vencto Op :" + DTOC(loc_dDatai2) + "-" + DTOC(loc_dDataf2), "")

            CASE par_nTipo = 2
                loc_cCab = loc_cCab + "por Pedido"
                loc_cPed = ALLTRIM(THIS.this_cPedido)
                loc_cSub = IIF(EMPTY(loc_cPed), "", "Pedido : " + loc_cPed + " " + ;
                               ALLTRIM(fGerMascara(THIS.this_nNumeroPedido)))

                *-- Chave POSICIONAL de SigMvCab (regra #42): Emps c(3) +
                *   Dopes c(20) + Str(Numes,6) = EmpDopNums c(29)
                loc_cPedido = go_4c_Sistema.cCodEmpresa + PADR(THIS.this_cPedido, 20) + ;
                              STR(THIS.this_nNumeroPedido, 6)

                THIS.FecharCursor("cursor_4c_MvCab")
                =THIS.ExecutarSQL("SELECT EmpDopNums, GrupoOs, ContaOs, GrupoDs, ContaDs " + ;
                    "FROM SigMvCab WHERE EmpDopNums = " + EscaparSQL(loc_cPedido), ;
                    "cursor_4c_MvCab", "cursor_4c_MvCab")

                =SEEK(PADR(THIS.this_cPedido, 20), "cursor_4c_CdOpe", "Dopes")

                IF NVL(cursor_4c_CdOpe.Globalizas, 0) = 1 OR NVL(cursor_4c_CdOpe.Servicos, 0) = 1
                    THIS.FecharCursor("cursor_4c_Cliente")
                    =THIS.ExecutarSQL("SELECT IClis, RClis FROM SigCdCli WHERE IClis = " + ;
                        EscaparSQL(NVL(cursor_4c_MvCab.ContaOs, "")), ;
                        "cursor_4c_Cliente", "cursor_4c_Cliente")
                    loc_cCliente = NVL(cursor_4c_MvCab.Grupoos, "") + " / " + ;
                                   NVL(cursor_4c_MvCab.Contaos, "") + " - " + ;
                                   NVL(cursor_4c_Cliente.RClis, "")
                ELSE
                    THIS.FecharCursor("cursor_4c_Cliente")
                    =THIS.ExecutarSQL("SELECT IClis, RClis FROM SigCdCli WHERE IClis = " + ;
                        EscaparSQL(NVL(cursor_4c_MvCab.ContaDs, "")), ;
                        "cursor_4c_Cliente", "cursor_4c_Cliente")
                    loc_cCliente = NVL(cursor_4c_MvCab.Grupods, "") + " / " + ;
                                   NVL(cursor_4c_MvCab.Contads, "") + " - " + ;
                                   NVL(cursor_4c_Cliente.RClis, "")
                ENDIF

                loc_cSub = loc_cSub + IIF(EMPTY(loc_cCliente), "", "  Conta : " + loc_cCliente)
                loc_cSub = loc_cSub + IIF(EMPTY(loc_cSub), "", CHR(13))
                loc_cSub = loc_cSub + loc_cOperacao

                SELECT TmpRelat
                IF EMPTY(THIS.this_cPedido)
                    SET ORDER TO OpCpro
                ENDIF

            CASE par_nTipo = 3
                loc_cCab = loc_cCab + "por Produto"

                THIS.FecharCursor("cursor_4c_CdProCab")
                =THIS.ExecutarSQL("SELECT DPros FROM SigCdPro WHERE Cpros = " + ;
                    EscaparSQL(ALLTRIM(THIS.this_cProduto)), ;
                    "cursor_4c_CdProCab", "cursor_4c_CdProCab")

                loc_cSub = IIF(EMPTY(THIS.this_cProduto), "", ;
                    "Produto : " + ALLTRIM(THIS.this_cProduto) + " - " + ;
                    NVL(cursor_4c_CdProCab.DPros, "") + CHR(13))
                loc_cSub = loc_cSub + loc_cOperacao

                SELECT TmpRelat
                SET ORDER TO OpCproEq
                IF EMPTY(THIS.this_cProduto)
                    loc_cSub = IIF(!EMPTY(THIS.this_cEquivalente), ;
                        "Equivalente: " + ALLTRIM(THIS.this_cEquivalente), " ") + " "
                    loc_cSub = loc_cSub + IIF(!EMPTY(THIS.this_cCdGrupoProduto), ;
                        "Grupo: " + ALLTRIM(THIS.this_cCdGrupoProduto), "") + " "
                    loc_cSub = loc_cSub + IIF(!EMPTY(THIS.this_cCdSgrupoProduto), ;
                        "Sub-Grupo: " + ALLTRIM(THIS.this_cCdSgrupoProduto), "") + " "
                    loc_cSub = loc_cSub + IIF(!EMPTY(THIS.this_cLinhaProduto), ;
                        "Linha: " + ALLTRIM(THIS.this_cLinhaProduto), "") + " "
                    loc_cSub = loc_cSub + IIF(!EMPTY(THIS.this_cColecaoProduto), ;
                        "Grupo Venda: " + ALLTRIM(THIS.this_cColecaoProduto), "") + " "
                    loc_cSub = loc_cSub + IIF(!EMPTY(THIS.this_cPromocaoProduto), ;
                        "Promo" + CHR(231) + CHR(227) + "o: " + ;
                        ALLTRIM(THIS.this_cPromocaoProduto), "") + " "
                    loc_cSub = loc_cSub + IIF(EMPTY(loc_cSub), "", CHR(13))
                    loc_cSub = loc_cSub + loc_cOperacao
                ENDIF

            CASE par_nTipo = 4
                loc_cCab = loc_cCab + "por Previs" + CHR(227) + "o"
                loc_cSub = ""

            CASE par_nTipo = 5
                loc_cCab = loc_cCab + "Por Funcion" + CHR(225) + "rio"
                loc_cSub = IIF(EMPTY(THIS.this_cGrupoConta), "", ;
                    "Fase : " + ALLTRIM(THIS.this_cGrupoConta) + CHR(13))
                loc_cSub = loc_cSub + loc_cOperacao

            CASE par_nTipo = 6
                SELECT TmpRelat
                SET ORDER TO Envelope
                loc_cCab = loc_cCab + "por Envelope"
                loc_cSub = IIF(THIS.this_nEnvelope = 0, "", ;
                    "Envelope : " + STR(THIS.this_nEnvelope, 6) + CHR(13))
                loc_cSub = loc_cSub + loc_cOperacao

            CASE par_nTipo = 7
                loc_cCab = loc_cCab + "por OP " + ;
                    IIF(THIS.this_nTipoOpEnvelope = 4, "- Sem Crava" + CHR(231) + CHR(227) + ;
                        "o na Cera", "")
                loc_cSub = IIF(THIS.this_nEnvelope = 0, "", ;
                    "O.P. : " + STR(THIS.this_nEnvelope, 10) + CHR(13))
                loc_cSub = loc_cSub + IIF(!EMPTY(loc_cSubO), loc_cSubO + CHR(13), "")
                loc_cSub = loc_cSub + loc_cOperacao

            CASE par_nTipo = 8
                loc_cCab = loc_cCab + "Geral"
                loc_cSub = loc_cOperacao
                SELECT TmpRelat
                DO CASE
                    CASE par_nTipo2 = 1
                        SET ORDER TO Faseenv
                    CASE par_nTipo2 = 2
                        SET ORDER TO NOpSeq
                    CASE par_nTipo2 = 3
                        SET ORDER TO OpFase
                    CASE par_nTipo2 = 4
                        SET ORDER TO Envelope
                ENDCASE

            CASE par_nTipo = 9
                loc_cCliente = ALLTRIM(THIS.this_cGrupoClienteFSintetico) + "/" + ;
                               ALLTRIM(THIS.this_cContaClienteFSintetico)
                loc_cPedido  = ALLTRIM(THIS.this_cPedidoFSintetico)
                loc_cNPedido = IIF(THIS.this_nNumeroFSintetico > 0, ;
                                   " / " + STR(THIS.this_nNumeroFSintetico, 6), "")
                loc_cClas    = ALLTRIM(THIS.this_cClasseFSintetico)

                loc_cCab = loc_cCab + "Por Fase Sint" + CHR(233) + "tico"
                loc_cSub = IIF(!EMPTY(THIS.this_cGrupoClienteFSintetico), ;
                               "Grupo/Conta:" + loc_cCliente, "") + ;
                           IIF(!EMPTY(loc_cPedido), ;
                               "Opera" + CHR(231) + CHR(227) + "o:" + loc_cPedido + ;
                               loc_cNPedido, "") + ;
                           IIF(!EMPTY(loc_cClas), ;
                               "Classifica" + CHR(231) + CHR(227) + CHR(227) + "o : " + ;
                               loc_cClas, "")
                loc_cSub = loc_cSub + IIF(!EMPTY(loc_cSub), CHR(13), "")
                loc_cSub = loc_cSub + IIF(!EMPTY(loc_cSubO), loc_cSubO + CHR(13), "")
                loc_cSub = loc_cSub + loc_cOperacao

                THIS.AplicarTotaisFaseSintetico(par_nTipo2)

            CASE par_nTipo = 10
                IF THIS.this_lResumoComposicaoFaseSA
                    THIS.AplicarTotaisResumoComposicao(.F.)
                    loc_cCab = loc_cCab + " Resumo de Composi" + CHR(231) + CHR(227) + "o"
                    loc_cSub = loc_cOperacao
                    SELECT TmpRelat
                    SET ORDER TO Pedra
                ELSE
                    IF THIS.this_lTipoMaterialFaseSA
                        THIS.AplicarTotaisTipoMaterial()
                    ENDIF

                    SELECT TmpRelat
                    DO CASE
                        CASE THIS.this_nOrdemFaseSA = 1
                            SET ORDER TO FaseOp
                        CASE THIS.this_nOrdemFaseSA = 2
                            SET ORDER TO FaseAn
                        CASE THIS.this_nOrdemFaseSA = 3
                            SET ORDER TO FaseAn2
                        CASE THIS.this_nOrdemFaseSA = 4
                            SET ORDER TO FaseAn3
                        OTHERWISE
                            SET ORDER TO FaseAn4
                    ENDCASE

                    loc_cCab = loc_cCab + "Por Fase Anal" + CHR(237) + "tico  "
                    loc_cSub = IIF(!EMPTY(THIS.this_dDatafFaseSA), ;
                                   "Vencto Ped:" + DTOC(THIS.this_dDataiFaseSA) + "-" + ;
                                   DTOC(THIS.this_dDatafFaseSA) + " ", " ") + ;
                               IIF(!EMPTY(THIS.this_dVOpfFaseSA), ;
                                   "Vencto Op:" + DTOC(THIS.this_dVOpIFaseSA) + "-" + ;
                                   DTOC(THIS.this_dVOpfFaseSA), " ")
                    loc_cSub = loc_cSub + IIF(!EMPTY(loc_cSub), CHR(13), " ") + loc_cOperacao
                ENDIF

            CASE par_nTipo = 11
                loc_cCab = loc_cCab + "por Data Entrega do Pedido"
                loc_cSub = IIF(EMPTY(THIS.this_cFasePrevisao), "", ;
                    "Fase : " + ALLTRIM(THIS.this_cFasePrevisao) + CHR(13))
                loc_cSub = loc_cSub + loc_cOperacao

            CASE par_nTipo = 12
                loc_cCab = loc_cCab + "Resumo de Produtos"
                loc_cSub = loc_cOperacao

            CASE par_nTipo = 13
                loc_cSub = loc_cOperacao
                IF THIS.this_lQuebraOpResumo
                    THIS.AplicarTotaisResumoComposicao(.T.)
                    loc_cCab = loc_cCab + " Resumo de Composi" + CHR(231) + CHR(227) + "o "
                    SELECT TmpRelat
                    SET ORDER TO PedraQ
                ELSE
                    loc_cCab = loc_cCab + "Resumo de Composicao"
                    THIS.AplicarTotaisResumoComposicao(.F.)
                ENDIF

            CASE par_nTipo = 14
                loc_cCab = loc_cCab + "Sint" + CHR(233) + "tico"
                loc_cSub = loc_cOperacao

            CASE par_nTipo = 15
                loc_cCab = loc_cCab + "Grande Grupo"
                loc_cSub = loc_cOperacao
                THIS.AplicarTotaisGrandeGrupo()

            CASE par_nTipo = 16
                loc_cCab = loc_cCab + "Resumo por Material"
                loc_cSub = loc_cOperacao

            CASE par_nTipo = 17
                loc_cCab = loc_cCab + "por Data Entrega do Pedido (Conserto)"
                loc_cSub = IIF(EMPTY(THIS.this_cFasePrevisao), "", ;
                    "Fase : " + ALLTRIM(THIS.this_cFasePrevisao) + CHR(13))
                loc_cSub = loc_cSub + loc_cOperacao
        ENDCASE

        *-- Empresa logada
        THIS.FecharCursor("cursor_4c_CdEmp")
        =THIS.ExecutarSQL("SELECT Cemps, Razas FROM SigCdEmp WHERE Cemps = " + ;
            EscaparSQL(go_4c_Sistema.cCodEmpresa), "cursor_4c_CdEmp", "cursor_4c_CdEmp")
        loc_cEmp = go_4c_Sistema.cCodEmpresa + " - " + ;
                   IIF(EOF("cursor_4c_CdEmp"), "", NVL(cursor_4c_CdEmp.Razas, ""))

        IF THIS.this_nCodObs > 0
            loc_cSub = loc_cSub + " " + STR(THIS.this_nCodObs, 3) + "-" + ;
                       ALLTRIM(THIS.this_cDescObs)
        ENDIF

        *-- CONTRATO DO FRX: alias dbCabecalho e os nomes das colunas
        THIS.FecharCursor(THIS.this_cCursorCabecalho)
        CREATE CURSOR dbCabecalho (Titulo c(100), SubTitulo m, SubTitulo2 M, ;
            NomeEmpresa c(100), Tipo n(2), Tipo2 n(1), Encerra l, lPesoReal l, ;
            llCompo l, ImpObs l, ImpVOp L, ResumoF m(4), ResumoFn m(4))

        INSERT INTO dbCabecalho (Titulo, SubTitulo, Subtitulo2, NomeEmpresa, Tipo, Tipo2, ;
                Encerra, lPesoReal, llCompo, ImpObs, ImpVop) ;
            VALUES (loc_cCab, loc_cSub, loc_cSub2, loc_cEmp, par_nTipo, par_nTipo2, ;
                THIS.this_lEncerrada, THIS.this_lPesoRealConta, ;
                (THIS.this_nCompoConta = 1), THIS.this_lImpObsGeral, ;
                THIS.this_lVencOpFaseSA)
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarTotaisFaseSintetico - Tipo 9: percentual de peso/qtde de cada
    * linha sobre o total do material principal.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarTotaisFaseSintetico(par_nTipo2)
        LOCAL loc_nGPeso, loc_nGQtde

        THIS.FecharCursor("cursor_4c_Totais1")
        SELECT MatPrincs, SUM(Peso) AS gPesos, SUM(Qtde) AS GQtdes ;
            FROM TmpRelat GROUP BY 1 INTO CURSOR cursor_4c_Totais1 READWRITE
        SELECT cursor_4c_Totais1
        INDEX ON MatPrincs TAG MatPrincs

        SELECT TmpRelat
        IF par_nTipo2 = 1
            SET ORDER TO Fase
        ELSE
            SET ORDER TO MatDescFas
        ENDIF
        SCAN
            =SEEK(TmpRelat.MatPrincs, "cursor_4c_Totais1")
            loc_nGPeso = cursor_4c_Totais1.gPesos
            loc_nGQtde = cursor_4c_Totais1.gQtdes
            REPLACE PercPeso WITH Peso / IIF(loc_nGPeso > 0, loc_nGPeso, 1) * 100, ;
                    PercQtde WITH Qtde / IIF(loc_nGQtde > 0, loc_nGQtde, 1) * 100 IN TmpRelat
        ENDSCAN
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarTotaisResumoComposicao - Blocos de subtotal/total do Resumo de
    * Composicao (Tipo 10 com Resumo marcado e Tipo 13).
    * par_lPorFuncionario = .T. inclui cFuncs/dFuncs no agrupamento (Tipo 13
    * com "Quebrar por OP" marcado).
    * O Replicate(Chr(254),10) na Fase eh o truque do legado para a linha de
    * TOTAL ordenar depois de todas as fases.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarTotaisResumoComposicao(par_lPorFuncionario)
        THIS.FecharCursor("cursor_4c_Totais2")

        IF par_lPorFuncionario
            SELECT Fase, dFase, cFuncs, Dfuncs, Cpros, Unids, Dpros, 2 AS Nivel, ;
                   SUM(Qtde) AS Qtde, SUM(Peso) AS Peso, SUM(QtConsumo) AS QtConsumo ;
                FROM TmpRelat GROUP BY 1, 2, 3, 4, 5, 6, 7, 8 ;
                UNION ALL ;
                SELECT REPLICATE(CHR(254), 10) AS Fase, SPACE(30) AS dFase, ;
                   SPACE(10) AS cfuncs, SPACE(30) AS dFuncs, Cpros, Unids, Dpros, ;
                   3 AS Nivel, SUM(Qtde) AS Qtde, SUM(Peso) AS Peso, ;
                   SUM(QtConsumo) AS QtConsumo ;
                FROM TmpRelat GROUP BY 1, 2, 3, 4, 5, 6, 7, 8 ;
                INTO CURSOR cursor_4c_Totais2 READWRITE

            SELECT cursor_4c_Totais2
            SCAN
                INSERT INTO TmpRelat (Fase, Cpros, Dpros, Unids, Nivel, Peso, Qtde, ;
                        QtConsumo, dFase, cFuncs, dfuncs) ;
                    VALUES (cursor_4c_Totais2.Fase, cursor_4c_Totais2.cpros, ;
                        cursor_4c_Totais2.dpros, cursor_4c_Totais2.unids, ;
                        cursor_4c_Totais2.nivel, cursor_4c_Totais2.Peso, ;
                        cursor_4c_Totais2.qtde, cursor_4c_Totais2.QtConsumo, ;
                        cursor_4c_Totais2.dfase, cursor_4c_Totais2.cFuncs, ;
                        cursor_4c_Totais2.dFuncs)
                SELECT cursor_4c_Totais2
            ENDSCAN
        ELSE
            SELECT Fase, dFase, Cpros, Unids, Dpros, 2 AS Nivel, SUM(Qtde) AS Qtde, ;
                   SUM(Peso) AS Peso, SUM(QtConsumo) AS QtConsumo ;
                FROM TmpRelat GROUP BY 1, 2, 3, 4, 5, 6 ;
                UNION ALL ;
                SELECT REPLICATE(CHR(254), 10) AS Fase, SPACE(30) AS dFase, Cpros, Unids, ;
                   Dpros, 3 AS Nivel, SUM(Qtde) AS Qtde, SUM(Peso) AS Peso, ;
                   SUM(QtConsumo) AS QtConsumo ;
                FROM TmpRelat GROUP BY 1, 2, 3, 4, 5, 6 ;
                INTO CURSOR cursor_4c_Totais2 READWRITE

            SELECT cursor_4c_Totais2
            SCAN
                INSERT INTO TmpRelat (Fase, Cpros, Dpros, Unids, Nivel, Peso, Qtde, ;
                        QtConsumo, dFase) ;
                    VALUES (cursor_4c_Totais2.Fase, cursor_4c_Totais2.cpros, ;
                        cursor_4c_Totais2.dpros, cursor_4c_Totais2.unids, ;
                        cursor_4c_Totais2.nivel, cursor_4c_Totais2.Peso, ;
                        cursor_4c_Totais2.qtde, cursor_4c_Totais2.QtConsumo, ;
                        cursor_4c_Totais2.dfase)
                SELECT cursor_4c_Totais2
            ENDSCAN
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarTotaisTipoMaterial - Tipo 10 com "Quebra por Tipo" marcado:
    * agrega por tipo de material (Substr(Classis,2,10)) e grava as linhas de
    * total com Tipo = 99, que eh como o FRX as distingue.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarTotaisTipoMaterial()
        THIS.FecharCursor("cursor_4c_TipoMat")
        SELECT SUBSTR(Classis, 2, 10) AS Cpros, SUM(Qtde) AS Qtde, SUM(Peso) AS Peso ;
            FROM TmpRelat INTO CURSOR cursor_4c_TipoMat READWRITE GROUP BY 1

        SELECT cursor_4c_TipoMat
        SCAN
            INSERT INTO TmpRelat (Tipo, Tipo2, CPros, Peso, Qtde) ;
                VALUES (99, 0, cursor_4c_TipoMat.Cpros, cursor_4c_TipoMat.peso, ;
                    cursor_4c_TipoMat.Qtde)
            SELECT cursor_4c_TipoMat
        ENDSCAN
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarTotaisGrandeGrupo - Tipo 15: linha "TOTAL GERAL" (Tipo = 2) por
    * grande grupo / unidade.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarTotaisGrandeGrupo()
        THIS.FecharCursor("cursor_4c_Totais2")
        SELECT 2 AS Tipo, PADR("TOTAL GERAL", 30) AS dfuncs, Mercs, dMercs, cUnis, cUnips, ;
               SUM(Qtde) AS Qtde, SUM(QtOps) AS QtOps, SUM(Qtd1s) AS Qtd1s, ;
               SUM(Qtd2s) AS Qtd2s, SUM(Peso) AS Peso ;
            FROM TmpRelat INTO CURSOR cursor_4c_Totais2 READWRITE ;
            GROUP BY 1, 2, 3, 4, 5, 6

        SELECT cursor_4c_Totais2
        SCAN
            SCATTER MEMVAR
            SELECT TmpRelat
            APPEND BLANK
            GATHER MEMVAR
            SELECT cursor_4c_Totais2
        ENDSCAN
        SELECT TmpRelat
    ENDPROC

    *--------------------------------------------------------------------------
    * AplicarFiltrosFaseAnalitico - Bloco final da PROCEDURE processamento,
    * exclusivo do Tipo 10: apaga de TmpRelat o que nao casa com os filtros de
    * pedido/funcionario/cliente/ref. fornecedor e, com "Resumo por
    * Funcionario" marcado, escreve o resumo nos memos ResumoF/ResumoFn do
    * cabecalho (que eh de onde o FRX le esse quadro).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE AplicarFiltrosFaseAnalitico(par_nTipo)
        LOCAL loc_cRef, loc_nTot, loc_cCrl, loc_cDad, loc_cVal
        LOCAL loc_nPed, loc_cFunc, loc_cConta

        IF par_nTipo != 10
            RETURN .T.
        ENDIF

        *-- Variaveis de memoria sempre com prefixo m. dentro de SQL VFP local
        *   (sem ele o VFP tenta resolver o identificador como COLUNA do FROM)
        IF !EMPTY(THIS.this_nPedidoFaseSA)
            loc_nPed = THIS.this_nPedidoFaseSA
            DELETE FROM TmpRelat WHERE NOT Numes = m.loc_nPed
        ENDIF

        IF !EMPTY(THIS.this_cCFuncionarioFaseSA)
            loc_cFunc = PADR(ALLTRIM(THIS.this_cCFuncionarioFaseSA), 10)
            DELETE FROM TmpRelat WHERE NOT CFuncs = m.loc_cFunc
        ENDIF

        IF !EMPTY(THIS.this_cClienteFaseSA)
            loc_cConta = PADR(ALLTRIM(THIS.this_cClienteFaseSA), 10)
            DELETE FROM TmpRelat WHERE NOT IClis = m.loc_cConta
        ENDIF

        IF !EMPTY(THIS.this_cRefFornecedorFaseSA)
            loc_cRef = PADR(ALLTRIM(THIS.this_cRefFornecedorFaseSA), 20)
            IF THIS.this_nTpReffsFaseSA = 1
                DELETE FROM TmpRelat WHERE NOT ALLTRIM(m.loc_cRef) $ Reffs
            ELSE
                DELETE FROM TmpRelat WHERE NOT Reffs = m.loc_cRef
            ENDIF
        ENDIF

        IF THIS.this_lResFuncionariosFaseSA
            THIS.FecharCursor("cursor_4c_ResumoFunc")
            SELECT CFuncs, DFuncs, SUM(Qtde) AS Qtde ;
                FROM TmpRelat ;
                GROUP BY CFuncs, DFuncs ;
                ORDER BY CFuncs, DFuncs ;
                INTO CURSOR cursor_4c_ResumoFunc READWRITE

            loc_nTot = 0
            loc_cCrl = ""
            SELECT cursor_4c_ResumoFunc
            SCAN
                loc_nTot = loc_nTot + cursor_4c_ResumoFunc.Qtde
                loc_cDad = ALLTRIM(cursor_4c_ResumoFunc.CFuncs) + " - " + ;
                           ALLTRIM(cursor_4c_ResumoFunc.DFuncs)
                loc_cVal = ALLTRIM(STR(cursor_4c_ResumoFunc.Qtde, 12, 2))
                REPLACE ResumoF  WITH ResumoF + loc_cCrl + loc_cDad, ;
                        ResumoFn WITH ResumoFn + loc_cCrl + loc_cVal IN dbCabecalho
                loc_cCrl = CHR(13)
            ENDSCAN

            IF loc_nTot > 0
                loc_cVal = ALLTRIM(STR(loc_nTot, 12, 2))
                REPLACE ResumoF  WITH ResumoF + loc_cCrl + loc_cCrl + SPACE(30) + "TOTAL :", ;
                        ResumoFn WITH ResumoFn + loc_cCrl + loc_cCrl + loc_cVal IN dbCabecalho
            ENDIF
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterNomeFRX - Nome-base do FRX conforme o Tipo e os filtros, transcrito
    * do Do Case das PROCEDUREs visualizacao / impressao / documento.
    *
    * par_lVisualizar = .T. reproduz "visualizacao"; .F. reproduz
    * "impressao"/"documento". A diferenca NAO eh nossa: o legado tem o
    * "Case Get_Tipo = 16 -> SigRePP9" APENAS em visualizacao; em impressao e
    * documento o Tipo 16 cai no Otherwise (SigRePPZ). Transcrito como esta
    * para nao mudar comportamento (PILAR 1) - divergencia do legado, nao da
    * migracao.
    *--------------------------------------------------------------------------
    PROCEDURE ObterNomeFRX(par_lVisualizar)
        LOCAL loc_cFRX, loc_lVis

        loc_lVis = IIF(VARTYPE(par_lVisualizar) = "L", par_lVisualizar, .T.)
        loc_cFRX = "SigRePPZ"

        DO CASE
            CASE THIS.this_nTipo = 1
                loc_cFRX = "SigRePP1"

            CASE THIS.this_nTipo = 2 AND EMPTY(THIS.this_cPedido)
                loc_cFRX = "SigRePP2"

            CASE THIS.this_nTipo = 3
                loc_cFRX = "SigRePP2"

            CASE THIS.this_nTipo = 5 AND THIS.this_nFotoConta = 1 AND ;
                 !(THIS.this_nCompoConta = 1)
                loc_cFRX = "SigRePP3"

            CASE THIS.this_nTipo = 5 AND THIS.this_nCompoConta = 1
                loc_cFRX = "SigRePPK"

            CASE THIS.this_nTipo = 10
                IF THIS.this_lResumoComposicaoFaseSA
                    loc_cFRX = "SigRePP4"
                ELSE
                    IF THIS.this_lAnalisarSequenciaFaseSA
                        loc_cFRX = "SigRePP2"
                    ELSE
                        DO CASE
                            CASE THIS.this_nOrdemFaseSA = 3
                                loc_cFRX = "SigRePP5"
                            CASE THIS.this_nOrdemFaseSA = 5
                                loc_cFRX = "SigRePP6"
                            CASE THIS.this_nOrdemFaseSA = 4
                                loc_cFRX = "SigRePP7"
                            OTHERWISE
                                loc_cFRX = "SigRePPD"
                        ENDCASE
                    ENDIF
                ENDIF

            CASE INLIST(THIS.this_nTipo, 11, 17)
                loc_cFRX = "SigRePP8"

            CASE THIS.this_nTipo = 13
                loc_cFRX = IIF(THIS.this_lQuebraOpResumo, "SigRePPX", "SigRePP4")

            CASE THIS.this_nTipo = 15
                loc_cFRX = "SigRePPY"

            CASE THIS.this_nTipo = 16 AND loc_lVis
                loc_cFRX = "SigRePP9"
        ENDCASE

        THIS.this_cArquivoRelatorio = loc_cFRX

        RETURN loc_cFRX
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarReportForm - Helper canonico de REPORT FORM (padrao #117):
    *   (a) resolve e confere o FRX em projeto\app\reports;
    *   (b) guarda de cursor vazio (nao abre preview em branco);
    *   (c) CLEAR RESOURCES - as imagens dos produtos sao gravadas em nomes
    *       FIXOS em SYS(2023) e sem isso o VFP reusa o .jpg cacheado da
    *       execucao anterior (feedback_frx_alias_cursor_eh_contrato);
    *   (d) delega para RelatorioBase.ReportFormIsolado, que isola POINT /
    *       SEPARATOR / REPORTBEHAVIOR 80 (senao os FRX Fortyus imprimem
    *       numero como "*****") e recria o menu depois do PREVIEW.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ExecutarReportForm(par_cBase, par_cModo, par_cArquivo)
        LOCAL loc_lSucesso, loc_cFRX

        loc_lSucesso = .F.
        loc_cFRX = FULLPATH(gc_4c_CaminhoReports + par_cBase + ".frx")

        IF !FILE(loc_cFRX)
            THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + ;
                "o encontrado: " + loc_cFRX
            MsgErro(THIS.this_cMensagemErro, "Relat" + CHR(243) + "rio")
            THIS.this_lErroExibido = .T.
        ELSE
            IF !USED(THIS.this_cCursorDados) OR RECCOUNT(THIS.this_cCursorDados) = 0
                MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
                    "Relat" + CHR(243) + "rio")
            ELSE
                SELECT (THIS.this_cCursorDados)
                GO TOP
                CLEAR RESOURCES
                THIS.ReportFormIsolado(loc_cFRX, par_cModo, par_cArquivo)
                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - PROCEDURE visualizacao do legado (preview na tela).
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF THIS.ExecutarReportForm(THIS.ObterNomeFRX(.T.), "PREVIEW", "")
                    THIS.RegistrarAuditoria("VISUALIZAR")
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_lErroExibido  = .T.
            MsgErro("Erro ao visualizar o relat" + CHR(243) + "rio:" + CHR(13) + ;
                    "Erro: " + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Visualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - PROCEDURE impressao do legado (to Print Prompt).
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF THIS.ExecutarReportForm(THIS.ObterNomeFRX(.F.), "PRINTER_PROMPT", "")
                    THIS.RegistrarAuditoria("IMPRIMIR")
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_lErroExibido  = .T.
            MsgErro("Erro ao imprimir o relat" + CHR(243) + "rio:" + CHR(13) + ;
                    "Erro: " + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Imprimir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirDireto - PROCEDURE documento do legado (To Printer NoConsole,
    * sem a caixa de selecao de impressora).
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirDireto()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF THIS.ExecutarReportForm(THIS.ObterNomeFRX(.F.), "PRINTER", "")
                    THIS.RegistrarAuditoria("IMPRIMIR")
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_lErroExibido  = .T.
            MsgErro("Erro ao imprimir o relat" + CHR(243) + "rio:" + CHR(13) + ;
                    "Erro: " + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Imprimir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Botao "Arquivos Email" da toolbar canonica de REPORT:
    * gera o mesmo relatorio num arquivo texto em projeto\app\reports para
    * anexar/abrir no Excel.
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_oErro, loc_cArquivo

        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_cArquivo = FULLPATH(gc_4c_CaminhoReports + "SIGREPPD_" + ;
                    STRTRAN(DTOC(DATE()), "/", "") + "_" + ;
                    STRTRAN(TIME(), ":", "") + ".xls")

                IF THIS.ExecutarReportForm(THIS.ObterNomeFRX(.T.), "ASCII", loc_cArquivo)
                    MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Arquivos Email")
                    THIS.RegistrarAuditoria("EXPORTAR")
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_lErroExibido  = .T.
            MsgErro("Erro ao gerar o arquivo do relat" + CHR(243) + "rio:" + CHR(13) + ;
                    "Erro: " + loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Arquivos Email")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Chave do registro corrente de TmpRelat, usada pela
    * auditoria. A granularidade do relatorio eh OP + sequencia.
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave

        loc_cChave = ""
        IF USED(THIS.this_cCursorDados) AND !EOF(THIS.this_cCursorDados)
            loc_cChave = ALLTRIM(TmpRelat.Op) + "/" + ALLTRIM(TmpRelat.Sequencia)
        ENDIF

        RETURN loc_cChave
    ENDPROC

    *--------------------------------------------------------------------------
    * RegistrarAuditoria - Grava a emissao do relatorio em LogAuditoria.
    * Colunas conferidas no schema canonico: Tabela, Operacao, ChaveRegistro,
    * Usuario, DataHora, DadosAnteriores, DadosNovos, IP, Estacao.
    * DataHora usa GETDATE() - GETDATE() devolveria "NULL" e
    * a coluna eh NOT NULL.
    *--------------------------------------------------------------------------
    PROCEDURE RegistrarAuditoria(par_cOperacao)
        LOCAL loc_lSucesso, loc_oErro, loc_cSQL, loc_cDetalhe, loc_nLinhas

        loc_lSucesso = .F.
        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = ""
            ELSE
                loc_nLinhas = IIF(USED(THIS.this_cCursorDados), ;
                                  RECCOUNT(THIS.this_cCursorDados), 0)
                loc_cDetalhe = "Tipo=" + ALLTRIM(STR(THIS.this_nTipo, 2)) + ;
                               " Encerrada=" + IIF(THIS.this_lEncerrada, "S", "N") + ;
                               " FRX=" + ALLTRIM(THIS.this_cArquivoRelatorio) + ;
                               " Linhas=" + ALLTRIM(STR(loc_nLinhas, 10))

                loc_cSQL = "INSERT INTO LogAuditoria (Tabela, Operacao, ChaveRegistro, " + ;
                    "Usuario, DataHora, DadosNovos) VALUES (" + ;
                    EscaparSQL("SIGREPPD") + ", " + ;
                    EscaparSQL(LEFT(ALLTRIM(NVL(par_cOperacao, "")), 10)) + ", " + ;
                    EscaparSQL(LEFT(THIS.ObterChavePrimaria(), 100)) + ", " + ;
                    EscaparSQL(LEFT(IIF(TYPE("gc_4c_UsuarioLogado") = "C", ;
                        gc_4c_UsuarioLogado, "SISTEMA"), 50)) + ", GETDATE(), " + ;
                    EscaparSQL(loc_cDetalhe) + ")"

                IF SQLEXEC(gnConnHandle, loc_cSQL) >= 0
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            *-- Auditoria nunca impede a emissao do relatorio; registra a falha
            *   na mensagem do BO para diagnostico, sem modal por cima do report
            THIS.this_cMensagemErro = "Falha ao registrar auditoria: " + loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ContarOperacoesMarcadas - "Count to lnMarcado For Marca = 1" do legado.
    * COUNT precisa de SELECT antes (VFP9 nao tem clausula IN no COUNT).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ContarOperacoesMarcadas()
        LOCAL loc_nMarcado

        loc_nMarcado = 0
        IF USED(THIS.this_cCursorTipoOp)
            SELECT (THIS.this_cCursorTipoOp)
            COUNT TO loc_nMarcado FOR Marca = 1
        ENDIF

        RETURN loc_nMarcado
    ENDPROC

    *--------------------------------------------------------------------------
    * OperacaoMarcada - .T. quando a operacao existe na grade e esta marcada.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE OperacaoMarcada(par_cDopes)
        LOCAL loc_lMarcada

        loc_lMarcada = .F.
        IF USED(THIS.this_cCursorTipoOp)
            IF SEEK(par_cDopes, THIS.this_cCursorTipoOp, "Dopes")
                loc_lMarcada = (EVALUATE(THIS.this_cCursorTipoOp + ".Marca") = 1)
            ENDIF
        ENDIF

        RETURN loc_lMarcada
    ENDPROC

    *--------------------------------------------------------------------------
    * OperacaoBloqueada - Guard que o legado repete em todo Tratar*:
    *   If ( LnMarcado > 0 And Seek(Dopes,'CsOperacao','Dopes') And Marca = 0 )
    * Ou seja: havendo alguma operacao marcada, a linha so passa se a operacao
    * dela NAO estiver desmarcada na grade.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE OperacaoBloqueada(par_cDopes)
        LOCAL loc_lBloqueada

        loc_lBloqueada = .F.
        IF THIS.ContarOperacoesMarcadas() > 0 AND USED(THIS.this_cCursorTipoOp)
            IF SEEK(par_cDopes, THIS.this_cCursorTipoOp, "Dopes")
                loc_lBloqueada = (EVALUATE(THIS.this_cCursorTipoOp + ".Marca") = 0)
            ENDIF
        ENDIF

        RETURN loc_lBloqueada
    ENDPROC

    *--------------------------------------------------------------------------
    * GravarImagemProduto - Grava a foto do produto em SYS(2023) e preenche
    * TmpRelat.OrdImg, que eh o que o FRX le na expressao
    * Sys(2023)+backslash+alltrim(OrdImg)+'.Jpg'. Sem foto grava 'FBRANCOS',
    * exatamente como o legado (e o Print When do FRX exclui esse valor).
    *
    * O STRCONV(..., 14) decodifica base64 UMA vez - os prefixos data-URL sao
    * removidos antes. NAO decodificar de novo em nenhum outro ponto, senao o
    * JPEG binario eh tratado como base64 e sai corrompido
    * (feedback_strconv_double_decode_imagem).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE GravarImagemProduto(par_cCodProduto, par_mFigura)
        LOCAL loc_cCodigo, loc_cArquivo, loc_cFoto

        IF EMPTY(par_mFigura) OR ISNULL(par_mFigura)
            REPLACE OrdImg WITH "FBRANCOS" IN TmpRelat
        ELSE
            loc_cCodigo = STRTRAN(par_cCodProduto, "/", "")
            loc_cCodigo = STRTRAN(loc_cCodigo, " ", "")
            loc_cArquivo = ADDBS(SYS(2023)) + "F" + ALLTRIM(loc_cCodigo) + ".Jpg"
            REPLACE OrdImg WITH "F" + ALLTRIM(loc_cCodigo) IN TmpRelat

            loc_cFoto = STRTRAN(par_mFigura, "data:image/png;base64,", "")
            loc_cFoto = STRTRAN(loc_cFoto, "data:image/jpeg;base64,", "")
            loc_cFoto = STRTRAN(loc_cFoto, "data:image/jpg;base64,", "")
            =STRTOFILE(STRCONV(loc_cFoto, 14), loc_cArquivo)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarSQL - SQLEXEC com mensagem de erro no padrao do legado
    * ("Favor Reinicializar o Processo!!!" / "Falha na Conexao (<cursor>)").
    * Retorna o resultado do SQLEXEC: < 0 eh falha.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ExecutarSQL(par_cSQL, par_cCursor, par_cOrigem)
        LOCAL loc_nResultado

        loc_nResultado = SQLEXEC(gnConnHandle, par_cSQL, par_cCursor)

        IF loc_nResultado < 0
            THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! " + ;
                "(" + ALLTRIM(NVL(par_cOrigem, par_cCursor)) + ")" + CHR(13) + ;
                CapturarErroSQL()
            THIS.this_lErroExibido = .T.
            MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o")
        ENDIF

        RETURN loc_nResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * FecharCursor - Fecha o alias antes de reusar o nome num SQLEXEC.
    * O TABLEREVERT so eh chamado quando ha buffering de verdade: em cursor com
    * Buffering = 1 ele estoura erro 1586 (regra #52).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FecharCursor(par_cCursor)
        IF USED(par_cCursor)
            IF CURSORGETPROP("Buffering", par_cCursor) > 1
                TABLEREVERT(.T., par_cCursor)
            ENDIF
            USE IN (par_cCursor)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * EmModoHeadless - .T. em teste automatizado / validacao de UI, quando a
    * barra de progresso (que eh um Form) nao pode abrir.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE EmModoHeadless()
        LOCAL loc_lHeadless

        loc_lHeadless = .F.
        IF TYPE("gb_4c_ModoTeste") = "L"
            loc_lHeadless = gb_4c_ModoTeste
        ENDIF
        IF !loc_lHeadless AND TYPE("gb_4c_ValidandoUI") = "L"
            loc_lHeadless = gb_4c_ValidandoUI
        ENDIF

        RETURN loc_lHeadless
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCursores - Fecha os cursores de trabalho do BO. NAO fecha os
    * cursores das grades (this_cCursor*), que pertencem ao Form, nem o
    * TmpRelat/dbCabecalho enquanto o preview puder estar aberto.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCursores()
        LOCAL loc_nI
        LOCAL ARRAY loc_aCursores[18]

        loc_aCursores[1]  = "cursor_4c_OpPend"
        loc_aCursores[2]  = "cursor_4c_OpPend1"
        loc_aCursores[3]  = "cursor_4c_OpPend2"
        loc_aCursores[4]  = "cursor_4c_NopSel"
        loc_aCursores[5]  = "cursor_4c_Promocao"
        loc_aCursores[6]  = "cursor_4c_Mfas"
        loc_aCursores[7]  = "cursor_4c_PdMvf"
        loc_aCursores[8]  = "cursor_4c_OpPic"
        loc_aCursores[9]  = "cursor_4c_CdPro"
        loc_aCursores[10] = "cursor_4c_CdProC"
        loc_aCursores[11] = "cursor_4c_CdProCab"
        loc_aCursores[12] = "cursor_4c_Cliente"
        loc_aCursores[13] = "cursor_4c_MvCab"
        loc_aCursores[14] = "cursor_4c_Compo"
        loc_aCursores[15] = "cursor_4c_PrCpo"
        loc_aCursores[16] = "cursor_4c_Nensi"
        loc_aCursores[17] = "cursor_4c_ProFase"
        loc_aCursores[18] = "cursor_4c_Agregados"

        FOR loc_nI = 1 TO ALEN(loc_aCursores)
            THIS.FecharCursor(loc_aCursores[loc_nI])
        ENDFOR

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do BO e os arquivos de imagem temporarios.
    * O legado faz o mesmo no Unload do form (Delete File Sys(2023)\F*.Jpg).
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_cApagar, loc_oErro
        LOCAL ARRAY loc_aArquivosTmp[1]

        TRY
            THIS.LimparCursores()
            THIS.FecharCursor("cursor_4c_CdPam")
            THIS.FecharCursor("cursor_4c_CdPac")
            THIS.FecharCursor("cursor_4c_CdOpe")
            THIS.FecharCursor("cursor_4c_CdOpd")
            THIS.FecharCursor("cursor_4c_CdGcr")
            THIS.FecharCursor("cursor_4c_CdGrp")
            THIS.FecharCursor("cursor_4c_CdGpr")
            THIS.FecharCursor("cursor_4c_CdCli")
            THIS.FecharCursor("cursor_4c_CdCls")
            THIS.FecharCursor("cursor_4c_CdEmp")
            THIS.FecharCursor("cursor_4c_Totais1")
            THIS.FecharCursor("cursor_4c_Totais2")
            THIS.FecharCursor("cursor_4c_TipoMat")
            THIS.FecharCursor("cursor_4c_ResumoFunc")
            THIS.FecharCursor("cursor_4c_Foto")
            THIS.FecharCursor("cursor_4c_NeiCrav")
            THIS.FecharCursor("cursor_4c_TgOpsTodos")
            THIS.FecharCursor(THIS.this_cCursorDados)
            THIS.FecharCursor(THIS.this_cCursorCabecalho)

            SET SAFETY OFF
            loc_cApagar = ADDBS(SYS(2023)) + "F*.Jpg"
            IF ADIR(loc_aArquivosTmp, loc_cApagar) > 0
                DELETE FILE (loc_cApagar)
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        DODEFAULT()
    ENDPROC

ENDDEFINE
