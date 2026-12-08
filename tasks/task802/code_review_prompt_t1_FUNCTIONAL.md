# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (2)
- [METODO-INEXISTENTE] Metodo 'THIS.EhLinhaIncompleta()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [GRID-WITH] Bloco WITH loc_oGrid define .RecordSource E acessa .Column dentro do mesmo WITH. Isso causa 'Unknown member COLUMN1' porque colunas nao sao criadas imediatamente dentro de WITH. SOLUCAO: Mover .RecordSource e .ColumnCount para FORA do WITH (usar referencia explicita: loc_oGrid.RecordSource).

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES FUNCIONAIS
- [CONTAINER-VISIVEL] TornarControlesVisiveis nao filtra containers ocultos (Visible=.F.). Adicionar INLIST
- [BUSCA-CURSOR] FormBuscaAuxiliar sem this_cCursorDestino no Modo 2
- [OPTIONGROUP-LEFT] Buttons sobrepostos - definir .Left, .Top, .AutoSize em CADA Button
- [CARGA-DADOS] Validar* sem chamada de carga / OptionGroup sem InteractiveChange
- [BINDEVENT-PARAMS] Handler sem LPARAMETERS (AfterRowColChange(par_nColIndex), KeyPress(par_nKeyCode, par_nShift))
- [STUB-MSGAVISO] Btn*Click com MsgAviso placeholder ao inves de logica real
- [LOSTFOCUS-SEM-GUARDIA] Handler abre busca sem verificar se valor mudou
- [INIT-DUPLICADO] Init() chama DODEFAULT() + InicializarForm() (duplicado)
- [METODO-INEXISTENTE] THIS.Metodo() chamado mas nao definido no Form. LLM pode ter inventado. IMPLEMENTAR ou REMOVER.

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos


## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigOpSit.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1386 linhas total):

