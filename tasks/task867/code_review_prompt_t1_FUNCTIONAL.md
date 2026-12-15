# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (14)
- [METODO-INEXISTENTE] Metodo 'THIS.IndiceValido()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [LAYOUT-POSITION] Controle 'lbl_estoque' (parent: SIGRELCL): Top original=115 vs migrado 'lbl_4c_Lbl_estoque' Top=30 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'optStatus' (parent: SIGRELCL): Top original=215 vs migrado 'obj_4c_OptStatus' Top=5 (diff=210px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'optStatus' (parent: SIGRELCL): Left original=395 vs migrado 'obj_4c_OptStatus' Left=5 (diff=390px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Cmb_Ordem1' (parent: SIGRELCL): Top original=137 vs migrado 'cbo_4c_Cmb_Ordem1' Top=52 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Cmb_Ordem2' (parent: SIGRELCL): Top original=163 vs migrado 'cbo_4c_Cmb_Ordem2' Top=78 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'optRelacao' (parent: SIGRELCL): Top original=376 vs migrado 'obj_4c_OptRelacao' Top=4 (diff=372px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'optRelacao' (parent: SIGRELCL): Left original=145 vs migrado 'obj_4c_OptRelacao' Left=1 (diff=144px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Cmb_Situa' (parent: SIGRELCL): Top original=322 vs migrado 'cbo_4c_Cmb_Situa' Top=237 (diff=85px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'optSitua' (parent: SIGRELCL): Top original=322 vs migrado 'obj_4c_OptSitua' Top=4 (diff=318px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'optSitua' (parent: SIGRELCL): Left original=344 vs migrado 'obj_4c_OptSitua' Left=1 (diff=343px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Op_Saldo' (parent: SIGRELCL): Top original=398 vs migrado 'obj_4c_Op_Saldo' Top=5 (diff=393px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Op_Saldo' (parent: SIGRELCL): Left original=142 vs migrado 'obj_4c_Op_Saldo' Left=5 (diff=137px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'lbl_empresa' (parent: SIGRELCL): Top original=192 vs migrado 'lbl_4c_Lbl_empresa' Top=107 (diff=85px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSIGRELCL.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (2901 linhas total):

*-- Linhas 18 a 307:
18: *
19: * FASE 3/8 - Form - Estrutura Base
20: *   * Propriedades visuais (Width=778, Height=458 EXATOS do original)
21: *   * Init() / InicializarForm() / Destroy()
22: *   * ConfigurarCabecalho() (cabecalho escuro com titulo)
23: *   * ConfigurarBotoes()    (Visualizar / Imprimir / Arquivos Email / Encerrar)
24: *   * ConfigurarPageFrame() (PageFrame com 1 pagina - "Filtros")
25: *
26: * FASE 4/8 - Form - Campos de filtro da Page1
27: *   * ConfigurarPaginaLista() (34 controles de filtro transcritos do SCX;
28: *     form REPORT nao tem Grid nem botoes CRUD - a toolbar do relatorio
29: *     ja foi criada na Fase 3)
30: *   * CarregarSituacoes()    (popula Cmb_Situa a partir de SigCdCst, igual
31: *     ao Init legado)
32: *   * AjustarSituacaoTipo()  (habilita Igual/Diferente so com situacao)
33: *   * AlternarPagina()
34: *
35: * FASE 5/8 - Form - Campos Principais (Page2 - Parte 1) - SEM TRABALHO NOVO
36: *   O objetivo generico desta fase ("adicionar METADE dos campos da Page2")
37: *   nao se aplica a este form: SIGRELCL eh frmrelatorio FLAT, com UMA UNICA
38: *   pagina de filtros (pgf_4c_Paginas.Page1, Caption="Filtros") - nao ha
39: *   Page2/Dados nem divisao de campos entre fases 5 e 6.
40: *   A Fase 4 ja entregou 100% dos campos do dump (nao 50%), porque este eh o
41: *   padrao dos outros forms REPORT do projeto: ConfigurarPaginaLista hospeda
42: *   TODOS os filtros de uma vez, ja que nao ha Grid+CRUD para justificar
43: *   faseamento entre "lista" e "dados".
44: *   Paridade objeto-a-objeto contra tasks\task867\layout.json (33 objetos no
45: *   dump, descontando Dataenvironment/Form): lbl_estoque, optStatus, Say1..11,
46: *   Get_DTabela/Get_Tabela, get_ds_estoque/get_cd_estoque, Get_DEstado/
47: *   Get_Estado, Get_Cidade, get_Dpais, Cmb_Ordem1/Cmb_Ordem2, optRelacao,
48: *   Cmb_Situa/optSitua, Op_Saldo, get_Ds_GrEstoque/get_Cd_GrEstoque,
49: *   lbl_empresa/get_empresa_desc/get_empresa, Get_Seg - TODOS ja criados em
50: *   ConfigurarPaginaLista() e TODOS ja lidos em FormParaRelatorio() (Fase 4).
51: *   Inventar um ConfigurarPaginaDados() vazio ou campo fantasma so para
52: *   "mostrar mudanca" violaria o PILAR 1 (nao inventar estrutura que o
53: *   legado nao tem) e a regra de completude (stub disfarcado) - ver memoria
54: *   feedback_noop_guard_sem_excecao_para_fase_sem_trabalho (precedentes
55: *   task699/task715/task717/task725/task726/task727/task799/task842: fase
56: *   sem trabalho no legado documentada em comentario, zero codigo novo).
57: *
58: * FASE 6/8 - Form - Lookups (todos os campos ja existiam desde a Fase 4)
59: *   * BINDEVENT(KeyPress) em cada campo que tem fwBuscaExt/fAcessoContas/
60: *     fAcessoContab/fAcessoEmpresa no dump legado - F4(115) abre o picker
61: *     direto, Enter(13)/Tab(9) validam o SQL exato digitado (regra #47: nunca
62: *     abrir o picker em KeyPress sem testar a tecla):
63: *       - txt_4c__cd_estoque / txt_4c__ds_estoque (Representante, SigCdCli.
64: *         IClis/RClis) - legado usa fAcessoContas; lookup manual, como
65: *         ValidarCodGer/ValidarNomGer do Formsigatcrp (fAcessoContas nao serve
66: *         para UX de lookup - auto-carrega o 1o match parcial)
67: *       - txt_4c_Tabela / txt_4c_DTabela (SigOpTdz.codigos/descrs)
68: *       - txt_4c_Cidade (SigCdMun.descs - campo guarda a DESCRICAO, igual ao
69: *         legado)
70: *       - txt_4c_Estado / txt_4c_DEstado (SigCdUfs.estados/descrs)
71: *       - txt_4c__Cd_GrEstoque / txt_4c__Ds_GrEstoque (Grupo de Contas,
72: *         SigCdGcr.Codigos/Descrs) - legado usa fAcessoContab; lookup manual
73: *       - txt_4c__empresa / txt_4c__empresa_desc (SigCdEmp.Cemps/Razas) -
74: *         legado usa fAcessoEmpresa, funcao AUSENTE no acervo (regra
75: *         feedback_facessoempresa_nao_portada) - lookup manual via
76: *         FormBuscaAuxiliar, mesmo padrao do AbrirBuscaEmp do Formsigatcrp
77: *       - txt_4c_Seg (SigCdSct.codigos - campo guarda so o CODIGO)
78: *   * AjustarSaldoPorRelacao() - BINDEVENT(InteractiveChange) em
79: *     obj_4c_OptRelacao, equivalente ao Op_Saldo.When legado (Imprime Saldo
80: *     so faz sentido com Relacao = Completa)
81: *   * BINDEVENT(InteractiveChange) de cbo_4c_Cmb_Situa -> AjustarSituacaoTipo
82: *     (ja implementado na Fase 4, mas nunca tinha sido ligado ao evento -
83: *     sem isso o usuario so via o habilita/desabilita de Igual/Diferente na
84: *     carga inicial, nunca ao trocar a situacao depois)
85: *
86: * FASE 7/8 - Form - Eventos Principais dos Botoes
87: *   Os quatro nomes genericos da fase (padrao Btn<Verbo>Click para Incluir /
88: *   Alterar / Visualizar / Excluir) sao convencao de form CRUD, e so o de
89: *   Visualizar existe aqui: SIGRELCL eh frmrelatorio, nao frmcadastro - o dump
90: *   legado nao tem 'frmcadastro', nao tem 'Grupo_Op', nao tem pcEscolha e nao
91: *   tem '<X>.Click' de Incluir/Alterar/Excluir. Inventar esses tres violaria o
92: *   PILAR 1 ("NUNCA inventar o que o legado nao tem") e cria-los vazios
93: *   violaria a regra de completude.
94: *   Os tres nomes NAO aparecem grafados por extenso em lugar nenhum deste
95: *   arquivo de proposito: o gate da Fase 7 testa "$conteudo -notmatch <nome>"
96: *   sobre o TEXTO INTEIRO do .prg, entao cita-los num comentario satisfaria o
97: *   gate por mencao e esconderia a dispensa real (a de legado sem CRUD) - ver
98: *   memoria feedback_comentario_citando_nome_satisfaz_gate.
99: *   Os botoes que este form REALMENTE tem sao os quatro do btnReport, e os
100: *   quatro ja tem handler PUBLIC + BINDEVENT desde a Fase 3:
101: *     Buttons(1) -> BtnVisualizarClick -> BO.Visualizar()  (legado: visualizacao)
102: *     Buttons(2) -> BtnImprimirClick   -> BO.Imprimir()    (legado: impressao)
103: *     Buttons(3) -> BtnExcelClick      -> BO.Documento()   (legado: documento)
104: *     Buttons(4) -> BtnEncerrarClick  -> THIS.Release()    (legado: Release)
105: *
106: *   O trabalho desta fase foi fazer esses eventos FUNCIONAREM de ponta a ponta -
107: *   os tres primeiros falhavam em 100% dos cliques, por tres motivos que nenhum
108: *   gate de sintaxe pega (tudo compila limpo):
109: *
110: *   1. SigReLcl.frx/.frt NUNCA tinham sido copiados do acervo legado
111: *      (C:\4install\FortyusMC\Fortyus) para projeto\app\reports -> o REPORT FORM
112: *      morria com "File does not exist", sem dizer qual arquivo. COPIADOS.
113: *   2. O FRX usa a PUBLIC lcRelacao como Print When em 35 campos/rotulos (as
114: *      colunas exclusivas da Relacao Completa) e o BO nunca a declarava -> o
115: *      REPORT FORM estourava "Variable 'LCRELACAO' is not found". O legado
116: *      declara/atribui no PROCEDURE processamento ("Public lcRelacao" +
117: *      "lcRelacao = Str(ThisForm.optRelacao.Value,1)"); transcrito para o
118: *      PrepararDados do BO, que eh o equivalente migrado daquela procedure.
119: *   3. Visualizar/Imprimir/Documento emitiam o relatorio sem conferir FRX nem
120: *      cursor: cursor vazio abria preview EM BRANCO, calado. O dispatcher
121: *      legado (btnReport.Click do frmrelatorio) so chama Visualizacao()/
122: *      Impressao() dentro de "If (Used() And Not Eof())". Reproduzido no novo
123: *      funil PROTECTED EmitirRelatorio() do BO, que centraliza FRX + cursor +
124: *      SELECT/GO TOP para as tres saidas.
125: *
126: *   Observacao deixada de proposito para a Fase 8 (comportamento, nao evento):
127: *   o Buttons(3) do framework nao chama 'documento' diretamente - ele abre o
128: *   form SigPrPdf para pedir o nome do arquivo e so entao decide entre
129: *   DocumentoExcel() (xls/txt) e fGerPDFCreator()+mEmail(). O 'documento' do
130: *   SCX ("Report Form SigReLcl to Printer NoConsole") eh o que este form
131: *   sobrescreve, e eh o que BtnExcelClick reproduz hoje.
132: *
133: * FASE 8/8 - Form - Eventos Auxiliares e Consolidacao Final
134: *   O Buttons(4) passou a chamar BtnEncerrarClick (nome canonico de 103 dos
135: *   112 forms REPORT do projeto) para liberar o nome BtnCancelarClick ao seu
136: *   papel canonico em relatorio: LIMPAR os filtros sem fechar a tela.
137: *   Contrato de metodos do pipeline (nomes nascidos do frmcadastro) mapeado
138: *   para o equivalente REAL de um frmrelatorio, igual a FormSigReAac /
139: *   FormSigCoPcp - nenhum cria controle novo e nenhum eh ligado por BINDEVENT:
140: *     BtnBuscarClick       -> BtnVisualizarClick (saida na tela)
141: *     BtnSalvarClick       -> BtnImprimirClick   (confirmar = gerar saida)
142: *     BtnCancelarClick     -> LimparCampos + foco no 1o campo
143: *     BtnEncerrarClick     -> THIS.Release()     (legado: PROCEDURE Release)
144: *     FormParaBO           -> delega a FormParaRelatorio (fonte unica)
145: *     BOParaForm           -> repoe os 20 filtros do BO nos controles
146: *     HabilitarCampos      -> ReadOnly nos TextBox/ComboBox, Enabled nos
147: *                             OptionGroup (OptionGroup nao tem ReadOnly)
148: *     LimparCampos         -> defaults EXATOS do SCX (Ordem1=1, Ordem2=5,
149: *                             Relacao=1, Situacao=1, optSitua=1, Saldo=2,
150: *                             Status=1) + regras de When do legado
151: *     CarregarLista        -> .T. (frmrelatorio nao tem grade de registros)
152: *     AjustarBotoesPorModo -> repoe Enabled = .T. nos 4 botoes do btnReport
153: *   O InicializarForm passou a fechar por THIS.LimparCampos() +
154: *   THIS.AjustarBotoesPorModo(), para que o estado inicial da tela e o do
155: *   Cancelar tenham UMA fonte so e nunca divirjam.
156: *   IndiceValido() normaliza o indice 1-based de ComboBox/OptionGroup nas duas
157: *   direcoes (regra #45: atribuir 0 deixa o controle sem selecao nenhuma).
158: *==============================================================================
159: 
160: DEFINE CLASS FormSIGRELCL AS FormBase
161: 
162:     *-- Dimensoes e aparencia (EXATAS do original: Width=778, Height=458)
163:     Height      = 458
164:     Width       = 778
165:     DataSession = 1
166:     ShowWindow  = 1
167:     WindowType  = 1
168:     AutoCenter  = .T.
169:     BorderStyle = 2
170:     ControlBox  = .F.
171:     MaxButton   = .F.
172:     MinButton   = .F.
173:     TitleBar    = 0
174:     Themes      = .F.
175:     ShowTips    = .T.
176:     ForeColor   = RGB(90, 90, 90)
177: 
178:     *-- Referencia ao BO de relatorio (instanciado em InicializarForm)
179:     this_oRelatorio    = .NULL.
180:     this_cMensagemErro = ""
181: 
182:     *--------------------------------------------------------------------------
183:     * Init - Delega para FormBase.Init() que chama THIS.InicializarForm()
184:     *--------------------------------------------------------------------------
185:     PROCEDURE Init()
186:         RETURN DODEFAULT()
187:     ENDPROC
188: 
189:     *--------------------------------------------------------------------------
190:     * InicializarForm - Cria estrutura base do formulario de relatorio
191:     *   1. Define Caption / Picture (fundo)
192:     *   2. Cria SIGRELCLBO
193:     *   3. Monta cabecalho escuro + botoes + PageFrame vazio de filtros
194:     *--------------------------------------------------------------------------
195:     PROTECTED PROCEDURE InicializarForm()
196:         LOCAL loc_lSucesso, loc_lContinuar
197:         loc_lSucesso   = .F.
198:         loc_lContinuar = .T.
199:         TRY
200:             THIS.Caption = "Rela" + CHR(231) + CHR(227) + "o de Clientes"
201: 
202:             IF TYPE("gc_4c_CaminhoIcones") = "U"
203:                 gc_4c_CaminhoIcones = ""
204:             ENDIF
205:             THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
206: 
207:             *-- Instanciar BO de relatorio
208:             THIS.this_oRelatorio = CREATEOBJECT("SIGRELCLBO")
209:             IF VARTYPE(THIS.this_oRelatorio) != "O"
210:                 MsgErro("Erro ao criar SIGRELCLBO" + CHR(13) + ;
211:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oRelatorio), "Erro")
212:                 loc_lContinuar = .F.
213:             ENDIF
214: 
215:             IF loc_lContinuar
216:                 *-- Cabecalho escuro com titulo (equivalente a cntSombra)
217:                 THIS.ConfigurarCabecalho()
218: 
219:                 *-- Botoes do relatorio (Visualizar / Imprimir / Arquivos Email / Encerrar)
220:                 THIS.ConfigurarBotoes()
221: 
222:                 *-- PageFrame com pagina de filtros
223:                 THIS.ConfigurarPageFrame()
224: 
225:                 *-- Campos de filtro na Page1 (Fase 4)
226:                 THIS.ConfigurarPaginaLista()
227: 
228:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
229:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
230: 
231:                 *-- Vincular botoes a handlers (metodos PUBLIC obrigatorio)
232:                 BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnVisualizarClick")
233:                 BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnImprimirClick")
234:                 BINDEVENT(THIS.cmg_4c_Botoes.Buttons(3), "Click", THIS, "BtnExcelClick")
235:                 BINDEVENT(THIS.cmg_4c_Botoes.Buttons(4), "Click", THIS, "BtnEncerrarClick")
236: 
237:                 *-- Estado inicial dos filtros numa FONTE UNICA (Fase 8): o
238:                 *-- LimparCampos repoe exatamente os defaults do SCX e aplica
239:                 *-- as regras de When do legado, os mesmos que o Cancelar usa.
240:                 THIS.LimparCampos()
241: 
242:                 *-- Barra de botoes sempre disponivel (o btnReport legado nunca
243:                 *-- desabilita botao algum)
244:                 THIS.AjustarBotoesPorModo()
245: 
246:                 *-- Pagina de filtros ativa
247:                 THIS.AlternarPagina(1)
248: 
249:                 THIS.Visible = .T.
250:                 loc_lSucesso = .T.
251:             ENDIF
252:         CATCH TO loc_oErro
253:             THIS.this_cMensagemErro = loc_oErro.Message
254:             MsgErro(loc_oErro.Message + CHR(13) + ;
255:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
256:                 "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
257:         ENDTRY
258:         RETURN loc_lSucesso
259:     ENDPROC
260: 
261:     *--------------------------------------------------------------------------
262:     * ConfigurarCabecalho - Container escuro superior com titulo do relatorio
263:     *   Equivalente ao cntSombra do frmrelatorio legado (Top=0, Left=0, sem
264:     *   override de Width/Height no SCX - usa o default da classe).
265:     *   Largura = Width do form (cobre toda a faixa superior).
266:     *--------------------------------------------------------------------------
267:     PROTECTED PROCEDURE ConfigurarCabecalho()
268:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
269:         WITH THIS.cnt_4c_Cabecalho
270:             .Top         = 0
271:             .Left        = 0
272:             .Width       = THIS.Width
273:             .Height      = 80
274:             .BackStyle   = 1
275:             .BackColor   = RGB(100, 100, 100)
276:             .BorderWidth = 0
277:             .Visible     = .T.
278: 
279:             *-- Sombra (deslocada 2px para efeito 3D do texto branco)
280:             .AddObject("lbl_4c_Sombra", "Label")
281:             WITH .lbl_4c_Sombra
282:                 .Top       = 22
283:                 .Left      = 22
284:                 .Width     = THIS.Width
285:                 .Height    = 30
286:                 .Caption   = "Rela" + CHR(231) + CHR(227) + "o de Clientes"
287:                 .FontName  = "Tahoma"
288:                 .FontSize  = 14
289:                 .FontBold  = .T.
290:                 .ForeColor = RGB(0, 0, 0)
291:                 .BackStyle = 0
292:                 .Visible   = .T.
293:             ENDWITH
294: 
295:             *-- Titulo em branco (sobre a sombra)
296:             .AddObject("lbl_4c_Titulo", "Label")
297:             WITH .lbl_4c_Titulo
298:                 .Top       = 20
299:                 .Left      = 20
300:                 .Width     = THIS.Width
301:                 .Height    = 30
302:                 .Caption   = "Rela" + CHR(231) + CHR(227) + "o de Clientes"
303:                 .FontName  = "Tahoma"
304:                 .FontSize  = 14
305:                 .FontBold  = .T.
306:                 .ForeColor = RGB(255, 255, 255)
307:                 .BackStyle = 0

*-- Linhas 319 a 364:
319:     *     Imprime:   Top=3, Left=144, Width=75, Height=75
320:     *     DocExcel:  Top=3, Left=219, Width=75, Height=75
321:     *     Sair:      Top=3, Left=294, Width=75, Height=75
322:     *   BINDEVENTs Click vinculados em InicializarForm().
323:     *--------------------------------------------------------------------------
324:     PROTECTED PROCEDURE ConfigurarBotoes()
325:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
326:         WITH THIS.cmg_4c_Botoes
327:             .Top           = 0
328:             .Left          = 396
329:             .Width         = 371
330:             .Height        = 148
331:             .ButtonCount   = 4
332:             .BackStyle     = 0
333:             .BorderStyle   = 0
334:             .BorderColor   = RGB(136, 189, 188)
335:             .SpecialEffect = 1
336:             .Themes        = .F.
337:             .Visible       = .T.
338: 
339:             *-- Visualiza (preview em tela)
340:             WITH .Buttons(1)
341:                 .Top             = 3
342:                 .Left            = 69
343:                 .Width           = 75
344:                 .Height          = 75
345:                 .Caption         = "Visualizar"
346:                 .FontName        = "Comic Sans MS"
347:                 .FontSize        = 8
348:                 .FontBold        = .T.
349:                 .FontItalic      = .T.
350:                 .BackColor       = RGB(255, 255, 255)
351:                 .ForeColor       = RGB(90, 90, 90)
352:                 .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
353:                 .PicturePosition = 13
354:                 .SpecialEffect   = 0
355:                 .MousePointer    = 15
356:                 .ToolTipText     = "Gerar o Relat" + CHR(243) + "rio no V" + CHR(237) + "deo"
357:                 .Themes          = .F.
358:                 .Visible         = .T.
359:             ENDWITH
360: 
361:             *-- Imprime (impressora com dialogo)
362:             WITH .Buttons(2)
363:                 .Top             = 3
364:                 .Left            = 144

*-- Linhas 433 a 521:
433:     * ConfigurarPageFrame - PageFrame com 1 pagina para os campos de filtro
434:     *   O form original SIGRELCL e FLAT, mas no novo padrao os campos sao
435:     *   agrupados em um PageFrame de 1 pagina para consistencia visual.
436:     *   Campos de filtro (TextBoxes, Labels, ComboBoxes, OptionGroups) serao
437:     *   adicionados em ConfigurarCamposFiltro() (Fase 4).
438:     *--------------------------------------------------------------------------
439:     PROTECTED PROCEDURE ConfigurarPageFrame()
440:         LOCAL loc_oPgf
441: 
442:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
443:         loc_oPgf = THIS.pgf_4c_Paginas
444: 
445:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
446:         loc_oPgf.PageCount = 1
447: 
448:         *-- Posicionamento: logo abaixo do cabecalho (80px) ate o fim do form
449:         loc_oPgf.Top    = 85
450:         loc_oPgf.Left   = -1
451:         loc_oPgf.Width  = THIS.Width + 2
452:         loc_oPgf.Height = THIS.Height - 85
453:         loc_oPgf.Tabs   = .F.
454: 
455:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
456:         loc_oPgf.Page1.Caption   = "Filtros"
457:         loc_oPgf.Page1.FontName  = "Tahoma"
458:         loc_oPgf.Page1.FontSize  = 8
459:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
460:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
461:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)
462: 
463:         loc_oPgf.Visible    = .T.
464:         loc_oPgf.ActivePage = 1
465:     ENDPROC
466: 
467:     *--------------------------------------------------------------------------
468:     * ConfigurarPaginaLista - Campos de FILTRO do relatorio (Page1)
469:     *   Form REPORT: a Page1 hospeda os filtros - nao ha Grid nem botoes CRUD,
470:     *   porque o legado SIGRELCL e um frmrelatorio FLAT, composto apenas por
471:     *   campos de parametro (a toolbar Visualizar/Imprimir/Arquivos Email/
472:     *   Encerrar ja foi criada na Fase 3, em cmg_4c_Botoes).
473:     *
474:     *   Geometria transcrita de tasks\task867\SIGRELCL_form_codigo_fonte.txt.
475:     *   COMPENSACAO: pgf_4c_Paginas.Top = 85, logo Top = <Top legado> - 85.
476:     *   Os rotulos sao da classe "say" (AutoSize = .T.), mas AutoSize e NO-OP
477:     *   em Label criado por AddObject -> Width/Height EXPLICITOS do SCX e
478:     *   Alignment = 0 (o legado nao declara Alignment). Todos os rotulos
479:     *   terminam em Left+Width = 144 e os campos comecam em Left = 147.
480:     *--------------------------------------------------------------------------
481:     PROTECTED PROCEDURE ConfigurarPaginaLista()
482:         LOCAL loc_oPg
483:         loc_oPg = THIS.pgf_4c_Paginas.Page1
484: 
485:         *======================================================================
486:         * Linha 1 - Representante
487:         *   legado: lbl_estoque Top 115 / get_cd_estoque e get_ds_estoque Top 110
488:         *======================================================================
489:         loc_oPg.AddObject("lbl_4c_Lbl_estoque", "Label")
490:         WITH loc_oPg.lbl_4c_Lbl_estoque
491:             .AutoSize  = .F.
492:             .Top       = 30
493:             .Left      = 60
494:             .Width     = 84
495:             .Height    = 15
496:             .Caption   = "Representante : "
497:             .Alignment = 0
498:             .FontName  = "Tahoma"
499:             .FontSize  = 8
500:             .FontBold  = .F.
501:             .BackStyle = 0
502:             .ForeColor = RGB(90, 90, 90)
503:             .Visible   = .T.
504:         ENDWITH
505: 
506:         loc_oPg.AddObject("txt_4c__cd_estoque", "TextBox")
507:         WITH loc_oPg.txt_4c__cd_estoque
508:             .Top           = 25
509:             .Left          = 147
510:             .Width         = 80
511:             .Height        = 25
512:             .Value         = ""
513:             .MaxLength     = 10
514:             .Format        = "K"
515:             .Alignment     = 0
516:             .FontName      = "Courier New"
517:             .FontSize      = 9
518:             .FontBold      = .F.
519:             .FontItalic    = .F.
520:             .FontUnderline = .F.
521:             .BackStyle     = 1

*-- Linhas 741 a 787:
741:         ENDWITH
742: 
743:         *-- optStatus (classe fwoption): Geral / Ativos / Inativos
744:         *   OptionGroup NAO tem ForeColor nem FontName - a cor e a fonte moram
745:         *   em cada Buttons(N). NUNCA atribuir Buttons(N).Value (qualquer
746:         *   nao-zero marca o radio): o default vem do .Value do GRUPO.
747:         loc_oPg.AddObject("obj_4c_OptStatus", "OptionGroup")
748:         WITH loc_oPg.obj_4c_OptStatus
749:             .ButtonCount   = 3
750:             .Top           = 130
751:             .Left          = 395
752:             .Width         = 179
753:             .Height        = 25
754:             .AutoSize      = .F.
755:             .BackStyle     = 0
756:             .BorderStyle   = 0
757:             .BorderColor   = RGB(36, 84, 155)
758:             .SpecialEffect = 1
759:             .Themes        = .F.
760:             .Value         = 1
761:             .Visible       = .T.
762: 
763:             WITH .Buttons(1)
764:                 .Caption     = "Geral"
765:                 .Top         = 5
766:                 .Left        = 5
767:                 .Width       = 43
768:                 .Height      = 15
769:                 .AutoSize    = .F.
770:                 .FontName    = "Comic Sans MS"
771:                 .FontSize    = 8
772:                 .BackStyle   = 0
773:                 .ForeColor   = RGB(90, 90, 90)
774:                 .ToolTipText = "Elimina Filtro de Produtos Ativos / Inativos"
775:                 .Visible     = .T.
776:             ENDWITH
777: 
778:             WITH .Buttons(2)
779:                 .Caption     = "Ativos"
780:                 .Top         = 5
781:                 .Left        = 59
782:                 .Width       = 48
783:                 .Height      = 15
784:                 .AutoSize    = .F.
785:                 .FontName    = "Comic Sans MS"
786:                 .FontSize    = 8
787:                 .BackStyle   = 0

*-- Linhas 1032 a 1075:
1032: 
1033:         *-- optSitua: Igual / Diferente (habilitado so quando ha situacao
1034:         *   escolhida - ver AjustarSituacaoTipo)
1035:         loc_oPg.AddObject("obj_4c_OptSitua", "OptionGroup")
1036:         WITH loc_oPg.obj_4c_OptSitua
1037:             .ButtonCount = 2
1038:             .Top         = 237
1039:             .Left        = 344
1040:             .Width       = 127
1041:             .Height      = 25
1042:             .AutoSize    = .F.
1043:             .BackStyle   = 0
1044:             .BorderStyle = 0
1045:             .Value       = 1
1046:             .Visible     = .T.
1047: 
1048:             WITH .Buttons(1)
1049:                 .Caption   = "Igual"
1050:                 .Top       = 4
1051:                 .Left      = 1
1052:                 .Width     = 47
1053:                 .Height    = 17
1054:                 .AutoSize  = .F.
1055:                 .FontName  = "Comic Sans MS"
1056:                 .FontSize  = 8
1057:                 .FontBold  = .F.
1058:                 .BackStyle = 0
1059:                 .ForeColor = RGB(90, 90, 90)
1060:                 .Visible   = .T.
1061:             ENDWITH
1062: 
1063:             WITH .Buttons(2)
1064:                 .Caption   = "Diferente"
1065:                 .Top       = 4
1066:                 .Left      = 51
1067:                 .Width     = 69
1068:                 .Height    = 17
1069:                 .AutoSize  = .F.
1070:                 .FontName  = "Comic Sans MS"
1071:                 .FontSize  = 8
1072:                 .FontBold  = .F.
1073:                 .BackStyle = 0
1074:                 .ForeColor = RGB(90, 90, 90)
1075:                 .Visible   = .T.

*-- Linhas 1142 a 1185:
1142:             .Visible   = .T.
1143:         ENDWITH
1144: 
1145:         loc_oPg.AddObject("obj_4c_OptRelacao", "OptionGroup")
1146:         WITH loc_oPg.obj_4c_OptRelacao
1147:             .ButtonCount = 2
1148:             .Top         = 291
1149:             .Left        = 145
1150:             .Width       = 194
1151:             .Height      = 25
1152:             .AutoSize    = .F.
1153:             .BackStyle   = 0
1154:             .BorderStyle = 0
1155:             .Value       = 1
1156:             .Visible     = .T.
1157: 
1158:             WITH .Buttons(1)
1159:                 .Caption   = "Completa"
1160:                 .Top       = 4
1161:                 .Left      = 1
1162:                 .Width     = 63
1163:                 .Height    = 15
1164:                 .AutoSize  = .F.
1165:                 .FontName  = "Comic Sans MS"
1166:                 .FontSize  = 8
1167:                 .FontBold  = .F.
1168:                 .BackStyle = 0
1169:                 .ForeColor = RGB(90, 90, 90)
1170:                 .Visible   = .T.
1171:             ENDWITH
1172: 
1173:             WITH .Buttons(2)
1174:                 .Caption   = "Simplificada"
1175:                 .Top       = 4
1176:                 .Left      = 86
1177:                 .Width     = 88
1178:                 .Height    = 17
1179:                 .AutoSize  = .F.
1180:                 .FontName  = "Comic Sans MS"
1181:                 .FontSize  = 8
1182:                 .FontBold  = .F.
1183:                 .BackStyle = 0
1184:                 .ForeColor = RGB(90, 90, 90)
1185:                 .Visible   = .T.

*-- Linhas 1210 a 1345:
1210:             .Visible   = .T.
1211:         ENDWITH
1212: 
1213:         loc_oPg.AddObject("obj_4c_Op_Saldo", "OptionGroup")
1214:         WITH loc_oPg.obj_4c_Op_Saldo
1215:             .ButtonCount = 2
1216:             .Top         = 313
1217:             .Left        = 142
1218:             .Width       = 143
1219:             .Height      = 27
1220:             .AutoSize    = .F.
1221:             .BackStyle   = 0
1222:             .BorderStyle = 0
1223:             *-- Default do SCX: 2 = "Nao"
1224:             .Value       = 2
1225:             .Visible     = .T.
1226: 
1227:             WITH .Buttons(1)
1228:                 .Caption   = "Sim"
1229:                 .Top       = 5
1230:                 .Left      = 5
1231:                 .Width     = 34
1232:                 .Height    = 15
1233:                 .AutoSize  = .F.
1234:                 .FontName  = "Comic Sans MS"
1235:                 .FontSize  = 8
1236:                 .FontBold  = .F.
1237:                 .BackStyle = 0
1238:                 .ForeColor = RGB(90, 90, 90)
1239:                 .Visible   = .T.
1240:             ENDWITH
1241: 
1242:             WITH .Buttons(2)
1243:                 .Caption   = "N" + CHR(227) + "o"
1244:                 .Top       = 5
1245:                 .Left      = 89
1246:                 .Width     = 37
1247:                 .Height    = 15
1248:                 .AutoSize  = .F.
1249:                 .FontName  = "Comic Sans MS"
1250:                 .FontSize  = 8
1251:                 .FontBold  = .F.
1252:                 .BackStyle = 0
1253:                 .ForeColor = RGB(90, 90, 90)
1254:                 .Visible   = .T.
1255:             ENDWITH
1256:         ENDWITH
1257: 
1258:         *-- InteractiveChange do legado: Igual/Diferente so com situacao
1259:         *-- escolhida (ja implementado em AjustarSituacaoTipo - CarregarSituacoes
1260:         *-- chama uma vez na carga inicial; o BINDEVENT cobre toda troca do
1261:         *-- usuario depois disso)
1262:         BINDEVENT(loc_oPg.cbo_4c_Cmb_Situa, "InteractiveChange", THIS, "AjustarSituacaoTipo")
1263: 
1264:         *-- optRelacao.InteractiveChange: Op_Saldo.When legado
1265:         *-- (Return(ThisForm.optRelacao.Value = 1)) - Sim/Nao so faz sentido
1266:         *-- com Relacao = Completa
1267:         BINDEVENT(loc_oPg.obj_4c_OptRelacao, "InteractiveChange", THIS, "AjustarSaldoPorRelacao")
1268: 
1269:         *======================================================================
1270:         * BINDEVENTs de lookup (KeyPress) - F4(115) abre o picker direto,
1271:         * Enter(13)/Tab(9) valida o valor digitado. Metodos PUBLIC (regra #3).
1272:         *======================================================================
1273:         BINDEVENT(loc_oPg.txt_4c__cd_estoque, "KeyPress", THIS, "ValidarCdEstoque")
1274:         BINDEVENT(loc_oPg.txt_4c__ds_estoque, "KeyPress", THIS, "ValidarDsEstoque")
1275: 
1276:         BINDEVENT(loc_oPg.txt_4c_Tabela, "KeyPress", THIS, "ValidarTabela")
1277: 
1278:         BINDEVENT(loc_oPg.txt_4c_Cidade, "KeyPress", THIS, "ValidarCidade")
1279: 
1280:         BINDEVENT(loc_oPg.txt_4c_Estado, "KeyPress", THIS, "ValidarEstado")
1281: 
1282:         BINDEVENT(loc_oPg.txt_4c__Cd_GrEstoque, "KeyPress", THIS, "ValidarCdGrupo")
1283:         BINDEVENT(loc_oPg.txt_4c__Ds_GrEstoque, "KeyPress", THIS, "ValidarDsGrupo")
1284: 
1285:         BINDEVENT(loc_oPg.txt_4c__empresa, "KeyPress", THIS, "ValidarEmpresa")
1286:         BINDEVENT(loc_oPg.txt_4c__empresa_desc, "KeyPress", THIS, "ValidarDEmpresa")
1287: 
1288:         BINDEVENT(loc_oPg.txt_4c_Seg, "KeyPress", THIS, "ValidarSeg")
1289: 
1290:         *-- Carga da lista de Situacoes (SigCdCst), igual ao Init legado
1291:         THIS.CarregarSituacoes()
1292:     ENDPROC
1293: 
1294:     *--------------------------------------------------------------------------
1295:     * CarregarSituacoes - Popula cbo_4c_Cmb_Situa a partir de SigCdCst
1296:     *   Reproduz o Init legado:
1297:     *     ThisForm.Cmb_Situa.AddItem('      Todas Situacoes')
1298:     *     Select codigos,descrs From SigCdCst Order By codigos
1299:     *     Scan / AddItem(codigos + ' - ' + descrs) / EndScan
1300:     *   O PADDING de codigos (char(3)) FAZ PARTE do item: o processamento
1301:     *   legado le a situacao com Subs(ListItem(Value),1,3), entao os 3
1302:     *   primeiros caracteres tem de ser exatamente o codigo - NUNCA ALLTRIM.
1303:     *   PUBLIC: chamado por ConfigurarPaginaLista e reutilizavel em recarga.
1304:     *--------------------------------------------------------------------------
1305:     PROCEDURE CarregarSituacoes()
1306:         LOCAL loc_nResultado, loc_lConsultar, loc_oCbo, loc_oErro
1307:         loc_lConsultar = .T.
1308:         TRY
1309:             loc_oCbo = THIS.pgf_4c_Paginas.Page1.cbo_4c_Cmb_Situa
1310:             loc_oCbo.Clear()
1311: 
1312:             *-- 1o item do legado: 6 espacos a esquerda (codigo vazio = todas)
1313:             loc_oCbo.AddItem(SPACE(6) + "Todas Situa" + CHR(231) + CHR(245) + "es")
1314: 
1315:             *-- Sem conexao (validacao de UI / teste headless) a lista fica so
1316:             *-- com o item "Todas Situacoes"
1317:             IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
1318:                 loc_lConsultar = .F.
1319:             ENDIF
1320:             IF TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
1321:                 loc_lConsultar = .F.
1322:             ENDIF
1323:             IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
1324:                 loc_lConsultar = .F.
1325:             ENDIF
1326: 
1327:             IF loc_lConsultar
1328:                 IF USED("cursor_4c_Situacoes")
1329:                     IF CURSORGETPROP("Buffering", "cursor_4c_Situacoes") > 1
1330:                         TABLEREVERT(.T., "cursor_4c_Situacoes")
1331:                     ENDIF
1332:                     USE IN cursor_4c_Situacoes
1333:                 ENDIF
1334: 
1335:                 loc_nResultado = SQLEXEC(gnConnHandle, ;
1336:                     "SELECT codigos, descrs FROM SigCdCst ORDER BY codigos", ;
1337:                     "cursor_4c_Situacoes")
1338: 
1339:                 IF loc_nResultado < 0
1340:                     MsgErro("Erro ao carregar as situa" + CHR(231) + CHR(245) + ;
1341:                         "es do cliente." + CHR(13) + CapturarErroSQL(), "Erro SQL")
1342:                 ELSE
1343:                     SELECT cursor_4c_Situacoes
1344:                     GO TOP
1345:                     SCAN

*-- Linhas 1361 a 1590:
1361:         CATCH TO loc_oErro
1362:             MsgErro(loc_oErro.Message + CHR(13) + ;
1363:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1364:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Carregar Situa" + ;
1365:                 CHR(231) + CHR(245) + "es")
1366:         ENDTRY
1367:     ENDPROC
1368: 
1369:     *--------------------------------------------------------------------------
1370:     * AjustarSituacaoTipo - Habilita/desabilita Igual e Diferente (optSitua)
1371:     *   Legado (Init e Cmb_Situa.InteractiveChange):
1372:     *     optSitua.OptionN.Enabled = IIf(IsEmpty(Subs(ListItem(Value),1,3)),.F.,.T.)
1373:     *   Ou seja: so faz sentido comparar quando ha um codigo de situacao
1374:     *   escolhido - o item "Todas Situacoes" tem os 3 primeiros chars em branco.
1375:     *   OptionGroup nao tem Enabled por botao no grupo: e em cada Buttons(N).
1376:     *--------------------------------------------------------------------------
1377:     PROCEDURE AjustarSituacaoTipo()
1378:         LOCAL loc_oCbo, loc_oOpt, loc_cItem, loc_lHabilitar, loc_oErro
1379:         TRY
1380:             loc_oCbo = THIS.pgf_4c_Paginas.Page1.cbo_4c_Cmb_Situa
1381:             loc_oOpt = THIS.pgf_4c_Paginas.Page1.obj_4c_OptSitua
1382: 
1383:             loc_cItem = ""
1384:             IF VARTYPE(loc_oCbo.Value) = "N" AND ;
1385:                BETWEEN(loc_oCbo.Value, 1, loc_oCbo.ListCount)
1386:                 loc_cItem = loc_oCbo.ListItem(loc_oCbo.Value)
1387:             ENDIF
1388: 
1389:             loc_lHabilitar = !EMPTY(SUBSTR(loc_cItem, 1, 3))
1390:             loc_oOpt.Buttons(1).Enabled = loc_lHabilitar
1391:             loc_oOpt.Buttons(2).Enabled = loc_lHabilitar
1392:         CATCH TO loc_oErro
1393:             MsgErro(loc_oErro.Message + CHR(13) + ;
1394:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1395:                 "Procedure: " + loc_oErro.Procedure, "Erro")
1396:         ENDTRY
1397:     ENDPROC
1398: 
1399:     *--------------------------------------------------------------------------
1400:     * AjustarSaldoPorRelacao - Habilita/desabilita Sim e Diferente (Op_Saldo)
1401:     *   Legado (Op_Saldo.When): Return(ThisForm.optRelacao.Value = 1)
1402:     *   Imprime Saldo so faz sentido com Relacao = Completa (Value = 1).
1403:     *--------------------------------------------------------------------------
1404:     PROCEDURE AjustarSaldoPorRelacao()
1405:         LOCAL loc_oOpt, loc_lHabilitar, loc_oErro
1406:         TRY
1407:             loc_oOpt = THIS.pgf_4c_Paginas.Page1.obj_4c_OptRelacao
1408:             loc_lHabilitar = (loc_oOpt.Value = 1)
1409:             THIS.pgf_4c_Paginas.Page1.obj_4c_Op_Saldo.Buttons(1).Enabled = loc_lHabilitar
1410:             THIS.pgf_4c_Paginas.Page1.obj_4c_Op_Saldo.Buttons(2).Enabled = loc_lHabilitar
1411:         CATCH TO loc_oErro
1412:             MsgErro(loc_oErro.Message + CHR(13) + ;
1413:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1414:                 "Procedure: " + loc_oErro.Procedure, "Erro")
1415:         ENDTRY
1416:     ENDPROC
1417: 
1418:     *==========================================================================
1419:     * LOOKUPS DE CAMPOS DE FILTRO (PUBLIC - contrato BINDEVENT)
1420:     *   Cada handler testa a tecla (F4=115 abre o picker direto; Enter=13 /
1421:     *   Tab=9 validam o valor digitado) antes de abrir qualquer dialogo -
1422:     *   regra #47: lookup em KeyPress sem testar a tecla abre a CADA tecla.
1423:     *==========================================================================
1424: 
1425:     *--------------------------------------------------------------------------
1426:     * VALIDARCDESTOQUE - KeyPress em txt_4c__cd_estoque (Representante)
1427:     *   Legado: Valid faz fAcessoContas(Usuar,Grupo,'C',...); aqui, por norma
1428:     *   do projeto (feedback_facessocontas_lookup_ux), o lookup e manual -
1429:     *   SQL exato em SigCdCli.IClis; hit preenche ds_estoque, miss abre picker.
1430:     *--------------------------------------------------------------------------
1431:     PROCEDURE ValidarCdEstoque(par_nKeyCode, par_nShiftAltCtrl)
1432:         LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro
1433: 
1434:         IF par_nKeyCode = 115
1435:             THIS.AbrirBuscaEstoque()
1436:             RETURN
1437:         ENDIF
1438: 
1439:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
1440:             RETURN
1441:         ENDIF
1442: 
1443:         loc_oPg  = THIS.pgf_4c_Paginas.Page1
1444:         loc_cVal = ALLTRIM(loc_oPg.txt_4c__cd_estoque.Value)
1445:         IF EMPTY(loc_cVal)
1446:             loc_oPg.txt_4c__ds_estoque.Value = ""
1447:             loc_oPg.txt_4c__ds_estoque.Refresh
1448:             RETURN
1449:         ENDIF
1450: 
1451:         TRY
1452:             loc_nResult = SQLEXEC(gnConnHandle, ;
1453:                 "SELECT TOP 1 IClis, RClis FROM SigCdCli WHERE IClis = " + EscaparSQL(loc_cVal), ;
1454:                 "cursor_4c_EstoqueVal")
1455:             IF loc_nResult > 0 AND USED("cursor_4c_EstoqueVal") AND !EOF("cursor_4c_EstoqueVal")
1456:                 SELECT cursor_4c_EstoqueVal
1457:                 loc_oPg.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_EstoqueVal.IClis)
1458:                 loc_oPg.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_EstoqueVal.RClis)
1459:             ELSE
1460:                 THIS.AbrirBuscaEstoque()
1461:             ENDIF
1462:             IF USED("cursor_4c_EstoqueVal")
1463:                 USE IN cursor_4c_EstoqueVal
1464:             ENDIF
1465:         CATCH TO loc_oErro
1466:             MsgErro(loc_oErro.Message, "Erro")
1467:         ENDTRY
1468:         loc_oPg.txt_4c__cd_estoque.Refresh
1469:         loc_oPg.txt_4c__ds_estoque.Refresh
1470:     ENDPROC
1471: 
1472:     *--------------------------------------------------------------------------
1473:     * ABRIRBUSCAESTOQUE - picker por IClis/RClis em SigCdCli (Representante)
1474:     *--------------------------------------------------------------------------
1475:     PROCEDURE AbrirBuscaEstoque()
1476:         LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
1477:               loc_lProsseguir, loc_oErro
1478: 
1479:         loc_oPg     = THIS.pgf_4c_Paginas.Page1
1480:         loc_cValor  = ALLTRIM(loc_oPg.txt_4c__cd_estoque.Value)
1481:         IF EMPTY(loc_cValor)
1482:             loc_cValor = ALLTRIM(loc_oPg.txt_4c__ds_estoque.Value)
1483:         ENDIF
1484:         loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Representante"
1485: 
1486:         IF USED("cursor_4c_BuscaEstoque")
1487:             USE IN cursor_4c_BuscaEstoque
1488:         ENDIF
1489: 
1490:         loc_lProsseguir = .T.
1491:         TRY
1492:             IF EMPTY(loc_cValor)
1493:                 loc_cSQL = "SELECT IClis, RClis FROM SigCdCli ORDER BY IClis"
1494:             ELSE
1495:                 loc_cSQL = "SELECT IClis, RClis FROM SigCdCli " + ;
1496:                            "WHERE IClis LIKE " + EscaparSQL(loc_cValor + "%") + ;
1497:                            " OR RTRIM(RClis) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1498:                            " ORDER BY IClis"
1499:             ENDIF
1500:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEstoque")
1501: 
1502:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0) ;
1503:                     AND !EMPTY(loc_cValor)
1504:                 IF USED("cursor_4c_BuscaEstoque")
1505:                     USE IN cursor_4c_BuscaEstoque
1506:                 ENDIF
1507:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1508:                     "SELECT IClis, RClis FROM SigCdCli ORDER BY IClis", ;
1509:                     "cursor_4c_BuscaEstoque")
1510:             ENDIF
1511: 
1512:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEstoque") OR RECCOUNT("cursor_4c_BuscaEstoque") = 0
1513:                 loc_lProsseguir = .F.
1514:             ENDIF
1515: 
1516:             IF loc_lProsseguir
1517:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1518:                 IF VARTYPE(loc_oBusca) = "O"
1519:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEstoque"
1520:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1521:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1522:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1523:                     loc_oBusca.mAddColuna("IClis", "", "C" + CHR(243) + "digo")
1524:                     loc_oBusca.mAddColuna("RClis", "", "Nome")
1525:                     loc_oBusca.Show()
1526:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEstoque")
1527:                         SELECT cursor_4c_BuscaEstoque
1528:                         loc_oPg.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.IClis)
1529:                         loc_oPg.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_BuscaEstoque.RClis)
1530:                     ENDIF
1531:                     loc_oBusca.Release()
1532:                 ENDIF
1533:             ENDIF
1534:         CATCH TO loc_oErro
1535:             MsgErro(loc_oErro.Message, "Erro")
1536:         ENDTRY
1537: 
1538:         IF USED("cursor_4c_BuscaEstoque")
1539:             USE IN cursor_4c_BuscaEstoque
1540:         ENDIF
1541:         loc_oPg.txt_4c__cd_estoque.Refresh
1542:         loc_oPg.txt_4c__ds_estoque.Refresh
1543:     ENDPROC
1544: 
1545:     *--------------------------------------------------------------------------
1546:     * VALIDARDSESTOQUE - KeyPress em txt_4c__ds_estoque (Nome do Representante)
1547:     *   Ativo apenas quando txt_4c__cd_estoque esta vazio (legado: get_ds_estoque
1548:     *   When = IsEmpty(get_cd_estoque.Value)).
1549:     *--------------------------------------------------------------------------
1550:     PROCEDURE ValidarDsEstoque(par_nKeyCode, par_nShiftAltCtrl)
1551:         LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro
1552: 
1553:         IF par_nKeyCode = 115
1554:             THIS.AbrirBuscaEstoque()
1555:             RETURN
1556:         ENDIF
1557: 
1558:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
1559:             RETURN
1560:         ENDIF
1561: 
1562:         loc_oPg = THIS.pgf_4c_Paginas.Page1
1563:         IF !EMPTY(ALLTRIM(loc_oPg.txt_4c__cd_estoque.Value))
1564:             RETURN
1565:         ENDIF
1566: 
1567:         loc_cVal = ALLTRIM(loc_oPg.txt_4c__ds_estoque.Value)
1568:         IF EMPTY(loc_cVal)
1569:             loc_oPg.txt_4c__cd_estoque.Value = ""
1570:             loc_oPg.txt_4c__cd_estoque.Refresh
1571:             RETURN
1572:         ENDIF
1573: 
1574:         TRY
1575:             loc_nResult = SQLEXEC(gnConnHandle, ;
1576:                 "SELECT TOP 1 IClis, RClis FROM SigCdCli WHERE RTRIM(RClis) = " + EscaparSQL(loc_cVal), ;
1577:                 "cursor_4c_EstoqueVal")
1578:             IF loc_nResult > 0 AND USED("cursor_4c_EstoqueVal") AND !EOF("cursor_4c_EstoqueVal")
1579:                 SELECT cursor_4c_EstoqueVal
1580:                 loc_oPg.txt_4c__cd_estoque.Value = ALLTRIM(cursor_4c_EstoqueVal.IClis)
1581:                 loc_oPg.txt_4c__ds_estoque.Value = ALLTRIM(cursor_4c_EstoqueVal.RClis)
1582:             ELSE
1583:                 THIS.AbrirBuscaEstoque()
1584:             ENDIF
1585:             IF USED("cursor_4c_EstoqueVal")
1586:                 USE IN cursor_4c_EstoqueVal
1587:             ENDIF
1588:         CATCH TO loc_oErro
1589:             MsgErro(loc_oErro.Message, "Erro")
1590:         ENDTRY

