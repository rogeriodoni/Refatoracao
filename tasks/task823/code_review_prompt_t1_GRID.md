# CODE REVIEW - PASS GRID: Grid/Cursor Configuration

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Grid/Cursor Configuration**.

## PROBLEMAS DETECTADOS (1)
- [GRID-RECORDSOURCE-AUTOBIND] Linha 307: RecordSource reatribuido mas ControlSource NAO redefinido nas proximas linhas. VFP faz auto-bind pela ordem dos campos do cursor, ignorando ControlSource anterior. CORRIGIR: Re-definir .ControlSource de TODAS as colunas APOS .RecordSource = ...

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSIGCCUSC.prg) - TRECHOS RELEVANTES PARA PASS GRID (1290 linhas total):

*-- Linhas 267 a 463:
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
336:                 .Margin      = 0
337:                 .Visible     = .T.
338:                 .ForeColor   = RGB(0, 0, 0)
339:                 .BackColor   = RGB(255, 255, 255)
340:             ENDWITH
341:             .CurrentControl = "txt_4c_CelGrupo"
342:             .Sparse         = .F.
343:         ENDWITH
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
435:                 .Margin      = 0
436:                 .Visible     = .T.
437:                 .ForeColor   = RGB(0, 0, 0)
438:                 .BackColor   = RGB(255, 255, 255)
439:                 .Format      = "Z"
440:                 .InputMask   = "9,999,999.99"
441:             ENDWITH
442:         ENDWITH
443: 
444:         *-- AfterRowColChange: transcricao do legado (Seek em crSigCdGcr +
445:         *-- Sum Valors/Valprev) - roda tanto ao editar uma celula quanto ao
446:         *-- so navegar entre linhas. BINDEVENT em Column.Text1 nao eh
447:         *-- confiavel (regra #46); no Grid em si funciona.
448:         BINDEVENT(THIS.grd_4c_Dados, "AfterRowColChange", THIS, "GradeAfterRowColChange")
449: 
450:         THIS.RepintarGrade()
451:     ENDPROC
452: 
453:     *===========================================================================
454:     * ConfigurarCamposDados - campos do rodape do dialogo, PARTE 1 (Observacao
455:     * e Grupo). Form FLAT (o SCX legado nao tem PageFrame): os campos moram
456:     * direto na Form, nao numa Page de Dados.
457:     *
458:     * Geometria/propriedades transcritas do dump
459:     * (tasks\task823\SIGCCUSC_form_codigo_fonte.txt):
460:     *   Say17    "Observacao :"  Left=82  Top=389 TabIndex=2
461:     *   Get_Obs                  Left=151 Top=387 Width=290 TabIndex=3
462:     *   Say2     "Grupo :"       Left=111 Top=417 TabIndex=4
463:     *   Get_Desc                 Left=151 Top=414 Width=150 TabIndex=5

*-- Linhas 702 a 727:
702:         *-- (InList(pcEscolha,'INSERIR','ALTERAR')), sem condicao adicional.
703:         *-- Column3.When tem a mesma segunda metade reciproca do Get_Desc,
704:         *-- aplicada contra a CONTA da linha (ContaDaLinhaVazia).
705:         IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
706:             THIS.grd_4c_Dados.Column1.ReadOnly = !loc_lEditavel
707:             THIS.grd_4c_Dados.Column2.ReadOnly = !loc_lEditavel
708:             THIS.grd_4c_Dados.Column3.ReadOnly = !(loc_lEditavel AND THIS.ContaDaLinhaVazia())
709:             IF PEMSTATUS(THIS.grd_4c_Dados, "Column4", 5)
710:                 THIS.grd_4c_Dados.Column4.ReadOnly = !loc_lEditavel
711:             ENDIF
712:             THIS.grd_4c_Dados.Column5.ReadOnly = !loc_lEditavel
713:         ENDIF
714: 
715:         RETURN .T.
716:     ENDPROC
717: 
718:     *===========================================================================
719:     * GrupoDaLinhaVazio - segunda metade do When do Get_Desc legado
720:     * (Empty(ThisForm.Gradcusto.Column1.Text1.Value)): no legado o grupo eh
721:     * digitado na coluna 1 da grade e a descricao so abre para digitacao quando
722:     * aquela celula esta VAZIA - eh o fluxo "digito a descricao e o sistema
723:     * resolve o grupo" do fAcessoContab(Usuar,'D',...).
724:     *
725:     * Le o CURSOR e nao o Column1.Text1.Value: a coluna 1 esta ligada a
726:     * cursor_4c_Dados.Grupos por ControlSource, entao o cursor eh a fonte unica
727:     * e continua valendo com a grade ainda sem foco. Cursor fechado ou grade

*-- Linhas 857 a 908:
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
874: 
875:         TRY
876:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
877:                 "SigCdGcr", "cursor_4c_BuscaGcrDesc", "descrs", loc_cDescricao, ;
878:                 "Buscar Grupo de Centro de Custo")
879: 
880:             IF VARTYPE(loc_oBusca) = "O"
881:                 IF !loc_oBusca.this_lAchouRegistro
882:                     loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
883:                     loc_oBusca.mAddColuna("descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
884:                     loc_oBusca.Show()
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
907:     ENDPROC
908: 

*-- Linhas 955 a 974:
955: 
956:             IF VARTYPE(loc_oBusca) = "O"
957:                 IF !loc_oBusca.this_lAchouRegistro
958:                     loc_oBusca.mAddColuna("iclis", "", "C" + CHR(243) + "digo")
959:                     loc_oBusca.mAddColuna("rclis", "", "Nome")
960:                     loc_oBusca.Show()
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

*-- Linhas 1028 a 1047:
1028: 
1029:             IF VARTYPE(loc_oBusca) = "O"
1030:                 IF !loc_oBusca.this_lAchouRegistro
1031:                     loc_oBusca.mAddColuna("iclis", "", "C" + CHR(243) + "digo")
1032:                     loc_oBusca.mAddColuna("rclis", "", "Nome")
1033:                     loc_oBusca.Show()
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

*-- Linhas 1070 a 1104:
1070:     * sai da grade e o rodape de "Total Previsto" fica oculto.
1071:     *
1072:     * MEDIDO no VFP9 (2026-12-04): DeleteColumn(4) NAO renumera as colunas
1073:     * restantes - o grid fica com ColumnCount = 4 mas os objetos continuam
1074:     * Column1/Column2/Column3/Column5, e tocar Column4 depois estoura
1075:     * "Unknown member COLUMN4" (compila limpo, derruba o Init e a tela nao
1076:     * abre). Por isso as larguras sao todas atribuidas ANTES do DeleteColumn,
1077:     * exatamente como o legado faz, e NADA e reatribuido depois.
1078:     *
1079:     * Os controles do rodape sao alcancados sob PEMSTATUS: o metodo tem de valer
1080:     * independentemente da ordem em que os campos sao criados.
1081:     *===========================================================================
1082:     PROTECTED PROCEDURE AjustarColunasPorValPrev()
1083:         LOCAL loc_oGrid
1084: 
1085:         IF NVL(THIS.this_oBusinessObject.this_nValPrev, 1) = 1
1086:             RETURN .T.
1087:         ENDIF
1088: 
1089:         loc_oGrid = THIS.grd_4c_Dados
1090: 
1091:         loc_oGrid.Column1.Width = 80
1092:         loc_oGrid.Column2.Width = 80
1093:         loc_oGrid.Column3.Width = 294
1094:         loc_oGrid.Column5.Width = 94
1095: 
1096:         loc_oGrid.DeleteColumn(4)
1097: 
1098:         IF PEMSTATUS(THIS, "txt_4c_TotPrev", 5)
1099:             THIS.txt_4c_TotPrev.Visible = .F.
1100:         ENDIF
1101: 
1102:         IF PEMSTATUS(THIS, "lbl_4c_Label3", 5)
1103:             THIS.lbl_4c_Label3.Visible = .F.
1104:         ENDIF

*-- Linhas 1148 a 1166:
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

