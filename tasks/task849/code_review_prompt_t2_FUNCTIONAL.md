# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (8)
- [METODO-INEXISTENTE] Metodo 'THIS.ConexaoDisponivel()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.BuscarExato()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.TemAcessoGrupo()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.AbrirLookupCanonico()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.FiltroGrupoConta()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.TemAcessoConta()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.UsuarioCorrente()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ValidarEtiquetasConferencia()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigIdVfn.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (2036 linhas total):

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

*-- Linhas 381 a 517:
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
417:             SET NULL ON
418:             CREATE CURSOR cursor_4c_Enc (Dopps C(20), Numps N(10))
419:             SET NULL OFF
420:             INDEX ON Dopps + STR(Numps, 10) TAG cur4cEnc
421:             SET ORDER TO
422:             APPEND BLANK
423:         ENDIF
424: 
425:         IF !USED("cursor_4c_Dados")
426:             SET NULL ON
427:             CREATE CURSOR cursor_4c_Dados ( ;
428:                 CodBarra N(8),    CPros    C(14),  Dopes   C(20), ;
429:                 Numes    N(6),    Qtde     N(12,3), ;
430:                 QtdeLido N(12,3), Nops     N(10), ;
431:                 Grupods  C(10),   Contads  C(10), ;
432:                 GrupoOs  C(10),   ContaOs  C(10))
433:             SET NULL OFF
434:             INDEX ON Grupods + Contads TAG GruConta
435:             INDEX ON CodBarra          TAG CodBarra
436:         ENDIF
437:     ENDPROC
438: 
439:     *==========================================================================
440:     * CarregarOperacoes
441:     * Cache local de SigCdOpd (legado: crSigCdOpd), usado pela validacao do
442:     * codigo de barras em ValidarLeitura. Indexado por Dopps (codigo alfa da
443:     * operacao, nao usado nesta fase) e por Ndopps (codigo numerico de 2
444:     * digitos lido no inicio do codigo de barras - legado:
445:     * Set Order To NDopps / Seek(_Chave)).
446:     *==========================================================================
447:     PROTECTED PROCEDURE CarregarOperacoes()
448:         LOCAL loc_lSucesso
449:         loc_lSucesso = .F.
450: 
451:         IF THIS.this_oBusinessObject.BuscarOperacoes()
452:             IF USED("cursor_4c_Opd")
453:                 SELECT cursor_4c_Opd
454:                 INDEX ON Dopps  TAG c4cOpdDps
455:                 INDEX ON Ndopps TAG c4cOpdNds
456:                 loc_lSucesso = .T.
457:             ENDIF
458:         ENDIF
459: 
460:         RETURN loc_lSucesso
461:     ENDPROC
462: 
463:     *==========================================================================
464:     * ConfigurarGrade
465:     * Grade de etiquetas conferidas (SIGIDVFN.Grade no legado).
466:     * Geometria, fontes, cores e larguras de coluna transcritas do dump.
467:     *
468:     * Ordem canonica do bind (CLAUDE.md regra #41 / Problema 48): fontes e
469:     * propriedades do GRID -> ColumnCount -> RecordSource -> ControlSource ->
470:     * Width -> Header1.Caption. Mexer em RecordSource (ou na fonte do grid)
471:     * DEPOIS de definir as larguras faz o VFP9 recalcular tudo para o default
472:     * 90 e a grade abre fora do tamanho do SCX.
473:     *
474:     * Column.ReadOnly vai DEPOIS de Grid.ReadOnly, que propaga para as colunas
475:     * e sobrescreveria o valor (CLAUDE.md regra #18).
476:     *==========================================================================
477:     PROTECTED PROCEDURE ConfigurarGrade()
478:         LOCAL loc_oGrid, loc_cDynForeColor
479: 
480:         *-- DynamicForeColor do legado: linha ja lida sai em azul
481:         *-- Iif( TmpBaixa.QtdeLido#0, Rgb( 0,0,255 ), Rgb( 0,0,0 ) )
482:         loc_cDynForeColor = "IIF(cursor_4c_Dados.QtdeLido <> 0, " + ;
483:                             "RGB(0, 0, 255), RGB(0, 0, 0))"
484: 
485:         THIS.AddObject("grd_4c_Dados", "Grid")
486:         loc_oGrid = THIS.grd_4c_Dados
487: 
488:         WITH loc_oGrid
489:             .Top               = 202
490:             .Left              = 91
491:             .Width             = 507
492:             .Height            = 242
493:             .FontName          = "Tahoma"
494:             .FontSize          = 8
495:             .AllowHeaderSizing = .F.
496:             .AllowRowSizing    = .F.
497:             *-- RecordMark/DeleteMark = .F.: padrao obrigatorio das grades
498:             *-- criadas por AddObject em form OPERACIONAL (o legado nao
499:             *-- declara RecordMark, herdando .T. do grid base)
500:             .RecordMark        = .F.
501:             .DeleteMark        = .F.
502:             .Panel             = 1
503:             .ReadOnly          = .T.
504:             .RowHeight         = 17
505:             .ScrollBars        = 2
506:             .TabIndex          = 6
507:             .GridLineColor     = RGB(238, 238, 238)
508:             .ColumnCount       = 5
509:             .RecordSource      = "cursor_4c_Dados"
510:             .Visible           = .T.
511:         ENDWITH
512: 
513:         *-- Coluna 1: Codigo de Barras
514:         WITH loc_oGrid.Column1
515:             .ControlSource     = "cursor_4c_Dados.CodBarra"
516:             .Width             = 75
517:             .FontName          = "Tahoma"

*-- Linhas 668 a 778:
668:     * nao desenha o icone quando Themes = .F. e Enabled = .F. (padrao do
669:     * projeto para botao com caption e imagem).
670:     *==========================================================================
671:     PROTECTED PROCEDURE ConfigurarBotoesAcao()
672:         *-- Ok: confirma a conferencia das etiquetas
673:         THIS.AddObject("cmd_4c_Ok", "CommandButton")
674:         WITH THIS.cmd_4c_Ok
675:             .Top             = 3
676:             .Left            = 538
677:             .Width           = 80
678:             .Height          = 100
679:             .Caption         = "Ok"
680:             .FontName        = "Comic Sans MS"
681:             .FontSize        = 8
682:             .FontBold        = .T.
683:             .FontItalic      = .T.
684:             .WordWrap        = .T.
685:             .MousePointer    = 15
686:             .ForeColor       = RGB(90, 90, 90)
687:             .BackColor       = RGB(255, 255, 255)
688:             .Themes          = .T.
689:             .TabIndex        = 7
690:             .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
691:             .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
692:             .Visible         = .T.
693:         ENDWITH
694: 
695:         *-- Encerrar: fecha a tela (Sair no legado, com Cancel = .T. para ESC)
696:         THIS.AddObject("cmd_4c_Encerrar", "CommandButton")
697:         WITH THIS.cmd_4c_Encerrar
698:             .Top             = 3
699:             .Left            = 613
700:             .Width           = 75
701:             .Height          = 75
702:             .Caption         = "Encerrar"
703:             .Cancel          = .T.
704:             .FontName        = "Comic Sans MS"
705:             .FontSize        = 8
706:             .FontBold        = .T.
707:             .FontItalic      = .T.
708:             .WordWrap        = .T.
709:             .MousePointer    = 15
710:             .ForeColor       = RGB(90, 90, 90)
711:             .BackColor       = RGB(255, 255, 255)
712:             .Themes          = .T.
713:             .TabIndex        = 8
714:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
715:             .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
716:             .Visible         = .T.
717:         ENDWITH
718: 
719:         BINDEVENT(THIS.cmd_4c_Ok,       "Click", THIS, "BtnOkClick")
720:         BINDEVENT(THIS.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
721:     ENDPROC
722: 
723:     *==========================================================================
724:     * CarregarDados
725:     * Transcricao de SIGIDVFN.CarregaBars: le as etiquetas da operacao
726:     * informada em cursor_4c_Enc e popula a grade.
727:     *
728:     * A chave de SigOpEtq eh POSICIONAL (CLAUDE.md regra #42):
729:     *   empdopnums char(29) = emps char(3) + dopes char(20) + Str(numes, 6)
730:     * PADR explicito em cada parte - ALLTRIM encurtaria a chave, o SELECT
731:     * devolveria ZERO linhas sem erro nenhum e a grade ficaria sempre vazia.
732:     *
733:     * ZAP (e nao USE IN + CREATE CURSOR) preserva a estrutura do cursor e,
734:     * com ela, RecordSource / ControlSource / DynamicForeColor da grade. Nao
735:     * precisa de guarda de SAFETY porque FormBase.Init() ja executa
736:     * SET SAFETY OFF dentro da datasession privada deste form.
737:     *==========================================================================
738:     PROCEDURE CarregarDados()
739:         LOCAL loc_lSucesso, loc_cChave, loc_nQtEti, loc_oErro
740:         loc_lSucesso = .F.
741: 
742:         TRY
743:             SELECT cursor_4c_Dados
744:             ZAP
745: 
746:             SELECT cursor_4c_Enc
747:             GO TOP
748: 
749:             loc_cChave = PADR(go_4c_Sistema.cCodEmpresa, 3) + ;
750:                          PADR(cursor_4c_Enc.Dopps, 20) + ;
751:                          STR(cursor_4c_Enc.Numps, 6)
752: 
753:             IF THIS.this_oBusinessObject.BuscarEtiquetas(loc_cChave)
754:                 IF USED("cursor_4c_Etiquetas")
755:                     SELECT cursor_4c_Etiquetas
756:                     SCAN
757:                         loc_nQtEti = TratarNulo(cursor_4c_Etiquetas.qtds, 0)
758: 
759:                         IF loc_nQtEti <> 0
760:                             INSERT INTO cursor_4c_Dados ;
761:                                 (CodBarra, CPros, Dopes, Numes, Qtde, Nops, ;
762:                                  QtdeLido, GrupoOs, ContaOs) ;
763:                                 VALUES ( ;
764:                                  TratarNulo(cursor_4c_Etiquetas.cbars,  0), ;
765:                                  TratarNulo(cursor_4c_Etiquetas.cpros,  ""), ;
766:                                  TratarNulo(cursor_4c_Etiquetas.dopeos, ""), ;
767:                                  TratarNulo(cursor_4c_Etiquetas.numeos, 0), ;
768:                                  loc_nQtEti, ;
769:                                  TratarNulo(cursor_4c_Etiquetas.nops,   0), ;
770:                                  loc_nQtEti, ;
771:                                  TratarNulo(cursor_4c_Etiquetas.grupos, ""), ;
772:                                  TratarNulo(cursor_4c_Etiquetas.contas, ""))
773: 
774:                             *-- INSERT INTO troca a area de trabalho corrente:
775:                             *-- voltar ao cursor de origem para o SCAN seguir
776:                             SELECT cursor_4c_Etiquetas
777:                         ENDIF
778:                     ENDSCAN

*-- Linhas 785 a 1216:
785: 
786:             SELECT cursor_4c_Dados
787:             IF EOF()
788:                 MsgAviso("Nenhuma Etiqueta Selecionada Nesta Opera" + ;
789:                          CHR(231) + CHR(227) + "o!!!", ;
790:                          "Aten" + CHR(231) + CHR(227) + "o")
791:             ELSE
792:                 THIS.cmd_4c_Ok.Enabled = .T.
793:             ENDIF
794: 
795:         CATCH TO loc_oErro
796:             loc_lSucesso = .F.
797:             MsgErro(loc_oErro.Message + CHR(13) + ;
798:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
799:                     "Procedure: " + loc_oErro.Procedure, ;
800:                     "Erro em FormSigIdVfn.CarregarDados")
801:         ENDTRY
802: 
803:         RETURN loc_lSucesso
804:     ENDPROC
805: 
806:     *==========================================================================
807:     * AtualizarGrade
808:     * Funil unico de repintura (legado: Select TmpBaixa / Go Top /
809:     * ThisForm.Grade.Refresh em Get_Leitura.LostFocus).
810:     *
811:     * Grade ligada a cursor nao passa a exibir sozinha as linhas inseridas
812:     * depois: sem GO TOP + Refresh ela fica visualmente VAZIA com o cursor
813:     * cheio (CLAUDE.md regra #21).
814:     *==========================================================================
815:     PROCEDURE AtualizarGrade()
816:         IF USED("cursor_4c_Dados")
817:             GO TOP IN cursor_4c_Dados
818:         ENDIF
819: 
820:         IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
821:             THIS.grd_4c_Dados.Refresh()
822:         ENDIF
823:     ENDPROC
824: 
825:     *==========================================================================
826:     * ValidarLeitura
827:     * Legado: Get_Leitura.Valid + Get_Leitura.LostFocus (combinados num unico
828:     * handler de LostFocus - CLAUDE.md regra #47).
829:     *
830:     *   _Oper = Left(Alltrim(This.Value), 2)
831:     *   Set Order To NDopps / Seek(_Chave) / Etiqs <> 1 -> "Operacao Invalida"
832:     *   _Numes = Val(Right(Alltrim(This.Value), 10))
833:     *   Zap + Append Blank em TmpEnc com Dopps/Numps, chama CarregaBars()
834:     *
835:     * cursor_4c_Opd.Ndopps eh numeric(3,0) (CLAUDE.md regra #42/schema.sql) -
836:     * VAL(loc_cOper) converte o prefixo de 2 digitos antes do SEEK.
837:     *==========================================================================
838:     PROCEDURE ValidarLeitura()
839:         LOCAL loc_cValor, loc_cOper, loc_nNumes, loc_lValido, loc_oErro
840: 
841:         IF THIS.this_lEmValidacaoLeitura
842:             RETURN
843:         ENDIF
844:         THIS.this_lEmValidacaoLeitura = .T.
845: 
846:         TRY
847:             loc_cValor = ALLTRIM(THIS.txt_4c_Leitura.Value)
848: 
849:             IF !EMPTY(loc_cValor)
850:                 loc_lValido = .F.
851:                 loc_nNumes  = 0
852: 
853:                 IF LEN(loc_cValor) = 12
854:                     loc_cOper = LEFT(loc_cValor, 2)
855: 
856:                     IF ISDIGIT(LEFT(loc_cOper, 1)) AND ISDIGIT(RIGHT(loc_cOper, 1)) ;
857:                             AND USED("cursor_4c_Opd")
858:                         IF SEEK(VAL(loc_cOper), "cursor_4c_Opd", "c4cOpdNds") ;
859:                                 AND cursor_4c_Opd.Etiqs = 1
860:                             loc_nNumes = VAL(RIGHT(loc_cValor, 10))
861:                             loc_lValido = .T.
862:                         ENDIF
863:                     ENDIF
864:                 ENDIF
865: 
866:                 IF !loc_lValido
867:                     MsgAviso("Opera" + CHR(231) + CHR(227) + "o Inv" + ;
868:                              CHR(225) + "lida!!!", "")
869:                 ELSE
870:                     IF loc_nNumes <> 0
871:                         SELECT cursor_4c_Enc
872:                         ZAP
873:                         APPEND BLANK
874:                         REPLACE Dopps WITH cursor_4c_Opd.Dopps, ;
875:                                 Numps WITH loc_nNumes IN cursor_4c_Enc
876: 
877:                         THIS.CarregarLista()
878:                     ENDIF
879:                 ENDIF
880:             ENDIF
881: 
882:         CATCH TO loc_oErro
883:             MsgErro(loc_oErro.Message + CHR(13) + ;
884:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
885:                     "Procedure: " + loc_oErro.Procedure, ;
886:                     "Erro em FormSigIdVfn.ValidarLeitura")
887:         ENDTRY
888: 
889:         THIS.this_lEmValidacaoLeitura = .F.
890:         THIS.AtualizarHabilitacaoCampos()
891:     ENDPROC
892: 
893:     *==========================================================================
894:     * ValidarCdGrEstoque / ValidarDsGrEstoque  (Grupo de Estoque - SigCdGcr)
895:     * Legado: Get_Cd_GrEstoque.Valid / Get_Ds_GrEstoque.Valid
896:     *   If !Empty(This.Value)
897:     *       fAcessoContab(Usuar,'C'|'D',This.Value,Get_Cd_GrEstoque,Get_Ds_GrEstoque)
898:     *   Else
899:     *       <limpa o campo irmao> / Refresh
900:     *   EndIf
901:     *   Return(.T.)
902:     *
903:     * No legado fAcessoContab recebia os DOIS TextBox e fazia o lookup inteiro.
904:     * Nesse modo ele roda SEEK com SET NEAR ON e grava no campo o registro
905:     * MAIS PROXIMO mesmo que o usuario nao escolha nada - o que CLAUDE.md
906:     * proibe para lookup de UX. Aqui ele eh chamado SEM os TextBox, que eh o
907:     * modo de CHECAGEM (sem UI, sem auto-preenchimento, devolve so .T./.F.) e
908:     * preserva a restricao de acesso do usuario ao grupo; o lookup em si segue
909:     * o padrao canonico (AbrirBusca* -> AbrirLookupCanonico/FormBuscaAuxiliar).
910:     *
911:     * Ligados em "LostFocus" (regra #47 - em KeyPress o picker abriria a cada
912:     * tecla) com guarda de reentrancia (regra #37): o picker eh MODAL, tira e
913:     * devolve o foco e redispararia o proprio LostFocus. O corpo fica em
914:     * <Nome>Exec() e o wrapper fino libera a flag, para que RETURN antecipado
915:     * no corpo nao deixe a flag presa e mate o lookup.
916:     *==========================================================================
917:     PROCEDURE ValidarCdGrEstoque()
918:         IF THIS.this_lEmLookupCdGrEstoque
919:             RETURN
920:         ENDIF
921:         THIS.this_lEmLookupCdGrEstoque = .T.
922:         THIS.ValidarCdGrEstoqueExec()
923:         THIS.this_lEmLookupCdGrEstoque = .F.
924:         THIS.AtualizarHabilitacaoCampos()
925:     ENDPROC
926: 
927:     PROCEDURE ValidarCdGrEstoqueExec()
928:         LOCAL loc_cDigitado, loc_lSegue
929: 
930:         loc_cDigitado = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
931:         loc_lSegue    = .T.
932: 
933:         *-- Legado: codigo em branco limpa a descricao e nada mais
934:         IF EMPTY(loc_cDigitado)
935:             THIS.txt_4c_Ds_GrEstoque.Value = ""
936:             THIS.txt_4c_Ds_GrEstoque.Refresh()
937:             loc_lSegue = .F.
938:         ENDIF
939: 
940:         IF loc_lSegue AND !THIS.ConexaoDisponivel()
941:             loc_lSegue = .F.
942:         ENDIF
943: 
944:         IF loc_lSegue
945:             *-- Match EXATO: achou e o usuario tem acesso -> preenche os dois
946:             IF THIS.BuscarExato("SigCdGcr", "codigos", "descrs", "codigos", ;
947:                                 loc_cDigitado, "") ;
948:                AND THIS.TemAcessoGrupo(THIS.this_cLkpCod)
949:                 THIS.txt_4c_Cd_GrEstoque.Value = THIS.this_cLkpCod
950:                 THIS.txt_4c_Cd_GrEstoque.Refresh()
951:                 THIS.txt_4c_Ds_GrEstoque.Value = THIS.this_cLkpDesc
952:                 THIS.txt_4c_Ds_GrEstoque.Refresh()
953:             ELSE
954:                 *-- Nao achou (ou esta fora do universo acessivel): abre o
955:                 *-- picker com o que foi digitado como prefixo. NUNCA apagar o
956:                 *-- codigo digitado nem avisar "nao encontrado" (regra #50).
957:                 THIS.AbrirBuscaGrEstoque(loc_cDigitado)
958:             ENDIF
959:         ENDIF
960:     ENDPROC
961: 
962:     PROCEDURE ValidarDsGrEstoque()
963:         IF THIS.this_lEmLookupDsGrEstoque
964:             RETURN
965:         ENDIF
966:         THIS.this_lEmLookupDsGrEstoque = .T.
967:         THIS.ValidarDsGrEstoqueExec()
968:         THIS.this_lEmLookupDsGrEstoque = .F.
969:         THIS.AtualizarHabilitacaoCampos()
970:     ENDPROC
971: 
972:     PROCEDURE ValidarDsGrEstoqueExec()
973:         LOCAL loc_cDigitado, loc_lSegue
974: 
975:         loc_cDigitado = ALLTRIM(THIS.txt_4c_Ds_GrEstoque.Value)
976:         loc_lSegue    = .T.
977: 
978:         *-- Legado: descricao em branco limpa o codigo e nada mais
979:         IF EMPTY(loc_cDigitado)
980:             THIS.txt_4c_Cd_GrEstoque.Value = ""
981:             THIS.txt_4c_Cd_GrEstoque.Refresh()
982:             loc_lSegue = .F.
983:         ENDIF
984: 
985:         IF loc_lSegue AND !THIS.ConexaoDisponivel()
986:             loc_lSegue = .F.
987:         ENDIF
988: 
989:         IF loc_lSegue
990:             IF THIS.BuscarExato("SigCdGcr", "codigos", "descrs", "descrs", ;
991:                                 loc_cDigitado, "") ;
992:                AND THIS.TemAcessoGrupo(THIS.this_cLkpCod)
993:                 THIS.txt_4c_Cd_GrEstoque.Value = THIS.this_cLkpCod
994:                 THIS.txt_4c_Cd_GrEstoque.Refresh()
995:                 THIS.txt_4c_Ds_GrEstoque.Value = THIS.this_cLkpDesc
996:                 THIS.txt_4c_Ds_GrEstoque.Refresh()
997:             ELSE
998:                 THIS.AbrirBuscaGrEstoque(loc_cDigitado)
999:             ENDIF
1000:         ENDIF
1001:     ENDPROC
1002: 
1003:     *==========================================================================
1004:     * AbrirBuscaGrEstoque - picker do Grupo de Estoque (SigCdGcr)
1005:     * Padrao canonico: AbrirLookupCanonico (FormBase) encapsula a Pattern A do
1006:     * FormBuscaAuxiliar - LIKE 'prefixo%' em codigo OU descricao, fallback
1007:     * SHOW-ALL quando o prefixo nao casa, e grava codigo+descricao nos dois
1008:     * TextBox somente quando o usuario SELECIONA (regra #37).
1009:     *
1010:     * O picker canonico lista SigCdGcr inteira, enquanto o legado listava so o
1011:     * universo que o usuario acessa; por isso a selecao passa pelo mesmo
1012:     * fAcessoContab (modo checagem) antes de ficar no campo - sem esse gate a
1013:     * migracao ALARGARIA a permissao em relacao ao legado.
1014:     *==========================================================================
1015:     PROCEDURE AbrirBuscaGrEstoque(par_cFiltro)
1016:         LOCAL loc_cFiltro, loc_cSelecionado
1017: 
1018:         loc_cFiltro = IIF(VARTYPE(par_cFiltro) = "C", ALLTRIM(par_cFiltro), "")
1019: 
1020:         IF THIS.AbrirLookupCanonico("SigCdGcr", "codigos", "descrs", ;
1021:                 "Grupo de Estoque", loc_cFiltro, ;
1022:                 THIS.txt_4c_Cd_GrEstoque, THIS.txt_4c_Ds_GrEstoque)
1023: 
1024:             loc_cSelecionado = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
1025: 
1026:             IF !THIS.TemAcessoGrupo(loc_cSelecionado)
1027:                 MsgAviso("Acesso Negado !!", "")
1028:                 THIS.txt_4c_Cd_GrEstoque.Value = ""
1029:                 THIS.txt_4c_Cd_GrEstoque.Refresh()
1030:                 THIS.txt_4c_Ds_GrEstoque.Value = ""
1031:                 THIS.txt_4c_Ds_GrEstoque.Refresh()
1032:             ENDIF
1033:         ENDIF
1034:     ENDPROC
1035: 
1036:     *==========================================================================
1037:     * ValidarCdEstoque / ValidarDsEstoque  (Conta de Estoque - SigCdCli)
1038:     * Legado: Get_Cd_Estoque.Valid / Get_Ds_Estoque.Valid
1039:     *   Grupo = ThisForm.Get_Cd_GrEstoque.Value
1040:     *   If !Empty(This.Value)
1041:     *       If !fAcessoContas(Usuar,Grupo,'C'|'D',This.Value,Get_Cd_Estoque,Get_Ds_Estoque)
1042:     *           MessageBox('Acesso Negado !!',48,'')
1043:     *           This.Value = '' / Refresh
1044:     *           <limpa o campo irmao> / Refresh
1045:     *           Return 0
1046:     *       EndIf
1047:     *   Else
1048:     *       <limpa o campo irmao> / Refresh
1049:     *       Return(.T.)
1050:     *   EndIf
1051:     *
1052:     * O "Acesso Negado !!" (com a limpeza dos dois campos) eh literal do
1053:     * legado e vale para conta EXISTENTE sem permissao - NAO para conta
1054:     * inexistente, caso em que o legado abria o browse. Mesma divisao aqui:
1055:     * existe sem acesso -> aviso; nao existe -> picker.
1056:     *==========================================================================
1057:     PROCEDURE ValidarCdEstoque()
1058:         IF THIS.this_lEmLookupCdEstoque
1059:             RETURN
1060:         ENDIF
1061:         THIS.this_lEmLookupCdEstoque = .T.
1062:         THIS.ValidarCdEstoqueExec()
1063:         THIS.this_lEmLookupCdEstoque = .F.
1064:         THIS.AtualizarHabilitacaoCampos()
1065:     ENDPROC
1066: 
1067:     PROCEDURE ValidarCdEstoqueExec()
1068:         LOCAL loc_cDigitado, loc_cGrupo, loc_lSegue
1069: 
1070:         loc_cDigitado = ALLTRIM(THIS.txt_4c_Cd_Estoque.Value)
1071:         loc_cGrupo    = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
1072:         loc_lSegue    = .T.
1073: 
1074:         *-- Legado: codigo em branco limpa a descricao e nada mais
1075:         IF EMPTY(loc_cDigitado)
1076:             THIS.txt_4c_Ds_Estoque.Value = ""
1077:             THIS.txt_4c_Ds_Estoque.Refresh()
1078:             loc_lSegue = .F.
1079:         ENDIF
1080: 
1081:         IF loc_lSegue AND !THIS.ConexaoDisponivel()
1082:             loc_lSegue = .F.
1083:         ENDIF
1084: 
1085:         IF loc_lSegue
1086:             IF THIS.BuscarExato("SigCdCli", "iclis", "rclis", "iclis", ;
1087:                                 loc_cDigitado, THIS.FiltroGrupoConta(loc_cGrupo))
1088:                 IF THIS.TemAcessoConta(loc_cGrupo, THIS.this_cLkpCod)
1089:                     THIS.txt_4c_Cd_Estoque.Value = THIS.this_cLkpCod
1090:                     THIS.txt_4c_Cd_Estoque.Refresh()
1091:                     THIS.txt_4c_Ds_Estoque.Value = THIS.this_cLkpDesc
1092:                     THIS.txt_4c_Ds_Estoque.Refresh()
1093:                 ELSE
1094:                     *-- Conta existe mas o usuario nao a acessa (legado literal)
1095:                     MsgAviso("Acesso Negado !!", "")
1096:                     THIS.txt_4c_Cd_Estoque.Value = ""
1097:                     THIS.txt_4c_Cd_Estoque.Refresh()
1098:                     THIS.txt_4c_Ds_Estoque.Value = ""
1099:                     THIS.txt_4c_Ds_Estoque.Refresh()
1100:                 ENDIF
1101:             ELSE
1102:                 THIS.AbrirBuscaEstoque(loc_cDigitado)
1103:             ENDIF
1104:         ENDIF
1105:     ENDPROC
1106: 
1107:     PROCEDURE ValidarDsEstoque()
1108:         IF THIS.this_lEmLookupDsEstoque
1109:             RETURN
1110:         ENDIF
1111:         THIS.this_lEmLookupDsEstoque = .T.
1112:         THIS.ValidarDsEstoqueExec()
1113:         THIS.this_lEmLookupDsEstoque = .F.
1114:         THIS.AtualizarHabilitacaoCampos()
1115:     ENDPROC
1116: 
1117:     PROCEDURE ValidarDsEstoqueExec()
1118:         LOCAL loc_cDigitado, loc_cGrupo, loc_lSegue
1119: 
1120:         loc_cDigitado = ALLTRIM(THIS.txt_4c_Ds_Estoque.Value)
1121:         loc_cGrupo    = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
1122:         loc_lSegue    = .T.
1123: 
1124:         *-- Legado: descricao em branco limpa o codigo e nada mais
1125:         IF EMPTY(loc_cDigitado)
1126:             THIS.txt_4c_Cd_Estoque.Value = ""
1127:             THIS.txt_4c_Cd_Estoque.Refresh()
1128:             loc_lSegue = .F.
1129:         ENDIF
1130: 
1131:         IF loc_lSegue AND !THIS.ConexaoDisponivel()
1132:             loc_lSegue = .F.
1133:         ENDIF
1134: 
1135:         IF loc_lSegue
1136:             IF THIS.BuscarExato("SigCdCli", "iclis", "rclis", "rclis", ;
1137:                                 loc_cDigitado, THIS.FiltroGrupoConta(loc_cGrupo))
1138:                 IF THIS.TemAcessoConta(loc_cGrupo, THIS.this_cLkpCod)
1139:                     THIS.txt_4c_Cd_Estoque.Value = THIS.this_cLkpCod
1140:                     THIS.txt_4c_Cd_Estoque.Refresh()
1141:                     THIS.txt_4c_Ds_Estoque.Value = THIS.this_cLkpDesc
1142:                     THIS.txt_4c_Ds_Estoque.Refresh()
1143:                 ELSE
1144:                     MsgAviso("Acesso Negado !!", "")
1145:                     THIS.txt_4c_Cd_Estoque.Value = ""
1146:                     THIS.txt_4c_Cd_Estoque.Refresh()
1147:                     THIS.txt_4c_Ds_Estoque.Value = ""
1148:                     THIS.txt_4c_Ds_Estoque.Refresh()
1149:                 ENDIF
1150:             ELSE
1151:                 THIS.AbrirBuscaEstoque(loc_cDigitado)
1152:             ENDIF
1153:         ENDIF
1154:     ENDPROC
1155: 
1156:     *==========================================================================
1157:     * AbrirBuscaEstoque - picker da Conta de Estoque (SigCdCli)
1158:     * O legado restringia o browse ao Grupo informado (pGrp de fAcessoContas);
1159:     * o filtro extra reproduz isso, e a selecao passa pelo mesmo
1160:     * fAcessoContas (modo checagem) antes de ficar no campo.
1161:     *==========================================================================
1162:     PROCEDURE AbrirBuscaEstoque(par_cFiltro)
1163:         LOCAL loc_cFiltro, loc_cGrupo, loc_cSelecionado
1164: 
1165:         loc_cFiltro = IIF(VARTYPE(par_cFiltro) = "C", ALLTRIM(par_cFiltro), "")
1166:         loc_cGrupo  = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
1167: 
1168:         IF THIS.AbrirLookupCanonico("SigCdCli", "iclis", "rclis", ;
1169:                 "Conta de Estoque", loc_cFiltro, ;
1170:                 THIS.txt_4c_Cd_Estoque, THIS.txt_4c_Ds_Estoque, ;
1171:                 THIS.FiltroGrupoConta(loc_cGrupo))
1172: 
1173:             loc_cSelecionado = ALLTRIM(THIS.txt_4c_Cd_Estoque.Value)
1174: 
1175:             IF !THIS.TemAcessoConta(loc_cGrupo, loc_cSelecionado)
1176:                 MsgAviso("Acesso Negado !!", "")
1177:                 THIS.txt_4c_Cd_Estoque.Value = ""
1178:                 THIS.txt_4c_Cd_Estoque.Refresh()
1179:                 THIS.txt_4c_Ds_Estoque.Value = ""
1180:                 THIS.txt_4c_Ds_Estoque.Refresh()
1181:             ENDIF
1182:         ENDIF
1183:     ENDPROC
1184: 
1185:     *==========================================================================
1186:     * FiltroGrupoConta - WHERE extra das consultas em SigCdCli
1187:     * O legado passava o Grupo (Get_Cd_GrEstoque.Value) para fAcessoContas, que
1188:     * usava esse valor para restringir as contas. Grupo em branco = sem
1189:     * restricao, igual ao legado (pGrp vazio).
1190:     *==========================================================================
1191:     PROTECTED FUNCTION FiltroGrupoConta(par_cGrupo)
1192:         LOCAL loc_cFiltro
1193:         loc_cFiltro = ""
1194: 
1195:         IF VARTYPE(par_cGrupo) = "C" AND !EMPTY(ALLTRIM(par_cGrupo))
1196:             loc_cFiltro = "grupos = " + EscaparSQL(ALLTRIM(par_cGrupo))
1197:         ENDIF
1198: 
1199:         RETURN loc_cFiltro
1200:     ENDFUNC
1201: 
1202:     *==========================================================================
1203:     * BuscarExato - match EXATO de codigo/descricao na tabela de lookup
1204:     * Devolve .T. e deixa o par encontrado em this_cLkpCod / this_cLkpDesc.
1205:     * Cursor proprio (cursor_4c_LkpExato) para nao tocar nos cursores da grade.
1206:     *==========================================================================
1207:     PROTECTED FUNCTION BuscarExato(par_cTabela, par_cCampoCod, par_cCampoDesc, ;
1208:                                    par_cCampoBusca, par_cValor, par_cFiltroExtra)
1209:         LOCAL loc_cSQL, loc_nResultado, loc_lAchou, loc_oErro
1210: 
1211:         loc_lAchou         = .F.
1212:         THIS.this_cLkpCod  = ""
1213:         THIS.this_cLkpDesc = ""
1214: 
1215:         TRY
1216:             IF USED("cursor_4c_LkpExato")

*-- Linhas 1246 a 1492:
1246:         CATCH TO loc_oErro
1247:             MsgErro(loc_oErro.Message + CHR(13) + ;
1248:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1249:                     "Procedure: " + loc_oErro.Procedure, ;
1250:                     "Erro em FormSigIdVfn.BuscarExato")
1251:             IF USED("cursor_4c_LkpExato")
1252:                 USE IN SELECT("cursor_4c_LkpExato")
1253:             ENDIF
1254:         ENDTRY
1255: 
1256:         RETURN loc_lAchou
1257:     ENDFUNC
1258: 
1259:     *==========================================================================
1260:     * TemAcessoGrupo / TemAcessoConta - checagem de permissao do legado
1261:     * fAcessoContab / fAcessoContas chamadas SEM os TextBox: nesse modo nao ha
1262:     * UI nem auto-preenchimento, apenas o cruzamento SigSyAgc/SigCdAcG/SigCdAcc
1263:     * que decide o que o usuario enxerga. Falha ao avaliar a permissao NEGA o
1264:     * acesso (nunca libera em silencio) e o erro eh exibido (regra #9).
1265:     *==========================================================================
1266:     PROTECTED FUNCTION TemAcessoGrupo(par_cGrupo)
1267:         LOCAL loc_lTem, loc_cUsuario, loc_oErro
1268:         loc_lTem = .F.
1269: 
1270:         IF VARTYPE(par_cGrupo) = "C" AND !EMPTY(ALLTRIM(par_cGrupo))
1271:             loc_cUsuario = THIS.UsuarioCorrente()
1272:             TRY
1273:                 loc_lTem = fAcessoContab(loc_cUsuario, "C", ALLTRIM(par_cGrupo))
1274:             CATCH TO loc_oErro
1275:                 MsgErro(loc_oErro.Message + CHR(13) + ;
1276:                         "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1277:                         "Procedure: " + loc_oErro.Procedure, ;
1278:                         "Erro em FormSigIdVfn.TemAcessoGrupo")
1279:                 loc_lTem = .F.
1280:             ENDTRY
1281:         ENDIF
1282: 
1283:         RETURN loc_lTem
1284:     ENDFUNC
1285: 
1286:     PROTECTED FUNCTION TemAcessoConta(par_cGrupo, par_cConta)
1287:         LOCAL loc_lTem, loc_cUsuario, loc_cGrupo, loc_oErro
1288:         loc_lTem   = .F.
1289:         loc_cGrupo = IIF(VARTYPE(par_cGrupo) = "C", ALLTRIM(par_cGrupo), "")
1290: 
1291:         IF VARTYPE(par_cConta) = "C" AND !EMPTY(ALLTRIM(par_cConta))
1292:             loc_cUsuario = THIS.UsuarioCorrente()
1293:             TRY
1294:                 loc_lTem = fAcessoContas(loc_cUsuario, loc_cGrupo, "C", ;
1295:                                          ALLTRIM(par_cConta))
1296:             CATCH TO loc_oErro
1297:                 MsgErro(loc_oErro.Message + CHR(13) + ;
1298:                         "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1299:                         "Procedure: " + loc_oErro.Procedure, ;
1300:                         "Erro em FormSigIdVfn.TemAcessoConta")
1301:                 loc_lTem = .F.
1302:             ENDTRY
1303:         ENDIF
1304: 
1305:         RETURN loc_lTem
1306:     ENDFUNC
1307: 
1308:     *==========================================================================
1309:     * UsuarioCorrente - usuario logado para as funcoes fAcesso*
1310:     * Usuar eh a PUBLIC do legado Fortyus declarada em start\config.prg;
1311:     * gc_4c_UsuarioLogado eh a variavel da nova arquitetura (mesmo valor).
1312:     *==========================================================================
1313:     PROTECTED FUNCTION UsuarioCorrente()
1314:         LOCAL loc_cUsuario
1315:         loc_cUsuario = ""
1316: 
1317:         IF TYPE("Usuar") = "C"
1318:             loc_cUsuario = ALLTRIM(Usuar)
1319:         ENDIF
1320: 
1321:         IF EMPTY(loc_cUsuario) AND TYPE("gc_4c_UsuarioLogado") = "C"
1322:             loc_cUsuario = ALLTRIM(gc_4c_UsuarioLogado)
1323:         ENDIF
1324: 
1325:         RETURN loc_cUsuario
1326:     ENDFUNC
1327: 
1328:     *==========================================================================
1329:     * ConexaoDisponivel - handle de conexao valido?
1330:     * Sem conexao nao ha lookup possivel; o form segue aberto (modo teste e
1331:     * ValidarUIFidelity rodam com gnConnHandle = -1).
1332:     *==========================================================================
1333:     PROTECTED FUNCTION ConexaoDisponivel()
1334:         RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
1335:     ENDFUNC
1336: 
1337:     *==========================================================================
1338:     * AtualizarHabilitacaoCampos
1339:     * Nome usado pelos pontos que disparam a reavaliacao dos When() do legado
1340:     * (os tres gatilhos: Leitura, Cd_GrEstoque e Cd_Estoque). A regra em si
1341:     * vive em HabilitarCampos, que eh o dono unico dela.
1342:     *==========================================================================
1343:     PROTECTED PROCEDURE AtualizarHabilitacaoCampos()
1344:         THIS.HabilitarCampos()
1345:     ENDPROC
1346: 
1347:     *==========================================================================
1348:     * BtnEncerrarClick
1349:     * Legado: SIGIDVFN.Sair.Click -> ThisForm.Release
1350:     * PUBLIC (sem PROTECTED) porque eh alvo de BINDEVENT, que falha em
1351:     * silencio com metodo protegido (CLAUDE.md regra #3).
1352:     *==========================================================================
1353:     PROCEDURE BtnEncerrarClick()
1354:         THIS.Release()
1355:     ENDPROC
1356: 
1357:     *==========================================================================
1358:     * BtnOkClick
1359:     * Legado: SIGIDVFN.Ok.Click - confirma a Conferencia de Encerramento.
1360:     *
1361:     * PUBLIC (sem PROTECTED) porque eh alvo de BINDEVENT, que falha em
1362:     * silencio com metodo protegido (CLAUDE.md regra #3).
1363:     *
1364:     * Wrapper fino + <Nome>Exec() com a guarda de reentrancia liberada AQUI:
1365:     * o corpo tem varias saidas antecipadas e, se ele liberasse a flag, uma
1366:     * delas poderia deixa-la presa e o botao morreria pelo resto da vida do
1367:     * form (regra #37).
1368:     *==========================================================================
1369:     PROCEDURE BtnOkClick()
1370:         IF THIS.this_lEmGravacao
1371:             RETURN
1372:         ENDIF
1373:         THIS.this_lEmGravacao = .T.
1374:         THIS.BtnOkClickExec()
1375:         THIS.this_lEmGravacao = .F.
1376:     ENDPROC
1377: 
1378:     *==========================================================================
1379:     * BtnOkClickExec - corpo do Ok.Click legado, na ordem do legado:
1380:     *
1381:     *   1) Grupo / conta de Estoque em branco -> aviso + SetFocus + aborta
1382:     *   2) MessageBox('Confirma a Conferencia das Etiquetas?', 4+32+256) = 7
1383:     *      -> SetFocus(Get_Leitura) + aborta
1384:     *   3) lcEDN  = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10)
1385:     *      lcNota = Transform(TmpEnc.Numps, "@L 999999")
1386:     *      Select GrupoDs, ContaDs From SigCdNec Where EmpDnPs = lcEDN
1387:     *   4) Scan em TmpBaixa validando cada etiqueta e marcando o destino
1388:     *   5) Falhou -> Zap TmpBaixa, limpa Get_Leitura, SetFocus, aborta
1389:     *   6) Gravacao (SigMvCab/SigMvItn/SigMvHst + Update SigOpEtq) e Release
1390:     *
1391:     * NENHUM RETURN dentro do TRY (CLAUDE.md regra #1): os "Return 0" do
1392:     * legado viram o encadeamento de IF loc_lSegue, e o RETURN unico fica
1393:     * depois do ENDTRY.
1394:     *
1395:     * PASSO 1.5 (acrescimo ao legado, exigido pela regra do projeto "NUNCA
1396:     * reportar sucesso quando nao houve o que gravar" - Erro148): com a grade
1397:     * sem nenhuma linha de QtdeLido <> 0, o legado percorria o Scan sem
1398:     * reprovar nada, montava um xCabec VAZIO, nao gravava NADA e ainda assim
1399:     * fechava a tela - o usuario saia convencido de ter gravado. Aqui a
1400:     * contagem eh feita ANTES da confirmacao, para nao perguntar ao usuario
1401:     * sobre uma gravacao que nao tem conteudo.
1402:     *==========================================================================
1403:     PROCEDURE BtnOkClickExec()
1404:         LOCAL loc_lSegue, loc_cGrupo, loc_cConta, loc_cEmpDnPs, loc_cNota
1405:         LOCAL loc_nLinhas, loc_nRecAnt, loc_oErro
1406: 
1407:         loc_lSegue = .T.
1408:         loc_cGrupo = ""
1409:         loc_cConta = ""
1410: 
1411:         TRY
1412:             *-- 1) Grupo / conta de Estoque obrigatorios
1413:             *-- FormParaBO eh a fonte UNICA do que vai para a gravacao: a
1414:             *-- tela abastece o BO e os passos seguintes leem do BO, para que
1415:             *-- os dois nao possam divergir no meio do fluxo.
1416:             IF !THIS.FormParaBO()
1417:                 loc_lSegue = .F.
1418:             ENDIF
1419: 
1420:             IF loc_lSegue
1421:                 loc_cGrupo = ALLTRIM(THIS.this_oBusinessObject.this_cCdGrEstoque)
1422:                 loc_cConta = ALLTRIM(THIS.this_oBusinessObject.this_cCdEstoque)
1423:             ENDIF
1424: 
1425:             IF loc_lSegue AND (EMPTY(loc_cConta) OR EMPTY(loc_cGrupo))
1426:                 MsgAviso("Grupo / conta de Estoque n" + CHR(227) + "o pode " + ;
1427:                          "estar em branco!!!", ;
1428:                          "Aten" + CHR(231) + CHR(227) + "o")
1429:                 THIS.txt_4c_Cd_GrEstoque.SetFocus()
1430:                 loc_lSegue = .F.
1431:             ENDIF
1432: 
1433:             *-- 1.5) Ha etiqueta conferida para gravar?
1434:             IF loc_lSegue
1435:                 loc_nLinhas = 0
1436: 
1437:                 IF USED("cursor_4c_Dados")
1438:                     SELECT cursor_4c_Dados
1439:                     loc_nRecAnt = RECNO()
1440:                     COUNT FOR QtdeLido <> 0 TO loc_nLinhas
1441: 
1442:                     *-- COUNT deixa o ponteiro em EOF: repor para a grade nao
1443:                     *-- mudar de linha por causa da contagem
1444:                     IF BETWEEN(loc_nRecAnt, 1, RECCOUNT())
1445:                         GO loc_nRecAnt
1446:                     ELSE
1447:                         GO TOP
1448:                     ENDIF
1449:                 ENDIF
1450: 
1451:                 IF loc_nLinhas = 0
1452:                     MsgAviso("Nenhuma Etiqueta conferida para gravar!!!", ;
1453:                              "Aten" + CHR(231) + CHR(227) + "o")
1454:                     THIS.txt_4c_Leitura.SetFocus()
1455:                     loc_lSegue = .F.
1456:                 ENDIF
1457:             ENDIF
1458: 
1459:             *-- 2) Confirmacao do usuario
1460:             *-- MsgConfirma devolve LOGICAL, nunca 6/7 (CLAUDE.md regra #7)
1461:             IF loc_lSegue
1462:                 IF !MsgConfirma("Confirma a Confer" + CHR(234) + "ncia das " + ;
1463:                                 "Etiquetas?", ;
1464:                                 "Confirma" + CHR(231) + CHR(227) + "o")
1465:                     THIS.txt_4c_Leitura.SetFocus()
1466:                     loc_lSegue = .F.
1467:                 ENDIF
1468:             ENDIF
1469: 
1470:             *-- 3) Chave e numero da nota da operacao conferida
1471:             IF loc_lSegue
1472:                 SELECT cursor_4c_Enc
1473:                 GO TOP
1474: 
1475:                 *-- Chave POSICIONAL de SigCdNec (CLAUDE.md regra #42):
1476:                 *--   empdnps char(33) = emps char(3) + dopes char(20) +
1477:                 *--                      Str(numps, 10)
1478:                 *-- 3 + 20 + 10 = 33. PADR explicito em cada parte: com
1479:                 *-- ALLTRIM a chave encurta, o SELECT devolve ZERO linhas sem
1480:                 *-- erro nenhum e TODA etiqueta seria recusada como
1481:                 *-- "ja foi Movimentada".
1482:                 loc_cEmpDnPs = PADR(go_4c_Sistema.cCodEmpresa, 3) + ;
1483:                                PADR(cursor_4c_Enc.Dopps, 20) + ;
1484:                                STR(cursor_4c_Enc.Numps, 10)
1485: 
1486:                 *-- lcNota = Transform(TmpEnc.Numps, "@L 999999") - 6 digitos
1487:                 *-- com zeros a esquerda, que eh a largura de SigMvCab.notas
1488:                 loc_cNota = TRANSFORM(cursor_4c_Enc.Numps, "@L 999999")
1489: 
1490:                 IF !THIS.this_oBusinessObject.BuscarDestinoEncerramento(loc_cEmpDnPs)
1491:                     *-- Falha de SQL: o BO ja exibiu a mensagem
1492:                     loc_lSegue = .F.

*-- Linhas 1532 a 1575:
1532:             loc_lSegue = .F.
1533:             MsgErro(loc_oErro.Message + CHR(13) + ;
1534:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1535:                     "Procedure: " + loc_oErro.Procedure, ;
1536:                     "Erro em FormSigIdVfn.BtnOkClickExec")
1537:         ENDTRY
1538: 
1539:         RETURN loc_lSegue
1540:     ENDPROC
1541: 
1542:     *==========================================================================
1543:     * ValidarEtiquetasConferencia
1544:     * Transcricao do Scan de validacao do Ok.Click legado:
1545:     *
1546:     *   Select TmpBaixa
1547:     *   Scan
1548:     *       If ( GrupoOs + ContaOs = _lcGrupo + _lcConta )
1549:     *           MessageBox('A Etiqueta '+Str(CodBarra)+' ja esta no Estoque
1550:     *                       Informado!!!')  / llRetorno = .f. / Exit
1551:     *       If ( Grupoos + Contaos <> TmpNens.GrupoDs + TmpNens.ContaDs)
1552:     *           MessageBox('A Etiqueta '+Str(CodBarra)+' ja foi
1553:     *                       Movimentada!!!') / llRetorno = .f. / Exit
1554:     *       Replace GrupoDs With _lcGrupo, ContaDs With _lcConta In TmpBaixa
1555:     *   EndScan
1556:     *
1557:     * As DUAS comparacoes sao de chave POSICIONAL (grupo char(10) + conta
1558:     * char(10) = 20): PADR nas partes e o operador == (comparacao exata,
1559:     * imune a SET EXACT). No legado os dois lados ja vinham padronizados em
1560:     * char(10) porque os TextBox eram preenchidos a partir do cursor; aqui os
1561:     * lookups gravam o valor com ALLTRIM, e form com DataSession = 2 nasce com
1562:     * SET EXACT OFF - com "=" cru a comparacao mediria 20 caracteres contra 6
1563:     * e nunca casaria, liberando etiqueta que o legado recusa.
1564:     *
1565:     * O Replace eh o que marca o DESTINO de cada etiqueta, e eh por ele que a
1566:     * gravacao agrupa depois (Select Distinct Grupods, Contads); por isso roda
1567:     * aqui e nao no BO.
1568:     *
1569:     * PUBLIC: chamado por BtnOkClickExec e sem motivo para ser protegido
1570:     * (regra #51 - metodo chamado de fora nunca pode ser PROTECTED em nivel
1571:     * nenhum da heranca).
1572:     *==========================================================================
1573:     FUNCTION ValidarEtiquetasConferencia(par_cGrupo, par_cConta)
1574:         LOCAL loc_lRetorno, loc_cDestino, loc_cPrevisto, loc_cAtual, loc_cBarra
1575: 

*-- Linhas 1597 a 1773:
1597:             loc_cBarra = ALLTRIM(STR(cursor_4c_Dados.CodBarra))
1598: 
1599:             IF loc_cAtual == loc_cDestino
1600:                 MsgAviso("A Etiqueta " + loc_cBarra + " j" + CHR(225) + ;
1601:                          " est" + CHR(225) + " no Estoque Informado!!!", ;
1602:                          "Aten" + CHR(231) + CHR(227) + "o")
1603:                 loc_lRetorno = .F.
1604:                 EXIT
1605:             ENDIF
1606: 
1607:             IF !(loc_cAtual == loc_cPrevisto)
1608:                 MsgAviso("A Etiqueta " + loc_cBarra + " j" + CHR(225) + ;
1609:                          " foi Movimentada!!!", ;
1610:                          "Aten" + CHR(231) + CHR(227) + "o")
1611:                 loc_lRetorno = .F.
1612:                 EXIT
1613:             ENDIF
1614: 
1615:             REPLACE GrupoDs WITH ALLTRIM(par_cGrupo), ;
1616:                     ContaDs WITH ALLTRIM(par_cConta) IN cursor_4c_Dados
1617:         ENDSCAN
1618: 
1619:         GO TOP IN cursor_4c_Dados
1620: 
1621:         RETURN loc_lRetorno
1622:     ENDFUNC
1623: 
1624:     *==========================================================================
1625:     * CarregarLista
1626:     * FUNIL UNICO de carga e repintura da grade de etiquetas.
1627:     *
1628:     * Quem popula de fato eh CarregarDados (transcricao de
1629:     * SIGIDVFN.CarregaBars); CarregarLista eh o ponto por onde TODO caminho da
1630:     * tela passa, e resolve o que CarregarDados sozinho nao trata:
1631:     *
1632:     *   1) cursores ausentes (o form pode ter sido instanciado com a
1633:     *      datasession ja limpa por um Destroy anterior) - CriarCursores();
1634:     *   2) operacao AINDA NAO LIDA (cursor_4c_Enc em branco, que eh o estado
1635:     *      do form recem-aberto e o estado depois do descarte): CarregarDados
1636:     *      montaria a chave posicional com Dopps/Numps vazios, consultaria
1637:     *      SigOpEtq com chave que nao casa nada e exibiria "Nenhuma Etiqueta
1638:     *      Selecionada Nesta Operacao!!!" sem o usuario ter pedido carga
1639:     *      alguma. Aqui esse estado so limpa a grade;
1640:     *   3) repintura garantida nos dois ramos (CLAUDE.md regra #21 - popular o
1641:     *      cursor NAO repinta a grade: sem GO TOP + Refresh ela fica
1642:     *      visualmente vazia com o cursor cheio).
1643:     *
1644:     * Chamado por ValidarLeitura (unico ponto do legado que dispara a carga -
1645:     * Get_Leitura.Valid -> CarregaBars) e por LimparCampos.
1646:     *==========================================================================
1647:     PROCEDURE CarregarLista()
1648:         LOCAL loc_lSucesso, loc_cDopps, loc_nNumps, loc_oErro
1649:         loc_lSucesso = .F.
1650: 
1651:         TRY
1652:             IF !USED("cursor_4c_Enc") OR !USED("cursor_4c_Dados")
1653:                 THIS.CriarCursores()
1654:             ENDIF
1655: 
1656:             SELECT cursor_4c_Enc
1657:             GO TOP
1658:             loc_cDopps = ALLTRIM(cursor_4c_Enc.Dopps)
1659:             loc_nNumps = TratarNulo(cursor_4c_Enc.Numps, 0)
1660: 
1661:             IF EMPTY(loc_cDopps) OR loc_nNumps = 0
1662:                 *-- Sem operacao lida: a grade fica vazia, sem consultar nada
1663:                 SELECT cursor_4c_Dados
1664:                 ZAP
1665:                 loc_lSucesso = .T.
1666:             ELSE
1667:                 loc_lSucesso = THIS.CarregarDados()
1668:             ENDIF
1669: 
1670:             THIS.AtualizarGrade()
1671: 
1672:         CATCH TO loc_oErro
1673:             loc_lSucesso = .F.
1674:             MsgErro(loc_oErro.Message + CHR(13) + ;
1675:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1676:                     "Procedure: " + loc_oErro.Procedure, ;
1677:                     "Erro em FormSigIdVfn.CarregarLista")
1678:         ENDTRY
1679: 
1680:         RETURN loc_lSucesso
1681:     ENDPROC
1682: 
1683:     *==========================================================================
1684:     * FormParaBO
1685:     * Transfere os campos da tela para as propriedades do Business Object.
1686:     *
1687:     * O SCX legado tem exatamente CINCO campos, e todos tem property no BO:
1688:     *
1689:     *   Get_Leitura      -> this_cLeitura       (operacao + numero lidos)
1690:     *   Get_Cd_GrEstoque -> this_cCdGrEstoque   (SigCdGcr.codigos)
1691:     *   Get_Ds_GrEstoque -> this_cDsGrEstoque   (SigCdGcr.descrs)
1692:     *   Get_Cd_Estoque   -> this_cCdEstoque     (SigCdCli.iclis)
1693:     *   Get_Ds_Estoque   -> this_cDsEstoque     (SigCdCli.rclis)
1694:     *
1695:     * Fonte UNICA do grupo/conta usados na gravacao: BtnOkClickExec le os
1696:     * valores DESTE metodo (e nao do TextBox direto), para que a tela e o BO
1697:     * nao possam divergir no meio do fluxo de gravacao.
1698:     *
1699:     * Os cinco TextBox nascem com .Value = "" (Caractere), por isso ALLTRIM eh
1700:     * seguro em todos - nenhum deles eh numerico (CLAUDE.md: ALLTRIM nao
1701:     * aceita numerico).
1702:     *
1703:     * PROTECTED porque FormBase declara PROTECTED PROCEDURE FormParaBO e o
1704:     * VFP9 nao deixa a subclasse ALARGAR o escopo herdado: escrever o metodo
1705:     * sem o modificador nao o tornaria publico - so esconderia o fato de que
1706:     * ele continua protegido.
1707:     *==========================================================================
1708:     PROTECTED FUNCTION FormParaBO()
1709:         LOCAL loc_lSucesso, loc_oBO, loc_oErro
1710:         loc_lSucesso = .F.
1711: 
1712:         TRY
1713:             loc_oBO = THIS.this_oBusinessObject
1714: 
1715:             IF VARTYPE(loc_oBO) != "O"
1716:                 MsgErro("Business Object n" + CHR(227) + "o dispon" + ;
1717:                         CHR(237) + "vel.", ;
1718:                         "Erro em FormSigIdVfn.FormParaBO")
1719:             ELSE
1720:                 loc_oBO.this_cLeitura     = ALLTRIM(THIS.txt_4c_Leitura.Value)
1721:                 loc_oBO.this_cCdGrEstoque = ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value)
1722:                 loc_oBO.this_cDsGrEstoque = ALLTRIM(THIS.txt_4c_Ds_GrEstoque.Value)
1723:                 loc_oBO.this_cCdEstoque   = ALLTRIM(THIS.txt_4c_Cd_Estoque.Value)
1724:                 loc_oBO.this_cDsEstoque   = ALLTRIM(THIS.txt_4c_Ds_Estoque.Value)
1725: 
1726:                 loc_lSucesso = .T.
1727:             ENDIF
1728: 
1729:         CATCH TO loc_oErro
1730:             loc_lSucesso = .F.
1731:             MsgErro(loc_oErro.Message + CHR(13) + ;
1732:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1733:                     "Procedure: " + loc_oErro.Procedure, ;
1734:                     "Erro em FormSigIdVfn.FormParaBO")
1735:         ENDTRY
1736: 
1737:         RETURN loc_lSucesso
1738:     ENDFUNC
1739: 
1740:     *==========================================================================
1741:     * BOParaForm
1742:     * Espelha as propriedades do Business Object nos campos da tela - inverso
1743:     * exato de FormParaBO, com os MESMOS cinco campos.
1744:     *
1745:     * Caminho em que isso importa nesta tela: LimparCampos pede
1746:     * BO.LimparDados() e manda o resultado para a tela por aqui, de modo que o
1747:     * estado limpo tenha uma origem so (o BO) em vez de duas listas de campos
1748:     * para manter em sincronia.
1749:     *
1750:     * .Refresh() em cada controle porque o form tem DataSession = 2 e os
1751:     * TextBox nao tem ControlSource: sem Refresh o valor novo so apareceria no
1752:     * proximo repaint da janela.
1753:     *
1754:     * PROTECTED pelo mesmo motivo de FormParaBO - hook herdado de FormBase.
1755:     *==========================================================================
1756:     PROTECTED FUNCTION BOParaForm()
1757:         LOCAL loc_lSucesso, loc_oBO, loc_oErro
1758:         loc_lSucesso = .F.
1759: 
1760:         TRY
1761:             loc_oBO = THIS.this_oBusinessObject
1762: 
1763:             IF VARTYPE(loc_oBO) != "O"
1764:                 MsgErro("Business Object n" + CHR(227) + "o dispon" + ;
1765:                         CHR(237) + "vel.", ;
1766:                         "Erro em FormSigIdVfn.BOParaForm")
1767:             ELSE
1768:                 THIS.txt_4c_Leitura.Value      = loc_oBO.this_cLeitura
1769:                 THIS.txt_4c_Cd_GrEstoque.Value = loc_oBO.this_cCdGrEstoque
1770:                 THIS.txt_4c_Ds_GrEstoque.Value = loc_oBO.this_cDsGrEstoque
1771:                 THIS.txt_4c_Cd_Estoque.Value   = loc_oBO.this_cCdEstoque
1772:                 THIS.txt_4c_Ds_Estoque.Value   = loc_oBO.this_cDsEstoque
1773: 

*-- Linhas 1784 a 2024:
1784:             loc_lSucesso = .F.
1785:             MsgErro(loc_oErro.Message + CHR(13) + ;
1786:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1787:                     "Procedure: " + loc_oErro.Procedure, ;
1788:                     "Erro em FormSigIdVfn.BOParaForm")
1789:         ENDTRY
1790: 
1791:         RETURN loc_lSucesso
1792:     ENDFUNC
1793: 
1794:     *==========================================================================
1795:     * LimparCampos
1796:     * Estado inicial da tela, equivalente ao fim do Init legado
1797:     * (ThisForm.Get_Leitura.Value = '') somado ao Load (Zap/Append Blank em
1798:     * TmpEnc e cursor TmpBaixa vazio):
1799:     *
1800:     *   - zera as CINCO propriedades de tela do BO e espelha na tela
1801:     *     (BOParaForm), que eh a fonte unica do estado limpo;
1802:     *   - devolve cursor_4c_Enc ao registro em branco e esvazia a grade;
1803:     *   - reaplica a habilitacao dos campos (os When() do legado dependem de
1804:     *     Get_Leitura estar preenchido, e ele acabou de ser limpo).
1805:     *
1806:     * NAO chama SetFocus: eh usado tambem no InicializarForm, antes do Show(),
1807:     * onde SetFocus em controle de form ainda nao exibido dispara erro.
1808:     *
1809:     * PROTECTED pelo mesmo motivo de FormParaBO - hook herdado de FormBase.
1810:     *==========================================================================
1811:     PROTECTED PROCEDURE LimparCampos()
1812:         LOCAL loc_oErro
1813: 
1814:         TRY
1815:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
1816:                 THIS.this_oBusinessObject.LimparDados()
1817:                 THIS.BOParaForm()
1818:             ENDIF
1819: 
1820:             IF !USED("cursor_4c_Enc") OR !USED("cursor_4c_Dados")
1821:                 THIS.CriarCursores()
1822:             ENDIF
1823: 
1824:             *-- Legado (Load): TmpEnc com UM registro em branco
1825:             SELECT cursor_4c_Enc
1826:             ZAP
1827:             APPEND BLANK
1828: 
1829:             *-- Com cursor_4c_Enc em branco, CarregarLista apenas esvazia a
1830:             *-- grade e repinta - sem consultar SigOpEtq
1831:             THIS.CarregarLista()
1832:             THIS.HabilitarCampos()
1833: 
1834:         CATCH TO loc_oErro
1835:             MsgErro(loc_oErro.Message + CHR(13) + ;
1836:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1837:                     "Procedure: " + loc_oErro.Procedure, ;
1838:                     "Erro em FormSigIdVfn.LimparCampos")
1839:         ENDTRY
1840:     ENDPROC
1841: 
1842:     *==========================================================================
1843:     * BtnCancelarClick
1844:     * Descarta a conferencia em andamento.
1845:     *
1846:     * O SCX legado tem exatamente DOIS botoes (Ok e Sair) - NAO existe botao
1847:     * Cancelar na tela, e inventar um violaria o PILAR 1. O caminho de
1848:     * abandono existe no legado DENTRO do Ok.Click, no ramo em que alguma
1849:     * etiqueta eh recusada:
1850:     *
1851:     *   If Not llRetorno
1852:     *       Select TmpBaixa
1853:     *       Zap
1854:     *       Thisform.Get_Leitura.Value = ''
1855:     *       ThisForm.Get_Leitura.SetFocus
1856:     *       Return 0
1857:     *   EndIf
1858:     *
1859:     * Esse ramo esta aqui, nomeado e com um unico dono, e eh chamado por
1860:     * BtnOkClickExec. Grupo e conta de estoque NAO sao limpos - o legado so
1861:     * limpa a leitura, mantendo na tela o estoque que o operador escolheu para
1862:     * que ele apenas releia a operacao.
1863:     *
1864:     * PUBLIC (sem PROTECTED) porque eh chamado de fora da classe pelo harness
1865:     * de teste (CLAUDE.md regra #3/#51).
1866:     *==========================================================================
1867:     PROCEDURE BtnCancelarClick()
1868:         LOCAL loc_oErro
1869: 
1870:         TRY
1871:             IF USED("cursor_4c_Dados")
1872:                 SELECT cursor_4c_Dados
1873:                 ZAP
1874:             ENDIF
1875: 
1876:             THIS.txt_4c_Leitura.Value = ""
1877:             THIS.txt_4c_Leitura.Refresh()
1878: 
1879:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
1880:                 THIS.this_oBusinessObject.this_cLeitura = ""
1881:             ENDIF
1882: 
1883:             *-- Repinta a grade esvaziada (regra #21). NAO usa CarregarLista:
1884:             *-- cursor_4c_Enc continua com a operacao lida (o legado nao o
1885:             *-- zera aqui) e a carga seria refeita, desfazendo o descarte.
1886:             THIS.AtualizarGrade()
1887:             THIS.HabilitarCampos()
1888: 
1889:         CATCH TO loc_oErro
1890:             MsgErro(loc_oErro.Message + CHR(13) + ;
1891:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1892:                     "Procedure: " + loc_oErro.Procedure, ;
1893:                     "Erro em FormSigIdVfn.BtnCancelarClick")
1894:         ENDTRY
1895:     ENDPROC
1896: 
1897:     *==========================================================================
1898:     * HabilitarCampos
1899:     * Reproduz os When() do legado, que o VFP9 nao reexpoe via BINDEVENT (o
1900:     * When eh decidido ANTES do foco entrar no controle). .Enabled = .F.
1901:     * produz o mesmo efeito pratico: o usuario nao consegue focar nem editar.
1902:     *
1903:     *   Get_Cd_GrEstoque.When -> Not Empty(Get_Leitura.Value)
1904:     *   Get_Cd_Estoque.When   -> Not Empty(Get_Leitura.Value)
1905:     *   Get_Ds_GrEstoque.When -> Empty(Get_Cd_GrEstoque.Value) And
1906:     *                            Not Empty(Get_Leitura.Value)
1907:     *   Get_Ds_Estoque.When   -> Empty(Get_Cd_Estoque.Value) And
1908:     *                            Not Empty(Get_Leitura.Value)
1909:     *
1910:     * par_lHabilitar eh OPCIONAL: omitido (o uso normal), o estado vem da
1911:     * propria tela, exatamente como no legado. Informado, forca o estado -
1912:     * usado quando o chamador precisa travar os campos independentemente do
1913:     * conteudo. PCOUNT() distingue "omitido" de ".F. informado", que VFP9
1914:     * entrega identicos ao ler o parametro (memoria: parametro logico omitido
1915:     * exige PCOUNT).
1916:     *
1917:     * PUBLIC (sem PROTECTED) porque eh chamado de fora da classe pelo harness
1918:     * de teste (CLAUDE.md regra #3/#51).
1919:     *==========================================================================
1920:     PROCEDURE HabilitarCampos(par_lHabilitar)
1921:         LOCAL loc_lTemLeitura
1922: 
1923:         *-- Chamado por AtualizarHabilitacaoCampos a partir de varios pontos,
1924:         *-- inclusive antes de ConfigurarCampos ter criado os controles
1925:         IF !PEMSTATUS(THIS, "txt_4c_Leitura", 5)
1926:             RETURN
1927:         ENDIF
1928: 
1929:         IF PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L"
1930:             loc_lTemLeitura = par_lHabilitar
1931:         ELSE
1932:             loc_lTemLeitura = !EMPTY(ALLTRIM(THIS.txt_4c_Leitura.Value))
1933:         ENDIF
1934: 
1935:         THIS.txt_4c_Cd_GrEstoque.Enabled = loc_lTemLeitura
1936:         THIS.txt_4c_Cd_Estoque.Enabled   = loc_lTemLeitura
1937:         THIS.txt_4c_Ds_GrEstoque.Enabled = loc_lTemLeitura ;
1938:             AND EMPTY(ALLTRIM(THIS.txt_4c_Cd_GrEstoque.Value))
1939:         THIS.txt_4c_Ds_Estoque.Enabled   = loc_lTemLeitura ;
1940:             AND EMPTY(ALLTRIM(THIS.txt_4c_Cd_Estoque.Value))
1941:     ENDPROC
1942: 
1943:     *==========================================================================
1944:     * TornarControlesVisiveis
1945:     * Torna todos os controles visiveis recursivamente (AddObject cria com
1946:     * Visible = .F. por padrao)
1947:     *==========================================================================
1948:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
1949:         LOCAL loc_nI, loc_oObjeto
1950: 
1951:         FOR loc_nI = 1 TO par_oContainer.ControlCount
1952:             loc_oObjeto = par_oContainer.Controls(loc_nI)
1953: 
1954:             IF VARTYPE(loc_oObjeto) = "O"
1955:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
1956:                     loc_oObjeto.Visible = .T.
1957:                 ENDIF
1958: 
1959:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
1960:                     LOCAL loc_nP
1961:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
1962:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
1963:                     ENDFOR
1964:                 ENDIF
1965: 
1966:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
1967:                     IF loc_oObjeto.ControlCount > 0
1968:                         THIS.TornarControlesVisiveis(loc_oObjeto)
1969:                     ENDIF
1970:                 ENDIF
1971:             ENDIF
1972:         ENDFOR
1973:     ENDPROC
1974: 
1975:     *==========================================================================
1976:     * Destroy
1977:     * Fecha os cursores de trabalho e libera a referencia ao Business Object.
1978:     *
1979:     * USE IN fecha o alias mesmo com buffer sujo; TABLEREVERT so eh valido com
1980:     * buffering ligado e aqui os cursores nascem com Buffering = 1 (default de
1981:     * CREATE CURSOR / SELECT ... INTO CURSOR), onde ele dispara o erro 1586 -
1982:     * CLAUDE.md regra #52.
1983:     *==========================================================================
1984:     PROCEDURE Destroy()
1985:         IF USED("cursor_4c_Etiquetas")
1986:             USE IN cursor_4c_Etiquetas
1987:         ENDIF
1988: 
1989:         *-- Cursores de apoio da gravacao (SigCdNec/SigCdPam/SigCdPac/SigCdOpe/
1990:         *-- SigCdPro/SigOpEtq). Os metodos do BO ja os fecham no caminho
1991:         *-- normal; aqui eh a rede de seguranca para quando um deles abortar
1992:         *-- com o alias aberto.
1993:         IF USED("cursor_4c_Nec")
1994:             USE IN cursor_4c_Nec
1995:         ENDIF
1996: 
1997:         IF USED("cursor_4c_Pam")
1998:             USE IN cursor_4c_Pam
1999:         ENDIF
2000: 
2001:         IF USED("cursor_4c_Pac")
2002:             USE IN cursor_4c_Pac
2003:         ENDIF
2004: 
2005:         IF USED("cursor_4c_Ope")
2006:             USE IN cursor_4c_Ope
2007:         ENDIF
2008: 
2009:         IF USED("cursor_4c_Pro")
2010:             USE IN cursor_4c_Pro
2011:         ENDIF
2012: 
2013:         IF USED("cursor_4c_EtqCt")
2014:             USE IN cursor_4c_EtqCt
2015:         ENDIF
2016: 
2017:         IF USED("cursor_4c_Opd")
2018:             USE IN cursor_4c_Opd
2019:         ENDIF
2020: 
2021:         IF USED("cursor_4c_Dados")
2022:             USE IN cursor_4c_Dados
2023:         ENDIF
2024: 

