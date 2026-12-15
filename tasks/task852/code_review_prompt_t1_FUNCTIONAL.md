# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (2)
- [METODO-INEXISTENTE] Metodo 'THIS.KeyPress()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [GRID-HEADER] Header Caption 'Descrição' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Localização, Código, . Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.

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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcNv3.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1095 linhas total):

*-- Linhas 24 a 149:
24:     *===========================================================================
25:     * Init - Inicializa o formulario
26:     * REGRA CRITICA: Apenas RETURN DODEFAULT()
27:     * FormBase.Init() ja chama InicializarForm() - NAO duplicar a chamada!
28:     *===========================================================================
29:     PROCEDURE Init()
30:         RETURN DODEFAULT()
31:     ENDPROC
32: 
33:     *===========================================================================
34:     * InicializarForm - Configura estrutura completa
35:     * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
36:     *===========================================================================
37:     PROTECTED PROCEDURE InicializarForm()
38:         LOCAL loc_lSucesso
39:         loc_lSucesso = .F.
40: 
41:         TRY
42:             THIS.this_oBusinessObject = CREATEOBJECT("SigLcNv3BO")
43: 
44:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
45:                 MostrarErro("Erro ao criar SigLcNv3BO" + CHR(13) + ;
46:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
47:                     "FormSigLcNv3.InicializarForm")
48:             ELSE
49:                 THIS.ConfigurarPageFrame()
50:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
51:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
52:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
53:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
54:                 THIS.pgf_4c_Paginas.Visible   = .T.
55:                 THIS.pgf_4c_Paginas.ActivePage = 1
56:                 THIS.this_cModoAtual = "LISTA"
57: 
58:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
59:                     THIS.CarregarLista()
60:                 ENDIF
61: 
62:                 loc_lSucesso = .T.
63:             ENDIF
64: 
65:         CATCH TO loException
66:             MostrarErro("Erro ao inicializar FormSigLcNv3:" + CHR(13) + ;
67:                 loException.Message + CHR(13) + ;
68:                 "Linha: " + TRANSFORM(loException.LineNo), ;
69:                 "FormSigLcNv3.InicializarForm")
70:         ENDTRY
71: 
72:         RETURN loc_lSucesso
73:     ENDPROC
74: 
75:     *===========================================================================
76:     * ConfigurarPageFrame - Cria PageFrame com Page1 (Lista) e Page2 (Dados)
77:     * Top=-29 para esconder abas; controles compensam +29 no Top
78:     *===========================================================================
79:     PROTECTED PROCEDURE ConfigurarPageFrame()
80:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
81: 
82:         WITH THIS.pgf_4c_Paginas
83:             .PageCount = 2
84:             .Top       = -29
85:             .Left      = 0
86:             .Width     = THIS.Width
87:             .Height    = THIS.Height + 29
88:             .Tabs      = .F.
89:             .Visible   = .T.
90: 
91:             .Page1.Caption   = "Lista"
92:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
93:             .Page1.BackColor = RGB(255, 255, 255)
94: 
95:             .Page2.Caption   = "Dados"
96:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
97:             .Page2.BackColor = RGB(255, 255, 255)
98:         ENDWITH
99: 
100:         THIS.ConfigurarPaginaLista()
101:         THIS.ConfigurarPaginaDados()
102:     ENDPROC
103: 
104:     *===========================================================================
105:     * ConfigurarPaginaLista - Page1 (Lista): faixa de cabecalho + Grid de
106:     * niveis de localizacao (cods/descs) + botoes CRUD (Incluir, Visualizar,
107:     * Alterar, Excluir, Buscar) + container de saida (Encerrar).
108:     *===========================================================================
109:     PROTECTED PROCEDURE ConfigurarPaginaLista()
110:         LOCAL loc_oPagina
111:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
112: 
113:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
114: 
115:         *-- Container Cabecalho - PRIMEIRO AddObject da pagina (regra #11)
116:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
117:         WITH loc_oPagina.cnt_4c_Cabecalho
118:             .Top         = 29
119:             .Left        = 0
120:             .Width       = THIS.Width
121:             .Height      = 80
122:             .BackColor   = RGB(100, 100, 100)
123:             .BorderWidth = 0
124:             .Visible     = .T.
125:         ENDWITH
126: 
127:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
128:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
129:             .Caption   = THIS.Caption
130:             .Top       = 15
131:             .Left      = 10
132:             .Width     = 769
133:             .Height    = 40
134:             .FontName  = "Tahoma"
135:             .FontSize  = 16
136:             .FontBold  = .T.
137:             .ForeColor = RGB(0, 0, 0)
138:             .BackStyle = 0
139:             .AutoSize  = .F.
140:             .Visible   = .T.
141:         ENDWITH
142: 
143:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
144:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
145:             .Caption   = THIS.Caption
146:             .Top       = 18
147:             .Left      = 10
148:             .Width     = 769
149:             .Height    = 46

*-- Linhas 191 a 411:
191:             .AutoSize        = .F.
192:             .Visible         = .T.
193:         ENDWITH
194:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
195: 
196:         *-- Botao Visualizar (Left=80)
197:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
198:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
199:             .Caption         = "Visualizar"
200:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
201:             .PicturePosition = 13
202:             .Top             = 5
203:             .Left            = 80
204:             .Width           = 75
205:             .Height          = 75
206:             .FontName        = "Comic Sans MS"
207:             .FontBold        = .T.
208:             .FontItalic      = .T.
209:             .FontSize        = 8
210:             .ForeColor       = RGB(90, 90, 90)
211:             .BackColor       = RGB(255, 255, 255)
212:             .Themes          = .F.
213:             .SpecialEffect   = 0
214:             .MousePointer    = 15
215:             .WordWrap        = .T.
216:             .AutoSize        = .F.
217:             .Visible         = .T.
218:         ENDWITH
219:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
220: 
221:         *-- Botao Alterar (Left=155)
222:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
223:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
224:             .Caption         = "Alterar"
225:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
226:             .PicturePosition = 13
227:             .Top             = 5
228:             .Left            = 155
229:             .Width           = 75
230:             .Height          = 75
231:             .FontName        = "Comic Sans MS"
232:             .FontBold        = .T.
233:             .FontItalic      = .T.
234:             .FontSize        = 8
235:             .ForeColor       = RGB(90, 90, 90)
236:             .BackColor       = RGB(255, 255, 255)
237:             .Themes          = .F.
238:             .SpecialEffect   = 0
239:             .MousePointer    = 15
240:             .WordWrap        = .T.
241:             .AutoSize        = .F.
242:             .Visible         = .T.
243:         ENDWITH
244:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
245: 
246:         *-- Botao Excluir (Left=230)
247:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
248:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
249:             .Caption         = "Excluir"
250:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
251:             .PicturePosition = 13
252:             .Top             = 5
253:             .Left            = 230
254:             .Width           = 75
255:             .Height          = 75
256:             .FontName        = "Comic Sans MS"
257:             .FontBold        = .T.
258:             .FontItalic      = .T.
259:             .FontSize        = 8
260:             .ForeColor       = RGB(90, 90, 90)
261:             .BackColor       = RGB(255, 255, 255)
262:             .Themes          = .F.
263:             .SpecialEffect   = 0
264:             .MousePointer    = 15
265:             .WordWrap        = .T.
266:             .AutoSize        = .F.
267:             .Visible         = .T.
268:         ENDWITH
269:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
270: 
271:         *-- Botao Buscar (Left=305)
272:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
273:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
274:             .Caption         = "Buscar"
275:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
276:             .PicturePosition = 13
277:             .Top             = 5
278:             .Left            = 305
279:             .Width           = 75
280:             .Height          = 75
281:             .FontName        = "Comic Sans MS"
282:             .FontBold        = .T.
283:             .FontItalic      = .T.
284:             .FontSize        = 8
285:             .ForeColor       = RGB(90, 90, 90)
286:             .BackColor       = RGB(255, 255, 255)
287:             .Themes          = .F.
288:             .SpecialEffect   = 0
289:             .MousePointer    = 15
290:             .WordWrap        = .T.
291:             .AutoSize        = .F.
292:             .Visible         = .T.
293:         ENDWITH
294:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
295: 
296:         *-- Container Saida - PADRAO CANONICO (CLAUDE.md regra #10, prevalece sobre o legado)
297:         loc_oPagina.AddObject("cnt_4c_Saida", "Container")
298:         WITH loc_oPagina.cnt_4c_Saida
299:             .Top         = 29
300:             .Left        = 917
301:             .Width       = 90
302:             .Height      = 85
303:             .BackStyle   = 0
304:             .BorderWidth = 0
305:             .Visible     = .T.
306:         ENDWITH
307: 
308:         *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
309:         loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
310:         WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
311:             .Caption         = "Encerrar"
312:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
313:             .PicturePosition = 13
314:             .Top             = 5
315:             .Left            = 5
316:             .Width           = 75
317:             .Height          = 75
318:             .FontName        = "Comic Sans MS"
319:             .FontBold        = .T.
320:             .FontItalic      = .T.
321:             .FontSize        = 8
322:             .ForeColor       = RGB(90, 90, 90)
323:             .BackColor       = RGB(255, 255, 255)
324:             .Themes          = .F.
325:             .SpecialEffect   = 0
326:             .MousePointer    = 15
327:             .WordWrap        = .T.
328:             .AutoSize        = .F.
329:             .Visible         = .T.
330:         ENDWITH
331:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
332: 
333:         *-- Grid de listagem dos niveis de localizacao (cods/descs)
334:         *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
335:         *-- Width=880: nao sobrepoe cnt_4c_Saida (Left=917), margem de 11px
336:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
337:         *-- ColumnCount FORA do WITH (regra #36: dentro do WITH nao cria colunas imediatamente)
338:         loc_oPagina.grd_4c_Lista.ColumnCount = 2
339:         WITH loc_oPagina.grd_4c_Lista
340:             .Top                = 117
341:             .Left               = 26
342:             .Width              = 880
343:             .Height             = 498
344:             .FontName           = "Verdana"
345:             .FontSize           = 8
346:             .ForeColor          = RGB(90, 90, 90)
347:             .BackColor          = RGB(255, 255, 255)
348:             .GridLineColor      = RGB(238, 238, 238)
349:             .HighlightBackColor = RGB(255, 255, 255)
350:             .HighlightForeColor = RGB(15, 41, 104)
351:             .HighlightStyle     = 2
352:             .DeleteMark         = .F.
353:             .RecordMark         = .F.
354:             .RowHeight          = 16
355:             .ScrollBars         = 2
356:             .GridLines          = 3
357:             .Visible            = .T.
358:         ENDWITH
359:         BINDEVENT(loc_oPagina.grd_4c_Lista, "DblClick", THIS, "BtnVisualizarClick")
360: 
361:         THIS.TornarControlesVisiveis(loc_oPagina)
362:     ENDPROC
363: 
364:     *===========================================================================
365:     * ConfigurarPaginaDados - Page2 (Dados): faixa de cabecalho (identica a
366:     * Page1, regra #11) + container de botoes de acao (Confirmar/Cancelar) +
367:     * campos Codigo/Descricao + grade de niveis de localizacao (marcacao via
368:     * checkbox). Sem lookups (fwbuscaext/sigacess) - comportamento.json
369:     * confirma temLookup=false em todos os metodos deste form.
370:     *===========================================================================
371:     PROTECTED PROCEDURE ConfigurarPaginaDados()
372:         LOCAL loc_oPagina
373:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
374: 
375:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
376: 
377:         *-- Container Cabecalho - identico ao da pagina Lista
378:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
379:         WITH loc_oPagina.cnt_4c_Cabecalho
380:             .Top         = 29
381:             .Left        = 0
382:             .Width       = THIS.Width
383:             .Height      = 80
384:             .BackColor   = RGB(100, 100, 100)
385:             .BorderWidth = 0
386:             .Visible     = .T.
387:         ENDWITH
388: 
389:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
390:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
391:             .Caption   = THIS.Caption
392:             .Top       = 15
393:             .Left      = 10
394:             .Width     = 769
395:             .Height    = 40
396:             .FontName  = "Tahoma"
397:             .FontSize  = 16
398:             .FontBold  = .T.
399:             .ForeColor = RGB(0, 0, 0)
400:             .BackStyle = 0
401:             .AutoSize  = .F.
402:             .Visible   = .T.
403:         ENDWITH
404: 
405:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
406:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
407:             .Caption   = THIS.Caption
408:             .Top       = 18
409:             .Left      = 10
410:             .Width     = 769
411:             .Height    = 46

*-- Linhas 454 a 522:
454:             .AutoSize        = .F.
455:             .Visible         = .T.
456:         ENDWITH
457:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
458: 
459:         *-- Botao Cancelar (Left=80)
460:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
461:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
462:             .Caption         = "Encerrar"
463:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
464:             .PicturePosition = 13
465:             .Top             = 5
466:             .Left            = 80
467:             .Width           = 75
468:             .Height          = 75
469:             .FontName        = "Comic Sans MS"
470:             .FontBold        = .T.
471:             .FontItalic      = .T.
472:             .FontSize        = 8
473:             .ForeColor       = RGB(90, 90, 90)
474:             .BackColor       = RGB(255, 255, 255)
475:             .Themes          = .F.
476:             .SpecialEffect   = 0
477:             .MousePointer    = 15
478:             .WordWrap        = .T.
479:             .AutoSize        = .F.
480:             .Visible         = .T.
481:         ENDWITH
482:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
483: 
484:         *-- Label "Codigo :" (Say1 do legado) - Width calculada para terminar
485:         *-- exatamente no Left do txt_4c_Codigo (397+46=443), regra #23
486:         loc_oPagina.AddObject("lbl_4c_Label1", "Label")
487:         WITH loc_oPagina.lbl_4c_Label1
488:             .Caption   = "C" + CHR(243) + "digo :"
489:             .Top       = 170
490:             .Left      = 397
491:             .Width     = 46
492:             .Height    = 17
493:             .FontName  = "Tahoma"
494:             .FontSize  = 8
495:             .FontBold  = .F.
496:             .ForeColor = RGB(90, 90, 90)
497:             .BackStyle = 0
498:             .Alignment = 0
499:             .AutoSize  = .F.
500:             .Visible   = .T.
501:         ENDWITH
502: 
503:         *-- Campo Codigo (getCods do legado) - cods char(2), PK de SigLcNv3
504:         loc_oPagina.AddObject("txt_4c_Codigo", "TextBox")
505:         WITH loc_oPagina.txt_4c_Codigo
506:             .Top       = 166
507:             .Left      = 443
508:             .Width     = 31
509:             .Height    = 24
510:             .MaxLength = 2
511:             .FontName  = "Tahoma"
512:             .FontSize  = 8
513:             .ForeColor = RGB(90, 90, 90)
514:             .Value     = ""
515:             .Visible   = .T.
516:         ENDWITH
517: 
518:         *-- Label "Descricao :" (Say2 do legado, Top=167/Left=384 +29 compensacao)
519:         *-- Width calculada para terminar no Left do txt_4c_Descricao (regra #23)
520:         loc_oPagina.AddObject("lbl_4c_Label2", "Label")
521:         WITH loc_oPagina.lbl_4c_Label2
522:             .Caption   = "Descri" + CHR(231) + CHR(227) + "o :"

*-- Linhas 599 a 734:
599: 
600:         *-- Click bloqueado (legado: Column3.Check1.Click = NoDefault - so
601:         *-- alterna via teclado); KeyPress/DblClick transcritos do legado
602:         BINDEVENT(loc_oPagina.grd_4c_Nivel.Column3.chk_4c_Check1, "Click", THIS, "ChkNivelClick")
603:         BINDEVENT(loc_oPagina.grd_4c_Nivel.Column3.chk_4c_Check1, "KeyPress", THIS, "ChkNivelKeyPress")
604:         BINDEVENT(loc_oPagina.grd_4c_Nivel.Column3.chk_4c_Check1, "DblClick", THIS, "ChkNivelDblClick")
605: 
606:         THIS.TornarControlesVisiveis(loc_oPagina)
607:     ENDPROC
608: 
609:     *===========================================================================
610:     * CarregarLista - Popula cursor_4c_Dados (CorBO.Buscar) e liga o Grid da
611:     * Page1. ControlSource/Header APOS RecordSource (regras #41/#48: ligar
612:     * antes do cursor existir estoura "Alias is not found" no Init; o
613:     * RecordSource reseta Header/ControlSource atribuidos antes dele).
614:     *===========================================================================
615:     PROCEDURE CarregarLista()
616:         LOCAL loc_lResultado, loc_oGrid
617:         loc_lResultado = .F.
618: 
619:         TRY
620:             IF !THIS.this_oBusinessObject.Buscar("")
621:                 loc_lResultado = .F.
622:             ELSE
623:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
624: 
625:                 loc_oGrid.ColumnCount  = 2
626:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
627: 
628:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.cods"
629:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.descs"
630: 
631:                 loc_oGrid.Column1.Width = 80
632:                 loc_oGrid.Column2.Width = 795
633: 
634:                 loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
635:                 loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
636: 
637:                 THIS.FormatarGridLista(loc_oGrid)
638:                 loc_lResultado = .T.
639:             ENDIF
640: 
641:         CATCH TO loException
642:             MostrarErro("Erro ao carregar lista:" + CHR(13) + loException.Message + CHR(13) + ;
643:                 "Linha: " + TRANSFORM(loException.LineNo), ;
644:                 "FormSigLcNv3.CarregarLista")
645:             loc_lResultado = .F.
646:         ENDTRY
647: 
648:         RETURN loc_lResultado
649:     ENDPROC
650: 
651:     *===========================================================================
652:     * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
653:     * Ao voltar para Page1, recarrega a lista
654:     *===========================================================================
655:     PROCEDURE AlternarPagina(par_nPagina)
656:         LOCAL loc_lResultado
657:         loc_lResultado = .F.
658: 
659:         TRY
660:             IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
661:                 MsgAviso("P" + CHR(225) + "gina inv" + CHR(225) + "lida: " + TRANSFORM(par_nPagina))
662:             ELSE
663:                 THIS.pgf_4c_Paginas.ActivePage = par_nPagina
664: 
665:                 IF par_nPagina = 1
666:                     THIS.this_cModoAtual = "LISTA"
667:                     THIS.CarregarLista()
668:                 ENDIF
669: 
670:                 *-- Regra #40: a chamada mora no FUNIL (nao so nos botoes que
671:                 *-- entram em edicao) - senao os botoes CRUD da Page1 ficam
672:                 *-- desabilitados para sempre depois do primeiro Incluir/Alterar
673:                 THIS.AjustarBotoesPorModo()
674: 
675:                 loc_lResultado = .T.
676:             ENDIF
677: 
678:         CATCH TO loException
679:             MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
680:                 "FormSigLcNv3.AlternarPagina")
681:         ENDTRY
682: 
683:         RETURN loc_lResultado
684:     ENDPROC
685: 
686:     *===========================================================================
687:     * VincularGradeNiveis - Popula cursor_4c_Niveis (BO.CarregarGradeNiveis,
688:     * que ja mescla this_cNivel/XML nas marcas) e liga o Grid de niveis de
689:     * localizacao da Page2. RecordSource/ControlSource/Header SO depois de
690:     * o cursor existir (regra #41) - por isso nao entra em ConfigurarPagina-
691:     * Dados. Chamado por BtnIncluirClick/BtnAlterarClick/BtnVisualizarClick,
692:     * sempre com a Page2 ja ativa.
693:     *===========================================================================
694:     PROCEDURE VincularGradeNiveis()
695:         LOCAL loc_lResultado, loc_oGrid
696:         loc_lResultado = .F.
697: 
698:         TRY
699:             IF !THIS.this_oBusinessObject.CarregarGradeNiveis()
700:                 loc_lResultado = .F.
701:             ELSE
702:                 loc_oGrid = THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel
703: 
704:                 loc_oGrid.ColumnCount  = 3
705:                 loc_oGrid.RecordSource = "cursor_4c_Niveis"
706: 
707:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Niveis.descs"
708:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Niveis.cods"
709:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Niveis.marcas"
710: 
711:                 loc_oGrid.Column1.Width = 190
712:                 loc_oGrid.Column2.Width = 60
713:                 loc_oGrid.Column3.Width = 50
714: 
715:                 loc_oGrid.Column1.Header1.Caption = "Localiza" + CHR(231) + CHR(227) + "o"
716:                 loc_oGrid.Column2.Header1.Caption = "C" + CHR(243) + "digo"
717:                 loc_oGrid.Column3.Header1.Caption = ""
718: 
719:                 *-- Column3.ReadOnly: so marca em INCLUIR/ALTERAR (legado:
720:                 *-- Check1.When = InList(pcEscolha,'INSERIR','ALTERAR'))
721:                 loc_oGrid.Column3.CurrentControl = "chk_4c_Check1"
722:                 loc_oGrid.Column3.Sparse         = .F.
723:                 loc_oGrid.Column3.ReadOnly       = !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
724: 
725:                 loc_oGrid.Refresh()
726:                 loc_lResultado = .T.
727:             ENDIF
728: 
729:         CATCH TO loException
730:             MostrarErro("Erro ao carregar n" + CHR(237) + "veis de localiza" + CHR(231) + CHR(227) + "o:" + ;
731:                 CHR(13) + loException.Message + CHR(13) + ;
732:                 "Linha: " + TRANSFORM(loException.LineNo), ;
733:                 "FormSigLcNv3.VincularGradeNiveis")
734:             loc_lResultado = .F.

*-- Linhas 740 a 1095:
740:     *===========================================================================
741:     * FormatarGridLista - Formata visual do grid de lista (FontName/FontSize)
742:     *===========================================================================
743:     PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
744:         TRY
745:             WITH par_oGrid
746:                 .FontName = "Tahoma"
747:                 .FontSize = 8
748:             ENDWITH
749:         CATCH TO loException
750:             MostrarErro("Erro ao formatar grid:" + CHR(13) + loException.Message, ;
751:                 "FormSigLcNv3.FormatarGridLista")
752:         ENDTRY
753:     ENDPROC
754: 
755:     *===========================================================================
756:     * LimparCampos - Override de FormBase (hook PROTECTED vazio). Limpa os
757:     * campos editaveis da Page2 (Codigo/Descricao). Chamado por
758:     * BtnIncluirClick antes de entrar em modo INCLUIR.
759:     *===========================================================================
760:     PROTECTED PROCEDURE LimparCampos()
761:         LOCAL loc_oPagina
762:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
763: 
764:         loc_oPagina.txt_4c_Codigo.Value    = ""
765:         loc_oPagina.txt_4c_Descricao.Value = ""
766:     ENDPROC
767: 
768:     *===========================================================================
769:     * BOParaForm - Override de FormBase (hook PROTECTED vazio). Transfere
770:     * as propriedades do BO (ja carregadas via CarregarPorCodigo) para os
771:     * campos da Page2. Chamado por BtnAlterarClick/BtnVisualizarClick.
772:     *===========================================================================
773:     PROTECTED PROCEDURE BOParaForm()
774:         LOCAL loc_oPagina
775:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
776: 
777:         loc_oPagina.txt_4c_Codigo.Value    = THIS.this_oBusinessObject.this_cCodigo
778:         loc_oPagina.txt_4c_Descricao.Value = THIS.this_oBusinessObject.this_cDescricao
779:     ENDPROC
780: 
781:     *===========================================================================
782:     * FormParaBO - Override de FormBase (hook PROTECTED vazio). Transfere
783:     * os campos digitados da Page2 para o BO antes de Salvar(). A marcacao
784:     * dos niveis (cursor_4c_Niveis) ja esta no BO.MontarXMLNiveis(), chamada
785:     * internamente por Inserir()/Atualizar() - nao precisa repetir aqui.
786:     *===========================================================================
787:     PROTECTED PROCEDURE FormParaBO()
788:         LOCAL loc_oPagina
789:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
790: 
791:         THIS.this_oBusinessObject.this_cCodigo    = ALLTRIM(loc_oPagina.txt_4c_Codigo.Value)
792:         THIS.this_oBusinessObject.this_cDescricao = ALLTRIM(loc_oPagina.txt_4c_Descricao.Value)
793:     ENDPROC
794: 
795:     *===========================================================================
796:     * HabilitarCampos - Habilita/desabilita os campos editaveis da Page2.
797:     * Transcrito do When de cada campo (SIGLCNV3.SCX):
798:     *   getCods.When  = InList(pcEscolha,'INSERIR','PROCURAR')   (plprocurar=.T.)
799:     *   getDescs.When = generico fwget (plProcurar nao setado)  = InList(pcEscolha,'INSERIR','ALTERAR')
800:     * Em PROCURAR (busca por exemplo, BtnBuscarClick), Codigo fica editavel
801:     * para digitar o valor buscado e Descricao fica desabilitada.
802:     *===========================================================================
803:     PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
804:         LOCAL loc_oPagina
805:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
806: 
807:         loc_oPagina.txt_4c_Codigo.Enabled    = par_lHabilitar AND INLIST(THIS.this_cModoAtual, "INCLUIR", "PROCURAR")
808:         loc_oPagina.txt_4c_Descricao.Enabled = par_lHabilitar AND INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
809:     ENDPROC
810: 
811:     *===========================================================================
812:     * AjustarBotoesPorModo - Habilita/desabilita botoes conforme
813:     * this_cModoAtual. Em modo LISTA os 5 botoes CRUD da Page1 ficam
814:     * habilitados; em INCLUIR/ALTERAR/VISUALIZAR ficam desabilitados (o
815:     * usuario esta na Page2). Na Page2, Confirmar fica desabilitado em
816:     * VISUALIZAR (padrao canonico: Confirmar disabled, Cancelar enabled).
817:     * PUBLIC: harness de TesteAutomatico.prg chama direto de fora (regra #3)
818:     *===========================================================================
819:     PROCEDURE AjustarBotoesPorModo()
820:         LOCAL loc_oBotoesLista, loc_oBotoesAcao, loc_lModoLista
821: 
822:         loc_oBotoesLista = THIS.pgf_4c_Paginas.Page1.cnt_4c_Botoes
823:         loc_oBotoesAcao  = THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao
824:         loc_lModoLista   = (THIS.this_cModoAtual == "LISTA")
825: 
826:         loc_oBotoesLista.cmd_4c_Incluir.Enabled    = loc_lModoLista
827:         loc_oBotoesLista.cmd_4c_Visualizar.Enabled = loc_lModoLista
828:         loc_oBotoesLista.cmd_4c_Alterar.Enabled    = loc_lModoLista
829:         loc_oBotoesLista.cmd_4c_Excluir.Enabled    = loc_lModoLista
830:         loc_oBotoesLista.cmd_4c_Buscar.Enabled     = loc_lModoLista
831: 
832:         *-- Salva.Enabled legado = Not(pcEscolha==CONSULTAR): habilitado em
833:         *-- INCLUIR/ALTERAR/PROCURAR, desabilitado so em VISUALIZAR
834:         loc_oBotoesAcao.cmd_4c_Confirmar.Enabled = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "PROCURAR")
835:         loc_oBotoesAcao.cmd_4c_Cancelar.Enabled  = .T.
836:     ENDPROC
837: 
838:     *===========================================================================
839:     * BtnIncluirClick - Abre Page2 para incluir novo nivel de localizacao
840:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
841:     *===========================================================================
842:     PROCEDURE BtnIncluirClick()
843:         THIS.this_oBusinessObject.NovoRegistro()
844:         THIS.LimparCampos()
845:         THIS.this_cModoAtual = "INCLUIR"
846:         THIS.HabilitarCampos(.T.)
847:         THIS.AjustarBotoesPorModo()
848:         THIS.AlternarPagina(2)
849:         THIS.VincularGradeNiveis()
850:     ENDPROC
851: 
852:     *===========================================================================
853:     * BtnVisualizarClick - Abre Page2 em modo somente leitura
854:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
855:     *===========================================================================
856:     PROCEDURE BtnVisualizarClick()
857:         LOCAL loc_cChave
858:         loc_cChave = ""
859: 
860:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
861:             SELECT cursor_4c_Dados
862:             loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
863:         ENDIF
864: 
865:         IF EMPTY(loc_cChave)
866:             MsgAviso("Selecione um registro para visualizar.")
867:         ELSE
868:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
869:                 THIS.this_cModoAtual = "VISUALIZAR"
870:                 THIS.BOParaForm()
871:                 THIS.HabilitarCampos(.F.)
872:                 THIS.AjustarBotoesPorModo()
873:                 THIS.AlternarPagina(2)
874:                 THIS.VincularGradeNiveis()
875:             ENDIF
876:         ENDIF
877:     ENDPROC
878: 
879:     *===========================================================================
880:     * BtnAlterarClick - Abre Page2 para alterar o registro selecionado
881:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
882:     *===========================================================================
883:     PROCEDURE BtnAlterarClick()
884:         LOCAL loc_cChave
885:         loc_cChave = ""
886: 
887:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
888:             SELECT cursor_4c_Dados
889:             loc_cChave = ALLTRIM(cursor_4c_Dados.cidchaves)
890:         ENDIF
891: 
892:         IF EMPTY(loc_cChave)
893:             MsgAviso("Selecione um registro para alterar.")
894:         ELSE
895:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
896:                 THIS.this_oBusinessObject.EditarRegistro()
897:                 THIS.this_cModoAtual = "ALTERAR"
898:                 THIS.BOParaForm()
899:                 THIS.HabilitarCampos(.T.)
900:                 THIS.AjustarBotoesPorModo()
901:                 THIS.AlternarPagina(2)
902:                 THIS.VincularGradeNiveis()
903:             ENDIF
904:         ENDIF
905:     ENDPROC
906: 
907:     *===========================================================================
908:     * BtnExcluirClick - Exclui o registro selecionado, com confirmacao
909:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
910:     *===========================================================================
911:     PROCEDURE BtnExcluirClick()
912:         LOCAL loc_cChave, loc_cCodigo
913:         loc_cChave  = ""
914:         loc_cCodigo = ""
915: 
916:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
917:             SELECT cursor_4c_Dados
918:             loc_cChave  = ALLTRIM(cursor_4c_Dados.cidchaves)
919:             loc_cCodigo = ALLTRIM(cursor_4c_Dados.cods)
920:         ENDIF
921: 
922:         IF EMPTY(loc_cChave)
923:             MsgAviso("Selecione um registro para excluir.")
924:         ELSE
925:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_cChave)
926:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do n" + CHR(237) + "vel [" + loc_cCodigo + "]?", ;
927:                     "Confirmar Exclus" + CHR(227) + "o")
928:                     IF THIS.this_oBusinessObject.Excluir()
929:                         MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
930:                         THIS.CarregarLista()
931:                     ENDIF
932:                 ENDIF
933:             ENDIF
934:         ENDIF
935:     ENDPROC
936: 
937:     *===========================================================================
938:     * BtnBuscarClick - Busca por exemplo (NAO abre picker - regra do
939:     * migration_guide.md: o dump tem PROCEDURE msv_procurar, entao o Buscar
940:     * poe o form em modo "PROCURAR", limpa a ficha, habilita so o campo
941:     * Codigo (getCods.plprocurar=.T. no legado) e vai para a pagina de
942:     * Dados. Quem executa a consulta eh o Confirmar (BtnSalvarClick),
943:     * transcrevendo Pagina.Lista.Grupo_op.Click (Do Case INSERIR/PROCURAR
944:     * define foco em getCods) e msv_procurar (LocateCursor por Cods).
945:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
946:     *===========================================================================
947:     PROCEDURE BtnBuscarClick()
948:         THIS.this_oBusinessObject.NovoRegistro()
949:         THIS.LimparCampos()
950:         THIS.this_cModoAtual = "PROCURAR"
951:         THIS.HabilitarCampos(.T.)
952:         THIS.AjustarBotoesPorModo()
953:         THIS.AlternarPagina(2)
954:         THIS.VincularGradeNiveis()
955:         THIS.pgf_4c_Paginas.Page2.txt_4c_Codigo.SetFocus()
956:     ENDPROC
957: 
958:     *===========================================================================
959:     * BtnEncerrarClick - Fecha o formulario
960:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
961:     *===========================================================================
962:     PROCEDURE BtnEncerrarClick()
963:         THIS.Release()
964:     ENDPROC
965: 
966:     *===========================================================================
967:     * BtnSalvarClick - Confirma a acao atual (Pagina.Dados). Transcrito de
968:     * Grupo_Salva.Salva.Click (SIGLCNV3.SCX): em modo PROCURAR nao grava -
969:     * localiza o Codigo digitado em cursor_4c_Dados (msv_procurar faz
970:     * LocateCursor por Cods) e volta para a Lista. Em INCLUIR/ALTERAR,
971:     * valida e salva via BO.
972:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
973:     *===========================================================================
974:     PROCEDURE BtnSalvarClick()
975:         LOCAL loc_cCodigo
976: 
977:         IF THIS.this_cModoAtual == "PROCURAR"
978:             loc_cCodigo = ALLTRIM(THIS.pgf_4c_Paginas.Page2.txt_4c_Codigo.Value)
979:             THIS.AlternarPagina(1)
980: 
981:             IF !EMPTY(loc_cCodigo) AND USED("cursor_4c_Dados")
982:                 SELECT cursor_4c_Dados
983:                 LOCATE FOR ALLTRIM(cods) == loc_cCodigo
984:                 THIS.pgf_4c_Paginas.Page1.grd_4c_Lista.Refresh()
985:             ENDIF
986: 
987:             RETURN
988:         ENDIF
989: 
990:         IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
991:             RETURN
992:         ENDIF
993: 
994:         THIS.FormParaBO()
995: 
996:         IF THIS.this_oBusinessObject.Salvar()
997:             MsgInfo("Registro salvo com sucesso!")
998:             THIS.AlternarPagina(1)
999:         ENDIF
1000:     ENDPROC
1001: 
1002:     *===========================================================================
1003:     * BtnCancelarClick - Cancela a edicao e volta para a lista
1004:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1005:     *===========================================================================
1006:     PROCEDURE BtnCancelarClick()
1007:         THIS.AlternarPagina(1)
1008:         THIS.this_cModoAtual = "LISTA"
1009:         THIS.CarregarLista()
1010:     ENDPROC
1011: 
1012:     *===========================================================================
1013:     * ChkNivelClick - Bloqueia alternancia via clique do mouse (legado:
1014:     * Column3.Check1.Click = NoDefault - a marca so alterna via teclado)
1015:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1016:     *===========================================================================
1017:     PROCEDURE ChkNivelClick()
1018:         NODEFAULT
1019:     ENDPROC
1020: 
1021:     *===========================================================================
1022:     * ChkNivelKeyPress - Alterna a marcacao do nivel com Enter(13) ou
1023:     * Espaco(32). Transcrito de Column3.Check1.KeyPress (SIGLCNV3.SCX):
1024:     *   Replace crSigLcNv2.Marcas With IIf(crSigLcNv2.Marcas == 0,1,0)
1025:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1026:     *===========================================================================
1027:     PROCEDURE ChkNivelKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1028:         IF INLIST(par_nKeyCode, 13, 32)
1029:             IF USED("cursor_4c_Niveis")
1030:                 SELECT cursor_4c_Niveis
1031:                 REPLACE Marcas WITH IIF(Marcas == 0, 1, 0)
1032:                 THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel.Refresh()
1033:             ENDIF
1034:             NODEFAULT
1035:         ENDIF
1036:     ENDPROC
1037: 
1038:     *===========================================================================
1039:     * ChkNivelDblClick - Duplo clique equivale a Enter (legado:
1040:     * This.KeyPress(13,0) seguido de NoDefault)
1041:     * PUBLIC: BINDEVENT requer metodo publico (regra #3)
1042:     *===========================================================================
1043:     PROCEDURE ChkNivelDblClick()
1044:         THIS.ChkNivelKeyPress(13, 0)
1045:     ENDPROC
1046: 
1047:     *===========================================================================
1048:     * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
1049:     * (percorre Pages de PageFrame e Controls de Container)
1050:     * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
1051:     *===========================================================================
1052:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
1053:         LOCAL loc_nI, loc_oObjeto, loc_nP
1054: 
1055:         FOR loc_nI = 1 TO par_oContainer.ControlCount
1056:             loc_oObjeto = par_oContainer.Controls(loc_nI)
1057: 
1058:             IF VARTYPE(loc_oObjeto) = "O"
1059:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
1060:                     loc_oObjeto.Visible = .T.
1061:                 ENDIF
1062: 
1063:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
1064:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
1065:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
1066:                     ENDFOR
1067:                 ENDIF
1068: 
1069:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
1070:                     THIS.TornarControlesVisiveis(loc_oObjeto)
1071:                 ENDIF
1072:             ENDIF
1073:         ENDFOR
1074:     ENDPROC
1075: 
1076:     *===========================================================================
1077:     * Destroy - Libera recursos ao fechar o formulario
1078:     *===========================================================================
1079:     PROCEDURE Destroy()
1080:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1081:             THIS.this_oBusinessObject = .NULL.
1082:         ENDIF
1083: 
1084:         IF USED("cursor_4c_Dados")
1085:             USE IN cursor_4c_Dados
1086:         ENDIF
1087: 
1088:         IF USED("cursor_4c_Niveis")
1089:             USE IN cursor_4c_Niveis
1090:         ENDIF
1091: 
1092:         DODEFAULT()
1093:     ENDPROC
1094: 
1095: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigLcNv3BO.prg):
*====================================================================
* SigLcNv3BO.prg
*
* Business Object para Cadastro de Nivel de Localizacao
* Tabela principal: SigLcNv3 (cidchaves PK)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcNv3BO AS BusinessBase

	*-- Propriedades da entidade (SigLcNv3)
	this_cCidchaves   = ""   && cidchaves char(20) - PK (gerado por fUniqueIds)
	this_cCodigo      = ""   && cods char(2)       - Codigo do nivel
	this_cDescricao   = ""   && descs char(20)     - Descricao do nivel
	this_cNivel       = ""   && nivel text         - XML com marcacoes do cursor SigLcNv2 (crSigLcNv2.Marcas)

	*====================================================================
	* Init - Inicializa Business Object
	*====================================================================
	PROCEDURE Init()
		DODEFAULT()
		THIS.this_cTabela     = "SigLcNv3"
		THIS.this_cCampoChave = "cidchaves"
		RETURN .T.
	ENDPROC

	*====================================================================
	* ObterChavePrimaria - Retorna chave primaria para auditoria
	*====================================================================
	PROTECTED PROCEDURE ObterChavePrimaria()
		RETURN ALLTRIM(THIS.this_cCidchaves)
	ENDPROC

	*====================================================================
	* LimparDados - Limpa propriedades da entidade (chamado por
	* NovoRegistro/CancelarEdicao da BusinessBase). Sem este override,
	* this_cCidchaves/this_cNivel de um registro anterior (Alterar/
	* Visualizar) vazam para o proximo Incluir.
	*====================================================================
	PROCEDURE LimparDados()
		DODEFAULT()
		THIS.this_cCidchaves = ""
		THIS.this_cCodigo    = ""
		THIS.this_cDescricao = ""
		THIS.this_cNivel     = ""
	ENDPROC

	*====================================================================
	* CarregarDoCursor - Mapeia campos do cursor crSigLcNv3 para as
	* propriedades do BO
	*====================================================================
	PROCEDURE CarregarDoCursor(par_cAliasCursor)
		LOCAL loc_lResultado
		loc_lResultado = .F.

		IF USED(par_cAliasCursor)
			SELECT (par_cAliasCursor)
			THIS.this_cCidchaves = NVL(cidchaves, "")
			THIS.this_cCodigo    = NVL(cods, "")
			THIS.this_cDescricao = NVL(descs, "")
			THIS.this_cNivel     = NVL(nivel, "")
			loc_lResultado = .T.
		ENDIF

		RETURN loc_lResultado
	ENDPROC

	*====================================================================
	* ValidarDados - Transcrito de Pagina.Dados.Grupo_Salva.Salva.Click
	* (SIGLCNV3.SCX):
	*   1) Codigo obrigatorio ("Codigo Invalido!!!")
	*   2) Descricao obrigatoria ("Descricao Invalida!!!")
	*   3) Em INSERIR, nao pode existir outro registro com o mesmo Codigo
	*      (lcQuery "Select Cods From SigLcNv3 Where Cods = ...")
	*====================================================================
	PROCEDURE ValidarDados()
		LOCAL loc_lValido, loc_cSQL, loc_nResultado
		loc_lValido = .T.

		IF EMPTY(ALLTRIM(THIS.this_cCodigo))
			THIS.this_cMensagemErro = "C" + CHR(243) + "digo Inv" + CHR(225) + "lido!!!"
			loc_lValido = .F.
		ENDIF

		IF loc_lValido AND EMPTY(ALLTRIM(THIS.this_cDescricao))
			THIS.this_cMensagemErro = "Descri" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
			loc_lValido = .F.
		ENDIF

		IF loc_lValido AND THIS.this_lNovoRegistro
			TRY
				loc_cSQL = "SELECT Cods FROM SigLcNv3 WHERE Cods = " + EscaparSQL(ALLTRIM(THIS.this_cCodigo))
				loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Duplicata")

				IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Duplicata") > 0
					THIS.this_cMensagemErro = "C" + CHR(243) + "digo J" + CHR(225) + " Cadastrado!!!"
					loc_lValido = .F.
				ENDIF
			CATCH TO loc_oErro
				THIS.this_cMensagemErro = loc_oErro.Message
				loc_lValido = .F.
			ENDTRY

			IF USED("cursor_4c_Duplicata")
				USE IN cursor_4c_Duplicata
			ENDIF
		ENDIF

		RETURN loc_lValido
	ENDPROC

	*====================================================================
	* MontarXMLNiveis - Serializa cursor_4c_Niveis (grade de marcacao da
	* Page2, montada por CarregarGradeNiveis) para this_cNivel. Transcrito
	* de Pagina.Dados.Grupo_Salva.Salva.Click (SIGLCNV3.SCX):
	*   Replace all PkChaves With lcChaves in CrSigLcNv2
	*   = fCursorToXml('CrSigLcNv2', @lcXML, .f., .f., 0)
	* CURSORTOXML com SCHEMA (nSchemaFlag=1): sem schema, XMLTOCURSOR
	* (fxmltocursor.prg, regra #27) infere tipo pelo conteudo e estraga
	* zero a esquerda / vira Logico - quem grava tem de gravar com schema.
	*====================================================================
	PROTECTED PROCEDURE MontarXMLNiveis()
		LOCAL loc_cXML
		loc_cXML = ""

		IF USED("cursor_4c_Niveis")
			SELECT cursor_4c_Niveis
			REPLACE ALL pkchaves WITH PADR(THIS.this_cCidchaves, 20)
			GO TOP
			CURSORTOXML("cursor_4c_Niveis", "loc_cXML", 1, 512, 1, "SchNiveis")
		ENDIF

		THIS.this_cNivel = loc_cXML
	ENDPROC

	*====================================================================
	* Inserir - INSERT em SigLcNv3. Gera cidchaves via fUniqueIds()
	*====================================================================
	PROTECTED PROCEDURE Inserir()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.this_cCidchaves = fUniqueIds()
			THIS.MontarXMLNiveis()

			loc_cSQL = "INSERT INTO SigLcNv3 (cidchaves, cods, descs, nivel) VALUES (" + ;
				EscaparSQL(THIS.this_cCidchaves)         + ", " + ;
				EscaparSQL(ALLTRIM(THIS.this_cCodigo))   + ", " + ;
				EscaparSQL(ALLTRIM(THIS.this_cDescricao)) + ", " + ;
				EscaparSQL(THIS.this_cNivel)              + ")"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("INSERT")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao inserir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
					CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao inserir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
				CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Atualizar - UPDATE em SigLcNv3 pela chave primaria (cidchaves)
	*====================================================================
	PROTECTED PROCEDURE Atualizar()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.MontarXMLNiveis()

			loc_cSQL = "UPDATE SigLcNv3 SET" + ;
				" cods = "  + EscaparSQL(ALLTRIM(THIS.this_cCodigo))    + "," + ;
				" descs = " + EscaparSQL(ALLTRIM(THIS.this_cDescricao)) + "," + ;
				" nivel = " + EscaparSQL(THIS.this_cNivel) + ;
				" WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("UPDATE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao atualizar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
					CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao atualizar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
				CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* ExecutarExclusao - DELETE em SigLcNv3 pela chave primaria (cidchaves)
	*====================================================================
	PROTECTED PROCEDURE ExecutarExclusao()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "DELETE FROM SigLcNv3 WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))
			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("DELETE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao excluir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
					CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao excluir N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
				CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Buscar - Lista registros no cursor_4c_Dados (grid da Lista).
	* Fiel ao legado (AddCursor), ordenado por Cods (campo de
	* busca/procura - getCods.plprocurar = .T., msv_procurar faz
	* LocateCursor por Cods). Nivel (memo XML) nao entra na lista.
	*====================================================================
	PROCEDURE Buscar(par_cFiltro)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves, cods, descs FROM SigLcNv3"

			IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
				loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
			ENDIF

			loc_cSQL = loc_cSQL + " ORDER BY cods"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
			IF loc_nResultado >= 0
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao buscar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
					CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao buscar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
				CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarPorCodigo - Carrega um registro pela chave primaria
	* (cidchaves). Inclui Nivel (XML das marcas de SigLcNv2) para
	* reconstruir a grade de marcacao no form.
	*====================================================================
	PROCEDURE CarregarPorCodigo(par_cCidchaves)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves, cods, descs, nivel FROM SigLcNv3" + ;
				" WHERE cidchaves = " + EscaparSQL(ALLTRIM(par_cCidchaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
			IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
				loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
				THIS.this_lNovoRegistro = .F.
			ENDIF

			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao carregar N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + ;
				CHR(13) + loc_oErro.Message, "Erro")
			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarGradeNiveis - Monta cursor_4c_Niveis com TODOS os niveis
	* de SigLcNv2 (Marcas=0) e sobrepoe as marcas gravadas em
	* this_cNivel (XML). Transcrito de montagradenivel +
	* Pagina.Lista.Grupo_op.Click (SIGLCNV3.SCX):
	*   Select 0 as Marcas, Cods, Descs, cidchaves, Space(20) as PkChaves
	*       from SigLcNv2
	*   (If Not Empty(Nivel)) fXmlToCursor + Update ... Set Marcas Where Cods
	* Chamado pelo Form ao entrar na Page2 (Incluir/Alterar/Visualizar).
	*====================================================================
	PROCEDURE CarregarGradeNiveis()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cCods, loc_lMarcado
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT CAST(0 AS INT) AS Marcas, cods, descs, cidchaves," + ;
				" CAST(SPACE(20) AS CHAR(20)) AS pkchaves FROM SigLcNv2 ORDER BY cods"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_NiveisSQL")

			IF loc_nResultado >= 0
				*-- Cursor de SQL pass-through nasce SOMENTE-LEITURA: o
				*-- CheckBox da Column3 (Marcas) renderiza mas a celula nunca
				*-- entra em edicao, e o UPDATE das marcas abaixo, o REPLACE
				*-- do toggle (ChkNivelKeyPress) e o REPLACE ALL de pkchaves
				*-- em MontarXMLNiveis estourariam "cursor is read-only".
				*-- Converter para cursor LOCAL READWRITE (a grade eh
				*-- desvinculada pelo Form ANTES desta chamada, senao fechar
				*-- o alias destruiria o chk_4c_Check1 da Column3).
				IF USED("cursor_4c_Niveis")
					USE IN cursor_4c_Niveis
				ENDIF

				SELECT * FROM cursor_4c_NiveisSQL ;
					INTO CURSOR cursor_4c_Niveis READWRITE

				IF USED("cursor_4c_NiveisSQL")
					USE IN cursor_4c_NiveisSQL
				ENDIF

				IF !EMPTY(ALLTRIM(NVL(THIS.this_cNivel, ""))) ;
					AND fXmlToCursor(THIS.this_cNivel, "cursor_4c_NiveisAux", .F.) >= 0 ;
					AND USED("cursor_4c_NiveisAux")

					SELECT cursor_4c_NiveisAux
					SCAN
						loc_cCods = PADR(NVL(cursor_4c_NiveisAux.Cods, ""), 2)

						IF VARTYPE(cursor_4c_NiveisAux.Marcas) = "L"
							loc_lMarcado = cursor_4c_NiveisAux.Marcas
						ELSE
							loc_lMarcado = (NVL(cursor_4c_NiveisAux.Marcas, 0) <> 0)
						ENDIF

						IF loc_lMarcado
							UPDATE cursor_4c_Niveis SET Marcas = 1 WHERE cods = m.loc_cCods
						ENDIF

						SELECT cursor_4c_NiveisAux
					ENDSCAN
				ENDIF

				IF USED("cursor_4c_NiveisAux")
					USE IN cursor_4c_NiveisAux
				ENDIF

				SELECT cursor_4c_Niveis
				GO TOP
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao carregar n" + CHR(237) + "veis:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao carregar n" + CHR(237) + "veis:" + CHR(13) + loc_oErro.Message, "Erro")
			IF USED("cursor_4c_NiveisAux")
				USE IN cursor_4c_NiveisAux
			ENDIF
			IF USED("cursor_4c_NiveisSQL")
				USE IN cursor_4c_NiveisSQL
			ENDIF
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

ENDDEFINE

