# CODE REVIEW - PASS GRID: Grid/Cursor Configuration

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Grid/Cursor Configuration**.

## PROBLEMAS DETECTADOS (1)
- [MADDCOLUNA] Chamada mAddColuna com parametro numerico '280'. Assinatura correta: mAddColuna(campo, mascara, titulo) - TODOS strings. Largura NAO eh parametro.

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSIGIMPFU.prg) - TRECHOS RELEVANTES PARA PASS GRID (1993 linhas total):

*-- Linhas 10 a 28:
10: *   de cabecalho (cntSombra do legado).
11: *
12: * FASE 4/8 - GRADE E BOTOES DE ACAO
13: *   Acrescenta a grade de contas (grdCli -> grd_4c_Dados), a barra de acao
14: *   com Imprimir/Encerrar (cntBotoes -> cmg_4c_Acoes), os dois botoes avulsos
15: *   ao lado da grade (SelTudo -> cmd_4c_SelTudo, apaga -> cmd_4c_Apaga) e o
16: *   funil de carga/repintura (CarregarLista + RepintarGrade). Os eventos de
17: *   clique e a validacao das celulas entram nas fases seguintes.
18: *
19: * FASE 5/8 - CAMPOS PRINCIPAIS (PARTE 1) - NADA A ACRESCENTAR
20: *   Esta tela NAO tem campo de dados fora da grade: na arvore de objetos do
21: *   SIGIMPFU.SCX os unicos TextBox sao grdCli.Column1.Text1 e
22: *   grdCli.Column2.Text1, ou seja, os campos editaveis do legado SAO as duas
23: *   colunas da grade, ja criadas e vinculadas na Fase 4. Criar TextBox/Label
24: *   soltos aqui seria inventar superficie que o legado nao tem (PILAR 1).
25: *
26: * FASE 6/8 - LOOKUP DAS CELULAS DA GRADE
27: *   Os unicos lookups do legado sao os dois Valid das colunas da grade
28: *   (fAcessoContas em modo lookup + Select em SigCdCli). Entram aqui a classe

