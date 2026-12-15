# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (10)
- [METODO-INEXISTENTE] Metodo 'THIS.ConexaoDisponivel()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.BuscarExato()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.TemAcessoGrupo()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.AbrirLookupCanonico()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.FiltroGrupoConta()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.TemAcessoConta()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.UsuarioCorrente()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ValidarEtiquetasConferencia()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_Enc' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_Dados' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES FUNCIONAIS
- [CONTAINER-VISIVEL] TornarControlesVisiveis nao filtra containers ocultos (Visible=.F.). Adicionar INLIST
- [BUSCA-CURSOR] FormBuscaAuxiliar sem this_cCursorDestino no Modo 2
- [OPTIONGROUP-LEFT] Buttons sobrepostos - definir .Left, .Top, .AutoSize em CADA Button
- [CARGA-DADOS] Validar* sem chamada de carga / OptionGroup sem InteractiveChange
- [BINDEVENT-PARAMS] Handler sem LPARAMETERS (AfterRowColChange(par_nColIndex), KeyPress(par_nKeyCode, par_nShift))
- [STUB-MSGAVISO] Btn*Click com MsgAviso placeholder ao inves de logica real
- [LOSTFOCUS-SEM-GUARDIA] Handler abre busca sem verificar se valor mudou
- [INIT-DUPLICADO] Init() chama DODEFAULT() + InicializarForm() (duplicado)
- [METODO-INEXISTENTE] THIS.Metodo() chamado mas nao definido no Form. LLM pode ter inventado. IMPLEMENTAR ou REMOVER.

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos


## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigIdVfn.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (2032 linhas total):

