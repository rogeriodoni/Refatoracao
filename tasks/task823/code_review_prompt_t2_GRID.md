# CODE REVIEW - PASS GRID: Grid/Cursor Configuration

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Grid/Cursor Configuration**.

## PROBLEMAS DETECTADOS (1)
- [GRID-RECORDSOURCE-AUTOBIND] Linha 309: RecordSource reatribuido mas ControlSource NAO redefinido nas proximas linhas. VFP faz auto-bind pela ordem dos campos do cursor, ignorando ControlSource anterior. CORRIGIR: Re-definir .ControlSource de TODAS as colunas APOS .RecordSource = ...

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES GRID/CURSOR
- [MADDCOLUNA] mAddColuna com parametro numerico. Assinatura: (campo, mascara, titulo) - TODOS strings
- [GRID-HEADERS] Apos RecordSource, Header1.Caption resetado para nome do campo. REDEFINIR todos os captions
- [SQLEXEC-GRID] SQLEXEC direto no cursor do Grid destroi colunas. Usar cursor temp + ZAP + APPEND
- [CREATE-CURSOR-NULL] SET NULL ON antes de CREATE CURSOR (APPEND de dados com NULL falha)
- [RECORDSOURCE-WITH] RecordSource/ColumnCount FORA do WITH block (dentro causa "Unknown member COLUMN1")
- [CURSOR-DUPLICADO] CREATE CURSOR duplicado com ordem diferente de campos
- [GRID-RECORDSOURCE-AUTOBIND] Apos .RecordSource =, REDEFINIR .ControlSource de TODAS as colunas

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos


## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSIGCCUSC.prg) - TRECHOS RELEVANTES PARA PASS GRID (1292 linhas total):

