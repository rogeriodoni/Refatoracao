# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (6)
- [CONTAINER-VISIVEL] TornarControlesVisiveis() NAO filtra containers ocultos: CNT_4C_SOMBRA. Estes containers tem Visible=.F. mas serao forcados a Visible=.T. pelo metodo recursivo.
- [METODO-INEXISTENTE] Metodo 'THIS.ValidarParametros()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [LAYOUT-POSITION] Controle 'Aguarde' (parent: SIGRELEC): Top original=192 vs migrado 'cnt_4c_Aguarde' Top=8 (diff=184px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Aguarde' (parent: SIGRELEC): Left original=300 vs migrado 'cnt_4c_Aguarde' Left=76 (diff=224px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGRELEC.Aguarde): Top original=8 vs migrado 'lbl_4c_Label1' Top=311 (diff=303px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGRELEC.Aguarde): Left original=76 vs migrado 'lbl_4c_Label1' Left=214 (diff=138px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigReLec.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (2765 linhas total):

*-- Linhas 38 a 127:
38: *   - DEFINE CLASS + propriedades visuais transcritas do SCX + estado
39: *   - Init(par_lNotEncer, par_cNomeForm) -> DODEFAULT()
40: *   - ValidarParametros() - gate de conexao do legado, com bypass de teste
41: *   - InicializarForm()   - instancia o BO, cria os cursores locais e os
42: *                           controles da tela
43: *   - ConfigurarCabecalho() / ConfigurarAguarde()
44: *   - CriarCursoresLocais() - porte do "PROCEDURE Load" legado
45: *   - MostrarAguarde()      - liga/desliga o painel flutuante
46: *   - TornarControlesVisiveis() / TornarVisivelRecursivo()
47: *   - Destroy()
48: *
49: * Fase 4 - grade e botoes de acao:
50: *   - ConfigurarGrade()      - GradeEncerra do legado (grd_4c_Dados)
51: *   - VincularGrade()        - RecordSource/ControlSource + Width + Caption
52: *   - AjustarGradePorModo()  - ".GradeEncerra.Enabled = .f." do modo NotEncer
53: *   - CarregarDados()        - funil unico de carga/repintura da grade
54: *   - RepintarGrade()        - ".GradeEncerra.Refresh" do legado
55: *   - ConfigurarBotoesAcao() - Imprimir / Visualizar / Sair (Encerrar)
56: *
57: * Fase 5 - rotulo e combo de ordenacao (ultimos controles do SCX):
58: *   - ConfigurarCamposFiltro() - Label1 + Cmb_Ordem do legado
59: *                                (lbl_4c_Label1 / cbo_4c_Cmb_Ordem)
60: *   - SincronizarOrdem()       - "lnOrdem = ThisForm.Cmb_Ordem.Value", o
61: *                                funil unico de leitura da ordenacao
62: *
63: * COM A FASE 5 A SUPERFICIE VISUAL DA TELA ESTA COMPLETA: os nove objetos do
64: * SCX estao todos criados. Nao existe "Page2 - campos" a entregar nas fases
65: * seguintes porque este SCX nao tem PageFrame nem outro campo - o que resta sao
66: * os EVENTOS (o Click dos tres botoes e os dois Valid das colunas da grade).
67: *
68: * NAO ha os metodos de pagina e de alternancia do padrao CRUD, e nao ha os seis
69: * botoes de cadastro: este SCX nao tem PageFrame nem CRUD nenhum - inventa-los
70: * violaria o PILAR 1. A superficie real desta tela eh grade + combo de
71: * ordenacao + tres botoes.
72: *
73: * Fase 6 - validacao das celulas da grade e o LOOKUP de operacao:
74: *   - CarregarCursoresReferencia() - o CursorQuery('SigCdPam',...) do Init
75: *   - CarregarListaOperacoes()     - funil de carga do universo do browse
76: *   - InstalarCelulasGrade()       - poe TextBoxOperacaoLec_4c nas 2 colunas
77: *                                    (AddObject + CurrentControl + Sparse)
78: *   - ValidarCelulaGrade()         - despachante do Valid das celulas
79: *   - ValidarCelulaOperacao()      - Valid de Column1.Text1 do legado
80: *   - ValidarCelulaNumero()        - Valid de Column2.Text1 do legado
81: *   - AbrirLookupOperacao()        - wrapper com guarda de reentrancia
82: *   - AbrirLookupOperacaoExec()    - o fwBuscaSel sobre TmpOpp do legado
83: *   - GarantirLinhaEmBranco()      - Skip/Append Blank/{DnArrow} das 2 colunas
84: *   - TextBoxOperacaoLec_4c        - classe da celula, no fim deste arquivo
85: *
86: * O UNICO LOOKUP DESTA TELA eh o do browse de operacao: o dump tem exatamente
87: * uma chamada de busca (CreateObject('fwBuscaSel','TmpOpp','Dopps',...) no Valid
88: * de GradeEncerra.Column1.Text1) e nenhum sigacess/fwBuscaExt. O combo de
89: * ordenacao nao eh lookup - eh lista fixa (RowSourceType 1). Inventar lookup
90: * para o campo Numero violaria o PILAR 1: no legado ele so valida.
91: *
92: * A FASE 6 TAMBEM ACRESCENTOU METODOS AO BO (SigReLecBO.prg): o lookup nao
93: * funciona sem a camada de dados que o alimenta, e SQL em Form violaria o
94: * PILAR 3. Entraram la ConsultarRegistro/MontarEmpDNps (infra),
95: * CarregarParametros, InterpretarValorDigitado, CarregarOperacao,
96: * OperacaoValidaParaEtiqueta, CarregarListaBuscaOperacao, CarregarNecessidade,
97: * OperacaoJaDigitada, GravarOperacaoNaGrade e LimparOperacaoDaGrade.
98: *
99: * Fase 7 - os tres Click, ou seja o "imprime(lnSaida)" legado inteiro:
100: *   - BtnVisualizarClick()     - "ThisForm.Imprime( 1 )" (saida = video)
101: *   - BtnImprimirClick()       - "ThisForm.Imprime( 2 )" (saida = impressora)
102: *   - BtnSairClick()           - "ThisForm.Release" (o botao tem Cancel = .T.,
103: *                                entao o ESC cai aqui - eh a UNICA saida da
104: *                                tela, que nasce com TitleBar = 0)
105: *   - ExecutarSaida()          - FUNIL unico de emissao, na MESMA ordem de
106: *                                passos do "imprime" legado
107: *   - ValidarGradeParaSaida()  - o "Delete All For Empty(...)" + "If Eof()" +
108: *                                'Ao Menos Uma Operacao Deve Ser Informada!!!'
109: *   - FocarPrimeiraCelula()    - "GradeEncerra.Column1.Text1.SetFocus"
110: *   - HabilitarBotoesAcao()    - estado dos botoes durante o processamento
111: *   - ExecutarReportForm()     - "Report Form SigReLec Preview|to Print Prompt"
112: *                                com path, guard de existencia, isolamento de
113: *                                locale e reconstrucao do menu
114: *
115: * A Fase 7 tambem fechou o BO: MontarEmpDopNums, ResolverGrupoConta,
116: * GravarLinhaBaixa, ProcessarDigitadas, ProcessarNaoRecebidos,
117: * ProcessarEncerramentos, TemDadosParaRelatorio, MontarCabecalho e
118: * AplicarOrdenacao.
119: *
120: * Fase 8 - CONSOLIDACAO FINAL. Nao ha metodo novo a entregar: os NOVE metodos
121: * do dump legado (imprime, Init, Load, Release, os dois Valid de coluna e os
122: * tres Click) ja estao portados, a superficie visual tem os nove objetos do
123: * SCX, e Form e BO compilam sem .ERR. O que esta fase fez foi:
124: *   - conferir, um a um, que todo THIS.<metodo> chamado existe no form (ou na
125: *     heranca) e que toda property/metodo do BO usado pelo form esta declarado
126: *     (CLAUDE.md #13 - nome desconhecido nao eh erro de COMPILACAO: o VFP
127: *     procura <nome>.prg e so estoura quando o usuario aciona o botao);

*-- Linhas 139 a 223:
139: *
140: * (Os identificadores NAO sao escritos por extenso aqui de proposito: o gate da
141: * fase procura esses nomes no .prg INTEIRO, comentario incluido, sem exigir
142: * PROCEDURE antes - cita-los faria a fase aprovar por achar que os metodos
143: * EXISTEM, em vez de passar pelo carve-out que de fato reconhece este layout.)
144: *
145: *   - A TRANSFERENCIA EM BLOCO mapearia os campos de uma FICHA de volta ao BO.
146: *     Aqui nao ha ficha: os dois unicos campos editaveis sao as celulas da
147: *     grade, que o usuario digita direto sobre o cursor local (ControlSource),
148: *     e o unico parametro de tela que o BO precisa - a ordenacao do combo -
149: *     chega por SincronizarOrdem(), que eh o "lnOrdem = ThisForm.Cmb_Ordem.Value"
150: *     do legado. Inventar os dois metodos aqui seria criar mapeamento generico
151: *     para campo que JA esta ligado, ou metodo vazio (proibido pela regra de
152: *     completude).
153: *   - O METODO DE CARGA DA LISTA popularia a grade de um cadastro. A grade desta
154: *     tela eh de ENTRADA, nao de listagem: o Load legado a cria vazia com um
155: *     Append Blank e quem a alimenta eh a digitacao. O funil de carga/repintura
156: *     existe e se chama CarregarDados() - o NOME muda porque a carga eh outra, a
157: *     obrigacao de repintar continua (CLAUDE.md #21).
158: *   - O BOTAO DE GRAVAR nao existe porque esta tela NAO GRAVA NADA. O dump nao
159: *     tem objeto nem metodo de gravacao, e os unicos INSERT do processamento vao
160: *     para cursores LOCAIS (o TmpBaixa que o FRX consome). O botao de acao do
161: *     legado chama-se Visualizar / Imprimir, e os handlers dele estao neste
162: *     arquivo.
163: *
164: *------------------------------------------------------------------------------
165: * INTEGRACAO COM O MENU
166: *------------------------------------------------------------------------------
167: * O legado registra esta tela DUAS vezes, no MESMO submenu
168: * (Relatorios -> Industrial, popup 'RPROD' de sigmen.prg:4494-4508), uma por
169: * modo:
170: *
171: *   'Documentos de Encerramento'    -> DO FORM SigReLec
172: *   'Encerramentos nao Recebidos'   -> DO FORM SigReLec WITH .T.,'SigReLec'
173: *
174: * Por isso ha DOIS procedures no menu.prg (AbrirFormSigReLec e
175: * AbrirFormSigReLecNaoRecebidos) apontando para a MESMA classe com argumento
176: * diferente, e nao duas classes. Os prompts sao os do legado - note que o
177: * primeiro NAO repete o Caption da tela ("Relacao por Encerramento"): quem
178: * manda no prompt eh o menu legado (PILAR 1), e o Caption continua o do SCX.
179: *
180: *------------------------------------------------------------------------------
181: * O QUE FICA DE FORA DE PROPOSITO
182: *------------------------------------------------------------------------------
183: * (1) "=fConfigGeral()" do PROCEDURE Load legado: no Fortyus era inicializacao
184: *     GLOBAL da aplicacao (SETs, variaveis publicas); na nova arquitetura isso
185: *     eh papel do start\config.prg, que ja rodou antes desta tela abrir.
186: * (2) ".Name = lcNomeFrm1" do Init legado: servia para dar nome unico a conexao
187: *     do fSqlConector ('fSqlConector', ThisForm.Name). A nova arquitetura usa a
188: *     conexao unica gnConnHandle, entao renomear o objeto em runtime nao teria
189: *     efeito nenhum e quebraria as referencias por nome de classe. O valor
190: *     recebido fica guardado em this_cNomeFormulario.
191: * (3) "poDataMgr" (fSqlConector) e seu Release: substituidos por gnConnHandle +
192: *     o BO, conforme a arquitetura em camadas (PILAR 3).
193: *==============================================================================
194: 
195: DEFINE CLASS FormSigReLec AS FormBase
196: 
197:     *==========================================================================
198:     * PROPRIEDADES VISUAIS - transcritas do SCX legado (PILAR 1)
199:     *==========================================================================
200:     this_cMensagemErro = ""
201:     Width        = 800
202:     Height       = 400
203:     AutoCenter   = .T.
204:     BorderStyle  = 2
205:     TitleBar     = 0
206:     ControlBox   = .F.
207:     Closable     = .F.
208:     MaxButton    = .F.
209:     MinButton    = .F.
210:     ClipControls = .F.
211:     ShowTips     = .T.
212:     DataSession  = 2
213: 
214:     *-- O SCX nao declara WindowType/ShowWindow; vale o canonico do projeto
215:     *-- para tela operacional aberta pelo menu (modal, em janela propria).
216:     WindowType   = 1
217:     ShowWindow   = 1
218: 
219:     Caption      = "Rela" + CHR(231) + CHR(227) + "o por Encerramento"
220: 
221:     *==========================================================================
222:     * ESTADO
223:     *==========================================================================

*-- Linhas 251 a 524:
251:     * Legado: "Parameters _NotEncer, lcNomeFrm1".
252:     *
253:     * Os DOIS parametros sao OPCIONAIS aqui: o harness de teste automatizado
254:     * instancia a classe com CREATEOBJECT("FormSigReLec") sem argumento nenhum,
255:     * e Init que recusa parametro ausente reprovaria sempre.
256:     *
257:     * par_lNotEncer eh LOGICO e o default pretendido eh .F., que eh exatamente
258:     * o valor com que um parametro ausente chega em VFP9 - por isso o PCOUNT()
259:     * aqui eh so documentacao da intencao, nao correcao de default.
260:     *==========================================================================
261:     PROCEDURE Init()
262:         LPARAMETERS par_lNotEncer, par_cNomeForm
263: 
264:         LOCAL loc_lSucesso, loc_oErro
265:         loc_lSucesso = .F.
266: 
267:         TRY
268:             THIS.this_lNotEncer = (PCOUNT() >= 1 AND ;
269:                                    VARTYPE(par_lNotEncer) = "L" AND ;
270:                                    par_lNotEncer)
271: 
272:             IF PCOUNT() >= 2 AND VARTYPE(par_cNomeForm) = "C" AND !EMPTY(par_cNomeForm)
273:                 THIS.this_cNomeFormulario = ALLTRIM(par_cNomeForm)
274:             ELSE
275:                 THIS.this_cNomeFormulario = THIS.Name
276:             ENDIF
277: 
278:             *-- Empresa corrente (_Empr do legado)
279:             IF TYPE("go_4c_Sistema") = "O" AND !ISNULL(go_4c_Sistema)
280:                 THIS.this_cEmpresa = ALLTRIM(go_4c_Sistema.cCodEmpresa)
281:             ENDIF
282: 
283:             *-- O titulo muda com o modo: eh o mesmo texto que o legado grava
284:             *-- no cursor de cabecalho do relatorio.
285:             IF THIS.this_lNotEncer
286:                 THIS.Caption = "Encerramentos n" + CHR(227) + "o Recebidos"
287:             ENDIF
288: 
289:             *-- DODEFAULT() dispara FormBase.Init(), que chama InicializarForm()
290:             loc_lSucesso = DODEFAULT()
291: 
292:         CATCH TO loc_oErro
293:             THIS.this_cMensagemErro = loc_oErro.Message
294:             MsgErro(loc_oErro.Message + CHR(13) + ;
295:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
296:                     "Procedure: " + loc_oErro.Procedure, ;
297:                     "Erro em FormSigReLec.Init")
298:             loc_lSucesso = .F.
299:         ENDTRY
300: 
301:         RETURN loc_lSucesso
302:     ENDPROC
303: 
304:     *==========================================================================
305:     * VALIDARPARAMETROS
306:     *
307:     * Porte do gate de conexao do Init legado:
308:     *     If (.poDataMgr.pnIdconn > 0) ... Else
309:     *         =Messagebox('Impossivel Efetuar Conexao com Servidor...')
310:     *         Return .f.
311:     *
312:     * PUBLIC de proposito (regra #3): o harness chama metodos do form de fora
313:     * da classe, e PEMSTATUS nao distingue escopo.
314:     *
315:     * O BYPASS no topo eh obrigatorio: TesteAutomatico.prg define
316:     * gnConnHandle = 0 deliberadamente (nao tenta conexao real, porque
317:     * SQLSTRINGCONNECT bloqueia pelo timeout TCP quando o servidor esta
318:     * inacessivel) e espera que o form pule as consultas por gb_4c_ModoTeste /
319:     * gb_4c_ValidandoUI, nao por checagem de handle. Sem o bypass, o teste de
320:     * instanciacao falharia SEMPRE com "CREATEOBJECT retornou valor nao-objeto".
321:     *==========================================================================
322:     FUNCTION ValidarParametros()
323:         LOCAL loc_lValido
324:         loc_lValido = .F.
325: 
326:         DO CASE
327:             CASE TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
328:                 loc_lValido = .T.
329: 
330:             CASE TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
331:                 loc_lValido = .T.
332: 
333:             CASE TYPE("gnConnHandle") = "N" AND gnConnHandle > 0
334:                 loc_lValido = .T.
335: 
336:             OTHERWISE
337:                 MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
338:                         "o com Servidor de Banco de Dados...", "CreateObject")
339:         ENDCASE
340: 
341:         RETURN loc_lValido
342:     ENDFUNC
343: 
344:     *==========================================================================
345:     * INICIALIZARFORM
346:     *
347:     * Chamado por FormBase.Init(). DEVE devolver .T./.F.
348:     *
349:     * O gate de conexao fica ANTES do TRY e o RETURN dele tambem, porque RETURN
350:     * dentro de TRY/CATCH eh proibido (regra #1).
351:     *==========================================================================
352:     PROTECTED FUNCTION InicializarForm()
353:         LOCAL loc_lSucesso, loc_oErro
354:         loc_lSucesso = .F.
355: 
356:         IF !THIS.ValidarParametros()
357:             RETURN .F.
358:         ENDIF
359: 
360:         TRY
361:             *-- SET DELETED ON na datasession PRIVADA desta tela.
362:             *--
363:             *-- O config.prg liga DELETED na sessao 1, mas form com
364:             *-- DataSession = 2 nasce com os SETs no DEFAULT do VFP (medido:
365:             *-- DELETED = OFF) e o FormBase.Init so repoe DATE/CENTURY. O legado
366:             *-- rodava com DELETED ON (fConfigGeral), e esta tela DEPENDE disso:
367:             *-- a validacao de saida faz "Delete All For Empty(Dopps) Or
368:             *-- Empty(Numps)" e decide por EOF() logo depois. Medido no VFP9 em
369:             *-- cursor com uma unica linha em branco: com DELETED OFF o registro
370:             *-- apagado continua visivel e EOF() devolve .F.; com DELETED ON,
371:             *-- .T. - ou seja, sem este SET a grade TODA em branco passa pelo
372:             *-- gate como se tivesse operacao informada, o processamento roda em
373:             *-- cima de linha vazia e o usuario recebe "Nenhuma Etiqueta
374:             *-- Selecionada" em vez de "Ao Menos Uma Operacao Deve Ser
375:             *-- Informada". Sem erro, sem log.
376:             *--
377:             *-- Fica no inicio do Init, ANTES de qualquer CREATE CURSOR, para
378:             *-- valer em todo caminho da tela (grade, validacao e
379:             *-- processamento). O BO repete o SET no proprio funil de
380:             *-- processamento de proposito: la ele protege o "Delete All" do
381:             *-- cursor de saida mesmo se o BO for exercitado fora deste form.
382:             SET DELETED ON
383: 
384:             *-- Fundo da tela (Picture do form no SCX legado)
385:             THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
386: 
387:             THIS.this_oBusinessObject = CREATEOBJECT("SigReLecBO")
388: 
389:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
390:                 *-- Propaga o modo e a empresa para o BO
391:                 THIS.this_oBusinessObject.this_lNotEncer = THIS.this_lNotEncer
392: 
393:                 IF !EMPTY(THIS.this_cEmpresa)
394:                     THIS.this_oBusinessObject.this_cEmpresa = THIS.this_cEmpresa
395:                 ENDIF
396: 
397:                 *-- Titulo do relatorio segue o modo, igual ao Insert Into
398:                 *-- Cabecalho do legado
399:                 THIS.this_oBusinessObject.this_cTituloRelatorio = ;
400:                     IIF(THIS.this_lNotEncer, ;
401:                         THIS.this_oBusinessObject.this_cTituloNaoRecebidos, ;
402:                         THIS.this_oBusinessObject.this_cTituloEncerramento)
403: 
404:                 *-- Cursores locais (PROCEDURE Load do legado). Vem ANTES dos
405:                 *-- containers porque a grade da Fase 4 se liga a eles, e
406:                 *-- ControlSource apontando para cursor inexistente derruba o
407:                 *-- Init inteiro (regra #41).
408:                 THIS.CriarCursoresLocais()
409: 
410:                 *-- Cursores de REFERENCIA do Init legado (crSigCdPam). Vem
411:                 *-- depois dos cursores locais e antes dos controles: a grade
412:                 *-- nao depende deles, mas a validacao das celulas sim, e o
413:                 *-- legado tambem os carrega no Init.
414:                 THIS.CarregarCursoresReferencia()
415: 
416:                 *-- Controles na ORDEM do dump. A ordem de criacao eh que define
417:                 *-- o z-order (o ultimo AddObject desenha por cima), e aqui ela
418:                 *-- importa em DOIS pontos:
419:                 *--   (a) os tres botoes ficam em Top = 3, ou seja DENTRO da
420:                 *--       area da faixa do cabecalho (Top 0..80): criados ANTES
421:                 *--       dela, a faixa os COBRE;
422:                 *--   (b) o painel Aguarde (Top 192..256 / Left 300..530)
423:                 *--       SOBREPOE a grade (Top 147..303 / Left 211..450) e tem
424:                 *--       de desenhar por cima - por isso vem por ULTIMO, que eh
425:                 *--       o mesmo efeito do ZOrderSet = 2 que o dump declara
426:                 *--       nele (a propriedade em si nao existe em runtime).
427:                 *--
428:                 *-- O rotulo + combo de ordenacao entram entre a grade e os
429:                 *-- botoes, que eh a posicao deles no dump. Z-order aqui eh
430:                 *-- indiferente: em Top 307..331 eles nao cruzam nem a faixa
431:                 *-- (0..80), nem a grade (147..303), nem o Aguarde (192..256) -
432:                 *-- a posicao segue o dump por conferibilidade, nao por efeito.
433:                 THIS.ConfigurarCabecalho()
434:                 THIS.ConfigurarGrade()
435:                 THIS.ConfigurarCamposFiltro()
436:                 THIS.ConfigurarBotoesAcao()
437:                 THIS.ConfigurarAguarde()
438: 
439:                 *-- Legado: lblSombra.Caption = lblTitulo.Caption = Caption
440:                 THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
441:                 THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption
442: 
443:                 THIS.TornarControlesVisiveis()
444: 
445:                 *-- Funil de carga/repintura da grade. DEPOIS do
446:                 *-- TornarControlesVisiveis: Refresh em controle ainda invisivel
447:                 *-- nao pinta.
448:                 THIS.CarregarDados()
449: 
450:                 loc_lSucesso = .T.
451:             ELSE
452:                 THIS.this_cMensagemErro = "Falha ao criar SigReLecBO."
453:                 MsgErro("Falha ao criar SigReLecBO.", "Erro em InicializarForm")
454:             ENDIF
455: 
456:         CATCH TO loc_oErro
457:             THIS.this_cMensagemErro = loc_oErro.Message
458:             MsgErro(loc_oErro.Message + CHR(13) + ;
459:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
460:                     "Procedure: " + loc_oErro.Procedure, ;
461:                     "Erro em InicializarForm")
462:             loc_lSucesso = .F.
463:         ENDTRY
464: 
465:         RETURN loc_lSucesso
466:     ENDFUNC
467: 
468:     *==========================================================================
469:     * CONFIGURARCABECALHO
470:     *
471:     * Legado: SIGRELEC.cntSombra (Top 0 / Left 0 / 800x80 / BackColor
472:     * 100,100,100 / BorderWidth 0) com lblSombra (preto, Top 18) e lblTitulo
473:     * (branco, Top 17) sobrepostos para dar o efeito de sombra.
474:     *
475:     * lblSombra eh criado ANTES de lblTitulo, como no dump: o ultimo AddObject
476:     * fica por cima, e quem tem de ficar por cima eh o texto branco.
477:     *
478:     * Os dois Labels levam AutoSize = .F. com Width/Height EXPLICITOS: AutoSize
479:     * eh no-op em Label criado por AddObject e, com WordWrap = .T., DESCARTA a
480:     * Height e corta a segunda linha (regra #23). Os numeros abaixo ja sao o
481:     * auto-size que o Form Designer calculou, entao fixa-los eh reproducao
482:     * fiel.
483:     *==========================================================================
484:     PROTECTED PROCEDURE ConfigurarCabecalho()
485:         THIS.AddObject("cnt_4c_Sombra", "Container")
486: 
487:         WITH THIS.cnt_4c_Sombra
488:             .Top           = 0
489:             .Left          = 0
490:             .Width         = THIS.Width
491:             .Height        = 80
492:             .BorderWidth   = 0
493:             .SpecialEffect = 0
494:             .BackStyle     = 1
495:             .BackColor     = RGB(100, 100, 100)
496:             .Visible       = .T.
497: 
498:             *-- lblSombra: texto PRETO, 1px abaixo do titulo
499:             .AddObject("lbl_4c_LblSombra", "Label")
500:             WITH .lbl_4c_LblSombra
501:                 .Top           = 18
502:                 .Left          = 10
503:                 .Width         = THIS.Width
504:                 .Height        = 40
505:                 .AutoSize      = .F.
506:                 .WordWrap      = .T.
507:                 .Alignment     = 0
508:                 .BackStyle     = 0
509:                 .FontName      = "Tahoma"
510:                 .FontSize      = 18
511:                 .FontBold      = .T.
512:                 .FontUnderline = .F.
513:                 .ForeColor     = RGB(0, 0, 0)
514:                 .Caption       = ""
515:                 .Visible       = .T.
516:             ENDWITH
517: 
518:             *-- lblTitulo: texto BRANCO sobre o cinza do container. Branco eh
519:             *-- correto aqui porque o container eh OPACO e escuro
520:             *-- (BackStyle = 1 + RGB(100,100,100)) - ver regra #12.
521:             .AddObject("lbl_4c_LblTitulo", "Label")
522:             WITH .lbl_4c_LblTitulo
523:                 .Top         = 17
524:                 .Left        = 10

*-- Linhas 555 a 599:
555:     * derruba o Init (regra #33). O equivalente em runtime seria o METODO
556:     * ZOrder(), que o legado nao chama - e a ordem desejada ja vem de este
557:     * container ser o ULTIMO AddObject desta fase.
558:     *==========================================================================
559:     PROTECTED PROCEDURE ConfigurarAguarde()
560:         THIS.AddObject("cnt_4c_Aguarde", "Container")
561: 
562:         WITH THIS.cnt_4c_Aguarde
563:             .Top           = 192
564:             .Left          = 300
565:             .Width         = 230
566:             .Height        = 64
567:             .SpecialEffect = 0
568:             .BackStyle     = 1
569:             .BackColor     = RGB(255, 255, 255)
570:             .Visible       = .F.
571: 
572:             *-- "Aguarde..." em vermelho
573:             .AddObject("lbl_4c_Label1", "Label")
574:             WITH .lbl_4c_Label1
575:                 .Top       = 8
576:                 .Left      = 76
577:                 .Width     = 70
578:                 .Height    = 18
579:                 .AutoSize  = .F.
580:                 .Alignment = 0
581:                 .BackStyle = 0
582:                 .FontName  = "Tahoma"
583:                 .FontSize  = 10
584:                 .FontBold  = .T.
585:                 .ForeColor = RGB(255, 0, 0)
586:                 .Caption   = "Aguarde..."
587:                 .Visible   = .T.
588:             ENDWITH
589: 
590:             *-- "Processando Dados..." em cinza
591:             .AddObject("lbl_4c_Label2", "Label")
592:             WITH .lbl_4c_Label2
593:                 .Top       = 34
594:                 .Left      = 43
595:                 .Width     = 133
596:                 .Height    = 16
597:                 .AutoSize  = .F.
598:                 .Alignment = 0
599:                 .BackStyle = 0

*-- Linhas 647 a 690:
647:     * ControlSource sao reatribuidos (Column.Width e Header1.Caption) mora no
648:     * Vincular, e so la - assim a reaplicacao nunca diverge do bloco inicial.
649:     *==========================================================================
650:     PROTECTED PROCEDURE ConfigurarGrade()
651:         THIS.AddObject("grd_4c_Dados", "Grid")
652: 
653:         WITH THIS.grd_4c_Dados
654:             .Top                = 147
655:             .Left               = 211
656:             .Width              = 239
657:             .Height             = 156
658:             .ColumnCount        = 2
659:             .FontName           = "Tahoma"
660:             .FontSize           = 8
661:             .RowHeight          = 17
662:             .Panel              = 1
663:             .TabIndex           = 1
664:             .AllowHeaderSizing  = .F.
665:             .AllowRowSizing     = .F.
666:             .DeleteMark         = .F.
667:             .RecordMark         = .F.
668:             .ScrollBars         = 2
669:             .GridLineColor      = RGB(238, 238, 238)
670:             .HighlightBackColor = RGB(90, 90, 90)
671:             .ReadOnly           = .F.
672:             .Visible            = .T.
673:         ENDWITH
674: 
675:         *-- Column1 = "Operacao" (Dopps C(20)).
676:         *
677:         *-- Format/ReadOnly/Movable/Resizable sao da COLUMN; Caption e
678:         *-- Alignment do titulo sao do HEADER1; fonte, borda, margem e cores da
679:         *-- celula sao do TEXT1. Escrever qualquer um no objeto errado ou estoura
680:         *-- no Init (Header nao tem BorderStyle/Margin/Format) ou formata o
681:         *-- cabecalho em silencio achando que formatou a celula.
682:         *
683:         *-- Column.ReadOnly vem DEPOIS do Grid.ReadOnly do bloco acima, senao o
684:         *-- do grid propaga para as colunas e sobrescreve.
685:         *
686:         *-- Format = "!" (maiuscula) eh declarado pelo SCX na Column1 e aqui eh
687:         *-- aplicado NOS DOIS: a Column sozinha nao reconfigura o Text1 que o
688:         *-- ColumnCount ja instanciou, entao no legado (onde o Format eh de
689:         *-- tempo de desenho) ele chega a celula e aqui nao chegaria.
690:         WITH THIS.grd_4c_Dados.Column1

*-- Linhas 756 a 806:
756:     * dele por uma sem Dopps/Numps. O BO migrado NAO faz isso de proposito - ele
757:     * consulta em cursor proprio (this_cCursorEtiquetas), e por isso o alias da
758:     * grade nunca muda de forma - mas o guard fica: apontar ControlSource para
759:     * campo inexistente estouraria dentro do TRY do InicializarForm e a tela nao
760:     * abriria (CLAUDE.md #41), e esse eh o tipo de defeito que so aparece quando
761:     * alguem reintroduz o reuso do alias.
762:     *
763:     * O campo eh testado com TYPE(), nunca com PEMSTATUS: PEMSTATUS exige
764:     * OBJETO no 1o argumento e com alias de cursor dispara erro 11.
765:     *==========================================================================
766:     PROCEDURE VincularGrade()
767:         LOCAL loc_cCursor, loc_lSucesso
768: 
769:         loc_lSucesso = .F.
770:         loc_cCursor  = ""
771: 
772:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
773:             loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
774:         ENDIF
775: 
776:         DO CASE
777:             CASE !PEMSTATUS(THIS, "grd_4c_Dados", 5)
778:                 loc_lSucesso = .F.
779: 
780:             CASE VARTYPE(THIS.grd_4c_Dados) != "O"
781:                 loc_lSucesso = .F.
782: 
783:             CASE EMPTY(loc_cCursor)
784:                 loc_lSucesso = .F.
785: 
786:             CASE !USED(loc_cCursor)
787:                 loc_lSucesso = .F.
788: 
789:             CASE TYPE(loc_cCursor + ".Dopps") = "U"
790:                 loc_lSucesso = .F.
791: 
792:             CASE TYPE(loc_cCursor + ".Numps") = "U"
793:                 loc_lSucesso = .F.
794: 
795:             OTHERWISE
796:                 THIS.grd_4c_Dados.RecordSource = loc_cCursor
797: 
798:                 THIS.grd_4c_Dados.Column1.ControlSource = loc_cCursor + ".Dopps"
799:                 THIS.grd_4c_Dados.Column2.ControlSource = loc_cCursor + ".Numps"
800: 
801:                 *-- Larguras EXATAS do SCX, DEPOIS do RecordSource/ControlSource
802:                 THIS.grd_4c_Dados.Column1.Width = 142
803:                 THIS.grd_4c_Dados.Column2.Width = 65
804: 
805:                 *-- Captions do dump, DEPOIS do RecordSource (senao voltam a
806:                 *-- "Header1")

*-- Linhas 840 a 1104:
840:     * nunca so no ponto que desabilitou. A repintura fica com RepintarGrade,
841:     * para o funil de recarga e o de validacao de celula usarem o mesmo codigo.
842:     *==========================================================================
843:     PROCEDURE AjustarGradePorModo()
844:         LOCAL loc_lSucesso
845:         loc_lSucesso = .F.
846: 
847:         IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
848:             IF VARTYPE(THIS.grd_4c_Dados) = "O"
849:                 THIS.grd_4c_Dados.Enabled = !THIS.this_lNotEncer
850:                 loc_lSucesso = .T.
851:             ENDIF
852:         ENDIF
853: 
854:         RETURN loc_lSucesso
855:     ENDPROC
856: 
857:     *==========================================================================
858:     * CARREGARDADOS
859:     *
860:     * FUNIL unico de carga/repintura da grade.
861:     *
862:     * A carga desta tela nao vem de SQL: as linhas sao DIGITADAS pelo usuario
863:     * sobre o cursor local que o Load legado cria (TmpEnc + Append Blank). O que
864:     * este metodo faz eh garantir que o cursor exista, que a grade esteja
865:     * vinculada a ele, que o modo esteja aplicado e que ela esteja REPINTADA -
866:     * exatamente o "Go Top" + "ThisForm.GradeEncerra.Refresh" que o legado
867:     * repete em todo caminho que mexe no cursor (os dois Valid das colunas e o
868:     * "imprime").
869:     *
870:     * Existe como metodo unico porque popular ou apagar linha de cursor NAO
871:     * repinta a grade sozinho: sem isto a grade fica visualmente vazia com o
872:     * cursor cheio, e o sintoma ("a tela nao traz os dados") manda o diagnostico
873:     * para o SQL.
874:     *
875:     * Recria o cursor quando o alias nao existe mais. Hoje nenhum caminho desta
876:     * tela fecha o alias da grade - o BO consulta em cursor proprio, ao contrario
877:     * do legado, que reusava o 'TmpEnc' como destino do Select remoto no modo
878:     * NotEncer (ver VincularGrade) - mas o funil tem de ser auto-suficiente:
879:     * chamado com o alias ausente, repintar sem recriar deixaria a grade ligada a
880:     * um RecordSource morto.
881:     *
882:     * Chamado por InicializarForm DEPOIS do TornarControlesVisiveis: Refresh em
883:     * controle ainda invisivel nao pinta.
884:     *==========================================================================
885:     PROCEDURE CarregarDados()
886:         LOCAL loc_lSucesso, loc_cCursor
887: 
888:         loc_lSucesso = .F.
889:         loc_cCursor  = ""
890: 
891:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
892:             loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
893:         ENDIF
894: 
895:         IF !EMPTY(loc_cCursor)
896:             IF !USED(loc_cCursor)
897:                 THIS.CriarCursoresLocais()
898:             ENDIF
899: 
900:             IF USED(loc_cCursor)
901:                 THIS.VincularGrade()
902: 
903:                 SELECT (loc_cCursor)
904:                 GO TOP
905: 
906:                 THIS.AjustarGradePorModo()
907:                 THIS.RepintarGrade()
908: 
909:                 loc_lSucesso = .T.
910:             ENDIF
911:         ENDIF
912: 
913:         RETURN loc_lSucesso
914:     ENDPROC
915: 
916:     *==========================================================================
917:     * REPINTARGRADE
918:     *
919:     * "ThisForm.GradeEncerra.Refresh" do legado, e SO isso.
920:     *
921:     * Nao mexe no ponteiro do cursor de proposito: sera chamado tambem de dentro
922:     * da validacao das celulas, onde um GO TOP tiraria o usuario da linha que ele
923:     * esta digitando (e faria o valor recem-digitado ser gravado na linha
924:     * errada). Quem reposiciona eh o funil de recarga (CarregarDados), que faz
925:     * GO TOP e DEPOIS chama este metodo.
926:     *==========================================================================
927:     PROCEDURE RepintarGrade()
928:         LOCAL loc_lSucesso
929:         loc_lSucesso = .F.
930: 
931:         IF PEMSTATUS(THIS, "grd_4c_Dados", 5)
932:             IF VARTYPE(THIS.grd_4c_Dados) = "O"
933:                 THIS.grd_4c_Dados.Refresh()
934:                 loc_lSucesso = .T.
935:             ENDIF
936:         ENDIF
937: 
938:         RETURN loc_lSucesso
939:     ENDPROC
940: 
941:     *==========================================================================
942:     * CARREGARCURSORESREFERENCIA
943:     *
944:     * Porte da parte do Init legado que NAO cria controle nem cursor local:
945:     *
946:     *     ThisForm.poDataMgr.CursorQuery('SigCdPam', 'crSigCdPam', .f., .f.,
947:     *         'GruReservs, ConReservs, MascNums, TransfEncs')
948:     *
949:     *     ThisForm.poDataMgr.CursorQuery('SigCdOpd', 'crSigCdOpd', .f., .f.,
950:     *         'Dopps, NDopps, Etiqs')
951:     *     Select crSigCdOpd
952:     *     Index On Dopps  Tag Dopps
953:     *     Index On NDopps Tag NDopps
954:     *
955:     * SO O PRIMEIRO EH CARREGADO AQUI, e isso eh uma decisao de arquitetura, nao
956:     * um esquecimento: o crSigCdOpd do legado eh o CATALOGO INTEIRO de operacoes
957:     * trazido para memoria so para servir de alvo aos dois SEEK (por Dopps e por
958:     * NDopps) do Valid da coluna Operacao. Na nova arquitetura cada SEEK vira uma
959:     * consulta por valor no BO (CarregarOperacao), que resolve a mesma pergunta
960:     * sem arrastar a tabela toda para o cliente - os dois "Index On" do legado
961:     * existem exatamente para esses SEEK e deixam de ter funcao. O universo do
962:     * browse (TmpOpp) continua sendo montado, sob demanda, pelo
963:     * CarregarListaBuscaOperacao.
964:     *
965:     * SigCdPam eh diferente: eh UMA linha de parametros do sistema, lida de uma
966:     * vez e consultada em memoria pelo processamento (GruReservs/ConReservs
967:     * sobrescrevem grupo e conta, TransfEncs eh a operacao substituta). Carregar
968:     * no Init eh o que o legado faz e continua sendo o certo.
969:     *
970:     * Falha de carga NAO impede a tela de abrir - o legado tambem segue em
971:     * frente, e o BO ja guarda a mensagem para o ponto de uso. O modo de teste
972:     * eh pulado porque ali nao ha gnConnHandle: ver CarregarListaOperacoes.
973:     *==========================================================================
974:     PROCEDURE CarregarCursoresReferencia()
975:         LOCAL loc_lSucesso
976: 
977:         loc_lSucesso = .F.
978: 
979:         IF VARTYPE(THIS.this_oBusinessObject) != "O"
980:             RETURN .F.
981:         ENDIF
982: 
983:         IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
984:            (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)
985:             RETURN .F.
986:         ENDIF
987: 
988:         loc_lSucesso = THIS.this_oBusinessObject.CarregarParametros()
989: 
990:         RETURN loc_lSucesso
991:     ENDPROC
992: 
993:     *==========================================================================
994:     * CARREGARLISTAOPERACOES
995:     *
996:     * FUNIL unico de carga do universo do browse de operacoes (o TmpOpp do
997:     * legado). Delega ao BO - a consulta eh dele (PILAR 3) - e concentra aqui as
998:     * duas decisoes que sao da TELA:
999:     *
1000:     *   1. sem BO nao ha o que carregar;
1001:     *   2. em modo de teste/validacao de UI nao existe gnConnHandle, e a carga
1002:     *      tem de ser pulada SEM MsgErro modal (que penduraria o processo).
1003:     *
1004:     * Com a decisao dentro do funil, nenhum chamador precisa repetir os testes -
1005:     * e nenhum pode esquecer deles.
1006:     *
1007:     * Devolver .F. nao eh erro: universo de lookup vazio tambem nao eh
1008:     * (CLAUDE.md #50), e falha REAL de SQL ja foi reportada pelo BO.
1009:     *==========================================================================
1010:     PROCEDURE CarregarListaOperacoes(par_cFiltro)
1011:         LOCAL loc_lSucesso, loc_cFiltro
1012: 
1013:         loc_lSucesso = .F.
1014:         loc_cFiltro  = IIF(VARTYPE(par_cFiltro) = "C", par_cFiltro, "")
1015: 
1016:         IF VARTYPE(THIS.this_oBusinessObject) != "O"
1017:             RETURN .F.
1018:         ENDIF
1019: 
1020:         IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
1021:            (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)
1022:             RETURN .F.
1023:         ENDIF
1024: 
1025:         loc_lSucesso = THIS.this_oBusinessObject.CarregarListaBuscaOperacao(loc_cFiltro)
1026: 
1027:         RETURN loc_lSucesso
1028:     ENDPROC
1029: 
1030:     *==========================================================================
1031:     * INSTALARCELULASGRADE
1032:     *
1033:     * Poe a celula TextBoxOperacaoLec_4c nas duas colunas da grade.
1034:     *
1035:     * POR QUE UMA CLASSE DE CELULA, e nao BINDEVENT: a validacao destas colunas
1036:     * mora no Valid de GradeEncerra.Column1.Text1 e Column2.Text1 do legado, e
1037:     * BINDEVENT em "Valid" de TextBox dentro de Column nao dispara de forma
1038:     * confiavel no VFP9 (classes\TextBoxGridLookup.prg). E ela NAO pode ir para
1039:     * o AfterRowColChange da grade: nColIndex ali eh a coluna de DESTINO, entao
1040:     * sair da coluna 1 entrega 2 e o lookup nunca roda (CLAUDE.md #46).
1041:     *
1042:     * Column.AddObject sozinho NAO faz o controle aparecer: a coluna continua
1043:     * desenhando o Text1 dela ate receber CurrentControl, e so com Sparse = .F.
1044:     * o controle vale para TODAS as linhas, nao so a corrente (CLAUDE.md #18).
1045:     * Column.ReadOnly vem DEPOIS, porque o ReadOnly do Grid propaga para as
1046:     * colunas e sobrescreveria.
1047:     *
1048:     * IDEMPOTENTE de proposito: eh chamado pelo VincularGrade, que roda em todo
1049:     * revinculo da grade, e so CRIA o objeto quando ele ainda nao existe.
1050:     *
1051:     * O .Value eh atribuido SO na criacao. Reatribuir na passada de revinculo
1052:     * GRAVA NO CURSOR: a celula eh o CurrentControl da coluna, entao ".Value =
1053:     * 0" / ".Value = ''" apagaria a coluna da LINHA CORRENTE, sem erro e sem
1054:     * aviso. Na criacao a atribuicao eh OBRIGATORIA - eh ela que da o TIPO ao
1055:     * controle, e celula de coluna numerica que nascesse caracter faria a
1056:     * primeira comparacao estourar type mismatch.
1057:     *
1058:     * As propriedades visuais sao as do dump (Tahoma 8 / BorderStyle 0 /
1059:     * Margin 0 / ForeColor 0,0,0 / BackColor 255,255,255) e o Format = "!" da
1060:     * Column1 eh reaplicado NA CELULA: Format na Column nao chega ao controle
1061:     * que o ColumnCount instanciou. MaxLength = 20 vem da largura de
1062:     * SigCdNec.dopps char(20), nunca do Width em pixels (CLAUDE.md #19).
1063:     *==========================================================================
1064:     PROTECTED PROCEDURE InstalarCelulasGrade()
1065:         LOCAL loc_nCol, loc_oCol, loc_lNumerica, loc_lNova
1066: 
1067:         IF !PEMSTATUS(THIS, "grd_4c_Dados", 5)
1068:             RETURN .F.
1069:         ENDIF
1070: 
1071:         IF VARTYPE(THIS.grd_4c_Dados) != "O"
1072:             RETURN .F.
1073:         ENDIF
1074: 
1075:         FOR loc_nCol = 1 TO 2
1076:             loc_oCol      = THIS.grd_4c_Dados.Columns(loc_nCol)
1077:             loc_lNumerica = (loc_nCol = 2)
1078:             loc_lNova     = !PEMSTATUS(loc_oCol, "txt_4c_Celula", 5)
1079: 
1080:             IF loc_lNova
1081:                 loc_oCol.AddObject("txt_4c_Celula", "TextBoxOperacaoLec_4c")
1082:             ENDIF
1083: 
1084:             WITH loc_oCol.txt_4c_Celula
1085:                 .this_cCampo  = IIF(loc_lNumerica, "Numps", "Dopps")
1086:                 .FontName     = "Tahoma"
1087:                 .FontSize     = 8
1088:                 .BorderStyle  = 0
1089:                 .Margin       = 0
1090:                 .ForeColor    = RGB(0, 0, 0)
1091:                 .BackColor    = RGB(255, 255, 255)
1092: 
1093:                 IF loc_lNumerica
1094:                     IF loc_lNova
1095:                         .Value = 0
1096:                     ENDIF
1097:                 ELSE
1098:                     .Format    = "!"
1099:                     .MaxLength = 20
1100: 
1101:                     IF loc_lNova
1102:                         .Value = ""
1103:                     ENDIF
1104:                 ENDIF

*-- Linhas 1134 a 1210:
1134:     * Retorno: .T. libera a saida da celula, .F. mantem o cursor nela - eh o
1135:     * equivalente do "Return 0" do legado.
1136:     *==========================================================================
1137:     PROCEDURE ValidarCelulaGrade(par_oTxt)
1138:         LOCAL loc_lRetorno
1139: 
1140:         loc_lRetorno = .T.
1141: 
1142:         IF VARTYPE(par_oTxt) = "O"
1143:             IF UPPER(ALLTRIM(TratarNulo(par_oTxt.this_cCampo, ""))) == "NUMPS"
1144:                 loc_lRetorno = THIS.ValidarCelulaNumero(par_oTxt)
1145:             ELSE
1146:                 loc_lRetorno = THIS.ValidarCelulaOperacao(par_oTxt)
1147:             ENDIF
1148:         ENDIF
1149: 
1150:         RETURN loc_lRetorno
1151:     ENDPROC
1152: 
1153:     *==========================================================================
1154:     * VALIDARCELULAOPERACAO - transcricao do GradeEncerra.Column1.Text1.Valid
1155:     *
1156:     * Legado, linha a linha:
1157:     *   If Not Empty(This.Value)
1158:     *       _Oper = Left(Alltrim(This.Value), 2)
1159:     *       Select crSigCdOpd
1160:     *       If IsDigit(..) And IsDigit(..) And Len(Alltrim(This.Value)) = 12
1161:     *           Set Order to NDopps / _Chave = _Oper / _Numes = Val(Right(..,10))
1162:     *       Else
1163:     *           Set Order to Dopps  / _Chave = This.Value / _Numes = 0
1164:     *       EndIf
1165:     *
1166:     *       If Not Seek(_Chave) Or !InList(crSigCdOpd.Etiqs,1,4)
1167:     *           If (_Numes = 0)
1168:     *               Select * From crSigCdOpd Where Etiqs In (1,4) Into Cursor TmpOpp
1169:     *               Select TmpOpp / Index On Dopps Tag Dopps
1170:     *               loBrowse = CreateObject('fwBuscaSel','TmpOpp','Dopps',
1171:     *                                       This.Value,'Cadastro de Operacoes')
1172:     *               loBrowse.AddColuna('Dopps','','Operacao',.t.,'Dopps')
1173:     *               loBrowse.Show
1174:     *               This.Value = TmpOpp.Dopps / _Chave = TmpOpp.Dopps
1175:     *           Else
1176:     *               =Messagebox('Operacao Invalida!!!', 32, '') / Return 0
1177:     *           EndIf
1178:     *       EndIf
1179:     *
1180:     *       If (_Numes <> 0)
1181:     *           Replace Dopps With crSigCdOpd.Dopps, Numps With _Numes In TmpEnc
1182:     *           (procura duplicata pelo TAG TmpEnc ignorando o proprio RECNO)
1183:     *           If duplicada -> 'Operacao Ja Digitada!!!' / limpa a linha / Return 0
1184:     *           Go lnRecno / ThisForm.GradeEncerra.Refresh
1185:     *           pEdn = _Empr + crSigCdOpd.Dopps + Str(_Numes, 10)
1186:     *           CursorQuery('SigCdNec','crSigCdNec','EmpDNps',pEdn,'Dopps')
1187:     *           If Eof() -> 'Operacao Nao Cadastrada!!!' / Return 0
1188:     *           Skip / If Eof() Append Blank / KeyBoard '{DnArrow}' / Return .t.
1189:     *       EndIf
1190:     *   Else
1191:     *       KeyBoard '{Ctrl+Tab}'
1192:     *   EndIf
1193:     *
1194:     * A interpretacao do valor digitado (as duas primeiras posicoes decidindo
1195:     * entre busca por NDopps e por Dopps) e o SEEK nas duas ordens moram no BO
1196:     * (InterpretarValorDigitado / CarregarOperacao); aqui fica o FLUXO, que eh o
1197:     * que pertence a tela.
1198:     *
1199:     * TRES CONDICOES QUE CERCAM A VALIDACAO E SAO ELAS MESMAS REGRA (CLAUDE.md #21b):
1200:     *
1201:     *   1. "Or !InList(crSigCdOpd.Etiqs,1,4)" eh o SEGUNDO termo do MESMO IF do
1202:     *      SEEK: operacao que existe mas nao emite etiqueta cai no mesmo desvio
1203:     *      de operacao inexistente. Por isso os dois testes ficam juntos aqui, e
1204:     *      nao em pontos diferentes do fluxo.
1205:     *
1206:     *   2. "If (_Numes = 0)" DECIDE QUEM ATENDE O DESVIO: sem numero embutido no
1207:     *      que foi digitado o legado abre o BROWSE (o usuario estava procurando);
1208:     *      com numero embutido ele RECUSA com 'Operacao Invalida!!!' e nao abre
1209:     *      nada - o codigo de 12 posicoes eh leitura de coletor, nao busca. Abrir
1210:     *      o picker nos dois casos pararia a bipagem com um dialogo modal.

*-- Linhas 1224 a 1267:
1224:     * CONTROLE e o cursor so recebe DEPOIS (CLAUDE.md #46) - sem devolver, o
1225:     * texto digitado sobrescreveria o codigo resolvido.
1226:     *==========================================================================
1227:     PROCEDURE ValidarCelulaOperacao(par_oTxt)
1228:         LOCAL loc_lRetorno, loc_cValor, loc_cCursor, loc_cDopps
1229:         LOCAL loc_nNumes, loc_nRecno, loc_lAchou, loc_lValida, loc_cMensagem
1230: 
1231:         loc_lRetorno = .T.
1232:         loc_cValor   = ALLTRIM(TratarNulo(par_oTxt.Value, ""))
1233:         loc_cCursor  = ""
1234: 
1235:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1236:             loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
1237:         ENDIF
1238: 
1239:         *-- Else do legado: celula vazia nao valida nada, so devolve o foco para
1240:         *-- fora da grade. KEYBOARD ENFILEIRA a tecla - ela so eh processada
1241:         *-- DEPOIS que este Valid retorna, que eh exatamente o que o legado faz.
1242:         IF EMPTY(loc_cValor)
1243:             KEYBOARD "{CTRL+TAB}"
1244:             RETURN .T.
1245:         ENDIF
1246: 
1247:         IF VARTYPE(THIS.this_oBusinessObject) != "O"
1248:             RETURN .T.
1249:         ENDIF
1250: 
1251:         IF EMPTY(loc_cCursor) OR !USED(loc_cCursor)
1252:             RETURN .T.
1253:         ENDIF
1254: 
1255:         *-- "Select crSigCdOpd" + "Set Order to .." + "Seek(_Chave)"
1256:         loc_lAchou = THIS.this_oBusinessObject.CarregarOperacao(loc_cValor)
1257: 
1258:         *-- _Numes do legado, lido logo apos a interpretacao (ver cabecalho)
1259:         loc_nNumes = THIS.this_oBusinessObject.this_nNumeroDigitado
1260: 
1261:         *-- "!InList(crSigCdOpd.Etiqs,1,4)" - segundo termo do mesmo IF. So faz
1262:         *-- sentido perguntar DEPOIS de achar: com o SEEK falhando, Etiqs nao foi
1263:         *-- carregado e a pergunta apenas sobrescreveria a mensagem do primeiro
1264:         *-- termo. O IF fica ANINHADO em vez de "!loc_lAchou OR !Valida()" porque
1265:         *-- VFP9 nao garante short-circuit em OR - escrito num OR so, a chamada
1266:         *-- poderia rodar mesmo com loc_lAchou ja .F.
1267:         loc_lValida = .F.

*-- Linhas 1309 a 1625:
1309:                 loc_cMensagem = "Opera" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lida!!!"
1310:             ENDIF
1311: 
1312:             MsgAviso(loc_cMensagem, "Aten" + CHR(231) + CHR(227) + "o")
1313:             RETURN .F.
1314:         ENDIF
1315: 
1316:         *-- "This.Value = crSigCdOpd.Dopps"
1317:         loc_cDopps = RTRIM(TratarNulo(THIS.this_oBusinessObject.this_cDoppsOperacao, ""))
1318: 
1319:         IF EMPTY(loc_cDopps)
1320:             RETURN .F.
1321:         ENDIF
1322: 
1323:         par_oTxt.Value = loc_cDopps
1324: 
1325:         *-- "If (_Numes <> 0)" (condicao 3 do cabecalho)
1326:         IF loc_nNumes = 0
1327:             RETURN .T.
1328:         ENDIF
1329: 
1330:         SELECT (loc_cCursor)
1331:         loc_nRecno = RECNO()
1332: 
1333:         *-- "Replace Dopps With crSigCdOpd.Dopps, Numps With _Numes In TmpEnc"
1334:         THIS.this_oBusinessObject.GravarOperacaoNaGrade(loc_cDopps, loc_nNumes, loc_nRecno)
1335: 
1336:         *-- "Operacao Ja Digitada!!!" (duplicata ignorando o proprio RECNO)
1337:         IF THIS.this_oBusinessObject.OperacaoJaDigitada(loc_cDopps, loc_nNumes, loc_nRecno)
1338:             MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
1339:                      "Aten" + CHR(231) + CHR(227) + "o")
1340: 
1341:             *-- "Replace Dopps With ' ', Numps With 0 In TmpEnc" - aqui limpar a
1342:             *-- celula EH o legado (duplicata), diferente do caso de lookup sem
1343:             *-- escolha logo acima, em que apagar seria defeito.
1344:             THIS.this_oBusinessObject.LimparOperacaoDaGrade(loc_nRecno)
1345:             par_oTxt.Value = ""
1346:             THIS.RepintarGrade()
1347:             RETURN .F.
1348:         ENDIF
1349: 
1350:         *-- "Go lnRecno / ThisForm.GradeEncerra.Refresh"
1351:         THIS.RepintarGrade()
1352: 
1353:         *-- "pEdn = _Empr + crSigCdOpd.Dopps + Str(_Numes, 10)" +
1354:         *-- CursorQuery('SigCdNec', ...) + "If Eof()"
1355:         IF !THIS.this_oBusinessObject.CarregarNecessidade(loc_cDopps, loc_nNumes)
1356:             MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
1357:                      "Aten" + CHR(231) + CHR(227) + "o")
1358:             RETURN .F.
1359:         ENDIF
1360: 
1361:         *-- "Skip / If Eof() Append Blank / KeyBoard '{DnArrow}' / Return .t."
1362:         THIS.GarantirLinhaEmBranco(loc_nRecno)
1363: 
1364:         RETURN loc_lRetorno
1365:     ENDPROC
1366: 
1367:     *==========================================================================
1368:     * VALIDARCELULANUMERO - transcricao do GradeEncerra.Column2.Text1.Valid
1369:     *
1370:     * Legado, linha a linha:
1371:     *   If Not Empty(This.Value)
1372:     *       pEdn = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10)
1373:     *       CursorQuery('SigCdNec','crSigCdNec','EmpDNps',pEdn,'Dopps')
1374:     *       Select crSigCdNec
1375:     *       If Eof('crSigCdNec') -> 'Operacao Nao Cadastrada!!!' / Return 0
1376:     *       (procura duplicata pelo TAG TmpEnc ignorando o proprio RECNO)
1377:     *       If duplicada -> 'Operacao Ja Digitada!!!' / limpa a linha / Return 0
1378:     *       If (Lastkey() = 13)
1379:     *           Skip / If Eof() Append Blank / Keyboard '{DnArrow}' / Return 1
1380:     *       EndIf
1381:     *   EndIf
1382:     *
1383:     * A ORDEM das duas validacoes eh regra: existencia em SigCdNec PRIMEIRO,
1384:     * duplicata depois. So a duplicata limpa a linha - a primeira deixa o que foi
1385:     * digitado na tela para o usuario corrigir.
1386:     *
1387:     * POR QUE A GRAVACAO VEM ANTES DAS VALIDACOES: o legado le TmpEnc.Numps, ou
1388:     * seja a coluna JA gravada no cursor. Dentro do Valid, porem, o valor digitado
1389:     * esta no CONTROLE e o cursor so recebe DEPOIS (CLAUDE.md #46) - ler o cursor
1390:     * aqui validaria o numero ANTERIOR. Gravar explicitamente na linha antes de
1391:     * validar eh o que torna as duas leituras equivalentes, e eh tambem o que o
1392:     * legado faz na coluna irma (o Replace do Column1.Valid).
1393:     *
1394:     * O Dopps vem da LINHA (o "TmpEnc.Dopps" do legado), nao da ultima operacao
1395:     * resolvida pela coluna ao lado: editando o numero de uma linha ANTIGA, o
1396:     * estado da ultima operacao apontaria para outra linha e a validacao correria
1397:     * sobre a ordem de producao errada.
1398:     *
1399:     * Sem "KeyBoard '{Ctrl+Tab}'" no Else: o legado so tem esse desvio na coluna
1400:     * da operacao; celula de numero vazia aqui simplesmente nao valida.
1401:     *==========================================================================
1402:     PROCEDURE ValidarCelulaNumero(par_oTxt)
1403:         LOCAL loc_lRetorno, loc_nNumero, loc_cCursor, loc_cDopps, loc_nRecno
1404: 
1405:         loc_lRetorno = .T.
1406:         loc_cCursor  = ""
1407: 
1408:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1409:             loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
1410:         ENDIF
1411: 
1412:         *-- A celula eh numerica (.Value = 0 no InstalarCelulasGrade), mas o
1413:         *-- VARTYPE eh conferido assim mesmo: celula de grade pode chegar como
1414:         *-- caracter conforme o momento do bind, e VAL de numerico estoura.
1415:         IF VARTYPE(par_oTxt.Value) = "N"
1416:             loc_nNumero = par_oTxt.Value
1417:         ELSE
1418:             loc_nNumero = VAL(ALLTRIM(TratarNulo(par_oTxt.Value, "")))
1419:         ENDIF
1420: 
1421:         *-- "If Not Empty(This.Value)"
1422:         IF loc_nNumero = 0
1423:             RETURN .T.
1424:         ENDIF
1425: 
1426:         IF VARTYPE(THIS.this_oBusinessObject) != "O"
1427:             RETURN .T.
1428:         ENDIF
1429: 
1430:         IF EMPTY(loc_cCursor) OR !USED(loc_cCursor)
1431:             RETURN .T.
1432:         ENDIF
1433: 
1434:         SELECT (loc_cCursor)
1435:         loc_nRecno = RECNO()
1436:         loc_cDopps = RTRIM(TratarNulo(Dopps, ""))
1437: 
1438:         *-- Sem a operacao na linha nao ha o que validar: o usuario tem de
1439:         *-- preencher a coluna ao lado primeiro, que eh quem resolve o codigo.
1440:         IF EMPTY(loc_cDopps)
1441:             RETURN .T.
1442:         ENDIF
1443: 
1444:         *-- Grava o numero digitado na linha ANTES de validar (ver cabecalho)
1445:         THIS.this_oBusinessObject.GravarOperacaoNaGrade(loc_cDopps, loc_nNumero, loc_nRecno)
1446: 
1447:         *-- "pEdn = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10)" +
1448:         *-- CursorQuery('SigCdNec', ...) + "If Eof()"
1449:         IF !THIS.this_oBusinessObject.CarregarNecessidade(loc_cDopps, loc_nNumero)
1450:             MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
1451:                      "Aten" + CHR(231) + CHR(227) + "o")
1452:             RETURN .F.
1453:         ENDIF
1454: 
1455:         *-- "Operacao Ja Digitada!!!"
1456:         IF THIS.this_oBusinessObject.OperacaoJaDigitada(loc_cDopps, loc_nNumero, loc_nRecno)
1457:             MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
1458:                      "Aten" + CHR(231) + CHR(227) + "o")
1459: 
1460:             *-- "Replace Dopps With ' ', Numps With 0 In TmpEnc" - limpa as DUAS
1461:             *-- colunas da linha, igual ao legado
1462:             THIS.this_oBusinessObject.LimparOperacaoDaGrade(loc_nRecno)
1463:             par_oTxt.Value = 0
1464:             THIS.RepintarGrade()
1465:             RETURN .F.
1466:         ENDIF
1467: 
1468:         THIS.RepintarGrade()
1469: 
1470:         *-- "If (Lastkey() = 13)" - so o ENTER avanca de linha; TAB sai da celula
1471:         *-- sem criar linha nova. A condicao eh do legado e eh ela que distingue
1472:         *-- "terminei esta operacao" de "vou corrigir a coluna ao lado".
1473:         IF LASTKEY() = 13
1474:             THIS.GarantirLinhaEmBranco(loc_nRecno)
1475:         ENDIF
1476: 
1477:         RETURN loc_lRetorno
1478:     ENDPROC
1479: 
1480:     *==========================================================================
1481:     * ABRIRLOOKUPOPERACAO - WRAPPER do browse de selecao, com a guarda de
1482:     * reentrancia.
1483:     *
1484:     * O picker eh MODAL: ele tira o foco da celula, o que pode redisparar o
1485:     * proprio evento que o abriu e empilhar um segundo dialogo. A guarda
1486:     * (this_lEmLookup) fica NESTE wrapper e o corpo vai em
1487:     * AbrirLookupOperacaoExec porque o corpo tem saidas antecipadas - marcar e
1488:     * limpar a flag dentro dele deixaria a flag TRAVADA ligada no primeiro
1489:     * RETURN, e o lookup morreria pelo resto da vida do form (CLAUDE.md #37/#47).
1490:     *
1491:     * O RETURN de reentrancia fica ANTES do TRY (CLAUDE.md #1: nunca RETURN
1492:     * dentro de TRY/CATCH), e o TRY existe para que uma excecao no dialogo nao
1493:     * deixe a flag ligada.
1494:     *
1495:     * PUBLIC: eh chamado tambem de FORA da classe, pelo KeyPress (F4) e pelo
1496:     * DblClick da celula - as DUAS entradas de conveniencia passam por aqui, de
1497:     * modo que nenhuma delas escapa da guarda.
1498:     *
1499:     * Devolve .T. somente quando o usuario escolheu uma operacao - eh o que o
1500:     * chamador usa para decidir entre seguir ou ficar na celula.
1501:     *==========================================================================
1502:     PROCEDURE AbrirLookupOperacao(par_oTxt)
1503:         LOCAL loc_lResultado, loc_oErro
1504: 
1505:         loc_lResultado = .F.
1506: 
1507:         IF THIS.this_lEmLookup
1508:             RETURN .F.
1509:         ENDIF
1510: 
1511:         IF VARTYPE(par_oTxt) != "O"
1512:             RETURN .F.
1513:         ENDIF
1514: 
1515:         IF VARTYPE(THIS.this_oBusinessObject) != "O"
1516:             RETURN .F.
1517:         ENDIF
1518: 
1519:         THIS.this_lEmLookup = .T.
1520: 
1521:         TRY
1522:             loc_lResultado = THIS.AbrirLookupOperacaoExec(par_oTxt)
1523:         CATCH TO loc_oErro
1524:             loc_lResultado = .F.
1525:             THIS.this_cMensagemErro = loc_oErro.Message
1526:             MsgErro(loc_oErro.Message + CHR(13) + ;
1527:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1528:                     "Procedure: " + loc_oErro.Procedure, ;
1529:                     "Erro em AbrirLookupOperacao")
1530:         ENDTRY
1531: 
1532:         THIS.this_lEmLookup = .F.
1533: 
1534:         RETURN loc_lResultado
1535:     ENDPROC
1536: 
1537:     *==========================================================================
1538:     * ABRIRLOOKUPOPERACAOEXEC - corpo do browse de selecao de operacao.
1539:     *
1540:     * Legado:
1541:     *   Select * From crSigCdOpd Where Etiqs In (1,4) Into Cursor TmpOpp
1542:     *   Select TmpOpp
1543:     *   Index On Dopps Tag Dopps
1544:     *   loBrowse = CreateObject('fwBuscaSel', 'TmpOpp', 'Dopps', This.Value,
1545:     *                           'Cadastro de Operacoes')
1546:     *   loBrowse.AddColuna('Dopps', '', 'Operacao', .t., 'Dopps')
1547:     *   loBrowse.Show
1548:     *   This.Value = TmpOpp.Dopps
1549:     *
1550:     * UMA COLUNA SO, igual ao legado: SigCdOpd nao tem coluna de descricao - o
1551:     * proprio dopps char(20) eh codigo e rotulo ao mesmo tempo. Acrescentar uma
1552:     * segunda coluna faria o picker ligar ControlSource para campo inexistente e
1553:     * estourar "Variable is not found" ao montar a grade. Por isso as
1554:     * propriedades sao setadas A MAO em vez de usar DefinirCursor(), que sempre
1555:     * registra DUAS colunas.
1556:     *
1557:     * CURSOR PRE-POPULADO (Pattern A), nao o Init com parametros: o fwBuscaSel do
1558:     * legado navega um cursor JA carregado, e eh o BO
1559:     * (CarregarListaBuscaOperacao) que reproduz isso - mantendo o filtro
1560:     * "Etiqs In (1,4)" do legado, filtrando pelo prefixo digitado e caindo na
1561:     * lista completa quando o prefixo nao casa nada, para o usuario nunca ver o
1562:     * picker vazio.
1563:     *
1564:     * SEM aviso de "nada encontrado" e SEM apagar o campo: universo de lookup
1565:     * vazio nao eh erro, e as duas coisas juntas impediriam o usuario de
1566:     * preencher (CLAUDE.md #50).
1567:     *
1568:     * O Release() vem DEPOIS de ler cCodigoSelecionado e ANTES de recarregar a
1569:     * operacao escolhida: o CarregarOperacao reconsulta um alias proprio, mas
1570:     * fechar o dialogo primeiro evita que qualquer reconsulta derrube o
1571:     * RecordSource da grade dele.
1572:     *==========================================================================
1573:     PROTECTED PROCEDURE AbrirLookupOperacaoExec(par_oTxt)
1574:         LOCAL loc_lSucesso, loc_oBusca, loc_cCursor, loc_cValor, loc_cEscolhido
1575: 
1576:         loc_lSucesso   = .F.
1577:         loc_cEscolhido = ""
1578:         loc_cValor     = ALLTRIM(TratarNulo(par_oTxt.Value, ""))
1579:         loc_cCursor    = ALLTRIM(THIS.this_oBusinessObject.this_cCursorBuscaOperacao)
1580: 
1581:         *-- Repopula o universo do browse (prefixo digitado, com fallback para a
1582:         *-- lista completa). Falha de carga ja foi reportada pelo BO.
1583:         IF THIS.CarregarListaOperacoes(loc_cValor)
1584:             IF USED(loc_cCursor)
1585:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1586: 
1587:                 IF VARTYPE(loc_oBusca) = "O"
1588:                     loc_oBusca.this_cCursorDestino  = loc_cCursor
1589:                     loc_oBusca.this_cCampoCodigo    = "dopps"
1590:                     loc_oBusca.this_cCampoDescricao = "dopps"
1591:                     loc_oBusca.this_cTitulo         = "Cadastro de Opera" + ;
1592:                                                       CHR(231) + CHR(245) + "es"
1593: 
1594:                     *-- Coluna unica, com o rotulo do AddColuna legado
1595:                     loc_oBusca.mAddColuna("dopps", "", ;
1596:                         "Opera" + CHR(231) + CHR(227) + "o", 150)
1597: 
1598:                     IF loc_oBusca.Mostrar()
1599:                         loc_cEscolhido = ALLTRIM(TratarNulo(loc_oBusca.cCodigoSelecionado, ""))
1600:                     ENDIF
1601: 
1602:                     loc_oBusca.Release()
1603:                 ENDIF
1604:             ENDIF
1605:         ENDIF
1606: 
1607:         IF !EMPTY(loc_cEscolhido)
1608:             *-- "This.Value = TmpOpp.Dopps"
1609:             par_oTxt.Value = loc_cEscolhido
1610: 
1611:             *-- "_Chave = TmpOpp.Dopps": o legado reaponta a chave para o codigo
1612:             *-- escolhido, que eh o que deixa crSigCdOpd posicionado nele. Aqui o
1613:             *-- equivalente eh recarregar as properties da operacao ESCOLHIDA.
1614:             *-- ATENCAO: este metodo reinterpreta o valor e ZERA
1615:             *-- this_nNumeroDigitado - por isso o chamador captura o numero ANTES
1616:             *-- de abrir o picker (ver ValidarCelulaOperacao).
1617:             loc_lSucesso = THIS.this_oBusinessObject.CarregarOperacao(loc_cEscolhido)
1618:         ENDIF
1619: 
1620:         RETURN loc_lSucesso
1621:     ENDPROC
1622: 
1623:     *==========================================================================
1624:     * GARANTIRLINHAEMBRANCO
1625:     *

*-- Linhas 1639 a 1682:
1639:     * A repintura vem no fim porque acrescentar registro ao cursor NAO repinta a
1640:     * grade sozinho (CLAUDE.md #21a).
1641:     *==========================================================================
1642:     PROTECTED PROCEDURE GarantirLinhaEmBranco(par_nRecno)
1643:         LOCAL loc_cCursor, loc_nRecno, loc_lSucesso
1644: 
1645:         loc_lSucesso = .F.
1646:         loc_cCursor  = ""
1647: 
1648:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1649:             loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
1650:         ENDIF
1651: 
1652:         IF !EMPTY(loc_cCursor) AND USED(loc_cCursor)
1653:             SELECT (loc_cCursor)
1654: 
1655:             loc_nRecno = IIF(VARTYPE(par_nRecno) = "N", par_nRecno, RECNO())
1656: 
1657:             IF BETWEEN(loc_nRecno, 1, RECCOUNT(loc_cCursor))
1658:                 GO (loc_nRecno) IN (loc_cCursor)
1659:             ENDIF
1660: 
1661:             *-- "Skip / If Eof() Append Blank"
1662:             SKIP IN (loc_cCursor)
1663: 
1664:             IF EOF(loc_cCursor)
1665:                 APPEND BLANK IN (loc_cCursor)
1666:             ENDIF
1667: 
1668:             *-- Volta para a linha editada (ver cabecalho)
1669:             IF BETWEEN(loc_nRecno, 1, RECCOUNT(loc_cCursor))
1670:                 GO (loc_nRecno) IN (loc_cCursor)
1671:             ENDIF
1672: 
1673:             *-- "KeyBoard '{DnArrow}'" - enfileirada, processada so depois que o
1674:             *-- Valid retornar
1675:             KEYBOARD "{DNARROW}"
1676: 
1677:             THIS.RepintarGrade()
1678: 
1679:             loc_lSucesso = .T.
1680:         ENDIF
1681: 
1682:         RETURN loc_lSucesso

*-- Linhas 1703 a 1732:
1703:     * ja foram entregues nas Fases 3 e 4. Este form NAO tem PageFrame, logo nao
1704:     * ha "Page2 - campos": a superficie de entrada eh a grade (Fase 4) mais
1705:     * estes dois. Inventar bloco de campos aqui violaria o PILAR 1.
1706:     *
1707:     * O container do cabecalho TAMBEM nao se cria aqui: ele ja existe desde a
1708:     * Fase 3 como cnt_4c_Sombra (o cntSombra do dump, BackColor 100,100,100 +
1709:     * Height 80). Criar um segundo com o nome cnt_4c_Cabecalho duplicaria a
1710:     * faixa - identificar cabecalho pelo PAR BackColor + altura, nunca pelo
1711:     * nome (regra #11).
1712:     *
1713:     * LABEL - O NOME lbl_4c_Label1 APARECE DUAS VEZES NO ARQUIVO, E ESTA CERTO
1714:     * O dump tem DOIS objetos chamados Label1: um dentro do Aguarde (Fase 3) e
1715:     * este, filho direto da Form - e o mapeamento.json manda os dois para
1716:     * lbl_4c_Label1. Nao ha colisao: AddObject registra o membro no CONTAINER,
1717:     * entao THIS.lbl_4c_Label1 e THIS.cnt_4c_Aguarde.lbl_4c_Label1 sao objetos
1718:     * distintos (mesmo mecanismo do Text1 que existe em toda Column). Renomear
1719:     * um dos dois faria o ValidarUIFidelity, que monta o caminho a partir do
1720:     * mapeamento, acusar objeto ausente.
1721:     *
1722:     * LABEL - POR QUE AutoSize = .F. COM Width/Height EXPLICITOS
1723:     * O dump declara AutoSize = .T., mas AutoSize eh NO-OP em Label criado por
1724:     * AddObject (a Width fica nos 100 do default) e, havendo WordWrap, DESCARTA
1725:     * a Height (regra #23). Os numeros 65x15 ja SAO o auto-size que o Form
1726:     * Designer calculou para "Ordenacao : " em Tahoma 8 - fixa-los eh reproducao
1727:     * fiel, nao desvio.
1728:     *
1729:     * LABEL - ALIGNMENT
1730:     * O dump NAO declara Alignment, entao vale o default da classe label
1731:     * (0 = esquerda). PROIBIDO inventar Alignment = 1 aqui: com 214 + 65 = 279 o
1732:     * texto termina 7px antes do combo (Left 286); encostado a direita ele

*-- Linhas 1764 a 1812:
1764:     * le a ordenacao nos dois modos. Por isso o combo NAO entra em
1765:     * AjustarGradePorModo.
1766:     *
1767:     * SEM BINDEVENT: o legado nao tem evento nenhum no combo - ele eh LIDO no
1768:     * inicio do metodo imprime, e quem le eh SincronizarOrdem, chamado pelo
1769:     * funil de processamento. Ligar um InteractiveChange aqui inventaria
1770:     * comportamento que o original nao tem.
1771:     *==========================================================================
1772:     PROTECTED PROCEDURE ConfigurarCamposFiltro()
1773:         LOCAL loc_cLista
1774: 
1775:         loc_cLista = ""
1776: 
1777:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1778:             loc_cLista = ALLTRIM(THIS.this_oBusinessObject.this_cListaOrdem)
1779:         ENDIF
1780: 
1781:         *-- Rotulo da ordenacao (Label1 do dump)
1782:         THIS.AddObject("lbl_4c_Label1", "Label")
1783:         WITH THIS.lbl_4c_Label1
1784:             .Top       = 311
1785:             .Left      = 214
1786:             .Width     = 65
1787:             .Height    = 15
1788:             .AutoSize  = .F.
1789:             .Alignment = 0
1790:             .BackStyle = 0
1791:             .FontName  = "Tahoma"
1792:             .FontSize  = 8
1793:             .ForeColor = RGB(90, 90, 90)
1794:             .TabIndex  = 6
1795:             .Caption   = "Ordena" + CHR(231) + CHR(227) + "o : "
1796:             .Visible   = .T.
1797:         ENDWITH
1798: 
1799:         *-- Combo de ordenacao (Cmb_Ordem do dump)
1800:         THIS.AddObject("cbo_4c_Cmb_Ordem", "ComboBox")
1801:         WITH THIS.cbo_4c_Cmb_Ordem
1802:             .Top           = 307
1803:             .Left          = 286
1804:             .Width         = 144
1805:             .Height        = 24
1806:             .FontName      = "Tahoma"
1807:             .Style         = 2
1808:             .TabIndex      = 2
1809:             .RowSourceType = 1
1810:             .RowSource     = loc_cLista
1811:             .Value         = 1
1812:             .Visible       = .T.

*-- Linhas 1843 a 1905:
1843:     * "Operator/operand type mismatch" so na hora de imprimir. O ListIndex eh
1844:     * sempre numerico e vale o mesmo indice 1-based.
1845:     *==========================================================================
1846:     PROCEDURE SincronizarOrdem()
1847:         LOCAL loc_lSucesso, loc_nOrdem
1848: 
1849:         loc_lSucesso = .F.
1850:         loc_nOrdem   = 0
1851: 
1852:         DO CASE
1853:             CASE !PEMSTATUS(THIS, "cbo_4c_Cmb_Ordem", 5)
1854:                 loc_lSucesso = .F.
1855: 
1856:             CASE VARTYPE(THIS.cbo_4c_Cmb_Ordem) != "O"
1857:                 loc_lSucesso = .F.
1858: 
1859:             CASE VARTYPE(THIS.this_oBusinessObject) != "O"
1860:                 loc_lSucesso = .F.
1861: 
1862:             OTHERWISE
1863:                 IF VARTYPE(THIS.cbo_4c_Cmb_Ordem.Value) = "N"
1864:                     loc_nOrdem = THIS.cbo_4c_Cmb_Ordem.Value
1865:                 ELSE
1866:                     loc_nOrdem = THIS.cbo_4c_Cmb_Ordem.ListIndex
1867:                 ENDIF
1868: 
1869:                 THIS.this_oBusinessObject.this_nOrdem = loc_nOrdem
1870: 
1871:                 loc_lSucesso = .T.
1872:         ENDCASE
1873: 
1874:         RETURN loc_lSucesso
1875:     ENDPROC
1876: 
1877:     *==========================================================================
1878:     * CONFIGURARBOTOESACAO
1879:     *
1880:     * Os TRES CommandButton do legado, na ordem em que o dump os lista:
1881:     *     Imprimir   Class fwbtnm / Top 3 / Left 647 / 75x75 /
1882:     *                Caption "Impressora" / relatorio_impressora_26.jpg /
1883:     *                PicturePosition 13
1884:     *     Visualizar Class fwbtnm / Top 3 / Left 572 / 75x75 /
1885:     *                Caption "Video" / relatorio_video_26.jpg /
1886:     *                PicturePosition 13
1887:     *     Sair       Class fwbtng / Top 3 / Left 722 / Caption "Encerrar" /
1888:     *                cadastro_sair_60.jpg / Cancel = .T. (ESC aciona o Encerrar)
1889:     *
1890:     * Criados DEPOIS do cnt_4c_Sombra de proposito: com Top = 3 eles ficam
1891:     * DENTRO da area da faixa do cabecalho (Top 0..80) e so aparecem se forem
1892:     * criados depois dela - invertida a ordem, a faixa COBRE os tres.
1893:     *
1894:     * GEOMETRIA DO ENCERRAR (75x75) - o SCX nao declara Width/Height para o
1895:     * Sair, e a classe fwbtng declara 80x100. Nao eh o que esta tela usa, e a
1896:     * prova esta no proprio dump:
1897:     *   - Imprimir e Visualizar DECLARAM 75x75, e os tres Left vem espacados de
1898:     *     75 em 75 (572 -> 647 -> 722), o mesmo passo do bloco canonico de
1899:     *     botoes do framework;
1900:     *   - 722 + 75 = 797, que cabe EXATO no form de Width = 800; com Width = 80
1901:     *     o Encerrar iria a 802 e seria recortado pela borda;
1902:     *   - com Height = 100 ele passaria 23px abaixo da faixa de 80px, destoando
1903:     *     dos dois vizinhos de 75.
1904:     * Conclusao: a classe fwbtng foi alterada depois que este SCX foi desenhado;
1905:     * 75x75 eh a geometria que o autor posicionou. Mesmo tratamento do form

*-- Linhas 1924 a 1974:
1924:     * "Aguarde") durante o qual os botoes precisam poder ser desabilitados sem
1925:     * perder o icone.
1926:     *
1927:     * O BINDEVENT dos tres Click fica no FIM deste metodo, depois que os tres
1928:     * objetos existem: o BINDEVENT valida o delegate NO MOMENTO DO BIND, entao
1929:     * apontar para handler inexistente estouraria "Property X is not found"
1930:     * dentro do Init e a tela nao abriria. Os tres handlers sao PUBLIC por
1931:     * exigencia do proprio BINDEVENT, que nao enxerga metodo PROTECTED e falha
1932:     * em SILENCIO (CLAUDE.md #3).
1933:     *==========================================================================
1934:     PROTECTED PROCEDURE ConfigurarBotoesAcao()
1935:         THIS.AddObject("cmd_4c_Imprimir", "CommandButton")
1936:         WITH THIS.cmd_4c_Imprimir
1937:             .Top             = 3
1938:             .Left            = 647
1939:             .Width           = 75
1940:             .Height          = 75
1941:             .Caption         = "Impressora"
1942:             .Picture         = gc_4c_CaminhoIcones + "relatorio_impressora_26.jpg"
1943:             .DisabledPicture = gc_4c_CaminhoIcones + "relatorio_impressora_26.jpg"
1944:             .FontName        = "Comic Sans MS"
1945:             .FontBold        = .T.
1946:             .FontItalic      = .T.
1947:             .FontSize        = 8
1948:             .ForeColor       = RGB(90, 90, 90)
1949:             .BackColor       = RGB(255, 255, 255)
1950:             .Themes          = .T.
1951:             .SpecialEffect   = 0
1952:             .PicturePosition = 13
1953:             .MousePointer    = 15
1954:             .WordWrap        = .T.
1955:             .AutoSize        = .F.
1956:             .Visible         = .T.
1957:         ENDWITH
1958: 
1959:         THIS.AddObject("cmd_4c_Visualizar", "CommandButton")
1960:         WITH THIS.cmd_4c_Visualizar
1961:             .Top             = 3
1962:             .Left            = 572
1963:             .Width           = 75
1964:             .Height          = 75
1965:             .Caption         = "Video"
1966:             .Picture         = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
1967:             .DisabledPicture = gc_4c_CaminhoIcones + "relatorio_video_26.jpg"
1968:             .FontName        = "Comic Sans MS"
1969:             .FontBold        = .T.
1970:             .FontItalic      = .T.
1971:             .FontSize        = 8
1972:             .ForeColor       = RGB(90, 90, 90)
1973:             .BackColor       = RGB(255, 255, 255)
1974:             .Themes          = .T.

*-- Linhas 2007 a 2167:
2007: 
2008:         *-- Click dos tres botoes do legado (SIGRELEC.Visualizar/Imprimir/Sair).
2009:         *-- Depois dos AddObject, pelo motivo explicado no cabecalho.
2010:         BINDEVENT(THIS.cmd_4c_Visualizar, "Click", THIS, "BtnVisualizarClick")
2011:         BINDEVENT(THIS.cmd_4c_Imprimir,   "Click", THIS, "BtnImprimirClick")
2012:         BINDEVENT(THIS.cmd_4c_Sair,       "Click", THIS, "BtnSairClick")
2013:     ENDPROC
2014: 
2015:     *==========================================================================
2016:     * BTNVISUALIZARCLICK
2017:     *
2018:     * Legado: SIGRELEC.Visualizar.Click -> "ThisForm.Imprime( 1 )".
2019:     *
2020:     * O botao "Video" e o botao "Impressora" nao tem logica propria NENHUMA no
2021:     * legado: os dois chamam o MESMO metodo, mudando so o argumento de saida.
2022:     * Reproduzir isso literalmente (um funil, dois handlers finos) eh o que
2023:     * impede os dois caminhos de divergirem - duplicar o corpo faria uma das
2024:     * saidas envelhecer sozinha.
2025:     *
2026:     * PUBLIC (sem PROTECTED) porque eh alvo de BINDEVENT, que NAO enxerga metodo
2027:     * protegido e falha em silencio (CLAUDE.md #3), e porque o harness de teste
2028:     * chama os handlers de FORA da classe - onde PROTECTED estoura "Property
2029:     * BTNVISUALIZARCLICK is not found" (CLAUDE.md #51).
2030:     *==========================================================================
2031:     PROCEDURE BtnVisualizarClick()
2032:         LOCAL loc_nSaida
2033: 
2034:         loc_nSaida = 1
2035: 
2036:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
2037:             loc_nSaida = THIS.this_oBusinessObject.this_nSaidaVideo
2038:         ENDIF
2039: 
2040:         RETURN THIS.ExecutarSaida(loc_nSaida)
2041:     ENDPROC
2042: 
2043:     *==========================================================================
2044:     * BTNIMPRIMIRCLICK
2045:     *
2046:     * Legado: SIGRELEC.Imprimir.Click -> "ThisForm.Imprime( 2 )".
2047:     *
2048:     * Mesmo funil do Video (ver BtnVisualizarClick), com a saida 2, que no
2049:     * legado vira "Report Form SigReLec to PRINTER Prompt Noconsole" - ou seja,
2050:     * COM o dialogo de selecao de impressora, nunca impressao direta.
2051:     *==========================================================================
2052:     PROCEDURE BtnImprimirClick()
2053:         LOCAL loc_nSaida
2054: 
2055:         loc_nSaida = 2
2056: 
2057:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
2058:             loc_nSaida = THIS.this_oBusinessObject.this_nSaidaImpressora
2059:         ENDIF
2060: 
2061:         RETURN THIS.ExecutarSaida(loc_nSaida)
2062:     ENDPROC
2063: 
2064:     *==========================================================================
2065:     * BTNSAIRCLICK
2066:     *
2067:     * Legado: SIGRELEC.Sair.Click -> "ThisForm.Release".
2068:     *
2069:     * O botao tem Cancel = .T. (transcrito do dump), entao o ESC tambem cai
2070:     * aqui - eh a unica saida da tela, que nasce com TitleBar = 0 e
2071:     * ControlBox = .F.
2072:     *
2073:     * NAO fecha durante o processamento: o REPORT FORM do preview eh modal e, se
2074:     * o form fosse liberado com o relatorio aberto, os cursores que ele esta
2075:     * lendo iriam junto (o Destroy os fecha). A guarda devolve .F. e nao avisa
2076:     * nada - eh clique num botao que o proprio processamento acabou de
2077:     * desabilitar, nao erro do usuario.
2078:     *==========================================================================
2079:     PROCEDURE BtnSairClick()
2080:         IF THIS.this_lProcessando
2081:             RETURN .F.
2082:         ENDIF
2083: 
2084:         THIS.Release()
2085: 
2086:         RETURN .T.
2087:     ENDPROC
2088: 
2089:     *==========================================================================
2090:     * EXECUTARSAIDA
2091:     *
2092:     * FUNIL unico de emissao do relatorio - o metodo "imprime" legado, na mesma
2093:     * ordem de passos:
2094:     *
2095:     *     ThisForm.Aguarde.Visible = .t.            -> MostrarAguarde(.T.)
2096:     *     lnOrdem = ThisForm.Cmb_Ordem.Value        -> SincronizarOrdem()
2097:     *     <valida a grade, ramo digitado>           -> ValidarGradeParaSaida()
2098:     *     <monta TmpBaixa>                          -> BO.ProcessarEncerramentos()
2099:     *     <monta Cabecalho>                         -> BO.MontarCabecalho()
2100:     *     ThisForm.Aguarde.Visible = .f.            -> MostrarAguarde(.F.)
2101:     *     ThisForm.Refresh                          -> THIS.Refresh()
2102:     *     Select TmpBaixa / Go Top / If Eof()       -> BO.TemDadosParaRelatorio()
2103:     *     Do Case lnOrdem ... Index On ... Tag Unica-> BO.AplicarOrdenacao()
2104:     *     Go Top / Report Form ...                  -> THIS.ExecutarReportForm()
2105:     *
2106:     * A ORDEM importa em dois pontos: a ordenacao eh lida ANTES do
2107:     * processamento (o legado guarda lnOrdem na primeira linha, de modo que
2108:     * mexer no combo durante o processamento nao muda o resultado) e o indice eh
2109:     * aplicado DEPOIS de montar o cursor (indexar cursor vazio nao ordena nada).
2110:     *
2111:     * GUARDA DE REENTRANCIA (this_lProcessando): o processamento eh longo, o
2112:     * painel "Aguarde" fica visivel e o DOEVENTS que o faz pintar tambem libera
2113:     * a fila de eventos - sem a flag, um segundo clique entraria no metodo e as
2114:     * duas execucoes escreveriam no MESMO cursor de saida, dobrando as linhas do
2115:     * relatorio. A flag eh ligada e desligada SO aqui, e o desligamento fica
2116:     * DEPOIS do ENDTRY para valer tambem quando o CATCH dispara - senao um erro
2117:     * deixaria a tela permanentemente surda aos dois botoes.
2118:     *
2119:     * Os RETURN de guarda ficam ANTES do TRY (CLAUDE.md #1): dentro dele o
2120:     * caminho de abandono eh a flag loc_lProsseguir, nunca RETURN.
2121:     *
2122:     * Zero etiqueta NAO eh erro: eh o aviso "Nenhuma Etiqueta Selecionada Nesta
2123:     * Operacao!!!" do legado, com MsgAviso (dialogo de validacao), nao MsgErro.
2124:     * Falha REAL de consulta sai com a mensagem que o BO guardou - e so quando
2125:     * ele nao a exibiu (o BO ja chama MsgErro nos CATCH dele).
2126:     *==========================================================================
2127:     PROCEDURE ExecutarSaida(par_nSaida)
2128:         LOCAL loc_lSucesso, loc_oErro, loc_nSaida, loc_cModo, loc_lProsseguir
2129: 
2130:         loc_lSucesso = .F.
2131: 
2132:         IF THIS.this_lProcessando
2133:             RETURN .F.
2134:         ENDIF
2135: 
2136:         IF VARTYPE(THIS.this_oBusinessObject) != "O"
2137:             RETURN .F.
2138:         ENDIF
2139: 
2140:         loc_nSaida = IIF(VARTYPE(par_nSaida) = "N", par_nSaida, ;
2141:             THIS.this_oBusinessObject.this_nSaidaVideo)
2142: 
2143:         THIS.this_lProcessando = .T.
2144: 
2145:         TRY
2146:             loc_lProsseguir = .T.
2147: 
2148:             *-- "ThisForm.Aguarde.Visible = .t."
2149:             THIS.MostrarAguarde(.T.)
2150: 
2151:             *-- Os dois botoes de saida ficam fora do ar enquanto processa: o
2152:             *-- DOEVENTS do painel libera a fila de eventos, e botao clicavel ali
2153:             *-- eh convite para a reentrancia que a flag acima ja barra - o
2154:             *-- Enabled apenas torna isso visivel ao usuario.
2155:             THIS.HabilitarBotoesAcao(.F.)
2156: 
2157:             *-- "lnOrdem = ThisForm.Cmb_Ordem.Value", lido ANTES de processar
2158:             THIS.SincronizarOrdem()
2159: 
2160:             THIS.this_oBusinessObject.this_nSaida = loc_nSaida
2161: 
2162:             *-- Validacao da grade: so no ramo das operacoes DIGITADAS (o modo
2163:             *-- "nao recebidos" nao tem o que validar - a consulta eh unica)
2164:             IF !THIS.this_lNotEncer
2165:                 IF !THIS.ValidarGradeParaSaida()
2166:                     loc_lProsseguir = .F.
2167:                 ENDIF

*-- Linhas 2186 a 2359:
2186:                             loc_cModo, ;
2187:                             THIS.this_oBusinessObject.this_cCursorDados)
2188:                     ELSE
2189:                         MsgAviso("Nenhuma Etiqueta Selecionada Nesta Opera" + ;
2190:                             CHR(231) + CHR(227) + "o!!!", ;
2191:                             "Aten" + CHR(231) + CHR(227) + "o")
2192:                     ENDIF
2193:                 ELSE
2194:                     IF !EMPTY(THIS.this_oBusinessObject.this_cMensagemErro)
2195:                         MsgErro(THIS.this_oBusinessObject.this_cMensagemErro, ;
2196:                             "Falha na Conex" + CHR(227) + "o")
2197:                     ENDIF
2198:                 ENDIF
2199:             ENDIF
2200: 
2201:         CATCH TO loc_oErro
2202:             loc_lSucesso = .F.
2203:             THIS.this_cMensagemErro = loc_oErro.Message
2204:             MsgErro(loc_oErro.Message + CHR(13) + ;
2205:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2206:                     "Procedure: " + loc_oErro.Procedure, ;
2207:                     "Erro em ExecutarSaida")
2208:         ENDTRY
2209: 
2210:         *-- Reposicao de estado, SEMPRE - inclusive quando o CATCH disparou.
2211:         *-- Quem desabilita tem de reabilitar no funil de volta, nunca so no
2212:         *-- caminho feliz (CLAUDE.md #40): sem isto um erro deixaria os dois
2213:         *-- botoes cinza e a tela inutil ate ser fechada e reaberta.
2214:         THIS.MostrarAguarde(.F.)
2215:         THIS.HabilitarBotoesAcao(.T.)
2216: 
2217:         *-- A grade volta repintada: o processamento APAGA as linhas em branco
2218:         *-- (ver ValidarGradeParaSaida) e, com DELETED ON, elas somem da tela -
2219:         *-- mas apagar registro NAO repinta a grade sozinho (CLAUDE.md #21).
2220:         THIS.CarregarDados()
2221: 
2222:         THIS.this_lProcessando = .F.
2223: 
2224:         RETURN loc_lSucesso
2225:     ENDPROC
2226: 
2227:     *==========================================================================
2228:     * VALIDARGRADEPARASAIDA
2229:     *
2230:     * Porte literal do gate de entrada de "imprime", no ramo das operacoes
2231:     * digitadas:
2232:     *
2233:     *     Select TmpEnc
2234:     *     Delete All For Empty(Dopps) Or Empty(Numps)
2235:     *     Go Top
2236:     *     If Eof()
2237:     *         =Messagebox('Ao Menos Uma Operacao Deve Ser Informada!!!', 32, '')
2238:     *         Append Blank
2239:     *         ThisForm.Aguarde.Visible = .f.
2240:     *         ThisForm.GradeEncerra.Column1.Text1.SetFocus
2241:     *         Return
2242:     *     EndIf
2243:     *
2244:     * Os TRES passos do caminho de recusa sao obrigatorios e cada um tem motivo
2245:     * proprio: o APPEND BLANK devolve a linha em branco que o DELETE ALL acabou
2246:     * de levar (sem ela a grade fica sem nenhuma linha digitavel e o usuario nao
2247:     * consegue nem corrigir o que faltou), o Aguarde eh escondido porque ele foi
2248:     * ligado no inicio do funil, e o foco volta para a primeira celula.
2249:     *
2250:     * O "Empty(Numps)" eh sobre NUMERICO: EMPTY(0) eh .T. no VFP, logo a linha
2251:     * com operacao preenchida e numero zero tambem eh descartada - eh a mesma
2252:     * dupla de condicoes que a validacao das celulas exige para aceitar a linha.
2253:     *
2254:     * ESTE METODO DEPENDE DE "SET DELETED ON", que o InicializarForm liga na
2255:     * datasession privada da tela. Medido no VFP9 em cursor com uma unica linha
2256:     * em branco: depois do DELETE ALL abaixo, com DELETED OFF o registro apagado
2257:     * CONTINUA visivel e o EOF() devolve .F.; so com DELETED ON devolve .T. Ou
2258:     * seja, sem aquele SET este gate aprova a grade TODA em branco - o que
2259:     * desliga, em silencio, a unica validacao de entrada da tela.
2260:     *
2261:     * PUBLIC pelo mesmo motivo dos handlers: eh chamado de fora em teste.
2262:     *==========================================================================
2263:     PROCEDURE ValidarGradeParaSaida()
2264:         LOCAL loc_cCursor, loc_lValido
2265: 
2266:         loc_lValido = .F.
2267:         loc_cCursor = ""
2268: 
2269:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
2270:             loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
2271:         ENDIF
2272: 
2273:         IF EMPTY(loc_cCursor) OR !USED(loc_cCursor)
2274:             RETURN .F.
2275:         ENDIF
2276: 
2277:         SELECT (loc_cCursor)
2278: 
2279:         *-- "Delete All For Empty(Dopps) Or Empty(Numps)"
2280:         DELETE ALL FOR EMPTY(Dopps) OR EMPTY(Numps)
2281: 
2282:         GO TOP
2283: 
2284:         IF EOF(loc_cCursor)
2285:             MsgAviso("Ao Menos Uma Opera" + CHR(231) + CHR(227) + "o Deve Ser " + ;
2286:                 "Informada!!!", "Aten" + CHR(231) + CHR(227) + "o")
2287: 
2288:             *-- "Append Blank": devolve a linha digitavel que o DELETE levou
2289:             APPEND BLANK
2290:             GO TOP
2291: 
2292:             THIS.MostrarAguarde(.F.)
2293:             THIS.RepintarGrade()
2294:             THIS.FocarPrimeiraCelula()
2295:         ELSE
2296:             loc_lValido = .T.
2297:         ENDIF
2298: 
2299:         RETURN loc_lValido
2300:     ENDPROC
2301: 
2302:     *==========================================================================
2303:     * FOCARPRIMEIRACELULA
2304:     *
2305:     * "ThisForm.GradeEncerra.Column1.Text1.SetFocus" do legado.
2306:     *
2307:     * O alvo NAO eh o Text1 nativo da coluna e sim o txt_4c_Celula que o
2308:     * InstalarCelulasGrade poe nela: desde que a coluna recebeu
2309:     * CurrentControl = "txt_4c_Celula", eh ESSE o controle que desenha e recebe
2310:     * digitacao, e o Text1 continua existindo mas nunca aparece (CLAUDE.md #18).
2311:     * Dar foco ao Text1 nao levaria o cursor para lugar nenhum visivel.
2312:     *
2313:     * Metodo proprio porque o foco tem de ser devolvido a celula em mais de um
2314:     * caminho de recusa, e porque SetFocus em controle invisivel ou desabilitado
2315:     * ESTOURA - as guardas ficam num lugar so. A grade fica desabilitada no modo
2316:     * "nao recebidos" (AjustarGradePorModo), entao o teste de Enabled nao eh
2317:     * paranoia.
2318:     *==========================================================================
2319:     PROCEDURE FocarPrimeiraCelula()
2320:         LOCAL loc_oColuna, loc_lSucesso, loc_oErro
2321: 
2322:         loc_lSucesso = .F.
2323: 
2324:         IF !PEMSTATUS(THIS, "grd_4c_Dados", 5)
2325:             RETURN .F.
2326:         ENDIF
2327: 
2328:         IF VARTYPE(THIS.grd_4c_Dados) != "O"
2329:             RETURN .F.
2330:         ENDIF
2331: 
2332:         IF !THIS.grd_4c_Dados.Enabled OR !THIS.grd_4c_Dados.Visible
2333:             RETURN .F.
2334:         ENDIF
2335: 
2336:         TRY
2337:             loc_oColuna = THIS.grd_4c_Dados.Columns(1)
2338: 
2339:             IF PEMSTATUS(loc_oColuna, "txt_4c_Celula", 5)
2340:                 loc_oColuna.txt_4c_Celula.SetFocus()
2341:                 loc_lSucesso = .T.
2342:             ENDIF
2343: 
2344:         CATCH TO loc_oErro
2345:             *-- SetFocus recusado pelo VFP (celula fora da area visivel da grade,
2346:             *-- grade ainda nao pintada) nao eh erro para o usuario: ele acabou de
2347:             *-- receber o aviso de validacao e o unico prejuizo eh ter de clicar
2348:             *-- na celula. Registrado na property para nao sumir do diagnostico.
2349:             loc_lSucesso = .F.
2350:             THIS.this_cMensagemErro = loc_oErro.Message
2351:         ENDTRY
2352: 
2353:         RETURN loc_lSucesso
2354:     ENDPROC
2355: 
2356:     *==========================================================================
2357:     * HABILITARBOTOESACAO
2358:     *
2359:     * Liga/desliga os tres botoes enquanto o processamento roda.

*-- Linhas 2373 a 2416:
2373:     * par_lHabilitar sem argumento vale .F. - mas todo call site passa o valor
2374:     * explicito, porque "esconder" eh tao intencional quanto "mostrar".
2375:     *==========================================================================
2376:     PROCEDURE HabilitarBotoesAcao(par_lHabilitar)
2377:         LOCAL loc_lHabilitar, loc_nI, loc_cNome
2378:         LOCAL ARRAY loc_aBotoes[3]
2379: 
2380:         loc_lHabilitar = (PCOUNT() >= 1 AND VARTYPE(par_lHabilitar) = "L" AND par_lHabilitar)
2381: 
2382:         loc_aBotoes[1] = "cmd_4c_Visualizar"
2383:         loc_aBotoes[2] = "cmd_4c_Imprimir"
2384:         loc_aBotoes[3] = "cmd_4c_Sair"
2385: 
2386:         FOR loc_nI = 1 TO ALEN(loc_aBotoes)
2387:             loc_cNome = loc_aBotoes[loc_nI]
2388: 
2389:             IF PEMSTATUS(THIS, loc_cNome, 5)
2390:                 *-- Alcance por NOME: STORE ... TO (expr) para ATRIBUIR, nunca
2391:                 *-- EVALUATE (que avalia "obj.prop = valor" como COMPARACAO e
2392:                 *-- descarta o resultado, sem erro e sem efeito - CLAUDE.md #15).
2393:                 STORE loc_lHabilitar TO ("THIS." + loc_cNome + ".Enabled")
2394:             ENDIF
2395:         ENDFOR
2396: 
2397:         RETURN .T.
2398:     ENDPROC
2399: 
2400:     *==========================================================================
2401:     * EXECUTARREPORTFORM
2402:     *
2403:     * "Report Form SigReLec Preview Noconsole" / "... to PRINTER Prompt Noconsole"
2404:     * do legado, com os cuidados que o nome bare do FRX nao tem:
2405:     *
2406:     *   1. PATH - o legado conta com o FRX no diretorio corrente. Aqui o caminho
2407:     *      sai de gc_4c_CaminhoReports, NUNCA de gc_4c_CaminhoBase + "reports\"
2408:     *      (gc_4c_CaminhoBase nao termina em barra e a concatenacao produz
2409:     *      "startreports\").
2410:     *   2. GUARD DE EXISTENCIA - FRX ausente estoura uma mensagem que nao diz
2411:     *      qual arquivo faltou.
2412:     *   3. ISOLAMENTO DE LOCALE - os FRX Fortyus foram desenhados com
2413:     *      REPORTBEHAVIOR 80 e ponto decimal "."; sob o padrao brasileiro do
2414:     *      sistema (POINT = ",") e REPORTBEHAVIOR 90, os campos numericos com
2415:     *      PICTURE "99999.999" saem como ASTERISCOS. Salvar/restaurar em volta.
2416:     *   4. MENU - o preview instala o _MREPORT e corrompe o _MSYSMENU; sem o

*-- Linhas 2428 a 2471:
2428:     * O RETURN dentro dos guards esta FORA de TRY/CATCH; o unico TRY eh o da
2429:     * reconstrucao do menu, que nao existe em execucao headless.
2430:     *==========================================================================
2431:     PROTECTED PROCEDURE ExecutarReportForm(par_cRelatorioBase, par_cModo, par_cCursorDados)
2432:         LOCAL loc_cFRX, loc_cPointOrig, loc_cSepOrig, loc_nBehaviorOrig
2433: 
2434:         loc_cFRX = FULLPATH(gc_4c_CaminhoReports + par_cRelatorioBase + ".frx")
2435: 
2436:         IF !FILE(loc_cFRX)
2437:             MostrarErro("Arquivo de relat" + CHR(243) + "rio n" + CHR(227) + ;
2438:                 "o encontrado:" + CHR(13) + loc_cFRX, "Erro")
2439:             RETURN .F.
2440:         ENDIF
2441: 
2442:         IF VARTYPE(par_cCursorDados) = "C" AND !EMPTY(par_cCursorDados)
2443:             IF !USED(par_cCursorDados)
2444:                 RETURN .F.
2445:             ENDIF
2446: 
2447:             SELECT (par_cCursorDados)
2448:         ENDIF
2449: 
2450:         loc_cPointOrig    = SET("POINT")
2451:         loc_cSepOrig      = SET("SEPARATOR")
2452:         loc_nBehaviorOrig = SET("REPORTBEHAVIOR")
2453: 
2454:         SET POINT TO "."
2455:         SET SEPARATOR TO ","
2456:         SET REPORTBEHAVIOR 80
2457: 
2458:         DO CASE
2459:             CASE par_cModo == "PREVIEW"
2460:                 REPORT FORM (loc_cFRX) PREVIEW NOCONSOLE
2461:             CASE par_cModo == "PRINTER_PROMPT"
2462:                 REPORT FORM (loc_cFRX) TO PRINTER PROMPT NOCONSOLE
2463:             CASE par_cModo == "PRINTER"
2464:                 REPORT FORM (loc_cFRX) TO PRINTER NOCONSOLE
2465:         ENDCASE
2466: 
2467:         SET POINT TO (loc_cPointOrig)
2468:         SET SEPARATOR TO (loc_cSepOrig)
2469:         SET REPORTBEHAVIOR (loc_nBehaviorOrig)
2470: 
2471:         TRY

*-- Linhas 2485 a 2551:
2485:     *==========================================================================
2486:     * CRIARCURSORESLOCAIS
2487:     *
2488:     * Porte do "PROCEDURE Load" legado:
2489:     *     Create Cursor TmpEnc (Dopps c(20), Numps n(10))
2490:     *     Index on Dopps + Str(Numps, 10) Tag TmpEnc
2491:     *     Set Order To
2492:     *     Append Blank
2493:     *     Create Cursor TmpBaixa (CodBarra n(8), CPros c(14), Dopes c(20),
2494:     *         Numes n(6), Qtde n(12,3), Nops n(10), Grupods c(10),
2495:     *         Contads c(10), Oper c(20), Num n(10), DescrDs c(50))
2496:     *
2497:     * A ORDEM e os tipos das colunas sao transcritos LITERALMENTE: o cursor de
2498:     * saida eh consumido pelo FRX por campos NAO QUALIFICADOS, e quem o
2499:     * repopula usa APPEND FROM, que casa por NOME - divergir aqui quebra os
2500:     * dois.
2501:     *
2502:     * "Set Order To" (sem tag) depois do INDEX ON eh do legado e eh
2503:     * INTENCIONAL: a grade trabalha em ordem FISICA, para que a linha criada
2504:     * pelo Append Blank fique no FIM. Sem isso o cursor abriria ordenado pelo
2505:     * tag e a linha em branco saltaria para o inicio.
2506:     *
2507:     * PUBLIC: eh chamado pelo funil de recarga (CarregarDados) quando o alias da
2508:     * grade nao esta aberto, e tambem de fora em teste. Ver VincularGrade para o
2509:     * porque de esse caminho existir mesmo o BO migrado nunca derrubando o alias.
2510:     *==========================================================================
2511:     PROCEDURE CriarCursoresLocais()
2512:         LOCAL loc_cGrade, loc_cDados, loc_cTag, loc_cIndice
2513: 
2514:         loc_cGrade  = THIS.this_oBusinessObject.this_cCursorGrade
2515:         loc_cDados  = THIS.this_oBusinessObject.this_cCursorDados
2516:         loc_cTag    = THIS.this_oBusinessObject.this_cTagGrade
2517:         loc_cIndice = THIS.this_oBusinessObject.this_cIndiceGrade
2518: 
2519:         *-- Cursores locais do legado nao admitem NULL. DataSession = 2 abre a
2520:         *-- sessao com os SETs no default do VFP, mas tornar isto explicito
2521:         *-- impede que uma alteracao futura no startup mude a estrutura.
2522:         SET NULL OFF
2523: 
2524:         *-- Cursor da grade (TmpEnc)
2525:         IF USED(loc_cGrade)
2526:             USE IN (loc_cGrade)
2527:         ENDIF
2528: 
2529:         CREATE CURSOR (loc_cGrade) (Dopps C(20), Numps N(10))
2530:         INDEX ON &loc_cIndice. TAG (loc_cTag)
2531:         SET ORDER TO
2532:         APPEND BLANK
2533: 
2534:         *-- Cursor de saida do relatorio (TmpBaixa)
2535:         IF USED(loc_cDados)
2536:             USE IN (loc_cDados)
2537:         ENDIF
2538: 
2539:         CREATE CURSOR (loc_cDados) ( ;
2540:             CodBarra N(8), ;
2541:             CPros    C(14), ;
2542:             Dopes    C(20), ;
2543:             Numes    N(6), ;
2544:             Qtde     N(12, 3), ;
2545:             Nops     N(10), ;
2546:             Grupods  C(10), ;
2547:             Contads  C(10), ;
2548:             Oper     C(20), ;
2549:             Num      N(10), ;
2550:             DescrDs  C(50))
2551: 

*-- Linhas 2568 a 2765:
2568:     * processamento longo comecar; sem ele o VFP so redesenha ao devolver o
2569:     * controle, ou seja, depois que o trabalho ja acabou.
2570:     *==========================================================================
2571:     PROCEDURE MostrarAguarde(par_lMostrar)
2572:         LOCAL loc_lMostrar
2573:         loc_lMostrar = (PCOUNT() >= 1 AND VARTYPE(par_lMostrar) = "L" AND par_lMostrar)
2574: 
2575:         IF PEMSTATUS(THIS, "cnt_4c_Aguarde", 5)
2576:             THIS.cnt_4c_Aguarde.Visible = loc_lMostrar
2577:             THIS.cnt_4c_Aguarde.Refresh()
2578:             DOEVENTS
2579:         ENDIF
2580:     ENDPROC
2581: 
2582:     *==========================================================================
2583:     * TORNARCONTROLESVISIVEIS
2584:     *
2585:     * AddObject cria todo controle com Visible = .F.; este metodo repara isso.
2586:     *==========================================================================
2587:     PROTECTED PROCEDURE TornarControlesVisiveis()
2588:         LOCAL loc_oErro
2589: 
2590:         TRY
2591:             THIS.TornarVisivelRecursivo(THIS)
2592: 
2593:         CATCH TO loc_oErro
2594:             THIS.this_cMensagemErro = loc_oErro.Message
2595:             MsgErro(loc_oErro.Message + CHR(13) + ;
2596:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2597:                     "Procedure: " + loc_oErro.Procedure, ;
2598:                     "Erro em TornarControlesVisiveis")
2599:         ENDTRY
2600:     ENDPROC
2601: 
2602:     *==========================================================================
2603:     * TORNARVISIVELRECURSIVO
2604:     *
2605:     * CNT_4C_AGUARDE eh o painel flutuante: ele nasce Visible = .F. por decisao
2606:     * do legado e NAO pode ser ligado aqui. Mas a recursao entra nele assim
2607:     * mesmo, antes do LOOP: se os FILHOS ficassem Visible = .F., o painel
2608:     * apareceria VAZIO quando MostrarAguarde(.T.) o exibisse.
2609:     *
2610:     * O filtro por NOME eh legitimo neste caso - o container de fato declara
2611:     * Visible = .F. na criacao. NAO adicionar aqui nome de cabecalho
2612:     * (CNT_4C_SOMBRA / CNT_4C_CABECALHO): a faixa deve estar sempre visivel.
2613:     *==========================================================================
2614:     PROTECTED PROCEDURE TornarVisivelRecursivo(par_oContainer)
2615:         LOCAL loc_i, loc_oCtrl
2616: 
2617:         FOR loc_i = 1 TO par_oContainer.ControlCount
2618:             loc_oCtrl = par_oContainer.Controls(loc_i)
2619: 
2620:             IF VARTYPE(loc_oCtrl) = "O"
2621:                 IF INLIST(UPPER(loc_oCtrl.Name), "CNT_4C_AGUARDE")
2622:                     IF PEMSTATUS(loc_oCtrl, "ControlCount", 5) AND ;
2623:                        loc_oCtrl.ControlCount > 0
2624:                         THIS.TornarVisivelRecursivo(loc_oCtrl)
2625:                     ENDIF
2626:                     LOOP
2627:                 ENDIF
2628: 
2629:                 IF PEMSTATUS(loc_oCtrl, "Visible", 5)
2630:                     loc_oCtrl.Visible = .T.
2631:                 ENDIF
2632: 
2633:                 IF PEMSTATUS(loc_oCtrl, "ControlCount", 5) AND ;
2634:                    loc_oCtrl.ControlCount > 0
2635:                     THIS.TornarVisivelRecursivo(loc_oCtrl)
2636:                 ENDIF
2637:             ENDIF
2638:         ENDFOR
2639:     ENDPROC
2640: 
2641:     *==========================================================================
2642:     * DESTROY
2643:     *
2644:     * Legado: "ThisForm.poDataMgr.Release" + DoDefault(). Nao ha poDataMgr na
2645:     * nova arquitetura (ver item (3) do cabecalho); o que ha para liberar sao
2646:     * os cursores locais e a referencia ao BO.
2647:     *
2648:     * DODEFAULT() eh a ULTIMA linha e eh OBRIGATORIO: FormBase.Destroy
2649:     * reconstroi os popups do menu principal, e sem ele o menu encolhe
2650:     * visualmente depois que esta tela fecha.
2651:     *==========================================================================
2652:     PROCEDURE Destroy()
2653:         LOCAL loc_oErro
2654: 
2655:         TRY
2656:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
2657:                 IF USED(THIS.this_oBusinessObject.this_cCursorGrade)
2658:                     USE IN (THIS.this_oBusinessObject.this_cCursorGrade)
2659:                 ENDIF
2660: 
2661:                 IF USED(THIS.this_oBusinessObject.this_cCursorDados)
2662:                     USE IN (THIS.this_oBusinessObject.this_cCursorDados)
2663:                 ENDIF
2664: 
2665:                 IF USED(THIS.this_oBusinessObject.this_cCursorCabecalho)
2666:                     USE IN (THIS.this_oBusinessObject.this_cCursorCabecalho)
2667:                 ENDIF
2668: 
2669:                 THIS.this_oBusinessObject = .NULL.
2670:             ENDIF
2671: 
2672:         CATCH TO loc_oErro
2673:             MsgErro(loc_oErro.Message + CHR(13) + ;
2674:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2675:                     "Procedure: " + loc_oErro.Procedure, ;
2676:                     "Erro em Destroy")
2677:         ENDTRY
2678: 
2679:         DODEFAULT()
2680:     ENDPROC
2681: 
2682: ENDDEFINE
2683: 
2684: *==============================================================================
2685: * TextBoxOperacaoLec_4c - celulas das colunas Operacao (Dopps) e Numero (Numps)
2686: * da grade de FormSigReLec (GradeEncerra do legado SigReLec.SCX).
2687: *
2688: * POR QUE UMA CLASSE, e nao BINDEVENT: a validacao destas celulas mora no Valid
2689: * de GradeEncerra.Column1.Text1 e Column2.Text1 do legado, e BINDEVENT em
2690: * "Valid" de TextBox dentro de Column nao dispara de forma confiavel no VFP9
2691: * (ver classes\TextBoxGridLookup.prg). Por isso os eventos ficam EMBUTIDOS aqui
2692: * e delegam a metodos PUBLIC do form - que eh onde o fluxo de verdade esta
2693: * escrito, linha a linha contra o dump do legado.
2694: *
2695: * NAO decide nada sozinha: a unica informacao que carrega eh this_cCampo
2696: * ("Dopps" ou "Numps"), gravado pelo InstalarCelulasGrade, que eh o que permite
2697: * a MESMA classe desenhar as duas colunas. Toda a regra esta no form.
2698: *
2699: * Os metodos sao chamados por THISFORM.<nome>, com PEMSTATUS antes de cada
2700: * chamada porque o mesmo arquivo eh carregado por probe/harness, que instanciam
2701: * a classe fora do form - sem o guard, a ausencia do metodo estouraria no lugar
2702: * errado. PEMSTATUS so verifica EXISTENCIA, nao escopo, e por isso os metodos do
2703: * form tem de ser PUBLIC (CLAUDE.md #3/#51).
2704: *==============================================================================
2705: DEFINE CLASS TextBoxOperacaoLec_4c AS TextBox
2706: 
2707:     *-- Coluna da grade que esta celula desenha: "Dopps" (operacao) ou "Numps"
2708:     *-- (numero). Gravado por FormSigReLec.InstalarCelulasGrade.
2709:     this_cCampo = "Dopps"
2710: 
2711:     *--------------------------------------------------------------------------
2712:     * Valid - os dois Valid do legado, despachados pelo form conforme a coluna.
2713:     *
2714:     * Retorno .F. mantem o cursor na celula, que eh o "Return 0" do legado.
2715:     *--------------------------------------------------------------------------
2716:     PROCEDURE Valid()
2717:         LOCAL loc_lRetorno
2718: 
2719:         loc_lRetorno = .T.
2720: 
2721:         IF PEMSTATUS(THISFORM, "ValidarCelulaGrade", 5)
2722:             loc_lRetorno = THISFORM.ValidarCelulaGrade(THIS)
2723:         ENDIF
2724: 
2725:         RETURN loc_lRetorno
2726:     ENDPROC
2727: 
2728:     *--------------------------------------------------------------------------
2729:     * KeyPress - F4 abre o browse de selecao de operacao.
2730:     *
2731:     * DESVIO DECLARADO do legado: no SCX o browse abre SO pelo Valid, quando o
2732:     * Seek falha e nao ha numero embutido no que foi digitado. O F4 eh acrescimo
2733:     * de conveniencia do sistema novo (e a convencao do projeto para lookup),
2734:     * apontando para o MESMO funil (AbrirLookupOperacao) - assim ele nunca
2735:     * diverge do caminho do Valid, e a guarda de reentrancia de la vale para as
2736:     * duas entradas.
2737:     *
2738:     * O teste da tecla eh OBRIGATORIO: handler ligado a KeyPress que abre picker
2739:     * sem olhar o par_nKeyCode dispara o dialogo a CADA caractere digitado, e o
2740:     * usuario nao consegue terminar de escrever o codigo (CLAUDE.md #47).
2741:     *
2742:     * So na coluna da operacao - a coluna do numero nao tem lookup no legado.
2743:     *--------------------------------------------------------------------------
2744:     PROCEDURE KeyPress(par_nKeyCode, par_nShiftAltCtrl)
2745:         IF par_nKeyCode = 115 AND UPPER(ALLTRIM(THIS.this_cCampo)) != "NUMPS"
2746:             IF PEMSTATUS(THISFORM, "AbrirLookupOperacao", 5)
2747:                 THISFORM.AbrirLookupOperacao(THIS)
2748:                 NODEFAULT
2749:             ENDIF
2750:         ENDIF
2751:     ENDPROC
2752: 
2753:     *--------------------------------------------------------------------------
2754:     * DblClick - mesma entrada de conveniencia do F4, pelo mouse, sobre o mesmo
2755:     * funil. Tambem so na coluna da operacao.
2756:     *--------------------------------------------------------------------------
2757:     PROCEDURE DblClick()
2758:         IF UPPER(ALLTRIM(THIS.this_cCampo)) != "NUMPS"
2759:             IF PEMSTATUS(THISFORM, "AbrirLookupOperacao", 5)
2760:                 THISFORM.AbrirLookupOperacao(THIS)
2761:             ENDIF
2762:         ENDIF
2763:     ENDPROC
2764: 
2765: ENDDEFINE