*-- Linhas 32 a 185:
32: 
33:     *--------------------------------------------------------------------------
34:     * Guardas de reentrancia dos lookups (CLAUDE.md regra #37/#47): os
35:     * handlers de LostFocus abrem picker MODAL (FormBuscaAuxiliar); o picker
36:     * tira e devolve o foco, o que poderia redisparar o proprio LostFocus -
37:     * sem a guarda, abriria um segundo dialogo empilhado.
38:     *--------------------------------------------------------------------------
39:     this_lEmLookupCdGrEstoque = .F.
40:     this_lEmLookupDsGrEstoque = .F.
41:     this_lEmLookupCdEstoque   = .F.
42:     this_lEmLookupDsEstoque   = .F.
43:     this_lEmValidacaoLeitura  = .F.
44: 
45:     *--------------------------------------------------------------------------
46:     * Guarda de reentrancia da gravacao (botao Ok). O handler abre dialogos
47:     * MODAIS (confirmacao e, nas falhas, aviso de etiqueta ja movimentada):
48:     * enquanto um deles esta aberto o VFP segue processando a fila de eventos,
49:     * e um segundo clique no Ok reentraria no mesmo metodo - gravando a
50:     * conferencia DUAS vezes. Liberada no wrapper, nunca no corpo, para que
51:     * saida antecipada nao deixe a flag presa e mate o botao (regra #37).
52:     *--------------------------------------------------------------------------
53:     this_lEmGravacao          = .F.
54: 
55:     *--------------------------------------------------------------------------
56:     * Par codigo/descricao devolvido pelo match exato dos lookups (BuscarExato)
57:     *--------------------------------------------------------------------------
58:     this_cLkpCod  = ""
59:     this_cLkpDesc = ""
60: 
61:     *==========================================================================
62:     * Init
63:     * DODEFAULT() -> FormBase.Init() -> InicializarForm()
64:     * FormBase.Init() tambem corrige SET DATE/CENTURY para DataSession=2
65:     *==========================================================================
66:     PROCEDURE Init()
67:         RETURN DODEFAULT()
68:     ENDPROC
69: 
70:     *==========================================================================
71:     * InicializarForm
72:     * Cria o Business Object, os cursores locais (legado: PROCEDURE Load) e
73:     * monta a estrutura visual: cabecalho, grade de etiquetas e botoes de acao.
74:     *
75:     * CriarCursores() roda ANTES de ConfigurarPageFrame() porque a grade liga
76:     * RecordSource / Column.ControlSource / DynamicForeColor em
77:     * cursor_4c_Dados: alias inexistente estoura "Alias ... is not found"
78:     * dentro deste TRY e a tela nao abre (CLAUDE.md regra #41).
79:     *==========================================================================
80:     PROTECTED PROCEDURE InicializarForm()
81:         LOCAL loc_lSucesso, loc_oErro
82:         loc_lSucesso = .F.
83: 
84:         TRY
85:             THIS.this_oBusinessObject = CREATEOBJECT("SigIdVfnBO")
86: 
87:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
88:                 MsgErro("Erro ao criar SigIdVfnBO." + CHR(13) + ;
89:                         "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
90:                         "Erro em FormSigIdVfn.InicializarForm")
91:             ELSE
92:                 IF FILE(gc_4c_CaminhoIcones + "new_background.jpg")
93:                     THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
94:                 ENDIF
95: 
96:                 THIS.CriarCursores()
97:                 THIS.CarregarOperacoes()
98:                 THIS.ConfigurarPageFrame()
99:                 THIS.TornarControlesVisiveis(THIS)
100: 
101:                 *-- Estado inicial do legado (fim do Init: Get_Leitura.Value =
102:                 *-- '' / Load: TmpEnc com um registro em branco e TmpBaixa
103:                 *-- vazio). Fecha com HabilitarCampos, que aplica os When().
104:                 THIS.LimparCampos()
105: 
106:                 loc_lSucesso = .T.
107:             ENDIF
108: 
109:         CATCH TO loc_oErro
110:             MsgErro(loc_oErro.Message + CHR(13) + ;
111:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
112:                     "Procedure: " + loc_oErro.Procedure, ;
113:                     "Erro em FormSigIdVfn.InicializarForm")
114:         ENDTRY
115: 
116:         RETURN loc_lSucesso
117:     ENDPROC
118: 
119:     *==========================================================================
120:     * ConfigurarPageFrame
121:     * SIGIDVFN (SCX legado, Width=690 Height=463) eh dialogo PLANO sem
122:     * PageFrame. PILAR 1 (UX pixel-perfect): manter layout flat identico ao
123:     * legado ao inves de introduzir abas artificialmente. Por isso o form NAO
124:     * tem os metodos de configuracao/alternancia de Page: nao existe Page de
125:     * Lista nem de Dados a alternar, e criar um PageFrame com 6 botoes CRUD
126:     * seria inventar superficie que o legado nao tem (o SCX tem exatamente
127:     * DOIS botoes de acao - Ok e Encerrar).
128:     *
129:     * ORDEM IMPORTA: os botoes de acao ficam em Top = 3 com Height = 100 (da
130:     * classe fwbtng), portanto DENTRO da area da faixa do cabecalho
131:     * (Top 0..80). Eles tem de ser criados DEPOIS dela para desenhar por cima
132:     * (CLAUDE.md regra #11).
133:     *==========================================================================
134:     PROTECTED PROCEDURE ConfigurarPageFrame()
135:         THIS.ConfigurarCabecalho()
136:         THIS.ConfigurarCampos()
137:         THIS.ConfigurarGrade()
138:         THIS.ConfigurarBotoesAcao()
139:     ENDPROC
140: 
141:     *==========================================================================
142:     * ConfigurarCabecalho
143:     * Container cinza escuro com titulos sobrepostos (cntSombra do legado)
144:     *==========================================================================
145:     PROTECTED PROCEDURE ConfigurarCabecalho()
146:         THIS.AddObject("cnt_4c_Sombra", "Container")
147:         WITH THIS.cnt_4c_Sombra
148:             .Top         = 0
149:             .Left        = 0
150:             .Width       = THIS.Width
151:             .Height      = 80
152:             .BorderWidth = 0
153:             .BackStyle   = 1
154:             .BackColor   = RGB(100,100,100)
155:             .Visible     = .T.
156:         ENDWITH
157: 
158:         THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
159:         WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
160:             .FontBold      = .T.
161:             .FontName      = "Tahoma"
162:             .FontSize      = 18
163:             .FontUnderline = .F.
164:             .WordWrap      = .T.
165:             .Alignment     = 0
166:             .AutoSize      = .F.
167:             .BackStyle     = 0
168:             .Height        = 40
169:             .Left          = 10
170:             .Top           = 18
171:             .Width         = 769
172:             .ForeColor     = RGB(0,0,0)
173:             .Caption       = THIS.Caption   && legado Init: lblSombra.Caption = ThisForm.Caption
174:         ENDWITH
175: 
176:         THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
177:         WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
178:             .FontBold      = .T.
179:             .FontName      = "Tahoma"
180:             .FontSize      = 18
181:             .WordWrap      = .T.
182:             .Alignment     = 0
183:             .AutoSize      = .F.
184:             .BackStyle     = 0
185:             .Height        = 46

*-- Linhas 202 a 255:
202:     *
203:     * Fase 6 completa os ultimos campos (Get_Leitura/Label1 + Shapes
204:     * decorativos) e cabeia os lookups (fAcessoContab/fAcessoContas) e a
205:     * validacao do codigo de barras via BINDEVENT. O equivalente aos When()
206:     * do legado (Get_Cd/Ds_Estoque e Get_Cd/Ds_GrEstoque so editaveis depois
207:     * que Get_Leitura foi preenchido) vira AtualizarHabilitacaoCampos(),
208:     * chamado sempre que algum desses campos muda - .Enabled = .F. impede o
209:     * foco/edicao, que eh o efeito pratico do When retornar .F.
210:     *
211:     * ForeColor RGB(90,90,90): a classe say do legado nao declara ForeColor
212:     * (CLAUDE.md regra #12) - as Pages/Page do form (aqui, o proprio form)
213:     * usam Picture clara (new_background.jpg) sobre BackColor escuro.
214:     *==========================================================================
215:     PROTECTED PROCEDURE ConfigurarCampos()
216:         *-- Say1: "Grupo Estoque :"
217:         THIS.AddObject("lbl_4c_LblGrEstoque", "Label")
218:         WITH THIS.lbl_4c_LblGrEstoque
219:             .Top        = 136
220:             .Left       = 116
221:             .Width      = 80
222:             .Height     = 15
223:             .FontName   = "Tahoma"
224:             .FontSize   = 8
225:             .Alignment  = 0
226:             .AutoSize   = .F.
227:             .BackStyle  = 0
228:             .ForeColor  = RGB(90, 90, 90)
229:             .Caption    = "Grupo Estoque :"
230:             .Visible    = .T.
231:         ENDWITH
232: 
233:         *-- Get_Cd_GrEstoque: codigo do grupo contabil de estoque
234:         *-- (SigCdGcr.codigos char(10)) - MaxLength do dump legado
235:         THIS.AddObject("txt_4c_Cd_GrEstoque", "TextBox")
236:         WITH THIS.txt_4c_Cd_GrEstoque
237:             .Top        = 132
238:             .Left       = 208
239:             .Width      = 80
240:             .Height     = 25
241:             .FontName   = "Courier New"
242:             .FontSize   = 8
243:             .Format     = "K"
244:             .MaxLength  = 10
245:             .Value      = ""
246:             .Visible    = .T.
247:         ENDWITH
248: 
249:         *-- Get_Ds_GrEstoque: descricao do grupo contabil de estoque
250:         *-- (SigCdGcr.descrs char(40)) - MaxLength 20 vem do dump legado
251:         THIS.AddObject("txt_4c_Ds_GrEstoque", "TextBox")
252:         WITH THIS.txt_4c_Ds_GrEstoque
253:             .Top        = 132
254:             .Left       = 289
255:             .Width      = 150

*-- Linhas 381 a 526:
381:         *-- Lookups (Grupo/Conta de Estoque) e validacao do codigo de barras:
382:         *-- LostFocus (CLAUDE.md regra #47 - NUNCA KeyPress sem testar a
383:         *-- tecla, o picker abriria a cada caractere digitado)
384:         BINDEVENT(THIS.txt_4c_Cd_GrEstoque, "LostFocus", THIS, "ValidarCdGrEstoque")
385:         BINDEVENT(THIS.txt_4c_Ds_GrEstoque, "LostFocus", THIS, "ValidarDsGrEstoque")
386:         BINDEVENT(THIS.txt_4c_Cd_Estoque,   "LostFocus", THIS, "ValidarCdEstoque")
387:         BINDEVENT(THIS.txt_4c_Ds_Estoque,   "LostFocus", THIS, "ValidarDsEstoque")
388:         BINDEVENT(THIS.txt_4c_Leitura,      "LostFocus", THIS, "ValidarLeitura")
389:     ENDPROC
390: 
391:     *==========================================================================
392:     * CriarCursores
393:     * Equivale a PROCEDURE Load do SCX legado, que cria os dois cursores de
394:     * trabalho ANTES do Init. Estrutura, larguras e TAGs transcritos campo a
395:     * campo do legado:
396:     *
397:     *   Create Cursor TmpEnc   (Dopps c(20), Numps n(10))
398:     *   Index On Dopps + Str(Numps, 10) Tag TmpEnc
399:     *   Append Blank
400:     *
401:     *   Create Cursor TmpBaixa (CodBarra n(8), CPros c(14), Dopes c(20),
402:     *                           Numes n(6), Qtde n(12,3), QtdeLido n(12,3),
403:     *                           Nops n(10), Grupods c(10), Contads c(10),
404:     *                           GrupoOs c(10), ContaOs c(10))
405:     *   Index On Grupods + Contads Tag GruConta
406:     *   Index On CodBarra          Tag CodBarra
407:     *
408:     * TmpEnc  -> cursor_4c_Enc   (operacao/numero lidos no codigo de barras)
409:     * TmpBaixa-> cursor_4c_Dados (linhas exibidas na grade)
410:     *
411:     * O legado NAO chama fConfigGeral() aqui por nossa conta: o wrapper
412:     * utils\fconfiggeral.prg existe apenas para o p-code dos VCX Fortyus - a
413:     * configuracao global do sistema novo vem de config.prg / main.prg.
414:     *==========================================================================
415:     PROTECTED PROCEDURE CriarCursores()
416:         IF !USED("cursor_4c_Enc")
417:             CREATE CURSOR cursor_4c_Enc (Dopps C(20), Numps N(10))
418:             INDEX ON Dopps + STR(Numps, 10) TAG cur4cEnc
419:             SET ORDER TO
420:             APPEND BLANK
421:         ENDIF
422: 
423:         IF !USED("cursor_4c_Dados")
424:             CREATE CURSOR cursor_4c_Dados ( ;
425:                 CodBarra N(8),    CPros    C(14),  Dopes   C(20), ;
426:                 Numes    N(6),    Qtde     N(12,3), ;
427:                 QtdeLido N(12,3), Nops     N(10), ;
428:                 Grupods  C(10),   Contads  C(10), ;
429:                 GrupoOs  C(10),   ContaOs  C(10))
430:             INDEX ON Grupods + Contads TAG GruConta
431:             INDEX ON CodBarra          TAG CodBarra
432:         ENDIF
433:     ENDPROC
434: 
435:     *==========================================================================
436:     * CarregarOperacoes
437:     * Cache local de SigCdOpd (legado: crSigCdOpd), usado pela validacao do
438:     * codigo de barras em ValidarLeitura. Indexado por Dopps (codigo alfa da
439:     * operacao, nao usado nesta fase) e por Ndopps (codigo numerico de 2
440:     * digitos lido no inicio do codigo de barras - legado:
441:     * Set Order To NDopps / Seek(_Chave)).
442:     *==========================================================================
443:     PROTECTED PROCEDURE CarregarOperacoes()
444:         LOCAL loc_lSucesso
445:         loc_lSucesso = .F.
446: 
447:         IF THIS.this_oBusinessObject.BuscarOperacoes()
448:             IF USED("cursor_4c_Opd")
449:                 SELECT cursor_4c_Opd
450:                 INDEX ON Dopps  TAG c4cOpdDps
451:                 INDEX ON Ndopps TAG c4cOpdNds
452:                 loc_lSucesso = .T.
453:             ENDIF
454:         ENDIF
455: 
456:         RETURN loc_lSucesso
457:     ENDPROC
458: 
459:     *==========================================================================
460:     * ConfigurarGrade
461:     * Grade de etiquetas conferidas (SIGIDVFN.Grade no legado).
462:     * Geometria, fontes, cores e larguras de coluna transcritas do dump.
463:     *
464:     * Ordem canonica do bind (CLAUDE.md regra #41 / Problema 48): fontes e
465:     * propriedades do GRID -> ColumnCount -> RecordSource -> ControlSource ->
466:     * Width -> Header1.Caption. Mexer em RecordSource (ou na fonte do grid)
467:     * DEPOIS de definir as larguras faz o VFP9 recalcular tudo para o default
468:     * 90 e a grade abre fora do tamanho do SCX.
469:     *
470:     * Column.ReadOnly vai DEPOIS de Grid.ReadOnly, que propaga para as colunas
471:     * e sobrescreveria o valor (CLAUDE.md regra #18).
472:     *==========================================================================
473:     PROTECTED PROCEDURE ConfigurarGrade()
474:         LOCAL loc_oGrid, loc_cDynForeColor
475: 
476:         *-- DynamicForeColor do legado: linha ja lida sai em azul
477:         *-- Iif( TmpBaixa.QtdeLido#0, Rgb( 0,0,255 ), Rgb( 0,0,0 ) )
478:         loc_cDynForeColor = "IIF(cursor_4c_Dados.QtdeLido <> 0, " + ;
479:                             "RGB(0, 0, 255), RGB(0, 0, 0))"
480: 
481:         THIS.AddObject("grd_4c_Dados", "Grid")
482:         loc_oGrid = THIS.grd_4c_Dados
483: 
484:         WITH loc_oGrid
485:             .Top               = 202
486:             .Left              = 91
487:             .Width             = 507
488:             .Height            = 242
489:             .FontName          = "Tahoma"
490:             .FontSize          = 8
491:             .AllowHeaderSizing = .F.
492:             .AllowRowSizing    = .F.
493:             *-- RecordMark/DeleteMark = .F.: padrao obrigatorio das grades
494:             *-- criadas por AddObject em form OPERACIONAL (o legado nao
495:             *-- declara RecordMark, herdando .T. do grid base)
496:             .RecordMark        = .F.
497:             .DeleteMark        = .F.
498:             .Panel             = 1
499:             .ReadOnly          = .T.
500:             .RowHeight         = 17
501:             .ScrollBars        = 2
502:             .TabIndex          = 6
503:             .GridLineColor     = RGB(238, 238, 238)
504:             .ColumnCount       = 5
505:             .RecordSource      = "cursor_4c_Dados"
506:             .Visible           = .T.
507:         ENDWITH
508: 
509:         *-- Coluna 1: Codigo de Barras
510:         WITH loc_oGrid.Column1
511:             .ControlSource     = "cursor_4c_Dados.CodBarra"
512:             .Width             = 75
513:             .FontName          = "Tahoma"
514:             .FontSize          = 8
515:             .Movable           = .F.
516:             .Resizable         = .F.
517:             .ReadOnly          = .T.
518:             .Visible           = .T.
519:             .DynamicForeColor  = loc_cDynForeColor
520:             .Header1.Caption   = "C" + CHR(243) + "d. Barra"
521:             .Header1.Alignment = 2
522:             .Header1.FontName  = "Tahoma"
523:             .Header1.FontSize  = 8
524:             .Header1.ForeColor = RGB(36, 84, 155)
525:             WITH .Text1
526:                 .FontName    = "Tahoma"

*-- Linhas 534 a 554:
534:             ENDWITH
535:         ENDWITH
536: 
537:         *-- Coluna 2: Produto
538:         WITH loc_oGrid.Column2
539:             .ControlSource     = "cursor_4c_Dados.CPros"
540:             .Width             = 108
541:             .FontName          = "Tahoma"
542:             .FontSize          = 8
543:             .Movable           = .F.
544:             .Resizable         = .F.
545:             .ReadOnly          = .T.
546:             .Visible           = .T.
547:             .DynamicForeColor  = loc_cDynForeColor
548:             .Header1.Caption   = "Produto"
549:             .Header1.Alignment = 2
550:             .Header1.FontName  = "Tahoma"
551:             .Header1.FontSize  = 8
552:             .Header1.ForeColor = RGB(36, 84, 155)
553:             WITH .Text1
554:                 .FontName    = "Tahoma"

*-- Linhas 562 a 582:
562:             ENDWITH
563:         ENDWITH
564: 
565:         *-- Coluna 3: Operacao de origem da etiqueta
566:         WITH loc_oGrid.Column3
567:             .ControlSource     = "cursor_4c_Dados.Dopes"
568:             .Width             = 154
569:             .FontName          = "Tahoma"
570:             .FontSize          = 8
571:             .Movable           = .F.
572:             .Resizable         = .F.
573:             .ReadOnly          = .T.
574:             .Visible           = .T.
575:             .DynamicForeColor  = loc_cDynForeColor
576:             .Header1.Caption   = "Opera" + CHR(231) + CHR(227) + "o"
577:             .Header1.Alignment = 2
578:             .Header1.FontName  = "Tahoma"
579:             .Header1.FontSize  = 8
580:             .Header1.ForeColor = RGB(36, 84, 155)
581:             WITH .Text1
582:                 .FontName    = "Tahoma"

*-- Linhas 590 a 610:
590:             ENDWITH
591:         ENDWITH
592: 
593:         *-- Coluna 4: Numero da operacao de origem
594:         WITH loc_oGrid.Column4
595:             .ControlSource     = "cursor_4c_Dados.Numes"
596:             .Width             = 61
597:             .FontName          = "Tahoma"
598:             .FontSize          = 8
599:             .Movable           = .F.
600:             .Resizable         = .F.
601:             .ReadOnly          = .T.
602:             .Visible           = .T.
603:             .DynamicForeColor  = loc_cDynForeColor
604:             .Header1.Caption   = "N" + CHR(250) + "mero"
605:             .Header1.Alignment = 2
606:             .Header1.FontName  = "Tahoma"
607:             .Header1.FontSize  = 8
608:             .Header1.ForeColor = RGB(36, 84, 155)
609:             WITH .Text1
610:                 .FontName    = "Tahoma"

*-- Linhas 618 a 638:
618:             ENDWITH
619:         ENDWITH
620: 
621:         *-- Coluna 5: Quantidade lida
622:         WITH loc_oGrid.Column5
623:             .ControlSource     = "cursor_4c_Dados.QtdeLido"
624:             .Width             = 75
625:             .FontName          = "Tahoma"
626:             .FontSize          = 8
627:             .Movable           = .F.
628:             .Resizable         = .F.
629:             .ReadOnly          = .T.
630:             .Visible           = .T.
631:             .DynamicForeColor  = loc_cDynForeColor
632:             .Header1.Caption   = "Qtde."
633:             .Header1.Alignment = 2
634:             .Header1.FontName  = "Tahoma"
635:             .Header1.FontSize  = 8
636:             .Header1.ForeColor = RGB(36, 84, 155)
637:             WITH .Text1
638:                 .FontName    = "Tahoma"

*-- Linhas 664 a 1212:
664:     * nao desenha o icone quando Themes = .F. e Enabled = .F. (padrao do
665:     * projeto para botao com caption e imagem).
666:     *==========================================================================
667:     PROTECTED PROCEDURE ConfigurarBotoesAcao()
668:         *-- Ok: confirma a conferencia das etiquetas
669:         THIS.AddObject("cmd_4c_Ok", "CommandButton")
670:         WITH THIS.cmd_4c_Ok
671:             .Top             = 3
672:             .Left            = 538
673:             .Width           = 80
674:             .Height          = 100
675:             .Caption         = "Ok"
676:             .FontName        = "Comic Sans MS"
677:             .FontSize        = 8
678:             .FontBold        = .T.
679:             .FontItalic      = .T.
680:             .WordWrap        = .T.
681:             .MousePointer    = 15
682:             .ForeColor       = RGB(90, 90, 90)
683:             .BackColor       = RGB(255, 255, 255)
684:             .Themes          = .T.
685:             .TabIndex        = 7
686:             .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
687:             .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
688:             .Visible         = .T.
689:         ENDWITH
690: 
691:         *-- Encerrar: fecha a tela (Sair no legado, com Cancel = .T. para ESC)
692:         THIS.AddObject("cmd_4c_Encerrar", "CommandButton")
693:         WITH THIS.cmd_4c_Encerrar
694:             .Top             = 3
695:             .Left            = 613
696:             .Width           = 75
697:             .Height          = 75
698:             .Caption         = "Encerrar"
699:             .Cancel          = .T.
700:             .FontName        = "Comic Sans MS"
701:             .FontSize        = 8
702:             .FontBold        = .T.
703:             .FontItalic      = .T.
704:             .WordWrap        = .T.
705:             .MousePointer    = 15
706:             .ForeColor       = RGB(90, 90, 90)
707:             .BackColor       = RGB(255, 255, 255)
708:             .Themes          = .T.
709:             .TabIndex        = 8
710:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
711:             .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
712:             .Visible         = .T.
713:         ENDWITH
714: 
715:         BINDEVENT(THIS.cmd_4c_Ok,       "Click", THIS, "BtnOkClick")
716:         BINDEVENT(THIS.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
717:     ENDPROC
718: 
719:     *==========================================================================
720:     * CarregarDados
721:     * Transcricao de SIGIDVFN.CarregaBars: le as etiquetas da operacao
722:     * informada em cursor_4c_Enc e popula a grade.
723:     *
724:     * A chave de SigOpEtq eh POSICIONAL (CLAUDE.md regra #42):
725:     *   empdopnums char(29) = emps char(3) + dopes char(20) + Str(numes, 6)
726:     * PADR explicito em cada parte - ALLTRIM encurtaria a chave, o SELECT
727:     * devolveria ZERO linhas sem erro nenhum e a grade ficaria sempre vazia.
728:     *
729:     * ZAP (e nao USE IN + CREATE CURSOR) preserva a estrutura do cursor e,
730:     * com ela, RecordSource / ControlSource / DynamicForeColor da grade. Nao
731:     * precisa de guarda de SAFETY porque FormBase.Init() ja executa
732:     * SET SAFETY OFF dentro da datasession privada deste form.
733:     *==========================================================================
734:     PROCEDURE CarregarDados()
735:         LOCAL loc_lSucesso, loc_cChave, loc_nQtEti, loc_oErro
736:         loc_lSucesso = .F.
737: 
738:         TRY
739:             SELECT cursor_4c_Dados
740:             ZAP
741: 
742:             SELECT cursor_4c_Enc
743:             GO TOP
744: 
745:             loc_cChave = PADR(go_4c_Sistema.cCodEmpresa, 3) + ;
746:                          PADR(cursor_4c_Enc.Dopps, 20) + ;
747:                          STR(cursor_4c_Enc.Numps, 6)
748: 
749:             IF THIS.this_oBusinessObject.BuscarEtiquetas(loc_cChave)
750:                 IF USED("cursor_4c_Etiquetas")
751:                     SELECT cursor_4c_Etiquetas
752:                     SCAN
753:                         loc_nQtEti = TratarNulo(cursor_4c_Etiquetas.qtds, 0)
754: 
755:                         IF loc_nQtEti <> 0
756:                             INSERT INTO cursor_4c_Dados ;
757:                                 (CodBarra, CPros, Dopes, Numes, Qtde, Nops, ;
758:                                  QtdeLido, GrupoOs, ContaOs) ;
759:                                 VALUES ( ;
760:                                  TratarNulo(cursor_4c_Etiquetas.cbars,  0), ;
761:                                  TratarNulo(cursor_4c_Etiquetas.cpros,  ""), ;
762:                                  TratarNulo(cursor_4c_Etiquetas.dopeos, ""), ;
763:                                  TratarNulo(cursor_4c_Etiquetas.numeos, 0), ;
764:                                  loc_nQtEti, ;
765:                                  TratarNulo(cursor_4c_Etiquetas.nops,   0), ;
766:                                  loc_nQtEti, ;
767:                                  TratarNulo(cursor_4c_Etiquetas.grupos, ""), ;
768:                                  TratarNulo(cursor_4c_Etiquetas.contas, ""))
769: 
770:                             *-- INSERT INTO troca a area de trabalho corrente:
771:                             *-- voltar ao cursor de origem para o SCAN seguir
772:                             SELECT cursor_4c_Etiquetas
773:                         ENDIF
774:                     ENDSCAN
775:                 ENDIF
776: 
777:                 loc_lSucesso = .T.
778:             ENDIF
779: 
780:             THIS.AtualizarGrade()
781: 
782:             SELECT cursor_4c_Dados
783:             IF EOF()
784:                 MsgAviso("Nenhuma Etiqueta Selecionada Nesta Opera" + ;
785:                          CHR(231) + CHR(227) + "o!!!", ;
786:                          "Aten" + CHR(231) + CHR(227) + "o")
787:             ELSE
788:                 THIS.cmd_4c_Ok.Enabled = .T.
789:             ENDIF
790: 
791:         CATCH TO loc_oErro
792:             loc_lSucesso = .F.
793:             MsgErro(loc_oErro.Message + CHR(13) + ;
794:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
795:                     "Procedure: " + loc_oErro.Procedure, ;
796:                     "Erro em FormSigIdVfn.CarregarDados")
797:         ENDTRY
798: 
799:         RETURN loc_lSucesso
800:     ENDPROC
801: 
802:     *==========================================================================
803:     * AtualizarGrade
804:     * Funil unico de repintura (legado: Select TmpBaixa / Go Top /
805:     * ThisForm.Grade.Refresh em Get_Leitura.LostFocus).
806:     *
807:     * Grade ligada a cursor nao passa a exibir sozinha as linhas inseridas
808:     * depois: sem GO TOP + Refresh ela fica visualmente VAZIA com o cursor
809:     * cheio (CLAUDE.md regra #21).
810:     *==========================================================================
811:     PROCEDURE AtualizarGrade()
812:         IF USED("cursor_4c_Dados")
813:             GO TOP IN cursor_4c_Dados
814:         ENDIF
815: 
816:         IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
817:             THIS.grd_4c_Dados.Refresh()
818:         ENDIF
819:     ENDPROC
820: 
821:     *==========================================================================
822:     * ValidarLeitura
823:     * Legado: Get_Leitura.Valid + Get_Leitura.LostFocus (combinados num unico
824:     * handler de LostFocus - CLAUDE.md regra #47).
825:     *
826:     *   _Oper = Left(Alltrim(This.Value), 2)
827:     *   Set Order To NDopps / Seek(_Chave) / Etiqs <> 1 -> "Operacao Invalida"
828:     *   _Numes = Val(Right(Alltrim(This.Value), 10))
829:     *   Zap + Append Blank em TmpEnc com Dopps/Numps, chama CarregaBars()
830:     *
831:     * cursor_4c_Opd.Ndopps eh numeric(3,0) (CLAUDE.md regra #42/schema.sql) -
832:     * VAL(loc_cOper) converte o prefixo de 2 digitos antes do SEEK.
833:     *==========================================================================
834:     PROCEDURE ValidarLeitura()
835:         LOCAL loc_cValor, loc_cOper, loc_nNumes, loc_lValido, loc_oErro
836: 
837:         IF THIS.this_lEmValidacaoLeitura
838:             RETURN
839:         ENDIF
840:         THIS.this_lEmValidacaoLeitura = .T.
841: 
842:         TRY
843:             loc_cValor = ALLTRIM(THIS.txt_4c_Leitura.Value)
844: 
845:             IF !EMPTY(loc_cValor)
846:                 loc_lValido = .F.
847:                 loc_nNumes  = 0
848: 
849:                 IF LEN(loc_cValor) = 12
850:                     loc_cOper = LEFT(loc_cValor, 2)
851: 
852:                     IF ISDIGIT(LEFT(loc_cOper, 1)) AND ISDIGIT(RIGHT(loc_cOper, 1)) ;
853:                             AND USED("cursor_4c_Opd")
854:                         IF SEEK(VAL(loc_cOper), "cursor_4c_Opd", "c4cOpdNds") ;
855:                                 AND cursor_4c_Opd.Etiqs = 1
856:                             loc_nNumes = VAL(RIGHT(loc_cValor, 10))
857:                             loc_lValido = .T.
858:                         ENDIF
859:                     ENDIF
860:                 ENDIF
861: 
862:                 IF !loc_lValido
863:                     MsgAviso("Opera" + CHR(231) + CHR(227) + "o Inv" + ;
864:                              CHR(225) + "lida!!!", "")
865:                 ELSE
866:                     IF loc_nNumes <> 0
867:                         SELECT cursor_4c_Enc
868:                         ZAP
869:                         APPEND BLANK
870:                         REPLACE Dopps WITH cursor_4c_Opd.Dopps, ;
871:                                 Numps WITH loc_nNumes IN cursor_4c_Enc
872: 
873:                         THIS.CarregarLista()
874:                     ENDIF
875:                 ENDIF
876:             ENDIF
877: 
878:         CATCH TO loc_oErro
879:             MsgErro(loc_oErro.Message + CHR(13) + ;
880:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
881:                     "Procedure: " + loc_oErro.Procedure, ;
882:                     "Erro em FormSigIdVfn.ValidarLeitura")
883:         ENDTRY
884: 
885:         THIS.this_lEmValidacaoLeitura = .F.
886:         THIS.AtualizarHabilitacaoCampos()
887:     ENDPROC
888: 
889:     *==========================================================================
890:     * ValidarCdGrEstoque / ValidarDsGrEstoque  (Grupo de Estoque - SigCdGcr)
891:     * Legado: Get_Cd_GrEstoque.Valid / Get_Ds_GrEstoque.Valid
892:     *   If !Empty(This.Value)
893:     *       fAcessoContab(Usuar,'C'|'D',This.Value,Get_Cd_GrEstoque,Get_Ds_GrEstoque)
894:     *   Else
895:     *       <limpa o campo irmao> / Refresh
896:     *   EndIf
897:     *   Return(.T.)
898:     *
899:     * No legado fAcessoContab recebia os DOIS TextBox e fazia o lookup inteiro.
900:     * Nesse modo ele roda SEEK com SET NEAR ON e grava no campo o registro
901:     * MAIS PROXIMO mesmo que o usuario nao escolha nada - o que CLAUDE.md
902:     * proibe para lookup de UX. Aqui ele eh chamado SEM os TextBox, que eh o
903:     * modo de CHECAGEM (sem UI, sem auto-preenchimento, devolve so .T./.F.) e
904:     * preserva a restricao de acesso do usuario ao grupo; o lookup em si segue
905:     * o padrao canonico (AbrirBusca* -> AbrirLookupCanonico/FormBuscaAuxiliar).
906:     *
907:     * Ligados em "LostFocus" (regra #47 - em KeyPress o picker abriria a cada
908:     * tecla) com guarda de reentrancia (regra #37): o picker eh MODAL, tira e
909:     * devolve o foco e redispararia o proprio LostFocus. O corpo fica em
910:     * <Nome>Exec() e o wrapper fino libera a flag, para que RETURN antecipado
911:     * no corpo nao deixe a flag presa e mate o lookup.
912:     *==========================================================================
913:     PROCEDURE ValidarCdGrEstoque()
914:         IF THIS.this_lEmLookupCdGrEstoque
915:             RETURN
916:         ENDIF
917:         THIS.this_lEmLookupCdGrEstoque = .T.
918:         THIS.ValidarCdGrEstoqueExec()
919:         THIS.this_lEmLookupCdGrEstoque = .F.
920:         THIS.AtualizarHabilitacaoCampos()
921:     ENDPROC
922: 
923:     PROCEDURE ValidarCdGrEstoqueExec()
924:         LOCAL loc_cDigitado, loc_lSegue
925: 
926:         loc_cDigitado = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
927:         loc_lSegue    = .T.
928: 
929:         *-- Legado: codigo em branco limpa a descricao e nada mais
930:         IF EMPTY(loc_cDigitado)
931:             THIS.txt_4c_Ds_GrEstoque.Value = ""
932:             THIS.txt_4c_Ds_GrEstoque.Refresh()
933:             loc_lSegue = .F.
934:         ENDIF
935: 
936:         IF loc_lSegue AND !THIS.ConexaoDisponivel()
937:             loc_lSegue = .F.
938:         ENDIF
939: 
940:         IF loc_lSegue
941:             *-- Match EXATO: achou e o usuario tem acesso -> preenche os dois
942:             IF THIS.BuscarExato("SigCdGcr", "codigos", "descrs", "codigos", ;
943:                                 loc_cDigitado, "") ;
944:                AND THIS.TemAcessoGrupo(THIS.this_cLkpCod)
945:                 THIS.txt_4c_Cd_GrEstoque.Value = THIS.this_cLkpCod
946:                 THIS.txt_4c_Cd_GrEstoque.Refresh()
947:                 THIS.txt_4c_Ds_GrEstoque.Value = THIS.this_cLkpDesc
948:                 THIS.txt_4c_Ds_GrEstoque.Refresh()
949:             ELSE
950:                 *-- Nao achou (ou esta fora do universo acessivel): abre o
951:                 *-- picker com o que foi digitado como prefixo. NUNCA apagar o
952:                 *-- codigo digitado nem avisar "nao encontrado" (regra #50).
953:                 THIS.AbrirBuscaGrEstoque(loc_cDigitado)
954:             ENDIF
955:         ENDIF
956:     ENDPROC
957: 
958:     PROCEDURE ValidarDsGrEstoque()
959:         IF THIS.this_lEmLookupDsGrEstoque
960:             RETURN
961:         ENDIF
962:         THIS.this_lEmLookupDsGrEstoque = .T.
963:         THIS.ValidarDsGrEstoqueExec()
964:         THIS.this_lEmLookupDsGrEstoque = .F.
965:         THIS.AtualizarHabilitacaoCampos()
966:     ENDPROC
967: 
968:     PROCEDURE ValidarDsGrEstoqueExec()
969:         LOCAL loc_cDigitado, loc_lSegue
970: 
971:         loc_cDigitado = ALLTRIM(THIS.txt_4c_Ds_GrEstoque.Value)
972:         loc_lSegue    = .T.
973: 
974:         *-- Legado: descricao em branco limpa o codigo e nada mais
975:         IF EMPTY(loc_cDigitado)
976:             THIS.txt_4c_Cd_GrEstoque.Value = ""
977:             THIS.txt_4c_Cd_GrEstoque.Refresh()
978:             loc_lSegue = .F.
979:         ENDIF
980: 
981:         IF loc_lSegue AND !THIS.ConexaoDisponivel()
982:             loc_lSegue = .F.
983:         ENDIF
984: 
985:         IF loc_lSegue
986:             IF THIS.BuscarExato("SigCdGcr", "codigos", "descrs", "descrs", ;
987:                                 loc_cDigitado, "") ;
988:                AND THIS.TemAcessoGrupo(THIS.this_cLkpCod)
989:                 THIS.txt_4c_Cd_GrEstoque.Value = THIS.this_cLkpCod
990:                 THIS.txt_4c_Cd_GrEstoque.Refresh()
991:                 THIS.txt_4c_Ds_GrEstoque.Value = THIS.this_cLkpDesc
992:                 THIS.txt_4c_Ds_GrEstoque.Refresh()
993:             ELSE
994:                 THIS.AbrirBuscaGrEstoque(loc_cDigitado)
995:             ENDIF
996:         ENDIF
997:     ENDPROC
998: 
999:     *==========================================================================
1000:     * AbrirBuscaGrEstoque - picker do Grupo de Estoque (SigCdGcr)
1001:     * Padrao canonico: AbrirLookupCanonico (FormBase) encapsula a Pattern A do
1002:     * FormBuscaAuxiliar - LIKE 'prefixo%' em codigo OU descricao, fallback
1003:     * SHOW-ALL quando o prefixo nao casa, e grava codigo+descricao nos dois
1004:     * TextBox somente quando o usuario SELECIONA (regra #37).
1005:     *
1006:     * O picker canonico lista SigCdGcr inteira, enquanto o legado listava so o
1007:     * universo que o usuario acessa; por isso a selecao passa pelo mesmo
1008:     * fAcessoContab (modo checagem) antes de ficar no campo - sem esse gate a
1009:     * migracao ALARGARIA a permissao em relacao ao legado.
1010:     *==========================================================================
1011:     PROCEDURE AbrirBuscaGrEstoque(par_cFiltro)
1012:         LOCAL loc_cFiltro, loc_cSelecionado
1013: 
1014:         loc_cFiltro = IIF(VARTYPE(par_cFiltro) = "C", ALLTRIM(par_cFiltro), "")
1015: 
1016:         IF THIS.AbrirLookupCanonico("SigCdGcr", "codigos", "descrs", ;
1017:                 "Grupo de Estoque", loc_cFiltro, ;
1018:                 THIS.txt_4c_Cd_GrEstoque, THIS.txt_4c_Ds_GrEstoque)
1019: 
1020:             loc_cSelecionado = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
1021: 
1022:             IF !THIS.TemAcessoGrupo(loc_cSelecionado)
1023:                 MsgAviso("Acesso Negado !!", "")
1024:                 THIS.txt_4c_Cd_GrEstoque.Value = ""
1025:                 THIS.txt_4c_Cd_GrEstoque.Refresh()
1026:                 THIS.txt_4c_Ds_GrEstoque.Value = ""
1027:                 THIS.txt_4c_Ds_GrEstoque.Refresh()
1028:             ENDIF
1029:         ENDIF
1030:     ENDPROC
1031: 
1032:     *==========================================================================
1033:     * ValidarCdEstoque / ValidarDsEstoque  (Conta de Estoque - SigCdCli)
1034:     * Legado: Get_Cd_Estoque.Valid / Get_Ds_Estoque.Valid
1035:     *   Grupo = ThisForm.Get_Cd_GrEstoque.Value
1036:     *   If !Empty(This.Value)
1037:     *       If !fAcessoContas(Usuar,Grupo,'C'|'D',This.Value,Get_Cd_Estoque,Get_Ds_Estoque)
1038:     *           MessageBox('Acesso Negado !!',48,'')
1039:     *           This.Value = '' / Refresh
1040:     *           <limpa o campo irmao> / Refresh
1041:     *           Return 0
1042:     *       EndIf
1043:     *   Else
1044:     *       <limpa o campo irmao> / Refresh
1045:     *       Return(.T.)
1046:     *   EndIf
1047:     *
1048:     * O "Acesso Negado !!" (com a limpeza dos dois campos) eh literal do
1049:     * legado e vale para conta EXISTENTE sem permissao - NAO para conta
1050:     * inexistente, caso em que o legado abria o browse. Mesma divisao aqui:
1051:     * existe sem acesso -> aviso; nao existe -> picker.
1052:     *==========================================================================
1053:     PROCEDURE ValidarCdEstoque()
1054:         IF THIS.this_lEmLookupCdEstoque
1055:             RETURN
1056:         ENDIF
1057:         THIS.this_lEmLookupCdEstoque = .T.
1058:         THIS.ValidarCdEstoqueExec()
1059:         THIS.this_lEmLookupCdEstoque = .F.
1060:         THIS.AtualizarHabilitacaoCampos()
1061:     ENDPROC
1062: 
1063:     PROCEDURE ValidarCdEstoqueExec()
1064:         LOCAL loc_cDigitado, loc_cGrupo, loc_lSegue
1065: 
1066:         loc_cDigitado = ALLTRIM(THIS.txt_4c_Cd_Estoque.Value)
1067:         loc_cGrupo    = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
1068:         loc_lSegue    = .T.
1069: 
1070:         *-- Legado: codigo em branco limpa a descricao e nada mais
1071:         IF EMPTY(loc_cDigitado)
1072:             THIS.txt_4c_Ds_Estoque.Value = ""
1073:             THIS.txt_4c_Ds_Estoque.Refresh()
1074:             loc_lSegue = .F.
1075:         ENDIF
1076: 
1077:         IF loc_lSegue AND !THIS.ConexaoDisponivel()
1078:             loc_lSegue = .F.
1079:         ENDIF
1080: 
1081:         IF loc_lSegue
1082:             IF THIS.BuscarExato("SigCdCli", "iclis", "rclis", "iclis", ;
1083:                                 loc_cDigitado, THIS.FiltroGrupoConta(loc_cGrupo))
1084:                 IF THIS.TemAcessoConta(loc_cGrupo, THIS.this_cLkpCod)
1085:                     THIS.txt_4c_Cd_Estoque.Value = THIS.this_cLkpCod
1086:                     THIS.txt_4c_Cd_Estoque.Refresh()
1087:                     THIS.txt_4c_Ds_Estoque.Value = THIS.this_cLkpDesc
1088:                     THIS.txt_4c_Ds_Estoque.Refresh()
1089:                 ELSE
1090:                     *-- Conta existe mas o usuario nao a acessa (legado literal)
1091:                     MsgAviso("Acesso Negado !!", "")
1092:                     THIS.txt_4c_Cd_Estoque.Value = ""
1093:                     THIS.txt_4c_Cd_Estoque.Refresh()
1094:                     THIS.txt_4c_Ds_Estoque.Value = ""
1095:                     THIS.txt_4c_Ds_Estoque.Refresh()
1096:                 ENDIF
1097:             ELSE
1098:                 THIS.AbrirBuscaEstoque(loc_cDigitado)
1099:             ENDIF
1100:         ENDIF
1101:     ENDPROC
1102: 
1103:     PROCEDURE ValidarDsEstoque()
1104:         IF THIS.this_lEmLookupDsEstoque
1105:             RETURN
1106:         ENDIF
1107:         THIS.this_lEmLookupDsEstoque = .T.
1108:         THIS.ValidarDsEstoqueExec()
1109:         THIS.this_lEmLookupDsEstoque = .F.
1110:         THIS.AtualizarHabilitacaoCampos()
1111:     ENDPROC
1112: 
1113:     PROCEDURE ValidarDsEstoqueExec()
1114:         LOCAL loc_cDigitado, loc_cGrupo, loc_lSegue
1115: 
1116:         loc_cDigitado = ALLTRIM(THIS.txt_4c_Ds_Estoque.Value)
1117:         loc_cGrupo    = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
1118:         loc_lSegue    = .T.
1119: 
1120:         *-- Legado: descricao em branco limpa o codigo e nada mais
1121:         IF EMPTY(loc_cDigitado)
1122:             THIS.txt_4c_Cd_Estoque.Value = ""
1123:             THIS.txt_4c_Cd_Estoque.Refresh()
1124:             loc_lSegue = .F.
1125:         ENDIF
1126: 
1127:         IF loc_lSegue AND !THIS.ConexaoDisponivel()
1128:             loc_lSegue = .F.
1129:         ENDIF
1130: 
1131:         IF loc_lSegue
1132:             IF THIS.BuscarExato("SigCdCli", "iclis", "rclis", "rclis", ;
1133:                                 loc_cDigitado, THIS.FiltroGrupoConta(loc_cGrupo))
1134:                 IF THIS.TemAcessoConta(loc_cGrupo, THIS.this_cLkpCod)
1135:                     THIS.txt_4c_Cd_Estoque.Value = THIS.this_cLkpCod
1136:                     THIS.txt_4c_Cd_Estoque.Refresh()
1137:                     THIS.txt_4c_Ds_Estoque.Value = THIS.this_cLkpDesc
1138:                     THIS.txt_4c_Ds_Estoque.Refresh()
1139:                 ELSE
1140:                     MsgAviso("Acesso Negado !!", "")
1141:                     THIS.txt_4c_Cd_Estoque.Value = ""
1142:                     THIS.txt_4c_Cd_Estoque.Refresh()
1143:                     THIS.txt_4c_Ds_Estoque.Value = ""
1144:                     THIS.txt_4c_Ds_Estoque.Refresh()
1145:                 ENDIF
1146:             ELSE
1147:                 THIS.AbrirBuscaEstoque(loc_cDigitado)
1148:             ENDIF
1149:         ENDIF
1150:     ENDPROC
1151: 
1152:     *==========================================================================
1153:     * AbrirBuscaEstoque - picker da Conta de Estoque (SigCdCli)
1154:     * O legado restringia o browse ao Grupo informado (pGrp de fAcessoContas);
1155:     * o filtro extra reproduz isso, e a selecao passa pelo mesmo
1156:     * fAcessoContas (modo checagem) antes de ficar no campo.
1157:     *==========================================================================
1158:     PROCEDURE AbrirBuscaEstoque(par_cFiltro)
1159:         LOCAL loc_cFiltro, loc_cGrupo, loc_cSelecionado
1160: 
1161:         loc_cFiltro = IIF(VARTYPE(par_cFiltro) = "C", ALLTRIM(par_cFiltro), "")
1162:         loc_cGrupo  = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
1163: 
1164:         IF THIS.AbrirLookupCanonico("SigCdCli", "iclis", "rclis", ;
1165:                 "Conta de Estoque", loc_cFiltro, ;
1166:                 THIS.txt_4c_Cd_Estoque, THIS.txt_4c_Ds_Estoque, ;
1167:                 THIS.FiltroGrupoConta(loc_cGrupo))
1168: 
1169:             loc_cSelecionado = ALLTRIM(THIS.txt_4c_Cd_Estoque.Value)
1170: 
1171:             IF !THIS.TemAcessoConta(loc_cGrupo, loc_cSelecionado)
1172:                 MsgAviso("Acesso Negado !!", "")
1173:                 THIS.txt_4c_Cd_Estoque.Value = ""
1174:                 THIS.txt_4c_Cd_Estoque.Refresh()
1175:                 THIS.txt_4c_Ds_Estoque.Value = ""
1176:                 THIS.txt_4c_Ds_Estoque.Refresh()
1177:             ENDIF
1178:         ENDIF
1179:     ENDPROC
1180: 
1181:     *==========================================================================
1182:     * FiltroGrupoConta - WHERE extra das consultas em SigCdCli
1183:     * O legado passava o Grupo (Get_Cd_GrEstoque.Value) para fAcessoContas, que
1184:     * usava esse valor para restringir as contas. Grupo em branco = sem
1185:     * restricao, igual ao legado (pGrp vazio).
1186:     *==========================================================================
1187:     PROTECTED FUNCTION FiltroGrupoConta(par_cGrupo)
1188:         LOCAL loc_cFiltro
1189:         loc_cFiltro = ""
1190: 
1191:         IF VARTYPE(par_cGrupo) = "C" AND !EMPTY(ALLTRIM(par_cGrupo))
1192:             loc_cFiltro = "grupos = " + EscaparSQL(ALLTRIM(par_cGrupo))
1193:         ENDIF
1194: 
1195:         RETURN loc_cFiltro
1196:     ENDFUNC
1197: 
1198:     *==========================================================================
1199:     * BuscarExato - match EXATO de codigo/descricao na tabela de lookup
1200:     * Devolve .T. e deixa o par encontrado em this_cLkpCod / this_cLkpDesc.
1201:     * Cursor proprio (cursor_4c_LkpExato) para nao tocar nos cursores da grade.
1202:     *==========================================================================
1203:     PROTECTED FUNCTION BuscarExato(par_cTabela, par_cCampoCod, par_cCampoDesc, ;
1204:                                    par_cCampoBusca, par_cValor, par_cFiltroExtra)
1205:         LOCAL loc_cSQL, loc_nResultado, loc_lAchou, loc_oErro
1206: 
1207:         loc_lAchou         = .F.
1208:         THIS.this_cLkpCod  = ""
1209:         THIS.this_cLkpDesc = ""
1210: 
1211:         TRY
1212:             IF USED("cursor_4c_LkpExato")

*-- Linhas 1242 a 1499:
1242:         CATCH TO loc_oErro
1243:             MsgErro(loc_oErro.Message + CHR(13) + ;
1244:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1245:                     "Procedure: " + loc_oErro.Procedure, ;
1246:                     "Erro em FormSigIdVfn.BuscarExato")
1247:             IF USED("cursor_4c_LkpExato")
1248:                 USE IN SELECT("cursor_4c_LkpExato")
1249:             ENDIF
1250:         ENDTRY
1251: 
1252:         RETURN loc_lAchou
1253:     ENDFUNC
1254: 
1255:     *==========================================================================
1256:     * TemAcessoGrupo / TemAcessoConta - checagem de permissao do legado
1257:     * fAcessoContab / fAcessoContas chamadas SEM os TextBox: nesse modo nao ha
1258:     * UI nem auto-preenchimento, apenas o cruzamento SigSyAgc/SigCdAcG/SigCdAcc
1259:     * que decide o que o usuario enxerga. Falha ao avaliar a permissao NEGA o
1260:     * acesso (nunca libera em silencio) e o erro eh exibido (regra #9).
1261:     *==========================================================================
1262:     PROTECTED FUNCTION TemAcessoGrupo(par_cGrupo)
1263:         LOCAL loc_lTem, loc_cUsuario, loc_oErro
1264:         loc_lTem = .F.
1265: 
1266:         IF VARTYPE(par_cGrupo) = "C" AND !EMPTY(ALLTRIM(par_cGrupo))
1267:             loc_cUsuario = THIS.UsuarioCorrente()
1268:             TRY
1269:                 loc_lTem = fAcessoContab(loc_cUsuario, "C", ALLTRIM(par_cGrupo))
1270:             CATCH TO loc_oErro
1271:                 MsgErro(loc_oErro.Message + CHR(13) + ;
1272:                         "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1273:                         "Procedure: " + loc_oErro.Procedure, ;
1274:                         "Erro em FormSigIdVfn.TemAcessoGrupo")
1275:                 loc_lTem = .F.
1276:             ENDTRY
1277:         ENDIF
1278: 
1279:         RETURN loc_lTem
1280:     ENDFUNC
1281: 
1282:     PROTECTED FUNCTION TemAcessoConta(par_cGrupo, par_cConta)
1283:         LOCAL loc_lTem, loc_cUsuario, loc_cGrupo, loc_oErro
1284:         loc_lTem   = .F.
1285:         loc_cGrupo = IIF(VARTYPE(par_cGrupo) = "C", ALLTRIM(par_cGrupo), "")
1286: 
1287:         IF VARTYPE(par_cConta) = "C" AND !EMPTY(ALLTRIM(par_cConta))
1288:             loc_cUsuario = THIS.UsuarioCorrente()
1289:             TRY
1290:                 loc_lTem = fAcessoContas(loc_cUsuario, loc_cGrupo, "C", ;
1291:                                          ALLTRIM(par_cConta))
1292:             CATCH TO loc_oErro
1293:                 MsgErro(loc_oErro.Message + CHR(13) + ;
1294:                         "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1295:                         "Procedure: " + loc_oErro.Procedure, ;
1296:                         "Erro em FormSigIdVfn.TemAcessoConta")
1297:                 loc_lTem = .F.
1298:             ENDTRY
1299:         ENDIF
1300: 
1301:         RETURN loc_lTem
1302:     ENDFUNC
1303: 
1304:     *==========================================================================
1305:     * UsuarioCorrente - usuario logado para as funcoes fAcesso*
1306:     * Usuar eh a PUBLIC do legado Fortyus declarada em start\config.prg;
1307:     * gc_4c_UsuarioLogado eh a variavel da nova arquitetura (mesmo valor).
1308:     *==========================================================================
1309:     PROTECTED FUNCTION UsuarioCorrente()
1310:         LOCAL loc_cUsuario
1311:         loc_cUsuario = ""
1312: 
1313:         IF TYPE("Usuar") = "C"
1314:             loc_cUsuario = ALLTRIM(Usuar)
1315:         ENDIF
1316: 
1317:         IF EMPTY(loc_cUsuario) AND TYPE("gc_4c_UsuarioLogado") = "C"
1318:             loc_cUsuario = ALLTRIM(gc_4c_UsuarioLogado)
1319:         ENDIF
1320: 
1321:         RETURN loc_cUsuario
1322:     ENDFUNC
1323: 
1324:     *==========================================================================
1325:     * ConexaoDisponivel - handle de conexao valido?
1326:     * Sem conexao nao ha lookup possivel; o form segue aberto (modo teste e
1327:     * ValidarUIFidelity rodam com gnConnHandle = -1).
1328:     *==========================================================================
1329:     PROTECTED FUNCTION ConexaoDisponivel()
1330:         RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
1331:     ENDFUNC
1332: 
1333:     *==========================================================================
1334:     * AtualizarHabilitacaoCampos
1335:     * Nome usado pelos pontos que disparam a reavaliacao dos When() do legado
1336:     * (os tres gatilhos: Leitura, Cd_GrEstoque e Cd_Estoque). A regra em si
1337:     * vive em HabilitarCampos, que eh o dono unico dela.
1338:     *==========================================================================
1339:     PROTECTED PROCEDURE AtualizarHabilitacaoCampos()
1340:         THIS.HabilitarCampos()
1341:     ENDPROC
1342: 
1343:     *==========================================================================
1344:     * BtnEncerrarClick
1345:     * Legado: SIGIDVFN.Sair.Click -> ThisForm.Release
1346:     * PUBLIC (sem PROTECTED) porque eh alvo de BINDEVENT, que falha em
1347:     * silencio com metodo protegido (CLAUDE.md regra #3).
1348:     *==========================================================================
1349:     PROCEDURE BtnEncerrarClick()
1350:         THIS.Release()
1351:     ENDPROC
1352: 
1353:     *==========================================================================
1354:     * BtnOkClick
1355:     * Legado: SIGIDVFN.Ok.Click - confirma a Conferencia de Encerramento.
1356:     *
1357:     * PUBLIC (sem PROTECTED) porque eh alvo de BINDEVENT, que falha em
1358:     * silencio com metodo protegido (CLAUDE.md regra #3).
1359:     *
1360:     * Wrapper fino + <Nome>Exec() com a guarda de reentrancia liberada AQUI:
1361:     * o corpo tem varias saidas antecipadas e, se ele liberasse a flag, uma
1362:     * delas poderia deixa-la presa e o botao morreria pelo resto da vida do
1363:     * form (regra #37).
1364:     *==========================================================================
1365:     PROCEDURE BtnOkClick()
1366:         IF THIS.this_lEmGravacao
1367:             RETURN
1368:         ENDIF
1369:         THIS.this_lEmGravacao = .T.
1370:         THIS.BtnOkClickExec()
1371:         THIS.this_lEmGravacao = .F.
1372:     ENDPROC
1373: 
1374:     *==========================================================================
1375:     * BtnOkClickExec - corpo do Ok.Click legado, na ordem do legado:
1376:     *
1377:     *   1) Grupo / conta de Estoque em branco -> aviso + SetFocus + aborta
1378:     *   2) MessageBox('Confirma a Conferencia das Etiquetas?', 4+32+256) = 7
1379:     *      -> SetFocus(Get_Leitura) + aborta
1380:     *   3) lcEDN  = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10)
1381:     *      lcNota = Transform(TmpEnc.Numps, "@L 999999")
1382:     *      Select GrupoDs, ContaDs From SigCdNec Where EmpDnPs = lcEDN
1383:     *   4) Scan em TmpBaixa validando cada etiqueta e marcando o destino
1384:     *   5) Falhou -> Zap TmpBaixa, limpa Get_Leitura, SetFocus, aborta
1385:     *   6) Gravacao (SigMvCab/SigMvItn/SigMvHst + Update SigOpEtq) e Release
1386:     *
1387:     * NENHUM RETURN dentro do TRY (CLAUDE.md regra #1): os "Return 0" do
1388:     * legado viram o encadeamento de IF loc_lSegue, e o RETURN unico fica
1389:     * depois do ENDTRY.
1390:     *
1391:     * PASSO 1.5 (acrescimo ao legado, exigido pela regra do projeto "NUNCA
1392:     * reportar sucesso quando nao houve o que gravar" - Erro148): com a grade
1393:     * sem nenhuma linha de QtdeLido <> 0, o legado percorria o Scan sem
1394:     * reprovar nada, montava um xCabec VAZIO, nao gravava NADA e ainda assim
1395:     * fechava a tela - o usuario saia convencido de ter gravado. Aqui a
1396:     * contagem eh feita ANTES da confirmacao, para nao perguntar ao usuario
1397:     * sobre uma gravacao que nao tem conteudo.
1398:     *==========================================================================
1399:     PROCEDURE BtnOkClickExec()
1400:         LOCAL loc_lSegue, loc_cGrupo, loc_cConta, loc_cEmpDnPs, loc_cNota
1401:         LOCAL loc_nLinhas, loc_nRecAnt, loc_oErro
1402: 
1403:         loc_lSegue = .T.
1404:         loc_cGrupo = ""
1405:         loc_cConta = ""
1406: 
1407:         TRY
1408:             *-- 1) Grupo / conta de Estoque obrigatorios
1409:             *-- FormParaBO eh a fonte UNICA do que vai para a gravacao: a
1410:             *-- tela abastece o BO e os passos seguintes leem do BO, para que
1411:             *-- os dois nao possam divergir no meio do fluxo.
1412:             IF !THIS.FormParaBO()
1413:                 loc_lSegue = .F.
1414:             ENDIF
1415: 
1416:             IF loc_lSegue
1417:                 loc_cGrupo = ALLTRIM(THIS.this_oBusinessObject.this_cCdGrEstoque)
1418:                 loc_cConta = ALLTRIM(THIS.this_oBusinessObject.this_cCdEstoque)
1419:             ENDIF
1420: 
1421:             IF loc_lSegue AND (EMPTY(loc_cConta) OR EMPTY(loc_cGrupo))
1422:                 MsgAviso("Grupo / conta de Estoque n" + CHR(227) + "o pode " + ;
1423:                          "estar em branco!!!", ;
1424:                          "Aten" + CHR(231) + CHR(227) + "o")
1425:                 THIS.txt_4c_Cd_GrEstoque.SetFocus()
1426:                 loc_lSegue = .F.
1427:             ENDIF
1428: 
1429:             *-- 1.5) Ha etiqueta conferida para gravar?
1430:             IF loc_lSegue
1431:                 loc_nLinhas = 0
1432: 
1433:                 IF USED("cursor_4c_Dados")
1434:                     SELECT cursor_4c_Dados
1435:                     loc_nRecAnt = RECNO()
1436:                     COUNT FOR QtdeLido <> 0 TO loc_nLinhas
1437: 
1438:                     *-- COUNT deixa o ponteiro em EOF: repor para a grade nao
1439:                     *-- mudar de linha por causa da contagem
1440:                     IF BETWEEN(loc_nRecAnt, 1, RECCOUNT())
1441:                         GO loc_nRecAnt
1442:                     ELSE
1443:                         GO TOP
1444:                     ENDIF
1445:                 ENDIF
1446: 
1447:                 IF loc_nLinhas = 0
1448:                     MsgAviso("Nenhuma Etiqueta conferida para gravar!!!", ;
1449:                              "Aten" + CHR(231) + CHR(227) + "o")
1450:                     THIS.txt_4c_Leitura.SetFocus()
1451:                     loc_lSegue = .F.
1452:                 ENDIF
1453:             ENDIF
1454: 
1455:             *-- 2) Confirmacao do usuario
1456:             *-- MsgConfirma devolve LOGICAL, nunca 6/7 (CLAUDE.md regra #7)
1457:             IF loc_lSegue
1458:                 IF !MsgConfirma("Confirma a Confer" + CHR(234) + "ncia das " + ;
1459:                                 "Etiquetas?", ;
1460:                                 "Confirma" + CHR(231) + CHR(227) + "o")
1461:                     THIS.txt_4c_Leitura.SetFocus()
1462:                     loc_lSegue = .F.
1463:                 ENDIF
1464:             ENDIF
1465: 
1466:             *-- 3) Chave e numero da nota da operacao conferida
1467:             IF loc_lSegue
1468:                 SELECT cursor_4c_Enc
1469:                 GO TOP
1470: 
1471:                 *-- Chave POSICIONAL de SigCdNec (CLAUDE.md regra #42):
1472:                 *--   empdnps char(33) = emps char(3) + dopes char(20) +
1473:                 *--                      Str(numps, 10)
1474:                 *-- 3 + 20 + 10 = 33. PADR explicito em cada parte: com
1475:                 *-- ALLTRIM a chave encurta, o SELECT devolve ZERO linhas sem
1476:                 *-- erro nenhum e TODA etiqueta seria recusada como
1477:                 *-- "ja foi Movimentada".
1478:                 loc_cEmpDnPs = PADR(go_4c_Sistema.cCodEmpresa, 3) + ;
1479:                                PADR(cursor_4c_Enc.Dopps, 20) + ;
1480:                                STR(cursor_4c_Enc.Numps, 10)
1481: 
1482:                 *-- lcNota = Transform(TmpEnc.Numps, "@L 999999") - 6 digitos
1483:                 *-- com zeros a esquerda, que eh a largura de SigMvCab.notas
1484:                 loc_cNota = TRANSFORM(cursor_4c_Enc.Numps, "@L 999999")
1485: 
1486:                 IF !THIS.this_oBusinessObject.BuscarDestinoEncerramento(loc_cEmpDnPs)
1487:                     *-- Falha de SQL: o BO ja exibiu a mensagem
1488:                     loc_lSegue = .F.
1489:                 ENDIF
1490:             ENDIF
1491: 
1492:             *-- 4) e 5) Validacao etiqueta a etiqueta
1493:             IF loc_lSegue
1494:                 IF !THIS.ValidarEtiquetasConferencia(loc_cGrupo, loc_cConta)
1495:                     *-- Legado: Select TmpBaixa / Zap / Get_Leitura.Value = ""
1496:                     *-- / Get_Leitura.SetFocus / Return 0 - a conferencia
1497:                     *-- inteira eh descartada e o operador recomeca lendo a
1498:                     *-- operacao de novo. Esse ramo eh o BtnCancelarClick.
1499:                     THIS.BtnCancelarClick()

*-- Linhas 1528 a 1769:
1528:             loc_lSegue = .F.
1529:             MsgErro(loc_oErro.Message + CHR(13) + ;
1530:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1531:                     "Procedure: " + loc_oErro.Procedure, ;
1532:                     "Erro em FormSigIdVfn.BtnOkClickExec")
1533:         ENDTRY
1534: 
1535:         RETURN loc_lSegue
1536:     ENDPROC
1537: 
1538:     *==========================================================================
1539:     * ValidarEtiquetasConferencia
1540:     * Transcricao do Scan de validacao do Ok.Click legado:
1541:     *
1542:     *   Select TmpBaixa
1543:     *   Scan
1544:     *       If ( GrupoOs + ContaOs = _lcGrupo + _lcConta )
1545:     *           MessageBox('A Etiqueta '+Str(CodBarra)+' ja esta no Estoque
1546:     *                       Informado!!!')  / llRetorno = .f. / Exit
1547:     *       If ( Grupoos + Contaos <> TmpNens.GrupoDs + TmpNens.ContaDs)
1548:     *           MessageBox('A Etiqueta '+Str(CodBarra)+' ja foi
1549:     *                       Movimentada!!!') / llRetorno = .f. / Exit
1550:     *       Replace GrupoDs With _lcGrupo, ContaDs With _lcConta In TmpBaixa
1551:     *   EndScan
1552:     *
1553:     * As DUAS comparacoes sao de chave POSICIONAL (grupo char(10) + conta
1554:     * char(10) = 20): PADR nas partes e o operador == (comparacao exata,
1555:     * imune a SET EXACT). No legado os dois lados ja vinham padronizados em
1556:     * char(10) porque os TextBox eram preenchidos a partir do cursor; aqui os
1557:     * lookups gravam o valor com ALLTRIM, e form com DataSession = 2 nasce com
1558:     * SET EXACT OFF - com "=" cru a comparacao mediria 20 caracteres contra 6
1559:     * e nunca casaria, liberando etiqueta que o legado recusa.
1560:     *
1561:     * O Replace eh o que marca o DESTINO de cada etiqueta, e eh por ele que a
1562:     * gravacao agrupa depois (Select Distinct Grupods, Contads); por isso roda
1563:     * aqui e nao no BO.
1564:     *
1565:     * PUBLIC: chamado por BtnOkClickExec e sem motivo para ser protegido
1566:     * (regra #51 - metodo chamado de fora nunca pode ser PROTECTED em nivel
1567:     * nenhum da heranca).
1568:     *==========================================================================
1569:     FUNCTION ValidarEtiquetasConferencia(par_cGrupo, par_cConta)
1570:         LOCAL loc_lRetorno, loc_cDestino, loc_cPrevisto, loc_cAtual, loc_cBarra
1571: 
1572:         loc_lRetorno = .T.
1573: 
1574:         IF !USED("cursor_4c_Dados")
1575:             RETURN .F.
1576:         ENDIF
1577: 
1578:         *-- Estoque escolhido na tela (destino da conferencia)
1579:         loc_cDestino  = PADR(ALLTRIM(par_cGrupo), 10) + ;
1580:                         PADR(ALLTRIM(par_cConta), 10)
1581: 
1582:         *-- Destino previsto pelo encerramento (SigCdNec, legado TmpNens).
1583:         *-- Cursor vazio deixa as duas properties em branco e TODA etiqueta
1584:         *-- com origem preenchida eh recusada - mesmo comportamento do legado,
1585:         *-- que comparava contra os campos em branco do cursor em EOF.
1586:         loc_cPrevisto = PADR(ALLTRIM(THIS.this_oBusinessObject.this_cGrupoNec), 10) + ;
1587:                         PADR(ALLTRIM(THIS.this_oBusinessObject.this_cContaNec), 10)
1588: 
1589:         SELECT cursor_4c_Dados
1590:         SCAN
1591:             loc_cAtual = PADR(cursor_4c_Dados.GrupoOs, 10) + ;
1592:                          PADR(cursor_4c_Dados.ContaOs, 10)
1593:             loc_cBarra = ALLTRIM(STR(cursor_4c_Dados.CodBarra))
1594: 
1595:             IF loc_cAtual == loc_cDestino
1596:                 MsgAviso("A Etiqueta " + loc_cBarra + " j" + CHR(225) + ;
1597:                          " est" + CHR(225) + " no Estoque Informado!!!", ;
1598:                          "Aten" + CHR(231) + CHR(227) + "o")
1599:                 loc_lRetorno = .F.
1600:                 EXIT
1601:             ENDIF
1602: 
1603:             IF !(loc_cAtual == loc_cPrevisto)
1604:                 MsgAviso("A Etiqueta " + loc_cBarra + " j" + CHR(225) + ;
1605:                          " foi Movimentada!!!", ;
1606:                          "Aten" + CHR(231) + CHR(227) + "o")
1607:                 loc_lRetorno = .F.
1608:                 EXIT
1609:             ENDIF
1610: 
1611:             REPLACE GrupoDs WITH ALLTRIM(par_cGrupo), ;
1612:                     ContaDs WITH ALLTRIM(par_cConta) IN cursor_4c_Dados
1613:         ENDSCAN
1614: 
1615:         GO TOP IN cursor_4c_Dados
1616: 
1617:         RETURN loc_lRetorno
1618:     ENDFUNC
1619: 
1620:     *==========================================================================
1621:     * CarregarLista
1622:     * FUNIL UNICO de carga e repintura da grade de etiquetas.
1623:     *
1624:     * Quem popula de fato eh CarregarDados (transcricao de
1625:     * SIGIDVFN.CarregaBars); CarregarLista eh o ponto por onde TODO caminho da
1626:     * tela passa, e resolve o que CarregarDados sozinho nao trata:
1627:     *
1628:     *   1) cursores ausentes (o form pode ter sido instanciado com a
1629:     *      datasession ja limpa por um Destroy anterior) - CriarCursores();
1630:     *   2) operacao AINDA NAO LIDA (cursor_4c_Enc em branco, que eh o estado
1631:     *      do form recem-aberto e o estado depois do descarte): CarregarDados
1632:     *      montaria a chave posicional com Dopps/Numps vazios, consultaria
1633:     *      SigOpEtq com chave que nao casa nada e exibiria "Nenhuma Etiqueta
1634:     *      Selecionada Nesta Operacao!!!" sem o usuario ter pedido carga
1635:     *      alguma. Aqui esse estado so limpa a grade;
1636:     *   3) repintura garantida nos dois ramos (CLAUDE.md regra #21 - popular o
1637:     *      cursor NAO repinta a grade: sem GO TOP + Refresh ela fica
1638:     *      visualmente vazia com o cursor cheio).
1639:     *
1640:     * Chamado por ValidarLeitura (unico ponto do legado que dispara a carga -
1641:     * Get_Leitura.Valid -> CarregaBars) e por LimparCampos.
1642:     *==========================================================================
1643:     PROCEDURE CarregarLista()
1644:         LOCAL loc_lSucesso, loc_cDopps, loc_nNumps, loc_oErro
1645:         loc_lSucesso = .F.
1646: 
1647:         TRY
1648:             IF !USED("cursor_4c_Enc") OR !USED("cursor_4c_Dados")
1649:                 THIS.CriarCursores()
1650:             ENDIF
1651: 
1652:             SELECT cursor_4c_Enc
1653:             GO TOP
1654:             loc_cDopps = ALLTRIM(cursor_4c_Enc.Dopps)
1655:             loc_nNumps = TratarNulo(cursor_4c_Enc.Numps, 0)
1656: 
1657:             IF EMPTY(loc_cDopps) OR loc_nNumps = 0
1658:                 *-- Sem operacao lida: a grade fica vazia, sem consultar nada
1659:                 SELECT cursor_4c_Dados
1660:                 ZAP
1661:                 loc_lSucesso = .T.
1662:             ELSE
1663:                 loc_lSucesso = THIS.CarregarDados()
1664:             ENDIF
1665: 
1666:             THIS.AtualizarGrade()
1667: 
1668:         CATCH TO loc_oErro
1669:             loc_lSucesso = .F.
1670:             MsgErro(loc_oErro.Message + CHR(13) + ;
1671:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1672:                     "Procedure: " + loc_oErro.Procedure, ;
1673:                     "Erro em FormSigIdVfn.CarregarLista")
1674:         ENDTRY
1675: 
1676:         RETURN loc_lSucesso
1677:     ENDPROC
1678: 
1679:     *==========================================================================
1680:     * FormParaBO
1681:     * Transfere os campos da tela para as propriedades do Business Object.
1682:     *
1683:     * O SCX legado tem exatamente CINCO campos, e todos tem property no BO:
1684:     *
1685:     *   Get_Leitura      -> this_cLeitura       (operacao + numero lidos)
1686:     *   Get_Cd_GrEstoque -> this_cCdGrEstoque   (SigCdGcr.codigos)
1687:     *   Get_Ds_GrEstoque -> this_cDsGrEstoque   (SigCdGcr.descrs)
1688:     *   Get_Cd_Estoque   -> this_cCdEstoque     (SigCdCli.iclis)
1689:     *   Get_Ds_Estoque   -> this_cDsEstoque     (SigCdCli.rclis)
1690:     *
1691:     * Fonte UNICA do grupo/conta usados na gravacao: BtnOkClickExec le os
1692:     * valores DESTE metodo (e nao do TextBox direto), para que a tela e o BO
1693:     * nao possam divergir no meio do fluxo de gravacao.
1694:     *
1695:     * Os cinco TextBox nascem com .Value = "" (Caractere), por isso ALLTRIM eh
1696:     * seguro em todos - nenhum deles eh numerico (CLAUDE.md: ALLTRIM nao
1697:     * aceita numerico).
1698:     *
1699:     * PROTECTED porque FormBase declara PROTECTED PROCEDURE FormParaBO e o
1700:     * VFP9 nao deixa a subclasse ALARGAR o escopo herdado: escrever o metodo
1701:     * sem o modificador nao o tornaria publico - so esconderia o fato de que
1702:     * ele continua protegido.
1703:     *==========================================================================
1704:     PROTECTED FUNCTION FormParaBO()
1705:         LOCAL loc_lSucesso, loc_oBO, loc_oErro
1706:         loc_lSucesso = .F.
1707: 
1708:         TRY
1709:             loc_oBO = THIS.this_oBusinessObject
1710: 
1711:             IF VARTYPE(loc_oBO) != "O"
1712:                 MsgErro("Business Object n" + CHR(227) + "o dispon" + ;
1713:                         CHR(237) + "vel.", ;
1714:                         "Erro em FormSigIdVfn.FormParaBO")
1715:             ELSE
1716:                 loc_oBO.this_cLeitura     = ALLTRIM(THIS.txt_4c_Leitura.Value)
1717:                 loc_oBO.this_cCdGrEstoque = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
1718:                 loc_oBO.this_cDsGrEstoque = ALLTRIM(THIS.txt_4c_Ds_GrEstoque.Value)
1719:                 loc_oBO.this_cCdEstoque   = ALLTRIM(THIS.txt_4c_Cd_Estoque.Value)
1720:                 loc_oBO.this_cDsEstoque   = ALLTRIM(THIS.txt_4c_Ds_Estoque.Value)
1721: 
1722:                 loc_lSucesso = .T.
1723:             ENDIF
1724: 
1725:         CATCH TO loc_oErro
1726:             loc_lSucesso = .F.
1727:             MsgErro(loc_oErro.Message + CHR(13) + ;
1728:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1729:                     "Procedure: " + loc_oErro.Procedure, ;
1730:                     "Erro em FormSigIdVfn.FormParaBO")
1731:         ENDTRY
1732: 
1733:         RETURN loc_lSucesso
1734:     ENDFUNC
1735: 
1736:     *==========================================================================
1737:     * BOParaForm
1738:     * Espelha as propriedades do Business Object nos campos da tela - inverso
1739:     * exato de FormParaBO, com os MESMOS cinco campos.
1740:     *
1741:     * Caminho em que isso importa nesta tela: LimparCampos pede
1742:     * BO.LimparDados() e manda o resultado para a tela por aqui, de modo que o
1743:     * estado limpo tenha uma origem so (o BO) em vez de duas listas de campos
1744:     * para manter em sincronia.
1745:     *
1746:     * .Refresh() em cada controle porque o form tem DataSession = 2 e os
1747:     * TextBox nao tem ControlSource: sem Refresh o valor novo so apareceria no
1748:     * proximo repaint da janela.
1749:     *
1750:     * PROTECTED pelo mesmo motivo de FormParaBO - hook herdado de FormBase.
1751:     *==========================================================================
1752:     PROTECTED FUNCTION BOParaForm()
1753:         LOCAL loc_lSucesso, loc_oBO, loc_oErro
1754:         loc_lSucesso = .F.
1755: 
1756:         TRY
1757:             loc_oBO = THIS.this_oBusinessObject
1758: 
1759:             IF VARTYPE(loc_oBO) != "O"
1760:                 MsgErro("Business Object n" + CHR(227) + "o dispon" + ;
1761:                         CHR(237) + "vel.", ;
1762:                         "Erro em FormSigIdVfn.BOParaForm")
1763:             ELSE
1764:                 THIS.txt_4c_Leitura.Value      = loc_oBO.this_cLeitura
1765:                 THIS.txt_4c_Cd_GrEstoque.Value = loc_oBO.this_cCdGrEstoque
1766:                 THIS.txt_4c_Ds_GrEstoque.Value = loc_oBO.this_cDsGrEstoque
1767:                 THIS.txt_4c_Cd_Estoque.Value   = loc_oBO.this_cCdEstoque
1768:                 THIS.txt_4c_Ds_Estoque.Value   = loc_oBO.this_cDsEstoque
1769: 

*-- Linhas 1780 a 2032:
1780:             loc_lSucesso = .F.
1781:             MsgErro(loc_oErro.Message + CHR(13) + ;
1782:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1783:                     "Procedure: " + loc_oErro.Procedure, ;
1784:                     "Erro em FormSigIdVfn.BOParaForm")
1785:         ENDTRY
1786: 
1787:         RETURN loc_lSucesso
1788:     ENDFUNC
1789: 
1790:     *==========================================================================
1791:     * LimparCampos
1792:     * Estado inicial da tela, equivalente ao fim do Init legado
1793:     * (ThisForm.Get_Leitura.Value = '') somado ao Load (Zap/Append Blank em
1794:     * TmpEnc e cursor TmpBaixa vazio):
1795:     *
1796:     *   - zera as CINCO propriedades de tela do BO e espelha na tela
1797:     *     (BOParaForm), que eh a fonte unica do estado limpo;
1798:     *   - devolve cursor_4c_Enc ao registro em branco e esvazia a grade;
1799:     *   - reaplica a habilitacao dos campos (os When() do legado dependem de
1800:     *     Get_Leitura estar preenchido, e ele acabou de ser limpo).
1801:     *
1802:     * NAO chama SetFocus: eh usado tambem no InicializarForm, antes do Show(),
1803:     * onde SetFocus em controle de form ainda nao exibido dispara erro.
1804:     *
1805:     * PROTECTED pelo mesmo motivo de FormParaBO - hook herdado de FormBase.
1806:     *==========================================================================
1807:     PROTECTED PROCEDURE LimparCampos()
1808:         LOCAL loc_oErro
1809: 
1810:         TRY
1811:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
1812:                 THIS.this_oBusinessObject.LimparDados()
1813:                 THIS.BOParaForm()
1814:             ENDIF
1815: 
1816:             IF !USED("cursor_4c_Enc") OR !USED("cursor_4c_Dados")
1817:                 THIS.CriarCursores()
1818:             ENDIF
1819: 
1820:             *-- Legado (Load): TmpEnc com UM registro em branco
1821:             SELECT cursor_4c_Enc
1822:             ZAP
1823:             APPEND BLANK
1824: 
1825:             *-- Com cursor_4c_Enc em branco, CarregarLista apenas esvazia a
1826:             *-- grade e repinta - sem consultar SigOpEtq
1827:             THIS.CarregarLista()
1828:             THIS.HabilitarCampos()
1829: 
1830:         CATCH TO loc_oErro
1831:             MsgErro(loc_oErro.Message + CHR(13) + ;
1832:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1833:                     "Procedure: " + loc_oErro.Procedure, ;
1834:                     "Erro em FormSigIdVfn.LimparCampos")
1835:         ENDTRY
1836:     ENDPROC
1837: 
1838:     *==========================================================================
1839:     * BtnCancelarClick
1840:     * Descarta a conferencia em andamento.
1841:     *
1842:     * O SCX legado tem exatamente DOIS botoes (Ok e Sair) - NAO existe botao
1843:     * Cancelar na tela, e inventar um violaria o PILAR 1. O caminho de
1844:     * abandono existe no legado DENTRO do Ok.Click, no ramo em que alguma
1845:     * etiqueta eh recusada:
1846:     *
1847:     *   If Not llRetorno
1848:     *       Select TmpBaixa
1849:     *       Zap
1850:     *       Thisform.Get_Leitura.Value = ''
1851:     *       ThisForm.Get_Leitura.SetFocus
1852:     *       Return 0
1853:     *   EndIf
1854:     *
1855:     * Esse ramo esta aqui, nomeado e com um unico dono, e eh chamado por
1856:     * BtnOkClickExec. Grupo e conta de estoque NAO sao limpos - o legado so
1857:     * limpa a leitura, mantendo na tela o estoque que o operador escolheu para
1858:     * que ele apenas releia a operacao.
1859:     *
1860:     * PUBLIC (sem PROTECTED) porque eh chamado de fora da classe pelo harness
1861:     * de teste (CLAUDE.md regra #3/#51).
1862:     *==========================================================================
1863:     PROCEDURE BtnCancelarClick()
1864:         LOCAL loc_oErro
1865: 
1866:         TRY
1867:             IF USED("cursor_4c_Dados")
1868:                 SELECT cursor_4c_Dados
1869:                 ZAP
1870:             ENDIF
1871: 
1872:             THIS.txt_4c_Leitura.Value = ""
1873:             THIS.txt_4c_Leitura.Refresh()
1874: 
1875:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
1876:                 THIS.this_oBusinessObject.this_cLeitura = ""
1877:             ENDIF
1878: 
1879:             *-- Repinta a grade esvaziada (regra #21). NAO usa CarregarLista:
1880:             *-- cursor_4c_Enc continua com a operacao lida (o legado nao o
1881:             *-- zera aqui) e a carga seria refeita, desfazendo o descarte.
1882:             THIS.AtualizarGrade()
1883:             THIS.HabilitarCampos()
1884: 
1885:         CATCH TO loc_oErro
1886:             MsgErro(loc_oErro.Message + CHR(13) + ;
1887:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1888:                     "Procedure: " + loc_oErro.Procedure, ;
1889:                     "Erro em FormSigIdVfn.BtnCancelarClick")
1890:         ENDTRY
1891:     ENDPROC
1892: 
1893:     *==========================================================================
1894:     * HabilitarCampos
1895:     * Reproduz os When() do legado, que o VFP9 nao reexpoe via BINDEVENT (o
1896:     * When eh decidido ANTES do foco entrar no controle). .Enabled = .F.
1897:     * produz o mesmo efeito pratico: o usuario nao consegue focar nem editar.
1898:     *
1899:     *   Get_Cd_GrEstoque.When -> Not Empty(Get_Leitura.Value)
1900:     *   Get_Cd_Estoque.When   -> Not Empty(Get_Leitura.Value)
1901:     *   Get_Ds_GrEstoque.When -> Empty(Get_Cd_GrEstoque.Value) And
1902:     *                            Not Empty(Get_Leitura.Value)
1903:     *   Get_Ds_Estoque.When   -> Empty(Get_Cd_Estoque.Value) And
1904:     *                            Not Empty(Get_Leitura.Value)
1905:     *
1906:     * par_lHabilitar eh OPCIONAL: omitido (o uso normal), o estado vem da
1907:     * propria tela, exatamente como no legado. Informado, forca o estado -
1908:     * usado quando o chamador precisa travar os campos independentemente do
1909:     * conteudo. PCOUNT() distingue "omitido" de ".F. informado", que VFP9
1910:     * entrega identicos ao ler o parametro (memoria: parametro logico omitido
1911:     * exige PCOUNT).
1912:     *
1913:     * PUBLIC (sem PROTECTED) porque eh chamado de fora da classe pelo harness
1914:     * de teste (CLAUDE.md regra #3/#51).
1915:     *==========================================================================
1916:     PROCEDURE HabilitarCampos(par_lHabilitar)
1917:         LOCAL loc_lTemLeitura
1918: 
1919:         *-- Chamado por AtualizarHabilitacaoCampos a partir de varios pontos,
1920:         *-- inclusive antes de ConfigurarCampos ter criado os controles
1921:         IF !PEMSTATUS(THIS, "txt_4c_Leitura", 5)
1922:             RETURN
1923:         ENDIF
1924: 
1925:         IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
1926:             loc_lTemLeitura = par_lHabilitar
1927:         ELSE
1928:             loc_lTemLeitura = !EMPTY(ALLTRIM(THIS.txt_4c_Leitura.Value))
1929:         ENDIF
1930: 
1931:         THIS.txt_4c_Cd_GrEstoque.Enabled = loc_lTemLeitura
1932:         THIS.txt_4c_Cd_Estoque.Enabled   = loc_lTemLeitura
1933:         THIS.txt_4c_Ds_GrEstoque.Enabled = loc_lTemLeitura ;
1934:             AND EMPTY(ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value))
1935:         THIS.txt_4c_Ds_Estoque.Enabled   = loc_lTemLeitura ;
1936:             AND EMPTY(ALLTRIM(THIS.txt_4c_Cd_Estoque.Value))
1937:     ENDPROC
1938: 
1939:     *==========================================================================
1940:     * TornarControlesVisiveis
1941:     * Torna todos os controles visiveis recursivamente (AddObject cria com
1942:     * Visible = .F. por padrao)
1943:     *==========================================================================
1944:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
1945:         LOCAL loc_nI, loc_oObjeto
1946: 
1947:         FOR loc_nI = 1 TO par_oContainer.ControlCount
1948:             loc_oObjeto = par_oContainer.Controls(loc_nI)
1949: 
1950:             IF VARTYPE(loc_oObjeto) = "O"
1951:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
1952:                     loc_oObjeto.Visible = .T.
1953:                 ENDIF
1954: 
1955:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
1956:                     LOCAL loc_nP
1957:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
1958:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
1959:                     ENDFOR
1960:                 ENDIF
1961: 
1962:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
1963:                     IF loc_oObjeto.ControlCount > 0
1964:                         THIS.TornarControlesVisiveis(loc_oObjeto)
1965:                     ENDIF
1966:                 ENDIF
1967:             ENDIF
1968:         ENDFOR
1969:     ENDPROC
1970: 
1971:     *==========================================================================
1972:     * Destroy
1973:     * Fecha os cursores de trabalho e libera a referencia ao Business Object.
1974:     *
1975:     * USE IN fecha o alias mesmo com buffer sujo; TABLEREVERT so eh valido com
1976:     * buffering ligado e aqui os cursores nascem com Buffering = 1 (default de
1977:     * CREATE CURSOR / SELECT ... INTO CURSOR), onde ele dispara o erro 1586 -
1978:     * CLAUDE.md regra #52.
1979:     *==========================================================================
1980:     PROCEDURE Destroy()
1981:         IF USED("cursor_4c_Etiquetas")
1982:             USE IN cursor_4c_Etiquetas
1983:         ENDIF
1984: 
1985:         *-- Cursores de apoio da gravacao (SigCdNec/SigCdPam/SigCdPac/SigCdOpe/
1986:         *-- SigCdPro/SigOpEtq). Os metodos do BO ja os fecham no caminho
1987:         *-- normal; aqui eh a rede de seguranca para quando um deles abortar
1988:         *-- com o alias aberto.
1989:         IF USED("cursor_4c_Nec")
1990:             USE IN cursor_4c_Nec
1991:         ENDIF
1992: 
1993:         IF USED("cursor_4c_Pam")
1994:             USE IN cursor_4c_Pam
1995:         ENDIF
1996: 
1997:         IF USED("cursor_4c_Pac")
1998:             USE IN cursor_4c_Pac
1999:         ENDIF
2000: 
2001:         IF USED("cursor_4c_Ope")
2002:             USE IN cursor_4c_Ope
2003:         ENDIF
2004: 
2005:         IF USED("cursor_4c_Pro")
2006:             USE IN cursor_4c_Pro
2007:         ENDIF
2008: 
2009:         IF USED("cursor_4c_EtqCt")
2010:             USE IN cursor_4c_EtqCt
2011:         ENDIF
2012: 
2013:         IF USED("cursor_4c_Opd")
2014:             USE IN cursor_4c_Opd
2015:         ENDIF
2016: 
2017:         IF USED("cursor_4c_Dados")
2018:             USE IN cursor_4c_Dados
2019:         ENDIF
2020: 
2021:         IF USED("cursor_4c_Enc")
2022:             USE IN cursor_4c_Enc
2023:         ENDIF
2024: 
2025:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
2026:             THIS.this_oBusinessObject = .NULL.
2027:         ENDIF
2028: 
2029:         DODEFAULT()
2030:     ENDPROC
2031: 
2032: ENDDEFINE

