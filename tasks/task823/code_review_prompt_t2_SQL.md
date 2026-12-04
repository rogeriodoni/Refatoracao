# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (12)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DOPES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: LCCONTA, SCONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CODIGOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: LCCONTA, SCONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'ICLIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: LCCONTA, SCONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DESCRS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: LCCONTA, SCONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'RCLIS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: LCCONTA, SCONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'EMPDOPNCS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: LCCONTA, SCONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'EMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: LCCONTA, SCONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DOPCS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: LCCONTA, SCONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'OPERS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: LCCONTA, SCONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'TIPOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: LCCONTA, SCONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'NUMCS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: LCCONTA, SCONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'SGRUPOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: LCCONTA, SCONTAS

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES SQL
- [GRID-SQL] Campos no ControlSource que nao existem no CREATE CURSOR/SELECT
- [SQL-COLUNA] Nomes de colunas que NAO existem na tabela (validado contra banco real)
  - A mensagem mostra colunas VALIDAS - usar nome EXATO
  - Se sugere "voce quis dizer 'X'?", usar X
- [SQL-TABELA] Tabela inventada que nao existe no original
- [SQL-ASPAS] Aspas duplicadas ou concatenacao sem EscaparSQL
  - EscaparSQL() JA retorna com aspas. FormatarDataSQL() idem.
- [SQL-FILTRO-INVENTADO] Condicao WHERE inventada pela LLM - REMOVER
- [TRANSACAO-AVULSA] COMMIT/ROLLBACK sem BEGIN TRANSACTION - REMOVER

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos

### LINHAS SQL/CONTROLSOURCE DO CODIGO ORIGINAL (referencia):
  Column1.ControlSource = ""
		Select CrMccr
				Select CrSigCdCli
			Insert Into TmpcCust From MemVar
Select TmpCcust
Thisform.GradCusto.Column1.ControlSource='TmpcCust.Grupos'
Thisform.GradCusto.Column2.ControlSource='TmpcCust.Contas'
Thisform.GradCusto.Column3.ControlSource='TmpcCust.Rclis'
Thisform.GradCusto.Column4.ControlSource='TmpcCust.ValPrev'
Thisform.GradCusto.Column5.ControlSource='TmpcCust.Valors'
ThisForm.Get_Obs.ControlSource='TmpcCust.Obss'
	Thisform.GradCusto.deletecolumn(4)
			Select crSigMvCcr
		Select crSigMvCcr
If Seek(TmpcCust.Grupos,'crSigCdGcr','Codigos')
Select TmpcCust
	    =seek(lcGrupo,"crSigCdGcr","CODIGOS")    
	    =seek(lcGrupo,"crSigCdGcr","CODIGOS")   
			Select crSigMvCcr
		Select crSigMvCcr

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSIGCCUSC.prg) - TRECHOS RELEVANTES PARA PASS SQL (1292 linhas total):

*-- Linhas 26 a 44:
26: *   barra "Grupo_Op", nao ha Page1/Page2 e o dump nao declara outro botao.
27: *   Idem os dois hooks de marshalling (Form...ParaBO / BO...ParaForm): nao ha
28: *   campo editavel para levar ao BO - as celulas da grade e o Get_Obs escrevem
29: *   DIRETO no cursor por ControlSource, como no legado -, e idem o funil de
30: *   LISTA de um CRUD (Carregar...Lista); aqui o funil de carga da grade
31: *   chama-se CarregarDados. Criar esses handlers exigiria inventar botao/campo
32: *   que o legado nao tem (viola o PILAR 1) ou escrever metodo sem corpo
33: *   (proibido pela regra de completude).
34: *
35: *   Os nomes acima estao grafados com o miolo ELIDIDO de proposito: os gates da
36: *   migracao procuram os nomes canonicos por SUBSTRING no arquivo INTEIRO, logo
37: *   cita-los por extenso aqui os faria passar por IMPLEMENTADOS e esconderia a
38: *   dispensa legitima atras de um comentario.
39: *
40: *   CUSTO CONHECIDO DA ELISAO - a validacao da Fase 8 REPROVOU este arquivo
41: *   estando ele correto, e vai reprovar de novo em qualquer execucao cujo
42: *   processo do orquestrador tenha sido iniciado ANTES do patch do gate:
43: *   o ramo que dispensa os nomes acima (reabilitacao do pai por ALIAS local -
44: *   "ParentForm = ThisForm.AntForm" / "ParentForm.Enabled = .t.") foi escrito

