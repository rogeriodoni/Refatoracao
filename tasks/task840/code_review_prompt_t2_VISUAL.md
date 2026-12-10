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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigCnTit.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (1862 linhas total):

*-- Linhas 64 a 72:
64:     * Init - define Caption com CHR() antes de delegar ao FormBase
65:     *==========================================================================
66:     PROCEDURE Init()
67:         THIS.Caption = "Pesquisa global de t" + CHR(237) + "tulos"
68:         RETURN DODEFAULT()
69:     ENDPROC
70: 
71:     *==========================================================================
72:     * InicializarForm - cria o Business Object e monta a estrutura visual

*-- Linhas 108 a 116:
108:     * #11); invertido, o cabecalho cobre Processar/Movimento/Impressao/Excel/
109:     * Sair. A grade (Top = 227) nao disputa area com nenhum dos dois.
110:     *
111:     * Os FILTROS entram entre a faixa e os botoes: o lbl_4c_Label1
112:     * (" Filtros ") eh opaco e invade 3px da faixa, logo precisa vir DEPOIS
113:     * dela; e os shapes decorativos (shp_4c_Shape1/Shape2), que cruzam a area
114:     * do cmg_4c_Saida, precisam vir ANTES dos botoes para nao ficar na frente
115:     * deles. Ver o cabecalho de ConfigurarPaginaDados.
116:     *==========================================================================

*-- Linhas 127 a 180:
127:     * com os labels de sombra/titulo, conforme mapeamento.json
128:     *==========================================================================
129:     PROTECTED PROCEDURE ConfigurarCabecalho()
130:         LOCAL loc_oCab
131: 
132:         THIS.AddObject("cnt_4c_Sombra", "Container")
133:         loc_oCab = THIS.cnt_4c_Sombra
134:         WITH loc_oCab
135:             .Top         = 0
136:             .Left        = 0
137:             .Width       = THIS.Width
138:             .Height      = 80
139:             .BackColor   = RGB(100,100,100)
140:             .BackStyle   = 1
141:             .BorderWidth = 0
142:         ENDWITH
143: 
144:         loc_oCab.AddObject("lbl_4c_LblSombra", "Label")
145:         WITH loc_oCab.lbl_4c_LblSombra
146:             .AutoSize  = .F.
147:             .Width     = loc_oCab.Width - 20
148:             .Height    = 40
149:             .Top       = 25
150:             .Left      = 10
151:             .FontName  = "Tahoma"
152:             .FontSize  = 16
153:             .FontBold  = .T.
154:             .Alignment = 0
155:             .BackStyle = 0
156:             .WordWrap  = .T.
157:             .ForeColor = RGB(0,0,0)
158:             .Caption   = THIS.Caption
159:         ENDWITH
160: 
161:         loc_oCab.AddObject("lbl_4c_LblTitulo", "Label")
162:         WITH loc_oCab.lbl_4c_LblTitulo
163:             .AutoSize  = .F.
164:             .Width     = loc_oCab.Width - 20
165:             .Height    = 46
166:             .Top       = 24
167:             .Left      = 10
168:             .FontName  = "Tahoma"
169:             .FontSize  = 16
170:             .FontBold  = .T.
171:             .Alignment = 0
172:             .BackStyle = 0
173:             .WordWrap  = .T.
174:             .ForeColor = RGB(255,255,255)
175:             .Caption   = THIS.Caption
176:         ENDWITH
177:     ENDPROC
178: 
179:     *==========================================================================
180:     * ConfigurarPaginaDados - cria a area de FILTROS do form (parte 1).

