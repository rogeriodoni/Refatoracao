# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (1)
- [MADDCOLUNA-PARAMS] Chamada mAddColuna com 4 parametros (esperado: 3). Assinatura correta: mAddColuna(campo, mascara_ou_vazio, titulo). NAO passar largura ou tabela como parametro. Exemplo: loc_oBusca.mAddColuna('Codigos', '', 'Codigo')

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSIGIMPFU.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1993 linhas total):

*-- Linhas 6 a 191:
6: *
7: * FASE 3/8 - ESTRUTURA BASE
8: *   Entrega a "casca" da tela: a classe sobre FormBase, as propriedades
9: *   visuais transcritas do SCX, o Init/InicializarForm/Destroy e o container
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
29: *   TextBoxContaImpFu_4c (em classes\textboxgridlookup.PRG) instalada como
30: *   CurrentControl das duas colunas, o funil de validacao
31: *   (ValidarCelulaContaExec -> ResolverContaPorCodigo/ResolverContaPorNome), a
32: *   afordancia F4/F5 + DblClick por BINDEVENT e o picker de contas
33: *   (AbrirLookupConta/AbrirLookupContaExec).
34: *
35: * FASE 7/8 - EVENTOS DOS BOTOES
36: *   Liga e implementa o Click dos QUATRO botoes do legado:
37: *   VincularEventosBotoes (o BINDEVENT) + BtnImprimirClick (btnImprime, com o
38: *   guard "Nenhuma conta informada." e o LABEL FORM SigImpFu) +
39: *   BtnEncerrarClick (btnSair) + BtnInserirLinhaClick (SelTudo) +
40: *   BtnExcluirLinhaClick (apaga). O cabecalho da secao, mais abaixo, explica
41: *   por que NAO ha BtnIncluir/Alterar/Visualizar/ExcluirClick nesta tela.
42: *
43: *   NAO existe cnt_4c_BotoesAcao com Salvar/Cancelar: esta tela nao grava
44: *   registro em tabela nenhuma - ela monta uma lista em cursor local e manda
45: *   imprimir etiqueta. Os unicos botoes do legado sao os tres grupos ja
46: *   entregues na Fase 4 (Imprimir/Encerrar + Inserir + Excluir).
47: *
48: * LAYOUT FLAT (sem PageFrame) - NAO eh um CRUD
49: *   O SCX legado herda de "form" GENERICO (Parent: (raiz) / Class: form /
50: *   BaseClass: form) e NAO declara PageFrame nenhum na arvore de objetos:
51: *   os objetos de topo (grdCli, cntSombra, cntBotoes, apaga, SelTudo)
52: *   penduram DIRETO na Form, com coordenadas absolutas. Criar um PageFrame
53: *   aqui seria inventar estrutura que o legado nao tem (viola o PILAR 1),
54: *   e por isso NAO existe pgf_4c_* neste form - nem a compensacao +29 do
55: *   PageFrame.Top = -29 dos forms CRUD. Os Top/Left abaixo sao os do dump,
56: *   sem deslocamento.
57: *
58: *   O UNICO container do legado eh o cntSombra (a faixa cinza do cabecalho);
59: *   os demais objetos de topo sao Grid / CommandGroup / CommandButton soltos.
60: *==============================================================================
61: DEFINE CLASS FormSIGIMPFU AS FormBase
62: 
63:     *--------------------------------------------------------------------------
64:     * Propriedades visuais - transcritas EXATAMENTE do SIGIMPFU.SCX
65:     *   Height = 500 / Width = 800 / AutoCenter = .T. / BorderStyle = 2
66:     *   ControlBox = .F. / MaxButton = .F. / MinButton = .F. / TitleBar = 0
67:     *
68:     * WindowType / ShowWindow NAO vem do SCX: o legado herda o default do
69:     * baseclass "form" (WindowType = 0, modeless) e abre com "Do Form", que
70:     * guarda a referencia. No sistema novo o menu.prg abre com
71:     * CREATEOBJECT + variavel LOCAL + Show(); com WindowType = 0 o Show()
72:     * retornaria na hora, a variavel sairia de escopo e o form seria
73:     * destruido (a tela "pisca e some", sem erro e sem log). Por isso vale o
74:     * canonico do projeto: WindowType = 1 (modal) + ShowWindow = 1.
75:     * As propriedades que de fato trancam a tela (TitleBar = 0 /
76:     * ControlBox = .F.) essas sim sao transcritas - e ja implicam que a unica
77:     * saida eh o botao Encerrar (btnSair, Cancel = .T. no legado).
78:     *--------------------------------------------------------------------------
79:     Height      = 500
80:     Width       = 800
81:     AutoCenter  = .T.
82:     BorderStyle = 2
83:     TitleBar    = 0
84:     ControlBox  = .F.
85:     MaxButton   = .F.
86:     MinButton   = .F.
87:     ShowWindow  = 1
88:     WindowType  = 1
89:     FontName    = "Tahoma"
90:     FontSize    = 8
91: 
92:     *-- Caption do SCX: "Etiqueta de funcionarios" (acentuacao por CHR() - regra #4)
93:     Caption     = "Etiqueta de funcion" + CHR(225) + "rios"
94: 
95:     *--------------------------------------------------------------------------
96:     * Estado do formulario
97:     *--------------------------------------------------------------------------
98:     this_oBusinessObject = .NULL.
99:     this_cMensagemErro   = ""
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
119:     ENDPROC
120: 
121:     *==========================================================================
122:     * InicializarForm - chamado por FormBase.Init() via DODEFAULT()
123:     *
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
143: 
144:         TRY
145:             *-- Fundo da tela (SCX: Picture = ..\framework\imagens\new_background.jpg).
146:             *-- Caminho SEMPRE por gc_4c_CaminhoFramework - reconstruir a partir
147:             *-- de gc_4c_CaminhoBase produz path corrompido (falta o "..\").
148:             THIS.Picture = gc_4c_CaminhoFramework + "imagens\new_background.jpg"
149: 
150:             *-- Business Object das fases 1-2
151:             THIS.this_oBusinessObject = CREATEOBJECT("SIGIMPFUBO")
152: 
153:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
154:                 THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
155:                     "vel criar o objeto de neg" + CHR(243) + "cio SIGIMPFUBO."
156:                 MsgErro(THIS.this_cMensagemErro, "Erro")
157:                 loc_lContinuar = .F.
158:             ENDIF
159: 
160:             *-- Guarda de conexao (equivalente ao pnIdconn < 0 do legado).
161:             *-- Em modo de teste automatizado / validacao de UI nao ha conexao
162:             *-- SQL e a tela precisa abrir assim mesmo para ser inspecionada.
163:             IF loc_lContinuar
164:                 IF !((TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
165:                      (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI))
166:                     IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
167:                         MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
168:                                 "o com Servidor de Banco de Dados...", ;
169:                                 "Conex" + CHR(227) + "o")
170:                         loc_lContinuar = .F.
171:                     ENDIF
172:                 ENDIF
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

*-- Linhas 202 a 307:
202:                 *-- por cima dela nesta ordem.
203:                 THIS.ConfigurarBotoes()
204: 
205:                 THIS.TornarControlesVisiveis(THIS)
206: 
207:                 *-- Bind da grade no cursor da grade. Roda SEMPRE, inclusive em
208:                 *-- modo de teste: o cursor eh LOCAL (nenhum SQL aqui), e sem o
209:                 *-- bind a grade abre como um retangulo branco sem coluna.
210:                 IF !THIS.CarregarLista()
211:                     THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
212:                         "vel ligar a grade ao cursor de contas."
213:                     MsgErro(THIS.this_cMensagemErro, "Erro")
214:                     loc_lContinuar = .F.
215:                 ENDIF
216:             ENDIF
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
236: 
237:         RETURN loc_lSucesso
238:     ENDPROC
239: 
240:     *==========================================================================
241:     * ConfigurarPageFrame - estrutura fixa do topo da tela
242:     *
243:     * O nome do metodo segue a convencao do pipeline multi-fase (e dos demais
244:     * forms OPERACIONAIS do projeto), mas AQUI ELE NAO CRIA PAGEFRAME NENHUM:
245:     * o legado nao tem PageFrame (ver cabecalho deste arquivo). O que ele
246:     * monta eh o unico container do SCX - a faixa cinza do cabecalho - com os
247:     * dois labels sobrepostos que produzem o efeito de sombra.
248:     *
249:     * Transcrito do dump (coordenadas absolutas, sem compensacao):
250:     *   cntSombra  Top=0  Left=0  Width=800 Height=80 BackColor=100,100,100
251:     *              BorderWidth=0
252:     *   lblSombra  Top=18 Left=10 Width=769 Height=40 ForeColor=0,0,0
253:     *   lblTitulo  Top=17 Left=10 Width=769 Height=46 ForeColor=255,255,255
254:     *
255:     * Os dois labels sao Tahoma 18 bold, BackStyle = 0 (transparentes) e
256:     * Alignment = 0 (esquerda). O branco do lblTitulo esta CORRETO: ele fica
257:     * sobre container OPACO escuro (BackColor 100,100,100), que eh a excecao
258:     * legitima da regra de ForeColor de label.
259:     *
260:     * AutoSize = .F. EXPLICITO com Width E Height do dump: em Label criado por
261:     * AddObject o AutoSize eh no-op para a largura e, com WordWrap = .T.,
262:     * DESCARTA a Height - o que colapsaria a faixa do titulo.
263:     *
264:     * Caption vem de THIS.Caption, igual ao Init do legado, que sobrescreve em
265:     * runtime o "Cadastro de Testes" gravado no SCX.
266:     *==========================================================================
267:     PROTECTED PROCEDURE ConfigurarPageFrame()
268:         THIS.AddObject("cnt_4c_Sombra", "Container")
269: 
270:         WITH THIS.cnt_4c_Sombra
271:             .Top           = 0
272:             .Left          = 0
273:             .Width         = THIS.Width
274:             .Height        = 80
275:             .BackStyle     = 1
276:             .BackColor     = RGB(100, 100, 100)
277:             .BorderWidth   = 0
278:             .SpecialEffect = 0
279:             .Visible       = .T.
280:         ENDWITH
281: 
282:         THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
283:         WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
284:             .AutoSize      = .F.
285:             .Top           = 18
286:             .Left          = 10
287:             .Width         = 769
288:             .Height        = 40
289:             .FontName      = "Tahoma"
290:             .FontSize      = 18
291:             .FontBold      = .T.
292:             .FontUnderline = .F.
293:             .WordWrap      = .T.
294:             .Alignment     = 0
295:             .BackStyle     = 0
296:             .ForeColor     = RGB(0, 0, 0)
297:             .Caption       = THIS.Caption
298:             .Visible       = .T.
299:         ENDWITH
300: 
301:         THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
302:         WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
303:             .AutoSize    = .F.
304:             .Top         = 17
305:             .Left        = 10
306:             .Width       = 769
307:             .Height      = 46

*-- Linhas 363 a 406:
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
391: 
392:             *-- Grade editavel (o Grid propaga para as Column: vem ANTES delas)
393:             .ReadOnly          = .F.
394: 
395:             .Visible           = .T.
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

*-- Linhas 485 a 528:
485:     * Picture SEMPRE transcrita do dump e resolvida por gc_4c_CaminhoIcones -
486:     * arquivo inexistente nao da erro nenhum, o controle so fica sem icone.
487:     *==========================================================================
488:     PROTECTED PROCEDURE ConfigurarBotoes()
489:         THIS.AddObject("cmg_4c_Acoes", "CommandGroup")
490: 
491:         WITH THIS.cmg_4c_Acoes
492:             .ButtonCount = 2
493: 
494:             *-- Buttons(1) = btnSair do legado ("Encerrar", o da DIREITA)
495:             WITH .Buttons(1)
496:                 .Top           = 5
497:                 .Left          = 81
498:                 .Width         = 75
499:                 .Height        = 75
500:                 .FontName      = "Comic Sans MS"
501:                 .FontSize      = 8
502:                 .FontBold      = .T.
503:                 .FontItalic    = .T.
504:                 .WordWrap      = .T.
505:                 .AutoSize      = .F.
506:                 .Caption       = "Encerrar"
507:                 .Picture       = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
508:                 .Cancel        = .T.
509:                 .MousePointer  = 15
510:                 .ToolTipText   = "[Esc] Sair da Tela"
511:                 .SpecialEffect = 0
512:                 .ForeColor     = RGB(90, 90, 90)
513:                 .BackColor     = RGB(255, 255, 255)
514:                 .Themes        = .F.
515:                 .Visible       = .T.
516:             ENDWITH
517: 
518:             *-- Buttons(2) = btnImprime do legado ("Imprimir", o da ESQUERDA).
519:             *-- O "\<" da Caption eh o prefixo de tecla de acesso do VFP (Alt+I)
520:             *-- e esta transcrito literalmente do dump.
521:             WITH .Buttons(2)
522:                 .Top           = 5
523:                 .Left          = 5
524:                 .Width         = 75
525:                 .Height        = 75
526:                 .FontName      = "Comic Sans MS"
527:                 .FontSize      = 8
528:                 .FontBold      = .T.

*-- Linhas 603 a 922:
603: 
604:         *-- FASE 7/8: liga o Click de cada um dos quatro botoes ao seu handler.
605:         *-- Fica no FIM deste metodo porque os objetos tem de existir ANTES do
606:         *-- BINDEVENT - alvo inexistente estoura ja no proprio bind.
607:         THIS.VincularEventosBotoes()
608:     ENDPROC
609: 
610:     *==========================================================================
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
682:                     "Procedure: " + loc_oErro.Procedure, ;
683:                     "Erro em FormSIGIMPFU.CarregarLista")
684:         ENDTRY
685: 
686:         RETURN loc_lSucesso
687:     ENDPROC
688: 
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
728:     *
729:     * PUBLIC: eh o funil que os handlers das proximas fases chamam, e o
730:     * harness de teste tambem o alcanca de fora.
731:     *==========================================================================
732:     PROCEDURE RepintarGrade()
733:         LOCAL loc_lSucesso, loc_cCursor, loc_oErro
734: 
735:         loc_lSucesso = .F.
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
763:     * InstalarCelulasGrade / ObterCelulaConta / ValidarCelulaContaExec /
764:     * ResolverContaPorCodigo / ResolverContaPorNome / CelulaCodigoKeyPress /
765:     * CelulaNomeKeyPress / CelulaCodigoDblClick / CelulaNomeDblClick /
766:     * AbrirLookupConta / AbrirLookupContaExec, mais a classe
767:     * TextBoxContaImpFu_4c no fim de classes\textboxgridlookup.PRG.
768:     *==========================================================================
769: 
770:     *==========================================================================
771:     * InstalarCelulasGrade - poe TextBoxContaImpFu_4c como controle DESENHADO
772:     * pelas duas colunas da grade (regra #18) e liga F4/F5 e DblClick.
773:     *
774:     * POR QUE UM TEXTBOX PROPRIO, e nao BINDEVENT para tudo: a validacao do
775:     * legado mora no Valid de grdCli.Column1.Text1 / Column2.Text1, e
776:     * BINDEVENT em "Valid" de TextBox dentro de Column NAO dispara de forma
777:     * confiavel (regra #46) - so a classe garante que ele rode ao SAIR da
778:     * celula, que eh o momento do legado. Ja KeyPress e DblClick o BINDEVENT
779:     * alcanca normalmente, e por isso a afordancia F4/F5 + duplo clique fica
780:     * aqui (regra #3: o alvo do BINDEVENT tem de ser PUBLIC).
781:     *
782:     * NAO usar AfterRowColChange para validar celula: o nColIndex dele eh a
783:     * coluna de DESTINO, entao sair da coluna 1 entrega 2 e o lookup nunca
784:     * rodaria (regra #46).
785:     *
786:     * Tres propriedades andam juntas e cada uma falha de um jeito diferente:
787:     *   CurrentControl ausente -> a coluna continua desenhando o Text1 dela e
788:     *                             o controle NUNCA aparece
789:     *   Sparse = .T. (default) -> so aparece na linha ATIVA
790:     *   Column.ReadOnly = .T.  -> aparece e nao aceita clique
791:     * Column.ReadOnly vem DEPOIS do Grid.ReadOnly (que propaga para as colunas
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
811:     * copiar o Width em pixels para o MaxLength).
812:     *
813:     * A coluna eh alcancada por Columns(N) NUMERICO: passar o NOME estoura
814:     * "Invalid subscript reference" (regra #34).
815:     *==========================================================================
816:     PROCEDURE InstalarCelulasGrade()
817:         LOCAL loc_nCol, loc_oCol, loc_oCelula, loc_lNova, loc_lSucesso, loc_oErro
818: 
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
840:                         .Margin      = 0
841:                         .ForeColor   = RGB(0, 0, 0)
842:                         .BackColor   = RGB(255, 255, 255)
843:                         .Visible     = .T.
844:                     ENDWITH
845: 
846:                     *-- SO na criacao: religar empilha o handler
847:                     IF loc_lNova
848:                         IF loc_nCol = 1
849:                             BINDEVENT(loc_oCelula, "KeyPress", THIS, "CelulaCodigoKeyPress")
850:                             BINDEVENT(loc_oCelula, "DblClick", THIS, "CelulaCodigoDblClick")
851:                         ELSE
852:                             BINDEVENT(loc_oCelula, "KeyPress", THIS, "CelulaNomeKeyPress")
853:                             BINDEVENT(loc_oCelula, "DblClick", THIS, "CelulaNomeDblClick")
854:                         ENDIF
855:                     ENDIF
856: 
857:                     loc_oCol.CurrentControl = "txt_4c_CelConta"
858:                     loc_oCol.Sparse         = .F.
859:                     loc_oCol.ReadOnly       = .F.
860:                 ENDFOR
861: 
862:                 loc_lSucesso = .T.
863:             ENDIF
864:         CATCH TO loc_oErro
865:             THIS.this_cMensagemErro = loc_oErro.Message
866:             MsgErro(loc_oErro.Message + CHR(13) + ;
867:                     "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
868:                     "Erro em FormSIGIMPFU.InstalarCelulasGrade")
869:         ENDTRY
870: 
871:         RETURN loc_lSucesso
872:     ENDPROC
873: 
874:     *==========================================================================
875:     * ObterCelulaConta - devolve a celula instalada na coluna par_nColuna
876:     *
877:     * Os handlers de KeyPress/DblClick sao alvo de BINDEVENT e NAO recebem o
878:     * objeto que disparou o evento; cada um sabe de qual coluna veio pelo
879:     * proprio nome (Codigo = 1, Nome = 2) e pede a celula aqui. Devolve .NULL.
880:     * quando a celula ainda nao foi instalada, para o chamador nao estourar.
881:     *==========================================================================
882:     PROTECTED PROCEDURE ObterCelulaConta(par_nColuna)
883:         LOCAL loc_oCelula, loc_oCol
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
905:     *   Grupo = ''
906:     *   If Not Empty(This.Value)
907:     *       If Not fAcessoContas(Usuar, Grupo, 'C'|'D', This.Value, <cod>, <nome>)
908:     *           =Messagebox('Acesso Negado!!!', 0+48, '')
909:     *           This.Value = '' / <o outro campo>.Value = '' / Return .f.
910:     *       Endif
911:     *       replace Iclis With <cod>.Value / replace Rclis With <nome>.Value
912:     *       Select iclis, IdConta from SigCdCli where Iclis = '<valor>'
913:     *       replace IdConta with fAltBar2de5(ALLTRIM(TmpCli.iclis)) in crConta
914:     *   Else
915:     *       <o outro campo>.Value = ''
916:     *   EndIf
917:     *
918:     * Quem distingue a coluna eh this_cPapel, gravado pelo instalador.
919:     * O valor digitado esta em par_oTxt.Value - no Valid ele ainda NAO chegou
920:     * ao cursor (regra #46), entao ler o cursor aqui validaria o valor ANTIGO.
921:     *
922:     * "Grupo = ''" do legado eh o this_cGrupo do BO, que o Init ja deixa vazio

*-- Linhas 928 a 1580:
928:     * PUBLIC: eh chamado de FORA da classe (THISFORM.<metodo>, do Valid da
929:     * celula) - PROTECTED falharia em runtime (regra #51).
930:     *==========================================================================
931:     PROCEDURE ValidarCelulaContaExec(par_oTxt)
932:         LOCAL loc_lValido, loc_cValor, loc_cPapel, loc_oErro
933: 
934:         loc_lValido = .T.
935: 
936:         TRY
937:             IF VARTYPE(par_oTxt) = "O" AND VARTYPE(THIS.this_oBusinessObject) = "O"
938:                 loc_cValor = ALLTRIM(NVL(par_oTxt.Value, ""))
939:                 loc_cPapel = "COD"
940: 
941:                 IF PEMSTATUS(par_oTxt, "this_cPapel", 5)
942:                     loc_cPapel = UPPER(ALLTRIM(NVL(par_oTxt.this_cPapel, "COD")))
943:                 ENDIF
944: 
945:                 IF EMPTY(loc_cValor)
946:                     *-- ramo Else do legado: esvaziar um campo esvazia o par.
947:                     *-- A linha inteira eh zerada porque sem codigo nao ha
948:                     *-- barra, e sem barra a linha nao imprime (o filtro do
949:                     *-- .lbx eh "!Empty( idconta )"). LimparCampos eh o funil
950:                     *-- que faz as duas coisas: zera as DUAS celulas (como o
951:                     *-- legado, que escreve "" no campo irmao) e zera a linha.
952:                     THIS.LimparCampos()
953:                 ELSE
954:                     IF loc_cPapel == "DESC"
955:                         loc_lValido = THIS.ResolverContaPorNome(par_oTxt, loc_cValor)
956:                     ELSE
957:                         loc_lValido = THIS.ResolverContaPorCodigo(par_oTxt, loc_cValor)
958:                     ENDIF
959:                 ENDIF
960:             ENDIF
961:         CATCH TO loc_oErro
962:             THIS.this_cMensagemErro = loc_oErro.Message
963:             MsgErro(loc_oErro.Message + CHR(13) + ;
964:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
965:                     "Procedure: " + loc_oErro.Procedure, ;
966:                     "Erro em FormSIGIMPFU.ValidarCelulaContaExec")
967:         ENDTRY
968: 
969:         RETURN loc_lValido
970:     ENDPROC
971: 
972:     *==========================================================================
973:     * ResolverContaPorCodigo - celula "Codigo" (Column1/iclis)
974:     *
975:     * Ordem do legado: PRIMEIRO o acesso (fAcessoContas com pTip = 'C' sobre o
976:     * valor digitado), depois a consulta a SigCdCli. Acesso negado limpa o par
977:     * e devolve .F. - e aqui limpar EH fiel ao legado, que faz exatamente isso
978:     * ("This.Value = ''" mais o outro campo); a regra #50 (nunca apagar o
979:     * digitado) vale para "nao encontrei", nao para "acesso negado".
980:     *
981:     * Codigo que NAO existe cai no picker direto, sem MsgAviso e sem apagar o
982:     * digitado - que vira o filtro de prefixo da busca (regra #50).
983:     *==========================================================================
984:     PROTECTED PROCEDURE ResolverContaPorCodigo(par_oTxt, par_cCodigo)
985:         LOCAL loc_lValido, loc_oBO
986: 
987:         loc_lValido = .T.
988:         loc_oBO     = THIS.this_oBusinessObject
989: 
990:         IF !loc_oBO.ValidarAcessoConta(par_cCodigo)
991:             MsgAviso("Acesso Negado!!!", "Aten" + CHR(231) + CHR(227) + "o")
992:             *-- legado: "This.Value = ''" MAIS o campo irmao zerado. O funil
993:             *-- LimparCampos faz os dois e ainda zera o idconta da linha.
994:             THIS.LimparCampos()
995:             loc_lValido = .F.
996:         ELSE
997:             IF loc_oBO.BuscarContaPorCodigo(par_cCodigo)
998:                 *-- os tres REPLACE do legado (Iclis, Rclis e IdConta, esta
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
1018:     * indevido. Resolve-se nome -> codigo primeiro e valida-se o CODIGO, que eh
1019:     * a granularidade real do controle de acesso.
1020:     *
1021:     * Nome nao eh unico em SigCdCli: achando mais de um registro o BO devolve
1022:     * .F. e o desempate vai para o picker, em vez de escolher um sozinho.
1023:     *==========================================================================
1024:     PROTECTED PROCEDURE ResolverContaPorNome(par_oTxt, par_cNome)
1025:         LOCAL loc_lValido, loc_oBO
1026: 
1027:         loc_lValido = .T.
1028:         loc_oBO     = THIS.this_oBusinessObject
1029: 
1030:         IF loc_oBO.BuscarContaPorNome(par_cNome)
1031:             IF !loc_oBO.ValidarAcessoConta(loc_oBO.this_cIclis)
1032:                 MsgAviso("Acesso Negado!!!", "Aten" + CHR(231) + CHR(227) + "o")
1033:                 *-- legado: "This.Value = ''" MAIS o campo irmao zerado. O
1034:                 *-- funil LimparCampos faz os dois e zera o idconta da linha.
1035:                 THIS.LimparCampos()
1036:                 loc_lValido = .F.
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
1056:     * O guard de tecla eh OBRIGATORIO (regra #47): sem ele o picker subiria a
1057:     * CADA caractere digitado e o usuario nunca terminaria de digitar o codigo.
1058:     * F4 = 115, F5 = 116.
1059:     *==========================================================================
1060:     PROCEDURE CelulaCodigoKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1061:         IF INLIST(par_nKeyCode, 115, 116)
1062:             THIS.AbrirLookupConta(THIS.ObterCelulaConta(1))
1063:         ENDIF
1064:     ENDPROC
1065: 
1066:     PROCEDURE CelulaNomeKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1067:         IF INLIST(par_nKeyCode, 115, 116)
1068:             THIS.AbrirLookupConta(THIS.ObterCelulaConta(2))
1069:         ENDIF
1070:     ENDPROC
1071: 
1072:     *==========================================================================
1073:     * CelulaCodigoDblClick / CelulaNomeDblClick - duplo clique abre o picker
1074:     *
1075:     * Mesma afordancia do F4, pela outra ponta. Alvo de BINDEVENT -> PUBLIC.
1076:     *==========================================================================
1077:     PROCEDURE CelulaCodigoDblClick()
1078:         THIS.AbrirLookupConta(THIS.ObterCelulaConta(1))
1079:     ENDPROC
1080: 
1081:     PROCEDURE CelulaNomeDblClick()
1082:         THIS.AbrirLookupConta(THIS.ObterCelulaConta(2))
1083:     ENDPROC
1084: 
1085:     *==========================================================================
1086:     * AbrirLookupConta - FUNIL do picker de contas (as duas colunas)
1087:     *
1088:     * Guarda de reentrancia (regra #37/#47): o picker eh MODAL, tira o foco da
1089:     * celula e com isso pode redisparar o proprio evento que o abriu -
1090:     * empilhando um segundo dialogo. O corpo vive em AbrirLookupContaExec
1091:     * justamente para que a flag seja SEMPRE liberada, inclusive nos RETURN
1092:     * antecipados do corpo.
1093:     *
1094:     * PUBLIC: alcancado por BINDEVENT (KeyPress/DblClick) e pelos resolvedores.
1095:     *==========================================================================
1096:     PROCEDURE AbrirLookupConta(par_oTxt)
1097:         IF THIS.this_lEmLookupConta
1098:             RETURN .F.
1099:         ENDIF
1100: 
1101:         THIS.this_lEmLookupConta = .T.
1102:         THIS.AbrirLookupContaExec(par_oTxt)
1103:         THIS.this_lEmLookupConta = .F.
1104: 
1105:         RETURN .T.
1106:     ENDPROC
1107: 
1108:     *==========================================================================
1109:     * AbrirLookupContaExec - corpo do picker de SigCdCli (iclis / rclis)
1110:     *
1111:     * Substitui o modo LOOKUP de fAcessoContas() do legado (os dois ultimos
1112:     * argumentos, os TextBox), que o projeto proibe: aquele modo faz
1113:     * LIKE '%valor%' mais LOCATE e auto-preenche a celula com o PRIMEIRO
1114:     * registro que CONTEM o texto digitado, ou seja, escolhe a conta sozinho.
1115:     * Aqui quem lista eh o BO (BuscarContasLike), com LIKE 'valor%' de PREFIXO
1116:     * e queda para a lista completa quando o prefixo nao casa nada - para o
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
1136:     PROTECTED PROCEDURE AbrirLookupContaExec(par_oTxt)
1137:         LOCAL loc_oBO, loc_oBusca, loc_cValor, loc_cPapel, loc_cTipo
1138:         LOCAL loc_cCursor, loc_cCodigo, loc_cNome, loc_lOk, loc_oErro
1139: 
1140:         loc_lOk = .F.
1141: 
1142:         IF VARTYPE(par_oTxt) = "O" AND VARTYPE(THIS.this_oBusinessObject) = "O"
1143:             loc_oBO    = THIS.this_oBusinessObject
1144:             loc_cValor = ALLTRIM(NVL(par_oTxt.Value, ""))
1145:             loc_cPapel = "COD"
1146: 
1147:             IF PEMSTATUS(par_oTxt, "this_cPapel", 5)
1148:                 loc_cPapel = UPPER(ALLTRIM(NVL(par_oTxt.this_cPapel, "COD")))
1149:             ENDIF
1150: 
1151:             *-- "C" ordena por codigo, "D" por nome - mesma distincao dos dois
1152:             *-- Valid do legado.
1153:             loc_cTipo   = IIF(loc_cPapel == "DESC", "D", "C")
1154:             loc_cCursor = loc_oBO.this_cCursorBusca
1155: 
1156:             TRY
1157:                 IF loc_oBO.BuscarContasLike(loc_cTipo, loc_cValor)
1158:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1159: 
1160:                     IF VARTYPE(loc_oBusca) = "O"
1161:                         loc_oBusca.this_cCursorDestino  = loc_cCursor
1162:                         loc_oBusca.this_cCampoCodigo    = "iclis"
1163:                         loc_oBusca.this_cCampoDescricao = "rclis"
1164:                         loc_oBusca.this_cTitulo         = "Sele" + CHR(231) + ;
1165:                                                           CHR(227) + "o de Conta"
1166:                         loc_oBusca.mAddColuna("iclis", "", "C" + CHR(243) + "digo")
1167:                         loc_oBusca.mAddColuna("rclis", "", "Nome")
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
1194:                         "Procedure: " + loc_oErro.Procedure, ;
1195:                         "Erro em FormSIGIMPFU.AbrirLookupContaExec")
1196:             ENDTRY
1197: 
1198:             *-- cursor do picker eh descartavel: fechado SEMPRE, inclusive
1199:             *-- quando o usuario cancelou ou o CATCH disparou.
1200:             loc_oBO.FecharCursor(loc_cCursor)
1201:         ENDIF
1202: 
1203:         RETURN loc_lOk
1204:     ENDPROC
1205: 
1206:     *==========================================================================
1207:     * ===================== FASE 7/8 - EVENTOS DOS BOTOES =====================
1208:     *
1209:     * VincularEventosBotoes / BtnImprimirClick / BtnEncerrarClick /
1210:     * BtnInserirLinhaClick / BtnExcluirLinhaClick.
1211:     *
1212:     * Os QUATRO botoes do SIGIMPFU.SCX e o Click de cada um:
1213:     *
1214:     *   cntBotoes.btnImprime -> cmg_4c_Acoes.Buttons(2) -> BtnImprimirClick
1215:     *   cntBotoes.btnSair    -> cmg_4c_Acoes.Buttons(1) -> BtnEncerrarClick
1216:     *   SelTudo              -> cmd_4c_SelTudo          -> BtnInserirLinhaClick
1217:     *   apaga                -> cmd_4c_Apaga            -> BtnExcluirLinhaClick
1218:     *
1219:     * NAO existem BtnIncluirClick / BtnAlterarClick / BtnVisualizarClick /
1220:     * BtnExcluirClick aqui: esses quatro nomes sao a convencao da barra CRUD do
1221:     * frmcadastro, e este SCX herda de "form" PURO - nao declara Grupo_Op, nao
1222:     * tem pcEscolha e nao grava registro em tabela nenhuma (monta uma lista num
1223:     * cursor LOCAL e manda imprimir etiqueta). Criar esses handlers seria
1224:     * inventar botao que o legado nao tem (PILAR 1) ou entregar metodo vazio.
1225:     *
1226:     * Os nomes seguem a ACAO, nao o nome do objeto legado: "SelTudo" NAO
1227:     * seleciona tudo - ele acrescenta UMA linha em branco na grade. E o par
1228:     * Inserir/Excluir age sobre a LINHA da grade, nunca sobre um REGISTRO de
1229:     * tabela, dai o sufixo "Linha" nos dois.
1230:     *==========================================================================
1231: 
1232:     *==========================================================================
1233:     * VincularEventosBotoes - BINDEVENT do Click dos quatro botoes
1234:     *
1235:     * Botao de CommandGroup eh alcancado por Buttons(N) NUMERICO, e o indice eh
1236:     * o do dump (Command1 = btnSair, Command2 = btnImprime) - NAO a ordem em que
1237:     * eles aparecem na tela, porque btnImprime eh o da ESQUERDA (Left = 5).
1238:     *
1239:     * Chamado UMA VEZ, no fim de ConfigurarBotoes: religar o mesmo evento
1240:     * EMPILHA o handler e um unico clique dispararia a acao duas vezes.
1241:     *
1242:     * PROTECTED porque so ConfigurarBotoes o usa. Os HANDLERS, esses sim, sao
1243:     * PUBLIC: BINDEVENT para metodo PROTECTED falha em SILENCIO (regra #3), e o
1244:     * harness de teste tambem os chama de fora da classe.
1245:     *==========================================================================
1246:     PROTECTED PROCEDURE VincularEventosBotoes()
1247:         LOCAL loc_lSucesso, loc_oErro
1248: 
1249:         loc_lSucesso = .F.
1250: 
1251:         TRY
1252:             BINDEVENT(THIS.cmg_4c_Acoes.Buttons(1), "Click", THIS, "BtnEncerrarClick")
1253:             BINDEVENT(THIS.cmg_4c_Acoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
1254:             BINDEVENT(THIS.cmd_4c_SelTudo,          "Click", THIS, "BtnInserirLinhaClick")
1255:             BINDEVENT(THIS.cmd_4c_Apaga,            "Click", THIS, "BtnExcluirLinhaClick")
1256: 
1257:             loc_lSucesso = .T.
1258:         CATCH TO loc_oErro
1259:             THIS.this_cMensagemErro = loc_oErro.Message
1260:             MsgErro(loc_oErro.Message + CHR(13) + ;
1261:                     "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
1262:                     "Erro em FormSIGIMPFU.VincularEventosBotoes")
1263:         ENDTRY
1264: 
1265:         RETURN loc_lSucesso
1266:     ENDPROC
1267: 
1268:     *==========================================================================
1269:     * BtnImprimirClick - cntBotoes.btnImprime do legado
1270:     *
1271:     * Legado (btnImprime.Click), transcrito linha a linha:
1272:     *   Select crConta
1273:     *   Go top
1274:     *   Count for !Empty(iclis) to lnTotConta
1275:     *   If lnTotConta = 0
1276:     *       MessageBox("Nenhuma conta informada.",48,"Aviso")
1277:     *       Return .f.
1278:     *   EndIf
1279:     *   Label Form SigImpFu To Printer Prompt NoConsole
1280:     *
1281:     * A contagem eh do BO (ContarContas), que faz o MESMO COUNT - "COUNT ... IN
1282:     * <alias>" nao existe em VFP9, eh SELECT + COUNT. O guard de ZERO eh o do
1283:     * legado, com o MESMO texto e o MESMO icone (48 = MsgAviso).
1284:     *
1285:     * O criterio do guard (iclis preenchido) NAO eh o mesmo que decide o que sai
1286:     * impresso: a condicao de impressao gravada no SigImpFu.lbx eh
1287:     * "!Empty( idconta )", o CODIGO DE BARRAS. Uma linha com codigo digitado mas
1288:     * sem barra (lookup que nao achou a conta) entra na contagem e nao sai na
1289:     * etiqueta. A divergencia eh DO LEGADO e esta transcrita de proposito -
1290:     * "corrigi-la" mudaria o comportamento da tela (PILAR 1).
1291:     *
1292:     * NAO eh preciso forcar a gravacao da celula em edicao antes de contar: o
1293:     * clique no botao tira o foco da celula, o que dispara o Valid dela, e eh
1294:     * esse Valid que grava iclis/rclis/idconta no cursor - exatamente a sequencia
1295:     * do legado.
1296:     *
1297:     * LABEL FORM na forma BARE, igual ao legado. O arquivo eh achado porque
1298:     * gcCaminhoReports esta no SET PATH montado pelo config.prg (medido em
1299:     * 2026-11-18, Erro380); a forma com o caminho entre parenteses, que o projeto
1300:     * usa em REPORT FORM, nao tem equivalente medido em LABEL FORM. Quem da a
1301:     * mensagem util quando o .lbx falta eh o guard ObterCaminhoLabel() abaixo,
1302:     * que monta o caminho COMPLETO a partir de gc_4c_CaminhoReports - sem ele o
1303:     * VFP estouraria um erro cru que nao diz qual arquivo faltou.
1304:     *
1305:     * NOCONSOLE eh valido aqui porque o modo eh TO PRINTER PROMPT. Em LABEL FORM
1306:     * ele eh INCOMPATIVEL com PREVIEW ("PREVIEW clause is not allowed with
1307:     * OFF/NOCONSOLE or TO PRINT/FILE.", medido no Erro383) - esta tela nao tem
1308:     * previa, o legado manda direto para a impressora.
1309:     *
1310:     * Isolamento de locale em volta do LABEL FORM: os layouts legado Fortyus
1311:     * foram desenhados com SET POINT TO "." e REPORTBEHAVIOR 80. A restauracao
1312:     * fica FORA do TRY de proposito - se o LABEL FORM abortar no meio, eh
1313:     * justamente quando o locale ficaria trocado para o resto da sessao.
1314:     * SET("REPORTBEHAVIOR") ja devolve NUMERICO: VAL() nele dispara o erro 11.
1315:     *
1316:     * O menu principal NAO precisa ser refeito aqui: quem corrompe o _MSYSMENU
1317:     * eh o _MREPORT da PREVIA, e este caminho nao abre previa nenhuma.
1318:     *
1319:     * RETURN unico, DEPOIS do ENDTRY (regra #1) - os caminhos de recusa saem
1320:     * pela flag loc_lProsseguir.
1321:     *
1322:     * PUBLIC - alvo de BINDEVENT (regra #3).
1323:     *==========================================================================
1324:     PROCEDURE BtnImprimirClick()
1325:         LOCAL loc_lSucesso, loc_lProsseguir, loc_nTotal, loc_cLabel, loc_cCursor
1326:         LOCAL loc_cPointOrig, loc_cSepOrig, loc_nBehaviorOrig, loc_oErro
1327: 
1328:         loc_lSucesso    = .F.
1329:         loc_lProsseguir = .T.
1330:         loc_cCursor     = ""
1331: 
1332:         IF VARTYPE(THIS.this_oBusinessObject) != "O"
1333:             MsgErro("O objeto de neg" + CHR(243) + "cio n" + CHR(227) + "o est" + ;
1334:                     CHR(225) + " dispon" + CHR(237) + "vel.", "Imprimir")
1335:             loc_lProsseguir = .F.
1336:         ENDIF
1337: 
1338:         *-- Guard do legado: nada a imprimir aborta ANTES de chamar a impressora
1339:         IF loc_lProsseguir
1340:             loc_nTotal = THIS.this_oBusinessObject.ContarContas()
1341: 
1342:             IF loc_nTotal = 0
1343:                 MsgAviso("Nenhuma conta informada.", "Aviso")
1344:                 loc_lProsseguir = .F.
1345:             ENDIF
1346:         ENDIF
1347: 
1348:         *-- Existencia do .lbx, com o nome do arquivo na mensagem
1349:         IF loc_lProsseguir
1350:             loc_cLabel = THIS.this_oBusinessObject.ObterCaminhoLabel()
1351: 
1352:             IF EMPTY(loc_cLabel)
1353:                 MsgErro(THIS.this_oBusinessObject.this_cMensagemErro, "Imprimir")
1354:                 loc_lProsseguir = .F.
1355:             ENDIF
1356:         ENDIF
1357: 
1358:         *-- O .lbx le a WORK AREA CORRENTE: as expressoes dele sao "iclis",
1359:         *-- "rclis" e "idconta" SEM prefixo de alias (medido no .LBT), entao o
1360:         *-- cursor da grade tem de estar aberto E selecionado.
1361:         IF loc_lProsseguir
1362:             loc_cCursor = THIS.this_oBusinessObject.this_cCursorContas
1363: 
1364:             IF !USED(loc_cCursor)
1365:                 MsgErro("O cursor da grade de contas n" + CHR(227) + "o est" + ;
1366:                         CHR(225) + " aberto.", "Imprimir")
1367:                 loc_lProsseguir = .F.
1368:             ENDIF
1369:         ENDIF
1370: 
1371:         IF loc_lProsseguir
1372:             loc_cPointOrig    = SET("POINT")
1373:             loc_cSepOrig      = SET("SEPARATOR")
1374:             loc_nBehaviorOrig = SET("REPORTBEHAVIOR")
1375: 
1376:             TRY
1377:                 SELECT (loc_cCursor)
1378:                 GO TOP IN (loc_cCursor)
1379: 
1380:                 SET POINT TO "."
1381:                 SET SEPARATOR TO ","
1382:                 SET REPORTBEHAVIOR 80
1383: 
1384:                 LABEL FORM SigImpFu TO PRINTER PROMPT NOCONSOLE
1385: 
1386:                 loc_lSucesso = .T.
1387:             CATCH TO loc_oErro
1388:                 THIS.this_cMensagemErro = loc_oErro.Message
1389:                 MsgErro(loc_oErro.Message + CHR(13) + ;
1390:                         "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1391:                         "Procedure: " + loc_oErro.Procedure, ;
1392:                         "Erro em FormSIGIMPFU.BtnImprimirClick")
1393:             ENDTRY
1394: 
1395:             SET POINT TO (loc_cPointOrig)
1396:             SET SEPARATOR TO (loc_cSepOrig)
1397:             SET REPORTBEHAVIOR (loc_nBehaviorOrig)
1398: 
1399:             *-- O COUNT e o LABEL FORM varrem o cursor inteiro e deixam o
1400:             *-- ponteiro em EOF; a grade esta ligada a ESSE mesmo cursor, entao
1401:             *-- sem repintar ela fica exibindo linha vazia. Aqui o funil
1402:             *-- RepintarGrade (GO TOP + Refresh) eh o certo - o legado tambem
1403:             *-- deixa a grade no topo ("Go top").
1404:             THIS.RepintarGrade()
1405:         ENDIF
1406: 
1407:         RETURN loc_lSucesso
1408:     ENDPROC
1409: 
1410:     *==========================================================================
1411:     * BtnEncerrarClick - cntBotoes.btnSair do legado
1412:     *
1413:     * Legado (btnSair.Click): Thisform.Release()
1414:     *
1415:     * Unica saida da tela: o SCX tem TitleBar = 0 e ControlBox = .F., e este
1416:     * botao eh o Cancel = .T. do grupo, isto eh, ESC tambem cai nele.
1417:     *
1418:     * SEM TRY/CATCH de proposito: Release() DESTROI o form, entao um CATCH
1419:     * rodaria sobre objeto ja morto - e nao ha aqui nada que possa falhar.
1420:     *
1421:     * PUBLIC - alvo de BINDEVENT (regra #3).
1422:     *==========================================================================
1423:     PROCEDURE BtnEncerrarClick()
1424:         THIS.Release()
1425:     ENDPROC
1426: 
1427:     *==========================================================================
1428:     * BtnInserirLinhaClick - SelTudo do legado ("Inserir", ao lado da grade)
1429:     *
1430:     * Legado (SelTudo.Click):
1431:     *   Select crConta
1432:     *   Locate For Iclis = " "
1433:     *   If Eof() / Append Blank / Endif
1434:     *   Thisform.GrdCli.Column1.SetFocus()
1435:     *
1436:     * O LOCATE + APPEND esta no BO (AdicionarLinhaConta), que reaproveita a
1437:     * linha em branco quando ja existe uma e so anexa quando nao ha nenhuma -
1438:     * por isso clicar varias vezes nao enche a grade de linhas vazias.
1439:     *
1440:     * Refresh DIRETO, e NAO THIS.RepintarGrade(): o funil faz GO TOP, e aqui o
1441:     * ponteiro tem de FICAR na linha em branco recem-localizada/criada - eh nela
1442:     * que o SetFocus poe o usuario para digitar. Rebobinar a grade jogaria o
1443:     * cursor na linha 1 e o usuario digitaria POR CIMA da primeira conta.
1444:     *
1445:     * SetFocus na Column1, igual ao legado: a coluna do CODIGO eh por onde o
1446:     * fluxo comeca (o Valid dela resolve o nome e o codigo de barras).
1447:     *
1448:     * PUBLIC - alvo de BINDEVENT (regra #3).
1449:     *==========================================================================
1450:     PROCEDURE BtnInserirLinhaClick()
1451:         LOCAL loc_lSucesso, loc_oErro
1452: 
1453:         loc_lSucesso = .F.
1454: 
1455:         TRY
1456:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
1457:                 MsgErro("O objeto de neg" + CHR(243) + "cio n" + CHR(227) + "o est" + ;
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
1479:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1480:                     "Procedure: " + loc_oErro.Procedure, ;
1481:                     "Erro em FormSIGIMPFU.BtnInserirLinhaClick")
1482:         ENDTRY
1483: 
1484:         RETURN loc_lSucesso
1485:     ENDPROC
1486: 
1487:     *==========================================================================
1488:     * BtnExcluirLinhaClick - apaga do legado ("Excluir", ao lado da grade)
1489:     *
1490:     * Legado (apaga.Click):
1491:     *   Select crConta
1492:     *   If Eof() Or Bof() / Return / Endif
1493:     *   Select crConta
1494:     *   Delete
1495:     *   Thisform.GrdCli.Refresh()
1496:     *
1497:     * Apaga a LINHA da grade, nunca um REGISTRO de tabela: esta tela nao
1498:     * persiste nada - SigCdCli eh so CONSULTADA, para resolver codigo/nome.
1499:     *
1500:     * A guarda "If Eof() Or Bof() / Return" fica dentro de ExcluirLinhaAtual,
1501:     * que nesse caso devolve .F. SEM mensagem - igual ao Return mudo do legado.
1502:     * Por isso o .F. daqui nao gera aviso: "nao ha linha para apagar" nao eh
1503:     * erro.
1504:     *
1505:     * Refresh DIRETO, e NAO THIS.RepintarGrade(): o legado fecha com
1506:     * "GrdCli.Refresh()" e SEM "Go top", mantendo o usuario na regiao da grade
1507:     * em que ele estava trabalhando.
1508:     *
1509:     * PUBLIC - alvo de BINDEVENT (regra #3).
1510:     *==========================================================================
1511:     PROCEDURE BtnExcluirLinhaClick()
1512:         LOCAL loc_lSucesso, loc_cCursor, loc_oErro
1513: 
1514:         loc_lSucesso = .F.
1515: 
1516:         TRY
1517:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
1518:                 MsgErro("O objeto de neg" + CHR(243) + "cio n" + CHR(227) + "o est" + ;
1519:                         CHR(225) + " dispon" + CHR(237) + "vel.", "Excluir")
1520:             ELSE
1521:                 loc_cCursor = THIS.this_oBusinessObject.this_cCursorContas
1522: 
1523:                 IF !USED(loc_cCursor)
1524:                     MsgErro("O cursor da grade de contas n" + CHR(227) + "o est" + ;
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
1545:     ENDPROC
1546: 
1547:     *==========================================================================
1548:     * ================= FASE 8/8 - CONSOLIDACAO FINAL =========================
1549:     *
1550:     * Fecha a migracao com os metodos de apoio que o restante da tela usa como
1551:     * FUNIL: a transferencia tela <-> Business Object (FormParaBO/BOParaForm),
1552:     * a limpeza do par de celulas (LimparCampos), o controle de editabilidade
1553:     * da grade (HabilitarCampos), a reposicao de estado (AjustarBotoesPorModo)
1554:     * e o caminho de Cancelar/[Esc] (BtnCancelarClick).
1555:     *
1556:     * O QUE ESTA TELA NAO TEM, e por que nao se inventa aqui:
1557:     *
1558:     *   BtnSalvarClick / BtnConfirmarClick - esta tela NAO PERSISTE NADA. O
1559:     *   legado nao tem btnSalvar, btnGravar nem mGravaDados: SigCdCli eh
1560:     *   apenas CONSULTADA (para resolver codigo -> nome -> codigo de barras) e
1561:     *   a lista montada vive num cursor LOCAL, que termina junto com a tela. O
1562:     *   botao de acao do legado eh o btnImprime, cujo handler
1563:     *   (BtnImprimirClick) ja foi entregue na Fase 7.
1564:     *
1565:     *   BtnBuscarClick - nao ha botao de busca no dump. A busca de conta desta
1566:     *   tela eh o picker das CELULAS da grade, acionado por F4/F5, duplo clique
1567:     *   ou codigo nao encontrado, e seu funil (AbrirLookupConta) ja foi
1568:     *   entregue na Fase 6.
1569:     *
1570:     *   BtnIncluirClick / BtnAlterarClick / BtnVisualizarClick /
1571:     *   BtnExcluirClick - o conjunto CRUD de cadastro nao existe neste SCX. O
1572:     *   que existe sao os dois botoes de LINHA DE GRADE (SelTudo = inserir
1573:     *   linha, apaga = excluir linha), cujos handlers tem o nome da acao real
1574:     *   que executam - BtnInserirLinhaClick / BtnExcluirLinhaClick, Fase 7.
1575:     *==========================================================================
1576: 
1577:     *==========================================================================
1578:     * FormParaBO - leva a linha em edicao da grade para o Business Object
1579:     *
1580:     * Eh a transcricao dos REPLACE que o Valid das duas colunas do legado faz,

*-- Linhas 1606 a 1993:
1606:     *
1607:     * RETURN unico, DEPOIS do ENDTRY (regra #1).
1608:     *==========================================================================
1609:     PROTECTED PROCEDURE FormParaBO()
1610:         LOCAL loc_lSucesso, loc_oBO, loc_cCursor, loc_oCelCod, loc_oCelNome
1611:         LOCAL loc_cCodigo, loc_cNome, loc_oErro
1612: 
1613:         loc_lSucesso = .F.
1614: 
1615:         TRY
1616:             loc_oBO = THIS.this_oBusinessObject
1617: 
1618:             IF VARTYPE(loc_oBO) = "O"
1619:                 loc_cCursor = loc_oBO.this_cCursorContas
1620: 
1621:                 IF USED(loc_cCursor)
1622:                     *-- Ponto de partida: o que JA esta gravado na linha
1623:                     *-- corrente. Cobre a coluna que o usuario nao editou.
1624:                     loc_oBO.CarregarDoCursor(loc_cCursor)
1625: 
1626:                     loc_cCodigo = ALLTRIM(loc_oBO.this_cIclis)
1627:                     loc_cNome   = ALLTRIM(loc_oBO.this_cRclis)
1628: 
1629:                     *-- O DIGITADO prevalece (legado: .Value dos TextBox)
1630:                     loc_oCelCod  = THIS.ObterCelulaConta(1)
1631:                     loc_oCelNome = THIS.ObterCelulaConta(2)
1632: 
1633:                     IF VARTYPE(loc_oCelCod) = "O"
1634:                         loc_cCodigo = ALLTRIM(NVL(loc_oCelCod.Value, ""))
1635:                     ENDIF
1636: 
1637:                     IF VARTYPE(loc_oCelNome) = "O"
1638:                         loc_cNome = ALLTRIM(NVL(loc_oCelNome.Value, ""))
1639:                     ENDIF
1640: 
1641:                     *-- Os tres REPLACE do legado (iclis, rclis e idconta)
1642:                     loc_lSucesso = loc_oBO.GravarLinhaConta(loc_cCodigo, loc_cNome)
1643: 
1644:                     IF !loc_lSucesso AND !EMPTY(loc_oBO.this_cMensagemErro)
1645:                         MsgErro(loc_oBO.this_cMensagemErro, "Grade de contas")
1646:                     ENDIF
1647:                 ELSE
1648:                     THIS.this_cMensagemErro = "Cursor da grade n" + CHR(227) + ;
1649:                         "o est" + CHR(225) + " aberto."
1650:                 ENDIF
1651:             ENDIF
1652:         CATCH TO loc_oErro
1653:             THIS.this_cMensagemErro = loc_oErro.Message
1654:             MsgErro(loc_oErro.Message + CHR(13) + ;
1655:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1656:                     "Procedure: " + loc_oErro.Procedure, ;
1657:                     "Erro em FormSIGIMPFU.FormParaBO")
1658:         ENDTRY
1659: 
1660:         RETURN loc_lSucesso
1661:     ENDPROC
1662: 
1663:     *==========================================================================
1664:     * BOParaForm - traz a linha corrente do cursor de volta para as celulas
1665:     *
1666:     * Reciproco do FormParaBO, e tambem transcricao do legado: o Valid das duas
1667:     * colunas escreve nos DOIS TextBox depois de resolver a conta
1668:     *   ThisForm.grdCli.column1.text1.Value = ...
1669:     *   ThisForm.grdCli.column2.text1.Value = ...
1670:     * que eh o que a fAcessoContas em modo lookup fazia por conta propria.
1671:     *
1672:     * Quem LE a linha eh o BO (CarregarDoCursor) - este metodo so ESPELHA as
1673:     * propriedades resultantes nas celulas e repinta a grade.
1674:     *
1675:     * Escrever .Value numa celula que eh o CurrentControl da coluna GRAVA no
1676:     * cursor, porque ela esta ligada ao ControlSource. Aqui isso eh inofensivo
1677:     * e proposital: o valor escrito acabou de ser LIDO dessa MESMA linha, entao
1678:     * o cursor recebe de volta o que ja tinha. Eh por essa razao que
1679:     * InstalarCelulasGrade, que roda ANTES de haver linha em foco, nunca toca
1680:     * em .Value.
1681:     *
1682:     * PROTECTED pelo mesmo motivo do FormParaBO: o hook ja eh PROTECTED em
1683:     * FormBase e isso PREVALECE sobre o override (regra #51). Quem aciona eh
1684:     * FormBase.Cancelar() e os metodos deste proprio form.
1685:     *==========================================================================
1686:     PROTECTED PROCEDURE BOParaForm()
1687:         LOCAL loc_lSucesso, loc_oBO, loc_cCursor, loc_oCelCod, loc_oCelNome
1688:         LOCAL loc_oErro
1689: 
1690:         loc_lSucesso = .F.
1691: 
1692:         TRY
1693:             loc_oBO = THIS.this_oBusinessObject
1694: 
1695:             IF VARTYPE(loc_oBO) = "O"
1696:                 loc_cCursor = loc_oBO.this_cCursorContas
1697: 
1698:                 IF USED(loc_cCursor)
1699:                     IF loc_oBO.CarregarDoCursor(loc_cCursor)
1700:                         loc_oCelCod  = THIS.ObterCelulaConta(1)
1701:                         loc_oCelNome = THIS.ObterCelulaConta(2)
1702: 
1703:                         IF VARTYPE(loc_oCelCod) = "O"
1704:                             loc_oCelCod.Value = loc_oBO.this_cIclis
1705:                         ENDIF
1706: 
1707:                         IF VARTYPE(loc_oCelNome) = "O"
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
1728:         ENDTRY
1729: 
1730:         RETURN loc_lSucesso
1731:     ENDPROC
1732: 
1733:     *==========================================================================
1734:     * LimparCampos - zera o PAR de celulas e a linha corrente da grade
1735:     *
1736:     * Legado (ramo de acesso negado e ramo Else do Valid das duas colunas):
1737:     *   This.Value = ""
1738:     *   ThisForm.grdCli.column<N>.text1.Value = ""
1739:     * e, no novo sistema, tambem o idconta da linha - sem codigo nao ha barra,
1740:     * e sem barra a linha nao sai impressa (a condicao do SigImpFu.lbx eh
1741:     * "!Empty( idconta )").
1742:     *
1743:     * As celulas vem ANTES do LimparLinhaConta, na ordem do legado: elas estao
1744:     * ligadas ao ControlSource, entao escrever "" nelas ja propaga para
1745:     * iclis/rclis; o LimparLinhaConta fecha zerando tambem o idconta, que nao
1746:     * tem celula na tela.
1747:     *
1748:     * NAO apaga linha da grade nem registro de tabela: quem exclui a LINHA eh
1749:     * BtnExcluirLinhaClick (apaga do legado).
1750:     *
1751:     * PROTECTED pelo mesmo motivo do FormParaBO: o hook ja eh PROTECTED em
1752:     * FormBase e isso PREVALECE sobre o override (regra #51). Eh o FUNIL de
1753:     * limpeza do par: alem de FormBase.Novo()/Excluir(), quem aciona sao os
1754:     * tres pontos do Valid das celulas que o legado limpa - o ramo Else
1755:     * (campo esvaziado) e os dois ramos de "Acesso Negado!!!".
1756:     *==========================================================================
1757:     PROTECTED PROCEDURE LimparCampos()
1758:         LOCAL loc_lSucesso, loc_oBO, loc_oCelCod, loc_oCelNome, loc_oErro
1759: 
1760:         loc_lSucesso = .F.
1761: 
1762:         TRY
1763:             loc_oBO = THIS.this_oBusinessObject
1764: 
1765:             loc_oCelCod  = THIS.ObterCelulaConta(1)
1766:             loc_oCelNome = THIS.ObterCelulaConta(2)
1767: 
1768:             IF VARTYPE(loc_oCelCod) = "O"
1769:                 loc_oCelCod.Value = ""
1770:             ENDIF
1771: 
1772:             IF VARTYPE(loc_oCelNome) = "O"
1773:                 loc_oCelNome.Value = ""
1774:             ENDIF
1775: 
1776:             IF VARTYPE(loc_oBO) = "O"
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
1797:     * HabilitarCampos - liga/desliga a edicao da grade
1798:     *
1799:     * A UNICA superficie editavel desta tela sao as duas colunas da grade (o
1800:     * SCX nao tem TextBox fora dela), entao o metodo age sobre o Grid, sobre as
1801:     * duas Column e sobre a celula instalada em cada uma.
1802:     *
1803:     * ORDEM OBRIGATORIA: Grid.ReadOnly ANTES de Column.ReadOnly - o do Grid
1804:     * PROPAGA para as colunas e sobrescreveria o que fosse posto antes dele.
1805:     *
1806:     * Os DOIS botoes avulsos (cmd_4c_SelTudo / cmd_4c_Apaga) NAO entram aqui:
1807:     * sao so-icone (Caption vazia no dump) e CommandButton so-icone com
1808:     * .Enabled = .F. deixa de desenhar o icone, virando um retangulo branco.
1809:     * Os botoes da barra de acao (Imprimir / Encerrar) tambem nao: o legado
1810:     * nunca os desabilita - a recusa do Imprimir eh o guard "Nenhuma conta
1811:     * informada." DENTRO do Click, e o Encerrar eh a unica saida da tela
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
1848:                     "Procedure: " + loc_oErro.Procedure, ;
1849:                     "Erro em FormSIGIMPFU.HabilitarCampos")
1850:         ENDTRY
1851: 
1852:         RETURN loc_lSucesso
1853:     ENDPROC
1854: 
1855:     *==========================================================================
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
1875:         loc_lSucesso = .F.
1876: 
1877:         TRY
1878:             THIS.this_cModoAtual = "INCLUIR"
1879:             loc_lSucesso = THIS.HabilitarCampos(.T.)
1880:         CATCH TO loc_oErro
1881:             THIS.this_cMensagemErro = loc_oErro.Message
1882:             MsgErro(loc_oErro.Message + CHR(13) + ;
1883:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1884:                     "Procedure: " + loc_oErro.Procedure, ;
1885:                     "Erro em FormSIGIMPFU.AjustarBotoesPorModo")
1886:         ENDTRY
1887: 
1888:         RETURN loc_lSucesso
1889:     ENDPROC
1890: 
1891:     *==========================================================================
1892:     * BtnCancelarClick - caminho de Cancelar/[Esc] da tela
1893:     *
1894:     * No legado o Cancelar NAO eh um botao proprio: o btnSair do cntBotoes vem
1895:     * com "Command1.Cancel = .T." e ToolTipText "[Esc] Sair da Tela", ou seja, a
1896:     * tecla Esc cai nele e o Click dele eh "Thisform.Release()". Cancelar e
1897:     * Encerrar sao, nesta tela, a MESMA acao - por isso este metodo delega ao
1898:     * handler ja entregue na Fase 7 em vez de duplicar a logica, mantendo uma
1899:     * unica porta de saida.
1900:     *
1901:     * Nao existe aqui o "cancelar edicao" dos cadastros: esta tela nao abre
1902:     * registro para edicao e nao grava nada em tabela - a lista montada vive num
1903:     * cursor LOCAL, que o Destroy fecha junto com o form - logo, nao existe
1904:     * gravacao em aberto que pudesse ser desfeita.
1905:     *
1906:     * PUBLIC: chamado de fora pelo harness de teste (regra #51).
1907:     *==========================================================================
1908:     PROCEDURE BtnCancelarClick()
1909:         THIS.BtnEncerrarClick()
1910:     ENDPROC
1911: 
1912:     *==========================================================================
1913:     * TornarControlesVisiveis - AddObject cria todo controle com Visible = .F.
1914:     *
1915:     * Percorre recursivamente containers e PageFrames. Esta tela NAO tem
1916:     * container que nasce oculto no legado (nenhum objeto do SIGIMPFU.SCX
1917:     * declara Visible = .F.), entao nao ha lista de excecao a filtrar.
1918:     *
1919:     * Recebe o container como PARAMETRO (nunca sem argumento).
1920:     *==========================================================================
1921:     PROCEDURE TornarControlesVisiveis(par_oContainer)
1922:         LOCAL loc_nI, loc_nP, loc_oObjeto, loc_lSucesso
1923: 
1924:         loc_lSucesso = .F.
1925: 
1926:         IF VARTYPE(par_oContainer) = "O" AND PEMSTATUS(par_oContainer, "ControlCount", 5)
1927:             FOR loc_nI = 1 TO par_oContainer.ControlCount
1928:                 loc_oObjeto = par_oContainer.Controls(loc_nI)
1929: 
1930:                 IF VARTYPE(loc_oObjeto) = "O"
1931:                     IF PEMSTATUS(loc_oObjeto, "Visible", 5)
1932:                         loc_oObjeto.Visible = .T.
1933:                     ENDIF
1934: 
1935:                     *-- PageFrame expoe os filhos por Pages(), nao por Controls()
1936:                     IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
1937:                         FOR loc_nP = 1 TO loc_oObjeto.PageCount
1938:                             THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
1939:                         ENDFOR
1940:                     ELSE
1941:                         IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
1942:                             THIS.TornarControlesVisiveis(loc_oObjeto)
1943:                         ENDIF
1944:                     ENDIF
1945:                 ENDIF
1946:             ENDFOR
1947: 
1948:             loc_lSucesso = .T.
1949:         ENDIF
1950: 
1951:         RETURN loc_lSucesso
1952:     ENDPROC
1953: 
1954:     *==========================================================================
1955:     * Destroy - libera o cursor da grade e o Business Object
1956:     *
1957:     * Ordem obrigatoria: desfazer o bind da grade ANTES de fechar o alias,
1958:     * senao o Grid fica apontando para alias morto. O cursor da grade eh
1959:     * fechado aqui (e nao no BO) justamente porque quem o tem ligado eh o
1960:     * Grid deste form.
1961:     *
1962:     * DODEFAULT() na ULTIMA linha: FormBase.Destroy() refaz os popups de
1963:     * _MSYSMENU, que o VFP9 deixa com cache visual corrompido depois de todo
1964:     * form modal - sem isso o menu principal abre com "menos telas".
1965:     *==========================================================================
1966:     PROCEDURE Destroy()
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
1987:             THIS.this_oBusinessObject = .NULL.
1988:         ENDIF
1989: 
1990:         DODEFAULT()
1991:     ENDPROC
1992: 
1993: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SIGIMPFUBO.prg):
*==============================================================================
* SIGIMPFUBO.prg - Business Object para SIGIMPFU (Etiqueta de Funcionarios)
*
* Form OPERACIONAL: o usuario monta uma lista de contas/funcionarios numa grade
* editavel e manda imprimir etiquetas com codigo de barras (LABEL FORM).
*
* Tabela principal (UNICA acessada remotamente): SigCdCli
*   emps     char(3)        NOT NULL
*   grupos   char(10)       NOT NULL
*   iclis    char(10)       NOT NULL  <- PK, codigo da conta/funcionario
*   rclis    char(50)       NOT NULL  <- nome/razao
*   idconta  numeric(10,0)  NOT NULL
*
* IMPORTANTE - o legado NAO grava nada: todo Insert/Delete/Replace do
* SIGIMPFU.SCX tem por destino o cursor LOCAL crConta (Create Cursor no Init);
* o unico acesso remoto eh o Select de SigCdCli no Valid das duas colunas da
* grade. Por isso este BO NAO sobrescreve Inserir()/Atualizar()/
* ExecutarExclusao() - o comportamento herdado de BusinessBase (recusar a
* operacao e reportar pelo ExibirFalha do Salvar) ja eh o correto, e inventar
* INSERT/UPDATE aqui violaria a regra #22 do CLAUDE.md (a lista de colunas vem
* do schema, nunca de adivinhacao).
*
* CONTRATO DO CURSOR DA GRADE (regra: FRX/LBX alias eh contrato)
*   O arquivo de etiqueta SigImpFu.lbx referencia os campos SEM qualificar o
*   alias - medido no .LBT: "rclis", "iclis", "idconta" e a condicao de
*   impressao "!Empty( idconta )". Logo o cursor que a grade usa TEM de expor
*   exatamente esses tres nomes de campo, e o LABEL FORM roda sobre o alias
*   que estiver SELECTed. Nomes diferentes fazem a etiqueta sair em branco.
*
* CODIGO DE BARRAS
*   O legado grava em crConta.IdConta o retorno de fAltBar2de5(ALLTRIM(iclis))
*   - ou seja, o codigo de barras eh gerado a partir do CODIGO DA CONTA
*   (iclis), e NAO da coluna idconta de SigCdCli (que o Select traz mas o
*   legado descarta). Transcrito literalmente, sem reescrever.
*   fAltBar2de5() (utils\functions.prg) devolve "(" + digitos + ")", o que pode
*   passar de 10 caracteres para codigos longos: o cursor da grade declara o
*   campo idconta com folga para nao truncar a barra em silencio.
*==============================================================================
SET SAFETY OFF
SET RESOURCE OFF

DEFINE CLASS SIGIMPFUBO AS BusinessBase

    *--------------------------------------------------------------------------
    * Propriedades da entidade - colunas de SigCdCli lidas pelo form
    * (nomes espelhando as colunas do banco, inclusive o sufixo "s")
    *--------------------------------------------------------------------------
    this_cIclis      = ""    && iclis char(10) - codigo da conta/funcionario (PK)
    this_cRclis      = ""    && rclis char(50) - nome/razao da conta
    this_cIdConta    = ""    && codigo de barras: fAltBar2de5(ALLTRIM(iclis))

    *--------------------------------------------------------------------------
    * Parametros de controle de acesso (fAcessoContas do Framework legado)
    * O legado faz "Grupo = ''" ANTES de cada chamada, ou seja consulta sem
    * restringir grupo contabil - transcrito como string vazia de proposito.
    *--------------------------------------------------------------------------
    this_cUsuario    = ""    && Usuar - usuario logado (gc_4c_UsuarioLogado)
    this_cGrupo      = ""    && pGrp - grupo contabil; vazio como no legado
    this_lAcessoNegado = .F. && .T. quando fAcessoContas recusou a conta
                             && (o legado exibe "Acesso Negado!!!" e limpa a linha)

    *--------------------------------------------------------------------------
    * Nomes dos cursores manipulados por este BO / consumidos pelo Form
    *--------------------------------------------------------------------------
    *-- Cursor da grade (equivalente ao crConta do legado). Os NOMES DOS CAMPOS
    *-- sao contrato com SigImpFu.lbx: iclis / rclis / idconta.
    this_cCursorContas  = "cursor_4c_Contas"
    *-- Cursor da consulta pontual a SigCdCli (equivalente ao TmpCli do legado)
    this_cCursorConsulta = "cursor_4c_Consulta"
    *-- Cursor do picker FormBuscaAuxiliar nos lookups de codigo/nome
    this_cCursorBusca   = "cursor_4c_Busca"

    *--------------------------------------------------------------------------
    * Impressao de etiquetas
    *--------------------------------------------------------------------------
    *-- Nome base do arquivo de etiqueta (projeto\app\reports\SigImpFu.lbx),
    *-- portado de Fortyus\sigimpfu.lbx - o legado faz
    *-- "Label Form SigImpFu To Printer Prompt NoConsole"
    this_cLabelBase  = "SigImpFu"
    *-- Total de linhas com codigo preenchido (Count for !Empty(iclis) do legado)
    this_nTotalContas = 0

    *--------------------------------------------------------------------------
    * Titulo da tela - Caption do SCX legado: "Etiqueta de funcionarios"
    * (acentuacao por CHR() - regra #4 do CLAUDE.md)
    *--------------------------------------------------------------------------
    this_cTitulo = "Etiqueta de funcion" + CHR(225) + "rios"

    *==========================================================================
    * Init - Inicializa Business Object
    *==========================================================================
    PROCEDURE Init()
        DODEFAULT()

        *-- CRITICO: usar os nomes CORRETOS das propriedades herdadas
        THIS.this_cTabela     = "SigCdCli"
        THIS.this_cCampoChave = "iclis"

        *-- Usuario logado usado pelas checagens de acesso (fAcessoContas).
        *-- Guard de tipo: em probe/validacao de UI a global pode nao existir.
        IF TYPE("gc_4c_UsuarioLogado") = "C"
            THIS.this_cUsuario = ALLTRIM(gc_4c_UsuarioLogado)
        ELSE
            THIS.this_cUsuario = ""
        ENDIF

        *-- O legado zera o grupo contabil antes de toda consulta de conta
        THIS.this_cGrupo = ""

        RETURN .T.
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria - chave usada por RegistrarAuditoria() da base
    *
    * PROTECTED igual a BusinessBase (regra #51): o Form NUNCA chama este
    * metodo - quem o usa eh RegistrarAuditoria() dentro da propria hierarquia.
    * A "identidade" desta tela eh o codigo da conta em foco (iclis, PK de
    * SigCdCli). Com a chave vazia a base aborta a auditoria sozinha, entao
    * nao ha registro indevido enquanto nenhuma conta foi digitada.
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cIclis)
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - carrega as propriedades this_* a partir da linha
    * corrente de um cursor.
    *
    * Atende os DOIS cursores desta tela, que expoem os mesmos nomes de campo:
    *   - this_cCursorContas   (grade; equivalente ao crConta do legado)
    *   - this_cCursorConsulta (retorno do Select em SigCdCli)
    * Como o cursor de consulta NAO traz idconta (ver BuscarContaPorCodigo), a
    * leitura desse campo eh condicional: TYPE() sobre <alias>.<campo> eh a
    * forma correta de checar existencia de campo em CURSOR - PEMSTATUS() exige
    * OBJETO no 1o argumento e estoura o erro 11 quando recebe nome de alias.
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF VARTYPE(par_cAliasCursor) = "C" AND USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                IF !EOF(par_cAliasCursor) AND !BOF(par_cAliasCursor)
                    *-- iclis char(10) / rclis char(50) - nomes EXATOS do banco
                    *-- e do contrato de campos de SigImpFu.lbx
                    THIS.this_cIclis = ALLTRIM(TratarNulo(iclis, ""))
                    THIS.this_cRclis = ALLTRIM(TratarNulo(rclis, ""))

                    IF TYPE(par_cAliasCursor + ".idconta") = "C"
                        THIS.this_cIdConta = ALLTRIM(TratarNulo(idconta, ""))
                    ELSE
                        *-- cursor de consulta nao tem a coluna do codigo de
                        *-- barras: ela eh derivada de iclis, nao lida do banco
                        THIS.this_cIdConta = THIS.GerarCodigoBarras(THIS.this_cIclis)
                    ENDIF

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CriarCursorContas - cria o cursor da grade (crConta do legado)
    *
    * Legado (Init do SCX):
    *   Create Cursor crConta(Iclis c(10), Rclis c(50), IdConta c(10))
    *   Select crConta
    *   Append Blank
    *
    * NOMES DOS CAMPOS SAO CONTRATO com SigImpFu.lbx - medido no .LBT, as
    * expressoes sao "iclis", "rclis", "idconta" (sem qualificar alias) e a
    * condicao de impressao eh "!Empty( idconta )". Renomear qualquer um faz a
    * etiqueta sair em branco.
    *
    * LARGURAS: iclis/rclis vem do schema (SigCdCli.iclis char(10),
    * SigCdCli.rclis char(50)). O idconta daqui NAO eh a coluna homonima de
    * SigCdCli (que eh numeric(10,0) e o legado descarta): eh o codigo de
    * barras, texto. fAltBar2de5() devolve "(" + digitos + ")", logo o pior
    * caso eh 10 digitos + 2 parenteses = 12 - o c(10) do legado TRUNCA a barra
    * em silencio para codigo de 9 ou 10 digitos, entao o campo nasce c(12).
    *
    * SEM "SET NULL ON" de proposito: este cursor eh preenchido por REPLACE a
    * partir das propriedades, nunca por APPEND FROM de cursor de SQLEXEC, e
    * campo nulo quebraria EMPTY()/ContarContas (EMPTY(.NULL.) eh .F.).
    *==========================================================================
    PROCEDURE CriarCursorContas()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            THIS.FecharCursor(THIS.this_cCursorContas)

            CREATE CURSOR (THIS.this_cCursorContas) ;
                (iclis C(10), rclis C(50), idconta C(12))

            SELECT (THIS.this_cCursorContas)
            APPEND BLANK

            THIS.this_nTotalContas = 0
            loc_lSucesso = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.CriarCursorContas")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * AdicionarLinhaConta - acrescenta linha em branco na grade (botao Inserir)
    *
    * Legado (SelTudo.Click):
    *   Select crConta / Locate For Iclis = ' ' / If Eof() / Append Blank / Endif
    *
    * O "Iclis = ' '" do legado so significa "linha em branco" com SET EXACT
    * ON; com EXACT OFF a comparacao casa QUALQUER valor, o Locate para na 1a
    * linha e nunca se insere nada. Como o form pode rodar em DataSession
    * privada (que reseta SET EXACT para o default OFF), a mesma intencao eh
    * escrita aqui com EMPTY(), que independe do SET. Mesmo motivo para o
    * !DELETED() explicito: com DELETED OFF uma linha ja excluida seria
    * reaproveitada como se estivesse livre.
    *
    * Retorna .T. quando ha linha livre para o usuario digitar (reaproveitada
    * ou recem-criada).
    *==========================================================================
    PROCEDURE AdicionarLinhaConta()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF USED(THIS.this_cCursorContas)
                SELECT (THIS.this_cCursorContas)

                LOCATE FOR !DELETED() AND EMPTY(iclis)

                IF EOF(THIS.this_cCursorContas)
                    APPEND BLANK
                ENDIF

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Cursor da grade n" + CHR(227) + ;
                    "o est" + CHR(225) + " aberto."
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.AdicionarLinhaConta")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ExcluirLinhaAtual - remove a linha corrente da grade (botao Excluir)
    *
    * Legado (apaga.Click):
    *   Select crConta / If Eof() Or Bof() / Return / Endif
    *   Select crConta / Delete / Thisform.GrdCli.Refresh()
    *
    * O BLANK antes do DELETE nao muda nada no ambiente normal do sistema
    * (config.prg faz SET DELETED ON e a linha some da grade de qualquer
    * jeito); ele existe para o caso de DataSession privada, que reseta
    * DELETED para OFF - ali a linha continuaria VISIVEL na grade e, pior,
    * continuaria entrando na etiqueta. Em branco ela fica fora dela (o filtro
    * do .lbx eh "!Empty( idconta )").
    *
    * MEDIDO com DELETED OFF: a linha fica no cursor com DELETED() = .T. e os
    * campos vazios, ContarContas devolve 1 de 2 linhas (certo) e o botao
    * Inserir ANEXA uma linha nova em vez de reaproveitar esta - exatamente o
    * que acontece com DELETED ON. A linha excluida NAO eh reaproveitada de
    * proposito: o !DELETED() de AdicionarLinhaConta e o de ContarContas sao o
    * mesmo criterio, entao reaproveita-la daria uma linha que o usuario
    * preenche e que o Imprimir nunca conta.
    *
    * Quem repinta a grade eh o Form (regra #21: mexer no cursor NAO repinta).
    *==========================================================================
    PROCEDURE ExcluirLinhaAtual()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF USED(THIS.this_cCursorContas)
                SELECT (THIS.this_cCursorContas)

                IF !EOF(THIS.this_cCursorContas) AND !BOF(THIS.this_cCursorContas)
                    BLANK
                    DELETE

                    THIS.this_cIclis   = ""
                    THIS.this_cRclis   = ""
                    THIS.this_cIdConta = ""

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.ExcluirLinhaAtual")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ContarContas - total de linhas com codigo preenchido (guard do Imprimir)
    *
    * Legado (btnImprime.Click):
    *   Select crConta / Go top / Count for !Empty(iclis) to lnTotConta
    *
    * O COUNT leva o ponteiro para EOF; como a grade do Form esta ligada a este
    * mesmo cursor, o RECNO eh salvo e reposto para a linha em foco nao saltar.
    * "COUNT ... IN <alias>" nao existe em VFP9 - eh SELECT + COUNT.
    *
    * Grava tambem em this_nTotalContas para o Form nao precisar recontar.
    *==========================================================================
    PROCEDURE ContarContas()
        LOCAL loc_nTotal, loc_nRegAtual, loc_oErro

        loc_nTotal = 0

        TRY
            IF USED(THIS.this_cCursorContas)
                SELECT (THIS.this_cCursorContas)
                loc_nRegAtual = RECNO(THIS.this_cCursorContas)

                COUNT TO loc_nTotal FOR !DELETED() AND !EMPTY(iclis)

                *-- repor o ponteiro (RECNO() devolve RECCOUNT()+1 em EOF)
                IF loc_nRegAtual > 0 AND loc_nRegAtual <= RECCOUNT(THIS.this_cCursorContas)
                    GO loc_nRegAtual IN (THIS.this_cCursorContas)
                ELSE
                    GO TOP IN (THIS.this_cCursorContas)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            loc_nTotal = 0
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.ContarContas")
        ENDTRY

        THIS.this_nTotalContas = loc_nTotal

        RETURN loc_nTotal
    ENDPROC

    *==========================================================================
    * GerarCodigoBarras - codigo de barras I2of5 da conta
    *
    * Legado: replace IdConta with fAltBar2de5(ALLTRIM(TmpCli.iclis)) in crConta
    *
    * TRANSCRITO: a barra sai do CODIGO DA CONTA (iclis), NAO da coluna
    * idconta de SigCdCli - o legado traz essa coluna no Select e a descarta.
    * fAltBar2de5() ja devolve "" para entrada vazia.
    *==========================================================================
    PROCEDURE GerarCodigoBarras(par_cIclis)
        LOCAL loc_cIclis

        loc_cIclis = IIF(VARTYPE(par_cIclis) = "C", ALLTRIM(par_cIclis), "")

        RETURN fAltBar2de5(loc_cIclis)
    ENDPROC

    *==========================================================================
    * GravarLinhaConta - aplica codigo, nome e barra na linha corrente da grade
    *
    * Legado (Valid das duas colunas, identico nos dois):
    *   replace Iclis   With ThisForm.grdCli.column1.text1.Value
    *   replace Rclis   With ThisForm.grdCli.column2.text1.Value
    *   replace IdConta with fAltBar2de5(ALLTRIM(TmpCli.iclis)) in crConta
    *
    * Os tres REPLACE viram um metodo so porque as duas colunas faziam
    * exatamente a mesma coisa. Grava na linha CORRENTE (a que o usuario esta
    * editando), por isso o REPLACE eh sem escopo.
    *==========================================================================
    PROCEDURE GravarLinhaConta(par_cIclis, par_cRclis)
        LOCAL loc_lSucesso, loc_cIclis, loc_cRclis, loc_oErro

        loc_lSucesso = .F.
        loc_cIclis = IIF(VARTYPE(par_cIclis) = "C", ALLTRIM(par_cIclis), "")
        loc_cRclis = IIF(VARTYPE(par_cRclis) = "C", ALLTRIM(par_cRclis), "")

        TRY
            IF USED(THIS.this_cCursorContas)
                SELECT (THIS.this_cCursorContas)

                IF EOF(THIS.this_cCursorContas) OR BOF(THIS.this_cCursorContas)
                    *-- grade sem linha em foco: cria uma para nao perder o que
                    *-- o usuario digitou
                    APPEND BLANK
                ENDIF

                *-- LEFT() com a largura do campo: iclis C(10) / rclis C(50)
                REPLACE iclis   WITH LEFT(loc_cIclis, 10), ;
                        rclis   WITH LEFT(loc_cRclis, 50), ;
                        idconta WITH THIS.GerarCodigoBarras(loc_cIclis)

                THIS.this_cIclis   = loc_cIclis
                THIS.this_cRclis   = loc_cRclis
                THIS.this_cIdConta = ALLTRIM(idconta)

                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Cursor da grade n" + CHR(227) + ;
                    "o est" + CHR(225) + " aberto."
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.GravarLinhaConta")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * LimparLinhaConta - zera codigo, nome e barra da linha corrente
    *
    * Legado (ramo Else do Valid das duas colunas): quando um campo fica vazio,
    * o outro campo do par tambem eh limpo. Aqui a linha inteira eh zerada,
    * porque sem codigo nao ha barra - e sem barra a linha nao imprime
    * (condicao "!Empty( idconta )" do .lbx).
    *==========================================================================
    PROCEDURE LimparLinhaConta()
        LOCAL loc_lSucesso, loc_oErro

        loc_lSucesso = .F.

        TRY
            IF USED(THIS.this_cCursorContas)
                SELECT (THIS.this_cCursorContas)

                IF !EOF(THIS.this_cCursorContas) AND !BOF(THIS.this_cCursorContas)
                    REPLACE iclis WITH "", rclis WITH "", idconta WITH ""
                    loc_lSucesso = .T.
                ENDIF
            ENDIF

            THIS.this_cIclis   = ""
            THIS.this_cRclis   = ""
            THIS.this_cIdConta = ""
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.LimparLinhaConta")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ValidarAcessoConta - checagem de acesso do usuario a conta (sem UI)
    *
    * Legado (Valid das duas colunas):
    *   Grupo = ''
    *   If Not fAcessoContas(Usuar, Grupo, 'C'|'D', This.Value, <txtCod>, <txtNome>)
    *       =Messagebox('Acesso Negado!!!', 0+48, '') ...
    *
    * O 1o argumento continua sendo o usuario e o 2o o grupo contabil, que o
    * legado zera DE PROPOSITO antes de cada chamada (consulta sem restringir
    * grupo) - transcrito como string vazia, sem inventar filtro.
    *
    * Os DOIS ultimos argumentos do legado (os TextBox) sao OMITIDOS: passar
    * objeto de tela para fAcessoContas() ativa o modo lookup da funcao, que
    * auto-preenche o campo com o PRIMEIRO registro que CONTEM o texto
    * digitado - UX que o CLAUDE.md proibe. Sem eles a funcao cai no ramo
    * "busca sem UI", que eh exatamente a checagem de acesso. Quem resolve
    * codigo/nome eh BuscarContaPorCodigo/BuscarContaPorNome.
    *
    * Esse ramo sem UI consulta SEMPRE por a.IClis, inclusive com pTip = 'D' -
    * passar um NOME ali nao acha nada e devolveria "acesso negado" indevido.
    * Por isso o tipo 'D' nao chega aqui: o Form resolve nome -> codigo antes e
    * valida o CODIGO, que eh a granularidade real do controle de acesso.
    *
    * Sem conexao (probe / validacao de UI) nao ha o que checar e devolve .T.:
    * a consulta a SigCdCli que vem logo depois tambem falha, entao nenhuma
    * conta entra na grade por esse caminho.
    *==========================================================================
    PROCEDURE ValidarAcessoConta(par_cCodigo)
        LOCAL loc_lAcesso, loc_cCodigo, loc_lChecar, loc_oErro

        loc_cCodigo = IIF(VARTYPE(par_cCodigo) = "C", ALLTRIM(par_cCodigo), "")
        loc_lAcesso = .T.
        THIS.this_lAcessoNegado = .F.

        *-- legado: "If Not Empty(This.Value)" - campo vazio nem consulta.
        *-- fAcessoContas usa gnConnHandle e goSistema.BuscaP/BuscaNome: sem
        *-- eles nao ha como avaliar o acesso.
        loc_lChecar = !EMPTY(loc_cCodigo) ;
                      AND TYPE("gnConnHandle") = "N" ;
                      AND TYPE("goSistema") = "O"

        IF loc_lChecar
            loc_lChecar = (gnConnHandle > 0)
        ENDIF

        IF loc_lChecar
            TRY
                loc_lAcesso = fAcessoContas(THIS.this_cUsuario, THIS.this_cGrupo, ;
                                            "C", loc_cCodigo)
                loc_lAcesso = IIF(VARTYPE(loc_lAcesso) = "L", loc_lAcesso, .F.)
            CATCH TO loc_oErro
                loc_lAcesso = .F.
                MsgErro(loc_oErro.Message + CHR(13) + ;
                        "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                        "Erro em SIGIMPFUBO.ValidarAcessoConta")
            ENDTRY
        ENDIF

        THIS.this_lAcessoNegado = !loc_lAcesso

        RETURN loc_lAcesso
    ENDPROC

    *==========================================================================
    * BuscarContaPorCodigo - resolve o codigo digitado na coluna "Codigo"
    *
    * Legado (Valid da Column1):
    *   lcQuery = [Select iclis, IdConta from SigCdCli where Iclis = '] + this.Value + [']
    *   thisform.podatamgr.SqlExecute(lcQuery, [TmpCli])
    *
    * DUAS diferencas conscientes em relacao a essa linha:
    *   (a) rclis ENTRA no Select. O legado obtinha o nome pelo efeito
    *       colateral de fAcessoContas() sobre os TextBox, modo de uso que o
    *       CLAUDE.md proibe (auto-preenche com o primeiro registro PARCIAL);
    *       buscando na mesma consulta, o nome vem do registro EXATO.
    *   (b) idconta NAO entra. Em SigCdCli ela eh numeric(10,0) e o legado a
    *       descarta - a barra sai de iclis (ver GerarCodigoBarras). Trazer uma
    *       coluna NUMERICA com o mesmo nome do campo CARACTERE da grade so
    *       criaria confusao de tipo.
    *
    * Sem filtro de empresa/grupo, igual ao legado (o Where eh so por iclis).
    * Comparacao com char(10) no SQL Server usa blank-padding ANSI, entao o
    * codigo curto casa com o valor gravado sem precisar de PADR.
    *
    * Retorna .T. SO quando a consulta devolveu LINHA - retorno .T. com zero
    * linha eh "sucesso" que nao carregou nada.
    *==========================================================================
    PROCEDURE BuscarContaPorCodigo(par_cCodigo)
        LOCAL loc_lSucesso, loc_cCodigo, loc_cSQL, loc_nResultado, loc_oErro

        loc_lSucesso = .F.
        loc_cCodigo = IIF(VARTYPE(par_cCodigo) = "C", ALLTRIM(par_cCodigo), "")

        IF EMPTY(loc_cCodigo) OR TYPE("gnConnHandle") != "N"
            RETURN .F.
        ENDIF

        IF gnConnHandle <= 0
            THIS.this_cMensagemErro = "Sem conex" + CHR(227) + "o com o banco de dados."
            RETURN .F.
        ENDIF

        TRY
            loc_cSQL = "SELECT iclis, rclis" + ;
                       "  FROM SigCdCli" + ;
                       " WHERE iclis = " + EscaparSQL(loc_cCodigo)

            THIS.FecharCursor(THIS.this_cCursorConsulta)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorConsulta)

            IF loc_nResultado < 0
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao consultar a conta:" + CHR(13) + ;
                        THIS.this_cMensagemErro, "Erro SQL")
            ELSE
                IF USED(THIS.this_cCursorConsulta) ;
                        AND RECCOUNT(THIS.this_cCursorConsulta) > 0
                    SELECT (THIS.this_cCursorConsulta)
                    GO TOP

                    THIS.this_cIclis   = ALLTRIM(TratarNulo(iclis, ""))
                    THIS.this_cRclis   = ALLTRIM(TratarNulo(rclis, ""))
                    THIS.this_cIdConta = THIS.GerarCodigoBarras(THIS.this_cIclis)

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.BuscarContaPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BuscarContaPorNome - resolve o nome digitado na coluna "Nome"
    *
    * Equivale ao Valid da Column2 do legado, que chamava fAcessoContas com
    * pTip = 'D'. Casamento EXATO pelo nome (rclis), com RTRIM dos dois lados
    * porque rclis eh char(50) e o usuario nao digita o padding.
    *
    * Nome NAO eh unico em SigCdCli: achando mais de um registro este metodo
    * devolve .F. e deixa o desempate para o picker do Form (que abre com
    * BuscarContasLike), em vez de escolher um por conta propria.
    *==========================================================================
    PROCEDURE BuscarContaPorNome(par_cNome)
        LOCAL loc_lSucesso, loc_cNome, loc_cSQL, loc_nResultado, loc_oErro

        loc_lSucesso = .F.
        loc_cNome = IIF(VARTYPE(par_cNome) = "C", ALLTRIM(par_cNome), "")

        IF EMPTY(loc_cNome) OR TYPE("gnConnHandle") != "N"
            RETURN .F.
        ENDIF

        IF gnConnHandle <= 0
            THIS.this_cMensagemErro = "Sem conex" + CHR(227) + "o com o banco de dados."
            RETURN .F.
        ENDIF

        TRY
            loc_cSQL = "SELECT iclis, rclis" + ;
                       "  FROM SigCdCli" + ;
                       " WHERE RTRIM(rclis) = " + EscaparSQL(loc_cNome)

            THIS.FecharCursor(THIS.this_cCursorConsulta)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorConsulta)

            IF loc_nResultado < 0
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao consultar a conta pelo nome:" + CHR(13) + ;
                        THIS.this_cMensagemErro, "Erro SQL")
            ELSE
                IF USED(THIS.this_cCursorConsulta) ;
                        AND RECCOUNT(THIS.this_cCursorConsulta) = 1
                    SELECT (THIS.this_cCursorConsulta)
                    GO TOP

                    THIS.this_cIclis   = ALLTRIM(TratarNulo(iclis, ""))
                    THIS.this_cRclis   = ALLTRIM(TratarNulo(rclis, ""))
                    THIS.this_cIdConta = THIS.GerarCodigoBarras(THIS.this_cIclis)

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.BuscarContaPorNome")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BuscarContasLike - popula o cursor do picker com as contas candidatas
    *
    * Usado pelo Form quando o casamento exato falha: o valor digitado vira
    * filtro de PREFIXO (LIKE 'valor%'), nunca '%valor%' com curinga a
    * esquerda - o "contem" eh justamente o que faz fAcessoContas() escolher a
    * conta errada sozinho.
    *
    * par_cTipo "C" ordena por codigo, "D" ordena por nome - mesma distincao
    * dos dois Valid do legado. Sem resultado no prefixo, cai para a lista
    * completa (ordenada), para o usuario nunca ficar com um picker vazio.
    *
    * As colunas saem como iclis/rclis, os mesmos nomes dos demais cursores
    * desta tela.
    *==========================================================================
    PROCEDURE BuscarContasLike(par_cTipo, par_cValor)
        LOCAL loc_lSucesso, loc_cTipo, loc_cValor, loc_cSQL, loc_cOrdem
        LOCAL loc_nResultado, loc_oErro

        loc_lSucesso = .F.
        loc_cTipo = IIF(VARTYPE(par_cTipo) = "C" AND UPPER(ALLTRIM(par_cTipo)) == "D", "D", "C")
        loc_cValor = IIF(VARTYPE(par_cValor) = "C", ALLTRIM(par_cValor), "")
        loc_cOrdem = IIF(loc_cTipo == "D", " ORDER BY rclis, iclis", " ORDER BY iclis")

        IF TYPE("gnConnHandle") != "N"
            RETURN .F.
        ENDIF

        IF gnConnHandle <= 0
            THIS.this_cMensagemErro = "Sem conex" + CHR(227) + "o com o banco de dados."
            RETURN .F.
        ENDIF

        TRY
            loc_cSQL = "SELECT iclis, rclis" + ;
                       "  FROM SigCdCli"
            IF !EMPTY(loc_cValor)
                loc_cSQL = loc_cSQL + ;
                           " WHERE iclis LIKE " + EscaparSQL(loc_cValor + "%") + ;
                           "    OR RTRIM(rclis) LIKE " + EscaparSQL(loc_cValor + "%")
            ENDIF
            loc_cSQL = loc_cSQL + loc_cOrdem

            THIS.FecharCursor(THIS.this_cCursorBusca)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorBusca)

            IF loc_nResultado < 0
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao listar as contas:" + CHR(13) + ;
                        THIS.this_cMensagemErro, "Erro SQL")
            ELSE
                IF USED(THIS.this_cCursorBusca)
                    IF RECCOUNT(THIS.this_cCursorBusca) = 0 AND !EMPTY(loc_cValor)
                        *-- prefixo sem resultado: abre a lista completa
                        loc_lSucesso = THIS.BuscarContasLike(loc_cTipo, "")
                    ELSE
                        SELECT (THIS.this_cCursorBusca)
                        GO TOP
                        loc_lSucesso = (RECCOUNT(THIS.this_cCursorBusca) > 0)
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), ;
                    "Erro em SIGIMPFUBO.BuscarContasLike")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * ObterCaminhoLabel - caminho completo do arquivo de etiqueta
    *
    * Legado: Label Form SigImpFu To Printer Prompt NoConsole (forma BARE, que
    * faz o VFP procurar no diretorio corrente). O caminho tem de vir SEMPRE de
    * gc_4c_CaminhoReports - NUNCA de gc_4c_CaminhoBase + "reports\", que nao
    * tem a navegacao "..\" e produz caminho corrompido.
    *
    * Retorna "" quando o .lbx nao existe, para o Form avisar com o nome do
    * arquivo em vez de deixar estourar erro cru do VFP.
    *==========================================================================
    PROCEDURE ObterCaminhoLabel()
        LOCAL loc_cArquivo, loc_cRetorno

        loc_cRetorno = ""

        IF TYPE("gc_4c_CaminhoReports") != "C"
            THIS.this_cMensagemErro = "Caminho dos relat" + CHR(243) + ;
                "rios n" + CHR(227) + "o configurado."
        ELSE
            loc_cArquivo = FULLPATH(gc_4c_CaminhoReports + THIS.this_cLabelBase + ".lbx")

            IF FILE(loc_cArquivo)
                loc_cRetorno = loc_cArquivo
            ELSE
                THIS.this_cMensagemErro = "Arquivo de etiqueta n" + CHR(227) + ;
                    "o encontrado: " + loc_cArquivo
            ENDIF
        ENDIF

        RETURN loc_cRetorno
    ENDPROC

    *==========================================================================
    * FecharCursor - fecha um alias com seguranca antes de reusar o nome
    *
    * TABLEREVERT() EXIGE buffering: em cursor recem-criado (Buffering = 1) ele
    * NAO eh no-op, estoura o erro 1586 "Function requires row or table
    * buffering mode." - por isso a chamada so acontece com Buffering > 1.
    * USE IN fecha o alias mesmo com buffer sujo, entao nada se perde quando a
    * reversao eh pulada.
    *==========================================================================
    PROCEDURE FecharCursor(par_cAlias)
        LOCAL loc_lFechou

        loc_lFechou = .F.

        IF VARTYPE(par_cAlias) = "C" AND !EMPTY(par_cAlias)
            IF USED(par_cAlias)
                IF CURSORGETPROP("Buffering", par_cAlias) > 1
                    TABLEREVERT(.T., par_cAlias)
                ENDIF
                USE IN (par_cAlias)
            ENDIF
            loc_lFechou = .T.
        ENDIF

        RETURN loc_lFechou
    ENDPROC

    *==========================================================================
    * Destroy - fecha os cursores auxiliares abertos por este BO
    *
    * O cursor da GRADE nao eh fechado aqui: ele eh o RecordSource do Grid e
    * quem o libera eh o Destroy do Form, depois de desfazer o bind.
    *==========================================================================
    PROCEDURE Destroy()
        THIS.FecharCursor(THIS.this_cCursorConsulta)
        THIS.FecharCursor(THIS.this_cCursorBusca)

        DODEFAULT()
    ENDPROC

ENDDEFINE

