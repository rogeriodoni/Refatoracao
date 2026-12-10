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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcNv3.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (1096 linhas total):

*-- Linhas 47 a 58:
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
150:             .FontName  = "Tahoma"
151:             .FontSize  = 16
152:             .FontBold  = .T.

*-- Linhas 159 a 183:
159:         *-- Container Botoes CRUD (canonico: Left=542, Top=29, Width=390, Height=85)
160:         loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
161:         WITH loc_oPagina.cnt_4c_Botoes
162:             .Top         = 29
163:             .Left        = 542
164:             .Width       = 390
165:             .Height      = 85
166:             .BackStyle   = 0
167:             .BorderWidth = 0
168:             .Visible     = .T.
169:         ENDWITH
170: 
171:         *-- Botao Incluir (Left=5)
172:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Incluir", "CommandButton")
173:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir
174:             .Caption         = "Incluir"
175:             .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
176:             .PicturePosition = 13
177:             .Top             = 5
178:             .Left            = 5
179:             .Width           = 75
180:             .Height          = 75
181:             .FontName        = "Comic Sans MS"
182:             .FontBold        = .T.
183:             .FontItalic      = .T.

*-- Linhas 191 a 208:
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

*-- Linhas 216 a 233:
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

*-- Linhas 241 a 258:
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

*-- Linhas 266 a 283:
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

*-- Linhas 291 a 320:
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

*-- Linhas 328 a 346:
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

*-- Linhas 365 a 414:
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
412:             .FontName  = "Tahoma"
413:             .FontSize  = 16
414:             .FontBold  = .T.

*-- Linhas 421 a 446:
421:         *-- Container BotoesAcao (Confirmar/Cancelar) - canonico cnt_4c_Salva
422:         loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
423:         WITH loc_oPagina.cnt_4c_BotoesAcao
424:             .Top         = 33
425:             .Left        = 842
426:             .Width       = 160
427:             .Height      = 85
428:             .BackStyle = 1
429:             .BackColor   = RGB(255, 255, 255)
430:             .BorderWidth = 0
431:             .Visible     = .T.
432:         ENDWITH
433: 
434:         *-- Botao Confirmar (Left=5)
435:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
436:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
437:             .Caption         = "Confirmar"
438:             .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
439:             .PicturePosition = 13
440:             .Top             = 5
441:             .Left            = 5
442:             .Width           = 75
443:             .Height          = 75
444:             .FontName        = "Comic Sans MS"
445:             .FontBold        = .T.
446:             .FontItalic      = .T.

*-- Linhas 454 a 471:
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

*-- Linhas 479 a 495:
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

*-- Linhas 503 a 529:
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
523:             .Top       = 196
524:             .Left      = 384
525:             .Width     = 59
526:             .Height    = 17
527:             .FontName  = "Tahoma"
528:             .FontSize  = 8
529:             .FontBold  = .F.

*-- Linhas 537 a 570:
537:         *-- Campo Descricao (getDescs do legado) - descs char(20)
538:         loc_oPagina.AddObject("txt_4c_Descricao", "TextBox")
539:         WITH loc_oPagina.txt_4c_Descricao
540:             .Top       = 192
541:             .Left      = 443
542:             .Width     = 179
543:             .Height    = 24
544:             .MaxLength = 20
545:             .FontName  = "Tahoma"
546:             .FontSize  = 8
547:             .ForeColor = RGB(90, 90, 90)
548:             .Value     = ""
549:             .Visible   = .T.
550:         ENDWITH
551: 
552:         *-- Grid de niveis de localizacao (grdNivel do legado) - marcacao via
553:         *-- checkbox. Posicao transcrita do SCX (Top=190/Left=357 +29 compensacao).
554:         *-- NOTA: form sem lookups (fwbuscaext/sigacess) - comportamento.json
555:         *-- confirma temLookup=false em todos os metodos; a unica "busca" eh
556:         *-- LocateCursor no modo PROCURAR (ja tratado em BtnBuscarClick).
557:         *-- RecordSource/ControlSource NAO sao ligados aqui (regra #41: o
558:         *-- cursor_4c_Niveis so existe apos BO.CarregarGradeNiveis, chamado
559:         *-- por THIS.VincularGradeNiveis() ao entrar em Incluir/Alterar/
560:         *-- Visualizar) - aqui so a estrutura estatica das colunas.
561:         loc_oPagina.AddObject("grd_4c_Nivel", "Grid")
562:         loc_oPagina.grd_4c_Nivel.ColumnCount = 3
563:         WITH loc_oPagina.grd_4c_Nivel
564:             .Top                = 219
565:             .Left               = 357
566:             .Width              = 320
567:             .Height             = 387
568:             .FontName           = "Verdana"
569:             .FontSize           = 8
570:             .ForeColor          = RGB(90, 90, 90)

*-- Linhas 586 a 598:
586:         loc_oPagina.grd_4c_Nivel.Column1.ReadOnly = .T.
587:         loc_oPagina.grd_4c_Nivel.Column2.ReadOnly = .T.
588: 
589:         *-- Column3 (Marcas) - checkbox de marcacao (regra #18: AddObject +
590:         *-- CurrentControl + Sparse=.F. + ReadOnly=.F. DEPOIS do Grid.ReadOnly)
591:         loc_oPagina.grd_4c_Nivel.Column3.AddObject("chk_4c_Check1", "CheckBox")
592:         WITH loc_oPagina.grd_4c_Nivel.Column3.chk_4c_Check1
593:             .Caption = ""
594:             .Visible = .T.
595:         ENDWITH
596:         loc_oPagina.grd_4c_Nivel.Column3.CurrentControl = "chk_4c_Check1"
597:         loc_oPagina.grd_4c_Nivel.Column3.Sparse         = .F.
598:         loc_oPagina.grd_4c_Nivel.Column3.ReadOnly       = .F.

*-- Linhas 631 a 640:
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

*-- Linhas 712 a 722:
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

*-- Linhas 823 a 840:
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

