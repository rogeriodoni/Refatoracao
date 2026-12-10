# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (1)
- [GRID-HEADER] Header Caption 'Descrição' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Localização, Código, . Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES VISUAIS
- [ALINHAMENTO] Botoes cmd_4c_* com Top diferente no mesmo grupo horizontal
  - Identificar Top mais frequente no grupo, alinhar os desalinhados
- [ALINHAMENTO-CONTAINER] Botoes no mesmo container cnt_4c_* com Top diferente
- [TITULO-NAO-PROPAGADO] Caption do form nao propagado para lbl_4c_Sombra/lbl_4c_Titulo
- [CHECKBOX-TIPO] CheckBox.Value tipo inconsistente (.F. vs 0/1)
- [FONTNAME-ERRADO] FontName 'Comic Sans MS' numa tela cujo dump legado NAO declara essa fonte - trocar por 'Tahoma' SO nas linhas apontadas, nunca "todas as ocorrencias" (Erro178: o legado do SIGCDPRO declara Comic Sans MS nos 8 botoes de navegacao, e a troca em massa virou regressao de PILAR 1)

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos


## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcNv4.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (1241 linhas total):

*-- Linhas 47 a 58:
47:                     "FormSigLcNv4.InicializarForm")
48:             ELSE
49:                 THIS.ConfigurarPageFrame()
50:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
51:                 THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
52:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
53:                 THIS.pgf_4c_Paginas.Page2.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
54:                 THIS.pgf_4c_Paginas.Visible = .T.
55:                 THIS.pgf_4c_Paginas.ActivePage = 1
56:                 THIS.this_cModoAtual = "LISTA"
57: 
58:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI

*-- Linhas 81 a 100:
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

*-- Linhas 115 a 152:
115:         *-- Container Cabecalho (cntSombra no legado) - faixa cinza do topo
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
150:             .FontName  = "Tahoma"
151:             .FontSize  = 16
152:             .FontBold  = .T.

*-- Linhas 160 a 184:
160:         *-- Canonico: Left=542, Top=29 (-1+29 compensacao), Width=390, Height=85
161:         loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
162:         WITH loc_oPagina.cnt_4c_Botoes
163:             .Top         = 29
164:             .Left        = 542
165:             .Width       = 390
166:             .Height      = 85
167:             .BackStyle   = 0
168:             .BorderWidth = 0
169:             .Visible     = .T.
170:         ENDWITH
171: 
172:         *-- Botao Incluir (Left=5)
173:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Incluir", "CommandButton")
174:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir
175:             .Caption         = "Incluir"
176:             .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
177:             .PicturePosition = 13
178:             .Top             = 5
179:             .Left            = 5
180:             .Width           = 75
181:             .Height          = 75
182:             .FontName        = "Comic Sans MS"
183:             .FontBold        = .T.
184:             .FontItalic      = .T.

*-- Linhas 192 a 209:
192:             .AutoSize        = .F.
193:             .Visible         = .T.
194:         ENDWITH
195:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
196: 
197:         *-- Botao Visualizar (Left=80)
198:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
199:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
200:             .Caption         = "Visualizar"
201:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
202:             .PicturePosition = 13
203:             .Top             = 5
204:             .Left            = 80
205:             .Width           = 75
206:             .Height          = 75
207:             .FontName        = "Comic Sans MS"
208:             .FontBold        = .T.
209:             .FontItalic      = .T.

*-- Linhas 217 a 234:
217:             .AutoSize        = .F.
218:             .Visible         = .T.
219:         ENDWITH
220:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
221: 
222:         *-- Botao Alterar (Left=155)
223:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
224:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
225:             .Caption         = "Alterar"
226:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
227:             .PicturePosition = 13
228:             .Top             = 5
229:             .Left            = 155
230:             .Width           = 75
231:             .Height          = 75
232:             .FontName        = "Comic Sans MS"
233:             .FontBold        = .T.
234:             .FontItalic      = .T.

*-- Linhas 242 a 259:
242:             .AutoSize        = .F.
243:             .Visible         = .T.
244:         ENDWITH
245:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
246: 
247:         *-- Botao Excluir (Left=230)
248:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
249:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
250:             .Caption         = "Excluir"
251:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
252:             .PicturePosition = 13
253:             .Top             = 5
254:             .Left            = 230
255:             .Width           = 75
256:             .Height          = 75
257:             .FontName        = "Comic Sans MS"
258:             .FontBold        = .T.
259:             .FontItalic      = .T.

