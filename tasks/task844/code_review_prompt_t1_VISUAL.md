# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (1)
- [TITULO-NAO-PROPAGADO] Form define Caption mas NAO propaga para lbl_4c_Sombra/lbl_4c_Titulo. O titulo na tela ficara incorreto (ex: 'Cadastro de Testes' ao inves do titulo real). CORRIGIR: No InicializarForm, APOS ConfigurarPageFrame, adicionar: THIS.pgf_4c_Paginas.Page1.cnt_4c_Sombra.lbl_4c_Sombra.Caption = THIS.Caption (e idem para lbl_4c_Titulo)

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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSIGFITBB.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (1097 linhas total):

*-- Linhas 89 a 108:
89: 
90:         WITH THIS.pgf_4c_Paginas
91:             .PageCount = 2
92:             .Top       = -29
93:             .Left      = 0
94:             .Width     = THIS.Width
95:             .Height    = THIS.Height + 29
96:             .Tabs      = .F.
97:             .Visible   = .T.
98: 
99:             .Page1.Caption   = "Lista"
100:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
101:             .Page1.BackColor = RGB(255, 255, 255)
102: 
103:             .Page2.Caption   = "Dados"
104:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
105:             .Page2.BackColor = RGB(255, 255, 255)
106:         ENDWITH
107: 
108:         THIS.ConfigurarPaginaLista()

*-- Linhas 126 a 162:
126:         *-- Original: Top=1. Com compensacao +29: Top=31
127:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
128:         WITH loc_oPagina.cnt_4c_Cabecalho
129:             .Top         = 31
130:             .Left        = 0
131:             .Width       = THIS.Width
132:             .Height      = 80
133:             .BackColor   = RGB(100, 100, 100)
134:             .BorderWidth = 0
135:             .Visible     = .T.
136: 
137:             .AddObject("lbl_4c_Sombra", "Label")
138:             WITH .lbl_4c_Sombra
139:                 .Caption   = THIS.Caption
140:                 .Top       = 15
141:                 .Left      = 10
142:                 .Width     = THIS.Width
143:                 .Height    = 40
144:                 .FontName  = "Tahoma"
145:                 .FontSize  = 16
146:                 .FontBold  = .T.
147:                 .ForeColor = RGB(0, 0, 0)
148:                 .BackStyle = 0
149:                 .AutoSize  = .F.
150:                 .Visible   = .T.
151:             ENDWITH
152: 
153:             .AddObject("lbl_4c_Titulo", "Label")
154:             WITH .lbl_4c_Titulo
155:                 .Caption   = THIS.Caption
156:                 .Top       = 18
157:                 .Left      = 10
158:                 .Width     = THIS.Width
159:                 .Height    = 46
160:                 .FontName  = "Tahoma"
161:                 .FontSize  = 16
162:                 .FontBold  = .T.

*-- Linhas 171 a 195:
171:         *-- Canonico framework_frmcadastro_layout.md: Left=542, Top=29, Width=390, Height=85
172:         loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
173:         WITH loc_oPagina.cnt_4c_Botoes
174:             .Top         = 29
175:             .Left        = 542
176:             .Width       = 390
177:             .Height      = 85
178:             .BackStyle   = 0
179:             .BorderWidth = 0
180:             .Visible     = .T.
181:         ENDWITH
182: 
183:         *-- Botao Incluir (legado: Inserir, Left=33 dentro de Grupo_op) - canonico Left=5
184:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Incluir", "CommandButton")
185:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir
186:             .Caption         = "Incluir"
187:             .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
188:             .PicturePosition = 13
189:             .Top             = 5
190:             .Left            = 5
191:             .Width           = 75
192:             .Height          = 75
193:             .FontName        = "Tahoma"
194:             .FontBold        = .T.
195:             .FontItalic      = .T.

*-- Linhas 203 a 220:
203:             .AutoSize        = .F.
204:             .Visible         = .T.
205:         ENDWITH
206:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
207: 
208:         *-- Botao Visualizar (legado: Consultar, Left=109) - canonico Left=80
209:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
210:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
211:             .Caption         = "Visualizar"
212:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
213:             .PicturePosition = 13
214:             .Top             = 5
215:             .Left            = 80
216:             .Width           = 75
217:             .Height          = 75
218:             .FontName        = "Tahoma"
219:             .FontBold        = .T.
220:             .FontItalic      = .T.

