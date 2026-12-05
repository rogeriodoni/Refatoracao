# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (2)
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [METODO-INEXISTENTE] Metodo 'THIS.Value()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigSnSen.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1956 linhas total):

*-- Linhas 11 a 226:
11: *   CODE -> camadas FormBase / SigSnSenBO, objetos _4c_, prefixos loc_/par_/this_
12: *
13: * USO (os 4 parametros do legado sao todos OPCIONAIS - ver Init):
14: *   loForm = CREATEOBJECT("FormSigSnSen", "FormX", "SIGXXX", "ALTERAR", "USUARIO")
15: *   loForm.Show()
16: *
17: *------------------------------------------------------------------------------
18: * POR QUE ESTE FORM NAO TEM PAGEFRAME
19: *
20: * A arvore de objetos do dump (tasks\task832\SigSnSen_form_codigo_fonte.txt,
21: * SECAO 1) tem 8 objetos e NENHUM com "BaseClass: pageframe": getUsuario,
22: * getSenha, lblNome, lblSenha, Image1 e cntSombra penduram direto em SIGSNSEN,
23: * e lblSombra/lblTitulo ficam dentro de cntSombra. Nao existe Pagina.Lista nem
24: * Pagina.Dados, nem grade, nem botoes CRUD - a tela eh um portao de senha, que
25: * se fecha sozinho pelo Valid dos campos (ThisForm.Release do legado).
26: *
27: * Criar ConfigurarPageFrame/Page1/Page2 aqui significaria inventar uma
28: * superficie que o legado nao tem, contra o PILAR 1. A estrutura base deste
29: * form eh o que ele de fato possui: a classe sobre FormBase, o estado recebido
30: * do chamador, o fundo da janela e a faixa cinza do cabecalho (cnt_4c_Sombra
31: * com lbl_4c_LblSombra + lbl_4c_LblTitulo).
32: *
33: * A faixa eh o PRIMEIRO AddObject do form (regra #11), de modo que todo
34: * controle criado depois desenhe por cima dela. Nao ha re-layout a fazer: a
35: * faixa ocupa Top 0..80 e os controles de entrada do dump
36: * (img_4c_Image1 Top=117, lbl_4c_LblNome Top=113, txt_4c_Usuario Top=106,
37: * lbl_4c_LblSenha Top=146, txt_4c_Senha Top=139) comecam todos abaixo dela.
38: * Tambem nao ha compensacao +29: ela existe para o PageFrame com Top = -29 dos
39: * forms CRUD, e aqui nao ha PageFrame.
40: *
41: *------------------------------------------------------------------------------
42: * CONEXAO - poDataMgr DO LEGADO
43: *
44: * O Init legado monta sua propria conexao e aborta quando ela falha:
45: *     .poDataMgr = CreateObject('fSqlConector', ThisForm.Name)
46: *     If (.poDataMgr.pnIdconn > 0) ... Else
47: *         =Messagebox('Impossivel Efetuar Conexao Com o Servidor...')
48: *         Return .f.
49: *
50: * No sistema novo a conexao eh a global gnConnHandle, aberta uma vez pelo
51: * config.prg. A guarda equivalente fica em ValidarParametros(), que eh PUBLIC
52: * (regra #3) e tem bypass sob gb_4c_ModoTeste/gb_4c_ValidandoUI: o harness
53: * define gnConnHandle = 0 de proposito, e um gate de handle dentro de
54: * InicializarForm faria CREATEOBJECT("FormSigSnSen") devolver .F. logico em
55: * qualquer teste automatizado.
56: *
57: *------------------------------------------------------------------------------
58: * FASE 4/8 - GRID E BOTOES CRUD (Page1): AUSENTES NO LEGADO, nao entregues
59: *
60: * A entrega padrao desta fase (ConfigurarPaginaLista + 6 botoes CRUD ou, no
61: * ramo flat, grd_4c_* + botao + CarregarLista) nao se aplica a este form.
62: * Medido nos 9 objetos do dump (tasks\task832\SigSnSen_form_codigo_fonte.txt):
63: *   - superficie de LISTA: ZERO (nenhum BaseClass grid/pageframe/listbox,
64: *     ZERO AddCursor/pColuna/RecordSource/ControlSource-de-lista/Grade/grd);
65: *   - superficie de BOTAO: ZERO (nenhum BaseClass commandbutton/commandgroup,
66: *     ZERO "PROCEDURE ...Click" em comportamento.json - os unicos metodos sao
67: *     Init/Procedure(Unload/DoForm/Relation)/getUsuario.GotFocus/
68: *     getUsuario.Valid/getSenha.Valid/getSenha.When).
69: *
70: * Mesmo perfil do precedente SIGOPSEN -> Formsigopsen (task799, 2026-11-17),
71: * que fechou esta lacuna da Fase 4 no OrquestradorMigracao.ps1 (ramo CAPTURA:
72: * sem lista estrita E sem botao = sem trabalho para esta fase): outro dialogo
73: * MODAL de senha, container+image+labels+2 textbox, zero grid/botao. O
74: * SigSnSen fecha a si mesmo pelo Valid dos campos (padrao ja implementado na
75: * Fase 3 - este .prg nao chama ThisForm.Release/Hide num botao porque o
76: * legado tambem nao tem botao algum para isso).
77: *
78: * Nao ha, portanto, nada a acrescentar aqui: criar ConfigurarPaginaLista(),
79: * AlternarPagina() ou grd_4c_* inventaria uma superficie de lista que o
80: * legado nunca teve, contra o PILAR 1 (regra ja justificada acima, secao
81: * "POR QUE ESTE FORM NAO TEM PAGEFRAME") e contra a regra de completude (nao
82: * criar metodo/controle sem funcionalidade real por tras).
83: *
84: *------------------------------------------------------------------------------
85: * FASE 5/8 - CAMPOS PRINCIPAIS (PARTE 1): ConfigurarCamposUsuario()
86: *
87: * Como nao existe Page2 de Dados (secao acima), a "pagina de dados" deste
88: * form eh a propria superficie da janela: os campos penduram DIRETO em
89: * SIGSNSEN no legado, e aqui em THIS. Nao ha compensacao +29 a aplicar,
90: * porque nao ha PageFrame com Top = -29.
91: *
92: * Divisao dos 5 controles de dados do dump, metade e metade:
93: *   PARTE 1 (esta fase) -> img_4c_Image1, lbl_4c_LblNome, txt_4c_Usuario
94: *   PARTE 2 (proxima)   -> lbl_4c_LblSenha, txt_4c_Senha
95: *
96: * O corte eh pela LINHA da tela, nao pelo tipo de controle: a linha
97: * "Usuario :" eh uma unidade (rotulo + campo), e o icone vem com ela por
98: * exigencia de z-order - ver a nota em ConfigurarCamposUsuario().
99: *
100: * Todos os controles ficam ABAIXO da faixa do cabecalho (Top 0..80): o mais
101: * alto deles eh txt_4c_Usuario em Top = 106. A faixa continua sendo o
102: * PRIMEIRO AddObject do form (regra #11) e nada precisa ser deslocado.
103: *
104: *------------------------------------------------------------------------------
105: * FASE 6/8 - CAMPOS RESTANTES E LOOKUPS
106: *
107: * SEGUNDA METADE dos campos (ConfigurarCamposSenha): lbl_4c_LblSenha e
108: * txt_4c_Senha, fechando os 5 controles de dados do dump. Com eles a tela
109: * esta completa - o legado nao tem mais nenhum objeto.
110: *
111: * O LOOKUP desta tela eh UM, e esta no Valid do campo usuario:
112: *     loLista = CreateObject('fwBuscaExt', ThisForm.poDataMgr.pnIdConn,
113: *                            'SigCdUsu', 'crListaRemota', 'Usuarios',
114: *                            This.Value, 'Selecao', 500, .f., [Not cAtivos='N'])
115: *     If Not loLista.plAchouRegistro
116: *         loLista.mAddColuna('Usuarios', '', 'Codigo')
117: *         loLista.mAddColuna('NComps',   '', 'Nome')
118: *         loLista.Show()
119: *     EndIf
120: *
121: * Ele vale SO quando Tipo = "USUARIO". No ramo default (SigCdCli) o legado nao
122: * abre lista: chama fAcessoContas(Usuar, [], 'C', This.Value, This, .F.) e, se
123: * ela recusa, exibe 'Acesso Negado...' e limpa o campo - ver a nota em
124: * UsuarioLostFocusExec().
125: *
126: * O picker eh implementado pelo PADRAO A (consulta no CHAMADOR +
127: * FormBuscaAuxiliar sem parametros + DefinirCursor/Mostrar), nunca pelo
128: * PADRAO B (CREATEOBJECT com 9 argumentos): o universo desta busca nao eh
129: * "SigCdUsu inteira", eh "SigCdUsu honrando Not cAtivos = 'N'", que eh
130: * exatamente o SELECT que SigSnSenBO.Buscar() monta. O Padrao B montaria um
131: * SELECT proprio e perderia o filtro.
132: *
133: *------------------------------------------------------------------------------
134: * FASE 6/8 - cnt_4c_BotoesAcao (Salvar / Cancelar): AUSENTE NO LEGADO
135: *
136: * A entrega padrao desta fase inclui um container com Salvar e Cancelar. Este
137: * form nao tem onde pendura-lo: o dump nao tem UM objeto com
138: * "BaseClass: commandbutton" ou "commandgroup", e comportamento.json nao tem
139: * UM metodo "Click" - os 8 metodos do legado sao Init, Load, Release, Unload,
140: * getUsuario.GotFocus, getUsuario.Valid, getSenha.Valid e getSenha.When.
141: *
142: * A tela eh um PORTAO: confirmar eh digitar a senha certa (getSenha.Valid ->
143: * AcessoOk = .t. + Release), cancelar eh digitar a senha errada e responder
144: * "Nao" em "Deseja Digitar Novamente?" (ou estourar as 3 tentativas). Criar
145: * dois botoes aqui inventaria superficie contra o PILAR 1 e duplicaria um
146: * fluxo que ja existe - os dois desfechos moram em SenhaLostFocusExec().
147: * Mesma justificativa que a Fase 4 registrou para grade e botoes CRUD.
148: *
149: *------------------------------------------------------------------------------
150: * FASE 6/8 - COMO O Valid LEGADO FOI LIGADO
151: *
152: * BINDEVENT em "Valid" de TextBox NAO dispara de forma confiavel, e o evento
153: * equivalente eh "LostFocus" - o Valid legado roda ao SAIR do campo. Ligar o
154: * lookup em "KeyPress" sem testar a tecla faria o picker subir a CADA
155: * caractere digitado (regra #47).
156: *
157: * Os dois handlers de LostFocus sao WRAPPERS FINOS sobre um <Nome>Exec(): o
158: * corpo tem RETURN antecipado em vario caminho e, com set/clear da flag de
159: * reentrancia dentro dele, qualquer RETURN deixaria a flag LIGADA para sempre -
160: * e dai o lookup (ou a conferencia de senha) nunca mais rodaria. O wrapper
161: * libera a flag em UMA linha que nenhum RETURN do corpo consegue pular.
162: * Nos IRMAOS do funil (F4 e DblClick) a guarda eh SAVE/RESTORE, nao set/clear.
163: *
164: * O form fecha com Hide(), nunca Release(): o chamador le o resultado DEPOIS
165: * do Show() (o Unload legado devolvia um objeto com .Usuario/.Acesso), e
166: * Release destruiria a instancia antes disso.
167: *
168: *------------------------------------------------------------------------------
169: * FASE 8/8 - CONSOLIDACAO: O QUE SE APLICA E O QUE NAO
170: *
171: * ENTREGUE nesta fase, porque tem referente real no legado:
172: *
173: *   FormParaBO()     - o Valid de cada campo le o CONTROLE
174: *                      ("lcCli = Padr(ThisForm.getUsuario.Value, 10)",
175: *                      "Alltrim(This.Value)") e o Init legado repassa os 4
176: *                      parametros do chamador ao estado da tela. Os tres
177: *                      metodos que precisavam desses valores repetiam o mesmo
178: *                      UPPER(ALLTRIM(NVL(...))) cada um por sua conta; agora ha
179: *                      UM ponto de leitura, com UMA normalizacao.
180: *   BOParaForm()     - "ThisForm.Usuario = This.Value" e
181: *                      "ThisForm.getSenha.Value = ''" do Valid do usuario, mais
182: *                      a gravacao do codigo escolhido no picker.
183: *   LimparCampos()   - "This.Value = ' '" (acesso negado) e "This.Value = []"
184: *                      (sem acesso ao programa), que antes estavam copiados
185: *                      inline nos dois ramos.
186: *   HabilitarCampos()- funil do "PROCEDURE When / Return Not
187: *                      Empty(ThisForm.getUsuario.Value)" de getSenha, mais o
188: *                      travamento dos campos depois de a resposta ter sido
189: *                      publicada (o legado chegava la por Release, que
190: *                      destruia os controles; aqui a janela so eh escondida e
191: *                      os controles continuam vivos em memoria).
192: *   QueryUnload()    - par obrigatorio de todo dialogo que fecha por Hide():
193: *                      sem ele, o caminho de WM_CLOSE DESTROI a instancia e o
194: *                      Release() do chamador estoura "is not an object". Vai ao
195: *                      MESMO funil dos outros desfechos (FecharDialogo).
196: *
197: * NAO ENTREGUES, por ausencia de referente - a mesma medicao das Fases 4 e 6:
198: *
199: *   CarregarLista() / AjustarBotoesPorModo()
200: *       nao ha superficie de LISTA nem de BOTAO nos 9 objetos do dump: zero
201: *       BaseClass grid/pageframe/listbox/commandbutton/commandgroup, zero
202: *       AddCursor/pColuna/RecordSource. Sem grade nao ha o que carregar e sem
203: *       botao nao ha o que ajustar por modo - e nao ha MODO: a tela nao tem
204: *       INCLUIR/ALTERAR/VISUALIZAR, so confere uma senha.
205: *
206: *   BtnSalvarClick() / BtnCancelarClick() / BtnBuscarClick() /
207: *   BtnEncerrarClick()
208: *       o dump nao tem UM objeto "BaseClass: commandbutton" e
209: *       comportamento.json nao tem UM metodo "Click" - os 8 metodos do legado
210: *       sao Init, Load, Release, Unload, getUsuario.GotFocus,
211: *       getUsuario.Valid, getSenha.Valid e getSenha.When. A tela eh um PORTAO
212: *       sem botao algum: ControlBox = .F., Closable = .F., TitleBar = 0.
213: *       CONFIRMAR eh digitar a senha certa (getSenha.Valid -> AcessoOk = .t. +
214: *       Release); CANCELAR eh digitar a senha errada e responder "Nao" em
215: *       "Deseja Digitar Novamente?", ou estourar as 3 tentativas; BUSCAR eh o
216: *       fwBuscaExt que o Valid do usuario abre sozinho, ja implementado em
217: *       AbrirBuscaUsuario(). Nao existe, no legado, saida por desistencia
218: *       imediata - e inventar um botao para ela mudaria o comportamento da
219: *       tela, nao so o visual.
220: *       Criar esses handlers exigiria inventar controle que o legado nao tem
221: *       (contra o PILAR 1 e a regra "NUNCA inventar") ou deixar metodo vazio
222: *       (proibido pela regra de completude). Os desfechos que eles teriam ja
223: *       existem, e todos passam por FecharDialogo().
224: *==============================================================================
225: 
226: DEFINE CLASS FormSigSnSen AS FormBase

*-- Linhas 311 a 554:
311:     this_lDialogoEncerrado = .F.
312: 
313:     *--------------------------------------------------------------------------
314:     * this_cUltimoUsuarioValidado - ultimo codigo JA resolvido. O Valid legado
315:     * roda ao sair do campo; o LostFocus roda em TODA perda de foco, inclusive
316:     * na volta do proprio picker, e sem este guard o SELECT seria repetido (e o
317:     * picker poderia reabrir) a cada ida e volta de foco.
318:     *
319:     * A sentinela nao eh string vazia: vazio eh um valor LEGITIMO do campo
320:     * ("Else -> getSenha.Value = ''" do legado) e tem de ser processado na
321:     * primeira passada.
322:     *--------------------------------------------------------------------------
323:     this_cUltimoUsuarioValidado = "@@SEM VALIDACAO@@"
324: 
325:     *-- this_oBusinessObject e this_cMensagemErro vem declaradas de FormBase.
326: 
327:     *--------------------------------------------------------------------------
328:     * INIT - Recebe os mesmos 4 parametros OPCIONAIS do Lparameters legado.
329:     *
330:     * Todos opcionais, como no legado, que resolve cada um com
331:     * Iif(Type("pXxx")="C", pXxx, ""). Parametro omitido chega ao VFP como
332:     * logico .F., por isso cada atribuicao passa por VARTYPE - nunca
333:     * ALLTRIM(par_cXxx) direto. Nao ha validacao de obrigatoriedade: o harness
334:     * da etapa 06_testForm faz CREATEOBJECT(classe) SEM argumento nenhum, e
335:     * exigir parametro aqui reprovaria o teste sempre.
336:     *
337:     * Os parametros sao guardados ANTES do DODEFAULT porque eh o
338:     * FormBase.Init() que chama InicializarForm(), onde eles sao repassados ao
339:     * BO. DODEFAULT() tambem eh o que aplica SET DATE BRITISH / SET CENTURY ON
340:     * na datasession privada deste form (DataSession = 2 - regra #9.4).
341:     *--------------------------------------------------------------------------
342:     PROCEDURE Init(par_cFormChamar, par_cPrograma, par_cAcesso, par_cTipo)
343:         LOCAL loc_lSucesso
344: 
345:         THIS.this_cFormChamar = IIF(VARTYPE(par_cFormChamar) = "C", ALLTRIM(par_cFormChamar), "")
346:         THIS.this_cPrograma   = IIF(VARTYPE(par_cPrograma) = "C", ALLTRIM(par_cPrograma), "")
347:         THIS.this_cAcesso     = IIF(VARTYPE(par_cAcesso) = "C", ALLTRIM(par_cAcesso), "")
348:         THIS.this_cTipo       = IIF(VARTYPE(par_cTipo) = "C", UPPER(ALLTRIM(par_cTipo)), "")
349: 
350:         loc_lSucesso = DODEFAULT()
351: 
352:         RETURN loc_lSucesso
353:     ENDPROC
354: 
355:     *--------------------------------------------------------------------------
356:     * ValidarParametros - Guarda de conexao, equivalente ao
357:     * "If (.poDataMgr.pnIdconn > 0) ... Else Messagebox(...) / Return .f."
358:     * do Init legado.
359:     *
360:     * PUBLIC de proposito (regra #3): o harness alcanca o metodo de fora da
361:     * classe. O bypass das duas flags de teste vem ANTES de qualquer checagem,
362:     * porque TesteAutomatico.prg define gnConnHandle = 0 como sentinela (nao
363:     * tenta conexao real) e espera que os forms pulem o acesso a dados pelas
364:     * flags, nao pelo handle.
365:     * Ret: .T. quando a tela pode ser montada
366:     *--------------------------------------------------------------------------
367:     PROCEDURE ValidarParametros()
368:         LOCAL loc_lValido
369:         loc_lValido = .T.
370: 
371:         IF TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
372:             RETURN .T.
373:         ENDIF
374:         IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
375:             RETURN .T.
376:         ENDIF
377: 
378:         DO CASE
379:             CASE TYPE("gnConnHandle") != "N"
380:                 MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
381:                     "o Com o Servidor de Banco de Dados...", "CreateObject")
382:                 loc_lValido = .F.
383:             CASE gnConnHandle <= 0
384:                 MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
385:                     "o Com o Servidor de Banco de Dados...", "CreateObject")
386:                 loc_lValido = .F.
387:         ENDCASE
388: 
389:         RETURN loc_lValido
390:     ENDPROC
391: 
392:     *--------------------------------------------------------------------------
393:     * InicializarForm - Monta a estrutura base da tela e o BO.
394:     *
395:     * Ordem: a guarda de conexao sai na frente (e o RETURN dela fica FORA do
396:     * TRY - regra #1); a aparencia e o cabecalho vem antes do BO para que a
397:     * visual seja construida mesmo quando o acesso a dados esta indisponivel,
398:     * que eh o cenario de gb_4c_ValidandoUI.
399:     * Ret: .T. se a tela pode abrir
400:     *--------------------------------------------------------------------------
401:     PROTECTED PROCEDURE InicializarForm()
402:         LOCAL loc_lSucesso, loc_oErro
403:         loc_lSucesso = .F.
404: 
405:         IF !THIS.ValidarParametros()
406:             RETURN .F.
407:         ENDIF
408: 
409:         TRY
410:             THIS.ConfigurarAparencia()
411:             THIS.ConfigurarCabecalho()
412: 
413:             *-- Init legado:
414:             *--   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
415:             *--   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
416:             *-- O SCX guarda "Cadastro de Testes" nos dois labels (sobra do
417:             *-- template do framework) e o Init troca pelo Caption do form.
418:             THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
419:             THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption
420: 
421:             *-- Primeira metade dos campos: o icone de login e a linha
422:             *-- "Usuario :". Vem ANTES da criacao do BO de proposito: o legado
423:             *-- desenha a tela toda independentemente do estado da conexao, e
424:             *-- sob gb_4c_ValidandoUI o BO nem eh exercitado - a visual tem de
425:             *-- existir de todo modo.
426:             THIS.ConfigurarCamposUsuario()
427: 
428:             *-- Segunda metade dos campos: a linha "Senha :". Fecha os 5
429:             *-- controles de dados do dump.
430:             THIS.ConfigurarCamposSenha()
431: 
432:             *-- DEPOIS de TODO AddObject: BINDEVENT em controle que ainda nao
433:             *-- existe falha no proprio bind.
434:             THIS.LigarEventos()
435: 
436:             THIS.this_oBusinessObject = CREATEOBJECT("SigSnSenBO")
437: 
438:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
439:                 *-- Repassa ao BO o estado que o Init legado guardava no form
440:                 *-- (ChamarForm/Programa/Acesso/Tipo) e estagia o conteudo dos
441:                 *-- dois campos. DefinirTipo, dentro dele, alinha a
442:                 *-- tabela/campo-chave de conferencia (SigCdUsu.Usuarios ou
443:                 *-- SigCdCli.IClis).
444:                 THIS.FormParaBO()
445: 
446:                 *-- Init legado: .AcessoOk = .f. / .Usuario = [] / .Tentativas = 0
447:                 THIS.this_oBusinessObject.LimparDados()
448:                 THIS.this_lAcessoOk = .F.
449:                 THIS.this_cUsuario  = ""
450:                 THIS.this_lEmLookup = .F.
451: 
452:                 THIS.this_lEmValidacaoSenha      = .F.
453:                 THIS.this_lDialogoEncerrado      = .F.
454:                 THIS.this_cUltimoUsuarioValidado = "@@SEM VALIDACAO@@"
455: 
456:                 THIS.TornarControlesVisiveis(THIS)
457: 
458:                 *-- DEPOIS do TornarControlesVisiveis, que mexe em Visible e
459:                 *-- nao em Enabled: repoe o When do campo senha
460:                 *-- ("Return Not Empty(ThisForm.getUsuario.Value)"), que com o
461:                 *-- campo usuario em branco nasce travado.
462:                 THIS.HabilitarCampos(.T.)
463: 
464:                 loc_lSucesso = .T.
465:             ELSE
466:                 THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
467:                     "vel criar SigSnSenBO."
468:                 MsgErro(THIS.this_cMensagemErro, ;
469:                     "Confirma" + CHR(231) + CHR(227) + "o de Senha")
470:             ENDIF
471: 
472:         CATCH TO loc_oErro
473:             THIS.this_cMensagemErro = loc_oErro.Message
474:             MsgErro(loc_oErro.Message + CHR(13) + ;
475:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
476:                 "Procedure: " + loc_oErro.Procedure, ;
477:                 "Erro ao inicializar FormSigSnSen")
478:             loc_lSucesso = .F.
479:         ENDTRY
480: 
481:         RETURN loc_lSucesso
482:     ENDPROC
483: 
484:     *--------------------------------------------------------------------------
485:     * ConfigurarAparencia - Fundo da janela.
486:     *
487:     * Dump: Picture = ..\framework\imagens\new_background.jpg. O mesmo arquivo
488:     * existe em vbmp\, que eh a pasta de imagens do sistema novo; usa-se a
489:     * global JA resolvida gc_4c_CaminhoIcones, nunca um caminho remontado a
490:     * partir de gc_4c_CaminhoBase (que nao tem barra final).
491:     * Sem guarda IF FILE(): guarda ali so esconderia um alvo errado, que o VFP
492:     * aceita em silencio sem desenhar nada (regra #25).
493:     *--------------------------------------------------------------------------
494:     PROTECTED PROCEDURE ConfigurarAparencia()
495:         THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
496:     ENDPROC
497: 
498:     *--------------------------------------------------------------------------
499:     * ConfigurarCabecalho - Faixa cinza do cabecalho (cntSombra do legado).
500:     *
501:     * O SCX declara cntSombra.Width = 800 e os dois labels com Width = 769,
502:     * contra um form de Width = 400: eh artefato do Form Designer, que desenhou
503:     * o container quase 400px mais largo que a propria janela. Transcrever
504:     * esses literais recortaria o titulo (controle que passa da area do pai eh
505:     * cortado sem erro nenhum - regra #30), por isso o container acompanha
506:     * THIS.Width e os labels THIS.Width - 20, preservando a margem Left = 10 do
507:     * dump nos dois lados.
508:     *
509:     * Os labels levam AutoSize = .F. com Width E Height explicitos: AutoSize eh
510:     * no-op em Label criado por AddObject e, com WordWrap = .T., ainda DESCARTA
511:     * a Height - a de 46px colapsaria para 25 e cortaria o titulo (regra #23).
512:     * Os valores 40/46 sao os que o proprio Form Designer calculou.
513:     *--------------------------------------------------------------------------
514:     PROTECTED PROCEDURE ConfigurarCabecalho()
515:         THIS.AddObject("cnt_4c_Sombra", "Container")
516:         WITH THIS.cnt_4c_Sombra
517:             .Top         = 0
518:             .Left        = 0
519:             .Width       = THIS.Width
520:             .Height      = 80
521:             .BorderWidth = 0
522:             .BackStyle   = 1
523:             .BackColor   = RGB(100, 100, 100)
524:             .Visible     = .T.
525:         ENDWITH
526: 
527:         *-- Label de sombra (preto, 1px abaixo do titulo, efeito de relevo)
528:         THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
529:         WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
530:             .AutoSize      = .F.
531:             .FontBold      = .T.
532:             .FontName      = "Tahoma"
533:             .FontSize      = 18
534:             .FontUnderline = .F.
535:             .WordWrap      = .T.
536:             .Alignment     = 0
537:             .BackStyle     = 0
538:             .Caption       = THIS.Caption
539:             .Height        = 40
540:             .Left          = 10
541:             .Top           = 18
542:             .Width         = THIS.Width - 20
543:             .ForeColor     = RGB(0, 0, 0)
544:             .Rotation      = 0
545:             .Visible       = .T.
546:         ENDWITH
547: 
548:         *-- Label do titulo (branco sobre o cinza do container OPACO: aqui o
549:         *-- branco eh a cor correta, excecao prevista na regra #12)
550:         THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
551:         WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
552:             .AutoSize    = .F.
553:             .FontBold    = .T.
554:             .FontName    = "Tahoma"

*-- Linhas 594 a 637:
594:     * .Acesso/.Usuario ao chamador (Unload legado). Apontar os campos para um
595:     * cursor inexistente seria DEFEITO, nao cosmetica.
596:     *--------------------------------------------------------------------------
597:     PROTECTED PROCEDURE ConfigurarCamposUsuario()
598: 
599:         *-- Image1 do legado: icone de login.
600:         *--
601:         *-- .Picture vem ANTES de .Width/.Height. Image com Stretch = 0 (o
602:         *-- default, e o dump NAO declara Stretch) descarta a geometria
603:         *-- declarada e assume o tamanho NATURAL do arquivo no instante em que
604:         *-- o Picture eh atribuido - por isso o Picture primeiro, que eh
605:         *-- tambem a ordem do dump. Medido no arquivo: geral_login_60.jpg eh
606:         *-- um PNG de 32x32 (apesar da extensao .jpg), contra os 60x48 que o
607:         *-- SCX declara; logo o legado exibe o icone de 32x32 ancorado no
608:         *-- canto da caixa de 60x48, com o resto transparente - e eh essa
609:         *-- caixa que se transcreve. NUNCA "resolver" isso com Stretch = 1/2,
610:         *-- que deformaria a imagem (regra #25 / Image+Stretch).
611:         THIS.AddObject("img_4c_Image1", "Image")
612:         WITH THIS.img_4c_Image1
613:             .Picture = gc_4c_CaminhoIcones + "geral_login_60.jpg"
614:             .Top     = 117
615:             .Left    = 87
616:             .Width   = 60
617:             .Height  = 48
618:             .Visible = .T.
619:         ENDWITH
620: 
621:         *-- lblNome do legado: rotulo "Usuario :".
622:         *--
623:         *-- Classe do dump: label puro (nao a classe say do Framework), com
624:         *-- AutoSize = .T. Escreve-se AutoSize = .F. com Width E Height
625:         *-- explicitos: AutoSize eh no-op em Label criado por AddObject e,
626:         *-- combinado com WordWrap, chega a descartar a Height (regra #23). O
627:         *-- Width = 51 do dump JA eh o auto-size que o Form Designer calculou,
628:         *-- logo fixa-lo eh reproducao fiel. O dump nao traz Height - 15 eh a
629:         *-- altura de uma linha de Tahoma 8 bold, a mesma usada nos demais
630:         *-- rotulos 8pt do projeto.
631:         *--
632:         *-- Alignment = 0 (texto da esquerda): o dump nao declara Alignment
633:         *-- nem para este nem para lblSenha, e o label puro alinha a esquerda.
634:         *-- 141 + 51 = 192 contra o campo em 194 - os 2px de folga sao o
635:         *-- escalonamento que o legado calculou (regra #23); NUNCA trocar por
636:         *-- Alignment = 1, que jogaria o texto para a borda direita da caixa,
637:         *-- dentro do TextBox.

*-- Linhas 716 a 759:
716:     * tambem nao os vincula, porque esta tela nao edita registro - ela confere
717:     * uma senha e devolve .Acesso/.Usuario ao chamador.
718:     *--------------------------------------------------------------------------
719:     PROTECTED PROCEDURE ConfigurarCamposSenha()
720: 
721:         *-- lblSenha do legado: rotulo "Senha :".
722:         *--
723:         *-- Mesmo tratamento do lbl_4c_LblNome: classe label pura declarando
724:         *-- AutoSize = .T. no dump, escrita aqui como AutoSize = .F. com Width
725:         *-- E Height explicitos, porque AutoSize eh no-op em Label criado por
726:         *-- AddObject e, com WordWrap, chega a descartar a Height (regra #23).
727:         *-- O Width = 43 do dump JA eh o auto-size que o Form Designer
728:         *-- calculou. Height = 15 eh a altura de uma linha de Tahoma 8 bold, a
729:         *-- mesma do rotulo irmao.
730:         *--
731:         *-- Alignment = 0 (texto da esquerda), porque o dump nao declara
732:         *-- Alignment e label puro alinha a esquerda. O Left = 149 eh 8px a
733:         *-- mais que o do rotulo de cima (141) exatamente porque a legenda eh
734:         *-- mais curta: 149 + 43 = 192, o mesmo ponto final do "Usuario :", 2px
735:         *-- antes do campo em 194. Esse escalonamento eh o calculo do legado
736:         *-- (regra #23) - NUNCA trocar por Alignment = 1, que jogaria o texto
737:         *-- para a borda direita da caixa, por cima do TextBox.
738:         *--
739:         *-- Sem TabIndex, pelo mesmo motivo do rotulo irmao: o dump declara 10,
740:         *-- fora da faixa de controles com TabIndex existentes, e valor fora da
741:         *-- faixa eh DESCARTADO em silencio pelo VFP. Label nao tem TabStop,
742:         *-- nao recebe foco e nao participa do ciclo do Tab.
743:         THIS.AddObject("lbl_4c_LblSenha", "Label")
744:         WITH THIS.lbl_4c_LblSenha
745:             .AutoSize   = .F.
746:             .FontBold   = .T.
747:             .FontItalic = .F.
748:             .FontName   = "Tahoma"
749:             .FontSize   = 8
750:             .BackStyle  = 0
751:             .Alignment  = 0
752:             .Caption    = "Senha :"
753:             .Top        = 146
754:             .Left       = 149
755:             .Width      = 43
756:             .Height     = 15
757:             .ForeColor  = RGB(90, 90, 90)
758:             .Visible    = .T.
759:         ENDWITH

*-- Linhas 784 a 1060:
784:         *--
785:         *-- Enabled reproduz o When do legado
786:         *-- ("Return Not Empty(ThisForm.getUsuario.Value)"), calculado por
787:         *-- SenhaEditavel(). When NAO pode ser ligado por BINDEVENT: o bind
788:         *-- DESCARTA o retorno do delegate, entao um When ligado assim nao
789:         *-- bloquearia a entrada no campo (regra #3). Reproduzir When por
790:         *-- Enabled eh o que o projeto ja faz (Formsigopsen, FormCLC).
791:         *-- Divergencia visual conhecida e aceita: o legado deixava o campo com
792:         *-- aparencia normal e apenas inalcancavel pelo foco, enquanto Enabled
793:         *-- o exibe acinzentado. Nao se declaram DisabledBackColor/
794:         *-- DisabledForeColor porque o dump nao as declara (regra #33) - o
795:         *-- estado desabilitado usa o default do VFP.
796:         THIS.AddObject("txt_4c_Senha", "TextBox")
797:         WITH THIS.txt_4c_Senha
798:             .Value        = ""
799:             .FontBold     = .T.
800:             .FontName     = "Tahoma"
801:             .FontShadow   = .F.
802:             .FontSize     = 12
803:             .BackStyle    = 0
804:             .Format       = "K!"
805:             .MaxLength    = 10
806:             .PasswordChar = "*"
807:             .Top          = 139
808:             .Left         = 194
809:             .Width        = 119
810:             .Height       = 30
811:             .ForeColor    = RGB(90, 90, 90)
812:             .TabIndex     = 2
813:             .Enabled      = THIS.SenhaEditavel()
814:             .Visible      = .T.
815:         ENDWITH
816:     ENDPROC
817: 
818:     *--------------------------------------------------------------------------
819:     * LigarEventos - Liga por BINDEVENT os eventos que o legado escreve nos
820:     * controles. Roda DEPOIS de todo AddObject: BINDEVENT em controle que ainda
821:     * nao existe falha no proprio bind.
822:     *
823:     *   getUsuario.GotFocus -> UsuarioGotFocus   (This.Tag = This.Value)
824:     *   getUsuario.Valid    -> UsuarioLostFocus  (+ Exec)
825:     *   getSenha.Valid      -> SenhaLostFocus    (+ Exec)
826:     *   getSenha.When       -> NAO eh ligado - vira Enabled (ver
827:     *                          ConfigurarCamposSenha e AtualizarEstadoSenha)
828:     *
829:     * "LostFocus" e nao "Valid": BINDEVENT em "Valid" de TextBox nao dispara de
830:     * forma confiavel, e o Valid legado roda ao SAIR do campo, que eh
831:     * exatamente o LostFocus. Ligar o lookup em "KeyPress" sem testar a tecla
832:     * faria o picker subir a CADA caractere e o usuario nao conseguiria
833:     * terminar de digitar o codigo (regra #47).
834:     *
835:     * KeyPress e DblClick do campo usuario sao entradas ADICIONAIS do mesmo
836:     * picker, pela convencao do projeto (F4 / duplo clique). Sao aditivas: o
837:     * legado nao tem KeyPress nem DblClick neste form, e nenhuma outra tecla eh
838:     * interceptada.
839:     *
840:     * InteractiveChange do campo usuario mantem o When do campo senha VIVO
841:     * enquanto o usuario digita - no legado o When eh reavaliado a cada
842:     * tentativa de entrar no campo, e Enabled precisa de alguem que o
843:     * recalcule.
844:     *--------------------------------------------------------------------------
845:     PROTECTED PROCEDURE LigarEventos()
846:         BINDEVENT(THIS.txt_4c_Usuario, "GotFocus", THIS, "UsuarioGotFocus")
847:         BINDEVENT(THIS.txt_4c_Usuario, "LostFocus", THIS, "UsuarioLostFocus")
848:         BINDEVENT(THIS.txt_4c_Usuario, "KeyPress", THIS, "UsuarioKeyPress")
849:         BINDEVENT(THIS.txt_4c_Usuario, "DblClick", THIS, "UsuarioDblClick")
850:         BINDEVENT(THIS.txt_4c_Usuario, "InteractiveChange", THIS, "AtualizarEstadoSenha")
851: 
852:         BINDEVENT(THIS.txt_4c_Senha, "LostFocus", THIS, "SenhaLostFocus")
853: 
854:         RETURN
855:     ENDPROC
856: 
857:     *--------------------------------------------------------------------------
858:     * SenhaEditavel - Predicado do When do campo senha legado:
859:     *
860:     *     PROCEDURE When
861:     *     Return Not Empty(ThisForm.getUsuario.Value)
862:     *
863:     * Repare que o legado testa o TEXTBOX, nao o usuario JA RESOLVIDO: basta o
864:     * campo nao estar em branco para o campo senha abrir. Transcrito como esta
865:     * - trocar por "usuario resolvido no BO" fecharia o campo em situacao em
866:     * que o legado o abre.
867:     *
868:     * PUBLIC: usado por AtualizarEstadoSenha e pelos testes do harness.
869:     * Ret: .T. quando o campo senha aceita digitacao
870:     *--------------------------------------------------------------------------
871:     PROCEDURE SenhaEditavel()
872:         IF !PEMSTATUS(THIS, "txt_4c_Usuario", 5)
873:             RETURN .F.
874:         ENDIF
875: 
876:         RETURN !EMPTY(ALLTRIM(NVL(THIS.txt_4c_Usuario.Value, "")))
877:     ENDPROC
878: 
879:     *--------------------------------------------------------------------------
880:     * AtualizarEstadoSenha - Reaplica o When do campo senha em Enabled.
881:     *
882:     * Chamado no fim do InicializarForm, pelo funil de validacao do usuario e
883:     * por BINDEVENT no InteractiveChange do campo usuario, de modo que o estado
884:     * acompanhe a digitacao como o When legado acompanhava.
885:     *
886:     * Delega a HabilitarCampos, que eh o funil: quem precisa so reavaliar o
887:     * When continua chamando este nome (eh o delegate do BINDEVENT e o que os
888:     * testes conhecem), e quem precisa travar a tela inteira chama
889:     * HabilitarCampos(.F.).
890:     *
891:     * PUBLIC: exigencia do BINDEVENT (regra #3) - PROTECTED falharia em
892:     * silencio.
893:     *--------------------------------------------------------------------------
894:     PROCEDURE AtualizarEstadoSenha()
895:         THIS.HabilitarCampos(.T.)
896: 
897:         RETURN
898:     ENDPROC
899: 
900:     *--------------------------------------------------------------------------
901:     * HabilitarCampos - Funil de Enabled dos dois campos da tela.
902:     *
903:     * Reproduz o unico "habilita/desabilita" que o legado tem - o
904:     * "PROCEDURE When / Return Not Empty(ThisForm.getUsuario.Value)" de
905:     * getSenha - e acrescenta o travamento pos-resposta.
906:     *
907:     * O travamento nao eh invencao: no legado o ultimo passo de TODO desfecho
908:     * eh ThisForm.Release, que destroi os controles e com eles qualquer
909:     * possibilidade de voltar a digitar. Aqui a janela eh apenas ESCONDIDA
910:     * (Hide, para o chamador poder ler .Usuario/.Acesso depois do Show), e os
911:     * dois TextBox continuam vivos em memoria - alcancaveis por quem tiver a
912:     * referencia do form. Desabilita-los depois de publicar a resposta eh o que
913:     * reproduz a indisponibilidade que o Release legado produzia.
914:     *
915:     * Por isso this_lDialogoEncerrado tem precedencia sobre o argumento: depois
916:     * de encerrado, nem o InteractiveChange (que chama AtualizarEstadoSenha ->
917:     * HabilitarCampos(.T.)) consegue reabrir a tela.
918:     *
919:     * Nao ha property de estado do BO nesta condicao: o unico predicado eh o
920:     * conteudo do PROPRIO campo usuario, lido por SenhaEditavel(). Ler aqui uma
921:     * flag de BO que nenhum metodo escreve eh o defeito classico desta fase -
922:     * a tela nasceria com o campo morto, sem erro e sem log.
923:     *
924:     * PUBLIC: chamado pelo InicializarForm, pelos funis de validacao, por
925:     * FecharDialogo e pelos testes do harness (PROTECTED reprovaria o harness,
926:     * que chama de fora da classe - regra #3).
927:     *
928:     * Par: par_lHabilitar - .F. trava os dois campos; omitido/.T. = estado
929:     *                       normal (usuario livre, senha conforme o When)
930:     *--------------------------------------------------------------------------
931:     PROCEDURE HabilitarCampos(par_lHabilitar)
932:         LOCAL loc_lHabilitar
933: 
934:         loc_lHabilitar = IIF(PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L", ;
935:             par_lHabilitar, .T.)
936: 
937:         IF THIS.this_lDialogoEncerrado
938:             loc_lHabilitar = .F.
939:         ENDIF
940: 
941:         IF PEMSTATUS(THIS, "txt_4c_Usuario", 5)
942:             THIS.txt_4c_Usuario.Enabled = loc_lHabilitar
943:         ENDIF
944: 
945:         IF PEMSTATUS(THIS, "txt_4c_Senha", 5)
946:             THIS.txt_4c_Senha.Enabled = loc_lHabilitar AND THIS.SenhaEditavel()
947:         ENDIF
948: 
949:         RETURN
950:     ENDPROC
951: 
952:     *--------------------------------------------------------------------------
953:     * LimparCampos - Zera os dois campos da tela.
954:     *
955:     * Eh o "This.Value" que o legado apaga nos dois ramos de recusa do Valid do
956:     * usuario:
957:     *   acesso negado (ramo SigCdCli) -> This.Value = ' '
958:     *   sem acesso ao programa        -> This.Value = []
959:     * e, nos dois casos, o campo senha vai junto - sem usuario o When legado
960:     * fecharia o campo de todo modo.
961:     *
962:     * NAO chama BO.LimparDados(): o nome diz CAMPOS, e o legado nao zera o
963:     * contador de tentativas nesses dois ramos (quem zera eh a troca de usuario
964:     * bem-sucedida, dentro de ValidarUsuario). Zerar aqui daria ao usuario
965:     * tentativas extras de senha a cada recusa.
966:     *
967:     * A sentinela this_cUltimoUsuarioValidado volta a "" porque o campo agora
968:     * esta vazio: eh o estado que o guard de valor-nao-mudou tem de enxergar
969:     * na proxima perda de foco.
970:     *
971:     * PROTECTED: FormBase declara LimparCampos como PROTECTED e VFP9 nao
972:     * permite ALARGAR o escopo de metodo herdado.
973:     *--------------------------------------------------------------------------
974:     PROTECTED PROCEDURE LimparCampos()
975:         IF PEMSTATUS(THIS, "txt_4c_Usuario", 5)
976:             THIS.txt_4c_Usuario.Value = ""
977:         ENDIF
978: 
979:         IF PEMSTATUS(THIS, "txt_4c_Senha", 5)
980:             THIS.txt_4c_Senha.Value = ""
981:         ENDIF
982: 
983:         THIS.this_cUsuarioDigitado       = ""
984:         THIS.this_cSenhaDigitada         = ""
985:         THIS.this_cUltimoUsuarioValidado = ""
986: 
987:         THIS.HabilitarCampos(.T.)
988: 
989:         RETURN .T.
990:     ENDPROC
991: 
992:     *--------------------------------------------------------------------------
993:     * FormParaBO - UNICO ponto de leitura dos campos da tela.
994:     *
995:     * O legado le o controle direto, em cada Valid:
996:     *   getUsuario.Valid -> This.Value           (e ThisForm.Usuario = This.Value)
997:     *   getSenha.Valid   -> lcCli = Padr(ThisForm.getUsuario.Value, 10)
998:     *                       Alltrim(This.Value)
999:     * e o Init legado repassa ao estado da tela os 4 parametros do chamador:
1000:     *   .ChamarForm / .Programa / .Acesso / .Tipo
1001:     *
1002:     * Os dois lados estao aqui. A normalizacao eh UMA: UPPER + ALLTRIM no
1003:     * codigo do usuario (o mesmo que o Format = "K!" do campo ja aplica na
1004:     * digitacao, e que o PADR do legado assume) e ALLTRIM na senha, que eh
1005:     * exatamente o "Alltrim(This.Value)" com que o legado a compara. Antes
1006:     * desta fase cada um dos tres consumidores repetia a sua propria copia
1007:     * dessa expressao.
1008:     *
1009:     * DefinirTipo so eh chamada quando o tipo MUDA: ela recria o objeto
1010:     * DataAccess, e este metodo roda a cada perda de foco dos campos.
1011:     *
1012:     * Campo em BRANCO eh transferido como branco, sem guarda: vazio eh valor
1013:     * LEGITIMO nesta tela - eh o "Else -> ThisForm.getSenha.Value = ''" do
1014:     * Valid do usuario, que tem de ser processado.
1015:     *
1016:     * PROTECTED: FormBase declara FormParaBO como PROTECTED e VFP9 nao permite
1017:     * ALARGAR o escopo de metodo herdado.
1018:     * Ret: .T. quando os valores tambem chegaram ao BO
1019:     *--------------------------------------------------------------------------
1020:     PROTECTED PROCEDURE FormParaBO()
1021:         LOCAL loc_oBO, loc_lSucesso
1022:         loc_lSucesso = .F.
1023: 
1024:         *-- O estagio eh preenchido mesmo sem BO: sob gb_4c_ValidandoUI a tela
1025:         *-- existe e o BO pode nao, e os consumidores leem estas properties.
1026:         THIS.this_cUsuarioDigitado = ""
1027:         THIS.this_cSenhaDigitada   = ""
1028: 
1029:         IF PEMSTATUS(THIS, "txt_4c_Usuario", 5)
1030:             THIS.this_cUsuarioDigitado = UPPER(ALLTRIM(NVL(THIS.txt_4c_Usuario.Value, "")))
1031:         ENDIF
1032: 
1033:         IF PEMSTATUS(THIS, "txt_4c_Senha", 5)
1034:             THIS.this_cSenhaDigitada = ALLTRIM(NVL(THIS.txt_4c_Senha.Value, ""))
1035:         ENDIF
1036: 
1037:         loc_oBO = THIS.this_oBusinessObject
1038: 
1039:         IF VARTYPE(loc_oBO) = "O"
1040:             IF UPPER(ALLTRIM(NVL(loc_oBO.this_cTipo, ""))) != UPPER(ALLTRIM(THIS.this_cTipo))
1041:                 loc_oBO.DefinirTipo(THIS.this_cTipo)
1042:             ENDIF
1043: 
1044:             loc_oBO.this_cFormChamar = THIS.this_cFormChamar
1045:             loc_oBO.this_cPrograma   = THIS.this_cPrograma
1046:             loc_oBO.this_cAcesso     = THIS.this_cAcesso
1047:             loc_oBO.this_cSenha      = THIS.this_cSenhaDigitada
1048: 
1049:             loc_lSucesso = .T.
1050:         ENDIF
1051: 
1052:         RETURN loc_lSucesso
1053:     ENDPROC
1054: 
1055:     *--------------------------------------------------------------------------
1056:     * BOParaForm - Devolve aos campos o que o BO resolveu.
1057:     *
1058:     * Legado, no Valid do usuario:
1059:     *   This.Value = Iif(Lastkey()=27, '', crListaRemota.Usuarios)  (pos-picker)
1060:     *   ThisForm.Usuario = This.Value

*-- Linhas 1081 a 1218:
1081:     * ALARGAR o escopo de metodo herdado.
1082:     * Ret: .T. quando havia BO para espelhar
1083:     *--------------------------------------------------------------------------
1084:     PROTECTED PROCEDURE BOParaForm()
1085:         LOCAL loc_oBO
1086: 
1087:         loc_oBO = THIS.this_oBusinessObject
1088: 
1089:         IF VARTYPE(loc_oBO) != "O"
1090:             RETURN .F.
1091:         ENDIF
1092: 
1093:         IF PEMSTATUS(THIS, "txt_4c_Usuario", 5)
1094:             IF !EMPTY(ALLTRIM(NVL(loc_oBO.this_cUsuario, "")))
1095:                 THIS.txt_4c_Usuario.Value = ALLTRIM(loc_oBO.this_cUsuario)
1096:                 THIS.this_cUsuarioDigitado = UPPER(ALLTRIM(loc_oBO.this_cUsuario))
1097:             ENDIF
1098:         ENDIF
1099: 
1100:         IF PEMSTATUS(THIS, "txt_4c_Senha", 5)
1101:             THIS.txt_4c_Senha.Value  = ALLTRIM(NVL(loc_oBO.this_cSenha, ""))
1102:             THIS.this_cSenhaDigitada = ALLTRIM(NVL(loc_oBO.this_cSenha, ""))
1103:         ENDIF
1104: 
1105:         THIS.MontarRetorno()
1106:         THIS.HabilitarCampos(.T.)
1107: 
1108:         RETURN .T.
1109:     ENDPROC
1110: 
1111:     *--------------------------------------------------------------------------
1112:     * UsuarioGotFocus - GotFocus do campo usuario legado:
1113:     *
1114:     *     PROCEDURE GotFocus
1115:     *     This.Tag = This.Value
1116:     *
1117:     * O legado guarda em Tag o valor que ESTAVA no campo ao receber o foco, e
1118:     * usa isso no Valid para decidir se zera o contador de tentativas
1119:     * ("If (Padr(This.Tag,10) <> Padr(This.Value,10)) -> Tentativas = 0").
1120:     *
1121:     * A DECISAO mora no BO (SigSnSenBO.ValidarUsuario compara o codigo digitado
1122:     * com o this_cUsuario ja resolvido, que eh o mesmo valor que o Tag carrega
1123:     * nos caminhos reais). Tag eh transcrita de todo modo porque eh o estado
1124:     * que o legado mantem no proprio controle.
1125:     *
1126:     * Tag eh propriedade de tipo CHARACTER apenas - por isso o ALLTRIM/NVL em
1127:     * vez de atribuir .Value cru.
1128:     *
1129:     * PUBLIC: exigencia do BINDEVENT.
1130:     *--------------------------------------------------------------------------
1131:     PROCEDURE UsuarioGotFocus()
1132:         IF PEMSTATUS(THIS, "txt_4c_Usuario", 5)
1133:             THIS.txt_4c_Usuario.Tag = ALLTRIM(NVL(THIS.txt_4c_Usuario.Value, ""))
1134:         ENDIF
1135: 
1136:         RETURN
1137:     ENDPROC
1138: 
1139:     *--------------------------------------------------------------------------
1140:     * UsuarioLostFocus - Equivalente ao Valid do campo usuario legado.
1141:     *
1142:     * WRAPPER FINO, so para a guarda de reentrancia: o corpo fica em
1143:     * UsuarioLostFocusExec() porque ele tem RETURN antecipado em varios
1144:     * caminhos (BO ausente, valor ja validado) e, com set/clear no proprio
1145:     * corpo, qualquer um desses RETURN deixaria a flag LIGADA para sempre - e
1146:     * dai o lookup nunca mais abriria (regra #47). O wrapper libera a flag em
1147:     * UMA linha que nenhum RETURN do corpo consegue pular.
1148:     *
1149:     * A reentrancia eh real: o picker eh MODAL, tira o foco do campo e faz o
1150:     * proprio LostFocus disparar de novo; sem a guarda abririam DOIS dialogos
1151:     * empilhados (regra #37).
1152:     *
1153:     * this_lDialogoEncerrado barra a passada que acontece DEPOIS do Hide():
1154:     * esconder a janela faz o campo com foco perder o foco, e revalidar ali
1155:     * sobrescreveria a resposta ja publicada ao chamador.
1156:     *
1157:     * PUBLIC: BINDEVENT so funciona com metodo PUBLIC - PROTECTED falha em
1158:     * silencio (regra #3).
1159:     *--------------------------------------------------------------------------
1160:     PROCEDURE UsuarioLostFocus()
1161:         IF THIS.this_lEmLookup OR THIS.this_lDialogoEncerrado
1162:             RETURN
1163:         ENDIF
1164: 
1165:         THIS.this_lEmLookup = .T.
1166:         THIS.UsuarioLostFocusExec()
1167:         THIS.this_lEmLookup = .F.
1168: 
1169:         RETURN
1170:     ENDPROC
1171: 
1172:     *--------------------------------------------------------------------------
1173:     * UsuarioLostFocusExec - Corpo do Valid do campo usuario legado, na ordem
1174:     * em que o legado o escreve:
1175:     *
1176:     *   If Not Empty(This.Value)
1177:     *       If (ThisForm.Tipo = 'USUARIO')
1178:     *           loLista = CreateObject('fwBuscaExt', ..., 'SigCdUsu', ...,
1179:     *                                  'Usuarios', This.Value, ...,
1180:     *                                  [Not cAtivos='N'])
1181:     *           If Not loLista.plAchouRegistro -> mAddColuna x2 + Show
1182:     *           This.Value = Iif(Lastkey()=27, '', crListaRemota.Usuarios)
1183:     *       Else
1184:     *           If !fAcessoContas(Usuar, [], 'C', This.Value, This, .F.)
1185:     *               MessageBox('Acesso Negado...', 48, '')
1186:     *               This.Value = ' '
1187:     *               Return(.F.)
1188:     *       ThisForm.Usuario = This.Value
1189:     *       If (Padr(This.Tag,10) <> Padr(This.Value,10)) -> Tentativas = 0
1190:     *       If Not Empty(This.Value) And Not Empty(ThisForm.Programa)
1191:     *           llAce = fChecaAcesso(Programa, Acesso, .f., This.Value)
1192:     *           If Not llAce -> MessageBox(...) / This.Value = [] /
1193:     *                           ThisForm.Release
1194:     *   Else
1195:     *       ThisForm.getSenha.Value = ''
1196:     *   EndIf
1197:     *   This.Refresh
1198:     *
1199:     * TRES desvios deliberados:
1200:     *
1201:     * (1) O ramo "USUARIO" nao reproduz a atribuicao INCONDICIONAL
1202:     *     "This.Value = Iif(Lastkey()=27, '', crListaRemota.Usuarios)". Com o
1203:     *     picker dispensado por outro caminho que nao o ESC, o legado grava no
1204:     *     campo o codigo do registro em que o cursor por acaso parou - isto eh,
1205:     *     o usuario digita um codigo, desiste da lista e o campo volta
1206:     *     preenchido com OUTRO usuario. Aqui o codigo eh gravado apenas quando
1207:     *     houve selecao de fato, e o que o usuario digitou nunca eh APAGADO
1208:     *     quando nao houve (regras #37 e #50). O desfecho eh o mesmo do legado
1209:     *     - nao autentica e o dialogo continua aberto -, sem a troca de valor
1210:     *     nas costas do usuario.
1211:     *
1212:     * (2) O ramo default (SigCdCli) chama fAcessoContas SEM os dois ultimos
1213:     *     argumentos do legado (o proprio TextBox e .F.), e nao abre lista.
1214:     *     Com objeto nesses argumentos a funcao entra no ramo de lookup com UI
1215:     *     e AUTO-PREENCHE o campo com o primeiro registro que CONTENHA o valor
1216:     *     digitado, mesmo sem escolha do usuario - defeito ja catalogado no
1217:     *     projeto. Sem objeto ela faz match EXATO, que eh a semantica de
1218:     *     "Acesso Negado...". A chamada mora no BO

*-- Linhas 1232 a 1580:
1232:     *
1233:     * PUBLIC: chamado pelo wrapper e pelos testes do harness.
1234:     *--------------------------------------------------------------------------
1235:     PROCEDURE UsuarioLostFocusExec()
1236:         LOCAL loc_oBO, loc_cValor, loc_lAchou, loc_lProsseguir, loc_oErro
1237: 
1238:         loc_oBO = THIS.this_oBusinessObject
1239: 
1240:         IF VARTYPE(loc_oBO) != "O" OR !PEMSTATUS(THIS, "txt_4c_Usuario", 5)
1241:             RETURN
1242:         ENDIF
1243: 
1244:         *-- UNICO ponto de leitura dos campos (e repasse dos parametros do
1245:         *-- chamador ao BO): o legado le "This.Value" direto aqui dentro.
1246:         THIS.FormParaBO()
1247:         loc_cValor = THIS.this_cUsuarioDigitado
1248: 
1249:         *-- Guard de valor-nao-mudou: o Valid legado roda ao sair do campo; o
1250:         *-- LostFocus roda em TODA perda de foco, inclusive na volta do proprio
1251:         *-- picker.
1252:         IF loc_cValor == THIS.this_cUltimoUsuarioValidado
1253:             RETURN
1254:         ENDIF
1255: 
1256:         loc_lAchou      = .F.
1257:         loc_lProsseguir = .T.
1258: 
1259:         TRY
1260:             IF EMPTY(loc_cValor)
1261:                 *-- Legado: "Else ThisForm.getSenha.Value = ''". Campo vazio
1262:                 *-- nao eh erro: nao valida nada, so limpa a senha. O
1263:                 *-- AtualizarEstadoSenha no fim deste metodo volta a travar o
1264:                 *-- campo senha, como o When legado faria.
1265:                 *--
1266:                 *-- ValidarUsuario("") zera this_cSenha no BO, e eh BOParaForm
1267:                 *-- que leva esse zero ao campo - eh o "getSenha.Value = ''" do
1268:                 *-- legado, chegando pelo caminho normal de volta em vez de uma
1269:                 *-- atribuicao solta.
1270:                 loc_oBO.ValidarUsuario("")
1271:                 THIS.BOParaForm()
1272: 
1273:                 THIS.this_cUltimoUsuarioValidado = loc_cValor
1274:                 loc_lProsseguir                  = .F.
1275:             ENDIF
1276: 
1277:             IF loc_lProsseguir
1278:                 IF UPPER(ALLTRIM(THIS.this_cTipo)) == "USUARIO"
1279:                     *-- fwBuscaExt do legado: tenta o match EXATO e, so quando
1280:                     *-- nao acha, abre a lista. SigSnSenBO.ValidarUsuario eh o
1281:                     *-- match exato honrando [Not cAtivos='N'].
1282:                     loc_lAchou = loc_oBO.ValidarUsuario(loc_cValor)
1283: 
1284:                     IF !loc_lAchou
1285:                         *-- "If Not loLista.plAchouRegistro -> loLista.Show()".
1286:                         *-- Falha de CONSULTA tambem cai aqui, e eh o proprio
1287:                         *-- AbrirBuscaUsuario quem a reporta - no legado era o
1288:                         *-- Init do fwBuscaExt que reclamava, pelo mesmo motivo.
1289:                         IF THIS.AbrirBuscaUsuario()
1290:                             *-- AbrirBuscaUsuario ja atualizou o estagio com o
1291:                             *-- codigo escolhido na lista
1292:                             loc_cValor = THIS.this_cUsuarioDigitado
1293:                             loc_lAchou = loc_oBO.ValidarUsuario(loc_cValor)
1294:                         ENDIF
1295:                     ENDIF
1296:                 ELSE
1297:                     *-- Ramo default (SigCdCli): fAcessoContas sem UI, no BO.
1298:                     loc_lAchou = loc_oBO.ValidarUsuario(loc_cValor)
1299: 
1300:                     IF !loc_lAchou
1301:                         *-- Legado: MessageBox('Acesso Negado...', 48, '') +
1302:                         *-- This.Value = ' ' + Return(.F.)
1303:                         MsgAviso(IIF(EMPTY(ALLTRIM(NVL(loc_oBO.this_cMensagemErro, ""))), ;
1304:                             "Acesso Negado...", ALLTRIM(loc_oBO.this_cMensagemErro)), ;
1305:                             "Aten" + CHR(231) + CHR(227) + "o")
1306: 
1307:                         THIS.LimparCampos()
1308:                         loc_cValor = ""
1309:                     ENDIF
1310:                 ENDIF
1311: 
1312:                 THIS.this_cUltimoUsuarioValidado = loc_cValor
1313: 
1314:                 IF loc_lAchou
1315:                     *-- Legado: ThisForm.Usuario = This.Value (mais o
1316:                     *-- "getSenha.Value = ''" que o BO sinaliza zerando
1317:                     *-- this_cSenha). O contador de tentativas ja foi zerado
1318:                     *-- dentro do BO quando o codigo mudou.
1319:                     THIS.BOParaForm()
1320: 
1321:                     *-- Legado: If Not Empty(This.Value) And
1322:                     *--         Not Empty(ThisForm.Programa) -> fChecaAcesso
1323:                     IF !loc_oBO.VerificarAcessoPrograma(loc_cValor)
1324:                         MsgErro(IIF(EMPTY(ALLTRIM(NVL(loc_oBO.this_cMensagemErro, ""))), ;
1325:                             "O Usu" + CHR(225) + "rio " + loc_cValor + " N" + CHR(227) + ;
1326:                             "o Possui Acesso Para Efetuar a Libera" + CHR(231) + ;
1327:                             CHR(227) + "o!!!", ALLTRIM(loc_oBO.this_cMensagemErro)), ;
1328:                             "Programa : " + ALLTRIM(THIS.this_cPrograma) + ;
1329:                             " - Par" + CHR(226) + "metro : " + ALLTRIM(THIS.this_cAcesso))
1330: 
1331:                         *-- Legado: This.Value = [] + ThisForm.Release
1332:                         THIS.LimparCampos()
1333:                         THIS.FecharDialogo()
1334:                     ENDIF
1335:                 ELSE
1336:                     THIS.this_cUsuario  = ""
1337:                     THIS.this_lAcessoOk = .F.
1338:                 ENDIF
1339:             ENDIF
1340:         CATCH TO loc_oErro
1341:             MsgErro(loc_oErro.Message + CHR(13) + ;
1342:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1343:                 "Procedure: " + loc_oErro.Procedure, ;
1344:                 "Erro ao validar o usu" + CHR(225) + "rio")
1345:         ENDTRY
1346: 
1347:         *-- Legado: This.Refresh (ultima linha do Valid)
1348:         THIS.AtualizarEstadoSenha()
1349:         THIS.txt_4c_Usuario.Refresh()
1350: 
1351:         RETURN
1352:     ENDPROC
1353: 
1354:     *--------------------------------------------------------------------------
1355:     * UsuarioKeyPress - Entrada ADICIONAL do picker pela tecla F4 (115),
1356:     * convencao do projeto. O legado nao tem KeyPress neste form.
1357:     *
1358:     * F4 chama AbrirBuscaUsuario() DIRETO em vez de delegar ao funil do
1359:     * LostFocus: o funil comeca tratando "campo vazio" como "nao valida nada",
1360:     * e F4 com o campo em branco tem de ABRIR A LISTA COMPLETA.
1361:     *
1362:     * Nenhuma outra tecla eh interceptada: o IF sem ELSE deixa a digitacao
1363:     * seguir normalmente. Sem este teste de tecla o picker subiria a CADA
1364:     * caractere (regra #47).
1365:     *
1366:     * A guarda de reentrancia aqui eh SAVE/RESTORE, nao set/clear: este handler
1367:     * pode ser alcancado de dentro de um fluxo que ja ligou a flag, e um clear
1368:     * simples a liberaria cedo demais (regra #47).
1369:     *
1370:     * LPARAMETERS obrigatorio - handler de KeyPress sem os parametros do evento
1371:     * estoura a cada tecla (regra #3).
1372:     *
1373:     * PUBLIC: exigencia do BINDEVENT.
1374:     *--------------------------------------------------------------------------
1375:     PROCEDURE UsuarioKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1376:         LOCAL loc_lEmLookupAnt
1377: 
1378:         IF PCOUNT() < 1 OR VARTYPE(par_nKeyCode) != "N"
1379:             RETURN
1380:         ENDIF
1381: 
1382:         IF par_nKeyCode = 115 AND !THIS.this_lDialogoEncerrado
1383:             loc_lEmLookupAnt    = THIS.this_lEmLookup
1384:             THIS.this_lEmLookup = .T.
1385:             THIS.AbrirBuscaUsuario()
1386:             THIS.this_lEmLookup = loc_lEmLookupAnt
1387: 
1388:             THIS.AtualizarEstadoSenha()
1389:         ENDIF
1390: 
1391:         RETURN
1392:     ENDPROC
1393: 
1394:     *--------------------------------------------------------------------------
1395:     * UsuarioDblClick - Terceira entrada do mesmo picker, pela convencao do
1396:     * projeto (duplo clique no campo com lookup). Aditiva, como o F4.
1397:     *
1398:     * Guarda SAVE/RESTORE pelo mesmo motivo do UsuarioKeyPress.
1399:     *
1400:     * PUBLIC: exigencia do BINDEVENT.
1401:     *--------------------------------------------------------------------------
1402:     PROCEDURE UsuarioDblClick()
1403:         LOCAL loc_lEmLookupAnt
1404: 
1405:         IF THIS.this_lDialogoEncerrado
1406:             RETURN
1407:         ENDIF
1408: 
1409:         loc_lEmLookupAnt    = THIS.this_lEmLookup
1410:         THIS.this_lEmLookup = .T.
1411:         THIS.AbrirBuscaUsuario()
1412:         THIS.this_lEmLookup = loc_lEmLookupAnt
1413: 
1414:         THIS.AtualizarEstadoSenha()
1415: 
1416:         RETURN
1417:     ENDPROC
1418: 
1419:     *--------------------------------------------------------------------------
1420:     * AbrirBuscaUsuario - O UNICO picker desta tela. Legado, dentro do Valid do
1421:     * campo usuario:
1422:     *
1423:     *   loLista = CreateObject('fwBuscaExt', ThisForm.poDataMgr.pnIdConn,
1424:     *                          'SigCdUsu', 'crListaRemota', 'Usuarios',
1425:     *                          This.Value, 'Selecao', 500, .f.,
1426:     *                          [Not cAtivos='N'])
1427:     *   If Not loLista.plAchouRegistro
1428:     *       loLista.mAddColuna('Usuarios', '', 'Codigo')
1429:     *       loLista.mAddColuna('NComps',   '', 'Nome')
1430:     *       loLista.Show()
1431:     *   EndIf
1432:     *
1433:     * PADRAO A (consulta no CHAMADOR + FormBuscaAuxiliar SEM parametros +
1434:     * DefinirCursor/Mostrar), nunca o PADRAO B (CREATEOBJECT com os 9
1435:     * argumentos): o Padrao B monta um "SELECT * FROM <tabela>" proprio, e o
1436:     * universo desta busca nao eh "SigCdUsu inteira" - eh SigCdUsu honrando
1437:     * [Not cAtivos = 'N'], que eh exatamente o SELECT que
1438:     * SigSnSenBO.Buscar() monta, com os aliases Cods/Descs. No Padrao B o
1439:     * filtro de ativos se perderia e a lista ofereceria usuario inativo.
1440:     *
1441:     * Buscar(prefixo) filtra por LIKE '<prefixo>%' em codigo OU nome. Universo
1442:     * vazio COM prefixo nao eh erro: recarrega a lista COMPLETA, para o usuario
1443:     * poder escolher em vez de ficar sem nada (regra #50). Lista completa
1444:     * tambem vazia devolve .F. sem abrir picker VAZIO (regra #36), e quem
1445:     * chamou decide.
1446:     *
1447:     * As legendas das colunas sao as do legado ("Codigo" e "Nome").
1448:     * DefinirCursor cria as duas colunas usando o NOME do campo como titulo
1449:     * (sairiam "Cods"/"Descs"), por isso os titulos sao reescritos em seguida
1450:     * em this_aColunas[n, 3].
1451:     *
1452:     * O valor eh gravado no campo SOMENTE quando houve selecao, e o codigo
1453:     * digitado NUNCA eh apagado quando nao houve (regras #37 e #50).
1454:     *
1455:     * Release() ao final, depois de ler o resultado: FormBuscaAuxiliar fecha
1456:     * com Hide() justamente para o chamador poder ler as properties.
1457:     *
1458:     * PUBLIC: eh o funil do lookup, chamado pelo LostFocus, pelo F4 e pelo
1459:     * DblClick.
1460:     * Ret: .T. quando o usuario escolheu um registro na lista
1461:     *--------------------------------------------------------------------------
1462:     PROCEDURE AbrirBuscaUsuario()
1463:         LOCAL loc_oBO, loc_oBusca, loc_cPrefixo, loc_lSelecionou
1464: 
1465:         loc_lSelecionou = .F.
1466:         loc_oBO         = THIS.this_oBusinessObject
1467: 
1468:         IF VARTYPE(loc_oBO) != "O" OR !PEMSTATUS(THIS, "txt_4c_Usuario", 5)
1469:             RETURN .F.
1470:         ENDIF
1471: 
1472:         *-- Mesmo ponto de leitura dos funis de validacao: o prefixo eh o que
1473:         *-- esta no campo ("This.Value" que o legado passa ao fwBuscaExt).
1474:         THIS.FormParaBO()
1475:         loc_cPrefixo = THIS.this_cUsuarioDigitado
1476: 
1477:         IF !loc_oBO.Buscar(loc_cPrefixo)
1478:             MsgErro(IIF(EMPTY(ALLTRIM(NVL(loc_oBO.this_cMensagemErro, ""))), ;
1479:                 "Favor Reinicializar o Processo!!!", ALLTRIM(loc_oBO.this_cMensagemErro)), ;
1480:                 "Falha na Conex" + CHR(227) + "o (SigSnSen - Sele" + CHR(231) + CHR(227) + "o)")
1481:             RETURN .F.
1482:         ENDIF
1483: 
1484:         *-- Nada com o prefixo digitado: cai para a lista completa em vez de
1485:         *-- deixar o usuario sem opcao (regra #50)
1486:         IF !EMPTY(loc_cPrefixo)
1487:             IF !USED("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
1488:                 loc_oBO.Buscar("")
1489:             ENDIF
1490:         ENDIF
1491: 
1492:         *-- Nem com a lista completa ha registro: nao abre picker vazio
1493:         IF !USED("cursor_4c_Dados") OR RECCOUNT("cursor_4c_Dados") = 0
1494:             RETURN .F.
1495:         ENDIF
1496: 
1497:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1498: 
1499:         IF VARTYPE(loc_oBusca) = "O"
1500:             loc_oBusca.DefinirCursor("cursor_4c_Dados", "Cods", "Descs", ;
1501:                 "Sele" + CHR(231) + CHR(227) + "o")
1502:             loc_oBusca.this_aColunas[1, 3] = "C" + CHR(243) + "digo"
1503:             loc_oBusca.this_aColunas[2, 3] = "Nome"
1504: 
1505:             IF loc_oBusca.Mostrar()
1506:                 *-- Legado: This.Value = crListaRemota.Usuarios. A escrita eh
1507:                 *-- DIRETA no campo (e no estagio de leitura), nao por
1508:                 *-- BOParaForm: neste ponto o BO ainda nao resolveu o codigo
1509:                 *-- escolhido - quem valida eh o chamador deste funil, na linha
1510:                 *-- seguinte ao retorno.
1511:                 THIS.txt_4c_Usuario.Value  = loc_oBusca.cCodigoSelecionado
1512:                 THIS.this_cUsuarioDigitado = UPPER(ALLTRIM(NVL(loc_oBusca.cCodigoSelecionado, "")))
1513:                 THIS.txt_4c_Usuario.Refresh()
1514:                 loc_lSelecionou = .T.
1515:             ENDIF
1516: 
1517:             loc_oBusca.Release()
1518:         ENDIF
1519: 
1520:         RETURN loc_lSelecionou
1521:     ENDPROC
1522: 
1523:     *--------------------------------------------------------------------------
1524:     * SenhaLostFocus - Equivalente ao Valid do campo senha legado, que eh o
1525:     * fluxo de ACAO desta tela: eh aqui que o acesso eh concedido ou recusado.
1526:     *
1527:     * WRAPPER FINO, so para a guarda de reentrancia, pelo mesmo desenho do
1528:     * UsuarioLostFocus: o corpo tem RETURN antecipado (BO ausente, campo
1529:     * usuario em branco) e, com set/clear no proprio corpo, qualquer um desses
1530:     * RETURN deixaria a flag LIGADA para sempre - e dai a senha nunca mais
1531:     * seria conferida e o portao ficaria impossivel de passar (regra #47).
1532:     *
1533:     * A reentrancia eh real: o corpo exibe "Deseja Digitar Novamente?", que eh
1534:     * MODAL, tira o foco do campo senha e faz o proprio LostFocus disparar de
1535:     * novo - sem a guarda a mesma senha seria conferida em cascata e o usuario
1536:     * levaria o dialogo repetido (regra #37).
1537:     *
1538:     * PUBLIC: BINDEVENT so funciona com metodo PUBLIC (regra #3).
1539:     *--------------------------------------------------------------------------
1540:     PROCEDURE SenhaLostFocus()
1541:         IF THIS.this_lEmValidacaoSenha OR THIS.this_lDialogoEncerrado
1542:             RETURN
1543:         ENDIF
1544: 
1545:         THIS.this_lEmValidacaoSenha = .T.
1546:         THIS.SenhaLostFocusExec()
1547:         THIS.this_lEmValidacaoSenha = .F.
1548: 
1549:         RETURN
1550:     ENDPROC
1551: 
1552:     *--------------------------------------------------------------------------
1553:     * SenhaLostFocusExec - Corpo do Valid do campo senha legado:
1554:     *
1555:     *   lcCli = Padr(ThisForm.getUsuario.Value, 10)
1556:     *   Select Senhas From SigCdUsu Where Usuarios = '<lcCli>'   (Tipo USUARIO)
1557:     *   Select Senhas From SigCdCli Where IClis    = '<lcCli>'   (default)
1558:     *   If (SqlExecute(lcQuery,'LocalCli') < 1)
1559:     *       MessageBox('Favor Reinicializar o Processo!!!', 16,
1560:     *                  'Falha na Conexao (SigSnSen - LocalCli)')
1561:     *       Return 0
1562:     *   Go Top In LocalCli
1563:     *   lcSen = fCriptografar(LocalCli.Senhas)
1564:     *   If (Alltrim(This.Value) = Alltrim(lcSen))
1565:     *       ThisForm.AcessoOk = .t. / ThisForm.Release()
1566:     *   Else
1567:     *       ThisForm.AcessoOk = .f.
1568:     *       If Not Empty(This.Value)
1569:     *           If (ThisForm.Tentativas > 3)
1570:     *               MessageBox('A Senha Digitada Nao e Valida!!!', 64,
1571:     *                          'Senha Conflitante')
1572:     *               ThisForm.Release()
1573:     *           EndIf
1574:     *           If (Messagebox('Deseja Digitar Novamente?', 4+256,
1575:     *                          'Senha Conflitante') = 7)
1576:     *               ThisForm.Release()
1577:     *           Else
1578:     *               ThisForm.Tentativas = ThisForm.Tentativas + 1
1579:     *
1580:     * O SELECT eh refeito a CADA passada, como no legado - por isso

*-- Linhas 1621 a 1664:
1621:     *
1622:     * PUBLIC: chamado pelo wrapper e pelos testes do harness.
1623:     *--------------------------------------------------------------------------
1624:     PROCEDURE SenhaLostFocusExec()
1625:         LOCAL loc_oBO, loc_cSenha, loc_cUsuario, loc_lProsseguir, loc_lCarregou, loc_oErro
1626: 
1627:         loc_oBO = THIS.this_oBusinessObject
1628: 
1629:         IF VARTYPE(loc_oBO) != "O" OR !PEMSTATUS(THIS, "txt_4c_Senha", 5)
1630:             RETURN
1631:         ENDIF
1632: 
1633:         *-- Mesmo ponto de leitura dos outros funis. No legado as duas leituras
1634:         *-- estao aqui dentro: "lcCli = Padr(ThisForm.getUsuario.Value, 10)" e
1635:         *-- "Alltrim(This.Value)" para a senha.
1636:         THIS.FormParaBO()
1637: 
1638:         *-- When legado: "Return Not Empty(ThisForm.getUsuario.Value)" - sem
1639:         *-- usuario o campo senha nem eh alcancavel, logo nao ha o que conferir.
1640:         loc_cUsuario = THIS.this_cUsuarioDigitado
1641: 
1642:         IF EMPTY(loc_cUsuario)
1643:             RETURN
1644:         ENDIF
1645: 
1646:         loc_cSenha      = THIS.this_cSenhaDigitada
1647:         loc_lProsseguir = .T.
1648: 
1649:         TRY
1650:             *-- Legado: o Select Senhas roda a CADA Valid
1651:             IF USED("cursor_4c_SenUsu")
1652:                 USE IN cursor_4c_SenUsu
1653:             ENDIF
1654: 
1655:             loc_lCarregou = loc_oBO.CarregarPorCodigo(loc_cUsuario)
1656: 
1657:             IF !loc_lCarregou AND !USED("cursor_4c_SenUsu")
1658:                 *-- Legado: SqlExecute(...) < 1 -> MessageBox + Return 0
1659:                 MsgErro(IIF(EMPTY(ALLTRIM(NVL(loc_oBO.this_cMensagemErro, ""))), ;
1660:                     "Favor Reinicializar o Processo!!!", ALLTRIM(loc_oBO.this_cMensagemErro)), ;
1661:                     "Falha na Conex" + CHR(227) + "o (SigSnSen - LocalCli)")
1662:                 loc_lProsseguir = .F.
1663:             ENDIF
1664: 

*-- Linhas 1674 a 1956:
1674:                     IF !EMPTY(loc_cSenha)
1675:                         IF loc_oBO.ExcedeuTentativas()
1676:                             *-- Legado: Tentativas > 3 -> mensagem + Release
1677:                             MsgAviso("A Senha Digitada N" + CHR(227) + "o " + CHR(233) + ;
1678:                                 " V" + CHR(225) + "lida!!!", "Senha Conflitante")
1679:                             THIS.FecharDialogo()
1680:                         ELSE
1681:                             IF MsgConfirma("Deseja Digitar Novamente?", "Senha Conflitante")
1682:                                 *-- Legado: Else -> Tentativas = Tentativas + 1
1683:                                 loc_oBO.RegistrarTentativaInvalida()
1684:                             ELSE
1685:                                 *-- Legado: resposta 7 (Nao) -> Release
1686:                                 THIS.FecharDialogo()
1687:                             ENDIF
1688:                         ENDIF
1689:                     ENDIF
1690:                 ENDIF
1691:             ENDIF
1692:         CATCH TO loc_oErro
1693:             MsgErro(loc_oErro.Message + CHR(13) + ;
1694:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1695:                 "Procedure: " + loc_oErro.Procedure, ;
1696:                 "Erro ao conferir a senha")
1697:         ENDTRY
1698: 
1699:         RETURN
1700:     ENDPROC
1701: 
1702:     *--------------------------------------------------------------------------
1703:     * MontarRetorno - Publica no form o resultado que o Unload legado devolvia
1704:     * ao chamador:
1705:     *
1706:     *     loObj.Acesso  = ThisForm.AcessoOk
1707:     *     loObj.Usuario = ThisForm.Usuario
1708:     *
1709:     * A decisao mora no BO; estas duas properties sao o espelho que o chamador
1710:     * le depois do Show().
1711:     *
1712:     * Eh o subconjunto de BOParaForm que NAO toca os controles - e por isso o
1713:     * que FecharDialogo chama: nos dois ramos de recusa o legado manda APAGAR
1714:     * os campos (LimparCampos ja rodou) e reescreve-los aqui desfaria a
1715:     * limpeza. BOParaForm, por sua vez, chama este metodo, para nao haver duas
1716:     * copias da mesma transferencia.
1717:     *
1718:     * PUBLIC: usado por FecharDialogo, por BOParaForm e pelos testes do
1719:     * harness.
1720:     *--------------------------------------------------------------------------
1721:     PROCEDURE MontarRetorno()
1722:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1723:             THIS.this_lAcessoOk = THIS.this_oBusinessObject.this_lAcessoOk
1724:             THIS.this_cUsuario  = ALLTRIM(THIS.this_oBusinessObject.this_cUsuario)
1725:         ENDIF
1726: 
1727:         RETURN
1728:     ENDPROC
1729: 
1730:     *--------------------------------------------------------------------------
1731:     * ObterRetorno - Unload do legado, que devolvia um objeto generico com as
1732:     * propriedades Usuario e Acesso:
1733:     *
1734:     *     loObj = CreateObject('Relation')
1735:     *     loObj.AddProperty('Usuario') / loObj.AddProperty('Acesso')
1736:     *     loObj.Acesso = ThisForm.AcessoOk / loObj.Usuario = ThisForm.Usuario
1737:     *     Return loObj
1738:     *
1739:     * Em VFP9 nao ha como um form devolver valor pelo Unload para quem chamou
1740:     * Show() de uma instancia criada com CREATEOBJECT, por isso o portador eh
1741:     * obtido por chamada explicita depois do Show(). O objeto vem do BO
1742:     * (SigSnSenBO.ObterResultado), que monta o mesmo par com Empty +
1743:     * ADDPROPERTY() - Relation eh usada no legado apenas como objeto generico
1744:     * que aceita AddProperty.
1745:     *
1746:     * Uso pelo chamador:
1747:     *     loForm = CREATEOBJECT("FormSigSnSen", "", "SIGXXX", "ALTERAR", "USUARIO")
1748:     *     loForm.Show()
1749:     *     loRes = loForm.ObterRetorno()
1750:     *     IF loRes.Acesso ... loRes.Usuario ...
1751:     *
1752:     * PUBLIC: eh a interface do dialogo com quem o abriu.
1753:     * Ret: objeto com .Usuario e .Acesso
1754:     *--------------------------------------------------------------------------
1755:     PROCEDURE ObterRetorno()
1756:         LOCAL loc_oResultado
1757: 
1758:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1759:             RETURN THIS.this_oBusinessObject.ObterResultado()
1760:         ENDIF
1761: 
1762:         *-- BO indisponivel (tela aberta sob gb_4c_ValidandoUI, por exemplo):
1763:         *-- devolve o mesmo contrato a partir do espelho do form, para o
1764:         *-- chamador nunca receber .NULL. onde espera um objeto.
1765:         loc_oResultado = CREATEOBJECT("Empty")
1766:         ADDPROPERTY(loc_oResultado, "Usuario", ALLTRIM(THIS.this_cUsuario))
1767:         ADDPROPERTY(loc_oResultado, "Acesso", THIS.this_lAcessoOk)
1768: 
1769:         RETURN loc_oResultado
1770:     ENDPROC
1771: 
1772:     *--------------------------------------------------------------------------
1773:     * FecharDialogo - Equivalente ao ThisForm.Release do legado.
1774:     *
1775:     * Hide() e NAO Release(): o chamador le .Usuario/.Acesso (ou
1776:     * ObterRetorno()) DEPOIS do Show(), e Release destruiria a instancia antes
1777:     * disso - Show() de form modal devolve o controle ao chamador tanto no Hide
1778:     * quanto no Release.
1779:     *
1780:     * this_lDialogoEncerrado eh marcado ANTES do Hide: esconder a janela faz o
1781:     * campo com foco disparar LostFocus, e nem o lookup nem a conferencia podem
1782:     * rodar depois de a resposta ter sido publicada.
1783:     *
1784:     * Idempotente: so o PRIMEIRO desfecho vale. Os tres caminhos de saida
1785:     * (Valid do usuario sem acesso ao programa, Valid da senha e QueryUnload)
1786:     * passam por aqui, e sem o guard um WM_CLOSE que chegasse depois de uma
1787:     * senha correta reabriria o form de destino uma segunda vez.
1788:     *
1789:     * PUBLIC: chamado pelos dois fluxos de validacao, pelo QueryUnload e pelos
1790:     * testes do harness.
1791:     *--------------------------------------------------------------------------
1792:     PROCEDURE FecharDialogo()
1793:         IF THIS.this_lDialogoEncerrado
1794:             RETURN
1795:         ENDIF
1796: 
1797:         *-- A marca vem ANTES de tudo: Hide faz o campo com foco perder o foco,
1798:         *-- e nem o lookup nem a conferencia podem rodar depois de a resposta
1799:         *-- ter sido publicada.
1800:         THIS.this_lDialogoEncerrado = .T.
1801: 
1802:         THIS.MontarRetorno()
1803: 
1804:         THIS.Hide()
1805: 
1806:         *-- Equivalente a destruicao dos controles que o Release legado fazia:
1807:         *-- a janela aqui so eh escondida, e os dois TextBox continuam vivos em
1808:         *-- memoria. Depois do Hide nao ha controle com foco, logo desabilitar
1809:         *-- nao desloca foco nem dispara LostFocus.
1810:         THIS.HabilitarCampos(.F.)
1811: 
1812:         *-- Resto do Release legado: encaminhar para o form pedido pelo
1813:         *-- chamador quando o acesso foi concedido.
1814:         THIS.AbrirFormChamado()
1815: 
1816:         RETURN
1817:     ENDPROC
1818: 
1819:     *--------------------------------------------------------------------------
1820:     * QueryUnload - Segunda metade obrigatoria do padrao "dialogo que fecha com
1821:     * Hide()".
1822:     *
1823:     * Sem este par, o caminho de WM_CLOSE (Alt+F4 e qualquer fechamento pelo
1824:     * sistema) DESTROI a instancia, e o chamador - que le .Usuario/.Acesso (ou
1825:     * ObterRetorno()) depois do Show() e so entao faz Release() - estoura
1826:     * "<var> is not an object" na linha seguinte ao Show, dentro do form que
1827:     * abriu este dialogo. Sintoma longe da causa, apontando para o inocente.
1828:     *
1829:     * O legado se protege por outro meio: Closable = .F. (transcrita na classe)
1830:     * tambem barra o Alt+F4. O par eh mantido de todo modo porque eh UMA linha
1831:     * de defesa a mais sobre o mesmo contrato, eh o que
1832:     * classes\formbuscaauxiliar.prg ja faz, e porque Closable eh propriedade
1833:     * que alguem pode vir a mexer.
1834:     *
1835:     * NODEFAULT nao tranca o objeto: Form.Release() NAO levanta QueryUnload -
1836:     * vai direto ao Destroy. Quem destroi continua sendo quem criou.
1837:     *
1838:     * Vai ao MESMO funil dos outros desfechos (FecharDialogo), e nao a um Hide
1839:     * solto: fechar pela janela tem de publicar a resposta - sem acesso
1840:     * concedido, que eh o estado corrente - como qualquer outra saida.
1841:     *
1842:     * PUBLIC: eh evento de form (FormBase tambem o declara PUBLIC).
1843:     *--------------------------------------------------------------------------
1844:     PROCEDURE QueryUnload()
1845:         THIS.FecharDialogo()
1846: 
1847:         NODEFAULT
1848:     ENDPROC
1849: 
1850:     *--------------------------------------------------------------------------
1851:     * AbrirFormChamado - Segunda metade do Release legado:
1852:     *
1853:     *     If Not Empty(ThisForm.ChamarForm) And ThisForm.AcessoOk
1854:     *         lcFrm = Alltrim(ThisForm.ChamarForm)
1855:     *         Do Form &lcFrm. With ThisForm.getUsuario.Value
1856:     *     EndIf
1857:     *
1858:     * "DO FORM" nao abre nada no sistema novo: os forms sao classes em .prg
1859:     * (DEFINE CLASS ... AS FormBase), nao .SCX, e DO FORM procuraria um .scx
1860:     * que nao existe. O equivalente eh CREATEOBJECT com o mesmo parametro que o
1861:     * legado passava (o codigo do usuario conferido).
1862:     *
1863:     * GarantirClasse() antes do CREATEOBJECT eh obrigatorio porque a classe vem
1864:     * em VARIAVEL: o indice de dependencias so enxerga CREATEOBJECT com nome
1865:     * LITERAL, e sem a carga sob demanda a classe nao esta no SET PROCEDURE.
1866:     *
1867:     * Sem guarda nenhuma a tela ficaria presa a um nome de classe inexistente
1868:     * dado pelo chamador, por isso o CATCH reporta em vez de deixar o erro
1869:     * estourar cru depois de o dialogo ja ter sido escondido.
1870:     *
1871:     * PUBLIC: chamado por FecharDialogo e pelos testes do harness.
1872:     *--------------------------------------------------------------------------
1873:     PROCEDURE AbrirFormChamado()
1874:         LOCAL loc_cClasse, loc_oForm, loc_oErro
1875: 
1876:         loc_cClasse = ALLTRIM(NVL(THIS.this_cFormChamar, ""))
1877: 
1878:         IF EMPTY(loc_cClasse) OR !THIS.this_lAcessoOk
1879:             RETURN
1880:         ENDIF
1881: 
1882:         TRY
1883:             GarantirClasse(loc_cClasse)
1884: 
1885:             loc_oForm = CREATEOBJECT(loc_cClasse, ALLTRIM(THIS.this_cUsuario))
1886: 
1887:             IF VARTYPE(loc_oForm) = "O"
1888:                 loc_oForm.Show()
1889:             ELSE
1890:                 MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel criar o formul" + ;
1891:                     CHR(225) + "rio " + loc_cClasse + "." + CHR(13) + ;
1892:                     "VARTYPE retornou: " + VARTYPE(loc_oForm), ;
1893:                     "Confirma" + CHR(231) + CHR(227) + "o de Senha")
1894:             ENDIF
1895:         CATCH TO loc_oErro
1896:             MsgErro("Erro ao abrir o formul" + CHR(225) + "rio " + loc_cClasse + ":" + ;
1897:                 CHR(13) + loc_oErro.Message + CHR(13) + ;
1898:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1899:                 "Procedure: " + loc_oErro.Procedure, ;
1900:                 "Confirma" + CHR(231) + CHR(227) + "o de Senha")
1901:         ENDTRY
1902: 
1903:         RETURN
1904:     ENDPROC
1905: 
1906:     *--------------------------------------------------------------------------
1907:     * TornarControlesVisiveis - AddObject cria todo controle com Visible = .F.
1908:     *
1909:     * Nao ha lista de excecao por nome: o dump nao declara Visible = .F. em
1910:     * objeto nenhum deste form, logo nenhum container aqui nasce oculto para
1911:     * ser alternado por botao. A recursao testa PEMSTATUS antes de tocar
1912:     * Visible e ControlCount porque nem toda classe base tem as duas
1913:     * (regra #33).
1914:     * Par: par_oContainer - container a varrer (default: o proprio form)
1915:     *--------------------------------------------------------------------------
1916:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
1917:         LOCAL loc_nI, loc_oControle, loc_oAlvo
1918: 
1919:         loc_oAlvo = IIF(VARTYPE(par_oContainer) = "O", par_oContainer, THIS)
1920: 
1921:         FOR loc_nI = 1 TO loc_oAlvo.ControlCount
1922:             loc_oControle = loc_oAlvo.Controls(loc_nI)
1923: 
1924:             IF VARTYPE(loc_oControle) != "O"
1925:                 LOOP
1926:             ENDIF
1927: 
1928:             IF PEMSTATUS(loc_oControle, "Visible", 5)
1929:                 loc_oControle.Visible = .T.
1930:             ENDIF
1931: 
1932:             IF PEMSTATUS(loc_oControle, "ControlCount", 5) AND loc_oControle.ControlCount > 0
1933:                 THIS.TornarControlesVisiveis(loc_oControle)
1934:             ENDIF
1935:         ENDFOR
1936:     ENDPROC
1937: 
1938:     *--------------------------------------------------------------------------
1939:     * DESTROY - Release legado:
1940:     *     If (Type("This.poDataMgr")=="O") This.poDataMgr.Release EndIf
1941:     *
1942:     * A conexao do sistema novo eh a global gnConnHandle, compartilhada por
1943:     * toda a aplicacao, e NAO se fecha aqui. O que este form possui eh o BO,
1944:     * que fecha os proprios cursores no Destroy dele.
1945:     * DODEFAULT() eh a ULTIMA linha: eh o FormBase.Destroy que reconstroi os
1946:     * popups do menu principal depois que um form modal fecha.
1947:     *--------------------------------------------------------------------------
1948:     PROCEDURE Destroy()
1949:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1950:             THIS.this_oBusinessObject = .NULL.
1951:         ENDIF
1952: 
1953:         DODEFAULT()
1954:     ENDPROC
1955: 
1956: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigSnSenBO.prg):
*==============================================================================
* SIGSNSENBO.PRG
* Business Object - Confirmacao de Senha (SigSnSen)
* Legado: SIGSNSEN.SCX (form generico de reautenticacao - NAO eh CRUD)
*
* Este BO valida a senha digitada contra SigCdUsu (quando this_cTipo =
* "USUARIO") ou contra SigCdCli (default, quando this_cTipo esta vazio ou
* = "SigCdCli"), reproduzindo o comportamento de SIGSNSEN.getSenha.Valid
* do legado (tasks\task832\comportamento.json).
*
*------------------------------------------------------------------------------
* DECISAO DE PROJETO - BO SOMENTE-LEITURA
*
* O legado SIGSNSEN nao grava em tabela nenhuma: o dump
* tasks\task832\SigSnSen_form_codigo_fonte.txt nao tem um unico
* Insert Into / Update / Delete From / TableUpdate() / AddCursor(), e todo
* acesso remoto eh Select (getUsuario.Valid -> fwBuscaExt / fAcessoContas;
* getSenha.Valid -> Select Senhas From SigCdUsu|SigCdCli). A tela so CONFERE
* credenciais e devolve o resultado ao chamador (Unload monta um objeto com
* Usuario/Acesso).
*
* Por isso Inserir(), Atualizar() e ExecutarExclusao() ficam HERDADOS de
* BusinessBase: o comportamento padrao da base (recusar a operacao e reportar
* pelo ExibirFalha do Salvar/Excluir) ja eh o correto aqui. Sobrescrever esses
* tres metodos obrigaria a inventar INSERT/UPDATE/DELETE que o legado nao tem -
* o que a regra #22 do CLAUDE.md proibe (a lista de colunas vem do schema,
* nunca de adivinhacao).
*
* RegistrarAuditoria() tambem fica herdado: o legado nao registra auditoria da
* conferencia de senha, e a base so grava em LogAuditoria quando chamada por
* Inserir/Atualizar/ExecutarExclusao - que aqui nao existem.
*
*------------------------------------------------------------------------------
* fCriptografar() - AUSENCIA INTENCIONAL
*
* getSenha.Valid do legado compara a senha digitada com
* fCriptografar(LocalCli.Senhas). fCriptografar eh funcao GLOBAL do legado
* Fortyus (sig.prg / SIGFUNCS.PRG) que NAO veio no acervo, e o algoritmo nao
* esta legivel em nenhum fonte disponivel.
*
* A chamada eh transcrita LITERALMENTE e NAO se cria wrapper em utils\: pela
* regra #27 do CLAUDE.md o retorno eh VALOR DE CALCULO (um hash) e qualquer
* stub escolhe entre dois desastres silenciosos - devolver a senha crua
* autentica quem nao devia, devolver "" recusa todo mundo, e nos dois casos
* nao ha erro na tela. Faltando a funcao, a chamada estoura em RUNTIME com
* "File 'fcriptografar.prg' does not exist"; o TRY/CATCH de ValidarSenha
* transforma isso em this_cMensagemErro visivel ao usuario (ExibirFalha), em
* vez de autenticar errado em silencio.
*==============================================================================

DEFINE CLASS SigSnSenBO AS BusinessBase

    *-- Parametros recebidos do form (equivalentes a pForm/pProg/pAces/pTipo
    *-- do Lparameters de SIGSNSEN.Init no legado)
    this_cFormChamar = ""           && pForm  - form a abrir apos autenticar
    this_cPrograma   = ""           && pProg  - programa p/ fChecaAcesso()
    this_cAcesso     = ""           && pAces  - parametro p/ fChecaAcesso()
    this_cTipo       = ""           && pTipo  - "USUARIO" ou "" (default SigCdCli)

    *-- Dados digitados pelo usuario (getUsuario/getSenha do legado)
    this_cUsuario      = ""         && codigo digitado (Usuarios ou IClis)
    this_cNomeUsuario  = ""         && descricao resolvida pelo lookup (NComps/RClis)
    this_cSenha        = ""         && senha digitada (nunca persistida)

    *-- Senha gravada na tabela de conferencia, como vem do banco (ainda
    *-- cifrada) - equivale a LocalCli.Senhas do getSenha.Valid legado.
    this_cSenhaGravada = ""

    *-- Resultado da validacao (equivalente a ThisForm.AcessoOk/ThisForm.Usuario)
    this_lAcessoOk     = .F.

    *-- Contador de tentativas de senha (ThisForm.Tentativas do legado).
    *-- Mora no BO porque a regra "> 3 tentativas" eh decidida aqui; o form
    *-- apenas exibe os dialogos de getSenha.Valid.
    this_nTentativas   = 0

    *--------------------------------------------------------------------------
    * INIT - Construtor
    * Default do legado: this_cTipo vazio -> checagem contra SigCdCli (IClis).
    * Quando this_cTipo = "USUARIO", a checagem passa a ser contra SigCdUsu
    * (Usuarios) - a troca em runtime eh feita por DefinirTipo().
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        DODEFAULT("SigCdCli")

        THIS.this_cTabela      = "SigCdCli"
        THIS.this_cCampoChave  = "IClis"

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * DefinirTipo - Reproduz ".Tipo = Iif(Type('pTipo')='C', pTipo, '')" do
    * Init legado e mantem this_cTabela/this_cCampoChave coerentes com ele.
    * Par: par_cTipo - "USUARIO" (checa SigCdUsu) ou "" / "SigCdCli" (default)
    *--------------------------------------------------------------------------
    PROCEDURE DefinirTipo(par_cTipo)
        THIS.this_cTipo = UPPER(ALLTRIM(IIF(VARTYPE(par_cTipo) = "C", par_cTipo, "")))

        THIS.this_cTabela     = THIS.ObterTabelaChecagem()
        THIS.this_cCampoChave = THIS.ObterCampoChave()

        *-- DataAccess acompanha a tabela corrente. Todo acesso a dados deste
        *-- BO eh por SQLEXEC explicito (a troca de tabela e o filtro
        *-- Not cAtivos = N do legado nao cabem no Buscar generico da base),
        *-- mas manter o objeto alinhado evita que uma chamada herdada venha a
        *-- consultar a tabela errada.
        THIS.this_oDataAccess = CREATEOBJECT("DataAccess", THIS.this_cTabela)

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterTabelaChecagem - Tabela de conferencia conforme ThisForm.Tipo
    *--------------------------------------------------------------------------
    PROCEDURE ObterTabelaChecagem()
        RETURN IIF(UPPER(ALLTRIM(THIS.this_cTipo)) == "USUARIO", "SigCdUsu", "SigCdCli")
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterCampoChave - Coluna chave da tabela de conferencia
    * SigCdUsu.usuarios char(10) / SigCdCli.iclis char(10) (docs\schema.sql)
    *--------------------------------------------------------------------------
    PROCEDURE ObterCampoChave()
        RETURN IIF(UPPER(ALLTRIM(THIS.this_cTipo)) == "USUARIO", "Usuarios", "IClis")
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterCampoNome - Coluna de descricao da tabela de conferencia
    * SigCdUsu.ncomps char(30) / SigCdCli.rclis char(50) (docs\schema.sql)
    *--------------------------------------------------------------------------
    PROCEDURE ObterCampoNome()
        RETURN IIF(UPPER(ALLTRIM(THIS.this_cTipo)) == "USUARIO", "NComps", "RClis")
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Chave do registro conferido (ThisForm.Usuario)
    * PROTECTED na BusinessBase: nunca chamar de fora do BO (regra #51).
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cUsuario)
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Carrega as propriedades a partir de um cursor ja
    * posicionado. O mesmo cursor pode vir de SigCdUsu (usuarios/ncomps/senhas)
    * ou de SigCdCli (iclis/rclis/senhas), por isso cada coluna eh testada
    * antes de ser lida; cursor da propria Buscar/CarregarPorCodigo chega com
    * os aliases Cods/Descs/Senhas.
    *
    * TYPE(alias + ".coluna") eh a forma correta de testar existencia de campo
    * em CURSOR - PEMSTATUS exige OBJETO no 1o argumento e estouraria erro 11.
    *
    * Par: par_cAliasCursor - alias do cursor de origem
    * Ret: .T. se carregou, .F. se o cursor nao existe / esta em EOF
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso, loc_cAlias, loc_nAreaAnterior
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        loc_cAlias = ALLTRIM(IIF(VARTYPE(par_cAliasCursor) = "C", par_cAliasCursor, ""))
        loc_nAreaAnterior = SELECT(0)

        TRY
            IF !EMPTY(loc_cAlias) AND USED(loc_cAlias)
                SELECT (loc_cAlias)

                IF !EOF(loc_cAlias)
                    *-- Codigo: Cods (consulta deste BO), usuarios (SigCdUsu)
                    *-- ou iclis (SigCdCli)
                    DO CASE
                        CASE TYPE(loc_cAlias + ".Cods") != "U"
                            THIS.this_cUsuario = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".Cods"), ""))
                        CASE TYPE(loc_cAlias + ".usuarios") != "U"
                            THIS.this_cUsuario = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".usuarios"), ""))
                        CASE TYPE(loc_cAlias + ".iclis") != "U"
                            THIS.this_cUsuario = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".iclis"), ""))
                    ENDCASE

                    *-- Descricao: Descs (consulta deste BO), ncomps (SigCdUsu)
                    *-- ou rclis (SigCdCli)
                    DO CASE
                        CASE TYPE(loc_cAlias + ".Descs") != "U"
                            THIS.this_cNomeUsuario = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".Descs"), ""))
                        CASE TYPE(loc_cAlias + ".ncomps") != "U"
                            THIS.this_cNomeUsuario = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".ncomps"), ""))
                        CASE TYPE(loc_cAlias + ".rclis") != "U"
                            THIS.this_cNomeUsuario = ALLTRIM(TratarNulo(EVALUATE(loc_cAlias + ".rclis"), ""))
                    ENDCASE

                    *-- Quando o cursor traz a senha gravada (ainda cifrada),
                    *-- ValidarSenha a usa sem uma segunda consulta.
                    IF TYPE(loc_cAlias + ".senhas") != "U"
                        THIS.this_cSenhaGravada = TratarNulo(EVALUATE(loc_cAlias + ".senhas"), "")
                    ENDIF

                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.ExibirFalha("Confirma" + CHR(231) + CHR(227) + "o de Senha")
        ENDTRY

        IF loc_nAreaAnterior > 0
            SELECT (loc_nAreaAnterior)
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarDados - Campos obrigatorios para conferir a senha.
    * PUBLIC na BusinessBase (regra #51) - o form pode chamar direto.
    *--------------------------------------------------------------------------
    PROCEDURE ValidarDados()
        LOCAL loc_lValido
        loc_lValido = .T.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        DO CASE
            CASE EMPTY(ALLTRIM(THIS.this_cUsuario))
                THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido..."
                loc_lValido = .F.

            CASE LEN(ALLTRIM(THIS.this_cUsuario)) > 10
                *-- getUsuario.MaxLength = 10 no SCX; usuarios/iclis sao char(10)
                THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio excede 10 caracteres."
                loc_lValido = .F.

            CASE LEN(ALLTRIM(THIS.this_cSenha)) > 10
                *-- getSenha.MaxLength = 10 no SCX; senhas eh char(10)
                THIS.this_cMensagemErro = "Senha excede 10 caracteres."
                loc_lValido = .F.
        ENDCASE

        RETURN loc_lValido
    ENDPROC

    *--------------------------------------------------------------------------
    * Buscar - Lista codigo + descricao da tabela de conferencia, para
    * alimentar o picker de getUsuario.
    *
    * Reproduz o universo do fwBuscaExt do legado: quando Tipo = "USUARIO",
    * SigCdUsu com o filtro [Not cAtivos='N'] transcrito do dump; caso
    * contrario SigCdCli.
    *
    * Par: pcFiltro     - prefixo digitado (LIKE 'valor%' em codigo OU nome);
    *                     vazio traz a lista completa
    *      pcOrdenacao  - ORDER BY alternativo (opcional)
    *      pcCampos     - mantido por compatibilidade com a assinatura da base;
    *                     a lista de colunas aqui eh fixa (codigo + descricao)
    * Ret: .T. se a consulta rodou
    *--------------------------------------------------------------------------
    PROCEDURE Buscar(pcFiltro, pcOrdenacao, pcCampos)
        LOCAL loc_lSucesso, loc_cSQL, loc_cFiltro, loc_nResultado
        LOCAL loc_cTabela, loc_cChave, loc_cNome, loc_cWhere, loc_cOrdem
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        loc_cFiltro = ALLTRIM(IIF(VARTYPE(pcFiltro) = "C", pcFiltro, ""))
        loc_cTabela = THIS.ObterTabelaChecagem()
        loc_cChave  = THIS.ObterCampoChave()
        loc_cNome   = THIS.ObterCampoNome()

        *-- Filtro do legado: fwBuscaExt recebe [Not cAtivos='N'] para SigCdUsu.
        *-- SigCdCli nao tem a coluna cativos (docs\schema.sql) - sem filtro
        *-- proprio, o universo eh a tabela inteira (sem WHERE).
        loc_cWhere = IIF(loc_cTabela == "SigCdUsu", " WHERE NOT a.cativos = 'N'", "")

        IF !EMPTY(loc_cFiltro)
            loc_cWhere = loc_cWhere + ;
                IIF(EMPTY(loc_cWhere), " WHERE ", " AND ") + ;
                "(RTRIM(a." + loc_cChave + ") LIKE " + EscaparSQL(loc_cFiltro + "%") + ;
                " OR RTRIM(a." + loc_cNome + ") LIKE " + EscaparSQL(loc_cFiltro + "%") + ")"
        ENDIF

        loc_cOrdem = IIF(VARTYPE(pcOrdenacao) = "C" AND !EMPTY(pcOrdenacao), ;
            ALLTRIM(pcOrdenacao), "a." + loc_cChave)

        loc_cSQL = "SELECT a." + loc_cChave + " AS Cods," + ;
                   " a." + loc_cNome + " AS Descs" + ;
                   " FROM " + loc_cTabela + " a" + ;
                   loc_cWhere + ;
                   " ORDER BY " + loc_cOrdem

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Imposs" + CHR(237) + "vel Efetuar Conex" + ;
                    CHR(227) + "o Com o Servidor de Banco de Dados..."
            ELSE
                *-- cursor_4c_Dados eh compartilhado por outros BOs: fechar o
                *-- alias (nunca ZAP + APPEND, que preserva constraints de
                *-- outro schema) e deixar o SQLEXEC recriar a estrutura.
                *-- TABLEREVERT so com Buffering > 1, senao dispara erro 1586.
                IF USED("cursor_4c_Dados")
                    IF CURSORGETPROP("Buffering", "cursor_4c_Dados") > 1
                        TABLEREVERT(.T., "cursor_4c_Dados")
                    ENDIF
                    USE IN cursor_4c_Dados
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")

                IF loc_nResultado < 0
                    THIS.this_cMensagemErro = "Erro ao consultar " + loc_cTabela + ;
                        CHR(13) + CapturarErroSQL()
                ELSE
                    IF USED("cursor_4c_Dados")
                        SELECT cursor_4c_Dados
                        GO TOP
                    ENDIF
                    loc_lSucesso = .T.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.ExibirFalha("Confirma" + CHR(231) + CHR(227) + "o de Senha")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarPorCodigo - Le codigo, descricao e senha gravada do registro
    * informado, na tabela de conferencia corrente. Eh o
    * "Select Senhas From <tabela> Where <chave> = '<lcCli>'" do getSenha.Valid
    * legado, acrescido da descricao usada pelo lookup de getUsuario.
    *
    * Par: par_cCodigo - codigo digitado em getUsuario
    * Ret: .T. se o registro existe (e esta ativo, quando Tipo = "USUARIO")
    *--------------------------------------------------------------------------
    PROCEDURE CarregarPorCodigo(par_cCodigo)
        LOCAL loc_lSucesso, loc_cSQL, loc_cCodigoPad, loc_nResultado
        LOCAL loc_cTabela, loc_cChave, loc_cNome
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        *-- Legado: lcCli = Padr(ThisForm.getUsuario.Value, 10).
        *-- usuarios e iclis sao char(10) - o padding faz parte da chave.
        loc_cCodigoPad = PADR(ALLTRIM(IIF(VARTYPE(par_cCodigo) = "C", par_cCodigo, "")), 10)

        loc_cTabela = THIS.ObterTabelaChecagem()
        loc_cChave  = THIS.ObterCampoChave()
        loc_cNome   = THIS.ObterCampoNome()

        loc_cSQL = "SELECT a." + loc_cChave + " AS Cods," + ;
                   " a." + loc_cNome + " AS Descs," + ;
                   " a.senhas AS Senhas" + ;
                   " FROM " + loc_cTabela + " a" + ;
                   " WHERE a." + loc_cChave + " = " + EscaparSQL(loc_cCodigoPad) + ;
                   IIF(loc_cTabela == "SigCdUsu", " AND NOT a.cativos = 'N'", "")

        TRY
            IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
                THIS.this_cMensagemErro = "Imposs" + CHR(237) + "vel Efetuar Conex" + ;
                    CHR(227) + "o Com o Servidor de Banco de Dados..."
            ELSE
                IF USED("cursor_4c_SenUsu")
                    USE IN cursor_4c_SenUsu
                ENDIF

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SenUsu")

                IF loc_nResultado < 1
                    *-- Legado (getSenha.Valid): "Favor Reinicializar o Processo!!!"
                    THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!!" + ;
                        CHR(13) + CapturarErroSQL()
                ELSE
                    SELECT cursor_4c_SenUsu
                    GO TOP

                    IF EOF("cursor_4c_SenUsu")
                        THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido..."
                    ELSE
                        THIS.this_cUsuario      = ALLTRIM(TratarNulo(cursor_4c_SenUsu.Cods, ""))
                        THIS.this_cNomeUsuario  = ALLTRIM(TratarNulo(cursor_4c_SenUsu.Descs, ""))
                        THIS.this_cSenhaGravada = TratarNulo(cursor_4c_SenUsu.Senhas, "")
                        loc_lSucesso = .T.
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.ExibirFalha("Confirma" + CHR(231) + CHR(227) + "o de Senha")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarUsuario - Parte de DADOS do getUsuario.Valid do legado.
    *
    * Tipo = "USUARIO" : confere a existencia em SigCdUsu honrando o filtro
    *                    [Not cAtivos='N'] do fwBuscaExt.
    * Tipo = ""        : confere o ACESSO do usuario logado a conta digitada,
    *                    com fAcessoContas( Usuar, [], 'C', <valor> ).
    *                    Os dois ultimos argumentos do legado (o proprio
    *                    TextBox e .F.) sao OMITIDOS de proposito: com objeto
    *                    em pSt1/pSt2 a funcao entra no ramo de lookup com UI
    *                    e auto-preenche o campo com o PRIMEIRO registro que
    *                    CONTENHA o valor digitado, mesmo sem escolha do
    *                    usuario. Sem objeto, ela cai no ramo "Busca sem UI
    *                    (apenas verifica acesso)", que faz match EXATO -
    *                    exatamente a semantica de "Acesso Negado..." do
    *                    legado. O picker fica a cargo do form.
    *
    * Reproduz tambem o "If (Padr(This.Tag,10) <> Padr(This.Value,10)) ->
    * Tentativas = 0": trocar de usuario zera o contador de tentativas (no
    * legado This.Tag guarda, no GotFocus, o valor que estava no campo).
    *
    * Par: par_cUsuario - codigo digitado
    * Ret: .T. se o usuario/conta eh valido e acessivel
    *--------------------------------------------------------------------------
    PROCEDURE ValidarUsuario(par_cUsuario)
        LOCAL loc_lSucesso, loc_cDigitado, loc_lTrocouUsuario, loc_cUsuarioLogado
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        loc_cDigitado = ALLTRIM(IIF(VARTYPE(par_cUsuario) = "C", par_cUsuario, ""))

        loc_lTrocouUsuario = (PADR(THIS.this_cUsuario, 10) != PADR(loc_cDigitado, 10))

        TRY
            IF EMPTY(loc_cDigitado)
                *-- Legado: "Else ThisForm.getSenha.Value = ''" - campo vazio
                *-- nao eh erro, apenas limpa a senha e nao valida nada.
                THIS.this_cUsuario      = ""
                THIS.this_cNomeUsuario  = ""
                THIS.this_cSenha        = ""
                THIS.this_cSenhaGravada = ""
                THIS.this_lAcessoOk     = .F.
            ELSE
                IF UPPER(ALLTRIM(THIS.this_cTipo)) == "USUARIO"
                    loc_lSucesso = THIS.CarregarPorCodigo(loc_cDigitado)
                ELSE
                    loc_cUsuarioLogado = IIF(TYPE("gc_4c_UsuarioLogado") = "C", ;
                        gc_4c_UsuarioLogado, "")

                    IF fAcessoContas(loc_cUsuarioLogado, "", "C", loc_cDigitado)
                        loc_lSucesso = THIS.CarregarPorCodigo(loc_cDigitado)
                    ELSE
                        *-- Legado: MessageBox('Acesso Negado...', 48, '')
                        THIS.this_cMensagemErro = "Acesso Negado..."
                    ENDIF
                ENDIF

                IF loc_lSucesso
                    IF loc_lTrocouUsuario
                        THIS.this_nTentativas = 0
                    ENDIF
                    THIS.this_cSenha    = ""
                    THIS.this_lAcessoOk = .F.
                ELSE
                    THIS.this_cUsuario      = ""
                    THIS.this_cNomeUsuario  = ""
                    THIS.this_cSenha        = ""
                    THIS.this_cSenhaGravada = ""
                    THIS.this_lAcessoOk     = .F.
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.ExibirFalha("Confirma" + CHR(231) + CHR(227) + "o de Senha")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * VerificarAcessoPrograma - Ultima parte do getUsuario.Valid do legado:
    *
    *   If Not Empty(This.Value) And Not Empty(ThisForm.Programa)
    *       llAce = fChecaAcesso(ThisForm.Programa, ThisForm.Acesso, .f., This.Value)
    *
    * A fChecaAcesso que responde em runtime eh a de Framework\sigacess.PRG,
    * assinatura (pPrg, pPar, pMsg, pUsu, pTot) - a chamada de 4 argumentos eh
    * FIEL ao legado e o 5o argumento tem fallback na propria funcao.
    *
    * Programa vazio = sem checagem (o legado nem entra no IF).
    *
    * Par: par_cUsuario - codigo digitado (opcional; default this_cUsuario)
    * Ret: .T. se o usuario pode efetuar a liberacao
    *--------------------------------------------------------------------------
    PROCEDURE VerificarAcessoPrograma(par_cUsuario)
        LOCAL loc_lSucesso, loc_cUsuario
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        loc_cUsuario = ALLTRIM(IIF(VARTYPE(par_cUsuario) = "C" AND !EMPTY(par_cUsuario), ;
            par_cUsuario, THIS.this_cUsuario))

        TRY
            IF EMPTY(loc_cUsuario) OR EMPTY(ALLTRIM(THIS.this_cPrograma))
                *-- Mesma porta do legado: sem usuario ou sem programa, nao ha
                *-- checagem de acesso a fazer.
                loc_lSucesso = .T.
            ELSE
                loc_lSucesso = fChecaAcesso(ALLTRIM(THIS.this_cPrograma), ;
                    ALLTRIM(THIS.this_cAcesso), .F., loc_cUsuario)

                IF !loc_lSucesso
                    *-- Texto do legado, incluindo Programa/Parametro que no
                    *-- SCX iam no titulo do MessageBox.
                    THIS.this_cMensagemErro = "O Usu" + CHR(225) + "rio " + loc_cUsuario + ;
                        " N" + CHR(227) + "o Possui Acesso Para Efetuar a Libera" + ;
                        CHR(231) + CHR(227) + "o!!!" + CHR(13) + ;
                        "Programa : " + ALLTRIM(THIS.this_cPrograma) + ;
                        " - Par" + CHR(226) + "metro : " + ALLTRIM(THIS.this_cAcesso)
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.ExibirFalha("Confirma" + CHR(231) + CHR(227) + "o de Senha")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ValidarSenha - getSenha.Valid do legado.
    *
    * Legado:
    *   lcCli = Padr(ThisForm.getUsuario.Value, 10)
    *   Select Senhas From SigCdUsu  Where Usuarios = '<lcCli>'   (Tipo USUARIO)
    *   Select Senhas From SigCdCli  Where IClis    = '<lcCli>'   (default)
    *   lcSen = fCriptografar(LocalCli.Senhas)
    *   If (Alltrim(This.Value) = Alltrim(lcSen)) -> AcessoOk = .t.
    *
    * A comparacao usa "==" e nao "=": o form roda com DataSession = 2, que
    * reseta os SET da sessao para o default do VFP (SET EXACT OFF). Com EXACT
    * OFF, "=" compara apenas ate o fim do operando da DIREITA, de modo que
    * QUALQUER senha digitada casaria com uma senha gravada vazia. "==" exige
    * igualdade e preserva a intencao do legado, que roda com SET EXACT ON.
    *
    * fCriptografar nao existe no acervo (ver cabecalho): a chamada eh
    * transcrita literalmente e, faltando a funcao, estoura no TRY/CATCH e
    * vira mensagem visivel - nunca autenticacao errada em silencio.
    *
    * Par: par_cSenha - senha digitada em getSenha
    * Ret: .T. se a senha confere (this_lAcessoOk tambem atualizado)
    *--------------------------------------------------------------------------
    PROCEDURE ValidarSenha(par_cSenha)
        LOCAL loc_lSucesso, loc_cSenhaDigitada, loc_cSenhaCripto
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""
        THIS.this_lErroExibido  = .F.

        loc_cSenhaDigitada = ALLTRIM(IIF(VARTYPE(par_cSenha) = "C", par_cSenha, ""))
        THIS.this_cSenha   = loc_cSenhaDigitada

        TRY
            IF EMPTY(ALLTRIM(THIS.this_cUsuario))
                THIS.this_cMensagemErro = "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido..."
                THIS.this_lAcessoOk = .F.
            ELSE
                *-- Equivale ao Select Senhas do legado, que roda a cada Valid:
                *-- recarrega quando a senha gravada nao esta em memoria.
                IF EMPTY(THIS.this_cSenhaGravada)
                    IF !THIS.CarregarPorCodigo(THIS.this_cUsuario)
                        THIS.this_lAcessoOk = .F.
                    ENDIF
                ENDIF

                IF EMPTY(ALLTRIM(THIS.this_cMensagemErro))
                    loc_cSenhaCripto = fCriptografar(THIS.this_cSenhaGravada)

                    THIS.this_lAcessoOk = (loc_cSenhaDigitada == ;
                        ALLTRIM(IIF(VARTYPE(loc_cSenhaCripto) = "C", loc_cSenhaCripto, "")))

                    IF THIS.this_lAcessoOk
                        loc_lSucesso = .T.
                    ELSE
                        THIS.this_cMensagemErro = "A Senha Digitada N" + CHR(227) + "o " + ;
                            CHR(233) + " V" + CHR(225) + "lida!!!"
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            *-- Cai aqui quando fCriptografar (funcao global do legado que nao
            *-- veio no acervo) nao pode ser resolvida: o usuario ve a falha em
            *-- vez de ser autenticado por um hash inventado.
            THIS.this_lAcessoOk     = .F.
            THIS.this_cMensagemErro = loc_oErro.Message
            THIS.ExibirFalha("Confirma" + CHR(231) + CHR(227) + "o de Senha")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * RegistrarTentativaInvalida - "ThisForm.Tentativas = ThisForm.Tentativas + 1"
    * do getSenha.Valid. Chamado pelo form quando o usuario opta por digitar
    * a senha novamente.
    * Ret: total de tentativas acumuladas
    *--------------------------------------------------------------------------
    PROCEDURE RegistrarTentativaInvalida()
        THIS.this_nTentativas = THIS.this_nTentativas + 1
        RETURN THIS.this_nTentativas
    ENDPROC

    *--------------------------------------------------------------------------
    * ExcedeuTentativas - "If (ThisForm.Tentativas > 3)" do getSenha.Valid.
    * O limite 3 eh literal do legado (nao vem de parametro de sistema).
    * Ret: .T. quando o limite foi ultrapassado
    *--------------------------------------------------------------------------
    PROCEDURE ExcedeuTentativas()
        RETURN (THIS.this_nTentativas > 3)
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterResultado - Unload do legado, que devolve ao chamador um objeto com
    * as propriedades Usuario e Acesso:
    *
    *   loObj = CreateObject('Relation')
    *   loObj.AddProperty('Usuario') / loObj.AddProperty('Acesso')
    *
    * Relation eh usada no legado apenas como objeto generico que aceita
    * AddProperty. Aqui o portador eh um Empty com ADDPROPERTY(), que eh o
    * objeto generico do VFP9 para esse fim (Empty nao tem metodo AddProperty -
    * a funcao global ADDPROPERTY() eh a forma correta).
    * Ret: objeto com .Usuario e .Acesso
    *--------------------------------------------------------------------------
    PROCEDURE ObterResultado()
        LOCAL loc_oResultado

        loc_oResultado = CREATEOBJECT("Empty")
        ADDPROPERTY(loc_oResultado, "Usuario", ALLTRIM(THIS.this_cUsuario))
        ADDPROPERTY(loc_oResultado, "Acesso", THIS.this_lAcessoOk)

        RETURN loc_oResultado
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparDados - Zera o estado da conferencia. Os parametros recebidos do
    * chamador (ChamarForm/Programa/Acesso/Tipo) sao preservados: o legado so
    * os define no Init e nunca os limpa.
    *--------------------------------------------------------------------------
    PROCEDURE LimparDados()
        DODEFAULT()

        THIS.this_lErroExibido  = .F.

        THIS.this_cUsuario      = ""
        THIS.this_cNomeUsuario  = ""
        THIS.this_cSenha        = ""
        THIS.this_cSenhaGravada = ""
        THIS.this_lAcessoOk     = .F.
        THIS.this_nTentativas   = 0

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * LimparCursores - Fecha os cursores criados por este BO.
    * Guarda de Buffering antes de TABLEREVERT: cursor de SQLEXEC nasce com
    * Buffering = 1 e a chamada dispararia erro 1586 ("Function requires row
    * or table buffering mode"); USE IN fecha o alias mesmo com buffer sujo.
    *--------------------------------------------------------------------------
    PROCEDURE LimparCursores()
        LOCAL loc_nI, loc_cCursor
        LOCAL ARRAY loc_aCursores[2]

        loc_aCursores[1] = "cursor_4c_SenUsu"
        loc_aCursores[2] = "cursor_4c_Dados"

        FOR loc_nI = 1 TO ALEN(loc_aCursores)
            loc_cCursor = loc_aCursores[loc_nI]
            IF USED(loc_cCursor)
                IF CURSORGETPROP("Buffering", loc_cCursor) > 1
                    TABLEREVERT(.T., loc_cCursor)
                ENDIF
                USE IN (loc_cCursor)
            ENDIF
        ENDFOR

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * DESTROY - Libera cursores e delega para BusinessBase
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        THIS.LimparCursores()
        DODEFAULT()
    ENDPROC

ENDDEFINE

