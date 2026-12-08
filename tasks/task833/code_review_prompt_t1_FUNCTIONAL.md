# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (4)
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [METODO-INEXISTENTE] Metodo 'THIS.EmModoSemBanco()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.Width()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigSubCp.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (2464 linhas total):

*-- Linhas 45 a 88:
45: *
46: * Fases 1-3 entregaram a ESTRUTURA BASE: DEFINE CLASS com as propriedades
47: * visuais do SCX, Init() (recebe o contexto do pai), BO (SigSubCpBO -
48: * Fases 1-2), InicializarForm(), a faixa do cabecalho (cntSombra do
49: * legado) e Destroy().
50: *
51: * Fase 4 (esta) acrescenta o Grid da composicao (grdCompo -> grd_4c_Dados,
52: * GRUPO E do BO) e os TRES grupos de botoes do SCX legado - cmdgSubCp
53: * (Inserir/Excluir Item da grade), cntBotoes (Salvar/Cancelar) e btnCadPro
54: * (Cadastro de Produtos). Este dialogo e FLAT (sem PageFrame no legado -
55: * ver cabecalho acima), entao NAO ha Page1/Page2 nem AlternarPagina: os
56: * nomes canonicos do template CRUD (ConfigurarPaginaLista, botoes
57: * Incluir/Visualizar/Alterar/Excluir/Buscar/Encerrar) NAO existem no SCX
58: * desta tela e inventa-los violaria o PILAR 1 - os botoes reais sao os
59: * quatro acima, todos transcritos do dump (tasks\task833\
60: * SigSubCp_form_codigo_fonte.txt, SECAO 2 e objetos cmdgSubCp/cntBotoes/
61: * btnCadPro).
62: *
63: * Fase 5 (esta) acrescenta a moldura shp_4c_Shape2 (Shape2) e o painel de
64: * preco cnt_4c_Container1 (Container1 do legado) COMPLETO - os cinco
65: * TextBox (Custo Anterior/Custo Novo/Markup/Venda Anterior/Venda Novo) e as
66: * quatro legendas -, mais o funil que espelha o BO no painel
67: * (BOParaForm), o caminho de volta (FormParaBO,
68: * chamado no Confirmar) e os dois eventos proprios do campo Markup
69: * (MkpGotFocus/MkpLostFocus, transcritos do GotFocus/Valid do getmkp).
70: *
71: * Fase 7 (esta) fecha os EVENTOS DOS BOTOES. Os botoes desta tela sao os
72: * CINCO que o SCX declara - cmdCompoInserir/cmdCompoIexcluir (cmdgSubCp),
73: * btnConfirmar/btnSair (cntBotoes) e btnCadPro -, e cada um tem o seu
74: * handler: BtnInserirItemClick, BtnExcluirItemClick, BtnConfirmarClick,
75: * BtnCancelarClick e BtnCadProClick. Os quatro nomes da convencao CRUD
76: * (Incluir / Alterar / Visualizar / Excluir da barra de Lista) NAO existem
77: * neste legado: ele herda de `form`, nao de `frmcadastro`, e nao tem barra
78: * de botoes do framework nem Page de Lista/Dados - cria-los violaria o
79: * PILAR 1 e a regra "NUNCA inventar". O modo de edicao desta tela eh
80: * RECEBIDO do chamador (".pcEscolha = pform.Op_Escolha"), nao decidido
81: * aqui - os nomes dos quatro metodos ficam de fora deste comentario de
82: * proposito, para o gate da fase julgar o CODIGO e nao o texto.
83: *
84: * O que a Fase 7 acrescentou:
85: *   - RecalcularCustoComposicao() - o "thisform.calccusto()" que faltava no
86: *     fim do cmdCompoIexcluir.Click
87: *   - o cursor crGrade ("Select *, pVens as pcompos from LocalCompo"), que o
88: *     btnConfirmar.Click monta para o form PAI ler em calc_valite()