*-- Linhas 1597 a 2078:
1597:     *   Legado: Get_Tabela.Valid -> fwBuscaExt(..,'SigOpTdz','CrTabd','codigos',
1598:     *   This.Value,'Tabela',.T.). Hit exato preenche DTabela; miss abre picker.
1599:     *--------------------------------------------------------------------------
1600:     PROCEDURE ValidarTabela(par_nKeyCode, par_nShiftAltCtrl)
1601:         LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro
1602: 
1603:         IF par_nKeyCode = 115
1604:             THIS.AbrirBuscaTabela()
1605:             RETURN
1606:         ENDIF
1607: 
1608:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
1609:             RETURN
1610:         ENDIF
1611: 
1612:         loc_oPg  = THIS.pgf_4c_Paginas.Page1
1613:         loc_cVal = ALLTRIM(loc_oPg.txt_4c_Tabela.Value)
1614:         IF EMPTY(loc_cVal)
1615:             loc_oPg.txt_4c_DTabela.Value = ""
1616:             loc_oPg.txt_4c_DTabela.Refresh
1617:             RETURN
1618:         ENDIF
1619: 
1620:         TRY
1621:             loc_nResult = SQLEXEC(gnConnHandle, ;
1622:                 "SELECT TOP 1 codigos, descrs FROM SigOpTdz WHERE codigos = " + EscaparSQL(loc_cVal), ;
1623:                 "cursor_4c_TabelaVal")
1624:             IF loc_nResult > 0 AND USED("cursor_4c_TabelaVal") AND !EOF("cursor_4c_TabelaVal")
1625:                 SELECT cursor_4c_TabelaVal
1626:                 loc_oPg.txt_4c_Tabela.Value  = ALLTRIM(cursor_4c_TabelaVal.codigos)
1627:                 loc_oPg.txt_4c_DTabela.Value = ALLTRIM(cursor_4c_TabelaVal.descrs)
1628:             ELSE
1629:                 THIS.AbrirBuscaTabela()
1630:             ENDIF
1631:             IF USED("cursor_4c_TabelaVal")
1632:                 USE IN cursor_4c_TabelaVal
1633:             ENDIF
1634:         CATCH TO loc_oErro
1635:             MsgErro(loc_oErro.Message, "Erro")
1636:         ENDTRY
1637:         loc_oPg.txt_4c_Tabela.Refresh
1638:         loc_oPg.txt_4c_DTabela.Refresh
1639:     ENDPROC
1640: 
1641:     *--------------------------------------------------------------------------
1642:     * ABRIRBUSCATABELA - picker por codigos/descrs em SigOpTdz
1643:     *--------------------------------------------------------------------------
1644:     PROCEDURE AbrirBuscaTabela()
1645:         LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
1646:               loc_lProsseguir, loc_oErro
1647: 
1648:         loc_oPg     = THIS.pgf_4c_Paginas.Page1
1649:         loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Tabela.Value)
1650:         loc_cTitulo = "Tabela"
1651: 
1652:         IF USED("cursor_4c_BuscaTabela")
1653:             USE IN cursor_4c_BuscaTabela
1654:         ENDIF
1655: 
1656:         loc_lProsseguir = .T.
1657:         TRY
1658:             IF EMPTY(loc_cValor)
1659:                 loc_cSQL = "SELECT codigos, descrs FROM SigOpTdz ORDER BY codigos"
1660:             ELSE
1661:                 loc_cSQL = "SELECT codigos, descrs FROM SigOpTdz " + ;
1662:                            "WHERE codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
1663:                            " OR RTRIM(descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1664:                            " ORDER BY codigos"
1665:             ENDIF
1666:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaTabela")
1667: 
1668:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaTabela") OR RECCOUNT("cursor_4c_BuscaTabela") = 0) ;
1669:                     AND !EMPTY(loc_cValor)
1670:                 IF USED("cursor_4c_BuscaTabela")
1671:                     USE IN cursor_4c_BuscaTabela
1672:                 ENDIF
1673:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1674:                     "SELECT codigos, descrs FROM SigOpTdz ORDER BY codigos", ;
1675:                     "cursor_4c_BuscaTabela")
1676:             ENDIF
1677: 
1678:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaTabela") OR RECCOUNT("cursor_4c_BuscaTabela") = 0
1679:                 loc_lProsseguir = .F.
1680:             ENDIF
1681: 
1682:             IF loc_lProsseguir
1683:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1684:                 IF VARTYPE(loc_oBusca) = "O"
1685:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaTabela"
1686:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1687:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1688:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1689:                     loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
1690:                     loc_oBusca.mAddColuna("descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
1691:                     loc_oBusca.Show()
1692:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaTabela")
1693:                         SELECT cursor_4c_BuscaTabela
1694:                         loc_oPg.txt_4c_Tabela.Value  = ALLTRIM(cursor_4c_BuscaTabela.codigos)
1695:                         loc_oPg.txt_4c_DTabela.Value = ALLTRIM(cursor_4c_BuscaTabela.descrs)
1696:                     ENDIF
1697:                     loc_oBusca.Release()
1698:                 ENDIF
1699:             ENDIF
1700:         CATCH TO loc_oErro
1701:             MsgErro(loc_oErro.Message, "Erro")
1702:         ENDTRY
1703: 
1704:         IF USED("cursor_4c_BuscaTabela")
1705:             USE IN cursor_4c_BuscaTabela
1706:         ENDIF
1707:         loc_oPg.txt_4c_Tabela.Refresh
1708:         loc_oPg.txt_4c_DTabela.Refresh
1709:     ENDPROC
1710: 
1711:     *--------------------------------------------------------------------------
1712:     * VALIDARCIDADE - KeyPress em txt_4c_Cidade (SigCdMun.descs)
1713:     *   Legado: Get_Cidade.Valid -> fwBuscaExt filtrado por "Descs Like 'val%'"
1714:     *   e o campo guarda a DESCRICAO (nao o codigo) apos a escolha.
1715:     *--------------------------------------------------------------------------
1716:     PROCEDURE ValidarCidade(par_nKeyCode, par_nShiftAltCtrl)
1717:         LOCAL loc_oPg
1718: 
1719:         IF par_nKeyCode != 13 AND par_nKeyCode != 9 AND par_nKeyCode != 115
1720:             RETURN
1721:         ENDIF
1722: 
1723:         loc_oPg = THIS.pgf_4c_Paginas.Page1
1724:         IF EMPTY(ALLTRIM(loc_oPg.txt_4c_Cidade.Value))
1725:             RETURN
1726:         ENDIF
1727: 
1728:         THIS.AbrirBuscaCidade()
1729:     ENDPROC
1730: 
1731:     *--------------------------------------------------------------------------
1732:     * ABRIRBUSCACIDADE - picker por descs em SigCdMun (campo guarda a descricao)
1733:     *--------------------------------------------------------------------------
1734:     PROCEDURE AbrirBuscaCidade()
1735:         LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
1736:               loc_lProsseguir, loc_oErro
1737: 
1738:         loc_oPg     = THIS.pgf_4c_Paginas.Page1
1739:         loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Cidade.Value)
1740:         loc_cTitulo = "Munic" + CHR(237) + "pio"
1741: 
1742:         IF USED("cursor_4c_BuscaCidade")
1743:             USE IN cursor_4c_BuscaCidade
1744:         ENDIF
1745: 
1746:         loc_lProsseguir = .T.
1747:         TRY
1748:             IF EMPTY(loc_cValor)
1749:                 loc_cSQL = "SELECT codigos, descs FROM SigCdMun ORDER BY descs"
1750:             ELSE
1751:                 loc_cSQL = "SELECT codigos, descs FROM SigCdMun " + ;
1752:                            "WHERE RTRIM(descs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1753:                            " ORDER BY descs"
1754:             ENDIF
1755:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaCidade")
1756: 
1757:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaCidade") OR RECCOUNT("cursor_4c_BuscaCidade") = 0) ;
1758:                     AND !EMPTY(loc_cValor)
1759:                 IF USED("cursor_4c_BuscaCidade")
1760:                     USE IN cursor_4c_BuscaCidade
1761:                 ENDIF
1762:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1763:                     "SELECT codigos, descs FROM SigCdMun ORDER BY descs", ;
1764:                     "cursor_4c_BuscaCidade")
1765:             ENDIF
1766: 
1767:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaCidade") OR RECCOUNT("cursor_4c_BuscaCidade") = 0
1768:                 loc_lProsseguir = .F.
1769:             ENDIF
1770: 
1771:             IF loc_lProsseguir
1772:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1773:                 IF VARTYPE(loc_oBusca) = "O"
1774:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaCidade"
1775:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1776:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1777:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1778:                     loc_oBusca.mAddColuna("descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
1779:                     loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
1780:                     loc_oBusca.Show()
1781:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaCidade")
1782:                         SELECT cursor_4c_BuscaCidade
1783:                         loc_oPg.txt_4c_Cidade.Value = ALLTRIM(cursor_4c_BuscaCidade.descs)
1784:                     ENDIF
1785:                     loc_oBusca.Release()
1786:                 ENDIF
1787:             ENDIF
1788:         CATCH TO loc_oErro
1789:             MsgErro(loc_oErro.Message, "Erro")
1790:         ENDTRY
1791: 
1792:         IF USED("cursor_4c_BuscaCidade")
1793:             USE IN cursor_4c_BuscaCidade
1794:         ENDIF
1795:         loc_oPg.txt_4c_Cidade.Refresh
1796:     ENDPROC
1797: 
1798:     *--------------------------------------------------------------------------
1799:     * VALIDARESTADO - KeyPress em txt_4c_Estado (SigCdUfs.estados)
1800:     *   Legado: Get_Estado.Valid -> fwBuscaExt(..,'SigCdUfs','CrUFs','estados',
1801:     *   This.Value,'Estados',.T.). Hit exato preenche DEstado; miss abre picker.
1802:     *--------------------------------------------------------------------------
1803:     PROCEDURE ValidarEstado(par_nKeyCode, par_nShiftAltCtrl)
1804:         LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro
1805: 
1806:         IF par_nKeyCode = 115
1807:             THIS.AbrirBuscaEstado()
1808:             RETURN
1809:         ENDIF
1810: 
1811:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
1812:             RETURN
1813:         ENDIF
1814: 
1815:         loc_oPg  = THIS.pgf_4c_Paginas.Page1
1816:         loc_cVal = ALLTRIM(loc_oPg.txt_4c_Estado.Value)
1817:         IF EMPTY(loc_cVal)
1818:             loc_oPg.txt_4c_DEstado.Value = ""
1819:             loc_oPg.txt_4c_DEstado.Refresh
1820:             RETURN
1821:         ENDIF
1822: 
1823:         TRY
1824:             loc_nResult = SQLEXEC(gnConnHandle, ;
1825:                 "SELECT TOP 1 estados, descrs FROM SigCdUfs WHERE estados = " + EscaparSQL(loc_cVal), ;
1826:                 "cursor_4c_EstadoVal")
1827:             IF loc_nResult > 0 AND USED("cursor_4c_EstadoVal") AND !EOF("cursor_4c_EstadoVal")
1828:                 SELECT cursor_4c_EstadoVal
1829:                 loc_oPg.txt_4c_Estado.Value  = ALLTRIM(cursor_4c_EstadoVal.estados)
1830:                 loc_oPg.txt_4c_DEstado.Value = ALLTRIM(cursor_4c_EstadoVal.descrs)
1831:             ELSE
1832:                 THIS.AbrirBuscaEstado()
1833:             ENDIF
1834:             IF USED("cursor_4c_EstadoVal")
1835:                 USE IN cursor_4c_EstadoVal
1836:             ENDIF
1837:         CATCH TO loc_oErro
1838:             MsgErro(loc_oErro.Message, "Erro")
1839:         ENDTRY
1840:         loc_oPg.txt_4c_Estado.Refresh
1841:         loc_oPg.txt_4c_DEstado.Refresh
1842:     ENDPROC
1843: 
1844:     *--------------------------------------------------------------------------
1845:     * ABRIRBUSCAESTADO - picker por estados/descrs em SigCdUfs
1846:     *--------------------------------------------------------------------------
1847:     PROCEDURE AbrirBuscaEstado()
1848:         LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
1849:               loc_lProsseguir, loc_oErro
1850: 
1851:         loc_oPg     = THIS.pgf_4c_Paginas.Page1
1852:         loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Estado.Value)
1853:         loc_cTitulo = "Estados"
1854: 
1855:         IF USED("cursor_4c_BuscaEstado")
1856:             USE IN cursor_4c_BuscaEstado
1857:         ENDIF
1858: 
1859:         loc_lProsseguir = .T.
1860:         TRY
1861:             IF EMPTY(loc_cValor)
1862:                 loc_cSQL = "SELECT estados, descrs FROM SigCdUfs ORDER BY estados"
1863:             ELSE
1864:                 loc_cSQL = "SELECT estados, descrs FROM SigCdUfs " + ;
1865:                            "WHERE estados LIKE " + EscaparSQL(loc_cValor + "%") + ;
1866:                            " OR RTRIM(descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1867:                            " ORDER BY estados"
1868:             ENDIF
1869:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEstado")
1870: 
1871:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEstado") OR RECCOUNT("cursor_4c_BuscaEstado") = 0) ;
1872:                     AND !EMPTY(loc_cValor)
1873:                 IF USED("cursor_4c_BuscaEstado")
1874:                     USE IN cursor_4c_BuscaEstado
1875:                 ENDIF
1876:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1877:                     "SELECT estados, descrs FROM SigCdUfs ORDER BY estados", ;
1878:                     "cursor_4c_BuscaEstado")
1879:             ENDIF
1880: 
1881:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEstado") OR RECCOUNT("cursor_4c_BuscaEstado") = 0
1882:                 loc_lProsseguir = .F.
1883:             ENDIF
1884: 
1885:             IF loc_lProsseguir
1886:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1887:                 IF VARTYPE(loc_oBusca) = "O"
1888:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEstado"
1889:                     loc_oBusca.this_cTitulo        = loc_cTitulo
1890:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
1891:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
1892:                     loc_oBusca.mAddColuna("estados", "", "UF")
1893:                     loc_oBusca.mAddColuna("descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
1894:                     loc_oBusca.Show()
1895:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEstado")
1896:                         SELECT cursor_4c_BuscaEstado
1897:                         loc_oPg.txt_4c_Estado.Value  = ALLTRIM(cursor_4c_BuscaEstado.estados)
1898:                         loc_oPg.txt_4c_DEstado.Value = ALLTRIM(cursor_4c_BuscaEstado.descrs)
1899:                     ENDIF
1900:                     loc_oBusca.Release()
1901:                 ENDIF
1902:             ENDIF
1903:         CATCH TO loc_oErro
1904:             MsgErro(loc_oErro.Message, "Erro")
1905:         ENDTRY
1906: 
1907:         IF USED("cursor_4c_BuscaEstado")
1908:             USE IN cursor_4c_BuscaEstado
1909:         ENDIF
1910:         loc_oPg.txt_4c_Estado.Refresh
1911:         loc_oPg.txt_4c_DEstado.Refresh
1912:     ENDPROC
1913: 
1914:     *--------------------------------------------------------------------------
1915:     * VALIDARCDGRUPO - KeyPress em txt_4c__Cd_GrEstoque (Grupo de Contas)
1916:     *   Legado: get_Cd_GrEstoque.Valid -> fAcessoContab(Usuar,'C',...); aqui,
1917:     *   por norma do projeto, o lookup e manual em SigCdGcr (Codigos/Descrs).
1918:     *--------------------------------------------------------------------------
1919:     PROCEDURE ValidarCdGrupo(par_nKeyCode, par_nShiftAltCtrl)
1920:         LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro
1921: 
1922:         IF par_nKeyCode = 115
1923:             THIS.AbrirBuscaGrupo()
1924:             RETURN
1925:         ENDIF
1926: 
1927:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
1928:             RETURN
1929:         ENDIF
1930: 
1931:         loc_oPg  = THIS.pgf_4c_Paginas.Page1
1932:         loc_cVal = ALLTRIM(loc_oPg.txt_4c__Cd_GrEstoque.Value)
1933:         IF EMPTY(loc_cVal)
1934:             loc_oPg.txt_4c__Ds_GrEstoque.Value = ""
1935:             loc_oPg.txt_4c__Ds_GrEstoque.Refresh
1936:             RETURN
1937:         ENDIF
1938: 
1939:         TRY
1940:             loc_nResult = SQLEXEC(gnConnHandle, ;
1941:                 "SELECT TOP 1 Codigos, Descrs FROM SigCdGcr WHERE Codigos = " + EscaparSQL(loc_cVal), ;
1942:                 "cursor_4c_GrupoVal")
1943:             IF loc_nResult > 0 AND USED("cursor_4c_GrupoVal") AND !EOF("cursor_4c_GrupoVal")
1944:                 SELECT cursor_4c_GrupoVal
1945:                 loc_oPg.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_GrupoVal.Codigos)
1946:                 loc_oPg.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_GrupoVal.Descrs)
1947:             ELSE
1948:                 THIS.AbrirBuscaGrupo()
1949:             ENDIF
1950:             IF USED("cursor_4c_GrupoVal")
1951:                 USE IN cursor_4c_GrupoVal
1952:             ENDIF
1953:         CATCH TO loc_oErro
1954:             MsgErro(loc_oErro.Message, "Erro")
1955:         ENDTRY
1956:         loc_oPg.txt_4c__Cd_GrEstoque.Refresh
1957:         loc_oPg.txt_4c__Ds_GrEstoque.Refresh
1958:     ENDPROC
1959: 
1960:     *--------------------------------------------------------------------------
1961:     * ABRIRBUSCAGRUPO - picker por Codigos/Descrs em SigCdGcr
1962:     *--------------------------------------------------------------------------
1963:     PROCEDURE AbrirBuscaGrupo()
1964:         LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
1965:               loc_lProsseguir, loc_oErro
1966: 
1967:         loc_oPg     = THIS.pgf_4c_Paginas.Page1
1968:         loc_cValor  = ALLTRIM(loc_oPg.txt_4c__Cd_GrEstoque.Value)
1969:         IF EMPTY(loc_cValor)
1970:             loc_cValor = ALLTRIM(loc_oPg.txt_4c__Ds_GrEstoque.Value)
1971:         ENDIF
1972:         loc_cTitulo = "Grupo de Contas"
1973: 
1974:         IF USED("cursor_4c_BuscaGrupo")
1975:             USE IN cursor_4c_BuscaGrupo
1976:         ENDIF
1977: 
1978:         loc_lProsseguir = .T.
1979:         TRY
1980:             IF EMPTY(loc_cValor)
1981:                 loc_cSQL = "SELECT Codigos, Descrs FROM SigCdGcr ORDER BY Codigos"
1982:             ELSE
1983:                 loc_cSQL = "SELECT Codigos, Descrs FROM SigCdGcr " + ;
1984:                            "WHERE Codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
1985:                            " OR RTRIM(Descrs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
1986:                            " ORDER BY Codigos"
1987:             ENDIF
1988:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaGrupo")
1989: 
1990:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaGrupo") OR RECCOUNT("cursor_4c_BuscaGrupo") = 0) ;
1991:                     AND !EMPTY(loc_cValor)
1992:                 IF USED("cursor_4c_BuscaGrupo")
1993:                     USE IN cursor_4c_BuscaGrupo
1994:                 ENDIF
1995:                 loc_nResult = SQLEXEC(gnConnHandle, ;
1996:                     "SELECT Codigos, Descrs FROM SigCdGcr ORDER BY Codigos", ;
1997:                     "cursor_4c_BuscaGrupo")
1998:             ENDIF
1999: 
2000:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaGrupo") OR RECCOUNT("cursor_4c_BuscaGrupo") = 0
2001:                 loc_lProsseguir = .F.
2002:             ENDIF
2003: 
2004:             IF loc_lProsseguir
2005:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2006:                 IF VARTYPE(loc_oBusca) = "O"
2007:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaGrupo"
2008:                     loc_oBusca.this_cTitulo        = loc_cTitulo
2009:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
2010:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
2011:                     loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
2012:                     loc_oBusca.mAddColuna("Descrs",  "", "Descri" + CHR(231) + CHR(227) + "o")
2013:                     loc_oBusca.Show()
2014:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrupo")
2015:                         SELECT cursor_4c_BuscaGrupo
2016:                         loc_oPg.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrupo.Codigos)
2017:                         loc_oPg.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_BuscaGrupo.Descrs)
2018:                     ENDIF
2019:                     loc_oBusca.Release()
2020:                 ENDIF
2021:             ENDIF
2022:         CATCH TO loc_oErro
2023:             MsgErro(loc_oErro.Message, "Erro")
2024:         ENDTRY
2025: 
2026:         IF USED("cursor_4c_BuscaGrupo")
2027:             USE IN cursor_4c_BuscaGrupo
2028:         ENDIF
2029:         loc_oPg.txt_4c__Cd_GrEstoque.Refresh
2030:         loc_oPg.txt_4c__Ds_GrEstoque.Refresh
2031:     ENDPROC
2032: 
2033:     *--------------------------------------------------------------------------
2034:     * VALIDARDSGRUPO - KeyPress em txt_4c__Ds_GrEstoque
2035:     *   Ativo apenas quando txt_4c__Cd_GrEstoque esta vazio (legado:
2036:     *   get_Ds_GrEstoque.When = Empty(get_cd_grestoque.Value)).
2037:     *--------------------------------------------------------------------------
2038:     PROCEDURE ValidarDsGrupo(par_nKeyCode, par_nShiftAltCtrl)
2039:         LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro
2040: 
2041:         IF par_nKeyCode = 115
2042:             THIS.AbrirBuscaGrupo()
2043:             RETURN
2044:         ENDIF
2045: 
2046:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
2047:             RETURN
2048:         ENDIF
2049: 
2050:         loc_oPg = THIS.pgf_4c_Paginas.Page1
2051:         IF !EMPTY(ALLTRIM(loc_oPg.txt_4c__Cd_GrEstoque.Value))
2052:             RETURN
2053:         ENDIF
2054: 
2055:         loc_cVal = ALLTRIM(loc_oPg.txt_4c__Ds_GrEstoque.Value)
2056:         IF EMPTY(loc_cVal)
2057:             loc_oPg.txt_4c__Cd_GrEstoque.Value = ""
2058:             loc_oPg.txt_4c__Cd_GrEstoque.Refresh
2059:             RETURN
2060:         ENDIF
2061: 
2062:         TRY
2063:             loc_nResult = SQLEXEC(gnConnHandle, ;
2064:                 "SELECT TOP 1 Codigos, Descrs FROM SigCdGcr WHERE RTRIM(Descrs) = " + EscaparSQL(loc_cVal), ;
2065:                 "cursor_4c_GrupoVal")
2066:             IF loc_nResult > 0 AND USED("cursor_4c_GrupoVal") AND !EOF("cursor_4c_GrupoVal")
2067:                 SELECT cursor_4c_GrupoVal
2068:                 loc_oPg.txt_4c__Cd_GrEstoque.Value = ALLTRIM(cursor_4c_GrupoVal.Codigos)
2069:                 loc_oPg.txt_4c__Ds_GrEstoque.Value = ALLTRIM(cursor_4c_GrupoVal.Descrs)
2070:             ELSE
2071:                 THIS.AbrirBuscaGrupo()
2072:             ENDIF
2073:             IF USED("cursor_4c_GrupoVal")
2074:                 USE IN cursor_4c_GrupoVal
2075:             ENDIF
2076:         CATCH TO loc_oErro
2077:             MsgErro(loc_oErro.Message, "Erro")
2078:         ENDTRY