*-- Linhas 228 a 245:
228:             .AutoSize        = .F.
229:             .Visible         = .T.
230:         ENDWITH
231:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
232: 
233:         *-- Botao Alterar (legado: Alterar, Left=185) - canonico Left=155
234:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
235:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
236:             .Caption         = "Alterar"
237:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
238:             .PicturePosition = 13
239:             .Top             = 5
240:             .Left            = 155
241:             .Width           = 75
242:             .Height          = 75
243:             .FontName        = "Tahoma"
244:             .FontBold        = .T.
245:             .FontItalic      = .T.

*-- Linhas 253 a 270:
253:             .AutoSize        = .F.
254:             .Visible         = .T.
255:         ENDWITH
256:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
257: 
258:         *-- Botao Excluir (legado: Excluir, Left=261) - canonico Left=230
259:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
260:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
261:             .Caption         = "Excluir"
262:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
263:             .PicturePosition = 13
264:             .Top             = 5
265:             .Left            = 230
266:             .Width           = 75
267:             .Height          = 75
268:             .FontName        = "Tahoma"
269:             .FontBold        = .T.
270:             .FontItalic      = .T.

*-- Linhas 278 a 297:
278:             .AutoSize        = .F.
279:             .Visible         = .T.
280:         ENDWITH
281:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
282: 
283:         *-- Botao Buscar (legado: Procurar, Left=337) - canonico Left=305
284:         *-- ATENCAO: legado tem PROCEDURE msv_procurar + Get_ordem.plprocurar=.T. =>
285:         *-- isto eh BUSCA POR EXEMPLO (nao picker FormBuscaAuxiliar) - ver BtnBuscarClick
286:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
287:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
288:             .Caption         = "Buscar"
289:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
290:             .PicturePosition = 13
291:             .Top             = 5
292:             .Left            = 305
293:             .Width           = 75
294:             .Height          = 75
295:             .FontName        = "Tahoma"
296:             .FontBold        = .T.
297:             .FontItalic      = .T.

*-- Linhas 305 a 335:
305:             .AutoSize        = .F.
306:             .Visible         = .T.
307:         ENDWITH
308:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
309: 
310:         *-- Container Saida - PADRAO CANONICO (prevalece sobre legado, CLAUDE.md regra #10)
311:         *-- Legado: Grupo_Saida.Left=719, Top=-1. Canonico: Left=917, Top=29, Width=90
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

*-- Linhas 343 a 360:
343:             .AutoSize        = .F.
344:             .Visible         = .T.
345:         ENDWITH
346:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
347: 
348:         *-- Grid de listagem (legado: Grade, pColuna imps/ordems/tipos/aliqs)
349:         *-- Canonico framework: Top=117 (88+29 compensacao), Left=26, Width=880, Height=498
350:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
351:         *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria colunas imediatamente)
352:         loc_oPagina.grd_4c_Lista.ColumnCount = 4
353:         WITH loc_oPagina.grd_4c_Lista
354:             .Top                = 117
355:             .Left               = 26
356:             .Width              = 880
357:             .Height             = 498
358:             .FontName           = "Tahoma"
359:             .FontSize           = 8
360:             .ForeColor          = RGB(90, 90, 90)

*-- Linhas 391 a 427:
391:         *-- Cabecalho cinza (identico ao da pagina Lista) - PRIMEIRO AddObject
392:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
393:         WITH loc_oPagina.cnt_4c_Cabecalho
394:             .Top         = 29
395:             .Left        = 0
396:             .Width       = THIS.Width
397:             .Height      = 80
398:             .BackColor   = RGB(100, 100, 100)
399:             .BorderWidth = 0
400:             .Visible     = .T.
401: 
402:             .AddObject("lbl_4c_Sombra", "Label")
403:             WITH .lbl_4c_Sombra
404:                 .Caption   = THIS.Caption
405:                 .Top       = 15
406:                 .Left      = 10
407:                 .Width     = THIS.Width
408:                 .Height    = 40
409:                 .FontName  = "Tahoma"
410:                 .FontSize  = 16
411:                 .FontBold  = .T.
412:                 .ForeColor = RGB(0, 0, 0)
413:                 .BackStyle = 0
414:                 .AutoSize  = .F.
415:                 .Visible   = .T.
416:             ENDWITH
417: 
418:             .AddObject("lbl_4c_Titulo", "Label")
419:             WITH .lbl_4c_Titulo
420:                 .Caption   = THIS.Caption
421:                 .Top       = 18
422:                 .Left      = 10
423:                 .Width     = THIS.Width
424:                 .Height    = 46
425:                 .FontName  = "Tahoma"
426:                 .FontSize  = 16
427:                 .FontBold  = .T.

