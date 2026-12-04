# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (13)
- [CONTAINER-VISIVEL] TornarControlesVisiveis() NAO filtra containers ocultos: CNT_4C_IMPCHE, CNT_4C_RODAPE, CNT_4C_TRANSA, CNT_4C_PERIODO, CNT_4C_TXT. Estes containers tem Visible=.F. mas serao forcados a Visible=.T. pelo metodo recursivo.
- [GRID-WITH] Bloco WITH que define .RecordSource E acessa .Column dentro do mesmo WITH. Isso causa 'Unknown member COLUMN1' porque colunas nao sao criadas imediatamente dentro de WITH. SOLUCAO: Mover .RecordSource e .ColumnCount para FORA do WITH (usar referencia explicita: que.RecordSource).
- [GRID-HEADER] Header Caption 'Adquirente' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Rede, N.Autorizacao, Valor, Data. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Tipo Trans' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Rede, N.Autorizacao, Valor, Data. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'NSU' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Rede, N.Autorizacao, Valor, Data. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Autorização' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Rede, N.Autorizacao, Valor, Data. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Qtde Parcs' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Rede, N.Autorizacao, Valor, Data. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Hora' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Rede, N.Autorizacao, Valor, Data. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Bandeira' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Rede, N.Autorizacao, Valor, Data. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Cupom' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Rede, N.Autorizacao, Valor, Data. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [GRID-HEADER] Header Caption 'Operação' no codigo migrado NAO foi encontrado no fonte legado. Headers legado encontrados: Rede, N.Autorizacao, Valor, Data. Verificar se o caption foi inventado ou abreviado pelo Claude - deve ser IDENTICO ao legado.
- [LAYOUT-POSITION] Controle 'Command1' (parent: SIG.CntTransa): Top original=17 vs migrado 'cmd_4c_Command1' Top=364 (diff=347px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Command1' (parent: SIG.CntTransa): Left original=365 vs migrado 'cmd_4c_Command1' Left=459 (diff=94px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\operacionais\Formsigmefis.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (2667 linhas total):

*-- Linhas 20 a 40:
20: * fica ausente, nunca com valor fabricado - o erro aparece alto em vez de
21: * gravar dado fiscal errado em silencio). Campos e lookups ficam para as
22: * fases seguintes (5 e 6).
23: *
24: * FASE 5/8: Campos (parte 1/2) - primeiros dois paineis flutuantes.
25: * cnt_4c_ImpChe (impressao de cheque avulso: Banco/Valor/Data + Ok/Encerrar)
26: * e cnt_4c_Rodape (8 linhas do rodape do cupom fiscal, SigFiRod, + Ok) ganham
27: * seus Labels/TextBoxes/Shape/Line e os botoes internos de cada painel.
28: * CarregarRodape (novo metodo do Form) reproduz o "AddCursor +
29: * Requery" do Init legado - a linha unica de SigFiRod e carregada (ou criada
30: * em branco, via sigmefisBO.Inserir, quando ainda nao existe) na abertura do
31: * form, e o Ok do painel grava com sigmefisBO.Atualizar(). cnt_4c_Transa
32: * (periodo), cnt_4c_Reducao e cnt_4c_Txt ficam para a FASE 6/8.
33: *
34: * FASE 6/8: Campos (parte 2/2) - os tres paineis restantes. cnt_4c_Transa
35: * ganha o titulo, a linha divisoria, os dois Shapes decorativos, o botao
36: * Ok (fecha o painel) e o sub-container cnt_4c_Periodo (Label "Periodo :" +
37: * txt_4c_Dt_inicial/txt_4c_Dt_final + "a") que CarregarDados (Fase 4) ja lia
38: * de forma defensiva via PEMSTATUS. Os dois campos digitaveis do painel
39: * ganham o handler de validacao do legado, com o nome canonico do projeto
40: * para quem reproduz um Valid de campo: ValidarDtInicial

