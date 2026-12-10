# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (9)
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [GRID-WITH] Bloco WITH ENDPROC define .RecordSource E acessa .Column dentro do mesmo WITH. Isso causa 'Unknown member COLUMN1' porque colunas nao sao criadas imediatamente dentro de WITH. SOLUCAO: Mover .RecordSource e .ColumnCount para FORA do WITH (usar referencia explicita: ENDPROC.RecordSource).
- [GRID-HEADER] Header Caption 'Operações' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Operaçoes, G, OS. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Departamento' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Operaçoes, G, OS. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Operação' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Operaçoes, G, OS. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Serviço' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Operaçoes, G, OS. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Cond Pagto' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Operaçoes, G, OS. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Valor Serviço' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Operaçoes, G, OS. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.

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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigAtAop.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (2088 linhas total):

*-- Linhas 25 a 164:
25:     *-- Guardas de "valor nao mudou" para os handlers de LostFocus (LostFocus
26:     *-- dispara SEMPRE, diferente do Valid do legado, que so dispara quando o
27:     *-- valor MUDA) - evita reabrir o lookup ao simplesmente tabular pelo campo
28:     this_cUltimoValidarDepartamentoCodValidado  = ""
29:     this_cUltimoValidarDepartamentoDescValidado = ""
30:     this_cUltimoValidarCodServicoValidado       = ""
31:     this_cUltimoValidarDescServicoValidado      = ""
32:     this_cUltimoValidarCondPagtoValidado        = ""
33: 
34:     *===========================================================================
35:     * Init - Inicializa o formulario
36:     * REGRA CRITICA: Apenas RETURN DODEFAULT()
37:     * FormBase.Init() ja chama InicializarForm() - NAO duplicar a chamada!
38:     *===========================================================================
39:     PROCEDURE Init()
40:         RETURN DODEFAULT()
41:     ENDPROC
42: 
43:     *===========================================================================
44:     * InicializarForm - Configura estrutura completa
45:     * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
46:     *===========================================================================
47:     PROTECTED PROCEDURE InicializarForm()
48:         LOCAL loc_lSucesso
49:         loc_lSucesso = .F.
50: 
51:         TRY
52:             THIS.this_oBusinessObject = CREATEOBJECT("SigAtAopBO")
53: 
54:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
55:                 MostrarErro("Erro ao criar SigAtAopBO" + CHR(13) + ;
56:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
57:                     "FormSigAtAop.InicializarForm")
58:             ELSE
59:                 THIS.ConfigurarPageFrame()
60:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
61:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
62:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
63:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
64:                 THIS.pgf_4c_Paginas.Visible = .T.
65:                 THIS.pgf_4c_Paginas.ActivePage = 1
66:                 THIS.this_cModoAtual = "LISTA"
67: 
68:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
69:                     IF PEMSTATUS(THIS, "CarregarLista", 5)
70:                         THIS.CarregarLista()
71:                     ENDIF
72:                     THIS.CarregarCursorServicos()
73:                 ENDIF
74: 
75:                 loc_lSucesso = .T.
76:             ENDIF
77: 
78:         CATCH TO loException
79:             MostrarErro("Erro ao inicializar FormSigAtAop:" + CHR(13) + ;
80:                 loException.Message + CHR(13) + ;
81:                 "Linha: " + TRANSFORM(loException.LineNo), ;
82:                 "FormSigAtAop.InicializarForm")
83:         ENDTRY
84: 
85:         RETURN loc_lSucesso
86:     ENDPROC
87: 
88:     *===========================================================================
89:     * ConfigurarPageFrame - Cria PageFrame com Page1 (Lista) e Page2 (Dados)
90:     * Top=-29 para esconder abas; controles compensam +29 no Top
91:     *===========================================================================
92:     PROTECTED PROCEDURE ConfigurarPageFrame()
93:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
94: 
95:         WITH THIS.pgf_4c_Paginas
96:             .PageCount = 2
97:             .Top       = -29
98:             .Left      = 0
99:             .Width     = THIS.Width
100:             .Height    = THIS.Height + 29
101:             .Tabs      = .F.
102:             .Visible   = .T.
103: 
104:             .Page1.Caption   = "Lista"
105:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
106:             .Page1.BackColor = RGB(255, 255, 255)
107: 
108:             .Page2.Caption   = "Dados"
109:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
110:             .Page2.BackColor = RGB(255, 255, 255)
111:         ENDWITH
112: 
113:         THIS.ConfigurarPaginaLista()
114:         THIS.ConfigurarPaginaDados()
115:     ENDPROC
116: 
117:     *===========================================================================
118:     * ConfigurarPaginaLista - Estrutura completa da Page1 (Lista)
119:     * Cria faixa do cabecalho (PRIMEIRO AddObject, regra #11), botoes CRUD,
120:     * container de saida (regra #10 - canonico, prevalece sobre o legado) e
121:     * o grid que lista os registros de cursor_4c_Dados (operacoes do
122:     * departamento - SigCdSOp, populado por SigAtAopBO.Buscar()).
123:     *===========================================================================
124:     PROTECTED PROCEDURE ConfigurarPaginaLista()
125:         LOCAL loc_oPagina
126:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
127: 
128:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
129: 
130:         *-- Container Cabecalho (cntSombra no legado) - PRIMEIRO AddObject da pagina
131:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
132:         WITH loc_oPagina.cnt_4c_Cabecalho
133:             .Top         = 31
134:             .Left        = 0
135:             .Width       = THIS.Width
136:             .Height      = 80
137:             .BackColor   = RGB(100, 100, 100)
138:             .BorderWidth = 0
139:             .Visible     = .T.
140:         ENDWITH
141: 
142:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
143:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
144:             .Caption   = THIS.Caption
145:             .Top       = 15
146:             .Left      = 10
147:             .Width     = 769
148:             .Height    = 40
149:             .FontName  = "Tahoma"
150:             .FontSize  = 16
151:             .FontBold  = .T.
152:             .ForeColor = RGB(0, 0, 0)
153:             .BackStyle = 0
154:             .AutoSize  = .F.
155:             .Visible   = .T.
156:         ENDWITH
157: 
158:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
159:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
160:             .Caption   = THIS.Caption
161:             .Top       = 18
162:             .Left      = 10
163:             .Width     = 769
164:             .Height    = 46

*-- Linhas 206 a 423:
206:             .AutoSize        = .F.
207:             .Visible         = .T.
208:         ENDWITH
209:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
210: 
211:         *-- Botao Visualizar (Left=80)
212:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
213:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
214:             .Caption         = "Visualizar"
215:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
216:             .PicturePosition = 13
217:             .Top             = 5
218:             .Left            = 80
219:             .Width           = 75
220:             .Height          = 75
221:             .FontName        = "Tahoma"
222:             .FontBold        = .T.
223:             .FontItalic      = .T.
224:             .FontSize        = 8
225:             .ForeColor       = RGB(90, 90, 90)
226:             .BackColor       = RGB(255, 255, 255)
227:             .Themes          = .F.
228:             .SpecialEffect   = 0
229:             .MousePointer    = 15
230:             .WordWrap        = .T.
231:             .AutoSize        = .F.
232:             .Visible         = .T.
233:         ENDWITH
234:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
235: 
236:         *-- Botao Alterar (Left=155)
237:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
238:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
239:             .Caption         = "Alterar"
240:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
241:             .PicturePosition = 13
242:             .Top             = 5
243:             .Left            = 155
244:             .Width           = 75
245:             .Height          = 75
246:             .FontName        = "Tahoma"
247:             .FontBold        = .T.
248:             .FontItalic      = .T.
249:             .FontSize        = 8
250:             .ForeColor       = RGB(90, 90, 90)
251:             .BackColor       = RGB(255, 255, 255)
252:             .Themes          = .F.
253:             .SpecialEffect   = 0
254:             .MousePointer    = 15
255:             .WordWrap        = .T.
256:             .AutoSize        = .F.
257:             .Visible         = .T.
258:         ENDWITH
259:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
260: 
261:         *-- Botao Excluir (Left=230)
262:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
263:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
264:             .Caption         = "Excluir"
265:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
266:             .PicturePosition = 13
267:             .Top             = 5
268:             .Left            = 230
269:             .Width           = 75
270:             .Height          = 75
271:             .FontName        = "Tahoma"
272:             .FontBold        = .T.
273:             .FontItalic      = .T.
274:             .FontSize        = 8
275:             .ForeColor       = RGB(90, 90, 90)
276:             .BackColor       = RGB(255, 255, 255)
277:             .Themes          = .F.
278:             .SpecialEffect   = 0
279:             .MousePointer    = 15
280:             .WordWrap        = .T.
281:             .AutoSize        = .F.
282:             .Visible         = .T.
283:         ENDWITH
284:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
285: 
286:         *-- Botao Buscar (Left=305)
287:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
288:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
289:             .Caption         = "Buscar"
290:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
291:             .PicturePosition = 13
292:             .Top             = 5
293:             .Left            = 305
294:             .Width           = 75
295:             .Height          = 75
296:             .FontName        = "Tahoma"
297:             .FontBold        = .T.
298:             .FontItalic      = .T.
299:             .FontSize        = 8
300:             .ForeColor       = RGB(90, 90, 90)
301:             .BackColor       = RGB(255, 255, 255)
302:             .Themes          = .F.
303:             .SpecialEffect   = 0
304:             .MousePointer    = 15
305:             .WordWrap        = .T.
306:             .AutoSize        = .F.
307:             .Visible         = .T.
308:         ENDWITH
309:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
310: 
311:         *-- Container Saida - PADRAO CANONICO (regra #10, prevalece sobre o legado)
312:         loc_oPagina.AddObject("cnt_4c_Saida", "Container")
313:         WITH loc_oPagina.cnt_4c_Saida
314:             .Top         = 29
315:             .Left        = 917
316:             .Width       = 90
317:             .Height      = 85
318:             .BackStyle   = 0
319:             .BorderWidth = 0
320:             .Visible     = .T.
321:         ENDWITH
322: 
323:         *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
324:         loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
325:         WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
326:             .Caption         = "Encerrar"
327:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
328:             .PicturePosition = 13
329:             .Top             = 5
330:             .Left            = 5
331:             .Width           = 75
332:             .Height          = 75
333:             .FontName        = "Tahoma"
334:             .FontBold        = .T.
335:             .FontItalic      = .T.
336:             .FontSize        = 8
337:             .ForeColor       = RGB(90, 90, 90)
338:             .BackColor       = RGB(255, 255, 255)
339:             .Themes          = .F.
340:             .SpecialEffect   = 0
341:             .MousePointer    = 15
342:             .WordWrap        = .T.
343:             .AutoSize        = .F.
344:             .Visible         = .T.
345:         ENDWITH
346:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
347: 
348:         *-- Grid de listagem (cursor_4c_Dados: operacoes do departamento - SigCdSOp)
349:         *-- Canonico framework: Top=117 (88+29 compensacao), Left=12, Width=950, Height=476
350:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
351:         *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
352:         loc_oPagina.grd_4c_Lista.ColumnCount = 5
353:         WITH loc_oPagina.grd_4c_Lista
354:             .Top                = 117
355:             .Left               = 12
356:             .Width              = 950
357:             .Height             = 476
358:             .FontName           = "Verdana"
359:             .FontSize           = 8
360:             .ForeColor          = RGB(90, 90, 90)
361:             .BackColor          = RGB(255, 255, 255)
362:             .GridLineColor      = RGB(238, 238, 238)
363:             .HighlightBackColor = RGB(255, 255, 255)
364:             .HighlightForeColor = RGB(15, 41, 104)
365:             .HighlightStyle     = 2
366:             .DeleteMark         = .F.
367:             .RecordMark         = .F.
368:             .RowHeight          = 16
369:             .ScrollBars         = 2
370:             .GridLines          = 3
371:             .Visible            = .T.
372:         ENDWITH
373:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
374: 
375:         THIS.TornarControlesVisiveis(loc_oPagina)
376:     ENDPROC
377: 
378:     *===========================================================================
379:     * ConfigurarPaginaDados - Estrutura base da Page2 (Dados)
380:     * Cria faixa do cabecalho (regra #11, nas duas paginas) e container
381:     * vazio para os botoes de acao. Campos sao preenchidos nas Fases 5-6.
382:     *===========================================================================
383:     PROTECTED PROCEDURE ConfigurarPaginaDados()
384:         LOCAL loc_oPagina
385:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
386: 
387:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
388: 
389:         *-- Container Cabecalho (regra #11 - faixa tambem na pagina Dados)
390:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
391:         WITH loc_oPagina.cnt_4c_Cabecalho
392:             .Top         = 31
393:             .Left        = 0
394:             .Width       = THIS.Width
395:             .Height      = 80
396:             .BackColor   = RGB(100, 100, 100)
397:             .BorderWidth = 0
398:             .Visible     = .T.
399:         ENDWITH
400: 
401:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
402:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
403:             .Caption   = THIS.Caption
404:             .Top       = 15
405:             .Left      = 10
406:             .Width     = 769
407:             .Height    = 40
408:             .FontName  = "Tahoma"
409:             .FontSize  = 16
410:             .FontBold  = .T.
411:             .ForeColor = RGB(0, 0, 0)
412:             .BackStyle = 0
413:             .AutoSize  = .F.
414:             .Visible   = .T.
415:         ENDWITH
416: 
417:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
418:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
419:             .Caption   = THIS.Caption
420:             .Top       = 18
421:             .Left      = 10
422:             .Width     = 769
423:             .Height    = 46

*-- Linhas 466 a 557:
466:             .AutoSize        = .F.
467:             .Visible         = .T.
468:         ENDWITH
469:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
470: 
471:         *-- Botao Cancelar (Left=80)
472:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
473:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
474:             .Caption         = "Encerrar"
475:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
476:             .PicturePosition = 13
477:             .Top             = 5
478:             .Left            = 80
479:             .Width           = 75
480:             .Height          = 75
481:             .FontName        = "Tahoma"
482:             .FontBold        = .T.
483:             .FontItalic      = .T.
484:             .FontSize        = 8
485:             .ForeColor       = RGB(90, 90, 90)
486:             .BackColor       = RGB(255, 255, 255)
487:             .Themes          = .F.
488:             .SpecialEffect   = 0
489:             .MousePointer    = 15
490:             .WordWrap        = .T.
491:             .AutoSize        = .F.
492:             .Visible         = .T.
493:         ENDWITH
494:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
495: 
496:         *-- FASE 5/8: Campos principais - Parte 1 (Departamento + Grade de Operacoes)
497:         THIS.ConfigurarCamposDepartamento(loc_oPagina)
498:         THIS.ConfigurarGradeOperacoes(loc_oPagina)
499:         THIS.ConfigurarOpcoesBaixaPagamento(loc_oPagina)
500: 
501:         *-- FASE 6/8: Campos restantes - Parte 2 (Servico/ISS/Cond Pagto/Valor)
502:         THIS.ConfigurarCamposServico(loc_oPagina)
503: 
504:         THIS.TornarControlesVisiveis(loc_oPagina)
505:     ENDPROC
506: 
507:     *===========================================================================
508:     * ConfigurarCamposServico - Dados do Servico (Page2) - 2a metade dos campos
509:     * Legado: Label2/get_CodServ (SigCdPro.cPros), Label5/get_VlServ
510:     * (nVlServs), Label3/get_ISS (nAliIss), Label4/get_CondPag (SigOpFp.fPags).
511:     * get_CodServ/get_DescServ fazem lookup bidirecional no cursor LOCAL
512:     * cursor_4c_Servicos (equivalente ao crSigCdPro do legado: produtos do
513:     * grupo marcado como Servico, SigCdGrp.Servicos=1), carregado uma vez em
514:     * InicializarForm -> CarregarCursorServicos. get_CondPag faz fwBuscaExt
515:     * em SigOpFp (fPags).
516:     *===========================================================================
517:     PROTECTED PROCEDURE ConfigurarCamposServico(par_oPagina)
518:         par_oPagina.AddObject("lbl_4c_Label2", "Label")
519:         WITH par_oPagina.lbl_4c_Label2
520:             .Caption   = "C" + CHR(243) + "d. Servi" + CHR(231) + "o :"
521:             .Top       = 460
522:             .Left      = 143
523:             .Width     = 70
524:             .Height    = 15
525:             .FontName  = "Tahoma"
526:             .FontSize  = 8
527:             .ForeColor = RGB(90, 90, 90)
528:             .BackStyle = 0
529:             .AutoSize  = .F.
530:             .Alignment = 0
531:             .Visible   = .T.
532:         ENDWITH
533: 
534:         *-- get_CodServ -> txt_4c__CodServ (SigCdPro.cPros, char(14) - rule #19)
535:         par_oPagina.AddObject("txt_4c__CodServ", "TextBox")
536:         WITH par_oPagina.txt_4c__CodServ
537:             .Top       = 453
538:             .Left      = 222
539:             .Width     = 108
540:             .Height    = 25
541:             .MaxLength = 14
542:             .Format    = "K"
543:             .FontName  = "Tahoma"
544:             .FontSize  = 8
545:             .ForeColor = RGB(90, 90, 90)
546:             .Value     = ""
547:             .Visible   = .T.
548:         ENDWITH
549: 
550:         *-- get_DescServ -> txt_4c__DescServ (SigCdPro.dPros, char(65))
551:         par_oPagina.AddObject("txt_4c__DescServ", "TextBox")
552:         WITH par_oPagina.txt_4c__DescServ
553:             .Top       = 453
554:             .Left      = 331
555:             .Width     = 298
556:             .Height    = 25
557:             .MaxLength = 65

*-- Linhas 565 a 609:
565: 
566:         *-- Lookup bidirecional em cursor_4c_Servicos (local) - regra #47:
567:         *-- LostFocus, nao KeyPress (o legado so valida ao SAIR do campo).
568:         BINDEVENT(par_oPagina.txt_4c__CodServ,  "LostFocus", THIS, "ValidarCodServico")
569:         BINDEVENT(par_oPagina.txt_4c__DescServ, "LostFocus", THIS, "ValidarDescServico")
570: 
571:         par_oPagina.AddObject("lbl_4c_Label3", "Label")
572:         WITH par_oPagina.lbl_4c_Label3
573:             .Caption   = "% ISS :"
574:             .Top       = 486
575:             .Left      = 337
576:             .Width     = 39
577:             .Height    = 15
578:             .FontName  = "Tahoma"
579:             .FontSize  = 8
580:             .ForeColor = RGB(90, 90, 90)
581:             .BackStyle = 0
582:             .AutoSize  = .F.
583:             .Alignment = 0
584:             .Visible   = .T.
585:         ENDWITH
586: 
587:         *-- get_ISS -> txt_4c__ISS (SigCdSOp.nAliIss, numeric(4,2))
588:         par_oPagina.AddObject("txt_4c__ISS", "TextBox")
589:         WITH par_oPagina.txt_4c__ISS
590:             .Top       = 482
591:             .Left      = 384
592:             .Width     = 50
593:             .Height    = 25
594:             .InputMask = "99.99"
595:             .Format    = "K"
596:             .FontName  = "Tahoma"
597:             .FontSize  = 8
598:             .ForeColor = RGB(90, 90, 90)
599:             .Value     = 0
600:             .Visible   = .T.
601:         ENDWITH
602: 
603:         par_oPagina.AddObject("lbl_4c_Label4", "Label")
604:         WITH par_oPagina.lbl_4c_Label4
605:             .Caption   = "Cond Pagto : "
606:             .Top       = 486
607:             .Left      = 437
608:             .Width     = 68
609:             .Height    = 15

*-- Linhas 633 a 718:
633:         ENDWITH
634: 
635:         *-- Lookup em SigOpFp (fPags) - regra #47: LostFocus.
636:         BINDEVENT(par_oPagina.txt_4c__CondPag, "LostFocus", THIS, "ValidarCondPagto")
637: 
638:         par_oPagina.AddObject("lbl_4c_Label5", "Label")
639:         WITH par_oPagina.lbl_4c_Label5
640:             .Caption   = "Valor Servi" + CHR(231) + "o :"
641:             .Top       = 488
642:             .Left      = 142
643:             .Width     = 71
644:             .Height    = 15
645:             .FontName  = "Tahoma"
646:             .FontSize  = 8
647:             .ForeColor = RGB(90, 90, 90)
648:             .BackStyle = 0
649:             .AutoSize  = .F.
650:             .Alignment = 0
651:             .Visible   = .T.
652:         ENDWITH
653: 
654:         *-- get_VlServ -> txt_4c__VlServ (SigCdSOp.nVlServs, numeric(11,2))
655:         par_oPagina.AddObject("txt_4c__VlServ", "TextBox")
656:         WITH par_oPagina.txt_4c__VlServ
657:             .Top       = 482
658:             .Left      = 222
659:             .Width     = 110
660:             .Height    = 25
661:             .InputMask = "9,999,999.99"
662:             .Format    = "K"
663:             .FontName  = "Tahoma"
664:             .FontSize  = 8
665:             .ForeColor = RGB(90, 90, 90)
666:             .Value     = 0
667:             .Visible   = .T.
668:         ENDWITH
669:     ENDPROC
670: 
671:     *===========================================================================
672:     * ConfigurarCamposDepartamento - Selecao do Departamento (Page2)
673:     * Legado: SIGATAOP.PAGINA.DADOS.Label1 / GetCodDp / GetDesDp
674:     * GetCodDp.Valid faz fwBuscaExt em SigCdDpt (Codigos/Descricaos) e preenche
675:     * GetDesDp; GetDesDp.Valid faz o caminho inverso. O BINDEVENT dessa busca
676:     * (F4/LostFocus -> SigCdDpt) eh cablado na fase de lookups (regra #47).
677:     *===========================================================================
678:     PROTECTED PROCEDURE ConfigurarCamposDepartamento(par_oPagina)
679:         par_oPagina.AddObject("lbl_4c_Label1", "Label")
680:         WITH par_oPagina.lbl_4c_Label1
681:             .Caption   = "Departamento :"
682:             .Top       = 211
683:             .Left      = 135
684:             .Width     = 78
685:             .Height    = 15
686:             .FontName  = "Tahoma"
687:             .FontSize  = 8
688:             .ForeColor = RGB(90, 90, 90)
689:             .BackStyle = 0
690:             .AutoSize  = .F.
691:             .Alignment = 0
692:             .Visible   = .T.
693:         ENDWITH
694: 
695:         *-- GetCodDp -> txt_4c_CodDp (this_cCodigo: codigo do Departamento, SigCdDpt)
696:         par_oPagina.AddObject("txt_4c_CodDp", "TextBox")
697:         WITH par_oPagina.txt_4c_CodDp
698:             .Top       = 204
699:             .Left      = 227
700:             .Width     = 100
701:             .Height    = 25
702:             .FontName  = "Tahoma"
703:             .FontSize  = 8
704:             .ForeColor = RGB(90, 90, 90)
705:             .Value     = ""
706:             .Visible   = .T.
707:         ENDWITH
708: 
709:         *-- GetDesDp -> txt_4c_DesDp (descricao do Departamento, somente leitura)
710:         par_oPagina.AddObject("txt_4c_DesDp", "TextBox")
711:         WITH par_oPagina.txt_4c_DesDp
712:             .Top       = 204
713:             .Left      = 330
714:             .Width     = 280
715:             .Height    = 25
716:             .FontName  = "Tahoma"
717:             .FontSize  = 8
718:             .ForeColor = RGB(90, 90, 90)

*-- Linhas 726 a 1439:
726:         *-- GetCodDp.Valid busca por Codigos, GetDesDp.Valid busca por
727:         *-- Descricaos; os dois preenchem AMBOS os campos (regra #47: LostFocus,
728:         *-- nao KeyPress - o legado so valida ao SAIR do campo).
729:         BINDEVENT(par_oPagina.txt_4c_CodDp, "LostFocus", THIS, "ValidarDepartamentoCod")
730:         BINDEVENT(par_oPagina.txt_4c_DesDp, "LostFocus", THIS, "ValidarDepartamentoDesc")
731:     ENDPROC
732: 
733:     *===========================================================================
734:     * ConfigurarGradeOperacoes - Grade de Operacoes do Departamento (Page2)
735:     * Legado: SIGATAOP.PAGINA.DADOS.Grid1 (Operacoes/G/OS) + Commandgroup1
736:     * (Inserir/Excluir linha). Cada linha da grade = 1 operacao (dopes) do
737:     * departamento, com os flags Gera Operacao (geropers) e Gera Ordem de
738:     * Servico (geropservs). Grade local (cursor_4c_GradeOperacoes); a coluna
739:     * Operacao ganha lookup F4 (SigCdOpe) na fase de lookups, e a populacao a
740:     * partir do departamento selecionado entra na fase de carga de dados.
741:     *===========================================================================
742:     PROTECTED PROCEDURE ConfigurarGradeOperacoes(par_oPagina)
743:         IF !USED("cursor_4c_GradeOperacoes")
744:             SET NULL ON
745:             CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
746:             SET NULL OFF
747:         ENDIF
748: 
749:         par_oPagina.AddObject("grd_4c_Dados", "Grid")
750:         *-- ColumnCount e RecordSource FORA do WITH (Problema 36)
751:         par_oPagina.grd_4c_Dados.ColumnCount  = 3
752:         par_oPagina.grd_4c_Dados.RecordSource = "cursor_4c_GradeOperacoes"
753:         WITH par_oPagina.grd_4c_Dados
754:             .Top        = 234
755:             .Left       = 208
756:             .Width      = 245
757:             .Height     = 214
758:             .FontName   = "Tahoma"
759:             .FontSize   = 8
760:             .ForeColor  = RGB(90, 90, 90)
761:             .BackColor  = RGB(255, 255, 255)
762:             .DeleteMark = .F.
763:             .RecordMark = .F.
764:             .ScrollBars = 2
765:             .GridLines  = 3
766: 
767:             *-- ControlSource APOS RecordSource (Problema 48 - senao eh sobrescrito)
768:             .Column1.ControlSource = "cursor_4c_GradeOperacoes.dopes"
769:             .Column2.ControlSource = "cursor_4c_GradeOperacoes.geropers"
770:             .Column3.ControlSource = "cursor_4c_GradeOperacoes.geropservs"
771: 
772:             .Column1.Width = 150
773:             .Column2.Width = 40
774:             .Column3.Width = 40
775: 
776:             *-- Headers APOS RecordSource (Problema 2/32 - RecordSource reseta captions)
777:             .Column1.Header1.Caption = "Opera" + CHR(231) + CHR(245) + "es"
778:             .Column2.Header1.Caption = "G"
779:             .Column3.Header1.Caption = "OS"
780: 
781:             *-- Lookup da Operacao (SigCdOpe/Dopes): classe TextBox com Valid
782:             *-- embutido (regra #46/#18) - BINDEVENT em Valid de Column.Text1
783:             *-- nao eh confiavel.
784:             .Column1.AddObject("txt_4c_Operacao", "TextBoxOperacaoSOp_4c")
785:             .Column1.CurrentControl = "txt_4c_Operacao"
786:             .Column1.Sparse         = .F.
787: 
788:             .Visible = .T.
789:         ENDWITH
790: 
791:         *-- Commandgroup1 -> obj_4c_Commandgroup1 (Inserir/Excluir linha da grade)
792:         par_oPagina.AddObject("obj_4c_Commandgroup1", "CommandGroup")
793:         WITH par_oPagina.obj_4c_Commandgroup1
794:             .ButtonCount = 2
795:             .Top         = 395
796:             .Left        = 467
797:             .Width       = 90
798:             .Height      = 50
799:             .Visible     = .T.
800:         ENDWITH
801: 
802:         WITH par_oPagina.obj_4c_Commandgroup1.Buttons(1)
803:             .Caption   = "Inserir"
804:             .Top       = 5
805:             .Left      = 5
806:             .Width     = 40
807:             .Height    = 40
808:             .FontName  = "Tahoma"
809:             .FontSize  = 8
810:             .ForeColor = RGB(36, 84, 155)
811:             .AutoSize  = .F.
812:             .Themes    = .F.
813:         ENDWITH
814: 
815:         WITH par_oPagina.obj_4c_Commandgroup1.Buttons(2)
816:             .Caption   = "Excluir"
817:             .Top       = 5
818:             .Left      = 45
819:             .Width     = 40
820:             .Height    = 40
821:             .FontName  = "Tahoma"
822:             .FontSize  = 8
823:             .ForeColor = RGB(36, 84, 155)
824:             .AutoSize  = .F.
825:             .Themes    = .F.
826:         ENDWITH
827: 
828:         BINDEVENT(par_oPagina.obj_4c_Commandgroup1, "Click", THIS, "GradeOperacoesClick")
829:     ENDPROC
830: 
831:     *===========================================================================
832:     * GradeOperacoesClick - Handler do Commandgroup1 (Inserir/Excluir linha)
833:     * Legado: Button1.Click insere linha em branco (se nao houver uma vazia) e
834:     * foca a 1a coluna; Button2.Click exclui a linha atual e volta ao topo.
835:     * REGRA #3/#17: metodo PUBLIC (BINDEVENT exige) e CATCH nunca silencioso.
836:     *===========================================================================
837:     PROCEDURE GradeOperacoesClick()
838:         LOCAL loc_nOpcao
839: 
840:         TRY
841:             loc_nOpcao = THIS.pgf_4c_Paginas.Page2.obj_4c_Commandgroup1.Value
842: 
843:             IF !USED("cursor_4c_GradeOperacoes")
844:                 SET NULL ON
845:                 CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
846:                 SET NULL OFF
847:             ENDIF
848: 
849:             IF loc_nOpcao = 1
850:                 SELECT cursor_4c_GradeOperacoes
851:                 LOCATE FOR EMPTY(dopes)
852:                 IF EOF()
853:                     APPEND BLANK
854:                     REPLACE geropers WITH 0, geropservs WITH 0
855:                     GO BOTTOM
856:                 ENDIF
857:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.SetFocus()
858:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Column1.SetFocus()
859:             ELSE
860:                 IF RECCOUNT("cursor_4c_GradeOperacoes") > 0
861:                     SELECT cursor_4c_GradeOperacoes
862:                     DELETE
863:                     GO TOP
864:                     THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Refresh()
865:                 ENDIF
866:             ENDIF
867: 
868:         CATCH TO loException
869:             MostrarErro("Erro na grade de opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
870:                 loException.Message, "FormSigAtAop.GradeOperacoesClick")
871:         ENDTRY
872:     ENDPROC
873: 
874:     *===========================================================================
875:     * CarregarCursorServicos - Carrega cursor_4c_Servicos (local)
876:     * Legado (Init): lcQuery = Select a.Cpros, a.Dpros From SigCdPro a,
877:     * SigCdGrp b Where a.Cgrus = b.Cgrus And b.Servicos = 1 -> crSigCdPro,
878:     * indexado em Cpros e Dpros para Seek. Usado pelo lookup bidirecional de
879:     * get_CodServ/get_DescServ (ConfigurarCamposServico).
880:     *===========================================================================
881:     PROTECTED PROCEDURE CarregarCursorServicos()
882:         LOCAL loc_cSQL, loc_nResultado
883: 
884:         TRY
885:             IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
886:                 IF !USED("cursor_4c_Servicos")
887:                     SET NULL ON
888:                     CREATE CURSOR cursor_4c_Servicos (Cpros C(14), Dpros C(65))
889:                     SET NULL OFF
890:                     SELECT cursor_4c_Servicos
891:                     INDEX ON Cpros TAG Cpros
892:                     INDEX ON Dpros TAG Dpros
893:                 ENDIF
894:             ELSE
895:                 IF USED("cursor_4c_Servicos")
896:                     USE IN cursor_4c_Servicos
897:                 ENDIF
898: 
899:                 TEXT TO loc_cSQL TEXTMERGE NOSHOW
900:                     SELECT a.cpros AS Cpros, a.dpros AS Dpros
901:                     FROM SigCdPro a INNER JOIN SigCdGrp b ON a.cgrus = b.cgrus
902:                     WHERE b.servicos = 1
903:                 ENDTEXT
904: 
905:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Servicos")
906: 
907:                 IF loc_nResultado >= 0 AND USED("cursor_4c_Servicos")
908:                     SELECT cursor_4c_Servicos
909:                     INDEX ON Cpros TAG Cpros
910:                     INDEX ON Dpros TAG Dpros
911:                 ELSE
912:                     MostrarErro("Erro ao carregar servi" + CHR(231) + "os:" + CHR(13) + ;
913:                         CapturarErroSQL(), "FormSigAtAop.CarregarCursorServicos")
914:                 ENDIF
915:             ENDIF
916:         CATCH TO loException
917:             MostrarErro("Erro ao carregar servi" + CHR(231) + "os:" + CHR(13) + ;
918:                 loException.Message, "FormSigAtAop.CarregarCursorServicos")
919:         ENDTRY
920:     ENDPROC
921: 
922:     *===========================================================================
923:     * ValidarDepartamentoCod / ValidarDepartamentoDesc - LostFocus (regra #47)
924:     * Legado: GetCodDp.Valid busca por Codigos; GetDesDp.Valid busca por
925:     * Descricaos. Os dois preenchem AMBOS os campos (SigCdDpt).
926:     *===========================================================================
927:     PROCEDURE ValidarDepartamentoCod()
928:         LOCAL loc_oPg2, loc_cValor
929: 
930:         IF THIS.this_lEmLookup
931:             RETURN
932:         ENDIF
933: 
934:         TRY
935:             loc_oPg2   = THIS.pgf_4c_Paginas.Page2
936:             loc_cValor = ALLTRIM(loc_oPg2.txt_4c_CodDp.Value)
937: 
938:             IF loc_cValor == THIS.this_cUltimoValidarDepartamentoCodValidado
939:                 RETURN
940:             ENDIF
941: 
942:             IF EMPTY(loc_cValor)
943:                 loc_oPg2.txt_4c_DesDp.Value = ""
944:             ELSE
945:                 THIS.AbrirLookupDepartamento("Codigos")
946:             ENDIF
947: 
948:             THIS.this_cUltimoValidarDepartamentoCodValidado = loc_cValor
949:         CATCH TO loException
950:             MsgErro("Erro em FormSigAtAop.ValidarDepartamentoCod: " + loException.Message, "Erro")
951:         ENDTRY
952:     ENDPROC
953: 
954:     PROCEDURE ValidarDepartamentoDesc()
955:         LOCAL loc_oPg2, loc_cValor
956: 
957:         IF THIS.this_lEmLookup
958:             RETURN
959:         ENDIF
960: 
961:         TRY
962:             loc_oPg2   = THIS.pgf_4c_Paginas.Page2
963:             loc_cValor = ALLTRIM(loc_oPg2.txt_4c_DesDp.Value)
964: 
965:             IF loc_cValor == THIS.this_cUltimoValidarDepartamentoDescValidado
966:                 RETURN
967:             ENDIF
968: 
969:             IF !EMPTY(loc_cValor)
970:                 THIS.AbrirLookupDepartamento("Descricaos")
971:             ENDIF
972: 
973:             THIS.this_cUltimoValidarDepartamentoDescValidado = loc_cValor
974:         CATCH TO loException
975:             MsgErro("Erro em FormSigAtAop.ValidarDepartamentoDesc: " + loException.Message, "Erro")
976:         ENDTRY
977:     ENDPROC
978: 
979:     *===========================================================================
980:     * AbrirLookupDepartamento - Lookup em SigCdDpt (Codigos/Descricaos)
981:     * par_cCampoBusca indica qual campo foi editado ("Codigos" ou
982:     * "Descricaos") - o FormBuscaAuxiliar busca por ele, e a selecao preenche
983:     * SEMPRE os dois campos do form (regra #37).
984:     *===========================================================================
985:     PROTECTED PROCEDURE AbrirLookupDepartamento(par_cCampoBusca)
986:         LOCAL loc_oPg2, loc_cValor, loc_oBusca
987:         loc_oPg2   = THIS.pgf_4c_Paginas.Page2
988:         loc_cValor = IIF(par_cCampoBusca == "Codigos", ;
989:             ALLTRIM(loc_oPg2.txt_4c_CodDp.Value), ALLTRIM(loc_oPg2.txt_4c_DesDp.Value))
990: 
991:         THIS.this_lEmLookup = .T.
992:         TRY
993:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
994:                 "SigCdDpt", "cursor_4c_BuscaDpt", par_cCampoBusca, loc_cValor, ;
995:                 "Departamento")
996: 
997:             IF VARTYPE(loc_oBusca) = "O"
998:                 IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
999:                     IF USED("cursor_4c_BuscaDpt")
1000:                         loc_oPg2.txt_4c_CodDp.Value = ALLTRIM(cursor_4c_BuscaDpt.Codigos)
1001:                         loc_oPg2.txt_4c_DesDp.Value = ALLTRIM(cursor_4c_BuscaDpt.Descricaos)
1002:                     ENDIF
1003:                 ELSE
1004:                     IF !loc_oBusca.this_lAchouRegistro
1005:                         loc_oBusca.mAddColuna("Codigos",    "", "C" + CHR(243) + "digo")
1006:                         loc_oBusca.mAddColuna("Descricaos", "", "Descri" + CHR(231) + CHR(227) + "o")
1007:                         loc_oBusca.Show()
1008:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDpt")
1009:                             loc_oPg2.txt_4c_CodDp.Value = ALLTRIM(cursor_4c_BuscaDpt.Codigos)
1010:                             loc_oPg2.txt_4c_DesDp.Value = ALLTRIM(cursor_4c_BuscaDpt.Descricaos)
1011:                         ENDIF
1012:                     ENDIF
1013:                 ENDIF
1014:                 loc_oBusca.Release()
1015:             ENDIF
1016:         CATCH TO loException
1017:             MsgErro("Erro em FormSigAtAop.AbrirLookupDepartamento: " + loException.Message, "Erro")
1018:         ENDTRY
1019:         *-- Liberar DEPOIS do ENDTRY, para valer tambem quando o CATCH dispara
1020:         THIS.this_lEmLookup = .F.
1021: 
1022:         IF USED("cursor_4c_BuscaDpt")
1023:             USE IN cursor_4c_BuscaDpt
1024:         ENDIF
1025:     ENDPROC
1026: 
1027:     *===========================================================================
1028:     * ValidarCodServico / ValidarDescServico - LostFocus (regra #47)
1029:     * Legado: get_CodServ.Valid busca por cPros no cursor local crSigCdPro
1030:     * (Seek); get_DescServ.Valid busca por dPros. Campo vazio limpa os DOIS
1031:     * (comportamento do "Else" do legado).
1032:     *===========================================================================
1033:     PROCEDURE ValidarCodServico()
1034:         LOCAL loc_oPg2, loc_cValor
1035: 
1036:         IF THIS.this_lEmLookup
1037:             RETURN
1038:         ENDIF
1039: 
1040:         TRY
1041:             loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1042:             loc_cValor = ALLTRIM(loc_oPg2.txt_4c__CodServ.Value)
1043: 
1044:             IF loc_cValor == THIS.this_cUltimoValidarCodServicoValidado
1045:                 RETURN
1046:             ENDIF
1047: 
1048:             IF EMPTY(loc_cValor)
1049:                 loc_oPg2.txt_4c__CodServ.Value  = ""
1050:                 loc_oPg2.txt_4c__DescServ.Value = ""
1051:             ELSE
1052:                 THIS.AbrirLookupCodServico()
1053:             ENDIF
1054: 
1055:             THIS.this_cUltimoValidarCodServicoValidado = loc_cValor
1056:         CATCH TO loException
1057:             MsgErro("Erro em FormSigAtAop.ValidarCodServico: " + loException.Message, "Erro")
1058:         ENDTRY
1059:     ENDPROC
1060: 
1061:     PROCEDURE ValidarDescServico()
1062:         LOCAL loc_oPg2, loc_cValor
1063: 
1064:         IF THIS.this_lEmLookup
1065:             RETURN
1066:         ENDIF
1067: 
1068:         TRY
1069:             loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1070:             loc_cValor = ALLTRIM(loc_oPg2.txt_4c__DescServ.Value)
1071: 
1072:             IF loc_cValor == THIS.this_cUltimoValidarDescServicoValidado
1073:                 RETURN
1074:             ENDIF
1075: 
1076:             IF EMPTY(loc_cValor)
1077:                 loc_oPg2.txt_4c__CodServ.Value  = ""
1078:                 loc_oPg2.txt_4c__DescServ.Value = ""
1079:             ELSE
1080:                 THIS.AbrirLookupDescServico()
1081:             ENDIF
1082: 
1083:             THIS.this_cUltimoValidarDescServicoValidado = loc_cValor
1084:         CATCH TO loException
1085:             MsgErro("Erro em FormSigAtAop.ValidarDescServico: " + loException.Message, "Erro")
1086:         ENDTRY
1087:     ENDPROC
1088: 
1089:     *===========================================================================
1090:     * AbrirLookupCodServico / AbrirLookupDescServico - cursor_4c_Servicos
1091:     * Primeiro tenta SEEK exato no cursor local (ja carregado em
1092:     * InicializarForm); sem match, usa DefinirCursor+Mostrar (Pattern A -
1093:     * cursor pre-populado) para exibir a grade de selecao.
1094:     *===========================================================================
1095:     PROTECTED PROCEDURE AbrirLookupCodServico()
1096:         LOCAL loc_oPg2, loc_cValor, loc_oBusca
1097:         loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1098:         loc_cValor = ALLTRIM(loc_oPg2.txt_4c__CodServ.Value)
1099: 
1100:         THIS.this_lEmLookup = .T.
1101:         TRY
1102:             IF !USED("cursor_4c_Servicos")
1103:                 THIS.CarregarCursorServicos()
1104:             ENDIF
1105: 
1106:             IF USED("cursor_4c_Servicos") AND SEEK(loc_cValor, "cursor_4c_Servicos", "Cpros")
1107:                 loc_oPg2.txt_4c__CodServ.Value  = ALLTRIM(cursor_4c_Servicos.Cpros)
1108:                 loc_oPg2.txt_4c__DescServ.Value = ALLTRIM(cursor_4c_Servicos.Dpros)
1109:             ELSE
1110:                 IF USED("cursor_4c_Servicos")
1111:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1112:                     loc_oBusca.DefinirCursor("cursor_4c_Servicos", "Cpros", "Dpros", "Servi" + CHR(231) + "os")
1113:                     IF loc_oBusca.Mostrar()
1114:                         loc_oPg2.txt_4c__CodServ.Value  = loc_oBusca.cCodigoSelecionado
1115:                         loc_oPg2.txt_4c__DescServ.Value = loc_oBusca.cDescricaoSelecionada
1116:                     ENDIF
1117:                     loc_oBusca.Release()
1118:                 ENDIF
1119:             ENDIF
1120:         CATCH TO loException
1121:             MsgErro("Erro em FormSigAtAop.AbrirLookupCodServico: " + loException.Message, "Erro")
1122:         ENDTRY
1123:         THIS.this_lEmLookup = .F.
1124:     ENDPROC
1125: 
1126:     PROTECTED PROCEDURE AbrirLookupDescServico()
1127:         LOCAL loc_oPg2, loc_cValor, loc_oBusca
1128:         loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1129:         loc_cValor = ALLTRIM(loc_oPg2.txt_4c__DescServ.Value)
1130: 
1131:         THIS.this_lEmLookup = .T.
1132:         TRY
1133:             IF !USED("cursor_4c_Servicos")
1134:                 THIS.CarregarCursorServicos()
1135:             ENDIF
1136: 
1137:             IF USED("cursor_4c_Servicos") AND SEEK(loc_cValor, "cursor_4c_Servicos", "Dpros")
1138:                 loc_oPg2.txt_4c__CodServ.Value  = ALLTRIM(cursor_4c_Servicos.Cpros)
1139:                 loc_oPg2.txt_4c__DescServ.Value = ALLTRIM(cursor_4c_Servicos.Dpros)
1140:             ELSE
1141:                 IF USED("cursor_4c_Servicos")
1142:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1143:                     loc_oBusca.DefinirCursor("cursor_4c_Servicos", "Dpros", "Cpros", "Servi" + CHR(231) + "os")
1144:                     IF loc_oBusca.Mostrar()
1145:                         loc_oPg2.txt_4c__DescServ.Value = loc_oBusca.cCodigoSelecionado
1146:                         loc_oPg2.txt_4c__CodServ.Value  = loc_oBusca.cDescricaoSelecionada
1147:                     ENDIF
1148:                     loc_oBusca.Release()
1149:                 ENDIF
1150:             ENDIF
1151:         CATCH TO loException
1152:             MsgErro("Erro em FormSigAtAop.AbrirLookupDescServico: " + loException.Message, "Erro")
1153:         ENDTRY
1154:         THIS.this_lEmLookup = .F.
1155:     ENDPROC
1156: 
1157:     *===========================================================================
1158:     * ValidarCondPagto / AbrirLookupCondPagto - LostFocus (regra #47)
1159:     * Legado: get_CondPag.Valid faz fwBuscaExt em SigOpFp (campo fPags).
1160:     *===========================================================================
1161:     PROCEDURE ValidarCondPagto()
1162:         LOCAL loc_oPg2, loc_cValor
1163: 
1164:         IF THIS.this_lEmLookup
1165:             RETURN
1166:         ENDIF
1167: 
1168:         TRY
1169:             loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1170:             loc_cValor = ALLTRIM(loc_oPg2.txt_4c__CondPag.Value)
1171: 
1172:             IF loc_cValor == THIS.this_cUltimoValidarCondPagtoValidado
1173:                 RETURN
1174:             ENDIF
1175: 
1176:             IF !EMPTY(loc_cValor)
1177:                 THIS.AbrirLookupCondPagto()
1178:             ENDIF
1179: 
1180:             THIS.this_cUltimoValidarCondPagtoValidado = loc_cValor
1181:         CATCH TO loException
1182:             MsgErro("Erro em FormSigAtAop.ValidarCondPagto: " + loException.Message, "Erro")
1183:         ENDTRY
1184:     ENDPROC
1185: 
1186:     PROTECTED PROCEDURE AbrirLookupCondPagto()
1187:         LOCAL loc_oPg2, loc_cValor, loc_oBusca
1188:         loc_oPg2   = THIS.pgf_4c_Paginas.Page2
1189:         loc_cValor = ALLTRIM(loc_oPg2.txt_4c__CondPag.Value)
1190: 
1191:         THIS.this_lEmLookup = .T.
1192:         TRY
1193:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1194:                 "SigOpFp", "cursor_4c_BuscaCondPag", "fPags", loc_cValor, ;
1195:                 "Condi" + CHR(231) + CHR(227) + "o de Pagamento")
1196: 
1197:             IF VARTYPE(loc_oBusca) = "O"
1198:                 IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
1199:                     IF USED("cursor_4c_BuscaCondPag")
1200:                         loc_oPg2.txt_4c__CondPag.Value = ALLTRIM(cursor_4c_BuscaCondPag.fPags)
1201:                     ENDIF
1202:                 ELSE
1203:                     IF !loc_oBusca.this_lAchouRegistro
1204:                         loc_oBusca.mAddColuna("fPags", "", "Cond Pagto")
1205:                         loc_oBusca.Show()
1206:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCondPag")
1207:                             loc_oPg2.txt_4c__CondPag.Value = ALLTRIM(cursor_4c_BuscaCondPag.fPags)
1208:                         ENDIF
1209:                     ENDIF
1210:                 ENDIF
1211:                 loc_oBusca.Release()
1212:             ENDIF
1213:         CATCH TO loException
1214:             MsgErro("Erro em FormSigAtAop.AbrirLookupCondPagto: " + loException.Message, "Erro")
1215:         ENDTRY
1216:         THIS.this_lEmLookup = .F.
1217: 
1218:         IF USED("cursor_4c_BuscaCondPag")
1219:             USE IN cursor_4c_BuscaCondPag
1220:         ENDIF
1221:     ENDPROC
1222: 
1223:     *===========================================================================
1224:     * ValidarOperacaoGradeExec - Valid da celula Operacao (Grid1.Column1)
1225:     * Chamado pela classe TextBoxOperacaoSOp_4c (textboxgridlookup.PRG) via
1226:     * THISFORM - PUBLIC obrigatorio (regra #3). Dentro do Valid o valor
1227:     * digitado esta em par_oTxt.Value, o cursor da grade ainda nao recebeu
1228:     * (regra #46) - atribuir par_oTxt.Value basta, o Grid regrava no commit
1229:     * da celula.
1230:     *===========================================================================
1231:     PROCEDURE ValidarOperacaoGradeExec(par_oTxt)
1232:         LOCAL loc_cValor
1233:         loc_cValor = ALLTRIM(par_oTxt.Value)
1234: 
1235:         IF !EMPTY(loc_cValor)
1236:             THIS.AbrirBuscaOperacaoGrade(par_oTxt)
1237:         ENDIF
1238: 
1239:         RETURN .T.
1240:     ENDPROC
1241: 
1242:     *===========================================================================
1243:     * AbrirBuscaOperacaoGrade - Lookup em SigCdOpe (Dopes - PK e descricao)
1244:     *===========================================================================
1245:     PROTECTED PROCEDURE AbrirBuscaOperacaoGrade(par_oTxt)
1246:         LOCAL loc_cValor, loc_oBusca
1247: 
1248:         IF THIS.this_lEmLookup
1249:             RETURN
1250:         ENDIF
1251: 
1252:         loc_cValor = ALLTRIM(par_oTxt.Value)
1253:         THIS.this_lEmLookup = .T.
1254:         TRY
1255:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1256:                 "SigCdOpe", "cursor_4c_BuscaOperacao", "Dopes", loc_cValor, ;
1257:                 "Opera" + CHR(231) + CHR(227) + "o")
1258: 
1259:             IF VARTYPE(loc_oBusca) = "O"
1260:                 IF loc_oBusca.this_lSelecionou AND loc_oBusca.this_lAchouRegistro
1261:                     IF USED("cursor_4c_BuscaOperacao")
1262:                         par_oTxt.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
1263:                     ENDIF
1264:                 ELSE
1265:                     IF !loc_oBusca.this_lAchouRegistro
1266:                         loc_oBusca.mAddColuna("Dopes", "", "C" + CHR(243) + "digo")
1267:                         loc_oBusca.Show()
1268:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaOperacao")
1269:                             par_oTxt.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
1270:                         ENDIF
1271:                     ENDIF
1272:                 ENDIF
1273:                 loc_oBusca.Release()
1274:             ENDIF
1275:         CATCH TO loException
1276:             MsgErro("Erro em FormSigAtAop.AbrirBuscaOperacaoGrade: " + loException.Message, "Erro")
1277:         ENDTRY
1278:         THIS.this_lEmLookup = .F.
1279: 
1280:         IF USED("cursor_4c_BuscaOperacao")
1281:             USE IN cursor_4c_BuscaOperacao
1282:         ENDIF
1283:     ENDPROC
1284: 
1285:     *===========================================================================
1286:     * ConfigurarOpcoesBaixaPagamento - OptionGroups de opcao (Page2)
1287:     * Legado: SIGATAOP.PAGINA.DADOS.Optiongroup1 (noptbxas) e Optiongroup2
1288:     * (noptpagos). REGRA #33: OptionGroup NAO tem ForeColor/BackStyle proprios
1289:     * - cor e estilo vao nos Buttons().
1290:     *===========================================================================
1291:     PROTECTED PROCEDURE ConfigurarOpcoesBaixaPagamento(par_oPagina)
1292:         par_oPagina.AddObject("obj_4c_Optiongroup1", "OptionGroup")
1293:         WITH par_oPagina.obj_4c_Optiongroup1
1294:             .ButtonCount = 3
1295:             .Top         = 234
1296:             .Left        = 466
1297:             .Width       = 136
1298:             .Height      = 64
1299:             .Value       = 1
1300:             .Visible     = .T.
1301:         ENDWITH
1302:         WITH par_oPagina.obj_4c_Optiongroup1.Buttons(1)
1303:             .Caption   = "Baixado"
1304:             .BackStyle = 0
1305:             .Top       = 5
1306:             .Left      = 5
1307:             .Width     = 56
1308:             .Height    = 15
1309:             .AutoSize  = .T.
1310:             .FontName  = "Tahoma"
1311:             .FontSize  = 8
1312:             .ForeColor = RGB(90, 90, 90)
1313:             .Themes    = .F.
1314:         ENDWITH
1315:         WITH par_oPagina.obj_4c_Optiongroup1.Buttons(2)
1316:             .Caption   = "N" + CHR(227) + "o Baixado"
1317:             .BackStyle = 0
1318:             .Top       = 24
1319:             .Left      = 5
1320:             .Width     = 78
1321:             .Height    = 15
1322:             .AutoSize  = .T.
1323:             .FontName  = "Tahoma"
1324:             .FontSize  = 8
1325:             .ForeColor = RGB(90, 90, 90)
1326:             .Themes    = .F.
1327:         ENDWITH
1328:         WITH par_oPagina.obj_4c_Optiongroup1.Buttons(3)
1329:             .Caption   = "Todos"
1330:             .BackStyle = 0
1331:             .Top       = 43
1332:             .Left      = 5
1333:             .Width     = 47
1334:             .Height    = 15
1335:             .AutoSize  = .T.
1336:             .FontName  = "Tahoma"
1337:             .FontSize  = 8
1338:             .ForeColor = RGB(90, 90, 90)
1339:             .Themes    = .F.
1340:         ENDWITH
1341: 
1342:         par_oPagina.AddObject("obj_4c_Optiongroup2", "OptionGroup")
1343:         WITH par_oPagina.obj_4c_Optiongroup2
1344:             .ButtonCount = 3
1345:             .Top         = 297
1346:             .Left        = 466
1347:             .Width       = 136
1348:             .Height      = 64
1349:             .Value       = 1
1350:             .Visible     = .T.
1351:         ENDWITH
1352:         WITH par_oPagina.obj_4c_Optiongroup2.Buttons(1)
1353:             .Caption   = "Pago"
1354:             .BackStyle = 0
1355:             .Top       = 5
1356:             .Left      = 5
1357:             .Width     = 61
1358:             .Height    = 17
1359:             .AutoSize  = .F.
1360:             .FontName  = "Tahoma"
1361:             .FontSize  = 8
1362:             .ForeColor = RGB(90, 90, 90)
1363:             .Themes    = .F.
1364:         ENDWITH
1365:         WITH par_oPagina.obj_4c_Optiongroup2.Buttons(2)
1366:             .Caption   = "N" + CHR(227) + "o Pago"
1367:             .BackStyle = 0
1368:             .Top       = 24
1369:             .Left      = 5
1370:             .Width     = 64
1371:             .Height    = 15
1372:             .AutoSize  = .T.
1373:             .FontName  = "Tahoma"
1374:             .FontSize  = 8
1375:             .ForeColor = RGB(90, 90, 90)
1376:             .Themes    = .F.
1377:         ENDWITH
1378:         WITH par_oPagina.obj_4c_Optiongroup2.Buttons(3)
1379:             .Caption   = "Todos"
1380:             .BackStyle = 0
1381:             .Top       = 43
1382:             .Left      = 5
1383:             .Width     = 61
1384:             .Height    = 17
1385:             .AutoSize  = .F.
1386:             .FontName  = "Tahoma"
1387:             .FontSize  = 8
1388:             .ForeColor = RGB(90, 90, 90)
1389:             .Themes    = .F.
1390:         ENDWITH
1391:     ENDPROC
1392: 
1393:     *===========================================================================
1394:     * CarregarLista - Carrega dados no grid da Page1
1395:     * Operacoes do departamento (SigCdSOp, via SigAtAopBO.Buscar() -> cursor_4c_Dados)
1396:     * OBRIGATORIO: Reconfigura ControlSource e Headers APOS RecordSource (Problema 2/48)
1397:     * OBRIGATORIO: RecordSource FORA do WITH (Problema 36)
1398:     *===========================================================================
1399:     PROCEDURE CarregarLista()
1400:         LOCAL loc_lResultado, loc_oGrid
1401:         loc_lResultado = .F.
1402: 
1403:         TRY
1404:             IF !THIS.this_oBusinessObject.Buscar("")
1405:                 loc_lResultado = .F.
1406:             ELSE
1407:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1408: 
1409:                 *-- PROBLEMA 48: RecordSource ANTES de ControlSource (FORA do WITH - Problema 36)
1410:                 loc_oGrid.ColumnCount = 5
1411:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
1412: 
1413:                 *-- PROBLEMA 48: ControlSource APOS RecordSource (auto-bind seria sobrescrito)
1414:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.codigos"
1415:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.dopes"
1416:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.cDescServ"
1417:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.fpags"
1418:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Dados.nvlservs"
1419: 
1420:                 loc_oGrid.Column1.Width = 80
1421:                 loc_oGrid.Column2.Width = 150
1422:                 loc_oGrid.Column3.Width = 350
1423:                 loc_oGrid.Column4.Width = 150
1424:                 loc_oGrid.Column5.Width = 150
1425: 
1426:                 *-- PROBLEMA 2/32: Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
1427:                 loc_oGrid.Column1.Header1.Caption = "Departamento"
1428:                 loc_oGrid.Column2.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
1429:                 loc_oGrid.Column3.Header1.Caption = "Servi" + CHR(231) + "o"
1430:                 loc_oGrid.Column4.Header1.Caption = "Cond Pagto"
1431:                 loc_oGrid.Column5.Header1.Caption = "Valor Servi" + CHR(231) + "o"
1432: 
1433:                 THIS.FormatarGridLista(loc_oGrid)
1434:                 loc_lResultado = .T.
1435:             ENDIF
1436: 
1437:         CATCH TO loException
1438:             MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
1439:                 "Linha: " + TRANSFORM(loException.LineNo), ;

*-- Linhas 1448 a 1650:
1448:     * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
1449:     * Ao voltar para Page1, recarrega a lista
1450:     *===========================================================================
1451:     PROCEDURE AlternarPagina(par_nPagina)
1452:         LOCAL loc_lResultado
1453:         loc_lResultado = .F.
1454: 
1455:         TRY
1456:             IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
1457:                 MsgAviso("P" + CHR(225) + "gina inv" + CHR(225) + "lida: " + TRANSFORM(par_nPagina))
1458:             ELSE
1459:                 THIS.pgf_4c_Paginas.ActivePage = par_nPagina
1460: 
1461:                 IF par_nPagina = 1
1462:                     THIS.this_cModoAtual = "LISTA"
1463:                     THIS.CarregarLista()
1464:                 ENDIF
1465: 
1466:                 loc_lResultado = .T.
1467:             ENDIF
1468: 
1469:         CATCH TO loException
1470:             MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
1471:                 "FormSigAtAop.AlternarPagina")
1472:         ENDTRY
1473: 
1474:         RETURN loc_lResultado
1475:     ENDPROC
1476: 
1477:     *===========================================================================
1478:     * BtnIncluirClick - Inicia inclusao de novas operacoes para um departamento
1479:     * Legado: GetCodDp.When = "pcEscolha='PROCURAR'" - o codigo do departamento
1480:     * so e digitavel ANTES de fixar o registro; aqui isso vira "editavel so em
1481:     * INCLUIR" (HabilitarCampos), pois a grade de operacoes (grd_4c_Dados /
1482:     * cursor_4c_GradeOperacoes) pertence inteira a esse departamento. Usuario
1483:     * escolhe o departamento (lookup LostFocus ja cablado em
1484:     * ValidarDepartamentoCod/Desc) e inclui as operacoes na grade
1485:     * (Commandgroup1 - GradeOperacoesClick); BtnSalvarClick grava 1 linha de
1486:     * SigCdSOp por operacao da grade, compartilhando os campos de
1487:     * servico/pagamento/opcoes.
1488:     *===========================================================================
1489:     PROCEDURE BtnIncluirClick()
1490:         TRY
1491:             THIS.this_oBusinessObject.NovoRegistro()
1492:             THIS.this_cModoAtual = "INCLUIR"
1493:             THIS.LimparCampos()
1494:             THIS.HabilitarCampos(.T.)
1495:             THIS.AlternarPagina(2)
1496:             THIS.pgf_4c_Paginas.Page2.txt_4c_CodDp.SetFocus()
1497:         CATCH TO loc_oErro
1498:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnIncluirClick")
1499:         ENDTRY
1500:     ENDPROC
1501: 
1502:     *===========================================================================
1503:     * BtnAlterarClick - Altera o registro selecionado na lista (cidchaves)
1504:     * Carrega o BO pela chave do registro clicado, repassa para o form
1505:     * (BOParaForm) e recarrega a grade com TODAS as operacoes do mesmo
1506:     * departamento (CarregarGradeOperacoesPorDepartamento).
1507:     *===========================================================================
1508:     PROCEDURE BtnAlterarClick()
1509:         LOCAL loc_cIdChaves
1510: 
1511:         TRY
1512:             loc_cIdChaves = THIS.ObterCidChavesSelecionado()
1513: 
1514:             IF EMPTY(loc_cIdChaves)
1515:                 MsgAviso("Selecione um registro para alterar!")
1516:             ELSE
1517:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cIdChaves)
1518:                     THIS.this_oBusinessObject.EditarRegistro()
1519:                     THIS.this_cModoAtual = "ALTERAR"
1520:                     THIS.BOParaForm()
1521:                     THIS.CarregarGradeOperacoesPorDepartamento(THIS.this_oBusinessObject.this_cCodigo)
1522:                     THIS.HabilitarCampos(.T.)
1523:                     THIS.AlternarPagina(2)
1524:                 ENDIF
1525:             ENDIF
1526:         CATCH TO loc_oErro
1527:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnAlterarClick")
1528:         ENDTRY
1529:     ENDPROC
1530: 
1531:     *===========================================================================
1532:     * BtnVisualizarClick - Visualiza o registro selecionado (somente leitura)
1533:     * Vinculado tambem ao DblClick do grd_4c_Lista (ConfigurarPaginaLista).
1534:     *===========================================================================
1535:     PROCEDURE BtnVisualizarClick()
1536:         LOCAL loc_cIdChaves
1537: 
1538:         TRY
1539:             loc_cIdChaves = THIS.ObterCidChavesSelecionado()
1540: 
1541:             IF EMPTY(loc_cIdChaves)
1542:                 MsgAviso("Selecione um registro para visualizar!")
1543:             ELSE
1544:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cIdChaves)
1545:                     THIS.this_cModoAtual = "VISUALIZAR"
1546:                     THIS.BOParaForm()
1547:                     THIS.CarregarGradeOperacoesPorDepartamento(THIS.this_oBusinessObject.this_cCodigo)
1548:                     THIS.HabilitarCampos(.F.)
1549:                     THIS.AlternarPagina(2)
1550:                 ENDIF
1551:             ENDIF
1552:         CATCH TO loc_oErro
1553:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnVisualizarClick")
1554:         ENDTRY
1555:     ENDPROC
1556: 
1557:     *===========================================================================
1558:     * BtnExcluirClick - Exclui o registro (cidchaves) selecionado na lista
1559:     * Regra #20: BusinessBase.Excluir() ja reporta falha - sem ELSE aqui.
1560:     *===========================================================================
1561:     PROCEDURE BtnExcluirClick()
1562:         LOCAL loc_cIdChaves, loc_cCodigo, loc_cDopes
1563: 
1564:         TRY
1565:             loc_cIdChaves = THIS.ObterCidChavesSelecionado()
1566: 
1567:             IF EMPTY(loc_cIdChaves)
1568:                 MsgAviso("Selecione um registro para excluir!")
1569:             ELSE
1570:                 SELECT cursor_4c_Dados
1571:                 loc_cCodigo = ALLTRIM(codigos)
1572:                 loc_cDopes  = ALLTRIM(dopes)
1573: 
1574:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o da opera" + CHR(231) + CHR(227) + "o " + ;
1575:                         loc_cDopes + " do departamento " + loc_cCodigo + "?", ;
1576:                         "Confirmar Exclus" + CHR(227) + "o")
1577:                     IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cIdChaves)
1578:                         IF THIS.this_oBusinessObject.Excluir()
1579:                             MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!", "Confirmar")
1580:                             THIS.CarregarLista()
1581:                         ENDIF
1582:                     ENDIF
1583:                 ENDIF
1584:             ENDIF
1585:         CATCH TO loc_oErro
1586:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnExcluirClick")
1587:         ENDTRY
1588:     ENDPROC
1589: 
1590:     *===========================================================================
1591:     * BtnSalvarClick - Grava 1 linha de SigCdSOp por operacao da grade
1592:     * (cursor_4c_GradeOperacoes), compartilhando codigo do departamento e os
1593:     * campos de servico/pagamento/opcoes da Page2. Linha ja existente
1594:     * (mesmo codigos+dopes) grava como UPDATE, senao INSERT.
1595:     *===========================================================================
1596:     PROCEDURE BtnSalvarClick()
1597:         LOCAL loc_lResultado, loc_oPg2, loc_oBO, loc_cCodigo, loc_nRegistrosGravados, loc_cIdChavesLinha
1598:         loc_lResultado = .F.
1599:         loc_nRegistrosGravados = 0
1600: 
1601:         loc_oPg2    = THIS.pgf_4c_Paginas.Page2
1602:         loc_cCodigo = ALLTRIM(loc_oPg2.txt_4c_CodDp.Value)
1603: 
1604:         IF EMPTY(loc_cCodigo)
1605:             MsgAviso("Informe o departamento.", "Aten" + CHR(231) + CHR(227) + "o")
1606:             RETURN .F.
1607:         ENDIF
1608: 
1609:         IF !USED("cursor_4c_GradeOperacoes") OR RECCOUNT("cursor_4c_GradeOperacoes") = 0
1610:             MsgAviso("Inclua pelo menos uma opera" + CHR(231) + CHR(227) + "o na grade.", ;
1611:                 "Aten" + CHR(231) + CHR(227) + "o")
1612:             RETURN .F.
1613:         ENDIF
1614: 
1615:         TRY
1616:             loc_oBO = THIS.this_oBusinessObject
1617: 
1618:             SELECT cursor_4c_GradeOperacoes
1619:             SCAN FOR !EMPTY(dopes)
1620:                 loc_cIdChavesLinha = THIS.ObterIdChavesExistente(loc_cCodigo, ALLTRIM(dopes))
1621: 
1622:                 IF EMPTY(loc_cIdChavesLinha)
1623:                     loc_oBO.NovoRegistro()
1624:                 ELSE
1625:                     loc_oBO.EditarRegistro()
1626:                     loc_oBO.this_cIdChaves = loc_cIdChavesLinha
1627:                 ENDIF
1628: 
1629:                 *-- Campos COMPARTILHADOS por todas as linhas (Departamento,
1630:                 *-- Servico/ISS/Cond.Pagto/Valor, opcoes de Baixa/Pagamento)
1631:                 THIS.FormParaBO()
1632: 
1633:                 *-- Campos POR LINHA da grade (variam a cada operacao)
1634:                 loc_oBO.this_cDopes      = ALLTRIM(dopes)
1635:                 loc_oBO.this_nGerOpers   = geropers
1636:                 loc_oBO.this_nGerOpServs = geropservs
1637: 
1638:                 IF loc_oBO.Salvar()
1639:                     loc_nRegistrosGravados = loc_nRegistrosGravados + 1
1640:                 ENDIF
1641: 
1642:                 SELECT cursor_4c_GradeOperacoes
1643:             ENDSCAN
1644: 
1645:             IF loc_nRegistrosGravados > 0
1646:                 MsgInfo("Registro salvo com sucesso!", "Confirmar")
1647:                 THIS.this_cModoAtual = "LISTA"
1648:                 THIS.AlternarPagina(1)
1649:                 loc_lResultado = .T.
1650:             ENDIF

*-- Linhas 1658 a 2088:
1658:     *===========================================================================
1659:     * BtnCancelarClick - Cancela edicao e volta para a Lista
1660:     *===========================================================================
1661:     PROCEDURE BtnCancelarClick()
1662:         TRY
1663:             THIS.this_cModoAtual = "LISTA"
1664:             THIS.AlternarPagina(1)
1665:         CATCH TO loc_oErro
1666:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnCancelarClick")
1667:         ENDTRY
1668:     ENDPROC
1669: 
1670:     *===========================================================================
1671:     * BtnBuscarClick - Lookup em SigCdDpt para localizar departamento na lista
1672:     *===========================================================================
1673:     PROCEDURE BtnBuscarClick()
1674:         LOCAL loc_oBusca, loc_cFiltro, loc_oGrid
1675: 
1676:         TRY
1677:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1678:                 "SigCdDpt", "cursor_4c_BuscaDpt", "Codigos", "", "Buscar Departamento")
1679: 
1680:             IF VARTYPE(loc_oBusca) = "O"
1681:                 loc_oBusca.mAddColuna("Codigos",    "", "C" + CHR(243) + "digo")
1682:                 loc_oBusca.mAddColuna("Descricaos", "", "Descri" + CHR(231) + CHR(227) + "o")
1683:                 loc_oBusca.Show()
1684: 
1685:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDpt")
1686:                     SELECT cursor_4c_BuscaDpt
1687:                     loc_cFiltro = ALLTRIM(cursor_4c_BuscaDpt.Codigos)
1688:                     loc_oGrid   = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1689:                     IF USED("cursor_4c_Dados")
1690:                         SELECT cursor_4c_Dados
1691:                         LOCATE FOR ALLTRIM(codigos) = loc_cFiltro
1692:                         loc_oGrid.Refresh()
1693:                     ENDIF
1694:                 ENDIF
1695: 
1696:                 loc_oBusca.Release()
1697:             ENDIF
1698: 
1699:             IF USED("cursor_4c_BuscaDpt")
1700:                 USE IN cursor_4c_BuscaDpt
1701:             ENDIF
1702:         CATCH TO loc_oErro
1703:             IF VARTYPE(loc_oBusca) = "O"
1704:                 loc_oBusca.Release()
1705:             ENDIF
1706:             IF USED("cursor_4c_BuscaDpt")
1707:                 USE IN cursor_4c_BuscaDpt
1708:             ENDIF
1709:             MsgErro(loc_oErro.Message, "FormSigAtAop.BtnBuscarClick")
1710:         ENDTRY
1711:     ENDPROC
1712: 
1713:     *===========================================================================
1714:     * BtnEncerrarClick - Fecha o formulario
1715:     *===========================================================================
1716:     PROCEDURE BtnEncerrarClick()
1717:         THIS.Release()
1718:     ENDPROC
1719: 
1720:     *===========================================================================
1721:     * AjustarBotoesPorModo - Habilita/desabilita botoes CRUD da Lista conforme
1722:     * haja ou nao registro selecionado. PUBLIC: o harness de teste automatico
1723:     * chama este metodo direto de fora da classe (regra #3).
1724:     *===========================================================================
1725:     PROCEDURE AjustarBotoesPorModo()
1726:         LOCAL loc_oBotoes, loc_lTemSelecao
1727:         loc_oBotoes     = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
1728:         loc_lTemSelecao = USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados") AND RECCOUNT("cursor_4c_Dados") > 0
1729: 
1730:         TRY
1731:             WITH loc_oBotoes
1732:                 .cmd_4c_Incluir.Enabled    = .T.
1733:                 .cmd_4c_Visualizar.Enabled = loc_lTemSelecao
1734:                 .cmd_4c_Alterar.Enabled    = loc_lTemSelecao
1735:                 .cmd_4c_Excluir.Enabled    = loc_lTemSelecao
1736:                 .cmd_4c_Buscar.Enabled     = .T.
1737:             ENDWITH
1738:         CATCH TO loc_oErro
1739:             MsgErro(loc_oErro.Message, "FormSigAtAop.AjustarBotoesPorModo")
1740:         ENDTRY
1741:     ENDPROC
1742: 
1743:     *===========================================================================
1744:     * HabilitarCampos - Habilita/desabilita os campos editaveis da Page2
1745:     * Departamento (txt_4c_CodDp): editavel SOMENTE em INCLUIR (legado:
1746:     * GetCodDp.When = "pcEscolha='PROCURAR'" - uma vez fixado o departamento,
1747:     * fica travado em ALTERAR/VISUALIZAR porque a grade de operacoes abaixo
1748:     * pertence a ele). Campos de descricao permanecem SEMPRE ReadOnly
1749:     * (preenchidos via lookup, nunca digitados).
1750:     *===========================================================================
1751:     PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
1752:         LOCAL loc_oPg2
1753:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1754: 
1755:         TRY
1756:             loc_oPg2.txt_4c_CodDp.ReadOnly = !(par_lHabilitar AND THIS.this_cModoAtual == "INCLUIR")
1757:             loc_oPg2.txt_4c_DesDp.ReadOnly = .T.
1758: 
1759:             loc_oPg2.txt_4c__CodServ.ReadOnly  = !par_lHabilitar
1760:             loc_oPg2.txt_4c__DescServ.ReadOnly = .T.
1761:             loc_oPg2.txt_4c__ISS.ReadOnly      = !par_lHabilitar
1762:             loc_oPg2.txt_4c__CondPag.ReadOnly  = !par_lHabilitar
1763:             loc_oPg2.txt_4c__VlServ.ReadOnly   = !par_lHabilitar
1764: 
1765:             loc_oPg2.obj_4c_Optiongroup1.Enabled = par_lHabilitar
1766:             loc_oPg2.obj_4c_Optiongroup2.Enabled = par_lHabilitar
1767: 
1768:             loc_oPg2.grd_4c_Dados.ReadOnly        = !par_lHabilitar
1769:             loc_oPg2.obj_4c_Commandgroup1.Enabled = par_lHabilitar
1770: 
1771:             loc_oPg2.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = par_lHabilitar
1772:         CATCH TO loc_oErro
1773:             MsgErro(loc_oErro.Message, "FormSigAtAop.HabilitarCampos")
1774:         ENDTRY
1775:     ENDPROC
1776: 
1777:     *===========================================================================
1778:     * LimparCampos - Limpa os campos da Page2 e zera a grade de operacoes
1779:     *===========================================================================
1780:     PROTECTED PROCEDURE LimparCampos()
1781:         LOCAL loc_oPg2
1782:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1783: 
1784:         TRY
1785:             loc_oPg2.txt_4c_CodDp.Value     = ""
1786:             loc_oPg2.txt_4c_DesDp.Value     = ""
1787:             loc_oPg2.txt_4c__CodServ.Value  = ""
1788:             loc_oPg2.txt_4c__DescServ.Value = ""
1789:             loc_oPg2.txt_4c__ISS.Value      = 0
1790:             loc_oPg2.txt_4c__CondPag.Value  = ""
1791:             loc_oPg2.txt_4c__VlServ.Value   = 0
1792:             loc_oPg2.obj_4c_Optiongroup1.Value = 1
1793:             loc_oPg2.obj_4c_Optiongroup2.Value = 1
1794: 
1795:             IF !USED("cursor_4c_GradeOperacoes")
1796:                 SET NULL ON
1797:                 CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
1798:                 SET NULL OFF
1799:             ELSE
1800:                 SELECT cursor_4c_GradeOperacoes
1801:                 ZAP
1802:             ENDIF
1803: 
1804:             loc_oPg2.grd_4c_Dados.Refresh()
1805:         CATCH TO loc_oErro
1806:             MsgErro(loc_oErro.Message, "FormSigAtAop.LimparCampos")
1807:         ENDTRY
1808:     ENDPROC
1809: 
1810:     *===========================================================================
1811:     * FormParaBO - Transfere Form -> BO os campos COMPARTILHADOS por todas as
1812:     * linhas da grade (Departamento + Servico/ISS/Cond.Pagto/Valor + opcoes de
1813:     * Baixa/Pagamento). Chamado 1x por BtnSalvarClick ANTES do SCAN da grade;
1814:     * os campos POR LINHA (this_cDopes/this_nGerOpers/this_nGerOpServs) sao
1815:     * atribuidos dentro do loop, pois variam a cada operacao da grade.
1816:     *===========================================================================
1817:     PROTECTED PROCEDURE FormParaBO()
1818:         LOCAL loc_oPg2, loc_oBO
1819:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1820:         loc_oBO  = THIS.this_oBusinessObject
1821: 
1822:         TRY
1823:             loc_oBO.this_cCodigo   = ALLTRIM(loc_oPg2.txt_4c_CodDp.Value)
1824:             loc_oBO.this_cCodServs = ALLTRIM(loc_oPg2.txt_4c__CodServ.Value)
1825:             loc_oBO.this_cFPags    = ALLTRIM(loc_oPg2.txt_4c__CondPag.Value)
1826:             loc_oBO.this_nAliIss   = loc_oPg2.txt_4c__ISS.Value
1827:             loc_oBO.this_nVlServs  = loc_oPg2.txt_4c__VlServ.Value
1828:             loc_oBO.this_nOptBxas  = loc_oPg2.obj_4c_Optiongroup1.Value
1829:             loc_oBO.this_nOptPagos = loc_oPg2.obj_4c_Optiongroup2.Value
1830:         CATCH TO loc_oErro
1831:             MsgErro(loc_oErro.Message, "FormSigAtAop.FormParaBO")
1832:         ENDTRY
1833:     ENDPROC
1834: 
1835:     *===========================================================================
1836:     * BOParaForm - Transfere BO -> Form (chamado apos CarregarPorCodigo)
1837:     *===========================================================================
1838:     PROTECTED PROCEDURE BOParaForm()
1839:         LOCAL loc_oPg2, loc_oBO
1840:         loc_oPg2 = THIS.pgf_4c_Paginas.Page2
1841:         loc_oBO  = THIS.this_oBusinessObject
1842: 
1843:         TRY
1844:             loc_oPg2.txt_4c_CodDp.Value = loc_oBO.this_cCodigo
1845:             loc_oPg2.txt_4c_DesDp.Value = THIS.ObterDescricaoDepartamento(loc_oBO.this_cCodigo)
1846: 
1847:             loc_oPg2.txt_4c__CodServ.Value  = loc_oBO.this_cCodServs
1848:             loc_oPg2.txt_4c__DescServ.Value = THIS.ObterDescricaoServico(loc_oBO.this_cCodServs)
1849: 
1850:             loc_oPg2.txt_4c__ISS.Value     = loc_oBO.this_nAliIss
1851:             loc_oPg2.txt_4c__CondPag.Value = loc_oBO.this_cFPags
1852:             loc_oPg2.txt_4c__VlServ.Value  = loc_oBO.this_nVlServs
1853: 
1854:             loc_oPg2.obj_4c_Optiongroup1.Value = IIF(INLIST(loc_oBO.this_nOptBxas, 1, 2, 3), loc_oBO.this_nOptBxas, 1)
1855:             loc_oPg2.obj_4c_Optiongroup2.Value = IIF(INLIST(loc_oBO.this_nOptPagos, 1, 2, 3), loc_oBO.this_nOptPagos, 1)
1856:         CATCH TO loc_oErro
1857:             MsgErro(loc_oErro.Message, "FormSigAtAop.BOParaForm")
1858:         ENDTRY
1859:     ENDPROC
1860: 
1861:     *===========================================================================
1862:     * ObterDescricaoDepartamento - Le descricaos de SigCdDpt pelo codigo
1863:     * (consulta direta, sem abrir picker - usado por BOParaForm)
1864:     *===========================================================================
1865:     PROTECTED PROCEDURE ObterDescricaoDepartamento(par_cCodigo)
1866:         LOCAL loc_cSQL, loc_nResultado, loc_cDescricao
1867:         loc_cDescricao = ""
1868: 
1869:         IF EMPTY(par_cCodigo)
1870:             RETURN loc_cDescricao
1871:         ENDIF
1872: 
1873:         TRY
1874:             IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
1875:                 IF USED("cursor_4c_DescDpt")
1876:                     USE IN cursor_4c_DescDpt
1877:                 ENDIF
1878: 
1879:                 loc_cSQL = "SELECT descricaos FROM SigCdDpt WHERE codigos = " + EscaparSQL(par_cCodigo)
1880:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescDpt")
1881: 
1882:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescDpt") AND RECCOUNT("cursor_4c_DescDpt") > 0
1883:                     loc_cDescricao = ALLTRIM(cursor_4c_DescDpt.descricaos)
1884:                 ENDIF
1885: 
1886:                 IF USED("cursor_4c_DescDpt")
1887:                     USE IN cursor_4c_DescDpt
1888:                 ENDIF
1889:             ENDIF
1890:         CATCH TO loException
1891:             MsgErro("Erro em FormSigAtAop.ObterDescricaoDepartamento: " + loException.Message, "Erro")
1892:         ENDTRY
1893: 
1894:         RETURN loc_cDescricao
1895:     ENDPROC
1896: 
1897:     *===========================================================================
1898:     * ObterDescricaoServico - Le Dpros de cursor_4c_Servicos (local) pelo Cpros
1899:     * (consulta direta via SEEK - usado por BOParaForm)
1900:     *===========================================================================
1901:     PROTECTED PROCEDURE ObterDescricaoServico(par_cCodigo)
1902:         LOCAL loc_cDescricao
1903:         loc_cDescricao = ""
1904: 
1905:         IF EMPTY(par_cCodigo)
1906:             RETURN loc_cDescricao
1907:         ENDIF
1908: 
1909:         TRY
1910:             IF !USED("cursor_4c_Servicos")
1911:                 THIS.CarregarCursorServicos()
1912:             ENDIF
1913: 
1914:             IF USED("cursor_4c_Servicos") AND SEEK(par_cCodigo, "cursor_4c_Servicos", "Cpros")
1915:                 loc_cDescricao = ALLTRIM(cursor_4c_Servicos.Dpros)
1916:             ENDIF
1917:         CATCH TO loException
1918:             MsgErro("Erro em FormSigAtAop.ObterDescricaoServico: " + loException.Message, "Erro")
1919:         ENDTRY
1920: 
1921:         RETURN loc_cDescricao
1922:     ENDPROC
1923: 
1924:     *===========================================================================
1925:     * CarregarGradeOperacoesPorDepartamento - Popula cursor_4c_GradeOperacoes
1926:     * com TODAS as operacoes (dopes/geropers/geropservs) de SigCdSOp para o
1927:     * departamento informado. Cursor temporario + ZAP + APPEND (regra #34/48 -
1928:     * preserva as colunas ja configuradas no grd_4c_Dados).
1929:     *===========================================================================
1930:     PROTECTED PROCEDURE CarregarGradeOperacoesPorDepartamento(par_cCodigo)
1931:         LOCAL loc_cSQL, loc_nResultado
1932: 
1933:         TRY
1934:             IF !USED("cursor_4c_GradeOperacoes")
1935:                 SET NULL ON
1936:                 CREATE CURSOR cursor_4c_GradeOperacoes (dopes C(20), geropers N(1,0), geropservs N(1,0))
1937:                 SET NULL OFF
1938:             ENDIF
1939: 
1940:             SELECT cursor_4c_GradeOperacoes
1941:             ZAP
1942: 
1943:             IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0 AND !EMPTY(par_cCodigo)
1944:                 IF USED("cursor_4c_GradeOperacoesTemp")
1945:                     USE IN cursor_4c_GradeOperacoesTemp
1946:                 ENDIF
1947: 
1948:                 loc_cSQL = "SELECT dopes, geropers, geropservs FROM SigCdSOp" + ;
1949:                     " WHERE codigos = " + EscaparSQL(par_cCodigo) + " ORDER BY dopes"
1950: 
1951:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_GradeOperacoesTemp")
1952: 
1953:                 IF loc_nResultado >= 0 AND USED("cursor_4c_GradeOperacoesTemp")
1954:                     SELECT cursor_4c_GradeOperacoes
1955:                     APPEND FROM DBF("cursor_4c_GradeOperacoesTemp")
1956:                     USE IN cursor_4c_GradeOperacoesTemp
1957:                 ENDIF
1958:             ENDIF
1959: 
1960:             GO TOP IN cursor_4c_GradeOperacoes
1961: 
1962:             IF PEMSTATUS(THIS.pgf_4c_Paginas.Page2, "grd_4c_Dados", 5)
1963:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Dados.Refresh()
1964:             ENDIF
1965:         CATCH TO loException
1966:             MostrarErro("Erro ao carregar grade de opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + ;
1967:                 loException.Message, "FormSigAtAop.CarregarGradeOperacoesPorDepartamento")
1968:         ENDTRY
1969:     ENDPROC
1970: 
1971:     *===========================================================================
1972:     * ObterCidChavesSelecionado - Le cidchaves do registro corrente da Lista
1973:     *===========================================================================
1974:     PROTECTED PROCEDURE ObterCidChavesSelecionado()
1975:         LOCAL loc_cIdChaves
1976:         loc_cIdChaves = ""
1977: 
1978:         IF USED("cursor_4c_Dados")
1979:             SELECT cursor_4c_Dados
1980:             IF RECCOUNT() > 0 AND !EOF()
1981:                 loc_cIdChaves = ALLTRIM(cidchaves)
1982:             ENDIF
1983:         ENDIF
1984: 
1985:         RETURN loc_cIdChaves
1986:     ENDPROC
1987: 
1988:     *===========================================================================
1989:     * ObterIdChavesExistente - Verifica se ja existe SigCdSOp para o par
1990:     * codigos+dopes informado (usado por BtnSalvarClick p/ decidir INSERT x UPDATE)
1991:     *===========================================================================
1992:     PROTECTED PROCEDURE ObterIdChavesExistente(par_cCodigo, par_cDopes)
1993:         LOCAL loc_cSQL, loc_nResultado, loc_cIdChaves
1994:         loc_cIdChaves = ""
1995: 
1996:         TRY
1997:             IF TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
1998:                 IF USED("cursor_4c_VerificaExistente")
1999:                     USE IN cursor_4c_VerificaExistente
2000:                 ENDIF
2001: 
2002:                 loc_cSQL = "SELECT cidchaves FROM SigCdSOp WHERE codigos = " + EscaparSQL(par_cCodigo) + ;
2003:                     " AND dopes = " + EscaparSQL(par_cDopes)
2004: 
2005:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_VerificaExistente")
2006: 
2007:                 IF loc_nResultado >= 0 AND USED("cursor_4c_VerificaExistente") AND RECCOUNT("cursor_4c_VerificaExistente") > 0
2008:                     loc_cIdChaves = ALLTRIM(cursor_4c_VerificaExistente.cidchaves)
2009:                 ENDIF
2010: 
2011:                 IF USED("cursor_4c_VerificaExistente")
2012:                     USE IN cursor_4c_VerificaExistente
2013:                 ENDIF
2014:             ENDIF
2015:         CATCH TO loException
2016:             MsgErro("Erro em FormSigAtAop.ObterIdChavesExistente: " + loException.Message, "Erro")
2017:         ENDTRY
2018: 
2019:         RETURN loc_cIdChaves
2020:     ENDPROC
2021: 
2022:     *===========================================================================
2023:     * FormatarGridLista - Formata visual do grid de lista (FontName/FontSize)
2024:     *===========================================================================
2025:     PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
2026:         TRY
2027:             WITH par_oGrid
2028:                 .FontName = "Tahoma"
2029:                 .FontSize = 8
2030:             ENDWITH
2031:         CATCH TO loException
2032:             MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
2033:                 "FormSigAtAop.FormatarGridLista")
2034:         ENDTRY
2035:     ENDPROC
2036: 
2037:     *===========================================================================
2038:     * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
2039:     * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
2040:     *===========================================================================
2041:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
2042:         LOCAL loc_nI, loc_oObjeto, loc_nP
2043: 
2044:         FOR loc_nI = 1 TO par_oContainer.ControlCount
2045:             loc_oObjeto = par_oContainer.Controls(loc_nI)
2046: 
2047:             IF VARTYPE(loc_oObjeto) = "O"
2048:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
2049:                     loc_oObjeto.Visible = .T.
2050:                 ENDIF
2051: 
2052:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
2053:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
2054:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
2055:                     ENDFOR
2056:                 ENDIF
2057: 
2058:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
2059:                     THIS.TornarControlesVisiveis(loc_oObjeto)
2060:                 ENDIF
2061:             ENDIF
2062:         ENDFOR
2063:     ENDPROC
2064: 
2065:     *===========================================================================
2066:     * Destroy - Libera recursos ao fechar o formulario
2067:     *===========================================================================
2068:     PROCEDURE Destroy()
2069:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
2070:             THIS.this_oBusinessObject = .NULL.
2071:         ENDIF
2072: 
2073:         IF USED("cursor_4c_Dados")
2074:             USE IN cursor_4c_Dados
2075:         ENDIF
2076: 
2077:         IF USED("cursor_4c_GradeOperacoes")
2078:             USE IN cursor_4c_GradeOperacoes
2079:         ENDIF
2080: 
2081:         IF USED("cursor_4c_Servicos")
2082:             USE IN cursor_4c_Servicos
2083:         ENDIF
2084: 
2085:         DODEFAULT()
2086:     ENDPROC
2087: 
2088: ENDDEFINE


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