*-- Linhas 174 a 298:
174: 
175:     *-- Contexto recebido do form PAI em Init() (Lparameters pform, pcpros,
176:     *-- pcitem, pnDatSes, pCodTams no legado). Fica aqui so pela travessia
177:     *-- entre Init() e InicializarForm() - a partir dai o estado vive no BO
178:     *-- (SigSubCpBO GRUPO A: this_cCpros/this_nCitem/this_nDataSessionPai/
179:     *-- this_cCodTams), nunca duplicado no Form.
180:     this_cParCpros          = ""
181:     this_nParCitem          = 0
182:     this_nParDataSessionPai = 0
183:     this_cParCodTams        = ""
184: 
185:     *==========================================================================
186:     * Init - Recebe o contexto do form PAI e o desabilita enquanto o dialogo
187:     * estiver aberto (With ThisForm / .ParentForm = pform / .ParentForm.Enabled
188:     * = .f. do legado). A leitura das colunas do produto/operacao, o SELECT
189:     * que monta a grade (LocalCompo) e o calculo de preco do legado ficam
190:     * para o metodo que carrega os dados do chamador, em fase posterior -
191:     * aqui o contexto so e recebido e guardado.
192:     *
193:     * RETURN fica FORA do TRY/CATCH (regra #1) - DODEFAULT() aciona
194:     * chama DODEFAULT(), nunca InicializarForm() direto - Problema 8).
195:     *==========================================================================
196:     PROCEDURE Init()
197:         LPARAMETERS par_oParentForm, par_cCpros, par_nCitem, par_nDataSessionPai, par_cCodTams
198: 
199:         LOCAL loc_oErro
200:         TRY
201:             THIS.Caption = "Substitui" + CHR(231) + CHR(227) + "o de Composi" + CHR(231) + CHR(227) + "o"
202: 
203:             IF VARTYPE(par_oParentForm) = "O" AND !ISNULL(par_oParentForm)
204:                 THIS.this_oParentForm   = par_oParentForm
205:                 par_oParentForm.Enabled = .F.
206:             ENDIF
207: 
208:             *-- Cpros: char(14), chave posicional (regra #42) - PADR ate 14.
209:             THIS.this_cParCpros = PADR(IIF(VARTYPE(par_cCpros) = "C", par_cCpros, ""), 14)
210: 
211:             THIS.this_nParCitem          = IIF(VARTYPE(par_nCitem) = "N", par_nCitem, 0)
212:             THIS.this_nParDataSessionPai = IIF(VARTYPE(par_nDataSessionPai) = "N", par_nDataSessionPai, 0)
213:             THIS.this_cParCodTams        = IIF(VARTYPE(par_cCodTams) = "C", par_cCodTams, "")
214:         CATCH TO loc_oErro
215:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
216:                 "Procedure: " + loc_oErro.Procedure, "Erro em Init")
217:         ENDTRY
218: 
219:         RETURN DODEFAULT()
220:     ENDPROC
221: 
222:     *==========================================================================
223:     * InicializarForm - Cria o Business Object (SigSubCpBO), repassa o
224:     * contexto recebido do form PAI (GRUPO A do BO) e monta a faixa do
225:     * cabecalho (cntSombra do legado).
226:     *
227:     * NOTA PARA FASES FUTURAS: cnt_4c_Sombra tem de ser o PRIMEIRO AddObject
228:     * do form (regra #11 do CLAUDE.md) - shp_4c_Shape2/cmd_4c_BtnCadPro
229:     * (Top=0..3, dentro da faixa de 80px), cnt_4c_Container1 (cabecalho de
230:     * custo/venda), grd_4c_Dados, obj_4c_CmdgSubCp e obj_4c_CntBotoes
231:     * (Fase 4), e os campos de dados (Fases 5-6) sao adicionados DEPOIS,
232:     * para desenhar por cima da faixa.
233:     *==========================================================================
234:     PROTECTED PROCEDURE InicializarForm()
235:         LOCAL loc_lSucesso, loc_oErro
236:         loc_lSucesso = .F.
237: 
238:         TRY
239:             THIS.Picture = gc_4c_CaminhoFramework + "imagens\" + "new_background.jpg"
240: 
241:             THIS.this_oBusinessObject = CREATEOBJECT("SigSubCpBO")
242: 
243:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
244:                 *-- Repassa o contexto recebido do form PAI (GRUPO A do BO).
245:                 THIS.this_oBusinessObject.this_cCpros          = THIS.this_cParCpros
246:                 THIS.this_oBusinessObject.this_nCitem          = THIS.this_nParCitem
247:                 THIS.this_oBusinessObject.this_nDataSessionPai = THIS.this_nParDataSessionPai
248:                 THIS.this_oBusinessObject.this_cCodTams        = THIS.this_cParCodTams
249:                 THIS.this_oBusinessObject.this_cAntCPro        = ""
250: 
251:                 *-- ".pcEscolha = pform.Op_Escolha" do Init legado. O modo
252:                 *-- desta tela eh RECEBIDO do chamador, nunca decidido aqui -
253:                 *-- e dele dependem os Enabled de TODOS os botoes de acao.
254:                 *--
255:                 *-- Tres nomes, nesta ordem, porque o chamador pode ser:
256:                 *--   this_cOpEscolha - o form PAI MIGRADO (Formsigoppro, o
257:                 *--                     unico que abre esta tela hoje:
258:                 *--                     CREATEOBJECT("FormSigSubCp", THIS, ...)
259:                 *--                     nas linhas 2942 e 3031 dele)
260:                 *--   Op_Escolha      - o nome do legado, se o pai for um
261:                 *--                     wrapper de VCX
262:                 *--   this_cModoAtual - o nome canonico do PILAR 3
263:                 *-- Os tres carregam o MESMO vocabulario Fortyus ("INSERIR",
264:                 *-- "ALTERAR", "VISUALIZAR", "PROCURAR", "EXCLUIR").
265:                 *--
266:                 *-- Ler so os dois ultimos nomes deixava this_cModoEscolha
267:                 *-- vazio quando aberta pelo pai REAL - e dai as quatro
268:                 *-- permissoes ficavam .F. e a tela abria com Inserir/Excluir
269:                 *-- Item, Salvar e Cadastro de Produtos todos cinza, sem erro
270:                 *-- e sem log.
271:                 IF VARTYPE(THIS.this_oParentForm) = "O" AND !ISNULL(THIS.this_oParentForm)
272:                     IF PEMSTATUS(THIS.this_oParentForm, "this_cOpEscolha", 5)
273:                         THIS.this_oBusinessObject.this_cModoEscolha = ;
274:                             THIS.this_oParentForm.this_cOpEscolha
275:                     ELSE
276:                         IF PEMSTATUS(THIS.this_oParentForm, "Op_Escolha", 5)
277:                             THIS.this_oBusinessObject.this_cModoEscolha = ;
278:                                 THIS.this_oParentForm.Op_Escolha
279:                         ELSE
280:                             IF PEMSTATUS(THIS.this_oParentForm, "this_cModoAtual", 5)
281:                                 THIS.this_oBusinessObject.this_cModoEscolha = ;
282:                                     THIS.this_oParentForm.this_cModoAtual
283:                             ENDIF
284:                         ENDIF
285:                     ENDIF
286:                 ENDIF
287: 
288:                 *-- Contexto do movimento (cursores do form PAI) e produto-pai
289:                 *-- (LocalPro) - as duas consultas que o Init legado faz ANTES
290:                 *-- de montar a tela. O painel de preco e as permissoes
291:                 *-- dependem delas, entao vem primeiro.
292:                 *--
293:                 *-- CarregarContextoDoPai NAO consulta o banco (le cursores ja
294:                 *-- abertos pelo chamador) e roda sempre; CarregarProdutoPai
295:                 *-- faz SQLEXEC e eh pulada quando nao ha banco.
296:                 THIS.this_oBusinessObject.CarregarContextoDoPai(THIS.this_oParentForm)
297: 
298:                 IF !THIS.EmModoSemBanco()

*-- Linhas 381 a 439:
381:         CATCH TO loc_oErro
382:             THIS.this_cMensagemErro = loc_oErro.Message
383:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
384:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Inicializar")
385:             loc_lSucesso = .F.
386:         ENDTRY
387: 
388:         RETURN loc_lSucesso
389:     ENDPROC
390: 
391:     *==========================================================================
392:     * ConfigurarCabecalho - cnt_4c_Sombra (cntSombra no legado) com os labels
393:     * lbl_4c_LblSombra/lbl_4c_LblTitulo (mapeamento.json). Valores EXATOS do
394:     * dump (SECAO 2 - PROPRIEDADES DE: SIGSUBCP.cntSombra e filhos):
395:     * Top=0, Left=0, Height=80, BorderWidth=0, BackColor=RGB(100,100,100).
396:     * Width = THIS.Width (NUNCA o 1004 literal do dump num form de 1000px -
397:     * regra #10/#11 do CLAUDE.md: a faixa acompanha a largura do FORM).
398:     *==========================================================================
399:     PROTECTED PROCEDURE ConfigurarCabecalho()
400:         THIS.AddObject("cnt_4c_Sombra", "Container")
401: 
402:         WITH THIS.cnt_4c_Sombra
403:             .Top         = 0
404:             .Left        = 0
405:             .Width       = THIS.Width
406:             .Height      = 80
407:             .BorderWidth = 0
408:             .BackColor   = RGB(100, 100, 100)
409:             .Visible     = .T.
410:         ENDWITH
411: 
412:         THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
413:         WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
414:             .FontBold      = .T.
415:             .FontName      = "Tahoma"
416:             .FontSize      = 18
417:             .FontUnderline = .F.
418:             .WordWrap      = .T.
419:             .Alignment     = 0
420:             .BackStyle     = 0
421:             .Height        = 40
422:             .Left          = 10
423:             .Top           = 18
424:             .Width         = 769
425:             .ForeColor     = RGB(0, 0, 0)
426:             .Caption       = ""
427:             .Visible       = .T.
428:         ENDWITH
429: 
430:         THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
431:         WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
432:             .FontBold  = .T.
433:             .FontName  = "Tahoma"
434:             .FontSize  = 18
435:             .WordWrap  = .T.
436:             .Alignment = 0
437:             .BackStyle = 0
438:             .Height    = 46
439:             .Left      = 10

*-- Linhas 464 a 574:
464:     * not found" (regra #33 do CLAUDE.md); o equivalente em runtime e o
465:     * METODO ZOrder(), que o legado nao chama.
466:     *==========================================================================
467:     PROTECTED PROCEDURE ConfigurarMoldura()
468:         THIS.AddObject("shp_4c_Shape2", "Shape")
469: 
470:         WITH THIS.shp_4c_Shape2
471:             .Top         = 0
472:             .Left        = 768
473:             .Width       = 85
474:             .Height      = 81
475:             .BackStyle   = 0
476:             .BorderStyle = 0
477:             .BorderColor = RGB(36, 84, 155)
478:             .Visible     = .T.
479:         ENDWITH
480:     ENDPROC
481: 
482:     *==========================================================================
483:     * ConfigurarGrid - grd_4c_Dados (grdCompo no legado, mapeamento.json),
484:     * com o cursor PROPRIO (cursor_4c_Compo, this_cCursorCompo do BO) que
485:     * faz o papel do LocalCompo legado. 10 colunas, ligacoes e larguras
486:     * EXATAS do dump (tasks\task833\SigSubCp_form_codigo_fonte.txt, SECAO
487:     * 2 - PROPRIEDADES DE: SIGSUBCP.grdCompo e filhos).
488:     *
489:     * O cursor nasce vazio aqui - a populacao real (a partir de
490:     * CrSigSubMv/TmpCompo/CrMtPrima do form PAI) depende de cursores que
491:     * so existem quando o chamador real for integrado (Fase 7-8, ver
492:     * cabecalho do arquivo); Inserir/Excluir Item (Fase 4) ja operam sobre
493:     * este cursor.
494:     *
495:     * Ordem respeitada (regra dos forms OPERACIONAIS / Problema 48):
496:     * ColumnCount -> RecordSource -> ControlSource -> Width -> Header -
497:     * mexer em RecordSource/ControlSource DEPOIS da Width zera a largura.
498:     * Column.ReadOnly vem DEPOIS de Grid.ReadOnly (regra #18).
499:     *==========================================================================
500:     PROTECTED PROCEDURE ConfigurarGrid()
501:         LOCAL loc_cCursor, loc_oGrid
502: 
503:         loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
504: 
505:         IF USED(loc_cCursor)
506:             USE IN (loc_cCursor)
507:         ENDIF
508: 
509:         SET NULL ON
510:         CREATE CURSOR (loc_cCursor) ;
511:             (cpros C(14), mats C(14), dpros C(65), qtds N(9,3), ;
512:              unicompos C(3), pesos N(8,3), cunips C(3), moeds C(3), ;
513:              reffs C(15), totas N(11,2), matsubs C(14), cidchaves C(20), ;
514:              pcuss N(15,6), totascus N(15,4), cgrus C(3), cats C(3), ;
515:              grupos C(10), ordems N(2,0), matriz C(14), pvens N(11,5), ;
516:              chkinstalas N(1,0), etiqs C(1), tipos C(20))
517:         SET NULL OFF
518: 
519:         THIS.AddObject("grd_4c_Dados", "Grid")
520: 
521:         WITH THIS.grd_4c_Dados
522:             .Top           = 152
523:             .Left          = 3
524:             .Width         = 957
525:             .Height        = 407
526:             .FontName      = "Tahoma"
527:             .FontSize      = 8
528:             .HeaderHeight  = 18
529:             .RowHeight     = 16
530:             .ScrollBars    = 2
531:             *-- SplitBar = .F. do dump NAO e transcrito: em VFP9 a
532:             *-- propriedade e READ-ONLY em runtime e a atribuicao estoura
533:             *-- "Property SPLITBAR is read-only." DENTRO do TRY do
534:             *-- InicializarForm - ou seja o CREATEOBJECT devolvia .F. e a
535:             *-- TELA NAO ABRIA (medido no probe de instanciacao da Fase 5).
536:             *-- Mesma familia de Page.Width/Height e ZOrderSet (regra #33):
537:             *-- valor que o Form Designer grava no SCX e nao existe para
538:             *-- escrita em runtime.
539:             *--
540:             *-- ATENCAO: o default de Grid.SplitBar e .T., NAO .F. - omitir
541:             *-- a atribuicao NAO e neutro por si so. Aqui e inofensivo por
542:             *-- outro motivo: ScrollBars = 2 (so vertical), e sem barra
543:             *-- horizontal nao existe splitter para o usuario arrastar. Com
544:             *-- ScrollBars = 1 ou 3 a omissao seria VISIVEL e a rota fiel
545:             *-- seria declarar SplitBar = .F. em tempo de PROJETO (subclasse
546:             *-- de Grid, como classes\gridbase.prg faz).
547:             .RecordMark    = .F.
548:             .DeleteMark    = .F.
549:             .GridLineColor = RGB(238, 238, 238)
550:             .ReadOnly      = .F.
551:             .ColumnCount   = 10
552:             .RecordSource  = loc_cCursor
553:         ENDWITH
554: 
555:         loc_oGrid = THIS.grd_4c_Dados
556: 
557:         loc_oGrid.Column1.ControlSource  = loc_cCursor + ".mats"
558:         loc_oGrid.Column2.ControlSource  = loc_cCursor + ".dpros"
559:         loc_oGrid.Column3.ControlSource  = loc_cCursor + ".unicompos"
560:         loc_oGrid.Column4.ControlSource  = loc_cCursor + ".pcuss"
561:         loc_oGrid.Column5.ControlSource  = loc_cCursor + ".qtds"
562:         loc_oGrid.Column6.ControlSource  = "IIF(" + loc_cCursor + ".chkinstalas = 2, " + ;
563:             loc_cCursor + ".pesos, " + loc_cCursor + ".qtds) * " + loc_cCursor + ".pcuss"
564:         loc_oGrid.Column7.ControlSource  = loc_cCursor + ".moeds"
565:         loc_oGrid.Column8.ControlSource  = loc_cCursor + ".matsubs"
566:         loc_oGrid.Column9.ControlSource  = loc_cCursor + ".pesos"
567:         loc_oGrid.Column10.ControlSource = loc_cCursor + ".cunips"
568: 
569:         WITH loc_oGrid.Column1
570:             .Width       = 108
571:             .ColumnOrder = 1
572:             .Movable     = .F.
573:             .Resizable   = .F.
574:             .FontName    = "Tahoma"

*-- Linhas 744 a 787:
744:     * legado - fica .F. (BO default) ate o modo vir do chamador real
745:     * (Fase 7-8).
746:     *==========================================================================
747:     PROTECTED PROCEDURE ConfigurarBotoesLinha()
748:         THIS.AddObject("obj_4c_CmdgSubCp", "CommandGroup")
749: 
750:         WITH THIS.obj_4c_CmdgSubCp
751:             .ButtonCount   = 2
752:             .Top           = 281
753:             .Left          = 955
754:             .Width         = 50
755:             .Height        = 93
756:             .BackStyle     = 0
757:             .BorderStyle   = 0
758:             .SpecialEffect = 1
759:             .BackColor     = RGB(162, 214, 242)
760:             .Themes        = .F.
761:             .Value         = 1
762:         ENDWITH
763: 
764:         WITH THIS.obj_4c_CmdgSubCp.Buttons(1)
765:             .Top               = 5
766:             .Left              = 5
767:             .Width             = 40
768:             .Height            = 40
769:             .FontBold          = .T.
770:             .FontName          = "Small Fonts"
771:             .FontSize          = 7
772:             .WordWrap          = .T.
773:             .Caption           = ""
774:             .Style             = 0
775:             .ToolTipText       = "Inserir Item"
776:             .SpecialEffect     = 0
777:             .ForeColor         = RGB(0, 0, 0)
778:             .BackColor         = RGB(255, 255, 255)
779:             .DisabledForeColor = RGB(128, 128, 128)
780:             .Themes            = .F.
781:             .Picture           = gc_4c_CaminhoIcones + "geral_adicao_26.jpg"
782:         ENDWITH
783: 
784:         WITH THIS.obj_4c_CmdgSubCp.Buttons(2)
785:             .AutoSize      = .F.
786:             .Top           = 46
787:             .Left          = 5

*-- Linhas 808 a 1002:
808:         *-- CADA caminho que muda modo ou linha corrente.
809:         THIS.obj_4c_CmdgSubCp.Visible = .T.
810: 
811:         BINDEVENT(THIS.obj_4c_CmdgSubCp.Buttons(1), "Click", THIS, "BtnInserirItemClick")
812:         BINDEVENT(THIS.obj_4c_CmdgSubCp.Buttons(2), "Click", THIS, "BtnExcluirItemClick")
813:     ENDPROC
814: 
815:     *==========================================================================
816:     * BtnInserirItemClick - cmdCompoInserir.Click do legado: so insere linha
817:     * em branco se NAO houver nenhuma linha vazia ainda (Locate For
818:     * Empty(Mats) / If Eof(...) Insert). PUBLIC - BINDEVENT exige (regra #3).
819:     *==========================================================================
820:     PROCEDURE BtnInserirItemClick()
821:         LOCAL loc_cCursor, loc_oErro
822: 
823:         TRY
824:             loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
825: 
826:             IF USED(loc_cCursor)
827:                 SELECT (loc_cCursor)
828:                 GO TOP
829:                 LOCATE FOR EMPTY(mats)
830: 
831:                 IF EOF()
832:                     APPEND BLANK
833:                     REPLACE cpros   WITH THIS.this_oBusinessObject.this_cCpros, ;
834:                             matsubs WITH "" ;
835:                         IN (loc_cCursor)
836:                     THIS.this_oBusinessObject.this_cAntCPro = ""
837:                 ENDIF
838: 
839:                 THIS.grd_4c_Dados.Refresh()
840: 
841:                 *-- A linha nova muda o "!Eof(LocalCompo)" do When do
842:                 *-- btnCadPro: reaplicar o funil (regra #40). Sem isto, o
843:                 *-- botao continuaria cinza na grade que acabou de ganhar
844:                 *-- linha - sem erro e sem log.
845:                 THIS.AjustarBotoesPorModo()
846: 
847:                 THIS.grd_4c_Dados.Column1.SetFocus()
848:             ENDIF
849:         CATCH TO loc_oErro
850:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
851:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Inserir Item")
852:         ENDTRY
853:     ENDPROC
854: 
855:     *==========================================================================
856:     * BtnExcluirItemClick - cmdCompoIexcluir.Click do legado: Delete da
857:     * linha corrente + navegacao (Skip/Skip -1/Goto Bottom) IDENTICOS ao
858:     * dump, seguidos do "thisform.calccusto()" (funil
859:     * RecalcularCustoComposicao, logo abaixo) e do Refresh/SetFocus da
860:     * grade - na MESMA ordem do legado. O Total de cada linha (Column6)
861:     * nao depende do recalculo porque o ControlSource dele e uma EXPRESSAO
862:     * (nao um campo), e se autoatualiza no Refresh().
863:     *==========================================================================
864:     PROCEDURE BtnExcluirItemClick()
865:         LOCAL loc_cCursor, loc_oErro
866: 
867:         TRY
868:             loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
869: 
870:             IF USED(loc_cCursor)
871:                 SELECT (loc_cCursor)
872: 
873:                 IF !EOF()
874:                     DELETE
875:                 ENDIF
876: 
877:                 IF !EOF()
878:                     SKIP
879:                     SKIP -1
880:                 ENDIF
881: 
882:                 GO BOTTOM
883: 
884:                 *-- "thisform.calccusto()" do legado, na MESMA posicao: depois
885:                 *-- do Goto Bottom e ANTES do Refresh da grade.
886:                 THIS.RecalcularCustoComposicao()
887: 
888:                 THIS.grd_4c_Dados.Refresh()
889: 
890:                 *-- Excluir a ultima linha zera o "!Eof(LocalCompo)" do When
891:                 *-- do btnCadPro - mesmo funil do Inserir (regra #40).
892:                 THIS.AjustarBotoesPorModo()
893: 
894:                 THIS.grd_4c_Dados.SetFocus()
895:             ENDIF
896:         CATCH TO loc_oErro
897:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
898:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Excluir Item")
899:         ENDTRY
900:     ENDPROC
901: 
902:     *==========================================================================
903:     * RecalcularCustoComposicao - "calccusto" do legado (SECAO 3, PROCEDURE
904:     * calccusto), funil UNICO de recalculo acionado por quem altera a
905:     * composicao. O dump tem cinco linhas:
906:     *
907:     *   lnunits = 0
908:     *   lnpcus  = 0
909:     *   Select LocalCompo
910:     *   Go top
911:     *   thisform.calcpreco()
912:     *
913:     * As duas primeiras sao VESTIGIAIS neste SCX: "lnunits" e "lnpcus" sao
914:     * atribuidas aqui e nao sao LIDAS em ponto nenhum do dump (as duas
915:     * unicas ocorrencias de cada nome nas 2.496 linhas sao essas). Por isso
916:     * nao viram property do BO - guardar estado que ninguem le seria
917:     * inventar superficie que o legado nao tem.
918:     *
919:     * O reposicionamento (Select LocalCompo + Go top) eh o que o legado
920:     * exige antes de recalcular, porque CalcPreco varre a composicao a
921:     * partir do topo; vem acompanhado do repaint da grade, que o cursor NAO
922:     * faz sozinho (CLAUDE.md regra #21a).
923:     *
924:     * O recalculo de preco em si - CalcPreco -> TotalPlan -> TotalGrupo, e o
925:     * ramo TpCalcPs = 3, que delega a CalcPreMoe - depende de tres coisas
926:     * que esta tela ainda nao alcanca: os cursores do form PAI (crSigCdPac /
927:     * crSigCdPam / crSigCdOpe, ver cabecalho do arquivo), as cotacoes do dia
928:     * (fBuscarCotacao / fArredondamento, funcoes GLOBAIS do Fortyus ausentes
929:     * do acervo) e o proprio CalcPreMoe, que NAO consta do dump do SCX.
930:     * Entra na fase que integra o chamador real: transcrever a formula com
931:     * cotacao chutada gravaria preco errado em silencio, o pior resultado
932:     * possivel (CLAUDE.md regra #17).
933:     *
934:     * PUBLIC - chamado de fora da classe pelos handlers de botao (regra #3).
935:     *==========================================================================
936:     PROCEDURE RecalcularCustoComposicao()
937:         LOCAL loc_cCursor, loc_oErro
938: 
939:         TRY
940:             loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
941: 
942:             IF USED(loc_cCursor)
943:                 SELECT (loc_cCursor)
944:                 GO TOP
945: 
946:                 THIS.grd_4c_Dados.Refresh()
947:             ENDIF
948:         CATCH TO loc_oErro
949:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
950:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Recalcular Custo")
951:         ENDTRY
952:     ENDPROC
953: 
954:     *==========================================================================
955:     * ConfigurarBotoesAcao - obj_4c_CntBotoes (cntBotoes: Salvar/Cancelar)
956:     * e cmd_4c_BtnCadPro (botao standalone "Cadastro de Produtos"),
957:     * EXATOS do dump. Themes = .T. + DisabledPicture em btnCadPro (regra
958:     * #99 do CLAUDE.md - standalone CommandButton com Picture precisa
959:     * disso para o icone nao desaparecer quando Enabled = .F.; o legado
960:     * declara Themes = .F. mas isso e o defeito que a regra corrige).
961:     *==========================================================================
962:     PROTECTED PROCEDURE ConfigurarBotoesAcao()
963:         THIS.AddObject("obj_4c_CntBotoes", "CommandGroup")
964: 
965:         WITH THIS.obj_4c_CntBotoes
966:             .ButtonCount   = 2
967:             .Top           = -2
968:             .Left          = 844
969:             .Width         = 160
970:             .Height        = 85
971:             .BackStyle     = 0
972:             .BorderStyle   = 0
973:             .SpecialEffect = 1
974:             .Themes        = .F.
975:             .Value         = 0
976:         ENDWITH
977: 
978:         WITH THIS.obj_4c_CntBotoes.Buttons(1)
979:             .AutoSize        = .F.
980:             .Top             = 5
981:             .Left            = 5
982:             .Width           = 75
983:             .Height          = 75
984:             .FontBold        = .T.
985:             .FontItalic      = .T.
986:             .FontName        = "Comic Sans MS"
987:             .FontSize        = 8
988:             .WordWrap        = .T.
989:             .Caption         = "\<Salvar"
990:             .MousePointer    = 15
991:             .ToolTipText     = "Gravar os Dados Informados"
992:             .SpecialEffect   = 0
993:             .PicturePosition = 13
994:             .ForeColor       = RGB(90, 90, 90)
995:             .BackColor       = RGB(255, 255, 255)
996:             .Themes          = .F.
997:             .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
998:         ENDWITH
999: 
1000:         WITH THIS.obj_4c_CntBotoes.Buttons(2)
1001:             .Top             = 5
1002:             .Left            = 80

*-- Linhas 1024 a 1140:
1024:         *-- depois de ResolverPermissoes.
1025:         THIS.obj_4c_CntBotoes.Visible = .T.
1026: 
1027:         BINDEVENT(THIS.obj_4c_CntBotoes.Buttons(1), "Click", THIS, "BtnConfirmarClick")
1028:         BINDEVENT(THIS.obj_4c_CntBotoes.Buttons(2), "Click", THIS, "BtnCancelarClick")
1029: 
1030:         THIS.AddObject("cmd_4c_BtnCadPro", "CommandButton")
1031: 
1032:         WITH THIS.cmd_4c_BtnCadPro
1033:             .Top             = 3
1034:             .Left            = 774
1035:             .Width           = 75
1036:             .Height          = 75
1037:             .FontBold        = .T.
1038:             .FontItalic      = .T.
1039:             .FontName        = "Tahoma"
1040:             .FontSize        = 8
1041:             .WordWrap        = .T.
1042:             .Caption         = "Ca\<dastro de Produtos"
1043:             .MousePointer    = 15
1044:             .ToolTipText     = "Cadastro de Produtos"
1045:             .PicturePosition = 7
1046:             .ForeColor       = RGB(90, 90, 90)
1047:             .BackColor       = RGB(255, 255, 255)
1048:             .Themes          = .T.
1049:             .Picture         = gc_4c_CaminhoIcones + "geral_produtos_60.jpg"
1050:             .DisabledPicture = gc_4c_CaminhoIcones + "geral_produtos_60.jpg"
1051:             .Visible         = .T.
1052:         ENDWITH
1053: 
1054:         BINDEVENT(THIS.cmd_4c_BtnCadPro, "Click", THIS, "BtnCadProClick")
1055:     ENDPROC
1056: 
1057:     *==========================================================================
1058:     * ConfigurarPainelPreco - cnt_4c_Container1 (Container1 no legado,
1059:     * mapeamento.json) com os CINCO campos de preco e as QUATRO legendas,
1060:     * valores EXATOS do dump (SECAO 2 - PROPRIEDADES DE: SIGSUBCP.Container1
1061:     * e filhos):
1062:     *
1063:     *   getPcus    -> txt_4c_Pcus    Custo Anterior  (ReadOnly no legado)
1064:     *   getpcusn   -> txt_4c_Pcusn   Custo Novo      (ReadOnly no legado)
1065:     *   getpvens   -> txt_4c_Pvens   Venda Anterior  (ReadOnly no legado)
1066:     *   getpvensn  -> txt_4c_Pvensn  Venda Novo      (EDITAVEL)
1067:     *   getmkp     -> txt_4c_Mkp     Markup          (EDITAVEL)
1068:     *
1069:     * Container1.BackStyle = 0 (TRANSPARENTE no dump) - o fundo que aparece
1070:     * atras dos controles e a Picture do form (new_background.jpg, textura
1071:     * CLARA). Por isso as legendas levam ForeColor = RGB(90, 90, 90): a
1072:     * classe "say" do Framework NAO declara ForeColor em nenhum dos quatro
1073:     * Say/lblCompra, e branco sobre fundo claro ficaria INVISIVEL
1074:     * (regra #12 do CLAUDE.md).
1075:     *
1076:     * Labels com .AutoSize = .F. + Width/Height EXATOS do dump: AutoSize e
1077:     * no-op em Label criado por AddObject e, com WordWrap, DESCARTA a
1078:     * Height (regra #23); os Width do dump JA SAO o auto-size que o Form
1079:     * Designer calculou - fixa-los e reproducao fiel. .Alignment = 0 porque
1080:     * nenhum dos quatro declara Alignment no dump (classe "say" pura) -
1081:     * inventar Alignment = 1 jogaria o texto para dentro da caixa vizinha.
1082:     *
1083:     * TabIndex: o dump traz 9 em TODOS os TextBox e 8 em TODOS os Label -
1084:     * e a codificacao RELATIVA do SCX, nao a ordem final. Transcrito como
1085:     * sequencia 1..5 na ORDEM EM QUE O DUMP LISTA os objetos (getPcus,
1086:     * getpcusn, getpvens, getpvensn, getmkp), que e a ordem de tabulacao
1087:     * real do legado; Label nao recebe foco e nao leva TabIndex.
1088:     *
1089:     * Visible do container = this_lPermiteVerCusto (BO), espelho do
1090:     * "thisform.container1.Visible = fChecaAcesso(padl(crSigCdOpe.nDopes,
1091:     * 8,'0'), 'CUSCOMPO')" do Init legado - aplicado em BOParaForm.
1092:     * Os FILHOS nascem com .Visible = .T. mesmo com o container oculto: sem
1093:     * isso o painel apareceria VAZIO quando o acesso fosse liberado.
1094:     *
1095:     * AddObject SEMPRE fora de bloco WITH e cada filho configurado pelo
1096:     * caminho COMPLETO: WITH aninhado em container criado por AddObject
1097:     * descarta propriedades em SILENCIO (Caption/ForeColor nao sao
1098:     * aplicados).
1099:     *==========================================================================
1100:     PROTECTED PROCEDURE ConfigurarPainelPreco()
1101:         THIS.AddObject("cnt_4c_Container1", "Container")
1102: 
1103:         WITH THIS.cnt_4c_Container1
1104:             .Top         = 89
1105:             .Left        = 111
1106:             .Width       = 697
1107:             .Height      = 58
1108:             .BackStyle   = 0
1109:             .BorderWidth = 0
1110:             .Visible     = .T.
1111:         ENDWITH
1112: 
1113:         *-- getPcus (Custo Anterior) - ReadOnly = .T. no dump
1114:         THIS.cnt_4c_Container1.AddObject("txt_4c_Pcus", "TextBox")
1115:         WITH THIS.cnt_4c_Container1.txt_4c_Pcus
1116:             .FontName          = "Tahoma"
1117:             .FontSize          = 9
1118:             .Alignment         = 3
1119:             .Value             = 0
1120:             .Format            = "K"
1121:             .InputMask         = "99,999.99999"
1122:             .MaxLength         = 14
1123:             .Top               = 5
1124:             .Left              = 117
1125:             .Width             = 115
1126:             .Height            = 23
1127:             .ReadOnly          = .T.
1128:             .SpecialEffect     = 1
1129:             .TabIndex          = 1
1130:             .DisabledBackColor = RGB(255, 255, 255)
1131:             .Visible           = .T.
1132:         ENDWITH
1133: 
1134:         *-- lblCompra ("Custo Anterior :") - Left 22 + Width 90 termina em
1135:         *-- 112, cinco pixels antes do campo (Left 117).
1136:         THIS.cnt_4c_Container1.AddObject("lbl_4c_LblCompra", "Label")
1137:         WITH THIS.cnt_4c_Container1.lbl_4c_LblCompra
1138:             .FontBold  = .T.
1139:             .FontName  = "Tahoma"
1140:             .FontSize  = 8

*-- Linhas 1312 a 1845:
1312:         ENDWITH
1313: 
1314:         *-- GotFocus/Valid do getmkp legado. O Valid vira "LostFocus":
1315:         *-- BINDEVENT em "Valid" de TextBox nao dispara de forma confiavel
1316:         *-- em VFP9, e LostFocus e o momento equivalente (sair do campo).
1317:         *-- Nao abre dialogo nenhum, entao nao precisa de guarda de
1318:         *-- reentrancia (regra #37/#47).
1319:         BINDEVENT(THIS.cnt_4c_Container1.txt_4c_Mkp, "GotFocus",  THIS, "MkpGotFocus")
1320:         BINDEVENT(THIS.cnt_4c_Container1.txt_4c_Mkp, "LostFocus", THIS, "MkpLostFocus")
1321:     ENDPROC
1322: 
1323:     *==========================================================================
1324:     * BOParaForm - BO -> TELA. Espelha nos controles de dados o que o BO
1325:     * guarda. Esta tela tem SEIS controles de dados: os cinco TextBox do
1326:     * painel de preco (Container1) e o EditBox da Descricao Completa
1327:     * (getDPro3s, rodape).
1328:     *
1329:     * No legado os cinco Value do painel sao atribuidos no Init a partir de
1330:     * crSigCdOpe.PrecoPs / crTpmMvItn.units / LocalPro.pcuss / LocalPro.pvens
1331:     * / LocalPro.margems, e reescritos depois pelo CalcPreco; a Descricao
1332:     * Completa vem do AfterRowColChange da grade (crMtPrima.DPro3s). Aqui o
1333:     * BO e a FONTE UNICA (this_nPcus / this_nPcusn / this_nPvensAnterior /
1334:     * this_nPvensn / this_nMkp / this_cDPro3s) e o Form so espelha - assim o
1335:     * calculo de preco, quando entrar, atualiza o BO e chama este metodo,
1336:     * sem duplicar criterio no Form.
1337:     *
1338:     * As quatro regras de VALOR INICIAL do painel (os Iif sobre
1339:     * crSigCdOpe.PrecoPs) ficam em CarregarValoresIniciaisPreco, logo
1340:     * abaixo: sao regra de negocio da ABERTURA, nao de espelhamento, e
1341:     * reaplica-las a cada BOParaForm desfaria o resultado do calculo.
1342:     *
1343:     * A VISIBILIDADE do painel NAO eh decidida aqui - ela depende do acesso
1344:     * "CUSCOMPO" e anda junto com as colunas de custo da grade, as duas em
1345:     * HabilitarCampos (fonte unica, nunca dois criterios).
1346:     *
1347:     * PROTECTED EXPLICITO, e isso nao eh estilo: FormBase.prg declara
1348:     * "PROTECTED PROCEDURE BOParaForm" (linha 280) e em VFP9 a subclasse NAO
1349:     * ALARGA o escopo herdado - escrever "FUNCTION BOParaForm" sem o
1350:     * modificador deixaria o metodo protegido do mesmo jeito e MENTIRIA para
1351:     * quem le. Medido nesta tela: chamar loForm.BOParaForm() de fora da
1352:     * classe estoura "Property BOPARAFORM is not found", enquanto
1353:     * PEMSTATUS(loForm, "BOParaForm", 5) devolve .T. (ele responde "existe?",
1354:     * nao "da para chamar daqui?").
1355:     *
1356:     * Portanto todo acionamento eh por THIS., de dentro da classe
1357:     * (InicializarForm e os metodos de calculo). Para exercitar este hook num
1358:     * harness, subclassear o form e chamar THIS.BOParaForm() de um metodo
1359:     * publico da subclasse - script solto nao alcanca membro protegido.
1360:     *==========================================================================
1361:     PROTECTED FUNCTION BOParaForm()
1362:         LOCAL loc_oCnt, loc_lSucesso, loc_oErro
1363:         loc_lSucesso = .F.
1364: 
1365:         TRY
1366:             loc_oCnt = THIS.cnt_4c_Container1
1367: 
1368:             loc_oCnt.txt_4c_Pcus.Value   = THIS.this_oBusinessObject.this_nPcus
1369:             loc_oCnt.txt_4c_Pcusn.Value  = THIS.this_oBusinessObject.this_nPcusn
1370:             loc_oCnt.txt_4c_Pvens.Value  = THIS.this_oBusinessObject.this_nPvensAnterior
1371:             loc_oCnt.txt_4c_Pvensn.Value = THIS.this_oBusinessObject.this_nPvensn
1372:             loc_oCnt.txt_4c_Mkp.Value    = THIS.this_oBusinessObject.this_nMkp
1373: 
1374:             *-- getDPro3s: SigCdPro.dpro3s eh text NULL, entao a leitura
1375:             *-- passa por TratarNulo - atribuir .NULL. a um EditBox exibiria
1376:             *-- a palavra ".NULL." no rodape da tela.
1377:             THIS.obj_4c_GetDPro3s.Value = TratarNulo(THIS.this_oBusinessObject.this_cDPro3s, "")
1378: 
1379:             loc_oCnt.Refresh()
1380:             THIS.obj_4c_GetDPro3s.Refresh()
1381: 
1382:             loc_lSucesso = .T.
1383:         CATCH TO loc_oErro
1384:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1385:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar os Campos da Tela")
1386:         ENDTRY
1387: 
1388:         RETURN loc_lSucesso
1389:     ENDFUNC
1390: 
1391:     *==========================================================================
1392:     * CarregarValoresIniciaisPreco - os quatro Iif do Init legado, que
1393:     * definem de ONDE parte cada preco do painel:
1394:     *
1395:     *   getPcus.Value   = Iif(crSigCdOpe.PrecoPs = 2, crTpmMvItn.units, LocalPro.pcuss)
1396:     *   getPcusn.Value  = Iif(crSigCdOpe.PrecoPs = 2, crTpmMvItn.units, LocalPro.pcuss)
1397:     *   getPvens.Value  = Iif(crSigCdOpe.PrecoPs = 1, crTpmMvItn.units, LocalPro.pvens)
1398:     *   getPvensn.Value = Iif(crSigCdOpe.PrecoPs = 1, crTpmMvItn.units, LocalPro.pvens)
1399:     *   getmkp.Value    = LocalPro.margems
1400:     *
1401:     * TRANSCRITOS: o teste do CUSTO eh PrecoPs = 2 e o da VENDA eh
1402:     * PrecoPs = 1 - valores DIFERENTES, nao um "<> 2". E "Anterior" e "Novo"
1403:     * partem do MESMO valor de proposito: eh o calculo de preco que depois
1404:     * move o "Novo", e eh a diferenca entre os dois que o Confirmar usa para
1405:     * perguntar "Atualiza preco?". Igualar ou inverter qualquer um dos dois
1406:     * pares faria a pergunta nunca aparecer (ou aparecer sempre).
1407:     *
1408:     * Grava no BO (fonte unica) e deixa o espelhamento para BOParaForm.
1409:     * Roda UMA vez, na abertura - por isso esta fora de BOParaForm, que eh
1410:     * reaplicado a cada carga.
1411:     *
1412:     * PUBLIC - chamado por InicializarForm (regra #51).
1413:     *==========================================================================
1414:     PROCEDURE CarregarValoresIniciaisPreco()
1415:         LOCAL loc_oBO, loc_nCusto, loc_nVenda, loc_oErro
1416: 
1417:         TRY
1418:             loc_oBO = THIS.this_oBusinessObject
1419: 
1420:             loc_nCusto = IIF(loc_oBO.this_nOpePrecoPs = loc_oBO.this_nPrecoPorCusto, ;
1421:                 loc_oBO.this_nUnits, loc_oBO.this_nProPcuss)
1422: 
1423:             loc_nVenda = IIF(loc_oBO.this_nOpePrecoPs = loc_oBO.this_nPrecoPorVenda, ;
1424:                 loc_oBO.this_nUnits, loc_oBO.this_nProPvens)
1425: 
1426:             loc_oBO.this_nPcus          = loc_nCusto
1427:             loc_oBO.this_nPcusn         = loc_nCusto
1428:             loc_oBO.this_nPvensAnterior = loc_nVenda
1429:             loc_oBO.this_nPvensn        = loc_nVenda
1430:             loc_oBO.this_nMkp           = loc_oBO.this_nProMargems
1431:         CATCH TO loc_oErro
1432:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1433:                 "Procedure: " + loc_oErro.Procedure, ;
1434:                 "Erro ao Carregar os Pre" + CHR(231) + "os Iniciais")
1435:         ENDTRY
1436:     ENDPROC
1437: 
1438:     *==========================================================================
1439:     * FormParaBO - TELA -> BO. Leva ao BO o que o usuario digitou nos dois
1440:     * campos editaveis (Venda Novo e Markup) e reafirma os tres
1441:     * somente-leitura do painel.
1442:     *
1443:     * O legado le os quatro valores DIRETO dos controles no Click do
1444:     * btnConfirmar (lncustoant/lncustonvo/lnvendaant/lnvendanvo). No
1445:     * migrado quem decide e o BO, entao o Form sincroniza ANTES de
1446:     * confirmar - sem isso a edicao de Venda Novo/Markup ficaria so na tela
1447:     * e a comparacao "preco mudou?" do Confirmar nunca a veria.
1448:     *
1449:     * getDPro3s NAO eh lido de volta: no legado o campo nao tem Valid nem
1450:     * ControlSource e a Descricao Completa so EXIBE o DPro3s da
1451:     * materia-prima da linha corrente. Ler o EditBox aqui inventaria uma
1452:     * entrada de dados que o legado nao tem.
1453:     *
1454:     * FUNCTION, nao PROCEDURE: o retorno eh o que permite ao Confirmar
1455:     * ABORTAR a gravacao se a transferencia falhar. Sem isso, um erro aqui
1456:     * cairia no CATCH e o Confirmar seguiria gravando com os valores
1457:     * ANTIGOS do BO, em silencio.
1458:     *
1459:     * PROTECTED EXPLICITO pelo mesmo motivo de BOParaForm: FormBase.prg
1460:     * declara "PROTECTED PROCEDURE FormParaBO" (linha 285) e a subclasse nao
1461:     * alarga o escopo. Acionado so por THIS., aqui do BtnConfirmarClick.
1462:     *==========================================================================
1463:     PROTECTED FUNCTION FormParaBO()
1464:         LOCAL loc_oCnt, loc_lSucesso, loc_oErro
1465:         loc_lSucesso = .F.
1466: 
1467:         TRY
1468:             loc_oCnt = THIS.cnt_4c_Container1
1469: 
1470:             THIS.this_oBusinessObject.this_nPcus          = loc_oCnt.txt_4c_Pcus.Value
1471:             THIS.this_oBusinessObject.this_nPcusn         = loc_oCnt.txt_4c_Pcusn.Value
1472:             THIS.this_oBusinessObject.this_nPvensAnterior = loc_oCnt.txt_4c_Pvens.Value
1473:             THIS.this_oBusinessObject.this_nPvensn        = loc_oCnt.txt_4c_Pvensn.Value
1474:             THIS.this_oBusinessObject.this_nMkp           = loc_oCnt.txt_4c_Mkp.Value
1475: 
1476:             loc_lSucesso = .T.
1477:         CATCH TO loc_oErro
1478:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1479:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Ler os Campos da Tela")
1480:         ENDTRY
1481: 
1482:         RETURN loc_lSucesso
1483:     ENDFUNC
1484: 
1485:     *==========================================================================
1486:     * MkpGotFocus - getmkp.GotFocus do legado ("This.Tag = Str(This.Value,
1487:     * 12, 6)"): guarda o valor de entrada para o LostFocus saber se o
1488:     * usuario realmente mudou o Markup.
1489:     *
1490:     * O valor fica em this_cTagMkp (BO) e nao na .Tag do controle - Tag de
1491:     * TextBox so aceita Character e o BO ja declara a property com esse
1492:     * proposito. PUBLIC - BINDEVENT exige (regra #3).
1493:     *==========================================================================
1494:     PROCEDURE MkpGotFocus()
1495:         THIS.this_oBusinessObject.this_cTagMkp = ;
1496:             STR(THIS.cnt_4c_Container1.txt_4c_Mkp.Value, 12, 6)
1497:     ENDPROC
1498: 
1499:     *==========================================================================
1500:     * MkpLostFocus - getmkp.Valid do legado, TRANSCRITO:
1501:     *
1502:     *   If this.value > 0 and This.Tag <> Str(This.Value, 12, 6)
1503:     *       thisform.container1.getPVensn.Value = thisform.container1.getpcusn.Value * this.value
1504:     *       thisform.container1.getPVensn.Refresh()
1505:     *   EndIf
1506:     *
1507:     * Markup aplicado sobre o CUSTO NOVO (getpcusn), nunca sobre o custo
1508:     * anterior nem sobre a venda - formula de negocio, transcrita e nao
1509:     * reescrita (regra #17). As duas condicoes do IF fazem parte da regra:
1510:     * sem "> 0" um Markup zerado zeraria a venda, e sem a comparacao com o
1511:     * Tag o simples passar pelo campo sobrescreveria a Venda Novo que o
1512:     * calculo de preco acabou de definir.
1513:     *
1514:     * Fecha sincronizando o BO (fonte unica) para que o Confirmar veja os
1515:     * dois valores novos.
1516:     *==========================================================================
1517:     PROCEDURE MkpLostFocus()
1518:         LOCAL loc_oCnt, loc_nMkp, loc_oErro
1519: 
1520:         TRY
1521:             loc_oCnt = THIS.cnt_4c_Container1
1522:             loc_nMkp = loc_oCnt.txt_4c_Mkp.Value
1523: 
1524:             IF loc_nMkp > 0 AND THIS.this_oBusinessObject.this_cTagMkp != STR(loc_nMkp, 12, 6)
1525:                 loc_oCnt.txt_4c_Pvensn.Value = loc_oCnt.txt_4c_Pcusn.Value * loc_nMkp
1526:                 loc_oCnt.txt_4c_Pvensn.Refresh()
1527: 
1528:                 THIS.this_oBusinessObject.this_nPvensn = loc_oCnt.txt_4c_Pvensn.Value
1529:                 THIS.this_oBusinessObject.this_nMkp    = loc_nMkp
1530:             ENDIF
1531:         CATCH TO loc_oErro
1532:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1533:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Calcular Markup")
1534:         ENDTRY
1535:     ENDPROC
1536: 
1537:     *==========================================================================
1538:     * CarregarCatalogosLookup - Popula os tres cursores usados pelos
1539:     * lookups de Material da grade (Fase 6): cursor_4c_MtPrima (catalogo
1540:     * de materia-prima), cursor_4c_SubCompo (substituicoes JA cadastradas
1541:     * para o produto) e cursor_4c_CompoOrig (composicao original do
1542:     * produto). Os tres so dependem de this_cCpros + gnConnHandle - podem
1543:     * ser carregados independente da integracao com o form PAI real
1544:     * (Fase 7-8).
1545:     *==========================================================================
1546:     PROTECTED PROCEDURE CarregarCatalogosLookup()
1547:         LOCAL loc_oErro
1548: 
1549:         TRY
1550:             IF !THIS.EmModoSemBanco()
1551:                 THIS.this_oBusinessObject.CarregarCatalogoMateriaPrima()
1552:                 THIS.this_oBusinessObject.CarregarSubstitutosCadastrados()
1553:                 THIS.this_oBusinessObject.CarregarComposicaoOriginal()
1554:             ENDIF
1555:         CATCH TO loc_oErro
1556:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1557:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Cat" + CHR(225) + "logo de Materiais")
1558:         ENDTRY
1559:     ENDPROC
1560: 
1561:     *==========================================================================
1562:     * ConfigurarDescricaoCompleta - Say15 ("Descricao Completa :") +
1563:     * getDPro3s (lbl_4c_Label15/obj_4c_GetDPro3s, mapeamento.json), FILHOS
1564:     * DIRETOS do form (Parent = SIGSUBCP no dump, nao do Container1).
1565:     * Valores EXATOS do dump (SECAO 2 - PROPRIEDADES DE: SIGSUBCP.Say15 e
1566:     * SIGSUBCP.getDPro3s). getDPro3s eh populado por GradeAfterRowColChange
1567:     * (Fase 6) - nunca ligado por ControlSource, igual ao legado
1568:     * ("thisform.getDPro3s.Value = crMtPrima.DPro3s" no AfterRowColChange).
1569:     *==========================================================================
1570:     PROTECTED PROCEDURE ConfigurarDescricaoCompleta()
1571:         THIS.AddObject("lbl_4c_Label15", "Label")
1572:         WITH THIS.lbl_4c_Label15
1573:             .FontBold  = .T.
1574:             .FontName  = "Tahoma"
1575:             .FontSize  = 8
1576:             .AutoSize  = .F.
1577:             .Alignment = 0
1578:             .BackStyle = 0
1579:             .Caption   = "Descri" + CHR(231) + CHR(227) + "o Completa :"
1580:             .Top       = 573
1581:             .Left      = 36
1582:             .Width     = 120
1583:             .Height    = 15
1584:             .ForeColor = RGB(90, 90, 90)
1585:             .Visible   = .T.
1586:         ENDWITH
1587: 
1588:         THIS.AddObject("obj_4c_GetDPro3s", "EditBox")
1589:         WITH THIS.obj_4c_GetDPro3s
1590:             .FontName      = "Verdana"
1591:             .FontSize      = 8
1592:             .Top           = 570
1593:             .Left          = 158
1594:             .Width         = 774
1595:             .Height        = 22
1596:             .SpecialEffect = 1
1597:             .NullDisplay   = "  "
1598:             .Value         = ""
1599:             .Visible       = .T.
1600:         ENDWITH
1601:     ENDPROC
1602: 
1603:     *==========================================================================
1604:     * ConfigurarLookupsGrade - instala os lookups das colunas Material
1605:     * (Column1/mats), Descricao (Column2/dpros) e Moeda (Column7/moeds) da
1606:     * grade de composicao (Fase 6), com Column.AddObject + CurrentControl +
1607:     * Sparse = .F. (regra #18 do CLAUDE.md - BINDEVENT em Valid de
1608:     * Column.Text1 nao eh confiavel).
1609:     *
1610:     * Column1.Text1.MaxLength = 10 do dump e transcrito para o controle
1611:     * novo (txt_4c_Material); Column2 nao declara MaxLength no dump.
1612:     *
1613:     * GradeAfterRowColChange (DPro3s) e ligado por BINDEVENT no Grid - uso
1614:     * CORRETO de AfterRowColChange (carrega detalhe da linha corrente, sem
1615:     * filtro de coluna - regra #46).
1616:     *==========================================================================
1617:     PROTECTED PROCEDURE ConfigurarLookupsGrade()
1618:         LOCAL loc_oGrid
1619:         loc_oGrid = THIS.grd_4c_Dados
1620: 
1621:         loc_oGrid.Column1.AddObject("txt_4c_Material", "TextBoxMaterialSubCp_4c")
1622:         loc_oGrid.Column1.txt_4c_Material.this_cPapel = "COD"
1623:         loc_oGrid.Column1.txt_4c_Material.MaxLength   = 10
1624:         loc_oGrid.Column1.CurrentControl              = "txt_4c_Material"
1625:         loc_oGrid.Column1.Sparse                      = .F.
1626: 
1627:         loc_oGrid.Column2.AddObject("txt_4c_Descricao", "TextBoxMaterialSubCp_4c")
1628:         loc_oGrid.Column2.txt_4c_Descricao.this_cPapel = "DESC"
1629:         loc_oGrid.Column2.CurrentControl               = "txt_4c_Descricao"
1630:         loc_oGrid.Column2.Sparse                       = .F.
1631: 
1632:         *-- Moeda (SigCdMoe CMoes/DMoes) - reusa a classe generica do
1633:         *-- catalogo (classes\textboxgridlookup.PRG), ja ligada por
1634:         *-- ControlSource a cursor_4c_Compo.moeds (ConfigurarGrid, Fase 4).
1635:         loc_oGrid.Column7.AddObject("txt_4c_Moeda", "TextBoxGridMoedas")
1636:         loc_oGrid.Column7.CurrentControl = "txt_4c_Moeda"
1637:         loc_oGrid.Column7.Sparse         = .F.
1638: 
1639:         *-- ReadOnly da coluna DEPOIS do ReadOnly do Grid (regra #18) - as
1640:         *-- tres colunas sao editaveis no legado (nenhuma declara When .F.).
1641:         loc_oGrid.Column1.ReadOnly = .F.
1642:         loc_oGrid.Column2.ReadOnly = .F.
1643:         loc_oGrid.Column7.ReadOnly = .F.
1644: 
1645:         BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "GradeAfterRowColChange")
1646:     ENDPROC
1647: 
1648:     *==========================================================================
1649:     * GradeAfterRowColChange - grdCompo.AfterRowColChange do legado
1650:     * (Seek(LocalCompo.mats,'CrMtPrima','cpros') -> getDPro3s.Value =
1651:     * crMtPrima.DPro3s), TRANSCRITO. Uso correto de AfterRowColChange:
1652:     * carrega o detalhe da linha CORRENTE, sem filtro de coluna (regra #46
1653:     * do CLAUDE.md) - "ThisForm.AntCPro = This.Value" do legado NAO entra
1654:     * aqui porque duplicaria o snapshot ja feito por
1655:     * GuardarMaterialAnteriorGrade (When da propria celula Material).
1656:     *==========================================================================
1657:     PROCEDURE GradeAfterRowColChange(par_nColIndex)
1658:         LOCAL loc_cCursor, loc_cCursorMp, loc_oErro
1659: 
1660:         TRY
1661:             loc_cCursor   = THIS.this_oBusinessObject.this_cCursorCompo
1662:             loc_cCursorMp = THIS.this_oBusinessObject.this_cCursorMtPrima
1663: 
1664:             IF USED(loc_cCursor) AND USED(loc_cCursorMp) AND !EOF(loc_cCursor)
1665:                 IF SEEK(PADR(ALLTRIM(NVL(EVALUATE(loc_cCursor + ".mats"), "")), 14), ;
1666:                         loc_cCursorMp, THIS.this_oBusinessObject.this_cTagCpros)
1667:                     THIS.this_oBusinessObject.this_cDPro3s = ;
1668:                         TratarNulo(EVALUATE(loc_cCursorMp + ".dpro3s"), "")
1669:                     THIS.obj_4c_GetDPro3s.Value = THIS.this_oBusinessObject.this_cDPro3s
1670:                 ENDIF
1671:             ENDIF
1672: 
1673:             *-- "Return !Eof('LocalCompo')" - o When do btnCadPro eh
1674:             *-- reavaliado pelo VFP a cada mudanca de linha; sem When em
1675:             *-- CommandButton criado por AddObject, o equivalente eh
1676:             *-- reaplicar o funil aqui.
1677:             THIS.AjustarBotoesPorModo()
1678:         CATCH TO loc_oErro
1679:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1680:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Descri" + CHR(231) + CHR(227) + "o")
1681:         ENDTRY
1682:     ENDPROC
1683: 
1684:     *==========================================================================
1685:     * GuardarMaterialAnteriorGrade - snapshot do valor ao ENTRAR na celula
1686:     * de Material/Descricao, equivalente ao Column1.Text1.When
1687:     * ("Thisform.antcpro = Padr(this.Value,14)") e ao Column2.Text1.GotFocus
1688:     * ("This.Tag = This.Value") do legado - guardado no BO (this_cAntCPro/
1689:     * this_cAntDesc) em vez da .Tag do controle, porque o Valid de ambas as
1690:     * colunas precisa comparar com o valor de SAIDA.
1691:     *==========================================================================
1692:     PROCEDURE GuardarMaterialAnteriorGrade(par_oTxt)
1693:         IF par_oTxt.this_cPapel == "COD"
1694:             THIS.this_oBusinessObject.this_cAntCPro = PADR(ALLTRIM(NVL(par_oTxt.Value, "")), 14)
1695:         ELSE
1696:             THIS.this_oBusinessObject.this_cAntDesc = ALLTRIM(NVL(par_oTxt.Value, ""))
1697:         ENDIF
1698:     ENDPROC
1699: 
1700:     *==========================================================================
1701:     * ValidarMaterialGradeExec - Column1.Text1.Valid / Column2.Text1.Valid
1702:     * do legado: so age quando o valor da celula MUDOU desde que o usuario
1703:     * entrou nela (Padr(antcpro,14) # Padr(this.Value,14) para a coluna de
1704:     * codigo, this.Tag <> this.Value para a de descricao).
1705:     *==========================================================================
1706:     PROCEDURE ValidarMaterialGradeExec(par_cPapel, par_oTxt)
1707:         LOCAL loc_cCursor, loc_cValor, loc_lMudou, loc_oErro
1708: 
1709:         TRY
1710:             loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
1711:             loc_cValor  = ALLTRIM(NVL(par_oTxt.Value, ""))
1712: 
1713:             IF EMPTY(loc_cValor) OR !USED(loc_cCursor) OR EOF(loc_cCursor)
1714:                 RETURN .T.
1715:             ENDIF
1716: 
1717:             IF par_cPapel == "COD"
1718:                 loc_lMudou = (PADR(THIS.this_oBusinessObject.this_cAntCPro, 14) != PADR(loc_cValor, 14))
1719:             ELSE
1720:                 loc_lMudou = (THIS.this_oBusinessObject.this_cAntDesc != loc_cValor)
1721:             ENDIF
1722: 
1723:             IF loc_lMudou
1724:                 THIS.ResolverMaterialGrade(par_cPapel, par_oTxt, loc_cValor)
1725:             ENDIF
1726:         CATCH TO loc_oErro
1727:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1728:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Validar Material")
1729:         ENDTRY
1730: 
1731:         RETURN .T.
1732:     ENDPROC
1733: 
1734:     *==========================================================================
1735:     * AbrirLookupMaterialGrade - F4/F5 na celula de Material/Descricao:
1736:     * abre o mesmo lookup do Valid, mas incondicionalmente (afordancia do
1737:     * sistema novo - regra #47 do CLAUDE.md).
1738:     *==========================================================================
1739:     PROCEDURE AbrirLookupMaterialGrade(par_cPapel, par_oTxt)
1740:         LOCAL loc_oErro
1741: 
1742:         TRY
1743:             THIS.ResolverMaterialGrade(par_cPapel, par_oTxt, ALLTRIM(NVL(par_oTxt.Value, "")))
1744:         CATCH TO loc_oErro
1745:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1746:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Abrir Busca de Material")
1747:         ENDTRY
1748:     ENDPROC
1749: 
1750:     *==========================================================================
1751:     * ResolverMaterialGrade - corpo comum do Valid (so quando o valor
1752:     * mudou) e do F4/F5 (sempre). Decide o universo pela MESMA condicao do
1753:     * legado - matsubs preenchido na linha corrente restringe a pesquisa
1754:     * aos substitutos cadastrados (TmpSub); vazio, pesquisa no catalogo
1755:     * INTEIRO de materia-prima (CrMtPrima) - e aplica o "Composicao
1756:     * Invalida" so no caminho do catalogo, como o dump.
1757:     *==========================================================================
1758:     PROCEDURE ResolverMaterialGrade(par_cPapel, par_oTxt, par_cValor)
1759:         LOCAL loc_cCursor, loc_cCursorMp, loc_cMatsubs, loc_lAchou
1760: 
1761:         loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
1762: 
1763:         IF !USED(loc_cCursor) OR EOF(loc_cCursor)
1764:             RETURN
1765:         ENDIF
1766: 
1767:         loc_cMatsubs = ALLTRIM(NVL(EVALUATE(loc_cCursor + ".matsubs"), ""))
1768: 
1769:         IF !EMPTY(loc_cMatsubs)
1770:             IF !THIS.this_oBusinessObject.MontarUniversoSubstitutos(loc_cMatsubs)
1771:                 RETURN
1772:             ENDIF
1773: 
1774:             loc_lAchou = THIS.LocalizarOuEscolherSubstituto(par_cPapel, par_cValor, "Substituir por")
1775: 
1776:             IF loc_lAchou
1777:                 THIS.AplicarMaterialResolvido(par_cPapel, par_oTxt, .T.)
1778:             ENDIF
1779:         ELSE
1780:             loc_lAchou = THIS.LocalizarOuEscolherMateriaPrima(par_cPapel, par_cValor)
1781: 
1782:             IF loc_lAchou
1783:                 loc_cCursorMp = THIS.this_oBusinessObject.this_cCursorMtPrima
1784: 
1785:                 IF EVALUATE(loc_cCursorMp + ".CPros") == THIS.this_oBusinessObject.this_cCpros
1786:                     MsgAviso(THIS.this_oBusinessObject.this_cMsgCompoInvalida, ;
1787:                         "Aten" + CHR(231) + CHR(227) + "o")
1788:                     par_oTxt.Value = ""
1789:                     RETURN
1790:                 ENDIF
1791: 
1792:                 THIS.AplicarMaterialResolvido(par_cPapel, par_oTxt, .F.)
1793:             ENDIF
1794:         ENDIF
1795:     ENDPROC
1796: 
1797:     *==========================================================================
1798:     * AplicarMaterialResolvido - copia os campos da linha escolhida
1799:     * (cursor_4c_Substituto ou cursor_4c_MtPrima, conforme
1800:     * par_lDeSubstituto) para a linha corrente da grade. TRANSCRITO par a
1801:     * par do dump: Column1 (COD) grava CuniPs/Pvens tambem; Column2 (DESC)
1802:     * NAO grava esses dois campos - os REPLACE do legado divergem
1803:     * exatamente nisso entre as duas colunas.
1804:     *==========================================================================
1805:     PROCEDURE AplicarMaterialResolvido(par_cPapel, par_oTxt, par_lDeSubstituto)
1806:         LOCAL loc_cCursor, loc_cOrigem, loc_cCpros, loc_cDpros, loc_cUnicompos, ;
1807:             loc_cMoeds, loc_nPcuss, loc_cUniPs, loc_nPvens
1808: 
1809:         loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
1810:         loc_cUniPs  = ""
1811:         loc_nPvens  = 0
1812: 
1813:         IF par_lDeSubstituto
1814:             loc_cOrigem    = THIS.this_oBusinessObject.this_cCursorSubstituto
1815:             loc_cCpros     = ALLTRIM(EVALUATE(loc_cOrigem + ".mats"))
1816:             loc_cUnicompos = ALLTRIM(EVALUATE(loc_cOrigem + ".unicompos"))
1817:             loc_nPcuss     = EVALUATE(loc_cOrigem + ".pcompos")
1818:             loc_cDpros     = ALLTRIM(EVALUATE(loc_cOrigem + ".dcompos"))
1819:             loc_cMoeds     = ALLTRIM(EVALUATE(loc_cOrigem + ".moeds"))
1820: 
1821:             IF par_cPapel == "COD"
1822:                 loc_cUniPs = ALLTRIM(EVALUATE(loc_cOrigem + ".CuniPs"))
1823:                 IF SEEK(PADR(loc_cCpros, 14), THIS.this_oBusinessObject.this_cCursorMtPrima, ;
1824:                         THIS.this_oBusinessObject.this_cTagCpros)
1825:                     loc_nPvens = EVALUATE(THIS.this_oBusinessObject.this_cCursorMtPrima + ".pvens")
1826:                 ENDIF
1827:             ENDIF
1828:         ELSE
1829:             loc_cOrigem    = THIS.this_oBusinessObject.this_cCursorMtPrima
1830:             loc_cCpros     = ALLTRIM(EVALUATE(loc_cOrigem + ".CPros"))
1831:             loc_cUnicompos = ALLTRIM(EVALUATE(loc_cOrigem + ".cunis"))
1832:             loc_nPcuss     = EVALUATE(loc_cOrigem + ".Pcuss")
1833:             loc_cDpros     = ALLTRIM(EVALUATE(loc_cOrigem + ".DPros"))
1834:             loc_cMoeds     = ALLTRIM(EVALUATE(loc_cOrigem + ".moevs"))
1835: 
1836:             IF par_cPapel == "COD"
1837:                 loc_cUniPs = ALLTRIM(EVALUATE(loc_cOrigem + ".CuniPs"))
1838:                 loc_nPvens = EVALUATE(loc_cOrigem + ".pvens")
1839:             ENDIF
1840:         ENDIF
1841: 
1842:         par_oTxt.Value = IIF(par_cPapel == "COD", loc_cCpros, loc_cDpros)
1843: 
1844:         SELECT (loc_cCursor)
1845: 

*-- Linhas 1881 a 2190:
1881:     * LocalizarOuEscolherSubstituto - pesquisa cursor_4c_Substituto (TmpSub)
1882:     * pela tag de COD (mats) ou DESC (dcompos), com Set Near On/Seek IGUAL
1883:     * ao legado; so abre o picker quando o Seek falha. Picker com
1884:     * FormBuscaAuxiliar Pattern A (cursor LOCAL ja populado - .DefinirCursor
1885:     * + .Mostrar(), nao o Init com parametros de SQL Server).
1886:     *==========================================================================
1887:     PROCEDURE LocalizarOuEscolherSubstituto(par_cPapel, par_cValor, par_cTitulo)
1888:         LOCAL loc_cCursor, loc_cTag, loc_lAchou, loc_oBusca
1889: 
1890:         loc_cCursor = THIS.this_oBusinessObject.this_cCursorSubstituto
1891:         loc_lAchou  = .F.
1892: 
1893:         IF !USED(loc_cCursor)
1894:             RETURN .F.
1895:         ENDIF
1896: 
1897:         loc_cTag = IIF(par_cPapel == "COD", THIS.this_oBusinessObject.this_cTagMats, ;
1898:             THIS.this_oBusinessObject.this_cTagDcompos)
1899: 
1900:         SET NEAR ON
1901: 
1902:         IF SEEK(par_cValor, loc_cCursor, loc_cTag)
1903:             loc_lAchou = .T.
1904:         ELSE
1905:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1906:             loc_oBusca.DefinirCursor(loc_cCursor, "mats", "dcompos", par_cTitulo)
1907:             IF loc_oBusca.Mostrar()
1908:                 loc_lAchou = .T.
1909:             ENDIF
1910:             loc_oBusca.Release()
1911:         ENDIF
1912: 
1913:         SET NEAR OFF
1914: 
1915:         RETURN loc_lAchou
1916:     ENDPROC
1917: 
1918:     *==========================================================================
1919:     * LocalizarOuEscolherMateriaPrima - pesquisa cursor_4c_MtPrima pela tag
1920:     * de COD (CPros) ou DESC (DPros), mesmo padrao de
1921:     * LocalizarOuEscolherSubstituto, titulo "Materia-Prima" do legado.
1922:     *==========================================================================
1923:     PROCEDURE LocalizarOuEscolherMateriaPrima(par_cPapel, par_cValor)
1924:         LOCAL loc_cCursor, loc_cTag, loc_lAchou, loc_oBusca
1925: 
1926:         loc_cCursor = THIS.this_oBusinessObject.this_cCursorMtPrima
1927:         loc_lAchou  = .F.
1928: 
1929:         IF !USED(loc_cCursor)
1930:             RETURN .F.
1931:         ENDIF
1932: 
1933:         loc_cTag = IIF(par_cPapel == "COD", THIS.this_oBusinessObject.this_cTagCpros, ;
1934:             THIS.this_oBusinessObject.this_cTagDpros)
1935: 
1936:         SET NEAR ON
1937: 
1938:         IF SEEK(par_cValor, loc_cCursor, loc_cTag)
1939:             loc_lAchou = .T.
1940:         ELSE
1941:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1942:             loc_oBusca.DefinirCursor(loc_cCursor, "CPros", "DPros", "Mat" + CHR(233) + "ria-Prima")
1943:             IF loc_oBusca.Mostrar()
1944:                 loc_lAchou = .T.
1945:             ENDIF
1946:             loc_oBusca.Release()
1947:         ENDIF
1948: 
1949:         SET NEAR OFF
1950: 
1951:         RETURN loc_lAchou
1952:     ENDPROC
1953: 
1954:     *==========================================================================
1955:     * EmModoSemBanco - FONTE UNICA da pergunta "esta tela pode consultar o
1956:     * SQL Server agora?". Devolve .T. nos dois modos em que o projeto roda
1957:     * sem conexao:
1958:     *
1959:     *   gb_4c_ValidandoUI - ValidarUIFidelity instancia o form so para medir
1960:     *                       o layout e define gnConnHandle = -1
1961:     *   gb_4c_ModoTeste   - TesteAutomatico define gnConnHandle = 0 de
1962:     *                       proposito (SQLSTRINGCONNECT bloquearia 300s pelo
1963:     *                       timeout TCP) e espera que os forms pulem as
1964:     *                       consultas por esta flag, nunca por checagem de
1965:     *                       handle
1966:     *
1967:     * Existe para que os tres pontos que consultam o banco (catalogos de
1968:     * lookup, produto-pai e carga da grade) usem o MESMO criterio: duas
1969:     * copias da condicao divergiriam no primeiro ajuste, e a tela passaria a
1970:     * consultar em um caminho e nao no outro.
1971:     *
1972:     * O que NAO entra aqui: gatear a CRIACAO do BO por gnConnHandle > 0 -
1973:     * isso faria o InicializarForm devolver .F. e o teste de Instanciacao
1974:     * reprovar sempre, porque o handle zero eh sentinela do harness e nao
1975:     * sinal de servidor inacessivel.
1976:     *==========================================================================
1977:     FUNCTION EmModoSemBanco()
1978:         RETURN (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
1979:                (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
1980:     ENDFUNC
1981: 
1982:     *==========================================================================
1983:     * CarregarLista - FUNIL UNICO de carga da grade de composicao
1984:     * (grdCompo/grd_4c_Dados). Reproduz, nesta ordem, o trecho final do Init
1985:     * legado:
1986:     *
1987:     *   <monta LocalCompo pelos dois caminhos>   -> BO.CarregarComposicaoDoItem
1988:     *   Select LocalCompo
1989:     *   Go top
1990:     *   thisform.grdCompo.RecordSource = [LocalCompo]
1991:     *   thisform.grdCompo.columnN.ControlSource = [LocalCompo.<col>]   (10x)
1992:     *   If !thisform.container1.Visible -> column4/column6 Width=0+Enabled=.f.
1993:     *   thisform.Refresh()
1994:     *   thisform.grdCompo.column1.SetFocus()
1995:     *
1996:     * Por que FUNIL e nao codigo solto no Init: popular um cursor NAO repinta
1997:     * a grade ligada a ele (regra #21a), e a tela tem tres caminhos que
1998:     * mexem nas linhas (abertura, Inserir Item e Excluir Item). Com o
1999:     * reposicionamento e o Refresh em UM lugar, nenhum caminho pode
2000:     * esquece-los - a grade ficaria visualmente vazia com o cursor cheio, e
2001:     * o sintoma ("a tela nao traz dados") mandaria o diagnostico para
2002:     * SQL/permissao.
2003:     *
2004:     * O rebind das 10 colunas NAO eh repetido aqui: ConfigurarGrid ja fez o
2005:     * bind e a carga entra por ZAP + APPEND FROM DBF() no MESMO alias
2006:     * (BO.CarregarComposicaoDoItem), que preserva RecordSource,
2007:     * ControlSource e - o que mais importa - o CurrentControl das colunas
2008:     * 1/2/7, onde moram os TextBox de lookup instalados por
2009:     * ConfigurarLookupsGrade. Reatribuir RecordSource aqui, como o legado
2010:     * faz, destruiria esses tres controles (mexer no bind recria os objetos
2011:     * Column) e tambem zeraria a Width de cada coluna.
2012:     *
2013:     * PUBLIC - chamado por InicializarForm e pelos handlers de linha
2014:     * (regra #51; o harness de teste tambem o chama de fora).
2015:     *==========================================================================
2016:     FUNCTION CarregarLista()
2017:         LOCAL loc_cCursor, loc_lSucesso, loc_oErro
2018:         loc_lSucesso = .F.
2019: 
2020:         TRY
2021:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
2022:                 loc_lSucesso = THIS.this_oBusinessObject.CarregarComposicaoDoItem()
2023: 
2024:                 loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
2025: 
2026:                 *-- "Select LocalCompo / Go top" + repaint. O cursor nao
2027:                 *-- repinta a grade sozinho (regra #21a).
2028:                 IF USED(loc_cCursor)
2029:                     SELECT (loc_cCursor)
2030:                     GO TOP
2031:                 ENDIF
2032: 
2033:                 *-- Largura/Enabled das colunas de custo e Visible do painel:
2034:                 *-- dependem do acesso "CUSCOMPO", apurado em
2035:                 *-- ResolverPermissoes. Reaplicado aqui porque o Refresh da
2036:                 *-- grade vem logo depois.
2037:                 THIS.HabilitarCampos(THIS.this_oBusinessObject.this_lPermiteEditarGrade)
2038: 
2039:                 THIS.grd_4c_Dados.Refresh()
2040: 
2041:                 *-- "Return !Eof('LocalCompo')" - o When do btnCadPro muda
2042:                 *-- junto com a linha corrente.
2043:                 THIS.AjustarBotoesPorModo()
2044:             ENDIF
2045:         CATCH TO loc_oErro
2046:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2047:                 "Procedure: " + loc_oErro.Procedure, ;
2048:                 "Erro ao Carregar a Composi" + CHR(231) + CHR(227) + "o")
2049:         ENDTRY
2050: 
2051:         RETURN loc_lSucesso
2052:     ENDFUNC
2053: 
2054:     *==========================================================================
2055:     * AjustarBotoesPorModo - FUNIL UNICO que aplica nos botoes as permissoes
2056:     * que o BO apurou (ResolverPermissoes) mais o estado da linha corrente
2057:     * (AtualizarLinhaCorrente). Equivale aos Enabled do Init legado e aos
2058:     * dois When:
2059:     *
2060:     *   cmdgSubCp.When  -> Inlist(ThisForm.pcEscolha,'INSERIR','ALTERAR')
2061:     *   btnConfirmar.Enabled = InList(ParentForm.Op_Escolha,'INSERIR','ALTERAR')
2062:     *   btnCadPro.Enabled    = InList(CadProds,1,3,4,5) And
2063:     *                          fChecaAcesso('SIGCDPRO','INSERIR') And
2064:     *                          InList(Op_Escolha,'INSERIR','ALTERAR')
2065:     *   btnCadPro.When  -> Return !Eof('LocalCompo')
2066:     *
2067:     * O When do legado eh reavaliado CONTINUAMENTE pelo VFP; no migrado nao
2068:     * existe When em CommandButton/CommandGroup criado por AddObject, entao
2069:     * o equivalente eh reaplicar este funil em CADA caminho que muda modo ou
2070:     * linha corrente: abertura, carga da grade, Inserir Item, Excluir Item e
2071:     * mudanca de linha na grade. Quem desabilita tem de reabilitar pelo
2072:     * mesmo funil (regra #40) - caminho de volta que nao o chama deixa
2073:     * botao cinza sem erro e sem log.
2074:     *
2075:     * As permissoes sao LIDAS do BO, nunca recalculadas aqui: duas copias do
2076:     * criterio divergiriam no primeiro ajuste de regra.
2077:     *
2078:     * PUBLIC - chamado pelos handlers e pelo harness de teste (regra #51).
2079:     *==========================================================================
2080:     PROCEDURE AjustarBotoesPorModo()
2081:         LOCAL loc_oBO, loc_oErro
2082: 
2083:         TRY
2084:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
2085:                 loc_oBO = THIS.this_oBusinessObject
2086: 
2087:                 *-- "Return !Eof('LocalCompo')" do When do btnCadPro.
2088:                 loc_oBO.AtualizarLinhaCorrente()
2089: 
2090:                 *-- cmdgSubCp (Inserir/Excluir Item da grade).
2091:                 IF PEMSTATUS(THIS, "obj_4c_CmdgSubCp", 5)
2092:                     THIS.obj_4c_CmdgSubCp.Enabled = loc_oBO.this_lPermiteEditarGrade
2093:                 ENDIF
2094: 
2095:                 *-- cntBotoes: Buttons(1) = Salvar, Buttons(2) = Cancelar. O
2096:                 *-- Cancelar NUNCA eh desabilitado - ele eh a unica saida da
2097:                 *-- tela (Cancel = .T., "[Esc] Sair Sem Gravar os Dados"), e
2098:                 *-- o legado nao mexe no Enabled dele.
2099:                 IF PEMSTATUS(THIS, "obj_4c_CntBotoes", 5)
2100:                     THIS.obj_4c_CntBotoes.Buttons(1).Enabled = loc_oBO.this_lPermiteConfirmar
2101:                     THIS.obj_4c_CntBotoes.Buttons(2).Enabled = .T.
2102:                 ENDIF
2103: 
2104:                 *-- btnCadPro: as tres condicoes do Init (ja compostas em
2105:                 *-- this_lPermiteCadPro) E o When (!Eof) - o legado exige as
2106:                 *-- duas coisas, em pontos diferentes do SCX.
2107:                 IF PEMSTATUS(THIS, "cmd_4c_BtnCadPro", 5)
2108:                     THIS.cmd_4c_BtnCadPro.Enabled = loc_oBO.this_lPermiteCadPro AND ;
2109:                         loc_oBO.this_lTemLinhaCorrente
2110:                 ENDIF
2111:             ENDIF
2112:         CATCH TO loc_oErro
2113:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2114:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Ajustar os Bot" + CHR(245) + "es")
2115:         ENDTRY
2116:     ENDPROC
2117: 
2118:     *==========================================================================
2119:     * HabilitarCampos - FUNIL UNICO de edicao dos CAMPOS (grade e painel de
2120:     * preco). Reune os dois trechos do legado que decidem o que o usuario
2121:     * pode ver e tocar:
2122:     *
2123:     *   1) If !thisform.container1.Visible
2124:     *          thisform.grdCompo.column4.Width = 0
2125:     *          thisform.grdCompo.column4.Enabled = .f.
2126:     *          thisform.grdCompo.column6.Width = 0
2127:     *          thisform.grdCompo.column6.Enabled = .f.
2128:     *      EndIf
2129:     *      ... com container1.Visible = fChecaAcesso(<nDopes>, "CUSCOMPO")
2130:     *
2131:     *   2) as colunas que o legado declara "When -> Return .f." (Un, Total,
2132:     *      Mat. Substituido, Un) permanecem somente-leitura em QUALQUER modo
2133:     *
2134:     * par_lHabilitar vem do modo (this_lPermiteEditarGrade): em VISUALIZAR /
2135:     * PROCURAR / EXCLUIR o legado nao libera a grade, porque o When do
2136:     * cmdgSubCp fecha a insercao e a remocao de linha.
2137:     *
2138:     * Column.ReadOnly SEMPRE DEPOIS de Grid.ReadOnly - o do grid propaga
2139:     * para as colunas e sobrescreve (regra #18). Por isso as duas coisas
2140:     * ficam neste metodo, nesta ordem, e nao espalhadas.
2141:     *
2142:     * As larguras das colunas de custo sao restauradas a partir das
2143:     * properties do BO (this_nLarguraColValor/this_nLarguraColTotal), nao de
2144:     * literais repetidos: ocultar eh Width = 0, e sem guardar o valor
2145:     * original nao haveria como reexibir quando o acesso existe.
2146:     *
2147:     * PUBLIC - chamado por InicializarForm, CarregarLista e pelo harness de
2148:     * teste (regra #51).
2149:     *==========================================================================
2150:     PROCEDURE HabilitarCampos(par_lHabilitar)
2151:         LOCAL loc_lHab, loc_lVeCusto, loc_oGrid, loc_oCnt, loc_oBO, loc_oErro
2152: 
2153:         TRY
2154:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
2155:                 loc_oBO = THIS.this_oBusinessObject
2156: 
2157:                 loc_lHab = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, ;
2158:                     loc_oBO.this_lPermiteEditarGrade)
2159: 
2160:                 loc_lVeCusto = loc_oBO.this_lPermiteVerCusto
2161: 
2162:                 *-- Painel de preco: Visible do Container1 inteiro
2163:                 *-- (fChecaAcesso "CUSCOMPO"). Os dois campos editaveis do
2164:                 *-- legado (Venda Novo e Markup) seguem o modo; os tres
2165:                 *-- "Anterior"/"Novo" de custo sao ReadOnly no SCX e
2166:                 *-- continuam assim.
2167:                 loc_oCnt = THIS.cnt_4c_Container1
2168:                 loc_oCnt.Visible = loc_lVeCusto
2169: 
2170:                 loc_oCnt.txt_4c_Pvensn.ReadOnly = !loc_lHab
2171:                 loc_oCnt.txt_4c_Mkp.ReadOnly    = !loc_lHab
2172: 
2173:                 *-- Grade: o Grid primeiro, as colunas DEPOIS (regra #18).
2174:                 loc_oGrid = THIS.grd_4c_Dados
2175:                 loc_oGrid.ReadOnly = !loc_lHab
2176: 
2177:                 *-- Colunas editaveis do legado (Material, Descricao, Valor,
2178:                 *-- Qtde, Moeda, Peso) - nenhuma declara "When -> .f.".
2179:                 loc_oGrid.Column1.ReadOnly = !loc_lHab
2180:                 loc_oGrid.Column2.ReadOnly = !loc_lHab
2181:                 loc_oGrid.Column5.ReadOnly = !loc_lHab
2182:                 loc_oGrid.Column7.ReadOnly = !loc_lHab
2183:                 loc_oGrid.Column9.ReadOnly = !loc_lHab
2184: 
2185:                 *-- Colunas com "When -> Return .f." no dump: somente-leitura
2186:                 *-- em QUALQUER modo, inclusive INSERIR/ALTERAR.
2187:                 loc_oGrid.Column3.ReadOnly  = .T.
2188:                 loc_oGrid.Column6.ReadOnly  = .T.
2189:                 loc_oGrid.Column8.ReadOnly  = .T.
2190:                 loc_oGrid.Column10.ReadOnly = .T.

*-- Linhas 2211 a 2289:
2211:             ENDIF
2212:         CATCH TO loc_oErro
2213:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2214:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Habilitar os Campos")
2215:         ENDTRY
2216:     ENDPROC
2217: 
2218:     *==========================================================================
2219:     * BtnCancelarClick - Buttons(2) de cntBotoes: no SCX o OBJETO chama-se
2220:     * btnSair, mas a Caption eh "\<Cancelar", o ToolTipText eh "[Esc] Sair
2221:     * Sem Gravar os Dados" e Cancel = .T. - eh o botao de ABANDONO da tela,
2222:     * e o handler leva o nome da ACAO, nao o do objeto legado.
2223:     *
2224:     * Click do legado: "thisform.ParentForm.Enabled = .t. / thisform.Release()".
2225:     * A reabilitacao do pai ja esta em Destroy() (chamado pelo Release) -
2226:     * aqui so o Release().
2227:     *
2228:     * Nada eh desfeito nem perguntado: o legado abandona direto, e o que o
2229:     * usuario mexeu vivia apenas no cursor LOCAL da grade (cursor_4c_Compo),
2230:     * que morre com o form. O cursor do PAI (CrSigSubMv) so eh tocado pelo
2231:     * Confirmar - por isso cancelar NAO precisa reverter nada.
2232:     *==========================================================================
2233:     PROCEDURE BtnCancelarClick()
2234:         THIS.Release()
2235:     ENDPROC
2236: 
2237:     *==========================================================================
2238:     * BtnConfirmarClick - btnConfirmar.Click do legado: apaga as linhas do
2239:     * item no cursor do PAI (CrSigSubMv), relanca uma por LocalCompo (aqui
2240:     * cursor_4c_Compo) com a MESMA formula de lcOpe/lcepn (chave
2241:     * POSICIONAL - regra #42), pergunta "Atualiza preco?" (MsgConfirma,
2242:     * regra #7) nas mesmas tres condicoes, e devolve o controle ao pai
2243:     * (calc_valite + Release).
2244:     *
2245:     * Os cursores do PAI (CrSigSubMv/crTpmMvItn/TprMvCab/crSigCdOpe) so
2246:     * existem quando o chamador real for integrado (Fase 7-8) - por isso
2247:     * o guard USED() antes de agir; sem eles, avisa em vez de estourar.
2248:     *==========================================================================
2249:     PROCEDURE BtnConfirmarClick()
2250:         LOCAL loc_cCursor, loc_cCursorMvPai, loc_cCursorItemPai, loc_cCursorCabPai, ;
2251:             loc_cCursorOpePai, loc_cCursorGradePai, loc_cOpe, loc_cEpn, ;
2252:             loc_nCustoAnt, loc_nCustoNvo, loc_nVendaAnt, loc_nVendaNvo, ;
2253:             loc_lPerguntaPreco, loc_lProsseguir, loc_oErro
2254: 
2255:         TRY
2256:             *-- O legado le os quatro precos DIRETO dos controles aqui
2257:             *-- (lncustoant/lncustonvo/lnvendaant/lnvendanvo). Sincroniza o
2258:             *-- BO antes, para a comparacao "preco mudou?" abaixo ver o que
2259:             *-- o usuario digitou em Venda Novo / Markup (Fase 5).
2260:             *--
2261:             *-- A gravacao so prossegue se a transferencia DEU CERTO: com ela
2262:             *-- falhando, o Confirmar gravaria com os valores ANTIGOS do BO e
2263:             *-- a pergunta "Atualiza preco?" nunca apareceria - em silencio.
2264:             loc_lProsseguir = THIS.FormParaBO()
2265: 
2266:             loc_cCursor        = THIS.this_oBusinessObject.this_cCursorCompo
2267:             loc_cCursorMvPai   = THIS.this_oBusinessObject.this_cCursorSubMvPai
2268:             loc_cCursorItemPai = THIS.this_oBusinessObject.this_cCursorItemMvPai
2269:             loc_cCursorCabPai  = THIS.this_oBusinessObject.this_cCursorCabMvPai
2270:             loc_cCursorOpePai  = THIS.this_oBusinessObject.this_cCursorOperacaoPai
2271:             loc_cCursorGradePai = THIS.this_oBusinessObject.this_cCursorGradePai
2272: 
2273:             IF loc_lProsseguir AND USED(loc_cCursor) AND USED(loc_cCursorMvPai) ;
2274:                     AND USED(loc_cCursorItemPai) ;
2275:                     AND USED(loc_cCursorCabPai) AND USED(loc_cCursorOpePai)
2276: 
2277:                 SELECT (loc_cCursorMvPai)
2278:                 DELETE FOR cItem2 = THIS.this_oBusinessObject.this_nCitem ;
2279:                     AND cpros = THIS.this_oBusinessObject.this_cCpros
2280: 
2281:                 SELECT (loc_cCursorOpePai)
2282:                 loc_cOpe = IIF(Opers = THIS.this_oBusinessObject.this_nOperEntrada, ;
2283:                         THIS.this_oBusinessObject.this_cOperEntrada, ;
2284:                     IIF(Opers = THIS.this_oBusinessObject.this_nOperSaida, ;
2285:                         THIS.this_oBusinessObject.this_cOperSaida, ;
2286:                     IIF(Opers = THIS.this_oBusinessObject.this_nOperPadrao, OpePads, ;
2287:                         EVALUATE(loc_cCursorItemPai + ".Opers"))))
2288: 
2289:                 SELECT (loc_cCursorCabPai)

*-- Linhas 2379 a 2464:
2379:                 *-- repetir aqui daria ao usuario um diagnostico errado
2380:                 *-- ("nao achei o movimento" quando o movimento estava la).
2381:                 IF loc_lProsseguir
2382:                     MsgAviso("N" + CHR(227) + "o foi poss" + CHR(237) + "vel localizar os dados do " + ;
2383:                         "movimento de origem para gravar a substitui" + CHR(231) + CHR(227) + "o.", ;
2384:                         "Aten" + CHR(231) + CHR(227) + "o")
2385:                 ENDIF
2386:             ENDIF
2387:         CATCH TO loc_oErro
2388:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2389:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Confirmar")
2390:         ENDTRY
2391:     ENDPROC
2392: 
2393:     *==========================================================================
2394:     * BtnCadProClick - btnCadPro.Click do legado: abre o cadastro de
2395:     * produtos (DO Form SigOpRef, ja migrado como FormSigOpRef) para o
2396:     * material da linha corrente e, se o usuario gerar um codigo novo,
2397:     * substitui mats/dpros na linha. A consulta "Select cpros, dpros From
2398:     * SigCdPro" do legado mora no BO (ObterDescricaoProduto) - o Form so
2399:     * decide o que fazer com o resultado.
2400:     *==========================================================================
2401:     PROCEDURE BtnCadProClick()
2402:         LOCAL loc_cCursor, loc_cCodProdOrigem, loc_oDialogo, loc_cCodPro, ;
2403:             loc_cDescricaoProduto, loc_oErro
2404: 
2405:         TRY
2406:             loc_cCursor = THIS.this_oBusinessObject.this_cCursorCompo
2407: 
2408:             IF USED(loc_cCursor) AND !EOF(loc_cCursor)
2409:                 loc_cCodProdOrigem = EVALUATE(loc_cCursor + ".mats")
2410: 
2411:                 loc_oDialogo = CREATEOBJECT("FormSigOpRef", loc_cCodProdOrigem, ;
2412:                     THIS.this_oBusinessObject.this_nOpeItSituas, .F., ;
2413:                     THIS.this_oBusinessObject.this_nIdentFixa, ;
2414:                     THIS.this_oBusinessObject.this_nOpeCadProds, ;
2415:                     THIS.this_oBusinessObject.this_cOpeDopes)
2416: 
2417:                 IF VARTYPE(loc_oDialogo) = "O"
2418:                     loc_oDialogo.Show()
2419:                     loc_cCodPro = ALLTRIM(loc_oDialogo.this_cRetCodProduto)
2420:                     loc_oDialogo.Release()
2421: 
2422:                     IF !EMPTY(loc_cCodPro)
2423:                         loc_cCodPro = LEFT(loc_cCodPro, 14)
2424:                         loc_cDescricaoProduto = THIS.this_oBusinessObject.ObterDescricaoProduto(loc_cCodPro)
2425: 
2426:                         IF !EMPTY(loc_cDescricaoProduto)
2427:                             SELECT (loc_cCursor)
2428:                             REPLACE mats  WITH loc_cCodPro, ;
2429:                                     dpros WITH loc_cDescricaoProduto
2430: 
2431:                             THIS.grd_4c_Dados.Refresh()
2432:                         ELSE
2433:                             MsgErro("Favor Reinicializar o Processo!!!", "Falha na Conex" + CHR(227) + "o")
2434:                         ENDIF
2435:                     ENDIF
2436:                 ENDIF
2437:             ENDIF
2438:         CATCH TO loc_oErro
2439:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2440:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Cadastrar Produto")
2441:         ENDTRY
2442:     ENDPROC
2443: 
2444:     *==========================================================================
2445:     * Destroy - Reabilita o form PAI (ParentForm.Enabled = .T., disparado no
2446:     * legado pelo Click de btnConfirmar/btnSair - cntBotoes, Fase 4). O
2447:     * DODEFAULT() tem de ser a ULTIMA linha (CLAUDE.md: Destroy sem
2448:     * DODEFAULT() final quebra o rebuild dos popups do menu principal).
2449:     *==========================================================================
2450:     PROCEDURE Destroy()
2451:         LOCAL loc_oErro
2452:         TRY
2453:             IF VARTYPE(THIS.this_oParentForm) = "O" AND !ISNULL(THIS.this_oParentForm)
2454:                 THIS.this_oParentForm.Enabled = .T.
2455:             ENDIF
2456:         CATCH TO loc_oErro
2457:             MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2458:                 "Procedure: " + loc_oErro.Procedure, "Erro em Destroy")
2459:         ENDTRY
2460: 
2461:         DODEFAULT()
2462:     ENDPROC
2463: 
2464: ENDDEFINE