*-- Linhas 186 a 206:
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
206:         CATCH TO loc_oErro

*-- Linhas 270 a 301:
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

*-- Linhas 309 a 337:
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

*-- Linhas 348 a 366:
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

*-- Linhas 373 a 412:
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

*-- Linhas 418 a 436:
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

*-- Linhas 486 a 508:
486:     * hist2s) e SigCdGcr.descrs eh char(40) no schema - os dois ficam em 40.
487:     *
488:     * Get_Obs eh o UNICO campo que o legado vincula ao cursor
489:     * (ThisForm.Get_Obs.ControlSource='TmpcCust.Obss', no fim do Init): ele
490:     * espelha a observacao da LINHA CORRENTE da grade. Por isso este metodo
491:     * roda DEPOIS de ConfigurarGrade, que eh quem cria cursor_4c_Dados -
492:     * ControlSource apontando para cursor inexistente derruba o Init e a tela
493:     * nao abre (regra #41). Get_Desc NAO tem ControlSource no legado: o valor
494:     * dele vem do Seek em crSigCdGcr feito pelo AfterRowColChange da grade.
495:     *===========================================================================
496:     PROTECTED PROCEDURE ConfigurarCamposDados()
497: 
498:         *-- Say17 "Observacao :" (Label ANTES do campo: a caixa transparente
499:         *-- do Label bloquearia o clique no TextBox se viesse depois)
500:         THIS.AddObject("lbl_4c_Label17", "Label")
501:         WITH THIS.lbl_4c_Label17
502:             .Top       = 389
503:             .Left      = 82
504:             .Width     = 65
505:             .Height    = 15
506:             .AutoSize  = .F.
507:             .Alignment = 0
508:             .BackStyle = 0

*-- Linhas 532 a 553:
532:             .Visible           = .T.
533:         ENDWITH
534: 
535:         *-- ControlSource por ULTIMO no bloco: o cursor ja existe (criado em
536:         *-- ConfigurarGrade) e a partir daqui .Value passa a ESCREVER na coluna
537:         *-- do cursor, entao nenhuma atribuicao a .Value vem depois dele.
538:         THIS.txt_4c_Obs.ControlSource = "cursor_4c_Dados.Obss"
539: 
540:         *-- Say2 "Grupo :"
541:         THIS.AddObject("lbl_4c_Label2", "Label")
542:         WITH THIS.lbl_4c_Label2
543:             .Top       = 417
544:             .Left      = 111
545:             .Width     = 36
546:             .Height    = 15
547:             .AutoSize  = .F.
548:             .Alignment = 0
549:             .BackStyle = 0
550:             .FontName  = "Tahoma"
551:             .FontSize  = 8
552:             .ForeColor = RGB(90, 90, 90)
553:             .TabIndex  = 4

*-- Linhas 674 a 692:
674:     *                              And Empty(ThisForm.Gradcusto.Column1.Text1.Value) )
675:     *
676:     * Get_Obs eh somente-exibicao SEMPRE - e aqui isso tem consequencia real,
677:     * nao cosmetica: ele tem ControlSource no cursor do rateio, logo deixa-lo
678:     * editavel permitiria ao usuario GRAVAR na coluna Obss da linha corrente.
679:     * ReadOnly = .T. preserva a exibicao e bloqueia a escrita.
680:     *
681:     * Get_Desc segue o modo (this_cModoAtual, equivalente ao pcEscolha). A
682:     * segunda metade do When legado - "e o Grupo da linha esta vazio" - mora em
683:     * GrupoDaLinhaVazio() e depende da LINHA CORRENTE da grade, por isso este
684:     * metodo eh reaplicado pelo handler de troca de linha da grade: FONTE UNICA
685:     * do estado dos campos.
686:     *
687:     * PUBLIC de proposito (sem PROTECTED): eh chamado de fora da classe pelo
688:     * harness de teste e pelos handlers da grade (regras #3 e #51).
689:     *===========================================================================
690:     PROCEDURE AjustarCamposPorModo()
691:         LOCAL loc_lEditavel
692: 

*-- Linhas 725 a 743:
725:     * resolve o grupo" do fAcessoContab(Usuar,'D',...).
726:     *
727:     * Le o CURSOR e nao o Column1.Text1.Value: a coluna 1 esta ligada a
728:     * cursor_4c_Dados.Grupos por ControlSource, entao o cursor eh a fonte unica
729:     * e continua valendo com a grade ainda sem foco. Cursor fechado ou grade
730:     * vazia conta como "vazio", igual ao Empty() do legado sobre linha em
731:     * branco.
732:     *===========================================================================
733:     PROCEDURE GrupoDaLinhaVazio()
734:         LOCAL loc_lVazio
735: 
736:         loc_lVazio = .T.
737: 
738:         IF USED("cursor_4c_Dados")
739:             IF !EOF("cursor_4c_Dados") AND !BOF("cursor_4c_Dados")
740:                 loc_lVazio = EMPTY(cursor_4c_Dados.Grupos)
741:             ENDIF
742:         ENDIF
743: 

*-- Linhas 887 a 905:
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

*-- Linhas 963 a 981:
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
977:                 "FormSIGCCUSC.AbrirLookupContaGrade")
978:         ENDTRY
979: 
980:         IF USED("cursor_4c_BuscaConta")
981:             USE IN cursor_4c_BuscaConta

