# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (5)
- [METODO-INEXISTENTE] Metodo 'THIS.ValidarFiltros()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [LAYOUT-POSITION] Controle 'optSintetico' (parent: SIGATCRT): Top original=210 vs migrado 'obj_4c_OptSintetico' Top=5 (diff=205px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'optSintetico' (parent: SIGATCRT): Left original=349 vs migrado 'obj_4c_OptSintetico' Left=6 (diff=343px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'OptOrdem' (parent: SIGATCRT): Top original=211 vs migrado 'obj_4c_OptOrdem' Top=5 (diff=206px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'OptOrdem' (parent: SIGATCRT): Left original=99 vs migrado 'obj_4c_OptOrdem' Left=5 (diff=94px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSigAtCrt.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1808 linhas total):

*-- Linhas 6 a 213:
6: *
7: * FASE 3/8 - Form - Estrutura Base
8: *   * Propriedades visuais do form (Width=578, Height=362 - exato do original)
9: *   * Init() / InicializarForm() / Destroy()
10: *   * ConfigurarCabecalho()  (cabecalho escuro com titulo)
11: *   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Email/Encerrar)
12: *   * ConfigurarPageFrame()  (PageFrame com 1 pagina - "Filtros")
13: *
14: * FASE 4/8 - Form - Campos de Filtro na Page1
15: *   Este form eh frmrelatorio (REPORT): NAO tem Grid nem botoes CRUD - os
16: *   filtros do proprio legado (Cliente, Atendente, Classificacao, Periodo,
17: *   Ordem, Sintetico/Analitico) vao direto na Page1 via ConfigurarPaginaDados.
18: *   * ConfigurarPaginaDados() (campos de filtro, Top = original - 85)
19: *   * AlternarPagina()        (pagina unica - garante PageFrame visivel)
20: *
21: * FASE 5/8 - Form - Campos Principais / Funil de Filtros
22: *   Form REPORT FLAT: os "campos" sao os FILTROS, que moram em
23: *   ConfigurarPaginaDados (nome canonico do projeto para forms REPORT - 103
24: *   dos 110 forms de relatorios\ usam esse metodo para os filtros da Page1).
25: *   Nesta fase entram a transferencia Form -> BO e o estado inicial do legado:
26: *   * FormParaRelatorio()            (transfere os 8 filtros ao SigAtCrtBO)
27: *   * LimparCampos()                 (defaults do Init legado - mes anterior)
28: *   * CarregarGrupoPadraoCliente()   (crSigCdPam.grpadclis do Init legado)
29: *   * AjustarDependenciaSintetico()  (regra do OptOrdem.Valid legado)
30: *
31: * FASE 6/8 - Form - Lookups dos Campos de Filtro
32: *   Os 4 campos com lookup no legado (getTecnico/getCliente/getNomCli/getClass
33: *   Valid) disparam por LostFocus (= Valid, regra #47), com F4 e DblClick como
34: *   atalhos adicionais. fAcessoContas() do legado (getCliente/getNomCli) foi
35: *   substituida pelo padrao canonico Enter/Tab exato + FormBuscaAuxiliar.
36: *   * ValidarTecnico()/AbrirBuscaTecnico()  (SigCdUsu.Usuarios - coluna unica)
37: *   * ValidarCliente()/AbrirBuscaCliente()  (SigCdCli.Iclis/Rclis por codigo,
38: *                                            filtrado por this_cGrupoPadraoCli)
39: *   * ValidarNomCli()/AbrirBuscaNomCli()    (SigCdCli.Rclis/Iclis por nome -
40: *                                            so habilitado quando Cliente vazio)
41: *   * ValidarClass()/AbrirBuscaClass()      (SigCdSCl.Codigos/Descs)
42: *
43: * FASE 7/8 - Form - Eventos Principais dos Botoes
44: *   Form REPORT: a barra do legado eh o btnReport do frmrelatorio (Visualiza /
45: *   Imprime / DocExcel / Sair) - NAO existe barra CRUD (o SCX nao tem
46: *   frmcadastro nem Grupo_Op), entao os eventos principais sao os 4 botoes do
47: *   cmg_4c_Botoes, ligados por BINDEVENT em ConfigurarBotoes.
48: *   * ValidarFiltros()       (guard do topo do processamento legado - datas)
49: *   * BtnVisualizarClick()   (visualizacao: REPORT FORM ... PREVIEW)
50: *   * BtnImprimirClick()     (impressao:   REPORT FORM ... TO PRINTER PROMPT)
51: *   * BtnExcelClick()        (DocumentoExcel: COPY TO ... TYPE XL5)
52: *   * BtnEncerrarClick()     (ThisForm.Release)
53: *
54: * FASE 8/8 - Form - Eventos Auxiliares e Consolidacao Final
55: *   Adaptadores do contrato do pipeline multi-fase para um form sem CRUD, cada
56: *   um ligado a um comportamento REAL do legado (padrao canonico de
57: *   Formsigrecrf / FormSigReAac):
58: *   * CarregarLista()        (sem grid: reconsolida a pagina de filtros)
59: *   * HabilitarCampos()      (os 8 filtros, com as regras When do legado)
60: *   * AjustarBotoesPorModo() (barra do relatorio - sempre habilitada)
61: *   * FormParaBO()           (delega ao funil FormParaRelatorio)
62: *   * BOParaForm()           (espelha os 8 filtros do BO de volta na tela)
63: *   * BtnBuscarClick()       (= Visualizar: Report Form ... Preview)
64: *   * BtnSalvarClick()       (= SigAtCrt.documento: To Printer NoConsole)
65: *   * BtnCancelarClick()     (descarta os filtros: LimparCampos + foco)
66: *==============================================================================
67: 
68: DEFINE CLASS FormSigAtCrt AS FormBase
69: 
70:     *-- Dimensoes e aparencia (Width=578, Height=362 exatos do SIGATCRT original)
71:     Height      = 362
72:     Width       = 578
73:     DataSession = 2
74:     ShowWindow  = 1
75:     WindowType  = 1
76:     AutoCenter  = .T.
77:     BorderStyle = 2
78:     ControlBox  = .F.
79:     MaxButton   = .F.
80:     MinButton   = .F.
81:     TitleBar    = 0
82:     Themes      = .F.
83:     ShowTips    = .T.
84: 
85:     *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
86:     this_oRelatorio    = .NULL.
87:     this_cMensagemErro = ""
88: 
89:     *-- Grupo padrao de clientes (crSigCdPam.grpadclis do Init legado) usado
90:     *   pelos lookups de Cliente / Nome do Cliente
91:     this_cGrupoPadraoCli = ""
92: 
93:     *-- Guarda de reentrancia dos lookups (regra #47): o picker eh MODAL e
94:     *   tira o foco, o que pode redisparar o proprio LostFocus do campo.
95:     this_lEmLookup = .F.
96: 
97:     *--------------------------------------------------------------------------
98:     * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
99:     *--------------------------------------------------------------------------
100:     PROCEDURE Init()
101:         RETURN DODEFAULT()
102:     ENDPROC
103: 
104:     *--------------------------------------------------------------------------
105:     * InicializarForm - Cria estrutura base do formulario de relatorio
106:     *   1. Define Caption / Picture (fundo)
107:     *   2. Cria SigAtCrtBO
108:     *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
109:     *--------------------------------------------------------------------------
110:     PROTECTED PROCEDURE InicializarForm()
111:         LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
112:         loc_lSucesso   = .F.
113:         loc_lContinuar = .T.
114:         TRY
115:             THIS.Caption = "Relat" + CHR(243) + "rio de Atendimentos"
116: 
117:             IF TYPE("gc_4c_CaminhoIcones") = "U"
118:                 gc_4c_CaminhoIcones = ""
119:             ENDIF
120:             THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
121: 
122:             *-- Instanciar BO de relatorio
123:             THIS.this_oRelatorio = CREATEOBJECT("SigAtCrtBO")
124:             IF VARTYPE(THIS.this_oRelatorio) != "O"
125:                 MsgErro("Erro ao criar SigAtCrtBO" + CHR(13) + ;
126:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
127:                 loc_lContinuar = .F.
128:             ENDIF
129: 
130:             IF loc_lContinuar
131:                 *-- Cabecalho escuro com titulo (equivalente a cntSombra)
132:                 THIS.ConfigurarCabecalho()
133: 
134:                 *-- Botoes do relatorio (Visualizar / Imprimir / Email / Encerrar)
135:                 THIS.ConfigurarBotoes()
136: 
137:                 *-- PageFrame com pagina de filtros
138:                 THIS.ConfigurarPageFrame()
139: 
140:                 *-- Campos de filtro na Page1 (Cliente/Atendente/Classificacao/Periodo/Ordem)
141:                 THIS.ConfigurarPaginaDados()
142: 
143:                 *-- Grupo padrao de clientes lido no Init legado (crSigCdPam)
144:                 THIS.CarregarGrupoPadraoCliente()
145: 
146:                 *-- Dependencia Ordem x Sintetico/Analitico (OptOrdem.Valid legado)
147:                 BINDEVENT(THIS.pgf_4c_Paginas.Page1.obj_4c_OptOrdem, ;
148:                     "InteractiveChange", THIS, "AjustarDependenciaSintetico")
149: 
150:                 *-- Valores padrao dos filtros (periodo = mes anterior, igual ao Init legado)
151:                 THIS.LimparCampos()
152: 
153:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
154:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
155: 
156:                 THIS.Visible = .T.
157:                 loc_lSucesso = .T.
158:             ENDIF
159:         CATCH TO loc_oErro
160:             THIS.this_cMensagemErro = loc_oErro.Message
161:             MsgErro(loc_oErro.Message + CHR(13) + ;
162:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
163:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
164:         ENDTRY
165:         RETURN loc_lSucesso
166:     ENDPROC
167: 
168:     *--------------------------------------------------------------------------
169:     * ConfigurarCabecalho - Container escuro superior com titulo do relatorio
170:     *   Equivalente ao cntSombra do frmrelatorio legado.
171:     *   Largura = Width do form (cobre toda a faixa superior).
172:     *--------------------------------------------------------------------------
173:     PROTECTED PROCEDURE ConfigurarCabecalho()
174:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
175:         WITH THIS.cnt_4c_Cabecalho
176:             .Top         = 0
177:             .Left        = 0
178:             .Width       = THIS.Width
179:             .Height      = 80
180:             .BackStyle   = 1
181:             .BackColor   = RGB(100, 100, 100)
182:             .BorderWidth = 0
183:             .Visible     = .T.
184: 
185:             *-- Sombra deslocada 2px para efeito 3D do texto branco
186:             .AddObject("lbl_4c_Sombra", "Label")
187:             WITH .lbl_4c_Sombra
188:                 .Top       = 22
189:                 .Left      = 22
190:                 .Width     = THIS.Width
191:                 .Height    = 30
192:                 .Caption   = "Relat" + CHR(243) + "rio de Atendimentos"
193:                 .FontName  = "Tahoma"
194:                 .FontSize  = 14
195:                 .FontBold  = .T.
196:                 .ForeColor = RGB(0, 0, 0)
197:                 .BackStyle = 0
198:                 .Visible   = .T.
199:             ENDWITH
200: 
201:             *-- Titulo em branco (sobre a sombra)
202:             .AddObject("lbl_4c_Titulo", "Label")
203:             WITH .lbl_4c_Titulo
204:                 .Top       = 20
205:                 .Left      = 20
206:                 .Width     = THIS.Width
207:                 .Height    = 30
208:                 .Caption   = "Relat" + CHR(243) + "rio de Atendimentos"
209:                 .FontName  = "Tahoma"
210:                 .FontSize  = 14
211:                 .FontBold  = .T.
212:                 .ForeColor = RGB(255, 255, 255)
213:                 .BackStyle = 0

*-- Linhas 224 a 267:
224:     *   de REPORT), nao o nome legado "DOCEXCEL".
225:     *   Eventos Click vinculados em ConfigurarPaginaDados (Fase 7/8).
226:     *--------------------------------------------------------------------------
227:     PROTECTED PROCEDURE ConfigurarBotoes()
228:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
229:         WITH THIS.cmg_4c_Botoes
230:             .Top         = -2
231:             .Left        = 269
232:             .Width       = 313
233:             .Height      = 85
234:             .ButtonCount = 4
235:             .BackStyle   = 0
236:             .BorderStyle = 0
237:             .Themes      = .F.
238:             .Visible     = .T.
239: 
240:             *-- Visualizar (preview em tela)
241:             WITH .Buttons(1)
242:                 .Top             = 5
243:                 .Left            = 5
244:                 .Width           = 75
245:                 .Height          = 75
246:                 .Caption         = "Visualizar"
247:                 .FontName        = "Comic Sans MS"
248:                 .FontSize        = 8
249:                 .FontBold        = .T.
250:                 .FontItalic      = .T.
251:                 .BackColor       = RGB(255, 255, 255)
252:                 .ForeColor       = RGB(90, 90, 90)
253:                 .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
254:                 .PicturePosition = 13
255:                 .SpecialEffect   = 0
256:                 .MousePointer    = 15
257:                 .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
258:                 .Themes          = .F.
259:                 .Visible         = .T.
260:             ENDWITH
261: 
262:             *-- Imprimir (impressora com dialogo)
263:             WITH .Buttons(2)
264:                 .Top             = 5
265:                 .Left            = 81
266:                 .Width           = 75
267:                 .Height          = 75

*-- Linhas 330 a 423:
330:         ENDWITH
331: 
332:         *-- Eventos dos botoes (btnReport.Click do frmrelatorio legado).
333:         *   BINDEVENT exige metodo PUBLIC (regra #3): os Btn*Click abaixo nao
334:         *   levam PROTECTED. Buttons(N) <= ButtonCount = 4.
335:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
336:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
337:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
338:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
339:     ENDPROC
340: 
341:     *--------------------------------------------------------------------------
342:     * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
343:     *   Form REPORT FLAT: os controles de filtro vao em Page1, via
344:     *   THIS.ConfigurarPaginaDados() (chamado em InicializarForm). Posicionado
345:     *   logo abaixo do cabecalho.
346:     *--------------------------------------------------------------------------
347:     PROTECTED PROCEDURE ConfigurarPageFrame()
348:         LOCAL loc_oPgf
349: 
350:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
351:         loc_oPgf = THIS.pgf_4c_Paginas
352: 
353:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
354:         loc_oPgf.PageCount = 1
355: 
356:         loc_oPgf.Top    = 85
357:         loc_oPgf.Left   = -1
358:         loc_oPgf.Width  = THIS.Width + 2
359:         loc_oPgf.Height = THIS.Height - 85
360:         loc_oPgf.Tabs   = .F.
361: 
362:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
363:         loc_oPgf.Page1.Caption   = "Filtros"
364:         loc_oPgf.Page1.FontName  = "Tahoma"
365:         loc_oPgf.Page1.FontSize  = 8
366:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
367:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
368:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)
369: 
370:         loc_oPgf.Visible    = .T.
371:         loc_oPgf.ActivePage = 1
372:     ENDPROC
373: 
374:     *--------------------------------------------------------------------------
375:     * ConfigurarPaginaDados - Campos de filtro na Page1 ("Filtros")
376:     *   Original SCX (coordenadas ABSOLUTAS no form): Say4/getDtInicial/Say5/
377:     *   getDtFinal (periodo), Say2/getCliente/getNomCli (cliente), Say3/
378:     *   getTecnico (atendente), Say1/getClass (classificacao), Say6/OptOrdem
379:     *   (ordem dos grupos) e optSintetico (Sintetico/Analitico).
380:     *   PageFrame.Top = 85 -> Top migrado = Top original - 85 (regra do
381:     *   ConfigurarPaginaDados em forms REPORT).
382:     *--------------------------------------------------------------------------
383:     PROTECTED PROCEDURE ConfigurarPaginaDados()
384:         LOCAL loc_oPagina
385:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
386: 
387:         *----------------------------------------------------------------
388:         *-- Linha 1: Periodo (Data Inicial a Data Final)
389:         *   Original: Say4.top=116 getDtInicial.top=113 Say5.top=116 getDtFinal.top=113
390:         *----------------------------------------------------------------
391:         loc_oPagina.AddObject("lbl_4c_Label4", "Label")
392:         WITH loc_oPagina.lbl_4c_Label4
393:             .Top       = 31
394:             .Left      = 47
395:             .Width     = 55
396:             .Height    = 15
397:             .Caption   = "Per" + CHR(237) + "odo :"
398:             .Alignment = 0
399:             .AutoSize  = .F.
400:             .FontName  = "Tahoma"
401:             .FontSize  = 8
402:             .BackStyle = 0
403:             .ForeColor = RGB(90, 90, 90)
404:             .Visible   = .T.
405:         ENDWITH
406: 
407:         loc_oPagina.AddObject("txt_4c_DtInicial", "TextBox")
408:         WITH loc_oPagina.txt_4c_DtInicial
409:             .Top           = 28
410:             .Left          = 98
411:             .Width         = 80
412:             .Height        = 23
413:             .Value         = {}
414:             .Alignment     = 3
415:             .Format        = "K"
416:             .FontName      = "Tahoma"
417:             .FontSize      = 8
418:             .ForeColor     = RGB(0, 0, 0)
419:             .BackColor     = RGB(255, 255, 255)
420:             .SpecialEffect = 1
421:             .Visible       = .T.
422:         ENDWITH
423: 

*-- Linhas 602 a 645:
602:             .Visible   = .T.
603:         ENDWITH
604: 
605:         loc_oPagina.AddObject("obj_4c_OptOrdem", "OptionGroup")
606:         WITH loc_oPagina.obj_4c_OptOrdem
607:             .Top           = 126
608:             .Left          = 99
609:             .Width         = 208
610:             .Height        = 115
611:             .ButtonCount   = 6
612:             .BackStyle     = 0
613:             .SpecialEffect = 1
614:             .BorderColor   = RGB(90, 90, 90)
615:             .Value         = 1
616:             .Visible       = .T.
617: 
618:             WITH .Buttons(1)
619:                 .Top       = 5
620:                 .Left      = 5
621:                 .Width     = 73
622:                 .Height    = 15
623:                 .Caption   = " Por Cliente"
624:                 .FontName  = "Comic Sans MS"
625:                 .FontSize  = 8
626:                 .BackStyle = 0
627:                 .ForeColor = RGB(90, 90, 90)
628:             ENDWITH
629: 
630:             WITH .Buttons(2)
631:                 .Top       = 23
632:                 .Left      = 5
633:                 .Width     = 148
634:                 .Height    = 15
635:                 .Caption   = " Por Cliente + Classifica" + CHR(231) + CHR(227) + "o"
636:                 .FontName  = "Comic Sans MS"
637:                 .FontSize  = 8
638:                 .BackStyle = 0
639:                 .ForeColor = RGB(90, 90, 90)
640:             ENDWITH
641: 
642:             WITH .Buttons(3)
643:                 .Top       = 41
644:                 .Left      = 5
645:                 .Width     = 166

*-- Linhas 690 a 802:
690:             ENDWITH
691:         ENDWITH
692: 
693:         loc_oPagina.AddObject("obj_4c_OptSintetico", "OptionGroup")
694:         WITH loc_oPagina.obj_4c_OptSintetico
695:             .Top         = 125
696:             .Left        = 349
697:             .Width       = 181
698:             .Height      = 27
699:             .ButtonCount = 2
700:             .AutoSize    = .F.
701:             .BackStyle   = 0
702:             .Value       = 1
703:             .Visible     = .T.
704: 
705:             WITH .Buttons(1)
706:                 .Top    = 5
707:                 .Left   = 6
708:                 .Width  = 65
709:                 .Height = 17
710:                 .Style  = 0
711:                 .Caption  = "Sint" + CHR(233) + "tico"
712:                 .FontName        = "Comic Sans MS"
713:                 .FontSize        = 8
714:             ENDWITH
715: 
716:             WITH .Buttons(2)
717:                 .Top    = 5
718:                 .Left   = 97
719:                 .Width  = 65
720:                 .Height = 17
721:                 .Style  = 0
722:                 .Caption  = "Anal" + CHR(237) + "tico"
723:                 .FontName        = "Comic Sans MS"
724:                 .FontSize        = 8
725:             ENDWITH
726:         ENDWITH
727: 
728:         *----------------------------------------------------------------
729:         *-- Lookups (Fase 6/8): Atendente, Cliente/Nome do Cliente e
730:         *   Classificacao. O legado dispara tudo no Valid (= LostFocus,
731:         *   regra #47); F4/DblClick sao atalhos adicionais que chamam o
732:         *   MESMO handler guardado. F4 real = -3 no VFP9 (medido - NUNCA
733:         *   28 nem 115, que sao F1 e a letra "s").
734:         *----------------------------------------------------------------
735:         BINDEVENT(loc_oPagina.txt_4c_Tecnico, "LostFocus", THIS, "ValidarTecnico")
736:         BINDEVENT(loc_oPagina.txt_4c_Tecnico, "KeyPress",  THIS, "TecnicoKeyPress")
737:         BINDEVENT(loc_oPagina.txt_4c_Tecnico, "DblClick",  THIS, "ValidarTecnico")
738: 
739:         BINDEVENT(loc_oPagina.txt_4c_Cliente, "LostFocus", THIS, "ValidarCliente")
740:         BINDEVENT(loc_oPagina.txt_4c_Cliente, "KeyPress",  THIS, "ClienteKeyPress")
741:         BINDEVENT(loc_oPagina.txt_4c_Cliente, "DblClick",  THIS, "ValidarCliente")
742: 
743:         BINDEVENT(loc_oPagina.txt_4c_NomCli, "LostFocus", THIS, "ValidarNomCli")
744:         BINDEVENT(loc_oPagina.txt_4c_NomCli, "KeyPress",  THIS, "NomCliKeyPress")
745:         BINDEVENT(loc_oPagina.txt_4c_NomCli, "DblClick",  THIS, "ValidarNomCli")
746: 
747:         BINDEVENT(loc_oPagina.txt_4c_Class, "LostFocus", THIS, "ValidarClass")
748:         BINDEVENT(loc_oPagina.txt_4c_Class, "KeyPress",  THIS, "ClassKeyPress")
749:         BINDEVENT(loc_oPagina.txt_4c_Class, "DblClick",  THIS, "ValidarClass")
750:     ENDPROC
751: 
752:     *--------------------------------------------------------------------------
753:     * CarregarGrupoPadraoCliente - Grupo padrao de clientes dos lookups
754:     *   Reproduz o Init legado:
755:     *       .AddCursor('SigCdPam','Pk_IdChave','crSigCdPam','cIdChave',.f.,
756:     *                  [Select GrPadClis From SigCdPam])
757:     *   lido depois em getCliente.Valid / getNomCli.Valid como
758:     *       lcGrupo = crSigCdPam.grpadclis
759:     *   SigCdPam eh tabela de parametros de LINHA UNICA - sem WHERE (o legado
760:     *   tambem faz GO TOP e le o primeiro registro).
761:     *--------------------------------------------------------------------------
762:     PROCEDURE CarregarGrupoPadraoCliente()
763:         LOCAL loc_lSucesso, loc_lProsseguir, loc_nResultado, loc_oErro
764:         loc_lSucesso    = .F.
765:         loc_lProsseguir = .T.
766: 
767:         *-- Validacao de UI e teste automatizado rodam sem conexao SQL
768:         IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
769:             loc_lProsseguir = .F.
770:         ENDIF
771:         IF TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
772:             loc_lProsseguir = .F.
773:         ENDIF
774: 
775:         *-- VFP9 nao faz short-circuit em OR: testar o TYPE em IF separado
776:         IF loc_lProsseguir
777:             IF TYPE("gnConnHandle") != "N"
778:                 loc_lProsseguir = .F.
779:             ELSE
780:                 IF gnConnHandle <= 0
781:                     loc_lProsseguir = .F.
782:                 ENDIF
783:             ENDIF
784:         ENDIF
785: 
786:         IF loc_lProsseguir
787:             TRY
788:                 IF USED("cursor_4c_GrupoPadrao")
789:                     IF CURSORGETPROP("Buffering", "cursor_4c_GrupoPadrao") > 1
790:                         TABLEREVERT(.T., "cursor_4c_GrupoPadrao")
791:                     ENDIF
792:                     USE IN cursor_4c_GrupoPadrao
793:                 ENDIF
794: 
795:                 loc_nResultado = SQLEXEC(gnConnHandle, ;
796:                     "SELECT grpadclis FROM SigCdPam", ;
797:                     "cursor_4c_GrupoPadrao")
798: 
799:                 IF loc_nResultado > 0
800:                     SELECT cursor_4c_GrupoPadrao
801:                     GO TOP
802:                     IF !EOF()

*-- Linhas 815 a 1289:
815:             CATCH TO loc_oErro
816:                 MsgErro(loc_oErro.Message + CHR(13) + ;
817:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
818:                     "Procedure: " + loc_oErro.Procedure, "CarregarGrupoPadraoCliente")
819:             ENDTRY
820:         ENDIF
821: 
822:         RETURN loc_lSucesso
823:     ENDPROC
824: 
825:     *--------------------------------------------------------------------------
826:     * LimparCampos - Estado inicial dos filtros, igual ao Init legado
827:     *   Legado (PROCEDURE Init do SIGATCRT), transcrito literalmente:
828:     *       vData = [01/] + Padl(Alltrim(str(month(gomonth(date(),-1)),2)),2,[0])
829:     *               + [/] + Padl(str(year(gomonth(date(),-1)),4),4,[0])
830:     *       getDtInicial.value = Ctod(vData)
831:     *       vData = [01/] + Padl(Alltrim(str(month(date()),2)),2,[0])
832:     *               + [/] + Padl(str(year(date()),4),4,[0])
833:     *       getDtFinal.value   = Ctod(vData) - 1
834:     *   Resultado: 1o dia do mes ANTERIOR ate o ULTIMO dia do mes anterior.
835:     *   OptOrdem nasce em 1 (SCX: Value = 1) e optSintetico em 1 (default do
836:     *   OptionGroup, que o OptOrdem.Valid legado tambem forca na ordem 6).
837:     *--------------------------------------------------------------------------
838:     PROTECTED PROCEDURE LimparCampos()
839:         LOCAL loc_oPg, loc_cData, loc_oErro
840:         TRY
841:             loc_oPg = THIS.pgf_4c_Paginas.Page1
842: 
843:             *-- Periodo: 1o dia do mes anterior
844:             loc_cData = "01/" + PADL(ALLTRIM(STR(MONTH(GOMONTH(DATE(), -1)), 2)), 2, "0") + "/" + ;
845:                         PADL(STR(YEAR(GOMONTH(DATE(), -1)), 4), 4, "0")
846:             loc_oPg.txt_4c_DtInicial.Value = CTOD(loc_cData)
847: 
848:             *-- Periodo: 1o dia do mes corrente - 1 = ultimo dia do mes anterior
849:             loc_cData = "01/" + PADL(ALLTRIM(STR(MONTH(DATE()), 2)), 2, "0") + "/" + ;
850:                         PADL(STR(YEAR(DATE()), 4), 4, "0")
851:             loc_oPg.txt_4c_DtFinal.Value = CTOD(loc_cData) - 1
852: 
853:             *-- Filtros opcionais nascem vazios (sem filtro = todos)
854:             loc_oPg.txt_4c_Cliente.Value = ""
855:             loc_oPg.txt_4c_NomCli.Value  = ""
856:             loc_oPg.txt_4c_Tecnico.Value = ""
857:             loc_oPg.txt_4c_Class.Value   = ""
858: 
859:             *-- getNomCli.When legado: so digitavel quando Cliente esta vazio
860:             *   (busca por codigo OU por nome, nunca os dois ao mesmo tempo)
861:             loc_oPg.txt_4c_NomCli.Enabled = .T.
862: 
863:             *-- Ordem e Sintetico/Analitico nos valores declarados no SCX
864:             loc_oPg.obj_4c_OptOrdem.Value     = 1
865:             loc_oPg.obj_4c_OptSintetico.Value = 1
866: 
867:             *-- Aplica a dependencia Ordem x Sintetico ao estado inicial
868:             THIS.AjustarDependenciaSintetico()
869:         CATCH TO loc_oErro
870:             MsgErro(loc_oErro.Message + CHR(13) + ;
871:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
872:                 "Procedure: " + loc_oErro.Procedure, "LimparCampos")
873:         ENDTRY
874:     ENDPROC
875: 
876:     *--------------------------------------------------------------------------
877:     * AjustarDependenciaSintetico - Regra do OptOrdem.Valid legado
878:     *   Legado:
879:     *       If (This.Value = 6)
880:     *           ThisForm.optsintetico.Value = 1
881:     *       EndIf
882:     *       ThisForm.optsintetico.Option1.Enabled = (This.Value <> 6)
883:     *       ThisForm.optsintetico.Option2.Enabled = (This.Value <> 6)
884:     *       ThisForm.optsintetico.Enabled         = (This.Value <> 6)
885:     *   Ordem 6 (Classificacao + Sub-Classificacao) sai SEMPRE sintetica.
886:     *   PUBLIC (sem PROTECTED) porque eh alvo de BINDEVENT - metodo PROTECTED
887:     *   falha em silencio no BINDEVENT (regra #3).
888:     *--------------------------------------------------------------------------
889:     PROCEDURE AjustarDependenciaSintetico()
890:         LOCAL loc_oPg, loc_lHabilita
891: 
892:         loc_oPg = THIS.pgf_4c_Paginas.Page1
893: 
894:         IF loc_oPg.obj_4c_OptOrdem.Value = 6
895:             loc_oPg.obj_4c_OptSintetico.Value = 1
896:         ENDIF
897: 
898:         loc_lHabilita = (loc_oPg.obj_4c_OptOrdem.Value != 6)
899: 
900:         loc_oPg.obj_4c_OptSintetico.Buttons(1).Enabled = loc_lHabilita
901:         loc_oPg.obj_4c_OptSintetico.Buttons(2).Enabled = loc_lHabilita
902:         loc_oPg.obj_4c_OptSintetico.Enabled            = loc_lHabilita
903:     ENDPROC
904: 
905:     *--------------------------------------------------------------------------
906:     * TecnicoKeyPress / ClienteKeyPress / NomCliKeyPress / ClassKeyPress
907:     *   F4 (medido no VFP9 = -3, NUNCA 28 nem 115) chama o MESMO handler do
908:     *   LostFocus - o legado so dispara no Valid, F4 eh atalho adicional.
909:     *   PUBLIC (sem PROTECTED) e com LPARAMETERS - regras #3 e #47.
910:     *--------------------------------------------------------------------------
911:     PROCEDURE TecnicoKeyPress(par_nKeyCode, par_nShiftAltCtrl)
912:         IF par_nKeyCode = -3
913:             THIS.ValidarTecnico()
914:         ENDIF
915:     ENDPROC
916: 
917:     PROCEDURE ClienteKeyPress(par_nKeyCode, par_nShiftAltCtrl)
918:         IF par_nKeyCode = -3
919:             THIS.ValidarCliente()
920:         ENDIF
921:     ENDPROC
922: 
923:     PROCEDURE NomCliKeyPress(par_nKeyCode, par_nShiftAltCtrl)
924:         IF par_nKeyCode = -3
925:             THIS.ValidarNomCli()
926:         ENDIF
927:     ENDPROC
928: 
929:     PROCEDURE ClassKeyPress(par_nKeyCode, par_nShiftAltCtrl)
930:         IF par_nKeyCode = -3
931:             THIS.ValidarClass()
932:         ENDIF
933:     ENDPROC
934: 
935:     *--------------------------------------------------------------------------
936:     * ValidarTecnico - Atendente (SigCdUsu.Usuarios, coluna UNICA - codigo e
937:     *   descricao sao o mesmo campo, igual ao legado getTecnico.Valid que usa
938:     *   fwBuscaExt com uma unica mAddColuna('Usuarios', ...)).
939:     *   Wrapper fino guardado - corpo em ValidarTecnicoExec (regra #47: corpo
940:     *   com RETURN antecipado nao pode ser o metodo que seta a flag).
941:     *--------------------------------------------------------------------------
942:     PROCEDURE ValidarTecnico()
943:         LOCAL loc_oErro
944:         IF THIS.this_lEmLookup
945:             RETURN
946:         ENDIF
947:         THIS.this_lEmLookup = .T.
948:         TRY
949:             THIS.ValidarTecnicoExec()
950:         CATCH TO loc_oErro
951:             MsgErro(loc_oErro.Message + CHR(13) + ;
952:                 "Linha: " + TRANSFORM(loc_oErro.LineNo), "ValidarTecnico")
953:         ENDTRY
954:         THIS.this_lEmLookup = .F.
955:     ENDPROC
956: 
957:     PROTECTED PROCEDURE ValidarTecnicoExec()
958:         LOCAL loc_oPg, loc_cValor, loc_nResultado
959:         loc_oPg    = THIS.pgf_4c_Paginas.Page1
960:         loc_cValor = ALLTRIM(loc_oPg.txt_4c_Tecnico.Value)
961: 
962:         IF EMPTY(loc_cValor)
963:             RETURN
964:         ENDIF
965: 
966:         IF USED("cursor_4c_ValTecnico")
967:             USE IN cursor_4c_ValTecnico
968:         ENDIF
969: 
970:         loc_nResultado = SQLEXEC(gnConnHandle, ;
971:             "SELECT Usuarios FROM SigCdUsu WHERE Usuarios = " + EscaparSQL(loc_cValor), ;
972:             "cursor_4c_ValTecnico")
973: 
974:         IF loc_nResultado > 0 AND USED("cursor_4c_ValTecnico") AND !EOF("cursor_4c_ValTecnico")
975:             loc_oPg.txt_4c_Tecnico.Value = ALLTRIM(cursor_4c_ValTecnico.Usuarios)
976:         ELSE
977:             THIS.AbrirBuscaTecnico()
978:         ENDIF
979: 
980:         IF USED("cursor_4c_ValTecnico")
981:             USE IN cursor_4c_ValTecnico
982:         ENDIF
983:     ENDPROC
984: 
985:     *--------------------------------------------------------------------------
986:     * AbrirBuscaTecnico - Picker de Atendente (SigCdUsu.Usuarios)
987:     *--------------------------------------------------------------------------
988:     PROTECTED PROCEDURE AbrirBuscaTecnico()
989:         LOCAL loc_oPg, loc_oBusca
990:         loc_oPg = THIS.pgf_4c_Paginas.Page1
991: 
992:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
993:             "SigCdUsu", "cursor_4c_BuscaTecnico", "Usuarios", ;
994:             ALLTRIM(loc_oPg.txt_4c_Tecnico.Value), "Selecionar Atendente")
995: 
996:         IF VARTYPE(loc_oBusca) = "O"
997:             IF !loc_oBusca.this_lAchouRegistro
998:                 loc_oBusca.mAddColuna("Usuarios", "", "Usu" + CHR(225) + "rios")
999:                 loc_oBusca.Show()
1000:             ENDIF
1001:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaTecnico")
1002:                 SELECT cursor_4c_BuscaTecnico
1003:                 loc_oPg.txt_4c_Tecnico.Value = ALLTRIM(cursor_4c_BuscaTecnico.Usuarios)
1004:             ENDIF
1005:             IF USED("cursor_4c_BuscaTecnico")
1006:                 USE IN cursor_4c_BuscaTecnico
1007:             ENDIF
1008:             loc_oBusca.Release()
1009:         ENDIF
1010:     ENDPROC
1011: 
1012:     *--------------------------------------------------------------------------
1013:     * ValidarCliente - Codigo do Cliente (SigCdCli.Iclis/Rclis), filtrado
1014:     *   pelo grupo padrao do Init legado (this_cGrupoPadraoCli / SigCdCli.Grupos).
1015:     *   Substitui fAcessoContas (PROIBIDO - auto-carrega 1o match parcial sem
1016:     *   selecao explicita) pelo padrao canonico Enter/Tab exato + picker.
1017:     *--------------------------------------------------------------------------
1018:     PROCEDURE ValidarCliente()
1019:         LOCAL loc_oErro
1020:         IF THIS.this_lEmLookup
1021:             RETURN
1022:         ENDIF
1023:         THIS.this_lEmLookup = .T.
1024:         TRY
1025:             THIS.ValidarClienteExec()
1026:         CATCH TO loc_oErro
1027:             MsgErro(loc_oErro.Message + CHR(13) + ;
1028:                 "Linha: " + TRANSFORM(loc_oErro.LineNo), "ValidarCliente")
1029:         ENDTRY
1030:         THIS.this_lEmLookup = .F.
1031:     ENDPROC
1032: 
1033:     PROTECTED PROCEDURE ValidarClienteExec()
1034:         LOCAL loc_oPg, loc_cValor, loc_cSQL, loc_nResultado
1035:         loc_oPg    = THIS.pgf_4c_Paginas.Page1
1036:         loc_cValor = ALLTRIM(loc_oPg.txt_4c_Cliente.Value)
1037: 
1038:         IF EMPTY(loc_cValor)
1039:             loc_oPg.txt_4c_NomCli.Value   = ""
1040:             loc_oPg.txt_4c_NomCli.Enabled = .T.
1041:             RETURN
1042:         ENDIF
1043: 
1044:         IF USED("cursor_4c_ValCliente")
1045:             USE IN cursor_4c_ValCliente
1046:         ENDIF
1047: 
1048:         loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE Iclis = " + EscaparSQL(loc_cValor)
1049:         IF !EMPTY(THIS.this_cGrupoPadraoCli)
1050:             loc_cSQL = loc_cSQL + " AND Grupos = " + EscaparSQL(THIS.this_cGrupoPadraoCli)
1051:         ENDIF
1052:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ValCliente")
1053: 
1054:         IF loc_nResultado > 0 AND USED("cursor_4c_ValCliente") AND !EOF("cursor_4c_ValCliente")
1055:             loc_oPg.txt_4c_NomCli.Value = ALLTRIM(cursor_4c_ValCliente.Rclis)
1056:         ELSE
1057:             THIS.AbrirBuscaCliente()
1058:         ENDIF
1059: 
1060:         IF USED("cursor_4c_ValCliente")
1061:             USE IN cursor_4c_ValCliente
1062:         ENDIF
1063: 
1064:         *-- getNomCli.When legado: reabilita a busca por nome SO se Cliente ficou vazio
1065:         loc_oPg.txt_4c_NomCli.Enabled = EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
1066:     ENDPROC
1067: 
1068:     *--------------------------------------------------------------------------
1069:     * AbrirBuscaCliente - Picker de Cliente por CODIGO (SigCdCli.Iclis)
1070:     *--------------------------------------------------------------------------
1071:     PROTECTED PROCEDURE AbrirBuscaCliente()
1072:         LOCAL loc_oPg, loc_oBusca, loc_cFiltro
1073:         loc_oPg = THIS.pgf_4c_Paginas.Page1
1074: 
1075:         loc_cFiltro = IIF(!EMPTY(THIS.this_cGrupoPadraoCli), ;
1076:             "Grupos = " + EscaparSQL(THIS.this_cGrupoPadraoCli), "")
1077: 
1078:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1079:             "SigCdCli", "cursor_4c_BuscaCliente", "Iclis", ;
1080:             ALLTRIM(loc_oPg.txt_4c_Cliente.Value), "Selecionar Cliente", ;
1081:             .F., .T., loc_cFiltro)
1082: 
1083:         IF VARTYPE(loc_oBusca) = "O"
1084:             IF !loc_oBusca.this_lAchouRegistro
1085:                 loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
1086:                 loc_oBusca.mAddColuna("Rclis", "", "Nome")
1087:                 loc_oBusca.Show()
1088:             ENDIF
1089:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCliente")
1090:                 SELECT cursor_4c_BuscaCliente
1091:                 loc_oPg.txt_4c_Cliente.Value = ALLTRIM(cursor_4c_BuscaCliente.Iclis)
1092:                 loc_oPg.txt_4c_NomCli.Value  = ALLTRIM(cursor_4c_BuscaCliente.Rclis)
1093:             ENDIF
1094:             IF USED("cursor_4c_BuscaCliente")
1095:                 USE IN cursor_4c_BuscaCliente
1096:             ENDIF
1097:             loc_oBusca.Release()
1098:         ENDIF
1099: 
1100:         loc_oPg.txt_4c_NomCli.Enabled = EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
1101:     ENDPROC
1102: 
1103:     *--------------------------------------------------------------------------
1104:     * ValidarNomCli - Nome do Cliente (SigCdCli.Rclis), busca reversa so
1105:     *   habilitada quando o Cliente (codigo) esta vazio (getNomCli.When legado).
1106:     *--------------------------------------------------------------------------
1107:     PROCEDURE ValidarNomCli()
1108:         LOCAL loc_oErro
1109:         IF THIS.this_lEmLookup
1110:             RETURN
1111:         ENDIF
1112:         THIS.this_lEmLookup = .T.
1113:         TRY
1114:             THIS.ValidarNomCliExec()
1115:         CATCH TO loc_oErro
1116:             MsgErro(loc_oErro.Message + CHR(13) + ;
1117:                 "Linha: " + TRANSFORM(loc_oErro.LineNo), "ValidarNomCli")
1118:         ENDTRY
1119:         THIS.this_lEmLookup = .F.
1120:     ENDPROC
1121: 
1122:     PROTECTED PROCEDURE ValidarNomCliExec()
1123:         LOCAL loc_oPg, loc_cValor, loc_cSQL, loc_nResultado
1124:         loc_oPg    = THIS.pgf_4c_Paginas.Page1
1125: 
1126:         IF !loc_oPg.txt_4c_NomCli.Enabled
1127:             RETURN
1128:         ENDIF
1129: 
1130:         loc_cValor = ALLTRIM(loc_oPg.txt_4c_NomCli.Value)
1131: 
1132:         IF EMPTY(loc_cValor)
1133:             RETURN
1134:         ENDIF
1135: 
1136:         IF USED("cursor_4c_ValNomCli")
1137:             USE IN cursor_4c_ValNomCli
1138:         ENDIF
1139: 
1140:         loc_cSQL = "SELECT Iclis, Rclis FROM SigCdCli WHERE Rclis = " + EscaparSQL(loc_cValor)
1141:         IF !EMPTY(THIS.this_cGrupoPadraoCli)
1142:             loc_cSQL = loc_cSQL + " AND Grupos = " + EscaparSQL(THIS.this_cGrupoPadraoCli)
1143:         ENDIF
1144:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ValNomCli")
1145: 
1146:         IF loc_nResultado > 0 AND USED("cursor_4c_ValNomCli") AND !EOF("cursor_4c_ValNomCli")
1147:             loc_oPg.txt_4c_Cliente.Value = ALLTRIM(cursor_4c_ValNomCli.Iclis)
1148:             loc_oPg.txt_4c_NomCli.Value  = ALLTRIM(cursor_4c_ValNomCli.Rclis)
1149:         ELSE
1150:             THIS.AbrirBuscaNomCli()
1151:         ENDIF
1152: 
1153:         IF USED("cursor_4c_ValNomCli")
1154:             USE IN cursor_4c_ValNomCli
1155:         ENDIF
1156: 
1157:         loc_oPg.txt_4c_NomCli.Enabled = EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
1158:     ENDPROC
1159: 
1160:     *--------------------------------------------------------------------------
1161:     * AbrirBuscaNomCli - Picker de Cliente por NOME (SigCdCli.Rclis)
1162:     *--------------------------------------------------------------------------
1163:     PROTECTED PROCEDURE AbrirBuscaNomCli()
1164:         LOCAL loc_oPg, loc_oBusca, loc_cFiltro
1165:         loc_oPg = THIS.pgf_4c_Paginas.Page1
1166: 
1167:         loc_cFiltro = IIF(!EMPTY(THIS.this_cGrupoPadraoCli), ;
1168:             "Grupos = " + EscaparSQL(THIS.this_cGrupoPadraoCli), "")
1169: 
1170:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1171:             "SigCdCli", "cursor_4c_BuscaCliente", "Rclis", ;
1172:             ALLTRIM(loc_oPg.txt_4c_NomCli.Value), "Selecionar Cliente", ;
1173:             .F., .T., loc_cFiltro)
1174: 
1175:         IF VARTYPE(loc_oBusca) = "O"
1176:             IF !loc_oBusca.this_lAchouRegistro
1177:                 loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
1178:                 loc_oBusca.mAddColuna("Rclis", "", "Nome")
1179:                 loc_oBusca.Show()
1180:             ENDIF
1181:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCliente")
1182:                 SELECT cursor_4c_BuscaCliente
1183:                 loc_oPg.txt_4c_Cliente.Value = ALLTRIM(cursor_4c_BuscaCliente.Iclis)
1184:                 loc_oPg.txt_4c_NomCli.Value  = ALLTRIM(cursor_4c_BuscaCliente.Rclis)
1185:             ENDIF
1186:             IF USED("cursor_4c_BuscaCliente")
1187:                 USE IN cursor_4c_BuscaCliente
1188:             ENDIF
1189:             loc_oBusca.Release()
1190:         ENDIF
1191: 
1192:         loc_oPg.txt_4c_NomCli.Enabled = EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
1193:     ENDPROC
1194: 
1195:     *--------------------------------------------------------------------------
1196:     * ValidarClass - Classificacao (SigCdSCl.Codigos/Descs). O legado so
1197:     *   exibe o CODIGO no campo (sem textbox de descricao separado na tela).
1198:     *--------------------------------------------------------------------------
1199:     PROCEDURE ValidarClass()
1200:         LOCAL loc_oErro
1201:         IF THIS.this_lEmLookup
1202:             RETURN
1203:         ENDIF
1204:         THIS.this_lEmLookup = .T.
1205:         TRY
1206:             THIS.ValidarClassExec()
1207:         CATCH TO loc_oErro
1208:             MsgErro(loc_oErro.Message + CHR(13) + ;
1209:                 "Linha: " + TRANSFORM(loc_oErro.LineNo), "ValidarClass")
1210:         ENDTRY
1211:         THIS.this_lEmLookup = .F.
1212:     ENDPROC
1213: 
1214:     PROTECTED PROCEDURE ValidarClassExec()
1215:         LOCAL loc_oPg, loc_cValor, loc_nResultado
1216:         loc_oPg    = THIS.pgf_4c_Paginas.Page1
1217:         loc_cValor = ALLTRIM(loc_oPg.txt_4c_Class.Value)
1218: 
1219:         IF EMPTY(loc_cValor)
1220:             RETURN
1221:         ENDIF
1222: 
1223:         IF USED("cursor_4c_ValClass")
1224:             USE IN cursor_4c_ValClass
1225:         ENDIF
1226: 
1227:         loc_nResultado = SQLEXEC(gnConnHandle, ;
1228:             "SELECT Codigos FROM SigCdSCl WHERE Codigos = " + EscaparSQL(loc_cValor), ;
1229:             "cursor_4c_ValClass")
1230: 
1231:         IF loc_nResultado > 0 AND USED("cursor_4c_ValClass") AND !EOF("cursor_4c_ValClass")
1232:             loc_oPg.txt_4c_Class.Value = ALLTRIM(cursor_4c_ValClass.Codigos)
1233:         ELSE
1234:             THIS.AbrirBuscaClass()
1235:         ENDIF
1236: 
1237:         IF USED("cursor_4c_ValClass")
1238:             USE IN cursor_4c_ValClass
1239:         ENDIF
1240:     ENDPROC
1241: 
1242:     *--------------------------------------------------------------------------
1243:     * AbrirBuscaClass - Picker de Classificacao (SigCdSCl.Codigos/Descs)
1244:     *--------------------------------------------------------------------------
1245:     PROTECTED PROCEDURE AbrirBuscaClass()
1246:         LOCAL loc_oPg, loc_oBusca
1247:         loc_oPg = THIS.pgf_4c_Paginas.Page1
1248: 
1249:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1250:             "SigCdSCl", "cursor_4c_BuscaClass", "Codigos", ;
1251:             ALLTRIM(loc_oPg.txt_4c_Class.Value), "Selecionar Classifica" + CHR(231) + CHR(227) + "o")
1252: 
1253:         IF VARTYPE(loc_oBusca) = "O"
1254:             IF !loc_oBusca.this_lAchouRegistro
1255:                 loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
1256:                 loc_oBusca.mAddColuna("Descs", "", "Descri" + CHR(231) + CHR(227) + "o")
1257:                 loc_oBusca.Show()
1258:             ENDIF
1259:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaClass")
1260:                 SELECT cursor_4c_BuscaClass
1261:                 loc_oPg.txt_4c_Class.Value = ALLTRIM(cursor_4c_BuscaClass.Codigos)
1262:             ENDIF
1263:             IF USED("cursor_4c_BuscaClass")
1264:                 USE IN cursor_4c_BuscaClass
1265:             ENDIF
1266:             loc_oBusca.Release()
1267:         ENDIF
1268:     ENDPROC
1269: 
1270:     *==========================================================================
1271:     * EVENTOS PRINCIPAIS DOS BOTOES - cmg_4c_Botoes (btnReport do frmrelatorio)
1272:     *
1273:     * Form REPORT: o legado NAO tem barra CRUD (nem frmcadastro nem Grupo_Op no
1274:     * SCX). Os botoes vem do framework (frmrelatorio.btnReport) e o Click dele
1275:     * (docs/FRAMEWORK_class_codigo_fonte.txt) faz:
1276:     *     If This.Value = 4            -> ThisForm.Release            (Encerrar)
1277:     *     llRet = ThisForm.Processamento()
1278:     *     If llRet And (Used() And Not Eof())
1279:     *         Case This.Value = 1      -> ThisForm.Visualizacao()
1280:     *         Case This.Value = 2      -> ThisForm.Impressao()
1281:     *         Case This.Value = 3      -> ThisForm.DocumentoExcel()
1282:     * No migrado: Processamento = SigAtCrtBO.PrepararDados (chamado dentro de
1283:     * Visualizar()/Imprimir()), Visualizacao = REPORT FORM PREVIEW e Impressao =
1284:     * REPORT FORM TO PRINTER PROMPT (SigAtCrtBO.Visualizar/Imprimir, que ja
1285:     * fazem o guard de cursor vazio e o isolamento de locale dos FRX legados).
1286:     * A validacao do TOPO do processamento legado vira THIS.ValidarFiltros().
1287:     *==========================================================================
1288: 
1289:     *--------------------------------------------------------------------------

*-- Linhas 1323 a 1626:
1323:     * BtnVisualizarClick - btnReport.Visualiza (This.Value = 1)
1324:     *   Processamento + "Report Form SigAtCrt Preview" (SigAtCrt.visualizacao)
1325:     *--------------------------------------------------------------------------
1326:     PROCEDURE BtnVisualizarClick()
1327:         LOCAL loc_oErro
1328:         TRY
1329:             *-- Guards ANINHADOS: cada um tem a propria mensagem e saida
1330:             IF THIS.ValidarFiltros()
1331:                 IF THIS.FormParaRelatorio()
1332:                     IF !THIS.this_oRelatorio.Visualizar()
1333:                         IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
1334:                             MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Visualizar")
1335:                         ENDIF
1336:                     ENDIF
1337:                 ENDIF
1338:             ENDIF
1339:         CATCH TO loc_oErro
1340:             MsgErro(loc_oErro.Message + CHR(13) + ;
1341:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1342:                 "Procedure: " + loc_oErro.Procedure, "Visualizar")
1343:         ENDTRY
1344:     ENDPROC
1345: 
1346:     *--------------------------------------------------------------------------
1347:     * BtnImprimirClick - btnReport.Imprime (This.Value = 2)
1348:     *   Processamento + "Report Form SigAtCrt To Printer Prompt Noconsole"
1349:     *   (SigAtCrt.impressao)
1350:     *--------------------------------------------------------------------------
1351:     PROCEDURE BtnImprimirClick()
1352:         LOCAL loc_oErro
1353:         TRY
1354:             *-- Guards ANINHADOS: cada um tem a propria mensagem e saida
1355:             IF THIS.ValidarFiltros()
1356:                 IF THIS.FormParaRelatorio()
1357:                     IF !THIS.this_oRelatorio.Imprimir()
1358:                         IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
1359:                             MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
1360:                         ENDIF
1361:                     ENDIF
1362:                 ENDIF
1363:             ENDIF
1364:         CATCH TO loc_oErro
1365:             MsgErro(loc_oErro.Message + CHR(13) + ;
1366:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1367:                 "Procedure: " + loc_oErro.Procedure, "Imprimir")
1368:         ENDTRY
1369:     ENDPROC
1370: 
1371:     *--------------------------------------------------------------------------
1372:     * BtnExcelClick - btnReport.DocExcel (This.Value = 3, "Arquivos Email")
1373:     *   O framework legado roda Processamento(), pede o nome do arquivo e chama
1374:     *   DocumentoExcel(), que exporta o cursor CORRENTE do relatorio:
1375:     *       If Lower(JustExt(arq)) = [xls] -> Copy To (arq) Type Xl5
1376:     *       Else                           -> Copy To (arq) Delimited ... [;]
1377:     *   Aqui o cursor eh o this_cCursorDados do BO (dbRelatorio), o mesmo que o
1378:     *   FRX consome (campos Detalhe/Tipo).
1379:     *--------------------------------------------------------------------------
1380:     PROCEDURE BtnExcelClick()
1381:         LOCAL loc_oErro, loc_cArquivo, loc_cCursor, loc_lProsseguir
1382: 
1383:         loc_lProsseguir = .T.
1384:         loc_cCursor     = ""
1385:         TRY
1386:             *-- Um guard por IF (sem RETURN dentro de TRY - regra #1)
1387:             IF !THIS.ValidarFiltros()
1388:                 loc_lProsseguir = .F.
1389:             ENDIF
1390: 
1391:             IF loc_lProsseguir
1392:                 IF !THIS.FormParaRelatorio()
1393:                     loc_lProsseguir = .F.
1394:                 ENDIF
1395:             ENDIF
1396: 
1397:             IF loc_lProsseguir
1398:                 IF !THIS.this_oRelatorio.PrepararDados()
1399:                     IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
1400:                         MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Arquivos Email")
1401:                     ENDIF
1402:                     loc_lProsseguir = .F.
1403:                 ENDIF
1404:             ENDIF
1405: 
1406:             IF loc_lProsseguir
1407:                 loc_cCursor = THIS.this_oRelatorio.this_cCursorDados
1408:                 IF !USED(loc_cCursor) OR RECCOUNT(loc_cCursor) = 0
1409:                     MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
1410:                         "Arquivos Email")
1411:                     loc_lProsseguir = .F.
1412:                 ENDIF
1413:             ENDIF
1414: 
1415:             IF loc_lProsseguir
1416:                 loc_cArquivo = PUTFILE("Arquivo de Sa" + CHR(237) + "da", "SigAtCrt.xls", "xls")
1417:                 IF EMPTY(loc_cArquivo)
1418:                     loc_lProsseguir = .F.
1419:                 ENDIF
1420:             ENDIF
1421: 
1422:             IF loc_lProsseguir
1423:                 SELECT (loc_cCursor)
1424:                 GO TOP
1425:                 IF LOWER(ALLTRIM(JUSTEXT(loc_cArquivo))) == "xls"
1426:                     COPY TO (loc_cArquivo) TYPE XL5
1427:                 ELSE
1428:                     COPY TO (loc_cArquivo) DELIMITED WITH "" WITH CHARACTER ";"
1429:                 ENDIF
1430:                 MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Arquivos Email")
1431:             ENDIF
1432:         CATCH TO loc_oErro
1433:             MsgErro(loc_oErro.Message + CHR(13) + ;
1434:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1435:                 "Procedure: " + loc_oErro.Procedure, "Arquivos Email")
1436:         ENDTRY
1437:     ENDPROC
1438: 
1439:     *--------------------------------------------------------------------------
1440:     * BtnEncerrarClick - btnReport.Sair (This.Value = 4 -> ThisForm.Release)
1441:     *   Cancel = .T. no Buttons(4): o ESC tambem cai aqui.
1442:     *--------------------------------------------------------------------------
1443:     PROCEDURE BtnEncerrarClick()
1444:         THIS.Release()
1445:     ENDPROC
1446: 
1447:     *--------------------------------------------------------------------------
1448:     * FormParaRelatorio - Funil UNICO de transferencia dos filtros ao BO
1449:     *   Espelha o bloco de leitura do processamento legado:
1450:     *       lcDtInicial   = ThisForm.getDtInicial.value
1451:     *       lcDtFinal     = ThisForm.getDtFinal.value
1452:     *       lcCliente     = Alltrim(ThisForm.getCliente.value)
1453:     *       lcTecnico     = Alltrim(ThisForm.getTecnico.value)
1454:     *       lcClassifica  = Alltrim(ThisForm.getClass.value)
1455:     *       lcSintetico   = (ThisForm.optSintetico.value = 1)
1456:     *       iTipo         = ThisForm.OptOrdem.Value
1457:     *   As datas passam por ConverterParaData (regra #16: TTOD() estoura
1458:     *   erro 11 com DATE, e o TextBox nasce com .Value = {}).
1459:     *   OptOrdem/optSintetico tem ControlSource numerico 1-based: o Value do
1460:     *   OptionGroup EH o valor esperado pelo BO - sem +1/-1.
1461:     *--------------------------------------------------------------------------
1462:     PROTECTED PROCEDURE FormParaRelatorio()
1463:         LOCAL loc_oPg, loc_lSucesso, loc_oErro
1464:         loc_lSucesso = .F.
1465:         TRY
1466:             loc_oPg = THIS.pgf_4c_Paginas.Page1
1467: 
1468:             WITH THIS.this_oRelatorio
1469:                 .this_dDtInicial = ConverterParaData(loc_oPg.txt_4c_DtInicial.Value)
1470:                 .this_dDtFinal   = ConverterParaData(loc_oPg.txt_4c_DtFinal.Value)
1471:                 .this_cCliente   = ALLTRIM(loc_oPg.txt_4c_Cliente.Value)
1472:                 .this_cNomCli    = ALLTRIM(loc_oPg.txt_4c_NomCli.Value)
1473:                 .this_cTecnico   = ALLTRIM(loc_oPg.txt_4c_Tecnico.Value)
1474:                 .this_cClass     = ALLTRIM(loc_oPg.txt_4c_Class.Value)
1475:                 .this_nOrdem     = loc_oPg.obj_4c_OptOrdem.Value
1476:                 .this_nSintetico = loc_oPg.obj_4c_OptSintetico.Value
1477:             ENDWITH
1478: 
1479:             loc_lSucesso = .T.
1480:         CATCH TO loc_oErro
1481:             THIS.this_cMensagemErro = loc_oErro.Message
1482:             MsgErro(loc_oErro.Message + CHR(13) + ;
1483:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1484:                 "Procedure: " + loc_oErro.Procedure, "FormParaRelatorio")
1485:         ENDTRY
1486:         RETURN loc_lSucesso
1487:     ENDPROC
1488: 
1489:     *--------------------------------------------------------------------------
1490:     * AlternarPagina - Form REPORT tem pagina unica de filtros; garante que
1491:     *   o PageFrame esteja visivel e com a Page1 ativa.
1492:     *--------------------------------------------------------------------------
1493:     PROCEDURE AlternarPagina(par_nPagina)
1494:         IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
1495:             THIS.pgf_4c_Paginas.Visible    = .T.
1496:             THIS.pgf_4c_Paginas.ActivePage = 1
1497:         ENDIF
1498:     ENDPROC
1499: 
1500:     *--------------------------------------------------------------------------
1501:     * Destroy - Libera referencia ao BO de relatorio (NUNCA .Release() em
1502:     *   objeto Custom/BO - apenas em objetos Form)
1503:     *--------------------------------------------------------------------------
1504:     PROCEDURE Destroy()
1505:         IF VARTYPE(THIS.this_oRelatorio) = "O"
1506:             THIS.this_oRelatorio = .NULL.
1507:         ENDIF
1508:         DODEFAULT()
1509:     ENDPROC
1510: 
1511:     *==========================================================================
1512:     *  FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
1513:     *
1514:     *  Form REPORT (frmrelatorio): nao existe Grid de lista, nao existem modos
1515:     *  CRUD (INCLUIR/ALTERAR/EXCLUIR) e nao existe gravacao - o legado SIGATCRT
1516:     *  so FILTRA e EMITE. Os metodos de nome CRUD abaixo sao os ADAPTADORES do
1517:     *  contrato do pipeline multi-fase, cada um mapeado a um comportamento REAL
1518:     *  do legado (mesmo padrao canonico de Formsigrecrf / FormSigReAac):
1519:     *     CarregarLista        -> recarrega o estado da pagina de filtros
1520:     *     HabilitarCampos      -> habilita/desabilita os 8 filtros
1521:     *     AjustarBotoesPorModo -> botoes do relatorio (sempre habilitados)
1522:     *     FormParaBO           -> delega ao funil FormParaRelatorio()
1523:     *     BOParaForm           -> espelha os filtros do BO de volta na tela
1524:     *     BtnBuscarClick       -> Visualizar (preview em tela)
1525:     *     BtnSalvarClick       -> impressao DIRETA (SigAtCrt.documento legado:
1526:     *                             "Report Form SigAtCrt To Printer NoConsole")
1527:     *     BtnCancelarClick     -> descarta os filtros digitados (LimparCampos)
1528:     *
1529:     *  CarregarLista / HabilitarCampos / AjustarBotoesPorModo / Btn*Click sao
1530:     *  PUBLIC porque o TesteAutomatico.prg os chama de FORA da classe (regra
1531:     *  #3). FormParaBO / BOParaForm levam PROTECTED EXPLICITO: FormBase ja os
1532:     *  declara PROTECTED e VFP9 nao deixa a subclasse ALARGAR o escopo - omitir
1533:     *  o modificador mente para quem le, o metodo continua protegido.
1534:     *==========================================================================
1535: 
1536:     *--------------------------------------------------------------------------
1537:     * CarregarLista - Recarrega o estado da pagina de filtros
1538:     *   Form REPORT nao tem grid de lista para repopular; o equivalente eh
1539:     *   deixar a pagina de filtros consistente: grupo padrao de clientes lido
1540:     *   (os lookups de Cliente/Nome dependem dele e o Init pode ter pulado a
1541:     *   leitura por falta de conexao), dependencia Ordem x Sintetico aplicada,
1542:     *   regra do getNomCli.When legado reposta e a pagina repintada.
1543:     *--------------------------------------------------------------------------
1544:     PROCEDURE CarregarLista()
1545:         LOCAL loc_oPg, loc_lSucesso, loc_oErro
1546: 
1547:         loc_lSucesso = .F.
1548:         TRY
1549:             IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
1550:                 loc_oPg = THIS.pgf_4c_Paginas.Page1
1551:             ENDIF
1552: 
1553:             IF VARTYPE(loc_oPg) = "O"
1554:                 *-- crSigCdPam.grpadclis do Init legado - sem ele os lookups de
1555:                 *   Cliente / Nome do Cliente ficam sem o filtro de grupo
1556:                 IF EMPTY(THIS.this_cGrupoPadraoCli)
1557:                     THIS.CarregarGrupoPadraoCliente()
1558:                 ENDIF
1559: 
1560:                 *-- Regra do OptOrdem.Valid legado (ordem 6 = sempre sintetico)
1561:                 THIS.AjustarDependenciaSintetico()
1562: 
1563:                 *-- getNomCli.When legado: Return(IsEmpty(getCliente.value))
1564:                 loc_oPg.txt_4c_NomCli.Enabled = ;
1565:                     EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))
1566: 
1567:                 loc_oPg.Refresh()
1568:                 loc_lSucesso = .T.
1569:             ENDIF
1570:         CATCH TO loc_oErro
1571:             MsgErro(loc_oErro.Message + CHR(13) + ;
1572:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1573:                 "Procedure: " + loc_oErro.Procedure, "CarregarLista")
1574:         ENDTRY
1575: 
1576:         RETURN loc_lSucesso
1577:     ENDPROC
1578: 
1579:     *--------------------------------------------------------------------------
1580:     * HabilitarCampos - Habilita / desabilita os 8 campos de filtro
1581:     *   par_lHabilitar ausente ou de tipo invalido assume .T. (habilitar).
1582:     *   Ao HABILITAR, as duas regras do legado continuam valendo e sao
1583:     *   reaplicadas: getNomCli.When (so digitavel com Cliente vazio) e
1584:     *   OptOrdem.Valid (optSintetico desabilitado na ordem 6).
1585:     *--------------------------------------------------------------------------
1586:     PROCEDURE HabilitarCampos(par_lHabilitar)
1587:         LOCAL loc_lHab, loc_oPg
1588: 
1589:         loc_lHab = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .T.)
1590: 
1591:         IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
1592:             RETURN
1593:         ENDIF
1594:         loc_oPg = THIS.pgf_4c_Paginas.Page1
1595:         IF VARTYPE(loc_oPg) != "O"
1596:             RETURN
1597:         ENDIF
1598: 
1599:         IF VARTYPE(loc_oPg.txt_4c_DtInicial) = "O"
1600:             loc_oPg.txt_4c_DtInicial.Enabled = loc_lHab
1601:         ENDIF
1602:         IF VARTYPE(loc_oPg.txt_4c_DtFinal) = "O"
1603:             loc_oPg.txt_4c_DtFinal.Enabled = loc_lHab
1604:         ENDIF
1605:         IF VARTYPE(loc_oPg.txt_4c_Cliente) = "O"
1606:             loc_oPg.txt_4c_Cliente.Enabled = loc_lHab
1607:         ENDIF
1608:         IF VARTYPE(loc_oPg.txt_4c_Tecnico) = "O"
1609:             loc_oPg.txt_4c_Tecnico.Enabled = loc_lHab
1610:         ENDIF
1611:         IF VARTYPE(loc_oPg.txt_4c_Class) = "O"
1612:             loc_oPg.txt_4c_Class.Enabled = loc_lHab
1613:         ENDIF
1614:         IF VARTYPE(loc_oPg.obj_4c_OptOrdem) = "O"
1615:             loc_oPg.obj_4c_OptOrdem.Enabled = loc_lHab
1616:         ENDIF
1617:         IF VARTYPE(loc_oPg.obj_4c_OptSintetico) = "O"
1618:             loc_oPg.obj_4c_OptSintetico.Enabled = loc_lHab
1619:         ENDIF
1620: 
1621:         *-- getNomCli.When legado: ao desabilitar tudo o campo tambem fecha;
1622:         *   ao habilitar, so abre se o codigo do Cliente estiver vazio
1623:         IF VARTYPE(loc_oPg.txt_4c_NomCli) = "O"
1624:             IF loc_lHab
1625:                 loc_oPg.txt_4c_NomCli.Enabled = ;
1626:                     EMPTY(ALLTRIM(loc_oPg.txt_4c_Cliente.Value))