*-- Linhas 267 a 465:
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
285:         SET NULL ON
286:         CREATE CURSOR cursor_4c_Dados ( ;
287:             CidChaves C(20), ;
288:             Grupos    C(10), ;
289:             Contas    C(10), ;
290:             Rclis     C(50), ;
291:             Valprev   N(12,2), ;
292:             Valors    N(12,2), ;
293:             Obss      C(40), ;
294:             Dopcs     C(20), ;
295:             Emps      C(3), ;
296:             Moedas    C(3), ;
297:             Cotacaos  N(12,2), ;
298:             Notitulos N(6))
299:         SET NULL OFF
300: 
301:         THIS.AddObject("grd_4c_Dados", "Grid")
302: 
303:         WITH THIS.grd_4c_Dados
304:             .Top           = 100
305:             .Left          = 64
306:             .Width         = 671
307:             .Height        = 280
308:             .ColumnCount   = 5
309:             .RecordSource  = "cursor_4c_Dados"
310:             .ReadOnly      = .F.
311:             .RecordMark    = .F.
312:             .DeleteMark    = .F.
313:             .Visible       = .T.
314:         ENDWITH
315: 
316:         *-- Column1 (Grupo) - classe generica TextBoxGridGrupos (SigCdGcr,
317:         *-- Codigos/Descrs), ja usada por outros forms. Resolve o CODIGO
318:         *-- digitado na propria celula; a descricao (txt_4c_Desc) eh
319:         *-- refrescada pelo AfterRowColChange do grid (GradeAfterRowColChange),
320:         *-- que roda tanto ao editar quanto ao so navegar entre linhas.
321:         WITH THIS.grd_4c_Dados.Column1
322:             .ControlSource = "cursor_4c_Dados.Grupos"
323:             .Width         = 75
324:             .Movable       = .F.
325:             .Resizable     = .F.
326:             .ReadOnly      = .F.
327:             .Visible       = .T.
328:             WITH .Header1
329:                 .FontName   = "Tahoma"
330:                 .FontSize   = 8
331:                 .Alignment  = 2
332:                 .Caption    = "Grupo"
333:             ENDWITH
334:             .AddObject("txt_4c_CelGrupo", "TextBoxGridGrupos")
335:             WITH .txt_4c_CelGrupo
336:                 .FontName    = "Courier New"
337:                 .BorderStyle = 0
338:                 .Margin      = 0
339:                 .Visible     = .T.
340:                 .ForeColor   = RGB(0, 0, 0)
341:                 .BackColor   = RGB(255, 255, 255)
342:             ENDWITH
343:             .CurrentControl = "txt_4c_CelGrupo"
344:             .Sparse         = .F.
345:         ENDWITH
346: 
347:         *-- Column2 (Conta) - classe propria (TextBoxContaCcusc_4c): ao
348:         *-- resolver o codigo, escreve a descricao direto na celula VIZINHA
349:         *-- (Column3/Rclis, campo do MESMO registro - regra #46).
350:         WITH THIS.grd_4c_Dados.Column2
351:             .ControlSource = "cursor_4c_Dados.Contas"
352:             .Width         = 75
353:             .Movable       = .F.
354:             .Resizable     = .F.
355:             .ReadOnly      = .F.
356:             .Visible       = .T.
357:             WITH .Header1
358:                 .FontName   = "Tahoma"
359:                 .FontSize   = 8
360:                 .Alignment  = 2
361:                 .Caption    = "Conta"
362:             ENDWITH
363:             .AddObject("txt_4c_CelConta", "TextBoxContaCcusc_4c")
364:             WITH .txt_4c_CelConta
365:                 .Visible = .T.
366:             ENDWITH
367:             .CurrentControl = "txt_4c_CelConta"
368:             .Sparse         = .F.
369:         ENDWITH
370: 
371:         *-- Column3 (Rclis - descricao da conta) - classe propria
372:         *-- (TextBoxDescContaCcusc_4c): RECIPROCO de Column2, so editavel
373:         *-- enquanto a Conta (Column2) estiver vazia (regra do legado,
374:         *-- mesmo padrao do Get_Desc/Column1 - DescContaGradeEditavel).
375:         WITH THIS.grd_4c_Dados.Column3
376:             .ControlSource = "cursor_4c_Dados.Rclis"
377:             .Width         = 300
378:             .Movable       = .F.
379:             .Resizable     = .F.
380:             .ReadOnly      = .F.
381:             .Visible       = .T.
382:             WITH .Header1
383:                 .FontName   = "Tahoma"
384:                 .FontSize   = 8
385:                 .Alignment  = 2
386:                 .Caption    = "Descri" + CHR(231) + CHR(227) + "o da Conta"
387:             ENDWITH
388:             .AddObject("txt_4c_CelDescConta", "TextBoxDescContaCcusc_4c")
389:             WITH .txt_4c_CelDescConta
390:                 .Visible = .T.
391:             ENDWITH
392:             .CurrentControl = "txt_4c_CelDescConta"
393:             .Sparse         = .F.
394:         ENDWITH
395: 
396:         WITH THIS.grd_4c_Dados.Column4
397:             .ControlSource = "cursor_4c_Dados.Valprev"
398:             .Width         = 89
399:             .Movable       = .F.
400:             .Resizable     = .F.
401:             .ReadOnly      = .F.
402:             .Visible       = .T.
403:             WITH .Header1
404:                 .FontName   = "Tahoma"
405:                 .FontSize   = 8
406:                 .Alignment  = 2
407:                 .Caption    = "Valor Previsto"
408:             ENDWITH
409:             WITH .Text1
410:                 .BorderStyle = 0
411:                 .Margin      = 0
412:                 .Visible     = .T.
413:                 .ForeColor   = RGB(0, 0, 0)
414:                 .BackColor   = RGB(255, 255, 255)
415:                 .Format      = "Z"
416:                 .InputMask   = "9,999,999.99"
417:             ENDWITH
418:         ENDWITH
419: 
420:         WITH THIS.grd_4c_Dados.Column5
421:             .ControlSource = "cursor_4c_Dados.Valors"
422:             .Width         = 89
423:             .Movable       = .F.
424:             .Resizable     = .F.
425:             .ReadOnly      = .F.
426:             .Visible       = .T.
427:             WITH .Header1
428:                 .FontName   = "Tahoma"
429:                 .FontSize   = 8
430:                 .Alignment  = 2
431:                 .Caption    = "Valor"
432:             ENDWITH
433:             WITH .Text1
434:                 .FontName    = "Arial"
435:                 .FontSize    = 9
436:                 .BorderStyle = 0
437:                 .Margin      = 0
438:                 .Visible     = .T.
439:                 .ForeColor   = RGB(0, 0, 0)
440:                 .BackColor   = RGB(255, 255, 255)
441:                 .Format      = "Z"
442:                 .InputMask   = "9,999,999.99"
443:             ENDWITH
444:         ENDWITH
445: 
446:         *-- AfterRowColChange: transcricao do legado (Seek em crSigCdGcr +
447:         *-- Sum Valors/Valprev) - roda tanto ao editar uma celula quanto ao
448:         *-- so navegar entre linhas. BINDEVENT em Column.Text1 nao eh
449:         *-- confiavel (regra #46); no Grid em si funciona.
450:         BINDEVENT(THIS.grd_4c_Dados, "AfterRowColChange", THIS, "GradeAfterRowColChange")
451: 
452:         THIS.RepintarGrade()
453:     ENDPROC
454: 
455:     *===========================================================================
456:     * ConfigurarCamposDados - campos do rodape do dialogo, PARTE 1 (Observacao
457:     * e Grupo). Form FLAT (o SCX legado nao tem PageFrame): os campos moram
458:     * direto na Form, nao numa Page de Dados.
459:     *
460:     * Geometria/propriedades transcritas do dump
461:     * (tasks\task823\SIGCCUSC_form_codigo_fonte.txt):
462:     *   Say17    "Observacao :"  Left=82  Top=389 TabIndex=2
463:     *   Get_Obs                  Left=151 Top=387 Width=290 TabIndex=3
464:     *   Say2     "Grupo :"       Left=111 Top=417 TabIndex=4
465:     *   Get_Desc                 Left=151 Top=414 Width=150 TabIndex=5

*-- Linhas 704 a 729:
704:         *-- (InList(pcEscolha,'INSERIR','ALTERAR')), sem condicao adicional.
705:         *-- Column3.When tem a mesma segunda metade reciproca do Get_Desc,
706:         *-- aplicada contra a CONTA da linha (ContaDaLinhaVazia).
707:         IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
708:             THIS.grd_4c_Dados.Column1.ReadOnly = !loc_lEditavel
709:             THIS.grd_4c_Dados.Column2.ReadOnly = !loc_lEditavel
710:             THIS.grd_4c_Dados.Column3.ReadOnly = !(loc_lEditavel AND THIS.ContaDaLinhaVazia())
711:             IF PEMSTATUS(THIS.grd_4c_Dados, "Column4", 5)
712:                 THIS.grd_4c_Dados.Column4.ReadOnly = !loc_lEditavel
713:             ENDIF
714:             THIS.grd_4c_Dados.Column5.ReadOnly = !loc_lEditavel
715:         ENDIF
716: 
717:         RETURN .T.
718:     ENDPROC
719: 
720:     *===========================================================================
721:     * GrupoDaLinhaVazio - segunda metade do When do Get_Desc legado
722:     * (Empty(ThisForm.Gradcusto.Column1.Text1.Value)): no legado o grupo eh
723:     * digitado na coluna 1 da grade e a descricao so abre para digitacao quando
724:     * aquela celula esta VAZIA - eh o fluxo "digito a descricao e o sistema
725:     * resolve o grupo" do fAcessoContab(Usuar,'D',...).
726:     *
727:     * Le o CURSOR e nao o Column1.Text1.Value: a coluna 1 esta ligada a
728:     * cursor_4c_Dados.Grupos por ControlSource, entao o cursor eh a fonte unica
729:     * e continua valendo com a grade ainda sem foco. Cursor fechado ou grade

*-- Linhas 859 a 910:
859:             IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
860:                 REPLACE Grupos WITH loc_cCodigo IN cursor_4c_Dados
861:             ENDIF
862:             THIS.grd_4c_Dados.Refresh()
863:             THIS.AjustarCamposPorModo()
864:         ENDIF
865:     ENDPROC
866: 
867:     *===========================================================================
868:     * AbrirLookupGrupoGradePorDescricao - picker de SigCdGcr pela descricao,
869:     * chamado quando a busca exata por descricao nao resolve um codigo unico
870:     * (regra #50: sem MsgAviso + sem apagar o digitado, so abre o picker).
871:     *===========================================================================
872:     PROCEDURE AbrirLookupGrupoGradePorDescricao()
873:         LOCAL loc_oBusca, loc_cDescricao
874: 
875:         loc_cDescricao = ALLTRIM(NVL(THIS.txt_4c_Desc.Value, ""))
876: 
877:         TRY
878:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
879:                 "SigCdGcr", "cursor_4c_BuscaGcrDesc", "descrs", loc_cDescricao, ;
880:                 "Buscar Grupo de Centro de Custo")
881: 
882:             IF VARTYPE(loc_oBusca) = "O"
883:                 IF !loc_oBusca.this_lAchouRegistro
884:                     loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
885:                     loc_oBusca.mAddColuna("descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
886:                     loc_oBusca.Show()
887:                 ENDIF
888: 
889:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGcrDesc")
890:                     SELECT cursor_4c_BuscaGcrDesc
891:                     THIS.txt_4c_Desc.Value = ALLTRIM(cursor_4c_BuscaGcrDesc.descrs)
892:                     IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
893:                         REPLACE Grupos WITH ALLTRIM(cursor_4c_BuscaGcrDesc.codigos) IN cursor_4c_Dados
894:                     ENDIF
895:                     THIS.grd_4c_Dados.Refresh()
896:                     THIS.AjustarCamposPorModo()
897:                 ENDIF
898: 
899:                 loc_oBusca.Release()
900:             ENDIF
901:         CATCH TO loException
902:             MostrarErro("Erro ao abrir busca de grupo:" + CHR(13) + loException.Message, ;
903:                 "FormSIGCCUSC.AbrirLookupGrupoGradePorDescricao")
904:         ENDTRY
905: 
906:         IF USED("cursor_4c_BuscaGcrDesc")
907:             USE IN cursor_4c_BuscaGcrDesc
908:         ENDIF
909:     ENDPROC
910: 

*-- Linhas 957 a 976:
957: 
958:             IF VARTYPE(loc_oBusca) = "O"
959:                 IF !loc_oBusca.this_lAchouRegistro
960:                     loc_oBusca.mAddColuna("iclis", "", "C" + CHR(243) + "digo")
961:                     loc_oBusca.mAddColuna("rclis", "", "Nome")
962:                     loc_oBusca.Show()
963:                 ENDIF
964: 
965:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaConta")
966:                     SELECT cursor_4c_BuscaConta
967:                     par_oTxt.Value = ALLTRIM(cursor_4c_BuscaConta.iclis)
968:                     IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
969:                         REPLACE Rclis WITH ALLTRIM(cursor_4c_BuscaConta.rclis) IN cursor_4c_Dados
970:                     ENDIF
971:                 ENDIF
972: 
973:                 loc_oBusca.Release()
974:             ENDIF
975:         CATCH TO loException
976:             MostrarErro("Erro ao abrir busca de conta:" + CHR(13) + loException.Message, ;

*-- Linhas 1030 a 1049:
1030: 
1031:             IF VARTYPE(loc_oBusca) = "O"
1032:                 IF !loc_oBusca.this_lAchouRegistro
1033:                     loc_oBusca.mAddColuna("iclis", "", "C" + CHR(243) + "digo")
1034:                     loc_oBusca.mAddColuna("rclis", "", "Nome")
1035:                     loc_oBusca.Show()
1036:                 ENDIF
1037: 
1038:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaContaDesc")
1039:                     SELECT cursor_4c_BuscaContaDesc
1040:                     par_oTxt.Value = ALLTRIM(cursor_4c_BuscaContaDesc.rclis)
1041:                     IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
1042:                         REPLACE Contas WITH ALLTRIM(cursor_4c_BuscaContaDesc.iclis) IN cursor_4c_Dados
1043:                     ENDIF
1044:                 ENDIF
1045: 
1046:                 loc_oBusca.Release()
1047:             ENDIF
1048:         CATCH TO loException
1049:             MostrarErro("Erro ao abrir busca de conta:" + CHR(13) + loException.Message, ;

*-- Linhas 1072 a 1106:
1072:     * sai da grade e o rodape de "Total Previsto" fica oculto.
1073:     *
1074:     * MEDIDO no VFP9 (2026-12-04): DeleteColumn(4) NAO renumera as colunas
1075:     * restantes - o grid fica com ColumnCount = 4 mas os objetos continuam
1076:     * Column1/Column2/Column3/Column5, e tocar Column4 depois estoura
1077:     * "Unknown member COLUMN4" (compila limpo, derruba o Init e a tela nao
1078:     * abre). Por isso as larguras sao todas atribuidas ANTES do DeleteColumn,
1079:     * exatamente como o legado faz, e NADA e reatribuido depois.
1080:     *
1081:     * Os controles do rodape sao alcancados sob PEMSTATUS: o metodo tem de valer
1082:     * independentemente da ordem em que os campos sao criados.
1083:     *===========================================================================
1084:     PROTECTED PROCEDURE AjustarColunasPorValPrev()
1085:         LOCAL loc_oGrid
1086: 
1087:         IF NVL(THIS.this_oBusinessObject.this_nValPrev, 1) = 1
1088:             RETURN .T.
1089:         ENDIF
1090: 
1091:         loc_oGrid = THIS.grd_4c_Dados
1092: 
1093:         loc_oGrid.Column1.Width = 80
1094:         loc_oGrid.Column2.Width = 80
1095:         loc_oGrid.Column3.Width = 294
1096:         loc_oGrid.Column5.Width = 94
1097: 
1098:         loc_oGrid.DeleteColumn(4)
1099: 
1100:         IF PEMSTATUS(THIS, "txt_4c_TotPrev", 5)
1101:             THIS.txt_4c_TotPrev.Visible = .F.
1102:         ENDIF
1103: 
1104:         IF PEMSTATUS(THIS, "lbl_4c_Label3", 5)
1105:             THIS.lbl_4c_Label3.Visible = .F.
1106:         ENDIF

*-- Linhas 1150 a 1168:
1150:         SELECT cursor_4c_Dados
1151:         GO TOP
1152: 
1153:         THIS.grd_4c_Dados.Refresh()
1154: 
1155:         RETURN .T.
1156:     ENDPROC
1157: 
1158:     *===========================================================================
1159:     * ConfigurarBotaoEncerrar - botao OK do legado (layout.json Top=3/Left=725,
1160:     * Picture=cadastro_sair_60.jpg, Caption="Encerrar"). Dimensoes/fontes/cores
1161:     * herdadas da classe fwbtng (docs/FRAMEWORK_class_codigo_fonte.txt:3495).
1162:     * Shape1 (decorativo, atras do botao) transcrito do dump - BackStyle=0 e
1163:     * BorderStyle=0 deixam a forma sem desenho visivel, igual ao legado.
1164:     *===========================================================================
1165:     PROTECTED PROCEDURE ConfigurarBotaoEncerrar()
1166:         THIS.AddObject("shp_4c_Shape1", "Shape")
1167:         WITH THIS.shp_4c_Shape1
1168:             .Top          = 7

