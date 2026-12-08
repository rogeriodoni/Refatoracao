# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (1)
- [METODO-INEXISTENTE] Metodo 'THIS.this_nNumLote()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.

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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSigReLcq.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1053 linhas total):

*-- Linhas 13 a 222:
13: * BO consulta por SQLEXEC.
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
29: * Botoes (btnReport, 4 botoes: Visualizar/Imprimir/DocExcel/Sair):
30: *   - Visualiza -> visualizacao() -> REPORT FORM SigMvChq PREVIEW
31: *   - Imprime   -> impressao()    -> REPORT FORM SigMvChq TO PRINTER PROMPT
32: *   - DocExcel  -> documento()    -> REPORT FORM SigMvChq TO PRINTER (sem dialogo)
33: *                 ATENCAO: no legado de hoje o Click do btnReport NAO chama
34: *                 documento() - ver nota em ConfigurarBotoes e BtnDocExcelClick
35: *   - sair      -> fecha o dialogo
36: *==============================================================================
37: 
38: DEFINE CLASS FormSigReLcq AS FormBase
39: 
40:     *-- Dimensoes e aparencia (EXATAS do original SIGRELCQ: Width=800, Height=200)
41:     Height      = 200
42:     Width       = 800
43:     DataSession = 2
44:     ShowWindow  = 1
45:     WindowType  = 1
46:     AutoCenter  = .T.
47:     BorderStyle = 2
48:     ControlBox  = .F.
49:     MaxButton   = .F.
50:     MinButton   = .F.
51:     TitleBar    = 0
52:     Themes      = .F.
53:     ShowTips    = .T.
54: 
55:     *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
56:     this_oRelatorio     = .NULL.
57:     this_cMensagemErro  = ""
58: 
59:     *-- Referencia ao form CHAMADOR (legado: ThisForm.FormParent / poForm1,
60:     *-- gravados no Init a partir do LPARAMETERS loForm1). Usada APENAS para
61:     *-- devolver o foco/Enabled ao pai no Destroy - a nova arquitetura NAO
62:     *-- compartilha DataSession com ele (PILAR 3; ver nota de arquitetura do BO).
63:     this_oFormPai       = .NULL.
64: 
65:     *-- Parametro obrigatorio vindo do form chamador (SigChLcq.numlotes).
66:     *-- Pode chegar pelo 2o argumento do Init ou por atribuicao direta da
67:     *-- property ANTES de THIS.Show() - as duas formas sao suportadas.
68:     this_nNumLote       = 0
69: 
70:     *--------------------------------------------------------------------------
71:     * Init - Recebe o form CHAMADOR e o lote, depois delega para FormBase.Init()
72:     *        (que chama THIS.InicializarForm()).
73:     *
74:     *   Legado (SIGRELCQ.Init): LPARAMETERS loForm1 + ThisForm.FormParent =
75:     *   Iif(Type('m.loForm1')=='O', m.loForm1, .f.) + .poForm1 = m.loForm1.
76:     *   O legado guarda o pai por DOIS motivos: compartilhar a DataSession (que
77:     *   esta arquitetura substitui pela consulta propria do BO - PILAR 3) e
78:     *   devolver o Enabled ao pai no Destroy, que continua valendo e esta
79:     *   reproduzido aqui.
80:     *
81:     *   Os DOIS parametros sao OPCIONAIS: CREATEOBJECT("FormSigReLcq") sem
82:     *   argumento continua valido (o harness de teste instancia assim), e a
83:     *   atribuicao direta de THIS.this_nNumLote antes do Show() segue suportada.
84:     *   VFP9 nao reclama de argumento AUSENTE, mas o parametro chega como
85:     *   Logico (.F.) - por isso o teste eh VARTYPE, nunca EMPTY.
86:     *--------------------------------------------------------------------------
87:     PROCEDURE Init(par_oFormPai, par_nNumLote)
88:         IF VARTYPE(par_oFormPai) = "O"
89:             THIS.this_oFormPai = par_oFormPai
90:         ENDIF
91: 
92:         IF VARTYPE(par_nNumLote) = "N" AND par_nNumLote > 0
93:             THIS.this_nNumLote = par_nNumLote
94:         ENDIF
95: 
96:         RETURN DODEFAULT()
97:     ENDPROC
98: 
99:     *--------------------------------------------------------------------------
100:     * InicializarForm - Cria estrutura visual do formulario de relatorio
101:     *--------------------------------------------------------------------------
102:     PROTECTED PROCEDURE InicializarForm()
103:         LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
104:         loc_lSucesso   = .F.
105:         loc_lContinuar = .T.
106:         TRY
107:             *-- LockScreen durante a montagem: o Init legado abre com
108:             *-- .LockScreen = .t. e fecha com .f. depois de popular o combo.
109:             *-- Ha um unico ponto de destravamento (logo apos o IF), para que
110:             *-- a falha na criacao do BO nao deixe a tela travada.
111:             THIS.LockScreen = .T.
112: 
113:             THIS.Caption = "Par" + CHR(226) + "metros de Impress" + CHR(227) + "o"
114: 
115:             IF TYPE("gc_4c_CaminhoIcones") = "U"
116:                 gc_4c_CaminhoIcones = ""
117:             ENDIF
118:             IF TYPE("gc_4c_CaminhoReports") = "U"
119:                 gc_4c_CaminhoReports = ""
120:             ENDIF
121:             THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
122: 
123:             *-- Instanciar BO de relatorio
124:             THIS.this_oRelatorio = CREATEOBJECT("SigReLcqBO")
125:             IF VARTYPE(THIS.this_oRelatorio) != "O"
126:                 MsgErro("Erro ao criar SigReLcqBO" + CHR(13) + ;
127:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
128:                 loc_lContinuar = .F.
129:             ENDIF
130: 
131:             IF loc_lContinuar
132:                 *-- Form pai desabilitado enquanto este dialogo esta aberto.
133:                 *-- No legado o dialogo eh NAO-modal (WindowType = 0) e quem
134:                 *-- desabilitava o pai era o chamador - o Destroy do SIGRELCQ so
135:                 *-- reabilita (ThisForm.FormParent.Enabled = .t.). Aqui o par
136:                 *-- desabilita/reabilita fica NO FILHO, padrao canonico do projeto
137:                 *-- para dialogo com form pai (FormFPP/FormJUS), para o chamador
138:                 *-- nao poder esquecer metade do par e travar a tela de origem.
139:                 IF VARTYPE(THIS.this_oFormPai) = "O"
140:                     THIS.this_oFormPai.Enabled = .F.
141:                 ENDIF
142: 
143:                 THIS.ConfigurarCabecalho()
144:                 THIS.ConfigurarBotoes()
145: 
146:                 *-- PageFrame com a pagina unica de filtros (canonico REPORT)
147:                 THIS.ConfigurarPageFrame()
148:                 THIS.ConfigurarPaginaLista()
149:                 THIS.ConfigurarPaginaDados()
150: 
151:                 *-- Vincular eventos Click dos botoes do relatorio
152:                 BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
153:                 BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
154:                 BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnDocExcelClick")
155:                 BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnSairClick")
156: 
157:                 THIS.LimparCampos()
158: 
159:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
160:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
161: 
162:                 THIS.Visible = .T.
163:                 loc_lSucesso = .T.
164:             ENDIF
165: 
166:             THIS.LockScreen = .F.
167:         CATCH TO loc_oErro
168:             THIS.LockScreen = .F.
169:             THIS.this_cMensagemErro = loc_oErro.Message
170:             MsgErro(loc_oErro.Message + CHR(13) + ;
171:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
172:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
173:         ENDTRY
174:         RETURN loc_lSucesso
175:     ENDPROC
176: 
177:     *--------------------------------------------------------------------------
178:     * ConfigurarCabecalho - Container escuro superior com titulo do dialogo
179:     *   Equivalente ao cntSombra do frmrelatorio legado.
180:     *   Largura total do form (Width) para cobrir toda a faixa superior.
181:     *--------------------------------------------------------------------------
182:     PROTECTED PROCEDURE ConfigurarCabecalho()
183:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
184:         WITH THIS.cnt_4c_Cabecalho
185:             .Top         = 0
186:             .Left        = 0
187:             .Width       = THIS.Width
188:             .Height      = 80
189:             .BackStyle   = 1
190:             .BackColor   = RGB(100, 100, 100)
191:             .BorderWidth = 0
192:             .Visible     = .T.
193: 
194:             .AddObject("lbl_4c_Sombra", "Label")
195:             WITH .lbl_4c_Sombra
196:                 .Top       = 22
197:                 .Left      = 22
198:                 .Width     = THIS.Width
199:                 .Height    = 30
200:                 .Caption   = "Par" + CHR(226) + "metros de Impress" + CHR(227) + "o"
201:                 .FontName  = "Tahoma"
202:                 .FontSize  = 14
203:                 .FontBold  = .T.
204:                 .ForeColor = RGB(0, 0, 0)
205:                 .BackStyle = 0
206:                 .Visible   = .T.
207:             ENDWITH
208: 
209:             .AddObject("lbl_4c_Titulo", "Label")
210:             WITH .lbl_4c_Titulo
211:                 .Top       = 20
212:                 .Left      = 20
213:                 .Width     = THIS.Width
214:                 .Height    = 30
215:                 .Caption   = "Par" + CHR(226) + "metros de Impress" + CHR(227) + "o"
216:                 .FontName  = "Tahoma"
217:                 .FontSize  = 14
218:                 .FontBold  = .T.
219:                 .ForeColor = RGB(255, 255, 255)
220:                 .BackStyle = 0
221:                 .Visible   = .T.
222:             ENDWITH

*-- Linhas 238 a 370:
238:     *   (cntMvt1.Top = 87) sao relativos ao FORM; dentro da Page1 eles tem de
239:     *   ser transcritos SUBTRAINDO o Top do PageFrame -> 87 - 85 = 2.
240:     *--------------------------------------------------------------------------
241:     PROTECTED PROCEDURE ConfigurarPageFrame()
242:         LOCAL loc_oPgf
243: 
244:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
245:         loc_oPgf = THIS.pgf_4c_Paginas
246: 
247:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
248:         loc_oPgf.PageCount = 1
249: 
250:         loc_oPgf.Top    = 85
251:         loc_oPgf.Left   = -1
252:         loc_oPgf.Width  = THIS.Width + 2
253:         loc_oPgf.Height = THIS.Height - 85
254:         loc_oPgf.Tabs   = .F.
255: 
256:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta;
257:         *-- Page.Width/Height sao READ-ONLY em runtime, o PageFrame as controla)
258:         loc_oPgf.Page1.Caption   = "Filtros"
259:         loc_oPgf.Page1.FontName  = "Tahoma"
260:         loc_oPgf.Page1.FontSize  = 8
261:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
262:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
263:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)
264: 
265:         *-- AddObject cria com Visible = .F.
266:         loc_oPgf.Visible    = .T.
267:         loc_oPgf.ActivePage = 1
268:     ENDPROC
269: 
270:     *--------------------------------------------------------------------------
271:     * Destroy - Libera o BO e DEVOLVE o Enabled ao form chamador
272:     *
273:     *   Legado (SIGRELCQ.Destroy):
274:     *       If Type(ThisForm.FormParent) = O
275:     *           ThisForm.FormParent.Enabled = .t.
276:     *       Endif
277:     *
278:     *   Sem este passe o form chamador fica DESABILITADO para sempre depois de
279:     *   fechar o dialogo - nao estoura, nao entra em log e so se ve usando.
280:     *   A referencia eh zerada DEPOIS de reabilitar, nunca antes.
281:     *--------------------------------------------------------------------------
282:     PROCEDURE Destroy()
283:         IF VARTYPE(THIS.this_oRelatorio) = "O"
284:             THIS.this_oRelatorio = .NULL.
285:         ENDIF
286: 
287:         IF VARTYPE(THIS.this_oFormPai) = "O"
288:             THIS.this_oFormPai.Enabled = .T.
289:         ENDIF
290:         THIS.this_oFormPai = .NULL.
291: 
292:         DODEFAULT()
293:     ENDPROC
294: 
295:     *--------------------------------------------------------------------------
296:     * ConfigurarBotoes - CommandGroup com 4 botoes de relatorio (btnReport)
297:     *
298:     *   GEOMETRIA TRANSCRITA DO SCX, nao o default do framework: o SIGRELCQ
299:     *   SOBRESCREVE btnReport (20 linhas de override no dump) e override do
300:     *   SCX PRECEDE o default do frmrelatorio - usar o default quebra o
301:     *   PILAR 1. Valores do dump (SECAO 2, PROPRIEDADES DE: SIGRELCQ):
302:     *     btnReport.Top=-2  Left=494  Width=310  Height=85  AutoSize=.T.
303:     *     Visualiza/Imprime/DocExcel/sair -> Top=5, Width=75, Height=75,
304:     *     Left=5/80/155/230
305:     *   (o default do framework seria Top=0/Left=529/Width=273/Height=80 com
306:     *   botoes 65x70 em 5/71/137/203 - NAO eh o caso deste form.)
307:     *
308:     *   AutoSize=.T. do dump NAO eh transcrito como propriedade: 310x85 JA EH
309:     *   o resultado do auto-size para 4 botoes de 75x75 (5 + 4*75 + 5 = 310 de
310:     *   largura; 5 + 75 + 5 = 85 de altura), entao fixar os numeros reproduz o
311:     *   mesmo layout de forma deterministica (regra #23 - AutoSize em controle
312:     *   criado por AddObject nao eh confiavel). Buttons(4) termina em
313:     *   494 + 230 + 75 = 799, dentro dos 800 de largura do form.
314:     *
315:     *   BOTAO 3 ("DocExcel") - o que o legado REALMENTE faz: o Click do
316:     *   btnReport (framework.vcx, frmrelatorio) NAO chama o PROCEDURE
317:     *   documento do SCX. Para This.Value = 3 ele roda
318:     *   "Do form SigPrPdf With thisform" e depois DocumentoExcel()
319:     *   (Copy To ... Type Xl5 / delimitado) ou fGerPDFCreator(). As unicas
320:     *   citacoes de ThisForm.Documento() no framework estao COMENTADAS (*!*,
321:     *   bloco antigo do PDFCreator) - ou seja, o PROCEDURE documento do
322:     *   SIGRELCQ ficou ORFAO quando aquele bloco foi desativado.
323:     *   Este form mantem o handler ligado a SigReLcqBO.Documento (impressao
324:     *   silenciosa, transcricao literal do PROCEDURE documento): divergencia
325:     *   CONHECIDA e registrada aqui, nao descuido - trocar por exportacao de
326:     *   arquivo eh decisao de produto, nao de migracao.
327:     *   Caption/Picture seguem o canonico do projeto (CLAUDE.md - icones
328:     *   REPORT).
329:     *--------------------------------------------------------------------------
330:     PROTECTED PROCEDURE ConfigurarBotoes()
331:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
332:         WITH THIS.cmg_4c_Botoes
333:             .Top           = -2
334:             .Left          = 494
335:             .Width         = 310
336:             .Height        = 85
337:             .ButtonCount   = 4
338:             .BackStyle     = 0
339:             .BorderStyle   = 0
340:             .BorderColor   = RGB(136, 189, 188)
341:             .SpecialEffect = 1
342:             .Themes        = .F.
343:             .Visible       = .T.
344: 
345:             WITH .Buttons(1)
346:                 .Top             = 5
347:                 .Left            = 5
348:                 .Width           = 75
349:                 .Height          = 75
350:                 .Caption         = "Visualizar"
351:                 .FontName        = "Comic Sans MS"
352:                 .FontBold        = .T.
353:                 .FontItalic      = .T.
354:                 .FontSize        = 8
355:                 .BackColor       = RGB(255, 255, 255)
356:                 .ForeColor       = RGB(90, 90, 90)
357:                 .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
358:                 .PicturePosition = 13
359:                 .SpecialEffect   = 0
360:                 .MousePointer    = 15
361:                 .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
362:                 .Themes          = .F.
363:                 .Visible         = .T.
364:             ENDWITH
365: 
366:             WITH .Buttons(2)
367:                 .Top             = 5
368:                 .Left            = 80
369:                 .Width           = 75
370:                 .Height          = 75

