# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (4)
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarTpGOp' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarTpGOpValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSigRePhi.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (978 linhas total):

*-- Linhas 6 a 219:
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
102:     *--------------------------------------------------------------------------
103:     * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
104:     *--------------------------------------------------------------------------
105:     PROCEDURE Init()
106:         RETURN DODEFAULT()
107:     ENDPROC
108: 
109:     *--------------------------------------------------------------------------
110:     * InicializarForm - Cria estrutura base do formulario de relatorio
111:     *   1. Define Caption / Picture (fundo)
112:     *   2. Cria SigRePhiBO
113:     *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
114:     *--------------------------------------------------------------------------
115:     PROTECTED PROCEDURE InicializarForm()
116:         LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
117:         loc_lSucesso   = .F.
118:         loc_lContinuar = .T.
119:         TRY
120:             THIS.Caption = "An" + CHR(225) + "lise de OP"
121: 
122:             IF TYPE("gc_4c_CaminhoIcones") = "U"
123:                 gc_4c_CaminhoIcones = ""
124:             ENDIF
125:             THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
126: 
127:             *-- Instanciar BO de relatorio
128:             THIS.this_oRelatorio = CREATEOBJECT("SigRePhiBO")
129:             IF VARTYPE(THIS.this_oRelatorio) != "O"
130:                 MsgErro("Erro ao criar SigRePhiBO" + CHR(13) + ;
131:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
132:                 loc_lContinuar = .F.
133:             ENDIF
134: 
135:             IF loc_lContinuar
136:                 *-- Cabecalho escuro com titulo (equivalente a cntSombra)
137:                 THIS.ConfigurarCabecalho()
138: 
139:                 *-- Botoes do relatorio (Visualizar / Imprimir / Excel / Encerrar)
140:                 THIS.ConfigurarBotoes()
141: 
142:                 *-- BINDEVENT dos 4 botoes do cmg_4c_Botoes aos handlers (Fase 7/8)
143:                 THIS.ConfigurarEventosBotoes()
144: 
145:                 *-- PageFrame com pagina de filtros
146:                 THIS.ConfigurarPageFrame()
147: 
148:                 *-- Controles de filtro na pagina unica (equivalente ao CRUD Page1)
149:                 *-- 1o bloco: O.P. / 2o bloco: Tipo de O.P. (ambos na Page1,
150:                 *-- pois o form REPORT tem pagina unica)
151:                 THIS.ConfigurarPaginaLista()
152:                 THIS.ConfigurarPaginaDados()
153: 
154:                 *-- Cursor CrTmpTpGop (tipos de O.P. acessiveis ao usuario) +
155:                 *-- lookup F4/DblClick/LostFocus do filtro Tipo de O.P.
156:                 THIS.CarregarTiposGeracaoOP()
157:                 THIS.ConfigurarLookups()
158: 
159:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
160:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
161: 
162:                 THIS.Visible = .T.
163:                 loc_lSucesso = .T.
164:             ENDIF
165:         CATCH TO loc_oErro
166:             THIS.this_cMensagemErro = loc_oErro.Message
167:             MsgErro(loc_oErro.Message + CHR(13) + ;
168:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
169:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
170:         ENDTRY
171:         RETURN loc_lSucesso
172:     ENDPROC
173: 
174:     *--------------------------------------------------------------------------
175:     * ConfigurarCabecalho - Container escuro superior com titulo do relatorio
176:     *   Equivalente ao cntSombra do frmrelatorio legado.
177:     *   Largura = Width do form (cobre toda a faixa superior).
178:     *--------------------------------------------------------------------------
179:     PROTECTED PROCEDURE ConfigurarCabecalho()
180:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
181:         WITH THIS.cnt_4c_Cabecalho
182:             .Top         = 0
183:             .Left        = 0
184:             .Width       = THIS.Width
185:             .Height      = 80
186:             .BackStyle   = 1
187:             .BackColor   = RGB(100, 100, 100)
188:             .BorderWidth = 0
189:             .Visible     = .T.
190: 
191:             *-- Sombra deslocada 2px para efeito 3D do texto branco
192:             .AddObject("lbl_4c_Sombra", "Label")
193:             WITH .lbl_4c_Sombra
194:                 .Top       = 22
195:                 .Left      = 22
196:                 .Width     = THIS.Width
197:                 .Height    = 30
198:                 .Caption   = "An" + CHR(225) + "lise de OP"
199:                 .FontName  = "Tahoma"
200:                 .FontSize  = 14
201:                 .FontBold  = .T.
202:                 .ForeColor = RGB(0, 0, 0)
203:                 .BackStyle = 0
204:                 .Visible   = .T.
205:             ENDWITH
206: 
207:             *-- Titulo em branco (sobre a sombra)
208:             .AddObject("lbl_4c_Titulo", "Label")
209:             WITH .lbl_4c_Titulo
210:                 .Top       = 20
211:                 .Left      = 20
212:                 .Width     = THIS.Width
213:                 .Height    = 30
214:                 .Caption   = "An" + CHR(225) + "lise de OP"
215:                 .FontName  = "Tahoma"
216:                 .FontSize  = 14
217:                 .FontBold  = .T.
218:                 .ForeColor = RGB(255, 255, 255)
219:                 .BackStyle = 0

*-- Linhas 228 a 271:
228:     *   Botoes: Visualizar(5), Imprimir(71), Arquivos Email(137), Encerrar(203)
229:     *   Eventos Click vinculados em ConfigurarEventosBotoes (Fase 7/8).
230:     *--------------------------------------------------------------------------
231:     PROTECTED PROCEDURE ConfigurarBotoes()
232:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
233:         WITH THIS.cmg_4c_Botoes
234:             .Top           = 0
235:             .Left          = 529
236:             .Width         = 273
237:             .Height        = 80
238:             .ButtonCount   = 4
239:             .BackStyle     = 0
240:             .BorderStyle   = 0
241:             .BorderColor   = RGB(136, 189, 188)
242:             .SpecialEffect = 1
243:             .Themes        = .F.
244:             .Visible       = .T.
245: 
246:             *-- Visualizar (preview em tela)
247:             WITH .Buttons(1)
248:                 .Top             = 5
249:                 .Left            = 5
250:                 .Width           = 65
251:                 .Height          = 70
252:                 .Caption         = "Visualizar"
253:                 .FontName        = "Comic Sans MS"
254:                 .FontSize        = 8
255:                 .FontBold        = .T.
256:                 .FontItalic      = .T.
257:                 .BackColor       = RGB(255, 255, 255)
258:                 .ForeColor       = RGB(90, 90, 90)
259:                 .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
260:                 .PicturePosition = 13
261:                 .SpecialEffect   = 0
262:                 .MousePointer    = 15
263:                 .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
264:                 .Themes          = .F.
265:                 .Visible         = .T.
266:             ENDWITH
267: 
268:             *-- Imprimir (impressora com dialogo)
269:             WITH .Buttons(2)
270:                 .Top             = 5
271:                 .Left            = 71

*-- Linhas 341 a 433:
341:     *   (Fase 7/8). Um Click por botao eh o padrao do projeto para
342:     *   CommandGroup de relatorio (Formsigrepca/Formsigremre/FormSigReLcq).
343:     *--------------------------------------------------------------------------
344:     PROTECTED PROCEDURE ConfigurarEventosBotoes()
345:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
346:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
347:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
348:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
349:     ENDPROC
350: 
351:     *--------------------------------------------------------------------------
352:     * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
353:     *   Form REPORT FLAT: controles de filtro sao adicionados em Page1
354:     *   na Fase 4/8. Posicionado logo abaixo do cabecalho.
355:     *--------------------------------------------------------------------------
356:     PROTECTED PROCEDURE ConfigurarPageFrame()
357:         LOCAL loc_oPgf
358: 
359:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
360:         loc_oPgf = THIS.pgf_4c_Paginas
361: 
362:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
363:         loc_oPgf.PageCount = 1
364: 
365:         loc_oPgf.Top    = 85
366:         loc_oPgf.Left   = -1
367:         loc_oPgf.Width  = THIS.Width + 2
368:         loc_oPgf.Height = THIS.Height - 85
369:         loc_oPgf.Tabs   = .F.
370: 
371:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
372:         loc_oPgf.Page1.Caption   = "Filtros"
373:         loc_oPgf.Page1.FontName  = "Tahoma"
374:         loc_oPgf.Page1.FontSize  = 8
375:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
376:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
377:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)
378: 
379:         loc_oPgf.Visible    = .T.
380:         loc_oPgf.ActivePage = 1
381:     ENDPROC
382: 
383:     *--------------------------------------------------------------------------
384:     * ConfigurarPaginaLista - Controles de filtro do SIGREPHI na pagina unica
385:     *   (equivalente da fase CRUD "Grid + Botoes" para forms REPORT: aqui nao
386:     *   ha grid nem botoes de Incluir/Alterar/Excluir, apenas os filtros).
387:     *   Posicoes = Top absoluto do legado - PageFrame.Top (85), conforme
388:     *   layout.json (lbl_operacao Top=94->9 / Get_Op Top=90->5).
389:     *   O 2o bloco de filtros (Tipo de O.P.) fica em ConfigurarPaginaDados
390:     *   (Fase 5/8) e o lookup de Get_TpGOp (fwbuscasel sobre CrTmpTpGop) na
391:     *   Fase 6/8.
392:     *--------------------------------------------------------------------------
393:     PROTECTED PROCEDURE ConfigurarPaginaLista()
394:         LOCAL loc_oPag
395:         loc_oPag = THIS.pgf_4c_Paginas.Page1
396: 
397:         *-- Label "O.P. :" (SIGREPHI.lbl_operacao, classe "say" do Framework)
398:         *-- Dump declara AutoSize=.T. -> vira .AutoSize = .F. + Width/Height
399:         *-- explicitos (regra #23: AutoSize eh no-op em Label por AddObject).
400:         *-- Height nao esta no dump: eh o 15 da classe "say".
401:         loc_oPag.AddObject("lbl_4c_Lbl_operacao", "Label")
402:         WITH loc_oPag.lbl_4c_Lbl_operacao
403:             .Top       = 9
404:             .Left      = 338
405:             .Width     = 31
406:             .Height    = 15
407:             .Caption   = "O.P. :"
408:             .FontName  = "Tahoma"
409:             .FontSize  = 8
410:             .ForeColor = RGB(90, 90, 90)
411:             .BackStyle = 0
412:             .Alignment = 0
413:             .AutoSize  = .F.
414:             .Visible   = .T.
415:         ENDWITH
416: 
417:         *-- TextBox numero da O.P. (SIGREPHI.Get_Op, classe "fwget")
418:         *-- -> SigRePhiBO.this_nOp (numeric; .Value = 0 como no dump).
419:         *-- Alignment/Format/SpecialEffect vem do dump; Themes e os
420:         *-- DisabledBackColor/DisabledForeColor vem da classe fwget.
421:         *-- InputMask = "" do dump eh override VAZIO: nao transcrito (regra #49).
422:         loc_oPag.AddObject("txt_4c_Op", "TextBox")
423:         WITH loc_oPag.txt_4c_Op
424:             .Top               = 5
425:             .Left              = 372
426:             .Width             = 80
427:             .Height            = 23
428:             .Value             = 0
429:             .Alignment         = 3
430:             .Format            = "K"
431:             .SpecialEffect     = 1
432:             .FontName          = "Tahoma"
433:             .FontSize          = 8

*-- Linhas 458 a 501:
458:     *   O lookup (fwbuscasel sobre CrTmpTpGop) e o When do legado
459:     *   (Return Reccount('CrTmpTpGop') > 1) entram na Fase 6/8.
460:     *--------------------------------------------------------------------------
461:     PROTECTED PROCEDURE ConfigurarPaginaDados()
462:         LOCAL loc_oPag
463:         loc_oPag = THIS.pgf_4c_Paginas.Page1
464: 
465:         *-- Label "Tipo de O.P.:" (SIGREPHI.Label5, classe "label" PURA)
466:         *-- Dump declara AutoSize=.T. + Width=66 + Height=15 -> AutoSize=.F.
467:         *-- com os dois valores transcritos (regra #23).
468:         loc_oPag.AddObject("lbl_4c_Label5", "Label")
469:         WITH loc_oPag.lbl_4c_Label5
470:             .Top       = 35
471:             .Left      = 303
472:             .Width     = 66
473:             .Height    = 15
474:             .Caption   = "Tipo de O.P.:"
475:             .FontName  = "Tahoma"
476:             .FontSize  = 8
477:             .ForeColor = RGB(90, 90, 90)
478:             .BackStyle = 0
479:             .Alignment = 0
480:             .AutoSize  = .F.
481:             .Visible   = .T.
482:         ENDWITH
483: 
484:         *-- TextBox tipo de geracao de O.P. (SIGREPHI.Get_TpGOp)
485:         *-- -> SigRePhiBO.this_cTpGOp (char; FK SigInTgo.codigos char(10)).
486:         *-- MaxLength = 10 vem do dump E bate com a largura da coluna no
487:         *-- schema (regra #19: MaxLength eh caractere, nunca o Width em pixel).
488:         *-- Margin/SpecialEffect vem do dump (regra #54: caixa pequena leva
489:         *-- Margin + SpecialEffect junto com o Height, senao o texto corta).
490:         *-- Classe eh "textbox" PURA, nao fwget: NAO leva Format nem Themes.
491:         *-- ControlSource = "" do dump eh override VAZIO: nao transcrito.
492:         loc_oPag.AddObject("txt_4c_TpGOp", "TextBox")
493:         WITH loc_oPag.txt_4c_TpGOp
494:             .Top           = 31
495:             .Left          = 372
496:             .Width         = 80
497:             .Height        = 23
498:             .Value         = ""
499:             .MaxLength     = 10
500:             .Margin        = 2
501:             .SpecialEffect = 1

*-- Linhas 520 a 563:
520:     *   dispara excecao dentro do TRY local, que so' loga e segue (nao quebra
521:     *   o Init), mas evitar a tentativa e' mais limpo e mais rapido no harness.
522:     *--------------------------------------------------------------------------
523:     PROTECTED PROCEDURE CarregarTiposGeracaoOP()
524:         LOCAL loc_lPular, loc_cSQL, loc_nResultado, loc_oErro
525: 
526:         loc_lPular = (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
527:                      (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)
528: 
529:         IF !loc_lPular
530:             TRY
531:                 IF USED("TmpTpGop")
532:                     USE IN TmpTpGop
533:                 ENDIF
534: 
535:                 loc_cSQL = "SELECT 0 AS Acesso, * FROM SigInTgo"
536:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "TmpTpGop")
537: 
538:                 IF loc_nResultado < 1
539:                     MsgErro("Favor Reinicializar o Processo!!!" + CHR(13) + CapturarErroSQL(), ;
540:                         "Falha na Conex" + CHR(227) + "o (TmpTpGop)")
541:                 ELSE
542:                     SELECT TmpTpGop
543:                     SCAN
544:                         IF fChecaAcesso("SIGPRGLOT", ALLTRIM(TmpTpGop.Codigos))
545:                             REPLACE Acesso WITH 1 IN TmpTpGop
546:                         ENDIF
547:                     ENDSCAN
548: 
549:                     IF USED("CrTmpTpGop")
550:                         USE IN CrTmpTpGop
551:                     ENDIF
552:                     SELECT * FROM TmpTpGop WHERE Acesso = 1 INTO CURSOR CrTmpTpGop READWRITE
553:                     SELECT CrTmpTpGop
554:                     INDEX ON Codigos TAG Codigos
555:                     GO TOP
556: 
557:                     IF RECCOUNT("CrTmpTpGop") = 1
558:                         THIS.pgf_4c_Paginas.Page1.txt_4c_TpGOp.Value = CrTmpTpGop.Codigos
559:                     ENDIF
560:                     THIS.pgf_4c_Paginas.Page1.txt_4c_TpGOp.Enabled = (RECCOUNT("CrTmpTpGop") > 1)
561: 
562:                     IF USED("TmpTpGop")
563:                         USE IN TmpTpGop

*-- Linhas 571 a 978:
571:     ENDPROC
572: 
573:     *--------------------------------------------------------------------------
574:     * ConfigurarLookups - BINDEVENTs de lookup do filtro Tipo de O.P.
575:     *   Lookup em LostFocus (regra #47 - ao sair do campo, igual ao Valid
576:     *   legado), DblClick abre o picker direto (sem precisar sair do campo).
577:     *--------------------------------------------------------------------------
578:     PROTECTED PROCEDURE ConfigurarLookups()
579:         LOCAL loc_oPag
580:         loc_oPag = THIS.pgf_4c_Paginas.Page1
581: 
582:         BINDEVENT(loc_oPag.txt_4c_TpGOp, "LostFocus", THIS, "ValidarTpGOp")
583:         BINDEVENT(loc_oPag.txt_4c_TpGOp, "DblClick", THIS, "TpGOpDblClick")
584:     ENDPROC
585: 
586:     *--------------------------------------------------------------------------
587:     * ValidarTpGOp - Transcricao do Valid legado do Get_TpGOp:
588:     *   If Not Empty(This.Value) And Not Seek(This.Value,'crTmpTpGop','Codigos')
589:     *       abre o picker
590:     *   Sem parametros (BINDEVENT em "LostFocus" nao passa nenhum). PUBLIC
591:     *   porque BINDEVENT exige metodo publico (regra #3).
592:     *--------------------------------------------------------------------------
593:     PROCEDURE ValidarTpGOp()
594:         LOCAL loc_oPag, loc_cValor
595: 
596:         IF THIS.this_lEmLookupTpGOp
597:             RETURN
598:         ENDIF
599: 
600:         loc_oPag   = THIS.pgf_4c_Paginas.Page1
601:         loc_cValor = ALLTRIM(loc_oPag.txt_4c_TpGOp.Value)
602: 
603:         IF !EMPTY(loc_cValor) AND USED("CrTmpTpGop") AND !SEEK(loc_cValor, "CrTmpTpGop", "Codigos")
604:             THIS.AbrirBuscaTpGOp()
605:         ENDIF
606:     ENDPROC
607: 
608:     *--------------------------------------------------------------------------
609:     * TpGOpDblClick - Abre o picker direto no duplo-clique do campo.
610:     *--------------------------------------------------------------------------
611:     PROCEDURE TpGOpDblClick()
612:         THIS.AbrirBuscaTpGOp()
613:     ENDPROC
614: 
615:     *--------------------------------------------------------------------------
616:     * AbrirBuscaTpGOp - Funil unico do picker de Tipo de O.P. (FormBuscaAuxiliar
617:     *   Pattern A - DefinirCursor/Mostrar sobre o cursor LOCAL CrTmpTpGop, ja
618:     *   filtrado por acesso em CarregarTiposGeracaoOP). Guarda de reentrancia
619:     *   this_lEmLookupTpGOp (regra #47): o Show() eh modal e pode redisparar o
620:     *   LostFocus do campo ao fechar.
621:     *   Colunas do browse = mAddColuna do legado: Codigos/Descs.
622:     *--------------------------------------------------------------------------
623:     PROCEDURE AbrirBuscaTpGOp()
624:         LOCAL loc_oPag, loc_oBusca, loc_oErro
625: 
626:         IF THIS.this_lEmLookupTpGOp
627:             RETURN
628:         ENDIF
629:         THIS.this_lEmLookupTpGOp = .T.
630: 
631:         loc_oPag = THIS.pgf_4c_Paginas.Page1
632: 
633:         TRY
634:             IF USED("CrTmpTpGop")
635:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
636:                 loc_oBusca.DefinirCursor("CrTmpTpGop", "Codigos", "Descs", ;
637:                     "Tipos de gera" + CHR(231) + CHR(227) + "o de O.P.")
638:                 IF loc_oBusca.Mostrar()
639:                     loc_oPag.txt_4c_TpGOp.Value = loc_oBusca.cCodigoSelecionado
640:                 ENDIF
641:                 loc_oBusca.Release()
642:             ENDIF
643:         CATCH TO loc_oErro
644:             MsgErro(loc_oErro.Message, "Erro ao abrir busca de Tipo de O.P.")
645:         ENDTRY
646: 
647:         THIS.this_lEmLookupTpGOp = .F.
648:     ENDPROC
649: 
650:     *==========================================================================
651:     * FASE 7/8 - FORM - EVENTOS PRINCIPAIS
652:     *==========================================================================
653: 
654:     *--------------------------------------------------------------------------
655:     * FormParaRelatorio - Copia os filtros da tela para o BO de relatorio.
656:     *   Fonte unica usada pelos tres handlers de saida (Visualizar / Imprimir /
657:     *   Excel), equivalente ao bloco de leitura de controles no inicio do
658:     *   "PROCEDURE processamento" do legado:
659:     *       pNop = ThisForm.Get_Op.Value
660:     *   (lcTpGOp = thisform.get_TpGOp.Value e' lido mas usado so para montar o
661:     *   titulo/filtro de acesso dentro do proprio PrepararDados do BO).
662:     *--------------------------------------------------------------------------
663:     PROTECTED PROCEDURE FormParaRelatorio()
664:         LOCAL loc_oPag
665:         loc_oPag = THIS.pgf_4c_Paginas.Page1
666: 
667:         WITH THIS.this_oRelatorio
668:             .this_nOp    = loc_oPag.txt_4c_Op.Value
669:             .this_cTpGOp = ALLTRIM(loc_oPag.txt_4c_TpGOp.Value)
670:         ENDWITH
671:     ENDPROC
672: 
673:     *--------------------------------------------------------------------------
674:     * BtnVisualizarClick - Transcricao do botao Visualizar (dump "Procedure"
675:     *   linha 1-2: Report Form SigRePhi Preview NoConsole, disparado via
676:     *   SigRePhiBO.Visualizar -> PrepararDados + REPORT FORM PREVIEW).
677:     *--------------------------------------------------------------------------
678:     PROCEDURE BtnVisualizarClick()
679:         LOCAL loc_oErro
680: 
681:         TRY
682:             THIS.FormParaRelatorio()
683: 
684:             IF !THIS.this_oRelatorio.Visualizar()
685:                 IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
686:                     MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Visualizar")
687:                 ENDIF
688:             ENDIF
689:         CATCH TO loc_oErro
690:             MsgErro(loc_oErro.Message + CHR(13) + ;
691:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
692:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Visualizar")
693:         ENDTRY
694:     ENDPROC
695: 
696:     *--------------------------------------------------------------------------
697:     * BtnImprimirClick - Transcricao do botao Imprimir (dump "Procedure" linha
698:     *   1-2: Report Form SigRePhi To Printer Prompt NoConsole, disparado via
699:     *   SigRePhiBO.Imprimir -> PrepararDados + REPORT FORM TO PRINTER PROMPT).
700:     *--------------------------------------------------------------------------
701:     PROCEDURE BtnImprimirClick()
702:         LOCAL loc_oErro
703: 
704:         TRY
705:             THIS.FormParaRelatorio()
706: 
707:             IF !THIS.this_oRelatorio.Imprimir()
708:                 IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
709:                     MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Imprimir")
710:                 ENDIF
711:             ENDIF
712:         CATCH TO loc_oErro
713:             MsgErro(loc_oErro.Message + CHR(13) + ;
714:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
715:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Imprimir")
716:         ENDTRY
717:     ENDPROC
718: 
719:     *--------------------------------------------------------------------------
720:     * BtnExcelClick - Botao 3 do cmg_4c_Botoes (canonico "Arquivos Email" -
721:     *   CLAUDE.md regra REPORT Buttons(3)). O legado SIGREPHI nao tem 4o modo
722:     *   de saida (so Preview/To Printer Prompt/To Printer no dump); o BO
723:     *   expoe GerarExcel() porque RelatorioBase nao fornece o trio
724:     *   Visualizar/Imprimir/GerarExcel (regra #167) e o botao precisa de uma
725:     *   acao. GerarExcel() ja mostra MsgInfo/MsgAviso/MsgErro internamente -
726:     *   nao duplicar mensagem aqui.
727:     *--------------------------------------------------------------------------
728:     PROCEDURE BtnExcelClick()
729:         LOCAL loc_oErro
730: 
731:         TRY
732:             THIS.FormParaRelatorio()
733:             THIS.this_oRelatorio.GerarExcel()
734:         CATCH TO loc_oErro
735:             MsgErro(loc_oErro.Message + CHR(13) + ;
736:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
737:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Gerar Excel")
738:         ENDTRY
739:     ENDPROC
740: 
741:     *--------------------------------------------------------------------------
742:     * BtnEncerrarClick - Fecha o formulario (botao 4, Cancel=.T. / [Esc]).
743:     *--------------------------------------------------------------------------
744:     PROCEDURE BtnEncerrarClick()
745:         THIS.Release()
746:     ENDPROC
747: 
748:     *--------------------------------------------------------------------------
749:     * AlternarPagina - Ativa a pagina pedida do pgf_4c_Paginas.
750:     *   Form REPORT (frmrelatorio) tem pagina UNICA de filtros: nao ha
751:     *   alternancia Lista/Dados como nos forms CRUD. O metodo existe porque o
752:     *   harness e o pipeline o chamam de fora (por isso PUBLIC - regra #3), e
753:     *   o comportamento correto aqui eh garantir a Page1 ativa.
754:     *   O clamp em 1..PageCount nao eh enfeite: ActivePage fora da faixa eh
755:     *   erro de runtime, e o chamador generico pode passar 2 (o indice da
756:     *   "pagina Dados" que so existe nos forms CRUD).
757:     *--------------------------------------------------------------------------
758:     PROCEDURE AlternarPagina(par_nPagina)
759:         LOCAL loc_nPagina
760:         loc_nPagina = IIF(VARTYPE(par_nPagina) = "N", par_nPagina, 1)
761:         IF loc_nPagina < 1 OR loc_nPagina > THIS.pgf_4c_Paginas.PageCount
762:             loc_nPagina = 1
763:         ENDIF
764:         THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
765:     ENDPROC
766: 
767:     *==========================================================================
768:     * FASE 8/8 - FORM - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
769:     *==========================================================================
770: 
771:     *--------------------------------------------------------------------------
772:     * CarregarLista - Stub de compatibilidade com o pipeline (forms REPORT nao
773:     *   tem grid CRUD). O harness/TesteAutomatico chama THIS.oForm.CarregarLista()
774:     *   direto de fora (regra TesteAutoprotec) - aqui o equivalente util eh
775:     *   apenas repintar a pagina de filtros.
776:     *--------------------------------------------------------------------------
777:     PROCEDURE CarregarLista()
778:         LOCAL loc_lSucesso, loc_oErro
779: 
780:         loc_lSucesso = .F.
781:         TRY
782:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
783:                 THIS.pgf_4c_Paginas.Pages(1).Refresh()
784:                 THIS.pgf_4c_Paginas.Refresh()
785:                 loc_lSucesso = .T.
786:             ENDIF
787:         CATCH TO loc_oErro
788:             MsgErro(loc_oErro.Message + CHR(13) + ;
789:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
790:                 "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.CarregarLista")
791:         ENDTRY
792:         RETURN loc_lSucesso
793:     ENDPROC
794: 
795:     *--------------------------------------------------------------------------
796:     * HabilitarCampos - Habilita/desabilita os filtros e os 3 primeiros botoes
797:     *   do relatorio (Encerrar fica sempre habilitado - eh a unica saida desta
798:     *   tela, TitleBar=0/ControlBox=.F.). txt_4c_TpGOp respeita tambem o When
799:     *   do legado (Return Reccount('CrTmpTpGop') > 1): com 0/1 tipo acessivel
800:     *   o campo permanece desabilitado mesmo com par_lHabilitar = .T.
801:     *--------------------------------------------------------------------------
802:     PROCEDURE HabilitarCampos(par_lHabilitar)
803:         LOCAL loc_lHab, loc_oPag, loc_oErro
804: 
805:         TRY
806:             loc_lHab = .T.
807:             IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
808:                 loc_lHab = par_lHabilitar
809:             ENDIF
810: 
811:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
812:                 loc_oPag = THIS.pgf_4c_Paginas.Page1
813:                 loc_oPag.txt_4c_Op.Enabled    = loc_lHab
814:                 loc_oPag.txt_4c_TpGOp.Enabled = loc_lHab AND USED("CrTmpTpGop") AND (RECCOUNT("CrTmpTpGop") > 1)
815:             ENDIF
816: 
817:             IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
818:                 THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lHab
819:                 THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lHab
820:                 THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lHab
821:                 THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
822:             ENDIF
823:         CATCH TO loc_oErro
824:             MsgErro(loc_oErro.Message + CHR(13) + ;
825:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
826:                 "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.HabilitarCampos")
827:         ENDTRY
828:     ENDPROC
829: 
830:     *--------------------------------------------------------------------------
831:     * AjustarBotoesPorModo - Estado dos 4 botoes do cmg_4c_Botoes
832:     *   Form REPORT nao tem modo de edicao (INCLUIR/ALTERAR/EXCLUIR): os 3
833:     *   primeiros botoes ficam habilitados sempre que o BO de relatorio existe
834:     *   (SIGREPHI nao tem flag de acesso por botao no legado - so' o filtro de
835:     *   Tipo de O.P., ja tratado em CarregarTiposGeracaoOP/ValidarTpGOp).
836:     *   Encerrar (botao 4) fica sempre habilitado.
837:     *--------------------------------------------------------------------------
838:     PROCEDURE AjustarBotoesPorModo()
839:         LOCAL loc_lTemBO, loc_oErro
840: 
841:         TRY
842:             loc_lTemBO = (VARTYPE(THIS.this_oRelatorio) = "O")
843:             IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
844:                 THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lTemBO
845:                 THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lTemBO
846:                 THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lTemBO
847:                 THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
848:             ENDIF
849:         CATCH TO loc_oErro
850:             MsgErro(loc_oErro.Message + CHR(13) + ;
851:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
852:                 "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.AjustarBotoesPorModo")
853:         ENDTRY
854:     ENDPROC
855: 
856:     *--------------------------------------------------------------------------
857:     * FormParaBO - Wrapper de compatibilidade com o pipeline. FONTE UNICA:
858:     *   delega para FormParaRelatorio() (Fase 7/8), ja usado pelos 3 handlers
859:     *   de saida (Visualizar/Imprimir/Excel) - nao duplicar a leitura aqui.
860:     *--------------------------------------------------------------------------
861:     PROTECTED PROCEDURE FormParaBO()
862:         THIS.FormParaRelatorio()
863:     ENDPROC
864: 
865:     *--------------------------------------------------------------------------
866:     * BOParaForm - BO -> tela (contrapartida exata de FormParaRelatorio).
867:     *   Usado para re-sincronizar a tela quando o BO normaliza algum filtro.
868:     *--------------------------------------------------------------------------
869:     PROTECTED PROCEDURE BOParaForm()
870:         LOCAL loc_oBO, loc_oPag, loc_oErro
871: 
872:         TRY
873:             loc_oBO = THIS.this_oRelatorio
874:             IF VARTYPE(loc_oBO) = "O" AND VARTYPE(THIS.pgf_4c_Paginas) = "O"
875:                 loc_oPag = THIS.pgf_4c_Paginas.Page1
876:                 loc_oPag.txt_4c_Op.Value    = loc_oBO.this_nOp
877:                 loc_oPag.txt_4c_TpGOp.Value = loc_oBO.this_cTpGOp
878:             ENDIF
879:         CATCH TO loc_oErro
880:             MsgErro(loc_oErro.Message + CHR(13) + ;
881:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
882:                 "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.BOParaForm")
883:         ENDTRY
884:     ENDPROC
885: 
886:     *--------------------------------------------------------------------------
887:     * LimparCampos - Restaura os filtros ao estado inicial do Init legado:
888:     *   O.P. em branco (0) e Tipo de O.P. reauto-preenchido quando so' ha 1
889:     *   tipo acessivel (RECCOUNT(CrTmpTpGop)=1), ou vazio quando ha mais de 1 -
890:     *   exatamente o que CarregarTiposGeracaoOP fez na abertura do form.
891:     *--------------------------------------------------------------------------
892:     PROTECTED PROCEDURE LimparCampos()
893:         LOCAL loc_oPag, loc_oErro
894: 
895:         TRY
896:             THIS.this_cMensagemErro = ""
897:             IF VARTYPE(THIS.this_oRelatorio) = "O"
898:                 THIS.this_oRelatorio.this_cMensagemErro = ""
899:             ENDIF
900: 
901:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
902:                 loc_oPag = THIS.pgf_4c_Paginas.Page1
903: 
904:                 loc_oPag.txt_4c_Op.Value = 0
905: 
906:                 IF USED("CrTmpTpGop") AND RECCOUNT("CrTmpTpGop") = 1
907:                     SELECT CrTmpTpGop
908:                     GO TOP
909:                     loc_oPag.txt_4c_TpGOp.Value = CrTmpTpGop.Codigos
910:                 ELSE
911:                     loc_oPag.txt_4c_TpGOp.Value = ""
912:                 ENDIF
913:             ENDIF
914:         CATCH TO loc_oErro
915:             MsgErro(loc_oErro.Message + CHR(13) + ;
916:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
917:                 "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.LimparCampos")
918:         ENDTRY
919:     ENDPROC
920: 
921:     *--------------------------------------------------------------------------
922:     * BtnBuscarClick - REPORT: equivalente a "buscar" eh gerar o preview.
923:     *--------------------------------------------------------------------------
924:     PROCEDURE BtnBuscarClick()
925:         THIS.BtnVisualizarClick()
926:     ENDPROC
927: 
928:     *--------------------------------------------------------------------------
929:     * BtnSalvarClick - REPORT: nao ha registro para persistir, "salvar" eh
930:     *   imprimir com o dialogo de selecao de impressora (botao 2).
931:     *--------------------------------------------------------------------------
932:     PROCEDURE BtnSalvarClick()
933:         THIS.BtnImprimirClick()
934:     ENDPROC
935: 
936:     *--------------------------------------------------------------------------
937:     * BtnCancelarClick - Limpa os filtros (O.P. e Tipo de O.P.) e repinta a
938:     *   pagina. Nao fecha o form - a unica saida desta tela e' o botao 4
939:     *   (Encerrar / [Esc]), coerente com TitleBar=0 + ControlBox=.F.
940:     *--------------------------------------------------------------------------
941:     PROCEDURE BtnCancelarClick()
942:         LOCAL loc_oErro
943: 
944:         TRY
945:             THIS.LimparCampos()
946:             THIS.CarregarLista()
947:             THIS.AjustarBotoesPorModo()
948: 
949:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
950:                 IF THIS.pgf_4c_Paginas.Page1.txt_4c_Op.Enabled AND ;
951:                    THIS.pgf_4c_Paginas.Page1.txt_4c_Op.Visible
952:                     THIS.pgf_4c_Paginas.Page1.txt_4c_Op.SetFocus()
953:                 ENDIF
954:             ENDIF
955:         CATCH TO loc_oErro
956:             MsgErro(loc_oErro.Message + CHR(13) + ;
957:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
958:                 "Procedure: " + loc_oErro.Procedure, "FormSigRePhi.BtnCancelarClick")
959:         ENDTRY
960:     ENDPROC
961: 
962:     *--------------------------------------------------------------------------
963:     * Destroy - Libera BO de relatorio
964:     *--------------------------------------------------------------------------
965:     PROCEDURE Destroy()
966:         IF USED("CrTmpTpGop")
967:             USE IN CrTmpTpGop
968:         ENDIF
969:         IF USED("TmpTpGop")
970:             USE IN TmpTpGop
971:         ENDIF
972:         IF VARTYPE(THIS.this_oRelatorio) = "O"
973:             THIS.this_oRelatorio = .NULL.
974:         ENDIF
975:         DODEFAULT()
976:     ENDPROC
977: 
978: ENDDEFINE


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

