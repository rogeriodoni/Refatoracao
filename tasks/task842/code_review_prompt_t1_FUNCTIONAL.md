# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (8)
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarMat' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarMatValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDMat' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDMatValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarCmoeda' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarCmoedaValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDmoeda' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDmoedaValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LAYOUT-POSITION] Controle 'Label4' (parent: SIGCOPCP): Top original=153 vs migrado 'lbl_4c_Label4' Top=73 (diff=80px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label2' (parent: SIGCOPCP): Top original=126 vs migrado 'lbl_4c_Label2' Top=46 (diff=80px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGCOPCP): Top original=100 vs migrado 'lbl_4c_Label1' Top=20 (diff=80px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label3' (parent: SIGCOPCP): Top original=99 vs migrado 'lbl_4c_Label3' Top=19 (diff=80px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSigCoPcp.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1325 linhas total):

*-- Linhas 6 a 259:
6: *
7: * FASE 3/8 - Form - Estrutura Base
8: *   * Propriedades visuais do form (Width=768, Height=193 - exatos do original)
9: *   * Init() / InicializarForm() / Destroy()
10: *   * ConfigurarCabecalho()  (cabecalho escuro com titulo)
11: *   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Arquivos Email/Encerrar)
12: *   * ConfigurarPageFrame()  (PageFrame com 1 pagina - "Filtros")
13: *
14: * FASE 4/8 - Form - Pagina de Filtros (Page1)
15: *   * ConfigurarPaginaLista() (4 labels + 6 TextBox de filtro do SIGCOPCP)
16: *   * AlternarPagina()        (troca de pagina ativa, limitada ao PageCount)
17: *
18: * FASE 5/8 - Form - Campos Principais / BINDEVENT dos botoes
19: *   NOTA DE ESCOPO: SIGCOPCP e frmrelatorio de pagina UNICA - os 6 campos de
20: *   filtro ja foram todos adicionados na Fase 4 (nao ha Page2/Dados separada).
21: *   O trabalho real desta fase, seguindo o padrao canonico de forms REPORT
22: *   (Formsigrecrf.prg), e:
23: *   * ConfigurarPaginaDados() - BINDEVENT dos 4 botoes do cmg_4c_Botoes
24: *   * CarregarPadroesIniciais() - espelha o Init do legado (Get_Mat.Value =
25: *     crSigCdPam.Ouros / getCmoeda.Value = 'AU ', ja carregados no BO.Init)
26: *   * FormParaRelatorio()    - copia os filtros do form para o BO
27: *   * ValidarFiltrosRelatorio() - transcricao literal do Grupo_op.Click legado
28: *   * BtnVisualizarClick/BtnImprimirClick/BtnEmailClick/BtnEncerrarClick
29: *
30: * FASE 6/8 - Form - Lookups de Material (SigCdPro) e Moeda (SigCdMoe)
31: *   Legado: Get_Mat.Valid / Get_DMat.Valid (fwBuscaExt sobre SigCdPro, campos
32: *   CPros/DPros) e getCmoeda.Valid / getDmoeda.Valid (fwBuscaExt sobre
33: *   SigCdMoe, campos CMoes/DMoes). Substituido por FormBuscaAuxiliar.
34: *   * ConfigurarPaginaDados() - acrescenta BINDEVENT LostFocus (equivalente ao
35: *     Valid legado) + KeyPress(F4)/DblClick (atalho direto) nos 4 campos
36: *   * ValidarMat/ValidarDMat/ValidarCmoeda/ValidarDmoeda - espelham o Valid
37: *     de cada campo legado (busca exata -> se nao achar, abre o picker;
38: *     campo vazio -> limpa o par codigo+descricao)
39: *   * AbrirBuscaMaterial/AbrirBuscaMoeda - helper comum que instancia
40: *     FormBuscaAuxiliar (contrato this_lAchouRegistro/this_lSelecionou -
41: *     regra #37) e preenche AMBOS os campos (codigo+descricao) do par
42: *   * *LookupKeyPress/*LookupDblClick - atalho F4/duplo-clique, com guarda de
43: *     reentrancia salva/restaurada (regra #47) para nao abrir o picker 2x
44: *     quando o proprio Show() modal dispara o LostFocus do campo
45: *   NOTA: o legado restringe Get_DMat/getDmoeda via When (so digitavel quando
46: *   o campo-codigo irmao esta vazio). Nao reproduzido como bloqueio de foco -
47: *   o Valid de qualquer um dos dois campos do par ja resolve e sincroniza os
48: *   dois, entao o resultado funcional (e o dado gravado) e identico, sem
49: *   risco de foco-trap entre LostFocus/GotFocus.
50: *
51: * FASE 7/8 - Form - Eventos Principais
52: *   NOTA DE ESCOPO: a Fase 7 pede BtnIncluirClick/BtnAlterarClick/
53: *   BtnVisualizarClick/BtnExcluirClick, que sao a barra CRUD do frmcadastro.
54: *   SIGCOPCP e frmrelatorio: o dump nao tem frmcadastro, nem Grupo_Op, nem
55: *   pcEscolha, nem nenhum objeto Incluir/Alterar/Excluir - os quatro botoes
56: *   da tela sao os do btnReport (Visualizar / Imprimir / Arquivos Email /
57: *   Encerrar), e os quatro handlers correspondentes ja existem. Criar os
58: *   nomes CRUD aqui exigiria INVENTAR botao (viola o PILAR 1) ou escrever
59: *   metodo vazio (proibido pela regra de completude).
60: *   O trabalho REAL desta fase foi auditar o despacho dos 4 botoes contra o
61: *   btnReport.Click do framework e contra o dump, e corrigir dois defeitos:
62: *   * BtnEmailClick (botao 3, "Arquivos Email"/envelope) chamava
63: *     ImprimirDireto() -> REPORT FORM ... TO PRINTER: clicar no envelope
64: *     mandava o relatorio para a impressora EM SILENCIO. O "PROCEDURE
65: *     documento" do SCX, de onde isso foi transcrito, eh codigo ORFAO - no
66: *     frmrelatorio o botao 3 chama DocumentoExcel() (gera ARQUIVO) e toda
67: *     chamada a ThisForm.Documento() esta comentada (*!*). Agora chama
68: *     SigCoPcpBO.GerarExcel(), que gera o arquivo sobre o cursor do
69: *     relatorio e informa o caminho ao usuario.
70: *   * *LookupKeyPress testavam par_nKeyCode = 115 comentado como "F4". 115
71: *     eh a letra "s" (medido no VFP9: F4 = -3, F5 = -4, F1 = 28): o picker
72: *     modal abria a cada "s" digitado nos campos de descricao de Material e
73: *     de Moeda, impedindo o usuario de terminar de digitar - mesma familia
74: *     da regra #47. Corrigido para -3 nos 4 handlers.
75: *   Os demais eventos foram conferidos e estao fieis: a validacao de
76: *   periodo roda nos botoes 1/2/3 e NAO no 4 (legado: "If (This.value <> 4)")
77: *   e o botao 4 apenas encerra (legado: ThisForm.Release).
78: *
79: * FASE 8/8 - Form - Eventos Auxiliares e Consolidacao Final
80: *   NOTA DE ESCOPO: a Fase 8 pede BtnBuscarClick / BtnSalvarClick /
81: *   BtnCancelarClick / FormParaBO / BOParaForm / HabilitarCampos /
82: *   LimparCampos / CarregarLista / AjustarBotoesPorModo - o contrato de
83: *   nomes do pipeline, nascido do frmcadastro. SIGCOPCP e frmrelatorio:
84: *   nao tem Page2 de Dados, nem grade de registros, nem modo de edicao,
85: *   nem botao de gravar (o dump do SCX declara 6 TextBox de filtro e herda
86: *   do frmrelatorio os 4 botoes Visualiza/Imprime/DocExcel/Sair). Cada
87: *   nome foi mapeado para o equivalente REAL deste tipo de tela, sem
88: *   inventar botao (PILAR 1) e sem metodo vazio (regra de completude):
89: *   * BtnBuscarClick()   -> acao de VER na tela  (BtnVisualizarClick)
90: *   * BtnSalvarClick()   -> acao de IMPRIMIR     (BtnImprimirClick)
91: *   * BtnCancelarClick() -> devolve os filtros ao estado inicial e refoca
92: *   * FormParaBO()       -> delega a FormParaRelatorio (fonte unica)
93: *   * BOParaForm()       -> repoe nos 6 TextBox os filtros guardados no BO
94: *   * HabilitarCampos()  -> ReadOnly nos 6 campos de filtro
95: *   * LimparCampos()     -> periodo vazio + defaults do Init legado
96: *   * CarregarLista()    -> sem lista de registros neste form; devolve .T.
97: *   * AjustarBotoesPorModo() -> repoe Enabled nos botoes do cmg_4c_Botoes
98: *   CORRECAO desta fase (defeito real, nao so contrato): os defaults de
99: *   Material/Moeda eram lidos de this_oRelatorio.this_cMaterial /
100: *   this_cMoeda, que FormParaRelatorio SOBRESCREVE com o que o usuario
101: *   digitou a cada Visualizar/Imprimir. Depois da primeira saida, o
102: *   "default" passava a ser o ultimo valor digitado - e LimparCampos
103: *   restauraria esse valor em vez do SigCdPam.Ouros / 'AU ' do legado.
104: *   Os defaults passaram a ser capturados UMA vez em InicializarForm
105: *   (this_cMaterialPadrao / this_cMoedaPadrao) e CarregarPadroesIniciais,
106: *   que ja era o funil de abertura da tela, virou o funil tambem do
107: *   Cancelar.
108: *==============================================================================
109: 
110: DEFINE CLASS FormSigCoPcp AS FormBase
111: 
112:     *-- Dimensoes e aparencia (Width=768 / Height=193 - exatos do SigCoPcp.SCX)
113:     Height      = 193
114:     Width       = 768
115:     DataSession = 2
116:     ShowWindow  = 1
117:     WindowType  = 1
118:     AutoCenter  = .T.
119:     BorderStyle = 2
120:     ControlBox  = .F.
121:     MaxButton   = .F.
122:     MinButton   = .F.
123:     TitleBar    = 0
124:     Themes      = .F.
125:     ShowTips    = .T.
126: 
127:     *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
128:     this_oRelatorio    = .NULL.
129:     this_cMensagemErro = ""
130: 
131:     *-- Guardas de reentrancia dos lookups (picker modal redispara LostFocus)
132:     this_lEmLookupMaterial = .F.
133:     this_lEmLookupMoeda    = .F.
134: 
135:     *-- Defaults do Init legado (SigCdPam.Ouros e 'AU '), capturados do BO
136:     *   UMA vez em InicializarForm. Guardados aqui porque as properties do BO
137:     *   sao SOBRESCRITAS por FormParaRelatorio a cada acao de relatorio: ler o
138:     *   default de la depois da primeira saida devolveria o ultimo valor
139:     *   DIGITADO, nao o default do legado, e LimparCampos restauraria errado.
140:     this_cMaterialPadrao = ""
141:     this_cMoedaPadrao    = ""
142: 
143:     *--------------------------------------------------------------------------
144:     * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
145:     *--------------------------------------------------------------------------
146:     PROCEDURE Init()
147:         RETURN DODEFAULT()
148:     ENDPROC
149: 
150:     *--------------------------------------------------------------------------
151:     * InicializarForm - Cria estrutura base do formulario de relatorio
152:     *   1. Define Caption / Picture (fundo)
153:     *   2. Cria SigCoPcpBO
154:     *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
155:     *--------------------------------------------------------------------------
156:     PROTECTED PROCEDURE InicializarForm()
157:         LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
158:         loc_lSucesso   = .F.
159:         loc_lContinuar = .T.
160:         TRY
161:             THIS.Caption = "Controle de Produ" + CHR(231) + CHR(227) + "o"
162: 
163:             IF TYPE("gc_4c_CaminhoIcones") = "U"
164:                 gc_4c_CaminhoIcones = ""
165:             ENDIF
166:             THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
167: 
168:             *-- Instanciar BO de relatorio
169:             THIS.this_oRelatorio = CREATEOBJECT("SigCoPcpBO")
170:             IF VARTYPE(THIS.this_oRelatorio) != "O"
171:                 MsgErro("Erro ao criar SigCoPcpBO" + CHR(13) + ;
172:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
173:                 loc_lContinuar = .F.
174:             ENDIF
175: 
176:             IF loc_lContinuar
177:                 *-- Captura os defaults que o BO.Init carregou (SigCdPam.Ouros
178:                 *   e 'AU ') ANTES de qualquer FormParaRelatorio sobrescrever
179:                 *   as properties do BO - fonte unica para CarregarPadroesIniciais
180:                 THIS.this_cMaterialPadrao = THIS.this_oRelatorio.this_cMaterial
181:                 THIS.this_cMoedaPadrao    = THIS.this_oRelatorio.this_cMoeda
182: 
183:                 *-- Cabecalho escuro com titulo (equivalente a cntSombra)
184:                 THIS.ConfigurarCabecalho()
185: 
186:                 *-- Botoes do relatorio (Visualizar / Imprimir / Arquivos Email / Encerrar)
187:                 THIS.ConfigurarBotoes()
188: 
189:                 *-- PageFrame com pagina de filtros
190:                 THIS.ConfigurarPageFrame()
191: 
192:                 *-- Vincular eventos BINDEVENT dos botoes do relatorio
193:                 THIS.ConfigurarPaginaDados()
194: 
195:                 *-- Carregar defaults do BO nos campos (legado: Init copia
196:                 *   crSigCdPam.Ouros e 'AU ' para Get_Mat/getCmoeda)
197:                 THIS.CarregarPadroesIniciais()
198: 
199:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
200:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
201: 
202:                 THIS.Visible = .T.
203:                 loc_lSucesso = .T.
204:             ENDIF
205:         CATCH TO loc_oErro
206:             THIS.this_cMensagemErro = loc_oErro.Message
207:             MsgErro(loc_oErro.Message + CHR(13) + ;
208:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
209:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
210:         ENDTRY
211:         RETURN loc_lSucesso
212:     ENDPROC
213: 
214:     *--------------------------------------------------------------------------
215:     * ConfigurarCabecalho - Container escuro superior com titulo do relatorio
216:     *   Equivalente ao cntSombra do frmrelatorio legado.
217:     *   Largura = Width do form (cobre toda a faixa superior).
218:     *--------------------------------------------------------------------------
219:     PROTECTED PROCEDURE ConfigurarCabecalho()
220:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
221:         WITH THIS.cnt_4c_Cabecalho
222:             .Top         = 0
223:             .Left        = 0
224:             .Width       = THIS.Width
225:             .Height      = 80
226:             .BackStyle   = 1
227:             .BackColor   = RGB(100, 100, 100)
228:             .BorderWidth = 0
229:             .Visible     = .T.
230: 
231:             *-- Sombra deslocada 2px para efeito 3D do texto branco
232:             .AddObject("lbl_4c_Sombra", "Label")
233:             WITH .lbl_4c_Sombra
234:                 .Top       = 22
235:                 .Left      = 22
236:                 .Width     = THIS.Width
237:                 .Height    = 30
238:                 .Caption   = "Controle de Produ" + CHR(231) + CHR(227) + "o"
239:                 .FontName  = "Tahoma"
240:                 .FontSize  = 14
241:                 .FontBold  = .T.
242:                 .ForeColor = RGB(0, 0, 0)
243:                 .BackStyle = 0
244:                 .Visible   = .T.
245:             ENDWITH
246: 
247:             *-- Titulo em branco (sobre a sombra)
248:             .AddObject("lbl_4c_Titulo", "Label")
249:             WITH .lbl_4c_Titulo
250:                 .Top       = 20
251:                 .Left      = 20
252:                 .Width     = THIS.Width
253:                 .Height    = 30
254:                 .Caption   = "Controle de Produ" + CHR(231) + CHR(227) + "o"
255:                 .FontName  = "Tahoma"
256:                 .FontSize  = 14
257:                 .FontBold  = .T.
258:                 .ForeColor = RGB(255, 255, 255)
259:                 .BackStyle = 0

*-- Linhas 266 a 370:
266:     * ConfigurarBotoes - CommandGroup com botoes de relatorio (btnReport area)
267:     *   Original: btnReport.Top=0, Left=500, Width=270, Height=80, ButtonCount=4
268:     *   Botoes: Visualiza(5), Imprime(70), DocExcel(135), Sair(200) - W=65
269:     *   Eventos Click vinculados por BINDEVENT em ConfigurarPaginaDados().
270:     *--------------------------------------------------------------------------
271:     PROTECTED PROCEDURE ConfigurarBotoes()
272:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
273:         WITH THIS.cmg_4c_Botoes
274:             .Top           = 0
275:             .Left          = 500
276:             .Width         = 270
277:             .Height        = 80
278:             .ButtonCount   = 4
279:             .BackStyle     = 0
280:             .BorderStyle   = 0
281:             .BorderColor   = RGB(136, 189, 188)
282:             .SpecialEffect = 1
283:             .Themes        = .F.
284:             .Visible       = .T.
285: 
286:             *-- Visualiza (preview em tela) - legado: PROCEDURE visualizacao
287:             WITH .Buttons(1)
288:                 .Top             = 5
289:                 .Left            = 5
290:                 .Width           = 65
291:                 .Height          = 70
292:                 .Caption         = "Visualizar"
293:                 .FontName        = "Comic Sans MS"
294:                 .FontSize        = 8
295:                 .FontBold        = .T.
296:                 .FontItalic      = .T.
297:                 .BackColor       = RGB(255, 255, 255)
298:                 .ForeColor       = RGB(90, 90, 90)
299:                 .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
300:                 .PicturePosition = 13
301:                 .SpecialEffect   = 0
302:                 .MousePointer    = 15
303:                 .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
304:                 .Themes          = .F.
305:                 .Visible         = .T.
306:             ENDWITH
307: 
308:             *-- Imprime (impressora com dialogo) - legado: PROCEDURE impressao
309:             WITH .Buttons(2)
310:                 .Top             = 5
311:                 .Left            = 70
312:                 .Width           = 65
313:                 .Height          = 70
314:                 .Caption         = "Imprimir"
315:                 .FontName        = "Comic Sans MS"
316:                 .FontBold        = .T.
317:                 .FontItalic      = .T.
318:                 .FontSize        = 8
319:                 .BackColor       = RGB(255, 255, 255)
320:                 .ForeColor       = RGB(90, 90, 90)
321:                 .Picture         = gc_4c_CaminhoIcones + "relatorio_impressora_26.jpg"
322:                 .PicturePosition = 13
323:                 .SpecialEffect   = 0
324:                 .MousePointer    = 15
325:                 .ToolTipText     = "Enviar o Relat" + CHR(243) + "rio Para Impressora"
326:                 .Themes          = .F.
327:                 .Visible         = .T.
328:             ENDWITH
329: 
330:             *-- DocExcel (legado: PROCEDURE documento - impressao direta sem dialogo)
331:             WITH .Buttons(3)
332:                 .Top             = 5
333:                 .Left            = 135
334:                 .Width           = 65
335:                 .Height          = 70
336:                 .Caption         = "\<Arquivos Email"
337:                 .WordWrap        = .T.
338:                 .FontName        = "Comic Sans MS"
339:                 .FontBold        = .T.
340:                 .FontItalic      = .T.
341:                 .FontSize        = 8
342:                 .BackColor       = RGB(255, 255, 255)
343:                 .ForeColor       = RGB(90, 90, 90)
344:                 .Picture         = gc_4c_CaminhoIcones + "geral_envelope_32.jpg"
345:                 .PicturePosition = 13
346:                 .SpecialEffect   = 0
347:                 .MousePointer    = 15
348:                 .ToolTipText     = "Arquivos Email"
349:                 .Themes          = .F.
350:                 .Visible         = .T.
351:             ENDWITH
352: 
353:             *-- Sair (fechar form - Cancel=.T. dispara no ESC)
354:             WITH .Buttons(4)
355:                 .Top             = 5
356:                 .Left            = 200
357:                 .Width           = 65
358:                 .Height          = 70
359:                 .Caption         = "Encerrar"
360:                 .WordWrap        = .T.
361:                 .Cancel          = .T.
362:                 .FontName        = "Comic Sans MS"
363:                 .FontBold        = .T.
364:                 .FontItalic      = .T.
365:                 .FontSize        = 8
366:                 .BackColor       = RGB(255, 255, 255)
367:                 .ForeColor       = RGB(90, 90, 90)
368:                 .Picture         = gc_4c_CaminhoIcones + "relatorio_sair_60.jpg"
369:                 .PicturePosition = 13
370:                 .SpecialEffect   = 0

*-- Linhas 382 a 467:
382:     *   por ConfigurarPaginaLista(), chamada no fim deste metodo. Posicionado
383:     *   logo abaixo do cabecalho/botoes (Top=80).
384:     *--------------------------------------------------------------------------
385:     PROTECTED PROCEDURE ConfigurarPageFrame()
386:         LOCAL loc_oPgf
387: 
388:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
389:         loc_oPgf = THIS.pgf_4c_Paginas
390: 
391:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
392:         loc_oPgf.PageCount = 1
393: 
394:         loc_oPgf.Top    = 80
395:         loc_oPgf.Left   = -1
396:         loc_oPgf.Width  = THIS.Width + 2
397:         loc_oPgf.Height = THIS.Height - 80
398:         loc_oPgf.Tabs   = .F.
399: 
400:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
401:         loc_oPgf.Page1.Caption   = "Filtros"
402:         loc_oPgf.Page1.FontName  = "Tahoma"
403:         loc_oPgf.Page1.FontSize  = 8
404:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
405:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
406:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)
407: 
408:         *-- Adicionar os controles de filtro na Page1 (pagina unica do REPORT)
409:         THIS.ConfigurarPaginaLista()
410: 
411:         loc_oPgf.Visible    = .T.
412:         loc_oPgf.ActivePage = 1
413:     ENDPROC
414: 
415:     *--------------------------------------------------------------------------
416:     * ConfigurarPaginaLista - Adiciona os controles de filtro na Page1
417:     *   FORM REPORT: a Page1 eh a unica pagina e recebe os filtros do relatorio.
418:     *   O nome "ConfigurarPaginaLista" segue o padrao do pipeline multi-fase
419:     *   (em form CRUD seria a pagina de Lista; aqui eh a pagina de Filtros).
420:     *
421:     *   Migrado do layout flat do SIGCOPCP (form 768x193).
422:     *   Tops = Top do SCX - 80 (pgf_4c_Paginas.Top = 80).
423:     *   Linha 1 (SCX Top 96/99/100): Periodo - Get_Datai / Label1 / Get_Dataf
424:     *   Linha 2 (SCX Top 123/126)  : Material - Get_Mat / Get_DMat
425:     *   Linha 3 (SCX Top 148/153)  : Moeda - getCmoeda / getDmoeda
426:     *--------------------------------------------------------------------------
427:     PROTECTED PROCEDURE ConfigurarPaginaLista()
428:         LOCAL loc_oPagina
429:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
430: 
431:         *----------------------------------------------------------------------
432:         *-- Linha 1: Periodo (data inicial ate data final)
433:         *   Legado: Label3 (Top=99) / Get_Datai (Top=96) / Label1 (Top=100) /
434:         *           Get_Dataf (Top=96)
435:         *----------------------------------------------------------------------
436:         *-- Label3 "Periodo :" (classe say: AutoSize=.F. + Width/Height do SCX)
437:         loc_oPagina.AddObject("lbl_4c_Label3", "Label")
438:         WITH loc_oPagina.lbl_4c_Label3
439:             .Top       = 19
440:             .Left      = 74
441:             .Width     = 45
442:             .Height    = 15
443:             .AutoSize  = .F.
444:             .Alignment = 0
445:             .Caption   = "Per" + CHR(237) + "odo :"
446:             .FontName  = "Tahoma"
447:             .FontSize  = 8
448:             .BackStyle = 0
449:             .ForeColor = RGB(90, 90, 90)
450:             .TabIndex  = 8
451:             .Visible   = .T.
452:         ENDWITH
453: 
454:         *-- Get_Datai -> txt_4c_Datai (data inicial do periodo)
455:         loc_oPagina.AddObject("txt_4c_Datai", "TextBox")
456:         WITH loc_oPagina.txt_4c_Datai
457:             .Top           = 16
458:             .Left          = 124
459:             .Width         = 80
460:             .Height        = 25
461:             .Value         = {}
462:             .Format        = "K"
463:             .MaxLength     = 10
464:             .Alignment     = 0
465:             .BackStyle     = 1
466:             .BorderStyle   = 1
467:             .SpecialEffect = 1

*-- Linhas 633 a 1325:
633:     ENDPROC
634: 
635:     *--------------------------------------------------------------------------
636:     * ConfigurarPaginaDados - Vincula eventos BINDEVENT dos botoes do relatorio
637:     *   e dos lookups de Material/Moeda.
638:     *   FORM REPORT sem Page2: os 6 campos de filtro ja estao em Page1 (Fase 4).
639:     *   Esta fase conecta os 4 botoes do cmg_4c_Botoes (criados na Fase 3) aos
640:     *   handlers de Click, e os 4 campos de lookup (txt_4c_Mat/DMat/Cmoeda/
641:     *   Dmoeda) aos handlers de LostFocus (equivalente ao Valid legado) +
642:     *   KeyPress(F4)/DblClick (atalho direto ao picker). Chamado por
643:     *   InicializarForm apos ConfigurarPageFrame.
644:     *--------------------------------------------------------------------------
645:     PROTECTED PROCEDURE ConfigurarPaginaDados()
646:         LOCAL loc_oPagina
647:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
648: 
649:         *-- Botoes do relatorio (Visualizar / Imprimir / Arquivos Email / Encerrar)
650:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
651:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
652:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnEmailClick")
653:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
654: 
655:         *-- Lookup Material (SigCdPro) - Get_Mat.Valid / Get_DMat.Valid legado
656:         BINDEVENT(loc_oPagina.txt_4c_Mat,  "LostFocus", THIS, "ValidarMat")
657:         BINDEVENT(loc_oPagina.txt_4c_Mat,  "KeyPress",  THIS, "MatLookupKeyPress")
658:         BINDEVENT(loc_oPagina.txt_4c_Mat,  "DblClick",  THIS, "MatLookupDblClick")
659:         BINDEVENT(loc_oPagina.txt_4c_DMat, "LostFocus", THIS, "ValidarDMat")
660:         BINDEVENT(loc_oPagina.txt_4c_DMat, "KeyPress",  THIS, "DMatLookupKeyPress")
661:         BINDEVENT(loc_oPagina.txt_4c_DMat, "DblClick",  THIS, "DMatLookupDblClick")
662: 
663:         *-- Lookup Moeda (SigCdMoe) - getCmoeda.Valid / getDmoeda.Valid legado
664:         BINDEVENT(loc_oPagina.txt_4c_Cmoeda, "LostFocus", THIS, "ValidarCmoeda")
665:         BINDEVENT(loc_oPagina.txt_4c_Cmoeda, "KeyPress",  THIS, "CmoedaLookupKeyPress")
666:         BINDEVENT(loc_oPagina.txt_4c_Cmoeda, "DblClick",  THIS, "CmoedaLookupDblClick")
667:         BINDEVENT(loc_oPagina.txt_4c_Dmoeda, "LostFocus", THIS, "ValidarDmoeda")
668:         BINDEVENT(loc_oPagina.txt_4c_Dmoeda, "KeyPress",  THIS, "DmoedaLookupKeyPress")
669:         BINDEVENT(loc_oPagina.txt_4c_Dmoeda, "DblClick",  THIS, "DmoedaLookupDblClick")
670:     ENDPROC
671: 
672:     *--------------------------------------------------------------------------
673:     * CarregarPadroesIniciais - Espelha o Init do legado (SIGCOPCP.Init):
674:     *   ThisForm.Get_Mat.Value = crSigCdPam.Ouros
675:     *   ThisForm.getCmoeda.Value = 'AU '
676:     *   Esses defaults foram carregados por SigCoPcpBO.Init() e capturados em
677:     *   InicializarForm (this_cMaterialPadrao / this_cMoedaPadrao); aqui apenas
678:     *   copiamos para os TextBox correspondentes. Le das properties do FORM, e
679:     *   NAO das do BO, porque FormParaRelatorio sobrescreve as do BO a cada
680:     *   acao de relatorio - ver o comentario na declaracao das duas.
681:     *   NAO inventa default para Datai/Dataf - o legado nao define nenhum
682:     *   (Get_Datai/Get_Dataf permanecem vazios ate o usuario digitar).
683:     *   FUNIL UNICO dos defaults: chamado por InicializarForm (abertura da
684:     *   tela) e por LimparCampos (Cancelar), para os dois caminhos nunca
685:     *   divergirem.
686:     *--------------------------------------------------------------------------
687:     PROTECTED PROCEDURE CarregarPadroesIniciais()
688:         LOCAL loc_oPagina
689:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
690: 
691:         loc_oPagina.txt_4c_Mat.Value    = THIS.this_cMaterialPadrao
692:         loc_oPagina.txt_4c_Cmoeda.Value = THIS.this_cMoedaPadrao
693:     ENDPROC
694: 
695:     *--------------------------------------------------------------------------
696:     * FormParaRelatorio - Copia valores dos filtros do form para o BO
697:     *   Chamado em BtnVisualizarClick, BtnImprimirClick e BtnEmailClick.
698:     *--------------------------------------------------------------------------
699:     PROTECTED PROCEDURE FormParaRelatorio()
700:         LOCAL loc_oPagina
701:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
702:         WITH THIS.this_oRelatorio
703:             .this_dDataInicial  = loc_oPagina.txt_4c_Datai.Value
704:             .this_dDataFinal    = loc_oPagina.txt_4c_Dataf.Value
705:             .this_cMaterial     = ALLTRIM(loc_oPagina.txt_4c_Mat.Value)
706:             .this_cDescMaterial = ALLTRIM(loc_oPagina.txt_4c_DMat.Value)
707:             .this_cMoeda        = ALLTRIM(loc_oPagina.txt_4c_Cmoeda.Value)
708:             .this_cDescMoeda    = ALLTRIM(loc_oPagina.txt_4c_Dmoeda.Value)
709:         ENDWITH
710:     ENDPROC
711: 
712:     *--------------------------------------------------------------------------
713:     * ValidarFiltrosRelatorio - Transcricao literal do Grupo_op.Click legado:
714:     *   If (This.value <> 4)
715:     *       If Empty(ThisForm.Get_Datai.Value)
716:     *           =MessageBox('Data inicial e obrigatoria!', 16, 'Aviso')
717:     *           ThisForm.get_datai.SetFocus() / Return .f.
718:     *       Else
719:     *           If (ThisForm.Get_Dataf.Value < ThisForm.Get_Datai.Value)
720:     *               =MessageBox('Data final e obrigatoria!', 16, 'Aviso')
721:     *               ThisForm.get_dataf.SetFocus() / Return .f.
722:     *           EndIf
723:     *       EndIf
724:     *   EndIf
725:     *   Chamada apenas pelos botoes 1/2/3 (Visualizar/Imprimir/Email) - o
726:     *   botao 4 (Encerrar) nunca valida, exatamente como no legado.
727:     *--------------------------------------------------------------------------
728:     PROTECTED PROCEDURE ValidarFiltrosRelatorio()
729:         LOCAL loc_oPagina
730:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
731: 
732:         IF EMPTY(loc_oPagina.txt_4c_Datai.Value)
733:             MsgAviso("Data inicial " + CHR(233) + " obrigat" + CHR(243) + "ria!", "Aviso")
734:             loc_oPagina.txt_4c_Datai.SetFocus()
735:             RETURN .F.
736:         ENDIF
737: 
738:         IF loc_oPagina.txt_4c_Dataf.Value < loc_oPagina.txt_4c_Datai.Value
739:             MsgAviso("Data final " + CHR(233) + " obrigat" + CHR(243) + "ria!", "Aviso")
740:             loc_oPagina.txt_4c_Dataf.SetFocus()
741:             RETURN .F.
742:         ENDIF
743: 
744:         RETURN .T.
745:     ENDPROC
746: 
747:     *--------------------------------------------------------------------------
748:     * AbrirBuscaMaterial - Abre FormBuscaAuxiliar sobre SigCdPro e preenche
749:     *   txt_4c_Mat (CPros) + txt_4c_DMat (DPros) com o registro escolhido.
750:     *   par_cCampoBusca: "CPros" (busca por codigo) ou "DPros" (por descricao)
751:     *   - segue o par de Valid do legado (Get_Mat busca por CPros, Get_DMat
752:     *   busca por DPros, ambos preenchem os dois campos).
753:     *--------------------------------------------------------------------------
754:     PROCEDURE AbrirBuscaMaterial(par_cCampoBusca, par_cValor)
755:         LOCAL loc_oBusca, loc_oPagina, loc_oErro
756:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
757:         TRY
758:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
759:                 "SigCdPro", "cursor_4c_BuscaMat", par_cCampoBusca, ;
760:                 ALLTRIM(par_cValor), "Sele" + CHR(231) + CHR(227) + "o", ;
761:                 .F., .T., "")
762: 
763:             IF VARTYPE(loc_oBusca) = "O"
764:                 IF !loc_oBusca.this_lAchouRegistro
765:                     loc_oBusca.mAddColuna("CPros", "", "C" + CHR(243) + "digo")
766:                     loc_oBusca.mAddColuna("DPros", "", "Descri" + CHR(231) + CHR(227) + "o")
767:                     loc_oBusca.Show()
768:                 ENDIF
769: 
770:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaMat")
771:                     SELECT cursor_4c_BuscaMat
772:                     loc_oPagina.txt_4c_Mat.Value  = ALLTRIM(cursor_4c_BuscaMat.CPros)
773:                     loc_oPagina.txt_4c_DMat.Value = ALLTRIM(cursor_4c_BuscaMat.DPros)
774:                 ENDIF
775: 
776:                 IF USED("cursor_4c_BuscaMat")
777:                     USE IN cursor_4c_BuscaMat
778:                 ENDIF
779:                 loc_oBusca.Release()
780:             ENDIF
781:         CATCH TO loc_oErro
782:             MsgErro(loc_oErro.Message, "Erro ao buscar Material")
783:         ENDTRY
784:     ENDPROC
785: 
786:     *--------------------------------------------------------------------------
787:     * AbrirBuscaMoeda - Abre FormBuscaAuxiliar sobre SigCdMoe e preenche
788:     *   txt_4c_Cmoeda (CMoes) + txt_4c_Dmoeda (DMoes) com o registro escolhido.
789:     *   par_cCampoBusca: "CMoes" (busca por codigo) ou "DMoes" (por descricao).
790:     *--------------------------------------------------------------------------
791:     PROCEDURE AbrirBuscaMoeda(par_cCampoBusca, par_cValor)
792:         LOCAL loc_oBusca, loc_oPagina, loc_oErro
793:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
794:         TRY
795:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
796:                 "SigCdMoe", "cursor_4c_BuscaMoeda", par_cCampoBusca, ;
797:                 ALLTRIM(par_cValor), "Sele" + CHR(231) + CHR(227) + "o", ;
798:                 .F., .T., "")
799: 
800:             IF VARTYPE(loc_oBusca) = "O"
801:                 IF !loc_oBusca.this_lAchouRegistro
802:                     loc_oBusca.mAddColuna("CMoes", "", "C" + CHR(243) + "digo")
803:                     loc_oBusca.mAddColuna("DMoes", "", "Descri" + CHR(231) + CHR(227) + "o")
804:                     loc_oBusca.Show()
805:                 ENDIF
806: 
807:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaMoeda")
808:                     SELECT cursor_4c_BuscaMoeda
809:                     loc_oPagina.txt_4c_Cmoeda.Value = ALLTRIM(cursor_4c_BuscaMoeda.CMoes)
810:                     loc_oPagina.txt_4c_Dmoeda.Value = ALLTRIM(cursor_4c_BuscaMoeda.DMoes)
811:                 ENDIF
812: 
813:                 IF USED("cursor_4c_BuscaMoeda")
814:                     USE IN cursor_4c_BuscaMoeda
815:                 ENDIF
816:                 loc_oBusca.Release()
817:             ENDIF
818:         CATCH TO loc_oErro
819:             MsgErro(loc_oErro.Message, "Erro ao buscar Moeda")
820:         ENDTRY
821:     ENDPROC
822: 
823:     *--------------------------------------------------------------------------
824:     * ValidarMat - Equivalente ao Get_Mat.Valid legado.
825:     *   Vazio -> limpa codigo+descricao. Preenchido -> busca exata por CPros;
826:     *   se nao achar, abre o picker (filtrado pelo prefixo digitado).
827:     *--------------------------------------------------------------------------
828:     PROCEDURE ValidarMat()
829:         LOCAL loc_oPagina
830:         IF THIS.this_lEmLookupMaterial
831:             RETURN
832:         ENDIF
833:         THIS.this_lEmLookupMaterial = .T.
834:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
835:         IF !EMPTY(loc_oPagina.txt_4c_Mat.Value)
836:             THIS.AbrirBuscaMaterial("CPros", loc_oPagina.txt_4c_Mat.Value)
837:         ELSE
838:             loc_oPagina.txt_4c_Mat.Value  = ""
839:             loc_oPagina.txt_4c_DMat.Value = ""
840:         ENDIF
841:         THIS.this_lEmLookupMaterial = .F.
842:     ENDPROC
843: 
844:     *--------------------------------------------------------------------------
845:     * ValidarDMat - Equivalente ao Get_DMat.Valid legado (busca reversa por
846:     *   descricao). Vazio -> limpa codigo+descricao. Preenchido -> busca
847:     *   exata por DPros; se nao achar, abre o picker.
848:     *--------------------------------------------------------------------------
849:     PROCEDURE ValidarDMat()
850:         LOCAL loc_oPagina
851:         IF THIS.this_lEmLookupMaterial
852:             RETURN
853:         ENDIF
854:         THIS.this_lEmLookupMaterial = .T.
855:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
856:         IF !EMPTY(loc_oPagina.txt_4c_DMat.Value)
857:             THIS.AbrirBuscaMaterial("DPros", loc_oPagina.txt_4c_DMat.Value)
858:         ELSE
859:             loc_oPagina.txt_4c_Mat.Value  = ""
860:             loc_oPagina.txt_4c_DMat.Value = ""
861:         ENDIF
862:         THIS.this_lEmLookupMaterial = .F.
863:     ENDPROC
864: 
865:     *--------------------------------------------------------------------------
866:     * ValidarCmoeda - Equivalente ao getCmoeda.Valid legado.
867:     *   Vazio -> limpa codigo+descricao. Preenchido -> busca exata por CMoes;
868:     *   se nao achar, abre o picker.
869:     *--------------------------------------------------------------------------
870:     PROCEDURE ValidarCmoeda()
871:         LOCAL loc_oPagina
872:         IF THIS.this_lEmLookupMoeda
873:             RETURN
874:         ENDIF
875:         THIS.this_lEmLookupMoeda = .T.
876:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
877:         IF !EMPTY(loc_oPagina.txt_4c_Cmoeda.Value)
878:             THIS.AbrirBuscaMoeda("CMoes", loc_oPagina.txt_4c_Cmoeda.Value)
879:         ELSE
880:             loc_oPagina.txt_4c_Cmoeda.Value = ""
881:             loc_oPagina.txt_4c_Dmoeda.Value = ""
882:         ENDIF
883:         THIS.this_lEmLookupMoeda = .F.
884:     ENDPROC
885: 
886:     *--------------------------------------------------------------------------
887:     * ValidarDmoeda - Equivalente ao getDmoeda.Valid legado (busca reversa
888:     *   por descricao). Vazio -> limpa codigo+descricao. Preenchido -> busca
889:     *   exata por DMoes; se nao achar, abre o picker.
890:     *--------------------------------------------------------------------------
891:     PROCEDURE ValidarDmoeda()
892:         LOCAL loc_oPagina
893:         IF THIS.this_lEmLookupMoeda
894:             RETURN
895:         ENDIF
896:         THIS.this_lEmLookupMoeda = .T.
897:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
898:         IF !EMPTY(loc_oPagina.txt_4c_Dmoeda.Value)
899:             THIS.AbrirBuscaMoeda("DMoes", loc_oPagina.txt_4c_Dmoeda.Value)
900:         ELSE
901:             loc_oPagina.txt_4c_Cmoeda.Value = ""
902:             loc_oPagina.txt_4c_Dmoeda.Value = ""
903:         ENDIF
904:         THIS.this_lEmLookupMoeda = .F.
905:     ENDPROC
906: 
907:     *--------------------------------------------------------------------------
908:     * MatLookupKeyPress/DblClick - Atalho F4/duplo-clique: abre o picker de
909:     *   Material direto (busca por codigo), sem esperar o LostFocus. Guarda
910:     *   de reentrancia salva/restaurada (regra #47) - o Show() modal tira o
911:     *   foco do campo e redispara ValidarMat, que tem de ver a flag ligada
912:     *   e sair sem abrir um segundo picker.
913:     *--------------------------------------------------------------------------
914:     PROCEDURE MatLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
915:         LOCAL loc_lEmLookupAnt
916:         IF par_nKeyCode = -3  && F4 (medido no VFP9: F4 = -3; 115 eh a letra "s")
917:             loc_lEmLookupAnt = THIS.this_lEmLookupMaterial
918:             THIS.this_lEmLookupMaterial = .T.
919:             THIS.AbrirBuscaMaterial("CPros", THIS.pgf_4c_Paginas.Page1.txt_4c_Mat.Value)
920:             THIS.this_lEmLookupMaterial = loc_lEmLookupAnt
921:         ENDIF
922:     ENDPROC
923: 
924:     PROCEDURE MatLookupDblClick()
925:         LOCAL loc_lEmLookupAnt
926:         loc_lEmLookupAnt = THIS.this_lEmLookupMaterial
927:         THIS.this_lEmLookupMaterial = .T.
928:         THIS.AbrirBuscaMaterial("CPros", THIS.pgf_4c_Paginas.Page1.txt_4c_Mat.Value)
929:         THIS.this_lEmLookupMaterial = loc_lEmLookupAnt
930:     ENDPROC
931: 
932:     *--------------------------------------------------------------------------
933:     * DMatLookupKeyPress/DblClick - Atalho F4/duplo-clique do campo descricao:
934:     *   abre o picker de Material buscando por DPros (descricao).
935:     *--------------------------------------------------------------------------
936:     PROCEDURE DMatLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
937:         LOCAL loc_lEmLookupAnt
938:         IF par_nKeyCode = -3  && F4 (medido no VFP9: F4 = -3; 115 eh a letra "s")
939:             loc_lEmLookupAnt = THIS.this_lEmLookupMaterial
940:             THIS.this_lEmLookupMaterial = .T.
941:             THIS.AbrirBuscaMaterial("DPros", THIS.pgf_4c_Paginas.Page1.txt_4c_DMat.Value)
942:             THIS.this_lEmLookupMaterial = loc_lEmLookupAnt
943:         ENDIF
944:     ENDPROC
945: 
946:     PROCEDURE DMatLookupDblClick()
947:         LOCAL loc_lEmLookupAnt
948:         loc_lEmLookupAnt = THIS.this_lEmLookupMaterial
949:         THIS.this_lEmLookupMaterial = .T.
950:         THIS.AbrirBuscaMaterial("DPros", THIS.pgf_4c_Paginas.Page1.txt_4c_DMat.Value)
951:         THIS.this_lEmLookupMaterial = loc_lEmLookupAnt
952:     ENDPROC
953: 
954:     *--------------------------------------------------------------------------
955:     * CmoedaLookupKeyPress/DblClick - Atalho F4/duplo-clique: abre o picker
956:     *   de Moeda direto (busca por codigo).
957:     *--------------------------------------------------------------------------
958:     PROCEDURE CmoedaLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
959:         LOCAL loc_lEmLookupAnt
960:         IF par_nKeyCode = -3  && F4 (medido no VFP9: F4 = -3; 115 eh a letra "s")
961:             loc_lEmLookupAnt = THIS.this_lEmLookupMoeda
962:             THIS.this_lEmLookupMoeda = .T.
963:             THIS.AbrirBuscaMoeda("CMoes", THIS.pgf_4c_Paginas.Page1.txt_4c_Cmoeda.Value)
964:             THIS.this_lEmLookupMoeda = loc_lEmLookupAnt
965:         ENDIF
966:     ENDPROC
967: 
968:     PROCEDURE CmoedaLookupDblClick()
969:         LOCAL loc_lEmLookupAnt
970:         loc_lEmLookupAnt = THIS.this_lEmLookupMoeda
971:         THIS.this_lEmLookupMoeda = .T.
972:         THIS.AbrirBuscaMoeda("CMoes", THIS.pgf_4c_Paginas.Page1.txt_4c_Cmoeda.Value)
973:         THIS.this_lEmLookupMoeda = loc_lEmLookupAnt
974:     ENDPROC
975: 
976:     *--------------------------------------------------------------------------
977:     * DmoedaLookupKeyPress/DblClick - Atalho F4/duplo-clique do campo
978:     *   descricao: abre o picker de Moeda buscando por DMoes (descricao).
979:     *--------------------------------------------------------------------------
980:     PROCEDURE DmoedaLookupKeyPress(par_nKeyCode, par_nShiftAltCtrl)
981:         LOCAL loc_lEmLookupAnt
982:         IF par_nKeyCode = -3  && F4 (medido no VFP9: F4 = -3; 115 eh a letra "s")
983:             loc_lEmLookupAnt = THIS.this_lEmLookupMoeda
984:             THIS.this_lEmLookupMoeda = .T.
985:             THIS.AbrirBuscaMoeda("DMoes", THIS.pgf_4c_Paginas.Page1.txt_4c_Dmoeda.Value)
986:             THIS.this_lEmLookupMoeda = loc_lEmLookupAnt
987:         ENDIF
988:     ENDPROC
989: 
990:     PROCEDURE DmoedaLookupDblClick()
991:         LOCAL loc_lEmLookupAnt
992:         loc_lEmLookupAnt = THIS.this_lEmLookupMoeda
993:         THIS.this_lEmLookupMoeda = .T.
994:         THIS.AbrirBuscaMoeda("DMoes", THIS.pgf_4c_Paginas.Page1.txt_4c_Dmoeda.Value)
995:         THIS.this_lEmLookupMoeda = loc_lEmLookupAnt
996:     ENDPROC
997: 
998:     *--------------------------------------------------------------------------
999:     * BtnVisualizarClick - Visualiza relatorio em tela (preview)
1000:     *   Botao 1 do cmg_4c_Botoes. Legado: PROCEDURE visualizacao
1001:     *   ("Report Form SigCoPcp Preview NoConsole").
1002:     *--------------------------------------------------------------------------
1003:     PROCEDURE BtnVisualizarClick()
1004:         IF !THIS.ValidarFiltrosRelatorio()
1005:             RETURN
1006:         ENDIF
1007:         THIS.FormParaRelatorio()
1008:         IF !THIS.this_oRelatorio.Visualizar()
1009:             LOCAL loc_cMsg
1010:             loc_cMsg = THIS.this_oRelatorio.ObterMensagemErro()
1011:             IF !EMPTY(loc_cMsg)
1012:                 MsgErro(loc_cMsg, "Erro")
1013:             ENDIF
1014:         ENDIF
1015:     ENDPROC
1016: 
1017:     *--------------------------------------------------------------------------
1018:     * BtnImprimirClick - Imprime relatorio com dialogo de impressora
1019:     *   Botao 2 do cmg_4c_Botoes. Legado: PROCEDURE impressao
1020:     *   ("Report Form SigCoPcp To PRINTER Prompt NoConsole").
1021:     *--------------------------------------------------------------------------
1022:     PROCEDURE BtnImprimirClick()
1023:         IF !THIS.ValidarFiltrosRelatorio()
1024:             RETURN
1025:         ENDIF
1026:         THIS.FormParaRelatorio()
1027:         IF !THIS.this_oRelatorio.Imprimir()
1028:             LOCAL loc_cMsg
1029:             loc_cMsg = THIS.this_oRelatorio.ObterMensagemErro()
1030:             IF !EMPTY(loc_cMsg)
1031:                 MsgErro(loc_cMsg, "Erro")
1032:             ENDIF
1033:         ENDIF
1034:     ENDPROC
1035: 
1036:     *--------------------------------------------------------------------------
1037:     * BtnEmailClick - Botao 3 do cmg_4c_Botoes ("Arquivos Email" / envelope):
1038:     *   GERA ARQUIVO sobre o cursor do relatorio.
1039:     *
1040:     *   NAO chama ImprimirDireto(). O "PROCEDURE documento" do SCX
1041:     *   ("Report Form SigCoPcp To PRINTER NoConsole") eh codigo ORFAO: medido em
1042:     *   docs/FRAMEWORK_class_codigo_fonte.txt (frmrelatorio.btnReport.Click,
1043:     *   linhas 16200-16255), o botao 3 do framework chama
1044:     *   DocumentoExcel()/fGerPDFCreator, e todas as chamadas a
1045:     *   ThisForm.Documento() estao COMENTADAS (*!*) no bloco desativado do
1046:     *   PDFCreator. Liga-lo a impressao faria a impressora imprimir EM
1047:     *   SILENCIO quando o usuario clica no envelope - divergencia de PILAR 1
1048:     *   que compila, roda e nao da erro.
1049:     *--------------------------------------------------------------------------
1050:     PROCEDURE BtnEmailClick()
1051:         IF !THIS.ValidarFiltrosRelatorio()
1052:             RETURN
1053:         ENDIF
1054:         THIS.FormParaRelatorio()
1055:         IF !THIS.this_oRelatorio.GerarExcel()
1056:             LOCAL loc_cMsg
1057:             loc_cMsg = THIS.this_oRelatorio.ObterMensagemErro()
1058:             IF !EMPTY(loc_cMsg)
1059:                 MsgErro(loc_cMsg, "Erro")
1060:             ENDIF
1061:         ENDIF
1062:     ENDPROC
1063: 
1064:     *--------------------------------------------------------------------------
1065:     * BtnEncerrarClick - Fecha o formulario de relatorio
1066:     *   Botao 4 (Cancel=.T.) do cmg_4c_Botoes. Sem validacao de filtros -
1067:     *   legado: If (This.value <> 4) pula a validacao para este botao.
1068:     *--------------------------------------------------------------------------
1069:     PROCEDURE BtnEncerrarClick()
1070:         THIS.Release()
1071:     ENDPROC
1072: 
1073:     *--------------------------------------------------------------------------
1074:     * AlternarPagina - Troca a pagina ativa do pgf_4c_Paginas
1075:     *   FORM REPORT: o PageFrame tem UMA pagina (Filtros), entao o indice eh
1076:     *   limitado a PageCount - pedido fora da faixa cai na ultima pagina
1077:     *   existente, e indice ausente/invalido cai na primeira.
1078:     *   Garante tambem a visibilidade do PageFrame (AddObject cria Visible=.F.).
1079:     *--------------------------------------------------------------------------
1080:     PROCEDURE AlternarPagina(par_nPagina)
1081:         LOCAL loc_nPagina, loc_oPgf
1082: 
1083:         loc_oPgf = .NULL.
1084:         IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
1085:             loc_oPgf = THIS.pgf_4c_Paginas
1086:         ENDIF
1087: 
1088:         IF VARTYPE(loc_oPgf) = "O"
1089:             loc_nPagina = 1
1090:             IF VARTYPE(par_nPagina) = "N" AND par_nPagina >= 1
1091:                 loc_nPagina = INT(par_nPagina)
1092:             ENDIF
1093: 
1094:             IF loc_nPagina > loc_oPgf.PageCount
1095:                 loc_nPagina = loc_oPgf.PageCount
1096:             ENDIF
1097: 
1098:             loc_oPgf.Visible    = .T.
1099:             loc_oPgf.ActivePage = loc_nPagina
1100:         ENDIF
1101:     ENDPROC
1102: 
1103:     *--------------------------------------------------------------------------
1104:     * ==== FASE 8: contrato de metodos do pipeline (CRUD) sobre form REPORT ====
1105:     *   Os nomes abaixo (BtnBuscarClick / BtnSalvarClick / BtnCancelarClick /
1106:     *   FormParaBO / BOParaForm / HabilitarCampos / LimparCampos /
1107:     *   CarregarLista / AjustarBotoesPorModo) sao a convencao do pipeline de
1108:     *   migracao, nascida do frmcadastro. SIGCOPCP eh frmrelatorio: nao tem
1109:     *   Page2 de Dados, nem grade de registros, nem modo de edicao, nem botao
1110:     *   de gravar - o SCX declara somente 6 TextBox de filtro e herda do
1111:     *   frmrelatorio os 4 botoes (Visualiza / Imprime / DocExcel / Sair).
1112:     *   Cada metodo abaixo eh mapeado para o equivalente REAL deste tipo de
1113:     *   tela (acao de relatorio / filtros), nunca para um botao inventado -
1114:     *   nenhum deles cria controle novo e nenhum deles eh vinculado por
1115:     *   BINDEVENT a botao algum (os 4 bindings reais estao em
1116:     *   ConfigurarPaginaDados). Mesmo mapeamento dos demais forms REPORT do
1117:     *   projeto (referencia: FormSigReAac.prg).
1118:     *--------------------------------------------------------------------------
1119: 
1120:     *--------------------------------------------------------------------------
1121:     * BtnBuscarClick - "Buscar/Consultar" do contrato CRUD.
1122:     *   Em cadastro: abre a busca de um registro da lista.
1123:     *   Em relatorio: o equivalente eh produzir a saida na TELA com os filtros
1124:     *   correntes, isto eh, o botao 1 (Visualiza) do btnReport legado.
1125:     *--------------------------------------------------------------------------
1126:     PROCEDURE BtnBuscarClick()
1127:         THIS.BtnVisualizarClick()
1128:     ENDPROC
1129: 
1130:     *--------------------------------------------------------------------------
1131:     * BtnSalvarClick - "Salvar/Confirmar" do contrato CRUD.
1132:     *   Em cadastro: persiste o registro em edicao.
1133:     *   Em relatorio: nao ha registro a persistir (o SCX nao tem botao de
1134:     *   gravar, nem Insert/Update/Delete em metodo nenhum); o ato de
1135:     *   "confirmar" os filtros escolhidos eh gerar a saida, que por convencao
1136:     *   do projeto eh a impressao - botao 2 (Imprime) do btnReport legado.
1137:     *--------------------------------------------------------------------------
1138:     PROCEDURE BtnSalvarClick()
1139:         THIS.BtnImprimirClick()
1140:     ENDPROC
1141: 
1142:     *--------------------------------------------------------------------------
1143:     * BtnCancelarClick - "Cancelar" do contrato CRUD.
1144:     *   Em cadastro: abandona a edicao e volta para a Lista.
1145:     *   Em relatorio: nao ha edicao a abandonar nem Page1/Page2 para alternar;
1146:     *   o equivalente eh devolver os filtros ao estado inicial da tela
1147:     *   (LimparCampos) e repor o foco no primeiro campo, sem fechar o form.
1148:     *   PUBLIC de proposito: o harness (TesteAutomatico.prg) chama
1149:     *   oForm.BtnCancelarClick() de FORA da classe (CLAUDE.md regra #3).
1150:     *--------------------------------------------------------------------------
1151:     PROCEDURE BtnCancelarClick()
1152:         LOCAL loc_oPagina, loc_oErro
1153:         TRY
1154:             THIS.LimparCampos()
1155:             loc_oPagina = THIS.pgf_4c_Paginas.Page1
1156:             IF VARTYPE(loc_oPagina) = "O" AND PEMSTATUS(loc_oPagina, "txt_4c_Datai", 5)
1157:                 IF !loc_oPagina.txt_4c_Datai.ReadOnly AND loc_oPagina.txt_4c_Datai.Enabled
1158:                     loc_oPagina.txt_4c_Datai.SetFocus()
1159:                 ENDIF
1160:             ENDIF
1161:         CATCH TO loc_oErro
1162:             MsgErro(loc_oErro.Message, "Cancelar")
1163:         ENDTRY
1164:     ENDPROC
1165: 
1166:     *--------------------------------------------------------------------------
1167:     * FormParaBO - Nome do contrato CRUD para a transferencia Form -> BO.
1168:     *   Delega a FormParaRelatorio(), que eh a implementacao REAL (unica fonte
1169:     *   de verdade do mapeamento dos 6 filtros). Nao duplica a lista de campos
1170:     *   aqui: duas copias divergiriam em silencio no primeiro campo novo.
1171:     *--------------------------------------------------------------------------
1172:     PROTECTED PROCEDURE FormParaBO()
1173:         THIS.FormParaRelatorio()
1174:     ENDPROC
1175: 
1176:     *--------------------------------------------------------------------------
1177:     * BOParaForm - Transferencia BO -> Form com TODOS os 6 filtros do SIGCOPCP
1178:     *   (periodo inicial/final, material codigo+descricao, moeda codigo+
1179:     *   descricao - exatamente o conjunto que FormParaRelatorio transfere no
1180:     *   sentido oposto).
1181:     *   Em cadastro: preenche os campos com o registro carregado.
1182:     *   Em relatorio: repoe nos TextBox os filtros guardados no BO - usado
1183:     *   para devolver a tela ao estado dos filtros que geraram a ultima saida.
1184:     *   ConverterParaData (e nao TTOD) porque this_dDataInicial/this_dDataFinal
1185:     *   chegam como DATE quando vem do TextBox e como DATETIME se algum dia
1186:     *   vierem de coluna datetime do SQL Server (CLAUDE.md regra #16).
1187:     *--------------------------------------------------------------------------
1188:     PROTECTED PROCEDURE BOParaForm()
1189:         LOCAL loc_oPagina, loc_lContinuar, loc_oErro
1190:         loc_lContinuar = .T.
1191:         TRY
1192:             IF VARTYPE(THIS.this_oRelatorio) != "O"
1193:                 loc_lContinuar = .F.
1194:             ENDIF
1195:             IF loc_lContinuar
1196:                 loc_oPagina = THIS.pgf_4c_Paginas.Page1
1197:                 WITH THIS.this_oRelatorio
1198:                     loc_oPagina.txt_4c_Datai.Value  = ConverterParaData(.this_dDataInicial)
1199:                     loc_oPagina.txt_4c_Dataf.Value  = ConverterParaData(.this_dDataFinal)
1200:                     loc_oPagina.txt_4c_Mat.Value    = NVL(.this_cMaterial, "")
1201:                     loc_oPagina.txt_4c_DMat.Value   = NVL(.this_cDescMaterial, "")
1202:                     loc_oPagina.txt_4c_Cmoeda.Value = NVL(.this_cMoeda, "")
1203:                     loc_oPagina.txt_4c_Dmoeda.Value = NVL(.this_cDescMoeda, "")
1204:                 ENDWITH
1205:             ENDIF
1206:         CATCH TO loc_oErro
1207:             MsgErro(loc_oErro.Message, "BOParaForm")
1208:         ENDTRY
1209:     ENDPROC
1210: 
1211:     *--------------------------------------------------------------------------
1212:     * HabilitarCampos - Habilita (.T.) ou bloqueia (.F.) os 6 campos de filtro.
1213:     *   Em cadastro: alterna conforme o modo INCLUIR/ALTERAR/VISUALIZAR.
1214:     *   Em relatorio: nao ha modo, mas o metodo eh real e usado para bloquear
1215:     *   os filtros enquanto a saida esta sendo gerada. Usa ReadOnly (e nao
1216:     *   Enabled) para nao mudar as cores dos campos nem impedir a leitura do
1217:     *   que esta na tela. PEMSTATUS antes de cada campo porque o metodo pode
1218:     *   ser chamado pelo harness antes de a pagina estar montada.
1219:     *--------------------------------------------------------------------------
1220:     PROCEDURE HabilitarCampos(par_lHabilitar)
1221:         LOCAL loc_lHabilitar, loc_oPagina, loc_oErro
1222:         TRY
1223:             loc_lHabilitar = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .T.)
1224:             loc_oPagina    = THIS.pgf_4c_Paginas.Page1
1225:             IF VARTYPE(loc_oPagina) = "O"
1226:                 IF PEMSTATUS(loc_oPagina, "txt_4c_Datai", 5)
1227:                     loc_oPagina.txt_4c_Datai.ReadOnly = !loc_lHabilitar
1228:                 ENDIF
1229:                 IF PEMSTATUS(loc_oPagina, "txt_4c_Dataf", 5)
1230:                     loc_oPagina.txt_4c_Dataf.ReadOnly = !loc_lHabilitar
1231:                 ENDIF
1232:                 IF PEMSTATUS(loc_oPagina, "txt_4c_Mat", 5)
1233:                     loc_oPagina.txt_4c_Mat.ReadOnly = !loc_lHabilitar
1234:                 ENDIF
1235:                 IF PEMSTATUS(loc_oPagina, "txt_4c_DMat", 5)
1236:                     loc_oPagina.txt_4c_DMat.ReadOnly = !loc_lHabilitar
1237:                 ENDIF
1238:                 IF PEMSTATUS(loc_oPagina, "txt_4c_Cmoeda", 5)
1239:                     loc_oPagina.txt_4c_Cmoeda.ReadOnly = !loc_lHabilitar
1240:                 ENDIF
1241:                 IF PEMSTATUS(loc_oPagina, "txt_4c_Dmoeda", 5)
1242:                     loc_oPagina.txt_4c_Dmoeda.ReadOnly = !loc_lHabilitar
1243:                 ENDIF
1244:             ENDIF
1245:         CATCH TO loc_oErro
1246:             MsgErro(loc_oErro.Message, "HabilitarCampos")
1247:         ENDTRY
1248:     ENDPROC
1249: 
1250:     *--------------------------------------------------------------------------
1251:     * LimparCampos - Devolve os filtros ao estado INICIAL da tela.
1252:     *   Periodo: vazio nos dois campos - o legado NAO define data nenhuma no
1253:     *   Init (Get_Datai/Get_Dataf ficam {} ate o usuario digitar), entao
1254:     *   inventar DATE() aqui mudaria o resultado do relatorio.
1255:     *   Material / Moeda: voltam ao default do Init legado (SigCdPam.Ouros e
1256:     *   'AU '), aplicado por CarregarPadroesIniciais - a MESMA rotina que
1257:     *   InicializarForm chama, para os dois caminhos nunca divergirem.
1258:     *   Descricoes: vazias, porque quem as preenche eh o lookup do par.
1259:     *--------------------------------------------------------------------------
1260:     PROCEDURE LimparCampos()
1261:         LOCAL loc_oPagina, loc_oErro
1262:         TRY
1263:             loc_oPagina = THIS.pgf_4c_Paginas.Page1
1264:             IF VARTYPE(loc_oPagina) = "O"
1265:                 loc_oPagina.txt_4c_Datai.Value  = {}
1266:                 loc_oPagina.txt_4c_Dataf.Value  = {}
1267:                 loc_oPagina.txt_4c_DMat.Value   = ""
1268:                 loc_oPagina.txt_4c_Dmoeda.Value = ""
1269:                 THIS.CarregarPadroesIniciais()
1270:             ENDIF
1271:         CATCH TO loc_oErro
1272:             MsgErro(loc_oErro.Message, "LimparCampos")
1273:         ENDTRY
1274:     ENDPROC
1275: 
1276:     *--------------------------------------------------------------------------
1277:     * CarregarLista - Nome do contrato CRUD para recarregar a grade da Lista.
1278:     *   SIGCOPCP nao tem lista de registros: o dump do SCX nao declara Grid,
1279:     *   nem AddCursor com grade, nem Page1/Page2 - a unica pagina eh a de
1280:     *   filtros, e os dados consultados vao para o cursor do FRX (TmpImp), nao
1281:     *   para a tela. Criar aqui uma grade seria inventar superficie que o
1282:     *   legado nao tem (viola o PILAR 1). Devolve .T. para o pipeline seguir.
1283:     *   PUBLIC de proposito: o harness chama oForm.CarregarLista() de FORA da
1284:     *   classe (CLAUDE.md regra #3).
1285:     *--------------------------------------------------------------------------
1286:     PROCEDURE CarregarLista()
1287:         RETURN .T.
1288:     ENDPROC
1289: 
1290:     *--------------------------------------------------------------------------
1291:     * AjustarBotoesPorModo - Nome do contrato CRUD para ligar/desligar a barra
1292:     *   conforme o modo (LISTA/INCLUIR/ALTERAR/VISUALIZAR/EXCLUIR).
1293:     *   SIGCOPCP nao tem modo: o btnReport legado nunca desabilita botao algum
1294:     *   - os 4 (Visualizar / Imprimir / Arquivos Email / Encerrar) ficam
1295:     *   sempre disponiveis. Este metodo eh o funil que GARANTE isso, repondo
1296:     *   Enabled = .T. nos botoes que existirem - e eh o lugar certo para
1297:     *   reabilita-los depois de um HabilitarCampos(.F.) (CLAUDE.md regra #40).
1298:     *   Percorre por ButtonCount, nunca por indice fixo (CLAUDE.md regra #3).
1299:     *   PUBLIC de proposito: o harness chama oForm.AjustarBotoesPorModo() de
1300:     *   FORA da classe.
1301:     *--------------------------------------------------------------------------
1302:     PROCEDURE AjustarBotoesPorModo()
1303:         LOCAL loc_nI, loc_oErro
1304:         TRY
1305:             IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
1306:                 FOR loc_nI = 1 TO THIS.cmg_4c_Botoes.ButtonCount
1307:                     THIS.cmg_4c_Botoes.Buttons(loc_nI).Enabled = .T.
1308:                 ENDFOR
1309:             ENDIF
1310:         CATCH TO loc_oErro
1311:             MsgErro(loc_oErro.Message, "AjustarBotoesPorModo")
1312:         ENDTRY
1313:     ENDPROC
1314: 
1315:     *--------------------------------------------------------------------------
1316:     * Destroy - Libera BO de relatorio
1317:     *--------------------------------------------------------------------------
1318:     PROCEDURE Destroy()
1319:         IF VARTYPE(THIS.this_oRelatorio) = "O"
1320:             THIS.this_oRelatorio = .NULL.
1321:         ENDIF
1322:         DODEFAULT()
1323:     ENDPROC
1324: 
1325: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigCoPcpBO.prg):
*==============================================================================
* SIGCOPCPBO.PRG
* Business Object do relatorio "Controle de Producao" (SIGCOPCP)
*
* Herda de RelatorioBase
*==============================================================================

DEFINE CLASS SigCoPcpBO AS RelatorioBase

    *-- Propriedades de filtro (periodo)
    this_dDataInicial   = {}
    this_dDataFinal     = {}

    *-- Propriedades de filtro (material - Get_Mat / Get_DMat no legado)
    this_cMaterial       = ""
    this_cDescMaterial  = ""

    *-- Propriedades de filtro (moeda - getCmoeda / getDmoeda no legado)
    this_cMoeda          = ""
    this_cDescMoeda      = ""

    *-- Nome do cursor PRINCIPAL consumido pelo FRX (legado: Select TmpImp / Go Top
    *   antes do Report Form). csCabecalho tambem alimenta o FRX, mas sempre tem
    *   exatamente 1 linha (Append Blank incondicional) - quem representa "sem
    *   dados para os filtros informados" eh o TmpImp.
    this_cCursorDados    = "TmpImp"

    *-- Nome-base do arquivo de relatorio (SEM path, SEM extensao)
    this_cArquivoRelatorio = "SigCoPcp"

    *--------------------------------------------------------------------------
    * Init - Construtor
    * Legado (SIGCOPCP.Init): cria a conexao, carrega o material padrao
    * (SigCdPam.Ouros) e a moeda padrao ('AU '). Sem conexao, o legado
    * recusava a abertura do form (Return .f.); aqui a carga do default
    * eh tolerante a falha (TRY/CATCH) para nao travar a instanciacao do
    * BO em modo de teste/validacao de UI.
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_nResultado, loc_oErro

        DODEFAULT()

        THIS.this_cTabela            = "SigCdCot"
        THIS.this_cCampoChave        = ""
        THIS.this_cCursorDados       = "TmpImp"
        THIS.this_cArquivoRelatorio  = "SigCoPcp"

        THIS.this_dDataInicial  = DATE()
        THIS.this_dDataFinal    = DATE()
        THIS.this_cMaterial      = ""
        THIS.this_cDescMaterial = ""
        THIS.this_cMoeda         = "AU "
        THIS.this_cDescMoeda     = ""

        TRY
            loc_nResultado = SQLEXEC(gnConnHandle, "SELECT Ouros FROM SigCdPam", "cursor_4c_SigCdPam")
            IF loc_nResultado > 0
                SELECT cursor_4c_SigCdPam
                IF !EOF()
                    THIS.this_cMaterial = TratarNulo(Ouros, "C")
                ENDIF
                USE IN cursor_4c_SigCdPam
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Transcricao literal do metodo "processamento" do legado.
    * Monta o cabecalho (csCabecalho) e o cursor de detalhe (TmpImp) que o
    * SigCoPcp.frx consome. Pipeline:
    *   1) cursor_4c_CotMedia  - cotacao media da moeda no periodo (SigCdCot)
    *   2) cursor_4c_TmpDados  - movimento de producao do periodo (6 tabelas)
    *   3) cursor_4c_TmpFeres  - resultado financeiro do periodo (agregado)
    *   4) cursor_4c_Plani01/02/03 - pipeline de agregacao 100% local (VFP)
    *   5) TmpImp              - cursor final, na mesma ordem do legado
    *   6) csCabecalho         - 1 linha com os filtros usados (sempre criada)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro, loc_cSQL, loc_nResultado
        LOCAL loc_cDataIni, loc_cDataFim, loc_cEmpresa, loc_nMedia

        loc_lSucesso = .F.

        TRY
            loc_cDataIni = FormatarDataSQL(THIS.this_dDataInicial)
            loc_cDataFim = "'" + STRTRAN(FormatarDataSQL(THIS.this_dDataFinal), "'", "") + " 23:59:59'"
            loc_cEmpresa = go_4c_Sistema.cCodEmpresa

            *-- Fecha cursores de uma execucao anterior
            IF USED("csCabecalho")
                USE IN csCabecalho
            ENDIF
            IF USED("cursor_4c_CotMedia")
                USE IN cursor_4c_CotMedia
            ENDIF
            IF USED("cursor_4c_TmpDados")
                USE IN cursor_4c_TmpDados
            ENDIF
            IF USED("cursor_4c_TmpFeres")
                USE IN cursor_4c_TmpFeres
            ENDIF
            IF USED("cursor_4c_Plani01")
                USE IN cursor_4c_Plani01
            ENDIF
            IF USED("cursor_4c_Plani02")
                USE IN cursor_4c_Plani02
            ENDIF
            IF USED("cursor_4c_Plani03")
                USE IN cursor_4c_Plani03
            ENDIF
            IF USED("TmpImp")
                USE IN TmpImp
            ENDIF

            CREATE CURSOR csCabecalho (Cs_datai D, Cs_dataf D, Cs_media N(7,2), Cs_Mat C(10), Cs_Moeda C(3))

            *-- 1) Cotacao media da moeda no periodo (legado: CotMedia)
            loc_cSQL = "SELECT Cmoes, SUM(Valos) AS Total, SUM(1) AS Dias " + ;
                       "FROM SigCdCot " + ;
                       "WHERE Cmoes = " + EscaparSQL(THIS.this_cMoeda) + ;
                       " AND Datas BETWEEN " + loc_cDataIni + " AND " + loc_cDataFim + " " + ;
                       "GROUP BY Cmoes"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_CotMedia")
            IF loc_nResultado < 1
                THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (CotMedia)"
            ELSE
                SELECT cursor_4c_CotMedia
                GO TOP
                loc_nMedia = IIF(RECCOUNT("cursor_4c_CotMedia") = 0, 0, ;
                                 cursor_4c_CotMedia.Total / cursor_4c_CotMedia.Dias * 0.75)

                *-- 2) Movimento de producao do periodo (legado: TmpDados)
                loc_cSQL = "SELECT p.Grupos, p.Contas, c.RClis, c.Grupos, f.Descs, b.Saldos, " + ;
                           "b.Entradas, b.Saidas, b.Freals, a.PesoSais, e.Valors, f.Limites, " + ;
                           "e.Pfalhas, f.Fmaxs, f.Moedas, f.Ganhos, f.Valors AS Valorsf " + ;
                           "FROM SigCdFcx p, SigCdFes a, SigOpCfe b, SigCdCli c, SigOpOpt e, SigIdPcp f " + ;
                           "WHERE p.Emps = " + EscaparSQL(loc_cEmpresa) + ;
                           " AND p.Datas BETWEEN " + loc_cDataIni + " AND " + loc_cDataFim + ;
                           " AND p.Codigos = a.Codigos" + ;
                           " AND a.Codigos = b.Codigos" + ;
                           " AND a.Cpros = b.Cpros" + ;
                           " AND a.TpOps = e.Cods" + ;
                           " AND e.CtrlPds = 'S'" + ;
                           " AND a.Cpros = " + EscaparSQL(THIS.this_cMaterial) + ;
                           " AND (c.TpCps = f.Tipos AND p.Grupos = f.Grupos)" + ;
                           " AND p.Contas = c.IClis" + ;
                           " ORDER BY p.Grupos, p.Contas, c.RClis, c.Grupos, f.Descs, b.Saldos, " + ;
                           "b.Entradas, b.Saidas, b.Freals, a.PesoSais, e.Valors, f.Limites, " + ;
                           "e.Pfalhas, f.Fmaxs, f.Moedas, f.Ganhos, f.Valors"

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TmpDados")
                IF loc_nResultado < 1
                    THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (TmpDados)"
                ELSE
                    *-- 3) Resultado financeiro do periodo (legado: TmpFeres)
                    loc_cSQL = "SELECT p.Grupos, p.Contas, SUM(b.Saldos) AS Saldos, " + ;
                               "SUM(b.Entradas) AS Entradas, SUM(b.Saidas) AS Saidas, " + ;
                               "SUM(b.Freals) AS Freals " + ;
                               "FROM SigCdFcx p, SigOpCfe b " + ;
                               "WHERE p.Emps = " + EscaparSQL(loc_cEmpresa) + ;
                               " AND p.Datas BETWEEN " + loc_cDataIni + " AND " + loc_cDataFim + ;
                               " AND p.Codigos = b.Codigos" + ;
                               " AND b.Cpros = " + EscaparSQL(THIS.this_cMaterial) + ;
                               " GROUP BY p.Grupos, p.Contas"

                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TmpFeres")
                    IF loc_nResultado < 1
                        THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (TmpFeres)"
                    ELSE
                        *-- 4) Pipeline de agregacao 100% local (legado: Plani01/02/03)
                        SELECT Grupos, Contas AS Cods, RClis AS Nomes, Grupos AS Fases, Descs AS Tipos, ;
                               Limites, Fmaxs, Moedas, Ganhos, Valorsf AS Valors, ;
                               SUM(PesoSais * IIF(Valors = 0 OR Limites > 0, 1, 0)) AS TpRzs, ;
                               SUM(PesoSais * IIF(Valors > 0 AND Limites = 0, 1, 0)) AS TpRz2s, ;
                               SUM(PesoSais * IIF(Valors > 0 AND Limites = 0, 1, 0) * Valors) AS VTpRz2s, ;
                               SUM(PesoSais * IIF(Valors > 0 AND Limites = 0, 1, 0) * ;
                                   IIF(Pfalhas > 0, Pfalhas, Fmaxs) / 100) AS FTpRz2s ;
                            FROM cursor_4c_TmpDados ;
                           GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 ;
                            INTO CURSOR cursor_4c_Plani01

                        SELECT a.Grupos, a.Cods, a.Nomes, a.Fases, a.Tipos, ;
                               (b.Saldos + b.Entradas) AS Tents, b.Saidas AS TSais, ;
                               a.TpRzs, a.TpRz2s, a.VTpRz2s, b.FReals, a.Limites, a.FMaxs, ;
                               IIF(a.TpRzs + a.TpRz2s > 0, (b.FReals / (a.TpRzs + a.TpRz2s) * 100), 0000.00) AS PFalha, ;
                               a.Moedas, a.Ganhos, ;
                               (b.FReals - (a.FTpRz2s + (a.TpRzs) * a.FMaxs / 100)) * -1 AS CRedeB, a.Valors ;
                            FROM cursor_4c_Plani01 a, cursor_4c_TmpFeres b ;
                           WHERE a.Grupos + a.Cods = b.Grupos + b.Contas ;
                            INTO CURSOR cursor_4c_Plani02

                        SELECT Grupos, Cods, Nomes, Fases, Tipos, Tents, TSais, TpRz2s, ;
                               (TpRzs + TpRz2s) AS SaldoPs, PFalha, FReals, Moedas AS Moeda, ;
                               (((TpRzs - Limites) * Valors) + (VTpRz2s)) AS Valors, ;
                               ROUND(CRedeB * m.loc_nMedia * IIF(CRedeB > 0, IIF(Ganhos, 1, 0), 1), 2) AS Credito, ;
                               ROUND(CRedeB * IIF(CRedeB > 0, IIF(Ganhos, 1, 0), 1), 2) AS CredDeb ;
                            FROM cursor_4c_Plani02 ;
                            INTO CURSOR cursor_4c_Plani03

                        SELECT RIGHT(ALLTRIM(Cods), 6) AS Cods, Nomes, Fases, Tipos, Tents, TSais, ;
                               TpRz2s, SaldoPs, CredDeb AS CreDeb, PFalha, FReals, Moeda, ;
                               (Valors * IIF(Valors < 0, 0, 1) + Credito) AS Valors ;
                            FROM cursor_4c_Plani03 ;
                           ORDER BY 4, 2 ;
                            INTO CURSOR TmpImp

                        SELECT csCabecalho
                        APPEND BLANK
                        REPLACE Cs_datai WITH THIS.this_dDataInicial, ;
                                Cs_Dataf WITH THIS.this_dDataFinal, ;
                                Cs_media WITH loc_nMedia, ;
                                Cs_Mat   WITH THIS.this_cMaterial, ;
                                Cs_Moeda WITH THIS.this_cMoeda

                        SELECT TmpImp
                        GO TOP

                        IF USED("cursor_4c_Plani01")
                            USE IN cursor_4c_Plani01
                        ENDIF
                        IF USED("cursor_4c_Plani02")
                            USE IN cursor_4c_Plani02
                        ENDIF
                        IF USED("cursor_4c_Plani03")
                            USE IN cursor_4c_Plani03
                        ENDIF
                        IF USED("cursor_4c_TmpDados")
                            USE IN cursor_4c_TmpDados
                        ENDIF
                        IF USED("cursor_4c_TmpFeres")
                            USE IN cursor_4c_TmpFeres
                        ENDIF
                        IF USED("cursor_4c_CotMedia")
                            USE IN cursor_4c_CotMedia
                        ENDIF

                        IF RECCOUNT("TmpImp") = 0
                            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                        ELSE
                            loc_lSucesso = .T.
                        ENDIF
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
    * ImprimirDireto - Imprime sem dialogo, direto na impressora padrao
    *   Transcricao do "PROCEDURE documento" do SIGCOPCP.SCX
    *   ("Report Form SigCoPcp To PRINTER NoConsole").
    *
    *   DIVERGENCIA REGISTRADA (nao chamar de "fiel ao legado"): esse
    *   PROCEDURE documento eh CODIGO ORFAO no legado. Medido em
    *   docs/FRAMEWORK_class_codigo_fonte.txt (frmrelatorio.btnReport.Click,
    *   linhas 16200-16255): o Click despacha Value=1 -> Visualizacao(),
    *   Value=2 -> Impressao(), Value=3 -> DocumentoExcel()/fGerPDFCreator e
    *   Value=4 -> Release. As UNICAS ocorrencias de ThisForm.Documento() no
    *   framework estao COMENTADAS (*!*), no bloco desativado do PDFCreator -
    *   ou seja, botao nenhum alcanca este metodo no sistema legado.
    *   Mantido aqui apenas como transcricao do que o SCX declara; NAO esta
    *   ligado ao botao 3 (ver GerarExcel abaixo), porque o botao 3 eh o
    *   "Arquivos Email"/envelope e liga-lo a impressao faria a impressora
    *   imprimir em silencio ao clicar no envelope.
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirDireto()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "ImprimirDireto")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Gera o arquivo do botao 3 ("Arquivos Email") sobre o
    *   cursor do relatorio, que eh o que o frmrelatorio legado faz nesse
    *   botao (DocumentoExcel -> arquivo .xls/.txt). SigPrPdf (o dialogo que
    *   pede o nome do arquivo) e fGerPDFCreator nao foram portados, entao o
    *   nome eh derivado do relatorio + data e informado ao usuario.
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_cArquivo = gc_4c_CaminhoReports + "SigCoPcp_" + ;
                               STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, ;
                                       "ASCII", loc_cArquivo)
                IF FILE(loc_cArquivo)
                    MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Arquivos Email")
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a ultima mensagem de erro registrada
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Identificador do relatorio para fins de auditoria
    * (composto por periodo, material e moeda filtrados)
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave
        loc_cChave = "COPCP|" + ;
                     IIF(EMPTY(THIS.this_dDataInicial), "        ", DTOS(THIS.this_dDataInicial)) + "|" + ;
                     IIF(EMPTY(THIS.this_dDataFinal), "        ", DTOS(THIS.this_dDataFinal)) + "|" + ;
                     ALLTRIM(THIS.this_cMaterial) + "|" + ;
                     ALLTRIM(THIS.this_cMoeda)
        RETURN loc_cChave
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera os cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("TmpImp")
            USE IN TmpImp
        ENDIF
        IF USED("csCabecalho")
            USE IN csCabecalho
        ENDIF
        IF USED("cursor_4c_CotMedia")
            USE IN cursor_4c_CotMedia
        ENDIF
        IF USED("cursor_4c_TmpDados")
            USE IN cursor_4c_TmpDados
        ENDIF
        IF USED("cursor_4c_TmpFeres")
            USE IN cursor_4c_TmpFeres
        ENDIF
        IF USED("cursor_4c_Plani01")
            USE IN cursor_4c_Plani01
        ENDIF
        IF USED("cursor_4c_Plani02")
            USE IN cursor_4c_Plani02
        ENDIF
        IF USED("cursor_4c_Plani03")
            USE IN cursor_4c_Plani03
        ENDIF
        IF USED("cursor_4c_SigCdPam")
            USE IN cursor_4c_SigCdPam
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE

