# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (14)
- [CONTAINER-VISIVEL] TornarControlesVisiveis() NAO filtra containers ocultos: CNT_4C_IMPCHE, CNT_4C_RODAPE, CNT_4C_TRANSA, CNT_4C_PERIODO, CNT_4C_TXT. Estes containers tem Visible=.F. mas serao forcados a Visible=.T. pelo metodo recursivo.
- [NULL-CURSOR] CREATE CURSOR 'cursor_4c_Transacoes' sem SET NULL ON antes. SQL Server retorna NULLs em muitos campos. Sem SET NULL ON, APPEND FROM falha com 'Field XXX does not accept null values'. Adicionar SET NULL ON antes e SET NULL OFF depois.
- [GRID-WITH] Bloco WITH THIS.cnt_4c_Transa.grd_4c_Dados define .RecordSource E acessa .Column dentro do mesmo WITH. Isso causa 'Unknown member COLUMN1' porque colunas nao sao criadas imediatamente dentro de WITH. SOLUCAO: Mover .RecordSource e .ColumnCount para FORA do WITH (usar referencia explicita: THIS.cnt_4c_Transa.grd_4c_Dados.RecordSource).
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

### FORM (C:\4c\projeto\app\forms\operacionais\Formsigmefis.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (2652 linhas total):

*-- Linhas 8 a 49:
8: * do SCX original, todos ocultos.
9: *
10: * FASE 4/8: Grid e barra de botoes. A barra de acoes do painel (filhos
11: * diretos do form no legado) e o equivalente ao "Grid e botoes CRUD" deste
12: * form OPERACIONAL - cada botao tem Click real, fiel ao SIG.<Botao>.Click
13: * original. A grade de Transacoes TEF (dentro de cnt_4c_Transa) e a unica
14: * grade do form e e a unica acao com SQL genuinamente portavel (via
15: * sigmefisBO.BuscarTransacoes); o restante do painel e administracao de
16: * HARDWARE fiscal (impressora/TEF via porta serial) - as rotinas de
17: * protocolo (RotStatus, LeituraFab, ReducaoZ, SigFiNv, VendaCancel,
18: * FecharCupom, AbreGaveta, etc.) nao existem no acervo portado e ficam
19: * AUSENTES de proposito (regra #27 do CLAUDE.md: funcao de hardware/medicao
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
41: * (Dt_inicial.Valid+LostFocus - so move o foco para Dt_Final, porque o Valid
42: * original compara This.Value com ele mesmo e nunca executa, regra #17) e
43: * ValidarDtFinal (Dt_final.Valid+LostFocus - trava Dt_Final >= Dt_Inicial e
44: * chama ThisForm.SqlDados = THIS.CarregarDados()). Os dois tem guarda de
45: * reentrancia this_lEmValidacao (regra #47), porque cada um move o foco de
46: * dentro do proprio LostFocus. O guard de Banco/Valor que estava embutido no
47: * Ok do painel de cheque virou ValidarParametrosCheque() - a regra governa os
48: * campos deste bloco, entao vira fonte unica aqui e o Click so a CHAMA.
49: * O botao "Tef" (Command1) tenta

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
518:         CREATE CURSOR cursor_4c_Transacoes ;
519:             (cDopes C(20), cnCupoms C(10), cCupomNvs C(20), cnNsus C(12), ;
520:              cnValors N(12,2), cnDtTrans D, cnHrTrans C(8), cStatus C(3), ;
521:              FPags C(12), lCancel L, CupFis N(1), EmpDopNums C(29), ;
522:              cnIdents C(10), cnMRedes C(8), cTpTrans C(2), cnAutoriza C(6), ;
523:              cnBandeira C(20), cQtdParcs C(10))
524:         INDEX ON cnDtTrans TAG Datas
525: 
526:         THIS.AddObject("cnt_4c_Transa", "Container")
527:         WITH THIS.cnt_4c_Transa
528:             .Top     = 159
529:             .Left    = 126
530:             .Width   = 547
531:             .Height  = 282
532:             .Visible = .F.
533:         ENDWITH
534: 
535:         WITH THIS.cnt_4c_Transa
536:             .AddObject("lbl_4c_Titulo", "Label")
537:             WITH .lbl_4c_Titulo
538:                 .Top       = 10
539:                 .Left      = 10
540:                 .AutoSize  = .F.
541:                 .Width     = 300
542:                 .Height    = 17
543:                 .BackStyle = 0
544:                 .Alignment = 0
545:                 .ForeColor = RGB(90, 90, 90)
546:                 .Caption   = "Transa" + CHR(231) + CHR(245) + "es Efetuadas"
547:             ENDWITH
548: 
549:             .AddObject("lin_4c_Line1", "Line")
550:             WITH .lin_4c_Line1
551:                 .Top    = 31
552:                 .Left   = 10
553:                 .Width  = 332
554:                 .Height = 0

*-- Linhas 570 a 951:
570:                 .Height  = 100
571:                 .Caption = "\<Tef"
572:             ENDWITH
573:             BINDEVENT(.cmd_4c_Tef, "Click", THIS, "CmdTefClick")
574: 
575:             .AddObject("shp_4c_Shape1", "Shape")
576:             WITH .shp_4c_Shape1
577:                 .Top    = 12
578:                 .Left   = 449
579:                 .Width  = 90
580:                 .Height = 110
581:             ENDWITH
582: 
583:             .AddObject("cmd_4c_Ok", "CommandButton")
584:             WITH .cmd_4c_Ok
585:                 .Top     = 17
586:                 .Left    = 454
587:                 .Width   = 80
588:                 .Height  = 100
589:                 .Caption = "\<Ok"
590:             ENDWITH
591:             BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdTransaOkClick")
592:         ENDWITH
593: 
594:         *-- Cnt_periodo (SIG.CntTransa.Cnt_periodo) - filtro de datas da grade
595:         THIS.cnt_4c_Transa.AddObject("cnt_4c_Periodo", "Container")
596:         WITH THIS.cnt_4c_Transa.cnt_4c_Periodo
597:             .Top         = 40
598:             .Left        = 11
599:             .Width       = 267
600:             .Height      = 36
601:             .BackStyle   = 0
602:             .BorderWidth = 0
603:             .Visible     = .T.
604:         ENDWITH
605: 
606:         WITH THIS.cnt_4c_Transa.cnt_4c_Periodo
607:             .AddObject("lbl_4c_Label1", "Label")
608:             WITH .lbl_4c_Label1
609:                 .Top       = 9
610:                 .Left      = 11
611:                 .Width     = 58
612:                 .Height    = 15
613:                 .BackStyle = 0
614:                 .Alignment = 0
615:                 .ForeColor = RGB(90, 90, 90)
616:                 .Caption   = "Per" + CHR(237) + "odo : "
617:             ENDWITH
618: 
619:             .AddObject("txt_4c_Dt_inicial", "TextBox")
620:             WITH .txt_4c_Dt_inicial
621:                 .Top    = 6
622:                 .Left   = 73
623:                 .Width  = 80
624:                 .Height = 23
625:                 .Value  = {}
626:             ENDWITH
627:             BINDEVENT(.txt_4c_Dt_inicial, "LostFocus", THIS, "ValidarDtInicial")
628: 
629:             .AddObject("lbl_4c_Label2", "Label")
630:             WITH .lbl_4c_Label2
631:                 .Top       = 9
632:                 .Left      = 158
633:                 .Width     = 15
634:                 .Height    = 15
635:                 .BackStyle = 0
636:                 .Alignment = 0
637:                 .ForeColor = RGB(90, 90, 90)
638:                 .Caption   = "a"
639:             ENDWITH
640: 
641:             .AddObject("txt_4c_Dt_final", "TextBox")
642:             WITH .txt_4c_Dt_final
643:                 .Top    = 6
644:                 .Left   = 170
645:                 .Width  = 80
646:                 .Height = 23
647:                 .Value  = {}
648:             ENDWITH
649:             BINDEVENT(.txt_4c_Dt_final, "LostFocus", THIS, "ValidarDtFinal")
650:         ENDWITH
651: 
652:         THIS.ConfigurarGradeTransacoes()
653:     ENDPROC
654: 
655:     *--------------------------------------------------------------------------
656:     * ConfigurarGradeTransacoes - grd_4c_Dados dentro de cnt_4c_Transa
657:     *--------------------------------------------------------------------------
658:     PROTECTED PROCEDURE ConfigurarGradeTransacoes()
659:         THIS.cnt_4c_Transa.AddObject("grd_4c_Dados", "Grid")
660: 
661:         WITH THIS.cnt_4c_Transa.grd_4c_Dados
662:             .Top         = 85
663:             .Left        = 12
664:             .Width       = 519
665:             .Height      = 150
666:             .RecordSource = "cursor_4c_Transacoes"
667:             .ColumnCount  = 12
668:             .ReadOnly     = .T.
669:             .FontSize     = 8
670: 
671:             .Column1.ControlSource     = "cursor_4c_Transacoes.cnValors"
672:             .Column1.Movable           = .F.
673:             .Column1.Resizable         = .F.
674:             .Column1.Width             = 75
675:             .Column1.Header1.Caption   = "Valor"
676:             .Column1.Header1.Alignment = 2
677: 
678:             .Column2.ControlSource     = "cursor_4c_Transacoes.cnMRedes"
679:             .Column2.Movable           = .F.
680:             .Column2.Resizable         = .F.
681:             .Column2.Width             = 75
682:             .Column2.Header1.Caption   = "Adquirente"
683:             .Column2.Header1.Alignment = 2
684: 
685:             .Column3.ControlSource     = "cursor_4c_Transacoes.cTpTrans"
686:             .Column3.Movable           = .F.
687:             .Column3.Resizable         = .F.
688:             .Column3.Width             = 75
689:             .Column3.Header1.Caption   = "Tipo Trans"
690:             .Column3.Header1.Alignment = 2
691: 
692:             .Column4.ControlSource     = "cursor_4c_Transacoes.cnNsus"
693:             .Column4.Movable           = .F.
694:             .Column4.Resizable         = .F.
695:             .Column4.Width             = 78
696:             .Column4.Header1.Caption   = "NSU"
697:             .Column4.Header1.Alignment = 2
698: 
699:             .Column5.ControlSource     = "cursor_4c_Transacoes.cnAutoriza"
700:             .Column5.Movable           = .F.
701:             .Column5.Resizable         = .F.
702:             .Column5.Width             = 78
703:             .Column5.Header1.Caption   = "Autoriza" + CHR(231) + CHR(227) + "o"
704:             .Column5.Header1.Alignment = 2
705: 
706:             .Column6.ControlSource     = "cursor_4c_Transacoes.cQtdParcs"
707:             .Column6.Movable           = .F.
708:             .Column6.Resizable         = .F.
709:             .Column6.Width             = 78
710:             .Column6.Header1.Caption   = "Qtde Parcs"
711:             .Column6.Header1.Alignment = 2
712: 
713:             .Column7.ControlSource     = "cursor_4c_Transacoes.cnDtTrans"
714:             .Column7.Movable           = .F.
715:             .Column7.Resizable         = .F.
716:             .Column7.Width             = 65
717:             .Column7.Alignment         = 2
718:             .Column7.Header1.Caption   = "Data"
719:             .Column7.Header1.Alignment = 2
720:             .Column7.Text1.Alignment   = 2
721: 
722:             .Column8.ControlSource     = "cursor_4c_Transacoes.cnHrTrans"
723:             .Column8.Movable           = .F.
724:             .Column8.Resizable         = .F.
725:             .Column8.Width             = 55
726:             .Column8.Header1.Caption   = "Hora"
727:             .Column8.Header1.Alignment = 2
728: 
729:             .Column9.ControlSource     = "cursor_4c_Transacoes.cnBandeira"
730:             .Column9.Movable           = .F.
731:             .Column9.Resizable         = .F.
732:             .Column9.Width             = 55
733:             .Column9.Header1.Caption   = "Bandeira"
734:             .Column9.Header1.Alignment = 2
735: 
736:             .Column10.ControlSource     = "cursor_4c_Transacoes.cCupomNvs"
737:             .Column10.Movable           = .F.
738:             .Column10.Resizable         = .F.
739:             .Column10.Width             = 70
740:             .Column10.Header1.Caption   = "Rede"
741:             .Column10.Header1.Alignment = 2
742: 
743:             .Column11.ControlSource     = "cursor_4c_Transacoes.cnCupoms"
744:             .Column11.Movable           = .F.
745:             .Column11.Resizable         = .F.
746:             .Column11.Width             = 60
747:             .Column11.Header1.Caption   = "Cupom"
748:             .Column11.Header1.Alignment = 2
749: 
750:             .Column12.ControlSource     = "cursor_4c_Transacoes.cDopes"
751:             .Column12.Movable           = .F.
752:             .Column12.Resizable         = .F.
753:             .Column12.Width             = 120
754:             .Column12.Header1.Caption   = "Opera" + CHR(231) + CHR(227) + "o"
755:             .Column12.Header1.Alignment = 2
756: 
757:             .FontSize = 8
758:             .SetAll("DynamicForeColor", ;
759:                 "IIF(cursor_4c_Transacoes.lCancel, RGB(255,0,0), RGB(0,0,0))", "Column")
760:             .RecordMark   = .F.
761:             .DeleteMark   = .F.
762:         ENDWITH
763:     ENDPROC
764: 
765:     *--------------------------------------------------------------------------
766:     * cnt_4c_Reducao - Confirmacao de Reducao Z (SIG.CntReducao, ocupa o form)
767:     *--------------------------------------------------------------------------
768:     PROTECTED PROCEDURE ConfigurarContainerReducao()
769:         THIS.AddObject("cnt_4c_Reducao", "Container")
770:         WITH THIS.cnt_4c_Reducao
771:             .Top     = 0
772:             .Left    = 0
773:             .Width   = THIS.Width
774:             .Height  = THIS.Height
775:             .Visible = .F.
776:         ENDWITH
777: 
778:         WITH THIS.cnt_4c_Reducao
779:             .AddObject("lbl_4c_Label1", "Label")
780:             WITH .lbl_4c_Label1
781:                 .Top       = 171
782:                 .Left      = 169
783:                 .AutoSize  = .F.
784:                 .WordWrap  = .T.
785:                 .Width     = 461
786:                 .Height    = 257
787:                 .BackStyle = 0
788:                 .Alignment = 0
789:                 .ForeColor = RGB(90, 90, 90)
790:                 .Caption   = "Esta Opera" + CHR(231) + CHR(227) + "o ir" + CHR(225) + " Encerrar as Vendas do Dia. Novas Vendas s" + ;
791:                     CHR(243) + " poder" + CHR(227) + "o ser feitas Amanh" + CHR(227) + "." + SPACE(60) + ;
792:                     "Confirma o Fechamento?"
793:             ENDWITH
794: 
795:             .AddObject("shp_4c_Shape3", "Shape")
796:             WITH .shp_4c_Shape3
797:                 .Top    = 12
798:                 .Left   = 618
799:                 .Width  = 172
800:                 .Height = 110
801:             ENDWITH
802: 
803:             .AddObject("cmd_4c_Ok", "CommandButton")
804:             WITH .cmd_4c_Ok
805:                 .Top     = 17
806:                 .Left    = 623
807:                 .Width   = 80
808:                 .Height  = 100
809:                 .Caption = "\<Ok"
810:             ENDWITH
811:             BINDEVENT(.cmd_4c_Ok, "Click", THIS, "CmdReducaoOkClick")
812: 
813:             .AddObject("cmd_4c_Cancela", "CommandButton")
814:             WITH .cmd_4c_Cancela
815:                 .Top     = 17
816:                 .Left    = 704
817:                 .Width   = 80
818:                 .Height  = 100
819:                 .Caption = "\<Cancelar"
820:             ENDWITH
821:             BINDEVENT(.cmd_4c_Cancela, "Click", THIS, "CmdReducaoCancelaClick")
822:         ENDWITH
823:     ENDPROC
824: 
825:     *--------------------------------------------------------------------------
826:     * cnt_4c_Txt - Container auxiliar de texto (SIG.CntTxt, ocupa o form)
827:     *--------------------------------------------------------------------------
828:     PROTECTED PROCEDURE ConfigurarContainerTxt()
829:         THIS.AddObject("cnt_4c_Txt", "Container")
830:         WITH THIS.cnt_4c_Txt
831:             .Top     = 0
832:             .Left    = 0
833:             .Width   = THIS.Width
834:             .Height  = THIS.Height
835:             .Visible = .F.
836:         ENDWITH
837: 
838:         WITH THIS.cnt_4c_Txt
839:             .AddObject("lbl_4c_Label1", "Label")
840:             WITH .lbl_4c_Label1
841:                 .Top       = 24
842:                 .Left      = 6
843:                 .AutoSize  = .F.
844:                 .Width     = 524
845:                 .Height    = 22
846:                 .BackStyle = 0
847:                 .Alignment = 0
848:                 .ForeColor = RGB(90, 90, 90)
849:                 .Caption   = ""
850:             ENDWITH
851:         ENDWITH
852:     ENDPROC
853: 
854:     *--------------------------------------------------------------------------
855:     * TornarControlesVisiveis - Torna visiveis os controles diretos do form.
856:     * Os cinco containers flutuantes NAO sao tornados visiveis aqui (o legado
857:     * so os exibe por acao de botao - Fase 7/8), mas seus filhos SAO
858:     * recursivamente preparados para quando o container for aberto.
859:     *--------------------------------------------------------------------------
860:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
861:         LOCAL loc_nI, loc_oObjeto
862: 
863:         IF VARTYPE(par_oContainer) != "O"
864:             RETURN
865:         ENDIF
866: 
867:         FOR loc_nI = 1 TO par_oContainer.ControlCount
868:             loc_oObjeto = par_oContainer.Controls(loc_nI)
869: 
870:             IF VARTYPE(loc_oObjeto) = "O"
871:                 IF INLIST(UPPER(loc_oObjeto.Name), "CNT_4C_IMPCHE", "CNT_4C_RODAPE", ;
872:                         "CNT_4C_TRANSA", "CNT_4C_REDUCAO", "CNT_4C_TXT")
873:                     *-- Container flutuante: nao expor, mas preparar os filhos
874:                     IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
875:                         THIS.TornarControlesVisiveis(loc_oObjeto)
876:                     ENDIF
877:                     LOOP
878:                 ENDIF
879: 
880:                 IF INLIST(UPPER(loc_oObjeto.Name), "CMD_4C_FISLEITURA", "CMD_4C_CADFINALIZA", ;
881:                         "CMD_4C_FINBEMATECH", "CMD_4C_RECUPOM", "CMD_4C_RETEF", ;
882:                         "CMD_4C_EXCNFIS", "CMD_4C_CMDTRANS", "CMD_4C_TRANSACAO")
883:                     *-- Botao que nasce oculto no legado (depende do modelo de
884:                     *-- impressora fiscal configurado) - nao forcar Visible=.T.
885:                     LOOP
886:                 ENDIF
887: 
888:                 IF PEMSTATUS(loc_oObjeto, "Visible", 5)
889:                     loc_oObjeto.Visible = .T.
890:                 ENDIF
891: 
892:                 IF UPPER(loc_oObjeto.BaseClass) = "PAGEFRAME"
893:                     LOCAL loc_nP
894:                     FOR loc_nP = 1 TO loc_oObjeto.PageCount
895:                         THIS.TornarControlesVisiveis(loc_oObjeto.Pages(loc_nP))
896:                     ENDFOR
897:                 ENDIF
898: 
899:                 IF PEMSTATUS(loc_oObjeto, "ControlCount", 5)
900:                     THIS.TornarControlesVisiveis(loc_oObjeto)
901:                 ENDIF
902:             ENDIF
903:         ENDFOR
904:     ENDPROC
905: 
906:     *--------------------------------------------------------------------------
907:     * KeyPress - replica a tabela de atalhos do SIG.KeyPress legado. Teclas de
908:     * funcao chegam com codigo NEGATIVO no KeyPress de Form (F2=-1 .. F9=-8);
909:     * as combinacoes Ctrl+F2/F3/F5 do legado usam os codigos 95/96/98.
910:     *--------------------------------------------------------------------------
911:     PROCEDURE KeyPress(par_nKeyCode, par_nShiftAltCtrl)
912:         DO CASE
913:             CASE par_nKeyCode = -1 AND THIS.cmd_4c_RelatX.Visible
914:                 NODEFAULT
915:                 THIS.cmd_4c_RelatX.Click()
916: 
917:             CASE par_nKeyCode = -2 AND THIS.cmd_4c_ReducaoZ.Visible
918:                 NODEFAULT
919:                 THIS.cmd_4c_ReducaoZ.Click()
920: 
921:             CASE par_nKeyCode = -3 AND THIS.cmd_4c_RotStatus.Visible
922:                 NODEFAULT
923:                 THIS.cmd_4c_RotStatus.Click()
924: 
925:             CASE par_nKeyCode = -4 AND THIS.cmd_4c_AbreGaveta.Visible
926:                 NODEFAULT
927:                 THIS.cmd_4c_AbreGaveta.Click()
928: 
929:             CASE par_nKeyCode = -5 AND THIS.cmd_4c_ImprChe.Visible
930:                 NODEFAULT
931:                 THIS.cmd_4c_ImprChe.Click()
932: 
933:             CASE par_nKeyCode = -6 AND THIS.cmd_4c_FisLeitura.Visible
934:                 NODEFAULT
935:                 THIS.cmd_4c_FisLeitura.Click()
936: 
937:             CASE par_nKeyCode = -7
938:                 NODEFAULT
939:                 THIS.cmd_4c_Transacao.Click()
940: 
941:             CASE par_nKeyCode = -8 AND THIS.cmd_4c_CmdExpulsa.Visible
942:                 NODEFAULT
943:                 THIS.cmd_4c_CmdExpulsa.Click()
944: 
945:             CASE par_nKeyCode = 95 AND THIS.cmd_4c_ReCupom.Visible
946:                 NODEFAULT
947:                 THIS.cmd_4c_ReCupom.Click()
948: 
949:             CASE par_nKeyCode = 96 AND THIS.cmd_4c_ReTEF.Visible
950:                 NODEFAULT
951:                 THIS.cmd_4c_ReTEF.Click()

*-- Linhas 961 a 1418:
961:     * form no legado, SIG.RelatX .. SIG.EnviaESTOQUE + SIG.Sair). Posicao,
962:     * tamanho e Visible inicial sao EXATOS ao SCX original (layout.json).
963:     *--------------------------------------------------------------------------
964:     PROTECTED PROCEDURE ConfigurarBotoesPrincipais()
965:         THIS.AddObject("cmd_4c_RelatX", "CommandButton")
966:         WITH THIS.cmd_4c_RelatX
967:             .Top = 16
968:             .Left = 165
969:             .Width = 80
970:             .Height = 100
971:             .Caption = "Leitura \<X"
972:             .Visible = .T.
973:         ENDWITH
974:         BINDEVENT(THIS.cmd_4c_RelatX, "Click", THIS, "CmdRelatXClick")
975: 
976:         THIS.AddObject("cmd_4c_ReducaoZ", "CommandButton")
977:         WITH THIS.cmd_4c_ReducaoZ
978:             .Top = 16
979:             .Left = 263
980:             .Width = 80
981:             .Height = 100
982:             .Caption = "Redu" + CHR(231) + CHR(227) + "o \<Z"
983:             .Visible = .T.
984:         ENDWITH
985:         BINDEVENT(THIS.cmd_4c_ReducaoZ, "Click", THIS, "CmdReducaoZClick")
986: 
987:         THIS.AddObject("cmd_4c_RotStatus", "CommandButton")
988:         WITH THIS.cmd_4c_RotStatus
989:             .Top = 16
990:             .Left = 67
991:             .Width = 80
992:             .Height = 100
993:             .Caption = "<F4>\<Status"
994:             .Visible = .T.
995:         ENDWITH
996:         BINDEVENT(THIS.cmd_4c_RotStatus, "Click", THIS, "CmdRotStatusClick")
997: 
998:         THIS.AddObject("cmd_4c_AdiHora", "CommandButton")
999:         WITH THIS.cmd_4c_AdiHora
1000:             .Top = 365
1001:             .Left = 557
1002:             .Width = 80
1003:             .Height = 100
1004:             .Caption = "Adianta U\<ma Hora"
1005:             .Visible = .T.
1006:         ENDWITH
1007:         BINDEVENT(THIS.cmd_4c_AdiHora, "Click", THIS, "CmdAdiHoraClick")
1008: 
1009:         THIS.AddObject("cmd_4c_AtraHora", "CommandButton")
1010:         WITH THIS.cmd_4c_AtraHora
1011:             .Top = 132
1012:             .Left = 361
1013:             .Width = 80
1014:             .Height = 100
1015:             .Caption = "A\<trasa Uma Hora"
1016:             .Visible = .T.
1017:         ENDWITH
1018:         BINDEVENT(THIS.cmd_4c_AtraHora, "Click", THIS, "CmdAtraHoraClick")
1019: 
1020:         THIS.AddObject("cmd_4c_VendaCancel", "CommandButton")
1021:         WITH THIS.cmd_4c_VendaCancel
1022:             .Top = 248
1023:             .Left = 67
1024:             .Width = 80
1025:             .Height = 100
1026:             .Caption = "\<Cancela Venda"
1027:             .Visible = .T.
1028:         ENDWITH
1029:         BINDEVENT(THIS.cmd_4c_VendaCancel, "Click", THIS, "CmdVendaCancelClick")
1030: 
1031:         THIS.AddObject("cmd_4c_FisOper", "CommandButton")
1032:         WITH THIS.cmd_4c_FisOper
1033:             .Top = 364
1034:             .Left = 67
1035:             .Width = 80
1036:             .Height = 100
1037:             .Caption = "Programa \<Operador"
1038:             .Visible = .T.
1039:         ENDWITH
1040:         BINDEVENT(THIS.cmd_4c_FisOper, "Click", THIS, "CmdFisOperClick")
1041: 
1042:         THIS.AddObject("cmd_4c_SigFiNv", "CommandButton")
1043:         WITH THIS.cmd_4c_SigFiNv
1044:             .Top = 132
1045:             .Left = 557
1046:             .Width = 80
1047:             .Height = 100
1048:             .Caption = "\<Finaliza Venda Incompleta"
1049:             .Visible = .T.
1050:         ENDWITH
1051:         BINDEVENT(THIS.cmd_4c_SigFiNv, "Click", THIS, "CmdSigFiNvClick")
1052: 
1053:         THIS.AddObject("cmd_4c_Rodape", "CommandButton")
1054:         WITH THIS.cmd_4c_Rodape
1055:             .Top = 479
1056:             .Left = 67
1057:             .Width = 80
1058:             .Height = 100
1059:             .Caption = "Cadastro de \<Rodap" + CHR(233)
1060:             .Visible = .T.
1061:         ENDWITH
1062:         BINDEVENT(THIS.cmd_4c_Rodape, "Click", THIS, "CmdRodapeClick")
1063: 
1064:         THIS.AddObject("cmd_4c_FisLeitura", "CommandButton")
1065:         WITH THIS.cmd_4c_FisLeitura
1066:             .Top = 132
1067:             .Left = 652
1068:             .Width = 80
1069:             .Height = 100
1070:             .Caption = "<F7>\<Leitura Mem" + CHR(243) + "ria Fiscal"
1071:             .Visible = .F.
1072:         ENDWITH
1073:         BINDEVENT(THIS.cmd_4c_FisLeitura, "Click", THIS, "CmdFisLeituraClick")
1074: 
1075:         THIS.AddObject("cmd_4c_CadFinaliza", "CommandButton")
1076:         WITH THIS.cmd_4c_CadFinaliza
1077:             .Top = 479
1078:             .Left = 263
1079:             .Width = 80
1080:             .Height = 100
1081:             .Caption = "C\<adastro Finalizadoras"
1082:             .Visible = .F.
1083:         ENDWITH
1084:         BINDEVENT(THIS.cmd_4c_CadFinaliza, "Click", THIS, "CmdCadFinalizaClick")
1085: 
1086:         THIS.AddObject("cmd_4c_FinalCupVinc", "CommandButton")
1087:         WITH THIS.cmd_4c_FinalCupVinc
1088:             .Top = 248
1089:             .Left = 165
1090:             .Width = 80
1091:             .Height = 100
1092:             .Caption = "Finaliza C\<upom Vinculado"
1093:             .Visible = .T.
1094:         ENDWITH
1095:         BINDEVENT(THIS.cmd_4c_FinalCupVinc, "Click", THIS, "CmdFinalCupVincClick")
1096: 
1097:         THIS.AddObject("cmd_4c_FechaCupom", "CommandButton")
1098:         WITH THIS.cmd_4c_FechaCupom
1099:             .Top = 248
1100:             .Left = 263
1101:             .Width = 80
1102:             .Height = 100
1103:             .Caption = "F\<echa Cupom "
1104:             .Visible = .T.
1105:         ENDWITH
1106:         BINDEVENT(THIS.cmd_4c_FechaCupom, "Click", THIS, "CmdFechaCupomClick")
1107: 
1108:         THIS.AddObject("cmd_4c_AbreGaveta", "CommandButton")
1109:         WITH THIS.cmd_4c_AbreGaveta
1110:             .Top = 248
1111:             .Left = 557
1112:             .Width = 80
1113:             .Height = 100
1114:             .Caption = "<F5>Abre \<Gaveta"
1115:             .Visible = .T.
1116:         ENDWITH
1117:         BINDEVENT(THIS.cmd_4c_AbreGaveta, "Click", THIS, "CmdAbreGavetaClick")
1118: 
1119:         THIS.AddObject("cmd_4c_ImprChe", "CommandButton")
1120:         WITH THIS.cmd_4c_ImprChe
1121:             .Top = 364
1122:             .Left = 263
1123:             .Width = 80
1124:             .Height = 100
1125:             .Caption = "<F6>Imprime C\<hq"
1126:             .Visible = .T.
1127:         ENDWITH
1128:         BINDEVENT(THIS.cmd_4c_ImprChe, "Click", THIS, "CmdImprCheClick")
1129: 
1130:         THIS.AddObject("cmd_4c_FinBematech", "CommandButton")
1131:         WITH THIS.cmd_4c_FinBematech
1132:             .Top = 479
1133:             .Left = 165
1134:             .Width = 80
1135:             .Height = 100
1136:             .Caption = "F\<inalizadora BEMATECH"
1137:             .Visible = .F.
1138:         ENDWITH
1139:         BINDEVENT(THIS.cmd_4c_FinBematech, "Click", THIS, "CmdFinBematechClick")
1140: 
1141:         THIS.AddObject("cmd_4c_CmdExpulsa", "CommandButton")
1142:         WITH THIS.cmd_4c_CmdExpulsa
1143:             .Top = 364
1144:             .Left = 165
1145:             .Width = 80
1146:             .Height = 100
1147:             .Caption = "<F9> Expulsa Cheque"
1148:             .Visible = .T.
1149:         ENDWITH
1150:         BINDEVENT(THIS.cmd_4c_CmdExpulsa, "Click", THIS, "CmdExpulsarChequeClick")
1151: 
1152:         THIS.AddObject("cmd_4c_ReCupom", "CommandButton")
1153:         WITH THIS.cmd_4c_ReCupom
1154:             .Top = 248
1155:             .Left = 361
1156:             .Width = 80
1157:             .Height = 100
1158:             .Caption = "<Crt+F2> Cupom A\<dicional"
1159:             .Visible = .F.
1160:         ENDWITH
1161:         BINDEVENT(THIS.cmd_4c_ReCupom, "Click", THIS, "CmdReCupomClick")
1162: 
1163:         THIS.AddObject("cmd_4c_ReTEF", "CommandButton")
1164:         WITH THIS.cmd_4c_ReTEF
1165:             .Top = 16
1166:             .Left = 557
1167:             .Width = 80
1168:             .Height = 100
1169:             .Caption = "<Crt+F3> Reimp TEF"
1170:             .Visible = .F.
1171:         ENDWITH
1172:         BINDEVENT(THIS.cmd_4c_ReTEF, "Click", THIS, "CmdReTEFClick")
1173: 
1174:         THIS.AddObject("cmd_4c_ExcNFis", "CommandButton")
1175:         WITH THIS.cmd_4c_ExcNFis
1176:             .Top = 132
1177:             .Left = 459
1178:             .Width = 80
1179:             .Height = 100
1180:             .Caption = "<Crt+F5> Canc Comp N Fiscal"
1181:             .Visible = .F.
1182:         ENDWITH
1183:         BINDEVENT(THIS.cmd_4c_ExcNFis, "Click", THIS, "CmdExcNFisClick")
1184: 
1185:         THIS.AddObject("cmd_4c_CmdTrans", "CommandButton")
1186:         WITH THIS.cmd_4c_CmdTrans
1187:             .Top = 248
1188:             .Left = 459
1189:             .Width = 80
1190:             .Height = 100
1191:             .Caption = "T\<ransfer" + CHR(234) + "ncia entre Locais"
1192:             .Visible = .F.
1193:         ENDWITH
1194:         BINDEVENT(THIS.cmd_4c_CmdTrans, "Click", THIS, "CmdTransferenciaLocaisClick")
1195: 
1196:         THIS.AddObject("cmd_4c_Command1", "CommandButton")
1197:         WITH THIS.cmd_4c_Command1
1198:             .Top = 364
1199:             .Left = 459
1200:             .Width = 80
1201:             .Height = 100
1202:             .Caption = "Verifica \<PinPad"
1203:             .Visible = .T.
1204:         ENDWITH
1205:         BINDEVENT(THIS.cmd_4c_Command1, "Click", THIS, "CmdVerificarPinPadClick")
1206: 
1207:         THIS.AddObject("cmd_4c_CmdCupom", "CommandButton")
1208:         WITH THIS.cmd_4c_CmdCupom
1209:             .Top = 132
1210:             .Left = 165
1211:             .Width = 80
1212:             .Height = 100
1213:             .Caption = "\<Visualiza" + CHR(231) + CHR(227) + "o de Cupom"
1214:             .Visible = .T.
1215:         ENDWITH
1216:         BINDEVENT(THIS.cmd_4c_CmdCupom, "Click", THIS, "CmdVisualizarCupomClick")
1217: 
1218:         THIS.AddObject("cmd_4c_Command2", "CommandButton")
1219:         WITH THIS.cmd_4c_Command2
1220:             .Top = 246
1221:             .Left = 653
1222:             .Width = 80
1223:             .Height = 100
1224:             .Caption = "\<Inicializa Movimento"
1225:             .Visible = .T.
1226:         ENDWITH
1227:         BINDEVENT(THIS.cmd_4c_Command2, "Click", THIS, "CmdInicializarMovimentoClick")
1228: 
1229:         THIS.AddObject("cmd_4c_Command3", "CommandButton")
1230:         WITH THIS.cmd_4c_Command3
1231:             .Top = 364
1232:             .Left = 361
1233:             .Width = 80
1234:             .Height = 100
1235:             .Caption = "\<RFD"
1236:             .Visible = .T.
1237:         ENDWITH
1238:         BINDEVENT(THIS.cmd_4c_Command3, "Click", THIS, "CmdRfdClick")
1239: 
1240:         THIS.AddObject("cmd_4c_Command4", "CommandButton")
1241:         WITH THIS.cmd_4c_Command4
1242:             .Top = 364
1243:             .Left = 654
1244:             .Width = 80
1245:             .Height = 100
1246:             .Caption = "Cadastro de RFD"
1247:             .Visible = .T.
1248:         ENDWITH
1249:         BINDEVENT(THIS.cmd_4c_Command4, "Click", THIS, "CmdCadastroRfdClick")
1250: 
1251:         THIS.AddObject("cmd_4c_Command5", "CommandButton")
1252:         WITH THIS.cmd_4c_Command5
1253:             .Top = 132
1254:             .Left = 67
1255:             .Width = 80
1256:             .Height = 100
1257:             .Caption = "\<MFD - TDM Cotepe52"
1258:             .Visible = .T.
1259:         ENDWITH
1260:         BINDEVENT(THIS.cmd_4c_Command5, "Click", THIS, "CmdMfdCotepe52Click")
1261: 
1262:         THIS.AddObject("cmd_4c_Sair", "CommandButton")
1263:         WITH THIS.cmd_4c_Sair
1264:             .Top = 17
1265:             .Left = 706
1266:             .Width = 75
1267:             .Height = 75
1268:             .Caption = "\<Encerrar"
1269:             .Visible = .T.
1270:         ENDWITH
1271:         BINDEVENT(THIS.cmd_4c_Sair, "Click", THIS, "CmdSairClick")
1272: 
1273:         THIS.AddObject("cmd_4c_Command6", "CommandButton")
1274:         WITH THIS.cmd_4c_Command6
1275:             .Top = 479
1276:             .Left = 557
1277:             .Width = 80
1278:             .Height = 100
1279:             .Caption = "Cadastro Tributos"
1280:             .Visible = .T.
1281:         ENDWITH
1282:         BINDEVENT(THIS.cmd_4c_Command6, "Click", THIS, "CmdCadastroTributosClick")
1283: 
1284:         THIS.AddObject("cmd_4c_Command7", "CommandButton")
1285:         WITH THIS.cmd_4c_Command7
1286:             .Top = 479
1287:             .Left = 361
1288:             .Width = 80
1289:             .Height = 100
1290:             .Caption = "Cadastro Forma Pagto"
1291:             .Visible = .T.
1292:         ENDWITH
1293:         BINDEVENT(THIS.cmd_4c_Command7, "Click", THIS, "CmdCadastroFormaPagtoClick")
1294: 
1295:         THIS.AddObject("cmd_4c_Command8", "CommandButton")
1296:         WITH THIS.cmd_4c_Command8
1297:             .Top = 479
1298:             .Left = 654
1299:             .Width = 80
1300:             .Height = 100
1301:             .Caption = "Cadastro N" + CHR(227) + "o Fiscal"
1302:             .Visible = .T.
1303:         ENDWITH
1304:         BINDEVENT(THIS.cmd_4c_Command8, "Click", THIS, "CmdCadastroNaoFiscalClick")
1305: 
1306:         THIS.AddObject("cmd_4c_CmdRelGer", "CommandButton")
1307:         WITH THIS.cmd_4c_CmdRelGer
1308:             .Top = 479
1309:             .Left = 459
1310:             .Width = 80
1311:             .Height = 100
1312:             .Caption = "Cadastro Rel Gerencial"
1313:             .Visible = .T.
1314:         ENDWITH
1315:         BINDEVENT(THIS.cmd_4c_CmdRelGer, "Click", THIS, "CmdCadastroRelGerencialClick")
1316: 
1317:         THIS.AddObject("cmd_4c_Transacao", "CommandButton")
1318:         WITH THIS.cmd_4c_Transacao
1319:             .Top = 16
1320:             .Left = 460
1321:             .Width = 80
1322:             .Height = 100
1323:             .Caption = "<F8>\<Transa" + CHR(231) + CHR(245) + "es Efetuadas"
1324:             .Visible = .F.
1325:         ENDWITH
1326:         BINDEVENT(THIS.cmd_4c_Transacao, "Click", THIS, "CmdTransacaoClick")
1327: 
1328:         THIS.AddObject("cmd_4c_Command10", "CommandButton")
1329:         WITH THIS.cmd_4c_Command10
1330:             .Top = 16
1331:             .Left = 362
1332:             .Width = 80
1333:             .Height = 100
1334:             .Caption = "Comandos ADM TEF"
1335:             .Visible = .T.
1336:         ENDWITH
1337:         BINDEVENT(THIS.cmd_4c_Command10, "Click", THIS, "CmdComandosAdmTefClick")
1338: 
1339:         THIS.AddObject("cmd_4c_EnviaESTOQUE", "CommandButton")
1340:         WITH THIS.cmd_4c_EnviaESTOQUE
1341:             .Top = 132
1342:             .Left = 265
1343:             .Width = 80
1344:             .Height = 100
1345:             .Caption = "Gerar XML ao FISCO - ESTOQUE"
1346:             .Visible = .T.
1347:         ENDWITH
1348:         BINDEVENT(THIS.cmd_4c_EnviaESTOQUE, "Click", THIS, "CmdEnviaEstoqueClick")
1349:     ENDPROC
1350: 
1351:     *--------------------------------------------------------------------------
1352:     * AjustarAcessoBotoes - transcricao do "PROCEDURE habilitabotao" do legado
1353:     * (296 linhas do SCX), que o legado chama no FIM do Init e de novo a cada
1354:     * fechamento de painel flutuante.
1355:     *
1356:     * Tres partes, e todas as tres sao regra - a migracao anterior so tinha a
1357:     * primeira metade da primeira:
1358:     *
1359:     *   1. bloco "With Thisform": Enabled por fChecaAcesso + PafEcfs, e o
1360:     *      ESPELHAMENTO .Visible = .Enabled. O legado ESCONDE o botao sem
1361:     *      acesso, nao apenas o desabilita - sem o espelhamento a tela mostra
1362:     *      uma grade de botoes cinza que o legado nunca exibiu (PILAR 1).
1363:     *   2. DO CASE pelo MODELO da ECF configurada (crSigFiFis.Imps): cada
1364:     *      marca expoe um conjunto DIFERENTE de botoes. Achatar isso em
1365:     *      "sempre fChecaAcesso" (como estava) mostra, por exemplo, Imprime
1366:     *      Cheque em impressora que nao imprime cheque.
1367:     *   3. visibilidade do Expulsa Cheque pela coluna Pertos de SigFiMpF.
1368:     *
1369:     * As condicoes que CERCAM cada regra fazem parte dela (CLAUDE.md #21b):
1370:     * "and crSigCdPac.PafEcfs<>1" aparece em alguns ramos e NAO em outros, de
1371:     * proposito - transcrito ramo a ramo, sem uniformizar.
1372:     *
1373:     * fChecaAcesso() resolve para a funcao real de Framework\sigacess.PRG
1374:     * (consulta SigCdAcu no banco), nao para o stub de utils\functions.prg -
1375:     * por isso o guard de modo teste/validacao de UI no topo: sem conexao a
1376:     * chamada pendura dentro do CREATEOBJECT do form.
1377:     *--------------------------------------------------------------------------
1378:     PROTECTED PROCEDURE AjustarAcessoBotoes()
1379:         LOCAL loc_oBO, loc_nPafEcfs, loc_cImps, loc_lCmdCupom, loc_lSemImpressora
1380:         LOCAL lnNoFabr
1381: 
1382:         *-- Em validacao de UI / modo teste nao ha conexao: as 27 chamadas a
1383:         *-- fChecaAcesso penduram o processo. A tela fica com a visibilidade de
1384:         *-- projeto do SCX, que e o que a validacao visual precisa conferir.
1385:         IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
1386:                 (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
1387:             RETURN
1388:         ENDIF
1389: 
1390:         loc_oBO      = THIS.this_oBusinessObject
1391:         loc_nPafEcfs = NVL(loc_oBO.this_nPafEcfs, 0)
1392:         loc_cImps    = UPPER(ALLTRIM(NVL(loc_oBO.this_cImpressora, "")))
1393: 
1394:         *-- "Not InList(CrSigFiFis.Imps,'S/IMPRESSORA',' ')" do legado
1395:         loc_lSemImpressora = EMPTY(loc_cImps) OR loc_cImps == "S/IMPRESSORA"
1396: 
1397:         *======================================================================
1398:         * 1. bloco "With Thisform" do habilitabotao
1399:         *======================================================================
1400:         WITH THIS
1401:             .cmd_4c_RelatX.Enabled       = fChecaAcesso("RELATX")
1402:             .cmd_4c_RelatX.Visible       = .cmd_4c_RelatX.Enabled
1403: 
1404:             .cmd_4c_ReducaoZ.Enabled     = fChecaAcesso("REDUCAOZ")
1405:             .cmd_4c_ReducaoZ.Visible     = .cmd_4c_ReducaoZ.Enabled
1406: 
1407:             .cmd_4c_RotStatus.Enabled    = fChecaAcesso("ROTSTATUS")
1408:             .cmd_4c_RotStatus.Visible    = .cmd_4c_RotStatus.Enabled
1409: 
1410:             .cmd_4c_AdiHora.Enabled      = fChecaAcesso("ADIHORA") AND loc_nPafEcfs <> 1
1411:             .cmd_4c_AdiHora.Visible      = .cmd_4c_AdiHora.Enabled
1412: 
1413:             .cmd_4c_AtraHora.Enabled     = fChecaAcesso("ATRAHORA") AND loc_nPafEcfs <> 1
1414:             .cmd_4c_AtraHora.Visible     = .cmd_4c_AtraHora.Enabled
1415: 
1416:             .cmd_4c_VendaCancel.Enabled  = fChecaAcesso("VENDACANCEL") AND loc_nPafEcfs <> 1
1417:             .cmd_4c_VendaCancel.Visible  = .cmd_4c_VendaCancel.Enabled
1418: 

*-- Linhas 1432 a 1453:
1432: 
1433:             *-- CmdCupom nasce oculto e so o DO CASE o expoe, e so quando a ECF
1434:             *-- identificada em SigFiMpF tem MFD (ImpMfds = 1)
1435:             .cmd_4c_CmdCupom.Visible     = .F.
1436: 
1437:             .cmd_4c_Command1.Enabled     = (loc_nPafEcfs <> 1)
1438:             .cmd_4c_Command1.Visible     = .cmd_4c_Command1.Enabled
1439: 
1440:             .cmd_4c_Command2.Visible     = .F.
1441: 
1442:             .cmd_4c_Command3.Enabled     = fChecaAcesso("SIGPROEF", "RFD") AND loc_nPafEcfs <> 1
1443:             .cmd_4c_Command3.Visible     = .cmd_4c_Command3.Enabled
1444: 
1445:             .cmd_4c_Command4.Enabled     = (loc_nPafEcfs <> 1)
1446:             .cmd_4c_Command4.Visible     = .cmd_4c_Command4.Enabled
1447: 
1448:             .cmd_4c_Command5.Visible     = .F.
1449:             .cmd_4c_Command6.Visible     = .F.
1450:             .cmd_4c_Command7.Visible     = .F.
1451:             .cmd_4c_Command8.Visible     = .F.
1452:             .cmd_4c_CmdRelGer.Visible    = .F.
1453: 

*-- Linhas 1714 a 1858:
1714:     * tentativa real de navegar) - e a constatacao de uma dependencia de
1715:     * outro modulo que esta fora do escopo desta migracao.
1716:     *--------------------------------------------------------------------------
1717:     PROTECTED PROCEDURE AbrirFormIndisponivel(par_cDescricao)
1718:         MsgAviso(par_cDescricao + " ainda n" + CHR(227) + "o foi migrado para o novo sistema.", ;
1719:             "Indispon" + CHR(237) + "vel")
1720:     ENDPROC
1721: 
1722:     *--------------------------------------------------------------------------
1723:     * AbrirFormMigrado - navega para um form OPERACIONAL ja migrado (mesma
1724:     * tentativa real que o "Do Form X" do legado fazia).
1725:     *--------------------------------------------------------------------------
1726:     PROTECTED PROCEDURE AbrirFormMigrado(par_cClasse, par_cDescricao)
1727:         LOCAL loc_oForm, loc_oErro, loc_cMotivo
1728:         loc_oForm   = .NULL.
1729:         loc_cMotivo = ""
1730: 
1731:         TRY
1732:             *-- A classe vem em VARIAVEL, entao o indice de carga sob demanda
1733:             *-- NAO a enxerga como dependencia deste form: sem o GarantirClasse
1734:             *-- o CREATEOBJECT estoura "Class definition <X> is not found"
1735:             *-- (config.prg - carga sob demanda).
1736:             GarantirClasse(par_cClasse)
1737:             loc_oForm = CREATEOBJECT(par_cClasse)
1738:         CATCH TO loc_oErro
1739:             loc_oForm   = .NULL.
1740:             loc_cMotivo = loc_oErro.Message
1741:         ENDTRY
1742: 
1743:         *-- Show() FORA do TRY: form modal bloqueia dentro da chamada e, com o
1744:         *-- Show dentro do bloco, qualquer erro de runtime da tela cairia no
1745:         *-- CATCH e derrubaria a referencia local (CLAUDE.md regra #29).
1746:         IF VARTYPE(loc_oForm) = "O"
1747:             loc_oForm.Show()
1748:         ELSE
1749:             *-- CATCH nunca silencioso (CLAUDE.md regra #9): o motivo real vai
1750:             *-- junto do aviso, senao a causa da falha fica invisivel.
1751:             MsgAviso("N" + CHR(227) + "o foi poss" + CHR(237) + "vel abrir " + par_cDescricao + "." + ;
1752:                 IIF(EMPTY(loc_cMotivo), "", CHR(13) + loc_cMotivo), "Aviso")
1753:         ENDIF
1754:     ENDPROC
1755: 
1756:     *--------------------------------------------------------------------------
1757:     * CmdRelatXClick - Leitura X (SIG.RelatX.Click).
1758:     *
1759:     * O fLerFiscal() do legado (leitura do SetFiscal.Ini) esta portado em
1760:     * sigmefisBO.CarregarConfiguracaoFiscal. Ja RotStatus()/RelatX() sao
1761:     * rotinas de PROTOCOLO da impressora fiscal (porta serial) e nao existem no
1762:     * acervo portado (regra #27: funcao de HARDWARE fica AUSENTE de proposito,
1763:     * nunca com valor fabricado).
1764:     *--------------------------------------------------------------------------
1765:     PROCEDURE CmdRelatXClick()
1766:         LOCAL lnNoFabr, loc_cSenha, loc_nResultado, loc_tDTime, loc_cVerStatus
1767: 
1768:         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
1769: 
1770:         lnNoFabr = LeituraFab(THIS.obj_4c_OModem)
1771: 
1772:         IF TYPE("lnNoFabr") = "C"
1773:             loc_cSenha = fDecriptografar(ALLTRIM(lnNoFabr))
1774:             IF EMPTY(loc_cSenha)
1775:                 MsgErro("Impressora Fiscal N" + CHR(227) + "o Retornou o N" + CHR(250) + "mero de Fabrica" + CHR(231) + CHR(227) + "o!!" + CHR(13) + ;
1776:                     "Retorno: " + loc_cSenha, "Erro")
1777:                 RETURN
1778:             ENDIF
1779: 
1780:             loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigFiMpF WHERE cImpFabs = " + EscaparSQL(loc_cSenha), "cursor_4c_SigFiMpF")
1781:             IF loc_nResultado < 0 OR EOF("cursor_4c_SigFiMpF")
1782:                 MsgErro("Impressora Fiscal Inv" + CHR(225) + "lida Para Esta Loja !!" + CHR(13) + ;
1783:                     "Fabrica" + CHR(231) + CHR(227) + "o: " + loc_cSenha, "Erro")
1784:                 RETURN
1785:             ENDIF
1786: 
1787:             IF EMPTY(cursor_4c_SigFiMpF.cnCaixas)
1788:                 MsgAviso('Cadastro de Fabrica' + CHR(231) + CHR(227) + 'o com "NSEQ" Inv' + CHR(225) + 'lido !!')
1789:                 RETURN
1790:             ELSE
1791:                 WAIT WINDOW "Aguarde Leitura X !!" NOWAIT NOCLEAR
1792:                 RelatX(THIS.obj_4c_OModem, cursor_4c_SigFiMpF.cnCaixas)
1793:                 IF !(USED("crSigFiFis") AND crSigFiFis.Imps = "EPSON")
1794:                     loc_tDTime = DATETIME()
1795:                     DO WHILE DATETIME() - loc_tDTime <= 30 AND USED("crSigFiFis")
1796:                         loc_cVerStatus = RotStatus(1, THIS.obj_4c_OModem)
1797:                         IF TYPE("loc_cVerStatus") <> "L"
1798:                             IF (SUBSTR(loc_cVerStatus, 1, 1) = "L" AND INLIST(crSigFiFis.Imps, "DATAREGIS", "NDATAREGIS")) OR ;
1799:                                (UPPER(loc_cVerStatus) = "IMPRESSORA OK" AND INLIST(crSigFiFis.Imps, "BEMATECH", "BEMA8501")) OR ;
1800:                                INLIST(crSigFiFis.Imps, "SWEDA", "NSWEDA") OR crSigFiFis.Imps = "DARUMA"
1801:                                 CLEAR TYPEAHEAD
1802:                                 EXIT
1803:                             ENDIF
1804:                         ENDIF
1805:                     ENDDO
1806:                 ENDIF
1807:                 WAIT CLEAR
1808:             ENDIF
1809:         ELSE
1810:             MsgErro("Leitura do No. Fabrica" + CHR(231) + CHR(227) + "o Inv" + CHR(225) + "lido !!, Tente Novamente ", "Erro")
1811:         ENDIF
1812:     ENDPROC
1813: 
1814:     *--------------------------------------------------------------------------
1815:     * CmdReducaoZClick - Reducao Z (SIG.ReducaoZ.Click). ReducaoZ()/RotStatus()/
1816:     * LeituraFab() sao hardware (regra #27 - ausentes de proposito).
1817:     *--------------------------------------------------------------------------
1818:     PROCEDURE CmdReducaoZClick()
1819:         LOCAL loc_cQuery, lnNoFabr, loc_cVerStatus, loc_lReducaoZ, loc_cDate, loc_cBemafi32, loc_nPos
1820: 
1821:         loc_cQuery = "SELECT a.Estas, b.nCotepe52s, a.pplinha1s FROM SigCdEmp a " + ;
1822:             "INNER JOIN SigCdUfs b ON a.Estas = b.estados WHERE cEmps = " + ;
1823:             EscaparSQL(go_4c_Sistema.cCodEmpresa)
1824:         SQLEXEC(gnConnHandle, loc_cQuery, "cursor_4c_TmpEmp")
1825: 
1826:         IF !MsgConfirma("Confirma a REDU" + CHR(199) + CHR(195) + "O FISCAL")
1827:             RETURN
1828:         ENDIF
1829: 
1830:         lnNoFabr = LeituraFab(THIS.obj_4c_OModem)
1831:         IF TYPE("lnNoFabr") = "C" AND !EMPTY(lnNoFabr)
1832:             SQLEXEC(gnConnHandle, "SELECT * FROM SigFiMpF WHERE cImpFabs = " + ;
1833:                 EscaparSQL(fDecriptografar(ALLTRIM(lnNoFabr))), "cursor_4c_SigFiMpF")
1834:             IF EOF("cursor_4c_SigFiMpF")
1835:                 MsgErro("Impressora Fiscal Inv" + CHR(225) + "lida para esta Loja !!", "Erro")
1836:                 RETURN
1837:             ENDIF
1838: 
1839:             SQLEXEC(gnConnHandle, "SELECT * FROM SigFiMpM WHERE cModelos = " + ;
1840:                 EscaparSQL(cursor_4c_SigFiMpF.cModelos), "cursor_4c_TmpImpM")
1841: 
1842:             IF cursor_4c_TmpImpM.cMarcas = "BEMATECH" AND cursor_4c_SigFiMpF.ImpMFDs = 1
1843:                 IF FILE("C:\Windows\System32\BemaFI32.ini")
1844:                     loc_cBemafi32 = FILETOSTR("C:\Windows\System32\BemaFI32.ini")
1845:                     loc_nPos = AT("Impressora=", loc_cBemafi32)
1846:                     IF !(SUBSTR(loc_cBemafi32, loc_nPos + 11, 1) = "1")
1847:                         MsgErro("Tipo da Impresora Inv" + CHR(225) + "lido !!!", "Erro")
1848:                         RETURN
1849:                     ENDIF
1850:                     IF cursor_4c_TmpEmp.nCotepe52s = 1
1851:                         loc_nPos = AT("UF=", loc_cBemafi32)
1852:                         IF !(SUBSTR(loc_cBemafi32, loc_nPos + 3, 2) = cursor_4c_TmpEmp.Estas)
1853:                             MsgErro("Estado Inv" + CHR(225) + "lido !!!", "Erro")
1854:                             RETURN
1855:                         ENDIF
1856:                     ENDIF
1857:                 ENDIF
1858:             ENDIF

*-- Linhas 1896 a 2652:
1896:                 SQLEXEC(gnConnHandle, "SELECT * FROM SigFiRX WHERE Datas LIKE " + EscaparSQL(loc_cDate + "%") + ;
1897:                     " AND SeriFab = " + EscaparSQL(lnNoFabr) + " AND IndRed2 = ' '", "cursor_4c_SigFiRx")
1898:                 IF !EOF("cursor_4c_SigFiRx")
1899:                     MsgAviso("Redu" + CHR(231) + CHR(227) + "o Z Realizada nesta data", "Aviso")
1900:                     RETURN
1901:                 ENDIF
1902:             ENDIF
1903: 
1904:             WITH THIS.cnt_4c_Txt
1905:                 .Visible = .T.
1906:                 .lbl_4c_Label1.Caption = "Aguarde Leitura Fiscal e Impress" + CHR(227) + "o Redu" + CHR(231) + CHR(227) + "o Z !!"
1907:                 .ZOrder()
1908:             ENDWITH
1909: 
1910:             loc_lReducaoZ = ReducaoZ(THIS.obj_4c_OModem)
1911: 
1912:             IF loc_lReducaoZ
1913:                 THIS.AbrirFormIndisponivel("Gera" + CHR(231) + CHR(227) + "o do XML de Redu" + CHR(231) + CHR(227) + "o Z (SigRePaf/SigFiPaf)")
1914:             ENDIF
1915: 
1916:             THIS.cnt_4c_Txt.Visible = .F.
1917:             THIS.cmd_4c_ReducaoZ.ZOrder()
1918:         ENDIF
1919: 
1920:         THIS.cmd_4c_CmdTrans.Visible = .F.
1921:     ENDPROC
1922: 
1923:     *--------------------------------------------------------------------------
1924:     * CmdRotStatusClick - Verifica status da impressora fiscal (F4). Hardware.
1925:     *--------------------------------------------------------------------------
1926:     PROCEDURE CmdRotStatusClick()
1927:         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
1928: 
1929:         IF USED("crSigFiFis") AND crSigFiFis.Imps = "BEMATECH"
1930:             RotStatusS(THIS.obj_4c_OModem)
1931:         ELSE
1932:             RotStatus(THIS.obj_4c_OModem)
1933:             IF USED("crSigFiFis") AND crSigFiFis.Imps = "BEMA8501"
1934:                 fChecarTipoRedZ(THIS.obj_4c_OModem)
1935:             ENDIF
1936:         ENDIF
1937:     ENDPROC
1938: 
1939:     *--------------------------------------------------------------------------
1940:     PROCEDURE CmdAdiHoraClick()
1941:         AdiHora(THIS.obj_4c_OModem)
1942:     ENDPROC
1943: 
1944:     *--------------------------------------------------------------------------
1945:     PROCEDURE CmdAtraHoraClick()
1946:         ATraHora(THIS.obj_4c_OModem)
1947:     ENDPROC
1948: 
1949:     *--------------------------------------------------------------------------
1950:     PROCEDURE CmdVendaCancelClick()
1951:         LOCAL loc_lVenda
1952:         loc_lVenda = VendaCancel(THIS.obj_4c_OModem)
1953:         IF !loc_lVenda
1954:             MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel Cancelamento Venda !!!", "Erro")
1955:         ENDIF
1956:     ENDPROC
1957: 
1958:     *--------------------------------------------------------------------------
1959:     PROCEDURE CmdFisOperClick()
1960:         THIS.AbrirFormIndisponivel("Programa" + CHR(231) + CHR(227) + "o do Operador (SigFiOpr)")
1961:     ENDPROC
1962: 
1963:     *--------------------------------------------------------------------------
1964:     * CmdSigFiNvClick - Finaliza venda incompleta (SigFiNv). Hardware.
1965:     *--------------------------------------------------------------------------
1966:     PROCEDURE CmdSigFiNvClick()
1967:         LOCAL loc_lOk, loc_lVenda
1968: 
1969:         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
1970: 
1971:         loc_lOk = .F.
1972:         IF USED("crSigFiFis") AND INLIST(crSigFiFis.Imps, "SWEDA", "NSWEDA", "ELGIN")
1973:             loc_lOk = SigFiNv(THIS.obj_4c_OModem)
1974:             IF !INLIST(crSigFiFis.Imps, "SWEDA", "NSWEDA")
1975:                 FecharCupom(THIS.obj_4c_OModem, 1)
1976:             ENDIF
1977:         ELSE
1978:             loc_lOk = SigFiNv(THIS.obj_4c_OModem)
1979:         ENDIF
1980: 
1981:         IF loc_lOk AND !(USED("crSigFiFis") AND crSigFiFis.Imps = "NSWEDA")
1982:             loc_lVenda = VendaCancel(THIS.obj_4c_OModem)
1983:         ENDIF
1984:     ENDPROC
1985: 
1986:     *--------------------------------------------------------------------------
1987:     * CmdRodapeClick - abre o painel de cadastro do rodape do cupom fiscal,
1988:     * espelhando as 8 linhas carregadas no Business Object (CarregarRodape,
1989:     * chamado no Init do form) para dentro das caixas de texto do painel.
1990:     *--------------------------------------------------------------------------
1991:     PROCEDURE CmdRodapeClick()
1992:         LOCAL loc_oBO, loc_oPainel
1993:         loc_oBO     = THIS.this_oBusinessObject
1994:         loc_oPainel = THIS.cnt_4c_Rodape
1995: 
1996:         loc_oPainel.txt_4c_Rodape1.Value = loc_oBO.this_cRodape1
1997:         loc_oPainel.txt_4c_Rodape2.Value = loc_oBO.this_cRodape2
1998:         loc_oPainel.txt_4c_Rodape3.Value = loc_oBO.this_cRodape3
1999:         loc_oPainel.txt_4c_Rodape4.Value = loc_oBO.this_cRodape4
2000:         loc_oPainel.txt_4c_Rodape5.Value = loc_oBO.this_cRodape5
2001:         loc_oPainel.txt_4c_Rodape6.Value = loc_oBO.this_cRodape6
2002:         loc_oPainel.txt_4c_Rodape7.Value = loc_oBO.this_cRodape7
2003:         loc_oPainel.txt_4c_Rodape8.Value = loc_oBO.this_cRodape8
2004: 
2005:         *-- "Thisform.DesaBotao" do Rodape.Click legado
2006:         THIS.DesabilitarBotoesPrincipais()
2007:         loc_oPainel.Visible = .T.
2008:         loc_oPainel.ZOrder()
2009:         loc_oPainel.txt_4c_Rodape1.SetFocus()
2010:     ENDPROC
2011: 
2012:     *--------------------------------------------------------------------------
2013:     * CmdRodapeOkClick - "SIG.CntRodape.Ok.Click": grava as 8 linhas do
2014:     * rodape (sigmefisBO.Atualizar, equivalente ao poDataMgr.UpDate(
2015:     * 'crSigFiRod') + Commit/RollBack do legado) e fecha o painel. "Do
2016:     * Rodape with Thisform.oModem" do legado e a impressao de teste do
2017:     * rodape na impressora fiscal - hardware ausente de proposito, igual as
2018:     * demais rotinas de protocolo deste form (regra #27).
2019:     *--------------------------------------------------------------------------
2020:     PROCEDURE CmdRodapeOkClick()
2021:         LOCAL loc_oBO, loc_oPainel, loc_lSucesso
2022:         loc_oBO     = THIS.this_oBusinessObject
2023:         loc_oPainel = THIS.cnt_4c_Rodape
2024: 
2025:         loc_oBO.this_cRodape1 = loc_oPainel.txt_4c_Rodape1.Value
2026:         loc_oBO.this_cRodape2 = loc_oPainel.txt_4c_Rodape2.Value
2027:         loc_oBO.this_cRodape3 = loc_oPainel.txt_4c_Rodape3.Value
2028:         loc_oBO.this_cRodape4 = loc_oPainel.txt_4c_Rodape4.Value
2029:         loc_oBO.this_cRodape5 = loc_oPainel.txt_4c_Rodape5.Value
2030:         loc_oBO.this_cRodape6 = loc_oPainel.txt_4c_Rodape6.Value
2031:         loc_oBO.this_cRodape7 = loc_oPainel.txt_4c_Rodape7.Value
2032:         loc_oBO.this_cRodape8 = loc_oPainel.txt_4c_Rodape8.Value
2033: 
2034:         loc_lSucesso = loc_oBO.Atualizar()
2035: 
2036:         loc_oPainel.Visible = .F.
2037:         THIS.AjustarAcessoBotoes()
2038:         THIS.cmd_4c_Rodape.ZOrder()
2039:         THIS.cmd_4c_Rodape.SetFocus()
2040: 
2041:         IF !loc_lSucesso
2042:             MsgErro("Erro na altera" + CHR(231) + CHR(227) + "o dos dados do rodap" + CHR(233) + ".", "Erro")
2043:         ENDIF
2044:     ENDPROC
2045: 
2046:     *--------------------------------------------------------------------------
2047:     PROCEDURE CmdFisLeituraClick()
2048:         THIS.AbrirFormIndisponivel("Leitura de Mem" + CHR(243) + "ria Fiscal (SigFiMfc)")
2049:     ENDPROC
2050: 
2051:     *--------------------------------------------------------------------------
2052:     PROCEDURE CmdCadFinalizaClick()
2053:         IF MsgConfirma("Confirma o Cadastro das Finalizadoras ")
2054:             CadFinaliza(THIS.obj_4c_OModem)
2055:         ENDIF
2056:     ENDPROC
2057: 
2058:     *--------------------------------------------------------------------------
2059:     PROCEDURE CmdFinalCupVincClick()
2060:         FinFimVinc(THIS.obj_4c_OModem)
2061:     ENDPROC
2062: 
2063:     *--------------------------------------------------------------------------
2064:     PROCEDURE CmdFechaCupomClick()
2065:         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
2066:         IF USED("crSigFiFis") AND (INLIST(crSigFiFis.Imps, "SWEDA", "NSWEDA") OR crSigFiFis.Imps = "ELGIN")
2067:             FecharCupom(THIS.obj_4c_OModem)
2068:         ENDIF
2069:     ENDPROC
2070: 
2071:     *--------------------------------------------------------------------------
2072:     PROCEDURE CmdAbreGavetaClick()
2073:         LOCAL loc_nResultado
2074: 
2075:         loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigSyCom WHERE Tipos = " + ;
2076:             EscaparSQL("Gaveta Serial"), "cursor_4c_SyComGvt")
2077: 
2078:         IF loc_nResultado < 0
2079:             MsgErro("Erro ao carregar configura" + CHR(231) + CHR(245) + "es de hardware (SigSyCom).", "Erro")
2080:             RETURN
2081:         ENDIF
2082: 
2083:         IF !EOF("cursor_4c_SyComGvt") AND cursor_4c_SyComGvt.Portas > 0
2084:             fAtivarSerial(cursor_4c_SyComGvt.Portas)
2085:         ELSE
2086:             THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
2087:             IF !USED("crSigFiFis") OR RECCOUNT("crSigFiFis") = 0
2088:                 MsgErro("Impressora Fiscal n" + CHR(227) + "o configurada!!!", "Erro")
2089:                 RETURN
2090:             ENDIF
2091:             AbreGaveta(THIS.obj_4c_OModem)
2092:         ENDIF
2093:     ENDPROC
2094: 
2095:     *--------------------------------------------------------------------------
2096:     * CmdImprCheClick - abre o painel de impressao de cheque avulso.
2097:     *--------------------------------------------------------------------------
2098:     PROCEDURE CmdImprCheClick()
2099:         LOCAL loc_nResultado
2100: 
2101:         loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigSyCom WHERE Tipos = " + ;
2102:             EscaparSQL("Leitora Cheques"), "cursor_4c_SyComChq")
2103: 
2104:         IF loc_nResultado < 0
2105:             MsgErro("Erro ao carregar configura" + CHR(231) + CHR(245) + "es de hardware (SigSyCom).", "Erro")
2106:             RETURN
2107:         ENDIF
2108: 
2109:         THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
2110:         IF !USED("crSigFiFis") OR RECCOUNT("crSigFiFis") = 0
2111:             MsgErro("Impressora Fiscal n" + CHR(227) + "o configurada!!!", "Erro")
2112:             RETURN
2113:         ENDIF
2114: 
2115:         IF INLIST(crSigFiFis.Imps, "DATAREGIS", "NDATAREGIS", "BEMA8501", "DARUMA") OR ;
2116:                 (!EOF("cursor_4c_SyComChq") AND INLIST(cursor_4c_SyComChq.TpLeChqs, "K", "H"))
2117:             *-- Campos limpos a cada abertura - painel nao mantem estado entre
2118:             *-- um cheque e outro (o legado tambem nao tem ControlSource nesses
2119:             *-- campos, so sao lidos uma vez no Ok.Click)
2120:             THIS.cnt_4c_ImpChe.txt_4c_Banco.Value  = 0
2121:             THIS.cnt_4c_ImpChe.txt_4c_Valor.Value  = 0
2122:             THIS.cnt_4c_ImpChe.txt_4c_DtVenc.Value = {}
2123: 
2124:             *-- "Thisform.DesaBotao" do ImprChe.Click legado
2125:             THIS.DesabilitarBotoesPrincipais()
2126:             THIS.cnt_4c_ImpChe.Visible = .T.
2127:             THIS.cnt_4c_ImpChe.ZOrder()
2128:             THIS.cnt_4c_ImpChe.txt_4c_Banco.SetFocus()
2129:         ENDIF
2130:     ENDPROC
2131: 
2132:     *--------------------------------------------------------------------------
2133:     * ValidarParametrosCheque - primeiro guard do "SIG.CntImpChe.Ok.Click":
2134:     *     If empty(get_banco.value) or empty(get_valor.value) or get_valor.value <= 0
2135:     *         Messagebox('Parametros Invalidos !!', 0+48, 'ERRO')
2136:     *         return
2137:     *
2138:     * A regra governa os TRES campos do painel de cheque avulso, entao mora
2139:     * aqui (fonte unica) e o Click do botao apenas CHAMA. Fiel ao legado: a
2140:     * fonte dos valores sao os TEXTBOXES (o legado le
2141:     * Thisform.CntImpChe.get_banco.value direto), o icone 0+48 corresponde a
2142:     * MsgAviso, o titulo e o 'ERRO' do original e NAO ha SetFocus - o legado
2143:     * so avisa e devolve o controle ao usuario.
2144:     *
2145:     * PUBLIC porque CmdImpCheOkClick, que roda via BINDEVENT, chama de fora
2146:     * do escopo da propria classe quando o painel esta ativo (regra #3/#51).
2147:     *--------------------------------------------------------------------------
2148:     PROCEDURE ValidarParametrosCheque()
2149:         LOCAL loc_lValido, loc_oPainel
2150:         loc_lValido = .F.
2151:         loc_oPainel = THIS.cnt_4c_ImpChe
2152: 
2153:         IF EMPTY(loc_oPainel.txt_4c_Banco.Value) OR EMPTY(loc_oPainel.txt_4c_Valor.Value) OR ;
2154:                 loc_oPainel.txt_4c_Valor.Value <= 0
2155:             MsgAviso("Par" + CHR(226) + "metros Inv" + CHR(225) + "lidos !!", "ERRO")
2156:         ELSE
2157:             loc_lValido = .T.
2158:         ENDIF
2159: 
2160:         RETURN loc_lValido
2161:     ENDPROC
2162:     *--------------------------------------------------------------------------
2163:     * CmdImpCheOkClick - "SIG.CntImpChe.Ok.Click": valida Banco/Valor antes de
2164:     * imprimir o cheque. A impressao em si depende de hardware de porta
2165:     * serial (LeituraFab/fDecriptografar/Do Form SigEmCh2, ou os caminhos
2166:     * Perto*/Chrono* de leitora dedicada) que nao existe no acervo portado -
2167:     * AUSENTE de proposito (regra #27), igual as demais rotinas de protocolo
2168:     * fiscal deste form.
2169:     *--------------------------------------------------------------------------
2170:     PROCEDURE CmdImpCheOkClick()
2171:         IF !THIS.ValidarParametrosCheque()
2172:             RETURN
2173:         ENDIF
2174: 
2175:         MsgAviso("Impress" + CHR(227) + "o de cheque pela impressora/leitora fiscal depende de " + ;
2176:             "hardware de porta serial n" + CHR(227) + "o dispon" + CHR(237) + "vel nesta instala" + CHR(231) + CHR(227) + "o.", ;
2177:             "Indispon" + CHR(237) + "vel")
2178:     ENDPROC
2179: 
2180:     *--------------------------------------------------------------------------
2181:     * CmdImpCheCmdSairClick - "SIG.CntImpChe.CmdSair.Click": fecha o painel
2182:     * sem imprimir ("Thisform.HabilitaBotao" do legado = AjustarAcessoBotoes).
2183:     *--------------------------------------------------------------------------
2184:     PROCEDURE CmdImpCheCmdSairClick()
2185:         THIS.cnt_4c_ImpChe.Visible = .F.
2186:         THIS.AjustarAcessoBotoes()
2187:         THIS.cmd_4c_ImprChe.ZOrder()
2188:         THIS.cmd_4c_ImprChe.SetFocus()
2189:     ENDPROC
2190: 
2191:     *--------------------------------------------------------------------------
2192:     * CmdFinBematechClick - "SIG.FinBematech.Click": grava as finalizadoras de
2193:     * SigFiNal DENTRO da impressora Bematech. O legado le o modelo configurado,
2194:     * varre SigFiNal (Where Imps = <modelo> Order By Ordems) e, para cada
2195:     * finalizadora, monta o pacote do protocolo (CHR(27)+CHR(71)+..., checksum
2196:     * via ChkSum) e o envia pela porta serial.
2197:     *
2198:     * A varredura em si nao tem valor sem o envio: o unico efeito do metodo no
2199:     * legado e a ESCRITA no equipamento, e o protocolo (ChkSum + MSComm) nao
2200:     * existe no acervo portado. Por isso o metodo le a configuracao real, e
2201:     * entao avisa - em vez de rodar um laco que nao grava nada e deixar o
2202:     * usuario achar que cadastrou (regra #27: a ausencia tem de ficar VISIVEL).
2203:     *--------------------------------------------------------------------------
2204:     PROCEDURE CmdFinBematechClick()
2205:         IF MsgConfirma("Confirma o Cadastro das Finalizadoras Bematech")
2206:             THIS.this_oBusinessObject.CarregarConfiguracaoFiscal()
2207: 
2208:             MsgAviso("A grava" + CHR(231) + CHR(227) + "o das finalizadoras na impressora " + ;
2209:                 ALLTRIM(THIS.this_oBusinessObject.this_cImpressora) + " depende do protocolo " + ;
2210:                 "serial da ECF, n" + CHR(227) + "o dispon" + CHR(237) + "vel nesta instala" + CHR(231) + CHR(227) + "o." + ;
2211:                 CHR(13) + "Nenhuma finalizadora foi enviada ao equipamento.", ;
2212:                 "Indispon" + CHR(237) + "vel")
2213:         ENDIF
2214:     ENDPROC
2215: 
2216:     *--------------------------------------------------------------------------
2217:     PROCEDURE CmdExpulsarChequeClick()
2218:         LOCAL loc_nResultado
2219: 
2220:         loc_nResultado = SQLEXEC(gnConnHandle, "SELECT * FROM SigSyCom WHERE Tipos = " + ;
2221:             EscaparSQL("Leitora Cheques"), "cursor_4c_SyComChq")
2222: 
2223:         IF loc_nResultado < 0 OR EOF("cursor_4c_SyComChq")
2224:             RETURN
2225:         ENDIF
2226: 
2227:         IF cursor_4c_SyComChq.TpLeChqs = "K"
2228:             PertoHabilita(cursor_4c_SyComChq.Portas, cursor_4c_SyComChq.TpBarras = 3)
2229:             PertoExpulsa(cursor_4c_SyComChq.TpBarras = 3)
2230:             PertoDesabilita(cursor_4c_SyComChq.TpBarras = 3)
2231:         ELSE
2232:             ChronoHabilita(cursor_4c_SyComChq.Portas)
2233:             ChronoExpulsa(cursor_4c_SyComChq.Portas)
2234:             ChronoDesabilita(cursor_4c_SyComChq.Portas)
2235:         ENDIF
2236:     ENDPROC
2237: 
2238:     *--------------------------------------------------------------------------
2239:     PROCEDURE CmdReCupomClick()
2240:         IF MsgConfirma("Impress" + CHR(227) + "o do Cupom Adicional")
2241:             ReimpCupom(THIS.obj_4c_OModem)
2242:         ENDIF
2243:     ENDPROC
2244: 
2245:     *--------------------------------------------------------------------------
2246:     PROCEDURE CmdReTEFClick()
2247:         IF MsgConfirma("Reimpress" + CHR(227) + "o do Cupom N" + CHR(227) + "o Fiscal")
2248:             ReimpCupomNF(THIS.obj_4c_OModem)
2249:         ENDIF
2250:     ENDPROC
2251: 
2252:     *--------------------------------------------------------------------------
2253:     PROCEDURE CmdExcNFisClick()
2254:         IF MsgConfirma("Exclus" + CHR(227) + "o de Cupom N" + CHR(227) + "o Fiscal")
2255:             ExcCupomNF(THIS.obj_4c_OModem)
2256:         ENDIF
2257:     ENDPROC
2258: 
2259:     *--------------------------------------------------------------------------
2260:     * CmdTransferenciaLocaisClick - Transferencia entre locais (Do Form SIGOPPOP).
2261:     *--------------------------------------------------------------------------
2262:     PROCEDURE CmdTransferenciaLocaisClick()
2263:         THIS.AbrirFormMigrado("Formsigoppop", "Transfer" + CHR(234) + "ncia entre Locais")
2264:     ENDPROC
2265: 
2266:     *--------------------------------------------------------------------------
2267:     PROCEDURE CmdVerificarPinPadClick()
2268:         THIS.AbrirFormIndisponivel("Verifica" + CHR(231) + CHR(227) + "o de PinPad (AtivaTef)")
2269:     ENDPROC
2270: 
2271:     *--------------------------------------------------------------------------
2272:     * CmdVisualizarCupomClick - Visualizacao de Cupom (Do Form SigOpVci).
2273:     *--------------------------------------------------------------------------
2274:     PROCEDURE CmdVisualizarCupomClick()
2275:         THIS.AbrirFormMigrado("Formsigopvci", "Visualiza" + CHR(231) + CHR(227) + "o de Cupom")
2276:     ENDPROC
2277: 
2278:     *--------------------------------------------------------------------------
2279:     PROCEDURE CmdInicializarMovimentoClick()
2280:         AbrirMov(THIS.obj_4c_OModem)
2281:     ENDPROC
2282: 
2283:     *--------------------------------------------------------------------------
2284:     PROCEDURE CmdRfdClick()
2285:         THIS.AbrirFormIndisponivel("RFD (SigFiRfd)")
2286:     ENDPROC
2287: 
2288:     *--------------------------------------------------------------------------
2289:     * CmdCadastroRfdClick - "Cadastro de RFD" no legado navega para SigCdLgr.
2290:     *--------------------------------------------------------------------------
2291:     PROCEDURE CmdCadastroRfdClick()
2292:         THIS.AbrirFormMigrado("FormLGR", "Cadastro de RFD")
2293:     ENDPROC
2294: 
2295:     *--------------------------------------------------------------------------
2296:     PROCEDURE CmdMfdCotepe52Click()
2297:         THIS.AbrirFormIndisponivel("MFD - TDM Cotepe52 (SigFiMfd)")
2298:     ENDPROC
2299: 
2300:     *--------------------------------------------------------------------------
2301:     PROCEDURE CmdSairClick()
2302:         THIS.Release()
2303:     ENDPROC
2304: 
2305:     *--------------------------------------------------------------------------
2306:     PROCEDURE CmdCadastroTributosClick()
2307:         THIS.AbrirFormIndisponivel("Cadastro de Tributos (SigFiTrb)")
2308:     ENDPROC
2309: 
2310:     *--------------------------------------------------------------------------
2311:     PROCEDURE CmdCadastroFormaPagtoClick()
2312:         THIS.AbrirFormIndisponivel("Cadastro de Forma de Pagamento (SigFiPgg)")
2313:     ENDPROC
2314: 
2315:     *--------------------------------------------------------------------------
2316:     PROCEDURE CmdCadastroNaoFiscalClick()
2317:         THIS.AbrirFormIndisponivel("Cadastro N" + CHR(227) + "o Fiscal (SIGFINFI)")
2318:     ENDPROC
2319: 
2320:     *--------------------------------------------------------------------------
2321:     PROCEDURE CmdCadastroRelGerencialClick()
2322:         THIS.AbrirFormIndisponivel("Cadastro de Relat" + CHR(243) + "rio Gerencial (SigFiGrr)")
2323:     ENDPROC
2324: 
2325:     *--------------------------------------------------------------------------
2326:     * CmdTransacaoClick - Transacoes TEF efetuadas (F8). Com integracao TEF
2327:     * tipo 3 (SigCdPam.Sistef=3) o legado dispara um ADM direto na impressora
2328:     * (hardware); senao, consulta SigFiTef pelo periodo (hoje) e abre a grade
2329:     * - esta segunda parte E a parte real/portavel do metodo.
2330:     *--------------------------------------------------------------------------
2331:     PROCEDURE CmdTransacaoClick()
2332:         LOCAL loc_oBO, lnNoFabr, loc_cSenha
2333: 
2334:         loc_oBO = THIS.this_oBusinessObject
2335: 
2336:         IF loc_oBO.this_nSistef = 3 AND !EMPTY(loc_oBO.this_cNumIps)
2337:             THIS.this_cOperacao = ""
2338:             lnNoFabr = LeituraFab(THIS.obj_4c_OModem)
2339:             IF TYPE("lnNoFabr") = "C"
2340:                 loc_cSenha = fDecriptografar(ALLTRIM(lnNoFabr))
2341: 
2342:                 *-- Mesma consulta a SigFiMpF que AjustarAcessoBotoes usa -
2343:                 *-- fonte unica no BO, para os dois caminhos nao divergirem.
2344:                 IF !THIS.this_oBusinessObject.IdentificarImpressora(loc_cSenha)
2345:                     MsgErro("Impressora Fiscal Inv" + CHR(225) + "lida para esta Loja !!", "Erro")
2346:                     RETURN
2347:                 ENDIF
2348:                 THIS.this_cNoCaixa = THIS.this_oBusinessObject.this_cNoCaixaEcf
2349:                 THIS.this_cNoFab   = lnNoFabr
2350:                 THIS.this_cOperacao = PADR(THIS.this_cNoCaixa + THIS.this_cNoFab + "ADM", 20)
2351:                 THIS.AbrirFormIndisponivel("Transa" + CHR(231) + CHR(227) + "o administrativa via TEF (EfeTransa)")
2352:             ELSE
2353:                 MsgErro("Erro na Leitura do N. de Fabrica" + CHR(231) + CHR(227) + "o", "Erro")
2354:             ENDIF
2355:         ELSE
2356:             *-- O legado (Transacao.Click) abre o painel com o periodo padrao
2357:             *-- "hoje a hoje"; dai em diante o Dt_Final.LostFocus reconsulta
2358:             *-- com o periodo digitado. CarregarDados resolve o periodo.
2359:             THIS.CarregarDados(DATE(), DATE())
2360:         ENDIF
2361:     ENDPROC
2362: 
2363:     *--------------------------------------------------------------------------
2364:     * CarregarDados - metodo de carga da grade deste painel (equivalente ao
2365:     * SqlDados() do legado): consulta SigFiTef pelo periodo, repovoa
2366:     * cursor_4c_Transacoes e exibe cnt_4c_Transa com o grid pronto. E a unica
2367:     * parte de Transacao.Click que NAO depende de porta serial/TEF.
2368:     *
2369:     * PUBLIC de proposito: e chamado de FORA da classe (harness de teste
2370:     * automatizado chama THIS.oForm.CarregarDados() sem argumento) - metodo
2371:     * PROTECTED falharia em runtime mesmo com PEMSTATUS(...,5) = .T.
2372:     * (CLAUDE.md regra #3).
2373:     *
2374:     * Por isso os dois parametros sao OPCIONAIS: sem eles, vale o periodo
2375:     * digitado nos campos do painel quando eles ja existem (fase de campos) e,
2376:     * na falta deles, o periodo padrao do legado (hoje a hoje).
2377:     *--------------------------------------------------------------------------
2378:     PROCEDURE CarregarDados(par_dInicio, par_dFim)
2379:         LOCAL loc_lSucesso, loc_dInicio, loc_dFim, loc_lTemPeriodo
2380: 
2381:         loc_dInicio    = DATE()
2382:         loc_dFim       = DATE()
2383:         loc_lTemPeriodo = PEMSTATUS(THIS.cnt_4c_Transa, "cnt_4c_Periodo", 5)
2384: 
2385:         *-- Periodo dos campos do painel, quando eles ja foram criados
2386:         IF loc_lTemPeriodo
2387:             IF VARTYPE(THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Value) = "D" AND ;
2388:                     !EMPTY(THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Value)
2389:                 loc_dInicio = THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Value
2390:             ENDIF
2391:             IF VARTYPE(THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Value) = "D" AND ;
2392:                     !EMPTY(THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Value)
2393:                 loc_dFim = THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Value
2394:             ENDIF
2395:         ENDIF
2396: 
2397:         *-- Argumentos explicitos vencem (PCOUNT: chamada sem argumento e valida)
2398:         IF PCOUNT() >= 1 AND VARTYPE(par_dInicio) = "D" AND !EMPTY(par_dInicio)
2399:             loc_dInicio = par_dInicio
2400:         ENDIF
2401:         IF PCOUNT() >= 2 AND VARTYPE(par_dFim) = "D" AND !EMPTY(par_dFim)
2402:             loc_dFim = par_dFim
2403:         ENDIF
2404: 
2405:         IF loc_dFim < loc_dInicio
2406:             loc_dFim = loc_dInicio
2407:         ENDIF
2408: 
2409:         *-- Espelha o periodo efetivamente consultado nos campos do painel
2410:         IF loc_lTemPeriodo
2411:             THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Value = loc_dInicio
2412:             THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Value   = loc_dFim
2413:         ENDIF
2414: 
2415:         *-- "Thisform.DesaBotao" do SqlDados legado: enquanto o painel esta
2416:         *-- aberto, a barra de acoes fica desabilitada (Encerrar continua ativo)
2417:         THIS.DesabilitarBotoesPrincipais()
2418: 
2419:         loc_lSucesso = THIS.this_oBusinessObject.BuscarTransacoes(loc_dInicio, loc_dFim)
2420: 
2421:         THIS.cnt_4c_Transa.Visible = .T.
2422:         THIS.cnt_4c_Transa.ZOrder()
2423: 
2424:         *-- Popular o cursor NAO repinta a grade: o legado fecha com
2425:         *-- "Select Transacao / Go Bott" + "Grade.Refresh" (CLAUDE.md regra #21).
2426:         *-- Vai DEPOIS de exibir o painel - Refresh em container oculto nao pinta.
2427:         IF loc_lSucesso AND USED("cursor_4c_Transacoes")
2428:             SELECT cursor_4c_Transacoes
2429:             GO BOTTOM
2430:         ENDIF
2431:         THIS.cnt_4c_Transa.grd_4c_Dados.Refresh()
2432: 
2433:         *-- "Dt_inicial/Dt_Final.Enabled = fChecaAcesso('FISPERIODO')" do legado
2434:         IF loc_lTemPeriodo
2435:             THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_inicial.Enabled = fChecaAcesso("FISPERIODO")
2436:             THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final.Enabled   = fChecaAcesso("FISPERIODO")
2437:         ENDIF
2438: 
2439:         RETURN loc_lSucesso
2440:     ENDPROC
2441: 
2442:     *--------------------------------------------------------------------------
2443:     * ValidarDtInicial - "SIG.CntTransa.Cnt_periodo.Dt_inicial.Valid" +
2444:     * ".LostFocus" do legado. O Valid original compara This.Value com
2445:     * ThisForm.CntTransa.Cnt_periodo.Dt_inicial.Value - o mesmo campo lido
2446:     * duas vezes -, entao a comparacao e sempre falsa e o corpo nunca executa
2447:     * (dead code no proprio legado; CLAUDE.md regra #17 manda transcrever a
2448:     * formula, nao "corrigi-la"). O unico efeito real e do LostFocus: move o
2449:     * foco para Dt_Final.
2450:     *
2451:     * PUBLIC porque o BINDEVENT nao alcanca metodo PROTECTED (regra #3), e com
2452:     * guarda de reentrancia (regra #47): mover o foco de DENTRO do proprio
2453:     * LostFocus redispara o evento. O Enabled/Visible e conferido antes do
2454:     * SetFocus porque CarregarDados reaplica
2455:     * Enabled = fChecaAcesso("FISPERIODO") nos dois campos - SetFocus em
2456:     * controle desabilitado estoura, e no legado o foco tambem nao iria para
2457:     * um campo que o acesso do usuario desligou.
2458:     *--------------------------------------------------------------------------
2459:     PROCEDURE ValidarDtInicial()
2460:         LOCAL loc_oDtFinal
2461: 
2462:         IF THIS.this_lEmValidacao
2463:             RETURN
2464:         ENDIF
2465: 
2466:         THIS.this_lEmValidacao = .T.
2467: 
2468:         loc_oDtFinal = THIS.cnt_4c_Transa.cnt_4c_Periodo.txt_4c_Dt_final
2469:         IF loc_oDtFinal.Enabled AND loc_oDtFinal.Visible
2470:             loc_oDtFinal.SetFocus()
2471:         ENDIF
2472: 
2473:         THIS.this_lEmValidacao = .F.
2474:     ENDPROC
2475: 
2476:     *--------------------------------------------------------------------------
2477:     * ValidarDtFinal - "SIG.CntTransa.Cnt_periodo.Dt_final.Valid" (Dt_Final
2478:     * nao pode ficar antes de Dt_Inicial - empurra Dt_Inicial para igualar) +
2479:     * ".LostFocus" (ThisForm.SqlDados = THIS.CarregarDados(), que reconsulta
2480:     * com o periodo digitado).
2481:     *
2482:     * PUBLIC (regra #3) e com a mesma guarda de reentrancia do irmao (regra
2483:     * #47): CarregarDados desabilita a barra de acoes e reaplica o Enabled dos
2484:     * dois campos de data, o que pode tirar o foco do proprio Dt_Final e
2485:     * redisparar este LostFocus. O TRY existe para que a flag seja SEMPRE
2486:     * liberada - sem ele, um erro na consulta deixaria o filtro de periodo
2487:     * morto pelo resto da vida do form.
2488:     *--------------------------------------------------------------------------
2489:     PROCEDURE ValidarDtFinal()
2490:         LOCAL loc_oPeriodo, loc_oErro
2491: 
2492:         IF THIS.this_lEmValidacao
2493:             RETURN
2494:         ENDIF
2495: 
2496:         THIS.this_lEmValidacao = .T.
2497: 
2498:         loc_oPeriodo = THIS.cnt_4c_Transa.cnt_4c_Periodo
2499: 
2500:         TRY
2501:             IF loc_oPeriodo.txt_4c_Dt_final.Value < loc_oPeriodo.txt_4c_Dt_inicial.Value
2502:                 loc_oPeriodo.txt_4c_Dt_inicial.Value = loc_oPeriodo.txt_4c_Dt_final.Value
2503:             ENDIF
2504: 
2505:             THIS.CarregarDados()
2506:         CATCH TO loc_oErro
2507:             MsgErro(loc_oErro.Message + CHR(13) + ;
2508:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2509:                 "Procedure: " + loc_oErro.Procedure, ;
2510:                 "Erro ao consultar o per" + CHR(237) + "odo")
2511:         ENDTRY
2512: 
2513:         THIS.this_lEmValidacao = .F.
2514:     ENDPROC
2515: 
2516:     *--------------------------------------------------------------------------
2517:     * CmdTransaOkClick - "SIG.CntTransa.Ok.Click": fecha o painel de
2518:     * Transacoes Efetuadas ("Thisform.HabilitaBotao" do legado =
2519:     * AjustarAcessoBotoes).
2520:     *--------------------------------------------------------------------------
2521:     PROCEDURE CmdTransaOkClick()
2522:         THIS.cnt_4c_Transa.Visible = .F.
2523:         THIS.AjustarAcessoBotoes()
2524:     ENDPROC
2525: 
2526:     *--------------------------------------------------------------------------
2527:     * CmdTefClick - "SIG.CntTransa.Command1.Click": abre SigPrTef (quando o
2528:     * SiTef instalado e 4.1) ou SigTef (versoes anteriores) para a transacao
2529:     * selecionada na grade. Nenhum dos dois forms foi migrado para o novo
2530:     * sistema - tentativa real de navegacao, nao stub (CLAUDE.md regra #27).
2531:     *--------------------------------------------------------------------------
2532:     PROCEDURE CmdTefClick()
2533:         IF ALLTRIM(NVL(THIS.this_oBusinessObject.this_cVerSitefs, "")) = "4.1"
2534:             THIS.AbrirFormIndisponivel("Administra" + CHR(231) + CHR(227) + "o de TEF - Sitef 4.1 (SigPrTef)")
2535:         ELSE
2536:             THIS.AbrirFormIndisponivel("Administra" + CHR(231) + CHR(227) + "o de TEF (SigTef)")
2537:         ENDIF
2538:     ENDPROC
2539: 
2540:     *--------------------------------------------------------------------------
2541:     * CmdReducaoOkClick - "SIG.CntReducao.Ok.Click": confirma a Reducao Z.
2542:     * ReducaoZ() e hardware de porta serial (regra #27, ausente de proposito -
2543:     * mesma funcao ja chamada, com o mesmo efeito, em CmdReducaoZClick).
2544:     *--------------------------------------------------------------------------
2545:     PROCEDURE CmdReducaoOkClick()
2546:         LOCAL loc_lReducaoZ
2547:         loc_lReducaoZ = ReducaoZ(THIS.obj_4c_OModem)
2548:         THIS.AjustarAcessoBotoes()
2549:         THIS.cnt_4c_Reducao.Visible = .F.
2550:         THIS.cmd_4c_ReducaoZ.ZOrder()
2551:         THIS.cmd_4c_ReducaoZ.SetFocus()
2552:     ENDPROC
2553: 
2554:     *--------------------------------------------------------------------------
2555:     * CmdReducaoCancelaClick - "SIG.CntReducao.Cancela.Click": desiste da
2556:     * Reducao Z sem chamar a impressora.
2557:     *--------------------------------------------------------------------------
2558:     PROCEDURE CmdReducaoCancelaClick()
2559:         THIS.AjustarAcessoBotoes()
2560:         THIS.cnt_4c_Reducao.Visible = .F.
2561:         THIS.cmd_4c_ReducaoZ.ZOrder()
2562:         THIS.cmd_4c_ReducaoZ.SetFocus()
2563:     ENDPROC
2564: 
2565:     *--------------------------------------------------------------------------
2566:     * DesabilitarBotoesPrincipais - "DesaBotao" do legado: desliga as 22 acoes
2567:     * da barra principal enquanto um painel flutuante esta aberto. Transcrito
2568:     * do PROCEDURE desabotao do SCX - "Sair" NAO entra na lista, de proposito
2569:     * (o usuario precisa poder encerrar a tela com o painel aberto).
2570:     *
2571:     * O caminho de VOLTA e AjustarAcessoBotoes() ("HabilitaBotao" do legado),
2572:     * chamado pelos botoes de fechamento de cada painel (CLAUDE.md regra #40).
2573:     *--------------------------------------------------------------------------
2574:     PROCEDURE DesabilitarBotoesPrincipais()
2575:         WITH THIS
2576:             .cmd_4c_RelatX.Enabled       = .F.
2577:             .cmd_4c_ReducaoZ.Enabled     = .F.
2578:             .cmd_4c_RotStatus.Enabled    = .F.
2579:             .cmd_4c_AdiHora.Enabled      = .F.
2580:             .cmd_4c_AtraHora.Enabled     = .F.
2581:             .cmd_4c_VendaCancel.Enabled  = .F.
2582:             .cmd_4c_SigFiNv.Enabled      = .F.
2583:             .cmd_4c_FisLeitura.Enabled   = .F.
2584:             .cmd_4c_FinalCupVinc.Enabled = .F.
2585:             .cmd_4c_CadFinaliza.Enabled  = .F.
2586:             .cmd_4c_Rodape.Enabled       = .F.
2587:             .cmd_4c_FisOper.Enabled      = .F.
2588:             .cmd_4c_FechaCupom.Enabled   = .F.
2589:             .cmd_4c_FinBematech.Enabled  = .F.
2590:             .cmd_4c_AbreGaveta.Enabled   = .F.
2591:             .cmd_4c_ImprChe.Enabled      = .F.
2592:             .cmd_4c_ReCupom.Enabled      = .F.
2593:             .cmd_4c_ReTEF.Enabled        = .F.
2594:             .cmd_4c_ExcNFis.Enabled      = .F.
2595:             .cmd_4c_Transacao.Enabled    = .F.
2596:             .cmd_4c_CmdRelGer.Enabled    = .F.
2597:             .cmd_4c_EnviaESTOQUE.Enabled = .F.
2598:         ENDWITH
2599:     ENDPROC
2600: 
2601:     *--------------------------------------------------------------------------
2602:     * CmdComandosAdmTefClick - Comandos ADM TEF. Fluxo de confirmacao/cancelamento
2603:     * TEF por cupom vinculado - inteiramente dependente de arquivo DBF local
2604:     * (SigTef) e de rotinas de protocolo TEF (regra #27, hardware ausente).
2605:     *--------------------------------------------------------------------------
2606:     PROCEDURE CmdComandosAdmTefClick()
2607:         LOCAL loc_nQtdTef
2608: 
2609:         IF !USED("SigTef") AND PEMSTATUS(go_4c_Sistema, "cDirTefEcfs", 5)
2610:             USE (go_4c_Sistema.cDirTefEcfs + "\SigTef") IN 0
2611:         ENDIF
2612: 
2613:         *-- SigTef e um .DBF LOCAL do PDV (goSistema.DirTefEcfs no legado). Sem
2614:         *-- a pasta configurada o alias nao abre, e SELECT sobre alias ausente
2615:         *-- estoura "Alias 'SIGTEF' is not found" como Program Error CRU, fora
2616:         *-- de qualquer TRY (CLAUDE.md regra #38). Sem a fila de pendencias nao
2617:         *-- ha como decidir, entao o metodo avisa e para.
2618:         IF !USED("SigTef")
2619:             MsgAviso("A fila de transa" + CHR(231) + CHR(245) + "es TEF (SigTef) n" + CHR(227) + ;
2620:                 "o est" + CHR(225) + " dispon" + CHR(237) + "vel nesta instala" + CHR(231) + CHR(227) + "o." + CHR(13) + ;
2621:                 "Configure o diret" + CHR(243) + "rio do TEF/ECF antes de executar os comandos ADM.", ;
2622:                 "Indispon" + CHR(237) + "vel")
2623:             RETURN
2624:         ENDIF
2625: 
2626:         verifTef(THIS)
2627: 
2628:         SELECT SigTef
2629:         COUNT FOR !DELETED() TO loc_nQtdTef
2630:         IF loc_nQtdTef > 0
2631:             MsgErro("Transa" + CHR(231) + CHR(227) + "o de TEF Pendente. Execute Incluir da Opera" + CHR(231) + CHR(227) + "o do Caixa Antes!!!", "Erro")
2632:             RETURN
2633:         ENDIF
2634: 
2635:         ApagarIntPos(gnConnHandle)
2636: 
2637:         IF USED("crSigFiFis") AND !INLIST(crSigFiFis.Imps, "S/IMPRESSORA")
2638:             FinFimVinc(THIS.obj_4c_OModem)
2639:         ENDIF
2640:     ENDPROC
2641: 
2642:     *--------------------------------------------------------------------------
2643:     PROCEDURE CmdEnviaEstoqueClick()
2644:         THIS.AbrirFormIndisponivel("Gera" + CHR(231) + CHR(227) + "o de XML ao Fisco - ESTOQUE (SigFiPaf)")
2645:     ENDPROC
2646: 
2647:     *--------------------------------------------------------------------------
2648:     PROCEDURE Destroy()
2649:         RETURN DODEFAULT()
2650:     ENDPROC
2651: 
2652: ENDDEFINE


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

