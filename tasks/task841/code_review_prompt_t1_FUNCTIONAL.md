# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (4)
- [CONTAINER-VISIVEL] TornarControlesVisiveis() NAO filtra containers ocultos: CNT_4C_SOMBRA. Estes containers tem Visible=.F. mas serao forcados a Visible=.T. pelo metodo recursivo.
- [INIT-DUPLICADO] Init() chama DODEFAULT() E THIS.InicializarForm(). FormBase.Init() ja chama InicializarForm() internamente. Isso causa 'A member object with this name already exists' porque ConfigurarPageFrame/AddObject executa 2 vezes. CORRIGIR: Remover THIS.InicializarForm() do Init() - DODEFAULT() ja faz isso.
- [METODO-INEXISTENTE] Metodo 'THIS.Cls()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.Width()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigCOMM.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1428 linhas total):

*-- Linhas 1 a 105:
1: *==============================================================================
2: * FormSigCOMM.prg - Janela de Comando
3: * Form OPERACIONAL FLAT (sem PageFrame) - console de comando do sistema.
4: * Chamada: CREATEOBJECT("FormSigCOMM") + Show()
5: * Herda de: FormBase
6: *
7: * Legado (Framework\SigCOMM.SCX): BaseClass = form (GENERICO), sem PageFrame,
8: * sem Page, sem Grid e sem barra de botoes CRUD. A arvore inteira do dump
9: * (tasks\task841\SigCOMM_form_codigo_fonte.txt / layout.json) eh:
10: *
11: *   SIGCOMM (form)
12: *     +- cntSombra (container decorativo do cabecalho)
13: *     |    +- lblSombra (label) / lblTitulo (label)
14: *     +- getCommand (editbox) - onde o usuario digita o comando
15: *     +- lblCommand (label)   - "[F11] Oculta Campos e Mostra Tela"
16: *     +- lstCommand (listbox) - historico dos comandos ja executados
17: *     +- btnSair (commandbutton)
18: *
19: * Com a Fase 5/8 a arvore VISUAL do legado esta COMPLETA: cabecalho (Fase 3),
20: * lista e botao (Fase 4) e os dois campos de dados (esta fase). O que falta
21: * sao os EVENTOS (Fases 6-8), nao controle.
22: *
23: * Historico de fases:
24: *   Fase 1/8: SigCOMMBO.prg - propriedades + Init (sem tabela: o legado nao
25: *             tem SQL algum; comportamento.json -> metodosComSQL = 0).
26: *   Fase 2/8: SigCOMMBO.prg - ClassificarComando() (o "Do Case" do
27: *             getCommand.Valid legado) + os textos de mensagem
28: *             (ObterMensagemBloqueio/ObterTituloMensagem/
29: *             MontarMensagemErroExecucao) + RegistrarComandoExecutado().
30: *   Fase 3/8: FormSigCOMM.prg - estrutura base: DEFINE CLASS
31: *             FormSigCOMM AS FormBase + propriedades visuais do SCX + Init
32: *             (instancia SigCOMMBO) + InicializarForm + ConfigurarPageFrame
33: *             (cabecalho cnt_4c_Sombra/lbl_4c_LblSombra/lbl_4c_LblTitulo) +
34: *             TornarControlesVisiveis + Destroy.
35: *
36: *             Form FLAT: NENHUM pgf_4c_* eh criado aqui, porque o legado nao
37: *             tem PageFrame nem Page nenhuma - inventar um PageFrame
38: *             Lista/Dados violaria o PILAR 1 e a regra "NUNCA inventar".
39: *             O nome ConfigurarPageFrame eh mantido por convencao do
40: *             orquestrador de migracao; o que ele monta eh o cabecalho.
41: *
42: *   Fase 4/8: A superficie de LISTA deste form e o botao de acao:
43: *             ConfigurarLista (obj_4c_LstCommand, o ListBox do historico de
44: *             comandos ja executados) + ConfigurarBotoes (cmd_4c_BtnSair, o
45: *             UNICO botao do legado) + CarregarLista (o funil de carga da
46: *             lista).
47: *
48: *             A lista deste form NAO eh um Grid: o legado lista em ListBox,
49: *             e as linhas nao vem de tabela nem de cursor - entram uma a uma
50: *             por AddItem no fim do getCommand.Valid (o dump nao declara
51: *             RowSourceType, logo vale o default 0 = None, e nao existe
52: *             RowSource). Criar um grd_4c_* aqui seria inventar uma grade que
53: *             o legado nao tem (PILAR 1 + "NUNCA inventar"), e os seis botoes
54: *             CRUD (Incluir/Visualizar/Alterar/Excluir/Buscar/Encerrar)
55: *             tambem nao existem no original: esta tela nao cadastra nada, e
56: *             o unico botao do dump eh o Sair.
57: *
58: *             O ListBox e o botao sao criados DEPOIS do cabecalho (regra #11):
59: *             cmd_4c_BtnSair fica em Top = 3, DENTRO da faixa de 80px, e so
60: *             desenha por cima dela porque a faixa foi o primeiro AddObject.
61: *
62: *   Fase 5/8: ESTA FASE. Os CAMPOS do form: ConfigurarCampos
63: *             (obj_4c_GetCommand, o EditBox onde se digita o comando, e
64: *             lbl_4c_LblCommand, o label de instrucao do F11), chamado no
65: *             InicializarForm entre o cabecalho e a lista.
66: *
67: *             Sao os DOIS unicos controles de dados do legado - com eles a
68: *             superficie de campos fica COMPLETA, nao ha "segunda metade" a
69: *             deixar para outra fase. Nenhum dos dois leva ControlSource:
70: *             o dump nao declara ControlSource em objeto nenhum e esta tela
71: *             nao tem tabela nem cursor (comportamento.json: metodosComSQL =
72: *             0, totalQueries = 0) - o valor digitado eh lido direto com
73: *             .Value no getCommand.Valid. Vincular a um cursor inexistente
74: *             seria DEFEITO, nao cosmetica: o binding sobrescreveria o que o
75: *             usuario digitou.
76: *
77: *             Tambem NAO ha metodo de pagina de Dados: form FLAT, os campos sao
78: *             filhos DIRETOS da Form (como no legado) e por isso o Top vem
79: *             CRU do SCX, sem a compensacao de +29 dos forms com PageFrame
80: *             oculto.
81: *
82: *   Fase 6/8: ESTA FASE. Esta tela nao tem Page2, nao tem campo adicional e
83: *             nao tem UM UNICO lookup no legado (comportamento.json:
84: *             temLookup = .F. em TODOS os 12 metodos; analise.json:
85: *             lookups = [] e campos = []) - o generico "campos restantes e
86: *             lookups" do funil de migracao nao se aplica a este form FLAT.
87: *             O que esta fase entrega, no lugar disso, eh o equivalente
88: *             funcional que o roteiro da Fase 5 (acima) ja previa como
89: *             proximo passo: os EVENTOS dos tres controles que ja existem -
90: *             GetCommandKeyPress/ValidarComando (Valid+KeyPress legado do
91: *             getCommand, chamando THIS.this_oBusinessObject.
92: *             ClassificarComando e THIS.CarregarLista da Fase 4),
93: *             LstCommandClick/DblClick/KeyPress e BtnSairClick.
94: *
95: *             ValidarComando reproduz o "Do Case" do Valid legado
96: *             (ENCERRA/BLOQUEADO/LIMPARTELA/EXECUTAR) com TRY/CATCH no lugar
97: *             do ON ERROR original (regra #29: TRY/CATCH tem precedencia
98: *             sobre ON ERROR em qualquer ponto da pilha, logo reproduzir o
99: *             ON ERROR seria codigo morto) - CATCH chama
100: *             MontarMensagemErroExecucao(loc_oErro.ErrorNo, loc_oErro.Message),
101: *             exatamente o design que o cabecalho dessa funcao already
102: *             documenta desde a Fase 2 do SigCOMMBO.
103: *
104: *   Fase 7/8: ESTA FASE. O generico "eventos principais dos botoes" desta
105: *             fase sao, por convencao do funil de migracao, os quatro

*-- Linhas 123 a 412:
123: *             sem equivalente migrado, todos reais e todos ligados:
124: *
125: *               - Resultado + ArmarAtalhoF11 + DesarmarAtalhoF11: o
126: *                 PROCEDURE resultado legado e o trap GLOBAL de teclado
127: *                 "On Key Label F11 pcCommand.Resultado", armado no Load e
128: *                 desarmado no Unload do legado. Resultado alterna o Visible
129: *                 de lblCommand/getCommand/lstCommand (os tres existem desde
130: *                 a Fase 5, logo o trap tem alvo valido) para descobrir a
131: *                 saida dos comandos ja executados. O par PUSH KEY CLEAR /
132: *                 POP KEY fica balanceado pela property this_lAtalhoArmado, e
133: *                 o Destroy chama o desarme - nenhum F11 sobrevive ao form.
134: *                 pcCommand do legado vira go_4c_JanelaComando (PILAR 3).
135: *
136: *               - Resize: o PROCEDURE Resize legado, que reflui getCommand/
137: *                 lstCommand/lblCommand para a metade direita da janela
138: *                 (form Sizable, BorderStyle = 2). O reflow horizontal eh
139: *                 transcrito literal; os termos verticais e o
140: *                 reposicionamento do btnSair sao defeito HERDADO do SCX
141: *                 (jogam lista e botao FORA da area visivel ja no tamanho de
142: *                 projeto, onde seriam recortados em silencio - regras
143: *                 #28/#30) e por isso vem corrigidos, com os numeros medidos
144: *                 registrados no comentario do proprio metodo.
145: *
146: *               - TratarErroComando: o PROCEDURE erro legado do form, que o
147: *                 legado expoe pela global pcCommand. Passa a ser o ponto
148: *                 UNICO de exibicao da falha de um comando macro-executado -
149: *                 o CATCH do ValidarComando (Fase 6), que antes chamava
150: *                 MsgErro(MontarMensagemErroExecucao(...)) direto, agora
151: *                 delega para ele.
152: *
153: *             Com isso os 12 metodos/eventos do dump legado estao TODOS
154: *             portados: erro, resultado, Load, Resize, Unload e Init do form,
155: *             Click/DblClick/KeyPress do lstCommand, KeyPress/Valid do
156: *             getCommand e Click do btnSair.
157: *
158: *   Fase 8/8: ESTA FASE. Consolidacao: os blocos que o legado REPETE inline
159: *             em varios metodos passam a ter um FUNIL unico, e os caminhos de
160: *             evento das Fases 6-7 passam a usa-lo.
161: *
162: *               - FormParaBO / BOParaForm: a transferencia campo <-> BO. Nao
163: *                 sao convencao vazia de Page2 aqui: esta tela tem UM campo
164: *                 editavel (obj_4c_GetCommand) e ele eh o que ALIMENTA a
165: *                 operacao, e o SigCOMMBO (Fase 1) ja declara a property
166: *                 this_cComando exatamente para isso. O bloco JA existia no
167: *                 legado - "lcCom = This.Value" no topo do getCommand.Valid e
168: *                 "ThisForm.getCommand.Value = This.Value" no lstCommand.Click
169: *                 -, apenas sem nome e espalhado inline. FormParaBO devolve
170: *                 .F. quando o campo esta vazio, que eh o guard
171: *                 "If Not Empty(This.Value)" do Valid legado.
172: *
173: *               - LimparCampos: o "This.Value = []" que o legado repete em
174: *                 TRES pontos (ESC do KeyPress, fim do ramo que executou e
175: *                 caminho de campo vazio). Zera a property do BO ANTES de
176: *                 repintar - limpar so o controle deixaria this_cComando com o
177: *                 texto antigo, e um Enter em campo vazio reexecutaria o
178: *                 comando anterior.
179: *
180: *               - AlternarVisibilidadeCampos: as tres linhas de Visible que o
181: *                 legado repete no getCommand.Valid e no PROCEDURE resultado.
182: *                 Alem de remover a duplicacao, fecha um defeito real do
183: *                 migrado: o religa-lista dependia de o CarregarLista ter dado
184: *                 certo, entao uma excecao ali deixava a lista INVISIVEL pelo
185: *                 resto da vida do form, sem erro na tela.
186: *
187: *             O que esta fase NAO entrega, e por que:
188: *               Btn(Salvar|Cancelar|Buscar|Encerrar)Click, HabilitarCampos e
189: *             AjustarBotoesPorModo sao convencao do frmcadastro - par
190: *             Page1(Lista)/Page2(Dados) com modo INCLUIR/ALTERAR/VISUALIZAR/
191: *             EXCLUIR. Este legado herda de "form" PURO, nao tem Page nenhuma,
192: *             nao tem variavel de modo, nao grava em tabela alguma
193: *             (comportamento.json: metodosComSQL = 0) e tem UM UNICO
194: *             CommandButton no SCX inteiro - o btnSair, cujo Click eh
195: *             "ThisForm.Release" e nada mais, ja portado na Fase 6
196: *             (BtnSairClick) e que eh TAMBEM o caminho de abandono da tela,
197: *             por ser o botao Cancel = .T. do form. Criar esses metodos seria
198: *             inventar botoes e modos que o original nao possui (PILAR 1 +
199: *             "NUNCA inventar") ou escrever metodo vazio (proibido pela regra
200: *             de completude). HabilitarCampos em particular MENTIRIA: nao ha
201: *             UM Enabled no dump deste form - o que o legado alterna eh
202: *             Visible, e o funil correspondente leva o nome do que faz.
203: *
204: * Mapeamento de nomes (tasks\task841\mapeamento.json - PILAR 3):
205: *   SIGCOMM                      -> FormSigCOMM (Form)
206: *   SIGCOMM.cntSombra            -> cnt_4c_Sombra
207: *   SIGCOMM.cntSombra.lblSombra  -> lbl_4c_LblSombra
208: *   SIGCOMM.cntSombra.lblTitulo  -> lbl_4c_LblTitulo
209: *   SIGCOMM.getCommand           -> obj_4c_GetCommand
210: *   SIGCOMM.lblCommand           -> lbl_4c_LblCommand
211: *   SIGCOMM.lstCommand           -> obj_4c_LstCommand
212: *   SIGCOMM.btnSair              -> cmd_4c_BtnSair
213: *==============================================================================
214: DEFINE CLASS FormSigCOMM AS FormBase
215: 
216:     *--------------------------------------------------------------------------
217:     * Propriedades visuais (PILAR 1 - valores do SCX legado SIGCOMM)
218:     *
219:     * WindowType: o SCX herda de "form" PURO e por isso vale o default do
220:     * baseclass, 0 = MODELESS. Transcrever esse 0 QUEBRARIA a tela: o menu.prg
221:     * abre o form com CREATEOBJECT numa variavel LOCAL + Show(), e com
222:     * WindowType = 0 o Show() retorna na hora, a variavel sai de escopo, a
223:     * ultima referencia cai e o form eh DESTRUIDO - o dialogo pisca e some,
224:     * sem erro e sem log. Usa-se o canonico do projeto WindowType = 1 +
225:     * ShowWindow = 1.
226:     *
227:     * TitleBar = 0 eh declarado no dump e por isso SE transcreve. Closable,
228:     * MaxButton e MinButton NAO sao declarados no dump, entao NAO sao
229:     * inventados aqui: sem barra de titulo os botoes nao desenham, mas
230:     * Closable segue .T. e o Alt+F4 continua funcionando - que eh o
231:     * comportamento do legado (e nesta tela o Alt+F4 nao grava nada).
232:     *--------------------------------------------------------------------------
233:     this_cMensagemErro = ""
234:     Width       = 712
235:     Height      = 474
236:     MinWidth    = 400
237:     MinHeight   = 200
238:     AutoCenter  = .T.
239:     BorderStyle = 2                      && Sizable (o legado tem Resize)
240:     TitleBar    = 0
241:     WindowType  = 1
242:     ShowWindow  = 1
243:     BackColor   = RGB(255, 255, 255)
244:     FontName    = "Verdana"
245:     FontSize    = 8
246:     Caption     = "Janela de Comando"
247: 
248:     *--------------------------------------------------------------------------
249:     * this_lAtalhoArmado - Estado do par PUSH KEY CLEAR / POP KEY do atalho
250:     * global F11 (legado: Load arma, Unload desarma). ArmarAtalhoF11 so empilha
251:     * quando esta .F. e DesarmarAtalhoF11 so desempilha quando esta .T., de modo
252:     * que o par nunca fique desbalanceado - PUSH sem POP vaza a pilha de teclado
253:     * para o resto da sessao, e POP sem PUSH restaura estado alheio.
254:     *--------------------------------------------------------------------------
255:     this_lAtalhoArmado = .F.
256: 
257:     *--------------------------------------------------------------------------
258:     * Init - Cria o Business Object (Fases 1-2) ANTES de montar a parte
259:     * visual, e so entao delega para FormBase.Init via DODEFAULT(), que eh
260:     *
261:     * RETURN unico, FORA do TRY/CATCH (regra #1 do CLAUDE.md).
262:     *--------------------------------------------------------------------------
263:     PROCEDURE Init()
264:         LOCAL loc_lSucesso, loc_oErro
265:         loc_lSucesso = .F.
266: 
267:         TRY
268:             THIS.this_oBusinessObject = CREATEOBJECT("SigCOMMBO")
269: 
270:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
271:                 MsgErro("Erro ao criar SigCOMMBO." + CHR(13) + ;
272:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), ;
273:                     "FormSigCOMM.Init")
274:             ELSE
275:                 *-- DODEFAULT() dispara FormBase.Init() -> THIS.InicializarForm()
276:                 loc_lSucesso = DODEFAULT()
277:             ENDIF
278:         CATCH TO loc_oErro
279:             THIS.this_cMensagemErro = loc_oErro.Message
280:             MsgErro(loc_oErro.Message + CHR(13) + ;
281:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
282:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.Init")
283:         ENDTRY
284: 
285:         RETURN loc_lSucesso
286:     ENDPROC
287: 
288:     *--------------------------------------------------------------------------
289:     * InicializarForm - Monta a estrutura visual base do form.
290:     * Chamado por FormBase.Init() atraves do DODEFAULT() do Init acima.
291:     *
292:     * DEVE retornar .T. em caso de sucesso: FormBase.Init() cancela a criacao
293:     * do form (RETURN .F.) quando este hook devolve .F.
294:     *--------------------------------------------------------------------------
295:     PROTECTED PROCEDURE InicializarForm()
296:         LOCAL loc_lSucesso, loc_oErro
297:         loc_lSucesso = .F.
298: 
299:         TRY
300:             *-- Fundo da tela: imagem do Framework Fortyus legado
301:             *-- (SCX: Picture = ..\framework\imagens\new_background.jpg).
302:             *-- Caminho SEMPRE por gc_4c_CaminhoFramework - nunca reconstruido
303:             *-- a partir de gc_4c_CaminhoBase.
304:             THIS.Picture = gc_4c_CaminhoFramework + "imagens\new_background.jpg"
305: 
306:             *-- Cabecalho (cntSombra): unico elemento estrutural deste form FLAT
307:             THIS.ConfigurarPageFrame()
308: 
309:             *-- Campos de entrada (EditBox do comando + o label de instrucao).
310:             *-- Depois do cabecalho e ANTES da lista/botao, reproduzindo a
311:             *-- ordem de tabulacao do legado (getCommand TabIndex = 1,
312:             *-- lstCommand 2, lblCommand 3).
313:             THIS.ConfigurarCampos()
314: 
315:             *-- Lista (ListBox do historico) e botao de acao. Nesta ordem, e
316:             *-- SEMPRE depois do cabecalho: o botao fica dentro da area da
317:             *-- faixa e precisa ser criado por ultimo para desenhar por cima.
318:             THIS.ConfigurarLista()
319:             THIS.ConfigurarBotoes()
320: 
321:             *-- AddObject cria os controles com Visible = .F.
322:             THIS.TornarControlesVisiveis(THIS)
323: 
324:             *-- Atalho GLOBAL F11 -> THIS.Resultado (legado: PROCEDURE Load).
325:             *-- Armado por ULTIMO, com os tres controles que o Resultado
326:             *-- oculta/reexibe ja criados - assim o primeiro F11 ja tem alvo
327:             *-- valido. O Destroy desarma pelo caminho de volta.
328:             THIS.ArmarAtalhoF11()
329: 
330:             loc_lSucesso = .T.
331:         CATCH TO loc_oErro
332:             THIS.this_cMensagemErro = loc_oErro.Message
333:             MsgErro(loc_oErro.Message + CHR(13) + ;
334:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
335:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.InicializarForm")
336:         ENDTRY
337: 
338:         RETURN loc_lSucesso
339:     ENDPROC
340: 
341:     *--------------------------------------------------------------------------
342:     * ConfigurarPageFrame - Monta o cabecalho do form (cnt_4c_Sombra + os dois
343:     * labels sobrepostos que produzem o efeito de sombra do titulo).
344:     *
345:     * Form OPERACIONAL FLAT: o legado NAO tem PageFrame nem Page nenhuma -
346:     * todos os controles sao filhos DIRETOS do form. Nenhum AddObject de
347:     * pgf_4c_* eh feito aqui, e por isso tambem NAO ha a compensacao de +29 no
348:     * Top que os forms com PageFrame oculto (Top = -29) exigem. O nome do
349:     * metodo eh convencao do orquestrador de migracao.
350:     *
351:     * Larguras: o dump declara cntSombra.Width = 800 e os labels com
352:     * Width = 769, ambos MAIORES que o proprio form (Width = 712) - artefato
353:     * do Form Designer (container desenhado mais largo que a janela). Copiar
354:     * os literais faria o container e os labels extrapolarem a area visivel e
355:     * serem RECORTADOS, cortando o titulo no meio. Usa-se o responsivo
356:     * THIS.Width no container e THIS.Width - 20 nos labels (preservando a
357:     * margem de 10px a esquerda que o dump declara em Left).
358:     *
359:     * Top/Left do container: o dump traz Top = -1 / Left = -2 (sobreposicao de
360:     * 1-2px para esconder a borda, no Form Designer). Usa-se 0/0, o canonico
361:     * do projeto para cabecalho de form FLAT, evitando que a faixa caia fora
362:     * da area do pai (onde seria recortada).
363:     *
364:     * Caption dos dois labels: o Init legado faz
365:     *   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
366:     *   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
367:     * ou seja, o texto vem do Caption do FORM em runtime ("Janela de
368:     * Comando") - o "Cadastro de Testes" que esta no dump eh so o valor de
369:     * design, sobrescrito no Init. Transcreve-se o comportamento, nao o
370:     * literal de design.
371:     *--------------------------------------------------------------------------
372:     PROTECTED PROCEDURE ConfigurarPageFrame()
373:         LOCAL loc_oCab, loc_oErro
374: 
375:         TRY
376:             THIS.AddObject("cnt_4c_Sombra", "Container")
377:             loc_oCab = THIS.cnt_4c_Sombra
378:             WITH loc_oCab
379:                 .Top           = 0
380:                 .Left          = 0
381:                 .Width         = THIS.Width
382:                 .Height        = 80
383:                 .BorderWidth   = 0
384:                 .BackStyle     = 1
385:                 .BackColor     = RGB(100, 100, 100)
386:                 .SpecialEffect = 0
387:             ENDWITH
388: 
389:             *-- Labels adicionados FORA do WITH do container: AddObject dentro
390:             *-- de WITH seguido de WITH aninhado relativo faz o VFP9 ignorar
391:             *-- as propriedades em SILENCIO (label invisivel na tela).
392:             loc_oCab.AddObject("lbl_4c_LblSombra", "Label")
393:             WITH loc_oCab.lbl_4c_LblSombra
394:                 .FontBold      = .T.
395:                 .FontName      = "Tahoma"
396:                 .FontSize      = 18
397:                 .FontUnderline = .F.
398:                 .WordWrap      = .T.
399:                 *-- AutoSize = .F. EXPLICITO: com WordWrap = .T. o AutoSize
400:                 *-- DESCARTA a Height e colapsa o label para uma linha.
401:                 .AutoSize      = .F.
402:                 .Alignment     = 0
403:                 .BackStyle     = 0
404:                 .Top           = 18
405:                 .Left          = 10
406:                 .Width         = THIS.Width - 20
407:                 .Height        = 40
408:                 .ForeColor     = RGB(0, 0, 0)
409:                 .Caption       = THIS.Caption
410:             ENDWITH
411: 
412:             loc_oCab.AddObject("lbl_4c_LblTitulo", "Label")

*-- Linhas 432 a 1310:
432:         CATCH TO loc_oErro
433:             MsgErro(loc_oErro.Message + CHR(13) + ;
434:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
435:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.ConfigurarPageFrame")
436:         ENDTRY
437:     ENDPROC
438: 
439:     *--------------------------------------------------------------------------
440:     * ConfigurarCampos - Cria os CAMPOS da tela: obj_4c_GetCommand (o EditBox
441:     * onde o usuario digita o comando - legado SIGCOMM.getCommand) e
442:     * lbl_4c_LblCommand (o label de instrucao do F11 - legado
443:     * SIGCOMM.lblCommand).
444:     *
445:     * Sao os DOIS unicos controles de dados do legado, e com eles a superficie
446:     * de campos deste form fica COMPLETA - nao ha metade a deixar para depois.
447:     * A arvore do dump tem 9 objetos: Dataenvironment, a Form, o cabecalho
448:     * (cntSombra + lblSombra + lblTitulo, Fase 3), o ListBox do historico e o
449:     * botao Sair (Fase 4), e estes dois.
450:     *
451:     * Form FLAT: NAO existe Page2 de Dados, logo nao existe metodo de pagina
452:     * de Dados - os campos sao filhos DIRETOS do form, como no legado, e por
453:     * isso o Top vem CRU do SCX, sem a compensacao de +29 que os forms com
454:     * PageFrame oculto (Top = -29) exigem. Inventar uma pagina de dados para
455:     * hospedar estes dois controles violaria o PILAR 1 e a regra "NUNCA
456:     * inventar".
457:     *
458:     * SEM ControlSource, de proposito: o legado NAO vincula estes controles a
459:     * tabela nem a cursor - o dump nao declara ControlSource em nenhum objeto,
460:     * e esta tela nao tem SQL algum (comportamento.json: metodosComSQL = 0,
461:     * totalQueries = 0; por isso o SigCOMMBO das Fases 1-2 nao tem tabela). O
462:     * valor digitado eh lido direto com .Value no getCommand.Valid. Apontar o
463:     * campo para um cursor inexistente nao seria cosmetica e sim DEFEITO: o
464:     * ControlSource sobrescreveria o que o usuario digitou.
465:     *
466:     * Geometria, fonte e cores transcritas do dump (PILAR 1).
467:     *--------------------------------------------------------------------------
468:     PROTECTED PROCEDURE ConfigurarCampos()
469:         LOCAL loc_oErro
470: 
471:         TRY
472:             *-- EditBox do comando (TabIndex = 1: primeiro campo do legado).
473:             *-- Height = 100 eh DECLARADO no dump, entao se transcreve - nao
474:             *-- se usa a altura da classe (regra #54 vale para o caso oposto,
475:             *-- quando o SCX NAO declara Height).
476:             THIS.AddObject("obj_4c_GetCommand", "EditBox")
477:             WITH THIS.obj_4c_GetCommand
478:                 .FontName      = "Tahoma"
479:                 .FontSize      = 8
480:                 .Top           = 83
481:                 .Left          = 345
482:                 .Width         = 290
483:                 .Height        = 100
484:                 .SpecialEffect = 1
485:                 .BorderColor   = RGB(100, 100, 100)
486:                 .TabIndex      = 1
487:                 *-- Valor inicial CARACTERE: o controle nao tem ControlSource,
488:                 *-- logo o tipo do .Value vem do que for atribuido aqui. O
489:                 *-- legado limpa o campo com This.Value = [] (string vazia).
490:                 .Value         = ""
491:             ENDWITH
492: 
493:             *-- BINDEVENT "Valid" NAO funciona de forma confiavel em EditBox
494:             *-- (mesma restricao de TextBox - regras #3/#47). O Valid legado
495:             *-- so age quando Lastkey() = 13, ou seja, so quando o Enter
496:             *-- disparou o evento - por isso o equivalente migrado inteiro
497:             *-- mora no KeyPress(13), com NODEFAULT suprimindo o Valid nativo.
498:             BINDEVENT(THIS.obj_4c_GetCommand, "KeyPress", THIS, "GetCommandKeyPress")
499: 
500:             *-- Label de instrucao do atalho F11. O dump declara
501:             *-- AutoSize = .T., mas AutoSize eh NO-OP em Label criado por
502:             *-- AddObject (medido: a Width fica nos 100 do default, e com
503:             *-- WordWrap ele ainda DESCARTA a Height e corta o texto). Por
504:             *-- isso AutoSize = .F. EXPLICITO + Width/Height transcritos do
505:             *-- SCX (199x15) - numeros que JA SAO o auto-size calculado pelo
506:             *-- Form Designer, logo fixa-los eh reproducao fiel (regra #23).
507:             *--
508:             *-- Alignment e WordWrap NAO sao atribuidos: o dump nao declara
509:             *-- nenhum dos dois neste label (classe label pura = Alignment 0,
510:             *-- texto a partir da esquerda, uma linha so). ForeColor 90,90,90
511:             *-- vem do dump e eh o canonico de label de dados - NUNCA branco,
512:             *-- que seria invisivel sobre o fundo claro do form.
513:             THIS.AddObject("lbl_4c_LblCommand", "Label")
514:             WITH THIS.lbl_4c_LblCommand
515:                 .FontBold  = .T.
516:                 .FontName  = "Tahoma"
517:                 .FontSize  = 8
518:                 .AutoSize  = .F.
519:                 .BackStyle = 0
520:                 .Top       = 188
521:                 .Left      = 345
522:                 .Width     = 199
523:                 .Height    = 15
524:                 *-- TabIndex do dump. VFP9 RENUMERA os irmaos a cada
525:                 *-- atribuicao, entao o 3 nao sobrevive: medido apos o Init
526:                 *-- completo, o resultado eh getCommand = 1, lstCommand = 2,
527:                 *-- este label = 4 e btnSair = 5. O que importa eh a ORDEM
528:                 *-- RELATIVA, que fica identica a do legado - e este Label nem
529:                 *-- tem TabStop (medido: PEMSTATUS devolve .F. para TabStop em
530:                 *-- Label), logo nunca recebe foco. NAO "corrigir" o numero.
531:                 .TabIndex  = 3
532:                 .ForeColor = RGB(90, 90, 90)
533:                 .Caption   = "[F11] Oculta Campos e Mostra Tela"
534:             ENDWITH
535:         CATCH TO loc_oErro
536:             MsgErro(loc_oErro.Message + CHR(13) + ;
537:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
538:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.ConfigurarCampos")
539:         ENDTRY
540:     ENDPROC
541: 
542:     *--------------------------------------------------------------------------
543:     * ConfigurarLista - Cria a superficie de LISTA da tela: obj_4c_LstCommand,
544:     * o ListBox com o historico dos comandos ja executados nesta sessao
545:     * (legado SIGCOMM.lstCommand).
546:     *
547:     * NAO eh um Grid, e nao ha o que converter para Grid: o legado nao liga
548:     * este controle a tabela, cursor nem array. O dump nao declara
549:     * RowSourceType (default 0 = None) e nao declara RowSource - as linhas
550:     * entram uma a uma por AddItem, no fim do getCommand.Valid, com o texto do
551:     * comando que acabou de ser executado. Por isso tambem nao existe SQL
552:     * nenhum atras desta lista (comportamento.json: metodosComSQL = 0,
553:     * totalQueries = 0) e o SigCOMMBO das Fases 1-2 nao tem tabela.
554:     *
555:     * Geometria e fonte transcritas do dump (PILAR 1). ForeColor/BackColor NAO
556:     * sao atribuidos: ListBox nao tem essas propriedades em VFP9 (regra #33) -
557:     * as cores de item sao ItemForeColor/ItemBackColor, e o dump nao as
558:     * declara, entao ficam no default do framework.
559:     *--------------------------------------------------------------------------
560:     PROTECTED PROCEDURE ConfigurarLista()
561:         LOCAL loc_oErro
562: 
563:         TRY
564:             THIS.AddObject("obj_4c_LstCommand", "ListBox")
565:             WITH THIS.obj_4c_LstCommand
566:                 .FontName      = "Tahoma"
567:                 .FontSize      = 8
568:                 .Top           = 207
569:                 .Left          = 345
570:                 .Width         = 290
571:                 .Height        = 261
572:                 .SpecialEffect = 1
573:                 .BorderColor   = RGB(100, 100, 100)
574:                 .TabIndex      = 2
575:                 *-- Origem das linhas: nenhuma. O historico eh alimentado em
576:                 *-- runtime por CarregarLista() -> AddItem, como no legado.
577:                 .RowSourceType = 0
578:                 .RowSource     = ""
579:             ENDWITH
580: 
581:             *-- Legado: Click reescreve o getCommand com o item escolhido e
582:             *-- devolve o foco a ele; DblClick delega para Click; KeyPress(13)
583:             *-- tambem delega para Click (selecionar com Enter, nao so mouse).
584:             BINDEVENT(THIS.obj_4c_LstCommand, "Click",     THIS, "LstCommandClick")
585:             BINDEVENT(THIS.obj_4c_LstCommand, "DblClick",  THIS, "LstCommandDblClick")
586:             BINDEVENT(THIS.obj_4c_LstCommand, "KeyPress",  THIS, "LstCommandKeyPress")
587:         CATCH TO loc_oErro
588:             MsgErro(loc_oErro.Message + CHR(13) + ;
589:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
590:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.ConfigurarLista")
591:         ENDTRY
592:     ENDPROC
593: 
594:     *--------------------------------------------------------------------------
595:     * ConfigurarBotoes - Cria o botao de acao da tela.
596:     *
597:     * O legado tem UM unico CommandButton (SIGCOMM.btnSair) e nenhum
598:     * CommandGroup: nao ha barra de botoes CRUD a reproduzir, porque esta tela
599:     * nao inclui, altera, exclui nem busca registro algum. Acrescentar
600:     * Incluir/Visualizar/Alterar/Excluir/Buscar aqui seria inventar interface
601:     * que o original nao possui.
602:     *
603:     * Propriedades transcritas do dump, inclusive Cancel = .T. (o ESC fecha a
604:     * janela) e Themes = .F. - que eh o valor do legado e o canonico do
605:     * projeto para botao com Picture: medido no VFP9, Themes = .T. faz o VFP
606:     * pintar o gradiente cinza do tema e IGNORAR o BackColor branco, e NAO
607:     * resolve icone em botao desabilitado.
608:     *
609:     * O Caption "\<Sair" mantem o marcador de tecla de acesso do legado (Alt+S).
610:     * O Click fica para a fase de eventos.
611:     *--------------------------------------------------------------------------
612:     PROTECTED PROCEDURE ConfigurarBotoes()
613:         LOCAL loc_oErro
614: 
615:         TRY
616:             THIS.AddObject("cmd_4c_BtnSair", "CommandButton")
617:             WITH THIS.cmd_4c_BtnSair
618:                 .Top        = 3
619:                 .Left       = 637
620:                 .Width      = 75
621:                 .Height     = 75
622:                 .FontName   = "Comic Sans MS"
623:                 .FontSize   = 8
624:                 .FontBold   = .T.
625:                 .FontItalic = .T.
626:                 .Caption    = "\<Sair"
627:                 .ForeColor  = RGB(90, 90, 90)
628:                 .BackColor  = RGB(255, 255, 255)
629:                 .Themes           = .T.
630:                 .Cancel     = .T.
631:                 *-- Icone transcrito do dump (..\framework\imagens\
632:                 *-- cadastro_sair_60.jpg), resolvido por gc_4c_CaminhoIcones -
633:                 *-- nunca reconstruido a partir de gc_4c_CaminhoBase. Arquivo
634:                 *-- conferido em vbmp\ (regra #25: .Picture inexistente falha
635:                 *-- em silencio, sem erro e sem icone).
636:                 .Picture    = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
637:             ENDWITH
638: 
639:             BINDEVENT(THIS.cmd_4c_BtnSair, "Click", THIS, "BtnSairClick")
640:         CATCH TO loc_oErro
641:             MsgErro(loc_oErro.Message + CHR(13) + ;
642:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
643:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.ConfigurarBotoes")
644:         ENDTRY
645:     ENDPROC
646: 
647:     *--------------------------------------------------------------------------
648:     * CarregarLista - FUNIL UNICO de carga da lista de historico.
649:     *
650:     * Reproduz o bloco que o legado executa no fim do getCommand.Valid, depois
651:     * de o comando ter sido efetivamente executado:
652:     *
653:     *   With ThisForm.lstCommand
654:     *       .AddItem(This.Value)
655:     *       .ListIndex = .ListCount
656:     *       .Visible = .t.
657:     *   EndWith
658:     *
659:     * Fica num metodo unico porque TODO caminho que alimenta a lista tem de
660:     * repintar a lista: popular o controle sem reposicionar o item corrente e
661:     * sem Refresh deixa a tela parecendo que o comando nao foi executado
662:     * (regra #21). O .Visible = .T. tambem eh do legado - o Valid ESCONDE a
663:     * lista antes de executar o comando (para o console aparecer) e a religa
664:     * aqui; sem isso a lista nao volta depois do primeiro comando.
665:     *
666:     * Chamado com o comando executado acrescenta a linha; chamado sem
667:     * argumento (ou com string vazia) apenas repinta - eh assim que as fases
668:     * de evento o usam depois de ocultar/reexibir os campos pelo F11. PCOUNT()
669:     * eh obrigatorio: parametro omitido chega como Logico .F., e ALLTRIM(.F.)
670:     * estouraria erro 11.
671:     *
672:     * PUBLIC (sem PROTECTED) de proposito: os handlers de evento das fases
673:     * seguintes e o harness de teste chamam este metodo de FORA da classe, e
674:     * PROTECTED falharia em runtime com "Property CARREGARLISTA is not found"
675:     * (regras #3 e #51).
676:     *--------------------------------------------------------------------------
677:     PROCEDURE CarregarLista(par_cComando)
678:         LOCAL loc_cComando, loc_lSucesso, loc_oErro
679:         loc_lSucesso = .F.
680:         loc_cComando = ""
681: 
682:         TRY
683:             IF PCOUNT() >= 1 AND VARTYPE(par_cComando) = "C"
684:                 loc_cComando = ALLTRIM(par_cComando)
685:             ENDIF
686: 
687:             WITH THIS.obj_4c_LstCommand
688:                 IF !EMPTY(loc_cComando)
689:                     .AddItem(loc_cComando)
690:                 ENDIF
691: 
692:                 *-- Legado: .ListIndex = .ListCount (a ultima linha fica
693:                 *-- selecionada, como o Go Top de uma grade). ListCount = 0
694:                 *-- recusa ListIndex, por isso o guard.
695:                 IF .ListCount > 0
696:                     .ListIndex = .ListCount
697:                 ENDIF
698: 
699:                 .Visible = .T.
700:                 .Refresh()
701:             ENDWITH
702: 
703:             loc_lSucesso = .T.
704:         CATCH TO loc_oErro
705:             MsgErro(loc_oErro.Message + CHR(13) + ;
706:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
707:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.CarregarLista")
708:         ENDTRY
709: 
710:         RETURN loc_lSucesso
711:     ENDPROC
712: 
713:     *--------------------------------------------------------------------------
714:     * GetCommandKeyPress - Equivalente ao KeyPress legado de SIGCOMM.getCommand.
715:     *
716:     *   If (nkeyCode = 27) / This.Value = [] / EndIf
717:     *   If (nkeyCode = 13) / NoDefault / This.Valid / EndIf
718:     *
719:     * PUBLIC (sem PROTECTED): metodo ligado por BINDEVENT precisa ser PUBLIC
720:     * (regra #3) - PROTECTED falha em SILENCIO no bind.
721:     *--------------------------------------------------------------------------
722:     PROCEDURE GetCommandKeyPress(par_nKeyCode, par_nShiftAltCtrl)
723:         IF par_nKeyCode = 27
724:             *-- Legado: This.Value = []. Pelo funil, para a property do BO ser
725:             *-- zerada junto com o controle (ver LimparCampos).
726:             THIS.LimparCampos()
727:         ENDIF
728: 
729:         IF par_nKeyCode = 13
730:             NODEFAULT
731:             THIS.ValidarComando()
732:         ENDIF
733:     ENDPROC
734: 
735:     *--------------------------------------------------------------------------
736:     * ValidarComando - Equivalente ao PROCEDURE Valid legado de
737:     * SIGCOMM.getCommand. So eh chamado pelo KeyPress(13) acima (NODEFAULT
738:     * suprime o Valid nativo do EditBox), o que ja satisfaz o guard legado
739:     * "Lastkey() = 13" sem precisar repeti-lo aqui.
740:     *
741:     * Classificacao delegada a THIS.this_oBusinessObject.ClassificarComando
742:     * (Fase 2), que replica o "Do Case" original na mesma ordem:
743:     *   ENCERRA    -> ThisForm.Release
744:     *   BLOQUEADO  -> aviso, NAO executa (CLEAR/CLOSE com mais de 5 chars)
745:     *   LIMPARTELA -> ThisForm.Cls() no lugar de macro-executar
746:     *   EXECUTAR   -> macro-executa o texto digitado (Otherwise)
747:     *
748:     * Tratamento de erro da macro-execucao: o legado salva o ON ERROR
749:     * corrente, arma um ON ERROR que exibe MessageBox, executa "&lcCom" e
750:     * restaura o ON ERROR salvo. TRY/CATCH tem PRECEDENCIA sobre ON ERROR em
751:     * qualquer ponto da pilha (regra #29) - reproduzir o ON ERROR aqui seria
752:     * ignorado de qualquer forma. Em vez disso, o macro-executa fica dentro
753:     * de um TRY/CATCH que chama THIS.this_oBusinessObject.
754:     * MontarMensagemErroExecucao(loc_oErro.ErrorNo, loc_oErro.Message) - a
755:     * mesma mensagem do legado, com o numero/texto do erro JA capturados
756:     * pelo CATCH (que eh exatamente o design documentado no cabecalho dessa
757:     * funcao no SigCOMMBO, Fase 2).
758:     *
759:     * "Set Talk Window SigComm" do legado NAO eh transcrito: nao existe
760:     * DEFINE WINDOW SigComm (nem equivalente) no sistema novo, e chamar SET
761:     * TALK WINDOW para uma janela nao definida estoura "Window SIGCOMM is
762:     * not defined" - pior do que a UX que a linha pretendia (so definir ONDE
763:     * o eco de SET TALK aparece, nao SE ele aparece). SET TALK/SET CONSOLE
764:     * continuam ON durante a macro-execucao (regra que de fato importa: sem
765:     * eles o resultado dos comandos digitados nao aparece na tela).
766:     *--------------------------------------------------------------------------
767:     PROCEDURE ValidarComando()
768:         LOCAL loc_cComando, loc_cTipo, loc_lEncerra, loc_oErro
769: 
770:         *-- Guard do legado ("If Not Empty(This.Value) ..."), agora num ponto
771:         *-- unico: o FormParaBO transfere o campo para a property do BO e
772:         *-- devolve .F. quando nao havia o que transferir. No legado o caminho
773:         *-- de campo vazio cai no "Clear TypeaHead / This.Value = [] /
774:         *-- ThisForm.Refresh" do fim do Valid - reproduzido aqui pelo
775:         *-- LimparCampos + Refresh.
776:         IF !THIS.FormParaBO()
777:             THIS.LimparCampos()
778:             THIS.Refresh()
779:             RETURN
780:         ENDIF
781: 
782:         loc_cComando = THIS.this_oBusinessObject.this_cComando
783:         loc_cTipo    = THIS.this_oBusinessObject.ClassificarComando(loc_cComando)
784:         loc_lEncerra = (loc_cTipo = "ENCERRA")
785: 
786:         DO CASE
787:             CASE loc_lEncerra
788:                 *-- Legado: ThisForm.Release. O RETURN unico fica no FIM do
789:                 *-- metodo (regra #1) - a flag loc_lEncerra pula o resto.
790:                 THIS.Release()
791: 
792:             CASE loc_cTipo = "BLOQUEADO"
793:                 MsgAviso(THIS.this_oBusinessObject.ObterMensagemBloqueio(), ;
794:                     THIS.this_oBusinessObject.ObterTituloMensagem())
795: 
796:             OTHERWISE
797:                 *-- Esconde os tres controles de dados para descobrir a area
798:                 *-- onde o VFP escreve a saida do comando (SET TALK/CONSOLE).
799:                 THIS.AlternarVisibilidadeCampos(.F.)
800: 
801:                 *-- TRY em volta de TUDO o que roda com os campos escondidos:
802:                 *-- excecao aqui deixaria a tela permanentemente vazia, sem
803:                 *-- erro visivel, porque o religa-campos esta no fim. O
804:                 *-- AlternarVisibilidadeCampos(.T.) depois do ENDTRY roda nos
805:                 *-- dois caminhos (sucesso e falha).
806:                 TRY
807:                     IF loc_cTipo = "LIMPARTELA"
808:                         *-- Legado: ThisForm.Cls (limpa a area de saida em vez
809:                         *-- de macro-executar o CLEAR/CLS digitado).
810:                         THIS.Cls()
811:                     ELSE
812:                         SET TALK ON
813:                         SET CONSOLE ON
814:                         TRY
815:                             &loc_cComando.
816:                         CATCH TO loc_oErro
817:                             *-- PROCEDURE erro do legado, portado em
818:                             *-- TratarErroComando: ponto UNICO de exibicao da
819:                             *-- falha de um comando macro-executado.
820:                             THIS.TratarErroComando(loc_oErro.ErrorNo, loc_oErro.Message)
821:                         ENDTRY
822:                     ENDIF
823: 
824:                     *-- Legado: o historico recebe o comando no FIM do ramo
825:                     *-- que executou - nunca em ENCERRA nem em BLOQUEADO.
826:                     THIS.this_oBusinessObject.RegistrarComandoExecutado(loc_cComando)
827:                     THIS.CarregarLista(loc_cComando)
828:                 CATCH TO loc_oErro
829:                     MsgErro(loc_oErro.Message + CHR(13) + ;
830:                         "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
831:                         "Procedure: " + loc_oErro.Procedure, ;
832:                         "FormSigCOMM.ValidarComando")
833:                 ENDTRY
834: 
835:                 *-- Legado: "Set Talk Off / Set Console Off" DEPOIS do
836:                 *-- EndCase, incondicionalmente. FORA do TRY de proposito:
837:                 *-- dentro dele, uma excecao em TratarErroComando ou em
838:                 *-- CarregarLista deixaria TALK/CONSOLE ligados para o RESTO
839:                 *-- da sessao - o eco de cada comando passaria a sujar a tela
840:                 *-- de qualquer form aberto depois, sem erro nenhum que
841:                 *-- aponte para ca.
842:                 SET TALK OFF
843:                 SET CONSOLE OFF
844: 
845:                 *-- Religa os tres: quem esconde reexibe, inclusive quando o
846:                 *-- caminho acima caiu no CATCH.
847:                 THIS.AlternarVisibilidadeCampos(.T.)
848:         ENDCASE
849: 
850:         *-- Legado: "This.Value = []" no fim do Valid, para TODOS os ramos que
851:         *-- nao encerraram a janela. Depois do Release o form ja esta sendo
852:         *-- destruido e tocar nos controles nao faz sentido.
853:         IF !loc_lEncerra
854:             THIS.LimparCampos()
855:             THIS.Refresh()
856:         ENDIF
857:     ENDPROC
858: 
859:     *--------------------------------------------------------------------------
860:     * LstCommandClick / LstCommandDblClick / LstCommandKeyPress - Equivalentes
861:     * aos eventos legados de SIGCOMM.lstCommand: selecionar um item do
862:     * historico devolve o texto para o campo de comando e o foco junto, tanto
863:     * por clique quanto por Enter.
864:     *--------------------------------------------------------------------------
865:     PROCEDURE LstCommandClick()
866:         *-- Legado: ThisForm.getCommand.Value = This.Value. O valor passa pela
867:         *-- property do BO (this_cComando) e volta ao campo pelo BOParaForm,
868:         *-- para a property continuar sendo a fonte unica do comando corrente -
869:         *-- senao a tela e o BO divergem e o FormParaBO seguinte leria um valor
870:         *-- que o BO nunca viu.
871:         THIS.this_oBusinessObject.this_cComando = THIS.obj_4c_LstCommand.Value
872:         THIS.BOParaForm()
873:         THIS.obj_4c_GetCommand.SetFocus()
874:         THIS.Refresh()
875:     ENDPROC
876: 
877:     PROCEDURE LstCommandDblClick()
878:         THIS.LstCommandClick()
879:     ENDPROC
880: 
881:     PROCEDURE LstCommandKeyPress(par_nKeyCode, par_nShiftAltCtrl)
882:         IF par_nKeyCode = 13
883:             THIS.LstCommandClick()
884:         ENDIF
885:     ENDPROC
886: 
887:     *--------------------------------------------------------------------------
888:     * BtnSairClick - Equivalente ao Click legado de SIGCOMM.btnSair.
889:     *
890:     * Eh TAMBEM o caminho de abandono desta tela: cmd_4c_BtnSair nasce com
891:     * Cancel = .T. (transcrito do dump), logo o ESC do form dispara este
892:     * handler. O legado NAO tem botao de Cancelar/Confirmar/Salvar - o SCX
893:     * inteiro tem UM unico CommandButton, e o Click dele eh "ThisForm.Release"
894:     * e nada mais.
895:     *--------------------------------------------------------------------------
896:     PROCEDURE BtnSairClick()
897:         THIS.Release()
898:     ENDPROC
899: 
900:     *--------------------------------------------------------------------------
901:     * FormParaBO - Transfere o CAMPO da tela para a property do Business
902:     * Object. Equivale a PRIMEIRA linha do getCommand.Valid legado:
903:     *
904:     *   lcCom = This.Value
905:     *
906:     * O legado guarda o valor digitado numa variavel LOCAL do proprio Valid e
907:     * dali o usa em todo o "Do Case"; o migrado guarda em
908:     * this_oBusinessObject.this_cComando, que eh a property que o SigCOMMBO
909:     * (Fase 1) declara EXATAMENTE para isso ("comando atualmente digitado, a
910:     * executar"). Nao eh invencao nem convencao vazia de Page2: este form tem
911:     * UM campo editavel (obj_4c_GetCommand) e ele eh o que ALIMENTA a
912:     * operacao - o bloco de transferencia JA existia no legado, so nao tinha
913:     * esse nome, e estava espalhado inline no ValidarComando.
914:     *
915:     * Devolve .F. quando nao ha o que transferir, reproduzindo o guard do
916:     * legado ("If Not Empty(This.Value) ..."): com o campo vazio, o Valid
917:     * legado nao entra no Do Case, nao executa nada e so limpa a tela. Quem
918:     * chama usa esse retorno para abortar - e eh a MESMA pergunta que o
919:     * ValidarComando fazia antes com EMPTY() inline, agora num ponto unico.
920:     *
921:     * PROTECTED obrigatorio: FormBase declara FormParaBO como PROTECTED e
922:     * VFP9 nao permite ALARGAR o escopo de metodo herdado. Quem chama eh o
923:     * proprio form (THIS.FormParaBO()), nunca codigo de fora.
924:     *--------------------------------------------------------------------------
925:     PROTECTED FUNCTION FormParaBO()
926:         LOCAL loc_lSucesso, loc_oErro
927:         loc_lSucesso = .F.
928: 
929:         TRY
930:             *-- O legado le This.Value CRU (sem ALLTRIM): o comando eh
931:             *-- macro-executado como foi digitado. Quem normaliza eh o
932:             *-- ClassificarComando do BO, que aplica ALLTRIM para classificar
933:             *-- sem alterar o texto a executar.
934:             THIS.this_oBusinessObject.this_cComando = THIS.obj_4c_GetCommand.Value
935: 
936:             *-- Guard do legado: campo vazio nao executa nada.
937:             loc_lSucesso = !EMPTY(THIS.this_oBusinessObject.this_cComando)
938:         CATCH TO loc_oErro
939:             MsgErro(loc_oErro.Message + CHR(13) + ;
940:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
941:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.FormParaBO")
942:         ENDTRY
943: 
944:         RETURN loc_lSucesso
945:     ENDFUNC
946: 
947:     *--------------------------------------------------------------------------
948:     * BOParaForm - Sentido inverso: pinta no campo da tela o comando que esta
949:     * na property do Business Object. Equivale ao corpo do lstCommand.Click
950:     * legado, que devolve ao campo de comando o item escolhido no historico:
951:     *
952:     *   ThisForm.getCommand.Value = This.Value
953:     *
954:     * No migrado o valor passa PELO BO (LstCommandClick grava o item escolhido
955:     * em this_cComando e chama este metodo), de forma que a property
956:     * continue sendo a fonte unica do "comando atualmente digitado" - senao a
957:     * tela e o BO divergem e o FormParaBO seguinte leria um valor que o BO
958:     * nunca viu.
959:     *
960:     * Tambem eh o ponto de recarga do campo: chamado pelo LimparCampos depois
961:     * de zerar a property, eh ele quem de fato apaga o texto na tela.
962:     *
963:     * PROTECTED pelo mesmo motivo do FormParaBO (FormBase declara PROTECTED e
964:     * VFP9 nao permite alargar escopo herdado).
965:     *--------------------------------------------------------------------------
966:     PROTECTED PROCEDURE BOParaForm()
967:         LOCAL loc_oErro
968: 
969:         TRY
970:             *-- VARTYPE antes de atribuir: o .Value do EditBox foi criado como
971:             *-- CARACTERE (ConfigurarCampos: .Value = ""), e atribuir outro
972:             *-- tipo mudaria o tipo do controle.
973:             IF VARTYPE(THIS.this_oBusinessObject.this_cComando) = "C"
974:                 THIS.obj_4c_GetCommand.Value = THIS.this_oBusinessObject.this_cComando
975:             ELSE
976:                 THIS.obj_4c_GetCommand.Value = ""
977:             ENDIF
978:         CATCH TO loc_oErro
979:             MsgErro(loc_oErro.Message + CHR(13) + ;
980:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
981:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.BOParaForm")
982:         ENDTRY
983:     ENDPROC
984: 
985:     *--------------------------------------------------------------------------
986:     * LimparCampos - FUNIL UNICO de limpeza do campo de comando. O legado
987:     * limpa o campo em TRES pontos, sempre com a mesma linha "This.Value = []":
988:     *
989:     *   getCommand.KeyPress, quando nkeyCode = 27 (ESC)
990:     *   getCommand.Valid, no fim do ramo que executou o comando
991:     *   getCommand.Valid, no caminho em que o campo estava vazio
992:     *
993:     * Zera a property do BO ANTES de repintar a tela, e nessa ordem de
994:     * proposito: o BO eh a fonte unica do comando corrente, e limpar so o
995:     * controle deixaria this_cComando com o texto antigo - o FormParaBO
996:     * seguinte so o sobrescreve se o usuario digitar de novo, entao um Enter
997:     * em campo vazio reexecutaria o comando anterior.
998:     *
999:     * NAO limpa this_cUltimoComando: essa property eh o HISTORICO do ultimo
1000:     * comando efetivamente executado (alimenta a lista) e nao faz parte da
1001:     * ficha de entrada - zera-la aqui apagaria o historico a cada tecla ESC.
1002:     *
1003:     * PROTECTED: FormBase declara LimparCampos como PROTECTED.
1004:     *--------------------------------------------------------------------------
1005:     PROTECTED PROCEDURE LimparCampos()
1006:         LOCAL loc_oErro
1007: 
1008:         TRY
1009:             THIS.this_oBusinessObject.this_cComando = ""
1010:             THIS.BOParaForm()
1011:         CATCH TO loc_oErro
1012:             MsgErro(loc_oErro.Message + CHR(13) + ;
1013:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1014:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.LimparCampos")
1015:         ENDTRY
1016:     ENDPROC
1017: 
1018:     *--------------------------------------------------------------------------
1019:     * AlternarVisibilidadeCampos - FUNIL UNICO do bloco de Visible dos tres
1020:     * controles de dados (campo de comando, label de instrucao e lista de
1021:     * historico). O legado repete esse bloco em DOIS metodos, com as mesmas
1022:     * tres linhas:
1023:     *
1024:     *   getCommand.Valid (ramo que executa):     PROCEDURE resultado:
1025:     *     This.Visible = .F.                       This.lblCommand.Visible = .f.
1026:     *     ThisForm.lblCommand.Visible = .f.        This.getCommand.Visible = .f.
1027:     *     ThisForm.lstCommand.Visible = .f.        This.lstCommand.Visible = .f.
1028:     *     ...                                      Wait Window [...]
1029:     *     This.Visible = .t.                       This.lblCommand.Visible = .t.
1030:     *     ThisForm.lblCommand.Visible = .t.        This.getCommand.Visible = .t.
1031:     *                                              This.lstCommand.Visible = .t.
1032:     *
1033:     * Os dois escondem os campos pela MESMA razao: descobrir a area da janela
1034:     * onde o VFP escreve a saida dos comandos (o SET TALK/SET CONSOLE ON).
1035:     *
1036:     * O metodo NAO eh HabilitarCampos: nao existe Enabled nenhum no dump deste
1037:     * form, e nomear assim um metodo que mexe em Visible faria o nome mentir.
1038:     *
1039:     * Por que FUNIL e nao as linhas inline: no ramo que executa, o legado
1040:     * religa getCommand/lblCommand explicitamente e deixa o lstCommand para o
1041:     * bloco que alimenta a lista. No migrado isso tinha virado dependencia do
1042:     * CarregarLista ter dado certo - se ele caisse no CATCH, a lista ficava
1043:     * INVISIVEL pelo resto da vida do form, sem erro na tela: o usuario
1044:     * executava um comando e o historico desaparecia. Com o funil, quem
1045:     * esconde reexibe, inclusive pelo caminho de excecao.
1046:     *
1047:     * PUBLIC (sem PROTECTED): o Resultado, que o atalho GLOBAL F11 dispara de
1048:     * FORA da classe, eh um dos chamadores - e metodo alcancado por esse
1049:     * caminho nao pode ser PROTECTED (regras #3 e #51). PCOUNT() obrigatorio:
1050:     * parametro omitido chega como Logico .F. e seria indistinguivel de uma
1051:     * chamada pedindo "esconder".
1052:     *--------------------------------------------------------------------------
1053:     PROCEDURE AlternarVisibilidadeCampos(par_lVisivel)
1054:         LOCAL loc_lVisivel, loc_oErro
1055: 
1056:         loc_lVisivel = .T.
1057:         IF PCOUNT() >= 1 AND VARTYPE(par_lVisivel) = "L"
1058:             loc_lVisivel = par_lVisivel
1059:         ENDIF
1060: 
1061:         TRY
1062:             THIS.obj_4c_GetCommand.Visible = loc_lVisivel
1063:             THIS.lbl_4c_LblCommand.Visible = loc_lVisivel
1064:             THIS.obj_4c_LstCommand.Visible = loc_lVisivel
1065:         CATCH TO loc_oErro
1066:             MsgErro(loc_oErro.Message + CHR(13) + ;
1067:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1068:                 "Procedure: " + loc_oErro.Procedure, ;
1069:                 "FormSigCOMM.AlternarVisibilidadeCampos")
1070:         ENDTRY
1071:     ENDPROC
1072: 
1073:     *--------------------------------------------------------------------------
1074:     * Resultado - Equivalente ao PROCEDURE resultado legado do form SIGCOMM:
1075:     *
1076:     *   This.lblCommand.Visible = .f.
1077:     *   This.getCommand.Visible = .f.
1078:     *   This.lstCommand.Visible = .f.
1079:     *   Wait Window [Pressione <ENTER>...]
1080:     *   This.lblCommand.Visible = .t.
1081:     *   This.getCommand.Visible = .t.
1082:     *   This.lstCommand.Visible = .t.
1083:     *
1084:     * Esconde os tres controles de dados para descobrir a SAIDA dos comandos
1085:     * (o que o SET TALK/SET CONSOLE ON do ValidarComando escreveu na propria
1086:     * tela do form), espera o usuario e devolve os controles. Eh o alvo do
1087:     * atalho GLOBAL F11 que ArmarAtalhoF11 instala - por isso o label
1088:     * lbl_4c_LblCommand anuncia "[F11] Oculta Campos e Mostra Tela".
1089:     *
1090:     * PUBLIC (sem PROTECTED) OBRIGATORIO: quem chama este metodo eh o comando
1091:     * armado em ON KEY LABEL F11, que executa de FORA da classe
1092:     * (go_4c_JanelaComando.Resultado()). PROTECTED falha em runtime com
1093:     * "Property RESULTADO is not found" (regras #3 e #51).
1094:     *
1095:     * WAIT WINDOW sem TIMEOUT BLOQUEIA a execucao ate o usuario teclar - que
1096:     * eh o comportamento do legado na tela, mas travaria o pipeline que roda
1097:     * sem supervisao (regra #6). Em modo de teste/validacao o WAIT recebe
1098:     * TIMEOUT 1, de forma que o FLUXO seja o mesmo (os tres Visible ida e
1099:     * volta) sem parar o processo.
1100:     *
1101:     * O CATCH reexibe os tres controles: eles sao escondidos no INICIO do
1102:     * metodo, e um erro no meio deixaria a tela permanentemente vazia (mesma
1103:     * armadilha da regra #31 - o CATCH que engole a excecao tem de desfazer o
1104:     * que o metodo ja tinha mexido no layout).
1105:     *--------------------------------------------------------------------------
1106:     PROCEDURE Resultado()
1107:         LOCAL loc_lModoTeste, loc_oErro
1108: 
1109:         TRY
1110:             loc_lModoTeste = (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
1111:                              (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)
1112: 
1113:             *-- Mesmo funil que o ValidarComando usa: as tres linhas de
1114:             *-- Visible do legado moram num lugar so.
1115:             THIS.AlternarVisibilidadeCampos(.F.)
1116: 
1117:             IF loc_lModoTeste
1118:                 WAIT WINDOW "Pressione <ENTER>..." TIMEOUT 1
1119:             ELSE
1120:                 WAIT WINDOW "Pressione <ENTER>..."
1121:             ENDIF
1122: 
1123:             THIS.AlternarVisibilidadeCampos(.T.)
1124:         CATCH TO loc_oErro
1125:             THIS.AlternarVisibilidadeCampos(.T.)
1126: 
1127:             MsgErro(loc_oErro.Message + CHR(13) + ;
1128:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1129:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.Resultado")
1130:         ENDTRY
1131:     ENDPROC
1132: 
1133:     *--------------------------------------------------------------------------
1134:     * ArmarAtalhoF11 - Equivalente ao PROCEDURE Load legado:
1135:     *
1136:     *   Push Key Clear
1137:     *   Public pcCommand
1138:     *   pcCommand = This
1139:     *   On Key Label F11 pcCommand.Resultado
1140:     *   =DoDefault()
1141:     *
1142:     * O legado arma isso no Load porque ali o objeto Form JA existe e os
1143:     * controles ainda nao - e o alvo do atalho eh o FORM, nao um controle. No
1144:     * migrado o lugar equivalente eh o fim do InicializarForm (chamado pelo
1145:     * FormBase.Init via DODEFAULT), DEPOIS de os tres controles existirem:
1146:     * assim o Resultado tem alvo valido desde o primeiro F11.
1147:     *
1148:     * pcCommand do legado vira go_4c_JanelaComando (PILAR 3). A variavel TEM
1149:     * de ser global: ON KEY LABEL guarda uma LINHA DE COMANDO que sera
1150:     * executada depois, fora de qualquer metodo - nome local/privado nao
1151:     * estaria em escopo na hora do F11 e o atalho falharia.
1152:     *
1153:     * PUSH KEY CLEAR guarda os ON KEY LABEL vigentes e limpa a tabela (nenhum
1154:     * atalho de fora da tela dispara enquanto ela esta aberta); o POP KEY de
1155:     * DesarmarAtalhoF11 devolve o estado anterior. Os dois TEM de andar em
1156:     * PAR, e eh a property this_lAtalhoArmado que garante isso: PUSH sem POP
1157:     * vaza a pilha de teclado para o resto da sessao, e POP sem PUSH restaura
1158:     * estado alheio. Com a flag, chamar este metodo duas vezes eh inofensivo.
1159:     *
1160:     * PUBLIC (sem PROTECTED): ArmarAtalhoF11/DesarmarAtalhoF11 sao chamados de
1161:     * FORA da classe (harness de teste confere o par), e PROTECTED falharia em
1162:     * runtime (regra #51).
1163:     *--------------------------------------------------------------------------
1164:     PROCEDURE ArmarAtalhoF11()
1165:         LOCAL loc_oErro
1166: 
1167:         TRY
1168:             IF !THIS.this_lAtalhoArmado
1169:                 PUSH KEY CLEAR
1170: 
1171:                 IF TYPE("go_4c_JanelaComando") = "U"
1172:                     PUBLIC go_4c_JanelaComando
1173:                 ENDIF
1174:                 go_4c_JanelaComando = THIS
1175: 
1176:                 ON KEY LABEL F11 go_4c_JanelaComando.Resultado()
1177: 
1178:                 THIS.this_lAtalhoArmado = .T.
1179:             ENDIF
1180:         CATCH TO loc_oErro
1181:             MsgErro(loc_oErro.Message + CHR(13) + ;
1182:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1183:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.ArmarAtalhoF11")
1184:         ENDTRY
1185:     ENDPROC
1186: 
1187:     *--------------------------------------------------------------------------
1188:     * DesarmarAtalhoF11 - Equivalente ao PROCEDURE Unload legado:
1189:     *
1190:     *   Pop Key
1191:     *   Release pcCommand
1192:     *   On Key Label F11
1193:     *
1194:     * Chamado pelo Destroy. Trap de teclado e referencia global que sobrevivem
1195:     * ao form passam a apontar para objeto MORTO, e o F11 seguinte estouraria
1196:     * fora de qualquer TRY/CATCH desta tela.
1197:     *
1198:     * IDEMPOTENTE nas tres linhas: "ON KEY LABEL F11" sem comando limpa o
1199:     * atalho esteja ele armado ou nao; o POP KEY so roda se o PUSH tiver
1200:     * acontecido (this_lAtalhoArmado); e o RELEASE eh guardado por TYPE().
1201:     * Assim o Destroy funciona mesmo quando o Init falhou ANTES de armar.
1202:     *--------------------------------------------------------------------------
1203:     PROCEDURE DesarmarAtalhoF11()
1204:         LOCAL loc_oErro
1205: 
1206:         TRY
1207:             ON KEY LABEL F11
1208: 
1209:             IF THIS.this_lAtalhoArmado
1210:                 POP KEY
1211:                 THIS.this_lAtalhoArmado = .F.
1212:             ENDIF
1213: 
1214:             IF TYPE("go_4c_JanelaComando") = "O"
1215:                 RELEASE go_4c_JanelaComando
1216:             ENDIF
1217:         CATCH TO loc_oErro
1218:             MsgErro(loc_oErro.Message + CHR(13) + ;
1219:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1220:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.DesarmarAtalhoF11")
1221:         ENDTRY
1222:     ENDPROC
1223: 
1224:     *--------------------------------------------------------------------------
1225:     * TratarErroComando - Equivalente ao PROCEDURE erro legado do form:
1226:     *
1227:     *   PROCEDURE erro
1228:     *   Parameters _Numero, _Mensagem
1229:     *   =MessageBox('O Comando Digitado Ocasionou o Seguinte Erro : ' + ...
1230:     *               'Erro Numero : ' + Str(Error()) + ...
1231:     *               'Mensagem : '    + Message()    + ..., 0+48, 'Atencao!!!')
1232:     *
1233:     * Eh o ponto UNICO de exibicao da falha de um comando macro-executado: o
1234:     * CATCH do ValidarComando chama este metodo, e o texto vem de
1235:     * THIS.this_oBusinessObject.MontarMensagemErroExecucao (Fase 2), que
1236:     * replica exatamente a mensagem do legado.
1237:     *
1238:     * O legado declara os dois parametros e NAO os usa - monta o texto com
1239:     * Error()/Message(), que sao o estado GLOBAL do VFP no instante da falha.
1240:     * Aqui recebe-se o numero/mensagem JA CAPTURADOS pelo CATCH do chamador,
1241:     * que eh a mesma informacao de forma confiavel (dentro do CATCH, Error()/
1242:     * Message() ja refletem outro ponto da pilha). O guard de PCOUNT()/VARTYPE
1243:     * existe porque o legado tambem admite chamada sem argumento - o
1244:     * MessageBox dele nao dependia dos parametros.
1245:     *
1246:     * PUBLIC (sem PROTECTED): no legado "erro" eh metodo do FORM exposto pela
1247:     * global pcCommand, para que um comando macro-executado que falhe possa
1248:     * chama-lo de fora (regra #51).
1249:     *--------------------------------------------------------------------------
1250:     PROCEDURE TratarErroComando(par_nNumeroErro, par_cMensagemErro)
1251:         LOCAL loc_nNumeroErro, loc_cMensagemErro
1252: 
1253:         loc_nNumeroErro   = 0
1254:         loc_cMensagemErro = ""
1255: 
1256:         IF PCOUNT() >= 1 AND VARTYPE(par_nNumeroErro) = "N"
1257:             loc_nNumeroErro = par_nNumeroErro
1258:         ENDIF
1259: 
1260:         IF PCOUNT() >= 2 AND VARTYPE(par_cMensagemErro) = "C"
1261:             loc_cMensagemErro = par_cMensagemErro
1262:         ENDIF
1263: 
1264:         MsgErro(THIS.this_oBusinessObject.MontarMensagemErroExecucao( ;
1265:             loc_nNumeroErro, loc_cMensagemErro), ;
1266:             THIS.this_oBusinessObject.ObterTituloMensagem())
1267:     ENDPROC
1268: 
1269:     *--------------------------------------------------------------------------
1270:     * Resize - Equivalente ao PROCEDURE Resize legado do form SIGCOMM. O form
1271:     * eh Sizable (BorderStyle = 2, MinWidth = 400, MinHeight = 200) e o legado
1272:     * reflui o bloco de controles para a METADE DIREITA da janela:
1273:     *
1274:     *   .getCommand.Width  = Int(.Width / 2) - 10
1275:     *   .getCommand.Left   = Int(.Width / 2)
1276:     *   .lstCommand.Width  = .getCommand.Width
1277:     *   .lstCommand.Left   = .getCommand.Left
1278:     *   .lstCommand.Height = .Height - 125
1279:     *   .lblCommand.Left   = .getCommand.Left
1280:     *   .btnSair.Top       = .lstCommand.Top  + .lstCommand.Height + 5
1281:     *   .btnSair.Left      = .lstCommand.Left + .lstCommand.Width - 29
1282:     *   .Refresh
1283:     *
1284:     * O reflow HORIZONTAL eh transcrito literalmente e eh coerente: com
1285:     * Width = 712 da Left = 356 e Width = 346 (356 + 346 = 702, deixando os
1286:     * 10px de margem a direita que a formula pretende).
1287:     *
1288:     * As DUAS ultimas familias de termos sao defeito HERDADO do SCX (regras
1289:     * #28/#30: controle que sai da area do pai eh RECORTADO em silencio - sem
1290:     * erro, sem log e sem aparecer em screenshot), e por isso NAO sao
1291:     * transcritas ao pe da letra. Medido contra a geometria do proprio dump
1292:     * (form 712x474; lstCommand Top = 207 / Height = 261, terminando em 468
1293:     * com 6px de margem; btnSair Top = 3 / Left = 637 / 75x75, encostado na
1294:     * borda direita):
1295:     *
1296:     *   - ".Height - 125" da 349 de altura para a lista, que terminaria em
1297:     *     207 + 349 = 556, isto eh 82px ABAIXO da borda inferior da janela -
1298:     *     e isso JA no tamanho de projeto, sem o usuario ter redimensionado
1299:     *     nada. A folga real de projeto eh 474 - 261 = 213, entao usa-se
1300:     *     ".Height - 213", que preserva exatamente a margem de 6px do SCX em
1301:     *     qualquer altura.
1302:     *   - o reposicionamento do btnSair pressupoe um layout em que o botao
1303:     *     fica ABAIXO da lista, o que o SCX atual nao tem (Top = 3, dentro da
1304:     *     faixa do cabecalho): com QUALQUER altura de lista que caiba na
1305:     *     janela, "lstCommand.Top + Height + 5" joga um botao de 75px de
1306:     *     altura para fora da area visivel. Mantem-se a ancoragem de projeto
1307:     *     (Top = 3, no cabecalho) e reproduz-se a UNICA parte coerente da
1308:     *     intencao - acompanhar a borda DIREITA da janela, que no tamanho de
1309:     *     projeto eh o proprio 637 = 712 - 75.
1310:     *

*-- Linhas 1316 a 1428:
1316:     * maior que o proprio form), entao ao redimensionar ele tem de seguir -
1317:     * senao sobra faixa clara a direita, ou o titulo eh recortado.
1318:     *--------------------------------------------------------------------------
1319:     PROCEDURE Resize()
1320:         LOCAL loc_nMeia, loc_nLargura, loc_nAltLista, loc_oErro
1321: 
1322:         TRY
1323:             loc_nMeia    = INT(THIS.Width / 2)
1324:             loc_nLargura = loc_nMeia - 10
1325:             IF loc_nLargura < 60
1326:                 loc_nLargura = 60
1327:             ENDIF
1328: 
1329:             loc_nAltLista = THIS.Height - 213
1330:             IF loc_nAltLista < 40
1331:                 loc_nAltLista = 40
1332:             ENDIF
1333: 
1334:             WITH THIS.obj_4c_GetCommand
1335:                 .Left  = loc_nMeia
1336:                 .Width = loc_nLargura
1337:             ENDWITH
1338: 
1339:             WITH THIS.obj_4c_LstCommand
1340:                 .Left   = loc_nMeia
1341:                 .Width  = loc_nLargura
1342:                 .Height = loc_nAltLista
1343:             ENDWITH
1344: 
1345:             THIS.lbl_4c_LblCommand.Left = loc_nMeia
1346: 
1347:             WITH THIS.cnt_4c_Sombra
1348:                 .Width = THIS.Width
1349:                 .lbl_4c_LblSombra.Width = THIS.Width - 20
1350:                 .lbl_4c_LblTitulo.Width = THIS.Width - 20
1351:             ENDWITH
1352: 
1353:             THIS.cmd_4c_BtnSair.Left = MAX(THIS.Width - THIS.cmd_4c_BtnSair.Width, 0)
1354: 
1355:             THIS.Refresh()
1356:         CATCH TO loc_oErro
1357:             MsgErro(loc_oErro.Message + CHR(13) + ;
1358:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1359:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.Resize")
1360:         ENDTRY
1361:     ENDPROC
1362: 
1363:     *--------------------------------------------------------------------------
1364:     * TornarControlesVisiveis - Torna a arvore de controles visivel
1365:     * recursivamente (AddObject cria todo controle com Visible = .F.).
1366:     *
1367:     * A recursao por ControlCount cobre o container do cabecalho e seus dois
1368:     * labels. PEMSTATUS antes de cada atribuicao porque nem todo membro de um
1369:     * container aceita Visible.
1370:     *--------------------------------------------------------------------------
1371:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
1372:         LOCAL loc_i, loc_oControl, loc_oErro
1373: 
1374:         TRY
1375:             FOR loc_i = 1 TO par_oContainer.ControlCount
1376:                 loc_oControl = par_oContainer.Controls(loc_i)
1377:                 IF VARTYPE(loc_oControl) = "O"
1378:                     IF PEMSTATUS(loc_oControl, "Visible", 5)
1379:                         loc_oControl.Visible = .T.
1380:                     ENDIF
1381:                     IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND ;
1382:                        loc_oControl.ControlCount > 0
1383:                         THIS.TornarControlesVisiveis(loc_oControl)
1384:                     ENDIF
1385:                 ENDIF
1386:             ENDFOR
1387:         CATCH TO loc_oErro
1388:             MsgErro(loc_oErro.Message + CHR(13) + ;
1389:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1390:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.TornarControlesVisiveis")
1391:         ENDTRY
1392:     ENDPROC
1393: 
1394:     *--------------------------------------------------------------------------
1395:     * Destroy - Desmonta o que esta tela instala FORA de si mesma.
1396:     *
1397:     * O Unload legado faz "Pop Key / Release pcCommand / On Key Label F11":
1398:     * desarma o atalho GLOBAL de teclado que o Load tinha armado apontando
1399:     * para o proprio form. Trap de teclado e referencia global que sobrevivem
1400:     * ao form passam a apontar para objeto morto, e por isso o desarme fica
1401:     * aqui, no caminho de saida, de forma IDEMPOTENTE - "ON KEY LABEL F11"
1402:     * sem argumento limpa o atalho esteja ele armado ou nao, e o RELEASE eh
1403:     * guardado por TYPE(). Assim nenhum F11 sobrevive a esta tela, inclusive
1404:     * quando o Destroy roda antes de o atalho ter sido armado.
1405:     *
1406:     * DODEFAULT() como ULTIMA linha eh obrigatorio: FormBase.Destroy libera o
1407:     * Business Object e reconstroi os popups do menu principal (sem ele o
1408:     * menu do sistema aparece encolhido depois de fechar um form modal).
1409:     *--------------------------------------------------------------------------
1410:     PROCEDURE Destroy()
1411:         LOCAL loc_oErro
1412: 
1413:         TRY
1414:             *-- PROCEDURE Unload do legado (Pop Key / Release pcCommand /
1415:             *-- On Key Label F11), portado em DesarmarAtalhoF11 - que eh
1416:             *-- idempotente e por isso funciona tambem quando o Init falhou
1417:             *-- ANTES de armar o atalho.
1418:             THIS.DesarmarAtalhoF11()
1419:         CATCH TO loc_oErro
1420:             MsgErro(loc_oErro.Message + CHR(13) + ;
1421:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1422:                 "Procedure: " + loc_oErro.Procedure, "FormSigCOMM.Destroy")
1423:         ENDTRY
1424: 
1425:         DODEFAULT()
1426:     ENDPROC
1427: 
1428: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigCOMMBO.prg):
*====================================================================
* SigCOMMBO.prg
*
* Business Object para a Janela de Comando (SIGCOMM)
* Herda de: BusinessBase
*
* Form OPERACIONAL sem tabela/persistencia propria: a tela original
* (Framework\SIGCOMM.SCX) eh uma janela de comando (console) que
* recebe um comando digitado pelo usuario, decide se encerra o form
* (EXIT/RESU/CANC/QUIT), recusa comandos destrutivos (CLEA/CLOS) e
* executa o restante. Nao ha SELECT, INSERT, UPDATE nem DELETE no
* codigo original (comportamento.json: metodosComSQL=0, totalQueries=0).
*====================================================================

DEFINE CLASS SigCOMMBO AS BusinessBase

    *-- Comando digitado pelo usuario na janela (getCommand.Value)
    this_cComando         = ""   && comando atualmente digitado, a executar

    *-- Ultimo comando executado com sucesso (alimenta o historico/lstCommand)
    this_cUltimoComando   = ""

    *-- .T. quando o comando digitado eh um comando de ENCERRAMENTO da janela
    *-- (EXIT, RESU, CANC ou QUIT - os 4 primeiros chars, case-insensitive)
    this_lComandoEncerra  = .F.

    *-- .T. quando o comando digitado eh um comando BLOQUEADO (CLEAR/CLOSE
    *-- com mais de 5 caracteres) - o legado exibe aviso e nao executa
    this_lComandoBloqueado = .F.

    *-- Resultado da classificacao feita por ClassificarComando(): espelha
    *-- em texto QUAL ramo do "Do Case" do getCommand.Valid legado foi
    *-- escolhido. Valores possiveis:
    *--   "ENCERRA"    -> ThisForm.Release (EXIT/RESU/CANC/QUIT)
    *--   "BLOQUEADO"  -> MessageBox de aviso, NAO executa (CLEAR/CLOSE > 5)
    *--   "LIMPARTELA" -> ThisForm.Cls() no lugar de macro-executar (CLEAR/CLS)
    *--   "EXECUTAR"   -> macro-executa o comando digitado (Otherwise)
    this_cTipoComando     = ""

    *-- Mensagem e titulo do MessageBox exibido quando o comando eh
    *-- BLOQUEADO. Transcritos do legado com CHR() (regra #4 do CLAUDE.md -
    *-- nunca literal acentuado em .prg). Preenchidos no Init.
    this_cMensagemBloqueio = ""
    this_cTituloMensagem   = ""

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        DODEFAULT()
        THIS.this_cTabela     = ""
        THIS.this_cCampoChave = ""

        THIS.this_cComando          = ""
        THIS.this_cUltimoComando    = ""
        THIS.this_lComandoEncerra   = .F.
        THIS.this_lComandoBloqueado = .F.
        THIS.this_cTipoComando      = ""

        *-- "Atencao!!!" - titulo do MessageBox (0+48 = icone de aviso)
        THIS.this_cTituloMensagem = "Aten" + CHR(231) + CHR(227) + "o!!!"

        *-- "Nao e Possivel Executar Este Comando Atraves Deste Sistema!!!"
        THIS.this_cMensagemBloqueio = "N" + CHR(227) + "o " + CHR(233) + " Poss" + ;
            CHR(237) + "vel Executar Este Comando Atrav" + CHR(233) + ;
            "s Deste Sistema!!!"

        RETURN .T.
    ENDPROC

    *====================================================================
    * ClassificarComando - Replica o "Do Case" do getCommand.Valid legado,
    * na MESMA ORDEM, decidindo o que o Form deve fazer com o comando
    * digitado. PUBLIC (sem PROTECTED) porque o Form chama este metodo
    * diretamente a partir do handler de Valid/KeyPress do campo de
    * comando - regra #51 do CLAUDE.md: Form nunca chama metodo PROTECTED
    * do BO.
    *
    *   1) Left(Upper(cmd),4) in EXIT,RESU,CANC,QUIT         -> "ENCERRA"
    *   2) Left(Upper(cmd),4) in CLEA,CLOS E Len(Alltrim)>5  -> "BLOQUEADO"
    *   3) Left(Upper(cmd),4) in CLEA,CLS (sem bloqueio)     -> "LIMPARTELA"
    *   4) Otherwise                                         -> "EXECUTAR"
    *
    * NOTA sobre o 3o ramo: o legado testa Inlist(Left(Upper(lcCom),4),
    * 'CLEA','CLEAR','CLS'). Como Left(...,4) nunca devolve mais de 4
    * caracteres, a comparacao com o literal de 5 letras 'CLEAR' e
    * efetivamente redundante (sob SET EXACT ON, que o config.prg liga
    * globalmente, uma string de 4 chars nunca bate com uma de 5) - por
    * isso aqui so 'CLEA' e 'CLS' sao testados, preservando o mesmo
    * conjunto de comandos alcancados pela intencao original.
    *====================================================================
    FUNCTION ClassificarComando(par_cComando)
        LOCAL loc_cComando, loc_cPrefixo4

        loc_cComando = ALLTRIM(NVL(par_cComando, ""))
        THIS.this_cComando          = loc_cComando
        THIS.this_lComandoEncerra   = .F.
        THIS.this_lComandoBloqueado = .F.

        loc_cPrefixo4 = LEFT(UPPER(loc_cComando), 4)

        DO CASE
            CASE INLIST(loc_cPrefixo4, "EXIT", "RESU", "CANC", "QUIT")
                THIS.this_lComandoEncerra = .T.
                THIS.this_cTipoComando = "ENCERRA"

            CASE INLIST(loc_cPrefixo4, "CLEA", "CLOS") AND LEN(ALLTRIM(loc_cComando)) > 5
                THIS.this_lComandoBloqueado = .T.
                THIS.this_cTipoComando = "BLOQUEADO"

            CASE INLIST(loc_cPrefixo4, "CLEA", "CLS")
                THIS.this_cTipoComando = "LIMPARTELA"

            OTHERWISE
                THIS.this_cTipoComando = "EXECUTAR"
        ENDCASE

        RETURN THIS.this_cTipoComando
    ENDFUNC

    *====================================================================
    * ObterMensagemBloqueio / ObterTituloMensagem - Acesso ao texto
    * transcrito do MessageBox exibido quando this_cTipoComando =
    * "BLOQUEADO". PUBLIC pelo mesmo motivo de ClassificarComando().
    *====================================================================
    FUNCTION ObterMensagemBloqueio()
        RETURN THIS.this_cMensagemBloqueio
    ENDFUNC

    FUNCTION ObterTituloMensagem()
        RETURN THIS.this_cTituloMensagem
    ENDFUNC

    *====================================================================
    * MontarMensagemErroExecucao - Replica o texto do MessageBox que o
    * legado monta dentro do "On Error" armado em getCommand.Valid (e no
    * PROCEDURE erro do form, exposto publicamente via a variavel global
    * pcCommand para ser chamado por um comando macro-executado que
    * falhe). Recebe o numero/mensagem do erro JA CAPTURADOS pelo Form
    * (TRY/CATCH em volta da macro-execucao - regra #1 do CLAUDE.md:
    * NUNCA RETURN dentro de TRY/CATCH, e aqui so formatamos texto, nao
    * executamos nada), porque Error()/Message() refletem o estado global
    * do VFP no momento da falha, que so o chamador tem.
    *====================================================================
    FUNCTION MontarMensagemErroExecucao(par_nNumeroErro, par_cMensagemErro)
        LOCAL loc_nNumeroErro, loc_cMensagemErro

        loc_nNumeroErro   = IIF(VARTYPE(par_nNumeroErro) = "N", par_nNumeroErro, 0)
        loc_cMensagemErro = ALLTRIM(NVL(par_cMensagemErro, ""))

        RETURN "O Comando Digitado Ocasionou o Seguinte Erro : " + CHR(13) + CHR(13) + ;
            "Erro N" + CHR(250) + "mero : " + TRANSFORM(loc_nNumeroErro) + CHR(13) + ;
            "Mensagem : " + loc_cMensagemErro + CHR(13) + CHR(13) + ;
            "Verifique o Comando Por Favor e Tente Execut" + CHR(225) + ;
            "-lo Novamente!!!"
    ENDFUNC

    *====================================================================
    * RegistrarComandoExecutado - Guarda o ultimo comando que chegou a
    * ser efetivamente executado (ramos "LIMPARTELA" e "EXECUTAR" - nunca
    * "ENCERRA" nem "BLOQUEADO"). O Form usa THIS.this_cUltimoComando para
    * alimentar o historico (lstCommand.AddItem), que eh controle de UI e
    * por isso fica no Form, nao aqui.
    *====================================================================
    FUNCTION RegistrarComandoExecutado(par_cComando)
        THIS.this_cUltimoComando = ALLTRIM(NVL(par_cComando, ""))
        RETURN THIS.this_cUltimoComando
    ENDFUNC

    *==============================================================================
    * DECISAO DE PROJETO (Fase 2 - BO/Metodos CRUD)
    *
    * Este BO NAO sobrescreve CarregarDoCursor(), Inserir(), Atualizar(),
    * ObterChavePrimaria() nem RegistrarAuditoria(): o dump do legado
    * (SIGCOMM.Init/Load/Unload/Resize/erro/resultado, lstCommand.Click/
    * DblClick/KeyPress, getCommand.Valid/KeyPress, btnSair.Click) nao tem
    * nenhuma tabela, nenhum cursor local e nenhum Select/Insert Into/
    * Update/Delete From/Replace/TableUpdate/.AddCursor - confirmado por
    * comportamento.json (metodosComSQL=0, totalQueries=0). A janela
    * recebe um comando digitado, decide se encerra o form, se bloqueia a
    * execucao ou macro-executa o que foi digitado - nunca grava nem le
    * registro nenhum em tabela alguma.
    *
    * Nao ha coluna para CarregarDoCursor() mapear, nao ha registro para
    * Inserir()/Atualizar() gravar, e ObterChavePrimaria()/
    * RegistrarAuditoria() exigiriam uma chave primaria que este form
    * nunca teve. O comportamento padrao herdado de BusinessBase (recusar
    * a operacao via ExibirFalha) ja e o correto - sobrescrever esses
    * metodos aqui so para preencher a fase exigiria inventar tabela e
    * colunas, o que a regra #22 do CLAUDE.md proibe (a lista de colunas
    * vem do schema, nunca de adivinhacao).
    *
    * O que esta fase REALMENTE entrega, em lugar de CRUD, eh a logica de
    * decisao do "Do Case" do getCommand.Valid legado (ClassificarComando)
    * e os textos de mensagem que ele exibe (ObterMensagemBloqueio/
    * ObterTituloMensagem/MontarMensagemErroExecucao) - que sao a unica
    * "regra de negocio" que este form possui.
    *==============================================================================

ENDDEFINE

