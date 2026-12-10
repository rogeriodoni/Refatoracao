# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (13)
- [BUSCA-CURSOR] CREATEOBJECT('FormBuscaAuxiliar') sem parametros mas NAO define this_cCursorDestino. No Modo 2 (sem params), DEVE definir this_cCursorDestino com o cursor local pre-existente ANTES de chamar Show().
- [METODO-INEXISTENTE] Metodo 'THIS.this_cGrupoPadraoVendedores()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.Value()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ValidarParametros()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.CarregarParametrosSistema()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.Width()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ConexaoAtiva()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterUsuarioLogado()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterFiltroAcessoEmpresa()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterFiltroAcessoMovimento()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.MontarSQLVendedores()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterNumeroInformado()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ValidarCamposObrigatorios()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSIGMDVND.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (2566 linhas total):

*-- Linhas 28 a 556:
28: * par Page1=Lista / Page2=Dados a construir, e nenhum PageFrame eh criado:
29: * inventar um violaria o PILAR 1 e a regra "NUNCA inventar o que o legado nao
30: * tem". A estrutura base desta fase eh o cabecalho (cnt_4c_Sombra), a classe
31: * sobre FormBase, o Init/InicializarForm/Destroy e a instanciacao do BO.
32: *
33: * ENTREGUE NA FASE 3/8:
34: *   - DEFINE CLASS sobre FormBase com as propriedades visuais do legado
35: *   - Init()                    -> titulo + modo da janela, delega ao FormBase
36: *   - ValidarParametros()       -> guarda de conexao do Init legado
37: *   - InicializarForm()         -> fundo, BO, cabecalho, parametros do sistema
38: *   - CarregarParametrosSistema -> SigCdPam.grpadvens (recusa do Init legado)
39: *   - ConfigurarLayout()        -> orquestra as regioes da tela
40: *   - ConfigurarCabecalho()     -> cnt_4c_Sombra + os dois labels do titulo
41: *   - TornarControlesVisiveis() -> AddObject nasce com Visible = .F.
42: *   - Destroy()                 -> fecha cursores, libera o BO, DODEFAULT()
43: *
44: * ENTREGUE NA FASE 4/8:
45: *   - ConfigurarBotoes()      -> cmg_4c_Botoes (CommandGroup, ButtonCount=2):
46: *     Buttons(1) = Processar (Command2 do dump, Left=5, a esquerda) e
47: *     Buttons(2) = Cancelar (Command1 do dump, Left=80, a direita) - a
48: *     ORDEM no dump eh essa, nao a ordem dos registros Command1/Command2
49: *     (mesmo padrao do form irmao FormSIGMDVLR/SIGMDSTS, regra #31).
50: *   - ConfigurarBtnCarregar() -> cmd_4c_BtnCarregar, botao avulso "..."
51: *     (classe fwbtnp no legado - sem .Picture: nem o SCX nem a classe
52: *     declaram um, e inventar nome de icone viola a regra #25).
53: *
54: * ENTREGUE NESTA FASE (5/8) - TODOS os controles restantes do dump:
55: *   - ConfigurarMolduras()      -> shp_4c_Shape1 / Shape3 / Shape4 / Shape2,
56: *     as 4 molduras (Shape transparente, so a linha de borda).
57: *   - ConfigurarCampos()        -> os 5 Labels (lbl_4c_Say1 "Movimentacao :",
58: *     lbl_4c_Label1 "Antigo", lbl_4c_Label2 "Novo", lbl_4c_Label3 e
59: *     lbl_4c_Label5 "Vendedor :") e os 5 TextBox (txt_4c_Dopes, txt_4c_Emps,
60: *     txt_4c_Numes, txt_4c_VndAnt somente-leitura, txt_4c_VndNew).
61: *   - AplicarOrdemTabulacao()   -> TabIndex de todos os filhos diretos, num
62: *     unico passe ascendente apos TODOS os AddObject, com os valores
63: *     EFETIVOS medidos no VFP9 (ver o cabecalho do metodo).
64: *   - ConfigurarLayout()        -> reordenado para a ordem dos REGISTROS do
65: *     SCX (= z-order do legado), porque btnCarregar fica DENTRO do
66: *     retangulo de Shape1 e precisa nascer DEPOIS da moldura.
67: *
68: *   Esta fase entrega os 10 controles de dados de uma vez (nao "a primeira
69: *   metade"): a tela tem 17 controles no total e dividir a lista deixaria
70: *   labels sem o campo que rotulam - o que impediria conferir sobreposicao
71: *   (regras #23/#28) e fecharia a fase com a tela incompleta.
72: *
73: *   Nenhum evento eh ligado na Fase 5: BINDEVENT/Valid/InteractiveChange e os
74: *   Click (Processar/Cancelar/Carregar) ficaram para as Fases 6 a 8.
75: *
76: * ENTREGUE NESTA FASE (6/8) - os TRES lookups que o dump do legado valida
77: * no Valid de campo (fAcessoEmpresa/fAcessoMovmto/consulta a SigCdCli), via
78: * BINDEVENT LostFocus (regra #47: Valid roda ao SAIR do campo) + KeyPress
79: * F4 (regra: teste da tecla obrigatorio, senao o picker abriria a cada
80: * caractere digitado):
81: *
82: *   - ConfigurarEventos()        -> liga os tres pares LostFocus/KeyPress,
83: *     chamado por ULTIMO em ConfigurarLayout() (depois de TODOS os
84: *     AddObject - BINDEVENT resolve o delegate no momento do bind).
85: *   - ConexaoAtiva() / ObterUsuarioLogado() -> guardas compartilhadas pelos
86: *     tres lookups (equivalentes a checar poDataMgr e ao PUBLIC "Usuar" do
87: *     legado, que no sistema novo eh gc_4c_UsuarioLogado).
88: *   - SIGMDVND.getEmps.Valid = fAcessoEmpresa(Usuar, 'C', This.Value, This):
89: *     ValidarEmpsLostFocus() + EmpsKeyPress() + AbrirLookupEmps() +
90: *     ObterFiltroAcessoEmpresa() - fAcessoEmpresa NAO foi portada; a
91: *     substituicao canonica (igual ao form irmao FormSIGMDVLR) eh consulta
92: *     exata em SigCdEmp (Cemps) + FormBuscaAuxiliar sobre o MESMO universo
93: *     filtrado por acesso que Framework\sigacess.PRG:732 monta.
94: *   - SIGMDVND.getDopes.Valid = fAcessoMovmto(Usuar, This.Value, This):
95: *     ValidarDopesLostFocus() + DopesKeyPress() + AbrirLookupDopes() +
96: *     ObterFiltroAcessoMovimento() - mesma substituicao, universo em
97: *     SigCdOpe (Dopes, tabela SINGLE-COLUMN - regra "sigcdope_single_
98: *     column": NAO existe descrs/descrs nela), filtrado pelo
99: *     Framework\sigacess.PRG:508.
100: *   - SIGMDVND.getVndNew.Valid (consulta propria, sem funcao global):
101: *     ValidarVndNewLostFocus() + VndNewKeyPress() +
102: *     AbrirLookupVendedorNovo() + MontarSQLVendedores() - TRANSCRICAO
103: *     LITERAL (regra #17) do SELECT + INNER JOIN SigCdGcr + subconsulta de
104: *     acesso por Job em SigCdAcJ que o dump declara, incluindo o filtro
105: *     THIS.this_cGrupoPadraoVendedores (SigCdPam.grpadvens, carregado na
106: *     Fase 3 por CarregarParametrosSistema). O legado usa This.Value (o
107: *     PROPRIO codigo em validacao) no "d.Usuars = ..." - nao o usuario
108: *     logado - e isso e TRANSCRITO como esta, sem "corrigir" para Usuar.
109: *     Sem picker generico (par_cTabela): a consulta tem JOIN, entao o
110: *     lookup usa a API manual do FormBuscaAuxiliar (CREATEOBJECT sem
111: *     parametros + DefinirCursor + Mostrar - regra #37 fallback manual),
112: *     reproduzindo as 5 colunas do fwbuscaint legado (Iclis/Rclis/grupos/
113: *     Cpfs/Situas).
114: *
115: *   Universo vazio (0 vendedores no grupo padrao, ou nenhuma empresa/
116: *   operacao liberada) NAO eh erro: o campo digitado NUNCA eh apagado nem
117: *   avisado - so o picker abre (regra #50), igual ao legado (Seek +
118: *   fwBuscaSel/fwbuscaint, sem MessageBox).
119: *
120: * ENTREGUE NESTA FASE (7/8) - os eventos principais dos BOTOES, isto eh o
121: * Click dos TRES botoes que o legado tem (nao existem Incluir / Alterar /
122: * Visualizar / Excluir: o SCX herda de "form" generico, nao de frmcadastro,
123: * e nao ha barra CRUD nenhuma a portar - inventa-la violaria o PILAR 1):
124: *
125: *   - ConfigurarEventos()        -> + os tres BINDEVENT de "Click"
126: *     (cmd_4c_BtnCarregar e cmg_4c_Botoes.Buttons(1)/Buttons(2)).
127: *   - ValidarCamposObrigatorios() -> FUNIL com as TRES validacoes que o
128: *     legado repete identicas no topo de btnCarregar.Click e de
129: *     btnConfirmar.Click (Empresa / Operacao / Codigo + SetFocus no campo
130: *     que faltou).
131: *   - ObterNumeroInformado()     -> getNumes como NUMERICO, tolerando
132: *     Caractere (erro 11 do VFP9 em ALLTRIM/aritmetica de tipo trocado).
133: *   - AvisarMovimentoNaoLocalizado() -> a mensagem do legado para chave
134: *     EmpDopNums sem cabecalho, com o detalhe tecnico do BO anexado quando
135: *     a falha NAO foi "nao localizada" (regra #9).
136: *   - LimparCampos()             -> os cinco campos do reset legado, mais as
137: *     guardas de lookup e o estado do BO (o form NAO fecha entre uma troca e
138: *     outra, ao contrario do legado modal de um registro). PROTECTED: eh o
139: *     ponto de extensao de mesmo nome da FormBase, e PROTECTED na base vale
140: *     para a subclasse (regra #51) - so os handlers desta classe o chamam.
141: *   - BtnCarregarClick()         -> botao "...": localiza a movimentacao pela
142: *     chave POSICIONAL (BO.BuscarMovimento) e joga SigMvCab.vends em
143: *     txt_4c_VndAnt.
144: *   - BtnProcessarClick()        -> validacoes + confirmacao + log + UPDATE
145: *     de SigMvCab.vends + auditoria + commit/rollback (BO.Atualizar) +
146: *     mensagens e reset do legado.
147: *   - BtnCancelarClick()         -> THIS.Release() (ThisForm.Release legado);
148: *     Cancel = .T. no Buttons(2) faz o ESC cair aqui.
149: *
150: *   DIVERGENCIA DELIBERADA (documentada em BtnProcessarClick): o legado
151: *   dispara o UPDATE sem conferir se a chave existe, e um UPDATE que afeta
152: *   ZERO linha devolve sucesso - quem clicasse em Processar sem usar o "..."
153: *   veria "Gravacao Realizada." sem nada gravado. Aqui a movimentacao eh
154: *   localizada antes, com a MESMA consulta e a MESMA mensagem do proprio
155: *   botao "..." do legado.
156: *
157: * ENTREGUE NESTA FASE (8/8) - os eventos AUXILIARES que faltavam e a
158: * consolidacao final do arquivo:
159: *
160: *   - ConfigurarEventos()        -> + os TRES BINDEVENT de
161: *     "InteractiveChange" (txt_4c_Emps / txt_4c_Dopes / txt_4c_Numes).
162: *   - EmpsInteractiveChange()    -> SIGMDVND.getEmps.InteractiveChange:
163: *     limpa Operacao + Numero + Antigo + Novo.
164: *   - DopesInteractiveChange()   -> SIGMDVND.getDopes.InteractiveChange:
165: *     limpa Numero + Antigo + Novo.
166: *   - NumesInteractiveChange()   -> SIGMDVND.getNumes.InteractiveChange:
167: *     limpa Antigo + Novo.
168: *     Os tres sao a CASCATA de invalidacao do legado: mexer num campo da
169: *     chave desmancha tudo o que dependia dele. Junto com os campos, cada
170: *     um invalida o estado que o legado NAO tinha de invalidar porque nao
171: *     existia - as guardas "valor nao mudou" dos lookups (sem isso,
172: *     redigitar o MESMO codigo depois da limpeza nao revalidaria nada) e a
173: *     movimentacao JA localizada no BO (sem isso, this_cEmpDopNums ficaria
174: *     apontando para a chave antiga).
175: *   - InvalidarMovimentoLocalizado() -> funil dessa invalidacao de estado,
176: *     chamado pelos tres handlers e pelo LimparCampos (a regra eh uma so,
177: *     entao mora num lugar so).
178: *   - Activate()                 -> o ".getEmps.SetFocus" do FINAL do Init
179: *     legado. NAO pode ficar no Init/InicializarForm: ali o form ainda nao
180: *     foi exibido e SetFocus em controle de janela nao visivel estoura.
181: *     Guardado por this_lFocoInicialAplicado para rodar UMA vez: Activate
182: *     dispara tambem quando o FormBuscaAuxiliar MODAL dos lookups fecha, e
183: *     sem a guarda o foco seria roubado de volta para a Empresa no meio do
184: *     preenchimento.
185: *   - FormParaBO()               -> os 4 campos digitaveis da tela para as
186: *     properties do BO (Empresa / Operacao / Numero / Vendedor Novo) mais o
187: *     grupo padrao de vendedores. PROTECTED: eh o ponto de extensao de
188: *     mesmo nome da FormBase, e PROTECTED na base vale para a subclasse
189: *     (regra #51) - so os metodos desta classe o chamam.
190: *   - BOParaForm()               -> o sentido inverso, e SO do campo que o
191: *     legado de fato copia do cursor para a tela (getVndAnt = LocalMvCab.
192: *     Vends). NAO reescreve Empresa/Operacao/Numero/Novo: eles sao a
193: *     ENTRADA do usuario e um funil de recarga que os sobrescrevesse
194: *     apagaria a digitacao em curso.
195: *   - CarregarDadosMovimento()   -> FUNIL de carga: FormParaBO ->
196: *     BO.BuscarMovimento (chave POSICIONAL de 29 chars) -> BOParaForm. Os
197: *     DOIS botoes que precisam do movimento localizado ("..." e
198: *     "Processar") passam por aqui, em vez de repetir o bloco - duplicar
199: *     faria um dos dois ficar para tras na primeira manutencao.
200: *   - BtnCarregarClick() / BtnProcessarClick() -> reescritos sobre o funil.
201: *
202: * O QUE NAO FOI CRIADO, E POR QUE (regra "NUNCA inventar o que o legado
203: * nao tem" / PILAR 1):
204: *   - CarregarLista() / AjustarBotoesPorModo() / HabilitarCampos(): sao
205: *     convencao de form CRUD (frmcadastro). Este SCX herda de "form"
206: *     GENERICO, nao tem Grid nem PageFrame (logo nao existe lista para
207: *     popular), nao tem barra Incluir/Alterar/Visualizar/Excluir nem
208: *     pcEscolha (logo nao existe modo para ajustar botao) e nao tem modo de
209: *     edicao com campos que alternem entre habilitado e desabilitado - os
210: *     quatro campos de entrada ficam sempre digitaveis e o quinto
211: *     (txt_4c_VndAnt) sempre somente-leitura, exatamente como o
212: *     "PROCEDURE When / Return .F." do legado. Criar os tres metodos
213: *     exigiria inventar lista, modo e barra CRUD, ou deixar metodo vazio -
214: *     proibido pela regra de completude.
215: *   - BtnSalvarClick() / BtnBuscarClick() / BtnEncerrarClick(): o legado
216: *     tem TRES botoes e eles ja estao entregues com o nome do proprio
217: *     legado - btnConfirmar "Processar" (BtnProcessarClick, que eh o botao
218: *     de ACAO/gravacao desta tela), btnSair "Cancelar" (BtnCancelarClick,
219: *     tambem acionado pelo ESC via Cancel = .T.) e btnCarregar "..."
220: *     (BtnCarregarClick). Nao ha quarto botao a portar.
221: *
222: * INTEGRACAO (fora deste arquivo): a classe eh carregada sob demanda por
223: * GarantirClasse("FormSIGMDVND"), que le start\indice_classes.txt - por
224: * isso config.prg NAO recebe SET PROCEDURE de Form/BO, e o item de menu
225: * (popMovimentos) chama GarantirClasse antes do CREATEOBJECT.
226: 
227: *
228: * NOTAS DE MIGRACAO
229: * -----------------
230: * 1) PROCEDURE Load do legado (chamada a fConfigGeral) NAO eh portada:
231: *    fConfigGeral era funcao GLOBAL de inicializacao da aplicacao legado
232: *    (sig.prg / SIGFUNCS.PRG, ausente do acervo) e na arquitetura nova esse
233: *    papel ja esta distribuido em config.prg / main.prg / nos BOs. O wrapper
234: *    projeto\app\utils\fconfiggeral.prg existe APENAS para o p-code dos VCX
235: *    legado - codigo NOSSO nunca chama fConfigGeral.
236: *
237: * 2) WindowType = 1 (modal), NAO o 0 implicito do baseclass "form" do SCX: o
238: *    menu abre a tela com CREATEOBJECT + variavel LOCAL + Show(); com
239: *    WindowType = 0 o Show() retorna na hora, a ultima referencia cai e o
240: *    dialogo pisca e some, sem erro e sem log.
241: *
242: * 3) Closable NAO eh declarado: o dump do SCX nao o declara, e TitleBar = 0 /
243: *    ControlBox = .F. nao implicam Closable = .F. - inventa-lo tiraria o
244: *    Alt+F4, que aqui eh caminho legitimo de desistir sem gravar.
245: *
246: * 4) cntSombra do legado declara Width = 800 contra Form.Width = 718, e seus
247: *    labels Width = 769: artefato do Form Designer (container desenhado mais
248: *    largo que a janela). Transcrever o literal RECORTARIA o titulo - usa-se
249: *    THIS.Width no container e THIS.Width - 20 nos labels.
250: *
251: * 5) A guarda de conexao do Init legado (poDataMgr.pnIdconn > 0) vive em
252: *    ValidarParametros(), com bypass para gb_4c_ModoTeste / gb_4c_ValidandoUI:
253: *    o harness de teste define gnConnHandle = 0 de proposito, e condicionar a
254: *    criacao do BO ao handle reprovaria sempre o teste de instanciacao.
255: *==============================================================================
256: 
257: DEFINE CLASS FormSIGMDVND AS FormBase
258: 
259:     *--------------------------------------------------------------------------
260:     * Propriedades visuais - transcritas do dump do SCX legado (SECAO 2):
261:     *   Height = 195 / Width = 718 / BorderStyle = 2 / AutoCenter = .T.
262:     *   ControlBox = .F. / MaxButton = .F. / MinButton = .F. / TitleBar = 0
263:     *   ContinuousScroll = .F. / Caption = "Muda Vendedor"
264:     * WindowType / ShowWindow sao o canonico do sistema novo (nota 2 acima).
265:     *--------------------------------------------------------------------------
266:     this_cMensagemErro = ""
267:     Width            = 718
268:     Height           = 195
269:     BorderStyle      = 2
270:     AutoCenter       = .T.
271:     ControlBox       = .F.
272:     MaxButton        = .F.
273:     MinButton        = .F.
274:     TitleBar         = 0
275:     ContinuousScroll = .F.
276:     ShowWindow       = 1
277:     WindowType       = 1
278:     Caption          = "Muda Vendedor"
279:     Name             = "FormSIGMDVND"
280: 
281:     *--------------------------------------------------------------------------
282:     * Estado proprio da tela
283:     *--------------------------------------------------------------------------
284:     this_cGrupoPadraoVendedores = ""   && SigCdPam.grpadvens - filtro do lookup de vendedor
285: 
286:     *-- Guardas de REENTRANCIA dos lookups (Fase 6): o FormBuscaAuxiliar eh
287:     *-- MODAL, o Show() tira e devolve o foco e com isso redispara o proprio
288:     *-- LostFocus que abriu o picker - sem a flag, dois dialogos empilhados
289:     *-- (regra #37/#47). Uma por campo, para o picker de um nao bloquear o
290:     *-- do outro.
291:     this_lEmLookupEmps   = .F.
292:     this_lEmLookupDopes  = .F.
293:     this_lEmLookupVndNew = .F.
294: 
295:     *-- Guardas de "valor nao mudou": LostFocus dispara SEMPRE que o campo
296:     *-- perde o foco, enquanto o Valid do legado so roda quando o conteudo
297:     *-- mudou. Sem isso, sair de um campo ja conferido reconsultaria o banco
298:     *-- (e reabriria o picker) a cada passagem.
299:     this_cUltimoEmpsValidado   = ""
300:     this_cUltimoDopesValidado  = ""
301:     this_cUltimoVndNewValidado = ""
302: 
303:     *-- Guarda do foco inicial (Fase 8). O legado termina o Init com
304:     *-- ".getEmps.SetFocus", mas Activate dispara TAMBEM quando o
305:     *-- FormBuscaAuxiliar MODAL de um lookup fecha e devolve o foco a esta
306:     *-- tela - sem a guarda, o foco voltaria para a Empresa no meio do
307:     *-- preenchimento, a cada picker dispensado.
308:     this_lFocoInicialAplicado = .F.
309: 
310:     *==========================================================================
311:     PROCEDURE Init()
312:     *==========================================================================
313:     * Legado (SIGMDVND.Init): ecoa o Caption nos dois labels do cabecalho,
314:     * valida a conexao, registra o cursor de SigMvHst, limpa os cinco campos e
315:     * poe o foco na Empresa. Aqui o Init apenas prepara o titulo e o modo da
316:     * janela - FormBase.Init() chama InicializarForm(), onde o resto acontece.
317:     *==========================================================================
318:         THIS.this_cTituloForm = "Muda Vendedor"
319: 
320:         *-- Modal em producao; modeless sob teste/validacao de UI para nao
321:         *-- travar o pipeline no Show() bloqueante.
322:         IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
323:            (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
324:             THIS.WindowType = 0
325:         ENDIF
326: 
327:         RETURN DODEFAULT()
328:     ENDPROC
329: 
330:     *==========================================================================
331:     FUNCTION ValidarParametros()
332:     *==========================================================================
333:     * Guarda de conexao do Init legado:
334:     *
335:     *   If (.poDataMgr.pnIdconn > 0) ... Else
336:     *       =Messagebox([Impossivel Efetuar Conexao Com o Servidor de Banco de
337:     *                    Dados...], 0+48, [CreateObject])
338:     *       Return .f.
339:     *
340:     * Metodo PUBLIC de proposito (regra #3): o harness de teste automatizado
341:     * chama metodos do form de FORA da classe. O bypass no topo eh obrigatorio
342:     * porque TesteAutomatico.prg define gnConnHandle = 0 como sentinela - sem
343:     * ele o teste de instanciacao reprovaria sempre.
344:     *==========================================================================
345:         LOCAL loc_lValido
346:         loc_lValido = .T.
347: 
348:         IF TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
349:             RETURN .T.
350:         ENDIF
351:         IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
352:             RETURN .T.
353:         ENDIF
354: 
355:         DO CASE
356:             CASE TYPE("gnConnHandle") != "N"
357:                 MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
358:                         "o Com o Servidor de Banco de Dados...", "CreateObject")
359:                 loc_lValido = .F.
360:             CASE gnConnHandle <= 0
361:                 MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
362:                         "o Com o Servidor de Banco de Dados...", "CreateObject")
363:                 loc_lValido = .F.
364:         ENDCASE
365: 
366:         RETURN loc_lValido
367:     ENDFUNC
368: 
369:     *==========================================================================
370:     PROTECTED PROCEDURE InicializarForm()
371:     *==========================================================================
372:     * Chamado por FormBase.Init(). Devolve .T. somente quando a tela pode ser
373:     * usada - as duas recusas do Init legado (sem conexao, grupo padrao de
374:     * vendedores nao configurado) devolvem .F. e a tela nao abre, como no
375:     * legado, em vez de abrir vazia.
376:     *
377:     * O RETURN de guarda fica FORA do TRY/CATCH (regra #1).
378:     *==========================================================================
379:         LOCAL loc_lSucesso, loc_oErro
380:         loc_lSucesso = .F.
381: 
382:         IF !THIS.ValidarParametros()
383:             THIS.this_cMensagemErro = "Imposs" + CHR(237) + "vel Efetuar Conex" + ;
384:                 CHR(227) + "o Com o Servidor de Banco de Dados..."
385:             RETURN .F.
386:         ENDIF
387: 
388:         TRY
389:             *-- Fundo do form (legado: Picture = ..\framework\imagens\new_background.jpg)
390:             THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
391: 
392:             THIS.this_oBusinessObject = CREATEOBJECT("SIGMDVNDBO")
393: 
394:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
395:                 THIS.this_cMensagemErro = "Falha ao criar SIGMDVNDBO. VARTYPE retornou: " + ;
396:                     VARTYPE(THIS.this_oBusinessObject)
397:                 MsgErro(THIS.this_cMensagemErro, "Erro em FormSIGMDVND.InicializarForm")
398:             ELSE
399:                 *-- Compor o layout flat (sem PageFrame - o legado nao tem)
400:                 THIS.ConfigurarLayout()
401: 
402:                 *-- Ecoar o Caption nos labels do cabecalho, como o legado faz
403:                 *-- (ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption)
404:                 THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
405:                 THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption
406: 
407:                 *-- AddObject cria todo controle com Visible = .F.
408:                 THIS.TornarControlesVisiveis()
409: 
410:                 *-- Grupo padrao de vendedores (SigCdPam.grpadvens): o legado
411:                 *-- recusa a tela quando o parametro nao esta configurado,
412:                 *-- porque sem ele o lookup do vendedor novo nao tem universo.
413:                 loc_lSucesso = THIS.CarregarParametrosSistema()
414:             ENDIF
415:         CATCH TO loc_oErro
416:             THIS.this_cMensagemErro = loc_oErro.Message
417:             MsgErro(loc_oErro.Message + CHR(13) + ;
418:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
419:                     "Procedure: " + loc_oErro.Procedure, ;
420:                     "Erro em FormSIGMDVND.InicializarForm")
421:             loc_lSucesso = .F.
422:         ENDTRY
423: 
424:         RETURN loc_lSucesso
425:     ENDPROC
426: 
427:     *==========================================================================
428:     FUNCTION CarregarParametrosSistema()
429:     *==========================================================================
430:     * Equivalente ao trecho final do Init legado:
431:     *
432:     *   ThisForm.poDataMgr.CursorQuery([SigCdPam],[LocalPam],.f.,.f.,[GrPadVens])
433:     *   If Not Used([LocalPam])
434:     *       =MessageBox([Favor Reinicializar o Processo!!!], 16, ...)
435:     *       Return .f.
436:     *   EndIf
437:     *   Go Top In LocalPam
438:     *   If Empty(LocalPam.GrPadVens)
439:     *       =MessageBox([O Grupo Padrao de Vendedores Nao Esta Configurado Nos
440:     *                    Parametros do Sistema. Configure Antes de Prosseguir],
441:     *                   0+48, [Configuracao Incorreta])
442:     *       Return .f.
443:     *   EndIf
444:     *
445:     * O SELECT propriamente dito mora no BO (SIGMDVNDBO.CarregarParametros);
446:     * aqui ficam a decisao de abrir ou nao a tela e as duas mensagens, com os
447:     * textos do legado. Metodo PUBLIC porque o harness chama de fora.
448:     *==========================================================================
449:         LOCAL loc_lSucesso
450:         loc_lSucesso = .F.
451: 
452:         *-- Sem conexao real (teste automatizado / validacao de UI) nao ha
453:         *-- parametro a ler: a tela pode ser montada e inspecionada.
454:         IF (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
455:            (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)
456:             RETURN .T.
457:         ENDIF
458: 
459:         IF THIS.this_oBusinessObject.CarregarParametros()
460:             THIS.this_cGrupoPadraoVendedores = ;
461:                 THIS.this_oBusinessObject.this_cGrupoPadraoVendedores
462: 
463:             IF EMPTY(ALLTRIM(THIS.this_cGrupoPadraoVendedores))
464:                 THIS.this_cMensagemErro = "O Grupo Padr" + CHR(227) + "o de Vendedores N" + ;
465:                     CHR(227) + "o Est" + CHR(225) + " Configurado Nos Par" + CHR(226) + ;
466:                     "metros do Sistema."
467:                 MsgAviso("O Grupo Padr" + CHR(227) + "o de Vendedores N" + CHR(227) + ;
468:                          "o Est" + CHR(225) + " Configurado Nos" + CHR(13) + ;
469:                          "Par" + CHR(226) + "metros do Sistema. Configure Antes de Prosseguir", ;
470:                          "Configura" + CHR(231) + CHR(227) + "o Incorreta")
471:             ELSE
472:                 loc_lSucesso = .T.
473:             ENDIF
474:         ELSE
475:             THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!!"
476:             MsgErro("Favor Reinicializar o Processo!!!", ;
477:                     "Falha na Conex" + CHR(227) + "o (SigCdPam)")
478:         ENDIF
479: 
480:         RETURN loc_lSucesso
481:     ENDFUNC
482: 
483:     *==========================================================================
484:     PROTECTED PROCEDURE ConfigurarLayout()
485:     *==========================================================================
486:     * Orquestra as regioes da tela. Layout FLAT: o legado SIGMDVND nao usa
487:     * PageFrame - os controles ficam diretamente sobre o Form, abaixo do
488:     * cabecalho.
489:     *
490:     * A ORDEM das chamadas reproduz a ordem dos REGISTROS do SCX, que eh a
491:     * ordem de z-order do legado (SECAO 1 do dump): cntSombra -> as 4 Shapes
492:     * -> cntBotoes -> Say1/campos/Labels -> btnCarregar por ULTIMO. Isso
493:     * importa aqui: btnCarregar (Top=92 Left=385 H=24 W=34) fica DENTRO do
494:     * retangulo de Shape1 (Top=89 Left=24 H=31 W=399), e criar a moldura
495:     * depois do botao a poria por cima dele; cada rotulo tambem precisa
496:     * nascer antes do campo que rotula (regra #23).
497:     *
498:     * AplicarOrdemTabulacao() vem por ULTIMO de proposito: o VFP9 clampa cada
499:     * TabIndex ao numero de controles ja existentes, entao a sequencia so
500:     * fecha depois de TODOS os AddObject (ver o cabecalho daquele metodo).
501:     *
502:     * ConfigurarEventos() (Fase 6) fecha a lista: BINDEVENT resolve o
503:     * delegate no momento do bind, e ligar antes de o controle existir
504:     * estoura ali mesmo - por isso vem depois de TODOS os AddObject.
505:     *==========================================================================
506:         THIS.ConfigurarCabecalho()
507:         THIS.ConfigurarMolduras()
508:         THIS.ConfigurarBotoes()
509:         THIS.ConfigurarCampos()
510:         THIS.ConfigurarBtnCarregar()
511:         THIS.AplicarOrdemTabulacao()
512:         THIS.ConfigurarEventos()
513:     ENDPROC
514: 
515:     *==========================================================================
516:     PROTECTED PROCEDURE ConfigurarCabecalho()
517:     *==========================================================================
518:     * Replica cntSombra / lblSombra / lblTitulo do SCX legado: faixa cinza
519:     * RGB(100,100,100) de 80px no topo, com o titulo escrito DUAS vezes -
520:     * lbl_4c_LblSombra em preto (Top = 18) fazendo a sombra e
521:     * lbl_4c_LblTitulo em branco (Top = 17) por cima.
522:     *
523:     * Os labels sao criados com AutoSize = .F. e Width explicita: AutoSize eh
524:     * no-op em Label criado por AddObject (a Width fica nos 100 do default) e,
525:     * com WordWrap = .T., ainda descarta a Height declarada.
526:     *
527:     * O Width vem de THIS.Width (nao dos literais 800 / 769 do dump) - ver a
528:     * nota 4 do cabecalho deste arquivo.
529:     *==========================================================================
530:         LOCAL loc_oCab, loc_oErro
531: 
532:         TRY
533:             THIS.AddObject("cnt_4c_Sombra", "Container")
534:             loc_oCab = THIS.cnt_4c_Sombra
535: 
536:             WITH loc_oCab
537:                 .Top           = 0
538:                 .Left          = 0
539:                 .Width         = THIS.Width
540:                 .Height        = 80
541:                 .BackStyle     = 1
542:                 .BackColor     = RGB(100, 100, 100)
543:                 .BorderWidth   = 0
544:                 .SpecialEffect = 0
545:                 .Visible       = .T.
546:             ENDWITH
547: 
548:             loc_oCab.AddObject("lbl_4c_LblSombra", "Label")
549:             WITH loc_oCab.lbl_4c_LblSombra
550:                 .AutoSize      = .F.
551:                 .Top           = 18
552:                 .Left          = 10
553:                 .Width         = THIS.Width - 20
554:                 .Height        = 40
555:                 .FontName      = "Tahoma"
556:                 .FontSize      = 18

*-- Linhas 585 a 634:
585:         CATCH TO loc_oErro
586:             MsgErro(loc_oErro.Message + CHR(13) + ;
587:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
588:                     "Procedure: " + loc_oErro.Procedure, ;
589:                     "Erro em FormSIGMDVND.ConfigurarCabecalho")
590:         ENDTRY
591:     ENDPROC
592: 
593:     *==========================================================================
594:     PROTECTED PROCEDURE ConfigurarBotoes()
595:     *==========================================================================
596:     * cmg_4c_Botoes - transcricao literal da SECAO 2 do dump
597:     * (SIGMDVND.cntBotoes + Command1/Command2):
598:     *
599:     *   cntBotoes:    AutoSize=.T. ButtonCount=2 BackStyle=0 BorderStyle=0
600:     *                 Value=0 Height=85 Left=562 SpecialEffect=1 Top=-2
601:     *                 Width=160 BorderColor=136,189,188 Themes=.F.
602:     *   Command1 (btnSair/Cancelar):      Top=5 Left=80 Height=75 Width=75
603:     *                 Picture=cadastro_sair_60.jpg Cancel=.T.
604:     *                 Caption="\<Cancelar" ToolTipText="[Esc] Encerrar"
605:     *                 SpecialEffect=0
606:     *   Command2 (btnConfirmar/Processar): Top=5 Left=5 Height=75 Width=75
607:     *                 Picture=geral_configuracao_60.jpg
608:     *                 Caption="\<Processar"
609:     *                 ToolTipText="Confirmar a Selecao"
610:     *
611:     * CommandGroup NAO tem ForeColor (regra #33) - a cor fica nos BOTOES
612:     * (ForeColor/BackColor de cada Buttons(N)), igual ao legado.
613:     *
614:     * Buttons(1) = Processar (Command2 do dump, Left=5, a esquerda) e
615:     * Buttons(2) = Cancelar (Command1 do dump, Left=80, a direita) - a
616:     * ORDEM no dump eh essa, nao a ordem dos registros Command1/Command2
617:     * (mesmo padrao do form irmao FormSIGMDVLR, regra #31).
618:     *
619:     * .TabIndex do GRUPO nao vai aqui: o literal do dump (cntBotoes=4)
620:     * colide com o de outros controles (getVndNew=2 / getEmps=10 /
621:     * Label5=10) e o VFP9 clampa cada atribuicao ao numero de controles
622:     * ja criados - a sequencia sai de AplicarOrdemTabulacao(), chamada
623:     * por ULTIMO em ConfigurarLayout(). O TabIndex dos BOTOES, sim, vai
624:     * aqui: o CommandGroup tem escopo PROPRIO para os Buttons(N), e
625:     * Command2 (Processar) = 1 / Command1 (Cancelar) = 2 do dump sao
626:     * exatamente a ordem natural de Buttons(1)/Buttons(2) abaixo.
627:     *
628:     * Os Click (Processar/Cancelar) sao ligados na Fase 7/8.
629:     *==========================================================================
630:         LOCAL loc_oGrp
631: 
632:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
633:         loc_oGrp = THIS.cmg_4c_Botoes
634:         WITH loc_oGrp

*-- Linhas 690 a 779:
690:     ENDPROC
691: 
692:     *==========================================================================
693:     PROTECTED PROCEDURE ConfigurarBtnCarregar()
694:     *==========================================================================
695:     * cmd_4c_BtnCarregar - transcricao literal da SECAO 2 do dump
696:     * (SIGMDVND.btnCarregar, classe fwbtnp): Top=92 Left=385 Height=24
697:     * Width=34 Caption="...".
698:     *
699:     * A classe fwbtnp (framework.vcx) nao eh herdada pelo migrado - por
700:     * isso os atributos visuais dela (Comic Sans MS 8 bold italic,
701:     * WordWrap, MousePointer=15, ForeColor 90,90,90, BackColor branco,
702:     * Themes=.F.) sao transcritos aqui explicitamente, no mesmo padrao do
703:     * cmd_4c_BtnCarregar do form irmao FormSIGMDVLR.
704:     *
705:     * SEM .Picture: nem o SCX nem a classe fwbtnp declaram um para este
706:     * botao - inventar nome de icone viola a regra #25 (arquivo
707:     * inexistente nao desenha e nao da erro). Por isso Themes = .F.: o
708:     * par Themes = .T. + DisabledPicture so se aplica a botao COM
709:     * Picture definida.
710:     *
711:     * .TabIndex NAO vai aqui (literal do dump = 15) - ver nota de
712:     * ConfigurarBotoes() acima; a ordem final sai de
713:     * AplicarOrdemTabulacao(), que este botao fecha com o indice 13.
714:     *
715:     * O Click (le SigMvCab.vends da movimentacao informada e joga em
716:     * getVndAnt) eh ligado na Fase 7/8.
717:     *==========================================================================
718:         THIS.AddObject("cmd_4c_BtnCarregar", "CommandButton")
719:         WITH THIS.cmd_4c_BtnCarregar
720:             .Caption      = "..."
721:             .FontName     = "Comic Sans MS"
722:             .FontSize     = 8
723:             .FontBold     = .T.
724:             .FontItalic   = .T.
725:             .WordWrap     = .T.
726:             .Top          = 92
727:             .Left         = 385
728:             .Height       = 24
729:             .Width        = 34
730:             .MousePointer = 15
731:             .ForeColor    = RGB(90, 90, 90)
732:             .BackColor    = RGB(255, 255, 255)
733:             .Themes       = .F.
734:             .Visible      = .T.
735:         ENDWITH
736:     ENDPROC
737: 
738:     *==========================================================================
739:     PROTECTED PROCEDURE ConfigurarMolduras()
740:     *==========================================================================
741:     * Shape1 / Shape3 / Shape4 / Shape2 - transcricao literal da SECAO 2 do
742:     * dump, na ORDEM DOS REGISTROS do SCX (que eh tambem a ordem de z-order
743:     * do legado: as molduras nascem logo depois do cntSombra e antes de
744:     * qualquer campo, por isso nenhum campo fica soterrado por elas).
745:     *
746:     *   Shape1: Top=89  Left=24 H=31 W=399  -> moldura do bloco "Movimentacao"
747:     *   Shape3: Top=122 Left=24 H=24 W=399  -> faixa dos titulos Antigo/Novo
748:     *   Shape4: Top=122 Left=24 H=62 W=197  -> divisoria vertical (metade esq.)
749:     *   Shape2: Top=122 Left=24 H=62 W=399  -> moldura externa Antigo/Novo
750:     *
751:     * Os quatro declaram BackStyle = 0 (transparente) + FillStyle = 1 (sem
752:     * preenchimento): desenham so a LINHA de borda, e por isso as areas
753:     * sobrepostas (Shape4 dentro de Shape2, Shape3 no topo de Shape2) saem
754:     * iguais em qualquer ordem de criacao.
755:     *
756:     * Shape NAO tem ForeColor (regra #33) - a cor da linha eh BorderColor e a
757:     * do interior eh FillColor, e o legado nao declara nenhuma das duas:
758:     * ficam no default da base class.
759:     *
760:     * ZOrderSet = 0 do dump NAO eh transcrito: eh bookkeeping do Form
761:     * Designer (o indice de z-order gravado no SCX), nao existe como
762:     * propriedade em runtime e atribui-la derruba o Init (regra #33). O
763:     * equivalente em runtime eh o METODO ZOrder(), que o legado nao chama.
764:     *
765:     * Todas as quatro cabem na area do Form (718 x 195): a maior termina em
766:     * x = 24 + 399 = 423 e y = 122 + 62 = 184 (regra #30).
767:     *==========================================================================
768:         LOCAL loc_oErro
769: 
770:         TRY
771:             *-- Shape1: moldura do bloco "Movimentacao" (Empresa/Operacao/Numero)
772:             THIS.AddObject("shp_4c_Shape1", "Shape")
773:             WITH THIS.shp_4c_Shape1
774:                 .Top         = 89
775:                 .Left        = 24
776:                 .Height      = 31
777:                 .Width       = 399
778:                 .BackStyle   = 0
779:                 .FillStyle   = 1

*-- Linhas 822 a 910:
822:         CATCH TO loc_oErro
823:             MsgErro(loc_oErro.Message + CHR(13) + ;
824:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
825:                     "Procedure: " + loc_oErro.Procedure, ;
826:                     "Erro em FormSIGMDVND.ConfigurarMolduras")
827:         ENDTRY
828:     ENDPROC
829: 
830:     *==========================================================================
831:     PROTECTED PROCEDURE ConfigurarCampos()
832:     *==========================================================================
833:     * Os 5 Labels e os 5 TextBox do legado, na ORDEM DOS REGISTROS do SCX
834:     * (Say1, getDopes, getEmps, getNumes, Label1, Label2, Label3, Label5,
835:     * getVndAnt, getVndNew) - que tambem garante o z-order correto: cada
836:     * rotulo nasce ANTES do campo que ele rotula, e quem nasce depois desenha
837:     * e recebe o clique por cima (regra #23). Aqui nenhum par chega a
838:     * disputar - conferido label por label:
839:     *
840:     *   Say1   "Movimentacao :" Left=29  + 80 (texto 76px, medido) = 109 < 123 (getEmps)
841:     *   Label3 "Vendedor :"     Left=35  + 55 (dump)               =  90 < 104 (getVndAnt)
842:     *   Label5 "Vendedor :"     Left=231 + 55 (dump)               = 286 < 300 (getVndNew)
843:     *   Label1 "Antigo" Left=90 + 45 e Label2 "Novo" Left=288 + 34 - linha
844:     *          Top=126, sem nenhum campo ao lado
845:     *
846:     * AutoSize = .T. do dump NAO eh transcrito: eh NO-OP em Label criado por
847:     * AddObject - medido no VFP9 nesta tela (automation\medir_tabindex_859b.prg,
848:     * item B3: com AutoSize = .T. a Width fica nos 100 x 17 do default) - e,
849:     * com WordWrap, ainda DESCARTA a Height declarada. Por isso
850:     * .AutoSize = .F. com a Width/Height LITERAIS do SCX, que JA SAO o
851:     * auto-size calculado pelo Form Designer (regra #23). Conferido no VFP9:
852:     * "Vendedor :" ocupa 53px contra os 55 do dump, "Antigo" 43 contra 45 e
853:     * "Novo" 32 contra 34 - os literais cabem o texto com folga.
854:     *
855:     * Say1 eh o unico sem Width/Height no dump (classe say do framework, que
856:     * nao os declara): usa-se 80 x 15, a largura medida do caption (76px) com
857:     * folga, igual ao lbl_4c_Say1 do form irmao FormSIGMDVLR.
858:     *
859:     * ForeColor = RGB(90,90,90) em TODOS: eh o que Label1/2/3/5 declaram no
860:     * dump, e tambem o canonico para label de dados que nao declara ForeColor
861:     * (caso do Say1) - a Picture clara do fundo do form cobriria qualquer
862:     * ForeColor branco e deixaria a legenda INVISIVEL (regra #12).
863:     *
864:     * ZOrderSet = 6 declarado em getDopes/getEmps/getNumes NAO eh transcrito,
865:     * pelo mesmo motivo das molduras (regra #33).
866:     *
867:     * .TabIndex NAO vai em nenhum AddObject deste metodo - ver
868:     * AplicarOrdemTabulacao() adiante.
869:     *
870:     * Os eventos (Valid/InteractiveChange/lookup) sao ligados nas Fases 6 a 8.
871:     *==========================================================================
872:         LOCAL loc_oErro
873: 
874:         TRY
875:             *------------------------------------------------------------------
876:             * Bloco "Movimentacao": rotulo + Empresa + Operacao + Numero
877:             * (o botao "..." de carga vive em ConfigurarBtnCarregar)
878:             *------------------------------------------------------------------
879: 
880:             *-- Say1 "Movimentacao :" (classe say: Tahoma 8, Alignment = 0,
881:             *-- BackStyle = 0, ForeColor 90,90,90 - a classe say eh
882:             *-- Alignment = 0 / esquerda, NUNCA Alignment = 1, e o Left do
883:             *-- dump ja foi calculado para o texto parar antes do campo,
884:             *-- regra #23).
885:             THIS.AddObject("lbl_4c_Say1", "Label")
886:             WITH THIS.lbl_4c_Say1
887:                 .FontName  = "Tahoma"
888:                 .FontSize  = 8
889:                 .AutoSize  = .F.
890:                 .Alignment = 0
891:                 .BackStyle = 0
892:                 .WordWrap  = .F.
893:                 .Caption   = "Movimenta" + CHR(231) + CHR(227) + "o :"
894:                 .Top       = 97
895:                 .Left      = 29
896:                 .Width     = 80
897:                 .Height    = 15
898:                 .ForeColor = RGB(90, 90, 90)
899:                 .Visible   = .T.
900:             ENDWITH
901: 
902:             *-- getDopes: operacao / movimentacao (SigMvCab.dopes char(20)).
903:             *-- Classe fwget: Tahoma 8, DisabledForeColor 0,0,0, Themes .F. -
904:             *-- transcritas aqui porque o migrado nao herda do VCX.
905:             *-- Format "K!" forca MAIUSCULA e seleciona o conteudo ao entrar
906:             *-- (regra #49); MaxLength = 20 vem da LARGURA DA COLUNA no
907:             *-- schema (char(20)), nunca do Width em pixels (regra #19).
908:             *-- Diferente do form irmao FormSIGMDVLR, aqui o campo NAO eh
909:             *-- Enabled = .F.: o SCX desta tela nao o declara e o legado tem
910:             *-- Valid proprio (fAcessoMovmto) - o usuario digita a operacao.

*-- Linhas 1055 a 1155:
1055:             *-- txt_4c_Emps/Dopes/Numes, NAO leva Themes/DisabledBackColor da
1056:             *-- classe fwget. FontName "Verdana" vem do dump.
1057:             *--
1058:             *-- O legado declara PROCEDURE When / Return .F. neste campo: o
1059:             *-- usuario nunca entra nele, nem por Tab nem por clique - so o
1060:             *-- botao "..." escreve o valor. O equivalente observavel aqui eh
1061:             *-- .ReadOnly = .T. (bloqueia a digitacao) + .TabStop = .F. (tira
1062:             *-- do ciclo de Tab), sem depender de BINDEVENT em evento que
1063:             *-- RETORNA valor (When/Valid), que nao eh confiavel em TextBox.
1064:             *--
1065:             *-- MaxLength = 10 (SigMvCab.vends char(10)): o dump nao declara
1066:             *-- MaxLength nos dois campos plain textbox, mas a coluna destino
1067:             *-- eh char(10) e o legado so escreve aqui valores lidos de
1068:             *-- SigCdCli.iclis char(10) - o limite nao muda comportamento
1069:             *-- nenhum alcancavel pelo usuario e evita truncamento no UPDATE
1070:             *-- (regra #19).
1071:             THIS.AddObject("txt_4c_VndAnt", "TextBox")
1072:             WITH THIS.txt_4c_VndAnt
1073:                 .FontName      = "Verdana"
1074:                 .FontSize      = 8
1075:                 .Value         = ""
1076:                 .MaxLength     = 10
1077:                 .Top           = 151
1078:                 .Left          = 104
1079:                 .Height        = 21
1080:                 .Width         = 95
1081:                 .SpecialEffect = 1
1082:                 .ReadOnly      = .T.
1083:                 .TabStop       = .F.
1084:                 .Visible       = .T.
1085:             ENDWITH
1086: 
1087:             *-- getVndNew: vendedor NOVO, digitado pelo usuario e resolvido
1088:             *-- pelo lookup em SigCdCli filtrado por SigCdPam.GrPadVens
1089:             *-- (Valid do legado - Fase 6). Tambem classe plain textbox no
1090:             *-- legado, mesmo motivo do txt_4c_VndAnt para nao levar
1091:             *-- Themes/DisabledBackColor. MaxLength = 10 pela coluna
1092:             *-- SigMvCab.vends char(10) - ver nota acima.
1093:             THIS.AddObject("txt_4c_VndNew", "TextBox")
1094:             WITH THIS.txt_4c_VndNew
1095:                 .FontName      = "Verdana"
1096:                 .FontSize      = 8
1097:                 .Value         = ""
1098:                 .MaxLength     = 10
1099:                 .Top           = 151
1100:                 .Left          = 300
1101:                 .Height        = 21
1102:                 .Width         = 95
1103:                 .SpecialEffect = 1
1104:                 .Visible       = .T.
1105:             ENDWITH
1106:         CATCH TO loc_oErro
1107:             MsgErro(loc_oErro.Message + CHR(13) + ;
1108:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1109:                     "Procedure: " + loc_oErro.Procedure, ;
1110:                     "Erro em FormSIGMDVND.ConfigurarCampos")
1111:         ENDTRY
1112:     ENDPROC
1113: 
1114:     *==========================================================================
1115:     PROTECTED PROCEDURE AplicarOrdemTabulacao()
1116:     *==========================================================================
1117:     * Define o TabIndex de TODOS os filhos diretos do Form, num unico passe
1118:     * ASCENDENTE e DEPOIS de todos os AddObject - por isso nenhum metodo
1119:     * Configurar* acima seta .TabIndex inline.
1120:     *
1121:     * O motivo: os literais TabIndex do dump tem DUPLICATAS (getEmps e
1122:     * Label5 = 10; getDopes e getVndAnt = 12) - residuo de alguma edicao do
1123:     * form no Form Designer legado - e o VFP9 CLAMPA cada atribuicao ao
1124:     * numero de controles ja existentes e REORDENA as colisoes durante o
1125:     * load. Reproduzir os literais brutos daria uma ordem ARBITRARIA,
1126:     * diferente da do legado.
1127:     *
1128:     * Os valores abaixo sao o resultado EFETIVO medido no VFP9
1129:     * (automation\medir_tabindex_859.prg, PARTE A: simula o load do SCX
1130:     * aplicando cada literal logo apos o AddObject do respectivo registro, e
1131:     * le o TabIndex resultante):
1132:     *
1133:     *   cntSombra   = 1    Label1      =  7
1134:     *   getVndNew   = 2    Label2      =  8
1135:     *   cntBotoes   = 3    Label3      =  9
1136:     *   Say1        = 4    getNumes    = 10
1137:     *   getDopes    = 5    Label5      = 11
1138:     *   getEmps     = 6    getVndAnt   = 12
1139:     *                      btnCarregar = 13
1140:     *
1141:     * Sao 13 indices para 17 controles porque Shape NAO TEM TabIndex
1142:     * (medido: PEMSTATUS(Shape, "TabIndex", 5) = .F.) - as 4 molduras ficam
1143:     * fora da sequencia e NAO podem ser referenciadas aqui.
1144:     *
1145:     * O passe nesta ordem, sobre a ordem de criacao do migrado, foi conferido
1146:     * no VFP9 (automation\medir_tabindex_859b.prg, item B2): reproduz os 13
1147:     * valores exatamente.
1148:     *
1149:     * TabIndex de Buttons(N) NAO vai aqui: o CommandGroup tem escopo PROPRIO
1150:     * para os botoes dele (Processar = 1 / Cancelar = 2 do dump saem corretos
1151:     * de ConfigurarBotoes) e tocar neles por fora reordenaria o grupo.
1152:     *
1153:     * Ordem EFETIVA de tabulacao resultante (Label e Shape nao recebem foco):
1154:     *   txt_4c_VndNew -> cmg_4c_Botoes (Processar/Cancelar) -> txt_4c_Dopes
1155:     *   -> txt_4c_Emps -> txt_4c_Numes -> cmd_4c_BtnCarregar

*-- Linhas 1175 a 1321:
1175:         CATCH TO loc_oErro
1176:             MsgErro(loc_oErro.Message + CHR(13) + ;
1177:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1178:                     "Procedure: " + loc_oErro.Procedure, ;
1179:                     "Erro em FormSIGMDVND.AplicarOrdemTabulacao")
1180:         ENDTRY
1181:     ENDPROC
1182: 
1183:     *==========================================================================
1184:     PROTECTED PROCEDURE ConfigurarEventos()
1185:     *==========================================================================
1186:     * Liga os tres lookups de campo aos handlers (Fase 6). Chamado por
1187:     * ULTIMO em ConfigurarLayout(), depois de TODOS os AddObject.
1188:     *
1189:     * O lookup vai em "LostFocus", NUNCA em "KeyPress" sem testar a tecla
1190:     * (regra #47): o legado valida no Valid, isto eh ao SAIR do campo.
1191:     * Ligado a KeyPress sem o teste, o picker subiria a CADA caractere e o
1192:     * usuario nao conseguiria terminar de digitar o codigo. O KeyPress fica
1193:     * so para o atalho de F4, com o teste explicito da tecla.
1194:     *
1195:     * BINDEVENT exige metodo PUBLIC (regra #3): nenhum dos handlers abaixo
1196:     * leva PROTECTED, e os ligados a KeyPress declaram os DOIS parametros
1197:     * do evento (par_nKeyCode, par_nShiftAltCtrl).
1198:     *==========================================================================
1199:         *-- SIGMDVND.getEmps: Valid (lookup fAcessoEmpresa)
1200:         BINDEVENT(THIS.txt_4c_Emps, "LostFocus", THIS, "ValidarEmpsLostFocus")
1201:         BINDEVENT(THIS.txt_4c_Emps, "KeyPress", THIS, "EmpsKeyPress")
1202: 
1203:         *-- SIGMDVND.getDopes: Valid (lookup fAcessoMovmto)
1204:         BINDEVENT(THIS.txt_4c_Dopes, "LostFocus", THIS, "ValidarDopesLostFocus")
1205:         BINDEVENT(THIS.txt_4c_Dopes, "KeyPress", THIS, "DopesKeyPress")
1206: 
1207:         *-- SIGMDVND.getVndNew: Valid (lookup em SigCdCli / grpadvens)
1208:         BINDEVENT(THIS.txt_4c_VndNew, "LostFocus", THIS, "ValidarVndNewLostFocus")
1209:         BINDEVENT(THIS.txt_4c_VndNew, "KeyPress", THIS, "VndNewKeyPress")
1210: 
1211:         *-- Fase 7: os Click dos TRES botoes que o legado realmente tem.
1212:         *-- btnCarregar eh CommandButton solto; btnConfirmar/btnSair sao os
1213:         *-- dois membros do CommandGroup, e o bind vai em cada Buttons(N)
1214:         *-- (nunca no grupo, que nao sabe qual botao foi acionado).
1215:         *-- Buttons(1) = Processar (Command2 do dump) e Buttons(2) = Cancelar
1216:         *-- (Command1) - a mesma ordem de ConfigurarBotoes().
1217:         BINDEVENT(THIS.cmd_4c_BtnCarregar, "Click", THIS, "BtnCarregarClick")
1218:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnProcessarClick")
1219:         BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnCancelarClick")
1220: 
1221:         *-- Fase 8: a CASCATA de invalidacao do legado. Os tres
1222:         *-- InteractiveChange existem no dump (getEmps, getDopes e getNumes) e
1223:         *-- limpam, em cascata, tudo o que depende do campo alterado.
1224:         *--
1225:         *-- O evento eh "InteractiveChange" e nao "KeyPress": ele dispara a
1226:         *-- cada alteracao INTERATIVA do conteudo (digitacao, colagem, Delete),
1227:         *-- que eh exatamente o gatilho do legado, e NAO dispara quando o
1228:         *-- proprio codigo atribui .Value - por isso um handler pode limpar o
1229:         *-- campo do outro sem disparar a cascata do vizinho em recursao.
1230:         *--
1231:         *-- Handler de InteractiveChange NAO recebe parametro (ao contrario de
1232:         *-- KeyPress, que exige par_nKeyCode + par_nShiftAltCtrl - regra #3) e
1233:         *-- precisa ser PUBLIC para o BINDEVENT alcancar.
1234:         BINDEVENT(THIS.txt_4c_Emps, "InteractiveChange", THIS, "EmpsInteractiveChange")
1235:         BINDEVENT(THIS.txt_4c_Dopes, "InteractiveChange", THIS, "DopesInteractiveChange")
1236:         BINDEVENT(THIS.txt_4c_Numes, "InteractiveChange", THIS, "NumesInteractiveChange")
1237:     ENDPROC
1238: 
1239:     *==========================================================================
1240:     PROTECTED FUNCTION ConexaoAtiva()
1241:     *==========================================================================
1242:     * A conexao global existe e esta valida? SQLEXEC com handle invalido NAO
1243:     * devolve -1: dispara EXCECAO, e em modo de teste / validacao de UI
1244:     * gnConnHandle vale -1 ou 0. Todo caminho que consulta o banco para os
1245:     * lookups passa por aqui primeiro.
1246:     *==========================================================================
1247:         RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
1248:     ENDFUNC
1249: 
1250:     *==========================================================================
1251:     PROTECTED FUNCTION ObterUsuarioLogado()
1252:     *==========================================================================
1253:     * Equivalente ao PUBLIC "Usuar" do legado Fortyus (gc_4c_UsuarioLogado no
1254:     * sistema novo). PADR em 10 como o proprio fAcessoEmpresa/fAcessoMovmto
1255:     * fazem com pUsu (SigCdAcE.usuarios, SigCdAcU.usuarios e
1256:     * SigCdAcG.usuarios sao char(10)).
1257:     *==========================================================================
1258:         RETURN PADR(ALLTRIM(IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")), 10)
1259:     ENDFUNC
1260: 
1261:     *==========================================================================
1262:     PROTECTED FUNCTION ObterFiltroAcessoEmpresa()
1263:     *==========================================================================
1264:     * UNIVERSO de empresas que o usuario pode escolher - a regra que o
1265:     * fAcessoEmpresa do legado aplica ANTES de procurar o codigo digitado
1266:     * (Framework\sigacess.PRG:732), e as condicoes que CERCAM a validacao
1267:     * fazem parte dela (regra #21b). Transcricao literal das duas
1268:     * restricoes do legado:
1269:     *   1) SigCdPam.BlqmEmps ligado -> so a empresa corrente
1270:     *      (go_4c_Sistema.cCodEmpresa, equivalente ao _Empr do legado);
1271:     *   2) universo = SigCdEmp INNER JOIN SigCdAcE por Usuarios; se o
1272:     *      usuario NAO tem linha nenhuma em SigCdAcE (Reccount < 1) ou eh
1273:     *      4CONTROL, o legado reconsulta SigCdEmp INTEIRA - acesso
1274:     *      irrestrito.
1275:     *
1276:     * BlqmEmps eh coluna "bit": chega ora Logico ora Numerico conforme o
1277:     * driver, por isso ConverterParaLogico (regra #13) em vez de comparar
1278:     * com 1.
1279:     *
1280:     * Devolve FRAGMENTO de WHERE (sem a palavra WHERE): o 9o argumento do
1281:     * FormBuscaAuxiliar o envolve em " AND (...)" (contrato do
1282:     * par_cFiltro). String vazia = nenhuma restricao.
1283:     *==========================================================================
1284:         LOCAL loc_cUsu, loc_cFiltro, loc_cEmpLogada, loc_nTotal
1285: 
1286:         loc_cFiltro = ""
1287: 
1288:         IF THIS.ConexaoAtiva()
1289:             loc_cUsu = THIS.ObterUsuarioLogado()
1290: 
1291:             *-- 1) SigCdPam.BlqmEmps -> trava na empresa corrente
1292:             IF USED("cursor_4c_AcsPam")
1293:                 USE IN cursor_4c_AcsPam
1294:             ENDIF
1295: 
1296:             IF SQLEXEC(gnConnHandle, "SELECT blqmemps FROM SigCdPam", "cursor_4c_AcsPam") > 0 ;
1297:                     AND USED("cursor_4c_AcsPam") AND RECCOUNT("cursor_4c_AcsPam") > 0
1298:                 SELECT cursor_4c_AcsPam
1299:                 GO TOP
1300:                 IF ConverterParaLogico(cursor_4c_AcsPam.blqmemps)
1301:                     loc_cEmpLogada = ""
1302:                     IF TYPE("go_4c_Sistema.cCodEmpresa") = "C"
1303:                         loc_cEmpLogada = ALLTRIM(go_4c_Sistema.cCodEmpresa)
1304:                     ENDIF
1305:                     IF !EMPTY(loc_cEmpLogada)
1306:                         loc_cFiltro = "cemps = " + EscaparSQL(loc_cEmpLogada)
1307:                     ENDIF
1308:                 ENDIF
1309:             ENDIF
1310: 
1311:             IF USED("cursor_4c_AcsPam")
1312:                 USE IN cursor_4c_AcsPam
1313:             ENDIF
1314: 
1315:             *-- 2) acesso por usuario em SigCdAcE (4CONTROL = acesso total)
1316:             IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
1317:                 IF USED("cursor_4c_AcsEmp")
1318:                     USE IN cursor_4c_AcsEmp
1319:                 ENDIF
1320: 
1321:                 IF SQLEXEC(gnConnHandle, ;

*-- Linhas 1358 a 1701:
1358:     * operacoes, sem as linhas duplicadas que o Union All podia produzir.
1359:     *
1360:     * Devolve FRAGMENTO de WHERE (sem WHERE); o OR fica seguro porque tanto
1361:     * o FormBuscaAuxiliar quanto a consulta de validacao envolvem o
1362:     * fragmento em parenteses proprios.
1363:     *==========================================================================
1364:         LOCAL loc_cUsu, loc_cFiltro
1365: 
1366:         loc_cFiltro = ""
1367: 
1368:         IF THIS.ConexaoAtiva()
1369:             loc_cUsu = THIS.ObterUsuarioLogado()
1370: 
1371:             IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
1372:                 loc_cFiltro = "STR(ndopes, 16, 0) IN (" + ;
1373:                     "SELECT DISTINCT STR(CAST(b.programas AS numeric(16, 0)), 16, 0) " + ;
1374:                     "FROM SigCdAcU b " + ;
1375:                     "WHERE b.programas LIKE '0%' AND ISNUMERIC(b.programas) = 1 " + ;
1376:                     "AND b.usuarios = " + EscaparSQL(loc_cUsu) + ")" + ;
1377:                     " OR STR(ndopes, 16, 0) IN (" + ;
1378:                     "SELECT DISTINCT STR(CAST(c.programas AS numeric(16, 0)), 16, 0) " + ;
1379:                     "FROM SigCdAcU c " + ;
1380:                     "INNER JOIN SigCdAcG d ON d.grupos = c.grupos AND d.usuarios = " + ;
1381:                     EscaparSQL(loc_cUsu) + " " + ;
1382:                     "WHERE c.programas LIKE '0%' AND ISNUMERIC(c.programas) = 1 " + ;
1383:                     "AND c.usuarios = SPACE(10))"
1384:             ENDIF
1385:         ENDIF
1386: 
1387:         RETURN loc_cFiltro
1388:     ENDFUNC
1389: 
1390:     *==========================================================================
1391:     PROCEDURE ValidarEmpsLostFocus()
1392:     *==========================================================================
1393:     * SIGMDVND.getEmps.Valid = fAcessoEmpresa(Usuar, 'C', This.Value, This).
1394:     * fAcessoEmpresa NAO foi portada: no modo LOOKUP a substituicao canonica
1395:     * eh consulta exata em SigCdEmp (chave Cemps) + FormBuscaAuxiliar quando
1396:     * o codigo nao casa - exatamente o que o legado faz com Seek +
1397:     * fwBuscaSel sobre o universo filtrado por acesso.
1398:     *
1399:     * Nao achando o codigo, o legado NAO avisa nada e NAO apaga o que foi
1400:     * digitado: ele abre o browse e o digitado vira o prefixo da procura
1401:     * (regra #50). MsgAviso + limpar o campo deixaria o usuario sem jeito de
1402:     * preencher.
1403:     *
1404:     * O legado passa so o objeto do CODIGO (pObD ausente), ou seja nao ha
1405:     * campo de descricao a preencher - a Razao Social aparece apenas como
1406:     * coluna do picker.
1407:     *==========================================================================
1408:         LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado
1409: 
1410:         *-- guarda de reentrancia: o picker eh MODAL, tira e devolve o foco e
1411:         *-- redispara este proprio LostFocus (regra #37/#47)
1412:         IF THIS.this_lEmLookupEmps
1413:             RETURN
1414:         ENDIF
1415: 
1416:         loc_cCodigo = ALLTRIM(THIS.txt_4c_Emps.Value)
1417: 
1418:         *-- guarda de valor-nao-mudou: LostFocus dispara sempre, o Valid do
1419:         *-- legado so roda quando o conteudo mudou
1420:         IF loc_cCodigo == THIS.this_cUltimoEmpsValidado
1421:             RETURN
1422:         ENDIF
1423: 
1424:         *-- legado: llRet = Empty(pChv) -> nao procura nada
1425:         IF EMPTY(loc_cCodigo)
1426:             THIS.this_cUltimoEmpsValidado = ""
1427:             RETURN
1428:         ENDIF
1429: 
1430:         IF !THIS.ConexaoAtiva()
1431:             RETURN
1432:         ENDIF
1433: 
1434:         IF USED("cursor_4c_EmpsVal")
1435:             USE IN cursor_4c_EmpsVal
1436:         ENDIF
1437: 
1438:         loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
1439:         loc_cSQL    = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
1440:                       EscaparSQL(loc_cCodigo) + ;
1441:                       IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")
1442: 
1443:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpsVal")
1444: 
1445:         IF loc_nResultado > 0 AND USED("cursor_4c_EmpsVal") AND RECCOUNT("cursor_4c_EmpsVal") > 0
1446:             SELECT cursor_4c_EmpsVal
1447:             GO TOP
1448:             THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_EmpsVal.cemps)
1449:         ELSE
1450:             THIS.AbrirLookupEmps()
1451:         ENDIF
1452: 
1453:         IF USED("cursor_4c_EmpsVal")
1454:             USE IN cursor_4c_EmpsVal
1455:         ENDIF
1456: 
1457:         THIS.this_cUltimoEmpsValidado = ALLTRIM(THIS.txt_4c_Emps.Value)
1458:     ENDPROC
1459: 
1460:     *==========================================================================
1461:     PROCEDURE EmpsKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1462:     *==========================================================================
1463:     * F4 abre o picker de Empresa direto. O teste da tecla eh OBRIGATORIO
1464:     * (regra #47): sem ele o picker subiria a cada caractere digitado. F4 =
1465:     * -3 (medido no VFP9 - regra #47). Enter/Tab NAO entram aqui de
1466:     * proposito: eles ja tiram o foco do campo e disparam o LostFocus, que
1467:     * eh o equivalente do Valid legado - duplicar abriria o picker duas
1468:     * vezes.
1469:     *==========================================================================
1470:         IF par_nKeyCode = -3
1471:             THIS.AbrirLookupEmps()
1472:         ENDIF
1473:     ENDPROC
1474: 
1475:     *==========================================================================
1476:     PROCEDURE AbrirLookupEmps()
1477:     *==========================================================================
1478:     * Picker de Empresa (SigCdEmp) para txt_4c_Emps. Equivale ao fwBuscaSel
1479:     * que o fAcessoEmpresa abre sobre o universo filtrado por acesso, com as
1480:     * colunas Cemps/Razas que o legado declara (AddColuna 'Cemps' "Codigo" +
1481:     * 'Razas' "Nome") e o mesmo titulo ("Empresas").
1482:     *
1483:     * Contrato do FormBuscaAuxiliar (regra #36/#37): o 1o argumento eh o
1484:     * HANDLE da conexao; o Init ja tenta o match EXATO, entao o Show() so
1485:     * roda quando this_lAchouRegistro eh .F., e o valor so eh atribuido sob
1486:     * this_lSelecionou - sem essa guarda, cancelar o dialogo ZERARIA o
1487:     * campo.
1488:     *==========================================================================
1489:         LOCAL loc_oBusca, loc_cFiltro, loc_oErro
1490: 
1491:         IF THIS.this_lEmLookupEmps
1492:             RETURN
1493:         ENDIF
1494: 
1495:         IF !THIS.ConexaoAtiva()
1496:             RETURN
1497:         ENDIF
1498: 
1499:         THIS.this_lEmLookupEmps = .T.
1500: 
1501:         TRY
1502:             loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
1503: 
1504:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1505:                 "SigCdEmp", "cursor_4c_BuscaEmps", "Cemps", ;
1506:                 ALLTRIM(THIS.txt_4c_Emps.Value), ;
1507:                 "Empresas", .F., .T., loc_cFiltro)
1508: 
1509:             IF VARTYPE(loc_oBusca) = "O"
1510:                 IF !loc_oBusca.this_lAchouRegistro
1511:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
1512:                     loc_oBusca.mAddColuna("Razas", "", "Nome")
1513:                     loc_oBusca.Show()
1514:                 ENDIF
1515: 
1516:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmps")
1517:                     SELECT cursor_4c_BuscaEmps
1518:                     THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_BuscaEmps.Cemps)
1519:                 ENDIF
1520: 
1521:                 loc_oBusca.Release()
1522:             ENDIF
1523: 
1524:             IF USED("cursor_4c_BuscaEmps")
1525:                 USE IN cursor_4c_BuscaEmps
1526:             ENDIF
1527:         CATCH TO loc_oErro
1528:             MsgErro(loc_oErro.Message + CHR(13) + ;
1529:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1530:                     "Procedure: " + loc_oErro.Procedure, "Erro na busca de Empresa")
1531:         ENDTRY
1532: 
1533:         THIS.this_lEmLookupEmps = .F.
1534:     ENDPROC
1535: 
1536:     *==========================================================================
1537:     PROCEDURE ValidarDopesLostFocus()
1538:     *==========================================================================
1539:     * SIGMDVND.getDopes.Valid = fAcessoMovmto(Usuar, This.Value, This).
1540:     * fAcessoMovmto tambem NAO foi portada: a substituicao eh consulta exata
1541:     * em SigCdOpe (chave Dopes) sobre o universo de operacoes liberadas +
1542:     * FormBuscaAuxiliar quando o codigo nao casa, que eh o Seek + fwBuscaSel
1543:     * do legado.
1544:     *
1545:     * SigCdOpe eh SINGLE-COLUMN: Dopes eh a chave E a descricao ao mesmo
1546:     * tempo - NAO existe coluna descs/descrs nessa tabela, e acrescentar uma
1547:     * segunda mAddColuna estouraria "Variable 'DESCRS' is not found" no
1548:     * ConfigurarGrid do picker.
1549:     *
1550:     * Diferente do form irmao FormSIGMDVLR (onde getDopes nasce
1551:     * Enabled = .F.), aqui o SCX NAO declara Enabled = .F. neste campo - o
1552:     * usuario digita a operacao e este Valid eh plenamente alcancavel.
1553:     *==========================================================================
1554:         LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado
1555: 
1556:         IF THIS.this_lEmLookupDopes
1557:             RETURN
1558:         ENDIF
1559: 
1560:         loc_cCodigo = ALLTRIM(THIS.txt_4c_Dopes.Value)
1561: 
1562:         IF loc_cCodigo == THIS.this_cUltimoDopesValidado
1563:             RETURN
1564:         ENDIF
1565: 
1566:         *-- legado: llRet = (Empty(pUsu) Or Empty(pOpe)) -> nao procura nada
1567:         IF EMPTY(loc_cCodigo) OR EMPTY(ALLTRIM(THIS.ObterUsuarioLogado()))
1568:             THIS.this_cUltimoDopesValidado = loc_cCodigo
1569:             RETURN
1570:         ENDIF
1571: 
1572:         IF !THIS.ConexaoAtiva()
1573:             RETURN
1574:         ENDIF
1575: 
1576:         IF USED("cursor_4c_DopesVal")
1577:             USE IN cursor_4c_DopesVal
1578:         ENDIF
1579: 
1580:         loc_cFiltro = THIS.ObterFiltroAcessoMovimento()
1581:         loc_cSQL    = "SELECT dopes FROM SigCdOpe WHERE dopes = " + ;
1582:                       EscaparSQL(loc_cCodigo) + ;
1583:                       IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")
1584: 
1585:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DopesVal")
1586: 
1587:         IF loc_nResultado > 0 AND USED("cursor_4c_DopesVal") AND RECCOUNT("cursor_4c_DopesVal") > 0
1588:             SELECT cursor_4c_DopesVal
1589:             GO TOP
1590:             THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_DopesVal.dopes)
1591:         ELSE
1592:             THIS.AbrirLookupDopes()
1593:         ENDIF
1594: 
1595:         IF USED("cursor_4c_DopesVal")
1596:             USE IN cursor_4c_DopesVal
1597:         ENDIF
1598: 
1599:         THIS.this_cUltimoDopesValidado = ALLTRIM(THIS.txt_4c_Dopes.Value)
1600:     ENDPROC
1601: 
1602:     *==========================================================================
1603:     PROCEDURE DopesKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1604:     *==========================================================================
1605:     * F4 (= -3, medido) abre o picker de Movimentacao.
1606:     *==========================================================================
1607:         IF par_nKeyCode = -3
1608:             THIS.AbrirLookupDopes()
1609:         ENDIF
1610:     ENDPROC
1611: 
1612:     *==========================================================================
1613:     PROCEDURE AbrirLookupDopes()
1614:     *==========================================================================
1615:     * Picker de Movimentacao (SigCdOpe.Dopes), equivalente ao fwBuscaSel que
1616:     * o fAcessoMovmto abre sobre o universo de operacoes liberadas para o
1617:     * usuario. Titulo e coluna como no legado (AddColuna 'Dopes'
1618:     * "Movimentacao"); a coluna Ordes do legado eh so ordenacao interna
1619:     * (AddColuna com titulo VAZIO) e nao entra.
1620:     *==========================================================================
1621:         LOCAL loc_oBusca, loc_cFiltro, loc_oErro
1622: 
1623:         IF THIS.this_lEmLookupDopes
1624:             RETURN
1625:         ENDIF
1626: 
1627:         IF !THIS.ConexaoAtiva()
1628:             RETURN
1629:         ENDIF
1630: 
1631:         THIS.this_lEmLookupDopes = .T.
1632: 
1633:         TRY
1634:             loc_cFiltro = THIS.ObterFiltroAcessoMovimento()
1635: 
1636:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1637:                 "SigCdOpe", "cursor_4c_BuscaDopes", "Dopes", ;
1638:                 ALLTRIM(THIS.txt_4c_Dopes.Value), ;
1639:                 "Movimenta" + CHR(231) + CHR(245) + "es", .F., .T., loc_cFiltro)
1640: 
1641:             IF VARTYPE(loc_oBusca) = "O"
1642:                 IF !loc_oBusca.this_lAchouRegistro
1643:                     loc_oBusca.mAddColuna("Dopes", "", "Movimenta" + CHR(231) + CHR(227) + "o")
1644:                     loc_oBusca.Show()
1645:                 ENDIF
1646: 
1647:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDopes")
1648:                     SELECT cursor_4c_BuscaDopes
1649:                     THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaDopes.Dopes)
1650:                 ENDIF
1651: 
1652:                 loc_oBusca.Release()
1653:             ENDIF
1654: 
1655:             IF USED("cursor_4c_BuscaDopes")
1656:                 USE IN cursor_4c_BuscaDopes
1657:             ENDIF
1658:         CATCH TO loc_oErro
1659:             MsgErro(loc_oErro.Message + CHR(13) + ;
1660:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1661:                     "Procedure: " + loc_oErro.Procedure, ;
1662:                     "Erro na busca de Movimenta" + CHR(231) + CHR(227) + "o")
1663:         ENDTRY
1664: 
1665:         THIS.this_lEmLookupDopes = .F.
1666:     ENDPROC
1667: 
1668:     *==========================================================================
1669:     PROTECTED FUNCTION MontarSQLVendedores(par_cCodigoFiltro, par_cIclisExato)
1670:     *==========================================================================
1671:     * Transcricao LITERAL (regra #17) de SIGMDVND.getVndNew.Valid - so os
1672:     * nomes de variavel mudam, a formula (SELECT, JOIN e a subconsulta de
1673:     * acesso por Job) eh exatamente a do dump:
1674:     *
1675:     *   Select a.iclis,a.rclis,a.grupos,a.situas,a.Cpfs,a.inativas,
1676:     *          a.ContaMats,a.Emps
1677:     *   From SigCdCli a
1678:     *   Inner Join SigCdGcr b On a.Grupos = b.Codigos
1679:     *   And (Not b.Coletors = 10 Or (b.Coletors = 10
1680:     *        And a.IClis Not In (Select Distinct c.Jobs From SigCdAcJ c
1681:     *            Where c.Jobs Not In (Select Distinct d.Jobs From SigCdAcJ d
1682:     *                Where d.Usuars = <par_cCodigoFiltro>))))
1683:     *   And a.grupos = <THIS.this_cGrupoPadraoVendedores>
1684:     *   And a.Inativas <> 2
1685:     *
1686:     * par_cCodigoFiltro eh o valor que o legado usa em
1687:     * "d.Usuars = ']+This.Value+['" - o PROPRIO codigo em validacao, NAO o
1688:     * usuario logado. Isso e preservado como esta no legado (nao "corrigido"
1689:     * para Usuar): a regra de negocio e do legado, nao desta migracao.
1690:     *
1691:     * par_cIclisExato (opcional): restringe a.iclis ao codigo exato, para o
1692:     * teste de "ja existe" em ValidarVndNewLostFocus(). Omitido, devolve o
1693:     * UNIVERSO completo (usado por AbrirLookupVendedorNovo(), equivalente ao
1694:     * browse do legado sobre o MESMO conjunto filtrado).
1695:     *==========================================================================
1696:         LOCAL loc_cSQL
1697: 
1698:         loc_cSQL = "SELECT a.iclis, a.rclis, a.grupos, a.situas, a.Cpfs, a.inativas, " + ;
1699:                    "a.ContaMats, a.Emps " + ;
1700:                    "FROM SigCdCli a " + ;
1701:                    "INNER JOIN SigCdGcr b ON a.Grupos = b.Codigos " + ;

*-- Linhas 1714 a 2191:
1714:     ENDFUNC
1715: 
1716:     *==========================================================================
1717:     PROCEDURE ValidarVndNewLostFocus()
1718:     *==========================================================================
1719:     * SIGMDVND.getVndNew.Valid: monta o universo (MontarSQLVendedores),
1720:     * tenta o match EXATO pelo codigo digitado e, achando, normaliza o
1721:     * .Value (igual ao legado: "If Seek(...) / This.Value = CrSigVends.
1722:     * Iclis"); nao achando, abre o picker sobre o MESMO universo
1723:     * (AbrirLookupVendedorNovo).
1724:     *
1725:     * Campo vazio: o legado faz "This.Value = []" e nao procura nada - sem
1726:     * aviso, sem apagar mais do que o proprio campo (regra #50).
1727:     *==========================================================================
1728:         LOCAL loc_cCodigo, loc_cSQL, loc_nResultado, loc_cCursor
1729: 
1730:         IF THIS.this_lEmLookupVndNew
1731:             RETURN
1732:         ENDIF
1733: 
1734:         loc_cCodigo = ALLTRIM(THIS.txt_4c_VndNew.Value)
1735: 
1736:         IF loc_cCodigo == THIS.this_cUltimoVndNewValidado
1737:             RETURN
1738:         ENDIF
1739: 
1740:         *-- legado: Else / This.Value = [] - campo vazio nao procura nada
1741:         IF EMPTY(loc_cCodigo)
1742:             THIS.txt_4c_VndNew.Value = ""
1743:             THIS.this_cUltimoVndNewValidado = ""
1744:             RETURN
1745:         ENDIF
1746: 
1747:         IF !THIS.ConexaoAtiva()
1748:             RETURN
1749:         ENDIF
1750: 
1751:         loc_cCursor = THIS.this_oBusinessObject.this_cCursorVendedores
1752: 
1753:         IF USED(loc_cCursor)
1754:             USE IN (loc_cCursor)
1755:         ENDIF
1756: 
1757:         loc_cSQL = THIS.MontarSQLVendedores(loc_cCodigo, loc_cCodigo)
1758: 
1759:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
1760: 
1761:         IF loc_nResultado > 0 AND USED(loc_cCursor) AND RECCOUNT(loc_cCursor) > 0
1762:             SELECT (loc_cCursor)
1763:             GO TOP
1764:             THIS.txt_4c_VndNew.Value = ALLTRIM(EVALUATE(loc_cCursor + ".iclis"))
1765: 
1766:             IF USED(loc_cCursor)
1767:                 USE IN (loc_cCursor)
1768:             ENDIF
1769:         ELSE
1770:             IF USED(loc_cCursor)
1771:                 USE IN (loc_cCursor)
1772:             ENDIF
1773:             THIS.AbrirLookupVendedorNovo()
1774:         ENDIF
1775: 
1776:         THIS.this_cUltimoVndNewValidado = ALLTRIM(THIS.txt_4c_VndNew.Value)
1777:     ENDPROC
1778: 
1779:     *==========================================================================
1780:     PROCEDURE VndNewKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1781:     *==========================================================================
1782:     * F4 (= -3, medido) abre o picker de Vendedor direto.
1783:     *==========================================================================
1784:         IF par_nKeyCode = -3
1785:             THIS.AbrirLookupVendedorNovo()
1786:         ENDIF
1787:     ENDPROC
1788: 
1789:     *==========================================================================
1790:     PROCEDURE AbrirLookupVendedorNovo()
1791:     *==========================================================================
1792:     * Picker de Vendedor Novo sobre o universo de MontarSQLVendedores() sem
1793:     * restricao de iclis - equivalente ao fwbuscaint('CrSigVends', ...) que
1794:     * o legado abre sobre a MESMA consulta, quando o Seek exato falha.
1795:     *
1796:     * A consulta tem JOIN (SigCdCli + SigCdGcr), entao nao cabe no modo
1797:     * "par_cTabela" do FormBuscaAuxiliar.Init (que gera um SELECT * FROM
1798:     * <tabela> simples) - usa-se a API manual (CREATEOBJECT sem parametros +
1799:     * DefinirCursor + Mostrar, regra #37 fallback), reproduzindo as 5
1800:     * colunas que o legado declara em mAddColuna (Iclis/Rclis/grupos/Cpfs/
1801:     * Situas). DefinirCursor ja cria as 2 primeiras colunas (Iclis/Rclis)
1802:     * com o titulo = nome do campo; sobrescritas aqui pelos titulos do
1803:     * dump ("Codigo"/"Descricao") via this_aColunas (propriedade publica).
1804:     *==========================================================================
1805:         LOCAL loc_cCodigo, loc_cSQL, loc_nResultado, loc_cCursor, loc_oBusca, loc_oErro
1806: 
1807:         IF THIS.this_lEmLookupVndNew
1808:             RETURN
1809:         ENDIF
1810: 
1811:         IF !THIS.ConexaoAtiva()
1812:             RETURN
1813:         ENDIF
1814: 
1815:         THIS.this_lEmLookupVndNew = .T.
1816: 
1817:         TRY
1818:             loc_cCodigo = ALLTRIM(THIS.txt_4c_VndNew.Value)
1819:             loc_cCursor = THIS.this_oBusinessObject.this_cCursorVendedores
1820: 
1821:             IF USED(loc_cCursor)
1822:                 USE IN (loc_cCursor)
1823:             ENDIF
1824: 
1825:             loc_cSQL = THIS.MontarSQLVendedores(loc_cCodigo)
1826: 
1827:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
1828: 
1829:             IF loc_nResultado > 0 AND USED(loc_cCursor)
1830:                 loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1831: 
1832:                 IF VARTYPE(loc_oBusca) = "O"
1833:                     loc_oBusca.DefinirCursor(loc_cCursor, "Iclis", "Rclis", "Vendedores")
1834:                     loc_oBusca.this_aColunas[1, 3] = "C" + CHR(243) + "digo"
1835:                     loc_oBusca.this_aColunas[2, 3] = "Descri" + CHR(231) + CHR(227) + "o"
1836:                     loc_oBusca.mAddColuna("grupos", "", "Grupo")
1837:                     loc_oBusca.mAddColuna("Cpfs", "", "CPF/CNPJ")
1838:                     loc_oBusca.mAddColuna("Situas", "", "Situa" + CHR(231) + CHR(227) + "o")
1839: 
1840:                     IF loc_oBusca.Mostrar()
1841:                         THIS.txt_4c_VndNew.Value = loc_oBusca.cCodigoSelecionado
1842:                     ENDIF
1843: 
1844:                     loc_oBusca.Release()
1845:                 ENDIF
1846:             ENDIF
1847: 
1848:             IF USED(loc_cCursor)
1849:                 USE IN (loc_cCursor)
1850:             ENDIF
1851:         CATCH TO loc_oErro
1852:             MsgErro(loc_oErro.Message + CHR(13) + ;
1853:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1854:                     "Procedure: " + loc_oErro.Procedure, "Erro na busca de Vendedor")
1855:         ENDTRY
1856: 
1857:         THIS.this_lEmLookupVndNew = .F.
1858:     ENDPROC
1859: 
1860:     *==========================================================================
1861:     FUNCTION ValidarCamposObrigatorios()
1862:     *==========================================================================
1863:     * As TRES validacoes que o legado repete, byte a byte, no topo de
1864:     * btnCarregar.Click E de btnConfirmar.Click:
1865:     *
1866:     *   If Empty(ThisForm.getEmps.Value)
1867:     *       =MessageBox('A Empresa Nao Foi Informada!!!', 0+48, 'Dados Incompletos')
1868:     *       ThisForm.getEmps.SetFocus
1869:     *       Return 0
1870:     *   EndIf
1871:     *   ... idem getDopes ('A Operacao Nao Foi Informada!!!')
1872:     *   ... idem getNumes ('O Codigo Nao Foi Informado!!!')
1873:     *
1874:     * Vive num FUNIL unico porque os dois botoes a aplicam igual: duplicar o
1875:     * bloco faria um dos dois ficar para tras na primeira manutencao (regra
1876:     * do guard no funil, nao em cada botao).
1877:     *
1878:     * Icone 48 = aviso -> MsgAviso (nunca MsgErro, que eh para falha
1879:     * tecnica). O SetFocus no campo que faltou tambem eh do legado.
1880:     *
1881:     * Metodo PUBLIC (regra #3/#51): os handlers de Click chamam, e o harness
1882:     * de teste chama de fora da classe.
1883:     *==========================================================================
1884:         LOCAL loc_lValido
1885:         loc_lValido = .F.
1886: 
1887:         DO CASE
1888:             CASE EMPTY(THIS.txt_4c_Emps.Value)
1889:                 MsgAviso("A Empresa N" + CHR(227) + "o Foi Informada!!!", ;
1890:                          "Dados Incompletos")
1891:                 THIS.txt_4c_Emps.SetFocus()
1892:             CASE EMPTY(THIS.txt_4c_Dopes.Value)
1893:                 MsgAviso("A Opera" + CHR(231) + CHR(227) + "o N" + CHR(227) + ;
1894:                          "o Foi Informada!!!", "Dados Incompletos")
1895:                 THIS.txt_4c_Dopes.SetFocus()
1896:             CASE EMPTY(THIS.txt_4c_Numes.Value)
1897:                 MsgAviso("O C" + CHR(243) + "digo N" + CHR(227) + ;
1898:                          "o Foi Informado!!!", "Dados Incompletos")
1899:                 THIS.txt_4c_Numes.SetFocus()
1900:             OTHERWISE
1901:                 loc_lValido = .T.
1902:         ENDCASE
1903: 
1904:         RETURN loc_lValido
1905:     ENDFUNC
1906: 
1907:     *==========================================================================
1908:     FUNCTION ObterNumeroInformado()
1909:     *==========================================================================
1910:     * Numero da movimentacao (getNumes) como NUMERICO. O TextBox nasce com
1911:     * .Value = 0 numerico e InputMask "999999", mas o valor pode voltar
1912:     * CARACTERE de um caminho que o atribua como string - e ALLTRIM/STR sobre
1913:     * numerico (ou aritmetica sobre caractere) estoura o erro 11 do VFP9.
1914:     * O teste de VARTYPE normaliza os dois casos, como o formatador de
1915:     * exibicao dos demais forms faz.
1916:     *==========================================================================
1917:         RETURN IIF(VARTYPE(THIS.txt_4c_Numes.Value) = "N", ;
1918:                    THIS.txt_4c_Numes.Value, ;
1919:                    VAL(TRANSFORM(THIS.txt_4c_Numes.Value)))
1920:     ENDFUNC
1921: 
1922:     *==========================================================================
1923:     PROCEDURE AvisarMovimentoNaoLocalizado()
1924:     *==========================================================================
1925:     * Mensagem do legado quando a chave EmpDopNums nao devolve cabecalho de
1926:     * movimento (btnCarregar.Click):
1927:     *
1928:     *   If Not Used([LocalMvCab]) Or (Reccount([LocalMvCab]) < 1)
1929:     *       =MessageBox('A Operacao Informada Nao foi localizada!!!', 0+48,
1930:     *                   'Dados Incorretos')
1931:     *       ThisForm.getEmps.SetFocus
1932:     *
1933:     * O legado CONFLUI "nao achei o registro" e "a consulta falhou" nesta
1934:     * mesma mensagem - o teste dele eh so Used/Reccount. Aqui a headline eh
1935:     * a mesma, mas quando a falha do BO NAO foi "nao localizada" (excecao,
1936:     * SQLEXEC < 0) o detalhe tecnico de this_cMensagemErro vai junto, em
1937:     * MsgErro: CATCH/falha nunca pode ficar silencioso (regra #9), e sem
1938:     * isso um erro de banco apareceria disfarcado de "operacao inexistente".
1939:     *==========================================================================
1940:         LOCAL loc_cCabecalho, loc_cDetalhe
1941: 
1942:         loc_cCabecalho = "A Opera" + CHR(231) + CHR(227) + "o Informada N" + ;
1943:                          CHR(227) + "o foi localizada!!!"
1944: 
1945:         loc_cDetalhe = ""
1946:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1947:             loc_cDetalhe = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cMensagemErro, ""))
1948:         ENDIF
1949: 
1950:         IF EMPTY(loc_cDetalhe) OR ("LOCALIZADA" $ UPPER(loc_cDetalhe))
1951:             MsgAviso(loc_cCabecalho, "Dados Incorretos")
1952:         ELSE
1953:             MsgErro(loc_cCabecalho + CHR(13) + loc_cDetalhe, "Dados Incorretos")
1954:         ENDIF
1955: 
1956:         THIS.txt_4c_Emps.SetFocus()
1957:     ENDPROC
1958: 
1959:     *==========================================================================
1960:     PROTECTED PROCEDURE LimparCampos()
1961:     *==========================================================================
1962:     * Reset dos CINCO campos, transcrito do final de btnConfirmar.Click (e
1963:     * identico ao bloco de limpeza do Init legado):
1964:     *
1965:     *   Thisform.getEmps.Value   = []
1966:     *   Thisform.getDopes.Value  = []
1967:     *   Thisform.getNumes.Value  = 0
1968:     *   Thisform.getVndAnt.Value = []
1969:     *   Thisform.getVndNew.Value = []
1970:     *
1971:     * getNumes volta a ZERO numerico (nao string vazia): o TextBox eh
1972:     * numerico e trocar o tipo em runtime quebraria o InputMask e a
1973:     * aritmetica seguinte.
1974:     *
1975:     * Alem dos campos, limpa o estado que PERTENCE a este par de campos e que
1976:     * o legado nao tinha de limpar porque nao existia:
1977:     *   - as guardas de "valor nao mudou" dos tres lookups (sem isso, redigitar
1978:     *     o MESMO codigo depois de gravar nao revalidaria nada, porque
1979:     *     this_cUltimo*Validado ainda guardaria o valor da gravacao anterior);
1980:     *   - o vendedor localizado no BO, para que um Processar seguinte NAO
1981:     *     reaproveite a movimentacao da gravacao anterior (o form eh modal mas
1982:     *     NAO fecha entre uma troca e outra - o legado vivia o mesmo registro
1983:     *     por sessao).
1984:     *
1985:     * PROTECTED declarado de proposito, e nao por descuido: LimparCampos eh
1986:     * o ponto de extensao PROTECTED da FormBase (ela o chama em Novo() e em
1987:     * Excluir(), caminhos CRUD que este form OPERACIONAL nunca percorre), e
1988:     * PROTECTED na base vale para a subclasse mesmo sem modificador na
1989:     * redefinicao (regra #51 - medido: chamar de fora estoura "Property
1990:     * LIMPARCAMPOS is not found"). Chamadores: THIS.LimparCampos() dos
1991:     * handlers desta classe, que eh chamada INTERNA e nao sofre a restricao.
1992:     *==========================================================================
1993:         THIS.txt_4c_Emps.Value   = ""
1994:         THIS.txt_4c_Dopes.Value  = ""
1995:         THIS.txt_4c_Numes.Value  = 0
1996:         THIS.txt_4c_VndAnt.Value = ""
1997:         THIS.txt_4c_VndNew.Value = ""
1998: 
1999:         *-- Invalidacao de ESTADO: as guardas dos lookups de Operacao/Vendedor
2000:         *-- Novo e a movimentacao ja localizada no BO saem pelo MESMO funil que
2001:         *-- os tres InteractiveChange usam (Fase 8) - a regra eh uma so e mora
2002:         *-- num lugar so. Aqui sobram os dois itens que SO o reset completo
2003:         *-- apaga: a guarda da Empresa (a cascata nunca limpa a Empresa, que eh
2004:         *-- o campo de origem) e os campos de entrada guardados no BO.
2005:         THIS.InvalidarMovimentoLocalizado()
2006: 
2007:         THIS.this_cUltimoEmpsValidado = ""
2008: 
2009:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
2010:             THIS.this_oBusinessObject.this_cEmps         = ""
2011:             THIS.this_oBusinessObject.this_cDopes        = ""
2012:             THIS.this_oBusinessObject.this_nNumes        = 0
2013:             THIS.this_oBusinessObject.this_cVendedorNovo = ""
2014:         ENDIF
2015:     ENDPROC
2016: 
2017:     *==========================================================================
2018:     PROCEDURE Activate()
2019:     *==========================================================================
2020:     * O ".getEmps.SetFocus" com que o Init legado termina:
2021:     *
2022:     *   .getEmps.Value = [] ... .getVndNew.Value = []
2023:     *   .getEmps.SetFocus
2024:     *
2025:     * Por que NAO fica no Init/InicializarForm: ali o form ainda nao foi
2026:     * exibido (InicializarForm roda DENTRO do Init, antes do Show()) e SetFocus
2027:     * em controle de janela nao visivel estoura em runtime. Activate eh o
2028:     * primeiro evento que roda com a janela ja na tela.
2029:     *
2030:     * Por que a guarda this_lFocoInicialAplicado: Activate dispara a CADA
2031:     * ativacao, inclusive quando o FormBuscaAuxiliar MODAL de um dos tres
2032:     * lookups fecha e devolve o foco a esta tela. Sem a guarda, dispensar um
2033:     * picker jogaria o foco de volta na Empresa e o usuario perderia a posicao
2034:     * no meio do preenchimento.
2035:     *
2036:     * Dentro de TRY porque SetFocus falha quando o controle esta invisivel ou
2037:     * desabilitado, e foco inicial nao vale derrubar a abertura da tela; o
2038:     * CATCH nunca fica silencioso (regra #9), mas a falha eh de UX e nao de
2039:     * dado - por isso MsgAviso e nao MsgErro.
2040:     *==========================================================================
2041:         LOCAL loc_oErro
2042: 
2043:         DODEFAULT()
2044: 
2045:         IF !THIS.this_lFocoInicialAplicado
2046:             THIS.this_lFocoInicialAplicado = .T.
2047: 
2048:             TRY
2049:                 THIS.txt_4c_Emps.SetFocus()
2050:             CATCH TO loc_oErro
2051:                 MsgAviso("N" + CHR(227) + "o foi poss" + CHR(237) + ;
2052:                          "vel posicionar o foco no campo Empresa:" + CHR(13) + ;
2053:                          loc_oErro.Message, "Aten" + CHR(231) + CHR(227) + "o")
2054:             ENDTRY
2055:         ENDIF
2056:     ENDPROC
2057: 
2058:     *==========================================================================
2059:     PROCEDURE InvalidarMovimentoLocalizado()
2060:     *==========================================================================
2061:     * Funil da invalidacao de ESTADO que acompanha a cascata dos tres
2062:     * InteractiveChange (e tambem o LimparCampos). Duas coisas, que o legado
2063:     * nao precisava desfazer porque nao as tinha:
2064:     *
2065:     *   1) as guardas "valor nao mudou" dos lookups (this_cUltimo*Validado).
2066:     *      Elas existem porque LostFocus dispara SEMPRE, enquanto o Valid do
2067:     *      legado so rodava quando o conteudo mudava. Se o campo eh LIMPO pela
2068:     *      cascata e o usuario redigita o MESMO codigo, a guarda acharia que
2069:     *      nada mudou e o lookup nao revalidaria nada - o codigo entraria sem
2070:     *      conferencia.
2071:     *
2072:     *   2) a movimentacao JA localizada no BO. O legado era modal e vivia um
2073:     *      registro por sessao; aqui a tela NAO fecha entre uma troca e outra,
2074:     *      entao this_cEmpDopNums / this_cVendedorAnterior /
2075:     *      this_lVendedorAnteriorCarregado continuariam apontando para a chave
2076:     *      ANTERIOR depois de o usuario mexer na chave. Como Atualizar() recusa
2077:     *      gravar sem this_lVendedorAnteriorCarregado, baixar a flag aqui eh o
2078:     *      que garante que Processar nunca grave sobre a chave velha.
2079:     *
2080:     * Mora num lugar so (regra do guard no funil, nao em cada chamador): os
2081:     * tres handlers de cascata e o LimparCampos aplicam a MESMA regra.
2082:     *
2083:     * Metodo PUBLIC: chamado pelos handlers PUBLIC desta classe e alcancavel
2084:     * pelo harness de teste, que chama metodos direto no form, de fora da
2085:     * classe (regra #3) - PROTECTED falharia com "Property ... is not found".
2086:     *==========================================================================
2087:         THIS.this_cUltimoDopesValidado  = ""
2088:         THIS.this_cUltimoVndNewValidado = ""
2089: 
2090:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
2091:             THIS.this_oBusinessObject.this_cEmpDopNums                = ""
2092:             THIS.this_oBusinessObject.this_cVendedorAnterior          = ""
2093:             THIS.this_oBusinessObject.this_lVendedorAnteriorCarregado = .F.
2094:         ENDIF
2095:     ENDPROC
2096: 
2097:     *==========================================================================
2098:     PROCEDURE EmpsInteractiveChange()
2099:     *==========================================================================
2100:     * SIGMDVND.getEmps.InteractiveChange - transcricao literal:
2101:     *
2102:     *   ThisForm.getDopes.Value  = []
2103:     *   ThisForm.getNumes.Value  = 0
2104:     *   ThisForm.getVndAnt.Value = []
2105:     *   ThisForm.getVndNew.Value = []
2106:     *
2107:     * A Empresa eh a PRIMEIRA parte da chave posicional EmpDopNums, entao
2108:     * mexer nela desmancha a chave inteira e tudo o que dela derivava.
2109:     *
2110:     * getNumes volta a ZERO NUMERICO (nao string vazia): o TextBox eh numerico
2111:     * com InputMask "999999", e trocar o tipo em runtime quebraria a mascara e
2112:     * a aritmetica de ObterNumeroInformado().
2113:     *
2114:     * this_cUltimoEmpsValidado NAO eh zerado aqui: a Empresa eh justamente o
2115:     * campo que o usuario esta digitando, e o lookup dela roda no LostFocus
2116:     * logo a seguir, comparando o valor NOVO com o ultimo validado - zerar a
2117:     * guarda aqui nao mudaria o resultado e apagaria o unico registro de qual
2118:     * codigo de empresa ja passou pela conferencia.
2119:     *==========================================================================
2120:         THIS.txt_4c_Dopes.Value  = ""
2121:         THIS.txt_4c_Numes.Value  = 0
2122:         THIS.txt_4c_VndAnt.Value = ""
2123:         THIS.txt_4c_VndNew.Value = ""
2124: 
2125:         THIS.InvalidarMovimentoLocalizado()
2126:     ENDPROC
2127: 
2128:     *==========================================================================
2129:     PROCEDURE DopesInteractiveChange()
2130:     *==========================================================================
2131:     * SIGMDVND.getDopes.InteractiveChange - transcricao literal:
2132:     *
2133:     *   ThisForm.getNumes.Value  = 0
2134:     *   ThisForm.getVndAnt.Value = []
2135:     *   ThisForm.getVndNew.Value = []
2136:     *
2137:     * A Operacao eh a SEGUNDA parte da chave: a Empresa (digitada antes) fica
2138:     * de pe, o Numero e os dois vendedores caem. O legado NAO limpa a Empresa
2139:     * aqui - nao inventar.
2140:     *==========================================================================
2141:         THIS.txt_4c_Numes.Value  = 0
2142:         THIS.txt_4c_VndAnt.Value = ""
2143:         THIS.txt_4c_VndNew.Value = ""
2144: 
2145:         THIS.InvalidarMovimentoLocalizado()
2146:     ENDPROC
2147: 
2148:     *==========================================================================
2149:     PROCEDURE NumesInteractiveChange()
2150:     *==========================================================================
2151:     * SIGMDVND.getNumes.InteractiveChange - transcricao literal:
2152:     *
2153:     *   ThisForm.getVndAnt.Value = []
2154:     *   ThisForm.getVndNew.Value = []
2155:     *
2156:     * O Numero eh a ULTIMA parte da chave: so os dois vendedores caem.
2157:     *==========================================================================
2158:         THIS.txt_4c_VndAnt.Value = ""
2159:         THIS.txt_4c_VndNew.Value = ""
2160: 
2161:         THIS.InvalidarMovimentoLocalizado()
2162:     ENDPROC
2163: 
2164:     *==========================================================================
2165:     PROTECTED FUNCTION FormParaBO()
2166:     *==========================================================================
2167:     * Transfere para o BO os QUATRO campos digitaveis da tela, mais o grupo
2168:     * padrao de vendedores lido de SigCdPam na abertura:
2169:     *
2170:     *   txt_4c_Emps   -> this_cEmps         (SigMvCab.emps  char(3))
2171:     *   txt_4c_Dopes  -> this_cDopes        (SigMvCab.dopes char(20))
2172:     *   txt_4c_Numes  -> this_nNumes        (SigMvCab.numes numeric(6,0))
2173:     *   txt_4c_VndNew -> this_cVendedorNovo (valor gravado em vends char(10))
2174:     *
2175:     * txt_4c_VndAnt NAO entra: eh somente-leitura (o "When -> Return .F." do
2176:     * legado) e seu valor vem SEMPRE do banco, nunca da tela - transferi-lo de
2177:     * volta deixaria o log de alteracao mentir sobre o vendedor anterior.
2178:     *
2179:     * O ALLTRIM eh aplicado na GRAVACAO da property, nunca na montagem da
2180:     * chave: quem monta EmpDopNums eh o BO, com PADR na largura real de cada
2181:     * coluna (regra #42 - ALLTRIM nas PARTES encurta a chave e o WHERE devolve
2182:     * ZERO linha em silencio).
2183:     *
2184:     * O Numero passa por ObterNumeroInformado(), que normaliza Caractere para
2185:     * Numerico - aritmetica/ALLTRIM com o tipo trocado estoura o erro 11 do
2186:     * VFP9, e o .Value pode voltar string de um caminho que o atribua assim.
2187:     *
2188:     * Devolve LOGICAL e o chamador ABORTA quando ela eh .F.: FormParaBO que
2189:     * falha no meio e deixa o fluxo seguir grava registro PARCIAL (defeito
2190:     * silencioso, pior que a caixa de erro).
2191:     *

*-- Linhas 2215 a 2404:
2215:             loc_lSucesso = .F.
2216:             MsgErro(loc_oErro.Message + CHR(13) + ;
2217:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2218:                     "Procedure: " + loc_oErro.Procedure, ;
2219:                     "Erro em FormSIGMDVND.FormParaBO")
2220:         ENDTRY
2221: 
2222:         RETURN loc_lSucesso
2223:     ENDFUNC
2224: 
2225:     *==========================================================================
2226:     PROTECTED PROCEDURE BOParaForm()
2227:     *==========================================================================
2228:     * Sentido inverso, e SO do UNICO campo que o legado de fato copia do
2229:     * cursor para a tela (btnCarregar.Click):
2230:     *
2231:     *   ThisForm.getVndAnt.Value = LocalMvCab.Vends
2232:     *   ThisForm.getVndAnt.Refresh
2233:     *
2234:     * Por que Empresa / Operacao / Numero / Vendedor Novo NAO sao reescritos
2235:     * aqui: eles sao a ENTRADA do usuario, e este metodo roda DENTRO do funil
2236:     * de carga (CarregarDadosMovimento), que o botao "..." e o "Processar"
2237:     * disparam com a tela preenchida. Espelhar as properties de volta nesses
2238:     * quatro campos APAGARIA a digitacao em curso - o valor do BO eh o mesmo
2239:     * que acabou de sair deles, mas ja normalizado (ALLTRIM), e devolve-lo
2240:     * mudaria o conteudo sob o cursor do usuario sem nenhum ganho.
2241:     *
2242:     * O Refresh explicito eh do legado e eh necessario: atribuir .Value a um
2243:     * TextBox ReadOnly nao garante o repintar imediato.
2244:     *
2245:     * PROTECTED pelo mesmo motivo de FormParaBO (ponto de extensao da
2246:     * FormBase, regra #51). Chamador unico: THIS.CarregarDadosMovimento().
2247:     *==========================================================================
2248:         IF VARTYPE(THIS.this_oBusinessObject) != "O"
2249:             RETURN
2250:         ENDIF
2251: 
2252:         THIS.txt_4c_VndAnt.Value = THIS.this_oBusinessObject.this_cVendedorAnterior
2253:         THIS.txt_4c_VndAnt.Refresh()
2254:     ENDPROC
2255: 
2256:     *==========================================================================
2257:     PROCEDURE CarregarDadosMovimento()
2258:     *==========================================================================
2259:     * FUNIL de carga do movimento, equivalente ao corpo de btnCarregar.Click
2260:     * do legado depois das tres validacoes:
2261:     *
2262:     *   lcEdn = Padr(getEmps.Value,3) + Padr(getDopes.Value,20) + Str(getNumes.Value,6)
2263:     *   ThisForm.poDataMgr.CursorQuery('SigMvCab','LocalMvCab','EmpDopNums',lcEdn,'Vends')
2264:     *   If Not Used([LocalMvCab]) Or (Reccount([LocalMvCab]) < 1)  -> nao achou
2265:     *   ThisForm.getVndAnt.Value = LocalMvCab.Vends
2266:     *
2267:     * Tres passos: FormParaBO (tela -> BO) / BO.BuscarMovimento (monta a chave
2268:     * POSICIONAL de 29 caracteres e consulta SigMvCab) / BOParaForm (BO ->
2269:     * getVndAnt). A consulta propriamente dita mora no BO, que aplica PADR na
2270:     * largura REAL de cada coluna - ALLTRIM nas partes encurtaria a chave e o
2271:     * WHERE devolveria ZERO linha em silencio (regra #42).
2272:     *
2273:     * Existe como FUNIL, e nao duplicado nos dois botoes, porque "..." e
2274:     * "Processar" precisam EXATAMENTE da mesma carga: repetir o bloco faria um
2275:     * dos dois ficar para tras na primeira manutencao.
2276:     *
2277:     * Devolve .T. somente quando o movimento foi LOCALIZADO. NAO exibe a
2278:     * mensagem de "nao localizada" - quem decide avisar eh o chamador, porque
2279:     * o legado trata o caso de formas diferentes nos dois botoes.
2280:     *
2281:     * Nenhum RETURN dentro do TRY/CATCH (regra #1): loc_lAchou carrega o
2282:     * resultado e o unico RETURN fica DEPOIS do ENDTRY.
2283:     *
2284:     * Declarado PROCEDURE (nao FUNCTION) e devolvendo LOGICAL: em VFP9 os dois
2285:     * sao sinonimos, e PROCEDURE com RETURN eh o idioma do projeto (ver
2286:     * SIGMDVNDBO.Atualizar). Metodo PUBLIC: chamado pelos handlers de Click e
2287:     * alcancavel pelo harness de teste, que chama metodos direto no form, de
2288:     * fora da classe (regra #3).
2289:     *==========================================================================
2290:         LOCAL loc_lAchou, loc_oErro
2291:         loc_lAchou = .F.
2292: 
2293:         IF VARTYPE(THIS.this_oBusinessObject) != "O"
2294:             RETURN .F.
2295:         ENDIF
2296: 
2297:         *-- Sem conexao real (teste automatizado / validacao de UI) nao ha o
2298:         *-- que consultar: SQLEXEC com handle invalido dispara EXCECAO.
2299:         IF !THIS.ConexaoAtiva()
2300:             RETURN .F.
2301:         ENDIF
2302: 
2303:         IF !THIS.FormParaBO()
2304:             RETURN .F.
2305:         ENDIF
2306: 
2307:         TRY
2308:             loc_lAchou = THIS.this_oBusinessObject.BuscarMovimento()
2309: 
2310:             IF loc_lAchou
2311:                 THIS.BOParaForm()
2312:             ENDIF
2313:         CATCH TO loc_oErro
2314:             loc_lAchou = .F.
2315:             MsgErro(loc_oErro.Message + CHR(13) + ;
2316:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2317:                     "Procedure: " + loc_oErro.Procedure, ;
2318:                     "Erro ao carregar o vendedor atual")
2319:         ENDTRY
2320: 
2321:         RETURN loc_lAchou
2322:     ENDPROC
2323: 
2324:     *==========================================================================
2325:     PROCEDURE BtnCarregarClick()
2326:     *==========================================================================
2327:     * SIGMDVND.btnCarregar.Click (botao "..."): transcricao literal.
2328:     *
2329:     *   <as tres validacoes de ValidarCamposObrigatorios>
2330:     *   lcEdn = Padr(getEmps.Value,3) + Padr(getDopes.Value,20) + Str(getNumes.Value,6)
2331:     *   ThisForm.poDataMgr.CursorQuery('SigMvCab','LocalMvCab','EmpDopNums',lcEdn,'Vends')
2332:     *   If Not Used([LocalMvCab]) Or (Reccount([LocalMvCab]) < 1)
2333:     *       =MessageBox('A Operacao Informada Nao foi localizada!!!', ...)
2334:     *       ThisForm.getEmps.SetFocus
2335:     *       Return 0
2336:     *   EndIf
2337:     *   ThisForm.getVndAnt.Value = LocalMvCab.Vends
2338:     *   ThisForm.getVndAnt.Refresh
2339:     *
2340:     * A consulta mora no BO (SIGMDVNDBO.BuscarMovimento, metodo PUBLIC), que
2341:     * monta a chave POSICIONAL de 29 caracteres com PADR nas PARTES - aplicar
2342:     * ALLTRIM ali encurtaria a chave e o WHERE devolveria ZERO linha em
2343:     * silencio (regra #42). A sequencia tela -> BO -> consulta -> tela esta no
2344:     * FUNIL THIS.CarregarDadosMovimento() (Fase 8), compartilhado com o botao
2345:     * "Processar", que precisa exatamente da mesma carga.
2346:     *
2347:     * O legado NAO move o foco quando acha o registro (nao ha SetFocus no
2348:     * caminho de sucesso): o usuario fica no proprio "..." e vai de Tab para
2349:     * o campo seguinte. Nao inventar SetFocus aqui.
2350:     *
2351:     * Os RETURN de guarda ficam FORA do TRY/CATCH (regra #1) - aqui nao ha
2352:     * TRY nenhum: o funil ja trata a excecao da consulta.
2353:     *==========================================================================
2354:         IF !THIS.ValidarCamposObrigatorios()
2355:             RETURN
2356:         ENDIF
2357: 
2358:         IF !THIS.CarregarDadosMovimento()
2359:             THIS.AvisarMovimentoNaoLocalizado()
2360:         ENDIF
2361:     ENDPROC
2362: 
2363:     *==========================================================================
2364:     PROCEDURE BtnProcessarClick()
2365:     *==========================================================================
2366:     * SIGMDVND.cntBotoes.btnConfirmar.Click ("Processar"): grava a troca do
2367:     * vendedor. Transcricao do legado, na MESMA ordem:
2368:     *
2369:     *   <as tres validacoes de ValidarCamposObrigatorios>
2370:     *   lcEdn = Padr(getEmps.Value,3) + Padr(getDopes.Value,20) + Str(getNumes.Value,6)
2371:     *   If Messagebox([Confirma a alteracao do Vendedor?],4+32,[Atencao])<>6
2372:     *       Return .F.
2373:     *   Endif
2374:     *   =fGravarLog('T', [SIGMDVND], [ALTERAR], lcMsg, Usuar)
2375:     *   lcUpdate = [Update SigMvCab Set Vends = ']+lcVndNew+[' Where EmpDopNums = ']+lcEdn+[' ]
2376:     *   ... SqlExecute / Commit / Rollback ...
2377:     *   Messagebox([Gravacao Realizada.],0+64,[Aviso],5000)   ou
2378:     *   Messagebox('Favor reinicializar o processo.',16,'Falha na Conexao (Update)')
2379:     *   <limpa os cinco campos e volta o foco para getEmps>
2380:     *
2381:     * O log, o UPDATE, a auditoria e o commit/rollback estao em
2382:     * SIGMDVNDBO.Atualizar() (PUBLIC - regra #51); aqui ficam as validacoes,
2383:     * a confirmacao e as mensagens, com os textos do legado.
2384:     *
2385:     * MsgConfirma devolve LOGICAL (regra #7) - nunca comparar com 6.
2386:     *
2387:     * UMA divergencia DELIBERADA, documentada: o legado dispara o UPDATE sem
2388:     * conferir se a chave EXISTE, e SqlExecute devolve sucesso para um UPDATE
2389:     * que afetou ZERO linha - quem clicasse em Processar sem ter usado o "..."
2390:     * (ou com um numero inexistente) veria "Gravacao Realizada." sem nada ter
2391:     * sido gravado. Aqui a movimentacao eh LOCALIZADA antes (mesma consulta e
2392:     * MESMA mensagem do proprio botao "..." do legado), para nao reportar
2393:     * sucesso sem gravacao. Isso tambem garante que o "Anterior(...)" do log
2394:     * seja o vendedor REALMENTE gravado, e nao o campo de tela - que estaria
2395:     * vazio se o "..." nao tivesse sido acionado.
2396:     *
2397:     * O que NAO foi inventado: o legado nao exige vendedor NOVO preenchido
2398:     * (getVndNew.Valid aceita vazio e o devolve como []), e gravar vazio
2399:     * LIMPA o vendedor da movimentacao - SigMvCab.vends eh char(10) NOT NULL,
2400:     * entao string vazia eh valor valido. Acrescentar uma quarta validacao
2401:     * mudaria comportamento alcancavel pelo usuario (PILAR 1), por isso as
2402:     * guardas sao as TRES do legado e nada mais.
2403:     *
2404:     * A limpeza final eh INCONDICIONAL no legado (roda depois tanto do

*-- Linhas 2444 a 2566:
2444:                 loc_lGravou = .F.
2445:                 MsgErro(loc_oErro.Message + CHR(13) + ;
2446:                         "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2447:                         "Procedure: " + loc_oErro.Procedure, ;
2448:                         "Erro ao processar a troca de vendedor")
2449:             ENDTRY
2450:         ENDIF
2451: 
2452:         DO CASE
2453:             CASE !loc_lAchou
2454:                 *-- Nao grava nada e PRESERVA o que o usuario digitou
2455:                 THIS.AvisarMovimentoNaoLocalizado()
2456: 
2457:             CASE loc_lGravou
2458:                 MsgInfo("Grava" + CHR(231) + CHR(227) + "o Realizada.", "Aviso")
2459:                 THIS.LimparCampos()
2460:                 THIS.txt_4c_Emps.SetFocus()
2461: 
2462:             OTHERWISE
2463:                 *-- SIGMDVNDBO.Atualizar() ja exibe a falha do SQL Server e
2464:                 *-- marca this_lErroExibido; a mensagem do legado so sai
2465:                 *-- quando a base NAO falou nada (regra #20).
2466:                 IF !loc_oBO.this_lErroExibido
2467:                     MsgErro("Favor reinicializar o processo.", ;
2468:                             "Falha na Conex" + CHR(227) + "o (Update)")
2469:                 ENDIF
2470:                 THIS.LimparCampos()
2471:                 THIS.txt_4c_Emps.SetFocus()
2472:         ENDCASE
2473:     ENDPROC
2474: 
2475:     *==========================================================================
2476:     PROCEDURE BtnCancelarClick()
2477:     *==========================================================================
2478:     * SIGMDVND.cntBotoes.btnSair.Click: ThisForm.Release - e nada mais (o
2479:     * legado nao pergunta nada nem desfaz nada: a gravacao do Processar ja
2480:     * commitou e nao ha edicao em curso em cursor algum).
2481:     *
2482:     * Buttons(2) tem Cancel = .T. (ver ConfigurarBotoes), entao o ESC dispara
2483:     * este mesmo Click - igual ao ToolTipText "[Esc] Encerrar" do legado.
2484:     *
2485:     * Os cursores e o BO sao liberados no Destroy(), que o Release() dispara.
2486:     *==========================================================================
2487:         THIS.Release()
2488:     ENDPROC
2489: 
2490:     *==========================================================================
2491:     PROCEDURE TornarControlesVisiveis(par_oContainer)
2492:     *==========================================================================
2493:     * Torna visiveis, recursivamente, os controles criados por AddObject (que
2494:     * nascem com Visible = .F.). Sem lista de excecao: esta tela nao tem
2495:     * container flutuante nem controle que o legado mantenha oculto.
2496:     *
2497:     * NUNCA tocar THIS.Visible aqui: InicializarForm roda DENTRO do Init, antes
2498:     * do Show(), e exibir o form nesse ponto torna WindowType read-only.
2499:     *==========================================================================
2500:         LOCAL loc_nI, loc_oControl, loc_nP
2501: 
2502:         IF VARTYPE(par_oContainer) != "O"
2503:             par_oContainer = THIS
2504:         ENDIF
2505: 
2506:         FOR loc_nI = 1 TO par_oContainer.ControlCount
2507:             loc_oControl = par_oContainer.Controls(loc_nI)
2508: 
2509:             IF VARTYPE(loc_oControl) = "O"
2510:                 IF PEMSTATUS(loc_oControl, "Visible", 5)
2511:                     loc_oControl.Visible = .T.
2512:                 ENDIF
2513: 
2514:                 IF UPPER(loc_oControl.BaseClass) = "PAGEFRAME"
2515:                     FOR loc_nP = 1 TO loc_oControl.PageCount
2516:                         THIS.TornarControlesVisiveis(loc_oControl.Pages(loc_nP))
2517:                     ENDFOR
2518:                 ENDIF
2519: 
2520:                 IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND ;
2521:                    loc_oControl.ControlCount > 0
2522:                     THIS.TornarControlesVisiveis(loc_oControl)
2523:                 ENDIF
2524:             ENDIF
2525:         ENDFOR
2526:     ENDPROC
2527: 
2528:     *==========================================================================
2529:     PROCEDURE Destroy()
2530:     *==========================================================================
2531:     * Legado (SIGMDVND.Release): apenas DoDefault(). Aqui, alem do DODEFAULT()
2532:     * obrigatorio (FormBase.Destroy reconstroi os popups do menu principal),
2533:     * fecham-se os cursores que o BO popula e libera-se o proprio BO.
2534:     *==========================================================================
2535:         LOCAL loc_oErro
2536: 
2537:         TRY
2538:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
2539:                 IF USED(THIS.this_oBusinessObject.this_cCursorParametros)
2540:                     USE IN (THIS.this_oBusinessObject.this_cCursorParametros)
2541:                 ENDIF
2542:                 IF USED(THIS.this_oBusinessObject.this_cCursorMovimento)
2543:                     USE IN (THIS.this_oBusinessObject.this_cCursorMovimento)
2544:                 ENDIF
2545:                 IF USED(THIS.this_oBusinessObject.this_cCursorVendedores)
2546:                     USE IN (THIS.this_oBusinessObject.this_cCursorVendedores)
2547:                 ENDIF
2548:                 IF USED(THIS.this_oBusinessObject.this_cCursorHistorico)
2549:                     USE IN (THIS.this_oBusinessObject.this_cCursorHistorico)
2550:                 ENDIF
2551: 
2552:                 THIS.this_oBusinessObject = .NULL.
2553:             ENDIF
2554:         CATCH TO loc_oErro
2555:             MsgErro(loc_oErro.Message + CHR(13) + ;
2556:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
2557:                     "Procedure: " + loc_oErro.Procedure, ;
2558:                     "Erro em FormSIGMDVND.Destroy")
2559:         ENDTRY
2560: 
2561:         DODEFAULT()
2562:     ENDPROC
2563: 
2564: ENDDEFINE
2565: 
2566: *-- Fim de FormSIGMDVND.prg


### BO (C:\4c\projeto\app\classes\SIGMDVNDBO.prg):
*==============================================================================
* SIGMDVNDBO.prg
*
* Business Object para o form OPERACIONAL FormSIGMDVND ("Muda Vendedor").
*
* Funcao da tela (legado SIGMDVND.SCX): o usuario informa Empresa + Operacao
* (Movimentacao) + Numero, clica no botao "..." para CARREGAR o vendedor que
* esta gravado no movimento, informa o vendedor NOVO e clica em Processar para
* que o vendedor do movimento seja trocado.
*
* Tabela alterada: SigMvCab (coluna Vends char(10)), localizada pela chave
* POSICIONAL EmpDopNums char(29).
*
* Tabelas envolvidas:
*   SigMvCab  - cabecalho do movimento; coluna alterada (Vends)
*   SigCdPam  - parametros do sistema; GrPadVens = grupo padrao de vendedores
*   SigCdCli  - cadastro de contas; universo do lookup do vendedor novo
*   SigCdGcr  - grupos de conta; usado no INNER JOIN do lookup (Coletors)
*   SigCdAcJ  - acesso por job/usuario; subconsulta do lookup (Coletors = 10)
*   SigMvHst  - historico de movimento; cursor registrado pelo AddCursor do
*               Init legado (SigMvHst / CidChaves / CqSigMvHst)
*
* CHAVE POSICIONAL (CLAUDE.md regra #42): o legado monta
*   lcEdn = Padr(getEmps.Value, 3) + Padr(getDopes.Value, 20) + Str(getNumes.Value, 6)
* O padding FAZ PARTE da chave: 3 + 20 + 6 = 29 = SigMvCab.EmpDopNums char(29).
* PROIBIDO aplicar ALLTRIM nas PARTES - a chave encurta, o WHERE nunca casa e
* o UPDATE/SELECT devolve ZERO linha sem erro nenhum.
*==============================================================================

DEFINE CLASS SIGMDVNDBO AS BusinessBase

    *--------------------------------------------------------------------------
    * Campos da tela (SigMvCab)
    *--------------------------------------------------------------------------
    this_cEmps = ""                  && Empresa         - getEmps   / SigMvCab.emps  char(3)
    this_cDopes = ""                 && Movimentacao    - getDopes  / SigMvCab.dopes char(20)
    this_nNumes = 0                  && Numero          - getNumes  / SigMvCab.numes numeric(6,0)
    this_cVendedorAnterior = ""      && Vendedor Antigo - getVndAnt / SigMvCab.vends char(10) (somente leitura: When = .F. no legado)
    this_cVendedorNovo = ""          && Vendedor Novo   - getVndNew / valor gravado em SigMvCab.vends char(10)

    *--------------------------------------------------------------------------
    * Valores derivados
    *--------------------------------------------------------------------------
    this_cEmpDopNums = ""            && Chave posicional char(29) = PADR(Emps,3) + PADR(Dopes,20) + STR(Numes,6)
    this_cGrupoPadraoVendedores = "" && SigCdPam.GrPadVens char(10) - filtro obrigatorio do lookup de vendedor
    this_cRazaoVendedorNovo = ""     && SigCdCli.rclis char(50) do vendedor escolhido - exibicao do lookup, fora do UPDATE
    this_cMensagemLog = ""           && Texto do log de alteracao, no padrao do fGravarLog legado

    *--------------------------------------------------------------------------
    * Larguras das colunas no schema (origem da chave posicional).
    * Mantidas como propriedade para que a montagem da chave use o PADR com a
    * largura REAL da coluna, e para que a soma possa ser conferida contra os
    * 29 caracteres de SigMvCab.EmpDopNums.
    *--------------------------------------------------------------------------
    this_nTamEmps = 3                && SigMvCab.emps  char(3)
    this_nTamDopes = 20              && SigMvCab.dopes char(20)
    this_nTamNumes = 6               && STR(numes, 6) - SigMvCab.numes numeric(6,0)
    this_nTamChave = 29              && SigMvCab.empdopnums char(29) = 3 + 20 + 6

    *--------------------------------------------------------------------------
    * Estado
    *--------------------------------------------------------------------------
    this_lVendedorAnteriorCarregado = .F.  && .T. apos localizar o movimento e ler o vendedor atual
    this_lParametrosCarregados = .F.       && .T. apos ler SigCdPam.GrPadVens com sucesso

    *--------------------------------------------------------------------------
    * Cursores que este BO popula/consome (sem repetir literais no Form)
    *--------------------------------------------------------------------------
    this_cCursorParametros = "cursor_4c_Pam"          && LocalPam   - SigCdPam (GrPadVens)
    this_cCursorMovimento = "cursor_4c_MvCab"         && LocalMvCab - SigMvCab (Vends do movimento informado)
    this_cCursorVendedores = "cursor_4c_Vendedores"   && CrSigVends - universo do lookup de vendedor
    this_cCursorHistorico = "cursor_4c_Historico"     && CqSigMvHst - SigMvHst (AddCursor do Init legado)

    *--------------------------------------------------------------------------
    * Tabelas secundarias
    *--------------------------------------------------------------------------
    this_cTabelaHistorico = "SigMvHst"   && Tabela do AddCursor do Init legado
    this_cTabelaParametros = "SigCdPam"  && Parametros do sistema (GrPadVens)
    this_cTabelaContas = "SigCdCli"      && Cadastro de contas (universo do vendedor)

    *==========================================================================
    * Init - Construtor
    *
    * Nunca devolve .F.: no sistema novo o Form eh criado com CREATEOBJECT e um
    * Init de BO retornando .F. derruba a instanciacao do proprio Form. As
    * recusas do Init legado (sem conexao, GrPadVens vazio) sao condicoes de
    * AMBIENTE/dado, verificadas pelo Form no momento de usar, com a mensagem
    * em this_cMensagemErro.
    *==========================================================================
    PROCEDURE Init()
        DODEFAULT()

        *-- Nomes CORRETOS das propriedades herdadas de BusinessBase
        THIS.this_cTabela = "SigMvCab"
        THIS.this_cCampoChave = "EmpDopNums"

        RETURN .T.
    ENDPROC

    *==========================================================================
    * MontarChaveEmpDopNums - Monta a chave POSICIONAL de SigMvCab
    *
    *   par_cEmps  - codigo da empresa   (SigMvCab.emps  char(3))
    *   par_cDopes - codigo da operacao  (SigMvCab.dopes char(20))
    *   par_nNumes - numero do movimento (SigMvCab.numes numeric(6,0))
    *
    * Equivalente literal ao legado:
    *   Padr(getEmps.Value, 3) + Padr(getDopes.Value, 20) + Str(getNumes.Value, 6)
    *
    * O PADDING faz parte da chave (CLAUDE.md regra #42): aplicar ALLTRIM nas
    * partes produz chave curta que nunca casa com o valor gravado, e o
    * SELECT/UPDATE devolve ZERO linha em silencio. Argumento omitido cai na
    * propriedade correspondente do proprio BO.
    *==========================================================================
    FUNCTION MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_cChave

        loc_cEmps = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, THIS.this_cEmps)
        loc_cDopes = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, THIS.this_cDopes)
        loc_nNumes = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, THIS.this_nNumes)

        *-- PADR nas partes com a largura da COLUNA; STR fixo em 6 posicoes
        loc_cChave = PADR(loc_cEmps, THIS.this_nTamEmps) + ;
                     PADR(loc_cDopes, THIS.this_nTamDopes) + ;
                     STR(loc_nNumes, THIS.this_nTamNumes)

        RETURN loc_cChave
    ENDFUNC

    *==========================================================================
    * ObterChavePrimaria - Chave usada pela auditoria de BusinessBase
    *==========================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN THIS.MontarChaveEmpDopNums()
    ENDFUNC

    *==========================================================================
    * CarregarDoCursor - Mapeia as colunas do cursor_4c_MvCab (populado por
    * BuscarMovimento) para as propriedades de exibicao. O cursor so traz as
    * duas colunas que o legado le em CursorQuery('SigMvCab', 'LocalMvCab',
    * 'EmpDopNums', lcEdn, 'Vends') - a chave e o vendedor atual do movimento.
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cEmpDopNums = ALLTRIM(TratarNulo(empdopnums, ""))
            THIS.this_cVendedorAnterior = ALLTRIM(TratarNulo(vends, ""))

            THIS.this_lVendedorAnteriorCarregado = .T.
            THIS.this_lNovoRegistro = .F.
            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * BuscarMovimento - Localiza o movimento pela chave POSICIONAL e carrega
    * o vendedor atual (getVndAnt do legado). Equivalente a btnCarregar.Click:
    *
    *   lcEdn = Padr(getEmps.Value,3) + Padr(getDopes.Value,20) + Str(getNumes.Value,6)
    *   ThisForm.poDataMgr.CursorQuery('SigMvCab','LocalMvCab','EmpDopNums',lcEdn,'Vends')
    *   If Not Used('LocalMvCab') Or Reccount('LocalMvCab') < 1
    *       MessageBox('A Operacao Informada Nao foi localizada!!!', ...)
    *   Else
    *       getVndAnt.Value = LocalMvCab.Vends
    *
    * Metodo PUBLIC (regra #51): o Form chama direto, de fora do BO.
    *
    * Parametros omitidos reaproveitam o que ja estiver em this_cEmps/
    * this_cDopes/this_nNumes (chamada sem argumento, so para re-executar a
    * mesma busca).
    *==========================================================================
    FUNCTION BuscarMovimento(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cChave, loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        THIS.this_cMensagemErro = ""
        THIS.this_lVendedorAnteriorCarregado = .F.

        THIS.this_cEmps = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, THIS.this_cEmps)
        THIS.this_cDopes = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, THIS.this_cDopes)
        THIS.this_nNumes = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, THIS.this_nNumes)

        TRY
            loc_cChave = THIS.MontarChaveEmpDopNums()
            THIS.this_cEmpDopNums = loc_cChave

            IF USED(THIS.this_cCursorMovimento)
                USE IN (THIS.this_cCursorMovimento)
            ENDIF

            loc_cSQL = "SELECT empdopnums, vends FROM SigMvCab WHERE empdopnums = " + ;
                EscaparSQL(loc_cChave)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorMovimento)

            IF loc_nResultado > 0 AND USED(THIS.this_cCursorMovimento) AND ;
                    RECCOUNT(THIS.this_cCursorMovimento) > 0
                THIS.CarregarDoCursor(THIS.this_cCursorMovimento)
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "A opera" + CHR(231) + CHR(227) + "o informada n" + ;
                    CHR(227) + "o foi localizada!!!"
            ENDIF

            IF USED(THIS.this_cCursorMovimento)
                USE IN (THIS.this_cCursorMovimento)
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    * Atualizar - Grava a troca do vendedor (btnConfirmar.Click, linha a
    * linha):
    *   1) Log no padrao do fGravarLog legado (wrapper no-op - a auditoria de
    *      fato eh RegistrarAuditoria/LogAuditoria, abaixo)
    *   2) UPDATE SigMvCab SET Vends = <novo> WHERE EmpDopNums = <chave>
    *   3) RegistrarAuditoria("UPDATE") + commit, ou rollback em caso de falha
    *
    * Exige que BuscarMovimento() ja tenha localizado o movimento (o legado
    * so chega ao Update depois do botao "..." ter preenchido getVndAnt).
    * NUNCA RETURN dentro do TRY/CATCH (regra #1) - loc_lContinuar decide o
    * fluxo, e o commit/rollback eh definido uma unica vez no fim.
    *==========================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_lContinuar, loc_oErro, loc_cMsgLog

        loc_lSucesso = .F.

        IF !THIS.this_lVendedorAnteriorCarregado OR EMPTY(ALLTRIM(NVL(THIS.this_cEmpDopNums, "")))
            THIS.this_cMensagemErro = "A movimenta" + CHR(231) + CHR(227) + "o ainda n" + ;
                CHR(227) + "o foi localizada."
            RETURN .F.
        ENDIF

        loc_lContinuar = .T.

        TRY
            *-- 1) Log no padrao do legado: fGravarLog('T', 'SIGMDVND',
            *--    'ALTERAR', lcMsg, Usuar) (btnConfirmar.Click:618-620)
            loc_cMsgLog = "Vendedor : " + ALLTRIM(THIS.this_cEmpDopNums) + " *** Anterior(" + ;
                ALLTRIM(THIS.this_cVendedorAnterior) + "," + ALLTRIM(THIS.this_cVendedorNovo) + ") *** "
            THIS.this_cMensagemLog = loc_cMsgLog
            fGravarLog("T", "SIGMDVND", "ALTERAR", loc_cMsgLog, gc_4c_UsuarioLogado)

            *-- 2) UPDATE SigMvCab (btnConfirmar.Click:622)
            loc_cSQL = "UPDATE SigMvCab SET vends = " + EscaparSQL(THIS.this_cVendedorNovo) + ;
                " WHERE empdopnums = " + EscaparSQL(THIS.this_cEmpDopNums)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado < 0
                THIS.this_cMensagemErro = "N" + CHR(227) + "o foi poss" + CHR(237) + ;
                    "vel gravar o vendedor:" + CHR(13) + CapturarErroSQL()
                MsgErro(THIS.this_cMensagemErro, "Erro SQL")
                THIS.this_lErroExibido = .T.
                loc_lContinuar = .F.
            ENDIF

            *-- 3) Auditoria + commit/rollback (btnConfirmar.Click:623-638)
            IF loc_lContinuar
                THIS.RegistrarAuditoria("UPDATE")
                SQLCOMMIT(gnConnHandle)
                THIS.this_cVendedorAnterior = THIS.this_cVendedorNovo
                loc_lSucesso = .T.
            ELSE
                SQLROLLBACK(gnConnHandle)
            ENDIF
        CATCH TO loc_oErro
            SQLROLLBACK(gnConnHandle)
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message, "Erro")
            THIS.this_lErroExibido = .T.
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    * CarregarParametros - Le SigCdPam.grpadvens (grupo padrao de vendedores)
    *
    * Equivalente ao trecho final do Init legado:
    *   ThisForm.poDataMgr.CursorQuery([SigCdPam],[LocalPam],.f.,.f.,[GrPadVens])
    *   Go Top In LocalPam
    *   If Empty(LocalPam.GrPadVens) -> recusa a tela
    *
    * SigCdPam eh tabela de parametros de LINHA UNICA: nao leva WHERE Emps
    * (a coluna nao existe la). Devolve .T. quando a leitura TEVE SUCESSO -
    * grupo vazio eh dado valido lido com sucesso, e quem decide recusar a
    * tela eh o Form, com a mensagem do legado.
    *
    * Metodo PUBLIC (regra #51): o Form chama direto, de fora do BO.
    *==========================================================================
    FUNCTION CarregarParametros()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        THIS.this_cMensagemErro = ""
        THIS.this_lParametrosCarregados = .F.

        TRY
            IF USED(THIS.this_cCursorParametros)
                IF CURSORGETPROP("Buffering", THIS.this_cCursorParametros) > 1
                    TABLEREVERT(.T., THIS.this_cCursorParametros)
                ENDIF
                USE IN (THIS.this_cCursorParametros)
            ENDIF

            loc_cSQL = "SELECT grpadvens FROM SigCdPam"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, THIS.this_cCursorParametros)

            IF loc_nResultado > 0 AND USED(THIS.this_cCursorParametros) AND ;
                    RECCOUNT(THIS.this_cCursorParametros) > 0
                SELECT (THIS.this_cCursorParametros)
                GO TOP
                THIS.this_cGrupoPadraoVendedores = ALLTRIM(TratarNulo(grpadvens, ""))
                THIS.this_lParametrosCarregados = .T.
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!!"
            ENDIF

            IF USED(THIS.this_cCursorParametros)
                USE IN (THIS.this_cCursorParametros)
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message, "Erro ao ler os par" + CHR(226) + ;
                    "metros do sistema (SigCdPam)")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *-- Inserir() NAO e sobrescrito: o legado (btnConfirmar.Click) so altera
    *-- o Vends de um SigMvCab que JA existe (localizado por BuscarMovimento) -
    *-- nunca cria um cabecalho de movimento novo. O comportamento herdado da
    *-- BusinessBase para Inserir() permanece o correto.

ENDDEFINE

*-- Fim de SIGMDVNDBO.prg

