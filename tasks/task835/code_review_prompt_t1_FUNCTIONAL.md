# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (18)
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [OPTIONGROUP-LEFT] OptionGroup com ButtonCount=2 mas Buttons(2) NAO tem .Left definido. Sem .Left, todos os Buttons ficam sobrepostos no Left=0 e usuario so ve o primeiro. OBRIGATORIO definir .Left, .Top, .AutoSize, .ForeColor, .Themes em CADA Button.
- [OPTIONGROUP-LEFT] OptionGroup com ButtonCount=3 mas Buttons(2) NAO tem .Left definido. Sem .Left, todos os Buttons ficam sobrepostos no Left=0 e usuario so ve o primeiro. OBRIGATORIO definir .Left, .Top, .AutoSize, .ForeColor, .Themes em CADA Button.
- [OPTIONGROUP-LEFT] OptionGroup com ButtonCount=3 mas Buttons(2) NAO tem .Left definido. Sem .Left, todos os Buttons ficam sobrepostos no Left=0 e usuario so ve o primeiro. OBRIGATORIO definir .Left, .Top, .AutoSize, .ForeColor, .Themes em CADA Button.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarCodServico' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarCodServicoValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDescServico' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDescServicoValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarCondPagto' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarCondPagtoValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDepartamentoCod' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDepartamentoCodValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDepartamentoDesc' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDepartamentoDescValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [GRID-WITH] Bloco WITH ENDPROC define .RecordSource E acessa .Column dentro do mesmo WITH. Isso causa 'Unknown member COLUMN1' porque colunas nao sao criadas imediatamente dentro de WITH. SOLUCAO: Mover .RecordSource e .ColumnCount para FORA do WITH (usar referencia explicita: ENDPROC.RecordSource).
- [GRID-HEADER] Header Caption 'Operações' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Operaçoes, G, OS. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Departamento' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Operaçoes, G, OS. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Operação' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Operaçoes, G, OS. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Serviço' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Operaçoes, G, OS. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Cond Pagto' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Operaçoes, G, OS. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Valor Serviço' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Operaçoes, G, OS. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [LAYOUT-POSITION] Controle 'Optiongroup2' (parent: SIGATAOP.PAGINA.DADOS): Top original=268 vs migrado 'obj_4c_Optiongroup2' Top=304 (diff=36px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigAtAop.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1999 linhas total):