*-- Linhas 20 a 108:
20: * cabecalho), reproduzido aqui como cnt_4c_Sombra.
21: *
22: * FASE 3/8 - ESTRUTURA BASE: esqueleto do form (propriedades visuais,
23: * Init/InicializarForm, BO e o cabecalho). CONCLUIDA.
24: *
25: * FASE 4/8 - GRID E BOTOES: grade de itens (fwGrade -> grd_4c_Dados,
26: * 10 colunas estaticas do SCX) + Shape1, textboxes Get_Produto/
27: * Get_Descricao (-> txt_4c_Produto/txt_4c_Descricao), Get_TQtde/
28: * Get_TPeso (-> txt_4c_TQtde/txt_4c_TPeso) e os dois botoes reais do
29: * legado: "ok" (-> cmd_4c_Ok, Encerrar/Cancel) e "Apaga" (->
30: * cmd_4c_Apaga, remove linha da grade). Este form NAO tem os 6 botoes
31: * CRUD genericos (Incluir/Visualizar/Alterar/Excluir/Buscar/Encerrar)
32: * nem PageFrame/AlternarPagina - e um dialogo modal flat com grade +
33: * 2 botoes, como no SCX original. CONCLUIDA.
34: *
35: * FASE 5/8 - CAMPOS PRINCIPAIS (PARTE 1): o roteiro generico desta fase
36: * ("ConfigurarPaginaDados() com metade dos campos") nao se aplica - este
37: * form e FLAT (sem Page2/PageFrame, ver nota do PILAR 3 acima) e TODOS
38: * os controles de dados ja foram criados nas Fases 3/4. O que a Fase 4
39: * deixou como placeholder (txt_4c_Produto/txt_4c_Descricao vazios e o
40: * Caption estatico do cabecalho) e exatamente o que esta fase preenche
41: * com dado REAL, equivalente ao trecho do Init legado que depende do
42: * item/operacao corrente (linhas 1253-1263 e 1687-1688 do dump):
43: *
44: *     .Caption = AllTrim(CrSigCdOpe.Dopes) + ': ' + AllTrim(crTpmMvItn.CPros) + ;
45: *                ' ' + AllTrim(CrTmpGru.CGrus) + '-' + AllTrim(CrTmpGru.DGrus)
46: *     ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
47: *     ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
48: *     ...
49: *     .Get_Produto.Value   = crTpmMvItn.CPros
50: *     .Get_Descri??o.Value = crTpmMvItn.DPros
51: *
52: * Como a arquitetura nova substitui o acesso direto aos cursores do
53: * form pai (crTpmMvItn/CrSigCdOpe/CrTmpGru, compartilhados via
54: * DataSession) por parametros explicitos do chamador - mesma decisao
55: * da familia de dialogos filhos SigOp* (ver FormSigOpTop.prg, que fez
56: * o mesmo para CrSigCdOpe.Dopes) -, o Init ganhou 5 parametros novos
57: * (par_cCPros/par_cDPros/par_cDescOperacao/par_cCGrus/par_cDGrus, ver
58: * "Parametros de Init" abaixo) e AtualizarDadosItem() aplica essa
59: * formula assim que o BO existe. CONCLUIDA.
60: *
61: * FASE 6/8 - LOOKUPS: as 4 celulas digitaveis da grade com lookup
62: * (Tamanho/codtams, Cor/codcors, Embalagem/codembs, Embalagem de
63: * Entrega/codembents) ganharam When/Valid/KeyPress via
64: * TextBoxCelulaSit_4c (classes\textboxgridlookup.PRG), instalada com
65: * Column.AddObject + CurrentControl + Sparse = .F. (regra #18) -
66: * NUNCA via AfterRowColChange (regra #46), que so cobre os totais.
67: * Equivalente ao Do Case de SIGOPSIT.mValidaColunas para essas quatro
68: * colunas: busca exata primeiro, picker (FormBuscaAuxiliar) so quando
69: * ela falha (regra #37), ESC restaura o valor anterior da celula
70: * (this_cOldValorCelula - ThisForm.OldValue do legado NAO existe como
71: * propriedade nativa em VFP9). Embalagem replica QtdEmbs e preenche
72: * Embalagem de Entrega quando vazia; Embalagem de Entrega recalcula
73: * QtdEnts - ver AplicarEfeitosCelulaSit(). CONCLUIDA.
74: *
75: * FASE 7/8 - MODO/COLUNAS/CARGA REAL: this_cModoAtual (Op_Escolha),
76: * Visible/ReadOnly das colunas estaticas e do total de peso conforme os
77: * flags do grupo (AjustarColunasPorGrupo), Visible/Enabled de
78: * cmd_4c_Apaga (AjustarBotaoApaga), carga real das linhas de SigMvIts
79: * (CarregarItensMovimento/SigOpSitBO.BuscarItensMovimento, equivalente
80: * ao "Select * From crTpmMvIts Where CItens = ..." do Init legado,
81: * reposicao de linha em branco no BtnApagaClick) e a validacao de Peso
82: * obrigatorio em BtnOkClick. Tudo recebido via novos parametros
83: * OPCIONAIS do Init (par_cModoOperacao, par_lTemCodBarras,
84: * par_lGrupo*, par_nTipoEstos, par_*Movimento, par_nConfes,
85: * par_nDopesOperacao, par_nSubNObrigs, par_nEPesos, par_nPesoItem,
86: * par_lAltEtiqs). CONCLUIDA.
87: *
88: * A restricao de exclusividade de Cor por operacao/grupo/conta
89: * (SigCdRpo, legado mValidaColunas) e a gravacao de volta no grid do
90: * form pai (Qtd/Peso totais, baixa de sub-nivel via xBaixa) dependem de
91: * cursores do form pai (TprMvCab/CrTmpPro/TmpOperacao/
92: * Parentform.fwgrade) que esse dialogo ainda nao recebe - o form pai
93: * (grade de itens da movimentacao) NAO FOI MIGRADO NESTA TASK nem em
94: * nenhuma task anterior do acervo (sem FormSigMvItn/FormSigMvCab
95: * equivalente em projeto\app\forms\). Ficam como LIMITACAO CONHECIDA,
96: * documentada e nao escondida, ate que esse form pai exista e possa
97: * fornecer TprMvCab/CrTmpPro/TmpOperacao/Parentform.fwgrade via
98: * parametro de Init (mesmo padrao this_oFormPai ja usado aqui) - nao ha
99: * "Fase 9" nesta task para endereca-las.
100: *
101: * FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL: o roteiro
102: * GENERICO desta fase (BtnBuscarClick/BtnSalvarClick/BtnCancelarClick,
103: * FormParaBO/BOParaForm, HabilitarCampos/LimparCampos, CarregarLista,
104: * AjustarBotoesPorModo) e o padrao do form CRUD frmcadastro
105: * (Page1=Lista/Page2=Dados, um registro por vez) - este form e FLAT
106: * (ver PILAR 3 acima) e NENHUM desses botoes/metodos existe no legado:
107: * o dump (SECAO 1 da extracao) lista EXATAMENTE 2
108: * "BaseClass: commandbutton" no form inteiro - "ok" e "Apaga" -, ja

*-- Linhas 136 a 229:
136: * O que esta fase CONFERE e DEIXA EXPLICITO (nada de codigo novo foi
137: * necessario alem desta documentacao): os tres blocos de codigo da
138: * SECAO 3 do dump fecham TODOS cobertos -
139: *   SIGOPSIT.Init            -> Init + InicializarForm + metodos
140: *                               Configurar*/Atualizar*/Ajustar* (Fases
141: *                               3, 4, 5, 7)
142: *   SIGOPSIT.Load            -> "=fConfigGeral()" fica de fora: no
143: *                               Fortyus era inicializacao GLOBAL da
144: *                               aplicacao, hoje coberta pelo startup
145: *                               (config.prg) - mesma decisao documentada
146: *                               no cabecalho de SigOpTopBO.prg e
147: *                               irmaos da familia SigOp*
148: *   SIGOPSIT.mNovaLinha      -> comportamento de navegacao por teclado
149: *                               (Keyboard "{DNARROW}"/"{PGDN}" apos
150: *                               inserir linha) ligado a arranjo DINAMICO
151: *                               de colunas do legado (Column1 sempre
152: *                               "#"/sequencia, foco pulava para Column3);
153: *                               nesta migracao as 10 colunas sao
154: *                               ESTATICAS (Fase 4) e Column1 JA e
155: *                               Tamanho, a primeira coluna editavel - o
156: *                               "pular para a 3a coluna" do legado nao
157: *                               tem equivalente a reproduzir
158: *   SIGOPSIT.mValidaColunas  -> ValidarCelulaSitExec/
159: *                               AbrirLookupCelulaSitGrade/
160: *                               AplicarEfeitosCelulaSit (Fase 6), com os
161: *                               ramos de Cor/Qtds/QtdEnts/Pesos que
162: *                               dependem do form pai documentados como
163: *                               limitacao conhecida acima
164: *   SIGOPSIT.mValidaGets     -> QtdEmbs (Column4) e SEMPRE ReadOnly =
165: *                               .T. nesta migracao (AjustarColunasPorGrupo,
166: *                               Fase 7) - mais restritivo que o legado,
167: *                               nunca editavel, logo a checagem de Multis
168: *                               > 0 do legado (que so BLOQUEARIA a
169: *                               edicao) e redundante por construcao
170: *   SIGOPSIT.ok.Click        -> BtnOkClick (Fase 7)
171: *   SIGOPSIT.Apaga.When/Click-> AjustarBotaoApaga + BtnApagaClick
172: *                               (Fase 7)
173: *   SIGOPSIT.fwGrade.*       -> GradeAfterRowColChange (Fase 4) +
174: *                               TextBoxCelulaSit_4c (Fase 6)
175: *   SIGOPSIT.Get_TQtde/TPeso -> ConfigurarTotais, sempre Enabled = .F.
176: *                               (Fase 4/5)
177: *
178: * Integracao (menu.prg/config.prg/indice_classes.txt): este dialogo,
179: * como toda a familia SigOp* de dialogos FILHOS (FormSigOpTop.prg,
180: * FormSigOpTrf.prg, FormSIGOPTOR.prg), e invocado PROGRAMATICAMENTE
181: * pelo form pai (CREATEOBJECT("FormSigOpSit", par_oFormPai, ...) +
182: * .Show()) - NUNCA por item de menu proprio, porque precisa dos
183: * parametros de contexto do item/operacao corrente (ver "Parametros de
184: * Init" acima) para fazer sentido. NAO adicionar entrada em
185: * popMovimentos/menu.prg nem SET PROCEDURE em config.prg (regra "Carga
186: * SOB DEMANDA" do CLAUDE.md) - confirmado por precedente: nenhum dos
187: * dialogos filhos irmaos (SigOpTop/SigOpTrf/SIGOPTOR) tem entrada em
188: * menu.prg. O indice_classes.txt ja resolve as dependencias
189: * (formbase.prg/FormBuscaAuxiliar.prg/SigOpSitBO.prg/
190: * textboxgridlookup.PRG) via GarantirClasse(), chamado pelo form pai
191: * quando ele instanciar este dialogo.
192: *
193: * SigOpSitBO.prg e FormSigOpSit.prg compilam limpos no VFP9 (COMPILE
194: * sem gerar .err, 2026-12-03).
195: *
196: * Parametros de Init (equivalentes ao legado LParameters poForm,
197: * pnDatSes):
198: *   par_oFormPai        - poForm: form que abriu este dialogo (a tela
199: *                         de movimentacao/grade de itens). O legado
200: *                         faz poForm.Enabled = .F. enquanto o dialogo
201: *                         esta aberto - replicado nas fases seguintes,
202: *                         junto com a leitura dos cursores do pai.
203: *   par_nDataSessionPai - pnDatSes: numero da DataSession do form pai.
204: *                          O legado faz "Set DataSession to pnDatSes"
205: *                          no inicio do Init para acessar os cursores
206: *                          do pai (crTpmMvIts/crTpmMvItn/CrTmpGru/
207: *                          CrSigCdOpe/CrSigOpCdc/TmpOperacao) sem
208: *                          qualificar - a arquitetura nova substitui
209: *                          esse acesso direto a cursor por SQLEXEC no
210: *                          BO, e a leitura do item/operacao corrente
211: *                          fica para a Fase 5/6 (campos + lookups).
212: *   par_cCPros          - crTpmMvItn.CPros: codigo do produto da linha
213: *                          de movimento (Fase 5 - campos principais).
214: *   par_cDPros          - crTpmMvItn.DPros: descricao do produto
215: *                          (Fase 5 - campos principais).
216: *   par_cDescOperacao   - CrSigCdOpe.Dopes: descricao da operacao, usada
217: *                          no Caption do cabecalho (Fase 5).
218: *   par_cCGrus          - CrTmpGru.CGrus: codigo do grande grupo, usado
219: *                          no Caption do cabecalho (Fase 5).
220: *   par_cDGrus          - CrTmpGru.DGrus: descricao do grande grupo,
221: *                          usada no Caption do cabecalho (Fase 5).
222: *
223: * Todos os 5 parametros novos sao OPCIONAIS (IIF(VARTYPE(...)="C",...)):
224: * sem eles (instanciacao do harness/ValidarUIFidelity, que cria o form
225: * sem argumento nenhum) o Caption/Produto/Descricao mantem o valor
226: * estatico definido nas Fases 3/4, sem estourar.
227: *
228: * O cursor local da grade (this_cCursorGrade = "cursor_4c_Dados") nasce
229: * com as colunas de SigMvIts usadas pelas 10 colunas estaticas; a carga

*-- Linhas 320 a 363:
320:     * Init - Armazena os parametros recebidos do form pai (poForm,
321:     * pnDatSes do legado) antes de chamar DODEFAULT(), que executa
322:     *====================================================================
323:     PROCEDURE Init(par_oFormPai, par_nDataSessionPai, par_cCPros, par_cDPros, ;
324:                    par_cDescOperacao, par_cCGrus, par_cDGrus, par_cModoOperacao, ;
325:                    par_lTemCodBarras, par_lGrupoTams, par_lGrupoCores, par_lGrupoEmbs, ;
326:                    par_lGrupoEntregas, par_lGrupoPesos, par_nTipoEstos, par_cEmpsMovimento, ;
327:                    par_cDopesMovimento, par_nNumesMovimento, par_nCitensMovimento, ;
328:                    par_nConfes, par_nDopesOperacao, par_nSubNObrigs, par_nEPesos, ;
329:                    par_nPesoItem, par_lAltEtiqs)
330:         LOCAL loc_lResultado
331:         loc_lResultado = .F.
332: 
333:         IF VARTYPE(par_oFormPai) = "O"
334:             THIS.this_oFormPai = par_oFormPai
335:         ENDIF
336: 
337:         THIS.this_nDataSessionPai = IIF(VARTYPE(par_nDataSessionPai) = "N", par_nDataSessionPai, 0)
338: 
339:         *-- Dados do item/operacao corrente (Fase 5 - campos principais).
340:         *-- Todos opcionais: sem eles o Caption/Produto/Descricao mantem o
341:         *-- valor estatico das Fases 3/4 (ver AtualizarDadosItem).
342:         THIS.this_cCPros        = IIF(VARTYPE(par_cCPros) = "C", par_cCPros, "")
343:         THIS.this_cDPros        = IIF(VARTYPE(par_cDPros) = "C", par_cDPros, "")
344:         THIS.this_cDescOperacao = IIF(VARTYPE(par_cDescOperacao) = "C", par_cDescOperacao, "")
345:         THIS.this_cCGrus        = IIF(VARTYPE(par_cCGrus) = "C", par_cCGrus, "")
346:         THIS.this_cDGrus        = IIF(VARTYPE(par_cDGrus) = "C", par_cDGrus, "")
347: 
348:         *-- FASE 7 - modo atual (Op_Escolha): item com CodBarras
349:         *-- preenchido forca CONSULTAR, igual ao legado, independente do
350:         *-- modo do form pai.
351:         THIS.this_cModoAtual = IIF(IIF(VARTYPE(par_lTemCodBarras) = "L", par_lTemCodBarras, .F.), ;
352:             "CONSULTAR", ;
353:             IIF(VARTYPE(par_cModoOperacao) = "C" AND !EMPTY(par_cModoOperacao), par_cModoOperacao, "CONSULTAR"))
354: 
355:         THIS.this_lGrupoTams     = IIF(VARTYPE(par_lGrupoTams) = "L", par_lGrupoTams, .F.)
356:         THIS.this_lGrupoCores    = IIF(VARTYPE(par_lGrupoCores) = "L", par_lGrupoCores, .F.)
357:         THIS.this_lGrupoEmbs     = IIF(VARTYPE(par_lGrupoEmbs) = "L", par_lGrupoEmbs, .F.)
358:         THIS.this_lGrupoEntregas = IIF(VARTYPE(par_lGrupoEntregas) = "L", par_lGrupoEntregas, .F.)
359:         THIS.this_lGrupoPesos    = IIF(VARTYPE(par_lGrupoPesos) = "L", par_lGrupoPesos, .F.)
360:         THIS.this_nTipoEstos     = IIF(VARTYPE(par_nTipoEstos) = "N", par_nTipoEstos, 0)
361: 
362:         THIS.this_cEmpsMovimento   = IIF(VARTYPE(par_cEmpsMovimento) = "C", par_cEmpsMovimento, "")
363:         THIS.this_cDopesMovimento  = IIF(VARTYPE(par_cDopesMovimento) = "C", par_cDopesMovimento, "")

*-- Linhas 376 a 493:
376:     ENDPROC
377: 
378:     *====================================================================
379:     * InicializarForm - Cria o Business Object e monta o cabecalho, os
380:     * controles de produto, a grade de itens e os botoes, aplica os
381:     * dados reais do item recebidos no Init (AtualizarDadosItem, Fase 5)
382:     * e, por fim, o modo/colunas/botao Apagar e a carga real das LINHAS
383:     * da grade a partir de SigMvIts (AjustarColunasPorGrupo/
384:     * AjustarBotaoApaga/CarregarItensMovimento, Fase 7).
385:     *====================================================================
386:     PROTECTED PROCEDURE InicializarForm()
387:         LOCAL loc_lSucesso, loc_oErro
388:         loc_lSucesso = .F.
389: 
390:         TRY
391:             THIS.Picture    = gc_4c_CaminhoIcones + "new_background.jpg"
392:             THIS.AutoCenter = .T.
393: 
394:             *-- Legado: "poForm.Enabled = .F." no inicio do Init - o form
395:             *-- pai fica desabilitado enquanto este dialogo modal esta
396:             *-- aberto. BtnOkClick/Destroy ja fazem o inverso (reabilitar)
397:             *-- - sem este par, o form pai nunca era desabilitado de fato.
398:             *-- PEMSTATUS/VARTYPE guardam o caso de teste (form pai .NULL.
399:             *-- ou stub sem a property Enabled).
400:             IF VARTYPE(THIS.this_oFormPai) = "O"
401:                 IF PEMSTATUS(THIS.this_oFormPai, "Enabled", 5)
402:                     THIS.this_oFormPai.Enabled = .F.
403:                 ENDIF
404:             ENDIF
405: 
406:             *-- Instanciar Business Object
407:             THIS.this_oBusinessObject = CREATEOBJECT("SigOpSitBO")
408:             IF VARTYPE(THIS.this_oBusinessObject) <> "O"
409:                 MsgErro("Erro ao criar SigOpSitBO. VARTYPE retornou: " + ;
410:                         VARTYPE(THIS.this_oBusinessObject), "FormSigOpSit.InicializarForm")
411:             ELSE
412:                 THIS.ConfigurarCabecalho()
413:                 THIS.ConfigurarControlesProduto()
414:                 THIS.ConfigurarGrid()
415:                 THIS.ConfigurarTotais()
416:                 THIS.ConfigurarBotoes()
417: 
418:                 *-- Fase 5: dados REAIS do item/operacao corrente (Caption +
419:                 *-- Produto/Descricao), recebidos do form pai no Init - ver
420:                 *-- AtualizarDadosItem(). Chamado DEPOIS dos controles
421:                 *-- acima, que os criam com o placeholder das Fases 3/4.
422:                 THIS.AtualizarDadosItem()
423: 
424:                 *-- FASE 7: modo atual + flags do grupo ja ajustam a
425:                 *-- grade/botao, e a carga real de SigMvIts substitui o
426:                 *-- cursor placeholder das Fases 3/4.
427:                 THIS.AjustarColunasPorGrupo()
428:                 THIS.AjustarBotaoApaga()
429:                 THIS.CarregarItensMovimento()
430: 
431:                 loc_lSucesso = .T.
432:             ENDIF
433:         CATCH TO loc_oErro
434:             MsgErro(loc_oErro.Message + CHR(13) + ;
435:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
436:                     "Procedure: " + loc_oErro.Procedure, ;
437:                     "Erro em FormSigOpSit.InicializarForm")
438:         ENDTRY
439: 
440:         RETURN loc_lSucesso
441:     ENDPROC
442: 
443:     *====================================================================
444:     * ConfigurarCabecalho - Faixa cinza do topo (cntSombra do legado),
445:     * com os dois labels sobrepostos (sombra + titulo). Criados aqui com
446:     * o Caption estatico do form (placeholder do SCX, "Descricao do
447:     * Item") - o legado recalcula o Caption em runtime (AllTrim(
448:     * CrSigCdOpe.Dopes) + ...), dependente dos cursores do form pai;
449:     * essa recomputacao e aplicada depois, em AtualizarDadosItem()
450:     * (Fase 5), chamado por InicializarForm() apos a criacao de todos
451:     * os controles.
452:     *====================================================================
453:     PROTECTED PROCEDURE ConfigurarCabecalho()
454:         LOCAL loc_oCnt
455: 
456:         THIS.AddObject("cnt_4c_Sombra", "Container")
457:         loc_oCnt = THIS.cnt_4c_Sombra
458:         WITH loc_oCnt
459:             .Top         = 0
460:             .Left        = 0
461:             .Width       = 1004
462:             .Height      = 80
463:             .BorderWidth = 0
464:             .BackColor   = RGB(100, 100, 100)
465:             .Visible     = .T.
466:         ENDWITH
467: 
468:         loc_oCnt.AddObject("lbl_4c_Sombra", "Label")
469:         WITH loc_oCnt.lbl_4c_Sombra
470:             .FontBold      = .T.
471:             .FontName      = "Tahoma"
472:             .FontSize      = 18
473:             .FontUnderline = .F.
474:             .WordWrap      = .T.
475:             .Alignment     = 0
476:             .BackStyle     = 0
477:             .AutoSize      = .F.
478:             .Caption       = THIS.Caption
479:             .Height        = 40
480:             .Left          = 10
481:             .Top           = 18
482:             .Width         = 769
483:             .ForeColor     = RGB(0, 0, 0)
484:             .Visible       = .T.
485:         ENDWITH
486: 
487:         loc_oCnt.AddObject("lbl_4c_Titulo", "Label")
488:         WITH loc_oCnt.lbl_4c_Titulo
489:             .FontBold    = .T.
490:             .FontName    = "Tahoma"
491:             .FontSize    = 18
492:             .WordWrap    = .T.
493:             .Alignment   = 0

*-- Linhas 511 a 556:
511:     * .Value = "" (estrutura visual, igual ao dump do SCX) - o
512:     * preenchimento REAL com o produto recebido do form pai acontece
513:     * depois, em AtualizarDadosItem() (Fase 5), chamado por
514:     * InicializarForm() apos este metodo.
515:     *====================================================================
516:     PROTECTED PROCEDURE ConfigurarControlesProduto()
517:         THIS.AddObject("lbl_4c_Produto", "Label")
518:         WITH THIS.lbl_4c_Produto
519:             .FontName  = "Tahoma"
520:             .FontSize  = 8
521:             .AutoSize  = .F.
522:             .Alignment = 0
523:             .BackStyle = 0
524:             .Caption   = "Produto : "
525:             .Height    = 15
526:             .Left      = 85
527:             .Top       = 87
528:             .Width     = 50
529:             .ForeColor = RGB(90, 90, 90)
530:             .Visible   = .T.
531:         ENDWITH
532: 
533:         THIS.AddObject("txt_4c_Produto", "TextBox")
534:         WITH THIS.txt_4c_Produto
535:             .FontName          = "Courier New"
536:             .Enabled           = .T.
537:             .Height            = 23
538:             .Left              = 142
539:             .Top               = 83
540:             .Width             = 112
541:             .ReadOnly          = .T.
542:             .Value             = ""
543:             .DisabledBackColor = RGB(255, 255, 255)
544:             .ToolTipText       = "C" + CHR(243) + "digo do Produto"
545:             .Visible           = .T.
546:         ENDWITH
547: 
548:         THIS.AddObject("txt_4c_Descricao", "TextBox")
549:         WITH THIS.txt_4c_Descricao
550:             .FontName          = "Courier New"
551:             .Enabled           = .T.
552:             .Height            = 23
553:             .Left              = 256
554:             .Top               = 83
555:             .Width             = 312
556:             .ReadOnly          = .T.

*-- Linhas 581 a 657:
581:     * mantem o placeholder estatico ("Descricao do Item") das Fases 3/4,
582:     * sem produzir um Caption pela metade (": -").
583:     *====================================================================
584:     PROTECTED PROCEDURE AtualizarDadosItem()
585:         LOCAL loc_cCaption
586: 
587:         THIS.txt_4c_Produto.Value   = ALLTRIM(THIS.this_cCPros)
588:         THIS.txt_4c_Descricao.Value = ALLTRIM(THIS.this_cDPros)
589: 
590:         IF !EMPTY(THIS.this_cDescOperacao)
591:             loc_cCaption = ALLTRIM(THIS.this_cDescOperacao) + ": " + ;
592:                            ALLTRIM(THIS.this_cCPros) + " " + ;
593:                            ALLTRIM(THIS.this_cCGrus) + "-" + ALLTRIM(THIS.this_cDGrus)
594: 
595:             THIS.Caption = loc_cCaption
596:             THIS.cnt_4c_Sombra.lbl_4c_Sombra.Caption = loc_cCaption
597:             THIS.cnt_4c_Sombra.lbl_4c_Titulo.Caption = loc_cCaption
598:         ENDIF
599:     ENDPROC
600: 
601:     *====================================================================
602:     * ConfigurarGrid - Grade de itens (fwGrade -> grd_4c_Dados) com as
603:     * 10 colunas estaticas declaradas no SCX (Tamanho/Cor/Embalagem/
604:     * Qtd.Embalag/Qtde./Embalagem/Qtde./Peso/#/C.Barras) + Shape1. No
605:     * legado o Init() REESCREVE o ColumnCount/ControlSource em runtime
606:     * conforme flags de CrTmpGru (Tams/Cores/Embs/Pesos/Entregas) lidas
607:     * do cursor do form pai - aqui as 10 colunas estaticas permanecem
608:     * fixas e so a Visible/ReadOnly muda conforme esses flags
609:     * (AjustarColunasPorGrupo, Fase 7), para preservar os controles de
610:     * lookup instalados por Column.AddObject na Fase 6 (regra
611:     * "ColumnCount reset destroi AddObject", CLAUDE.md #44/#48). O
612:     * cursor placeholder (this_cCursorGrade) espelha as colunas de
613:     * SigMvIts que a grade usa; a carga real a partir da tabela (via
614:     * SigOpSitBO.BuscarItensMovimento) esta em CarregarItensMovimento
615:     * (Fase 7, regra "cursor placeholder = cursor real", CLAUDE.md).
616:     *====================================================================
617:     PROTECTED PROCEDURE ConfigurarGrid()
618:         LOCAL loc_oGrid
619: 
620:         IF USED(THIS.this_cCursorGrade)
621:             USE IN (THIS.this_cCursorGrade)
622:         ENDIF
623: 
624:         CREATE CURSOR (THIS.this_cCursorGrade) ;
625:             (cidchaves C(20), citens N(4, 0), codtams C(4), codcors C(4), ;
626:              codembs C(3), qtdembs N(5, 1), qtds N(9, 3), codembents C(3), ;
627:              qtdents N(9, 3), pesos N(9, 3), codbarras N(14, 0))
628: 
629:         THIS.AddObject("grd_4c_Dados", "Grid")
630:         loc_oGrid = THIS.grd_4c_Dados
631:         WITH loc_oGrid
632:             .Top               = 109
633:             .Left              = 73
634:             .Width             = 755
635:             .Height            = 455
636:             .FontName          = "Verdana"
637:             .FontSize          = 8
638:             .AllowHeaderSizing = .F.
639:             .DeleteMark        = .F.
640:             .RecordMark        = .F.
641:             .RowHeight         = 16
642:             .ScrollBars        = 2
643:             .ReadOnly          = .F.
644:             .ToolTipText       = "Grade de Itens"
645:             .ColumnCount       = 10
646:             .RecordSource      = THIS.this_cCursorGrade
647: 
648:             .Column1.ControlSource  = THIS.this_cCursorGrade + ".codtams"
649:             .Column2.ControlSource  = THIS.this_cCursorGrade + ".codcors"
650:             .Column3.ControlSource  = THIS.this_cCursorGrade + ".codembs"
651:             .Column4.ControlSource  = THIS.this_cCursorGrade + ".qtdembs"
652:             .Column5.ControlSource  = THIS.this_cCursorGrade + ".qtds"
653:             .Column6.ControlSource  = THIS.this_cCursorGrade + ".codembents"
654:             .Column7.ControlSource  = THIS.this_cCursorGrade + ".qtdents"
655:             .Column8.ControlSource  = THIS.this_cCursorGrade + ".pesos"
656:             .Column9.ControlSource  = THIS.this_cCursorGrade + ".citens"
657:             .Column10.ControlSource = THIS.this_cCursorGrade + ".codbarras"

*-- Linhas 767 a 979:
767:             .Visible     = .T.
768:         ENDWITH
769: 
770:         BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "GradeAfterRowColChange")
771:     ENDPROC
772: 
773:     *====================================================================
774:     * GradeAfterRowColChange - Equivalente ao AfterRowColChange do legado:
775:     * recalcula os totais de Quantidade/Peso somando o cursor da grade
776:     * (crTpmMvIts no legado). BINDEVENT exige metodo PUBLIC (regra #3).
777:     *====================================================================
778:     PROCEDURE GradeAfterRowColChange(par_nColIndex)
779:         LOCAL loc_nTotalQtds, loc_nTotalPesos
780: 
781:         IF USED(THIS.this_cCursorGrade)
782:             SELECT SUM(qtds) AS TotQtds, SUM(pesos) AS TotPesos ;
783:                 FROM (THIS.this_cCursorGrade) ;
784:                 WHERE !EMPTY(qtds) ;
785:                 INTO CURSOR cursor_4c_TotaisGrade
786: 
787:             loc_nTotalQtds  = TratarNulo(cursor_4c_TotaisGrade.TotQtds, 0)
788:             loc_nTotalPesos = TratarNulo(cursor_4c_TotaisGrade.TotPesos, 0)
789: 
790:             IF USED("cursor_4c_TotaisGrade")
791:                 USE IN cursor_4c_TotaisGrade
792:             ENDIF
793: 
794:             THIS.txt_4c_TQtde.Value = loc_nTotalQtds
795:             THIS.txt_4c_TPeso.Value = loc_nTotalPesos
796:         ENDIF
797:     ENDPROC
798: 
799:     *====================================================================
800:     * CapturarOldValorCelulaSit - Guarda o valor da celula ANTES da
801:     * edicao (equivalente ao ThisForm.OldValue do legado, que nao
802:     * existe como propriedade nativa em VFP9). Chamado pelo When de
803:     * TextBoxCelulaSit_4c (classes\textboxgridlookup.PRG) - evento
804:     * sobrescrito na propria classe, nao BINDEVENT (regra #3/#46 nao
805:     * se aplica aqui).
806:     *====================================================================
807:     PROCEDURE CapturarOldValorCelulaSit(par_oTxt)
808:         THIS.this_cOldValorCelula = ALLTRIM(NVL(par_oTxt.Value, ""))
809:     ENDPROC
810: 
811:     *====================================================================
812:     * ValidarCelulaSitExec - Valid das celulas de lookup da grade
813:     * (Tamanho/Cor/Embalagem/Embalagem de Entrega), equivalente ao
814:     * trecho de SIGOPSIT.mValidaColunas que faz a busca exata e so abre
815:     * o picker (fwBuscaExt) quando ela falha - mesmo contrato de
816:     * FormBuscaAuxiliar da regra #37. Celula vazia sai sem lookup
817:     * nenhum (o legado so dispara com !IsEmpty(poColumn.Value)).
818:     *
819:     * As restricoes de exclusividade de Cor por operacao/grupo/conta
820:     * (SigCdRpo, legado) dependem de cursores do form pai (TprMvCab,
821:     * resultado de consulta a SigCdRpo) que esse dialogo ainda nao
822:     * recebe - o form pai (grade de itens da movimentacao) nao foi
823:     * migrado nesta task; fica para a Fase 8. As validacoes de Qtds/
824:     * Pesos alcancaveis com os dados ja recebidos (grupo/operacao) estao
825:     * em BtnOkClick (peso obrigatorio) e EhLinhaIncompleta (Fase 7).
826:     *====================================================================
827:     PROCEDURE ValidarCelulaSitExec(par_cPapel, par_oTxt)
828:         LOCAL loc_cValor, loc_cTabela, loc_nResultado
829: 
830:         loc_cValor = ALLTRIM(NVL(par_oTxt.Value, ""))
831: 
832:         IF EMPTY(loc_cValor)
833:             RETURN .T.
834:         ENDIF
835: 
836:         DO CASE
837:             CASE par_cPapel == "TAM"
838:                 loc_cTabela = "SigCdTam"
839:             CASE par_cPapel == "COR"
840:                 loc_cTabela = "SigCdCor"
841:             CASE par_cPapel == "EMB" OR par_cPapel == "EMBENT"
842:                 loc_cTabela = "SigCdEmb"
843:             OTHERWISE
844:                 RETURN .T.
845:         ENDCASE
846: 
847:         IF USED("cursor_4c_ValidaCelulaSit")
848:             USE IN cursor_4c_ValidaCelulaSit
849:         ENDIF
850:         loc_nResultado = SQLEXEC(gnConnHandle, ;
851:             "SELECT cods FROM " + loc_cTabela + " WHERE cods = " + EscaparSQL(loc_cValor), ;
852:             "cursor_4c_ValidaCelulaSit")
853: 
854:         IF loc_nResultado > 0 AND RECCOUNT("cursor_4c_ValidaCelulaSit") > 0
855:             par_oTxt.Value = ALLTRIM(cursor_4c_ValidaCelulaSit.cods)
856:             IF USED("cursor_4c_ValidaCelulaSit")
857:                 USE IN cursor_4c_ValidaCelulaSit
858:             ENDIF
859:             THIS.AplicarEfeitosCelulaSit(par_cPapel, par_oTxt)
860:         ELSE
861:             IF USED("cursor_4c_ValidaCelulaSit")
862:                 USE IN cursor_4c_ValidaCelulaSit
863:             ENDIF
864:             THIS.AbrirLookupCelulaSitGrade(par_cPapel, par_oTxt)
865:         ENDIF
866: 
867:         RETURN .T.
868:     ENDPROC
869: 
870:     *====================================================================
871:     * AbrirLookupCelulaSitGrade - Abre o picker (FormBuscaAuxiliar) para
872:     * as celulas de Tamanho/Cor/Embalagem/Embalagem de Entrega. Segue o
873:     * contrato canonico (regra #37): Show() so quando o Init NAO achou
874:     * match exato, atribuicao SO sob this_lSelecionou. Cancelado (ESC,
875:     * this_lSelecionou = .F.), restaura o valor anterior da celula
876:     * (this_cOldValorCelula) - equivalente a "poColumn.Value = ...
877:     * Thisform.OldValue" do legado.
878:     *====================================================================
879:     PROCEDURE AbrirLookupCelulaSitGrade(par_cPapel, par_oTxt)
880:         LOCAL loc_cTabela, loc_cTitulo, loc_oBusca
881: 
882:         DO CASE
883:             CASE par_cPapel == "TAM"
884:                 loc_cTabela = "SigCdTam"
885:                 loc_cTitulo = "Busca de Tamanho"
886:             CASE par_cPapel == "COR"
887:                 loc_cTabela = "SigCdCor"
888:                 loc_cTitulo = "Busca de Cor"
889:             CASE par_cPapel == "EMB" OR par_cPapel == "EMBENT"
890:                 loc_cTabela = "SigCdEmb"
891:                 loc_cTitulo = "Busca de Embalagem"
892:             OTHERWISE
893:                 RETURN
894:         ENDCASE
895: 
896:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
897:             loc_cTabela, "cursor_4c_BuscaCelulaSit", "cods", ;
898:             ALLTRIM(NVL(par_oTxt.Value, "")), loc_cTitulo)
899: 
900:         IF VARTYPE(loc_oBusca) = "O"
901:             IF !loc_oBusca.this_lAchouRegistro
902:                 loc_oBusca.mAddColuna("cods", "", "C" + CHR(243) + "digo")
903:                 loc_oBusca.mAddColuna("descs", "", "Descri" + CHR(231) + CHR(227) + "o")
904:                 loc_oBusca.Show()
905:             ENDIF
906: 
907:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCelulaSit")
908:                 par_oTxt.Value = ALLTRIM(cursor_4c_BuscaCelulaSit.cods)
909:                 THIS.AplicarEfeitosCelulaSit(par_cPapel, par_oTxt)
910:             ELSE
911:                 par_oTxt.Value = THIS.this_cOldValorCelula
912:             ENDIF
913: 
914:             loc_oBusca.Release()
915:         ENDIF
916: 
917:         IF USED("cursor_4c_BuscaCelulaSit")
918:             USE IN cursor_4c_BuscaCelulaSit
919:         ENDIF
920: 
921:         par_oTxt.Refresh()
922:     ENDPROC
923: 
924:     *====================================================================
925:     * AplicarEfeitosCelulaSit - Efeitos colaterais do legado ao
926:     * confirmar Embalagem/Embalagem de Entrega na linha corrente da
927:     * grade (mValidaColunas):
928:     *   EMB    -> replica QtdEmbs (SigCdEmb.multis) e preenche
929:     *             CodEmbEnts quando ainda vazio ("Replace QtdEmbs With
930:     *             CrListaRemota.MultiS" + "If IsEmpty(CodEmbEnts)...
931:     *             Replace CodEmbEnts With poColumn.Value")
932:     *   EMBENT -> recalcula QtdEnts = QtdEmbs * Qtds / Multis ("Replace
933:     *             QtdEnts With QtdEmbs * Qtds / CrTmpEmb.MultiS")
934:     * A checagem de preco uniforme entre embalagens da mesma linha de
935:     * movimento (legado: Scan em crTpmMvIts comparando PrEmbs, com
936:     * gravacao do preco no item do form pai) depende do form pai da
937:     * movimentacao, ainda nao migrado nesta task - fica para a Fase 8.
938:     *====================================================================
939:     PROCEDURE AplicarEfeitosCelulaSit(par_cPapel, par_oTxt)
940:         LOCAL loc_cCodEmb, loc_nMultis, loc_nResultado
941: 
942:         IF !USED(THIS.this_cCursorGrade)
943:             RETURN
944:         ENDIF
945: 
946:         DO CASE
947:             CASE par_cPapel == "EMB"
948:                 loc_cCodEmb = ALLTRIM(NVL(par_oTxt.Value, ""))
949:                 IF !EMPTY(loc_cCodEmb)
950:                     IF USED("cursor_4c_SigCdEmb")
951:                         USE IN cursor_4c_SigCdEmb
952:                     ENDIF
953:                     loc_nResultado = SQLEXEC(gnConnHandle, ;
954:                         "SELECT multis FROM SigCdEmb WHERE cods = " + EscaparSQL(loc_cCodEmb), ;
955:                         "cursor_4c_SigCdEmb")
956: 
957:                     IF loc_nResultado > 0 AND RECCOUNT("cursor_4c_SigCdEmb") > 0
958:                         loc_nMultis = TratarNulo(cursor_4c_SigCdEmb.multis, 0)
959: 
960:                         SELECT (THIS.this_cCursorGrade)
961:                         REPLACE qtdembs WITH loc_nMultis
962: 
963:                         IF EMPTY(ALLTRIM(NVL(codembents, "")))
964:                             REPLACE codembents WITH loc_cCodEmb
965:                         ENDIF
966:                     ENDIF
967:                     IF USED("cursor_4c_SigCdEmb")
968:                         USE IN cursor_4c_SigCdEmb
969:                     ENDIF
970:                 ENDIF
971: 
972:             CASE par_cPapel == "EMBENT"
973:                 SELECT (THIS.this_cCursorGrade)
974:                 loc_cCodEmb = ALLTRIM(NVL(codembents, ""))
975:                 IF !EMPTY(loc_cCodEmb)
976:                     IF USED("cursor_4c_SigCdEmb")
977:                         USE IN cursor_4c_SigCdEmb
978:                     ENDIF
979:                     loc_nResultado = SQLEXEC(gnConnHandle, ;

*-- Linhas 1004 a 1198:
1004:     * geradas dinamicamente (Fase 5/6, quando a largura real da grade
1005:     * estiver disponivel).
1006:     *====================================================================
1007:     PROTECTED PROCEDURE ConfigurarTotais()
1008:         THIS.AddObject("txt_4c_TQtde", "TextBox")
1009:         WITH THIS.txt_4c_TQtde
1010:             .FontName          = "Tahoma"
1011:             .FontSize          = 8
1012:             .Height            = 23
1013:             .Left              = 498
1014:             .Top               = 568
1015:             .Width             = 72
1016:             .Value             = 0
1017:             .Enabled           = .F.
1018:             .DisabledBackColor = RGB(255, 255, 220)
1019:             .ToolTipText       = "Total de Quantidade"
1020:             .Visible           = .T.
1021:         ENDWITH
1022: 
1023:         THIS.AddObject("txt_4c_TPeso", "TextBox")
1024:         WITH THIS.txt_4c_TPeso
1025:             .FontName          = "Tahoma"
1026:             .FontSize          = 8
1027:             .Height            = 23
1028:             .Left              = 569
1029:             .Top               = 568
1030:             .Width             = 72
1031:             .Value             = 0
1032:             .Enabled           = .F.
1033:             .DisabledBackColor = RGB(255, 255, 220)
1034:             .ToolTipText       = "Total de Peso"
1035:             .Visible           = .T.
1036:         ENDWITH
1037:     ENDPROC
1038: 
1039:     *====================================================================
1040:     * ConfigurarBotoes - Botoes reais do legado: "ok" (Encerrar/Cancel,
1041:     * fecha o dialogo) e "Apaga" (remove a linha corrente da grade).
1042:     * Standalone CommandButton com .Picture -> Themes = .F. (igual ao
1043:     * legado, que mantem os dois sempre habilitados aqui na Fase 4;
1044:     * o guard de Visible/Enabled do Apaga por modo/permissao - When do
1045:     * legado - fica para a Fase 7/8, quando this_cModoAtual e
1046:     * fChecaAcesso estiverem disponiveis).
1047:     *====================================================================
1048:     PROTECTED PROCEDURE ConfigurarBotoes()
1049:         THIS.AddObject("cmd_4c_Ok", "CommandButton")
1050:         WITH THIS.cmd_4c_Ok
1051:             .Top         = 3
1052:             .Left        = 921
1053:             .Height      = 75
1054:             .Width       = 75
1055:             .FontBold    = .T.
1056:             .FontItalic  = .T.
1057:             .FontName    = "Comic Sans MS"
1058:             .FontSize    = 8
1059:             .Picture     = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
1060:             .Cancel      = .T.
1061:             .Caption     = "Encerrar"
1062:             .ToolTipText = "[ESC] Sair"
1063:             .ForeColor   = RGB(90, 90, 90)
1064:             .BackColor   = RGB(255, 255, 255)
1065:             .Themes           = .T.
1066:             .Visible     = .T.
1067:         ENDWITH
1068:         BINDEVENT(THIS.cmd_4c_Ok, "Click", THIS, "BtnOkClick")
1069: 
1070:         THIS.AddObject("cmd_4c_Apaga", "CommandButton")
1071:         WITH THIS.cmd_4c_Apaga
1072:             .Top         = 257
1073:             .Left        = 837
1074:             .Height      = 45
1075:             .Width       = 45
1076:             .FontBold    = .T.
1077:             .FontItalic  = .T.
1078:             .FontName    = "Verdana"
1079:             .FontSize    = 8
1080:             .Picture     = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
1081:             .Caption     = ""
1082:             .ToolTipText = "Apagar Item"
1083:             .ForeColor   = RGB(36, 84, 155)
1084:             .BackColor   = RGB(255, 255, 255)
1085:             .Themes      = .T.
1086:             .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
1087:             .Visible     = .T.
1088:         ENDWITH
1089:         BINDEVENT(THIS.cmd_4c_Apaga, "Click", THIS, "BtnApagaClick")
1090:     ENDPROC
1091: 
1092:     *====================================================================
1093:     * AjustarColunasPorGrupo - Mostra/oculta as colunas estaticas da
1094:     * grade (Fase 4) conforme os flags do grande grupo do item (CrTmpGru
1095:     * do form pai, recebidos no Init - Fase 7), equivalente a
1096:     * reconstrucao dinamica do ColumnCount feita pelo Init legado ("If
1097:     * CrTmpGru.Tams = 1 ... If CrTmpGru.Cores = 1 ... If CrTmpGru.Embs
1098:     * = 1 ... If CrTmpGru.Entregas = 1 ... If CrTmpGru.Pesos = 1"). As
1099:     * 10 colunas estaticas continuam todas existindo - aqui so a
1100:     * Visible/ReadOnly muda, preservando os controles de lookup
1101:     * instalados na Fase 6 (regra "ColumnCount reset destroi AddObject",
1102:     * CLAUDE.md #44/#48 - NUNCA reatribuir ColumnCount aqui).
1103:     *
1104:     * Editabilidade (equivalente a Thisform.SLeitura&N. do legado):
1105:     *   Not ( (Op_Escolha = 'INSERIR') Or
1106:     *         (Op_Escolha = 'ALTERAR' And CrSigOpCdc.AltEtiqs # 1) )
1107:     * QtdEmbs(4) e QtdEnts(7) sao SEMPRE somente-leitura no legado
1108:     * (calculadas por AplicarEfeitosCelulaSit, Fase 6) - nunca entram no
1109:     * calculo de editabilidade. #(9) e C.Barras(10) tambem sao sempre
1110:     * somente-leitura (sequencia/codigo de barras do produto).
1111:     *====================================================================
1112:     PROTECTED PROCEDURE AjustarColunasPorGrupo()
1113:         LOCAL loc_lEditavel, loc_oGrid
1114:         loc_oGrid = THIS.grd_4c_Dados
1115: 
1116:         loc_lEditavel = (THIS.this_cModoAtual == "INSERIR") OR ;
1117:                         (THIS.this_cModoAtual == "ALTERAR" AND !THIS.this_lAltEtiqs)
1118: 
1119:         loc_oGrid.Column1.Visible  = THIS.this_lGrupoTams
1120:         loc_oGrid.Column1.ReadOnly = !loc_lEditavel
1121: 
1122:         loc_oGrid.Column2.Visible  = THIS.this_lGrupoCores
1123:         loc_oGrid.Column2.ReadOnly = !loc_lEditavel
1124: 
1125:         loc_oGrid.Column3.Visible  = THIS.this_lGrupoEmbs
1126:         loc_oGrid.Column3.ReadOnly = !loc_lEditavel
1127: 
1128:         loc_oGrid.Column4.Visible  = THIS.this_lGrupoEmbs
1129:         loc_oGrid.Column4.ReadOnly = .T.
1130: 
1131:         loc_oGrid.Column5.ReadOnly = !loc_lEditavel
1132: 
1133:         loc_oGrid.Column6.Visible  = THIS.this_lGrupoEntregas
1134:         loc_oGrid.Column6.ReadOnly = !loc_lEditavel
1135: 
1136:         loc_oGrid.Column7.Visible  = THIS.this_lGrupoEntregas
1137:         loc_oGrid.Column7.ReadOnly = .T.
1138: 
1139:         loc_oGrid.Column8.Visible  = THIS.this_lGrupoPesos
1140:         loc_oGrid.Column8.ReadOnly = !loc_lEditavel
1141: 
1142:         loc_oGrid.Column9.ReadOnly  = .T.
1143:         loc_oGrid.Column10.ReadOnly = .T.
1144: 
1145:         THIS.txt_4c_TPeso.Visible = THIS.this_lGrupoPesos
1146:     ENDPROC
1147: 
1148:     *====================================================================
1149:     * AjustarBotaoApaga - Visible/Enabled de cmd_4c_Apaga, equivalente ao
1150:     * legado:
1151:     *   .Apaga.Visible = (CrSigCdOpe.Confes # 1) And
1152:     *                    InList(Op_Escolha, 'INSERIR', 'ALTERAR')
1153:     *   .Apaga.Enabled = .Apaga.Visible And
1154:     *                    fChecaAcesso(Padl(CrSigCdOpe.nDopes,8,'0'), "CANCITEM")
1155:     * CrSigCdOpe.Confes/nDopes recebidos no Init (Fase 7 -
1156:     * this_nConfes/this_nDopesOperacao).
1157:     *====================================================================
1158:     PROTECTED PROCEDURE AjustarBotaoApaga()
1159:         LOCAL loc_lVisivel
1160: 
1161:         loc_lVisivel = (THIS.this_nConfes <> 1) AND ;
1162:                        INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR")
1163: 
1164:         THIS.cmd_4c_Apaga.Visible = loc_lVisivel
1165:         THIS.cmd_4c_Apaga.Enabled = loc_lVisivel AND ;
1166:             fChecaAcesso(PADL(TRANSFORM(THIS.this_nDopesOperacao), 8, "0"), "CANCITEM")
1167:     ENDPROC
1168: 
1169:     *====================================================================
1170:     * EhLinhaIncompleta - Equivalente ao Thisform.cWhere do legado
1171:     * (Init): define quando a linha corrente da grade esta incompleta
1172:     * para a composicao de Tamanho/Cor/Embalagem exigida pelo grande
1173:     * grupo do item - usado por BtnApagaClick (so remove linha completa
1174:     * com quantidade; legado: "If (Not (&lcWhere.)) And Not
1175:     * IsEmpty(Qtds)"). Sem Case correspondente, a linha nunca e
1176:     * considerada incompleta (legado: cWhere = '.f.' por default).
1177:     *   Case (TipoEstos=2) Or (Cores=1 And Tams#1): IsEmpty(CodCors)
1178:     *   Case (TipoEstos=3) Or (Cores#1 And Tams=1): IsEmpty(CodTams)
1179:     *   Case (TipoEstos=4) Or (Cores=1 And Tams=1) : IsEmpty(CodCors) And IsEmpty(CodTams)
1180:     *   Case (Embs=1)                              : IsEmpty(CodEmbs)
1181:     *====================================================================
1182:     PROTECTED FUNCTION EhLinhaIncompleta()
1183:         LOCAL loc_lIncompleta
1184: 
1185:         IF !USED(THIS.this_cCursorGrade)
1186:             RETURN .F.
1187:         ENDIF
1188: 
1189:         SELECT (THIS.this_cCursorGrade)
1190:         loc_lIncompleta = .F.
1191: 
1192:         DO CASE
1193:             CASE THIS.this_nTipoEstos = 2 OR (THIS.this_lGrupoCores AND !THIS.this_lGrupoTams)
1194:                 loc_lIncompleta = EMPTY(ALLTRIM(NVL(codcors, "")))
1195:             CASE THIS.this_nTipoEstos = 3 OR (!THIS.this_lGrupoCores AND THIS.this_lGrupoTams)
1196:                 loc_lIncompleta = EMPTY(ALLTRIM(NVL(codtams, "")))
1197:             CASE THIS.this_nTipoEstos = 4 OR (THIS.this_lGrupoCores AND THIS.this_lGrupoTams)
1198:                 loc_lIncompleta = EMPTY(ALLTRIM(NVL(codcors, ""))) AND EMPTY(ALLTRIM(NVL(codtams, "")))

*-- Linhas 1223 a 1309:
1223:     * nesta task; ficam vazios/em branco e sao retomados na Fase 8,
1224:     * quando esse dado puder ser recebido via Init.
1225:     *====================================================================
1226:     PROTECTED PROCEDURE CarregarItensMovimento()
1227:         IF !USED(THIS.this_cCursorGrade)
1228:             RETURN
1229:         ENDIF
1230: 
1231:         IF THIS.this_oBusinessObject.BuscarItensMovimento(THIS.this_cEmpsMovimento, ;
1232:                 THIS.this_cDopesMovimento, THIS.this_nNumesMovimento, THIS.this_nCitensMovimento)
1233:             IF USED("cursor_4c_ItensMovTemp")
1234:                 SELECT (THIS.this_cCursorGrade)
1235:                 ZAP
1236:                 APPEND FROM DBF("cursor_4c_ItensMovTemp")
1237:                 USE IN cursor_4c_ItensMovTemp
1238:             ENDIF
1239:         ENDIF
1240: 
1241:         SELECT (THIS.this_cCursorGrade)
1242:         IF EOF() AND INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR") AND THIS.this_nSubNObrigs <> 1
1243:             APPEND BLANK
1244:             REPLACE cidchaves WITH LEFT(fUniqueIds(), 20), ;
1245:                     citens    WITH THIS.this_nCitensMovimento, ;
1246:                     qtdembs   WITH IIF(THIS.this_lGrupoEmbs, 0, 1), ;
1247:                     pesos     WITH IIF(THIS.this_lGrupoPesos, THIS.this_nPesoItem, 0), ;
1248:                     codcors   WITH "", ;
1249:                     codtams   WITH " ", ;
1250:                     codembs   WITH " "
1251:         ENDIF
1252: 
1253:         GO TOP IN (THIS.this_cCursorGrade)
1254:         THIS.grd_4c_Dados.Refresh()
1255:         THIS.GradeAfterRowColChange(1)
1256:     ENDPROC
1257: 
1258:     *====================================================================
1259:     * BtnApagaClick - Equivalente ao Apaga.Click do legado: remove a
1260:     * linha corrente da grade quando ela tem quantidade preenchida E nao
1261:     * esta incompleta para o grupo do item (EhLinhaIncompleta -
1262:     * equivalente ao "If (Not (&lcWhere.)) And Not IsEmpty(Qtds)" do
1263:     * legado, Fase 7), renumera a coluna de sequencia (#/citens no
1264:     * cursor local) e reinsere uma linha em branco quando a grade fica
1265:     * vazia (legado: "If Eof() And CrSigCdOpe.SubNObrigs # 1 / Insert
1266:     * Into crTpmMvIts(...)"). Os defaults de produto (CrTmpPro) ficam de
1267:     * fora pelo mesmo motivo documentado em CarregarItensMovimento.
1268:     *====================================================================
1269:     PROCEDURE BtnApagaClick()
1270:         LOCAL loc_nSeq
1271: 
1272:         IF !USED(THIS.this_cCursorGrade)
1273:             RETURN
1274:         ENDIF
1275: 
1276:         SELECT (THIS.this_cCursorGrade)
1277:         IF !EOF() AND !EMPTY(qtds) AND !THIS.EhLinhaIncompleta()
1278:             DELETE
1279:             GO TOP
1280: 
1281:             loc_nSeq = 1
1282:             SCAN
1283:                 REPLACE citens WITH loc_nSeq
1284:                 loc_nSeq = loc_nSeq + 1
1285:             ENDSCAN
1286:             GO TOP
1287: 
1288:             IF EOF() AND INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR") AND THIS.this_nSubNObrigs <> 1
1289:                 APPEND BLANK
1290:                 REPLACE cidchaves WITH LEFT(fUniqueIds(), 20), ;
1291:                         citens    WITH THIS.this_nCitensMovimento, ;
1292:                         qtdembs   WITH IIF(THIS.this_lGrupoEmbs, 0, 1), ;
1293:                         pesos     WITH IIF(THIS.this_lGrupoPesos, THIS.this_nPesoItem, 0), ;
1294:                         codcors   WITH "", ;
1295:                         codtams   WITH " ", ;
1296:                         codembs   WITH " "
1297:                 GO TOP
1298:             ENDIF
1299:         ENDIF
1300: 
1301:         THIS.grd_4c_Dados.Refresh()
1302:         THIS.GradeAfterRowColChange(1)
1303:     ENDPROC
1304: 
1305:     *====================================================================
1306:     * BtnOkClick - Equivalente ao ok.Click do legado: so roda a limpeza/
1307:     * validacao em INSERIR/ALTERAR ("If Inlist(Op_Escolha,'INSERIR',
1308:     * 'ALTERAR')" - Fase 7); em CONSULTAR/VISUALIZAR fecha direto, sem
1309:     * mexer no cursor. Remove linhas sem quantidade e exige Peso quando

*-- Linhas 1321 a 1386:
1321:     * fechamento do dialogo (equivalente a "Thisform.Release" +
1322:     * reabilitar o form pai) ja e completo e funcional.
1323:     *====================================================================
1324:     PROCEDURE BtnOkClick()
1325:         LOCAL loc_lPesoObrigFaltando
1326: 
1327:         IF INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR") AND USED(THIS.this_cCursorGrade)
1328:             SELECT (THIS.this_cCursorGrade)
1329:             SCAN FOR EMPTY(qtds) OR qtds = 0
1330:                 DELETE
1331:             ENDSCAN
1332:             GO TOP
1333: 
1334:             loc_lPesoObrigFaltando = .F.
1335:             IF THIS.this_lGrupoPesos AND THIS.this_nEPesos = 3
1336:                 SELECT (THIS.this_cCursorGrade)
1337:                 LOCATE FOR !EMPTY(qtds) AND EMPTY(pesos)
1338:                 loc_lPesoObrigFaltando = FOUND()
1339:             ENDIF
1340: 
1341:             IF loc_lPesoObrigFaltando
1342:                 MsgAviso("Obrigat" + CHR(243) + "rio informar o Peso de todos os itens com quantidade.", ;
1343:                     "Aten" + CHR(231) + CHR(227) + "o")
1344:                 THIS.grd_4c_Dados.Column8.SetFocus()
1345:                 RETURN
1346:             ENDIF
1347: 
1348:             GO TOP IN (THIS.this_cCursorGrade)
1349:         ENDIF
1350: 
1351:         THIS.this_lConfirmou = .T.
1352: 
1353:         IF VARTYPE(THIS.this_oFormPai) = "O" AND !ISNULL(THIS.this_oFormPai)
1354:             IF PEMSTATUS(THIS.this_oFormPai, "Enabled", 5)
1355:                 THIS.this_oFormPai.Enabled = .T.
1356:             ENDIF
1357:         ENDIF
1358: 
1359:         THIS.Release()
1360:     ENDPROC
1361: 
1362:     *====================================================================
1363:     * Destroy - Rede de seguranca: se o form pai foi desabilitado (ver
1364:     * Fase 4/8 - CarregarLista, equivalente ao "poForm.Enabled = .F."
1365:     * do legado, feito enquanto este dialogo modal esta aberto),
1366:     * reabilita-lo aqui garante que ele nao fique morto mesmo que este
1367:     * dialogo seja liberado por um caminho diferente do botao Encerrar
1368:     * (Release externo, erro). Repetir a atribuicao e inofensivo. A
1369:     * liberacao do Business Object e a restauracao do menu ja sao
1370:     * feitas por FormBase.Destroy() via DODEFAULT().
1371:     *====================================================================
1372:     PROCEDURE Destroy()
1373:         IF VARTYPE(THIS.this_oFormPai) = "O" AND !ISNULL(THIS.this_oFormPai)
1374:             IF PEMSTATUS(THIS.this_oFormPai, "Enabled", 5)
1375:                 THIS.this_oFormPai.Enabled = .T.
1376:             ENDIF
1377:         ENDIF
1378: 
1379:         IF USED(THIS.this_cCursorGrade)
1380:             USE IN (THIS.this_cCursorGrade)
1381:         ENDIF
1382: 
1383:         DODEFAULT()
1384:     ENDPROC
1385: 
1386: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigOpSitBO.prg):
*====================================================================
* SigOpSitBO.prg
*
* Business Object para discriminacao de item (Tamanho/Cor/Embalagem)
* movimentado em operacoes (SigOpSit - Descricao do Item)
* Tabela: SigMvIts
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigOpSitBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigMvIts)
    this_cCidChaves     = ""    && cidchaves char(20) - PK
    this_nCitens        = 0     && citens numeric(4,0)
    this_cEmps          = ""    && emps char(3)
    this_cDopes         = ""    && dopes char(20)
    this_nNumes         = 0     && numes numeric(6,0)
    this_cCpros         = ""    && cpros char(14)
    this_cCodEmbs       = ""    && codembs char(3)
    this_cCodTams       = ""    && codtams char(4)
    this_cCodCors       = ""    && codcors char(4)
    this_nQtds          = 0     && qtds numeric(9,3)
    this_nAQtds         = 0     && aqtds numeric(9,3)
    this_nQtdEmbs       = 0     && qtdembs numeric(5,1)
    this_nAQtdEmbs      = 0     && aqtdembs numeric(5,1)
    this_nQtBaixas      = 0     && qtbaixas numeric(9,3)
    this_nPrEmbs        = 0     && prembs numeric(9,3)
    this_cCodEmbEnts    = ""    && codembents char(3)
    this_nQtdEnts       = 0     && qtdents numeric(9,3)
    this_nCodBarras     = 0     && codbarras numeric(14,0)
    this_nPesos         = 0     && pesos numeric(9,3)
    this_nQtBxProds     = 0     && qtbxprods numeric(9,3)
    this_nQtProds       = 0     && qtprods numeric(9,3)
    this_dDataTrans     = {}    && datatrans datetime NULL
    this_cLocals        = ""    && locals char(10)
    this_nNTrans        = 0     && ntrans numeric(6,0)
    this_nQtReservas    = 0     && qtreservas numeric(9,3)
    this_cEmpDopNums    = ""    && empdopnums char(29)
    this_lChkSubN       = .F.   && chksubn bit
    this_nCompris       = 0     && compris numeric(6,2)
    this_dDtAlts        = {}    && dtalts datetime NULL
    this_cChaveExterna  = ""    && chaveexterna char(33)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMvIts"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigOpSitBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Chave real da tabela (cidchaves, PK fisica)
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Carrega do cursor SQL para as propriedades do BO.
    * SEMPRE usa SELECT (par_cAliasCursor) antes de acessar os campos -
    * "campo" fora disso eh sintaxe invalida em VFP9 (regra #9 CLAUDE.md).
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                THIS.this_cCidChaves    = TratarNulo(cidchaves, "")
                THIS.this_nCitens       = TratarNulo(citens, 0)
                THIS.this_cEmps         = TratarNulo(emps, "")
                THIS.this_cDopes        = TratarNulo(dopes, "")
                THIS.this_nNumes        = TratarNulo(numes, 0)
                THIS.this_cCpros        = TratarNulo(cpros, "")
                THIS.this_cCodEmbs      = TratarNulo(codembs, "")
                THIS.this_cCodTams      = TratarNulo(codtams, "")
                THIS.this_cCodCors      = TratarNulo(codcors, "")
                THIS.this_nQtds         = TratarNulo(qtds, 0)
                THIS.this_nAQtds        = TratarNulo(aqtds, 0)
                THIS.this_nQtdEmbs      = TratarNulo(qtdembs, 0)
                THIS.this_nAQtdEmbs     = TratarNulo(aqtdembs, 0)
                THIS.this_nQtBaixas     = TratarNulo(qtbaixas, 0)
                THIS.this_nPrEmbs       = TratarNulo(prembs, 0)
                THIS.this_cCodEmbEnts   = TratarNulo(codembents, "")
                THIS.this_nQtdEnts      = TratarNulo(qtdents, 0)
                THIS.this_nCodBarras    = TratarNulo(codbarras, 0)
                THIS.this_nPesos        = TratarNulo(pesos, 0)
                THIS.this_nQtBxProds    = TratarNulo(qtbxprods, 0)
                THIS.this_nQtProds      = TratarNulo(qtprods, 0)
                THIS.this_dDataTrans    = TratarNulo(datatrans, {})
                THIS.this_cLocals       = TratarNulo(locals, "")
                THIS.this_nNTrans       = TratarNulo(ntrans, 0)
                THIS.this_nQtReservas   = TratarNulo(qtreservas, 0)
                THIS.this_cEmpDopNums   = TratarNulo(empdopnums, "")
                THIS.this_nCompris      = TratarNulo(compris, 0)
                THIS.this_dDtAlts       = TratarNulo(dtalts, {})
                THIS.this_cChaveExterna = TratarNulo(chaveexterna, "")

                IF VARTYPE(chksubn) = "L"
                    THIS.this_lChkSubN = chksubn
                ELSE
                    THIS.this_lChkSubN = (NVL(chksubn, 0) = 1)
                ENDIF

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * BuscarItensMovimento - Carrega as linhas de SigMvIts do item de
    * movimento informado (emps/dopes/numes/citens), equivalente ao Init
    * legado ("Select * From crTpmMvIts Where CItens = crTpmMvItn.CItens",
    * Fase 7). SQLEXEC SEMPRE em cursor temporario (cursor_4c_ItensMovTemp)
    * - o form faz ZAP + APPEND FROM DBF() no cursor_4c_Dados ja ligado ao
    * grid (regra "SQLEXEC sobre alias de grid zera ColumnCount",
    * CLAUDE.md), nunca SQLEXEC direto nele. A lista de colunas do SELECT
    * fica na MESMA ORDEM do CREATE CURSOR de
    * FormSigOpSit.ConfigurarGrid (regra "ordem identica em todos os
    * locais").
    *====================================================================
    PROCEDURE BuscarItensMovimento(par_cEmps, par_cDopes, par_nNumes, par_nCitens)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cEmps, loc_cDopes, loc_nNumes, loc_nCitens
        loc_lSucesso = .F.

        TRY
            loc_cEmps   = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, "")
            loc_cDopes  = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, "")
            loc_nNumes  = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, 0)
            loc_nCitens = IIF(VARTYPE(par_nCitens) = "N", par_nCitens, 0)

            loc_cSQL = "SELECT cidchaves, citens, codtams, codcors, codembs, qtdembs, qtds,"
            loc_cSQL = loc_cSQL + " codembents, qtdents, pesos, codbarras FROM SigMvIts WHERE"
            loc_cSQL = loc_cSQL + " emps = "     + EscaparSQL(LEFT(loc_cEmps, 3))
            loc_cSQL = loc_cSQL + " AND dopes = "  + EscaparSQL(LEFT(loc_cDopes, 20))
            loc_cSQL = loc_cSQL + " AND numes = "  + FormatarNumeroSQL(loc_nNumes, 0)
            loc_cSQL = loc_cSQL + " AND citens = " + FormatarNumeroSQL(loc_nCitens, 0)
            loc_cSQL = loc_cSQL + " ORDER BY cidchaves"

            IF USED("cursor_4c_ItensMovTemp")
                USE IN cursor_4c_ItensMovTemp
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ItensMovTemp")

            IF loc_nResultado < 0
                MsgErro("Erro ao buscar itens do movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.BuscarItensMovimento")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro em SigMvIts (PROTECTED, chamado por
    * BusinessBase.Salvar() quando this_lNovoRegistro = .T.). cidchaves eh
    * a PK real da tabela - NUNCA string vazia, senao o 2o registro colide
    * no indice unico (regra #22 CLAUDE.md). empdopnums eh chave POSICIONAL
    * (Emps char(3) + Dopes char(20) + Str(Numes,6) = 29) - NUNCA ALLTRIM
    * nas partes internas, o padding faz parte da chave (regra #42).
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_cCidchaves, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cCidchaves = LEFT(fUniqueIds(), 20)
            THIS.this_cCidChaves  = loc_cCidchaves
            THIS.this_cEmpDopNums = PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cDopes, 20) + STR(THIS.this_nNumes, 6)

            loc_cSQL = "INSERT INTO SigMvIts ("
            loc_cSQL = loc_cSQL + "cidchaves, citens, emps, dopes, numes, cpros, codembs, codtams,"
            loc_cSQL = loc_cSQL + "codcors, qtds, aqtds, qtdembs, aqtdembs, qtbaixas, prembs, codembents,"
            loc_cSQL = loc_cSQL + "qtdents, codbarras, pesos, qtbxprods, qtprods, datatrans, locals, ntrans,"
            loc_cSQL = loc_cSQL + "qtreservas, empdopnums, chksubn, compris, dtalts, chaveexterna"
            loc_cSQL = loc_cSQL + ") VALUES ("
            loc_cSQL = loc_cSQL + EscaparSQL(loc_cCidchaves) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nCitens, 0) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cEmps, 3)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cDopes, 20)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nNumes, 0) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCpros, 14)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodEmbs, 3)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodTams, 4)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodCors, 4)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nAQtds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nAQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtBaixas, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nPrEmbs, 3) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodEmbEnts, 3)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtdEnts, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nCodBarras, 0) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nPesos, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtBxProds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtProds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarDataSQL(THIS.this_dDataTrans) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nNTrans, 0) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtReservas, 3) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cEmpDopNums, 29)) + ","
            loc_cSQL = loc_cSQL + IIF(THIS.this_lChkSubN, 1, 0) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nCompris, 2) + ","
            loc_cSQL = loc_cSQL + FormatarDataSQL(THIS.this_dDtAlts) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cChaveExterna, 33)) + ")"

            IF USED("cursor_4c_Insert")
                USE IN cursor_4c_Insert
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Insert")

            IF loc_nResultado < 0
                MsgErro("Erro ao inserir item do movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                THIS.RegistrarAuditoria("INSERT")
                IF USED("cursor_4c_Insert")
                    USE IN cursor_4c_Insert
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente em SigMvIts (WHERE cidchaves,
    * PK fisica real da tabela - regra #22 CLAUDE.md).
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cEmpDopNums = PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cDopes, 20) + STR(THIS.this_nNumes, 6)

            loc_cSQL = "UPDATE SigMvIts SET"
            loc_cSQL = loc_cSQL + " citens = "     + FormatarNumeroSQL(THIS.this_nCitens, 0) + ","
            loc_cSQL = loc_cSQL + " emps = "       + EscaparSQL(LEFT(THIS.this_cEmps, 3)) + ","
            loc_cSQL = loc_cSQL + " dopes = "      + EscaparSQL(LEFT(THIS.this_cDopes, 20)) + ","
            loc_cSQL = loc_cSQL + " numes = "      + FormatarNumeroSQL(THIS.this_nNumes, 0) + ","
            loc_cSQL = loc_cSQL + " cpros = "      + EscaparSQL(LEFT(THIS.this_cCpros, 14)) + ","
            loc_cSQL = loc_cSQL + " codembs = "    + EscaparSQL(LEFT(THIS.this_cCodEmbs, 3)) + ","
            loc_cSQL = loc_cSQL + " codtams = "    + EscaparSQL(LEFT(THIS.this_cCodTams, 4)) + ","
            loc_cSQL = loc_cSQL + " codcors = "    + EscaparSQL(LEFT(THIS.this_cCodCors, 4)) + ","
            loc_cSQL = loc_cSQL + " qtds = "       + FormatarNumeroSQL(THIS.this_nQtds, 3) + ","
            loc_cSQL = loc_cSQL + " aqtds = "      + FormatarNumeroSQL(THIS.this_nAQtds, 3) + ","
            loc_cSQL = loc_cSQL + " qtdembs = "    + FormatarNumeroSQL(THIS.this_nQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + " aqtdembs = "   + FormatarNumeroSQL(THIS.this_nAQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + " qtbaixas = "   + FormatarNumeroSQL(THIS.this_nQtBaixas, 3) + ","
            loc_cSQL = loc_cSQL + " prembs = "     + FormatarNumeroSQL(THIS.this_nPrEmbs, 3) + ","
            loc_cSQL = loc_cSQL + " codembents = " + EscaparSQL(LEFT(THIS.this_cCodEmbEnts, 3)) + ","
            loc_cSQL = loc_cSQL + " qtdents = "    + FormatarNumeroSQL(THIS.this_nQtdEnts, 3) + ","
            loc_cSQL = loc_cSQL + " codbarras = "  + FormatarNumeroSQL(THIS.this_nCodBarras, 0) + ","
            loc_cSQL = loc_cSQL + " pesos = "      + FormatarNumeroSQL(THIS.this_nPesos, 3) + ","
            loc_cSQL = loc_cSQL + " qtbxprods = "  + FormatarNumeroSQL(THIS.this_nQtBxProds, 3) + ","
            loc_cSQL = loc_cSQL + " qtprods = "    + FormatarNumeroSQL(THIS.this_nQtProds, 3) + ","
            loc_cSQL = loc_cSQL + " datatrans = "  + FormatarDataSQL(THIS.this_dDataTrans) + ","
            loc_cSQL = loc_cSQL + " locals = "     + EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ","
            loc_cSQL = loc_cSQL + " ntrans = "     + FormatarNumeroSQL(THIS.this_nNTrans, 0) + ","
            loc_cSQL = loc_cSQL + " qtreservas = " + FormatarNumeroSQL(THIS.this_nQtReservas, 3) + ","
            loc_cSQL = loc_cSQL + " empdopnums = " + EscaparSQL(LEFT(THIS.this_cEmpDopNums, 29)) + ","
            loc_cSQL = loc_cSQL + " chksubn = "    + IIF(THIS.this_lChkSubN, 1, 0) + ","
            loc_cSQL = loc_cSQL + " compris = "    + FormatarNumeroSQL(THIS.this_nCompris, 2) + ","
            loc_cSQL = loc_cSQL + " dtalts = "     + FormatarDataSQL(THIS.this_dDtAlts) + ","
            loc_cSQL = loc_cSQL + " chaveexterna = " + EscaparSQL(LEFT(THIS.this_cChaveExterna, 33))
            loc_cSQL = loc_cSQL + " WHERE cidchaves = " + EscaparSQL(THIS.this_cCidChaves)

            IF USED("cursor_4c_Update")
                USE IN cursor_4c_Update
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Update")

            IF loc_nResultado < 0
                MsgErro("Erro ao atualizar item do movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                THIS.RegistrarAuditoria("UPDATE")
                IF USED("cursor_4c_Update")
                    USE IN cursor_4c_Update
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

