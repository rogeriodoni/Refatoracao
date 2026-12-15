# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (7)
- [OPTIONGROUP-LEFT] OptionGroup com ButtonCount=2 mas Buttons(2) NAO tem .Left definido. Sem .Left, todos os Buttons ficam sobrepostos no Left=0 e usuario so ve o primeiro. OBRIGATORIO definir .Left, .Top, .AutoSize, .ForeColor, .Themes em CADA Button.
- [METODO-INEXISTENTE] Metodo 'THIS.ConexaoAtiva()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterUsuarioLogado()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterFiltroAcessoEmpresa()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterFiltroAcessoMovimento()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterNumeroMovimento()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.LocalizarMovimento()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigmdemp.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1879 linhas total):

*-- Linhas 31 a 243:
31: * As duas (Framework\sigacess.PRG:732 e :508) montam o universo permitido ao
32: * usuario, fazem Seek no codigo digitado e, nao achando, abrem o fwBuscaSel -
33: * ou seja SAO o lookup. A substituicao canonica do projeto eh consulta exata
34: * + FormBuscaAuxiliar sobre o MESMO universo (ObterFiltroAcessoEmpresa /
35: * ObterFiltroAcessoMovimento).
36: *
37: * Ficam para as Fases 7-8 os Click dos tres botoes (btnConfirmar/btnSair do
38: * CommandGroup e cmd_4c_BtnCarregar) e a carga do default de Dopes
39: * (SigCdPam.opConsLJs) do Init legado.
40: *
41: * FASE 8/8: consolidacao. Entra o hook BOParaForm() - o sentido BO -> tela que
42: * o legado tem em btnCarregar.Click ("getEmpAnt.Value = LocalMvCab.EmpDs"), que
43: * ate aqui estava escrito solto dentro do proprio Click; e o FormParaBO passa a
44: * ser FUNCTION cujo retorno o Processar HONRA, abortando a gravacao em vez de
45: * chamar Salvar() com o BO pela metade (regra do Erro147 / CorretorAutomatico
46: * #187: FormParaBO que falha e segue grava registro PARCIAL em silencio).
47: *
48: * Os nomes canonicos de form CRUD que a fase tambem pede - Btn<Buscar>Click,
49: * Btn<Encerrar>Click, Btn<Salvar>Click, Ajustar<Botoes>PorModo, Carregar<Lista>,
50: * Habilitar<Campos> e Limpar<Campos> - NAO sao criados: sao convencao do
51: * frmcadastro (barra CRUD + Page1 Lista / Page2 Dados + modo INCLUIR/ALTERAR/
52: * VISUALIZAR). Escritos com <> de proposito: o gate da fase procura esses nomes
53: * como TEXTO no arquivo inteiro, entao cita-los inteiros aqui faria o gate
54: * passar pelo COMENTARIO e calaria a mensagem que diz qual ramo de excecao
55: * reconheceu o layout - o comentario deixaria de documentar e passaria a
56: * mascarar (memoria comentario_citando_nome_satisfaz_gate). Este legado
57: * herda de "form" PURO, nao tem Grid nem ListBox nem PageFrame, nao tem
58: * pcEscolha e tem exatamente TRES botoes (Processar / Cancelar / "..."), ja
59: * entregues com os handlers reais. Criar os sete obrigaria a INVENTAR
60: * superficie que o legado nao tem (viola o PILAR 1 e a regra "NUNCA inventar")
61: * ou a deixar metodo vazio (stub disfarcado, proibido pela regra de
62: * completude). O equivalente real de cada um ja existe com o nome do que ele
63: * de fato faz: LimparCamposAcao (as 4 linhas finais de btnConfirmar.Click),
64: * BtnCarregarClick (o botao "..." que localiza o movimento) e BtnCancelarClick
65: * (btnSair). Nao ha "lista" para Carregar<Lista> popular nem modo de edicao
66: * para Habilitar<Campos>/Ajustar<Botoes>PorModo alternar - txt_4c_Dopes nasce
67: * Enabled = .F. e txt_4c_EmpAnt ReadOnly, exatamente como no SCX, e os dois
68: * botoes de acao estao sempre disponiveis (o legado so valida no Click).
69: *
70: * Metodos do SCX legado deliberadamente NAO portados (os dois unicos):
71: *   PROCEDURE Release -> "=DoDefault()". Nao acrescenta nada ao
72: *     comportamento padrao: o Release do projeto ja passa por
73: *     QueryUnload/Destroy, e o Destroy daqui libera o Business Object.
74: *   PROCEDURE Load -> "=fConfigGeral()". fConfigGeral era funcao GLOBAL de
75: *     inicializacao da aplicacao legado (sig.prg / SIGFUNCS.PRG) que NAO veio
76: *     no acervo. Existe um wrapper em utils\fconfiggeral.prg, mas o proprio
77: *     cabecalho dele diz: "em codigo NOSSO nunca se chama fConfigGeral - este
78: *     arquivo existe APENAS para binario legado (p-code dos VCX)". O que ela
79: *     fazia esta distribuido e ja aconteceu antes desta tela abrir:
80: *     config.prg (SETs, paths, globais), main.prg (conexao, CarregarEmpresa)
81: *     e, aqui, CarregarDefaultOperacao() - que le o UNICO parametro de que
82: *     este form depende (SigCdPam.opConsLJs). Chamar o wrapper no-op seria
83: *     ruido; mesma decisao de FormSigMvExp e FormSigAtAcs.
84: *==============================================================================
85: 
86: DEFINE CLASS FormSigmdemp AS FormBase
87: 
88:     *-- Propriedades visuais (PILAR 1 - transcritas do SCX legado)
89:     Width       = 718
90:     Height      = 189
91:     AutoCenter  = .T.
92:     BorderStyle = 2
93:     ControlBox  = .F.
94:     MaxButton   = .F.
95:     MinButton   = .F.
96:     TitleBar    = 0
97: 
98:     *-- Dialogo MODAL, padrao do projeto (o SCX legado nao declara WindowType,
99:     *-- mas a tela eh um dialogo de acao unica chamado do menu e o Abrir* do
100:     *-- menu.prg usa Show() sem parametro). CorretorAutomatico injeta este par
101:     *-- quando ausente - ja declarado aqui para o arquivo nascer no estado final.
102:     ShowWindow  = 1
103:     WindowType  = 1
104: 
105:     this_cMensagemErro = ""
106: 
107:     this_cTituloForm = "Muda Empresa de Destino"
108: 
109:     *-- Guardas de REENTRANCIA dos lookups: o FormBuscaAuxiliar eh MODAL, o
110:     *-- Show() tira e devolve o foco e com isso redispara o proprio LostFocus
111:     *-- que abriu o picker - sem a flag, dois dialogos empilhados (regra
112:     *-- CLAUDE.md #37/#47). Uma por campo, para o picker de um nao bloquear o
113:     *-- do outro.
114:     this_lEmLookupEmps   = .F.
115:     this_lEmLookupDopes  = .F.
116:     this_lEmLookupEmpNew = .F.
117: 
118:     *-- Guardas de "valor nao mudou": LostFocus dispara SEMPRE que o campo
119:     *-- perde o foco, enquanto o Valid do legado so roda quando o conteudo
120:     *-- mudou. Sem isso, sair de um campo ja conferido reconsultaria o banco
121:     *-- (e reabriria o picker) a cada passagem.
122:     this_cUltimoEmpsValidado   = ""
123:     this_cUltimoDopesValidado  = ""
124:     this_cUltimoEmpNewValidado = ""
125: 
126:     *-- Trava de UMA VEZ do foco inicial: o Init legado termina com
127:     *-- ".getEmps.SetFocus", mas Activate (o primeiro evento em que o form ja
128:     *-- esta visivel) dispara TODA vez que a tela volta a ser a ativa -
129:     *-- inclusive ao fechar o picker de lookup. Sem a trava, o foco voltaria
130:     *-- para a Empresa e roubaria o cursor do campo em que o usuario esta.
131:     this_lFocoInicial = .F.
132: 
133:     *-- Guarda de reentrancia do Processar: o dialogo de confirmacao eh MODAL
134:     *-- e, sem ela, um duplo-clique gravaria DUAS vezes (dois UPDATE em
135:     *-- SigMvCab e duas linhas de log em SigMdEmp).
136:     this_lProcessando = .F.
137: 
138:     *--------------------------------------------------------------------------
139:     * Init - apenas delega para FormBase.Init() (que chama InicializarForm)
140:     *--------------------------------------------------------------------------
141:     PROCEDURE Init()
142:         RETURN DODEFAULT()
143:     ENDPROC
144: 
145:     *--------------------------------------------------------------------------
146:     * InicializarForm - cria o Business Object e monta a estrutura base
147:     * Chamado automaticamente por FormBase.Init() via DODEFAULT()
148:     *--------------------------------------------------------------------------
149:     PROTECTED PROCEDURE InicializarForm()
150:         LOCAL loc_lSucesso, loc_oErro
151:         loc_lSucesso = .F.
152: 
153:         TRY
154:             THIS.this_oBusinessObject = CREATEOBJECT("SigmdempBO")
155: 
156:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
157:                 THIS.this_cMensagemErro = "Erro ao criar Business Object SigmdempBO." + CHR(13) + ;
158:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject)
159:                 MsgErro(THIS.this_cMensagemErro, "Erro")
160:             ELSE
161:                 THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
162: 
163:                 THIS.ConfigurarCabecalho()
164:                 THIS.ConfigurarMolduras()
165:                 THIS.ConfigurarCamposMovimento()
166:                 THIS.ConfigurarCamposDestino()
167:                 THIS.ConfigurarBotoes()
168: 
169:                 *-- Lookups e eventos de campo e de botao: DEPOIS de todos os
170:                 *-- AddObject, senao o BINDEVENT nao encontra o controle
171:                 THIS.ConfigurarEventos()
172: 
173:                 *-- Ultima parte do Init legado: o default da Operacao
174:                 *-- (SigCdPam.opConsLJs). DEPOIS dos AddObject, porque escreve
175:                 *-- em txt_4c_Dopes - e sem ele a Operacao nasce vazia e a
176:                 *-- validacao de ValidarPreAcao barra os dois botoes de acao.
177:                 THIS.CarregarDefaultOperacao()
178: 
179:                 THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
180:                 THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption
181: 
182:                 THIS.TornarControlesVisiveis(THIS)
183: 
184:                 loc_lSucesso = .T.
185:             ENDIF
186:         CATCH TO loc_oErro
187:             THIS.this_cMensagemErro = loc_oErro.Message
188:             MsgErro(loc_oErro.Message + CHR(13) + ;
189:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
190:                     "Procedure: " + loc_oErro.Procedure, "Erro em InicializarForm")
191:         ENDTRY
192: 
193:         RETURN loc_lSucesso
194:     ENDPROC
195: 
196:     *--------------------------------------------------------------------------
197:     * ConfigurarCabecalho - container escuro superior com labels de titulo
198:     * Equivale a SIGMDEMP.cntSombra/lblSombra/lblTitulo do legado. Nomes
199:     * conforme mapeamento.json da task (cnt_4c_Sombra / lbl_4c_LblSombra /
200:     * lbl_4c_LblTitulo) - identificar por BackColor+altura, nunca pelo nome
201:     * (regra CLAUDE.md #11/memoria cabecalho_deteccao).
202:     *--------------------------------------------------------------------------
203:     PROTECTED PROCEDURE ConfigurarCabecalho()
204:         THIS.AddObject("cnt_4c_Sombra", "Container")
205:         WITH THIS.cnt_4c_Sombra
206:             .Top         = 0
207:             .Left        = 0
208:             .Width       = THIS.Width
209:             .Height      = 80
210:             .BackColor   = RGB(100, 100, 100)
211:             .BackStyle   = 1
212:             .BorderWidth = 0
213:             .Visible     = .T.
214:         ENDWITH
215: 
216:         THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblSombra", "Label")
217:         WITH THIS.cnt_4c_Sombra.lbl_4c_LblSombra
218:             .Top           = 18
219:             .Left          = 10
220:             .Width         = 697
221:             .Height        = 40
222:             .AutoSize      = .F.
223:             .BackStyle     = 0
224:             .WordWrap      = .T.
225:             .Alignment     = 0
226:             .FontName      = "Tahoma"
227:             .FontSize      = 18
228:             .FontBold      = .T.
229:             .FontUnderline = .F.
230:             .ForeColor     = RGB(0, 0, 0)
231:             .Caption       = THIS.Caption
232:         ENDWITH
233: 
234:         THIS.cnt_4c_Sombra.AddObject("lbl_4c_LblTitulo", "Label")
235:         WITH THIS.cnt_4c_Sombra.lbl_4c_LblTitulo
236:             .Top         = 17
237:             .Left        = 10
238:             .Width       = 697
239:             .Height      = 46
240:             .AutoSize    = .F.
241:             .BackStyle   = 0
242:             .WordWrap    = .T.
243:             .Alignment   = 0

*-- Linhas 264 a 307:
264:     * (regra CLAUDE.md #33). Shape tambem nao tem ForeColor - as cores dela
265:     * sao BorderColor / FillColor, e o dump nao sobrepoe nenhuma das duas.
266:     *--------------------------------------------------------------------------
267:     PROTECTED PROCEDURE ConfigurarMolduras()
268:         *-- SIGMDEMP.Shape1 - moldura do bloco Empresa / Operacao / Numero
269:         THIS.AddObject("shp_4c_Shape1", "Shape")
270:         WITH THIS.shp_4c_Shape1
271:             .Top         = 86
272:             .Left        = 28
273:             .Width       = 399
274:             .Height      = 31
275:             .BackStyle   = 0
276:             .FillStyle   = 1
277:             .ColorScheme = 1
278:             .Visible     = .T.
279:         ENDWITH
280: 
281:         *-- SIGMDEMP.Shape3 - faixa dos rotulos "Antigo" / "Novo"
282:         THIS.AddObject("shp_4c_Shape3", "Shape")
283:         WITH THIS.shp_4c_Shape3
284:             .Top         = 119
285:             .Left        = 28
286:             .Width       = 399
287:             .Height      = 24
288:             .BackStyle   = 0
289:             .FillStyle   = 1
290:             .ColorScheme = 1
291:             .Visible     = .T.
292:         ENDWITH
293: 
294:         *-- SIGMDEMP.Shape4 - divisoria interna (metade esquerda = "Antigo")
295:         THIS.AddObject("shp_4c_Shape4", "Shape")
296:         WITH THIS.shp_4c_Shape4
297:             .Top         = 119
298:             .Left        = 28
299:             .Width       = 197
300:             .Height      = 62
301:             .BackStyle   = 0
302:             .FillStyle   = 1
303:             .ColorScheme = 1
304:             .Visible     = .T.
305:         ENDWITH
306: 
307:         *-- SIGMDEMP.Shape2 - moldura externa do bloco Antigo / Novo

*-- Linhas 344 a 387:
344:     * nome proprio (lbl_4c_Movimentacao) para nao estourar "object already
345:     * exists" no AddObject quando Label1 for criado na Fase 6.
346:     *--------------------------------------------------------------------------
347:     PROTECTED PROCEDURE ConfigurarCamposMovimento()
348:         THIS.AddObject("lbl_4c_Movimentacao", "Label")
349:         WITH THIS.lbl_4c_Movimentacao
350:             .Top       = 94
351:             .Left      = 33
352:             .Width     = 90
353:             .Height    = 18
354:             .AutoSize  = .F.
355:             .BackStyle = 0
356:             .Alignment = 0
357:             .FontName  = "Tahoma"
358:             .FontSize  = 8
359:             .ForeColor = RGB(90, 90, 90)
360:             .Caption   = "Movimenta" + CHR(231) + CHR(227) + "o :"
361:             .Visible   = .T.
362:         ENDWITH
363: 
364:         *-- SIGMDEMP.getEmps -> txt_4c_Emps (Empresa do movimento)
365:         THIS.AddObject("txt_4c_Emps", "TextBox")
366:         WITH THIS.txt_4c_Emps
367:             .Top           = 90
368:             .Left          = 127
369:             .Width         = 38
370:             .Height        = 23
371:             .Value         = ""
372:             .MaxLength     = 3
373:             .Format        = "K!"
374:             .SpecialEffect = 1
375:             .TabIndex      = 10
376:             .Visible       = .T.
377:         ENDWITH
378: 
379:         *-- SIGMDEMP.getDopes -> txt_4c_Dopes (Operacao do movimento,
380:         *-- read-only, preenchido com o default de SigCdPam.opConsLJs)
381:         THIS.AddObject("txt_4c_Dopes", "TextBox")
382:         WITH THIS.txt_4c_Dopes
383:             .Top               = 90
384:             .Left              = 167
385:             .Width             = 157
386:             .Height            = 23
387:             .Value             = ""

*-- Linhas 420 a 480:
420:     * Label5/getEmpAnt/getEmpNew.
421:     *
422:     * FASE 6/8 - segunda metade dos campos. Os eventos (Valid/
423:     * InteractiveChange/Click) entram nas Fases 7-8, junto com os botoes.
424:     *
425:     * Label1/Label2 sao AutoSize = .T. no dump (classe label, nao "say") -
426:     * regra CLAUDE.md #23: AutoSize = .T. eh NO-OP em Label criado por
427:     * AddObject, entao aqui vai .AutoSize = .F. com o Width/Height JA
428:     * calculados pelo Form Designer (45x18 / 34x18), transcritos tal como
429:     * estao no dump - nao eh desvio do PILAR 1, eh a mesma geometria.
430:     * Label3/Label5 ("Destino :") seguem o mesmo tratamento.
431:     *
432:     * txt_4c_EmpAnt (getEmpAnt) tem Evento When retornando .F. no legado -
433:     * no Framework Fortyus isso impede o controle de RECEBER FOCO (nao so de
434:     * ser editado). O idioma canonico do projeto para esse caso eh
435:     * ReadOnly = .T. + TabStop = .F. juntos (ReadOnly sozinho deixa o campo
436:     * no ciclo do Tab - memoria tabindex_do_scx_nao_transcrito). O valor
437:     * continua sendo atribuido por codigo (InteractiveChange de txt_4c_Emps/
438:     * txt_4c_Numes e o Click de cmd_4c_BtnCarregar, nas Fases 7-8).
439:     *--------------------------------------------------------------------------
440:     PROTECTED PROCEDURE ConfigurarCamposDestino()
441:         *-- SIGMDEMP.Label1 -> lbl_4c_Label1 ("Antigo")
442:         THIS.AddObject("lbl_4c_Label1", "Label")
443:         WITH THIS.lbl_4c_Label1
444:             .Top       = 123
445:             .Left      = 94
446:             .Width     = 45
447:             .Height    = 18
448:             .AutoSize  = .F.
449:             .BackStyle = 0
450:             .FontName  = "Tahoma"
451:             .FontSize  = 10
452:             .FontBold  = .T.
453:             .ForeColor = RGB(90, 90, 90)
454:             .Caption   = "Antigo"
455:             .Visible   = .T.
456:         ENDWITH
457: 
458:         *-- SIGMDEMP.Label2 -> lbl_4c_Label2 ("Novo")
459:         THIS.AddObject("lbl_4c_Label2", "Label")
460:         WITH THIS.lbl_4c_Label2
461:             .Top       = 123
462:             .Left      = 292
463:             .Width     = 34
464:             .Height    = 18
465:             .AutoSize  = .F.
466:             .BackStyle = 0
467:             .FontName  = "Tahoma"
468:             .FontSize  = 10
469:             .FontBold  = .T.
470:             .ForeColor = RGB(90, 90, 90)
471:             .Caption   = "Novo"
472:             .Visible   = .T.
473:         ENDWITH
474: 
475:         *-- SIGMDEMP.Label3 -> lbl_4c_Label3 ("Destino :" - bloco Antigo)
476:         THIS.AddObject("lbl_4c_Label3", "Label")
477:         WITH THIS.lbl_4c_Label3
478:             .Top       = 151
479:             .Left      = 44
480:             .Width     = 45

*-- Linhas 565 a 608:
565:     * cor e a fonte moram em cada Buttons(N), como o proprio dump declara.
566:     * Os eventos Click dos tres botoes entram nas fases de eventos.
567:     *--------------------------------------------------------------------------
568:     PROTECTED PROCEDURE ConfigurarBotoes()
569:         LOCAL loc_oCmg
570: 
571:         *-- SIGMDEMP.cntBotoes -> cmg_4c_Botoes (CommandGroup usa o prefixo
572:         *-- canonico cmg_4c_, nao o obj_4c_ generico do mapeamento.json)
573:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
574:         loc_oCmg = THIS.cmg_4c_Botoes
575:         WITH loc_oCmg
576:             .Top           = -2
577:             .Left          = 562
578:             .Width         = 160
579:             .Height        = 85
580:             .ButtonCount   = 2
581:             .AutoSize      = .T.
582:             .BackStyle     = 0
583:             .BorderStyle   = 0
584:             .SpecialEffect = 1
585:             .BorderColor   = RGB(136, 189, 188)
586:             .Themes        = .F.
587:             .Value         = 0
588:             .Visible       = .T.
589: 
590:             *-- Buttons(1) = Command1 do legado (btnSair)
591:             WITH .Buttons(1)
592:                 .Top           = 5
593:                 .Left          = 80
594:                 .Width         = 75
595:                 .Height        = 75
596:                 .FontName      = "Comic Sans MS"
597:                 .FontSize      = 8
598:                 .FontBold      = .T.
599:                 .FontItalic    = .T.
600:                 .WordWrap      = .T.
601:                 .Picture       = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
602:                 *-- Caption com a tecla de acesso Alt+C do legado
603:                 *-- (Command1.Caption do dump). PILAR 1: atalho identico.
604:                 .Caption       = "\<Cancelar"
605:                 .Cancel        = .T.
606:                 .MousePointer  = 15
607:                 .ToolTipText   = "[Esc] Encerrar"
608:                 .SpecialEffect = 0

*-- Linhas 669 a 803:
669:     * Mapa dump -> migrado (transcricao 1:1 da SECAO 3 do dump):
670:     *   getEmps.Valid              = fAcessoEmpresa(Usuar,'C',This.Value,This)
671:     *                                -> ValidarEmpsLostFocus / EmpsKeyPress
672:     *   getEmps.InteractiveChange  -> EmpsInteractiveChange
673:     *   getDopes.Valid             = fAcessoMovmto(Usuar,This.Value,This)
674:     *                                -> ValidarDopesLostFocus / DopesKeyPress
675:     *   getNumes.InteractiveChange -> NumesInteractiveChange
676:     *   getEmpNew.Valid            = fAcessoEmpresa(Usuar,'C',This.Value,This)
677:     *                                -> ValidarEmpNewLostFocus / EmpNewKeyPress
678:     *   getEmpAnt.When             = Return .F. -> ja reproduzido em
679:     *                                ConfigurarCamposDestino (ReadOnly+TabStop)
680:     *
681:     * O lookup vai em "LostFocus", NUNCA em "KeyPress" sem testar a tecla
682:     * (regra CLAUDE.md #47): o legado valida no Valid, isto eh, ao SAIR do
683:     * campo. Ligado a KeyPress sem o teste, o picker subiria a CADA caractere
684:     * e o usuario nao conseguiria terminar de digitar o codigo. O KeyPress
685:     * fica so para o atalho de F4, com o teste explicito da tecla.
686:     *
687:     * BINDEVENT exige metodo PUBLIC (regra CLAUDE.md #3): nenhum dos handlers
688:     * abaixo leva PROTECTED, e os ligados a KeyPress declaram os DOIS
689:     * parametros do evento (par_nKeyCode, par_nShiftAltCtrl).
690:     *--------------------------------------------------------------------------
691:     PROTECTED PROCEDURE ConfigurarEventos()
692:         *-- SIGMDEMP.getEmps (Empresa do movimento)
693:         BINDEVENT(THIS.txt_4c_Emps, "LostFocus", THIS, "ValidarEmpsLostFocus")
694:         BINDEVENT(THIS.txt_4c_Emps, "KeyPress", THIS, "EmpsKeyPress")
695:         BINDEVENT(THIS.txt_4c_Emps, "InteractiveChange", THIS, "EmpsInteractiveChange")
696: 
697:         *-- SIGMDEMP.getDopes (Operacao do movimento)
698:         BINDEVENT(THIS.txt_4c_Dopes, "LostFocus", THIS, "ValidarDopesLostFocus")
699:         BINDEVENT(THIS.txt_4c_Dopes, "KeyPress", THIS, "DopesKeyPress")
700: 
701:         *-- SIGMDEMP.getNumes (Numero do movimento)
702:         BINDEVENT(THIS.txt_4c_Numes, "InteractiveChange", THIS, "NumesInteractiveChange")
703: 
704:         *-- SIGMDEMP.getEmpNew (Empresa de Destino NOVA)
705:         BINDEVENT(THIS.txt_4c_EmpNew, "LostFocus", THIS, "ValidarEmpNewLostFocus")
706:         BINDEVENT(THIS.txt_4c_EmpNew, "KeyPress", THIS, "EmpNewKeyPress")
707: 
708:         *-- SIGMDEMP.cntBotoes: no legado cada botao tem o SEU Click, e aqui
709:         *-- cada Buttons(N) do CommandGroup eh ligado ao handler correspondente
710:         *-- (nao ha Click de GRUPO a despachar). A ordem segue a que
711:         *-- ConfigurarBotoes transcreveu do dump:
712:         *--   Buttons(1) = Command1 = btnSair      ("\<Cancelar",  .Cancel = .T.)
713:         *--   Buttons(2) = Command2 = btnConfirmar ("\<Processar")
714:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnCancelarClick")
715:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnProcessarClick")
716: 
717:         *-- SIGMDEMP.btnCarregar.Click (o botao "...")
718:         BINDEVENT(THIS.cmd_4c_BtnCarregar, "Click", THIS, "BtnCarregarClick")
719:     ENDPROC
720: 
721:     *--------------------------------------------------------------------------
722:     * ConexaoAtiva - a conexao global existe e esta valida?
723:     * SQLEXEC com handle invalido NAO devolve -1: dispara EXCECAO (memoria
724:     * sqlexec_handle_invalido_dispara_excecao), e em modo de teste/validacao
725:     * de UI gnConnHandle vale -1. Todo caminho que consulta o banco passa aqui.
726:     *--------------------------------------------------------------------------
727:     PROTECTED FUNCTION ConexaoAtiva()
728:         RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
729:     ENDFUNC
730: 
731:     *--------------------------------------------------------------------------
732:     * ObterUsuarioLogado - equivalente ao PUBLIC "Usuar" do legado Fortyus
733:     * (gc_4c_UsuarioLogado no sistema novo). PADR em 10 como o proprio
734:     * fAcessoEmpresa/fAcessoMovmto fazem com pUsu (SigCdAcE.usuarios,
735:     * SigCdAcU.usuarios e SigCdAcG.usuarios sao char(10)).
736:     *--------------------------------------------------------------------------
737:     PROTECTED FUNCTION ObterUsuarioLogado()
738:         RETURN PADR(ALLTRIM(IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")), 10)
739:     ENDFUNC
740: 
741:     *--------------------------------------------------------------------------
742:     * ObterFiltroAcessoEmpresa - UNIVERSO de empresas que o usuario pode
743:     * escolher. NAO eh enfeite: eh a regra que o fAcessoEmpresa do legado
744:     * aplica ANTES de procurar o codigo digitado (Framework\sigacess.PRG:732),
745:     * e as condicoes que CERCAM a validacao fazem parte dela (regra #21b) -
746:     * sem o filtro, um usuario restrito a empresa 001 passaria a conseguir
747:     * apontar o movimento para a 002.
748:     *
749:     * Transcricao das duas restricoes do legado:
750:     *   1) SigCdPam.BlqmEmps ligado -> so a empresa corrente (_Empr do legado,
751:     *      que no sistema novo eh go_4c_Sistema.cCodEmpresa);
752:     *   2) universo = SigCdEmp INNER JOIN SigCdAcE por Usuarios; se o usuario
753:     *      NAO tem linha nenhuma em SigCdAcE (Reccount < 1) ou eh 4CONTROL, o
754:     *      legado reconsulta SigCdEmp INTEIRA - ou seja, acesso irrestrito.
755:     * A clausula Ativas = 1 do legado NAO entra: ela so vale quando pAtv eh
756:     * passado, e este call site chama com 4 argumentos (pAtv ausente = .F.).
757:     *
758:     * BlqmEmps eh coluna "bit": chega ora Logico ora Numerico conforme o
759:     * driver, por isso ConverterParaLogico (regra CLAUDE.md #13) em vez de
760:     * comparar com 1.
761:     *
762:     * Devolve FRAGMENTO de WHERE (sem a palavra WHERE): o 9o argumento do
763:     * FormBuscaAuxiliar o envolve em " AND (...)" (contrato do par_cFiltro).
764:     * String vazia = nenhuma restricao.
765:     *--------------------------------------------------------------------------
766:     PROTECTED FUNCTION ObterFiltroAcessoEmpresa()
767:         LOCAL loc_cUsu, loc_cFiltro, loc_cEmpLogada, loc_nTotal
768: 
769:         loc_cFiltro = ""
770: 
771:         IF THIS.ConexaoAtiva()
772:             loc_cUsu = THIS.ObterUsuarioLogado()
773: 
774:             *-- 1) SigCdPam.BlqmEmps -> trava na empresa corrente
775:             IF USED("cursor_4c_AcsPam")
776:                 USE IN cursor_4c_AcsPam
777:             ENDIF
778: 
779:             IF SQLEXEC(gnConnHandle, "SELECT blqmemps FROM SigCdPam", "cursor_4c_AcsPam") > 0 ;
780:                     AND USED("cursor_4c_AcsPam") AND RECCOUNT("cursor_4c_AcsPam") > 0
781:                 SELECT cursor_4c_AcsPam
782:                 GO TOP
783:                 IF ConverterParaLogico(cursor_4c_AcsPam.blqmemps)
784:                     loc_cEmpLogada = ""
785:                     IF TYPE("go_4c_Sistema.cCodEmpresa") = "C"
786:                         loc_cEmpLogada = ALLTRIM(go_4c_Sistema.cCodEmpresa)
787:                     ENDIF
788:                     IF !EMPTY(loc_cEmpLogada)
789:                         loc_cFiltro = "cemps = " + EscaparSQL(loc_cEmpLogada)
790:                     ENDIF
791:                 ENDIF
792:             ENDIF
793: 
794:             IF USED("cursor_4c_AcsPam")
795:                 USE IN cursor_4c_AcsPam
796:             ENDIF
797: 
798:             *-- 2) acesso por usuario em SigCdAcE (4CONTROL = acesso total)
799:             IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
800:                 IF USED("cursor_4c_AcsEmp")
801:                     USE IN cursor_4c_AcsEmp
802:                 ENDIF
803: 

*-- Linhas 838 a 1519:
838:     * sem as linhas duplicadas que o Union All podia produzir.
839:     *
840:     * Devolve FRAGMENTO de WHERE (sem WHERE); o OR fica seguro porque tanto o
841:     * FormBuscaAuxiliar quanto a consulta de validacao envolvem o fragmento em
842:     * parenteses proprios.
843:     *--------------------------------------------------------------------------
844:     PROTECTED FUNCTION ObterFiltroAcessoMovimento()
845:         LOCAL loc_cUsu, loc_cFiltro
846: 
847:         loc_cFiltro = ""
848: 
849:         IF THIS.ConexaoAtiva()
850:             loc_cUsu = THIS.ObterUsuarioLogado()
851: 
852:             IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
853:                 loc_cFiltro = "STR(ndopes, 16, 0) IN (" + ;
854:                     "SELECT DISTINCT STR(CAST(b.programas AS numeric(16, 0)), 16, 0) " + ;
855:                     "FROM SigCdAcU b " + ;
856:                     "WHERE b.programas LIKE '0%' AND ISNUMERIC(b.programas) = 1 " + ;
857:                     "AND b.usuarios = " + EscaparSQL(loc_cUsu) + ")" + ;
858:                     " OR STR(ndopes, 16, 0) IN (" + ;
859:                     "SELECT DISTINCT STR(CAST(c.programas AS numeric(16, 0)), 16, 0) " + ;
860:                     "FROM SigCdAcU c " + ;
861:                     "INNER JOIN SigCdAcG d ON d.grupos = c.grupos AND d.usuarios = " + ;
862:                     EscaparSQL(loc_cUsu) + " " + ;
863:                     "WHERE c.programas LIKE '0%' AND ISNUMERIC(c.programas) = 1 " + ;
864:                     "AND c.usuarios = SPACE(10))"
865:             ENDIF
866:         ENDIF
867: 
868:         RETURN loc_cFiltro
869:     ENDFUNC
870: 
871:     *--------------------------------------------------------------------------
872:     * ValidarEmpsLostFocus - SIGMDEMP.getEmps.Valid:
873:     *     =fAcessoEmpresa(Usuar, 'C', This.Value, This)
874:     * fAcessoEmpresa NAO foi portada (memoria facessoempresa_nao_portada): no
875:     * modo LOOKUP a substituicao canonica eh consulta exata em SigCdEmp (chave
876:     * Cemps) + FormBuscaAuxiliar quando o codigo nao casa - exatamente o que o
877:     * legado faz com Seek + fwBuscaSel.
878:     *
879:     * Nao achando o codigo, o legado NAO avisa nada e NAO apaga o que foi
880:     * digitado: ele abre o browse e o digitado vira o prefixo da procura
881:     * (regra CLAUDE.md #50). MsgAviso + limpar o campo deixaria o usuario sem
882:     * jeito de preencher.
883:     *--------------------------------------------------------------------------
884:     PROCEDURE ValidarEmpsLostFocus()
885:         LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado
886: 
887:         *-- guarda de reentrancia: o picker eh MODAL, tira e devolve o foco e
888:         *-- redispara este proprio LostFocus (regra CLAUDE.md #37/#47)
889:         IF THIS.this_lEmLookupEmps
890:             RETURN
891:         ENDIF
892: 
893:         loc_cCodigo = ALLTRIM(THIS.txt_4c_Emps.Value)
894: 
895:         *-- guarda de valor-nao-mudou: LostFocus dispara sempre, o Valid do
896:         *-- legado so roda quando o conteudo do campo mudou
897:         IF loc_cCodigo == THIS.this_cUltimoEmpsValidado
898:             RETURN
899:         ENDIF
900: 
901:         *-- legado: llRet = Empty(pChv) -> nao procura nada
902:         IF EMPTY(loc_cCodigo)
903:             THIS.this_cUltimoEmpsValidado = ""
904:             RETURN
905:         ENDIF
906: 
907:         IF !THIS.ConexaoAtiva()
908:             RETURN
909:         ENDIF
910: 
911:         IF USED("cursor_4c_EmpsVal")
912:             USE IN cursor_4c_EmpsVal
913:         ENDIF
914: 
915:         loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
916:         loc_cSQL    = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
917:                       EscaparSQL(loc_cCodigo) + ;
918:                       IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")
919: 
920:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpsVal")
921: 
922:         IF loc_nResultado > 0 AND USED("cursor_4c_EmpsVal") AND RECCOUNT("cursor_4c_EmpsVal") > 0
923:             SELECT cursor_4c_EmpsVal
924:             GO TOP
925:             THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_EmpsVal.cemps)
926:         ELSE
927:             THIS.AbrirLookupEmps()
928:         ENDIF
929: 
930:         IF USED("cursor_4c_EmpsVal")
931:             USE IN cursor_4c_EmpsVal
932:         ENDIF
933: 
934:         THIS.this_cUltimoEmpsValidado = ALLTRIM(THIS.txt_4c_Emps.Value)
935:     ENDPROC
936: 
937:     *--------------------------------------------------------------------------
938:     * EmpsKeyPress - F4 abre o picker de Empresa direto. O teste da tecla eh
939:     * OBRIGATORIO (regra CLAUDE.md #47): sem ele o picker subiria a cada
940:     * caractere digitado.
941:     *
942:     * F4 = -3. MEDIDO no VFP9 (memoria keycode_f4_eh_menos_3_nao_28_nem_115):
943:     * F1=28, F2=-1, F3=-2, F4=-3, F5=-4 - e 115, que boa parte do acervo
944:     * comenta como "F4", eh a LETRA "s". Enter/Tab NAO entram aqui de
945:     * proposito: eles ja tiram o foco do campo e disparam o LostFocus, que eh
946:     * o equivalente do Valid legado - duplicar abriria o picker duas vezes.
947:     *--------------------------------------------------------------------------
948:     PROCEDURE EmpsKeyPress(par_nKeyCode, par_nShiftAltCtrl)
949:         IF par_nKeyCode = -3
950:             THIS.AbrirLookupEmps()
951:         ENDIF
952:     ENDPROC
953: 
954:     *--------------------------------------------------------------------------
955:     * AbrirLookupEmps - picker de Empresa (SigCdEmp) para txt_4c_Emps.
956:     * Equivale ao fwBuscaSel que o fAcessoEmpresa abre sobre o universo
957:     * filtrado por acesso (crAr3), com as colunas Cemps/Razas que o legado
958:     * declara (AddColuna 'Cemps' "Codigo" + 'Razas' "Nome") e o mesmo titulo
959:     * ("Empresas").
960:     *
961:     * Contrato do FormBuscaAuxiliar (regra CLAUDE.md #36/#37): 1o argumento eh
962:     * o HANDLE da conexao; o Init ja tenta o match EXATO, entao o Show() so
963:     * roda quando this_lAchouRegistro eh .F., e o valor so eh atribuido sob
964:     * this_lSelecionou - sem essa guarda, cancelar o dialogo ZERARIA o campo.
965:     *--------------------------------------------------------------------------
966:     PROCEDURE AbrirLookupEmps()
967:         LOCAL loc_oBusca, loc_cFiltro, loc_oErro
968: 
969:         IF THIS.this_lEmLookupEmps
970:             RETURN
971:         ENDIF
972: 
973:         IF !THIS.ConexaoAtiva()
974:             RETURN
975:         ENDIF
976: 
977:         THIS.this_lEmLookupEmps = .T.
978: 
979:         TRY
980:             loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
981: 
982:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
983:                 "SigCdEmp", "cursor_4c_BuscaEmps", "Cemps", ;
984:                 ALLTRIM(THIS.txt_4c_Emps.Value), ;
985:                 "Empresas", .F., .T., loc_cFiltro)
986: 
987:             IF VARTYPE(loc_oBusca) = "O"
988:                 IF !loc_oBusca.this_lAchouRegistro
989:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
990:                     loc_oBusca.mAddColuna("Razas", "", "Nome")
991:                     loc_oBusca.Show()
992:                 ENDIF
993: 
994:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmps")
995:                     SELECT cursor_4c_BuscaEmps
996:                     THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_BuscaEmps.Cemps)
997:                 ENDIF
998: 
999:                 loc_oBusca.Release()
1000:             ENDIF
1001: 
1002:             IF USED("cursor_4c_BuscaEmps")
1003:                 USE IN cursor_4c_BuscaEmps
1004:             ENDIF
1005:         CATCH TO loc_oErro
1006:             MsgErro(loc_oErro.Message + CHR(13) + ;
1007:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1008:                     "Procedure: " + loc_oErro.Procedure, "Erro na busca de Empresa")
1009:         ENDTRY
1010: 
1011:         THIS.this_lEmLookupEmps = .F.
1012:     ENDPROC
1013: 
1014:     *--------------------------------------------------------------------------
1015:     * ValidarEmpNewLostFocus - SIGMDEMP.getEmpNew.Valid:
1016:     *     =fAcessoEmpresa(Usuar, 'C', This.Value, This)
1017:     * Mesma substituicao de ValidarEmpsLostFocus, sobre o campo da Empresa de
1018:     * Destino NOVA. O legado passa so o objeto do CODIGO (pObD ausente), ou
1019:     * seja nao existe campo de descricao a preencher - a Razao Social aparece
1020:     * apenas como coluna do picker.
1021:     *--------------------------------------------------------------------------
1022:     PROCEDURE ValidarEmpNewLostFocus()
1023:         LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado
1024: 
1025:         IF THIS.this_lEmLookupEmpNew
1026:             RETURN
1027:         ENDIF
1028: 
1029:         loc_cCodigo = ALLTRIM(THIS.txt_4c_EmpNew.Value)
1030: 
1031:         IF loc_cCodigo == THIS.this_cUltimoEmpNewValidado
1032:             RETURN
1033:         ENDIF
1034: 
1035:         IF EMPTY(loc_cCodigo)
1036:             THIS.this_cUltimoEmpNewValidado = ""
1037:             RETURN
1038:         ENDIF
1039: 
1040:         IF !THIS.ConexaoAtiva()
1041:             RETURN
1042:         ENDIF
1043: 
1044:         IF USED("cursor_4c_EmpNewVal")
1045:             USE IN cursor_4c_EmpNewVal
1046:         ENDIF
1047: 
1048:         loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
1049:         loc_cSQL    = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
1050:                       EscaparSQL(loc_cCodigo) + ;
1051:                       IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")
1052: 
1053:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpNewVal")
1054: 
1055:         IF loc_nResultado > 0 AND USED("cursor_4c_EmpNewVal") AND RECCOUNT("cursor_4c_EmpNewVal") > 0
1056:             SELECT cursor_4c_EmpNewVal
1057:             GO TOP
1058:             THIS.txt_4c_EmpNew.Value = ALLTRIM(cursor_4c_EmpNewVal.cemps)
1059:         ELSE
1060:             THIS.AbrirLookupEmpNew()
1061:         ENDIF
1062: 
1063:         IF USED("cursor_4c_EmpNewVal")
1064:             USE IN cursor_4c_EmpNewVal
1065:         ENDIF
1066: 
1067:         THIS.this_cUltimoEmpNewValidado = ALLTRIM(THIS.txt_4c_EmpNew.Value)
1068:     ENDPROC
1069: 
1070:     *--------------------------------------------------------------------------
1071:     * EmpNewKeyPress - F4 (= -3, medido) abre o picker de Empresa de Destino.
1072:     *--------------------------------------------------------------------------
1073:     PROCEDURE EmpNewKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1074:         IF par_nKeyCode = -3
1075:             THIS.AbrirLookupEmpNew()
1076:         ENDIF
1077:     ENDPROC
1078: 
1079:     *--------------------------------------------------------------------------
1080:     * AbrirLookupEmpNew - picker de Empresa (SigCdEmp) para txt_4c_EmpNew.
1081:     * Cursor de busca PROPRIO (cursor_4c_BuscaEmpNew): reusar o mesmo alias do
1082:     * lookup de txt_4c_Emps faria um picker fechar o cursor que o outro ainda
1083:     * esta lendo.
1084:     *--------------------------------------------------------------------------
1085:     PROCEDURE AbrirLookupEmpNew()
1086:         LOCAL loc_oBusca, loc_cFiltro, loc_oErro
1087: 
1088:         IF THIS.this_lEmLookupEmpNew
1089:             RETURN
1090:         ENDIF
1091: 
1092:         IF !THIS.ConexaoAtiva()
1093:             RETURN
1094:         ENDIF
1095: 
1096:         THIS.this_lEmLookupEmpNew = .T.
1097: 
1098:         TRY
1099:             loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
1100: 
1101:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1102:                 "SigCdEmp", "cursor_4c_BuscaEmpNew", "Cemps", ;
1103:                 ALLTRIM(THIS.txt_4c_EmpNew.Value), ;
1104:                 "Empresas", .F., .T., loc_cFiltro)
1105: 
1106:             IF VARTYPE(loc_oBusca) = "O"
1107:                 IF !loc_oBusca.this_lAchouRegistro
1108:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
1109:                     loc_oBusca.mAddColuna("Razas", "", "Nome")
1110:                     loc_oBusca.Show()
1111:                 ENDIF
1112: 
1113:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmpNew")
1114:                     SELECT cursor_4c_BuscaEmpNew
1115:                     THIS.txt_4c_EmpNew.Value = ALLTRIM(cursor_4c_BuscaEmpNew.Cemps)
1116:                 ENDIF
1117: 
1118:                 loc_oBusca.Release()
1119:             ENDIF
1120: 
1121:             IF USED("cursor_4c_BuscaEmpNew")
1122:                 USE IN cursor_4c_BuscaEmpNew
1123:             ENDIF
1124:         CATCH TO loc_oErro
1125:             MsgErro(loc_oErro.Message + CHR(13) + ;
1126:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1127:                     "Procedure: " + loc_oErro.Procedure, ;
1128:                     "Erro na busca de Empresa de Destino")
1129:         ENDTRY
1130: 
1131:         THIS.this_lEmLookupEmpNew = .F.
1132:     ENDPROC
1133: 
1134:     *--------------------------------------------------------------------------
1135:     * ValidarDopesLostFocus - SIGMDEMP.getDopes.Valid:
1136:     *     =fAcessoMovmto(Usuar, This.Value, This)
1137:     * fAcessoMovmto NAO foi portada: a substituicao canonica do projeto eh
1138:     * consulta exata em SigCdOpe + FormBuscaAuxiliar.
1139:     *
1140:     * SigCdOpe eh SINGLE-COLUMN (memoria sigcdope_single_column): Dopes eh a
1141:     * chave E a descricao ao mesmo tempo - NAO existe coluna descs/descrs
1142:     * nessa tabela, e acrescentar uma segunda mAddColuna estouraria
1143:     * "Variable 'DESCRS' is not found" no ConfigurarGrid do picker.
1144:     *
1145:     * No SCX legado getDopes nasce Enabled = .F. (o Init preenche com o
1146:     * default de SigCdPam.opConsLJs) - este Valid, como no legado, so se torna
1147:     * alcancavel se o campo for habilitado. Reproduzi-lo mantem a paridade sem
1148:     * mudar comportamento: o campo segue desabilitado, igual ao original.
1149:     *--------------------------------------------------------------------------
1150:     PROCEDURE ValidarDopesLostFocus()
1151:         LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado
1152: 
1153:         IF THIS.this_lEmLookupDopes
1154:             RETURN
1155:         ENDIF
1156: 
1157:         loc_cCodigo = ALLTRIM(THIS.txt_4c_Dopes.Value)
1158: 
1159:         IF loc_cCodigo == THIS.this_cUltimoDopesValidado
1160:             RETURN
1161:         ENDIF
1162: 
1163:         *-- legado: llRet = (Empty(pUsu) Or Empty(pOpe)) -> nao procura nada
1164:         IF EMPTY(loc_cCodigo) OR EMPTY(ALLTRIM(THIS.ObterUsuarioLogado()))
1165:             THIS.this_cUltimoDopesValidado = loc_cCodigo
1166:             RETURN
1167:         ENDIF
1168: 
1169:         IF !THIS.ConexaoAtiva()
1170:             RETURN
1171:         ENDIF
1172: 
1173:         IF USED("cursor_4c_DopesVal")
1174:             USE IN cursor_4c_DopesVal
1175:         ENDIF
1176: 
1177:         loc_cFiltro = THIS.ObterFiltroAcessoMovimento()
1178:         loc_cSQL    = "SELECT dopes FROM SigCdOpe WHERE dopes = " + ;
1179:                       EscaparSQL(loc_cCodigo) + ;
1180:                       IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")
1181: 
1182:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DopesVal")
1183: 
1184:         IF loc_nResultado > 0 AND USED("cursor_4c_DopesVal") AND RECCOUNT("cursor_4c_DopesVal") > 0
1185:             SELECT cursor_4c_DopesVal
1186:             GO TOP
1187:             THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_DopesVal.dopes)
1188:         ELSE
1189:             THIS.AbrirLookupDopes()
1190:         ENDIF
1191: 
1192:         IF USED("cursor_4c_DopesVal")
1193:             USE IN cursor_4c_DopesVal
1194:         ENDIF
1195: 
1196:         THIS.this_cUltimoDopesValidado = ALLTRIM(THIS.txt_4c_Dopes.Value)
1197:     ENDPROC
1198: 
1199:     *--------------------------------------------------------------------------
1200:     * DopesKeyPress - F4 (= -3, medido) abre o picker de Movimentacao.
1201:     *--------------------------------------------------------------------------
1202:     PROCEDURE DopesKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1203:         IF par_nKeyCode = -3
1204:             THIS.AbrirLookupDopes()
1205:         ENDIF
1206:     ENDPROC
1207: 
1208:     *--------------------------------------------------------------------------
1209:     * AbrirLookupDopes - picker de Movimentacao (SigCdOpe.Dopes), equivalente
1210:     * ao fwBuscaSel que o fAcessoMovmto abre sobre o universo de operacoes
1211:     * liberadas para o usuario. Titulo e coluna como no legado
1212:     * (AddColuna 'Dopes' "Movimentacao"); a coluna Ordes do legado eh so
1213:     * ordenacao interna (AddColuna com titulo VAZIO) e nao entra.
1214:     *--------------------------------------------------------------------------
1215:     PROCEDURE AbrirLookupDopes()
1216:         LOCAL loc_oBusca, loc_cFiltro, loc_oErro
1217: 
1218:         IF THIS.this_lEmLookupDopes
1219:             RETURN
1220:         ENDIF
1221: 
1222:         IF !THIS.ConexaoAtiva()
1223:             RETURN
1224:         ENDIF
1225: 
1226:         THIS.this_lEmLookupDopes = .T.
1227: 
1228:         TRY
1229:             loc_cFiltro = THIS.ObterFiltroAcessoMovimento()
1230: 
1231:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1232:                 "SigCdOpe", "cursor_4c_BuscaDopes", "Dopes", ;
1233:                 ALLTRIM(THIS.txt_4c_Dopes.Value), ;
1234:                 "Movimenta" + CHR(231) + CHR(245) + "es", .F., .T., loc_cFiltro)
1235: 
1236:             IF VARTYPE(loc_oBusca) = "O"
1237:                 IF !loc_oBusca.this_lAchouRegistro
1238:                     loc_oBusca.mAddColuna("Dopes", "", "Movimenta" + CHR(231) + CHR(227) + "o")
1239:                     loc_oBusca.Show()
1240:                 ENDIF
1241: 
1242:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDopes")
1243:                     SELECT cursor_4c_BuscaDopes
1244:                     THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaDopes.Dopes)
1245:                 ENDIF
1246: 
1247:                 loc_oBusca.Release()
1248:             ENDIF
1249: 
1250:             IF USED("cursor_4c_BuscaDopes")
1251:                 USE IN cursor_4c_BuscaDopes
1252:             ENDIF
1253:         CATCH TO loc_oErro
1254:             MsgErro(loc_oErro.Message + CHR(13) + ;
1255:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1256:                     "Procedure: " + loc_oErro.Procedure, ;
1257:                     "Erro na busca de Movimenta" + CHR(231) + CHR(227) + "o")
1258:         ENDTRY
1259: 
1260:         THIS.this_lEmLookupDopes = .F.
1261:     ENDPROC
1262: 
1263:     *--------------------------------------------------------------------------
1264:     * EmpsInteractiveChange - SIGMDEMP.getEmps.InteractiveChange, transcrito:
1265:     *     ThisForm.getNumes.Value = 0
1266:     *     ThisForm.getEmpAnt.Value = []
1267:     *     ThisForm.getEmpNew.Value = []
1268:     * Trocar a Empresa muda a chave posicional EmpDopNums do movimento, logo o
1269:     * Numero e as duas Empresas de Destino que estavam na tela deixam de valer.
1270:     * O "ultimo validado" de EmpNew tambem eh zerado: sem isso a guarda de
1271:     * valor-nao-mudou acharia que o campo recem-limpo ja foi conferido.
1272:     *--------------------------------------------------------------------------
1273:     PROCEDURE EmpsInteractiveChange()
1274:         THIS.txt_4c_Numes.Value  = 0
1275:         THIS.txt_4c_EmpAnt.Value = ""
1276:         THIS.txt_4c_EmpNew.Value = ""
1277:         THIS.this_cUltimoEmpNewValidado = ""
1278:     ENDPROC
1279: 
1280:     *--------------------------------------------------------------------------
1281:     * NumesInteractiveChange - SIGMDEMP.getNumes.InteractiveChange, transcrito:
1282:     *     ThisForm.getEmpAnt.Value = []
1283:     *     ThisForm.getEmpNew.Value = []
1284:     * (o legado NAO mexe na Empresa nem na Operacao aqui - so nos dois campos
1285:     * de destino, que dependem do movimento localizado)
1286:     *--------------------------------------------------------------------------
1287:     PROCEDURE NumesInteractiveChange()
1288:         THIS.txt_4c_EmpAnt.Value = ""
1289:         THIS.txt_4c_EmpNew.Value = ""
1290:         THIS.this_cUltimoEmpNewValidado = ""
1291:     ENDPROC
1292: 
1293:     *--------------------------------------------------------------------------
1294:     * FASE 7/8 - EVENTOS PRINCIPAIS DOS BOTOES
1295:     *
1296:     * Este legado NAO tem CRUD algum: SIGMDEMP herda de "form" PURO (nao de
1297:     * frmcadastro), nao tem Grupo_Op nem Pagina.Lista/Dados, e os UNICOS
1298:     * botoes do dump sao
1299:     *   SIGMDEMP.cntBotoes.btnConfirmar.Click -> BtnProcessarClick
1300:     *   SIGMDEMP.cntBotoes.btnSair.Click      -> BtnCancelarClick
1301:     *   SIGMDEMP.btnCarregar.Click            -> BtnCarregarClick
1302:     * Os quatro nomes BtnIncluirClick/BtnAlterarClick/BtnVisualizarClick/
1303:     * BtnExcluirClick sao convencao de form CRUD: criar os quatro aqui
1304:     * obrigaria a INVENTAR botoes que o legado nao tem (viola o PILAR 1 e a
1305:     * regra "NUNCA inventar") ou a deixar metodos vazios (proibido pela regra
1306:     * de completude). O que esta fase entrega sao os eventos dos tres botoes
1307:     * que o legado REALMENTE tem, transcritos da SECAO 3 do dump.
1308:     *
1309:     * Entra aqui tambem a ultima pendencia do Init legado (o default da
1310:     * Operacao, CarregarDefaultOperacao): sem ele txt_4c_Dopes nasce VAZIO,
1311:     * a validacao "A Operacao Nao Foi Informada!!!" barraria TODA acao e os
1312:     * dois botoes de acao seriam inalcancaveis.
1313:     *--------------------------------------------------------------------------
1314: 
1315:     *--------------------------------------------------------------------------
1316:     * CarregarDefaultOperacao - ultima parte do PROCEDURE Init legado:
1317:     *     .poDataMgr.CursorQuery([SigCdPam],[crSigCdPam])
1318:     *     .getDopes.Value = crSigCdPam.opConsLJs
1319:     *     .getDopes.Refresh
1320:     * SigCdPam eh a tabela de parametros de UMA LINHA so - SELECT sem WHERE,
1321:     * NUNCA "WHERE Emps = ..." (ela nao tem essa coluna; memoria
1322:     * sigcdpam_where_emps_invalido). Coluna conferida no schema canonico
1323:     * (docs/schema.sql, UTF-16, lido com Get-Content -Raw - regra #14):
1324:     * SigCdPam.opconsljs char(20) NOT NULL.
1325:     *
1326:     * getDopes eh Enabled = .F. no SCX (transcrito em
1327:     * ConfigurarCamposMovimento), ou seja o usuario NUNCA digita a Operacao:
1328:     * ela vem exclusivamente deste default. Por isso a falha aqui nao pode
1329:     * ser muda - sem valor, os dois botoes de acao ficam travados na
1330:     * validacao e o usuario nao tem como descobrir por que.
1331:     *
1332:     * TRY proprio para que uma falha de parametro NAO derrube o Init inteiro
1333:     * (o TRY de InicializarForm devolveria .F. e o form nao abriria); CATCH
1334:     * nunca silencioso (regra #9) e nenhum RETURN dentro do TRY (regra #1).
1335:     *--------------------------------------------------------------------------
1336:     PROTECTED PROCEDURE CarregarDefaultOperacao()
1337:         LOCAL loc_nResultado, loc_lSucesso, loc_oErro
1338: 
1339:         loc_lSucesso = .F.
1340:         THIS.txt_4c_Dopes.Value = ""
1341: 
1342:         IF THIS.ConexaoAtiva()
1343:             TRY
1344:                 IF USED("cursor_4c_PamOpe")
1345:                     USE IN cursor_4c_PamOpe
1346:                 ENDIF
1347: 
1348:                 loc_nResultado = SQLEXEC(gnConnHandle, ;
1349:                     "SELECT opconsljs FROM SigCdPam", "cursor_4c_PamOpe")
1350: 
1351:                 IF loc_nResultado > 0 AND USED("cursor_4c_PamOpe") ;
1352:                         AND RECCOUNT("cursor_4c_PamOpe") > 0
1353:                     SELECT cursor_4c_PamOpe
1354:                     GO TOP
1355:                     THIS.txt_4c_Dopes.Value = ALLTRIM(TratarNulo(cursor_4c_PamOpe.opconsljs, ""))
1356:                     THIS.txt_4c_Dopes.Refresh()
1357:                     loc_lSucesso = !EMPTY(THIS.txt_4c_Dopes.Value)
1358:                 ENDIF
1359: 
1360:                 IF USED("cursor_4c_PamOpe")
1361:                     USE IN cursor_4c_PamOpe
1362:                 ENDIF
1363:             CATCH TO loc_oErro
1364:                 MsgErro("Erro ao ler o par" + CHR(226) + "metro da Opera" + CHR(231) + ;
1365:                     CHR(227) + "o (SigCdPam.opconsljs):" + CHR(13) + loc_oErro.Message, ;
1366:                     "Erro")
1367:                 IF USED("cursor_4c_PamOpe")
1368:                     USE IN cursor_4c_PamOpe
1369:                 ENDIF
1370:             ENDTRY
1371: 
1372:             IF !loc_lSucesso
1373:                 MsgAviso("Configura" + CHR(231) + CHR(227) + "o de Par" + CHR(226) + ;
1374:                     "metros do Sistema N" + CHR(227) + "o Encontrada: a Opera" + ;
1375:                     CHR(231) + CHR(227) + "o de Consulta (SigCdPam) est" + CHR(225) + ;
1376:                     " em branco.", "Aten" + CHR(231) + CHR(227) + "o")
1377:             ENDIF
1378:         ENDIF
1379: 
1380:         RETURN loc_lSucesso
1381:     ENDPROC
1382: 
1383:     *--------------------------------------------------------------------------
1384:     * Activate - o Init legado termina com ".getEmps.SetFocus". SetFocus NAO
1385:     * pode ir no InicializarForm: ali o form ainda nao esta visivel e a
1386:     * chamada estoura (e o erro cairia no TRY do Init, impedindo a tela de
1387:     * abrir). Activate eh o primeiro evento em que o form JA esta visivel.
1388:     *
1389:     * this_lFocoInicial trava de UMA VEZ: Activate dispara toda vez que a
1390:     * tela volta a ser a ativa (inclusive ao fechar o picker de lookup), e
1391:     * reposicionar o foco ali roubaria o cursor do campo em que o usuario
1392:     * esta.
1393:     *--------------------------------------------------------------------------
1394:     PROCEDURE Activate()
1395:         IF !THIS.this_lFocoInicial
1396:             THIS.this_lFocoInicial = .T.
1397:             THIS.FocarCampo(THIS.txt_4c_Emps)
1398:         ENDIF
1399: 
1400:         DODEFAULT()
1401:     ENDPROC
1402: 
1403:     *--------------------------------------------------------------------------
1404:     * FocarCampo - SetFocus GUARDADO, usado por toda a validacao dos botoes.
1405:     * O legado faz "ThisForm.getEmps.SetFocus" cru, mas la todos os campos
1406:     * estao habilitados; aqui txt_4c_Dopes eh Enabled = .F. e txt_4c_EmpAnt
1407:     * eh ReadOnly + TabStop = .F. (transcricao do When = .F. legado), e
1408:     * SetFocus em controle desabilitado/sem foco - ou em form que ainda nao
1409:     * apareceu - dispara erro de runtime. O guard preserva a intencao (levar
1410:     * o usuario ao campo do problema) sem derrubar a tela.
1411:     *--------------------------------------------------------------------------
1412:     PROTECTED PROCEDURE FocarCampo(par_oControle)
1413:         IF VARTYPE(par_oControle) != "O"
1414:             RETURN
1415:         ENDIF
1416: 
1417:         IF !THIS.Visible
1418:             RETURN
1419:         ENDIF
1420: 
1421:         IF !par_oControle.Enabled OR !par_oControle.Visible
1422:             RETURN
1423:         ENDIF
1424: 
1425:         *-- IF aninhado, e nao "PEMSTATUS(...) AND par_oControle.ReadOnly":
1426:         *-- medido no VFP9 (2026-12-09) que o AND do IF faz short-circuit e a
1427:         *-- forma de uma linha NAO estoura com a propriedade ausente, mas o
1428:         *-- aninhado nao depende dessa ordem de avaliacao em nenhum contexto.
1429:         IF PEMSTATUS(par_oControle, "ReadOnly", 5)
1430:             IF par_oControle.ReadOnly
1431:                 RETURN
1432:             ENDIF
1433:         ENDIF
1434: 
1435:         IF PEMSTATUS(par_oControle, "TabStop", 5)
1436:             IF !par_oControle.TabStop
1437:                 RETURN
1438:             ENDIF
1439:         ENDIF
1440: 
1441:         par_oControle.SetFocus()
1442:     ENDPROC
1443: 
1444:     *--------------------------------------------------------------------------
1445:     * ValidarPreAcao - as TRES validacoes que o legado repete, com o MESMO
1446:     * texto e o MESMO SetFocus, no topo de btnConfirmar.Click E de
1447:     * btnCarregar.Click:
1448:     *     If Empty(getEmps.Value)  -> "A Empresa Nao Foi Informada!!!"
1449:     *     If Empty(getDopes.Value) -> "A Operacao Nao Foi Informada!!!"
1450:     *     If Empty(getNumes.Value) -> "O Codigo Nao Foi Informado!!!"
1451:     * Guard que o legado escreve no Click vale para TODAS as acoes do grupo:
1452:     * vira UM metodo chamado por TODOS os handlers, nunca copia em cada um
1453:     * (regra "guard do Click do CommandGroup vale para todas as opcoes").
1454:     *
1455:     * EMPTY() e nao ALLTRIM(): o legado usa Empty(), que serve tanto para o
1456:     * char com espacos (Emps/Dopes) quanto para o numerico zero (Numes) -
1457:     * ALLTRIM sobre txt_4c_Numes.Value, que eh NUMERICO, dispararia erro 11.
1458:     *
1459:     * MsgAviso e nao MsgErro: eh validacao de UI (campo obrigatorio), nao
1460:     * erro tecnico - MsgErro traz o dialogo vermelho com "Fechar Aplicacao".
1461:     * O titulo "Dados Incompletos" eh o do legado.
1462:     *--------------------------------------------------------------------------
1463:     PROCEDURE ValidarPreAcao()
1464:         LOCAL loc_lOk
1465: 
1466:         loc_lOk = .F.
1467: 
1468:         DO CASE
1469:         CASE EMPTY(THIS.txt_4c_Emps.Value)
1470:             MsgAviso("A Empresa N" + CHR(227) + "o Foi Informada!!!", "Dados Incompletos")
1471:             THIS.FocarCampo(THIS.txt_4c_Emps)
1472: 
1473:         CASE EMPTY(THIS.txt_4c_Dopes.Value)
1474:             MsgAviso("A Opera" + CHR(231) + CHR(227) + "o N" + CHR(227) + ;
1475:                 "o Foi Informada!!!", "Dados Incompletos")
1476:             THIS.FocarCampo(THIS.txt_4c_Dopes)
1477: 
1478:         CASE EMPTY(THIS.txt_4c_Numes.Value)
1479:             MsgAviso("O C" + CHR(243) + "digo N" + CHR(227) + "o Foi Informado!!!", ;
1480:                 "Dados Incompletos")
1481:             THIS.FocarCampo(THIS.txt_4c_Numes)
1482: 
1483:         OTHERWISE
1484:             loc_lOk = .T.
1485:         ENDCASE
1486: 
1487:         RETURN loc_lOk
1488:     ENDPROC
1489: 
1490:     *--------------------------------------------------------------------------
1491:     * ObterNumeroMovimento - o Numero do movimento como NUMERICO, que eh o
1492:     * que MontarChaveEmpDopNums espera (STR(Numes, 6) na chave posicional).
1493:     * txt_4c_Numes nasce com .Value = 0 e InputMask "999999", logo eh sempre
1494:     * numerico - mas o VFP deixa o tipo de .Value seguir o que lhe for
1495:     * atribuido, e passar Caractere ao STR() do BO dispararia erro 11 em
1496:     * runtime (mesma familia do "STR de coluna char").
1497:     *--------------------------------------------------------------------------
1498:     PROTECTED FUNCTION ObterNumeroMovimento()
1499:         LOCAL loc_uValor
1500: 
1501:         loc_uValor = THIS.txt_4c_Numes.Value
1502: 
1503:         RETURN IIF(VARTYPE(loc_uValor) = "N", loc_uValor, ;
1504:                    VAL(ALLTRIM(TRANSFORM(NVL(loc_uValor, 0)))))
1505:     ENDFUNC
1506: 
1507:     *--------------------------------------------------------------------------
1508:     * LocalizarMovimento - consulta SigMvCab pela chave posicional e devolve
1509:     * .T. quando o movimento existe. Usado pelo botao "..." (que exibe a
1510:     * Empresa de Destino atual) E pelo Processar, como guarda ANTES de
1511:     * gravar.
1512:     *
1513:     * Por que o Processar tambem precisa disto: o legado detecta o movimento
1514:     * inexistente pelo retorno do proprio UPDATE -
1515:     *     If Thisform.poDataMgr.SqlExecute(lcUpdate) < 1
1516:     *        Messagebox("Favor reinicializar o processo !!!", 16, ...)
1517:     * ou seja, ZERO linha afetada eh FALHA para ele. SQLEXEC do VFP9 NAO
1518:     * devolve a contagem de linhas de um UPDATE dentro de lote T-SQL: devolve
1519:     * >= 0 por ter executado, e com isso um EmpDopNums inexistente passaria

*-- Linhas 1539 a 1647:
1539:         ENDIF
1540: 
1541:         IF !THIS.ConexaoAtiva()
1542:             MsgAviso("Sem conex" + CHR(227) + "o com o banco de dados - n" + CHR(227) + ;
1543:                 "o foi poss" + CHR(237) + "vel localizar a movimenta" + CHR(231) + ;
1544:                 CHR(227) + "o.", "Aten" + CHR(231) + CHR(227) + "o")
1545:             RETURN .F.
1546:         ENDIF
1547: 
1548:         loc_lAchou = loc_oBO.CarregarMovimento(THIS.txt_4c_Emps.Value, ;
1549:                                                THIS.txt_4c_Dopes.Value, ;
1550:                                                THIS.ObterNumeroMovimento())
1551: 
1552:         IF !loc_lAchou
1553:             loc_cMsg = ALLTRIM(NVL(loc_oBO.this_cMensagemErro, ""))
1554:             IF EMPTY(loc_cMsg)
1555:                 loc_cMsg = "A Opera" + CHR(231) + CHR(227) + "o Informada N" + ;
1556:                     CHR(227) + "o foi localizada!!!"
1557:             ENDIF
1558:             MsgAviso(loc_cMsg, "Dados Incorretos")
1559:             THIS.FocarCampo(THIS.txt_4c_Emps)
1560:         ENDIF
1561: 
1562:         RETURN loc_lAchou
1563:     ENDFUNC
1564: 
1565:     *--------------------------------------------------------------------------
1566:     * BtnCarregarClick - SIGMDEMP.btnCarregar.Click (o botao "..."), inteiro:
1567:     *     [tres validacoes de campo vazio - ver ValidarPreAcao]
1568:     *     lcEdn = Padr(getEmps,3) + Padr(getDopes,20) + Str(getNumes,6)
1569:     *     poDataMgr.CursorQuery("SigMvCab","LocalMvCab","EmpDopNums",lcEdn,"EmpDs")
1570:     *     If Not Used("LocalMvCab") Or Reccount("LocalMvCab") < 1
1571:     *        "A Operacao Informada Nao foi localizada!!!" + getEmps.SetFocus
1572:     *     getEmpAnt.Value = LocalMvCab.EmpDs
1573:     *     getEmpAnt.Refresh
1574:     *     getEmpNew.SetFocus()
1575:     * A chave posicional eh montada pelo BO (MontarChaveEmpDopNums) com PADR
1576:     * nas partes - ALLTRIM nelas devolveria ZERO linha em silencio (regra #42).
1577:     *--------------------------------------------------------------------------
1578:     PROCEDURE BtnCarregarClick()
1579:         IF !THIS.ValidarPreAcao()
1580:             RETURN
1581:         ENDIF
1582: 
1583:         IF !THIS.LocalizarMovimento()
1584:             RETURN
1585:         ENDIF
1586: 
1587:         *-- "getEmpAnt.Value = LocalMvCab.EmpDs" + "getEmpAnt.Refresh" do
1588:         *-- legado: o sentido BO -> tela mora em BOParaForm (fonte unica),
1589:         *-- para o fallback de FormParaBO e este Click nao divergirem
1590:         THIS.BOParaForm()
1591: 
1592:         THIS.FocarCampo(THIS.txt_4c_EmpNew)
1593:     ENDPROC
1594: 
1595:     *--------------------------------------------------------------------------
1596:     * BtnProcessarClick - SIGMDEMP.cntBotoes.btnConfirmar.Click (Buttons(2),
1597:     * Caption "\<Processar").
1598:     *
1599:     * Wrapper fino + <Nome>Exec: a guarda de reentrancia tem de ser imune aos
1600:     * RETURN antecipados do corpo (validacao recusando, confirmacao negada).
1601:     * Com set no topo / clear antes do ENDPROC, o primeiro RETURN deixaria a
1602:     * flag presa em .T. e MATARIA o botao pelo resto da vida do form (mesmo
1603:     * idioma da regra #47). A guarda importa aqui mais do que num lookup: o
1604:     * dialogo de confirmacao eh MODAL, e sem ela um duplo-clique gravaria
1605:     * DUAS vezes - dois UPDATE e duas linhas de log em SigMdEmp.
1606:     *--------------------------------------------------------------------------
1607:     PROCEDURE BtnProcessarClick()
1608:         IF THIS.this_lProcessando
1609:             RETURN
1610:         ENDIF
1611: 
1612:         THIS.this_lProcessando = .T.
1613:         THIS.ProcessarAlteracaoExec()
1614:         THIS.this_lProcessando = .F.
1615:     ENDPROC
1616: 
1617:     *--------------------------------------------------------------------------
1618:     * ProcessarAlteracaoExec - corpo de btnConfirmar.Click, transcrito:
1619:     *     [tres validacoes de campo vazio - ValidarPreAcao]
1620:     *     lcEdn = Padr(Emps,3)+Padr(Dopes,20)+Str(Numes,6)
1621:     *     If Messagebox([Confirma a alteracao da Empresa de Destino?],4+32,
1622:     *                   [Atencao]) <> 6 -> Return .F.
1623:     *     =fGravarLog("T", [SIGMDEMP], [ALTERAR], lcMsg, Usuar)
1624:     *     Update SigMvCab Set Empds = lcEmpNew Where EmpDopNums = lcEdn
1625:     *     Select crSigMdEmp / Append Blank / Replace EmpDopNums, EmpDsAnt,
1626:     *            EmpDsAtu, Data, Usuars, pkchave With fUniqueIds()
1627:     *     poDataMgr.Update("crSigMdEmp") + Commit / Rollback
1628:     *     "Gravacao Realizada." | "Favor reinicializar o processo."
1629:     *     limpa Emps/Numes/EmpAnt/EmpNew + getEmps.SetFocus
1630:     *
1631:     * O UPDATE de SigMvCab e o INSERT de log em SigMdEmp sao UMA operacao
1632:     * atomica - as duas vao no lote T-SQL unico de SigmdempBO.Inserir, que
1633:     * reproduz o Commit/Rollback do legado (BEGIN/COMMIT por SQLEXEC
1634:     * separados nao protegeria: a conexao pode nascer com @@TRANCOUNT ja em
1635:     * 1 - memoria begin_commit_via_sqlexec_nao_protege).
1636:     *
1637:     * SigMdEmp eh tabela SOMENTE-INSERCAO (uma linha nova por confirmacao),
1638:     * por isso NovoRegistro() antes do FormParaBO: eh ele que liga
1639:     * this_lNovoRegistro, que faz BusinessBase.Salvar() rotear para
1640:     * Inserir(). NovoRegistro() chama LimparDados() - logo vem ANTES do
1641:     * FormParaBO, nunca depois, senao apagaria o que o form acabou de passar.
1642:     *
1643:     * Duas linhas do legado NAO sao transcritas, de proposito:
1644:     *   - "Set Step On" eh sobra de depuracao: abriria o DEPURADOR do VFP na
1645:     *     cara do usuario a cada confirmacao.
1646:     *   - "=fGravarLog(...)" eh o log textual livre do Fortyus, cujo
1647:     *     equivalente no sistema novo eh o RegistrarAuditoria que o

*-- Linhas 1656 a 1699:
1656:     * this_lErroExibido (regra #20), entao o ELSE so fala quando ninguem
1657:     * falou - e ai com a mensagem do legado.
1658:     *--------------------------------------------------------------------------
1659:     PROTECTED PROCEDURE ProcessarAlteracaoExec()
1660:         LOCAL loc_oBO
1661: 
1662:         IF !THIS.ValidarPreAcao()
1663:             RETURN
1664:         ENDIF
1665: 
1666:         *-- existencia do movimento: substitui o "SqlExecute(lcUpdate) < 1"
1667:         *-- do legado, que SQLEXEC nao reproduz (ver LocalizarMovimento)
1668:         IF !THIS.LocalizarMovimento()
1669:             RETURN
1670:         ENDIF
1671: 
1672:         *-- MsgConfirma devolve LOGICAL, nunca 6 (regra #7)
1673:         IF !MsgConfirma("Confirma a altera" + CHR(231) + CHR(227) + "o da Empresa de " + ;
1674:                 "Destino?", "Aten" + CHR(231) + CHR(227) + "o")
1675:             RETURN
1676:         ENDIF
1677: 
1678:         loc_oBO = THIS.this_oBusinessObject
1679: 
1680:         loc_oBO.NovoRegistro()
1681: 
1682:         *-- o retorno de FormParaBO NAO pode ser descartado: FormParaBO que
1683:         *-- falha e deixa o fluxo seguir manda Salvar() gravar o BO pela
1684:         *-- metade - registro PARCIAL, sem erro na tela (regra do Erro147 /
1685:         *-- CorretorAutomatico #187)
1686:         IF !THIS.FormParaBO()
1687:             MsgErro("N" + CHR(227) + "o foi poss" + CHR(237) + "vel preparar os dados " + ;
1688:                 "para grava" + CHR(231) + CHR(227) + "o.", "Erro")
1689:             RETURN
1690:         ENDIF
1691: 
1692:         IF loc_oBO.Salvar()
1693:             MsgInfo("Grava" + CHR(231) + CHR(227) + "o Realizada.", "Aviso")
1694:             THIS.LimparCamposAcao()
1695:             THIS.FocarCampo(THIS.txt_4c_Emps)
1696:         ELSE
1697:             IF !loc_oBO.this_lErroExibido
1698:                 MsgErro("Favor reinicializar o processo.", ;
1699:                     "Falha na Conex" + CHR(227) + "o (Update)")

*-- Linhas 1707 a 1781:
1707:     * Buttons(1) eh .Cancel = .T. (transcrito do dump), entao ESC chega aqui
1708:     * pelo mesmo caminho. Quem libera o Business Object eh o Destroy.
1709:     *--------------------------------------------------------------------------
1710:     PROCEDURE BtnCancelarClick()
1711:         THIS.Release()
1712:     ENDPROC
1713: 
1714:     *--------------------------------------------------------------------------
1715:     * FormParaBO - leva a tela para as propriedades do Business Object. Todas
1716:     * as colunas de SigMdEmp sao NOT NULL (pkchave, empdopnums, usuars,
1717:     * empdsant, empdsatu; so "data" eh NULL) e o INSERT do BO cobre as SEIS
1718:     * (regra #22) - aqui o que importa eh nenhuma delas chegar com sobra do
1719:     * registro anterior.
1720:     *
1721:     * this_cPkChave = "" EXPLICITO: SigmdempBO.Inserir so gera fUniqueIds()
1722:     * quando a property esta VAZIA, e SigmdempBO nao sobrescreve LimparDados,
1723:     * logo NovoRegistro() nao a limpa. Sem este reset, a SEGUNDA confirmacao
1724:     * na mesma tela reusaria a PK da primeira e o SQL Server recusaria o
1725:     * INSERT por violacao de PRIMARY KEY (sigmdemp_pkchave) - o legado nunca
1726:     * sofre disso porque chama fUniqueIds() a cada Append Blank.
1727:     * this_cEmpDopNums = "" pela mesma razao: assim o BO a recalcula das tres
1728:     * partes atuais da tela, em vez de reaproveitar a do movimento anterior.
1729:     *
1730:     * LEFT() com a largura EXATA de cada coluna do schema (Emps char(3),
1731:     * Dopes char(20), EmpDsAnt/EmpDsAtu char(3), Usuars char(10)) - o campo
1732:     * da tela ja tem MaxLength, mas a property tambem alimenta o INSERT.
1733:     *
1734:     * Empresa de Destino ANTERIOR: vale o que esta na TELA (txt_4c_EmpAnt),
1735:     * que eh o que o legado grava (lcEmpAnt = getEmpAnt.Value). Estando
1736:     * vazia - o usuario pode confirmar sem ter clicado no "..." -, entra o
1737:     * valor que LocalizarMovimento acabou de ler do banco, em vez de gravar
1738:     * uma linha de auditoria com o destino anterior em branco. Os dois
1739:     * valores sao o MESMO no fluxo normal (a tela foi preenchida por essa
1740:     * mesma consulta), e trocar a Empresa ou o Numero limpa o campo
1741:     * (InteractiveChange), entao a tela nunca fica com valor velho.
1742:     *--------------------------------------------------------------------------
1743:     FUNCTION FormParaBO()
1744:         LOCAL loc_oBO, loc_cEmpAnt
1745: 
1746:         loc_oBO = THIS.this_oBusinessObject
1747: 
1748:         IF VARTYPE(loc_oBO) != "O"
1749:             RETURN .F.
1750:         ENDIF
1751: 
1752:         *-- PK e chave posicional SEMPRE recalculadas (ver nota acima)
1753:         loc_oBO.this_cPkChave    = ""
1754:         loc_oBO.this_cEmpDopNums = ""
1755: 
1756:         *-- partes da chave posicional de SigMvCab
1757:         loc_oBO.this_cEmps  = LEFT(ALLTRIM(THIS.txt_4c_Emps.Value), 3)
1758:         loc_oBO.this_cDopes = LEFT(ALLTRIM(THIS.txt_4c_Dopes.Value), 20)
1759:         loc_oBO.this_nNumes = THIS.ObterNumeroMovimento()
1760: 
1761:         *-- destino anterior: a tela manda; vazia, o valor lido do banco
1762:         loc_cEmpAnt = ALLTRIM(THIS.txt_4c_EmpAnt.Value)
1763:         IF EMPTY(loc_cEmpAnt)
1764:             loc_cEmpAnt = ALLTRIM(NVL(loc_oBO.this_cEmpDsAnt, ""))
1765:         ENDIF
1766:         loc_oBO.this_cEmpDsAnt = LEFT(loc_cEmpAnt, 3)
1767: 
1768:         *-- destino novo, digitado pelo usuario
1769:         loc_oBO.this_cEmpDsAtu = LEFT(ALLTRIM(THIS.txt_4c_EmpNew.Value), 3)
1770: 
1771:         *-- Usuars char(10): o "Usuar" do legado (gc_4c_UsuarioLogado aqui)
1772:         loc_oBO.this_cUsuars = THIS.ObterUsuarioLogado()
1773: 
1774:         *-- Data: o legado usa _pData = Datetime(); no INSERT do BO a coluna
1775:         *-- recebe GETDATE() (hora do SERVIDOR, regra do RegistrarAuditoria) -
1776:         *-- a property fica em sincronia para quem a leia depois
1777:         loc_oBO.this_dData = DATETIME()
1778: 
1779:         RETURN .T.
1780:     ENDFUNC
1781: 

*-- Linhas 1799 a 1879:
1799:     * eh char(3) NOT NULL e pode estar em BRANCO, e nesse caso o campo da tela
1800:     * tem de ficar branco tambem. Guardar a atribuicao com "IF !EMPTY" nao
1801:     * protegeria nada (trocar Empresa ou Numero ja limpa o campo pelos
1802:     * InteractiveChange transcritos do legado) e ainda deixaria a tela mostrando
1803:     * o destino do movimento ANTERIOR.
1804:     *--------------------------------------------------------------------------
1805:     FUNCTION BOParaForm()
1806:         LOCAL loc_oBO
1807: 
1808:         loc_oBO = THIS.this_oBusinessObject
1809: 
1810:         IF VARTYPE(loc_oBO) != "O"
1811:             RETURN .F.
1812:         ENDIF
1813: 
1814:         THIS.txt_4c_EmpAnt.Value = ALLTRIM(NVL(loc_oBO.this_cEmpDsAnt, ""))
1815:         THIS.txt_4c_EmpAnt.Refresh()
1816: 
1817:         RETURN .T.
1818:     ENDFUNC
1819: 
1820:     *--------------------------------------------------------------------------
1821:     * LimparCamposAcao - as quatro ultimas linhas de btnConfirmar.Click,
1822:     * transcritas:
1823:     *     Thisform.getEmps.Value   = []
1824:     *     Thisform.getNumes.Value  = 0
1825:     *     Thisform.getEmpAnt.Value = []
1826:     *     Thisform.getEmpNew.Value = []
1827:     * txt_4c_Dopes NAO entra: o legado nao a limpa, porque ela guarda o
1828:     * default de SigCdPam.opConsLJs carregado no Init e eh Enabled = .F. -
1829:     * limpa-la travaria a validacao de toda acao seguinte.
1830:     *
1831:     * Os tres "ultimo validado" sao zerados junto: sem isso a guarda de
1832:     * valor-nao-mudou dos lookups acharia que o campo recem-limpo ja foi
1833:     * conferido e o lookup nao rodaria no registro seguinte.
1834:     *--------------------------------------------------------------------------
1835:     PROTECTED PROCEDURE LimparCamposAcao()
1836:         THIS.txt_4c_Emps.Value   = ""
1837:         THIS.txt_4c_Numes.Value  = 0
1838:         THIS.txt_4c_EmpAnt.Value = ""
1839:         THIS.txt_4c_EmpNew.Value = ""
1840: 
1841:         THIS.this_cUltimoEmpsValidado   = ""
1842:         THIS.this_cUltimoDopesValidado  = ""
1843:         THIS.this_cUltimoEmpNewValidado = ""
1844: 
1845:         THIS.Refresh()
1846:     ENDPROC
1847: 
1848:     *--------------------------------------------------------------------------
1849:     * TornarControlesVisiveis - torna cada controle visivel recursivamente
1850:     * FILTRO: nenhum container flutuante neste form (layout flat, sem abas
1851:     * ocultas nem paineis alternados por botao)
1852:     *--------------------------------------------------------------------------
1853:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
1854:         LOCAL loc_nI, loc_oControl
1855: 
1856:         FOR loc_nI = 1 TO par_oContainer.ControlCount
1857:             loc_oControl = par_oContainer.Controls(loc_nI)
1858:             IF VARTYPE(loc_oControl) = "O"
1859:                 IF PEMSTATUS(loc_oControl, "Visible", 5)
1860:                     loc_oControl.Visible = .T.
1861:                 ENDIF
1862:                 IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND loc_oControl.ControlCount > 0
1863:                     THIS.TornarControlesVisiveis(loc_oControl)
1864:                 ENDIF
1865:             ENDIF
1866:         ENDFOR
1867:     ENDPROC
1868: 
1869:     *--------------------------------------------------------------------------
1870:     * Destroy - libera o Business Object ao fechar o form
1871:     *--------------------------------------------------------------------------
1872:     PROCEDURE Destroy()
1873:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1874:             THIS.this_oBusinessObject = .NULL.
1875:         ENDIF
1876:         DODEFAULT()
1877:     ENDPROC
1878: 
1879: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigmdempBO.prg):
*============================================================================
* SigmdempBO.prg - Business Object para Muda Empresa de Destino
*
* Tabela principal : SigMdEmp  (PK: pkchave char(20) - gerada via fUniqueIds())
* Tabela movimento  : SigMvCab (EmpDopNums = chave posicional Emps+Dopes+Numes)
* Tabela parametros : SigCdPam (default de Dopes = opConsLJs)
*
* Form OPERACIONAL (sem grid/lista): altera a Empresa de Destino (EmpDs) de
* um registro de SigMvCab identificado pela chave posicional EmpDopNums, e
* grava um registro de log em SigMdEmp com o valor anterior e o novo valor.
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
*============================================================================

DEFINE CLASS SigmdempBO AS BusinessBase

    *==========================================================================
    * Propriedades da entidade SigMdEmp (campos do banco - registro de log)
    *==========================================================================
    this_cPkChave    = ""    && char(20) NOT NULL - Chave primaria (fUniqueIds())
    this_dData       = {}    && datetime NULL     - Data/hora da alteracao
    this_cEmpDopNums = ""    && char(29) NOT NULL - Chave posicional Emps(3)+Dopes(20)+Str(Numes,6)
    this_cUsuars     = ""    && char(10) NOT NULL - Usuario que executou a alteracao
    this_cEmpDsAnt   = ""    && char(3)  NOT NULL - Empresa de Destino ANTERIOR
    this_cEmpDsAtu   = ""    && char(3)  NOT NULL - Empresa de Destino NOVA (atual)

    *==========================================================================
    * Propriedades de trabalho - identificam o movimento em SigMvCab
    * (nao sao persistidas em SigMdEmp; compoem a chave posicional EmpDopNums)
    *==========================================================================
    this_cEmps  = ""    && char(3)  - Empresa do movimento (SigMvCab.Emps)
    this_cDopes = ""    && char(20) - Operacao do movimento (SigMvCab.Dopes) - default de SigCdPam.opConsLJs
    this_nNumes = 0     && numeric(6,0) - Numero do movimento (SigMvCab.Numes)

    *==========================================================================
    * Init - Inicializa o Business Object configurando tabela e chave primaria
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMdEmp"
            THIS.this_cCampoChave = "pkchave"
            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria - Chave primaria para RegistrarAuditoria (regra do
    * CLAUDE.md "Audit System": cada BO sobrescreve com a propria PK)
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(NVL(THIS.this_cPkChave, ""))
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - Mapeia TODAS as colunas de SigMdEmp (cursor de log)
    * para as propriedades do BO.
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cPkChave    = TratarNulo(pkchave, "")
            THIS.this_dData       = TratarNulo(data, {})
            THIS.this_cEmpDopNums = TratarNulo(empdopnums, "")
            THIS.this_cUsuars     = TratarNulo(usuars, "")
            THIS.this_cEmpDsAnt   = TratarNulo(empdsant, "")
            THIS.this_cEmpDsAtu   = TratarNulo(empdsatu, "")
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * MontarChaveEmpDopNums - Chave POSICIONAL de SigMvCab.EmpDopNums
    * char(29): Emps char(3) + Dopes char(20) + Str(Numes,6). O padding FAZ
    * PARTE da chave - PADR() nas partes, NUNCA ALLTRIM (regra CLAUDE.md #42:
    * ALLTRIM nas partes internas quebra a busca em silencio - zero linhas,
    * sem erro). Transcrito de SIGMDEMP.btnConfirmar.Click / btnCarregar.Click:
    *   lcEdn = Padr(Emps,3) + Padr(Dopes,20) + Str(Numes,6)
    *==========================================================================
    PROTECTED FUNCTION MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        RETURN PADR(ALLTRIM(NVL(par_cEmps, "")), 3) + ;
               PADR(ALLTRIM(NVL(par_cDopes, "")), 20) + ;
               STR(NVL(par_nNumes, 0), 6)
    ENDFUNC

    *==========================================================================
    * CarregarMovimento - Localiza o movimento (SigMvCab) pela chave
    * posicional Emps+Dopes+Numes e devolve a Empresa de Destino ATUAL
    * (EmpDs), para o Form exibir em getEmpAnt. Transcrito de
    * SIGMDEMP.btnCarregar.Click:
    *   lcEdn = Padr(Emps,3)+Padr(Dopes,20)+Str(Numes,6)
    *   CursorQuery('SigMvCab','LocalMvCab','EmpDopNums',lcEdn,'EmpDs')
    *   If Not Used(LocalMvCab) Or Reccount(LocalMvCab) < 1 -> nao localizado
    * As validacoes de campo vazio e o SetFocus do legado continuam no Form
    * (UI) - aqui so a consulta e a chave calculada.
    *==========================================================================
    PROCEDURE CarregarMovimento(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.
        THIS.this_cMensagemErro = ""

        TRY
            THIS.this_cEmps       = LEFT(ALLTRIM(NVL(par_cEmps, "")), 3)
            THIS.this_cDopes      = LEFT(ALLTRIM(NVL(par_cDopes, "")), 20)
            THIS.this_nNumes      = NVL(par_nNumes, 0)
            THIS.this_cEmpDopNums = THIS.MontarChaveEmpDopNums(THIS.this_cEmps, THIS.this_cDopes, THIS.this_nNumes)

            loc_cSQL = "SELECT empds FROM SigMvCab WHERE empdopnums = " + ;
                       EscaparSQL(THIS.this_cEmpDopNums)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Movimento")

            IF loc_nResultado >= 0 AND RECCOUNT("cursor_4c_Movimento") > 0
                THIS.this_cEmpDsAnt = TratarNulo(cursor_4c_Movimento.empds, "")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "A Opera" + CHR(231) + CHR(227) + "o Informada N" + ;
                    CHR(227) + "o foi localizada!!!"
            ENDIF

            IF USED("cursor_4c_Movimento")
                USE IN cursor_4c_Movimento
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            IF USED("cursor_4c_Movimento")
                USE IN cursor_4c_Movimento
            ENDIF
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * Inserir - Transcricao INTEGRAL de SIGMDEMP.btnConfirmar.Click: atualiza
    * a Empresa de Destino do movimento (SigMvCab.EmpDs) E grava a linha de
    * log (SigMdEmp), como UMA UNICA operacao atomica.
    *
    * As DUAS gravacoes vao num LOTE UNICO de T-SQL (SET NOCOUNT ON + TRY/
    * CATCH + THROW), em vez de BEGIN TRANSACTION/COMMIT por SQLEXEC
    * separados: a conexao pode nascer com Transactions manual e
    * @@TRANCOUNT ja em 1, e nesse caso um "BEGIN TRANSACTION" enviado por
    * SQLEXEC apenas ANINHA - o COMMIT correspondente devolveria ao nivel
    * anterior sem efetivar nada, e um ROLLBACK sem nome desfaria a
    * transacao do RESTO da aplicacao na mesma conexao (mesmo padrao de
    * SigIdVfnBO.GravarConferencia).
    *
    * SigMdEmp eh tabela de log SOMENTE-INSERCAO (cada confirmacao gera uma
    * linha NOVA, nunca edita uma existente) - por isso o Form sempre chama
    * NovoRegistro() antes de Salvar(), que roteia para Inserir()
    * (BusinessBase.Salvar() -> this_lNovoRegistro). Atualizar() NAO eh
    * sobrescrito: o comportamento padrao herdado de BusinessBase ja eh o
    * correto, porque esta tela nunca edita uma linha de SigMdEmp existente.
    *==========================================================================
    PROCEDURE Inserir()
        LOCAL loc_cBatch, loc_cEmpDsAtu, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(ALLTRIM(NVL(THIS.this_cEmpDopNums, "")))
                THIS.this_cEmpDopNums = THIS.MontarChaveEmpDopNums(THIS.this_cEmps, THIS.this_cDopes, THIS.this_nNumes)
            ENDIF

            IF EMPTY(ALLTRIM(NVL(THIS.this_cPkChave, "")))
                THIS.this_cPkChave = LEFT(fUniqueIds(), 20)
            ENDIF

            IF EMPTY(ALLTRIM(NVL(THIS.this_cUsuars, "")))
                THIS.this_cUsuars = LEFT(ALLTRIM(IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "SISTEMA")), 10)
            ENDIF

            loc_cEmpDsAtu = LEFT(ALLTRIM(NVL(THIS.this_cEmpDsAtu, "")), 3)

            TEXT TO loc_cBatch TEXTMERGE NOSHOW
SET NOCOUNT ON;
DECLARE @nivel4c int = @@TRANCOUNT;
IF @nivel4c = 0 BEGIN TRANSACTION
ELSE SAVE TRANSACTION Mdemp4c;
BEGIN TRY
    UPDATE SigMvCab SET empds = <<EscaparSQL(loc_cEmpDsAtu)>> WHERE empdopnums = <<EscaparSQL(THIS.this_cEmpDopNums)>>;
    INSERT INTO SigMdEmp (pkchave, data, empdopnums, usuars, empdsant, empdsatu)
        VALUES (<<EscaparSQL(THIS.this_cPkChave)>>, GETDATE(), <<EscaparSQL(THIS.this_cEmpDopNums)>>, <<EscaparSQL(THIS.this_cUsuars)>>, <<EscaparSQL(LEFT(ALLTRIM(NVL(THIS.this_cEmpDsAnt, "")), 3))>>, <<EscaparSQL(loc_cEmpDsAtu)>>);
    IF @nivel4c = 0 COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @nivel4c = 0
    BEGIN
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    END
    ELSE
    BEGIN
        IF XACT_STATE() = 1 ROLLBACK TRANSACTION Mdemp4c;
    END;
    THROW;
END CATCH
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cBatch)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao gravar a altera" + CHR(231) + CHR(227) + "o de empresa de destino:" + ;
                    CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro ao gravar a altera" + CHR(231) + CHR(227) + "o de empresa de destino:" + ;
                CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