*-- Linhas 192 a 212:
192:     *      ja no legado) e cruzam a area do cmg_4c_Saida e da faixa; criados
193:     *      ANTES dos botoes, o botao fica na frente e nenhum clique eh
194:     *      interceptado.
195:     *   2. cnt_4c_Legenda e lbl_4c_Label1 - lbl_4c_Label1 (" Filtros ") eh
196:     *      OPACO branco e ocupa Top 77..93, isto eh, invade 3px da faixa do
197:     *      cabecalho; tem de ser criado DEPOIS de cnt_4c_Sombra (CLAUDE.md
198:     *      regra #11) para pintar sobre ela, e DEPOIS de shp_4c_Shape3 para
199:     *      "abrir" a moldura do grupo, exatamente como no legado.
200:     *   3. Cada label ANTES do campo que ele rotula - a caixa do label eh
201:     *      transparente (BackStyle = 0) e pode sobrar sobre o campo; criado
202:     *      antes, o campo desenha por cima e continua clicavel (regra #23).
203:     *
204:     * Fonte: o SCX declara FontName/FontSize explicitos na maioria dos
205:     * controles; onde declara so o FontName (os 4 labels da legenda) vale o
206:     * FontSize 9 default do VFP9 - confirmado pelo getConta, que declara
207:     * FontSize = 9 explicito e fica na MESMA linha dos campos que o omitem.
208:     *
209:     * AutoSize: os labels que o dump declara com AutoSize = .T. sao migrados
210:     * com AutoSize = .F. + Width/Height do dump, porque AutoSize eh NO-OP em
211:     * Label criado por AddObject (regra #23) - com ele a Width ficaria nos 100
212:     * do default e, com WordWrap, a Height seria descartada.

*-- Linhas 223 a 232:
223:         *-- BorderColor preto - a borda de 1px em volta dos filtros.
224:         THIS.AddObject("shp_4c_Shape3", "Shape")
225:         WITH THIS.shp_4c_Shape3
226:             .Top       = 83
227:             .Left      = 144
228:             .Width     = 552
229:             .Height    = 139
230:             .BackStyle = 0
231:         ENDWITH
232: 

*-- Linhas 239 a 259:
239:         *-- runtime e nao se transcreve.
240:         THIS.AddObject("shp_4c_Shape2", "Shape")
241:         WITH THIS.shp_4c_Shape2
242:             .Top         = -5
243:             .Left        = 703
244:             .Width       = 29
245:             .Height      = 41
246:             .BackStyle   = 0
247:             .BorderStyle = 0
248:             .BorderColor = RGB(136, 189, 188)
249:         ENDWITH
250: 
251:         THIS.AddObject("shp_4c_Shape1", "Shape")
252:         WITH THIS.shp_4c_Shape1
253:             .Top         = 20
254:             .Left        = 1056
255:             .Width       = 96
256:             .Height      = 119
257:             .BackStyle   = 0
258:             .BorderStyle = 0
259:             .BorderColor = RGB(136, 189, 188)

*-- Linhas 268 a 375:
268:         THIS.AddObject("cnt_4c_Legenda", "Container")
269:         loc_oLeg = THIS.cnt_4c_Legenda
270:         WITH loc_oLeg
271:             .Top          = 83
272:             .Left         = 9
273:             .Width        = 132
274:             .Height       = 84
275:             .BackStyle    = 1
276:             .BackColor    = RGB(255, 255, 255)
277:             .MousePointer = 1
278:         ENDWITH
279: 
280:         loc_oLeg.AddObject("lbl_4c_Label3", "Label")
281:         WITH loc_oLeg.lbl_4c_Label3
282:             .AutoSize    = .F.
283:             .Top         = 5
284:             .Left        = 6
285:             .Width       = 120
286:             .Height      = 17
287:             .FontName    = "Tahoma"
288:             .FontSize    = 9
289:             .Alignment   = 2
290:             .BorderStyle = 1
291:             .BackStyle   = 1
292:             .ForeColor   = RGB(255, 0, 0)
293:             .BackColor   = RGB(255, 255, 255)
294:             .Caption     = "T" + CHR(237) + "tulo Cancelado"
295:             .ToolTipText = "Letra Vermelha - T" + CHR(237) + "tulo Cancelado"
296:         ENDWITH
297: 
298:         loc_oLeg.AddObject("lbl_4c_Label5", "Label")
299:         WITH loc_oLeg.lbl_4c_Label5
300:             .AutoSize    = .F.
301:             .Top         = 25
302:             .Left        = 6
303:             .Width       = 120
304:             .Height      = 17
305:             .FontName    = "Tahoma"
306:             .FontSize    = 9
307:             .Alignment   = 2
308:             .BorderStyle = 1
309:             .BackStyle   = 1
310:             .ForeColor   = RGB(0, 128, 0)
311:             .BackColor   = RGB(255, 255, 255)
312:             .Caption     = "T" + CHR(237) + "tulo Pago"
313:             .ToolTipText = "Letra Verde - T" + CHR(237) + "tulo Pago"
314:         ENDWITH
315: 
316:         loc_oLeg.AddObject("lbl_4c_Label4", "Label")
317:         WITH loc_oLeg.lbl_4c_Label4
318:             .AutoSize    = .F.
319:             .Top         = 44
320:             .Left        = 6
321:             .Width       = 120
322:             .Height      = 17
323:             .FontName    = "Tahoma"
324:             .FontSize    = 9
325:             .Alignment   = 2
326:             .BorderStyle = 1
327:             .BackStyle   = 1
328:             .ForeColor   = RGB(0, 0, 0)
329:             .BackColor   = RGB(207, 241, 241)
330:             .Caption     = "T" + CHR(237) + "tulo Em Atraso"
331:             .ToolTipText = "Fundo Azul - T" + CHR(237) + "tulo em Atraso"
332:         ENDWITH
333: 
334:         loc_oLeg.AddObject("lbl_4c_Label6", "Label")
335:         WITH loc_oLeg.lbl_4c_Label6
336:             .AutoSize    = .F.
337:             .Top         = 63
338:             .Left        = 6
339:             .Width       = 120
340:             .Height      = 17
341:             .FontName    = "Tahoma"
342:             .FontSize    = 9
343:             .Alignment   = 2
344:             .BorderStyle = 1
345:             .BackStyle   = 1
346:             .ForeColor   = RGB(0, 0, 0)
347:             .BackColor   = RGB(189, 173, 140)
348:             .Caption     = "T" + CHR(237) + "tulo Conferido"
349:             .ToolTipText = "Fundo Marrom - T" + CHR(237) + "tulo Conferido"
350:         ENDWITH
351: 
352:         *-- lbl_4c_Label1 (legado Label1): titulo " Filtros " sobre a moldura
353:         *-- do shp_4c_Shape3. OPACO branco de proposito - eh ele que "corta" a
354:         *-- borda do shape. Criado depois do shape e depois do cabecalho.
355:         THIS.AddObject("lbl_4c_Label1", "Label")
356:         WITH THIS.lbl_4c_Label1
357:             .AutoSize   = .F.
358:             .Top        = 77
359:             .Left       = 161
360:             .Width      = 47
361:             .Height     = 16
362:             .FontName   = "Tahoma"
363:             .FontSize   = 9
364:             .FontBold   = .T.
365:             .FontItalic = .F.
366:             .Alignment  = 0
367:             .BackStyle  = 1
368:             .ForeColor  = RGB(90, 90, 90)
369:             .BackColor  = RGB(255, 255, 255)
370:             .Caption    = " Filtros "
371:         ENDWITH
372: 
373:         *----------------------------------------------------------------------
374:         * 3. Filtro de VENCIMENTO (legado Say1 / Dt_inicial / Say2 / Dt_final)
375:         *

*-- Linhas 383 a 414:
383:         *----------------------------------------------------------------------
384: 
385:         *-- Say1 "Vencimento :" - o dump JA declara AutoSize = .F. + 65x15
386:         THIS.AddObject("lbl_4c_Say1", "Label")
387:         WITH THIS.lbl_4c_Say1
388:             .AutoSize   = .F.
389:             .Top        = 94
390:             .Left       = 183
391:             .Width      = 65
392:             .Height     = 15
393:             .FontName   = "Tahoma"
394:             .FontSize   = 8
395:             .FontItalic = .F.
396:             .Alignment  = 0
397:             .BackStyle  = 0
398:             .ForeColor  = RGB(90, 90, 90)
399:             .Caption    = "Vencimento :"
400:         ENDWITH
401: 
402:         *-- Periodo padrao do legado: Dt_inicial = data - goSistema.PerFiltros
403:         *-- e Dt_final = data + goSistema.PerFiltros (ver ObterPeriodoFiltros).
404:         loc_nPeriodo = THIS.ObterPeriodoFiltros()
405: 
406:         THIS.AddObject("txt_4c_Dt_inicial", "TextBox")
407:         WITH THIS.txt_4c_Dt_inicial
408:             .Top           = 90
409:             .Left          = 256
410:             .Width         = 80
411:             .Height        = 23
412:             .FontName      = "Tahoma"
413:             .FontSize      = 8
414:             .Alignment     = 3

*-- Linhas 424 a 451:
424:         *-- no-op em AddObject (regra #23), fica AutoSize = .F. com a Width do
425:         *-- vao disponivel (Left 342 ate o campo em 370 = 28px): o texto
426:         *-- "At" + CHR(233) + ":" mede menos que isso e nao eh cortado.
427:         THIS.AddObject("lbl_4c_Say2", "Label")
428:         WITH THIS.lbl_4c_Say2
429:             .AutoSize   = .F.
430:             .Top        = 94
431:             .Left       = 342
432:             .Width      = 28
433:             .Height     = 15
434:             .FontName   = "Tahoma"
435:             .FontSize   = 8
436:             .FontItalic = .F.
437:             .Alignment  = 0
438:             .BackStyle  = 0
439:             .ForeColor  = RGB(90, 90, 90)
440:             .Caption    = "At" + CHR(233) + ": "
441:         ENDWITH
442: 
443:         THIS.AddObject("txt_4c_Dt_final", "TextBox")
444:         WITH THIS.txt_4c_Dt_final
445:             .Top           = 90
446:             .Left          = 370
447:             .Width         = 80
448:             .Height        = 23
449:             .FontName      = "Tahoma"
450:             .FontSize      = 8
451:             .Alignment     = 3

*-- Linhas 466 a 494:
466:         *    pula-los, senao o Visible = .T. generico RESSUSCITA um filtro que
467:         *    o legado esconde.
468:         *----------------------------------------------------------------------
469:         THIS.AddObject("lbl_4c_Label2", "Label")
470:         WITH THIS.lbl_4c_Label2
471:             .AutoSize   = .F.
472:             .Top        = 94
473:             .Left       = 468
474:             .Width      = 48
475:             .Height     = 15
476:             .FontName   = "Tahoma"
477:             .FontSize   = 8
478:             .FontItalic = .F.
479:             .Alignment  = 0
480:             .BackStyle  = 0
481:             .ForeColor  = RGB(90, 90, 90)
482:             .Caption    = "Emissor : "
483:             .Visible    = .F.
484:         ENDWITH
485: 
486:         THIS.AddObject("txt_4c_TxtEmissor", "TextBox")
487:         WITH THIS.txt_4c_TxtEmissor
488:             .Top           = 90
489:             .Left          = 520
490:             .Width         = 151
491:             .Height        = 23
492:             .FontName      = "Tahoma"
493:             .FontSize      = 8
494:             .MaxLength     = 10

*-- Linhas 507 a 539:
507:         *    no sistema novo gc_4c_UsuarioLogado. MaxLength = 10 porque
508:         *    SigCdUsu.Usuarios eh char(10).
509:         *----------------------------------------------------------------------
510:         THIS.AddObject("lbl_4c_Label7", "Label")
511:         WITH THIS.lbl_4c_Label7
512:             .AutoSize   = .F.
513:             .Top        = 119
514:             .Left       = 189
515:             .Width      = 62
516:             .Height     = 15
517:             .FontName   = "Tahoma"
518:             .FontSize   = 8
519:             .FontItalic = .F.
520:             .Alignment  = 0
521:             .BackStyle  = 0
522:             .ForeColor  = RGB(90, 90, 90)
523:             .Caption    = "Originador : "
524:         ENDWITH
525: 
526:         loc_cUsuario = ""
527:         IF TYPE("gc_4c_UsuarioLogado") = "C"
528:             loc_cUsuario = ALLTRIM(gc_4c_UsuarioLogado)
529:         ENDIF
530: 
531:         THIS.AddObject("txt_4c_TxtUsuario", "TextBox")
532:         WITH THIS.txt_4c_TxtUsuario
533:             .Top           = 115
534:             .Left          = 256
535:             .Width         = 96
536:             .Height        = 23
537:             .FontName      = "Tahoma"
538:             .FontSize      = 8
539:             .MaxLength     = 10

*-- Linhas 555 a 582:
555:         *    "Select Distinct resp From crSigCdVca Into Cursor Selecao" -
556:         *    SigCdVca.Resp char(20) eh o responsavel pelo titulo.
557:         *----------------------------------------------------------------------
558:         THIS.AddObject("lbl_4c_Label8", "Label")
559:         WITH THIS.lbl_4c_Label8
560:             .AutoSize   = .F.
561:             .Top        = 145
562:             .Left       = 178
563:             .Width      = 73
564:             .Height     = 15
565:             .FontName   = "Tahoma"
566:             .FontSize   = 8
567:             .FontItalic = .F.
568:             .Alignment  = 0
569:             .BackStyle  = 0
570:             .ForeColor  = RGB(90, 90, 90)
571:             .Caption    = "Respons" + CHR(225) + "vel : "
572:         ENDWITH
573: 
574:         THIS.AddObject("txt_4c_TxtUsuResp", "TextBox")
575:         WITH THIS.txt_4c_TxtUsuResp
576:             .Top           = 140
577:             .Left          = 256
578:             .Width         = 96
579:             .Height        = 23
580:             .FontName      = "Tahoma"
581:             .FontSize      = 8
582:             .MaxLength     = 20

*-- Linhas 595 a 622:
595:         *    "Select Distinct Deptos From crSigCdUsu Into Cursor Selecao" -
596:         *    SigCdUsu.Deptos char(10).
597:         *----------------------------------------------------------------------
598:         THIS.AddObject("lbl_4c_Label10", "Label")
599:         WITH THIS.lbl_4c_Label10
600:             .AutoSize   = .F.
601:             .Top        = 169
602:             .Left       = 170
603:             .Width      = 81
604:             .Height     = 15
605:             .FontName   = "Tahoma"
606:             .FontSize   = 8
607:             .FontItalic = .F.
608:             .Alignment  = 0
609:             .BackStyle  = 0
610:             .ForeColor  = RGB(90, 90, 90)
611:             .Caption    = "Departamento : "
612:         ENDWITH
613: 
614:         THIS.AddObject("txt_4c_TxtDptResp", "TextBox")
615:         WITH THIS.txt_4c_TxtDptResp
616:             .Top           = 165
617:             .Left          = 256
618:             .Width         = 96
619:             .Height        = 23
620:             .FontName      = "Tahoma"
621:             .FontSize      = 8
622:             .MaxLength     = 10

*-- Linhas 647 a 674:
647:         *    foco, e por isso nasce com Enabled = .F. e so exibe o valor
648:         *    default de THIS.this_oBusinessObject.this_nDigitoClasse.
649:         *----------------------------------------------------------------------
650:         THIS.AddObject("lbl_4c_Label3", "Label")
651:         WITH THIS.lbl_4c_Label3
652:             .AutoSize   = .F.
653:             .Top        = 194
654:             .Left       = 160
655:             .Width      = 91
656:             .Height     = 15
657:             .FontName   = "Tahoma"
658:             .FontSize   = 8
659:             .FontItalic = .F.
660:             .Alignment  = 0
661:             .BackStyle  = 0
662:             .ForeColor  = RGB(90, 90, 90)
663:             .Caption    = "Centro de Custo : "
664:         ENDWITH
665: 
666:         THIS.AddObject("txt_4c_Grupo", "TextBox")
667:         WITH THIS.txt_4c_Grupo
668:             .Top           = 191
669:             .Left          = 256
670:             .Width         = 80
671:             .Height        = 23
672:             .FontName      = "Tahoma"
673:             .FontSize      = 8
674:             .MaxLength     = 10

*-- Linhas 681 a 690:
681: 
682:         THIS.AddObject("txt_4c_Conta", "TextBox")
683:         WITH THIS.txt_4c_Conta
684:             .Top           = 191
685:             .Left          = 338
686:             .Width         = 80
687:             .Height        = 23
688:             .FontName      = "Tahoma"
689:             .FontSize      = 8
690:             .MaxLength     = 10

*-- Linhas 697 a 706:
697: 
698:         THIS.AddObject("txt_4c_DConta", "TextBox")
699:         WITH THIS.txt_4c_DConta
700:             .Top           = 191
701:             .Left          = 420
702:             .Width         = 228
703:             .Height        = 23
704:             .FontName      = "Tahoma"
705:             .FontSize      = 8
706:             .MaxLength     = 50

*-- Linhas 714 a 723:
714: 
715:         THIS.AddObject("txt_4c_Class3", "TextBox")
716:         WITH THIS.txt_4c_Class3
717:             .Top           = 191
718:             .Left          = 650
719:             .Width         = 27
720:             .Height        = 23
721:             .FontName      = "Tahoma"
722:             .FontSize      = 8
723:             .MaxLength     = 1

*-- Linhas 835 a 844:
835:             loc_oBusca.this_cCampoCodigo    = par_cCampo
836:             loc_oBusca.this_cCampoDescricao = par_cCampo
837:             loc_oBusca.this_cTitulo         = par_cTitulo
838:             loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = par_cTitulo
839:             loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = par_cTitulo
840:             loc_oBusca.mAddColuna(par_cCampo, "", par_cCampo)
841: 
842:             IF loc_oBusca.Mostrar()
843:                 loc_cResultado = loc_oBusca.cCodigoSelecionado
844:             ENDIF

*-- Linhas 1157 a 1175:
1157:     PROTECTED PROCEDURE ConfigurarBotoesAcao()
1158: 
1159:         *-- CmdProcessar (legado SIGCNTIT.CmdProcessar) - recarrega a grade
1160:         THIS.AddObject("cmd_4c_CmdProcessar", "CommandButton")
1161:         WITH THIS.cmd_4c_CmdProcessar
1162:             .Top             = 3
1163:             .Left            = 817
1164:             .Width           = 75
1165:             .Height          = 75
1166:             .FontName        = "Comic Sans MS"
1167:             .FontSize        = 8
1168:             .FontBold        = .T.
1169:             .FontItalic      = .T.
1170:             .Caption         = "\<Processar"
1171:             .Picture         = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
1172:             .DisabledPicture = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
1173:             .PicturePosition = 13
1174:             .Alignment       = 2
1175:             .ForeColor       = RGB(90, 90, 90)

*-- Linhas 1182 a 1200:
1182:         ENDWITH
1183: 
1184:         *-- CmdMovimento (legado SIGCNTIT.CmdMovimento) - abre o movimento do titulo
1185:         THIS.AddObject("cmd_4c_CmdMovimento", "CommandButton")
1186:         WITH THIS.cmd_4c_CmdMovimento
1187:             .Top             = 3
1188:             .Left            = 893
1189:             .Width           = 75
1190:             .Height          = 75
1191:             .FontName        = "Comic Sans MS"
1192:             .FontSize        = 8
1193:             .FontBold        = .T.
1194:             .FontItalic      = .T.
1195:             .Caption         = "\<Movimento"
1196:             .Picture         = gc_4c_CaminhoIcones + "geral_configuracao_60.jpg"
1197:             .DisabledPicture = gc_4c_CaminhoIcones + "geral_configuracao_60.jpg"
1198:             .PicturePosition = 13
1199:             .Alignment       = 2
1200:             .ForeColor       = RGB(90, 90, 90)

*-- Linhas 1207 a 1225:
1207:         ENDWITH
1208: 
1209:         *-- iDoc (legado SIGCNTIT.iDoc) - impressao do documento do titulo
1210:         THIS.AddObject("cmd_4c_IDoc", "CommandButton")
1211:         WITH THIS.cmd_4c_IDoc
1212:             .Top             = 3
1213:             .Left            = 969
1214:             .Width           = 75
1215:             .Height          = 75
1216:             .FontName        = "Comic Sans MS"
1217:             .FontSize        = 8
1218:             .FontBold        = .T.
1219:             .FontItalic      = .T.
1220:             .Caption         = "Im\<press" + CHR(227) + "o"
1221:             .Picture         = gc_4c_CaminhoIcones + "geral_impressora_normal_60.jpg"
1222:             .DisabledPicture = gc_4c_CaminhoIcones + "geral_impressora_normal_60.jpg"
1223:             .PicturePosition = 13
1224:             .Alignment       = 2
1225:             .ForeColor       = RGB(90, 90, 90)

*-- Linhas 1232 a 1250:
1232:         ENDWITH
1233: 
1234:         *-- btnExcel (legado SIGCNTIT.btnExcel) - exporta a grade para planilha
1235:         THIS.AddObject("cmd_4c_BtnExcel", "CommandButton")
1236:         WITH THIS.cmd_4c_BtnExcel
1237:             .Top             = 3
1238:             .Left            = 1045
1239:             .Width           = 75
1240:             .Height          = 75
1241:             .FontName        = "Comic Sans MS"
1242:             .FontSize        = 8
1243:             .FontBold        = .T.
1244:             .FontItalic      = .T.
1245:             .Caption         = "\<Excel"
1246:             .Picture         = gc_4c_CaminhoIcones + "geral_excel_60.jpg"
1247:             .DisabledPicture = gc_4c_CaminhoIcones + "geral_excel_60.jpg"
1248:             .PicturePosition = 13
1249:             .Alignment       = 2
1250:             .ForeColor       = RGB(90, 90, 90)

*-- Linhas 1262 a 1287:
1262:         *-- do tipo nao reconhecido pelo GeradorMapeamento).
1263:         THIS.AddObject("cmg_4c_Saida", "CommandGroup")
1264:         WITH THIS.cmg_4c_Saida
1265:             .Top         = 1
1266:             .Left        = 1120
1267:             .Width       = 84
1268:             .Height      = 108
1269:             .ButtonCount = 1
1270:             .BackStyle   = 0
1271:             .BorderStyle = 0
1272:             .Value       = 0
1273:             WITH .Buttons(1)
1274:                 .Top             = 2
1275:                 .Left            = 1
1276:                 .Width           = 75
1277:                 .Height          = 75
1278:                 .FontName        = "Comic Sans MS"
1279:                 .FontSize        = 8
1280:                 .FontBold        = .T.
1281:                 .FontItalic      = .T.
1282:                 .Caption         = "\<Sair"
1283:                 .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
1284:                 .PicturePosition = 13
1285:                 .ForeColor       = RGB(90, 90, 90)
1286:                 .BackColor       = RGB(255, 255, 255)
1287:                 .Themes          = .F.

*-- Linhas 1295 a 1306:
1295: 
1296:         *-- Handlers de Click dos botoes de acao (regra CLAUDE.md #8/BINDEVENT
1297:         *-- requer metodo PUBLIC - nenhum destes leva PROTECTED).
1298:         BINDEVENT(THIS.cmd_4c_CmdProcessar, "Click", THIS, "BtnProcessarClick")
1299:         BINDEVENT(THIS.cmd_4c_CmdMovimento, "Click", THIS, "BtnMovimentoClick")
1300:         BINDEVENT(THIS.cmd_4c_IDoc, "Click", THIS, "BtnImprimirClick")
1301:         BINDEVENT(THIS.cmd_4c_BtnExcel, "Click", THIS, "BtnExcelClick")
1302:         BINDEVENT(THIS.cmg_4c_Saida.Buttons(1), "Click", THIS, "BtnSairClick")
1303:     ENDPROC
1304: 
1305:     *==========================================================================
1306:     * ConfigurarPaginaLista - cria a grade de titulos (legado grdTitulos), que

*-- Linhas 1320 a 1329:
1320:         loc_oGrid = THIS.grd_4c_Dados
1321: 
1322:         WITH loc_oGrid
1323:             .Top                = 227
1324:             .Left               = 26
1325:             .Width              = 1146
1326:             .Height             = 428
1327:             .ColumnCount        = 15
1328:             .RowHeight          = 17
1329:             .ScrollBars         = 3

*-- Linhas 1453 a 1475:
1453:             .Column14.Width = 80
1454:             .Column15.Width = 80
1455: 
1456:             .Column1.Header1.Caption  = "Emp"
1457:             .Column2.Header1.Caption  = "T" + CHR(237) + "tulo"
1458:             .Column3.Header1.Caption  = "Emissor"
1459:             .Column4.Header1.Caption  = "Vencimento"
1460:             .Column5.Header1.Caption  = "Valor Original"
1461:             .Column6.Header1.Caption  = "Valor a Pagar"
1462:             .Column7.Header1.Caption  = "Moe"
1463:             .Column8.Header1.Caption  = "Tit. Banco"
1464:             .Column9.Header1.Caption  = "Dias"
1465:             .Column10.Header1.Caption = "Juros"
1466:             .Column11.Header1.Caption = "Conferente"
1467:             .Column12.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
1468:             .Column13.Header1.Caption = "Originador"
1469:             .Column14.Header1.Caption = "Departamento"
1470:             .Column15.Header1.Caption = "Respons" + CHR(225) + "vel"
1471:         ENDWITH
1472: 
1473:         *-- Legenda de cores do legado (cntLegenda): cancelado = vermelho,
1474:         *-- pago = verde, conferido = fundo bege, em atraso = fundo azul claro.
1475:         loc_cDinForeColor = "IIF(cursor_4c_Titulos.TitCancs = 1, RGB(255,0,0), " + ;

*-- Linhas 1593 a 1601:
1593:             THIS.this_oBusinessObject.this_nNumcs, THIS.this_oBusinessObject.this_cVOpers, ;
1594:             THIS.this_oBusinessObject.this_nNopers)
1595: 
1596:         THIS.cmd_4c_CmdMovimento.Enabled = (THIS.this_nCasoMovimento > 0)
1597:     ENDPROC
1598: 
1599:     *==========================================================================
1600:     * BtnProcessarClick - CmdProcessar.Click do legado: so recarrega a grade
1601:     * se o periodo de vencimento (Dt_inicial/Dt_final) estiver preenchido.

*-- Linhas 1631 a 1639:
1631:     PROCEDURE BtnMovimentoClick()
1632:         LOCAL loc_oForm, loc_oErro, loc_oBO
1633: 
1634:         IF !THIS.cmd_4c_CmdMovimento.Enabled
1635:             RETURN
1636:         ENDIF
1637: 
1638:         loc_oBO   = THIS.this_oBusinessObject
1639:         loc_oForm = .NULL.

*-- Linhas 1648 a 1656:
1648:                 *-- Ja gerou lancamento de estoque (SigMvCab)
1649:                 IF fChecaAcesso("SIGOPIND", "ALTMOV")
1650:                     loc_oForm = CREATEOBJECT("Formsigmvcab")
1651:                     THIS.cmd_4c_CmdMovimento.Enabled = .F.
1652:                 ELSE
1653:                     loc_oForm = CREATEOBJECT("FormSigMvExp", loc_oBO.this_cDopes, "C", ;
1654:                         loc_oBO.this_nNumes, loc_oBO.this_cEmps, .T.)
1655:                 ENDIF
1656: 

*-- Linhas 1773 a 1815:
1773:     * altos silenciosamente achatados.
1774:     *==========================================================================
1775:     PROTECTED PROCEDURE AplicarOrdemTabulacao()
1776:         *-- Bloco de filtros (TabIndex 1..18 do dump). lbl_4c_Label2 e
1777:         *-- txt_4c_TxtEmissor (6 e 7) tambem recebem o indice do legado mesmo
1778:         *-- ocultos: Visible = .F. ja os tira da navegacao, e manter o numero
1779:         *-- evita renumerar o resto quando o filtro for reativado.
1780:         THIS.lbl_4c_Label1.TabIndex        = 1
1781:         THIS.lbl_4c_Say1.TabIndex          = 2
1782:         THIS.txt_4c_Dt_inicial.TabIndex    = 3
1783:         THIS.lbl_4c_Say2.TabIndex          = 4
1784:         THIS.txt_4c_Dt_final.TabIndex      = 5
1785:         THIS.lbl_4c_Label2.TabIndex        = 6
1786:         THIS.txt_4c_TxtEmissor.TabIndex    = 7
1787:         THIS.lbl_4c_Label7.TabIndex        = 8
1788:         THIS.txt_4c_TxtUsuario.TabIndex    = 9
1789:         THIS.lbl_4c_Label8.TabIndex        = 10
1790:         THIS.txt_4c_TxtUsuResp.TabIndex    = 11
1791:         THIS.lbl_4c_Label10.TabIndex       = 12
1792:         THIS.txt_4c_TxtDptResp.TabIndex    = 13
1793:         THIS.lbl_4c_Label3.TabIndex        = 14
1794:         THIS.txt_4c_Grupo.TabIndex         = 15
1795:         THIS.txt_4c_Conta.TabIndex         = 16
1796:         THIS.txt_4c_DConta.TabIndex        = 17
1797:         *-- Get_class3 compartilha o ultimo indice do bloco: o campo nasce
1798:         *-- Enabled = .F. (regra do When = Return .F. do legado) e nunca
1799:         *-- entra na navegacao por TAB de verdade.
1800:         THIS.txt_4c_Class3.TabIndex        = 17
1801:         THIS.cnt_4c_Legenda.TabIndex       = 18
1802: 
1803:         THIS.cmd_4c_CmdProcessar.TabIndex  = 19
1804:         THIS.cmd_4c_BtnExcel.TabIndex      = 20
1805:         THIS.cmd_4c_IDoc.TabIndex          = 21
1806:         THIS.cmg_4c_Saida.TabIndex         = 22
1807:         THIS.grd_4c_Dados.TabIndex         = 23
1808:         *-- CmdMovimento compartilha o TabIndex 19 com CmdProcessar no dump;
1809:         *-- aplicado por ultimo para ficar imediatamente apos ele.
1810:         THIS.cmd_4c_CmdMovimento.TabIndex  = 19
1811:     ENDPROC
1812: 
1813:     *==========================================================================
1814:     * TornarControlesVisiveis - torna todos os controles visiveis
1815:     * recursivamente (Pages de PageFrame + Controls de Container).

*-- Linhas 1829 a 1837:
1829:             loc_oControl = par_oContainer.Controls(loc_i)
1830:             IF VARTYPE(loc_oControl) = "O"
1831:                 loc_lOcultoPorDesign = INLIST(UPPER(loc_oControl.Name), ;
1832:                     "LBL_4C_LABEL2", "TXT_4C_TXTEMISSOR")
1833: 
1834:                 IF PEMSTATUS(loc_oControl, "Visible", 5) AND !loc_lOcultoPorDesign
1835:                     loc_oControl.Visible = .T.
1836:                 ENDIF
1837:                 IF !loc_lOcultoPorDesign AND UPPER(loc_oControl.BaseClass) = "PAGEFRAME"


### BO (C:\4c\projeto\app\classes\SigCnTitBO.prg):
*============================================================================
* SigCnTitBO.prg - Business Object para Pesquisa Global de Titulos
*
* Form OPERACIONAL (consulta) - NAO eh CRUD de uma tabela unica.
* O resultado (cursor_4c_Titulos / legado crTitulos) vem de uma UNION de
* duas tabelas de movimento, filtradas por vencimento/usuario/grupo/conta:
*   - SigMvCpv (titulos a pagar)   - PK composta, alias 'a' no legado
*   - SigMvCcr (titulos a receber) - PK composta, alias 'a' no legado
*   - Join SigCdCli (emitente/contas), SigCdUsu (usuario alteracao),
*     SigOpOpe (operacao/juros)
*
* Como nao ha gravacao (Insert/Update/Delete) nesta tela, o comportamento
* padrao herdado de BusinessBase (recusar a operacao) ja eh o correto -
* nenhuma subclasse de Inserir()/Atualizar()/ExecutarExclusao() eh criada.
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
* Fase 2  : Metodos de negocio (busca de titulos, acesso a empresas, defaults
*           de usuario, disponibilidade do botao Movimento, exportacao Excel)
*           + CarregarDoCursor() / LimparDadosTitulo() / ObterChavePrimaria()
*           para o titulo da linha corrente da grade
*============================================================================

DEFINE CLASS SigCnTitBO AS BusinessBase

    *==========================================================================
    * Propriedades de filtro - espelham os campos de SIGCNTIT.Pagina.Filtros
    *==========================================================================
    this_dDataInicial    = {}    && Dt_inicial - inicio do periodo de vencimento
    this_dDataFinal      = {}    && Dt_final   - fim do periodo de vencimento
    this_cUsuario        = ""    && txtUsuario  - usuario que alterou/originou o titulo
    this_cResponsavel    = ""    && txtUsuResp  - responsavel pelo titulo
    this_cDepartamento   = ""    && txtDptResp  - departamento responsavel
    this_cGrupo          = ""    && getGrupo    - grupo da conta (sub-filtro de contas)
    this_cConta          = ""    && getConta    - conta (sub-filtro de contas)
    this_cDescConta      = ""    && getDConta   - descricao da conta (exibicao, somente leitura)
    this_nDigitoClasse   = 5     && Get_class3  - 1o digito da classe (agiliza a pesquisa)
    this_cEmpresasFiltro = ""    && multemps    - lista "('001','002',...)" das empresas que o usuario tem acesso

    *==========================================================================
    * Propriedades do TITULO CORRENTE - espelham, uma a uma, as colunas de
    * cursor_4c_Titulos (legado crTitulos) e sao preenchidas por
    * CarregarDoCursor() a partir da linha selecionada na grade.
    *
    * Os nomes repetem a grafia das colunas (inclusive o sufixo "s"), e o
    * prefixo segue o TIPO REAL conferido em docs/schema.sql:
    *   char -> this_c | numeric -> this_n | datetime -> this_d
    * As 4 colunas calculadas na propria query (Flags, Dias, Emissor, VlPagar)
    * e o literal Tipo (P/R) tambem entram, porque a grade e os botoes
    * Movimento/Impressao do legado leem direto dessas colunas.
    *==========================================================================
    this_cEmps         = ""    && a.Emps        char(3)       - empresa do titulo
    this_cTitulos      = ""    && a.Titulos     char(10)      - numero do titulo
    this_dVencs        = {}    && a.Vencs       datetime      - vencimento
    this_nValors       = 0     && a.Valors      numeric(11,2) - valor original
    this_nValPags      = 0     && a.ValPags     numeric(11,2) - valor pago
    this_cMoedas       = ""    && a.Moedas      char(3)       - moeda
    this_cCidChaves    = ""    && a.CidChaves   char(20)      - PK (this_cCampoChave)
    this_cEmpDopNcs    = ""    && a.EmpDopNcs   char(29)      - chave posicional Emps+Dopcs+Numcs
    this_cBGrupos      = ""    && a.bGrupos     char(10)      - grupo do departamento
    this_cBContas      = ""    && a.bContas     char(10)      - departamento responsavel
    this_cTipos        = ""    && a.Tipos       char(1)       - tipo do registro (filtrado = espaco)
    this_cPagos        = ""    && a.Pagos       char(1)       - marca de pago
    this_nFlags        = 0     && 0 AS Flags                  - coluna fixa da query legado
    this_cRclis        = ""    && b.Rclis       char(50)      - razao do emitente (Contems)
    this_dDatas        = {}    && a.Datas       datetime      - data de emissao
    this_cHist2s       = ""    && a.Hist2s      char(80)      - historico complementar
    this_nTitCancs     = 0     && a.TitCancs    numeric(1,0)  - 1 = titulo cancelado
    this_cUsuConfs     = ""    && a.UsuConfs    char(10)      - usuario conferente
    this_dDtConfs      = {}    && a.DtConfs     datetime      - data da conferencia
    this_nValocurs     = 0     && a.Valocurs    numeric(11,2) - valor na moeda corrente
    this_nNoperCancs   = 0     && a.NoperCancs  numeric(7,0)  - operacao do cancelamento
    this_cUsuAlts      = ""    && a.UsuAlts     char(10)      - usuario originador
    this_cTitBans      = ""    && a.TitBans     char(12)      - titulo no banco
    this_cNComps       = ""    && c.NComps      char(30)      - nome completo do usuario
    this_nNopers       = 0     && a.Nopers      numeric(7,0)  - numero da operacao
    this_nDias         = 0     && 9999 AS Dias                - recalculado: DATE() - vencimento
    this_cRcli2s       = ""    && d.Rclis       char(50)      - razao da conta (Contas)
    this_cJobs         = ""    && a.Jobs        char(10)      - job/centro
    this_nJuros        = 0     && o.Juros       numeric(4,2)  - percentual de juros da operacao
    this_nLancCCEs     = 0     && o.LancCCEs    numeric(1,0)  - 1 = emissor vem de d.Rclis
    this_cDopcs        = ""    && a.Dopcs       char(20)      - operacao de cobranca
    this_nNumcs        = 0     && a.Numcs       numeric(6,0)  - numero da cobranca
    this_cEmissor      = ""    && CASE ... AS Emissor         - emissor ja resolvido pela query
    this_nVlPagar      = 0     && Valors-ValPags AS VlPagar   - saldo a pagar
    this_cRContas      = ""    && a.rContas     char(10)      - responsavel
    this_cTipo         = ""    && P / R AS Tipo               - lado da UNION (Pagar/Receber)
    this_cDopes        = ""    && a.Dopes       char(20)      - operacao de emissao
    this_nNumes        = 0     && a.Numes       numeric(6,0)  - numero da emissao
    this_cVOpers       = ""    && a.VOpers      char(10)      - Emps(3) + numero da operacao(7)

    *-- Cache do ultimo "Select NDopes, RealPrevs From SigOpOpe" consultado por
    *-- ObterCasoMovimento() - evita reconsultar no Form quando ele precisar
    *-- do NDopes para outro fim.
    this_nNDopesOperacao    = 0
    this_nRealPrevsOperacao = 0

    *==========================================================================
    * Init - Inicializa o Business Object configurando tabela e chave primaria
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMvCpv"
            THIS.this_cCampoChave = "CidChaves"
            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * CapturarEmpresasAcesso - Monta THIS.this_cEmpresasFiltro com a lista
    * "('001','002',...)" das empresas ATIVAS que o usuario logado tem acesso.
    * Equivalente ao metodo "listaempresas" do legado (fAcessoEmpresa em modo
    * 'C' = check). Chamado pelo Form no Init e por BuscarTitulos() quando a
    * lista ainda nao foi montada.
    *==========================================================================
    PROCEDURE CapturarEmpresasAcesso()
        LOCAL loc_cSQL, loc_cLista, loc_cUsuario, loc_cTemp, loc_lResultado

        loc_lResultado = .F.
        loc_cLista     = ""
        loc_cTemp      = "cursor_4c_TitEmpTemp"
        loc_cUsuario   = IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cEmpresasFiltro = "('')"
            RETURN .F.
        ENDIF

        TRY
            loc_cSQL = "SELECT Cemps FROM SigCdEmp WHERE Ativas = 1"

            IF USED(loc_cTemp)
                USE IN (loc_cTemp)
            ENDIF

            IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) > 0
                SELECT (loc_cTemp)
                SCAN
                    IF VerificarAcessoEmpresa(loc_cUsuario, ALLTRIM(EVALUATE(loc_cTemp + ".Cemps")))
                        loc_cLista = loc_cLista + IIF(!EMPTY(loc_cLista), ",", "") + ;
                            EscaparSQL(ALLTRIM(EVALUATE(loc_cTemp + ".Cemps")))
                    ENDIF
                ENDSCAN
                USE IN (loc_cTemp)
            ENDIF

            THIS.this_cEmpresasFiltro = IIF(!EMPTY(loc_cLista), "(" + loc_cLista + ")", "('')")
            loc_lResultado = .T.
        CATCH TO loc_oErro
            THIS.this_cEmpresasFiltro = "('')"
            MsgErro(loc_oErro.Message, "Erro")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ObterResponsavelPadrao - Se o usuario informado tiver registro em
    * SigCdVca.Resp, devolve o proprio usuario (default de txtUsuResp no
    * legado); senao devolve "".
    *==========================================================================
    PROCEDURE ObterResponsavelPadrao(par_cUsuario)
        LOCAL loc_cResultado, loc_cUsuario, loc_cTemp

        loc_cResultado = ""
        loc_cUsuario   = ALLTRIM(IIF(VARTYPE(par_cUsuario) = "C", par_cUsuario, ""))
        loc_cTemp      = "cursor_4c_TitVcaTemp"

        IF EMPTY(loc_cUsuario) OR TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN loc_cResultado
        ENDIF

        TRY
            IF USED(loc_cTemp)
                USE IN (loc_cTemp)
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT Resp FROM SigCdVca WHERE Resp = " + ;
                    EscaparSQL(loc_cUsuario), loc_cTemp) > 0
                IF RECCOUNT(loc_cTemp) > 0
                    loc_cResultado = loc_cUsuario
                ENDIF
                USE IN (loc_cTemp)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            loc_cResultado = ""
        ENDTRY

        RETURN loc_cResultado
    ENDPROC

    *==========================================================================
    * ObterDepartamentoPadrao - Devolve o departamento (Deptos) do usuario
    * informado em SigCdUsu (ignorando usuarios inativos), ou "" se nao achar.
    *==========================================================================
    PROCEDURE ObterDepartamentoPadrao(par_cUsuario)
        LOCAL loc_cResultado, loc_cUsuario, loc_cTemp

        loc_cResultado = ""
        loc_cUsuario   = ALLTRIM(IIF(VARTYPE(par_cUsuario) = "C", par_cUsuario, ""))
        loc_cTemp      = "cursor_4c_TitUsuTemp"

        IF EMPTY(loc_cUsuario) OR TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN loc_cResultado
        ENDIF

        TRY
            IF USED(loc_cTemp)
                USE IN (loc_cTemp)
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT Deptos FROM SigCdUsu WHERE Usuarios = " + ;
                    EscaparSQL(loc_cUsuario) + " AND NOT cAtivos = " + EscaparSQL("N"), loc_cTemp) > 0
                IF RECCOUNT(loc_cTemp) > 0
                    loc_cResultado = TratarNulo(EVALUATE(loc_cTemp + ".Deptos"), "C")
                ENDIF
                USE IN (loc_cTemp)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            loc_cResultado = ""
        ENDTRY

        RETURN loc_cResultado
    ENDPROC

    *==========================================================================
    * MontarSqlTitulos (PROTECTED) - Monta UM lado da UNION ALL (SigMvCpv ou
    * SigMvCcr) da pesquisa de titulos, com os mesmos joins, filtros e colunas
    * calculadas do metodo "atualizagrade" do legado. Chamado so por
    * BuscarTitulos() - nunca pelo Form.
    *==========================================================================
    PROTECTED PROCEDURE MontarSqlTitulos(par_cTabela, par_cTipo, par_cDataIni, par_cDataFim, par_cFiltroComuns)
        LOCAL loc_cSQL, loc_cFiltroChave

        loc_cFiltroChave = ""
        IF !EMPTY(THIS.this_cConta) OR !EMPTY(THIS.this_cGrupo)
            loc_cFiltroChave = " AND a.cidchaves IN (" + ;
                "SELECT cidchaves FROM " + par_cTabela + " WHERE 0 = 0"
            IF !EMPTY(THIS.this_cConta)
                loc_cFiltroChave = loc_cFiltroChave + " AND scontas = " + EscaparSQL(ALLTRIM(THIS.this_cConta))
            ENDIF
            IF !EMPTY(THIS.this_cGrupo)
                loc_cFiltroChave = loc_cFiltroChave + " AND sGrupos = " + EscaparSQL(ALLTRIM(THIS.this_cGrupo))
            ENDIF
            loc_cFiltroChave = loc_cFiltroChave + ;
                " UNION ALL SELECT cidchaves FROM " + par_cTabela + " WHERE 0 = 0"
            IF !EMPTY(THIS.this_cConta)
                loc_cFiltroChave = loc_cFiltroChave + " AND contems = " + EscaparSQL(ALLTRIM(THIS.this_cConta))
            ENDIF
            IF !EMPTY(THIS.this_cGrupo)
                loc_cFiltroChave = loc_cFiltroChave + " AND grupems = " + EscaparSQL(ALLTRIM(THIS.this_cGrupo))
            ENDIF
            loc_cFiltroChave = loc_cFiltroChave + ")"
        ENDIF

        loc_cSQL = ;
            "SELECT a.Emps, a.Titulos, a.Vencs, a.Valors, a.ValPags, a.Moedas, a.CidChaves, a.EmpDopNcs, " + ;
            "a.bGrupos, a.bContas, a.Tipos, a.Pagos, 0 AS Flags, b.Rclis, a.Datas, a.Hist2s, a.TitCancs, " + ;
            "a.UsuConfs, a.DtConfs, a.Valocurs, a.NoperCancs, a.UsuAlts, a.TitBans, c.NComps, " + ;
            "a.Nopers, 9999 AS Dias, d.Rclis AS Rcli2s, a.Jobs, o.Juros, o.LancCCEs, a.Dopcs, a.Numcs, " + ;
            "CASE o.LancCCEs WHEN 1 THEN d.Rclis ELSE b.Rclis END AS Emissor, " + ;
            "a.Valors - a.ValPags AS VlPagar, a.rContas, " + EscaparSQL(par_cTipo) + " AS Tipo, " + ;
            "a.Dopes, a.Numes, a.VOpers " + ;
            "FROM " + par_cTabela + " a " + ;
            "LEFT JOIN SigCdCli b ON a.Contems = b.Iclis " + ;
            "LEFT JOIN SigCdCli d ON a.Contas = d.Iclis " + ;
            "LEFT JOIN SigCdUsu c ON a.UsuAlts = c.Usuarios " + ;
            "LEFT JOIN SigOpOpe o ON a.Dopcs = o.Dopes " + ;
            "WHERE a.Vencs BETWEEN " + par_cDataIni + " AND " + par_cDataFim + " " + ;
            "AND a.Opers = " + EscaparSQL("C") + " " + ;
            "AND a.Tipos = " + EscaparSQL(SPACE(1)) + ;
            par_cFiltroComuns + ;
            loc_cFiltroChave + ;
            " AND a.Emps IN " + THIS.this_cEmpresasFiltro

        RETURN loc_cSQL
    ENDPROC

    *==========================================================================
    * BuscarTitulos - Monta e executa a UNION ALL (SigMvCpv + SigMvCcr) com os
    * filtros atuais (this_dDataInicial/Final, this_cUsuario, this_cResponsavel,
    * this_cDepartamento, this_cGrupo, this_cConta, this_cEmpresasFiltro) e
    * popula cursor_4c_Titulos (alias do legado crTitulos), com os mesmos
    * indices por coluna usados pelos cliques de cabecalho da grade.
    *
    * Equivalente ao metodo "atualizagrade" do legado - chamado pelo Form no
    * Init e no clique de Processar.
    *==========================================================================
    PROCEDURE BuscarTitulos()
        LOCAL loc_cSQL, loc_cFiltroComuns, loc_cDataIni, loc_cDataFim
        LOCAL loc_cTemp, loc_lResultado, loc_lProsseguir

        loc_lResultado  = .F.
        loc_lProsseguir = .T.

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + ;
                "o dispon" + CHR(237) + "vel"
            RETURN .F.
        ENDIF

        IF EMPTY(THIS.this_cEmpresasFiltro)
            THIS.CapturarEmpresasAcesso()
        ENDIF

        loc_cDataIni = FormatarDataSQL(THIS.this_dDataInicial)
        loc_cDataFim = FormatarDataSQL(DATETIME(YEAR(THIS.this_dDataFinal), MONTH(THIS.this_dDataFinal), ;
            DAY(THIS.this_dDataFinal), 23, 59, 59))

        * -- Filtros comuns aos dois lados da UNION, so aplicados quando
        * -- preenchidos (equivalente ao Coalesce(Nullif(?param,''),coluna)
        * -- do legado - parametro vazio = filtro ignorado)
        loc_cFiltroComuns = ""
        IF !EMPTY(THIS.this_cUsuario)
            loc_cFiltroComuns = loc_cFiltroComuns + " AND a.usualts = " + EscaparSQL(ALLTRIM(THIS.this_cUsuario))
        ENDIF
        IF !EMPTY(THIS.this_cDepartamento)
            loc_cFiltroComuns = loc_cFiltroComuns + " AND a.bcontas = " + EscaparSQL(ALLTRIM(THIS.this_cDepartamento))
        ENDIF
        IF !EMPTY(THIS.this_cResponsavel)
            loc_cFiltroComuns = loc_cFiltroComuns + " AND a.rcontas = " + EscaparSQL(ALLTRIM(THIS.this_cResponsavel))
        ENDIF

        loc_cSQL = THIS.MontarSqlTitulos("SigMvCpv", "P", loc_cDataIni, loc_cDataFim, loc_cFiltroComuns) + ;
            " UNION ALL " + ;
            THIS.MontarSqlTitulos("SigMvCcr", "R", loc_cDataIni, loc_cDataFim, loc_cFiltroComuns)

        loc_cTemp = "cursor_4c_TitulosTemp"

        TRY
            IF USED(loc_cTemp)
                USE IN (loc_cTemp)
            ENDIF

            IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) < 0
                THIS.this_cMensagemErro = "Erro ao buscar t" + CHR(237) + "tulos: " + CapturarErroSQL()
                MsgErro(THIS.this_cMensagemErro, "Erro SQL")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                IF USED("cursor_4c_Titulos")
                    SELECT cursor_4c_Titulos
                    ZAP
                    APPEND FROM DBF(loc_cTemp)
                ELSE
                    SELECT * FROM (loc_cTemp) INTO CURSOR cursor_4c_Titulos READWRITE
                ENDIF

                USE IN (loc_cTemp)

                SELECT cursor_4c_Titulos
                REPLACE ALL dias WITH DATE() - TTOD(vencs)

                INDEX ON emps     TAG emps
                INDEX ON titulos  TAG titulos
                INDEX ON emissor  TAG emissor
                INDEX ON vencs    TAG vencimento
                INDEX ON valors   TAG vlorig
                INDEX ON vlpagar  TAG vlpagar
                INDEX ON moedas   TAG moeda
                INDEX ON titbans  TAG titbanco
                INDEX ON dias     TAG dias
                INDEX ON usuconfs TAG conferente
                INDEX ON dopcs    TAG operacao

                GO TOP IN cursor_4c_Titulos

                loc_lResultado = .T.
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em BuscarTitulos")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ExisteChaveEmTabela (PROTECTED) - Checa (via SELECT CidChaves) se existe
    * algum registro em par_cTabela cuja coluna par_cColunaChave bate com
    * par_cValor. Usado por VerificarMovimentoDisponivel() para os 4 criterios
    * de "ja anexado" do legado (SigCdPgr/SigMvCab/SigPrCtb/SigCdNec).
    *==========================================================================
    PROTECTED PROCEDURE ExisteChaveEmTabela(par_cTabela, par_cColunaChave, par_cValor)
        LOCAL loc_cTemp, loc_lExiste

        loc_cTemp   = "cursor_4c_TitAchouTemp"
        loc_lExiste = .F.

        IF USED(loc_cTemp)
            USE IN (loc_cTemp)
        ENDIF

        IF SQLEXEC(gnConnHandle, "SELECT CidChaves FROM " + par_cTabela + " WHERE " + ;
                par_cColunaChave + " = " + EscaparSQL(par_cValor), loc_cTemp) > 0
            loc_lExiste = (RECCOUNT(loc_cTemp) > 0)
            USE IN (loc_cTemp)
        ENDIF

        RETURN loc_lExiste
    ENDPROC

    *==========================================================================
    * VerificarMovimentoDisponivel - Repete os criterios do AfterRowColChange
    * do legado que habilitam o botao Movimento para o titulo corrente da
    * grade: ja gerado em SigCdPgr/SigMvCab, acesso liberado por operacao,
    * cheque emitido (SigCqChm) ou lancamento de contabilidade/necessidade de
    * caixa (SigPrCtb/SigCdNec). Parametros vem direto das colunas da linha
    * selecionada em cursor_4c_Titulos (Emps, Dopes, Numes, Dopcs, Numcs,
    * VOpers, Nopers).
    *==========================================================================
    PROCEDURE VerificarMovimentoDisponivel(par_cEmps, par_cDopes, par_nNumes, par_cDopcs, par_nNumcs, ;
            par_cVopers, par_nNopers)
        LOCAL loc_lAnexado, loc_cChaveNum, loc_cEmpOperacao, loc_nNumOperacao
        LOCAL loc_cTemp, loc_nNDopes

        loc_lAnexado = .F.

        IF !fChecaAcesso("SIGCNTIT", "MOVIMENTO")
            RETURN .F.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN .F.
        ENDIF

        loc_cChaveNum    = PADR(ALLTRIM(par_cEmps), 3) + PADR(ALLTRIM(par_cDopes), 20) + STR(par_nNumes, 6)
        loc_cEmpOperacao = LEFT(par_cVopers, 3)
        loc_nNumOperacao = VAL(PADL(ALLTRIM(SUBSTR(par_cVopers, 4)), 7))
        loc_cTemp        = "cursor_4c_TitAchouTemp"
        loc_nNDopes      = 0

        TRY
            IF USED("cursor_4c_TitOpeTemp")
                USE IN cursor_4c_TitOpeTemp
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT NDopes, RealPrevs FROM SigOpOpe WHERE Dopes = " + ;
                    EscaparSQL(ALLTRIM(par_cDopcs)), "cursor_4c_TitOpeTemp") > 0
                IF RECCOUNT("cursor_4c_TitOpeTemp") > 0
                    loc_nNDopes = NVL(cursor_4c_TitOpeTemp.NDopes, 0)
                ENDIF
                USE IN cursor_4c_TitOpeTemp
            ENDIF

            * -- 1) Ja gerou pagamento/recebimento (SigCdPgr)
            loc_lAnexado = THIS.ExisteChaveEmTabela("SigCdPgr", "EmpDopNums", loc_cChaveNum)

            * -- 2) Ja gerou lancamento contabil (SigMvCab)
            IF !loc_lAnexado
                loc_lAnexado = THIS.ExisteChaveEmTabela("SigMvCab", "EmpDopNums", loc_cChaveNum)
            ENDIF

            * -- 3) Acesso liberado para a operacao especifica
            IF !loc_lAnexado
                IF fChecaAcesso("C" + PADL(TRANSFORM(loc_nNDopes), 8, "0")) AND ;
                        !EMPTY(ALLTRIM(par_cEmps)) AND !EMPTY(ALLTRIM(par_cDopcs)) AND par_nNumcs != 0
                    loc_lAnexado = .T.
                ENDIF
            ENDIF

            * -- 4) Cheque emitido para a operacao (SigCqChm)
            IF !loc_lAnexado
                IF USED(loc_cTemp)
                    USE IN (loc_cTemp)
                ENDIF
                IF SQLEXEC(gnConnHandle, "SELECT CidChaves FROM SigCqChm WHERE Emps = " + ;
                        EscaparSQL(loc_cEmpOperacao) + " AND Numos = " + TRANSFORM(loc_nNumOperacao), loc_cTemp) > 0
                    loc_lAnexado = (RECCOUNT(loc_cTemp) > 0)
                    USE IN (loc_cTemp)
                ENDIF
            ENDIF

            * -- 5) Lancamento de contabilidade (SigPrCtb)
            IF !loc_lAnexado
                loc_lAnexado = THIS.ExisteChaveEmTabela("SigPrCtb", "EmpDopNums", loc_cChaveNum)
            ENDIF

            * -- 6) Necessidade de caixa (SigCdNec) - chave com largura diferente (EmpDnPs)
            IF !loc_lAnexado
                loc_lAnexado = THIS.ExisteChaveEmTabela("SigCdNec", "EmpDnPs", ;
                    PADR(ALLTRIM(par_cEmps), 3) + PADR(ALLTRIM(par_cDopes), 20) + STR(par_nNumes, 10))
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em VerificarMovimentoDisponivel")
            loc_lAnexado = .F.
        ENDTRY

        RETURN loc_lAnexado
    ENDPROC

    *==========================================================================
    * ObterCasoMovimento - MESMOS 6 criterios de VerificarMovimentoDisponivel/
    * AfterRowColChange, mas devolve QUAL deles bateu (na mesma ordem de
    * prioridade do Case do CmdMovimento.Click legado), para o Form decidir
    * qual tela de destino abrir:
    *
    *   0 = nenhum (botao Movimento fica desabilitado)
    *   1 = SigCdPgr    - ja gerou pagamento/recebimento
    *   2 = SigMvCab    - ja gerou lancamento de estoque
    *   3 = acesso liberado por operacao (Dopcs/Numcs preenchidos)
    *   4 = SigCqChm    - cheque emitido para a operacao
    *   5 = SigPrCtb    - lancamento de contabilidade
    *   6 = SigCdNec    - necessidade de caixa
    *
    * this_nNDopesOperacao/this_nRealPrevsOperacao ficam cacheados para quem
    * precisar deles sem reconsultar SigOpOpe (ex.: tela de destino do caso 3).
    *==========================================================================
    PROCEDURE ObterCasoMovimento(par_cEmps, par_cDopes, par_nNumes, par_cDopcs, par_nNumcs, ;
            par_cVopers, par_nNopers)
        LOCAL loc_nCaso, loc_cChaveNum, loc_cEmpOperacao, loc_nNumOperacao
        LOCAL loc_cTemp, loc_nNDopes, loc_oErro

        loc_nCaso = 0
        THIS.this_nNDopesOperacao    = 0
        THIS.this_nRealPrevsOperacao = 0

        IF !fChecaAcesso("SIGCNTIT", "MOVIMENTO")
            RETURN 0
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN 0
        ENDIF

        loc_cChaveNum    = PADR(ALLTRIM(par_cEmps), 3) + PADR(ALLTRIM(par_cDopes), 20) + STR(par_nNumes, 6)
        loc_cEmpOperacao = LEFT(par_cVopers, 3)
        loc_nNumOperacao = VAL(PADL(ALLTRIM(SUBSTR(par_cVopers, 4)), 7))
        loc_cTemp        = "cursor_4c_TitAchouTemp"
        loc_nNDopes      = 0

        TRY
            IF USED("cursor_4c_TitOpeTemp")
                USE IN cursor_4c_TitOpeTemp
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT NDopes, RealPrevs FROM SigOpOpe WHERE Dopes = " + ;
                    EscaparSQL(ALLTRIM(par_cDopcs)), "cursor_4c_TitOpeTemp") > 0
                IF RECCOUNT("cursor_4c_TitOpeTemp") > 0
                    loc_nNDopes = NVL(cursor_4c_TitOpeTemp.NDopes, 0)
                    THIS.this_nRealPrevsOperacao = NVL(cursor_4c_TitOpeTemp.RealPrevs, 0)
                ENDIF
                USE IN cursor_4c_TitOpeTemp
            ENDIF
            THIS.this_nNDopesOperacao = loc_nNDopes

            * -- 1) Ja gerou pagamento/recebimento (SigCdPgr)
            IF THIS.ExisteChaveEmTabela("SigCdPgr", "EmpDopNums", loc_cChaveNum)
                loc_nCaso = 1
            ENDIF

            * -- 2) Ja gerou lancamento contabil (SigMvCab)
            IF loc_nCaso = 0 AND THIS.ExisteChaveEmTabela("SigMvCab", "EmpDopNums", loc_cChaveNum)
                loc_nCaso = 2
            ENDIF

            * -- 3) Acesso liberado para a operacao especifica
            IF loc_nCaso = 0
                IF fChecaAcesso("C" + PADL(TRANSFORM(loc_nNDopes), 8, "0")) AND ;
                        !EMPTY(ALLTRIM(par_cEmps)) AND !EMPTY(ALLTRIM(par_cDopcs)) AND par_nNumcs != 0
                    loc_nCaso = 3
                ENDIF
            ENDIF

            * -- 4) Cheque emitido para a operacao (SigCqChm)
            IF loc_nCaso = 0
                IF USED(loc_cTemp)
                    USE IN (loc_cTemp)
                ENDIF
                IF SQLEXEC(gnConnHandle, "SELECT CidChaves FROM SigCqChm WHERE Emps = " + ;
                        EscaparSQL(loc_cEmpOperacao) + " AND Numos = " + TRANSFORM(loc_nNumOperacao), loc_cTemp) > 0
                    IF RECCOUNT(loc_cTemp) > 0
                        loc_nCaso = 4
                    ENDIF
                    USE IN (loc_cTemp)
                ENDIF
            ENDIF

            * -- 5) Lancamento de contabilidade (SigPrCtb)
            IF loc_nCaso = 0 AND THIS.ExisteChaveEmTabela("SigPrCtb", "EmpDopNums", loc_cChaveNum)
                loc_nCaso = 5
            ENDIF

            * -- 6) Necessidade de caixa (SigCdNec) - chave com largura diferente (EmpDnPs)
            IF loc_nCaso = 0 AND THIS.ExisteChaveEmTabela("SigCdNec", "EmpDnPs", ;
                    PADR(ALLTRIM(par_cEmps), 3) + PADR(ALLTRIM(par_cDopes), 20) + STR(par_nNumes, 10))
                loc_nCaso = 6
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em ObterCasoMovimento")
            loc_nCaso = 0
        ENDTRY

        RETURN loc_nCaso
    ENDPROC

    *==========================================================================
    * ExportarParaExcel - Exporta o cursor_4c_Titulos corrente para o arquivo
    * informado (XLS binario quando a extensao eh .xls, senao delimitado por
    * ';'), equivalente ao btnExcel.Click do legado. O nome/caminho do arquivo
    * (PutFile) e a validacao de pasta (fVerificaPasta) sao responsabilidade
    * do Form - esta camada so recebe o caminho ja resolvido.
    *==========================================================================
    PROCEDURE ExportarParaExcel(par_cCaminhoArquivo)
        LOCAL loc_lResultado, loc_cExtensao

        loc_lResultado = .F.

        IF VARTYPE(par_cCaminhoArquivo) != "C" OR EMPTY(par_cCaminhoArquivo)
            RETURN .F.
        ENDIF

        IF !USED("cursor_4c_Titulos")
            THIS.this_cMensagemErro = "N" + CHR(227) + "o h" + CHR(225) + " dados para exportar"
            RETURN .F.
        ENDIF

        TRY
            SELECT cursor_4c_Titulos
            loc_cExtensao = LOWER(ALLTRIM(JUSTEXT(par_cCaminhoArquivo)))

            IF loc_cExtensao == "xls"
                COPY TO (par_cCaminhoArquivo) TYPE XL5
            ELSE
                COPY TO (par_cCaminhoArquivo) DELIMITED WITH "" WITH CHARACTER ";"
            ENDIF

            loc_lResultado = FILE(par_cCaminhoArquivo)
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message, "Erro ao Exportar")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - Carrega nas propriedades this_* o TITULO da linha
    * corrente do cursor informado (default: cursor_4c_Titulos, o alias que
    * BuscarTitulos() popula e que a grade usa como RecordSource).
    *
    * Sobrescreve o metodo homonimo de BusinessBase, que eh PUBLIC - por isso
    * NAO leva PROTECTED: o Form chama este metodo de fora, no
    * AfterRowColChange da grade (CLAUDE.md regra #51).
    *
    * Equivale ao bloco "lcEmpr = crTitulos.Emps / lcDope = crTitulos.Dopes /
    * lnNume = crTitulos.Numes / ..." repetido no AfterRowColChange, no
    * CmdMovimento.Click e no iDoc.Click do legado: em vez de reler o cursor em
    * cada handler, a linha corrente eh materializada aqui uma unica vez.
    *
    * Parametros: par_cAliasCursor - alias de origem (opcional)
    * Retorno   : .T. se carregou uma linha; .F. se o alias nao existe, esta
    *             vazio ou o ponteiro esta fora de registro (BOF/EOF).
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_cAlias, loc_nAreaAnterior, loc_lResultado

        loc_lResultado = .F.

        loc_cAlias = IIF(VARTYPE(par_cAliasCursor) = "C" AND !EMPTY(par_cAliasCursor), ;
            ALLTRIM(par_cAliasCursor), "cursor_4c_Titulos")

        *-- Guardas ANTES do TRY: sem alias aberto, sem linha, ou com o ponteiro
        *-- fora de registro, nao ha o que carregar. Os RETURN ficam FORA do
        *-- TRY/CATCH (CLAUDE.md regra #1) e a limpeza evita que o Form siga
        *-- exibindo os dados do titulo ANTERIOR.
        IF !USED(loc_cAlias)
            THIS.LimparDadosTitulo()
            RETURN .F.
        ENDIF

        IF RECCOUNT(loc_cAlias) = 0 OR EOF(loc_cAlias) OR BOF(loc_cAlias)
            THIS.LimparDadosTitulo()
            RETURN .F.
        ENDIF

        loc_nAreaAnterior = SELECT()

        TRY
            *-- SELECT (alias) e campos SEM prefixo: a sintaxe "campo"
            *-- NAO existe em VFP9 e gera "Function name is missing )".
            SELECT (loc_cAlias)

            THIS.this_cEmps       = ALLTRIM(TratarNulo(Emps, ""))
            THIS.this_cTitulos    = ALLTRIM(TratarNulo(Titulos, ""))
            THIS.this_dVencs      = ConverterParaData(Vencs)
            THIS.this_nValors     = TratarNulo(Valors, 0)
            THIS.this_nValPags    = TratarNulo(ValPags, 0)
            THIS.this_cMoedas     = ALLTRIM(TratarNulo(Moedas, ""))
            THIS.this_cCidChaves  = ALLTRIM(TratarNulo(CidChaves, ""))
            THIS.this_cEmpDopNcs  = TratarNulo(EmpDopNcs, "")
            THIS.this_cBGrupos    = ALLTRIM(TratarNulo(bGrupos, ""))
            THIS.this_cBContas    = ALLTRIM(TratarNulo(bContas, ""))
            THIS.this_cTipos      = TratarNulo(Tipos, "")
            THIS.this_cPagos      = TratarNulo(Pagos, "")
            THIS.this_nFlags      = TratarNulo(Flags, 0)
            THIS.this_cRclis      = ALLTRIM(TratarNulo(Rclis, ""))
            THIS.this_dDatas      = ConverterParaData(Datas)
            THIS.this_cHist2s     = ALLTRIM(TratarNulo(Hist2s, ""))
            THIS.this_nTitCancs   = TratarNulo(TitCancs, 0)
            THIS.this_cUsuConfs   = ALLTRIM(TratarNulo(UsuConfs, ""))
            THIS.this_dDtConfs    = ConverterParaData(DtConfs)
            THIS.this_nValocurs   = TratarNulo(Valocurs, 0)
            THIS.this_nNoperCancs = TratarNulo(NoperCancs, 0)
            THIS.this_cUsuAlts    = ALLTRIM(TratarNulo(UsuAlts, ""))
            THIS.this_cTitBans    = ALLTRIM(TratarNulo(TitBans, ""))
            THIS.this_cNComps     = ALLTRIM(TratarNulo(NComps, ""))
            THIS.this_nNopers     = TratarNulo(Nopers, 0)
            THIS.this_nDias       = TratarNulo(Dias, 0)
            THIS.this_cRcli2s     = ALLTRIM(TratarNulo(Rcli2s, ""))
            THIS.this_cJobs       = ALLTRIM(TratarNulo(Jobs, ""))
            THIS.this_nJuros      = TratarNulo(Juros, 0)
            THIS.this_nLancCCEs   = TratarNulo(LancCCEs, 0)
            THIS.this_cDopcs      = ALLTRIM(TratarNulo(Dopcs, ""))
            THIS.this_nNumcs      = TratarNulo(Numcs, 0)
            THIS.this_cEmissor    = ALLTRIM(TratarNulo(Emissor, ""))
            THIS.this_nVlPagar    = TratarNulo(VlPagar, 0)
            THIS.this_cRContas    = ALLTRIM(TratarNulo(rContas, ""))
            THIS.this_cTipo       = ALLTRIM(TratarNulo(Tipo, ""))
            THIS.this_cDopes      = ALLTRIM(TratarNulo(Dopes, ""))
            THIS.this_nNumes      = TratarNulo(Numes, 0)

            *-- VOpers eh POSICIONAL: o legado le Left(VOpers,3) como empresa e
            *-- Substr(VOpers,4) como numero da operacao. ALLTRIM aqui quebraria
            *-- esse fatiamento (CLAUDE.md regra #42), por isso fica sem.
            THIS.this_cVOpers     = TratarNulo(VOpers, "")

            loc_lResultado = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em CarregarDoCursor")
            loc_lResultado = .F.
        ENDTRY

        IF loc_nAreaAnterior > 0
            SELECT (loc_nAreaAnterior)
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * LimparDadosTitulo - Zera as propriedades do titulo corrente, para que o
    * Form nunca exiba nem reaproveite os dados da linha ANTERIOR quando a
    * grade fica sem registro selecionado (grade vazia ou ponteiro em EOF).
    *
    * Metodo PROPRIO desta classe - NAO sobrescreve o LimparDados() de
    * BusinessBase, que zera os campos de um registro em edicao; aqui nao ha
    * edicao, apenas a linha de consulta corrente.
    *==========================================================================
    PROCEDURE LimparDadosTitulo()
        THIS.this_cEmps       = ""
        THIS.this_cTitulos    = ""
        THIS.this_dVencs      = {}
        THIS.this_nValors     = 0
        THIS.this_nValPags    = 0
        THIS.this_cMoedas     = ""
        THIS.this_cCidChaves  = ""
        THIS.this_cEmpDopNcs  = ""
        THIS.this_cBGrupos    = ""
        THIS.this_cBContas    = ""
        THIS.this_cTipos      = ""
        THIS.this_cPagos      = ""
        THIS.this_nFlags      = 0
        THIS.this_cRclis      = ""
        THIS.this_dDatas      = {}
        THIS.this_cHist2s     = ""
        THIS.this_nTitCancs   = 0
        THIS.this_cUsuConfs   = ""
        THIS.this_dDtConfs    = {}
        THIS.this_nValocurs   = 0
        THIS.this_nNoperCancs = 0
        THIS.this_cUsuAlts    = ""
        THIS.this_cTitBans    = ""
        THIS.this_cNComps     = ""
        THIS.this_nNopers     = 0
        THIS.this_nDias       = 0
        THIS.this_cRcli2s     = ""
        THIS.this_cJobs       = ""
        THIS.this_nJuros      = 0
        THIS.this_nLancCCEs   = 0
        THIS.this_cDopcs      = ""
        THIS.this_nNumcs      = 0
        THIS.this_cEmissor    = ""
        THIS.this_nVlPagar    = 0
        THIS.this_cRContas    = ""
        THIS.this_cTipo       = ""
        THIS.this_cDopes      = ""
        THIS.this_nNumes      = 0
        THIS.this_cVOpers     = ""

        RETURN .T.
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria (PROTECTED) - Devolve a chave do titulo corrente para
    * o RegistrarAuditoria() de BusinessBase.
    *
    * Fica PROTECTED porque eh assim que a classe base a declara: metodo
    * protegido em QUALQUER nivel da heranca nao pode ser chamado de fora
    * (CLAUDE.md regra #51), e so a propria base o chama.
    *
    * A PK configurada no Init eh CidChaves (char(20)). Quando ela nao esta
    * carregada, cai na chave POSICIONAL EmpDopNcs char(29), montada com PADR
    * nas larguras do schema - Emps(3) + Dopcs(20) + Numcs(6) = 29. NUNCA usar
    * ALLTRIM nas PARTES: o padding FAZ PARTE da chave (CLAUDE.md regra #42);
    * o ALLTRIM final, na chave inteira, eh inofensivo.
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave

        loc_cChave = ALLTRIM(THIS.this_cCidChaves)

        IF EMPTY(loc_cChave)
            IF !EMPTY(THIS.this_cEmpDopNcs)
                loc_cChave = ALLTRIM(THIS.this_cEmpDopNcs)
            ELSE
                loc_cChave = ALLTRIM(PADR(THIS.this_cEmps, 3) + ;
                    PADR(THIS.this_cDopcs, 20) + ;
                    STR(THIS.this_nNumcs, 6))
            ENDIF
        ENDIF

        RETURN loc_cChave
    ENDPROC

ENDDEFINE

