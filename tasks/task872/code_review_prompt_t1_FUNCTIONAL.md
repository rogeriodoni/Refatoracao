# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (16)
- [METODO-INEXISTENTE] Metodo 'THIS.AcessoEmpresaValido()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterGruposSelecionados()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ValidarPreAcao()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_Grupos' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_SigRemcdSigCdCli' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.
- [LAYOUT-POSITION] Controle 'lbl_empresa' (parent: SIGREMCD): Top original=125 vs migrado 'lbl_4c_Lbl_empresa' Top=40 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'lbl_estoque' (parent: SIGREMCD): Top original=154 vs migrado 'lbl_4c_Lbl_estoque' Top=69 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'optSelecao' (parent: SIGREMCD): Top original=179 vs migrado 'obj_4c_OptSelecao' Top=5 (diff=174px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'optSelecao' (parent: SIGREMCD): Left original=233 vs migrado 'obj_4c_OptSelecao' Left=5 (diff=228px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'lbl_SNA' (parent: SIGREMCD): Top original=207 vs migrado 'lbl_4c_Lbl_SNA' Top=122 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label3' (parent: SIGREMCD): Top original=183 vs migrado 'lbl_4c_Label3' Top=98 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'lbl_vencimento_a' (parent: SIGREMCD): Top original=103 vs migrado 'lbl_4c_Lbl_vencimento_a' Top=18 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label2' (parent: SIGREMCD): Top original=100 vs migrado 'lbl_4c_Label2' Top=15 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'DesmarcarDisp' (parent: SIGREMCD): Top original=322 vs migrado 'cmd_4c_DesmarcarDisp' Top=237 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'MarcarDisp' (parent: SIGREMCD): Top original=282 vs migrado 'cmd_4c_DesmarcarDisp' Top=237 (diff=45px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label4' (parent: SIGREMCD): Top original=231 vs migrado 'lbl_4c_Label4' Top=146 (diff=85px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSIGREMCD.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (2262 linhas total):

*-- Linhas 6 a 202:
6: *
7: * FASE 3/8 - Form - Estrutura Base
8: *   * Propriedades visuais do form (Width=800, Height=450 - exato do original)
9: *   * Init() / InicializarForm() / Destroy()
10: *   * ConfigurarCabecalho()  (cabecalho escuro com titulo)
11: *   * ConfigurarBotoes()     (cmg_4c_Botoes: Visualizar/Imprimir/Email/Encerrar)
12: *   * ConfigurarPageFrame()  (PageFrame com 1 pagina - "Filtros")
13: * FASE 4/8 - Form - Grid e botoes de selecao na Page1 (equivalente da fase
14: *   CRUD "Grid + Botoes" - este form nao tem CRUD, a grade eh de SELECAO)
15: *   * ConfigurarPaginaLista() (lbl_4c_Label4 "Grupos :" + grd_4c_Dados +
16: *     cmd_4c_MarcarDisp/cmd_4c_DesmarcarDisp)
17: *   * CarregarGrupos() (carrega SigCdGcr via BO e vincula o grid)
18: *   * AlternarPagina() (funil unico de navegacao do pgf_4c_Paginas)
19: *   * MarcarDispClick() / DesmarcarDispClick() (Marcar/Desmarcar todos)
20: * FASE 5/8 - Form - Campos principais parte 1
21: *   * ConfigurarPaginaDados() (Label2/getDatai/lbl_vencimento_a/getDataf -
22: *     periodo; lbl_empresa/getCdEmpresa/getDsEmpresa - empresa;
23: *     lbl_estoque/getCdEstoque/getDsEstoque - conta; primeiros 10 dos 15
24: *     controles de filtro do SCX, por TabIndex. Os 5 restantes (Label3/
25: *     optSelecao, lbl_SNA/Op_SNT, chkUnificar) ficam para a Fase 6, junto com
26: *     os lookups fAcessoEmpresa/fAcessoContas e o gate When dos dois campos
27: *     de descricao
28: * FASE 6/8 - Form - Campos restantes e lookups
29: *   * ConfigurarPaginaDados() completo (Label3/optSelecao - Creditos/Debitos/
30: *     Ambos; lbl_SNA/Op_SNT - Sim/Nao/Ambos, Visible + legendas via
31: *     CarregarAcessoContabil/CarregarTitulosOpcaoSNT do BO; chkUnificar)
32: *   * ValidarDatai (ajusta getDataf quando Inicial > Final)
33: *   * ValidarCdEmpresa/ValidarDsEmpresa/AbrirBuscaEmpresa (substitui
34: *     fAcessoEmpresa - funcao legada nao portada, SigCdEmp.Cemps/Razas)
35: *   * ValidarCdEstoque/ValidarDsEstoque/AbrirBuscaEstoque (substitui
36: *     fAcessoContas - SigCdCli.IClis/RClis; NAO usa AcessoContas() direto,
37: *     que auto-popula com 1o match parcial - ver skill facessocontas_lookup_ux)
38: * FASE 7/8 - Form - Eventos principais
39: *   * BINDEVENT dos 4 Buttons do cmg_4c_Botoes (btnReport legado)
40: *   * BtnVisualizarClick / BtnImprimirClick / BtnExcelClick / BtnEncerrarClick
41: *   * ValidarPreAcao() (guard unico - as 4 checagens do btnReport.Click legado:
42: *     data inicial, data final, final < inicial e acesso a empresa)
43: *   * AcessoEmpresaValido() (modo CHECK de fAcessoEmpresa - nao portada)
44: *   * FormParaRelatorio() (funil unico de filtros da tela -> BO)
45: *   * ObterGruposSelecionados() (grade de selecao -> this_cGruposSelecionados)
46: *   * ExibirFalhaRelatorio() (guard !EMPTY contra modal de erro vazio)
47: * FASE 8/8 - Form - Eventos auxiliares e consolidacao final
48: *   * AtualizarEstadoOpcaoSNT() (fonte unica da regra de acesso CONTABIL:
49: *     Op_SNT/lbl_SNA Visible + Value = 3 quando oculto, como o legado assume)
50: *   * AplicarTitulosOpcaoSNT() (legendas Sim/Nao/Ambos vindas de SigCdPac)
51: *   * RepintarGradeGrupos() / MarcarTodosGrupos() (corpo unico do "Replace All
52: *     Marca / Go Top / Refresh" dos botoes Marcar/Desmarcar e do LimparCampos)
53: *   * AplicarGruposSelecionados() (inverso de ObterGruposSelecionados)
54: *   * LimparCampos() (defaults do Init legado + todos os grupos marcados)
55: *   * HabilitarCampos() (painel de filtros inteiro)
56: *   * CarregarLista() (recarrega acesso + legendas + grade de grupos)
57: *   * AjustarBotoesPorModo() (4 botoes do btnReport sempre habilitados)
58: *   * FormParaBO() / BOParaForm() (contrato CRUD <-> filtros do BO)
59: *   * BtnBuscarClick() / BtnSalvarClick() / BtnCancelarClick() (contrato CRUD)
60: *==============================================================================
61: 
62: DEFINE CLASS FormSIGREMCD AS FormBase
63: 
64:     *-- Dimensoes e aparencia (Width=800/Height=450 exatos do original)
65:     Height      = 450
66:     Width       = 800
67:     DataSession = 2
68:     ShowWindow  = 1
69:     WindowType  = 1
70:     AutoCenter  = .T.
71:     BorderStyle = 2
72:     ControlBox  = .F.
73:     MaxButton   = .F.
74:     MinButton   = .F.
75:     TitleBar    = 0
76:     ClipControls = .F.
77:     Themes      = .F.
78:     ShowTips    = .T.
79: 
80:     *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
81:     this_oRelatorio    = .NULL.
82:     this_cMensagemErro = ""
83: 
84:     *--------------------------------------------------------------------------
85:     * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
86:     *--------------------------------------------------------------------------
87:     PROCEDURE Init()
88:         RETURN DODEFAULT()
89:     ENDPROC
90: 
91:     *--------------------------------------------------------------------------
92:     * InicializarForm - Cria estrutura base do formulario de relatorio
93:     *   1. Define Caption / Picture (fundo)
94:     *   2. Cria SIGREMCDBO
95:     *   3. Monta cabecalho escuro + botoes do relatorio + PageFrame
96:     *--------------------------------------------------------------------------
97:     PROTECTED PROCEDURE InicializarForm()
98:         LOCAL loc_lSucesso, loc_lContinuar, loc_oErro
99:         loc_lSucesso   = .F.
100:         loc_lContinuar = .T.
101:         TRY
102:             THIS.Caption = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
103:                            "o de Conta Di" + CHR(225) + "rio"
104: 
105:             IF TYPE("gc_4c_CaminhoIcones") = "U"
106:                 gc_4c_CaminhoIcones = ""
107:             ENDIF
108:             THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
109: 
110:             *-- Instanciar BO de relatorio
111:             THIS.this_oRelatorio = CREATEOBJECT("SIGREMCDBO")
112:             IF VARTYPE(THIS.this_oRelatorio) != "O"
113:                 MsgErro("Erro ao criar SIGREMCDBO" + CHR(13) + ;
114:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
115:                 loc_lContinuar = .F.
116:             ENDIF
117: 
118:             IF loc_lContinuar
119:                 *-- Cabecalho escuro com titulo (equivalente a cntSombra)
120:                 THIS.ConfigurarCabecalho()
121: 
122:                 *-- Botoes do relatorio (Visualizar / Imprimir / Email / Encerrar)
123:                 THIS.ConfigurarBotoes()
124: 
125:                 *-- PageFrame com pagina de filtros
126:                 THIS.ConfigurarPageFrame()
127: 
128:                 *-- Carregar ANTES de ConfigurarPaginaDados: Op_SNT.Visible e as
129:                 *   legendas Sim/Nao/Ambos (SigCdPac) dependem destes valores
130:                 THIS.this_oRelatorio.CarregarAcessoContabil()
131:                 THIS.this_oRelatorio.CarregarTitulosOpcaoSNT()
132: 
133:                 *-- Campos de filtro: periodo / empresa / conta / selecao / opcao
134:                 THIS.ConfigurarPaginaDados()
135: 
136:                 *-- Grade de selecao de Grupos + botoes Marcar/Desmarcar Todos
137:                 THIS.ConfigurarPaginaLista()
138:                 THIS.CarregarGrupos()
139: 
140:                 *-- Ativa a pagina de filtros pelo funil unico de navegacao
141:                 THIS.AlternarPagina(1)
142: 
143:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
144:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
145: 
146:                 THIS.Visible = .T.
147:                 loc_lSucesso = .T.
148:             ENDIF
149:         CATCH TO loc_oErro
150:             THIS.this_cMensagemErro = loc_oErro.Message
151:             MsgErro(loc_oErro.Message + CHR(13) + ;
152:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
153:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
154:         ENDTRY
155:         RETURN loc_lSucesso
156:     ENDPROC
157: 
158:     *--------------------------------------------------------------------------
159:     * ConfigurarCabecalho - Container escuro superior com titulo do relatorio
160:     *   Equivalente ao cntSombra do frmrelatorio legado.
161:     *--------------------------------------------------------------------------
162:     PROTECTED PROCEDURE ConfigurarCabecalho()
163:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
164:         WITH THIS.cnt_4c_Cabecalho
165:             .Top         = 0
166:             .Left        = 0
167:             .Width       = THIS.Width
168:             .Height      = 80
169:             .BackStyle   = 1
170:             .BackColor   = RGB(100, 100, 100)
171:             .BorderWidth = 0
172:             .Visible     = .T.
173: 
174:             *-- Sombra deslocada 2px para efeito 3D do texto branco
175:             .AddObject("lbl_4c_Sombra", "Label")
176:             WITH .lbl_4c_Sombra
177:                 .Top       = 22
178:                 .Left      = 22
179:                 .Width     = THIS.Width
180:                 .Height    = 30
181:                 .Caption   = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
182:                              "o de Conta Di" + CHR(225) + "rio"
183:                 .FontName  = "Tahoma"
184:                 .FontSize  = 14
185:                 .FontBold  = .T.
186:                 .ForeColor = RGB(0, 0, 0)
187:                 .BackStyle = 0
188:                 .Visible   = .T.
189:             ENDWITH
190: 
191:             *-- Titulo em branco (sobre a sombra)
192:             .AddObject("lbl_4c_Titulo", "Label")
193:             WITH .lbl_4c_Titulo
194:                 .Top       = 20
195:                 .Left      = 20
196:                 .Width     = THIS.Width
197:                 .Height    = 30
198:                 .Caption   = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
199:                              "o de Conta Di" + CHR(225) + "rio"
200:                 .FontName  = "Tahoma"
201:                 .FontSize  = 14
202:                 .FontBold  = .T.

*-- Linhas 214 a 257:
214:     *   Canonico: Left=529, Buttons Width=65/Height=70, Lefts=5/71/137/203
215:     *   Eventos Click vinculados em fase posterior (Botao3 = "Arquivos Email").
216:     *--------------------------------------------------------------------------
217:     PROTECTED PROCEDURE ConfigurarBotoes()
218:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
219:         WITH THIS.cmg_4c_Botoes
220:             .Top           = 0
221:             .Left          = 529
222:             .Width         = 273
223:             .Height        = 80
224:             .ButtonCount   = 4
225:             .BackStyle     = 0
226:             .BorderStyle   = 0
227:             .BorderColor   = RGB(136, 189, 188)
228:             .SpecialEffect = 1
229:             .Themes        = .F.
230:             .Visible       = .T.
231: 
232:             *-- Visualiza (preview em tela)
233:             WITH .Buttons(1)
234:                 .Top             = 5
235:                 .Left            = 5
236:                 .Width           = 65
237:                 .Height          = 70
238:                 .Caption         = "Visualizar"
239:                 .FontName        = "Comic Sans MS"
240:                 .FontSize        = 8
241:                 .FontBold        = .T.
242:                 .FontItalic      = .T.
243:                 .BackColor       = RGB(255, 255, 255)
244:                 .ForeColor       = RGB(90, 90, 90)
245:                 .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
246:                 .PicturePosition = 13
247:                 .SpecialEffect   = 0
248:                 .MousePointer    = 15
249:                 .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
250:                 .Themes          = .F.
251:                 .Visible         = .T.
252:             ENDWITH
253: 
254:             *-- Imprime (impressora com dialogo)
255:             WITH .Buttons(2)
256:                 .Top             = 5
257:                 .Left            = 71

*-- Linhas 322 a 442:
322:         ENDWITH
323: 
324:         *-- Eventos principais (Fase 7): cada botao do CommandGroup tem o seu
325:         *   handler PUBLIC. BINDEVENT em Buttons(N) do grupo, nunca no grupo -
326:         *   o Click do grupo nao diz qual botao foi acionado sem ler .Value.
327:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
328:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
329:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
330:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
331:     ENDPROC
332: 
333:     *--------------------------------------------------------------------------
334:     * ConfigurarPageFrame - PageFrame com 1 pagina ("Filtros")
335:     *   Form REPORT FLAT: controles de filtro sao adicionados em Page1
336:     *   em fase posterior. Posicionado logo abaixo do cabecalho.
337:     *--------------------------------------------------------------------------
338:     PROTECTED PROCEDURE ConfigurarPageFrame()
339:         LOCAL loc_oPgf
340: 
341:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
342:         loc_oPgf = THIS.pgf_4c_Paginas
343: 
344:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
345:         loc_oPgf.PageCount = 1
346: 
347:         loc_oPgf.Top    = 85
348:         loc_oPgf.Left   = -1
349:         loc_oPgf.Width  = THIS.Width + 2
350:         loc_oPgf.Height = THIS.Height - 85
351:         loc_oPgf.Tabs   = .F.
352: 
353:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
354:         loc_oPgf.Page1.Caption   = "Filtros"
355:         loc_oPgf.Page1.FontName  = "Tahoma"
356:         loc_oPgf.Page1.FontSize  = 8
357:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
358:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
359:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)
360: 
361:         loc_oPgf.Visible    = .T.
362: 
363:         *-- A pagina ativa eh definida pelo funil THIS.AlternarPagina(1), que o
364:         *   InicializarForm chama depois de montar a grade (fonte unica).
365:     ENDPROC
366: 
367:     *--------------------------------------------------------------------------
368:     * ConfigurarPaginaDados - TODOS os campos de filtro do relatorio (15
369:     * controles do SCX, por TabIndex): Periodo (Label2/getDatai/
370:     * lbl_vencimento_a/getDataf), Empresa (lbl_empresa/getCdEmpresa/
371:     * getDsEmpresa), Conta (lbl_estoque/getCdEstoque/getDsEstoque), Selecao
372:     * (Label3/optSelecao), Unificar DB/CR (chkUnificar) e Opcao (lbl_SNA/
373:     * Op_SNT) - mais os lookups de Empresa/Conta e o ajuste de periodo.
374:     *
375:     * Posicoes: Top original do SCX - 85 (PageFrame.Top=85, regra CLAUDE.md
376:     * "REPORT ConfigurarPaginaLista - subtrair PageFrame.Top"), igual ao
377:     * tratamento ja aplicado em ConfigurarPaginaLista.
378:     *   Label2            Top=100 -> 15,  Left=189
379:     *   getDatai          Top=96  -> 11,  Left=237, Width=80,  Height=25
380:     *   lbl_vencimento_a  Top=103 -> 18,  Left=323
381:     *   getDataf          Top=96  -> 11,  Left=336, Width=80,  Height=25
382:     *   lbl_empresa       Top=125 -> 40,  Left=184, Width=50
383:     *   getCdEmpresa      Top=123 -> 38,  Left=237, Width=31,  Height=25
384:     *   getDsEmpresa      Top=123 -> 38,  Left=270, Width=290, Height=25
385:     *   lbl_estoque       Top=154 -> 69,  Left=196, Width=38
386:     *   getCdEstoque      Top=150 -> 65,  Left=237, Width=80,  Height=25
387:     *   getDsEstoque      Top=150 -> 65,  Left=319, Width=360, Height=25
388:     *
389:     * Labels sao classe "say" do legado (AutoSize=.T. no dump) - AutoSize eh
390:     * NO-OP em Label criado por AddObject (regra CLAUDE.md #23), entao aqui
391:     * AutoSize=.F. + Width/Height explicitos do dump (quando declarados) +
392:     * Alignment=0 reproduz fielmente o resultado do Form Designer legado.
393:     * lbl_vencimento_a nao declara Width/Height no dump (so Caption de 1
394:     * caractere) - usar caixa minima que caiba o texto.
395:     *
396:     * Os valores default (.Value) replicam o PROCEDURE Init do SCX legado:
397:     * getDataI/getDataF = DATE() (ambas, repetindo o legado), getCdEmpresa/
398:     * getDsEmpresa/getCdEstoque/getDsEstoque = SPACE(N) com N exato do Space()
399:     * do legado (3/40/10/40 - nao o MaxLength do dump, que eh so limite de
400:     * digitacao).
401:     *--------------------------------------------------------------------------
402:     PROTECTED PROCEDURE ConfigurarPaginaDados()
403:         LOCAL loc_oPagina
404:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
405: 
406:         *-- Label "Periodo :"
407:         loc_oPagina.AddObject("lbl_4c_Label2", "Label")
408:         WITH loc_oPagina.lbl_4c_Label2
409:             .Top       = 15
410:             .Left      = 189
411:             .AutoSize  = .F.
412:             .Width     = 45
413:             .Height    = 15
414:             .Alignment = 0
415:             .Caption   = "Per" + CHR(237) + "odo :"
416:             .FontName  = "Tahoma"
417:             .FontSize  = 8
418:             .ForeColor = RGB(90, 90, 90)
419:             .BackStyle = 0
420:             .Visible   = .T.
421:         ENDWITH
422: 
423:         *-- Data inicial (getDataI no legado - default DATE(), igual ao Init)
424:         loc_oPagina.AddObject("txt_4c_Datai", "TextBox")
425:         WITH loc_oPagina.txt_4c_Datai
426:             .Top       = 11
427:             .Left      = 237
428:             .Width     = 80
429:             .Height    = 25
430:             .Value     = DATE()
431:             .Format    = "K"
432:             .MaxLength = 10
433:             .FontName  = "Tahoma"
434:             .ForeColor = RGB(0, 0, 0)
435:             .Visible   = .T.
436:         ENDWITH
437: 
438:         *-- Label "a" (separador entre as duas datas - Caption de 1 char no SCX)
439:         loc_oPagina.AddObject("lbl_4c_Lbl_vencimento_a", "Label")
440:         WITH loc_oPagina.lbl_4c_Lbl_vencimento_a
441:             .Top       = 18
442:             .Left      = 323

*-- Linhas 502 a 548:
502: 
503:         *-- Descricao da empresa (getDsEmpresa no legado - default SPACE(40)).
504:         *   O dump NAO declara ReadOnly: o campo eh EDITAVEL (o usuario acha a
505:         *   empresa digitando a RAZAO SOCIAL). O gate de entrada ("PROCEDURE
506:         *   When / Return Empty(ThisForm.getCdEmpresa.Value)") e o lookup
507:         *   reverso ("PROCEDURE Valid / fAcessoEmpresa(Usuar, (D), ...)") sao
508:         *   implementados em ValidarDsEmpresa (BINDEVENT KeyPress, no fim deste
509:         *   metodo) - NAO trocar por ReadOnly = .T., que bloquearia de vez a
510:         *   busca por nome que o legado oferece (PILAR 1)
511:         loc_oPagina.AddObject("txt_4c_DsEmpresa", "TextBox")
512:         WITH loc_oPagina.txt_4c_DsEmpresa
513:             .Top       = 38
514:             .Left      = 270
515:             .Width     = 290
516:             .Height    = 25
517:             .Value     = SPACE(40)
518:             .Format    = "K"
519:             .MaxLength = 40
520:             .FontName  = "Tahoma"
521:             .ForeColor = RGB(0, 0, 0)
522:             .Visible   = .T.
523:         ENDWITH
524: 
525:         *-- Label "Conta :"
526:         loc_oPagina.AddObject("lbl_4c_Lbl_estoque", "Label")
527:         WITH loc_oPagina.lbl_4c_Lbl_estoque
528:             .Top       = 69
529:             .Left      = 196
530:             .AutoSize  = .F.
531:             .Width     = 38
532:             .Height    = 15
533:             .Alignment = 0
534:             .Caption   = "Conta :"
535:             .FontName  = "Tahoma"
536:             .FontSize  = 8
537:             .ForeColor = RGB(90, 90, 90)
538:             .BackStyle = 0
539:             .Visible   = .T.
540:         ENDWITH
541: 
542:         *-- Codigo da conta (getCdEstoque no legado - default SPACE(10))
543:         loc_oPagina.AddObject("txt_4c_CdEstoque", "TextBox")
544:         WITH loc_oPagina.txt_4c_CdEstoque
545:             .Top           = 65
546:             .Left          = 237
547:             .Width         = 80
548:             .Height        = 25

*-- Linhas 562 a 644:
562:         *-- Descricao da conta (getDsEstoque no legado - default SPACE(40),
563:         *   MaxLength 50 conforme o dump). O dump NAO declara ReadOnly: o campo
564:         *   eh EDITAVEL (o usuario acha a conta digitando a DESCRICAO). O gate
565:         *   de entrada ("PROCEDURE When / Return
566:         *   Empty(ThisForm.getCdEstoque.Value)") e o lookup reverso
567:         *   ("PROCEDURE Valid / fAcessoContas(Usuar,,(D), ...)") sao
568:         *   implementados em ValidarDsEstoque (BINDEVENT KeyPress, no fim deste
569:         *   metodo) - NAO trocar por ReadOnly = .T.
570:         loc_oPagina.AddObject("txt_4c_DsEstoque", "TextBox")
571:         WITH loc_oPagina.txt_4c_DsEstoque
572:             .Top       = 65
573:             .Left      = 319
574:             .Width     = 360
575:             .Height    = 25
576:             .Value     = SPACE(40)
577:             .Format    = "K"
578:             .MaxLength = 50
579:             .FontName  = "Tahoma"
580:             .ForeColor = RGB(0, 0, 0)
581:             .Visible   = .T.
582:         ENDWITH
583: 
584:         *-- Label "Selecao :"
585:         loc_oPagina.AddObject("lbl_4c_Label3", "Label")
586:         WITH loc_oPagina.lbl_4c_Label3
587:             .Top       = 98
588:             .Left      = 188
589:             .AutoSize  = .F.
590:             .Width     = 46
591:             .Height    = 15
592:             .Alignment = 0
593:             .Caption   = "Sele" + CHR(231) + CHR(227) + "o :"
594:             .FontName  = "Tahoma"
595:             .FontSize  = 8
596:             .ForeColor = RGB(90, 90, 90)
597:             .BackStyle = 0
598:             .Visible   = .T.
599:         ENDWITH
600: 
601:         *-- optSelecao (Creditos/Debitos/Ambos) - ControlSource NUMERICO,
602:         *   Value = indice 1-based (regra CLAUDE.md #188): Option1=Creditos,
603:         *   Option2=Debitos, Option3=Ambos(default, Value=1 no SCX legado)
604:         loc_oPagina.AddObject("obj_4c_OptSelecao", "OptionGroup")
605:         WITH loc_oPagina.obj_4c_OptSelecao
606:             .Top         = 94
607:             .Left        = 233
608:             .Width       = 249
609:             .Height      = 27
610:             .ButtonCount = 3
611:             .BackStyle   = 0
612:             .BorderStyle = 0
613:             .Value       = 3
614:             .Visible     = .T.
615: 
616:             WITH .Buttons(1)
617:                 .Caption   = "Cr" + CHR(233) + "ditos"
618:                 .Top       = 5
619:                 .Left      = 5
620:                 .Width     = 63
621:                 .Height    = 17
622:                 .AutoSize  = .F.
623:                 .FontName  = "Comic Sans MS"
624:                 .FontSize  = 8
625:                 .BackStyle = 0
626:                 .ForeColor = RGB(90, 90, 90)
627:             ENDWITH
628:             WITH .Buttons(2)
629:                 .Caption   = "D" + CHR(233) + "bitos"
630:                 .Top       = 5
631:                 .Left      = 79
632:                 .Width     = 64
633:                 .Height    = 17
634:                 .AutoSize  = .F.
635:                 .FontName  = "Comic Sans MS"
636:                 .FontSize  = 8
637:                 .BackStyle = 0
638:                 .ForeColor = RGB(90, 90, 90)
639:             ENDWITH
640:             WITH .Buttons(3)
641:                 .Caption   = "Ambos"
642:                 .Top       = 5
643:                 .Left      = 162
644:                 .Width     = 58

*-- Linhas 670 a 733:
670: 
671:         *-- Label "Opcao :" - Visible segue fChecaAcesso(form,'CONTABIL')
672:         *   (THIS.this_oRelatorio.this_lOpSntVisivel, ja carregado em
673:         *   InicializarForm via CarregarAcessoContabil ANTES deste metodo)
674:         loc_oPagina.AddObject("lbl_4c_Lbl_SNA", "Label")
675:         WITH loc_oPagina.lbl_4c_Lbl_SNA
676:             .Top       = 122
677:             .Left      = 194
678:             .AutoSize  = .F.
679:             .Width     = 40
680:             .Height    = 15
681:             .Alignment = 0
682:             .Caption   = "Op" + CHR(231) + CHR(227) + "o :"
683:             .FontName  = "Tahoma"
684:             .FontSize  = 8
685:             .ForeColor = RGB(90, 90, 90)
686:             .BackStyle = 0
687:             .Visible   = THIS.this_oRelatorio.this_lOpSntVisivel
688:         ENDWITH
689: 
690:         *-- Op_SNT (Sim/Nao/Ambos - NFs em branco) - legendas vem de
691:         *   SigCdPac.TitOpcS/TitOpcN/TitOpcA (CarregarTitulosOpcaoSNT), com
692:         *   fallback "Sim"/"Nao"/"Ambos" ja aplicado no BO. Visible idem label.
693:         loc_oPagina.AddObject("obj_4c_OpSnt", "OptionGroup")
694:         WITH loc_oPagina.obj_4c_OpSnt
695:             .Top         = 118
696:             .Left        = 233
697:             .Width       = 261
698:             .Height      = 27
699:             .ButtonCount = 3
700:             .BackStyle   = 0
701:             .BorderStyle = 0
702:             .Value       = 3
703:             .Visible     = THIS.this_oRelatorio.this_lOpSntVisivel
704: 
705:             WITH .Buttons(1)
706:                 .Caption   = THIS.this_oRelatorio.this_cTituloOpcaoSim
707:                 .Top       = 5
708:                 .Left      = 5
709:                 .Width     = 34
710:                 .Height    = 15
711:                 .AutoSize  = .T.
712:                 .FontName  = "Comic Sans MS"
713:                 .FontSize  = 8
714:                 .BackStyle = 0
715:                 .ForeColor = RGB(90, 90, 90)
716:             ENDWITH
717:             WITH .Buttons(2)
718:                 .Caption   = THIS.this_oRelatorio.this_cTituloOpcaoNao
719:                 .Top       = 5
720:                 .Left      = 80
721:                 .Width     = 37
722:                 .Height    = 15
723:                 .AutoSize  = .T.
724:                 .FontName  = "Comic Sans MS"
725:                 .FontSize  = 8
726:                 .BackStyle = 0
727:                 .ForeColor = RGB(90, 90, 90)
728:             ENDWITH
729:             WITH .Buttons(3)
730:                 .Caption   = THIS.this_oRelatorio.this_cTituloOpcaoAmbos
731:                 .Top       = 5
732:                 .Left      = 162
733:                 .Width     = 50

*-- Linhas 741 a 934:
741:             ENDWITH
742:         ENDWITH
743: 
744:         *-- Lookups (BINDEVENT em KeyPress, nunca em "Valid" - regra CLAUDE.md
745:         *   #3/#47). getDatai.Valid (ajusta getDataf) tambem via KeyPress.
746:         BINDEVENT(loc_oPagina.txt_4c_Datai,     "KeyPress", THIS, "ValidarDatai")
747:         BINDEVENT(loc_oPagina.txt_4c_CdEmpresa, "KeyPress", THIS, "ValidarCdEmpresa")
748:         BINDEVENT(loc_oPagina.txt_4c_DsEmpresa, "KeyPress", THIS, "ValidarDsEmpresa")
749:         BINDEVENT(loc_oPagina.txt_4c_CdEstoque, "KeyPress", THIS, "ValidarCdEstoque")
750:         BINDEVENT(loc_oPagina.txt_4c_DsEstoque, "KeyPress", THIS, "ValidarDsEstoque")
751:     ENDPROC
752: 
753:     *--------------------------------------------------------------------------
754:     * ValidarDatai - KeyPress em txt_4c_Datai (equivalente ao Valid legado:
755:     *   ThisForm.getDataf.Value = Iif(This.Value>getDataf.Value, This.Value, getDataf.Value)
756:     * Sem lookup - so normaliza a Data Final quando a Inicial for maior.
757:     *--------------------------------------------------------------------------
758:     PROCEDURE ValidarDatai(par_nKeyCode, par_nShiftAltCtrl)
759:         LOCAL loc_oPagina
760:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
761:             RETURN
762:         ENDIF
763:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
764:         IF loc_oPagina.txt_4c_Datai.Value > loc_oPagina.txt_4c_Dataf.Value
765:             loc_oPagina.txt_4c_Dataf.Value = loc_oPagina.txt_4c_Datai.Value
766:             loc_oPagina.txt_4c_Dataf.Refresh
767:         ENDIF
768:     ENDPROC
769: 
770:     *--------------------------------------------------------------------------
771:     * ValidarCdEmpresa - KeyPress em txt_4c_CdEmpresa (equivalente ao Valid
772:     *   legado: fAcessoEmpresa(Usuar, 'C', This.Value, GetCdEmpresa, GetDsEmpresa))
773:     *   Enter/Tab -> SQL exato em SigCdEmp.Cemps; hit preenche DsEmpresa,
774:     *   miss abre picker. F4 -> abre picker direto. Campo opcional: vazio
775:     *   so limpa a descricao (regra CLAUDE.md #50 - nunca travar o campo).
776:     *--------------------------------------------------------------------------
777:     PROCEDURE ValidarCdEmpresa(par_nKeyCode, par_nShiftAltCtrl)
778:         LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro
779: 
780:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
781: 
782:         IF par_nKeyCode = 115
783:             THIS.AbrirBuscaEmpresa()
784:             RETURN
785:         ENDIF
786: 
787:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
788:             RETURN
789:         ENDIF
790: 
791:         loc_cVal = ALLTRIM(loc_oPagina.txt_4c_CdEmpresa.Value)
792:         IF EMPTY(loc_cVal)
793:             loc_oPagina.txt_4c_DsEmpresa.Value = SPACE(40)
794:             loc_oPagina.txt_4c_DsEmpresa.Refresh
795:             RETURN
796:         ENDIF
797: 
798:         TRY
799:             loc_nResult = SQLEXEC(gnConnHandle, ;
800:                 "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cVal), ;
801:                 "cursor_4c_EmpresaVal")
802:             IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
803:                 SELECT cursor_4c_EmpresaVal
804:                 loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
805:                 loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
806:             ELSE
807:                 THIS.AbrirBuscaEmpresa()
808:             ENDIF
809:             IF USED("cursor_4c_EmpresaVal")
810:                 USE IN cursor_4c_EmpresaVal
811:             ENDIF
812:         CATCH TO loc_oErro
813:             MsgErro(loc_oErro.Message, "Erro")
814:         ENDTRY
815:         loc_oPagina.txt_4c_CdEmpresa.Refresh
816:         loc_oPagina.txt_4c_DsEmpresa.Refresh
817:     ENDPROC
818: 
819:     *--------------------------------------------------------------------------
820:     * AbrirBuscaEmpresa - Picker por Cemps/Razas em SigCdEmp (substitui o modo
821:     *   LOOKUP de fAcessoEmpresa - funcao nao portada, ver skill #110/#217).
822:     *--------------------------------------------------------------------------
823:     PROCEDURE AbrirBuscaEmpresa()
824:         LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro
825: 
826:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
827:         loc_cValor  = ALLTRIM(loc_oPagina.txt_4c_CdEmpresa.Value)
828:         loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Empresa"
829: 
830:         IF USED("cursor_4c_BuscaEmpresa")
831:             USE IN cursor_4c_BuscaEmpresa
832:         ENDIF
833: 
834:         loc_lProsseguir = .T.
835:         TRY
836:             IF EMPTY(loc_cValor)
837:                 loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps"
838:             ELSE
839:                 loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp " + ;
840:                            "WHERE Cemps LIKE " + EscaparSQL(loc_cValor + "%") + ;
841:                            " OR RTRIM(Razas) LIKE " + EscaparSQL(loc_cValor + "%") + ;
842:                            " ORDER BY Cemps"
843:             ENDIF
844:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEmpresa")
845: 
846:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0) ;
847:                     AND !EMPTY(loc_cValor)
848:                 IF USED("cursor_4c_BuscaEmpresa")
849:                     USE IN cursor_4c_BuscaEmpresa
850:                 ENDIF
851:                 loc_nResult = SQLEXEC(gnConnHandle, ;
852:                     "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps", "cursor_4c_BuscaEmpresa")
853:             ENDIF
854: 
855:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0
856:                 loc_lProsseguir = .F.
857:             ENDIF
858: 
859:             IF loc_lProsseguir
860:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
861:                 IF VARTYPE(loc_oBusca) = "O"
862:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEmpresa"
863:                     loc_oBusca.this_cTitulo        = loc_cTitulo
864:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
865:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
866:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
867:                     loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
868:                     loc_oBusca.Show()
869:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpresa")
870:                         SELECT cursor_4c_BuscaEmpresa
871:                         loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Cemps)
872:                         loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Razas)
873:                     ENDIF
874:                     loc_oBusca.Release()
875:                 ENDIF
876:             ENDIF
877:         CATCH TO loc_oErro
878:             MsgErro(loc_oErro.Message, "Erro")
879:         ENDTRY
880: 
881:         IF USED("cursor_4c_BuscaEmpresa")
882:             USE IN cursor_4c_BuscaEmpresa
883:         ENDIF
884:         loc_oPagina.txt_4c_CdEmpresa.Refresh
885:         loc_oPagina.txt_4c_DsEmpresa.Refresh
886:     ENDPROC
887: 
888:     *--------------------------------------------------------------------------
889:     * ValidarDsEmpresa - KeyPress em txt_4c_DsEmpresa (equivalente ao Valid
890:     *   legado: fAcessoEmpresa(Usuar, 'D', This.Value, GetCdEmpresa, GetDsEmpresa))
891:     *   Gate do When legado ("Return Empty(getCdEmpresa.Value)"): so processa
892:     *   quando o Codigo ainda estiver vazio - senao o campo eh so EXIBICAO.
893:     *--------------------------------------------------------------------------
894:     PROCEDURE ValidarDsEmpresa(par_nKeyCode, par_nShiftAltCtrl)
895:         LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro
896: 
897:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
898: 
899:         IF !EMPTY(ALLTRIM(loc_oPagina.txt_4c_CdEmpresa.Value))
900:             RETURN
901:         ENDIF
902: 
903:         IF par_nKeyCode = 115
904:             THIS.AbrirBuscaEmpresa()
905:             RETURN
906:         ENDIF
907: 
908:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
909:             RETURN
910:         ENDIF
911: 
912:         loc_cVal = ALLTRIM(loc_oPagina.txt_4c_DsEmpresa.Value)
913:         IF EMPTY(loc_cVal)
914:             loc_oPagina.txt_4c_CdEmpresa.Value = SPACE(3)
915:             loc_oPagina.txt_4c_CdEmpresa.Refresh
916:             RETURN
917:         ENDIF
918: 
919:         TRY
920:             loc_nResult = SQLEXEC(gnConnHandle, ;
921:                 "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE RTRIM(Razas) = " + EscaparSQL(loc_cVal), ;
922:                 "cursor_4c_EmpresaVal")
923:             IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
924:                 SELECT cursor_4c_EmpresaVal
925:                 loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
926:                 loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
927:             ELSE
928:                 THIS.AbrirBuscaEmpresa()
929:             ENDIF
930:             IF USED("cursor_4c_EmpresaVal")
931:                 USE IN cursor_4c_EmpresaVal
932:             ENDIF
933:         CATCH TO loc_oErro
934:             MsgErro(loc_oErro.Message, "Erro")

*-- Linhas 946 a 1177:
946:     *   facessocontas_lookup_ux - auto-popula com o 1o match parcial); SQL
947:     *   proprio com match exato + picker com LIKE prefix, como fAcessoEmpresa.
948:     *--------------------------------------------------------------------------
949:     PROCEDURE ValidarCdEstoque(par_nKeyCode, par_nShiftAltCtrl)
950:         LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro
951: 
952:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
953: 
954:         IF par_nKeyCode = 115
955:             THIS.AbrirBuscaEstoque()
956:             RETURN
957:         ENDIF
958: 
959:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
960:             RETURN
961:         ENDIF
962: 
963:         loc_cVal = ALLTRIM(loc_oPagina.txt_4c_CdEstoque.Value)
964:         IF EMPTY(loc_cVal)
965:             loc_oPagina.txt_4c_DsEstoque.Value = SPACE(40)
966:             loc_oPagina.txt_4c_DsEstoque.Refresh
967:             RETURN
968:         ENDIF
969: 
970:         TRY
971:             loc_nResult = SQLEXEC(gnConnHandle, ;
972:                 "SELECT TOP 1 IClis, RClis FROM SigCdCli WHERE IClis = " + EscaparSQL(loc_cVal), ;
973:                 "cursor_4c_EstoqueVal")
974:             IF loc_nResult > 0 AND USED("cursor_4c_EstoqueVal") AND !EOF("cursor_4c_EstoqueVal")
975:                 SELECT cursor_4c_EstoqueVal
976:                 loc_oPagina.txt_4c_CdEstoque.Value = ALLTRIM(cursor_4c_EstoqueVal.IClis)
977:                 loc_oPagina.txt_4c_DsEstoque.Value = ALLTRIM(cursor_4c_EstoqueVal.RClis)
978:             ELSE
979:                 THIS.AbrirBuscaEstoque()
980:             ENDIF
981:             IF USED("cursor_4c_EstoqueVal")
982:                 USE IN cursor_4c_EstoqueVal
983:             ENDIF
984:         CATCH TO loc_oErro
985:             MsgErro(loc_oErro.Message, "Erro")
986:         ENDTRY
987:         loc_oPagina.txt_4c_CdEstoque.Refresh
988:         loc_oPagina.txt_4c_DsEstoque.Refresh
989:     ENDPROC
990: 
991:     *--------------------------------------------------------------------------
992:     * AbrirBuscaEstoque - Picker por IClis/RClis em SigCdCli (F4 direto).
993:     *--------------------------------------------------------------------------
994:     PROCEDURE AbrirBuscaEstoque()
995:         LOCAL loc_oPagina, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, loc_lProsseguir, loc_oErro
996: 
997:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
998:         loc_cValor  = ALLTRIM(loc_oPagina.txt_4c_CdEstoque.Value)
999:         IF EMPTY(loc_cValor)
1000:             loc_cValor = ALLTRIM(loc_oPagina.txt_4c_DsEstoque.Value)
1001:         ENDIF
1002:         loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Conta"
1003: 
1004:         IF USED("cursor_4c_BuscaEstoque")
1005:             USE IN cursor_4c_BuscaEstoque
1006:         ENDIF
1007: 
1008:         loc_lProsseguir = .T.
1009:         TRY
1010:             IF EMPTY(loc_cValor)
1011:                 loc_cSQL = "SELECT IClis, RClis FROM SigCdCli ORDER BY IClis"
1012:             ELSE
1013:                 loc_cSQL = "SELECT IClis, RClis FROM SigCdCli " + ;
1014:                            "WHERE IClis LIKE " + EscaparSQL(loc_cValor + "%") + ;
1015:                            " OR RTRIM(RClis) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1016:                            " ORDER BY IClis"
1017:             ENDIF
1018:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEstoque")
1019: 
1020:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0) ;
1021:                     AND !EMPTY(loc_cValor)
1022:                 IF USED("cursor_4c_BuscaEstoque")
1023:                     USE IN cursor_4c_BuscaEstoque
1024:                 ENDIF
1025:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1026:                     "SELECT IClis, RClis FROM SigCdCli ORDER BY IClis", "cursor_4c_BuscaEstoque")
1027:             ENDIF
1028: 
1029:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0
1030:                 loc_lProsseguir = .F.
1031:             ENDIF
1032: 
1033:             IF loc_lProsseguir
1034:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1035:                 IF VARTYPE(loc_oBusca) = "O"
1036:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEstoque"
1037:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1038:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1039:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1040:                     loc_oBusca.mAddColuna("IClis", "", "C" + CHR(243) + "digo")
1041:                     loc_oBusca.mAddColuna("RClis", "", "Nome")
1042:                     loc_oBusca.Show()
1043:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEstoque")
1044:                         SELECT cursor_4c_BuscaEstoque
1045:                         loc_oPagina.txt_4c_CdEstoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.IClis)
1046:                         loc_oPagina.txt_4c_DsEstoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.RClis)
1047:                     ENDIF
1048:                     loc_oBusca.Release()
1049:                 ENDIF
1050:             ENDIF
1051:         CATCH TO loc_oErro
1052:             MsgErro(loc_oErro.Message, "Erro")
1053:         ENDTRY
1054: 
1055:         IF USED("cursor_4c_BuscaEstoque")
1056:             USE IN cursor_4c_BuscaEstoque
1057:         ENDIF
1058:         loc_oPagina.txt_4c_CdEstoque.Refresh
1059:         loc_oPagina.txt_4c_DsEstoque.Refresh
1060:     ENDPROC
1061: 
1062:     *--------------------------------------------------------------------------
1063:     * ValidarDsEstoque - KeyPress em txt_4c_DsEstoque (equivalente ao Valid
1064:     *   legado: fAcessoContas(Usuar,,'D',This.Value,GetCdEstoque,GetDsEstoque))
1065:     *   Gate do When legado: so processa quando o Codigo ainda estiver vazio.
1066:     *--------------------------------------------------------------------------
1067:     PROCEDURE ValidarDsEstoque(par_nKeyCode, par_nShiftAltCtrl)
1068:         LOCAL loc_oPagina, loc_cVal, loc_nResult, loc_oErro
1069: 
1070:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1071: 
1072:         IF !EMPTY(ALLTRIM(loc_oPagina.txt_4c_CdEstoque.Value))
1073:             RETURN
1074:         ENDIF
1075: 
1076:         IF par_nKeyCode = 115
1077:             THIS.AbrirBuscaEstoque()
1078:             RETURN
1079:         ENDIF
1080: 
1081:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
1082:             RETURN
1083:         ENDIF
1084: 
1085:         loc_cVal = ALLTRIM(loc_oPagina.txt_4c_DsEstoque.Value)
1086:         IF EMPTY(loc_cVal)
1087:             loc_oPagina.txt_4c_CdEstoque.Value = SPACE(10)
1088:             loc_oPagina.txt_4c_CdEstoque.Refresh
1089:             RETURN
1090:         ENDIF
1091: 
1092:         TRY
1093:             loc_nResult = SQLEXEC(gnConnHandle, ;
1094:                 "SELECT TOP 1 IClis, RClis FROM SigCdCli WHERE RTRIM(RClis) = " + EscaparSQL(loc_cVal), ;
1095:                 "cursor_4c_EstoqueVal")
1096:             IF loc_nResult > 0 AND USED("cursor_4c_EstoqueVal") AND !EOF("cursor_4c_EstoqueVal")
1097:                 SELECT cursor_4c_EstoqueVal
1098:                 loc_oPagina.txt_4c_CdEstoque.Value = ALLTRIM(cursor_4c_EstoqueVal.IClis)
1099:                 loc_oPagina.txt_4c_DsEstoque.Value = ALLTRIM(cursor_4c_EstoqueVal.RClis)
1100:             ELSE
1101:                 THIS.AbrirBuscaEstoque()
1102:             ENDIF
1103:             IF USED("cursor_4c_EstoqueVal")
1104:                 USE IN cursor_4c_EstoqueVal
1105:             ENDIF
1106:         CATCH TO loc_oErro
1107:             MsgErro(loc_oErro.Message, "Erro")
1108:         ENDTRY
1109:         loc_oPagina.txt_4c_CdEstoque.Refresh
1110:         loc_oPagina.txt_4c_DsEstoque.Refresh
1111:     ENDPROC
1112: 
1113:     *--------------------------------------------------------------------------
1114:     * ConfigurarPaginaLista - Grade de selecao de Grupos (grd_4c_Dados) e os
1115:     * botoes Marcar/Desmarcar Todos (cmd_4c_MarcarDisp/cmd_4c_DesmarcarDisp).
1116:     * Equivalente, neste form de RELATORIO, a fase CRUD "Grid + Botoes" - nao
1117:     * ha CRUD aqui, a grade serve para o usuario ESCOLHER quais grupos entram
1118:     * no relatorio (coluna Marca, Column1, com CheckBox).
1119:     *
1120:     * Posicoes: Top original do SCX - 85 (PageFrame.Top=85, regra CLAUDE.md
1121:     * "REPORT ConfigurarPaginaLista - subtrair PageFrame.Top").
1122:     *   Label4         Top=231 -> 146, Left=191
1123:     *   grdGrupos      Top=234 -> 149, Left=237, Width=278, Height=184
1124:     *   MarcarDisp     Top=282 -> 197, Left=523, Width=40,  Height=40
1125:     *   DesmarcarDisp  Top=322 -> 237, Left=523, Width=40,  Height=40
1126:     *
1127:     * A Column2/Column3 (Codigos/Descrs) sao somente leitura - no legado o
1128:     * Text1 das duas tem "PROCEDURE When / Return .f." (nunca entra em
1129:     * edicao); aqui o mesmo efeito vem de Column.ReadOnly = .T. A Column1
1130:     * (Marca) fica editavel via CheckBox (CurrentControl), sem overrides no
1131:     * legado - o toggle nativo do VFP9 ja funciona com ControlSource numerico
1132:     * + Sparse=.F. + ReadOnly=.F.
1133:     *
1134:     * O ControlSource/RecordSource sao vinculados depois, em CarregarGrupos,
1135:     * porque o cursor ainda nao existe aqui (regra CLAUDE.md #41).
1136:     *--------------------------------------------------------------------------
1137:     PROTECTED PROCEDURE ConfigurarPaginaLista()
1138:         LOCAL loc_oPagina
1139:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1140: 
1141:         *-- Label "Grupos :" - o SCX declara AutoSize = .T. COM Width/Height
1142:         *   (43 x 15, ja calculados pelo Form Designer). AutoSize eh NO-OP em
1143:         *   Label criado por AddObject (regra CLAUDE.md #23): sem Width/Height
1144:         *   explicitos a caixa ficaria nos 100 do default e invadiria a area da
1145:         *   grade (191 + 100 = 291 > grd.Left = 237). Por isso AutoSize = .F. +
1146:         *   os valores do dump - eh reproducao fiel, nao desvio do PILAR 1.
1147:         loc_oPagina.AddObject("lbl_4c_Label4", "Label")
1148:         WITH loc_oPagina.lbl_4c_Label4
1149:             .Top       = 146
1150:             .Left      = 191
1151:             .AutoSize  = .F.
1152:             .Width     = 43
1153:             .Height    = 15
1154:             .Alignment = 0
1155:             .Caption   = "Grupos :"
1156:             .FontName  = "Tahoma"
1157:             .FontSize  = 8
1158:             .ForeColor = RGB(90, 90, 90)
1159:             .BackStyle = 0
1160:             .Visible   = .T.
1161:         ENDWITH
1162: 
1163:         *-- Grade de selecao (ColumnCount=3: Marca/Codigos/Descrs)
1164:         loc_oPagina.AddObject("grd_4c_Dados", "Grid")
1165:         WITH loc_oPagina.grd_4c_Dados
1166:             .Top                = 149
1167:             .Left               = 237
1168:             .Width              = 278
1169:             .Height             = 184
1170:             .ColumnCount        = 3
1171:             .FontName           = "Tahoma"
1172:             .FontSize           = 8
1173:             .ForeColor          = RGB(90, 90, 90)
1174:             .BackColor          = RGB(255, 255, 255)
1175:             .GridLineColor      = RGB(238, 238, 238)
1176:             .HighlightBackColor = RGB(255, 255, 255)
1177:             .HighlightForeColor = RGB(15, 41, 104)

*-- Linhas 1261 a 1354:
1261:             .MousePointer = 15
1262:             .Visible      = .T.
1263:         ENDWITH
1264:         BINDEVENT(loc_oPagina.cmd_4c_MarcarDisp, "Click", THIS, "MarcarDispClick")
1265: 
1266:         *-- Botao Desmarcar Todos (icone fiel ao legado: geral_pasta_26.jpg)
1267:         loc_oPagina.AddObject("cmd_4c_DesmarcarDisp", "CommandButton")
1268:         WITH loc_oPagina.cmd_4c_DesmarcarDisp
1269:             .Top          = 237
1270:             .Left         = 523
1271:             .Width        = 40
1272:             .Height       = 40
1273:             .Caption      = ""
1274:             .WordWrap     = .T.
1275:             .Picture      = gc_4c_CaminhoIcones + "geral_pasta_26.jpg"
1276:             .ToolTipText  = "Desmarcar Todos os Grupos"
1277:             .FontName     = "Verdana"
1278:             .FontSize     = 8
1279:             .ForeColor    = RGB(36, 84, 155)
1280:             .BackColor    = RGB(255, 255, 255)
1281:             .Themes       = .F.
1282:             .SpecialEffect = 0
1283:             .MousePointer = 15
1284:             .Visible      = .T.
1285:         ENDWITH
1286:         BINDEVENT(loc_oPagina.cmd_4c_DesmarcarDisp, "Click", THIS, "DesmarcarDispClick")
1287:     ENDPROC
1288: 
1289:     *--------------------------------------------------------------------------
1290:     * CarregarGrupos - Popula o cursor de grupos (SigCdGcr.TpCads=2) via BO e
1291:     * vincula o grid grd_4c_Dados.
1292:     *
1293:     * SQLEXEC produz cursor SOMENTE LEITURA (regra CLAUDE.md #184); como a
1294:     * Column1 precisa de REPLACE (toggle do CheckBox) e os botoes Marcar/
1295:     * Desmarcar Todos fazem REPLACE ALL, o cursor do BO (cursor_4c_SigRemcd
1296:     * Grupos) eh convertido aqui para cursor_4c_Grupos READWRITE antes do
1297:     * bind - sem alterar o BO, que permanece somente-leitura por padrao.
1298:     *
1299:     * Em modo de validacao de UI (gb_4c_ValidandoUI), evita o SQLEXEC e cria
1300:     * um cursor vazio com a mesma estrutura (regra "Connection handle is
1301:     * invalid" - Problema 4 do FORMCOR_LICOES).
1302:     *--------------------------------------------------------------------------
1303:     PROTECTED PROCEDURE CarregarGrupos()
1304:         LOCAL loc_oGrid, loc_lSucesso
1305:         loc_lSucesso = .F.
1306: 
1307:         IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
1308:             IF !USED("cursor_4c_Grupos")
1309:                 CREATE CURSOR cursor_4c_Grupos (marca N(1), codigos C(10), descrs C(40))
1310:             ENDIF
1311:             loc_lSucesso = .T.
1312:         ELSE
1313:             IF VARTYPE(THIS.this_oRelatorio) = "O" AND THIS.this_oRelatorio.CarregarGruposEstoque()
1314:                 IF USED("cursor_4c_Grupos")
1315:                     USE IN cursor_4c_Grupos
1316:                 ENDIF
1317:                 SELECT * FROM cursor_4c_SigRemcdGrupos INTO CURSOR cursor_4c_Grupos READWRITE
1318:                 IF USED("cursor_4c_SigRemcdGrupos")
1319:                     USE IN cursor_4c_SigRemcdGrupos
1320:                 ENDIF
1321:                 loc_lSucesso = .T.
1322:             ELSE
1323:                 IF VARTYPE(THIS.this_oRelatorio) = "O"
1324:                     IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
1325:                     MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Grupos")
1326:                     ENDIF
1327:                 ENDIF
1328:             ENDIF
1329:         ENDIF
1330: 
1331:         IF loc_lSucesso AND USED("cursor_4c_Grupos")
1332:             loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Dados
1333: 
1334:             loc_oGrid.RecordSource = ""
1335:             loc_oGrid.ColumnCount = 3
1336:             loc_oGrid.RecordSource = "cursor_4c_Grupos"
1337:             loc_oGrid.Column1.ControlSource = "cursor_4c_Grupos.marca"
1338:             loc_oGrid.Column2.ControlSource = "cursor_4c_Grupos.codigos"
1339:             loc_oGrid.Column3.ControlSource = "cursor_4c_Grupos.descrs"
1340: 
1341:             *-- RecordSource reseta Width/CurrentControl/Sparse/ReadOnly - repor
1342:             loc_oGrid.Column1.Width          = 15
1343:             loc_oGrid.Column1.Sparse         = .F.
1344:             loc_oGrid.Column1.ReadOnly        = .F.
1345: 
1346:             *-- Fechar o alias ligado a grade DESTROI o que foi posto na Column
1347:             *   por AddObject; sem este guard o CurrentControl abaixo estouraria
1348:             *   "Unknown member CHECK1" numa recarga.
1349:             IF !PEMSTATUS(loc_oGrid.Column1, "Check1", 5)
1350:                 loc_oGrid.Column1.AddObject("Check1", "CheckBox")
1351:                 WITH loc_oGrid.Column1.Check1
1352:                     .Top       = 9
1353:                     .Left      = 2
1354:                     .Height    = 16

*-- Linhas 1365 a 1513:
1365:             loc_oGrid.Column2.Width          = 80
1366:             loc_oGrid.Column2.ReadOnly        = .T.
1367:             loc_oGrid.Column3.Width          = 160
1368:             loc_oGrid.Column3.ReadOnly        = .T.
1369: 
1370:             SELECT cursor_4c_Grupos
1371:             GO TOP
1372:             loc_oGrid.Refresh()
1373:         ENDIF
1374:         RETURN loc_lSucesso
1375:     ENDPROC
1376: 
1377:     *--------------------------------------------------------------------------
1378:     * AlternarPagina - Funil UNICO de navegacao do pgf_4c_Paginas.
1379:     *
1380:     * Este form de RELATORIO tem uma unica Page ("Filtros"), entao o funil
1381:     * existe para NORMALIZAR o destino: todo chamador (handlers de botao,
1382:     * retorno de lookup, caminho de erro de validacao) passa por aqui e o
1383:     * metodo garante que a pagina ativa fique sempre dentro do range real do
1384:     * PageFrame - evitando que um ActivePage fora de faixa estoure em runtime
1385:     * quando as Fases 5-8 acrescentarem os campos de filtro e seus handlers.
1386:     *
1387:     * Nao eh um adaptador vazio: valida o parametro (inclusive AUSENTE, via
1388:     * PCOUNT), limita ao PageCount corrente e repinta - Refresh em pagina
1389:     * recem-ativada eh obrigatorio porque Refresh em pagina OCULTA nao pinta
1390:     * (regra CLAUDE.md #21/#46).
1391:     *--------------------------------------------------------------------------
1392:     PROCEDURE AlternarPagina(par_nPagina)
1393:         LOCAL loc_nDestino, loc_oPgf
1394: 
1395:         IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
1396:             RETURN
1397:         ENDIF
1398:         loc_oPgf = THIS.pgf_4c_Paginas
1399: 
1400:         *-- Parametro ausente ou nao-numerico cai na pagina de filtros (1)
1401:         IF PCOUNT() = 0 OR VARTYPE(par_nPagina) != "N"
1402:             loc_nDestino = 1
1403:         ELSE
1404:             loc_nDestino = INT(par_nPagina)
1405:         ENDIF
1406: 
1407:         *-- Limitar ao range real do PageFrame
1408:         IF loc_nDestino < 1
1409:             loc_nDestino = 1
1410:         ENDIF
1411:         IF loc_nDestino > loc_oPgf.PageCount
1412:             loc_nDestino = loc_oPgf.PageCount
1413:         ENDIF
1414: 
1415:         *-- Trocar a pagina ANTES de repintar (pagina oculta nao pinta)
1416:         loc_oPgf.ActivePage = loc_nDestino
1417:         loc_oPgf.Refresh()
1418:     ENDPROC
1419: 
1420:     *--------------------------------------------------------------------------
1421:     * MarcarDispClick - Marca (seleciona) todos os grupos da grade.
1422:     * Equivalente ao legado: Select crGrdGccr / Replace All Marca With 1 /
1423:     * Go Top / ThisForm.Refresh. Metodo PUBLIC - BINDEVENT exige (regra #3).
1424:     *--------------------------------------------------------------------------
1425:     PROCEDURE MarcarDispClick()
1426:         *-- Corpo unico em MarcarTodosGrupos (Fase 8): o mesmo "Replace All
1427:         *   Marca With <n> / Go Top / Refresh" serve aos dois botoes e ao
1428:         *   LimparCampos - duas copias divergiriam em silencio.
1429:         THIS.MarcarTodosGrupos(.T.)
1430:     ENDPROC
1431: 
1432:     *--------------------------------------------------------------------------
1433:     * DesmarcarDispClick - Desmarca todos os grupos da grade.
1434:     * Equivalente ao legado: Select crGrdGccr / Replace All Marca With 0 /
1435:     * Go Top / ThisForm.Refresh. Metodo PUBLIC - BINDEVENT exige (regra #3).
1436:     *--------------------------------------------------------------------------
1437:     PROCEDURE DesmarcarDispClick()
1438:         *-- Corpo unico em MarcarTodosGrupos (Fase 8) - ver MarcarDispClick.
1439:         THIS.MarcarTodosGrupos(.F.)
1440:     ENDPROC
1441: 
1442:     *==========================================================================
1443:     *  FASE 7/8 - EVENTOS PRINCIPAIS DOS BOTOES DO RELATORIO
1444:     *
1445:     *  Os "eventos principais" deste form sao os 4 botoes do cmg_4c_Botoes
1446:     *  (Visualizar / Imprimir / Arquivos Email / Encerrar), que no legado sao
1447:     *  o CommandGroup "btnReport" herdado do frmrelatorio - com o override
1448:     *  SIGREMCD.btnReport.Click que valida os filtros ANTES de delegar para
1449:     *  frmrelatorio::btnReport.Click.
1450:     *
1451:     *  Nao existe aqui a trinca de handlers de barra CRUD (Incluir / Alterar /
1452:     *  Excluir): o SCX legado nao tem barra CRUD nenhuma - nao herda de
1453:     *  frmcadastro, nao tem Grupo_Op, nao tem pcEscolha e nao tem nenhum botao
1454:     *  desses tres verbos. Cria-los aqui exigiria INVENTAR botoes que o legado
1455:     *  nao tem (viola o PILAR 1) ou deixar metodos vazios (proibido pela regra
1456:     *  de completude). Os unicos botoes que o SCX declara - MarcarDisp /
1457:     *  DesmarcarDisp - ja tem handler desde a Fase 4.
1458:     *==========================================================================
1459: 
1460:     *--------------------------------------------------------------------------
1461:     * ObterGruposSelecionados - Monta a lista (separada por virgula) dos codigos
1462:     * de grupo marcados na grade, no formato que o BO espera em
1463:     * this_cGruposSelecionados.
1464:     *
1465:     * Equivalente ao "Select crGrdGccr / Scan / If (crGrdGccr.Marca = 1)" do
1466:     * PROCEDURE processamento legado: a selecao da grade eh o filtro de Grupos.
1467:     *
1468:     * Repoe a area de trabalho e o registro corrente ao terminar - varrer o
1469:     * cursor da grade sem repor o RECNO deixaria a grade posicionada no fim
1470:     * depois de cada clique.
1471:     *--------------------------------------------------------------------------
1472:     PROTECTED FUNCTION ObterGruposSelecionados()
1473:         LOCAL loc_cLista, loc_nAreaAnt, loc_nRecAnt, loc_cCodigo
1474: 
1475:         loc_cLista = ""
1476:         IF !USED("cursor_4c_Grupos")
1477:             RETURN loc_cLista
1478:         ENDIF
1479: 
1480:         loc_nAreaAnt = SELECT()
1481:         SELECT cursor_4c_Grupos
1482:         loc_nRecAnt = RECNO("cursor_4c_Grupos")
1483: 
1484:         SCAN
1485:             IF cursor_4c_Grupos.marca = 1
1486:                 loc_cCodigo = ALLTRIM(cursor_4c_Grupos.codigos)
1487:                 IF !EMPTY(loc_cCodigo)
1488:                     loc_cLista = loc_cLista + IIF(EMPTY(loc_cLista), "", ",") + loc_cCodigo
1489:                 ENDIF
1490:             ENDIF
1491:         ENDSCAN
1492: 
1493:         *-- Repor o registro corrente da grade (apos o SCAN o ponteiro fica em
1494:         *   RECCOUNT+1 / EOF)
1495:         IF BETWEEN(loc_nRecAnt, 1, RECCOUNT("cursor_4c_Grupos"))
1496:             GO loc_nRecAnt IN cursor_4c_Grupos
1497:         ELSE
1498:             GO TOP IN cursor_4c_Grupos
1499:         ENDIF
1500:         SELECT (loc_nAreaAnt)
1501: 
1502:         RETURN loc_cLista
1503:     ENDFUNC
1504: 
1505:     *--------------------------------------------------------------------------
1506:     * AcessoEmpresaValido - Reproduz o modo CHECK de fAcessoEmpresa(Usuar,'C',
1507:     * <codigo>) do legado (funcao global nao portada - ver skill #110).
1508:     *
1509:     * Semantica do legado (Framework\sigacess.PRG:732):
1510:     *   llRet = Empty(pChv)
1511:     *   If llRet  -> (sem objetos de retorno) llRet = llRst
1512:     *   Else      -> llRet = achou o codigo entre as empresas acessiveis
1513:     * onde llRst = (usuario sem registros em SigCdAcE) Or (usuario = 4CONTROL).

*-- Linhas 1557 a 1600:
1557:         CATCH TO loc_oErro
1558:             MsgErro(loc_oErro.Message + CHR(13) + ;
1559:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1560:                 "Procedure: " + loc_oErro.Procedure, "Acesso de Empresa")
1561:             loc_lAcesso = .F.
1562:         ENDTRY
1563: 
1564:         RETURN loc_lAcesso
1565:     ENDFUNC
1566: 
1567:     *--------------------------------------------------------------------------
1568:     * ValidarPreAcao - Guard UNICO dos botoes de acao do relatorio.
1569:     *
1570:     * Transcricao literal do topo do btnReport.Click legado (as 4 checagens, na
1571:     * mesma ordem, com as mesmas mensagens e o mesmo SetFocus):
1572:     *   1. Data Inicial vazia
1573:     *   2. Data Final vazia
1574:     *   3. Data Final < Data Inicial
1575:     *   4. fAcessoEmpresa(Usuar, 'C', GetCdEmpresa.Value)
1576:     *
1577:     * Como o legado guarda essas regras no Click do GRUPO de botoes, elas valem
1578:     * para TODAS as opcoes de acao - por isso moram num metodo unico chamado
1579:     * por BtnVisualizarClick / BtnImprimirClick / BtnExcelClick (regra "Guard
1580:     * do Click do CommandGroup vale para todas as opcoes").
1581:     *
1582:     * DIVERGENCIA DELIBERADA do legado, documentada: o SCX escreve
1583:     * "If (This.Value <> 3)" com o comentario "&& Se Nao Clicou em Saida", mas
1584:     * no btnReport ATUAL a Saida eh o botao 4 (Visualiza=1, Imprime=2,
1585:     * DocExcel=3, SAIR=4 - o proprio framework testa "This.Value = 4" para
1586:     * encerrar). O "3" eh residuo de uma versao do framework com 3 botoes, de
1587:     * antes do DocExcel: mantido literalmente, o guard rodaria no Encerrar (e
1588:     * impediria FECHAR a tela com uma data em branco) e seria pulado justo na
1589:     * geracao do arquivo de email, que roda o MESMO processamento. Aqui o guard
1590:     * roda nos botoes 1/2/3 e nao roda no 4, que eh a intencao escrita no
1591:     * proprio comentario do legado.
1592:     *
1593:     * Nenhum RETURN dentro de TRY/CATCH (regra #1): este metodo nao abre TRY -
1594:     * a unica parte que precisa dele eh AcessoEmpresaValido, que tem o seu.
1595:     *--------------------------------------------------------------------------
1596:     PROTECTED FUNCTION ValidarPreAcao()
1597:         LOCAL loc_oPagina, loc_dDataI, loc_dDataF
1598: 
1599:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1600:         IF VARTYPE(loc_oPagina) != "O"

*-- Linhas 1606 a 2021:
1606: 
1607:         *-- 1. Data Inicial Invalida!!!
1608:         IF EMPTY(loc_dDataI)
1609:             MsgAviso("Data Inicial Inv" + CHR(225) + "lida!!!", "")
1610:             loc_oPagina.txt_4c_Datai.SetFocus()
1611:             RETURN .F.
1612:         ENDIF
1613: 
1614:         *-- 2. Data Final Invalida!!!
1615:         IF EMPTY(loc_dDataF)
1616:             MsgAviso("Data Final Inv" + CHR(225) + "lida!!!", "")
1617:             loc_oPagina.txt_4c_Dataf.SetFocus()
1618:             RETURN .F.
1619:         ENDIF
1620: 
1621:         *-- 3. A Data Final Nao Pode Ser Menor Que a Inicial!!!
1622:         IF loc_dDataF < loc_dDataI
1623:             MsgAviso("A Data Final N" + CHR(227) + "o Pode Ser Menor Que a Inicial!!!", "")
1624:             loc_oPagina.txt_4c_Dataf.SetFocus()
1625:             RETURN .F.
1626:         ENDIF
1627: 
1628:         *-- 4. Empresa Invalida!!! (acesso do usuario a empresa filtrada)
1629:         IF !THIS.AcessoEmpresaValido(loc_oPagina.txt_4c_CdEmpresa.Value)
1630:             MsgAviso("Empresa Inv" + CHR(225) + "lida!!!", "")
1631:             loc_oPagina.txt_4c_CdEmpresa.SetFocus()
1632:             RETURN .F.
1633:         ENDIF
1634: 
1635:         RETURN .T.
1636:     ENDFUNC
1637: 
1638:     *--------------------------------------------------------------------------
1639:     * FormParaRelatorio - Funil UNICO de transferencia dos filtros da tela para
1640:     * o BO. Chamado por BtnVisualizarClick / BtnImprimirClick / BtnExcelClick.
1641:     *
1642:     * Espelha o inicio do PROCEDURE processamento legado:
1643:     *   lcEmp   = Padr(getCdEmpresa.Value, 3)
1644:     *   lcCon   = Padr(getCdEstoque.Value, 10)
1645:     *   llSNA   = Iif(Op_SNT.Visible, Op_SNT.Value, 3)
1646:     *   ldDtIni = getDataI.Value / ldDtFin = getDataF.Value
1647:     *   lcDbCr  = Iif(optSelecao.Value=1,'C', Iif(optSelecao.Value=2,'D',''))
1648:     *   llUni   = (ChkUnificar.Value = 1)
1649:     * O PADR fica no BO (que ja faz PADR(ALLTRIM(...), 3/10)); aqui vai o valor
1650:     * da tela. Op_SNT.Visible vai em this_lOpSntVisivel, que eh exatamente o
1651:     * Iif do llSNA - o BO resolve o "3" quando o grupo esta oculto.
1652:     *
1653:     * CheckBox.Value eh NUMERICO: converter para logico ANTES de atribuir em
1654:     * this_lUnificar (property logica) - sem isso a property vira numerica e
1655:     * estoura no IIF() do BO.
1656:     *--------------------------------------------------------------------------
1657:     PROTECTED PROCEDURE FormParaRelatorio()
1658:         LOCAL loc_oPagina
1659:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1660: 
1661:         WITH THIS.this_oRelatorio
1662:             .this_dDataI              = ConverterParaData(loc_oPagina.txt_4c_Datai.Value)
1663:             .this_dDataF              = ConverterParaData(loc_oPagina.txt_4c_Dataf.Value)
1664:             .this_cCdEmpresa          = ALLTRIM(loc_oPagina.txt_4c_CdEmpresa.Value)
1665:             .this_cDsEmpresa          = ALLTRIM(loc_oPagina.txt_4c_DsEmpresa.Value)
1666:             .this_cCdEstoque          = ALLTRIM(loc_oPagina.txt_4c_CdEstoque.Value)
1667:             .this_cDsEstoque          = ALLTRIM(loc_oPagina.txt_4c_DsEstoque.Value)
1668:             .this_nOptSelecao         = loc_oPagina.obj_4c_OptSelecao.Value
1669:             .this_nOpSnt              = loc_oPagina.obj_4c_OpSnt.Value
1670:             .this_lOpSntVisivel       = loc_oPagina.obj_4c_OpSnt.Visible
1671:             .this_lUnificar           = (loc_oPagina.chk_4c_Unificar.Value = 1)
1672:             .this_cGruposSelecionados = THIS.ObterGruposSelecionados()
1673:         ENDWITH
1674:     ENDPROC
1675: 
1676:     *--------------------------------------------------------------------------
1677:     * ExibirFalhaRelatorio - Exibe a mensagem de erro do BO, quando houver.
1678:     *
1679:     * O BO ja exibe o proprio MsgErro/MsgAviso nos caminhos que conhece (CATCH,
1680:     * cursor vazio, nenhum grupo selecionado); este metodo so cobre o que ele
1681:     * devolveu SEM exibir - por isso o guard !EMPTY, que evita o segundo modal
1682:     * VAZIO (so com o X vermelho) do anti-padrao MsgErro("").
1683:     *--------------------------------------------------------------------------
1684:     PROTECTED PROCEDURE ExibirFalhaRelatorio()
1685:         LOCAL loc_cMsg
1686:         IF VARTYPE(THIS.this_oRelatorio) != "O"
1687:             RETURN
1688:         ENDIF
1689:         loc_cMsg = THIS.this_oRelatorio.ObterMensagemErro()
1690:         IF VARTYPE(loc_cMsg) = "C" AND !EMPTY(ALLTRIM(loc_cMsg))
1691:             MsgErro(loc_cMsg, "Relat" + CHR(243) + "rio")
1692:         ENDIF
1693:     ENDPROC
1694: 
1695:     *--------------------------------------------------------------------------
1696:     * BtnVisualizarClick - Botao 1 (Visualiza): preview do relatorio na tela.
1697:     * Equivalente ao "Case (This.Value = 1)" do btnReport.Click do framework,
1698:     * que chama ThisForm.Processamento() e depois ThisForm.Visualizacao()
1699:     * (= Do SigReMcd With ... 'PREVIEW' ...).
1700:     *--------------------------------------------------------------------------
1701:     PROCEDURE BtnVisualizarClick()
1702:         IF !THIS.ValidarPreAcao()
1703:             RETURN
1704:         ENDIF
1705:         IF VARTYPE(THIS.this_oRelatorio) != "O"
1706:             MsgErro("Objeto de relat" + CHR(243) + "rio n" + CHR(227) + "o dispon" + ;
1707:                 CHR(237) + "vel.", "Relat" + CHR(243) + "rio")
1708:             RETURN
1709:         ENDIF
1710:         THIS.FormParaRelatorio()
1711:         IF !THIS.this_oRelatorio.Visualizar()
1712:             THIS.ExibirFalhaRelatorio()
1713:         ENDIF
1714:     ENDPROC
1715: 
1716:     *--------------------------------------------------------------------------
1717:     * BtnImprimirClick - Botao 2 (Imprime): envia o relatorio para a impressora.
1718:     * Equivalente ao "Case (This.Value = 2)" do framework, que chama
1719:     * ThisForm.Processamento() e depois ThisForm.Impressao()
1720:     * (= Do SigReMcd With ... 'PRINT' ...).
1721:     *--------------------------------------------------------------------------
1722:     PROCEDURE BtnImprimirClick()
1723:         IF !THIS.ValidarPreAcao()
1724:             RETURN
1725:         ENDIF
1726:         IF VARTYPE(THIS.this_oRelatorio) != "O"
1727:             MsgErro("Objeto de relat" + CHR(243) + "rio n" + CHR(227) + "o dispon" + ;
1728:                 CHR(237) + "vel.", "Relat" + CHR(243) + "rio")
1729:             RETURN
1730:         ENDIF
1731:         THIS.FormParaRelatorio()
1732:         IF !THIS.this_oRelatorio.Imprimir()
1733:             THIS.ExibirFalhaRelatorio()
1734:         ENDIF
1735:     ENDPROC
1736: 
1737:     *--------------------------------------------------------------------------
1738:     * BtnExcelClick - Botao 3 (DocExcel / "Arquivos Email"): gera o arquivo do
1739:     * relatorio em disco. Equivalente ao "Case (This.Value = 3)" do framework,
1740:     * que roda o mesmo Processamento() e depois DocumentoExcel() - aqui
1741:     * GerarExcel(), que chama o mesmo motor Cross-Table com saida em arquivo.
1742:     *--------------------------------------------------------------------------
1743:     PROCEDURE BtnExcelClick()
1744:         IF !THIS.ValidarPreAcao()
1745:             RETURN
1746:         ENDIF
1747:         IF VARTYPE(THIS.this_oRelatorio) != "O"
1748:             MsgErro("Objeto de relat" + CHR(243) + "rio n" + CHR(227) + "o dispon" + ;
1749:                 CHR(237) + "vel.", "Relat" + CHR(243) + "rio")
1750:             RETURN
1751:         ENDIF
1752:         THIS.FormParaRelatorio()
1753:         IF !THIS.this_oRelatorio.GerarExcel()
1754:             THIS.ExibirFalhaRelatorio()
1755:         ENDIF
1756:     ENDPROC
1757: 
1758:     *--------------------------------------------------------------------------
1759:     * BtnEncerrarClick - Botao 4 (SAIR, Cancel=.T. - responde ao ESC): fecha a
1760:     * tela. Equivalente ao "If (This.Value = 4) ... ThisForm.Release" do
1761:     * btnReport.Click do framework. SEM o guard de filtros - encerrar nunca
1762:     * pode ficar bloqueado por data/empresa invalida.
1763:     *--------------------------------------------------------------------------
1764:     PROCEDURE BtnEncerrarClick()
1765:         THIS.Release()
1766:     ENDPROC
1767: 
1768:     *==========================================================================
1769:     *  FASE 8/8 - EVENTOS AUXILIARES E CONSOLIDACAO FINAL
1770:     *
1771:     *  Dois grupos de metodos:
1772:     *
1773:     *  (a) ESTADO DA TELA - o que o Init legado faz ALEM de desenhar: repor os
1774:     *      defaults dos filtros (Space(03)/Space(40)/Space(10)/Space(40)/
1775:     *      Date()/Date()), reaplicar a visibilidade da opcao Sim/Nao/Ambos
1776:     *      (que segue fChecaAcesso(...,'CONTABIL')), reaplicar as legendas
1777:     *      dessa opcao (SigCdPac) e recarregar a grade de grupos.
1778:     *
1779:     *  (b) CONTRATO CRUD DO PIPELINE - este form eh REPORT (frmrelatorio): nao
1780:     *      tem Page2 de Dados, nem registro, nem Salvar/Cancelar. Os nomes do
1781:     *      contrato existem aqui mapeados para o equivalente REPORT, com corpo
1782:     *      REAL (nao stub): FormParaBO -> FormParaRelatorio; BOParaForm -> repoe
1783:     *      nos controles os filtros guardados no BO; CarregarLista -> recarrega
1784:     *      a unica "lista" da tela (a grade de SELECAO de grupos);
1785:     *      BtnSalvarClick -> Imprimir (acao definitiva); BtnBuscarClick ->
1786:     *      Visualizar (preview); BtnCancelarClick -> repoe os filtros.
1787:     *==========================================================================
1788: 
1789:     *--------------------------------------------------------------------------
1790:     * AtualizarEstadoOpcaoSNT - Reaplica na tela a regra de acesso CONTABIL.
1791:     *
1792:     * Equivalente ao Init legado:
1793:     *   llChecar = fChecaAcesso(ThisForm.Name,'CONTABIL')
1794:     *   .Op_SNT.Visible  = llChecar
1795:     *   .lbl_SNA.Visible = llChecar
1796:     * e ao uso do grupo no PROCEDURE processamento:
1797:     *   llSNA = Iif(ThisForm.Op_SNT.Visible, ThisForm.Op_SNT.Value, 3)
1798:     *
1799:     * Por isso, quando o grupo fica OCULTO, o Value volta para 3 (Ambos): eh
1800:     * exatamente o valor que o legado assume nesse caso, e assim a tela e o BO
1801:     * nunca divergem - o BO le this_nOpSnt junto com this_lOpSntVisivel.
1802:     *
1803:     * FONTE UNICA desta regra: chamado por LimparCampos, HabilitarCampos,
1804:     * CarregarLista, BOParaForm e AjustarBotoesPorModo - a visibilidade pode
1805:     * mudar a cada recarga do acesso, nao so na abertura da tela.
1806:     *--------------------------------------------------------------------------
1807:     PROTECTED PROCEDURE AtualizarEstadoOpcaoSNT()
1808:         LOCAL loc_oPagina, loc_lVisivel
1809: 
1810:         IF VARTYPE(THIS.this_oRelatorio) != "O" OR VARTYPE(THIS.pgf_4c_Paginas) != "O"
1811:             RETURN
1812:         ENDIF
1813:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1814:         IF VARTYPE(loc_oPagina) != "O"
1815:             RETURN
1816:         ENDIF
1817: 
1818:         loc_lVisivel = ConverterParaLogico(THIS.this_oRelatorio.this_lOpSntVisivel)
1819: 
1820:         IF PEMSTATUS(loc_oPagina, "lbl_4c_Lbl_SNA", 5)
1821:             loc_oPagina.lbl_4c_Lbl_SNA.Visible = loc_lVisivel
1822:         ENDIF
1823:         IF PEMSTATUS(loc_oPagina, "obj_4c_OpSnt", 5)
1824:             loc_oPagina.obj_4c_OpSnt.Visible = loc_lVisivel
1825:             IF !loc_lVisivel
1826:                 loc_oPagina.obj_4c_OpSnt.Value = 3
1827:             ENDIF
1828:         ENDIF
1829:     ENDPROC
1830: 
1831:     *--------------------------------------------------------------------------
1832:     * AplicarTitulosOpcaoSNT - Repoe nas legendas do Op_SNT os titulos vindos de
1833:     * SigCdPac (TitOpcS/TitOpcN/TitOpcA), ja com o fallback Sim/Nao/Ambos
1834:     * resolvido no BO. Equivalente ao bloco final do Init legado:
1835:     *   With ThisForm.Op_Snt
1836:     *     .option1.Caption = Iif(Not Empty(LocalParac.TitOpcs), LocalParac.TitOpcS, [Sim])
1837:     *     .option2.Caption = Iif(Not Empty(LocalParac.TitOpcn), LocalParac.TitOpcN, [Nao])
1838:     *     .option3.Caption = Iif(Not Empty(LocalParac.TitOpcA), LocalParac.TitOpcA, [Ambos])
1839:     *   EndWith
1840:     *
1841:     * Separado de ConfigurarPaginaDados para que CarregarLista possa reaplicar
1842:     * as legendas depois de reler o parametro, sem recriar os controles.
1843:     *--------------------------------------------------------------------------
1844:     PROTECTED PROCEDURE AplicarTitulosOpcaoSNT()
1845:         LOCAL loc_oPagina
1846: 
1847:         IF VARTYPE(THIS.this_oRelatorio) != "O" OR VARTYPE(THIS.pgf_4c_Paginas) != "O"
1848:             RETURN
1849:         ENDIF
1850:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1851:         IF VARTYPE(loc_oPagina) != "O"
1852:             RETURN
1853:         ENDIF
1854:         IF !PEMSTATUS(loc_oPagina, "obj_4c_OpSnt", 5)
1855:             RETURN
1856:         ENDIF
1857: 
1858:         WITH loc_oPagina.obj_4c_OpSnt
1859:             .Buttons(1).Caption = THIS.this_oRelatorio.this_cTituloOpcaoSim
1860:             .Buttons(2).Caption = THIS.this_oRelatorio.this_cTituloOpcaoNao
1861:             .Buttons(3).Caption = THIS.this_oRelatorio.this_cTituloOpcaoAmbos
1862:         ENDWITH
1863:     ENDPROC
1864: 
1865:     *--------------------------------------------------------------------------
1866:     * RepintarGradeGrupos - Repinta a grade de grupos. Equivalente ao
1867:     * "Go Top / ThisForm.Refresh" que fecha TODO metodo do legado que mexe no
1868:     * cursor crGrdGccr (MarcarDisp.Click, DesmarcarDisp.Click).
1869:     *
1870:     * Centralizado para que todo caminho que altera o cursor passe pelo mesmo
1871:     * ponto - regra CLAUDE.md #21a: popular/alterar cursor NAO repinta a grade
1872:     * sozinho, e sem isto a grade fica visualmente inalterada com o cursor ja
1873:     * mudado (o sintoma manda o diagnostico para SQL/cursor).
1874:     *--------------------------------------------------------------------------
1875:     PROTECTED PROCEDURE RepintarGradeGrupos()
1876:         LOCAL loc_oPagina
1877: 
1878:         IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
1879:             RETURN
1880:         ENDIF
1881:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1882:         IF VARTYPE(loc_oPagina) = "O" AND PEMSTATUS(loc_oPagina, "grd_4c_Dados", 5)
1883:             loc_oPagina.grd_4c_Dados.Refresh()
1884:         ENDIF
1885:     ENDPROC
1886: 
1887:     *--------------------------------------------------------------------------
1888:     * MarcarTodosGrupos - Liga (.T.) ou desliga (.F.) a coluna Marca de TODAS as
1889:     * linhas da grade de grupos.
1890:     *
1891:     * Corpo unico do "Select crGrdGccr / Replace All Marca With <0|1> / Go Top /
1892:     * ThisForm.Refresh" que o legado repete em MarcarDisp.Click e
1893:     * DesmarcarDisp.Click, e tambem do trecho de LimparCampos que repoe o
1894:     * default do Init legado - cuja query ja nasce com TUDO marcado:
1895:     *   Select 1 as Marca, Codigos, Descrs From SigCdGcr Where TpCads = 2
1896:     *
1897:     * Repoe a area de trabalho corrente ao sair (o SELECT aqui nao pode vazar
1898:     * para o chamador) e repinta pelo funil unico.
1899:     *--------------------------------------------------------------------------
1900:     PROTECTED PROCEDURE MarcarTodosGrupos(par_lMarcar)
1901:         LOCAL loc_nMarca, loc_nAreaAnt
1902: 
1903:         IF !USED("cursor_4c_Grupos")
1904:             RETURN
1905:         ENDIF
1906: 
1907:         loc_nMarca   = IIF(ConverterParaLogico(par_lMarcar), 1, 0)
1908:         loc_nAreaAnt = SELECT()
1909: 
1910:         SELECT cursor_4c_Grupos
1911:         REPLACE ALL marca WITH loc_nMarca
1912:         GO TOP
1913: 
1914:         SELECT (loc_nAreaAnt)
1915:         THIS.RepintarGradeGrupos()
1916:     ENDPROC
1917: 
1918:     *--------------------------------------------------------------------------
1919:     * AplicarGruposSelecionados - Caminho INVERSO de ObterGruposSelecionados:
1920:     * recebe a lista de codigos separada por virgula (o formato que o BO consome
1921:     * em this_cGruposSelecionados) e repoe a coluna Marca da grade.
1922:     *
1923:     * Lista VAZIA nao limpa a grade: ela significa "o BO ainda nao recebeu
1924:     * selecao nenhuma", nao "nenhum grupo marcado" - apagar a marcacao nesse
1925:     * caso destruiria o default do legado (todos marcados) sem o usuario pedir.
1926:     *
1927:     * A busca compara o codigo CERCADO por virgulas: sem as virgulas das pontas,
1928:     * o codigo "1" casaria dentro de "11" e marcaria grupo que nao foi escolhido.
1929:     *
1930:     * Repoe area de trabalho e registro corrente - varrer o cursor da grade sem
1931:     * repor o RECNO deixaria a grade posicionada no fim (mesmo cuidado de
1932:     * ObterGruposSelecionados).
1933:     *--------------------------------------------------------------------------
1934:     PROTECTED PROCEDURE AplicarGruposSelecionados(par_cLista)
1935:         LOCAL loc_cLista, loc_nAreaAnt, loc_nRecAnt, loc_cCodigo
1936: 
1937:         loc_cLista = ALLTRIM(IIF(VARTYPE(par_cLista) = "C", par_cLista, ""))
1938:         IF EMPTY(loc_cLista) OR !USED("cursor_4c_Grupos")
1939:             RETURN
1940:         ENDIF
1941:         loc_cLista = "," + STRTRAN(loc_cLista, " ", "") + ","
1942: 
1943:         loc_nAreaAnt = SELECT()
1944:         SELECT cursor_4c_Grupos
1945:         loc_nRecAnt = RECNO("cursor_4c_Grupos")
1946: 
1947:         SCAN
1948:             loc_cCodigo = ALLTRIM(cursor_4c_Grupos.codigos)
1949:             IF !EMPTY(loc_cCodigo) AND ("," + loc_cCodigo + ",") $ loc_cLista
1950:                 REPLACE marca WITH 1
1951:             ELSE
1952:                 REPLACE marca WITH 0
1953:             ENDIF
1954:         ENDSCAN
1955: 
1956:         IF BETWEEN(loc_nRecAnt, 1, RECCOUNT("cursor_4c_Grupos"))
1957:             GO loc_nRecAnt IN cursor_4c_Grupos
1958:         ELSE
1959:             GO TOP IN cursor_4c_Grupos
1960:         ENDIF
1961:         SELECT (loc_nAreaAnt)
1962: 
1963:         THIS.RepintarGradeGrupos()
1964:     ENDPROC
1965: 
1966:     *--------------------------------------------------------------------------
1967:     * LimparCampos - Repoe TODOS os filtros nos defaults do Init legado:
1968:     *   .getCdEmpresa.Value = Space(03)   .getDsEmpresa.Value = Space(40)
1969:     *   .getCdEstoque.Value = Space(10)   .getDsEstoque.Value = Space(40)
1970:     *   .getDataI.Value     = Date()      .getDataF.Value     = Date()
1971:     * mais os defaults que o SCX declara nos controles de opcao
1972:     * (optSelecao.Value = 3 "Ambos", Op_SNT.Value = 3 "Ambos",
1973:     * chkUnificar.Value = 1 "Unificar DB/CR" marcado) e a marcacao de TODOS os
1974:     * grupos na grade (o legado monta a coluna com "1 as Marca").
1975:     *
1976:     * PROTECTED igual a FormBase.LimparCampos: declarar sem modificador NAO
1977:     * tornaria o metodo publico - PROTECTED na classe base prevalece (regra
1978:     * CLAUDE.md #51) -, entao o modificador aqui eh explicito para nao enganar
1979:     * quem fosse chamar de fora.
1980:     *--------------------------------------------------------------------------
1981:     PROTECTED PROCEDURE LimparCampos()
1982:         LOCAL loc_oPagina
1983: 
1984:         IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
1985:             RETURN
1986:         ENDIF
1987:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
1988:         IF VARTYPE(loc_oPagina) != "O"
1989:             RETURN
1990:         ENDIF
1991: 
1992:         WITH loc_oPagina
1993:             .txt_4c_Datai.Value      = DATE()
1994:             .txt_4c_Dataf.Value      = DATE()
1995:             .txt_4c_CdEmpresa.Value  = SPACE(3)
1996:             .txt_4c_DsEmpresa.Value  = SPACE(40)
1997:             .txt_4c_CdEstoque.Value  = SPACE(10)
1998:             .txt_4c_DsEstoque.Value  = SPACE(40)
1999:             .obj_4c_OptSelecao.Value = 3
2000:             .obj_4c_OpSnt.Value      = 3
2001:             .chk_4c_Unificar.Value   = 1
2002:         ENDWITH
2003: 
2004:         *-- Grade de grupos volta ao default do legado: todos marcados
2005:         THIS.MarcarTodosGrupos(.T.)
2006: 
2007:         *-- A opcao Sim/Nao/Ambos pode estar OCULTA (sem acesso CONTABIL):
2008:         *   reaplicar DEPOIS de repor o Value acima, nunca antes
2009:         THIS.AtualizarEstadoOpcaoSNT()
2010: 
2011:         loc_oPagina.Refresh()
2012:     ENDPROC
2013: 
2014:     *--------------------------------------------------------------------------
2015:     * HabilitarCampos - Habilita (.T.) ou congela (.F.) o painel de filtros
2016:     * inteiro: os 6 campos de digitacao (ReadOnly), os 2 grupos de opcao, o
2017:     * CheckBox, a grade de grupos e os dois botoes Marcar/Desmarcar Todos.
2018:     *
2019:     * Em CRUD este nome alterna os campos conforme o modo INCLUIR/ALTERAR/
2020:     * VISUALIZAR. Aqui NAO existe modo de edicao: o painel fica sempre
2021:     * editavel, como no legado - que nunca desabilita filtro nenhum, porque o

*-- Linhas 2032 a 2080:
2032:     * IIF(VARTYPE(par_lHabilitar) = "L", ...) o "sem argumento" CONGELARIA o
2033:     * painel em vez de liberar. Medido no VFP9 em 2026-12-15.
2034:     *--------------------------------------------------------------------------
2035:     PROCEDURE HabilitarCampos(par_lHabilitar)
2036:         LOCAL loc_oPagina, loc_lHab
2037: 
2038:         IF PCOUNT() = 0 OR VARTYPE(par_lHabilitar) != "L"
2039:             loc_lHab = .T.
2040:         ELSE
2041:             loc_lHab = par_lHabilitar
2042:         ENDIF
2043: 
2044:         IF VARTYPE(THIS.pgf_4c_Paginas) != "O"
2045:             RETURN
2046:         ENDIF
2047:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
2048:         IF VARTYPE(loc_oPagina) != "O"
2049:             RETURN
2050:         ENDIF
2051: 
2052:         WITH loc_oPagina
2053:             .txt_4c_Datai.ReadOnly     = !loc_lHab
2054:             .txt_4c_Dataf.ReadOnly     = !loc_lHab
2055:             .txt_4c_CdEmpresa.ReadOnly = !loc_lHab
2056:             .txt_4c_DsEmpresa.ReadOnly = !loc_lHab
2057:             .txt_4c_CdEstoque.ReadOnly = !loc_lHab
2058:             .txt_4c_DsEstoque.ReadOnly = !loc_lHab
2059: 
2060:             .obj_4c_OptSelecao.Enabled    = loc_lHab
2061:             .obj_4c_OpSnt.Enabled         = loc_lHab
2062:             .chk_4c_Unificar.Enabled      = loc_lHab
2063:             .grd_4c_Dados.Enabled         = loc_lHab
2064:             .cmd_4c_MarcarDisp.Enabled    = loc_lHab
2065:             .cmd_4c_DesmarcarDisp.Enabled = loc_lHab
2066:         ENDWITH
2067: 
2068:         IF loc_lHab
2069:             THIS.AtualizarEstadoOpcaoSNT()
2070:         ENDIF
2071:     ENDPROC
2072: 
2073:     *--------------------------------------------------------------------------
2074:     * CarregarLista - Recarrega TUDO o que o Init legado le do banco para montar
2075:     * a tela: o acesso CONTABIL (visibilidade da opcao Sim/Nao/Ambos), as
2076:     * legendas dessa opcao (SigCdPac) e a grade de grupos (SigCdGcr.TpCads = 2).
2077:     *
2078:     * Em CRUD, "lista" eh a grade de registros da Page1. Aqui a unica grade do
2079:     * form eh a de SELECAO de grupos - entao recarrega-la EH recarregar a lista.
2080:     * Nao recria controle nenhum (so repoe dados e legendas), por isso pode ser

*-- Linhas 2088 a 2262:
2088:     * criando o cursor vazio, e as duas leituras de parametro ficam de fora para
2089:     * nao estourar com gnConnHandle = -1.
2090:     *--------------------------------------------------------------------------
2091:     PROCEDURE CarregarLista()
2092:         LOCAL loc_lSucesso, loc_lValidandoUI
2093: 
2094:         loc_lValidandoUI = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)
2095: 
2096:         IF VARTYPE(THIS.this_oRelatorio) = "O" AND !loc_lValidandoUI
2097:             THIS.this_oRelatorio.CarregarAcessoContabil()
2098:             THIS.this_oRelatorio.CarregarTitulosOpcaoSNT()
2099:             THIS.AplicarTitulosOpcaoSNT()
2100:         ENDIF
2101: 
2102:         loc_lSucesso = THIS.CarregarGrupos()
2103:         THIS.AtualizarEstadoOpcaoSNT()
2104: 
2105:         RETURN loc_lSucesso
2106:     ENDPROC
2107: 
2108:     *--------------------------------------------------------------------------
2109:     * AjustarBotoesPorModo - Em CRUD, alterna os botoes da barra conforme o modo
2110:     * (LISTA/INCLUIR/ALTERAR/VISUALIZAR). Aqui nao existe modo de edicao: os 4
2111:     * botoes do cmg_4c_Botoes (Visualizar/Imprimir/Arquivos Email/Encerrar)
2112:     * ficam SEMPRE habilitados, exatamente como no legado - o btnReport nunca
2113:     * desabilita botao, ele valida no Click (ValidarPreAcao). Desabilita-los por
2114:     * estado de filtro seria INVENTAR comportamento que o legado nao tem (PILAR
2115:     * 1), e ainda esconderia o icone dos botoes (icone nao desenha com
2116:     * Enabled = .F.).
2117:     *
2118:     * Alem de garantir os 4 habilitados, o metodo reaplica o UNICO estado
2119:     * condicional que esta tela tem: a visibilidade da opcao Sim/Nao/Ambos
2120:     * conforme o acesso CONTABIL.
2121:     *
2122:     * PUBLIC: o harness de teste automatico chama este metodo direto, de FORA da
2123:     * classe (regra CLAUDE.md #3).
2124:     *--------------------------------------------------------------------------
2125:     PROCEDURE AjustarBotoesPorModo()
2126:         LOCAL loc_nI
2127: 
2128:         IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
2129:             FOR loc_nI = 1 TO THIS.cmg_4c_Botoes.ButtonCount
2130:                 THIS.cmg_4c_Botoes.Buttons(loc_nI).Enabled = .T.
2131:             ENDFOR
2132:         ENDIF
2133: 
2134:         THIS.AtualizarEstadoOpcaoSNT()
2135:     ENDPROC
2136: 
2137:     *--------------------------------------------------------------------------
2138:     * FormParaBO - Nome do contrato CRUD para o funil de transferencia dos
2139:     * filtros da tela para o BO. Em REPORT, "levar o form para o BO" eh
2140:     * exatamente FormParaRelatorio, ja chamado pelos tres botoes de acao antes
2141:     * de PrepararDados. FONTE UNICA: delega, nao duplica o mapeamento - duas
2142:     * copias divergiriam em silencio no primeiro filtro novo.
2143:     *
2144:     * PROTECTED igual a FormBase.FormParaBO (regra CLAUDE.md #51).
2145:     *--------------------------------------------------------------------------
2146:     PROTECTED PROCEDURE FormParaBO()
2147:         THIS.FormParaRelatorio()
2148:     ENDPROC
2149: 
2150:     *--------------------------------------------------------------------------
2151:     * BOParaForm - Caminho inverso de FormParaBO: repoe nos controles os filtros
2152:     * guardados nas propriedades do BO.
2153:     *
2154:     * Em CRUD este nome exibe o registro carregado; em REPORT nao ha registro -
2155:     * o que o BO guarda sao os filtros da ultima execucao, entao restaura-los eh
2156:     * o equivalente fiel (e eh o que permite reexibir a tela exatamente com a
2157:     * selecao que gerou o relatorio).
2158:     *
2159:     * Tres cuidados:
2160:     *   - os dois OptionGroup sao 1-based (regra CLAUDE.md #188): valor fora de
2161:     *     1..3 cairia em 0 e desmarcaria tudo, por isso o BETWEEN;
2162:     *   - CheckBox.Value eh NUMERICO, nunca logico - e a property do BO eh
2163:     *     logica, dai o IIF (que exige condicao LOGICA no 1o argumento, por isso
2164:     *     o ConverterParaLogico antes);
2165:     *   - a lista de grupos so eh reaplicada quando NAO esta vazia (ver
2166:     *     AplicarGruposSelecionados).
2167:     *
2168:     * PROTECTED igual a FormBase.BOParaForm (regra CLAUDE.md #51).
2169:     *--------------------------------------------------------------------------
2170:     PROTECTED PROCEDURE BOParaForm()
2171:         LOCAL loc_oPagina, loc_nSel, loc_nSnt, loc_cGrupos
2172: 
2173:         IF VARTYPE(THIS.this_oRelatorio) != "O" OR VARTYPE(THIS.pgf_4c_Paginas) != "O"
2174:             RETURN
2175:         ENDIF
2176:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
2177:         IF VARTYPE(loc_oPagina) != "O"
2178:             RETURN
2179:         ENDIF
2180: 
2181:         WITH THIS.this_oRelatorio
2182:             loc_nSel    = .this_nOptSelecao
2183:             loc_nSnt    = .this_nOpSnt
2184:             loc_cGrupos = .this_cGruposSelecionados
2185: 
2186:             loc_oPagina.txt_4c_Datai.Value     = ConverterParaData(.this_dDataI)
2187:             loc_oPagina.txt_4c_Dataf.Value     = ConverterParaData(.this_dDataF)
2188:             loc_oPagina.txt_4c_CdEmpresa.Value = ALLTRIM(TratarNulo(.this_cCdEmpresa, ""))
2189:             loc_oPagina.txt_4c_DsEmpresa.Value = ALLTRIM(TratarNulo(.this_cDsEmpresa, ""))
2190:             loc_oPagina.txt_4c_CdEstoque.Value = ALLTRIM(TratarNulo(.this_cCdEstoque, ""))
2191:             loc_oPagina.txt_4c_DsEstoque.Value = ALLTRIM(TratarNulo(.this_cDsEstoque, ""))
2192:             loc_oPagina.chk_4c_Unificar.Value  = IIF(ConverterParaLogico(.this_lUnificar), 1, 0)
2193:         ENDWITH
2194: 
2195:         loc_oPagina.obj_4c_OptSelecao.Value = IIF(VARTYPE(loc_nSel) = "N" AND BETWEEN(loc_nSel, 1, 3), loc_nSel, 3)
2196:         loc_oPagina.obj_4c_OpSnt.Value      = IIF(VARTYPE(loc_nSnt) = "N" AND BETWEEN(loc_nSnt, 1, 3), loc_nSnt, 3)
2197: 
2198:         *-- Marcacao da grade conforme a lista que o BO recebeu
2199:         THIS.AplicarGruposSelecionados(loc_cGrupos)
2200: 
2201:         *-- Depois de repor os Values: a opcao pode estar oculta por acesso
2202:         THIS.AtualizarEstadoOpcaoSNT()
2203: 
2204:         loc_oPagina.Refresh()
2205:     ENDPROC
2206: 
2207:     *--------------------------------------------------------------------------
2208:     * BtnBuscarClick - Nome do contrato CRUD ("Buscar/Consultar"). Em CRUD abre
2209:     * a consulta de um registro; em REPORT o equivalente de "consultar com os
2210:     * filtros atuais" eh a PREVIEW na tela, que eh o botao 1 do btnReport.
2211:     * Delega para BtnVisualizarClick, que ja aplica ValidarPreAcao.
2212:     *--------------------------------------------------------------------------
2213:     PROCEDURE BtnBuscarClick()
2214:         THIS.BtnVisualizarClick()
2215:     ENDPROC
2216: 
2217:     *--------------------------------------------------------------------------
2218:     * BtnSalvarClick - Nome do contrato CRUD ("Salvar/Confirmar"). Em CRUD
2219:     * persiste o registro; em REPORT a acao definitiva da tela eh gerar o
2220:     * relatorio impresso, que eh o botao 2 do btnReport. Delega para
2221:     * BtnImprimirClick, que ja aplica ValidarPreAcao.
2222:     *--------------------------------------------------------------------------
2223:     PROCEDURE BtnSalvarClick()
2224:         THIS.BtnImprimirClick()
2225:     ENDPROC
2226: 
2227:     *--------------------------------------------------------------------------
2228:     * BtnCancelarClick - Nome do contrato CRUD ("Cancelar"). Em CRUD descarta a
2229:     * edicao e volta para a lista; em REPORT nao ha edicao para descartar - o
2230:     * equivalente eh devolver o painel de filtros ao estado inicial SEM fechar a
2231:     * tela (fechar eh o Encerrar, botao 4, em BtnEncerrarClick).
2232:     *
2233:     * PUBLIC: o harness de teste automatico chama este metodo direto, de FORA da
2234:     * classe (regra CLAUDE.md #3).
2235:     *--------------------------------------------------------------------------
2236:     PROCEDURE BtnCancelarClick()
2237:         LOCAL loc_oPagina
2238: 
2239:         THIS.LimparCampos()
2240:         THIS.HabilitarCampos(.T.)
2241:         THIS.AjustarBotoesPorModo()
2242: 
2243:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
2244:         IF VARTYPE(loc_oPagina) = "O" AND PEMSTATUS(loc_oPagina, "txt_4c_Datai", 5)
2245:             IF loc_oPagina.txt_4c_Datai.Visible AND loc_oPagina.txt_4c_Datai.Enabled
2246:                 loc_oPagina.txt_4c_Datai.SetFocus()
2247:             ENDIF
2248:         ENDIF
2249:     ENDPROC
2250: 
2251:     *--------------------------------------------------------------------------
2252:     * Destroy - Libera referencia ao BO de relatorio e o cursor da grade
2253:     *--------------------------------------------------------------------------
2254:     PROCEDURE Destroy()
2255:         IF USED("cursor_4c_Grupos")
2256:             USE IN cursor_4c_Grupos
2257:         ENDIF
2258:         THIS.this_oRelatorio = .NULL.
2259:         DODEFAULT()
2260:     ENDPROC
2261: 
2262: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SIGREMCDBO.prg):
*==============================================================================
* SIGREMCDBO.PRG
* Business Object para Relatorio de Movimentacao de Conta Diario
*
* Herda de: RelatorioBase
* Form: FormSIGREMCD.prg
* Relatorio original: SIGREMCD.SCX (frmrelatorio) - impressao via
*   "Do SigReMcd With ThisForm.Campo, ThisForm.Titulo, ThisForm.SubTit,
*    <saida>, 0, ThisForm.Empresa, .t."
*
* O relatorio original NAO usa um .FRX estatico: "SigReMcd" eh uma rotina
* generica de impressao Cross-Table (Doug Hennig / Stonefield Systems, 1996)
* que MONTA um FRX em tempo de execucao a partir do cursor corrente (3
* campos: linha/coluna/celula), compila, imprime e apaga o FRX. Essa rotina
* foi portada para utils\sigremcd.prg (chamada aqui via DO sigremcd WITH).
*
* Este BO eh SOMENTE LEITURA (sem Inserir/Atualizar/ExecutarExclusao/Buscar/
* CarregarPorCodigo - o relatorio original so consulta SigMvCcr e grava nada).
*==============================================================================

DEFINE CLASS SIGREMCDBO AS RelatorioBase

    *-- Identificacao do relatorio
    this_cArquivoRelatorio = "SigReMcd"
    this_cTituloRelatorio  = ""
    this_cSubTituloRelatorio = ""
    this_cCampoCabecalho    = ""
    this_cNomeEmpresaTopo   = ""

    *-- Filtros de parametro do formulario (getCdEmpresa/getDsEmpresa)
    this_cCdEmpresa        = ""
    this_cDsEmpresa        = ""

    *-- Filtros de parametro do formulario (getCdEstoque/getDsEstoque - Conta)
    this_cCdEstoque        = ""
    this_cDsEstoque        = ""

    *-- Filtros de periodo (getDatai/getDataf)
    this_dDataI            = {}
    this_dDataF            = {}

    *-- Selecao (optSelecao: 1=Creditos, 2=Debitos, 3=Ambos)
    this_nOptSelecao       = 3

    *-- Opcao Sim/Nao/Ambos (Op_SNT: 1=Sim, 2=Nao, 3=Ambos) - visivel apenas com acesso CONTABIL
    this_nOpSnt            = 3
    this_lOpSntVisivel     = .T.
    this_cTituloOpcaoSim   = "Sim"
    this_cTituloOpcaoNao   = ""
    this_cTituloOpcaoAmbos = "Ambos"

    *-- Unificar Debito/Credito (chkUnificar)
    this_lUnificar         = .T.

    *-- Grupos selecionados na grade (grdGrupos.Marca) - lista de codigos
    *   separados por virgula, preenchida pelo Form antes de PrepararDados()
    this_cGruposSelecionados = ""

    *-- Cursor principal gerado por PrepararDados (campos: Datas, Contas, Valors)
    this_cCursorDados      = "csMovimento"

    *--------------------------------------------------------------------------
    * Init - Define identificacao do relatorio e valores padrao dos filtros
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = DODEFAULT()

        THIS.this_cTabela           = ""
        THIS.this_cCampoChave       = ""
        THIS.this_cArquivoRelatorio = "SigReMcd"
        THIS.this_cTituloRelatorio  = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + ;
            CHR(227) + "o Di" + CHR(225) + "ria Por Grupo"
        THIS.this_cCampoCabecalho   = "   DATA"
        THIS.this_cCursorDados      = "csMovimento"
        THIS.this_cTituloOpcaoNao   = "N" + CHR(227) + "o"
        THIS.this_dDataI            = DATE()
        THIS.this_dDataF            = DATE()

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("cursor_4c_SigRemcdGrupos")
            USE IN cursor_4c_SigRemcdGrupos
        ENDIF
        IF USED("cursor_4c_SigRemcdPac")
            USE IN cursor_4c_SigRemcdPac
        ENDIF
        IF USED("cursor_4c_SigRemcdSigCdEmp")
            USE IN cursor_4c_SigRemcdSigCdEmp
        ENDIF
        IF USED("cursor_4c_SigRemcdSigCdEmp2")
            USE IN cursor_4c_SigRemcdSigCdEmp2
        ENDIF
        IF USED("cursor_4c_SigRemcdSigCdCli")
            USE IN cursor_4c_SigRemcdSigCdCli
        ENDIF
        IF USED("cursor_4c_SigRemcdTmpCli")
            USE IN cursor_4c_SigRemcdTmpCli
        ENDIF
        IF USED("csSelecao")
            USE IN csSelecao
        ENDIF
        IF USED("csSelecao1")
            USE IN csSelecao1
        ENDIF
        IF USED("csContas")
            USE IN csContas
        ENDIF
        IF USED(THIS.this_cCursorDados)
            USE IN (THIS.this_cCursorDados)
        ENDIF
        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna mensagem de erro do ultimo processamento
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarAcessoContabil - Define se a opcao Sim/Nao/Ambos (NFs em branco)
    * fica visivel no form. Equivalente ao Init legado:
    *   llChecar = fChecaAcesso(ThisForm.Name, 'CONTABIL')
    *   .Op_SNT.Visible = llChecar
    * A chave de permissao usada eh o nome do form LEGADO ("SIGREMCD"), pois
    * eh esse o valor gravado em SigCdPrg - o PILAR 3 renomeia a classe, mas
    * nao a chave de permissao.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarAcessoContabil()
        THIS.this_lOpSntVisivel = fChecaAcesso("SIGREMCD", "CONTABIL")
        RETURN THIS.this_lOpSntVisivel
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarTitulosOpcaoSNT - Carrega as legendas da opcao Sim/Nao/Ambos a
    * partir dos parametros do sistema (SigCdPac.TitOpcS/TitOpcN/TitOpcA).
    * Mantem os defaults "Sim"/"Nao"/"Ambos" quando o parametro esta vazio ou
    * a tabela nao pode ser lida - equivalente ao:
    *   .option1.Caption = Iif(Not Empty(LocalParac.TitOpcs), LocalParac.TitOpcS, [Sim])
    *--------------------------------------------------------------------------
    PROCEDURE CarregarTitulosOpcaoSNT()
        LOCAL loc_nResult

        IF USED("cursor_4c_SigRemcdPac")
            USE IN cursor_4c_SigRemcdPac
        ENDIF

        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT TOP 1 titopcs, titopcn, titopca FROM SigCdPac", ;
            "cursor_4c_SigRemcdPac")

        IF loc_nResult >= 1
            SELECT cursor_4c_SigRemcdPac
            GO TOP
            IF !EOF()
                IF !EMPTY(titopcs)
                    THIS.this_cTituloOpcaoSim = ALLTRIM(titopcs)
                ENDIF
                IF !EMPTY(titopcn)
                    THIS.this_cTituloOpcaoNao = ALLTRIM(titopcn)
                ENDIF
                IF !EMPTY(titopca)
                    THIS.this_cTituloOpcaoAmbos = ALLTRIM(titopca)
                ENDIF
            ENDIF
            USE IN cursor_4c_SigRemcdPac
        ENDIF
        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarGruposEstoque - Carrega os grupos contabeis (SigCdGcr.TpCads = 2)
    * para a grade de selecao do form, com a coluna de marcacao pre-ligada
    * (marca = 1, todos selecionados por padrao - igual ao legado).
    * Equivalente ao:
    *   Select 1 as Marca, Codigos, Descrs From SigCdGcr Where TpCads = 2
    *--------------------------------------------------------------------------
    PROCEDURE CarregarGruposEstoque()
        LOCAL loc_lSucesso, loc_nResult
        loc_lSucesso = .F.

        IF USED("cursor_4c_SigRemcdGrupos")
            USE IN cursor_4c_SigRemcdGrupos
        ENDIF

        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT 1 AS marca, codigos, descrs FROM SigCdGcr " + ;
            "WHERE tpcads = 2 ORDER BY codigos", ;
            "cursor_4c_SigRemcdGrupos")

        IF loc_nResult >= 1
            SELECT cursor_4c_SigRemcdGrupos
            GO TOP
            loc_lSucesso = .T.
        ELSE
            THIS.this_cMensagemErro = "Falha ao carregar os grupos cont" + CHR(225) + "beis."
        ENDIF
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Coordena o processamento completo dos dados do relatorio.
    * Equivalente ao procedimento "processamento" do formulario original:
    *   - monta o filtro (empresa/conta/periodo/debito-credito/NFs em branco)
    *   - para CADA grupo marcado na grade (this_cGruposSelecionados), busca
    *     SigMvCcr no periodo e acumula em csSelecao
    *   - agrega csSelecao por Datas x (Contas+Operacao) em csMovimento
    *     (cursor consumido pelo Cross-Table em GerarRelatorioMatriz)
    *   - carrega a descricao das contas referenciadas (cursor_4c_SigRemcdSigCdCli)
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro
        LOCAL loc_cEmp, loc_cCon, loc_nSNA, loc_dDtIni, loc_dDtFin, loc_cDbCr, loc_lUni
        LOCAL loc_tDtI, loc_tDtF, loc_cBrc, loc_cGru, loc_cQuery, loc_nResult
        LOCAL loc_cEmpAtual, loc_cNomeEmp, loc_cDsConta, loc_cDsEmpFiltro
        LOCAL loc_nTotalGrupos, loc_nI, loc_oBarra

        loc_lSucesso        = .F.
        THIS.this_cMensagemErro = ""

        loc_cEmp   = PADR(ALLTRIM(THIS.this_cCdEmpresa), 3)
        loc_cCon   = PADR(ALLTRIM(THIS.this_cCdEstoque), 10)
        loc_nSNA   = IIF(THIS.this_lOpSntVisivel, THIS.this_nOpSnt, 3)
        loc_dDtIni = THIS.this_dDataI
        loc_dDtFin = THIS.this_dDataF
        loc_cDbCr  = IIF(THIS.this_nOptSelecao = 1, "C", IIF(THIS.this_nOptSelecao = 2, "D", ""))
        loc_lUni   = THIS.this_lUnificar

        TRY
            *-- Limpar cursores de execucao anterior
            IF USED("csSelecao")
                USE IN csSelecao
            ENDIF
            IF USED("csSelecao1")
                USE IN csSelecao1
            ENDIF
            IF USED("csContas")
                USE IN csContas
            ENDIF
            IF USED(THIS.this_cCursorDados)
                USE IN (THIS.this_cCursorDados)
            ENDIF
            IF USED("cursor_4c_SigRemcdSigCdCli")
                USE IN cursor_4c_SigRemcdSigCdCli
            ENDIF
            IF USED("cursor_4c_SigRemcdSigCdEmp")
                USE IN cursor_4c_SigRemcdSigCdEmp
            ENDIF
            IF USED("cursor_4c_SigRemcdSigCdEmp2")
                USE IN cursor_4c_SigRemcdSigCdEmp2
            ENDIF

            *-- Nome da empresa logada (vai para o cabecalho do Cross-Table)
            loc_cEmpAtual = ALLTRIM(go_4c_Sistema.cCodEmpresa)
            loc_nResult = SQLEXEC(gnConnHandle, ;
                "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(loc_cEmpAtual), ;
                "cursor_4c_SigRemcdSigCdEmp")
            loc_cNomeEmp = loc_cEmpAtual
            IF loc_nResult >= 1
                SELECT cursor_4c_SigRemcdSigCdEmp
                GO TOP
                IF !EOF()
                    loc_cNomeEmp = loc_cEmpAtual + " - " + ALLTRIM(razas)
                ENDIF
            ENDIF
            THIS.this_cNomeEmpresaTopo = loc_cNomeEmp

            THIS.this_cTituloRelatorio = "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + ;
                CHR(227) + "o Di" + CHR(225) + "ria Por Grupo" + ;
                IIF(loc_cDbCr = "C", " - (Cr" + CHR(233) + "ditos)", ;
                    IIF(loc_cDbCr = "D", " - (D" + CHR(233) + "bitos)", ""))

            *-- Descricao da conta filtrada (para o subtitulo)
            loc_cDsConta = ""
            IF !EMPTY(ALLTRIM(loc_cCon))
                loc_nResult = SQLEXEC(gnConnHandle, ;
                    "SELECT iclis, rclis FROM SigCdCli WHERE iclis = " + EscaparSQL(ALLTRIM(loc_cCon)), ;
                    "cursor_4c_SigRemcdSigCdCli0")
                IF loc_nResult >= 1
                    SELECT cursor_4c_SigRemcdSigCdCli0
                    GO TOP
                    IF !EOF()
                        loc_cDsConta = ALLTRIM(rclis)
                    ENDIF
                    USE IN cursor_4c_SigRemcdSigCdCli0
                ENDIF
            ENDIF

            *-- Descricao da empresa filtrada (para o subtitulo) - pode ser
            *   diferente da empresa logada
            loc_cDsEmpFiltro = ""
            IF !EMPTY(ALLTRIM(loc_cEmp))
                IF ALLTRIM(loc_cEmp) == loc_cEmpAtual AND USED("cursor_4c_SigRemcdSigCdEmp")
                    SELECT cursor_4c_SigRemcdSigCdEmp
                    GO TOP
                    IF !EOF()
                        loc_cDsEmpFiltro = ALLTRIM(razas)
                    ENDIF
                ELSE
                    loc_nResult = SQLEXEC(gnConnHandle, ;
                        "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + EscaparSQL(ALLTRIM(loc_cEmp)), ;
                        "cursor_4c_SigRemcdSigCdEmp2")
                    IF loc_nResult >= 1
                        SELECT cursor_4c_SigRemcdSigCdEmp2
                        GO TOP
                        IF !EOF()
                            loc_cDsEmpFiltro = ALLTRIM(razas)
                        ENDIF
                        USE IN cursor_4c_SigRemcdSigCdEmp2
                    ENDIF
                ENDIF
            ENDIF

            THIS.this_cSubTituloRelatorio = "Per" + CHR(237) + "odo: " + DTOC(loc_dDtIni) + " a " + DTOC(loc_dDtFin) + ;
                IIF(!EMPTY(ALLTRIM(loc_cCon)), " - Conta: " + ALLTRIM(loc_cCon) + " - " + loc_cDsConta, "") + ;
                IIF(!EMPTY(ALLTRIM(loc_cEmp)), " - Empresa: " + ALLTRIM(loc_cEmp) + " - " + loc_cDsEmpFiltro, "")

            *-- Cursor de referencia de contas (usado pelo Cross-Table para
            *   mostrar o nome da conta no lugar do codigo, quando encontrado)
            CREATE CURSOR cursor_4c_SigRemcdSigCdCli (IClis c(10), RClis c(50))
            INDEX ON IClis TAG IClis

            loc_tDtI = fDtoSQL(loc_dDtIni)
            loc_tDtF = fDtoSQL(loc_dDtFin, "23:59:59")
            loc_cBrc = SPACE(10)

            *-- Cursor acumulador de selecao, com a mesma estrutura de SigMvCcr
            loc_cQuery = "SELECT Datas, cIdChaves, Contas, Opers, Valors, Cotacaos " + ;
                         "FROM SigMvCcr WHERE 0 = 1"
            loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "csSelecao")
            IF loc_nResult < 1
                THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csSelecao)."
            ELSE
                *-- Grupos marcados na grade (lista separada por virgula, vinda do Form)
                loc_nTotalGrupos = 0
                IF !EMPTY(ALLTRIM(THIS.this_cGruposSelecionados))
                    loc_nTotalGrupos = OCCURS(",", ALLTRIM(THIS.this_cGruposSelecionados) + ",")
                ENDIF

                IF loc_nTotalGrupos = 0
                    THIS.this_cMensagemErro = "Nenhum grupo selecionado."
                ELSE
                    loc_oBarra = CREATEOBJECT("fwprogressbar", ;
                        "Selecionando movimenta" + CHR(231) + CHR(245) + "es...", loc_nTotalGrupos)
                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Show()
                    ENDIF

                    FOR loc_nI = 1 TO loc_nTotalGrupos
                        loc_cGru = ALLTRIM(GETWORDNUM(THIS.this_cGruposSelecionados, loc_nI, ","))
                        IF EMPTY(loc_cGru)
                            LOOP
                        ENDIF
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Update(.T.)
                        ENDIF

                        loc_cQuery = "SELECT Datas, cIdChaves, Contas, Opers, Valors, Cotacaos " + ;
                                     "FROM SigMvCcr " + ;
                                     "WHERE Datas BETWEEN ?loc_tDtI AND ?loc_tDtF " + ;
                                     "AND Grupos = " + EscaparSQL(loc_cGru) + ;
                                     IIF(EMPTY(ALLTRIM(loc_cEmp)), "", " AND Emps = " + EscaparSQL(ALLTRIM(loc_cEmp))) + ;
                                     IIF(EMPTY(ALLTRIM(loc_cCon)), "", " AND Contas = " + EscaparSQL(ALLTRIM(loc_cCon))) + ;
                                     IIF(EMPTY(loc_cDbCr), "", " AND Opers = " + EscaparSQL(loc_cDbCr)) + ;
                                     IIF(loc_nSNA = 1, " AND NOT NFs = ?loc_cBrc", ;
                                         IIF(loc_nSNA = 2, " AND NFs = ?loc_cBrc", "")) + ;
                                     " ORDER BY Datas, cIdChaves, Contas, Opers, Valors, Cotacaos"

                        loc_nResult = SQLEXEC(gnConnHandle, loc_cQuery, "csSelecao1")
                        IF loc_nResult < 1
                            THIS.this_cMensagemErro = "Falha na conex" + CHR(227) + "o (csSelecao1)."
                            EXIT
                        ENDIF

                        SELECT csSelecao1
                        SCAN
                            SCATTER MEMVAR MEMO
                            INSERT INTO csSelecao FROM MEMVAR
                        ENDSCAN
                        IF USED("csSelecao1")
                            USE IN csSelecao1
                        ENDIF
                    ENDFOR

                    IF VARTYPE(loc_oBarra) = "O"
                        loc_oBarra.Complete()
                    ENDIF

                    IF !EMPTY(THIS.this_cMensagemErro)
                        loc_lSucesso = .F.
                    ELSE
                        UPDATE csSelecao SET Datas = NVL(csSelecao.Datas, CTOD(""))

                        SELECT DTOS(NVL(Datas, CTOD(""))) AS Datas, ;
                               PADR(Contas, 10, "_") + IIF(loc_lUni, "D", Opers) AS Contas, ;
                               SUM((Valors * Cotacaos) * IIF(Opers = "D", 1, -1)) AS Valors ;
                          FROM csSelecao a ;
                         GROUP BY 2, 1 ;
                          INTO CURSOR (THIS.this_cCursorDados) READWRITE

                        SELECT DISTINCT Contas ;
                          FROM csSelecao ;
                          INTO CURSOR csContas READWRITE

                        SELECT csContas
                        GO TOP
                        loc_oBarra = CREATEOBJECT("fwprogressbar", ;
                            "Processando contas...", RECCOUNT("csContas") + 1)
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Show()
                        ENDIF
                        SCAN
                            IF VARTYPE(loc_oBarra) = "O"
                                loc_oBarra.Update(.T.)
                            ENDIF
                            IF USED("cursor_4c_SigRemcdTmpCli")
                                USE IN cursor_4c_SigRemcdTmpCli
                            ENDIF
                            loc_nResult = SQLEXEC(gnConnHandle, ;
                                "SELECT iclis, rclis, razaos FROM SigCdCli WHERE iclis = " + ;
                                EscaparSQL(ALLTRIM(LEFT(csContas.Contas, 10))), ;
                                "cursor_4c_SigRemcdTmpCli")
                            IF loc_nResult >= 1
                                SELECT cursor_4c_SigRemcdTmpCli
                                GO TOP
                                IF !EOF()
                                    INSERT INTO cursor_4c_SigRemcdSigCdCli (IClis, RClis) ;
                                        VALUES (iclis, IIF(EMPTY(razaos), rclis, razaos))
                                ENDIF
                                USE IN cursor_4c_SigRemcdTmpCli
                            ENDIF
                            SELECT csContas
                        ENDSCAN
                        IF VARTYPE(loc_oBarra) = "O"
                            loc_oBarra.Complete()
                        ENDIF

                        SELECT (THIS.this_cCursorDados)
                        GO TOP

                        *-- Cursor-empty guard: sem isto, loc_lSucesso=.T. com o
                        *   cursor vazio abriria preview em branco sem avisar o
                        *   usuario (padrao #167 dos demais BOs REPORT)
                        IF RECCOUNT(THIS.this_cCursorDados) = 0
                            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                            loc_lSucesso = .F.
                        ELSE
                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio Cross-Table em preview na tela
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.GerarRelatorioMatriz("PREVIEW")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio Cross-Table com dialogo de impressora
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.GerarRelatorioMatriz("PRINT")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta o relatorio Cross-Table para um arquivo texto
    * (equivalente ao "Otherwise" do legado SigReMcd: tcOutput vira um caminho
    * de arquivo e a saida do REPORT FORM vai "TO FILE ... ASCII NOCONSOLE")
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_cArquivo = SYS(5) + CURDIR() + "SigReMcd_" + ;
                               STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                loc_lSucesso = THIS.GerarRelatorioMatriz(loc_cArquivo)
                IF loc_lSucesso AND FILE(loc_cArquivo)
                    MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Excel")
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarRelatorioMatriz - Chama o motor de impressao Cross-Table (utils\
    * sigremcd.prg), que monta um FRX dinamico a partir de this_cCursorDados
    * (campos Datas/Contas/Valors) e imprime/visualiza/exporta.
    * par_cSaida: "PREVIEW" | "PRINT" | caminho de arquivo (export)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE GerarRelatorioMatriz(par_cSaida)
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF !USED(THIS.this_cCursorDados)
                THIS.this_cMensagemErro = "Dados do relat" + CHR(243) + "rio n" + CHR(227) + "o preparados."
            ELSE
                SELECT (THIS.this_cCursorDados)
                GO TOP
                DO sigremcd WITH THIS.this_cCampoCabecalho, THIS.this_cTituloRelatorio, ;
                    THIS.this_cSubTituloRelatorio, par_cSaida, 0, THIS.this_cNomeEmpresaTopo, .T.
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarRelatorioMatriz")
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Retorna identificador do relatorio (composto pelos
    * filtros) para fins de auditoria.
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave
        loc_cChave = "RELMCD|" + ;
                     IIF(EMPTY(THIS.this_dDataI), "        ", DTOS(THIS.this_dDataI)) + "|" + ;
                     IIF(EMPTY(THIS.this_dDataF), "        ", DTOS(THIS.this_dDataF)) + "|" + ;
                     ALLTRIM(THIS.this_cCdEmpresa) + "|" + ;
                     ALLTRIM(THIS.this_cCdEstoque) + "|" + ;
                     TRANSFORM(THIS.this_nOptSelecao) + "|" + ;
                     TRANSFORM(THIS.this_nOpSnt) + "|" + ;
                     ALLTRIM(THIS.this_cGruposSelecionados)
        RETURN loc_cChave
    ENDPROC

ENDDEFINE