*-- Linhas 436 a 461:
436:         *-- Canonico: Left=842, Top=33, Width=160, Height=85
437:         loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
438:         WITH loc_oPagina.cnt_4c_BotoesAcao
439:             .Top         = 33
440:             .Left        = 842
441:             .Width       = 160
442:             .Height      = 85
443:             .BackStyle = 1
444:             .BackColor   = RGB(255, 255, 255)
445:             .BorderWidth = 0
446:             .Visible     = .T.
447:         ENDWITH
448: 
449:         *-- Botao Confirmar
450:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
451:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
452:             .Caption         = "Confirmar"
453:             .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
454:             .PicturePosition = 13
455:             .Top             = 5
456:             .Left            = 5
457:             .Width           = 75
458:             .Height          = 75
459:             .FontName        = "Tahoma"
460:             .FontBold        = .T.
461:             .FontItalic      = .T.

*-- Linhas 469 a 486:
469:             .AutoSize        = .F.
470:             .Visible         = .T.
471:         ENDWITH
472:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
473: 
474:         *-- Botao Cancelar
475:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
476:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
477:             .Caption         = "Encerrar"
478:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
479:             .PicturePosition = 13
480:             .Top             = 5
481:             .Left            = 80
482:             .Width           = 75
483:             .Height          = 75
484:             .FontName        = "Tahoma"
485:             .FontBold        = .T.
486:             .FontItalic      = .T.

*-- Linhas 494 a 511:
494:             .AutoSize        = .F.
495:             .Visible         = .T.
496:         ENDWITH
497:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
498: 
499:         *-- Campo Impressora (legado: Say6 Top=149/Left=197 + Cmb_Imp fwcombo
500:         *-- Top=145/Left=275/Width=105/Height=24, ControlSource=crSigFiTri.imps)
501:         *-- Compensacao PageFrame +29: Say6 Top=178, Cmb_Imp Top=174
502:         loc_oPagina.AddObject("lbl_4c_Label6", "Label")
503:         WITH loc_oPagina.lbl_4c_Label6
504:             .Caption   = "Impressora : "
505:             .Top       = 178
506:             .Left      = 197
507:             .Width     = 74
508:             .Height    = 17
509:             .FontName  = "Verdana"
510:             .FontSize  = 8
511:             .ForeColor = RGB(36, 84, 155)

*-- Linhas 519 a 528:
519:         *-- AddItem no Init do legado; cada item C(10) padded, igual ao legado)
520:         loc_oPagina.AddObject("cbo_4c_Cmb_Imp", "ComboBox")
521:         WITH loc_oPagina.cbo_4c_Cmb_Imp
522:             .Top                = 174
523:             .Left               = 275
524:             .Width              = 105
525:             .Height             = 24
526:             .FontName           = "Tahoma"
527:             .FontSize           = 8
528:             .RowSourceType      = 0

*-- Linhas 544 a 556:
544:         *-- Top=171/Left=275/Width=24, InputMask="99", ControlSource=crSigFiTri.ordems)
545:         *-- plprocurar=.T. no legado: campo usado na Busca por Exemplo (ver
546:         *-- BtnBuscarClick/ExecutarBuscaExemplo). Compensacao PageFrame +29.
547:         loc_oPagina.AddObject("lbl_4c_Label1", "Label")
548:         WITH loc_oPagina.lbl_4c_Label1
549:             .Caption   = "Ordem : "
550:             .Top       = 203
551:             .Left      = 224
552:             .Width     = 47
553:             .Height    = 17
554:             .FontName  = "Verdana"
555:             .FontSize  = 8
556:             .ForeColor = RGB(36, 84, 155)

*-- Linhas 562 a 571:
562: 
563:         loc_oPagina.AddObject("txt_4c_Ordem", "TextBox")
564:         WITH loc_oPagina.txt_4c_Ordem
565:             .Top               = 200
566:             .Left              = 275
567:             .Width             = 24
568:             .Height            = 23
569:             .FontName          = "Tahoma"
570:             .FontSize          = 8
571:             .Format            = "K"