*-- Linhas 1642 a 1715:
1642:     *   legado (Visualizar / Imprimir / Arquivos Email / Encerrar) estao
1643:     *   sempre disponiveis, como no frmrelatorio.
1644:     *--------------------------------------------------------------------------
1645:     PROCEDURE AjustarBotoesPorModo()
1646:         IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
1647:             THIS.cmg_4c_Botoes.Enabled            = .T.
1648:             THIS.cmg_4c_Botoes.Buttons(1).Enabled = .T.
1649:             THIS.cmg_4c_Botoes.Buttons(2).Enabled = .T.
1650:             THIS.cmg_4c_Botoes.Buttons(3).Enabled = .T.
1651:             THIS.cmg_4c_Botoes.Buttons(4).Enabled = .T.
1652:         ENDIF
1653:     ENDPROC
1654: 
1655:     *--------------------------------------------------------------------------
1656:     * FormParaBO - Transferencia Form -> BO (hook do pipeline)
1657:     *   Delega ao funil UNICO FormParaRelatorio(), que copia os 8 filtros para
1658:     *   as propriedades this_* do SigAtCrtBO. Fonte unica: NAO duplicar aqui a
1659:     *   leitura dos controles.
1660:     *   PROTECTED EXPLICITO - FormBase ja declara este hook como PROTECTED.
1661:     *--------------------------------------------------------------------------
1662:     PROTECTED FUNCTION FormParaBO()
1663:         RETURN THIS.FormParaRelatorio()
1664:     ENDFUNC
1665: 
1666:     *--------------------------------------------------------------------------
1667:     * BOParaForm - Transferencia BO -> Form (hook do pipeline)
1668:     *   Espelha os 8 filtros guardados no SigAtCrtBO de volta nos controles da
1669:     *   pagina de filtros - os MESMOS campos que o FormParaRelatorio envia,
1670:     *   nenhum de fora.
1671:     *   Guard de BO VIRGEM: se nenhum filtro e nenhuma data estao preenchidos
1672:     *   no BO, o metodo NAO toca na tela - espelhar o vazio APAGARIA o que o
1673:     *   usuario acabou de digitar.
1674:     *   OptOrdem / optSintetico tem ControlSource numerico 1-based: o valor do
1675:     *   BO EH o Value do OptionGroup, sem +1/-1; valor fora da faixa cai no
1676:     *   default 1 (nunca 0, que deixaria o grupo sem nenhum botao marcado).
1677:     *   PROTECTED EXPLICITO - FormBase ja declara este hook como PROTECTED.
1678:     *--------------------------------------------------------------------------
1679:     PROTECTED FUNCTION BOParaForm()
1680:         LOCAL loc_oPg, loc_oBO, loc_lSucesso, loc_lProsseguir, loc_oErro
1681: 
1682:         loc_lSucesso    = .F.
1683:         loc_lProsseguir = .T.
1684: 
1685:         IF VARTYPE(THIS.this_oRelatorio) != "O"
1686:             loc_lProsseguir = .F.
1687:         ENDIF
1688:         IF loc_lProsseguir
1689:             IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
1690:                 loc_lProsseguir = .F.
1691:             ENDIF
1692:         ENDIF
1693: 
1694:         IF loc_lProsseguir
1695:             loc_oBO = THIS.this_oRelatorio
1696:             loc_oPg = THIS.pgf_4c_Paginas.Page1
1697:             IF VARTYPE(loc_oPg) != "O"
1698:                 loc_lProsseguir = .F.
1699:             ENDIF
1700:         ENDIF
1701: 
1702:         *-- BO virgem (nunca passou pelo FormParaRelatorio): nao mexer na tela
1703:         IF loc_lProsseguir
1704:             IF EMPTY(loc_oBO.this_dDtInicial) AND EMPTY(loc_oBO.this_dDtFinal) ;
1705:                     AND EMPTY(loc_oBO.this_cCliente) AND EMPTY(loc_oBO.this_cNomCli) ;
1706:                     AND EMPTY(loc_oBO.this_cTecnico) AND EMPTY(loc_oBO.this_cClass)
1707:                 loc_lProsseguir = .F.
1708:             ENDIF
1709:         ENDIF
1710: 
1711:         IF loc_lProsseguir
1712:             TRY
1713:                 *-- Periodo (regra #16: ConverterParaData normaliza DATE/DATETIME)
1714:                 loc_oPg.txt_4c_DtInicial.Value = ConverterParaData(loc_oBO.this_dDtInicial)
1715:                 loc_oPg.txt_4c_DtFinal.Value   = ConverterParaData(loc_oBO.this_dDtFinal)

*-- Linhas 1735 a 1808:
1735:             CATCH TO loc_oErro
1736:                 MsgErro(loc_oErro.Message + CHR(13) + ;
1737:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1738:                     "Procedure: " + loc_oErro.Procedure, "BOParaForm")
1739:             ENDTRY
1740:         ENDIF
1741: 
1742:         RETURN loc_lSucesso
1743:     ENDFUNC
1744: 
1745:     *--------------------------------------------------------------------------
1746:     * BtnBuscarClick - Em form REPORT, "Buscar" = Visualizar
1747:     *   Nao existe lista para buscar: a consulta do legado eh o proprio
1748:     *   Processamento() + "Report Form SigAtCrt Preview". Delega ao handler do
1749:     *   botao Visualizar (fonte unica de validacao + emissao).
1750:     *--------------------------------------------------------------------------
1751:     PROCEDURE BtnBuscarClick()
1752:         THIS.BtnVisualizarClick()
1753:     ENDPROC
1754: 
1755:     *--------------------------------------------------------------------------
1756:     * BtnSalvarClick - Em form REPORT, "Salvar" = impressao DIRETA
1757:     *   Reproduz o terceiro caminho de emissao do legado (SigAtCrt.documento):
1758:     *       Report Form SigAtCrt To Printer NoConsole
1759:     *   isto eh, SEM o dialogo de selecao de impressora que o botao Imprimir
1760:     *   usa. Mesmos guards aninhados dos outros botoes: filtros validos ->
1761:     *   filtros no BO -> emissao.
1762:     *--------------------------------------------------------------------------
1763:     PROCEDURE BtnSalvarClick()
1764:         LOCAL loc_oErro
1765:         TRY
1766:             IF THIS.ValidarFiltros()
1767:                 IF THIS.FormParaRelatorio()
1768:                     IF !THIS.this_oRelatorio.ImprimirSilencioso()
1769:                         IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
1770:                             MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
1771:                         ENDIF
1772:                     ENDIF
1773:                 ENDIF
1774:             ENDIF
1775:         CATCH TO loc_oErro
1776:             MsgErro(loc_oErro.Message + CHR(13) + ;
1777:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1778:                 "Procedure: " + loc_oErro.Procedure, "Imprimir")
1779:         ENDTRY
1780:     ENDPROC
1781: 
1782:     *--------------------------------------------------------------------------
1783:     * BtnCancelarClick - Em form REPORT, "Cancelar" = descartar os filtros
1784:     *   Nao existe edicao de registro para abandonar: o equivalente eh devolver
1785:     *   a tela ao estado do Init legado (periodo = mes anterior, demais filtros
1786:     *   vazios, ordem 1) e por o foco na data inicial, pronta para nova
1787:     *   consulta. NAO fecha o form - quem fecha eh o Encerrar (Buttons(4)).
1788:     *--------------------------------------------------------------------------
1789:     PROCEDURE BtnCancelarClick()
1790:         LOCAL loc_oPg
1791: 
1792:         THIS.LimparCampos()
1793: 
1794:         IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
1795:             loc_oPg = THIS.pgf_4c_Paginas.Page1
1796:             IF VARTYPE(loc_oPg) = "O"
1797:                 loc_oPg.Refresh()
1798:                 IF VARTYPE(loc_oPg.txt_4c_DtInicial) = "O"
1799:                     IF loc_oPg.txt_4c_DtInicial.Enabled
1800:                         loc_oPg.txt_4c_DtInicial.SetFocus()
1801:                     ENDIF
1802:                 ENDIF
1803:             ENDIF
1804:         ENDIF
1805:     ENDPROC
1806: 
1807: 
1808: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigAtCrtBO.prg):
*==============================================================================
* SIGATCRTBO.PRG
* Business Object do Relatorio de Atendimentos (SigAtCrt / SIGCDSOS)
*
* Herda de RelatorioBase
*==============================================================================