*-- Linhas 100 a 118:
100: 
101:     *-- Esta tela nao tem pagina de Lista/Dados: o usuario digita direto na
102:     *-- grade. O modo fica fixo em "INCLUIR" porque a grade do legado eh
103:     *-- editavel desde a abertura (Create Cursor + Append Blank no Init).
104:     this_cModoAtual      = "INCLUIR"
105: 
106:     *-- Guarda de reentrancia do picker de contas (regra #37/#47): o dialogo eh
107:     *-- MODAL, tira o foco da celula e pode redisparar o proprio evento que o
108:     *-- abriu - sem a flag sobem DOIS pickers empilhados.
109:     this_lEmLookupConta  = .F.
110: 
111:     *==========================================================================
112:     * Init - APENAS DODEFAULT()
113:     *
114:     * FormBase.Init() ja chama THIS.InicializarForm(); chamar de novo aqui
115:     * recriaria os objetos e estouraria "member object already exists".
116:     *==========================================================================
117:     PROCEDURE Init()
118:         RETURN DODEFAULT()

*-- Linhas 124 a 142:
124:     * Reproduz o Init do SCX legado:
125:     *   .poDatamgr = CreateObject("fSqlConector", ThisForm.Name)
126:     *   If (.poDatamgr.pnIdconn < 0) -> MessageBox + Return .F.
127:     *   Create Cursor crConta(...) / Select crConta / Append Blank
128:     *   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
129:     *   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
130:     *
131:     * A conexao no sistema novo eh a global gnConnHandle (aberta no startup),
132:     * entao no lugar do fSqlConector valida-se o handle - com a MESMA
133:     * mensagem do legado e o mesmo aborto (.F.), que faz o menu.prg nao abrir
134:     * a tela.
135:     *
136:     * RETURN unico, DEPOIS do ENDTRY (regra #1 - nunca RETURN dentro de TRY).
137:     *==========================================================================
138:     PROTECTED PROCEDURE InicializarForm()
139:         LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
140: 
141:         loc_lSucesso   = .F.
142:         loc_lContinuar = .T.

*-- Linhas 173 a 191:
173:             ENDIF
174: 
175:             IF loc_lContinuar
176:                 *-- Cursor da grade (crConta do legado): Create Cursor + Append
177:                 *-- Blank. Nao depende de conexao - o cursor eh LOCAL - entao
178:                 *-- roda tambem em modo de teste, e eh pre-requisito para o
179:                 *-- bind da grade feito por CarregarLista.
180:                 IF !THIS.this_oBusinessObject.CriarCursorContas()
181:                     THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
182:                         "vel criar o cursor da grade de contas."
183:                     loc_lContinuar = .F.
184:                 ENDIF
185:             ENDIF
186: 
187:             IF loc_lContinuar
188:                 *-- Faixa cinza do cabecalho (cntSombra do legado).
189:                 *-- PRIMEIRO objeto criado: os objetos de topo do legado ficam
190:                 *-- em Top = -2 (cntBotoes) e invadem a area da faixa; so
191:                 *-- aparecem por cima dela se forem criados DEPOIS.

*-- Linhas 217 a 235:
217: 
218:             IF loc_lContinuar
219:                 *-- Estado de trabalho da tela: modo + grade editavel. O legado
220:                 *-- abre assim (Create Cursor + Append Blank + SetFocus na
221:                 *-- Column1) e nunca sai desse estado - ver AjustarBotoesPorModo.
222:                 THIS.AjustarBotoesPorModo()
223:             ENDIF
224: 
225:             IF loc_lContinuar
226:                 loc_lSucesso = .T.
227:             ENDIF
228: 
229:         CATCH TO loc_oErro
230:             THIS.this_cMensagemErro = loc_oErro.Message
231:             MsgErro(loc_oErro.Message + CHR(13) + ;
232:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
233:                     "Procedure: " + loc_oErro.Procedure, ;
234:                     "Erro em FormSIGIMPFU.InicializarForm")
235:         ENDTRY

*-- Linhas 323 a 390:
323:     *
324:     * Transcrito do dump, com coordenadas ABSOLUTAS: este form nao tem
325:     * PageFrame, logo nao se aplica a compensacao +29 dos forms CRUD.
326:     *   grdCli  Top=136 Left=144 Width=473 Height=311 ColumnCount=2 Panel=1
327:     *           Column1.Width = 80    Column2.Width = 360
328:     *   Column1.Header1  Caption="Codigo"  Alignment=2  ForeColor=90,90,90
329:     *   Column2.Header1  Caption="Nome"    Alignment=2  ForeColor=90,90,90
330:     *   ColumnN.Text1    BorderStyle=0 Margin=0 ForeColor=0,0,0
331:     *                    BackColor=255,255,255
332:     *
333:     * O que o SCX NAO sobrescreve vem da classe fwgrade (framework.vcx):
334:     *   FontName="Tahoma" FontSize=8 RowHeight=16 ScrollBars=2 DeleteMark=.F.
335:     *   AllowHeaderSizing=.F. AllowRowSizing=.F. GridLineColor=238,238,238
336:     *   HighlightBackColor=90,90,90
337:     *
338:     * .RecordMark = .F. eh o canonico do projeto para grade de form
339:     * OPERACIONAL criada por AddObject - o legado nao declara a propriedade e
340:     * fica com o .T. da baseclass.
341:     *
342:     * ZOrderSet (que o dump declara) NAO eh transcrito: so existe no Form
343:     * Designer, nao em runtime - o equivalente seria o METODO ZOrder(), que o
344:     * legado nao chama.
345:     *
346:     * FontName/FontSize ficam SO no nivel do Grid: medido no VFP9, eles ja
347:     * alcancam Column/Header1/Text1 por heranca, e repetir por
348:     * SetAll(..., "Column") nao acrescenta nada.
349:     *
350:     * A grade eh EDITAVEL desde a abertura (o usuario digita direto nela),
351:     * entao .ReadOnly = .F. - e o ReadOnly das Column vem DEPOIS do ReadOnly
352:     * do Grid, que propaga para elas e sobrescreveria.
353:     *
354:     * As propriedades de ColumnN.Text1 abaixo continuam transcritas do dump,
355:     * mas quem a coluna DESENHA depois da Fase 6 eh a celula txt_4c_CelConta
356:     * (TextBoxContaImpFu_4c), posta como CurrentControl por
357:     * InstalarCelulasGrade - ela repete esse mesmo visual. O Text1 fica como a
358:     * transcricao fiel do SCX e como aparencia de reserva caso a coluna volte
359:     * a desenha-lo.
360:     *
361:     * NENHUM ControlSource aqui. O bind mora em CarregarLista, que roda com o
362:     * cursor ja criado: ControlSource de alias inexistente estoura
363:     * "Alias ... is not found" dentro do TRY do Init, o Init devolve .F. e a
364:     * tela nunca abre - sem erro visivel para o usuario.
365:     *==========================================================================
366:     PROTECTED PROCEDURE ConfigurarGrade()
367:         THIS.AddObject("grd_4c_Dados", "Grid")
368: 
369:         WITH THIS.grd_4c_Dados
370:             *-- Geometria e estrutura (dump: grdCli)
371:             .Top               = 136
372:             .Left              = 144
373:             .Width             = 473
374:             .Height            = 311
375:             .ColumnCount       = 2
376:             .Panel             = 1
377: 
378:             *-- Visual herdado de fwgrade
379:             .FontName          = "Tahoma"
380:             .FontSize          = 8
381:             .RowHeight         = 16
382:             .ScrollBars        = 2
383:             .AllowHeaderSizing = .F.
384:             .AllowRowSizing    = .F.
385:             .GridLineColor     = RGB(238, 238, 238)
386:             .HighlightBackColor = RGB(90, 90, 90)
387: 
388:             *-- Canonico do projeto para grade de OPERACIONAL
389:             .DeleteMark        = .F.
390:             .RecordMark        = .F.

*-- Linhas 396 a 447:
396:         ENDWITH
397: 
398:         *-- Column1 - Codigo da conta (iclis char(10))
399:         WITH THIS.grd_4c_Dados.Column1
400:             .Width      = 80
401:             .ReadOnly   = .F.
402:             .Movable    = .F.
403:             .Resizable  = .F.
404:             .Visible    = .T.
405: 
406:             .Header1.Caption   = "C" + CHR(243) + "digo"
407:             .Header1.Alignment = 2
408:             .Header1.FontName  = "Tahoma"
409:             .Header1.FontSize  = 8
410:             .Header1.ForeColor = RGB(90, 90, 90)
411: 
412:             .Text1.BorderStyle = 0
413:             .Text1.Margin      = 0
414:             .Text1.ForeColor   = RGB(0, 0, 0)
415:             .Text1.BackColor   = RGB(255, 255, 255)
416:             *-- MaxLength = largura da coluna no schema (SigCdCli.iclis char(10))
417:             .Text1.MaxLength   = 10
418:         ENDWITH
419: 
420:         *-- Column2 - Nome/razao da conta (rclis char(50))
421:         WITH THIS.grd_4c_Dados.Column2
422:             .Width      = 360
423:             .ReadOnly   = .F.
424:             .Movable    = .F.
425:             .Resizable  = .F.
426:             .Visible    = .T.
427: 
428:             .Header1.Caption   = "Nome"
429:             .Header1.Alignment = 2
430:             .Header1.FontName  = "Tahoma"
431:             .Header1.FontSize  = 8
432:             .Header1.ForeColor = RGB(90, 90, 90)
433: 
434:             .Text1.BorderStyle = 0
435:             .Text1.Margin      = 0
436:             .Text1.ForeColor   = RGB(0, 0, 0)
437:             .Text1.BackColor   = RGB(255, 255, 255)
438:             *-- MaxLength = largura da coluna no schema (SigCdCli.rclis char(50))
439:             .Text1.MaxLength   = 50
440:         ENDWITH
441:     ENDPROC
442: 
443:     *==========================================================================
444:     * ConfigurarBotoes - barra de acao + os dois botoes avulsos da grade
445:     *
446:     * O legado tem TRES grupos de acao, e nenhum deles eh o conjunto CRUD de
447:     * cadastro: esta tela nao inclui/altera/exclui registro em tabela nenhuma,

*-- Linhas 611 a 681:
611:     * CarregarLista - liga a grade ao cursor de contas
612:     *
613:     * Equivale ao trecho de bind do Init legado:
614:     *   thisform.grdCli.RecordSource = []
615:     *   Create Cursor crConta(...) / Select crConta / Append Blank
616:     *   thisform.grdCli.RecordSource = [crConta]
617:     *   thisform.grdCli.column1.ControlSource = [crConta.Iclis]
618:     *   thisform.grdCli.column2.ControlSource = [crConta.Rclis]
619:     *
620:     * O cursor eh criado pelo BO (CriarCursorContas), chamado antes daqui no
621:     * InicializarForm - este metodo so RELIGA, e por isso serve tambem de
622:     * funil para toda recarga posterior.
623:     *
624:     * PUBLIC de proposito: o harness de teste automatizado chama
625:     * THIS.oForm.CarregarLista() de FORA da classe, e PEMSTATUS devolve .T.
626:     * mesmo para metodo PROTECTED - a chamada so falharia em runtime.
627:     *
628:     * Ordem obrigatoria: RecordSource -> ControlSource -> largura/cabecalho.
629:     * Atribuir RecordSource RECALCULA a largura das colunas para o default 90
630:     * e perde o Caption dos Header, entao o visual eh reaplicado DEPOIS, por
631:     * FormatarGridLista.
632:     *
633:     * ColumnCount fica so em ConfigurarGrade: a grade ja nasce com as 2 colunas
634:     * e reatribuir ColumnCount RECRIA os objetos Column, descartando tudo que
635:     * foi configurado neles.
636:     *==========================================================================
637:     PROCEDURE CarregarLista()
638:         LOCAL loc_lSucesso, loc_cCursor, loc_oGrade, loc_oErro
639: 
640:         loc_lSucesso = .F.
641: 
642:         TRY
643:             IF VARTYPE(THIS.this_oBusinessObject) = "O" ;
644:                     AND PEMSTATUS(THIS, "grd_4c_Dados", 5)
645: 
646:                 loc_cCursor = THIS.this_oBusinessObject.this_cCursorContas
647:                 loc_oGrade  = THIS.grd_4c_Dados
648: 
649:                 IF USED(loc_cCursor)
650:                     *-- Religa do zero, como o legado faz (RecordSource vazio
651:                     *-- antes de apontar para o cursor).
652:                     loc_oGrade.RecordSource = ""
653: 
654:                     *-- NAO reatribuir ColumnCount.
655:                     loc_oGrade.RecordSource = loc_cCursor
656: 
657:                     loc_oGrade.Column1.ControlSource = loc_cCursor + ".iclis"
658:                     loc_oGrade.Column2.ControlSource = loc_cCursor + ".rclis"
659: 
660:                     *-- Celulas com Valid proprio (lookup de conta). DEPOIS do
661:                     *-- bind, porque atribuir RecordSource/ControlSource RESETA
662:                     *-- Column.CurrentControl/Sparse e a celula deixaria de ser
663:                     *-- desenhada. O metodo eh idempotente (regra #18).
664:                     THIS.InstalarCelulasGrade()
665: 
666:                     *-- Largura e cabecalho DEPOIS do bind (RecordSource reseta)
667:                     THIS.FormatarGridLista(loc_oGrade)
668: 
669:                     *-- Mexer no cursor nao repinta a grade (regra #21)
670:                     THIS.RepintarGrade()
671: 
672:                     loc_lSucesso = .T.
673:                 ELSE
674:                     THIS.this_cMensagemErro = "Cursor da grade n" + CHR(227) + ;
675:                         "o est" + CHR(225) + " aberto."
676:                 ENDIF
677:             ENDIF
678:         CATCH TO loc_oErro
679:             THIS.this_cMensagemErro = loc_oErro.Message
680:             MsgErro(loc_oErro.Message + CHR(13) + ;
681:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;

*-- Linhas 689 a 727:
689:     *==========================================================================
690:     * FormatarGridLista - reaplica o visual das colunas depois de cada bind
691:     *
692:     * Chamado SEMPRE apos mexer em RecordSource/ControlSource, que recalculam
693:     * Column.Width para o default 90 e zeram o Caption dos Header. Os valores
694:     * sao os mesmos de ConfigurarGrade (dump do legado): 80 / 360 e
695:     * "Codigo" / "Nome", centralizados e em cinza 90,90,90.
696:     *==========================================================================
697:     PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
698:         LOCAL loc_lSucesso
699: 
700:         loc_lSucesso = .F.
701: 
702:         IF VARTYPE(par_oGrid) = "O"
703:             WITH par_oGrid
704:                 .Column1.Width            = 80
705:                 .Column1.Header1.Caption  = "C" + CHR(243) + "digo"
706:                 .Column1.Header1.Alignment = 2
707:                 .Column1.Header1.ForeColor = RGB(90, 90, 90)
708: 
709:                 .Column2.Width            = 360
710:                 .Column2.Header1.Caption  = "Nome"
711:                 .Column2.Header1.Alignment = 2
712:                 .Column2.Header1.ForeColor = RGB(90, 90, 90)
713:             ENDWITH
714: 
715:             loc_lSucesso = .T.
716:         ENDIF
717: 
718:         RETURN loc_lSucesso
719:     ENDPROC
720: 
721:     *==========================================================================
722:     * RepintarGrade - funil unico de repintura (GO TOP + Refresh)
723:     *
724:     * O legado fecha todo bloco que mexe no cursor com "Go top" e/ou
725:     * "Thisform.GrdCli.Refresh()". Popular/excluir linha NAO repinta a grade
726:     * sozinho: sem isto a grade fica visualmente vazia com o cursor cheio, e o
727:     * sintoma ("a tela nao traz dados") manda o diagnostico para SQL/permissao.

*-- Linhas 736 a 762:
736: 
737:         TRY
738:             IF VARTYPE(THIS.this_oBusinessObject) = "O" ;
739:                     AND PEMSTATUS(THIS, "grd_4c_Dados", 5)
740: 
741:                 loc_cCursor = THIS.this_oBusinessObject.this_cCursorContas
742: 
743:                 IF USED(loc_cCursor)
744:                     SELECT (loc_cCursor)
745:                     GO TOP IN (loc_cCursor)
746: 
747:                     THIS.grd_4c_Dados.Refresh()
748:                     loc_lSucesso = .T.
749:                 ENDIF
750:             ENDIF
751:         CATCH TO loc_oErro
752:             MsgErro(loc_oErro.Message + CHR(13) + ;
753:                     "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
754:                     "Erro em FormSIGIMPFU.RepintarGrade")
755:         ENDTRY
756: 
757:         RETURN loc_lSucesso
758:     ENDPROC
759: 
760:     *==========================================================================
761:     * ===================== FASE 6/8 - LOOKUP DAS CELULAS =====================
762:     *

*-- Linhas 792 a 810:
792:     * e sobrescreveria) - ver ConfigurarGrade.
793:     *
794:     * IDEMPOTENTE, porque eh chamado DUAS vezes: na criacao e a cada revinculo
795:     * em CarregarLista (atribuir RecordSource/ControlSource RESETA
796:     * CurrentControl/Sparse). O AddObject so acontece quando o objeto falta; as
797:     * propriedades e o CurrentControl/Sparse/ReadOnly sao REAPLICADOS sempre -
798:     * sao idempotentes. O que NUNCA se reatribui eh ".Value": na 2a passada o
799:     * ControlSource da coluna ja esta ligado e a celula eh o CurrentControl,
800:     * entao escrever .Value GRAVA NO CURSOR e apagaria a linha em que o usuario
801:     * estava, sem erro e sem aviso. Como as duas colunas sao CARACTERE
802:     * (iclis/rclis) e o TextBox ja nasce com .Value = "", nao ha nem o que
803:     * inicializar.
804:     *
805:     * O BINDEVENT tambem so acontece na criacao: religar o mesmo evento a cada
806:     * revinculo empilharia o handler e abriria DOIS pickers.
807:     *
808:     * Visual transcrito do dump (ColumnN.Text1: BorderStyle = 0, Margin = 0,
809:     * ForeColor = 0,0,0, BackColor = 255,255,255) e MaxLength pela largura da
810:     * coluna no schema - iclis char(10) / rclis char(50) (regra #19: NUNCA

*-- Linhas 819 a 839:
819:         loc_lSucesso = .F.
820: 
821:         TRY
822:             IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
823:                 FOR loc_nCol = 1 TO 2
824:                     loc_oCol  = THIS.grd_4c_Dados.Columns(loc_nCol)
825:                     loc_lNova = !PEMSTATUS(loc_oCol, "txt_4c_CelConta", 5)
826: 
827:                     IF loc_lNova
828:                         loc_oCol.AddObject("txt_4c_CelConta", "TextBoxContaImpFu_4c")
829:                     ENDIF
830: 
831:                     loc_oCelula = loc_oCol.txt_4c_CelConta
832: 
833:                     *-- Reaplicado SEMPRE (idempotente). ".Value" fica de fora.
834:                     WITH loc_oCelula
835:                         .this_cPapel = IIF(loc_nCol = 1, "COD", "DESC")
836:                         .MaxLength   = IIF(loc_nCol = 1, 10, 50)
837:                         .FontName    = "Tahoma"
838:                         .FontSize    = 8
839:                         .BorderStyle = 0

*-- Linhas 884 a 904:
884: 
885:         loc_oCelula = .NULL.
886: 
887:         IF VARTYPE(par_nColuna) = "N" AND PEMSTATUS(THIS, "grd_4c_Dados", 5)
888:             IF BETWEEN(par_nColuna, 1, THIS.grd_4c_Dados.ColumnCount)
889:                 loc_oCol = THIS.grd_4c_Dados.Columns(par_nColuna)
890: 
891:                 IF PEMSTATUS(loc_oCol, "txt_4c_CelConta", 5)
892:                     loc_oCelula = loc_oCol.txt_4c_CelConta
893:                 ENDIF
894:             ENDIF
895:         ENDIF
896: 
897:         RETURN loc_oCelula
898:     ENDPROC
899: 
900:     *==========================================================================
901:     * ValidarCelulaContaExec - Valid de TextBoxContaImpFu_4c (as DUAS colunas)
902:     *
903:     * Transcricao do Valid de grdCli.Column1.Text1 e Column2.Text1 do legado,
904:     * que sao o mesmo algoritmo em sentidos opostos:

*-- Linhas 999 a 1017:
999:                 *-- ultima pela fAltBar2de5, que virou GerarCodigoBarras)
1000:                 loc_oBO.GravarLinhaConta(loc_oBO.this_cIclis, loc_oBO.this_cRclis)
1001:                 par_oTxt.Value = loc_oBO.this_cIclis
1002:                 THIS.grd_4c_Dados.Refresh()
1003:             ELSE
1004:                 THIS.AbrirLookupConta(par_oTxt)
1005:             ENDIF
1006:         ENDIF
1007: 
1008:         RETURN loc_lValido
1009:     ENDPROC
1010: 
1011:     *==========================================================================
1012:     * ResolverContaPorNome - celula "Nome" (Column2/rclis)
1013:     *
1014:     * RECIPROCO de ResolverContaPorCodigo. Aqui a ordem se INVERTE em relacao
1015:     * ao legado, e de proposito: o ramo sem UI de fAcessoContas consulta sempre
1016:     * por a.IClis, inclusive com pTip = 'D' (ver ValidarAcessoConta no BO),
1017:     * entao passar um NOME nao acharia nada e devolveria "acesso negado"

*-- Linhas 1037 a 1055:
1037:             ELSE
1038:                 loc_oBO.GravarLinhaConta(loc_oBO.this_cIclis, loc_oBO.this_cRclis)
1039:                 par_oTxt.Value = loc_oBO.this_cRclis
1040:                 THIS.grd_4c_Dados.Refresh()
1041:             ENDIF
1042:         ELSE
1043:             THIS.AbrirLookupConta(par_oTxt)
1044:         ENDIF
1045: 
1046:         RETURN loc_lValido
1047:     ENDPROC
1048: 
1049:     *==========================================================================
1050:     * CelulaCodigoKeyPress / CelulaNomeKeyPress - F4/F5 abrem o picker
1051:     *
1052:     * Alvo de BINDEVENT, logo PUBLIC (PROTECTED falha EM SILENCIO - regra #3) e
1053:     * com os DOIS parametros do evento declarados (handler sem parametro ligado
1054:     * a KeyPress estoura a cada tecla).
1055:     *

*-- Linhas 1117 a 1135:
1117:     * usuario nunca ficar com um picker vazio.
1118:     *
1119:     * FormBuscaAuxiliar no modo "cursor ja populado" (CREATEOBJECT SEM
1120:     * argumentos, propriedades, mAddColuna e Mostrar): o modo com argumentos no
1121:     * Init refaria a consulta com criterio proprio, e o 1o argumento dele seria
1122:     * o HANDLE da conexao (regra #36) - aqui nao ha consulta a refazer. As duas
1123:     * colunas e os titulos sao os do picker legado (Codigo / Nome).
1124:     *
1125:     * Universo VAZIO nao eh erro e nao se avisa: sem registro nenhum o metodo
1126:     * so NAO abre o dialogo, e o valor digitado FICA (regra #50).
1127:     *
1128:     * O acesso eh reconferido sobre a conta escolhida: o picker do legado
1129:     * (fAcessoContas em modo lookup) so listava conta autorizada, e como este
1130:     * lista SigCdCli inteira, a checagem preserva a mesma garantia. Negado,
1131:     * nada eh gravado e o digitado NAO eh apagado.
1132:     *
1133:     * NAO chamar RepintarGrade aqui: ela faz GO TOP e tiraria o usuario da
1134:     * linha que ele esta editando. Repintar a grade eh Refresh puro.
1135:     *==========================================================================

*-- Linhas 1163 a 1193:
1163:                         loc_oBusca.this_cCampoDescricao = "rclis"
1164:                         loc_oBusca.this_cTitulo         = "Sele" + CHR(231) + ;
1165:                                                           CHR(227) + "o de Conta"
1166:                         loc_oBusca.mAddColuna("iclis", "", "C" + CHR(243) + "digo", 80)
1167:                         loc_oBusca.mAddColuna("rclis", "", "Nome", 280)
1168: 
1169:                         IF loc_oBusca.Mostrar()
1170:                             loc_cCodigo = ALLTRIM(NVL(loc_oBusca.cCodigoSelecionado, ""))
1171:                             loc_cNome   = ALLTRIM(NVL(loc_oBusca.cDescricaoSelecionada, ""))
1172: 
1173:                             IF !EMPTY(loc_cCodigo)
1174:                                 IF loc_oBO.ValidarAcessoConta(loc_cCodigo)
1175:                                     loc_oBO.GravarLinhaConta(loc_cCodigo, loc_cNome)
1176:                                     par_oTxt.Value = IIF(loc_cPapel == "DESC", ;
1177:                                                          loc_cNome, loc_cCodigo)
1178:                                     THIS.grd_4c_Dados.Refresh()
1179:                                     loc_lOk = .T.
1180:                                 ELSE
1181:                                     MsgAviso("Acesso Negado!!!", ;
1182:                                              "Aten" + CHR(231) + CHR(227) + "o")
1183:                                 ENDIF
1184:                             ENDIF
1185:                         ENDIF
1186: 
1187:                         loc_oBusca.Release()
1188:                     ENDIF
1189:                 ENDIF
1190:             CATCH TO loc_oErro
1191:                 THIS.this_cMensagemErro = loc_oErro.Message
1192:                 MsgErro(loc_oErro.Message + CHR(13) + ;
1193:                         "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;

*-- Linhas 1458 a 1478:
1458:                         CHR(225) + " dispon" + CHR(237) + "vel.", "Inserir")
1459:             ELSE
1460:                 IF THIS.this_oBusinessObject.AdicionarLinhaConta()
1461:                     IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
1462:                         THIS.grd_4c_Dados.Refresh()
1463:                         THIS.grd_4c_Dados.Columns(1).SetFocus()
1464:                     ENDIF
1465: 
1466:                     loc_lSucesso = .T.
1467:                 ELSE
1468:                     *-- Recusa nunca muda (regra #9): a unica prevista eh o
1469:                     *-- cursor fechado, e o BO ja deixa o texto pronto em
1470:                     *-- this_cMensagemErro.
1471:                     IF !EMPTY(THIS.this_oBusinessObject.this_cMensagemErro)
1472:                         MsgErro(THIS.this_oBusinessObject.this_cMensagemErro, "Inserir")
1473:                     ENDIF
1474:                 ENDIF
1475:             ENDIF
1476:         CATCH TO loc_oErro
1477:             THIS.this_cMensagemErro = loc_oErro.Message
1478:             MsgErro(loc_oErro.Message + CHR(13) + ;

*-- Linhas 1525 a 1544:
1525:                             CHR(225) + " aberto.", "Excluir")
1526:                 ELSE
1527:                     IF THIS.this_oBusinessObject.ExcluirLinhaAtual()
1528:                         IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
1529:                             THIS.grd_4c_Dados.Refresh()
1530:                         ENDIF
1531: 
1532:                         loc_lSucesso = .T.
1533:                     ENDIF
1534:                 ENDIF
1535:             ENDIF
1536:         CATCH TO loc_oErro
1537:             THIS.this_cMensagemErro = loc_oErro.Message
1538:             MsgErro(loc_oErro.Message + CHR(13) + ;
1539:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1540:                     "Procedure: " + loc_oErro.Procedure, ;
1541:                     "Erro em FormSIGIMPFU.BtnExcluirLinhaClick")
1542:         ENDTRY
1543: 
1544:         RETURN loc_lSucesso

*-- Linhas 1708 a 1727:
1708:                             loc_oCelNome.Value = loc_oBO.this_cRclis
1709:                         ENDIF
1710: 
1711:                         IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
1712:                             THIS.grd_4c_Dados.Refresh()
1713:                         ENDIF
1714: 
1715:                         loc_lSucesso = .T.
1716:                     ENDIF
1717:                 ELSE
1718:                     THIS.this_cMensagemErro = "Cursor da grade n" + CHR(227) + ;
1719:                         "o est" + CHR(225) + " aberto."
1720:                 ENDIF
1721:             ENDIF
1722:         CATCH TO loc_oErro
1723:             THIS.this_cMensagemErro = loc_oErro.Message
1724:             MsgErro(loc_oErro.Message + CHR(13) + ;
1725:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1726:                     "Procedure: " + loc_oErro.Procedure, ;
1727:                     "Erro em FormSIGIMPFU.BOParaForm")

*-- Linhas 1777 a 1796:
1777:                 loc_oBO.LimparLinhaConta()
1778:             ENDIF
1779: 
1780:             IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
1781:                 THIS.grd_4c_Dados.Refresh()
1782:             ENDIF
1783: 
1784:             loc_lSucesso = .T.
1785:         CATCH TO loc_oErro
1786:             THIS.this_cMensagemErro = loc_oErro.Message
1787:             MsgErro(loc_oErro.Message + CHR(13) + ;
1788:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1789:                     "Procedure: " + loc_oErro.Procedure, ;
1790:                     "Erro em FormSIGIMPFU.LimparCampos")
1791:         ENDTRY
1792: 
1793:         RETURN loc_lSucesso
1794:     ENDPROC
1795: 
1796:     *==========================================================================

*-- Linhas 1812 a 1847:
1812:     * (TitleBar = 0 / ControlBox = .F.), que nao pode ficar inacessivel.
1813:     *
1814:     * par_lHabilitar ausente vale .T.: o estado normal desta tela eh editavel
1815:     * desde a abertura (Create Cursor + Append Blank no Init do legado).
1816:     *
1817:     * PUBLIC: chamado de fora pelo harness de teste (regra #51).
1818:     *==========================================================================
1819:     PROCEDURE HabilitarCampos(par_lHabilitar)
1820:         LOCAL loc_lSucesso, loc_lHabilitar, loc_nCol, loc_oCol, loc_oCelula
1821:         LOCAL loc_oErro
1822: 
1823:         loc_lSucesso   = .F.
1824:         loc_lHabilitar = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .T.)
1825: 
1826:         TRY
1827:             IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
1828:                 *-- Grid ANTES das Column (propaga para elas)
1829:                 THIS.grd_4c_Dados.ReadOnly = !loc_lHabilitar
1830: 
1831:                 FOR loc_nCol = 1 TO 2
1832:                     loc_oCol = THIS.grd_4c_Dados.Columns(loc_nCol)
1833:                     loc_oCol.ReadOnly = !loc_lHabilitar
1834: 
1835:                     loc_oCelula = THIS.ObterCelulaConta(loc_nCol)
1836: 
1837:                     IF VARTYPE(loc_oCelula) = "O"
1838:                         loc_oCelula.ReadOnly = !loc_lHabilitar
1839:                     ENDIF
1840:                 ENDFOR
1841: 
1842:                 loc_lSucesso = .T.
1843:             ENDIF
1844:         CATCH TO loc_oErro
1845:             THIS.this_cMensagemErro = loc_oErro.Message
1846:             MsgErro(loc_oErro.Message + CHR(13) + ;
1847:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;

*-- Linhas 1856 a 1874:
1856:     * AjustarBotoesPorModo - repoe o estado de trabalho da tela
1857:     *
1858:     * Esta tela tem UM modo so. O legado cria o cursor e ja anexa uma linha em
1859:     * branco no Init (Create Cursor crConta / Append Blank) e poe o foco na
1860:     * primeira coluna: a grade nasce editavel e NUNCA sai desse estado - nao ha
1861:     * Lista/Dados, nao ha Visualizar, e nenhum botao do SCX eh desabilitado em
1862:     * momento algum.
1863:     *
1864:     * Por isso o metodo nao tem DO CASE de modo: ele NORMALIZA o modo e REPOE a
1865:     * editabilidade da grade (regra #40 - quem mexe no estado da tela tem de
1866:     * reconduzi-la ao estado de trabalho num funil unico, em vez de deixar cada
1867:     * botao lembrar disso). Nenhum botao eh desabilitado aqui, pelos motivos
1868:     * detalhados em HabilitarCampos.
1869:     *
1870:     * PUBLIC: chamado de fora pelo harness de teste (regra #51).
1871:     *==========================================================================
1872:     PROCEDURE AjustarBotoesPorModo()
1873:         LOCAL loc_lSucesso, loc_oErro
1874: 

*-- Linhas 1967 a 1986:
1967:         LOCAL loc_cCursor, loc_oErro
1968: 
1969:         TRY
1970:             IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
1971:                 THIS.grd_4c_Dados.RecordSource = ""
1972:             ENDIF
1973: 
1974:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
1975:                 loc_cCursor = THIS.this_oBusinessObject.this_cCursorContas
1976:                 THIS.this_oBusinessObject.FecharCursor(loc_cCursor)
1977:             ENDIF
1978:         CATCH TO loc_oErro
1979:             *-- Falha ao liberar recurso no fechamento nao deve impedir o
1980:             *-- fechamento, mas tambem nao pode ser engolida (regra #9).
1981:             MsgErro(loc_oErro.Message + CHR(13) + ;
1982:                     "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
1983:                     "Erro em FormSIGIMPFU.Destroy")
1984:         ENDTRY
1985: 
1986:         IF VARTYPE(THIS.this_oBusinessObject) = "O"

