# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (1)
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_Dados' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSIGCCUSC.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (1290 linhas total):

*-- Linhas 185 a 205:
185: 
186:             THIS.ConfigurarCabecalho()
187:             THIS.ConfigurarGrade()
188: 
189:             *-- DEPOIS de ConfigurarGrade: o txt_4c_Obs tem ControlSource em
190:             *-- cursor_4c_Dados.Obss, e e la que o cursor e criado. Antes dele
191:             *-- o ControlSource estouraria "Alias not found" e a tela nao
192:             *-- abriria (regra #41).
193:             THIS.ConfigurarCamposDados()
194: 
195:             THIS.ConfigurarBotaoEncerrar()
196: 
197:             *-- Por ULTIMO: o ajuste de valprev tambem esconde os controles de
198:             *-- "Total Previsto" do rodape, que precisam ja existir.
199:             THIS.AjustarColunasPorValPrev()
200: 
201:             IF !loc_lModoSemBanco
202:                 THIS.CarregarDados()
203:             ENDIF
204: 
205:             loc_lSucesso = .T.

*-- Linhas 221 a 335:
221:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
222: 
223:         WITH THIS.cnt_4c_Cabecalho
224:             .Top           = 0
225:             .Left          = 0
226:             .Width         = THIS.Width
227:             .Height        = 80
228:             .BackStyle     = 1
229:             .BackColor     = RGB(100, 100, 100)
230:             .BorderWidth   = 0
231:             .SpecialEffect = 0
232:             .Visible       = .T.
233:         ENDWITH
234: 
235:         THIS.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
236:         WITH THIS.cnt_4c_Cabecalho.lbl_4c_Sombra
237:             .Top       = 15
238:             .Left      = 10
239:             .Width     = 769
240:             .Height    = 40
241:             .AutoSize  = .F.
242:             .BackStyle = 0
243:             .FontName  = "Tahoma"
244:             .FontSize  = 16
245:             .FontBold  = .T.
246:             .ForeColor = RGB(0, 0, 0)
247:             .Caption   = THIS.Caption
248:             .Visible   = .T.
249:         ENDWITH
250: 
251:         THIS.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
252:         WITH THIS.cnt_4c_Cabecalho.lbl_4c_Titulo
253:             .Top       = 18
254:             .Left      = 10
255:             .Width     = 769
256:             .Height    = 46
257:             .AutoSize  = .F.
258:             .BackStyle = 0
259:             .FontName  = "Tahoma"
260:             .FontSize  = 16
261:             .FontBold  = .T.
262:             .ForeColor = RGB(255, 255, 255)
263:             .Caption   = THIS.Caption
264:             .Visible   = .T.
265:         ENDWITH
266:     ENDPROC
267: 
268:     *===========================================================================
269:     * ConfigurarGrade - grade de rateio (Gradcusto do legado, layout.json
270:     * Top=100/Left=64/Width=671/Height=280, ColumnCount=5). O cursor_4c_Dados
271:     * reproduz a estrutura de TmpcCust (Init legado) e e criado AQUI uma UNICA
272:     * vez: a carga (CarregarDados -> SIGCCUSCBO.CarregarRateio) usa ZAP +
273:     * APPEND FROM DBF(), que preserva estrutura, RecordSource e ControlSource.
274:     * Fechar e recriar o alias derrubaria o binding e a grade ficaria
275:     * permanentemente vazia com o cursor cheio.
276:     *
277:     * As Column.Width vem DEPOIS do RecordSource - atribuir antes dele faz o
278:     * VFP recalcular tudo para o default 90.
279:     *===========================================================================
280:     PROTECTED PROCEDURE ConfigurarGrade()
281:         IF USED("cursor_4c_Dados")
282:             USE IN cursor_4c_Dados
283:         ENDIF
284: 
285:         CREATE CURSOR cursor_4c_Dados ( ;
286:             CidChaves C(20), ;
287:             Grupos    C(10), ;
288:             Contas    C(10), ;
289:             Rclis     C(50), ;
290:             Valprev   N(12,2), ;
291:             Valors    N(12,2), ;
292:             Obss      C(40), ;
293:             Dopcs     C(20), ;
294:             Emps      C(3), ;
295:             Moedas    C(3), ;
296:             Cotacaos  N(12,2), ;
297:             Notitulos N(6))
298: 
299:         THIS.AddObject("grd_4c_Dados", "Grid")
300: 
301:         WITH THIS.grd_4c_Dados
302:             .Top           = 100
303:             .Left          = 64
304:             .Width         = 671
305:             .Height        = 280
306:             .ColumnCount   = 5
307:             .RecordSource  = "cursor_4c_Dados"
308:             .ReadOnly      = .F.
309:             .RecordMark    = .F.
310:             .DeleteMark    = .F.
311:             .Visible       = .T.
312:         ENDWITH
313: 
314:         *-- Column1 (Grupo) - classe generica TextBoxGridGrupos (SigCdGcr,
315:         *-- Codigos/Descrs), ja usada por outros forms. Resolve o CODIGO
316:         *-- digitado na propria celula; a descricao (txt_4c_Desc) eh
317:         *-- refrescada pelo AfterRowColChange do grid (GradeAfterRowColChange),
318:         *-- que roda tanto ao editar quanto ao so navegar entre linhas.
319:         WITH THIS.grd_4c_Dados.Column1
320:             .ControlSource = "cursor_4c_Dados.Grupos"
321:             .Width         = 75
322:             .Movable       = .F.
323:             .Resizable     = .F.
324:             .ReadOnly      = .F.
325:             .Visible       = .T.
326:             WITH .Header1
327:                 .FontName   = "Tahoma"
328:                 .FontSize   = 8
329:                 .Alignment  = 2
330:                 .Caption    = "Grupo"
331:             ENDWITH
332:             .AddObject("txt_4c_CelGrupo", "TextBoxGridGrupos")
333:             WITH .txt_4c_CelGrupo
334:                 .FontName    = "Courier New"
335:                 .BorderStyle = 0

*-- Linhas 344 a 434:
344: 
345:         *-- Column2 (Conta) - classe propria (TextBoxContaCcusc_4c): ao
346:         *-- resolver o codigo, escreve a descricao direto na celula VIZINHA
347:         *-- (Column3/Rclis, campo do MESMO registro - regra #46).
348:         WITH THIS.grd_4c_Dados.Column2
349:             .ControlSource = "cursor_4c_Dados.Contas"
350:             .Width         = 75
351:             .Movable       = .F.
352:             .Resizable     = .F.
353:             .ReadOnly      = .F.
354:             .Visible       = .T.
355:             WITH .Header1
356:                 .FontName   = "Tahoma"
357:                 .FontSize   = 8
358:                 .Alignment  = 2
359:                 .Caption    = "Conta"
360:             ENDWITH
361:             .AddObject("txt_4c_CelConta", "TextBoxContaCcusc_4c")
362:             WITH .txt_4c_CelConta
363:                 .Visible = .T.
364:             ENDWITH
365:             .CurrentControl = "txt_4c_CelConta"
366:             .Sparse         = .F.
367:         ENDWITH
368: 
369:         *-- Column3 (Rclis - descricao da conta) - classe propria
370:         *-- (TextBoxDescContaCcusc_4c): RECIPROCO de Column2, so editavel
371:         *-- enquanto a Conta (Column2) estiver vazia (regra do legado,
372:         *-- mesmo padrao do Get_Desc/Column1 - DescContaGradeEditavel).
373:         WITH THIS.grd_4c_Dados.Column3
374:             .ControlSource = "cursor_4c_Dados.Rclis"
375:             .Width         = 300
376:             .Movable       = .F.
377:             .Resizable     = .F.
378:             .ReadOnly      = .F.
379:             .Visible       = .T.
380:             WITH .Header1
381:                 .FontName   = "Tahoma"
382:                 .FontSize   = 8
383:                 .Alignment  = 2
384:                 .Caption    = "Descri" + CHR(231) + CHR(227) + "o da Conta"
385:             ENDWITH
386:             .AddObject("txt_4c_CelDescConta", "TextBoxDescContaCcusc_4c")
387:             WITH .txt_4c_CelDescConta
388:                 .Visible = .T.
389:             ENDWITH
390:             .CurrentControl = "txt_4c_CelDescConta"
391:             .Sparse         = .F.
392:         ENDWITH
393: 
394:         WITH THIS.grd_4c_Dados.Column4
395:             .ControlSource = "cursor_4c_Dados.Valprev"
396:             .Width         = 89
397:             .Movable       = .F.
398:             .Resizable     = .F.
399:             .ReadOnly      = .F.
400:             .Visible       = .T.
401:             WITH .Header1
402:                 .FontName   = "Tahoma"
403:                 .FontSize   = 8
404:                 .Alignment  = 2
405:                 .Caption    = "Valor Previsto"
406:             ENDWITH
407:             WITH .Text1
408:                 .BorderStyle = 0
409:                 .Margin      = 0
410:                 .Visible     = .T.
411:                 .ForeColor   = RGB(0, 0, 0)
412:                 .BackColor   = RGB(255, 255, 255)
413:                 .Format      = "Z"
414:                 .InputMask   = "9,999,999.99"
415:             ENDWITH
416:         ENDWITH
417: 
418:         WITH THIS.grd_4c_Dados.Column5
419:             .ControlSource = "cursor_4c_Dados.Valors"
420:             .Width         = 89
421:             .Movable       = .F.
422:             .Resizable     = .F.
423:             .ReadOnly      = .F.
424:             .Visible       = .T.
425:             WITH .Header1
426:                 .FontName   = "Tahoma"
427:                 .FontSize   = 8
428:                 .Alignment  = 2
429:                 .Caption    = "Valor"
430:             ENDWITH
431:             WITH .Text1
432:                 .FontName    = "Arial"
433:                 .FontSize    = 9
434:                 .BorderStyle = 0

*-- Linhas 484 a 524:
484:     * hist2s) e SigCdGcr.descrs eh char(40) no schema - os dois ficam em 40.
485:     *
486:     * Get_Obs eh o UNICO campo que o legado vincula ao cursor
487:     * (ThisForm.Get_Obs.ControlSource='TmpcCust.Obss', no fim do Init): ele
488:     * espelha a observacao da LINHA CORRENTE da grade. Por isso este metodo
489:     * roda DEPOIS de ConfigurarGrade, que eh quem cria cursor_4c_Dados -
490:     * ControlSource apontando para cursor inexistente derruba o Init e a tela
491:     * nao abre (regra #41). Get_Desc NAO tem ControlSource no legado: o valor
492:     * dele vem do Seek em crSigCdGcr feito pelo AfterRowColChange da grade.
493:     *===========================================================================
494:     PROTECTED PROCEDURE ConfigurarCamposDados()
495: 
496:         *-- Say17 "Observacao :" (Label ANTES do campo: a caixa transparente
497:         *-- do Label bloquearia o clique no TextBox se viesse depois)
498:         THIS.AddObject("lbl_4c_Label17", "Label")
499:         WITH THIS.lbl_4c_Label17
500:             .Top       = 389
501:             .Left      = 82
502:             .Width     = 65
503:             .Height    = 15
504:             .AutoSize  = .F.
505:             .Alignment = 0
506:             .BackStyle = 0
507:             .FontName  = "Tahoma"
508:             .FontSize  = 8
509:             .ForeColor = RGB(90, 90, 90)
510:             .TabIndex  = 2
511:             .Caption   = "Observa" + CHR(231) + CHR(227) + "o :"
512:             .Visible   = .T.
513:         ENDWITH
514: 
515:         *-- Get_Obs - observacao da linha corrente da grade
516:         THIS.AddObject("txt_4c_Obs", "TextBox")
517:         WITH THIS.txt_4c_Obs
518:             .Top               = 387
519:             .Left              = 151
520:             .Width             = 290
521:             .Height            = 23
522:             .FontName          = "Tahoma"
523:             .FontSize          = 8
524:             .Format            = "K"

*-- Linhas 531 a 565:
531:         ENDWITH
532: 
533:         *-- ControlSource por ULTIMO no bloco: o cursor ja existe (criado em
534:         *-- ConfigurarGrade) e a partir daqui .Value passa a ESCREVER na coluna
535:         *-- do cursor, entao nenhuma atribuicao a .Value vem depois dele.
536:         THIS.txt_4c_Obs.ControlSource = "cursor_4c_Dados.Obss"
537: 
538:         *-- Say2 "Grupo :"
539:         THIS.AddObject("lbl_4c_Label2", "Label")
540:         WITH THIS.lbl_4c_Label2
541:             .Top       = 417
542:             .Left      = 111
543:             .Width     = 36
544:             .Height    = 15
545:             .AutoSize  = .F.
546:             .Alignment = 0
547:             .BackStyle = 0
548:             .FontName  = "Tahoma"
549:             .FontSize  = 8
550:             .ForeColor = RGB(90, 90, 90)
551:             .TabIndex  = 4
552:             .Caption   = "Grupo :"
553:             .Visible   = .T.
554:         ENDWITH
555: 
556:         *-- Get_Desc - descricao do grupo de centro de custo da linha corrente
557:         THIS.AddObject("txt_4c_Desc", "TextBox")
558:         WITH THIS.txt_4c_Desc
559:             .Top               = 414
560:             .Left              = 151
561:             .Width             = 150
562:             .Height            = 23
563:             .FontName          = "Tahoma"
564:             .FontSize          = 8
565:             .Format            = "K"

*-- Linhas 580 a 611:
580:         *-- Say1 "Total :" + Get_Total - soma de Valors das linhas validas
581:         *-- (Grupo e Conta preenchidos), calculada em CalcularTotais() do BO
582:         *-- e refrescada pelo GradeAfterRowColChange a cada troca de linha.
583:         THIS.AddObject("lbl_4c_Label1", "Label")
584:         WITH THIS.lbl_4c_Label1
585:             .Top       = 444
586:             .Left      = 116
587:             .Width     = 33
588:             .Height    = 15
589:             .AutoSize  = .F.
590:             .Alignment = 0
591:             .BackStyle = 0
592:             .FontName  = "Tahoma"
593:             .FontSize  = 8
594:             .ForeColor = RGB(90, 90, 90)
595:             .TabIndex  = 6
596:             .Caption   = "Total :"
597:             .Visible   = .T.
598:         ENDWITH
599: 
600:         *-- Get_Total.When -> Return .F. no legado: NUNCA editavel,
601:         *-- independente do modo - por isso ReadOnly = .T. direto, sem passar
602:         *-- por AjustarCamposPorModo (que trata so os campos condicionais).
603:         THIS.AddObject("txt_4c_Total", "TextBox")
604:         WITH THIS.txt_4c_Total
605:             .Top               = 441
606:             .Left              = 151
607:             .Width             = 108
608:             .Height            = 23
609:             .Alignment         = 3
610:             .FontName          = "Tahoma"
611:             .FontSize          = 8

*-- Linhas 622 a 651:
622:         *-- Say3 "Total Previsto :" + Get_TotPrev - soma de Valprev das
623:         *-- linhas validas. Oculto por AjustarColunasPorValPrev quando a
624:         *-- operacao nao usa valor previsto (crSIGOPOPE.valprev <> 1).
625:         THIS.AddObject("lbl_4c_Label3", "Label")
626:         WITH THIS.lbl_4c_Label3
627:             .Top       = 444
628:             .Left      = 293
629:             .Width     = 75
630:             .Height    = 15
631:             .AutoSize  = .F.
632:             .Alignment = 0
633:             .BackStyle = 0
634:             .FontName  = "Tahoma"
635:             .FontSize  = 8
636:             .ForeColor = RGB(90, 90, 90)
637:             .TabIndex  = 7
638:             .Caption   = "Total Previsto :"
639:             .Visible   = .T.
640:         ENDWITH
641: 
642:         *-- Get_TotPrev.When -> Return .F. no legado: NUNCA editavel.
643:         THIS.AddObject("txt_4c_TotPrev", "TextBox")
644:         WITH THIS.txt_4c_TotPrev
645:             .Top               = 441
646:             .Left              = 370
647:             .Width             = 108
648:             .Height            = 23
649:             .Alignment         = 3
650:             .FontName          = "Tahoma"
651:             .FontSize          = 8

*-- Linhas 721 a 774:
721:     * digitado na coluna 1 da grade e a descricao so abre para digitacao quando
722:     * aquela celula esta VAZIA - eh o fluxo "digito a descricao e o sistema
723:     * resolve o grupo" do fAcessoContab(Usuar,'D',...).
724:     *
725:     * Le o CURSOR e nao o Column1.Text1.Value: a coluna 1 esta ligada a
726:     * cursor_4c_Dados.Grupos por ControlSource, entao o cursor eh a fonte unica
727:     * e continua valendo com a grade ainda sem foco. Cursor fechado ou grade
728:     * vazia conta como "vazio", igual ao Empty() do legado sobre linha em
729:     * branco.
730:     *===========================================================================
731:     PROCEDURE GrupoDaLinhaVazio()
732:         LOCAL loc_lVazio
733: 
734:         loc_lVazio = .T.
735: 
736:         IF USED("cursor_4c_Dados")
737:             IF !EOF("cursor_4c_Dados") AND !BOF("cursor_4c_Dados")
738:                 loc_lVazio = EMPTY(cursor_4c_Dados.Grupos)
739:             ENDIF
740:         ENDIF
741: 
742:         RETURN loc_lVazio
743:     ENDPROC
744: 
745:     *===========================================================================
746:     * ContaDaLinhaVazia - equivalente a GrupoDaLinhaVazio, para a segunda
747:     * metade do When de Column3 legado
748:     * (Empty(This.Parent.Parent.Column2.Text1.Value)): a descricao da conta
749:     * (Column3/Rclis) so eh editavel quando a Conta (Column2/Contas) da linha
750:     * corrente esta vazia.
751:     *===========================================================================
752:     PROCEDURE ContaDaLinhaVazia()
753:         LOCAL loc_lVazio
754: 
755:         loc_lVazio = .T.
756: 
757:         IF USED("cursor_4c_Dados")
758:             IF !EOF("cursor_4c_Dados") AND !BOF("cursor_4c_Dados")
759:                 loc_lVazio = EMPTY(cursor_4c_Dados.Contas)
760:             ENDIF
761:         ENDIF
762: 
763:         RETURN loc_lVazio
764:     ENDPROC
765: 
766:     *===========================================================================
767:     * DescContaGradeEditavel - When do TextBoxDescContaCcusc_4c (Column3,
768:     * celula "Descricao da Conta"). Mesma logica de ContaDaLinhaVazia, exposta
769:     * para a celula da grade (regra #18/#46).
770:     *===========================================================================
771:     PROCEDURE DescContaGradeEditavel()
772:         RETURN INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR") AND THIS.ContaDaLinhaVazia()
773:     ENDPROC
774: 

*-- Linhas 783 a 819:
783:     * PUBLIC de proposito: alvo de BINDEVENT (regra #3).
784:     *===========================================================================
785:     PROCEDURE GradeAfterRowColChange(par_nColIndex)
786:         LOCAL loc_cDescricao
787: 
788:         IF !USED("cursor_4c_Dados") OR EOF("cursor_4c_Dados") OR BOF("cursor_4c_Dados")
789:             RETURN
790:         ENDIF
791: 
792:         loc_cDescricao = THIS.this_oBusinessObject.BuscarDescricaoGrupo(ALLTRIM(cursor_4c_Dados.Grupos))
793: 
794:         IF PEMSTATUS(THIS, "txt_4c_Desc", 5)
795:             THIS.txt_4c_Desc.Value = loc_cDescricao
796:             THIS.txt_4c_Desc.Refresh()
797:         ENDIF
798: 
799:         IF PEMSTATUS(THIS, "txt_4c_Obs", 5)
800:             THIS.txt_4c_Obs.Value = cursor_4c_Dados.Obss
801:             THIS.txt_4c_Obs.Refresh()
802:         ENDIF
803: 
804:         THIS.this_oBusinessObject.CalcularTotais("cursor_4c_Dados")
805: 
806:         IF PEMSTATUS(THIS, "txt_4c_Total", 5)
807:             THIS.txt_4c_Total.Value = THIS.this_oBusinessObject.this_nTotal
808:             THIS.txt_4c_Total.Refresh()
809:         ENDIF
810: 
811:         IF PEMSTATUS(THIS, "txt_4c_TotPrev", 5)
812:             THIS.txt_4c_TotPrev.Value = THIS.this_oBusinessObject.this_nTotalPrevisto
813:             THIS.txt_4c_TotPrev.Refresh()
814:         ENDIF
815: 
816:         THIS.AjustarCamposPorModo()
817:     ENDPROC
818: 
819:     *===========================================================================

*-- Linhas 852 a 873:
852:         loc_cCodigo = THIS.this_oBusinessObject.BuscarCodigoGrupoPorDescricao(loc_cDescricao)
853: 
854:         IF EMPTY(loc_cCodigo)
855:             THIS.AbrirLookupGrupoGradePorDescricao()
856:         ELSE
857:             IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
858:                 REPLACE Grupos WITH loc_cCodigo IN cursor_4c_Dados
859:             ENDIF
860:             THIS.grd_4c_Dados.Refresh()
861:             THIS.AjustarCamposPorModo()
862:         ENDIF
863:     ENDPROC
864: 
865:     *===========================================================================
866:     * AbrirLookupGrupoGradePorDescricao - picker de SigCdGcr pela descricao,
867:     * chamado quando a busca exata por descricao nao resolve um codigo unico
868:     * (regra #50: sem MsgAviso + sem apagar o digitado, so abre o picker).
869:     *===========================================================================
870:     PROCEDURE AbrirLookupGrupoGradePorDescricao()
871:         LOCAL loc_oBusca, loc_cDescricao
872: 
873:         loc_cDescricao = ALLTRIM(NVL(THIS.txt_4c_Desc.Value, ""))

*-- Linhas 885 a 906:
885:                 ENDIF
886: 
887:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGcrDesc")
888:                     SELECT cursor_4c_BuscaGcrDesc
889:                     THIS.txt_4c_Desc.Value = ALLTRIM(cursor_4c_BuscaGcrDesc.descrs)
890:                     IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
891:                         REPLACE Grupos WITH ALLTRIM(cursor_4c_BuscaGcrDesc.codigos) IN cursor_4c_Dados
892:                     ENDIF
893:                     THIS.grd_4c_Dados.Refresh()
894:                     THIS.AjustarCamposPorModo()
895:                 ENDIF
896: 
897:                 loc_oBusca.Release()
898:             ENDIF
899:         CATCH TO loException
900:             MostrarErro("Erro ao abrir busca de grupo:" + CHR(13) + loException.Message, ;
901:                 "FormSIGCCUSC.AbrirLookupGrupoGradePorDescricao")
902:         ENDTRY
903: 
904:         IF USED("cursor_4c_BuscaGcrDesc")
905:             USE IN cursor_4c_BuscaGcrDesc
906:         ENDIF

*-- Linhas 917 a 949:
917:         LOCAL loc_cValor, loc_cDescricao
918: 
919:         loc_cValor = ALLTRIM(NVL(par_oTxt.Value, ""))
920: 
921:         IF EMPTY(loc_cValor)
922:             IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
923:                 REPLACE Rclis WITH "" IN cursor_4c_Dados
924:             ENDIF
925:             RETURN .T.
926:         ENDIF
927: 
928:         loc_cDescricao = THIS.this_oBusinessObject.BuscarDescricaoConta(loc_cValor)
929: 
930:         IF EMPTY(loc_cDescricao)
931:             THIS.AbrirLookupContaGrade(par_oTxt)
932:         ELSE
933:             IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
934:                 REPLACE Rclis WITH loc_cDescricao IN cursor_4c_Dados
935:             ENDIF
936:         ENDIF
937: 
938:         RETURN .T.
939:     ENDPROC
940: 
941:     *===========================================================================
942:     * AbrirLookupContaGrade - picker de SigCdCli pelo codigo (iclis), para a
943:     * celula "Conta" (Column2). Escreve o codigo na propria celula (par_oTxt)
944:     * e a descricao na celula vizinha Column3/Rclis.
945:     *===========================================================================
946:     PROCEDURE AbrirLookupContaGrade(par_oTxt)
947:         LOCAL loc_oBusca, loc_cValor
948: 
949:         loc_cValor = ALLTRIM(NVL(par_oTxt.Value, ""))

*-- Linhas 961 a 982:
961:                 ENDIF
962: 
963:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaConta")
964:                     SELECT cursor_4c_BuscaConta
965:                     par_oTxt.Value = ALLTRIM(cursor_4c_BuscaConta.iclis)
966:                     IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
967:                         REPLACE Rclis WITH ALLTRIM(cursor_4c_BuscaConta.rclis) IN cursor_4c_Dados
968:                     ENDIF
969:                 ENDIF
970: 
971:                 loc_oBusca.Release()
972:             ENDIF
973:         CATCH TO loException
974:             MostrarErro("Erro ao abrir busca de conta:" + CHR(13) + loException.Message, ;
975:                 "FormSIGCCUSC.AbrirLookupContaGrade")
976:         ENDTRY
977: 
978:         IF USED("cursor_4c_BuscaConta")
979:             USE IN cursor_4c_BuscaConta
980:         ENDIF
981:     ENDPROC
982: 

*-- Linhas 990 a 1022:
990:         LOCAL loc_cDescricao, loc_cCodigo
991: 
992:         loc_cDescricao = ALLTRIM(NVL(par_oTxt.Value, ""))
993: 
994:         IF EMPTY(loc_cDescricao)
995:             IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
996:                 REPLACE Contas WITH "" IN cursor_4c_Dados
997:             ENDIF
998:             RETURN .T.
999:         ENDIF
1000: 
1001:         loc_cCodigo = THIS.this_oBusinessObject.BuscarCodigoContaPorDescricao(loc_cDescricao)
1002: 
1003:         IF EMPTY(loc_cCodigo)
1004:             THIS.AbrirLookupContaGradePorDescricao(par_oTxt)
1005:         ELSE
1006:             IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1007:                 REPLACE Contas WITH loc_cCodigo IN cursor_4c_Dados
1008:             ENDIF
1009:         ENDIF
1010: 
1011:         RETURN .T.
1012:     ENDPROC
1013: 
1014:     *===========================================================================
1015:     * AbrirLookupContaGradePorDescricao - picker de SigCdCli pelo nome
1016:     * (rclis), para a celula "Descricao da Conta" (Column3). Escreve o nome na
1017:     * propria celula (par_oTxt) e o codigo na celula vizinha Column2/Contas.
1018:     *===========================================================================
1019:     PROCEDURE AbrirLookupContaGradePorDescricao(par_oTxt)
1020:         LOCAL loc_oBusca, loc_cValor
1021: 
1022:         loc_cValor = ALLTRIM(NVL(par_oTxt.Value, ""))

*-- Linhas 1034 a 1055:
1034:                 ENDIF
1035: 
1036:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaContaDesc")
1037:                     SELECT cursor_4c_BuscaContaDesc
1038:                     par_oTxt.Value = ALLTRIM(cursor_4c_BuscaContaDesc.rclis)
1039:                     IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1040:                         REPLACE Contas WITH ALLTRIM(cursor_4c_BuscaContaDesc.iclis) IN cursor_4c_Dados
1041:                     ENDIF
1042:                 ENDIF
1043: 
1044:                 loc_oBusca.Release()
1045:             ENDIF
1046:         CATCH TO loException
1047:             MostrarErro("Erro ao abrir busca de conta:" + CHR(13) + loException.Message, ;
1048:                 "FormSIGCCUSC.AbrirLookupContaGradePorDescricao")
1049:         ENDTRY
1050: 
1051:         IF USED("cursor_4c_BuscaContaDesc")
1052:             USE IN cursor_4c_BuscaContaDesc
1053:         ENDIF
1054:     ENDPROC
1055: 

*-- Linhas 1099 a 1108:
1099:             THIS.txt_4c_TotPrev.Visible = .F.
1100:         ENDIF
1101: 
1102:         IF PEMSTATUS(THIS, "lbl_4c_Label3", 5)
1103:             THIS.lbl_4c_Label3.Visible = .F.
1104:         ENDIF
1105: 
1106:         loc_oGrid.Refresh()
1107: 
1108:         RETURN .T.

*-- Linhas 1120 a 1201:
1120:         LOCAL loc_lSucesso, loc_oErro
1121: 
1122:         loc_lSucesso = .F.
1123: 
1124:         TRY
1125:             loc_lSucesso = THIS.this_oBusinessObject.CarregarRateio("cursor_4c_Dados")
1126:             THIS.RepintarGrade()
1127:         CATCH TO loc_oErro
1128:             MsgErro(loc_oErro.Message + CHR(13) + ;
1129:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1130:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Dados")
1131:             loc_lSucesso = .F.
1132:         ENDTRY
1133: 
1134:         RETURN loc_lSucesso
1135:     ENDPROC
1136: 
1137:     *===========================================================================
1138:     * RepintarGrade - METODO UNICO de repintura (legado: Select TmpcCust /
1139:     * Go top / Thisform.GradCusto.Refresh). Popular o cursor NAO repinta a
1140:     * grade sozinho: sem isto a grade fica visualmente vazia com o cursor cheio.
1141:     * Qualquer caminho que mexa nas linhas do rateio passa por aqui.
1142:     *===========================================================================
1143:     PROCEDURE RepintarGrade()
1144:         IF !USED("cursor_4c_Dados")
1145:             RETURN .F.
1146:         ENDIF
1147: 
1148:         SELECT cursor_4c_Dados
1149:         GO TOP
1150: 
1151:         THIS.grd_4c_Dados.Refresh()
1152: 
1153:         RETURN .T.
1154:     ENDPROC
1155: 
1156:     *===========================================================================
1157:     * ConfigurarBotaoEncerrar - botao OK do legado (layout.json Top=3/Left=725,
1158:     * Picture=cadastro_sair_60.jpg, Caption="Encerrar"). Dimensoes/fontes/cores
1159:     * herdadas da classe fwbtng (docs/FRAMEWORK_class_codigo_fonte.txt:3495).
1160:     * Shape1 (decorativo, atras do botao) transcrito do dump - BackStyle=0 e
1161:     * BorderStyle=0 deixam a forma sem desenho visivel, igual ao legado.
1162:     *===========================================================================
1163:     PROTECTED PROCEDURE ConfigurarBotaoEncerrar()
1164:         THIS.AddObject("shp_4c_Shape1", "Shape")
1165:         WITH THIS.shp_4c_Shape1
1166:             .Top          = 7
1167:             .Left         = 699
1168:             .Width        = 90
1169:             .Height       = 110
1170:             .BackStyle    = 0
1171:             .BorderStyle  = 0
1172:             .BorderColor  = RGB(136, 189, 188)
1173:             .Visible      = .T.
1174:         ENDWITH
1175: 
1176:         THIS.AddObject("cmd_4c_OK", "CommandButton")
1177:         WITH THIS.cmd_4c_OK
1178:             .Top            = 3
1179:             .Left           = 725
1180:             .Width          = 80
1181:             .Height         = 100
1182:             .FontName       = "Comic Sans MS"
1183:             .FontBold       = .T.
1184:             .FontItalic     = .T.
1185:             .FontSize       = 8
1186:             .WordWrap       = .T.
1187:             .MousePointer   = 15
1188:             .ForeColor      = RGB(90, 90, 90)
1189:             .BackColor      = RGB(255, 255, 255)
1190:             .Themes           = .T.
1191:             .Picture        = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
1192:             .Caption        = "Encerrar"
1193:             .Visible        = .T.
1194:         ENDWITH
1195: 
1196:         BINDEVENT(THIS.cmd_4c_OK, "Click", THIS, "BtnEncerrarClick")
1197:     ENDPROC
1198: 
1199:     *===========================================================================
1200:     * PrepararModo - equivalente migrado do pcEscolha do legado. O SCX
1201:     * original NAO TEM botoes Incluir/Alterar/Visualizar/Excluir - o UNICO


### BO (C:\4c\projeto\app\classes\SIGCCUSCBO.prg):
*==============================================================================
* SIGCCUSCBO.prg - Business Object para Rateio de Centro de Custo do Titulo
* Herda de: BusinessBase
* Form original: SIGCCUSC.SCX ("Centros de Custo")
* Tipo: OPERACIONAL - dialogo modal chamado pelo form de Titulos a Pagar/
*       Receber (Cstitulos) para ratear o valor do titulo entre Grupo/Conta
*       de centro de custo. Nao e um cadastro CRUD proprio: as linhas do
*       rateio vivem num cursor de grade (TmpcCust no legado), LIDAS de
*       SigMvCcr (ou SigMvCpv quando RealPrevs = 2).
*
* SOMENTE LEITURA: este BO consulta o rateio e calcula os totais do rodape;
* quem o PERSISTE e o form de titulos que abre o dialogo. Ver o bloco de
* comentario no fim do arquivo, logo antes do ENDDEFINE, para a prova no dump
* e o porque de Inserir/Atualizar/ExecutarExclusao nao serem sobrescritos.
*==============================================================================
DEFINE CLASS SIGCCUSCBO AS BusinessBase

    *-- Contexto do titulo (Cstitulos) que abriu o dialogo
    this_cEmpDopNcs    = ""   && Chave do titulo pai (EmpDopNcs = Emps+Dopcs+Opers+Numcs)
    this_nNumcs        = 0    && Numero do titulo (Nume = Cstitulos.numcs)
    this_cOpers        = ""   && Tipo do titulo: "C" (credito/receber) ou "D" (debito/pagar)
    this_cEmps         = ""   && Empresa do titulo (LcEmp = Cstitulos.Emps)
    this_cGrupos       = ""   && Grupo da conta do titulo (LcGrupo = Cstitulos.Sgrupos)
    this_cContas       = ""   && Conta do titulo (LcConta = Cstitulos.Scontas)
    this_cGrpCad3s     = ""   && Grupo cadastrado alternativo (crSIGOPOPE.grpcad3s)
    this_nRealPrevs    = 0    && Flag crSIGOPOPE.RealPrevs (2 = SigMvCpv / outro = SigMvCcr)
    this_cOperacaoCod  = ""   && crSIGOPOPE.opers char(2) - "CR" escolhe o par de transito a PAGAR
    this_nValPrev      = 1    && crSIGOPOPE.valprev - 1 = grade exibe a coluna "Valor Previsto".
    *-- Default 1 (layout completo): a coluna so e removida quando se sabe
    *-- POSITIVAMENTE que a operacao nao usa valor previsto (CarregarOperacao).

    *-- Grupo/Conta de transito, lidos de SigCdPam conforme o tipo do titulo
    this_cGrupoTran    = ""   && GrupoPags (Opers="CR") ou GrupoRecs de SigCdPam
    this_cContaTran    = ""   && ContaPags (Opers="CR") ou ContaRecs de SigCdPam
    this_cTipoLanc     = ""   && "D"/"C" calculado - oposto de this_cOpers (LcOper)

    *-- Totais e descricao exibidos no rodape do dialogo (reflexo da grade)
    this_cDescricaoGrupo = ""  && Descricao do grupo da linha corrente (Get_Desc)
    this_cObservacao      = "" && Observacao da linha corrente (Get_Obs)
    this_nTotal           = 0  && Soma de Valors das linhas validas (Get_Total)
    this_nTotalPrevisto   = 0  && Soma de Valprev das linhas validas (Get_TotPrev)

    *-- Linha de rateio (centro de custo) em edicao - corresponde a UM registro
    *-- de SigMvCcr (ou SigMvCpv quando this_nRealPrevs = 2), nao ao titulo pai
    this_cCidChaves      = ""  && PK (cidchaves) da linha corrente, lida do banco por CarregarRateio/CarregarDoCursor
    this_cLinGrupos      = ""  && Grupo do centro de custo da linha (TmpcCust.Grupos)
    this_cLinContas      = ""  && Conta do centro de custo da linha (TmpcCust.Contas)
    this_cLinDescConta   = ""  && Descricao da conta, somente exibicao (Get_Desc / Column3)
    this_nLinValor       = 0   && Valor rateado da linha (TmpcCust.Valors)
    this_nLinValorPrev   = 0   && Valor previsto rateado da linha (TmpcCust.Valprev)
    this_cLinObs         = ""  && Observacao da linha (TmpcCust.Obss / coluna hists)
    this_cDopcs          = ""  && Codigo do documento do titulo (extraido de this_cEmpDopNcs)

    *--------------------------------------------------------------------------
    * INIT - Define a tabela principal de consulta e a chave do rateio
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT("SigMvCcr")

        * A chave real do legado e composta - Emps + Dopcs + Opers + Tipos +
        * Str(Numcs,6) + Grupos + Contas (tag EmpDopOpc). this_cCampoChave
        * guarda o campo inicial dessa composicao; ObterChavePrimaria()
        * (Fase 2) monta a chave completa a partir das properties acima.
        THIS.this_cCampoChave = "Dopcs"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDados - Limpa so a LINHA de rateio em edicao (Grupo/Conta/Valor/
    * Valprev/Obs). O contexto do titulo (this_cEmps/this_cGrupos/this_nNumcs/
    * this_cEmpDopNcs/...) e definido uma unica vez quando o dialogo abre e
    * permanece o mesmo para todas as linhas da grade.
    *--------------------------------------------------------------------------
    PROCEDURE LimparDados()
        DODEFAULT()

        THIS.this_cCidChaves    = ""
        THIS.this_cLinGrupos    = ""
        THIS.this_cLinContas    = ""
        THIS.this_cLinDescConta = ""
        THIS.this_nLinValor     = 0
        THIS.this_nLinValorPrev = 0
        THIS.this_cLinObs       = ""
    ENDPROC

    *--------------------------------------------------------------------------
    * InicializarValoresPadrao - Hook chamado por NovoRegistro(). Deriva o
    * codigo do documento do titulo (Dopcs) a partir de this_cEmpDopNcs quando
    * ainda nao foi definido - a chave real EmpDopNcs e Emps(3)+Dopcs(20)+
    * Str(Numcs,6) = 29 posicoes (char(29) no schema).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE InicializarValoresPadrao()
        IF EMPTY(ALLTRIM(NVL(THIS.this_cDopcs, ""))) AND !EMPTY(ALLTRIM(NVL(THIS.this_cEmpDopNcs, "")))
            THIS.this_cDopcs = SUBSTR(PADR(THIS.this_cEmpDopNcs, 29), 4, 20)
        ENDIF
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDados - Validacoes minimas de consistencia da linha de rateio.
    * A validacao de acesso/existencia de Grupo e Conta (fAcessoContab/
    * fAcessoContas no legado) e responsabilidade do Form (lookup da celula
    * da grade) - aqui so garantimos que a linha tem o minimo para ser uma
    * linha de rateio legivel (Grupo, Conta e ao menos um dos valores).
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDados()
        IF EMPTY(ALLTRIM(NVL(THIS.this_cLinGrupos, "")))
            THIS.this_cMensagemErro = "Informe o Grupo do centro de custo."
            RETURN .F.
        ENDIF

        IF EMPTY(ALLTRIM(NVL(THIS.this_cLinContas, "")))
            THIS.this_cMensagemErro = "Informe a Conta do centro de custo."
            RETURN .F.
        ENDIF

        IF NVL(THIS.this_nLinValor, 0) = 0 AND NVL(THIS.this_nLinValorPrev, 0) = 0
            THIS.this_cMensagemErro = "Informe o Valor ou o Valor Previsto do rateio."
            RETURN .F.
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Carrega uma linha de SigMvCcr/SigMvCpv (ja selecionada
    * na grade) para as properties do BO, que alimentam a descricao e os totais
    * exibidos no rodape do dialogo.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        IF VARTYPE(par_cAliasCursor) != "C" OR !USED(par_cAliasCursor)
            RETURN .F.
        ENDIF

        SELECT (par_cAliasCursor)

        THIS.this_cCidChaves    = TratarNulo(cidchaves, "")
        THIS.this_cEmps         = TratarNulo(emps, "")
        THIS.this_cLinGrupos    = TratarNulo(grupos, "")
        THIS.this_cLinContas    = TratarNulo(contas, "")
        THIS.this_nLinValor     = TratarNulo(valors, 0)
        THIS.this_nLinValorPrev = TratarNulo(valprev, 0)
        THIS.this_cLinObs       = TratarNulo(hists, "")
        THIS.this_cOpers        = TratarNulo(sopers, "")
        THIS.this_cTipoLanc     = TratarNulo(opers, "")
        THIS.this_nNumcs        = TratarNulo(numcs, 0)
        THIS.this_cEmpDopNcs    = TratarNulo(empdopncs, "")
        THIS.this_cDopcs        = TratarNulo(dopcs, "")

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ResolverDopcs - Devolve o codigo do documento do titulo (Dopcs). No
    * legado era o global _Dopc; aqui vem de this_cDopcs ou e extraido de
    * this_cEmpDopNcs, que e POSICIONAL: Emps(3) + Dopcs(20) + Str(Numcs,6) =
    * char(29). Por isso o SUBSTR usa PADR(...,29) antes de cortar (regra #42).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ResolverDopcs()
        LOCAL loc_cDopcs

        loc_cDopcs = ALLTRIM(NVL(THIS.this_cDopcs, ""))

        IF EMPTY(loc_cDopcs) AND !EMPTY(ALLTRIM(NVL(THIS.this_cEmpDopNcs, "")))
            loc_cDopcs = ALLTRIM(SUBSTR(PADR(THIS.this_cEmpDopNcs, 29), 4, 20))
            THIS.this_cDopcs = loc_cDopcs
        ENDIF

        RETURN loc_cDopcs
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarOperacao - Le o registro de SIGOPOPE do documento do titulo. No
    * legado esse registro chegava pronto no cursor compartilhado crSIGOPOPE,
    * pre-carregado pelo form de Titulos na mesma DataSession; aqui a leitura e
    * explicita (PILAR 3). Preenche:
    *   this_cOperacaoCod -> opers     ("CR" decide o par Grupo/Conta de transito)
    *   this_nValPrev     -> valprev   (1 = grade exibe a coluna Valor Previsto)
    *   this_nRealPrevs   -> realprevs (2 = o rateio vive em SigMvCpv)
    *   this_cGrpCad3s    -> grpcad3s
    * Os dois ultimos so sao preenchidos quando o chamador NAO os informou - o
    * contexto passado explicitamente pelo form pai tem precedencia.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarOperacao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro, loc_cDopcs

        loc_cDopcs = THIS.ResolverDopcs()

        IF EMPTY(loc_cDopcs)
            THIS.this_cMensagemErro = "Documento do t" + CHR(237) + "tulo n" + CHR(227) + "o informado."
            RETURN .F.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_OpeTmp")
                USE IN cursor_4c_OpeTmp
            ENDIF

            loc_cSQL = "SELECT opers, valprev, realprevs, grpcad3s" + ;
                " FROM SIGOPOPE" + ;
                " WHERE dopes = " + EscaparSQL(loc_cDopcs)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_OpeTmp")

            IF loc_nResultado >= 0 AND USED("cursor_4c_OpeTmp")
                SELECT cursor_4c_OpeTmp

                IF RECCOUNT("cursor_4c_OpeTmp") > 0
                    GO TOP

                    THIS.this_cOperacaoCod = ALLTRIM(TratarNulo(cursor_4c_OpeTmp.opers, ""))
                    THIS.this_nValPrev     = TratarNulo(cursor_4c_OpeTmp.valprev, 1)

                    IF NVL(THIS.this_nRealPrevs, 0) = 0
                        THIS.this_nRealPrevs = TratarNulo(cursor_4c_OpeTmp.realprevs, 0)
                    ENDIF

                    IF EMPTY(ALLTRIM(NVL(THIS.this_cGrpCad3s, "")))
                        THIS.this_cGrpCad3s = ALLTRIM(TratarNulo(cursor_4c_OpeTmp.grpcad3s, ""))
                    ENDIF

                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o [" + loc_cDopcs + ;
                        "] n" + CHR(227) + "o cadastrada."
                ENDIF
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao ler a opera" + CHR(231) + CHR(227) + "o do t" + CHR(237) + "tulo:" + ;
                    CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

            IF USED("cursor_4c_OpeTmp")
                USE IN cursor_4c_OpeTmp
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Ler Opera" + CHR(231) + CHR(227) + "o")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ResolverTransito - Le o par Grupo/Conta de TRANSITO em SigCdPam, que o
    * legado lia do cursor crSigCdPam:
    *     If crSIGOPOPE.Opers = [CR]
    *         GrupoTran = crSigCdPam.GrupoPags / ContaTran = crSigCdPam.ContaPags
    *     Else
    *         GrupoTran = crSigCdPam.GrupoRecs / ContaTran = crSigCdPam.ContaRecs
    *     EndIf
    * SigCdPam e tabela de parametros de UMA LINHA - NUNCA filtrar por empresa
    * (nao existe coluna de empresa nela).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ResolverTransito()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro, loc_lPagar

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_PamTmp")
                USE IN cursor_4c_PamTmp
            ENDIF

            loc_cSQL = "SELECT grupopags, contapags, gruporecs, contarecs FROM SigCdPam"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_PamTmp")

            IF loc_nResultado >= 0 AND USED("cursor_4c_PamTmp")
                SELECT cursor_4c_PamTmp

                IF RECCOUNT("cursor_4c_PamTmp") > 0
                    GO TOP

                    loc_lPagar = (UPPER(ALLTRIM(NVL(THIS.this_cOperacaoCod, ""))) == "CR")

                    IF loc_lPagar
                        THIS.this_cGrupoTran = ALLTRIM(TratarNulo(cursor_4c_PamTmp.grupopags, ""))
                        THIS.this_cContaTran = ALLTRIM(TratarNulo(cursor_4c_PamTmp.contapags, ""))
                    ELSE
                        THIS.this_cGrupoTran = ALLTRIM(TratarNulo(cursor_4c_PamTmp.gruporecs, ""))
                        THIS.this_cContaTran = ALLTRIM(TratarNulo(cursor_4c_PamTmp.contarecs, ""))
                    ENDIF

                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Par" + CHR(226) + "metros do sistema (SigCdPam) n" + ;
                        CHR(227) + "o encontrados."
                ENDIF
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao ler os par" + CHR(226) + "metros do sistema:" + CHR(13) + ;
                    THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

            IF USED("cursor_4c_PamTmp")
                USE IN cursor_4c_PamTmp
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Ler Par" + CHR(226) + "metros")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarDescricaoGrupo - Descricao do grupo de centro de custo (SigCdGcr).
    * Substitui a parte de RESOLUCAO DE DESCRICAO de fAcessoContab(Usuar,'C',...)
    * do legado - a parte de ACESSO do usuario nao foi portada (padrao ja
    * adotado em CRCBO.BuscarDescricaoGrupo).
    *--------------------------------------------------------------------------
    PROCEDURE BuscarDescricaoGrupo(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_cDescricao, loc_oErro
        loc_cDescricao = ""

        TRY
            IF !EMPTY(ALLTRIM(NVL(par_cCodigo, ""))) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_BuscaGcr")
                    USE IN cursor_4c_BuscaGcr
                ENDIF

                loc_cSQL = "SELECT descrs FROM SigCdGcr WHERE codigos = " + ;
                    EscaparSQL(ALLTRIM(par_cCodigo))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGcr")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaGcr")
                    IF !EOF("cursor_4c_BuscaGcr")
                        loc_cDescricao = ALLTRIM(cursor_4c_BuscaGcr.descrs)
                    ENDIF
                ENDIF

                IF USED("cursor_4c_BuscaGcr")
                    USE IN cursor_4c_BuscaGcr
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cDescricao = ""
        ENDTRY

        RETURN loc_cDescricao
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarDescricaoConta - Nome/Razao da conta (SigCdCli.rclis) pelo codigo
    * (iclis). Substitui a parte de RESOLUCAO DE DESCRICAO de
    * fAcessoContas(Usuar,lcGrupo,'C',...) do legado - a parte de ACESSO do
    * usuario e o filtro por Grupo nao foram portados (o legado so usava o
    * Grupo para a checagem de acesso, nao para restringir o universo de
    * contas).
    *--------------------------------------------------------------------------
    PROCEDURE BuscarDescricaoConta(par_cCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_cDescricao, loc_oErro
        loc_cDescricao = ""

        TRY
            IF !EMPTY(ALLTRIM(NVL(par_cCodigo, ""))) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_BuscaCli")
                    USE IN cursor_4c_BuscaCli
                ENDIF

                loc_cSQL = "SELECT rclis FROM SigCdCli WHERE iclis = " + ;
                    EscaparSQL(ALLTRIM(par_cCodigo))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCli")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaCli")
                    IF !EOF("cursor_4c_BuscaCli")
                        loc_cDescricao = ALLTRIM(cursor_4c_BuscaCli.rclis)
                    ENDIF
                ENDIF

                IF USED("cursor_4c_BuscaCli")
                    USE IN cursor_4c_BuscaCli
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cDescricao = ""
        ENDTRY

        RETURN loc_cDescricao
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarCodigoGrupoPorDescricao - Resolve o codigo (codigos) do grupo de
    * centro de custo a partir da descricao (descrs) digitada - sentido
    * RECIPROCO do lookup de grupo. Substitui a parte de RESOLUCAO DE
    * DESCRICAO de fAcessoContab(Usuar,'D',...) do legado.
    *--------------------------------------------------------------------------
    PROCEDURE BuscarCodigoGrupoPorDescricao(par_cDescricao)
        LOCAL loc_cSQL, loc_nResultado, loc_cCodigo, loc_oErro
        loc_cCodigo = ""

        TRY
            IF !EMPTY(ALLTRIM(NVL(par_cDescricao, ""))) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_BuscaGcr")
                    USE IN cursor_4c_BuscaGcr
                ENDIF

                loc_cSQL = "SELECT codigos FROM SigCdGcr WHERE descrs = " + ;
                    EscaparSQL(ALLTRIM(par_cDescricao))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGcr")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaGcr")
                    IF !EOF("cursor_4c_BuscaGcr")
                        loc_cCodigo = ALLTRIM(cursor_4c_BuscaGcr.codigos)
                    ENDIF
                ENDIF

                IF USED("cursor_4c_BuscaGcr")
                    USE IN cursor_4c_BuscaGcr
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cCodigo = ""
        ENDTRY

        RETURN loc_cCodigo
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarCodigoContaPorDescricao - Resolve o codigo (iclis) a partir do
    * nome/razao (rclis) digitado - sentido RECIPROCO do lookup de conta.
    * Substitui a parte de RESOLUCAO DE DESCRICAO de
    * fAcessoContas(Usuar,lcGrupo,'D',...) do legado.
    *--------------------------------------------------------------------------
    PROCEDURE BuscarCodigoContaPorDescricao(par_cDescricao)
        LOCAL loc_cSQL, loc_nResultado, loc_cCodigo, loc_oErro
        loc_cCodigo = ""

        TRY
            IF !EMPTY(ALLTRIM(NVL(par_cDescricao, ""))) AND TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
                IF USED("cursor_4c_BuscaCli")
                    USE IN cursor_4c_BuscaCli
                ENDIF

                loc_cSQL = "SELECT iclis FROM SigCdCli WHERE rclis = " + ;
                    EscaparSQL(ALLTRIM(par_cDescricao))

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCli")

                IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaCli")
                    IF !EOF("cursor_4c_BuscaCli")
                        loc_cCodigo = ALLTRIM(cursor_4c_BuscaCli.iclis)
                    ENDIF
                ENDIF

                IF USED("cursor_4c_BuscaCli")
                    USE IN cursor_4c_BuscaCli
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_cCodigo = ""
        ENDTRY

        RETURN loc_cCodigo
    ENDPROC

    *--------------------------------------------------------------------------
    * EsvaziarGrade - Limpa o cursor da grade PRESERVANDO estrutura e binding do
    * Grid (Zap In <cursor> do legado). Fechar e recriar o alias derrubaria
    * RecordSource/ControlSource e a grade ficaria vazia para sempre.
    * SET SAFETY e escopado por data session: com SAFETY ON o ZAP abre o dialogo
    * "Are you sure?" e CONGELA a tela - por isso o guard.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE EsvaziarGrade(par_cAlias)
        LOCAL loc_cSafety

        IF VARTYPE(par_cAlias) != "C" OR !USED(par_cAlias)
            RETURN .F.
        ENDIF

        loc_cSafety = SET("SAFETY")
        SET SAFETY OFF

        SELECT (par_cAlias)
        ZAP

        IF loc_cSafety = "ON"
            SET SAFETY ON
        ENDIF

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CalcularTotais - FONTE UNICA dos totais do rodape. Transcricao do legado
    * (Gradcusto.AfterRowColChange):
    *     Posic = Recno('TmpcCust')
    *     Sum Valors  to Totals  For ( !IsEmpty(Grupos) and !IsEmpty(Contas) )
    *     Sum Valprev to Totprev For ( !IsEmpty(Grupos) and !IsEmpty(Contas) )
    *     Go Posic
    * O criterio "Grupo E Conta preenchidos" EXCLUI as linhas em branco - nao e
    * o mesmo que somar tudo. O RECNO() e reposto porque SUM move o ponteiro.
    *--------------------------------------------------------------------------
    PROCEDURE CalcularTotais(par_cAliasGrade)
        LOCAL loc_cAlias, loc_nPosic, loc_nTotal, loc_nTotalPrev

        loc_cAlias = IIF(VARTYPE(par_cAliasGrade) = "C" AND !EMPTY(par_cAliasGrade), ;
            ALLTRIM(par_cAliasGrade), "cursor_4c_Dados")

        THIS.this_nTotal         = 0
        THIS.this_nTotalPrevisto = 0

        IF !USED(loc_cAlias)
            RETURN .F.
        ENDIF

        SELECT (loc_cAlias)

        loc_nPosic     = RECNO()
        loc_nTotal     = 0
        loc_nTotalPrev = 0

        SUM Valors  TO loc_nTotal     FOR !EMPTY(Grupos) AND !EMPTY(Contas)
        SUM Valprev TO loc_nTotalPrev FOR !EMPTY(Grupos) AND !EMPTY(Contas)

        IF RECCOUNT(loc_cAlias) > 0
            IF loc_nPosic > 0 AND loc_nPosic <= RECCOUNT(loc_cAlias)
                GO loc_nPosic
            ELSE
                GO TOP
            ENDIF
        ENDIF

        THIS.this_nTotal         = NVL(loc_nTotal, 0)
        THIS.this_nTotalPrevisto = NVL(loc_nTotalPrev, 0)

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarRateio - Popula o cursor da grade com as linhas de rateio do
    * titulo. Transcricao do Init legado (SIGCCUSC.SCX):
    *
    *   LcOper = Iif(Oper=[C],[D],[C])                     && contrapartida
    *   If LcGrupo=GrupoTran and LcConta=ContaTran         && guarda do transito
    *       CursorQuery(Iif(RealPrevs=2,'SigMvCpv','SigMvCcr'),'CrMccr','EmpDopNcs',lcEDNc)
    *       Index On Emps+Dopcs+Opers+Tipos+Str(Numcs,6)+Grupos+Contas Tag EmpDopOpc
    *       Seek LcEmp+_Dopc+LcOper+[C]+Str(Nume,6)
    *       Scan While Emps+Dopcs+Opers+Tipos+Str(Numcs,6) = <mesma chave>
    *           If Sgrupos=GrupoTran and Scontas=ContaTran
    *               ... m.Notitulos = m.Numcs / m.Obss = m.Hist2s
    *               ... m.Rclis = crSigCdCli.Rclis  (requery por m.Contas)
    *           Endif
    *       EndScan
    *   EndIf
    *
    * O Seek + Scan While sobre a chave POSICIONAL de 31 posicoes (Emps(3) +
    * Dopcs(20) + Opers(1) + Tipos(1) + Str(Numcs,6)) virou igualdade coluna a
    * coluna no WHERE - equivalente e imune ao erro de padding da regra #42; o
    * ORDER BY reproduz a ordem do indice EmpDopOpc.
    *
    * DIVERGENCIA DELIBERADA, documentada: no legado o
    * "Insert Into TmpcCust From MemVar" esta FORA do If Sgrupos/Scontas, logo
    * uma linha que nao casa o transito seria inserida com o conteudo de MemVar
    * da linha ANTERIOR (e, na primeira iteracao, com variaveis inexistentes).
    * Aqui o par Sgrupos/Scontas entra no WHERE: a grade recebe exatamente as
    * linhas que o legado scatterava, sem a duplicata acidental.
    *
    * A grade e SEMPRE esvaziada antes - inclusive quando o rateio nao se
    * aplica, porque o legado cria TmpcCust vazio e so o preenche dentro da
    * guarda do transito.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarRateio(par_cAliasGrade)
        LOCAL loc_cAlias, loc_cTabela, loc_cDopcs, loc_cSQL, loc_nResultado, ;
              loc_lSucesso, loc_oErro

        loc_cAlias = IIF(VARTYPE(par_cAliasGrade) = "C" AND !EMPTY(par_cAliasGrade), ;
            ALLTRIM(par_cAliasGrade), "cursor_4c_Dados")

        IF !USED(loc_cAlias)
            THIS.this_cMensagemErro = "Cursor da grade [" + loc_cAlias + "] n" + CHR(227) + ;
                "o est" + CHR(225) + " aberto."
            RETURN .F.
        ENDIF

        THIS.EsvaziarGrade(loc_cAlias)
        THIS.CalcularTotais(loc_cAlias)

        * Legado: LcOper = Iif(Oper=[C],[D],[C]) - o lancamento do rateio e a
        * CONTRAPARTIDA do titulo, nunca o mesmo sinal.
        THIS.this_cTipoLanc = IIF(UPPER(ALLTRIM(NVL(THIS.this_cOpers, ""))) == "C", "D", "C")

        IF !THIS.ResolverTransito()
            RETURN .F.
        ENDIF

        * Guarda do legado - fora do par de transito a grade fica vazia DE
        * PROPOSITO (If LcGrupo=GrupoTran and LcConta=ContaTran).
        IF ALLTRIM(NVL(THIS.this_cGrupos, "")) != ALLTRIM(NVL(THIS.this_cGrupoTran, "")) OR ;
           ALLTRIM(NVL(THIS.this_cContas, "")) != ALLTRIM(NVL(THIS.this_cContaTran, ""))
            RETURN .T.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + "o dispon" + CHR(237) + "vel."
            RETURN .F.
        ENDIF

        loc_cDopcs   = THIS.ResolverDopcs()
        loc_cTabela  = IIF(NVL(THIS.this_nRealPrevs, 0) = 2, "SigMvCpv", "SigMvCcr")
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_RateioTmp")
                USE IN cursor_4c_RateioTmp
            ENDIF

            * Os alias AS casam os nomes do CREATE CURSOR da grade - o
            * APPEND FROM DBF() pareia os campos por NOME.
            * ISNULL em hist2s/rclis: as duas aceitam NULL no banco e os campos
            * do cursor da grade NAO - APPEND recusaria o registro com .NULL.
            loc_cSQL = "SELECT a.cidchaves AS CidChaves, a.grupos AS Grupos," + ;
                " a.contas AS Contas, ISNULL(b.rclis, '') AS Rclis," + ;
                " a.valprev AS Valprev, a.valors AS Valors," + ;
                " LEFT(ISNULL(a.hist2s, ''), 40) AS Obss," + ;
                " a.dopcs AS Dopcs, a.emps AS Emps, a.moedas AS Moedas," + ;
                " a.cotacaos AS Cotacaos, a.numcs AS Notitulos" + ;
                " FROM " + loc_cTabela + " a" + ;
                " LEFT JOIN SigCdCli b ON RTRIM(b.iclis) = RTRIM(a.contas)" + ;
                " WHERE a.empdopncs = " + EscaparSQL(ALLTRIM(NVL(THIS.this_cEmpDopNcs, ""))) + ;
                " AND a.emps = " + EscaparSQL(ALLTRIM(NVL(THIS.this_cEmps, ""))) + ;
                " AND a.dopcs = " + EscaparSQL(loc_cDopcs) + ;
                " AND a.opers = " + EscaparSQL(THIS.this_cTipoLanc) + ;
                " AND a.tipos = " + EscaparSQL("C") + ;
                " AND a.numcs = " + FormatarNumeroSQL(NVL(THIS.this_nNumcs, 0), 0) + ;
                " AND a.sgrupos = " + EscaparSQL(ALLTRIM(NVL(THIS.this_cGrupoTran, ""))) + ;
                " AND a.scontas = " + EscaparSQL(ALLTRIM(NVL(THIS.this_cContaTran, ""))) + ;
                " ORDER BY a.emps, a.dopcs, a.opers, a.tipos, a.numcs, a.grupos, a.contas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_RateioTmp")

            IF loc_nResultado >= 0 AND USED("cursor_4c_RateioTmp")
                SELECT (loc_cAlias)
                APPEND FROM DBF("cursor_4c_RateioTmp")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao carregar o rateio de centro de custo:" + CHR(13) + ;
                    THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

            IF USED("cursor_4c_RateioTmp")
                USE IN cursor_4c_RateioTmp
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Rateio")
            loc_lSucesso = .F.
        ENDTRY

        IF loc_lSucesso
            SELECT (loc_cAlias)
            GO TOP
            THIS.CalcularTotais(loc_cAlias)
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - cidchaves e a PK real da tabela (Fortyus GUID-like).
    * Aqui ela chega SEMPRE lida do banco por CarregarRateio/CarregarDoCursor:
    * este dialogo nao cria linha de rateio, logo nao gera cidchaves.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(NVL(THIS.this_cCidChaves, ""))
    ENDPROC


    *--------------------------------------------------------------------------
    * Inserir / Atualizar / ExecutarExclusao - o comportamento padrao herdado
    * de BusinessBase (recusar a operacao e reportar, regra #20) ja e o
    * CORRETO aqui, e por isso nenhum dos tres e sobrescrito neste BO.
    *
    * O SCX legado NAO PERSISTE NADA, e a prova esta toda no dump
    * (tasks\task823\SIGCCUSC_form_codigo_fonte.txt):
    *
    *   - o Init fixa 'ThisForm.pcEscolha = CONSULTAR' (linha 545) e NENHUM
    *     outro metodo do SCX reatribui o modo - as 13 ocorrencias restantes
    *     de pcEscolha sao todas LEITURA ("If pcEscolha $ 'INSERIR_ALTERAR'" /
    *     "InList(pcEscolha,'INSERIR','ALTERAR')") nos When/Valid das celulas;
    *   - a UNICA escrita do dump inteiro e "Insert Into TmpcCust From MemVar"
    *     (linha 596), no cursor LOCAL que o proprio Init cria com
    *     Create Cursor - zero INSERT/UPDATE/DELETE em tabela, zero SQLEXEC,
    *     zero TableUpdate, zero mGravaDados (comportamento.json:
    *     totalQueries = 0);
    *   - Get_Obs.When, Get_Total.When e Get_TotPrev.When devolvem .F.
    *
    * Quem grava o rateio e o form de titulos (Cstitulos) que abre este
    * dialogo; o Encerrar daqui so devolve o controle a ele
    * (FormSIGCCUSC.BtnEncerrarClick). Sobrescrever Inserir/Atualizar com SQL
    * para SigMvCcr/SigMvCpv inventaria uma persistencia que o legado nao tem
    * (viola o PILAR 1 e a regra "NUNCA inventar") e, pior, gravaria DUAS
    * vezes a mesma linha quando o form pai fizesse o commit dele (viola o
    * PILAR 2). Com a recusa herdada, qualquer chamada futura falha ALTO, em
    * vez de gravar um rateio paralelo em silencio.
    *
    * Ficam de pe, inertes, as properties this_cLin* e os hooks canonicos de
    * BusinessBase que descrevem UMA linha de rateio (LimparDados,
    * InicializarValoresPadrao, ValidarDados, CarregarDoCursor,
    * ObterChavePrimaria). O FormSIGCCUSC de HOJE nao chama nenhum deles - o
    * rodape do dialogo le this_nTotal/this_nTotalPrevisto (CalcularTotais) e
    * a descricao vem de BuscarDescricaoGrupo, e as celulas da grade escrevem
    * direto no cursor por ControlSource/REPLACE, exatamente como no legado.
    *
    * Nao foram removidos porque sao os hooks que BusinessBase chama sozinha
    * (InicializarValoresPadrao por NovoRegistro, ValidarDados por Salvar,
    * ObterChavePrimaria por RegistrarAuditoria): sem eles, as recusas acima
    * deixariam de ser recusas LIMPAS. Nenhum escreve em tabela - sao leitura
    * de cursor e checagem de consistencia -, entao a inercia e segura. Se
    * algum dia a tela de titulos delegar a gravacao a este BO, e aqui que o
    * INSERT/UPDATE entra, e a regra #22 (cobrir TODA coluna NOT NULL de
    * SigMvCcr/SigMvCpv a partir do SCHEMA) tem de ser cumprida nesse momento.
    *--------------------------------------------------------------------------

ENDDEFINE