*-- Linhas 583 a 595:
583:         *-- digitacao), InputMask=",T,S,I,F,N", ControlSource=crSigFiTri.tipos.
584:         *-- Say4 "(T / S / I / N / F)" eh a dica visual ao lado do campo.
585:         *-- Compensacao PageFrame +29.
586:         loc_oPagina.AddObject("lbl_4c_Label2", "Label")
587:         WITH loc_oPagina.lbl_4c_Label2
588:             .Caption   = "Tipo : "
589:             .Top       = 229
590:             .Left      = 239
591:             .Width     = 32
592:             .Height    = 17
593:             .FontName  = "Verdana"
594:             .FontSize  = 8
595:             .ForeColor = RGB(36, 84, 155)

*-- Linhas 601 a 610:
601: 
602:         loc_oPagina.AddObject("txt_4c_Tipo", "TextBox")
603:         WITH loc_oPagina.txt_4c_Tipo
604:             .Top               = 226
605:             .Left              = 275
606:             .Width             = 17
607:             .Height            = 23
608:             .FontName          = "Tahoma"
609:             .FontSize          = 8
610:             .Format            = "M"

*-- Linhas 617 a 629:
617:             .Visible           = .T.
618:         ENDWITH
619: 
620:         loc_oPagina.AddObject("lbl_4c_Label4", "Label")
621:         WITH loc_oPagina.lbl_4c_Label4
622:             .Caption   = "(T / S / I / N / F)"
623:             .Top       = 229
624:             .Left      = 300
625:             .Width     = 140
626:             .Height    = 17
627:             .FontName  = "Verdana"
628:             .FontSize  = 8
629:             .ForeColor = RGB(36, 84, 155)

*-- Linhas 636 a 648:
636:         *-- Campo Aliquota (legado: Say3 Top=226/Left=217 + Get_aliquota fwget
637:         *-- Top=222/Left=275/Width=52, InputMask="999.99",
638:         *-- ControlSource=crSigFiTri.aliqs; Say5 "%" ao lado. Compensacao +29.
639:         loc_oPagina.AddObject("lbl_4c_Label3", "Label")
640:         WITH loc_oPagina.lbl_4c_Label3
641:             .Caption   = "Al" + CHR(237) + "quota : "
642:             .Top       = 255
643:             .Left      = 217
644:             .Width     = 54
645:             .Height    = 17
646:             .FontName  = "Verdana"
647:             .FontSize  = 8
648:             .ForeColor = RGB(36, 84, 155)

*-- Linhas 654 a 680:
654: 
655:         loc_oPagina.AddObject("txt_4c_Aliquota", "TextBox")
656:         WITH loc_oPagina.txt_4c_Aliquota
657:             .Top               = 251
658:             .Left              = 275
659:             .Width             = 52
660:             .Height            = 23
661:             .FontName          = "Tahoma"
662:             .FontSize          = 8
663:             .InputMask         = "999.99"
664:             .Value             = 0
665:             .DisabledBackColor = RGB(192, 192, 192)
666:             .DisabledForeColor = RGB(0, 0, 0)
667:             .Themes            = .F.
668:             .Visible           = .T.
669:         ENDWITH
670: 
671:         loc_oPagina.AddObject("lbl_4c_Label5", "Label")
672:         WITH loc_oPagina.lbl_4c_Label5
673:             .Caption   = "%"
674:             .Top       = 255
675:             .Left      = 332
676:             .Width     = 20
677:             .Height    = 17
678:             .FontName  = "Verdana"
679:             .FontSize  = 8
680:             .ForeColor = RGB(36, 84, 155)

*-- Linhas 716 a 727:
716:                 loc_oGrid.Column4.Width = 80
717: 
718:                 *-- Headers APOS RecordSource (OBRIGATORIO - RecordSource reseta captions)
719:                 loc_oGrid.Column1.Header1.Caption = "Impressora"
720:                 loc_oGrid.Column2.Header1.Caption = "Ordem"
721:                 loc_oGrid.Column3.Header1.Caption = "Tipo"
722:                 loc_oGrid.Column4.Header1.Caption = "Al" + CHR(237) + "quota"
723: 
724:                 THIS.FormatarGridLista(loc_oGrid)
725:                 loc_lResultado = .T.
726:             ENDIF
727: 

*-- Linhas 1034 a 1046:
1034:         loc_lEditando = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "BUSCAR")
1035: 
1036:         IF PEMSTATUS(loc_oPagina, "cnt_4c_BotoesAcao", 5)
1037:             IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Confirmar", 5)
1038:                 loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = loc_lEditando OR (THIS.this_cModoAtual = "EXCLUIR")
1039:             ENDIF
1040:             IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Cancelar", 5)
1041:                 loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled = .T.
1042:             ENDIF
1043:         ENDIF
1044:     ENDPROC
1045: 
1046:     *===========================================================================