*-- Linhas 440 a 483:
440:     * Os controles internos ao container mantem Top/Left do dump sem ajuste,
441:     * pois sao relativos ao proprio container (cnt_4c_Mvt1), nao ao PageFrame.
442:     *--------------------------------------------------------------------------
443:     PROTECTED PROCEDURE ConfigurarPaginaLista()
444:         LOCAL loc_oPg
445:         loc_oPg = THIS.pgf_4c_Paginas.Page1
446: 
447:         loc_oPg.AddObject("cnt_4c_Mvt1", "Container")
448:         WITH loc_oPg.cnt_4c_Mvt1
449:             .Top         = 2
450:             .Left        = 202
451:             .Width       = 395
452:             .Height      = 85
453:             .BackStyle   = 0
454:             .BorderWidth = 0
455:             .Visible     = .T.
456: 
457:             .AddObject("lbl_4c_Label1", "Label")
458:             WITH .lbl_4c_Label1
459:                 .Top       = 23
460:                 .Left      = 25
461:                 .Width     = 46
462:                 .Height    = 15
463:                 .Caption   = "Ordem :"
464:                 .FontName  = "Tahoma"
465:                 .FontSize  = 8
466:                 .ForeColor = RGB(90, 90, 90)
467:                 .BackStyle = 0
468:                 .Visible   = .T.
469:             ENDWITH
470: 
471:             *-- Ordem de impressao: "Vencimento" / "Empresa/Vencimento" -
472:             *-- combo desacoplado de coluna de banco (sem RowSource), .Value
473:             *-- guarda o texto do item escolhido (igual ao cmbOrdem legado)
474:             .AddObject("cbo_4c_CmbOrdem", "ComboBox")
475:             WITH .cbo_4c_CmbOrdem
476:                 .Top           = 19
477:                 .Left          = 73
478:                 .Width         = 171
479:                 .Height        = 24
480:                 .Style         = 2
481:                 *-- RowSourceType = 1 transcrito do SCX (o Init legado faz
482:                 *-- Clear + AddItem sobre ele, igual ao bloco abaixo)
483:                 .RowSourceType = 1

