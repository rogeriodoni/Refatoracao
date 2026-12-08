# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (3)
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [LAYOUT-POSITION] Controle 'lbl_operacao' (parent: SIGREPHI): Top original=94 vs migrado 'lbl_4c_Lbl_operacao' Top=9 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label5' (parent: SIGREPHI): Top original=120 vs migrado 'lbl_4c_Label5' Top=35 (diff=85px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSigRePhi.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (995 linhas total):

*-- Linhas 6 a 225:
6: *
7: * FASE 3/8 - Form - Estrutura Base
8: *   * Propriedades visuais do form (Width=800, Height=151 - exato do original)
9: *   * Init() / InicializarForm() / Destroy()
10: *   * ConfigurarCabecalho()  (cabecalho escuro com titulo)
11: *   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Excel/Encerrar)
12: *   * ConfigurarPageFrame()  (PageFrame com 1 pagina - "Filtros")
13: * FASE 4/8 - Form - Filtros na Page1 (equivalente da fase CRUD "Grid + Botoes")
14: *   * ConfigurarPaginaLista() (controles de filtro do SIGREPHI)
15: *       Forms REPORT NAO tem grid CRUD nem botoes Incluir/Alterar/Excluir.
16: *       O equivalente eh a pagina unica de filtros - mantido nome padrao
17: *       (ConfigurarPaginaLista) para compatibilidade com pipeline multi-fase.
18: *   * AlternarPagina()        (stub - form REPORT tem pagina unica)
19: * FASE 5/8 - Form - Campos principais
20: *   * ConfigurarPaginaDados() - 2o bloco de filtros na Page1 (Tipo de O.P.):
21: *       lbl_4c_Label5 + txt_4c_TpGOp, MOVIDOS de ConfigurarPaginaLista.
22: *       Form REPORT tem Page UNICA: os dois metodos preenchem a mesma Page1,
23: *       como FormSigReAac/FormSIGRECTP - ConfigurarPaginaLista fica com o 1o
24: *       bloco (O.P.) e ConfigurarPaginaDados com o 2o. Nao se DUPLICA o
25: *       AddObject (daria "member object already exists") nem se inventa uma
26: *       Page2 que o legado nao tem (PILAR 1).
27: *   * Auditoria propriedade-a-propriedade contra o dump do SCX: a Fase 4 criou
28: *     os 4 controles de uma vez e derrubou as propriedades "pequenas".
29: *     Acrescentadas (todas presentes no dump / na classe do Framework):
30: *       Get_Op     -> Alignment=3, Format="K", SpecialEffect=1 (dump) +
31: *                     Themes=.F., DisabledBackColor, DisabledForeColor (fwget)
32: *       Get_TpGOp  -> MaxLength=10, Margin=2, SpecialEffect=1 (dump)
33: *       lbl_operacao -> Height=15 (classe "say"; estava 17 chutado)
34: *     NAO transcritos: Get_Op.InputMask="" e Get_TpGOp.ControlSource="" sao
35: *     override VAZIO do Form Designer (regra #49). Get_TpGOp e' classe
36: *     "textbox" PURA (nao fwget): nao leva Format nem Themes.
37: *     TabIndex NAO eh transcrito: o dump da TabIndex=1 nos DOIS textboxes
38: *     (duplicado) e 3/10 nos labels - valor duplicado ou fora da faixa eh
39: *     DESCARTADO em silencio pelo VFP, e Label nao tem TabStop. A ordem
40: *     efetiva eh a de criacao (Op -> TpGOp), que ja bate com o legado.
41: * FASE 6/8 - Form - Lookups
42: *   * CarregarTiposGeracaoOP() - transcricao do Init legado (dump linha
43: *     270-300): popula TmpTpGop a partir de SigInTgo, marca Acesso=1 via
44: *     fChecaAcesso('SIGPRGLOT', Codigos) e filtra para CrTmpTpGop (cursor
45: *     local, indexado em Codigos). Chamada DEPOIS de ConfigurarPaginaDados
46: *     (precisa do txt_4c_TpGOp ja criado).
47: *   * ConfigurarLookups() - BINDEVENT de LostFocus/DblClick do txt_4c_TpGOp,
48: *     chamado DEPOIS de todos os AddObject (nao reabrir ConfigurarPaginaDados,
49: *     que pertence a Fase 5). Lookup em LostFocus, nao KeyPress (regra #47):
50: *     o legado valida no Valid (ao sair do campo), e o campo eh fwget/textbox
51: *     comum sem teste de tecla no legado.
52: *   * ValidarTpGOp (LostFocus) / TpGOpDblClick / AbrirBuscaTpGOp - transcricao
53: *     do Valid legado (Seek sobre crTmpTpGop; se nao achar, abre o picker).
54: *     FormBuscaAuxiliar Pattern A (DefinirCursor+Mostrar) porque a fonte eh um
55: *     CURSOR LOCAL ja filtrado por acesso, nao uma tabela do SQL Server
56: *     (regra sobre FormBuscaAuxiliar Pattern B/Init-com-params nao se aplica).
57: *   * O When do legado (Return Reccount('CrTmpTpGop') > 1) eh reproduzido como
58: *     txt_4c_TpGOp.Enabled = (RECCOUNT > 1): com 0/1 tipo acessivel o campo
59: *     fica desabilitado (0 = nada para escolher; 1 = ja preenchido
60: *     automaticamente pelo Init, igual ao legado).
61: * FASE 7/8 - Form - Eventos principais
62: *   * BtnVisualizarClick() - preview em tela (REPORT FORM ... PREVIEW)
63: *   * BtnImprimirClick()   - impressora com dialogo (REPORT FORM ... TO PRINTER PROMPT)
64: *   * BtnExcelClick()      - exportar para Excel (RelatorioBase.GerarExcel)
65: *   * BtnEncerrarClick()   - fechar formulario
66: * FASE 8/8 - Form - Eventos auxiliares e consolidacao final
67: *   * CarregarLista()        - stub compatibilidade pipeline (REPORT sem grid CRUD)
68: *   * HabilitarCampos()      - habilita/desabilita os filtros do form
69: *   * AjustarBotoesPorModo() - stub compatibilidade pipeline (REPORT sem modos CRUD)
70: *   * FormParaBO()           - wrapper de compatibilidade -> delega FormParaRelatorio()
71: *   * BOParaForm()           - carrega propriedades do BO de volta nos controles
72: *   * BtnBuscarClick()       - REPORT: dispara Visualizar (preview)
73: *   * BtnSalvarClick()       - REPORT: dispara Imprimir (imprime sem dialogo)
74: *   * BtnCancelarClick()     - REPORT: limpa todos os filtros (LimparCampos)
75: *==============================================================================
76: 
77: DEFINE CLASS FormSigRePhi AS FormBase
78: 
79:     *-- Dimensoes e aparencia (Width=800 / Height=151 exatos do original)
80:     Height      = 151
81:     Width       = 800
82:     DataSession = 2
83:     ShowWindow  = 1
84:     WindowType  = 1
85:     AutoCenter  = .T.
86:     BorderStyle = 2
87:     ControlBox  = .F.
88:     MaxButton   = .F.
89:     MinButton   = .F.
90:     TitleBar    = 0
91:     Themes      = .F.
92:     ShowTips    = .T.
93: 
94:     *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
95:     this_oRelatorio    = .NULL.
96:     this_cMensagemErro = ""
97: 
98:     *-- Guarda de reentrancia do lookup de Tipo de O.P. (regra #47 - o picker
99:     *-- eh modal e pode redisparar o proprio LostFocus ao fechar).
100:     this_lEmLookupTpGOp = .F.
101: 
102:     *-- Guarda de valor-nao-mudou: o Valid legado so dispara quando o valor
103:     *-- MUDA, mas LostFocus (BINDEVENT) dispara SEMPRE que o campo perde o
104:     *-- foco, mesmo sem edicao - sem isto o picker reabriria a cada Tab/clique
105:     *-- fora do campo com o mesmo codigo ja validado.
106:     this_cUltimoValidarTpGOpValidado = ""
107: 
108:     *--------------------------------------------------------------------------
109:     * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
110:     *--------------------------------------------------------------------------
111:     PROCEDURE Init()
112:         RETURN DODEFAULT()
113:     ENDPROC
114: 
115:     *--------------------------------------------------------------------------
116:     * InicializarForm - Cria estrutura base do formulario de relatorio
117:     *   1. Define Caption / Picture (fundo)
118:     *   2. Cria SigRePhiBO
119:     *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
120:     *--------------------------------------------------------------------------
121:     PROTECTED PROCEDURE InicializarForm()
122:         LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
123:         loc_lSucesso   = .F.
124:         loc_lContinuar = .T.
125:         TRY
126:             THIS.Caption = "An" + CHR(225) + "lise de OP"
127: 
128:             IF TYPE("gc_4c_CaminhoIcones") = "U"
129:                 gc_4c_CaminhoIcones = ""
130:             ENDIF
131:             THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
132: 
133:             *-- Instanciar BO de relatorio
134:             THIS.this_oRelatorio = CREATEOBJECT("SigRePhiBO")
135:             IF VARTYPE(THIS.this_oRelatorio) != "O"
136:                 MsgErro("Erro ao criar SigRePhiBO" + CHR(13) + ;
137:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
138:                 loc_lContinuar = .F.
139:             ENDIF
140: 
141:             IF loc_lContinuar
142:                 *-- Cabecalho escuro com titulo (equivalente a cntSombra)
143:                 THIS.ConfigurarCabecalho()
144: 
145:                 *-- Botoes do relatorio (Visualizar / Imprimir / Excel / Encerrar)
146:                 THIS.ConfigurarBotoes()
147: 
148:                 *-- BINDEVENT dos 4 botoes do cmg_4c_Botoes aos handlers (Fase 7/8)
149:                 THIS.ConfigurarEventosBotoes()
150: 
151:                 *-- PageFrame com pagina de filtros
152:                 THIS.ConfigurarPageFrame()
153: 
154:                 *-- Controles de filtro na pagina unica (equivalente ao CRUD Page1)
155:                 *-- 1o bloco: O.P. / 2o bloco: Tipo de O.P. (ambos na Page1,
156:                 *-- pois o form REPORT tem pagina unica)
157:                 THIS.ConfigurarPaginaLista()
158:                 THIS.ConfigurarPaginaDados()
159: 
160:                 *-- Cursor CrTmpTpGop (tipos de O.P. acessiveis ao usuario) +
161:                 *-- lookup F4/DblClick/LostFocus do filtro Tipo de O.P.
162:                 THIS.CarregarTiposGeracaoOP()
163:                 THIS.ConfigurarLookups()
164: 
165:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
166:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
167: 
168:                 THIS.Visible = .T.
169:                 loc_lSucesso = .T.
170:             ENDIF
171:         CATCH TO loc_oErro
172:             THIS.this_cMensagemErro = loc_oErro.Message
173:             MsgErro(loc_oErro.Message + CHR(13) + ;
174:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
175:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
176:         ENDTRY
177:         RETURN loc_lSucesso
178:     ENDPROC
179: 
180:     *--------------------------------------------------------------------------
181:     * ConfigurarCabecalho - Container escuro superior com titulo do relatorio
182:     *   Equivalente ao cntSombra do frmrelatorio legado.
183:     *   Largura = Width do form (cobre toda a faixa superior).
184:     *--------------------------------------------------------------------------
185:     PROTECTED PROCEDURE ConfigurarCabecalho()
186:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
187:         WITH THIS.cnt_4c_Cabecalho
188:             .Top         = 0
189:             .Left        = 0
190:             .Width       = THIS.Width
191:             .Height      = 80
192:             .BackStyle   = 1
193:             .BackColor   = RGB(100, 100, 100)
194:             .BorderWidth = 0
195:             .Visible     = .T.
196: 
197:             *-- Sombra deslocada 2px para efeito 3D do texto branco
198:             .AddObject("lbl_4c_Sombra", "Label")
199:             WITH .lbl_4c_Sombra
200:                 .Top       = 22
201:                 .Left      = 22
202:                 .Width     = THIS.Width
203:                 .Height    = 30
204:                 .Caption   = "An" + CHR(225) + "lise de OP"
205:                 .FontName  = "Tahoma"
206:                 .FontSize  = 14
207:                 .FontBold  = .T.
208:                 .ForeColor = RGB(0, 0, 0)
209:                 .BackStyle = 0
210:                 .Visible   = .T.
211:             ENDWITH
212: 
213:             *-- Titulo em branco (sobre a sombra)
214:             .AddObject("lbl_4c_Titulo", "Label")
215:             WITH .lbl_4c_Titulo
216:                 .Top       = 20
217:                 .Left      = 20
218:                 .Width     = THIS.Width
219:                 .Height    = 30
220:                 .Caption   = "An" + CHR(225) + "lise de OP"
221:                 .FontName  = "Tahoma"
222:                 .FontSize  = 14
223:                 .FontBold  = .T.
224:                 .ForeColor = RGB(255, 255, 255)
225:                 .BackStyle = 0

*-- Linhas 234 a 277:
234:     *   Botoes: Visualizar(5), Imprimir(71), Arquivos Email(137), Encerrar(203)
235:     *   Eventos Click vinculados em ConfigurarEventosBotoes (Fase 7/8).
236:     *--------------------------------------------------------------------------
237:     PROTECTED PROCEDURE ConfigurarBotoes()
238:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
239:         WITH THIS.cmg_4c_Botoes
240:             .Top           = 0
241:             .Left          = 529
242:             .Width         = 273
243:             .Height        = 80
244:             .ButtonCount   = 4
245:             .BackStyle     = 0
246:             .BorderStyle   = 0
247:             .BorderColor   = RGB(136, 189, 188)
248:             .SpecialEffect = 1
249:             .Themes        = .F.
250:             .Visible       = .T.
251: 
252:             *-- Visualizar (preview em tela)
253:             WITH .Buttons(1)
254:                 .Top             = 5
255:                 .Left            = 5
256:                 .Width           = 65
257:                 .Height          = 70
258:                 .Caption         = "Visualizar"
259:                 .FontName        = "Comic Sans MS"
260:                 .FontSize        = 8
261:                 .FontBold        = .T.
262:                 .FontItalic      = .T.
263:                 .BackColor       = RGB(255, 255, 255)
264:                 .ForeColor       = RGB(90, 90, 90)
265:                 .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
266:                 .PicturePosition = 13
267:                 .SpecialEffect   = 0
268:                 .MousePointer    = 15
269:                 .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
270:                 .Themes          = .F.
271:                 .Visible         = .T.
272:             ENDWITH
273: 
274:             *-- Imprimir (impressora com dialogo)
275:             WITH .Buttons(2)
276:                 .Top             = 5
277:                 .Left            = 71

*-- Linhas 347 a 439:
347:     *   (Fase 7/8). Um Click por botao eh o padrao do projeto para
348:     *   CommandGroup de relatorio (Formsigrepca/Formsigremre/FormSigReLcq).
349:     *--------------------------------------------------------------------------
350:     PROTECTED PROCEDURE ConfigurarEventosBotoes()
351:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
352:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
353:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
354:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
355:     ENDPROC
356: 
357:     *--------------------------------------------------------------------------
358:     * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
359:     *   Form REPORT FLAT: controles de filtro sao adicionados em Page1
360:     *   na Fase 4/8. Posicionado logo abaixo do cabecalho.
361:     *--------------------------------------------------------------------------
362:     PROTECTED PROCEDURE ConfigurarPageFrame()
363:         LOCAL loc_oPgf
364: 
365:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
366:         loc_oPgf = THIS.pgf_4c_Paginas
367: 
368:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
369:         loc_oPgf.PageCount = 1
370: 
371:         loc_oPgf.Top    = 85
372:         loc_oPgf.Left   = -1
373:         loc_oPgf.Width  = THIS.Width + 2
374:         loc_oPgf.Height = THIS.Height - 85
375:         loc_oPgf.Tabs   = .F.
376: 
377:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
378:         loc_oPgf.Page1.Caption   = "Filtros"
379:         loc_oPgf.Page1.FontName  = "Tahoma"
380:         loc_oPgf.Page1.FontSize  = 8
381:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
382:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
383:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)
384: 
385:         loc_oPgf.Visible    = .T.
386:         loc_oPgf.ActivePage = 1
387:     ENDPROC
388: 
389:     *--------------------------------------------------------------------------
390:     * ConfigurarPaginaLista - Controles de filtro do SIGREPHI na pagina unica
391:     *   (equivalente da fase CRUD "Grid + Botoes" para forms REPORT: aqui nao
392:     *   ha grid nem botoes de Incluir/Alterar/Excluir, apenas os filtros).
393:     *   Posicoes = Top absoluto do legado - PageFrame.Top (85), conforme
394:     *   layout.json (lbl_operacao Top=94->9 / Get_Op Top=90->5).
395:     *   O 2o bloco de filtros (Tipo de O.P.) fica em ConfigurarPaginaDados
396:     *   (Fase 5/8) e o lookup de Get_TpGOp (fwbuscasel sobre CrTmpTpGop) na
397:     *   Fase 6/8.
398:     *--------------------------------------------------------------------------
399:     PROTECTED PROCEDURE ConfigurarPaginaLista()
400:         LOCAL loc_oPag
401:         loc_oPag = THIS.pgf_4c_Paginas.Page1
402: 
403:         *-- Label "O.P. :" (SIGREPHI.lbl_operacao, classe "say" do Framework)
404:         *-- Dump declara AutoSize=.T. -> vira .AutoSize = .F. + Width/Height
405:         *-- explicitos (regra #23: AutoSize eh no-op em Label por AddObject).
406:         *-- Height nao esta no dump: eh o 15 da classe "say".
407:         loc_oPag.AddObject("lbl_4c_Lbl_operacao", "Label")
408:         WITH loc_oPag.lbl_4c_Lbl_operacao
409:             .Top       = 9
410:             .Left      = 338
411:             .Width     = 31
412:             .Height    = 15
413:             .Caption   = "O.P. :"
414:             .FontName  = "Tahoma"
415:             .FontSize  = 8
416:             .ForeColor = RGB(90, 90, 90)
417:             .BackStyle = 0
418:             .Alignment = 0
419:             .AutoSize  = .F.
420:             .Visible   = .T.
421:         ENDWITH
422: 
423:         *-- TextBox numero da O.P. (SIGREPHI.Get_Op, classe "fwget")
424:         *-- -> SigRePhiBO.this_nOp (numeric; .Value = 0 como no dump).
425:         *-- Alignment/Format/SpecialEffect vem do dump; Themes e os
426:         *-- DisabledBackColor/DisabledForeColor vem da classe fwget.
427:         *-- InputMask = "" do dump eh override VAZIO: nao transcrito (regra #49).
428:         loc_oPag.AddObject("txt_4c_Op", "TextBox")
429:         WITH loc_oPag.txt_4c_Op
430:             .Top               = 5
431:             .Left              = 372
432:             .Width             = 80
433:             .Height            = 23
434:             .Value             = 0
435:             .Alignment         = 3
436:             .Format            = "K"
437:             .SpecialEffect     = 1
438:             .FontName          = "Tahoma"
439:             .FontSize          = 8

*-- Linhas 464 a 507:
464:     *   O lookup (fwbuscasel sobre CrTmpTpGop) e o When do legado
465:     *   (Return Reccount('CrTmpTpGop') > 1) entram na Fase 6/8.
466:     *--------------------------------------------------------------------------
467:     PROTECTED PROCEDURE ConfigurarPaginaDados()
468:         LOCAL loc_oPag
469:         loc_oPag = THIS.pgf_4c_Paginas.Page1
470: 
471:         *-- Label "Tipo de O.P.:" (SIGREPHI.Label5, classe "label" PURA)
472:         *-- Dump declara AutoSize=.T. + Width=66 + Height=15 -> AutoSize=.F.
473:         *-- com os dois valores transcritos (regra #23).
474:         loc_oPag.AddObject("lbl_4c_Label5", "Label")
475:         WITH loc_oPag.lbl_4c_Label5
476:             .Top       = 35
477:             .Left      = 303
478:             .Width     = 66
479:             .Height    = 15
480:             .Caption   = "Tipo de O.P.:"
481:             .FontName  = "Tahoma"
482:             .FontSize  = 8
483:             .ForeColor = RGB(90, 90, 90)
484:             .BackStyle = 0
485:             .Alignment = 0
486:             .AutoSize  = .F.
487:             .Visible   = .T.
488:         ENDWITH
489: 
490:         *-- TextBox tipo de geracao de O.P. (SIGREPHI.Get_TpGOp)
491:         *-- -> SigRePhiBO.this_cTpGOp (char; FK SigInTgo.codigos char(10)).
492:         *-- MaxLength = 10 vem do dump E bate com a largura da coluna no
493:         *-- schema (regra #19: MaxLength eh caractere, nunca o Width em pixel).
494:         *-- Margin/SpecialEffect vem do dump (regra #54: caixa pequena leva
495:         *-- Margin + SpecialEffect junto com o Height, senao o texto corta).
496:         *-- Classe eh "textbox" PURA, nao fwget: NAO leva Format nem Themes.
497:         *-- ControlSource = "" do dump eh override VAZIO: nao transcrito.
498:         loc_oPag.AddObject("txt_4c_TpGOp", "TextBox")
499:         WITH loc_oPag.txt_4c_TpGOp
500:             .Top           = 31
501:             .Left          = 372
502:             .Width         = 80
503:             .Height        = 23
504:             .Value         = ""
505:             .MaxLength     = 10
506:             .Margin        = 2
507:             .SpecialEffect = 1

*-- Linhas 526 a 569:
526:     *   dispara excecao dentro do TRY local, que so' loga e segue (nao quebra
527:     *   o Init), mas evitar a tentativa e' mais limpo e mais rapido no harness.
528:     *--------------------------------------------------------------------------
529:     PROTECTED PROCEDURE CarregarTiposGeracaoOP()
530:         LOCAL loc_lPular, loc_cSQL, loc_nResultado, loc_oErro
531: 
532:         loc_lPular = (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
533:                      (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)
534: 
535:         IF !loc_lPular
536:             TRY
537:                 IF USED("TmpTpGop")
538:                     USE IN TmpTpGop
539:                 ENDIF
540: 
541:                 loc_cSQL = "SELECT 0 AS Acesso, * FROM SigInTgo"
542:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "TmpTpGop")
543: 
544:                 IF loc_nResultado < 1
545:                     MsgErro("Favor Reinicializar o Processo!!!" + CHR(13) + CapturarErroSQL(), ;
546:                         "Falha na Conex" + CHR(227) + "o (TmpTpGop)")
547:                 ELSE
548:                     SELECT TmpTpGop
549:                     SCAN
550:                         IF fChecaAcesso("SIGPRGLOT", ALLTRIM(TmpTpGop.Codigos))
551:                             REPLACE Acesso WITH 1 IN TmpTpGop
552:                         ENDIF
553:                     ENDSCAN
554: 
555:                     IF USED("CrTmpTpGop")
556:                         USE IN CrTmpTpGop
557:                     ENDIF
558:                     SELECT * FROM TmpTpGop WHERE Acesso = 1 INTO CURSOR CrTmpTpGop READWRITE
559:                     SELECT CrTmpTpGop
560:                     INDEX ON Codigos TAG Codigos
561:                     GO TOP
562: 
563:                     IF RECCOUNT("CrTmpTpGop") = 1
564:                         THIS.pgf_4c_Paginas.Page1.txt_4c_TpGOp.Value = CrTmpTpGop.Codigos
565:                     ENDIF
566:                     THIS.pgf_4c_Paginas.Page1.txt_4c_TpGOp.Enabled = (RECCOUNT("CrTmpTpGop") > 1)
567: 
568:                     IF USED("TmpTpGop")
569:                         USE IN TmpTpGop

*-- Linhas 577 a 995:
577:     ENDPROC
578: 
579:     *--------------------------------------------------------------------------
580:     * ConfigurarLookups - BINDEVENTs de lookup do filtro Tipo de O.P.
581:     *   Lookup em LostFocus (regra #47 - ao sair do campo, igual ao Valid
582:     *   legado), DblClick abre o picker direto (sem precisar sair do campo).
583:     *--------------------------------------------------------------------------
584:     PROTECTED PROCEDURE ConfigurarLookups()
585:         LOCAL loc_oPag
586:         loc_oPag = THIS.pgf_4c_Paginas.Page1
587: 
588:         BINDEVENT(loc_oPag.txt_4c_TpGOp, "LostFocus", THIS, "ValidarTpGOp")
589:         BINDEVENT(loc_oPag.txt_4c_TpGOp, "DblClick", THIS, "TpGOpDblClick")
590:     ENDPROC
591: 
592:     *--------------------------------------------------------------------------
593:     * ValidarTpGOp - Transcricao do Valid legado do Get_TpGOp:
594:     *   If Not Empty(This.Value) And Not Seek(This.Value,'crTmpTpGop','Codigos')
595:     *       abre o picker
596:     *   Sem parametros (BINDEVENT em "LostFocus" nao passa nenhum). PUBLIC
597:     *   porque BINDEVENT exige metodo publico (regra #3).
598:     *   Guarda de valor-nao-mudou: o Valid legado so dispara quando o valor
599:     *   MUDA; LostFocus dispara SEMPRE que o foco sai do campo, inclusive sem
600:     *   edicao (Tab/clique fora), reabrindo o picker a cada saida do campo
601:     *   sem necessidade. this_cUltimoValidarTpGOpValidado guarda o valor
602:     *   atualizado apos cada passagem (com ou sem picker).
603:     *--------------------------------------------------------------------------
604:     PROCEDURE ValidarTpGOp()
605:         LOCAL loc_oPag, loc_cValor
606: 
607:         IF THIS.this_lEmLookupTpGOp
608:             RETURN
609:         ENDIF
610: 
611:         loc_oPag   = THIS.pgf_4c_Paginas.Page1
612:         loc_cValor = ALLTRIM(loc_oPag.txt_4c_TpGOp.Value)
613: 
614:         IF loc_cValor == THIS.this_cUltimoValidarTpGOpValidado
615:             RETURN
616:         ENDIF
617: 
618:         IF !EMPTY(loc_cValor) AND USED("CrTmpTpGop") AND !SEEK(loc_cValor, "CrTmpTpGop", "Codigos")
619:             THIS.AbrirBuscaTpGOp()
620:         ENDIF
621: 
622:         THIS.this_cUltimoValidarTpGOpValidado = ALLTRIM(loc_oPag.txt_4c_TpGOp.Value)
623:     ENDPROC
624: 
625:     *--------------------------------------------------------------------------
626:     * TpGOpDblClick - Abre o picker direto no duplo-clique do campo.
627:     *--------------------------------------------------------------------------
628:     PROCEDURE TpGOpDblClick()
629:         THIS.AbrirBuscaTpGOp()
630:     ENDPROC
631: 
632:     *--------------------------------------------------------------------------
633:     * AbrirBuscaTpGOp - Funil unico do picker de Tipo de O.P. (FormBuscaAuxiliar
634:     *   Pattern A - DefinirCursor/Mostrar sobre o cursor LOCAL CrTmpTpGop, ja
635:     *   filtrado por acesso em CarregarTiposGeracaoOP). Guarda de reentrancia
636:     *   this_lEmLookupTpGOp (regra #47): o Show() eh modal e pode redisparar o
637:     *   LostFocus do campo ao fechar.
638:     *   Colunas do browse = mAddColuna do legado: Codigos/Descs.
639:     *--------------------------------------------------------------------------
640:     PROCEDURE AbrirBuscaTpGOp()
641:         LOCAL loc_oPag, loc_oBusca, loc_oErro
642: 
643:         IF THIS.this_lEmLookupTpGOp
644:             RETURN
645:         ENDIF
646:         THIS.this_lEmLookupTpGOp = .T.
647: 
648:         loc_oPag = THIS.pgf_4c_Paginas.Page1
649: 
650:         TRY
651:             IF USED("CrTmpTpGop")
652:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
653:                 loc_oBusca.DefinirCursor("CrTmpTpGop", "Codigos", "Descs", ;
654:                     "Tipos de gera" + CHR(231) + CHR(227) + "o de O.P.")
655:                 IF loc_oBusca.Mostrar()
656:                     loc_oPag.txt_4c_TpGOp.Value = loc_oBusca.cCodigoSelecionado
657:                 ENDIF
658:                 loc_oBusca.Release()
659:             ENDIF
660:         CATCH TO loc_oErro
661:             MsgErro(loc_oErro.Message, "Erro ao abrir busca de Tipo de O.P.")
662:         ENDTRY
663: 
664:         THIS.this_lEmLookupTpGOp = .F.
665:     ENDPROC
666: 
667:     *==========================================================================
668:     * FASE 7/8 - FORM - EVENTOS PRINCIPAIS
669:     *==========================================================================
670: 
671:     *--------------------------------------------------------------------------
672:     * FormParaRelatorio - Copia os filtros da tela para o BO de relatorio.
673:     *   Fonte unica usada pelos tres handlers de saida (Visualizar / Imprimir /
674:     *   Excel), equivalente ao bloco de leitura de controles no inicio do
675:     *   "PROCEDURE processamento" do legado:
676:     *       pNop = ThisForm.Get_Op.Value
677:     *   (lcTpGOp = thisform.get_TpGOp.Value e' lido mas usado so para montar o
678:     *   titulo/filtro de acesso dentro do proprio PrepararDados do BO).
679:     *--------------------------------------------------------------------------
680:     PROTECTED PROCEDURE FormParaRelatorio()
681:         LOCAL loc_oPag
682:         loc_oPag = THIS.pgf_4c_Paginas.Page1
683: 
684:         WITH THIS.this_oRelatorio
685:             .this_nOp    = loc_oPag.txt_4c_Op.Value
686:             .this_cTpGOp = ALLTRIM(loc_oPag.txt_4c_TpGOp.Value)
687:         ENDWITH
688:     ENDPROC
689: 
690:     *--------------------------------------------------------------------------
691:     * BtnVisualizarClick - Transcricao do botao Visualizar (dump "Procedure"
692:     *   linha 1-2: Report Form SigRePhi Preview NoConsole, disparado via
693:     *   SigRePhiBO.Visualizar -> PrepararDados + REPORT FORM PREVIEW).
694:     *--------------------------------------------------------------------------
695:     PROCEDURE BtnVisualizarClick()
696:         LOCAL loc_oErro
697: 
698:         TRY
699:             THIS.FormParaRelatorio()
700: 
701:             IF !THIS.this_oRelatorio.Visualizar()
702:                 IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
703:                     MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Visualizar")
704:                 ENDIF
705:             ENDIF
706:         CATCH TO loc_oErro
707:             MsgErro(loc_oErro.Message + CHR(13) + ;
708:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
709:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Visualizar")
710:         ENDTRY
711:     ENDPROC
712: 
713:     *--------------------------------------------------------------------------
714:     * BtnImprimirClick - Transcricao do botao Imprimir (dump "Procedure" linha
715:     *   1-2: Report Form SigRePhi To Printer Prompt NoConsole, disparado via
716:     *   SigRePhiBO.Imprimir -> PrepararDados + REPORT FORM TO PRINTER PROMPT).
717:     *--------------------------------------------------------------------------
718:     PROCEDURE BtnImprimirClick()
719:         LOCAL loc_oErro
720: 
721:         TRY
722:             THIS.FormParaRelatorio()
723: 
724:             IF !THIS.this_oRelatorio.Imprimir()
725:                 IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
726:                     MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Imprimir")
727:                 ENDIF
728:             ENDIF
729:         CATCH TO loc_oErro
730:             MsgErro(loc_oErro.Message + CHR(13) + ;
731:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
732:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Imprimir")
733:         ENDTRY
734:     ENDPROC
735: 
736:     *--------------------------------------------------------------------------
737:     * BtnExcelClick - Botao 3 do cmg_4c_Botoes (canonico "Arquivos Email" -
738:     *   CLAUDE.md regra REPORT Buttons(3)). O legado SIGREPHI nao tem 4o modo
739:     *   de saida (so Preview/To Printer Prompt/To Printer no dump); o BO
740:     *   expoe GerarExcel() porque RelatorioBase nao fornece o trio
741:     *   Visualizar/Imprimir/GerarExcel (regra #167) e o botao precisa de uma
742:     *   acao. GerarExcel() ja mostra MsgInfo/MsgAviso/MsgErro internamente -
743:     *   nao duplicar mensagem aqui.
744:     *--------------------------------------------------------------------------
745:     PROCEDURE BtnExcelClick()
746:         LOCAL loc_oErro
747: 
748:         TRY
749:             THIS.FormParaRelatorio()
750:             THIS.this_oRelatorio.GerarExcel()
751:         CATCH TO loc_oErro
752:             MsgErro(loc_oErro.Message + CHR(13) + ;
753:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
754:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Gerar Excel")
755:         ENDTRY
756:     ENDPROC
757: 
758:     *--------------------------------------------------------------------------
759:     * BtnEncerrarClick - Fecha o formulario (botao 4, Cancel=.T. / [Esc]).
760:     *--------------------------------------------------------------------------
761:     PROCEDURE BtnEncerrarClick()
762:         THIS.Release()
763:     ENDPROC
764: 
765:     *--------------------------------------------------------------------------
766:     * AlternarPagina - Ativa a pagina pedida do pgf_4c_Paginas.
767:     *   Form REPORT (frmrelatorio) tem pagina UNICA de filtros: nao ha
768:     *   alternancia Lista/Dados como nos forms CRUD. O metodo existe porque o
769:     *   harness e o pipeline o chamam de fora (por isso PUBLIC - regra #3), e
770:     *   o comportamento correto aqui eh garantir a Page1 ativa.
771:     *   O clamp em 1..PageCount nao eh enfeite: ActivePage fora da faixa eh
772:     *   erro de runtime, e o chamador generico pode passar 2 (o indice da
773:     *   "pagina Dados" que so existe nos forms CRUD).
774:     *--------------------------------------------------------------------------
775:     PROCEDURE AlternarPagina(par_nPagina)
776:         LOCAL loc_nPagina
777:         loc_nPagina = IIF(VARTYPE(par_nPagina) = "N", par_nPagina, 1)
778:         IF loc_nPagina < 1 OR loc_nPagina > THIS.pgf_4c_Paginas.PageCount
779:             loc_nPagina = 1
780:         ENDIF
781:         THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
782:     ENDPROC
783: 
784:     *==========================================================================
785:     * FASE 8/8 - FORM - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
786:     *==========================================================================
787: 
788:     *--------------------------------------------------------------------------
789:     * CarregarLista - Stub de compatibilidade com o pipeline (forms REPORT nao
790:     *   tem grid CRUD). O harness/TesteAutomatico chama THIS.oForm.CarregarLista()
791:     *   direto de fora (regra TesteAutoprotec) - aqui o equivalente util eh
792:     *   apenas repintar a pagina de filtros.
793:     *--------------------------------------------------------------------------
794:     PROCEDURE CarregarLista()
795:         LOCAL loc_lSucesso, loc_oErro
796: 
797:         loc_lSucesso = .F.
798:         TRY
799:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
800:                 THIS.pgf_4c_Paginas.Pages(1).Refresh()
801:                 THIS.pgf_4c_Paginas.Refresh()
802:                 loc_lSucesso = .T.
803:             ENDIF
804:         CATCH TO loc_oErro
805:             MsgErro(loc_oErro.Message + CHR(13) + ;
806:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
807:                 "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.CarregarLista")
808:         ENDTRY
809:         RETURN loc_lSucesso
810:     ENDPROC
811: 
812:     *--------------------------------------------------------------------------
813:     * HabilitarCampos - Habilita/desabilita os filtros e os 3 primeiros botoes
814:     *   do relatorio (Encerrar fica sempre habilitado - eh a unica saida desta
815:     *   tela, TitleBar=0/ControlBox=.F.). txt_4c_TpGOp respeita tambem o When
816:     *   do legado (Return Reccount('CrTmpTpGop') > 1): com 0/1 tipo acessivel
817:     *   o campo permanece desabilitado mesmo com par_lHabilitar = .T.
818:     *--------------------------------------------------------------------------
819:     PROCEDURE HabilitarCampos(par_lHabilitar)
820:         LOCAL loc_lHab, loc_oPag, loc_oErro
821: 
822:         TRY
823:             loc_lHab = .T.
824:             IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
825:                 loc_lHab = par_lHabilitar
826:             ENDIF
827: 
828:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
829:                 loc_oPag = THIS.pgf_4c_Paginas.Page1
830:                 loc_oPag.txt_4c_Op.Enabled    = loc_lHab
831:                 loc_oPag.txt_4c_TpGOp.Enabled = loc_lHab AND USED("CrTmpTpGop") AND (RECCOUNT("CrTmpTpGop") > 1)
832:             ENDIF
833: 
834:             IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
835:                 THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lHab
836:                 THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lHab
837:                 THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lHab
838:                 THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
839:             ENDIF
840:         CATCH TO loc_oErro
841:             MsgErro(loc_oErro.Message + CHR(13) + ;
842:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
843:                 "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.HabilitarCampos")
844:         ENDTRY
845:     ENDPROC
846: 
847:     *--------------------------------------------------------------------------
848:     * AjustarBotoesPorModo - Estado dos 4 botoes do cmg_4c_Botoes
849:     *   Form REPORT nao tem modo de edicao (INCLUIR/ALTERAR/EXCLUIR): os 3
850:     *   primeiros botoes ficam habilitados sempre que o BO de relatorio existe
851:     *   (SIGREPHI nao tem flag de acesso por botao no legado - so' o filtro de
852:     *   Tipo de O.P., ja tratado em CarregarTiposGeracaoOP/ValidarTpGOp).
853:     *   Encerrar (botao 4) fica sempre habilitado.
854:     *--------------------------------------------------------------------------
855:     PROCEDURE AjustarBotoesPorModo()
856:         LOCAL loc_lTemBO, loc_oErro
857: 
858:         TRY
859:             loc_lTemBO = (VARTYPE(THIS.this_oRelatorio) = "O")
860:             IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
861:                 THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lTemBO
862:                 THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lTemBO
863:                 THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lTemBO
864:                 THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
865:             ENDIF
866:         CATCH TO loc_oErro
867:             MsgErro(loc_oErro.Message + CHR(13) + ;
868:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
869:                 "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.AjustarBotoesPorModo")
870:         ENDTRY
871:     ENDPROC
872: 
873:     *--------------------------------------------------------------------------
874:     * FormParaBO - Wrapper de compatibilidade com o pipeline. FONTE UNICA:
875:     *   delega para FormParaRelatorio() (Fase 7/8), ja usado pelos 3 handlers
876:     *   de saida (Visualizar/Imprimir/Excel) - nao duplicar a leitura aqui.
877:     *--------------------------------------------------------------------------
878:     PROTECTED PROCEDURE FormParaBO()
879:         THIS.FormParaRelatorio()
880:     ENDPROC
881: 
882:     *--------------------------------------------------------------------------
883:     * BOParaForm - BO -> tela (contrapartida exata de FormParaRelatorio).
884:     *   Usado para re-sincronizar a tela quando o BO normaliza algum filtro.
885:     *--------------------------------------------------------------------------
886:     PROTECTED PROCEDURE BOParaForm()
887:         LOCAL loc_oBO, loc_oPag, loc_oErro
888: 
889:         TRY
890:             loc_oBO = THIS.this_oRelatorio
891:             IF VARTYPE(loc_oBO) = "O" AND VARTYPE(THIS.pgf_4c_Paginas) = "O"
892:                 loc_oPag = THIS.pgf_4c_Paginas.Page1
893:                 loc_oPag.txt_4c_Op.Value    = loc_oBO.this_nOp
894:                 loc_oPag.txt_4c_TpGOp.Value = loc_oBO.this_cTpGOp
895:             ENDIF
896:         CATCH TO loc_oErro
897:             MsgErro(loc_oErro.Message + CHR(13) + ;
898:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
899:                 "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.BOParaForm")
900:         ENDTRY
901:     ENDPROC
902: 
903:     *--------------------------------------------------------------------------
904:     * LimparCampos - Restaura os filtros ao estado inicial do Init legado:
905:     *   O.P. em branco (0) e Tipo de O.P. reauto-preenchido quando so' ha 1
906:     *   tipo acessivel (RECCOUNT(CrTmpTpGop)=1), ou vazio quando ha mais de 1 -
907:     *   exatamente o que CarregarTiposGeracaoOP fez na abertura do form.
908:     *--------------------------------------------------------------------------
909:     PROTECTED PROCEDURE LimparCampos()
910:         LOCAL loc_oPag, loc_oErro
911: 
912:         TRY
913:             THIS.this_cMensagemErro = ""
914:             IF VARTYPE(THIS.this_oRelatorio) = "O"
915:                 THIS.this_oRelatorio.this_cMensagemErro = ""
916:             ENDIF
917: 
918:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
919:                 loc_oPag = THIS.pgf_4c_Paginas.Page1
920: 
921:                 loc_oPag.txt_4c_Op.Value = 0
922: 
923:                 IF USED("CrTmpTpGop") AND RECCOUNT("CrTmpTpGop") = 1
924:                     SELECT CrTmpTpGop
925:                     GO TOP
926:                     loc_oPag.txt_4c_TpGOp.Value = CrTmpTpGop.Codigos
927:                 ELSE
928:                     loc_oPag.txt_4c_TpGOp.Value = ""
929:                 ENDIF
930:             ENDIF
931:         CATCH TO loc_oErro
932:             MsgErro(loc_oErro.Message + CHR(13) + ;
933:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
934:                 "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.LimparCampos")
935:         ENDTRY
936:     ENDPROC
937: 
938:     *--------------------------------------------------------------------------
939:     * BtnBuscarClick - REPORT: equivalente a "buscar" eh gerar o preview.
940:     *--------------------------------------------------------------------------
941:     PROCEDURE BtnBuscarClick()
942:         THIS.BtnVisualizarClick()
943:     ENDPROC
944: 
945:     *--------------------------------------------------------------------------
946:     * BtnSalvarClick - REPORT: nao ha registro para persistir, "salvar" eh
947:     *   imprimir com o dialogo de selecao de impressora (botao 2).
948:     *--------------------------------------------------------------------------
949:     PROCEDURE BtnSalvarClick()
950:         THIS.BtnImprimirClick()
951:     ENDPROC
952: 
953:     *--------------------------------------------------------------------------
954:     * BtnCancelarClick - Limpa os filtros (O.P. e Tipo de O.P.) e repinta a
955:     *   pagina. Nao fecha o form - a unica saida desta tela e' o botao 4
956:     *   (Encerrar / [Esc]), coerente com TitleBar=0 + ControlBox=.F.
957:     *--------------------------------------------------------------------------
958:     PROCEDURE BtnCancelarClick()
959:         LOCAL loc_oErro
960: 
961:         TRY
962:             THIS.LimparCampos()
963:             THIS.CarregarLista()
964:             THIS.AjustarBotoesPorModo()
965: 
966:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
967:                 IF THIS.pgf_4c_Paginas.Page1.txt_4c_Op.Enabled AND ;
968:                    THIS.pgf_4c_Paginas.Page1.txt_4c_Op.Visible
969:                     THIS.pgf_4c_Paginas.Page1.txt_4c_Op.SetFocus()
970:                 ENDIF
971:             ENDIF
972:         CATCH TO loc_oErro
973:             MsgErro(loc_oErro.Message + CHR(13) + ;
974:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
975:                 "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.BtnCancelarClick")
976:         ENDTRY
977:     ENDPROC
978: 
979:     *--------------------------------------------------------------------------
980:     * Destroy - Libera BO de relatorio
981:     *--------------------------------------------------------------------------
982:     PROCEDURE Destroy()
983:         IF USED("CrTmpTpGop")
984:             USE IN CrTmpTpGop
985:         ENDIF
986:         IF USED("TmpTpGop")
987:             USE IN TmpTpGop
988:         ENDIF
989:         IF VARTYPE(THIS.this_oRelatorio) = "O"
990:             THIS.this_oRelatorio = .NULL.
991:         ENDIF
992:         DODEFAULT()
993:     ENDPROC
994: 
995: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigRePhiBO.prg):
*==============================================================================
* SIGREPHIBO.PRG
* Business Object do Relatorio de Historico da O.P. (Analise de OP)
* Form original: SIGREPHI.SCX (frmrelatorio)
*
* Herda de RelatorioBase (formulario de RELATORIO, sem CRUD)
*==============================================================================

DEFINE CLASS SigRePhiBO AS RelatorioBase

    *-- Filtros do relatorio (espelham os controles do form SIGREPHI)
    this_nOp        = 0     && Numero da O.P. - SIGREPHI.Get_Op.Value
    this_cTpGOp     = ""    && Codigo do Tipo de Geracao de O.P. - SIGREPHI.Get_TpGOp.Value (FK SigInTgo.Codigos)

    *-- Informacoes derivadas, usadas para montar o cabecalho do relatorio
    this_nOpMae     = 0     && SigOpPic.NopMaes da O.P. informada (preenchido em PrepararDados)
    this_cTitulo    = ""    && Titulo do relatorio ("Historico da O.P. no <nop>" [+ " - Op Mae:<nopmae>"])
    this_cEmpresa   = ""    && Nome/razao social exibido no cabecalho (_Screen.Caption no legado)

    *-- Cursores consumidos pelo SigRePhi.frx (nomes EXATOS do legado - nao renomear)
    this_cCursorDados       = "Temp_HisOp"   && Detalhe: movimentos/apontamentos da O.P.
    this_cCursorCabecalho   = "csCabecalho"  && Cabecalho: empresa + titulo
    this_cArquivoRelatorio  = "SigRePhi"     && Nome-base do FRX (sem path, sem extensao)

    *--------------------------------------------------------------------------
    * Init - Construtor do BO de Relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera os cursores intermediarios abertos por PrepararDados
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        LOCAL loc_aCursores, loc_nI
        loc_aCursores = THIS.this_cCursorDados + "," + THIS.this_cCursorCabecalho + ",Temp_Opi,tmpJrn,tmpFer"
        FOR loc_nI = 1 TO GETWORDCOUNT(loc_aCursores, ",")
            IF !EMPTY(GETWORDNUM(loc_aCursores, loc_nI, ",")) AND USED(GETWORDNUM(loc_aCursores, loc_nI, ","))
                USE IN (GETWORDNUM(loc_aCursores, loc_nI, ","))
            ENDIF
        ENDFOR
        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * ConverterSegundosEmHoras - Transcricao de fStoH() do legado: converte
    * segundos (resultado de subtracao entre DATETIME, usado para acumular
    * totHora no calculo de jornada) para o formato "HH:MM" exibido no FRX
    * (campo Duracaos, char(20)). fStoH nao veio no acervo (regra #13 -
    * helper global ausente): e' formatacao pura, sem ambiguidade de regra
    * de negocio, por isso foi reimplementada aqui (nao e' calculo de
    * imposto/valor - regra #27 nao se aplica).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ConverterSegundosEmHoras(par_nSegundos)
        LOCAL loc_nSeg, loc_cSinal, loc_nHoras, loc_nMinutos

        loc_nSeg   = NVL(par_nSegundos, 0)
        loc_cSinal = IIF(loc_nSeg < 0, "-", "")
        loc_nSeg   = ABS(loc_nSeg)

        loc_nHoras   = INT(loc_nSeg / 3600)
        loc_nMinutos = INT((loc_nSeg - (loc_nHoras * 3600)) / 60)

        RETURN loc_cSinal + PADL(TRANSFORM(loc_nHoras), 2, "0") + ":" + PADL(TRANSFORM(loc_nMinutos), 2, "0")
    ENDFUNC

    *--------------------------------------------------------------------------
    * PrepararDados - Transcricao de "processamento" (dump, linha 203-494),
    * sem o bloco final de REPORT FORM (que fica em ExecutarSaida/Visualizar/
    * Imprimir/ImprimirSemDialogo). Monta:
    *   - csCabecalho: empresa + titulo dinamico (regra #53/Erro64 - o FRX
    *     referencia CsCabecalho.cb_titulo e precisa deste cursor existir)
    *   - Temp_HisOp: detalhe (movimentos/apontamentos da O.P., SigPdMvf +
    *     joins com SigCdPro/SigCdCli/SigCdNec)
    *   - Temp_Opi: O.P. mae + tipo de geracao, usado so' para o filtro de
    *     acesso por tipo e para o titulo do cabecalho
    *   - tmpJrn/tmpFer: jornada de trabalho e feriados, usados no SCAN que
    *     calcula a duracao (Duracaos) de cada apontamento
    * A formula de calculo de totHora (jornada x feriado x hora de inicio/
    * fim) e' TRANSCRITA literalmente do legado - regra #17: formula de
    * calculo do legado nunca se reescreve.
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_lErro, loc_cSQL, loc_nResultado, loc_cEmpresa, loc_cTitulo
        LOCAL loc_nOp, loc_cTpGOp, loc_oErro
        LOCAL loc_dMes, loc_cAno, loc_cRefers, loc_nTotHora, loc_nDifDia
        LOCAL loc_dHoje, loc_cCargos, loc_cIclis, loc_nI, loc_dFeriado
        LOCAL loc_dHora01, loc_dHora02, loc_dHora03, loc_dHora04, loc_lCalc
        LOCAL loc_dDatai, loc_nOpMae

        loc_lSucesso = .F.
        loc_lErro    = .F.

        TRY
            loc_nOp    = THIS.this_nOp
            loc_cTpGOp = ALLTRIM(THIS.this_cTpGOp)

            *-- Cabecalho (csCabecalho) - empresa + titulo dinamico (o FRX exige este cursor)
            loc_cEmpresa = ALLTRIM(go_4c_Sistema.cEmpresa)
            loc_cTitulo  = "Hist" + CHR(243) + "rico da O.P. n" + CHR(186) + " " + ALLTRIM(STR(loc_nOp))

            IF USED(THIS.this_cCursorCabecalho)
                USE IN (THIS.this_cCursorCabecalho)
            ENDIF
            CREATE CURSOR (THIS.this_cCursorCabecalho) (cb_empresa C(80), cb_titulo C(80))
            INSERT INTO (THIS.this_cCursorCabecalho) (cb_empresa, cb_titulo) VALUES (loc_cEmpresa, loc_cTitulo)

            *-- Detalhe: movimentos/apontamentos da O.P.
            loc_cSQL = "SELECT a.Datas, a.Nops, a.Dopps, a.Numps, a.Grupods, a.Contads, a.CodPds," + ;
                       " a.Pesos, a.Qtds, b.DPros as DesPds, c.Rclis, c.cCargs, a.cIdChaves, d.Obss," + ;
                       " d.datars, SPACE(20) as Duracaos" + ;
                       " FROM SigPdMvf a LEFT JOIN SigCdPro b ON a.codpds = b.Cpros" + ;
                       " LEFT JOIN SigCdCli c ON a.ContaDs = c.Iclis" + ;
                       " LEFT JOIN SigCdNec d ON a.empDnPs = d.EmpDnPs" + ;
                       " WHERE a.Nops = " + FormatarNumeroSQL(loc_nOp, 0) + ;
                       " ORDER BY a.cIdChaves"

            IF USED(THIS.this_cCursorDados)
                USE IN (THIS.this_cCursorDados)
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorDados)
            IF loc_nResultado < 1
                THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (Temp_HisOp)" + CHR(13) + CapturarErroSQL()
                loc_lErro = .T.
            ENDIF

            *-- O.P. mae + tipo de geracao (filtro de acesso + titulo do cabecalho)
            IF !loc_lErro
                loc_cSQL = "SELECT NopMaes, CodTgOps FROM SigOpPic WHERE Nops = " + FormatarNumeroSQL(loc_nOp, 0)
                IF USED("Temp_Opi")
                    USE IN Temp_Opi
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "Temp_Opi")
                IF loc_nResultado < 1
                    THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (Temp_Opi)" + CHR(13) + CapturarErroSQL()
                    loc_lErro = .T.
                ENDIF
            ENDIF

            *** Checa acesso do usuario ao Tipo de Geracao de O.P. informado no filtro
            IF !loc_lErro
                IF !EMPTY(loc_cTpGOp) AND USED("Temp_Opi") AND !EOF("Temp_Opi") ;
                        AND ALLTRIM(NVL(Temp_Opi.CodTgOps, "")) <> loc_cTpGOp
                    SELECT (THIS.this_cCursorDados)
                    ZAP
                ENDIF
            ENDIF

            *-- 1.1 - Cursor com os horarios de jornada cadastrados (dias da semana em colunas)
            IF !loc_lErro
                loc_cSQL = "SELECT *," + ;
                           " CASE WHEN SUBSTRING(dias,1,1)='X' THEN 1 ELSE 0 END AS dom," + ;
                           " CASE WHEN SUBSTRING(dias,2,1)='X' THEN 1 ELSE 0 END AS seg," + ;
                           " CASE WHEN SUBSTRING(dias,3,1)='X' THEN 1 ELSE 0 END AS ter," + ;
                           " CASE WHEN SUBSTRING(dias,4,1)='X' THEN 1 ELSE 0 END AS qua," + ;
                           " CASE WHEN SUBSTRING(dias,5,1)='X' THEN 1 ELSE 0 END AS qui," + ;
                           " CASE WHEN SUBSTRING(dias,6,1)='X' THEN 1 ELSE 0 END AS sex," + ;
                           " CASE WHEN SUBSTRING(dias,7,1)='X' THEN 1 ELSE 0 END AS sab," + ;
                           " CASE WHEN cargos='' THEN '1' ELSE cargos END AS cargs" + ;
                           " FROM SigCdJrn"
                IF USED("tmpJrn")
                    USE IN tmpJrn
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "tmpJrn")
                IF loc_nResultado < 1
                    THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (tmpJrn)" + CHR(13) + CapturarErroSQL()
                    loc_lErro = .T.
                ELSE
                    SELECT tmpJrn
                    INDEX ON iclis + refers + cargos TAG iclis
                    INDEX ON cargs + refers + iclis TAG cargos
                ENDIF
            ENDIF

            *-- 1.2 - Cursor com os feriados cadastrados
            IF !loc_lErro
                loc_cSQL = "SELECT * FROM SigCdFer"
                IF USED("tmpFer")
                    USE IN tmpFer
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "tmpFer")
                IF loc_nResultado < 1
                    THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (tmpFer)" + CHR(13) + CapturarErroSQL()
                    loc_lErro = .T.
                ELSE
                    SELECT tmpFer
                    INDEX ON datas TAG dtferia
                ENDIF
            ENDIF

            *-- Calcula a duracao (Hs:Mm) de cada apontamento, com base na jornada/feriados
            IF !loc_lErro
            SELECT (THIS.this_cCursorDados)
            GO TOP
            loc_dDatai = NVL(datars, DATE())
            loc_nOpMae = Temp_Opi.NopMaes

            SCAN
                loc_dMes    = STRTRAN(STR(MONTH(loc_dDatai), 2), " ", "0")
                loc_cAno    = STR(YEAR(loc_dDatai), 4)
                loc_cRefers = loc_cAno + loc_dMes

                loc_nTotHora = 0
                loc_nDifDia  = IIF((TTOD(datars) - ConverterParaData(loc_dDatai)) = 0, 1, TTOD(datars) - ConverterParaData(loc_dDatai))
                loc_dHoje    = ConverterParaData(loc_dDatai)

                *-- 2 - Verifica se o funcionario possui Jornada de Trabalho cadastrada
                loc_cCargos = " "
                IF SEEK(contads + loc_cRefers + loc_cCargos, "tmpJrn", "iclis")
                    FOR loc_nI = 1 TO loc_nDifDia
                        loc_dFeriado = DTOT(loc_dHoje)
                        IF !SEEK(loc_dFeriado, "tmpFer", "dtFeria")
                            DO CASE
                                CASE UPPER(CDOW(loc_dHoje)) = "SATURDAY"
                                    loc_lCalc = IIF(tmpJrn.sab = 1, .T., .F.)
                                CASE UPPER(CDOW(loc_dHoje)) = "SUNDAY"
                                    loc_lCalc = IIF(tmpJrn.dom = 1, .T., .F.)
                                CASE UPPER(CDOW(loc_dHoje)) = "MONDAY"
                                    loc_lCalc = IIF(tmpJrn.seg = 1, .T., .F.)
                                CASE UPPER(CDOW(loc_dHoje)) = "TUESDAY"
                                    loc_lCalc = IIF(tmpJrn.ter = 1, .T., .F.)
                                CASE UPPER(CDOW(loc_dHoje)) = "WEDNESDAY"
                                    loc_lCalc = IIF(tmpJrn.qua = 1, .T., .F.)
                                CASE UPPER(CDOW(loc_dHoje)) = "THURSDAY"
                                    loc_lCalc = IIF(tmpJrn.qui = 1, .T., .F.)
                                CASE UPPER(CDOW(loc_dHoje)) = "FRIDAY"
                                    loc_lCalc = IIF(tmpJrn.sex = 1, .T., .F.)
                            ENDCASE
                            IF loc_lCalc
                                *-- 2.1 - Converte os horarios cadastrados para uso nos calculos
                                loc_dHora01 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora01)
                                loc_dHora02 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora02)
                                loc_dHora03 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora03)
                                loc_dHora04 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora04)

                                *-- 2.2 - Verifica se a OP foi iniciada e terminada ou nao no mesmo dia
                                IF loc_nDifDia = 1
                                    DO CASE
                                        CASE (loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02) AND datars <= loc_dHora02
                                            loc_nTotHora = loc_nTotHora + (datars - loc_dDatai)
                                        CASE (loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02) AND datars >= loc_dHora03
                                            loc_nTotHora = loc_nTotHora + (loc_dHora02 - loc_dDatai) + (datars - loc_dHora03)
                                        CASE (loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02) AND datars >= loc_dHora04
                                            loc_nTotHora = loc_nTotHora + (loc_dHora02 - loc_dHora01) + (loc_dHora04 - loc_dHora03)
                                        CASE (loc_dDatai >= loc_dHora03 AND loc_dDatai <= loc_dHora04) AND datars <= loc_dHora04
                                            loc_nTotHora = loc_nTotHora + (datars - loc_dDatai)
                                        OTHERWISE
                                            loc_nTotHora = 0
                                    ENDCASE
                                ELSE
                                    *-- 2.3 - Verifica o horario de inicio da OP
                                    IF loc_nI = 1
                                        DO CASE
                                            CASE loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02
                                                loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dDatai) + (loc_dHora04 - loc_dHora03))
                                            CASE loc_dDatai >= loc_dHora03 AND loc_dDatai < loc_dHora04
                                                loc_nTotHora = loc_nTotHora + (loc_dHora04 - loc_dDatai)
                                        ENDCASE
                                    ENDIF
                                    *-- 2.4 - Verifica o horario do fim da OP
                                    IF loc_nI = loc_nDifDia
                                        DO CASE
                                            CASE datars <= loc_dHora02 AND datars >= loc_dHora01
                                                loc_nTotHora = loc_nTotHora + (datars - loc_dHora01)
                                            CASE datars <= loc_dHora04 AND datars >= loc_dHora03
                                                loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dHora01) + (datars - loc_dHora03))
                                            CASE datars > loc_dHora04
                                                loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dHora01) + (loc_dHora04 - loc_dHora03))
                                        ENDCASE
                                    ELSE
                                        loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dHora01) + (loc_dHora04 - loc_dHora03))
                                    ENDIF
                                ENDIF
                            ENDIF
                            loc_dHoje = loc_dHoje + 1
                        ENDIF
                    ENDFOR
                ELSE
                    *-- 3 - Caso nao tenha cadastro por Funcionario, procurar por Cargo
                    loc_cIclis = " "
                    IF SEEK(loc_cCargos + loc_cRefers + loc_cIclis, "tmpJrn", "cargos")
                        FOR loc_nI = 1 TO loc_nDifDia
                            loc_dFeriado = DTOT(loc_dHoje)
                            IF !SEEK(loc_dFeriado, "tmpFer", "dtFeria")
                                DO CASE
                                    CASE UPPER(CDOW(loc_dHoje)) = "SATURDAY"
                                        loc_lCalc = IIF(tmpJrn.sab = 1, .T., .F.)
                                    CASE UPPER(CDOW(loc_dHoje)) = "SUNDAY"
                                        loc_lCalc = IIF(tmpJrn.dom = 1, .T., .F.)
                                    CASE UPPER(CDOW(loc_dHoje)) = "MONDAY"
                                        loc_lCalc = IIF(tmpJrn.seg = 1, .T., .F.)
                                    CASE UPPER(CDOW(loc_dHoje)) = "TUESDAY"
                                        loc_lCalc = IIF(tmpJrn.ter = 1, .T., .F.)
                                    CASE UPPER(CDOW(loc_dHoje)) = "WEDNESDAY"
                                        loc_lCalc = IIF(tmpJrn.qua = 1, .T., .F.)
                                    CASE UPPER(CDOW(loc_dHoje)) = "THURSDAY"
                                        loc_lCalc = IIF(tmpJrn.qui = 1, .T., .F.)
                                    CASE UPPER(CDOW(loc_dHoje)) = "FRIDAY"
                                        loc_lCalc = IIF(tmpJrn.sex = 1, .T., .F.)
                                ENDCASE
                                IF loc_lCalc
                                    *-- 3.1 - Converte os horarios cadastrados para uso nos calculos
                                    loc_dHora01 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora01)
                                    loc_dHora02 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora02)
                                    loc_dHora03 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora03)
                                    loc_dHora04 = CTOT(DTOC(loc_dHoje) + " " + tmpJrn.Hora04)

                                    *-- 3.2 - Verifica se a OP foi iniciada e terminada ou nao no mesmo dia
                                    IF loc_nDifDia = 1
                                        DO CASE
                                            CASE (loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02) AND datars <= loc_dHora02
                                                loc_nTotHora = loc_nTotHora + (datars - loc_dDatai)
                                            CASE (loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02) AND datars >= loc_dHora03
                                                loc_nTotHora = loc_nTotHora + (loc_dHora02 - loc_dDatai) + (datars - loc_dHora03)
                                            CASE (loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02) AND datars >= loc_dHora04
                                                loc_nTotHora = loc_nTotHora + (loc_dHora02 - loc_dHora01) + (loc_dHora04 - loc_dHora03)
                                            CASE (loc_dDatai >= loc_dHora03 AND loc_dDatai <= loc_dHora04) AND datars <= loc_dHora04
                                                loc_nTotHora = loc_nTotHora + (datars - loc_dDatai)
                                            OTHERWISE
                                                loc_nTotHora = 0
                                        ENDCASE
                                    ELSE
                                        *-- 3.3 - Verifica o horario de inicio da OP
                                        IF loc_nI = 1
                                            DO CASE
                                                CASE loc_dDatai > loc_dHora01 AND loc_dDatai <= loc_dHora02
                                                    loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dDatai) + (loc_dHora04 - loc_dHora03))
                                                CASE loc_dDatai >= loc_dHora03 AND loc_dDatai < loc_dHora04
                                                    loc_nTotHora = loc_nTotHora + (loc_dHora04 - loc_dDatai)
                                            ENDCASE
                                        ENDIF
                                        *-- 3.4 - Verifica o horario do fim da OP
                                        IF loc_nI = loc_nDifDia
                                            DO CASE
                                                CASE datars <= loc_dHora02 AND datars >= loc_dHora01
                                                    loc_nTotHora = loc_nTotHora + (datars - loc_dHora01)
                                                CASE datars <= loc_dHora04 AND datars >= loc_dHora03
                                                    loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dHora01) + (datars - loc_dHora03))
                                                CASE datars > loc_dHora04
                                                    loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dHora01) + (loc_dHora04 - loc_dHora03))
                                            ENDCASE
                                        ELSE
                                            loc_nTotHora = loc_nTotHora + ((loc_dHora02 - loc_dHora01) + (loc_dHora04 - loc_dHora03))
                                        ENDIF
                                    ENDIF
                                ENDIF
                                loc_dHoje = loc_dHoje + 1
                            ENDIF
                        ENDFOR
                    ENDIF
                ENDIF

                REPLACE Duracaos WITH THIS.ConverterSegundosEmHoras(loc_nTotHora)
                REPLACE Obss     WITH NVL(obss, "")
                loc_dDatai = datars
            ENDSCAN

            IF loc_nOpMae > 0
                loc_cTitulo = "Hist" + CHR(243) + "rico da O.P. n" + CHR(186) + " " + ALLTRIM(STR(loc_nOp)) + ;
                              " - Op M" + CHR(227) + "e:" + ALLTRIM(STR(loc_nOpMae))
                REPLACE cb_titulo WITH loc_cTitulo IN (THIS.this_cCursorCabecalho)
            ENDIF

            THIS.this_nOpMae   = loc_nOpMae
            THIS.this_cTitulo  = loc_cTitulo
            THIS.this_cEmpresa = loc_cEmpresa

            SELECT (THIS.this_cCursorDados)
            GO TOP
            ENDIF

            loc_lSucesso = !loc_lErro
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
    * ExecutarSaida - Funil unico das tres saidas (PREVIEW / PRINTER_PROMPT /
    * PRINTER). Reproduz a guarda do legado "If Eof('Temp_HisOp') / MsgBox
    * 'A Op Nao Foi Encontrada' / Else / Report Form Preview" (dump, linha
    * 486-492) - sem ela o preview abriria em branco e a impressora cuspiria
    * pagina vazia, sem aviso nenhum.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ExecutarSaida(par_cModo)
        LOCAL loc_lSucesso, loc_cFRX

        loc_lSucesso = .F.

        IF THIS.PrepararDados()
            IF !USED(THIS.this_cCursorDados) OR EOF(THIS.this_cCursorDados)
                MsgAviso("A Op N" + CHR(227) + "o Foi Encontrada!!!", "Aviso")
            ELSE
                loc_cFRX = FULLPATH(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio + ".frx")

                IF !FILE(loc_cFRX)
                    THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + ;
                        "o encontrado: " + loc_cFRX
                ELSE
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_lSucesso = THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Transcricao de "visualizacao" (dump, linha 183-189)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        RETURN THIS.ExecutarSaida("PREVIEW")
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Transcricao de "impressao" (dump, linha 550-555): imprime
    * com a caixa de dialogo de selecao de impressora.
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        RETURN THIS.ExecutarSaida("PRINTER_PROMPT")
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirSemDialogo - Transcricao de "documento" (dump, linha 558-562):
    * imprime direto na impressora padrao, sem dialogo.
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirSemDialogo()
        RETURN THIS.ExecutarSaida("PRINTER")
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio para arquivo ASCII (Excel)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND !EOF(THIS.this_cCursorDados)
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "sigrephi_" + ;
                                   STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO FILE (loc_cArquivo) NOCONSOLE ASCII
                    IF FILE(loc_cArquivo)
                        MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                    ENDIF
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "A Op N" + CHR(227) + "o Foi Encontrada!!!"
                    MsgAviso(THIS.this_cMensagemErro, "Aviso")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

