# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (5)
- [GRID-SQLEXEC] SQLEXEC grava direto no cursor 'cursor_4c_Dados' que eh RecordSource de um Grid. Isso DESTROI as colunas do Grid! SOLUCAO: SQLEXEC em cursor temporario (ex: 'cursor_4c_DadosTemp'), depois ZAP + APPEND FROM DBF() no cursor original.
- [GRID-HEADER] Header Caption 'Código' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Produto, Quantidade, Observação, Tipo Material, Número O.S., Usuário, Peso. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Data' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Produto, Quantidade, Observação, Tipo Material, Número O.S., Usuário, Peso. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Grupo' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Produto, Quantidade, Observação, Tipo Material, Número O.S., Usuário, Peso. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Conta' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Produto, Quantidade, Observação, Tipo Material, Número O.S., Usuário, Peso. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.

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

### FORM (C:\4c\projeto\app\forms\cadastros\FormSigLcPes.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (2250 linhas total):

*-- Linhas 15 a 23:
15: *   - cnt_4c_Botoes recebe os 5 botoes CRUD (Incluir/Visualizar/Alterar/
16: *     Excluir/Buscar - legado: Grupo_op.Inserir/Consultar/Alterar/Excluir/
17: *     procurar), layout canonico do framework (CLAUDE.md regra #10).
18: *   - cnt_4c_Saida + cmd_4c_Encerrar (canonico - regra #10; o legado tem
19: *     Grupo_Saida.SAIR em posicao propria, IGNORADA de proposito).
20: *   - grd_4c_Lista: a Pagina Lista do legado NAO lista os itens de
21: *     SigCdPsi (entidade do BO) e sim as SESSOES de pesagem (SigCdPsc) -
22: *     a grade e as colunas vem do AddCursor/pColuna do Init legado
23: *     (CLAUDE.md regra #35), nao do BO. Colunas: Codigos/Datas/Grupos/

*-- Linhas 57 a 82:
57: *     como outras integracoes de hardware do legado (CLAUDE.md: funcoes
58: *     "nao portadas").
59: *   - Label1 "Itens da Pesagem" + grd_4c_Itens (fwgrade1 no legado): grid
60: *     de edicao em memoria dos itens da sessao, ligado a cursor_4c_Itens
61: *     (cursor local, equivalente ao xPesaI legado - NAO e SQL, por isso
62: *     pode ser criado aqui, ao contrario do cursor_4c_Dados de Page1 -
63: *     regra #41). Colunas/ordem/headers transcritos do fwgrade1.montagrades
64: *     do legado (Produto/Quantidade/Peso/Tipo Material/N.O.S./Observacao/
65: *     Usuario - ColumnOrder customizado). Valid de cada coluna (lookup de
66: *     produto/tipo de operacao, cadeia de validacao de O.S.) fica para
67: *     Fase 7/8 - aqui so a estrutura (regra #46: a lookup de celula vai no
68: *     Valid do TextBox da coluna, nunca em AfterRowColChange).
69: *   - btnExcluir (legado: "Apaga Tudo" - limpa a grade de itens) - criado
70: *     aqui visualmente; o Click fica para Fase 7/8.
71: *   - cnt_4c_BotoesAcao recebe cmd_4c_Confirmar/cmd_4c_Cancelar (layout
72: *     canonico do framework - docs/framework_frmcadastro_layout.md).
73: *
74: * FASE 7/8 - Form: Eventos Principais (Botoes CRUD da Pagina Lista)
75: *   - BtnIncluirClick/BtnVisualizarClick/BtnAlterarClick/BtnExcluirClick
76: *     (PUBLIC - regra #17) + BINDEVENT no Click dos 4 botoes correspondentes
77: *     de cnt_4c_Botoes (cmd_4c_Buscar/procurar fica para a Fase 8/8).
78: *   - Transcritos de Pagina.Lista.Grupo_op.Click (CommandGroup de 5 opcoes
79: *     do legado: Inserir=1/Consultar=2/Alterar=3/Excluir=4/procurar=5), via
80: *     o nucleo comum ProcessarOpcaoCrud(): exige sessao selecionada na
81: *     grade para Alterar/Excluir/Visualizar; bloqueia Alterar/Excluir por
82: *     Fechamento de Balanco (ProcBals) e por periodo contra SigCdFcx+

*-- Linhas 138 a 158:
138:     this_nCodigoSessao    = 0
139:     this_cCidchavesSessao = ""
140:     this_cEmpsSessao      = ""
141: 
142:     *-- "Ant*" do legado (ThisForm.AntDtIni/AntDtFin/AntEmpr) - ultimo filtro
143:     *-- usado para popular cursor_4c_Dados; compara no LostFocus de Dt_final
144:     *-- (legado) para so reconsultar quando o filtro de fato mudou.
145:     this_dUltimoDtIni     = {}
146:     this_dUltimoDtFin     = {}
147:     this_cUltimoEmpFiltro = ""
148: 
149:     *===========================================================================
150:     * Init - Inicializa o formulario
151:     * REGRA CRITICA: Apenas RETURN DODEFAULT()
152:     * FormBase.Init() ja chama InicializarForm() - NAO duplicar a chamada!
153:     *===========================================================================
154:     PROCEDURE Init()
155:         RETURN DODEFAULT()
156:     ENDPROC
157: 
158:     *===========================================================================

*-- Linhas 202 a 221:
202: 
203:         WITH THIS.pgf_4c_Paginas
204:             .PageCount = 2
205:             .Top       = -29
206:             .Left      = 0
207:             .Width     = THIS.Width
208:             .Height    = THIS.Height + 29
209:             .Tabs      = .F.
210:             .Visible   = .T.
211: 
212:             .Page1.Caption   = "Lista"
213:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
214:             .Page1.BackColor = RGB(255, 255, 255)
215: 
216:             .Page2.Caption   = "Dados"
217:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
218:             .Page2.BackColor = RGB(255, 255, 255)
219:         ENDWITH
220: 
221:         THIS.ConfigurarPaginaLista()

*-- Linhas 237 a 274:
237:         *-- Container Cabecalho (cntSombra no legado) - CLAUDE.md regra #11
238:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
239:         WITH loc_oPagina.cnt_4c_Cabecalho
240:             .Top         = 29
241:             .Left        = 0
242:             .Width       = THIS.Width
243:             .Height      = 80
244:             .BackColor   = RGB(100, 100, 100)
245:             .BorderWidth = 0
246:             .Visible     = .T.
247:         ENDWITH
248: 
249:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
250:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
251:             .Caption   = THIS.Caption
252:             .Top       = 15
253:             .Left      = 10
254:             .Width     = 769
255:             .Height    = 40
256:             .FontName  = "Tahoma"
257:             .FontSize  = 16
258:             .FontBold  = .T.
259:             .ForeColor = RGB(0, 0, 0)
260:             .BackStyle = 0
261:             .AutoSize  = .F.
262:             .Visible   = .T.
263:         ENDWITH
264: 
265:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
266:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
267:             .Caption   = THIS.Caption
268:             .Top       = 18
269:             .Left      = 10
270:             .Width     = 769
271:             .Height    = 46
272:             .FontName  = "Tahoma"
273:             .FontSize  = 16
274:             .FontBold  = .T.

*-- Linhas 282 a 306:
282:         *-- (layout canonico do framework: Left=542, Width=390, Height=85)
283:         loc_oPagina.AddObject("cnt_4c_Botoes", "Container")
284:         WITH loc_oPagina.cnt_4c_Botoes
285:             .Top         = 29
286:             .Left        = 542
287:             .Width       = 390
288:             .Height      = 85
289:             .BackStyle   = 0
290:             .BorderWidth = 0
291:             .Visible     = .T.
292:         ENDWITH
293: 
294:         *-- Botao Incluir (legado: Grupo_op.Inserir, Left=5)
295:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Incluir", "CommandButton")
296:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir
297:             .Caption         = "Incluir"
298:             .Picture         = gc_4c_CaminhoIcones + "cadastro_inserir_26.jpg"
299:             .PicturePosition = 13
300:             .Top             = 5
301:             .Left            = 5
302:             .Width           = 75
303:             .Height          = 75
304:             .FontName        = "Comic Sans MS"
305:             .FontBold        = .T.
306:             .FontItalic      = .T.

*-- Linhas 316 a 330:
316:         ENDWITH
317: 
318:         *-- Botao Visualizar (legado: Grupo_op.Consultar, Left=80)
319:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
320:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
321:             .Caption         = "Visualizar"
322:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
323:             .PicturePosition = 13
324:             .Top             = 5
325:             .Left            = 80
326:             .Width           = 75
327:             .Height          = 75
328:             .FontName        = "Comic Sans MS"
329:             .FontBold        = .T.
330:             .FontItalic      = .T.

*-- Linhas 340 a 354:
340:         ENDWITH
341: 
342:         *-- Botao Alterar (legado: Grupo_op.Alterar, Left=155)
343:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
344:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
345:             .Caption         = "Alterar"
346:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
347:             .PicturePosition = 13
348:             .Top             = 5
349:             .Left            = 155
350:             .Width           = 75
351:             .Height          = 75
352:             .FontName        = "Comic Sans MS"
353:             .FontBold        = .T.
354:             .FontItalic      = .T.

*-- Linhas 364 a 378:
364:         ENDWITH
365: 
366:         *-- Botao Excluir (legado: Grupo_op.Excluir, Left=230)
367:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
368:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
369:             .Caption         = "Excluir"
370:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
371:             .PicturePosition = 13
372:             .Top             = 5
373:             .Left            = 230
374:             .Width           = 75
375:             .Height          = 75
376:             .FontName        = "Comic Sans MS"
377:             .FontBold        = .T.
378:             .FontItalic      = .T.

*-- Linhas 388 a 402:
388:         ENDWITH
389: 
390:         *-- Botao Buscar (legado: Grupo_op.procurar, Left=305)
391:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
392:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
393:             .Caption         = "Buscar"
394:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
395:             .PicturePosition = 13
396:             .Top             = 5
397:             .Left            = 305
398:             .Width           = 75
399:             .Height          = 75
400:             .FontName        = "Comic Sans MS"
401:             .FontBold        = .T.
402:             .FontItalic      = .T.

*-- Linhas 415 a 438:
415:         *-- prevalece sobre o legado (Grupo_Saida.SAIR em posicao propria)
416:         loc_oPagina.AddObject("cnt_4c_Saida", "Container")
417:         WITH loc_oPagina.cnt_4c_Saida
418:             .Top         = 29
419:             .Left        = 917
420:             .Width       = 90
421:             .Height      = 85
422:             .BackStyle   = 0
423:             .BorderWidth = 0
424:             .Visible     = .T.
425:         ENDWITH
426: 
427:         loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
428:         WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
429:             .Caption         = "Encerrar"
430:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
431:             .PicturePosition = 13
432:             .Top             = 5
433:             .Left            = 5
434:             .Width           = 75
435:             .Height          = 75
436:             .FontName        = "Comic Sans MS"
437:             .FontBold        = .T.
438:             .FontItalic      = .T.

*-- Linhas 452 a 472:
452:         *-- dump (Top=87,Left=12,Width=371,Height=36) + compensacao +29.
453:         loc_oPagina.AddObject("cnt_4c_Periodo", "Container")
454:         WITH loc_oPagina.cnt_4c_Periodo
455:             .Top       = 116
456:             .Left      = 12
457:             .Width     = 371
458:             .Height    = 36
459:             .BackStyle = 0
460:             .Visible   = .T.
461:         ENDWITH
462: 
463:         loc_oPagina.cnt_4c_Periodo.AddObject("lbl_4c_Empresa", "Label")
464:         WITH loc_oPagina.cnt_4c_Periodo.lbl_4c_Empresa
465:             .Caption   = "\<Empresa : "
466:             .Top       = 9
467:             .Left      = 10
468:             .Width     = 58
469:             .Height    = 15
470:             .FontName  = "Tahoma"
471:             .FontSize  = 8
472:             .ForeColor = RGB(90, 90, 90)

*-- Linhas 478 a 547:
478:         *-- Get_cd_empresa (legado: default = _Empr -> go_4c_Sistema.cCodEmpresa)
479:         loc_oPagina.cnt_4c_Periodo.AddObject("txt_4c_CdEmpresa", "TextBox")
480:         WITH loc_oPagina.cnt_4c_Periodo.txt_4c_CdEmpresa
481:             .Top           = 6
482:             .Left          = 71
483:             .Width         = 35
484:             .Height        = 23
485:             .FontName      = "Tahoma"
486:             .FontSize      = 8
487:             .Format        = "!"
488:             .MaxLength     = 3
489:             .SpecialEffect = 1
490:             .BorderColor   = RGB(90, 90, 90)
491:             .Value         = go_4c_Sistema.cCodEmpresa
492:             .Visible       = .T.
493:         ENDWITH
494: 
495:         loc_oPagina.cnt_4c_Periodo.AddObject("lbl_4c_Periodo", "Label")
496:         WITH loc_oPagina.cnt_4c_Periodo.lbl_4c_Periodo
497:             .Caption   = "\<Per" + CHR(237) + "odo : "
498:             .Top       = 9
499:             .Left      = 123
500:             .Width     = 58
501:             .Height    = 15
502:             .FontName  = "Tahoma"
503:             .FontSize  = 8
504:             .ForeColor = RGB(90, 90, 90)
505:             .BackStyle = 0
506:             .AutoSize  = .F.
507:             .Visible   = .T.
508:         ENDWITH
509: 
510:         loc_oPagina.cnt_4c_Periodo.AddObject("txt_4c_DtInicial", "TextBox")
511:         WITH loc_oPagina.cnt_4c_Periodo.txt_4c_DtInicial
512:             .Top           = 6
513:             .Left          = 182
514:             .Width         = 80
515:             .Height        = 23
516:             .FontName      = "Tahoma"
517:             .FontSize      = 8
518:             .SpecialEffect = 1
519:             .BorderColor   = RGB(90, 90, 90)
520:             .Value         = DATE()
521:             .Visible       = .T.
522:         ENDWITH
523: 
524:         loc_oPagina.cnt_4c_Periodo.AddObject("lbl_4c_A", "Label")
525:         WITH loc_oPagina.cnt_4c_Periodo.lbl_4c_A
526:             .Caption   = "a"
527:             .Top       = 9
528:             .Left      = 267
529:             .Width     = 10
530:             .Height    = 15
531:             .FontName  = "Tahoma"
532:             .FontSize  = 8
533:             .ForeColor = RGB(90, 90, 90)
534:             .BackStyle = 0
535:             .AutoSize  = .F.
536:             .Visible   = .T.
537:         ENDWITH
538: 
539:         loc_oPagina.cnt_4c_Periodo.AddObject("txt_4c_DtFinal", "TextBox")
540:         WITH loc_oPagina.cnt_4c_Periodo.txt_4c_DtFinal
541:             .Top           = 6
542:             .Left          = 280
543:             .Width         = 80
544:             .Height        = 23
545:             .FontName      = "Tahoma"
546:             .FontSize      = 8
547:             .SpecialEffect = 1

*-- Linhas 562 a 571:
562:         *-- (regra #41 - o cursor ainda nao existe aqui).
563:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
564:         WITH loc_oPagina.grd_4c_Lista
565:             .Top                = 117
566:             .Left               = 26
567:             .Width              = 880
568:             .Height             = 498
569:             .FontName           = "Verdana"
570:             .FontSize           = 8
571:             .ForeColor          = RGB(90, 90, 90)

*-- Linhas 583 a 601:
583:         ENDWITH
584: 
585:         *-- BINDEVENT dos 4 botoes CRUD principais (legado: Grupo_op.Click,
586:         *-- opcoes 1/2/3/4 - Inserir/Consultar/Alterar/Excluir). cmd_4c_Buscar
587:         *-- (opcao 5/procurar) fica para a Fase 8/8 (regra: nao fazer BINDEVENT
588:         *-- para metodo ainda inexistente - estoura no proprio BINDEVENT()).
589:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
590:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
591:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
592:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
593: 
594:         *-- Fase 8/8: opcao 5/procurar (Grupo_op) e Encerrar (cnt_4c_Saida)
595:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
596:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
597: 
598:         THIS.TornarControlesVisiveis(loc_oPagina)
599:     ENDPROC
600: 
601:     *===========================================================================

*-- Linhas 614 a 689:
614:         *-- Cabecalho cinza (identico ao da pagina Lista - regra #11)
615:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
616:         WITH loc_oPagina.cnt_4c_Cabecalho
617:             .Top           = 29
618:             .Left          = 0
619:             .Width         = THIS.Width
620:             .Height        = 80
621:             .BackColor     = RGB(100, 100, 100)
622:             .BorderWidth   = 0
623:             .SpecialEffect = 0
624:             .Visible       = .T.
625: 
626:             .AddObject("lbl_4c_Sombra", "Label")
627:             WITH .lbl_4c_Sombra
628:                 .Caption   = THIS.Caption
629:                 .Top       = 15
630:                 .Left      = 10
631:                 .Width     = THIS.Width
632:                 .Height    = 40
633:                 .FontName  = "Tahoma"
634:                 .FontSize  = 16
635:                 .FontBold  = .T.
636:                 .ForeColor = RGB(0, 0, 0)
637:                 .BackStyle = 0
638:                 .AutoSize  = .F.
639:                 .Visible   = .T.
640:             ENDWITH
641: 
642:             .AddObject("lbl_4c_Titulo", "Label")
643:             WITH .lbl_4c_Titulo
644:                 .Caption   = THIS.Caption
645:                 .Top       = 18
646:                 .Left      = 10
647:                 .Width     = THIS.Width
648:                 .Height    = 46
649:                 .FontName  = "Tahoma"
650:                 .FontSize  = 16
651:                 .FontBold  = .T.
652:                 .ForeColor = RGB(255, 255, 255)
653:                 .BackStyle = 0
654:                 .AutoSize  = .F.
655:                 .Visible   = .T.
656:             ENDWITH
657:         ENDWITH
658: 
659:         *-- Campos principais - Parte 1/2 (CLAUDE.md regra #41: sem
660:         *-- ControlSource direto para cursor_4c_Dados aqui - o cursor so
661:         *-- existe depois de CarregarLista(). Estes campos pertencem ao
662:         *-- cabecalho da SESSAO (crSigCdPsc), nao ao SigLcPesBO (SigCdPsi) -
663:         *-- FormParaBO/BOParaForm e o carregamento real entram depois.
664: 
665:         *-- Campo Codigo (legado: Say2 + getCodigos, ControlSource=crSigCdPsc.codigos)
666:         loc_oPagina.AddObject("lbl_4c_Codigo", "Label")
667:         WITH loc_oPagina.lbl_4c_Codigo
668:             .Caption   = "C" + CHR(243) + "digo :"
669:             .Top       = 136
670:             .Left      = 82
671:             .Width     = 42
672:             .Height    = 15
673:             .FontName  = "Tahoma"
674:             .FontSize  = 8
675:             .ForeColor = RGB(90, 90, 90)
676:             .BackStyle = 0
677:             .AutoSize  = .F.
678:             .Visible   = .T.
679:         ENDWITH
680: 
681:         loc_oPagina.AddObject("txt_4c_Codigos", "TextBox")
682:         WITH loc_oPagina.txt_4c_Codigos
683:             .Top           = 132
684:             .Left          = 134
685:             .Width         = 79
686:             .Height        = 25
687:             .FontName      = "Tahoma"
688:             .FontSize      = 8
689:             .InputMask     = "999,999"

*-- Linhas 695 a 721:
695:         ENDWITH
696: 
697:         *-- Campo Data (legado: Say3 + getDatas, ControlSource=crSigCdPsc.datas)
698:         loc_oPagina.AddObject("lbl_4c_Data", "Label")
699:         WITH loc_oPagina.lbl_4c_Data
700:             .Caption   = "Data :"
701:             .Top       = 136
702:             .Left      = 385
703:             .Width     = 32
704:             .Height    = 15
705:             .FontName  = "Tahoma"
706:             .FontSize  = 8
707:             .ForeColor = RGB(90, 90, 90)
708:             .BackStyle = 0
709:             .AutoSize  = .F.
710:             .Visible   = .T.
711:         ENDWITH
712: 
713:         loc_oPagina.AddObject("txt_4c_Datas", "TextBox")
714:         WITH loc_oPagina.txt_4c_Datas
715:             .Top           = 132
716:             .Left          = 426
717:             .Width         = 79
718:             .Height        = 25
719:             .FontName      = "Tahoma"
720:             .FontSize      = 8
721:             .MaxLength     = 10

*-- Linhas 728 a 754:
728:         *-- Campo Grupo (legado: Say1 + getCdGrupo/getDsGrupo - lookup
729:         *-- completo em SigCdGcr implementado em ValidarGrupo(), com
730:         *-- BINDEVENT logo abaixo (CdGrupoLostFocus/DsGrupoLostFocus)
731:         loc_oPagina.AddObject("lbl_4c_Grupo", "Label")
732:         WITH loc_oPagina.lbl_4c_Grupo
733:             .Caption   = "Grupo :"
734:             .Top       = 163
735:             .Left      = 87
736:             .Width     = 38
737:             .Height    = 15
738:             .FontName  = "Tahoma"
739:             .FontSize  = 8
740:             .ForeColor = RGB(90, 90, 90)
741:             .BackStyle = 0
742:             .AutoSize  = .F.
743:             .Visible   = .T.
744:         ENDWITH
745: 
746:         loc_oPagina.AddObject("txt_4c_CdGrupo", "TextBox")
747:         WITH loc_oPagina.txt_4c_CdGrupo
748:             .Top           = 159
749:             .Left          = 134
750:             .Width         = 79
751:             .Height        = 25
752:             .FontName      = "Courier New"
753:             .FontSize      = 8
754:             .Format        = "K"

*-- Linhas 761 a 770:
761: 
762:         loc_oPagina.AddObject("txt_4c_DsGrupo", "TextBox")
763:         WITH loc_oPagina.txt_4c_DsGrupo
764:             .Top           = 159
765:             .Left          = 215
766:             .Width         = 290
767:             .Height        = 25
768:             .FontName      = "Courier New"
769:             .FontSize      = 8
770:             .Format        = "K"

*-- Linhas 784 a 810:
784:         *-- Campo Conta (legado: lbl_estoque + getCdConta/getDsConta - lookup
785:         *-- completo em SigCdCli implementado em ValidarConta(), com
786:         *-- BINDEVENT logo abaixo (CdContaLostFocus/DsContaLostFocus)
787:         loc_oPagina.AddObject("lbl_4c_Conta", "Label")
788:         WITH loc_oPagina.lbl_4c_Conta
789:             .Caption   = "Conta :"
790:             .Top       = 191
791:             .Left      = 88
792:             .Width     = 38
793:             .Height    = 15
794:             .FontName  = "Tahoma"
795:             .FontSize  = 8
796:             .ForeColor = RGB(90, 90, 90)
797:             .BackStyle = 0
798:             .AutoSize  = .F.
799:             .Visible   = .T.
800:         ENDWITH
801: 
802:         loc_oPagina.AddObject("txt_4c_CdConta", "TextBox")
803:         WITH loc_oPagina.txt_4c_CdConta
804:             .Top           = 186
805:             .Left          = 134
806:             .Width         = 79
807:             .Height        = 25
808:             .FontName      = "Courier New"
809:             .FontSize      = 9
810:             .Format        = "K"

*-- Linhas 821 a 830:
821: 
822:         loc_oPagina.AddObject("txt_4c_DsConta", "TextBox")
823:         WITH loc_oPagina.txt_4c_DsConta
824:             .Top           = 186
825:             .Left          = 215
826:             .Width         = 290
827:             .Height        = 25
828:             .FontName      = "Courier New"
829:             .FontSize      = 8
830:             .Format        = "K"

*-- Linhas 845 a 871:
845:         *-- Campo O.P. (legado: Label3 "O.P. :" + GetOP - numero da ordem de
846:         *-- producao associada ao item em edicao na grade; a cadeia de
847:         *-- validacao (SigPdMvf/SigCdNec/SigCdOpd) fica para Fase 7/8)
848:         loc_oPagina.AddObject("lbl_4c_OP", "Label")
849:         WITH loc_oPagina.lbl_4c_OP
850:             .Caption   = "O.P. :"
851:             .Top       = 239
852:             .Left      = 334
853:             .Width     = 31
854:             .Height    = 15
855:             .FontName  = "Tahoma"
856:             .FontSize  = 8
857:             .ForeColor = RGB(90, 90, 90)
858:             .BackStyle = 0
859:             .AutoSize  = .F.
860:             .Visible   = .T.
861:         ENDWITH
862: 
863:         loc_oPagina.AddObject("txt_4c_OP", "TextBox")
864:         WITH loc_oPagina.txt_4c_OP
865:             .Top               = 235
866:             .Left              = 371
867:             .Width             = 86
868:             .Height            = 23
869:             .FontName          = "Tahoma"
870:             .FontSize          = 8
871:             .Alignment         = 3

*-- Linhas 884 a 910:
884:         *-- manualmente/pela balanca; integracao com a balanca serial (controle
885:         *-- "Balanca" do legado) nao portavel, sem equivalente em VFP9/.NET -
886:         *-- campo fica habilitado para digitacao manual do peso)
887:         loc_oPagina.AddObject("lbl_4c_Peso", "Label")
888:         WITH loc_oPagina.lbl_4c_Peso
889:             .Caption   = "Peso :"
890:             .Top       = 239
891:             .Left      = 474
892:             .Width     = 32
893:             .Height    = 15
894:             .FontName  = "Tahoma"
895:             .FontSize  = 8
896:             .ForeColor = RGB(90, 90, 90)
897:             .BackStyle = 0
898:             .AutoSize  = .F.
899:             .Visible   = .T.
900:         ENDWITH
901: 
902:         loc_oPagina.AddObject("txt_4c_PesoFab", "TextBox")
903:         WITH loc_oPagina.txt_4c_PesoFab
904:             .Top               = 235
905:             .Left              = 514
906:             .Width             = 86
907:             .Height            = 23
908:             .FontName          = "Tahoma"
909:             .FontSize          = 8
910:             .Alignment         = 3

*-- Linhas 920 a 947:
920: 
921:         *-- Botao "Apaga Tudo" (legado: btnExcluir - limpa a grade de itens;
922:         *-- Click fica para Fase 7/8)
923:         loc_oPagina.AddObject("cmd_4c_LimparItens", "CommandButton")
924:         WITH loc_oPagina.cmd_4c_LimparItens
925:             .Top          = 221
926:             .Left         = 736
927:             .Width        = 26
928:             .Height       = 26
929:             .Caption      = ""
930:             .Picture      = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
931:             .ToolTipText  = "Apaga Tudo"
932:             .Themes       = .F.
933:             .SpecialEffect = 0
934:             .Visible      = .T.
935:         ENDWITH
936: 
937:         *-- Label "Itens da Pesagem" (legado: Label1, acima da grade)
938:         loc_oPagina.AddObject("lbl_4c_ItensPesagem", "Label")
939:         WITH loc_oPagina.lbl_4c_ItensPesagem
940:             .Caption   = " " + CHR(205) + "tens da Pesagem "
941:             .Top       = 242
942:             .Left      = 8
943:             .Width     = 94
944:             .Height    = 15
945:             .FontName  = "Tahoma"
946:             .FontSize  = 8
947:             .ForeColor = RGB(90, 90, 90)

*-- Linhas 961 a 970:
961: 
962:         loc_oPagina.AddObject("grd_4c_Itens", "Grid")
963:         WITH loc_oPagina.grd_4c_Itens
964:             .Top        = 262
965:             .Left       = 4
966:             .Width      = 785
967:             .Height     = 362
968:             .FontName   = "Courier New"
969:             .FontSize   = 8
970:             .ReadOnly   = .F.

*-- Linhas 1007 a 1048:
1007:             .Column2.Text1.InputMask = "999,999.999"
1008: 
1009:             *-- Headers APOS RecordSource/ControlSource (reseta captions)
1010:             .Column1.Header1.Caption = "Produto"
1011:             .Column2.Header1.Caption = "Quantidade"
1012:             .Column3.Header1.Caption = "Observa" + CHR(231) + CHR(227) + "o"
1013:             .Column4.Header1.Caption = "Tipo Material"
1014:             .Column5.Header1.Caption = "N" + CHR(250) + "mero O.S."
1015:             .Column6.Header1.Caption = "Usu" + CHR(225) + "rio"
1016:             .Column7.Header1.Caption = "Peso"
1017: 
1018:             .FontName = "Courier New"
1019:             .FontSize = 8
1020:         ENDWITH
1021: 
1022:         *-- Container BotoesAcao (Grupo_Salva no legado)
1023:         *-- (layout canonico do framework: Top=33, Left=842, Width=160, Height=85)
1024:         loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
1025:         WITH loc_oPagina.cnt_4c_BotoesAcao
1026:             .Top         = 33
1027:             .Left        = 842
1028:             .Width       = 160
1029:             .Height      = 85
1030:             .BackStyle = 1
1031:             .BackColor   = RGB(255, 255, 255)
1032:             .BorderWidth = 0
1033:             .Visible     = .T.
1034:         ENDWITH
1035: 
1036:         *-- Botao Confirmar (legado: Grupo_Salva.Salva, Left=5)
1037:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
1038:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
1039:             .Caption         = "Confirmar"
1040:             .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
1041:             .PicturePosition = 13
1042:             .Top             = 5
1043:             .Left            = 5
1044:             .Width           = 75
1045:             .Height          = 75
1046:             .FontName        = "Comic Sans MS"
1047:             .FontBold        = .T.
1048:             .FontItalic      = .T.

*-- Linhas 1058 a 1072:
1058:         ENDWITH
1059: 
1060:         *-- Botao Cancelar (legado: Grupo_Salva.Cancelar, Left=80)
1061:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
1062:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
1063:             .Caption         = "Encerrar"
1064:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
1065:             .PicturePosition = 13
1066:             .Top             = 5
1067:             .Left            = 80
1068:             .Width           = 75
1069:             .Height          = 75
1070:             .FontName        = "Comic Sans MS"
1071:             .FontBold        = .T.
1072:             .FontItalic      = .T.

*-- Linhas 1083 a 1093:
1083: 
1084:         *-- Fase 8/8: BINDEVENT dos botoes de acao (Confirmar/Cancelar) e do
1085:         *-- "Apaga Tudo" da grade de itens
1086:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
1087:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
1088:         BINDEVENT(loc_oPagina.cmd_4c_LimparItens, "Click", THIS, "BtnLimparItensClick")
1089: 
1090:         THIS.TornarControlesVisiveis(loc_oPagina)
1091:     ENDPROC
1092: 
1093:     *===========================================================================

*-- Linhas 1146 a 1202:
1146:                 " FROM SigCdPsc" + ;
1147:                 " WHERE Emps = " + EscaparSQL(loc_cEmp) + ;
1148:                 " AND Datas >= " + FormatarDataSQL(loc_dDtIni) + ;
1149:                 " AND Datas < "  + FormatarDataSQL(loc_dDtFin + 1)
1150: 
1151:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")
1152: 
1153:             IF loc_nResultado < 0
1154:                 MsgErro("Erro ao carregar lista de pesagens:" + CHR(13) + ;
1155:                     CapturarErroSQL(), "Erro SQL")
1156:                 loc_lResultado = .F.
1157:             ELSE
1158:                 loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
1159: 
1160:                 *-- RecordSource ANTES de ControlSource (regra ja conhecida)
1161:                 loc_oGrid.ColumnCount  = 4
1162:                 loc_oGrid.RecordSource = "cursor_4c_Dados"
1163: 
1164:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Dados.Codigos"
1165:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Dados.Datas"
1166:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Dados.Grupos"
1167:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Dados.Contas"
1168: 
1169:                 loc_oGrid.Column1.Width = 80
1170:                 loc_oGrid.Column2.Width = 80
1171:                 loc_oGrid.Column3.Width = 150
1172:                 loc_oGrid.Column4.Width = 150
1173: 
1174:                 *-- Headers APOS RecordSource (RecordSource reseta captions)
1175:                 loc_oGrid.Column1.Header1.Caption = "C" + CHR(243) + "digo"
1176:                 loc_oGrid.Column2.Header1.Caption = "Data"
1177:                 loc_oGrid.Column3.Header1.Caption = "Grupo"
1178:                 loc_oGrid.Column4.Header1.Caption = "Conta"
1179: 
1180:                 *-- Realce verde nas sessoes com fechamento de balanco
1181:                 *-- (legado: SetAll('DynamicBackColor', 'Iif(CrSigCdPsc.ProcBals,...)'))
1182:                 loc_oGrid.SetAll("DynamicBackColor", ;
1183:                     "IIF(ConverterParaLogico(cursor_4c_Dados.ProcBals), " + ;
1184:                     "RGB(220,255,220), RGB(255,255,255))", "Column")
1185: 
1186:                 IF USED("cursor_4c_Dados")
1187:                     GO TOP IN cursor_4c_Dados
1188:                 ENDIF
1189:                 loc_oGrid.Refresh()
1190: 
1191:                 THIS.FormatarGridLista(loc_oGrid)
1192: 
1193:                 *-- Normaliza o "Ant*" do legado (regra #35a - fonte unica)
1194:                 THIS.this_dUltimoDtIni     = loc_dDtIni
1195:                 THIS.this_dUltimoDtFin     = loc_dDtFin
1196:                 THIS.this_cUltimoEmpFiltro = loc_cEmp
1197: 
1198:                 loc_lResultado = .T.
1199:             ENDIF
1200: 
1201:         CATCH TO loException
1202:             MostrarErro("Erro ao carregar lista:" + CHR(13) + ;

*-- Linhas 1304 a 1345:
1304:         loc_oPagina      = THIS.pgf_4c_Paginas.Page2
1305: 
1306:         TRY
1307:             *-- Alterar/Excluir/Visualizar exigem sessao selecionada na Lista
1308:             IF INLIST(par_cModo, "ALTERAR", "EXCLUIR", "VISUALIZAR")
1309:                 IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados")
1310:                     MsgAviso("Selecione uma sess" + CHR(227) + "o de pesagem na lista!")
1311:                     loc_lProsseguir = .F.
1312:                 ENDIF
1313:             ENDIF
1314: 
1315:             *-- Bloqueio por Fechamento de Balanco (legado: InList(This.Value, 3, 4))
1316:             IF loc_lProsseguir AND INLIST(par_cModo, "ALTERAR", "EXCLUIR")
1317:                 IF ConverterParaLogico(cursor_4c_Dados.ProcBals)
1318:                     MsgAviso("Opera" + CHR(231) + CHR(227) + "o com Fechamento de Balan" + ;
1319:                         CHR(231) + "o No " + TRANSFORM(cursor_4c_Dados.Codigos) + " !!!")
1320:                     loc_lProsseguir = .F.
1321:                 ENDIF
1322:             ENDIF
1323: 
1324:             *-- Bloqueio de periodo contra o ultimo fechamento da conta de
1325:             *-- origem (legado: SigCdFcx Order By Datas Desc + CrSigCdPac.ndFechas
1326:             *-- como carencia em dias - formula transcrita literal, regra #17)
1327:             IF loc_lProsseguir AND INLIST(par_cModo, "ALTERAR", "EXCLUIR")
1328:                 loc_cEmp   = ALLTRIM(cursor_4c_Dados.Emps)
1329:                 loc_cGrupo = ALLTRIM(cursor_4c_Dados.Grupos)
1330:                 loc_cConta = ALLTRIM(cursor_4c_Dados.Contas)
1331: 
1332:                 loc_cSQL = "SELECT TOP 1 Datas FROM SigCdFcx" + ;
1333:                     " WHERE Emps = "   + EscaparSQL(loc_cEmp) + ;
1334:                     " AND Grupos = "   + EscaparSQL(loc_cGrupo) + ;
1335:                     " AND Contas = "   + EscaparSQL(loc_cConta) + ;
1336:                     " ORDER BY Datas DESC"
1337: 
1338:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Fecha")
1339: 
1340:                 IF loc_nResultado < 0
1341:                     MsgErro("Erro ao verificar fechamento de balan" + CHR(231) + "o:" + ;
1342:                         CHR(13) + CapturarErroSQL(), "Erro SQL")
1343:                     loc_lProsseguir = .F.
1344:                 ELSE
1345:                     IF USED("cursor_4c_Fecha") AND RECCOUNT("cursor_4c_Fecha") > 0

*-- Linhas 1355 a 1390:
1355:                             USE IN cursor_4c_Parms
1356:                         ENDIF
1357: 
1358:                         loc_dDtFecha = ConverterParaData(cursor_4c_Fecha.Datas) + loc_nDiasCarencia
1359: 
1360:                         IF DTOS(cursor_4c_Dados.Datas) < DTOS(loc_dDtFecha)
1361:                             MsgAviso("Per" + CHR(237) + "odo Bloqueado Para a Conta de Origem...")
1362:                             loc_lProsseguir = .F.
1363:                         ENDIF
1364:                     ENDIF
1365: 
1366:                     IF USED("cursor_4c_Fecha")
1367:                         USE IN cursor_4c_Fecha
1368:                     ENDIF
1369:                 ENDIF
1370:             ENDIF
1371: 
1372:             *-- Touch-lock otimista (legado: UpDate SigCdPsc Set NumBals = NumBals)
1373:             IF loc_lProsseguir AND INLIST(par_cModo, "ALTERAR", "EXCLUIR")
1374:                 loc_cSQL = "UPDATE SigCdPsc SET NumBals = NumBals WHERE Codigos = " + ;
1375:                     FormatarNumeroSQL(cursor_4c_Dados.Codigos, 0)
1376: 
1377:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)
1378: 
1379:                 IF loc_nResultado < 1
1380:                     MsgErro("Movimenta" + CHR(231) + CHR(227) + "o sendo utilizada por outro usu" + ;
1381:                         CHR(225) + "rio!")
1382:                     loc_lProsseguir = .F.
1383:                 ENDIF
1384:             ENDIF
1385: 
1386:             IF loc_lProsseguir
1387:                 IF par_cModo = "INCLUIR"
1388:                     THIS.LimparCampos()
1389:                 ENDIF
1390: 

*-- Linhas 1400 a 1408:
1400:                         loc_oPagina.grd_4c_Itens.SetFocus()
1401:                         loc_oPagina.grd_4c_Itens.Column1.Text1.SetFocus()
1402:                     CASE par_cModo = "EXCLUIR"
1403:                         loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.SetFocus()
1404:                     OTHERWISE
1405:                         loc_oPagina.txt_4c_Datas.SetFocus()
1406:                 ENDCASE
1407:             ENDIF
1408: 

*-- Linhas 1430 a 1451:
1430: 
1431:         IF INLIST(par_cModo, "ALTERAR", "EXCLUIR", "VISUALIZAR")
1432:             loc_cSQL = "SELECT a.cpros, a.qtds, a.obs, a.tpops, a.noss," + ;
1433:                 " a.usuars, a.pesos, a.cunips, a.peso2s, b.mercs" + ;
1434:                 " FROM SigCdPsi a, SigCdPro b" + ;
1435:                 " WHERE a.emps = "  + EscaparSQL(ALLTRIM(cursor_4c_Dados.Emps)) + ;
1436:                 " AND a.codigos = " + FormatarNumeroSQL(cursor_4c_Dados.Codigos, 0) + ;
1437:                 " AND a.cpros = b.cpros" + ;
1438:                 " ORDER BY a.cpros, a.noss"
1439: 
1440:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ItensTemp")
1441: 
1442:             IF loc_nResultado < 0
1443:                 MsgErro("Erro ao carregar itens da pesagem:" + CHR(13) + ;
1444:                     CapturarErroSQL(), "Erro SQL")
1445:             ELSE
1446:                 IF USED("cursor_4c_ItensTemp")
1447:                     SELECT cursor_4c_ItensTemp
1448:                     SCAN
1449:                         SCATTER MEMVAR
1450:                         INSERT INTO cursor_4c_Itens FROM MEMVAR
1451:                     ENDSCAN

*-- Linhas 1467 a 1528:
1467: 
1468:     *===========================================================================
1469:     * CarregarCabecalhoSessao - Preenche os campos de cabecalho da sessao na
1470:     * Pagina Dados. INCLUIR: reserva Codigos/cidchaves novos (legado:
1471:     * fGerUniqueKey/fUniqueIds) e limpa Grupo/Conta. ALTERAR/EXCLUIR/
1472:     * VISUALIZAR: copia da linha selecionada em cursor_4c_Dados e busca as
1473:     * descricoes de Grupo (SigCdGcr) e Conta (SigCdCli) - mesmas tabelas/
1474:     * colunas de ValidarGrupo()/ValidarConta().
1475:     *===========================================================================
1476:     PROTECTED PROCEDURE CarregarCabecalhoSessao(par_cModo)
1477:         LOCAL loc_oPagina, loc_cSQL
1478:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1479: 
1480:         IF par_cModo = "INCLUIR"
1481:             THIS.this_cEmpsSessao      = go_4c_Sistema.cCodEmpresa
1482:             THIS.this_nCodigoSessao    = fGerUniqueKey(THIS.this_cEmpsSessao + "SigCdPsc")
1483:             THIS.this_cCidchavesSessao = fUniqueIds()
1484: 
1485:             loc_oPagina.txt_4c_Codigos.Value = THIS.this_nCodigoSessao
1486:             loc_oPagina.txt_4c_Datas.Value   = DATE()
1487:             loc_oPagina.txt_4c_CdGrupo.Value = ""
1488:             loc_oPagina.txt_4c_DsGrupo.Value = ""
1489:             loc_oPagina.txt_4c_CdConta.Value = ""
1490:             loc_oPagina.txt_4c_DsConta.Value = ""
1491:         ELSE
1492:             THIS.this_nCodigoSessao    = cursor_4c_Dados.Codigos
1493:             THIS.this_cCidchavesSessao = ""
1494:             THIS.this_cEmpsSessao      = ALLTRIM(cursor_4c_Dados.Emps)
1495: 
1496:             loc_oPagina.txt_4c_Codigos.Value = cursor_4c_Dados.Codigos
1497:             loc_oPagina.txt_4c_Datas.Value   = ConverterParaData(cursor_4c_Dados.Datas)
1498:             loc_oPagina.txt_4c_CdGrupo.Value = ALLTRIM(cursor_4c_Dados.Grupos)
1499:             loc_oPagina.txt_4c_CdConta.Value = ALLTRIM(cursor_4c_Dados.Contas)
1500: 
1501:             loc_cSQL = "SELECT descrs FROM SigCdGcr WHERE codigos = " + ;
1502:                 EscaparSQL(ALLTRIM(cursor_4c_Dados.Grupos))
1503:             loc_oPagina.txt_4c_DsGrupo.Value = ""
1504:             IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescGrupo") >= 0 ;
1505:                     AND USED("cursor_4c_DescGrupo") AND RECCOUNT("cursor_4c_DescGrupo") > 0
1506:                 loc_oPagina.txt_4c_DsGrupo.Value = ALLTRIM(cursor_4c_DescGrupo.descrs)
1507:             ENDIF
1508:             IF USED("cursor_4c_DescGrupo")
1509:                 USE IN cursor_4c_DescGrupo
1510:             ENDIF
1511: 
1512:             loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + ;
1513:                 EscaparSQL(ALLTRIM(cursor_4c_Dados.Contas))
1514:             loc_oPagina.txt_4c_DsConta.Value = ""
1515:             IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescConta") >= 0 ;
1516:                     AND USED("cursor_4c_DescConta") AND RECCOUNT("cursor_4c_DescConta") > 0
1517:                 loc_oPagina.txt_4c_DsConta.Value = ALLTRIM(cursor_4c_DescConta.rclis)
1518:             ENDIF
1519:             IF USED("cursor_4c_DescConta")
1520:                 USE IN cursor_4c_DescConta
1521:             ENDIF
1522:         ENDIF
1523: 
1524:         *-- Normaliza as guardas de lookup (regra #45) com o valor recem-carregado,
1525:         *-- senao o primeiro LostFocus em Grupo/Conta reabre o picker sem necessidade
1526:         THIS.this_cUltimoCdGrupo = ALLTRIM(loc_oPagina.txt_4c_CdGrupo.Value)
1527:         THIS.this_cUltimoDsGrupo = ALLTRIM(loc_oPagina.txt_4c_DsGrupo.Value)
1528:         THIS.this_cUltimoCdConta = ALLTRIM(loc_oPagina.txt_4c_CdConta.Value)

*-- Linhas 1816 a 1824:
1816:     ENDPROC
1817: 
1818:     *===========================================================================
1819:     * BtnEncerrarClick - Fecha o formulario (cnt_4c_Saida.cmd_4c_Encerrar)
1820:     *===========================================================================
1821:     PROCEDURE BtnEncerrarClick()
1822:         THIS.Release()
1823:     ENDPROC
1824: 

*-- Linhas 1869 a 1881:
1869:         loc_lEditando = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "EXCLUIR")
1870: 
1871:         IF PEMSTATUS(loc_oPagina, "cnt_4c_BotoesAcao", 5)
1872:             IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Confirmar", 5)
1873:                 loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = loc_lEditando OR (THIS.this_cModoAtual = "EXCLUIR")
1874:             ENDIF
1875:             IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Cancelar", 5)
1876:                 loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled = .T.
1877:             ENDIF
1878:         ENDIF
1879:     ENDPROC
1880: 
1881:     *===========================================================================

*-- Linhas 2234 a 2250:
2234:     PROCEDURE Destroy()
2235:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
2236:             THIS.this_oBusinessObject = .NULL.
2237:         ENDIF
2238: 
2239:         IF USED("cursor_4c_Dados")
2240:             USE IN cursor_4c_Dados
2241:         ENDIF
2242: 
2243:         IF USED("cursor_4c_Itens")
2244:             USE IN cursor_4c_Itens
2245:         ENDIF
2246: 
2247:         DODEFAULT()
2248:     ENDPROC
2249: 
2250: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigLcPesBO.prg):
*====================================================================
* SigLcPesBO.prg
*
* Business Object para Pesagem - item de pesagem (linha do produto pesado)
* Tabela principal: SigCdPsi (cidchaves PK Fortyus, Codigos+Emps ligam ao
* cabecalho da sessao de pesagem - SigCdPsc)
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigLcPesBO AS BusinessBase

    *-- Propriedades da entidade (SigCdPsi)
    this_cCidchaves = ""   && cidchaves char(20) - PK tecnica (UUID fUniqueIds)
    this_cEmps      = ""   && emps char(3)       - empresa
    this_nCodigos   = 0    && codigos numeric(6,0) - codigo da sessao de pesagem (SigCdPsc)
    this_cCpros     = ""   && cpros char(14)     - codigo do produto
    this_nQtds      = 0    && qtds numeric(11,3) - quantidade
    this_cObs       = ""   && obs char(50)       - observacao
    this_cTpops     = ""   && tpops char(15)     - tipo de material/operacao
    this_nNoss      = 0    && noss numeric(10,0) - numero da O.S.
    this_cUsuars    = ""   && usuars char(10)    - usuario
    this_nPesos     = 0    && pesos numeric(11,3) - peso
    this_cCunips    = ""   && cunips char(3)     - unidade de peso
    this_nPeso2s    = 0    && peso2s numeric(11,3) - segundo peso (tara)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = "SigCdPsi"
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
    * CarregarDoCursor - Mapeia campos do cursor crSigCdPsi (ou
    * cursor_4c_* equivalente) para as propriedades do BO
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lResultado
        loc_lResultado = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidchaves = TratarNulo(cidchaves, "C")
            THIS.this_cEmps      = TratarNulo(emps, "C")
            THIS.this_nCodigos   = TratarNulo(codigos, "N")
            THIS.this_cCpros     = TratarNulo(cpros, "C")
            THIS.this_nQtds      = TratarNulo(qtds, "N")
            THIS.this_cObs       = TratarNulo(obs, "C")
            THIS.this_cTpops     = TratarNulo(tpops, "C")
            THIS.this_nNoss      = TratarNulo(noss, "N")
            THIS.this_cUsuars    = TratarNulo(usuars, "C")
            THIS.this_nPesos     = TratarNulo(pesos, "N")
            THIS.this_cCunips    = TratarNulo(cunips, "C")
            THIS.this_nPeso2s    = TratarNulo(peso2s, "N")
            loc_lResultado = .T.
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *====================================================================
    * Inserir - INSERT em SigCdPsi. Gera cidchaves via fUniqueIds()
    * (PK tecnica Fortyus - transcrito de Grupo_Salva.Salva.Click:
    * "Replace ... cIdChaves With fUniqueIds()")
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(THIS.this_cCidchaves))
                THIS.this_cCidchaves = fUniqueIds()
            ENDIF

            loc_cSQL = "INSERT INTO SigCdPsi" + ;
                " (cidchaves, emps, codigos, cpros, qtds, obs," + ;
                "  tpops, noss, usuars, pesos, cunips, peso2s)" + ;
                " VALUES (" + ;
                EscaparSQL(ALLTRIM(THIS.this_cCidchaves)) + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cEmps))      + ", " + ;
                FormatarNumeroSQL(THIS.this_nCodigos, 0)  + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCpros))     + ", " + ;
                FormatarNumeroSQL(THIS.this_nQtds, 3)     + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cObs))       + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cTpops))     + ", " + ;
                FormatarNumeroSQL(THIS.this_nNoss, 0)     + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cUsuars))    + ", " + ;
                FormatarNumeroSQL(THIS.this_nPesos, 3)    + ", " + ;
                EscaparSQL(ALLTRIM(THIS.this_cCunips))    + ", " + ;
                FormatarNumeroSQL(THIS.this_nPeso2s, 3)   + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao inserir item de Pesagem:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao inserir item de Pesagem:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE em SigCdPsi pela chave primaria (cidchaves)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE SigCdPsi SET" + ;
                " emps = "    + EscaparSQL(ALLTRIM(THIS.this_cEmps))   + "," + ;
                " codigos = " + FormatarNumeroSQL(THIS.this_nCodigos, 0) + "," + ;
                " cpros = "   + EscaparSQL(ALLTRIM(THIS.this_cCpros))  + "," + ;
                " qtds = "    + FormatarNumeroSQL(THIS.this_nQtds, 3)  + "," + ;
                " obs = "     + EscaparSQL(ALLTRIM(THIS.this_cObs))    + "," + ;
                " tpops = "   + EscaparSQL(ALLTRIM(THIS.this_cTpops))  + "," + ;
                " noss = "    + FormatarNumeroSQL(THIS.this_nNoss, 0)  + "," + ;
                " usuars = "  + EscaparSQL(ALLTRIM(THIS.this_cUsuars)) + "," + ;
                " pesos = "   + FormatarNumeroSQL(THIS.this_nPesos, 3) + "," + ;
                " cunips = "  + EscaparSQL(ALLTRIM(THIS.this_cCunips)) + "," + ;
                " peso2s = "  + FormatarNumeroSQL(THIS.this_nPeso2s, 3) + ;
                " WHERE cidchaves = " + EscaparSQL(ALLTRIM(THIS.this_cCidchaves))

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar item de Pesagem:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao atualizar item de Pesagem:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