### BO (C:\4c\projeto\app\classes\SIGFITBBBO.prg):
*====================================================================
* SIGFITBBBO.prg
*
* Business Object para Tabela de Tributos
* Tabela principal: SigFiTri (cidchaves PK tecnica - fUniqueIds)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SIGFITBBBO AS BusinessBase

	*-- Propriedades da entidade (SigFiTri)
	this_cCidchaves = ""   && cidchaves char(20)  - PK tecnica (UUID fUniqueIds)
	this_cImps      = ""   && imps char(20)       - impressora fiscal
	this_nOrdems    = 0    && ordems numeric(2,0) - ordem
	this_cTipos     = ""   && tipos char(1)       - tipo (T/S/I/N/F)
	this_nAliqs     = 0    && aliqs numeric(5,2)  - aliquota (%)

	*====================================================================
	* Init - Inicializa Business Object
	*====================================================================
	PROCEDURE Init()
		DODEFAULT()
		THIS.this_cTabela     = "SigFiTri"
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
	* LimparDados - Reseta propriedades para estado vazio
	*====================================================================
	PROCEDURE LimparDados()
		THIS.this_cCidchaves = ""
		THIS.this_cImps      = ""
		THIS.this_nOrdems    = 0
		THIS.this_cTipos     = ""
		THIS.this_nAliqs     = 0
	ENDPROC

	*====================================================================
	* CarregarDoCursor - Mapeia campos do cursor crSigFiTri para as propriedades
	*====================================================================
	PROCEDURE CarregarDoCursor(par_cAliasCursor)
		LOCAL loc_lResultado
		loc_lResultado = .F.

		IF USED(par_cAliasCursor)
			SELECT (par_cAliasCursor)
			THIS.this_cCidchaves = NVL(cidchaves, "")
			THIS.this_cImps      = NVL(imps, "")
			THIS.this_nOrdems    = NVL(ordems, 0)
			THIS.this_cTipos     = NVL(tipos, "")
			THIS.this_nAliqs     = NVL(aliqs, 0)
			loc_lResultado = .T.
		ENDIF

		RETURN loc_lResultado
	ENDPROC

	*====================================================================
	* ValidarDados - Impressora/Ordem(/Tipo) nao pode se repetir
	* Transcrito do legado (Pagina.Dados.Grupo_Salva.Salva.Click), que so
	* valida no INSERIR (pcEscolha = 'INSERIR'):
	*   Se Imps em ('SWEDA','NSWEDA'): duplicidade por Imps+Ordems+Tipos
	*   Senao: duplicidade so por Imps+Ordems (Tipos fora da checagem)
	* No ALTERAR o legado nao reexecuta esta checagem - reproduzido aqui
	* com o guard THIS.this_lNovoRegistro.
	*====================================================================
	PROCEDURE ValidarDados()
		LOCAL loc_cSQL, loc_nResultado, loc_lValido
		loc_lValido = .T.

		IF THIS.this_lNovoRegistro
			TRY
				IF INLIST(ALLTRIM(THIS.this_cImps), "SWEDA", "NSWEDA")
					loc_cSQL = "SELECT cidchaves FROM SigFiTri" + ;
						" WHERE imps = " + EscaparSQL(ALLTRIM(THIS.this_cImps)) + ;
						" AND ordems = " + FormatarNumeroSQL(THIS.this_nOrdems, 0) + ;
						" AND tipos = " + EscaparSQL(THIS.this_cTipos)
				ELSE
					loc_cSQL = "SELECT cidchaves FROM SigFiTri" + ;
						" WHERE imps = " + EscaparSQL(ALLTRIM(THIS.this_cImps)) + ;
						" AND ordems = " + FormatarNumeroSQL(THIS.this_nOrdems, 0)
				ENDIF

				loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ValDup")

				IF loc_nResultado >= 0 AND USED("cursor_4c_ValDup") AND RECCOUNT("cursor_4c_ValDup") > 0
					IF INLIST(ALLTRIM(THIS.this_cImps), "SWEDA", "NSWEDA")
						THIS.this_cMensagemErro = "Impressora/Ordem/Tipo j" + CHR(225) + " cadastrada !"
					ELSE
						THIS.this_cMensagemErro = "Impressora / Ordem j" + CHR(225) + " cadastrada !"
					ENDIF
					loc_lValido = .F.
				ENDIF

				IF USED("cursor_4c_ValDup")
					USE IN cursor_4c_ValDup
				ENDIF
			CATCH TO loc_oErro
				THIS.this_cMensagemErro = loc_oErro.Message
				loc_lValido = .F.
				IF USED("cursor_4c_ValDup")
					USE IN cursor_4c_ValDup
				ENDIF
			ENDTRY
		ENDIF

		RETURN loc_lValido
	ENDPROC

	*====================================================================
	* Buscar - Lista registros no cursor_4c_Dados (grid da Lista)
	*====================================================================
	PROCEDURE Buscar(par_cFiltro)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves, imps, ordems, tipos, aliqs FROM SigFiTri"

			IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
				loc_cSQL = loc_cSQL + " WHERE " + par_cFiltro
			ENDIF

			loc_cSQL = loc_cSQL + " ORDER BY imps, ordems"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
			IF loc_nResultado >= 0
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao buscar tributos:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao buscar tributos:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* CarregarPorCodigo - Carrega um registro pela chave primaria (cidchaves)
	*====================================================================
	PROCEDURE CarregarPorCodigo(par_cCidchaves)
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "SELECT cidchaves, imps, ordems, tipos, aliqs" + ;
				" FROM SigFiTri" + ;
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
			MsgErro("Erro ao carregar tributo:" + CHR(13) + loc_oErro.Message, "Erro")
			IF USED("cursor_4c_Carrega")
				USE IN cursor_4c_Carrega
			ENDIF
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Inserir - INSERT em SigFiTri. Gera cidchaves via fUniqueIds()
	* (transcrito do legado: Replace cidchaves with fUniqueIds() no INSERIR)
	*====================================================================
	PROTECTED PROCEDURE Inserir()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			THIS.this_cCidchaves = fUniqueIds()

			loc_cSQL = "INSERT INTO SigFiTri (cidchaves, imps, ordems, tipos, aliqs)" + ;
				" VALUES (" + ;
				EscaparSQL(THIS.this_cCidchaves)        + ", " + ;
				EscaparSQL(ALLTRIM(THIS.this_cImps))    + ", " + ;
				FormatarNumeroSQL(THIS.this_nOrdems, 0) + ", " + ;
				EscaparSQL(THIS.this_cTipos)            + ", " + ;
				FormatarNumeroSQL(THIS.this_nAliqs, 2)  + ")"

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("INSERT")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao inserir tributo:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao inserir tributo:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* Atualizar - UPDATE em SigFiTri pela chave primaria (cidchaves)
	*====================================================================
	PROTECTED PROCEDURE Atualizar()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "UPDATE SigFiTri SET" + ;
				" imps = "   + EscaparSQL(ALLTRIM(THIS.this_cImps))    + "," + ;
				" ordems = " + FormatarNumeroSQL(THIS.this_nOrdems, 0) + "," + ;
				" tipos = "  + EscaparSQL(THIS.this_cTipos)            + "," + ;
				" aliqs = "  + FormatarNumeroSQL(THIS.this_nAliqs, 2)  + ;
				" WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("UPDATE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao atualizar tributo:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao atualizar tributo:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

	*====================================================================
	* ExecutarExclusao - DELETE em SigFiTri
	* Sem checagem de dependencia no legado (Grupo_op.Click so redireciona
	* foco apos o DoDefault - a logica de exclusao em si fica no VCX base)
	*====================================================================
	PROTECTED PROCEDURE ExecutarExclusao()
		LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
		loc_lSucesso = .F.

		TRY
			loc_cSQL = "DELETE FROM SigFiTri WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))
			loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

			IF loc_nResultado >= 0
				THIS.RegistrarAuditoria("DELETE")
				loc_lSucesso = .T.
			ELSE
				MsgErro("Erro ao excluir tributo:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
			ENDIF
		CATCH TO loc_oErro
			MsgErro("Erro ao excluir tributo:" + CHR(13) + loc_oErro.Message, "Erro")
		ENDTRY

		RETURN loc_lSucesso
	ENDPROC

ENDDEFINE

