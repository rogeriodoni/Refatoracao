*==============================================================================
* SigReLecBO.PRG
* Business Object da tela "Relacao por Encerramento" (SIGRELEC)
*
* Herda de: BusinessBase
* Origem:   SigReLec.SCX (form OPERACIONAL - herda de "form" generico, NAO de
*           frmcadastro: nao ha Page1=Lista / Page2=Dados, nao ha CRUD)
* FRX:      SigReLec.frx (reaproveitado do legado)
*
*------------------------------------------------------------------------------
* O QUE A TELA FAZ
*------------------------------------------------------------------------------
* O usuario digita uma ou mais OPERACOES de encerramento numa grade de duas
* colunas (Operacao / Numero) e manda Visualizar (video) ou Imprimir. O metodo
* "imprime" do legado monta, a partir dessas operacoes, a relacao das etiquetas
* de SigOpEtq, resolve grupo/conta de destino de cada etiqueta subindo por
* SigMvCab -> SigCdOpe -> SigCdCli e despeja tudo no cursor de saida, que eh o
* que o REPORT FORM consome.
*
* A tela tem DOIS modos, escolhidos pelo parametro _NotEncer recebido no Init:
*   this_lNotEncer = .F. -> "Relacao por Encerramento": usa as operacoes que o
*                           usuario digitou na grade (uma consulta por linha).
*   this_lNotEncer = .T. -> "Encerramentos nao Recebidos": a grade fica
*                           DESABILITADA e a consulta eh unica, cruzando
*                           SigOpEtq com SigCdOpd pelos grupos/contas de
*                           destino, filtrando Etiqs in (1,4).
*
*------------------------------------------------------------------------------
* GRAVACAO: esta tela NAO grava em tabela do SQL Server
*------------------------------------------------------------------------------
* Cada "Insert Into" do dump legado tem por destino CURSOR LOCAL (TmpBaixa e
* Cabecalho, ambos criados por Create Cursor no proprio dump); nao existe
* TABLEUPDATE nem .AddCursor(. O acesso remoto eh 100% de leitura (Select /
* CursorQuery). Por isso este BO nao sobrescreve Inserir() / Atualizar() /
* ExecutarExclusao(): o comportamento padrao herdado de BusinessBase ja eh o
* correto, e inventar INSERT/UPDATE aqui violaria a regra #22 (a lista de
* colunas vem do schema, nunca de adivinhacao).
*
*------------------------------------------------------------------------------
* CONTRATO DO FRX (sigrelec.frx/.frt - medido no binario em 2026-12-14)
*------------------------------------------------------------------------------
* Campos do corpo do relatorio sao NAO QUALIFICADOS (codbarra, cpros, qtde,
* nops, grupods, contads, descrds, dopes, numes, oper, num) e a quebra de grupo
* eh "oper+str(num,10)" - resolvem contra a AREA DE TRABALHO CORRENTE, logo o
* alias do cursor de dados eh livre desde que esteja SELECIONADO antes do
* REPORT FORM.
* Ja os dois campos do cabecalho sao QUALIFICADOS: "cabecalho.Titulo" e
* "cabecalho.SubTitulo" - o cursor de cabecalho TEM de se chamar literalmente
* "Cabecalho" (por isso this_cCursorCabecalho nao recebe prefixo cursor_4c_).
* O FRX tambem le as globais gcLogoRel / gcCabRel / gosistema.nomesistema, que
* config.prg ja publica.
*
*------------------------------------------------------------------------------
* CHAVES POSICIONAIS (regra #42 - o padding FAZ PARTE da chave)
*------------------------------------------------------------------------------
* A tela monta DUAS chaves concatenadas de larguras DIFERENTES, e confundi-las
* devolve zero linha em silencio:
*   SigOpEtq.empdopnums / SigMvCab.empdopnums  char(29) =
*       emps char(3) + dopes char(20) + STR(numes, 6)
*   SigCdNec.empdnps                           char(33) =
*       emps char(3) + dopps char(20) + STR(numps, 10)
* Por isso as larguras ficam em propriedades (this_nTam*) e a montagem usa
* PADR() explicito, nunca ALLTRIM nas partes interiores.
*==============================================================================

DEFINE CLASS SigReLecBO AS BusinessBase

    *==========================================================================
    * MODO DA TELA
    *==========================================================================

    *-- Parametro _NotEncer do Init legado (ThisForm.NotEncer). .F. = relacao
    *-- pelas operacoes digitadas na grade; .T. = encerramentos nao recebidos
    *-- (grade desabilitada, consulta unica cruzando SigOpEtq com SigCdOpd).
    this_lNotEncer = .F.

    *==========================================================================
    * EMPRESA (_Empr do legado -> go_4c_Sistema.cCodEmpresa)
    *==========================================================================

    *-- SigCdEmp.cemps char(3) - entra em toda chave posicional e no WHERE
    this_cEmpresa = ""

    *-- SigCdEmp.razas char(40) - vai para Cabecalho.NomeEmpresa
    this_cNomeEmpresa = ""

    *==========================================================================
    * ORDENACAO (Cmb_Ordem.Value - RowSourceType 1, lista fixa de 4 itens)
    *==========================================================================

    *-- lnOrdem = ThisForm.Cmb_Ordem.Value. 1 = Cod. Barra, 2 = Produto,
    *-- 3 = Cliente, 4 = Pedido. O legado nasce com Value = 1.
    this_nOrdem = 1

    *-- Lista EXATA do RowSource do legado (contrato do ComboBox Style = 2)
    this_cListaOrdem = ""

    *-- Expressoes de INDEX ON do Do Case de "imprime", transcritas literalmente
    *-- do legado. Todas gravam no MESMO tag (Tag Unica), uma por valor de
    *-- this_nOrdem. STR() com as larguras do cursor de saida.
    this_cIndiceOrdem1 = ""
    this_cIndiceOrdem2 = ""
    this_cIndiceOrdem3 = ""
    this_cIndiceOrdem4 = ""

    *-- Nome do tag usado pelas quatro expressoes acima (Tag Unica)
    this_cTagOrdem = ""

    *==========================================================================
    * SAIDA DO RELATORIO (parametro lnSaida de "imprime")
    *==========================================================================

    *-- Nome-base do FRX, sem path e sem extensao (Report Form SigReLec)
    this_cRelatorio = ""

    *-- lnSaida: 1 = Preview Noconsole (botao Video / Visualizar),
    *-- 2 = To Print Prompt Noconsole (botao Impressora)
    this_nSaidaVideo = 1
    this_nSaidaImpressora = 2

    *-- Valor de lnSaida da execucao corrente
    this_nSaida = 1

    *==========================================================================
    * TITULOS DO CABECALHO (Insert Into Cabecalho do fim de "imprime")
    *==========================================================================

    *-- Iif(ThisForm.NotEncer, 'Encerramentos nao Recebidos',
    *--                        'Relacao por Encerramento')
    this_cTituloEncerramento = ""
    this_cTituloNaoRecebidos = ""

    *-- Titulo efetivamente gravado em Cabecalho.Titulo, resolvido a partir de
    *-- this_lNotEncer
    this_cTituloRelatorio = ""

    *-- Cabecalho.SubTitulo - o legado grava string vazia
    this_cSubTituloRelatorio = ""

    *==========================================================================
    * CURSORES - GRADE E SAIDA
    *==========================================================================

    *-- TmpEnc do legado: Create Cursor TmpEnc (Dopps c(20), Numps n(10)),
    *-- RecordSource da GradeEncerra. Eh o cursor que o usuario digita.
    *-- No modo this_lNotEncer = .T. o legado REAPROVEITA este mesmo alias como
    *-- destino do Select remoto unico (SqlExecute(lcQuery, 'TmpEnc')), com
    *-- OUTRA estrutura - por isso quem popula tem de fechar/recriar o alias.
    this_cCursorGrade = ""

    *-- TmpBaixa do legado: cursor de saida consumido pelo REPORT FORM.
    *-- Create Cursor TmpBaixa (CodBarra n(8), CPros c(14), Dopes c(20),
    *--   Numes n(6), Qtde n(12,3), Nops n(10), Grupods c(10), Contads c(10),
    *--   Oper c(20), Num n(10), DescrDs c(50))
    this_cCursorDados = ""

    *-- Cabecalho do legado: Create Cursor Cabecalho (NomeEmpresa c(100),
    *-- Titulo c(100), SubTitulo c(100)). NOME LITERAL obrigatorio: o FRX
    *-- referencia cabecalho.Titulo / cabecalho.SubTitulo qualificados.
    this_cCursorCabecalho = ""

    *-- Tag do cursor da grade (Index on Dopps + Str(Numps, 10) Tag TmpEnc)
    this_cTagGrade = ""

    *-- Expressao do index acima, para quem precisar recriar o tag
    this_cIndiceGrade = ""

    *==========================================================================
    * CURSORES - REFERENCIA CARREGADA NO INIT LEGADO
    *==========================================================================

    *-- crSigCdPam: CursorQuery('SigCdPam', 'crSigCdPam', .f., .f.,
    *--   'GruReservs, ConReservs, MascNums, TransfEncs') - linha unica de
    *-- parametros do sistema
    this_cCursorParametros = ""

    *-- crSigCdOpd: CursorQuery('SigCdOpd', 'crSigCdOpd', .f., .f.,
    *--   'Dopps, NDopps, Etiqs') + Index On Dopps Tag Dopps
    *--                           + Index On NDopps Tag NDopps
    this_cCursorOperacoes = ""

    *-- Os dois tags de crSigCdOpd. O Valid da coluna Operacao alterna entre
    *-- eles: NDopps quando o usuario digita o codigo numerico de 12 posicoes,
    *-- Dopps quando digita o nome da operacao.
    this_cTagDopps = ""
    this_cTagNDopps = ""

    *==========================================================================
    * CURSORES - TRABALHO DO PROCESSAMENTO ("imprime")
    *==========================================================================

    *-- crSigOpEtq: etiquetas da operacao corrente (Select ... From SigOpEtq)
    this_cCursorEtiquetas = ""

    *-- crSigMvCab: CursorQuery('SigMvCab', 'crSigMvCab', 'EmpDopNums', pEdn,
    *--   'Dopes, GrupoOs, ContaOs, GrupoDs, ContaDs')
    this_cCursorMovimento = ""

    *-- crSigCdOpe: CursorQuery('SigCdOpe', 'crSigCdOpe', 'Dopes', ...,
    *--   'Globalizas, Servicos') - decide se usa origem ou destino
    this_cCursorTipoOperacao = ""

    *-- crSigCdCli: CursorQuery('SigCdCli', 'crSigCdCli', 'IClis', _Conta,
    *--   'GruProds, ConProds, RClis') - redireciona grupo/conta de produto e
    *-- devolve a razao social
    this_cCursorContas = ""

    *-- crSigCdNec: CursorQuery('SigCdNec', 'crSigCdNec', 'EmpDNps', pEdn,
    *--   'Dopps') - prova que a operacao de encerramento existe
    this_cCursorNecessidade = ""

    *-- crSigCdEmp: CursorQuery('SigCdEmp', 'crSigCdEmp', 'Cemps', _Empr,
    *--   'Razas') - razao social para o cabecalho
    this_cCursorEmpresa = ""

    *-- TmpOpp do legado: Select * From crSigCdOpd Where Etiqs In (1,4)
    *--   Into Cursor TmpOpp + Index On Dopps Tag Dopps. Universo do picker
    *-- aberto pelo Valid da coluna Operacao quando o codigo nao casa.
    this_cCursorBuscaOperacao = ""

    *==========================================================================
    * PARAMETROS DO SISTEMA (linha unica de SigCdPam)
    *==========================================================================

    *-- SigCdPam.grureservs char(10) - quando preenchido, SOBRESCREVE o grupo
    *-- resolvido pelo movimento
    this_cGruReservs = ""

    *-- SigCdPam.conreservs char(10) - idem para a conta
    this_cConReservs = ""

    *-- SigCdPam.mascnums numeric(1,0) - mascara de numeracao (fGerMascara)
    this_nMascNums = 0

    *-- SigCdPam.transfencs char(20) - operacao de transferencia de
    *-- encerramento
    this_cTransfEncs = ""

    *==========================================================================
    * LINHA CORRENTE DA GRADE (TmpEnc)
    *==========================================================================

    *-- TmpEnc.Dopps c(20) - operacao digitada
    this_cDopps = ""

    *-- TmpEnc.Numps n(10) - numero do encerramento digitado
    this_nNumps = 0

    *==========================================================================
    * VALIDACAO DA COLUNA OPERACAO (Valid de GradeEncerra.Column1.Text1)
    *==========================================================================

    *-- _Oper = Left(Alltrim(This.Value), 2) - as duas primeiras posicoes do
    *-- que foi digitado; sendo ambas digito E o texto tendo 12 posicoes, o
    *-- usuario digitou o codigo numerico (busca por NDopps)
    this_cOperDigitada = ""

    *-- _Chave do legado: o valor levado ao SEEK em crSigCdOpd (o _Oper quando
    *-- a busca eh por NDopps, o texto inteiro quando eh por Dopps)
    this_cChaveBusca = ""

    *-- _Numes do legado: Val(Right(Alltrim(This.Value), 10)) no caminho
    *-- numerico, 0 no caminho por nome
    this_nNumeroDigitado = 0

    *-- Len(Alltrim(This.Value)) que caracteriza o codigo numerico completo
    this_nTamanhoCodigoCompleto = 12

    *-- Quantidade de posicoes iniciais que formam _Oper
    this_nTamanhoPrefixoOperacao = 2

    *-- Quantidade de posicoes finais que formam _Numes
    this_nTamanhoSufixoNumero = 10

    *-- Qual das duas ordens de crSigCdOpd o legado selecionou para o SEEK
    *-- ("Set Order to NDopps" = .T. / "Set Order to Dopps" = .F.).
    *-- Property PROPRIA, e nao "this_nNumeroDigitado <> 0": codigo de 12
    *-- posicoes terminado em dez zeros escolhe a ordem NDopps com _Numes = 0,
    *-- e derivar o modo do numero trocaria a coluna do SEEK nesse caso.
    this_lBuscaPorNumero = .F.

    *==========================================================================
    * OPERACAO DE ENCERRAMENTO (crSigCdOpd)
    *==========================================================================

    *-- SigCdOpd.dopps char(20)
    this_cDoppsOperacao = ""

    *-- SigCdOpd.ndopps numeric(3,0) - codigo numerico da operacao
    this_nNDopps = 0

    *-- SigCdOpd.etiqs numeric(1,0) - so 1 e 4 geram etiqueta
    *-- (!InList(crSigCdOpd.Etiqs,1,4) recusa a operacao)
    this_nEtiqs = 0

    *-- Os dois valores aceitos por InList(Etiqs, 1, 4)
    this_nEtiqValidaA = 1
    this_nEtiqValidaB = 4

    *-- SigCdOpd.grudests char(10) / SigCdOpd.condests char(10) - usados no
    *-- JOIN do modo "Encerramentos nao Recebidos"
    this_cGruDests = ""
    this_cConDests = ""

    *==========================================================================
    * LINHA DE ETIQUETA (crSigOpEtq / SigOpEtq)
    *==========================================================================

    *-- SigOpEtq.emps char(3)
    this_cEmpsEtiqueta = ""

    *-- SigOpEtq.dopeos char(20) - operacao de origem da etiqueta
    this_cDopeOs = ""

    *-- SigOpEtq.numeos numeric(6,0) - numero da operacao de origem
    this_nNumeOs = 0

    *-- SigOpEtq.cbars numeric(14,0) - codigo de barras
    this_nCBars = 0

    *-- SigOpEtq.cpros char(14) - produto
    this_cCPros = ""

    *-- SigOpEtq.qtds numeric(9,3) - quantidade
    this_nQtds = 0

    *-- SigOpEtq.nops numeric(10,0) - numero do pedido (o FRX o quebra em
    *-- pedido e item por divisao/modulo de 10000)
    this_nNops = 0

    *-- SigOpEtq.dopes char(20) / SigOpEtq.numes numeric(6,0)
    this_cDopes = ""
    this_nNumes = 0

    *-- SigOpEtq.grupos char(10) / SigOpEtq.contas char(10) - usados no JOIN
    *-- do modo "Encerramentos nao Recebidos"
    this_cGruposEtiqueta = ""
    this_cContasEtiqueta = ""

    *-- SigOpEtq.empdopnums char(29) - chave alternativa do WHERE
    this_cEmpDopNums = ""

    *==========================================================================
    * RESOLUCAO DE GRUPO / CONTA DE DESTINO
    * (_Grupo e _Conta do legado, apos a cascata SigMvCab -> SigCdOpe ->
    *  SigCdPam -> SigCdCli)
    *==========================================================================

    *-- SigMvCab.dopes char(20) - operacao do movimento, chave do SigCdOpe
    this_cDopeMovimento = ""

    *-- SigMvCab.grupoos / contaos char(10) - grupo e conta de ORIGEM
    this_cGrupoOs = ""
    this_cContaOs = ""

    *-- SigMvCab.grupods / contads char(10) - grupo e conta de DESTINO
    this_cGrupoDs = ""
    this_cContaDs = ""

    *-- SigCdOpe.globalizas / servicos numeric(1,0). Valendo 1 em qualquer um
    *-- dos dois, o legado usa a ORIGEM; caso contrario usa o DESTINO.
    this_nGlobalizas = 0
    this_nServicos = 0

    *-- SigCdCli.gruprods / conprods char(10) - quando preenchidos,
    *-- SOBRESCREVEM grupo e conta
    this_cGruProds = ""
    this_cConProds = ""

    *-- SigCdCli.rclis char(50) - razao social que vai para TmpBaixa.DescrDs
    this_cRazaoConta = ""

    *-- _Grupo e _Conta finais, ja com as tres camadas de sobreposicao
    *-- aplicadas (movimento -> parametros -> conta de produto)
    this_cGrupoResolvido = ""
    this_cContaResolvido = ""

    *==========================================================================
    * LARGURAS DAS CHAVES POSICIONAIS (regra #42)
    *==========================================================================

    *-- Partes: emps char(3), dopes/dopps char(20)
    this_nTamEmps = 3
    this_nTamDopes = 20

    *-- STR(numes, 6) na chave de 29 e STR(numps, 10) na chave de 33
    this_nTamNumes = 6
    this_nTamNumps = 10

    *-- Totais conferidos contra o schema: SigOpEtq.empdopnums char(29),
    *-- SigMvCab.empdopnums char(29), SigCdNec.empdnps char(33)
    this_nTamEmpDopNums = 29
    this_nTamEmpDNps = 33

    *==========================================================================
    * CONTADORES E FLAGS DE ESTADO
    *==========================================================================

    *-- Linhas validas na grade (Delete All For Empty(Dopps) Or Empty(Numps)
    *-- seguido de Go Top / If Eof() do legado)
    this_nOperacoesInformadas = 0

    *-- Linhas geradas no cursor de saida
    this_nTotalEtiquetas = 0

    *-- .T. quando o processamento produziu ao menos uma linha de saida
    *-- (Select TmpBaixa / Go Top / If Eof() do legado)
    this_lDadosValidos = .F.

    *-- .T. quando o cursor de saida ja foi montado nesta execucao
    this_lProcessado = .F.

    *==========================================================================
    * INIT
    *
    * Nao ha carga de dados aqui: Init de BO que devolve .F. destrui o objeto
    * e faz o Form abortar o proprio Init, entao este metodo so atribui
    * propriedades - o que nao depende de conexao nem de cursor.
    *
    * this_cTabela recebe SigOpEtq porque eh dela que sai o conteudo do
    * relatorio; this_cCampoChave recebe cbars, a PRIMARY KEY real da tabela
    * (sigopetq_cbars). Nenhum dos dois eh usado para gravar: esta tela nao
    * escreve no SQL Server (ver cabecalho).
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado, loc_oErro
        loc_lResultado = .F.

        TRY
            DODEFAULT()

            *-- Tabela de origem do relatorio e sua chave primaria real
            THIS.this_cTabela     = "SigOpEtq"
            THIS.this_cCampoChave = "cbars"

            *-- Modo: o Form sobrescreve com o parametro _NotEncer recebido
            THIS.this_lNotEncer = .F.

            *-- Empresa corrente (_Empr do legado)
            THIS.this_cEmpresa     = ""
            THIS.this_cNomeEmpresa = ""

            IF TYPE("go_4c_Sistema") = "O" AND !ISNULL(go_4c_Sistema)
                THIS.this_cEmpresa = ALLTRIM(go_4c_Sistema.cCodEmpresa)
            ENDIF

            *-- Ordenacao: lista EXATA do RowSource do Cmb_Ordem legado e
            *-- Value = 1 de nascenca
            THIS.this_nOrdem     = 1
            THIS.this_cListaOrdem = "C" + CHR(243) + "d. Barra,Produto,Cliente,Pedido"

            *-- Expressoes de INDEX ON transcritas do Do Case de "imprime".
            *-- Todas gravam no mesmo tag (Tag Unica).
            THIS.this_cTagOrdem     = "Unica"
            THIS.this_cIndiceOrdem1 = "Oper + STR(Num, 10) + STR(CodBarra, 8)"
            THIS.this_cIndiceOrdem2 = "Oper + STR(Num, 10) + CPros"
            THIS.this_cIndiceOrdem3 = "Oper + STR(Num, 10) + Grupods + Contads"
            THIS.this_cIndiceOrdem4 = "Oper + STR(Num, 10) + Dopes + STR(Numes, 6)"

            *-- Relatorio: nome-base do FRX, sem path e sem extensao
            THIS.this_cRelatorio        = "SigReLec"
            THIS.this_nSaidaVideo       = 1
            THIS.this_nSaidaImpressora  = 2
            THIS.this_nSaida            = THIS.this_nSaidaVideo

            *-- Titulos do Insert Into Cabecalho
            THIS.this_cTituloEncerramento = "Rela" + CHR(231) + CHR(227) + "o por Encerramento"
            THIS.this_cTituloNaoRecebidos = "Encerramentos n" + CHR(227) + "o Recebidos"
            THIS.this_cTituloRelatorio    = THIS.this_cTituloEncerramento
            THIS.this_cSubTituloRelatorio = ""

            *-- Cursores da grade e da saida. "Cabecalho" eh NOME LITERAL
            *-- exigido pelo FRX (cabecalho.Titulo / cabecalho.SubTitulo).
            THIS.this_cCursorGrade     = "cursor_4c_Enc"
            THIS.this_cCursorDados     = "cursor_4c_Baixa"
            THIS.this_cCursorCabecalho = "Cabecalho"
            THIS.this_cTagGrade        = "TagEnc"
            THIS.this_cIndiceGrade     = "Dopps + STR(Numps, 10)"

            *-- Cursores de referencia do Init legado
            THIS.this_cCursorParametros = "cursor_4c_SigCdPam"
            THIS.this_cCursorOperacoes  = "cursor_4c_SigCdOpd"
            THIS.this_cTagDopps         = "Dopps"
            THIS.this_cTagNDopps        = "NDopps"

            *-- Cursores de trabalho do processamento
            THIS.this_cCursorEtiquetas     = "cursor_4c_SigOpEtq"
            THIS.this_cCursorMovimento     = "cursor_4c_SigMvCab"
            THIS.this_cCursorTipoOperacao  = "cursor_4c_SigCdOpe"
            THIS.this_cCursorContas        = "cursor_4c_SigCdCli"
            THIS.this_cCursorNecessidade   = "cursor_4c_SigCdNec"
            THIS.this_cCursorEmpresa       = "cursor_4c_SigCdEmp"
            THIS.this_cCursorBuscaOperacao = "cursor_4c_BuscaOpd"

            *-- Parametros do sistema: vazios ate a carga de SigCdPam
            THIS.this_cGruReservs  = ""
            THIS.this_cConReservs  = ""
            THIS.this_nMascNums    = 0
            THIS.this_cTransfEncs  = ""

            *-- Linha corrente da grade
            THIS.this_cDopps = ""
            THIS.this_nNumps = 0

            *-- Validacao da coluna Operacao
            THIS.this_cOperDigitada           = ""
            THIS.this_cChaveBusca             = ""
            THIS.this_nNumeroDigitado         = 0
            THIS.this_nTamanhoCodigoCompleto  = 12
            THIS.this_nTamanhoPrefixoOperacao = 2
            THIS.this_nTamanhoSufixoNumero    = 10
            THIS.this_lBuscaPorNumero         = .F.

            *-- Operacao de encerramento (crSigCdOpd)
            THIS.this_cDoppsOperacao = ""
            THIS.this_nNDopps        = 0
            THIS.this_nEtiqs         = 0
            THIS.this_nEtiqValidaA   = 1
            THIS.this_nEtiqValidaB   = 4
            THIS.this_cGruDests      = ""
            THIS.this_cConDests      = ""

            *-- Linha de etiqueta (SigOpEtq)
            THIS.this_cEmpsEtiqueta   = ""
            THIS.this_cDopeOs         = ""
            THIS.this_nNumeOs         = 0
            THIS.this_nCBars          = 0
            THIS.this_cCPros          = ""
            THIS.this_nQtds           = 0
            THIS.this_nNops           = 0
            THIS.this_cDopes          = ""
            THIS.this_nNumes          = 0
            THIS.this_cGruposEtiqueta = ""
            THIS.this_cContasEtiqueta = ""
            THIS.this_cEmpDopNums     = ""

            *-- Resolucao de grupo / conta de destino
            THIS.this_cDopeMovimento  = ""
            THIS.this_cGrupoOs        = ""
            THIS.this_cContaOs        = ""
            THIS.this_cGrupoDs        = ""
            THIS.this_cContaDs        = ""
            THIS.this_nGlobalizas     = 0
            THIS.this_nServicos       = 0
            THIS.this_cGruProds       = ""
            THIS.this_cConProds       = ""
            THIS.this_cRazaoConta     = ""
            THIS.this_cGrupoResolvido = ""
            THIS.this_cContaResolvido = ""

            *-- Larguras das chaves posicionais, conferidas contra o schema
            THIS.this_nTamEmps        = 3
            THIS.this_nTamDopes       = 20
            THIS.this_nTamNumes       = 6
            THIS.this_nTamNumps       = 10
            THIS.this_nTamEmpDopNums  = 29
            THIS.this_nTamEmpDNps     = 33

            *-- Contadores e flags
            THIS.this_nOperacoesInformadas = 0
            THIS.this_nTotalEtiquetas      = 0
            THIS.this_lDadosValidos        = .F.
            THIS.this_lProcessado          = .F.

            loc_lResultado = .T.

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "SigReLecBO.Init")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * MONTAREMPDNPS
    *
    * Chave do legado: "pEdn = _Empr + crSigCdOpd.Dopps + Str(_Numes, 10)",
    * usada nos DOIS Valid da grade como chave de SigCdNec.
    *
    * Emps char(3) + Dopps char(20) + STR(Numps, 10) = 33, exatamente a largura
    * de SigCdNec.empdnps char(33). A chave eh POSICIONAL: o padding FAZ PARTE
    * dela (CLAUDE.md #42). ALLTRIM nas partes encurta a chave, o SELECT devolve
    * ZERO linha em silencio e a tela acusa "Operacao Nao Cadastrada" para
    * operacao que existe - por isso PADR explicito, NUNCA ALLTRIM.
    *
    * As larguras vem das properties this_nTamEmps/this_nTamDopes/
    * this_nTamNumps, conferidas contra o schema no Init.
    *==========================================================================
    PROTECTED PROCEDURE MontarEmpDNps(par_cEmps, par_cDopps, par_nNumps)
        LOCAL loc_cEmps, loc_cDopps, loc_nNumps

        loc_cEmps  = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, "")
        loc_cDopps = IIF(VARTYPE(par_cDopps) = "C", par_cDopps, "")
        loc_nNumps = IIF(VARTYPE(par_nNumps) = "N", par_nNumps, 0)

        RETURN PADR(loc_cEmps, THIS.this_nTamEmps) + ;
               PADR(loc_cDopps, THIS.this_nTamDopes) + ;
               STR(loc_nNumps, THIS.this_nTamNumps)
    ENDPROC

    *==========================================================================
    * CONSULTARREGISTRO
    *
    * Equivalente ao "ThisForm.poDataMgr.CursorQuery(tabela, alias, campoChave,
    * valor, campos)" do legado: SELECT <campos> FROM <tabela> WHERE <condicao>
    * INTO <alias>.
    *
    * Fecha o alias anterior ANTES do SQLEXEC: reconsultar por cima de alias
    * aberto com buffer sujo estoura "Table buffer contains uncommitted
    * changes". O fechamento eh SO "USE IN" - TABLEREVERT sem buffering dispara
    * o erro 1586 (CLAUDE.md #52), e USE IN fecha o alias mesmo com buffer
    * sujo, entao o TABLEREVERT nunca foi necessario aqui.
    *
    * Devolve .T. apenas quando a consulta teve sucesso E trouxe ao menos 1
    * linha - eh o equivalente ao "If Eof()" que cerca cada CursorQuery no
    * legado.
    *
    * Handle invalido dispara EXCECAO no SQLEXEC (nao devolve -1), por isso o
    * guard vem ANTES da chamada. Os IF ficam ANINHADOS porque VFP9 nao faz
    * short-circuit em AND.
    *==========================================================================
    PROTECTED PROCEDURE ConsultarRegistro(par_cTabela, par_cAlias, par_cWhere, par_cCampos)
        LOCAL loc_cSQL, loc_nResultado, loc_cCampos, loc_lSucesso

        loc_lSucesso = .F.

        IF TYPE("gnConnHandle") = "N"
            IF gnConnHandle > 0
                IF USED(par_cAlias)
                    USE IN (par_cAlias)
                ENDIF

                loc_cCampos = IIF(VARTYPE(par_cCampos) = "C" AND !EMPTY(par_cCampos), ;
                    par_cCampos, "*")

                loc_cSQL = "SELECT " + loc_cCampos + ;
                           " FROM " + par_cTabela + ;
                           " WHERE " + par_cWhere

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cAlias)

                IF loc_nResultado < 0
                    THIS.this_cMensagemErro = "Erro ao consultar " + par_cTabela + ;
                        CHR(13) + CapturarErroSQL()
                ELSE
                    IF USED(par_cAlias)
                        loc_lSucesso = (RECCOUNT(par_cAlias) > 0)
                    ENDIF
                ENDIF
            ELSE
                THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados " + ;
                    "indispon" + CHR(237) + "vel."
            ENDIF
        ELSE
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados " + ;
                "indispon" + CHR(237) + "vel."
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CARREGARPARAMETROS
    *
    * Legado, no Init:
    *   ThisForm.poDataMgr.CursorQuery('SigCdPam', 'crSigCdPam', .f., .f.,
    *       'GruReservs, ConReservs, MascNums, TransfEncs')
    *
    * SigCdPam eh tabela de LINHA UNICA (parametros do sistema), por isso o
    * WHERE eh "1 = 1" - o legado tambem consulta sem filtro nenhum.
    *
    * Os quatro campos sao os que a tela usa: GruReservs/ConReservs sobrescrevem
    * o grupo/conta resolvidos pelo movimento, MascNums formata o numero da
    * ordem e TransfEncs eh a operacao substituta quando Etiqs <> 1.
    *
    * Falha aqui NAO impede a tela de abrir: o legado segue em frente e confere
    * cada consulta no ponto de uso.
    *==========================================================================
    PROCEDURE CarregarParametros()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF THIS.ConsultarRegistro("SigCdPam", THIS.this_cCursorParametros, "1 = 1", ;
                    "grureservs, conreservs, mascnums, transfencs")

                SELECT (THIS.this_cCursorParametros)
                GO TOP

                THIS.this_cGruReservs = TratarNulo(grureservs, "")
                THIS.this_cConReservs = TratarNulo(conreservs, "")
                THIS.this_nMascNums   = TratarNulo(mascnums, 0)
                THIS.this_cTransfEncs = TratarNulo(transfencs, "")

                loc_lSucesso = .T.
            ELSE
                IF EMPTY(THIS.this_cMensagemErro)
                    THIS.this_cMensagemErro = "Configura" + CHR(231) + CHR(227) + "o de " + ;
                        "Par" + CHR(226) + "metros do Sistema N" + CHR(227) + "o Encontrado!!!"
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CarregarParametros")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * INTERPRETARVALORDIGITADO
    *
    * Cabecalho do Column1.Text1.Valid legado, que decide a FORMA de busca
    * pelas duas primeiras posicoes do que foi digitado:
    *
    *   _Oper = Left(Alltrim(This.Value), 2)
    *   If IsDigit(Left(_Oper,1)) And IsDigit(Right(_Oper,1)) And Len(..) = 12
    *       Set Order to NDopps / _Chave = _Oper
    *       _Numes = Val(Right(Alltrim(This.Value), 10))
    *   Else
    *       Set Order to Dopps  / _Chave = This.Value / _Numes = 0
    *   EndIf
    *
    * Ou seja: 12 posicoes comecando por DOIS digitos sao lidas como
    * <ndopps de 2 digitos> + <numps de 10 digitos>; qualquer outra coisa eh o
    * proprio Dopps. O estado fica em this_cOperDigitada / this_cChaveBusca /
    * this_nNumeroDigitado / this_lBuscaPorNumero, que CarregarOperacao consome
    * logo em seguida.
    *
    * A ORDEM dos tres testes eh a do legado e nao eh indiferente: ISDIGIT de
    * string vazia devolve .F., entao valor curto cai no ramo Dopps sem erro.
    *==========================================================================
    PROCEDURE InterpretarValorDigitado(par_cValor)
        LOCAL loc_cValor, loc_cOper

        loc_cValor = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), "")
        loc_cOper  = LEFT(loc_cValor, THIS.this_nTamanhoPrefixoOperacao)

        THIS.this_cOperDigitada = loc_cOper

        IF LEN(loc_cValor) = THIS.this_nTamanhoCodigoCompleto AND ;
           ISDIGIT(LEFT(loc_cOper, 1)) AND ISDIGIT(RIGHT(loc_cOper, 1))

            THIS.this_lBuscaPorNumero  = .T.
            THIS.this_cChaveBusca      = loc_cOper
            THIS.this_nNumeroDigitado  = VAL(RIGHT(loc_cValor, THIS.this_nTamanhoSufixoNumero))
        ELSE
            THIS.this_lBuscaPorNumero  = .F.
            THIS.this_cChaveBusca      = loc_cValor
            THIS.this_nNumeroDigitado  = 0
        ENDIF

        RETURN THIS.this_lBuscaPorNumero
    ENDPROC

    *==========================================================================
    * CARREGAROPERACAO
    *
    * Equivalente ao "Seek(_Chave)" sobre crSigCdOpd do Column1.Text1.Valid,
    * nas DUAS ordens que o legado alterna:
    *
    *   Set Order to NDopps -> procura pelo numero da operacao (ndopps)
    *   Set Order to Dopps  -> procura pelo codigo da operacao  (dopps)
    *
    * No legado os dois SEEK correm sobre o crSigCdOpd inteiro, trazido pelo
    * Init com CursorQuery('SigCdOpd','crSigCdOpd', .f., .f., 'Dopps, NDopps,
    * Etiqs') SEM filtro - SigCdOpd eh catalogo GLOBAL e nao tem coluna de
    * empresa, por isso aqui tambem nao entra filtro de empresa.
    *
    * O ramo NDopps consulta por NUMERO: ndopps eh numeric(3,0) no schema e o
    * que o legado le das duas primeiras posicoes eh justamente esse numero -
    * por isso o valor entra como VAL(), unica forma com tipo correto contra a
    * coluna numerica.
    *
    * Devolve .T. quando ACHOU (e carregou this_cDoppsOperacao / this_nNDopps /
    * this_nEtiqs). A checagem de Etiqs NAO entra aqui: no legado ela eh o
    * segundo termo do mesmo IF ("Or !InList(crSigCdOpd.Etiqs,1,4)") e quem
    * decide o que fazer com cada um dos dois eh o fluxo da tela - ver
    * OperacaoValidaParaEtiqueta.
    *==========================================================================
    PROCEDURE CarregarOperacao(par_cValor)
        LOCAL loc_lSucesso, loc_oErro, loc_cWhere, loc_cAlias

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorOperacoes

        TRY
            THIS.InterpretarValorDigitado(par_cValor)

            *-- Estado da operacao resolvida: zerado a cada tentativa, para que
            *-- uma busca que falha nao deixe para tras o codigo da anterior
            THIS.this_cDoppsOperacao = ""
            THIS.this_nNDopps        = 0
            THIS.this_nEtiqs         = 0

            *-- Mensagem zerada junto: sem isto, uma busca que apenas NAO ACHA
            *-- (ConsultarRegistro devolve .F. sem erro de SQL, logo sem gravar
            *-- mensagem) deixaria o chamador exibindo a mensagem da tentativa
            *-- ANTERIOR, ou um dialogo EM BRANCO na primeira vez.
            THIS.this_cMensagemErro = ""

            IF EMPTY(THIS.this_cChaveBusca)
                THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o Inv" + ;
                    CHR(225) + "lida!!!"
            ELSE
                IF THIS.this_lBuscaPorNumero
                    loc_cWhere = "ndopps = " + ;
                        FormatarNumeroSQL(VAL(THIS.this_cChaveBusca), 0)
                ELSE
                    loc_cWhere = "RTRIM(dopps) = " + ;
                        EscaparSQL(RTRIM(THIS.this_cChaveBusca))
                ENDIF

                IF THIS.ConsultarRegistro("SigCdOpd", loc_cAlias, loc_cWhere, ;
                        "dopps, ndopps, etiqs")

                    SELECT (loc_cAlias)
                    GO TOP

                    THIS.this_cDoppsOperacao = TratarNulo(dopps, "")
                    THIS.this_nNDopps        = TratarNulo(ndopps, 0)
                    THIS.this_nEtiqs         = TratarNulo(etiqs, 0)

                    loc_lSucesso = .T.
                ENDIF
            ENDIF

            *-- NAO ACHOU e nao houve falha de SQL (ConsultarRegistro so grava
            *-- mensagem quando o SQLEXEC erra): a mensagem eh a do legado. Se o
            *-- ConsultarRegistro JA gravou algo, aquilo eh falha REAL de
            *-- conexao/consulta e PREVALECE - trocar por "Operacao Invalida"
            *-- esconderia problema de infraestrutura atras de erro de digitacao.
            IF !loc_lSucesso AND EMPTY(THIS.this_cMensagemErro)
                THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o Inv" + ;
                    CHR(225) + "lida!!!"
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CarregarOperacao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * OPERACAOVALIDAPARAETIQUETA
    *
    * Segundo termo do IF do Column1.Text1.Valid legado:
    *
    *   If Not Seek(_Chave) Or !InList(crSigCdOpd.Etiqs,1,4)
    *
    * Metodo proprio porque os DOIS termos levam ao MESMO desvio (abrir o
    * browse ou recusar), mas significam coisas diferentes: o primeiro eh
    * "codigo nao existe", este eh "existe mas nao emite etiqueta".
    *
    * Etiqs eh numeric(1,0) no schema, logo chega SEMPRE numerico - a
    * comparacao eh com 1 e 4, nunca com .T. Os dois valores aceitos estao nas
    * properties this_nEtiqValidaA/B, transcritas do InList do legado.
    *==========================================================================
    PROCEDURE OperacaoValidaParaEtiqueta()
        LOCAL loc_lValido

        loc_lValido = INLIST(THIS.this_nEtiqs, THIS.this_nEtiqValidaA, THIS.this_nEtiqValidaB)

        IF !loc_lValido
            THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o Inv" + ;
                CHR(225) + "lida!!!"
        ENDIF

        RETURN loc_lValido
    ENDPROC

    *==========================================================================
    * CARREGARLISTABUSCAOPERACAO
    *
    * Popula o cursor que alimenta o browse de selecao do legado:
    *
    *   Select * From crSigCdOpd Where Etiqs In (1,4) Into Cursor TmpOpp
    *   Select TmpOpp
    *   Index On Dopps Tag Dopps
    *   loBrowse = CreateObject('fwBuscaSel', 'TmpOpp', 'Dopps', This.Value,
    *                           'Cadastro de Operacoes')
    *   loBrowse.AddColuna('Dopps', '', 'Operacao', .t., 'Dopps')
    *
    * O FILTRO "Etiqs In (1,4)" EH REGRA DO LEGADO e nao se mexe: o universo do
    * picker eh so o das operacoes que emitem etiqueta. Por isso ele entra nos
    * DOIS caminhos abaixo (prefixo e lista completa) - o fallback amplia o
    * alcance do que foi digitado, nunca o filtro de negocio.
    *
    * O fwBuscaSel do legado navega o TmpOpp JA carregado e posiciona pelo
    * valor digitado; aqui isso vira prefixo no SQL, com fallback para a lista
    * completa quando o prefixo nao casa nada - assim o usuario nunca ve o
    * picker vazio (CLAUDE.md #50).
    *
    * ORDER BY dopps reproduz o "Index On Dopps Tag Dopps".
    *==========================================================================
    PROCEDURE CarregarListaBuscaOperacao(par_cFiltro)
        LOCAL loc_lSucesso, loc_oErro, loc_cFiltro, loc_cAlias, loc_cWhere, loc_cEtiqs

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorBuscaOperacao
        loc_cFiltro  = IIF(VARTYPE(par_cFiltro) = "C", ALLTRIM(par_cFiltro), "")

        TRY
            *-- "Where Etiqs In (1,4)" do legado
            loc_cEtiqs = "etiqs IN (" + ;
                FormatarNumeroSQL(THIS.this_nEtiqValidaA, 0) + ", " + ;
                FormatarNumeroSQL(THIS.this_nEtiqValidaB, 0) + ")"

            IF !EMPTY(loc_cFiltro)
                loc_cWhere = loc_cEtiqs + " AND dopps LIKE " + ;
                    EscaparSQL(RTRIM(loc_cFiltro) + "%")

                loc_lSucesso = THIS.ConsultarRegistro("SigCdOpd", loc_cAlias, ;
                    loc_cWhere + " ORDER BY dopps", "dopps, ndopps, etiqs")
            ENDIF

            IF !loc_lSucesso
                loc_lSucesso = THIS.ConsultarRegistro("SigCdOpd", loc_cAlias, ;
                    loc_cEtiqs + " ORDER BY dopps", "dopps, ndopps, etiqs")
            ENDIF

            IF loc_lSucesso
                SELECT (loc_cAlias)
                GO TOP
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em CarregarListaBuscaOperacao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CARREGARNECESSIDADE
    *
    * Equivalente ao que as DUAS colunas da grade executam, seguido do
    * "If Eof()":
    *
    *   pEdn = _Empr + crSigCdOpd.Dopps + Str(_Numes, 10)
    *   ThisForm.poDataMgr.CursorQuery('SigCdNec','crSigCdNec','EmpDNps',pEdn,'Dopps')
    *   Select crSigCdNec
    *   If Eof('crSigCdNec')
    *       =Messagebox('Operacao Nao Cadastrada!!!', 32, '')
    *       Return 0
    *   EndIf
    *
    * Devolve .F. com a mensagem "Operacao Nao Cadastrada!!!" quando a ordem de
    * producao nao existe para a empresa corrente. A lista de campos eh a do
    * legado ('Dopps'): esta consulta so PROVA existencia, nao alimenta tela.
    *==========================================================================
    PROCEDURE CarregarNecessidade(par_cDopps, par_nNumps)
        LOCAL loc_lSucesso, loc_oErro, loc_cChave, loc_cAlias

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorNecessidade

        TRY
            loc_cChave = THIS.MontarEmpDNps(THIS.this_cEmpresa, par_cDopps, par_nNumps)

            IF THIS.ConsultarRegistro("SigCdNec", loc_cAlias, ;
                    "empdnps = " + EscaparSQL(loc_cChave), "dopps")

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o N" + ;
                    CHR(227) + "o Cadastrada!!!"
            ENDIF
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em CarregarNecessidade")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * OPERACAOJADIGITADA
    *
    * "Operacao Ja Digitada!!!" do legado. Nas duas colunas ele procura a
    * duplicata pelo TAG do proprio cursor da grade, IGNORANDO a linha corrente:
    *
    *   Set Order to TmpEnc
    *   =Seek(crSigCdOpd.Dopps + Str(_Numes, 10))
    *   If (Recno() = lnRecno)
    *       Skip
    *   EndIf
    *   If (Dopps = crSigCdOpd.Dopps) And (Numps = _Numes)
    *       ... duplicada ...
    *
    * Aqui a varredura eh um SCAN FOR em vez de SEEK + SKIP: o efeito eh o
    * mesmo (achar OUTRA linha com o mesmo par) e nao depende da ordem ativa,
    * que esta tela deixa em ordem FISICA de proposito ("Set Order To" sem tag
    * no Load, para a linha do Append Blank ficar no fim).
    *
    * O RECNO corrente eh REPOSTO ao final, inclusive quando o SCAN terminou em
    * EOF: este metodo roda DENTRO do Valid da celula, e deixar o ponteiro em
    * outra linha faria o valor digitado ser gravado na linha errada.
    *==========================================================================
    PROCEDURE OperacaoJaDigitada(par_cDopps, par_nNumps, par_nRecnoAtual)
        LOCAL loc_lAchou, loc_cAlias, loc_cDopps, loc_nNumps
        LOCAL loc_nRecnoOrigem, loc_nRecnoIgnorar

        loc_lAchou = .F.
        loc_cAlias = THIS.this_cCursorGrade
        loc_cDopps = IIF(VARTYPE(par_cDopps) = "C", RTRIM(par_cDopps), "")
        loc_nNumps = IIF(VARTYPE(par_nNumps) = "N", par_nNumps, 0)

        IF USED(loc_cAlias) AND !EMPTY(loc_cDopps)
            SELECT (loc_cAlias)
            loc_nRecnoOrigem  = RECNO()
            loc_nRecnoIgnorar = IIF(VARTYPE(par_nRecnoAtual) = "N", ;
                par_nRecnoAtual, loc_nRecnoOrigem)

            SCAN FOR RTRIM(Dopps) == loc_cDopps AND Numps = loc_nNumps
                IF RECNO() != loc_nRecnoIgnorar
                    loc_lAchou = .T.
                    EXIT
                ENDIF
            ENDSCAN

            IF BETWEEN(loc_nRecnoOrigem, 1, RECCOUNT(loc_cAlias))
                GO (loc_nRecnoOrigem) IN (loc_cAlias)
            ENDIF
        ENDIF

        IF loc_lAchou
            THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o J" + ;
                CHR(225) + " Digitada!!!"
        ENDIF

        RETURN loc_lAchou
    ENDPROC

    *==========================================================================
    * GRAVAROPERACAONAGRADE
    *
    * Equivalente ao "Replace Dopps With crSigCdOpd.Dopps, Numps With _Numes
    * In TmpEnc" do Column1.Text1.Valid. Grava na linha indicada (default: a
    * corrente) e REPOE o RECNO de origem, pelo mesmo motivo do
    * OperacaoJaDigitada.
    *
    * O Dopps entra com PADR ate this_nTamDopes porque a coluna da grade eh
    * C(20) e eh ela que forma a chave EmpDNps consultada em seguida - chave
    * posicional, padding obrigatorio (CLAUDE.md #42).
    *==========================================================================
    PROCEDURE GravarOperacaoNaGrade(par_cDopps, par_nNumps, par_nRecno)
        LOCAL loc_lSucesso, loc_cAlias, loc_cDopps, loc_nNumps
        LOCAL loc_nRecnoOrigem, loc_nRecnoAlvo

        loc_lSucesso = .F.
        loc_cAlias   = THIS.this_cCursorGrade
        loc_cDopps   = PADR(IIF(VARTYPE(par_cDopps) = "C", par_cDopps, ""), THIS.this_nTamDopes)
        loc_nNumps   = IIF(VARTYPE(par_nNumps) = "N", par_nNumps, 0)

        IF USED(loc_cAlias)
            SELECT (loc_cAlias)
            loc_nRecnoOrigem = RECNO()
            loc_nRecnoAlvo   = IIF(VARTYPE(par_nRecno) = "N", par_nRecno, loc_nRecnoOrigem)

            IF BETWEEN(loc_nRecnoAlvo, 1, RECCOUNT(loc_cAlias))
                GO (loc_nRecnoAlvo) IN (loc_cAlias)

                REPLACE Dopps WITH loc_cDopps, ;
                        Numps WITH loc_nNumps ;
                    IN (loc_cAlias)

                THIS.this_cDopps = RTRIM(loc_cDopps)
                THIS.this_nNumps = loc_nNumps

                IF BETWEEN(loc_nRecnoOrigem, 1, RECCOUNT(loc_cAlias))
                    GO (loc_nRecnoOrigem) IN (loc_cAlias)
                ENDIF

                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * LIMPAROPERACAODAGRADE
    *
    * Equivalente ao "Replace Dopps With ' ', Numps With 0 In TmpEnc" que o
    * legado executa nas DUAS colunas logo apos "Operacao Ja Digitada".
    *==========================================================================
    PROCEDURE LimparOperacaoDaGrade(par_nRecno)
        RETURN THIS.GravarOperacaoNaGrade("", 0, par_nRecno)
    ENDPROC

    *==========================================================================
    * MONTAREMPDOPNUMS
    *
    * Chave do legado usada no processamento (metodo "imprime"), nas DUAS
    * formas em que ele a monta:
    *
    *   lcEdn = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 6)   && ramo digitado
    *   pEdn  = <emps> + <dopeos>    + Str(<numeos>,     6)   && por etiqueta
    *
    * Emps char(3) + Dopes char(20) + STR(Numes, 6) = 29, exatamente a largura
    * de SigOpEtq.empdopnums char(29) e de SigMvCab.empdopnums char(29).
    *
    * A chave eh POSICIONAL: o padding FAZ PARTE dela (CLAUDE.md #42). ALLTRIM
    * nas partes a encurta, o SELECT devolve ZERO linha EM SILENCIO - sem erro,
    * sem log - e o relatorio sai vazio com a tabela de origem cheia. Por isso
    * PADR explicito nas duas primeiras partes, NUNCA ALLTRIM.
    *
    * IRMAO de MontarEmpDNps, que serve a OUTRA chave: SigCdNec.empdnps eh
    * char(33) porque ali o numero vai com STR(..., 10). Os dois nao se
    * substituem - trocar um pelo outro devolve zero linha do mesmo jeito.
    *==========================================================================
    PROTECTED PROCEDURE MontarEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cEmps, loc_cDopes, loc_nNumes

        loc_cEmps  = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, "")
        loc_cDopes = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, "")
        loc_nNumes = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, 0)

        RETURN PADR(loc_cEmps, THIS.this_nTamEmps) + ;
               PADR(loc_cDopes, THIS.this_nTamDopes) + ;
               STR(loc_nNumes, THIS.this_nTamNumes)
    ENDPROC

    *==========================================================================
    * RESOLVERGRUPOCONTA
    *
    * Porte LITERAL do nucleo de "imprime": dada UMA etiqueta (empresa + ordem
    * de origem), descobre o GRUPO e a CONTA de destino que vao para a linha do
    * relatorio, mais a RAZAO SOCIAL da conta. O bloco eh IDENTICO nos dois
    * ramos do legado, por isso vira metodo unico.
    *
    * A cadeia tem QUATRO passos, nesta ordem (nenhum eh opcional):
    *
    *   1. SigMvCab pela chave EmpDopNums -> Dopes / GrupoOs / ContaOs /
    *      GrupoDs / ContaDs
    *   2. SigCdOpe pelo Dopes do movimento -> Globalizas / Servicos. Operacao
    *      GLOBALIZADA ou de SERVICO usa o par de ORIGEM (OS); as demais usam o
    *      par de DESTINO (DS).
    *   3. GruReservs / ConReservs de SigCdPam SOBRESCREVEM o que veio do
    *      movimento - quando preenchidos.
    *   4. SigCdCli pela conta resolvida -> GruProds / ConProds, que
    *      SOBRESCREVEM de novo, e RClis (a razao). Havendo ConProds, a razao eh
    *      relida PELA CONTA DE PRODUCAO.
    *
    * A ORDEM dos passos 3 e 4 eh a do legado e NAO eh indiferente: o 4 decide
    * em cima do resultado do 3, entao inverter os dois muda a conta gravada.
    *
    * Consulta que nao acha nada NAO eh erro aqui, e reproduzir isso eh
    * deliberado: no legado o CursorQuery deixa o cursor VAZIO e a leitura
    * seguinte devolve 0 / string vazia, o que cai no ramo DS (passo 2) e nao
    * sobrescreve nada (passo 4). Os defaults abaixo produzem exatamente esse
    * comportamento - por isso o metodo devolve .T. mesmo sem casar, e so o
    * chamador decide o que fazer com uma linha sem grupo/conta.
    *
    * Globalizas e Servicos sao numeric(1,0) no schema, logo chegam SEMPRE
    * numericos: a comparacao eh com 1, nunca com .T. (CLAUDE.md #13).
    *
    * ConProds eh capturado em LOCAL antes da releitura da razao porque o
    * legado tambem o le ANTES ("If Not Empty(crSigCdCli.ConProds)") e porque a
    * segunda consulta traz SO RClis - ler ConProds do cursor depois dela
    * estouraria "Variable CONPRODS is not found".
    *==========================================================================
    PROCEDURE ResolverGrupoConta(par_cEmps, par_cDopeOs, par_nNumeOs)
        LOCAL loc_lSucesso, loc_oErro, loc_cAlias
        LOCAL loc_cGrupo, loc_cConta, loc_cGruProds, loc_cConProds

        loc_lSucesso = .F.

        TRY
            *-- Estado zerado a cada etiqueta: sem isto, uma consulta que nao
            *-- casa deixaria para tras o grupo/conta da etiqueta ANTERIOR e a
            *-- linha sairia atribuida ao cliente errado, sem erro nenhum.
            THIS.this_cDopeMovimento  = ""
            THIS.this_cGrupoOs        = ""
            THIS.this_cContaOs        = ""
            THIS.this_cGrupoDs        = ""
            THIS.this_cContaDs        = ""
            THIS.this_nGlobalizas     = 0
            THIS.this_nServicos       = 0
            THIS.this_cGruProds       = ""
            THIS.this_cConProds       = ""
            THIS.this_cRazaoConta     = ""
            THIS.this_cGrupoResolvido = ""
            THIS.this_cContaResolvido = ""

            THIS.this_cEmpDopNums = THIS.MontarEmpDopNums(par_cEmps, par_cDopeOs, par_nNumeOs)

            *-- PASSO 1: cabecalho do movimento, pela chave posicional
            loc_cAlias = THIS.this_cCursorMovimento

            IF THIS.ConsultarRegistro("SigMvCab", loc_cAlias, ;
                    "empdopnums = " + EscaparSQL(THIS.this_cEmpDopNums), ;
                    "dopes, grupoos, contaos, grupods, contads")

                SELECT (loc_cAlias)
                GO TOP

                THIS.this_cDopeMovimento = TratarNulo(dopes, "")
                THIS.this_cGrupoOs       = TratarNulo(grupoos, "")
                THIS.this_cContaOs       = TratarNulo(contaos, "")
                THIS.this_cGrupoDs       = TratarNulo(grupods, "")
                THIS.this_cContaDs       = TratarNulo(contads, "")
            ENDIF

            *-- PASSO 2: tipo da operacao do movimento
            loc_cAlias = THIS.this_cCursorTipoOperacao

            IF !EMPTY(THIS.this_cDopeMovimento)
                IF THIS.ConsultarRegistro("SigCdOpe", loc_cAlias, ;
                        "RTRIM(dopes) = " + EscaparSQL(RTRIM(THIS.this_cDopeMovimento)), ;
                        "globalizas, servicos")

                    SELECT (loc_cAlias)
                    GO TOP

                    THIS.this_nGlobalizas = TratarNulo(globalizas, 0)
                    THIS.this_nServicos   = TratarNulo(servicos, 0)
                ENDIF
            ENDIF

            IF THIS.this_nGlobalizas = 1 OR THIS.this_nServicos = 1
                loc_cGrupo = THIS.this_cGrupoOs
                loc_cConta = THIS.this_cContaOs
            ELSE
                loc_cGrupo = THIS.this_cGrupoDs
                loc_cConta = THIS.this_cContaDs
            ENDIF

            *-- PASSO 3: grupo/conta de RESERVA dos parametros do sistema
            IF !EMPTY(THIS.this_cGruReservs)
                loc_cGrupo = THIS.this_cGruReservs
            ENDIF

            IF !EMPTY(THIS.this_cConReservs)
                loc_cConta = THIS.this_cConReservs
            ENDIF

            *-- PASSO 4: conta de PRODUCAO e razao social
            loc_cAlias    = THIS.this_cCursorContas
            loc_cGruProds = ""
            loc_cConProds = ""

            IF !EMPTY(loc_cConta)
                IF THIS.ConsultarRegistro("SigCdCli", loc_cAlias, ;
                        "RTRIM(iclis) = " + EscaparSQL(RTRIM(loc_cConta)), ;
                        "gruprods, conprods, rclis")

                    SELECT (loc_cAlias)
                    GO TOP

                    loc_cGruProds         = TratarNulo(gruprods, "")
                    loc_cConProds         = TratarNulo(conprods, "")
                    THIS.this_cRazaoConta = TratarNulo(rclis, "")
                ENDIF
            ENDIF

            THIS.this_cGruProds = loc_cGruProds
            THIS.this_cConProds = loc_cConProds

            IF !EMPTY(loc_cGruProds)
                loc_cGrupo = loc_cGruProds
            ENDIF

            IF !EMPTY(loc_cConProds)
                loc_cConta = loc_cConProds

                *-- Razao relida PELA conta de producao (ver cabecalho)
                IF THIS.ConsultarRegistro("SigCdCli", loc_cAlias, ;
                        "RTRIM(iclis) = " + EscaparSQL(RTRIM(loc_cConProds)), ;
                        "rclis")

                    SELECT (loc_cAlias)
                    GO TOP

                    THIS.this_cRazaoConta = TratarNulo(rclis, "")
                ENDIF
            ENDIF

            THIS.this_cGrupoResolvido = loc_cGrupo
            THIS.this_cContaResolvido = loc_cConta

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em ResolverGrupoConta")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * GRAVARLINHABAIXA
    *
    * O "Insert Into TmpBaixa (...) Values (...)" do legado, que aparece
    * IDENTICO nos dois ramos de "imprime" - so mudam as origens dos valores.
    *
    * A lista de colunas e a ORDEM sao as do legado, e tem de bater com o
    * CREATE CURSOR que o Form monta: o FRX consome este cursor por campos NAO
    * QUALIFICADOS (codbarra, cpros, grupods, contads, oper, num, dopes, numes,
    * qtde, nops, descrds), entao renomear qualquer um deles quebra o relatorio
    * em silencio - o FRX eh contrato.
    *
    * Grupods/Contads recebem o grupo e a conta RESOLVIDOS (ver
    * ResolverGrupoConta), nao os do movimento: os nomes das colunas do cursor
    * coincidirem com os de SigMvCab eh heranca do legado, nao vinculo.
    *
    * LEFT() em cada coluna CHAR pela largura do CURSOR, que eh quem manda:
    * Oper eh C(20) para Dopps char(20), Grupods/Contads sao C(10) para colunas
    * char(10) e DescrDs eh C(50) para rclis char(50). O VFP truncaria sozinho;
    * explicitar deixa registrado que a largura foi conferida no schema.
    *==========================================================================
    PROTECTED PROCEDURE GravarLinhaBaixa(par_nCodBarra, par_cCPros, par_cDopes, ;
            par_nNumes, par_nQtde, par_nNops, par_cOper, par_nNum)

        LOCAL loc_cDados
        loc_cDados = THIS.this_cCursorDados

        INSERT INTO (loc_cDados) ;
            (CodBarra, CPros, Dopes, Numes, Qtde, Nops, Grupods, Contads, Oper, Num, DescrDs) ;
            VALUES ( ;
                par_nCodBarra, ;
                LEFT(par_cCPros, 14), ;
                LEFT(par_cDopes, 20), ;
                par_nNumes, ;
                par_nQtde, ;
                par_nNops, ;
                LEFT(THIS.this_cGrupoResolvido, 10), ;
                LEFT(THIS.this_cContaResolvido, 10), ;
                LEFT(par_cOper, 20), ;
                par_nNum, ;
                LEFT(THIS.this_cRazaoConta, 50))

        THIS.this_nTotalEtiquetas = THIS.this_nTotalEtiquetas + 1

        RETURN .T.
    ENDPROC

    *==========================================================================
    * PROCESSARDIGITADAS
    *
    * Ramo "If Not ThisForm.NotEncer" de "imprime": percorre as operacoes que o
    * usuario DIGITOU na grade e, para cada uma, busca as etiquetas em
    * SigOpEtq.
    *
    * O WHERE eh transcrito literalmente, com o OR e tudo:
    *
    *   Where (Emps = ? And Dopes = ? And Numes = ?) Or EmpDopNums = ?
    *
    * As duas metades do OR NAO sao redundantes: a primeira acha a etiqueta pela
    * TRINCA de colunas, a segunda pela chave POSICIONAL concatenada - e no
    * acervo ha registro gravado por um caminho e nao pelo outro. Descartar
    * qualquer uma delas faz o relatorio perder linhas em silencio.
    *
    * Dopes eh char(20) e Numes eh numeric(6,0): a comparacao de texto vai por
    * RTRIM nos dois lados (char no SQL Server ja compara com blank-padding, mas
    * o RTRIM deixa a intencao explicita) e a chave posicional vai PADR, via
    * MontarEmpDopNums (CLAUDE.md #42).
    *
    * Oper/Num da linha do relatorio sao a OPERACAO DIGITADA (Dopps/Numps da
    * grade), NAO a ordem da etiqueta - eh o agrupamento que o FRX usa
    * ("oper+str(num,10)").
    *
    * O RECNO da grade eh guardado e reposto em volta do SCAN interno: trocar de
    * area de trabalho e voltar NAO restaura o ponteiro, e sem a reposicao o
    * SCAN externo pularia linhas digitadas.
    *==========================================================================
    PROTECTED PROCEDURE ProcessarDigitadas()
        LOCAL loc_cGrade, loc_cEtq, loc_cWhere, loc_cChave
        LOCAL loc_cDopps, loc_nNumps, loc_nRecno, loc_lSucesso

        loc_lSucesso = .T.
        loc_cGrade   = THIS.this_cCursorGrade
        loc_cEtq     = THIS.this_cCursorEtiquetas

        SELECT (loc_cGrade)
        GO TOP

        SCAN
            loc_cDopps = TratarNulo(EVALUATE(loc_cGrade + ".Dopps"), "")
            loc_nNumps = TratarNulo(EVALUATE(loc_cGrade + ".Numps"), 0)

            IF EMPTY(loc_cDopps) OR loc_nNumps = 0
                LOOP
            ENDIF

            THIS.this_nOperacoesInformadas = THIS.this_nOperacoesInformadas + 1

            loc_cChave = THIS.MontarEmpDopNums(THIS.this_cEmpresa, loc_cDopps, loc_nNumps)

            loc_cWhere = "(RTRIM(emps) = " + EscaparSQL(RTRIM(THIS.this_cEmpresa)) + ;
                         " AND RTRIM(dopes) = " + EscaparSQL(RTRIM(loc_cDopps)) + ;
                         " AND numes = " + FormatarNumeroSQL(loc_nNumps, 0) + ")" + ;
                         " OR empdopnums = " + EscaparSQL(loc_cChave)

            IF !THIS.ConsultarRegistro("SigOpEtq", loc_cEtq, loc_cWhere, ;
                    "emps, dopeos, numeos, cbars, cpros, qtds, nops")

                *-- Falha REAL de conexao/consulta aborta o processo inteiro, e eh
                *-- a UNICA coisa que aborta: ConsultarRegistro so grava mensagem
                *-- quando o SQLEXEC erra, entao "nao achou etiqueta" (mensagem
                *-- vazia) apenas pula a operacao, como no legado.
                IF !EMPTY(THIS.this_cMensagemErro)
                    loc_lSucesso = .F.
                    EXIT
                ENDIF

                LOOP
            ENDIF

            loc_nRecno = RECNO(loc_cGrade)

            SELECT (loc_cEtq)
            GO TOP

            SCAN
                IF THIS.ResolverGrupoConta( ;
                        TratarNulo(EVALUATE(loc_cEtq + ".emps"), ""), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".dopeos"), ""), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".numeos"), 0))

                    THIS.GravarLinhaBaixa( ;
                        TratarNulo(EVALUATE(loc_cEtq + ".cbars"), 0), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".cpros"), ""), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".dopeos"), ""), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".numeos"), 0), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".qtds"), 0), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".nops"), 0), ;
                        loc_cDopps, ;
                        loc_nNumps)
                ENDIF
            ENDSCAN

            SELECT (loc_cGrade)

            IF BETWEEN(loc_nRecno, 1, RECCOUNT(loc_cGrade))
                GO (loc_nRecno) IN (loc_cGrade)
            ENDIF
        ENDSCAN

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * PROCESSARNAORECEBIDOS
    *
    * Ramo "Else" de "imprime" (modo this_lNotEncer, "Encerramentos nao
    * Recebidos"): UMA consulta unica traz todas as etiquetas cuja operacao de
    * destino ainda nao foi recebida, e o SCAN resolve grupo/conta de cada uma.
    *
    *   Select a.Emps, a.DopeOs, a.NumeOs, a.CBars, a.Cpros, a.Qtds, a.Nops,
    *          a.Dopes, a.Numes
    *     From SigOpEtq a, SigCdOpd b
    *    Where a.Dopes = b.Dopps And a.Grupos = b.GruDests And
    *          a.Contas = b.ConDests And b.Etiqs in (1,4)
    *
    * O JOIN vai pelas TRES colunas (operacao + grupo + conta de destino) e o
    * "Etiqs in (1,4)" eh REGRA DE NEGOCIO - so entram operacoes que emitem
    * etiqueta. Nenhum dos quatro termos se descarta.
    *
    * NAO CLOBBER DO ALIAS DA GRADE: o legado joga este SELECT em cima do
    * proprio TmpEnc (ali a grade esta desabilitada e o conteudo dela nao serve
    * mais para nada). Aqui o destino eh o cursor de trabalho de etiquetas, por
    * um motivo mecanico: SQLEXEC sobre o alias que eh RecordSource de um Grid
    * FECHA e RECRIA o alias, o ColumnCount cai para zero e a grade vira um
    * retangulo branco pelo resto da vida do form - sem erro e sem log. Para o
    * usuario o resultado eh o mesmo, porque neste modo a grade so exibe.
    *
    * Oper/Num aqui sao Dopes/Numes da PROPRIA etiqueta (a operacao de
    * encerramento ainda nao recebida), nao a ordem de origem - diferente do
    * outro ramo, e eh assim no legado.
    *
    * SQLEXEC proprio em vez de ConsultarRegistro porque este SELECT tem FROM
    * com DUAS tabelas e alias, forma que o helper (montado para
    * "FROM <tabela> WHERE <cond>") nao cobre.
    *==========================================================================
    PROTECTED PROCEDURE ProcessarNaoRecebidos()
        LOCAL loc_cEtq, loc_cSQL, loc_nResultado, loc_lSucesso

        loc_lSucesso = .F.
        loc_cEtq     = THIS.this_cCursorEtiquetas

        loc_cSQL = "SELECT a.emps, a.dopeos, a.numeos, a.cbars, a.cpros," + ;
                   " a.qtds, a.nops, a.dopes, a.numes" + ;
                   " FROM SigOpEtq a, SigCdOpd b" + ;
                   " WHERE a.dopes = b.dopps" + ;
                   " AND a.grupos = b.grudests" + ;
                   " AND a.contas = b.condests" + ;
                   " AND b.etiqs IN (" + ;
                       FormatarNumeroSQL(THIS.this_nEtiqValidaA, 0) + ", " + ;
                       FormatarNumeroSQL(THIS.this_nEtiqValidaB, 0) + ")"

        IF USED(loc_cEtq)
            USE IN (loc_cEtq)
        ENDIF

        *-- Handle invalido dispara EXCECAO no SQLEXEC (nao devolve -1), por isso
        *-- o guard vem ANTES da chamada; os IF ficam aninhados porque VFP9 nao
        *-- faz short-circuit em AND.
        IF TYPE("gnConnHandle") = "N"
            IF gnConnHandle > 0
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cEtq)

                IF loc_nResultado < 0
                    THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!!" + ;
                        CHR(13) + CapturarErroSQL()
                ELSE
                    loc_lSucesso = .T.
                ENDIF
            ELSE
                THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados " + ;
                    "indispon" + CHR(237) + "vel."
            ENDIF
        ELSE
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados " + ;
                "indispon" + CHR(237) + "vel."
        ENDIF

        IF loc_lSucesso AND USED(loc_cEtq)
            SELECT (loc_cEtq)
            GO TOP

            SCAN
                THIS.this_nOperacoesInformadas = THIS.this_nOperacoesInformadas + 1

                IF THIS.ResolverGrupoConta( ;
                        TratarNulo(EVALUATE(loc_cEtq + ".emps"), ""), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".dopeos"), ""), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".numeos"), 0))

                    THIS.GravarLinhaBaixa( ;
                        TratarNulo(EVALUATE(loc_cEtq + ".cbars"), 0), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".cpros"), ""), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".dopeos"), ""), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".numeos"), 0), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".qtds"), 0), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".nops"), 0), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".dopes"), ""), ;
                        TratarNulo(EVALUATE(loc_cEtq + ".numes"), 0))
                ENDIF
            ENDSCAN
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * PROCESSARENCERRAMENTOS
    *
    * FUNIL unico de montagem do cursor de saida do relatorio - o corpo do
    * metodo "imprime" legado, menos o que eh da TELA (painel Aguarde, foco,
    * mensagens e o proprio Report Form, que ficam no Form).
    *
    * SET DELETED ON, e SEM restaurar: o Form usa DataSession = 2, e sessao
    * privada nasce com os SETs no DEFAULT do VFP - medido, DELETED = OFF -
    * enquanto o config.prg liga DELETED na sessao 1 (que eh o estado que o
    * legado tinha via fConfigGeral). Sem isto o "DELETE ALL" abaixo apenas
    * MARCA as linhas: elas continuam sendo visitadas pelo SCAN e pelo EOF(), e
    * o relatorio sai com o conteudo da execucao ANTERIOR somado ao da atual -
    * sem erro nenhum. Nao restaurar eh proposital: o REPORT FORM roda DEPOIS
    * deste metodo, e devolver DELETED para OFF reexporia justamente as linhas
    * recem-apagadas.
    *
    * O cursor de saida eh LIMPO no inicio ("Select TmpBaixa / Delete All"),
    * nunca recriado: ele eh a fonte do relatorio e a estrutura dele eh contrato
    * com o FRX.
    *
    * Devolve .F. apenas em falha REAL (conexao/consulta). Zero etiqueta NAO eh
    * falha - eh o "Nenhuma Etiqueta Selecionada Nesta Operacao!!!" que o Form
    * avisa depois, consultando TemDadosParaRelatorio().
    *==========================================================================
    PROCEDURE ProcessarEncerramentos()
        LOCAL loc_lSucesso, loc_oErro, loc_cDados

        loc_lSucesso = .F.

        SET DELETED ON

        TRY
            THIS.this_cMensagemErro        = ""
            THIS.this_lProcessado          = .F.
            THIS.this_nOperacoesInformadas = 0
            THIS.this_nTotalEtiquetas      = 0

            loc_cDados = THIS.this_cCursorDados

            IF !USED(loc_cDados)
                THIS.this_cMensagemErro = "Cursor de sa" + CHR(237) + "da do relat" + ;
                    CHR(243) + "rio indispon" + CHR(237) + "vel."
            ELSE
                *-- "Select TmpBaixa / Delete All"
                SELECT (loc_cDados)
                DELETE ALL

                IF THIS.this_lNotEncer
                    loc_lSucesso = THIS.ProcessarNaoRecebidos()
                ELSE
                    loc_lSucesso = THIS.ProcessarDigitadas()
                ENDIF

                IF loc_lSucesso
                    *-- "Go Top" do legado, para que o relatorio comece na
                    *-- primeira linha e o EOF() do chamador valha
                    SELECT (loc_cDados)
                    GO TOP

                    THIS.this_lProcessado = .T.
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em ProcessarEncerramentos")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * TEMDADOSPARARELATORIO
    *
    * O "Select TmpBaixa / Go Top / If Eof()" que o legado faz ANTES de aplicar
    * a ordenacao e chamar o Report Form.
    *
    * Metodo proprio, e PUBLIC, porque eh a pergunta que separa "processou e nao
    * achou nada" (aviso ao usuario, nada de relatorio) de "processou e achou"
    * (segue para o relatorio) - e o Form nao deve inspecionar cursor do BO.
    *
    * RECCOUNT NAO serve aqui: ele conta registro EXCLUIDO, e este cursor acabou
    * de levar um DELETE ALL. A pergunta eh feita por EOF() depois do GO TOP,
    * com DELETED ON - exatamente como no legado.
    *==========================================================================
    PROCEDURE TemDadosParaRelatorio()
        LOCAL loc_lTem, loc_cDados

        loc_lTem   = .F.
        loc_cDados = THIS.this_cCursorDados

        IF USED(loc_cDados)
            SELECT (loc_cDados)
            GO TOP
            loc_lTem = !EOF(loc_cDados)
        ENDIF

        RETURN loc_lTem
    ENDPROC

    *==========================================================================
    * MONTARCABECALHO
    *
    * Porte literal do bloco de cabecalho de "imprime":
    *
    *   Create Cursor Cabecalho (NomeEmpresa c(100), Titulo c(100),
    *                            SubTitulo c(100))
    *   ThisForm.poDataMgr.CursorQuery('SigCdEmp','crSigCdEmp','Cemps',_Empr,
    *                                  'Razas')
    *   Insert Into Cabecalho (NomeEmpresa, Titulo, SubTitulo)
    *               Values (crSigCdEmp.Razas,
    *                       Iif(ThisForm.NotEncer, 'Encerramentos nao
    *                       Recebidos', 'Relacao por Encerramento'), '')
    *
    * O ALIAS "Cabecalho" eh NOME LITERAL e NAO pode ser renomeado: o FRX
    * referencia "cabecalho.Titulo" e "cabecalho.SubTitulo" QUALIFICADOS pelo
    * alias (os demais campos ele le da area corrente, sem qualificar). Por isso
    * this_cCursorCabecalho nasce com esse valor no Init - trocar o nome faz o
    * relatorio estourar "Alias 'CABECALHO' is not found".
    *
    * SigCdEmp usa cemps / razas, COM o C e sem deduzir pelo prefixo: medido no
    * schema canonico, a coluna de empresa NAO segue o prefixo da tabela
    * (CLAUDE.md #48) - SigOpEtq e SigMvCab usam "cemps", SigCdEmp usa "cemps".
    *
    * Falha ao achar a empresa NAO aborta: o legado tambem insere a linha com o
    * nome vazio, e o nome da empresa eh so rotulo do relatorio.
    *==========================================================================
    PROCEDURE MontarCabecalho()
        LOCAL loc_lSucesso, loc_oErro, loc_cCab, loc_cAlias, loc_cNome

        loc_lSucesso = .F.

        TRY
            loc_cCab   = THIS.this_cCursorCabecalho
            loc_cAlias = THIS.this_cCursorEmpresa
            loc_cNome  = ""

            IF THIS.ConsultarRegistro("SigCdEmp", loc_cAlias, ;
                    "RTRIM(cemps) = " + EscaparSQL(RTRIM(THIS.this_cEmpresa)), ;
                    "razas")

                SELECT (loc_cAlias)
                GO TOP

                loc_cNome = TratarNulo(razas, "")
            ENDIF

            THIS.this_cNomeEmpresa = loc_cNome

            *-- Titulo pelo MODO, igual ao Iif do legado
            THIS.this_cTituloRelatorio = IIF(THIS.this_lNotEncer, ;
                THIS.this_cTituloNaoRecebidos, THIS.this_cTituloEncerramento)

            IF USED(loc_cCab)
                USE IN (loc_cCab)
            ENDIF

            CREATE CURSOR (loc_cCab) ( ;
                NomeEmpresa C(100), ;
                Titulo      C(100), ;
                SubTitulo   C(100))

            INSERT INTO (loc_cCab) (NomeEmpresa, Titulo, SubTitulo) ;
                VALUES ( ;
                    LEFT(THIS.this_cNomeEmpresa, 100), ;
                    LEFT(THIS.this_cTituloRelatorio, 100), ;
                    LEFT(THIS.this_cSubTituloRelatorio, 100))

            SELECT (loc_cCab)
            GO TOP

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em MontarCabecalho")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * APLICARORDENACAO
    *
    * O "Do Case" de "imprime", que indexa o cursor de saida conforme a escolha
    * do combo de ordenacao:
    *
    *   Case 1: Index On Oper + Str(Num,10) + Str(CodBarra,8)        Tag Unica
    *   Case 2: Index On Oper + Str(Num,10) + CPros                  Tag Unica
    *   Case 3: Index On Oper + Str(Num,10) + Grupods + Contads      Tag Unica
    *   Case 4: Index On Oper + Str(Num,10) + Dopes + Str(Numes,6)   Tag Unica
    *
    * As quatro expressoes vivem nas properties this_cIndiceOrdem1..4, fixadas
    * no Init a partir do dump; aqui so se escolhe qual aplicar.
    *
    * SEM OTHERWISE, de proposito: o Do Case do legado tem quatro Case e nenhum
    * default, entao valor fora de 1..4 NAO indexa nada e o relatorio sai na
    * ordem FISICA do cursor. Inventar um fallback produziria uma ordenacao que
    * o legado nao produz. (Com o combo em Style = 2 o usuario so consegue
    * escolher 1..4 de qualquer forma.)
    *
    * Os quatro gravam no MESMO tag ("Unica"), tambem como no legado: reindexar
    * substitui o anterior em vez de acumular tag morto.
    *
    * O "Go Top" que fecha o metodo eh o do legado e eh obrigatorio - sem ele o
    * relatorio comecaria do registro corrente, que depois do INDEX ON nao eh
    * necessariamente o primeiro da nova ordem.
    *==========================================================================
    PROCEDURE AplicarOrdenacao()
        LOCAL loc_lSucesso, loc_oErro, loc_cDados, loc_cExpr

        loc_lSucesso = .F.

        TRY
            loc_cDados = THIS.this_cCursorDados
            loc_cExpr  = ""

            DO CASE
                CASE THIS.this_nOrdem = 1
                    loc_cExpr = THIS.this_cIndiceOrdem1
                CASE THIS.this_nOrdem = 2
                    loc_cExpr = THIS.this_cIndiceOrdem2
                CASE THIS.this_nOrdem = 3
                    loc_cExpr = THIS.this_cIndiceOrdem3
                CASE THIS.this_nOrdem = 4
                    loc_cExpr = THIS.this_cIndiceOrdem4
            ENDCASE

            IF USED(loc_cDados)
                SELECT (loc_cDados)

                IF !EMPTY(loc_cExpr)
                    INDEX ON &loc_cExpr. TAG (THIS.this_cTagOrdem)
                ENDIF

                GO TOP

                loc_lSucesso = .T.
            ENDIF

        CATCH TO loc_oErro
            loc_lSucesso = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro em AplicarOrdenacao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CARREGARDOCURSOR
    *
    * Nao ha "registro principal" nesta tela (ver cabecalho GRAVACAO): o papel
    * de CarregarDoCursor aqui eh o mesmo que "Select TmpEnc" + acesso direto
    * a TmpEnc.Dopps/TmpEnc.Numps cumpre no legado (Valid das duas colunas da
    * grade, inicio de "imprime") - ler a LINHA CORRENTE do cursor da grade
    * (this_cCursorGrade) para as properties this_cDopps/this_nNumps, para que
    * o Form possa validar/processar a linha onde o usuario esta posicionado.
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_cAlias, loc_lResultado
        loc_lResultado = .F.

        loc_cAlias = IIF(VARTYPE(par_cAliasCursor) = "C" AND !EMPTY(par_cAliasCursor), ;
            par_cAliasCursor, THIS.this_cCursorGrade)

        IF USED(loc_cAlias) AND !EOF(loc_cAlias)
            THIS.this_cDopps = ALLTRIM(NVL(EVALUATE(loc_cAlias + ".Dopps"), ""))
            THIS.this_nNumps = NVL(EVALUATE(loc_cAlias + ".Numps"), 0)
            loc_lResultado = .T.
        ELSE
            THIS.this_cDopps = ""
            THIS.this_nNumps = 0
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * OBTERCHAVEPRIMARIA
    *
    * Chave real da tabela de origem do relatorio (SigOpEtq.cbars). So existe
    * para manter o contrato de BusinessBase - esta tela nunca grava (ver
    * cabecalho GRAVACAO), entao RegistrarAuditoria/Inserir/Atualizar nunca
    * sao acionados a partir daqui.
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN TRANSFORM(THIS.this_nCBars)
    ENDPROC

ENDDEFINE