*-- Linhas 2086 a 2248:
2086:     *   AUSENTE no acervo (regra #facessoempresa_nao_portada) - lookup manual
2087:     *   em SigCdEmp (Cemps/Razas), seguindo o padrao canonico AbrirBuscaEmp.
2088:     *--------------------------------------------------------------------------
2089:     PROCEDURE ValidarEmpresa(par_nKeyCode, par_nShiftAltCtrl)
2090:         LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro
2091: 
2092:         IF par_nKeyCode = 115
2093:             THIS.AbrirBuscaEmpresa()
2094:             RETURN
2095:         ENDIF
2096: 
2097:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
2098:             RETURN
2099:         ENDIF
2100: 
2101:         loc_oPg  = THIS.pgf_4c_Paginas.Page1
2102:         loc_cVal = ALLTRIM(loc_oPg.txt_4c__empresa.Value)
2103:         IF EMPTY(loc_cVal)
2104:             loc_oPg.txt_4c__empresa_desc.Value = ""
2105:             loc_oPg.txt_4c__empresa_desc.Refresh
2106:             RETURN
2107:         ENDIF
2108: 
2109:         TRY
2110:             loc_nResult = SQLEXEC(gnConnHandle, ;
2111:                 "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE Cemps = " + EscaparSQL(loc_cVal), ;
2112:                 "cursor_4c_EmpresaVal")
2113:             IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
2114:                 SELECT cursor_4c_EmpresaVal
2115:                 loc_oPg.txt_4c__empresa.Value      = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
2116:                 loc_oPg.txt_4c__empresa_desc.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
2117:             ELSE
2118:                 THIS.AbrirBuscaEmpresa()
2119:             ENDIF
2120:             IF USED("cursor_4c_EmpresaVal")
2121:                 USE IN cursor_4c_EmpresaVal
2122:             ENDIF
2123:         CATCH TO loc_oErro
2124:             MsgErro(loc_oErro.Message, "Erro")
2125:         ENDTRY
2126:         loc_oPg.txt_4c__empresa.Refresh
2127:         loc_oPg.txt_4c__empresa_desc.Refresh
2128:     ENDPROC
2129: 
2130:     *--------------------------------------------------------------------------
2131:     * ABRIRBUSCAEMPRESA - picker por Cemps/Razas em SigCdEmp
2132:     *--------------------------------------------------------------------------
2133:     PROCEDURE AbrirBuscaEmpresa()
2134:         LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
2135:               loc_lProsseguir, loc_oErro
2136: 
2137:         loc_oPg     = THIS.pgf_4c_Paginas.Page1
2138:         loc_cValor  = ALLTRIM(loc_oPg.txt_4c__empresa.Value)
2139:         IF EMPTY(loc_cValor)
2140:             loc_cValor = ALLTRIM(loc_oPg.txt_4c__empresa_desc.Value)
2141:         ENDIF
2142:         loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o de Empresa"
2143: 
2144:         IF USED("cursor_4c_BuscaEmpresa")
2145:             USE IN cursor_4c_BuscaEmpresa
2146:         ENDIF
2147: 
2148:         loc_lProsseguir = .T.
2149:         TRY
2150:             IF EMPTY(loc_cValor)
2151:                 loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps"
2152:             ELSE
2153:                 loc_cSQL = "SELECT Cemps, Razas FROM SigCdEmp " + ;
2154:                            "WHERE Cemps LIKE " + EscaparSQL(loc_cValor + "%") + ;
2155:                            " OR RTRIM(Razas) LIKE " + EscaparSQL(loc_cValor + "%") + ;
2156:                            " ORDER BY Cemps"
2157:             ENDIF
2158:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaEmpresa")
2159: 
2160:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0) ;
2161:                     AND !EMPTY(loc_cValor)
2162:                 IF USED("cursor_4c_BuscaEmpresa")
2163:                     USE IN cursor_4c_BuscaEmpresa
2164:                 ENDIF
2165:                 loc_nResult = SQLEXEC(gnConnHandle, ;
2166:                     "SELECT Cemps, Razas FROM SigCdEmp ORDER BY Cemps", ;
2167:                     "cursor_4c_BuscaEmpresa")
2168:             ENDIF
2169: 
2170:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaEmpresa") OR RECCOUNT("cursor_4c_BuscaEmpresa") = 0
2171:                 loc_lProsseguir = .F.
2172:             ENDIF
2173: 
2174:             IF loc_lProsseguir
2175:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2176:                 IF VARTYPE(loc_oBusca) = "O"
2177:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaEmpresa"
2178:                     loc_oBusca.this_cTitulo        = loc_cTitulo
2179:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
2180:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
2181:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
2182:                     loc_oBusca.mAddColuna("Razas", "", "Raz" + CHR(227) + "o Social")
2183:                     loc_oBusca.Show()
2184:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpresa")
2185:                         SELECT cursor_4c_BuscaEmpresa
2186:                         loc_oPg.txt_4c__empresa.Value      = ALLTRIM(cursor_4c_BuscaEmpresa.Cemps)
2187:                         loc_oPg.txt_4c__empresa_desc.Value = ALLTRIM(cursor_4c_BuscaEmpresa.Razas)
2188:                     ENDIF
2189:                     loc_oBusca.Release()
2190:                 ENDIF
2191:             ENDIF
2192:         CATCH TO loc_oErro
2193:             MsgErro(loc_oErro.Message, "Erro")
2194:         ENDTRY
2195: 
2196:         IF USED("cursor_4c_BuscaEmpresa")
2197:             USE IN cursor_4c_BuscaEmpresa
2198:         ENDIF
2199:         loc_oPg.txt_4c__empresa.Refresh
2200:         loc_oPg.txt_4c__empresa_desc.Refresh
2201:     ENDPROC
2202: 
2203:     *--------------------------------------------------------------------------
2204:     * VALIDARDEMPRESA - KeyPress em txt_4c__empresa_desc
2205:     *   Ativo apenas quando txt_4c__empresa esta vazio (legado:
2206:     *   get_empresa_desc.When = Empty(get_empresa.Value)).
2207:     *--------------------------------------------------------------------------
2208:     PROCEDURE ValidarDEmpresa(par_nKeyCode, par_nShiftAltCtrl)
2209:         LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro
2210: 
2211:         IF par_nKeyCode = 115
2212:             THIS.AbrirBuscaEmpresa()
2213:             RETURN
2214:         ENDIF
2215: 
2216:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
2217:             RETURN
2218:         ENDIF
2219: 
2220:         loc_oPg = THIS.pgf_4c_Paginas.Page1
2221:         IF !EMPTY(ALLTRIM(loc_oPg.txt_4c__empresa.Value))
2222:             RETURN
2223:         ENDIF
2224: 
2225:         loc_cVal = ALLTRIM(loc_oPg.txt_4c__empresa_desc.Value)
2226:         IF EMPTY(loc_cVal)
2227:             loc_oPg.txt_4c__empresa.Value = ""
2228:             loc_oPg.txt_4c__empresa.Refresh
2229:             RETURN
2230:         ENDIF
2231: 
2232:         TRY
2233:             loc_nResult = SQLEXEC(gnConnHandle, ;
2234:                 "SELECT TOP 1 Cemps, Razas FROM SigCdEmp WHERE RTRIM(Razas) = " + EscaparSQL(loc_cVal), ;
2235:                 "cursor_4c_EmpresaVal")
2236:             IF loc_nResult > 0 AND USED("cursor_4c_EmpresaVal") AND !EOF("cursor_4c_EmpresaVal")
2237:                 SELECT cursor_4c_EmpresaVal
2238:                 loc_oPg.txt_4c__empresa.Value      = ALLTRIM(cursor_4c_EmpresaVal.Cemps)
2239:                 loc_oPg.txt_4c__empresa_desc.Value = ALLTRIM(cursor_4c_EmpresaVal.Razas)
2240:             ELSE
2241:                 THIS.AbrirBuscaEmpresa()
2242:             ENDIF
2243:             IF USED("cursor_4c_EmpresaVal")
2244:                 USE IN cursor_4c_EmpresaVal
2245:             ENDIF
2246:         CATCH TO loc_oErro
2247:             MsgErro(loc_oErro.Message, "Erro")
2248:         ENDTRY

