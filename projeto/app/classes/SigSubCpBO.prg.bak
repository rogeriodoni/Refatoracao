*==============================================================================
* SigSubCpBO.prg - Business Object para Substituicao de Composicao (SIGSUBCP)
*
* Form OPERACIONAL de EDICAO/SELECAO: eh um dialogo MODAL (WindowType = 1,
* TitleBar = 0, ControlBox = .F., BorderStyle = 2, AutoCenter = .T.) aberto
* por um form PAI de movimentacao. O Init legado recebe
*   Lparameters pform, pcpros, pcitem, pnDatSes, pCodTams
* e faz .ParentForm = pform / .ParentForm.Enabled = .f. /
* .poDataMgr = .ParentForm.ParentForm.poDataMgr / Set DataSession to pnDatSes.
*
* A tela mostra a composicao (materiais) do produto do item de movimento
* corrente, deixa o usuario TROCAR cada material por um substituto, ajustar
* quantidade / peso / valor / moeda, e recalcula custo e preco de venda no
* cabecalho (Custo Anterior / Custo Novo / Markup / Venda Anterior /
* Venda Novo). No botao Salvar (btnConfirmar) o legado:
*   Delete For cItem2 = thisform.citem and cpros = thisform.cpros in CrSigSubMv
*   Scan LocalCompo -> Append Blank + Replace ... in CrSigSubMv
*   Select *, pVens as pcompos from LocalCompo into cursor crGrade readwrite
*   thisform.ParentForm.calc_valite()
* ou seja: TODO destino de escrita eh CURSOR (CrSigSubMv e crGrade, que
* pertencem ao form PAI). O acesso remoto desta tela eh 100% Select - quem
* persiste em tabela eh o form PAI, depois que o dialogo fecha.
*
* Tabela principal: SigSubCp (PK cidchaves char(20) - constraint pk_sigsubcp,
* ver docs/schema.sql lido com Get-Content -Raw por ser UTF-16 - regra #14).
* O legado le essa tabela em crSigSubCp
*   Select * From SigSubCp Where CPros = '<lcpro>' Order By Mats
* e a usa como universo dos substitutos de cada material.
*
* Tabelas auxiliares (nomes EXATOS do banco - PILAR 2):
*   SigPrCpo  composicao original do produto (TmpCompo, com chkInstalas
*             trazido de SigCdGrp pelo Inner Join)
*   SigSubMv  origem do cursor CrSigSubMv do form PAI (a composicao do item
*             de movimento, que eh o que a tela edita)
*   SigCdPro  produto-pai (LocalPro) e catalogo de materia-prima (CrMtPrima)
*   SigCdGrp  grupo: tipo de calculo de preco, arredondamento, markup,
*             MtPrimas (1,2) que define o que entra em CrMtPrima e chkInstalas
*   SigCdMoe  moeda / moeda equivalente (crMoe: Moeqs + Qtdeqs)
*   SigCdUni  unidade: Fators, QtEqualps, BlqQtdFrac (bloqueio de fracao)
*   SigPrFti  feitio (cabecalho): Acrescs, Valors, TpFtios, Moedas, AplsCus,
*             DivMults
*   SigPrFto  feitio (itens): coeficientes por grupo e por produto (Coefs, Seqs)
*   SigCdPac  parametro CalcCusts (2 = nao usar o peso no calculo do custo)
*
* Mapeamento do SELECT que monta a grade (LocalCompo) no Init legado,
* com a = CrSigSubMv (SigSubMv), b = TmpCompo (SigPrCpo) e
* c = crMtPrima (SigCdPro + SigCdGrp):
*   a.CPros                        char(14)      -> this_cLinhaCpros
*   a.Mats                         char(14)      -> this_cMats
*   a.DPros                        char(65)      -> this_cDpros
*   a.Qtds                         numeric(9,3)  -> this_nQtds
*   a.cunis   as UniCompos         char(3)       -> this_cUnicompos
*   a.Pesos                        numeric(8,3)  -> this_nPesos
*   a.CuniPs                       char(3)       -> this_cCunips
*   a.Moevs   as Moeds             char(3)       -> this_cMoeds
*   Space(15) as Reffs             calculado     -> this_cReffs
*   a.Totas                        numeric(11,2) -> this_nTotas
*   a.matsubs                      char(14)      -> this_cMatsubs
*   a.cidchaves                    char(20)      -> this_cCidchaves
*   Nvl(Nvl(a.units,b.pcompos),c.pcuss) as pcuss -> this_nPcuss
*   a.Qtds * <acima>  as Totascus  calculado     -> this_nTotascus
*   c.cgrus                        char(3)       -> this_cCgrus
*   a.cats                         char(3)       -> this_cCats
*   a.grupos                       char(10)      -> this_cGrupos
*   a.ordems                       numeric(2,0)  -> this_nOrdems
*   a.Matriz                       char(14)      -> this_cMatriz
*   Nvl(c.pvens,0)    as pvens     numeric(11,5) -> this_nPvens
*   b.chkInstalas                  decimal(1,0)  -> this_nChkInstalas
*
* O legado tem um SEGUNDO caminho para a MESMA grade: quando
* Reccount('LocalCompo') = 0 ele monta o cursor a partir de SigPrCpo a +
* SigCdPro b + SigSubCp c (And c.CodTams = '<pCodTams>') + SigCdGrp d, e esse
* caminho traz DUAS colunas que o primeiro nao traz - a.Etiqs char(1) e
* a.Tipos char(20) - alem de tomar cgrus de b (SigCdPro) e nao de c. As duas
* colunas extras tem propriedade declarada aqui (this_cEtiqs / this_cTipos)
* porque o cursor da grade tem de nascer com a UNIAO das colunas dos dois
* caminhos, na MESMA ordem em todo CREATE CURSOR (regra dos forms
* OPERACIONAIS: ordem de campos identica em todos os locais de criacao).
*
* ATENCAO - cats tem LARGURA DIFERENTE por tabela (conferido no schema):
*   SigSubMv.cats char(3)   <- origem do valor que a grade carrega
*   SigSubCp.cats char(6)   e  SigPrCpo.cats char(6)
* A propriedade guarda o valor como vem do cursor; o PADR, quando for preciso,
* segue a largura da tabela DESTINO.
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*==============================================================================

DEFINE CLASS SigSubCpBO AS BusinessBase

    *==========================================================================
    * GRUPO A - Contexto recebido do form PAI
    *
    * Init legado: Lparameters pform, pcpros, pcitem, pnDatSes, pCodTams
    *   lcpro  = Padr(Iif(Type([pcpros])=[C], pcpros, []), 14)
    *   lcitem = crTpmMvItn.citens        && NAO o pcitem recebido
    *   thisform.cpros = lcpro / thisform.citem = pcitem / antcpro = ''
    *==========================================================================

    *-- Cpros: char(14) - produto do item de movimento cuja composicao esta
    *-- sendo substituida. Eh o filtro de TODAS as consultas da tela
    *-- (Where CPros = '<lcpro>') e vai para a coluna cpros das linhas
    *-- gravadas no cursor do pai. O PADR ate 14 eh obrigatorio: a coluna eh
    *-- char(14) e a comparacao com o valor gravado depende do padding
    *-- (regra #42 - chave posicional).
    this_cCpros            = ""   && char(14) - produto corrente (lcpro)

    *-- Citem: numeric(10,0) - valor de pcitem, guardado em thisform.citem.
    *-- Eh o que o legado grava em CrSigSubMv.cItem2 e o que ele usa no
    *-- Delete For cItem2 = thisform.citem do botao Salvar.
    this_nCitem            = 0    && numeric(10,0) - item do pai (cItem2)

    *-- Citens: numeric(10,0) - crTpmMvItn.citens, o item do movimento
    *-- realmente usado no filtro do SELECT da grade
    *-- (where a.cItem2 = lcitem). O legado ignora o pcitem recebido nesse
    *-- ponto e le o cursor do pai - duas coisas distintas, por isso duas
    *-- propriedades.
    this_nCitens           = 0    && numeric(10,0) - crTpmMvItn.citens

    *-- CodTams: char(4) - codigo de tamanho (pCodTams). Entra SO no caminho
    *-- alternativo da grade (And c.CodTams = '<pCodTams>' no left join com
    *-- SigSubCp), que busca a composicao substituida pelo tamanho informado.
    this_cCodTams          = ""   && char(4) - SigSubCp.codtams

    *-- DataSession do form PAI (pnDatSes). O legado faz
    *-- Set DataSession to pnDatSes para compartilhar os cursores do pai
    *-- (CrSigSubMv, crTpmMvItn, TprMvCab, crSigCdOpe).
    this_nDataSessionPai   = 0    && numeric - pnDatSes

    *-- Modo de operacao herdado do pai: pform.Op_Escolha, guardado tanto em
    *-- .pcEscolha quanto em .op_Escolha no legado. Valores do Fortyus:
    *-- "INSERIR", "ALTERAR", "VISUALIZAR", "PROCURAR", "EXCLUIR". Os botoes
    *-- de inserir/excluir linha (cmdgSubCp.When) e o Salvar so funcionam em
    *-- InList(pcEscolha, 'INSERIR', 'ALTERAR').
    this_cModoEscolha      = ""   && pcEscolha / op_Escolha do form pai

    *-- AntCPro: char(14) - codigo do material ANTES da digitacao na coluna 1
    *-- da grade (thisform.antcpro). O When da coluna grava
    *-- Padr(this.Value,14) e o Valid so age quando
    *-- Padr(antcpro,14) # Padr(this.Value,14) - eh o guard de
    *-- "valor nao mudou". Padded em 14 para a comparacao ser posicional.
    this_cAntCPro          = ""   && char(14) - material anterior na grade

    *-- Equivalente ao This.Tag do getDescricao (Column2.Text1.GotFocus:
    *-- "This.Tag = This.Value") - snapshot da DESCRICAO ao ENTRAR na
    *-- celula, usado pelo Valid da coluna 2 para saber se o usuario
    *-- realmente digitou algo (this.Tag <> this.Value no legado).
    this_cAntDesc          = ""   && descricao anterior na grade (Column2)

    *-- nsaldo: propriedade customizada do form legado (ClassInfo RESERVED3
    *-- lista antcpro, citem, cpros, nsaldo, op_escolha, parentform,
    *-- pcescolha, podatamgr). Declarada para que o estado do dialogo fique
    *-- completo; o legado a mantem em zero ao longo de toda a tela.
    this_nSaldo            = 0    && numeric - saldo (nsaldo do form legado)

    *==========================================================================
    * GRUPO B - Cabecalho (Container1) e permissoes
    *
    * Init legado:
    *   container1.Visible = fChecaAcesso(padl(crSigCdOpe.nDopes,8,'0'), "CUSCOMPO")
    *   getPcus.Value   = Iif(crSigCdOpe.PrecoPs = 2, crTpmMvItn.units, LocalPro.pcuss)
    *   getPcusn.Value  = Iif(crSigCdOpe.PrecoPs = 2, crTpmMvItn.units, LocalPro.pcuss)
    *   getPvens.Value  = Iif(crSigCdOpe.PrecoPs = 1, crTpmMvItn.units, LocalPro.pvens)
    *   getPvensn.Value = Iif(crSigCdOpe.PrecoPs = 1, crTpmMvItn.units, LocalPro.pvens)
    *   getmkp.Value    = LocalPro.margems
    * Os quatro primeiros sao InputMask "99,999.99999" (5 decimais) e os dois
    * "Anterior" tem ReadOnly = .T.; o getPvensn e o getmkp sao editaveis.
    *==========================================================================

    *-- Custo Anterior (getPcus, ReadOnly): valor de partida, nunca recalculado.
    this_nPcus             = 0    && numeric(11,5) - custo anterior

    *-- Custo Novo (getPcusn, ReadOnly): recebe o Custof calculado pelo
    *-- CalcPreco (If Custof <> 0 -> getpcusn.Value = Custof).
    this_nPcusn            = 0    && numeric(11,5) - custo novo (Custof)

    *-- Venda Anterior (getPvens, ReadOnly).
    this_nPvensAnterior    = 0    && numeric(11,5) - venda anterior

    *-- Venda Novo (getPvensn, editavel): recebe o Ideal e, depois, o IdealCv
    *-- arredondado e o markup aplicado do grupo.
    this_nPvensn           = 0    && numeric(11,5) - venda nova (IdealCv)

    *-- Markup (getmkp, editavel): LocalPro.margems na abertura. O Valid do
    *-- campo refaz a venda nova: getPVensn = getpcusn * this.value, apenas
    *-- quando this.value > 0 E o valor mudou (Tag <> Str(Value,12,6)).
    this_nMkp              = 0    && numeric(9,6) - markup (margems)

    *-- Tag do getmkp: Str(Value, 12, 6) gravado no GotFocus. Guarda o valor
    *-- de entrada do campo para o Valid saber se houve digitacao. Eh
    *-- CARACTERE porque o legado compara strings formatadas, nao numeros -
    *-- trocar por comparacao numerica mudaria o criterio.
    this_cTagMkp           = ""   && Str(getmkp.Value, 12, 6) do GotFocus

    *-- Visible do Container1 inteiro: fChecaAcesso(<nDopes com 8 digitos>,
    *-- "CUSCOMPO"). Quando o usuario NAO tem esse acesso, o legado ainda
    *-- zera a largura e desabilita as colunas de Valor (4) e Total (6) da
    *-- grade - as duas coisas andam juntas.
    this_lPermiteVerCusto  = .F.  && fChecaAcesso(..., "CUSCOMPO")

    *-- Programa de acesso ao custo da composicao, TRANSCRITO do legado.
    this_cProgramaCusto    = "CUSCOMPO"

    *-- Enabled do btnCadPro ("Cadastro de Produtos"):
    *--   InList(crSigCdOpe.CadProds,1,3,4,5) And
    *--   fChecaAcesso('SIGCDPRO','INSERIR') And
    *--   InList(ParentForm.Op_Escolha,'INSERIR','ALTERAR')
    *-- As TRES condicoes compoem - descartar qualquer uma libera o botao
    *-- indevidamente.
    this_lPermiteCadPro    = .F.  && Enabled do btnCadPro

    *-- Programa e acoes do fChecaAcesso do btnCadPro, TRANSCRITOS do legado.
    this_cProgramaProduto  = "SIGCDPRO"
    this_cAcaoInserir      = "INSERIR"
    this_cAcaoAlterar      = "ALTERAR"

    *-- Enabled do btnConfirmar (Salvar):
    *-- InList(ParentForm.Op_Escolha,'INSERIR','ALTERAR').
    this_lPermiteConfirmar = .F.  && Enabled do btnConfirmar

    *-- When do btnCadPro: Return !Eof('LocalCompo') - so com linha corrente.
    this_lTemLinhaCorrente = .F.

    *-- When do cmdgSubCp (grupo Inserir/Excluir linha):
    *-- Return Inlist(ThisForm.pcEscolha,'INSERIR','ALTERAR').
    this_lPermiteEditarGrade = .F.

    *-- DPro3s: SigCdPro.dpro3s eh text NULL - a "Descricao Completa" exibida
    *-- no EditBox getDPro3s do rodape. Alimentada pelo AfterRowColChange da
    *-- grade (Seek em CrMtPrima por cpros -> crMtPrima.DPro3s). Propriedade
    *-- de CARACTERE; por ser NULL no banco, toda leitura passa por TratarNulo.
    this_cDPro3s           = ""   && text NULL - descricao completa

    *==========================================================================
    * GRUPO C - Produto-pai (cursor LocalPro, tabela SigCdPro)
    *
    * SELECT do Init legado (as 20 colunas, nesta ordem):
    *   a.CPros, a.PVens, a.Pcuss, a.margems, a.Cftiocs, a.Cftios, a.custofs,
    *   a.pvideals, a.PesoMs, a.pftiocs, a.pftios, a.Moecs, a.Moepcs, a.Moevs,
    *   a.MoeCusfs, a.Moedas, a.Mftios, a.MarkupA, a.cgrus, a.Fcustos
    *   From SigCdPro a Where a.CPros = '<lcpro>'
    * Todas sao insumo do CalcPreco - nenhuma pode faltar.
    *==========================================================================
    this_cProProduto       = ""   && SigCdPro.cpros    char(14)
    this_nProPvens         = 0    && SigCdPro.pvens    numeric(11,5)
    this_nProPcuss         = 0    && SigCdPro.pcuss    numeric(11,5)
    this_nProMargems       = 0    && SigCdPro.margems  numeric(9,6)  - Fator
    this_cProCftiocs       = ""   && SigCdPro.cftiocs  char(2) - feitio custo
    this_cProCftios        = ""   && SigCdPro.cftios   char(2) - feitio venda
    this_nProCustofs       = 0    && SigCdPro.custofs  numeric(11,3)
    this_nProPvideals      = 0    && SigCdPro.pvideals numeric(11,5)
    this_nProPesoMs        = 0    && SigCdPro.pesoms   numeric(8,3)
    this_nProPftiocs       = 0    && SigCdPro.pftiocs  numeric(11,3) - FeitioC
    this_nProPftios        = 0    && SigCdPro.pftios   numeric(11,3) - Feitio
    this_cProMoecs         = ""   && SigCdPro.moecs    char(3) - moeda custo
    this_cProMoepcs        = ""   && SigCdPro.moepcs   char(3) - moeda peso
    this_cProMoevs         = ""   && SigCdPro.moevs    char(3) - moeda venda
    this_cProMoeCusfs      = ""   && SigCdPro.moecusfs char(3) - moeda c.final
    this_cProMoedas        = ""   && SigCdPro.moedas   char(3) - moeda ideal
    this_cProMftios        = ""   && SigCdPro.mftios   char(3) - moeda feitio
    this_nProMarkupA       = 0    && SigCdPro.markupa  numeric(11,3)
    this_cProCgrus         = ""   && SigCdPro.cgrus    char(3) - grupo (pGru)
    this_nProFcustos       = 0    && SigCdPro.fcustos  numeric(11,5)

    *==========================================================================
    * GRUPO D - Grupo do produto (cursor crSigCdGrp, tabela SigCdGrp)
    *
    * CursorQuery('SigCdGrp','crSigCdGrp','cgrus', LocalPro.CGrus) no CalcPreco.
    * TpCalcPs decide o caminho INTEIRO do calculo:
    *   3 = por Moedas  -> delega ao CalcPreMoe
    *   2 = nao arredonda e nao aplica markup do grupo
    *   4 = Custo * Feitio -> venda = custo * LocalPro.MarkupA
    *==========================================================================
    this_nGrpTpCalcPs      = 0    && SigCdGrp.tpcalcps   numeric(1,0)
    this_nGrpAtuComps      = 0    && SigCdGrp.atucomps   numeric(1,0)
    this_nGrpArredcs       = 0    && SigCdGrp.arredcs    numeric(6,2)
    this_nGrpMarkAplics    = 0    && SigCdGrp.markaplics numeric(9,6)
    this_cGrpMoeMrkaps     = ""   && SigCdGrp.moemrkaps  char(3)
    this_cGrpDgrus         = ""   && SigCdGrp.dgrus      char(20)
    this_nGrpCvEstims      = 0    && SigCdGrp.cvestims   numeric(1,0)
    this_nGrpBPesos        = 0    && SigCdGrp.bpesos     numeric(1,0)
    this_nGrpRespCads      = 0    && SigCdGrp.respcads   numeric(1,0)
    this_nGrpMtPrimas      = 0    && SigCdGrp.mtprimas   numeric(1,0)

    *-- Valores TRANSCRITOS do legado para os testes de TpCalcPs e AtuComps.
    *-- Ficam em propriedade para existir UM unico lugar com cada constante.
    this_nTpCalcPorMoeda    = 3   && TpCalcPs = 3 -> CalcPreMoe
    this_nTpCalcSemAjuste   = 2   && TpCalcPs = 2 -> sem arredonda/markup
    this_nTpCalcCustoFeitio = 4   && TpCalcPs = 4 -> custo * MarkupA
    this_nAtuCompIgnora     = 2   && AtuComps <> 2 para somar o item
    this_nCalcCustoSemPeso  = 2   && SigCdPac.CalcCusts = 2

    *==========================================================================
    * GRUPO E - Linha corrente da grade (cursor LocalCompo / grdCompo)
    *
    * Ligacao das 10 colunas no Init legado:
    *   Column1  -> LocalCompo.mats        (Material,   Width 108)
    *   Column2  -> LocalCompo.DPros       (Descricao,  Width 290)
    *   Column3  -> LocalCompo.unicompos   (Un,         Width  24, When .F.)
    *   Column4  -> LocalCompo.Pcuss       (Valor,      Width 100)
    *   Column5  -> LocalCompo.qtds        (Qtde,       Width  71)
    *   Column6  -> iif(chkInstalas=2, Pesos, Qtds) * Pcuss
    *                                      (Total,      Width 100, When .F.)
    *   Column7  -> LocalCompo.moeds       (Moe,        Width  31)
    *   Column8  -> LocalCompo.matsubs     (Mat. Substituido, Width 108, When .F.)
    *   Column9  -> LocalCompo.Pesos       (Peso,       Width  71)
    *   Column10 -> LocalCompo.CuniPs      (Un,         Width  24, When .F.)
    *==========================================================================
    this_cLinhaCpros       = ""   && cpros     char(14) - produto-pai da linha
    this_cMats             = ""   && mats      char(14) - material (Column1)
    this_cDpros            = ""   && dpros     char(65) - descricao (Column2)
    this_nQtds             = 0    && qtds      numeric(9,3) - quantidade
    this_cUnicompos        = ""   && unicompos char(3) - unidade da qtde
    this_nPesos            = 0    && pesos     numeric(8,3) - peso
    this_cCunips           = ""   && cunips    char(3) - unidade do peso
    this_cMoeds            = ""   && moeds     char(3) - moeda do valor
    this_cReffs            = ""   && Space(15) as Reffs - referencia
    this_nTotas            = 0    && totas     numeric(11,2) - total do item
    this_cMatsubs          = ""   && matsubs   char(14) - material substituido
    this_cCidchaves        = ""   && cidchaves char(20) - PK (pk_sigsubcp)
    this_nPcuss            = 0    && pcuss (Nvl(Nvl(units,pcompos),pcuss))
    this_nTotascus         = 0    && Totascus - Qtds (ou Pesos) * Pcuss
    this_cCgrus            = ""   && cgrus     char(3) - grupo do material
    this_cCats             = ""   && cats - char(3) em SigSubMv e char(6) nas
                                  && tabelas de composicao SigSubCp e SigPrCpo
    this_cGrupos           = ""   && grupos    char(10)
    this_nOrdems           = 0    && ordems    numeric(2,0)
    this_cMatriz           = ""   && matriz    char(14)
    this_nPvens            = 0    && Nvl(c.pvens,0) - preco de venda do material
    this_nChkInstalas      = 0    && SigCdGrp.chkinstalas decimal(1,0):
                                  && = 2 faz o total usar PESO em vez de QTDE

    *-- Etiqs e Tipos: existem SO no segundo caminho de montagem da grade
    *-- (a partir de SigPrCpo), mas o cursor da grade tem de nascer com a
    *-- uniao das colunas dos dois caminhos.
    this_cEtiqs            = ""   && SigPrCpo.etiqs char(1)
    this_cTipos            = ""   && SigPrCpo.tipos char(20)

    *==========================================================================
    * GRUPO F - Linha do universo de substitutos (cursor TmpSub)
    *
    * Montado no Valid das colunas 1 e 2 da grade, SO quando a linha tem
    * matsubs preenchido:
    *   Select mats, dcompos, pcompos, unicompos, moeds, CuniPs
    *     from crSigSubCp where matsubs = LocalCompo.matsubs
    *   union
    *   Select mats, dcompos, pcompos, unicompos, moeds, CuniPs
    *     from TmpCompo  where mats    = LocalCompo.matsubs
    *   into cursor TmpSub
    * Indexado por mats (Valid da Column1) ou por dcompos (Valid da Column2),
    * e pesquisado com Set Near On - o picker so abre quando o Seek falha.
    *==========================================================================
    this_cSubMats          = ""   && mats      char(14)
    this_cSubDcompos       = ""   && dcompos   char(40)
    this_nSubPcompos       = 0    && pcompos   numeric(11,3)
    this_cSubUnicompos     = ""   && unicompos char(3)
    this_cSubMoeds         = ""   && moeds     char(3)
    this_cSubCunips        = ""   && cunips    char(3)

    *==========================================================================
    * GRUPO G - Catalogo de materia-prima (cursor CrMtPrima, SigCdPro+SigCdGrp)
    *
    * SELECT do Init legado:
    *   Select a.CPros, a.DPros, a.DPro3s, a.CGrus, a.MontaDescs, b.MtPrimas,
    *          Space(20) as Tipos, 1 as Custos, a.pcuss, a.cunis, a.moevs,
    *          a.pvens, a.CuniPs
    *     From SigCdPro a, SigCdGrp b
    *    Where a.CGrus = b.CGrus And b.MtPrimas In(1, 2)
    *    Order By a.CPros
    *   Index On DPros Tag DPros / Index On CPros Tag CPros
    * O filtro MtPrimas In(1,2) eh regra de negocio: define QUAIS grupos sao
    * materia-prima e, portanto, o que o usuario pode escolher.
    * A coluna "Custos" eh o literal 1 e serve ao Set Filter To Custos = 1 que
    * o Valid aplica (e desfaz com Set Filter To) antes de abrir o picker.
    *==========================================================================
    this_cMpCpros          = ""   && SigCdPro.cpros      char(14)
    this_cMpDpros          = ""   && SigCdPro.dpros      char(65)
    this_cMpDpro3s         = ""   && SigCdPro.dpro3s     text NULL
    this_cMpCgrus          = ""   && SigCdPro.cgrus      char(3)
    this_nMpMontaDescs     = 0    && SigCdPro.montadescs numeric(1,0)
    this_nMpMtPrimas       = 0    && SigCdGrp.mtprimas   numeric(1,0)
    this_cMpTipos          = ""   && Space(20) as Tipos
    this_nMpCustos         = 0    && literal 1 as Custos
    this_nMpPcuss          = 0    && SigCdPro.pcuss      numeric(11,5)
    this_cMpCunis          = ""   && SigCdPro.cunis      char(3)
    this_cMpMoevs          = ""   && SigCdPro.moevs      char(3)
    this_nMpPvens          = 0    && SigCdPro.pvens      numeric(11,5)
    this_cMpCunips         = ""   && SigCdPro.cunips     char(3)

    *-- Valores TRANSCRITOS: grupos considerados materia-prima e o valor do
    *-- filtro Custos da grade de escolha.
    this_nMtPrimaTipo1     = 1    && primeiro valor do In(1, 2)
    this_nMtPrimaTipo2     = 2    && segundo  valor do In(1, 2)
    this_nFiltroCustos     = 1    && Set Filter To Custos = 1

    *==========================================================================
    * GRUPO H - Moeda e cotacao (cursor crMoe, tabela SigCdMoe)
    *
    * Padrao repetido 8 vezes no CalcPreco e no TotalPlan:
    *   CursorQuery('SigCdMoe','crMoe','CMoes', <moeda>)
    *   If Not Empty(crMoe.Moeqs)
    *       m.Moedas = crMoe.Moeqs
    *       _Qtdeqs  = Iif(crMoe.Qtdeqs = 0, 1, crMoe.Qtdeqs)
    *   Else
    *       m.Moedas = <moeda>
    *       _Qtdeqs  = 1
    *   EndIf
    *   <cotacao> = fBuscarCotacao(m.Moedas, DateTime(), poDataMgr) * _Qtdeqs
    * A moeda EQUIVALENTE (Moeqs) substitui a moeda informada, e a cotacao eh
    * sempre MULTIPLICADA pela quantidade equivalente - descartar o Qtdeqs
    * muda o valor calculado em silencio (regra #17).
    *==========================================================================
    this_cMoeCmoes         = ""   && SigCdMoe.cmoes  char(3)
    this_cMoeDmoes         = ""   && SigCdMoe.dmoes  char(15)
    this_cMoeMoeqs         = ""   && SigCdMoe.moeqs  char(3) - moeda equivalente
    this_nMoeQtdeqs        = 0    && SigCdMoe.qtdeqs numeric(12,6)

    *-- Cotacoes usadas pelo CalcPreco, uma por moeda do produto.
    this_nCotCusto         = 0    && Moec  - cotacao de LocalPro.Moecs
    this_nCotPeso          = 0    && Moep  - cotacao de LocalPro.Moepcs
    this_nCotVenda         = 0    && Moev  - cotacao de LocalPro.Moevs
    this_nCotCustoFinal    = 0    && Moecf - cotacao de LocalPro.MoeCusfs
    this_nCotMoedaIdeal    = 0    && Moeda - cotacao de LocalPro.Moedas
    this_nCotFeitio        = 0    && Moeft - cotacao de LocalPro.Mftios
    this_nCotMaterial      = 0    && Moem  - cotacao da moeda do item

    *-- Quantidade equivalente corrente (_Qtdeqs). Nasce em 1 porque eh esse o
    *-- valor neutro que o legado usa quando nao ha moeda equivalente ou
    *-- quando Qtdeqs = 0.
    this_nQtdEquivalente   = 1    && _Qtdeqs

    *==========================================================================
    * GRUPO I - Unidade (cursores crTmp / LocalUni, tabela SigCdUni)
    *
    * Valid da Column5 (Qtde):
    *   Select b.Fators, qtequalps, a.PesoMs, a.cGrus, c.respcads,
    *          b.blqqtdfrac, a.CUnis
    *     From SigCdPro a, SigCdUni b, SigCdGrp c
    *    Where a.CPros = '<mats>' And a.CUnis = b.CUnis And a.Cgrus = c.Cgrus
    * Valid da Column9 (Peso): a MESMA consulta, porem com a.CUniPs = b.CUnis
    * (a unidade de PESO) e sem blqqtdfrac. As duas trocas de proporcao usam a
    * mesma condicao: Fators = 1 And QtEqualps <> "S" And respcads = 1.
    *==========================================================================
    this_nUniFators        = 0    && SigCdUni.fators     numeric(7,4)
    this_cUniQtEqualps     = ""   && SigCdUni.qtequalps  char(1)
    this_cUniBlqQtdFrac    = ""   && SigCdUni.blqqtdfrac char(1) - "S" bloqueia
    this_cUniCunis         = ""   && SigCdPro.cunis      char(3)

    *-- Valores TRANSCRITOS da condicao de proporcionalidade peso/quantidade e
    *-- do bloqueio de quantidade fracionada.
    this_nFatorUnitario    = 1    && Fators = 1
    this_cQtEqualNao       = "S"  && QtEqualps <> "S"
    this_nRespCadSim       = 1    && respcads = 1
    this_cBloqueiaFracao   = "S"  && Upper(Alltrim(BlqQtdFrac)) = "S"

    *==========================================================================
    * GRUPO J - Feitio (cursores TmpFtio / TmpFtioC, SigPrFti e SigPrFto)
    *
    * TotalPlan le o feitio de CUSTO (LocalPro.Cftiocs) e o de VENDA
    * (LocalPro.cftios), cada um em dois passos:
    *   Select * From SigPrFti Where Cods = '<feitio>'                 -> TmpFtio
    *   Select a.*, b.Dgrus From SigPrFto a, SigCdGrp b
    *    Where a.Cods = '<feitio>' And a.Cgrus = b.Cgrus
    *      And a.Cgrus <> ' ' Order by a.Cods                          -> TmpFtioC
    *   Select a.*, b.Dpros From SigPrFto a, SigCdPro b
    *    Where a.Cods = '<feitio>' And a.Cpros = b.Cpros
    *      And a.Cgrus = Space(3) Order by a.Seqs                      -> TmpFtioC
    * O bloco inteiro so roda quando TmpFtio.Acrescs = 0 And Valors = 0, e o
    * ramo por GRUPO so quando AplsCus <> 1 - sao criterios de negocio.
    * DivMults escolhe a formula do adicional:
    *   1 -> Round(((_vcoef * Coefs) - _vCoef), 3)
    *   senao -> Round(((_vcoef / (1 - (Coefs/100))) - _vCoef), 3)
    *==========================================================================
    this_cFtiCods          = ""   && SigPrFti.cods     char(2)
    this_nFtiAcrescs       = 0    && SigPrFti.acrescs  numeric(11,6)
    this_nFtiValors        = 0    && SigPrFti.valors   numeric(11,2)
    this_nFtiTpFtios       = 0    && SigPrFti.tpftios  numeric(1,0)
    this_cFtiMoedas        = ""   && SigPrFti.moedas   char(3)
    this_nFtiAplsCus       = 0    && SigPrFti.aplscus  numeric(1,0)
    this_nFtiDivMults      = 0    && SigPrFti.divmults numeric(1,0)

    this_cFtoCods          = ""   && SigPrFto.cods  char(2)
    this_cFtoCgrus         = ""   && SigPrFto.cgrus char(3)
    this_cFtoCpros         = ""   && SigPrFto.cpros char(14)
    this_nFtoCoefs         = 0    && SigPrFto.coefs numeric(7,4)
    this_nFtoSeqs          = 0    && SigPrFto.seqs  numeric(5,0)
    this_cFtoDgrus         = ""   && SigCdGrp.dgrus char(20) - descricao grupo
    this_cFtoDpros         = ""   && SigCdPro.dpros char(65) - descricao produto

    *-- Valores TRANSCRITOS do TotalPlan.
    this_nAplsCusIgnora     = 1   && AplsCus <> 1 para o ramo por grupo
    this_nDivMultMultiplica = 1   && DivMults = 1 -> coeficiente multiplicativo
    this_nTpFtioEspecial    = 3   && TpFtios <> 3 nos testes de zerar o fator

    *==========================================================================
    * GRUPO K - Cursores de totalizacao criados no Load legado
    *
    * Load:
    *   Create Cursor TotGrupo  (Grupo c(3), ValGrupo n(12,3), Moeda c(3),
    *                            Estimado n(1)) / Index On Grupo + Moeda Tag GruMoe
    *   Create Cursor TotGrupo2 (mesma estrutura e mesmo Tag)
    *   Create Cursor CsGrade   (Tipos c(1), Ordem n(3), Cpros c(14),
    *                            Dpros c(30), Totas n(12,3), Coefs n(8,4),
    *                            Valos n(12,3), TotalG n(12,3),
    *                            Acumulas n(12,3))
    *                           Index On Tipos + Str(Ordem,3) + Cpros Tag Ordem
    *   =fConfigGeral()
    * O indice de CsGrade eh chave POSICIONAL (Str(Ordem,3) de largura fixa) -
    * montar a chave com ALLTRIM nas partes nao casaria nenhum registro
    * (regra #42).
    *==========================================================================
    this_cTotGrupoGrupo    = ""   && TotGrupo.Grupo    c(3)
    this_nTotGrupoValGrupo = 0    && TotGrupo.ValGrupo n(12,3)
    this_cTotGrupoMoeda    = ""   && TotGrupo.Moeda    c(3)
    this_nTotGrupoEstimado = 0    && TotGrupo.Estimado n(1)

    this_cCsGradeTipos     = ""   && CsGrade.Tipos    c(1) - "C" custo / "V" venda
    this_nCsGradeOrdem     = 0    && CsGrade.Ordem    n(3)
    this_cCsGradeCpros     = ""   && CsGrade.Cpros    c(14)
    this_cCsGradeDpros     = ""   && CsGrade.Dpros    c(30)
    this_nCsGradeTotas     = 0    && CsGrade.Totas    n(12,3)
    this_nCsGradeCoefs     = 0    && CsGrade.Coefs    n(8,4)
    this_nCsGradeValos     = 0    && CsGrade.Valos    n(12,3)
    this_nCsGradeTotalG    = 0    && CsGrade.TotalG   n(12,3)
    this_nCsGradeAcumulas  = 0    && CsGrade.Acumulas n(12,3)

    *-- Linha de LocalTGrupo, o agrupamento por grupo/material/moeda que o
    *-- TotalPlan monta a partir da grade:
    *--   Select Cgrus as Grupo, Mats as CPros, Moeds as Moeda,
    *--          Val(Str(iif(chkInstalas=2, Pesos, Qtds) * Pcuss, 12, 4)) as ValGrupo
    *--     From LocalCompo Order By 1, 2, 3 Into Cursor LocalTGrupo
    this_cTGrupoGrupo      = ""   && LocalTGrupo.Grupo    c(3)
    this_cTGrupoCpros      = ""   && LocalTGrupo.CPros    c(14)
    this_cTGrupoMoeda      = ""   && LocalTGrupo.Moeda    c(3)
    this_nTGrupoValGrupo   = 0    && LocalTGrupo.ValGrupo calculado

    *-- Marcadores de tipo das linhas de CsGrade, TRANSCRITOS do legado.
    this_cTipoCusto        = "C"
    this_cTipoVenda        = "V"

    *-- Rotulo que o legado usa nas linhas de CsGrade quando o feitio se
    *-- aplica sobre o custo cheio (Cpros e Dpros recebem 'Custo').
    this_cRotuloCusto      = "Custo"

    *==========================================================================
    * GRUPO L - Resultado do calculo (CalcPreco / CalcCusto / TotalPlan)
    *
    * Formulas TRANSCRITAS do legado (regra #17 - nao reescrever):
    *   Total   = soma de (ItCompo.PCuss * ItCompo.Qtds) * Moem / Moec,
    *             SO quando crSigCdGrp.AtuComps <> 2
    *   TotQtd  = soma de (Iif(bPesos=1, Qtds, Pesos) * Fators),
    *             SO quando InList(crSomaGru.BPesos, 1, 3)
    *   Custo   = Total
    *   FPeso   = LocalPro.PesoMs * LocalPro.Fcustos
    *   Fator   = LocalPro.Margems
    *   Feitio  = LocalPro.Pftios   (ajustado por Moeft / Moecf se as moedas
    *                                diferem)
    *   FeitioC = LocalPro.Pftiocs  (ajustado por Moep / Moecf se diferem)
    *   Custof  = (Custo convertido por Moec / Moecf) + FeitioC, e depois
    *             multiplicado por Fcustos quando CalcCusts = 2 ou somado a
    *             FPeso em caso contrario
    *   Ideal   = (Custof + Feitio) * Iif(Fator = 0, 1, Fator), convertido por
    *             Moecf / Moeda quando MoeCusFs <> Moedas
    *   Markup  = Iif(CustoF = 0, 0, Round(Ideal / Custof, 6))
    *   IdealCv = Ideal arredondado em multiplos de crSigCdGrp.Arredcs e
    *             passado por fArredondamento
    *==========================================================================
    this_nCustoTotal       = 0    && Total  - custo somado dos itens
    this_nTotalQtde        = 0    && TotQtd - quantidade ponderada por Fators
    this_nCusto            = 0    && Custo
    this_nFatorPeso        = 0    && FPeso  = PesoMs * Fcustos
    this_nFatorMargem      = 0    && Fator  = Margems
    this_nValorFeitio      = 0    && Feitio = Pftios
    this_nValorFeitioCusto = 0    && FeitioC = Pftiocs
    this_nCustoFinal       = 0    && Custof
    this_nPrecoIdeal       = 0    && Ideal
    this_nPrecoIdealCv     = 0    && IdealCv (arredondado)
    this_nFatorArredonda   = 0    && _FatArred = crSigCdGrp.Arredcs
    this_nValorAcumulado   = 0    && _vacm do TotalPlan
    this_nValorFeitioAcum  = 0    && _vFt  do TotalPlan
    this_nCoeficiente      = 0    && _Coef do TotalPlan
    this_nPacCalcCusts     = 0    && SigCdPac.calccusts numeric(1,0)

    *-- Feitio de venda corrente (cFtioV = LocalPro.cftios) e os dados do
    *-- CrFtio lido por CursorQuery('SigPrFti','CrFtio','Cods', cFtioV). O
    *-- legado zera o Fator quando Not Empty(cFtioV) And CrFtio.Acrescs = 0
    *-- And CrFtio.Valors = 0 And CrFtio.tpftios <> 3.
    this_cFeitioVenda      = ""   && cFtioV = LocalPro.cftios char(2)

    *==========================================================================
    * GRUPO M - Dados do movimento (cursores do form PAI)
    *
    * btnConfirmar monta a chave e a operacao:
    *   lcOpe  = Iif(crSigCdOpe.Opers = 1, [E],
    *            Iif(crSigCdOpe.Opers = 2, [S],
    *            Iif(crSigCdOpe.Opers = 3, crSigCdOpe.OpePads,
    *                                      crTpmMvItn.Opers)))
    *   lcepn  = TprMvCab.Emps + TprMvCab.Dopes + Str(TprMvCab.Numes, 6)
    * O lcepn eh chave POSICIONAL: Emps char(3) + Dopes char(20) +
    * Str(Numes,6) = 29 caracteres, exatamente a largura de
    * SigSubMv.empdopnums char(29). Montar com ALLTRIM nas partes produz uma
    * chave curta que NUNCA casa (regra #42) - usar PADR(Emps,3) +
    * PADR(Dopes,20) + STR(Numes,6).
    *==========================================================================
    this_cEmps             = ""   && SigSubMv.emps       char(3)
    this_cDopes            = ""   && SigSubMv.dopes      char(20)
    this_nNumes            = 0    && SigSubMv.numes      numeric(6,0)
    this_cEmpDopNums       = ""   && SigSubMv.empdopnums char(29)
    this_nCodBarras        = 0    && SigSubMv.codbarras  numeric(14,0)
    this_cOpers            = ""   && SigSubMv.opers      char(1) - lcOpe
    this_nUnits            = 0    && SigSubMv.units      numeric(15,6)
    this_nUniVals          = 0    && SigSubMv.univals    numeric(15,6)
    this_nUtilizas         = 0    && SigSubMv.utilizas   numeric(4,0)

    *-- Larguras das partes de empdopnums, para o PADR nao ser numero solto.
    this_nTamEmps          = 3    && largura de emps
    this_nTamDopes         = 20   && largura de dopes
    this_nTamNumes         = 6    && digitos de Str(Numes, 6)

    *-- Valores TRANSCRITOS do Iif de lcOpe.
    this_nOperEntrada      = 1    && Opers = 1 -> "E"
    this_nOperSaida        = 2    && Opers = 2 -> "S"
    this_nOperPadrao       = 3    && Opers = 3 -> crSigCdOpe.OpePads
    this_cOperEntrada      = "E"
    this_cOperSaida        = "S"

    *-- Operacao (crSigCdOpe, tabela SigCdOpe) - parametros que comandam
    *-- permissao, preco e cadastro de produto.
    this_cOpeDopes         = ""   && SigCdOpe.dopes    char(20)
    this_nOpeNDopes        = 0    && SigCdOpe.ndopes   numeric(4,0)
    this_nOpePrecoPs       = 0    && SigCdOpe.precops  numeric(2,0)
    this_nOpeOpers         = 0    && SigCdOpe.opers    numeric(1,0)
    this_cOpeOpePads       = ""   && SigCdOpe.opepads  char(1)
    this_nOpeCadProds      = 0    && SigCdOpe.cadprods numeric(1,0)
    this_nOpeItSituas      = 0    && SigCdOpe.itsituas numeric(1,0)
    this_nOpeEPrecos       = 0    && SigCdOpe.eprecos  numeric(1,0)

    *-- Valores TRANSCRITOS dos testes sobre PrecoPs / CadProds / EPrecos:
    *--   PrecoPs = 2 -> o cabecalho parte do CUSTO do item (crTpmMvItn.units)
    *--   PrecoPs = 1 -> o cabecalho parte da VENDA do item
    *--   InList(PrecoPs, 2, 7) escolhe o que o Salvar devolve em units
    *--   InList(CadProds, 1, 3, 4, 5) habilita o btnCadPro
    *--   EPrecos = 2 And PrecoPs = 7 And Utilizas < 10 libera a atualizacao
    this_nPrecoPorCusto    = 2
    this_nPrecoPorVenda    = 1
    this_nPrecoEspecial    = 7
    this_nEPrecoLivre      = 2
    this_nLimiteUtilizas   = 10   && Utilizas < 10 / Utilizas + 10

    *-- Os QUATRO valores de CadProds que habilitam o btnCadPro, TRANSCRITOS
    *-- do InList(crSigCdOpe.CadProds, 1, 3, 4, 5) do Init legado. O 2 fica
    *-- de fora de proposito - nao eh intervalo 1..5, eh lista.
    this_nCadProdPermitido1 = 1
    this_nCadProdPermitido2 = 3
    this_nCadProdPermitido3 = 4
    this_nCadProdPermitido4 = 5

    *-- Larguras ORIGINAIS das duas colunas de CUSTO da grade (Column4
    *-- "Valor" e Column6 "Total", Width = 100 as duas no dump). Ficam em
    *-- propriedade porque o Init legado as zera quando falta o acesso
    *-- "CUSCOMPO" (Width = 0) - sem guardar o valor original nao haveria
    *-- como REEXIBIR as colunas para quem tem o acesso.
    this_nLarguraColValor  = 100  && Column4.Width do dump
    this_nLarguraColTotal  = 100  && Column6.Width do dump

    *-- nIdentFixa de crSigOpCdd, 4o argumento do Do Form SigOpRef chamado
    *-- pelo btnCadPro.
    this_nIdentFixa        = 0    && crSigOpCdd.nIdentFixa

    *-- lAutPreco do form PAI: primeira das tres alternativas que autorizam a
    *-- pergunta "Atualiza preco?" no Salvar.
    this_lAutPrecoPai      = .F.  && ParentForm.lAutPreco

    *-- Resposta do usuario a pergunta "Atualiza preco?" (MessageBox 4+32+256,
    *-- que no sistema novo eh MsgConfirma e devolve LOGICO - regra #7).
    this_lAtualizaPreco    = .F.

    *==========================================================================
    * GRUPO N - Tabelas envolvidas (nomes EXATOS do banco - PILAR 2)
    *==========================================================================
    this_cTabelaSubCompo   = "SigSubCp"   && substituicao de composicao (principal)
    this_cTabelaCompo      = "SigPrCpo"   && composicao original do produto
    this_cTabelaSubMov     = "SigSubMv"   && composicao do item de movimento
    this_cTabelaProduto    = "SigCdPro"   && produto / materia-prima
    this_cTabelaGrupo      = "SigCdGrp"   && grupo do produto
    this_cTabelaMoeda      = "SigCdMoe"   && moeda e moeda equivalente
    this_cTabelaUnidade    = "SigCdUni"   && unidade (fator / bloqueio fracao)
    this_cTabelaFeitio     = "SigPrFti"   && feitio - cabecalho
    this_cTabelaFeitioItem = "SigPrFto"   && feitio - coeficientes
    this_cTabelaParametro  = "SigCdPac"   && parametro CalcCusts

    *==========================================================================
    * GRUPO O - Aliases dos cursores PROPRIOS (PILAR 3 - prefixo cursor_4c_)
    *
    * Correspondencia com o legado:
    *   LocalCompo   -> this_cCursorCompo        (alias ligado ao grdCompo)
    *   (novo)       -> this_cCursorCompoTmp     (destino do SQLEXEC; o alias
    *                                             do Grid nunca recebe SQLEXEC,
    *                                             senao o ColumnCount vai a
    *                                             zero e a grade fica branca)
    *   LocalPro     -> this_cCursorProduto
    *   crSigSubCp   -> this_cCursorSubCompo
    *   TmpCompo     -> this_cCursorCompoOrig
    *   CrMtPrima    -> this_cCursorMtPrima
    *   TmpSub       -> this_cCursorSubstituto
    *   crSigCdGrp   -> this_cCursorGrupo
    *   crMoe        -> this_cCursorMoeda
    *   crTmp        -> this_cCursorUnidade
    *   LocalUni     -> this_cCursorUnidadeFator
    *   crSomaGru    -> this_cCursorSomaGrupo
    *   ItCompo      -> this_cCursorItemCompo
    *   TotGrupo     -> this_cCursorTotGrupo
    *   TotGrupo2    -> this_cCursorTotGrupo2
    *   CsGrade      -> this_cCursorCsGrade
    *   LocalTGrupo  -> this_cCursorTotGrupoLin
    *   TmpFtio      -> this_cCursorFeitio
    *   TmpFtioC     -> this_cCursorFeitioItem
    *   CrFtio       -> this_cCursorFeitioVenda
    *   crtmp        -> this_cCursorTotTmp       (o do TotalGrupo, que agrupa
    *                                             Cgrus/Moeds/Pcuss/Qtds)
    *==========================================================================
    this_cCursorCompo        = "cursor_4c_Compo"
    this_cCursorCompoTmp     = "cursor_4c_CompoTmp"
    this_cCursorProduto      = "cursor_4c_Produto"
    this_cCursorSubCompo     = "cursor_4c_SubCompo"
    this_cCursorCompoOrig    = "cursor_4c_CompoOrig"
    this_cCursorMtPrima      = "cursor_4c_MtPrima"
    this_cCursorSubstituto   = "cursor_4c_Substituto"
    this_cCursorGrupo        = "cursor_4c_Grupo"
    this_cCursorMoeda        = "cursor_4c_Moeda"
    this_cCursorUnidade      = "cursor_4c_Unidade"
    this_cCursorUnidadeFator = "cursor_4c_UnidadeFator"
    this_cCursorSomaGrupo    = "cursor_4c_SomaGrupo"
    this_cCursorItemCompo    = "cursor_4c_ItemCompo"
    this_cCursorTotGrupo     = "cursor_4c_TotGrupo"
    this_cCursorTotGrupo2    = "cursor_4c_TotGrupo2"
    this_cCursorCsGrade      = "cursor_4c_CsGrade"
    this_cCursorTotGrupoLin  = "cursor_4c_TotGrupoLin"
    this_cCursorFeitio       = "cursor_4c_Feitio"
    this_cCursorFeitioItem   = "cursor_4c_FeitioItem"
    this_cCursorFeitioVenda  = "cursor_4c_FeitioVenda"
    this_cCursorTotTmp       = "cursor_4c_TotTmp"

    *-- Nomes dos TAGs: TotGrupo / TotGrupo2 usam
    *-- Index On Grupo + Moeda Tag GruMoe e CsGrade usa
    *-- Index On Tipos + Str(Ordem,3) + Cpros Tag Ordem. Ficam em propriedade
    *-- para que o SET ORDER TO TAG use sempre o mesmo nome que o INDEX ON
    *-- criou.
    this_cTagGrupoMoeda      = "GruMoe"
    this_cTagOrdem           = "Ordem"
    this_cTagMats            = "mats"
    this_cTagDcompos         = "dcompos"
    this_cTagCpros           = "CPros"
    this_cTagDpros           = "DPros"

    *==========================================================================
    * GRUPO P - Cursores do form PAI (nomes PRESERVADOS)
    *
    * Estes cursores NAO sao criados aqui: pertencem ao form PAI e chegam pela
    * data session compartilhada (Set DataSession to pnDatSes). Renomea-los
    * quebraria o contrato com o pai, que continua lendo e gravando nos nomes
    * do Fortyus - por isso o PILAR 3 nao se aplica a eles.
    *   CrSigSubMv  composicao do item de movimento (a tela EDITA este cursor)
    *   crTpmMvItn  item de movimento corrente (units, citens, Utilizas, Opers,
    *               codbarras, Cpros)
    *   TprMvCab    cabecalho do movimento (Emps, Dopes, Numes)
    *   crSigCdOpe  operacao (PrecoPs, Opers, OpePads, CadProds, ItSituas,
    *               nDopes, EPrecos)
    *   crSigOpCdd  configuracao do documento (nIdentFixa)
    *   crSigCdPac  parametro de calculo de custo (CalcCusts)
    *   crSigCdPam  parametro geral (lido com Go Top antes de atribuir a venda)
    *   crGrade     cursor que o Salvar devolve ao pai, com pVens as pcompos
    *==========================================================================
    this_cCursorSubMvPai     = "CrSigSubMv"
    this_cCursorItemMvPai    = "crTpmMvItn"
    this_cCursorCabMvPai     = "TprMvCab"
    this_cCursorOperacaoPai  = "crSigCdOpe"
    this_cCursorDocumentoPai = "crSigOpCdd"
    this_cCursorParCustoPai  = "crSigCdPac"
    this_cCursorParGeralPai  = "crSigCdPam"
    this_cCursorGradePai     = "crGrade"

    *==========================================================================
    * GRUPO Q - Estado do dialogo
    *==========================================================================
    *-- .T. quando o usuario fechou pelo Salvar (btnConfirmar) e portanto as
    *-- linhas da grade devem ser devolvidas ao form pai; .F. no Cancelar
    *-- (btnSair), que apenas reabilita o pai e libera a tela.
    this_lConfirmado         = .F.

    *-- Quantidade de linhas carregadas na grade (Reccount do cursor da
    *-- composicao). O legado testa If Reccount('LocalCompo') = 0 para decidir
    *-- entre os dois caminhos de montagem.
    this_nQtdeItens          = 0

    *-- .T. quando a grade foi montada pelo caminho alternativo (a partir de
    *-- SigPrCpo + SigSubCp por CodTams), e nao pelo cursor do movimento.
    *-- Os dois caminhos trazem conjuntos de colunas diferentes, e saber qual
    *-- rodou evita ler coluna que aquele caminho nao preencheu.
    this_lUsouCompoOriginal  = .F.

    *-- Mensagens de validacao TRANSCRITAS do legado, em CHR() porque .prg nao
    *-- aceita acento literal (regra #4). Ficam em propriedade para que o
    *-- texto exibido ao usuario seja identico em todos os pontos que o usam.
    this_cMsgQtdeNegativa    = ""
    this_cMsgPesoNegativo    = ""
    this_cMsgCompoInvalida    = ""
    this_cMsgFracaoBloqueada = ""
    this_cMsgAtualizaPreco   = ""

    *==========================================================================
    * Init - Inicializa o Business Object
    *
    * Define a tabela principal (SigSubCp) e a chave primaria REAL (cidchaves,
    * constraint pk_sigsubcp em docs/schema.sql), fixa os valores constantes
    * transcritos do legado e zera o estado herdado de BusinessBase.
    *
    * NAO sobrescreve Inserir() / Atualizar() / ExecutarExclusao(): nesta tela
    * cada destino de escrita do legado eh CURSOR (CrSigSubMv e crGrade, do
    * form PAI) e o acesso remoto eh 100% Select - quem grava em tabela eh o
    * form pai, pelo calc_valite() chamado no fim do Salvar. O comportamento
    * padrao herdado de BusinessBase (recusar a gravacao e reportar pelo
    * ExibirFalha do Salvar) ja eh o correto aqui, e escrever um INSERT neste
    * BO significaria inventar persistencia que o legado nao tem.
    *
    * RETURN fica FORA do TRY/CATCH (regra #1): o resultado vai para a flag
    * loc_lResultado e eh devolvido depois do ENDTRY.
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado, loc_oErro
        loc_lResultado = .F.

        TRY
            DODEFAULT("SigSubCp")

            THIS.this_cTabela     = "SigSubCp"
            THIS.this_cCampoChave = "cidchaves"

            *-- Tabelas auxiliares (nomes EXATOS do banco - PILAR 2).
            THIS.this_cTabelaSubCompo   = "SigSubCp"
            THIS.this_cTabelaCompo      = "SigPrCpo"
            THIS.this_cTabelaSubMov     = "SigSubMv"
            THIS.this_cTabelaProduto    = "SigCdPro"
            THIS.this_cTabelaGrupo      = "SigCdGrp"
            THIS.this_cTabelaMoeda      = "SigCdMoe"
            THIS.this_cTabelaUnidade    = "SigCdUni"
            THIS.this_cTabelaFeitio     = "SigPrFti"
            THIS.this_cTabelaFeitioItem = "SigPrFto"
            THIS.this_cTabelaParametro  = "SigCdPac"

            *-- Programas e acoes do fChecaAcesso, transcritos do legado.
            THIS.this_cProgramaCusto   = "CUSCOMPO"
            THIS.this_cProgramaProduto = "SIGCDPRO"
            THIS.this_cAcaoInserir     = "INSERIR"
            THIS.this_cAcaoAlterar     = "ALTERAR"

            *-- Constantes de regra de negocio (CalcPreco / TotalPlan).
            THIS.this_nTpCalcPorMoeda    = 3
            THIS.this_nTpCalcSemAjuste   = 2
            THIS.this_nTpCalcCustoFeitio = 4
            THIS.this_nAtuCompIgnora     = 2
            THIS.this_nCalcCustoSemPeso  = 2
            THIS.this_nMtPrimaTipo1      = 1
            THIS.this_nMtPrimaTipo2      = 2
            THIS.this_nFiltroCustos      = 1
            THIS.this_nFatorUnitario     = 1
            THIS.this_cQtEqualNao        = "S"
            THIS.this_nRespCadSim        = 1
            THIS.this_cBloqueiaFracao    = "S"
            THIS.this_nAplsCusIgnora     = 1
            THIS.this_nDivMultMultiplica = 1
            THIS.this_nTpFtioEspecial    = 3

            *-- Constantes da operacao e do preco.
            THIS.this_nOperEntrada     = 1
            THIS.this_nOperSaida       = 2
            THIS.this_nOperPadrao      = 3
            THIS.this_cOperEntrada     = "E"
            THIS.this_cOperSaida       = "S"
            THIS.this_nPrecoPorCusto   = 2
            THIS.this_nPrecoPorVenda   = 1
            THIS.this_nPrecoEspecial   = 7
            THIS.this_nEPrecoLivre     = 2
            THIS.this_nLimiteUtilizas  = 10

            *-- InList(crSigCdOpe.CadProds, 1, 3, 4, 5) - lista, nao faixa.
            THIS.this_nCadProdPermitido1 = 1
            THIS.this_nCadProdPermitido2 = 3
            THIS.this_nCadProdPermitido3 = 4
            THIS.this_nCadProdPermitido4 = 5

            *-- Larguras originais das colunas de custo (Column4.Width = 100
            *-- e Column6.Width = 100 no dump).
            THIS.this_nLarguraColValor = 100
            THIS.this_nLarguraColTotal = 100

            *-- Larguras das partes de empdopnums char(29): 3 + 20 + 6 = 29.
            *-- A soma tem de fechar com a largura da coluna destino, senao a
            *-- chave posicional nao casa nenhum registro (regra #42).
            THIS.this_nTamEmps  = 3
            THIS.this_nTamDopes = 20
            THIS.this_nTamNumes = 6

            *-- Marcadores de tipo e rotulo das linhas de CsGrade.
            THIS.this_cTipoCusto   = "C"
            THIS.this_cTipoVenda   = "V"
            THIS.this_cRotuloCusto = "Custo"

            *-- Nomes dos TAGs dos indices dos cursores locais.
            THIS.this_cTagGrupoMoeda = "GruMoe"
            THIS.this_cTagOrdem      = "Ordem"
            THIS.this_cTagMats       = "mats"
            THIS.this_cTagDcompos    = "dcompos"
            THIS.this_cTagCpros      = "CPros"
            THIS.this_cTagDpros      = "DPros"

            *-- Aliases dos cursores proprios (PILAR 3).
            THIS.this_cCursorCompo        = "cursor_4c_Compo"
            THIS.this_cCursorCompoTmp     = "cursor_4c_CompoTmp"
            THIS.this_cCursorProduto      = "cursor_4c_Produto"
            THIS.this_cCursorSubCompo     = "cursor_4c_SubCompo"
            THIS.this_cCursorCompoOrig    = "cursor_4c_CompoOrig"
            THIS.this_cCursorMtPrima      = "cursor_4c_MtPrima"
            THIS.this_cCursorSubstituto   = "cursor_4c_Substituto"
            THIS.this_cCursorGrupo        = "cursor_4c_Grupo"
            THIS.this_cCursorMoeda        = "cursor_4c_Moeda"
            THIS.this_cCursorUnidade      = "cursor_4c_Unidade"
            THIS.this_cCursorUnidadeFator = "cursor_4c_UnidadeFator"
            THIS.this_cCursorSomaGrupo    = "cursor_4c_SomaGrupo"
            THIS.this_cCursorItemCompo    = "cursor_4c_ItemCompo"
            THIS.this_cCursorTotGrupo     = "cursor_4c_TotGrupo"
            THIS.this_cCursorTotGrupo2    = "cursor_4c_TotGrupo2"
            THIS.this_cCursorCsGrade      = "cursor_4c_CsGrade"
            THIS.this_cCursorTotGrupoLin  = "cursor_4c_TotGrupoLin"
            THIS.this_cCursorFeitio       = "cursor_4c_Feitio"
            THIS.this_cCursorFeitioItem   = "cursor_4c_FeitioItem"
            THIS.this_cCursorFeitioVenda  = "cursor_4c_FeitioVenda"
            THIS.this_cCursorTotTmp       = "cursor_4c_TotTmp"

            *-- Aliases dos cursores do form PAI (nomes do Fortyus mantidos).
            THIS.this_cCursorSubMvPai     = "CrSigSubMv"
            THIS.this_cCursorItemMvPai    = "crTpmMvItn"
            THIS.this_cCursorCabMvPai     = "TprMvCab"
            THIS.this_cCursorOperacaoPai  = "crSigCdOpe"
            THIS.this_cCursorDocumentoPai = "crSigOpCdd"
            THIS.this_cCursorParCustoPai  = "crSigCdPac"
            THIS.this_cCursorParGeralPai  = "crSigCdPam"
            THIS.this_cCursorGradePai     = "crGrade"

            *-- Mensagens do legado, montadas com CHR() (regra #4):
            *--   'Quantidade da Composicao nao pode ser negativo!'
            *--   'Peso da composicao nao pode ser negativo!'
            *--   'Composicao Invalida !!'
            *--   'Impossivel Informar Quantidade Fracionada para a Unidade (<un>).'
            *--   'Atualiza preco?'
            THIS.this_cMsgQtdeNegativa = "Quantidade da Composi" + CHR(231) + ;
                CHR(227) + "o n" + CHR(227) + "o pode ser negativo!"

            THIS.this_cMsgPesoNegativo = "Peso da composi" + CHR(231) + ;
                CHR(227) + "o n" + CHR(227) + "o pode ser negativo!"

            THIS.this_cMsgCompoInvalida = "Composi" + CHR(231) + CHR(227) + ;
                "o Inv" + CHR(225) + "lida !!"

            THIS.this_cMsgFracaoBloqueada = "Imposs" + CHR(237) + "vel Informar " + ;
                "Quantidade Fracionada para a Unidade "

            THIS.this_cMsgAtualizaPreco = "Atualiza pre" + CHR(231) + "o?"

            *-- Contexto recebido do form pai: tudo vazio ate o Init do form
            *-- repassar os argumentos.
            THIS.this_cCpros          = ""
            THIS.this_nCitem          = 0
            THIS.this_nCitens         = 0
            THIS.this_cCodTams        = ""
            THIS.this_nDataSessionPai = 0
            THIS.this_cModoEscolha    = ""
            THIS.this_cAntCPro        = ""
            THIS.this_cAntDesc        = ""
            THIS.this_nSaldo          = 0

            *-- Cabecalho e permissoes: o legado abre com os quatro valores em
            *-- zero e so depois os preenche a partir do produto e do item.
            THIS.this_nPcus               = 0
            THIS.this_nPcusn              = 0
            THIS.this_nPvensAnterior      = 0
            THIS.this_nPvensn             = 0
            THIS.this_nMkp                = 0
            THIS.this_cTagMkp             = ""
            THIS.this_lPermiteVerCusto    = .F.
            THIS.this_lPermiteCadPro      = .F.
            THIS.this_lPermiteConfirmar   = .F.
            THIS.this_lTemLinhaCorrente   = .F.
            THIS.this_lPermiteEditarGrade = .F.
            THIS.this_cDPro3s             = ""

            *-- Produto-pai (LocalPro).
            THIS.this_cProProduto  = ""
            THIS.this_nProPvens    = 0
            THIS.this_nProPcuss    = 0
            THIS.this_nProMargems  = 0
            THIS.this_cProCftiocs  = ""
            THIS.this_cProCftios   = ""
            THIS.this_nProCustofs  = 0
            THIS.this_nProPvideals = 0
            THIS.this_nProPesoMs   = 0
            THIS.this_nProPftiocs  = 0
            THIS.this_nProPftios   = 0
            THIS.this_cProMoecs    = ""
            THIS.this_cProMoepcs   = ""
            THIS.this_cProMoevs    = ""
            THIS.this_cProMoeCusfs = ""
            THIS.this_cProMoedas   = ""
            THIS.this_cProMftios   = ""
            THIS.this_nProMarkupA  = 0
            THIS.this_cProCgrus    = ""
            THIS.this_nProFcustos  = 0

            *-- Grupo do produto (crSigCdGrp).
            THIS.this_nGrpTpCalcPs   = 0
            THIS.this_nGrpAtuComps   = 0
            THIS.this_nGrpArredcs    = 0
            THIS.this_nGrpMarkAplics = 0
            THIS.this_cGrpMoeMrkaps  = ""
            THIS.this_cGrpDgrus      = ""
            THIS.this_nGrpCvEstims   = 0
            THIS.this_nGrpBPesos     = 0
            THIS.this_nGrpRespCads   = 0
            THIS.this_nGrpMtPrimas   = 0

            *-- Linha corrente da grade.
            THIS.this_cLinhaCpros  = ""
            THIS.this_cMats        = ""
            THIS.this_cDpros       = ""
            THIS.this_nQtds        = 0
            THIS.this_cUnicompos   = ""
            THIS.this_nPesos       = 0
            THIS.this_cCunips      = ""
            THIS.this_cMoeds       = ""
            THIS.this_cReffs       = ""
            THIS.this_nTotas       = 0
            THIS.this_cMatsubs     = ""
            THIS.this_cCidchaves   = ""
            THIS.this_nPcuss       = 0
            THIS.this_nTotascus    = 0
            THIS.this_cCgrus       = ""
            THIS.this_cCats        = ""
            THIS.this_cGrupos      = ""
            THIS.this_nOrdems      = 0
            THIS.this_cMatriz      = ""
            THIS.this_nPvens       = 0
            THIS.this_nChkInstalas = 0
            THIS.this_cEtiqs       = ""
            THIS.this_cTipos       = ""

            *-- Universo de substitutos (TmpSub).
            THIS.this_cSubMats      = ""
            THIS.this_cSubDcompos   = ""
            THIS.this_nSubPcompos   = 0
            THIS.this_cSubUnicompos = ""
            THIS.this_cSubMoeds     = ""
            THIS.this_cSubCunips    = ""

            *-- Catalogo de materia-prima (CrMtPrima).
            THIS.this_cMpCpros      = ""
            THIS.this_cMpDpros      = ""
            THIS.this_cMpDpro3s     = ""
            THIS.this_cMpCgrus      = ""
            THIS.this_nMpMontaDescs = 0
            THIS.this_nMpMtPrimas   = 0
            THIS.this_cMpTipos      = ""
            THIS.this_nMpCustos     = 0
            THIS.this_nMpPcuss      = 0
            THIS.this_cMpCunis      = ""
            THIS.this_cMpMoevs      = ""
            THIS.this_nMpPvens      = 0
            THIS.this_cMpCunips     = ""

            *-- Moeda e cotacoes. O Qtdeqs corrente nasce em 1, que eh o valor
            *-- neutro usado pelo legado quando nao ha moeda equivalente.
            THIS.this_cMoeCmoes       = ""
            THIS.this_cMoeDmoes       = ""
            THIS.this_cMoeMoeqs       = ""
            THIS.this_nMoeQtdeqs      = 0
            THIS.this_nCotCusto       = 0
            THIS.this_nCotPeso        = 0
            THIS.this_nCotVenda       = 0
            THIS.this_nCotCustoFinal  = 0
            THIS.this_nCotMoedaIdeal  = 0
            THIS.this_nCotFeitio      = 0
            THIS.this_nCotMaterial    = 0
            THIS.this_nQtdEquivalente = 1

            *-- Unidade.
            THIS.this_nUniFators     = 0
            THIS.this_cUniQtEqualps  = ""
            THIS.this_cUniBlqQtdFrac = ""
            THIS.this_cUniCunis      = ""

            *-- Feitio.
            THIS.this_cFtiCods     = ""
            THIS.this_nFtiAcrescs  = 0
            THIS.this_nFtiValors   = 0
            THIS.this_nFtiTpFtios  = 0
            THIS.this_cFtiMoedas   = ""
            THIS.this_nFtiAplsCus  = 0
            THIS.this_nFtiDivMults = 0
            THIS.this_cFtoCods     = ""
            THIS.this_cFtoCgrus    = ""
            THIS.this_cFtoCpros    = ""
            THIS.this_nFtoCoefs    = 0
            THIS.this_nFtoSeqs     = 0
            THIS.this_cFtoDgrus    = ""
            THIS.this_cFtoDpros    = ""
            THIS.this_cFeitioVenda = ""

            *-- Totalizacao.
            THIS.this_cTotGrupoGrupo    = ""
            THIS.this_nTotGrupoValGrupo = 0
            THIS.this_cTotGrupoMoeda    = ""
            THIS.this_nTotGrupoEstimado = 0
            THIS.this_cCsGradeTipos     = ""
            THIS.this_nCsGradeOrdem     = 0
            THIS.this_cCsGradeCpros     = ""
            THIS.this_cCsGradeDpros     = ""
            THIS.this_nCsGradeTotas     = 0
            THIS.this_nCsGradeCoefs     = 0
            THIS.this_nCsGradeValos     = 0
            THIS.this_nCsGradeTotalG    = 0
            THIS.this_nCsGradeAcumulas  = 0
            THIS.this_cTGrupoGrupo      = ""
            THIS.this_cTGrupoCpros      = ""
            THIS.this_cTGrupoMoeda      = ""
            THIS.this_nTGrupoValGrupo   = 0

            *-- Resultado do calculo.
            THIS.this_nCustoTotal       = 0
            THIS.this_nTotalQtde        = 0
            THIS.this_nCusto            = 0
            THIS.this_nFatorPeso        = 0
            THIS.this_nFatorMargem      = 0
            THIS.this_nValorFeitio      = 0
            THIS.this_nValorFeitioCusto = 0
            THIS.this_nCustoFinal       = 0
            THIS.this_nPrecoIdeal       = 0
            THIS.this_nPrecoIdealCv     = 0
            THIS.this_nFatorArredonda   = 0
            THIS.this_nValorAcumulado   = 0
            THIS.this_nValorFeitioAcum  = 0
            THIS.this_nCoeficiente      = 0
            THIS.this_nPacCalcCusts     = 0

            *-- Dados do movimento.
            THIS.this_cEmps          = ""
            THIS.this_cDopes         = ""
            THIS.this_nNumes         = 0
            THIS.this_cEmpDopNums    = ""
            THIS.this_nCodBarras     = 0
            THIS.this_cOpers         = ""
            THIS.this_nUnits         = 0
            THIS.this_nUniVals       = 0
            THIS.this_nUtilizas      = 0
            THIS.this_cOpeDopes      = ""
            THIS.this_nOpeNDopes     = 0
            THIS.this_nOpePrecoPs    = 0
            THIS.this_nOpeOpers      = 0
            THIS.this_cOpeOpePads    = ""
            THIS.this_nOpeCadProds   = 0
            THIS.this_nOpeItSituas   = 0
            THIS.this_nOpeEPrecos    = 0
            THIS.this_nIdentFixa     = 0
            THIS.this_lAutPrecoPai   = .F.
            THIS.this_lAtualizaPreco = .F.

            *-- Estado do dialogo.
            THIS.this_lConfirmado        = .F.
            THIS.this_nQtdeItens         = 0
            THIS.this_lUsouCompoOriginal = .F.

            *-- Estado de edicao herdado de BusinessBase: este dialogo nao
            *-- entra em edicao de registro de tabela.
            THIS.this_lEmEdicao       = .F.
            THIS.this_lNovoRegistro   = .F.
            THIS.this_lDadosAlterados = .F.
            THIS.this_cMensagemErro   = ""
            THIS.this_lErroExibido    = .F.

            loc_lResultado = .T.

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro("Erro ao inicializar SigSubCpBO:" + CHR(13) + ;
                    loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - Carrega as propriedades da LINHA CORRENTE da grade
    * (GRUPO E) a partir do cursor informado (tipicamente
    * THIS.this_cCursorCompo = "cursor_4c_Compo", equivalente ao LocalCompo
    * do legado).
    *
    * As colunas Etiqs/Tipos so existem quando a grade foi montada pelo
    * caminho alternativo (a partir de SigPrCpo - ver GRUPO E e
    * this_lUsouCompoOriginal); por isso levam guarda de TYPE() e nao
    * simplesmente SELECT direto, mesmo o cursor nascendo com a UNIAO das
    * colunas dos dois caminhos (regra dos forms OPERACIONAIS: ordem de
    * campos identica em todo CREATE CURSOR).
    *
    * SELECT (par_cAliasCursor) primeiro - nunca campo, que eh
    * sintaxe invalida em VFP9.
    *==========================================================================
    PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor) AND !EOF(par_cAliasCursor)
            SELECT (par_cAliasCursor)

            THIS.this_cLinhaCpros  = TratarNulo(cpros, "")
            THIS.this_cMats        = TratarNulo(mats, "")
            THIS.this_cDpros       = TratarNulo(dpros, "")
            THIS.this_nQtds        = TratarNulo(qtds, 0)
            THIS.this_cUnicompos   = TratarNulo(unicompos, "")
            THIS.this_nPesos       = TratarNulo(pesos, 0)
            THIS.this_cCunips      = TratarNulo(cunips, "")
            THIS.this_cMoeds       = TratarNulo(moeds, "")
            THIS.this_cReffs       = TratarNulo(reffs, "")
            THIS.this_nTotas       = TratarNulo(totas, 0)
            THIS.this_cMatsubs     = TratarNulo(matsubs, "")
            THIS.this_cCidchaves   = TratarNulo(cidchaves, "")
            THIS.this_nPcuss       = TratarNulo(pcuss, 0)
            THIS.this_nTotascus    = TratarNulo(totascus, 0)
            THIS.this_cCgrus       = TratarNulo(cgrus, "")
            THIS.this_cCats        = TratarNulo(cats, "")
            THIS.this_cGrupos      = TratarNulo(grupos, "")
            THIS.this_nOrdems      = TratarNulo(ordems, 0)
            THIS.this_cMatriz      = TratarNulo(matriz, "")
            THIS.this_nPvens       = TratarNulo(pvens, 0)
            THIS.this_nChkInstalas = TratarNulo(chkinstalas, 0)

            IF TYPE(par_cAliasCursor + ".etiqs") != "U"
                THIS.this_cEtiqs = TratarNulo(etiqs, "")
            ELSE
                THIS.this_cEtiqs = ""
            ENDIF

            IF TYPE(par_cAliasCursor + ".tipos") != "U"
                THIS.this_cTipos = TratarNulo(tipos, "")
            ELSE
                THIS.this_cTipos = ""
            ENDIF

            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Inserir / Atualizar / ExecutarExclusao - NAO sobrescritos.
    *
    * Reafirmando o que o Init ja documenta: nesta tela TODO destino de
    * escrita do legado eh CURSOR do form PAI (CrSigSubMv no Scan do
    * btnConfirmar, e crGrade devolvido ao fechar) - o acesso a SigSubCp e as
    * demais tabelas auxiliares (SigPrCpo, SigCdPro, SigCdGrp, SigCdMoe,
    * SigCdUni, SigPrFti, SigPrFto, SigCdPac) eh 100% Select em todo o
    * comportamento analisado (comportamento.json nao lista nenhum
    * Insert/Update/Delete contra tabela real, so contra cursores locais
    * como TotGrupo/LocalCompo). Quem persiste em tabela eh o form PAI, via
    * calc_valite(), depois que este dialogo fecha. O comportamento padrao
    * herdado de BusinessBase (recusar a gravacao e reportar pelo
    * ExibirFalha do Salvar) ja eh o correto aqui - sobrescrever esses tres
    * metodos significaria inventar persistencia que o legado nao tem.
    *==========================================================================

    *==========================================================================
    * ObterDescricaoProduto - consulta pontual usada pelo
    * FormSigSubCp.BtnCadProClick (Fase 4) quando o usuario gera um
    * codigo de produto novo via FormSigOpRef. Transcricao do legado
    * (btnCadPro.Click):
    *   lStrQuery = [Select cpros, dpros From SigCdPro Where CPros = '<cod>']
    *   If ThisForm.poDataMgr.SqlExecute(lStrQuery,'LocalPro') < 1
    *       MessageBox('Favor Reinicializar o Processo!!!', ...)
    *   EndIf
    * Devolve "" quando o produto nao for encontrado - quem chama decide
    * como reagir (o Form exibe o aviso do legado, sem duplicar o SQL).
    *==========================================================================
    PROCEDURE ObterDescricaoProduto(par_cCodigo)
        LOCAL loc_cDescricao, loc_nResultado

        loc_cDescricao = ""

        IF USED("cursor_4c_CadProTmp")
            USE IN cursor_4c_CadProTmp
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, ;
            "SELECT cpros, dpros FROM SigCdPro WHERE CPros = " + EscaparSQL(par_cCodigo), ;
            "cursor_4c_CadProTmp")

        IF loc_nResultado >= 1 AND USED("cursor_4c_CadProTmp")
            loc_cDescricao = TratarNulo(cursor_4c_CadProTmp.dpros, "")
        ENDIF

        IF USED("cursor_4c_CadProTmp")
            USE IN cursor_4c_CadProTmp
        ENDIF

        RETURN loc_cDescricao
    ENDPROC

    *==========================================================================
    * CarregarCatalogoMateriaPrima - Popula cursor_4c_MtPrima (CrMtPrima do
    * legado), o catalogo de materia-prima usado pelos lookups de Material
    * da grade (Fase 6 - Column1/Column2). Transcrito do Init legado:
    *   Select a.CPros, a.DPros, a.DPro3s, a.CGrus, a.MontaDescs, b.MtPrimas,
    *          Space(20) as Tipos, 1 as Custos, a.pcuss, a.cunis, a.moevs,
    *          a.pvens, a.CuniPs
    *     From SigCdPro a, SigCdGrp b
    *    Where a.CGrus = b.CGrus And b.MtPrimas In(1, 2)
    *    Order By a.CPros
    *   Index On DPros Tag DPros / Index On CPros Tag CPros
    * O filtro MtPrimas In(1,2) eh regra de negocio - define quais grupos
    * sao materia-prima. So depende de gnConnHandle, nao de cursor nenhum
    * do form PAI - pode popular independente da integracao da Fase 7-8.
    *==========================================================================
    PROCEDURE CarregarCatalogoMateriaPrima()
        LOCAL loc_cCursor, loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        loc_cCursor = THIS.this_cCursorMtPrima

        IF USED(loc_cCursor)
            IF CURSORGETPROP("Buffering", loc_cCursor) > 1
                TABLEREVERT(.T., loc_cCursor)
            ENDIF
            USE IN (loc_cCursor)
        ENDIF

        loc_cSQL = "SELECT a.CPros, a.DPros, a.DPro3s, a.CGrus, a.MontaDescs, " + ;
            "b.MtPrimas, SPACE(20) AS Tipos, 1 AS Custos, a.pcuss, a.cunis, " + ;
            "a.moevs, a.pvens, a.CuniPs " + ;
            "FROM SigCdPro a, SigCdGrp b " + ;
            "WHERE a.CGrus = b.CGrus AND b.MtPrimas IN (" + ;
            TRANSFORM(THIS.this_nMtPrimaTipo1) + ", " + TRANSFORM(THIS.this_nMtPrimaTipo2) + ") " + ;
            "ORDER BY a.CPros"

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)

        IF loc_nResultado >= 0 AND USED(loc_cCursor)
            SELECT (loc_cCursor)
            INDEX ON DPros TAG (THIS.this_cTagDpros)
            INDEX ON CPros TAG (THIS.this_cTagCpros)
            GO TOP
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarSubstitutosCadastrados - Popula cursor_4c_SubCompo (crSigSubCp
    * do legado), o universo de substituicoes JA CADASTRADAS para o produto
    * corrente. Transcrito do Init legado:
    *   Select * From SigSubCp Where CPros = '<lcpro>' Order By Mats
    *==========================================================================
    PROCEDURE CarregarSubstitutosCadastrados()
        LOCAL loc_cCursor, loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        loc_cCursor = THIS.this_cCursorSubCompo

        IF USED(loc_cCursor)
            IF CURSORGETPROP("Buffering", loc_cCursor) > 1
                TABLEREVERT(.T., loc_cCursor)
            ENDIF
            USE IN (loc_cCursor)
        ENDIF

        loc_cSQL = "SELECT * FROM SigSubCp WHERE CPros = " + ;
            EscaparSQL(THIS.this_cCpros) + " ORDER BY Mats"

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)

        IF loc_nResultado >= 0 AND USED(loc_cCursor)
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarComposicaoOriginal - Popula cursor_4c_CompoOrig (TmpCompo do
    * legado), a composicao ORIGINAL do produto. Transcrito do Init legado:
    *   Select a.*, c.chkInstalas From SigPrCpo a
    *     Inner Join SigCdPro b On a.Mats = b.Cpros
    *     Inner Join SigCdGrp c On b.Cgrus = c.Cgrus
    *    Where a.CPros = '<lcpro>' Order By a.Mats
    *==========================================================================
    PROCEDURE CarregarComposicaoOriginal()
        LOCAL loc_cCursor, loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        loc_cCursor = THIS.this_cCursorCompoOrig

        IF USED(loc_cCursor)
            IF CURSORGETPROP("Buffering", loc_cCursor) > 1
                TABLEREVERT(.T., loc_cCursor)
            ENDIF
            USE IN (loc_cCursor)
        ENDIF

        loc_cSQL = "SELECT a.*, c.chkInstalas FROM SigPrCpo a " + ;
            "INNER JOIN SigCdPro b ON a.Mats = b.Cpros " + ;
            "INNER JOIN SigCdGrp c ON b.Cgrus = c.Cgrus " + ;
            "WHERE a.CPros = " + EscaparSQL(THIS.this_cCpros) + " ORDER BY a.Mats"

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)

        IF loc_nResultado >= 0 AND USED(loc_cCursor)
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * MontarUniversoSubstitutos - Monta cursor_4c_Substituto (TmpSub do
    * legado), usado pelo lookup de Material/Descricao quando a linha
    * corrente tem matsubs preenchido. Transcrito do dump
    * (Column1.Text1.Valid e Column2.Text1.Valid):
    *   Select mats, dcompos, pcompos, unicompos, moeds, CuniPs
    *     from crSigSubCp where matsubs = <matsubs>
    *   union
    *   Select mats, dcompos, pcompos, unicompos, moeds, CuniPs
    *     from TmpCompo  where mats    = <matsubs>
    *   into cursor TmpSub
    * Indexado por mats E por dcompos - os lookups das colunas 1 e 2
    * pesquisam por tags diferentes (regra #34 - SELECT VFP local com
    * variavel: m. nao se aplica aqui, par_cMatsubs entra so dentro do
    * WHERE de um SELECT local, nao em expressao solta).
    *==========================================================================
    PROCEDURE MontarUniversoSubstitutos(par_cMatsubs)
        LOCAL loc_cCursor, loc_cCursorSub, loc_cCursorOrig, loc_lSucesso
        loc_lSucesso = .F.

        loc_cCursor     = THIS.this_cCursorSubstituto
        loc_cCursorSub  = THIS.this_cCursorSubCompo
        loc_cCursorOrig = THIS.this_cCursorCompoOrig

        IF USED(loc_cCursor)
            USE IN (loc_cCursor)
        ENDIF

        IF USED(loc_cCursorSub) AND USED(loc_cCursorOrig)
            SELECT mats, dcompos, pcompos, unicompos, moeds, CuniPs ;
                FROM (loc_cCursorSub) WHERE matsubs == par_cMatsubs ;
                UNION ;
                SELECT mats, dcompos, pcompos, unicompos, moeds, CuniPs ;
                FROM (loc_cCursorOrig) WHERE mats == par_cMatsubs ;
                INTO CURSOR (loc_cCursor)

            IF USED(loc_cCursor)
                SELECT (loc_cCursor)
                INDEX ON mats    TAG (THIS.this_cTagMats)
                INDEX ON dcompos TAG (THIS.this_cTagDcompos)
                loc_lSucesso = .T.
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarProdutoPai - Popula cursor_4c_Produto (LocalPro do legado) e
    * espelha as 20 colunas no GRUPO C. Transcrito do Init legado:
    *
    *   lcQuery = Select a.CPros, a.PVens, a.Pcuss, a.margems, a.Cftiocs,
    *             a.Cftios, a.custofs, a.pvideals, a.PesoMs, a.pftiocs,
    *             a.pftios, a.Moecs, a.Moepcs, a.Moevs, a.MoeCusfs,
    *             a.Moedas, a.Mftios, a.MarkupA, a.cgrus, a.Fcustos
    *               From SigCdPro a Where a.CPros = <lcpro>
    *   thisform.poDataMgr.sqlexecute(lcquery, LocalPro)
    *
    * As 20 colunas foram conferidas uma a uma em docs\schema.sql (UTF-16,
    * Get-Content -Raw - regra #14): todas existem em SigCdPro.
    *
    * As propriedades pcuss / pvens / margems sao o que o painel de preco
    * exibe na abertura (BOParaForm do Form); as outras 17 sao insumo do
    * CalcPreco, que depende dos cursores do form PAI e das cotacoes do dia
    * (ver RecalcularCustoComposicao no Form) - ficam carregadas aqui para
    * que o calculo, quando entrar, nao precise repetir a consulta.
    *==========================================================================
    PROCEDURE CarregarProdutoPai()
        LOCAL loc_cCursor, loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cCursor = THIS.this_cCursorProduto

            IF USED(loc_cCursor)
                IF CURSORGETPROP("Buffering", loc_cCursor) > 1
                    TABLEREVERT(.T., loc_cCursor)
                ENDIF
                USE IN (loc_cCursor)
            ENDIF

            loc_cSQL = "SELECT a.CPros, a.PVens, a.Pcuss, a.margems, a.Cftiocs, " + ;
                "a.Cftios, a.custofs, a.pvideals, a.PesoMs, a.pftiocs, " + ;
                "a.pftios, a.Moecs, a.Moepcs, a.Moevs, a.MoeCusfs, " + ;
                "a.Moedas, a.Mftios, a.MarkupA, a.cgrus, a.Fcustos " + ;
                "FROM " + THIS.this_cTabelaProduto + " a " + ;
                "WHERE a.CPros = " + EscaparSQL(THIS.this_cCpros)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)

            IF loc_nResultado >= 0 AND USED(loc_cCursor)
                SELECT (loc_cCursor)
                GO TOP

                IF !EOF()
                    THIS.this_cProProduto  = TratarNulo(CPros, "")
                    THIS.this_nProPvens    = TratarNulo(PVens, 0)
                    THIS.this_nProPcuss    = TratarNulo(Pcuss, 0)
                    THIS.this_nProMargems  = TratarNulo(margems, 0)
                    THIS.this_cProCftiocs  = TratarNulo(Cftiocs, "")
                    THIS.this_cProCftios   = TratarNulo(Cftios, "")
                    THIS.this_nProCustofs  = TratarNulo(custofs, 0)
                    THIS.this_nProPvideals = TratarNulo(pvideals, 0)
                    THIS.this_nProPesoMs   = TratarNulo(PesoMs, 0)
                    THIS.this_nProPftiocs  = TratarNulo(pftiocs, 0)
                    THIS.this_nProPftios   = TratarNulo(pftios, 0)
                    THIS.this_cProMoecs    = TratarNulo(Moecs, "")
                    THIS.this_cProMoepcs   = TratarNulo(Moepcs, "")
                    THIS.this_cProMoevs    = TratarNulo(Moevs, "")
                    THIS.this_cProMoeCusfs = TratarNulo(MoeCusfs, "")
                    THIS.this_cProMoedas   = TratarNulo(Moedas, "")
                    THIS.this_cProMftios   = TratarNulo(Mftios, "")
                    THIS.this_nProMarkupA  = TratarNulo(MarkupA, 0)
                    THIS.this_cProCgrus    = TratarNulo(cgrus, "")
                    THIS.this_nProFcustos  = TratarNulo(Fcustos, 0)
                ENDIF

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Falha ao carregar o produto " + ;
                    ALLTRIM(THIS.this_cCpros) + CHR(13) + CapturarErroSQL()
                MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o (LocalPro)")
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Produto")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarContextoDoPai - Le os CURSORES DO FORM PAI (compartilhados pela
    * data session - ver cabecalho do Form) e espelha nas propriedades do
    * GRUPO M. Transcrito do Init legado, que consulta os quatro cursores
    * DIRETO, sem guarda:
    *
    *   crSigCdOpe -> nDopes / PrecoPs / Opers / OpePads / CadProds /
    *                 ItSituas / EPrecos / Dopes
    *   crTpmMvItn -> citens (lcitem = crTpmMvItn.citens) / units /
    *                 Utilizas / codbarras / Opers
    *   TprMvCab   -> Emps / Dopes / Numes
    *   crSigOpCdd -> nIdentFixa
    *   ParentForm -> lAutPreco
    *
    * ATENCAO ao par citens x pcitem: o legado guarda o PARAMETRO recebido em
    * thisform.citem (this_nCitem, usado para GRAVAR cItem2 no Confirmar) e
    * usa o citens DO CURSOR como filtro da CARGA (this_nCitens). Sao dois
    * valores distintos de proposito - o comentario &&pcitem no dump marca
    * exatamente a troca que o autor fez. Unificar os dois carregaria a
    * composicao de outro item.
    *
    * Aqui, ao contrario do legado, cada leitura e guardada por USED(): o
    * form PAI real desta tela ainda nao foi migrado neste projeto, e sem a
    * guarda o Init da tela estouraria "Alias not found" e o dialogo nao
    * abriria. O que falta vira avaliacao de permissao negativa em
    * ResolverPermissoes, nunca valor chutado.
    *
    * PUBLIC - chamado pelo InicializarForm do Form (regra #51).
    *==========================================================================
    PROCEDURE CarregarContextoDoPai(par_oParentForm)
        LOCAL loc_cOpe, loc_cItn, loc_cCab, loc_cCdd, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cOpe = THIS.this_cCursorOperacaoPai
            loc_cItn = THIS.this_cCursorItemMvPai
            loc_cCab = THIS.this_cCursorCabMvPai
            loc_cCdd = THIS.this_cCursorDocumentoPai

            IF USED(loc_cOpe) AND !EOF(loc_cOpe)
                SELECT (loc_cOpe)
                THIS.this_cOpeDopes    = TratarNulo(Dopes, "")
                THIS.this_nOpeNDopes   = TratarNulo(nDopes, 0)
                THIS.this_nOpePrecoPs  = TratarNulo(PrecoPs, 0)
                THIS.this_nOpeOpers    = TratarNulo(Opers, 0)
                THIS.this_cOpeOpePads  = TratarNulo(OpePads, "")
                THIS.this_nOpeCadProds = TratarNulo(CadProds, 0)
                THIS.this_nOpeItSituas = TratarNulo(ItSituas, 0)
                THIS.this_nOpeEPrecos  = TratarNulo(EPrecos, 0)
            ENDIF

            IF USED(loc_cItn) AND !EOF(loc_cItn)
                SELECT (loc_cItn)
                *-- lcitem = crTpmMvItn.citens - filtro da CARGA, distinto do
                *-- pcitem recebido (this_nCitem), que grava cItem2.
                THIS.this_nCitens    = TratarNulo(citens, 0)
                THIS.this_nUnits     = TratarNulo(units, 0)
                THIS.this_nUtilizas  = TratarNulo(Utilizas, 0)
                THIS.this_nCodBarras = TratarNulo(codbarras, 0)
                THIS.this_cOpers     = TratarNulo(Opers, "")
            ENDIF

            IF USED(loc_cCab) AND !EOF(loc_cCab)
                SELECT (loc_cCab)
                THIS.this_cEmps  = TratarNulo(Emps, "")
                THIS.this_cDopes = TratarNulo(Dopes, "")
                THIS.this_nNumes = TratarNulo(Numes, 0)

                *-- Chave POSICIONAL de SigSubMv (char(29) = 3 + 20 + 6): o
                *-- padding FAZ PARTE da chave, nunca ALLTRIM nas partes
                *-- (regra #42). Mesma montagem do Confirmar - aqui ela fica
                *-- guardada para quem precisar da chave sem reler o cursor.
                THIS.this_cEmpDopNums = PADR(THIS.this_cEmps, THIS.this_nTamEmps) + ;
                    PADR(THIS.this_cDopes, THIS.this_nTamDopes) + ;
                    STR(THIS.this_nNumes, THIS.this_nTamNumes)
            ENDIF

            IF USED(loc_cCdd) AND !EOF(loc_cCdd)
                SELECT (loc_cCdd)
                THIS.this_nIdentFixa = TratarNulo(nIdentFixa, 0)
            ENDIF

            *-- ParentForm.lAutPreco: primeira das tres alternativas que
            *-- autorizam a pergunta "Atualiza preco?" no Confirmar. O nome
            *-- do legado e o do PILAR 3 sao aceitos nesta ordem, porque o
            *-- form chamador pode ser legado (wrapper de VCX) ou migrado.
            IF VARTYPE(par_oParentForm) = "O" AND !ISNULL(par_oParentForm)
                IF PEMSTATUS(par_oParentForm, "lAutPreco", 5)
                    THIS.this_lAutPrecoPai = ConverterParaLogico(par_oParentForm.lAutPreco)
                ELSE
                    IF PEMSTATUS(par_oParentForm, "this_lAutPreco", 5)
                        THIS.this_lAutPrecoPai = ConverterParaLogico(par_oParentForm.this_lAutPreco)
                    ENDIF
                ENDIF
            ENDIF

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Contexto do Movimento")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ResolverPermissoes - APURA as quatro permissoes da tela e GRAVA no BO.
    * Transcrito do Init legado:
    *
    *   container1.Visible = fChecaAcesso(padl(crSigCdOpe.nDopes,8,0), CUSCOMPO)
    *
    *   With ThisForm.btnCadPro
    *     llVis = (InList(crSigCdOpe.CadProds,1,3,4,5)) And
    *             fChecaAcesso(SIGCDPRO, INSERIR) And
    *             InList(ThisForm.ParentForm.Op_Escolha, INSERIR, ALTERAR)
    *     .Enabled = llVis
    *   Endwith
    *
    *   cntBotoes.btnConfirmar.Enabled = InList(ParentForm.Op_Escolha, INSERIR, ALTERAR)
    *   cmdgSubCp.When  -> Inlist(ThisForm.pcEscolha, INSERIR, ALTERAR)
    *
    * As TRES condicoes do btnCadPro COMPOEM - descartar qualquer uma libera
    * o botao indevidamente.
    *
    * O resultado fica NO BO (fonte unica) e so depois eh aplicado nos
    * controles por AjustarBotoesPorModo/HabilitarCampos do Form. Guardar em
    * variavel LOCAL e aplicar direto no .Enabled deixaria as properties
    * mortas - e flag de BO que ninguem escreve vale .F. para sempre,
    * desligando em silencio os botoes que sao a razao de ser da tela.
    *
    * fChecaAcesso EXISTE (Framework\sigacess.PRG, carregada por config.prg)
    * e consulta SigCdAcu no SQL Server. Por isso a chamada eh pulada em
    * modo de teste/validacao de UI: ali nao ha conexao e a funcao PENDURA
    * dentro do CREATEOBJECT do form. Pulando, as duas permissoes que
    * dependem dela ficam no default .F. - a tela abre e nenhuma acao eh
    * liberada por engano.
    *
    * PUBLIC - chamado pelo InicializarForm do Form (regra #51).
    *==========================================================================
    PROCEDURE ResolverPermissoes()
        LOCAL loc_lModoEdita, loc_lCadProdOpe, loc_cProgOpe, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            *-- InList(pcEscolha, INSERIR, ALTERAR) - o MESMO predicado que o
            *-- legado usa no btnCadPro, no btnConfirmar e no When do
            *-- cmdgSubCp. Avaliado UMA vez, para os tres nao divergirem.
            loc_lModoEdita = INLIST(UPPER(ALLTRIM(THIS.this_cModoEscolha)), ;
                THIS.this_cAcaoInserir, THIS.this_cAcaoAlterar)

            *-- InList(crSigCdOpe.CadProds, 1, 3, 4, 5) - os quatro valores
            *-- TRANSCRITOS do dump (o 2 fica de fora de proposito).
            loc_lCadProdOpe = INLIST(THIS.this_nOpeCadProds, ;
                THIS.this_nCadProdPermitido1, THIS.this_nCadProdPermitido2, ;
                THIS.this_nCadProdPermitido3, THIS.this_nCadProdPermitido4)

            THIS.this_lPermiteConfirmar   = loc_lModoEdita
            THIS.this_lPermiteEditarGrade = loc_lModoEdita
            THIS.this_lPermiteCadPro      = loc_lCadProdOpe AND loc_lModoEdita
            THIS.this_lPermiteVerCusto    = .F.

            IF !(TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) AND ;
                    !(TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)

                *-- padl(crSigCdOpe.nDopes, 8, 0) do legado. STR + ALLTRIM
                *-- antes do PADL para a conversao do numeric(4,0) ser
                *-- explicita (PADL sobre numerico deixa o resultado a cargo
                *-- do SET FIXED/DECIMALS corrente).
                loc_cProgOpe = PADL(ALLTRIM(STR(THIS.this_nOpeNDopes, 8, 0)), 8, "0")

                THIS.this_lPermiteVerCusto = ConverterParaLogico( ;
                    fChecaAcesso(loc_cProgOpe, THIS.this_cProgramaCusto))

                THIS.this_lPermiteCadPro = THIS.this_lPermiteCadPro AND ;
                    ConverterParaLogico(fChecaAcesso(THIS.this_cProgramaProduto, ;
                        THIS.this_cAcaoInserir))
            ENDIF

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Resolver Permiss" + CHR(245) + "es")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * AtualizarLinhaCorrente - Return !Eof(LocalCompo), o When do btnCadPro.
    * Separado de ResolverPermissoes de proposito: o When do legado eh
    * reavaliado a CADA mudanca de linha, e ResolverPermissoes consulta o
    * SQL Server (fChecaAcesso) - reunir os dois faria a tela consultar
    * permissao a cada clique na grade.
    *
    * PUBLIC - chamado por AjustarBotoesPorModo do Form (regra #51).
    *==========================================================================
    PROCEDURE AtualizarLinhaCorrente()
        LOCAL loc_cCursor

        loc_cCursor = THIS.this_cCursorCompo

        THIS.this_lTemLinhaCorrente = USED(loc_cCursor) AND !EOF(loc_cCursor)

        RETURN THIS.this_lTemLinhaCorrente
    ENDPROC

    *==========================================================================
    * CarregarComposicaoDoItem - Popula cursor_4c_Compo (LocalCompo do
    * legado), a grade da tela. O legado tem DOIS caminhos, e o segundo so
    * roda quando o primeiro nao traz linha nenhuma:
    *
    * CAMINHO 1 (SELECT VFP local sobre cursores) - a composicao JA
    * SUBSTITUIDA deste item de movimento:
    *   Select a.CPros, a.Mats, a.DPros, a.Qtds, a.cunis as UniCompos,
    *          a.Pesos, a.CuniPs, a.Moevs as Moeds, Space(15) as Reffs,
    *          a.Totas, a.matsubs, a.cidchaves,
    *          Nvl(Nvl(a.units,b.pcompos),c.pcuss) as pcuss,
    *          a.Qtds * Nvl(Nvl(a.units,b.pcompos),c.pcuss) as Totascus,
    *          c.cgrus, a.cats, a.grupos, a.ordems, a.Matriz,
    *          Nvl(c.pvens,0) as pvens, b.chkInstalas
    *     from CrSigSubMv a
    *     left join TmpCompo  b on a.cpros=b.cpros and a.mats=b.mats
    *     left join crMtPrima c on c.cpros = a.mats
    *    where a.cItem2 = lcitem and a.cpros = lcpro into cursor LocalCompo READWRITE
    *
    * CAMINHO 2 (SQLEXEC) - If Reccount(LocalCompo) = 0: a composicao
    * ORIGINAL do produto, substituida pelo TAMANHO informado quando houver
    * registro em SigSubCp para aquele CodTams (comentario do proprio
    * legado: "Tiago - 29/04/2013 - Icaro - Alterado para buscar a
    * composicao substituida pelo tamanho informa, caso nao tenho ai pega da
    * composicao original"), fechando com
    *   Replace all matsubs with <vazio> for IsNull(matsubs) in LocalCompo
    *
    * O Nvl ANINHADO do caminho 1 eh uma CASCATA DE PRECEDENCIA (preco do
    * item de movimento, senao o da composicao original, senao o da
    * materia-prima) e o Totascus usa a MESMA cascata - transcritos como
    * estao, sem simplificar: trocar a ordem gravaria custo errado em
    * silencio (regra #17).
    *
    * As duas consultas produzem conjuntos de colunas DIFERENTES (o caminho
    * 1 traz Totas/cidchaves, o 2 traz Etiqs/Tipos) - por isso o
    * CREATE CURSOR do Form declara a UNIAO das duas listas e a carga entra
    * por cursor TEMPORARIO + ZAP + APPEND FROM DBF(), que casa por NOME e
    * deixa em branco a coluna que o caminho escolhido nao trouxe. Esse
    * desvio pelo temporario tambem eh o que PRESERVA RecordSource,
    * ControlSource e CurrentControl do grid: SQLEXEC/SELECT INTO CURSOR
    * direto no alias da grade zeraria o ColumnCount e a grade viraria um
    * retangulo branco.
    *
    * As colunas do caminho 2 foram conferidas em docs\schema.sql (UTF-16,
    * regra #14): SigPrCpo, SigCdPro, SigSubCp e SigCdGrp tem todas.
    *
    * PUBLIC - chamado por CarregarLista do Form (regra #51).
    *==========================================================================
    PROCEDURE CarregarComposicaoDoItem()
        LOCAL loc_cCursor, loc_cTmp, loc_cSubMv, loc_cOrig, loc_cMtPrima, ;
            loc_cSQL, loc_nResultado, loc_nCitens, loc_cCpros, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            loc_cCursor  = THIS.this_cCursorCompo
            loc_cTmp     = THIS.this_cCursorCompoTmp
            loc_cSubMv   = THIS.this_cCursorSubMvPai
            loc_cOrig    = THIS.this_cCursorCompoOrig
            loc_cMtPrima = THIS.this_cCursorMtPrima

            THIS.this_lUsouCompoOriginal = .F.

            IF USED(loc_cTmp)
                IF CURSORGETPROP("Buffering", loc_cTmp) > 1
                    TABLEREVERT(.T., loc_cTmp)
                ENDIF
                USE IN (loc_cTmp)
            ENDIF

            *-- Filtros do caminho 1. Variavel LOCAL referenciada dentro de
            *-- SELECT VFP local EXIGE o prefixo m. - sem ele o VFP resolve o
            *-- identificador como COLUNA e estoura "Column is not found".
            loc_nCitens = THIS.this_nCitens
            loc_cCpros  = THIS.this_cCpros

            IF USED(loc_cSubMv) AND USED(loc_cOrig) AND USED(loc_cMtPrima)
                SELECT a.CPros, a.Mats, a.DPros, a.Qtds, a.cunis AS UniCompos, ;
                       a.Pesos, a.CuniPs, a.Moevs AS Moeds, SPACE(15) AS Reffs, ;
                       a.Totas, a.matsubs, a.cidchaves, ;
                       NVL(NVL(a.units, b.pcompos), c.pcuss) AS pcuss, ;
                       a.Qtds * NVL(NVL(a.units, b.pcompos), c.pcuss) AS Totascus, ;
                       c.cgrus, a.cats, a.grupos, a.ordems, a.Matriz, ;
                       NVL(c.pvens, 0) AS pvens, b.chkInstalas ;
                    FROM (loc_cSubMv) a ;
                    LEFT JOIN (loc_cOrig) b ON a.cpros = b.cpros AND a.mats = b.mats ;
                    LEFT JOIN (loc_cMtPrima) c ON c.cpros = a.mats ;
                    WHERE a.cItem2 = m.loc_nCitens AND a.cpros = m.loc_cCpros ;
                    INTO CURSOR (loc_cTmp) READWRITE
            ENDIF

            *-- If Reccount(LocalCompo) = 0 do legado. Cursor inexistente
            *-- entra no MESMO ramo: o form PAI desta tela ainda nao foi
            *-- migrado, e sem CrSigSubMv o caminho 1 nao traz linha alguma -
            *-- que eh exatamente a condicao que o legado testa.
            IF !USED(loc_cTmp) OR RECCOUNT(loc_cTmp) = 0
                IF USED(loc_cTmp)
                    USE IN (loc_cTmp)
                ENDIF

                loc_cSQL = "SELECT DISTINCT a.CPros, a.Mats, b.DPros, a.UniCompos, " + ;
                    "a.CuniPs, b.Moevs AS Moeds, a.Etiqs, b.Reffs, a.Tipos, " + ;
                    "c.matsubs, a.pcompos AS pcuss, b.cgrus, a.cats, a.grupos, " + ;
                    "a.ordems, a.Matriz, b.pvens, d.chkInstalas, " + ;
                    "CASE WHEN c.Qtds IS NULL THEN a.Qtds ELSE c.Qtds END AS Qtds, " + ;
                    "CASE WHEN c.Pesos IS NULL THEN a.Pesos ELSE c.Pesos END AS Pesos, " + ;
                    "CASE WHEN c.Qtds IS NULL THEN (a.Qtds * a.pcompos) " + ;
                    "ELSE (c.Qtds * a.pcompos) END AS Totascus " + ;
                    "FROM " + THIS.this_cTabelaCompo + " a " + ;
                    "INNER JOIN " + THIS.this_cTabelaProduto + " b ON a.Mats = b.CPros " + ;
                    "LEFT JOIN " + THIS.this_cTabelaSubCompo + " c " + ;
                    "ON a.mats = c.matsubs AND a.cpros = c.cpros " + ;
                    "AND c.CodTams = " + EscaparSQL(THIS.this_cCodTams) + " " + ;
                    "INNER JOIN " + THIS.this_cTabelaGrupo + " d ON b.Cgrus = d.Cgrus " + ;
                    "WHERE a.CPros = " + EscaparSQL(THIS.this_cCpros) + " " + ;
                    "ORDER BY a.Mats"

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cTmp)

                IF loc_nResultado >= 0 AND USED(loc_cTmp)
                    THIS.this_lUsouCompoOriginal = .T.

                    *-- Replace all matsubs with <vazio> for IsNull(matsubs)
                    SELECT (loc_cTmp)
                    REPLACE ALL matsubs WITH "" FOR ISNULL(matsubs)
                ELSE
                    THIS.this_cMensagemErro = "Falha ao carregar a composi" + CHR(231) + ;
                        CHR(227) + "o do produto " + ALLTRIM(THIS.this_cCpros) + ;
                        CHR(13) + CapturarErroSQL()
                    MsgErro(THIS.this_cMensagemErro, "Falha na Conex" + CHR(227) + "o (LocalCompo)")
                ENDIF
            ENDIF

            *-- ZAP + APPEND FROM DBF() no alias da grade: preserva
            *-- RecordSource/ControlSource/CurrentControl do grid, que um
            *-- SELECT INTO CURSOR direto destruiria.
            IF USED(loc_cCursor)
                SELECT (loc_cCursor)
                ZAP

                IF USED(loc_cTmp) AND RECCOUNT(loc_cTmp) > 0
                    SELECT (loc_cCursor)
                    APPEND FROM DBF(loc_cTmp)
                ENDIF

                SELECT (loc_cCursor)
                GO TOP

                THIS.this_nQtdeItens = RECCOUNT(loc_cCursor)
                loc_lSucesso = .T.
            ENDIF

            IF USED(loc_cTmp)
                USE IN (loc_cTmp)
            ENDIF

            THIS.AtualizarLinhaCorrente()
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Erro ao Carregar Composi" + CHR(231) + CHR(227) + "o")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria - Devolve a chave primaria da linha corrente
    * (SigSubCp.cidchaves char(20), constraint pk_sigsubcp), usada pela
    * auditoria de BusinessBase.
    *
    * PADR ate 20 porque a coluna eh char(20) e a propriedade pode ter sido
    * carregada com ALLTRIM - a chave do Fortyus eh posicional (regra #42).
    * Chave vazia devolve string vazia, sem padding, para nao registrar 20
    * espacos como se fossem uma chave valida.
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave

        loc_cChave = ALLTRIM(NVL(THIS.this_cCidchaves, ""))

        IF EMPTY(loc_cChave)
            loc_cChave = ""
        ELSE
            loc_cChave = PADR(loc_cChave, 20)
        ENDIF

        RETURN loc_cChave
    ENDPROC

ENDDEFINE