*-- Linhas 556 a 599:
556:     *   Designer e nao existe em runtime (regra #33) - o equivalente eh o
557:     *   metodo ZOrder(), que o legado nao chama.
558:     *--------------------------------------------------------------------------
559:     PROTECTED PROCEDURE ConfigurarPaginaDados()
560:         LOCAL loc_oCnt
561:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
562: 
563:         *-- cntMvt1: container de filtros sem efeito 3D (BackStyle = 0 e
564:         *-- BorderWidth = 0 ja aplicados em ConfigurarPaginaLista)
565:         loc_oCnt.SpecialEffect = 0
566: 
567:         *-- Say1 ("Ordem :"): negrito do dump
568:         WITH loc_oCnt.lbl_4c_Label1
569:             .FontBold = .T.
570:             .AutoSize = .F.
571:         ENDWITH
572: 
573:         *-- chkImprimir: Alignment = 1 (caixa a DIREITA do texto) eh DECLARADO
574:         *-- no SCX - transcricao, nao invencao
575:         WITH loc_oCnt.chk_4c_ChkImprimir
576:             .FontBold    = .T.
577:             .AutoSize    = .F.
578:             .Alignment   = 1
579:             .RightToLeft = .F.
580:         ENDWITH
581: 
582:         *-- chkEmissor: idem chkImprimir
583:         WITH loc_oCnt.chk_4c_ChkEmissor
584:             .FontBold    = .T.
585:             .AutoSize    = .F.
586:             .Alignment   = 1
587:             .RightToLeft = .F.
588:         ENDWITH
589: 
590:         *-- Ordem de tabulacao: SEMPRE depois de TODOS os AddObject
591:         THIS.AplicarOrdemTabulacao()
592:     ENDPROC
593: 
594:     *--------------------------------------------------------------------------
595:     * AplicarOrdemTabulacao - Reproduz a ordem de foco do SCX legado
596:     *
597:     *   TabIndex eh GRAVAVEL em runtime e tem de ser atribuido em ordem
598:     *   ASCENDENTE, DEPOIS de todos os AddObject: com AddObject o VFP9 numera
599:     *   pela ordem de CRIACAO, que nao tem relacao com a ordem do legado -

*-- Linhas 620 a 1053:
620:     *   (cabecalho, botoes, pageframe) poria o btnReport na posicao 2 e o Tab
621:     *   entraria pelos botoes em vez do campo Ordem.
622:     *--------------------------------------------------------------------------
623:     PROTECTED PROCEDURE AplicarOrdemTabulacao()
624:         LOCAL loc_oCnt, loc_oErro
625:         TRY
626:             *-- Nivel do form (ascendente)
627:             THIS.pgf_4c_Paginas.TabIndex   = 1   && legado: cntMvt1.TabIndex   = 1
628:             THIS.cmg_4c_Botoes.TabIndex    = 2   && legado: btnReport.TabIndex = 2
629:             THIS.cnt_4c_Cabecalho.TabIndex = 3   && so labels dentro: nao para o Tab
630: 
631:             *-- Dentro de cnt_4c_Mvt1 (ascendente)
632:             loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
633:             loc_oCnt.cbo_4c_CmbOrdem.TabIndex    = 1   && SCX: cmbOrdem    = 1
634:             loc_oCnt.chk_4c_ChkImprimir.TabIndex = 2   && SCX: chkImprimir = 2
635:             loc_oCnt.chk_4c_ChkEmissor.TabIndex  = 3   && SCX: chkEmissor  = 3
636:             loc_oCnt.lbl_4c_Label1.TabIndex      = 4   && SCX: Say1 = 4 (clamp -> 4)
637:         CATCH TO loc_oErro
638:             MsgErro(loc_oErro.Message + CHR(13) + ;
639:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
640:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
641:         ENDTRY
642:     ENDPROC
643: 
644:     *--------------------------------------------------------------------------
645:     * FormParaRelatorio - Copia valores dos filtros para o BO de relatorio
646:     *
647:     *   FUNIL UNICO dos tres botoes de geracao (Visualizar/Imprimir/DocExcel),
648:     *   por isso eh aqui que a mensagem de erro do BO eh ZERADA: o form NAO
649:     *   fecha entre um acionamento e outro, e o BO so ESCREVE
650:     *   this_cMensagemErro (nunca limpa). Sem o reset, a mensagem da primeira
651:     *   falha (ex.: "Lote de Cheques nao encontrado.") fica guardada e volta a
652:     *   ser exibida num acionamento seguinte que falhe por outro motivo sem
653:     *   preencher a propria mensagem - o usuario le um diagnostico que nao tem
654:     *   mais relacao com o que acabou de fazer. Mesmo raciocinio do reset de
655:     *   flag de sessao no funil de chamadas (regra #31/#32).
656:     *--------------------------------------------------------------------------
657:     PROTECTED PROCEDURE FormParaRelatorio()
658:         LOCAL loc_oCnt
659:         loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
660:         WITH THIS.this_oRelatorio
661:             .this_cMensagemErro   = ""
662:             .this_nNumLote        = THIS.this_nNumLote
663:             .this_cOrdem          = ALLTRIM(loc_oCnt.cbo_4c_CmbOrdem.Value)
664:             .this_lImprimeCmc7    = (loc_oCnt.chk_4c_ChkImprimir.Value = 1)
665:             .this_lImprimeEmissor = (loc_oCnt.chk_4c_ChkEmissor.Value = 1)
666:         ENDWITH
667:     ENDPROC
668: 
669:     *--------------------------------------------------------------------------
670:     * LimparCampos - Restaura os filtros para os valores padrao do legado
671:     *--------------------------------------------------------------------------
672:     PROTECTED PROCEDURE LimparCampos()
673:         LOCAL loc_oCnt, loc_oErro
674:         TRY
675:             loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
676:             loc_oCnt.cbo_4c_CmbOrdem.ListIndex = 1
677:             loc_oCnt.chk_4c_ChkImprimir.Value  = 0
678:             loc_oCnt.chk_4c_ChkEmissor.Value   = 0
679:         CATCH TO loc_oErro
680:             MsgErro(loc_oErro.Message, "Erro")
681:         ENDTRY
682:     ENDPROC
683: 
684:     *--------------------------------------------------------------------------
685:     * AlternarPagina - Mantem a unica pagina (Filtros) ativa.
686:     *   Contrato exigido pelo pipeline de migracao; form REPORT so tem 1 Page.
687:     *--------------------------------------------------------------------------
688:     PROCEDURE AlternarPagina(par_nPagina)
689:         LOCAL loc_nPagina, loc_oErro
690:         TRY
691:             loc_nPagina = IIF(VARTYPE(par_nPagina) = "N", par_nPagina, 1)
692:             IF loc_nPagina < 1 OR loc_nPagina > THIS.pgf_4c_Paginas.PageCount
693:                 loc_nPagina = 1
694:             ENDIF
695:             THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
696:         CATCH TO loc_oErro
697:             MsgErro(loc_oErro.Message, "Erro")
698:         ENDTRY
699:     ENDPROC
700: 
701:     *--------------------------------------------------------------------------
702:     * ValidarFiltros - Confere o parametro obrigatorio (Lote de Cheques)
703:     *   O legado abre este dialogo a partir da tela de Lote de Cheques, que
704:     *   ja garante o lote preenchido (LPARAMETERS loForm1); nesta arquitetura
705:     *   o form CHAMADOR deve preencher THIS.this_nNumLote ANTES de THIS.Show()
706:     *   (ver cabecalho do arquivo).
707:     *--------------------------------------------------------------------------
708:     PROTECTED PROCEDURE ValidarFiltros()
709:         IF THIS.this_nNumLote <= 0
710:             MsgAviso("Lote de Cheques n" + CHR(227) + "o informado.", ;
711:                 "Filtro Obrigat" + CHR(243) + "rio")
712:             RETURN .F.
713:         ENDIF
714:         RETURN .T.
715:     ENDPROC
716: 
717:     *--------------------------------------------------------------------------
718:     * BtnVisualizarClick - Visualiza o relatorio em preview (legado: visualiza())
719:     *--------------------------------------------------------------------------
720:     PROCEDURE BtnVisualizarClick()
721:         LOCAL loc_oErro
722:         TRY
723:             IF THIS.ValidarFiltros()
724:                 THIS.FormParaRelatorio()
725:                 IF !THIS.this_oRelatorio.Visualizar()
726:                     IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
727:                         MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Visualizar")
728:                     ENDIF
729:                 ELSE
730:                     THIS.this_oRelatorio.RegistrarAuditoria("VISUALIZAR")
731:                 ENDIF
732:             ENDIF
733:         CATCH TO loc_oErro
734:             MsgErro(loc_oErro.Message + CHR(13) + ;
735:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
736:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
737:         ENDTRY
738:     ENDPROC
739: 
740:     *--------------------------------------------------------------------------
741:     * BtnImprimirClick - Imprime com dialogo de impressora (legado: impressao())
742:     *--------------------------------------------------------------------------
743:     PROCEDURE BtnImprimirClick()
744:         LOCAL loc_oErro
745:         TRY
746:             IF THIS.ValidarFiltros()
747:                 THIS.FormParaRelatorio()
748:                 IF !THIS.this_oRelatorio.Imprimir()
749:                     IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
750:                         MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
751:                     ENDIF
752:                 ELSE
753:                     THIS.this_oRelatorio.RegistrarAuditoria("IMPRIMIR")
754:                 ENDIF
755:             ENDIF
756:         CATCH TO loc_oErro
757:             MsgErro(loc_oErro.Message + CHR(13) + ;
758:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
759:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
760:         ENDTRY
761:     ENDPROC
762: 
763:     *--------------------------------------------------------------------------
764:     * BtnDocExcelClick - Imprime direto, sem dialogo (SIGRELCQ.documento())
765:     *
766:     *   MEDIDO no framework.vcx (frmrelatorio.btnReport.Click): para
767:     *   This.Value = 3 o legado de hoje roda "Do form SigPrPdf With thisform"
768:     *   e depois DocumentoExcel() (Copy To ... Type Xl5 / delimitado) ou
769:     *   fGerPDFCreator() - ele NAO chama ThisForm.Documento(). As unicas
770:     *   citacoes de ThisForm.Documento() no framework estao COMENTADAS (*!*),
771:     *   no bloco desativado do PDFCreator: o PROCEDURE documento do SIGRELCQ
772:     *   ficou ORFAO quando esse bloco saiu do ar.
773:     *   Este handler segue ligado a SigReLcqBO.Documento, que eh a
774:     *   transcricao literal do PROCEDURE documento do SCX. Divergencia
775:     *   CONHECIDA (o botao imprime em silencio em vez de gerar arquivo) e
776:     *   registrada aqui - trocar o comportamento eh decisao de produto, nao
777:     *   de migracao, e depende de SigPrPdf/fGerPDFCreator, que nao foram
778:     *   portados.
779:     *--------------------------------------------------------------------------
780:     PROCEDURE BtnDocExcelClick()
781:         LOCAL loc_oErro
782:         TRY
783:             IF THIS.ValidarFiltros()
784:                 THIS.FormParaRelatorio()
785:                 IF !THIS.this_oRelatorio.Documento()
786:                     IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
787:                         MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Documento")
788:                     ENDIF
789:                 ELSE
790:                     THIS.this_oRelatorio.RegistrarAuditoria("DOCUMENTO")
791:                 ENDIF
792:             ENDIF
793:         CATCH TO loc_oErro
794:             MsgErro(loc_oErro.Message + CHR(13) + ;
795:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
796:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
797:         ENDTRY
798:     ENDPROC
799: 
800:     *--------------------------------------------------------------------------
801:     * BtnSairClick - Encerra o dialogo (legado: sair())
802:     *--------------------------------------------------------------------------
803:     PROCEDURE BtnSairClick()
804:         THIS.Release()
805:     ENDPROC
806: 
807:     *==========================================================================
808:     * FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
809:     *
810:     * Este form eh frmrelatorio: NAO tem registro persistido, NAO tem Page2 de
811:     * Dados e NAO tem grade de lista. Os nomes abaixo (BtnBuscarClick,
812:     * BtnSalvarClick, BtnCancelarClick, BtnEncerrarClick, HabilitarCampos,
813:     * CarregarLista, AjustarBotoesPorModo, FormParaBO, BOParaForm) sao a API
814:     * GENERICA do framework/pipeline, compartilhada com os forms CRUD. Aqui
815:     * cada um mapeia para a operacao EQUIVALENTE do relatorio, em vez de
816:     * inventar CRUD que o SIGRELCQ nao tem (PILAR 1):
817:     *
818:     *   Buscar    -> Visualizar (gerar o preview)
819:     *   Salvar    -> Imprimir   (materializar o resultado)
820:     *   Cancelar  -> descartar os filtros digitados (LimparCampos)
821:     *   Encerrar  -> fechar o dialogo (legado: sair())
822:     *   FormParaBO / BOParaForm -> ida e volta dos FILTROS entre tela e BO
823:     *
824:     * Padrao canonico dos forms de relatorio do projeto (FormSigReCtc,
825:     * Formsigrecrf). Nenhum destes metodos acrescenta comportamento novo ao
826:     * que o usuario ja alcanca pelos 4 botoes do btnReport.
827:     *==========================================================================
828: 
829:     *--------------------------------------------------------------------------
830:     * BtnBuscarClick - Em form REPORT equivale a Visualizar (preview em tela)
831:     *   Delega para o funil unico, que ja valida o filtro obrigatorio, copia
832:     *   os filtros para o BO e trata a mensagem de erro.
833:     *--------------------------------------------------------------------------
834:     PROCEDURE BtnBuscarClick()
835:         THIS.BtnVisualizarClick()
836:     ENDPROC
837: 
838:     *--------------------------------------------------------------------------
839:     * BtnSalvarClick - Em form REPORT equivale a Imprimir
840:     *   Nome CANONICO do pipeline, nao o do objeto legado: o SIGRELCQ nao tem
841:     *   botao de gravar nenhum (nao ha registro a persistir), e "materializar
842:     *   o relatorio" eh a impressao. Delega ao mesmo handler do botao 2.
843:     *--------------------------------------------------------------------------
844:     PROCEDURE BtnSalvarClick()
845:         THIS.BtnImprimirClick()
846:     ENDPROC
847: 
848:     *--------------------------------------------------------------------------
849:     * BtnCancelarClick - Em form REPORT equivale a descartar os filtros
850:     *   Em CRUD o Cancelar abandona a edicao do registro; aqui a "edicao" sao
851:     *   os tres filtros, entao o equivalente eh devolve-los ao padrao do
852:     *   legado e por o foco de volta no primeiro campo (Ordem).
853:     *
854:     *   NAO fecha o form: quem fecha eh o botao 4 (Encerrar/ESC), que eh a
855:     *   UNICA saida deste dialogo (TitleBar = 0, ControlBox = .F.) - juntar as
856:     *   duas coisas num botao so tiraria do usuario a chance de recomecar os
857:     *   filtros sem reabrir a tela.
858:     *
859:     *   SetFocus so com o controle habilitado E visivel: em controle
860:     *   desabilitado o SetFocus estoura erro de runtime, e HabilitarCampos(.F.)
861:     *   deixa exatamente esse estado.
862:     *--------------------------------------------------------------------------
863:     PROCEDURE BtnCancelarClick()
864:         LOCAL loc_oCnt, loc_oErro
865:         TRY
866:             THIS.LimparCampos()
867:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
868:                 loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
869:                 IF VARTYPE(loc_oCnt) = "O"
870:                     IF loc_oCnt.cbo_4c_CmbOrdem.Enabled AND loc_oCnt.cbo_4c_CmbOrdem.Visible
871:                         loc_oCnt.cbo_4c_CmbOrdem.SetFocus()
872:                     ENDIF
873:                 ENDIF
874:             ENDIF
875:         CATCH TO loc_oErro
876:             MsgErro(loc_oErro.Message + CHR(13) + ;
877:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
878:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
879:         ENDTRY
880:     ENDPROC
881: 
882:     *--------------------------------------------------------------------------
883:     * BtnEncerrarClick - Nome canonico do botao de saida do projeto
884:     *   Delega para BtnSairClick, que eh o handler ligado por BINDEVENT ao
885:     *   Buttons(4) e transcreve o PROCEDURE sair() do legado. FONTE UNICA de
886:     *   proposito: duplicar o THIS.Release() faria as duas copias divergirem
887:     *   no primeiro passe de limpeza que alguem acrescentasse a saida.
888:     *--------------------------------------------------------------------------
889:     PROCEDURE BtnEncerrarClick()
890:         THIS.BtnSairClick()
891:     ENDPROC
892: 
893:     *--------------------------------------------------------------------------
894:     * HabilitarCampos - Habilita/desabilita os campos de filtro e os botoes de
895:     *   geracao do relatorio.
896:     *
897:     *   Form REPORT nao tem modo de edicao: o estado normal eh TUDO habilitado,
898:     *   e por isso o default do parametro ausente eh .T. - obtido com PCOUNT(),
899:     *   NUNCA so com VARTYPE. Em VFP9 parametro logico NAO passado chega como
900:     *   .F. LOGICO, entao VARTYPE(par_lHabilitar) = "L" eh verdade tambem na
901:     *   chamada SEM argumento e o .F. do ausente venceria o default: a chamada
902:     *   HabilitarCampos() (a que o harness faz) DESABILITARIA a tela inteira,
903:     *   sem erro e sem log.
904:     *
905:     *   Buttons(4) (Encerrar/ESC) fica FORA do chaveamento: ele eh a unica
906:     *   saida do dialogo (TitleBar = 0, ControlBox = .F.) e desabilita-lo
907:     *   trancaria o usuario na tela.
908:     *--------------------------------------------------------------------------
909:     PROCEDURE HabilitarCampos(par_lHabilitar)
910:         LOCAL loc_lHab, loc_oCnt, loc_oErro
911:         TRY
912:             loc_lHab = .T.
913:             IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
914:                 loc_lHab = par_lHabilitar
915:             ENDIF
916: 
917:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
918:                 loc_oCnt = THIS.pgf_4c_Paginas.Page1.cnt_4c_Mvt1
919:                 IF VARTYPE(loc_oCnt) = "O"
920:                     loc_oCnt.cbo_4c_CmbOrdem.Enabled    = loc_lHab
921:                     loc_oCnt.chk_4c_ChkImprimir.Enabled = loc_lHab
922:                     loc_oCnt.chk_4c_ChkEmissor.Enabled  = loc_lHab
923:                 ENDIF
924:             ENDIF
925: 
926:             IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
927:                 THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lHab
928:                 THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lHab
929:                 THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lHab
930:                 THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
931:             ENDIF
932:         CATCH TO loc_oErro
933:             MsgErro(loc_oErro.Message + CHR(13) + ;
934:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
935:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
936:         ENDTRY
937:     ENDPROC
938: 
939:     *--------------------------------------------------------------------------
940:     * CarregarLista - Repinta a pagina de filtros
941:     *   Form REPORT nao tem grade de lista (o dump do SIGRELCQ nao tem Grid
942:     *   nenhum), entao nao ha cursor a recarregar: o equivalente eh repintar
943:     *   os controles de filtro, que eh o que o pipeline espera depois de uma
944:     *   operacao generica. Devolve .T./.F. para o chamador saber se a pagina
945:     *   de filtros existia.
946:     *--------------------------------------------------------------------------
947:     PROCEDURE CarregarLista()
948:         LOCAL loc_lSucesso, loc_oErro
949:         loc_lSucesso = .F.
950:         TRY
951:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
952:                 THIS.pgf_4c_Paginas.Pages(1).Refresh()
953:                 THIS.pgf_4c_Paginas.Refresh()
954:                 loc_lSucesso = .T.
955:             ENDIF
956:         CATCH TO loc_oErro
957:             MsgErro(loc_oErro.Message + CHR(13) + ;
958:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
959:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
960:         ENDTRY
961:         RETURN loc_lSucesso
962:     ENDPROC
963: 
964:     *--------------------------------------------------------------------------
965:     * AjustarBotoesPorModo - Estado dos 4 botoes do btnReport
966:     *   Os tres botoes que GERAM o relatorio (Visualizar/Imprimir/DocExcel)
967:     *   dependem do BO: sem ele os handlers nao teriam a quem delegar. Como o
968:     *   BO eh criado no InicializarForm e so eh zerado no Destroy, na pratica
969:     *   os tres ficam sempre habilitados - igual ao legado, que nao chaveia
970:     *   botao nenhum (PILAR 1).
971:     *   Buttons(4) (Encerrar/ESC) sempre habilitado: unica saida do dialogo.
972:     *--------------------------------------------------------------------------
973:     PROCEDURE AjustarBotoesPorModo()
974:         LOCAL loc_lHabilitado, loc_oErro
975:         TRY
976:             loc_lHabilitado = (VARTYPE(THIS.this_oRelatorio) = "O")
977:             IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
978:                 THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lHabilitado
979:                 THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lHabilitado
980:                 THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lHabilitado
981:                 THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
982:             ENDIF
983:         CATCH TO loc_oErro
984:             MsgErro(loc_oErro.Message + CHR(13) + ;
985:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
986:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
987:         ENDTRY
988:     ENDPROC
989: 
990:     *--------------------------------------------------------------------------
991:     * FormParaBO - Tela -> BO. Em REPORT sao os FILTROS, nao campos de registro
992:     *   FONTE UNICA: delega para FormParaRelatorio(), que eh o funil usado
993:     *   pelos tres botoes de geracao. Duplicar as atribuicoes aqui faria as
994:     *   duas copias divergirem no primeiro filtro novo.
995:     *
996:     *   PROTECTED EXPLICITO: FormBase declara FormParaBO como PROTECTED e em
997:     *   VFP9 a subclasse NAO alarga escopo herdado - omitir o modificador nao
998:     *   tornaria o metodo publico, so esconderia que ele continua protegido.
999:     *--------------------------------------------------------------------------
1000:     PROTECTED PROCEDURE FormParaBO()
1001:         THIS.FormParaRelatorio()
1002:     ENDPROC
1003: 
1004:     *--------------------------------------------------------------------------
1005:     * BOParaForm - BO -> tela. Recoloca nos controles os filtros guardados no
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
1025:                 IF VARTYPE(loc_oCnt) = "O"
1026:                     *-- Lote de cheques: o BO eh quem recebeu o valor efetivo,
1027:                     *-- entao a volta mantem as duas pontas em sincronia
1028:                     IF loc_oBO.this_nNumLote > 0
1029:                         THIS.this_nNumLote = loc_oBO.this_nNumLote
1030:                     ENDIF
1031: 
1032:                     loc_cOrdem  = UPPER(ALLTRIM(loc_oBO.this_cOrdem))
1033:                     loc_nIndice = 0
1034:                     FOR loc_nI = 1 TO loc_oCnt.cbo_4c_CmbOrdem.ListCount
1035:                         IF UPPER(ALLTRIM(loc_oCnt.cbo_4c_CmbOrdem.List(loc_nI))) == loc_cOrdem
1036:                             loc_nIndice = loc_nI
1037:                             EXIT
1038:                         ENDIF
1039:                     ENDFOR
1040:                     loc_oCnt.cbo_4c_CmbOrdem.ListIndex = IIF(loc_nIndice > 0, loc_nIndice, 1)
1041: 
1042:                     loc_oCnt.chk_4c_ChkImprimir.Value = IIF(loc_oBO.this_lImprimeCmc7, 1, 0)
1043:                     loc_oCnt.chk_4c_ChkEmissor.Value  = IIF(loc_oBO.this_lImprimeEmissor, 1, 0)
1044:                 ENDIF
1045:             ENDIF
1046:         CATCH TO loc_oErro
1047:             MsgErro(loc_oErro.Message + CHR(13) + ;
1048:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1049:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
1050:         ENDTRY
1051:     ENDPROC
1052: 
1053: ENDDEFINE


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