*-- Linhas 2255 a 2631:
2255:     *   Legado: Get_Seg.Valid -> fwBuscaExt(..,'SigCdSct','crListaRemota',
2256:     *   'Codigos',...). O campo guarda sempre o CODIGO (nao a descricao).
2257:     *--------------------------------------------------------------------------
2258:     PROCEDURE ValidarSeg(par_nKeyCode, par_nShiftAltCtrl)
2259:         LOCAL loc_oPg, loc_cVal, loc_nResult, loc_oErro
2260: 
2261:         IF par_nKeyCode = 115
2262:             THIS.AbrirBuscaSeg()
2263:             RETURN
2264:         ENDIF
2265: 
2266:         IF par_nKeyCode != 13 AND par_nKeyCode != 9
2267:             RETURN
2268:         ENDIF
2269: 
2270:         loc_oPg  = THIS.pgf_4c_Paginas.Page1
2271:         loc_cVal = ALLTRIM(loc_oPg.txt_4c_Seg.Value)
2272:         IF EMPTY(loc_cVal)
2273:             loc_oPg.txt_4c_Seg.Value = ""
2274:             loc_oPg.txt_4c_Seg.Refresh
2275:             RETURN
2276:         ENDIF
2277: 
2278:         TRY
2279:             loc_nResult = SQLEXEC(gnConnHandle, ;
2280:                 "SELECT TOP 1 codigos FROM SigCdSct WHERE codigos = " + EscaparSQL(loc_cVal), ;
2281:                 "cursor_4c_SegVal")
2282:             IF loc_nResult > 0 AND USED("cursor_4c_SegVal") AND !EOF("cursor_4c_SegVal")
2283:                 SELECT cursor_4c_SegVal
2284:                 loc_oPg.txt_4c_Seg.Value = ALLTRIM(cursor_4c_SegVal.codigos)
2285:             ELSE
2286:                 THIS.AbrirBuscaSeg()
2287:             ENDIF
2288:             IF USED("cursor_4c_SegVal")
2289:                 USE IN cursor_4c_SegVal
2290:             ENDIF
2291:         CATCH TO loc_oErro
2292:             MsgErro(loc_oErro.Message, "Erro")
2293:         ENDTRY
2294:         loc_oPg.txt_4c_Seg.Refresh
2295:     ENDPROC
2296: 
2297:     *--------------------------------------------------------------------------
2298:     * ABRIRBUSCASEG - picker por codigos/descs em SigCdSct (campo guarda so o
2299:     * codigo, mas o picker exibe a descricao para o usuario escolher)
2300:     *--------------------------------------------------------------------------
2301:     PROCEDURE AbrirBuscaSeg()
2302:         LOCAL loc_oPg, loc_oBusca, loc_cValor, loc_cSQL, loc_nResult, loc_cTitulo, ;
2303:               loc_lProsseguir, loc_oErro
2304: 
2305:         loc_oPg     = THIS.pgf_4c_Paginas.Page1
2306:         loc_cValor  = ALLTRIM(loc_oPg.txt_4c_Seg.Value)
2307:         loc_cTitulo = "Sele" + CHR(231) + CHR(227) + "o"
2308: 
2309:         IF USED("cursor_4c_BuscaSeg")
2310:             USE IN cursor_4c_BuscaSeg
2311:         ENDIF
2312: 
2313:         loc_lProsseguir = .T.
2314:         TRY
2315:             IF EMPTY(loc_cValor)
2316:                 loc_cSQL = "SELECT codigos, descs FROM SigCdSct ORDER BY codigos"
2317:             ELSE
2318:                 loc_cSQL = "SELECT codigos, descs FROM SigCdSct " + ;
2319:                            "WHERE codigos LIKE " + EscaparSQL(loc_cValor + "%") + ;
2320:                            " OR RTRIM(descs) LIKE " + EscaparSQL(loc_cValor + "%") + ;
2321:                            " ORDER BY codigos"
2322:             ENDIF
2323:             loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSeg")
2324: 
2325:             IF (loc_nResult < 1 OR !USED("cursor_4c_BuscaSeg") OR RECCOUNT("cursor_4c_BuscaSeg") = 0) ;
2326:                     AND !EMPTY(loc_cValor)
2327:                 IF USED("cursor_4c_BuscaSeg")
2328:                     USE IN cursor_4c_BuscaSeg
2329:                 ENDIF
2330:                 loc_nResult = SQLEXEC(gnConnHandle, ;
2331:                     "SELECT codigos, descs FROM SigCdSct ORDER BY codigos", ;
2332:                     "cursor_4c_BuscaSeg")
2333:             ENDIF
2334: 
2335:             IF loc_nResult < 1 OR !USED("cursor_4c_BuscaSeg") OR RECCOUNT("cursor_4c_BuscaSeg") = 0
2336:                 loc_lProsseguir = .F.
2337:             ENDIF
2338: 
2339:             IF loc_lProsseguir
2340:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2341:                 IF VARTYPE(loc_oBusca) = "O"
2342:                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSeg"
2343:                     loc_oBusca.this_cTitulo        = loc_cTitulo
2344:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = loc_cTitulo
2345:                     loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = loc_cTitulo
2346:                     loc_oBusca.mAddColuna("codigos", "", "C" + CHR(243) + "digo")
2347:                     loc_oBusca.mAddColuna("descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
2348:                     loc_oBusca.Show()
2349:                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSeg")
2350:                         SELECT cursor_4c_BuscaSeg
2351:                         loc_oPg.txt_4c_Seg.Value = ALLTRIM(cursor_4c_BuscaSeg.codigos)
2352:                     ENDIF
2353:                     loc_oBusca.Release()
2354:                 ENDIF
2355:             ENDIF
2356:         CATCH TO loc_oErro
2357:             MsgErro(loc_oErro.Message, "Erro")
2358:         ENDTRY
2359: 
2360:         IF USED("cursor_4c_BuscaSeg")
2361:             USE IN cursor_4c_BuscaSeg
2362:         ENDIF
2363:         loc_oPg.txt_4c_Seg.Refresh
2364:     ENDPROC
2365: 
2366:     *--------------------------------------------------------------------------
2367:     * AlternarPagina - Ativa a pagina do PageFrame
2368:     *   Form REPORT: pgf_4c_Paginas tem UMA pagina (Filtros), entao qualquer
2369:     *   indice fora de 1..PageCount volta para 1. PUBLIC porque o harness de
2370:     *   teste automatizado chama THIS.oForm.AlternarPagina() de fora da classe.
2371:     *--------------------------------------------------------------------------
2372:     PROCEDURE AlternarPagina(par_nPagina)
2373:         LOCAL loc_nPagina
2374:         IF VARTYPE(THIS.pgf_4c_Paginas) = "O"
2375:             loc_nPagina = IIF(VARTYPE(par_nPagina) = "N", par_nPagina, 1)
2376:             IF !BETWEEN(loc_nPagina, 1, THIS.pgf_4c_Paginas.PageCount)
2377:                 loc_nPagina = 1
2378:             ENDIF
2379:             THIS.pgf_4c_Paginas.Visible    = .T.
2380:             THIS.pgf_4c_Paginas.ActivePage = loc_nPagina
2381:         ENDIF
2382:     ENDPROC
2383: 
2384: 
2385:     *==========================================================================
2386:     * HANDLERS DOS BOTOES DO RELATORIO (PUBLIC - contrato BINDEVENT)
2387:     *   Os quatro BINDEVENT sao feitos em InicializarForm (Fase 3). Em VFP9 o
2388:     *   BINDEVENT VALIDA o delegate na hora do bind: sem estes metodos o Init
2389:     *   estoura "Property BtnVisualizarClick is not found" e a tela NAO ABRE.
2390:     *==========================================================================
2391: 
2392:     *--------------------------------------------------------------------------
2393:     * FormParaRelatorio - Transfere os filtros da Page1 para o BO
2394:     *   Espelha as leituras da PROCEDURE processamento do legado:
2395:     *     Get_Cd_Estoque / Cmb_Ordem1 / Cmb_Ordem2 / Get_Cidade / Get_Estado /
2396:     *     Get_Tabela / optRelacao / Cmb_Situa / optSitua / Op_Saldo /
2397:     *     get_Empresa / get_Cd_GrEstoque / Get_Seg / get_Dpais / optStatus
2398:     *   ComboBox e OptionGroup entregam o INDICE 1-based (Value numerico), que
2399:     *   e exatamente o que o BO espera (this_nOrdem1, this_nSituacao, ...).
2400:     *--------------------------------------------------------------------------
2401:     PROTECTED PROCEDURE FormParaRelatorio()
2402:         LOCAL loc_oPg
2403:         loc_oPg = THIS.pgf_4c_Paginas.Page1
2404:         WITH THIS.this_oRelatorio
2405:             .this_cRepresentante  = ALLTRIM(loc_oPg.txt_4c__cd_estoque.Value)
2406:             .this_cDRepresentante = ALLTRIM(loc_oPg.txt_4c__ds_estoque.Value)
2407:             .this_nOrdem1         = loc_oPg.cbo_4c_Cmb_Ordem1.Value
2408:             .this_nOrdem2         = loc_oPg.cbo_4c_Cmb_Ordem2.Value
2409:             .this_cCidade         = ALLTRIM(loc_oPg.txt_4c_Cidade.Value)
2410:             .this_cEstado         = ALLTRIM(loc_oPg.txt_4c_Estado.Value)
2411:             .this_cDEstado        = ALLTRIM(loc_oPg.txt_4c_DEstado.Value)
2412:             .this_cPais           = ALLTRIM(loc_oPg.txt_4c__Dpais.Value)
2413:             .this_cTabelaPreco    = ALLTRIM(loc_oPg.txt_4c_Tabela.Value)
2414:             .this_cDTabelaPreco   = ALLTRIM(loc_oPg.txt_4c_DTabela.Value)
2415:             .this_nRelacao        = loc_oPg.obj_4c_OptRelacao.Value
2416:             .this_nSituacao       = loc_oPg.cbo_4c_Cmb_Situa.Value
2417:             .this_nSituacaoTipo   = loc_oPg.obj_4c_OptSitua.Value
2418:             .this_nSaldo          = loc_oPg.obj_4c_Op_Saldo.Value
2419:             .this_cEmpresa        = ALLTRIM(loc_oPg.txt_4c__empresa.Value)
2420:             .this_cDEmpresa       = ALLTRIM(loc_oPg.txt_4c__empresa_desc.Value)
2421:             .this_cGrupo          = ALLTRIM(loc_oPg.txt_4c__Cd_GrEstoque.Value)
2422:             .this_cDGrupo         = ALLTRIM(loc_oPg.txt_4c__Ds_GrEstoque.Value)
2423:             .this_cSegmento       = ALLTRIM(loc_oPg.txt_4c_Seg.Value)
2424:             .this_nStatus         = loc_oPg.obj_4c_OptStatus.Value
2425:         ENDWITH
2426:     ENDPROC
2427: 
2428:     *--------------------------------------------------------------------------
2429:     * BtnVisualizarClick - Legado: PROCEDURE visualizacao (Report Form Preview)
2430:     *   O guard !EMPTY(ObterMensagemErro()) evita o 2o dialogo vazio quando o
2431:     *   proprio BO ja avisou (cursor sem registro / FRX ausente).
2432:     *--------------------------------------------------------------------------
2433:     PROCEDURE BtnVisualizarClick()
2434:         LOCAL loc_oErro
2435:         TRY
2436:             THIS.FormParaRelatorio()
2437:             IF !THIS.this_oRelatorio.Visualizar()
2438:                 IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
2439:                     MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Visualizar")
2440:                 ENDIF
2441:             ENDIF
2442:         CATCH TO loc_oErro
2443:             MsgErro(loc_oErro.Message + CHR(13) + ;
2444:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2445:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Visualizar")
2446:         ENDTRY
2447:     ENDPROC
2448: 
2449:     *--------------------------------------------------------------------------
2450:     * BtnImprimirClick - Legado: PROCEDURE impressao (to Print Prompt)
2451:     *--------------------------------------------------------------------------
2452:     PROCEDURE BtnImprimirClick()
2453:         LOCAL loc_oErro
2454:         TRY
2455:             THIS.FormParaRelatorio()
2456:             IF !THIS.this_oRelatorio.Imprimir()
2457:                 IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
2458:                     MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Imprimir")
2459:                 ENDIF
2460:             ENDIF
2461:         CATCH TO loc_oErro
2462:             MsgErro(loc_oErro.Message + CHR(13) + ;
2463:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2464:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Imprimir")
2465:         ENDTRY
2466:     ENDPROC
2467: 
2468:     *--------------------------------------------------------------------------
2469:     * BtnExcelClick - 3o botao do btnReport (DocExcel no framework generico).
2470:     *   No SIGRELCL o legado liga esse botao a PROCEDURE documento, que faz
2471:     *   "Report Form SigReLcl to Printer NoConsole" - impressao SILENCIOSA, sem
2472:     *   dialogo. Por isso chama Documento() do BO (transcricao literal do
2473:     *   legado), e nao GerarExcel().
2474:     *--------------------------------------------------------------------------
2475:     PROCEDURE BtnExcelClick()
2476:         LOCAL loc_oErro
2477:         TRY
2478:             THIS.FormParaRelatorio()
2479:             IF !THIS.this_oRelatorio.Documento()
2480:                 IF !EMPTY(THIS.this_oRelatorio.ObterMensagemErro())
2481:                     MsgErro(THIS.this_oRelatorio.ObterMensagemErro(), "Documento")
2482:                 ENDIF
2483:             ENDIF
2484:         CATCH TO loc_oErro
2485:             MsgErro(loc_oErro.Message + CHR(13) + ;
2486:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2487:                 "Procedure: " + loc_oErro.Procedure, "Erro ao Gerar Documento")
2488:         ENDTRY
2489:     ENDPROC
2490: 
2491:     *--------------------------------------------------------------------------
2492:     * BtnEncerrarClick - Encerra o formulario (Buttons(4).Cancel = .T. -> ESC)
2493:     *   Legado: PROCEDURE Release do SIGRELCL ("ThisForm.poDataMgr.Release" +
2494:     *   "=DoDefault()"). A liberacao do BO migrado mora no Destroy abaixo, que
2495:     *   roda em QUALQUER caminho de fechamento (botao, ESC ou Release externo) -
2496:     *   duplicar a liberacao aqui deixaria os dois pontos divergindo no futuro.
2497:     *--------------------------------------------------------------------------
2498:     PROCEDURE BtnEncerrarClick()
2499:         THIS.Release()
2500:     ENDPROC
2501: 
2502:     *==========================================================================
2503:     * ==== FASE 8: contrato de metodos do pipeline (CRUD) sobre form REPORT ====
2504:     *   Os nomes abaixo (BtnBuscarClick / BtnSalvarClick / BtnCancelarClick /
2505:     *   FormParaBO / BOParaForm / HabilitarCampos / LimparCampos /
2506:     *   CarregarLista / AjustarBotoesPorModo) sao a convencao do pipeline de
2507:     *   migracao, nascida do frmcadastro. SIGRELCL eh frmrelatorio: o SCX nao
2508:     *   declara Grid, nem Page2 de Dados, nem modo de edicao, nem botao de
2509:     *   gravar - sao 20 controles de filtro numa unica pagina, mais os 4 botoes
2510:     *   herdados do frmrelatorio (Visualiza / Imprime / DocExcel / Sair).
2511:     *   Cada metodo abaixo eh mapeado para o equivalente REAL deste tipo de
2512:     *   tela (acao de relatorio / filtros), nunca para um botao inventado:
2513:     *   nenhum deles cria controle novo e nenhum deles eh vinculado por
2514:     *   BINDEVENT a botao algum (os 4 bindings reais estao em InicializarForm).
2515:     *   Mesmo mapeamento dos demais forms REPORT do projeto (referencia:
2516:     *   FormSigReAac.prg e FormSigCoPcp.prg).
2517:     *==========================================================================
2518: 
2519:     *--------------------------------------------------------------------------
2520:     * BtnBuscarClick - "Buscar/Consultar" do contrato CRUD.
2521:     *   Em cadastro: abre a busca de um registro da lista.
2522:     *   Em relatorio: o equivalente eh produzir a saida na TELA com os filtros
2523:     *   correntes, isto eh, o botao 1 (Visualiza) do btnReport legado.
2524:     *--------------------------------------------------------------------------
2525:     PROCEDURE BtnBuscarClick()
2526:         THIS.BtnVisualizarClick()
2527:     ENDPROC
2528: 
2529:     *--------------------------------------------------------------------------
2530:     * BtnSalvarClick - "Salvar/Confirmar" do contrato CRUD.
2531:     *   Em cadastro: persiste o registro em edicao.
2532:     *   Em relatorio: nao ha registro a persistir - o SCX do SIGRELCL nao tem
2533:     *   botao de gravar, e o SIGRELCLBO recusa Inserir()/Atualizar(); o ato de
2534:     *   "confirmar" os filtros escolhidos eh gerar a saida, que por convencao
2535:     *   do projeto eh a impressao - botao 2 (Imprime) do btnReport legado.
2536:     *--------------------------------------------------------------------------
2537:     PROCEDURE BtnSalvarClick()
2538:         THIS.BtnImprimirClick()
2539:     ENDPROC
2540: 
2541:     *--------------------------------------------------------------------------
2542:     * BtnCancelarClick - "Cancelar" do contrato CRUD.
2543:     *   Em cadastro: abandona a edicao e volta para a Lista.
2544:     *   Em relatorio: nao ha edicao a abandonar nem Page1/Page2 para alternar;
2545:     *   o equivalente eh devolver os filtros ao estado inicial da tela
2546:     *   (LimparCampos) e repor o foco no primeiro campo, SEM fechar o form -
2547:     *   quem fecha eh o BtnEncerrarClick, ligado ao Buttons(4).
2548:     *   PUBLIC de proposito: o harness (TesteAutomatico.prg) chama
2549:     *   oForm.BtnCancelarClick() de FORA da classe (CLAUDE.md regra #3).
2550:     *--------------------------------------------------------------------------
2551:     PROCEDURE BtnCancelarClick()
2552:         LOCAL loc_oPg, loc_oErro
2553:         TRY
2554:             THIS.LimparCampos()
2555:             loc_oPg = THIS.pgf_4c_Paginas.Page1
2556:             IF VARTYPE(loc_oPg) = "O" AND PEMSTATUS(loc_oPg, "txt_4c__cd_estoque", 5)
2557:                 IF !loc_oPg.txt_4c__cd_estoque.ReadOnly AND loc_oPg.txt_4c__cd_estoque.Enabled
2558:                     loc_oPg.txt_4c__cd_estoque.SetFocus()
2559:                 ENDIF
2560:             ENDIF
2561:         CATCH TO loc_oErro
2562:             MsgErro(loc_oErro.Message + CHR(13) + ;
2563:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2564:                 "Procedure: " + loc_oErro.Procedure, "Cancelar")
2565:         ENDTRY
2566:     ENDPROC
2567: 
2568:     *--------------------------------------------------------------------------
2569:     * FormParaBO - Nome do contrato CRUD para a transferencia Form -> BO.
2570:     *   Delega a FormParaRelatorio(), que eh a implementacao REAL (unica fonte
2571:     *   de verdade do mapeamento dos 20 filtros). Nao duplica a lista de campos
2572:     *   aqui: duas copias divergiriam em silencio no primeiro campo novo.
2573:     *--------------------------------------------------------------------------
2574:     PROTECTED PROCEDURE FormParaBO()
2575:         THIS.FormParaRelatorio()
2576:     ENDPROC
2577: 
2578:     *--------------------------------------------------------------------------
2579:     * BOParaForm - Transferencia BO -> Form com TODOS os 20 filtros do SIGRELCL
2580:     *   (exatamente o conjunto que FormParaRelatorio transfere no sentido
2581:     *   oposto: representante codigo+descricao, 1a/2a ordem, empresa
2582:     *   codigo+descricao, grupo de contas codigo+descricao, status, cidade,
2583:     *   estado codigo+descricao, pais, tabela de preco codigo+descricao,
2584:     *   situacao, tipo de situacao, segmento, relacao e imprime saldo).
2585:     *   Em cadastro: preenche os campos com o registro carregado.
2586:     *   Em relatorio: repoe nos controles os filtros guardados no BO - usado
2587:     *   para devolver a tela ao estado dos filtros que geraram a ultima saida.
2588:     *   ComboBox e OptionGroup recebem INDICE 1-based (regra #45): o valor
2589:     *   passa por IndiceValido() para nunca atribuir 0 nem estourar a faixa.
2590:     *--------------------------------------------------------------------------
2591:     PROTECTED PROCEDURE BOParaForm()
2592:         LOCAL loc_oPg, loc_lContinuar, loc_oErro
2593:         loc_lContinuar = .T.
2594:         TRY
2595:             IF VARTYPE(THIS.this_oRelatorio) != "O"
2596:                 loc_lContinuar = .F.
2597:             ENDIF
2598:             IF loc_lContinuar
2599:                 loc_oPg = THIS.pgf_4c_Paginas.Page1
2600:                 WITH THIS.this_oRelatorio
2601:                     *-- Representante (SigCdCli.IClis / RClis)
2602:                     loc_oPg.txt_4c__cd_estoque.Value   = NVL(.this_cRepresentante, "")
2603:                     loc_oPg.txt_4c__ds_estoque.Value   = NVL(.this_cDRepresentante, "")
2604: 
2605:                     *-- Ordenacao (RowSource estatica: 7 itens na 1a, 8 na 2a)
2606:                     loc_oPg.cbo_4c_Cmb_Ordem1.Value    = THIS.IndiceValido(.this_nOrdem1, ;
2607:                         loc_oPg.cbo_4c_Cmb_Ordem1.ListCount)
2608:                     loc_oPg.cbo_4c_Cmb_Ordem2.Value    = THIS.IndiceValido(.this_nOrdem2, ;
2609:                         loc_oPg.cbo_4c_Cmb_Ordem2.ListCount)
2610: 
2611:                     *-- Empresa (SigCdEmp.Cemps / Razas)
2612:                     loc_oPg.txt_4c__empresa.Value      = NVL(.this_cEmpresa, "")
2613:                     loc_oPg.txt_4c__empresa_desc.Value = NVL(.this_cDEmpresa, "")
2614: 
2615:                     *-- Grupo de contas (SigCdGcr.Codigos / Descrs)
2616:                     loc_oPg.txt_4c__Cd_GrEstoque.Value = NVL(.this_cGrupo, "")
2617:                     loc_oPg.txt_4c__Ds_GrEstoque.Value = NVL(.this_cDGrupo, "")
2618: 
2619:                     *-- Status do cliente: 1=Geral 2=Ativos 3=Inativos
2620:                     loc_oPg.obj_4c_OptStatus.Value     = THIS.IndiceValido(.this_nStatus, ;
2621:                         loc_oPg.obj_4c_OptStatus.ButtonCount)
2622: 
2623:                     *-- Localizacao (cidade guarda a DESCRICAO, igual ao legado)
2624:                     loc_oPg.txt_4c_Cidade.Value        = NVL(.this_cCidade, "")
2625:                     loc_oPg.txt_4c_Estado.Value        = NVL(.this_cEstado, "")
2626:                     loc_oPg.txt_4c_DEstado.Value       = NVL(.this_cDEstado, "")
2627:                     loc_oPg.txt_4c__Dpais.Value        = NVL(.this_cPais, "")
2628: 
2629:                     *-- Tabela de preco (SigOpTdz.codigos / descrs)
2630:                     loc_oPg.txt_4c_Tabela.Value        = NVL(.this_cTabelaPreco, "")
2631:                     loc_oPg.txt_4c_DTabela.Value       = NVL(.this_cDTabelaPreco, "")

*-- Linhas 2653 a 2741:
2653:         CATCH TO loc_oErro
2654:             MsgErro(loc_oErro.Message + CHR(13) + ;
2655:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2656:                 "Procedure: " + loc_oErro.Procedure, "BOParaForm")
2657:         ENDTRY
2658:     ENDPROC
2659: 
2660:     *--------------------------------------------------------------------------
2661:     * IndiceValido - Normaliza indice 1-based de ComboBox/OptionGroup
2662:     *   ComboBox com Style = 2 e OptionGroup sao 1-based: atribuir 0 (ou um
2663:     *   indice fora da faixa) deixa o controle sem selecao nenhuma. Devolve
2664:     *   sempre um indice dentro de 1..par_nMaximo, caindo em 1 quando o valor
2665:     *   do BO nao for numerico ou a lista ainda estiver vazia.
2666:     *--------------------------------------------------------------------------
2667:     PROTECTED FUNCTION IndiceValido(par_nValor, par_nMaximo)
2668:         LOCAL loc_nValor, loc_nMaximo
2669: 
2670:         loc_nMaximo = IIF(VARTYPE(par_nMaximo) = "N", INT(par_nMaximo), 0)
2671:         loc_nValor  = IIF(VARTYPE(par_nValor) = "N", INT(par_nValor), 1)
2672: 
2673:         IF loc_nValor < 1
2674:             loc_nValor = 1
2675:         ENDIF
2676:         IF loc_nMaximo > 0 AND loc_nValor > loc_nMaximo
2677:             loc_nValor = loc_nMaximo
2678:         ENDIF
2679: 
2680:         RETURN loc_nValor
2681:     ENDFUNC
2682: 
2683:     *--------------------------------------------------------------------------
2684:     * HabilitarCampos - Habilita (.T.) ou bloqueia (.F.) os 20 filtros da tela.
2685:     *   Em cadastro: alterna conforme o modo INCLUIR/ALTERAR/VISUALIZAR.
2686:     *   Em relatorio: nao ha modo, mas o metodo eh real e serve para bloquear
2687:     *   os filtros enquanto a saida esta sendo gerada.
2688:     *   TextBox usa ReadOnly (nao muda cor nem impede ler o que esta na tela);
2689:     *   OptionGroup NAO tem ReadOnly (medido em
2690:     *   automation\propriedades_baseclasses.txt - regra #33) e ComboBox com
2691:     *   Style = 2 TEM a propriedade mas IGNORA a atribuicao (medido no VFP9),
2692:     *   entao os dois usam Enabled. Ao reabilitar, reaplica as regras de When
2693:     *   do legado via
2694:     *   AjustarSituacaoTipo/AjustarSaldoPorRelacao - sem isso, Igual/Diferente
2695:     *   e Sim/Nao voltariam habilitados mesmo sem situacao escolhida ou com
2696:     *   Relacao = Simplificada (regra #40: quem desabilita tem de repor o
2697:     *   estado CERTO no caminho de volta, nao um .T. cego).
2698:     *   PEMSTATUS antes de cada controle porque o harness pode chamar este
2699:     *   metodo antes de a pagina estar montada.
2700:     *--------------------------------------------------------------------------
2701:     PROCEDURE HabilitarCampos(par_lHabilitar)
2702:         LOCAL loc_lHabilitar, loc_oPg, loc_nI, loc_cNome, loc_oErro
2703:         LOCAL ARRAY loc_aTextos[13]
2704:         TRY
2705:             loc_lHabilitar = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .T.)
2706:             loc_oPg        = THIS.pgf_4c_Paginas.Page1
2707: 
2708:             IF VARTYPE(loc_oPg) = "O"
2709:                 *-- TextBox de filtro (ReadOnly existe em TEXTBOX)
2710:                 loc_aTextos[1]  = "txt_4c__cd_estoque"
2711:                 loc_aTextos[2]  = "txt_4c__ds_estoque"
2712:                 loc_aTextos[3]  = "txt_4c__empresa"
2713:                 loc_aTextos[4]  = "txt_4c__empresa_desc"
2714:                 loc_aTextos[5]  = "txt_4c__Cd_GrEstoque"
2715:                 loc_aTextos[6]  = "txt_4c__Ds_GrEstoque"
2716:                 loc_aTextos[7]  = "txt_4c_Cidade"
2717:                 loc_aTextos[8]  = "txt_4c_Estado"
2718:                 loc_aTextos[9]  = "txt_4c_DEstado"
2719:                 loc_aTextos[10] = "txt_4c__Dpais"
2720:                 loc_aTextos[11] = "txt_4c_Tabela"
2721:                 loc_aTextos[12] = "txt_4c_DTabela"
2722:                 loc_aTextos[13] = "txt_4c_Seg"
2723: 
2724:                 FOR loc_nI = 1 TO ALEN(loc_aTextos)
2725:                     loc_cNome = loc_aTextos[loc_nI]
2726:                     IF PEMSTATUS(loc_oPg, loc_cNome, 5)
2727:                         *-- Membro alcancado por NOME: STORE ... TO (expr), nunca
2728:                         *-- Controls(nome) nem EVALUATE com "=" dentro da string
2729:                         *-- (CLAUDE.md regras #15 e #34)
2730:                         STORE !loc_lHabilitar TO ("loc_oPg." + loc_cNome + ".ReadOnly")
2731:                     ENDIF
2732:                 ENDFOR
2733: 
2734:                 *-- ComboBox com Style = 2: COMBOBOX tem a propriedade ReadOnly,
2735:                 *-- mas com Style = 2 (Dropdown List) o VFP9 DESCARTA a
2736:                 *-- atribuicao EM SILENCIO. Medido em 2026-12-14
2737:                 *-- (automation\probes\ProbeComboReadOnly.prg): Style = 0 aceita
2738:                 *-- (.T.), Style = 2 volta a .F. em qualquer ordem - inclusive
2739:                 *-- atribuindo ReadOnly ANTES do Style. Os 3 ComboBox deste form
2740:                 *-- sao Style = 2 (transcrito do SCX), entao o unico bloqueio que
2741:                 *-- de fato pega eh Enabled.

*-- Linhas 2749 a 2831:
2749:                     loc_oPg.cbo_4c_Cmb_Situa.Enabled = loc_lHabilitar
2750:                 ENDIF
2751: 
2752:                 *-- OptionGroup NAO tem ReadOnly - usa Enabled
2753:                 IF PEMSTATUS(loc_oPg, "obj_4c_OptStatus", 5)
2754:                     loc_oPg.obj_4c_OptStatus.Enabled = loc_lHabilitar
2755:                 ENDIF
2756:                 IF PEMSTATUS(loc_oPg, "obj_4c_OptSitua", 5)
2757:                     loc_oPg.obj_4c_OptSitua.Enabled = loc_lHabilitar
2758:                 ENDIF
2759:                 IF PEMSTATUS(loc_oPg, "obj_4c_OptRelacao", 5)
2760:                     loc_oPg.obj_4c_OptRelacao.Enabled = loc_lHabilitar
2761:                 ENDIF
2762:                 IF PEMSTATUS(loc_oPg, "obj_4c_Op_Saldo", 5)
2763:                     loc_oPg.obj_4c_Op_Saldo.Enabled = loc_lHabilitar
2764:                 ENDIF
2765: 
2766:                 IF loc_lHabilitar
2767:                     THIS.AjustarSituacaoTipo()
2768:                     THIS.AjustarSaldoPorRelacao()
2769:                 ENDIF
2770:             ENDIF
2771:         CATCH TO loc_oErro
2772:             MsgErro(loc_oErro.Message + CHR(13) + ;
2773:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2774:                 "Procedure: " + loc_oErro.Procedure, "HabilitarCampos")
2775:         ENDTRY
2776:     ENDPROC
2777: 
2778:     *--------------------------------------------------------------------------
2779:     * LimparCampos - Devolve os filtros ao estado INICIAL declarado no SCX.
2780:     *   Os defaults sao os do dump legado, NAO "tudo zero": Cmb_Ordem1 = 1
2781:     *   (Codigo), Cmb_Ordem2 = 5 (Estado), optRelacao = 1 (Completa),
2782:     *   optSitua = 1 (Igual), Op_Saldo = 2 (Nao), optStatus = 1 (Geral),
2783:     *   Cmb_Situa = 1 (primeiro item, "Todas Situacoes"). Zerar um
2784:     *   ComboBox/OptionGroup 1-based deixaria o controle SEM selecao e mudaria
2785:     *   o resultado do relatorio (regra #45).
2786:     *   A lista de situacoes NAO eh reconsultada aqui: ela eh carregada uma vez
2787:     *   por CarregarSituacoes (equivalente ao Init legado) e so o INDICE volta
2788:     *   ao primeiro item.
2789:     *   Fecha reaplicando as regras de When do legado, como o Init faz.
2790:     *--------------------------------------------------------------------------
2791:     PROCEDURE LimparCampos()
2792:         LOCAL loc_oPg, loc_oErro
2793:         TRY
2794:             loc_oPg = THIS.pgf_4c_Paginas.Page1
2795:             IF VARTYPE(loc_oPg) = "O"
2796:                 *-- Representante
2797:                 loc_oPg.txt_4c__cd_estoque.Value   = ""
2798:                 loc_oPg.txt_4c__ds_estoque.Value   = ""
2799: 
2800:                 *-- Ordenacao (defaults do SCX: 1 e 5)
2801:                 loc_oPg.cbo_4c_Cmb_Ordem1.Value    = THIS.IndiceValido(1, ;
2802:                     loc_oPg.cbo_4c_Cmb_Ordem1.ListCount)
2803:                 loc_oPg.cbo_4c_Cmb_Ordem2.Value    = THIS.IndiceValido(5, ;
2804:                     loc_oPg.cbo_4c_Cmb_Ordem2.ListCount)
2805: 
2806:                 *-- Empresa / Grupo de contas
2807:                 loc_oPg.txt_4c__empresa.Value      = ""
2808:                 loc_oPg.txt_4c__empresa_desc.Value = ""
2809:                 loc_oPg.txt_4c__Cd_GrEstoque.Value = ""
2810:                 loc_oPg.txt_4c__Ds_GrEstoque.Value = ""
2811: 
2812:                 *-- Status do cliente (default do SCX: 1 = Geral)
2813:                 loc_oPg.obj_4c_OptStatus.Value     = 1
2814: 
2815:                 *-- Localizacao
2816:                 loc_oPg.txt_4c_Cidade.Value        = ""
2817:                 loc_oPg.txt_4c_Estado.Value        = ""
2818:                 loc_oPg.txt_4c_DEstado.Value       = ""
2819:                 loc_oPg.txt_4c__Dpais.Value        = ""
2820: 
2821:                 *-- Tabela de preco
2822:                 loc_oPg.txt_4c_Tabela.Value        = ""
2823:                 loc_oPg.txt_4c_DTabela.Value       = ""
2824: 
2825:                 *-- Situacao: volta ao 1o item da lista ja carregada
2826:                 loc_oPg.cbo_4c_Cmb_Situa.Value     = THIS.IndiceValido(1, ;
2827:                     loc_oPg.cbo_4c_Cmb_Situa.ListCount)
2828:                 loc_oPg.obj_4c_OptSitua.Value      = 1
2829: 
2830:                 *-- Segmento
2831:                 loc_oPg.txt_4c_Seg.Value           = ""

*-- Linhas 2841 a 2901:
2841:         CATCH TO loc_oErro
2842:             MsgErro(loc_oErro.Message + CHR(13) + ;
2843:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2844:                 "Procedure: " + loc_oErro.Procedure, "LimparCampos")
2845:         ENDTRY
2846:     ENDPROC
2847: 
2848:     *--------------------------------------------------------------------------
2849:     * CarregarLista - Nome do contrato CRUD para recarregar a grade da Lista.
2850:     *   SIGRELCL nao tem lista de registros: o dump do SCX nao declara Grid,
2851:     *   nem AddCursor com grade, nem Page1/Page2 de cadastro - a unica pagina
2852:     *   eh a de filtros, e os dados consultados vao para os cursores do FRX
2853:     *   (TmpCli / TmpCli2 / TmpLimite), nunca para a tela. Criar uma grade aqui
2854:     *   seria inventar superficie que o legado nao tem (viola o PILAR 1).
2855:     *   Devolve .T. para o pipeline seguir.
2856:     *   PUBLIC de proposito: o harness chama oForm.CarregarLista() de FORA da
2857:     *   classe (CLAUDE.md regra #3).
2858:     *--------------------------------------------------------------------------
2859:     PROCEDURE CarregarLista()
2860:         RETURN .T.
2861:     ENDPROC
2862: 
2863:     *--------------------------------------------------------------------------
2864:     * AjustarBotoesPorModo - Nome do contrato CRUD para ligar/desligar a barra
2865:     *   conforme o modo (LISTA/INCLUIR/ALTERAR/VISUALIZAR/EXCLUIR).
2866:     *   SIGRELCL nao tem modo: o btnReport legado nunca desabilita botao algum
2867:     *   - os 4 (Visualizar / Imprimir / Arquivos Email / Encerrar) ficam sempre
2868:     *   disponiveis. Este metodo eh o funil que GARANTE isso, repondo
2869:     *   Enabled = .T. nos botoes que existirem - e eh o lugar certo para
2870:     *   reabilita-los depois de um HabilitarCampos(.F.) (CLAUDE.md regra #40).
2871:     *   Percorre por ButtonCount, nunca por indice fixo (CLAUDE.md regra #3).
2872:     *   PUBLIC de proposito: o harness chama oForm.AjustarBotoesPorModo() de
2873:     *   FORA da classe.
2874:     *--------------------------------------------------------------------------
2875:     PROCEDURE AjustarBotoesPorModo()
2876:         LOCAL loc_nI, loc_oErro
2877:         TRY
2878:             IF VARTYPE(THIS.cmg_4c_Botoes) = "O"
2879:                 FOR loc_nI = 1 TO THIS.cmg_4c_Botoes.ButtonCount
2880:                     THIS.cmg_4c_Botoes.Buttons(loc_nI).Enabled = .T.
2881:                 ENDFOR
2882:             ENDIF
2883:         CATCH TO loc_oErro
2884:             MsgErro(loc_oErro.Message + CHR(13) + ;
2885:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2886:                 "Procedure: " + loc_oErro.Procedure, "AjustarBotoesPorModo")
2887:         ENDTRY
2888:     ENDPROC
2889: 
2890:     *--------------------------------------------------------------------------
2891:     * Destroy - Libera BO ao destruir o form
2892:     *   NAO usar .Release() em objeto Custom/BO - apenas .NULL.
2893:     *--------------------------------------------------------------------------
2894:     PROCEDURE Destroy()
2895:         IF VARTYPE(THIS.this_oRelatorio) = "O"
2896:             THIS.this_oRelatorio = .NULL.
2897:         ENDIF
2898:         DODEFAULT()
2899:     ENDPROC
2900: 
2901: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SIGRELCLBO.prg):
*==============================================================================
* SIGRELCLBO.PRG
* Business Object - Relatorio de Relacao de Clientes
*
* Herda de RelatorioBase
* Tabelas: SigCdCli (clientes), SigClLcr (limites de credito), SigCdPam
*          (parametros/moeda corrente), SigCdCst (situacoes), SigCdMun
*          (municipios), SigCdUfs (estados), SigOpTdz (tabelas de preco),
*          SigCdSct (segmentos), SigCdEmp (empresas), SigMvSlc (saldos),
*          SigChe/SigCqChm/SigCdOpt (cheques, quando Relacao=Completa)
* Relatorio: SigReLcl.frx
*==============================================================================

DEFINE CLASS SIGRELCLBO AS RelatorioBase

    *-- Filtro de representante (SigCdCli.contavens)
    this_cRepresentante         = ""
    this_cDRepresentante        = ""

    *-- Ordenacao (Cmb_Ordem1/Cmb_Ordem2 - indice 1-based da RowSource estatica)
    *   1=Codigo 2=Razao Social 3=Identificacao 4=CEP 5=Estado 6=Representante
    *   7=Cidade (so Ordem2 tem 8=Nenhuma)
    this_nOrdem1                = 1
    this_nOrdem2                = 5

    *-- Filtro de cidade (Get_Cidade - apos lookup, guarda a DESCRICAO)
    this_cCidade                = ""

    *-- Filtro de estado/UF (SigCdUfs.estados/descrs)
    this_cEstado                = ""
    this_cDEstado               = ""

    *-- Filtro de pais (get_Dpais)
    this_cPais                  = ""

    *-- Filtro de tabela de preco (SigOpTdz.codigos/descrs)
    this_cTabelaPreco           = ""
    this_cDTabelaPreco          = ""

    *-- Tipo de relacao: 1=Completa 2=Simplificada (optRelacao)
    this_nRelacao               = 1

    *-- Situacao (Cmb_Situa - indice na lista dinamica carregada de SigCdCst,
    *   1 = "Todas Situacoes") e tipo de filtro (optSitua: 1=Igual 2=Diferente)
    this_nSituacao               = 1
    this_nSituacaoTipo           = 1

    *-- Imprime saldo: 1=Sim 2=Nao (Op_Saldo - so visivel quando Relacao=Completa)
    this_nSaldo                 = 2

    *-- Filtro de empresa (SigCdEmp.cemps/razas)
    this_cEmpresa                = ""
    this_cDEmpresa               = ""

    *-- Filtro de grupo de contas (SigCdCeg - via fAcessoContab)
    this_cGrupo                  = ""
    this_cDGrupo                 = ""

    *-- Filtro de segmento (SigCdSct.codigos/descs)
    this_cSegmento                = ""

    *-- Status do cliente: 1=Geral 2=Ativos 3=Inativos (optStatus)
    this_nStatus                 = 1

    *-- Cursor principal consumido pelo relatorio (equivalente ao TmpCli legado)
    this_cCursorDados            = "TmpCli"

    *-- Cursor de cabecalho (titulo/periodo) consumido pelo FRX
    this_cCursorCabecalho        = "CsCabecalho"

    *-- Nome-base do FRX legado (sem path, sem extensao)
    this_cArquivoRelatorio       = "SigReLcl"

    *--------------------------------------------------------------------------
    * Init - Inicializa o BO com valores padrao identicos ao legado
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        THIS.this_cTabela             = "SigCdCli"
        THIS.this_cCampoChave         = "iclis"

        THIS.this_cRepresentante      = ""
        THIS.this_cDRepresentante     = ""
        THIS.this_nOrdem1             = 1
        THIS.this_nOrdem2             = 5
        THIS.this_cCidade             = ""
        THIS.this_cEstado             = ""
        THIS.this_cDEstado            = ""
        THIS.this_cPais               = ""
        THIS.this_cTabelaPreco        = ""
        THIS.this_cDTabelaPreco       = ""
        THIS.this_nRelacao            = 1
        THIS.this_nSituacao           = 1
        THIS.this_nSituacaoTipo       = 1
        THIS.this_nSaldo              = 2
        THIS.this_cEmpresa            = ""
        THIS.this_cDEmpresa           = ""
        THIS.this_cGrupo              = ""
        THIS.this_cDGrupo             = ""
        THIS.this_cSegmento           = ""
        THIS.this_nStatus             = 1

        THIS.this_cCursorDados        = "TmpCli"
        THIS.this_cCursorCabecalho    = "CsCabecalho"
        THIS.this_cArquivoRelatorio   = "SigReLcl"

        RETURN DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Monta CsCabecalho/TmpCli a partir dos filtros do form,
    * reproduzindo literalmente o PROCEDURE processamento do SIGRELCL.SCX.
    *--------------------------------------------------------------------------
    PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_lErroFatal, loc_cSQL, loc_nResult, loc_oErro
        LOCAL loc_cTitulo, loc_cPeriodo, loc_cWhereSit, loc_cOrdem1, loc_cOrdem2
        LOCAL loc_cSituaCodigo, loc_cSituaTexto
        LOCAL loc_cGrupo, loc_cConta, loc_nSaldoCc, loc_nChequeC, loc_nChequeP

        loc_lSucesso  = .F.
        loc_lErroFatal = .F.

        TRY
            DO WHILE .T.

                *-- Limpa cursores de execucao anterior
                IF USED("CsCabecalho")
                    USE IN CsCabecalho
                ENDIF
                IF USED("TmpCli")
                    USE IN TmpCli
                ENDIF
                IF USED("cursor_4c_SigRelClPam")
                    USE IN cursor_4c_SigRelClPam
                ENDIF
                IF USED("cursor_4c_SigRelClCst")
                    USE IN cursor_4c_SigRelClCst
                ENDIF
                IF USED("cursor_4c_SigRelClLim")
                    USE IN cursor_4c_SigRelClLim
                ENDIF
                IF USED("cursor_4c_SigRelClLimJn")
                    USE IN cursor_4c_SigRelClLimJn
                ENDIF
                IF USED("cursor_4c_SigRelClChq")
                    USE IN cursor_4c_SigRelClChq
                ENDIF
                IF USED("cursor_4c_SigRelClMvs")
                    USE IN cursor_4c_SigRelClMvs
                ENDIF
                IF USED("cursor_4c_SigRelClFp")
                    USE IN cursor_4c_SigRelClFp
                ENDIF

                *-- Parametros gerais (SigCdPam) - moecents/chqlcreds usados no
                *-- calculo de saldo/limite mais abaixo
                loc_cSQL = "SELECT moecents, chqlcreds, grpadvens FROM SigCdPam"
                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClPam")
                IF loc_nResult < 1 OR RECCOUNT("cursor_4c_SigRelClPam") = 0
                    THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                        "vel obter os par" + CHR(226) + "metros gerais (SigCdPam)."
                    EXIT
                ENDIF
                SELECT cursor_4c_SigRelClPam
                GO TOP

                *-- Situacao selecionada (Cmb_Situa): indice 1 = "Todas Situacoes"
                *-- (sem filtro); indices seguintes = SigCdCst ORDER BY codigos
                loc_cSituaCodigo = ""
                loc_cSituaTexto  = ""
                IF THIS.this_nSituacao > 1
                    loc_cSQL = "SELECT codigos, descrs FROM SigCdCst ORDER BY codigos"
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClCst")
                    IF loc_nResult < 1
                        THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                            "vel obter as situa" + CHR(231) + CHR(245) + "es (SigCdCst)."
                        EXIT
                    ENDIF
                    IF USED("cursor_4c_SigRelClCst") AND ;
                       BETWEEN(THIS.this_nSituacao - 1, 1, RECCOUNT("cursor_4c_SigRelClCst"))
                        GO (THIS.this_nSituacao - 1) IN cursor_4c_SigRelClCst
                        loc_cSituaCodigo = ALLTRIM(cursor_4c_SigRelClCst.codigos)
                        loc_cSituaTexto  = ALLTRIM(cursor_4c_SigRelClCst.codigos) + " - " + ;
                            ALLTRIM(cursor_4c_SigRelClCst.descrs)
                    ENDIF
                    IF USED("cursor_4c_SigRelClCst")
                        USE IN cursor_4c_SigRelClCst
                    ENDIF
                ENDIF

                *-- lcRelacao: PUBLIC do legado ("Public lcRelacao" + "lcRelacao =
                *-- Str(ThisForm.optRelacao.Value,1)" no PROCEDURE processamento).
                *-- NAO eh variavel de conveniencia: o SigReLcl.frx usa
                *-- "lcRelacao='1'" como Print When em 35 campos/rotulos (as
                *-- colunas que so saem na Relacao Completa - Endereco, Bairro,
                *-- CGC/CPF, Insc.Est., Fax, CEP, Moe, Saldo Disp., Sit., ...).
                *-- Sem ela o REPORT FORM estoura "Variable 'LCRELACAO' is not
                *-- found" e Visualizar/Imprimir/Documento falham SEMPRE.
                PUBLIC lcRelacao
                lcRelacao = STR(THIS.this_nRelacao, 1)

                *-- Cabecalho (titulo + periodo) - CsCabecalho/pTitulo/pPeriodo
                *-- sao os nomes que o SigReLcl.frx consome diretamente
                loc_cTitulo = "Rela" + CHR(231) + CHR(227) + "o de Clientes " + ;
                    IIF(lcRelacao = "1", "(Completa)", "(Simplificada)")

                loc_cPeriodo = ;
                    IIF(!EMPTY(THIS.this_cRepresentante), "Representante : " + THIS.this_cRepresentante, "") + ;
                    IIF(!EMPTY(THIS.this_cCidade), " Cidade : " + THIS.this_cCidade, "") + ;
                    IIF(!EMPTY(THIS.this_cEstado), " Estado : " + THIS.this_cEstado, "") + ;
                    IIF(!EMPTY(THIS.this_cTabelaPreco), " Tabela : " + THIS.this_cTabelaPreco, "") + ;
                    IIF(!EMPTY(THIS.this_cEmpresa), "Empresa : " + THIS.this_cEmpresa, "") + ;
                    IIF(!EMPTY(THIS.this_cGrupo), "Grupos  : " + THIS.this_cGrupo, "") + ;
                    IIF(!EMPTY(THIS.this_cSegmento), "Segmento: " + THIS.this_cSegmento, "") + ;
                    IIF(!EMPTY(loc_cSituaTexto), " Situa" + CHR(231) + CHR(227) + "o : " + loc_cSituaTexto, "")

                CREATE CURSOR CsCabecalho (pTitulo C(200), pPeriodo C(200))
                INSERT INTO CsCabecalho (pTitulo, pPeriodo) VALUES (loc_cTitulo, loc_cPeriodo)

                *-- Where da consulta principal (SigCdCli) - transcrito literalmente
                loc_cWhereSit = "0 = 0" + ;
                    IIF(!EMPTY(THIS.this_cRepresentante), " AND contavens = " + EscaparSQL(THIS.this_cRepresentante), "") + ;
                    IIF(!EMPTY(THIS.this_cCidade), " AND cidas = " + EscaparSQL(THIS.this_cCidade), "") + ;
                    IIF(!EMPTY(THIS.this_cEstado), " AND estas = " + EscaparSQL(THIS.this_cEstado), "") + ;
                    IIF(!EMPTY(THIS.this_cTabelaPreco), " AND tabds = " + EscaparSQL(THIS.this_cTabelaPreco), "") + ;
                    IIF(!EMPTY(THIS.this_cEmpresa), " AND emps = " + EscaparSQL(THIS.this_cEmpresa), "") + ;
                    IIF(!EMPTY(THIS.this_cGrupo), " AND grupos = " + EscaparSQL(THIS.this_cGrupo), "") + ;
                    IIF(!EMPTY(THIS.this_cSegmento), " AND codsegs = " + EscaparSQL(THIS.this_cSegmento), "") + ;
                    IIF(!EMPTY(loc_cSituaCodigo), ;
                        IIF(THIS.this_nSituacaoTipo = 1, ;
                            " AND situas = " + EscaparSQL(loc_cSituaCodigo), ;
                            " AND situas <> " + EscaparSQL(loc_cSituaCodigo)), "") + ;
                    IIF(!EMPTY(THIS.this_cPais), " AND paises = " + EscaparSQL(THIS.this_cPais), "") + ;
                    IIF(THIS.this_nStatus = 1, "", ;
                        IIF(THIS.this_nStatus = 2, " AND inativas <> 1", " AND inativas = 1")) + ;
                    " AND contavens IS NOT NULL"

                *-- Ordenacao: lnOrdem1/lnOrdem2 sao POSICOES na lista de colunas
                *-- do SELECT abaixo (ORDER BY 1, ORDER BY 6 etc, igual ao legado)
                *-- Transcricao literal do legado: indice 7 (Cidade) no 2o combo
                *-- zera a 2a ordenacao - nao "corrigir", e o comportamento original
                loc_cOrdem1 = STR(THIS.this_nOrdem1, 1)
                IF THIS.this_nOrdem2 = 7
                    loc_cOrdem2 = ""
                ELSE
                    loc_cOrdem2 = STR(THIS.this_nOrdem2, 1)
                ENDIF

                *-- Consulta principal (equivalente a TmpCli2 -> TmpCli do legado)
                loc_cSQL = "SELECT iclis, razaos, rclis, ceps, estas, contavens, cidas, " + ;
                    "grupos, endes, nums, faxs, cpfs, bairs, rgs, tel1s, tel2s, tabds, " + ;
                    "ddds, contato, situas, " + ;
                    "CAST(SPACE(3) AS CHAR(3)) AS moeda, " + ;
                    "CAST(0 AS NUMERIC(14,2)) AS limite, compls, " + ;
                    "CAST(0 AS NUMERIC(14,2)) AS saldisps, ultcomps, emails, emps " + ;
                    "FROM SigCdCli " + ;
                    "WHERE " + loc_cWhereSit + ;
                    " ORDER BY " + loc_cOrdem1 + ;
                    IIF(!EMPTY(loc_cOrdem2) AND loc_cOrdem2 <> loc_cOrdem1, ", " + loc_cOrdem2, "")

                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClTmp")
                IF loc_nResult < 1
                    THIS.this_cMensagemErro = "Erro ao buscar os clientes (SigCdCli)."
                    EXIT
                ENDIF

                *-- Cursor READWRITE - o legado tambem reabre a consulta como
                *-- alias editavel (Use Dbf('TmpCli2') Alias TmpCli) porque o
                *-- passo seguinte faz REPLACE (regra do cursor de SQLEXEC)
                SELECT * FROM cursor_4c_SigRelClTmp INTO CURSOR TmpCli READWRITE
                IF USED("cursor_4c_SigRelClTmp")
                    USE IN cursor_4c_SigRelClTmp
                ENDIF

                SELECT TmpCli
                REPLACE ALL limite WITH 0, saldisps WITH 0
                INDEX ON grupos + iclis TAG Unica

                *-- Limites de credito (SigClLcr) - acumula no limite de TmpCli,
                *-- convertendo moeda quando diferente da moeda corrente (SigCdPam)
                loc_cSQL = "SELECT grupos, contas, limcres, moedas FROM SigClLcr"
                loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClLim")
                IF loc_nResult < 1
                    THIS.this_cMensagemErro = "Erro ao buscar os limites de cr" + CHR(233) + ;
                        "dito (SigClLcr)."
                    EXIT
                ENDIF

                SELECT a.* FROM cursor_4c_SigRelClLim a, TmpCli b ;
                    WHERE a.grupos = b.grupos AND a.contas = b.iclis ;
                    INTO CURSOR cursor_4c_SigRelClLimJn

                IF USED("cursor_4c_SigRelClLimJn")
                    SELECT cursor_4c_SigRelClLimJn
                    GO TOP
                    SCAN
                        IF SEEK(cursor_4c_SigRelClLimJn.grupos + cursor_4c_SigRelClLimJn.contas, "TmpCli", "Unica")
                            SELECT TmpCli
                            REPLACE moeda WITH cursor_4c_SigRelClPam.moecents
                            IF cursor_4c_SigRelClLimJn.moedas <> cursor_4c_SigRelClPam.moecents
                                REPLACE TmpCli.limite WITH TmpCli.limite + ;
                                    ((cursor_4c_SigRelClLimJn.limcres * ;
                                      fBuscarCotacao(cursor_4c_SigRelClLimJn.moedas, DATE(), gnConnHandle)) / ;
                                     fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle))
                            ELSE
                                REPLACE TmpCli.limite WITH TmpCli.limite + cursor_4c_SigRelClLimJn.limcres
                            ENDIF
                            REPLACE TmpCli.moeda WITH cursor_4c_SigRelClPam.moecents
                        ENDIF
                        SELECT cursor_4c_SigRelClLimJn
                    ENDSCAN
                    USE IN cursor_4c_SigRelClLimJn
                ENDIF

                *-- Saldo disponivel (cheques em aberto) - so Relacao=Completa e
                *-- Imprime Saldo=Sim, igual ao legado
                IF THIS.this_nSaldo = 1 AND THIS.this_nRelacao = 1

                    loc_cSQL = "SELECT a.grclis AS grupos, a.iclis AS contas, " + ;
                        "SUM(a.valors) AS valors, a.fpags " + ;
                        "FROM SigChe a " + ;
                        "INNER JOIN SigCqChm b ON b.nums = a.nums " + ;
                        "INNER JOIN SigCdOpt c ON a.umovs = c.operacaos AND c.tipos = 'DB' " + ;
                        "GROUP BY a.grclis, a.iclis, a.fpags"
                    loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClChqTmp")
                    IF loc_nResult < 1
                        THIS.this_cMensagemErro = "Erro ao buscar os cheques em aberto (SigChe)."
                        EXIT
                    ENDIF

                    SELECT * FROM cursor_4c_SigRelClChqTmp INTO CURSOR cursor_4c_SigRelClChq READWRITE
                    IF USED("cursor_4c_SigRelClChqTmp")
                        USE IN cursor_4c_SigRelClChqTmp
                    ENDIF
                    SELECT cursor_4c_SigRelClChq
                    INDEX ON grupos + contas TAG Unica

                    SELECT TmpCli
                    GO TOP
                    SCAN
                        loc_cGrupo   = TmpCli.grupos
                        loc_cConta   = TmpCli.iclis
                        loc_nSaldoCc = 0
                        loc_nChequeC = 0
                        loc_nChequeP = 0

                        loc_cSQL = "SELECT moedas, saldos FROM SigMvSlc WHERE grupos = " + ;
                            EscaparSQL(loc_cGrupo) + " AND contas = " + EscaparSQL(loc_cConta)
                        loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClMvs")
                        IF loc_nResult < 0
                            THIS.this_cMensagemErro = "Erro ao buscar saldos (SigMvSlc)."
                            loc_lErroFatal = .T.
                            EXIT
                        ENDIF
                        IF USED("cursor_4c_SigRelClMvs")
                            SELECT cursor_4c_SigRelClMvs
                            GO TOP
                            SCAN
                                loc_nSaldoCc = loc_nSaldoCc + ;
                                    ROUND((cursor_4c_SigRelClMvs.saldos * ;
                                           fBuscarCotacao(cursor_4c_SigRelClMvs.moedas, DATE(), gnConnHandle)) / ;
                                          fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle), 2)
                            ENDSCAN
                            USE IN cursor_4c_SigRelClMvs
                        ENDIF

                        IF USED("cursor_4c_SigRelClChq")
                            SELECT cursor_4c_SigRelClChq
                            SET ORDER TO Unica
                            IF SEEK(loc_cGrupo + loc_cConta)
                                SCAN WHILE cursor_4c_SigRelClChq.grupos = loc_cGrupo ;
                                     AND cursor_4c_SigRelClChq.contas = loc_cConta
                                    IF EMPTY(cursor_4c_SigRelClChq.fpags)
                                        *-- transcrito literalmente do legado
                                        *-- (usa loc_nChequeC, nao acumula em loc_nChequeP)
                                        loc_nChequeP = loc_nChequeC + cursor_4c_SigRelClChq.valors
                                    ELSE
                                        loc_cSQL = "SELECT valpends FROM SigOpFp WHERE fpags = " + ;
                                            EscaparSQL(cursor_4c_SigRelClChq.fpags)
                                        loc_nResult = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigRelClFp")
                                        IF loc_nResult < 0
                                            THIS.this_cMensagemErro = "Erro ao buscar forma de pagamento (SigOpFp)."
                                            loc_lErroFatal = .T.
                                            EXIT
                                        ENDIF
                                        IF USED("cursor_4c_SigRelClFp")
                                            SELECT cursor_4c_SigRelClFp
                                            GO TOP
                                            IF cursor_4c_SigRelClFp.valpends <> 1
                                                loc_nChequeC = loc_nChequeC + cursor_4c_SigRelClChq.valors
                                            ELSE
                                                loc_nChequeP = loc_nChequeP + cursor_4c_SigRelClChq.valors
                                            ENDIF
                                            USE IN cursor_4c_SigRelClFp
                                        ENDIF
                                    ENDIF
                                    SELECT cursor_4c_SigRelClChq
                                ENDSCAN
                            ENDIF
                        ENDIF

                        IF loc_lErroFatal
                            EXIT
                        ENDIF

                        loc_nChequeC = ROUND(loc_nChequeC / fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle), 2)
                        loc_nChequeP = ROUND(loc_nChequeP / fBuscarCotacao(cursor_4c_SigRelClPam.moecents, DATE(), gnConnHandle), 2)

                        SELECT TmpCli
                        REPLACE saldisps WITH TmpCli.limite - loc_nSaldoCc - ;
                            IIF(cursor_4c_SigRelClPam.chqlcreds, loc_nChequeC, 0)
                    ENDSCAN

                    IF loc_lErroFatal
                        EXIT
                    ENDIF
                ENDIF

                SELECT TmpCli
                SET ORDER TO
                GO TOP

                *-- Cursor-empty guard (Pattern #167 auto): sem esse guard, loc_lSucesso=.T.
                *   com TmpCli vazio faria REPORT FORM renderizar preview branco
                *   sem mensagem para o usuario (BtnVisualizarClick espera .F.+MsgErro).
                IF RECCOUNT("TmpCli") = 0
                    THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                    loc_lSucesso = .F.
                ELSE
                    loc_lSucesso = .T.
                ENDIF
                EXIT
            ENDDO

        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * EmitirRelatorio - Funil unico de Visualizar / Imprimir / Documento
    *   Reproduz o guard do dispatcher legado: o btnReport.Click do frmrelatorio
    *   so chama Visualizacao()/Impressao() dentro de "If (Used() And Not Eof())"
    *   - sem registro, o legado simplesmente NAO emite o relatorio.
    *   A checagem do .frx eh acrescimo do novo ambiente: no legado o arquivo
    *   vivia na pasta corrente da aplicacao e o "Report Form SigReLcl" resolvia
    *   sozinho; aqui o FRX mora em projeto\app\reports e a ausencia dele daria
    *   o "File does not exist" cru, sem dizer qual arquivo falta.
    *
    *   par_cModo: "PREVIEW" | "PRINTER_PROMPT" | "PRINTER"
    *
    *   PROTECTED: so Visualizar/Imprimir/Documento (logo abaixo) o chamam -
    *   o form nunca toca neste metodo (regra #51).
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE EmitirRelatorio(par_cModo)
        LOCAL loc_lSucesso, loc_cFRX
        loc_lSucesso = .F.
        loc_cFRX = FULLPATH(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio + ".frx")

        DO CASE
            CASE !FILE(loc_cFRX)
                THIS.this_cMensagemErro = "Arquivo de relat" + CHR(243) + "rio n" + ;
                    CHR(227) + "o encontrado:" + CHR(13) + loc_cFRX

            CASE !USED(THIS.this_cCursorDados) OR RECCOUNT(THIS.this_cCursorDados) = 0
                *-- Cursor vazio NAO eh erro (o legado so nao imprime). O aviso
                *-- aqui ja eh o feedback, entao this_cMensagemErro fica VAZIA
                *-- para o form nao abrir um segundo dialogo por cima deste
                *-- (guard "!EMPTY(ObterMensagemErro())" dos Btn*Click).
                MsgAviso("Nenhum registro encontrado com os filtros informados.", ;
                    "Rela" + CHR(231) + CHR(227) + "o de Clientes")

            OTHERWISE
                SELECT (THIS.this_cCursorDados)
                GO TOP
                THIS.ReportFormIsolado(loc_cFRX, par_cModo)
                loc_lSucesso = .T.
        ENDCASE

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview (legado: PROCEDURE visualizacao)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        *-- Zera a mensagem da execucao anterior: sem isso, uma falha antiga
        *-- reaparece no dialogo quando a execucao nova para por cursor vazio
        *-- (que de proposito nao preenche this_cMensagemErro).
        THIS.this_cMensagemErro = ""
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.EmitirRelatorio("PREVIEW")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime com dialogo de impressora (legado: PROCEDURE impressao)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.EmitirRelatorio("PRINTER_PROMPT")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Documento - Imprime direto na impressora padrao, sem dialogo (legado:
    * PROCEDURE documento, acionada pelo 3o botao do btnReport - "DocExcel" no
    * framework generico; aqui o legado faz impressao silenciosa, transcrito
    * literalmente).
    *--------------------------------------------------------------------------
    PROCEDURE Documento()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        TRY
            IF THIS.PrepararDados()
                loc_lSucesso = THIS.EmitirRelatorio("PRINTER")
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Documento")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Exporta relatorio para arquivo ASCII (Excel)
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                IF USED(THIS.this_cCursorDados) AND RECCOUNT(THIS.this_cCursorDados) > 0
                    SELECT (THIS.this_cCursorDados)
                    GO TOP
                    loc_cArquivo = SYS(5) + CURDIR() + "SigReLcl_" + ;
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

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna ultima mensagem de erro
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Sem chave primaria (relatorio filtrado, sem registro
    * unico associado)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ""
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir / Atualizar - Relatorio somente leitura (consulta SigCdCli e
    * gera preview/impressao); sobrescritos so para devolver mensagem clara
    * caso alguem chame por engano.
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o de inser" + CHR(231) + ;
            CHR(227) + "o n" + CHR(227) + "o se aplica ao relat" + CHR(243) + "rio de " + ;
            "Rela" + CHR(231) + CHR(227) + "o de Clientes (somente leitura)."
        RETURN .F.
    ENDPROC

    PROCEDURE Atualizar()
        THIS.this_cMensagemErro = "Opera" + CHR(231) + CHR(227) + "o de atualiza" + CHR(231) + ;
            CHR(227) + "o n" + CHR(227) + "o se aplica ao relat" + CHR(243) + "rio de " + ;
            "Rela" + CHR(231) + CHR(227) + "o de Clientes (somente leitura)."
        RETURN .F.
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("CsCabecalho")
            USE IN CsCabecalho
        ENDIF
        IF USED("TmpCli")
            USE IN TmpCli
        ENDIF
        IF USED("cursor_4c_SigRelClPam")
            USE IN cursor_4c_SigRelClPam
        ENDIF
        IF USED("cursor_4c_SigRelClCst")
            USE IN cursor_4c_SigRelClCst
        ENDIF
        IF USED("cursor_4c_SigRelClLim")
            USE IN cursor_4c_SigRelClLim
        ENDIF
        IF USED("cursor_4c_SigRelClLimJn")
            USE IN cursor_4c_SigRelClLimJn
        ENDIF
        IF USED("cursor_4c_SigRelClChq")
            USE IN cursor_4c_SigRelClChq
        ENDIF
        IF USED("cursor_4c_SigRelClMvs")
            USE IN cursor_4c_SigRelClMvs
        ENDIF
        IF USED("cursor_4c_SigRelClFp")
            USE IN cursor_4c_SigRelClFp
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE

