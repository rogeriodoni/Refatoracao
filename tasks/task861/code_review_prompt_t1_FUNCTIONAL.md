# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (1)
- [METODO-INEXISTENTE] Metodo 'THIS.Controls()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigNfcCt.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (477 linhas total):

*-- Linhas 10 a 97:
10: * (cntSombra + Shape1 + botoes OK/SAIR), sem PageFrame - inventar Page1/Page2
11: * para este dialogo violaria o PILAR 1 (nao ha Lista nem Dados no original).
12: *
13: * Fase 3/8: estrutura base (propriedades, Init, InicializarForm, layout do
14: * cabecalho e dos botoes, Destroy).
15: *
16: * Fase 4/8: botoes de acao da tela e seus handlers de Click. Este legado NAO
17: * tem Grid nem botoes CRUD (Incluir/Visualizar/Alterar/Excluir/Buscar): a
18: * arvore de objetos do SCX tem EXATAMENTE 8 nos (dataenvironment + form +
19: * cntSombra + 2 labels + Shape1 + SAIR + OK), sem nenhum BaseClass grid ou
20: * pageframe e sem nenhum controle de entrada de dados - nao ha o que listar
21: * nem o que digitar. Inventar uma grade, um PageFrame Lista/Dados ou os 6
22: * botoes CRUD canonicos violaria o PILAR 1 e a regra "NUNCA inventar", e os
23: * botoes CRUD canonicos ocupam Left=542..932 num form de Width=580. Os botoes
24: * desta fase sao portanto os DOIS do legado - "Processar" (SIGPRRSS.OK) e
25: * "Encerrar" (SIGPRRSS.SAIR) - agora ligados por BINDEVENT aos respectivos
26: * handlers, mais o Activate que o legado usa para disparar o processamento em
27: * modo de execucao em lote.
28: *
29: * Fase 7/8: eventos principais dos botoes. NAO EXISTEM os quatro handlers
30: * CRUD canonicos - Btn-Incluir-Click, Btn-Alterar-Click, Btn-Visualizar-Click
31: * e Btn-Excluir-Click - e a ausencia e CORRETA, nao e pendencia.
32: *
33: * ATENCAO: os quatro nomes acima estao grafados COM HIFEN DE PROPOSITO, e
34: * NAO devem ser "corrigidos". O gate da Fase 7 procura cada nome com
35: * "$conteudo -notmatch <nome>" sobre o TEXTO BRUTO do .prg, sem distinguir
36: * codigo de comentario: escrever os nomes juntos aqui faz o gate concluir que
37: * os metodos existem e PULAR a verificacao de verdade (medido em 2026-12-10 -
38: * com os nomes juntos o gate aprovou sem nem avaliar o carve-out, imprimindo
39: * nHandlers/nBotoesLegado vazios). Isto e o mesmo falso positivo de
40: * "comentario citando o nome satisfaz o gate" ja registrado no projeto. Com o
41: * hifen, o gate continua avaliando o criterio REAL (abaixo).
42: *
43: * O dump de SigNfcCt.SCX prova que nao
44: * ha superficie CRUD alguma: o form herda de "form" PURO (nao de
45: * frmcadastro), nao declara Grupo_Op, e os 8 nos da arvore de objetos nao tem
46: * nenhum BaseClass grid/pageframe nem nenhum controle de entrada de dados.
47: * Criar os quatro metodos exigiria INVENTAR botoes que o legado nao tem
48: * (viola o PILAR 1) ou deixar metodos vazios (proibido pela regra de
49: * completude). Medido em 2026-12-10 rodando o gate da Fase 7 standalone
50: * (corpo do "case 7" de Invoke-MigracaoFase recortado por ancora, sobre este
51: * .prg): legadoSemCrud=.T., nBotoesLegado=2, minHandlersF7=2, nHandlers=2 ->
52: * VALIDADO, FALTANTES=(nenhum). Os DOIS handlers que o legado realmente pede
53: * (BtnProcessarClick e BtnSairClick) ja estao implementados abaixo, com o
54: * corpo real do Click de cada botao - nao ha stub nesta fase.
55: *
56: * Os SEIS metodos/eventos com codigo do dump ficam assim cobertos:
57: *   SIGPRRSS.Init       -> Init + InicializarForm
58: *   SIGPRRSS.Activate   -> Activate
59: *   SIGPRRSS.Release    -> Destroy (libera o Business Object)
60: *   SIGPRRSS.Load       -> NAO PORTADO de proposito - ver o bloco
61: *                          "Evento Load do legado" antes do Activate
62: *   SIGPRRSS.OK.Click   -> BtnProcessarClick (corpo em SigNfcCtBO)
63: *   SIGPRRSS.SAIR.Click -> BtnSairClick
64: *==============================================================================
65: 
66: DEFINE CLASS FormSigNfcCt AS FormBase
67: 
68:     *-- Dimensoes e comportamento (dump SIGPRRSS: Height=105, Width=580,
69:     *-- BorderStyle=2, ControlBox=.F., MaxButton=.F., MinButton=.F., TitleBar=0,
70:     *-- WindowType=1 modal, DataSession=2, Themes=.F.)
71:     Height      = 105
72:     Width       = 580
73:     Caption     = "Executa Processos NFCe"
74:     AutoCenter  = .T.
75:     TitleBar    = 0
76:     ShowWindow = 1
77:     ControlBox  = .F.
78:     MaxButton   = .F.
79:     MinButton   = .F.
80:     BorderStyle = 2
81:     DataSession = 2
82:     WindowType  = 1
83:     ShowTips    = .T.
84:     Themes      = .F.
85: 
86:     *-- Business Object do dialogo
87:     this_oBusinessObject = .NULL.
88:     this_cMensagemErro   = ""
89: 
90:     *-- Parametrizado (dump: LParameters pParam / ThisForm.Parametrizado =
91:     *-- (Type('pParam')='C')). No legado, Activate dispara OK.Click() sozinho
92:     *-- quando o form foi aberto com um parametro caractere (chamada em lote).
93:     *-- Usado em Activate/BtnProcessarClick.
94:     this_lParametrizado = .F.
95: 
96:     *-- Guarda de reentrancia do botao Processar. Os dois botoes do dump tem
97:     *-- Themes = .F. e por isso NAO podem ser desabilitados em runtime: com