*-- Linhas 55 a 115:
55: * (Fase 4) ja usava como "Aguarde Leitura Fiscal..." - a referencia existente
56: * foi renomeada de ".Label1" para ".lbl_4c_Label1" (PILAR 3). Sem lookups
57: * nesta fase: o dump do SIGMEFIS.SCX nao tem nenhuma ocorrencia de
58: * fwBuscaExt/fwBuscaSel/sigacess/CreateObject de busca (conferido em
59: * tasks\task825\sigmefis_form_codigo_fonte.txt - o unico CreateObject do
60: * form inteiro e o fSqlConector da conexao, resolvido na Fase 3).
61: *
62: * FASE 8/8: Consolidacao final. O form OPERACIONAL nao tem CRUD (sem Page1/
63: * Page2, sem Salvar/Cancelar, sem lista de registros), entao os nomes
64: * canonicos de cadastro nao se aplicam - o que a consolidacao fechou foi o que
65: * o legado de fato tem e a migracao havia perdido:
66: *
67: *  1. AjustarAcessoBotoes passou a ser a transcricao COMPLETA do "PROCEDURE
68: *     habilitabotao" legado (296 linhas): espelhamento .Visible = .Enabled (o
69: *     legado ESCONDE o botao sem acesso, nao so desabilita), o DO CASE pelos
70: *     SETE modelos de ECF e a visibilidade do Expulsa Cheque por SigFiMpF.
71: *     Antes havia so metade do primeiro bloco, com Enabled achatado em
72: *     "sempre fChecaAcesso".
73: *  2. A chamada dele saiu de ConfigurarPageFrame para o FIM de
74: *     InicializarForm - no legado "Thisform.HabilitaBotao" e a ultima linha do
75: *     Init, depois do DoDefault, e rodando antes de TornarControlesVisiveis o
76: *     "Visible = .T." em massa apagava as decisoes dele.
77: *  3. sigmefisBO.CarregarParametros reproduz os quatro SqlExecute do Init
78: *     legado (SigCdPam/SigCdPac/SigFiRx/SigCdEmp). As propriedades existiam
79: *     DECLARADAS e nunca eram escritas: PafEcfs valia sempre 0 e metade das
80: *     regras de acesso ficava invertida, sem erro nenhum.
81: *  4. fLerFiscal() - que NAO e hardware, le o SetFiscal.Ini local - virou
82: *     sigmefisBO.CarregarConfiguracaoFiscal, tirando os sete
83: *     "File 'flerfiscal.prg' does not exist" de runtime (regra #13).
84: *  5. sigmefisBO.IdentificarImpressora passou a ser a fonte unica da consulta
85: *     a SigFiMpF (antes duplicada em CmdTransacaoClick).
86: *  6. Guards de ambiente: alias local SigTef ausente passou a avisar em vez de
87: *     estourar Program Error cru, e AbrirFormMigrado ganhou GarantirClasse
88: *     (classe em VARIAVEL nao entra no indice de carga sob demanda).
89: *  7. Integracao: Movimentos > "Administracao da Impressora Fiscal" no
90: *     menu.prg (BAR 183 de popMovimentos) + AbrirFormsigmefis.
91: *==============================================================================
92: DEFINE CLASS Formsigmefis AS FormBase
93: 
94:     Width       = 800
95:     Height      = 600
96:     AutoCenter  = .T.
97:     TitleBar    = 0
98:     BorderStyle = 2
99:     ShowWindow  = 1
100:     WindowType  = 1
101:     ControlBox  = .F.
102:     Closable    = .F.
103:     MaxButton   = .F.
104:     MinButton   = .F.
105:     DataSession = 2
106: 
107:     *-- Equivalente a Thisform.oModem (OLE/MSComm do legado) - sem driver
108:     *-- de porta serial nesta arquitetura, mantido so para os metodos
109:     *-- operacionais que ainda referenciam o parametro (ficam sem efeito
110:     *-- ate existir integracao real de hardware fiscal).
111:     obj_4c_OModem   = .NULL.
112: 
113:     *-- Equivalente a Thisform.cOperacao/NoCaixa/NoFab (estado de sessao
114:     *-- da transacao TEF em andamento, usado por BtnTransacaoClick)
115:     this_cOperacao  = ""

*-- Linhas 124 a 292:
124:     this_lEmValidacao = .F.
125: 
126:     *--------------------------------------------------------------------------
127:     PROCEDURE Init()
128:         RETURN DODEFAULT()
129:     ENDPROC
130: 
131:     *--------------------------------------------------------------------------
132:     PROTECTED PROCEDURE InicializarForm()
133:         LOCAL loc_lSucesso, loc_oErro
134:         loc_lSucesso = .F.
135: 
136:         TRY
137:             THIS.Caption = "Administra" + CHR(231) + CHR(227) + "o da Impressora Fiscal"
138:             THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
139: 
140:             THIS.this_oBusinessObject = CREATEOBJECT("sigmefisBO")
141:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
142:                 THIS.ConfigurarPageFrame()
143:                 THIS.TornarControlesVisiveis(THIS)
144: 
145:                 *-- Carga do rodape e dos parametros do sistema: pulada em
146:                 *-- validacao de UI/modo teste (sem gnConnHandle a consulta nao
147:                 *-- tem como rodar).
148:                 IF TYPE("gb_4c_ValidandoUI") != "L" OR !gb_4c_ValidandoUI
149:                     IF TYPE("gb_4c_ModoTeste") != "L" OR !gb_4c_ModoTeste
150:                         *-- Os quatro SqlExecute do Init legado (SigCdPam,
151:                         *-- SigCdPac, SigFiRx e a UF da empresa) alimentam as
152:                         *-- regras de acesso de AjustarAcessoBotoes.
153:                         THIS.this_oBusinessObject.CarregarParametros()
154: 
155:                         *-- "=fLerFiscal()" do Init legado: modelo da ECF
156:                         *-- configurada, que decide o ramo do DO CASE de
157:                         *-- AjustarAcessoBotoes.
158:                         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
159: 
160:                         THIS.CarregarRodape()
161:                     ENDIF
162:                 ENDIF
163: 
164:                 *-- "Thisform.CmdTrans.Visible = .F." do Init legado: os DOIS
165:                 *-- ramos do IF sobre csSigFiRx escondem o botao (o
166:                 *-- fChecaAcesso('SIGOPPOP') esta COMENTADO no SCX), entao
167:                 *-- Transferencia entre Locais nunca aparece - transcrito como
168:                 *-- esta, sem "corrigir" para o que o nome do botao sugere.
169:                 THIS.cmd_4c_CmdTrans.Visible = .F.
170: 
171:                 *-- Ultima linha do Init legado, depois do DoDefault()
172:                 THIS.AjustarAcessoBotoes()
173: 
174:                 loc_lSucesso = .T.
175:             ELSE
176:                 MsgErro("Erro ao criar Business Object sigmefisBO", "Erro")
177:             ENDIF
178:         CATCH TO loc_oErro
179:             MsgErro(loc_oErro.Message + " LN=" + TRANSFORM(loc_oErro.LineNo) + ;
180:                     " PROC=" + loc_oErro.Procedure, "Erro")
181:         ENDTRY
182: 
183:         RETURN loc_lSucesso
184:     ENDPROC
185: 
186:     *--------------------------------------------------------------------------
187:     * CarregarRodape - "AddCursor('SigFiRod','cIdChaves','crSigFiRod',...)" +
188:     * "Requery" do Init legado: carrega a linha unica de configuracao do
189:     * rodape do cupom fiscal. Se nao existir (EOF do crSigFiRod legado),
190:     * cria a linha em branco - mesma regra do legado ("Select crSigFiRod /
191:     * Go Top / If Eof() / Append Blank / Replace cidchaves With
192:     * fUniqueIds()"), via sigmefisBO.Inserir() (que ja gera a chave quando
193:     * this_cCidChaves esta vazia).
194:     *--------------------------------------------------------------------------
195:     PROTECTED PROCEDURE CarregarRodape()
196:         LOCAL loc_nResultado, loc_lSucesso
197:         loc_lSucesso = .F.
198: 
199:         IF USED("cursor_4c_Rodape")
200:             USE IN cursor_4c_Rodape
201:         ENDIF
202: 
203:         loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigFiRod", "cursor_4c_Rodape")
204: 
205:         IF loc_nResultado >= 0 AND USED("cursor_4c_Rodape") AND !EOF("cursor_4c_Rodape")
206:             loc_lSucesso = THIS.this_oBusinessObject.CarregarDoCursor("cursor_4c_Rodape")
207:         ELSE
208:             loc_lSucesso = THIS.this_oBusinessObject.Inserir()
209:         ENDIF
210: 
211:         IF USED("cursor_4c_Rodape")
212:             USE IN cursor_4c_Rodape
213:         ENDIF
214: 
215:         RETURN loc_lSucesso
216:     ENDPROC
217: 
218:     *--------------------------------------------------------------------------
219:     * ConfigurarPageFrame - Coordenador de layout do form OPERACIONAL.
220:     * O legado nao tem PageFrame (painel flat): este metodo apenas organiza
221:     * a criacao dos containers flutuantes do SCX original.
222:     *--------------------------------------------------------------------------
223:     * AjustarAcessoBotoes NAO entra aqui: no legado, "Thisform.HabilitaBotao" e
224:     * a ULTIMA linha do Init (depois do DoDefault), e ele precisa ter a palavra
225:     * final sobre Visible/Enabled - rodando antes de TornarControlesVisiveis,
226:     * o "Visible = .T." em massa apagaria as decisoes dele. Chamado no fim de
227:     * InicializarForm.
228:     *--------------------------------------------------------------------------
229:     PROTECTED PROCEDURE ConfigurarPageFrame()
230:         THIS.ConfigurarContainersFlutuantes()
231:         THIS.ConfigurarBotoesPrincipais()
232:     ENDPROC
233: 
234:     *--------------------------------------------------------------------------
235:     * ConfigurarContainersFlutuantes - Cria, na posicao/tamanho EXATOS do SCX
236:     * original, os cinco paineis que o legado alterna via Visible (CntImpChe,
237:     * CntRodape, CntTransa, CntReducao, CntTxt). Todos nascem ocultos, como no
238:     * legado, e permanecem vazios nesta fase - conteudo interno (labels,
239:     * textboxes, grid, botoes) e adicionado nas fases 4 a 6.
240:     *--------------------------------------------------------------------------
241:     PROTECTED PROCEDURE ConfigurarContainersFlutuantes()
242:         THIS.ConfigurarContainerImpChe()
243:         THIS.ConfigurarContainerRodape()
244:         THIS.ConfigurarContainerTransa()
245:         THIS.ConfigurarContainerReducao()
246:         THIS.ConfigurarContainerTxt()
247:     ENDPROC
248: 
249:     *--------------------------------------------------------------------------
250:     * cnt_4c_ImpChe - Impressao de cheque avulso (SIG.CntImpChe)
251:     *--------------------------------------------------------------------------
252:     PROTECTED PROCEDURE ConfigurarContainerImpChe()
253:         THIS.AddObject("cnt_4c_ImpChe", "Container")
254:         WITH THIS.cnt_4c_ImpChe
255:             .Top     = 160
256:             .Left    = 183
257:             .Width   = 453
258:             .Height  = 152
259:             .Visible = .F.
260:         ENDWITH
261: 
262:         WITH THIS.cnt_4c_ImpChe
263:             .AddObject("lbl_4c_Titulo", "Label")
264:             WITH .lbl_4c_Titulo
265:                 .Top       = 15
266:                 .Left      = 6
267:                 .AutoSize  = .F.
268:                 .Width     = 255
269:                 .Height    = 17
270:                 .BackStyle = 0
271:                 .Alignment = 0
272:                 .ForeColor = RGB(90, 90, 90)
273:                 .Caption   = "Impress" + CHR(227) + "o de Cheque Avulso"
274:             ENDWITH
275: 
276:             .AddObject("lin_4c_Line1", "Line")
277:             WITH .lin_4c_Line1
278:                 .Top    = 36
279:                 .Left   = 6
280:                 .Width  = 255
281:                 .Height = 0
282:             ENDWITH
283: 
284:             .AddObject("lbl_4c_Banco", "Label")
285:             WITH .lbl_4c_Banco
286:                 .Top       = 64
287:                 .Left      = 58
288:                 .Width     = 46
289:                 .Height    = 17
290:                 .BackStyle = 0
291:                 .Alignment = 0
292:                 .ForeColor = RGB(90, 90, 90)

*-- Linhas 360 a 420:
360:                 .Height  = 100
361:                 .Caption = "\<Ok"
362:             ENDWITH
363:             BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdImpCheOkClick")
364: 
365:             .AddObject("cmd_4c_CmdSair", "CommandButton")
366:             WITH .cmd_4c_CmdSair
367:                 .Top     = 17
368:                 .Left    = 358
369:                 .Width   = 80
370:                 .Height  = 100
371:                 .Caption = "\<Encerrar"
372:             ENDWITH
373:             BINDEVENT(.cmd_4c_CmdSair, "Click", THIS, "CmdImpCheCmdSairClick")
374:         ENDWITH
375:     ENDPROC
376: 
377:     *--------------------------------------------------------------------------
378:     * cnt_4c_Rodape - Cadastro do rodape do cupom fiscal (SIG.CntRodape)
379:     *--------------------------------------------------------------------------
380:     PROTECTED PROCEDURE ConfigurarContainerRodape()
381:         THIS.AddObject("cnt_4c_Rodape", "Container")
382:         WITH THIS.cnt_4c_Rodape
383:             .Top     = 166
384:             .Left    = 239
385:             .Width   = 409
386:             .Height  = 218
387:             .Visible = .F.
388:         ENDWITH
389: 
390:         WITH THIS.cnt_4c_Rodape
391:             .AddObject("lbl_4c_Titulo", "Label")
392:             WITH .lbl_4c_Titulo
393:                 .Top       = 5
394:                 .Left      = 17
395:                 .AutoSize  = .F.
396:                 .Width     = 200
397:                 .Height    = 17
398:                 .BackStyle = 0
399:                 .Alignment = 0
400:                 .ForeColor = RGB(90, 90, 90)
401:                 .Caption   = "Rodap" + CHR(233)
402:             ENDWITH
403: 
404:             .AddObject("txt_4c_Rodape1", "TextBox")
405:             WITH .txt_4c_Rodape1
406:                 .Top       = 20
407:                 .Left      = 16
408:                 .Width     = 290
409:                 .Height    = 23
410:                 .MaxLength = 40
411:                 .Value     = ""
412:             ENDWITH
413: 
414:             .AddObject("txt_4c_Rodape2", "TextBox")
415:             WITH .txt_4c_Rodape2
416:                 .Top       = 44
417:                 .Left      = 16
418:                 .Width     = 290
419:                 .Height    = 23
420:                 .MaxLength = 40

*-- Linhas 497 a 554:
497:                 .Height  = 100
498:                 .Caption = "\<Ok"
499:             ENDWITH
500:             BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdRodapeOkClick")
501:         ENDWITH
502:     ENDPROC
503: 
504:     *--------------------------------------------------------------------------
505:     * cnt_4c_Transa - Transacoes TEF efetuadas (SIG.CntTransa)
506:     * A grade real tem 12 colunas (Valor/Adquirente/Tipo Trans/NSU/
507:     * Autorizacao/Qtde Parcs/Data/Hora/Bandeira/Rede/Cupom/Operacao) -
508:     * essa configuracao vem do metodo SqlDados() do legado, NAO do
509:     * desenho estatico do SCX (que so tinha 4 colunas de placeholder).
510:     * O cursor_4c_Transacoes nasce aqui, ANTES do Grid.ColumnN.ControlSource
511:     * ser atribuido (regra #41), com a MESMA estrutura usada por
512:     * sigmefisBO.BuscarTransacoes().
513:     *--------------------------------------------------------------------------
514:     PROTECTED PROCEDURE ConfigurarContainerTransa()
515:         IF USED("cursor_4c_Transacoes")
516:             USE IN cursor_4c_Transacoes
517:         ENDIF
518: 
519:         *-- SET NULL ON antes de criar o cursor: sigmefisBO.BuscarTransacoes
520:         *-- repovoa via APPEND BLANK + REPLACE a partir de colunas do SQL
521:         *-- Server que podem vir NULL (CLAUDE.md regra de NULL em cursor).
522:         SET NULL ON
523:         CREATE CURSOR cursor_4c_Transacoes ;
524:             (cDopes C(20), cnCupoms C(10), cCupomNvs C(20), cnNsus C(12), ;
525:              cnValors N(12,2), cnDtTrans D, cnHrTrans C(8), cStatus C(3), ;
526:              FPags C(12), lCancel L, CupFis N(1), EmpDopNums C(29), ;
527:              cnIdents C(10), cnMRedes C(8), cTpTrans C(2), cnAutoriza C(6), ;
528:              cnBandeira C(20), cQtdParcs C(10))
529:         INDEX ON cnDtTrans TAG Datas
530:         SET NULL OFF
531: 
532:         THIS.AddObject("cnt_4c_Transa", "Container")
533:         WITH THIS.cnt_4c_Transa
534:             .Top     = 159
535:             .Left    = 126
536:             .Width   = 547
537:             .Height  = 282
538:             .Visible = .F.
539:         ENDWITH
540: 
541:         WITH THIS.cnt_4c_Transa
542:             .AddObject("lbl_4c_Titulo", "Label")
543:             WITH .lbl_4c_Titulo
544:                 .Top       = 10
545:                 .Left      = 10
546:                 .AutoSize  = .F.
547:                 .Width     = 300
548:                 .Height    = 17
549:                 .BackStyle = 0
550:                 .Alignment = 0
551:                 .ForeColor = RGB(90, 90, 90)
552:                 .Caption   = "Transa" + CHR(231) + CHR(245) + "es Efetuadas"
553:             ENDWITH
554: 

*-- Linhas 576 a 704:
576:                 .Height  = 100
577:                 .Caption = "\<Tef"
578:             ENDWITH
579:             BINDEVENT(.cmd_4c_Tef, "Click", THIS, "CmdTefClick")
580: 
581:             .AddObject("shp_4c_Shape1", "Shape")
582:             WITH .shp_4c_Shape1
583:                 .Top    = 12
584:                 .Left   = 449
585:                 .Width  = 90
586:                 .Height = 110
587:             ENDWITH
588: 
589:             .AddObject("cmd_4c_Ok", "CommandButton")
590:             WITH .cmd_4c_Ok
591:                 .Top     = 17
592:                 .Left    = 454
593:                 .Width   = 80
594:                 .Height  = 100
595:                 .Caption = "\<Ok"
596:             ENDWITH
597:             BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdTransaOkClick")
598:         ENDWITH
599: 
600:         *-- Cnt_periodo (SIG.CntTransa.Cnt_periodo) - filtro de datas da grade
601:         THIS.cnt_4c_Transa.AddObject("cnt_4c_Periodo", "Container")
602:         WITH THIS.cnt_4c_Transa.cnt_4c_Periodo
603:             .Top         = 40
604:             .Left        = 11
605:             .Width       = 267
606:             .Height      = 36
607:             .BackStyle   = 0
608:             .BorderWidth = 0
609:             .Visible     = .T.
610:         ENDWITH
611: 
612:         WITH THIS.cnt_4c_Transa.cnt_4c_Periodo
613:             .AddObject("lbl_4c_Label1", "Label")
614:             WITH .lbl_4c_Label1
615:                 .Top       = 9
616:                 .Left      = 11
617:                 .Width     = 58
618:                 .Height    = 15
619:                 .BackStyle = 0
620:                 .Alignment = 0
621:                 .ForeColor = RGB(90, 90, 90)
622:                 .Caption   = "Per" + CHR(237) + "odo : "
623:             ENDWITH
624: 
625:             .AddObject("txt_4c_Dt_inicial", "TextBox")
626:             WITH .txt_4c_Dt_inicial
627:                 .Top    = 6
628:                 .Left   = 73
629:                 .Width  = 80
630:                 .Height = 23
631:                 .Value  = {}
632:             ENDWITH
633:             BINDEVENT(.txt_4c_Dt_inicial, "LostFocus", THIS, "ValidarDtInicial")
634: 
635:             .AddObject("lbl_4c_Label2", "Label")
636:             WITH .lbl_4c_Label2
637:                 .Top       = 9
638:                 .Left      = 158
639:                 .Width     = 15
640:                 .Height    = 15
641:                 .BackStyle = 0
642:                 .Alignment = 0
643:                 .ForeColor = RGB(90, 90, 90)
644:                 .Caption   = "a"
645:             ENDWITH
646: 
647:             .AddObject("txt_4c_Dt_final", "TextBox")
648:             WITH .txt_4c_Dt_final
649:                 .Top    = 6
650:                 .Left   = 170
651:                 .Width  = 80
652:                 .Height = 23
653:                 .Value  = {}
654:             ENDWITH
655:             BINDEVENT(.txt_4c_Dt_final, "LostFocus", THIS, "ValidarDtFinal")
656:         ENDWITH
657: 
658:         THIS.ConfigurarGradeTransacoes()
659:     ENDPROC
660: 
661:     *--------------------------------------------------------------------------
662:     * ConfigurarGradeTransacoes - grd_4c_Dados dentro de cnt_4c_Transa
663:     *--------------------------------------------------------------------------
664:     PROTECTED PROCEDURE ConfigurarGradeTransacoes()
665:         THIS.cnt_4c_Transa.AddObject("grd_4c_Dados", "Grid")
666: 
667:         WITH THIS.cnt_4c_Transa.grd_4c_Dados
668:             .Top         = 85
669:             .Left        = 12
670:             .Width       = 519
671:             .Height      = 150
672:             .ReadOnly     = .T.
673:             .FontSize     = 8
674:             .RecordMark   = .F.
675:             .DeleteMark   = .F.
676:         ENDWITH
677: 
678:         *-- RecordSource e ColumnCount FORA do WITH: dentro do mesmo WITH que
679:         *-- acessa .ColumnN a criacao das colunas ainda nao aconteceu e o VFP9
680:         *-- estoura 'Unknown member COLUMN1' (CLAUDE.md regra #41).
681:         THIS.cnt_4c_Transa.grd_4c_Dados.ColumnCount = 3
682:         THIS.cnt_4c_Transa.grd_4c_Dados.RecordSource = "cursor_4c_Transacoes"
683:         THIS.cnt_4c_Transa.grd_4c_Dados.ColumnCount   = 12
684: 
685:         WITH THIS.cnt_4c_Transa.grd_4c_Dados
686:             .Column1.ControlSource     = "cursor_4c_Transacoes.cnValors"
687:             .Column1.Movable           = .F.
688:             .Column1.Resizable         = .F.
689:             .Column1.Width             = 75
690:             .Column1.Header1.Caption   = "Valor"
691:             .Column1.Header1.Alignment = 2
692: 
693:             .Column2.ControlSource     = "cursor_4c_Transacoes.cnMRedes"
694:             .Column2.Movable           = .F.
695:             .Column2.Resizable         = .F.
696:             .Column2.Width             = 75
697:             .Column2.Header1.Caption   = "Adquirente"
698:             .Column2.Header1.Alignment = 2
699: 
700:             .Column3.ControlSource     = "cursor_4c_Transacoes.cTpTrans"
701:             .Column3.Movable           = .F.
702:             .Column3.Resizable         = .F.
703:             .Column3.Width             = 75
704:             .Column3.Header1.Caption   = "Tipo Trans"

*-- Linhas 780 a 966:
780:     *--------------------------------------------------------------------------
781:     * cnt_4c_Reducao - Confirmacao de Reducao Z (SIG.CntReducao, ocupa o form)
782:     *--------------------------------------------------------------------------
783:     PROTECTED PROCEDURE ConfigurarContainerReducao()
784:         THIS.AddObject("cnt_4c_Reducao", "Container")
785:         WITH THIS.cnt_4c_Reducao
786:             .Top     = 0
787:             .Left    = 0
788:             .Width   = THIS.Width
789:             .Height  = THIS.Height
790:             .Visible = .F.
791:         ENDWITH
792: 
793:         WITH THIS.cnt_4c_Reducao
794:             .AddObject("lbl_4c_Label1", "Label")
795:             WITH .lbl_4c_Label1
796:                 .Top       = 171
797:                 .Left      = 169
798:                 .AutoSize  = .F.
799:                 .WordWrap  = .T.
800:                 .Width     = 461
801:                 .Height    = 257
802:                 .BackStyle = 0
803:                 .Alignment = 0
804:                 .ForeColor = RGB(90, 90, 90)
805:                 .Caption   = "Esta Opera" + CHR(231) + CHR(227) + "o ir" + CHR(225) + " Encerrar as Vendas do Dia. Novas Vendas s" + ;
806:                     CHR(243) + " poder" + CHR(227) + "o ser feitas Amanh" + CHR(227) + "." + SPACE(60) + ;
807:                     "Confirma o Fechamento?"
808:             ENDWITH
809: 
810:             .AddObject("shp_4c_Shape3", "Shape")
811:             WITH .shp_4c_Shape3
812:                 .Top    = 12
813:                 .Left   = 618
814:                 .Width  = 172
815:                 .Height = 110
816:             ENDWITH
817: 
818:             .AddObject("cmd_4c_Ok", "CommandButton")
819:             WITH .cmd_4c_Ok
820:                 .Top     = 17
821:                 .Left    = 623
822:                 .Width   = 80
823:                 .Height  = 100
824:                 .Caption = "\<Ok"
825:             ENDWITH
826:             BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdReducaoOkClick")
827: 
828:             .AddObject("cmd_4c_Cancela", "CommandButton")
829:             WITH .cmd_4c_Cancela
830:                 .Top     = 17
831:                 .Left    = 704
832:                 .Width   = 80
833:                 .Height  = 100
834:                 .Caption = "\<Cancelar"
835:             ENDWITH
836:             BINDEVENT(.cmd_4c_Cancela, "Click", THIS, "CmdReducaoCancelaClick")
837:         ENDWITH
838:     ENDPROC
839: 
840:     *--------------------------------------------------------------------------
841:     * cnt_4c_Txt - Container auxiliar de texto (SIG.CntTxt, ocupa o form)
842:     *--------------------------------------------------------------------------
843:     PROTECTED PROCEDURE ConfigurarContainerTxt()
844:         THIS.AddObject("cnt_4c_Txt", "Container")
845:         WITH THIS.cnt_4c_Txt
846:             .Top     = 0
847:             .Left    = 0
848:             .Width   = THIS.Width
849:             .Height  = THIS.Height
850:             .Visible = .F.
851:         ENDWITH
852: 
853:         WITH THIS.cnt_4c_Txt
854:             .AddObject("lbl_4c_Label1", "Label")
855:             WITH .lbl_4c_Label1
856:                 .Top       = 24
857:                 .Left      = 6
858:                 .AutoSize  = .F.
859:                 .Width     = 524
860:                 .Height    = 22
861:                 .BackStyle = 0
862:                 .Alignment = 0
863:                 .ForeColor = RGB(90, 90, 90)
864:                 .Caption   = ""
865:             ENDWITH
866:         ENDWITH
867:     ENDPROC
868: 
869:     *--------------------------------------------------------------------------
870:     * TornarControlesVisiveis - Torna visiveis os controles diretos do form.
871:     * Os cinco containers flutuantes NAO sao tornados visiveis aqui (o legado
872:     * so os exibe por acao de botao - Fase 7/8), mas seus filhos SAO
873:     * recursivamente preparados para quando o container for aberto.
874:     *--------------------------------------------------------------------------
875:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
876:         LOCAL loc_nI, loc_oObjeto
877: 
878:         IF VARTYPE(par_oContainer) != "O"
879:             RETURN
880:         ENDIF
881: 
882:         FOR loc_nI = 1 TO par_oContainer.ControlCount
883:             loc_oObjeto = par_oContainer.Controls(loc_nI)
884: 
885:             IF VARTYPE(loc_oObjeto) = "O"
886:                 IF INLIST(UPPER(loc_oObjeto.Name), "CNT_4C_IMPCHE", "CNT_4C_RODAPE", ;
887:                         "CNT_4C_TRANSA", "CNT_4C_REDUCAO", "CNT_4C_TXT")
888:                     *-- Container flutuante: nao expor, mas preparar os filhos
889:                     IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
890:                         THIS.TornarControlesVisiveis(loc_oObjeto)
891:                     ENDIF
892:                     LOOP
893:                 ENDIF
894: 
895:                 IF INLIST(UPPER(loc_oObjeto.Name), "CMD_4C_FISLEITURA", "CMD_4C_CADFINALIZA", ;
896:                         "CMD_4C_FINBEMATECH", "CMD_4C_RECUPOM", "CMD_4C_RETEF", ;
897:                         "CMD_4C_EXCNFIS", "CMD_4C_CMDTRANS", "CMD_4C_TRANSACAO")
898:                     *-- Botao que nasce oculto no legado (depende do modelo de
899:                     *-- impressora fiscal configurado) - nao forcar Visible=.T.
900:                     LOOP
901:                 ENDIF
902: 
903:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
904:                     loc_oObjeto.Visible = .T.
905:                 ENDIF
906: 
907:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
908:                     LOCAL loc_nP
909:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
910:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
911:                     ENDFOR
912:                 ENDIF
913: 
914:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
915:                     THIS.TornarControlesVisiveis(loc_oObjeto)
916:                 ENDIF
917:             ENDIF
918:         ENDFOR
919:     ENDPROC
920: 
921:     *--------------------------------------------------------------------------
922:     * KeyPress - replica a tabela de atalhos do SIG.KeyPress legado. Teclas de
923:     * funcao chegam com codigo NEGATIVO no KeyPress de Form (F2=-1 .. F9=-8);
924:     * as combinacoes Ctrl+F2/F3/F5 do legado usam os codigos 95/96/98.
925:     *--------------------------------------------------------------------------
926:     PROCEDURE KeyPress(par_nKeyCode, par_nShiftAltCtrl)
927:         DO CASE
928:             CASE par_nKeyCode = -1 AND THIS.cmd_4c_RelatX.Visible
929:                 NODEFAULT
930:                 THIS.cmd_4c_RelatX.Click()
931: 
932:             CASE par_nKeyCode = -2 AND THIS.cmd_4c_ReducaoZ.Visible
933:                 NODEFAULT
934:                 THIS.cmd_4c_ReducaoZ.Click()
935: 
936:             CASE par_nKeyCode = -3 AND THIS.cmd_4c_RotStatus.Visible
937:                 NODEFAULT
938:                 THIS.cmd_4c_RotStatus.Click()
939: 
940:             CASE par_nKeyCode = -4 AND THIS.cmd_4c_AbreGaveta.Visible
941:                 NODEFAULT
942:                 THIS.cmd_4c_AbreGaveta.Click()
943: 
944:             CASE par_nKeyCode = -5 AND THIS.cmd_4c_ImprChe.Visible
945:                 NODEFAULT
946:                 THIS.cmd_4c_ImprChe.Click()
947: 
948:             CASE par_nKeyCode = -6 AND THIS.cmd_4c_FisLeitura.Visible
949:                 NODEFAULT
950:                 THIS.cmd_4c_FisLeitura.Click()
951: 
952:             CASE par_nKeyCode = -7
953:                 NODEFAULT
954:                 THIS.cmd_4c_Transacao.Click()
955: 
956:             CASE par_nKeyCode = -8 AND THIS.cmd_4c_CmdExpulsa.Visible
957:                 NODEFAULT
958:                 THIS.cmd_4c_CmdExpulsa.Click()
959: 
960:             CASE par_nKeyCode = 95 AND THIS.cmd_4c_ReCupom.Visible
961:                 NODEFAULT
962:                 THIS.cmd_4c_ReCupom.Click()
963: 
964:             CASE par_nKeyCode = 96 AND THIS.cmd_4c_ReTEF.Visible
965:                 NODEFAULT
966:                 THIS.cmd_4c_ReTEF.Click()

*-- Linhas 976 a 1433:
976:     * form no legado, SIG.RelatX .. SIG.EnviaESTOQUE + SIG.Sair). Posicao,
977:     * tamanho e Visible inicial sao EXATOS ao SCX original (layout.json).
978:     *--------------------------------------------------------------------------
979:     PROTECTED PROCEDURE ConfigurarBotoesPrincipais()
980:         THIS.AddObject("cmd_4c_RelatX", "CommandButton")
981:         WITH THIS.cmd_4c_RelatX
982:             .Top = 16
983:             .Left = 165
984:             .Width = 80
985:             .Height = 100
986:             .Caption = "Leitura \<X"
987:             .Visible = .T.
988:         ENDWITH
989:         BINDEVENT(THIS.cmd_4c_RelatX, "Click", THIS, "CmdRelatXClick")
990: 
991:         THIS.AddObject("cmd_4c_ReducaoZ", "CommandButton")
992:         WITH THIS.cmd_4c_ReducaoZ
993:             .Top = 16
994:             .Left = 263
995:             .Width = 80
996:             .Height = 100
997:             .Caption = "Redu" + CHR(231) + CHR(227) + "o \<Z"
998:             .Visible = .T.
999:         ENDWITH
1000:         BINDEVENT(THIS.cmd_4c_ReducaoZ, "Click", THIS, "CmdReducaoZClick")
1001: 
1002:         THIS.AddObject("cmd_4c_RotStatus", "CommandButton")
1003:         WITH THIS.cmd_4c_RotStatus
1004:             .Top = 16
1005:             .Left = 67
1006:             .Width = 80
1007:             .Height = 100
1008:             .Caption = "<F4>\<Status"
1009:             .Visible = .T.
1010:         ENDWITH
1011:         BINDEVENT(THIS.cmd_4c_RotStatus, "Click", THIS, "CmdRotStatusClick")
1012: 
1013:         THIS.AddObject("cmd_4c_AdiHora", "CommandButton")
1014:         WITH THIS.cmd_4c_AdiHora
1015:             .Top = 364
1016:             .Left = 557
1017:             .Width = 80
1018:             .Height = 100
1019:             .Caption = "Adianta U\<ma Hora"
1020:             .Visible = .T.
1021:         ENDWITH
1022:         BINDEVENT(THIS.cmd_4c_AdiHora, "Click", THIS, "CmdAdiHoraClick")
1023: 
1024:         THIS.AddObject("cmd_4c_AtraHora", "CommandButton")
1025:         WITH THIS.cmd_4c_AtraHora
1026:             .Top = 132
1027:             .Left = 361
1028:             .Width = 80
1029:             .Height = 100
1030:             .Caption = "A\<trasa Uma Hora"
1031:             .Visible = .T.
1032:         ENDWITH
1033:         BINDEVENT(THIS.cmd_4c_AtraHora, "Click", THIS, "CmdAtraHoraClick")
1034: 
1035:         THIS.AddObject("cmd_4c_VendaCancel", "CommandButton")
1036:         WITH THIS.cmd_4c_VendaCancel
1037:             .Top = 248
1038:             .Left = 67
1039:             .Width = 80
1040:             .Height = 100
1041:             .Caption = "\<Cancela Venda"
1042:             .Visible = .T.
1043:         ENDWITH
1044:         BINDEVENT(THIS.cmd_4c_VendaCancel, "Click", THIS, "CmdVendaCancelClick")
1045: 
1046:         THIS.AddObject("cmd_4c_FisOper", "CommandButton")
1047:         WITH THIS.cmd_4c_FisOper
1048:             .Top = 364
1049:             .Left = 67
1050:             .Width = 80
1051:             .Height = 100
1052:             .Caption = "Programa \<Operador"
1053:             .Visible = .T.
1054:         ENDWITH
1055:         BINDEVENT(THIS.cmd_4c_FisOper, "Click", THIS, "CmdFisOperClick")
1056: 
1057:         THIS.AddObject("cmd_4c_SigFiNv", "CommandButton")
1058:         WITH THIS.cmd_4c_SigFiNv
1059:             .Top = 132
1060:             .Left = 557
1061:             .Width = 80
1062:             .Height = 100
1063:             .Caption = "\<Finaliza Venda Incompleta"
1064:             .Visible = .T.
1065:         ENDWITH
1066:         BINDEVENT(THIS.cmd_4c_SigFiNv, "Click", THIS, "CmdSigFiNvClick")
1067: 
1068:         THIS.AddObject("cmd_4c_Rodape", "CommandButton")
1069:         WITH THIS.cmd_4c_Rodape
1070:             .Top = 479
1071:             .Left = 67
1072:             .Width = 80
1073:             .Height = 100
1074:             .Caption = "Cadastro de \<Rodap" + CHR(233)
1075:             .Visible = .T.
1076:         ENDWITH
1077:         BINDEVENT(THIS.cmd_4c_Rodape, "Click", THIS, "CmdRodapeClick")
1078: 
1079:         THIS.AddObject("cmd_4c_FisLeitura", "CommandButton")
1080:         WITH THIS.cmd_4c_FisLeitura
1081:             .Top = 132
1082:             .Left = 652
1083:             .Width = 80
1084:             .Height = 100
1085:             .Caption = "<F7>\<Leitura Mem" + CHR(243) + "ria Fiscal"
1086:             .Visible = .F.
1087:         ENDWITH
1088:         BINDEVENT(THIS.cmd_4c_FisLeitura, "Click", THIS, "CmdFisLeituraClick")
1089: 
1090:         THIS.AddObject("cmd_4c_CadFinaliza", "CommandButton")
1091:         WITH THIS.cmd_4c_CadFinaliza
1092:             .Top = 479
1093:             .Left = 263
1094:             .Width = 80
1095:             .Height = 100
1096:             .Caption = "C\<adastro Finalizadoras"
1097:             .Visible = .F.
1098:         ENDWITH
1099:         BINDEVENT(THIS.cmd_4c_CadFinaliza, "Click", THIS, "CmdCadFinalizaClick")
1100: 
1101:         THIS.AddObject("cmd_4c_FinalCupVinc", "CommandButton")
1102:         WITH THIS.cmd_4c_FinalCupVinc
1103:             .Top = 248
1104:             .Left = 165
1105:             .Width = 80
1106:             .Height = 100
1107:             .Caption = "Finaliza C\<upom Vinculado"
1108:             .Visible = .T.
1109:         ENDWITH
1110:         BINDEVENT(THIS.cmd_4c_FinalCupVinc, "Click", THIS, "CmdFinalCupVincClick")
1111: 
1112:         THIS.AddObject("cmd_4c_FechaCupom", "CommandButton")
1113:         WITH THIS.cmd_4c_FechaCupom
1114:             .Top = 248
1115:             .Left = 263
1116:             .Width = 80
1117:             .Height = 100
1118:             .Caption = "F\<echa Cupom "
1119:             .Visible = .T.
1120:         ENDWITH
1121:         BINDEVENT(THIS.cmd_4c_FechaCupom, "Click", THIS, "CmdFechaCupomClick")
1122: 
1123:         THIS.AddObject("cmd_4c_AbreGaveta", "CommandButton")
1124:         WITH THIS.cmd_4c_AbreGaveta
1125:             .Top = 248
1126:             .Left = 557
1127:             .Width = 80
1128:             .Height = 100
1129:             .Caption = "<F5>Abre \<Gaveta"
1130:             .Visible = .T.
1131:         ENDWITH
1132:         BINDEVENT(THIS.cmd_4c_AbreGaveta, "Click", THIS, "CmdAbreGavetaClick")
1133: 
1134:         THIS.AddObject("cmd_4c_ImprChe", "CommandButton")
1135:         WITH THIS.cmd_4c_ImprChe
1136:             .Top = 364
1137:             .Left = 263
1138:             .Width = 80
1139:             .Height = 100
1140:             .Caption = "<F6>Imprime C\<hq"
1141:             .Visible = .T.
1142:         ENDWITH
1143:         BINDEVENT(THIS.cmd_4c_ImprChe, "Click", THIS, "CmdImprCheClick")
1144: 
1145:         THIS.AddObject("cmd_4c_FinBematech", "CommandButton")
1146:         WITH THIS.cmd_4c_FinBematech
1147:             .Top = 479
1148:             .Left = 165
1149:             .Width = 80
1150:             .Height = 100
1151:             .Caption = "F\<inalizadora BEMATECH"
1152:             .Visible = .F.
1153:         ENDWITH
1154:         BINDEVENT(THIS.cmd_4c_FinBematech, "Click", THIS, "CmdFinBematechClick")
1155: 
1156:         THIS.AddObject("cmd_4c_CmdExpulsa", "CommandButton")
1157:         WITH THIS.cmd_4c_CmdExpulsa
1158:             .Top = 364
1159:             .Left = 165
1160:             .Width = 80
1161:             .Height = 100
1162:             .Caption = "<F9> Expulsa Cheque"
1163:             .Visible = .T.
1164:         ENDWITH
1165:         BINDEVENT(THIS.cmd_4c_CmdExpulsa, "Click", THIS, "CmdExpulsarChequeClick")
1166: 
1167:         THIS.AddObject("cmd_4c_ReCupom", "CommandButton")
1168:         WITH THIS.cmd_4c_ReCupom
1169:             .Top = 248
1170:             .Left = 361
1171:             .Width = 80
1172:             .Height = 100
1173:             .Caption = "<Crt+F2> Cupom A\<dicional"
1174:             .Visible = .F.
1175:         ENDWITH
1176:         BINDEVENT(THIS.cmd_4c_ReCupom, "Click", THIS, "CmdReCupomClick")
1177: 
1178:         THIS.AddObject("cmd_4c_ReTEF", "CommandButton")
1179:         WITH THIS.cmd_4c_ReTEF
1180:             .Top = 16
1181:             .Left = 557
1182:             .Width = 80
1183:             .Height = 100
1184:             .Caption = "<Crt+F3> Reimp TEF"
1185:             .Visible = .F.
1186:         ENDWITH
1187:         BINDEVENT(THIS.cmd_4c_ReTEF, "Click", THIS, "CmdReTEFClick")
1188: 
1189:         THIS.AddObject("cmd_4c_ExcNFis", "CommandButton")
1190:         WITH THIS.cmd_4c_ExcNFis
1191:             .Top = 132
1192:             .Left = 459
1193:             .Width = 80
1194:             .Height = 100
1195:             .Caption = "<Crt+F5> Canc Comp N Fiscal"
1196:             .Visible = .F.
1197:         ENDWITH
1198:         BINDEVENT(THIS.cmd_4c_ExcNFis, "Click", THIS, "CmdExcNFisClick")
1199: 
1200:         THIS.AddObject("cmd_4c_CmdTrans", "CommandButton")
1201:         WITH THIS.cmd_4c_CmdTrans
1202:             .Top = 248
1203:             .Left = 459
1204:             .Width = 80
1205:             .Height = 100
1206:             .Caption = "T\<ransfer" + CHR(234) + "ncia entre Locais"
1207:             .Visible = .F.
1208:         ENDWITH
1209:         BINDEVENT(THIS.cmd_4c_CmdTrans, "Click", THIS, "CmdTransferenciaLocaisClick")
1210: 
1211:         THIS.AddObject("cmd_4c_Command1", "CommandButton")
1212:         WITH THIS.cmd_4c_Command1
1213:             .Top = 364
1214:             .Left = 459
1215:             .Width = 80
1216:             .Height = 100
1217:             .Caption = "Verifica \<PinPad"
1218:             .Visible = .T.
1219:         ENDWITH
1220:         BINDEVENT(THIS.cmd_4c_Command1, "Click", THIS, "CmdVerificarPinPadClick")
1221: 
1222:         THIS.AddObject("cmd_4c_CmdCupom", "CommandButton")
1223:         WITH THIS.cmd_4c_CmdCupom
1224:             .Top = 132
1225:             .Left = 165
1226:             .Width = 80
1227:             .Height = 100
1228:             .Caption = "\<Visualiza" + CHR(231) + CHR(227) + "o de Cupom"
1229:             .Visible = .T.
1230:         ENDWITH
1231:         BINDEVENT(THIS.cmd_4c_CmdCupom, "Click", THIS, "CmdVisualizarCupomClick")
1232: 
1233:         THIS.AddObject("cmd_4c_Command2", "CommandButton")
1234:         WITH THIS.cmd_4c_Command2
1235:             .Top = 248
1236:             .Left = 653
1237:             .Width = 80
1238:             .Height = 100
1239:             .Caption = "\<Inicializa Movimento"
1240:             .Visible = .T.
1241:         ENDWITH
1242:         BINDEVENT(THIS.cmd_4c_Command2, "Click", THIS, "CmdInicializarMovimentoClick")
1243: 
1244:         THIS.AddObject("cmd_4c_Command3", "CommandButton")
1245:         WITH THIS.cmd_4c_Command3
1246:             .Top = 364
1247:             .Left = 361
1248:             .Width = 80
1249:             .Height = 100
1250:             .Caption = "\<RFD"
1251:             .Visible = .T.
1252:         ENDWITH
1253:         BINDEVENT(THIS.cmd_4c_Command3, "Click", THIS, "CmdRfdClick")
1254: 
1255:         THIS.AddObject("cmd_4c_Command4", "CommandButton")
1256:         WITH THIS.cmd_4c_Command4
1257:             .Top = 364
1258:             .Left = 654
1259:             .Width = 80
1260:             .Height = 100
1261:             .Caption = "Cadastro de RFD"
1262:             .Visible = .T.
1263:         ENDWITH
1264:         BINDEVENT(THIS.cmd_4c_Command4, "Click", THIS, "CmdCadastroRfdClick")
1265: 
1266:         THIS.AddObject("cmd_4c_Command5", "CommandButton")
1267:         WITH THIS.cmd_4c_Command5
1268:             .Top = 132
1269:             .Left = 67
1270:             .Width = 80
1271:             .Height = 100
1272:             .Caption = "\<MFD - TDM Cotepe52"
1273:             .Visible = .T.
1274:         ENDWITH
1275:         BINDEVENT(THIS.cmd_4c_Command5, "Click", THIS, "CmdMfdCotepe52Click")
1276: 
1277:         THIS.AddObject("cmd_4c_Sair", "CommandButton")
1278:         WITH THIS.cmd_4c_Sair
1279:             .Top = 17
1280:             .Left = 706
1281:             .Width = 75
1282:             .Height = 75
1283:             .Caption = "\<Encerrar"
1284:             .Visible = .T.
1285:         ENDWITH
1286:         BINDEVENT(THIS.cmd_4c_Sair, "Click", THIS, "CmdSairClick")
1287: 
1288:         THIS.AddObject("cmd_4c_Command6", "CommandButton")
1289:         WITH THIS.cmd_4c_Command6
1290:             .Top = 479
1291:             .Left = 557
1292:             .Width = 80
1293:             .Height = 100
1294:             .Caption = "Cadastro Tributos"
1295:             .Visible = .T.
1296:         ENDWITH
1297:         BINDEVENT(THIS.cmd_4c_Command6, "Click", THIS, "CmdCadastroTributosClick")
1298: 
1299:         THIS.AddObject("cmd_4c_Command7", "CommandButton")
1300:         WITH THIS.cmd_4c_Command7
1301:             .Top = 479
1302:             .Left = 361
1303:             .Width = 80
1304:             .Height = 100
1305:             .Caption = "Cadastro Forma Pagto"
1306:             .Visible = .T.
1307:         ENDWITH
1308:         BINDEVENT(THIS.cmd_4c_Command7, "Click", THIS, "CmdCadastroFormaPagtoClick")
1309: 
1310:         THIS.AddObject("cmd_4c_Command8", "CommandButton")
1311:         WITH THIS.cmd_4c_Command8
1312:             .Top = 479
1313:             .Left = 654
1314:             .Width = 80
1315:             .Height = 100
1316:             .Caption = "Cadastro N" + CHR(227) + "o Fiscal"
1317:             .Visible = .T.
1318:         ENDWITH
1319:         BINDEVENT(THIS.cmd_4c_Command8, "Click", THIS, "CmdCadastroNaoFiscalClick")
1320: 
1321:         THIS.AddObject("cmd_4c_CmdRelGer", "CommandButton")
1322:         WITH THIS.cmd_4c_CmdRelGer
1323:             .Top = 479
1324:             .Left = 459
1325:             .Width = 80
1326:             .Height = 100
1327:             .Caption = "Cadastro Rel Gerencial"
1328:             .Visible = .T.
1329:         ENDWITH
1330:         BINDEVENT(THIS.cmd_4c_CmdRelGer, "Click", THIS, "CmdCadastroRelGerencialClick")
1331: 
1332:         THIS.AddObject("cmd_4c_Transacao", "CommandButton")
1333:         WITH THIS.cmd_4c_Transacao
1334:             .Top = 16
1335:             .Left = 460
1336:             .Width = 80
1337:             .Height = 100
1338:             .Caption = "<F8>\<Transa" + CHR(231) + CHR(245) + "es Efetuadas"
1339:             .Visible = .F.
1340:         ENDWITH
1341:         BINDEVENT(THIS.cmd_4c_Transacao, "Click", THIS, "CmdTransacaoClick")
1342: 
1343:         THIS.AddObject("cmd_4c_Command10", "CommandButton")
1344:         WITH THIS.cmd_4c_Command10
1345:             .Top = 16
1346:             .Left = 362
1347:             .Width = 80
1348:             .Height = 100
1349:             .Caption = "Comandos ADM TEF"
1350:             .Visible = .T.
1351:         ENDWITH
1352:         BINDEVENT(THIS.cmd_4c_Command10, "Click", THIS, "CmdComandosAdmTefClick")
1353: 
1354:         THIS.AddObject("cmd_4c_EnviaESTOQUE", "CommandButton")
1355:         WITH THIS.cmd_4c_EnviaESTOQUE
1356:             .Top = 132
1357:             .Left = 265
1358:             .Width = 80
1359:             .Height = 100
1360:             .Caption = "Gerar XML ao FISCO - ESTOQUE"
1361:             .Visible = .T.
1362:         ENDWITH
1363:         BINDEVENT(THIS.cmd_4c_EnviaESTOQUE, "Click", THIS, "CmdEnviaEstoqueClick")
1364:     ENDPROC
1365: 
1366:     *--------------------------------------------------------------------------
1367:     * AjustarAcessoBotoes - transcricao do "PROCEDURE habilitabotao" do legado
1368:     * (296 linhas do SCX), que o legado chama no FIM do Init e de novo a cada
1369:     * fechamento de painel flutuante.
1370:     *
1371:     * Tres partes, e todas as tres sao regra - a migracao anterior so tinha a
1372:     * primeira metade da primeira:
1373:     *
1374:     *   1. bloco "With Thisform": Enabled por fChecaAcesso + PafEcfs, e o
1375:     *      ESPELHAMENTO .Visible = .Enabled. O legado ESCONDE o botao sem
1376:     *      acesso, nao apenas o desabilita - sem o espelhamento a tela mostra
1377:     *      uma grade de botoes cinza que o legado nunca exibiu (PILAR 1).
1378:     *   2. DO CASE pelo MODELO da ECF configurada (crSigFiFis.Imps): cada
1379:     *      marca expoe um conjunto DIFERENTE de botoes. Achatar isso em
1380:     *      "sempre fChecaAcesso" (como estava) mostra, por exemplo, Imprime
1381:     *      Cheque em impressora que nao imprime cheque.
1382:     *   3. visibilidade do Expulsa Cheque pela coluna Pertos de SigFiMpF.
1383:     *
1384:     * As condicoes que CERCAM cada regra fazem parte dela (CLAUDE.md #21b):
1385:     * "and crSigCdPac.PafEcfs<>1" aparece em alguns ramos e NAO em outros, de
1386:     * proposito - transcrito ramo a ramo, sem uniformizar.
1387:     *
1388:     * fChecaAcesso() resolve para a funcao real de Framework\sigacess.PRG
1389:     * (consulta SigCdAcu no banco), nao para o stub de utils\functions.prg -
1390:     * por isso o guard de modo teste/validacao de UI no topo: sem conexao a
1391:     * chamada pendura dentro do CREATEOBJECT do form.
1392:     *--------------------------------------------------------------------------
1393:     PROTECTED PROCEDURE AjustarAcessoBotoes()
1394:         LOCAL loc_oBO, loc_nPafEcfs, loc_cImps, loc_lCmdCupom, loc_lSemImpressora
1395:         LOCAL lnNoFabr
1396: 
1397:         *-- Em validacao de UI / modo teste nao ha conexao: as 27 chamadas a
1398:         *-- fChecaAcesso penduram o processo. A tela fica com a visibilidade de
1399:         *-- projeto do SCX, que e o que a validacao visual precisa conferir.
1400:         IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
1401:                 (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
1402:             RETURN
1403:         ENDIF
1404: 
1405:         loc_oBO      = THIS.this_oBusinessObject
1406:         loc_nPafEcfs = NVL(loc_oBO.this_nPafEcfs, 0)
1407:         loc_cImps    = UPPER(ALLTRIM(NVL(loc_oBO.this_cImpressora, "")))
1408: 
1409:         *-- "Not InList(CrSigFiFis.Imps,'S/IMPRESSORA',' ')" do legado
1410:         loc_lSemImpressora = EMPTY(loc_cImps) OR loc_cImps == "S/IMPRESSORA"
1411: 
1412:         *======================================================================
1413:         * 1. bloco "With Thisform" do habilitabotao
1414:         *======================================================================
1415:         WITH THIS
1416:             .cmd_4c_RelatX.Enabled       = fChecaAcesso("RELATX")
1417:             .cmd_4c_RelatX.Visible       = .cmd_4c_RelatX.Enabled
1418: 
1419:             .cmd_4c_ReducaoZ.Enabled     = fChecaAcesso("REDUCAOZ")
1420:             .cmd_4c_ReducaoZ.Visible     = .cmd_4c_ReducaoZ.Enabled
1421: 
1422:             .cmd_4c_RotStatus.Enabled    = fChecaAcesso("ROTSTATUS")
1423:             .cmd_4c_RotStatus.Visible    = .cmd_4c_RotStatus.Enabled
1424: 
1425:             .cmd_4c_AdiHora.Enabled      = fChecaAcesso("ADIHORA") AND loc_nPafEcfs <> 1
1426:             .cmd_4c_AdiHora.Visible      = .cmd_4c_AdiHora.Enabled
1427: 
1428:             .cmd_4c_AtraHora.Enabled     = fChecaAcesso("ATRAHORA") AND loc_nPafEcfs <> 1
1429:             .cmd_4c_AtraHora.Visible     = .cmd_4c_AtraHora.Enabled
1430: 
1431:             .cmd_4c_VendaCancel.Enabled  = fChecaAcesso("VENDACANCEL") AND loc_nPafEcfs <> 1
1432:             .cmd_4c_VendaCancel.Visible  = .cmd_4c_VendaCancel.Enabled
1433: 

*-- Linhas 1447 a 1468:
1447: 
1448:             *-- CmdCupom nasce oculto e so o DO CASE o expoe, e so quando a ECF
1449:             *-- identificada em SigFiMpF tem MFD (ImpMfds = 1)
1450:             .cmd_4c_CmdCupom.Visible     = .F.
1451: 
1452:             .cmd_4c_Command1.Enabled     = (loc_nPafEcfs <> 1)
1453:             .cmd_4c_Command1.Visible     = .cmd_4c_Command1.Enabled
1454: 
1455:             .cmd_4c_Command2.Visible     = .F.
1456: 
1457:             .cmd_4c_Command3.Enabled     = fChecaAcesso("SIGPROEF", "RFD") AND loc_nPafEcfs <> 1
1458:             .cmd_4c_Command3.Visible     = .cmd_4c_Command3.Enabled
1459: 
1460:             .cmd_4c_Command4.Enabled     = (loc_nPafEcfs <> 1)
1461:             .cmd_4c_Command4.Visible     = .cmd_4c_Command4.Enabled
1462: 
1463:             .cmd_4c_Command5.Visible     = .F.
1464:             .cmd_4c_Command6.Visible     = .F.
1465:             .cmd_4c_Command7.Visible     = .F.
1466:             .cmd_4c_Command8.Visible     = .F.
1467:             .cmd_4c_CmdRelGer.Visible    = .F.
1468: 

*-- Linhas 1729 a 1873:
1729:     * tentativa real de navegar) - e a constatacao de uma dependencia de
1730:     * outro modulo que esta fora do escopo desta migracao.
1731:     *--------------------------------------------------------------------------
1732:     PROTECTED PROCEDURE AbrirFormIndisponivel(par_cDescricao)
1733:         MsgAviso(par_cDescricao + " ainda n" + CHR(227) + "o foi migrado para o novo sistema.", ;
1734:             "Indispon" + CHR(237) + "vel")
1735:     ENDPROC
1736: 
1737:     *--------------------------------------------------------------------------
1738:     * AbrirFormMigrado - navega para um form OPERACIONAL ja migrado (mesma
1739:     * tentativa real que o "Do Form X" do legado fazia).
1740:     *--------------------------------------------------------------------------
1741:     PROTECTED PROCEDURE AbrirFormMigrado(par_cClasse, par_cDescricao)
1742:         LOCAL loc_oForm, loc_oErro, loc_cMotivo
1743:         loc_oForm   = .NULL.
1744:         loc_cMotivo = ""
1745: 
1746:         TRY
1747:             *-- A classe vem em VARIAVEL, entao o indice de carga sob demanda
1748:             *-- NAO a enxerga como dependencia deste form: sem o GarantirClasse
1749:             *-- o CREATEOBJECT estoura "Class definition <X> is not found"
1750:             *-- (config.prg - carga sob demanda).
1751:             GarantirClasse(par_cClasse)
1752:             loc_oForm = CREATEOBJECT(par_cClasse)
1753:         CATCH TO loc_oErro
1754:             loc_oForm   = .NULL.
1755:             loc_cMotivo = loc_oErro.Message
1756:         ENDTRY
1757: 
1758:         *-- Show() FORA do TRY: form modal bloqueia dentro da chamada e, com o
1759:         *-- Show dentro do bloco, qualquer erro de runtime da tela cairia no
1760:         *-- CATCH e derrubaria a referencia local (CLAUDE.md regra #29).
1761:         IF VARTYPE(loc_oForm) = "O"
1762:             loc_oForm.Show()
1763:         ELSE
1764:             *-- CATCH nunca silencioso (CLAUDE.md regra #9): o motivo real vai
1765:             *-- junto do aviso, senao a causa da falha fica invisivel.
1766:             MsgAviso("N" + CHR(227) + "o foi poss" + CHR(237) + "vel abrir " + par_cDescricao + "." + ;
1767:                 IIF(EMPTY(loc_cMotivo), "", CHR(13) + loc_cMotivo), "Aviso")
1768:         ENDIF
1769:     ENDPROC
1770: 
1771:     *--------------------------------------------------------------------------
1772:     * CmdRelatXClick - Leitura X (SIG.RelatX.Click).
1773:     *
1774:     * O fLerFiscal() do legado (leitura do SetFiscal.Ini) esta portado em
1775:     * sigmefisBO.CarregarConfiguracaoFiscal. Ja RotStatus()/RelatX() sao
1776:     * rotinas de PROTOCOLO da impressora fiscal (porta serial) e nao existem no
1777:     * acervo portado (regra #27: funcao de HARDWARE fica AUSENTE de proposito,
1778:     * nunca com valor fabricado).
1779:     *--------------------------------------------------------------------------
1780:     PROCEDURE CmdRelatXClick()
1781:         LOCAL lnNoFabr, loc_cSenha, loc_nResultado, loc_tDTime, loc_cVerStatus
1782: 
1783:         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
1784: 
1785:         lnNoFabr = LeituraFab(THIS.obj_4c_OModem)
1786: 
1787:         IF TYPE("lnNoFabr") = "C"
1788:             loc_cSenha = fDecriptografar(ALLTRIM(lnNoFabr))
1789:             IF EMPTY(loc_cSenha)
1790:                 MsgErro("Impressora Fiscal N" + CHR(227) + "o Retornou o N" + CHR(250) + "mero de Fabrica" + CHR(231) + CHR(227) + "o!!" + CHR(13) + ;
1791:                     "Retorno: " + loc_cSenha, "Erro")
1792:                 RETURN
1793:             ENDIF
1794: 
1795:             loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigFiMpF WHERE cImpFabs = " + EscaparSQL(loc_cSenha), "cursor_4c_SigFiMpF")
1796:             IF loc_nResultado < 0 OR EOF("cursor_4c_SigFiMpF")
1797:                 MsgErro("Impressora Fiscal Inv" + CHR(225) + "lida Para Esta Loja !!" + CHR(13) + ;
1798:                     "Fabrica" + CHR(231) + CHR(227) + "o: " + loc_cSenha, "Erro")
1799:                 RETURN
1800:             ENDIF
1801: 
1802:             IF EMPTY(cursor_4c_SigFiMpF.cnCaixas)
1803:                 MsgAviso('Cadastro de Fabrica' + CHR(231) + CHR(227) + 'o com "NSEQ" Inv' + CHR(225) + 'lido !!')
1804:                 RETURN
1805:             ELSE
1806:                 WAIT WINDOW "Aguarde Leitura X !!" NOWAIT NOCLEAR
1807:                 RelatX(THIS.obj_4c_OModem, cursor_4c_SigFiMpF.cnCaixas)
1808:                 IF !(USED("crSigFiFis") AND crSigFiFis.Imps = "EPSON")
1809:                     loc_tDTime = DATETIME()
1810:                     DO WHILE DATETIME() - loc_tDTime <= 30 AND USED("crSigFiFis")
1811:                         loc_cVerStatus = RotStatus(1, THIS.obj_4c_OModem)
1812:                         IF TYPE("loc_cVerStatus") <> "L"
1813:                             IF (SUBSTR(loc_cVerStatus, 1, 1) = "L" AND INLIST(crSigFiFis.Imps, "DATAREGIS", "NDATAREGIS")) OR ;
1814:                                (UPPER(loc_cVerStatus) = "IMPRESSORA OK" AND INLIST(crSigFiFis.Imps, "BEMATECH", "BEMA8501")) OR ;
1815:                                INLIST(crSigFiFis.Imps, "SWEDA", "NSWEDA") OR crSigFiFis.Imps = "DARUMA"
1816:                                 CLEAR TYPEAHEAD
1817:                                 EXIT
1818:                             ENDIF
1819:                         ENDIF
1820:                     ENDDO
1821:                 ENDIF
1822:                 WAIT CLEAR
1823:             ENDIF
1824:         ELSE
1825:             MsgErro("Leitura do No. Fabrica" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lido !!, Tente Novamente ", "Erro")
1826:         ENDIF
1827:     ENDPROC
1828: 
1829:     *--------------------------------------------------------------------------
1830:     * CmdReducaoZClick - Reducao Z (SIG.ReducaoZ.Click). ReducaoZ()/RotStatus()/
1831:     * LeituraFab() sao hardware (regra #27 - ausentes de proposito).
1832:     *--------------------------------------------------------------------------
1833:     PROCEDURE CmdReducaoZClick()
1834:         LOCAL loc_cQuery, lnNoFabr, loc_cVerStatus, loc_lReducaoZ, loc_cDate, loc_cBemafi32, loc_nPos
1835: 
1836:         loc_cQuery = "SELECT a.Estas, b.nCotepe52s, a.pplinha1s FROM SigCdEmp a " + ;
1837:             "INNER JOIN SigCdUfs b ON a.Estas = b.estados WHERE cEmps = " + ;
1838:             EscaparSQL(go_4c_Sistema.cCodEmpresa)
1839:         SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TmpEmp")
1840: 
1841:         IF !MsgConfirma("Confirma a REDU" + CHR(199) + CHR(195) + "O FISCAL")
1842:             RETURN
1843:         ENDIF
1844: 
1845:         lnNoFabr = LeituraFab(THIS.obj_4c_OModem)
1846:         IF TYPE("lnNoFabr") = "C" AND !EMPTY(lnNoFabr)
1847:             SQLEXEC(gnConnHandle, "SELECT * FROM SigFiMpF WHERE cImpFabs = " + ;
1848:                 EscaparSQL(fDecriptografar(ALLTRIM(lnNoFabr))), "cursor_4c_SigFiMpF")
1849:             IF EOF("cursor_4c_SigFiMpF")
1850:                 MsgErro("Impressora Fiscal Inv" + CHR(225) + "lida para esta Loja !!", "Erro")
1851:                 RETURN
1852:             ENDIF
1853: 
1854:             SQLEXEC(gnConnHandle, "SELECT * FROM SigFiMpM WHERE cModelos = " + ;
1855:                 EscaparSQL(cursor_4c_SigFiMpF.cModelos), "cursor_4c_TmpImpM")
1856: 
1857:             IF cursor_4c_TmpImpM.cMarcas = "BEMATECH" AND cursor_4c_SigFiMpF.ImpMFDs = 1
1858:                 IF FILE("C:\Windows\System32\BemaFI32.ini")
1859:                     loc_cBemafi32 = FILETOSTR("C:\Windows\System32\BemaFI32.ini")
1860:                     loc_nPos = AT("Impressora=", loc_cBemafi32)
1861:                     IF !(SUBSTR(loc_cBemafi32, loc_nPos + 11, 1) = "1")
1862:                         MsgErro("Tipo da Impresora Inv" + CHR(225) + "lido !!!", "Erro")
1863:                         RETURN
1864:                     ENDIF
1865:                     IF cursor_4c_TmpEmp.nCotepe52s = 1
1866:                         loc_nPos = AT("UF=", loc_cBemafi32)
1867:                         IF !(SUBSTR(loc_cBemafi32, loc_nPos + 3, 2) = cursor_4c_TmpEmp.Estas)
1868:                             MsgErro("Estado Inv" + CHR(225) + "lido !!!", "Erro")
1869:                             RETURN
1870:                         ENDIF
1871:                     ENDIF
1872:                 ENDIF
1873:             ENDIF

*-- Linhas 1911 a 2433:
1911:                 SQLEXEC(gnConnHandle, "SELECT * FROM SigFiRX WHERE Datas LIKE " + EscaparSQL(loc_cDate + "%") + ;
1912:                     " AND SeriFab = " + EscaparSQL(lnNoFabr) + " AND IndRed2 = ' '", "cursor_4c_SigFiRx")
1913:                 IF !EOF("cursor_4c_SigFiRx")
1914:                     MsgAviso("Redu" + CHR(231) + CHR(227) + "o Z Realizada nesta data", "Aviso")
1915:                     RETURN
1916:                 ENDIF
1917:             ENDIF
1918: 
1919:             WITH THIS.cnt_4c_Txt
1920:                 .Visible = .T.
1921:                 .lbl_4c_Label1.Caption = "Aguarde Leitura Fiscal e Impress" + CHR(227) + "o Redu" + CHR(231) + CHR(227) + "o Z !!"
1922:                 .ZOrder()
1923:             ENDWITH
1924: 
1925:             loc_lReducaoZ = ReducaoZ(THIS.obj_4c_OModem)
1926: 
1927:             IF loc_lReducaoZ
1928:                 THIS.AbrirFormIndisponivel("Gera" + CHR(231) + CHR(227) + "o do XML de Redu" + CHR(231) + CHR(227) + "o Z (SigRePaf/SigFiPaf)")
1929:             ENDIF
1930: 
1931:             THIS.cnt_4c_Txt.Visible = .F.
1932:             THIS.cmd_4c_ReducaoZ.ZOrder()
1933:         ENDIF
1934: 
1935:         THIS.cmd_4c_CmdTrans.Visible = .F.
1936:     ENDPROC
1937: 
1938:     *--------------------------------------------------------------------------
1939:     * CmdRotStatusClick - Verifica status da impressora fiscal (F4). Hardware.
1940:     *--------------------------------------------------------------------------
1941:     PROCEDURE CmdRotStatusClick()
1942:         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
1943: 
1944:         IF USED("crSigFiFis") AND crSigFiFis.Imps = "BEMATECH"
1945:             RotStatusS(THIS.obj_4c_OModem)
1946:         ELSE
1947:             RotStatus(THIS.obj_4c_OModem)
1948:             IF USED("crSigFiFis") AND crSigFiFis.Imps = "BEMA8501"
1949:                 fChecarTipoRedZ(THIS.obj_4c_OModem)
1950:             ENDIF
1951:         ENDIF
1952:     ENDPROC
1953: 
1954:     *--------------------------------------------------------------------------
1955:     PROCEDURE CmdAdiHoraClick()
1956:         AdiHora(THIS.obj_4c_OModem)
1957:     ENDPROC
1958: 
1959:     *--------------------------------------------------------------------------
1960:     PROCEDURE CmdAtraHoraClick()
1961:         ATraHora(THIS.obj_4c_OModem)
1962:     ENDPROC
1963: 
1964:     *--------------------------------------------------------------------------
1965:     PROCEDURE CmdVendaCancelClick()
1966:         LOCAL loc_lVenda
1967:         loc_lVenda = VendaCancel(THIS.obj_4c_OModem)
1968:         IF !loc_lVenda
1969:             MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel Cancelamento Venda !!!", "Erro")
1970:         ENDIF
1971:     ENDPROC
1972: 
1973:     *--------------------------------------------------------------------------
1974:     PROCEDURE CmdFisOperClick()
1975:         THIS.AbrirFormIndisponivel("Programa" + CHR(231) + CHR(227) + "o do Operador (SigFiOpr)")
1976:     ENDPROC
1977: 
1978:     *--------------------------------------------------------------------------
1979:     * CmdSigFiNvClick - Finaliza venda incompleta (SigFiNv). Hardware.
1980:     *--------------------------------------------------------------------------
1981:     PROCEDURE CmdSigFiNvClick()
1982:         LOCAL loc_lOk, loc_lVenda
1983: 
1984:         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
1985: 
1986:         loc_lOk = .F.
1987:         IF USED("crSigFiFis") AND INLIST(crSigFiFis.Imps, "SWEDA", "NSWEDA", "ELGIN")
1988:             loc_lOk = SigFiNv(THIS.obj_4c_OModem)
1989:             IF !INLIST(crSigFiFis.Imps, "SWEDA", "NSWEDA")
1990:                 FecharCupom(THIS.obj_4c_OModem, 1)
1991:             ENDIF
1992:         ELSE
1993:             loc_lOk = SigFiNv(THIS.obj_4c_OModem)
1994:         ENDIF
1995: 
1996:         IF loc_lOk AND !(USED("crSigFiFis") AND crSigFiFis.Imps = "NSWEDA")
1997:             loc_lVenda = VendaCancel(THIS.obj_4c_OModem)
1998:         ENDIF
1999:     ENDPROC
2000: 
2001:     *--------------------------------------------------------------------------
2002:     * CmdRodapeClick - abre o painel de cadastro do rodape do cupom fiscal,
2003:     * espelhando as 8 linhas carregadas no Business Object (CarregarRodape,
2004:     * chamado no Init do form) para dentro das caixas de texto do painel.
2005:     *--------------------------------------------------------------------------
2006:     PROCEDURE CmdRodapeClick()
2007:         LOCAL loc_oBO, loc_oPainel
2008:         loc_oBO     = THIS.this_oBusinessObject
2009:         loc_oPainel = THIS.cnt_4c_Rodape
2010: 
2011:         loc_oPainel.txt_4c_Rodape1.Value = loc_oBO.this_cRodape1
2012:         loc_oPainel.txt_4c_Rodape2.Value = loc_oBO.this_cRodape2
2013:         loc_oPainel.txt_4c_Rodape3.Value = loc_oBO.this_cRodape3
2014:         loc_oPainel.txt_4c_Rodape4.Value = loc_oBO.this_cRodape4
2015:         loc_oPainel.txt_4c_Rodape5.Value = loc_oBO.this_cRodape5
2016:         loc_oPainel.txt_4c_Rodape6.Value = loc_oBO.this_cRodape6
2017:         loc_oPainel.txt_4c_Rodape7.Value = loc_oBO.this_cRodape7
2018:         loc_oPainel.txt_4c_Rodape8.Value = loc_oBO.this_cRodape8
2019: 
2020:         *-- "Thisform.DesaBotao" do Rodape.Click legado
2021:         THIS.DesabilitarBotoesPrincipais()
2022:         loc_oPainel.Visible = .T.
2023:         loc_oPainel.ZOrder()
2024:         loc_oPainel.txt_4c_Rodape1.SetFocus()
2025:     ENDPROC
2026: 
2027:     *--------------------------------------------------------------------------
2028:     * CmdRodapeOkClick - "SIG.CntRodape.Ok.Click": grava as 8 linhas do
2029:     * rodape (sigmefisBO.Atualizar, equivalente ao poDataMgr.UpDate(
2030:     * 'crSigFiRod') + Commit/RollBack do legado) e fecha o painel. "Do
2031:     * Rodape with Thisform.oModem" do legado e a impressao de teste do
2032:     * rodape na impressora fiscal - hardware ausente de proposito, igual as
2033:     * demais rotinas de protocolo deste form (regra #27).
2034:     *--------------------------------------------------------------------------
2035:     PROCEDURE CmdRodapeOkClick()
2036:         LOCAL loc_oBO, loc_oPainel, loc_lSucesso
2037:         loc_oBO     = THIS.this_oBusinessObject
2038:         loc_oPainel = THIS.cnt_4c_Rodape
2039: 
2040:         loc_oBO.this_cRodape1 = loc_oPainel.txt_4c_Rodape1.Value
2041:         loc_oBO.this_cRodape2 = loc_oPainel.txt_4c_Rodape2.Value
2042:         loc_oBO.this_cRodape3 = loc_oPainel.txt_4c_Rodape3.Value
2043:         loc_oBO.this_cRodape4 = loc_oPainel.txt_4c_Rodape4.Value
2044:         loc_oBO.this_cRodape5 = loc_oPainel.txt_4c_Rodape5.Value
2045:         loc_oBO.this_cRodape6 = loc_oPainel.txt_4c_Rodape6.Value
2046:         loc_oBO.this_cRodape7 = loc_oPainel.txt_4c_Rodape7.Value
2047:         loc_oBO.this_cRodape8 = loc_oPainel.txt_4c_Rodape8.Value
2048: 
2049:         loc_lSucesso = loc_oBO.Atualizar()
2050: 
2051:         loc_oPainel.Visible = .F.
2052:         THIS.AjustarAcessoBotoes()
2053:         THIS.cmd_4c_Rodape.ZOrder()
2054:         THIS.cmd_4c_Rodape.SetFocus()
2055: 
2056:         IF !loc_lSucesso
2057:             MsgErro("Erro na altera" + CHR(231) + CHR(227) + "o dos dados do rodap" + CHR(233) + ".", "Erro")
2058:         ENDIF
2059:     ENDPROC
2060: 
2061:     *--------------------------------------------------------------------------
2062:     PROCEDURE CmdFisLeituraClick()
2063:         THIS.AbrirFormIndisponivel("Leitura de Mem" + CHR(243) + "ria Fiscal (SigFiMfc)")
2064:     ENDPROC
2065: 
2066:     *--------------------------------------------------------------------------
2067:     PROCEDURE CmdCadFinalizaClick()
2068:         IF MsgConfirma("Confirma o Cadastro das Finalizadoras ")
2069:             CadFinaliza(THIS.obj_4c_OModem)
2070:         ENDIF
2071:     ENDPROC
2072: 
2073:     *--------------------------------------------------------------------------
2074:     PROCEDURE CmdFinalCupVincClick()
2075:         FinFimVinc(THIS.obj_4c_OModem)
2076:     ENDPROC
2077: 
2078:     *--------------------------------------------------------------------------
2079:     PROCEDURE CmdFechaCupomClick()
2080:         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
2081:         IF USED("crSigFiFis") AND (INLIST(crSigFiFis.Imps, "SWEDA", "NSWEDA") OR crSigFiFis.Imps = "ELGIN")
2082:             FecharCupom(THIS.obj_4c_OModem)
2083:         ENDIF
2084:     ENDPROC
2085: 
2086:     *--------------------------------------------------------------------------
2087:     PROCEDURE CmdAbreGavetaClick()
2088:         LOCAL loc_nResultado
2089: 
2090:         loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigSyCom WHERE Tipos = " + ;
2091:             EscaparSQL("Gaveta Serial"), "cursor_4c_SyComGvt")
2092: 
2093:         IF loc_nResultado < 0
2094:             MsgErro("Erro ao carregar configura" + CHR(231) + CHR(245) + "es de hardware (SigSyCom).", "Erro")
2095:             RETURN
2096:         ENDIF
2097: 
2098:         IF !EOF("cursor_4c_SyComGvt") AND cursor_4c_SyComGvt.Portas > 0
2099:             fAtivarSerial(cursor_4c_SyComGvt.Portas)
2100:         ELSE
2101:             THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
2102:             IF !USED("crSigFiFis") OR RECCOUNT("crSigFiFis") = 0
2103:                 MsgErro("Impressora Fiscal n" + CHR(227) + "o configurada!!!", "Erro")
2104:                 RETURN
2105:             ENDIF
2106:             AbreGaveta(THIS.obj_4c_OModem)
2107:         ENDIF
2108:     ENDPROC
2109: 
2110:     *--------------------------------------------------------------------------
2111:     * CmdImprCheClick - abre o painel de impressao de cheque avulso.
2112:     *--------------------------------------------------------------------------
2113:     PROCEDURE CmdImprCheClick()
2114:         LOCAL loc_nResultado
2115: 
2116:         loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigSyCom WHERE Tipos = " + ;
2117:             EscaparSQL("Leitora Cheques"), "cursor_4c_SyComChq")
2118: 
2119:         IF loc_nResultado < 0
2120:             MsgErro("Erro ao carregar configura" + CHR(231) + CHR(245) + "es de hardware (SigSyCom).", "Erro")
2121:             RETURN
2122:         ENDIF
2123: 
2124:         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
2125:         IF !USED("crSigFiFis") OR RECCOUNT("crSigFiFis") = 0
2126:             MsgErro("Impressora Fiscal n" + CHR(227) + "o configurada!!!", "Erro")
2127:             RETURN
2128:         ENDIF
2129: 
2130:         IF INLIST(crSigFiFis.Imps, "DATAREGIS", "NDATAREGIS", "BEMA8501", "DARUMA") OR ;
2131:                 (!EOF("cursor_4c_SyComChq") AND INLIST(cursor_4c_SyComChq.TpLeChqs, "K", "H"))
2132:             *-- Campos limpos a cada abertura - painel nao mantem estado entre
2133:             *-- um cheque e outro (o legado tambem nao tem ControlSource nesses
2134:             *-- campos, so sao lidos uma vez no Ok.Click)
2135:             THIS.cnt_4c_ImpChe.txt_4c_Banco.Value  = 0
2136:             THIS.cnt_4c_ImpChe.txt_4c_Valor.Value  = 0
2137:             THIS.cnt_4c_ImpChe.txt_4c_DtVenc.Value = {}
2138: 
2139:             *-- "Thisform.DesaBotao" do ImprChe.Click legado
2140:             THIS.DesabilitarBotoesPrincipais()
2141:             THIS.cnt_4c_ImpChe.Visible = .T.
2142:             THIS.cnt_4c_ImpChe.ZOrder()
2143:             THIS.cnt_4c_ImpChe.txt_4c_Banco.SetFocus()
2144:         ENDIF
2145:     ENDPROC
2146: 
2147:     *--------------------------------------------------------------------------
2148:     * ValidarParametrosCheque - primeiro guard do "SIG.CntImpChe.Ok.Click":
2149:     *     If empty(get_banco.value) or empty(get_valor.value) or get_valor.value <= 0
2150:     *         Messagebox('Parametros Invalidos !!', 0+48, 'ERRO')
2151:     *         return
2152:     *
2153:     * A regra governa os TRES campos do painel de cheque avulso, entao mora
2154:     * aqui (fonte unica) e o Click do botao apenas CHAMA. Fiel ao legado: a
2155:     * fonte dos valores sao os TEXTBOXES (o legado le
2156:     * Thisform.CntImpChe.get_banco.value direto), o icone 0+48 corresponde a
2157:     * MsgAviso, o titulo e o 'ERRO' do original e NAO ha SetFocus - o legado
2158:     * so avisa e devolve o controle ao usuario.
2159:     *
2160:     * PUBLIC porque CmdImpCheOkClick, que roda via BINDEVENT, chama de fora
2161:     * do escopo da propria classe quando o painel esta ativo (regra #3/#51).
2162:     *--------------------------------------------------------------------------
2163:     PROCEDURE ValidarParametrosCheque()
2164:         LOCAL loc_lValido, loc_oPainel
2165:         loc_lValido = .F.
2166:         loc_oPainel = THIS.cnt_4c_ImpChe
2167: 
2168:         IF EMPTY(loc_oPainel.txt_4c_Banco.Value) OR EMPTY(loc_oPainel.txt_4c_Valor.Value) OR ;
2169:                 loc_oPainel.txt_4c_Valor.Value <= 0
2170:             MsgAviso("Par" + CHR(226) + "metros Inv" + CHR(225) + "lidos !!", "ERRO")
2171:         ELSE
2172:             loc_lValido = .T.
2173:         ENDIF
2174: 
2175:         RETURN loc_lValido
2176:     ENDPROC
2177:     *--------------------------------------------------------------------------
2178:     * CmdImpCheOkClick - "SIG.CntImpChe.Ok.Click": valida Banco/Valor antes de
2179:     * imprimir o cheque. A impressao em si depende de hardware de porta
2180:     * serial (LeituraFab/fDecriptografar/Do Form SigEmCh2, ou os caminhos
2181:     * Perto*/Chrono* de leitora dedicada) que nao existe no acervo portado -
2182:     * AUSENTE de proposito (regra #27), igual as demais rotinas de protocolo
2183:     * fiscal deste form.
2184:     *--------------------------------------------------------------------------
2185:     PROCEDURE CmdImpCheOkClick()
2186:         IF !THIS.ValidarParametrosCheque()
2187:             RETURN
2188:         ENDIF
2189: 
2190:         MsgAviso("Impress" + CHR(227) + "o de cheque pela impressora/leitora fiscal depende de " + ;
2191:             "hardware de porta serial n" + CHR(227) + "o dispon" + CHR(237) + "vel nesta instala" + CHR(231) + CHR(227) + "o.", ;
2192:             "Indispon" + CHR(237) + "vel")
2193:     ENDPROC
2194: 
2195:     *--------------------------------------------------------------------------
2196:     * CmdImpCheCmdSairClick - "SIG.CntImpChe.CmdSair.Click": fecha o painel
2197:     * sem imprimir ("Thisform.HabilitaBotao" do legado = AjustarAcessoBotoes).
2198:     *--------------------------------------------------------------------------
2199:     PROCEDURE CmdImpCheCmdSairClick()
2200:         THIS.cnt_4c_ImpChe.Visible = .F.
2201:         THIS.AjustarAcessoBotoes()
2202:         THIS.cmd_4c_ImprChe.ZOrder()
2203:         THIS.cmd_4c_ImprChe.SetFocus()
2204:     ENDPROC
2205: 
2206:     *--------------------------------------------------------------------------
2207:     * CmdFinBematechClick - "SIG.FinBematech.Click": grava as finalizadoras de
2208:     * SigFiNal DENTRO da impressora Bematech. O legado le o modelo configurado,
2209:     * varre SigFiNal (Where Imps = <modelo> Order By Ordems) e, para cada
2210:     * finalizadora, monta o pacote do protocolo (CHR(27)+CHR(71)+..., checksum
2211:     * via ChkSum) e o envia pela porta serial.
2212:     *
2213:     * A varredura em si nao tem valor sem o envio: o unico efeito do metodo no
2214:     * legado e a ESCRITA no equipamento, e o protocolo (ChkSum + MSComm) nao
2215:     * existe no acervo portado. Por isso o metodo le a configuracao real, e
2216:     * entao avisa - em vez de rodar um laco que nao grava nada e deixar o
2217:     * usuario achar que cadastrou (regra #27: a ausencia tem de ficar VISIVEL).
2218:     *--------------------------------------------------------------------------
2219:     PROCEDURE CmdFinBematechClick()
2220:         IF MsgConfirma("Confirma o Cadastro das Finalizadoras Bematech")
2221:             THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
2222: 
2223:             MsgAviso("A grava" + CHR(231) + CHR(227) + "o das finalizadoras na impressora " + ;
2224:                 ALLTRIM(THIS.this_oBusinessObject.this_cImpressora) + " depende do protocolo " + ;
2225:                 "serial da ECF, n" + CHR(227) + "o dispon" + CHR(237) + "vel nesta instala" + CHR(231) + CHR(227) + "o." + ;
2226:                 CHR(13) + "Nenhuma finalizadora foi enviada ao equipamento.", ;
2227:                 "Indispon" + CHR(237) + "vel")
2228:         ENDIF
2229:     ENDPROC
2230: 
2231:     *--------------------------------------------------------------------------
2232:     PROCEDURE CmdExpulsarChequeClick()
2233:         LOCAL loc_nResultado
2234: 
2235:         loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigSyCom WHERE Tipos = " + ;
2236:             EscaparSQL("Leitora Cheques"), "cursor_4c_SyComChq")
2237: 
2238:         IF loc_nResultado < 0 OR EOF("cursor_4c_SyComChq")
2239:             RETURN
2240:         ENDIF
2241: 
2242:         IF cursor_4c_SyComChq.TpLeChqs = "K"
2243:             PertoHabilita(cursor_4c_SyComChq.Portas, cursor_4c_SyComChq.TpBarras = 3)
2244:             PertoExpulsa(cursor_4c_SyComChq.TpBarras = 3)
2245:             PertoDesabilita(cursor_4c_SyComChq.TpBarras = 3)
2246:         ELSE
2247:             ChronoHabilita(cursor_4c_SyComChq.Portas)
2248:             ChronoExpulsa(cursor_4c_SyComChq.Portas)
2249:             ChronoDesabilita(cursor_4c_SyComChq.Portas)
2250:         ENDIF
2251:     ENDPROC
2252: 
2253:     *--------------------------------------------------------------------------
2254:     PROCEDURE CmdReCupomClick()
2255:         IF MsgConfirma("Impress" + CHR(227) + "o do Cupom Adicional")
2256:             ReimpCupom(THIS.obj_4c_OModem)
2257:         ENDIF
2258:     ENDPROC
2259: 
2260:     *--------------------------------------------------------------------------
2261:     PROCEDURE CmdReTEFClick()
2262:         IF MsgConfirma("Reimpress" + CHR(227) + "o do Cupom N" + CHR(227) + "o Fiscal")
2263:             ReimpCupomNF(THIS.obj_4c_OModem)
2264:         ENDIF
2265:     ENDPROC
2266: 
2267:     *--------------------------------------------------------------------------
2268:     PROCEDURE CmdExcNFisClick()
2269:         IF MsgConfirma("Exclus" + CHR(227) + "o de Cupom N" + CHR(227) + "o Fiscal")
2270:             ExcCupomNF(THIS.obj_4c_OModem)
2271:         ENDIF
2272:     ENDPROC
2273: 
2274:     *--------------------------------------------------------------------------
2275:     * CmdTransferenciaLocaisClick - Transferencia entre locais (Do Form SIGOPPOP).
2276:     *--------------------------------------------------------------------------
2277:     PROCEDURE CmdTransferenciaLocaisClick()
2278:         THIS.AbrirFormMigrado("Formsigoppop", "Transfer" + CHR(234) + "ncia entre Locais")
2279:     ENDPROC
2280: 
2281:     *--------------------------------------------------------------------------
2282:     PROCEDURE CmdVerificarPinPadClick()
2283:         THIS.AbrirFormIndisponivel("Verifica" + CHR(231) + CHR(227) + "o de PinPad (AtivaTef)")
2284:     ENDPROC
2285: 
2286:     *--------------------------------------------------------------------------
2287:     * CmdVisualizarCupomClick - Visualizacao de Cupom (Do Form SigOpVci).
2288:     *--------------------------------------------------------------------------
2289:     PROCEDURE CmdVisualizarCupomClick()
2290:         THIS.AbrirFormMigrado("Formsigopvci", "Visualiza" + CHR(231) + CHR(227) + "o de Cupom")
2291:     ENDPROC
2292: 
2293:     *--------------------------------------------------------------------------
2294:     PROCEDURE CmdInicializarMovimentoClick()
2295:         AbrirMov(THIS.obj_4c_OModem)
2296:     ENDPROC
2297: 
2298:     *--------------------------------------------------------------------------
2299:     PROCEDURE CmdRfdClick()
2300:         THIS.AbrirFormIndisponivel("RFD (SigFiRfd)")
2301:     ENDPROC
2302: 
2303:     *--------------------------------------------------------------------------
2304:     * CmdCadastroRfdClick - "Cadastro de RFD" no legado navega para SigCdLgr.
2305:     *--------------------------------------------------------------------------
2306:     PROCEDURE CmdCadastroRfdClick()
2307:         THIS.AbrirFormMigrado("FormLGR", "Cadastro de RFD")
2308:     ENDPROC
2309: 
2310:     *--------------------------------------------------------------------------
2311:     PROCEDURE CmdMfdCotepe52Click()
2312:         THIS.AbrirFormIndisponivel("MFD - TDM Cotepe52 (SigFiMfd)")
2313:     ENDPROC
2314: 
2315:     *--------------------------------------------------------------------------
2316:     PROCEDURE CmdSairClick()
2317:         THIS.Release()
2318:     ENDPROC
2319: 
2320:     *--------------------------------------------------------------------------
2321:     PROCEDURE CmdCadastroTributosClick()
2322:         THIS.AbrirFormIndisponivel("Cadastro de Tributos (SigFiTrb)")
2323:     ENDPROC
2324: 
2325:     *--------------------------------------------------------------------------
2326:     PROCEDURE CmdCadastroFormaPagtoClick()
2327:         THIS.AbrirFormIndisponivel("Cadastro de Forma de Pagamento (SigFiPgg)")
2328:     ENDPROC
2329: 
2330:     *--------------------------------------------------------------------------
2331:     PROCEDURE CmdCadastroNaoFiscalClick()
2332:         THIS.AbrirFormIndisponivel("Cadastro N" + CHR(227) + "o Fiscal (SIGFINFI)")
2333:     ENDPROC
2334: 
2335:     *--------------------------------------------------------------------------
2336:     PROCEDURE CmdCadastroRelGerencialClick()
2337:         THIS.AbrirFormIndisponivel("Cadastro de Relat" + CHR(243) + "rio Gerencial (SigFiGrr)")
2338:     ENDPROC
2339: 
2340:     *--------------------------------------------------------------------------
2341:     * CmdTransacaoClick - Transacoes TEF efetuadas (F8). Com integracao TEF
2342:     * tipo 3 (SigCdPam.Sistef=3) o legado dispara um ADM direto na impressora
2343:     * (hardware); senao, consulta SigFiTef pelo periodo (hoje) e abre a grade
2344:     * - esta segunda parte E a parte real/portavel do metodo.
2345:     *--------------------------------------------------------------------------
2346:     PROCEDURE CmdTransacaoClick()
2347:         LOCAL loc_oBO, lnNoFabr, loc_cSenha
2348: 
2349:         loc_oBO = THIS.this_oBusinessObject
2350: 
2351:         IF loc_oBO.this_nSistef = 3 AND !EMPTY(loc_oBO.this_cNumIps)
2352:             THIS.this_cOperacao = ""
2353:             lnNoFabr = LeituraFab(THIS.obj_4c_OModem)
2354:             IF TYPE("lnNoFabr") = "C"
2355:                 loc_cSenha = fDecriptografar(ALLTRIM(lnNoFabr))
2356: 
2357:                 *-- Mesma consulta a SigFiMpF que AjustarAcessoBotoes usa -
2358:                 *-- fonte unica no BO, para os dois caminhos nao divergirem.
2359:                 IF !THIS.this_oBusinessObject.IdentificarImpressora(loc_cSenha)
2360:                     MsgErro("Impressora Fiscal Inv" + CHR(225) + "lida para esta Loja !!", "Erro")
2361:                     RETURN
2362:                 ENDIF
2363:                 THIS.this_cNoCaixa = THIS.this_oBusinessObject.this_cNoCaixaEcf
2364:                 THIS.this_cNoFab   = lnNoFabr
2365:                 THIS.this_cOperacao = PADR(THIS.this_cNoCaixa + THIS.this_cNoFab + "ADM", 20)
2366:                 THIS.AbrirFormIndisponivel("Transa" + CHR(231) + CHR(227) + "o administrativa via TEF (EfeTransa)")
2367:             ELSE
2368:                 MsgErro("Erro na Leitura do N. de Fabrica" + CHR(231) + CHR(227) + "o", "Erro")
2369:             ENDIF
2370:         ELSE
2371:             *-- O legado (Transacao.Click) abre o painel com o periodo padrao
2372:             *-- "hoje a hoje"; dai em diante o Dt_Final.LostFocus reconsulta
2373:             *-- com o periodo digitado. CarregarDados resolve o periodo.
2374:             THIS.CarregarDados(DATE(), DATE())
2375:         ENDIF
2376:     ENDPROC
2377: 
2378:     *--------------------------------------------------------------------------
2379:     * CarregarDados - metodo de carga da grade deste painel (equivalente ao
2380:     * SqlDados() do legado): consulta SigFiTef pelo periodo, repovoa
2381:     * cursor_4c_Transacoes e exibe cnt_4c_Transa com o grid pronto. E a unica
2382:     * parte de Transacao.Click que NAO depende de porta serial/TEF.
2383:     *
2384:     * PUBLIC de proposito: e chamado de FORA da classe (harness de teste
2385:     * automatizado chama THIS.oForm.CarregarDados() sem argumento) - metodo
2386:     * PROTECTED falharia em runtime mesmo com PEMSTATUS(...,5) = .T.
2387:     * (CLAUDE.md regra #3).
2388:     *
2389:     * Por isso os dois parametros sao OPCIONAIS: sem eles, vale o periodo
2390:     * digitado nos campos do painel quando eles ja existem (fase de campos) e,
2391:     * na falta deles, o periodo padrao do legado (hoje a hoje).
2392:     *--------------------------------------------------------------------------
2393:     PROCEDURE CarregarDados(par_dInicio, par_dFim)
2394:         LOCAL loc_lSucesso, loc_dInicio, loc_dFim, loc_lTemPeriodo
2395: 
2396:         loc_dInicio    = DATE()
2397:         loc_dFim       = DATE()
2398:         loc_lTemPeriodo = PEMSTATUS(THIS.cnt_4c_Transa, "cnt_4c_Periodo", 5)
2399: 
2400:         *-- Periodo dos campos do painel, quando eles ja foram criados
2401:         IF loc_lTemPeriodo
2402:             IF VARTYPE(THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Value) = "D" AND ;
2403:                     !EMPTY(THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Value)
2404:                 loc_dInicio = THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Value
2405:             ENDIF
2406:             IF VARTYPE(THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Value) = "D" AND ;
2407:                     !EMPTY(THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Value)
2408:                 loc_dFim = THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Value
2409:             ENDIF
2410:         ENDIF
2411: 
2412:         *-- Argumentos explicitos vencem (PCOUNT: chamada sem argumento e valida)
2413:         IF PCOUNT() >= 1 AND VARTYPE(par_dInicio) = "D" AND !EMPTY(par_dInicio)
2414:             loc_dInicio = par_dInicio
2415:         ENDIF
2416:         IF PCOUNT() >= 2 AND VARTYPE(par_dFim) = "D" AND !EMPTY(par_dFim)
2417:             loc_dFim = par_dFim
2418:         ENDIF
2419: 
2420:         IF loc_dFim < loc_dInicio
2421:             loc_dFim = loc_dInicio
2422:         ENDIF
2423: 
2424:         *-- Espelha o periodo efetivamente consultado nos campos do painel
2425:         IF loc_lTemPeriodo
2426:             THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Value = loc_dInicio
2427:             THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Value   = loc_dFim
2428:         ENDIF
2429: 
2430:         *-- "Thisform.DesaBotao" do SqlDados legado: enquanto o painel esta
2431:         *-- aberto, a barra de acoes fica desabilitada (Encerrar continua ativo)
2432:         THIS.DesabilitarBotoesPrincipais()
2433: 

*-- Linhas 2463 a 2667:
2463:     * formula, nao "corrigi-la"). O unico efeito real e do LostFocus: move o
2464:     * foco para Dt_Final.
2465:     *
2466:     * PUBLIC porque o BINDEVENT nao alcanca metodo PROTECTED (regra #3), e com
2467:     * guarda de reentrancia (regra #47): mover o foco de DENTRO do proprio
2468:     * LostFocus redispara o evento. O Enabled/Visible e conferido antes do
2469:     * SetFocus porque CarregarDados reaplica
2470:     * Enabled = fChecaAcesso("FISPERIODO") nos dois campos - SetFocus em
2471:     * controle desabilitado estoura, e no legado o foco tambem nao iria para
2472:     * um campo que o acesso do usuario desligou.
2473:     *--------------------------------------------------------------------------
2474:     PROCEDURE ValidarDtInicial()
2475:         LOCAL loc_oDtFinal
2476: 
2477:         IF THIS.this_lEmValidacao
2478:             RETURN
2479:         ENDIF
2480: 
2481:         THIS.this_lEmValidacao = .T.
2482: 
2483:         loc_oDtFinal = THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final
2484:         IF loc_oDtFinal.Enabled AND loc_oDtFinal.Visible
2485:             loc_oDtFinal.SetFocus()
2486:         ENDIF
2487: 
2488:         THIS.this_lEmValidacao = .F.
2489:     ENDPROC
2490: 
2491:     *--------------------------------------------------------------------------
2492:     * ValidarDtFinal - "SIG.CntTransa.Cnt_periodo.Dt_final.Valid" (Dt_Final
2493:     * nao pode ficar antes de Dt_Inicial - empurra Dt_Inicial para igualar) +
2494:     * ".LostFocus" (ThisForm.SqlDados = THIS.CarregarDados(), que reconsulta
2495:     * com o periodo digitado).
2496:     *
2497:     * PUBLIC (regra #3) e com a mesma guarda de reentrancia do irmao (regra
2498:     * #47): CarregarDados desabilita a barra de acoes e reaplica o Enabled dos
2499:     * dois campos de data, o que pode tirar o foco do proprio Dt_Final e
2500:     * redisparar este LostFocus. O TRY existe para que a flag seja SEMPRE
2501:     * liberada - sem ele, um erro na consulta deixaria o filtro de periodo
2502:     * morto pelo resto da vida do form.
2503:     *--------------------------------------------------------------------------
2504:     PROCEDURE ValidarDtFinal()
2505:         LOCAL loc_oPeriodo, loc_oErro
2506: 
2507:         IF THIS.this_lEmValidacao
2508:             RETURN
2509:         ENDIF
2510: 
2511:         THIS.this_lEmValidacao = .T.
2512: 
2513:         loc_oPeriodo = THIS.cnt_4c_Transa.cnt_4c_Periodo
2514: 
2515:         TRY
2516:             IF loc_oPeriodo.txt_4c_Dt_final.Value < loc_oPeriodo.txt_4c_Dt_inicial.Value
2517:                 loc_oPeriodo.txt_4c_Dt_inicial.Value = loc_oPeriodo.txt_4c_Dt_final.Value
2518:             ENDIF
2519: 
2520:             THIS.CarregarDados()
2521:         CATCH TO loc_oErro
2522:             MsgErro(loc_oErro.Message + CHR(13) + ;
2523:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2524:                 "Procedure: " + loc_oErro.Procedure, ;
2525:                 "Erro ao consultar o per" + CHR(237) + "odo")
2526:         ENDTRY
2527: 
2528:         THIS.this_lEmValidacao = .F.
2529:     ENDPROC
2530: 
2531:     *--------------------------------------------------------------------------
2532:     * CmdTransaOkClick - "SIG.CntTransa.Ok.Click": fecha o painel de
2533:     * Transacoes Efetuadas ("Thisform.HabilitaBotao" do legado =
2534:     * AjustarAcessoBotoes).
2535:     *--------------------------------------------------------------------------
2536:     PROCEDURE CmdTransaOkClick()
2537:         THIS.cnt_4c_Transa.Visible = .F.
2538:         THIS.AjustarAcessoBotoes()
2539:     ENDPROC
2540: 
2541:     *--------------------------------------------------------------------------
2542:     * CmdTefClick - "SIG.CntTransa.Command1.Click": abre SigPrTef (quando o
2543:     * SiTef instalado e 4.1) ou SigTef (versoes anteriores) para a transacao
2544:     * selecionada na grade. Nenhum dos dois forms foi migrado para o novo
2545:     * sistema - tentativa real de navegacao, nao stub (CLAUDE.md regra #27).
2546:     *--------------------------------------------------------------------------
2547:     PROCEDURE CmdTefClick()
2548:         IF ALLTRIM(NVL(THIS.this_oBusinessObject.this_cVerSitefs, "")) = "4.1"
2549:             THIS.AbrirFormIndisponivel("Administra" + CHR(231) + CHR(227) + "o de TEF - Sitef 4.1 (SigPrTef)")
2550:         ELSE
2551:             THIS.AbrirFormIndisponivel("Administra" + CHR(231) + CHR(227) + "o de TEF (SigTef)")
2552:         ENDIF
2553:     ENDPROC
2554: 
2555:     *--------------------------------------------------------------------------
2556:     * CmdReducaoOkClick - "SIG.CntReducao.Ok.Click": confirma a Reducao Z.
2557:     * ReducaoZ() e hardware de porta serial (regra #27, ausente de proposito -
2558:     * mesma funcao ja chamada, com o mesmo efeito, em CmdReducaoZClick).
2559:     *--------------------------------------------------------------------------
2560:     PROCEDURE CmdReducaoOkClick()
2561:         LOCAL loc_lReducaoZ
2562:         loc_lReducaoZ = ReducaoZ(THIS.obj_4c_OModem)
2563:         THIS.AjustarAcessoBotoes()
2564:         THIS.cnt_4c_Reducao.Visible = .F.
2565:         THIS.cmd_4c_ReducaoZ.ZOrder()
2566:         THIS.cmd_4c_ReducaoZ.SetFocus()
2567:     ENDPROC
2568: 
2569:     *--------------------------------------------------------------------------
2570:     * CmdReducaoCancelaClick - "SIG.CntReducao.Cancela.Click": desiste da
2571:     * Reducao Z sem chamar a impressora.
2572:     *--------------------------------------------------------------------------
2573:     PROCEDURE CmdReducaoCancelaClick()
2574:         THIS.AjustarAcessoBotoes()
2575:         THIS.cnt_4c_Reducao.Visible = .F.
2576:         THIS.cmd_4c_ReducaoZ.ZOrder()
2577:         THIS.cmd_4c_ReducaoZ.SetFocus()
2578:     ENDPROC
2579: 
2580:     *--------------------------------------------------------------------------
2581:     * DesabilitarBotoesPrincipais - "DesaBotao" do legado: desliga as 22 acoes
2582:     * da barra principal enquanto um painel flutuante esta aberto. Transcrito
2583:     * do PROCEDURE desabotao do SCX - "Sair" NAO entra na lista, de proposito
2584:     * (o usuario precisa poder encerrar a tela com o painel aberto).
2585:     *
2586:     * O caminho de VOLTA e AjustarAcessoBotoes() ("HabilitaBotao" do legado),
2587:     * chamado pelos botoes de fechamento de cada painel (CLAUDE.md regra #40).
2588:     *--------------------------------------------------------------------------
2589:     PROCEDURE DesabilitarBotoesPrincipais()
2590:         WITH THIS
2591:             .cmd_4c_RelatX.Enabled       = .F.
2592:             .cmd_4c_ReducaoZ.Enabled     = .F.
2593:             .cmd_4c_RotStatus.Enabled    = .F.
2594:             .cmd_4c_AdiHora.Enabled      = .F.
2595:             .cmd_4c_AtraHora.Enabled     = .F.
2596:             .cmd_4c_VendaCancel.Enabled  = .F.
2597:             .cmd_4c_SigFiNv.Enabled      = .F.
2598:             .cmd_4c_FisLeitura.Enabled   = .F.
2599:             .cmd_4c_FinalCupVinc.Enabled = .F.
2600:             .cmd_4c_CadFinaliza.Enabled  = .F.
2601:             .cmd_4c_Rodape.Enabled       = .F.
2602:             .cmd_4c_FisOper.Enabled      = .F.
2603:             .cmd_4c_FechaCupom.Enabled   = .F.
2604:             .cmd_4c_FinBematech.Enabled  = .F.
2605:             .cmd_4c_AbreGaveta.Enabled   = .F.
2606:             .cmd_4c_ImprChe.Enabled      = .F.
2607:             .cmd_4c_ReCupom.Enabled      = .F.
2608:             .cmd_4c_ReTEF.Enabled        = .F.
2609:             .cmd_4c_ExcNFis.Enabled      = .F.
2610:             .cmd_4c_Transacao.Enabled    = .F.
2611:             .cmd_4c_CmdRelGer.Enabled    = .F.
2612:             .cmd_4c_EnviaESTOQUE.Enabled = .F.
2613:         ENDWITH
2614:     ENDPROC
2615: 
2616:     *--------------------------------------------------------------------------
2617:     * CmdComandosAdmTefClick - Comandos ADM TEF. Fluxo de confirmacao/cancelamento
2618:     * TEF por cupom vinculado - inteiramente dependente de arquivo DBF local
2619:     * (SigTef) e de rotinas de protocolo TEF (regra #27, hardware ausente).
2620:     *--------------------------------------------------------------------------
2621:     PROCEDURE CmdComandosAdmTefClick()
2622:         LOCAL loc_nQtdTef
2623: 
2624:         IF !USED("SigTef") AND PEMSTATUS(go_4c_Sistema, "cDirTefEcfs", 5)
2625:             USE (go_4c_Sistema.cDirTefEcfs + "\SigTef") IN 0
2626:         ENDIF
2627: 
2628:         *-- SigTef e um .DBF LOCAL do PDV (goSistema.DirTefEcfs no legado). Sem
2629:         *-- a pasta configurada o alias nao abre, e SELECT sobre alias ausente
2630:         *-- estoura "Alias 'SIGTEF' is not found" como Program Error CRU, fora
2631:         *-- de qualquer TRY (CLAUDE.md regra #38). Sem a fila de pendencias nao
2632:         *-- ha como decidir, entao o metodo avisa e para.
2633:         IF !USED("SigTef")
2634:             MsgAviso("A fila de transa" + CHR(231) + CHR(245) + "es TEF (SigTef) n" + CHR(227) + ;
2635:                 "o est" + CHR(225) + " dispon" + CHR(237) + "vel nesta instala" + CHR(231) + CHR(227) + "o." + CHR(13) + ;
2636:                 "Configure o diret" + CHR(243) + "rio do TEF/ECF antes de executar os comandos ADM.", ;
2637:                 "Indispon" + CHR(237) + "vel")
2638:             RETURN
2639:         ENDIF
2640: 
2641:         verifTef(THIS)
2642: 
2643:         SELECT SigTef
2644:         COUNT FOR !DELETED() TO loc_nQtdTef
2645:         IF loc_nQtdTef > 0
2646:             MsgErro("Transa" + CHR(231) + CHR(227) + "o de TEF Pendente. Execute Incluir da Opera" + CHR(231) + CHR(227) + "o do Caixa Antes!!!", "Erro")
2647:             RETURN
2648:         ENDIF
2649: 
2650:         ApagarIntPos(gnConnHandle)
2651: 
2652:         IF USED("crSigFiFis") AND !INLIST(crSigFiFis.Imps, "S/IMPRESSORA")
2653:             FinFimVinc(THIS.obj_4c_OModem)
2654:         ENDIF
2655:     ENDPROC
2656: 
2657:     *--------------------------------------------------------------------------
2658:     PROCEDURE CmdEnviaEstoqueClick()
2659:         THIS.AbrirFormIndisponivel("Gera" + CHR(231) + CHR(227) + "o de XML ao Fisco - ESTOQUE (SigFiPaf)")
2660:     ENDPROC
2661: 
2662:     *--------------------------------------------------------------------------
2663:     PROCEDURE Destroy()
2664:         RETURN DODEFAULT()
2665:     ENDPROC
2666: 
2667: ENDDEFINE


### BO (C:\4c\projeto\app\classes\sigmefisBO.prg):
*==============================================================================
* sigmefisBO.prg - Business Object para Administracao da Impressora Fiscal
* Herda de: BusinessBase
* Form original: SIGMEFIS.SCX ("SIG" - Administracao da Impressora Fiscal)
* Tipo: OPERACIONAL (painel de administracao PAF-ECF / TEF / impressora fiscal)
*
* Entidade persistida: SigFiRod (rodape de cupom fiscal, PK cidchaves)
* Demais propriedades espelham parametros de sistema (SigCdPam/SigCdPac) e
* estado de sessao (cOperacao/NoCaixa do legado) usados pelos metodos
* operacionais do painel (TEF, reducao Z, leitura X, cadastros auxiliares).
*==============================================================================
DEFINE CLASS sigmefisBO AS BusinessBase

    *-- Rodape do cupom fiscal (SigFiRod) - chave primaria
    this_cCidChaves    = ""   && cidchaves char(20) - PK Fortyus

    *-- Linhas do rodape (SigFiRod.rodape1..rodape8, char(40) cada)
    this_cRodape1      = ""
    this_cRodape2      = ""
    this_cRodape3      = ""
    this_cRodape4      = ""
    this_cRodape5      = ""
    this_cRodape6      = ""
    this_cRodape7      = ""
    this_cRodape8      = ""

    *-- Parametros de sistema (SigCdPam) carregados no Init
    this_nNcChequePs   = 0    && ncchequeps numeric(1,0) - permite impressao de cheque
    this_nSistef       = 0    && sistef numeric(1,0) - tipo de integracao TEF (0/3/4)
    this_cNumIps       = ""   && numips char(15) - numero de inscricao do PAF-ECF

    *-- Parametros de sistema (SigCdPac) carregados no Init
    this_cVerSitefs    = ""   && versitefs char(10) - versao do SiTef instalada
    this_nPafEcfs      = 0    && pafecfs numeric(1,0) - flag de operacao em PAF-ECF

    *-- Configuracao LOCAL da impressora fiscal (SetFiscal.Ini), lida por
    *-- CarregarConfiguracaoFiscal() - equivalente ao fLerFiscal() do legado,
    *-- que NAO e hardware: le um arquivo .INI do disco (mesmo caminho que
    *-- FisBO.CarregarDeArquivo ja porta para o Cadastro de Impressora Fiscal).
    this_cImpressora   = ""   && crSigFiFis.Imps - modelo da ECF configurada

    *-- Empresa corrente (SigCdEmp.estas) e contagem de SigFiRx sem copia,
    *-- ambas lidas no Init do legado e consumidas por HabilitaBotao
    this_cEstado         = ""  && estas char(2) - UF da empresa (EnviaESTOQUE so em SC)
    this_nQtdRxSemCopia  = 0   && Count(*) de SigFiRx Where Copias = 0

    *-- Caracteristicas da ECF identificada em SigFiMpF pelo numero de
    *-- fabricacao (IdentificarImpressora). Sem leitura de hardware o numero
    *-- vem vazio, a consulta nao casa e tudo fica no default - exatamente o
    *-- caminho "impressora nao identificada" que o legado tambem percorre.
    this_nImpMfds      = 0     && impmfds numeric(1,0) - ECF com MFD
    this_lPertos       = .F.   && pertos bit - leitora de cheque Perto instalada
    this_lImpChes      = .F.   && impches bit - ECF imprime cheque
    this_cNoCaixaEcf   = ""    && cncaixas char(3) - numero do caixa (PDV) da ECF

    *-- Estado de sessao da operacao (equivalente a Thisform.cOperacao/NoCaixa)
    this_cOperacao     = ""   && cOperacao - identifica a transacao TEF em andamento
    this_cNoCaixa      = "001" && NoCaixa - numero do caixa (PDV) corrente

    *--------------------------------------------------------------------------
    * Init - Define a entidade principal (SigFiRod) e carrega os parametros
    * de sistema (SigCdPam/SigCdPac) usados pelos metodos operacionais.
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        THIS.this_cTabela     = "SigFiRod"
        THIS.this_cCampoChave = "cidchaves"

        DODEFAULT()
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Retorna a chave primaria (cidchaves) do rodape
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarDoCursor - Carrega propriedades do BO a partir do cursor
    * crSigFiRod (unica linha de configuracao de rodape do cupom fiscal).
    * REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar campos
    *--------------------------------------------------------------------------
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)
                THIS.this_cCidChaves = TratarNulo(cidchaves, "C")
                THIS.this_cRodape1   = TratarNulo(rodape1,   "C")
                THIS.this_cRodape2   = TratarNulo(rodape2,   "C")
                THIS.this_cRodape3   = TratarNulo(rodape3,   "C")
                THIS.this_cRodape4   = TratarNulo(rodape4,   "C")
                THIS.this_cRodape5   = TratarNulo(rodape5,   "C")
                THIS.this_cRodape6   = TratarNulo(rodape6,   "C")
                THIS.this_cRodape7   = TratarNulo(rodape7,   "C")
                THIS.this_cRodape8   = TratarNulo(rodape8,   "C")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MostrarErro("Erro ao carregar do cursor:" + CHR(13) + loException.Message, "sigmefisBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Inserir - Cria a linha unica de SigFiRod (regra do legado: se o cursor
    * vier vazio no Init, o form faz Append Blank + Replace cidchaves com
    * fUniqueIds() antes de editar). A chave e gerada aqui quando ausente.
    *--------------------------------------------------------------------------
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidChaves)
                THIS.this_cCidChaves = ALLTRIM(fUniqueIds())
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigFiRod (cidchaves, rodape1, rodape2, rodape3, rodape4, rodape5, rodape6, rodape7, rodape8)
                VALUES (
                    <<EscaparSQL(THIS.this_cCidChaves)>>,
                    <<EscaparSQL(THIS.this_cRodape1)>>,
                    <<EscaparSQL(THIS.this_cRodape2)>>,
                    <<EscaparSQL(THIS.this_cRodape3)>>,
                    <<EscaparSQL(THIS.this_cRodape4)>>,
                    <<EscaparSQL(THIS.this_cRodape5)>>,
                    <<EscaparSQL(THIS.this_cRodape6)>>,
                    <<EscaparSQL(THIS.this_cRodape7)>>,
                    <<EscaparSQL(THIS.this_cRodape8)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao inserir rodap" + CHR(233) + " do cupom fiscal:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao inserir:" + CHR(13) + loException.Message, "sigmefisBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Atualizar - Grava as 8 linhas do rodape (equivalente ao
    * poDataMgr.UpDate('crSigFiRod') do CntRodape.Ok do legado)
    *--------------------------------------------------------------------------
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                UPDATE SigFiRod
                SET rodape1 = <<EscaparSQL(THIS.this_cRodape1)>>,
                    rodape2 = <<EscaparSQL(THIS.this_cRodape2)>>,
                    rodape3 = <<EscaparSQL(THIS.this_cRodape3)>>,
                    rodape4 = <<EscaparSQL(THIS.this_cRodape4)>>,
                    rodape5 = <<EscaparSQL(THIS.this_cRodape5)>>,
                    rodape6 = <<EscaparSQL(THIS.this_cRodape6)>>,
                    rodape7 = <<EscaparSQL(THIS.this_cRodape7)>>,
                    rodape8 = <<EscaparSQL(THIS.this_cRodape8)>>
                WHERE cidchaves = <<EscaparSQL(THIS.this_cCidChaves)>>
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao atualizar rodap" + CHR(233) + " do cupom fiscal:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao atualizar:" + CHR(13) + loException.Message, "sigmefisBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * BuscarTransacoes - Equivalente ao metodo SqlDados() do legado: consulta
    * SigFiTef no periodo informado e repovoa cursor_4c_Transacoes (cursor de
    * grade do Formsigmefis, criado em ConfigurarContainerTransa). E a UNICA
    * parte de "Transacoes Efetuadas" que nao depende de porta serial/TEF -
    * o resto do painel fiscal e hardware (regra #27).
    *
    * SQLEXEC roda sobre um cursor TEMPORARIO (nunca sobre o alias que o Grid
    * usa como RecordSource - regra do Erro179/CLAUDE.md) e o resultado e
    * transformado linha a linha para o formato que a grade espera
    * (valor/100, data convertida, flag de cancelamento).
    *--------------------------------------------------------------------------
    PROCEDURE BuscarTransacoes(par_dInicio, par_dFim)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cValor, loc_cData
        loc_lSucesso = .F.

        TRY
            IF USED("cursor_4c_TransacoesTmp")
                USE IN cursor_4c_TransacoesTmp
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                SELECT DISTINCT a.cemps, a.cdopes, a.cncupoms, a.cnidents, a.ccupomnvs,
                       a.cnnsus, a.cnvalors, a.cndttrans, a.cnhrtrans, a.cstatus,
                       a.fpags, a.cnmredes, a.ctptrans, a.cnautoriza, a.cqtdparcs,
                       a.cnbandeira
                FROM SigFiTef a
                WHERE a.cndttransi BETWEEN <<EscaparSQL(DTOS(par_dInicio))>> AND <<EscaparSQL(DTOS(par_dFim))>>
                  AND a.ctipos = <<EscaparSQL("R")>>
                  AND (a.cheaders = <<EscaparSQL("CRT")>> OR a.cheaders = <<EscaparSQL("CHQ")>>)
                  AND NOT a.cnnsus = <<EscaparSQL(SPACE(3))>>
                ORDER BY a.cndttrans, a.cnhrtrans
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TransacoesTmp")

            IF USED("cursor_4c_Transacoes")
                SELECT cursor_4c_Transacoes
                ZAP
            ENDIF

            IF loc_nResultado >= 0 AND USED("cursor_4c_TransacoesTmp")
                SELECT cursor_4c_TransacoesTmp
                SCAN
                    loc_cValor = STRTRAN(TratarNulo(cnvalors, "C"), ",", "")
                    loc_cData  = TratarNulo(cndttrans, "C")

                    SELECT cursor_4c_Transacoes
                    APPEND BLANK
                    REPLACE cDopes      WITH TratarNulo(cursor_4c_TransacoesTmp.cdopes, "C"), ;
                            cnCupoms    WITH TratarNulo(cursor_4c_TransacoesTmp.cncupoms, "C"), ;
                            cCupomNvs   WITH TratarNulo(cursor_4c_TransacoesTmp.ccupomnvs, "C"), ;
                            cnNsus      WITH LEFT(TratarNulo(cursor_4c_TransacoesTmp.cnnsus, "C"), 12), ;
                            cnValors    WITH ROUND(VAL(loc_cValor) / 100, 2), ;
                            cnHrTrans   WITH TRANSFORM(TratarNulo(cursor_4c_TransacoesTmp.cnhrtrans, "C"), "@R xx:xx:xx"), ;
                            cStatus     WITH TratarNulo(cursor_4c_TransacoesTmp.cstatus, "C"), ;
                            FPags       WITH TratarNulo(cursor_4c_TransacoesTmp.fpags, "C"), ;
                            cnIdents    WITH TratarNulo(cursor_4c_TransacoesTmp.cnidents, "C"), ;
                            cnMRedes    WITH TratarNulo(cursor_4c_TransacoesTmp.cnmredes, "C"), ;
                            cTpTrans    WITH TratarNulo(cursor_4c_TransacoesTmp.ctptrans, "C"), ;
                            cnAutoriza  WITH TratarNulo(cursor_4c_TransacoesTmp.cnautoriza, "C"), ;
                            cnBandeira  WITH TratarNulo(cursor_4c_TransacoesTmp.cnbandeira, "C"), ;
                            cQtdParcs   WITH TratarNulo(cursor_4c_TransacoesTmp.cqtdparcs, "C"), ;
                            lCancel     WITH (TratarNulo(cursor_4c_TransacoesTmp.cstatus, "C") = "CNC")

                    IF LEN(ALLTRIM(loc_cData)) >= 8
                        REPLACE cnDtTrans WITH CTOD(SUBSTR(loc_cData, 1, 2) + "/" + ;
                            SUBSTR(loc_cData, 3, 2) + "/" + RIGHT(loc_cData, 4))
                    ENDIF
                ENDSCAN

                USE IN cursor_4c_TransacoesTmp
                loc_lSucesso = .T.
            ELSE
                MostrarErro("Erro ao consultar transa" + CHR(231) + CHR(245) + "es TEF:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao buscar transa" + CHR(231) + CHR(245) + "es:" + CHR(13) + loException.Message, "sigmefisBO.BuscarTransacoes")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarParametros - reproduz os QUATRO SqlExecute do Init legado, que a
    * migracao havia perdido: as propriedades existiam DECLARADAS e nunca eram
    * escritas, e HabilitaBotao as le - entao PafEcfs valia sempre 0 e metade
    * das regras de acesso do painel ficava invertida, sem erro nenhum.
    *
    *   .SqlExecute([Select ncchequeps,Sistef,NumIps From SigCdPam],"crSigCdPam")
    *   .SqlExecute([Select VerSitefs, PafEcfs From SigCdPac],"crSigCdPac")
    *   .SqlExecute([Select Count(*) As Qtds from SigFiRx Where Copias = 0],"csSigFiRx")
    *   .SqlExecute([Select estas From SigCdemp where cemps = <_EMPR>],"crEmp")
    *
    * SigCdPam e SigCdPac sao tabelas de linha UNICA de parametro - o legado
    * consulta as duas SEM WHERE e e assim que fica (nenhuma das duas tem
    * coluna de empresa). A de empresa usa go_4c_Sistema.cCodEmpresa, que
    * substitui _EMPR nesta arquitetura, e a coluna de codigo de SigCdEmp e
    * cemps, NAO emps (CLAUDE.md regra #48).
    *
    * Colunas numeric(1,0) chegam NUMERICAS: o 2o argumento de TratarNulo e o
    * VALOR PADRAO, nao um nome de tipo - por isso 0 e "" aqui.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarParametros()
        LOCAL loc_lSucesso, loc_nResultado, loc_cSQL
        loc_lSucesso = .F.

        TRY
            *-- SigCdPam: parametros de TEF / impressao de cheque
            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT ncchequeps, sistef, numips FROM SigCdPam", "cursor_4c_Pam")
            IF loc_nResultado >= 0 AND USED("cursor_4c_Pam") AND !EOF("cursor_4c_Pam")
                SELECT cursor_4c_Pam
                GO TOP
                THIS.this_nNcChequePs = TratarNulo(cursor_4c_Pam.ncchequeps, 0)
                THIS.this_nSistef     = TratarNulo(cursor_4c_Pam.sistef, 0)
                THIS.this_cNumIps     = ALLTRIM(TratarNulo(cursor_4c_Pam.numips, ""))
            ENDIF
            IF USED("cursor_4c_Pam")
                USE IN cursor_4c_Pam
            ENDIF

            *-- SigCdPac: versao do SiTef e flag de operacao em PAF-ECF
            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT versitefs, pafecfs FROM SigCdPac", "cursor_4c_Pac")
            IF loc_nResultado >= 0 AND USED("cursor_4c_Pac") AND !EOF("cursor_4c_Pac")
                SELECT cursor_4c_Pac
                GO TOP
                THIS.this_cVerSitefs = ALLTRIM(TratarNulo(cursor_4c_Pac.versitefs, ""))
                THIS.this_nPafEcfs   = TratarNulo(cursor_4c_Pac.pafecfs, 0)
            ENDIF
            IF USED("cursor_4c_Pac")
                USE IN cursor_4c_Pac
            ENDIF

            *-- SigFiRx sem copia: o legado usa a contagem para decidir a
            *-- visibilidade do botao de Transferencia entre Locais
            IF USED("cursor_4c_RxQtd")
                USE IN cursor_4c_RxQtd
            ENDIF
            loc_nResultado = SQLEXEC(gnConnHandle, ;
                "SELECT COUNT(*) AS qtds FROM SigFiRx WHERE copias = 0", "cursor_4c_RxQtd")
            IF loc_nResultado >= 0 AND USED("cursor_4c_RxQtd") AND !EOF("cursor_4c_RxQtd")
                SELECT cursor_4c_RxQtd
                GO TOP
                THIS.this_nQtdRxSemCopia = TratarNulo(cursor_4c_RxQtd.qtds, 0)
            ENDIF
            IF USED("cursor_4c_RxQtd")
                USE IN cursor_4c_RxQtd
            ENDIF

            *-- UF da empresa corrente (EnviaESTOQUE so vale em Santa Catarina)
            IF USED("cursor_4c_EmpEst")
                USE IN cursor_4c_EmpEst
            ENDIF
            loc_cSQL = "SELECT estas FROM SigCdEmp WHERE cemps = " + ;
                EscaparSQL(ALLTRIM(go_4c_Sistema.cCodEmpresa))
            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpEst")
            IF loc_nResultado >= 0 AND USED("cursor_4c_EmpEst") AND !EOF("cursor_4c_EmpEst")
                SELECT cursor_4c_EmpEst
                GO TOP
                THIS.this_cEstado = ALLTRIM(TratarNulo(cursor_4c_EmpEst.estas, ""))
            ENDIF
            IF USED("cursor_4c_EmpEst")
                USE IN cursor_4c_EmpEst
            ENDIF

            loc_lSucesso = .T.

        CATCH TO loException
            MostrarErro("Erro ao carregar par" + CHR(226) + "metros do sistema:" + CHR(13) + ;
                loException.Message, "sigmefisBO.CarregarParametros")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * CarregarConfiguracaoFiscal - equivalente ao fLerFiscal() do legado.
    *
    * fLerFiscal() era funcao GLOBAL do Fortyus (SIGFUNCS.PRG) e nao veio no
    * acervo, mas NAO e rotina de hardware: ela le o arquivo LOCAL
    * SetFiscal.Ini (formato SDF) para o cursor crSigFiFis. A mesma leitura ja
    * esta portada em FisBO.CarregarDeArquivo (Cadastro de Impressora Fiscal) e
    * a estrutura do cursor e transcrita de la. Chamar fLerFiscal() direto
    * estourava "File does not exist" em RUNTIME (CLAUDE.md regra #13) nos sete
    * botoes do painel que dependiam dele.
    *
    * O cursor conserva o NOME legado crSigFiFis porque os metodos do painel
    * que o consultam o leem por esse alias, como o resto do acervo migrado.
    *--------------------------------------------------------------------------
    PROCEDURE CarregarConfiguracaoFiscal()
        LOCAL loc_lSucesso, loc_cArquivo
        loc_lSucesso = .F.

        TRY
            loc_cArquivo = SYS(5) + SYS(2003) + "\SetFiscal.Ini"

            IF !USED("crSigFiFis")
                CREATE CURSOR crSigFiFis (Portas N(1), Hands C(20), Settings C(20), ;
                    Dtrs L, Rtss L, Imps C(20), Termicas L)
            ENDIF

            SELECT crSigFiFis
            ZAP

            IF FILE(loc_cArquivo)
                APPEND FROM (loc_cArquivo) TYPE SDF
            ENDIF

            SELECT crSigFiFis
            GO TOP
            IF EOF()
                APPEND BLANK
            ENDIF

            *-- Defaults do legado (mesmos de FisBO.CarregarDeArquivo): EMPTY()
            *-- em vez de "= Space(20)" para ficar imune a SET EXACT
            IF EMPTY(crSigFiFis.Settings)
                REPLACE crSigFiFis.Settings WITH "9600,n,8,1"
            ENDIF
            IF EMPTY(crSigFiFis.Imps)
                REPLACE crSigFiFis.Imps WITH "Em Branco   "
            ENDIF
            IF EMPTY(crSigFiFis.Hands)
                REPLACE crSigFiFis.Hands WITH "Em Branco   "
            ENDIF

            THIS.this_cImpressora = ALLTRIM(TratarNulo(crSigFiFis.Imps, ""))

            loc_lSucesso = .T.

        CATCH TO loException
            MostrarErro("Erro ao ler a configura" + CHR(231) + CHR(227) + "o da impressora fiscal" + ;
                " (SetFiscal.Ini):" + CHR(13) + loException.Message, ;
                "sigmefisBO.CarregarConfiguracaoFiscal")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * IdentificarImpressora - transcreve o bloco de SigFiMpF do HabilitaBotao
    * legado: com o numero de fabricacao lido da ECF, consulta SigFiMpF e
    * guarda as tres caracteristicas que decidem visibilidade de botao
    * (ImpMfds -> Visualizacao de Cupom / MFD, Pertos -> Expulsa Cheque,
    * ImpChes -> impressao de cheque) mais o numero do caixa.
    *
    * pertos/impches sao colunas bit: o driver ODBC devolve ora Logico, ora
    * Numerico, entao a leitura passa por ConverterParaLogico (regra #13).
    *
    * Sem leitura de hardware (LeituraFab devolve "" - ver utils\leiturafab.prg)
    * a consulta nao casa com nenhum numero real e tudo fica no default: e o
    * MESMO caminho "impressora nao identificada" que o legado percorre, e nao
    * um valor fabricado (regra #27).
    *--------------------------------------------------------------------------
    PROCEDURE IdentificarImpressora(par_cNoFabricacao)
        LOCAL loc_lAchou, loc_nResultado, loc_cSQL, loc_cFab
        loc_lAchou = .F.

        THIS.this_nImpMfds    = 0
        THIS.this_lPertos     = .F.
        THIS.this_lImpChes    = .F.
        THIS.this_cNoCaixaEcf = ""

        TRY
            loc_cFab = ALLTRIM(IIF(VARTYPE(par_cNoFabricacao) = "C", par_cNoFabricacao, ""))

            IF USED("cursor_4c_SigFiMpF")
                USE IN cursor_4c_SigFiMpF
            ENDIF

            loc_cSQL = "SELECT cncaixas, impmfds, pertos, impches FROM SigFiMpF" + ;
                " WHERE cimpfabs = " + EscaparSQL(loc_cFab)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_SigFiMpF")

            IF loc_nResultado >= 0 AND USED("cursor_4c_SigFiMpF") AND !EOF("cursor_4c_SigFiMpF")
                SELECT cursor_4c_SigFiMpF
                GO TOP
                THIS.this_cNoCaixaEcf = ALLTRIM(TratarNulo(cursor_4c_SigFiMpF.cncaixas, ""))
                THIS.this_nImpMfds    = TratarNulo(cursor_4c_SigFiMpF.impmfds, 0)
                THIS.this_lPertos     = ConverterParaLogico(cursor_4c_SigFiMpF.pertos)
                THIS.this_lImpChes    = ConverterParaLogico(cursor_4c_SigFiMpF.impches)
                loc_lAchou = .T.
            ENDIF

            IF USED("cursor_4c_SigFiMpF")
                USE IN cursor_4c_SigFiMpF
            ENDIF

        CATCH TO loException
            MostrarErro("Erro ao identificar a impressora fiscal (SigFiMpF):" + CHR(13) + ;
                loException.Message, "sigmefisBO.IdentificarImpressora")
        ENDTRY

        RETURN loc_lAchou
    ENDPROC

ENDDEFINE

