# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (12)
- [METODO-INEXISTENTE] Metodo 'THIS.DocumentoExcel()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [LAYOUT-POSITION] Controle 'chkImpVenda' (parent: SIGREPCA): Top original=209 vs migrado 'chk_4c_ChkImpVenda' Top=124 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'chkImpCusto' (parent: SIGREPCA): Top original=209 vs migrado 'chk_4c_ChkImpCusto' Top=124 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'chkImpRef' (parent: SIGREPCA): Top original=209 vs migrado 'chk_4c_ChkImpRef' Top=124 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'ChkDesc' (parent: SIGREPCA): Top original=226 vs migrado 'chk_4c_ChkDesc' Top=141 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'ChkPeso' (parent: SIGREPCA): Top original=226 vs migrado 'chk_4c_ChkPeso' Top=141 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'chkImpCompo' (parent: SIGREPCA): Top original=209 vs migrado 'chk_4c_ChkImpCompo' Top=124 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'chkImpFor' (parent: SIGREPCA): Top original=226 vs migrado 'chk_4c_ChkImpFor' Top=141 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'chkImpObs' (parent: SIGREPCA): Top original=227 vs migrado 'chk_4c_ChkImpObs' Top=142 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'chk_compo' (parent: SIGREPCA): Top original=243 vs migrado 'chk_4c_Chk_compo' Top=158 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'OpcRel' (parent: SIGREPCA): Top original=108 vs migrado 'obj_4c_OpcRel' Top=5 (diff=103px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'OpcRel' (parent: SIGREPCA): Left original=182 vs migrado 'obj_4c_OpcRel' Left=5 (diff=177px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\relatorios\Formsigrepca.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1526 linhas total):

