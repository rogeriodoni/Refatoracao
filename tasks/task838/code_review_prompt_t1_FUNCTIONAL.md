# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (30)
- [CONTAINER-VISIVEL] TornarControlesVisiveis() NAO filtra containers ocultos: CNT_4C_CABECALHO. Estes containers tem Visible=.F. mas serao forcados a Visible=.T. pelo metodo recursivo.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarCodCli' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarCodCliValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarNomCli' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarNomCliValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarCpfCliente' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarCpfClienteValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarClass' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarClassValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarSubClass' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarSubClassValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarCodDep' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarCodDepValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDesDep' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDesDepValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarSubClassE' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarSubClassEValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarSubClassS' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarSubClassSValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDopes' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDopesValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarNumes' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarNumesValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [GRID-SQLEXEC] SQLEXEC grava direto no cursor 'cursor_4c_Gerada' que eh RecordSource de um Grid. Isso DESTROI as colunas do Grid! SOLUCAO: SQLEXEC em cursor temporario (ex: 'cursor_4c_GeradaTemp'), depois ZAP + APPEND FROM DBF() no cursor original.
- [GRID-HEADER] Header Caption 'Atendimento' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Abertura' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Cpf' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Nome' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Depto.' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Classificação' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Op' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Prio.' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Ult. Atend.' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Data, Atendente, Hora, Subclassificação, Departamento, Emp, Operação, Numero, Usuário. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [LAYOUT-POSITION] Controle 'Label3' (parent: SIGATSAC.Pagina.Lista): Left original=641 vs migrado 'lbl_4c_Label3' Left=241 (diff=400px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label2' (parent: SIGATSAC.Pagina.Lista): Left original=630 vs migrado 'lbl_4c_Label2' Left=227 (diff=403px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGATSAC.Pagina.Lista): Top original=167 vs migrado 'lbl_4c_Label15' Top=92 (diff=75px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGATSAC.Pagina.Lista): Left original=35 vs migrado 'lbl_4c_Label15' Left=378 (diff=343px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGATSAC.Pagina.Dados.Pageframe1.pagSolucoes): Top original=196 vs migrado 'lbl_4c_Label15' Top=92 (diff=104px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGATSAC.Pagina.Dados.Pageframe1.pagSolucoes): Left original=8 vs migrado 'lbl_4c_Label15' Left=378 (diff=370px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'btnCEncerra' (parent: SIGATSAC.Pagina.Dados.Pageframe1.pagSolucoes): Top original=218 vs migrado 'cmd_4c_BtnCEncerra' Top=414 (diff=196px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'btnCEncerra' (parent: SIGATSAC.Pagina.Dados.Pageframe1.pagSolucoes): Left original=869 vs migrado 'cmd_4c_BtnCEncerra' Left=355 (diff=514px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\cadastros\Formsigatsac.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (3514 linhas total):

*-- Linhas 37 a 173:
37: 
38:     *==========================================================================
39:     * Init - REGRA CRITICA: Apenas RETURN DODEFAULT()
40:     * FormBase.Init() ja chama InicializarForm() - NAO duplicar!
41:     *==========================================================================
42:     PROCEDURE Init()
43:         RETURN DODEFAULT()
44:     ENDPROC
45: 
46:     *==========================================================================
47:     * InicializarForm - Configura estrutura completa
48:     * Chamado automaticamente pelo FormBase.Init() via DODEFAULT()
49:     *==========================================================================
50:     PROTECTED PROCEDURE InicializarForm()
51:         LOCAL loc_lSucesso
52:         loc_lSucesso = .F.
53: 
54:         TRY
55:             THIS.this_oBusinessObject = CREATEOBJECT("sigatsacBO")
56: 
57:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
58:                 MostrarErro("Erro ao criar sigatsacBO" + CHR(13) + ;
59:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
60:                     "Formsigatsac.InicializarForm")
61:             ELSE
62:                 THIS.ConfigurarPageFrame()
63: 
64:                 WITH THIS.pgf_4c_Paginas.Page1.cnt_4c_Cabecalho
65:                     .lbl_4c_Sombra.Caption = THIS.Caption
66:                     .lbl_4c_Titulo.Caption = THIS.Caption
67:                 ENDWITH
68: 
69:                 THIS.pgf_4c_Paginas.Visible    = .T.
70:                 THIS.pgf_4c_Paginas.ActivePage = 1
71:                 THIS.this_cModoAtual = "LISTA"
72: 
73:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
74:                     THIS.CarregarLista()
75:                 ENDIF
76: 
77:                 loc_lSucesso = .T.
78:             ENDIF
79: 
80:         CATCH TO loException
81:             MostrarErro("Erro ao inicializar Formsigatsac:" + CHR(13) + ;
82:                 loException.Message + CHR(13) + ;
83:                 "Linha: " + TRANSFORM(loException.LineNo), ;
84:                 "Formsigatsac.InicializarForm")
85:         ENDTRY
86: 
87:         RETURN loc_lSucesso
88:     ENDPROC
89: 
90:     *==========================================================================
91:     * ConfigurarPageFrame - Cria PageFrame externo com Page1 (Lista) e Page2 (Dados)
92:     * Top=-29 para esconder abas; controles compensam +29 no Top
93:     *==========================================================================
94:     PROTECTED PROCEDURE ConfigurarPageFrame()
95:         THIS.AddObject("pgf_4c_Paginas", "PageFrame")
96: 
97:         WITH THIS.pgf_4c_Paginas
98:             .PageCount = 2
99:             .Top       = -29
100:             .Left      = 0
101:             .Width     = THIS.Width
102:             .Height    = THIS.Height + 29
103:             .Tabs      = .F.
104:             .Visible   = .T.
105: 
106:             .Page1.Caption   = "Lista"
107:             .Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
108:             .Page1.BackColor = RGB(255, 255, 255)
109: 
110:             .Page2.Caption   = "Dados"
111:             .Page2.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
112:             .Page2.BackColor = RGB(255, 255, 255)
113:         ENDWITH
114: 
115:         THIS.ConfigurarPaginaLista()
116:         THIS.ConfigurarPaginaDados()
117:     ENDPROC
118: 
119:     *==========================================================================
120:     * ConfigurarPaginaLista - Page1: cabecalho + grid (grd_4c_Lista) +
121:     * botoes CRUD (cnt_4c_Botoes/cnt_4c_Saida). Filtros e campos na Fase 5.
122:     *==========================================================================
123:     PROTECTED PROCEDURE ConfigurarPaginaLista()
124:         LOCAL loc_oPagina
125:         loc_oPagina = THIS.pgf_4c_Paginas.Page1
126: 
127:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
128: 
129:         *-- Container Cabecalho (cntSombra herdado do framework.vcx)
130:         loc_oPagina.AddObject("cnt_4c_Cabecalho", "Container")
131:         WITH loc_oPagina.cnt_4c_Cabecalho
132:             .Top         = 31
133:             .Left        = 0
134:             .Width       = THIS.Width
135:             .Height      = 80
136:             .BackColor   = RGB(100, 100, 100)
137:             .BorderWidth = 0
138:             .Visible     = .T.
139:         ENDWITH
140: 
141:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Sombra", "Label")
142:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Sombra
143:             .Caption   = THIS.Caption
144:             .Top       = 15
145:             .Left      = 10
146:             .Width     = THIS.Width - 20
147:             .Height    = 40
148:             .FontName  = "Tahoma"
149:             .FontSize  = 16
150:             .FontBold  = .T.
151:             .ForeColor = RGB(0, 0, 0)
152:             .BackStyle = 0
153:             .AutoSize  = .F.
154:             .Visible   = .T.
155:         ENDWITH
156: 
157:         loc_oPagina.cnt_4c_Cabecalho.AddObject("lbl_4c_Titulo", "Label")
158:         WITH loc_oPagina.cnt_4c_Cabecalho.lbl_4c_Titulo
159:             .Caption   = THIS.Caption
160:             .Top       = 18
161:             .Left      = 10
162:             .Width     = THIS.Width - 20
163:             .Height    = 46
164:             .FontName  = "Tahoma"
165:             .FontSize  = 16
166:             .FontBold  = .T.
167:             .ForeColor = RGB(255, 255, 255)
168:             .BackStyle = 0
169:             .AutoSize  = .F.
170:             .Visible   = .T.
171:         ENDWITH
172: 
173:         *-- Container Botoes CRUD (Grupo_op no legado: Left=540, Top=7, Width=389)

*-- Linhas 208 a 428:
208:             .AutoSize        = .F.
209:             .Visible         = .T.
210:         ENDWITH
211:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Incluir, "Click", THIS, "BtnIncluirClick")
212: 
213:         *-- Botao Visualizar (legado: Grupo_op.Consultar, Left=80)
214:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Visualizar", "CommandButton")
215:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar
216:             .Caption         = "Visualizar"
217:             .Picture         = gc_4c_CaminhoIcones + "cadastro_vizualizar_60.jpg"
218:             .PicturePosition = 13
219:             .Top             = 5
220:             .Left            = 80
221:             .Width           = 75
222:             .Height          = 75
223:             .FontName        = "Tahoma"
224:             .FontBold        = .T.
225:             .FontItalic      = .T.
226:             .FontSize        = 8
227:             .ForeColor       = RGB(90, 90, 90)
228:             .BackColor       = RGB(255, 255, 255)
229:             .Themes          = .F.
230:             .SpecialEffect   = 0
231:             .MousePointer    = 15
232:             .WordWrap        = .T.
233:             .AutoSize        = .F.
234:             .Visible         = .T.
235:         ENDWITH
236:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
237: 
238:         *-- Botao Alterar (legado: Grupo_op.Alterar, Left=155)
239:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Alterar", "CommandButton")
240:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar
241:             .Caption         = "Alterar"
242:             .Picture         = gc_4c_CaminhoIcones + "cadastro_alterar_60.jpg"
243:             .PicturePosition = 13
244:             .Top             = 5
245:             .Left            = 155
246:             .Width           = 75
247:             .Height          = 75
248:             .FontName        = "Tahoma"
249:             .FontBold        = .T.
250:             .FontItalic      = .T.
251:             .FontSize        = 8
252:             .ForeColor       = RGB(90, 90, 90)
253:             .BackColor       = RGB(255, 255, 255)
254:             .Themes          = .F.
255:             .SpecialEffect   = 0
256:             .MousePointer    = 15
257:             .WordWrap        = .T.
258:             .AutoSize        = .F.
259:             .Visible         = .T.
260:         ENDWITH
261:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Alterar, "Click", THIS, "BtnAlterarClick")
262: 
263:         *-- Botao Excluir (legado: Grupo_op.Excluir, Left=230)
264:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Excluir", "CommandButton")
265:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir
266:             .Caption         = "Excluir"
267:             .Picture         = gc_4c_CaminhoIcones + "cadastro_excluir_60.jpg"
268:             .PicturePosition = 13
269:             .Top             = 5
270:             .Left            = 230
271:             .Width           = 75
272:             .Height          = 75
273:             .FontName        = "Tahoma"
274:             .FontBold        = .T.
275:             .FontItalic      = .T.
276:             .FontSize        = 8
277:             .ForeColor       = RGB(90, 90, 90)
278:             .BackColor       = RGB(255, 255, 255)
279:             .Themes          = .F.
280:             .SpecialEffect   = 0
281:             .MousePointer    = 15
282:             .WordWrap        = .T.
283:             .AutoSize        = .F.
284:             .Visible         = .T.
285:         ENDWITH
286:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Excluir, "Click", THIS, "BtnExcluirClick")
287: 
288:         *-- Botao Buscar (legado: Grupo_op.Procurar, Left=305)
289:         loc_oPagina.cnt_4c_Botoes.AddObject("cmd_4c_Buscar", "CommandButton")
290:         WITH loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar
291:             .Caption         = "Buscar"
292:             .Picture         = gc_4c_CaminhoIcones + "cadastro_procurar_60.jpg"
293:             .PicturePosition = 13
294:             .Top             = 5
295:             .Left            = 305
296:             .Width           = 75
297:             .Height          = 75
298:             .FontName        = "Tahoma"
299:             .FontBold        = .T.
300:             .FontItalic      = .T.
301:             .FontSize        = 8
302:             .ForeColor       = RGB(90, 90, 90)
303:             .BackColor       = RGB(255, 255, 255)
304:             .Themes          = .F.
305:             .SpecialEffect   = 0
306:             .MousePointer    = 15
307:             .WordWrap        = .T.
308:             .AutoSize        = .F.
309:             .Visible         = .T.
310:         ENDWITH
311:         BINDEVENT(loc_oPagina.cnt_4c_Botoes.cmd_4c_Buscar, "Click", THIS, "BtnBuscarClick")
312: 
313:         *-- Container Saida - PADRAO CANONICO (CLAUDE.md regra #10, prevalece
314:         *-- sobre o legado: Grupo_Saida.Left=915/Width=85/Caption="Sair")
315:         loc_oPagina.AddObject("cnt_4c_Saida", "Container")
316:         WITH loc_oPagina.cnt_4c_Saida
317:             .Top         = 29
318:             .Left        = 917
319:             .Width       = 90
320:             .Height      = 85
321:             .BackStyle   = 0
322:             .BorderWidth = 0
323:             .Visible     = .T.
324:         ENDWITH
325: 
326:         *-- Botao Encerrar - PADRAO CANONICO: Caption="Encerrar", Width/Height=75
327:         loc_oPagina.cnt_4c_Saida.AddObject("cmd_4c_Encerrar", "CommandButton")
328:         WITH loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar
329:             .Caption         = "Encerrar"
330:             .Picture         = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
331:             .PicturePosition = 13
332:             .Top             = 5
333:             .Left            = 5
334:             .Width           = 75
335:             .Height          = 75
336:             .FontName        = "Tahoma"
337:             .FontBold        = .T.
338:             .FontItalic      = .T.
339:             .FontSize        = 8
340:             .ForeColor       = RGB(90, 90, 90)
341:             .BackColor       = RGB(255, 255, 255)
342:             .Themes          = .F.
343:             .SpecialEffect   = 0
344:             .MousePointer    = 15
345:             .WordWrap        = .T.
346:             .AutoSize        = .F.
347:             .Visible         = .T.
348:         ENDWITH
349:         BINDEVENT(loc_oPagina.cnt_4c_Saida.cmd_4c_Encerrar, "Click", THIS, "BtnEncerrarClick")
350: 
351:         *-- Grid de listagem de atendimentos (legado: Pagina.Lista.Grade)
352:         *-- Top=214+29=243 (compensacao PageFrame), Left=12, Width=936,
353:         *-- Height=377, FontName="Tahoma" e ForeColor=RGB(90,90,90) EXATOS
354:         *-- do dump (SIGATSAC.SCX linhas 888-896)
355:         loc_oPagina.AddObject("grd_4c_Lista", "Grid")
356:         *-- ColumnCount FORA do WITH (Problema 36: dentro do WITH nao cria
357:         *-- as colunas imediatamente)
358:         loc_oPagina.grd_4c_Lista.ColumnCount = 10
359:         WITH loc_oPagina.grd_4c_Lista
360:             .Top                = 243
361:             .Left               = 12
362:             .Width              = 936
363:             .Height             = 377
364:             .FontName           = "Tahoma"
365:             .FontSize           = 8
366:             .ForeColor          = RGB(90, 90, 90)
367:             .BackColor          = RGB(255, 255, 255)
368:             .GridLineColor      = RGB(238, 238, 238)
369:             .HighlightBackColor = RGB(255, 255, 255)
370:             .HighlightForeColor = RGB(15, 41, 104)
371:             .HighlightStyle     = 2
372:             .DeleteMark         = .F.
373:             .RecordMark         = .F.
374:             .RowHeight          = 16
375:             .ScrollBars         = 2
376:             .GridLines          = 3
377:             .Visible            = .T.
378:         ENDWITH
379: 
380:         THIS.TornarControlesVisiveis(loc_oPagina)
381:     ENDPROC
382: 
383:     *==========================================================================
384:     * CarregarLista - Carrega dados no grid da Page1 (grd_4c_Lista)
385:     * Colunas/legendas EXATAS do pColuna do Init legado (regra #35b)
386:     * OBRIGATORIO: ControlSource/Width/Headers APOS RecordSource (regras #2/#48)
387:     *==========================================================================
388:     PROCEDURE CarregarLista()
389:         LOCAL loc_lResultado, loc_oGrid
390:         loc_lResultado = .F.
391: 
392:         TRY
393:             IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
394:                 loc_lResultado = .T.
395:             ELSE
396:                 IF !THIS.this_oBusinessObject.Buscar("")
397:                     loc_lResultado = .F.
398:                 ELSE
399:                     loc_oGrid = THIS.pgf_4c_Paginas.Page1.grd_4c_Lista
400: 
401:                     *-- RecordSource FORA do WITH, ANTES do ControlSource
402:                     loc_oGrid.ColumnCount  = 10
403:                     loc_oGrid.RecordSource = "cursor_4c_Dados"
404: 
405:                     loc_oGrid.Column1.ControlSource  = "cursor_4c_Dados.Numos"
406:                     loc_oGrid.Column2.ControlSource  = "cursor_4c_Dados.DtAberts"
407:                     loc_oGrid.Column3.ControlSource  = "cursor_4c_Dados.Cpfs"
408:                     loc_oGrid.Column4.ControlSource  = "cursor_4c_Dados.Rclis"
409:                     loc_oGrid.Column5.ControlSource  = "cursor_4c_Dados.Atends"
410:                     loc_oGrid.Column6.ControlSource  = "cursor_4c_Dados.CodDeps"
411:                     loc_oGrid.Column7.ControlSource  = "cursor_4c_Dados.Class"
412:                     loc_oGrid.Column8.ControlSource  = "cursor_4c_Dados.ChkOpe"
413:                     loc_oGrid.Column9.ControlSource  = "cursor_4c_Dados.Priors"
414:                     loc_oGrid.Column10.ControlSource = "cursor_4c_Dados.UltAtends"
415: 
416:                     loc_oGrid.Column1.Width  = 63
417:                     loc_oGrid.Column2.Width  = 75
418:                     loc_oGrid.Column3.Width  = 105
419:                     loc_oGrid.Column4.Width  = 200
420:                     loc_oGrid.Column5.Width  = 80
421:                     loc_oGrid.Column6.Width  = 80
422:                     loc_oGrid.Column7.Width  = 133
423:                     loc_oGrid.Column8.Width  = 30
424:                     loc_oGrid.Column9.Width  = 45
425:                     loc_oGrid.Column10.Width = 75
426: 
427:                     *-- Headers APOS RecordSource (RecordSource reseta captions)
428:                     loc_oGrid.Column1.Header1.Caption  = "Atendimento"

*-- Linhas 457 a 599:
457:     * AlternarPagina - Alterna entre Page1 (Lista=1) e Page2 (Dados=2)
458:     * Ao voltar para Page1, recarrega a lista (regra #2)
459:     *==========================================================================
460:     PROCEDURE AlternarPagina(par_nPagina)
461:         LOCAL loc_lResultado
462:         loc_lResultado = .F.
463: 
464:         TRY
465:             IF VARTYPE(par_nPagina) != "N" OR par_nPagina < 1 OR par_nPagina > 2
466:                 MsgAviso("P" + CHR(225) + "gina inv" + CHR(225) + "lida: " + TRANSFORM(par_nPagina))
467:             ELSE
468:                 THIS.pgf_4c_Paginas.ActivePage = par_nPagina
469: 
470:                 IF par_nPagina = 1
471:                     THIS.this_cModoAtual = "LISTA"
472:                     THIS.CarregarLista()
473:                 ENDIF
474: 
475:                 loc_lResultado = .T.
476:             ENDIF
477: 
478:         CATCH TO loException
479:             MostrarErro("Erro ao alternar p" + CHR(225) + "gina:" + CHR(13) + loException.Message, ;
480:                 "Formsigatsac.AlternarPagina")
481:         ENDTRY
482: 
483:         RETURN loc_lResultado
484:     ENDPROC
485: 
486:     *==========================================================================
487:     * ConfigurarPaginaDados - Page2: container de botoes de acao + PageFrame
488:     * interno (legado: Pageframe1, com abas reais Dados/Solucoes/Operacao/
489:     * Gerada - Top=128+29=157 compensacao da faixa, Tabs=.T. pois sao abas
490:     * navegaveis pelo usuario, nao o truque de esconder do pgf_4c_Paginas
491:     * externo). Campos da aba Dados - Parte 1 (metade superior, Top<=207 no
492:     * dump legado) nesta fase; restante (Say20 em diante) na Fase 6.
493:     *==========================================================================
494:     PROTECTED PROCEDURE ConfigurarPaginaDados()
495:         LOCAL loc_oPagina, loc_oAba
496:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
497: 
498:         loc_oPagina.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
499: 
500:         *-- Container Botoes de Acao (Confirmar/Cancelar) - padrao canonico
501:         *-- framework_frmcadastro_layout.md (cnt_4c_Salva). Click na Fase 7/8.
502:         loc_oPagina.AddObject("cnt_4c_BotoesAcao", "Container")
503:         WITH loc_oPagina.cnt_4c_BotoesAcao
504:             .Top         = 33
505:             .Left        = 842
506:             .Width       = 160
507:             .Height      = 85
508:             .BackStyle   = 0
509:             .BorderWidth = 0
510:             .Visible     = .T.
511:         ENDWITH
512: 
513:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Confirmar", "CommandButton")
514:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar
515:             .Caption         = "Confirmar"
516:             .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
517:             .PicturePosition = 13
518:             .Top             = 5
519:             .Left            = 5
520:             .Width           = 75
521:             .Height          = 75
522:             .FontName        = "Tahoma"
523:             .FontBold        = .T.
524:             .FontItalic      = .T.
525:             .FontSize        = 8
526:             .ForeColor       = RGB(90, 90, 90)
527:             .BackColor       = RGB(255, 255, 255)
528:             .Themes          = .F.
529:             .SpecialEffect   = 0
530:             .MousePointer    = 15
531:             .WordWrap        = .T.
532:             .AutoSize        = .F.
533:             .Visible         = .T.
534:         ENDWITH
535:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar, "Click", THIS, "BtnSalvarClick")
536: 
537:         loc_oPagina.cnt_4c_BotoesAcao.AddObject("cmd_4c_Cancelar", "CommandButton")
538:         WITH loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar
539:             .Caption         = "Encerrar"
540:             .Picture         = gc_4c_CaminhoIcones + "cadastro_cancelar_60.jpg"
541:             .PicturePosition = 13
542:             .Top             = 5
543:             .Left            = 80
544:             .Width           = 75
545:             .Height          = 75
546:             .FontName        = "Tahoma"
547:             .FontBold        = .T.
548:             .FontItalic      = .T.
549:             .FontSize        = 8
550:             .ForeColor       = RGB(90, 90, 90)
551:             .BackColor       = RGB(255, 255, 255)
552:             .Themes          = .F.
553:             .SpecialEffect   = 0
554:             .MousePointer    = 15
555:             .WordWrap        = .T.
556:             .AutoSize        = .F.
557:             .Visible         = .T.
558:         ENDWITH
559:         BINDEVENT(loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar, "Click", THIS, "BtnCancelarClick")
560: 
561:         *-- PageFrame interno (legado: Pageframe1, dump top=128 left=8
562:         *-- width=984 height=465; +29 de compensacao da faixa do pgf_4c_Paginas)
563:         loc_oPagina.AddObject("pgf_4c_1", "PageFrame")
564:         loc_oPagina.pgf_4c_1.PageCount = 4
565:         WITH loc_oPagina.pgf_4c_1
566:             .Top     = 157
567:             .Left    = 8
568:             .Width   = 984
569:             .Height  = 465
570:             .Tabs    = .T.
571:             .Visible = .T.
572: 
573:             .Page1.Caption = "Dados"
574:             .Page2.Caption = "Solu" + CHR(231) + CHR(245) + "es"
575:             .Page3.Caption = "Opera" + CHR(231) + CHR(227) + "o"
576:             .Page4.Caption = "Gerada"
577:         ENDWITH
578: 
579:         *-- Aba 1 (pagDados do legado) - campos principais, Parte 1
580:         loc_oAba = loc_oPagina.pgf_4c_1.Page1
581: 
582:         *-- Say1 + getOS (legado: top=8/4, left=56/141)
583:         loc_oAba.AddObject("lbl_4c_Label1", "Label")
584:         WITH loc_oAba.lbl_4c_Label1
585:             .Caption   = "Atendimento :"
586:             .Top       = 8
587:             .Left      = 56
588:             .Width     = 82
589:             .Height    = 15
590:             .FontName  = "Tahoma"
591:             .FontSize  = 8
592:             .ForeColor = RGB(90, 90, 90)
593:             .BackStyle = 0
594:             .AutoSize  = .F.
595:             .Alignment = 0
596:             .Visible   = .T.
597:         ENDWITH
598: 
599:         loc_oAba.AddObject("txt_4c_OS", "TextBox")

*-- Linhas 1511 a 1532:
1511:             .Value     = ""
1512:             .Visible   = .T.
1513:         ENDWITH
1514: 
1515:         *-- Botao Cancelar Encerramento - estrutural; Click na Fase 7/8
1516:         loc_oAba.AddObject("cmd_4c_BtnCEncerra", "CommandButton")
1517:         WITH loc_oAba.cmd_4c_BtnCEncerra
1518:             .Caption       = "Cancelar Encerramento"
1519:             .Top           = 414
1520:             .Left          = 355
1521:             .Width         = 147
1522:             .Height        = 22
1523:             .FontName      = "Tahoma"
1524:             .FontSize      = 8
1525:             .ForeColor     = RGB(90, 90, 90)
1526:             .BackColor     = RGB(255, 255, 255)
1527:             .Themes        = .F.
1528:             .SpecialEffect = 0
1529:             .Visible       = .T.
1530:         ENDWITH
1531: 
1532:         *-- lbl_empresa + getemp/getdemp (empresa, legado: top=234/229 -

*-- Linhas 1580 a 1665:
1580:         *-- botoes de fluxo complexo: estrutura entra na Fase 7/8 junto
1581:         *-- com o Click de todos os demais botoes do form.
1582: 
1583:         *-- BINDEVENTs dos lookups da aba Dados (LostFocus - regra #47: o
1584:         *-- legado valida/abre o picker no Valid, que equivale a LostFocus;
1585:         *-- NUNCA KeyPress sem testar a tecla, que abriria a cada caractere)
1586:         BINDEVENT(loc_oAba.txt_4c_CodCli,   "LostFocus", THIS, "ValidarCodCli")
1587:         BINDEVENT(loc_oAba.txt_4c_NomCli,   "LostFocus", THIS, "ValidarNomCli")
1588:         BINDEVENT(loc_oAba.txt_4c_Cpf,      "LostFocus", THIS, "ValidarCpfCliente")
1589:         BINDEVENT(loc_oAba.txt_4c_Class,    "LostFocus", THIS, "ValidarClass")
1590:         BINDEVENT(loc_oAba.txt_4c_SubClass, "LostFocus", THIS, "ValidarSubClass")
1591:         BINDEVENT(loc_oAba.txt_4c_Publ,     "LostFocus", THIS, "ValidarPubl")
1592:         BINDEVENT(loc_oAba.txt_4c_DPubl,    "LostFocus", THIS, "ValidarDPubl")
1593:         BINDEVENT(loc_oAba.txt_4c__Motivos, "LostFocus", THIS, "ValidarMotivos")
1594:         BINDEVENT(loc_oAba.txt_4c_CodDep,   "LostFocus", THIS, "ValidarCodDep")
1595:         BINDEVENT(loc_oAba.txt_4c_DesDep,   "LostFocus", THIS, "ValidarDesDep")
1596:         BINDEVENT(loc_oAba.txt_4c_DepEnv,   "LostFocus", THIS, "ValidarDepEnv")
1597:         BINDEVENT(loc_oAba.txt_4c_DDepEnv,  "LostFocus", THIS, "ValidarDDepEnv")
1598:         BINDEVENT(loc_oAba.txt_4c_RespEnv,  "LostFocus", THIS, "ValidarRespEnv")
1599:         BINDEVENT(loc_oAba.txt_4c_DRespEnv, "LostFocus", THIS, "ValidarDRespEnv")
1600:         BINDEVENT(loc_oAba.txt_4c_CodVen,   "LostFocus", THIS, "ValidarCodVen")
1601:         BINDEVENT(loc_oAba.txt_4c_NomVen,   "LostFocus", THIS, "ValidarNomVen")
1602:         BINDEVENT(loc_oAba.txt_4c_CodGer,   "LostFocus", THIS, "ValidarCodGer")
1603:         BINDEVENT(loc_oAba.txt_4c_NomGer,   "LostFocus", THIS, "ValidarNomGer")
1604:         BINDEVENT(loc_oAba.txt_4c_CodProd,  "LostFocus", THIS, "ValidarCodProd")
1605:         BINDEVENT(loc_oAba.txt_4c_DesProd,  "LostFocus", THIS, "ValidarDesProd")
1606:         BINDEVENT(loc_oAba.txt_4c_CodCol,   "LostFocus", THIS, "ValidarCodCol")
1607:         BINDEVENT(loc_oAba.txt_4c_DesCol,   "LostFocus", THIS, "ValidarDesCol")
1608:         BINDEVENT(loc_oAba.txt_4c_Emp,      "LostFocus", THIS, "ValidarEmp")
1609:         BINDEVENT(loc_oAba.txt_4c_Demp,     "LostFocus", THIS, "ValidarDemp")
1610: 
1611:         THIS.ConfigurarPgPageOper()
1612:         THIS.ConfigurarPgPgGerada()
1613: 
1614:         THIS.TornarControlesVisiveis(loc_oPagina)
1615:     ENDPROC
1616: 
1617:     *==========================================================================
1618:     * ConfigurarPgPageOper - Aba 3 (PageOper do legado) - Motivo da Abertura/
1619:     * Parecer Final (GetSubClassE/GetSubClassS, SigCdSCl filtrado por
1620:     * Classe+nChkAbes/nChkPars), Operacao (GetDopes, SigCdSOp filtrado por
1621:     * Departamento), Codigo da transacao (GetNumes, SigMvCab+SigMvNfi) e os
1622:     * tres campos so-leitura Serie/Nota/Data (legado: When=.F. fixo, nunca
1623:     * digitados - preenchidos pelo lookup de GetNumes).
1624:     *==========================================================================
1625:     PROTECTED PROCEDURE ConfigurarPgPageOper()
1626:         LOCAL loc_oPagina, loc_oAba
1627:         loc_oPagina = THIS.pgf_4c_Paginas.Page2
1628:         loc_oAba    = loc_oPagina.pgf_4c_1.Page3
1629: 
1630:         *-- Say16 + GetSubClassE (motivo da abertura, legado: top=100/97)
1631:         loc_oAba.AddObject("lbl_4c_Label16", "Label")
1632:         WITH loc_oAba.lbl_4c_Label16
1633:             .Caption   = "Motivo da Abertura :"
1634:             .Top       = 100
1635:             .Left      = 181
1636:             .Width     = 135
1637:             .Height    = 15
1638:             .FontName  = "Tahoma"
1639:             .FontSize  = 8
1640:             .ForeColor = RGB(90, 90, 90)
1641:             .BackStyle = 0
1642:             .AutoSize  = .F.
1643:             .Alignment = 0
1644:             .Visible   = .T.
1645:         ENDWITH
1646: 
1647:         loc_oAba.AddObject("txt_4c_SubClassE", "TextBox")
1648:         WITH loc_oAba.txt_4c_SubClassE
1649:             .Top       = 97
1650:             .Left      = 288
1651:             .Width     = 271
1652:             .Height    = 23
1653:             .FontName  = "Tahoma"
1654:             .FontSize  = 8
1655:             .ForeColor = RGB(0, 0, 0)
1656:             .BackColor = RGB(255, 255, 255)
1657:             .Value     = ""
1658:             .Visible   = .T.
1659:         ENDWITH
1660: 
1661:         *-- Say1 + GetSubClassS (parecer final, legado: top=126/123)
1662:         loc_oAba.AddObject("lbl_4c_Label1", "Label")
1663:         WITH loc_oAba.lbl_4c_Label1
1664:             .Caption   = "Parecer Final :"
1665:             .Top       = 126

*-- Linhas 1850 a 1912:
1850:             .Visible   = .T.
1851:         ENDWITH
1852: 
1853:         *-- BINDEVENTs dos lookups da aba Operacao (LostFocus - regra #47:
1854:         *-- equivalente ao Valid do legado; NUNCA KeyPress sem testar tecla)
1855:         BINDEVENT(loc_oAba.txt_4c_SubClassE, "LostFocus", THIS, "ValidarSubClassE")
1856:         BINDEVENT(loc_oAba.txt_4c_SubClassS, "LostFocus", THIS, "ValidarSubClassS")
1857:         BINDEVENT(loc_oAba.txt_4c_Dopes,     "LostFocus", THIS, "ValidarDopes")
1858:         BINDEVENT(loc_oAba.txt_4c_Numes,     "LostFocus", THIS, "ValidarNumes")
1859:     ENDPROC
1860: 
1861:     *==========================================================================
1862:     * ConfigurarPgPgGerada - Aba 4 (PgGerada do legado) - grade somente-
1863:     * leitura (legado: Grid1, top=8/left=193/width=491/height=419) com as
1864:     * movimentacoes geradas pelo atendimento, e o CommandGroup de 1 botao
1865:     * (cmdSubnivel/btnSubNivel, top=172/left=683/width=85/height=85) que
1866:     * abre o Acompanhamento Operacional (SigMvMvt) para a linha
1867:     * selecionada. ControlSource/Width/Header das colunas ficam para
1868:     * CarregarGradeGerada() - a cursor_4c_Gerada ainda nao existe aqui
1869:     * (regra #41: Column.ControlSource de cursor inexistente derruba o
1870:     * Init). CmdSubnivel nasce oculto - legado so mostra com Eof()=.F.
1871:     *==========================================================================
1872:     PROTECTED PROCEDURE ConfigurarPgPgGerada()
1873:         LOCAL loc_oAba
1874:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page4
1875: 
1876:         *-- Grid1 (legado: ColumnCount=5, ReadOnly=.T., RowHeight=16,
1877:         *-- ScrollBars=2, DeleteMark=.F., GridLineColor=238,238,238)
1878:         loc_oAba.AddObject("grd_4c_Dados", "Grid")
1879:         *-- ColumnCount FORA do WITH (Problema 36)
1880:         loc_oAba.grd_4c_Dados.ColumnCount = 5
1881:         WITH loc_oAba.grd_4c_Dados
1882:             .Top           = 8
1883:             .Left          = 193
1884:             .Width         = 491
1885:             .Height        = 419
1886:             .FontName      = "Tahoma"
1887:             .FontSize      = 8
1888:             .ReadOnly      = .T.
1889:             .DeleteMark    = .F.
1890:             .RowHeight     = 16
1891:             .ScrollBars    = 2
1892:             .GridLineColor = RGB(238, 238, 238)
1893:             .Visible       = .T.
1894:             .RecordMark   = .F.
1895:         ENDWITH
1896: 
1897:         *-- CommandGroup Subniveis (legado: AutoSize=.T. - no-op em
1898:         *-- CommandGroup, regra #31 - a geometria do botao INTERNO eh quem
1899:         *-- importa; BorderColor/SpecialEffect do grupo sao do dump)
1900:         loc_oAba.AddObject("obj_4c_CmdSubnivel", "CommandGroup")
1901:         WITH loc_oAba.obj_4c_CmdSubnivel
1902:             .ButtonCount   = 1
1903:             .Top           = 172
1904:             .Left          = 683
1905:             .Width         = 85
1906:             .Height        = 85
1907:             .BackStyle     = 0
1908:             .BorderStyle   = 0
1909:             .SpecialEffect = 1
1910:             .BorderColor   = RGB(136, 189, 188)
1911:             .Visible       = .F.
1912:         ENDWITH

*-- Linhas 1929 a 3160:
1929:             .Themes          = .F.
1930:             .Visible         = .T.
1931:         ENDWITH
1932:         BINDEVENT(loc_oAba.obj_4c_CmdSubnivel, "Click", THIS, "BtnSubnivelClick")
1933:     ENDPROC
1934: 
1935:     *==========================================================================
1936:     * CarregarGradeGerada - Popula a grade da aba Gerada (legado:
1937:     * PgGerada.Activate) com SigCdSLg LEFT JOIN SigMvCab filtrado pelo
1938:     * numero do atendimento (txt_4c_OS). obj_4c_CmdSubnivel so aparece
1939:     * com linhas (legado: Eof() -> CmdSubnivel.Visible = .F.).
1940:     * OBRIGATORIO: ControlSource/Width/Headers APOS RecordSource
1941:     * (regras #2/#48 - RecordSource reseta cabecalhos e larguras).
1942:     *==========================================================================
1943:     PROTECTED PROCEDURE CarregarGradeGerada()
1944:         LOCAL loc_oAbaDados, loc_oAbaGerada, loc_oGrid, loc_nNumos, loc_cSQL, loc_nResultado
1945: 
1946:         TRY
1947:             loc_oAbaDados  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
1948:             loc_oAbaGerada = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page4
1949:             loc_oGrid      = loc_oAbaGerada.grd_4c_Dados
1950:             loc_nNumos     = loc_oAbaDados.txt_4c_OS.Value
1951: 
1952:             IF USED("cursor_4c_Gerada")
1953:                 USE IN cursor_4c_Gerada
1954:             ENDIF
1955: 
1956:             loc_oGrid.RecordSource = ""
1957: 
1958:             IF VARTYPE(loc_nNumos) = "N" AND loc_nNumos > 0
1959:                 loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, b.Datas, b.Usuars" + ;
1960:                     " FROM SigCdSLg a" + ;
1961:                     " LEFT JOIN SigMvCab b ON a.Emps = b.Emps AND a.Dopes = b.Dopes AND a.Numes = b.Numes" + ;
1962:                     " WHERE a.NumOs = " + FormatarNumeroSQL(loc_nNumos, 0)
1963:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Gerada")
1964:             ELSE
1965:                 loc_nResultado = -1
1966:             ENDIF
1967: 
1968:             IF loc_nResultado >= 0 AND USED("cursor_4c_Gerada") AND RECCOUNT("cursor_4c_Gerada") > 0
1969:                 loc_oGrid.ColumnCount  = 5
1970:                 loc_oGrid.RecordSource = "cursor_4c_Gerada"
1971: 
1972:                 loc_oGrid.Column1.ControlSource = "cursor_4c_Gerada.Emps"
1973:                 loc_oGrid.Column2.ControlSource = "cursor_4c_Gerada.Dopes"
1974:                 loc_oGrid.Column3.ControlSource = "cursor_4c_Gerada.Numes"
1975:                 loc_oGrid.Column4.ControlSource = "cursor_4c_Gerada.Datas"
1976:                 loc_oGrid.Column5.ControlSource = "cursor_4c_Gerada.Usuars"
1977: 
1978:                 loc_oGrid.Column1.Width = 31
1979:                 loc_oGrid.Column2.Width = 150
1980:                 loc_oGrid.Column3.Width = 52
1981:                 loc_oGrid.Column4.Width = 140
1982:                 loc_oGrid.Column5.Width = 80
1983: 
1984:                 loc_oGrid.Column1.Header1.Caption = "Emp"
1985:                 loc_oGrid.Column2.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
1986:                 loc_oGrid.Column3.Header1.Caption = "Numero"
1987:                 loc_oGrid.Column4.Header1.Caption = "Data"
1988:                 loc_oGrid.Column5.Header1.Caption = "Usu" + CHR(225) + "rio"
1989: 
1990:                 GO TOP IN cursor_4c_Gerada
1991:                 loc_oGrid.Refresh()
1992: 
1993:                 loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .T.
1994:             ELSE
1995:                 loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .F.
1996:             ENDIF
1997: 
1998:         CATCH TO loException
1999:             MostrarErro("Erro ao carregar grade de movimenta" + CHR(231) + CHR(245) + "es geradas:" + CHR(13) + ;
2000:                 loException.Message, "Formsigatsac.CarregarGradeGerada")
2001:             IF VARTYPE(loc_oAbaGerada) = "O"
2002:                 loc_oAbaGerada.obj_4c_CmdSubnivel.Visible = .F.
2003:             ENDIF
2004:         ENDTRY
2005:     ENDPROC
2006: 
2007:     *==========================================================================
2008:     * ExecutarLookupSimples - helper generico para lookup de par codigo/
2009:     * descricao contra UMA tabela (FormBuscaAuxiliar Modo 1 - regra #37: o
2010:     * Init ja tenta o match exato; so mostra o picker se nao achou).
2011:     * par_oTxtBusca   - TextBox cujo Value e o criterio de busca
2012:     * par_cCampoBusca - Nome da coluna correspondente a par_oTxtBusca
2013:     * par_cCampoCod/par_cCampoDesc - Colunas a reler do cursor apos selecao
2014:     * par_oTxtCod/par_oTxtDesc - TextBoxes a preencher (par_oTxtDesc pode
2015:     * ser .NULL. quando so existe campo de codigo na tela, ex. Motivos)
2016:     *==========================================================================
2017:     PROTECTED PROCEDURE ExecutarLookupSimples(par_oTxtBusca, par_cTabela, ;
2018:             par_cCampoBusca, par_cCampoCod, par_cCampoDesc, par_cTitulo, ;
2019:             par_oTxtCod, par_oTxtDesc)
2020:         LOCAL loc_cValor, loc_cCursor, loc_oBusca
2021:         loc_cValor = ALLTRIM(par_oTxtBusca.Value)
2022: 
2023:         IF !EMPTY(loc_cValor)
2024:             loc_cCursor = "cursor_4c_BuscaAux"
2025: 
2026:             IF USED(loc_cCursor)
2027:                 USE IN (loc_cCursor)
2028:             ENDIF
2029: 
2030:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
2031:                 par_cTabela, loc_cCursor, par_cCampoBusca, loc_cValor, par_cTitulo)
2032: 
2033:             IF VARTYPE(loc_oBusca) = "O"
2034:                 IF !loc_oBusca.this_lAchouRegistro
2035:                     loc_oBusca.mAddColuna(par_cCampoCod, "", "C" + CHR(243) + "digo")
2036:                     IF VARTYPE(par_oTxtDesc) = "O"
2037:                         loc_oBusca.mAddColuna(par_cCampoDesc, "", "Descri" + CHR(231) + CHR(227) + "o")
2038:                     ENDIF
2039:                     loc_oBusca.Show()
2040:                 ENDIF
2041: 
2042:                 IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
2043:                     SELECT (loc_cCursor)
2044:                     IF VARTYPE(par_oTxtCod) = "O"
2045:                         par_oTxtCod.Value = ALLTRIM(EVALUATE(par_cCampoCod))
2046:                     ENDIF
2047:                     IF VARTYPE(par_oTxtDesc) = "O"
2048:                         par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCampoDesc))
2049:                     ENDIF
2050:                 ENDIF
2051: 
2052:                 loc_oBusca.Release()
2053:             ENDIF
2054: 
2055:             IF USED(loc_cCursor)
2056:                 USE IN (loc_cCursor)
2057:             ENDIF
2058:         ENDIF
2059:     ENDPROC
2060: 
2061:     *==========================================================================
2062:     * AbrirBuscaCliente - lookup de cliente (SigCdCli) por Codigo/Nome/CPF.
2063:     * Replica getCodCli/getNomCli/GetCpf.Valid (regra #49: fwbuscaext +
2064:     * fAcessoContas no legado); como o FormBuscaAuxiliar faz SELECT *, o
2065:     * cursor ja traz ddd/telefones/cpf do cliente encontrado.
2066:     *==========================================================================
2067:     PROTECTED PROCEDURE AbrirBuscaCliente(par_oTxtBusca, par_cCampoBusca)
2068:         LOCAL loc_oAba, loc_cValor, loc_cCursor, loc_oBusca
2069:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2070:         loc_cValor = ALLTRIM(par_oTxtBusca.Value)
2071: 
2072:         IF !EMPTY(loc_cValor)
2073:             loc_cCursor = "cursor_4c_BuscaCliente"
2074: 
2075:             IF USED(loc_cCursor)
2076:                 USE IN (loc_cCursor)
2077:             ENDIF
2078: 
2079:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
2080:                 "SigCdCli", loc_cCursor, par_cCampoBusca, loc_cValor, ;
2081:                 "Sele" + CHR(231) + CHR(227) + "o de Cliente")
2082: 
2083:             IF VARTYPE(loc_oBusca) = "O"
2084:                 IF !loc_oBusca.this_lAchouRegistro
2085:                     loc_oBusca.mAddColuna("Iclis", "", "C" + CHR(243) + "digo")
2086:                     loc_oBusca.mAddColuna("Rclis", "", "Nome")
2087:                     loc_oBusca.Show()
2088:                 ENDIF
2089: 
2090:                 IF loc_oBusca.this_lSelecionou AND USED(loc_cCursor)
2091:                     SELECT (loc_cCursor)
2092:                     loc_oAba.txt_4c_CodCli.Value = ALLTRIM(TratarNulo(Iclis, ""))
2093:                     loc_oAba.txt_4c_NomCli.Value = ALLTRIM(TratarNulo(Rclis, ""))
2094:                     loc_oAba.txt_4c_Cpf.Value    = ALLTRIM(TratarNulo(Cpfs,  ""))
2095:                     loc_oAba.txt_4c_Ddd.Value    = ALLTRIM(TratarNulo(Ddds,  ""))
2096:                     loc_oAba.txt_4c_Tel1.Value   = ALLTRIM(TratarNulo(Tel1s, ""))
2097:                     loc_oAba.txt_4c_Tel2.Value   = ALLTRIM(TratarNulo(Tel2s, ""))
2098:                 ENDIF
2099: 
2100:                 loc_oBusca.Release()
2101:             ENDIF
2102: 
2103:             IF USED(loc_cCursor)
2104:                 USE IN (loc_cCursor)
2105:             ENDIF
2106:         ENDIF
2107:     ENDPROC
2108: 
2109:     *==========================================================================
2110:     * AbrirLookupClasse - Select Distinct Codigos,Descs,Prazos From SigCdSCl
2111:     * (getClass.Valid). Preenche Class e Prazos (regra #39: transcrever a
2112:     * query do legado literalmente).
2113:     *==========================================================================
2114:     PROTECTED PROCEDURE AbrirLookupClasse()
2115:         LOCAL loc_oAba, loc_cSQL, loc_nResultado, loc_oBusca
2116:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2117: 
2118:         IF USED("cursor_4c_BuscaClasse")
2119:             USE IN cursor_4c_BuscaClasse
2120:         ENDIF
2121: 
2122:         loc_cSQL = "SELECT DISTINCT Codigos, Descs, Prazos FROM SigCdSCl ORDER BY Codigos"
2123:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaClasse")
2124: 
2125:         IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaClasse") OR RECCOUNT("cursor_4c_BuscaClasse") = 0
2126:             MsgAviso("Nenhuma classifica" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel.")
2127:             IF USED("cursor_4c_BuscaClasse")
2128:                 USE IN cursor_4c_BuscaClasse
2129:             ENDIF
2130:         ELSE
2131:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2132:             IF VARTYPE(loc_oBusca) = "O"
2133:                 loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaClasse"
2134:                 loc_oBusca.this_cTitulo        = "Classifica" + CHR(231) + CHR(227) + "o"
2135:                 loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
2136:                 loc_oBusca.mAddColuna("Descs",   "", "Descri" + CHR(231) + CHR(227) + "o")
2137:                 loc_oBusca.Show()
2138: 
2139:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaClasse")
2140:                     SELECT cursor_4c_BuscaClasse
2141:                     loc_oAba.txt_4c_Class.Value  = ALLTRIM(cursor_4c_BuscaClasse.Codigos)
2142:                     loc_oAba.txt_4c_Prazos.Value = TratarNulo(cursor_4c_BuscaClasse.Prazos, 0)
2143:                 ENDIF
2144: 
2145:                 loc_oBusca.Release()
2146:             ENDIF
2147: 
2148:             IF USED("cursor_4c_BuscaClasse")
2149:                 USE IN cursor_4c_BuscaClasse
2150:             ENDIF
2151:         ENDIF
2152:     ENDPROC
2153: 
2154:     *==========================================================================
2155:     * AbrirLookupSubClasse - Select cSubClas,Texto From SigCdSCl Where
2156:     * Codigos=<classe> And nChkFols=1 (GetSubClass.Valid). Exige classe
2157:     * preenchida (mesma dependencia do legado).
2158:     *==========================================================================
2159:     PROTECTED PROCEDURE AbrirLookupSubClasse()
2160:         LOCAL loc_oAba, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
2161:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2162:         loc_cClasse = ALLTRIM(loc_oAba.txt_4c_Class.Value)
2163: 
2164:         IF EMPTY(loc_cClasse)
2165:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar a Subclassifica" + CHR(231) + CHR(227) + "o.")
2166:         ELSE
2167:             IF USED("cursor_4c_BuscaSubClasse")
2168:                 USE IN cursor_4c_BuscaSubClasse
2169:             ENDIF
2170: 
2171:             loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
2172:                 " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
2173:                 " AND nChkFols = 1 ORDER BY cSubClas"
2174:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasse")
2175: 
2176:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasse") OR RECCOUNT("cursor_4c_BuscaSubClasse") = 0
2177:                 MsgAviso("Nenhuma subclassifica" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2178:                 IF USED("cursor_4c_BuscaSubClasse")
2179:                     USE IN cursor_4c_BuscaSubClasse
2180:                 ENDIF
2181:             ELSE
2182:                 IF RECCOUNT("cursor_4c_BuscaSubClasse") = 1
2183:                     SELECT cursor_4c_BuscaSubClasse
2184:                     loc_oAba.txt_4c_SubClass.Value = ALLTRIM(cursor_4c_BuscaSubClasse.cSubClas)
2185:                     USE IN cursor_4c_BuscaSubClasse
2186:                 ELSE
2187:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2188:                     IF VARTYPE(loc_oBusca) = "O"
2189:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasse"
2190:                         loc_oBusca.this_cTitulo        = "Subclassifica" + CHR(231) + CHR(227) + "o"
2191:                         loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
2192:                         loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
2193:                         loc_oBusca.Show()
2194: 
2195:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasse")
2196:                             SELECT cursor_4c_BuscaSubClasse
2197:                             loc_oAba.txt_4c_SubClass.Value = ALLTRIM(cursor_4c_BuscaSubClasse.cSubClas)
2198:                         ENDIF
2199: 
2200:                         loc_oBusca.Release()
2201:                     ENDIF
2202: 
2203:                     IF USED("cursor_4c_BuscaSubClasse")
2204:                         USE IN cursor_4c_BuscaSubClasse
2205:                     ENDIF
2206:                 ENDIF
2207:             ENDIF
2208:         ENDIF
2209:     ENDPROC
2210: 
2211:     *==========================================================================
2212:     * AbrirLookupDepartamento - Select a.CodDep, b.Descricaos From SigCdSDp a
2213:     * Inner Join SigCdDpt b On a.CodDep=b.Codigos Where a.Codigos=<classe>
2214:     * And a.cSubClas=<subclasse> (GetCodDep/GetDesDep.Valid). Exige classe
2215:     * e subclasse preenchidas.
2216:     *==========================================================================
2217:     PROTECTED PROCEDURE AbrirLookupDepartamento()
2218:         LOCAL loc_oAba, loc_cClasse, loc_cSubClasse, loc_cSQL, loc_nResultado, loc_oBusca
2219:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2220:         loc_cClasse    = ALLTRIM(loc_oAba.txt_4c_Class.Value)
2221:         loc_cSubClasse = ALLTRIM(loc_oAba.txt_4c_SubClass.Value)
2222: 
2223:         IF EMPTY(loc_cClasse) OR EMPTY(loc_cSubClasse)
2224:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o e a Subclassifica" + CHR(231) + CHR(227) + "o antes de selecionar o Departamento.")
2225:         ELSE
2226:             IF USED("cursor_4c_BuscaDep")
2227:                 USE IN cursor_4c_BuscaDep
2228:             ENDIF
2229: 
2230:             loc_cSQL = "SELECT a.CodDep, b.Descricaos FROM SigCdSDp a" + ;
2231:                 " INNER JOIN SigCdDpt b ON a.CodDep = b.Codigos" + ;
2232:                 " WHERE a.Codigos = " + EscaparSQL(loc_cClasse) + ;
2233:                 " AND a.cSubClas = " + EscaparSQL(loc_cSubClasse)
2234:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaDep")
2235: 
2236:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaDep") OR RECCOUNT("cursor_4c_BuscaDep") = 0
2237:                 MsgAviso("Nenhum departamento dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2238:                 IF USED("cursor_4c_BuscaDep")
2239:                     USE IN cursor_4c_BuscaDep
2240:                 ENDIF
2241:             ELSE
2242:                 IF RECCOUNT("cursor_4c_BuscaDep") = 1
2243:                     SELECT cursor_4c_BuscaDep
2244:                     loc_oAba.txt_4c_CodDep.Value = ALLTRIM(cursor_4c_BuscaDep.CodDep)
2245:                     loc_oAba.txt_4c_DesDep.Value = ALLTRIM(cursor_4c_BuscaDep.Descricaos)
2246:                     USE IN cursor_4c_BuscaDep
2247:                 ELSE
2248:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2249:                     IF VARTYPE(loc_oBusca) = "O"
2250:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaDep"
2251:                         loc_oBusca.this_cTitulo        = "Departamento"
2252:                         loc_oBusca.mAddColuna("CodDep",     "", "C" + CHR(243) + "digo")
2253:                         loc_oBusca.mAddColuna("Descricaos", "", "Descri" + CHR(231) + CHR(227) + "o")
2254:                         loc_oBusca.Show()
2255: 
2256:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDep")
2257:                             SELECT cursor_4c_BuscaDep
2258:                             loc_oAba.txt_4c_CodDep.Value = ALLTRIM(cursor_4c_BuscaDep.CodDep)
2259:                             loc_oAba.txt_4c_DesDep.Value = ALLTRIM(cursor_4c_BuscaDep.Descricaos)
2260:                         ENDIF
2261: 
2262:                         loc_oBusca.Release()
2263:                     ENDIF
2264: 
2265:                     IF USED("cursor_4c_BuscaDep")
2266:                         USE IN cursor_4c_BuscaDep
2267:                     ENDIF
2268:                 ENDIF
2269:             ENDIF
2270:         ENDIF
2271:     ENDPROC
2272: 
2273:     *==========================================================================
2274:     * AbrirLookupSubClasseEntrada - Select cSubClas,Texto From SigCdSCl Where
2275:     * Codigos=<classe> And nChkAbes=1 (GetSubClassE.Valid - "Motivo da
2276:     * Abertura"). Exige classe preenchida (mesma dependencia do legado).
2277:     *==========================================================================
2278:     PROTECTED PROCEDURE AbrirLookupSubClasseEntrada()
2279:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
2280:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2281:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2282:         loc_cClasse   = ALLTRIM(loc_oAbaDados.txt_4c_Class.Value)
2283: 
2284:         IF EMPTY(loc_cClasse)
2285:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar o Motivo da Abertura.")
2286:         ELSE
2287:             IF USED("cursor_4c_BuscaSubClasseE")
2288:                 USE IN cursor_4c_BuscaSubClasseE
2289:             ENDIF
2290: 
2291:             loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
2292:                 " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
2293:                 " AND nChkAbes = 1 ORDER BY cSubClas"
2294:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasseE")
2295: 
2296:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasseE") OR RECCOUNT("cursor_4c_BuscaSubClasseE") = 0
2297:                 MsgAviso("Nenhum motivo de abertura dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2298:                 IF USED("cursor_4c_BuscaSubClasseE")
2299:                     USE IN cursor_4c_BuscaSubClasseE
2300:                 ENDIF
2301:             ELSE
2302:                 IF RECCOUNT("cursor_4c_BuscaSubClasseE") = 1
2303:                     SELECT cursor_4c_BuscaSubClasseE
2304:                     loc_oAbaOper.txt_4c_SubClassE.Value = ALLTRIM(cursor_4c_BuscaSubClasseE.cSubClas)
2305:                     USE IN cursor_4c_BuscaSubClasseE
2306:                 ELSE
2307:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2308:                     IF VARTYPE(loc_oBusca) = "O"
2309:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasseE"
2310:                         loc_oBusca.this_cTitulo        = "Motivo da Abertura"
2311:                         loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
2312:                         loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
2313:                         loc_oBusca.Show()
2314: 
2315:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasseE")
2316:                             SELECT cursor_4c_BuscaSubClasseE
2317:                             loc_oAbaOper.txt_4c_SubClassE.Value = ALLTRIM(cursor_4c_BuscaSubClasseE.cSubClas)
2318:                         ENDIF
2319: 
2320:                         loc_oBusca.Release()
2321:                     ENDIF
2322: 
2323:                     IF USED("cursor_4c_BuscaSubClasseE")
2324:                         USE IN cursor_4c_BuscaSubClasseE
2325:                     ENDIF
2326:                 ENDIF
2327:             ENDIF
2328:         ENDIF
2329:     ENDPROC
2330: 
2331:     *==========================================================================
2332:     * AbrirLookupSubClasseSaida - Select cSubClas,Texto From SigCdSCl Where
2333:     * Codigos=<classe> And nChkPars=1 (GetSubClassS.Valid - "Parecer Final").
2334:     * Exige classe preenchida (mesma dependencia do legado).
2335:     *==========================================================================
2336:     PROTECTED PROCEDURE AbrirLookupSubClasseSaida()
2337:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cClasse, loc_cSQL, loc_nResultado, loc_oBusca
2338:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2339:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2340:         loc_cClasse   = ALLTRIM(loc_oAbaDados.txt_4c_Class.Value)
2341: 
2342:         IF EMPTY(loc_cClasse)
2343:             MsgAviso("Informe a Classifica" + CHR(231) + CHR(227) + "o antes de selecionar o Parecer Final.")
2344:         ELSE
2345:             IF USED("cursor_4c_BuscaSubClasseS")
2346:                 USE IN cursor_4c_BuscaSubClasseS
2347:             ENDIF
2348: 
2349:             loc_cSQL = "SELECT cSubClas, Texto FROM SigCdSCl" + ;
2350:                 " WHERE Codigos = " + EscaparSQL(loc_cClasse) + ;
2351:                 " AND nChkPars = 1 ORDER BY cSubClas"
2352:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSubClasseS")
2353: 
2354:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaSubClasseS") OR RECCOUNT("cursor_4c_BuscaSubClasseS") = 0
2355:                 MsgAviso("Nenhum parecer final dispon" + CHR(237) + "vel para esta classifica" + CHR(231) + CHR(227) + "o.")
2356:                 IF USED("cursor_4c_BuscaSubClasseS")
2357:                     USE IN cursor_4c_BuscaSubClasseS
2358:                 ENDIF
2359:             ELSE
2360:                 IF RECCOUNT("cursor_4c_BuscaSubClasseS") = 1
2361:                     SELECT cursor_4c_BuscaSubClasseS
2362:                     loc_oAbaOper.txt_4c_SubClassS.Value = ALLTRIM(cursor_4c_BuscaSubClasseS.cSubClas)
2363:                     USE IN cursor_4c_BuscaSubClasseS
2364:                 ELSE
2365:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2366:                     IF VARTYPE(loc_oBusca) = "O"
2367:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaSubClasseS"
2368:                         loc_oBusca.this_cTitulo        = "Parecer Final"
2369:                         loc_oBusca.mAddColuna("cSubClas", "", "C" + CHR(243) + "digo")
2370:                         loc_oBusca.mAddColuna("Texto",    "", "Descri" + CHR(231) + CHR(227) + "o")
2371:                         loc_oBusca.Show()
2372: 
2373:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaSubClasseS")
2374:                             SELECT cursor_4c_BuscaSubClasseS
2375:                             loc_oAbaOper.txt_4c_SubClassS.Value = ALLTRIM(cursor_4c_BuscaSubClasseS.cSubClas)
2376:                         ENDIF
2377: 
2378:                         loc_oBusca.Release()
2379:                     ENDIF
2380: 
2381:                     IF USED("cursor_4c_BuscaSubClasseS")
2382:                         USE IN cursor_4c_BuscaSubClasseS
2383:                     ENDIF
2384:                 ENDIF
2385:             ENDIF
2386:         ENDIF
2387:     ENDPROC
2388: 
2389:     *==========================================================================
2390:     * AbrirLookupOperacao - Select Dopes From SigCdSOp Where Codigos=<coddep>
2391:     * (GetDopes.Valid). Exige departamento preenchido (mesma dependencia do
2392:     * legado - "Departamento invalido!!!").
2393:     *==========================================================================
2394:     PROTECTED PROCEDURE AbrirLookupOperacao()
2395:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cCodDep, loc_cSQL, loc_nResultado, loc_oBusca
2396:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2397:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2398:         loc_cCodDep   = ALLTRIM(loc_oAbaDados.txt_4c_CodDep.Value)
2399: 
2400:         IF EMPTY(loc_cCodDep)
2401:             MsgAviso("Departamento inv" + CHR(225) + "lido !!!")
2402:         ELSE
2403:             IF USED("cursor_4c_BuscaOperacao")
2404:                 USE IN cursor_4c_BuscaOperacao
2405:             ENDIF
2406: 
2407:             loc_cSQL = "SELECT Dopes FROM SigCdSOp" + ;
2408:                 " WHERE Codigos = " + EscaparSQL(loc_cCodDep) + ;
2409:                 " ORDER BY Dopes"
2410:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaOperacao")
2411: 
2412:             IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaOperacao") OR RECCOUNT("cursor_4c_BuscaOperacao") = 0
2413:                 MsgAviso("Nenhuma opera" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel para este departamento.")
2414:                 IF USED("cursor_4c_BuscaOperacao")
2415:                     USE IN cursor_4c_BuscaOperacao
2416:                 ENDIF
2417:             ELSE
2418:                 IF RECCOUNT("cursor_4c_BuscaOperacao") = 1
2419:                     SELECT cursor_4c_BuscaOperacao
2420:                     loc_oAbaOper.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
2421:                     USE IN cursor_4c_BuscaOperacao
2422:                 ELSE
2423:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2424:                     IF VARTYPE(loc_oBusca) = "O"
2425:                         loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaOperacao"
2426:                         loc_oBusca.this_cTitulo        = "Opera" + CHR(231) + CHR(227) + "o"
2427:                         loc_oBusca.mAddColuna("Dopes", "", "C" + CHR(243) + "digo")
2428:                         loc_oBusca.Show()
2429: 
2430:                         IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaOperacao")
2431:                             SELECT cursor_4c_BuscaOperacao
2432:                             loc_oAbaOper.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaOperacao.Dopes)
2433:                         ENDIF
2434: 
2435:                         loc_oBusca.Release()
2436:                     ENDIF
2437: 
2438:                     IF USED("cursor_4c_BuscaOperacao")
2439:                         USE IN cursor_4c_BuscaOperacao
2440:                     ENDIF
2441:                 ENDIF
2442:             ENDIF
2443:         ENDIF
2444:     ENDPROC
2445: 
2446:     *==========================================================================
2447:     * AbrirLookupNumeroTransacao - Select a.Emps,a.Dopes,a.Numes,a.Datas,
2448:     * a.Notas,b.Series,b.nFis,b.Emis From SigMvCab a Left Join SigMvNfi b On
2449:     * a.EmpDopNums=b.EmpDopNums Where a.Emps=<emp> And a.Dopes=<operacao> And
2450:     * (a.ContaOs=<conta> Or a.Contads=<conta>), com os filtros adicionais de
2451:     * ChkSubn/ChkPagos conforme nOPtBxas/nOPtPagos de SigCdSOp (GetNumes.Valid
2452:     * - regra #17: transcrever a formula/condicoes do legado literalmente).
2453:     * Preenche Numes + os 3 campos so-leitura (Serie/Nota/Data).
2454:     *==========================================================================
2455:     PROTECTED PROCEDURE AbrirLookupNumeroTransacao()
2456:         LOCAL loc_oAbaDados, loc_oAbaOper, loc_cCodDep, loc_cDopes, loc_cEmp, loc_cConta
2457:         LOCAL loc_cSQL, loc_nResultado, loc_oBusca, loc_cFiltroBxa, loc_cFiltroPag
2458:         loc_oAbaDados = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2459:         loc_oAbaOper  = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page3
2460:         loc_cCodDep   = ALLTRIM(loc_oAbaDados.txt_4c_CodDep.Value)
2461:         loc_cDopes    = ALLTRIM(loc_oAbaOper.txt_4c_Dopes.Value)
2462:         loc_cEmp      = ALLTRIM(loc_oAbaDados.txt_4c_Emp.Value)
2463:         loc_cConta    = ALLTRIM(loc_oAbaDados.txt_4c_CodCli.Value)
2464: 
2465:         IF EMPTY(loc_cCodDep)
2466:             MsgAviso("Departamento inv" + CHR(225) + "lido !!!")
2467:         ELSE
2468:             IF EMPTY(loc_cDopes)
2469:                 MsgAviso("Opera" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida !!!")
2470:             ELSE
2471:                 IF EMPTY(loc_cEmp)
2472:                     MsgAviso("Empresa inv" + CHR(225) + "lida !!!")
2473:                 ELSE
2474:                     IF USED("cursor_4c_BuscaSOpNum")
2475:                         USE IN cursor_4c_BuscaSOpNum
2476:                     ENDIF
2477: 
2478:                     loc_cSQL = "SELECT * FROM SigCdSOp WHERE Codigos = " + EscaparSQL(loc_cCodDep) + ;
2479:                         " AND Dopes = " + EscaparSQL(loc_cDopes)
2480:                     SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaSOpNum")
2481: 
2482:                     IF !USED("cursor_4c_BuscaSOpNum") OR RECCOUNT("cursor_4c_BuscaSOpNum") = 0
2483:                         MsgAviso("Opera" + CHR(231) + CHR(227) + "o inv" + CHR(225) + "lida !!!")
2484:                         IF USED("cursor_4c_BuscaSOpNum")
2485:                             USE IN cursor_4c_BuscaSOpNum
2486:                         ENDIF
2487:                     ELSE
2488:                         loc_cFiltroBxa = ""
2489:                         DO CASE
2490:                             CASE cursor_4c_BuscaSOpNum.nOPtBxas = 1
2491:                                 loc_cFiltroBxa = " AND a.ChkSubn = 1"
2492:                             CASE cursor_4c_BuscaSOpNum.nOPtBxas = 2
2493:                                 loc_cFiltroBxa = " AND a.ChkSubn = 0"
2494:                         ENDCASE
2495: 
2496:                         loc_cFiltroPag = ""
2497:                         DO CASE
2498:                             CASE cursor_4c_BuscaSOpNum.nOPtPagos = 1
2499:                                 loc_cFiltroPag = " AND a.ChkPagos = 1"
2500:                             CASE cursor_4c_BuscaSOpNum.nOPtPagos = 2
2501:                                 loc_cFiltroPag = " AND a.ChkPagos = 0"
2502:                         ENDCASE
2503: 
2504:                         USE IN cursor_4c_BuscaSOpNum
2505: 
2506:                         IF USED("cursor_4c_BuscaNumes")
2507:                             USE IN cursor_4c_BuscaNumes
2508:                         ENDIF
2509: 
2510:                         loc_cSQL = "SELECT a.Emps, a.Dopes, a.Numes, a.Datas, a.Notas, b.Series, b.nFis, b.Emis" + ;
2511:                             " FROM SigMvCab a LEFT JOIN SigMvNfi b ON a.EmpDopNums = b.EmpDopNums" + ;
2512:                             " WHERE a.Emps = " + EscaparSQL(loc_cEmp) + ;
2513:                             " AND a.Dopes = " + EscaparSQL(loc_cDopes) + ;
2514:                             " AND (a.ContaOs = " + EscaparSQL(loc_cConta) + ;
2515:                             " OR a.Contads = " + EscaparSQL(loc_cConta) + ")" + ;
2516:                             loc_cFiltroBxa + loc_cFiltroPag + ;
2517:                             " ORDER BY a.Numes"
2518:                         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaNumes")
2519: 
2520:                         IF loc_nResultado < 0 OR !USED("cursor_4c_BuscaNumes") OR RECCOUNT("cursor_4c_BuscaNumes") = 0
2521:                             MsgAviso("Nenhuma transa" + CHR(231) + CHR(227) + "o dispon" + CHR(237) + "vel.")
2522:                             IF USED("cursor_4c_BuscaNumes")
2523:                                 USE IN cursor_4c_BuscaNumes
2524:                             ENDIF
2525:                         ELSE
2526:                             IF RECCOUNT("cursor_4c_BuscaNumes") = 1
2527:                                 SELECT cursor_4c_BuscaNumes
2528:                                 loc_oAbaOper.txt_4c_Numes.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Numes, ""))
2529:                                 loc_oAbaOper.txt_4c_Nota.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.nFis,  ""))
2530:                                 loc_oAbaOper.txt_4c_Serie.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Series, ""))
2531:                                 loc_oAbaOper.txt_4c_Data.Value  = IIF(ISNULL(cursor_4c_BuscaNumes.Emis), "", DTOC(cursor_4c_BuscaNumes.Emis))
2532:                                 USE IN cursor_4c_BuscaNumes
2533:                             ELSE
2534:                                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
2535:                                 IF VARTYPE(loc_oBusca) = "O"
2536:                                     loc_oBusca.this_cCursorDestino = "cursor_4c_BuscaNumes"
2537:                                     loc_oBusca.this_cTitulo        = "Transa" + CHR(231) + CHR(245) + "es"
2538:                                     loc_oBusca.mAddColuna("Numes", "", "C" + CHR(243) + "digo")
2539:                                     loc_oBusca.mAddColuna("Datas", "", "Data")
2540:                                     loc_oBusca.mAddColuna("Notas", "", "Docto")
2541:                                     loc_oBusca.Show()
2542: 
2543:                                     IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaNumes")
2544:                                         SELECT cursor_4c_BuscaNumes
2545:                                         loc_oAbaOper.txt_4c_Numes.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Numes, ""))
2546:                                         loc_oAbaOper.txt_4c_Nota.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.nFis,  ""))
2547:                                         loc_oAbaOper.txt_4c_Serie.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaNumes.Series, ""))
2548:                                         loc_oAbaOper.txt_4c_Data.Value  = IIF(ISNULL(cursor_4c_BuscaNumes.Emis), "", DTOC(cursor_4c_BuscaNumes.Emis))
2549:                                     ENDIF
2550: 
2551:                                     loc_oBusca.Release()
2552:                                 ENDIF
2553: 
2554:                                 IF USED("cursor_4c_BuscaNumes")
2555:                                     USE IN cursor_4c_BuscaNumes
2556:                                 ENDIF
2557:                             ENDIF
2558:                         ENDIF
2559:                     ENDIF
2560:                 ENDIF
2561:             ENDIF
2562:         ENDIF
2563:     ENDPROC
2564: 
2565:     *==========================================================================
2566:     * Validar<Campo> - handlers de LostFocus (regra #47) para cada campo com
2567:     * lookup da aba Dados. Guarda this_lEmLookup evita reentrancia quando o
2568:     * picker modal rouba e devolve o foco (regra #37/#47).
2569:     *==========================================================================
2570:     PROCEDURE ValidarCodCli()
2571:         IF !THIS.this_lEmLookup
2572:             THIS.this_lEmLookup = .T.
2573:             THIS.AbrirBuscaCliente(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_CodCli, "Iclis")
2574:             THIS.this_lEmLookup = .F.
2575:         ENDIF
2576:     ENDPROC
2577: 
2578:     PROCEDURE ValidarNomCli()
2579:         IF !THIS.this_lEmLookup
2580:             THIS.this_lEmLookup = .T.
2581:             THIS.AbrirBuscaCliente(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_NomCli, "Rclis")
2582:             THIS.this_lEmLookup = .F.
2583:         ENDIF
2584:     ENDPROC
2585: 
2586:     PROCEDURE ValidarCpfCliente()
2587:         IF !THIS.this_lEmLookup
2588:             THIS.this_lEmLookup = .T.
2589:             THIS.AbrirBuscaCliente(THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1.txt_4c_Cpf, "Cpfs")
2590:             THIS.this_lEmLookup = .F.
2591:         ENDIF
2592:     ENDPROC
2593: 
2594:     PROCEDURE ValidarClass()
2595:         IF !THIS.this_lEmLookup
2596:             THIS.this_lEmLookup = .T.
2597:             THIS.AbrirLookupClasse()
2598:             THIS.this_lEmLookup = .F.
2599:         ENDIF
2600:     ENDPROC
2601: 
2602:     PROCEDURE ValidarSubClass()
2603:         IF !THIS.this_lEmLookup
2604:             THIS.this_lEmLookup = .T.
2605:             THIS.AbrirLookupSubClasse()
2606:             THIS.this_lEmLookup = .F.
2607:         ENDIF
2608:     ENDPROC
2609: 
2610:     PROCEDURE ValidarCodDep()
2611:         IF !THIS.this_lEmLookup
2612:             THIS.this_lEmLookup = .T.
2613:             THIS.AbrirLookupDepartamento()
2614:             THIS.this_lEmLookup = .F.
2615:         ENDIF
2616:     ENDPROC
2617: 
2618:     PROCEDURE ValidarDesDep()
2619:         IF !THIS.this_lEmLookup
2620:             THIS.this_lEmLookup = .T.
2621:             THIS.AbrirLookupDepartamento()
2622:             THIS.this_lEmLookup = .F.
2623:         ENDIF
2624:     ENDPROC
2625: 
2626:     PROCEDURE ValidarPubl()
2627:         LOCAL loc_oAba
2628:         IF !THIS.this_lEmLookup
2629:             THIS.this_lEmLookup = .T.
2630:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2631:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_Publ, "SigCdFpb", "Cods", ;
2632:                 "Cods", "Descs", "Forma de Publicidade", loc_oAba.txt_4c_Publ, loc_oAba.txt_4c_DPubl)
2633:             THIS.this_lEmLookup = .F.
2634:         ENDIF
2635:     ENDPROC
2636: 
2637:     PROCEDURE ValidarDPubl()
2638:         LOCAL loc_oAba
2639:         IF !THIS.this_lEmLookup
2640:             THIS.this_lEmLookup = .T.
2641:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2642:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DPubl, "SigCdFpb", "Descs", ;
2643:                 "Cods", "Descs", "Forma de Publicidade", loc_oAba.txt_4c_Publ, loc_oAba.txt_4c_DPubl)
2644:             THIS.this_lEmLookup = .F.
2645:         ENDIF
2646:     ENDPROC
2647: 
2648:     PROCEDURE ValidarMotivos()
2649:         LOCAL loc_oAba
2650:         IF !THIS.this_lEmLookup
2651:             THIS.this_lEmLookup = .T.
2652:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2653:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c__Motivos, "SigCdMtv", "Cods", ;
2654:                 "Cods", "Descs", "Motivo", loc_oAba.txt_4c__Motivos, .NULL.)
2655:             THIS.this_lEmLookup = .F.
2656:         ENDIF
2657:     ENDPROC
2658: 
2659:     PROCEDURE ValidarDepEnv()
2660:         LOCAL loc_oAba
2661:         IF !THIS.this_lEmLookup
2662:             THIS.this_lEmLookup = .T.
2663:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2664:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DepEnv, "SigCdDpt", "Codigos", ;
2665:                 "Codigos", "Descricaos", "Departamento de Envio", loc_oAba.txt_4c_DepEnv, loc_oAba.txt_4c_DDepEnv)
2666:             THIS.this_lEmLookup = .F.
2667:         ENDIF
2668:     ENDPROC
2669: 
2670:     PROCEDURE ValidarDDepEnv()
2671:         LOCAL loc_oAba
2672:         IF !THIS.this_lEmLookup
2673:             THIS.this_lEmLookup = .T.
2674:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2675:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DDepEnv, "SigCdDpt", "Descricaos", ;
2676:                 "Codigos", "Descricaos", "Departamento de Envio", loc_oAba.txt_4c_DepEnv, loc_oAba.txt_4c_DDepEnv)
2677:             THIS.this_lEmLookup = .F.
2678:         ENDIF
2679:     ENDPROC
2680: 
2681:     PROCEDURE ValidarRespEnv()
2682:         LOCAL loc_oAba
2683:         IF !THIS.this_lEmLookup
2684:             THIS.this_lEmLookup = .T.
2685:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2686:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_RespEnv, "SigCdUsu", "Usuarios", ;
2687:                 "Usuarios", "ncomps", "Respons" + CHR(225) + "vel pelo Envio", loc_oAba.txt_4c_RespEnv, loc_oAba.txt_4c_DRespEnv)
2688:             THIS.this_lEmLookup = .F.
2689:         ENDIF
2690:     ENDPROC
2691: 
2692:     PROCEDURE ValidarDRespEnv()
2693:         LOCAL loc_oAba
2694:         IF !THIS.this_lEmLookup
2695:             THIS.this_lEmLookup = .T.
2696:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2697:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DRespEnv, "SigCdUsu", "ncomps", ;
2698:                 "Usuarios", "ncomps", "Respons" + CHR(225) + "vel pelo Envio", loc_oAba.txt_4c_RespEnv, loc_oAba.txt_4c_DRespEnv)
2699:             THIS.this_lEmLookup = .F.
2700:         ENDIF
2701:     ENDPROC
2702: 
2703:     PROCEDURE ValidarCodVen()
2704:         LOCAL loc_oAba
2705:         IF !THIS.this_lEmLookup
2706:             THIS.this_lEmLookup = .T.
2707:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2708:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_CodVen, "SigCdCli", "Iclis", ;
2709:                 "Iclis", "Rclis", "Vendedor", loc_oAba.txt_4c_CodVen, loc_oAba.txt_4c_NomVen)
2710:             THIS.this_lEmLookup = .F.
2711:         ENDIF
2712:     ENDPROC
2713: 
2714:     PROCEDURE ValidarNomVen()
2715:         LOCAL loc_oAba
2716:         IF !THIS.this_lEmLookup
2717:             THIS.this_lEmLookup = .T.
2718:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2719:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_NomVen, "SigCdCli", "Rclis", ;
2720:                 "Iclis", "Rclis", "Vendedor", loc_oAba.txt_4c_CodVen, loc_oAba.txt_4c_NomVen)
2721:             THIS.this_lEmLookup = .F.
2722:         ENDIF
2723:     ENDPROC
2724: 
2725:     PROCEDURE ValidarCodGer()
2726:         LOCAL loc_oAba
2727:         IF !THIS.this_lEmLookup
2728:             THIS.this_lEmLookup = .T.
2729:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2730:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_CodGer, "SigCdCli", "Iclis", ;
2731:                 "Iclis", "Rclis", "Respons" + CHR(225) + "vel", loc_oAba.txt_4c_CodGer, loc_oAba.txt_4c_NomGer)
2732:             THIS.this_lEmLookup = .F.
2733:         ENDIF
2734:     ENDPROC
2735: 
2736:     PROCEDURE ValidarNomGer()
2737:         LOCAL loc_oAba
2738:         IF !THIS.this_lEmLookup
2739:             THIS.this_lEmLookup = .T.
2740:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2741:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_NomGer, "SigCdCli", "Rclis", ;
2742:                 "Iclis", "Rclis", "Respons" + CHR(225) + "vel", loc_oAba.txt_4c_CodGer, loc_oAba.txt_4c_NomGer)
2743:             THIS.this_lEmLookup = .F.
2744:         ENDIF
2745:     ENDPROC
2746: 
2747:     PROCEDURE ValidarCodProd()
2748:         LOCAL loc_oAba
2749:         IF !THIS.this_lEmLookup
2750:             THIS.this_lEmLookup = .T.
2751:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2752:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_CodProd, "SigCdPro", "CPros", ;
2753:                 "CPros", "DPros", "Produto", loc_oAba.txt_4c_CodProd, loc_oAba.txt_4c_DesProd)
2754:             THIS.this_lEmLookup = .F.
2755:         ENDIF
2756:     ENDPROC
2757: 
2758:     PROCEDURE ValidarDesProd()
2759:         LOCAL loc_oAba
2760:         IF !THIS.this_lEmLookup
2761:             THIS.this_lEmLookup = .T.
2762:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2763:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DesProd, "SigCdPro", "DPros", ;
2764:                 "CPros", "DPros", "Produto", loc_oAba.txt_4c_CodProd, loc_oAba.txt_4c_DesProd)
2765:             THIS.this_lEmLookup = .F.
2766:         ENDIF
2767:     ENDPROC
2768: 
2769:     PROCEDURE ValidarCodCol()
2770:         LOCAL loc_oAba
2771:         IF !THIS.this_lEmLookup
2772:             THIS.this_lEmLookup = .T.
2773:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2774:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_CodCol, "SigCdCol", "colecoes", ;
2775:                 "colecoes", "descs", "Grupo de Venda", loc_oAba.txt_4c_CodCol, loc_oAba.txt_4c_DesCol)
2776:             THIS.this_lEmLookup = .F.
2777:         ENDIF
2778:     ENDPROC
2779: 
2780:     PROCEDURE ValidarDesCol()
2781:         LOCAL loc_oAba
2782:         IF !THIS.this_lEmLookup
2783:             THIS.this_lEmLookup = .T.
2784:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2785:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_DesCol, "SigCdCol", "descs", ;
2786:                 "colecoes", "descs", "Grupo de Venda", loc_oAba.txt_4c_CodCol, loc_oAba.txt_4c_DesCol)
2787:             THIS.this_lEmLookup = .F.
2788:         ENDIF
2789:     ENDPROC
2790: 
2791:     PROCEDURE ValidarEmp()
2792:         LOCAL loc_oAba
2793:         IF !THIS.this_lEmLookup
2794:             THIS.this_lEmLookup = .T.
2795:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2796:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_Emp, "SigCdEmp", "Cemps", ;
2797:                 "Cemps", "Razas", "Sele" + CHR(231) + CHR(227) + "o de Empresa", loc_oAba.txt_4c_Emp, loc_oAba.txt_4c_Demp)
2798:             THIS.this_lEmLookup = .F.
2799:         ENDIF
2800:     ENDPROC
2801: 
2802:     PROCEDURE ValidarDemp()
2803:         LOCAL loc_oAba
2804:         IF !THIS.this_lEmLookup
2805:             THIS.this_lEmLookup = .T.
2806:             loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
2807:             THIS.ExecutarLookupSimples(loc_oAba.txt_4c_Demp, "SigCdEmp", "Razas", ;
2808:                 "Cemps", "Razas", "Sele" + CHR(231) + CHR(227) + "o de Empresa", loc_oAba.txt_4c_Emp, loc_oAba.txt_4c_Demp)
2809:             THIS.this_lEmLookup = .F.
2810:         ENDIF
2811:     ENDPROC
2812: 
2813:     *==========================================================================
2814:     * Validar<Campo> - handlers de LostFocus (regra #47) da aba Operacao
2815:     * (pgf_4c_1.Page3 - PageOper do legado)
2816:     *==========================================================================
2817:     PROCEDURE ValidarSubClassE()
2818:         IF !THIS.this_lEmLookup
2819:             THIS.this_lEmLookup = .T.
2820:             THIS.AbrirLookupSubClasseEntrada()
2821:             THIS.this_lEmLookup = .F.
2822:         ENDIF
2823:     ENDPROC
2824: 
2825:     PROCEDURE ValidarSubClassS()
2826:         IF !THIS.this_lEmLookup
2827:             THIS.this_lEmLookup = .T.
2828:             THIS.AbrirLookupSubClasseSaida()
2829:             THIS.this_lEmLookup = .F.
2830:         ENDIF
2831:     ENDPROC
2832: 
2833:     PROCEDURE ValidarDopes()
2834:         IF !THIS.this_lEmLookup
2835:             THIS.this_lEmLookup = .T.
2836:             THIS.AbrirLookupOperacao()
2837:             THIS.this_lEmLookup = .F.
2838:         ENDIF
2839:     ENDPROC
2840: 
2841:     PROCEDURE ValidarNumes()
2842:         IF !THIS.this_lEmLookup
2843:             THIS.this_lEmLookup = .T.
2844:             THIS.AbrirLookupNumeroTransacao()
2845:             THIS.this_lEmLookup = .F.
2846:         ENDIF
2847:     ENDPROC
2848: 
2849:     *==========================================================================
2850:     * BtnSubnivelClick - Abre o Acompanhamento Operacional (FormSIGMVMVT)
2851:     * para a transacao da linha selecionada na grade da aba Gerada (legado:
2852:     * cmdSubnivel.btnSubNivel.Click -> Do Form SigMvMvt With .f.,
2853:     * crTmpSacLg.Emps, crTmpSacLg.Dopes, crTmpSacLg.Numes - nao-modal).
2854:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2855:     *==========================================================================
2856:     PROCEDURE BtnSubnivelClick()
2857:         LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_oForm
2858: 
2859:         IF USED("cursor_4c_Gerada") AND !EOF("cursor_4c_Gerada")
2860:             SELECT cursor_4c_Gerada
2861:             loc_cEmps  = ALLTRIM(cursor_4c_Gerada.Emps)
2862:             loc_cDopes = ALLTRIM(cursor_4c_Gerada.Dopes)
2863:             loc_nNumes = cursor_4c_Gerada.Numes
2864: 
2865:             TRY
2866:                 loc_oForm = CREATEOBJECT("FormSIGMVMVT", .F., loc_cEmps, loc_cDopes, loc_nNumes)
2867:                 IF VARTYPE(loc_oForm) = "O"
2868:                     loc_oForm.Show()
2869:                 ENDIF
2870:             CATCH TO loException
2871:                 MostrarErro("Erro ao abrir o Acompanhamento Operacional:" + CHR(13) + ;
2872:                     loException.Message, "Formsigatsac.BtnSubnivelClick")
2873:             ENDTRY
2874:         ENDIF
2875:     ENDPROC
2876: 
2877:     *==========================================================================
2878:     * BtnIncluirClick - Prepara BO/Form para INCLUSAO e vai para a Page2
2879:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2880:     *==========================================================================
2881:     PROCEDURE BtnIncluirClick()
2882:         THIS.this_oBusinessObject.NovoRegistro()
2883:         THIS.LimparCampos()
2884:         THIS.this_cModoAtual = "INCLUIR"
2885:         THIS.HabilitarCampos(.T.)
2886:         THIS.AjustarBotoesPorModo()
2887:         THIS.AlternarPagina(2)
2888:     ENDPROC
2889: 
2890:     *==========================================================================
2891:     * BtnVisualizarClick - Carrega o atendimento selecionado na grade em
2892:     * modo somente leitura (coluna Numos de cursor_4c_Dados eh a chave)
2893:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2894:     *==========================================================================
2895:     PROCEDURE BtnVisualizarClick()
2896:         LOCAL loc_nNumos
2897:         loc_nNumos = 0
2898: 
2899:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
2900:             SELECT cursor_4c_Dados
2901:             loc_nNumos = cursor_4c_Dados.Numos
2902:         ENDIF
2903: 
2904:         IF loc_nNumos = 0
2905:             MsgAviso("Selecione um atendimento para visualizar.")
2906:         ELSE
2907:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
2908:                 THIS.this_cModoAtual = "VISUALIZAR"
2909:                 THIS.BOParaForm()
2910:                 THIS.HabilitarCampos(.F.)
2911:                 THIS.AjustarBotoesPorModo()
2912:                 THIS.AlternarPagina(2)
2913:             ENDIF
2914:         ENDIF
2915:     ENDPROC
2916: 
2917:     *==========================================================================
2918:     * BtnAlterarClick - Carrega o atendimento selecionado na grade para
2919:     * edicao (coluna Numos de cursor_4c_Dados eh a chave)
2920:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2921:     *==========================================================================
2922:     PROCEDURE BtnAlterarClick()
2923:         LOCAL loc_nNumos
2924:         loc_nNumos = 0
2925: 
2926:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
2927:             SELECT cursor_4c_Dados
2928:             loc_nNumos = cursor_4c_Dados.Numos
2929:         ENDIF
2930: 
2931:         IF loc_nNumos = 0
2932:             MsgAviso("Selecione um atendimento para alterar.")
2933:         ELSE
2934:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
2935:                 THIS.this_oBusinessObject.EditarRegistro()
2936:                 THIS.this_cModoAtual = "ALTERAR"
2937:                 THIS.BOParaForm()
2938:                 THIS.HabilitarCampos(.T.)
2939:                 THIS.AjustarBotoesPorModo()
2940:                 THIS.AlternarPagina(2)
2941:             ENDIF
2942:         ENDIF
2943:     ENDPROC
2944: 
2945:     *==========================================================================
2946:     * BtnExcluirClick - Exclui o atendimento selecionado na grade, com
2947:     * confirmacao previa (coluna Numos de cursor_4c_Dados eh a chave)
2948:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2949:     *==========================================================================
2950:     PROCEDURE BtnExcluirClick()
2951:         LOCAL loc_nNumos
2952:         loc_nNumos = 0
2953: 
2954:         IF USED("cursor_4c_Dados") AND !EOF("cursor_4c_Dados")
2955:             SELECT cursor_4c_Dados
2956:             loc_nNumos = cursor_4c_Dados.Numos
2957:         ENDIF
2958: 
2959:         IF loc_nNumos = 0
2960:             MsgAviso("Selecione um atendimento para excluir.")
2961:         ELSE
2962:             IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
2963:                 IF MsgConfirma("Confirma a exclus" + CHR(227) + "o do atendimento [" + ;
2964:                         TRANSFORM(loc_nNumos) + "]?", "Confirmar Exclus" + CHR(227) + "o")
2965:                     IF THIS.this_oBusinessObject.Excluir()
2966:                         MsgInfo("Registro exclu" + CHR(237) + "do com sucesso!")
2967:                         THIS.CarregarLista()
2968:                     ENDIF
2969:                 ENDIF
2970:             ENDIF
2971:         ENDIF
2972:     ENDPROC
2973: 
2974:     *==========================================================================
2975:     * BtnBuscarClick - Entra em modo BUSCAR (busca por exemplo - legado:
2976:     * msv_procurar, acionado pelo botao "Procurar" com pcEscolha='PROCURAR').
2977:     * SO os campos getOS/getCodCli (plprocurar=.T. no dump) ficam editaveis
2978:     * (ver HabilitarCampos); quem executa a procura eh o Confirmar
2979:     * (BtnSalvarClick -> ExecutarBuscaPorExemplo).
2980:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
2981:     *==========================================================================
2982:     PROCEDURE BtnBuscarClick()
2983:         THIS.this_oBusinessObject.NovoRegistro()
2984: 
2985:         *-- Modo ANTES de LimparCampos/HabilitarCampos - ver comentario
2986:         *-- acima sobre os dois campos plprocurar
2987:         THIS.this_cModoAtual = "BUSCAR"
2988: 
2989:         THIS.LimparCampos()
2990:         THIS.HabilitarCampos(.T.)
2991:         THIS.AjustarBotoesPorModo()
2992:         THIS.AlternarPagina(2)
2993: 
2994:         MsgInfo("Informe o n" + CHR(250) + "mero do atendimento ou o c" + CHR(243) + ;
2995:             "digo do cliente e clique em Confirmar para procurar.", ;
2996:             "Procurar Atendimento")
2997:     ENDPROC
2998: 
2999:     *==========================================================================
3000:     * ExecutarBuscaPorExemplo - Procura o atendimento pelo numero (getOS) ou,
3001:     * na ausencia deste, pelo codigo do cliente (getCodCli) - legado:
3002:     * msv_procurar faz Seek por NumOs e, se vazio, por CodClis. Achado,
3003:     * carrega o registro em modo ALTERAR (permite edicao, como o legado
3004:     * faz ao reposicionar o cursor no registro encontrado).
3005:     *==========================================================================
3006:     PROTECTED PROCEDURE ExecutarBuscaPorExemplo()
3007:         LOCAL loc_oAba, loc_nNumos, loc_cCodCli, loc_cSQL, loc_nResultado
3008: 
3009:         TRY
3010:             loc_oAba    = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3011:             loc_nNumos  = loc_oAba.txt_4c_OS.Value
3012:             loc_cCodCli = ALLTRIM(loc_oAba.txt_4c_CodCli.Value)
3013: 
3014:             IF (VARTYPE(loc_nNumos) != "N" OR loc_nNumos = 0) AND !EMPTY(loc_cCodCli)
3015:                 IF USED("cursor_4c_BuscaOS")
3016:                     USE IN cursor_4c_BuscaOS
3017:                 ENDIF
3018: 
3019:                 loc_cSQL = "SELECT TOP 1 Numos FROM SigCdSos" + ;
3020:                     " WHERE CodClis = " + EscaparSQL(loc_cCodCli) + ;
3021:                     " ORDER BY Numos DESC"
3022:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_BuscaOS")
3023: 
3024:                 IF loc_nResultado >= 0 AND USED("cursor_4c_BuscaOS") AND RECCOUNT("cursor_4c_BuscaOS") > 0
3025:                     loc_nNumos = cursor_4c_BuscaOS.Numos
3026:                 ELSE
3027:                     loc_nNumos = 0
3028:                 ENDIF
3029: 
3030:                 IF USED("cursor_4c_BuscaOS")
3031:                     USE IN cursor_4c_BuscaOS
3032:                 ENDIF
3033:             ENDIF
3034: 
3035:             IF VARTYPE(loc_nNumos) != "N" OR loc_nNumos = 0
3036:                 MsgAviso("Informe o n" + CHR(250) + "mero do atendimento ou o c" + CHR(243) + ;
3037:                     "digo do cliente para procurar.")
3038:             ELSE
3039:                 IF THIS.this_oBusinessObject.CarregarPorCodigo(loc_nNumos)
3040:                     THIS.this_oBusinessObject.EditarRegistro()
3041:                     THIS.this_cModoAtual = "ALTERAR"
3042:                     THIS.BOParaForm()
3043:                     THIS.HabilitarCampos(.T.)
3044:                     THIS.AjustarBotoesPorModo()
3045:                 ENDIF
3046:             ENDIF
3047: 
3048:         CATCH TO loException
3049:             MostrarErro("Erro ao procurar o atendimento:" + CHR(13) + ;
3050:                 loException.Message + CHR(13) + ;
3051:                 "Linha: " + TRANSFORM(loException.LineNo), ;
3052:                 "Formsigatsac.ExecutarBuscaPorExemplo")
3053:         ENDTRY
3054:     ENDPROC
3055: 
3056:     *==========================================================================
3057:     * BtnSalvarClick - Confirmar. Em modo BUSCAR executa a procura por
3058:     * exemplo; em INCLUIR/ALTERAR valida os campos obrigatorios do legado
3059:     * (Salva.Click: getCodCli e getClass - regra #17, transcrito literal)
3060:     * e grava via FormParaBO()/Salvar(). Falha ja reportada pelo
3061:     * BusinessBase (regra #20) - so completamos quando nao reportou.
3062:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3063:     *==========================================================================
3064:     PROCEDURE BtnSalvarClick()
3065:         IF THIS.this_cModoAtual == "BUSCAR"
3066:             THIS.ExecutarBuscaPorExemplo()
3067:         ELSE
3068:             IF !INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR")
3069:                 MsgAviso("Nada a confirmar neste modo.")
3070:             ELSE
3071:                 IF THIS.FormParaBO()
3072:                     IF THIS.this_oBusinessObject.Salvar()
3073:                         MsgInfo("Atendimento salvo com sucesso!")
3074:                         THIS.AlternarPagina(1)
3075:                     ELSE
3076:                         IF !THIS.this_oBusinessObject.this_lErroExibido
3077:                             MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + ;
3078:                                 "vel gravar o atendimento.", "Confirmar")
3079:                         ENDIF
3080:                     ENDIF
3081:                 ENDIF
3082:             ENDIF
3083:         ENDIF
3084:     ENDPROC
3085: 
3086:     *==========================================================================
3087:     * BtnCancelarClick - Volta para a Lista sem gravar (AlternarPagina(1)
3088:     * ja reposiciona this_cModoAtual = "LISTA" e recarrega a grade)
3089:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3090:     *==========================================================================
3091:     PROCEDURE BtnCancelarClick()
3092:         THIS.AlternarPagina(1)
3093:     ENDPROC
3094: 
3095:     *==========================================================================
3096:     * BtnEncerrarClick - Fecha o formulario (botao Encerrar da Lista)
3097:     * PUBLIC: BINDEVENT requer metodo publico (Problema 17)
3098:     *==========================================================================
3099:     PROCEDURE BtnEncerrarClick()
3100:         THIS.Release()
3101:     ENDPROC
3102: 
3103:     *==========================================================================
3104:     * FormParaBO - Transfere os campos da aba Dados (Page2.pgf_4c_1.Page1)
3105:     * para o BO, antes de Salvar(). Valida CodCli e Class (legado:
3106:     * Pagina.Dados.Grupo_Salva.Salva.Click, primeiras duas checagens -
3107:     * regra #17, transcrito literal; as demais checagens dependem das
3108:     * abas Solucoes/Operacao, nao migradas nesta fase).
3109:     *==========================================================================
3110:     PROTECTED PROCEDURE FormParaBO()
3111:         LOCAL loc_oAba, loc_cPrior, loc_lResultado
3112:         loc_lResultado = .F.
3113:         loc_oAba       = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3114: 
3115:         IF EMPTY(ALLTRIM(loc_oAba.txt_4c_CodCli.Value))
3116:             MsgAviso("C" + CHR(243) + "digo do Cliente Inv" + CHR(225) + "lido !!")
3117:             loc_oAba.txt_4c_CodCli.SetFocus()
3118:         ELSE
3119:             IF EMPTY(ALLTRIM(loc_oAba.txt_4c_Class.Value))
3120:                 MsgAviso("A Classifica" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida !!")
3121:                 loc_oAba.txt_4c_Class.SetFocus()
3122:             ELSE
3123:                 WITH THIS.this_oBusinessObject
3124:                     .this_cCodClis   = ALLTRIM(loc_oAba.txt_4c_CodCli.Value)
3125:                     .this_cClass     = ALLTRIM(loc_oAba.txt_4c_Class.Value)
3126:                     .this_nPrazocls  = loc_oAba.txt_4c_Prazos.Value
3127:                     .this_cObss      = ALLTRIM(loc_oAba.obj_4c_MemObs.Value)
3128:                     .this_cSubClass  = ALLTRIM(loc_oAba.txt_4c_SubClass.Value)
3129:                     .this_dDtAberts  = ConverterParaData(loc_oAba.txt_4c_DtAbert.Value)
3130:                     .this_cHrAberts  = ALLTRIM(loc_oAba.txt_4c_HrAbert.Value)
3131:                     .this_cAtends    = ALLTRIM(loc_oAba.txt_4c_Atend.Value)
3132:                     .this_cPubls     = ALLTRIM(loc_oAba.txt_4c_Publ.Value)
3133:                     .this_cMotivos   = ALLTRIM(loc_oAba.txt_4c__Motivos.Value)
3134:                     .this_cDepEnv    = ALLTRIM(loc_oAba.txt_4c_DepEnv.Value)
3135:                     .this_cRespEnv   = ALLTRIM(loc_oAba.txt_4c_RespEnv.Value)
3136:                     .this_cCodDeps   = ALLTRIM(loc_oAba.txt_4c_CodDep.Value)
3137:                     .this_cCodGers   = ALLTRIM(loc_oAba.txt_4c_CodGer.Value)
3138:                     .this_cCodVens   = ALLTRIM(loc_oAba.txt_4c_CodVen.Value)
3139:                     .this_nNQtdes    = loc_oAba.txt_4c_Qtdes.Value
3140:                     .this_cCPros     = ALLTRIM(loc_oAba.txt_4c_CodProd.Value)
3141:                     .this_cColecoes  = ALLTRIM(loc_oAba.txt_4c_CodCol.Value)
3142:                     .this_cEmps      = ALLTRIM(loc_oAba.txt_4c_Emp.Value)
3143:                     .this_cAtdEncs   = ALLTRIM(loc_oAba.txt_4c_AtdEnc.Value)
3144:                     .this_dDtEncs    = ConverterParaData(loc_oAba.txt_4c_DtEnc.Value)
3145:                     .this_cHrEncs    = ALLTRIM(loc_oAba.txt_4c_HrEnc.Value)
3146: 
3147:                     IF THIS.this_cModoAtual == "INCLUIR"
3148:                         .this_nNumos = loc_oAba.txt_4c_OS.Value
3149:                     ENDIF
3150: 
3151:                     *-- Prioridade: combo exibe o texto, BO guarda "1"/"2"/"3"
3152:                     loc_cPrior = ALLTRIM(loc_oAba.cbo_4c_Prioridade.Value)
3153:                     DO CASE
3154:                         CASE loc_cPrior == "1 - Baixa"
3155:                             .this_cPriors = "1"
3156:                         CASE loc_cPrior == "2 - M" + CHR(233) + "dia"
3157:                             .this_cPriors = "2"
3158:                         CASE loc_cPrior == "3 - Alta"
3159:                             .this_cPriors = "3"
3160:                         OTHERWISE

*-- Linhas 3176 a 3219:
3176:     * re-obtidos aqui por JOIN, pois vem de outras tabelas (regra PILAR 2:
3177:     * SigCdSos so tem o codigo).
3178:     *==========================================================================
3179:     PROTECTED PROCEDURE BOParaForm()
3180:         LOCAL loc_oAba, loc_cPrior
3181:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3182: 
3183:         loc_oAba.txt_4c_OS.Value        = THIS.this_oBusinessObject.this_nNumos
3184:         loc_oAba.txt_4c_CodCli.Value    = THIS.this_oBusinessObject.this_cCodClis
3185:         loc_oAba.txt_4c_Class.Value     = THIS.this_oBusinessObject.this_cClass
3186:         loc_oAba.txt_4c_Prazos.Value    = THIS.this_oBusinessObject.this_nPrazocls
3187:         loc_oAba.obj_4c_MemObs.Value    = THIS.this_oBusinessObject.this_cObss
3188:         loc_oAba.txt_4c_SubClass.Value  = THIS.this_oBusinessObject.this_cSubClass
3189:         loc_oAba.txt_4c_DtAbert.Value   = ConverterParaData(THIS.this_oBusinessObject.this_dDtAberts)
3190:         loc_oAba.txt_4c_HrAbert.Value   = THIS.this_oBusinessObject.this_cHrAberts
3191:         loc_oAba.txt_4c_Atend.Value     = THIS.this_oBusinessObject.this_cAtends
3192:         loc_oAba.txt_4c_Publ.Value      = THIS.this_oBusinessObject.this_cPubls
3193:         loc_oAba.txt_4c__Motivos.Value  = THIS.this_oBusinessObject.this_cMotivos
3194:         loc_oAba.txt_4c_DepEnv.Value    = THIS.this_oBusinessObject.this_cDepEnv
3195:         loc_oAba.txt_4c_RespEnv.Value   = THIS.this_oBusinessObject.this_cRespEnv
3196:         loc_oAba.txt_4c_CodDep.Value    = THIS.this_oBusinessObject.this_cCodDeps
3197:         loc_oAba.txt_4c_CodGer.Value    = THIS.this_oBusinessObject.this_cCodGers
3198:         loc_oAba.txt_4c_CodVen.Value    = THIS.this_oBusinessObject.this_cCodVens
3199:         loc_oAba.txt_4c_Qtdes.Value     = THIS.this_oBusinessObject.this_nNQtdes
3200:         loc_oAba.txt_4c_CodProd.Value   = THIS.this_oBusinessObject.this_cCPros
3201:         loc_oAba.txt_4c_CodCol.Value    = THIS.this_oBusinessObject.this_cColecoes
3202:         loc_oAba.txt_4c_Emp.Value       = THIS.this_oBusinessObject.this_cEmps
3203:         loc_oAba.txt_4c_AtdEnc.Value    = THIS.this_oBusinessObject.this_cAtdEncs
3204:         loc_oAba.txt_4c_DtEnc.Value     = ConverterParaData(THIS.this_oBusinessObject.this_dDtEncs)
3205:         loc_oAba.txt_4c_HrEnc.Value     = THIS.this_oBusinessObject.this_cHrEncs
3206: 
3207:         *-- Prioridade: BO guarda "1"/"2"/"3" em this_cPriors; o combo exibe
3208:         *-- o texto completo (RowSourceType=1) - casar pelo 1o caractere
3209:         loc_cPrior = ALLTRIM(THIS.this_oBusinessObject.this_cPriors)
3210:         DO CASE
3211:             CASE LEFT(loc_cPrior, 1) = "1"
3212:                 loc_oAba.cbo_4c_Prioridade.Value = "1 - Baixa"
3213:             CASE LEFT(loc_cPrior, 1) = "2"
3214:                 loc_oAba.cbo_4c_Prioridade.Value = "2 - M" + CHR(233) + "dia"
3215:             CASE LEFT(loc_cPrior, 1) = "3"
3216:                 loc_oAba.cbo_4c_Prioridade.Value = "3 - Alta"
3217:             OTHERWISE
3218:                 loc_oAba.cbo_4c_Prioridade.Value = ""
3219:         ENDCASE

*-- Linhas 3241 a 3370:
3241:     * CarregarDescricaoCliente - Preenche Nome/Cpf/Ddd/Tel1/Tel2 do cliente
3242:     * a partir do codigo (SigCdCli). Esses campos nao existem em SigCdSos.
3243:     *==========================================================================
3244:     PROTECTED PROCEDURE CarregarDescricaoCliente(par_cCodigo)
3245:         LOCAL loc_oAba, loc_cSQL, loc_nResultado
3246:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3247: 
3248:         loc_oAba.txt_4c_NomCli.Value = ""
3249:         loc_oAba.txt_4c_Cpf.Value    = ""
3250:         loc_oAba.txt_4c_Ddd.Value    = ""
3251:         loc_oAba.txt_4c_Tel1.Value   = ""
3252:         loc_oAba.txt_4c_Tel2.Value   = ""
3253: 
3254:         TRY
3255:             IF !EMPTY(ALLTRIM(par_cCodigo))
3256:                 IF USED("cursor_4c_DescCliente")
3257:                     USE IN cursor_4c_DescCliente
3258:                 ENDIF
3259: 
3260:                 loc_cSQL = "SELECT Rclis, Cpfs, Ddds, Tel1s, Tel2s FROM SigCdCli" + ;
3261:                     " WHERE Iclis = " + EscaparSQL(ALLTRIM(par_cCodigo))
3262:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DescCliente")
3263: 
3264:                 IF loc_nResultado >= 0 AND USED("cursor_4c_DescCliente") AND RECCOUNT("cursor_4c_DescCliente") > 0
3265:                     SELECT cursor_4c_DescCliente
3266:                     loc_oAba.txt_4c_NomCli.Value = ALLTRIM(TratarNulo(Rclis, ""))
3267:                     loc_oAba.txt_4c_Cpf.Value    = ALLTRIM(TratarNulo(Cpfs,  ""))
3268:                     loc_oAba.txt_4c_Ddd.Value    = ALLTRIM(TratarNulo(Ddds,  ""))
3269:                     loc_oAba.txt_4c_Tel1.Value   = ALLTRIM(TratarNulo(Tel1s, ""))
3270:                     loc_oAba.txt_4c_Tel2.Value   = ALLTRIM(TratarNulo(Tel2s, ""))
3271:                 ENDIF
3272: 
3273:                 IF USED("cursor_4c_DescCliente")
3274:                     USE IN cursor_4c_DescCliente
3275:                 ENDIF
3276:             ENDIF
3277:         CATCH TO loException
3278:             MostrarErro("Erro ao carregar descri" + CHR(231) + CHR(227) + "o do cliente:" + CHR(13) + ;
3279:                 loException.Message, "Formsigatsac.CarregarDescricaoCliente")
3280:         ENDTRY
3281:     ENDPROC
3282: 
3283:     *==========================================================================
3284:     * ObterDescricaoPorCodigo - Helper generico para reler a descricao de um
3285:     * campo de lookup ao carregar um registro existente (Alterar/Visualizar).
3286:     * SigCdSos so guarda o codigo; a descricao vem de outra tabela.
3287:     *==========================================================================
3288:     PROTECTED PROCEDURE ObterDescricaoPorCodigo(par_cTabela, par_cCampoCod, par_cValor, par_cCampoDesc)
3289:         LOCAL loc_cSQL, loc_nResultado, loc_cCursor, loc_cDescricao
3290:         loc_cDescricao = ""
3291: 
3292:         TRY
3293:             IF !EMPTY(ALLTRIM(par_cValor))
3294:                 loc_cCursor = "cursor_4c_Descricao"
3295:                 IF USED(loc_cCursor)
3296:                     USE IN (loc_cCursor)
3297:                 ENDIF
3298: 
3299:                 loc_cSQL = "SELECT " + par_cCampoDesc + " FROM " + par_cTabela + ;
3300:                     " WHERE " + par_cCampoCod + " = " + EscaparSQL(ALLTRIM(par_cValor))
3301:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
3302: 
3303:                 IF loc_nResultado >= 0 AND USED(loc_cCursor) AND RECCOUNT(loc_cCursor) > 0
3304:                     SELECT (loc_cCursor)
3305:                     loc_cDescricao = ALLTRIM(TratarNulo(EVALUATE(par_cCampoDesc), ""))
3306:                 ENDIF
3307: 
3308:                 IF USED(loc_cCursor)
3309:                     USE IN (loc_cCursor)
3310:                 ENDIF
3311:             ENDIF
3312:         CATCH TO loException
3313:             MostrarErro("Erro ao obter descri" + CHR(231) + CHR(227) + "o (" + par_cTabela + "):" + CHR(13) + ;
3314:                 loException.Message, "Formsigatsac.ObterDescricaoPorCodigo")
3315:             loc_cDescricao = ""
3316:         ENDTRY
3317: 
3318:         RETURN loc_cDescricao
3319:     ENDPROC
3320: 
3321:     *==========================================================================
3322:     * HabilitarCampos - Habilita/desabilita os campos editaveis da aba Dados
3323:     * - txt_4c_OS/txt_4c_CodCli: editaveis no INCLUIR e no BUSCAR (legado:
3324:     *   getOS/getCodCli.When = INSERIR/PROCURAR, plprocurar = .T. no dump)
3325:     * - Ddd/Tel1/Tel2/Cpf/DtAbert/HrAbert/Atend: sempre .F. (legado: When=.F.,
3326:     *   preenchidos so por lookup/sistema, nunca digitados)
3327:     * - AtdEnc/DtEnc/HrEnc: sempre .F. (so alterados pelo fluxo de Encerramento)
3328:     * - CodFor/NomFor: ja ficam .F. fixo desde ConfigurarPaginaDados
3329:     *==========================================================================
3330:     PROTECTED PROCEDURE HabilitarCampos(par_lHabilitar)
3331:         LOCAL loc_oAba, loc_lEdita, loc_lProcura, loc_lChave
3332:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3333: 
3334:         *-- Regra: em modo BUSCAR (busca por exemplo - msv_procurar do
3335:         *-- legado), SO os dois campos plprocurar=.T. do dump (getOS/
3336:         *-- getCodCli) ficam editaveis; os demais permanecem desabilitados
3337:         *-- mesmo com par_lHabilitar = .T.
3338:         loc_lProcura = (THIS.this_cModoAtual == "BUSCAR")
3339:         loc_lEdita   = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .F.) AND !loc_lProcura
3340:         loc_lChave   = (loc_lEdita AND THIS.this_cModoAtual == "INCLUIR") OR loc_lProcura
3341: 
3342:         loc_oAba.txt_4c_OS.Enabled         = loc_lChave
3343:         loc_oAba.txt_4c_CodCli.Enabled     = loc_lEdita OR loc_lProcura
3344: 
3345:         loc_oAba.txt_4c_NomCli.Enabled     = loc_lEdita
3346:         loc_oAba.txt_4c_Cpf.Enabled        = loc_lEdita
3347:         loc_oAba.txt_4c_Class.Enabled      = loc_lEdita
3348:         loc_oAba.txt_4c_Prazos.Enabled     = loc_lEdita
3349:         loc_oAba.obj_4c_MemObs.Enabled     = loc_lEdita
3350:         loc_oAba.txt_4c_SubClass.Enabled   = loc_lEdita
3351:         loc_oAba.txt_4c_Publ.Enabled       = loc_lEdita
3352:         loc_oAba.txt_4c_DPubl.Enabled      = loc_lEdita
3353:         loc_oAba.txt_4c__Motivos.Enabled   = loc_lEdita
3354:         loc_oAba.cbo_4c_Prioridade.Enabled = loc_lEdita
3355:         loc_oAba.txt_4c_DepEnv.Enabled     = loc_lEdita
3356:         loc_oAba.txt_4c_DDepEnv.Enabled    = loc_lEdita
3357:         loc_oAba.txt_4c_RespEnv.Enabled    = loc_lEdita
3358:         loc_oAba.txt_4c_DRespEnv.Enabled   = loc_lEdita
3359:         loc_oAba.txt_4c_CodDep.Enabled     = loc_lEdita
3360:         loc_oAba.txt_4c_DesDep.Enabled     = loc_lEdita
3361:         loc_oAba.txt_4c_CodGer.Enabled     = loc_lEdita
3362:         loc_oAba.txt_4c_NomGer.Enabled     = loc_lEdita
3363:         loc_oAba.txt_4c_CodVen.Enabled     = loc_lEdita
3364:         loc_oAba.txt_4c_NomVen.Enabled     = loc_lEdita
3365:         loc_oAba.txt_4c_Qtdes.Enabled      = loc_lEdita
3366:         loc_oAba.txt_4c_CodProd.Enabled    = loc_lEdita
3367:         loc_oAba.txt_4c_DesProd.Enabled    = loc_lEdita
3368:         loc_oAba.txt_4c_CodCol.Enabled     = loc_lEdita
3369:         loc_oAba.txt_4c_DesCol.Enabled     = loc_lEdita
3370:         loc_oAba.txt_4c_Emp.Enabled        = loc_lEdita

*-- Linhas 3387 a 3430:
3387:     * DtAbert/HrAbert/Atend sao preenchidos com os valores padrao do sistema
3388:     * (data/hora atual, usuario logado) - legado: campos nunca digitados.
3389:     *==========================================================================
3390:     PROTECTED PROCEDURE LimparCampos()
3391:         LOCAL loc_oAba
3392:         loc_oAba = THIS.pgf_4c_Paginas.Page2.pgf_4c_1.Page1
3393: 
3394:         loc_oAba.txt_4c_OS.Value         = 0
3395:         loc_oAba.txt_4c_CodCli.Value     = ""
3396:         loc_oAba.txt_4c_NomCli.Value     = ""
3397:         loc_oAba.txt_4c_Cpf.Value        = ""
3398:         loc_oAba.txt_4c_Ddd.Value        = ""
3399:         loc_oAba.txt_4c_Tel1.Value       = ""
3400:         loc_oAba.txt_4c_Tel2.Value       = ""
3401:         loc_oAba.txt_4c_Class.Value      = ""
3402:         loc_oAba.txt_4c_Prazos.Value     = 0
3403:         loc_oAba.obj_4c_MemObs.Value     = ""
3404:         loc_oAba.txt_4c_SubClass.Value   = ""
3405:         loc_oAba.txt_4c_DtAbert.Value    = DATE()
3406:         loc_oAba.txt_4c_HrAbert.Value    = PADL(ALLTRIM(TRANSFORM(HOUR(DATETIME()))), 2, "0") + ;
3407:             ":" + PADL(ALLTRIM(TRANSFORM(MINUTE(DATETIME()))), 2, "0")
3408:         loc_oAba.txt_4c_Atend.Value      = IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")
3409:         loc_oAba.txt_4c_Publ.Value       = ""
3410:         loc_oAba.txt_4c_DPubl.Value      = ""
3411:         loc_oAba.txt_4c__Motivos.Value   = ""
3412:         loc_oAba.cbo_4c_Prioridade.Value = ""
3413:         loc_oAba.txt_4c_DepEnv.Value     = ""
3414:         loc_oAba.txt_4c_DDepEnv.Value    = ""
3415:         loc_oAba.txt_4c_RespEnv.Value    = ""
3416:         loc_oAba.txt_4c_DRespEnv.Value   = ""
3417:         loc_oAba.txt_4c_CodDep.Value     = ""
3418:         loc_oAba.txt_4c_DesDep.Value     = ""
3419:         loc_oAba.txt_4c_CodGer.Value     = ""
3420:         loc_oAba.txt_4c_NomGer.Value     = ""
3421:         loc_oAba.txt_4c_CodVen.Value     = ""
3422:         loc_oAba.txt_4c_NomVen.Value     = ""
3423:         loc_oAba.txt_4c_Qtdes.Value      = 0
3424:         loc_oAba.txt_4c_CodProd.Value    = ""
3425:         loc_oAba.txt_4c_DesProd.Value    = ""
3426:         loc_oAba.txt_4c_CodCol.Value     = ""
3427:         loc_oAba.txt_4c_DesCol.Value     = ""
3428:         loc_oAba.txt_4c_Emp.Value        = ""
3429:         loc_oAba.txt_4c_Demp.Value       = ""
3430:         loc_oAba.txt_4c_AtdEnc.Value     = ""

*-- Linhas 3439 a 3514:
3439:     * AjustarBotoesPorModo - Ajusta o botao Confirmar da aba Dados conforme
3440:     * o modo atual. INCLUIR/ALTERAR: habilitado | VISUALIZAR: desabilitado
3441:     *==========================================================================
3442:     PROCEDURE AjustarBotoesPorModo()
3443:         LOCAL loc_oPagina, loc_lEditando
3444:         loc_oPagina   = THIS.pgf_4c_Paginas.Page2
3445:         *-- BUSCAR entra aqui pois o Confirmar eh quem executa a busca
3446:         *-- por exemplo (msv_procurar do legado) - ver ExecutarBuscaPorExemplo
3447:         loc_lEditando = INLIST(THIS.this_cModoAtual, "INCLUIR", "ALTERAR", "BUSCAR")
3448: 
3449:         IF PEMSTATUS(loc_oPagina, "cnt_4c_BotoesAcao", 5)
3450:             IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Confirmar", 5)
3451:                 loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Confirmar.Enabled = loc_lEditando OR (THIS.this_cModoAtual = "EXCLUIR")
3452:             ENDIF
3453:             IF PEMSTATUS(loc_oPagina.cnt_4c_BotoesAcao, "cmd_4c_Cancelar", 5)
3454:                 loc_oPagina.cnt_4c_BotoesAcao.cmd_4c_Cancelar.Enabled = .T.
3455:             ENDIF
3456:         ENDIF
3457:     ENDPROC
3458: 
3459:     *==========================================================================
3460:     * TornarControlesVisiveis - Torna todos os controles visiveis recursivamente
3461:     * REGRA: Chamar SEMPRE com parametro: THIS.TornarControlesVisiveis(loc_oPagina)
3462:     *==========================================================================
3463:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
3464:         LOCAL loc_nI, loc_oObjeto, loc_nP
3465: 
3466:         FOR loc_nI = 1 TO par_oContainer.ControlCount
3467:             loc_oObjeto = par_oContainer.Controls(loc_nI)
3468: 
3469:             IF VARTYPE(loc_oObjeto) = "O"
3470:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
3471:                     loc_oObjeto.Visible = .T.
3472:                 ENDIF
3473: 
3474:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
3475:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
3476:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
3477:                     ENDFOR
3478:                 ENDIF
3479: 
3480:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
3481:                     THIS.TornarControlesVisiveis(loc_oObjeto)
3482:                 ENDIF
3483:             ENDIF
3484:         ENDFOR
3485:     ENDPROC
3486: 
3487:     *==========================================================================
3488:     * Destroy - Libera recursos ao fechar o formulario
3489:     *==========================================================================
3490:     PROCEDURE Destroy()
3491:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
3492:             THIS.this_oBusinessObject = .NULL.
3493:         ENDIF
3494: 
3495:         IF USED("cursor_4c_Dados")
3496:             USE IN cursor_4c_Dados
3497:         ENDIF
3498: 
3499:         IF USED("cursor_4c_DescCliente")
3500:             USE IN cursor_4c_DescCliente
3501:         ENDIF
3502: 
3503:         IF USED("cursor_4c_Descricao")
3504:             USE IN cursor_4c_Descricao
3505:         ENDIF
3506: 
3507:         IF USED("cursor_4c_Gerada")
3508:             USE IN cursor_4c_Gerada
3509:         ENDIF
3510: 
3511:         DODEFAULT()
3512:     ENDPROC
3513: 
3514: ENDDEFINE


### BO (C:\4c\projeto\app\classes\sigatsacBO.prg):
*====================================================================
* sigatsacBO.prg
*
* Business Object para Cadastro de Atendimentos
* Tabela: SigCdSos
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS sigatsacBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigCdSos)
    this_nPrazocls   = 0     && prazocls  numeric(3,0)
    this_nNumos      = 0     && numos     numeric(10,0) - PK
    this_cCodClis    = ""    && codclis   char(10)
    this_cOcors      = ""    && ocors     char(40)
    this_cPubls      = ""    && publs     char(3)
    this_cClass      = ""    && class     char(20)
    this_dDtAberts   = {}    && dtaberts  datetime
    this_cHrAberts   = ""    && hraberts  char(5)
    this_cAtends     = ""    && atends    char(10)
    this_cObss       = ""    && obss      text
    this_cAtdEncs    = ""    && atdencs   char(10)
    this_dDtEncs     = {}    && dtencs    datetime
    this_cHrEncs     = ""    && hrencs    char(5)
    this_cEmps       = ""    && emps      char(3)
    this_cOperas     = ""    && operas    char(10)
    this_nTpOpes     = 0     && tpopes    numeric(1,0)
    this_cCidChaves  = ""    && cidchaves char(20)
    this_cCodDeps    = ""    && coddeps   char(10)
    this_cCodGers    = ""    && codgers   char(10)
    this_cCodVens    = ""    && codvens   char(10)
    this_cColecoes   = ""    && colecoes  char(10)
    this_cCPros      = ""    && cpros     char(14)
    this_cSubClass   = ""    && subclass  char(50)
    this_cDopes      = ""    && dopes     char(20)
    this_nNQtdes     = 0     && nqtdes    numeric(9,3)
    this_nNumes      = 0     && numes     numeric(6,0)
    this_cSubClassE  = ""    && subclasse char(50)
    this_cSubClassS  = ""    && subclasss char(50)
    this_cPriors     = ""    && priors    char(10)
    this_cRespEnv    = ""    && respenv   char(10)
    this_cDepEnv     = ""    && depenv    char(10)
    this_cCodigos    = ""    && codigos   char(15)
    this_nNumLotes   = 0     && numlotes  numeric(8,0)
    this_cMotivos    = ""    && motivos   char(10)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigCdSos"
            THIS.this_cCampoChave = "numos"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "sigatsacBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Popula cursor_4c_Dados para a grade da Pagina Lista
    * Colunas/legendas EXATAS do AddCursor + pColuna do Init legado
    * (SIGATSAC.SCX, linhas ~4081-4093): Numos, DtAberts, Cpfs, Rclis,
    * Atends, CodDeps, Class, ChkOpe, Priors, UltAtends.
    *
    * Legado (Init, modo normal): pcFiltro inicia em "1" e o SELECT so
    * devolve linha quando ?m.pcFiltro = "0" - a grade abre VAZIA de
    * proposito, esperando o usuario informar um filtro e acionar Buscar
    * (regra #35a). Sem par_cFiltro, reproduz-se isso com WHERE 1 = 0.
    *====================================================================
    PROCEDURE Buscar(par_cFiltro)
        LOCAL loc_cSQL, loc_cWhere, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        IF VARTYPE(par_cFiltro) = "C" AND !EMPTY(ALLTRIM(par_cFiltro))
            loc_cWhere = ALLTRIM(par_cFiltro)
        ELSE
            loc_cWhere = "1 = 0"
        ENDIF

        TRY
            IF USED("cursor_4c_Dados")
                USE IN cursor_4c_Dados
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT a.Numos, a.DtAberts, b.Cpfs, b.RClis AS Rclis,
                    a.Atends, a.CodDeps, a.Class,
                    SPACE(3) AS ChkOpe, a.Priors, SPACE(10) AS UltAtends
                FROM SigCdSOs a
                INNER JOIN SigCdCli b ON a.CodClis = b.Iclis
                WHERE <<loc_cWhere>>
                ORDER BY a.Numos
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")

            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao buscar atendimentos:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar:" + CHR(13) + loException.Message, "sigatsacBO.Buscar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna chave primaria para auditoria
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN TRANSFORM(THIS.this_nNumos)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega propriedades do BO a partir de cursor
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *====================================================================
    PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_nPrazocls   = TratarNulo(prazocls,  0)
                THIS.this_nNumos      = TratarNulo(numos,     0)
                THIS.this_cCodClis    = TratarNulo(codclis,   "")
                THIS.this_cOcors      = TratarNulo(ocors,     "")
                THIS.this_cPubls      = TratarNulo(publs,     "")
                THIS.this_cClass      = TratarNulo(class,     "")
                THIS.this_dDtAberts   = TratarNulo(dtaberts,  {})
                THIS.this_cHrAberts   = TratarNulo(hraberts,  "")
                THIS.this_cAtends     = TratarNulo(atends,    "")
                THIS.this_cObss       = TratarNulo(obss,      "")
                THIS.this_cAtdEncs    = TratarNulo(atdencs,   "")
                THIS.this_dDtEncs     = TratarNulo(dtencs,    {})
                THIS.this_cHrEncs     = TratarNulo(hrencs,    "")
                THIS.this_cEmps       = TratarNulo(emps,      "")
                THIS.this_cOperas     = TratarNulo(operas,    "")
                THIS.this_nTpOpes     = TratarNulo(tpopes,    0)
                THIS.this_cCidChaves  = TratarNulo(cidchaves, "")
                THIS.this_cCodDeps    = TratarNulo(coddeps,   "")
                THIS.this_cCodGers    = TratarNulo(codgers,   "")
                THIS.this_cCodVens    = TratarNulo(codvens,   "")
                THIS.this_cColecoes   = TratarNulo(colecoes,  "")
                THIS.this_cCPros      = TratarNulo(cpros,     "")
                THIS.this_cSubClass   = TratarNulo(subclass,  "")
                THIS.this_cDopes      = TratarNulo(dopes,     "")
                THIS.this_nNQtdes     = TratarNulo(nqtdes,    0)
                THIS.this_nNumes      = TratarNulo(numes,     0)
                THIS.this_cSubClassE  = TratarNulo(subclasse, "")
                THIS.this_cSubClassS  = TratarNulo(subclasss, "")
                THIS.this_cPriors     = TratarNulo(priors,    "")
                THIS.this_cRespEnv    = TratarNulo(respenv,   "")
                THIS.this_cDepEnv     = TratarNulo(depenv,    "")
                THIS.this_cCodigos    = TratarNulo(codigos,   "")
                THIS.this_nNumLotes   = TratarNulo(numlotes,  0)
                THIS.this_cMotivos    = TratarNulo(motivos,   "")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "sigatsacBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro na tabela SigCdSos
    * cidchaves (char(20) NOT NULL) recebe chave unica via fUniqueIds()
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(THIS.this_cCidChaves))
                THIS.this_cCidChaves = fUniqueIds()
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigCdSos (
                    prazocls, numos, codclis, ocors, publs, class, dtaberts, hraberts,
                    atends, obss, atdencs, dtencs, hrencs, emps, operas, tpopes,
                    cidchaves, coddeps, codgers, codvens, colecoes, cpros, subclass,
                    dopes, nqtdes, numes, subclasse, subclasss, priors, respenv,
                    depenv, codigos, numlotes, motivos
                )
                VALUES (
                    <<FormatarNumeroSQL(THIS.this_nPrazocls, 0)>>,
                    <<FormatarNumeroSQL(THIS.this_nNumos, 0)>>,
                    <<EscaparSQL(THIS.this_cCodClis)>>,
                    <<EscaparSQL(THIS.this_cOcors)>>,
                    <<EscaparSQL(THIS.this_cPubls)>>,
                    <<EscaparSQL(THIS.this_cClass)>>,
                    <<FormatarDataSQL(THIS.this_dDtAberts)>>,
                    <<EscaparSQL(THIS.this_cHrAberts)>>,
                    <<EscaparSQL(THIS.this_cAtends)>>,
                    <<EscaparSQL(THIS.this_cObss)>>,
                    <<EscaparSQL(THIS.this_cAtdEncs)>>,
                    <<FormatarDataSQL(THIS.this_dDtEncs)>>,
                    <<EscaparSQL(THIS.this_cHrEncs)>>,
                    <<EscaparSQL(THIS.this_cEmps)>>,
                    <<EscaparSQL(THIS.this_cOperas)>>,
                    <<FormatarNumeroSQL(THIS.this_nTpOpes, 0)>>,
                    <<EscaparSQL(THIS.this_cCidChaves)>>,
                    <<EscaparSQL(THIS.this_cCodDeps)>>,
                    <<EscaparSQL(THIS.this_cCodGers)>>,
                    <<EscaparSQL(THIS.this_cCodVens)>>,
                    <<EscaparSQL(THIS.this_cColecoes)>>,
                    <<EscaparSQL(THIS.this_cCPros)>>,
                    <<EscaparSQL(THIS.this_cSubClass)>>,
                    <<EscaparSQL(THIS.this_cDopes)>>,
                    <<FormatarNumeroSQL(THIS.this_nNQtdes, 3)>>,
                    <<FormatarNumeroSQL(THIS.this_nNumes, 0)>>,
                    <<EscaparSQL(THIS.this_cSubClassE)>>,
                    <<EscaparSQL(THIS.this_cSubClassS)>>,
                    <<EscaparSQL(THIS.this_cPriors)>>,
                    <<EscaparSQL(THIS.this_cRespEnv)>>,
                    <<EscaparSQL(THIS.this_cDepEnv)>>,
                    <<EscaparSQL(THIS.this_cCodigos)>>,
                    <<FormatarNumeroSQL(THIS.this_nNumLotes, 0)>>,
                    <<EscaparSQL(THIS.this_cMotivos)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir atendimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "sigatsacBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente na tabela SigCdSos
    * cidchaves NAO eh atualizado (chave gerada apenas na inclusao)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigCdSos
                SET prazocls  = <<FormatarNumeroSQL(THIS.this_nPrazocls, 0)>>,
                    codclis   = <<EscaparSQL(THIS.this_cCodClis)>>,
                    ocors     = <<EscaparSQL(THIS.this_cOcors)>>,
                    publs     = <<EscaparSQL(THIS.this_cPubls)>>,
                    class     = <<EscaparSQL(THIS.this_cClass)>>,
                    dtaberts  = <<FormatarDataSQL(THIS.this_dDtAberts)>>,
                    hraberts  = <<EscaparSQL(THIS.this_cHrAberts)>>,
                    atends    = <<EscaparSQL(THIS.this_cAtends)>>,
                    obss      = <<EscaparSQL(THIS.this_cObss)>>,
                    atdencs   = <<EscaparSQL(THIS.this_cAtdEncs)>>,
                    dtencs    = <<FormatarDataSQL(THIS.this_dDtEncs)>>,
                    hrencs    = <<EscaparSQL(THIS.this_cHrEncs)>>,
                    emps      = <<EscaparSQL(THIS.this_cEmps)>>,
                    operas    = <<EscaparSQL(THIS.this_cOperas)>>,
                    tpopes    = <<FormatarNumeroSQL(THIS.this_nTpOpes, 0)>>,
                    coddeps   = <<EscaparSQL(THIS.this_cCodDeps)>>,
                    codgers   = <<EscaparSQL(THIS.this_cCodGers)>>,
                    codvens   = <<EscaparSQL(THIS.this_cCodVens)>>,
                    colecoes  = <<EscaparSQL(THIS.this_cColecoes)>>,
                    cpros     = <<EscaparSQL(THIS.this_cCPros)>>,
                    subclass  = <<EscaparSQL(THIS.this_cSubClass)>>,
                    dopes     = <<EscaparSQL(THIS.this_cDopes)>>,
                    nqtdes    = <<FormatarNumeroSQL(THIS.this_nNQtdes, 3)>>,
                    numes     = <<FormatarNumeroSQL(THIS.this_nNumes, 0)>>,
                    subclasse = <<EscaparSQL(THIS.this_cSubClassE)>>,
                    subclasss = <<EscaparSQL(THIS.this_cSubClassS)>>,
                    priors    = <<EscaparSQL(THIS.this_cPriors)>>,
                    respenv   = <<EscaparSQL(THIS.this_cRespEnv)>>,
                    depenv    = <<EscaparSQL(THIS.this_cDepEnv)>>,
                    codigos   = <<EscaparSQL(THIS.this_cCodigos)>>,
                    numlotes  = <<FormatarNumeroSQL(THIS.this_nNumLotes, 0)>>,
                    motivos   = <<EscaparSQL(THIS.this_cMotivos)>>
                WHERE numos = <<FormatarNumeroSQL(THIS.this_nNumos, 0)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar atendimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "sigatsacBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ExecutarExclusao - Exclui registro da tabela SigCdSos pela chave numos
    *====================================================================
    PROTECTED PROCEDURE ExecutarExclusao()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "DELETE FROM SigCdSos WHERE numos = " + FormatarNumeroSQL(THIS.this_nNumos, 0)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("DELETE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao excluir atendimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao excluir:" + CHR(13) + loException.Message, "sigatsacBO.ExecutarExclusao")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * CarregarPorCodigo - Carrega registro de SigCdSos pela chave numos
    * Chamado por BtnAlterarClick/BtnVisualizarClick/BtnExcluirClick
    *====================================================================
    PROCEDURE CarregarPorCodigo(par_nCodigo)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_Carrega")
                USE IN cursor_4c_Carrega
            ENDIF

            loc_cSQL = "SELECT prazocls, numos, codclis, ocors, publs, class, dtaberts," + ;
                " hraberts, atends, obss, atdencs, dtencs, hrencs, emps, operas, tpopes," + ;
                " cidchaves, coddeps, codgers, codvens, colecoes, cpros, subclass, dopes," + ;
                " nqtdes, numes, subclasse, subclasss, priors, respenv, depenv, codigos," + ;
                " numlotes, motivos" + ;
                " FROM SigCdSos WHERE numos = " + FormatarNumeroSQL(par_nCodigo, 0)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Carrega")

            IF loc_nResultado >= 0
                IF RECCOUNT("cursor_4c_Carrega") > 0
                    loc_lSucesso = THIS.CarregarDoCursor("cursor_4c_Carrega")
                    THIS.this_lNovoRegistro = .F.
                ELSE
                    MsgAviso("Atendimento n" + CHR(227) + "o encontrado!")
                ENDIF

                IF USED("cursor_4c_Carrega")
                    USE IN cursor_4c_Carrega
                ENDIF
            ELSE
                MostrarErro("Erro ao carregar atendimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao carregar:" + CHR(13) + loException.Message, "sigatsacBO.CarregarPorCodigo")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

