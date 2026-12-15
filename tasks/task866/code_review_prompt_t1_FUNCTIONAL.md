# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (2)
- [METODO-INEXISTENTE] Metodo 'THIS.CarregarDadosIniciais()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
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

### FORM (C:\4c\projeto\app\forms\operacionais\Formsigmdsen.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1975 linhas total):

*-- Linhas 27 a 229:
27: * ThisForm.visible=.f. / ThisForm.release" - o dialogo so faz sentido se o
28: * CHAMADOR espera o fechamento antes de continuar (no tipo '2', o proximo
29: * passo eh abrir o menu principal). Regra CLAUDE.md #29: quem instancia este
30: * form faz CREATEOBJECT dentro de TRY e Show() FORA do TRY.
31: *
32: * Layout: form PLANO, sem PageFrame e sem Container algum - os 14 objetos do
33: * dump (Dataenvironment, o form, Say1-4, USUARIO/SENHA/NSENHA1/NSENHA2,
34: * SAIDA, Line1, lbltitT, lblTitF, ImgFigJpg) tem todos "Parent: SIGMDSEN"
35: * direto; "BaseClass: pageframe" e "BaseClass: container" ocorrem ZERO vezes.
36: * Diferente de FormSigOpCts (que tem cntSombra real) - aqui nao ha faixa de
37: * cabecalho nenhuma: lbltitT/lblTitF existem no dump mas com Visible = .F.
38: * (linhas 349/369), ou seja o legado as cria e as esconde. Inventar aqui um
39: * cnt_4c_Cabecalho ou um PageFrame violaria o PILAR 1 e a regra "NUNCA
40: * inventar" (docs\migration_guide.md) - mesmo caso ja resolvido para
41: * SIGMVMVT->FormSIGMVMVT (memoria "gate_fase3_exige_container_inexistente").
42: *
43: * Fase 3/8 - Estrutura base: propriedades visuais, Init() com os mesmos
44: * parametros do legado (guardando this_nDataSession ANTES do DODEFAULT(), que
45: * eh quando a troca de sessao precisa ja ter acontecido), InicializarForm()
46: * criando o sigmdsenBO (Fases 1-2) e Destroy(). Nenhum controle eh criado
47: * ainda - Say1-4/USUARIO/SENHA/NSENHA1/NSENHA2 ficam para as Fases 5-6, e o
48: * CommandGroup SAIDA (unico "botao de acao" real deste form - nao ha grid nem
49: * verbo CRUD no dump) fica para a Fase 7, no mesmo padrao do form-pai de
50: * FormSigOpCts (BO primeiro, superficie visual so nas fases seguintes).
51: *
52: * Fase 4/8 - Grid e botoes CRUD da Page1: este form NAO TEM grade nem verbo
53: * CRUD - perfil CAPTURA (dialogo modal que so COLETA usuario/senha/nova senha
54: * e grava direto), mesmo perfil de FormSigOpCts (task717), FormSigOpChp
55: * (task699) e Formsigopsen (task799). Medido no dump de
56: * tasks\task866\sigmdsen_form_codigo_fonte.txt:
57: *
58: *   superficie de LISTA ... BaseClass grid 0 | pageframe 0 | listbox 0;
59: *                           pColuna 0 | RecordSource 0 | "Grade" 0 | "grd" 0;
60: *                           .AddCursor('SigCdUsu','usuarios','crSigCdUsu',
61: *                           .f.,.f.,m.lcMcrSql1) - 5o argumento = .f., nao
62: *                           liga grade nenhuma (so registra o cursor de
63: *                           usuarios no data manager); CursorQuery('SigCdPac',
64: *                           ...) idem; ControlSource = "" no USUARIO (override
65: *                           VAZIO) e ControlSource = "OPSENHA" no CommandGroup
66: *                           SAIDA (Value do GRUPO, controle de valor escalar -
67: *                           nao eh lista)
68: *   superficie de CAMPO ... 4 BaseClass textbox (USUARIO/SENHA/NSENHA1/
69: *                           NSENHA2), nenhum ReadOnly - campos de ENTRADA,
70: *                           por isso CAPTURA e nao EXIBICAO
71: *
72: * Inventar aqui um Grid, um cnt_4c_Botoes com 6 botoes CRUD e um metodo que
73: * alterne as duas paginas numa tela de 421x246 SEM PageFrame violaria o PILAR 1 e a
74: * regra "NUNCA inventar" (docs\migration_guide.md), e escrever esses metodos
75: * vazios so para casar com o padrao da fase seria o "stub disfarcado" que a
76: * regra de completude proibe.
77: *
78: * O que esta fase ENTREGA, entao, eh a superficie estrutural que o legado de
79: * fato tem e que nao pertence a nenhuma outra fase - os 4 objetos filhos
80: * DIRETOS da Form que nao sao campo (Fases 5-6) nem botao de acao (Fase 7):
81: *
82: *   ImgFigJpg -> img_4c_ImgFigJpg   logo 191x72 em (103, 9)
83: *   Line1     -> lin_4c_Line1       separador 245x0 em (0, 165), BorderWidth 2
84: *   lbltitT   -> lbl_4c_LbltitT     "4Control" 18pt, Visible = .F. (sombra)
85: *   lblTitF   -> lbl_4c_LblTitF     "4Control" 18pt, Visible = .F. (frente)
86: *
87: * Os dois lbl*Tit* nascem Visible = .F. no PROPRIO legado (dump linhas 349 e
88: * 369): o SCX os cria e os esconde. Reproduzir o Visible = .F. eh fidelidade
89: * ao PILAR 1 - NAO eh controle "esquecido". Por isso este form NAO tem (e nao
90: * deve ganhar) um TornarControlesVisiveis que force Visible = .T. em tudo:
91: * ele APAGARIA esses dois Visible = .F. (memoria
92: * "autosize_noop_em_checkbox_e_visible_apagado"). O form eh PLANO (zero
93: * Container, zero PageFrame), entao cada AddObject ja define o proprio
94: * .Visible explicitamente - nao ha recursao a fazer.
95: *
96: * Propriedades NAO transcritas, de proposito:
97: *   ZOrderSet = 27/28 nos dois labels - nao existe em runtime em classe
98: *     nenhuma (regra CLAUDE.md #33); eh bookkeeping do Form Designer gravado
99: *     no SCX. O equivalente em runtime eh o METODO ZOrder(), que o legado nao
100: *     chama. Atribui-la faria a tela NAO ABRIR.
101: *   AutoSize = .T. nos dois labels - eh NO-OP em Label criado por AddObject
102: *     (regra #23, medido no VFP9: a Width fica nos 100 do default) e, com
103: *     WordWrap, DESCARTA a .Height. Transcreve-se .AutoSize = .F. com a Width
104: *     (99) e a Height (31) do SCX, que JA SAO o auto-size calculado pelo Form
105: *     Designer - fixa-las eh reproducao fiel, nao desvio.
106: *
107: * Fase 5/8 - Campos principais (primeira metade): o par de IDENTIFICACAO, que
108: * eh o que o legado numera como TabIndex 1 a 4 e o que a tela pede ANTES de
109: * liberar a senha nova:
110: *
111: *   Say1    -> lbl_4c_Label1   "Usuario :"   (47, 103)
112: *   USUARIO -> txt_4c_USUARIO                (122, 101) 123x25, MaxLength 10
113: *   Say2    -> lbl_4c_Label2   "Senha :"     (58, 134)
114: *   SENHA   -> txt_4c_SENHA                  (122, 131) 123x25, PasswordChar *
115: *
116: * Vem junto o comportamento DESTES dois campos, que sem ele o campo fica inerte:
117: * USUARIO.Valid -> UsuarioLostFocus (Requery do usuario; nao achando, avisa
118: * "Usuario Invalido") e SENHA.Valid -> SenhaLostFocus (confere a senha atual
119: * pelo BO; nao conferindo, avisa "Senha incorreta", limpa o campo com SPACE(10)
120: * e fecha o bloco da senha nova). Os dois vao por BINDEVENT em "LostFocus" -
121: * nunca "KeyPress", que faria o aviso subir a cada tecla (regra CLAUDE.md #47) -
122: * e cada um tem wrapper com guarda de reentrancia, porque o aviso eh modal.
123: *
124: * O trio que o legado liga/desliga junto ("nsenha1.enabled / nsenha2.enabled /
125: * saida.ok.enabled") fica num FUNIL unico, AplicarEstadoSenhaConferida (regra
126: * CLAUDE.md #40), tocando cada alvo sob guarda de existencia: NSENHA1/NSENHA2
127: * nascem na Fase 6 e o CommandGroup de saida na Fase 7.
128: *
129: * Tambem entra aqui o resto do Init legado que so agora tem onde pousar:
130: * ".Usuario.Value = m.pcUsuario", o Requery de crSigCdUsu e o CursorQuery de
131: * SigCdPac (politica de senha) - em CarregarDadosIniciais, que reproduz inclusive
132: * o Return(.f.) do legado quando nao ha conexao.
133: *
134: * O .Picture do logo vem do legado (..\framework\imagens\4control_logo2.png),
135: * resolvido por gc_4c_CaminhoFramework (regra #170: NUNCA reconstruir de
136: * gc_4c_CaminhoBase + "Framework\..."). Arquivo conferido em disco -
137: * C:\4c\Framework\imagens\4Control_logo2.png existe (regra #25: .Picture
138: * apontando para arquivo inexistente falha em SILENCIO, sem erro e sem log).
139: *
140: * Fase 6/8 - Campos restantes e lookups: fecha a superficie visual da tela com
141: * os TabIndex 5 a 9, que sao os ultimos objetos do dump.
142: *
143: *   Say3    -> lbl_4c_Label3   "Nova Senha :" (13, 178)
144: *   NSENHA1 -> txt_4c_NSENHA1                 (122, 175) 123x25, Enabled = .F.
145: *   Say4    -> lbl_4c_Label4   "Redigite :"   (42, 209)
146: *   NSENHA2 -> txt_4c_NSENHA2                 (122, 206) 123x25, Enabled = .F.
147: *   SAIDA   -> cmg_4c_Saida    CommandGroup   (255, 95) 160x85, 2 botoes
148: *                Buttons(1) = OK      -> Confirmar (75x75 em 5, 5)
149: *                Buttons(2) = CANCELA -> Cancelar  (75x75 em 80, 5), Cancel = .T.
150: *
151: * Com isso os 15 objetos do dump estao TODOS criados (os dois primeiros
152: * registros sao o Dataenvironment e a propria Form).
153: *
154: * LOOKUPS: NAO EXISTE NENHUM, e isso foi MEDIDO no dump, nao presumido.
155: * Varredura de tasks\task866\sigmdsen_form_codigo_fonte.txt em 2026-12-14 -
156: * zero ocorrencia (case-insensitive) de TODOS os padroes de lookup do legado
157: * Fortyus:
158: *
159: *   fwbusca ............ 0   (cobre fwBuscaExt / fwBuscaSel / fwBuscaInt)
160: *   mAddColuna ......... 0   (API de colunas do picker legado)
161: *   sigacess ........... 0
162: *   AcessoEmpresa ...... 0
163: *   AcessoContas ....... 0
164: *   FormBuscaAuxiliar .. 0
165: *
166: * Os quatro campos sao de CAPTURA: o usuario DIGITA a senha, nao escolhe codigo
167: * em tabela auxiliar nenhuma. Criar um AbrirLookup*/AbrirBusca* aqui exigiria
168: * INVENTAR tabela de lookup que o legado nunca consulta - viola o PILAR 1 e a
169: * regra "NUNCA inventar tabelas de lookup que nao existem no original"
170: * (docs\migration_guide.md) - ou escrever metodo vazio, que eh o "stub
171: * disfarcado" proibido pela regra de completude. Mesma dispensa ja aplicada nas
172: * Fases 4 e 5 deste form (perfil CAPTURA).
173: *
174: * O que ocupa o lugar do lookup nesta tela eh a VALIDACAO que o legado poe nos
175: * campos, e ela entra completa:
176: *   ValidarEntradaNovaSenha() ... NSENHA1.When e NSENHA2.When (as duas PROCEDURE
177: *     When do dump sao identicas): reconferem a senha ATUAL no instante em que o
178: *     foco tenta ENTRAR na caixa e devolvem .F. para barrar. Eh uma SEGUNDA
179: *     tranca, independente do Enabled.
180: *
181: * Esse evento vive numa SUBCLASSE de TextBox (TextBoxNovaSenhaSigmdsen_4c, no
182: * fim deste arquivo) e nao num BINDEVENT: o VFP9 descarta o retorno do delegate
183: * de BINDEVENT, e aqui o RETORNO eh o mecanismo - o .F. viraria no-op silencioso
184: * e as caixas aceitariam digitacao sem a senha atual provada (regra CLAUDE.md
185: * #46). Eh o oposto dos dois Valid da Fase 5, cujo retorno o legado nao usa e
186: * que por isso puderam ir por BINDEVENT.
187: *
188: * Fase 7/8 - Eventos principais: os DOIS Click dos botoes de acao, que sao os
189: * unicos eventos de botao do dump, ligados por BINDEVENT em Buttons(N):
190: *
191: *   SAIDA.OK.Click      -> BtnConfirmarClick  (grava a senha nova e fecha)
192: *   SAIDA.CANCELA.Click -> BtnCancelarClick   (descarta a edicao e fecha)
193: *
194: * NAO existem os quatro handlers Btn<verbo>Click da barra CRUD - incluir,
195: * alterar, visualizar e excluir (nomes escritos em prosa de proposito: ver a
196: * ATENCAO no bloco da Fase 8, no fim deste cabecalho) -, e isso foi MEDIDO, nao
197: * presumido: os quatro sao convencao de
198: * form CRUD (barra Incluir/Alterar/Visualizar/Excluir da Page1 de Lista do
199: * frmcadastro), e o dump de tasks\task866\sigmdsen_form_codigo_fonte.txt nao
200: * tem NENHUMA das duas evidencias estruturais dessa barra - "frmcadastro" 0
201: * ocorrencias (a classe base deste form eh "form" puro) e "Grupo_Op" 0
202: * ocorrencias. O unico CommandGroup do SCX chama-se SAIDA, tem ButtonCount = 2
203: * e seus botoes sao OK e CANCELA: zero verbo CRUD. Criar os quatro aqui
204: * obrigaria a INVENTAR botoes que o legado nao tem (viola o PILAR 1 e a regra
205: * "NUNCA inventar" de docs\migration_guide.md) ou a escrever quatro metodos
206: * vazios, que eh o "stub disfarcado" que a regra de completude proibe. Mesma
207: * dispensa ja aplicada nas Fases 4, 5 e 6 deste form (perfil CAPTURA).
208: *
209: * O que a fase entrega, entao, sao os eventos que o legado REALMENTE tem - um
210: * handler para cada um dos dois botoes - mais o que cada Click precisa para
211: * existir de verdade: FormParaBO (entrega os quatro campos ao BO),
212: * TratarRecusaGravacao (o bloco de limpeza + foco que o OK.Click legado repete
213: * duas vezes) e FecharDialogo (o fecho que os tres Click de SAIDA repetem).
214: *
215: * Fica de fora, de proposito, o TERCEIRO Click do dump - SAIDA.Click, o do
216: * GRUPO: em VFP9 ele so dispara quando o botao acionado nao tem codigo proprio,
217: * e aqui os dois tem, entao no legado ele ja eh inalcancavel (ver
218: * ConfigurarEventosBotoesAcao).
219: *
220: * O CommandGroup de saida entra na FASE 6, e nao nesta, por um motivo de
221: * usabilidade que o dump torna objetivo: TitleBar = 0 + ControlBox = .F. querem
222: * dizer que a tela nao tem barra de titulo nem botao de fechar - estes dois
223: * botoes sao a UNICA saida do dialogo modal. Os Click deles (OK.Click grava a
224: * senha nova; CANCELA.Click faz RollBack e fecha, e no tipo '2' ainda executa
225: * "Do pEncerrar") sao EVENTOS e pertencem a Fase 7.
226: *
227: * Fase 8/8 - Eventos auxiliares e consolidacao final. Fecha a tela com os dois
228: * metodos que faltavam, ambos com conteudo REAL do legado e ambos virando FONTE
229: * UNICA de algo que ja estava escrito em duplicata:

*-- Linhas 298 a 341:
298: * Com isto o arquivo esta COMPLETO: os 15 objetos do SCX criados, os 7 metodos
299: * do dump (Init, USUARIO.Valid, SENHA.Valid, NSENHA1.When, NSENHA2.When,
300: * OK.Click, CANCELA.Click) transcritos, e os tres hooks de transferencia /
301: * limpeza do FormBase implementados com conteudo real. O unico PROCEDURE do dump
302: * deliberadamente nao ligado eh SAIDA.Click (o do GRUPO), inalcancavel no proprio
303: * legado porque os dois botoes tem Click proprio - ver
304: * ConfigurarEventosBotoesAcao.
305: *
306: 
307: DEFINE CLASS Formsigmdsen AS FormBase
308: 
309:     *-- Propriedades visuais (PILAR 1: transcritas do dump de SIGMDSEN.SCX)
310:     Width       = 421
311:     Height      = 246
312:     DataSession = 2
313:     AutoCenter  = .T.
314:     Caption     = "Mudar Senha"
315:     BorderStyle = 2
316:     WindowType  = 1
317:     ShowWindow  = 1
318:     ControlBox  = .F.
319:     MaxButton   = .F.
320:     MinButton   = .F.
321:     TitleBar    = 0
322:     BackColor   = RGB(255, 255, 255)
323: 
324:     *-- Parametros recebidos na abertura (Init legado: lcTipo1, llAbreCi,
325:     *-- pnDatSes), guardados tambem no form porque Fase 7 precisa comparar
326:     *-- this_cTipo1 == '2' para decidir entre "Do SigMenFin.Prg" e
327:     *-- "Do pEncerrar" - decisao de NAVEGACAO, que pertence ao form.
328:     this_cTipo1       = "1"    && lcTipo1 do legado (default '1')
329:     this_lAbreCi      = .F.    && llAbreCi do legado (recebido, nao usado)
330:     this_nDataSession = 0      && pnDatSes do legado
331: 
332:     *-- Estado do trio que o legado liga/desliga junto ("nsenha1.enabled /
333:     *-- nsenha2.enabled / saida.ok.enabled"): .T. so depois que a senha ATUAL
334:     *-- confere. Guardado aqui porque os alvos nascem em fases posteriores -
335:     *-- quem os criar le esta propriedade para o Enabled de nascimento
336:     *-- (ver AplicarEstadoSenhaConferida).
337:     this_lLiberaNovaSenha = .F.
338: 
339:     *-- Guarda de reentrancia dos handlers de validacao: o aviso eh MODAL,
340:     *-- tira o foco do campo e redispararia o proprio LostFocus (regra #47).
341:     this_lEmValidacaoCampo = .F.

*-- Linhas 358 a 487:
358:     * argumento nenhum (default '1' para lcTipo1), e o harness de teste
359:     * instancia sem passar parametro.
360:     *--------------------------------------------------------------------------
361:     PROCEDURE Init(par_cTipo1, par_lAbreCi, par_nDataSession)
362:         LOCAL loc_lSucesso
363: 
364:         *-- Legado: "If (Type([pnDatSes])=[N]) Set DataSession to pnDatSes".
365:         *-- Sem guarda extra de valor (> 0 etc.): o legado confia so no tipo,
366:         *-- e reproduzir qualquer guarda a mais mudaria o contrato do
367:         *-- parametro.
368:         IF VARTYPE(par_nDataSession) = "N"
369:             SET DATASESSION TO (par_nDataSession)
370:         ENDIF
371: 
372:         THIS.this_cTipo1 = IIF(VARTYPE(par_cTipo1) = "C" AND ;
373:             !EMPTY(ALLTRIM(NVL(par_cTipo1, ""))), ALLTRIM(par_cTipo1), "1")
374:         THIS.this_lAbreCi = IIF(VARTYPE(par_lAbreCi) = "L", par_lAbreCi, .F.)
375:         THIS.this_nDataSession = IIF(VARTYPE(par_nDataSession) = "N", ;
376:             par_nDataSession, 0)
377: 
378:         loc_lSucesso = DODEFAULT()
379: 
380:         RETURN loc_lSucesso
381:     ENDPROC
382: 
383:     *--------------------------------------------------------------------------
384:     * InicializarForm - Cria o Business Object com os mesmos tres parametros
385:     * recebidos no Init, exatamente como o legado cria .poDatamgr1 e faz
386:     * AddCursor/CursorQuery dentro do proprio Init.
387:     *
388:     * Nenhum AddObject acontece ainda (Fases 5-7): este form nao tem
389:     * PageFrame nem Container no legado (ver cabecalho), entao nao ha
390:     * "estrutura de pagina" a montar - a propria classe, com o BO instanciado,
391:     * JA eh a estrutura base desta fase.
392:     *--------------------------------------------------------------------------
393:     PROTECTED PROCEDURE InicializarForm()
394:         LOCAL loc_lSucesso, loc_oErro
395:         loc_lSucesso = .F.
396: 
397:         TRY
398:             THIS.this_oBusinessObject = CREATEOBJECT("sigmdsenBO", ;
399:                 THIS.this_cTipo1, THIS.this_lAbreCi, THIS.this_nDataSession)
400: 
401:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
402:                 THIS.ConfigurarEstruturaBase()
403:                 THIS.ConfigurarCamposPrincipais()
404:                 THIS.ConfigurarCamposRestantes()
405:                 THIS.ConfigurarBotoesAcao()
406:                 THIS.ConfigurarEventosCamposPrincipais()
407:                 THIS.ConfigurarEventosBotoesAcao()
408: 
409:                 *-- O legado ABORTA a abertura quando nao ha conexao
410:                 *-- ("Impossivel Efetuar Conexao com Servidor de Banco de
411:                 *-- Dados." + Return(.f.)) - por isso o retorno da carga eh o
412:                 *-- resultado do proprio InicializarForm.
413:                 loc_lSucesso = THIS.CarregarDadosIniciais()
414:             ELSE
415:                 MsgErro("Erro ao criar Business Object de Mudar Senha." + CHR(13) + ;
416:                     "VARTYPE retornou: " + VARTYPE(THIS.this_oBusinessObject), "Erro")
417:             ENDIF
418:         CATCH TO loc_oErro
419:             MsgErro(loc_oErro.Message + CHR(13) + ;
420:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
421:                 "Procedure: " + loc_oErro.Procedure, "Erro ao inicializar Formsigmdsen")
422:             loc_lSucesso = .F.
423:         ENDTRY
424: 
425:         RETURN loc_lSucesso
426:     ENDPROC
427: 
428:     *--------------------------------------------------------------------------
429:     * ConfigurarEstruturaBase - Cria os 4 objetos filhos DIRETOS da Form que o
430:     * legado tem e que nao sao campo (Fases 5-6) nem botao de acao (Fase 7):
431:     * o logo, o separador e os dois labels "4Control" que o SCX cria JA
432:     * ESCONDIDOS.
433:     *
434:     * Form PLANO: todos os Parent sao "SIGMDSEN" direto (zero Container, zero
435:     * PageFrame no dump), entao os Left/Top abaixo sao os do SCX SEM nenhuma
436:     * compensacao - nao ha PageFrame.Top = -29 a descontar aqui.
437:     *
438:     * Ordem de criacao segue a do dump (Line1, lbltitT, lblTitF, ImgFigJpg).
439:     * Nenhum dos quatro se sobrepoe aos campos das Fases 5-6 (USUARIO Top=101,
440:     * SENHA Top=131, NSENHA1 Top=175, NSENHA2 Top=206, todos em Left=122): o
441:     * logo ocupa (103..294, 9..81) e o separador eh uma linha de altura ZERO em
442:     * Top=165, exatamente entre SENHA (termina em 156) e NSENHA1 (comeca em
443:     * 175). Por isso nao ha label transparente bloqueando clique em campo
444:     * (regra #23) nem controle fora da area do pai (regra #30): medido,
445:     * Left + Width <= 421 e Top + Height <= 246 nos quatro.
446:     *--------------------------------------------------------------------------
447:     PROTECTED PROCEDURE ConfigurarEstruturaBase()
448:         LOCAL loc_cPicLogo
449: 
450:         *-- Line1 (dump: BorderWidth=2, Height=0, Left=0, Top=165, Width=245).
451:         *-- Line NAO tem BackStyle nem BackColor (medido via AMEMBERS em
452:         *-- automation\propriedades_baseclasses.txt) - transcrever so o que a
453:         *-- classe tem, senao a tela NAO ABRE (regra #33).
454:         THIS.AddObject("lin_4c_Line1", "Line")
455:         WITH THIS.lin_4c_Line1
456:             .Left        = 0
457:             .Top         = 165
458:             .Width       = 245
459:             .Height      = 0
460:             .BorderWidth = 2
461:             .Visible     = .T.
462:         ENDWITH
463: 
464:         *-- lbltitT / lblTitF: o par sombra+frente do titulo "4Control" que o
465:         *-- legado desenha em 18pt bold italic sobre o fundo branco da Form.
466:         *-- Visible = .F. nos DOIS (dump linhas 349 e 369) - o SCX os cria e os
467:         *-- esconde; manter escondido eh o comportamento FIEL.
468:         *-- AutoSize = .F. com Width/Height do dump: ver cabecalho (regra #23).
469:         THIS.AddObject("lbl_4c_LbltitT", "Label")
470:         WITH THIS.lbl_4c_LbltitT
471:             .Caption    = "4Control"
472:             .Left       = 291
473:             .Top        = 199
474:             .Width      = 99
475:             .Height     = 31
476:             .AutoSize   = .F.
477:             .BackStyle  = 0
478:             .FontSize   = 18
479:             .FontBold   = .T.
480:             .FontItalic = .T.
481:             .ForeColor  = RGB(128, 128, 128)
482:             .Visible    = .F.
483:         ENDWITH
484: 
485:         THIS.AddObject("lbl_4c_LblTitF", "Label")
486:         WITH THIS.lbl_4c_LblTitF
487:             .Caption    = "4Control"

*-- Linhas 524 a 567:
524:         IF FILE(loc_cPicLogo)
525:             THIS.img_4c_ImgFigJpg.Picture = loc_cPicLogo
526:         ELSE
527:             MsgAviso("Logotipo n" + CHR(227) + "o encontrado:" + CHR(13) + ;
528:                 FULLPATH(loc_cPicLogo), "Aten" + CHR(231) + CHR(227) + "o")
529:         ENDIF
530:     ENDPROC
531: 
532:     *--------------------------------------------------------------------------
533:     * ConfigurarCamposPrincipais - Primeira metade dos campos do legado: o par
534:     * de IDENTIFICACAO (quem esta trocando a senha e qual a senha ATUAL), que no
535:     * dump sao os TabIndex 1 a 4:
536:     *
537:     *   Say1    -> lbl_4c_Label1   "Usuario :"  (47, 103)
538:     *   USUARIO -> txt_4c_USUARIO               (122, 101) 123x25
539:     *   Say2    -> lbl_4c_Label2   "Senha :"    (58, 134)
540:     *   SENHA   -> txt_4c_SENHA                 (122, 131) 123x25
541:     *
542:     * Os nomes vem de tasks\task866\mapeamento.json. A segunda metade (Say3/
543:     * NSENHA1 e Say4/NSENHA2, TabIndex 5 a 8) esta em ConfigurarCamposRestantes e
544:     * o CommandGroup SAIDA (TabIndex 9) em ConfigurarBotoesAcao.
545:     *
546:     * Form PLANO (todos os Parent sao "SIGMDSEN" direto): os Left/Top sao os do
547:     * SCX SEM compensacao - nao ha PageFrame.Top = -29 a descontar (ver
548:     * cabecalho). Medido: Left + Width <= 421 e Top + Height <= 246 nos quatro, e
549:     * nenhum invade a faixa do logo (9..81) nem a linha Line1 (Top = 165).
550:     *
551:     * ORDEM DE CRIACAO = ORDEM DO TabIndex do dump (Say1, USUARIO, Say2, SENHA),
552:     * porque com AddObject a ordem de tabulacao eh a ordem de criacao - o
553:     * TabIndex do SCX nao se transcreve como propriedade, se REPRODUZ pela
554:     * ordem. Cada label vem ANTES do seu campo tambem pelo motivo da regra
555:     * CLAUDE.md #23: a caixa do label eh transparente (BackStyle = 0) e, criada
556:     * depois, bloquearia o clique no campo.
557:     *
558:     * lbl_4c_Label1 / lbl_4c_Label2 (classe "say" do framework.vcx):
559:     *   - O dump NAO declara Width/Height/AutoSize nestes dois: eles herdam
560:     *     AutoSize = .T. da classe. Regra CLAUDE.md #23 - AutoSize eh NO-OP em
561:     *     Label criado por AddObject (a Width ficaria nos 100 do default, e o
562:     *     texto passaria POR CIMA do campo em Left = 122). Por isso vai
563:     *     .AutoSize = .F. com Width EXPLICITA que termina exatamente em 122, que
564:     *     eh o que o Form Designer calculou ao escolher os Left 47 e 58: os dois
565:     *     textos ("Usuario :" e "Senha :") tem comprimentos diferentes e por isso
566:     *     Left diferentes, para TERMINAREM juntos poucos pixels antes do campo.
567:     *     Width = 122 - Left em cada um (75 e 64). Faixa 47..122 e 58..122

*-- Linhas 598 a 641:
598:     *     legado nunca os desabilita (so NSENHA1/NSENHA2, e la o proprio SCX os
599:     *     declara - Fase 6).
600:     *--------------------------------------------------------------------------
601:     PROTECTED PROCEDURE ConfigurarCamposPrincipais()
602:         LOCAL loc_oErro
603: 
604:         TRY
605:             *-- Say1 (TabIndex 1)
606:             THIS.AddObject("lbl_4c_Label1", "Label")
607:             WITH THIS.lbl_4c_Label1
608:                 .Caption   = "Usu" + CHR(225) + "rio :"
609:                 .Left      = 47
610:                 .Top       = 103
611:                 .Width     = 75
612:                 .Height    = 23
613:                 .AutoSize  = .F.
614:                 .Alignment = 0
615:                 .BackStyle = 0
616:                 .FontName  = "Comic Sans MS"
617:                 .FontSize  = 12
618:                 .FontBold  = .T.
619:                 .ForeColor = RGB(90, 90, 90)
620:                 .Visible   = .T.
621:             ENDWITH
622: 
623:             *-- USUARIO (TabIndex 2)
624:             THIS.AddObject("txt_4c_USUARIO", "TextBox")
625:             WITH THIS.txt_4c_USUARIO
626:                 .Value         = ""
627:                 .Left          = 122
628:                 .Top           = 101
629:                 .Width         = 123
630:                 .Height        = 25
631:                 .InputMask     = "!!!!!!!!!!"
632:                 .MaxLength     = 10
633:                 .Format        = "K"
634:                 .BackStyle     = 0
635:                 .SpecialEffect = 1
636:                 .FontName      = "Comic Sans MS"
637:                 .FontSize      = 12
638:                 .FontBold      = .T.
639:                 .Themes        = .F.
640:                 .Visible       = .T.
641:             ENDWITH

*-- Linhas 681 a 747:
681:         CATCH TO loc_oErro
682:             MsgErro(loc_oErro.Message + CHR(13) + ;
683:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
684:                 "Procedure: " + loc_oErro.Procedure, ;
685:                 "Erro em Formsigmdsen.ConfigurarCamposPrincipais")
686:         ENDTRY
687:     ENDPROC
688: 
689:     *--------------------------------------------------------------------------
690:     * ConfigurarCamposRestantes - Segunda (e ultima) metade dos campos do
691:     * legado: o par da senha NOVA, que no dump sao os TabIndex 5 a 8:
692:     *
693:     *   Say3    -> lbl_4c_Label3   "Nova Senha :" (13, 178)
694:     *   NSENHA1 -> txt_4c_NSENHA1                 (122, 175) 123x25
695:     *   Say4    -> lbl_4c_Label4   "Redigite :"   (42, 209)
696:     *   NSENHA2 -> txt_4c_NSENHA2                 (122, 206) 123x25
697:     *
698:     * Com estes quatro, os 15 objetos do dump estao TODOS criados: 4 na
699:     * ConfigurarEstruturaBase, 4 na ConfigurarCamposPrincipais, estes 4 e o
700:     * CommandGroup SAIDA na ConfigurarBotoesAcao (os dois primeiros registros do
701:     * dump sao o Dataenvironment e a propria Form).
702:     *
703:     * NENHUM LOOKUP A LIGAR - e isso eh medido, nao presumido. Varredura do dump
704:     * tasks\task866\sigmdsen_form_codigo_fonte.txt em 2026-12-14, zero
705:     * ocorrencia (case-insensitive) de cada um dos padroes de lookup do legado
706:     * Fortyus: fwbusca (cobre fwBuscaExt/fwBuscaSel/fwBuscaInt), mAddColuna,
707:     * sigacess, AcessoEmpresa, AcessoContas e FormBuscaAuxiliar. Os quatro
708:     * campos sao CAPTURA: o usuario digita a senha, nao escolhe codigo em tabela
709:     * nenhuma. Inventar um picker aqui violaria o PILAR 1 e a regra "NUNCA
710:     * inventar tabelas de lookup que nao existem no original"; e metodo
711:     * AbrirLookup* vazio so para casar com o gate seria stub disfarcado.
712:     *
713:     * Form PLANO: Left/Top sao os do SCX, sem compensacao de PageFrame. Medido:
714:     * Left + Width <= 421 e Top + Height <= 246 nos quatro (regra #30), e os dois
715:     * campos ficam ABAIXO do separador lin_4c_Line1 (Top = 165), como no legado.
716:     *
717:     * ORDEM DE CRIACAO = ORDEM DO TabIndex, pelo mesmo motivo da fase anterior:
718:     * com AddObject a tabulacao eh a ordem de criacao, e o label vem antes do seu
719:     * campo para a caixa transparente dele nao bloquear o clique (regra #23).
720:     *
721:     * lbl_4c_Label3 / lbl_4c_Label4 (classe "say"): mesmo tratamento dos labels
722:     * da fase anterior - AutoSize = .F. (eh NO-OP em Label de AddObject e ainda
723:     * descarta a Height - regra #23) com Width EXPLICITA terminando em 122, que
724:     * eh o que os Left 13 e 42 do Form Designer calculam para os textos de
725:     * comprimentos diferentes ("Nova Senha :" e "Redigite :") acabarem juntos
726:     * poucos pixels antes do campo: Width = 122 - Left (109 e 80). Height = 23 eh
727:     * a linha de Comic Sans MS 12 bold medida na propria secao de fontes do dump.
728:     * Alignment = 0 e ForeColor = RGB(90, 90, 90) sao do dump.
729:     *
730:     * txt_4c_NSENHA1 / txt_4c_NSENHA2: alem do que os campos da fase anterior ja
731:     * trazem (InputMask de 10 posicoes, MaxLength = 10 vindo de
732:     * SigCdUsu.senhas char(10) e nao do Width em pixels - regra #19,
733:     * SpecialEffect = 1, BackStyle = 0, Comic Sans MS 12 bold, Format = "K" e
734:     * Themes = .F. da classe fwget), estes DOIS declaram no SCX:
735:     *   - Enabled = .F.          -> nascem FECHADOS; quem abre eh unicamente a
736:     *                              conferencia da senha atual, pelo funil
737:     *                              AplicarEstadoSenhaConferida. Por isso o
738:     *                              Enabled de nascimento LE this_lLiberaNovaSenha
739:     *                              em vez de repetir um .F. literal: se a senha
740:     *                              ja tiver conferido quando este metodo rodar, o
741:     *                              campo nasce coerente com o estado, e nao
742:     *                              trancado por engano (regra #40).
743:     *   - PasswordChar = "*"     -> mascara de digitacao, como no SENHA.
744:     *   - DisabledBackColor = 255,255,255 e DisabledForeColor = 0,0,0 -> sem eles
745:     *                              o VFP pinta o campo desabilitado de cinza, e a
746:     *                              tela passa a MAIOR parte da vida nesse estado
747:     *                              (o normal eh abrir fechada). O legado declara

*-- Linhas 754 a 807:
754:     * CLASSE DOS DOIS CAMPOS: TextBoxNovaSenhaSigmdsen_4c, definida no fim deste
755:     * arquivo. Cada um tem no legado UM evento, e ele eh so o RETORNO:
756:     *
757:     *     SIGMDSEN.NSENHA1.When -> Return (RETORNO)   (as duas PROCEDURE When do
758:     *     SIGMDSEN.NSENHA2.When -> Return (RETORNO)    dump sao IDENTICAS)
759:     *
760:     * Evento cujo retorno eh o mecanismo NAO pode ser ligado por BINDEVENT: o
761:     * VFP9 DESCARTA o valor devolvido pelo delegate, e o .F. que impede o foco de
762:     * ENTRAR no campo viraria no-op silencioso - as caixas aceitariam digitacao
763:     * sem a senha atual ter sido provada. Embutir na subclasse eh o padrao
764:     * canonico para esse caso (regra #46; referencia FormSigOpCts.prg,
765:     * TextBoxSenhaNovaSigOpCts_4c, mesmo desenho e mesmo dominio).
766:     *--------------------------------------------------------------------------
767:     PROTECTED PROCEDURE ConfigurarCamposRestantes()
768:         LOCAL loc_oErro
769: 
770:         TRY
771:             *-- Say3 (TabIndex 5)
772:             THIS.AddObject("lbl_4c_Label3", "Label")
773:             WITH THIS.lbl_4c_Label3
774:                 .Caption   = "Nova Senha :"
775:                 .Left      = 13
776:                 .Top       = 178
777:                 .Width     = 109
778:                 .Height    = 23
779:                 .AutoSize  = .F.
780:                 .Alignment = 0
781:                 .BackStyle = 0
782:                 .FontName  = "Comic Sans MS"
783:                 .FontSize  = 12
784:                 .FontBold  = .T.
785:                 .ForeColor = RGB(90, 90, 90)
786:                 .Visible   = .T.
787:             ENDWITH
788: 
789:             *-- NSENHA1 (TabIndex 6)
790:             THIS.AddObject("txt_4c_NSENHA1", "TextBoxNovaSenhaSigmdsen_4c")
791:             WITH THIS.txt_4c_NSENHA1
792:                 .Value             = ""
793:                 .Left              = 122
794:                 .Top               = 175
795:                 .Width             = 123
796:                 .Height            = 25
797:                 .Alignment         = 3
798:                 .InputMask         = "!!!!!!!!!!"
799:                 .MaxLength         = 10
800:                 .Format            = "K"
801:                 .PasswordChar      = "*"
802:                 .BackStyle         = 0
803:                 .SpecialEffect     = 1
804:                 .FontName          = "Comic Sans MS"
805:                 .FontSize          = 12
806:                 .FontBold          = .T.
807:                 .Themes            = .F.

*-- Linhas 855 a 898:
855:         CATCH TO loc_oErro
856:             MsgErro(loc_oErro.Message + CHR(13) + ;
857:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
858:                 "Procedure: " + loc_oErro.Procedure, ;
859:                 "Erro em Formsigmdsen.ConfigurarCamposRestantes")
860:         ENDTRY
861:     ENDPROC
862: 
863:     *--------------------------------------------------------------------------
864:     * ConfigurarBotoesAcao - CommandGroup SAIDA do legado (TabIndex 9), o ultimo
865:     * objeto do dump e o unico caminho de saida desta tela: o SCX declara
866:     * TitleBar = 0 e ControlBox = .F., ou seja NAO ha barra de titulo nem botao
867:     * de fechar - sem estes dois botoes o dialogo modal nao tem como ser
868:     * encerrado.
869:     *
870:     *   SAIDA (160x85 em 255, 95)
871:     *     Command1 "OK"      -> Buttons(1)  Confirmar  (75x75 em 5, 5)
872:     *     Command2 "CANCELA" -> Buttons(2)  Cancelar   (75x75 em 80, 5)
873:     *
874:     * NOME: cmg_4c_Saida. O mapeamento.json trazia obj_4c_SAIDA, que eh o prefixo
875:     * generico que o GeradorMapeamento usa para tipo nao reconhecido
876:     * (CommandGroup sai como Unknown) - o canonico do projeto eh cmg_4c_
877:     * (docs\framework_frmcadastro_layout.md). O mapeamento.json foi corrigido
878:     * junto, senao a validacao de UI procuraria o objeto pelo nome antigo.
879:     *
880:     * Buttons(1)/Buttons(2) NAO sao renomeados: trocar o Name de membro de
881:     * CommandGroup quebra todas as referencias .Buttons(N) (mesma razao pela qual
882:     * nao se renomeia Page/Column).
883:     *
884:     * GEOMETRIA DO DUMP, nao a canonica de CRUD: a regra #10 (cnt_4c_Saida em
885:     * Left = 917, Width = 90) vale para form CRUD de 1000px vindo do frmcadastro.
886:     * Este eh um dialogo OPERACIONAL de 421x246 - os 917 jogariam o grupo 500px
887:     * para fora da tela. Aqui o dump manda: Left = 255, Top = 95, 160x85, que
888:     * fecha em 415 x 180, dentro dos 421x246 da Form.
889:     *
890:     * Enabled de nascimento:
891:     *   Buttons(1) (Confirmar) <- this_lLiberaNovaSenha. O Init legado faz
892:     *     ".Saida.Ok.Enabled = .f." explicitamente, e dai em diante esse botao
893:     *     pertence ao mesmo trio que o funil AplicarEstadoSenhaConferida liga e
894:     *     desliga junto com as duas caixas de senha nova (regra #40). Ler a
895:     *     propriedade, em vez de repetir .F. literal, mantem o botao coerente com
896:     *     o estado corrente.
897:     *   Buttons(2) (Cancelar) <- .T. sempre (o dump declara Enabled = .T.):
898:     *     desistir nunca pode ficar bloqueado, ainda mais sendo a unica saida.

*-- Linhas 929 a 972:
929:     * e no tipo '2' ainda executa "Do pEncerrar") sao EVENTOS e entram na Fase 7,
930:     * que eh a fase de eventos principais.
931:     *--------------------------------------------------------------------------
932:     PROTECTED PROCEDURE ConfigurarBotoesAcao()
933:         LOCAL loc_oErro
934: 
935:         TRY
936:             THIS.AddObject("cmg_4c_Saida", "CommandGroup")
937:             WITH THIS.cmg_4c_Saida
938:                 .ButtonCount   = 2
939:                 .AutoSize      = .T.
940:                 .Left          = 255
941:                 .Top           = 95
942:                 .Width         = 160
943:                 .Height        = 85
944:                 .BackStyle     = 0
945:                 .BorderStyle   = 0
946:                 .Value         = 1
947:                 .TerminateRead = .T.
948:                 .Themes        = .F.
949:                 .Visible       = .T.
950: 
951:                 *-- Command1 "OK" -> Confirmar
952:                 WITH .Buttons(1)
953:                     .Left            = 5
954:                     .Top             = 5
955:                     .Width           = 75
956:                     .Height          = 75
957:                     .Caption         = "\<Confimar"
958:                     .ToolTipText     = "Confirmar as Altera" + CHR(231) + CHR(245) + "es"
959:                     .FontName        = "Comic Sans MS"
960:                     .FontSize        = 8
961:                     .FontBold        = .T.
962:                     .FontItalic      = .T.
963:                     .ForeColor       = RGB(90, 90, 90)
964:                     .BackColor       = RGB(255, 255, 255)
965:                     .Themes          = .F.
966:                     .Picture         = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
967:                     .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_salvar_60.jpg"
968:                     .PicturePosition = 13
969:                 ENDWITH
970: 
971:                 *-- Command2 "CANCELA" -> Cancelar (Cancel = .T.: acionado pelo ESC)
972:                 WITH .Buttons(2)

*-- Linhas 996 a 1487:
996:         CATCH TO loc_oErro
997:             MsgErro(loc_oErro.Message + CHR(13) + ;
998:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
999:                 "Procedure: " + loc_oErro.Procedure, ;
1000:                 "Erro em Formsigmdsen.ConfigurarBotoesAcao")
1001:         ENDTRY
1002:     ENDPROC
1003: 
1004:     *--------------------------------------------------------------------------
1005:     * ConfigurarEventosCamposPrincipais - Liga os DOIS Valid do legado que
1006:     * pertencem a estes campos:
1007:     *
1008:     *   SIGMDSEN.USUARIO.Valid -> UsuarioLostFocus
1009:     *   SIGMDSEN.SENHA.Valid   -> SenhaLostFocus
1010:     *
1011:     * Evento "LostFocus" e NAO "KeyPress": o legado valida no Valid, ou seja ao
1012:     * SAIR do campo, e handler ligado a KeyPress dispararia a CADA TECLA, com o
1013:     * dialogo de "Usuario Invalido"/"Senha incorreta" subindo no primeiro
1014:     * caractere e impedindo o usuario de terminar de digitar (regra CLAUDE.md
1015:     * #47). Por isso tambem os delegates NAO recebem parametro: LostFocus nao
1016:     * passa nenhum (ao contrario de KeyPress - regra #3).
1017:     *
1018:     * BINDEVENT serve aqui porque o retorno destes dois Valid nao eh usado pelo
1019:     * legado (nenhum dos dois tem Return) e BINDEVENT DESCARTA o retorno do
1020:     * delegate. Os When de NSENHA1/NSENHA2 (Fase 6) sao o caso oposto - la o
1021:     * RETURN eh o mecanismo e eles tem de ir embutidos em subclasse de TextBox
1022:     * (regra CLAUDE.md #46, mesmo desenho do sibling FormSigOpCts).
1023:     *
1024:     * Os delegates sao PUBLIC: metodo PROTECTED ligado por BINDEVENT falha em
1025:     * SILENCIO (regra CLAUDE.md #3).
1026:     *--------------------------------------------------------------------------
1027:     PROTECTED PROCEDURE ConfigurarEventosCamposPrincipais()
1028:         LOCAL loc_oErro
1029: 
1030:         TRY
1031:             BINDEVENT(THIS.txt_4c_USUARIO, "LostFocus", THIS, "UsuarioLostFocus")
1032:             BINDEVENT(THIS.txt_4c_SENHA,   "LostFocus", THIS, "SenhaLostFocus")
1033:         CATCH TO loc_oErro
1034:             MsgErro(loc_oErro.Message + CHR(13) + ;
1035:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1036:                 "Procedure: " + loc_oErro.Procedure, ;
1037:                 "Erro em Formsigmdsen.ConfigurarEventosCamposPrincipais")
1038:         ENDTRY
1039:     ENDPROC
1040: 
1041:     *--------------------------------------------------------------------------
1042:     * CarregarDadosIniciais - O que o Init legado faz DEPOIS do DoDefault(),
1043:     * agora que os campos existem:
1044:     *
1045:     *   .Usuario.Value = m.pcUsuario             (m.pcUsuario = m.usuar)
1046:     *   .poDatamgr1.Requery('crSigCdUsu')        -> BO.CarregarUsuario()
1047:     *   .poDataMgr1.CursorQuery('SigCdPac', ...) -> BO.CarregarParametros()
1048:     *   .Saida.Ok.Enabled = .f.                  -> AplicarEstadoSenhaConferida(.F.)
1049:     *
1050:     * O usuario vem do BO (this_cUsuario, que o Init dele preencheu com
1051:     * gc_4c_UsuarioLogado, como o legado faz com m.pcUsuario = m.usuar) - fonte
1052:     * UNICA, para a tela e a gravacao nunca divergirem sobre de quem eh a senha.
1053:     *
1054:     * Ret: .T. quando a tela pode abrir. O legado ABORTA a abertura quando nao
1055:     * ha conexao ("Impossivel Efetuar Conexao com Servidor de Banco de Dados." +
1056:     * Return(.f.)), e o RETURN .F. daqui sobe por InicializarForm ->
1057:     * FormBase.Init, reproduzindo isso.
1058:     *
1059:     * A carga eh PULADA em modo de validacao de UI / teste automatizado: la nao
1060:     * ha gnConnHandle, e o gate de conexao faria CREATEOBJECT devolver .F.,
1061:     * reprovando a instanciacao do form por falta de banco e nao por defeito
1062:     * (padrao gb_4c_ValidandoUI do FormCor, Problema 4). A tela abre com os
1063:     * campos criados e vazios, que eh o suficiente para a validacao visual.
1064:     *--------------------------------------------------------------------------
1065:     PROTECTED FUNCTION CarregarDadosIniciais()
1066:         LOCAL loc_lSucesso, loc_lModoTeste, loc_oErro
1067:         loc_lSucesso = .F.
1068: 
1069:         loc_lModoTeste = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
1070:                          (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
1071: 
1072:         TRY
1073:             *-- Estado inicial do legado: OK desabilitado e bloco de senha nova
1074:             *-- fechado ate a senha ATUAL conferir.
1075:             THIS.AplicarEstadoSenhaConferida(.F.)
1076: 
1077:             DO CASE
1078:                 CASE loc_lModoTeste
1079:                     *-- Sem banco: so o pre-preenchimento do campo, que nao
1080:                     *-- depende de conexao nenhuma.
1081:                     THIS.BOParaForm()
1082:                     loc_lSucesso = .T.
1083: 
1084:                 CASE TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
1085:                     *-- Legado: MessageBox(...) + Return(.f.) - a tela NAO abre.
1086:                     MsgAviso("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
1087:                         "o com Servidor de Banco de Dados.", THIS.Caption)
1088: 
1089:                 OTHERWISE
1090:                     *-- Legado: ".Usuario.Value = m.pcUsuario" (ver BOParaForm)
1091:                     THIS.BOParaForm()
1092: 
1093:                     *-- Requery('crSigCdUsu') do legado. Usuario inexistente ou
1094:                     *-- INATIVO nao impede a tela de abrir (o legado so avisa no
1095:                     *-- Valid); por isso o retorno nao entra em loc_lSucesso.
1096:                     IF !THIS.this_oBusinessObject.CarregarUsuario(THIS.txt_4c_USUARIO.Value)
1097:                         MsgAviso(IIF(EMPTY(THIS.this_oBusinessObject.this_cMensagemErro), ;
1098:                             "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido", ;
1099:                             THIS.this_oBusinessObject.this_cMensagemErro), THIS.Caption)
1100:                     ENDIF
1101: 
1102:                     *-- CursorQuery('SigCdPac', 'crSigCdPac', .f., .f.,
1103:                     *-- 'nTenSenhas,lenSenha', 'nTenSenhas') do legado: a
1104:                     *-- politica de senha (quantas senhas anteriores nao se
1105:                     *-- repetem e tamanho minimo) tem de estar carregada ANTES do
1106:                     *-- primeiro Confirmar. Zero em ambos DESLIGA as checagens,
1107:                     *-- que eh o comportamento do legado sem parametro - por isso
1108:                     *-- falha aqui tambem nao impede a abertura.
1109:                     THIS.this_oBusinessObject.CarregarParametros()
1110: 
1111:                     loc_lSucesso = .T.
1112:             ENDCASE
1113:         CATCH TO loc_oErro
1114:             MsgErro(loc_oErro.Message + CHR(13) + ;
1115:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1116:                 "Procedure: " + loc_oErro.Procedure, ;
1117:                 "Erro em Formsigmdsen.CarregarDadosIniciais")
1118:             loc_lSucesso = .F.
1119:         ENDTRY
1120: 
1121:         RETURN loc_lSucesso
1122:     ENDFUNC
1123: 
1124:     *--------------------------------------------------------------------------
1125:     * UsuarioLostFocus - SIGMDSEN.USUARIO.Valid:
1126:     *
1127:     *   m.pcUsuario = This.Value
1128:     *   If ThisForm.poDatamgr1.Requery('crSigCdUsu')>0
1129:     *       If Reccount('crSigCdUsu')==0
1130:     *           = MessageBox('Usuario Invalido')
1131:     *           ThisForm.nsenha1.enabled=.f. / nsenha2.enabled=.f.
1132:     *           ThisForm.saida.ok.enabled=.f.
1133:     *       EndIf
1134:     *   EndIf
1135:     *
1136:     * Wrapper fino com a guarda de reentrancia: o aviso eh MODAL, tira o foco do
1137:     * campo e faria o proprio LostFocus disparar de novo, empilhando dialogo
1138:     * sobre dialogo. O corpo vai em UsuarioLostFocusExec porque a flag tem de ser
1139:     * liberada MESMO com saida antecipada dentro do corpo - set no topo e clear
1140:     * no fim do mesmo metodo travaria a flag ligada e mataria a validacao pelo
1141:     * resto da vida do form (regra CLAUDE.md #47).
1142:     *
1143:     * PUBLIC (sem PROTECTED): ligado por BINDEVENT.
1144:     *--------------------------------------------------------------------------
1145:     PROCEDURE UsuarioLostFocus()
1146:         IF THIS.this_lEmValidacaoCampo
1147:             RETURN
1148:         ENDIF
1149: 
1150:         THIS.this_lEmValidacaoCampo = .T.
1151:         THIS.UsuarioLostFocusExec()
1152:         THIS.this_lEmValidacaoCampo = .F.
1153:     ENDPROC
1154: 
1155:     *--------------------------------------------------------------------------
1156:     * UsuarioLostFocusExec - Corpo da validacao do campo Usuario.
1157:     *
1158:     * O legado so DESABILITA (nunca habilita) neste Valid: quem libera
1159:     * NSENHA1/NSENHA2/OK eh exclusivamente o Valid da SENHA. Aqui a chamada a
1160:     * AplicarEstadoSenhaConferida(.F.) roda nos DOIS ramos, e isso eh um desvio
1161:     * DELIBERADO de uma linha em relacao ao legado: achando o usuario, o legado
1162:     * deixa o botao OK no estado anterior, de modo que quem conferisse a senha do
1163:     * usuario A e depois trocasse o campo Usuario para B continuaria com OK
1164:     * habilitado - e o OK.Click legado NAO reconfere a senha atual. Como
1165:     * CarregarUsuario ja zera this_lSenhaConferida no BO (recarregar o usuario
1166:     * invalida a conferencia anterior), espelhar esse estado na tela fecha a
1167:     * brecha. O custo para o usuario eh redigitar a senha atual depois de mexer
1168:     * no campo Usuario; o fluxo normal (digitar usuario, TAB, digitar senha, TAB)
1169:     * eh identico ao do legado.
1170:     *
1171:     * TRY/CATCH sem RETURN dentro do bloco (regra CLAUDE.md #1): o wrapper so
1172:     * libera a guarda de reentrancia se este metodo nunca deixar a excecao
1173:     * escapar.
1174:     *
1175:     * PUBLIC: chamado pelo wrapper e alcancavel pelo harness de teste (PEMSTATUS
1176:     * nao distingue escopo - regra CLAUDE.md #3).
1177:     *--------------------------------------------------------------------------
1178:     PROCEDURE UsuarioLostFocusExec()
1179:         LOCAL loc_cUsuario, loc_cMensagem, loc_oErro
1180: 
1181:         TRY
1182:             loc_cUsuario = ALLTRIM(NVL(THIS.txt_4c_USUARIO.Value, ""))
1183: 
1184:             IF !THIS.this_oBusinessObject.CarregarUsuario(loc_cUsuario)
1185:                 loc_cMensagem = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cMensagemErro, ""))
1186:                 MsgAviso(IIF(EMPTY(loc_cMensagem), ;
1187:                     "Usu" + CHR(225) + "rio Inv" + CHR(225) + "lido", loc_cMensagem), ;
1188:                     THIS.Caption)
1189:             ENDIF
1190: 
1191:             *-- Trocou (ou reconsultou) o usuario: a conferencia de senha
1192:             *-- anterior nao vale mais - ver o comentario acima.
1193:             THIS.AplicarEstadoSenhaConferida(.F.)
1194:         CATCH TO loc_oErro
1195:             MsgErro(loc_oErro.Message + CHR(13) + ;
1196:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1197:                 "Procedure: " + loc_oErro.Procedure, ;
1198:                 "Erro em Formsigmdsen.UsuarioLostFocusExec")
1199:         ENDTRY
1200:     ENDPROC
1201: 
1202:     *--------------------------------------------------------------------------
1203:     * SenhaLostFocus - SIGMDSEN.SENHA.Valid:
1204:     *
1205:     *   Select crSigCdUsu / Locate
1206:     *   If Padr(this.value,10) <> fCriptografar(crSigCdUsu.SENHAS)
1207:     *       =messagebox('Senha incorreta')
1208:     *       With ThisForm.SENHA / .value=space(10) / .refresh / endWith
1209:     *       nsenha1.enabled=.f. / nsenha2.enabled=.f. / saida.ok.enabled=.f.
1210:     *   Else
1211:     *       nsenha1.enabled=.t. / nsenha2.enabled=.t. / saida.ok.enabled=.t.
1212:     *   EndIf
1213:     *
1214:     * Mesmo wrapper + guarda de reentrancia do UsuarioLostFocus, e pelo mesmo
1215:     * motivo (o "Senha incorreta" eh modal).
1216:     *
1217:     * PUBLIC (sem PROTECTED): ligado por BINDEVENT.
1218:     *--------------------------------------------------------------------------
1219:     PROCEDURE SenhaLostFocus()
1220:         IF THIS.this_lEmValidacaoCampo
1221:             RETURN
1222:         ENDIF
1223: 
1224:         THIS.this_lEmValidacaoCampo = .T.
1225:         THIS.SenhaLostFocusExec()
1226:         THIS.this_lEmValidacaoCampo = .F.
1227:     ENDPROC
1228: 
1229:     *--------------------------------------------------------------------------
1230:     * SenhaLostFocusExec - Corpo da conferencia da senha ATUAL.
1231:     *
1232:     * A comparacao mora no BO (ValidarSenhaAtual, que reposiciona o cursor e
1233:     * decodifica a senha gravada no instante exato da comparacao); ao form cabem
1234:     * as tres coisas que o legado faz na TELA quando ela nao confere: exibir
1235:     * "Senha incorreta", LIMPAR o campo com SPACE(10) + Refresh e fechar o bloco
1236:     * de senha nova. A limpeza eh transcrita do legado e NAO cai na regra
1237:     * CLAUDE.md #50 (que proibe apagar o que o usuario digitou), porque aqui o
1238:     * campo apagado eh a senha RECUSADA e nao um codigo a reaproveitar - limpar
1239:     * eh justamente o que protege a digitacao seguinte.
1240:     *
1241:     * NAO ha guarda de "campo vazio": o legado tambem compara PADR("", 10) e
1242:     * avisa "Senha incorreta" ao sair do campo em branco. Inventar aqui um
1243:     * EMPTY() que o legado nao tem mudaria o comportamento da tela (PILAR 1).
1244:     *--------------------------------------------------------------------------
1245:     PROCEDURE SenhaLostFocusExec()
1246:         LOCAL loc_cSenha, loc_cMensagem, loc_oErro
1247: 
1248:         TRY
1249:             loc_cSenha = NVL(THIS.txt_4c_SENHA.Value, "")
1250: 
1251:             IF THIS.this_oBusinessObject.ValidarSenhaAtual(loc_cSenha)
1252:                 THIS.AplicarEstadoSenhaConferida(.T.)
1253:             ELSE
1254:                 loc_cMensagem = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cMensagemErro, ""))
1255:                 MsgAviso(IIF(EMPTY(loc_cMensagem), "Senha incorreta", loc_cMensagem), ;
1256:                     THIS.Caption)
1257: 
1258:                 THIS.txt_4c_SENHA.Value = SPACE(10)
1259:                 THIS.txt_4c_SENHA.Refresh()
1260: 
1261:                 THIS.AplicarEstadoSenhaConferida(.F.)
1262:             ENDIF
1263:         CATCH TO loc_oErro
1264:             MsgErro(loc_oErro.Message + CHR(13) + ;
1265:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1266:                 "Procedure: " + loc_oErro.Procedure, ;
1267:                 "Erro em Formsigmdsen.SenhaLostFocusExec")
1268:         ENDTRY
1269:     ENDPROC
1270: 
1271:     *--------------------------------------------------------------------------
1272:     * AplicarEstadoSenhaConferida - FUNIL unico dos tres pontos em que o legado
1273:     * mexe no mesmo trio de objetos ("nsenha1.enabled / nsenha2.enabled /
1274:     * saida.ok.enabled"): o Init (tudo desabilitado), o Valid do USUARIO
1275:     * (desabilita) e o Valid da SENHA (habilita ou desabilita).
1276:     *
1277:     * Concentrar isso num metodo so eh a regra CLAUDE.md #40: quem desabilita tem
1278:     * de reabilitar pelo MESMO caminho, senao algum fluxo deixa a tela
1279:     * inutilizavel sem erro nenhum.
1280:     *
1281:     * Os tres alvos JA EXISTEM (txt_4c_NSENHA1/txt_4c_NSENHA2 em
1282:     * ConfigurarCamposRestantes, cmg_4c_Saida em ConfigurarBotoesAcao), mas cada
1283:     * um continua sendo tocado sob guarda de EXISTENCIA porque este funil roda
1284:     * TAMBEM a partir de CarregarDadosIniciais e dos handlers, e nao deve estourar
1285:     * se algum AddObject tiver falhado no CATCH da criacao. Aqui PEMSTATUS eh o
1286:     * teste certo, porque o que se pergunta eh se o membro existe no form (e nao o
1287:     * escopo dele, que eh o caso em que PEMSTATUS engana - regras CLAUDE.md #3 e
1288:     * #34).
1289:     *
1290:     * O botao Confirmar eh alcancado pela VARREDURA de THIS.Controls, e nao pelo
1291:     * nome: o legado tem UM unico CommandGroup (SAIDA, ButtonCount = 2) e o OK eh
1292:     * o Command1, ou seja Buttons(1) - isso eh deterministico no dump. A varredura
1293:     * foi escrita antes de o grupo existir e segue valendo depois dele: ha um
1294:     * unico CommandGroup na tela, entao ela acerta o alvo por construcao.
1295:     *
1296:     * this_lLiberaNovaSenha guarda o estado para os AddObject: os tres controles
1297:     * nascem com o Enabled que esta propriedade indica, em vez de um literal que
1298:     * poderia divergir do estado corrente.
1299:     *
1300:     * par_lLibera - .T. libera a digitacao da nova senha e o Confirmar.
1301:     *
1302:     * PUBLIC: chamado pelos handlers desta fase e pelas fases seguintes.
1303:     *--------------------------------------------------------------------------
1304:     PROCEDURE AplicarEstadoSenhaConferida(par_lLibera)
1305:         LOCAL loc_lLibera, loc_nI, loc_oControle
1306: 
1307:         loc_lLibera = IIF(VARTYPE(par_lLibera) = "L", par_lLibera, .F.)
1308:         THIS.this_lLiberaNovaSenha = loc_lLibera
1309: 
1310:         IF PEMSTATUS(THIS, "txt_4c_NSENHA1", 5)
1311:             THIS.txt_4c_NSENHA1.Enabled = loc_lLibera
1312:         ENDIF
1313: 
1314:         IF PEMSTATUS(THIS, "txt_4c_NSENHA2", 5)
1315:             THIS.txt_4c_NSENHA2.Enabled = loc_lLibera
1316:         ENDIF
1317: 
1318:         *-- saida.ok.enabled: Buttons(1) do unico CommandGroup da tela
1319:         FOR loc_nI = 1 TO THIS.ControlCount
1320:             loc_oControle = THIS.Controls(loc_nI)
1321: 
1322:             IF VARTYPE(loc_oControle) = "O"
1323:                 IF UPPER(ALLTRIM(loc_oControle.BaseClass)) == "COMMANDGROUP"
1324:                     IF loc_oControle.ButtonCount >= 1
1325:                         loc_oControle.Buttons(1).Enabled = loc_lLibera
1326:                     ENDIF
1327:                 ENDIF
1328:             ENDIF
1329:         ENDFOR
1330:     ENDPROC
1331: 
1332:     *--------------------------------------------------------------------------
1333:     * ValidarEntradaNovaSenha - SIGMDSEN.NSENHA1.When e SIGMDSEN.NSENHA2.When
1334:     * (as duas PROCEDURE When do dump sao IDENTICAS):
1335:     *
1336:     *   RETORNO = .T.
1337:     *   lcUSUAR = PADR(ThisForm.USUARIO.VALUE,10)
1338:     *   Select crSigCdUsu / Locate
1339:     *   If Padr(ThisForm.SENHA.VALUE,10) <> fCriptografar(crSigCdUsu.SENHAS)
1340:     *       RETORNO = .F.
1341:     *   EndIf
1342:     *   Return (RETORNO)
1343:     *
1344:     * O When reconfere a senha ATUAL no instante em que o foco tenta ENTRAR na
1345:     * caixa, devolvendo .F. para barrar a entrada. Isso eh uma SEGUNDA tranca,
1346:     * independente do Enabled: mesmo que algo libere o campo por engano, sem a
1347:     * senha atual conferida ninguem digita senha nova - exatamente o que esta
1348:     * tela existe para proteger. Por isso o evento mora na subclasse
1349:     * TextBoxNovaSenhaSigmdsen_4c e nao num BINDEVENT (ver ConfigurarCamposRestantes).
1350:     *
1351:     * A comparacao fica no BO (ValidarSenhaAtual), que reposiciona o cursor e
1352:     * decodifica a senha gravada no instante da comparacao - o mesmo metodo que o
1353:     * Valid do campo SENHA usa. Fonte UNICA: as duas trancas nao podem divergir
1354:     * sobre o que eh "senha confere". A chamada reatualiza this_lSenhaConferida e
1355:     * this_cSenhaDigitada no BO, que eh o que o legado tambem faz ao reexecutar a
1356:     * mesma comparacao.
1357:     *
1358:     * O When legado NAO exibe mensagem nenhuma, e este tambem nao: avisar a cada
1359:     * tentativa de focar o campo seria ruido, e o usuario ja foi avisado
1360:     * ("Senha incorreta") quando saiu do campo SENHA.
1361:     *
1362:     * lcUSUAR do legado eh atribuida e nunca lida (nem no When, nem depois):
1363:     * variavel morta, nao se transcreve.
1364:     *
1365:     * Ret: .T. libera o foco a entrar no campo, .F. barra.
1366:     *
1367:     * PUBLIC: chamado de FORA da classe (pela subclasse de TextBox). Metodo
1368:     * PROTECTED aqui estouraria "Property ... is not found" em runtime, e o
1369:     * PEMSTATUS que cerca a chamada nao protegeria - ele so testa existencia, nao
1370:     * escopo (regras #3 e #51).
1371:     *--------------------------------------------------------------------------
1372:     PROCEDURE ValidarEntradaNovaSenha()
1373:         LOCAL loc_lPermite, loc_oErro
1374:         loc_lPermite = .F.
1375: 
1376:         TRY
1377:             DO CASE
1378:                 CASE VARTYPE(THIS.this_oBusinessObject) != "O"
1379:                     *-- Sem BO nao ha como conferir - barra, que eh o lado seguro
1380:                     loc_lPermite = .F.
1381: 
1382:                 CASE !PEMSTATUS(THIS, "txt_4c_SENHA", 5)
1383:                     loc_lPermite = .F.
1384: 
1385:                 OTHERWISE
1386:                     loc_lPermite = THIS.this_oBusinessObject.ValidarSenhaAtual( ;
1387:                         NVL(THIS.txt_4c_SENHA.Value, ""))
1388:             ENDCASE
1389:         CATCH TO loc_oErro
1390:             *-- Erro TECNICO (ValidarSenhaAtual trata os casos previstos no
1391:             *-- proprio CATCH dele e nunca deixa excecao escapar): exibe UMA vez
1392:             *-- e barra a entrada. A trava existe porque o When roda a cada
1393:             *-- tentativa de focar o campo - ver this_lErroEntradaExibido.
1394:             IF !THIS.this_lErroEntradaExibido
1395:                 THIS.this_lErroEntradaExibido = .T.
1396:                 MsgErro(loc_oErro.Message + CHR(13) + ;
1397:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1398:                     "Procedure: " + loc_oErro.Procedure, ;
1399:                     "Erro em Formsigmdsen.ValidarEntradaNovaSenha")
1400:             ENDIF
1401: 
1402:             loc_lPermite = .F.
1403:         ENDTRY
1404: 
1405:         RETURN loc_lPermite
1406:     ENDPROC
1407: 
1408:     *--------------------------------------------------------------------------
1409:     * ConfigurarEventosBotoesAcao - Liga os DOIS Click que o legado escreve nos
1410:     * botoes do CommandGroup SAIDA:
1411:     *
1412:     *   SIGMDSEN.SAIDA.OK.Click      -> BtnConfirmarClick (grava a senha nova)
1413:     *   SIGMDSEN.SAIDA.CANCELA.Click -> BtnCancelarClick  (desfaz e fecha)
1414:     *
1415:     * O bind eh em Buttons(N) e NAO no CommandGroup: cada botao do legado tem o
1416:     * PROPRIO Click, com codigo completamente diferente, e amarrar o grupo
1417:     * obrigaria a despachar por .Value. Padrao ja usado no projeto -
1418:     * Formsigtosen.VincularEventos liga BINDEVENT(THIS.obj_4c_SAIDA.Buttons(1),
1419:     * "Click", ...).
1420:     *
1421:     * O TERCEIRO Click do dump - SIGMDSEN.SAIDA.Click, o do GRUPO, cujo corpo eh
1422:     * "ThisForm.ENABLED=.F. / ThisForm.VISIBLE=.F. / ThisForm.RELEASE" - NAO eh
1423:     * ligado aqui, de proposito: em VFP9 o Click do grupo so dispara quando o
1424:     * botao acionado NAO tem codigo proprio, e aqui os DOIS tem. No legado ele eh
1425:     * codigo inalcancavel; liga-lo faria a tela tentar fechar DUAS vezes (uma pelo
1426:     * handler do botao, outra pelo do grupo). Nada se perde: o corpo dele eh
1427:     * exatamente o que FecharDialogo() executa no fim dos dois handlers.
1428:     *
1429:     * Roda DEPOIS de ConfigurarBotoesAcao (BINDEVENT em controle que ainda nao
1430:     * existe estoura no ato do bind). Os delegates sao PUBLIC - metodo PROTECTED
1431:     * ligado por BINDEVENT falha em SILENCIO (regra CLAUDE.md #3) - e nao recebem
1432:     * parametro, porque Click nao passa nenhum.
1433:     *--------------------------------------------------------------------------
1434:     PROTECTED PROCEDURE ConfigurarEventosBotoesAcao()
1435:         LOCAL loc_oErro
1436: 
1437:         TRY
1438:             IF PEMSTATUS(THIS, "cmg_4c_Saida", 5)
1439:                 IF THIS.cmg_4c_Saida.ButtonCount >= 2
1440:                     BINDEVENT(THIS.cmg_4c_Saida.Buttons(1), "Click", THIS, "BtnConfirmarClick")
1441:                     BINDEVENT(THIS.cmg_4c_Saida.Buttons(2), "Click", THIS, "BtnCancelarClick")
1442:                 ENDIF
1443:             ENDIF
1444:         CATCH TO loc_oErro
1445:             MsgErro(loc_oErro.Message + CHR(13) + ;
1446:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1447:                 "Procedure: " + loc_oErro.Procedure, ;
1448:                 "Erro em Formsigmdsen.ConfigurarEventosBotoesAcao")
1449:         ENDTRY
1450:     ENDPROC
1451: 
1452:     *--------------------------------------------------------------------------
1453:     * FormParaBO - Transfere para o Business Object o que o OK.Click legado le da
1454:     * TELA no instante do clique:
1455:     *
1456:     *   lcUsuar  = padr(ThisForm.USUARIO.value, 10)
1457:     *   lcSenha1 = fDecriptografar(ThisForm.SENHA.value)    (senha ANTERIOR)
1458:     *   lcSenha2 = fDecriptografar(ThisForm.NSENHA1.value)  (senha NOVA)
1459:     *            e ThisForm.NSENHA2.value no DO CASE de conferencia
1460:     *
1461:     * A CODIFICACAO nao acontece aqui: ela eh do BO (CodificarSenha, chamada por
1462:     * ValidarDados), que ainda confere a ida-e-volta antes de liberar a gravacao.
1463:     * Ao form cabe so entregar os valores crus dos quatro campos.
1464:     *
1465:     * Duas chamadas tem o retorno DESCARTADO de proposito, e nao por descuido:
1466:     *
1467:     *   CarregarUsuario - so roda quando o campo Usuario DIVERGE do usuario ja
1468:     *     carregado no BO (o caminho normal nem entra aqui, porque
1469:     *     UsuarioLostFocus ja carregou). Divergir significaria gravar a senha na
1470:     *     CONTA ERRADA, que eh o pior desfecho possivel desta tela; recarregar
1471:     *     ressincroniza o cursor que Atualizar() vai usar e, de quebra, zera
1472:     *     this_lSenhaConferida no BO - entao uma senha conferida para outro
1473:     *     usuario nao vale para este. Falhando, this_lUsuarioValido fica .F. e
1474:     *     quem RECUSA eh ValidarDados, com a mensagem "Usuario Invalido" do
1475:     *     legado - exibi-la aqui duplicaria o aviso.
1476:     *
1477:     *   ValidarSenhaAtual - refaz a conferencia contra o valor VIVO do campo
1478:     *     SENHA. O par (this_cSenhaDigitada, this_lSenhaConferida) tem de ser
1479:     *     coerente no momento da gravacao: this_cSenhaDigitada eh o que vai para
1480:     *     o HISTORICO (SigSySen.csenhas) e tambem o que ValidarNovaSenha compara
1481:     *     com a senha nova. Atribuir a senha digitada sem reconferir deixaria o
1482:     *     flag valendo para um valor que nao eh mais o do campo. Nao ha custo de
1483:     *     banco: o metodo so le o cursor do usuario, ja carregado. Falhando,
1484:     *     ValidarDados recusa com "Senha incorreta" e aponta this_cCampoFoco para
1485:     *     o campo SENHA (ver TratarRecusaGravacao).
1486:     *
1487:     * Este eh o segundo desvio deliberado de uma linha em relacao ao legado nesta

*-- Linhas 1494 a 1975:
1494:     * ESCOPO - este metodo eh um HOOK do FormBase, que o declara PROTECTED
1495:     * (formbase.prg:292, junto com BOParaForm na linha 287). Pela regra
1496:     * CLAUDE.md #51, PROTECTED em QUALQUER classe da cadeia prevalece: escrever
1497:     * aqui "PROCEDURE" sem modificador NAO o torna publico. Medido no VFP9 em
1498:     * 2026-12-14 - PEMSTATUS(loForm, "FormParaBO", 2) devolve .T. (protegido).
1499:     * Por isso ele so pode ser chamado de DENTRO da classe, que eh o que
1500:     * BtnConfirmarClick faz (THIS.FormParaBO()); chamada de FORA estoura
1501:     * "Property FORMPARABO is not found", e o PEMSTATUS de existencia nao
1502:     * protege disso - ele so testa existencia, nao escopo (regra #3). Nenhum
1503:     * ponto do harness chama este metodo de fora (conferido em
1504:     * utils\TesteAutomatico.prg), entao nao ha o que alargar.
1505:     *--------------------------------------------------------------------------
1506:     PROCEDURE FormParaBO()
1507:         LOCAL loc_lSucesso, loc_cUsuarioTela, loc_cUsuarioBO, loc_oErro
1508:         loc_lSucesso = .F.
1509: 
1510:         TRY
1511:             DO CASE
1512:                 CASE VARTYPE(THIS.this_oBusinessObject) != "O"
1513:                     MsgErro("Business Object de Mudar Senha n" + CHR(227) + "o est" + ;
1514:                         CHR(225) + " dispon" + CHR(237) + "vel.", THIS.Caption)
1515: 
1516:                 CASE !PEMSTATUS(THIS, "txt_4c_USUARIO", 5) OR ;
1517:                      !PEMSTATUS(THIS, "txt_4c_SENHA", 5) OR ;
1518:                      !PEMSTATUS(THIS, "txt_4c_NSENHA1", 5) OR ;
1519:                      !PEMSTATUS(THIS, "txt_4c_NSENHA2", 5)
1520:                     MsgErro("Os campos da tela n" + CHR(227) + "o foram criados: " + ;
1521:                         "nada pode ser gravado.", THIS.Caption)
1522: 
1523:                 OTHERWISE
1524:                     loc_cUsuarioTela = ALLTRIM(NVL(THIS.txt_4c_USUARIO.Value, ""))
1525:                     loc_cUsuarioBO   = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cUsuario, ""))
1526: 
1527:                     *-- Legado: lcUsuar = padr(ThisForm.USUARIO.value, 10) - a
1528:                     *-- tela eh a fonte. So recarrega quando diverge (ver acima).
1529:                     IF !(PADR(loc_cUsuarioTela, 10) == PADR(loc_cUsuarioBO, 10))
1530:                         THIS.this_oBusinessObject.CarregarUsuario(loc_cUsuarioTela)
1531:                     ENDIF
1532: 
1533:                     *-- Legado: lcSenha1 = fDecriptografar(ThisForm.SENHA.value)
1534:                     THIS.this_oBusinessObject.ValidarSenhaAtual(NVL(THIS.txt_4c_SENHA.Value, ""))
1535: 
1536:                     *-- Legado: ThisForm.NSENHA1.value / ThisForm.NSENHA2.value
1537:                     THIS.this_oBusinessObject.this_cSenhaNova1 = NVL(THIS.txt_4c_NSENHA1.Value, "")
1538:                     THIS.this_oBusinessObject.this_cSenhaNova2 = NVL(THIS.txt_4c_NSENHA2.Value, "")
1539: 
1540:                     loc_lSucesso = .T.
1541:             ENDCASE
1542:         CATCH TO loc_oErro
1543:             MsgErro(loc_oErro.Message + CHR(13) + ;
1544:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1545:                 "Procedure: " + loc_oErro.Procedure, ;
1546:                 "Erro em Formsigmdsen.FormParaBO")
1547:             loc_lSucesso = .F.
1548:         ENDTRY
1549: 
1550:         RETURN loc_lSucesso
1551:     ENDPROC
1552: 
1553:     *--------------------------------------------------------------------------
1554:     * BOParaForm - O caminho INVERSO de FormParaBO: o unico ponto em que o legado
1555:     * escreve na TELA um valor vindo de dado carregado.
1556:     *
1557:     *   Init: m.pcUsuario = m.usuar
1558:     *         .Usuario.Value = m.pcUsuario
1559:     *
1560:     * Fonte UNICA do pre-preenchimento: antes desta fase a atribuicao estava
1561:     * copiada nos DOIS ramos de CarregarDadosIniciais (modo de teste e modo
1562:     * normal), e duas copias do mesmo mapeamento divergem no primeiro campo novo
1563:     * (CLAUDE.md #44, item 6). Agora os dois ramos chamam este hook.
1564:     *
1565:     * Os OUTROS TRES campos ficam de fora, e isso eh transcricao, nao omissao: o
1566:     * legado NUNCA escreve valor nenhum em SENHA/NSENHA1/NSENHA2 a partir de dado
1567:     * - as unicas atribuicoes que o dump faz nesses tres campos sao ".value =
1568:     * space(10)", isto eh, LIMPEZA (ver LimparCampos e SenhaLostFocusExec). Ha
1569:     * motivo de seguranca para que continue assim: o BO guarda this_cSenhaDigitada
1570:     * e this_cSenhaNova1/2 (o que o usuario digitou, EM CLARO) para poder gravar o
1571:     * historico, e devolve-los a tela repovoaria com senha viva caixas que o
1572:     * legado acabou de limpar de proposito. PasswordChar = "*" esconde o texto na
1573:     * tela, nao o valor da property.
1574:     *
1575:     * ALLTRIM (e nao PADR(...,10)) por fidelidade ao que a tela ja fazia antes
1576:     * desta fase: CarregarUsuario normaliza o argumento com ALLTRIM + PADR(...,10)
1577:     * internamente, entao as duas formas consultam o mesmo registro, mas a sem
1578:     * padding eh a que o campo de MaxLength 10 exibe sem brancos a direita.
1579:     *
1580:     * ESCOPO - hook do FormBase, que o declara PROTECTED (formbase.prg:287, ao
1581:     * lado de LimparCampos na 283 e FormParaBO na 292). Pela regra CLAUDE.md #51
1582:     * o PROTECTED de QUALQUER classe da cadeia prevalece, entao escrever
1583:     * "PROCEDURE" sem modificador NAO o torna publico - a chamada so pode partir
1584:     * de DENTRO da classe, que eh o caso dos dois call sites
1585:     * (CarregarDadosIniciais). FormBase.Cancelar() tambem o chama, mas este form
1586:     * nao usa esse caminho (BtnCancelarClick fecha o dialogo direto); se usasse, o
1587:     * efeito seria o correto - repor o usuario logado no campo.
1588:     *--------------------------------------------------------------------------
1589:     PROCEDURE BOParaForm()
1590:         LOCAL loc_oErro
1591: 
1592:         TRY
1593:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
1594:                 IF PEMSTATUS(THIS, "txt_4c_USUARIO", 5)
1595:                     THIS.txt_4c_USUARIO.Value = ;
1596:                         ALLTRIM(NVL(THIS.this_oBusinessObject.this_cUsuario, ""))
1597:                 ENDIF
1598:             ENDIF
1599:         CATCH TO loc_oErro
1600:             MsgErro(loc_oErro.Message + CHR(13) + ;
1601:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1602:                 "Procedure: " + loc_oErro.Procedure, ;
1603:                 "Erro em Formsigmdsen.BOParaForm")
1604:         ENDTRY
1605:     ENDPROC
1606: 
1607:     *--------------------------------------------------------------------------
1608:     * LimparCampos - O bloco de limpeza que o OK.Click legado repete, IDENTICO,
1609:     * nos DOIS ramos de recusa (um apos o DO CASE das quatro regras da senha
1610:     * nova, outro apos a consulta ao historico de senhas):
1611:     *
1612:     *   With ThisForm.NSENHA2 / .value=space(10) / .refresh / endWith
1613:     *   With ThisForm.NSENHA1 / .value=space(10) / .refresh / .setfocus / endWith
1614:     *
1615:     * Escrito UMA vez aqui; TratarRecusaGravacao delega. O .setfocus NAO entra:
1616:     * ele nao eh limpeza e, diferente do legado, nem sempre vai para NSENHA1 -
1617:     * o alvo depende de QUAL regra foi violada (ver TratarRecusaGravacao).
1618:     *
1619:     * Limpa exatamente os DOIS campos que o legado limpa neste bloco, e nao
1620:     * "todos os campos da tela":
1621:     *   USUARIO - eh a IDENTIDADE do registro, preenchida pelo sistema com o
1622:     *             usuario logado (BOParaForm), nao digitada para ser descartada;
1623:     *             o legado nunca a limpa.
1624:     *   SENHA   - limpa SO pelo proprio Valid dela, quando a senha atual nao
1625:     *             confere (SenhaLostFocusExec), e nesse caminho o legado tambem
1626:     *             retranca o bloco da senha nova. Limpa-la aqui apagaria uma
1627:     *             senha JA CONFERIDA e obrigaria o usuario a redigita-la a cada
1628:     *             recusa da senha NOVA - comportamento que o legado nao tem.
1629:     *
1630:     * Apagar estas duas caixas NAO cai na regra CLAUDE.md #50 (que proibe apagar
1631:     * o que o usuario digitou): o que se apaga eh a senha RECUSADA, que nao pode
1632:     * ser reaproveitada nem reexibida - diferente do caso da #50, onde o apagado
1633:     * era um codigo valido a reaproveitar no lookup.
1634:     *
1635:     * ESCOPO - hook do FormBase (formbase.prg:283), PROTECTED pela cadeia de
1636:     * heranca (regra #51), como BOParaForm e FormParaBO. Chamado so de dentro da
1637:     * classe. FormBase.Novo() tambem o chama, mas esta tela nunca inclui registro
1638:     * (o BO recusa Inserir), entao esse caminho nao se aplica.
1639:     *--------------------------------------------------------------------------
1640:     PROCEDURE LimparCampos()
1641:         LOCAL loc_oErro
1642: 
1643:         TRY
1644:             *-- Legado: NSENHA2 primeiro, NSENHA1 depois (a ordem do dump)
1645:             IF PEMSTATUS(THIS, "txt_4c_NSENHA2", 5)
1646:                 THIS.txt_4c_NSENHA2.Value = SPACE(10)
1647:                 THIS.txt_4c_NSENHA2.Refresh()
1648:             ENDIF
1649: 
1650:             IF PEMSTATUS(THIS, "txt_4c_NSENHA1", 5)
1651:                 THIS.txt_4c_NSENHA1.Value = SPACE(10)
1652:                 THIS.txt_4c_NSENHA1.Refresh()
1653:             ENDIF
1654:         CATCH TO loc_oErro
1655:             MsgErro(loc_oErro.Message + CHR(13) + ;
1656:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1657:                 "Procedure: " + loc_oErro.Procedure, ;
1658:                 "Erro em Formsigmdsen.LimparCampos")
1659:         ENDTRY
1660:     ENDPROC
1661: 
1662:     *--------------------------------------------------------------------------
1663:     * BtnConfirmarClick - SIGMDSEN.SAIDA.OK.Click (Buttons(1), rotulo "Confimar"
1664:     * no legado, com o typo de fabrica preservado na Fase 6).
1665:     *
1666:     * O Click legado faz, nesta ordem: le os quatro campos da tela; roda o DO CASE
1667:     * das quatro regras da senha nova; consulta o historico de senhas quando
1668:     * crSigCdPac.nTenSenhas > 0; e, passando tudo, grava a troca (Replace +
1669:     * Insert Into SigSySen + UpDate + Commit, com RollBack se algum passo falhar),
1670:     * avisando "Erro de Processamento" quando nao da certo. Recusando em QUALQUER
1671:     * ponto, limpa as duas caixas da senha nova e devolve o foco a NSENHA1.
1672:     *
1673:     * A divisao de trabalho na arquitetura nova:
1674:     *   FormParaBO ............ entrega os valores dos campos (acima)
1675:     *   BO.ValidarDados ....... as quatro regras (ValidarNovaSenha), a codificacao
1676:     *                           e o historico (SenhaJaUtilizada) - a ORDEM eh a do
1677:     *                           legado e a mensagem exibida eh a primeira que casa
1678:     *   BO.Atualizar .......... UPDATE em SigCdUsu + INSERT em SigSySen no MESMO
1679:     *                           lote atomico, com o "Erro de Processamento" do
1680:     *                           legado em this_cMensagemErro
1681:     *   BusinessBase.Salvar ... encadeia os dois e EXIBE a falha (ExibirFalha),
1682:     *                           marcando this_lErroExibido
1683:     *
1684:     * Por isso NAO ha MsgErro repetido no ramo de recusa: a base ja exibiu (regra
1685:     * CLAUDE.md #20). O ELSE existe pelo que o legado faz ALEM da mensagem -
1686:     * limpar as caixas e reposicionar o foco (TratarRecusaGravacao) - e o MsgErro
1687:     * de reserva so dispara se a base, por algum caminho, nao tiver exibido nada.
1688:     *
1689:     * EditarRegistro() antes de Salvar(): BusinessBase.Salvar() RECUSA fora de
1690:     * modo de edicao ("Nao esta em modo de edicao"). O legado nao tem o conceito -
1691:     * esta tela so existe para ALTERAR - entao o modo eh ligado no proprio
1692:     * clique. Nunca NovoRegistro(): o BO recusa Inserir, porque esta tela nao cria
1693:     * usuario.
1694:     *
1695:     * Sem RETURN dentro do TRY (regra CLAUDE.md #1): o desfecho vai na flag
1696:     * loc_lGravou e o FECHO da tela fica DEPOIS do ENDTRY, porque THIS.Release()
1697:     * destroi o proprio objeto e nenhuma linha pode tocar THIS depois dele - por
1698:     * isso o tipo de abertura eh lido para uma LOCAL no inicio.
1699:     *
1700:     * PUBLIC: ligado por BINDEVENT ao Click de Buttons(1) (regra #3).
1701:     *--------------------------------------------------------------------------
1702:     PROCEDURE BtnConfirmarClick()
1703:         LOCAL loc_lGravou, loc_cTipo1, loc_cMensagem, loc_oErro
1704:         loc_lGravou = .F.
1705:         loc_cTipo1  = ALLTRIM(NVL(THIS.this_cTipo1, "1"))
1706: 
1707:         TRY
1708:             DO CASE
1709:                 CASE VARTYPE(THIS.this_oBusinessObject) != "O"
1710:                     MsgErro("Business Object de Mudar Senha n" + CHR(227) + "o est" + ;
1711:                         CHR(225) + " dispon" + CHR(237) + "vel.", THIS.Caption)
1712: 
1713:                 CASE !THIS.FormParaBO()
1714:                     *-- Erro TECNICO, ja exibido por FormParaBO. As caixas da
1715:                     *-- senha nova NAO sao limpas: nada chegou a ser validado nem
1716:                     *-- gravado, e apagar o que o usuario digitou neste caso seria
1717:                     *-- o defeito da regra CLAUDE.md #50.
1718:                     loc_lGravou = .F.
1719: 
1720:                 CASE !THIS.this_oBusinessObject.EditarRegistro()
1721:                     loc_cMensagem = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cMensagemErro, ""))
1722:                     MsgErro(IIF(EMPTY(loc_cMensagem), ;
1723:                         "N" + CHR(227) + "o foi poss" + CHR(237) + "vel entrar em modo de " + ;
1724:                         "altera" + CHR(231) + CHR(227) + "o.", loc_cMensagem), THIS.Caption)
1725: 
1726:                 OTHERWISE
1727:                     loc_lGravou = THIS.this_oBusinessObject.Salvar()
1728: 
1729:                     IF !loc_lGravou
1730:                         *-- A base exibe a falha em TODO caminho de recusa (regra
1731:                         *-- #20); este MsgErro so cobre o caminho em que ela, por
1732:                         *-- algum motivo, nao exibiu - e corresponde ao
1733:                         *-- "Erro de Processamento" do legado.
1734:                         IF !THIS.this_oBusinessObject.this_lErroExibido
1735:                             MsgErro("Erro de Processamento", THIS.Caption)
1736:                         ENDIF
1737: 
1738:                         THIS.TratarRecusaGravacao()
1739:                     ENDIF
1740:             ENDCASE
1741:         CATCH TO loc_oErro
1742:             loc_lGravou = .F.
1743:             MsgErro(loc_oErro.Message + CHR(13) + ;
1744:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1745:                 "Procedure: " + loc_oErro.Procedure, ;
1746:                 "Erro em Formsigmdsen.BtnConfirmarClick")
1747:         ENDTRY
1748: 
1749:         IF loc_lGravou
1750:             *-- Legado: If ThisForm.pcTipo1 == '2' / Set SysMenu On /
1751:             *-- Do SigMenFin.Prg - troca OBRIGATORIA no login, e so depois de
1752:             *-- gravada a senha o sistema abre o menu principal. O par
1753:             *-- "SET SYSMENU TO DEFAULT + CriarMenuPrincipal()" eh o equivalente
1754:             *-- do sistema novo (mesma transcricao de Formsigtosen): TO DEFAULT
1755:             *-- repoe os 7 pads nativos e ja faz o "Set SysMenu On" implicito, e
1756:             *-- CriarMenuPrincipal soma os pads da aplicacao.
1757:             IF loc_cTipo1 == "2"
1758:                 SET SYSMENU TO DEFAULT
1759:                 CriarMenuPrincipal()
1760:             ENDIF
1761: 
1762:             THIS.FecharDialogo()
1763:         ENDIF
1764:     ENDPROC
1765: 
1766:     *--------------------------------------------------------------------------
1767:     * BtnCancelarClick - SIGMDSEN.SAIDA.CANCELA.Click (Buttons(2), "Cancelar",
1768:     * Cancel = .T. - eh tambem o que o ESC aciona):
1769:     *
1770:     *   ThisForm.poDatamgr1.RollBack()
1771:     *   ThisForm.ENABLED = .F. / ThisForm.VISIBLE = .F. / ThisForm.RELEASE
1772:     *   If ThisForm.pcTipo1 == '2'
1773:     *       Do pEncerrar
1774:     *   EndIf
1775:     *
1776:     * ROLLBACK - o legado desfaz na conexao PRIVADA do form (poDataMgr1, criada no
1777:     * Init dele). Aqui a conexao eh o gnConnHandle COMPARTILHADO por toda a
1778:     * aplicacao, e um SQLROLLBACK nele descartaria tambem o trabalho em aberto de
1779:     * qualquer outra tela aberta na mesma sessao - estrago silencioso e
1780:     * irreversivel. Nao ha o que desfazer desta tela: Atualizar() abre, fecha e
1781:     * efetiva (ou desfaz) a propria transacao dentro de UM SQLEXEC atomico, e
1782:     * fracassando ja executa o proprio ROLLBACK. O que resta do RollBack legado eh
1783:     * o descarte do estado de edicao, que eh CancelarEdicao() no BO.
1784:     *
1785:     * ENCERRAMENTO no tipo '2' - "Do pEncerrar" encerra a aplicacao: a troca de
1786:     * senha era OBRIGATORIA e desistir dela significa nao entrar no sistema.
1787:     * pEncerrar NAO foi portada e NAO existe neste projeto (varrido em
1788:     * 2026-12-14: zero pencerrar.prg e zero PROCEDURE pEncerrar em projeto\app e
1789:     * em Framework), entao "DO pEncerrar" aqui estouraria em RUNTIME com
1790:     * "File 'pencerrar.prg' does not exist" (regra CLAUDE.md #13). O encerramento
1791:     * equivalente do sistema novo eh CLEAR EVENTS: o READ EVENTS de
1792:     * start\main.prg devolve o controle e main.prg segue para
1793:     * DesconectarBancoDados / LimparVariaveisPublicas / QUIT. Vai SEM a pergunta
1794:     * "Deseja realmente sair do sistema?" de SairSistema() - o legado nao
1795:     * pergunta, e perguntar aqui deixaria o usuario preso numa tela que ele
1796:     * acabou de cancelar.
1797:     *
1798:     * O fecho vem ANTES do encerramento, como no legado, e o tipo de abertura eh
1799:     * lido para uma LOCAL antes do Release(): depois dele nenhuma linha pode tocar
1800:     * THIS.
1801:     *
1802:     * PUBLIC: ligado por BINDEVENT ao Click de Buttons(2) (regra #3).
1803:     *--------------------------------------------------------------------------
1804:     PROCEDURE BtnCancelarClick()
1805:         LOCAL loc_cTipo1, loc_oErro
1806: 
1807:         loc_cTipo1 = ALLTRIM(NVL(THIS.this_cTipo1, "1"))
1808: 
1809:         TRY
1810:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
1811:                 THIS.this_oBusinessObject.CancelarEdicao()
1812:             ENDIF
1813:         CATCH TO loc_oErro
1814:             MsgErro(loc_oErro.Message + CHR(13) + ;
1815:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1816:                 "Procedure: " + loc_oErro.Procedure, ;
1817:                 "Erro em Formsigmdsen.BtnCancelarClick")
1818:         ENDTRY
1819: 
1820:         THIS.FecharDialogo()
1821: 
1822:         IF loc_cTipo1 == "2"
1823:             SET SYSMENU TO DEFAULT
1824:             CLEAR EVENTS
1825:         ENDIF
1826:     ENDPROC
1827: 
1828:     *--------------------------------------------------------------------------
1829:     * TratarRecusaGravacao - O que o legado faz na TELA quando o OK.Click recusa.
1830:     * O bloco aparece DUAS vezes no Click legado, identico (uma apos o DO CASE das
1831:     * quatro regras, outra apos a consulta ao historico de senhas):
1832:     *
1833:     *   With ThisForm.NSENHA2 / .value=space(10) / .refresh / endWith
1834:     *   With ThisForm.NSENHA1 / .value=space(10) / .refresh / .setfocus / endWith
1835:     *
1836:     * Escrito UMA vez aqui porque eh a mesma regra: os dois ramos de recusa do
1837:     * legado terminam no mesmo estado de tela. A LIMPEZA propriamente dita mora
1838:     * em LimparCampos (hook do FormBase), que eh a fonte unica do bloco
1839:     * "space(10) + refresh"; o que sobra neste metodo eh a parte que o legado NAO
1840:     * repete igual - o destino do foco.
1841:     *
1842:     * O FOCO segue this_cCampoFoco, que o BO preenche junto com a mensagem - fonte
1843:     * UNICA: quem decide a regra violada decide para onde o usuario volta. O
1844:     * legado so conhece NSENHA1 porque o OK.Click dele nao reconfere a senha
1845:     * atual; como FormParaBO reconfere (ver la), surgiu um desfecho a mais -
1846:     * "Senha incorreta", com this_cCampoFoco = "SENHA". Nesse caso o bloco da
1847:     * senha nova tem de ser RETRANCADO pelo FUNIL (regra CLAUDE.md #40), senao
1848:     * NSENHA1/NSENHA2 e o Confirmar ficariam habilitados sem senha conferida - e o
1849:     * SetFocus tem de ir para SENHA, nao para uma caixa que acabou de ser
1850:     * desabilitada.
1851:     *
1852:     * Cada SetFocus vai sob guarda de Enabled + Visible: SetFocus em controle
1853:     * desabilitado estoura em runtime.
1854:     *
1855:     * PUBLIC: chamado por BtnConfirmarClick e alcancavel pelo harness (regra #3).
1856:     *--------------------------------------------------------------------------
1857:     PROCEDURE TratarRecusaGravacao()
1858:         LOCAL loc_cFoco, loc_oErro
1859: 
1860:         TRY
1861:             loc_cFoco = ""
1862:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
1863:                 loc_cFoco = UPPER(ALLTRIM(NVL(THIS.this_oBusinessObject.this_cCampoFoco, "")))
1864:             ENDIF
1865: 
1866:             *-- Legado: NSENHA2 e NSENHA1 voltam a space(10) + refresh.
1867:             *-- Fonte UNICA em LimparCampos - o mesmo bloco aparece nos DOIS
1868:             *-- ramos de recusa do OK.Click legado.
1869:             THIS.LimparCampos()
1870: 
1871:             IF loc_cFoco == "SENHA"
1872:                 *-- A senha ATUAL deixou de conferir: retranca o trio pelo funil
1873:                 *-- e devolve o foco ao campo que precisa ser redigitado.
1874:                 THIS.AplicarEstadoSenhaConferida(.F.)
1875: 
1876:                 IF PEMSTATUS(THIS, "txt_4c_SENHA", 5)
1877:                     IF THIS.txt_4c_SENHA.Enabled AND THIS.txt_4c_SENHA.Visible
1878:                         THIS.txt_4c_SENHA.SetFocus()
1879:                     ENDIF
1880:                 ENDIF
1881:             ELSE
1882:                 *-- Legado: .setfocus em NSENHA1
1883:                 IF PEMSTATUS(THIS, "txt_4c_NSENHA1", 5)
1884:                     IF THIS.txt_4c_NSENHA1.Enabled AND THIS.txt_4c_NSENHA1.Visible
1885:                         THIS.txt_4c_NSENHA1.SetFocus()
1886:                     ENDIF
1887:                 ENDIF
1888:             ENDIF
1889:         CATCH TO loc_oErro
1890:             MsgErro(loc_oErro.Message + CHR(13) + ;
1891:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1892:                 "Procedure: " + loc_oErro.Procedure, ;
1893:                 "Erro em Formsigmdsen.TratarRecusaGravacao")
1894:         ENDTRY
1895:     ENDPROC
1896: 
1897:     *--------------------------------------------------------------------------
1898:     * FecharDialogo - O fecho que o legado repete nos TRES Click de SAIDA:
1899:     *
1900:     *   ThisForm.ENABLED = .F. / ThisForm.VISIBLE = .F. / ThisForm.RELEASE
1901:     *
1902:     * Release() e nao Hide(): o chamador deste dialogo nao le propriedade nenhuma
1903:     * depois do Show() - no tipo '2' eh o PROPRIO form que abre o menu principal -
1904:     * entao nao ha estado a preservar e destruir eh o que o legado faz. (Hide()
1905:     * seria obrigatorio no caso oposto, de dialogo que DEVOLVE valor ao pai.)
1906:     *
1907:     * Metodo unico porque os dois handlers terminam nele, e porque quem o chama
1908:     * tem de saber que NENHUMA linha pode tocar THIS depois - por isso os dois
1909:     * leem this_cTipo1 para uma LOCAL antes de chamar.
1910:     *
1911:     * PUBLIC: chamado pelos dois handlers e alcancavel pelo harness (regra #3).
1912:     *--------------------------------------------------------------------------
1913:     PROCEDURE FecharDialogo()
1914:         THIS.Enabled = .F.
1915:         THIS.Visible = .F.
1916:         THIS.Release()
1917:     ENDPROC
1918: 
1919:     *--------------------------------------------------------------------------
1920:     * Destroy - Nenhum cursor eh aberto diretamente pelo FORM (os cursores
1921:     * desta tela - cursor_4c_Usuario/cursor_4c_Param/cursor_4c_HistSenha -
1922:     * pertencem ao sigmdsenBO e sao dele a responsabilidade de fechar). A
1923:     * restauracao de menu apos form modal (regra "menu encolhe", Erro58) ja
1924:     * esta em FormBase.Destroy() - DODEFAULT() tem de ser a ULTIMA linha para
1925:     * ela rodar.
1926:     *--------------------------------------------------------------------------
1927:     PROCEDURE Destroy()
1928:         DODEFAULT()
1929:     ENDPROC
1930: 
1931: ENDDEFINE
1932: 
1933: 
1934: *==============================================================================
1935: * TextBoxNovaSenhaSigmdsen_4c - as DUAS caixas da senha nova (NSENHA1 e NSENHA2)
1936: *
1937: * Hospeda o unico evento que o legado poe nesses campos, e ele eh so o retorno:
1938: *
1939: *     SIGMDSEN.NSENHA1.When -> Return (RETORNO)
1940: *     SIGMDSEN.NSENHA2.When -> Return (RETORNO)
1941: *
1942: * UMA classe serve aos DOIS campos porque as duas PROCEDURE When do dump sao
1943: * identicas linha a linha (conferido em tasks\task866\
1944: * sigmdsen_form_codigo_fonte.txt, registros 10 e 11): mesma regra, escrita uma
1945: * vez. Criar uma segunda subclasse so para o NSENHA2 seria duplicacao sem
1946: * diferenca de comportamento - no sibling FormSigOpCts ha duas porque la a
1947: * segunda caixa tem um Valid a mais, o que nao acontece aqui.
1948: *
1949: * Evento cujo RETORNO eh o mecanismo nao pode ser ligado por BINDEVENT: o VFP9
1950: * descarta o valor devolvido pelo delegate, e o .F. que impede o foco de ENTRAR
1951: * no campo viraria no-op silencioso - as caixas aceitariam digitacao sem a senha
1952: * atual ter sido provada. Embutir na subclasse eh o padrao canonico para esse
1953: * caso (regra CLAUDE.md #46; referencias FormSigOpCts.TextBoxSenhaNovaSigOpCts_4c
1954: * e FormSigOpCrd.TextBoxFaixaSigOpCrd_4c).
1955: *
1956: * A classe NAO decide nada: despacha para o metodo PUBLIC do form, onde a regra
1957: * do legado esta transcrita - a logica fica em UM lugar e alcancavel pelo
1958: * harness. O PEMSTATUS antes da chamada cobre o reaproveitamento da classe num
1959: * form que nao tenha o metodo: ali o When vira no-op em vez de estourar
1960: * "Property ... is not found".
1961: *
1962: * When nao recebe parametro (ao contrario de KeyPress, regra #3), por isso a
1963: * assinatura eh vazia.
1964: *==============================================================================
1965: DEFINE CLASS TextBoxNovaSenhaSigmdsen_4c AS TextBox
1966: 
1967:     FUNCTION When()
1968:         IF PEMSTATUS(THISFORM, "ValidarEntradaNovaSenha", 5)
1969:             RETURN THISFORM.ValidarEntradaNovaSenha()
1970:         ENDIF
1971: 
1972:         RETURN .T.
1973:     ENDFUNC
1974: 
1975: ENDDEFINE