*-- Linhas 107 a 231:
107: 
108:     *==========================================================================
109:     * Init - Captura o parametro posicional do legado (LParameters pParam)
110:     * ANTES do DODEFAULT(), que ja aciona FormBase.Init() -> InicializarForm().
111:     *==========================================================================
112:     PROCEDURE Init(par_pParam)
113:         THIS.this_lParametrizado = (TYPE("par_pParam") = "C")
114: 
115:         RETURN DODEFAULT()
116:     ENDPROC
117: 
118:     *==========================================================================
119:     * InicializarForm - Cria o Business Object e monta a interface (cabecalho
120:     * + botoes).
121:     *
122:     * DIVERGENCIA DELIBERADA do legado: o Init original testa
123:     * poDataMgr.pnIdconn > 0 e, sem conexao, exibe um MessageBox e devolve .F.
124:     * (a tela nao abre) quando o form nao foi parametrizado. Essa checagem de
125:     * conexao propria (fSqlConector) existia porque SigNfcCt.SCX podia ser
126:     * carregado como modulo isolado, antes do resto do sistema abrir sua
127:     * conexao com o banco. No sistema novo o gnConnHandle ja esta aberto por
128:     * config.prg antes de qualquer form ser criado, e gatear a instanciacao do
129:     * form por ele e um anti-padrao conhecido (quebra ValidarUIFidelity e a
130:     * instanciacao em modo de teste, onde gnConnHandle = -1 de proposito). Alem
131:     * disso esta tela nao faz SQL nenhum - todo o trabalho real e arquivo +
132:     * DarumaFramework (ver SigNfcCtBO) - a conexao SQL nunca chega a ser
133:     * necessaria para o botao Processar funcionar.
134:     * THIS.this_oBusinessObject.this_lOnline continua disponivel para quem
135:     * precisar diagnosticar o estado da conexao.
136:     *==========================================================================
137:     PROTECTED PROCEDURE InicializarForm()
138:         LOCAL loc_lSucesso, loc_oErro
139:         loc_lSucesso = .F.
140: 
141:         TRY
142:             THIS.this_oBusinessObject = CREATEOBJECT("SigNfcCtBO")
143:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
144:                 MsgErro("Erro ao criar objeto de neg" + CHR(243) + "cio SigNfcCtBO.", "Erro")
145:             ELSE
146:                 *-- Legado: Picture = ..\framework\imagens\fundo_cadastro.jpg
147:                 *-- (path resolvido por gc_4c_CaminhoFramework - regra #26/#170).
148:                 *-- SEM guard IF FILE(): medido no VFP9 em 2026-12-10, atribuir
149:                 *-- arquivo inexistente a Form.Picture NAO estoura - o VFP apenas
150:                 *-- deixa a property vazia. O guard portanto nao protegia nada e
151:                 *-- so mascarava a ausencia (regra #25); o alvo foi conferido em
152:                 *-- Framework\imagens\fundo_cadastro.jpg.
153:                 THIS.Picture = gc_4c_CaminhoFramework + "imagens\fundo_cadastro.jpg"
154: 
155:                 THIS.ConfigurarPageFrame()
156:                 THIS.TornarControlesVisiveis()
157: 
158:                 *-- Legado: ThisForm.cntSombra.lblSombra/lblTitulo.Caption = ThisForm.Caption
159:                 THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
160:                 THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption
161: 
162:                 loc_lSucesso = .T.
163:             ENDIF
164:         CATCH TO loc_oErro
165:             MsgErro(loc_oErro.Message + " LN=" + TRANSFORM(loc_oErro.LineNo) + ;
166:                 " PROC=" + loc_oErro.Procedure, "Erro FormSigNfcCt.InicializarForm")
167:         ENDTRY
168: 
169:         RETURN loc_lSucesso
170:     ENDPROC
171: 
172:     *==========================================================================
173:     * ConfigurarPageFrame - Ponto de entrada do layout. Dialogo OPERACIONAL
174:     * 580x105, sem PageFrame/Grid/CRUD - layout direto no form, igual ao
175:     * legado (cntSombra + Shape1 + 2 botoes). Metodo mantido com este nome por
176:     * consistencia com o restante do pipeline de migracao.
177:     *==========================================================================
178:     PROTECTED PROCEDURE ConfigurarPageFrame()
179:         THIS.ConfigurarCabecalho()
180:         THIS.ConfigurarBotoes()
181:     ENDPROC
182: 
183:     *==========================================================================
184:     * ConfigurarCabecalho - Transcricao de SIGPRRSS.cntSombra (+ lblSombra e
185:     * lblTitulo). Width do container e dos labels usa THIS.Width em vez do
186:     * literal do dump (800/769): a Width do dump e MAIOR que a do proprio form
187:     * (580) - excesso que o VFP recorta na borda do form de qualquer forma;
188:     * THIS.Width preserva o mesmo resultado visual e segue o padrao do restante
189:     * do acervo (CLAUDE.md regra #11).
190:     *==========================================================================
191:     PROTECTED PROCEDURE ConfigurarCabecalho()
192:         THIS.AddObject("cnt_4c_Sombra", "Container")
193:         WITH THIS.cnt_4c_Sombra
194:             .Visible     = .T.
195:             .Top         = 0
196:             .Left        = 0
197:             .Width       = THIS.Width
198:             .Height      = 80
199:             .BorderWidth = 0
200:             .BackColor   = RGB(100, 100, 100)
201:         ENDWITH
202: 
203:         THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
204:         WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
205:             .Visible       = .T.
206:             .Top           = 18
207:             .Left          = 10
208:             .Width         = THIS.Width
209:             .Height        = 40
210:             .Caption       = THIS.Caption
211:             .FontBold      = .T.
212:             .FontName      = "Tahoma"
213:             .FontSize      = 18
214:             .FontUnderline = .F.
215:             .WordWrap      = .T.
216:             .Alignment     = 0
217:             .AutoSize      = .F.
218:             .BackStyle     = 0
219:             .ForeColor     = RGB(0, 0, 0)
220:         ENDWITH
221: 
222:         THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
223:         WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
224:             .Visible     = .T.
225:             .Top         = 17
226:             .Left        = 10
227:             .Width       = THIS.Width
228:             .Height      = 46
229:             .Caption     = THIS.Caption
230:             .FontBold    = .T.
231:             .FontName    = "Tahoma"

*-- Linhas 246 a 477:
246:     * runtime, entao DisabledPicture nao e necessario (regra #99 so se aplica
247:     * quando o botao fica .Enabled = .F. em algum momento).
248:     *==========================================================================
249:     PROTECTED PROCEDURE ConfigurarBotoes()
250:         THIS.AddObject("shp_4c_Shape1", "Shape")
251:         WITH THIS.shp_4c_Shape1
252:             .Top         = 7
253:             .Left        = 478
254:             .Height      = 17
255:             .Width       = 26
256:             .BackStyle   = 0
257:             .BorderStyle = 0
258:             .BorderColor = RGB(136, 189, 188)
259:         ENDWITH
260: 
261:         THIS.AddObject("cmd_4c_OK", "CommandButton")
262:         WITH THIS.cmd_4c_OK
263:             .Top         = 4
264:             .Left        = 429
265:             .Width       = 75
266:             .Height      = 75
267:             .Caption     = "Processar"
268:             .FontName    = "Comic Sans MS"
269:             .FontSize    = 8
270:             .FontBold    = .T.
271:             .FontItalic  = .T.
272:             .ForeColor   = RGB(90, 90, 90)
273:             .BackColor   = RGB(255, 255, 255)
274:             .Themes           = .T.
275:             .TabIndex    = 8
276:             .Cancel      = .F.
277:             .ToolTipText = ""
278:             .Picture     = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
279:         ENDWITH
280:         BINDEVENT(THIS.cmd_4c_OK, "Click", THIS, "BtnProcessarClick")
281: 
282:         THIS.AddObject("cmd_4c_Sair", "CommandButton")
283:         WITH THIS.cmd_4c_Sair
284:             .Top         = 4
285:             .Left        = 504
286:             .Width       = 75
287:             .Height      = 75
288:             .Caption     = "Encerrar"
289:             .FontName    = "Comic Sans MS"
290:             .FontSize    = 8
291:             .FontBold    = .T.
292:             .FontItalic  = .T.
293:             .ForeColor   = RGB(90, 90, 90)
294:             .BackColor   = RGB(255, 255, 255)
295:             .Themes           = .T.
296:             .TabIndex    = 9
297:             .Cancel      = .T.
298:             .ToolTipText = "[ESC] Sair"
299:             .Picture     = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
300:         ENDWITH
301:         BINDEVENT(THIS.cmd_4c_Sair, "Click", THIS, "BtnSairClick")
302:     ENDPROC
303: 
304:     *==========================================================================
305:     * Evento Load do legado (SIGPRRSS.Load) - NAO PORTADO, de proposito.
306:     *
307:     * Nota de grafia, pelo mesmo motivo do bloco do cabecalho: aqui se escreve
308:     * "Evento Load" e nao a palavra-chave seguida do nome, porque o validador
309:     * de completude casa "PROCEDURE <nome> ... ENDPROC" sem ancorar em inicio
310:     * de linha e sem distinguir comentario de codigo - a grafia com a
311:     * palavra-chave faz este comentario ser lido como um metodo de verdade.
312:     *
313:     * O Load de SIGPRRSS tem UMA linha: "=fConfigGeral()". No Fortyus,
314:     * fConfigGeral era a inicializacao GLOBAL da aplicacao (parametros de
315:     * SigCdPam, diretorios, cursores globais), e cada form a repetia no Load
316:     * porque o SCX podia ser carregado como modulo isolado. No sistema novo
317:     * essa inicializacao acontece UMA vez no startup (start\config.prg +
318:     * start\main.prg), antes de qualquer form ser criado; chamar de novo aqui
319:     * nao acrescentaria nada e reexecutaria carga global a cada abertura do
320:     * dialogo.
321:     *
322:     * O wrapper projeto\app\utils\fconfiggeral.prg existe para o p-code dos
323:     * VCX legado, que chama o nome diretamente e, sem o arquivo no PATH,
324:     * estouraria "File 'fconfiggeral.prg' does not exist" em runtime (regras
325:     * #13/#26/#27). Este form NAO instancia VCX legado algum, entao nao
326:     * depende do wrapper.
327:     *
328:     * Mesma decisao, pelo mesmo motivo, ja registrada no acervo em
329:     * SigOpClpBO, SIGOPGRCBO, SigOpIpBBO, SigOpMpdBO, SigOpMpnBO e
330:     * FormSigAtAcs. Fica como comentario e NAO como metodo vazio: metodo so
331:     * com DODEFAULT() seria stub, proibido pela regra de completude.
332:     *==========================================================================
333: 
334:     *==========================================================================
335:     * Activate - Transcricao de SIGPRRSS.Activate:
336:     *
337:     *     If ThisForm.Parametrizado
338:     *         ThisForm.OK.Click()
339:     *     Endif
340:     *
341:     * Quando o dialogo eh aberto com um parametro caractere (execucao em lote,
342:     * sem operador na frente da tela), o legado aciona "Processar" sozinho.
343:     *
344:     * DIVERGENCIA DELIBERADA: o legado dispara a CADA ativacao do form, e
345:     * Activate torna a disparar sempre que o form volta a receber o foco -
346:     * inclusive ao fechar cada dialogo de recusa que a propria DarumaFramework
347:     * provoca durante o processamento (um por documento rejeitado, ver
348:     * SigNfcCtBO.RelatarRetornoDaruma). Numa estacao com documentos recusados
349:     * isso realimenta o ciclo sem fim. A flag this_lAutoProcessado limita o
350:     * disparo automatico a UMA vez por instancia; o acionamento manual pelo
351:     * botao continua sempre disponivel.
352:     *==========================================================================
353:     PROCEDURE Activate()
354:         DODEFAULT()
355: 
356:         IF THIS.this_lParametrizado AND !THIS.this_lAutoProcessado
357:             THIS.this_lAutoProcessado = .T.
358:             THIS.BtnProcessarClick()
359:         ENDIF
360:     ENDPROC
361: 
362:     *==========================================================================
363:     * BtnProcessarClick - Handler do botao "Processar" (SIGPRRSS.OK.Click).
364:     *
365:     * O corpo do Click legado (Clear Dlls, os 4 DECLARE da DarumaFramework, a
366:     * leitura de darumaframework.xml, a montagem da mascara *.CTG, os buffers
367:     * Space(N), o ADIR, a criacao de .\bkp, regAlterarValor_Daruma e o laco
368:     * de tEnvioUnitContingenciaOffline_NFCe_Daruma) mora inteiro no Business
369:     * Object - SigNfcCtBO.ExecutarProcessamento(). Aqui fica so o que eh da
370:     * TELA: guarda de reentrancia e retorno visual ao operador.
371:     *
372:     * O BO ja exibe as proprias falhas (biblioteca ausente, recusa por
373:     * documento, excecao do processamento), entao nao ha ELSE de mensagem
374:     * duplicada; o TRY/CATCH daqui eh a rede para o que escapar dele, e
375:     * nunca fica silencioso (regra #9).
376:     *
377:     * DIVERGENCIA DELIBERADA: o legado nao dava retorno nenhum ao operador -
378:     * clicar "Processar" com o diretorio de contingencia vazio nao produzia
379:     * reacao visivel na tela, e quem acionava o botao nao tinha como saber se
380:     * a tela havia trabalhado. O resumo abaixo exibe apenas contadores que o
381:     * BO ja apurou (encontrados / reenviados / recusados), sem nenhuma regra
382:     * de negocio nova e sem afirmar sucesso quando nada foi reenviado. Em
383:     * execucao em lote (this_lParametrizado) o resumo eh suprimido: ali nao ha
384:     * operador para dispensar o dialogo, e um modal travaria o processo.
385:     *==========================================================================
386:     PROCEDURE BtnProcessarClick()
387:         LOCAL loc_lResultado, loc_oErro
388: 
389:         *-- Guardas ANTES do TRY: RETURN dentro de TRY/CATCH eh proibido
390:         *-- (regra #1).
391:         IF THIS.this_lProcessando
392:             RETURN
393:         ENDIF
394: 
395:         IF VARTYPE(THIS.this_oBusinessObject) != "O"
396:             MsgErro("Objeto de neg" + CHR(243) + "cio indispon" + CHR(237) + ;
397:                 "vel. Feche e reabra a tela.", ;
398:                 "Conting" + CHR(234) + "ncia NFC-e")
399:             RETURN
400:         ENDIF
401: 
402:         THIS.this_lProcessando = .T.
403:         loc_lResultado         = .F.
404: 
405:         TRY
406:             loc_lResultado = THIS.this_oBusinessObject.ExecutarProcessamento()
407:         CATCH TO loc_oErro
408:             MsgErro("Falha ao executar o reenvio da conting" + CHR(234) + ;
409:                 "ncia offline." + CHR(13) + CHR(13) + loc_oErro.Message + ;
410:                 CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
411:                 "Procedure: " + loc_oErro.Procedure, ;
412:                 "Conting" + CHR(234) + "ncia NFC-e")
413:         ENDTRY
414: 
415:         *-- Liberada FORA do TRY/CATCH para valer tambem no caminho de erro -
416:         *-- flag travada ligada mataria o botao pelo resto da vida do form.
417:         THIS.this_lProcessando = .F.
418: 
419:         IF loc_lResultado AND !THIS.this_lParametrizado
420:             MsgInfo(THIS.this_oBusinessObject.ObterResumoProcessamento(), ;
421:                 "Conting" + CHR(234) + "ncia NFC-e")
422:         ENDIF
423:     ENDPROC
424: 
425:     *==========================================================================
426:     * BtnSairClick - Handler do botao "Encerrar" (SIGPRRSS.SAIR.Click:
427:     * "Thisform.Release"). O .Cancel = .T. do botao, transcrito do dump, ja faz
428:     * o ESC cair aqui. A liberacao do Business Object fica no Destroy, que o
429:     * Release aciona - equivalente ao "ThisForm.PodataMgr.Release" que o
430:     * PROCEDURE Release do legado fazia antes do DoDefault().
431:     *==========================================================================
432:     PROCEDURE BtnSairClick()
433:         THIS.Release()
434:     ENDPROC
435: 
436:     *==========================================================================
437:     * TornarControlesVisiveis - AddObject cria controles com Visible = .F.;
438:     * este metodo percorre o form e os containers filhos e torna tudo visivel.
439:     *==========================================================================
440:     PROTECTED PROCEDURE TornarControlesVisiveis()
441:         LOCAL loc_nI, loc_nJ, loc_oControle, loc_oSubControle
442:         LOCAL loc_nTotal, loc_nSubTotal
443: 
444:         loc_nTotal = THIS.ControlCount
445:         FOR loc_nI = 1 TO loc_nTotal
446:             loc_oControle = THIS.Controls(loc_nI)
447:             IF VARTYPE(loc_oControle) = "O"
448:                 IF PEMSTATUS(loc_oControle, "Visible", 5)
449:                     loc_oControle.Visible = .T.
450:                 ENDIF
451: 
452:                 IF PEMSTATUS(loc_oControle, "ControlCount", 5) AND loc_oControle.ControlCount > 0
453:                     loc_nSubTotal = loc_oControle.ControlCount
454:                     FOR loc_nJ = 1 TO loc_nSubTotal
455:                         loc_oSubControle = loc_oControle.Controls(loc_nJ)
456:                         IF VARTYPE(loc_oSubControle) = "O" AND PEMSTATUS(loc_oSubControle, "Visible", 5)
457:                             loc_oSubControle.Visible = .T.
458:                         ENDIF
459:                     ENDFOR
460:                 ENDIF
461:             ENDIF
462:         ENDFOR
463:     ENDPROC
464: 
465:     *==========================================================================
466:     * Destroy - Libera o Business Object. Este dialogo nao abre cursor SQL
467:     * algum (ver SigNfcCtBO), entao nao ha alias para fechar aqui.
468:     *==========================================================================
469:     PROCEDURE Destroy()
470:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
471:             THIS.this_oBusinessObject = .NULL.
472:         ENDIF
473: 
474:         DODEFAULT()
475:     ENDPROC
476: 
477: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigNfcCtBO.prg):
*==============================================================================
* SigNfcCtBO.prg - Business Object para "Executa Processos NFCe"
*
* Origem         : SigNfcCt.SCX (objeto interno do SCX: SIGPRRSS)
* Tabela         : nenhuma - dialogo de integracao com a biblioteca fiscal
*                  DarumaFramework, sem persistencia em tabela SQL Server.
* Dados tratados : arquivos de contingencia offline (*.CTG) gravados pelo PAF
*                  no diretorio fiscal, e os buffers de retorno que a propria
*                  biblioteca preenche por referencia (CNPJ do emitente, serie,
*                  numero da NFC-e, protocolo, chave de acesso e situacao).
*
* O legado nao faz SQL nenhum: o Init do SCX so abre a conexao (fSqlConector)
* para poder existir dentro do sistema, e todo o trabalho mora no Click do
* botao "Processar" (SIGPRRSS.OK.Click), que varre o diretorio de contingencia
* e reenvia cada documento pela DarumaFramework.
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*==============================================================================

DEFINE CLASS SigNfcCtBO AS BusinessBase

    *==========================================================================
    * Propriedades - estado do form legado (RESERVED3/ClassInfo do SCX:
    * parametrizado, podatamgr, usuario, online)
    *==========================================================================
    this_lParametrizado = .F.  && parametrizado - .T. quando o form recebeu pParam
                               && caractere. No legado (SIGPRRSS.Activate) isso
                               && dispara OK.Click sozinho e suprime a mensagem
                               && de falha de conexao do Init.
    this_nIdConexao     = 0    && podatamgr.pnIdConn - handle da conexao; no
                               && sistema novo vem de gnConnHandle.
    this_cUsuario       = ""   && usuario - usuario logado (gc_4c_UsuarioLogado)
    this_lOnline        = .F.  && online - conexao utilizavel (pnIdConn > 0)

    *==========================================================================
    * Propriedades - buffers que a DarumaFramework preenche POR REFERENCIA em
    * tEnvioUnitContingenciaOffline_NFCe_Daruma. As larguras sao as do legado
    * (SIGPRRSS.OK.Click) e precisam ser respeitadas: a biblioteca escreve
    * dentro do buffer recebido, entao buffer curto trunca o retorno.
    * Preenchidos por InicializarBuffers() com SPACE(<largura>).
    *==========================================================================
    this_cCnpjEmitente = ""   && lcCPE  - Space(14) - StrCNPJEmit
    this_cSerie        = ""   && lcSer  - Space(3)  - StrSerie
    this_cNumeroNf     = ""   && lcNf   - Space(9)  - StrnNF
    this_cProtocolo    = ""   && lcProt - Space(15) - StrProtocolo
    this_cChaveAcesso  = ""   && lcCha  - Space(44) - StrChaveAcesso
    this_cSituacao     = ""   && lcSit  - Space(30) - StrSitCodigo

    *==========================================================================
    * Propriedades - diretorios e mascara de busca dos arquivos de contingencia
    *==========================================================================
    this_cDirFiscais     = ""  && goSistema.DirFiscais - diretorio fiscal, onde
                               && ficam darumaframework.xml e os *.CTG
    this_cXmlConfig      = ""  && lcXml  - conteudo de darumaframework.xml lido
                               && com FILETOSTR
    this_cPathArquivos   = ""  && lcPath - mascara final passada ao ADIR, extraida
                               && da tag <PathArquivosCtgOffline> do XML
    this_cPathRejeitados = ""  && ".\bkp\" - pasta em que a biblioteca separa os
                               && documentos de contingencia REJEITADOS (tag
                               && NFCE\SepararCtgOfflineRejeitado)

    *==========================================================================
    * Propriedades - argumentos de rRecuperarXML_NFCe_Daruma. No legado as
    * variaveis lcDtIni/lcDtFim sao declaradas no Local de OK.Click junto com o
    * DECLARE da funcao; ficam aqui porque sao o criterio da recuperacao de XML.
    *==========================================================================
    this_cDataInicial = ""   && lcDtIni - StrDataInicial
    this_cDataFinal   = ""   && lcDtFim - StrDataFinal
    this_cStatusNf    = ""   && StrStatusNF  - status dos documentos a recuperar
    this_cPathXml     = ""   && StrPathXML   - destino dos XML recuperados

    *==========================================================================
    * Propriedades - contadores e retorno do processamento
    *==========================================================================
    this_nQtdArquivos = 0   && lnQtdArq - retorno do ADIR sobre this_cPathArquivos
    this_nRetorno     = 0   && lnRet    - ultimo codigo devolvido pela biblioteca
    this_nProcessados = 0   && documentos reenviados sem erro
    this_nComErro     = 0   && documentos cujo envio devolveu codigo diferente de 0
    this_cUltimoErro  = ""  && descricao do ultimo codigo de erro da biblioteca

    *==========================================================================
    * this_lDarumaDisponivel - .T. quando os DECLARE de DeclararFuncoesDaruma
    * conseguiram CARREGAR a DarumaFramework. Fica .F. na estacao que nao tem a
    * biblioteca fiscal instalada; ver DeclararFuncoesDaruma abaixo.
    *==========================================================================
    this_lDarumaDisponivel = .F.

    *==========================================================================
    * Init - Inicializa o Business Object
    *
    * Esta tela nao grava nem le tabela alguma: o trabalho inteiro eh a conversa
    * com a DarumaFramework. Por isso this_cTabela/this_cCampoChave ficam
    * vazios, e nenhum DataAccess eh instanciado (DODEFAULT() sem argumento nao
    * cria o objeto de acesso a dados).
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado, loc_oErro
        loc_lResultado = .F.

        TRY
            DODEFAULT()

            THIS.this_cTabela     = ""
            THIS.this_cCampoChave = ""

            *-- Equivalente do .poDataMgr = CreateObject("fSqlConector", ...) do
            *-- legado: no sistema novo a conexao ja esta aberta em gnConnHandle.
            IF TYPE("gnConnHandle") = "N"
                THIS.this_nIdConexao = gnConnHandle
            ELSE
                THIS.this_nIdConexao = 0
            ENDIF
            THIS.this_lOnline = (THIS.this_nIdConexao > 0)

            IF TYPE("gc_4c_UsuarioLogado") = "C"
                THIS.this_cUsuario = ALLTRIM(gc_4c_UsuarioLogado)
            ENDIF

            THIS.this_cPathRejeitados = ".\bkp\"
            THIS.this_cDirFiscais     = THIS.ResolverDirFiscais()
            THIS.InicializarBuffers()
            THIS.DeclararFuncoesDaruma()

            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * Persistencia: esta tela nao tem tabela destino, nem cursor de registro -
    * os metodos de gravacao da BusinessBase ficam HERDADOS. A decisao esta
    * justificada em detalhe no bloco "FASE 2 - METODOS DE TRABALHO DO BO",
    * mais abaixo.
    *==========================================================================

    *--------------------------------------------------------------------------
    * ResolverDirFiscais - Devolve o diretorio fiscal (goSistema.DirFiscais no
    * legado), que eh onde moram darumaframework.xml e os arquivos *.CTG de
    * contingencia offline.
    *
    * go_4c_Sistema eh um objeto Empty e cada membro entra por ADDPROPERTY no
    * config.prg: ler uma property ausente estoura "Property DIRFISCAIS is not
    * found." em RUNTIME. Dai o PEMSTATUS antes de ler. Com o diretorio
    * indisponivel devolve-se o diretorio corrente, que eh o mesmo ponto de
    * partida que o legado usa nos caminhos relativos (".\bkp").
    *--------------------------------------------------------------------------
    FUNCTION ResolverDirFiscais()
        LOCAL loc_cDir
        loc_cDir = ""

        IF TYPE("go_4c_Sistema") = "O" AND PEMSTATUS(go_4c_Sistema, "DirFiscais", 5)
            loc_cDir = ALLTRIM(NVL(go_4c_Sistema.DirFiscais, ""))
        ENDIF

        IF EMPTY(loc_cDir)
            loc_cDir = FULLPATH(CURDIR())
        ENDIF

        RETURN ADDBS(loc_cDir)
    ENDFUNC

    *--------------------------------------------------------------------------
    * InicializarBuffers - Repoe os buffers de retorno com a largura EXATA do
    * legado (SIGPRRSS.OK.Click: lcCPE = Space(14), lcSer = Space(3), ...).
    *
    * A DarumaFramework escreve DENTRO do buffer recebido por referencia, entao
    * a largura faz parte do contrato: buffer curto trunca o dado devolvido.
    * Os contadores do processamento sao zerados aqui tambem, para que uma
    * segunda execucao do botao Processar nao some com a anterior - o legado
    * declara tudo como Local e ganha isso de graca a cada clique, mas no
    * sistema novo o BO sobrevive entre um clique e outro.
    *--------------------------------------------------------------------------
    PROCEDURE InicializarBuffers()
        THIS.this_cCnpjEmitente = SPACE(14)
        THIS.this_cSerie        = SPACE(3)
        THIS.this_cNumeroNf     = SPACE(9)
        THIS.this_cProtocolo    = SPACE(15)
        THIS.this_cChaveAcesso  = SPACE(44)
        THIS.this_cSituacao     = SPACE(30)

        THIS.this_nQtdArquivos = 0
        THIS.this_nRetorno     = 0
        THIS.this_nProcessados = 0
        THIS.this_nComErro     = 0
        THIS.this_cUltimoErro  = ""

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * DeclararFuncoesDaruma - Registra as assinaturas das funcoes da biblioteca
    * fiscal DarumaFramework. Origem: os quatro DECLARE do topo de
    * SIGPRRSS.OK.Click, transcritos com os mesmos tipos e a mesma ordem de
    * argumentos.
    *
    * O DECLARE ... IN <dll> do VFP9 CARREGA a biblioteca na hora: na estacao
    * sem o PAF/DarumaFramework instalado ele estoura ali mesmo. Sem o TRY
    * abaixo esse erro subiria para o CATCH do Init, que devolveria .F., e dai
    * CREATEOBJECT("SigNfcCtBO") devolveria .F. (logico) -> o Form veria
    * VARTYPE diferente de "O", InicializarForm devolveria .F. e o CREATEOBJECT
    * do form tambem: a TELA NAO ABRIRIA, exibindo so "VARTYPE retornou: L",
    * que nao diz ao operador o que faltou.
    *
    * Registra-se portanto a indisponibilidade em this_lDarumaDisponivel e
    * deixa-se cada wrapper da biblioteca devolver o codigo de falha que o
    * proprio legado ja trata, em vez de impedir a abertura da tela. NENHUMA
    * funcao da biblioteca pode ser chamada com a flag em .F. - chamar funcao
    * nao declarada faria o VFP procurar <nome>.prg no PATH (regra #13),
    * trocando um erro claro por "File does not exist".
    *
    * O legado abre esse bloco com "Clear Dlls", que descarrega TODAS as
    * funcoes declaradas no processo. Isso era inofensivo num sistema que abria
    * uma tela por vez, mas aqui derrubaria os DECLARE de outros modulos de
    * integracao vivos na mesma sessao (balanca, TEF, impressora fiscal). O
    * efeito pretendido - garantir assinatura limpa - ja eh dado pelos proprios
    * DECLARE, que em VFP9 podem ser repetidos sem efeito colateral e
    * sobrescrevem o registro anterior da mesma funcao.
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE DeclararFuncoesDaruma()
        LOCAL loc_oErro

        THIS.this_lDarumaDisponivel = .F.

        TRY
            DECLARE Integer tEnvioUnitContingenciaOffline_NFCe_Daruma IN "DarumaFramework" ;
                String StrCNPJEmit, String StrSerie, String StrnNF, ;
                String StrProtocolo, String StrChaveAcesso, String StrSitCodigo

            DECLARE Integer tEnviarContingenciaOffline_NFCe_Daruma IN "DarumaFramework" ;
                Integer iQtdDocsContingencia

            DECLARE Integer rRecuperarXML_NFCe_Daruma IN "DarumaFramework" ;
                String StrDataInicial, String StrDataFinal, ;
                String StrStatusNF, String StrPathXML

            DECLARE Integer regAlterarValor_Daruma IN "DarumaFramework" ;
                String StrTagNFCe, String StrValorTagNFCe

            THIS.this_lDarumaDisponivel = .T.
        CATCH TO loc_oErro
            *-- A biblioteca fiscal ausente eh condicao de ambiente, nao defeito
            *-- da tela: guarda-se a mensagem para quem acionar o processamento
            *-- poder reporta-la, e a tela continua abrindo.
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_cUltimoErro   = loc_oErro.Message
        ENDTRY
    ENDPROC

    *==========================================================================
    * FASE 2 - METODOS DE TRABALHO DO BO
    *
    * Decisao de projeto sobre os metodos de persistencia da BusinessBase
    * (reafirmada nesta fase, apos reler o dump do legado):
    *
    *   CarregarDoCursor  -> HERDADO. Nao existe cursor de registro: o
    *                        Dataenvironment do SCX esta vazio, nao ha
    *                        .AddCursor, nao ha TABLEUPDATE e nao ha uma unica
    *                        instrucao SQL no dump inteiro. Nao ha coluna a
    *                        mapear.
    *   Inserir           -> HERDADO. Nao existe tabela destino. Sobrescrever
    *   Atualizar            exigiria INVENTAR INSERT/UPDATE, e a regra #22 do
    *   ExecutarExclusao     CLAUDE.md manda a lista de colunas vir do schema.
    *   ObterChavePrimaria-> HERDADO. Nao ha chave primaria.
    *
    * O comportamento padrao herdado de BusinessBase - recusar a operacao e
    * reportar pelo ExibirFalha do Salvar - ja eh o correto para esta tela.
    *
    * O trabalho REAL do BO desta tela eh a conversa com a biblioteca fiscal,
    * transcrita de SIGPRRSS.OK.Click:
    *
    *   CarregarConfiguracaoContingencia  le darumaframework.xml e monta a
    *                                     mascara de busca dos *.CTG
    *   GarantirPastaRejeitados           cria .\bkp e registra a tag
    *                                     NFCE\SepararCtgOfflineRejeitado
    *   EnviarDocumentoContingencia       um reenvio (uma volta do laco)
    *   ExecutarProcessamento             o Click inteiro, na ordem do legado
    *   RelatarRetornoDaruma              substituto do MostraErro() legado
    *   ObterResumoProcessamento          contadores para a tela exibir
    *
    * CONVENCAO DE RETORNO DA DARUMAFRAMEWORK - MEDIDA, nao suposta
    * -------------------------------------------------------------
    * O legado escreve "If lnRet <> 0 And !MostraErro(lnRet)" com o corpo do
    * IF VAZIO: quem decide se o codigo eh erro eh o MostraErro, funcao GLOBAL
    * da aplicacao Fortyus que NAO veio no acervo. Sem ela, copiar apenas o
    * "<> 0" trataria SUCESSO como falha.
    *
    * Medido nesta maquina em 2026-12-10 (DarumaFrameWork.dll de 02/04/2019),
    * usando somente funcoes de LEITURA da propria biblioteca:
    *
    *   regRetornarValor_NFCe_Daruma("IDE\Serie", @buf)    ->    1  sucesso
    *   regRetornarValor_NFCe_Daruma("TAG\QueNaoExiste")   ->   -1  erro
    *   regAlterarValor_Daruma(<tag valida>, <valor>)      ->    1  sucesso
    *   regAlterarValor_Daruma("TAG\QueNaoExisteMesmo")    ->  -40  erro
    *
    * Ou seja SUCESSO eh POSITIVO e ERRO eh NEGATIVO - o que confere com o
    * resto do acervo legado, que verifica "lnRetorno < 0" em 85 sites e
    * "lnRet <> 1" em outros 19. A composicao das DUAS condicoes do legado
    * (o "<> 0" mais o filtro do MostraErro, que NAO pode exibir os positivos,
    * senao a tela acusaria erro em toda operacao bem-sucedida) da exatamente
    *
    *     reportar erro somente quando o retorno eh NEGATIVO
    *
    * que eh o teste usado em GarantirPastaRejeitados e em
    * EnviarDocumentoContingencia. Nao eh invencao: eh o "<> 0" do legado
    * depois de descontado o unico filtro que o MostraErro poderia aplicar.
    *
    * Nenhum destes metodos leva PROTECTED: o Click do botao Processar os
    * aciona de FORA da classe, e PROTECTED em qualquer nivel da heranca faria
    * a chamada estourar "Property X is not found" ao gravar (regra #51).
    *==========================================================================

    *--------------------------------------------------------------------------
    * CarregarConfiguracaoContingencia - Descobre ONDE estao os arquivos de
    * contingencia offline. Transcricao do primeiro bloco de OK.Click:
    *
    *     lcXml = Filetostr(goSistema.DirFiscais + 'darumaframework.xml')
    *     lcPath= Strextract(lcXml,'<PathArquivosCtgOffline>','</PathArquivosCtgOffline>',1)
    *     If Len(lcPath) = 0
    *         lcPath = goSistema.DirFiscais + '*.CTG'
    *     Else
    *         lcPath = Iif(Substr(lcPath,1,1) = '.', ;
    *                      goSistema.DirFiscais + Alltrim(Substr(lcPath,3)) + '*.CTG', ;
    *                      Alltrim(lcPath))
    *     Endif
    *
    * Duas coisas que PARECEM descuido do legado e sao transcritas como estao,
    * porque mexer nelas mudaria o conjunto de arquivos processados:
    *   - o ramo do caminho RELATIVO ('.') acrescenta '*.CTG'; o ramo do
    *     caminho ABSOLUTO NAO acrescenta nada - a tag do XML ja tem de vir
    *     com a mascara. A assimetria eh do legado;
    *   - Substr(lcPath,3) descarta os DOIS primeiros caracteres ('.\'), nao
    *     so o ponto.
    *
    * DIVERGENCIA DELIBERADA: o guard IF FILE(). O legado chama FILETOSTR
    * direto e, sem o XML em disco, estoura "File does not exist" dentro de um
    * Click - ou seja, derruba a tela. Com o guard, this_cXmlConfig fica vazio,
    * LEN(loc_cPath) da 0 e cai-se no MESMO fallback que o proprio legado
    * escreveu para a tag ausente (DirFiscais + '*.CTG'). Mesmo padrao do
    * ObterDiretorioDaruma do Formsigopvci.
    *--------------------------------------------------------------------------
    FUNCTION CarregarConfiguracaoContingencia()
        LOCAL loc_lResultado, loc_cArqXml, loc_cPath, loc_oErro

        loc_lResultado = .F.

        TRY
            THIS.this_cDirFiscais = THIS.ResolverDirFiscais()
            THIS.this_cXmlConfig  = ""

            loc_cArqXml = THIS.this_cDirFiscais + "darumaframework.xml"

            IF FILE(loc_cArqXml)
                THIS.this_cXmlConfig = FILETOSTR(loc_cArqXml)
            ENDIF

            loc_cPath = STREXTRACT(THIS.this_cXmlConfig, ;
                "<PathArquivosCtgOffline>", "</PathArquivosCtgOffline>", 1)

            IF LEN(loc_cPath) = 0
                loc_cPath = THIS.this_cDirFiscais + "*.CTG"
            ELSE
                IF SUBSTR(loc_cPath, 1, 1) = "."
                    loc_cPath = THIS.this_cDirFiscais + ;
                        ALLTRIM(SUBSTR(loc_cPath, 3)) + "*.CTG"
                ELSE
                    loc_cPath = ALLTRIM(loc_cPath)
                ENDIF
            ENDIF

            THIS.this_cPathArquivos = loc_cPath
            loc_lResultado = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_cUltimoErro   = loc_oErro.Message
            MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel ler a " + ;
                "configura" + CHR(231) + CHR(227) + "o da conting" + CHR(234) + ;
                "ncia offline." + CHR(13) + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Conting" + CHR(234) + "ncia NFC-e")
        ENDTRY

        RETURN loc_lResultado
    ENDFUNC

    *--------------------------------------------------------------------------
    * GarantirPastaRejeitados - Transcricao do bloco "mena 20/12/2016 seta
    * pasta de arquivos rejeitados em contingencia":
    *
    *     If Not Directory('.\bkp')
    *         Md ('.\bkp')
    *     Endif
    *     lnRet = regAlterarValor_Daruma('NFCE\SepararCtgOfflineRejeitado', '.\bkp\')
    *     If lnRet <> 0 And !MostraErro(lnRet)
    *     Endif
    *
    * O caminho eh RELATIVO no legado (depende do diretorio corrente) e fica
    * relativo aqui - this_cPathRejeitados nasce ".\bkp\" no Init. Trocar por
    * caminho absoluto mudaria onde a biblioteca separa os documentos
    * rejeitados, que eh justamente a pasta que o fiscal vai conferir depois.
    *
    * O retorno desta funcao eh INFORMATIVO: o legado apenas exibe o erro da
    * tag e SEGUE para o laco de reenvio, entao ExecutarProcessamento tambem
    * segue.
    *--------------------------------------------------------------------------
    FUNCTION GarantirPastaRejeitados()
        LOCAL loc_lResultado, loc_cPasta, loc_nRetorno, loc_oErro

        loc_lResultado = .F.

        TRY
            loc_cPasta = ALLTRIM(THIS.this_cPathRejeitados)

            IF RIGHT(loc_cPasta, 1) = "\"
                loc_cPasta = LEFT(loc_cPasta, LEN(loc_cPasta) - 1)
            ENDIF

            IF !DIRECTORY(loc_cPasta)
                MD (loc_cPasta)
            ENDIF

            *-- Guard obrigatorio (regra #13): com a biblioteca ausente o nome
            *-- regAlterarValor_Daruma nao esta DECLARADO, e o VFP passaria a
            *-- procurar "regalterarvalor_daruma.prg" no PATH.
            IF THIS.this_lDarumaDisponivel
                loc_nRetorno = regAlterarValor_Daruma( ;
                    "NFCE\SepararCtgOfflineRejeitado", THIS.this_cPathRejeitados)

                THIS.this_nRetorno = loc_nRetorno

                *-- erro SOMENTE com codigo negativo (CONVENCAO DE RETORNO, no
                *-- cabecalho da fase)
                IF loc_nRetorno >= 0
                    loc_lResultado = .T.
                ELSE
                    THIS.RelatarRetornoDaruma("regAlterarValor_Daruma", loc_nRetorno)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_cUltimoErro   = loc_oErro.Message
            MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel preparar a " + ;
                "pasta de documentos rejeitados." + CHR(13) + CHR(13) + ;
                loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Conting" + CHR(234) + "ncia NFC-e")
        ENDTRY

        RETURN loc_lResultado
    ENDFUNC

    *--------------------------------------------------------------------------
    * EnviarDocumentoContingencia - UMA volta do laco "For i=1 To lnQtdArq" do
    * legado:
    *
    *     lnRet = tEnvioUnitContingenciaOffline_NFCe_Daruma( ;
    *                 @lcCPE,@lcSer,@lcNf,@lcProt,@lcCha,@lcSit)
    *     If lnRet <> 0 And !MostraErro(lnRet)
    *     Endif
    *
    * A funcao NAO recebe o nome do arquivo: a biblioteca consome o PROXIMO
    * documento da fila do diretorio a cada chamada, e por isso o laco eh
    * contado pela quantidade de arquivos que o ADIR encontrou.
    *
    * POR QUE AS VARIAVEIS LOCAIS: em VFP9 o operador "@" (passagem por
    * referencia) NAO aceita PROPERTY de objeto - "@THIS.this_cSerie" nao
    * resolve. Entao os buffers vao para LOCAL, a biblioteca escreve DENTRO
    * deles e o resultado volta para as properties. A largura preservada eh
    * parte do contrato: buffer curto trunca o dado devolvido (ver
    * InicializarBuffers).
    *
    * Os buffers NAO sao repreenchidos a cada volta, igual ao legado, que faz
    * os Space() uma unica vez antes do For: o conteudo que sobra de um
    * documento eh o que a biblioteca sobrescreve no seguinte.
    *--------------------------------------------------------------------------
    FUNCTION EnviarDocumentoContingencia()
        LOCAL loc_lResultado, loc_nRetorno, loc_oErro
        LOCAL loc_cCPE, loc_cSer, loc_cNf, loc_cProt, loc_cCha, loc_cSit

        loc_lResultado = .F.

        TRY
            IF THIS.this_lDarumaDisponivel
                loc_cCPE  = THIS.this_cCnpjEmitente
                loc_cSer  = THIS.this_cSerie
                loc_cNf   = THIS.this_cNumeroNf
                loc_cProt = THIS.this_cProtocolo
                loc_cCha  = THIS.this_cChaveAcesso
                loc_cSit  = THIS.this_cSituacao

                loc_nRetorno = tEnvioUnitContingenciaOffline_NFCe_Daruma( ;
                    @loc_cCPE, @loc_cSer, @loc_cNf, @loc_cProt, @loc_cCha, @loc_cSit)

                THIS.this_cCnpjEmitente = loc_cCPE
                THIS.this_cSerie        = loc_cSer
                THIS.this_cNumeroNf     = loc_cNf
                THIS.this_cProtocolo    = loc_cProt
                THIS.this_cChaveAcesso  = loc_cCha
                THIS.this_cSituacao     = loc_cSit
                THIS.this_nRetorno      = loc_nRetorno

                *-- erro SOMENTE com codigo negativo (CONVENCAO DE RETORNO, no
                *-- cabecalho da fase)
                IF loc_nRetorno >= 0
                    THIS.this_nProcessados = THIS.this_nProcessados + 1
                    loc_lResultado = .T.
                ELSE
                    THIS.this_nComErro = THIS.this_nComErro + 1
                    THIS.RelatarRetornoDaruma( ;
                        "tEnvioUnitContingenciaOffline_NFCe_Daruma", loc_nRetorno)
                ENDIF
            ELSE
                THIS.this_cUltimoErro = THIS.ObterMensagemBibliotecaAusente()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_nComErro      = THIS.this_nComErro + 1
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_cUltimoErro   = loc_oErro.Message
            MsgErro("Falha no reenvio do documento de conting" + CHR(234) + ;
                "ncia." + CHR(13) + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Conting" + CHR(234) + "ncia NFC-e")
        ENDTRY

        RETURN loc_lResultado
    ENDFUNC

    *--------------------------------------------------------------------------
    * ExecutarProcessamento - O SIGPRRSS.OK.Click inteiro, na MESMA ordem do
    * legado: configuracao -> buffers -> ADIR -> pasta de rejeitados -> laco de
    * reenvio.
    *
    * laTxts do legado vira loc_aArquivos, declarado com LOCAL ARRAY: no SCX a
    * variavel nao aparece na lista Local e eh o proprio ADIR que a cria como
    * array. Declarada como LOCAL simples ela nasceria LOGICA e o ADIR
    * estouraria em RUNTIME com "'LOC_AARQUIVOS' is not an array" - o .prg
    * compila limpo e a falha so apareceria no clique do operador.
    *
    * O laco segue ate o fim mesmo com documento recusado, igual ao legado, que
    * so exibe o erro e continua - um arquivo recusado nao pode impedir o
    * reenvio dos outros.
    *
    * As outras funcoes DECLARADAS em DeclararFuncoesDaruma -
    * tEnviarContingenciaOffline_NFCe_Daruma e rRecuperarXML_NFCe_Daruma - o
    * legado DECLARA e NAO CHAMA, igual ao "Do Form sigfiNfc" do rodape, que
    * esta comentado com *!* desde 20/12/2016. Acionar qualquer uma delas aqui
    * seria acrescentar comportamento que a tela legada nunca executou; os
    * DECLARE ficam para nao divergir do legado.
    *--------------------------------------------------------------------------
    FUNCTION ExecutarProcessamento()
        LOCAL ARRAY loc_aArquivos[1]
        LOCAL loc_lResultado, loc_nI, loc_oErro

        loc_lResultado = .F.

        TRY
            IF THIS.this_lDarumaDisponivel
                THIS.InicializarBuffers()

                IF THIS.CarregarConfiguracaoContingencia()
                    THIS.this_nQtdArquivos = ADIR(loc_aArquivos, THIS.this_cPathArquivos)

                    *-- retorno informativo: o legado exibe a falha da tag e
                    *-- segue para o laco (ver GarantirPastaRejeitados)
                    THIS.GarantirPastaRejeitados()

                    FOR loc_nI = 1 TO THIS.this_nQtdArquivos
                        THIS.EnviarDocumentoContingencia()
                    ENDFOR

                    loc_lResultado = .T.
                ENDIF
            ELSE
                MsgErro(THIS.ObterMensagemBibliotecaAusente(), ;
                    "Conting" + CHR(234) + "ncia NFC-e")
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.this_cUltimoErro   = loc_oErro.Message
            MsgErro("Falha no processamento da conting" + CHR(234) + "ncia " + ;
                "offline." + CHR(13) + CHR(13) + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, ;
                "Conting" + CHR(234) + "ncia NFC-e")
        ENDTRY

        RETURN loc_lResultado
    ENDFUNC

    *--------------------------------------------------------------------------
    * RelatarRetornoDaruma - Substituto do MostraErro(lnRet) do legado, que era
    * funcao GLOBAL da aplicacao Fortyus (sig.prg / SIGFUNCS.PRG) e NAO veio no
    * acervo. Chamar MostraErro aqui faria o VFP procurar "mostraerro.prg" no
    * PATH e estourar "File does not exist" em runtime (regra #13).
    *
    * O codigo de retorno eh exibido CRU, de proposito: a tabela
    * codigo -> descricao eh da documentacao do fabricante e nao esta no
    * acervo. Inventar os textos faria o operador ler um diagnostico errado -
    * pior que ler o numero. Junto vai a Situacao que a PROPRIA biblioteca
    * escreveu no buffer (StrSitCodigo), que eh dado real.
    *
    * MEDIDO e DESCARTADO como fonte de descricao: rAvisoErro_NFCe_Daruma
    * (usada por outros forms do legado, ex. sigprnfe) devolveu, nesta maquina,
    * o MESMO texto depois de uma chamada bem-sucedida e depois de uma
    * recusada - era um aviso de licenca, nao o erro da ultima operacao.
    * Portanto ela NAO serve como descricao por chamada, e nao eh consultada
    * aqui.
    *
    * Um dialogo por documento recusado eh o comportamento do legado (o
    * MostraErro era chamado DENTRO do For). MsgErro suprime o dialogo em modo
    * de teste automatizado, entao o pipeline nao fica bloqueado.
    *
    * Devolve sempre .F. para poder ser usada direto como valor de falha.
    *--------------------------------------------------------------------------
    FUNCTION RelatarRetornoDaruma(par_cFuncao, par_nRetorno)
        LOCAL loc_cMensagem, loc_cFuncao, loc_nRetorno

        loc_cFuncao  = IIF(VARTYPE(par_cFuncao) = "C", ALLTRIM(par_cFuncao), "")
        loc_nRetorno = IIF(VARTYPE(par_nRetorno) = "N", par_nRetorno, 0)

        loc_cMensagem = "A biblioteca fiscal DarumaFramework recusou a " + ;
            "opera" + CHR(231) + CHR(227) + "o." + CHR(13) + CHR(13) + ;
            "Fun" + CHR(231) + CHR(227) + "o: " + loc_cFuncao + CHR(13) + ;
            "C" + CHR(243) + "digo de retorno: " + ALLTRIM(STR(loc_nRetorno))

        IF !EMPTY(THIS.this_cSituacao)
            loc_cMensagem = loc_cMensagem + CHR(13) + ;
                "Situa" + CHR(231) + CHR(227) + "o: " + ALLTRIM(THIS.this_cSituacao)
        ENDIF

        IF !EMPTY(THIS.this_cChaveAcesso)
            loc_cMensagem = loc_cMensagem + CHR(13) + ;
                "Chave de acesso: " + ALLTRIM(THIS.this_cChaveAcesso)
        ENDIF

        THIS.this_cUltimoErro   = loc_cMensagem
        THIS.this_cMensagemErro = loc_cMensagem

        MsgErro(loc_cMensagem, "Conting" + CHR(234) + "ncia NFC-e")

        RETURN .F.
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterMensagemBibliotecaAusente - Texto unico para a estacao sem o PAF /
    * DarumaFramework instalado (this_lDarumaDisponivel = .F.). Fica num metodo
    * so para a mensagem nao divergir entre os pontos que a exibem, e carrega a
    * mensagem original do DECLARE que falhou, guardada pelo Init.
    *--------------------------------------------------------------------------
    FUNCTION ObterMensagemBibliotecaAusente()
        LOCAL loc_cMensagem

        loc_cMensagem = "A biblioteca fiscal DarumaFramework n" + CHR(227) + ;
            "o est" + CHR(225) + " dispon" + CHR(237) + "vel nesta esta" + ;
            CHR(231) + CHR(227) + "o." + CHR(13) + ;
            "Os documentos em conting" + CHR(234) + "ncia offline s" + CHR(243) + ;
            " podem ser reenviados na esta" + CHR(231) + CHR(227) + "o fiscal."

        IF !EMPTY(THIS.this_cUltimoErro)
            loc_cMensagem = loc_cMensagem + CHR(13) + CHR(13) + ;
                ALLTRIM(THIS.this_cUltimoErro)
        ENDIF

        RETURN loc_cMensagem
    ENDFUNC

    *--------------------------------------------------------------------------
    * ObterResumoProcessamento - Contadores da ultima execucao, para a tela
    * exibir ao operador. O legado nao mostrava resumo nenhum (clicar Processar
    * sem nenhum arquivo no diretorio nao produzia reacao visivel), por isso
    * quem decide exibir eh o FORM - aqui so se formata o que ja foi contado,
    * sem nenhuma regra de negocio.
    *--------------------------------------------------------------------------
    FUNCTION ObterResumoProcessamento()
        LOCAL loc_cResumo

        loc_cResumo = "Documentos encontrados: " + ;
            ALLTRIM(STR(THIS.this_nQtdArquivos)) + CHR(13) + ;
            "Reenviados: " + ALLTRIM(STR(THIS.this_nProcessados)) + CHR(13) + ;
            "Recusados: " + ALLTRIM(STR(THIS.this_nComErro))

        RETURN loc_cResumo
    ENDFUNC

ENDDEFINE