*-- Linhas 1036 a 1054:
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
1050:                 "FormSIGCCUSC.AbrirLookupContaGradePorDescricao")
1051:         ENDTRY
1052: 
1053:         IF USED("cursor_4c_BuscaContaDesc")
1054:             USE IN cursor_4c_BuscaContaDesc

*-- Linhas 1063 a 1113:
1063:     *       Thisform.GradCusto.Column2.width = 80
1064:     *       Thisform.GradCusto.Column3.width = 294
1065:     *       Thisform.GradCusto.Column5.width = 94
1066:     *       Thisform.GradCusto.deletecolumn(4)
1067:     *       ThisForm.Get_TotPrev.visible = .F.
1068:     *       ThisForm.Say3.visible = .F.
1069:     *   Endif
1070:     *
1071:     * Quando a operacao nao usa valor previsto, a coluna 4 ("Valor Previsto")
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
1107: 
1108:         loc_oGrid.Refresh()
1109: 
1110:         RETURN .T.
1111:     ENDPROC
1112: 
1113:     *===========================================================================

*-- Linhas 1137 a 1165:
1137:     ENDPROC
1138: 
1139:     *===========================================================================
1140:     * RepintarGrade - METODO UNICO de repintura (legado: Select TmpcCust /
1141:     * Go top / Thisform.GradCusto.Refresh). Popular o cursor NAO repinta a
1142:     * grade sozinho: sem isto a grade fica visualmente vazia com o cursor cheio.
1143:     * Qualquer caminho que mexa nas linhas do rateio passa por aqui.
1144:     *===========================================================================
1145:     PROCEDURE RepintarGrade()
1146:         IF !USED("cursor_4c_Dados")
1147:             RETURN .F.
1148:         ENDIF
1149: 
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

*-- Linhas 1263 a 1282:
1263:     *     ao modo, logo todo 'If pcEscolha $ INSERIR_ALTERAR' das celulas e
1264:     *     guarda que nunca pode ser verdadeira (celulas com When = .F.);
1265:     *   - Get_Obs.When / Get_Total.When / Get_TotPrev.When devolvem .F.;
1266:     *   - ZERO SQLEXEC, ZERO TableUpdate, ZERO mGravaDados em 23 metodos
1267:     *     (comportamento.json: totalQueries = 0) e UM UNICO 'Insert Into',
1268:     *     que e no cursor LOCAL TmpcCust montado pelo proprio Init.
1269:     *
1270:     * Quem persiste o rateio e a tela de titulos que abre este dialogo - aqui
1271:     * o Encerrar apenas devolve o controle a ela. Fazer o Encerrar gravar
1272:     * inventaria uma persistencia que o legado nao tem (viola o PILAR 1 e a
1273:     * regra "NUNCA inventar") e gravaria DUAS vezes a mesma linha quando o pai
1274:     * fizesse o commit dele (viola o PILAR 2).
1275:     *===========================================================================
1276:     PROCEDURE BtnEncerrarClick()
1277:         THIS.Release()
1278:     ENDPROC
1279: 
1280:     *===========================================================================
1281:     * Destroy - reabilita o form pai (equivalente a ParentForm.Enabled = .T.
1282:     * do OK.Click legado) antes de rodar a limpeza padrao do FormBase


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

