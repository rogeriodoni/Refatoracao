# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (2)
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarClasseLostFocus' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarClasseLostFocusValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [GRID-WITH] Bloco WITH ENDPROC define .RecordSource E acessa .Column dentro do mesmo WITH. Isso causa 'Unknown member COLUMN1' porque colunas nao sao criadas imediatamente dentro de WITH. SOLUCAO: Mover .RecordSource e .ColumnCount para FORA do WITH (usar referencia explicita: ENDPROC.RecordSource).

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigAtAcs.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (908 linhas total):

*-- Linhas 5 a 203:
5: * Herda de FormBase
6: *
7: * Layout do legado: tela unica (sem Page1=Lista/Page2=Dados). Faixa de
8: * cabecalho (cntSombra) + filtros (Classificacao/OptionGroup/datas) + grade
9: * de apuracao (Grid1) + barra de botoes (Commandgroup1: Excel/Consulta/
10: * Encerrar), todos filhos diretos do form. Mapeamento: tasks\task834\
11: * mapeamento.json.
12: *
13: * FASE 3/8 - Estrutura Base: DEFINE CLASS, Init/InicializarForm, container
14: * de cabecalho.
15: * FASE 4/8 - Filtros (Classificacao/Situacao/datas), grade de apuracao
16: * (grd_4c_Dados) e barra de botoes (cmg_4c_Botoes: Excel/Consulta/Encerrar),
17: * com CarregarDados() bindando as colunas fixas + dinamicas.
18: * FASE 5/8 - Campos principais: os 5 campos de entrada do legado (getClass +
19: * as 4 datas) recebem as propriedades da classe fwget do Framework que o
20: * dump nao repete por serem herdadas (FontName/FontSize Tahoma 8,
21: * Format = "K", DisabledBackColor 192,192,192, DisabledForeColor 0,0,0,
22: * Themes = .F. - ver docs\FRAMEWORK_class_codigo_fonte.txt, classe fwget);
23: * TabIndex de TODOS os controles transcrito do dump (ordem de tabulacao eh
24: * PILAR 1 e so faz sentido inteira); Caption de Say1/Say6 corrigido para
25: * CHR(224) (a-grave, o separador "de ... a ..." do legado - estava "a" sem
26: * acento); AutoSize = .F. nos Label/OptionButton que o dump declara
27: * AutoSize = .T., com Width/Height do dump (regra #23 - AutoSize eh no-op
28: * em controle criado por AddObject).
29: * FASE 6/8 - Lookup de Classificacao completo: o legado (getClass.Valid)
30: * abre o browse com TRES colunas (Codigos/Descs/Prazos, mascara "99999" no
31: * Prazo) e zera o campo quando o usuario cancela (This.Value =
32: * Iif(Lastkey()=27,'',crListaRemota.Codigos)). O helper generico
33: * AbrirLookupCanonico (2 colunas) nao cobre isto - AbrirLookupClasse() usa
34: * o Pattern A manual (CREATEOBJECT("FormBuscaAuxiliar") + mAddColuna x3)
35: * sobre o cursor_4c_Busca que THIS.this_oBusinessObject.ValidarClasse() ja
36: * deixa populado com a lista completa, e zera THIS.txt_4c_Classe.Value
37: * quando this_lSelecionou = .F. (equivalente ao ESC do legado).
38: * FASE 8/8 - Consolidacao final. Legado sem CRUD e sem botao de gravar em
39: * tabela (os 3 handlers de Commandgroup1 - Excel/Consulta/Encerrar - ja
40: * foram portados nas fases 6/7); FormParaBO()/BOParaForm() ja cobrem os 6
41: * filtros da tela. Duas decisoes de porte documentadas aqui:
42: *   - PROCEDURE Load do legado ("=fConfigGeral()") NAO PORTADA - mesma
43: *     decisao de FormSIGPRVTX/FormSigPrTar/FormSigMvMen/FormSigMvExp.
44: *     fConfigGeral era funcao GLOBAL de inicializacao da aplicacao legado;
45: *     na arquitetura nova esse papel eh de start\config.prg, que roda uma
46: *     vez no startup. O wrapper utils\fconfiggeral.prg existe so para o
47: *     p-code dos VCX legado que ainda o chamam (regra #27 CLAUDE.md) -
48: *     codigo nosso nao o chama de novo por form.
49: *   - A guarda de conexao do Init legado (".poDatamgr =
50: *     CreateObject('fSqlConector',...)" + "If Not .poDatamgr.pnIdconn>0")
51: *     nao tem equivalente por form na arquitetura nova: BusinessBase usa o
52: *     handle global gnConnHandle, ja validado no startup da aplicacao -
53: *     mesma decisao de Formsigmvpen.InicializarForm().
54: *==============================================================================
55: 
56: DEFINE CLASS FormSigAtAcs AS FormBase
57: 
58:     *-- Dimensoes canonicas para tela de apuracao com grade dinamica
59:     *-- (legado: 684 x 500 - ver analise.json)
60:     Width        = 1000
61:     Height       = 600
62:     Caption      = ""
63:     AutoCenter   = .T.
64:     ShowTips     = .T.
65:     ShowWindow   = 1
66:     WindowType   = 1
67:     ControlBox   = .F.
68:     Closable     = .F.
69:     MaxButton    = .F.
70:     MinButton    = .F.
71:     TitleBar     = 0
72:     ClipControls = .F.
73:     Themes       = .F.
74:     BorderStyle  = 2
75:     DataSession  = 2
76: 
77:     *-- Titulo do form (legado: SIGATACS.Caption)
78:     this_cTituloForm = "Acompanhamento do Sac"
79: 
80:     *-- Guarda de reentrancia do lookup de Classificacao (regra #37/#47)
81:     this_lEmLookupClasse = .F.
82: 
83:     *--------------------------------------------------------------------------
84:     * Init - DODEFAULT() ja chama InicializarForm() atraves de FormBase.Init()
85:     *--------------------------------------------------------------------------
86:     PROCEDURE Init()
87:         RETURN DODEFAULT()
88:     ENDPROC
89: 
90:     *--------------------------------------------------------------------------
91:     * InicializarForm - Cria o Business Object e monta o layout da tela
92:     *--------------------------------------------------------------------------
93:     PROTECTED PROCEDURE InicializarForm()
94:         LOCAL loc_lSucesso, loc_oErro
95:         loc_lSucesso = .F.
96: 
97:         TRY
98:             THIS.this_oBusinessObject = CREATEOBJECT("SigAtAcsBO")
99: 
100:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
101:                 THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
102:                 THIS.ConfigurarPageFrame()
103:                 THIS.TornarControlesVisiveis(THIS)
104:                 loc_lSucesso = .T.
105:             ELSE
106:                 MsgErro("Erro ao criar SigAtAcsBO. VARTYPE retornou: " + ;
107:                         VARTYPE(THIS.this_oBusinessObject), "Erro")
108:             ENDIF
109:         CATCH TO loc_oErro
110:             MsgErro(loc_oErro.Message + " LN=" + TRANSFORM(loc_oErro.LineNo) + ;
111:                     " PROC=" + loc_oErro.Procedure, "Erro InicializarForm")
112:             loc_lSucesso = .F.
113:         ENDTRY
114: 
115:         RETURN loc_lSucesso
116:     ENDPROC
117: 
118:     *--------------------------------------------------------------------------
119:     * ConfigurarPageFrame - Entry point de layout. Este form OPERACIONAL nao
120:     * usa PageFrame (tela unica com controles diretos sobre THIS) - os nomes
121:     * ConfigurarPaginaLista/ConfigurarPaginaDados sao mantidos para
122:     * homogeneidade com o restante do pipeline de migracao.
123:     *--------------------------------------------------------------------------
124:     PROTECTED PROCEDURE ConfigurarPageFrame()
125:         THIS.ConfigurarPaginaLista()
126:         THIS.ConfigurarPaginaDados()
127:     ENDPROC
128: 
129:     *--------------------------------------------------------------------------
130:     * ConfigurarPaginaLista - Monta a faixa de cabecalho, os filtros
131:     * (Classificacao/Situacao/datas), a grade de apuracao (colunas dinamicas,
132:     * bindadas em CarregarDados apos THIS.this_oBusinessObject.Apurar()) e a
133:     * barra de botoes (Excel/Consulta/Encerrar - legado: Commandgroup1).
134:     *--------------------------------------------------------------------------
135:     PROTECTED PROCEDURE ConfigurarPaginaLista()
136:         THIS.ConfigurarCabecalho()
137:         THIS.ConfigurarFiltros()
138:         THIS.ConfigurarGrid()
139:         THIS.ConfigurarBotoes()
140:     ENDPROC
141: 
142:     *--------------------------------------------------------------------------
143:     * ConfigurarPaginaDados - Form operacional de tela unica: nao ha Page2
144:     * nem campos de edicao de registro. Aqui fica o wiring de eventos
145:     * (BINDEVENT) dos campos de filtro e dos botoes de acao criados em
146:     * ConfigurarPaginaLista.
147:     *--------------------------------------------------------------------------
148:     PROTECTED PROCEDURE ConfigurarPaginaDados()
149:         BINDEVENT(THIS.txt_4c_Classe, "LostFocus", THIS, "ValidarClasseLostFocus")
150:         BINDEVENT(THIS.obj_4c_Situacao, "InteractiveChange", THIS, "AjustarCamposPorSituacao")
151:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnExcelClick")
152:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnConsultarClick")
153:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnEncerrarClick")
154:     ENDPROC
155: 
156:     *--------------------------------------------------------------------------
157:     * ConfigurarCabecalho - Faixa escura com o titulo (legado: cntSombra)
158:     * Mapeamento (tasks\task834\mapeamento.json):
159:     *   SIGATACS.cntSombra            -> cnt_4c_Sombra
160:     *   SIGATACS.cntSombra.lblSombra  -> lbl_4c_LblSombra
161:     *   SIGATACS.cntSombra.lblTitulo  -> lbl_4c_LblTitulo
162:     *--------------------------------------------------------------------------
163:     PROTECTED PROCEDURE ConfigurarCabecalho()
164:         LOCAL loc_oCab
165: 
166:         THIS.AddObject("cnt_4c_Sombra", "Container")
167:         WITH THIS.cnt_4c_Sombra
168:             .Top         = 0
169:             .Left        = 0
170:             .Width       = THIS.Width
171:             .Height      = 80
172:             .BackStyle   = 1
173:             .BackColor   = RGB(100, 100, 100)
174:             .BorderWidth = 0
175:             .Visible     = .T.
176:         ENDWITH
177:         loc_oCab = THIS.cnt_4c_Sombra
178: 
179:         loc_oCab.AddObject("lbl_4c_LblSombra", "Label")
180:         WITH loc_oCab.lbl_4c_LblSombra
181:             .Top       = 18
182:             .Left      = 10
183:             .Width     = loc_oCab.Width - 20
184:             .Height    = 40
185:             .AutoSize  = .F.
186:             .WordWrap  = .T.
187:             .Alignment = 0
188:             .BackStyle = 0
189:             .FontBold  = .T.
190:             .FontName  = "Tahoma"
191:             .FontSize  = 18
192:             .ForeColor = RGB(0, 0, 0)
193:             .Caption   = THIS.Caption
194:         ENDWITH
195: 
196:         loc_oCab.AddObject("lbl_4c_LblTitulo", "Label")
197:         WITH loc_oCab.lbl_4c_LblTitulo
198:             .Top       = 17
199:             .Left      = 10
200:             .Width     = loc_oCab.Width - 20
201:             .Height    = 46
202:             .AutoSize  = .F.
203:             .WordWrap  = .T.

*-- Linhas 213 a 260:
213: 
214:     *--------------------------------------------------------------------------
215:     * ConfigurarFiltros - Campos de filtro da apuracao (legado: filhos
216:     * diretos de SIGATACS - getClass/Optiongroup1/GetAbInicial/GetAbFinal/
217:     * GetEnInicial/GetEnFinal + Labels/Say). Posicoes Top/Left EXATAS do dump
218:     * (este form nao usa PageFrame, entao nao ha compensacao +29).
219:     *--------------------------------------------------------------------------
220:     PROTECTED PROCEDURE ConfigurarFiltros()
221:         THIS.AddObject("lbl_4c_Label1", "Label")
222:         WITH THIS.lbl_4c_Label1
223:             .Top       = 105
224:             .Left      = 44
225:             .Width     = 70
226:             .Height    = 15
227:             .TabIndex  = 9
228:             .AutoSize  = .F.
229:             .BackStyle = 0
230:             .FontName  = "Tahoma"
231:             .FontSize  = 8
232:             .ForeColor = RGB(90, 90, 90)
233:             .Caption   = "Classifica" + CHR(231) + CHR(227) + "o :"
234:             .Visible   = .T.
235:         ENDWITH
236: 
237:         THIS.AddObject("txt_4c_Classe", "TextBox")
238:         WITH THIS.txt_4c_Classe
239:             .Top               = 102
240:             .Left              = 122
241:             .Width             = 150
242:             .Height            = 23
243:             .TabIndex          = 1
244:             .MaxLength         = 20
245:             .Value             = ""
246:             .FontName          = "Tahoma"
247:             .FontSize          = 8
248:             .Format            = "K"
249:             .DisabledBackColor = RGB(192, 192, 192)
250:             .DisabledForeColor = RGB(0, 0, 0)
251:             .Themes            = .F.
252:             .Visible           = .T.
253:         ENDWITH
254: 
255:         THIS.AddObject("lbl_4c_Label2", "Label")
256:         WITH THIS.lbl_4c_Label2
257:             .Top       = 105
258:             .Left      = 288
259:             .Width     = 50
260:             .Height    = 15

*-- Linhas 268 a 311:
268:             .Visible   = .T.
269:         ENDWITH
270: 
271:         THIS.AddObject("obj_4c_Situacao", "OptionGroup")
272:         WITH THIS.obj_4c_Situacao
273:             .Top           = 101
274:             .Left          = 347
275:             .Width         = 308
276:             .Height        = 25
277:             .TabIndex      = 2
278:             .ButtonCount   = 3
279:             .BackStyle     = 0
280:             .BorderStyle   = 0
281:             .SpecialEffect = 1
282:             .BorderColor   = RGB(136, 189, 188)
283:             .Value         = 1
284:             .Visible       = .T.
285:         ENDWITH
286: 
287:         WITH THIS.obj_4c_Situacao.Buttons(1)
288:             .Top       = 4
289:             .Left      = 5
290:             .Width     = 78
291:             .Height    = 15
292:             .AutoSize  = .F.
293:             .BackStyle = 0
294:             .FontName  = "Comic Sans MS"
295:             .FontSize  = 8
296:             .ForeColor = RGB(90, 90, 90)
297:             .Caption   = "OSs Abertas"
298:             .Value     = 1
299:         ENDWITH
300: 
301:         WITH THIS.obj_4c_Situacao.Buttons(2)
302:             .Top       = 4
303:             .Left      = 98
304:             .Width     = 94
305:             .Height    = 15
306:             .AutoSize  = .F.
307:             .BackStyle = 0
308:             .FontName  = "Comic Sans MS"
309:             .FontSize  = 8
310:             .ForeColor = RGB(90, 90, 90)
311:             .Caption   = "OSs Encerradas"

*-- Linhas 477 a 544:
477:     * por THIS.this_oBusinessObject.Apurar()) e sao bindadas em CarregarDados,
478:     * chamado por BtnConsultarClick apos a apuracao.
479:     *--------------------------------------------------------------------------
480:     PROTECTED PROCEDURE ConfigurarGrid()
481:         THIS.AddObject("grd_4c_Dados", "Grid")
482:         WITH THIS.grd_4c_Dados
483:             .Top          = 160
484:             .Left         = 28
485:             .Width        = 627
486:             .Height       = 315
487:             .TabIndex     = 7
488:             .ColumnCount  = 0
489:             .FontName     = "Tahoma"
490:             .ForeColor    = RGB(90, 90, 90)
491:             .DeleteMark   = .F.
492:             .RecordMark   = .F.
493:             .HeaderHeight = 0
494:             .Visible      = .T.
495:         ENDWITH
496:     ENDPROC
497: 
498:     *--------------------------------------------------------------------------
499:     * ConfigurarBotoes - Barra de botoes (legado: Commandgroup1 - Command1
500:     * "Excel" / Command2 "Consulta" / CmdSair "Encerrar"). Fica sobreposta a
501:     * faixa do cabecalho, como no SCX original (Top=-2, Height=85 contra os
502:     * 80 do cnt_4c_Sombra) - por isso eh criada DEPOIS da faixa.
503:     *--------------------------------------------------------------------------
504:     PROTECTED PROCEDURE ConfigurarBotoes()
505:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
506:         WITH THIS.cmg_4c_Botoes
507:             .Top           = -2
508:             .Left          = 453
509:             .Width         = 235
510:             .Height        = 85
511:             .TabIndex      = 8
512:             .ButtonCount   = 3
513:             .BackStyle     = 0
514:             .BorderStyle   = 0
515:             .SpecialEffect = 1
516:             .BorderColor   = RGB(136, 189, 188)
517:             .Value         = 1
518:             .Visible       = .T.
519:         ENDWITH
520: 
521:         WITH THIS.cmg_4c_Botoes.Buttons(1)
522:             .TabIndex        = 2
523:             .Top             = 5
524:             .Left            = 5
525:             .Width           = 75
526:             .Height          = 75
527:             .FontBold        = .T.
528:             .FontItalic      = .T.
529:             .FontName        = "Comic Sans MS"
530:             .FontSize        = 8
531:             .WordWrap        = .T.
532:             .Picture         = gc_4c_CaminhoIcones + "relatorio_excel_26.jpg"
533:             .Caption         = "E\<xcel"
534:             .PicturePosition = 13
535:             .ForeColor       = RGB(90, 90, 90)
536:             .BackColor       = RGB(255, 255, 255)
537:             .Themes          = .F.
538:         ENDWITH
539: 
540:         WITH THIS.cmg_4c_Botoes.Buttons(2)
541:             .TabIndex        = 1
542:             .Top             = 5
543:             .Left            = 80
544:             .Width           = 75

*-- Linhas 579 a 713:
579: 
580:     *--------------------------------------------------------------------------
581:     * AjustarCamposPorSituacao - Replica o When de GetEnInicial/GetEnFinal
582:     * do legado (Return InList(Thisform.Optiongroup1.Value,2,3)): os campos
583:     * de data de Encerramento so recebem foco quando a Situacao filtrada eh
584:     * "OSs Encerradas" ou "Todas". PUBLIC (chamado via BINDEVENT - regra #3).
585:     *--------------------------------------------------------------------------
586:     PROCEDURE AjustarCamposPorSituacao()
587:         LOCAL loc_lHabilita
588:         loc_lHabilita = INLIST(THIS.obj_4c_Situacao.Value, 2, 3)
589: 
590:         THIS.txt_4c_EnInicial.Enabled = loc_lHabilita
591:         THIS.txt_4c_EnFinal.Enabled   = loc_lHabilita
592:     ENDPROC
593: 
594:     *--------------------------------------------------------------------------
595:     * ValidarClasseLostFocus - Lookup de Classificacao (legado: getClass.Valid
596:     * - Seek exato em crListaRemota; sem match, abre fwBuscaSel). PUBLIC +
597:     * LostFocus sem parametros (regra #47), com guarda de reentrancia (o
598:     * picker eh modal e redispara o proprio LostFocus - regra #37).
599:     *--------------------------------------------------------------------------
600:     PROCEDURE ValidarClasseLostFocus()
601:         LOCAL loc_cClasse
602: 
603:         IF THIS.this_lEmLookupClasse
604:             RETURN
605:         ENDIF
606: 
607:         loc_cClasse = ALLTRIM(THIS.txt_4c_Classe.Value)
608: 
609:         IF EMPTY(loc_cClasse)
610:             RETURN
611:         ENDIF
612: 
613:         THIS.this_lEmLookupClasse = .T.
614: 
615:         IF !THIS.this_oBusinessObject.ValidarClasse(loc_cClasse)
616:             THIS.AbrirLookupClasse()
617:         ENDIF
618: 
619:         THIS.this_lEmLookupClasse = .F.
620:     ENDPROC
621: 
622:     *--------------------------------------------------------------------------
623:     * AbrirLookupClasse - Browse de Classificacao (legado: getClass.Valid ->
624:     * CreateObject('fwBuscaSel', 'crListaRemota', 'Codigos', This.Value,
625:     * 'Situacoes') + AddColuna(Codigos/Descs/Prazos) + Show). O helper
626:     * generico AbrirLookupCanonico so cobre 2 colunas - aqui o legado exibe
627:     * TRES (Codigos/Descs/Prazos), entao usa-se o Pattern A manual
628:     * (CREATEOBJECT sem parametros + mAddColuna x3), igual
629:     * FormMun.ValidarUFIBGES. O cursor_4c_Busca ja esta populado por
630:     * THIS.this_oBusinessObject.ValidarClasse() -> BuscarClasses() com a
631:     * lista COMPLETA de classificacoes (o legado nao filtra por prefixo:
632:     * sempre carrega Select Distinct Codigos, Descs, Prazos From SigCdSCl).
633:     * Sem selecao (ESC no legado: This.Value = Iif(Lastkey()=27,'',...)) o
634:     * campo digitado invalido eh ZERADO, nao mantido.
635:     *--------------------------------------------------------------------------
636:     PROCEDURE AbrirLookupClasse()
637:         LOCAL loc_oBusca, loc_cCursor
638:         loc_cCursor = THIS.this_oBusinessObject.this_cCursorBusca
639: 
640:         IF !USED(loc_cCursor)
641:             RETURN
642:         ENDIF
643: 
644:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
645: 
646:         IF VARTYPE(loc_oBusca) = "O"
647:             loc_oBusca.this_cCursorDestino = loc_cCursor
648:             loc_oBusca.this_cTitulo        = "Sele" + CHR(231) + CHR(227) + "o de Classifica" + CHR(231) + CHR(227) + "o"
649:             loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
650:             loc_oBusca.mAddColuna("descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
651:             loc_oBusca.mAddColuna("prazos",  "99999", "Prazo")
652:             loc_oBusca.Show()
653: 
654:             IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
655:                 SELECT (loc_cCursor)
656:                 THIS.txt_4c_Classe.Value = ALLTRIM(codigos)
657:             ELSE
658:                 THIS.txt_4c_Classe.Value = ""
659:             ENDIF
660: 
661:             loc_oBusca.Release()
662:         ENDIF
663:     ENDPROC
664: 
665:     *--------------------------------------------------------------------------
666:     * CarregarDados - Rebinda grd_4c_Dados apos THIS.this_oBusinessObject.
667:     * Apurar() preencher cursor_4c_Dados. Transcricao literal do bloco de
668:     * configuracao de colunas do legado (Commandgroup1.Command2.Click): 7
669:     * colunas fixas + 1 coluna por subclasse com uso (cursor_4c_SubClas.Sel=1)
670:     * + coluna Total. Column.Width vai por ULTIMO (Problema 48/#41 - RecordSource
671:     * reseta largura/cabecalho das colunas).
672:     *--------------------------------------------------------------------------
673:     PROCEDURE CarregarDados()
674:         LOCAL loc_oGrid, loc_oBO, loc_cCampoDin, loc_cColuna, loc_nColAtual
675: 
676:         loc_oGrid = THIS.grd_4c_Dados
677:         loc_oBO   = THIS.this_oBusinessObject
678: 
679:         *-- Legado: "ThisForm.LockScreen = .t." envolve todo o rebind da grade
680:         *-- (ColumnCount + RecordSource + ControlSource/Width de cada coluna),
681:         *-- que aqui pode passar de 10 colunas. Liberado no fim do metodo.
682:         THIS.LockScreen = .T.
683: 
684:         loc_oGrid.RecordSource = ""
685:         loc_oGrid.ColumnCount  = loc_oBO.this_nColunasGrade
686:         loc_oGrid.RecordSource = loc_oBO.this_cCursorDados
687: 
688:         WITH loc_oGrid
689:             .HeaderHeight          = 0
690: 
691:             .Column1.Width         = 60
692:             .Column1.Movable       = .F.
693:             .Column1.Resizable     = .F.
694:             .Column1.ControlSource = loc_oBO.this_cCursorDados + ".Numos"
695: 
696:             .Column2.Width         = 70
697:             .Column2.Movable       = .F.
698:             .Column2.Resizable     = .F.
699:             .Column2.ControlSource = loc_oBO.this_cCursorDados + ".DtAberts"
700: 
701:             .Column3.Width         = 70
702:             .Column3.Movable       = .F.
703:             .Column3.Resizable     = .F.
704:             .Column3.ControlSource = loc_oBO.this_cCursorDados + ".Atendent"
705: 
706:             .Column4.Width         = 70
707:             .Column4.Movable       = .F.
708:             .Column4.Resizable     = .F.
709:             .Column4.ControlSource = loc_oBO.this_cCursorDados + ".DtEncs"
710: 
711:             .Column5.Width         = 70
712:             .Column5.Movable       = .F.
713:             .Column5.Resizable     = .F.

*-- Linhas 763 a 908:
763: 
764:     *--------------------------------------------------------------------------
765:     * BtnExcelClick - legado: Commandgroup1.Command1.Click ("Excel").
766:     * PUBLIC (BINDEVENT - regra #3).
767:     *--------------------------------------------------------------------------
768:     PROCEDURE BtnExcelClick()
769:         LOCAL loc_cArquivo
770: 
771:         IF !USED(THIS.this_oBusinessObject.this_cCursorDados)
772:             MsgAviso("N" + CHR(227) + "o h" + CHR(225) + " nenhum dado selecionado!", ;
773:                      "Aten" + CHR(231) + CHR(227) + "o")
774:             RETURN
775:         ENDIF
776: 
777:         loc_cArquivo = PUTFILE("Nome da Planilha", "", "XLS;TXT")
778: 
779:         IF EMPTY(loc_cArquivo)
780:             RETURN
781:         ENDIF
782: 
783:         IF THIS.this_oBusinessObject.ExportarExcel(loc_cArquivo)
784:             MsgInfo("Planilha Gerada Com Sucesso.", "Confirmar")
785:         ELSE
786:             MsgErro(THIS.this_oBusinessObject.this_cMensagemErro, "Erro ao Exportar")
787:         ENDIF
788:     ENDPROC
789: 
790:     *--------------------------------------------------------------------------
791:     * BtnConsultarClick - legado: Commandgroup1.Command2.Click ("Consulta").
792:     * A propria Apurar() exibe MsgAviso/MsgErro em todo caminho de falha
793:     * (regra #20/#9) - o form nao precisa de ELSE.
794:     *--------------------------------------------------------------------------
795:     PROCEDURE BtnConsultarClick()
796:         THIS.FormParaBO()
797: 
798:         *-- Legado: a 1a instrucao do Command2.Click eh
799:         *-- "ThisForm.Grid1.RecordSource = ''" - solta a grade ANTES de a
800:         *-- apuracao fechar/recriar o cursor que ela exibe (Apurar() faz
801:         *-- USE IN no this_cCursorDados). CarregarDados() refaz o bind
802:         *-- completo depois. Sem isto a 2a consulta derruba o alias com a
803:         *-- grade ainda ligada nele.
804:         THIS.grd_4c_Dados.RecordSource = ""
805: 
806:         IF THIS.this_oBusinessObject.Apurar()
807:             THIS.CarregarDados()
808:         ENDIF
809:     ENDPROC
810: 
811:     *--------------------------------------------------------------------------
812:     * BtnEncerrarClick - legado: Commandgroup1.CmdSair.Click ("Release Windows")
813:     *--------------------------------------------------------------------------
814:     PROCEDURE BtnEncerrarClick()
815:         THIS.Release()
816:     ENDPROC
817: 
818:     *--------------------------------------------------------------------------
819:     * TornarControlesVisiveis - Torna visiveis os controles criados via
820:     * AddObject (que nascem com Visible = .F.), recursivamente.
821:     *--------------------------------------------------------------------------
822:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
823:         LOCAL loc_nI, loc_oControl, loc_nP
824: 
825:         FOR loc_nI = 1 TO par_oContainer.ControlCount
826:             loc_oControl = par_oContainer.Controls(loc_nI)
827: 
828:             IF VARTYPE(loc_oControl) = "O"
829:                 IF PEMSTATUS(loc_oControl, "Visible", 5)
830:                     loc_oControl.Visible = .T.
831:                 ENDIF
832: 
833:                 IF UPPER(loc_oControl.BaseClass) = "PAGEFRAME"
834:                     FOR loc_nP = 1 TO loc_oControl.PageCount
835:                         THIS.TornarControlesVisiveis(loc_oControl.Pages(loc_nP))
836:                     ENDFOR
837:                 ENDIF
838: 
839:                 IF PEMSTATUS(loc_oControl, "ControlCount", 5)
840:                     IF loc_oControl.ControlCount > 0
841:                         THIS.TornarControlesVisiveis(loc_oControl)
842:                     ENDIF
843:                 ENDIF
844:             ENDIF
845:         ENDFOR
846:     ENDPROC
847: 
848:     *--------------------------------------------------------------------------
849:     * FormParaBO - Transfere dados dos filtros do Form para o Business Object
850:     *--------------------------------------------------------------------------
851:     PROCEDURE FormParaBO()
852:         WITH THIS.this_oBusinessObject
853:             .this_cClasse    = ALLTRIM(THIS.txt_4c_Classe.Value)
854:             .this_nSituacao  = THIS.obj_4c_Situacao.Value
855:             .this_dAbInicial = THIS.txt_4c_AbInicial.Value
856:             .this_dAbFinal   = THIS.txt_4c_AbFinal.Value
857:             .this_dEnInicial = THIS.txt_4c_EnInicial.Value
858:             .this_dEnFinal   = THIS.txt_4c_EnFinal.Value
859:         ENDWITH
860:     ENDPROC
861: 
862:     *--------------------------------------------------------------------------
863:     * BOParaForm - Transfere dados do Business Object para os filtros do Form
864:     *--------------------------------------------------------------------------
865:     PROCEDURE BOParaForm()
866:         WITH THIS.this_oBusinessObject
867:             THIS.txt_4c_Classe.Value    = .this_cClasse
868:             THIS.obj_4c_Situacao.Value  = .this_nSituacao
869:             THIS.txt_4c_AbInicial.Value = .this_dAbInicial
870:             THIS.txt_4c_AbFinal.Value   = .this_dAbFinal
871:             THIS.txt_4c_EnInicial.Value = .this_dEnInicial
872:             THIS.txt_4c_EnFinal.Value   = .this_dEnFinal
873:         ENDWITH
874: 
875:         THIS.AjustarCamposPorSituacao()
876:     ENDPROC
877: 
878:     *--------------------------------------------------------------------------
879:     * Destroy - Fecha os cursores proprios desta tela antes de repassar a
880:     * destruicao para FormBase.Destroy (restauracao do menu - regra #29/#58)
881:     *--------------------------------------------------------------------------
882:     PROCEDURE Destroy()
883:         IF USED("cursor_4c_Dados")
884:             USE IN cursor_4c_Dados
885:         ENDIF
886:         IF USED("cursor_4c_DadosTmp")
887:             USE IN cursor_4c_DadosTmp
888:         ENDIF
889:         IF USED("cursor_4c_Apuracao")
890:             USE IN cursor_4c_Apuracao
891:         ENDIF
892:         IF USED("cursor_4c_SubClas")
893:             USE IN cursor_4c_SubClas
894:         ENDIF
895:         IF USED("cursor_4c_Os")
896:             USE IN cursor_4c_Os
897:         ENDIF
898:         IF USED("cursor_4c_OsItens")
899:             USE IN cursor_4c_OsItens
900:         ENDIF
901:         IF USED("cursor_4c_Busca")
902:             USE IN cursor_4c_Busca
903:         ENDIF
904: 
905:         DODEFAULT()
906:     ENDPROC
907: 
908: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigAtAcsBO.prg):
*==============================================================================
* SIGATACSBO.PRG
* Business Object para Acompanhamento do Sac
* Origem legada: SigAtAcs.SCX (form generico - OPERACIONAL)
* Tipo: OPERACIONAL (consulta/apuracao de tempos de atendimento de O.S. do Sac)
* Herda de BusinessBase
*
* Tabelas envolvidas (nomes EXATOS do schema - PILAR 2):
*   SigCdSOs  Ordens de servico do Sac   (chave numos)
*   SigCdSOi  Itens/atendimentos da O.S. (numos + dtatends + hratends)
*   SigCdSCl  Classificacoes/subclasses  (codigos + csubclas)
*
* Propriedades e Init(). A carga e a apuracao usam os cursores declarados
* abaixo, que reproduzem os cursores do Init/Click do SCX legado.
*==============================================================================

DEFINE CLASS SigAtAcsBO AS BusinessBase

    *==========================================================================
    * PROPRIEDADES DE IDENTIFICACAO DA ENTIDADE
    *==========================================================================
    this_cTabela          = "SigCdSOs"      && Tabela principal (O.S. do Sac)
    this_cCampoChave      = "numos"         && PK de SigCdSOs - numeric(10,0)

    *-- Tabelas auxiliares usadas na apuracao (legado: crSigCdSOi / crSigCdSCl)
    this_cTabelaItens     = "SigCdSOi"      && Itens de atendimento da O.S.
    this_cTabelaClasses   = "SigCdSCl"      && Classificacoes e subclasses

    *==========================================================================
    * PROPRIEDADES DE FILTRO (espelham os controles da tela)
    *   getClass       -> this_cClasse     (SigCdSCl.codigos / SigCdSOs.class)
    *   Optiongroup1   -> this_nSituacao   (indice 1-based do OptionGroup)
    *   GetAbInicial   -> this_dAbInicial  (legado: GetAbInicial.Value = Ctod(""))
    *   GetAbFinal     -> this_dAbFinal
    *   GetEnInicial   -> this_dEnInicial
    *   GetEnFinal     -> this_dEnFinal
    *==========================================================================
    this_cClasse          = ""              && Classificacao - char(20)

    *-- OptionGroup de 3 botoes, com Value = 1 no SCX legado.
    *-- O valor eh o INDICE do botao marcado (1-based), nunca logico:
    *--   1 = OSs Abertas / 2 = OSs Encerradas / 3 = Todas
    this_nSituacao        = 1

    this_dAbInicial       = {}              && Abertura - data inicial
    this_dAbFinal         = {}              && Abertura - data final
    this_dEnInicial       = {}              && Encerramento - data inicial
    this_dEnFinal         = {}              && Encerramento - data final

    *==========================================================================
    * PROPRIEDADES DE DESCRICAO DO LOOKUP DE CLASSIFICACAO
    *   Browse legado (fwBuscaSel) exibe Codigos / Descs / Prazos de SigCdSCl
    *==========================================================================
    this_cDescClasse      = ""              && SigCdSCl.descs  - char(40)
    this_nPrazoClasse     = 0               && SigCdSCl.prazos - numeric(3,0)

    *==========================================================================
    * NOMES DOS CURSORES (PILAR 3 - nomes novos, cursor_4c_*)
    *   crSigCdSCl    -> cursor_4c_SubClas    subclasses + flag de selecao
    *   crSigCdSOs    -> cursor_4c_Os         O.S. selecionadas pelo filtro
    *   crSigCdSOi    -> cursor_4c_OsItens    atendimentos de uma O.S.
    *   TmpSacOs      -> cursor_4c_Apuracao   apuracao NUMERICA (minutos)
    *   TmpSacOsN     -> cursor_4c_Dados      grade exibida (colunas CHAR)
    *   crListaRemota -> cursor_4c_Busca      lookup de classificacao
    *==========================================================================
    this_cCursorDados     = "cursor_4c_Dados"
    this_cCursorApuracao  = "cursor_4c_Apuracao"
    this_cCursorSubClas   = "cursor_4c_SubClas"
    this_cCursorOs        = "cursor_4c_Os"
    this_cCursorOsItens   = "cursor_4c_OsItens"
    this_cCursorBusca     = "cursor_4c_Busca"
    this_cCursorTemp      = "cursor_4c_DadosTmp"

    *==========================================================================
    * ESTRUTURAS DINAMICAS DOS CURSORES DE APURACAO
    * O legado monta a lista de campos em tempo de execucao (lcCampos/lcCampo1),
    * porque o numero de colunas de subclasse depende da classificacao escolhida.
    *==========================================================================
    this_cEstruturaApuracao = ""            && legado: lcCampos (campos numericos)
    this_cEstruturaGrade    = ""            && legado: lcCampo1 (campos char)

    *==========================================================================
    * CONTADORES E TOTALIZADORES DA APURACAO
    *   lnSubc    -> this_nQtdSubClas         subclasses da classificacao
    *   lnSub1    -> this_nQtdSubClasUsadas   subclasses com tempo > 0 (exibidas)
    *   lnTotDias -> this_nTotalDias          soma dos dias entre abertura e encerramento
    *   lnTotGer  -> this_nTotalGeral         soma geral de minutos
    *==========================================================================
    this_nQtdSubClas        = 0
    this_nQtdSubClasUsadas  = 0
    this_nTotalDias         = 0
    this_nTotalGeral        = 0
    this_nQtdOs             = 0             && O.S. apuradas (sem linhas de total)
    this_nColunasGrade      = 0             && ColumnCount da grade: subclasses + 8

    *==========================================================================
    * DETALHE DA O.S. CORRENTE (mapeado por CarregarDoCursor a partir de
    * cursor_4c_Os - SigCdSOs). Usado quando o Form exibe o detalhe de uma
    * O.S. selecionada na grade de apuracao.
    *==========================================================================
    this_nOsNumOs      = 0
    this_cOsClasse     = ""
    this_dOsDtAberts   = {}
    this_cOsHrAberts   = ""
    this_cOsAtends     = ""
    this_dOsDtEncs     = {}
    this_cOsHrEncs     = ""
    this_cOsAtdEncs    = ""

    *==========================================================================
    * INIT - Construtor
    * Nao pode retornar .F. em condicao normal: Init do BO devolvendo falso
    * mata a instanciacao do form inteiro.
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        TRY
            DODEFAULT()

            *-- Identificacao da entidade (nomes EXATOS do schema)
            THIS.this_cTabela        = "SigCdSOs"
            THIS.this_cCampoChave    = "numos"
            THIS.this_cTabelaItens   = "SigCdSOi"
            THIS.this_cTabelaClasses = "SigCdSCl"

            *-- Cursores usados pela apuracao e pela grade
            THIS.this_cCursorDados    = "cursor_4c_Dados"
            THIS.this_cCursorApuracao = "cursor_4c_Apuracao"
            THIS.this_cCursorSubClas  = "cursor_4c_SubClas"
            THIS.this_cCursorOs       = "cursor_4c_Os"
            THIS.this_cCursorOsItens  = "cursor_4c_OsItens"
            THIS.this_cCursorBusca    = "cursor_4c_Busca"
            THIS.this_cCursorTemp     = "cursor_4c_DadosTmp"

            *-- Filtros nascem vazios, como no Init legado
            *-- (GetAbInicial/GetAbFinal/GetEnInicial/GetEnFinal recebem Ctod(""))
            THIS.this_cClasse      = ""
            THIS.this_nSituacao    = 1
            THIS.this_dAbInicial   = {}
            THIS.this_dAbFinal     = {}
            THIS.this_dEnInicial   = {}
            THIS.this_dEnFinal     = {}

            THIS.this_cDescClasse  = ""
            THIS.this_nPrazoClasse = 0

            *-- Detalhe de O.S. corrente (preenchido por CarregarDoCursor)
            THIS.this_nOsNumOs    = 0
            THIS.this_cOsClasse   = ""
            THIS.this_dOsDtAberts = {}
            THIS.this_cOsHrAberts = ""
            THIS.this_cOsAtends   = ""
            THIS.this_dOsDtEncs   = {}
            THIS.this_cOsHrEncs   = ""
            THIS.this_cOsAtdEncs  = ""

            *-- Estruturas dinamicas e totalizadores zerados
            THIS.this_cEstruturaApuracao = ""
            THIS.this_cEstruturaGrade    = ""
            THIS.this_nQtdSubClas        = 0
            THIS.this_nQtdSubClasUsadas  = 0
            THIS.this_nTotalDias         = 0
            THIS.this_nTotalGeral        = 0
            THIS.this_nQtdOs             = 0
            THIS.this_nColunasGrade      = 0

            *-- Tela de consulta: nao entra em modo de edicao de registro
            THIS.this_lEmEdicao       = .F.
            THIS.this_lNovoRegistro   = .F.
            THIS.this_lDadosAlterados = .F.
            THIS.this_cMensagemErro   = ""
            THIS.this_lErroExibido    = .F.

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro("Erro ao inicializar SigAtAcsBO:" + CHR(13) + ;
                    loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro")
            THIS.this_lErroExibido = .T.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BO SOMENTE-LEITURA: o legado (Commandgroup1.Click) nunca grava em
    * SigCdSOs/SigCdSOi/SigCdSCl - toda escrita do SCX eh "Replace ... In"
    * sobre os cursores LOCAIS TmpSacOs/TmpSacOsN (aqui cursor_4c_Apuracao/
    * cursor_4c_Dados), nunca TABLEUPDATE nem .AddCursor remoto. Por isso
    * Inserir()/Atualizar()/ExecutarExclusao() nao sao sobrescritos aqui: o
    * comportamento padrao herdado de BusinessBase ja eh o correto.
    *==========================================================================

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Mapeia o registro corrente de cursor_4c_Os
    * (SigCdSOs) para as propriedades this_nOs*/this_cOs*/this_dOs*. Usado
    * quando o Form exibe o detalhe de uma O.S. selecionada na grade.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF !EMPTY(par_cAliasCursor) AND USED(par_cAliasCursor) AND !EOF(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_nOsNumOs    = NVL(numos, 0)
            THIS.this_cOsClasse   = TratarNulo(class, "C")
            THIS.this_dOsDtAberts = IIF(!EMPTY(dtaberts), TTOD(dtaberts), {})
            THIS.this_cOsHrAberts = TratarNulo(hraberts, "C")
            THIS.this_cOsAtends   = TratarNulo(atends, "C")
            THIS.this_dOsDtEncs   = IIF(!EMPTY(dtencs), TTOD(dtencs), {})
            THIS.this_cOsHrEncs   = TratarNulo(hrencs, "C")
            THIS.this_cOsAtdEncs  = TratarNulo(atdencs, "C")
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Chave da O.S. atualmente mapeada por
    * CarregarDoCursor (SigCdSOs.numos)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN TRANSFORM(THIS.this_nOsNumOs)
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarClasses - Carrega cursor_4c_Busca com as classificacoes
    * distintas de SigCdSCl.
    * Legado (getClass.Valid):
    *   Select Distinct Codigos, Descs, Prazos From SigCdSCl
    *   Order By Codigos, Descs, Prazos
    *--------------------------------------------------------------------------
    FUNCTION BuscarClasses()
        LOCAL loc_lSucesso, loc_cSQL, loc_nResultado, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        TRY
            IF USED(THIS.this_cCursorBusca)
                USE IN (THIS.this_cCursorBusca)
            ENDIF

            loc_cSQL = "SELECT DISTINCT codigos, descs, prazos FROM SigCdScl" + ;
                       " ORDER BY codigos, descs, prazos"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorBusca)

            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao buscar classifica" + CHR(231) + CHR(245) + "es:" + ;
                    CHR(13) + CapturarErroSQL()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro SQL")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * ValidarClasse - Confere se a classificacao digitada existe em
    * SigCdSCl (legado: getClass.Valid -> Seek(This.Value, 'crListaRemota',
    * 'Codigos')). Em caso de match exato, preenche this_cDescClasse /
    * this_nPrazoClasse. Nao abre o picker - isso fica no Form.
    *--------------------------------------------------------------------------
    FUNCTION ValidarClasse(par_cClasse)
        LOCAL loc_lAchou
        loc_lAchou = .F.

        THIS.this_cDescClasse  = ""
        THIS.this_nPrazoClasse = 0

        IF EMPTY(par_cClasse)
            RETURN .F.
        ENDIF

        IF !THIS.BuscarClasses()
            RETURN .F.
        ENDIF

        IF USED(THIS.this_cCursorBusca)
            SELECT (THIS.this_cCursorBusca)
            LOCATE FOR ALLTRIM(UPPER(codigos)) == ALLTRIM(UPPER(par_cClasse))
            IF FOUND()
                THIS.this_cDescClasse  = TratarNulo(descs, "C")
                THIS.this_nPrazoClasse = NVL(prazos, 0)
                loc_lAchou = .T.
            ENDIF
        ENDIF

        RETURN loc_lAchou
    ENDFUNC

    *--------------------------------------------------------------------------
    * TransMtoH - Converte minutos (podem ser negativos) para o formato
    * "NNND HH:MM:SS" exibido na grade. Transcricao literal da PROCEDURE
    * transmtoh do SCX legado (THIS.pMinutos -> par_nMinutos).
    *--------------------------------------------------------------------------
    FUNCTION TransMtoH(par_nMinutos)
        LOCAL loc_cHoras, loc_nSegundos, loc_nMinRound, loc_nDifMin
        LOCAL loc_nDifMina, loc_nMinRounda, loc_nMinutosa
        LOCAL loc_cTMinutos, loc_cTHoras, loc_nDias, loc_nHoras

        IF par_nMinutos = 0
            loc_cHoras = "000:00:00"
        ELSE
            loc_nSegundos = INT((par_nMinutos - INT(par_nMinutos)) * 60)

            IF par_nMinutos < 0
                loc_nMinRound = ROUND(par_nMinutos / 60 + 0.5, 0)
            ELSE
                loc_nMinRound = ROUND(par_nMinutos / 60 - 0.5, 0)
            ENDIF

            loc_nDifMin = par_nMinutos - loc_nMinRound * 60

            IF loc_nDifMin < 0 OR loc_nMinRound < 0

                loc_nDifMina   = loc_nDifMin
                loc_nMinRounda = loc_nMinRound

                IF loc_nDifMina < 0
                    loc_nDifMina = loc_nDifMina * (-1)
                ENDIF

                IF loc_nMinRounda < 0
                    loc_nMinRounda = (-1) * loc_nMinRounda
                ENDIF

                loc_nMinutosa = par_nMinutos
                IF par_nMinutos < 0
                    loc_nMinutosa = par_nMinutos * -1
                ENDIF

                IF loc_nDifMin > -10
                    IF loc_nMinutosa >= 600 OR loc_nMinRound >= -10
                        loc_cHoras = "-" + PADL(ALLTRIM(STR(loc_nMinRounda, 2)), 3, "0") + ":0" + STR(loc_nDifMina, 1)
                    ELSE
                        loc_cHoras = "-" + STR(loc_nMinRounda, 1) + ":0" + STR(loc_nDifMina, 1)
                    ENDIF
                ELSE
                    IF loc_nMinutosa >= 600 OR loc_nMinRound >= -10
                        loc_cHoras = "-" + PADL(ALLTRIM(STR(loc_nMinRounda, 2)), 3, "0") + ":" + STR(loc_nDifMina, 2)
                    ELSE
                        loc_cHoras = "-" + STR(loc_nMinRounda, 1) + ":" + STR(loc_nDifMina, 2)
                    ENDIF
                ENDIF

            ELSE
                loc_cTMinutos = TRANSFORM(loc_nDifMin, "@L 99")
                loc_cTHoras   = TRANSFORM(loc_nMinRound, "@L 9999")

                IF par_nMinutos < 60000
                    loc_cTHoras = TRANSFORM(loc_nMinRound, "@L 999")
                ENDIF

                loc_cHoras = loc_cTHoras + ":" + loc_cTMinutos
            ENDIF

            loc_cHoras = loc_cHoras + ":" + TRANSFORM(loc_nSegundos, "@L 99")
        ENDIF

        loc_nDias  = INT(VAL(LEFT(loc_cHoras, AT(":", loc_cHoras) - 1)) / 24)
        loc_nHoras = VAL(LEFT(loc_cHoras, AT(":", loc_cHoras) - 1)) - (loc_nDias * 24)
        loc_cHoras = TRANSFORM(loc_nDias, "@L 999") + "D " + TRANSFORM(loc_nHoras, "@L 99") + ;
            SUBSTR(loc_cHoras, AT(":", loc_cHoras))

        RETURN loc_cHoras
    ENDFUNC

    *--------------------------------------------------------------------------
    * Apurar - Replica Commandgroup1.Command2.Click do SCX legado ("Consulta").
    * Monta cursor_4c_SubClas (subclasses da classificacao), cursor_4c_Os
    * (O.S. do periodo/situacao filtrados), acumula o tempo gasto em cada
    * subclasse por O.S. (cursor_4c_Apuracao, numerico) e gera a grade de
    * exibicao formatada em "NNND HH:MM:SS" (cursor_4c_Dados, char).
    *--------------------------------------------------------------------------
    FUNCTION Apurar()
        LOCAL loc_lSucesso, loc_oErro, loc_lProsseguir
        LOCAL loc_dAbInis, loc_dAbFins, loc_dEnInis, loc_dEnFins
        LOCAL loc_dtAbFinsLim, loc_dtEnFinsLim
        LOCAL loc_cSQL, loc_nResultado, loc_cCampos, loc_nSubcTotal
        LOCAL loc_nPos, loc_nTotDias, loc_dDHIni, loc_dDHFim, loc_cClasseAnt
        LOCAL loc_cCampoDin, loc_cCampoDin2, loc_nRecnoCl, loc_nTotGer
        LOCAL loc_cCampo1, loc_nSub1, loc_nTotal, loc_nValorSubc
        LOCAL loc_nNumOsAtual, loc_dDtAbertsAtual, loc_cHrAbertsAtual
        LOCAL loc_cAtendsAtual, loc_dDtEncsAtual, loc_cHrEncsAtual, loc_cAtdEncsAtual
        LOCAL loc_cNumOsAtual2, loc_dDtAbertsAtual2, loc_cAtendentAtual2
        LOCAL loc_dDtEncsAtual2, loc_cUsuarEncsAtual2, loc_nDiasAtual2, loc_nTAbertsAtual2, loc_nTotalAtual2

        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        loc_dAbInis = THIS.this_dAbInicial
        loc_dAbFins = THIS.this_dAbFinal
        loc_dEnInis = THIS.this_dEnInicial
        loc_dEnFins = THIS.this_dEnFinal

        *-- Validacoes de data - transcricao literal do Command2.Click legado
        IF INLIST(THIS.this_nSituacao, 1, 3)
            IF EMPTY(loc_dAbInis)
                THIS.this_cMensagemErro = "Data Inicial Inv" + CHR(225) + "lida!"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF EMPTY(loc_dAbFins)
                THIS.this_cMensagemErro = "Data Final Inv" + CHR(225) + "lida!"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF loc_dAbInis > loc_dAbFins
                THIS.this_cMensagemErro = "Data Final Deve ser Maior que Inicial! (Data Abertura)"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF !EMPTY(loc_dEnInis) AND !EMPTY(loc_dEnFins) AND loc_dEnInis > loc_dEnFins
                THIS.this_cMensagemErro = "Data Final Deve ser Maior que Inicial! (Data Encerramento)"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
        ELSE
            IF EMPTY(loc_dEnInis)
                THIS.this_cMensagemErro = "Data Inicial Inv" + CHR(225) + "lida!"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF EMPTY(loc_dEnFins)
                THIS.this_cMensagemErro = "Data Final Inv" + CHR(225) + "lida!"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF loc_dEnInis > loc_dEnFins
                THIS.this_cMensagemErro = "Data Final Deve ser Maior que Inicial! (Data Encerramento)"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
            IF !EMPTY(loc_dAbInis) AND !EMPTY(loc_dAbFins) AND loc_dAbInis > loc_dAbFins
                THIS.this_cMensagemErro = "Data Final Deve ser Maior que Inicial! (Data Abertura)"
                MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                RETURN .F.
            ENDIF
        ENDIF

        TRY
            *-- Fecha cursores de uma apuracao anterior (buffer sujo - regra #52)
            IF USED(THIS.this_cCursorSubClas)
                USE IN (THIS.this_cCursorSubClas)
            ENDIF
            IF USED(THIS.this_cCursorOs)
                USE IN (THIS.this_cCursorOs)
            ENDIF
            IF USED(THIS.this_cCursorOsItens)
                USE IN (THIS.this_cCursorOsItens)
            ENDIF
            IF USED(THIS.this_cCursorApuracao)
                USE IN (THIS.this_cCursorApuracao)
            ENDIF
            IF USED(THIS.this_cCursorDados)
                USE IN (THIS.this_cCursorDados)
            ENDIF

            *-- 1) Subclasses da classificacao (legado: lcQrySacCl)
            loc_cSQL = "SELECT csubclas, 0 AS Sel FROM SigCdScl" + ;
                       " WHERE codigos = " + EscaparSQL(THIS.this_cClasse) + ;
                       " ORDER BY csubclas"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorSubClas)

            loc_lProsseguir = (loc_nResultado >= 0)
            IF !loc_lProsseguir
                THIS.this_cMensagemErro = "Erro ao consultar subclasses:" + CHR(13) + CapturarErroSQL()
            ENDIF

            IF loc_lProsseguir
                *-- 2) Estrutura dinamica do cursor numerico de apuracao
                *--    (legado: lcCampos - uma coluna por subclasse)
                loc_cCampos = "NumOs c(40), DtAberts D, Atendent c(10), DtEncs D, " + ;
                              "UsuarEncs c(10), Dias n(5,2), TAberts n(12,2),"

                loc_nSubcTotal = 0
                SELECT (THIS.this_cCursorSubClas)
                GO TOP
                SCAN
                    loc_nSubcTotal = loc_nSubcTotal + 1
                    loc_cCampos = loc_cCampos + "cSubClas" + ALLTRIM(STR(loc_nSubcTotal)) + " n(10,2), "
                ENDSCAN
                loc_cCampos = loc_cCampos + " Total n(12,2)"

                THIS.this_cEstruturaApuracao = loc_cCampos
                THIS.this_nQtdSubClas        = loc_nSubcTotal

                CREATE CURSOR (THIS.this_cCursorApuracao) (&loc_cCampos)

                *-- Acumuladores: linha 1 = tempo "em aberto" (antes da 1a
                *-- classificacao); linha N+1 = tempo total na subclasse N
                LOCAL ARRAY loc_aTotais[1]
                DIMENSION loc_aTotais[loc_nSubcTotal + 1, 2]
                FOR loc_nPos = 1 TO ALEN(loc_aTotais, 1)
                    loc_aTotais[loc_nPos, 1] = 0
                    loc_aTotais[loc_nPos, 2] = 0
                ENDFOR
                loc_nTotDias = 0

                *-- 3) O.S. do periodo/situacao filtrados (legado: lcQrySacOs)
                IF INLIST(THIS.this_nSituacao, 1, 3)
                    loc_dtAbFinsLim = CTOT(DTOC(loc_dAbFins) + " 23:59:59")
                    loc_cSQL = "SELECT * FROM SigCdSos WHERE class = " + EscaparSQL(THIS.this_cClasse) + ;
                               " AND dtaberts BETWEEN " + FormatarDataSQL(loc_dAbInis) + ;
                               " AND " + FormatarDataSQL(loc_dtAbFinsLim)
                    IF THIS.this_nSituacao = 1
                        loc_cSQL = loc_cSQL + " AND dtencs IS NULL"
                    ELSE
                        IF !EMPTY(loc_dEnInis) AND !EMPTY(loc_dEnFins)
                            loc_dtEnFinsLim = CTOT(DTOC(loc_dEnFins) + " 23:59:59")
                            loc_cSQL = loc_cSQL + " AND dtencs BETWEEN " + FormatarDataSQL(loc_dEnInis) + ;
                                       " AND " + FormatarDataSQL(loc_dtEnFinsLim)
                        ENDIF
                    ENDIF
                ELSE
                    loc_dtEnFinsLim = CTOT(DTOC(loc_dEnFins) + " 23:59:59")
                    loc_cSQL = "SELECT * FROM SigCdSos WHERE class = " + EscaparSQL(THIS.this_cClasse) + ;
                               " AND dtencs BETWEEN " + FormatarDataSQL(loc_dEnInis) + ;
                               " AND " + FormatarDataSQL(loc_dtEnFinsLim)
                    IF !EMPTY(loc_dAbInis) AND !EMPTY(loc_dAbFins)
                        loc_dtAbFinsLim = CTOT(DTOC(loc_dAbFins) + " 23:59:59")
                        loc_cSQL = loc_cSQL + " AND dtaberts BETWEEN " + FormatarDataSQL(loc_dAbInis) + ;
                                   " AND " + FormatarDataSQL(loc_dtAbFinsLim)
                    ENDIF
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorOs)

                loc_lProsseguir = (loc_nResultado >= 0)
                IF !loc_lProsseguir
                    THIS.this_cMensagemErro = "Erro ao consultar O.S.:" + CHR(13) + CapturarErroSQL()
                ENDIF
            ENDIF

            IF loc_lProsseguir
                *-- 4) Para cada O.S., busca os itens de atendimento e acumula
                *--    o tempo gasto em cada subclasse (legado: Scan principal)
                SELECT (THIS.this_cCursorOs)
                GO TOP
                SCAN
                    loc_nNumOsAtual    = numos
                    loc_dDtAbertsAtual = dtaberts
                    loc_cHrAbertsAtual = hraberts
                    loc_cAtendsAtual   = atends
                    loc_dDtEncsAtual   = dtencs
                    loc_cHrEncsAtual   = hrencs
                    loc_cAtdEncsAtual  = atdencs

                    loc_cSQL = "SELECT * FROM SigCdSoi WHERE numos = " + TRANSFORM(loc_nNumOsAtual) + ;
                               " ORDER BY numos, dtatends, hratends"
                    SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorOsItens)

                    SELECT (THIS.this_cCursorApuracao)
                    APPEND BLANK
                    REPLACE NumOs     WITH ALLTRIM(STR(loc_nNumOsAtual)), ;
                            DtAberts  WITH ConverterParaData(loc_dDtAbertsAtual), ;
                            DtEncs    WITH IIF(!EMPTY(loc_dDtEncsAtual), ConverterParaData(loc_dDtEncsAtual), {}), ;
                            Dias      WITH IIF(!EMPTY(loc_dDtEncsAtual), ConverterParaData(loc_dDtEncsAtual) - ConverterParaData(loc_dDtAbertsAtual), 0), ;
                            Atendent  WITH loc_cAtendsAtual, ;
                            UsuarEncs WITH loc_cAtdEncsAtual

                    loc_nTotDias = loc_nTotDias + IIF(!EMPTY(loc_dDtEncsAtual), ;
                        ConverterParaData(loc_dDtEncsAtual) - ConverterParaData(loc_dDtAbertsAtual), 0)

                    loc_dDHIni     = CTOT(DTOC(ConverterParaData(loc_dDtAbertsAtual)) + " " + ALLTRIM(loc_cHrAbertsAtual))
                    loc_cClasseAnt = ""

                    IF USED(THIS.this_cCursorOsItens)
                        SELECT (THIS.this_cCursorOsItens)
                        GO TOP
                        SCAN
                            IF !EMPTY(csubclas)
                                loc_dDHFim = CTOT(DTOC(TTOD(dtatends)) + " " + ALLTRIM(hratends))

                                IF EMPTY(loc_cClasseAnt)
                                    SELECT (THIS.this_cCursorApuracao)
                                    REPLACE TAberts WITH TAberts + INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                                    loc_aTotais[1, 1] = loc_aTotais[1, 1] + INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                                    loc_aTotais[1, 2] = loc_aTotais[1, 2] + 1
                                ELSE
                                    SELECT (THIS.this_cCursorSubClas)
                                    LOCATE FOR csubclas = loc_cClasseAnt
                                    IF FOUND()
                                        loc_nRecnoCl  = RECNO(THIS.this_cCursorSubClas)
                                        loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nRecnoCl))

                                        SELECT (THIS.this_cCursorApuracao)
                                        IF EVALUATE(loc_cCampoDin) = 0
                                            loc_aTotais[loc_nRecnoCl + 1, 2] = loc_aTotais[loc_nRecnoCl + 1, 2] + 1
                                        ENDIF
                                        REPLACE (loc_cCampoDin) WITH EVALUATE(loc_cCampoDin) + ;
                                            INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                                        loc_aTotais[loc_nRecnoCl + 1, 1] = loc_aTotais[loc_nRecnoCl + 1, 1] + ;
                                            INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                                    ENDIF
                                ENDIF

                                loc_cClasseAnt = csubclas
                                loc_dDHIni = loc_dDHFim
                            ENDIF
                        ENDSCAN
                    ENDIF

                    IF !EMPTY(loc_dDtEncsAtual)
                        loc_dDHFim = CTOT(DTOC(ConverterParaData(loc_dDtEncsAtual)) + " " + ALLTRIM(loc_cHrEncsAtual))

                        SELECT (THIS.this_cCursorSubClas)
                        LOCATE FOR csubclas = loc_cClasseAnt
                        IF FOUND()
                            loc_nRecnoCl  = RECNO(THIS.this_cCursorSubClas)
                            loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nRecnoCl))

                            SELECT (THIS.this_cCursorApuracao)
                            IF EVALUATE(loc_cCampoDin) = 0
                                loc_aTotais[loc_nRecnoCl + 1, 2] = loc_aTotais[loc_nRecnoCl + 1, 2] + 1
                            ENDIF
                            REPLACE (loc_cCampoDin) WITH EVALUATE(loc_cCampoDin) + ;
                                INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                            loc_aTotais[loc_nRecnoCl + 1, 1] = loc_aTotais[loc_nRecnoCl + 1, 1] + ;
                                INT((loc_dDHFim - loc_dDHIni) / 60 + 0.001)
                        ENDIF
                    ENDIF
                ENDSCAN

                loc_nTotGer = loc_aTotais[1, 1]

                SELECT (THIS.this_cCursorApuracao)

                IF RECCOUNT() = 0
                    THIS.this_cMensagemErro = "Nenhum Registro Selecionado!"
                    MsgAviso(THIS.this_cMensagemErro, "Aten" + CHR(231) + CHR(227) + "o")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                *-- 5) Linhas de totais (TOTAIS / MEDIA / TOTAL OSs)
                APPEND BLANK
                REPLACE NumOs WITH "TOTAIS", ;
                        Dias WITH loc_nTotDias, ;
                        TAberts WITH loc_aTotais[1, 1]

                FOR loc_nPos = 1 TO ALEN(loc_aTotais, 1) - 1
                    loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nPos))
                    REPLACE (loc_cCampoDin) WITH loc_aTotais[loc_nPos + 1, 1]
                    loc_nTotGer = loc_nTotGer + loc_aTotais[loc_nPos + 1, 1]
                ENDFOR
                REPLACE Total WITH loc_nTotGer

                APPEND BLANK
                REPLACE NumOs WITH "MEDIA", ;
                        TAberts WITH loc_aTotais[1, 1] / loc_aTotais[1, 2]

                FOR loc_nPos = 1 TO ALEN(loc_aTotais, 1) - 1
                    loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nPos))
                    REPLACE (loc_cCampoDin) WITH IIF(loc_aTotais[loc_nPos + 1, 2] = 0, 0, ;
                        loc_aTotais[loc_nPos + 1, 1] / loc_aTotais[loc_nPos + 1, 2])
                ENDFOR
                REPLACE Total WITH loc_nTotGer / (RECCOUNT() - 2)

                APPEND BLANK
                REPLACE NumOs WITH "TOTAL OSs", ;
                        Dias WITH RECCOUNT() - 3

                THIS.this_nQtdOs = RECCOUNT() - 3

                GO TOP

                *-- 6) Estrutura dinamica do cursor de exibicao (CHAR) - soh
                *--    as subclasses com uso (legado: lcCampo1 + Sel)
                loc_cCampo1 = "NumOs c(40), DtAberts c(12), Atendent c(10), DtEncs c(12), " + ;
                              "UsuarEncs c(10), Dias c(6), TAberts c(13),"

                loc_nSub1 = 0

                SELECT (THIS.this_cCursorSubClas)
                GO TOP
                SCAN
                    loc_nRecnoCl  = RECNO(THIS.this_cCursorSubClas)
                    loc_cCampoDin = "cSubClas" + ALLTRIM(STR(loc_nRecnoCl))

                    loc_nTotal = 0
                    SELECT (THIS.this_cCursorApuracao)
                    GO TOP
                    SCAN
                        IF VAL(NumOs) <> 0
                            loc_nTotal = loc_nTotal + EVALUATE(loc_cCampoDin)
                        ENDIF
                    ENDSCAN

                    IF loc_nTotal > 0
                        loc_nSub1 = loc_nSub1 + 1
                        loc_cCampo1 = loc_cCampo1 + "cSubClas" + ALLTRIM(STR(loc_nSub1)) + " c(20), "
                        SELECT (THIS.this_cCursorSubClas)
                        REPLACE Sel WITH 1
                    ENDIF
                ENDSCAN

                loc_cCampo1 = loc_cCampo1 + " Total c(20)"

                THIS.this_cEstruturaGrade   = loc_cCampo1
                THIS.this_nQtdSubClasUsadas = loc_nSub1
                THIS.this_nColunasGrade     = loc_nSub1 + 8

                CREATE CURSOR (THIS.this_cCursorDados) (&loc_cCampo1)

                SELECT (THIS.this_cCursorDados)
                APPEND BLANK
                REPLACE NumOs WITH "O.S.", ;
                        DtAberts WITH "Dt. Abertura", ;
                        Atendent WITH "Atendente", ;
                        DtEncs WITH "Dt. Encer.", ;
                        UsuarEncs WITH "Usua.Encer", ;
                        Dias WITH "Dias", ;
                        TAberts WITH "Abertura"

                loc_nSubcTotal = 0
                SELECT (THIS.this_cCursorSubClas)
                GO TOP
                SCAN
                    IF Sel = 1
                        loc_nSubcTotal = loc_nSubcTotal + 1
                        loc_cCampoDin  = "cSubClas" + ALLTRIM(STR(loc_nSubcTotal))
                        loc_cClasseAnt = csubclas
                        SELECT (THIS.this_cCursorDados)
                        REPLACE (loc_cCampoDin) WITH loc_cClasseAnt
                        SELECT (THIS.this_cCursorSubClas)
                    ENDIF
                ENDSCAN

                SELECT (THIS.this_cCursorDados)
                REPLACE Total WITH "Total Geral"

                *-- 7) Preenche uma linha da grade de exibicao por O.S./total
                SELECT (THIS.this_cCursorApuracao)
                GO TOP
                SCAN
                    loc_cNumOsAtual2      = NumOs
                    loc_dDtAbertsAtual2   = DtAberts
                    loc_cAtendentAtual2   = Atendent
                    loc_dDtEncsAtual2     = DtEncs
                    loc_cUsuarEncsAtual2  = UsuarEncs
                    loc_nDiasAtual2       = Dias
                    loc_nTAbertsAtual2    = TAberts
                    loc_nTotalAtual2      = Total

                    SELECT (THIS.this_cCursorDados)
                    APPEND BLANK
                    REPLACE NumOs     WITH loc_cNumOsAtual2, ;
                            DtAberts  WITH DTOC(loc_dDtAbertsAtual2), ;
                            Atendent  WITH loc_cAtendentAtual2, ;
                            DtEncs    WITH DTOC(loc_dDtEncsAtual2), ;
                            UsuarEncs WITH loc_cUsuarEncsAtual2, ;
                            Dias      WITH STR(loc_nDiasAtual2, 4, 2), ;
                            TAberts   WITH STR(loc_nTAbertsAtual2, 10, 2)

                    loc_nSubcTotal = 0
                    loc_nSub1      = 0
                    loc_nTotal     = 0

                    SELECT (THIS.this_cCursorSubClas)
                    GO TOP
                    SCAN
                        loc_nSubcTotal = loc_nSubcTotal + 1
                        IF Sel = 1
                            loc_nSub1 = loc_nSub1 + 1
                            loc_cCampoDin  = "cSubClas" + ALLTRIM(STR(loc_nSubcTotal))
                            loc_cCampoDin2 = "cSubClas" + ALLTRIM(STR(loc_nSub1))

                            SELECT (THIS.this_cCursorApuracao)
                            loc_nValorSubc = EVALUATE(loc_cCampoDin)
                            SELECT (THIS.this_cCursorDados)
                            REPLACE (loc_cCampoDin2) WITH THIS.TransMtoH(loc_nValorSubc)
                            loc_nTotal = loc_nTotal + loc_nValorSubc
                            SELECT (THIS.this_cCursorSubClas)
                        ENDIF
                    ENDSCAN

                    SELECT (THIS.this_cCursorDados)
                    IF UPPER(loc_cNumOsAtual2) <> "MEDIA"
                        REPLACE Total WITH THIS.TransMtoH(loc_nTotal)
                    ELSE
                        REPLACE Total WITH THIS.TransMtoH(loc_nTotalAtual2)
                    ENDIF

                    SELECT (THIS.this_cCursorApuracao)
                ENDSCAN

                SELECT (THIS.this_cCursorDados)
                GO TOP

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro ao apurar")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * ExportarExcel - Grava cursor_4c_Dados no arquivo informado (legado:
    * Commandgroup1.Command1.Click). O Form eh quem resolve o nome do
    * arquivo (PutFile) e passa o caminho completo aqui.
    *--------------------------------------------------------------------------
    FUNCTION ExportarExcel(par_cArquivo)
        LOCAL loc_lSucesso, loc_cPasta, loc_lPastaOk, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        IF EMPTY(par_cArquivo)
            RETURN .F.
        ENDIF

        IF !USED(THIS.this_cCursorDados)
            THIS.this_cMensagemErro = "N" + CHR(227) + "o h" + CHR(225) + " nenhum dado selecionado!"
            RETURN .F.
        ENDIF

        TRY
            loc_cPasta   = JUSTPATH(ALLTRIM(par_cArquivo))
            loc_lPastaOk = .T.

            IF !EMPTY(loc_cPasta) AND !DIRECTORY(loc_cPasta)
                MD (loc_cPasta)
                loc_lPastaOk = DIRECTORY(loc_cPasta)
            ENDIF

            IF loc_lPastaOk
                SELECT (THIS.this_cCursorDados)
                GO TOP

                IF LOWER(ALLTRIM(JUSTEXT(par_cArquivo))) == "xls"
                    COPY TO (par_cArquivo) TYPE XL5
                ELSE
                    COPY TO (par_cArquivo) DELIMITED WITH "" WITH CHARACTER ';'
                ENDIF

                IF FILE(par_cArquivo)
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Erro na Gera" + CHR(231) + CHR(227) + "o da Planilha."
                ENDIF
            ELSE
                THIS.this_cMensagemErro = "Erro na Gera" + CHR(231) + CHR(227) + "o da Planilha," + CHR(13) + ;
                    "Verificar Diret" + CHR(243) + "rio ou Planilha J" + CHR(225) + " Aberta."
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo), "Erro ao exportar")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

ENDDEFINE

