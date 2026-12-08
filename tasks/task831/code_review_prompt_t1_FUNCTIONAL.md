# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (4)
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [METODO-INEXISTENTE] Metodo 'THIS.Width()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.this_cLkpDescricao()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [GRID-WITH] Bloco WITH ThisForm.Grade define .RecordSource E acessa .Column dentro do mesmo WITH. Isso causa 'Unknown member COLUMN1' porque colunas nao sao criadas imediatamente dentro de WITH. SOLUCAO: Mover .RecordSource e .ColumnCount para FORA do WITH (usar referencia explicita: ThisForm.Grade.RecordSource).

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigSerPr.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1519 linhas total):

*-- Linhas 12 a 139:
12: *
13: * A Fase 3/8 entregou a ESTRUTURA BASE do form: a classe sobre FormBase com as
14: * propriedades visuais transcritas do SCX, o Init que recebe o contexto do form
15: * pai, o InicializarForm que instancia o SigSerPrBO gerado nas Fases 1-2, a
16: * decoracao de fundo (Picture + Shape1) e a faixa cinza do cabecalho (cntSombra
17: * do legado).
18: *
19: * ESTA FASE (4/8) entrega a SUPERFICIE DE DADOS E ACAO:
20: *   - ConfigurarGrid()    -> grd_4c_Dados, a Grade do legado (2 colunas,
21: *                            Codigo/Descricao), com as propriedades do dump
22: *   - ConfigurarBotoes()  -> cmd_4c_Sair ("Encerrar", o cmdSair do legado), o
23: *                            UNICO botao que o SCX declara
24: *   - HabilitarCampos()   -> funil unico de tranca/destranca, transcrevendo o
25: *                            When das duas celulas da grade
26: *   - CarregarLista()     -> carga via SigSerPrBO.Buscar() + vinculo do grid,
27: *                            espelhando o bloco "Select crSigSerPr / Go Top /
28: *                            With ThisForm.Grade ... RecordSource/ControlSource"
29: *                            do Init legado
30: *   - BtnSairClick()      -> transcricao do cmdSair.Click legado
31: *
32: * POR QUE NAO HA OS METODOS DE PAGINA DO PADRAO CRUD (layout FLAT):
33: *   O par "configurar a Page de Lista" + "alternar de pagina" (os nomes nao sao
34: *   citados aqui de proposito: mencao em COMENTARIO satisfaz o gate por regex e
35: *   faria a Fase 4 passar pelo ramo PAGINADO, escondendo que este form eh FLAT)
36: *   pressupoe PageFrame com Page1(Lista)/Page2(Dados), e o SCX legado
37: *   NAO declara PageFrame nenhum (ver "LAYOUT FLAT" abaixo). Criar o PageFrame
38: *   so para ter esses metodos inventaria estrutura que o legado nao tem (viola
39: *   o PILAR 1); declara-los vazios seria stub, que a regra de completude
40: *   proibe. A superficie que o legado de fato tem - grade + botao de acao +
41: *   metodo de carga - esta toda entregue aqui.
42: *
43: * POR QUE NAO HA OS 5 BOTOES CRUD (Incluir/Visualizar/Alterar/Excluir/Buscar):
44: *   Nao sao omissao: o SCX tem UM unico CommandButton, o cmdSair. Ver "MODO
45: *   SEMPRE CONSULTAR" abaixo - esta tela eh, no legado, um VISUALIZADOR.
46: *
47: * LAYOUT FLAT (sem PageFrame) - NAO eh omissao:
48: *   O SCX legado tem raiz "form" GENERICO (nao frmcadastro/frmrelatorio) e NAO
49: *   declara PageFrame nenhum na arvore de objetos - os objetos (cntSombra com
50: *   seus 2 labels, Grade, Shape1, cmdSair) penduram direto na Form. Criar um
51: *   pgf_4c_Paginas com Page1(Lista)/Page2(Dados) seria inventar estrutura que o
52: *   legado nao tem e violar o PILAR 1. A grade eh a UNICA superficie de dados
53: *   desta tela.
54: *
55: * CHAMADA:
56: *   loForm = CREATEOBJECT("FormSigSerPr", THIS, ALLTRIM(CrProdutos.cpros))
57: *   loForm.Show()      && FORA do TRY - dialogo MODAL (regra #29)
58: *
59: * PARAMETROS:
60: *   par_oFormPai - form chamador (o "WITH ThisForm" do legado); fica
61: *                  desabilitado enquanto este dialogo esta aberto e eh
62: *                  reabilitado no Destroy
63: *   par_cCpros   - SigCdPro.CPros do produto cujos servicos serao exibidos
64: *
65: * QUEM CHAMA ESTA TELA NO LEGADO - E POR QUE ELA AINDA ESTA INALCANCAVEL
66: *   Medido em 2026-12-05 varrendo os dumps de tasks\: existe UM unico call
67: *   site do SIGSERPR em todo o acervo legado, e NAO eh o Cadastro de Produtos
68: *   (uma versao anterior deste cabecalho afirmava isso, sem respaldo: o
69: *   sigcdpro_form_codigo_fonte.txt cita crSigSerPr mas nunca abre este form).
70: *   O chamador real eh SIGOPCGP - "Consulta Global de Produtos" (task693):
71: *
72: *     PROCEDURE btnServ.Valid        && cmdServ, CommandGroup da sub-pagina
73: *                                    && Pag_Resultado.Result.Selecao
74: *       lcQuery = [select a.cpros, a.cods, b.descs from sigserpr a
75: *                  join sigprser b on a.cods = b.cods
76: *                  join sigcdpro c on a.cpros = c.cpros
77: *                  Where a.cpros = '] + crProdutos.CPros + [']
78: *       lnQueryOk = ThisForm.poDataMgr1.SqlExecute(lcQuery, [crSigSerPr])
79: *       If (lnQueryOk < 1) ... Return .f.
80: *       Do Form SigSerPr With ThisForm
81: *
82: *   Isto confirma as duas adaptacoes feitas aqui: o produto vem da LINHA
83: *   CORRENTE da grade de resultado do chamador (crProdutos.CPros), e o
84: *   "With ThisForm" eh exatamente o par_oFormPai acima. O terceiro JOIN
85: *   (sigcdpro c) eh so uma checagem de existencia do produto e nao altera o
86: *   conjunto devolvido, por isso SigSerPrBO.Buscar transcreve a forma de duas
87: *   tabelas - a mesma que o SIGCDPRO usa para montar crSigSerPr.
88: *
89: *   PENDENCIA REGISTRADA (fora do escopo desta task, que eh o SIGSERPR):
90: *   o Formsigopcgp.prg migrado NAO tem os CommandGroup cmdServ/cmdCaracts
91: *   dessa sub-pagina - zero ocorrencia de "SigSerPr" nele -, logo HOJE nenhum
92: *   codigo do projeto abre este dialogo. Quem retomar a task693 tem de criar
93: *   o botao e usar o CREATEOBJECT acima, NUNCA transcrever o "Do Form": no
94: *   projeto novo os forms sao DEFINE CLASS em .prg e nao existe .scx nenhum,
95: *   entao "DO FORM SigSerPr" estoura "File 'sigserpr.scx' does not exist" e o
96: *   botao nao faz nada; pior, o GerarIndiceClasses.ps1 le apenas
97: *   CREATEOBJECT/NEWOBJECT/.AddObject, entao com "DO FORM" a classe filha nem
98: *   entraria no fecho de dependencias da carga sob demanda - um defeito
99: *   esconderia o outro. Com o CREATEOBJECT literal nao eh preciso
100: *   GarantirClasse: o indice ja traz FormSigSerPr e o SigSerPrBO sozinho
101: *   (conferido em start\indice_classes.txt, linhas C|formsigserpr e
102: *   D|...FormSigSerPr.prg|classes\SigSerPrBO.prg). O dialogo irmao
103: *   FormSigPrCar, aberto pelo btnCaracts.Valid do MESMO legado, esta na
104: *   mesma situacao.
105: *
106: * POR QUE par_cCpros EXISTE SE O LEGADO SO RECEBE poForm:
107: *   O Init legado faz "Set DataSession to poForm.DataSessionId" e liga a grade
108: *   ao cursor crSigSerPr, que pertence ao form PAI e ja chega filtrado pelo
109: *   produto corrente. O form migrado tem DataSession PRIVADA (ver abaixo) e
110: *   fala com o banco pelo proprio SigSerPrBO, entao precisa saber POR QUAL
111: *   produto filtrar. Mesma adaptacao feita no dialogo irmao FormSigPrCar.
112: *
113: * MODO SEMPRE "CONSULTAR" - leitura fiel do Init legado:
114: *   O Init do SIGSERPR grava ".pcEscolha = [CONSULTAR]" LITERAL, sem herdar o
115: *   modo do pai (o irmao SIGPRCAR faz
116: *   "Iif(Type([ThisForm.ParentForm.pcEscolha])=[C], .ParentForm.pcEscolha,
117: *   [CONSULTAR])" - aqui NAO). Consequencias, todas transcritas e nao
118: *   inventadas:
119: *     - o When das duas celulas da grade eh
120: *       "InList(ThisForm.pcEscolha,'INSERIR','ALTERAR')", que com pcEscolha
121: *       fixo em CONSULTAR devolve SEMPRE .F.: as celulas nunca entram em
122: *       edicao e o Valid delas nunca dispara;
123: *     - o SCX nao tem cmdInserir nem cmdExcluir (o irmao SIGPRCAR tem os dois);
124: *       o unico botao eh cmdSair ("Encerrar", Cancel = .T.);
125: *     - logo houveincl/houveexcl do legado nascem .F. e nunca mudam.
126: *   Esta tela eh, no legado, um VISUALIZADOR dos servicos do produto. Dar a ela
127: *   botao de incluir/excluir ou celula editavel seria mudar comportamento.
128: *
129: * CODIGO MORTO NO SCX LEGADO (registrado para as fases de eventos):
130: *   Os Valid de Grade.Column1.Text1 e Grade.Column2.Text1 sao copia-e-cola do
131: *   SIGPRCAR: referenciam o cursor 'crSigPrCar' (que NAO existe nesta tela), a
132: *   tabela de lookup 'SigCrRap' e os campos 'Codigos'/'Descrs' - nenhum deles
133: *   pertence a sigserpr. O catalogo real de servicos eh SIGPRSER (cods char(3)
134: *   + descs char(30)), que casa exatamente com sigserpr.cods char(3) e com o
135: *   par crSigSerPr.Cods / crSigSerPr.Descs ao qual o Init legado liga as duas
136: *   colunas da grade. Como o When desses campos devolve sempre .F. (ver acima),
137: *   esse Valid eh inalcancavel em producao.
138: *
139: *   SIGCDSER NAO EH O CATALOGO - ela eh o sosia a evitar. Tem cods + descs e

*-- Linhas 173 a 243:
173: *       (a UNICA atribuicao eh ".pcEscolha = [CONSULTAR]", literal de so leitura)
174: *     nBotoesLegado = 1 -> piso de 1 handler, atendido por BtnSairClick
175: *   O evento desse unico botao esta em BtnSairClick, e o ROTEAMENTO dele pelo
176: *   ESC (Cancel = .T. + BINDEVENT) foi medido no VFP9 - ver o comentario la.
177: *
178: * ATENCAO - SE A FASE 7 REPROVAR PEDINDO OS QUATRO HANDLERS CRUD, O ARTEFATO
179: * ESTA CERTO: NAO ACRESCENTE OS HANDLERS.
180: *   A dispensa medida acima (Test-ModoDecididoComoSoLeitura) entrou no
181: *   OrquestradorMigracao.ps1 em 2026-12-04 20:50:51, durante a task823
182: *   (SIGCCUSC, o dialogo irmao). Esta fila roda em -ProcessAll: UM unico
183: *   processo PowerShell (medido: PID 15812, iniciado 2026-12-04 10:51:02) itera
184: *   os 11 SCX e parseou o .ps1 UMA vez, ~10h ANTES do patch. O gate em memoria
185: *   eh portanto o anterior - com DOIS -not em vez de tres na condicao de
186: *   pcEscolha -, e ele conclui temCrudLegado = .T. para este dump.
187: *
188: *   Os dois gates, rodados standalone sobre ESTE arquivo em 2026-12-05:
189: *     gate do DISCO (atual) -> validado = True ("legado sem botao CRUD e com UM
190: *                              UNICO botao no SCX - validado pelo(s) 1
191: *                              handler(s) desse botao")
192: *     gate em MEMORIA (HEAD) -> validado = False ("faltam eventos: ...")
193: *   Assinatura no log: NAO sai nem a mensagem [i] nem a [!] da Fase 7 - as duas
194: *   exigem legadoSemCrud = .T. A ausencia das DUAS eh o que prova que o gate
195: *   velho "viu" CRUD onde nao ha; se saisse a [!], o defeito seria outro
196: *   (contagem de handler).
197: *
198: *   Entregavel provado POR FORA, sem depender do gate: COMPILE com o .fxp
199: *   apagado -> FXP=SIM ERR=NAO (form e BO); blocos balanceados (PROC 22/22,
200: *   WITH 7/7, TRY 4/4); zero MESSAGEBOX executavel; zero RETURN dentro de TRY;
201: *   cada handler de BINDEVENT PUBLIC; nenhum metodo PROTECTED do BO chamado de
202: *   fora; auditorias VerificarLookupEmKeyPress / MetodoProtegidoChamadoDeFora /
203: *   FuncoesNaoDefinidas / FormBuscaAuxiliar sem achado neste form.
204: *
205: *   O retry de escalacao NAO re-roda o gate (so faz Test-Path do .prg), entao
206: *   deixar o arquivo como esta eh seguro e a pipeline segue para a Fase 8. Para
207: *   o gate passar de verdade o processo tem de ser REINICIADO (para reler o
208: *   .ps1); e o patch segue NAO COMMITADO, logo um checkout limpo reprova
209: *   igual. Harness: automation\VerificarGateFase7Task831.ps1.
210: *
211: * NAO-PORT DELIBERADO:
212: *   Load (=fConfigGeral()) - fConfigGeral era funcao GLOBAL da aplicacao legado
213: *   (sig.prg/SIGFUNCS.PRG) que nao veio no acervo. O wrapper NO-OP em
214: *   projeto\app\utils\fconfiggeral.prg existe so para o p-code dos VCX legado
215: *   (nao editavel) continuar resolvendo o nome; em codigo NOSSO nunca se chama
216: *   fConfigGeral. O que ela fazia (configuracao global) ja ocorreu ANTES deste
217: *   dialogo abrir: config.prg (SETs/paths/aliases), main.prg (conexao) e o
218: *   proprio SigSerPrBO (seus cursores). Mesmo padrao de FormSigPrCar.prg.
219: *
220: *   DoCreate = .T. do SCX - propriedade de tempo de DESENHO (manda o Form
221: *   Designer abrir o DataEnvironment ao instanciar). Em DEFINE CLASS nao ha
222: *   DataEnvironment a abrir: o BO cria os proprios cursores. Transcrever viraria
223: *   propriedade inerte, pelo mesmo motivo que ZOrderSet da Grade nao vem
224: *   (regra #33: propriedade que so existe no Form Designer eh REMOVIDA).
225: *
226: *   Closable / ClipControls - o SCX NAO declara nenhuma das duas. ControlBox e
227: *   TitleBar sao independentes de Closable (medido: com TitleBar = 0 o Closable
228: *   continua .T. e o Alt+F4 ainda fecha), entao fixar Closable = .F. "por
229: *   coerencia" mudaria comportamento sem respaldo no dump.
230: *==============================================================================
231: 
232: DEFINE CLASS FormSigSerPr AS FormBase
233: 
234:     *-- Dimensoes EXATAS do SCX legado. NAO escalonar para 1000x600: este eh um
235:     *-- dialogo modal pequeno chamado de dentro do Cadastro de Produtos, e o
236:     *-- canonico de 1000px vale para form CRUD de menu, nao para popup filho.
237:     Height      = 540
238:     Width       = 480
239: 
240:     *-- BorderStyle = 2 (fixa), AutoCenter, e a ausencia de barra de titulo:
241:     *-- tudo declarado no SCX. Com TitleBar = 0 a faixa cinza do cabecalho eh
242:     *-- que faz o papel de titulo da janela.
243:     BorderStyle = 2

*-- Linhas 310 a 412:
310:     this_lLookupAberto = .F.
311: 
312:     *==========================================================================
313:     PROCEDURE Init
314:     *==========================================================================
315:         LPARAMETERS par_oFormPai, par_cCpros
316: 
317:         *-- Guardar os parametros ANTES de DODEFAULT(): eh o FormBase.Init que
318:         *-- disponivel.
319:         IF VARTYPE(par_oFormPai) = "O"
320:             THIS.par_oFormPai = par_oFormPai
321:         ENDIF
322: 
323:         THIS.this_cCpros = IIF(VARTYPE(par_cCpros) = "C", ALLTRIM(par_cCpros), "")
324: 
325:         *-- Espelha "ThisForm.ParentForm.Enabled" do legado pelo lado do ABRIR:
326:         *-- o cmdSair.Click legado reabilita o pai, o que significa que o pai
327:         *-- estava desabilitado durante o dialogo. Como WindowType = 1 ja
328:         *-- bloqueia a interacao, isto aqui eh o par explicito do reabilitar
329:         *-- feito no Destroy - sem ele, o Destroy reabilitaria algo que nunca
330:         *-- foi desabilitado.
331:         IF VARTYPE(THIS.par_oFormPai) = "O"
332:             THIS.par_oFormPai.Enabled = .F.
333:         ENDIF
334: 
335:         RETURN DODEFAULT()
336:     ENDPROC
337: 
338:     *==========================================================================
339:     PROTECTED PROCEDURE InicializarForm
340:     *==========================================================================
341:         LOCAL loc_lSucesso, loc_oErro, loc_lModoValidacaoOuTeste
342:         loc_lSucesso = .F.
343: 
344:         *-- O ValidarUIFidelity.prg instancia o form com CREATEOBJECT(<classe>)
345:         *-- SEM ARGUMENTO NENHUM e declara apenas gnConnHandle /
346:         *-- gc_4c_CaminhoIcones / gb_4c_ValidandoUI - sem conexao util e sem
347:         *-- gc_4c_ArquivoErroTeste, que eh o que faz messages.prg desviar o
348:         *-- dialogo para arquivo. Nesses modos qualquer MsgErro abriria um MODAL
349:         *-- de verdade e PENDURARIA o harness, entao a carga de dados eh pulada
350:         *-- e o form monta so a UI - que eh exatamente o que a validacao visual
351:         *-- precisa medir.
352:         loc_lModoValidacaoOuTeste = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
353:                                     (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)
354: 
355:         TRY
356:             *-- Caption = "Servi" + c-cedilha + "os do Produto" (SCX legado).
357:             *-- Alimenta tambem os dois labels da faixa, como o Init legado faz
358:             *-- com lblSombra/lblTitulo.
359:             THIS.Caption = "Servi" + CHR(231) + "os do Produto"
360: 
361:             *-- DataSession = 2 nasce com os SETs no DEFAULT do VFP, NAO com os
362:             *-- do config.prg (mesma armadilha da regra #9.4, que o FormBase ja
363:             *-- cobre para DATE/CENTURY): a sessao 1 tem DELETED = ON e
364:             *-- EXACT = ON, a sessao privada vem com os dois OFF. Sem DELETED
365:             *-- ON, linha apagada no cursor local continua aparecendo na grade;
366:             *-- sem EXACT ON, comparacao de codigo char casa por prefixo e um
367:             *-- servico "1" casaria com "10".
368:             SET DELETED ON
369:             SET EXACT ON
370: 
371:             *-- Instancia o Business Object gerado nas Fases 1-2
372:             THIS.this_oBusinessObject = CREATEOBJECT("SigSerPrBO")
373: 
374:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
375:                 MsgErro("Falha ao criar SigSerPrBO", "Erro SigSerPr")
376:             ELSE
377:                 *-- Produto ausente eh erro de USO (o dialogo so existe para um
378:                 *-- produto), mas NAO em modo validacao/teste, onde o form eh
379:                 *-- instanciado sem argumento nenhum (ver acima).
380:                 IF EMPTY(THIS.this_cCpros) AND !loc_lModoValidacaoOuTeste
381:                     MsgErro("Produto n" + CHR(227) + "o informado para exibir " + ;
382:                             "os servi" + CHR(231) + "os.", "Erro SigSerPr")
383:                 ELSE
384:                     *-- Repassa o produto ao BO, que filtra sigserpr por cpros
385:                     THIS.this_oBusinessObject.this_cCpros = THIS.this_cCpros
386: 
387:                     *-- Fundo (Picture) e Shape1 decorativo do topo
388:                     THIS.ConfigurarDecoracao()
389: 
390:                     *-- Faixa cinza do cabecalho (cntSombra do legado). Vem
391:                     *-- ANTES dos demais controles de topo: o botao Encerrar
392:                     *-- fica em Top = 3, DENTRO da area da faixa (Top 0..80), e
393:                     *-- so desenha por cima dela se for criado DEPOIS (regra
394:                     *-- #11). O Shape1 decorativo tambem cai nessa faixa, mas eh
395:                     *-- BackStyle = 0 / BorderStyle = 0 - nao pinta nada, e por
396:                     *-- isso a ordem dele eh indiferente.
397:                     THIS.ConfigurarCabecalho()
398: 
399:                     *-- Init legado:
400:                     *--   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
401:                     *--   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
402:                     THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
403:                     THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
404: 
405:                     *-- Grade (Grade do legado). Fica abaixo da faixa
406:                     *-- (Top = 103 contra faixa 0..80), entao a ordem em
407:                     *-- relacao ao cabecalho eh indiferente para ela.
408:                     THIS.ConfigurarGrid()
409: 
410:                     *-- Botao Encerrar DEPOIS da faixa: ele esta em Top = 3,
411:                     *-- DENTRO da area do cabecalho (0..80), e so desenha por
412:                     *-- cima dela se for criado depois (regra #11)

*-- Linhas 426 a 533:
426:                     THIS.HabilitarCampos(INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR"))
427: 
428:                     *-- AddObject cria controle com Visible = .F. por padrao
429:                     THIS.TornarControlesVisiveis()
430: 
431:                     *-- Carga dos dados: espelha o bloco final do Init legado
432:                     *-- (Select crSigSerPr / Go Top / RecordSource /
433:                     *-- ControlSource / ThisForm.Refresh). Pulada em modo
434:                     *-- validacao/teste, onde nao ha conexao util - ver acima.
435:                     IF !loc_lModoValidacaoOuTeste
436:                         THIS.CarregarLista()
437:                     ENDIF
438: 
439:                     loc_lSucesso = .T.
440:                 ENDIF
441:             ENDIF
442: 
443:         CATCH TO loc_oErro
444:             MsgErro("Erro ao inicializar FormSigSerPr: " + loc_oErro.Message + ;
445:                     " Ln=" + TRANSFORM(loc_oErro.LineNo) + ;
446:                     " Proc=" + loc_oErro.Procedure, "Erro")
447:         ENDTRY
448: 
449:         RETURN loc_lSucesso
450:     ENDPROC
451: 
452:     *==========================================================================
453:     PROTECTED PROCEDURE ConfigurarDecoracao
454:     *==========================================================================
455:         LOCAL loc_cImgFundo
456: 
457:         *-- Picture = ..\framework\imagens\new_background.jpg (SCX legado).
458:         *-- O nome da global tem de ser testado com TYPE() antes de ser USADO:
459:         *-- gc_4c_CaminhoFramework eh criada pelo config.prg, e o
460:         *-- ValidarUIFidelity.prg NAO roda config.prg. Sem o teste, a referencia
461:         *-- estoura "Variable GC_4C_CAMINHOFRAMEWORK is not found" DENTRO do TRY
462:         *-- do InicializarForm, e o MsgErro do CATCH abre um modal que pendura o
463:         *-- harness. O .Picture segue sendo o nome EXATO do SCX (regra #25) -
464:         *-- degrada apenas o prefixo do caminho, e so no caso em que a
465:         *-- alternativa era travar.
466:         IF TYPE("gc_4c_CaminhoFramework") = "C"
467:             loc_cImgFundo = gc_4c_CaminhoFramework + "imagens\new_background.jpg"
468:             IF FILE(loc_cImgFundo)
469:                 THIS.Picture = loc_cImgFundo
470:             ENDIF
471:         ENDIF
472: 
473:         *-- Shape1 do legado: moldura decorativa atras do botao Encerrar.
474:         *-- Valores LITERAIS do SCX: Top = 6, Left = 379, Height = 110,
475:         *-- Width = 90, BackStyle = 0, BorderStyle = 0,
476:         *-- BorderColor = 136,189,188.
477:         *-- Com BackStyle = 0 e BorderStyle = 0 nada eh pintado - a BorderColor
478:         *-- fica declarada porque o SCX a declara (PILAR 1: a validacao de UI
479:         *-- compara contra o dump), nao porque tenha efeito visivel.
480:         THIS.AddObject("shp_4c_Shape1", "Shape")
481:         WITH THIS.shp_4c_Shape1
482:             .Top         = 6
483:             .Left        = 379
484:             .Height      = 110
485:             .Width       = 90
486:             .BackStyle   = 0
487:             .BorderStyle = 0
488:             .BorderColor = RGB(136, 189, 188)
489:         ENDWITH
490:     ENDPROC
491: 
492:     *==========================================================================
493:     PROTECTED PROCEDURE ConfigurarCabecalho
494:     *==========================================================================
495:         LOCAL loc_nW
496: 
497:         *-- 800, o valor LITERAL do cntSombra no SCX, e NAO THIS.Width (480):
498:         *-- o legado declara um container mais LARGO que o proprio form e deixa
499:         *-- a Form recortar o excesso. Visualmente da no mesmo (a faixa cobre
500:         *-- toda a largura util nos dois casos) e nao ha o risco que as regras
501:         *-- #10/#11 combatem - aquele vem de SUBTRAIR largura
502:         *-- (THIS.Width - 60), que expoe uma faixa clara a direita; aqui se
503:         *-- cobre de sobra. Transcrever o numero do SCX eh PILAR 1 literal e
504:         *-- evita divergencia na validacao de UI, que compara contra o dump.
505:         loc_nW = 800
506: 
507:         *-- cntSombra do legado: Top = 0, Left = 0, Width = 800, Height = 80,
508:         *-- BackColor = 100,100,100, BorderWidth = 0.
509:         *-- BackStyle = 1 (opaco) eh o que faz a faixa realmente pintar o cinza
510:         *-- por tras dos dois labels, que sao BackStyle = 0.
511:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
512:         WITH THIS.cnt_4c_Cabecalho
513:             .Top         = 0
514:             .Left        = 0
515:             .Width       = loc_nW
516:             .Height      = 80
517:             .BackStyle   = 1
518:             .BackColor   = RGB(100, 100, 100)
519:             .BorderWidth = 0
520: 
521:             *-- lblSombra: Top = 25, Left = 10, Width = 769, Height = 40,
522:             *-- Tahoma 18 bold, ForeColor 0,0,0, BackStyle = 0, WordWrap = .T.,
523:             *-- Alignment = 0. Eh a sombra preta desenhada 1px acima/atras do
524:             *-- lblTitulo para dar profundidade ao texto branco.
525:             *--
526:             *-- AutoSize = .F. EXPLICITO com Width/Height transcritos: o SCX nao
527:             *-- declara AutoSize (default .F. na classe label), e em Label criado
528:             *-- por AddObject o AutoSize = .T. seria no-op para a largura e,
529:             *-- pior, com WordWrap = .T. DESCARTA a Height e colapsa o texto em
530:             *-- uma linha (regra #23).
531:             .AddObject("lbl_4c_Sombra", "Label")
532:             WITH .lbl_4c_Sombra
533:                 .AutoSize      = .F.

*-- Linhas 574 a 657:
574:     ENDPROC
575: 
576:     *==========================================================================
577:     PROTECTED PROCEDURE ConfigurarGrid
578:     *==========================================================================
579:         *-- Grade do legado (SIGSERPR.Grade): Column1 = Cods, Column2 = Descs.
580:         *-- Form FLAT (sem PageFrame), logo NAO ha compensacao de offset a
581:         *-- aplicar - os Top/Left do SCX sao relativos a propria Form e entram
582:         *-- LITERAIS.
583:         *--
584:         *-- ZOrderSet = 16, declarado pelo SCX, NAO vem: eh propriedade de
585:         *-- tempo de DESENHO (bookkeeping do Form Designer) e nao existe em
586:         *-- runtime - o equivalente seria o METODO ZOrder(), que o legado nao
587:         *-- chama (regra #33).
588:         THIS.AddObject("grd_4c_Dados", "Grid")
589:         WITH THIS.grd_4c_Dados
590:             .Top                = 103
591:             .Left               = 8
592:             .Width              = 463
593:             .Height             = 411
594:             .FontName           = "Tahoma"
595:             .FontSize           = 8
596:             .AllowHeaderSizing  = .F.
597:             .AllowRowSizing     = .F.
598:             .AllowCellSelection = .T.
599:             .DeleteMark         = .F.
600:             .RecordMark         = .F.
601:             .RowHeight          = 17
602:             .ScrollBars         = 2
603:             .Panel              = 1
604:             .TabIndex           = 4
605:             .GridLineColor      = RGB(238, 238, 238)
606:             .ColumnCount        = 2
607:         ENDWITH
608: 
609:         *-- As propriedades de COLUNA ficam num metodo unico porque precisam ser
610:         *-- reaplicadas depois de cada vinculo (RecordSource/ControlSource
611:         *-- resetam Width e Header1.Caption) - duplicar o bloco eh o que faz a
612:         *-- reaplicacao divergir do original com o tempo.
613:         THIS.FormatarColunasGrid()
614:     ENDPROC
615: 
616:     *==========================================================================
617:     PROCEDURE FormatarColunasGrid
618:     *==========================================================================
619:     *-- Fonte UNICA das propriedades das duas colunas da grade. Chamado por
620:     *-- ConfigurarGrid (montagem) e por CarregarLista (apos vincular).
621:     *-- PUBLIC: o TesteAutomatico.prg chama metodos do form direto de fora da
622:     *-- classe, e PEMSTATUS(...,5) devolve .T. mesmo para PROTECTED - o teste
623:     *-- entraria no branch e a chamada estouraria em runtime (regra #3).
624:     *--
625:     *-- NAO reatribui ColumnCount: em VFP9 qualquer atribuicao a ColumnCount
626:     *-- RECRIA os objetos Column e levaria embora Header1/Text1 configurados
627:     *-- aqui. ColumnCount = 2 fica so em ConfigurarGrid.
628:     *--
629:     *-- Ordem interna: FontName/FontSize ANTES das Width, porque mexer na fonte
630:     *-- faz o VFP recalcular as larguras (regra #35c) - as Width vao por ULTIMO.
631:     *-- ReadOnly NAO entra aqui: ele depende do modo e mora em HabilitarCampos,
632:     *-- que precisa rodar DEPOIS (Grid.ReadOnly propaga e sobrescreve o das
633:     *-- colunas - regra #18).
634:         WITH THIS.grd_4c_Dados
635:             .Column1.FontName          = "Tahoma"
636:             .Column1.FontSize          = 8
637:             .Column1.Movable           = .F.
638:             .Column1.Resizable         = .F.
639:             .Column1.Header1.FontName  = "Tahoma"
640:             .Column1.Header1.FontSize  = 8
641:             .Column1.Header1.Alignment = 2
642:             .Column1.Header1.Caption   = "C" + CHR(243) + "digo"
643:             .Column1.Header1.ForeColor = RGB(90, 90, 90)
644: 
645:             *-- Text1 da coluna (SIGSERPR.Grade.Column1.Text1 do legado:
646:             *-- FontName/FontSize/Margin). MaxLength vem da LARGURA DA COLUNA no
647:             *-- schema (sigserpr.cods char(3)), NUNCA do Width em pixels - os
648:             *-- dois numeros ficam vizinhos no mesmo WITH e sao trocados com
649:             *-- facilidade (regra #19).
650:             .Column1.Text1.FontName    = "Tahoma"
651:             .Column1.Text1.FontSize    = 8
652:             .Column1.Text1.Margin      = 0
653:             .Column1.Text1.MaxLength   = 3
654: 
655:             .Column2.FontName          = "Tahoma"
656:             .Column2.FontSize          = 8
657:             .Column2.Movable           = .F.

*-- Linhas 677 a 834:
677:     ENDPROC
678: 
679:     *==========================================================================
680:     PROTECTED PROCEDURE ConfigurarBotoes
681:     *==========================================================================
682:         *-- cmdSair do legado - o UNICO CommandButton do SCX.
683:         *--
684:         *-- Top = 3 / Left = 405 / Picture = cadastro_sair_60.jpg /
685:         *-- Cancel = .T. / Caption = "Encerrar" / TabIndex = 3 sao LITERAIS do
686:         *-- dump. Width/Height NAO sao declarados no SCX, logo valem os da
687:         *-- CLASSE do framework (fwbtng: Width = 80, Height = 100 - lidos do
688:         *-- framework.vct, regra #54): nao inventar 75x75 nem 60x60. A altura
689:         *-- da classe eh confirmada pela geometria do proprio SCX - 3 + 100 =
690:         *-- 103, exatamente o Top da Grade, isto eh, o botao encosta na grade.
691:         *--
692:         *-- Left 405 + Width 80 = 485 contra Form.Width = 480: os ultimos 5px
693:         *-- da face do botao sao RECORTADOS pela Form. Isso eh HERDADO do SCX
694:         *-- (regra #28) - os mesmos numeros no legado produzem o mesmo corte -
695:         *-- e nao afeta nada util: o icone eh centrado em 445 e a legenda
696:         *-- "Encerrar" cabe. "Corrigir" o Left ou a Width aqui seria divergir
697:         *-- do legado sem respaldo no dump.
698:         *--
699:         *-- Tambem da classe fwbtng (o SCX nao os declara): FontName
700:         *-- "Comic Sans MS", FontBold/FontItalic = .T., FontSize 8,
701:         *-- WordWrap = .T., MousePointer 15, ForeColor 90,90,90,
702:         *-- BackColor 255,255,255.
703:         LOCAL loc_cIcones
704: 
705:         *-- Mesmo cuidado de ConfigurarDecoracao: testar TYPE() antes de usar a
706:         *-- global. config.prg e ValidarUIFidelity.prg declaram
707:         *-- gc_4c_CaminhoIcones, mas um harness que nao declare faria a
708:         *-- referencia estourar DENTRO do TRY do InicializarForm e o MsgErro do
709:         *-- CATCH penduraria a execucao num modal. O nome do arquivo continua
710:         *-- sendo o EXATO do SCX (regra #25) - degrada so o prefixo do caminho.
711:         loc_cIcones = IIF(TYPE("gc_4c_CaminhoIcones") = "C", gc_4c_CaminhoIcones, "")
712: 
713:         THIS.AddObject("cmd_4c_Sair", "CommandButton")
714:         WITH THIS.cmd_4c_Sair
715:             .Top             = 3
716:             .Left            = 405
717:             .Width           = 75
718:             .Height          = 75
719:             .Caption         = "Encerrar"
720:             .Picture         = loc_cIcones + "cadastro_sair_60.jpg"
721: 
722:             *-- Themes = .T. + DisabledPicture divergem do Themes = .F. da
723:             *-- classe fwbtng, e de proposito: CommandButton com .Picture fora
724:             *-- de CommandGroup nao desenha o icone quando Enabled = .F. se
725:             *-- Themes estiver .F. Este botao nunca eh desabilitado (eh a unica
726:             *-- saida da tela), mas o par eh o padrao do projeto para botao
727:             *-- standalone com icone e o CorretorAutomatico #99 o injetaria de
728:             *-- qualquer forma - deixa-lo explicito evita o diff automatico.
729:             .DisabledPicture = loc_cIcones + "cadastro_sair_60.jpg"
730:             .Themes          = .T.
731: 
732:             *-- Cancel = .T. do SCX: o ESC aciona este botao, que eh como o
733:             *-- legado fecha o dialogo pelo teclado
734:             .Cancel          = .T.
735:             .TabIndex        = 3
736:             .FontName        = "Comic Sans MS"
737:             .FontBold        = .T.
738:             .FontItalic      = .T.
739:             .FontSize        = 8
740:             .WordWrap        = .T.
741:             .AutoSize        = .F.
742:             .ForeColor       = RGB(90, 90, 90)
743:             .BackColor       = RGB(255, 255, 255)
744:             .SpecialEffect   = 0
745:             .PicturePosition = 13
746:             .MousePointer    = 15
747:         ENDWITH
748:         BINDEVENT(THIS.cmd_4c_Sair, "Click", THIS, "BtnSairClick")
749:     ENDPROC
750: 
751:     *==========================================================================
752:     PROCEDURE HabilitarCampos
753:     *==========================================================================
754:     *-- Funil UNICO de tranca/destranca da superficie editavel. Transcreve o
755:     *-- When das duas celulas da grade:
756:     *--   Column1.Text1.When -> InList(ThisForm.pcEscolha,'INSERIR','ALTERAR')
757:     *--   Column2.Text1.When -> o mesmo InList, And
758:     *--                         Empty(ThisForm.Grade.Column1.text1.Value)
759:     *--
760:     *-- Nesta tela nao existe "ficha" de TextBox soltos - os unicos campos sao
761:     *-- as DUAS celulas da grade -, por isso o equivalente age sobre
762:     *-- Column.ReadOnly e nao sobre Control.Enabled.
763:     *--
764:     *-- Na pratica o parametro chega SEMPRE .F.: o Init legado grava
765:     *-- ".pcEscolha = [CONSULTAR]" LITERAL, sem herdar o modo do pai (o dialogo
766:     *-- irmao SIGPRCAR herda; aqui NAO). O metodo recebe o modo em vez de
767:     *-- assumir .F. para que a transcricao do When fique visivel e nao
768:     *-- pre-resolvida pelo migrador.
769:     *-- PUBLIC - chamado de InicializarForm e de CarregarLista.
770:         LPARAMETERS par_lHabilitar
771:         LOCAL loc_lHab
772:         loc_lHab = IIF(VARTYPE(par_lHabilitar) = "L", par_lHabilitar, .F.)
773: 
774:         *-- Grid.ReadOnly propaga para as Columns e SOBRESCREVE o delas - tem de
775:         *-- ser definido ANTES (regra #18). Fica .F. no grid e o controle real
776:         *-- do modo vai nas colunas, para a celula continuar SELECIONAVEL
777:         *-- (AllowCellSelection = .T. no SCX) sem ser editavel.
778:         THIS.grd_4c_Dados.ReadOnly         = .F.
779:         THIS.grd_4c_Dados.Column1.ReadOnly = !loc_lHab
780:         THIS.grd_4c_Dados.Column2.ReadOnly = !loc_lHab
781: 
782:         *-- A segunda condicao do When de Column2
783:         *-- (And Empty(...Column1.text1.Value)) eh POR LINHA, e Column.ReadOnly
784:         *-- nao varia por celula. Com pcEscolha em CONSULTAR as duas colunas
785:         *-- ficam ReadOnly de qualquer modo, entao nao ha divergencia de
786:         *-- comportamento a cobrir aqui.
787: 
788:         *-- Encerrar NUNCA desabilita: eh o unico caminho de saida da tela, e o
789:         *-- legado tambem nunca o desabilita.
790:         THIS.cmd_4c_Sair.Enabled = .T.
791:     ENDPROC
792: 
793:     *==========================================================================
794:     PROCEDURE CarregarLista
795:     *==========================================================================
796:     *-- Carga da grade. Espelha o bloco final do Init legado:
797:     *--   Select crSigSerPr
798:     *--   Go Top
799:     *--   With ThisForm.Grade
800:     *--       .RecordSource          = [crSigSerPr]
801:     *--       .Column1.ControlSource = [crSigSerPr.Cods]
802:     *--       .Column2.ControlSource = [crSigSerPr.Descs]
803:     *--   EndWith
804:     *--   ThisForm.Refresh()
805:     *-- O cursor crSigSerPr do form pai vira cursor_4c_Dados, montado pelo
806:     *-- SigSerPrBO.Buscar com a MESMA query que o SIGCDPRO usava.
807:     *--
808:     *-- PUBLIC (nao PROTECTED) - o TesteAutomatico.prg chama CarregarLista do
809:     *-- form direto de fora da classe (regra #3).
810:         LOCAL loc_lSucesso
811:         loc_lSucesso = .F.
812: 
813:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
814:             loc_lSucesso = THIS.this_oBusinessObject.Buscar(THIS.this_cCpros)
815:         ENDIF
816: 
817:         IF USED("cursor_4c_Dados")
818:             *-- RecordSource com referencia EXPLICITA, FORA de WITH: Column1 e
819:             *-- Column2 ja existem desde ConfigurarGrid (ColumnCount = 2), e
820:             *-- evitar WITH aqui segue o padrao canonico de FormCor.CarregarLista
821:             THIS.grd_4c_Dados.RecordSource = ""
822:             THIS.grd_4c_Dados.RecordSource = "cursor_4c_Dados"
823:             THIS.grd_4c_Dados.Column1.ControlSource = "cursor_4c_Dados.cods"
824:             THIS.grd_4c_Dados.Column2.ControlSource = "cursor_4c_Dados.descs"
825: 
826:             *-- RecordSource/ControlSource resetam Width e Header1.Caption -
827:             *-- reaplicar SEMPRE depois de vincular, pelo metodo unico
828:             THIS.FormatarColunasGrid()
829: 
830:             *-- ReadOnly por ULTIMO: o vinculo tambem o reseta, e o das colunas
831:             *-- tem de vir depois do Grid.ReadOnly (regra #18)
832:             THIS.HabilitarCampos(INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR"))
833: 
834:             *-- Popular o cursor NAO repinta a grade (regra #21): o

*-- Linhas 842 a 1015:
842:     ENDPROC
843: 
844:     *==========================================================================
845:     PROCEDURE RepintarGrade
846:     *==========================================================================
847:     *-- FUNIL UNICO de repintura da grade (regra #21a / CLAUDE.md, reincidencia
848:     *-- Erro192): "popular o cursor NAO repinta a grade", e o legado sempre
849:     *-- fecha com "Go Top In <cursor>" + "<grid>.Refresh" - aqui, o
850:     *-- "Select crSigSerPr / Go Top" + "ThisForm.Refresh()" do Init legado.
851:     *--
852:     *-- A regra manda reproduzir isso num METODO UNICO chamado em TODO caminho
853:     *-- que toca o cursor, e nao repetido inline: a repintura estava espalhada
854:     *-- em SEIS sites (CarregarLista, ValidarServico e os dois ramos de cada um
855:     *-- dos dois Grd<Coluna>KeyPress), e um setimo caminho que esquecesse o
856:     *-- Refresh deixaria a grade visualmente vazia com o cursor cheio - sintoma
857:     *-- que manda o diagnostico para SQL/cursor/permissao, longe da causa.
858:     *-- Mesmo desenho do dialogo-precedente FormSIGCCUSC.RepintarGrade.
859:     *--
860:     *-- par_lIrAoTopo - .T. reposiciona o ponteiro no primeiro registro (carga
861:     *--                 da grade: eh o "Go Top" do legado); .F. apenas repinta.
862:     *--                 O default eh .F. de proposito: depois de gravar na
863:     *--                 LINHA CORRENTE (ValidarServico) o "Go Top" MOVERIA o
864:     *--                 ponteiro para fora da linha que o usuario acabou de
865:     *--                 editar, e o legado nao faz isso - o Valid dele termina
866:     *--                 so com "ThisForm.Grade.Refresh()".
867:     *--
868:     *-- Guarda por USED(): em modo de validacao/teste o cursor pode nao existir
869:     *-- (InicializarForm pula a carga) e "SELECT <alias> inexistente" estouraria
870:     *-- "Alias is not found" dentro do TRY do chamador.
871:     *-- PUBLIC - chamado por CarregarLista, por ValidarServico e de fora da
872:     *-- classe pelo harness de teste (regra #3).
873:         LPARAMETERS par_lIrAoTopo
874:         LOCAL loc_lIrAoTopo
875: 
876:         loc_lIrAoTopo = (VARTYPE(par_lIrAoTopo) = "L" AND par_lIrAoTopo)
877: 
878:         IF !USED("cursor_4c_Dados")
879:             RETURN .F.
880:         ENDIF
881: 
882:         IF loc_lIrAoTopo
883:             SELECT cursor_4c_Dados
884:             GO TOP
885:         ENDIF
886: 
887:         THIS.grd_4c_Dados.Refresh()
888: 
889:         RETURN .T.
890:     ENDPROC
891: 
892:     *==========================================================================
893:     PROCEDURE BtnSairClick
894:     *==========================================================================
895:     *-- Transcricao do cmdSair.Click legado - o UNICO evento de botao que este
896:     *-- SCX tem:
897:     *--   ThisForm.ParentForm.Enabled = .T.
898:     *--   ThisForm.Release
899:     *--
900:     *-- A reabilitacao do form pai NAO se repete aqui: ela mora no Destroy,
901:     *-- para valer em QUALQUER caminho de fechamento (este botao, o ESC via
902:     *-- Cancel = .T., Alt+F4) - no legado, fechar por fora do cmdSair deixava o
903:     *-- Cadastro de Produtos desabilitado. O Release() desta linha passa pelo
904:     *-- Destroy, logo o efeito visivel eh identico ao do legado.
905:     *--
906:     *-- Release() e NAO Hide(): o par Hide + QueryUnload do projeto existe para
907:     *-- dialogo cujo CHAMADOR precisa LER um resultado depois do Show (padrao do
908:     *-- FormBuscaAuxiliar). Aqui nao ha resultado a ler - houveincl/houveexcl
909:     *-- nascem .F. e nunca mudam, porque o SCX nao tem botao de incluir nem de
910:     *-- excluir (ver cabecalho) -, e o legado grava "ThisForm.Release" mesmo.
911:     *-- Trocar por Hide() divergiria do legado e, sem chamador que chame
912:     *-- Release(), vazaria o objeto com a datasession privada e os cursores.
913:     *--
914:     *-- MEDIDO no VFP9 (2026-12-05, automation\ProbeF7Task831.prg): com
915:     *-- Cancel = .T. no botao e o Click ligado por BINDEVENT, o ESC num form
916:     *-- MODAL ACIONA este delegate e o Show(1) devolve - isto eh, o ESC do
917:     *-- legado continua fechando a tela mesmo o Click nativo do botao estando
918:     *-- vazio. Sem a medicao, "o metodo existe" nao provaria o ROTEAMENTO do
919:     *-- evento (ver regra #3 / PEMSTATUS mente sobre escopo).
920:     *-- PUBLIC - alvo de BINDEVENT (regra #3).
921:         THIS.Release()
922:     ENDPROC
923: 
924:     *==========================================================================
925:     PROTECTED PROCEDURE ConfigurarLookupServico
926:     *==========================================================================
927:     *-- Liga os eventos das DUAS celulas da grade - a superficie de ENTRADA
928:     *-- desta tela. O SCX nao tem TextBox solto algum: os unicos campos
929:     *-- digitaveis sao Column1.Text1 (Codigo) e Column2.Text1 (Descricao), e os
930:     *-- dois tem lookup no Valid do legado. Por isso esta fase nao acrescenta
931:     *-- campo nenhum a tela - acrescenta os lookups dessas duas celulas.
932:     *--
933:     *-- GotFocus snapshotta o valor anterior na .Tag (espelha o
934:     *-- "This.Tag = This.Value" do When legado, que eh o que faz o
935:     *-- "If (This.Tag <> This.Value)" do Valid saber se o conteudo mudou) e
936:     *-- KeyPress dispara a validacao/lookup no ENTER/TAB/F4.
937:     *--
938:     *-- POR QUE KeyPress E NAO Valid: BINDEVENT em "Valid" de TextBox de Column
939:     *-- nao dispara de forma confiavel no VFP9 (regra #46), e o handler SO abre
940:     *-- o picker dentro de IF par_nKeyCode = 13/9/115 - o teste explicito da
941:     *-- tecla eh o que torna KeyPress legitimo aqui, em vez de abrir o dialogo a
942:     *-- cada caractere digitado (regra #47). Mesmo padrao do dialogo irmao
943:     *-- FormSigPrCar, que migra os dois Valid gemeos do SIGPRCAR.
944:         BINDEVENT(THIS.grd_4c_Dados.Column1.Text1, "GotFocus", THIS, "GrdColumn1GotFocus")
945:         BINDEVENT(THIS.grd_4c_Dados.Column1.Text1, "KeyPress", THIS, "GrdColumn1KeyPress")
946: 
947:         BINDEVENT(THIS.grd_4c_Dados.Column2.Text1, "GotFocus", THIS, "GrdColumn2GotFocus")
948:         BINDEVENT(THIS.grd_4c_Dados.Column2.Text1, "KeyPress", THIS, "GrdColumn2KeyPress")
949:     ENDPROC
950: 
951:     *==========================================================================
952:     PROCEDURE GrdColumn1GotFocus
953:     *==========================================================================
954:     *-- Espelha "This.Tag = This.Value" do When legado de Column1.Text1.
955:     *-- PUBLIC - alvo de BINDEVENT (regra #3)
956:         THIS.grd_4c_Dados.Column1.Text1.Tag = ALLTRIM(THIS.grd_4c_Dados.Column1.Text1.Value)
957:     ENDPROC
958: 
959:     *==========================================================================
960:     PROCEDURE GrdColumn1KeyPress
961:     LPARAMETERS par_nKeyCode, par_nShiftAltCtrl
962:     *==========================================================================
963:     *-- Espelha SIGSERPR.Grade.Column1.Text1.Valid do legado: ao confirmar a
964:     *-- celula de Codigo (ENTER/TAB) ou pedir o lookup (F4), resolve o servico
965:     *-- em SigPrSer (match exato primeiro, senao abre o picker), bloqueia
966:     *-- duplicidade e grava o par Codigo/Descricao na linha corrente.
967:     *--
968:     *-- O gate de modo eh a transcricao do When legado
969:     *-- (InList(ThisForm.pcEscolha,'INSERIR','ALTERAR')). Com pcEscolha fixo em
970:     *-- CONSULTAR - valor LITERAL do Init legado - ele devolve .F. e o corpo nao
971:     *-- roda, exatamente como no legado, onde a celula nunca recebia foco e o
972:     *-- Valid nunca disparava. O gate fica aqui, e nao resolvido pelo migrador,
973:     *-- para que um chamador que passe a abrir este dialogo em modo de edicao
974:     *-- ganhe o comportamento do legado sem reescrever o handler.
975:     *-- PUBLIC - alvo de BINDEVENT (regra #3)
976:         LPARAMETERS par_nKeyCode, par_nShiftAltCtrl
977:         LOCAL loc_oTxt, loc_cValorAtual, loc_cValorAnterior, loc_cCidChaves
978: 
979:         IF par_nKeyCode != 13 AND par_nKeyCode != 9 AND par_nKeyCode != 115
980:             RETURN
981:         ENDIF
982: 
983:         IF !INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR")
984:             RETURN
985:         ENDIF
986: 
987:         IF !USED("cursor_4c_Dados")
988:             RETURN
989:         ENDIF
990: 
991:         loc_oTxt           = THIS.grd_4c_Dados.Column1.Text1
992:         loc_cValorAtual    = ALLTRIM(loc_oTxt.Value)
993:         loc_cValorAnterior = ALLTRIM(TRANSFORM(loc_oTxt.Tag))
994: 
995:         *-- "If (This.Tag <> This.Value)" do legado: so reage se o conteudo da
996:         *-- celula realmente mudou
997:         IF loc_cValorAtual == loc_cValorAnterior
998:             RETURN
999:         ENDIF
1000: 
1001:         SELECT cursor_4c_Dados
1002:         IF EOF()
1003:             RETURN
1004:         ENDIF
1005:         loc_cCidChaves = ALLTRIM(cidchaves)
1006: 
1007:         IF EMPTY(loc_cValorAtual)
1008:             *-- "Else / Replace Codigos With [], Descrs With []" do legado
1009:             THIS.LimparServicoDaLinha(loc_cCidChaves)
1010:             THIS.RepintarGrade(.F.)
1011:         ELSE
1012:             THIS.ValidarServico(loc_cValorAtual, loc_cCidChaves, "cods")
1013:         ENDIF
1014: 
1015:         *-- Re-sincroniza a .Tag com o que FICOU na linha: o picker eh modal e

*-- Linhas 1027 a 1146:
1027:     ENDPROC
1028: 
1029:     *==========================================================================
1030:     PROCEDURE GrdColumn2GotFocus
1031:     *==========================================================================
1032:     *-- Espelha "This.Tag = This.Value" do When legado de Column2.Text1 e,
1033:     *-- em seguida, a SEGUNDA condicao desse mesmo When
1034:     *-- (And Empty(ThisForm.Grade.Column1.text1.Value)): a Descricao so eh
1035:     *-- digitavel enquanto o Codigo da MESMA linha estiver vazio - o usuario
1036:     *-- busca o servico por UM caminho ou pelo outro, nunca pelos dois ao mesmo
1037:     *-- tempo. Column.ReadOnly nao varia por celula (por isso HabilitarCampos
1038:     *-- nao da conta desta parte), entao o gate eh aplicado aqui devolvendo o
1039:     *-- foco para Column1.
1040:     *-- PUBLIC - alvo de BINDEVENT (regra #3)
1041:         THIS.grd_4c_Dados.Column2.Text1.Tag = ALLTRIM(THIS.grd_4c_Dados.Column2.Text1.Value)
1042: 
1043:         IF !EMPTY(ALLTRIM(THIS.grd_4c_Dados.Column1.Text1.Value))
1044:             THIS.grd_4c_Dados.Column1.SetFocus()
1045:         ENDIF
1046:     ENDPROC
1047: 
1048:     *==========================================================================
1049:     PROCEDURE GrdColumn2KeyPress
1050:     LPARAMETERS par_nKeyCode, par_nShiftAltCtrl
1051:     *==========================================================================
1052:     *-- Espelha SIGSERPR.Grade.Column2.Text1.Valid do legado: mesmo fluxo do
1053:     *-- Codigo (GrdColumn1KeyPress), so muda a coluna usada no match exato -
1054:     *-- aqui a busca eh pela DESCRICAO, como no fwBuscaExt daquele Valid, que
1055:     *-- passa 'Descrs' no lugar de 'Codigos' e inverte a ordem do mAddColuna.
1056:     *-- PUBLIC - alvo de BINDEVENT (regra #3)
1057:         LPARAMETERS par_nKeyCode, par_nShiftAltCtrl
1058:         LOCAL loc_oTxt, loc_cValorAtual, loc_cValorAnterior, loc_cCidChaves
1059: 
1060:         IF par_nKeyCode != 13 AND par_nKeyCode != 9 AND par_nKeyCode != 115
1061:             RETURN
1062:         ENDIF
1063: 
1064:         IF !INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR")
1065:             RETURN
1066:         ENDIF
1067: 
1068:         IF !USED("cursor_4c_Dados")
1069:             RETURN
1070:         ENDIF
1071: 
1072:         loc_oTxt           = THIS.grd_4c_Dados.Column2.Text1
1073:         loc_cValorAtual    = ALLTRIM(loc_oTxt.Value)
1074:         loc_cValorAnterior = ALLTRIM(TRANSFORM(loc_oTxt.Tag))
1075: 
1076:         IF loc_cValorAtual == loc_cValorAnterior
1077:             RETURN
1078:         ENDIF
1079: 
1080:         SELECT cursor_4c_Dados
1081:         IF EOF()
1082:             RETURN
1083:         ENDIF
1084:         loc_cCidChaves = ALLTRIM(cidchaves)
1085: 
1086:         IF EMPTY(loc_cValorAtual)
1087:             THIS.LimparServicoDaLinha(loc_cCidChaves)
1088:             THIS.RepintarGrade(.F.)
1089:         ELSE
1090:             THIS.ValidarServico(loc_cValorAtual, loc_cCidChaves, "descs")
1091:         ENDIF
1092: 
1093:         SELECT cursor_4c_Dados
1094:         LOCATE FOR ALLTRIM(cidchaves) == loc_cCidChaves
1095:         IF FOUND()
1096:             loc_oTxt.Tag = ALLTRIM(descs)
1097:         ENDIF
1098: 
1099:         THIS.RepintarGrade(.F.)
1100:     ENDPROC
1101: 
1102:     *==========================================================================
1103:     PROCEDURE AbrirLookupServico
1104:     *==========================================================================
1105:     *-- Picker de servicos. Transcreve o
1106:     *--   CreateObject('fwBuscaExt', <conn>, <catalogo>, 'CrListaRemota',
1107:     *--                'Codigos'|'Descrs', This.Value, 'Selecao', .t., .f., <filtro>)
1108:     *--   If Not loLista.plAchouRegistro / mAddColuna / mAddColuna / Show()
1109:     *-- dos DOIS Valid do legado, com a mesma semantica: tenta antes o match
1110:     *-- exato (feito em ValidarServico, que eh quem chama este metodo) e so
1111:     *-- exibe a lista quando o valor digitado nao resolveu sozinho.
1112:     *--
1113:     *-- par_cValorFiltro - texto digitado na celula (prefixo da busca); vazio
1114:     *--                    abre a lista completa do catalogo
1115:     *-- par_cCampoBusca  - "cods" (Column1) ou "descs" (Column2): define a
1116:     *--                    ORDENACAO e a ORDEM DAS COLUNAS do picker, iguais as
1117:     *--                    do mAddColuna do Valid correspondente
1118:     *--
1119:     *-- Retorno: .T. se o usuario selecionou; o par escolhido fica em
1120:     *--          THIS.this_cLkpCodigo / THIS.this_cLkpDescricao (ver o
1121:     *--          comentario na declaracao dessas properties).
1122:     *--
1123:     *-- DE ONDE VEM O CATALOGO (e por que NAO eh SigCrRap):
1124:     *--   Os dois Valid do SCX sao COPIA do SIGPRCAR (Caracteristicas do
1125:     *--   Produto) e ficaram com os nomes de la: consultam 'SigCrRap', gravam
1126:     *--   em 'crSigPrCar' e comparam 'pkChaves'. Nenhum dos tres pertence a esta
1127:     *--   tela - medido no schema canonico: SigSerPr tem (cidchaves, cods,
1128:     *--   cpros) e NAO tem pkchaves; SigCrRap tem (codigos char(20),
1129:     *--   descrs char(40), cgrus) e eh o catalogo da familia SigPrCar/SigPrCa2
1130:     *--   (o proprio SIGCDPRO faz "SigPrCa2 a Inner Join SigCrRap b On
1131:     *--   a.Codigos = b.Codigos"). Transcrever ao pe da letra escreveria um
1132:     *--   codigo de 20 caracteres de CARACTERISTICA no cods char(3) de SERVICO,
1133:     *--   e no cursor errado - violaria o PILAR 2.
1134:     *--   O catalogo desta tela eh SigPrSer (cods char(3) + descs char(30)): eh
1135:     *--   a tabela que a propria grade exibe, pelo JOIN da query que o form PAI
1136:     *--   usa para montar crSigSerPr -
1137:     *--     select a.*, b.descs from sigserpr a
1138:     *--       join sigprser b on a.cods = b.cods where a.cpros = ?pPro
1139:     *--   (SIGCDPRO, transcrita em SigSerPrBO.Buscar). O codigo que a celula
1140:     *--   aceita tem de existir nesse mesmo catalogo, senao a linha gravada
1141:     *--   desaparece da grade no proximo JOIN.
1142:     *--   Isso nunca apareceu no legado porque o Valid era CODIGO MORTO: o When
1143:     *--   devolve InList(pcEscolha,'INSERIR','ALTERAR') e o Init grava
1144:     *--   pcEscolha = [CONSULTAR] LITERAL, entao a celula nunca recebia foco.
1145:     *--
1146:     *-- POR QUE NAO HA FILTRO DE GRUPO: o 9o argumento do fwBuscaExt legado eh

*-- Linhas 1217 a 1323:
1217:                     *-- Catalogo de servicos vazio eh DADO, nao erro: avisar e
1218:                     *-- deixar o valor digitado onde esta (regra #50 - apagar o
1219:                     *-- que o usuario digitou impediria o preenchimento)
1220:                     MsgAviso("Nenhum servi" + CHR(231) + "o cadastrado.", loc_cTitulo)
1221:                 ELSE
1222:                     *-- FormBuscaAuxiliar pela API DefinirCursor/Mostrar: o
1223:                     *-- cursor JA esta populado aqui, entao NAO se usa o Init
1224:                     *-- com parametros (que dispararia um SELECT proprio e, com
1225:                     *-- o 1o argumento deslocado, abriria o picker vazio -
1226:                     *-- regras #36/#37).
1227:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1228: 
1229:                     IF VARTYPE(loc_oBusca) = "O"
1230:                         *-- DefinirCursor fixa os campos que Mostrar() le de
1231:                         *-- volta (Cods/Descs) e ja monta as 2 colunas
1232:                         loc_oBusca.DefinirCursor(loc_cCursor, "Cods", "Descs", loc_cTitulo)
1233: 
1234:                         *-- Ordem das colunas igual ao mAddColuna de cada Valid
1235:                         *-- legado: buscando por Codigo mostra Codigo/Descricao;
1236:                         *-- buscando por Descricao mostra Descricao/Codigo
1237:                         loc_oBusca.this_nColunas = 0
1238:                         IF loc_cCampo == "descs"
1239:                             loc_oBusca.mAddColuna("Descs", "", "Descri" + CHR(231) + CHR(227) + "o")
1240:                             loc_oBusca.mAddColuna("Cods",  "", "C" + CHR(243) + "digo")
1241:                         ELSE
1242:                             loc_oBusca.mAddColuna("Cods",  "", "C" + CHR(243) + "digo")
1243:                             loc_oBusca.mAddColuna("Descs", "", "Descri" + CHR(231) + CHR(227) + "o")
1244:                         ENDIF
1245: 
1246:                         *-- Mostrar() devolve .F. tambem quando o usuario sai
1247:                         *-- pelo ESC - eh o "If (Lastkey() <> 27)" do legado,
1248:                         *-- cujo ramo falso limpava as duas colunas da linha
1249:                         IF loc_oBusca.Mostrar()
1250:                             THIS.this_cLkpCodigo    = ALLTRIM(loc_oBusca.cCodigoSelecionado)
1251:                             THIS.this_cLkpDescricao = ALLTRIM(loc_oBusca.cDescricaoSelecionada)
1252:                             loc_lSelecionou         = .T.
1253:                         ENDIF
1254: 
1255:                         loc_oBusca.Release()
1256:                         loc_oBusca = .NULL.
1257:                     ENDIF
1258:                 ENDIF
1259:             ENDIF
1260: 
1261:             IF USED(loc_cCursor)
1262:                 USE IN SELECT(loc_cCursor)
1263:             ENDIF
1264:         CATCH TO loc_oErro
1265:             MsgErro("Erro ao abrir a busca de servi" + CHR(231) + "os:" + CHR(13) + ;
1266:                     loc_oErro.Message + CHR(13) + ;
1267:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1268:                     "Procedure: " + loc_oErro.Procedure, "Erro")
1269:             IF USED(loc_cCursor)
1270:                 USE IN SELECT(loc_cCursor)
1271:             ENDIF
1272:         ENDTRY
1273: 
1274:         *-- Liberar a guarda DEPOIS do ENDTRY, para valer tambem quando o CATCH
1275:         *-- dispara - senao a flag trava ligada e mata o lookup pelo resto da
1276:         *-- vida do form (regra #47)
1277:         THIS.this_lLookupAberto = .F.
1278: 
1279:         RETURN loc_lSelecionou
1280:     ENDPROC
1281: 
1282:     *==========================================================================
1283:     PROTECTED PROCEDURE ValidarServico
1284:     *==========================================================================
1285:     *-- Funil UNICO dos dois caminhos de lookup (Codigo e Descricao). Transcreve
1286:     *-- o corpo dos dois Valid legado na ordem em que eles acontecem:
1287:     *--   1. resolve o servico (match exato em SigPrSer; sem match, picker)
1288:     *--   2. recusa duplicidade contra as OUTRAS linhas do proprio cursor -
1289:     *--      "Select a.Codigos From crSigPrCar a Where a.Codigos =
1290:     *--       CrListaRemota.Codigos And a.pkChaves <> crSigPrCar.pkChaves"
1291:     *--   3. grava o par na linha corrente - "Replace Codigos With
1292:     *--      CrListaRemota.Codigos, Descrs With CrListaRemota.Descrs"
1293:     *--
1294:     *-- par_cValor       - texto digitado na celula (Codigo OU Descricao)
1295:     *-- par_cCidChaves   - cidchaves da linha corrente do cursor_4c_Dados. O
1296:     *--                    legado usava pkChaves, coluna que SigSerPr nao tem
1297:     *--                    (veio do copia-e-cola do SIGPRCAR); a chave real
1298:     *--                    desta tabela eh cidchaves char(20), que o
1299:     *--                    SigSerPrBO.Buscar ja traz no cursor.
1300:     *-- par_cCampoBusca  - "cods" (Column1) ou "descs" (Column2): coluna de
1301:     *--                    SigPrSer usada no match EXATO, transcrevendo o 5o
1302:     *--                    argumento do fwBuscaExt de cada Valid
1303:     *--
1304:     *-- A linha eh sempre reencontrada por LOCATE FOR cidchaves antes de
1305:     *-- gravar: o picker eh modal e pode ter movido o ponteiro do cursor
1306:     *-- (equivalente ao "lnReg = Recno(...) / Go lnReg" do Valid de Column1).
1307:         LPARAMETERS par_cValor, par_cCidChaves, par_cCampoBusca
1308:         LOCAL loc_cCampoBusca, loc_cSQL, loc_nResultado, loc_lAchou
1309:         LOCAL loc_cCodigoSel, loc_cDescrSel, loc_lDuplicado, loc_oErro
1310: 
1311:         loc_lAchou      = .F.
1312:         loc_cCodigoSel  = ""
1313:         loc_cDescrSel   = ""
1314:         loc_cCampoBusca = IIF(VARTYPE(par_cCampoBusca) = "C" AND ;
1315:                               LOWER(ALLTRIM(par_cCampoBusca)) == "descs", "descs", "cods")
1316: 
1317:         *-- Match EXATO: eh o "If Not loLista.plAchouRegistro" do legado - o
1318:         *-- fwBuscaExt resolvia sozinho quando o valor digitado achava UM
1319:         *-- registro, e so mostrava a lista quando nao achava
1320:         TRY
1321:             IF USED("cursor_4c_LkpSerExato")
1322:                 USE IN SELECT("cursor_4c_LkpSerExato")
1323:             ENDIF

*-- Linhas 1352 a 1519:
1352:             MsgErro("Erro ao validar o servi" + CHR(231) + "o:" + CHR(13) + ;
1353:                     loc_oErro.Message + CHR(13) + ;
1354:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1355:                     "Procedure: " + loc_oErro.Procedure, "Erro")
1356:             IF USED("cursor_4c_LkpSerExato")
1357:                 USE IN SELECT("cursor_4c_LkpSerExato")
1358:             ENDIF
1359:         ENDTRY
1360: 
1361:         *-- Sem match exato o legado abre o picker. O par selecionado vem por
1362:         *-- PROPERTY, nunca lido de volta das celulas da grade (ver comentario
1363:         *-- em this_cLkpCodigo).
1364:         IF !loc_lAchou
1365:             IF THIS.AbrirLookupServico(par_cValor, loc_cCampoBusca)
1366:                 loc_cCodigoSel = ALLTRIM(THIS.this_cLkpCodigo)
1367:                 loc_cDescrSel  = ALLTRIM(THIS.this_cLkpDescricao)
1368:                 loc_lAchou     = !EMPTY(loc_cCodigoSel)
1369:             ENDIF
1370:         ENDIF
1371: 
1372:         IF !loc_lAchou
1373:             *-- "Else / Replace Codigos With [], Descrs With []" do legado - o
1374:             *-- ramo do Lastkey() = 27 (ESC) e o do picker dispensado
1375:             THIS.LimparServicoDaLinha(par_cCidChaves)
1376:         ELSE
1377:             *-- Duplicidade nas OUTRAS linhas: mesmo servico ja lancado para
1378:             *-- este produto
1379:             loc_lDuplicado = .F.
1380:             SELECT cursor_4c_Dados
1381:             SCAN FOR ALLTRIM(cods) == loc_cCodigoSel AND ;
1382:                      ALLTRIM(cidchaves) != ALLTRIM(par_cCidChaves)
1383:                 loc_lDuplicado = .T.
1384:                 EXIT
1385:             ENDSCAN
1386: 
1387:             IF loc_lDuplicado
1388:                 *-- MsgAviso (nao MsgErro): eh validacao de uso, nao falha
1389:                 *-- tecnica. O texto espelha o MessageBox(...,48,'Atencao') do
1390:                 *-- legado, com o substantivo desta tela - o legado dizia
1391:                 *-- "Caracteristica" por ter sido copiado do SIGPRCAR.
1392:                 MsgAviso("Servi" + CHR(231) + "o J" + CHR(225) + " Informado " + ;
1393:                          "Para Este Produto!!!", "Aten" + CHR(231) + CHR(227) + "o")
1394:                 THIS.LimparServicoDaLinha(par_cCidChaves)
1395:             ELSE
1396:                 THIS.GravarServicoNaLinha(par_cCidChaves, loc_cCodigoSel, loc_cDescrSel)
1397:             ENDIF
1398:         ENDIF
1399: 
1400:         *-- "ThisForm.Grade.Refresh()" com que os DOIS Valid legado terminam.
1401:         *-- SEM ir ao topo: o par acabou de ser gravado na LINHA CORRENTE e o
1402:         *-- "Go Top" tiraria o ponteiro dela (ver RepintarGrade).
1403:         THIS.RepintarGrade(.F.)
1404:     ENDPROC
1405: 
1406:     *==========================================================================
1407:     PROTECTED PROCEDURE GravarServicoNaLinha
1408:     *==========================================================================
1409:     *-- Transcreve o "Replace Codigos With ..., Descrs With ... In <cursor>" dos
1410:     *-- dois Valid legado, reencontrando a linha pela chave (o picker modal pode
1411:     *-- ter movido o ponteiro - equivale ao "Go lnReg" do legado).
1412:     *--
1413:     *-- LEFT pelas larguras do schema (sigserpr.cods char(3) e a descs char(30)
1414:     *-- que vem de sigprser): o valor chega do catalogo e ja cabe, mas o corte
1415:     *-- explicito eh o par do MaxLength das celulas (regra #19) e protege de
1416:     *-- "String or binary data would be truncated" caso o catalogo cresca.
1417:     *--
1418:     *-- O cursor da grade eh o cursor SOMENTE-LEITURA do SQLEXEC (SigSerPrBO.
1419:     *-- Buscar) - correto para esta tela, que eh um visualizador e nunca chega
1420:     *-- aqui com pcEscolha = CONSULTAR. O TRY/CATCH existe para que, se um
1421:     *-- chamador futuro abrir o dialogo em modo de edicao sem antes tornar o
1422:     *-- cursor READWRITE, o usuario receba a mensagem do sistema em vez do
1423:     *-- Program Error cru do VFP - e o retorno .F. deixa o chamador desfazer.
1424:         LPARAMETERS par_cCidChaves, par_cCods, par_cDescs
1425:         LOCAL loc_lGravou, loc_oErro
1426:         loc_lGravou = .F.
1427: 
1428:         TRY
1429:             SELECT cursor_4c_Dados
1430:             LOCATE FOR ALLTRIM(cidchaves) == ALLTRIM(par_cCidChaves)
1431: 
1432:             IF FOUND()
1433:                 REPLACE cods  WITH LEFT(par_cCods,  3), ;
1434:                         descs WITH LEFT(par_cDescs, 30) IN cursor_4c_Dados
1435:                 loc_lGravou = .T.
1436:             ENDIF
1437:         CATCH TO loc_oErro
1438:             MsgErro("Erro ao gravar o servi" + CHR(231) + "o na linha:" + CHR(13) + ;
1439:                     loc_oErro.Message + CHR(13) + ;
1440:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1441:                     "Procedure: " + loc_oErro.Procedure, "Erro")
1442:         ENDTRY
1443: 
1444:         RETURN loc_lGravou
1445:     ENDPROC
1446: 
1447:     *==========================================================================
1448:     PROTECTED PROCEDURE LimparServicoDaLinha
1449:     *==========================================================================
1450:     *-- "Replace Codigos With [], Descrs With [] In <cursor>" do legado, que
1451:     *-- aparece em TRES ramos dos dois Valid: celula esvaziada, saida por ESC do
1452:     *-- picker e duplicidade recusada. Reaproveita GravarServicoNaLinha para que
1453:     *-- a escrita na grade tenha uma fonte unica.
1454:         LPARAMETERS par_cCidChaves
1455: 
1456:         RETURN THIS.GravarServicoNaLinha(par_cCidChaves, "", "")
1457:     ENDPROC
1458: 
1459:     *==========================================================================
1460:     PROTECTED PROCEDURE TornarControlesVisiveis
1461:     *==========================================================================
1462:         *-- AddObject cria todo controle com Visible = .F.; este metodo liga a
1463:         *-- visibilidade recursivamente. Chamado sem argumento para varrer o
1464:         *-- form inteiro, ou com um container para varrer so o ramo dele.
1465:         *--
1466:         *-- Este form NAO tem container flutuante (painel que o legado mantem
1467:         *-- oculto e alterna por botao), logo nao ha nome a excluir da varredura
1468:         *-- - o SCX declara UM unico container, a faixa do cabecalho, que eh
1469:         *-- visivel sempre.
1470:         LPARAMETERS par_oContainer
1471:         LOCAL loc_oContainer, loc_i, loc_oControl
1472: 
1473:         IF VARTYPE(par_oContainer) = "O"
1474:             loc_oContainer = par_oContainer
1475:         ELSE
1476:             loc_oContainer = THIS
1477:         ENDIF
1478: 
1479:         FOR loc_i = 1 TO loc_oContainer.ControlCount
1480:             loc_oControl = loc_oContainer.Controls(loc_i)
1481:             IF VARTYPE(loc_oControl) = "O"
1482:                 *-- Recursao ANTES de ligar o pai. O teste eh por ControlCount e
1483:                 *-- nao por nome de classe: PEMSTATUS so confirma que o membro
1484:                 *-- existe, e Grid/Column respondem a hierarquia diferente.
1485:                 IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND loc_oControl.ControlCount > 0
1486:                     THIS.TornarControlesVisiveis(loc_oControl)
1487:                 ENDIF
1488:                 IF PEMSTATUS(loc_oControl, "Visible", 5)
1489:                     loc_oControl.Visible = .T.
1490:                 ENDIF
1491:             ENDIF
1492:         ENDFOR
1493:     ENDPROC
1494: 
1495:     *==========================================================================
1496:     PROCEDURE Destroy
1497:     *==========================================================================
1498:         *-- Reabilita o form pai. Espelha "ThisForm.ParentForm.Enabled = .T." do
1499:         *-- cmdSair.Click legado, mas feito AQUI para valer em QUALQUER caminho
1500:         *-- de fechamento (botao Encerrar, ESC via Cancel = .T., Alt+F4) - no
1501:         *-- legado, fechar por outro caminho que nao o cmdSair deixava o
1502:         *-- Cadastro de Produtos desabilitado.
1503:         IF VARTYPE(THIS.par_oFormPai) = "O"
1504:             THIS.par_oFormPai.Enabled = .T.
1505:         ENDIF
1506: 
1507:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1508:             THIS.this_oBusinessObject = .NULL.
1509:         ENDIF
1510: 
1511:         THIS.par_oFormPai = .NULL.
1512: 
1513:         *-- DODEFAULT() por ULTIMO: FormBase.Destroy refaz os popups do menu
1514:         *-- principal (RELEASE POPUP + CriarMenuPrincipal), e sem ele o menu
1515:         *-- aparece encolhido depois de qualquer form modal fechar.
1516:         DODEFAULT()
1517:     ENDPROC
1518: 
1519: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigSerPrBO.prg):
*====================================================================
* SigSerPrBO.prg
*
* Business Object para SigSerPr (Servicos do Produto)
* Tabela: sigserpr (cidchaves char(20) - PK, cods char(3), cpros char(14))
* Sub-formulario modal chamado de dentro do Cadastro de Produtos (SigCdPro)
* para gerenciar os servicos vinculados ao produto corrente.
* A descricao (Descs) nao existe na tabela sigserpr - vem do catalogo de
* servicos sigprser (cods char(3) + descs char(30)) pelo JOIN em Cods,
* conforme a query que o form PAI (SIGCDPRO) usa para montar crSigSerPr.
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigSerPrBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela sigserpr)
    this_cCidChaves = ""    && cidchaves char(20) - PK (fUniqueIds())
    this_cCpros     = ""    && cpros char(14) - FK para SigCdPro.CPros
    this_cCods      = ""    && cods char(3) - codigo do servico

    *-- Propriedade de apoio (NAO persistida em sigserpr - vem do lookup do catalogo de servicos)
    this_cDescs     = ""    && descs - descricao do servico

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigSerPr"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigSerPrBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna a chave primaria (cidchaves) para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Mapeia campos do cursor para as propriedades do BO
    * par_cAliasCursor: alias do cursor de origem (SELECT * do SQLEXEC)
    * this_cDescs eh de apoio (lookup no catalogo de servicos) e so eh
    * carregado quando o cursor de origem traz essa coluna
    *====================================================================
    PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidChaves = TratarNulo(cidchaves, "C")
            THIS.this_cCods      = TratarNulo(cods, "C")
            THIS.this_cCpros     = TratarNulo(cpros, "C")

            IF TYPE(par_cAliasCursor + ".descs") != "U"
                THIS.this_cDescs = TratarNulo(descs, "C")
            ELSE
                THIS.this_cDescs = ""
            ENDIF

            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - INSERT na tabela sigserpr
    * cidchaves eh gerado por fUniqueIds() (regra #22 - chave Fortyus)
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidChaves)
                THIS.this_cCidChaves = fUniqueIds()
            ENDIF

            loc_cSQL = "INSERT INTO sigserpr (cidchaves, cods, cpros)" + ;
                       " VALUES (" + ;
                       EscaparSQL(THIS.this_cCidChaves) + ", " + ;
                       EscaparSQL(THIS.this_cCods)      + ", " + ;
                       EscaparSQL(THIS.this_cCpros)      + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao incluir servi" + CHR(231) + "o do produto:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro em SigSerPrBO.Inserir:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE na tabela sigserpr (pela chave cidchaves)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE sigserpr SET" + ;
                       " cods  = " + EscaparSQL(THIS.this_cCods)  + "," + ;
                       " cpros = " + EscaparSQL(THIS.this_cCpros) + ;
                       " WHERE cidchaves = " + EscaparSQL(THIS.this_cCidChaves)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar servi" + CHR(231) + "o do produto:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro em SigSerPrBO.Atualizar:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Popula cursor_4c_Dados com os servicos do produto corrente
    *
    * TRANSCRICAO LITERAL da query do form PAI (SIGCDPRO). No legado este
    * cursor nao era montado pelo dialogo: o SIGCDPRO declarava
    *   lcQrySerPr = [select a.*, b.descs from sigserpr a join sigprser b
    *                 on a.cods = b.cods where a.cpros = ?pPro]
    *   .AddCursor('SigSerPr', 'cIdChaves', 'crSigSerPr', '', '', lcQrySerPr)
    * e o SIGSERPR.Init apenas ligava a grade a crSigSerPr. Como o form
    * migrado tem DataSession PRIVADA e fala com o banco pela propria camada
    * de dados, a consulta passa a morar AQUI - mesma adaptacao do dialogo
    * irmao SigPrCarBO.Buscar.
    *
    * POR QUE A DESCRICAO VEM DE sigprser (e NAO de SigCdSer):
    *   sigserpr so tem cidchaves/cods/cpros - descs nao existe la. O
    *   catalogo que o legado usa no JOIN eh sigprser (cods char(3) +
    *   descs char(30)), conforme a query acima. SigCdSer tambem tem
    *   cods + descs e por isso eh um sosia tentador, mas o legado NAO a
    *   usa - escolher por semelhanca de nome mudaria a origem do dado.
    *
    * JOIN (INNER) e SEM ORDER BY sao do legado: codigo de servico que nao
    * exista em sigprser nao aparece na grade, e a ordem eh a natural do
    * SELECT, como no "Select crSigSerPr / Go Top" do Init legado.
    *
    * Cursor SOMENTE-LEITURA do SQLEXEC eh suficiente: esta tela eh um
    * VISUALIZADOR (pcEscolha fixo em CONSULTAR no Init legado, When das
    * duas celulas sempre .F.), logo nenhuma celula da grade edita e nao ha
    * REPLACE/APPEND local a sustentar - a copia READWRITE exigida por grade
    * EDITAVEL nao se aplica aqui.
    *
    * PUBLIC (sem PROTECTED): o form chama THIS.this_oBusinessObject.Buscar()
    * de fora da classe - metodo protegido em qualquer nivel da heranca
    * estouraria "Property BUSCAR is not found" ao abrir a tela (regra #51).
    *====================================================================
    PROCEDURE Buscar(par_cCpros)
        LOCAL loc_cCpros, loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        *-- Produto pode vir por argumento (como o form chama) ou da propria
        *-- property, alimentada pelo InicializarForm
        loc_cCpros = IIF(VARTYPE(par_cCpros) = "C" AND !EMPTY(par_cCpros), ;
                         ALLTRIM(par_cCpros), ALLTRIM(THIS.this_cCpros))

        TRY
            *-- Fechar o alias ANTES do SQLEXEC: com o cursor ligado a grade,
            *-- SQLEXEC sobre buffer sujo falha com "Table buffer contains
            *-- uncommitted changes". O TABLEREVERT vai GUARDADO pelo
            *-- Buffering - sem buffering ele nao eh no-op, dispara o erro
            *-- 1586 "Function requires row or table buffering mode", e
            *-- cursor nascido de CREATE CURSOR/SQLEXEC tem Buffering = 1
            *-- (regra #52). USE IN fecha o alias mesmo com buffer sujo.
            IF USED("cursor_4c_Dados")
                IF CURSORGETPROP("Buffering", "cursor_4c_Dados") > 1
                    TABLEREVERT(.T., "cursor_4c_Dados")
                ENDIF
                USE IN cursor_4c_Dados
            ENDIF

            loc_cSQL = "SELECT a.cidchaves, a.cods, a.cpros, b.descs" + ;
                       "  FROM sigserpr a" + ;
                       "  JOIN sigprser b ON b.cods = a.cods" + ;
                       " WHERE a.cpros = " + EscaparSQL(loc_cCpros)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")

            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao buscar os servi" + CHR(231) + "os do produto:" + ;
                        CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro("Erro em SigSerPrBO.Buscar:" + CHR(13) + loc_oErro.Message + ;
                    " Ln=" + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