*-- Linhas 267 a 284:
267:             .AutoSize        = .F.
268:             .Visible         = .T.
269:         ENDWITH
270:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
271: 
272:         *-- Botao Buscar (Left=305)
273:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
274:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
275:             .Caption         = "Buscar"
276:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
277:             .PicturePosition = 13
278:             .Top             = 5
279:             .Left            = 305
280:             .Width           = 75
281:             .Height          = 75
282:             .FontName        = "Comic Sans MS"
283:             .FontBold        = .T.
284:             .FontItalic      = .T.

*-- Linhas 292 a 321:
292:             .AutoSize        = .F.
293:             .Visible         = .T.
294:         ENDWITH
295:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
296: 
297:         *-- Container Saida - PADRAO CANONICO (CLAUDE.md regra #10, prevalece sobre o legado)
298:         loc_oPagina.AddObject("cnt_4c_Saida", "Container")
299:         WITH loc_oPagina.cnt_4c_Saida
300:             .Top         = 29
301:             .Left        = 917
302:             .Width       = 90
303:             .Height      = 85
304:             .BackStyle   = 0
305:             .BorderWidth = 0
306:             .Visible     = .T.
307:         ENDWITH
308: 
309:         *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width=75, Height=75
310:         loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
311:         WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
312:             .Caption         = "Encerrar"
313:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
314:             .PicturePosition = 13
315:             .Top             = 5
316:             .Left            = 5
317:             .Width           = 75
318:             .Height          = 75
319:             .FontName        = "Comic Sans MS"
320:             .FontBold        = .T.
321:             .FontItalic      = .T.

*-- Linhas 329 a 347:
329:             .AutoSize        = .F.
330:             .Visible         = .T.
331:         ENDWITH
332:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
333: 
334:         *-- Grid de listagem dos niveis de localizacao (cods/descs)
335:         *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
336:         *-- Width=880: nao sobrepoe cnt_4c_Saida (Left=917), margem de 11px
337:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
338:         *-- ColumnCount FORA do WITH (regra #36: dentro do WITH nao cria colunas imediatamente)
339:         loc_oPagina.grd_4c_Lista.ColumnCount = 2
340:         WITH loc_oPagina.grd_4c_Lista
341:             .Top                = 117
342:             .Left               = 26
343:             .Width              = 880
344:             .Height             = 498
345:             .FontName           = "Verdana"
346:             .FontSize           = 8
347:             .ForeColor          = RGB(90, 90, 90)

*-- Linhas 375 a 411:
375:         *-- Cabecalho cinza (identico ao da pagina Lista) - CLAUDE.md regra #11
376:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
377:         WITH loc_oPagina.cnt_4c_Cabecalho
378:             .Top         = 29
379:             .Left        = 0
380:             .Width       = THIS.Width
381:             .Height      = 80
382:             .BackColor   = RGB(100, 100, 100)
383:             .BorderWidth = 0
384:             .Visible     = .T.
385: 
386:             .AddObject("lbl_4c_Sombra", "Label")
387:             WITH .lbl_4c_Sombra
388:                 .Caption   = THIS.Caption
389:                 .Top       = 15
390:                 .Left      = 10
391:                 .Width     = THIS.Width
392:                 .Height    = 40
393:                 .FontName  = "Tahoma"
394:                 .FontSize  = 16
395:                 .FontBold  = .T.
396:                 .ForeColor = RGB(0, 0, 0)
397:                 .BackStyle = 0
398:                 .AutoSize  = .F.
399:                 .Visible   = .T.
400:             ENDWITH
401: 
402:             .AddObject("lbl_4c_Titulo", "Label")
403:             WITH .lbl_4c_Titulo
404:                 .Caption   = THIS.Caption
405:                 .Top       = 18
406:                 .Left      = 10
407:                 .Width     = THIS.Width
408:                 .Height    = 46
409:                 .FontName  = "Tahoma"
410:                 .FontSize  = 16
411:                 .FontBold  = .T.

*-- Linhas 422 a 447:
422:         *-- criados logo abaixo, ja com o BINDEVENT de Click
423:         loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
424:         WITH loc_oPagina.cnt_4c_BotoesAcao
425:             .Top         = 40
426:             .Left        = 817
427:             .Width       = 160
428:             .Height      = 85
429:             .BackStyle = 1
430:             .BackColor = RGB(255, 255, 255)
431:             .BorderWidth = 0
432:             .Visible     = .T.
433:         ENDWITH
434: 
435:         *-- Botao Confirmar (Left=5)
436:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
437:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
438:             .Caption         = "Confirmar"
439:             .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
440:             .PicturePosition = 13
441:             .Top             = 5
442:             .Left            = 5
443:             .Width           = 75
444:             .Height          = 75
445:             .FontName        = "Comic Sans MS"
446:             .FontBold        = .T.
447:             .FontItalic      = .T.

*-- Linhas 455 a 472:
455:             .AutoSize        = .F.
456:             .Visible         = .T.
457:         ENDWITH
458:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
459: 
460:         *-- Botao Cancelar (Left=80)
461:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
462:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
463:             .Caption         = "Encerrar"
464:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
465:             .PicturePosition = 13
466:             .Top             = 5
467:             .Left            = 80
468:             .Width           = 75
469:             .Height          = 75
470:             .FontName        = "Comic Sans MS"
471:             .FontBold        = .T.
472:             .FontItalic      = .T.

*-- Linhas 480 a 500:
480:             .AutoSize        = .F.
481:             .Visible         = .T.
482:         ENDWITH
483:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
484: 
485:         *----------------------------------------------------------------------
486:         *-- CAMPOS PARTE 1/2 - Say1/getCods (Codigo do Nivel de Localizacao)
487:         *-- Compensacao PageFrame.Top=-29: Top_migrado = Top_legado + 29
488:         *----------------------------------------------------------------------
489: 
490:         *-- Label "Codigo :" (Say1, top 141+29=170, left=397)
491:         loc_oPagina.AddObject("lbl_4c_Codigo", "Label")
492:         WITH loc_oPagina.lbl_4c_Codigo
493:             .Caption   = "C" + CHR(243) + "digo :"
494:             .Top       = 170
495:             .Left      = 397
496:             .Width     = 42
497:             .Height    = 17
498:             .FontName  = "Tahoma"
499:             .FontSize  = 8
500:             .FontBold  = .F.

*-- Linhas 510 a 540:
510:         loc_oPagina.AddObject("txt_4c_Codigo", "TextBox")
511:         WITH loc_oPagina.txt_4c_Codigo
512:             .Value         = ""
513:             .Top           = 166
514:             .Left          = 443
515:             .Width         = 44
516:             .Height        = 24
517:             .MaxLength     = 4
518:             .FontName      = "Tahoma"
519:             .FontSize      = 8
520:             .Format        = "K!"
521:             .SpecialEffect = 1
522:             .Visible       = .T.
523:         ENDWITH
524: 
525:         *----------------------------------------------------------------------
526:         *-- CAMPOS PARTE 2/2 - Say2/getDescs (Descricao do Nivel de Localizacao)
527:         *-- Compensacao PageFrame.Top=-29: Top_migrado = Top_legado + 29
528:         *----------------------------------------------------------------------
529: 
530:         *-- Label "Descricao :" (Say2, top 167+29=196, left=384)
531:         loc_oPagina.AddObject("lbl_4c_Descricao", "Label")
532:         WITH loc_oPagina.lbl_4c_Descricao
533:             .Caption   = "Descri" + CHR(231) + CHR(227) + "o :"
534:             .Top       = 196
535:             .Left      = 384
536:             .Width     = 59
537:             .Height    = 17
538:             .FontName  = "Tahoma"
539:             .FontSize  = 8
540:             .FontBold  = .F.

*-- Linhas 548 a 557:
548:         loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
549:         WITH loc_oPagina.txt_4c_Descricao
550:             .Value         = ""
551:             .Top           = 192
552:             .Left          = 443
553:             .Width         = 179
554:             .Height        = 24
555:             .MaxLength     = 20
556:             .FontName      = "Tahoma"
557:             .FontSize      = 8

*-- Linhas 566 a 584:
566:         ENDWITH
567: 
568:         *-- Grid de niveis de localizacao (grdNivel do legado) - marcacao via
569:         *-- checkbox das linhas de SigLcNv3. Posicao transcrita do SCX
570:         *-- (Top=190/Left=357 +29 compensacao). RecordSource/ControlSource
571:         *-- NAO sao ligados aqui (regra #41: o cursor_4c_Niveis so existe
572:         *-- apos BO.CarregarGradeNiveis, chamado por THIS.VincularGradeNiveis()
573:         *-- ao entrar em Incluir/Alterar/Visualizar) - aqui so a estrutura
574:         *-- estatica das colunas.
575:         loc_oPagina.AddObject("grd_4c_Nivel", "Grid")
576:         loc_oPagina.grd_4c_Nivel.ColumnCount = 3
577:         WITH loc_oPagina.grd_4c_Nivel
578:             .Top                = 219
579:             .Left               = 357
580:             .Width              = 320
581:             .Height             = 387
582:             .FontName           = "Verdana"
583:             .FontSize           = 8
584:             .ForeColor          = RGB(90, 90, 90)

*-- Linhas 600 a 612:
600:         loc_oPagina.grd_4c_Nivel.Column1.ReadOnly = .T.
601:         loc_oPagina.grd_4c_Nivel.Column2.ReadOnly = .T.
602: 
603:         *-- Column3 (Marcas) - checkbox de marcacao (regra #18: AddObject +
604:         *-- CurrentControl + Sparse=.F. + ReadOnly=.F. DEPOIS do Grid.ReadOnly).
605:         *-- A criacao, as propriedades e os 4 BINDEVENT ficam no instalador
606:         *-- IDEMPOTENTE, que VincularGradeNiveis re-chama a cada revinculo.
607:         THIS.GarantirCheckBoxNivel()
608:         loc_oPagina.grd_4c_Nivel.Column3.ReadOnly = .F.
609: 
610:         THIS.TornarControlesVisiveis(loc_oPagina)
611:     ENDPROC
612: 

*-- Linhas 663 a 672:
663:                 loc_oGrid.Column1.Width = 80
664:                 loc_oGrid.Column2.Width = 795
665: 
666:                 loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
667:                 loc_oGrid.Column2.Header1.Caption = "Descri" + CHR(231) + CHR(227) + "o"
668: 
669:                 THIS.FormatarGridLista(loc_oGrid)
670:                 loc_lResultado = .T.
671:             ENDIF
672: 

*-- Linhas 720 a 728:
720:             *-- Text1 com 0/1 cru, sem como marcar linha nenhuma - sem erro e
721:             *-- sem log. Medido tambem que RecordSource = "" NAO arrasa nada
722:             *-- (ColumnCount=3, objeto vivo), por isso desvincular aqui eh
723:             *-- seguro; o GarantirCheckBoxNivel abaixo repoe a celula.
724:             loc_oGrid.RecordSource = ""
725: 
726:             IF !THIS.this_oBusinessObject.CarregarGradeNiveis()
727:                 loc_lResultado = .F.
728:             ELSE

*-- Linhas 737 a 752:
737:                 loc_oGrid.Column2.Width = 60
738:                 loc_oGrid.Column3.Width = 50
739: 
740:                 loc_oGrid.Column1.Header1.Caption = "Localiza" + CHR(231) + CHR(227) + "o"
741:                 loc_oGrid.Column2.Header1.Caption = "C" + CHR(243) + "digo"
742:                 loc_oGrid.Column3.Header1.Caption = ""
743: 
744:                 *-- Repoe a celula da Column3 (CurrentControl/Sparse) e, se o
745:                 *-- USE IN do BO tiver levado o objeto, recria o checkbox com
746:                 *-- os 4 BINDEVENT do legado.
747:                 THIS.GarantirCheckBoxNivel()
748: 
749:                 *-- Column3.ReadOnly: so marca em INCLUIR/ALTERAR (legado:
750:                 *-- Check1.When = InList(pcEscolha,'INSERIR','ALTERAR'))
751:                 loc_oGrid.Column3.ReadOnly = !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
752: 

*-- Linhas 766 a 810:
766:     ENDPROC
767: 
768:     *===========================================================================
769:     * GarantirCheckBoxNivel - Instalador IDEMPOTENTE do CheckBox de marcacao
770:     * da Column3 da grade de niveis (legado: grdNivel.Column3.Check1).
771:     * Chamado em DOIS pontos: na criacao (ConfigurarPaginaDados) e a cada
772:     * revinculo (VincularGradeNiveis) - o BO derruba e recria cursor_4c_Niveis,
773:     * e isso zera o CurrentControl da coluna (podendo levar tambem o objeto do
774:     * Column.AddObject), por isso a instalacao nao pode viver so na
775:     * configuracao. O PEMSTATUS eh o gate: AddObject repetido estouraria.
776:     * NAO atribuir .Value aqui: na 2a passada o ControlSource da coluna ja
777:     * esta ligado e a atribuicao gravaria na linha corrente do cursor.
778:     *===========================================================================
779:     PROTECTED PROCEDURE GarantirCheckBoxNivel()
780:         LOCAL loc_oColuna, loc_lNova
781: 
782:         loc_oColuna = THIS.pgf_4c_Paginas.Page2.grd_4c_Nivel.Columns(3)
783:         loc_lNova   = !PEMSTATUS(loc_oColuna, "chk_4c_Check1", 5)
784: 
785:         IF loc_lNova
786:             loc_oColuna.AddObject("chk_4c_Check1", "CheckBox")
787: 
788:             WITH loc_oColuna.chk_4c_Check1
789:                 .Caption = ""
790:                 .Visible = .T.
791:             ENDWITH
792: 
793:             *-- Os 4 handlers do legado (Column3.Check1): o binding nativo do
794:             *-- CheckBox de coluna NAO alterna o valor - Click e MouseDown
795:             *-- suprimem o toggle padrao (NODEFAULT), MouseUp e KeyPress
796:             *-- alternam a marca por codigo. Vao JUNTO com o AddObject: objeto
797:             *-- recriado eh outro objeto e as ligacoes antigas morreram.
798:             BINDEVENT(loc_oColuna.chk_4c_Check1, "Click",     THIS, "ChkNivelClick")
799:             BINDEVENT(loc_oColuna.chk_4c_Check1, "MouseDown", THIS, "ChkNivelMouseDown")
800:             BINDEVENT(loc_oColuna.chk_4c_Check1, "MouseUp",   THIS, "ChkNivelMouseUp")
801:             BINDEVENT(loc_oColuna.chk_4c_Check1, "KeyPress",  THIS, "ChkNivelKeyPress")
802:         ENDIF
803: 
804:         *-- Sempre (regra #18): sem CurrentControl a coluna segue desenhando
805:         *-- o Text1 dela; sem Sparse=.F. o checkbox so aparece na linha ativa
806:         loc_oColuna.CurrentControl = "chk_4c_Check1"
807:         loc_oColuna.Sparse         = .F.
808:     ENDPROC
809: 
810:     *===========================================================================

*-- Linhas 829 a 840:
829:                 loc_oDestino = loc_oPagina.txt_4c_Descricao
830: 
831:             OTHERWISE
832:                 IF loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled
833:                     loc_oDestino = loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
834:                 ELSE
835:                     loc_oDestino = loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
836:                 ENDIF
837:         ENDCASE
838: 
839:         IF VARTYPE(loc_oDestino) = "O" AND loc_oDestino.Enabled AND loc_oDestino.Visible
840:             loc_oDestino.SetFocus()

*-- Linhas 946 a 963:
946:         loc_oBotoesAcao  = THIS.pgf_4c_Paginas.Page2.cnt_4c_BotoesAcao
947:         loc_lModoLista   = (THIS.this_cModoAtual == "LISTA")
948: 
949:         loc_oBotoesLista.cmd_4c_Incluir.Enabled    = loc_lModoLista
950:         loc_oBotoesLista.cmd_4c_Visualizar.Enabled = loc_lModoLista
951:         loc_oBotoesLista.cmd_4c_Alterar.Enabled    = loc_lModoLista
952:         loc_oBotoesLista.cmd_4c_Excluir.Enabled    = loc_lModoLista
953:         loc_oBotoesLista.cmd_4c_Buscar.Enabled     = loc_lModoLista
954: 
955:         *-- Salva.Enabled legado = Not(pcEscolha==CONSULTAR): habilitado em
956:         *-- INCLUIR/ALTERAR/PROCURAR, desabilitado so em VISUALIZAR
957:         loc_oBotoesAcao.cmd_4c_Confirmar.Enabled = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "PROCURAR")
958:         loc_oBotoesAcao.cmd_4c_Cancelar.Enabled  = .T.
959:     ENDPROC
960: 
961:     *===========================================================================
962:     * BtnIncluirClick - Prepara o BO para inclusao e vai para a Page2.
963:     * Transcrito de Pagina.Lista.Grupo_op.Click com This.Value=1 (frmcadastro:


### BO (C:\4c\projeto\app\classes\SigLcNv4BO.prg):
*====================================================================
* SigLcNv4BO.prg
*
* Business Object para Nivel de Localizacao (Cadastro de Nivel de
* Localizacao - legado SIGLCNV4)
* Tabela principal: SigLcNv4 (cidchaves PK)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcNv4BO AS BusinessBase

	*-- Propriedades da entidade (tabela: SigLcNv4)
	this_cCidChaves   = ""   && cidchaves char(20) - PK (ID unico gerado por fUniqueIds)
	this_cCodigo      = ""   && cods char(4)       - Codigo do Nivel de Localizacao
	this_cDescricao   = ""   && descs char(20)     - Descricao do Nivel de Localizacao
	this_cNivel       = ""   && nivel text (memo)  - XML com os registros de SigLcNv3 marcados (Marcas) para este Nivel

	*====================================================================
	* Init - Inicializa Business Object
	*====================================================================
	PROCEDURE Init()
		DODEFAULT()
		THIS.this_cTabela     = "SigLcNv4"
		THIS.this_cCampoChave = "cidchaves"
		RETURN .T.
	ENDPROC

	*====================================================================
	* ObterChavePrimaria - Retorna chave primaria para auditoria
	*====================================================================
	PROTECTED PROCEDURE ObterChavePrimaria()
		RETURN ALLTRIM(THIS.this_cCidChaves)
	ENDPROC

	*====================================================================
	* LimparDados - Limpa propriedades da entidade (chamado por
	* NovoRegistro/CancelarEdicao da BusinessBase). Sem este override,
	* this_cCidChaves/this_cNivel de um registro anterior (Alterar/
	* Visualizar) vazam para o proximo Incluir.
	*====================================================================
	PROCEDURE LimparDados()
		DODEFAULT()
		THIS.this_cCidChaves = ""
		THIS.this_cCodigo    = ""
		THIS.this_cDescricao = ""
		THIS.this_cNivel     = ""
	ENDPROC

	*====================================================================
	* ValidarDados - Transcrito de Pagina.Dados.Grupo_Salva.Salva.Click
	* (SIGLCNV4.SCX):
	*   1) Codigo obrigatorio ("Codigo Invalido!!!")
	*   2) Descricao obrigatoria ("Descricao Invalida!!!")
	*   3) Em INSERIR, nao pode existir outro registro com o mesmo Codigo
	*      (lcQuery "Select Cods From SigLcNv4 Where Cods = ...")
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
				loc_cSQL = "SELECT cidchaves FROM SigLcNv4 WHERE RTRIM(cods) = " + ;
				           EscaparSQL(ALLTRIM(THIS.this_cCodigo))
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
	* MarcaNivelComoNumero / CodigoNivelComoTexto - leitura TIPO-SEGURA das
	* colunas que voltam do fXmlToCursor.
	*
	* O XMLTOCURSOR nativo INFERE o tipo quando o XML nao traz schema XSD.
	* MEDIDO no VFP9 em 2026-11-08 (automation\medir_xml_schema.prg), com
	* origem Cods C(2) = "01" / Marcas N(1) = 1:
	*
	*   XML COM schema -> Marcas = N , Cods = C "01"   (fiel)
	*   XML SEM schema -> Marcas = L , Cods = N  1     (estragado)
	*
	* Quem grava sempre passa cSchemaName (MontarXMLNiveis), entao o caso
	* normal eh o da 1a linha e a semantica destes helpers eh identica a de
	* ler a coluna direto. Eles existem para que UM registro antigo sem
	* schema nao derrube a tela toda: sem eles, PADR() sobre Cods numerico
	* estoura erro 11 e "Marcas <> 0" sobre Logico estoura
	* "Operator/operand type mismatch". Mesmo par de helpers do
	* SigOpLclBO (MarcaComoNumero/ComoTexto), aqui com a reposicao do zero
	* a esquerda, que la nao cabia.
	*====================================================================
	PROTECTED PROCEDURE MarcaNivelComoNumero(par_uValor)
		LOCAL loc_nMarca, loc_cTipo

		loc_nMarca = 0
		loc_cTipo  = VARTYPE(par_uValor)

		DO CASE
			CASE ISNULL(par_uValor)
				loc_nMarca = 0
			CASE loc_cTipo = "N"
				loc_nMarca = IIF(par_uValor <> 0, 1, 0)
			CASE loc_cTipo = "L"
				loc_nMarca = IIF(par_uValor, 1, 0)
			CASE loc_cTipo = "C"
				*-- "1"/"S"/"T"/".T." contam como marcado
				loc_nMarca = IIF(INLIST(UPPER(LEFT(ALLTRIM(par_uValor) + " ", 1)), "1", "S", "T"), 1, 0)
			OTHERWISE
				loc_nMarca = 0
		ENDCASE

		RETURN loc_nMarca
	ENDPROC

	*-- Devolve o codigo do nivel no formato da coluna SigLcNv3.cods:
	*-- char(2) com zero a esquerda, pronto para comparar no WHERE.
	PROTECTED PROCEDURE CodigoNivelComoTexto(par_uValor)
		LOCAL loc_cTexto, loc_cTipo

		loc_cTexto = ""
		loc_cTipo  = VARTYPE(par_uValor)

		DO CASE
			CASE ISNULL(par_uValor)
				loc_cTexto = ""
			CASE loc_cTipo = "C"
				loc_cTexto = ALLTRIM(par_uValor)
			CASE loc_cTipo = "N"
				*-- XML sem schema leu "01" como 1: repoe o zero usando a
				*-- largura REAL da coluna (char(2)), nao um palpite
				loc_cTexto = PADL(ALLTRIM(TRANSFORM(par_uValor)), 2, "0")
			CASE loc_cTipo = "L"
				loc_cTexto = IIF(par_uValor, "1", "0")
			OTHERWISE
				loc_cTexto = ""
		ENDCASE

		RETURN PADR(loc_cTexto, 2)
	ENDPROC

	*====================================================================
	* MontarXMLNiveis - Serializa cursor_4c_Niveis (grade de marcacao da
	* Page2, montada por CarregarGradeNiveis) para this_cNivel. Transcrito
	* de Pagina.Dados.Grupo_Salva.Salva.Click (SIGLCNV4.SCX):
	*   Replace all PkChaves With lcChaves in CrSigLcNv3
	*   = fCursorToXml('CrSigLcNv3', @lcXML, .f., .f., 0)
	* CURSORTOXML(alias, cVar, nOutputFormat, nFlags, nRecords, cSchemaName):
	* o 6o argumento eh o que garante o schema - sem ele o XMLTOCURSOR
	* (fxmltocursor.prg, regra #27) infere tipo pelo conteudo e estraga
	* zero a esquerda / vira Logico. Quem grava tem de gravar com schema.
	*
	* nFlags = 0 e nRecords = 0 sao OBRIGATORIOS. MEDIDO no VFP9 em
	* 2026-12-09 (automation\medir_cursortoxml_flags.prg), cursor de 3 linhas:
	*
	*   nFlags  nRecords  resultado
	*   ------  --------  -----------------------------------------
	*   512     0 ou 1    len = 0  -> XML **VAZIO**, nada eh gravado
	*     0        1      344 chars, **1 linha** so
	*     0        0      658 chars, 3 linhas, schema OK, round-trip
	*                     pelo proprio fXmlToCursor devolve N/C fieis
	*
	* Ou seja: nFlags = 512 faz a funcao devolver string vazia em
	* silencio - compila limpo, nao estoura, e a marcacao de niveis do
	* usuario NUNCA chega ao banco (a coluna <nivel> fica em branco).
	*====================================================================
	PROTECTED PROCEDURE MontarXMLNiveis()
		LOCAL loc_cXML
		loc_cXML = ""

		IF USED("cursor_4c_Niveis")
			SELECT cursor_4c_Niveis
			REPLACE ALL pkchaves WITH PADR(THIS.this_cCidChaves, 20)
			GO TOP
			CURSORTOXML("cursor_4c_Niveis", "loc_cXML", 1, 0, 0, "SchNiveis")

			*-- A atribuicao fica DENTRO do IF: com o cursor fechado,
			*-- escrever "" aqui faria o UPDATE de Atualizar() APAGAR o
			*-- XML ja gravado do registro (perda silenciosa).
			THIS.this_cNivel = loc_cXML
		ENDIF
	ENDPROC

	*====================================================================
	* CarregarGradeNiveis - Monta cursor_4c_Niveis com TODOS os niveis
	* de SigLcNv3 (Marcas=0) e sobrepoe as marcas gravadas em
	* this_cNivel (XML). Transcrito de montagradenivel +
	* Pagina.Lista.Grupo_op.Click (SIGLCNV4.SCX):
	*   Select 0 as Marcas, Cods, Descs, cidchaves, Space(20) as PkChaves
	*       from SigLcNv3
	*   (If Not Empty(Nivel)) fXmlToCursor + Update ... Set Marcas Where Cods
	* Chamado pelo Form ao entrar na Page2 (Incluir/Alterar/Visualizar).
	*====================================================================
	PROCEDURE CarregarGradeNiveis()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cCods, loc_lMarcado
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT CAST(0 AS INT) AS Marcas, cods, descs, cidchaves," + ;
				" CAST(SPACE(20) AS CHAR(20)) AS pkchaves FROM SigLcNv3 ORDER BY cods"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_NiveisSQL")

			IF loc_nResultado >= 0
				*-- Cursor de SQL pass-through nasce SOMENTE-LEITURA: converter
				*-- para cursor LOCAL READWRITE (a grade eh desvinculada pelo
				*-- Form ANTES desta chamada, senao fechar o alias destruiria
				*-- o chk_4c_Check1 da Column3).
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
						*-- Cods/Marcas chegam com o tipo que o XML ditou. Um
						*-- registro cujo <nivel> foi gravado SEM schema volta
						*-- com Cods NUMERICO (medido em
						*-- automation\medir_xml_schema.prg, 2026-11-08) - e
						*-- PADR() com argumento numerico estoura erro 11
						*-- ("Function argument value, type, or count is
						*-- invalid") e ABORTA Alterar/Visualizar inteiro.
						*-- Aqui a largura do destino eh conhecida pelo schema
						*-- (SigLcNv3.cods = char(2)), entao repor o zero a
						*-- esquerda eh determinado, nao chute - ao contrario
						*-- do wrapper fxmltocursor.prg, que nao a conhece.
						loc_cCods = THIS.CodigoNivelComoTexto(cursor_4c_NiveisAux.Cods)
						loc_lMarcado = (THIS.MarcaNivelComoNumero(cursor_4c_NiveisAux.Marcas) <> 0)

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

	*====================================================================
	* Buscar - Carrega lista de niveis de localizacao no cursor_4c_Dados
	* (cursor so com cidchaves/cods/descs - nivel eh XML grande, nao entra
	* na grade de lista)
	*====================================================================
	PROCEDURE Buscar(par_cFiltro)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			IF EMPTY(par_cFiltro)
				loc_cSQL = "SELECT cidchaves, cods, descs" + ;
				           " FROM SigLcNv4" + ;
				           " ORDER BY cods"
			ELSE
				loc_cSQL = "SELECT cidchaves, cods, descs" + ;
				           " FROM SigLcNv4" + ;
				           " WHERE RTRIM(cods) = " + EscaparSQL(ALLTRIM(par_cFiltro)) + ;
				           " ORDER BY cods"
			ENDIF

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
			IF loc_nResultado >= 0
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao buscar n" + CHR(237) + "veis de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao buscar n" + CHR(237) + "veis de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarPorCodigo - Carrega um registro pelo cidchaves (PK)
	*====================================================================
	PROCEDURE CarregarPorCodigo(par_cCidChaves)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves, cods, descs, nivel" + ;
			           " FROM SigLcNv4" + ;
			           " WHERE RTRIM(cidchaves) = " + EscaparSQL(ALLTRIM(par_cCidChaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")
			IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Carrega") > 0
				loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
				THIS.this_lNovoRegistro = .F.
			ENDIF

			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao carregar n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarDoCursor - Mapeia campos do cursor para propriedades do BO
	*====================================================================
	PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
		LOCAL loc_lSucesso
		loc_lSucesso = .F.

		IF USED(par_cAliasCursor)
			SELECT (par_cAliasCursor)
			THIS.this_cCidChaves = TratarNulo(cidchaves, "")
			THIS.this_cCodigo    = TratarNulo(cods, "")
			THIS.this_cDescricao = TratarNulo(descs, "")
			THIS.this_cNivel     = TratarNulo(nivel, "")
			loc_lSucesso = .T.
		ENDIF

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Inserir - INSERT na tabela SigLcNv4
	*
	* Regra do legado (Pagina.Dados.Grupo_Salva.Salva.Click): no INSERIR, o
	* codigo digitado nao pode repetir um ja cadastrado (cods nao eh PK -
	* a PK tecnica eh cidchaves - entao sem esta checagem o SQL Server
	* aceitaria duas linhas com o mesmo codigo).
	*====================================================================
	PROTECTED PROCEDURE Inserir()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.this_cCidChaves = LEFT(fUniqueIds(), 20)
			THIS.MontarXMLNiveis()

			loc_cSQL = "INSERT INTO SigLcNv4 (cidchaves, cods, descs, nivel)" + ;
			           " VALUES (" + ;
			           EscaparSQL(THIS.this_cCidChaves) + "," + ;
			           EscaparSQL(LEFT(ALLTRIM(THIS.this_cCodigo), 4)) + "," + ;
			           EscaparSQL(LEFT(ALLTRIM(THIS.this_cDescricao), 20)) + "," + ;
			           EscaparSQL(THIS.this_cNivel) + ;
			           ")"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("INSERT")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao inserir n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao inserir n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Atualizar - UPDATE na tabela SigLcNv4
	*====================================================================
	PROTECTED PROCEDURE Atualizar()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.MontarXMLNiveis()

			loc_cSQL = "UPDATE SigLcNv4 SET" + ;
			           " cods = " + EscaparSQL(LEFT(ALLTRIM(THIS.this_cCodigo), 4)) + "," + ;
			           " descs = " + EscaparSQL(LEFT(ALLTRIM(THIS.this_cDescricao), 20)) + "," + ;
			           " nivel = " + EscaparSQL(THIS.this_cNivel) + ;
			           " WHERE RTRIM(cidchaves) = " + EscaparSQL(ALLTRIM(THIS.this_cCidChaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("UPDATE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao atualizar n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao atualizar n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* ExecutarExclusao - DELETE da tabela SigLcNv4
	*====================================================================
	PROTECTED PROCEDURE ExecutarExclusao()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "DELETE FROM SigLcNv4 WHERE RTRIM(cidchaves) = " + ;
			           EscaparSQL(ALLTRIM(THIS.this_cCidChaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("DELETE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao excluir n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao excluir n" + CHR(237) + "vel de localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

ENDDEFINE