*-- Linhas 12 a 239:
12: *
13: * FASE 3/8 - Form - Estrutura Base
14: *   * Propriedades visuais do form (Width=800, Height=300 - exatos do SCX)
15: *   * Init(par_cOperacao, par_nNumero, par_cEmpresa) / InicializarForm() / Destroy()
16: *   * ConfigurarCabecalho()  (cntSombra do legado: titulo "Impress?es")
17: *   * ConfigurarBotoes()     (btnReport do legado: Visualiza/Imprime/DocExcel/sair)
18: *   * ConfigurarPageFrame()  (PageFrame com 1 pagina - equivalente flat do legado,
19: *       que nao tem PageFrame nenhum; mantido por compatibilidade com o pipeline
20: *       multi-fase, que espera ConfigurarPaginaLista() nas fases seguintes)
21: * FASE 4/8 - Form - Pagina de opcoes de impressao
22: *   * ConfigurarPaginaLista() - 9 checkboxes de opcoes (chkImpVenda..chk_compo),
23: *       propriedades transcritas do dump do SCX (Top do layout.json - 85 do
24: *       pgf_4c_Paginas, Left/Width/Height/Font/Alignment/BackStyle/Caption/
25: *       ForeColor/SpecialEffect/Style/TabIndex exatos)
26: *   * AlternarPagina() - funil unico de Visible + ActivePage do PageFrame
27: * FASE 5/8 - Form - OptionGroup OpcRel (10 opcoes de relatorio)
28: *   * ConfigurarPaginaLista() - acrescenta obj_4c_OpcRel (OptionGroup,
29: *       ButtonCount=10), com Top/Left/Width/Height/Caption/TabIndex de cada
30: *       Buttons(N) transcritos do dump do SCX (Top do layout.json - 85 do
31: *       pgf_4c_Paginas). Value inicial = 9 ("Imagem c/ Codigo de Barra"),
32: *       fiel ao legado - NUNCA setar ButtonsValue direto (regra
33: *       CLAUDE.md "OptionGroup Value type mismatch"), selecao via .Value
34: *       do grupo
35: * FASE 6/8 - Form - BINDEVENT + OpcRelInteractiveChange (fiel ao OpcRel.InteractiveChange
36: *   do legado: visibilidade dos 9 checkboxes conforme a opcao de relatorio escolhida,
37: *   gated por fChecaAcesso, e selecao automatica de chkImpVenda/ChkPeso na opcao 10).
38: *   Chamado uma vez no setup (equivalente ao ".OpcRel.InteractiveChange()" do Init legado)
39: *   e a cada troca interativa de opcao via BINDEVENT. Sem lookups/campos adicionais nesta
40: *   fase - layout.json/comportamento.json nao tem outros campos (form flat so com
41: *   checkboxes + OptionGroup, ja completos nas Fases 4-5)
42: * FASE 7/8 - Form - Eventos principais (os 4 ramos do btnReport.Click legado)
43: *   * ConfigurarEventosBotoes() - BINDEVENT dos 4 botoes do cmg_4c_Botoes +
44: *       controle de acesso do btnReport.Init (lAcImprimir / lAcExcel via
45: *       fChecaAcesso, que desabilita Imprimir / Arquivos Email)
46: *   * FormParaRelatorio()  - fonte unica da copia dos filtros da tela para o
47: *       BO (OpcRel.Value -> this_nTipoRelatorio e os 9 checkboxes -> as 9
48: *       properties logicas), equivalente ao bloco de leitura de controles do
49: *       "processamento" legado
50: *   * BtnVisualizarClick() - ramo This.Value = 1 (fInibirBtn + Visualizar)
51: *   * BtnImprimirClick()   - ramo This.Value = 2 (gated por lAcImprimir)
52: *   * BtnDocumentoClick()  - ramo This.Value = 3 (gated por lAcExcel;
53: *       PUTFILE no lugar do form SigPrPdf + guarda "Used() And Not Eof()")
54: *   * DocumentoExcel()     - porte de frmrelatorio.DocumentoExcel
55: *       (fVerificaPasta + COPY TO Xl5 / delimitado por ";")
56: *   * BtnEncerrarClick()   - ramo This.Value = 4 (ThisForm.Release)
57: *   NAO liga o botao 3 ao "PROCEDURE documento" do SCX: esse metodo eh codigo
58: *   ORFAO (o btnReport.Click do framework so o chama em linhas comentadas) -
59: *   ver o bloco de divergencias deliberadas junto dos handlers
60: * FASE 8/8 - Form - Eventos auxiliares e consolidacao final
61: *   Os nomes desta fase sao CONTRATO DO PIPELINE (convencao de form CRUD), nao
62: *   objetos do SCX: o SIGREPCA eh frmrelatorio FLAT, sem pagina de Lista, sem
63: *   grade, sem registro em edicao e sem botao de gravar. Cada um eh o
64: *   equivalente funcional do nome neste tipo de tela, sem inventar botao, campo
65: *   ou lista que o legado nao tem (PILAR 1):
66: *   * BtnBuscarClick()       -> delega a BtnVisualizarClick (em REPORT, "buscar"
67: *       eh gerar o resultado na tela)
68: *   * BtnSalvarClick()       -> delega a BtnImprimirClick (nada a persistir;
69: *       materializar o relatorio eh imprimi-lo)
70: *   * BtnCancelarClick()     -> descarta o residuo da tentativa anterior
71: *       (mensagem de erro no form E no BO, arquivo de saida), repinta e
72: *       reposiciona o foco. NAO apaga as opcoes escolhidas (regra #50) e NAO
73: *       fecha o form - a saida eh o botao 4
74: *   * HabilitarCampos()      -> chaveia os 9 CheckBox + o OptionGroup + os tres
75: *       botoes de geracao; default do parametro AUSENTE por PCOUNT() (sem ele a
76: *       chamada sem argumento desabilitaria a tela inteira), Buttons(2)/(3)
77: *       limitados por lAcImprimir/lAcExcel e Buttons(4) sempre habilitado
78: *   * LimparCampos()         -> reproduz o fim do Init legado (OpcRel.Value = 9
79: *       seguido do InteractiveChange) e devolve as opcoes do BO ao default
80: *   * CarregarLista()        -> repinta a pagina (o form nao tem grade)
81: *   * AjustarBotoesPorModo() -> estado dos 4 botoes do btnReport
82: *   * FormParaBO()           -> delega a FormParaRelatorio (fonte unica)
83: *   * BOParaForm()           -> volta exata de FormParaRelatorio; OpcRel.Value,
84: *       depois OpcRelInteractiveChange (que ZERA os CheckBox) e so entao os
85: *       valores - invertido, apagaria o que acabou de restaurar
86: *   Verificado no VFP9 em 2026-12-04: COMPILE sem .ERR (com controle negativo),
87: *   CREATEOBJECT do form OK, CarregarLista/AjustarBotoesPorModo/HabilitarCampos/
88: *   BtnCancelarClick chamados de FORA da classe (PEMSTATUS attr 2 = .F.),
89: *   LimparCampos/FormParaBO/BOParaForm protegidos, ida-e-volta FormParaBO ->
90: *   BOParaForm preservando opcao 3 + chkImpCusto, HabilitarCampos() sem
91: *   argumento religando a tela e BtnCancelarClick preservando a opcao escolhida
92: *   sem liberar o form
93: *==============================================================================
94: 
95: DEFINE CLASS Formsigrepca AS FormBase
96: 
97:     *-- Dimensoes e aparencia (Width=800/Height=300 exatos do SCX original)
98:     Height      = 300
99:     Width       = 800
100:     ShowWindow  = 1
101:     WindowType  = 1
102:     AutoCenter  = .T.
103:     BorderStyle = 2
104:     ControlBox  = .F.
105:     MaxButton   = .F.
106:     MinButton   = .F.
107:     TitleBar    = 0
108:     Themes      = .F.
109:     ShowTips    = .T.
110: 
111:     *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
112:     this_oRelatorio    = .NULL.
113:     this_cMensagemErro = ""
114: 
115:     *-- Parametros recebidos no Init (Lparameters pOpe, pNum, pEmp do legado)
116:     this_cOperacaoRecebida = ""
117:     this_nNumeroRecebido   = 0
118:     this_cEmpresaRecebida  = ""
119: 
120:     *-- Controle de acesso dos botoes Imprimir/DocExcel (lAcImprimir/lAcExcel
121:     *   do frmrelatorio legado, resolvidos em ConfigurarEventosBotoes)
122:     this_lAcImprimir = .F.
123:     this_lAcExcel    = .F.
124: 
125:     *-- Arquivo de saida do botao "Arquivos Email" (pcArqEmail do legado)
126:     this_cArqEmail   = ""
127: 
128:     *--------------------------------------------------------------------------
129:     * Init - Recebe os parametros de filtro vindos do form chamador (tela de
130:     *   selecao de produtos) e delega para FormBase.Init() -> InicializarForm().
131:     *--------------------------------------------------------------------------
132:     PROCEDURE Init(par_cOperacao, par_nNumero, par_cEmpresa)
133:         THIS.this_cOperacaoRecebida = IIF(TYPE("par_cOperacao") = "C", par_cOperacao, "")
134:         THIS.this_nNumeroRecebido   = IIF(TYPE("par_nNumero") = "N", par_nNumero, 0)
135:         THIS.this_cEmpresaRecebida  = IIF(TYPE("par_cEmpresa") = "C", par_cEmpresa, "")
136:         RETURN DODEFAULT()
137:     ENDPROC
138: 
139:     *--------------------------------------------------------------------------
140:     * InicializarForm - Cria estrutura base do formulario de relatorio
141:     *   1. Define Caption / Picture (fundo)
142:     *   2. Cria sigrepcaBO com os parametros recebidos no Init
143:     *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
144:     *--------------------------------------------------------------------------
145:     PROTECTED PROCEDURE InicializarForm()
146:         LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
147:         loc_lSucesso   = .F.
148:         loc_lContinuar = .T.
149:         TRY
150:             THIS.Caption = "Impress" + CHR(245) + "es"
151: 
152:             IF TYPE("gc_4c_CaminhoIcones") = "U"
153:                 gc_4c_CaminhoIcones = ""
154:             ENDIF
155:             THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
156: 
157:             *-- Instanciar BO de relatorio com os parametros recebidos no Init
158:             THIS.this_oRelatorio = CREATEOBJECT("sigrepcaBO", ;
159:                 THIS.this_cOperacaoRecebida, THIS.this_nNumeroRecebido, THIS.this_cEmpresaRecebida)
160:             IF VARTYPE(THIS.this_oRelatorio) != "O"
161:                 MsgErro("Erro ao criar sigrepcaBO" + CHR(13) + ;
162:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
163:                 loc_lContinuar = .F.
164:             ENDIF
165: 
166:             IF loc_lContinuar
167:                 *-- Cabecalho escuro com titulo (equivalente a cntSombra)
168:                 THIS.ConfigurarCabecalho()
169: 
170:                 *-- Botoes do relatorio (Visualizar / Imprimir / Arquivos Email / Encerrar)
171:                 THIS.ConfigurarBotoes()
172: 
173:                 *-- Eventos Click dos 4 botoes + controle de acesso (Fase 7/8)
174:                 THIS.ConfigurarEventosBotoes()
175: 
176:                 *-- PageFrame com pagina unica de opcoes de impressao
177:                 THIS.ConfigurarPageFrame()
178: 
179:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
180:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
181: 
182:                 THIS.Visible = .T.
183:                 loc_lSucesso = .T.
184:             ENDIF
185:         CATCH TO loc_oErro
186:             THIS.this_cMensagemErro = loc_oErro.Message
187:             MsgErro(loc_oErro.Message + CHR(13) + ;
188:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
189:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
190:         ENDTRY
191:         RETURN loc_lSucesso
192:     ENDPROC
193: 
194:     *--------------------------------------------------------------------------
195:     * ConfigurarCabecalho - Container escuro superior com titulo do relatorio
196:     *   Equivalente ao cntSombra do frmrelatorio legado (sem overrides no SCX,
197:     *   usa os valores de classe do framework: Top=0, Left=-1, Height=80).
198:     *--------------------------------------------------------------------------
199:     PROTECTED PROCEDURE ConfigurarCabecalho()
200:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
201:         WITH THIS.cnt_4c_Cabecalho
202:             .Top         = 0
203:             .Left        = 0
204:             .Width       = THIS.Width
205:             .Height      = 80
206:             .BackStyle   = 1
207:             .BackColor   = RGB(100, 100, 100)
208:             .BorderWidth = 0
209:             .Visible     = .T.
210: 
211:             *-- Sombra deslocada 2px para efeito 3D do texto branco
212:             .AddObject("lbl_4c_Sombra", "Label")
213:             WITH .lbl_4c_Sombra
214:                 .Top       = 22
215:                 .Left      = 22
216:                 .Width     = THIS.Width
217:                 .Height    = 30
218:                 .Caption   = "Impress" + CHR(245) + "es"
219:                 .FontName  = "Tahoma"
220:                 .FontSize  = 16
221:                 .FontBold  = .T.
222:                 .ForeColor = RGB(0, 0, 0)
223:                 .BackStyle = 0
224:                 .Visible   = .T.
225:             ENDWITH
226: 
227:             *-- Titulo em branco (sobre a sombra)
228:             .AddObject("lbl_4c_Titulo", "Label")
229:             WITH .lbl_4c_Titulo
230:                 .Top       = 20
231:                 .Left      = 20
232:                 .Width     = THIS.Width
233:                 .Height    = 30
234:                 .Caption   = "Impress" + CHR(245) + "es"
235:                 .FontName  = "Tahoma"
236:                 .FontSize  = 16
237:                 .FontBold  = .T.
238:                 .ForeColor = RGB(255, 255, 255)
239:                 .BackStyle = 0

*-- Linhas 250 a 293:
250:     *   Eventos Click e controle de acesso vinculados em
251:     *   ConfigurarEventosBotoes() (Fase 7/8).
252:     *--------------------------------------------------------------------------
253:     PROTECTED PROCEDURE ConfigurarBotoes()
254:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
255:         WITH THIS.cmg_4c_Botoes
256:             .Top           = -2
257:             .Left          = 495
258:             .Width         = 310
259:             .Height        = 85
260:             .ButtonCount   = 4
261:             .BackStyle     = 0
262:             .BorderStyle   = 0
263:             .BorderColor   = RGB(136, 189, 188)
264:             .SpecialEffect = 1
265:             .Themes        = .F.
266:             .Visible       = .T.
267: 
268:             *-- Visualiza (preview em tela)
269:             WITH .Buttons(1)
270:                 .Top             = 5
271:                 .Left            = 5
272:                 .Width           = 75
273:                 .Height          = 75
274:                 .Caption         = "\<Visualizar"
275:                 .FontName        = "Comic Sans MS"
276:                 .FontSize        = 8
277:                 .FontBold        = .T.
278:                 .FontItalic      = .T.
279:                 .BackColor       = RGB(255, 255, 255)
280:                 .ForeColor       = RGB(90, 90, 90)
281:                 .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
282:                 .PicturePosition = 13
283:                 .SpecialEffect   = 0
284:                 .MousePointer    = 15
285:                 .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
286:                 .Themes          = .F.
287:                 .Visible         = .T.
288:             ENDWITH
289: 
290:             *-- Imprime (impressora com dialogo)
291:             WITH .Buttons(2)
292:                 .Top             = 5
293:                 .Left            = 80

*-- Linhas 365 a 452:
365:     *   multi-fase (que espera ConfigurarPaginaLista() nas fases seguintes),
366:     *   com Tabs = .F. para nao exibir nenhuma aba (fiel ao layout flat do legado).
367:     *--------------------------------------------------------------------------
368:     PROTECTED PROCEDURE ConfigurarPageFrame()
369:         LOCAL loc_oPgf
370: 
371:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
372:         loc_oPgf = THIS.pgf_4c_Paginas
373: 
374:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
375:         loc_oPgf.PageCount = 1
376: 
377:         loc_oPgf.Top    = 85
378:         loc_oPgf.Left   = -1
379:         loc_oPgf.Width  = THIS.Width + 2
380:         loc_oPgf.Height = THIS.Height - 85
381:         loc_oPgf.Tabs   = .F.
382: 
383:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
384:         loc_oPgf.Page1.Caption   = "Op" + CHR(231) + CHR(245) + "es"
385:         loc_oPgf.Page1.FontName  = "Tahoma"
386:         loc_oPgf.Page1.FontSize  = 8
387:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
388:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
389:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)
390: 
391:         *-- Checkboxes de opcoes de impressao e OptionGroup OpcRel (Fases 4-6)
392:         THIS.ConfigurarPaginaLista()
393: 
394:         *-- Exibe a pagina de opcoes pelo funil unico (AlternarPagina)
395:         THIS.AlternarPagina(1)
396: 
397:         *-- Equivalente ao ".OpcRel.InteractiveChange()" chamado no Init do
398:         *   legado - aplica a visibilidade inicial dos checkboxes conforme
399:         *   a opcao padrao (Value = 9, "Imagem c/ Codigo de Barra")
400:         THIS.OpcRelInteractiveChange()
401:     ENDPROC
402: 
403:     *--------------------------------------------------------------------------
404:     * ConfigurarPaginaLista - Adiciona os checkboxes de opcoes de impressao
405:     *   na Page1 (Fase 4/8). O OptionGroup OpcRel entra na Fase 5/8. Nome
406:     *   mantido por compatibilidade com o pipeline multi-fase (validador da
407:     *   Fase 4 exige este nome). Em forms CRUD esta seria a pagina de Lista;
408:     *   aqui eh a pagina unica de opcoes de impressao do REPORT.
409:     *   Posicoes: Top do layout.json (coordenadas do form) - 85 (Top do
410:     *   pgf_4c_Paginas), Left mantido igual ao layout.json.
411:     *--------------------------------------------------------------------------
412:     PROTECTED PROCEDURE ConfigurarPaginaLista()
413:         LOCAL loc_oPagina
414:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
415: 
416:         *-- chkImpVenda (form Top=209 -> page Top=124)
417:         loc_oPagina.AddObject("chk_4c_ChkImpVenda", "CheckBox")
418:         WITH loc_oPagina.chk_4c_ChkImpVenda
419:             .Top       = 124
420:             .Left      = 187
421:             .Width     = 78
422:             .Height    = 15
423:             .FontName  = "Tahoma"
424:             .FontSize  = 8
425:             .AutoSize  = .F.
426:             .Alignment = 0
427:             .SpecialEffect = 0
428:             .Style     = 0
429:             .TabIndex  = 3
430:             .BackStyle = 0
431:             .Caption   = "Pre" + CHR(231) + "o Ve\<nda"
432:             .ForeColor = RGB(90, 90, 90)
433:             .Value     = 0
434:             .Visible   = .T.
435:         ENDWITH
436: 
437:         *-- chkImpCompo (form Top=209 -> page Top=124)
438:         loc_oPagina.AddObject("chk_4c_ChkImpCompo", "CheckBox")
439:         WITH loc_oPagina.chk_4c_ChkImpCompo
440:             .Top       = 124
441:             .Left      = 285
442:             .Width     = 105
443:             .Height    = 15
444:             .FontName  = "Tahoma"
445:             .FontSize  = 8
446:             .AutoSize  = .F.
447:             .Alignment = 0
448:             .SpecialEffect = 0
449:             .Style     = 0
450:             .TabIndex  = 4
451:             .BackStyle = 0
452:             .Caption   = "Pre" + CHR(231) + "o C\<omposi" + CHR(231) + CHR(227) + "o"

*-- Linhas 604 a 649:
604: 
605:         *-- OpcRel (form Top=108/Left=182/Width=388/Height=96 -> page Top=23)
606:         *   10 opcoes de tipo de relatorio (Value = indice 1-based do botao,
607:         *   NUNCA setar ButtonsValue direto - regra CLAUDE.md "OptionGroup
608:         *   Value type mismatch" - selecao inicial via .Value do GRUPO no final)
609:         loc_oPagina.AddObject("obj_4c_OpcRel", "OptionGroup")
610:         WITH loc_oPagina.obj_4c_OpcRel
611:             .Top         = 23
612:             .Left        = 182
613:             .Width       = 388
614:             .Height      = 96
615:             .ButtonCount = 10
616:             .BackStyle   = 0
617:             .TabIndex    = 1
618:             .Visible     = .T.
619: 
620:             *-- Buttons(1): Relacao de Pecas
621:             WITH .Buttons(1)
622:                 .Top       = 5
623:                 .Left      = 5
624:                 .TabIndex  = 1
625:                 .AutoSize  = .T.
626:                 .BackStyle = 0
627:                 .FontName  = "Comic Sans MS"
628:                 .FontSize  = 8
629:                 .ForeColor = RGB(90, 90, 90)
630:                 .Caption   = "Rela" + CHR(231) + CHR(227) + "o de Pe" + CHR(231) + "as"
631:             ENDWITH
632: 
633:             *-- Buttons(2): Composicao Completa
634:             WITH .Buttons(2)
635:                 .Top       = 22
636:                 .Left      = 5
637:                 .TabIndex  = 2
638:                 .AutoSize  = .T.
639:                 .BackStyle = 0
640:                 .FontName  = "Comic Sans MS"
641:                 .FontSize  = 8
642:                 .ForeColor = RGB(90, 90, 90)
643:                 .Caption   = "Composi" + CHR(231) + CHR(227) + "o Completa"
644:             ENDWITH
645: 
646:             *-- Buttons(3): Composicao Simplificada
647:             WITH .Buttons(3)
648:                 .Top       = 40
649:                 .Left      = 5

*-- Linhas 768 a 1526:
768:             .Value = 9
769:         ENDWITH
770: 
771:         *-- InteractiveChange do OpcRel (visibilidade dos checkboxes por opcao)
772:         BINDEVENT(loc_oPagina.obj_4c_OpcRel, "InteractiveChange", THIS, "OpcRelInteractiveChange")
773:     ENDPROC
774: 
775:     *--------------------------------------------------------------------------
776:     * OpcRelInteractiveChange - Equivalente ao InteractiveChange do OpcRel
777:     *   no legado: a opcao de relatorio escolhida determina quais checkboxes
778:     *   ficam visiveis (e permitidos por fChecaAcesso) e zera o Value de
779:     *   TODOS os checkboxes da pagina, religando apenas chkImpVenda/ChkPeso
780:     *   quando a opcao eh 10 ("Descritivo de Composicao").
781:     *   PUBLIC de proposito: ligado via BINDEVENT ao obj_4c_OpcRel (regra
782:     *   CLAUDE.md #3 - BINDEVENT exige metodo PUBLIC).
783:     *--------------------------------------------------------------------------
784:     PROCEDURE OpcRelInteractiveChange()
785:         LOCAL loc_oPg, loc_nValor
786: 
787:         IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
788:             RETURN
789:         ENDIF
790:         loc_oPg = THIS.pgf_4c_Paginas.Page1
791:         IF !PEMSTATUS(loc_oPg, "obj_4c_OpcRel", 5)
792:             RETURN
793:         ENDIF
794:         loc_nValor = loc_oPg.obj_4c_OpcRel.Value
795: 
796:         loc_oPg.chk_4c_ChkImpVenda.Visible = INLIST(loc_nValor, 2, 3, 4, 6, 10) AND fChecaAcesso("SigRePca", "VVENDA")
797:         loc_oPg.chk_4c_ChkImpCompo.Visible = INLIST(loc_nValor, 3, 4)          AND fChecaAcesso("SigRePca", "VCOMPO")
798:         loc_oPg.chk_4c_ChkImpCusto.Visible = INLIST(loc_nValor, 3)             AND fChecaAcesso("SigRePca", "VCUSTO")
799:         loc_oPg.chk_4c_ChkImpRef.Visible   = INLIST(loc_nValor, 3, 5)          AND fChecaAcesso("SigRePca", "REFFOR")
800:         loc_oPg.chk_4c_ChkDesc.Visible     = INLIST(loc_nValor, 1, 7)          AND fChecaAcesso("SigRePca", "DESCRI")
801:         loc_oPg.chk_4c_ChkPeso.Visible     = INLIST(loc_nValor, 1, 10)         AND fChecaAcesso("SigRePca", "PESOS")
802:         loc_oPg.chk_4c_ChkImpFor.Visible   = INLIST(loc_nValor, 3)             AND fChecaAcesso("SigRePca", "FORNEC")
803:         loc_oPg.chk_4c_ChkImpObs.Visible   = INLIST(loc_nValor, 1, 3, 7)       AND fChecaAcesso("SigRePca", "OBSCOM")
804:         loc_oPg.chk_4c_Chk_compo.Visible   = INLIST(loc_nValor, 6)
805: 
806:         THIS.SetAll("Value", 0, "Checkbox")
807: 
808:         loc_oPg.chk_4c_ChkImpVenda.Value = IIF(loc_nValor = 10 AND loc_oPg.chk_4c_ChkImpVenda.Visible, 1, 0)
809:         loc_oPg.chk_4c_ChkPeso.Value     = IIF(loc_nValor = 10 AND loc_oPg.chk_4c_ChkPeso.Visible, 1, 0)
810:     ENDPROC
811: 
812:     *==========================================================================
813:     * FASE 7/8 - EVENTOS PRINCIPAIS DOS BOTOES (btnReport.Click do legado)
814:     *
815:     * No legado o Click eh UNICO (CommandGroup btnReport do frmrelatorio) e
816:     * despacha por This.Value:
817:     *   1 Visualizar -> fInibirBtn + Processamento() + Visualizacao()
818:     *   2 Imprimir   -> Processamento() + Impressao()        (gated lAcImprimir)
819:     *   3 DocExcel   -> SigPrPdf (nome do arquivo) + DocumentoExcel()
820:     *                                                        (gated lAcExcel)
821:     *   4 Encerrar   -> ThisForm.Release
822:     * Aqui cada ramo virou um handler proprio, vinculado por BINDEVENT em
823:     * ConfigurarEventosBotoes() - um Click por botao eh o padrao do projeto
824:     * (ref: FormSIGMVDOC, Formsigredcu) e dispensa o DO CASE sobre This.Value.
825:     *
826:     * DIVERGENCIAS DELIBERADAS em relacao ao btnReport.Click legado:
827:     *  (a) O botao 3 NAO chama o "PROCEDURE documento" do SCX. O
828:     *      btnReport.Click do framework NUNCA o chama - as duas unicas
829:     *      ocorrencias de "ThisForm.Documento()" no framework estao COMENTADAS
830:     *      (*!*), no bloco desativado do PDFCreator - logo aquele PROCEDURE eh
831:     *      codigo ORFAO. O que o ramo 3 roda de verdade eh DocumentoExcel()
832:     *      (exportacao do cursor para XLS / delimitado por ";"), portado logo
833:     *      abaixo. Ligar o botao no "documento" faria o icone de envelope
834:     *      rotulado "Arquivos Email" IMPRIMIR em silencio.
835:     *  (b) "Do form SigPrPdf With thisform" (dialogo legado que pedia o nome do
836:     *      arquivo e gravava em ThisForm.pcArqEmail) nao foi portado - no lugar
837:     *      dele entra PUTFILE(), que cumpre o mesmo papel. O ramo PDF do legado
838:     *      (fGerPDFCreator) continua ausente de proposito: o wrapper
839:     *      utils\fgerpdfcreator.prg existe mas nao gera PDF, e extensao
840:     *      diferente de XLS/TXT avisa em vez de gravar arquivo errado.
841:     *  (c) "Set Sysmenu Off / Define Window Visualizar / Set Sysmenu On" em
842:     *      volta do preview NAO foi portado: RelatorioBase.ReportFormIsolado
843:     *      ja refaz o _MSYSMENU depois do PREVIEW (SET SYSMENU TO DEFAULT +
844:     *      CriarMenuPrincipal) e desligar o menu aqui brigaria com isso.
845:     *      fInibirBtn() segue sendo chamado (wrapper no-op documentado).
846:     *==========================================================================
847: 
848:     *--------------------------------------------------------------------------
849:     * ConfigurarEventosBotoes - Liga os 4 botoes do cmg_4c_Botoes aos handlers
850:     *   e aplica o controle de acesso do btnReport.Init legado:
851:     *       With .DocExcel / ThisForm.lAcExcel    = fChecaAcesso(pAce,[EXCEL])
852:     *                        .Enabled = ThisForm.lAcExcel
853:     *       With .Imprime  / ThisForm.lAcImprimir = fChecaAcesso(pAce,[IMPRIMIR])
854:     *                        .Enabled = ThisForm.lAcImprimir
855:     *   pAce no legado eh ThisForm.Name - aqui "SigRePca", a mesma grafia que o
856:     *   OpcRel.InteractiveChange do SCX usa nos 8 fChecaAcesso dele.
857:     *   Visualizar (1) e Encerrar (4) nao tem controle de acesso no legado.
858:     *--------------------------------------------------------------------------
859:     PROTECTED PROCEDURE ConfigurarEventosBotoes()
860:         THIS.this_lAcImprimir = fChecaAcesso("SigRePca", "IMPRIMIR")
861:         THIS.this_lAcExcel    = fChecaAcesso("SigRePca", "EXCEL")
862: 
863:         THIS.cmg_4c_Botoes.Buttons(2).Enabled = THIS.this_lAcImprimir
864:         THIS.cmg_4c_Botoes.Buttons(3).Enabled = THIS.this_lAcExcel
865: 
866:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
867:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
868:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnDocumentoClick")
869:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
870:     ENDPROC
871: 
872:     *--------------------------------------------------------------------------
873:     * FormParaRelatorio - Copia os filtros da tela para o BO de relatorio.
874:     *   Fonte unica usada pelos tres handlers de saida (Visualizar / Imprimir /
875:     *   Documento), equivalente ao bloco de leitura de controles no inicio do
876:     *   "PROCEDURE processamento" do legado:
877:     *       lnTpR        = Thisform.OpcRel.Value
878:     *       lnOpcPreco   = ThisForm.chkImpVenda.Value
879:     *       lnOpcCusto   = ThisForm.chkImpCusto.Value
880:     *       lnOpcCompo   = ThisForm.chkImpCompo.Value
881:     *       lnOpcRefFor  = ThisForm.chkImpRef.Value
882:     *       llImpDesc    = (ThisForm.ChkDesc.Value    = 1)
883:     *       llImpPeso    = (ThisForm.ChkPeso.Value    = 1)
884:     *       llImpObsComp = (Thisform.ChkImpObs.Value  = 1)
885:     *   CheckBox.Value eh NUMERICO (0/1) e as properties do BO sao LOGICAS -
886:     *   a comparacao "= 1" eh obrigatoria (sem ela a property vira numerica e
887:     *   o "AND" seguinte dentro do BO estoura "Data type mismatch").
888:     *--------------------------------------------------------------------------
889:     PROTECTED PROCEDURE FormParaRelatorio()
890:         LOCAL loc_oPag
891: 
892:         IF VARTYPE(THIS.this_oRelatorio) != "O"
893:             RETURN
894:         ENDIF
895: 
896:         loc_oPag = THIS.pgf_4c_Paginas.Page1
897: 
898:         WITH THIS.this_oRelatorio
899:             .this_nTipoRelatorio = loc_oPag.obj_4c_OpcRel.Value
900: 
901:             .this_lImpVenda = (loc_oPag.chk_4c_ChkImpVenda.Value = 1)
902:             .this_lImpCompo = (loc_oPag.chk_4c_ChkImpCompo.Value = 1)
903:             .this_lImpCusto = (loc_oPag.chk_4c_ChkImpCusto.Value = 1)
904:             .this_lImpRef   = (loc_oPag.chk_4c_ChkImpRef.Value   = 1)
905:             .this_lDesc     = (loc_oPag.chk_4c_ChkDesc.Value     = 1)
906:             .this_lPeso     = (loc_oPag.chk_4c_ChkPeso.Value     = 1)
907:             .this_lImpFor   = (loc_oPag.chk_4c_ChkImpFor.Value   = 1)
908:             .this_lImpObs   = (loc_oPag.chk_4c_ChkImpObs.Value   = 1)
909:             .this_lCompo    = (loc_oPag.chk_4c_Chk_compo.Value   = 1)
910:         ENDWITH
911:     ENDPROC
912: 
913:     *--------------------------------------------------------------------------
914:     * BtnVisualizarClick - Buttons(1), ramo "This.Value = 1" do btnReport.Click
915:     *   legado: fInibirBtn + Processamento() + Visualizacao().
916:     *   PrepararDados (o Processamento) roda DENTRO de
917:     *   this_oRelatorio.Visualizar(), que ja encadeia preparo -> REPORT FORM
918:     *   PREVIEW -> limpeza dos JPG temporarios.
919:     *   PUBLIC de proposito: ligado por BINDEVENT (regra CLAUDE.md #3).
920:     *--------------------------------------------------------------------------
921:     PROCEDURE BtnVisualizarClick()
922:         LOCAL loc_oErro
923: 
924:         TRY
925:             IF VARTYPE(go_4c_Sistema) = "O" AND PEMSTATUS(go_4c_Sistema, "ControlaImp", 5)
926:                 go_4c_Sistema.ControlaImp = .F.
927:             ENDIF
928: 
929:             *-- Legado: =fInibirBtn(ThisForm.btnReport.Imprime.Enabled)
930:             =fInibirBtn(THIS.cmg_4c_Botoes.Buttons(2).Enabled)
931: 
932:             THIS.FormParaRelatorio()
933: 
934:             IF !THIS.this_oRelatorio.Visualizar()
935:                 IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
936:                     MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Visualizar")
937:                 ENDIF
938:             ENDIF
939:         CATCH TO loc_oErro
940:             MsgErro(loc_oErro.Message + CHR(13) + ;
941:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
942:                 "Procedure: " + loc_oErro.Procedure, "Formsigrepca.BtnVisualizarClick")
943:         ENDTRY
944:     ENDPROC
945: 
946:     *--------------------------------------------------------------------------
947:     * BtnImprimirClick - Buttons(2), ramo "This.Value = 2" do btnReport.Click
948:     *   legado: Processamento() + Impressao() (Report Form ... To PRINTER Prompt),
949:     *   gated por ThisForm.lAcImprimir - o legado desabilita o botao no Init E
950:     *   repete a checagem no Click ("If ((This.Value = 2) And Not
951:     *   ThisForm.lAcImprimir) ... Return"), por isso a guarda vem aqui tambem.
952:     *   PUBLIC de proposito: ligado por BINDEVENT (regra CLAUDE.md #3).
953:     *--------------------------------------------------------------------------
954:     PROCEDURE BtnImprimirClick()
955:         LOCAL loc_oErro, loc_lProsseguir
956: 
957:         loc_lProsseguir = .T.
958: 
959:         TRY
960:             IF !THIS.this_lAcImprimir
961:                 MsgAviso("Acesso negado " + CHR(224) + " opera" + CHR(231) + CHR(227) + ;
962:                     "o Imprimir.", "Acesso")
963:                 loc_lProsseguir = .F.
964:             ENDIF
965: 
966:             IF loc_lProsseguir
967:                 IF VARTYPE(go_4c_Sistema) = "O" AND PEMSTATUS(go_4c_Sistema, "ControlaImp", 5)
968:                     go_4c_Sistema.ControlaImp = .F.
969:                 ENDIF
970: 
971:                 THIS.FormParaRelatorio()
972: 
973:                 IF !THIS.this_oRelatorio.Imprimir()
974:                     IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
975:                         MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Imprimir")
976:                     ENDIF
977:                 ENDIF
978:             ENDIF
979:         CATCH TO loc_oErro
980:             MsgErro(loc_oErro.Message + CHR(13) + ;
981:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
982:                 "Procedure: " + loc_oErro.Procedure, "Formsigrepca.BtnImprimirClick")
983:         ENDTRY
984:     ENDPROC
985: 
986:     *--------------------------------------------------------------------------
987:     * BtnDocumentoClick - Buttons(3) ("Arquivos Email"), ramo "This.Value = 3"
988:     *   do btnReport.Click legado:
989:     *       lcTabela = Alias()
990:     *       Thisform.pcArqEmail = []
991:     *       Do form SigPrPdf With thisform        -> aqui: PUTFILE()
992:     *       Select (lcTabela)
993:     *       If !Empty(Thisform.pcArqEmail)
994:     *           If File(...) And Messagebox([Ja existe o arquivo ...],4+32+256) = 7
995:     *               Return .f.
996:     *           Endif
997:     *           If Inlist(Lower(Alltrim(JustExt(...))),[xls],[txt])
998:     *               ThisForm.DocumentoExcel()
999:     *           Else
1000:     *               lPrintPDFCreator = fGerPDFCreator(ThisForm)
1001:     *           Endif
1002:     *       Endif
1003:     *   O preparo dos dados vem antes (o Processamento do legado roda para os
1004:     *   tres ramos), e aqui ele eh explicito porque a exportacao acontece no
1005:     *   FORM e nao no BO - DocumentoExcel eh metodo do frmrelatorio, nao do
1006:     *   relatorio em si.
1007:     *   PUBLIC de proposito: ligado por BINDEVENT (regra CLAUDE.md #3).
1008:     *--------------------------------------------------------------------------
1009:     PROCEDURE BtnDocumentoClick()
1010:         LOCAL loc_oErro, loc_lProsseguir, loc_cCursor, loc_cExt
1011: 
1012:         loc_lProsseguir = .T.
1013:         loc_cCursor     = ""
1014: 
1015:         TRY
1016:             IF !THIS.this_lAcExcel
1017:                 MsgAviso("Acesso negado " + CHR(224) + " opera" + CHR(231) + CHR(227) + ;
1018:                     "o Arquivos Email.", "Acesso")
1019:                 loc_lProsseguir = .F.
1020:             ENDIF
1021: 
1022:             IF loc_lProsseguir
1023:                 IF VARTYPE(go_4c_Sistema) = "O" AND PEMSTATUS(go_4c_Sistema, "ControlaImp", 5)
1024:                     go_4c_Sistema.ControlaImp = .F.
1025:                 ENDIF
1026: 
1027:                 THIS.FormParaRelatorio()
1028: 
1029:                 *-- Equivalente ao Processamento() que o legado roda antes de
1030:                 *   qualquer um dos tres ramos de saida
1031:                 IF !THIS.this_oRelatorio.PrepararDados()
1032:                     IF !EMPTY(THIS.this_oRelatorio.this_cMensagemErro)
1033:                         MsgErro(THIS.this_oRelatorio.this_cMensagemErro, "Arquivos Email")
1034:                     ENDIF
1035:                     loc_lProsseguir = .F.
1036:                 ENDIF
1037:             ENDIF
1038: 
1039:             *-- Legado: "If (Used() And Not Eof())" antes de usar o cursor
1040:             IF loc_lProsseguir
1041:                 loc_cCursor = THIS.this_oRelatorio.this_cCursorDados
1042:                 IF EMPTY(loc_cCursor) OR !USED(loc_cCursor) OR RECCOUNT(loc_cCursor) = 0
1043:                     MsgAviso("Nenhum registro encontrado para as op" + CHR(231) + CHR(245) + ;
1044:                         "es informadas.", "Arquivos Email")
1045:                     loc_lProsseguir = .F.
1046:                 ENDIF
1047:             ENDIF
1048: 
1049:             IF loc_lProsseguir
1050:                 SELECT (loc_cCursor)
1051:                 GO TOP
1052: 
1053:                 *-- Legado: Thisform.pcArqEmail = [] + Do form SigPrPdf
1054:                 THIS.this_cArqEmail = PUTFILE("Salvar como...", "SigRePca", "XLS")
1055: 
1056:                 IF EMPTY(THIS.this_cArqEmail)
1057:                     loc_lProsseguir = .F.
1058:                 ENDIF
1059:             ENDIF
1060: 
1061:             IF loc_lProsseguir
1062:                 IF FILE(THIS.this_cArqEmail)
1063:                     IF !MsgConfirma("J" + CHR(225) + " existe o arquivo " + ;
1064:                             ALLTRIM(THIS.this_cArqEmail) + ". Deseja continuar?", ;
1065:                             "Gera" + CHR(231) + CHR(227) + "o Arquivo")
1066:                         loc_lProsseguir = .F.
1067:                     ENDIF
1068:                 ENDIF
1069:             ENDIF
1070: 
1071:             IF loc_lProsseguir
1072:                 loc_cExt = LOWER(ALLTRIM(JUSTEXT(THIS.this_cArqEmail)))
1073:                 IF INLIST(loc_cExt, "xls", "txt")
1074:                     SELECT (loc_cCursor)
1075:                     IF THIS.DocumentoExcel()
1076:                         MsgInfo("Arquivo gerado:" + CHR(13) + ALLTRIM(THIS.this_cArqEmail), ;
1077:                             "Arquivos Email")
1078:                         THIS.this_oRelatorio.RegistrarAuditoria("ARQUIVO")
1079:                     ELSE
1080:                         MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel gravar o arquivo " + ;
1081:                             ALLTRIM(THIS.this_cArqEmail) + ".", "Arquivos Email")
1082:                     ENDIF
1083:                 ELSE
1084:                     *-- Ramo fGerPDFCreator do legado: o wrapper
1085:                     *   utils\fgerpdfcreator.prg NAO gera PDF (o PDFCreator nao
1086:                     *   foi portado). Avisar eh melhor que gravar arquivo com
1087:                     *   conteudo errado em silencio - a ausencia fica VISIVEL.
1088:                     MsgAviso("Gera" + CHR(231) + CHR(227) + "o de PDF n" + CHR(227) + ;
1089:                         "o dispon" + CHR(237) + "vel." + CHR(13) + ;
1090:                         "Informe um arquivo com extens" + CHR(227) + "o XLS ou TXT.", ;
1091:                         "Arquivos Email")
1092:                 ENDIF
1093:             ENDIF
1094:         CATCH TO loc_oErro
1095:             MsgErro(loc_oErro.Message + CHR(13) + ;
1096:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1097:                 "Procedure: " + loc_oErro.Procedure, "Formsigrepca.BtnDocumentoClick")
1098:         ENDTRY
1099:     ENDPROC
1100: 
1101:     *--------------------------------------------------------------------------
1102:     * DocumentoExcel - Porte do frmrelatorio.DocumentoExcel (framework.vcx):
1103:     *       lcExl = thisform.pcarqemail
1104:     *       If fVerificaPasta(lcExl, 2)
1105:     *           If (Lower(Alltrim(JustExt(lcExl))) = [xls])
1106:     *               Copy To (lcExl) Type Xl5
1107:     *           Else
1108:     *               Copy To (lcExl) Delimited With '' With Character ';'
1109:     *           EndIf
1110:     *       Else
1111:     *           llErr = .t.
1112:     *       EndIf
1113:     *   O "On Error llErr = .t." que cercava o Copy To no legado virou o
1114:     *   TRY/CATCH daqui (TRY tem precedencia sobre ON ERROR - regra #29).
1115:     *   Grava a area de trabalho CORRENTE, que o chamador deixa selecionada.
1116:     *--------------------------------------------------------------------------
1117:     PROTECTED FUNCTION DocumentoExcel()
1118:         LOCAL loc_cArquivo, loc_lSucesso, loc_oErro
1119: 
1120:         loc_lSucesso = .F.
1121:         loc_cArquivo = ALLTRIM(THIS.this_cArqEmail)
1122: 
1123:         TRY
1124:             IF fVerificaPasta(loc_cArquivo, 2)
1125:                 IF LOWER(ALLTRIM(JUSTEXT(loc_cArquivo))) == "xls"
1126:                     COPY TO (loc_cArquivo) TYPE XL5
1127:                 ELSE
1128:                     COPY TO (loc_cArquivo) DELIMITED WITH '' WITH CHARACTER ';'
1129:                 ENDIF
1130:                 loc_lSucesso = FILE(loc_cArquivo)
1131:             ENDIF
1132:         CATCH TO loc_oErro
1133:             MsgErro(loc_oErro.Message + CHR(13) + ;
1134:                 "Arquivo: " + loc_cArquivo, "Formsigrepca.DocumentoExcel")
1135:             loc_lSucesso = .F.
1136:         ENDTRY
1137: 
1138:         RETURN loc_lSucesso
1139:     ENDFUNC
1140: 
1141:     *--------------------------------------------------------------------------
1142:     * BtnEncerrarClick - Buttons(4), ramo "This.Value = 4" do btnReport.Click
1143:     *   legado ("ThisForm.Release"). O botao ja tem Cancel = .T., entao o ESC
1144:     *   chega aqui pelo mesmo caminho.
1145:     *   PUBLIC de proposito: ligado por BINDEVENT (regra CLAUDE.md #3).
1146:     *--------------------------------------------------------------------------
1147:     PROCEDURE BtnEncerrarClick()
1148:         THIS.Release()
1149:     ENDPROC
1150: 
1151:     *==========================================================================
1152:     * FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
1153:     *
1154:     * Os nomes desta secao sao CONTRATO DO PIPELINE (convencao dos forms CRUD),
1155:     * nao objetos do SCX legado: o SIGREPCA eh um frmrelatorio FLAT, sem pagina
1156:     * de Lista, sem grade, sem registro em edicao e sem botao de gravar - a
1157:     * SECAO 1 do dump declara apenas os 9 CheckBox e o OptionGroup OpcRel
1158:     * (cntSombra e btnReport vem da classe). Por isso cada metodo aqui eh o
1159:     * EQUIVALENTE FUNCIONAL do que o nome significa neste tipo de tela, e
1160:     * nenhum deles inventa botao, campo ou lista que o legado nao tem (PILAR 1).
1161:     *
1162:     * FONTE UNICA em todos: os que tem equivalente exato DELEGAM ao handler ja
1163:     * portado nas fases anteriores em vez de duplicar o corpo - duas copias
1164:     * divergiriam no primeiro ajuste de opcao (CLAUDE.md #44, item 6).
1165:     *==========================================================================
1166: 
1167:     *--------------------------------------------------------------------------
1168:     * BtnBuscarClick - Em form REPORT, "buscar" eh GERAR o resultado na tela
1169:     *   O legado nao tem botao de busca, e nao teria o que filtrar por
1170:     *   digitacao: os produtos chegam marcados no CrImagens do form chamador e
1171:     *   as opcoes de saida sao os CheckBox / OptionGroup desta pagina. O
1172:     *   equivalente funcional eh o botao 1 do btnReport, que roda o
1173:     *   Processamento e exibe o resultado em preview.
1174:     *--------------------------------------------------------------------------
1175:     PROCEDURE BtnBuscarClick()
1176:         THIS.BtnVisualizarClick()
1177:     ENDPROC
1178: 
1179:     *--------------------------------------------------------------------------
1180:     * BtnSalvarClick - Em form REPORT equivale a Imprimir
1181:     *   O SIGREPCA nao persiste registro nenhum: le SigCdPam / SigCdEmp /
1182:     *   SigMv* e monta cursores de impressao. "Materializar" o relatorio eh
1183:     *   imprimi-lo, entao delega ao handler do botao 2, que ja respeita o
1184:     *   controle de acesso lAcImprimir do btnReport.Init legado.
1185:     *--------------------------------------------------------------------------
1186:     PROCEDURE BtnSalvarClick()
1187:         THIS.BtnImprimirClick()
1188:     ENDPROC
1189: 
1190:     *--------------------------------------------------------------------------
1191:     * BtnCancelarClick - Abandona a GERACAO em curso, sem apagar as opcoes
1192:     *
1193:     *   Em CRUD o Cancelar abandona a edicao do registro; aqui nao existe
1194:     *   registro em edicao. O que ele descarta eh o RESIDUO da tentativa
1195:     *   anterior: a mensagem de erro no form E no BO (senao uma falha antiga
1196:     *   reaparece num acionamento seguinte que falhe sem preencher a propria
1197:     *   mensagem) e o nome do arquivo de saida escolhido no botao 3.
1198:     *
1199:     *   NAO chama LimparCampos(): as opcoes de impressao sao a escolha que o
1200:     *   usuario acabou de fazer, e zera-las no Cancelar devolveria a tela ao
1201:     *   default (opcao 9, CheckBox todos desmarcados) sem que ele pedisse -
1202:     *   mesmo raciocinio da regra #50, nunca descartar o que o usuario
1203:     *   informou. Quem reseta eh LimparCampos, no reuso da instancia.
1204:     *
1205:     *   NAO fecha o form: a saida eh o botao 4 (Encerrar / ESC), UNICA saida
1206:     *   desta tela (TitleBar = 0, ControlBox = .F.) - juntar as duas coisas
1207:     *   tiraria do usuario a chance de tentar de novo.
1208:     *--------------------------------------------------------------------------
1209:     PROCEDURE BtnCancelarClick()
1210:         LOCAL loc_oErro
1211: 
1212:         TRY
1213:             THIS.this_cMensagemErro = ""
1214:             THIS.this_cArqEmail     = ""
1215:             IF VARTYPE(THIS.this_oRelatorio) = "O"
1216:                 THIS.this_oRelatorio.this_cMensagemErro = ""
1217:             ENDIF
1218: 
1219:             THIS.CarregarLista()
1220:             THIS.AjustarBotoesPorModo()
1221: 
1222:             *-- SetFocus so com o controle habilitado E visivel: em controle
1223:             *   desabilitado o SetFocus estoura erro de runtime, e
1224:             *   HabilitarCampos(.F.) deixa exatamente esse estado
1225:             IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
1226:                 IF THIS.cmg_4c_Botoes.Buttons(1).Enabled AND ;
1227:                    THIS.cmg_4c_Botoes.Buttons(1).Visible
1228:                     THIS.cmg_4c_Botoes.Buttons(1).SetFocus()
1229:                 ENDIF
1230:             ENDIF
1231:         CATCH TO loc_oErro
1232:             MsgErro(loc_oErro.Message + CHR(13) + ;
1233:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1234:                 "Procedure: " + loc_oErro.Procedure, "Formsigrepca.BtnCancelarClick")
1235:         ENDTRY
1236:     ENDPROC
1237: 
1238:     *--------------------------------------------------------------------------
1239:     * HabilitarCampos - Chaveia as opcoes de impressao e os botoes de geracao
1240:     *
1241:     *   "Campos" desta tela sao os 9 CheckBox e o OptionGroup OpcRel; junto com
1242:     *   eles chaveiam os tres botoes que GERAM o relatorio.
1243:     *
1244:     *   O default do parametro AUSENTE eh .T. e vem de PCOUNT(), NUNCA so de
1245:     *   VARTYPE: em VFP9 parametro logico nao passado chega como .F. LOGICO,
1246:     *   entao VARTYPE(par_lHabilitar) = "L" eh verdade tambem na chamada sem
1247:     *   argumento e o .F. do ausente venceria o default - HabilitarCampos()
1248:     *   (a chamada que o harness de teste faz) DESABILITARIA a tela inteira,
1249:     *   sem erro e sem log.
1250:     *
1251:     *   Mexe em Enabled, NUNCA em Visible: a visibilidade dos CheckBox eh
1252:     *   regra de negocio do OpcRel.InteractiveChange legado (cada opcao de
1253:     *   relatorio expoe um subconjunto, gated por fChecaAcesso) e
1254:     *   OpcRelInteractiveChange eh a fonte unica dela.
1255:     *
1256:     *   Buttons(2) / Buttons(3) ficam limitados pelo controle de acesso
1257:     *   resolvido em ConfigurarEventosBotoes (lAcImprimir / lAcExcel do
1258:     *   btnReport.Init legado): religa-los aqui sem o AND burlaria o
1259:     *   fChecaAcesso. Buttons(4) (Encerrar / ESC) fica FORA do chaveamento -
1260:     *   eh a unica saida do dialogo e desabilita-lo trancaria o usuario na tela.
1261:     *--------------------------------------------------------------------------
1262:     PROCEDURE HabilitarCampos(par_lHabilitar)
1263:         LOCAL loc_lHab, loc_oPag, loc_oErro
1264: 
1265:         TRY
1266:             loc_lHab = .T.
1267:             IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
1268:                 loc_lHab = par_lHabilitar
1269:             ENDIF
1270: 
1271:             THIS.SetAll("Enabled", loc_lHab, "Checkbox")
1272: 
1273:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
1274:                 loc_oPag = THIS.pgf_4c_Paginas.Page1
1275:                 IF PEMSTATUS(loc_oPag, "obj_4c_OpcRel", 5)
1276:                     loc_oPag.obj_4c_OpcRel.Enabled = loc_lHab
1277:                 ENDIF
1278:             ENDIF
1279: 
1280:             IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
1281:                 THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lHab
1282:                 THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lHab AND THIS.this_lAcImprimir
1283:                 THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lHab AND THIS.this_lAcExcel
1284:                 THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
1285:             ENDIF
1286:         CATCH TO loc_oErro
1287:             MsgErro(loc_oErro.Message + CHR(13) + ;
1288:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1289:                 "Procedure: " + loc_oErro.Procedure, "Formsigrepca.HabilitarCampos")
1290:         ENDTRY
1291:     ENDPROC
1292: 
1293:     *--------------------------------------------------------------------------
1294:     * LimparCampos - Devolve a tela ao estado de RECEM-ABERTA
1295:     *
1296:     *   Reproduz o fim do Init legado: OpcRel.Value = 9 ("Imagem c/ Codigo de
1297:     *   Barra", valor declarado no SCX) seguido de ".OpcRel.InteractiveChange()",
1298:     *   que eh quem zera os CheckBox (SetAll "Value", 0) e recalcula quais
1299:     *   ficam visiveis. Chamar o InteractiveChange em vez de desmarcar um a um
1300:     *   mantem essa regra num lugar so.
1301:     *
1302:     *   Zera tambem a mensagem de erro e o arquivo de saida, no form e no BO, e
1303:     *   devolve as opcoes do BO ao default - assim a instancia pode ser REUSADA
1304:     *   pelo chamador sem herdar a escolha do acionamento anterior.
1305:     *
1306:     *   PROTECTED EXPLICITO: FormBase declara LimparCampos como PROTECTED e em
1307:     *   VFP9 a subclasse NAO alarga escopo herdado (regra #51) - omitir o
1308:     *   modificador nao tornaria o metodo publico, so esconderia que ele
1309:     *   continua protegido.
1310:     *--------------------------------------------------------------------------
1311:     PROTECTED PROCEDURE LimparCampos()
1312:         LOCAL loc_oPag, loc_oErro
1313: 
1314:         TRY
1315:             THIS.this_cMensagemErro = ""
1316:             THIS.this_cArqEmail     = ""
1317: 
1318:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
1319:                 loc_oPag = THIS.pgf_4c_Paginas.Page1
1320:                 IF PEMSTATUS(loc_oPag, "obj_4c_OpcRel", 5)
1321:                     loc_oPag.obj_4c_OpcRel.Value = 9
1322:                     THIS.OpcRelInteractiveChange()
1323:                 ENDIF
1324:             ENDIF
1325: 
1326:             IF VARTYPE(THIS.this_oRelatorio) = "O"
1327:                 WITH THIS.this_oRelatorio
1328:                     .this_cMensagemErro  = ""
1329:                     .this_nTipoRelatorio = 9
1330:                     .this_lImpVenda      = .F.
1331:                     .this_lImpCompo      = .F.
1332:                     .this_lImpCusto      = .F.
1333:                     .this_lImpRef        = .F.
1334:                     .this_lDesc          = .F.
1335:                     .this_lPeso          = .F.
1336:                     .this_lImpFor        = .F.
1337:                     .this_lImpObs        = .F.
1338:                     .this_lCompo         = .F.
1339:                 ENDWITH
1340:             ENDIF
1341:         CATCH TO loc_oErro
1342:             MsgErro(loc_oErro.Message + CHR(13) + ;
1343:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1344:                 "Procedure: " + loc_oErro.Procedure, "Formsigrepca.LimparCampos")
1345:         ENDTRY
1346:     ENDPROC
1347: 
1348:     *--------------------------------------------------------------------------
1349:     * CarregarLista - Repinta a pagina de opcoes de impressao
1350:     *   Este form nao tem grade de lista (o dump do SIGREPCA nao declara Grid
1351:     *   nenhum - frmrelatorio FLAT de 800x300), entao nao ha cursor de lista a
1352:     *   recarregar: o equivalente eh repintar a pagina, que eh o que o pipeline
1353:     *   espera depois de uma operacao generica. Devolve .T. / .F. para o
1354:     *   chamador saber se a pagina existia.
1355:     *
1356:     *   PUBLIC de proposito: TesteAutomatico.prg chama THIS.oForm.CarregarLista()
1357:     *   de FORA da classe (regra #3) - PROTECTED falharia em runtime com
1358:     *   "Property CARREGARLISTA is not found".
1359:     *--------------------------------------------------------------------------
1360:     PROCEDURE CarregarLista()
1361:         LOCAL loc_lSucesso, loc_oErro
1362: 
1363:         loc_lSucesso = .F.
1364:         TRY
1365:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
1366:                 THIS.pgf_4c_Paginas.Pages(1).Refresh()
1367:                 THIS.pgf_4c_Paginas.Refresh()
1368:                 loc_lSucesso = .T.
1369:             ENDIF
1370:         CATCH TO loc_oErro
1371:             MsgErro(loc_oErro.Message + CHR(13) + ;
1372:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1373:                 "Procedure: " + loc_oErro.Procedure, "Formsigrepca.CarregarLista")
1374:         ENDTRY
1375:         RETURN loc_lSucesso
1376:     ENDPROC
1377: 
1378:     *--------------------------------------------------------------------------
1379:     * AjustarBotoesPorModo - Estado dos 4 botoes do btnReport
1380:     *   Form REPORT nao tem modo de edicao (nao ha INCLUIR / ALTERAR / EXCLUIR
1381:     *   nesta tela), entao o que define o estado eh (a) existir BO a quem
1382:     *   delegar e (b) o controle de acesso lAcImprimir / lAcExcel do
1383:     *   btnReport.Init legado. Como o BO eh criado no InicializarForm e so eh
1384:     *   zerado no Destroy, na pratica o estado reproduz o do legado, que nao
1385:     *   chaveia botao nenhum depois do Init (PILAR 1).
1386:     *   Buttons(4) (Encerrar / ESC) sempre habilitado: unica saida do dialogo.
1387:     *
1388:     *   PUBLIC pelo mesmo motivo de CarregarLista (regra #3).
1389:     *--------------------------------------------------------------------------
1390:     PROCEDURE AjustarBotoesPorModo()
1391:         LOCAL loc_lTemBO, loc_oErro
1392: 
1393:         TRY
1394:             loc_lTemBO = (VARTYPE(THIS.this_oRelatorio) = "O")
1395:             IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
1396:                 THIS.cmg_4c_Botoes.Buttons(1).Enabled = loc_lTemBO
1397:                 THIS.cmg_4c_Botoes.Buttons(2).Enabled = loc_lTemBO AND THIS.this_lAcImprimir
1398:                 THIS.cmg_4c_Botoes.Buttons(3).Enabled = loc_lTemBO AND THIS.this_lAcExcel
1399:                 THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
1400:             ENDIF
1401:         CATCH TO loc_oErro
1402:             MsgErro(loc_oErro.Message + CHR(13) + ;
1403:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1404:                 "Procedure: " + loc_oErro.Procedure, "Formsigrepca.AjustarBotoesPorModo")
1405:         ENDTRY
1406:     ENDPROC
1407: 
1408:     *--------------------------------------------------------------------------
1409:     * FormParaBO - Tela -> BO. Em REPORT sao as OPCOES, nao campos de registro
1410:     *   FONTE UNICA: delega para FormParaRelatorio(), que eh o funil usado
1411:     *   pelos tres botoes de geracao (Visualizar / Imprimir / Arquivos Email) e
1412:     *   transcreve o bloco de leitura de controles do "processamento" legado.
1413:     *   Duplicar as atribuicoes aqui faria as duas copias divergirem na
1414:     *   primeira opcao nova.
1415:     *
1416:     *   PROTECTED EXPLICITO: FormBase declara FormParaBO como PROTECTED e em
1417:     *   VFP9 a subclasse NAO alarga escopo herdado (regra #51).
1418:     *--------------------------------------------------------------------------
1419:     PROTECTED PROCEDURE FormParaBO()
1420:         THIS.FormParaRelatorio()
1421:     ENDPROC
1422: 
1423:     *--------------------------------------------------------------------------
1424:     * BOParaForm - BO -> tela. Contrapartida EXATA de FormParaRelatorio
1425:     *
1426:     *   Recoloca nos controles as opcoes guardadas no BO: this_nTipoRelatorio
1427:     *   volta para o OpcRel e as 9 properties logicas voltam para os CheckBox
1428:     *   correspondentes. Serve para manter as duas pontas em sincronia quando o
1429:     *   BO normaliza alguma opcao, e eh a volta exata do que FormParaRelatorio
1430:     *   levou.
1431:     *
1432:     *   ORDEM OBRIGATORIA: OpcRel.Value primeiro, depois
1433:     *   OpcRelInteractiveChange() (que recalcula a visibilidade e ZERA todos os
1434:     *   CheckBox) e so entao os valores dos CheckBox - invertido, o
1435:     *   InteractiveChange apagaria o que acabou de ser restaurado.
1436:     *
1437:     *   CheckBox INVISIVEL na opcao corrente recebe 0, nunca o valor guardado:
1438:     *   o legado trata invisivel como "nao se aplica a esta opcao", e o proprio
1439:     *   InteractiveChange dele so religa chkImpVenda / ChkPeso quando estao
1440:     *   visiveis. CheckBox.Value eh NUMERICO (0/1) e as properties do BO sao
1441:     *   LOGICAS, por isso o IIF devolve 1/0 e nao .T. / .F.
1442:     *
1443:     *   PROTECTED EXPLICITO pelo mesmo motivo de FormParaBO.
1444:     *--------------------------------------------------------------------------
1445:     PROTECTED PROCEDURE BOParaForm()
1446:         LOCAL loc_oBO, loc_oPag, loc_nTipo, loc_oErro
1447: 
1448:         TRY
1449:             loc_oBO = THIS.this_oRelatorio
1450:             IF VARTYPE(loc_oBO) = "O" AND VARTYPE(THIS.pgf_4c_Paginas) = "O"
1451:                 loc_oPag = THIS.pgf_4c_Paginas.Page1
1452: 
1453:                 IF PEMSTATUS(loc_oPag, "obj_4c_OpcRel", 5)
1454:                     *-- OptionGroup eh 1-based: valor fora de 1..ButtonCount
1455:                     *   volta ao default do legado (9)
1456:                     loc_nTipo = loc_oBO.this_nTipoRelatorio
1457:                     IF !BETWEEN(loc_nTipo, 1, loc_oPag.obj_4c_OpcRel.ButtonCount)
1458:                         loc_nTipo = 9
1459:                     ENDIF
1460:                     loc_oPag.obj_4c_OpcRel.Value = loc_nTipo
1461: 
1462:                     *-- Recalcula a visibilidade (e zera os CheckBox) ANTES de
1463:                     *   restaurar os valores
1464:                     THIS.OpcRelInteractiveChange()
1465:                 ENDIF
1466: 
1467:                 WITH loc_oPag
1468:                     .chk_4c_ChkImpVenda.Value = IIF(.chk_4c_ChkImpVenda.Visible AND loc_oBO.this_lImpVenda, 1, 0)
1469:                     .chk_4c_ChkImpCompo.Value = IIF(.chk_4c_ChkImpCompo.Visible AND loc_oBO.this_lImpCompo, 1, 0)
1470:                     .chk_4c_ChkImpCusto.Value = IIF(.chk_4c_ChkImpCusto.Visible AND loc_oBO.this_lImpCusto, 1, 0)
1471:                     .chk_4c_ChkImpRef.Value   = IIF(.chk_4c_ChkImpRef.Visible   AND loc_oBO.this_lImpRef,   1, 0)
1472:                     .chk_4c_ChkDesc.Value     = IIF(.chk_4c_ChkDesc.Visible     AND loc_oBO.this_lDesc,     1, 0)
1473:                     .chk_4c_ChkPeso.Value     = IIF(.chk_4c_ChkPeso.Visible     AND loc_oBO.this_lPeso,     1, 0)
1474:                     .chk_4c_ChkImpFor.Value   = IIF(.chk_4c_ChkImpFor.Visible   AND loc_oBO.this_lImpFor,   1, 0)
1475:                     .chk_4c_ChkImpObs.Value   = IIF(.chk_4c_ChkImpObs.Visible   AND loc_oBO.this_lImpObs,   1, 0)
1476:                     .chk_4c_Chk_compo.Value   = IIF(.chk_4c_Chk_compo.Visible   AND loc_oBO.this_lCompo,    1, 0)
1477:                 ENDWITH
1478: 
1479:                 THIS.this_cMensagemErro = loc_oBO.this_cMensagemErro
1480:             ENDIF
1481:         CATCH TO loc_oErro
1482:             MsgErro(loc_oErro.Message + CHR(13) + ;
1483:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1484:                 "Procedure: " + loc_oErro.Procedure, "Formsigrepca.BOParaForm")
1485:         ENDTRY
1486:     ENDPROC
1487: 
1488:     *--------------------------------------------------------------------------
1489:     * AlternarPagina - Funil unico de ativacao de pagina do PageFrame.
1490:     *   O legado eh FLAT (frmrelatorio sem PageFrame nenhum), entao o
1491:     *   pgf_4c_Paginas deste form tem PageCount = 1 e toda pagina valida
1492:     *   resolve para a Page1 de opcoes de impressao. Concentrar aqui o
1493:     *   Visible + ActivePage garante que a pagina fique pintada em cada
1494:     *   caminho que troca de pagina (ConfigurarPageFrame e os handlers das
1495:     *   fases seguintes), em vez de cada chamador repetir o par.
1496:     *   PUBLIC de proposito: o harness de teste automatico chama
1497:     *   THIS.oForm.AlternarPagina() de fora da classe (regra #3).
1498:     *--------------------------------------------------------------------------
1499:     PROCEDURE AlternarPagina(par_nPagina)
1500:         LOCAL loc_nPagina, loc_nTotal
1501: 
1502:         IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
1503:             RETURN
1504:         ENDIF
1505: 
1506:         loc_nTotal  = THIS.pgf_4c_Paginas.PageCount
1507:         loc_nPagina = IIF(VARTYPE(par_nPagina) = "N", par_nPagina, 1)
1508:         IF loc_nPagina < 1 OR loc_nPagina > loc_nTotal
1509:             loc_nPagina = 1
1510:         ENDIF
1511: 
1512:         THIS.pgf_4c_Paginas.Visible    = .T.
1513:         THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
1514:     ENDPROC
1515: 
1516:     *--------------------------------------------------------------------------
1517:     * Destroy - Libera a referencia ao BO (Custom - NUNCA .Release(), regra #1)
1518:     *--------------------------------------------------------------------------
1519:     PROCEDURE Destroy()
1520:         IF VARTYPE(THIS.this_oRelatorio) = "O"
1521:             THIS.this_oRelatorio = .NULL.
1522:         ENDIF
1523:         DODEFAULT()
1524:     ENDPROC
1525: 
1526: ENDDEFINE


### BO (C:\4c\projeto\app\classes\sigrepcaBO.prg):
*==============================================================================
* SIGREPCABO.PRG
* Business Object para Relatorio de Impressoes (Etiquetas/Composicao de Produto)
*
* Herda de: RelatorioBase
* Form: Formsigrepca.prg
* Relatorio original: sigrepca.SCX / SigRePca.FRX (+ SigRePcd/Pcs/Pcb/Pcr/Pcz/
*   Pcg/Pcx/Pcy/Pc3.FRX, conforme a opcao escolhida em this_nTipoRelatorio)
*==============================================================================

DEFINE CLASS sigrepcaBO AS RelatorioBase

    *-- Identificacao do relatorio
    this_cTituloRelatorio   = ""

    *-- Parametros de entrada (Init legado: Lparameters pOpe, pNum, pEmp)
    this_cOperacao          = ""
    this_nNumero            = 0
    this_cEmpresa           = ""

    *-- Cursor de filtro (crCab5 no legado - preservado p/ as queries de SigMv*)
    this_cCursorFiltro      = "crCab5"

    *-- Opcao de relatorio (OpcRel.Value: 1 a 10)
    this_nTipoRelatorio     = 9

    *-- Checkboxes de opcoes de impressao (ThisForm.chkXxx.Value)
    this_lImpVenda          = .F.
    this_lImpCusto          = .F.
    this_lImpCompo          = .F.
    this_lImpRef            = .F.
    this_lDesc              = .F.
    this_lPeso              = .F.
    this_lImpFor            = .F.
    this_lImpObs            = .F.
    this_lCompo             = .F.

    *-- Cursor principal gerado por PrepararDados (varia conforme this_nTipoRelatorio)
    this_cCursorDados       = ""

    *-- Parametros carregados de SigCdPam/SigCdEmp (CarregarParametrosEtiqueta)
    this_cMoedaEtiqueta     = ""
    this_cNomeEmpresa       = ""

    *--------------------------------------------------------------------------
    * Init - Recebe os parametros de filtro (Operacao/Numero/Empresa) e monta
    *   o cursor crCab5, preservando o nome e as colunas do legado para as
    *   queries de SigMvCab/SigMvItn feitas nas fases seguintes.
    *--------------------------------------------------------------------------
    PROCEDURE Init(par_cOperacao, par_nNumero, par_cEmpresa)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        THIS.this_cTabela          = ""
        THIS.this_cCampoChave      = ""
        THIS.this_cTituloRelatorio = "Impress" + CHR(245) + "es"

        THIS.this_cOperacao = IIF(TYPE("par_cOperacao") = "C", par_cOperacao, "")
        THIS.this_nNumero   = IIF(TYPE("par_nNumero") = "N", par_nNumero, 0)
        THIS.this_cEmpresa  = IIF(TYPE("par_cEmpresa") = "C", par_cEmpresa, "")

        TRY
            IF USED(THIS.this_cCursorFiltro)
                USE IN (THIS.this_cCursorFiltro)
            ENDIF

            CREATE CURSOR (THIS.this_cCursorFiltro) (Emps C(3), Dopes C(20), Numes N(6))

            INSERT INTO (THIS.this_cCursorFiltro) (Dopes, Numes, Emps) ;
                VALUES (THIS.this_cOperacao, THIS.this_nNumero, THIS.this_cEmpresa)

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "sigrepcaBO.Init")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        IF !loc_lSucesso
            RETURN .F.
        ENDIF

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera o cursor de filtro e todos os cursores de processamento
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED(THIS.this_cCursorFiltro)
            USE IN (THIS.this_cCursorFiltro)
        ENDIF
        IF !EMPTY(THIS.this_cCursorDados) AND USED(THIS.this_cCursorDados)
            USE IN (THIS.this_cCursorDados)
        ENDIF
        THIS.FecharCursoresProcessamento()
        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * FecharCursoresProcessamento - Fecha todos os cursores intermediarios
    * abertos por ExecutarProcessamento/MontarComposicao/MontarRelacaoSimplificada.
    * CrImagens NAO eh fechado aqui - pertence ao chamador (tela que seleciona
    * os produtos e abre este relatorio), nao a este BO.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE FecharCursoresProcessamento()
        LOCAL loc_aCursores, loc_nI

        loc_aCursores = "crMemo,CsCabecalho,Tmp_Imgs,Tmp_Compos,CrCompo,CrCompo1,CrCompo2," + ;
            "CrBranco,crImpressao,crTmpGru,LocalLin,LocalGru,LocalEestI,LocalEest,LocalOpe," + ;
            "crSigCdProObs,cursor_4c_SigRepCaPam,cursor_4c_SigRepCaEmp,cursor_4c_SigRepCaCot"

        FOR loc_nI = 1 TO GETWORDCOUNT(loc_aCursores, ",")
            IF USED(GETWORDNUM(loc_aCursores, loc_nI, ","))
                USE IN (GETWORDNUM(loc_aCursores, loc_nI, ","))
            ENDIF
        ENDFOR
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarParametrosEtiqueta - Le SigCdPam.moedetqs (moeda das etiquetas,
    * equivalente a crSigCdPam.MoedEtqs no legado) e SigCdEmp.razas (nome da
    * empresa informada no Init). SigCdPam e tabela de UMA linha, sem filtro
    * de empresa.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CarregarParametrosEtiqueta()
        LOCAL loc_nResultado

        IF USED("cursor_4c_SigRepCaPam")
            USE IN cursor_4c_SigRepCaPam
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, "SELECT moedetqs FROM SigCdPam", "cursor_4c_SigRepCaPam")

        IF loc_nResultado >= 0 AND USED("cursor_4c_SigRepCaPam") AND RECCOUNT("cursor_4c_SigRepCaPam") > 0
            SELECT cursor_4c_SigRepCaPam
            GO TOP
            THIS.this_cMoedaEtiqueta = ALLTRIM(TratarNulo(moedetqs, ""))
            USE IN cursor_4c_SigRepCaPam
        ELSE
            THIS.this_cMensagemErro = "Par" + CHR(226) + "metros do sistema (SigCdPam) n" + CHR(227) + "o encontrados."
            RETURN .F.
        ENDIF

        THIS.this_cNomeEmpresa = ""
        IF !EMPTY(THIS.this_cEmpresa)
            IF USED("cursor_4c_SigRepCaEmp")
                USE IN cursor_4c_SigRepCaEmp
            ENDIF
            SQLEXEC(gnConnHandle, "SELECT razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(THIS.this_cEmpresa), "cursor_4c_SigRepCaEmp")
            IF USED("cursor_4c_SigRepCaEmp") AND RECCOUNT("cursor_4c_SigRepCaEmp") > 0
                SELECT cursor_4c_SigRepCaEmp
                GO TOP
                THIS.this_cNomeEmpresa = ALLTRIM(TratarNulo(razas, ""))
            ENDIF
            IF USED("cursor_4c_SigRepCaEmp")
                USE IN cursor_4c_SigRepCaEmp
            ENDIF
        ENDIF

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterCotacao - Cotacao da moeda, na data informada, em SigCdCot.
    * Equivalente a fBuscarCotacao(par_cMoeda, par_dData, poDataMgr) do legado.
    * Retorna 0 quando nao ha cotacao lancada - quem consome (ConverterValorMoeda)
    * e' responsavel por neutralizar o zero antes de dividir.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterCotacao(par_cMoeda, par_dData)
        LOCAL loc_nCotacao, loc_cMoeda, loc_dData, loc_cSQL, loc_nResultado
        loc_nCotacao = 0
        loc_cMoeda   = ALLTRIM(NVL(par_cMoeda, ""))
        loc_dData    = IIF(EMPTY(par_dData), DATE(), par_dData)

        IF EMPTY(loc_cMoeda)
            RETURN loc_nCotacao
        ENDIF

        IF USED("cursor_4c_SigRepCaCot")
            USE IN cursor_4c_SigRepCaCot
        ENDIF

        loc_cSQL = "SELECT valos, datas FROM SigCdCot WHERE cmoes = " + EscaparSQL(loc_cMoeda) + ;
            " AND datas <= " + FormatarDataSQL(loc_dData) + " ORDER BY datas DESC, horas DESC"

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRepCaCot")

        IF loc_nResultado > 0 AND USED("cursor_4c_SigRepCaCot") AND RECCOUNT("cursor_4c_SigRepCaCot") > 0
            SELECT cursor_4c_SigRepCaCot
            GO TOP
            loc_nCotacao = NVL(valos, 0)
        ENDIF

        IF USED("cursor_4c_SigRepCaCot")
            USE IN cursor_4c_SigRepCaCot
        ENDIF

        RETURN loc_nCotacao
    ENDFUNC

    *--------------------------------------------------------------------------
    * ConverterValorMoeda - Transcricao de Checagemvda (dump, linha 468-487).
    * Sem moeda de etiqueta configurada, devolve o valor/moeda original; com
    * moeda configurada, converte pela cotacao do dia. par_lRetornaValor = .T.
    * devolve o VALOR convertido; .F. devolve a MOEDA resultante.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ConverterValorMoeda(par_nValor, par_cMoedaOrigem, par_lRetornaValor)
        LOCAL loc_nValor, loc_cMoeda, loc_nCotacao, loc_nCotVen

        IF EMPTY(THIS.this_cMoedaEtiqueta)
            loc_nValor = par_nValor
            loc_cMoeda = par_cMoedaOrigem
        ELSE
            loc_nCotacao = THIS.ObterCotacao(THIS.this_cMoedaEtiqueta, DATE())
            loc_nCotVen  = THIS.ObterCotacao(par_cMoedaOrigem, DATE())
            loc_nValor = ROUND(par_nValor * IIF(loc_nCotVen = 0, 1, loc_nCotVen) / ;
                IIF(loc_nCotacao = 0, 1, loc_nCotacao), 2)
            loc_cMoeda = THIS.this_cMoedaEtiqueta
        ENDIF

        IF par_lRetornaValor
            RETURN loc_nValor
        ELSE
            RETURN loc_cMoeda
        ENDIF
    ENDFUNC

    *--------------------------------------------------------------------------
    * CursorQueryLocal - Equivalente a poDataMgr.CursorQuery(tabela, cursor,
    * campoFiltro, valorFiltro, campos). par_cCampoFiltro = .F. significa SEM
    * filtro (traz todas as linhas da tabela).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION CursorQueryLocal(par_cTabela, par_cCursor, par_cCampoFiltro, par_uValorFiltro, par_cCampos)
        LOCAL loc_cSQL, loc_nResultado

        IF USED(par_cCursor)
            USE IN (par_cCursor)
        ENDIF

        IF VARTYPE(par_cCampoFiltro) = "L"
            loc_cSQL = "SELECT " + par_cCampos + " FROM " + par_cTabela
        ELSE
            DO CASE
            CASE VARTYPE(par_uValorFiltro) = "N"
                loc_cSQL = "SELECT " + par_cCampos + " FROM " + par_cTabela + ;
                    " WHERE " + par_cCampoFiltro + " = " + FormatarNumeroSQL(par_uValorFiltro, 0)
            OTHERWISE
                loc_cSQL = "SELECT " + par_cCampos + " FROM " + par_cTabela + ;
                    " WHERE " + par_cCampoFiltro + " = " + EscaparSQL(ALLTRIM(par_uValorFiltro))
            ENDCASE
        ENDIF

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)

        RETURN (loc_nResultado >= 0 AND USED(par_cCursor))
    ENDFUNC

    *--------------------------------------------------------------------------
    * MontarCabecalho - Transcricao do bloco inicial de "processamento" (dump,
    * linha 576-602): cria crMemo (sempre vazio no legado - nunca populado) e
    * CsCabecalho, com o titulo/empresa/flags de impressao do cabecalho.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION MontarCabecalho()
        LOCAL loc_cTitulo

        IF USED("crMemo")
            USE IN crMemo
        ENDIF
        CREATE CURSOR crMemo (CPros C(14), ObsCompr M(4))

        IF USED("CsCabecalho")
            USE IN CsCabecalho
        ENDIF
        CREATE CURSOR CsCabecalho (cb_empresa C(80), cb_titulo C(80), ImpDesc L, ImpPeso L, Dopes C(20), ;
            Numes N(6), IClis C(10), RClis C(50), Conjuges C(50), Emps C(3), ;
            Obses M(4), ImpObsC L, ImpReff L)

        loc_cTitulo = IIF(THIS.this_nTipoRelatorio = 10, "Descritivo de Composi" + CHR(231) + CHR(227) + "o", "")

        INSERT INTO CsCabecalho (cb_empresa, cb_titulo, ImpDesc, ImpPeso, Emps, Dopes, Numes, ImpObsC, ImpReff) ;
            VALUES (THIS.this_cNomeEmpresa, loc_cTitulo, THIS.this_lDesc, THIS.this_lPeso, THIS.this_cEmpresa, ;
                    THIS.this_cOperacao, THIS.this_nNumero, THIS.this_lImpObs, THIS.this_lImpRef)

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * MontarCursorImagens - Transcricao do bloco Tmp_Imgs (dump, linha 604-627).
    * CrImagens e' cursor EXTERNO (populado por quem abre este relatorio, com
    * os produtos selecionados e Flag = 1) - este BO so' le.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION MontarCursorImagens()
        IF USED("Tmp_Imgs")
            USE IN Tmp_Imgs
        ENDIF

        SELECT a.cpros, a.dpros, a.linhas, a.colecoes, a.pvens, a.moevs, a.pesoms, a.moepvs, a.fvendas, a.pcuss, a.moecs, a.cbars, ;
               a.reffs, a.ifors, a.datas, a.cgrus, a.cunis, a.figjpgs, a.flag, a.tconvs, a.mconvs, a.imppreco, a.custofs, a.moecusfs, a.tpconvs, ;
               a.mpconvs, a.impcusto, a.impcompo, a.impreffor, a.ImpFor, a.dFors, 9999999999.99 AS Estoque, b.ObsCompr, 99999 AS pNum ;
          FROM CrImagens a LEFT JOIN crMemo b ON a.CPros = b.CPros ;
         WHERE a.flag = 1 ;
          INTO CURSOR Tmp_Imgs READWRITE

        SELECT Tmp_Imgs
        GO TOP
        IF EOF()
            USE IN Tmp_Imgs

            SELECT a.cpros, a.dpros, a.linhas, a.colecoes, a.pvens, a.moevs, a.pesoms, a.moepvs, a.fvendas, a.pcuss, a.moecs, a.cbars, ;
                   a.reffs, a.ifors, a.datas, a.cgrus, a.cunis, a.figjpgs, a.flag, a.tconvs, a.mconvs, a.imppreco, a.custofs, a.moecusfs, a.tpconvs, ;
                   a.mpconvs, a.impcusto, a.impcompo, a.impreffor, a.ImpFor, a.dFors, 9999999999.99 AS Estoque, b.ObsCompr, 99999 AS pNum ;
              FROM CrImagens a LEFT JOIN crMemo b ON a.CPros = b.CPros ;
              INTO CURSOR Tmp_Imgs READWRITE
        ENDIF

        UPDATE Tmp_Imgs SET Estoque = 0

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * MontarComposicao - Transcricao do DO CASE de composicao (dump, linha
    * 640-806): monta Tmp_Compos (SigPrCpo) e, conforme this_nTipoRelatorio,
    * a coluna CpComps/uni1..uni4 de crCompo. Indexa e relaciona com Tmp_Imgs.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION MontarComposicao()
        LOCAL loc_cPro, loc_cQtd, loc_nI, loc_cCpro, loc_nQtd, loc_cQtdIdx, ;
              loc_cUni1, loc_cUni2, loc_cUni3

        IF USED("Tmp_Compos")
            USE IN Tmp_Compos
        ENDIF
        IF USED("CrCompo")
            USE IN CrCompo
        ENDIF

        IF SQLEXEC(gnConnHandle, "SELECT a.cpros, a.unicompos, a.etiqs, a.qtds, a.qtscons, a.mats, a.obscompos, a.DCompos " + ;
                "FROM SigPrCpo a", "Tmp_Compos") < 0
            THIS.this_cMensagemErro = "Erro ao carregar composi" + CHR(231) + CHR(227) + "o (SigPrCpo)."
            RETURN .F.
        ENDIF

        DO CASE
        CASE THIS.this_nTipoRelatorio = 10
            SELECT p.CPros, c.DCompos, c.UniCompos, SUM(c.Qtds) AS Qtds ;
              FROM Tmp_Compos c, Tmp_Imgs p ;
             WHERE p.CPros = c.CPros AND c.Etiqs = "S" ;
             ORDER BY p.CPros, c.DCompos ;
             GROUP BY p.CPros, c.DCompos, c.UniCompos ;
              INTO CURSOR crCompo1

            CREATE CURSOR crCompo (CPros C(14), CpComps M(4))

            loc_cPro = REPLICATE(CHR(254), 14)
            SELECT crCompo1
            SCAN
                IF (loc_cPro <> crCompo1.CPros)
                    loc_cPro = crCompo1.CPros
                    INSERT INTO crCompo (CPros) VALUES (loc_cPro)
                ENDIF

                loc_cQtd = ALLTRIM(STR(crCompo1.Qtds, 9, 3))
                FOR loc_nI = 1 TO 2
                    IF (RIGHT(loc_cQtd, 1) = "0")
                        loc_cQtd = SUBSTR(loc_cQtd, 1, LEN(loc_cQtd) - 1)
                    ENDIF
                ENDFOR

                REPLACE CpComps WITH CpComps + PADR(loc_cQtd + " " + ALLTRIM(crCompo1.UniCompos) + ;
                    " - " + ALLTRIM(crCompo1.DCompos), 45) + CHR(13) IN crCompo
            ENDSCAN

            IF USED("crCompo1")
                USE IN crCompo1
            ENDIF

        CASE INLIST(THIS.this_nTipoRelatorio, 1, 2, 3, 7, 8, 9)
            SELECT c.unicompos, SUM(c.qtds) AS qtd, p.cpros, 000.000 AS qtd1, 000.000 AS qtd2, ;
                   000.000 AS qtd3, c.unicompos AS uni1, c.unicompos AS uni2, c.unicompos AS uni3 ;
              FROM Tmp_Compos c, Tmp_Imgs p ;
             WHERE p.cpros = c.cpros AND c.etiqs = "S" ;
             ORDER BY p.cpros ;
             GROUP BY 1, 3, 7, 8, 9 ;
              INTO CURSOR CrCompo2 READWRITE

            SELECT CrCompo2
            GO TOP

            loc_cCpro   = CrCompo2.cpros
            loc_nQtd    = 1
            loc_cQtdIdx = STR(loc_nQtd, 1)
            SCAN
                IF loc_cCpro <> CrCompo2.cpros
                    loc_nQtd    = 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                IF loc_nQtd < 4
                    REPLACE CrCompo2.qtd&loc_cQtdIdx WITH CrCompo2.qtd
                    REPLACE CrCompo2.uni&loc_cQtdIdx WITH CrCompo2.unicompos
                    IF loc_nQtd = 1
                        loc_cUni1 = CrCompo2.unicompos
                    ENDIF
                    IF loc_nQtd = 2
                        loc_cUni2 = CrCompo2.unicompos
                        REPLACE CrCompo2.uni1 WITH loc_cUni1
                    ENDIF
                    IF loc_nQtd = 3
                        loc_cUni3 = CrCompo2.unicompos
                        REPLACE CrCompo2.uni2 WITH loc_cUni2
                    ENDIF
                    loc_nQtd    = loc_nQtd + 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                loc_cCpro = CrCompo2.cpros
            ENDSCAN

            SELECT c.cpros, uni1, uni2, uni3, SUM(c.qtd1) AS qtd1, SUM(c.qtd2) AS qtd2, SUM(c.qtd3) AS qtd3 ;
              FROM CrCompo2 c ;
             GROUP BY 1, 2, 3, 4 ;
              INTO CURSOR CrCompo
            USE IN CrCompo2

        CASE INLIST(THIS.this_nTipoRelatorio, 4, 5)
            SELECT c.unicompos, SUM(c.qtds) AS qtds, p.colecoes AS obscompos, SUM(c.qtscons) AS qtscons, p.cpros, ;
                   SPACE(40) AS uni1, SPACE(40) AS uni2, SPACE(40) AS uni3 ;
              FROM Tmp_Compos c, Tmp_Imgs p ;
             WHERE p.cpros = c.cpros AND c.etiqs = "S" AND !EMPTY(p.colecoes) ;
             ORDER BY p.cpros ;
             GROUP BY 1, 3, 5 ;
              INTO CURSOR CrCompo1
            USE DBF("CrCompo1") ALIAS CrCompo2 AGAIN IN 0
            USE IN CrCompo1
            SELECT CrCompo2
            GO TOP

            loc_cCpro   = CrCompo2.cpros
            loc_nQtd    = 1
            loc_cQtdIdx = STR(loc_nQtd, 1)
            SCAN
                IF loc_cCpro <> CrCompo2.cpros
                    loc_nQtd    = 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                IF loc_nQtd < 4
                    REPLACE CrCompo2.uni&loc_cQtdIdx WITH (PADR(CrCompo2.obscompos, 10) + " " + ;
                        TRANSFORM(CrCompo2.qtds, "@Z 99999.999") + " " + PADR(CrCompo2.unicompos, 3) + " " + ;
                        TRANSFORM(CrCompo2.qtscons, "@Z 99999.999"))
                    IF loc_nQtd = 1
                        loc_cUni1 = (PADR(CrCompo2.obscompos, 10) + " " + TRANSFORM(CrCompo2.qtds, "@Z 99999.999") + ;
                            " " + PADR(CrCompo2.unicompos, 3) + " " + TRANSFORM(CrCompo2.qtscons, "@Z 99999.999"))
                    ENDIF
                    IF loc_nQtd = 2
                        loc_cUni2 = (PADR(CrCompo2.obscompos, 10) + " " + TRANSFORM(CrCompo2.qtds, "@Z 99999.999") + ;
                            " " + PADR(CrCompo2.unicompos, 3) + " " + TRANSFORM(CrCompo2.qtscons, "@Z 99999.999"))
                        REPLACE CrCompo2.uni1 WITH loc_cUni1
                    ENDIF
                    IF loc_nQtd = 3
                        loc_cUni3 = (PADR(CrCompo2.obscompos, 10) + " " + TRANSFORM(CrCompo2.qtds, "@Z 99999.999") + ;
                            " " + PADR(CrCompo2.unicompos, 3) + " " + TRANSFORM(CrCompo2.qtscons, "@Z 99999.999"))
                        REPLACE CrCompo2.uni2 WITH loc_cUni2
                    ENDIF
                    loc_nQtd    = loc_nQtd + 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                loc_cCpro = CrCompo2.cpros
            ENDSCAN

            SELECT c.cpros, c.uni1, c.uni2, c.uni3 ;
              FROM CrCompo2 c ;
             GROUP BY 1, 2, 3, 4 ;
              INTO CURSOR CrCompo
            USE IN CrCompo2

        CASE THIS.this_nTipoRelatorio = 6
            SELECT c.unicompos, SUM(c.qtds) AS qtds, c.mats AS obscompos, SUM(c.qtscons) AS qtscons, p.cpros, ;
                   SPACE(40) AS uni1, SPACE(40) AS uni2, SPACE(40) AS uni3, SPACE(40) AS uni4 ;
              FROM Tmp_Compos c, Tmp_Imgs p ;
             WHERE p.cpros = c.cpros AND c.etiqs = "S" ;
             ORDER BY p.cpros ;
             GROUP BY 1, 3, 5 ;
              INTO CURSOR CrCompo1

            CREATE CURSOR CrCompo2 (cpros C(14), Unicompos C(3), qtds N(8,3), uni1 C(40), ;
                Uni2 C(40), Uni3 C(40), uni4 C(40), qtscons N(8,3))
            INDEX ON cpros TAG cpros

            SELECT CrCompo1
            GO TOP
            loc_cCpro   = "  "
            loc_nQtd    = 1
            loc_cQtdIdx = STR(loc_nQtd, 1)
            SCAN
                IF loc_cCpro <> CrCompo1.cpros
                    loc_nQtd    = 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                    INSERT INTO CrCompo2 (cpros) VALUES (CrCompo1.Cpros)
                ENDIF
                IF loc_nQtd < 5 AND THIS.this_lCompo
                    REPLACE CrCompo2.uni&loc_cQtdIdx WITH (PADR(CrCompo1.obscompos, 10) + " " + ;
                        TRANSFORM(CrCompo1.qtds, "@Z 9999.999") + " " + PADR(CrCompo1.unicompos, 3) + " " + ;
                        TRANSFORM(CrCompo1.qtscons, "@Z 9999"))
                    loc_nQtd    = loc_nQtd + 1
                    loc_cQtdIdx = STR(loc_nQtd, 1)
                ENDIF
                loc_cCpro = CrCompo1.cpros
            ENDSCAN

            SELECT c.cpros, c.uni1, c.uni2, c.uni3, c.Uni4 ;
              FROM CrCompo2 c ;
             GROUP BY 1, 2, 3, 4, 5 ;
              INTO CURSOR CrCompo
            USE IN CrCompo2
            USE IN CrCompo1
        ENDCASE

        SELECT CrCompo
        INDEX ON Cpros TAG Cpros

        SELECT Tmp_Imgs
        SET RELATION TO cpros INTO CrCompo
        GO TOP

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * GerarImagensTemporarias - Transcricao do loop final de "processamento"
    * (dump, linha 811-849): converte valores/moeda de cada linha e grava a
    * foto (ou a imagem em branco) em Sys(2023)+"\TemprN.jpg", que o FRX
    * referencia pelo numero de sequencia (Tmp_Imgs.pNum).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE GerarImagensTemporarias()
        LOCAL loc_cFigJpg, loc_nNum, loc_cArquivo1, loc_nTConvs, loc_nTPConvs, ;
              loc_cMConvs, loc_cMPConvs, loc_cFoto

        loc_cFigJpg = gc_4c_CaminhoIcones + "brjpg.jpg"

        IF USED("CrBranco")
            USE IN CrBranco
        ENDIF
        CREATE CURSOR CrBranco (Branco M)
        SELECT CrBranco
        APPEND BLANK
        IF FILE(loc_cFigJpg)
            APPEND MEMO Branco FROM (loc_cFigJpg) OVERWRITE
        ENDIF

        SELECT Tmp_Imgs
        GO TOP
        loc_nNum = 1
        SCAN
            SELECT Tmp_Imgs
            loc_nTConvs  = THIS.ConverterValorMoeda(Tmp_Imgs.pvens, Tmp_Imgs.moevs, .T.)
            loc_nTPConvs = THIS.ConverterValorMoeda(Tmp_Imgs.custofs, Tmp_Imgs.moecusfs, .T.)
            loc_cMConvs  = THIS.ConverterValorMoeda(Tmp_Imgs.pvens, Tmp_Imgs.moevs, .F.)
            loc_cMPConvs = THIS.ConverterValorMoeda(Tmp_Imgs.custofs, Tmp_Imgs.moecusfs, .F.)

            SELECT Tmp_Imgs
            REPLACE Tmp_Imgs.tconvs    WITH loc_nTConvs ;
                    Tmp_Imgs.mconvs    WITH loc_cMConvs ;
                    Tmp_Imgs.tpconvs   WITH loc_nTPConvs ;
                    Tmp_Imgs.mpconvs   WITH loc_cMPConvs ;
                    Tmp_Imgs.imppreco  WITH IIF(THIS.this_lImpVenda, 1, 0) ;
                    Tmp_Imgs.impcusto  WITH IIF(THIS.this_lImpCusto, 1, 0) ;
                    Tmp_Imgs.impcompo  WITH IIF(THIS.this_lImpCompo, 1, 0) ;
                    Tmp_Imgs.impreffor WITH IIF(THIS.this_lImpRef, 1, 0) ;
                    Tmp_Imgs.ImpFor    WITH IIF(THIS.this_lImpFor, 1, 0) ;
                    Tmp_Imgs.pNum      WITH loc_nNum

            loc_cArquivo1 = SYS(2023) + "\Tempr" + ALLTRIM(STR(loc_nNum, 4)) + ".jpg"

            IF !EMPTY(Tmp_Imgs.figjpgs) AND !ISNULL(Tmp_Imgs.figjpgs) AND (LEN(ALLTRIM(Tmp_Imgs.figjpgs)) > 10)
                CLEAR RESOURCES
                loc_cFoto = STRCONV(STRTRAN(STRTRAN(STRTRAN(Tmp_Imgs.FigJpgs, ;
                    "data:image/png;base64,", ""), "data:image/jpeg;base64,", ""), "data:image/jpg;base64,", ""), 14)
                STRTOFILE(loc_cFoto, loc_cArquivo1)
            ELSE
                CLEAR RESOURCES
                IF USED("CrBranco")
                    COPY MEMO CrBranco.Branco TO (loc_cArquivo1)
                ENDIF
            ENDIF
            loc_nNum = loc_nNum + 1
        ENDSCAN
    ENDPROC

    *--------------------------------------------------------------------------
    * MontarRelacaoSimplificada - Transcricao do bloco "If (lnTpR = 5)" (dump,
    * linha 851-950): monta crImpressao enriquecido com Linha/Grande Grupo
    * (SigCdPro+SigCdLin+SigCdGrp) e, quando ha Operacao/Numero, com estoque
    * do pedido (SigMvItn) e cliente/conjuge (SigMvCab+SigCdCli).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION MontarRelacaoSimplificada()
        LOCAL loc_cQuery, loc_nResultado, loc_cEdn, loc_nTip, loc_nTvs, loc_cMvs

        IF USED("crImpressao")
            USE IN crImpressao
        ENDIF

        SELECT SPACE(10) AS Linhas, SPACE(40) AS DLinhas, SPACE(3) AS CGrus, SPACE(20) AS DGrus, SPACE(40) AS Reffs, ;
               a.CPros, a.DPros, 000000000.00 AS TConvs, SPACE(3) AS MConvs, 000000000.00 AS Qtds, b.ObsCompr ;
          FROM Tmp_Imgs a LEFT JOIN crMemo b ON a.CPros = b.CPros ;
         ORDER BY a.DPros ;
          INTO CURSOR crImpressao READWRITE

        SELECT crImpressao
        SCAN
            loc_cQuery = "SELECT a.Linhas, b.Descs AS DLinhas, a.PVens, a.MoeVs, a.Reffs " + ;
                "FROM SigCdPro a LEFT JOIN SigCdLin b ON a.Linhas = b.Linhas " + ;
                "WHERE a.CPros = " + EscaparSQL(crImpressao.CPros) + " ORDER BY a.Linhas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "LocalLin")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalLin)", "Erro")
                RETURN .F.
            ENDIF
            GO TOP IN LocalLin
            IF !EOF("LocalLin")
                loc_nTvs = THIS.ConverterValorMoeda(LocalLin.PVens, LocalLin.Moevs, .T.)
                loc_cMvs = THIS.ConverterValorMoeda(LocalLin.PVens, LocalLin.Moevs, .F.)

                REPLACE Linhas  WITH LocalLin.Linhas, ;
                        DLinhas WITH NVL(LocalLin.DLinhas, ""), ;
                        TConvs  WITH loc_nTvs, ;
                        MConvs  WITH loc_cMvs IN crImpressao
            ENDIF

            loc_cQuery = "SELECT a.CGrus, a.Reffs, b.DGrus " + ;
                "FROM SigCdPro a, SigCdGrp b " + ;
                "WHERE a.CPros = " + EscaparSQL(crImpressao.CPros) + " AND a.CGrus = b.CGrus ORDER BY a.CGrus"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "LocalGru")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalGru)", "Erro")
                RETURN .F.
            ENDIF
            GO TOP IN LocalGru
            IF !EOF("LocalGru")
                REPLACE CGrus WITH LocalGru.CGrus, ;
                        DGrus WITH LocalGru.DGrus, ;
                        Reffs WITH LocalGru.Reffs IN crImpressao
            ENDIF
        ENDSCAN

        IF !EMPTY(THIS.this_cOperacao) AND THIS.this_nNumero <> 0
            loc_cEdn = PADR(THIS.this_cEmpresa, 3) + PADR(THIS.this_cOperacao, 20) + STR(THIS.this_nNumero, 6)

            loc_cQuery = "SELECT CPros, Qtds - QtBaixas AS Qtds FROM SigMvItn WHERE EmpDopNums = " + EscaparSQL(loc_cEdn)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "LocalEestI")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalEestI)", "Erro")
                RETURN .F.
            ENDIF
            GO TOP IN LocalEestI

            IF USED("LocalEestI") AND !EOF("LocalEestI")
                SELECT LocalEestI
                SCAN
                    SELECT crImpressao
                    GO TOP
                    LOCATE FOR CPros = LocalEestI.CPros
                    IF !EOF("crImpressao")
                        REPLACE Qtds WITH LocalEestI.Qtds IN crImpressao
                    ENDIF
                ENDSCAN
            ENDIF

            loc_nTip = 1
            IF !THIS.CursorQueryLocal("SigCdOpe", "LocalOpe", "Dopes", THIS.this_cOperacao, "Caixas, Opers, COpers")
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalOpe)", "Erro")
                RETURN .F.
            ENDIF
            IF (LocalOpe.Caixas = 1 AND LocalOpe.COpers = 1) OR ;
               (LocalOpe.Caixas <> 1 AND LocalOpe.Opers <> 1)
                loc_nTip = 2
            ENDIF

            loc_cQuery = "SELECT c.RClis, c.Conjuges, a." + IIF(loc_nTip = 1, "ContaOs", "ContaDs") + " AS Contas, a.Obses " + ;
                "FROM SigMvCab a, SigCdCli c " + ;
                "WHERE a.EmpDopNums = " + EscaparSQL(loc_cEdn) + " AND a." + IIF(loc_nTip = 1, "ContaOs", "ContaDs") + ;
                " = c.IClis ORDER BY c.RClis"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cQuery, "LocalEest")
            IF loc_nResultado < 1
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - LocalEest)", "Erro")
                RETURN .F.
            ENDIF
            GO TOP IN LocalEest
            IF !EOF("LocalEest")
                REPLACE IClis    WITH LocalEest.Contas, ;
                        RClis    WITH LocalEest.RClis, ;
                        Conjuges WITH LocalEest.Conjuges, ;
                        Obses    WITH NVL(LocalEest.Obses, "") IN csCabecalho
            ENDIF
        ENDIF

        SELECT crImpressao
        INDEX ON Linhas + CGrus + DPros TAG Ordem

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * AplicarAgrupamentoGrandeGrupo - Transcricao do bloco "If (lnTpR = 9)"
    * (dump, linha 957-961): acrescenta a descricao do Grande Grupo (dGrus)
    * ao cursor final via INNER JOIN com SigCdGrp.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION AplicarAgrupamentoGrandeGrupo(par_cAlias)
        IF !THIS.CursorQueryLocal("SigCdGrp", "crTmpGru", .F., .F., "cGrus, dGrus")
            THIS.this_cMensagemErro = "Erro ao carregar Grande Grupo (SigCdGrp)."
            RETURN .F.
        ENDIF

        SELECT a.*, b.dGrus FROM &par_cAlias a INNER JOIN crTmpGru b ON b.cGrus = a.cGrus INTO CURSOR &par_cAlias READWRITE
        SELECT (par_cAlias)
        INDEX ON dGrus + dPros TAG Ordem

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * AplicarObservacoesCompra - Transcricao do bloco final de "processamento"
    * (dump, linha 963-976): le SigCdPro.ObsCompras linha a linha. A permissao
    * (fChecaAcesso/Visible) e' preocupacao do Form (PILAR 3); aqui so' o
    * criterio de dado (this_lImpObs) decide se o enriquecimento roda.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION AplicarObservacoesCompra(par_cAlias)
        LOCAL loc_cCprosObs

        SELECT (par_cAlias)
        SCAN
            loc_cCprosObs = EVALUATE(par_cAlias + ".Cpros")

            IF !THIS.CursorQueryLocal("SigCdPro", "crSigCdProObs", "cPros", loc_cCprosObs, "ObsCompras")
                MsgErro("Favor Reinicializar o Processo!!! (Falha na Conex" + CHR(227) + "o - crSigCdProObs)", "Erro")
                RETURN .F.
            ENDIF

            SELECT (par_cAlias)
            REPLACE ObsCompr WITH NVL(crSigCdProObs.ObsCompras, "")
        ENDSCAN

        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * ExecutarProcessamento - Orquestra a transcricao de "processamento"
    * (dump, linha 575-981). CrImagens tem de existir - e' populado por quem
    * abre este relatorio (tela de selecao de produtos), nao por este BO.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ExecutarProcessamento()
        LOCAL loc_cAliasFinal

        IF !USED("CrImagens")
            THIS.this_cMensagemErro = "Cursor CrImagens n" + CHR(227) + "o encontrado. Esta tela deve ser " + ;
                "aberta a partir da sele" + CHR(231) + CHR(227) + "o de produtos para impress" + CHR(227) + "o."
            RETURN .F.
        ENDIF

        IF !THIS.MontarCabecalho()
            RETURN .F.
        ENDIF

        IF !THIS.MontarCursorImagens()
            RETURN .F.
        ENDIF

        IF !THIS.MontarComposicao()
            RETURN .F.
        ENDIF

        THIS.GerarImagensTemporarias()

        IF THIS.this_nTipoRelatorio = 5
            IF !THIS.MontarRelacaoSimplificada()
                RETURN .F.
            ENDIF
            loc_cAliasFinal = "crImpressao"
        ELSE
            loc_cAliasFinal = "Tmp_Imgs"
        ENDIF

        IF THIS.this_nTipoRelatorio = 9
            IF !THIS.AplicarAgrupamentoGrandeGrupo(loc_cAliasFinal)
                RETURN .F.
            ENDIF
        ENDIF

        IF THIS.this_lImpObs
            IF !THIS.AplicarObservacoesCompra(loc_cAliasFinal)
                RETURN .F.
            ENDIF
        ENDIF

        SELECT (loc_cAliasFinal)
        GO TOP

        THIS.this_cCursorDados = loc_cAliasFinal
        RETURN .T.
    ENDFUNC

    *--------------------------------------------------------------------------
    * PrepararDados - Override de RelatorioBase. Carrega os parametros de
    * moeda/empresa e executa o processamento completo (Checagemvda+Processamento
    * do legado), deixando o cursor final em THIS.this_cCursorDados.
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            IF THIS.CarregarParametrosEtiqueta()
                loc_lSucesso = THIS.ExecutarProcessamento()
            ENDIF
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
    * ObterNomeFRX - FRX varia conforme a opcao de relatorio (OpcRel.Value no
    * legado, this_nTipoRelatorio aqui). Transcricao 1:1 dos Do Case de
    * documento/impressao/visualizacao (dump, linha 493-514/524-545/987-1008).
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ObterNomeFRX()
        DO CASE
        CASE THIS.this_nTipoRelatorio = 1
            RETURN "SigRePca"
        CASE THIS.this_nTipoRelatorio = 2
            RETURN "SigRePcd"
        CASE THIS.this_nTipoRelatorio = 3
            RETURN "SigRePcs"
        CASE THIS.this_nTipoRelatorio = 4
            RETURN "SigRePcb"
        CASE THIS.this_nTipoRelatorio = 5
            RETURN "SigRePcr"
        CASE THIS.this_nTipoRelatorio = 6
            RETURN "SigRePcz"
        CASE THIS.this_nTipoRelatorio = 7
            RETURN "SigRePcg"
        CASE THIS.this_nTipoRelatorio = 8
            RETURN "SigRePcx"
        CASE THIS.this_nTipoRelatorio = 9
            RETURN "SigRePcy"
        CASE THIS.this_nTipoRelatorio = 10
            RETURN "SigRePc3"
        ENDCASE
        RETURN "SigRePcy"
    ENDFUNC

    *--------------------------------------------------------------------------
    * LimparArquivosTemporarios - Transcricao de "DelArq = Sys(2023)+'\Tempr*.jpg'
    * / Delete File &DelArq", repetido nas 3 rotinas de saida do legado.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE LimparArquivosTemporarios()
        LOCAL loc_cPadrao
        loc_cPadrao = SYS(2023) + "\Tempr*.jpg"
        TRY
            DELETE FILE (loc_cPadrao)
        CATCH
            *-- nao ha arquivos temporarios a remover - ignora (mesmo criterio
            *   silencioso de RelatorioBase.ReportFormIsolado)
        ENDTRY
    ENDPROC

    *--------------------------------------------------------------------------
    * ExecutarSaida - Funil unico das tres saidas (PREVIEW / PRINTER_PROMPT /
    * PRINTER). Reproduz o que o btnReport.Click do frmrelatorio faz ANTES de
    * chamar Visualizacao/Impressao: "llRet = ThisForm.Processamento()" e, so
    * se deu certo, "If (Used() And Not Eof())". Sem a guarda de cursor o
    * preview abre em branco e a impressora cospe pagina vazia, sem aviso.
    * O FRX vai com CAMINHO COMPLETO (gc_4c_CaminhoReports): os .frx vivem em
    * projeto\app\reports e "REPORT FORM SigRePcy" (nome nu) procura no
    * diretorio corrente, que eh projeto\app\start.
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION ExecutarSaida(par_cModo)
        LOCAL loc_lSucesso, loc_cFRX, loc_cCursor

        loc_lSucesso = .F.

        IF THIS.PrepararDados()
            loc_cCursor = THIS.this_cCursorDados

            IF EMPTY(loc_cCursor) OR !USED(loc_cCursor) OR RECCOUNT(loc_cCursor) = 0
                MsgAviso("Nenhum registro encontrado para as op" + CHR(231) + CHR(245) + ;
                    "es informadas.", THIS.this_cTituloRelatorio)
            ELSE
                loc_cFRX = FULLPATH(gc_4c_CaminhoReports + THIS.ObterNomeFRX() + ".frx")

                IF !FILE(loc_cFRX)
                    THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + ;
                        "rio n" + CHR(227) + "o encontrado: " + loc_cFRX
                ELSE
                    SELECT (loc_cCursor)
                    GO TOP
                    loc_lSucesso = THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                ENDIF
            ENDIF
        ENDIF

        THIS.LimparArquivosTemporarios()

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Transcricao de "visualizacao" (dump, linha 986-1012):
    * prepara os dados e exibe o relatorio em preview.
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        RETURN THIS.ExecutarSaida("PREVIEW")
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Transcricao de "impressao" (dump, linha 521-549): prepara os
    * dados e imprime com a caixa de dialogo de selecao de impressora.
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        RETURN THIS.ExecutarSaida("PRINTER_PROMPT")
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirSemDialogo - Transcricao de "documento" (dump, linha 490-518):
    * prepara os dados e imprime direto na impressora padrao, sem dialogo.
    * ATENCAO: no legado esse "PROCEDURE documento" eh codigo ORFAO - o
    * btnReport.Click do frmrelatorio so o chama em linhas COMENTADAS (*!*, no
    * bloco desativado do PDFCreator), e o botao 3 ("Arquivos Email") roda
    * DocumentoExcel. Por isso o form migrado NAO liga botao nenhum aqui; o
    * metodo fica disponivel para impressao direta programatica.
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirSemDialogo()
        RETURN THIS.ExecutarSaida("PRINTER")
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
                    loc_cArquivo = SYS(5) + CURDIR() + "sigrepca_" + ;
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