*-- Linhas 25 a 155:
25:     *===========================================================================
26:     * Init - Inicializa o formulario
27:     * REGRA CRITICA: Apenas RETURN DODEFAULT()
28:     * FormBase.Init() ja chama InicializarForm() - NAO duplicar a chamada!
29:     *===========================================================================
30:     PROCEDURE Init()
31:         RETURN DODEFAULT()
32:     ENDPROC
33: 
34:     *===========================================================================
35:     * InicializarForm - Configura estrutura completa
36:     * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
37:     *===========================================================================
38:     PROTECTED PROCEDURE InicializarForm()
39:         LOCAL loc_lSucesso
40:         loc_lSucesso = .F.
41: 
42:         TRY
43:             THIS.this_oBusinessObject = CREATEOBJECT("SigAtAopBO")
44: 
45:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
46:                 MostrarErro("Erro ao criar SigAtAopBO" + CHR(13) + ;
47:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
48:                     "FormSigAtAop.InicializarForm")
49:             ELSE
50:                 THIS.ConfigurarPageFrame()
51:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
52:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
53:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
54:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
55:                 THIS.pgf_4c_Paginas.Visible = .T.
56:                 THIS.pgf_4c_Paginas.ActivePage = 1
57:                 THIS.this_cModoAtual = "LISTA"
58: 
59:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
60:                     IF PEMSTATUS(THIS, "CarregarLista", 5)
61:                         THIS.CarregarLista()
62:                     ENDIF
63:                     THIS.CarregarCursorServicos()
64:                 ENDIF
65: 
66:                 loc_lSucesso = .T.
67:             ENDIF
68: 
69:         CATCH TO loException
70:             MostrarErro("Erro ao inicializar FormSigAtAop:" + CHR(13) + ;
71:                 loException.Message + CHR(13) + ;
72:                 "Linha: " + TRANSFORM(loException.LineNo), ;
73:                 "FormSigAtAop.InicializarForm")
74:         ENDTRY
75: 
76:         RETURN loc_lSucesso
77:     ENDPROC
78: 
79:     *===========================================================================
80:     * ConfigurarPageFrame - Cria PageFrame com Page1 (Lista) e Page2 (Dados)
81:     * Top=-29 para esconder abas; controles compensam +29 no Top
82:     *===========================================================================
83:     PROTECTED PROCEDURE ConfigurarPageFrame()
84:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
85: 
86:         WITH THIS.pgf_4c_Paginas
87:             .PageCount = 2
88:             .Top       = -29
89:             .Left      = 0
90:             .Width     = THIS.Width
91:             .Height    = THIS.Height + 29
92:             .Tabs      = .F.
93:             .Visible   = .T.
94: 
95:             .Page1.Caption   = "Lista"
96:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
97:             .Page1.BackColor = RGB(255, 255, 255)
98: 
99:             .Page2.Caption   = "Dados"
100:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
101:             .Page2.BackColor = RGB(255, 255, 255)
102:         ENDWITH
103: 
104:         THIS.ConfigurarPaginaLista()
105:         THIS.ConfigurarPaginaDados()
106:     ENDPROC
107: 
108:     *===========================================================================
109:     * ConfigurarPaginaLista - Estrutura completa da Page1 (Lista)
110:     * Cria faixa do cabecalho (PRIMEIRO AddObject, regra #11), botoes CRUD,
111:     * container de saida (regra #10 - canonico, prevalece sobre o legado) e
112:     * o grid que lista os registros de cursor_4c_Dados (operacoes do
113:     * departamento - SigCdSOp, populado por SigAtAopBO.Buscar()).
114:     *===========================================================================
115:     PROTECTED PROCEDURE ConfigurarPaginaLista()
116:         LOCAL loc_oPagina
117:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
118: 
119:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
120: 
121:         *-- Container Cabecalho (cntSombra no legado) - PRIMEIRO AddObject da pagina
122:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
123:         WITH loc_oPagina.cnt_4c_Cabecalho
124:             .Top         = 31
125:             .Left        = 0
126:             .Width       = THIS.Width
127:             .Height      = 80
128:             .BackColor   = RGB(100, 100, 100)
129:             .BorderWidth = 0
130:             .Visible     = .T.
131:         ENDWITH
132: 
133:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
134:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
135:             .Caption   = THIS.Caption
136:             .Top       = 15
137:             .Left      = 10
138:             .Width     = 769
139:             .Height    = 40
140:             .FontName  = "Tahoma"
141:             .FontSize  = 16
142:             .FontBold  = .T.
143:             .ForeColor = RGB(0, 0, 0)
144:             .BackStyle = 0
145:             .AutoSize  = .F.
146:             .Visible   = .T.
147:         ENDWITH
148: 
149:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
150:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
151:             .Caption   = THIS.Caption
152:             .Top       = 18
153:             .Left      = 10
154:             .Width     = 769
155:             .Height    = 46

*-- Linhas 197 a 414:
197:             .AutoSize        = .F.
198:             .Visible         = .T.
199:         ENDWITH
200:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
201: 
202:         *-- Botao Visualizar (Left=80)
203:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
204:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
205:             .Caption         = "Visualizar"
206:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
207:             .PicturePosition = 13
208:             .Top             = 5
209:             .Left            = 80
210:             .Width           = 75
211:             .Height          = 75
212:             .FontName        = "Tahoma"
213:             .FontBold        = .T.
214:             .FontItalic      = .T.
215:             .FontSize        = 8
216:             .ForeColor       = RGB(90, 90, 90)
217:             .BackColor       = RGB(255, 255, 255)
218:             .Themes          = .F.
219:             .SpecialEffect   = 0
220:             .MousePointer    = 15
221:             .WordWrap        = .T.
222:             .AutoSize        = .F.
223:             .Visible         = .T.
224:         ENDWITH
225:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
226: 
227:         *-- Botao Alterar (Left=155)
228:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
229:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
230:             .Caption         = "Alterar"
231:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
232:             .PicturePosition = 13
233:             .Top             = 5
234:             .Left            = 155
235:             .Width           = 75
236:             .Height          = 75
237:             .FontName        = "Tahoma"
238:             .FontBold        = .T.
239:             .FontItalic      = .T.
240:             .FontSize        = 8
241:             .ForeColor       = RGB(90, 90, 90)
242:             .BackColor       = RGB(255, 255, 255)
243:             .Themes          = .F.
244:             .SpecialEffect   = 0
245:             .MousePointer    = 15
246:             .WordWrap        = .T.
247:             .AutoSize        = .F.
248:             .Visible         = .T.
249:         ENDWITH
250:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
251: 
252:         *-- Botao Excluir (Left=230)
253:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
254:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
255:             .Caption         = "Excluir"
256:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
257:             .PicturePosition = 13
258:             .Top             = 5
259:             .Left            = 230
260:             .Width           = 75
261:             .Height          = 75
262:             .FontName        = "Tahoma"
263:             .FontBold        = .T.
264:             .FontItalic      = .T.
265:             .FontSize        = 8
266:             .ForeColor       = RGB(90, 90, 90)
267:             .BackColor       = RGB(255, 255, 255)
268:             .Themes          = .F.
269:             .SpecialEffect   = 0
270:             .MousePointer    = 15
271:             .WordWrap        = .T.
272:             .AutoSize        = .F.
273:             .Visible         = .T.
274:         ENDWITH
275:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
276: 
277:         *-- Botao Buscar (Left=305)
278:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
279:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
280:             .Caption         = "Buscar"
281:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
282:             .PicturePosition = 13
283:             .Top             = 5
284:             .Left            = 305
285:             .Width           = 75
286:             .Height          = 75
287:             .FontName        = "Tahoma"
288:             .FontBold        = .T.
289:             .FontItalic      = .T.
290:             .FontSize        = 8
291:             .ForeColor       = RGB(90, 90, 90)
292:             .BackColor       = RGB(255, 255, 255)
293:             .Themes          = .F.
294:             .SpecialEffect   = 0
295:             .MousePointer    = 15
296:             .WordWrap        = .T.
297:             .AutoSize        = .F.
298:             .Visible         = .T.
299:         ENDWITH
300:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
301: 
302:         *-- Container Saida - PADRAO CANONICO (regra #10, prevalece sobre o legado)
303:         loc_oPagina.AddObject("cnt_4c_Saida", "Container")
304:         WITH loc_oPagina.cnt_4c_Saida
305:             .Top         = 29
306:             .Left        = 917
307:             .Width       = 90
308:             .Height      = 85
309:             .BackStyle   = 0
310:             .BorderWidth = 0
311:             .Visible     = .T.
312:         ENDWITH
313: 
314:         *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
315:         loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
316:         WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
317:             .Caption         = "Encerrar"
318:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
319:             .PicturePosition = 13
320:             .Top             = 5
321:             .Left            = 5
322:             .Width           = 75
323:             .Height          = 75
324:             .FontName        = "Tahoma"
325:             .FontBold        = .T.
326:             .FontItalic      = .T.
327:             .FontSize        = 8
328:             .ForeColor       = RGB(90, 90, 90)
329:             .BackColor       = RGB(255, 255, 255)
330:             .Themes          = .F.
331:             .SpecialEffect   = 0
332:             .MousePointer    = 15
333:             .WordWrap        = .T.
334:             .AutoSize        = .F.
335:             .Visible         = .T.
336:         ENDWITH
337:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
338: 
339:         *-- Grid de listagem (cursor_4c_Dados: operacoes do departamento - SigCdSOp)
340:         *-- Canonico framework: Top=117 (88+29 compensacao), Left=12, Width=950, Height=476
341:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
342:         *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
343:         loc_oPagina.grd_4c_Lista.ColumnCount = 5
344:         WITH loc_oPagina.grd_4c_Lista
345:             .Top                = 117
346:             .Left               = 12
347:             .Width              = 950
348:             .Height             = 476
349:             .FontName           = "Verdana"
350:             .FontSize           = 8
351:             .ForeColor          = RGB(90, 90, 90)
352:             .BackColor          = RGB(255, 255, 255)
353:             .GridLineColor      = RGB(238, 238, 238)
354:             .HighlightBackColor = RGB(255, 255, 255)
355:             .HighlightForeColor = RGB(15, 41, 104)
356:             .HighlightStyle     = 2
357:             .DeleteMark         = .F.
358:             .RecordMark         = .F.
359:             .RowHeight          = 16
360:             .ScrollBars         = 2
361:             .GridLines          = 3
362:             .Visible            = .T.
363:         ENDWITH
364:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
365: 
366:         THIS.TornarControlesVisiveis(loc_oPagina)
367:     ENDPROC
368: 
369:     *===========================================================================
370:     * ConfigurarPaginaDados - Estrutura base da Page2 (Dados)
371:     * Cria faixa do cabecalho (regra #11, nas duas paginas) e container
372:     * vazio para os botoes de acao. Campos sao preenchidos nas Fases 5-6.
373:     *===========================================================================
374:     PROTECTED PROCEDURE ConfigurarPaginaDados()
375:         LOCAL loc_oPagina
376:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
377: 
378:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
379: 
380:         *-- Container Cabecalho (regra #11 - faixa tambem na pagina Dados)
381:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
382:         WITH loc_oPagina.cnt_4c_Cabecalho
383:             .Top         = 31
384:             .Left        = 0
385:             .Width       = THIS.Width
386:             .Height      = 80
387:             .BackColor   = RGB(100, 100, 100)
388:             .BorderWidth = 0
389:             .Visible     = .T.
390:         ENDWITH
391: 
392:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
393:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
394:             .Caption   = THIS.Caption
395:             .Top       = 15
396:             .Left      = 10
397:             .Width     = 769
398:             .Height    = 40
399:             .FontName  = "Tahoma"
400:             .FontSize  = 16
401:             .FontBold  = .T.
402:             .ForeColor = RGB(0, 0, 0)
403:             .BackStyle = 0
404:             .AutoSize  = .F.
405:             .Visible   = .T.
406:         ENDWITH
407: 
408:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
409:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
410:             .Caption   = THIS.Caption
411:             .Top       = 18
412:             .Left      = 10
413:             .Width     = 769
414:             .Height    = 46

*-- Linhas 457 a 548:
457:             .AutoSize        = .F.
458:             .Visible         = .T.
459:         ENDWITH
460:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
461: 
462:         *-- Botao Cancelar (Left=80)
463:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
464:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
465:             .Caption         = "Encerrar"
466:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
467:             .PicturePosition = 13
468:             .Top             = 5
469:             .Left            = 80
470:             .Width           = 75
471:             .Height          = 75
472:             .FontName        = "Tahoma"
473:             .FontBold        = .T.
474:             .FontItalic      = .T.
475:             .FontSize        = 8
476:             .ForeColor       = RGB(90, 90, 90)
477:             .BackColor       = RGB(255, 255, 255)
478:             .Themes          = .F.
479:             .SpecialEffect   = 0
480:             .MousePointer    = 15
481:             .WordWrap        = .T.
482:             .AutoSize        = .F.
483:             .Visible         = .T.
484:         ENDWITH
485:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
486: 
487:         *-- FASE 5/8: Campos principais - Parte 1 (Departamento + Grade de Operacoes)
488:         THIS.ConfigurarCamposDepartamento(loc_oPagina)
489:         THIS.ConfigurarGradeOperacoes(loc_oPagina)
490:         THIS.ConfigurarOpcoesBaixaPagamento(loc_oPagina)
491: 
492:         *-- FASE 6/8: Campos restantes - Parte 2 (Servico/ISS/Cond Pagto/Valor)
493:         THIS.ConfigurarCamposServico(loc_oPagina)
494: 
495:         THIS.TornarControlesVisiveis(loc_oPagina)
496:     ENDPROC
497: 
498:     *===========================================================================
499:     * ConfigurarCamposServico - Dados do Servico (Page2) - 2a metade dos campos
500:     * Legado: Label2/get_CodServ (SigCdPro.cPros), Label5/get_VlServ
501:     * (nVlServs), Label3/get_ISS (nAliIss), Label4/get_CondPag (SigOpFp.fPags).
502:     * get_CodServ/get_DescServ fazem lookup bidirecional no cursor LOCAL
503:     * cursor_4c_Servicos (equivalente ao crSigCdPro do legado: produtos do
504:     * grupo marcado como Servico, SigCdGrp.Servicos=1), carregado uma vez em
505:     * InicializarForm -> CarregarCursorServicos. get_CondPag faz fwBuscaExt
506:     * em SigOpFp (fPags).
507:     *===========================================================================
508:     PROTECTED PROCEDURE ConfigurarCamposServico(par_oPagina)
509:         par_oPagina.AddObject("lbl_4c_Label2", "Label")
510:         WITH par_oPagina.lbl_4c_Label2
511:             .Caption   = "C" + CHR(243) + "d. Servi" + CHR(231) + "o :"
512:             .Top       = 460
513:             .Left      = 143
514:             .Width     = 70
515:             .Height    = 15
516:             .FontName  = "Tahoma"
517:             .FontSize  = 8
518:             .ForeColor = RGB(90, 90, 90)
519:             .BackStyle = 0
520:             .AutoSize  = .F.
521:             .Alignment = 0
522:             .Visible   = .T.
523:         ENDWITH
524: 
525:         *-- get_CodServ -> txt_4c__CodServ (SigCdPro.cPros, char(14) - rule #19)
526:         par_oPagina.AddObject("txt_4c__CodServ", "TextBox")
527:         WITH par_oPagina.txt_4c__CodServ
528:             .Top       = 453
529:             .Left      = 222
530:             .Width     = 108
531:             .Height    = 25
532:             .MaxLength = 14
533:             .Format    = "K"
534:             .FontName  = "Tahoma"
535:             .FontSize  = 8
536:             .ForeColor = RGB(90, 90, 90)
537:             .Value     = ""
538:             .Visible   = .T.
539:         ENDWITH
540: 
541:         *-- get_DescServ -> txt_4c__DescServ (SigCdPro.dPros, char(65))
542:         par_oPagina.AddObject("txt_4c__DescServ", "TextBox")
543:         WITH par_oPagina.txt_4c__DescServ
544:             .Top       = 453
545:             .Left      = 331
546:             .Width     = 298
547:             .Height    = 25
548:             .MaxLength = 65

*-- Linhas 556 a 600:
556: 
557:         *-- Lookup bidirecional em cursor_4c_Servicos (local) - regra #47:
558:         *-- LostFocus, nao KeyPress (o legado so valida ao SAIR do campo).
559:         BINDEVENT(par_oPagina.txt_4c__CodServ,  "LostFocus", THIS, "ValidarCodServico")
560:         BINDEVENT(par_oPagina.txt_4c__DescServ, "LostFocus", THIS, "ValidarDescServico")
561: 
562:         par_oPagina.AddObject("lbl_4c_Label3", "Label")
563:         WITH par_oPagina.lbl_4c_Label3
564:             .Caption   = "% ISS :"
565:             .Top       = 486
566:             .Left      = 337
567:             .Width     = 39
568:             .Height    = 15
569:             .FontName  = "Tahoma"
570:             .FontSize  = 8
571:             .ForeColor = RGB(90, 90, 90)
572:             .BackStyle = 0
573:             .AutoSize  = .F.
574:             .Alignment = 0
575:             .Visible   = .T.
576:         ENDWITH
577: 
578:         *-- get_ISS -> txt_4c__ISS (SigCdSOp.nAliIss, numeric(4,2))
579:         par_oPagina.AddObject("txt_4c__ISS", "TextBox")
580:         WITH par_oPagina.txt_4c__ISS
581:             .Top       = 482
582:             .Left      = 384
583:             .Width     = 50
584:             .Height    = 25
585:             .InputMask = "99.99"
586:             .Format    = "K"
587:             .FontName  = "Tahoma"
588:             .FontSize  = 8
589:             .ForeColor = RGB(90, 90, 90)
590:             .Value     = 0
591:             .Visible   = .T.
592:         ENDWITH
593: 
594:         par_oPagina.AddObject("lbl_4c_Label4", "Label")
595:         WITH par_oPagina.lbl_4c_Label4
596:             .Caption   = "Cond Pagto : "
597:             .Top       = 486
598:             .Left      = 437
599:             .Width     = 68
600:             .Height    = 15

*-- Linhas 624 a 709:
624:         ENDWITH
625: 
626:         *-- Lookup em SigOpFp (fPags) - regra #47: LostFocus.
627:         BINDEVENT(par_oPagina.txt_4c__CondPag, "LostFocus", THIS, "ValidarCondPagto")
628: 
629:         par_oPagina.AddObject("lbl_4c_Label5", "Label")
630:         WITH par_oPagina.lbl_4c_Label5
631:             .Caption   = "Valor Servi" + CHR(231) + "o :"
632:             .Top       = 488
633:             .Left      = 142
634:             .Width     = 71
635:             .Height    = 15
636:             .FontName  = "Tahoma"
637:             .FontSize  = 8
638:             .ForeColor = RGB(90, 90, 90)
639:             .BackStyle = 0
640:             .AutoSize  = .F.
641:             .Alignment = 0
642:             .Visible   = .T.
643:         ENDWITH
644: 
645:         *-- get_VlServ -> txt_4c__VlServ (SigCdSOp.nVlServs, numeric(11,2))
646:         par_oPagina.AddObject("txt_4c__VlServ", "TextBox")
647:         WITH par_oPagina.txt_4c__VlServ
648:             .Top       = 482
649:             .Left      = 222
650:             .Width     = 110
651:             .Height    = 25
652:             .InputMask = "9,999,999.99"
653:             .Format    = "K"
654:             .FontName  = "Tahoma"
655:             .FontSize  = 8
656:             .ForeColor = RGB(90, 90, 90)
657:             .Value     = 0
658:             .Visible   = .T.
659:         ENDWITH
660:     ENDPROC
661: 
662:     *===========================================================================
663:     * ConfigurarCamposDepartamento - Selecao do Departamento (Page2)
664:     * Legado: SIGATAOP.PAGINA.DADOS.Label1 / GetCodDp / GetDesDp
665:     * GetCodDp.Valid faz fwBuscaExt em SigCdDpt (Codigos/Descricaos) e preenche
666:     * GetDesDp; GetDesDp.Valid faz o caminho inverso. O BINDEVENT dessa busca
667:     * (F4/LostFocus -> SigCdDpt) eh cablado na fase de lookups (regra #47).
668:     *===========================================================================
669:     PROTECTED PROCEDURE ConfigurarCamposDepartamento(par_oPagina)
670:         par_oPagina.AddObject("lbl_4c_Label1", "Label")
671:         WITH par_oPagina.lbl_4c_Label1
672:             .Caption   = "Departamento :"
673:             .Top       = 211
674:             .Left      = 135
675:             .Width     = 78
676:             .Height    = 15
677:             .FontName  = "Tahoma"
678:             .FontSize  = 8
679:             .ForeColor = RGB(90, 90, 90)
680:             .BackStyle = 0
681:             .AutoSize  = .F.
682:             .Alignment = 0
683:             .Visible   = .T.
684:         ENDWITH
685: 
686:         *-- GetCodDp -> txt_4c_CodDp (this_cCodigo: codigo do Departamento, SigCdDpt)
687:         par_oPagina.AddObject("txt_4c_CodDp", "TextBox")
688:         WITH par_oPagina.txt_4c_CodDp
689:             .Top       = 204
690:             .Left      = 227
691:             .Width     = 100
692:             .Height    = 25
693:             .FontName  = "Tahoma"
694:             .FontSize  = 8
695:             .ForeColor = RGB(90, 90, 90)
696:             .Value     = ""
697:             .Visible   = .T.
698:         ENDWITH
699: 
700:         *-- GetDesDp -> txt_4c_DesDp (descricao do Departamento, somente leitura)
701:         par_oPagina.AddObject("txt_4c_DesDp", "TextBox")
702:         WITH par_oPagina.txt_4c_DesDp
703:             .Top       = 204
704:             .Left      = 330
705:             .Width     = 280
706:             .Height    = 25
707:             .FontName  = "Tahoma"
708:             .FontSize  = 8
709:             .ForeColor = RGB(90, 90, 90)

*-- Linhas 717 a 1350:
717:         *-- GetCodDp.Valid busca por Codigos, GetDesDp.Valid busca por
718:         *-- Descricaos; os dois preenchem AMBOS os campos (regra #47: LostFocus,
719:         *-- nao KeyPress - o legado so valida ao SAIR do campo).
720:         BINDEVENT(par_oPagina.txt_4c_CodDp, "LostFocus", THIS, "ValidarDepartamentoCod")
721:         BINDEVENT(par_oPagina.txt_4c_DesDp, "LostFocus", THIS, "ValidarDepartamentoDesc")
722:     ENDPROC
723: 
724:     *===========================================================================
725:     * ConfigurarGradeOperacoes - Grade de Operacoes do Departamento (Page2)
726:     * Legado: SIGATAOP.PAGINA.DADOS.Grid1 (Operacoes/G/OS) + Commandgroup1
727:     * (Inserir/Excluir linha). Cada linha da grade = 1 operacao (dopes) do
728:     * departamento, com os flags Gera Operacao (geropers) e Gera Ordem de
729:     * Servico (geropservs). Grade local (cursor_4c_GradeOperacoes); a coluna
730:     * Operacao ganha lookup F4 (SigCdOpe) na fase de lookups, e a populacao a
731:     * partir do departamento selecionado entra na fase de carga de dados.
732:     *===========================================================================
733:     PROTECTED PROCEDURE ConfigurarGradeOperacoes(par_oPagina)
734:         IF !USED("cursor_4c_GradeOperacoes")
735:             SET NULL ON
736:             CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
737:             SET NULL OFF
738:         ENDIF
739: 
740:         par_oPagina.AddObject("grd_4c_Dados", "Grid")
741:         *-- ColumnCount e RecordSource FORA do WITH (Problema 36)
742:         par_oPagina.grd_4c_Dados.ColumnCount  = 3
743:         par_oPagina.grd_4c_Dados.RecordSource = "cursor_4c_GradeOperacoes"
744:         WITH par_oPagina.grd_4c_Dados
745:             .Top        = 234
746:             .Left       = 208
747:             .Width      = 245
748:             .Height     = 214
749:             .FontName   = "Tahoma"
750:             .FontSize   = 8
751:             .ForeColor  = RGB(90, 90, 90)
752:             .BackColor  = RGB(255, 255, 255)
753:             .DeleteMark = .F.
754:             .RecordMark = .F.
755:             .ScrollBars = 2
756:             .GridLines  = 3
757: 
758:             *-- ControlSource APOS RecordSource (Problema 48 - senao eh sobrescrito)
759:             .Column1.ControlSource = "cursor_4c_GradeOperacoes.dopes"
760:             .Column2.ControlSource = "cursor_4c_GradeOperacoes.geropers"
761:             .Column3.ControlSource = "cursor_4c_GradeOperacoes.geropservs"
762: 
763:             .Column1.Width = 150
764:             .Column2.Width = 40
765:             .Column3.Width = 40
766: 
767:             *-- Headers APOS RecordSource (Problema 2/32 - RecordSource reseta captions)
768:             .Column1.Header1.Caption = "Opera" + CHR(231) + CHR(245) + "es"
769:             .Column2.Header1.Caption = "G"
770:             .Column3.Header1.Caption = "OS"
771: 
772:             *-- Lookup da Operacao (SigCdOpe/Dopes): classe TextBox com Valid
773:             *-- embutido (regra #46/#18) - BINDEVENT em Valid de Column.Text1
774:             *-- nao eh confiavel.
775:             .Column1.AddObject("txt_4c_Operacao", "TextBoxOperacaoSOp_4c")
776:             .Column1.CurrentControl = "txt_4c_Operacao"
777:             .Column1.Sparse         = .F.
778: 
779:             .Visible = .T.
780:         ENDWITH
781: 
782:         *-- Commandgroup1 -> obj_4c_Commandgroup1 (Inserir/Excluir linha da grade)
783:         par_oPagina.AddObject("obj_4c_Commandgroup1", "CommandGroup")
784:         WITH par_oPagina.obj_4c_Commandgroup1
785:             .ButtonCount = 2
786:             .Top         = 395
787:             .Left        = 467
788:             .Width       = 90
789:             .Height      = 50
790:             .Visible     = .T.
791:         ENDWITH
792: 
793:         WITH par_oPagina.obj_4c_Commandgroup1.Buttons(1)
794:             .Caption  = "Inserir"
795:             .FontName = "Tahoma"
796:             .FontSize = 8
797:         ENDWITH
798: 
799:         WITH par_oPagina.obj_4c_Commandgroup1.Buttons(2)
800:             .Caption  = "Excluir"
801:             .FontName = "Tahoma"
802:             .FontSize = 8
803:         ENDWITH
804: 
805:         BINDEVENT(par_oPagina.obj_4c_Commandgroup1, "Click", THIS, "GradeOperacoesClick")
806:     ENDPROC
807: 
808:     *===========================================================================
809:     * GradeOperacoesClick - Handler do Commandgroup1 (Inserir/Excluir linha)
810:     * Legado: Button1.Click insere linha em branco (se nao houver uma vazia) e
811:     * foca a 1a coluna; Button2.Click exclui a linha atual e volta ao topo.
812:     * REGRA #3/#17: metodo PUBLIC (BINDEVENT exige) e CATCH nunca silencioso.
813:     *===========================================================================
814:     PROCEDURE GradeOperacoesClick()
815:         LOCAL loc_nOpcao
816: 
817:         TRY
818:             loc_nOpcao = THIS.pgf_4c_Paginas.Page2.obj_4c_Commandgroup1.Value
819: 
820:             IF !USED("cursor_4c_GradeOperacoes")
821:                 SET NULL ON
822:                 CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
823:                 SET NULL OFF
824:             ENDIF
825: 
826:             IF loc_nOpcao = 1
827:                 SELECT cursor_4c_GradeOperacoes
828:                 LOCATE FOR EMPTY(dopes)
829:                 IF EOF()
830:                     APPEND BLANK
831:                     REPLACE geropers WITH 0, geropservs WITH 0
832:                     GO BOTTOM
833:                 ENDIF
834:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.SetFocus()
835:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Column1.SetFocus()
836:             ELSE
837:                 IF RECCOUNT("cursor_4c_GradeOperacoes") > 0
838:                     SELECT cursor_4c_GradeOperacoes
839:                     DELETE
840:                     GO TOP
841:                     THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Refresh()
842:                 ENDIF
843:             ENDIF
844: 
845:         CATCH TO loException
846:             MostrarErro("Erro na grade de opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
847:                 loException.Message, "FormSigAtAop.GradeOperacoesClick")
848:         ENDTRY
849:     ENDPROC
850: 
851:     *===========================================================================
852:     * CarregarCursorServicos - Carrega cursor_4c_Servicos (local)
853:     * Legado (Init): lcQuery = Select a.Cpros, a.Dpros From SigCdPro a,
854:     * SigCdGrp b Where a.Cgrus = b.Cgrus And b.Servicos = 1 -> crSigCdPro,
855:     * indexado em Cpros e Dpros para Seek. Usado pelo lookup bidirecional de
856:     * get_CodServ/get_DescServ (ConfigurarCamposServico).
857:     *===========================================================================
858:     PROTECTED PROCEDURE CarregarCursorServicos()
859:         LOCAL loc_cSQL, loc_nResultado
860: 
861:         TRY
862:             IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
863:                 IF !USED("cursor_4c_Servicos")
864:                     SET NULL ON
865:                     CREATE CURSOR cursor_4c_Servicos (Cpros C(14), Dpros C(65))
866:                     SET NULL OFF
867:                     SELECT cursor_4c_Servicos
868:                     INDEX ON Cpros TAG Cpros
869:                     INDEX ON Dpros TAG Dpros
870:                 ENDIF
871:             ELSE
872:                 IF USED("cursor_4c_Servicos")
873:                     USE IN cursor_4c_Servicos
874:                 ENDIF
875: 
876:                 TEXT TO loc_cSQL TEXTMERGE NOSHOW
877:                     SELECT a.cpros AS Cpros, a.dpros AS Dpros
878:                     FROM SigCdPro a INNER JOIN SigCdGrp b ON a.cgrus = b.cgrus
879:                     WHERE b.servicos = 1
880:                 ENDTEXT
881: 
882:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Servicos")
883: 
884:                 IF loc_nResultado >= 0 AND USED("cursor_4c_Servicos")
885:                     SELECT cursor_4c_Servicos
886:                     INDEX ON Cpros TAG Cpros
887:                     INDEX ON Dpros TAG Dpros
888:                 ELSE
889:                     MostrarErro("Erro ao carregar servi" + CHR(231) + "os:" + CHR(13) + ;
890:                         CapturarErroSQL(), "FormSigAtAop.CarregarCursorServicos")
891:                 ENDIF
892:             ENDIF
893:         CATCH TO loException
894:             MostrarErro("Erro ao carregar servi" + CHR(231) + "os:" + CHR(13) + ;
895:                 loException.Message, "FormSigAtAop.CarregarCursorServicos")
896:         ENDTRY
897:     ENDPROC
898: 
899:     *===========================================================================
900:     * ValidarDepartamentoCod / ValidarDepartamentoDesc - LostFocus (regra #47)
901:     * Legado: GetCodDp.Valid busca por Codigos; GetDesDp.Valid busca por
902:     * Descricaos. Os dois preenchem AMBOS os campos (SigCdDpt).
903:     *===========================================================================
904:     PROCEDURE ValidarDepartamentoCod()
905:         LOCAL loc_oPg2, loc_cValor
906: 
907:         IF THIS.this_lEmLookup
908:             RETURN
909:         ENDIF
910: 
911:         TRY
912:             loc_oPg2   = THIS.pgf_4c_Paginas.Page2
913:             loc_cValor = ALLTRIM(loc_oPg2.txt_4c_CodDp.Value)
914: 
915:             IF EMPTY(loc_cValor)
916:                 loc_oPg2.txt_4c_DesDp.Value = ""
917:             ELSE
918:                 THIS.AbrirLookupDepartamento("Codigos")
919:             ENDIF
920:         CATCH TO loException
921:             MsgErro("Erro em FormSigAtAop.ValidarDepartamentoCod: " + loException.Message, "Erro")
922:         ENDTRY
923:     ENDPROC
924: 
925:     PROCEDURE ValidarDepartamentoDesc()
926:         LOCAL loc_oPg2, loc_cValor
927: 
928:         IF THIS.this_lEmLookup
929:             RETURN
930:         ENDIF
931: 
932:         TRY
933:             loc_oPg2   = THIS.pgf_4c_Paginas.Page2
934:             loc_cValor = ALLTRIM(loc_oPg2.txt_4c_DesDp.Value)
935: 
936:             IF !EMPTY(loc_cValor)
937:                 THIS.AbrirLookupDepartamento("Descricaos")
938:             ENDIF
939:         CATCH TO loException
940:             MsgErro("Erro em FormSigAtAop.ValidarDepartamentoDesc: " + loException.Message, "Erro")
941:         ENDTRY
942:     ENDPROC
943: 
944:     *===========================================================================
945:     * AbrirLookupDepartamento - Lookup em SigCdDpt (Codigos/Descricaos)
946:     * par_cCampoBusca indica qual campo foi editado ("Codigos" ou
947:     * "Descricaos") - o FormBuscaAuxiliar busca por ele, e a selecao preenche
948:     * SEMPRE os dois campos do form (regra #37).
949:     *===========================================================================
950:     PROTECTED PROCEDURE AbrirLookupDepartamento(par_cCampoBusca)
951:         LOCAL loc_oPg2, loc_cValor, loc_oBusca
952:         loc_oPg2   = THIS.pgf_4c_Paginas.Page2
953:         loc_cValor = IIF(par_cCampoBusca == "Codigos", ;
954:             ALLTRIM(loc_oPg2.txt_4c_CodDp.Value), ALLTRIM(loc_oPg2.txt_4c_DesDp.Value))
955: 
956:         THIS.this_lEmLookup = .T.
957:         TRY
958:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
959:                 "SigCdDpt", "cursor_4c_BuscaDpt", par_cCampoBusca, loc_cValor, ;
960:                 "Departamento")
961: 
962:             IF VARTYPE(loc_oBusca) = "O"
963:                 IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
964:                     IF USED("cursor_4c_BuscaDpt")
965:                         loc_oPg2.txt_4c_CodDp.Value = ALLTRIM(cursor_4c_BuscaDpt.Codigos)
966:                         loc_oPg2.txt_4c_DesDp.Value = ALLTRIM(cursor_4c_BuscaDpt.Descricaos)
967:                     ENDIF
968:                 ELSE
969:                     IF !loc_oBusca.this_lAchouRegistro
970:                         loc_oBusca.mAddColuna("Codigos",    "", "C" + CHR(243) + "digo")
971:                         loc_oBusca.mAddColuna("Descricaos", "", "Descri" + CHR(231) + CHR(227) + "o")
972:                         loc_oBusca.Show()
973:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDpt")
974:                             loc_oPg2.txt_4c_CodDp.Value = ALLTRIM(cursor_4c_BuscaDpt.Codigos)
975:                             loc_oPg2.txt_4c_DesDp.Value = ALLTRIM(cursor_4c_BuscaDpt.Descricaos)
976:                         ENDIF
977:                     ENDIF
978:                 ENDIF
979:                 loc_oBusca.Release()
980:             ENDIF
981:         CATCH TO loException
982:             MsgErro("Erro em FormSigAtAop.AbrirLookupDepartamento: " + loException.Message, "Erro")
983:         ENDTRY
984:         *-- Liberar DEPOIS do ENDTRY, para valer tambem quando o CATCH dispara
985:         THIS.this_lEmLookup = .F.
986: 
987:         IF USED("cursor_4c_BuscaDpt")
988:             USE IN cursor_4c_BuscaDpt
989:         ENDIF
990:     ENDPROC
991: 
992:     *===========================================================================
993:     * ValidarCodServico / ValidarDescServico - LostFocus (regra #47)
994:     * Legado: get_CodServ.Valid busca por cPros no cursor local crSigCdPro
995:     * (Seek); get_DescServ.Valid busca por dPros. Campo vazio limpa os DOIS
996:     * (comportamento do "Else" do legado).
997:     *===========================================================================
998:     PROCEDURE ValidarCodServico()
999:         LOCAL loc_oPg2, loc_cValor
1000: 
1001:         IF THIS.this_lEmLookup
1002:             RETURN
1003:         ENDIF
1004: 
1005:         TRY
1006:             loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1007:             loc_cValor = ALLTRIM(loc_oPg2.txt_4c__CodServ.Value)
1008: 
1009:             IF EMPTY(loc_cValor)
1010:                 loc_oPg2.txt_4c__CodServ.Value  = ""
1011:                 loc_oPg2.txt_4c__DescServ.Value = ""
1012:             ELSE
1013:                 THIS.AbrirLookupCodServico()
1014:             ENDIF
1015:         CATCH TO loException
1016:             MsgErro("Erro em FormSigAtAop.ValidarCodServico: " + loException.Message, "Erro")
1017:         ENDTRY
1018:     ENDPROC
1019: 
1020:     PROCEDURE ValidarDescServico()
1021:         LOCAL loc_oPg2, loc_cValor
1022: 
1023:         IF THIS.this_lEmLookup
1024:             RETURN
1025:         ENDIF
1026: 
1027:         TRY
1028:             loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1029:             loc_cValor = ALLTRIM(loc_oPg2.txt_4c__DescServ.Value)
1030: 
1031:             IF EMPTY(loc_cValor)
1032:                 loc_oPg2.txt_4c__CodServ.Value  = ""
1033:                 loc_oPg2.txt_4c__DescServ.Value = ""
1034:             ELSE
1035:                 THIS.AbrirLookupDescServico()
1036:             ENDIF
1037:         CATCH TO loException
1038:             MsgErro("Erro em FormSigAtAop.ValidarDescServico: " + loException.Message, "Erro")
1039:         ENDTRY
1040:     ENDPROC
1041: 
1042:     *===========================================================================
1043:     * AbrirLookupCodServico / AbrirLookupDescServico - cursor_4c_Servicos
1044:     * Primeiro tenta SEEK exato no cursor local (ja carregado em
1045:     * InicializarForm); sem match, usa DefinirCursor+Mostrar (Pattern A -
1046:     * cursor pre-populado) para exibir a grade de selecao.
1047:     *===========================================================================
1048:     PROTECTED PROCEDURE AbrirLookupCodServico()
1049:         LOCAL loc_oPg2, loc_cValor, loc_oBusca
1050:         loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1051:         loc_cValor = ALLTRIM(loc_oPg2.txt_4c__CodServ.Value)
1052: 
1053:         THIS.this_lEmLookup = .T.
1054:         TRY
1055:             IF !USED("cursor_4c_Servicos")
1056:                 THIS.CarregarCursorServicos()
1057:             ENDIF
1058: 
1059:             IF USED("cursor_4c_Servicos") AND SEEK(loc_cValor, "cursor_4c_Servicos", "Cpros")
1060:                 loc_oPg2.txt_4c__CodServ.Value  = ALLTRIM(cursor_4c_Servicos.Cpros)
1061:                 loc_oPg2.txt_4c__DescServ.Value = ALLTRIM(cursor_4c_Servicos.Dpros)
1062:             ELSE
1063:                 IF USED("cursor_4c_Servicos")
1064:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1065:                     loc_oBusca.DefinirCursor("cursor_4c_Servicos", "Cpros", "Dpros", "Servi" + CHR(231) + "os")
1066:                     IF loc_oBusca.Mostrar()
1067:                         loc_oPg2.txt_4c__CodServ.Value  = loc_oBusca.cCodigoSelecionado
1068:                         loc_oPg2.txt_4c__DescServ.Value = loc_oBusca.cDescricaoSelecionada
1069:                     ENDIF
1070:                     loc_oBusca.Release()
1071:                 ENDIF
1072:             ENDIF
1073:         CATCH TO loException
1074:             MsgErro("Erro em FormSigAtAop.AbrirLookupCodServico: " + loException.Message, "Erro")
1075:         ENDTRY
1076:         THIS.this_lEmLookup = .F.
1077:     ENDPROC
1078: 
1079:     PROTECTED PROCEDURE AbrirLookupDescServico()
1080:         LOCAL loc_oPg2, loc_cValor, loc_oBusca
1081:         loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1082:         loc_cValor = ALLTRIM(loc_oPg2.txt_4c__DescServ.Value)
1083: 
1084:         THIS.this_lEmLookup = .T.
1085:         TRY
1086:             IF !USED("cursor_4c_Servicos")
1087:                 THIS.CarregarCursorServicos()
1088:             ENDIF
1089: 
1090:             IF USED("cursor_4c_Servicos") AND SEEK(loc_cValor, "cursor_4c_Servicos", "Dpros")
1091:                 loc_oPg2.txt_4c__CodServ.Value  = ALLTRIM(cursor_4c_Servicos.Cpros)
1092:                 loc_oPg2.txt_4c__DescServ.Value = ALLTRIM(cursor_4c_Servicos.Dpros)
1093:             ELSE
1094:                 IF USED("cursor_4c_Servicos")
1095:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1096:                     loc_oBusca.DefinirCursor("cursor_4c_Servicos", "Dpros", "Cpros", "Servi" + CHR(231) + "os")
1097:                     IF loc_oBusca.Mostrar()
1098:                         loc_oPg2.txt_4c__DescServ.Value = loc_oBusca.cCodigoSelecionado
1099:                         loc_oPg2.txt_4c__CodServ.Value  = loc_oBusca.cDescricaoSelecionada
1100:                     ENDIF
1101:                     loc_oBusca.Release()
1102:                 ENDIF
1103:             ENDIF
1104:         CATCH TO loException
1105:             MsgErro("Erro em FormSigAtAop.AbrirLookupDescServico: " + loException.Message, "Erro")
1106:         ENDTRY
1107:         THIS.this_lEmLookup = .F.
1108:     ENDPROC
1109: 
1110:     *===========================================================================
1111:     * ValidarCondPagto / AbrirLookupCondPagto - LostFocus (regra #47)
1112:     * Legado: get_CondPag.Valid faz fwBuscaExt em SigOpFp (campo fPags).
1113:     *===========================================================================
1114:     PROCEDURE ValidarCondPagto()
1115:         LOCAL loc_oPg2, loc_cValor
1116: 
1117:         IF THIS.this_lEmLookup
1118:             RETURN
1119:         ENDIF
1120: 
1121:         TRY
1122:             loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1123:             loc_cValor = ALLTRIM(loc_oPg2.txt_4c__CondPag.Value)
1124: 
1125:             IF !EMPTY(loc_cValor)
1126:                 THIS.AbrirLookupCondPagto()
1127:             ENDIF
1128:         CATCH TO loException
1129:             MsgErro("Erro em FormSigAtAop.ValidarCondPagto: " + loException.Message, "Erro")
1130:         ENDTRY
1131:     ENDPROC
1132: 
1133:     PROTECTED PROCEDURE AbrirLookupCondPagto()
1134:         LOCAL loc_oPg2, loc_cValor, loc_oBusca
1135:         loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1136:         loc_cValor = ALLTRIM(loc_oPg2.txt_4c__CondPag.Value)
1137: 
1138:         THIS.this_lEmLookup = .T.
1139:         TRY
1140:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1141:                 "SigOpFp", "cursor_4c_BuscaCondPag", "fPags", loc_cValor, ;
1142:                 "Condi" + CHR(231) + CHR(227) + "o de Pagamento")
1143: 
1144:             IF VARTYPE(loc_oBusca) = "O"
1145:                 IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
1146:                     IF USED("cursor_4c_BuscaCondPag")
1147:                         loc_oPg2.txt_4c__CondPag.Value = ALLTRIM(cursor_4c_BuscaCondPag.fPags)
1148:                     ENDIF
1149:                 ELSE
1150:                     IF !loc_oBusca.this_lAchouRegistro
1151:                         loc_oBusca.mAddColuna("fPags", "", "Cond Pagto")
1152:                         loc_oBusca.Show()
1153:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCondPag")
1154:                             loc_oPg2.txt_4c__CondPag.Value = ALLTRIM(cursor_4c_BuscaCondPag.fPags)
1155:                         ENDIF
1156:                     ENDIF
1157:                 ENDIF
1158:                 loc_oBusca.Release()
1159:             ENDIF
1160:         CATCH TO loException
1161:             MsgErro("Erro em FormSigAtAop.AbrirLookupCondPagto: " + loException.Message, "Erro")
1162:         ENDTRY
1163:         THIS.this_lEmLookup = .F.
1164: 
1165:         IF USED("cursor_4c_BuscaCondPag")
1166:             USE IN cursor_4c_BuscaCondPag
1167:         ENDIF
1168:     ENDPROC
1169: 
1170:     *===========================================================================
1171:     * ValidarOperacaoGradeExec - Valid da celula Operacao (Grid1.Column1)
1172:     * Chamado pela classe TextBoxOperacaoSOp_4c (textboxgridlookup.PRG) via
1173:     * THISFORM - PUBLIC obrigatorio (regra #3). Dentro do Valid o valor
1174:     * digitado esta em par_oTxt.Value, o cursor da grade ainda nao recebeu
1175:     * (regra #46) - atribuir par_oTxt.Value basta, o Grid regrava no commit
1176:     * da celula.
1177:     *===========================================================================
1178:     PROCEDURE ValidarOperacaoGradeExec(par_oTxt)
1179:         LOCAL loc_cValor
1180:         loc_cValor = ALLTRIM(par_oTxt.Value)
1181: 
1182:         IF !EMPTY(loc_cValor)
1183:             THIS.AbrirBuscaOperacaoGrade(par_oTxt)
1184:         ENDIF
1185: 
1186:         RETURN .T.
1187:     ENDPROC
1188: 
1189:     *===========================================================================
1190:     * AbrirBuscaOperacaoGrade - Lookup em SigCdOpe (Dopes - PK e descricao)
1191:     *===========================================================================
1192:     PROTECTED PROCEDURE AbrirBuscaOperacaoGrade(par_oTxt)
1193:         LOCAL loc_cValor, loc_oBusca
1194: 
1195:         IF THIS.this_lEmLookup
1196:             RETURN
1197:         ENDIF
1198: 
1199:         loc_cValor = ALLTRIM(par_oTxt.Value)
1200:         THIS.this_lEmLookup = .T.
1201:         TRY
1202:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1203:                 "SigCdOpe", "cursor_4c_BuscaOperacao", "Dopes", loc_cValor, ;
1204:                 "Opera" + CHR(231) + CHR(227) + "o")
1205: 
1206:             IF VARTYPE(loc_oBusca) = "O"
1207:                 IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
1208:                     IF USED("cursor_4c_BuscaOperacao")
1209:                         par_oTxt.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
1210:                     ENDIF
1211:                 ELSE
1212:                     IF !loc_oBusca.this_lAchouRegistro
1213:                         loc_oBusca.mAddColuna("Dopes", "", "C" + CHR(243) + "digo")
1214:                         loc_oBusca.Show()
1215:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaOperacao")
1216:                             par_oTxt.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
1217:                         ENDIF
1218:                     ENDIF
1219:                 ENDIF
1220:                 loc_oBusca.Release()
1221:             ENDIF
1222:         CATCH TO loException
1223:             MsgErro("Erro em FormSigAtAop.AbrirBuscaOperacaoGrade: " + loException.Message, "Erro")
1224:         ENDTRY
1225:         THIS.this_lEmLookup = .F.
1226: 
1227:         IF USED("cursor_4c_BuscaOperacao")
1228:             USE IN cursor_4c_BuscaOperacao
1229:         ENDIF
1230:     ENDPROC
1231: 
1232:     *===========================================================================
1233:     * ConfigurarOpcoesBaixaPagamento - OptionGroups de opcao (Page2)
1234:     * Legado: SIGATAOP.PAGINA.DADOS.Optiongroup1 (noptbxas) e Optiongroup2
1235:     * (noptpagos). REGRA #33: OptionGroup NAO tem ForeColor/BackStyle proprios
1236:     * - cor e estilo vao nos Buttons().
1237:     *===========================================================================
1238:     PROTECTED PROCEDURE ConfigurarOpcoesBaixaPagamento(par_oPagina)
1239:         par_oPagina.AddObject("obj_4c_Optiongroup1", "OptionGroup")
1240:         WITH par_oPagina.obj_4c_Optiongroup1
1241:             .ButtonCount = 3
1242:             .Top         = 234
1243:             .Left        = 466
1244:             .Width       = 136
1245:             .Height      = 64
1246:             .Value       = 1
1247:             .Visible     = .T.
1248:         ENDWITH
1249:         WITH par_oPagina.obj_4c_Optiongroup1.Buttons(1)
1250:             .Caption   = "Baixado"
1251:             .BackStyle = 0
1252:             .FontName  = "Tahoma"
1253:             .FontSize  = 8
1254:             .ForeColor = RGB(90, 90, 90)
1255:         ENDWITH
1256:         WITH par_oPagina.obj_4c_Optiongroup1.Buttons(2)
1257:             .Caption   = "N" + CHR(227) + "o Baixado"
1258:             .BackStyle = 0
1259:             .FontName  = "Tahoma"
1260:             .FontSize  = 8
1261:             .ForeColor = RGB(90, 90, 90)
1262:         ENDWITH
1263:         WITH par_oPagina.obj_4c_Optiongroup1.Buttons(3)
1264:             .Caption   = "Todos"
1265:             .BackStyle = 0
1266:             .FontName  = "Tahoma"
1267:             .FontSize  = 8
1268:             .ForeColor = RGB(90, 90, 90)
1269:         ENDWITH
1270: 
1271:         par_oPagina.AddObject("obj_4c_Optiongroup2", "OptionGroup")
1272:         WITH par_oPagina.obj_4c_Optiongroup2
1273:             .ButtonCount = 3
1274:             .Top         = 304
1275:             .Left        = 466
1276:             .Width       = 136
1277:             .Height      = 64
1278:             .Value       = 1
1279:             .Visible     = .T.
1280:         ENDWITH
1281:         WITH par_oPagina.obj_4c_Optiongroup2.Buttons(1)
1282:             .Caption   = "Pago"
1283:             .BackStyle = 0
1284:             .FontName  = "Tahoma"
1285:             .FontSize  = 8
1286:             .ForeColor = RGB(90, 90, 90)
1287:         ENDWITH
1288:         WITH par_oPagina.obj_4c_Optiongroup2.Buttons(2)
1289:             .Caption   = "N" + CHR(227) + "o Pago"
1290:             .BackStyle = 0
1291:             .FontName  = "Tahoma"
1292:             .FontSize  = 8
1293:             .ForeColor = RGB(90, 90, 90)
1294:         ENDWITH
1295:         WITH par_oPagina.obj_4c_Optiongroup2.Buttons(3)
1296:             .Caption   = "Todos"
1297:             .BackStyle = 0
1298:             .FontName  = "Tahoma"
1299:             .FontSize  = 8
1300:             .ForeColor = RGB(90, 90, 90)
1301:         ENDWITH
1302:     ENDPROC
1303: 
1304:     *===========================================================================
1305:     * CarregarLista - Carrega dados no grid da Page1
1306:     * Operacoes do departamento (SigCdSOp, via SigAtAopBO.Buscar() -> cursor_4c_Dados)
1307:     * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
1308:     * OBRIGATORIO: RecordSource FORA do WITH (Problema 36)
1309:     *===========================================================================
1310:     PROCEDURE CarregarLista()
1311:         LOCAL loc_lResultado, loc_oGrid
1312:         loc_lResultado = .F.
1313: 
1314:         TRY
1315:             IF !THIS.this_oBusinessObject.Buscar("")
1316:                 loc_lResultado = .F.
1317:             ELSE
1318:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1319: 
1320:                 *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH - Problema 36)
1321:                 loc_oGrid.ColumnCount = 5
1322:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
1323: 
1324:                 *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
1325:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.codigos"
1326:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.dopes"
1327:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.cDescServ"
1328:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.fpags"
1329:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.nvlservs"
1330: 
1331:                 loc_oGrid.Column1.Width = 80
1332:                 loc_oGrid.Column2.Width = 150
1333:                 loc_oGrid.Column3.Width = 350
1334:                 loc_oGrid.Column4.Width = 150
1335:                 loc_oGrid.Column5.Width = 150
1336: 
1337:                 *-- PROBLEMA 2/32: Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
1338:                 loc_oGrid.Column1.Header1.Caption = "Departamento"
1339:                 loc_oGrid.Column2.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
1340:                 loc_oGrid.Column3.Header1.Caption = "Servi" + CHR(231) + "o"
1341:                 loc_oGrid.Column4.Header1.Caption = "Cond Pagto"
1342:                 loc_oGrid.Column5.Header1.Caption = "Valor Servi" + CHR(231) + "o"
1343: 
1344:                 THIS.FormatarGridLista(loc_oGrid)
1345:                 loc_lResultado = .T.
1346:             ENDIF
1347: 
1348:         CATCH TO loException
1349:             MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
1350:                 "Linha: " + TRANSFORM(loException.LineNo), ;

*-- Linhas 1359 a 1561:
1359:     * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
1360:     * Ao voltar para Page1, recarrega a lista
1361:     *===========================================================================
1362:     PROCEDURE AlternarPagina(par_nPagina)
1363:         LOCAL loc_lResultado
1364:         loc_lResultado = .F.
1365: 
1366:         TRY
1367:             IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
1368:                 MsgAviso("P" + CHR(225) + "gina inv" + CHR(225) + "lida: " + TRANSFORM(par_nPagina))
1369:             ELSE
1370:                 THIS.pgf_4c_Paginas.ActivePage = par_nPagina
1371: 
1372:                 IF par_nPagina = 1
1373:                     THIS.this_cModoAtual = "LISTA"
1374:                     THIS.CarregarLista()
1375:                 ENDIF
1376: 
1377:                 loc_lResultado = .T.
1378:             ENDIF
1379: 
1380:         CATCH TO loException
1381:             MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
1382:                 "FormSigAtAop.AlternarPagina")
1383:         ENDTRY
1384: 
1385:         RETURN loc_lResultado
1386:     ENDPROC
1387: 
1388:     *===========================================================================
1389:     * BtnIncluirClick - Inicia inclusao de novas operacoes para um departamento
1390:     * Legado: GetCodDp.When = "pcEscolha='PROCURAR'" - o codigo do departamento
1391:     * so e digitavel ANTES de fixar o registro; aqui isso vira "editavel so em
1392:     * INCLUIR" (HabilitarCampos), pois a grade de operacoes (grd_4c_Dados /
1393:     * cursor_4c_GradeOperacoes) pertence inteira a esse departamento. Usuario
1394:     * escolhe o departamento (lookup LostFocus ja cablado em
1395:     * ValidarDepartamentoCod/Desc) e inclui as operacoes na grade
1396:     * (Commandgroup1 - GradeOperacoesClick); BtnSalvarClick grava 1 linha de
1397:     * SigCdSOp por operacao da grade, compartilhando os campos de
1398:     * servico/pagamento/opcoes.
1399:     *===========================================================================
1400:     PROCEDURE BtnIncluirClick()
1401:         TRY
1402:             THIS.this_oBusinessObject.NovoRegistro()
1403:             THIS.this_cModoAtual = "INCLUIR"
1404:             THIS.LimparCampos()
1405:             THIS.HabilitarCampos(.T.)
1406:             THIS.AlternarPagina(2)
1407:             THIS.pgf_4c_Paginas.Page2.txt_4c_CodDp.SetFocus()
1408:         CATCH TO loc_oErro
1409:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnIncluirClick")
1410:         ENDTRY
1411:     ENDPROC
1412: 
1413:     *===========================================================================
1414:     * BtnAlterarClick - Altera o registro selecionado na lista (cidchaves)
1415:     * Carrega o BO pela chave do registro clicado, repassa para o form
1416:     * (BOParaForm) e recarrega a grade com TODAS as operacoes do mesmo
1417:     * departamento (CarregarGradeOperacoesPorDepartamento).
1418:     *===========================================================================
1419:     PROCEDURE BtnAlterarClick()
1420:         LOCAL loc_cIdChaves
1421: 
1422:         TRY
1423:             loc_cIdChaves = THIS.ObterCidChavesSelecionado()
1424: 
1425:             IF EMPTY(loc_cIdChaves)
1426:                 MsgAviso("Selecione um registro para alterar!")
1427:             ELSE
1428:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cIdChaves)
1429:                     THIS.this_oBusinessObject.EditarRegistro()
1430:                     THIS.this_cModoAtual = "ALTERAR"
1431:                     THIS.BOParaForm()
1432:                     THIS.CarregarGradeOperacoesPorDepartamento(THIS.this_oBusinessObject.this_cCodigo)
1433:                     THIS.HabilitarCampos(.T.)
1434:                     THIS.AlternarPagina(2)
1435:                 ENDIF
1436:             ENDIF
1437:         CATCH TO loc_oErro
1438:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnAlterarClick")
1439:         ENDTRY
1440:     ENDPROC
1441: 
1442:     *===========================================================================
1443:     * BtnVisualizarClick - Visualiza o registro selecionado (somente leitura)
1444:     * Vinculado tambem ao DblClick do grd_4c_Lista (ConfigurarPaginaLista).
1445:     *===========================================================================
1446:     PROCEDURE BtnVisualizarClick()
1447:         LOCAL loc_cIdChaves
1448: 
1449:         TRY
1450:             loc_cIdChaves = THIS.ObterCidChavesSelecionado()
1451: 
1452:             IF EMPTY(loc_cIdChaves)
1453:                 MsgAviso("Selecione um registro para visualizar!")
1454:             ELSE
1455:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cIdChaves)
1456:                     THIS.this_cModoAtual = "VISUALIZAR"
1457:                     THIS.BOParaForm()
1458:                     THIS.CarregarGradeOperacoesPorDepartamento(THIS.this_oBusinessObject.this_cCodigo)
1459:                     THIS.HabilitarCampos(.F.)
1460:                     THIS.AlternarPagina(2)
1461:                 ENDIF
1462:             ENDIF
1463:         CATCH TO loc_oErro
1464:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnVisualizarClick")
1465:         ENDTRY
1466:     ENDPROC
1467: 
1468:     *===========================================================================
1469:     * BtnExcluirClick - Exclui o registro (cidchaves) selecionado na lista
1470:     * Regra #20: BusinessBase.Excluir() ja reporta falha - sem ELSE aqui.
1471:     *===========================================================================
1472:     PROCEDURE BtnExcluirClick()
1473:         LOCAL loc_cIdChaves, loc_cCodigo, loc_cDopes
1474: 
1475:         TRY
1476:             loc_cIdChaves = THIS.ObterCidChavesSelecionado()
1477: 
1478:             IF EMPTY(loc_cIdChaves)
1479:                 MsgAviso("Selecione um registro para excluir!")
1480:             ELSE
1481:                 SELECT cursor_4c_Dados
1482:                 loc_cCodigo = ALLTRIM(codigos)
1483:                 loc_cDopes  = ALLTRIM(dopes)
1484: 
1485:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o da opera" + CHR(231) + CHR(227) + "o " + ;
1486:                         loc_cDopes + " do departamento " + loc_cCodigo + "?", ;
1487:                         "Confirmar Exclus" + CHR(227) + "o")
1488:                     IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cIdChaves)
1489:                         IF THIS.this_oBusinessObject.Excluir()
1490:                             MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!", "Confirmar")
1491:                             THIS.CarregarLista()
1492:                         ENDIF
1493:                     ENDIF
1494:                 ENDIF
1495:             ENDIF
1496:         CATCH TO loc_oErro
1497:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnExcluirClick")
1498:         ENDTRY
1499:     ENDPROC
1500: 
1501:     *===========================================================================
1502:     * BtnSalvarClick - Grava 1 linha de SigCdSOp por operacao da grade
1503:     * (cursor_4c_GradeOperacoes), compartilhando codigo do departamento e os
1504:     * campos de servico/pagamento/opcoes da Page2. Linha ja existente
1505:     * (mesmo codigos+dopes) grava como UPDATE, senao INSERT.
1506:     *===========================================================================
1507:     PROCEDURE BtnSalvarClick()
1508:         LOCAL loc_lResultado, loc_oPg2, loc_oBO, loc_cCodigo, loc_nRegistrosGravados, loc_cIdChavesLinha
1509:         loc_lResultado = .F.
1510:         loc_nRegistrosGravados = 0
1511: 
1512:         loc_oPg2    = THIS.pgf_4c_Paginas.Page2
1513:         loc_cCodigo = ALLTRIM(loc_oPg2.txt_4c_CodDp.Value)
1514: 
1515:         IF EMPTY(loc_cCodigo)
1516:             MsgAviso("Informe o departamento.", "Aten" + CHR(231) + CHR(227) + "o")
1517:             RETURN .F.
1518:         ENDIF
1519: 
1520:         IF !USED("cursor_4c_GradeOperacoes") OR RECCOUNT("cursor_4c_GradeOperacoes") = 0
1521:             MsgAviso("Inclua pelo menos uma opera" + CHR(231) + CHR(227) + "o na grade.", ;
1522:                 "Aten" + CHR(231) + CHR(227) + "o")
1523:             RETURN .F.
1524:         ENDIF
1525: 
1526:         TRY
1527:             loc_oBO = THIS.this_oBusinessObject
1528: 
1529:             SELECT cursor_4c_GradeOperacoes
1530:             SCAN FOR !EMPTY(dopes)
1531:                 loc_cIdChavesLinha = THIS.ObterIdChavesExistente(loc_cCodigo, ALLTRIM(dopes))
1532: 
1533:                 IF EMPTY(loc_cIdChavesLinha)
1534:                     loc_oBO.NovoRegistro()
1535:                 ELSE
1536:                     loc_oBO.EditarRegistro()
1537:                     loc_oBO.this_cIdChaves = loc_cIdChavesLinha
1538:                 ENDIF
1539: 
1540:                 *-- Campos COMPARTILHADOS por todas as linhas (Departamento,
1541:                 *-- Servico/ISS/Cond.Pagto/Valor, opcoes de Baixa/Pagamento)
1542:                 THIS.FormParaBO()
1543: 
1544:                 *-- Campos POR LINHA da grade (variam a cada operacao)
1545:                 loc_oBO.this_cDopes      = ALLTRIM(dopes)
1546:                 loc_oBO.this_nGerOpers   = geropers
1547:                 loc_oBO.this_nGerOpServs = geropservs
1548: 
1549:                 IF loc_oBO.Salvar()
1550:                     loc_nRegistrosGravados = loc_nRegistrosGravados + 1
1551:                 ENDIF
1552: 
1553:                 SELECT cursor_4c_GradeOperacoes
1554:             ENDSCAN
1555: 
1556:             IF loc_nRegistrosGravados > 0
1557:                 MsgInfo("Registro salvo com sucesso!", "Confirmar")
1558:                 THIS.this_cModoAtual = "LISTA"
1559:                 THIS.AlternarPagina(1)
1560:                 loc_lResultado = .T.
1561:             ENDIF

*-- Linhas 1569 a 1999:
1569:     *===========================================================================
1570:     * BtnCancelarClick - Cancela edicao e volta para a Lista
1571:     *===========================================================================
1572:     PROCEDURE BtnCancelarClick()
1573:         TRY
1574:             THIS.this_cModoAtual = "LISTA"
1575:             THIS.AlternarPagina(1)
1576:         CATCH TO loc_oErro
1577:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnCancelarClick")
1578:         ENDTRY
1579:     ENDPROC
1580: 
1581:     *===========================================================================
1582:     * BtnBuscarClick - Lookup em SigCdDpt para localizar departamento na lista
1583:     *===========================================================================
1584:     PROCEDURE BtnBuscarClick()
1585:         LOCAL loc_oBusca, loc_cFiltro, loc_oGrid
1586: 
1587:         TRY
1588:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1589:                 "SigCdDpt", "cursor_4c_BuscaDpt", "Codigos", "", "Buscar Departamento")
1590: 
1591:             IF VARTYPE(loc_oBusca) = "O"
1592:                 loc_oBusca.mAddColuna("Codigos",    "", "C" + CHR(243) + "digo")
1593:                 loc_oBusca.mAddColuna("Descricaos", "", "Descri" + CHR(231) + CHR(227) + "o")
1594:                 loc_oBusca.Show()
1595: 
1596:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDpt")
1597:                     SELECT cursor_4c_BuscaDpt
1598:                     loc_cFiltro = ALLTRIM(cursor_4c_BuscaDpt.Codigos)
1599:                     loc_oGrid   = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1600:                     IF USED("cursor_4c_Dados")
1601:                         SELECT cursor_4c_Dados
1602:                         LOCATE FOR ALLTRIM(codigos) = loc_cFiltro
1603:                         loc_oGrid.Refresh()
1604:                     ENDIF
1605:                 ENDIF
1606: 
1607:                 loc_oBusca.Release()
1608:             ENDIF
1609: 
1610:             IF USED("cursor_4c_BuscaDpt")
1611:                 USE IN cursor_4c_BuscaDpt
1612:             ENDIF
1613:         CATCH TO loc_oErro
1614:             IF VARTYPE(loc_oBusca) = "O"
1615:                 loc_oBusca.Release()
1616:             ENDIF
1617:             IF USED("cursor_4c_BuscaDpt")
1618:                 USE IN cursor_4c_BuscaDpt
1619:             ENDIF
1620:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnBuscarClick")
1621:         ENDTRY
1622:     ENDPROC
1623: 
1624:     *===========================================================================
1625:     * BtnEncerrarClick - Fecha o formulario
1626:     *===========================================================================
1627:     PROCEDURE BtnEncerrarClick()
1628:         THIS.Release()
1629:     ENDPROC
1630: 
1631:     *===========================================================================
1632:     * AjustarBotoesPorModo - Habilita/desabilita botoes CRUD da Lista conforme
1633:     * haja ou nao registro selecionado. PUBLIC: o harness de teste automatico
1634:     * chama este metodo direto de fora da classe (regra #3).
1635:     *===========================================================================
1636:     PROCEDURE AjustarBotoesPorModo()
1637:         LOCAL loc_oBotoes, loc_lTemSelecao
1638:         loc_oBotoes     = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
1639:         loc_lTemSelecao = USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
1640: 
1641:         TRY
1642:             WITH loc_oBotoes
1643:                 .cmd_4c_Incluir.Enabled    = .T.
1644:                 .cmd_4c_Visualizar.Enabled = loc_lTemSelecao
1645:                 .cmd_4c_Alterar.Enabled    = loc_lTemSelecao
1646:                 .cmd_4c_Excluir.Enabled    = loc_lTemSelecao
1647:                 .cmd_4c_Buscar.Enabled     = .T.
1648:             ENDWITH
1649:         CATCH TO loc_oErro
1650:             MsgErro(loc_oErro.Message, "FormSigAtAop.AjustarBotoesPorModo")
1651:         ENDTRY
1652:     ENDPROC
1653: 
1654:     *===========================================================================
1655:     * HabilitarCampos - Habilita/desabilita os campos editaveis da Page2
1656:     * Departamento (txt_4c_CodDp): editavel SOMENTE em INCLUIR (legado:
1657:     * GetCodDp.When = "pcEscolha='PROCURAR'" - uma vez fixado o departamento,
1658:     * fica travado em ALTERAR/VISUALIZAR porque a grade de operacoes abaixo
1659:     * pertence a ele). Campos de descricao permanecem SEMPRE ReadOnly
1660:     * (preenchidos via lookup, nunca digitados).
1661:     *===========================================================================
1662:     PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
1663:         LOCAL loc_oPg2
1664:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1665: 
1666:         TRY
1667:             loc_oPg2.txt_4c_CodDp.ReadOnly = !(par_lHabilitar AND THIS.this_cModoAtual == "INCLUIR")
1668:             loc_oPg2.txt_4c_DesDp.ReadOnly = .T.
1669: 
1670:             loc_oPg2.txt_4c__CodServ.ReadOnly  = !par_lHabilitar
1671:             loc_oPg2.txt_4c__DescServ.ReadOnly = .T.
1672:             loc_oPg2.txt_4c__ISS.ReadOnly      = !par_lHabilitar
1673:             loc_oPg2.txt_4c__CondPag.ReadOnly  = !par_lHabilitar
1674:             loc_oPg2.txt_4c__VlServ.ReadOnly   = !par_lHabilitar
1675: 
1676:             loc_oPg2.obj_4c_Optiongroup1.Enabled = par_lHabilitar
1677:             loc_oPg2.obj_4c_Optiongroup2.Enabled = par_lHabilitar
1678: 
1679:             loc_oPg2.grd_4c_Dados.ReadOnly        = !par_lHabilitar
1680:             loc_oPg2.obj_4c_Commandgroup1.Enabled = par_lHabilitar
1681: 
1682:             loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = par_lHabilitar
1683:         CATCH TO loc_oErro
1684:             MsgErro(loc_oErro.Message, "FormSigAtAop.HabilitarCampos")
1685:         ENDTRY
1686:     ENDPROC
1687: 
1688:     *===========================================================================
1689:     * LimparCampos - Limpa os campos da Page2 e zera a grade de operacoes
1690:     *===========================================================================
1691:     PROTECTED PROCEDURE LimparCampos()
1692:         LOCAL loc_oPg2
1693:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1694: 
1695:         TRY
1696:             loc_oPg2.txt_4c_CodDp.Value     = ""
1697:             loc_oPg2.txt_4c_DesDp.Value     = ""
1698:             loc_oPg2.txt_4c__CodServ.Value  = ""
1699:             loc_oPg2.txt_4c__DescServ.Value = ""
1700:             loc_oPg2.txt_4c__ISS.Value      = 0
1701:             loc_oPg2.txt_4c__CondPag.Value  = ""
1702:             loc_oPg2.txt_4c__VlServ.Value   = 0
1703:             loc_oPg2.obj_4c_Optiongroup1.Value = 1
1704:             loc_oPg2.obj_4c_Optiongroup2.Value = 1
1705: 
1706:             IF !USED("cursor_4c_GradeOperacoes")
1707:                 SET NULL ON
1708:                 CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
1709:                 SET NULL OFF
1710:             ELSE
1711:                 SELECT cursor_4c_GradeOperacoes
1712:                 ZAP
1713:             ENDIF
1714: 
1715:             loc_oPg2.grd_4c_Dados.Refresh()
1716:         CATCH TO loc_oErro
1717:             MsgErro(loc_oErro.Message, "FormSigAtAop.LimparCampos")
1718:         ENDTRY
1719:     ENDPROC
1720: 
1721:     *===========================================================================
1722:     * FormParaBO - Transfere Form -> BO os campos COMPARTILHADOS por todas as
1723:     * linhas da grade (Departamento + Servico/ISS/Cond.Pagto/Valor + opcoes de
1724:     * Baixa/Pagamento). Chamado 1x por BtnSalvarClick ANTES do SCAN da grade;
1725:     * os campos POR LINHA (this_cDopes/this_nGerOpers/this_nGerOpServs) sao
1726:     * atribuidos dentro do loop, pois variam a cada operacao da grade.
1727:     *===========================================================================
1728:     PROTECTED PROCEDURE FormParaBO()
1729:         LOCAL loc_oPg2, loc_oBO
1730:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1731:         loc_oBO  = THIS.this_oBusinessObject
1732: 
1733:         TRY
1734:             loc_oBO.this_cCodigo   = ALLTRIM(loc_oPg2.txt_4c_CodDp.Value)
1735:             loc_oBO.this_cCodServs = ALLTRIM(loc_oPg2.txt_4c__CodServ.Value)
1736:             loc_oBO.this_cFPags    = ALLTRIM(loc_oPg2.txt_4c__CondPag.Value)
1737:             loc_oBO.this_nAliIss   = loc_oPg2.txt_4c__ISS.Value
1738:             loc_oBO.this_nVlServs  = loc_oPg2.txt_4c__VlServ.Value
1739:             loc_oBO.this_nOptBxas  = loc_oPg2.obj_4c_Optiongroup1.Value
1740:             loc_oBO.this_nOptPagos = loc_oPg2.obj_4c_Optiongroup2.Value
1741:         CATCH TO loc_oErro
1742:             MsgErro(loc_oErro.Message, "FormSigAtAop.FormParaBO")
1743:         ENDTRY
1744:     ENDPROC
1745: 
1746:     *===========================================================================
1747:     * BOParaForm - Transfere BO -> Form (chamado apos CarregarPorCodigo)
1748:     *===========================================================================
1749:     PROTECTED PROCEDURE BOParaForm()
1750:         LOCAL loc_oPg2, loc_oBO
1751:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1752:         loc_oBO  = THIS.this_oBusinessObject
1753: 
1754:         TRY
1755:             loc_oPg2.txt_4c_CodDp.Value = loc_oBO.this_cCodigo
1756:             loc_oPg2.txt_4c_DesDp.Value = THIS.ObterDescricaoDepartamento(loc_oBO.this_cCodigo)
1757: 
1758:             loc_oPg2.txt_4c__CodServ.Value  = loc_oBO.this_cCodServs
1759:             loc_oPg2.txt_4c__DescServ.Value = THIS.ObterDescricaoServico(loc_oBO.this_cCodServs)
1760: 
1761:             loc_oPg2.txt_4c__ISS.Value     = loc_oBO.this_nAliIss
1762:             loc_oPg2.txt_4c__CondPag.Value = loc_oBO.this_cFPags
1763:             loc_oPg2.txt_4c__VlServ.Value  = loc_oBO.this_nVlServs
1764: 
1765:             loc_oPg2.obj_4c_Optiongroup1.Value = IIF(INLIST(loc_oBO.this_nOptBxas, 1, 2, 3), loc_oBO.this_nOptBxas, 1)
1766:             loc_oPg2.obj_4c_Optiongroup2.Value = IIF(INLIST(loc_oBO.this_nOptPagos, 1, 2, 3), loc_oBO.this_nOptPagos, 1)
1767:         CATCH TO loc_oErro
1768:             MsgErro(loc_oErro.Message, "FormSigAtAop.BOParaForm")
1769:         ENDTRY
1770:     ENDPROC
1771: 
1772:     *===========================================================================
1773:     * ObterDescricaoDepartamento - Le descricaos de SigCdDpt pelo codigo
1774:     * (consulta direta, sem abrir picker - usado por BOParaForm)
1775:     *===========================================================================
1776:     PROTECTED PROCEDURE ObterDescricaoDepartamento(par_cCodigo)
1777:         LOCAL loc_cSQL, loc_nResultado, loc_cDescricao
1778:         loc_cDescricao = ""
1779: 
1780:         IF EMPTY(par_cCodigo)
1781:             RETURN loc_cDescricao
1782:         ENDIF
1783: 
1784:         TRY
1785:             IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
1786:                 IF USED("cursor_4c_DescDpt")
1787:                     USE IN cursor_4c_DescDpt
1788:                 ENDIF
1789: 
1790:                 loc_cSQL = "SELECT descricaos FROM SigCdDpt WHERE codigos = " + EscaparSQL(par_cCodigo)
1791:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescDpt")
1792: 
1793:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescDpt") AND RECCOUNT("cursor_4c_DescDpt") > 0
1794:                     loc_cDescricao = ALLTRIM(cursor_4c_DescDpt.descricaos)
1795:                 ENDIF
1796: 
1797:                 IF USED("cursor_4c_DescDpt")
1798:                     USE IN cursor_4c_DescDpt
1799:                 ENDIF
1800:             ENDIF
1801:         CATCH TO loException
1802:             MsgErro("Erro em FormSigAtAop.ObterDescricaoDepartamento: " + loException.Message, "Erro")
1803:         ENDTRY
1804: 
1805:         RETURN loc_cDescricao
1806:     ENDPROC
1807: 
1808:     *===========================================================================
1809:     * ObterDescricaoServico - Le Dpros de cursor_4c_Servicos (local) pelo Cpros
1810:     * (consulta direta via SEEK - usado por BOParaForm)
1811:     *===========================================================================
1812:     PROTECTED PROCEDURE ObterDescricaoServico(par_cCodigo)
1813:         LOCAL loc_cDescricao
1814:         loc_cDescricao = ""
1815: 
1816:         IF EMPTY(par_cCodigo)
1817:             RETURN loc_cDescricao
1818:         ENDIF
1819: 
1820:         TRY
1821:             IF !USED("cursor_4c_Servicos")
1822:                 THIS.CarregarCursorServicos()
1823:             ENDIF
1824: 
1825:             IF USED("cursor_4c_Servicos") AND SEEK(par_cCodigo, "cursor_4c_Servicos", "Cpros")
1826:                 loc_cDescricao = ALLTRIM(cursor_4c_Servicos.Dpros)
1827:             ENDIF
1828:         CATCH TO loException
1829:             MsgErro("Erro em FormSigAtAop.ObterDescricaoServico: " + loException.Message, "Erro")
1830:         ENDTRY
1831: 
1832:         RETURN loc_cDescricao
1833:     ENDPROC
1834: 
1835:     *===========================================================================
1836:     * CarregarGradeOperacoesPorDepartamento - Popula cursor_4c_GradeOperacoes
1837:     * com TODAS as operacoes (dopes/geropers/geropservs) de SigCdSOp para o
1838:     * departamento informado. Cursor temporario + ZAP + APPEND (regra #34/48 -
1839:     * preserva as colunas ja configuradas no grd_4c_Dados).
1840:     *===========================================================================
1841:     PROTECTED PROCEDURE CarregarGradeOperacoesPorDepartamento(par_cCodigo)
1842:         LOCAL loc_cSQL, loc_nResultado
1843: 
1844:         TRY
1845:             IF !USED("cursor_4c_GradeOperacoes")
1846:                 SET NULL ON
1847:                 CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
1848:                 SET NULL OFF
1849:             ENDIF
1850: 
1851:             SELECT cursor_4c_GradeOperacoes
1852:             ZAP
1853: 
1854:             IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0 AND !EMPTY(par_cCodigo)
1855:                 IF USED("cursor_4c_GradeOperacoesTemp")
1856:                     USE IN cursor_4c_GradeOperacoesTemp
1857:                 ENDIF
1858: 
1859:                 loc_cSQL = "SELECT dopes, geropers, geropservs FROM SigCdSOp" + ;
1860:                     " WHERE codigos = " + EscaparSQL(par_cCodigo) + " ORDER BY dopes"
1861: 
1862:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_GradeOperacoesTemp")
1863: 
1864:                 IF loc_nResultado >= 0 AND USED("cursor_4c_GradeOperacoesTemp")
1865:                     SELECT cursor_4c_GradeOperacoes
1866:                     APPEND FROM DBF("cursor_4c_GradeOperacoesTemp")
1867:                     USE IN cursor_4c_GradeOperacoesTemp
1868:                 ENDIF
1869:             ENDIF
1870: 
1871:             GO TOP IN cursor_4c_GradeOperacoes
1872: 
1873:             IF PEMSTATUS(THIS.pgf_4c_Paginas.Page2, "grd_4c_Dados", 5)
1874:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Refresh()
1875:             ENDIF
1876:         CATCH TO loException
1877:             MostrarErro("Erro ao carregar grade de opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
1878:                 loException.Message, "FormSigAtAop.CarregarGradeOperacoesPorDepartamento")
1879:         ENDTRY
1880:     ENDPROC
1881: 
1882:     *===========================================================================
1883:     * ObterCidChavesSelecionado - Le cidchaves do registro corrente da Lista
1884:     *===========================================================================
1885:     PROTECTED PROCEDURE ObterCidChavesSelecionado()
1886:         LOCAL loc_cIdChaves
1887:         loc_cIdChaves = ""
1888: 
1889:         IF USED("cursor_4c_Dados")
1890:             SELECT cursor_4c_Dados
1891:             IF RECCOUNT() > 0 AND !EOF()
1892:                 loc_cIdChaves = ALLTRIM(cidchaves)
1893:             ENDIF
1894:         ENDIF
1895: 
1896:         RETURN loc_cIdChaves
1897:     ENDPROC
1898: 
1899:     *===========================================================================
1900:     * ObterIdChavesExistente - Verifica se ja existe SigCdSOp para o par
1901:     * codigos+dopes informado (usado por BtnSalvarClick p/ decidir INSERT x UPDATE)
1902:     *===========================================================================
1903:     PROTECTED PROCEDURE ObterIdChavesExistente(par_cCodigo, par_cDopes)
1904:         LOCAL loc_cSQL, loc_nResultado, loc_cIdChaves
1905:         loc_cIdChaves = ""
1906: 
1907:         TRY
1908:             IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
1909:                 IF USED("cursor_4c_VerificaExistente")
1910:                     USE IN cursor_4c_VerificaExistente
1911:                 ENDIF
1912: 
1913:                 loc_cSQL = "SELECT cidchaves FROM SigCdSOp WHERE codigos = " + EscaparSQL(par_cCodigo) + ;
1914:                     " AND dopes = " + EscaparSQL(par_cDopes)
1915: 
1916:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_VerificaExistente")
1917: 
1918:                 IF loc_nResultado >= 0 AND USED("cursor_4c_VerificaExistente") AND RECCOUNT("cursor_4c_VerificaExistente") > 0
1919:                     loc_cIdChaves = ALLTRIM(cursor_4c_VerificaExistente.cidchaves)
1920:                 ENDIF
1921: 
1922:                 IF USED("cursor_4c_VerificaExistente")
1923:                     USE IN cursor_4c_VerificaExistente
1924:                 ENDIF
1925:             ENDIF
1926:         CATCH TO loException
1927:             MsgErro("Erro em FormSigAtAop.ObterIdChavesExistente: " + loException.Message, "Erro")
1928:         ENDTRY
1929: 
1930:         RETURN loc_cIdChaves
1931:     ENDPROC
1932: 
1933:     *===========================================================================
1934:     * FormatarGridLista - Formata visual do grid de lista (FontName/FontSize)
1935:     *===========================================================================
1936:     PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
1937:         TRY
1938:             WITH par_oGrid
1939:                 .FontName = "Tahoma"
1940:                 .FontSize = 8
1941:             ENDWITH
1942:         CATCH TO loException
1943:             MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
1944:                 "FormSigAtAop.FormatarGridLista")
1945:         ENDTRY
1946:     ENDPROC
1947: 
1948:     *===========================================================================
1949:     * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
1950:     * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
1951:     *===========================================================================
1952:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
1953:         LOCAL loc_nI, loc_oObjeto, loc_nP
1954: 
1955:         FOR loc_nI = 1 TO par_oContainer.ControlCount
1956:             loc_oObjeto = par_oContainer.Controls(loc_nI)
1957: 
1958:             IF VARTYPE(loc_oObjeto) = "O"
1959:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
1960:                     loc_oObjeto.Visible = .T.
1961:                 ENDIF
1962: 
1963:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
1964:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
1965:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
1966:                     ENDFOR
1967:                 ENDIF
1968: 
1969:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
1970:                     THIS.TornarControlesVisiveis(loc_oObjeto)
1971:                 ENDIF
1972:             ENDIF
1973:         ENDFOR
1974:     ENDPROC
1975: 
1976:     *===========================================================================
1977:     * Destroy - Libera recursos ao fechar o formulario
1978:     *===========================================================================
1979:     PROCEDURE Destroy()
1980:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1981:             THIS.this_oBusinessObject = .NULL.
1982:         ENDIF
1983: 
1984:         IF USED("cursor_4c_Dados")
1985:             USE IN cursor_4c_Dados
1986:         ENDIF
1987: 
1988:         IF USED("cursor_4c_GradeOperacoes")
1989:             USE IN cursor_4c_GradeOperacoes
1990:         ENDIF
1991: 
1992:         IF USED("cursor_4c_Servicos")
1993:             USE IN cursor_4c_Servicos
1994:         ENDIF
1995: 
1996:         DODEFAULT()
1997:     ENDPROC
1998: 
1999: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigAtAopBO.prg):
*====================================================================
* SigAtAopBO.prg
*
* Business Object para Cadastro de Operacoes do Departamento
* Tabela: SigCdSOp
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigAtAopBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigCdSOp)
    this_cIdChaves    = ""    && cidchaves char(20) - PK (gerada via fUniqueIds())
    this_cCodigo      = ""    && codigos   char(10) - codigo do departamento (SigCdDpt)
    this_cDopes       = ""    && dopes     char(20) - codigo da operacao (SigCdOpe)
    this_nOptBxas     = 0     && noptbxas  numeric(1,0) - 1=Baixado 2=Nao Baixado 3=Todos
    this_nOptPagos    = 0     && noptpagos numeric(1,0) - 1=Pago 2=Nao Pago 3=Todos
    this_nGerOpers    = 0     && geropers  numeric(1,0) - gera operacao (0/1)
    this_cCodServs    = ""    && ccodservs char(10) - codigo do servico (SigCdPro)
    this_cFPags       = ""    && fpags     char(12) - condicao de pagamento (SigOpFp)
    this_nGerOpServs  = 0     && geropservs numeric(1,0) - gera ordem de servico (0/1)
    this_nAliIss      = 0     && naliiss   numeric(4,2) - aliquota de ISS (%)
    this_nVlServs     = 0     && nvlservs  numeric(11,2) - valor do servico

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSOp"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigAtAopBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cIdChaves)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cIdChaves   = TratarNulo(cidchaves,  "C")
                THIS.this_cCodigo     = TratarNulo(codigos,    "C")
                THIS.this_cDopes      = TratarNulo(dopes,      "C")
                THIS.this_nOptBxas    = TratarNulo(noptbxas,   "N")
                THIS.this_nOptPagos   = TratarNulo(noptpagos,  "N")
                THIS.this_nGerOpers   = TratarNulo(geropers,   "N")
                THIS.this_cCodServs   = TratarNulo(ccodservs,  "C")
                THIS.this_cFPags      = TratarNulo(fpags,      "C")
                THIS.this_nGerOpServs = TratarNulo(geropservs, "N")
                THIS.this_nAliIss     = TratarNulo(naliiss,    "N")
                THIS.this_nVlServs    = TratarNulo(nvlservs,   "N")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "SigAtAopBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * InicializarValoresPadrao - Gera a PK (cidchaves) de um novo registro
    * REGRA #22: cidchaves eh PK Fortyus, gerada via fUniqueIds() - nunca
    * string vazia, senao o 2o registro colide no indice unico.
    *====================================================================
    PROTECTED PROCEDURE InicializarValoresPadrao()
        THIS.this_cIdChaves = fUniqueIds()
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigCdSOp
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(NVL(THIS.this_cIdChaves, "")))
                THIS.this_cIdChaves = fUniqueIds()
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigCdSOp (cidchaves, codigos, dopes, noptbxas, noptpagos,
                    geropers, ccodservs, fpags, geropservs, naliiss, nvlservs)
                VALUES (
                    <<EscaparSQL(THIS.this_cIdChaves)>>,
                    <<EscaparSQL(THIS.this_cCodigo)>>,
                    <<EscaparSQL(THIS.this_cDopes)>>,
                    <<FormatarNumeroSQL(THIS.this_nOptBxas, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nOptPagos, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nGerOpers, 0)>>,
                    <<EscaparSQL(THIS.this_cCodServs)>>,
                    <<EscaparSQL(THIS.this_cFPags)>>,
                    <<FormatarNumeroSQL(THIS.this_nGerOpServs, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nAliIss, 2)>>,
                    <<FormatarNumeroSQL(THIS.this_nVlServs, 2)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "SigAtAopBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigCdSOp
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigCdSOp
                SET codigos    = <<EscaparSQL(THIS.this_cCodigo)>>,
                    dopes      = <<EscaparSQL(THIS.this_cDopes)>>,
                    noptbxas   = <<FormatarNumeroSQL(THIS.this_nOptBxas, 0)>>,
                    noptpagos  = <<FormatarNumeroSQL(THIS.this_nOptPagos, 0)>>,
                    geropers   = <<FormatarNumeroSQL(THIS.this_nGerOpers, 0)>>,
                    ccodservs  = <<EscaparSQL(THIS.this_cCodServs)>>,
                    fpags      = <<EscaparSQL(THIS.this_cFPags)>>,
                    geropservs = <<FormatarNumeroSQL(THIS.this_nGerOpServs, 0)>>,
                    naliiss    = <<FormatarNumeroSQL(THIS.this_nAliIss, 2)>>,
                    nvlservs   = <<FormatarNumeroSQL(THIS.this_nVlServs, 2)>>
                WHERE cidchaves = <<EscaparSQL(THIS.this_cIdChaves)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "SigAtAopBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui registro da tabela SigCdSOp
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSOp WHERE cidchaves = " + EscaparSQL(THIS.this_cIdChaves)
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao excluir opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "SigAtAopBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Busca operacoes de SigCdSOp, com filtro opcional
    * (ex: "codigos = " + EscaparSQL(loc_cCodigoDepartamento))
    * Replica o Init do legado: junta com SigCdPro para obter a descricao
    * do servico (cDescServ) quando ccodservs estiver preenchido.
    * Retorna cursor_4c_Dados
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                IF !USED("cursor_4c_Dados")
                    SET NULL ON
                    CREATE CURSOR cursor_4c_Dados (cidchaves C(20), codigos C(10), dopes C(20), ;
                        noptbxas N(1,0), noptpagos N(1,0), geropers N(1,0), ccodservs C(10), ;
                        fpags C(12), geropservs N(1,0), naliiss N(4,2), nvlservs N(11,2), cDescServ C(65))
                    SET NULL OFF
                ENDIF
                loc_lSucesso = .T.
            ELSE
                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    SELECT a.cidchaves, a.codigos, a.dopes, a.noptbxas, a.noptpagos,
                        a.geropers, a.ccodservs, a.fpags, a.geropservs, a.naliiss,
                        a.nvlservs, ISNULL(b.dpros, '') AS cDescServ
                    FROM SigCdSOp a LEFT JOIN SigCdPro b ON b.cpros = a.ccodservs
                ENDTEXT

                IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(par_cFiltro)
                    loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
                ENDIF

                loc_cSQL = loc_cSQL + " ORDER BY a.dopes"

                IF USED("cursor_4c_Dados")
                    USE IN cursor_4c_Dados
                ENDIF
                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
                IF loc_nResultado >= 0
                    loc_lSucesso = .T.
                ELSE
                    MostrarErro("Erro ao buscar opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
                ENDIF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar:" + CHR(13) + loException.Message, "SigAtAopBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega registro pela chave primaria (cidchaves)
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_cIdChaves)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT a.cidchaves, a.codigos, a.dopes, a.noptbxas, a.noptpagos,
                    a.geropers, a.ccodservs, a.fpags, a.geropservs, a.naliiss,
                    a.nvlservs, ISNULL(b.dpros, '') AS cDescServ
                FROM SigCdSOp a LEFT JOIN SigCdPro b ON b.cpros = a.ccodservs
            ENDTEXT

            loc_cSQL = loc_cSQL + " WHERE a.cidchaves = " + EscaparSQL(par_cIdChaves)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Carrega") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                    THIS.this_lNovoRegistro = .F.
                ELSE
                    MsgAviso("Opera" + CHR(231) + CHR(227) + "o n" + CHR(227) + "o encontrada!")
                ENDIF

                IF USED("cursor_4c_Carrega")
                    USE IN cursor_4c_Carrega
                ENDIF
            ELSE
                MostrarErro("Erro ao carregar opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar:" + CHR(13) + loException.Message, "SigAtAopBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