DEFINE CLASS SigAtCrtBO AS RelatorioBase

    *-- Filtros do relatorio (espelham os controles de FormSigAtCrt)
    this_cCliente       = ""
    this_cNomCli        = ""
    this_cTecnico       = ""
    this_cClass         = ""
    this_dDtInicial     = {}
    this_dDtFinal       = {}
    this_nSintetico     = 1
    this_nOrdem         = 1

    *-- Cursor principal consumido pelo FRX apos PrepararDados (dbRelatorio.Detalhe)
    this_cCursorDados   = "dbRelatorio"

    *--------------------------------------------------------------------------
    * Init - Inicializa propriedades padrao do RelatorioBase
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT()

        THIS.this_cTabela      = "SigCdSOs"
        THIS.this_cCampoChave  = "Numos"

        THIS.this_cCliente     = ""
        THIS.this_cNomCli      = ""
        THIS.this_cTecnico     = ""
        THIS.this_cClass       = ""
        THIS.this_dDtInicial   = {}
        THIS.this_dDtFinal     = {}
        THIS.this_nSintetico   = 1
        THIS.this_nOrdem       = 1
        THIS.this_cCursorDados = "dbRelatorio"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta os cursores dbCabecalho/dbCabeca/dbRelatorio
    * consumidos pelo FRX, replicando literalmente a logica original de
    * SigAtCrt.processamento (6 ordens de agrupamento x Sintetico/Analitico)
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_cCliente, loc_cTecnico, loc_cClassifica, loc_lSintetico, loc_nTipo
        LOCAL loc_dDtFinalT, loc_cEmpresa, loc_cTitulo, loc_cSubTit, loc_cFiltros
        LOCAL loc_cCond, loc_cQuery, loc_nResult, loc_nTotal
        LOCAL loc_cVGira, loc_nVSoma, loc_lJaPassou, loc_cSClasse
        LOCAL loc_cVDetalhe, loc_cVCabeca, loc_cVTipo, loc_cTotal

        loc_lSucesso = .F.
        TRY
            *-- Validacao obrigatoria (fiel ao processamento original)
            IF EMPTY(THIS.this_dDtInicial) OR EMPTY(THIS.this_dDtFinal)
                THIS.this_cMensagemErro = "Data inicial e final devem ser informadas"
                loc_lSucesso = .F.
            ELSE
                IF THIS.this_dDtFinal < THIS.this_dDtInicial
                    THIS.this_cMensagemErro = "Data final n" + CHR(227) + "o pode ser menor que a inicial"
                    loc_lSucesso = .F.
                ELSE
                    *-- Inicializacao das variaveis (fiel ao processamento original)
                    loc_cCliente    = ALLTRIM(THIS.this_cCliente)
                    loc_cTecnico    = ALLTRIM(THIS.this_cTecnico)
                    loc_cClassifica = ALLTRIM(THIS.this_cClass)
                    loc_lSintetico  = (THIS.this_nSintetico = 1)
                    loc_nTipo       = THIS.this_nOrdem

                    *-- Dtaberts eh datetime - fim do periodo cobre o dia inteiro
                    loc_dDtFinalT = DATETIME(YEAR(THIS.this_dDtFinal), MONTH(THIS.this_dDtFinal), ;
                                              DAY(THIS.this_dDtFinal), 23, 59, 59)

                    *-- Cabecalho: nome da empresa (go_4c_Sistema.cCodEmpresa, NUNCA _EMPR)
                    IF USED("crSigCdEmp")
                        USE IN crSigCdEmp
                    ENDIF
                    loc_cQuery = "SELECT Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(go_4c_Sistema.cCodEmpresa)
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "crSigCdEmp")
                    IF loc_nResult > 0 AND USED("crSigCdEmp") AND !EOF("crSigCdEmp")
                        loc_cEmpresa = ALLTRIM(go_4c_Sistema.cCodEmpresa) + " - " + ALLTRIM(NVL(crSigCdEmp.Razas, ""))
                    ELSE
                        loc_cEmpresa = ALLTRIM(go_4c_Sistema.cCodEmpresa)
                    ENDIF

                    loc_cTitulo = "SAC - Relat" + CHR(243) + "rio de Atendimento - " + ;
                                  IIF(loc_lSintetico, "Sint" + CHR(233) + "tico", "Anal" + CHR(237) + "tico")
                    loc_cTitulo = ALLTRIM(loc_cTitulo)

                    DO CASE
                        CASE loc_nTipo = 1
                            loc_cSubTit = "Por Cliente"
                        CASE loc_nTipo = 2
                            loc_cSubTit = "Por Cliente / Classifica" + CHR(231) + CHR(227) + "o"
                        CASE loc_nTipo = 3
                            loc_cSubTit = "Por Atendente"
                        CASE loc_nTipo = 4
                            loc_cSubTit = "Por Classifica" + CHR(231) + CHR(227) + "o"
                        CASE loc_nTipo = 5
                            loc_cSubTit = "Por Atendente"
                        CASE loc_nTipo = 6
                            loc_cSubTit = "Por Classifica" + CHR(231) + CHR(227) + "o / Sub-Classifica" + CHR(231) + CHR(227) + "o"
                    ENDCASE
                    loc_cSubTit = loc_cSubTit + " - Per" + CHR(237) + "odo : " + DTOC(THIS.this_dDtInicial) + " a " + DTOC(THIS.this_dDtFinal)

                    loc_cFiltros = "" + ;
                        IIF(!EMPTY(loc_cCliente), " Cliente : " + loc_cCliente, "") + ;
                        IIF(!EMPTY(loc_cTecnico), " Atendente : " + loc_cTecnico, "") + ;
                        IIF(!EMPTY(loc_cClassifica), " Classifica" + CHR(231) + CHR(227) + "o : " + loc_cClassifica, "")

                    *-- Cria os cursores de cabecalho e detalhe do relatorio
                    IF USED("dbCabecalho")
                        USE IN dbCabecalho
                    ENDIF
                    CREATE CURSOR dbCabecalho (Empresa C(80), Titulo C(80), SubTit C(80), Filtros C(80))
                    INSERT INTO dbCabecalho (Empresa, Titulo, SubTit, Filtros) ;
                        VALUES (loc_cEmpresa, loc_cTitulo, loc_cSubTit, loc_cFiltros)

                    IF USED("dbCabeca")
                        USE IN dbCabeca
                    ENDIF
                    CREATE CURSOR dbCabeca (Cabeca C(100))

                    IF USED("dbRelatorio")
                        USE IN dbRelatorio
                    ENDIF
                    CREATE CURSOR dbRelatorio (Detalhe C(200), Cabeca C(100), Tipo C(1))

                    *-- Monta a condicao do periodo + filtros (fiel ao processamento original)
                    loc_cCond = "a.Dtaberts BETWEEN " + FormatarDataSQL(THIS.this_dDtInicial) + ;
                                " AND " + FormatarDataSQL(loc_dDtFinalT)
                    IF !EMPTY(loc_cCliente)
                        loc_cCond = loc_cCond + " AND a.Codclis = " + EscaparSQL(loc_cCliente)
                    ENDIF
                    IF !EMPTY(loc_cTecnico)
                        loc_cCond = loc_cCond + " AND a.Atends = " + EscaparSQL(loc_cTecnico)
                    ENDIF
                    IF !EMPTY(loc_cClassifica)
                        loc_cCond = loc_cCond + " AND a.Class = " + EscaparSQL(loc_cClassifica)
                    ENDIF

                    *-- Monta a ordem para os grupos (cursor Tempo - estrutura padrao 1..5)
                    IF USED("Tempo")
                        USE IN Tempo
                    ENDIF
                    CREATE CURSOR Tempo (Numos N(10), Ocors C(40), Codclis C(10), Class C(20), ;
                                         Atends C(10), NomCli C(50), Total N(10), Tipo C(1), PorCem C(5))

                    IF USED("crTmpSac")
                        USE IN crTmpSac
                    ENDIF

                    IF loc_nTipo >= 1 AND loc_nTipo <= 5
                        loc_cQuery = "SELECT a.Numos, a.Obss AS Ocors, a.Codclis, a.Class, a.Atends, b.Rclis AS NomCli" + ;
                                     " FROM SigCdSOs a, SigCdCli b" + ;
                                     " WHERE " + loc_cCond + " AND a.Codclis = b.Iclis"
                        loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "crTmpSac")

                        IF loc_nResult < 1
                            THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (crTmpSac)"
                            loc_lSucesso = .F.
                        ELSE
                            loc_lSucesso = .T.

                            DO CASE
                                CASE loc_nTipo = 1
                                    IF USED("cTempo1")
                                        USE IN cTempo1
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Codclis, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "1" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Tipo ;
                                          INTO CURSOR cTempo1 READWRITE
                                    ELSE
                                        SELECT Codclis, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "1" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Numos, Tipo ;
                                          INTO CURSOR cTempo1 READWRITE
                                    ENDIF

                                    SELECT cTempo1
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 2
                                    IF USED("cTempo2")
                                        USE IN cTempo2
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Codclis, Class, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "2" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Class, Tipo ;
                                          INTO CURSOR cTempo2 READWRITE
                                    ELSE
                                        SELECT Codclis, Class, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Class) AS Class, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "2" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Codclis, Class, Numos, Tipo ;
                                          INTO CURSOR cTempo2 READWRITE
                                    ENDIF

                                    SELECT cTempo2
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 3
                                    IF USED("cTempo3")
                                        USE IN cTempo3
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Atends, Class, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(NomCli) AS NomCli, "3" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Class, Tipo ;
                                          INTO CURSOR cTempo3 READWRITE
                                    ELSE
                                        SELECT Atends, Class, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(NomCli) AS NomCli, "3" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Class, Numos, Tipo ;
                                          INTO CURSOR cTempo3 READWRITE
                                    ENDIF

                                    SELECT cTempo3
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 4
                                    IF USED("cTempo4")
                                        USE IN cTempo4
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Class, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "4" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Class, Tipo ;
                                          INTO CURSOR cTempo4 READWRITE
                                    ELSE
                                        SELECT Class, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(Atends) AS Atends, MAX(NomCli) AS NomCli, ;
                                               "4" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Class, Numos, Tipo ;
                                          INTO CURSOR cTempo4 READWRITE
                                    ENDIF

                                    SELECT cTempo4
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN

                                CASE loc_nTipo = 5
                                    IF USED("cTempo5")
                                        USE IN cTempo5
                                    ENDIF
                                    IF loc_lSintetico
                                        SELECT Atends, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                               MAX(Codclis) AS Codclis, MAX(Class) AS Class, MAX(NomCli) AS NomCli, ;
                                               "5" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Tipo ;
                                          INTO CURSOR cTempo5 READWRITE
                                    ELSE
                                        SELECT Atends, Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, MAX(Codclis) AS Codclis, ;
                                               MAX(Class) AS Class, MAX(NomCli) AS NomCli, "5" AS Tipo, SUM(1) AS Total ;
                                          FROM crTmpSac ;
                                         GROUP BY Atends, Numos, Tipo ;
                                          INTO CURSOR cTempo5 READWRITE
                                    ENDIF

                                    SELECT cTempo5
                                    SUM Total TO loc_nTotal
                                    SCAN
                                        SCATTER MEMVAR MEMO
                                        m.PorCem = STR((m.Total / loc_nTotal) * 100, 5, 1)
                                        INSERT INTO Tempo FROM MEMVAR
                                    ENDSCAN
                            ENDCASE
                        ENDIF
                    ELSE
                        *-- loc_nTipo = 6: Por Classificacao + Sub-Classificacao (SigCdSOI)
                        loc_cQuery = "SELECT a.Numos, a.Obss AS Ocors, a.Codclis, a.Class, a.Atends, b.Csubclas" + ;
                                     " FROM SigCdSOs a, SigCdSOI b" + ;
                                     " WHERE " + loc_cCond + " AND a.Numos = b.Numos"
                        loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "crTmpSac")

                        IF loc_nResult < 1
                            THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (crTmpSac)"
                            loc_lSucesso = .F.
                        ELSE
                            IF USED("cTempo6")
                                USE IN cTempo6
                            ENDIF
                            SELECT Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, Codclis, Class, Atends, Csubclas, ;
                                   SUM(1) AS Total, "6" AS Tipo ;
                              FROM crTmpSac ;
                             GROUP BY Numos, Codclis, Class, Atends, Csubclas, Tipo ;
                             ORDER BY Class, Csubclas ;
                              INTO CURSOR cTempo6

                            IF USED("Tempo")
                                USE IN Tempo
                            ENDIF
                            SELECT Class, Csubclas, MAX(Numos) AS Numos, MAX(PADR(NVL(Ocors, ""), 40)) AS Ocors, ;
                                   MAX(Codclis) AS Codclis, MAX(Atends) AS Atends, MAX(Numos) AS Numos_SubClass, ;
                                   MAX(Total) AS Total, MAX(Tipo) AS Tipo, COUNT(Csubclas) AS TotcSubClas ;
                              FROM cTempo6 ;
                             GROUP BY Class, Csubclas ;
                             ORDER BY Class, Csubclas ;
                              INTO CURSOR Tempo

                            IF USED("crTotcSubClas")
                                USE IN crTotcSubClas
                            ENDIF
                            SELECT Class, SUM(TotcSubClas) AS TotalClass ;
                              FROM Tempo ;
                             GROUP BY Class ;
                              INTO CURSOR crTotcSubClas
                            INDEX ON Class TAG Class

                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF

                    *-- Monta o detalhe do relatorio (SCAN sobre Tempo) - fiel ao original
                    IF loc_lSucesso
                        loc_cVGira    = ""
                        loc_nVSoma    = 0
                        loc_lJaPassou = .F.

                        SELECT Tempo
                        GO TOP

                        IF !EOF()
                            loc_cSClasse = ""
                            DO WHILE !EOF("Tempo")
                                loc_cVTipo = Tempo.Tipo
                                DO CASE
                                    CASE loc_cVTipo = "1"
                                        loc_cVDetalhe = IIF(loc_lSintetico, ;
                                            Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                            Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + STR(Tempo.Numos, 10) + " " + Tempo.Ocors + " " + TRANSFORM(Tempo.Total, "9999999"))
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            " Cliente                Nome                 Total    %", ;
                                            " Cliente                Nome                 O.S.                   Descri" + CHR(231) + CHR(227) + "o                  Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "2"
                                        IF loc_cVGira <> Tempo.Codclis
                                            loc_cVGira = Tempo.Codclis
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                Tempo.Codclis + " " + SUBSTR(Tempo.NomCli, 1, 30) + " " + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ELSE
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                SPACE(42) + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                SPACE(42) + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ENDIF
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            " Cliente              Nome                     Classifica" + CHR(231) + CHR(227) + "o        Total    %", ;
                                            " Cliente              Nome                     Classifica" + CHR(231) + CHR(227) + "o        O.S.      Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "3"
                                        IF loc_cVGira <> Tempo.Atends
                                            loc_cVGira = Tempo.Atends
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                "   " + Tempo.Atends + "   " + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                "   " + Tempo.Atends + "   " + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ELSE
                                            loc_cVDetalhe = IIF(loc_lSintetico, ;
                                                SPACE(16) + Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                                SPACE(16) + Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        ENDIF
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            "  Atendente          Classifica" + CHR(231) + CHR(227) + "o        Total    %", ;
                                            "  Atendente          Classifica" + CHR(231) + CHR(227) + "o        O.S.      Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "4"
                                        loc_cVDetalhe = IIF(loc_lSintetico, ;
                                            Tempo.Class + " " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                            Tempo.Class + "    " + STR(Tempo.Numos, 10) + " " + Tempo.Ocors + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            "     Classifica" + CHR(231) + CHR(227) + "o        Total    %", ;
                                            "     Classifica" + CHR(231) + CHR(227) + "o        O.S.                      Descri" + CHR(231) + CHR(227) + "o                Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "5"
                                        loc_cVDetalhe = IIF(loc_lSintetico, ;
                                            "   " + Tempo.Atends + "   " + TRANSFORM(Tempo.Total, "9999999999") + " " + Tempo.PorCem, ;
                                            "   " + Tempo.Atends + "      " + STR(Tempo.Numos, 10) + " " + Tempo.Ocors + " " + TRANSFORM(Tempo.Total, "9999999999"))
                                        loc_cVCabeca = IIF(loc_lSintetico, ;
                                            "  Atendente          Total    %", ;
                                            "  Atendente          O.S.                      Descri" + CHR(231) + CHR(227) + "o                Total")
                                        IF !loc_lJaPassou
                                            INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                            loc_lJaPassou = .T.
                                        ENDIF

                                    CASE loc_cVTipo = "6"
                                        loc_cTotal = PADL(ALLTRIM(STR(Tempo.TotcSubClas, 8)), 8)
                                        IF loc_cSClasse <> Tempo.Class
                                            loc_cSClasse = Tempo.Class
                                            loc_cVCabeca = IIF(loc_lSintetico, ;
                                                "  Classifica" + CHR(231) + CHR(227) + "o" + CHR(9) + CHR(9) + "    Sub-Classifica" + CHR(231) + CHR(227) + "o " + CHR(9) + CHR(9) + CHR(9) + CHR(9) + "                  Total", ;
                                                "  Classifica" + CHR(231) + CHR(227) + "o         Sub-Classifica" + CHR(231) + CHR(227) + "o                                 Total")
                                            IF !loc_lJaPassou
                                                INSERT INTO dbCabeca (Cabeca) VALUES (loc_cVCabeca)
                                                loc_lJaPassou = .T.
                                            ENDIF
                                            IF SEEK(Tempo.Class, "crTotcSubClas", "Class")
                                                loc_cTotal = PADL(ALLTRIM(STR(crTotcSubClas.TotalClass, 8)), 8)
                                            ENDIF

                                            loc_cVDetalhe = ALLTRIM(Tempo.Class) + SPACE(66 - LEN(ALLTRIM(Tempo.Class))) + loc_cTotal
                                            SELECT dbRelatorio
                                            APPEND BLANK
                                            REPLACE Tipo WITH "C"
                                            SELECT Tempo
                                            INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, "C")
                                            loc_cVCabeca = ""
                                            loc_cTotal = PADL(ALLTRIM(STR(Tempo.TotcSubClas, 8)), 8)
                                        ENDIF
                                        loc_cVDetalhe = "  " + IIF(EMPTY(loc_cVCabeca), SPACE(10), ALLTRIM(Tempo.Class)) + SPACE(12) + SUBSTR(Tempo.Csubclas, 1, 40) + SPACE(2) + loc_cTotal
                                        INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, loc_cVTipo)
                                        loc_cVCabeca = ""
                                        SELECT Tempo
                                        SKIP
                                        LOOP
                                ENDCASE

                                INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, loc_cVTipo)
                                loc_nVSoma = loc_nVSoma + Tempo.Total
                                SELECT Tempo
                                SKIP
                                IF loc_cVTipo <> Tempo.Tipo
                                    DO CASE
                                        CASE loc_cVTipo = "1"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(35), SPACE(84)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "2"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(15), SPACE(70)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "3"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(20), SPACE(30)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "4"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(4), SPACE(55)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                        CASE loc_cVTipo = "5"
                                            loc_cVDetalhe = IIF(loc_lSintetico, SPACE(9), SPACE(60)) + "Total :" + STR(loc_nVSoma, 10) + IIF(loc_lSintetico, " 100.0", "")
                                    ENDCASE
                                    loc_cVCabeca = ""
                                    INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, loc_cVCabeca, loc_cVTipo)
                                    loc_nVSoma = 0
                                ENDIF
                            ENDDO

                            SELECT dbCabeca
                            GO TOP

                            SELECT dbRelatorio
                            IF loc_cVTipo = "6"
                                GO BOTTOM
                                IF USED("crTotalGeral")
                                    USE IN crTotalGeral
                                ENDIF
                                SELECT SPACE(1) AS Agrupar, SUM(TotcSubClas) AS TotalGeral FROM Tempo INTO CURSOR crTotalGeral GROUP BY 1
                                loc_cTotal = PADL(ALLTRIM(STR(crTotalGeral.TotalGeral, 8)), 8)
                                loc_cVDetalhe = "Total Geral" + SPACE(66 - LEN(ALLTRIM("Total Geral"))) + loc_cTotal
                                INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES ("", "", "C")
                                INSERT INTO dbRelatorio (Detalhe, Cabeca, Tipo) VALUES (loc_cVDetalhe, "", "C")
                                SELECT dbRelatorio
                            ENDIF

                            GO TOP IN dbRelatorio
                        ENDIF

                        loc_lSucesso = .T.
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * EmitirRelatorio - Funil UNICO dos tres modos de saida do relatorio.
    *   Reproduz a ORDEM do btnReport.Click do frmrelatorio legado:
    *       llRet = ThisForm.Processamento()
    *       If llRet And (Used() And Not Eof()) -> Visualizacao / Impressao
    *   Os tres guards abaixo sao o "Used() And Not Eof()" do legado mais o que
    *   o REPORT FORM exige para nao falhar em silencio:
    *     1. o FRX existe em reports\ (senao o VFP estoura "File does not
    *        exist" sem dizer qual arquivo);
    *     2. o cursor do relatorio esta populado (senao o preview abre EM
    *        BRANCO, sem nenhuma mensagem);
    *     3. o alias CORRENTE eh o this_cCursorDados, posicionado no topo - o
    *        FRX SigAtCrt le Detalhe e Tipo SEM qualificar o alias (contrato de
    *        alias do FRX legado; dbCabecalho/dbCabeca sao qualificados).
    *   par_cModo: "PREVIEW" | "PRINTER_PROMPT" | "PRINTER"
    *--------------------------------------------------------------------------
    PROTECTED FUNCTION EmitirRelatorio(par_cModo)
        LOCAL loc_lSucesso, loc_lProsseguir, loc_cFRX, loc_oErro

        loc_lSucesso    = .F.
        loc_lProsseguir = .T.
        loc_cFRX        = FULLPATH(gc_4c_CaminhoReports + "SigAtCrt.frx")

        *-- Mensagem de erro de execucao anterior nao pode vazar para esta
        THIS.this_cMensagemErro = ""

        TRY
            IF !FILE(loc_cFRX)
                THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + ;
                    CHR(227) + "o encontrado: " + loc_cFRX
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                *-- Processamento() do legado: monta dbCabecalho/dbCabeca/dbRelatorio
                IF !THIS.PrepararDados()
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                IF !USED(THIS.this_cCursorDados) OR RECCOUNT(THIS.this_cCursorDados) = 0
                    *-- Aviso exibido aqui; this_cMensagemErro fica VAZIA de
                    *   proposito para o form nao repetir a mensagem
                    MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
                        "Relat" + CHR(243) + "rio de Atendimentos")
                    loc_lProsseguir = .F.
                ENDIF
            ENDIF

            IF loc_lProsseguir
                SELECT (THIS.this_cCursorDados)
                GO TOP
                THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe relatorio em preview na tela (SigAtCrt.visualizacao -
    * "Report Form SigAtCrt Preview")
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        RETURN THIS.EmitirRelatorio("PREVIEW")
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime relatorio com dialogo de selecao de impressora
    * (SigAtCrt.impressao - "Report Form SigAtCrt To Printer Prompt Noconsole")
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        RETURN THIS.EmitirRelatorio("PRINTER_PROMPT")
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirSilencioso - Imprime relatorio sem dialogo de impressora
    * (SigAtCrt.documento - "Report Form SigAtCrt To Printer NoConsole")
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirSilencioso()
        RETURN THIS.EmitirRelatorio("PRINTER")
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna mensagem do ultimo erro ocorrido
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Nao aplicavel para relatorio (sem CRUD)
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        RETURN ""
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio ao destruir o objeto
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("crSigCdEmp")
            USE IN crSigCdEmp
        ENDIF
        IF USED("dbCabecalho")
            USE IN dbCabecalho
        ENDIF
        IF USED("dbCabeca")
            USE IN dbCabeca
        ENDIF
        IF USED("dbRelatorio")
            USE IN dbRelatorio
        ENDIF
        IF USED("crTmpSac")
            USE IN crTmpSac
        ENDIF
        IF USED("Tempo")
            USE IN Tempo
        ENDIF
        IF USED("cTempo1")
            USE IN cTempo1
        ENDIF
        IF USED("cTempo2")
            USE IN cTempo2
        ENDIF
        IF USED("cTempo3")
            USE IN cTempo3
        ENDIF
        IF USED("cTempo4")
            USE IN cTempo4
        ENDIF
        IF USED("cTempo5")
            USE IN cTempo5
        ENDIF
        IF USED("cTempo6")
            USE IN cTempo6
        ENDIF
        IF USED("crTotcSubClas")
            USE IN crTotcSubClas
        ENDIF
        IF USED("crTotalGeral")
            USE IN crTotalGeral
        ENDIF
        DODEFAULT()
    ENDPROC


    *--------------------------------------------------------------------------
    * GerarExcel - Exporta relatorio para arquivo ASCII (Excel) (Pattern #167 auto)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "SigAtCrt_" + ;
                                   STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                    REPORT FORM (gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio) ;
                        TO FILE (loc_cArquivo) NOCONSOLE ASCII
                    IF FILE(loc_cArquivo)
                        MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                    ENDIF
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

