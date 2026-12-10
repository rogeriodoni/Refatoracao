# CORRIGIR ERRO DE RUNTIME VFP9

## TAREFA OBRIGATORIA
O formulario VFP9 apresentou erro de runtime durante teste automatizado.
Voce DEVE corrigir o erro e salvar os arquivos corrigidos usando Write tool.

## ERRO DETECTADO
- Etapa: 06_testForm
- Tentativa: 2/10
- Mensagem: Teste de formulario falhou com exit code 1.

## CONTEXTO DO ERRO

### LOG DA ETAPA (06_testForm):
[2026-12-10 02:19:44] [INFO] === VFP EXECUTOR v2.0 ===
[2026-12-10 02:19:44] [INFO] Config FPW: (nao fornecido)
[2026-12-10 02:19:44] [INFO] Script PRG: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-10 02:19:44] [INFO] Timeout: 300 segundos
[2026-12-10 02:19:44] [INFO] Wrapper PRG criado para parametros: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_uwl0sulu.prg
[2026-12-10 02:19:44] [INFO] Conteudo do wrapper:
[2026-12-10 02:19:44] [INFO] * Auto-generated wrapper for parameters
* Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
* Parameters: 'FormSIGMDVND', 'C:\4c\tasks\task859\logs\06_testForm.log'

* Anti-dialog protections for unattended execution
SET SAFETY OFF
SET RESOURCE OFF
SET TALK OFF
SET NOTIFY OFF
SYS(2335, 0)

DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSIGMDVND', 'C:\4c\tasks\task859\logs\06_testForm.log'
QUIT

[2026-12-10 02:19:44] [INFO] Comando VFP: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_uwl0sulu.prg
[2026-12-10 02:19:44] [INFO] VFP output esperado em: C:\4c\tasks\task859\vfp_output.txt
[2026-12-10 02:19:44] [INFO] Executando Visual FoxPro 9...
[2026-12-10 02:19:44] [INFO] Comando completo: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_uwl0sulu.prg
[2026-12-10 02:19:44] [INFO] Executando: VFP9.EXE -T C:\Users\roger\AppData\Local\Temp\vfp_wrapper_uwl0sulu.prg
[2026-12-10 02:19:44] [INFO] Timeout configurado: 300 segundos
=== TESTE DE FORMULARIO ===
Classe: FormSIGMDVND
Inicio: 10/12/2026 02:19:44

[ETAPA 1] Carregando dependencias...
OK - Dependencias carregadas

[ETAPA 1B] Conectando ao banco de dados...
ERRO - Falha na conexao SQL:
       Codigo: 1526
       Mensagem: Connectivity error: [Microsoft][ODBC SQL Server Driver][DBNETLIB]SQL Server inexistente ou acesso negado.

=== RESULTADO DO TESTE ===
Fim: 10/12/2026 02:20:54
Duracao: 70 segundos
Return Code: 1
Status: ERRO AO CRIAR OBJETO

===========================
[2026-12-10 02:20:54] [INFO] VFP9 finalizou normalmente com exit code: 
[2026-12-10 02:20:54] [INFO] VFP9 finalizado em 70.2217342 segundos
[2026-12-10 02:20:54] [INFO] Exit Code: 
[2026-12-10 02:20:54] [INFO] 
[2026-12-10 02:20:54] [INFO] Arquivos temporarios preservados para inspecao:
[2026-12-10 02:20:54] [INFO]   Wrapper.prg: C:\Users\roger\AppData\Local\Temp\vfp_wrapper_uwl0sulu.prg
[2026-12-10 02:20:54] [INFO] 
[2026-12-10 02:20:54] [INFO] === Conteudo do Wrapper.prg temporario ===
[2026-12-10 02:20:54] [INFO] * Auto-generated wrapper for parameters
[2026-12-10 02:20:54] [INFO] * Script: C:\4c\automation\vfp_helpers\TestFormWrapper.prg
[2026-12-10 02:20:54] [INFO] * Parameters: 'FormSIGMDVND', 'C:\4c\tasks\task859\logs\06_testForm.log'
[2026-12-10 02:20:54] [INFO] 
[2026-12-10 02:20:54] [INFO] * Anti-dialog protections for unattended execution
[2026-12-10 02:20:54] [INFO] SET SAFETY OFF
[2026-12-10 02:20:54] [INFO] SET RESOURCE OFF
[2026-12-10 02:20:54] [INFO] SET TALK OFF
[2026-12-10 02:20:54] [INFO] SET NOTIFY OFF
[2026-12-10 02:20:54] [INFO] SYS(2335, 0)
[2026-12-10 02:20:54] [INFO] 
[2026-12-10 02:20:54] [INFO] DO "C:\4c\automation\vfp_helpers\TestFormWrapper" WITH 'FormSIGMDVND', 'C:\4c\tasks\task859\logs\06_testForm.log'
[2026-12-10 02:20:54] [INFO] QUIT
[2026-12-10 02:20:54] [INFO] 
[2026-12-10 02:20:54] [INFO] === Fim do Wrapper.prg ===
[2026-12-10 02:20:54] [WARN] AVISO: VFP9 retornou exit code  (normal para VFP9 GUI - validar pelo arquivo de saida)



## ERROS COMUNS E SOLUCOES (Consultar CLAUDE.md)
- "Property PAGE1 is not found" -> Definir .PageCount ANTES de acessar .Page1
- "Property BACKCOLOR is not found" em PageFrame -> Remover BackColor do PageFrame, usar Page1.BackColor
- "RETURN/RETRY not allowed in TRY/CATCH" -> Usar variavel loc_lResultado e RETURN fora do TRY
- "Property ALLOWDELETE is not found" -> Grid VFP9 nao tem AllowDelete/AllowEdit/AllowAddNew
- "Property VISIBLE is not found" em Page -> Pages NAO tem .Visible, apenas PageFrame tem
- "Property ERASEPAGE is not found" -> PageFrame NAO tem ErasePage
- "Unknown member BUTTON1" -> OptionGroup: usar .Buttons(1) ao inves de .Button1
- "Property FONTNAME is not found" em OptionGroup -> OptionGroup NAO tem FontName/FontSize, definir nas Buttons(N)
- "Property FONTNAME is not found" em Grid -> SetAll("FontName",...,"Column") invalido, usar Grid.FontName diretamente
- "Alias XXX is not found" -> Criar cursor ANTES de definir ControlSource
- "Property THIS_CNOMETABELA is not found" -> Usar this_cTabela (nao this_cNomeTabela)
- "Property OBTERTODOS is not found" -> Usar Buscar("") (nao ObterTodos)
- "Property RELEASE is not found" -> Custom/BO NAO tem Release(), usar = .NULL.
- "Function argument value, type, or count is invalid" em FormParaBO -> Se TextBox.Value ja eh numerico, NAO usar VAL()
- "Unknown member PAGE1" apos WITH PageFrame -> Mover config das Pages para FORA do WITH block
- "PAGE1" ou "COLUMN1" apos .Name -> NUNCA usar .Name em Pages ou Columns (rename quebra TODAS as referencias .Page1/.Column1 no resto do codigo)
- BINDEVENT nao funciona -> Metodo deve ser PUBLIC (sem PROTECTED)
- "Incorrect syntax near" em SQL com EscaparSQL/FormatarDataSQL -> Estas funcoes JA INCLUEM aspas. NUNCA adicionar aspas extras: usar campo = " + EscaparSQL(val), NAO campo = '" + EscaparSQL(val) + "'"
- TIMEOUT sem mensagem de erro visivel -> Provavelmente dialog modal de erro travando VFP

## REGRAS OBRIGATORIAS
- Corrigir APENAS o erro indicado, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- NAO alterar nomes de tabelas/colunas do banco (PILAR 2)
- Manter nomenclatura padronizada _4c_ (PILAR 3)
- Strings SQL longas DEVEM ser quebradas com `+;` (continuation) a cada 3-4 campos - NUNCA numa unica linha
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSIGMDVND.prg):
*==============================================================================
* FormSIGMDVND.prg - Form OPERACIONAL: "Muda Vendedor"
* Migrado de: SIGMDVND.SCX
* Herda de: FormBase
*
* FASE 6/8 - LOOKUPS: EMPRESA (fAcessoEmpresa), MOVIMENTACAO (fAcessoMovmto)
* E VENDEDOR NOVO (SigCdCli filtrado por grpadvens)
*
* Pilares:
*   UX     -> layout IDENTICO ao legado (718x195, sem TitleBar/ControlBox/
*             MaxButton/MinButton, cabecalho cinza com o titulo duplicado
*             sombra preta + texto branco, fundo new_background.jpg)
*   BANCO  -> SigMvCab (coluna vends char(10)) via SIGMDVNDBO; parametro
*             SigCdPam.grpadvens char(10); nomes EXATOS do schema
*   CODIGO -> FormBase + SIGMDVNDBO, nomenclatura _4c_ / loc_ / par_ / this_
*
* FUNCAO DA TELA (legado SIGMDVND.SCX):
*   o usuario informa Empresa (getEmps) + Movimentacao (getDopes) + Numero
*   (getNumes), clica no botao "..." (btnCarregar) para CARREGAR o vendedor
*   gravado hoje no movimento (getVndAnt, somente leitura - When = .F.),
*   informa o vendedor NOVO (getVndNew, com lookup em SigCdCli filtrado pelo
*   grupo padrao de vendedores) e clica em "Processar" (btnConfirmar) para
*   gravar a troca em SigMvCab.vends.
*
* LAYOUT FLAT (OPERACIONAL): o SCX legado herda de "form" GENERICO e NAO
* possui PageFrame nenhum - todos os controles penduram direto na Form, sobre
* um cabecalho (cntSombra) e quatro Shapes de moldura. Portanto NAO existe
* par Page1=Lista / Page2=Dados a construir, e nenhum PageFrame eh criado:
* inventar um violaria o PILAR 1 e a regra "NUNCA inventar o que o legado nao
* tem". A estrutura base desta fase eh o cabecalho (cnt_4c_Sombra), a classe
* sobre FormBase, o Init/InicializarForm/Destroy e a instanciacao do BO.
*
* ENTREGUE NA FASE 3/8:
*   - DEFINE CLASS sobre FormBase com as propriedades visuais do legado
*   - Init()                    -> titulo + modo da janela, delega ao FormBase
*   - ValidarParametros()       -> guarda de conexao do Init legado
*   - InicializarForm()         -> fundo, BO, cabecalho, parametros do sistema
*   - CarregarParametrosSistema -> SigCdPam.grpadvens (recusa do Init legado)
*   - ConfigurarLayout()        -> orquestra as regioes da tela
*   - ConfigurarCabecalho()     -> cnt_4c_Sombra + os dois labels do titulo
*   - TornarControlesVisiveis() -> AddObject nasce com Visible = .F.
*   - Destroy()                 -> fecha cursores, libera o BO, DODEFAULT()
*
* ENTREGUE NA FASE 4/8:
*   - ConfigurarBotoes()      -> cmg_4c_Botoes (CommandGroup, ButtonCount=2):
*     Buttons(1) = Processar (Command2 do dump, Left=5, a esquerda) e
*     Buttons(2) = Cancelar (Command1 do dump, Left=80, a direita) - a
*     ORDEM no dump eh essa, nao a ordem dos registros Command1/Command2
*     (mesmo padrao do form irmao FormSIGMDVLR/SIGMDSTS, regra #31).
*   - ConfigurarBtnCarregar() -> cmd_4c_BtnCarregar, botao avulso "..."
*     (classe fwbtnp no legado - sem .Picture: nem o SCX nem a classe
*     declaram um, e inventar nome de icone viola a regra #25).
*
* ENTREGUE NESTA FASE (5/8) - TODOS os controles restantes do dump:
*   - ConfigurarMolduras()      -> shp_4c_Shape1 / Shape3 / Shape4 / Shape2,
*     as 4 molduras (Shape transparente, so a linha de borda).
*   - ConfigurarCampos()        -> os 5 Labels (lbl_4c_Say1 "Movimentacao :",
*     lbl_4c_Label1 "Antigo", lbl_4c_Label2 "Novo", lbl_4c_Label3 e
*     lbl_4c_Label5 "Vendedor :") e os 5 TextBox (txt_4c_Dopes, txt_4c_Emps,
*     txt_4c_Numes, txt_4c_VndAnt somente-leitura, txt_4c_VndNew).
*   - AplicarOrdemTabulacao()   -> TabIndex de todos os filhos diretos, num
*     unico passe ascendente apos TODOS os AddObject, com os valores
*     EFETIVOS medidos no VFP9 (ver o cabecalho do metodo).
*   - ConfigurarLayout()        -> reordenado para a ordem dos REGISTROS do
*     SCX (= z-order do legado), porque btnCarregar fica DENTRO do
*     retangulo de Shape1 e precisa nascer DEPOIS da moldura.
*
*   Esta fase entrega os 10 controles de dados de uma vez (nao "a primeira
*   metade"): a tela tem 17 controles no total e dividir a lista deixaria
*   labels sem o campo que rotulam - o que impediria conferir sobreposicao
*   (regras #23/#28) e fecharia a fase com a tela incompleta.
*
*   Nenhum evento eh ligado na Fase 5: BINDEVENT/Valid/InteractiveChange e os
*   Click (Processar/Cancelar/Carregar) ficaram para as Fases 6 a 8.
*
* ENTREGUE NESTA FASE (6/8) - os TRES lookups que o dump do legado valida
* no Valid de campo (fAcessoEmpresa/fAcessoMovmto/consulta a SigCdCli), via
* BINDEVENT LostFocus (regra #47: Valid roda ao SAIR do campo) + KeyPress
* F4 (regra: teste da tecla obrigatorio, senao o picker abriria a cada
* caractere digitado):
*
*   - ConfigurarEventos()        -> liga os tres pares LostFocus/KeyPress,
*     chamado por ULTIMO em ConfigurarLayout() (depois de TODOS os
*     AddObject - BINDEVENT resolve o delegate no momento do bind).
*   - ConexaoAtiva() / ObterUsuarioLogado() -> guardas compartilhadas pelos
*     tres lookups (equivalentes a checar poDataMgr e ao PUBLIC "Usuar" do
*     legado, que no sistema novo eh gc_4c_UsuarioLogado).
*   - SIGMDVND.getEmps.Valid = fAcessoEmpresa(Usuar, 'C', This.Value, This):
*     ValidarEmpsLostFocus() + EmpsKeyPress() + AbrirLookupEmps() +
*     ObterFiltroAcessoEmpresa() - fAcessoEmpresa NAO foi portada; a
*     substituicao canonica (igual ao form irmao FormSIGMDVLR) eh consulta
*     exata em SigCdEmp (Cemps) + FormBuscaAuxiliar sobre o MESMO universo
*     filtrado por acesso que Framework\sigacess.PRG:732 monta.
*   - SIGMDVND.getDopes.Valid = fAcessoMovmto(Usuar, This.Value, This):
*     ValidarDopesLostFocus() + DopesKeyPress() + AbrirLookupDopes() +
*     ObterFiltroAcessoMovimento() - mesma substituicao, universo em
*     SigCdOpe (Dopes, tabela SINGLE-COLUMN - regra "sigcdope_single_
*     column": NAO existe descrs/descrs nela), filtrado pelo
*     Framework\sigacess.PRG:508.
*   - SIGMDVND.getVndNew.Valid (consulta propria, sem funcao global):
*     ValidarVndNewLostFocus() + VndNewKeyPress() +
*     AbrirLookupVendedorNovo() + MontarSQLVendedores() - TRANSCRICAO
*     LITERAL (regra #17) do SELECT + INNER JOIN SigCdGcr + subconsulta de
*     acesso por Job em SigCdAcJ que o dump declara, incluindo o filtro
*     THIS.this_cGrupoPadraoVendedores (SigCdPam.grpadvens, carregado na
*     Fase 3 por CarregarParametrosSistema). O legado usa This.Value (o
*     PROPRIO codigo em validacao) no "d.Usuars = ..." - nao o usuario
*     logado - e isso e TRANSCRITO como esta, sem "corrigir" para Usuar.
*     Sem picker generico (par_cTabela): a consulta tem JOIN, entao o
*     lookup usa a API manual do FormBuscaAuxiliar (CREATEOBJECT sem
*     parametros + DefinirCursor + Mostrar - regra #37 fallback manual),
*     reproduzindo as 5 colunas do fwbuscaint legado (Iclis/Rclis/grupos/
*     Cpfs/Situas).
*
*   Universo vazio (0 vendedores no grupo padrao, ou nenhuma empresa/
*   operacao liberada) NAO eh erro: o campo digitado NUNCA eh apagado nem
*   avisado - so o picker abre (regra #50), igual ao legado (Seek +
*   fwBuscaSel/fwbuscaint, sem MessageBox).
*
* ENTREGUE NESTA FASE (7/8) - os eventos principais dos BOTOES, isto eh o
* Click dos TRES botoes que o legado tem (nao existem Incluir / Alterar /
* Visualizar / Excluir: o SCX herda de "form" generico, nao de frmcadastro,
* e nao ha barra CRUD nenhuma a portar - inventa-la violaria o PILAR 1):
*
*   - ConfigurarEventos()        -> + os tres BINDEVENT de "Click"
*     (cmd_4c_BtnCarregar e cmg_4c_Botoes.Buttons(1)/Buttons(2)).
*   - ValidarCamposObrigatorios() -> FUNIL com as TRES validacoes que o
*     legado repete identicas no topo de btnCarregar.Click e de
*     btnConfirmar.Click (Empresa / Operacao / Codigo + SetFocus no campo
*     que faltou).
*   - ObterNumeroInformado()     -> getNumes como NUMERICO, tolerando
*     Caractere (erro 11 do VFP9 em ALLTRIM/aritmetica de tipo trocado).
*   - AvisarMovimentoNaoLocalizado() -> a mensagem do legado para chave
*     EmpDopNums sem cabecalho, com o detalhe tecnico do BO anexado quando
*     a falha NAO foi "nao localizada" (regra #9).
*   - LimparCampos()             -> os cinco campos do reset legado, mais as
*     guardas de lookup e o estado do BO (o form NAO fecha entre uma troca e
*     outra, ao contrario do legado modal de um registro). PROTECTED: eh o
*     ponto de extensao de mesmo nome da FormBase, e PROTECTED na base vale
*     para a subclasse (regra #51) - so os handlers desta classe o chamam.
*   - BtnCarregarClick()         -> botao "...": localiza a movimentacao pela
*     chave POSICIONAL (BO.BuscarMovimento) e joga SigMvCab.vends em
*     txt_4c_VndAnt.
*   - BtnProcessarClick()        -> validacoes + confirmacao + log + UPDATE
*     de SigMvCab.vends + auditoria + commit/rollback (BO.Atualizar) +
*     mensagens e reset do legado.
*   - BtnCancelarClick()         -> THIS.Release() (ThisForm.Release legado);
*     Cancel = .T. no Buttons(2) faz o ESC cair aqui.
*
*   DIVERGENCIA DELIBERADA (documentada em BtnProcessarClick): o legado
*   dispara o UPDATE sem conferir se a chave existe, e um UPDATE que afeta
*   ZERO linha devolve sucesso - quem clicasse em Processar sem usar o "..."
*   veria "Gravacao Realizada." sem nada gravado. Aqui a movimentacao eh
*   localizada antes, com a MESMA consulta e a MESMA mensagem do proprio
*   botao "..." do legado.
*
* ENTREGUE NESTA FASE (8/8) - os eventos AUXILIARES que faltavam e a
* consolidacao final do arquivo:
*
*   - ConfigurarEventos()        -> + os TRES BINDEVENT de
*     "InteractiveChange" (txt_4c_Emps / txt_4c_Dopes / txt_4c_Numes).
*   - EmpsInteractiveChange()    -> SIGMDVND.getEmps.InteractiveChange:
*     limpa Operacao + Numero + Antigo + Novo.
*   - DopesInteractiveChange()   -> SIGMDVND.getDopes.InteractiveChange:
*     limpa Numero + Antigo + Novo.
*   - NumesInteractiveChange()   -> SIGMDVND.getNumes.InteractiveChange:
*     limpa Antigo + Novo.
*     Os tres sao a CASCATA de invalidacao do legado: mexer num campo da
*     chave desmancha tudo o que dependia dele. Junto com os campos, cada
*     um invalida o estado que o legado NAO tinha de invalidar porque nao
*     existia - as guardas "valor nao mudou" dos lookups (sem isso,
*     redigitar o MESMO codigo depois da limpeza nao revalidaria nada) e a
*     movimentacao JA localizada no BO (sem isso, this_cEmpDopNums ficaria
*     apontando para a chave antiga).
*   - InvalidarMovimentoLocalizado() -> funil dessa invalidacao de estado,
*     chamado pelos tres handlers e pelo LimparCampos (a regra eh uma so,
*     entao mora num lugar so).
*   - Activate()                 -> o ".getEmps.SetFocus" do FINAL do Init
*     legado. NAO pode ficar no Init/InicializarForm: ali o form ainda nao
*     foi exibido e SetFocus em controle de janela nao visivel estoura.
*     Guardado por this_lFocoInicialAplicado para rodar UMA vez: Activate
*     dispara tambem quando o FormBuscaAuxiliar MODAL dos lookups fecha, e
*     sem a guarda o foco seria roubado de volta para a Empresa no meio do
*     preenchimento.
*   - FormParaBO()               -> os 4 campos digitaveis da tela para as
*     properties do BO (Empresa / Operacao / Numero / Vendedor Novo) mais o
*     grupo padrao de vendedores. PROTECTED: eh o ponto de extensao de
*     mesmo nome da FormBase, e PROTECTED na base vale para a subclasse
*     (regra #51) - so os metodos desta classe o chamam.
*   - BOParaForm()               -> o sentido inverso, e SO do campo que o
*     legado de fato copia do cursor para a tela (getVndAnt = LocalMvCab.
*     Vends). NAO reescreve Empresa/Operacao/Numero/Novo: eles sao a
*     ENTRADA do usuario e um funil de recarga que os sobrescrevesse
*     apagaria a digitacao em curso.
*   - CarregarDadosMovimento()   -> FUNIL de carga: FormParaBO ->
*     BO.BuscarMovimento (chave POSICIONAL de 29 chars) -> BOParaForm. Os
*     DOIS botoes que precisam do movimento localizado ("..." e
*     "Processar") passam por aqui, em vez de repetir o bloco - duplicar
*     faria um dos dois ficar para tras na primeira manutencao.
*   - BtnCarregarClick() / BtnProcessarClick() -> reescritos sobre o funil.
*
* O QUE NAO FOI CRIADO, E POR QUE (regra "NUNCA inventar o que o legado
* nao tem" / PILAR 1):
*   - CarregarLista() / AjustarBotoesPorModo() / HabilitarCampos(): sao
*     convencao de form CRUD (frmcadastro). Este SCX herda de "form"
*     GENERICO, nao tem Grid nem PageFrame (logo nao existe lista para
*     popular), nao tem barra Incluir/Alterar/Visualizar/Excluir nem
*     pcEscolha (logo nao existe modo para ajustar botao) e nao tem modo de
*     edicao com campos que alternem entre habilitado e desabilitado - os
*     quatro campos de entrada ficam sempre digitaveis e o quinto
*     (txt_4c_VndAnt) sempre somente-leitura, exatamente como o
*     "PROCEDURE When / Return .F." do legado. Criar os tres metodos
*     exigiria inventar lista, modo e barra CRUD, ou deixar metodo vazio -
*     proibido pela regra de completude.
*   - BtnSalvarClick() / BtnBuscarClick() / BtnEncerrarClick(): o legado
*     tem TRES botoes e eles ja estao entregues com o nome do proprio
*     legado - btnConfirmar "Processar" (BtnProcessarClick, que eh o botao
*     de ACAO/gravacao desta tela), btnSair "Cancelar" (BtnCancelarClick,
*     tambem acionado pelo ESC via Cancel = .T.) e btnCarregar "..."
*     (BtnCarregarClick). Nao ha quarto botao a portar.
*
* INTEGRACAO (fora deste arquivo): a classe eh carregada sob demanda por
* GarantirClasse("FormSIGMDVND"), que le start\indice_classes.txt - por
* isso config.prg NAO recebe SET PROCEDURE de Form/BO, e o item de menu
* (popMovimentos) chama GarantirClasse antes do CREATEOBJECT.

*
* NOTAS DE MIGRACAO
* -----------------
* 1) PROCEDURE Load do legado (chamada a fConfigGeral) NAO eh portada:
*    fConfigGeral era funcao GLOBAL de inicializacao da aplicacao legado
*    (sig.prg / SIGFUNCS.PRG, ausente do acervo) e na arquitetura nova esse
*    papel ja esta distribuido em config.prg / main.prg / nos BOs. O wrapper
*    projeto\app\utils\fconfiggeral.prg existe APENAS para o p-code dos VCX
*    legado - codigo NOSSO nunca chama fConfigGeral.
*
* 2) WindowType = 1 (modal), NAO o 0 implicito do baseclass "form" do SCX: o
*    menu abre a tela com CREATEOBJECT + variavel LOCAL + Show(); com
*    WindowType = 0 o Show() retorna na hora, a ultima referencia cai e o
*    dialogo pisca e some, sem erro e sem log.
*
* 3) Closable NAO eh declarado: o dump do SCX nao o declara, e TitleBar = 0 /
*    ControlBox = .F. nao implicam Closable = .F. - inventa-lo tiraria o
*    Alt+F4, que aqui eh caminho legitimo de desistir sem gravar.
*
* 4) cntSombra do legado declara Width = 800 contra Form.Width = 718, e seus
*    labels Width = 769: artefato do Form Designer (container desenhado mais
*    largo que a janela). Transcrever o literal RECORTARIA o titulo - usa-se
*    THIS.Width no container e THIS.Width - 20 nos labels.
*
* 5) A guarda de conexao do Init legado (poDataMgr.pnIdconn > 0) vive em
*    ValidarParametros(), com bypass para gb_4c_ModoTeste / gb_4c_ValidandoUI:
*    o harness de teste define gnConnHandle = 0 de proposito, e condicionar a
*    criacao do BO ao handle reprovaria sempre o teste de instanciacao.
*==============================================================================

DEFINE CLASS FormSIGMDVND AS FormBase

    *--------------------------------------------------------------------------
    * Propriedades visuais - transcritas do dump do SCX legado (SECAO 2):
    *   Height = 195 / Width = 718 / BorderStyle = 2 / AutoCenter = .T.
    *   ControlBox = .F. / MaxButton = .F. / MinButton = .F. / TitleBar = 0
    *   ContinuousScroll = .F. / Caption = "Muda Vendedor"
    * WindowType / ShowWindow sao o canonico do sistema novo (nota 2 acima).
    *--------------------------------------------------------------------------
    this_cMensagemErro = ""
    Width            = 718
    Height           = 195
    BorderStyle      = 2
    AutoCenter       = .T.
    ControlBox       = .F.
    MaxButton        = .F.
    MinButton        = .F.
    TitleBar         = 0
    ContinuousScroll = .F.
    ShowWindow       = 1
    WindowType       = 1
    Caption          = "Muda Vendedor"
    Name             = "FormSIGMDVND"

    *--------------------------------------------------------------------------
    * Estado proprio da tela
    *--------------------------------------------------------------------------
    this_cGrupoPadraoVendedores = ""   && SigCdPam.grpadvens - filtro do lookup de vendedor

    *-- Guardas de REENTRANCIA dos lookups (Fase 6): o FormBuscaAuxiliar eh
    *-- MODAL, o Show() tira e devolve o foco e com isso redispara o proprio
    *-- LostFocus que abriu o picker - sem a flag, dois dialogos empilhados
    *-- (regra #37/#47). Uma por campo, para o picker de um nao bloquear o
    *-- do outro.
    this_lEmLookupEmps   = .F.
    this_lEmLookupDopes  = .F.
    this_lEmLookupVndNew = .F.

    *-- Guardas de "valor nao mudou": LostFocus dispara SEMPRE que o campo
    *-- perde o foco, enquanto o Valid do legado so roda quando o conteudo
    *-- mudou. Sem isso, sair de um campo ja conferido reconsultaria o banco
    *-- (e reabriria o picker) a cada passagem.
    this_cUltimoEmpsValidado   = ""
    this_cUltimoDopesValidado  = ""
    this_cUltimoVndNewValidado = ""

    *-- Guarda do foco inicial (Fase 8). O legado termina o Init com
    *-- ".getEmps.SetFocus", mas Activate dispara TAMBEM quando o
    *-- FormBuscaAuxiliar MODAL de um lookup fecha e devolve o foco a esta
    *-- tela - sem a guarda, o foco voltaria para a Empresa no meio do
    *-- preenchimento, a cada picker dispensado.
    this_lFocoInicialAplicado = .F.

    *==========================================================================
    PROCEDURE Init()
    *==========================================================================
    * Legado (SIGMDVND.Init): ecoa o Caption nos dois labels do cabecalho,
    * valida a conexao, registra o cursor de SigMvHst, limpa os cinco campos e
    * poe o foco na Empresa. Aqui o Init apenas prepara o titulo e o modo da
    * janela - FormBase.Init() chama InicializarForm(), onde o resto acontece.
    *==========================================================================
        THIS.this_cTituloForm = "Muda Vendedor"

        *-- Modal em producao; modeless sob teste/validacao de UI para nao
        *-- travar o pipeline no Show() bloqueante.
        IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
           (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
            THIS.WindowType = 0
        ENDIF

        RETURN DODEFAULT()
    ENDPROC

    *==========================================================================
    FUNCTION ValidarParametros()
    *==========================================================================
    * Guarda de conexao do Init legado:
    *
    *   If (.poDataMgr.pnIdconn > 0) ... Else
    *       =Messagebox([Impossivel Efetuar Conexao Com o Servidor de Banco de
    *                    Dados...], 0+48, [CreateObject])
    *       Return .f.
    *
    * Metodo PUBLIC de proposito (regra #3): o harness de teste automatizado
    * chama metodos do form de FORA da classe. O bypass no topo eh obrigatorio
    * porque TesteAutomatico.prg define gnConnHandle = 0 como sentinela - sem
    * ele o teste de instanciacao reprovaria sempre.
    *==========================================================================
        LOCAL loc_lValido
        loc_lValido = .T.

        IF TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste
            RETURN .T.
        ENDIF
        IF TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI
            RETURN .T.
        ENDIF

        DO CASE
            CASE TYPE("gnConnHandle") != "N"
                MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                        "o Com o Servidor de Banco de Dados...", "CreateObject")
                loc_lValido = .F.
            CASE gnConnHandle <= 0
                MsgErro("Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) + ;
                        "o Com o Servidor de Banco de Dados...", "CreateObject")
                loc_lValido = .F.
        ENDCASE

        RETURN loc_lValido
    ENDFUNC

    *==========================================================================
    PROTECTED PROCEDURE InicializarForm()
    *==========================================================================
    * Chamado por FormBase.Init(). Devolve .T. somente quando a tela pode ser
    * usada - as duas recusas do Init legado (sem conexao, grupo padrao de
    * vendedores nao configurado) devolvem .F. e a tela nao abre, como no
    * legado, em vez de abrir vazia.
    *
    * O RETURN de guarda fica FORA do TRY/CATCH (regra #1).
    *==========================================================================
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        IF !THIS.ValidarParametros()
            THIS.this_cMensagemErro = "Imposs" + CHR(237) + "vel Efetuar Conex" + ;
                CHR(227) + "o Com o Servidor de Banco de Dados..."
            RETURN .F.
        ENDIF

        TRY
            *-- Fundo do form (legado: Picture = ..\framework\imagens\new_background.jpg)
            THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"

            THIS.this_oBusinessObject = CREATEOBJECT("SIGMDVNDBO")

            IF VARTYPE(THIS.this_oBusinessObject) != "O"
                THIS.this_cMensagemErro = "Falha ao criar SIGMDVNDBO. VARTYPE retornou: " + ;
                    VARTYPE(THIS.this_oBusinessObject)
                MsgErro(THIS.this_cMensagemErro, "Erro em FormSIGMDVND.InicializarForm")
            ELSE
                *-- Compor o layout flat (sem PageFrame - o legado nao tem)
                THIS.ConfigurarLayout()

                *-- Ecoar o Caption nos labels do cabecalho, como o legado faz
                *-- (ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption)
                THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
                THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption

                *-- AddObject cria todo controle com Visible = .F.
                THIS.TornarControlesVisiveis()

                *-- Grupo padrao de vendedores (SigCdPam.grpadvens): o legado
                *-- recusa a tela quando o parametro nao esta configurado,
                *-- porque sem ele o lookup do vendedor novo nao tem universo.
                loc_lSucesso = THIS.CarregarParametrosSistema()
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGMDVND.InicializarForm")
            loc_lSucesso = .F.
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *==========================================================================
    FUNCTION CarregarParametrosSistema()
    *==========================================================================
    * Equivalente ao trecho final do Init legado:
    *
    *   ThisForm.poDataMgr.CursorQuery([SigCdPam],[LocalPam],.f.,.f.,[GrPadVens])
    *   If Not Used([LocalPam])
    *       =MessageBox([Favor Reinicializar o Processo!!!], 16, ...)
    *       Return .f.
    *   EndIf
    *   Go Top In LocalPam
    *   If Empty(LocalPam.GrPadVens)
    *       =MessageBox([O Grupo Padrao de Vendedores Nao Esta Configurado Nos
    *                    Parametros do Sistema. Configure Antes de Prosseguir],
    *                   0+48, [Configuracao Incorreta])
    *       Return .f.
    *   EndIf
    *
    * O SELECT propriamente dito mora no BO (SIGMDVNDBO.CarregarParametros);
    * aqui ficam a decisao de abrir ou nao a tela e as duas mensagens, com os
    * textos do legado. Metodo PUBLIC porque o harness chama de fora.
    *==========================================================================
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        *-- Sem conexao real (teste automatizado / validacao de UI) nao ha
        *-- parametro a ler: a tela pode ser montada e inspecionada.
        IF (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste) OR ;
           (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI)
            RETURN .T.
        ENDIF

        IF THIS.this_oBusinessObject.CarregarParametros()
            THIS.this_cGrupoPadraoVendedores = ;
                THIS.this_oBusinessObject.this_cGrupoPadraoVendedores

            IF EMPTY(ALLTRIM(THIS.this_cGrupoPadraoVendedores))
                THIS.this_cMensagemErro = "O Grupo Padr" + CHR(227) + "o de Vendedores N" + ;
                    CHR(227) + "o Est" + CHR(225) + " Configurado Nos Par" + CHR(226) + ;
                    "metros do Sistema."
                MsgAviso("O Grupo Padr" + CHR(227) + "o de Vendedores N" + CHR(227) + ;
                         "o Est" + CHR(225) + " Configurado Nos" + CHR(13) + ;
                         "Par" + CHR(226) + "metros do Sistema. Configure Antes de Prosseguir", ;
                         "Configura" + CHR(231) + CHR(227) + "o Incorreta")
            ELSE
                loc_lSucesso = .T.
            ENDIF
        ELSE
            THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!!"
            MsgErro("Favor Reinicializar o Processo!!!", ;
                    "Falha na Conex" + CHR(227) + "o (SigCdPam)")
        ENDIF

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    PROTECTED PROCEDURE ConfigurarLayout()
    *==========================================================================
    * Orquestra as regioes da tela. Layout FLAT: o legado SIGMDVND nao usa
    * PageFrame - os controles ficam diretamente sobre o Form, abaixo do
    * cabecalho.
    *
    * A ORDEM das chamadas reproduz a ordem dos REGISTROS do SCX, que eh a
    * ordem de z-order do legado (SECAO 1 do dump): cntSombra -> as 4 Shapes
    * -> cntBotoes -> Say1/campos/Labels -> btnCarregar por ULTIMO. Isso
    * importa aqui: btnCarregar (Top=92 Left=385 H=24 W=34) fica DENTRO do
    * retangulo de Shape1 (Top=89 Left=24 H=31 W=399), e criar a moldura
    * depois do botao a poria por cima dele; cada rotulo tambem precisa
    * nascer antes do campo que rotula (regra #23).
    *
    * AplicarOrdemTabulacao() vem por ULTIMO de proposito: o VFP9 clampa cada
    * TabIndex ao numero de controles ja existentes, entao a sequencia so
    * fecha depois de TODOS os AddObject (ver o cabecalho daquele metodo).
    *
    * ConfigurarEventos() (Fase 6) fecha a lista: BINDEVENT resolve o
    * delegate no momento do bind, e ligar antes de o controle existir
    * estoura ali mesmo - por isso vem depois de TODOS os AddObject.
    *==========================================================================
        THIS.ConfigurarCabecalho()
        THIS.ConfigurarMolduras()
        THIS.ConfigurarBotoes()
        THIS.ConfigurarCampos()
        THIS.ConfigurarBtnCarregar()
        THIS.AplicarOrdemTabulacao()
        THIS.ConfigurarEventos()
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCabecalho()
    *==========================================================================
    * Replica cntSombra / lblSombra / lblTitulo do SCX legado: faixa cinza
    * RGB(100,100,100) de 80px no topo, com o titulo escrito DUAS vezes -
    * lbl_4c_LblSombra em preto (Top = 18) fazendo a sombra e
    * lbl_4c_LblTitulo em branco (Top = 17) por cima.
    *
    * Os labels sao criados com AutoSize = .F. e Width explicita: AutoSize eh
    * no-op em Label criado por AddObject (a Width fica nos 100 do default) e,
    * com WordWrap = .T., ainda descarta a Height declarada.
    *
    * O Width vem de THIS.Width (nao dos literais 800 / 769 do dump) - ver a
    * nota 4 do cabecalho deste arquivo.
    *==========================================================================
        LOCAL loc_oCab, loc_oErro

        TRY
            THIS.AddObject("cnt_4c_Sombra", "Container")
            loc_oCab = THIS.cnt_4c_Sombra

            WITH loc_oCab
                .Top           = 0
                .Left          = 0
                .Width         = THIS.Width
                .Height        = 80
                .BackStyle     = 1
                .BackColor     = RGB(100, 100, 100)
                .BorderWidth   = 0
                .SpecialEffect = 0
                .Visible       = .T.
            ENDWITH

            loc_oCab.AddObject("lbl_4c_LblSombra", "Label")
            WITH loc_oCab.lbl_4c_LblSombra
                .AutoSize      = .F.
                .Top           = 18
                .Left          = 10
                .Width         = THIS.Width - 20
                .Height        = 40
                .FontName      = "Tahoma"
                .FontSize      = 18
                .FontBold      = .T.
                .FontUnderline = .F.
                .WordWrap      = .T.
                .Alignment     = 0
                .BackStyle     = 0
                .ForeColor     = RGB(0, 0, 0)
                .Caption       = ""
                .Visible       = .T.
            ENDWITH

            loc_oCab.AddObject("lbl_4c_LblTitulo", "Label")
            WITH loc_oCab.lbl_4c_LblTitulo
                .AutoSize    = .F.
                .Top         = 17
                .Left        = 10
                .Width       = THIS.Width - 20
                .Height      = 46
                .FontName    = "Tahoma"
                .FontSize    = 18
                .FontBold    = .T.
                .WordWrap    = .T.
                .Alignment   = 0
                .BackStyle   = 0
                .ForeColor   = RGB(255, 255, 255)
                .Caption     = ""
                .ToolTipText = "T" + CHR(237) + "tulo do Relat" + CHR(243) + "rio"
                .Visible     = .T.
            ENDWITH
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGMDVND.ConfigurarCabecalho")
        ENDTRY
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBotoes()
    *==========================================================================
    * cmg_4c_Botoes - transcricao literal da SECAO 2 do dump
    * (SIGMDVND.cntBotoes + Command1/Command2):
    *
    *   cntBotoes:    AutoSize=.T. ButtonCount=2 BackStyle=0 BorderStyle=0
    *                 Value=0 Height=85 Left=562 SpecialEffect=1 Top=-2
    *                 Width=160 BorderColor=136,189,188 Themes=.F.
    *   Command1 (btnSair/Cancelar):      Top=5 Left=80 Height=75 Width=75
    *                 Picture=cadastro_sair_60.jpg Cancel=.T.
    *                 Caption="\<Cancelar" ToolTipText="[Esc] Encerrar"
    *                 SpecialEffect=0
    *   Command2 (btnConfirmar/Processar): Top=5 Left=5 Height=75 Width=75
    *                 Picture=geral_configuracao_60.jpg
    *                 Caption="\<Processar"
    *                 ToolTipText="Confirmar a Selecao"
    *
    * CommandGroup NAO tem ForeColor (regra #33) - a cor fica nos BOTOES
    * (ForeColor/BackColor de cada Buttons(N)), igual ao legado.
    *
    * Buttons(1) = Processar (Command2 do dump, Left=5, a esquerda) e
    * Buttons(2) = Cancelar (Command1 do dump, Left=80, a direita) - a
    * ORDEM no dump eh essa, nao a ordem dos registros Command1/Command2
    * (mesmo padrao do form irmao FormSIGMDVLR, regra #31).
    *
    * .TabIndex do GRUPO nao vai aqui: o literal do dump (cntBotoes=4)
    * colide com o de outros controles (getVndNew=2 / getEmps=10 /
    * Label5=10) e o VFP9 clampa cada atribuicao ao numero de controles
    * ja criados - a sequencia sai de AplicarOrdemTabulacao(), chamada
    * por ULTIMO em ConfigurarLayout(). O TabIndex dos BOTOES, sim, vai
    * aqui: o CommandGroup tem escopo PROPRIO para os Buttons(N), e
    * Command2 (Processar) = 1 / Command1 (Cancelar) = 2 do dump sao
    * exatamente a ordem natural de Buttons(1)/Buttons(2) abaixo.
    *
    * Os Click (Processar/Cancelar) sao ligados na Fase 7/8.
    *==========================================================================
        LOCAL loc_oGrp

        THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
        loc_oGrp = THIS.cmg_4c_Botoes
        WITH loc_oGrp
            .ButtonCount   = 2
            .AutoSize      = .T.
            .BackStyle     = 0
            .BorderStyle   = 0
            .SpecialEffect = 1
            .BorderColor   = RGB(136, 189, 188)
            .Themes        = .F.
            .Top           = -2
            .Left          = 562
            .Width         = 160
            .Height        = 85
            .Visible       = .T.
        ENDWITH

        *-- Buttons(1) = Processar (Command2 do dump)
        WITH loc_oGrp.Buttons(1)
            .Top          = 5
            .Left         = 5
            .Height       = 75
            .Width        = 75
            .FontBold     = .T.
            .FontItalic   = .T.
            .FontName     = "Comic Sans MS"
            .FontSize     = 8
            .WordWrap     = .T.
            .Picture      = gc_4c_CaminhoIcones + "geral_configuracao_60.jpg"
            .Caption      = "\<Processar"
            .MousePointer = 15
            .ToolTipText  = "Confirmar a Sele" + CHR(231) + CHR(227) + "o"
            .ForeColor    = RGB(90, 90, 90)
            .BackColor    = RGB(255, 255, 255)
            .Themes       = .F.
        ENDWITH

        *-- Buttons(2) = Cancelar (Command1 do dump)
        WITH loc_oGrp.Buttons(2)
            .Top           = 5
            .Left          = 80
            .Height        = 75
            .Width         = 75
            .FontBold      = .T.
            .FontItalic    = .T.
            .FontName      = "Comic Sans MS"
            .FontSize      = 8
            .WordWrap      = .T.
            .Picture       = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
            .Cancel        = .T.
            .Caption       = "\<Cancelar"
            .MousePointer  = 15
            .ToolTipText   = "[Esc] Encerrar"
            .SpecialEffect = 0
            .ForeColor     = RGB(90, 90, 90)
            .BackColor     = RGB(255, 255, 255)
            .Themes        = .F.
        ENDWITH
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE ConfigurarBtnCarregar()
    *==========================================================================
    * cmd_4c_BtnCarregar - transcricao literal da SECAO 2 do dump
    * (SIGMDVND.btnCarregar, classe fwbtnp): Top=92 Left=385 Height=24
    * Width=34 Caption="...".
    *
    * A classe fwbtnp (framework.vcx) nao eh herdada pelo migrado - por
    * isso os atributos visuais dela (Comic Sans MS 8 bold italic,
    * WordWrap, MousePointer=15, ForeColor 90,90,90, BackColor branco,
    * Themes=.F.) sao transcritos aqui explicitamente, no mesmo padrao do
    * cmd_4c_BtnCarregar do form irmao FormSIGMDVLR.
    *
    * SEM .Picture: nem o SCX nem a classe fwbtnp declaram um para este
    * botao - inventar nome de icone viola a regra #25 (arquivo
    * inexistente nao desenha e nao da erro). Por isso Themes = .F.: o
    * par Themes = .T. + DisabledPicture so se aplica a botao COM
    * Picture definida.
    *
    * .TabIndex NAO vai aqui (literal do dump = 15) - ver nota de
    * ConfigurarBotoes() acima; a ordem final sai de
    * AplicarOrdemTabulacao(), que este botao fecha com o indice 13.
    *
    * O Click (le SigMvCab.vends da movimentacao informada e joga em
    * getVndAnt) eh ligado na Fase 7/8.
    *==========================================================================
        THIS.AddObject("cmd_4c_BtnCarregar", "CommandButton")
        WITH THIS.cmd_4c_BtnCarregar
            .Caption      = "..."
            .FontName     = "Comic Sans MS"
            .FontSize     = 8
            .FontBold     = .T.
            .FontItalic   = .T.
            .WordWrap     = .T.
            .Top          = 92
            .Left         = 385
            .Height       = 24
            .Width        = 34
            .MousePointer = 15
            .ForeColor    = RGB(90, 90, 90)
            .BackColor    = RGB(255, 255, 255)
            .Themes       = .F.
            .Visible      = .T.
        ENDWITH
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE ConfigurarMolduras()
    *==========================================================================
    * Shape1 / Shape3 / Shape4 / Shape2 - transcricao literal da SECAO 2 do
    * dump, na ORDEM DOS REGISTROS do SCX (que eh tambem a ordem de z-order
    * do legado: as molduras nascem logo depois do cntSombra e antes de
    * qualquer campo, por isso nenhum campo fica soterrado por elas).
    *
    *   Shape1: Top=89  Left=24 H=31 W=399  -> moldura do bloco "Movimentacao"
    *   Shape3: Top=122 Left=24 H=24 W=399  -> faixa dos titulos Antigo/Novo
    *   Shape4: Top=122 Left=24 H=62 W=197  -> divisoria vertical (metade esq.)
    *   Shape2: Top=122 Left=24 H=62 W=399  -> moldura externa Antigo/Novo
    *
    * Os quatro declaram BackStyle = 0 (transparente) + FillStyle = 1 (sem
    * preenchimento): desenham so a LINHA de borda, e por isso as areas
    * sobrepostas (Shape4 dentro de Shape2, Shape3 no topo de Shape2) saem
    * iguais em qualquer ordem de criacao.
    *
    * Shape NAO tem ForeColor (regra #33) - a cor da linha eh BorderColor e a
    * do interior eh FillColor, e o legado nao declara nenhuma das duas:
    * ficam no default da base class.
    *
    * ZOrderSet = 0 do dump NAO eh transcrito: eh bookkeeping do Form
    * Designer (o indice de z-order gravado no SCX), nao existe como
    * propriedade em runtime e atribui-la derruba o Init (regra #33). O
    * equivalente em runtime eh o METODO ZOrder(), que o legado nao chama.
    *
    * Todas as quatro cabem na area do Form (718 x 195): a maior termina em
    * x = 24 + 399 = 423 e y = 122 + 62 = 184 (regra #30).
    *==========================================================================
        LOCAL loc_oErro

        TRY
            *-- Shape1: moldura do bloco "Movimentacao" (Empresa/Operacao/Numero)
            THIS.AddObject("shp_4c_Shape1", "Shape")
            WITH THIS.shp_4c_Shape1
                .Top         = 89
                .Left        = 24
                .Height      = 31
                .Width       = 399
                .BackStyle   = 0
                .FillStyle   = 1
                .ColorScheme = 1
                .Visible     = .T.
            ENDWITH

            *-- Shape3: faixa dos titulos "Antigo" / "Novo"
            THIS.AddObject("shp_4c_Shape3", "Shape")
            WITH THIS.shp_4c_Shape3
                .Top         = 122
                .Left        = 24
                .Height      = 24
                .Width       = 399
                .BackStyle   = 0
                .FillStyle   = 1
                .ColorScheme = 1
                .Visible     = .T.
            ENDWITH

            *-- Shape4: divisoria vertical do bloco (metade esquerda, "Antigo")
            THIS.AddObject("shp_4c_Shape4", "Shape")
            WITH THIS.shp_4c_Shape4
                .Top         = 122
                .Left        = 24
                .Height      = 62
                .Width       = 197
                .BackStyle   = 0
                .FillStyle   = 1
                .ColorScheme = 1
                .Visible     = .T.
            ENDWITH

            *-- Shape2: moldura externa do bloco "Antigo / Novo"
            THIS.AddObject("shp_4c_Shape2", "Shape")
            WITH THIS.shp_4c_Shape2
                .Top         = 122
                .Left        = 24
                .Height      = 62
                .Width       = 399
                .BackStyle   = 0
                .FillStyle   = 1
                .ColorScheme = 1
                .Visible     = .T.
            ENDWITH
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGMDVND.ConfigurarMolduras")
        ENDTRY
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE ConfigurarCampos()
    *==========================================================================
    * Os 5 Labels e os 5 TextBox do legado, na ORDEM DOS REGISTROS do SCX
    * (Say1, getDopes, getEmps, getNumes, Label1, Label2, Label3, Label5,
    * getVndAnt, getVndNew) - que tambem garante o z-order correto: cada
    * rotulo nasce ANTES do campo que ele rotula, e quem nasce depois desenha
    * e recebe o clique por cima (regra #23). Aqui nenhum par chega a
    * disputar - conferido label por label:
    *
    *   Say1   "Movimentacao :" Left=29  + 80 (texto 76px, medido) = 109 < 123 (getEmps)
    *   Label3 "Vendedor :"     Left=35  + 55 (dump)               =  90 < 104 (getVndAnt)
    *   Label5 "Vendedor :"     Left=231 + 55 (dump)               = 286 < 300 (getVndNew)
    *   Label1 "Antigo" Left=90 + 45 e Label2 "Novo" Left=288 + 34 - linha
    *          Top=126, sem nenhum campo ao lado
    *
    * AutoSize = .T. do dump NAO eh transcrito: eh NO-OP em Label criado por
    * AddObject - medido no VFP9 nesta tela (automation\medir_tabindex_859b.prg,
    * item B3: com AutoSize = .T. a Width fica nos 100 x 17 do default) - e,
    * com WordWrap, ainda DESCARTA a Height declarada. Por isso
    * .AutoSize = .F. com a Width/Height LITERAIS do SCX, que JA SAO o
    * auto-size calculado pelo Form Designer (regra #23). Conferido no VFP9:
    * "Vendedor :" ocupa 53px contra os 55 do dump, "Antigo" 43 contra 45 e
    * "Novo" 32 contra 34 - os literais cabem o texto com folga.
    *
    * Say1 eh o unico sem Width/Height no dump (classe say do framework, que
    * nao os declara): usa-se 80 x 15, a largura medida do caption (76px) com
    * folga, igual ao lbl_4c_Say1 do form irmao FormSIGMDVLR.
    *
    * ForeColor = RGB(90,90,90) em TODOS: eh o que Label1/2/3/5 declaram no
    * dump, e tambem o canonico para label de dados que nao declara ForeColor
    * (caso do Say1) - a Picture clara do fundo do form cobriria qualquer
    * ForeColor branco e deixaria a legenda INVISIVEL (regra #12).
    *
    * ZOrderSet = 6 declarado em getDopes/getEmps/getNumes NAO eh transcrito,
    * pelo mesmo motivo das molduras (regra #33).
    *
    * .TabIndex NAO vai em nenhum AddObject deste metodo - ver
    * AplicarOrdemTabulacao() adiante.
    *
    * Os eventos (Valid/InteractiveChange/lookup) sao ligados nas Fases 6 a 8.
    *==========================================================================
        LOCAL loc_oErro

        TRY
            *------------------------------------------------------------------
            * Bloco "Movimentacao": rotulo + Empresa + Operacao + Numero
            * (o botao "..." de carga vive em ConfigurarBtnCarregar)
            *------------------------------------------------------------------

            *-- Say1 "Movimentacao :" (classe say: Tahoma 8, Alignment = 0,
            *-- BackStyle = 0, ForeColor 90,90,90 - a classe say eh
            *-- Alignment = 0 / esquerda, NUNCA Alignment = 1, e o Left do
            *-- dump ja foi calculado para o texto parar antes do campo,
            *-- regra #23).
            THIS.AddObject("lbl_4c_Say1", "Label")
            WITH THIS.lbl_4c_Say1
                .FontName  = "Tahoma"
                .FontSize  = 8
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .WordWrap  = .F.
                .Caption   = "Movimenta" + CHR(231) + CHR(227) + "o :"
                .Top       = 97
                .Left      = 29
                .Width     = 80
                .Height    = 15
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            *-- getDopes: operacao / movimentacao (SigMvCab.dopes char(20)).
            *-- Classe fwget: Tahoma 8, DisabledForeColor 0,0,0, Themes .F. -
            *-- transcritas aqui porque o migrado nao herda do VCX.
            *-- Format "K!" forca MAIUSCULA e seleciona o conteudo ao entrar
            *-- (regra #49); MaxLength = 20 vem da LARGURA DA COLUNA no
            *-- schema (char(20)), nunca do Width em pixels (regra #19).
            *-- Diferente do form irmao FormSIGMDVLR, aqui o campo NAO eh
            *-- Enabled = .F.: o SCX desta tela nao o declara e o legado tem
            *-- Valid proprio (fAcessoMovmto) - o usuario digita a operacao.
            THIS.AddObject("txt_4c_Dopes", "TextBox")
            WITH THIS.txt_4c_Dopes
                .FontName          = "Tahoma"
                .FontSize          = 8
                .Value             = ""
                .Format            = "K!"
                .MaxLength         = 20
                .Top               = 93
                .Left              = 163
                .Height            = 23
                .Width             = 157
                .SpecialEffect     = 1
                .DisabledBackColor = RGB(192, 192, 192)
                .DisabledForeColor = RGB(0, 0, 0)
                .Themes            = .F.
                .Visible           = .T.
            ENDWITH

            *-- getEmps: codigo da empresa (SigMvCab.emps char(3)).
            *-- MaxLength = 3 do dump bate com a coluna - ver regra #19.
            THIS.AddObject("txt_4c_Emps", "TextBox")
            WITH THIS.txt_4c_Emps
                .FontName          = "Tahoma"
                .FontSize          = 8
                .Value             = ""
                .Format            = "K!"
                .MaxLength         = 3
                .Top               = 93
                .Left              = 123
                .Height            = 23
                .Width             = 38
                .SpecialEffect     = 1
                .DisabledBackColor = RGB(192, 192, 192)
                .DisabledForeColor = RGB(0, 0, 0)
                .Themes            = .F.
                .Visible           = .T.
            ENDWITH

            *-- getNumes: numero da movimentacao (SigMvCab.numes numeric(6,0)).
            *-- Value = 0 NUMERICO - o legado faz .getNumes.Value = 0 no Init;
            *-- InputMask "999999" so aceita digito, coerente com a coluna
            *-- numerica, e MaxLength = 6 bate com numeric(6,0).
            *-- Alignment = 3 (direita) vem do dump.
            THIS.AddObject("txt_4c_Numes", "TextBox")
            WITH THIS.txt_4c_Numes
                .FontName          = "Tahoma"
                .FontSize          = 8
                .Value             = 0
                .Format            = "K"
                .InputMask         = "999999"
                .MaxLength         = 6
                .Alignment         = 3
                .Top               = 93
                .Left              = 323
                .Height            = 23
                .Width             = 59
                .SpecialEffect     = 1
                .DisabledBackColor = RGB(192, 192, 192)
                .DisabledForeColor = RGB(0, 0, 0)
                .Themes            = .F.
                .Visible           = .T.
            ENDWITH

            *------------------------------------------------------------------
            * Bloco "Antigo / Novo": titulos da faixa + os dois campos de
            * vendedor. Label1/Label2/Label3/Label5 sao label comuns
            * (BaseClass label) e DECLARAM Width/Height no dump - ao
            * contrario do Say1 acima.
            *------------------------------------------------------------------

            *-- Label1 "Antigo" (titulo do bloco esquerdo, Tahoma 10 bold)
            THIS.AddObject("lbl_4c_Label1", "Label")
            WITH THIS.lbl_4c_Label1
                .FontName  = "Tahoma"
                .FontSize  = 10
                .FontBold  = .T.
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .Caption   = "Antigo"
                .Top       = 126
                .Left      = 90
                .Width     = 45
                .Height    = 18
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            *-- Label2 "Novo" (titulo do bloco direito, Tahoma 10 bold)
            THIS.AddObject("lbl_4c_Label2", "Label")
            WITH THIS.lbl_4c_Label2
                .FontName  = "Tahoma"
                .FontSize  = 10
                .FontBold  = .T.
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .Caption   = "Novo"
                .Top       = 126
                .Left      = 288
                .Width     = 34
                .Height    = 18
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            *-- Label3 "Vendedor :" (bloco esquerdo, Antigo)
            THIS.AddObject("lbl_4c_Label3", "Label")
            WITH THIS.lbl_4c_Label3
                .FontName  = "Tahoma"
                .FontSize  = 8
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .Caption   = "Vendedor :"
                .Top       = 154
                .Left      = 35
                .Width     = 55
                .Height    = 15
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            *-- Label5 "Vendedor :" (bloco direito, Novo)
            THIS.AddObject("lbl_4c_Label5", "Label")
            WITH THIS.lbl_4c_Label5
                .FontName  = "Tahoma"
                .FontSize  = 8
                .AutoSize  = .F.
                .Alignment = 0
                .BackStyle = 0
                .Caption   = "Vendedor :"
                .Top       = 154
                .Left      = 231
                .Width     = 55
                .Height    = 15
                .ForeColor = RGB(90, 90, 90)
                .Visible   = .T.
            ENDWITH

            *-- getVndAnt: vendedor ATUAL do movimento, so-leitura (carregado
            *-- por cmd_4c_BtnCarregar.Click a partir de SigMvCab.vends, ver
            *-- Fase 7/8). Classe plain "textbox" no legado - NAO fwget (sem
            *-- ClassLoc no dump) - por isso, ao contrario de
            *-- txt_4c_Emps/Dopes/Numes, NAO leva Themes/DisabledBackColor da
            *-- classe fwget. FontName "Verdana" vem do dump.
            *--
            *-- O legado declara PROCEDURE When / Return .F. neste campo: o
            *-- usuario nunca entra nele, nem por Tab nem por clique - so o
            *-- botao "..." escreve o valor. O equivalente observavel aqui eh
            *-- .ReadOnly = .T. (bloqueia a digitacao) + .TabStop = .F. (tira
            *-- do ciclo de Tab), sem depender de BINDEVENT em evento que
            *-- RETORNA valor (When/Valid), que nao eh confiavel em TextBox.
            *--
            *-- MaxLength = 10 (SigMvCab.vends char(10)): o dump nao declara
            *-- MaxLength nos dois campos plain textbox, mas a coluna destino
            *-- eh char(10) e o legado so escreve aqui valores lidos de
            *-- SigCdCli.iclis char(10) - o limite nao muda comportamento
            *-- nenhum alcancavel pelo usuario e evita truncamento no UPDATE
            *-- (regra #19).
            THIS.AddObject("txt_4c_VndAnt", "TextBox")
            WITH THIS.txt_4c_VndAnt
                .FontName      = "Verdana"
                .FontSize      = 8
                .Value         = ""
                .MaxLength     = 10
                .Top           = 151
                .Left          = 104
                .Height        = 21
                .Width         = 95
                .SpecialEffect = 1
                .ReadOnly      = .T.
                .TabStop       = .F.
                .Visible       = .T.
            ENDWITH

            *-- getVndNew: vendedor NOVO, digitado pelo usuario e resolvido
            *-- pelo lookup em SigCdCli filtrado por SigCdPam.GrPadVens
            *-- (Valid do legado - Fase 6). Tambem classe plain textbox no
            *-- legado, mesmo motivo do txt_4c_VndAnt para nao levar
            *-- Themes/DisabledBackColor. MaxLength = 10 pela coluna
            *-- SigMvCab.vends char(10) - ver nota acima.
            THIS.AddObject("txt_4c_VndNew", "TextBox")
            WITH THIS.txt_4c_VndNew
                .FontName      = "Verdana"
                .FontSize      = 8
                .Value         = ""
                .MaxLength     = 10
                .Top           = 151
                .Left          = 300
                .Height        = 21
                .Width         = 95
                .SpecialEffect = 1
                .Visible       = .T.
            ENDWITH
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGMDVND.ConfigurarCampos")
        ENDTRY
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE AplicarOrdemTabulacao()
    *==========================================================================
    * Define o TabIndex de TODOS os filhos diretos do Form, num unico passe
    * ASCENDENTE e DEPOIS de todos os AddObject - por isso nenhum metodo
    * Configurar* acima seta .TabIndex inline.
    *
    * O motivo: os literais TabIndex do dump tem DUPLICATAS (getEmps e
    * Label5 = 10; getDopes e getVndAnt = 12) - residuo de alguma edicao do
    * form no Form Designer legado - e o VFP9 CLAMPA cada atribuicao ao
    * numero de controles ja existentes e REORDENA as colisoes durante o
    * load. Reproduzir os literais brutos daria uma ordem ARBITRARIA,
    * diferente da do legado.
    *
    * Os valores abaixo sao o resultado EFETIVO medido no VFP9
    * (automation\medir_tabindex_859.prg, PARTE A: simula o load do SCX
    * aplicando cada literal logo apos o AddObject do respectivo registro, e
    * le o TabIndex resultante):
    *
    *   cntSombra   = 1    Label1      =  7
    *   getVndNew   = 2    Label2      =  8
    *   cntBotoes   = 3    Label3      =  9
    *   Say1        = 4    getNumes    = 10
    *   getDopes    = 5    Label5      = 11
    *   getEmps     = 6    getVndAnt   = 12
    *                      btnCarregar = 13
    *
    * Sao 13 indices para 17 controles porque Shape NAO TEM TabIndex
    * (medido: PEMSTATUS(Shape, "TabIndex", 5) = .F.) - as 4 molduras ficam
    * fora da sequencia e NAO podem ser referenciadas aqui.
    *
    * O passe nesta ordem, sobre a ordem de criacao do migrado, foi conferido
    * no VFP9 (automation\medir_tabindex_859b.prg, item B2): reproduz os 13
    * valores exatamente.
    *
    * TabIndex de Buttons(N) NAO vai aqui: o CommandGroup tem escopo PROPRIO
    * para os botoes dele (Processar = 1 / Cancelar = 2 do dump saem corretos
    * de ConfigurarBotoes) e tocar neles por fora reordenaria o grupo.
    *
    * Ordem EFETIVA de tabulacao resultante (Label e Shape nao recebem foco):
    *   txt_4c_VndNew -> cmg_4c_Botoes (Processar/Cancelar) -> txt_4c_Dopes
    *   -> txt_4c_Emps -> txt_4c_Numes -> cmd_4c_BtnCarregar
    * txt_4c_VndAnt eh SALTADO (.TabStop = .F., equivalente ao
    * When -> .F. do legado).
    *==========================================================================
        LOCAL loc_oErro

        TRY
            THIS.cnt_4c_Sombra.TabIndex      = 1
            THIS.txt_4c_VndNew.TabIndex      = 2
            THIS.cmg_4c_Botoes.TabIndex      = 3
            THIS.lbl_4c_Say1.TabIndex        = 4
            THIS.txt_4c_Dopes.TabIndex       = 5
            THIS.txt_4c_Emps.TabIndex        = 6
            THIS.lbl_4c_Label1.TabIndex      = 7
            THIS.lbl_4c_Label2.TabIndex      = 8
            THIS.lbl_4c_Label3.TabIndex      = 9
            THIS.txt_4c_Numes.TabIndex       = 10
            THIS.lbl_4c_Label5.TabIndex      = 11
            THIS.txt_4c_VndAnt.TabIndex      = 12
            THIS.cmd_4c_BtnCarregar.TabIndex = 13
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGMDVND.AplicarOrdemTabulacao")
        ENDTRY
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE ConfigurarEventos()
    *==========================================================================
    * Liga os tres lookups de campo aos handlers (Fase 6). Chamado por
    * ULTIMO em ConfigurarLayout(), depois de TODOS os AddObject.
    *
    * O lookup vai em "LostFocus", NUNCA em "KeyPress" sem testar a tecla
    * (regra #47): o legado valida no Valid, isto eh ao SAIR do campo.
    * Ligado a KeyPress sem o teste, o picker subiria a CADA caractere e o
    * usuario nao conseguiria terminar de digitar o codigo. O KeyPress fica
    * so para o atalho de F4, com o teste explicito da tecla.
    *
    * BINDEVENT exige metodo PUBLIC (regra #3): nenhum dos handlers abaixo
    * leva PROTECTED, e os ligados a KeyPress declaram os DOIS parametros
    * do evento (par_nKeyCode, par_nShiftAltCtrl).
    *==========================================================================
        *-- SIGMDVND.getEmps: Valid (lookup fAcessoEmpresa)
        BINDEVENT(THIS.txt_4c_Emps, "LostFocus", THIS, "ValidarEmpsLostFocus")
        BINDEVENT(THIS.txt_4c_Emps, "KeyPress", THIS, "EmpsKeyPress")

        *-- SIGMDVND.getDopes: Valid (lookup fAcessoMovmto)
        BINDEVENT(THIS.txt_4c_Dopes, "LostFocus", THIS, "ValidarDopesLostFocus")
        BINDEVENT(THIS.txt_4c_Dopes, "KeyPress", THIS, "DopesKeyPress")

        *-- SIGMDVND.getVndNew: Valid (lookup em SigCdCli / grpadvens)
        BINDEVENT(THIS.txt_4c_VndNew, "LostFocus", THIS, "ValidarVndNewLostFocus")
        BINDEVENT(THIS.txt_4c_VndNew, "KeyPress", THIS, "VndNewKeyPress")

        *-- Fase 7: os Click dos TRES botoes que o legado realmente tem.
        *-- btnCarregar eh CommandButton solto; btnConfirmar/btnSair sao os
        *-- dois membros do CommandGroup, e o bind vai em cada Buttons(N)
        *-- (nunca no grupo, que nao sabe qual botao foi acionado).
        *-- Buttons(1) = Processar (Command2 do dump) e Buttons(2) = Cancelar
        *-- (Command1) - a mesma ordem de ConfigurarBotoes().
        BINDEVENT(THIS.cmd_4c_BtnCarregar, "Click", THIS, "BtnCarregarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(1), "Click", THIS, "BtnProcessarClick")
        BINDEVENT(THIS.cmg_4c_Botoes.Buttons(2), "Click", THIS, "BtnCancelarClick")

        *-- Fase 8: a CASCATA de invalidacao do legado. Os tres
        *-- InteractiveChange existem no dump (getEmps, getDopes e getNumes) e
        *-- limpam, em cascata, tudo o que depende do campo alterado.
        *--
        *-- O evento eh "InteractiveChange" e nao "KeyPress": ele dispara a
        *-- cada alteracao INTERATIVA do conteudo (digitacao, colagem, Delete),
        *-- que eh exatamente o gatilho do legado, e NAO dispara quando o
        *-- proprio codigo atribui .Value - por isso um handler pode limpar o
        *-- campo do outro sem disparar a cascata do vizinho em recursao.
        *--
        *-- Handler de InteractiveChange NAO recebe parametro (ao contrario de
        *-- KeyPress, que exige par_nKeyCode + par_nShiftAltCtrl - regra #3) e
        *-- precisa ser PUBLIC para o BINDEVENT alcancar.
        BINDEVENT(THIS.txt_4c_Emps, "InteractiveChange", THIS, "EmpsInteractiveChange")
        BINDEVENT(THIS.txt_4c_Dopes, "InteractiveChange", THIS, "DopesInteractiveChange")
        BINDEVENT(THIS.txt_4c_Numes, "InteractiveChange", THIS, "NumesInteractiveChange")
    ENDPROC

    *==========================================================================
    PROTECTED FUNCTION ConexaoAtiva()
    *==========================================================================
    * A conexao global existe e esta valida? SQLEXEC com handle invalido NAO
    * devolve -1: dispara EXCECAO, e em modo de teste / validacao de UI
    * gnConnHandle vale -1 ou 0. Todo caminho que consulta o banco para os
    * lookups passa por aqui primeiro.
    *==========================================================================
        RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
    ENDFUNC

    *==========================================================================
    PROTECTED FUNCTION ObterUsuarioLogado()
    *==========================================================================
    * Equivalente ao PUBLIC "Usuar" do legado Fortyus (gc_4c_UsuarioLogado no
    * sistema novo). PADR em 10 como o proprio fAcessoEmpresa/fAcessoMovmto
    * fazem com pUsu (SigCdAcE.usuarios, SigCdAcU.usuarios e
    * SigCdAcG.usuarios sao char(10)).
    *==========================================================================
        RETURN PADR(ALLTRIM(IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")), 10)
    ENDFUNC

    *==========================================================================
    PROTECTED FUNCTION ObterFiltroAcessoEmpresa()
    *==========================================================================
    * UNIVERSO de empresas que o usuario pode escolher - a regra que o
    * fAcessoEmpresa do legado aplica ANTES de procurar o codigo digitado
    * (Framework\sigacess.PRG:732), e as condicoes que CERCAM a validacao
    * fazem parte dela (regra #21b). Transcricao literal das duas
    * restricoes do legado:
    *   1) SigCdPam.BlqmEmps ligado -> so a empresa corrente
    *      (go_4c_Sistema.cCodEmpresa, equivalente ao _Empr do legado);
    *   2) universo = SigCdEmp INNER JOIN SigCdAcE por Usuarios; se o
    *      usuario NAO tem linha nenhuma em SigCdAcE (Reccount < 1) ou eh
    *      4CONTROL, o legado reconsulta SigCdEmp INTEIRA - acesso
    *      irrestrito.
    *
    * BlqmEmps eh coluna "bit": chega ora Logico ora Numerico conforme o
    * driver, por isso ConverterParaLogico (regra #13) em vez de comparar
    * com 1.
    *
    * Devolve FRAGMENTO de WHERE (sem a palavra WHERE): o 9o argumento do
    * FormBuscaAuxiliar o envolve em " AND (...)" (contrato do
    * par_cFiltro). String vazia = nenhuma restricao.
    *==========================================================================
        LOCAL loc_cUsu, loc_cFiltro, loc_cEmpLogada, loc_nTotal

        loc_cFiltro = ""

        IF THIS.ConexaoAtiva()
            loc_cUsu = THIS.ObterUsuarioLogado()

            *-- 1) SigCdPam.BlqmEmps -> trava na empresa corrente
            IF USED("cursor_4c_AcsPam")
                USE IN cursor_4c_AcsPam
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT blqmemps FROM SigCdPam", "cursor_4c_AcsPam") > 0 ;
                    AND USED("cursor_4c_AcsPam") AND RECCOUNT("cursor_4c_AcsPam") > 0
                SELECT cursor_4c_AcsPam
                GO TOP
                IF ConverterParaLogico(cursor_4c_AcsPam.blqmemps)
                    loc_cEmpLogada = ""
                    IF TYPE("go_4c_Sistema.cCodEmpresa") = "C"
                        loc_cEmpLogada = ALLTRIM(go_4c_Sistema.cCodEmpresa)
                    ENDIF
                    IF !EMPTY(loc_cEmpLogada)
                        loc_cFiltro = "cemps = " + EscaparSQL(loc_cEmpLogada)
                    ENDIF
                ENDIF
            ENDIF

            IF USED("cursor_4c_AcsPam")
                USE IN cursor_4c_AcsPam
            ENDIF

            *-- 2) acesso por usuario em SigCdAcE (4CONTROL = acesso total)
            IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
                IF USED("cursor_4c_AcsEmp")
                    USE IN cursor_4c_AcsEmp
                ENDIF

                IF SQLEXEC(gnConnHandle, ;
                        "SELECT COUNT(*) AS nreg FROM SigCdAcE WHERE usuarios = " + EscaparSQL(loc_cUsu), ;
                        "cursor_4c_AcsEmp") > 0 AND USED("cursor_4c_AcsEmp") ;
                        AND RECCOUNT("cursor_4c_AcsEmp") > 0
                    SELECT cursor_4c_AcsEmp
                    GO TOP
                    loc_nTotal = NVL(cursor_4c_AcsEmp.nreg, 0)

                    *-- Reccount < 1 no legado = usuario sem restricao cadastrada
                    IF loc_nTotal > 0
                        loc_cFiltro = loc_cFiltro + IIF(EMPTY(loc_cFiltro), "", " AND ") + ;
                            "cemps IN (SELECT b.emps FROM SigCdAcE b WHERE b.usuarios = " + ;
                            EscaparSQL(loc_cUsu) + ")"
                    ENDIF
                ENDIF

                IF USED("cursor_4c_AcsEmp")
                    USE IN cursor_4c_AcsEmp
                ENDIF
            ENDIF
        ENDIF

        RETURN loc_cFiltro
    ENDFUNC

    *==========================================================================
    PROTECTED FUNCTION ObterFiltroAcessoMovimento()
    *==========================================================================
    * UNIVERSO de operacoes que o usuario pode escolher, transcrito de
    * fAcessoMovmto (Framework\sigacess.PRG:508):
    *   - 4CONTROL -> Select Dopes From SigCdOpe (todas);
    *   - demais   -> as operacoes cujo NDopes esta entre os "Programas"
    *     que o usuario tem em SigCdAcU, UNIDAS as que vem do GRUPO do
    *     usuario (SigCdAcU com Usuarios = Space(10) ligado por
    *     SigCdAcG.Grupos).
    * O legado monta isso em dois cursores + Union All; aqui as duas
    * listas viram duas subconsultas IN ligadas por OR - mesmo conjunto de
    * operacoes, sem as linhas duplicadas que o Union All podia produzir.
    *
    * Devolve FRAGMENTO de WHERE (sem WHERE); o OR fica seguro porque tanto
    * o FormBuscaAuxiliar quanto a consulta de validacao envolvem o
    * fragmento em parenteses proprios.
    *==========================================================================
        LOCAL loc_cUsu, loc_cFiltro

        loc_cFiltro = ""

        IF THIS.ConexaoAtiva()
            loc_cUsu = THIS.ObterUsuarioLogado()

            IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
                loc_cFiltro = "STR(ndopes, 16, 0) IN (" + ;
                    "SELECT DISTINCT STR(CAST(b.programas AS numeric(16, 0)), 16, 0) " + ;
                    "FROM SigCdAcU b " + ;
                    "WHERE b.programas LIKE '0%' AND ISNUMERIC(b.programas) = 1 " + ;
                    "AND b.usuarios = " + EscaparSQL(loc_cUsu) + ")" + ;
                    " OR STR(ndopes, 16, 0) IN (" + ;
                    "SELECT DISTINCT STR(CAST(c.programas AS numeric(16, 0)), 16, 0) " + ;
                    "FROM SigCdAcU c " + ;
                    "INNER JOIN SigCdAcG d ON d.grupos = c.grupos AND d.usuarios = " + ;
                    EscaparSQL(loc_cUsu) + " " + ;
                    "WHERE c.programas LIKE '0%' AND ISNUMERIC(c.programas) = 1 " + ;
                    "AND c.usuarios = SPACE(10))"
            ENDIF
        ENDIF

        RETURN loc_cFiltro
    ENDFUNC

    *==========================================================================
    PROCEDURE ValidarEmpsLostFocus()
    *==========================================================================
    * SIGMDVND.getEmps.Valid = fAcessoEmpresa(Usuar, 'C', This.Value, This).
    * fAcessoEmpresa NAO foi portada: no modo LOOKUP a substituicao canonica
    * eh consulta exata em SigCdEmp (chave Cemps) + FormBuscaAuxiliar quando
    * o codigo nao casa - exatamente o que o legado faz com Seek +
    * fwBuscaSel sobre o universo filtrado por acesso.
    *
    * Nao achando o codigo, o legado NAO avisa nada e NAO apaga o que foi
    * digitado: ele abre o browse e o digitado vira o prefixo da procura
    * (regra #50). MsgAviso + limpar o campo deixaria o usuario sem jeito de
    * preencher.
    *
    * O legado passa so o objeto do CODIGO (pObD ausente), ou seja nao ha
    * campo de descricao a preencher - a Razao Social aparece apenas como
    * coluna do picker.
    *==========================================================================
        LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado

        *-- guarda de reentrancia: o picker eh MODAL, tira e devolve o foco e
        *-- redispara este proprio LostFocus (regra #37/#47)
        IF THIS.this_lEmLookupEmps
            RETURN
        ENDIF

        loc_cCodigo = ALLTRIM(THIS.txt_4c_Emps.Value)

        *-- guarda de valor-nao-mudou: LostFocus dispara sempre, o Valid do
        *-- legado so roda quando o conteudo mudou
        IF loc_cCodigo == THIS.this_cUltimoEmpsValidado
            RETURN
        ENDIF

        *-- legado: llRet = Empty(pChv) -> nao procura nada
        IF EMPTY(loc_cCodigo)
            THIS.this_cUltimoEmpsValidado = ""
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        IF USED("cursor_4c_EmpsVal")
            USE IN cursor_4c_EmpsVal
        ENDIF

        loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
        loc_cSQL    = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
                      EscaparSQL(loc_cCodigo) + ;
                      IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpsVal")

        IF loc_nResultado > 0 AND USED("cursor_4c_EmpsVal") AND RECCOUNT("cursor_4c_EmpsVal") > 0
            SELECT cursor_4c_EmpsVal
            GO TOP
            THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_EmpsVal.cemps)
        ELSE
            THIS.AbrirLookupEmps()
        ENDIF

        IF USED("cursor_4c_EmpsVal")
            USE IN cursor_4c_EmpsVal
        ENDIF

        THIS.this_cUltimoEmpsValidado = ALLTRIM(THIS.txt_4c_Emps.Value)
    ENDPROC

    *==========================================================================
    PROCEDURE EmpsKeyPress(par_nKeyCode, par_nShiftAltCtrl)
    *==========================================================================
    * F4 abre o picker de Empresa direto. O teste da tecla eh OBRIGATORIO
    * (regra #47): sem ele o picker subiria a cada caractere digitado. F4 =
    * -3 (medido no VFP9 - regra #47). Enter/Tab NAO entram aqui de
    * proposito: eles ja tiram o foco do campo e disparam o LostFocus, que
    * eh o equivalente do Valid legado - duplicar abriria o picker duas
    * vezes.
    *==========================================================================
        IF par_nKeyCode = -3
            THIS.AbrirLookupEmps()
        ENDIF
    ENDPROC

    *==========================================================================
    PROCEDURE AbrirLookupEmps()
    *==========================================================================
    * Picker de Empresa (SigCdEmp) para txt_4c_Emps. Equivale ao fwBuscaSel
    * que o fAcessoEmpresa abre sobre o universo filtrado por acesso, com as
    * colunas Cemps/Razas que o legado declara (AddColuna 'Cemps' "Codigo" +
    * 'Razas' "Nome") e o mesmo titulo ("Empresas").
    *
    * Contrato do FormBuscaAuxiliar (regra #36/#37): o 1o argumento eh o
    * HANDLE da conexao; o Init ja tenta o match EXATO, entao o Show() so
    * roda quando this_lAchouRegistro eh .F., e o valor so eh atribuido sob
    * this_lSelecionou - sem essa guarda, cancelar o dialogo ZERARIA o
    * campo.
    *==========================================================================
        LOCAL loc_oBusca, loc_cFiltro, loc_oErro

        IF THIS.this_lEmLookupEmps
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        THIS.this_lEmLookupEmps = .T.

        TRY
            loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()

            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdEmp", "cursor_4c_BuscaEmps", "Cemps", ;
                ALLTRIM(THIS.txt_4c_Emps.Value), ;
                "Empresas", .F., .T., loc_cFiltro)

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
                    loc_oBusca.mAddColuna("Razas", "", "Nome")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmps")
                    SELECT cursor_4c_BuscaEmps
                    THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_BuscaEmps.Cemps)
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaEmps")
                USE IN cursor_4c_BuscaEmps
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro na busca de Empresa")
        ENDTRY

        THIS.this_lEmLookupEmps = .F.
    ENDPROC

    *==========================================================================
    PROCEDURE ValidarDopesLostFocus()
    *==========================================================================
    * SIGMDVND.getDopes.Valid = fAcessoMovmto(Usuar, This.Value, This).
    * fAcessoMovmto tambem NAO foi portada: a substituicao eh consulta exata
    * em SigCdOpe (chave Dopes) sobre o universo de operacoes liberadas +
    * FormBuscaAuxiliar quando o codigo nao casa, que eh o Seek + fwBuscaSel
    * do legado.
    *
    * SigCdOpe eh SINGLE-COLUMN: Dopes eh a chave E a descricao ao mesmo
    * tempo - NAO existe coluna descs/descrs nessa tabela, e acrescentar uma
    * segunda mAddColuna estouraria "Variable 'DESCRS' is not found" no
    * ConfigurarGrid do picker.
    *
    * Diferente do form irmao FormSIGMDVLR (onde getDopes nasce
    * Enabled = .F.), aqui o SCX NAO declara Enabled = .F. neste campo - o
    * usuario digita a operacao e este Valid eh plenamente alcancavel.
    *==========================================================================
        LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado

        IF THIS.this_lEmLookupDopes
            RETURN
        ENDIF

        loc_cCodigo = ALLTRIM(THIS.txt_4c_Dopes.Value)

        IF loc_cCodigo == THIS.this_cUltimoDopesValidado
            RETURN
        ENDIF

        *-- legado: llRet = (Empty(pUsu) Or Empty(pOpe)) -> nao procura nada
        IF EMPTY(loc_cCodigo) OR EMPTY(ALLTRIM(THIS.ObterUsuarioLogado()))
            THIS.this_cUltimoDopesValidado = loc_cCodigo
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        IF USED("cursor_4c_DopesVal")
            USE IN cursor_4c_DopesVal
        ENDIF

        loc_cFiltro = THIS.ObterFiltroAcessoMovimento()
        loc_cSQL    = "SELECT dopes FROM SigCdOpe WHERE dopes = " + ;
                      EscaparSQL(loc_cCodigo) + ;
                      IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DopesVal")

        IF loc_nResultado > 0 AND USED("cursor_4c_DopesVal") AND RECCOUNT("cursor_4c_DopesVal") > 0
            SELECT cursor_4c_DopesVal
            GO TOP
            THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_DopesVal.dopes)
        ELSE
            THIS.AbrirLookupDopes()
        ENDIF

        IF USED("cursor_4c_DopesVal")
            USE IN cursor_4c_DopesVal
        ENDIF

        THIS.this_cUltimoDopesValidado = ALLTRIM(THIS.txt_4c_Dopes.Value)
    ENDPROC

    *==========================================================================
    PROCEDURE DopesKeyPress(par_nKeyCode, par_nShiftAltCtrl)
    *==========================================================================
    * F4 (= -3, medido) abre o picker de Movimentacao.
    *==========================================================================
        IF par_nKeyCode = -3
            THIS.AbrirLookupDopes()
        ENDIF
    ENDPROC

    *==========================================================================
    PROCEDURE AbrirLookupDopes()
    *==========================================================================
    * Picker de Movimentacao (SigCdOpe.Dopes), equivalente ao fwBuscaSel que
    * o fAcessoMovmto abre sobre o universo de operacoes liberadas para o
    * usuario. Titulo e coluna como no legado (AddColuna 'Dopes'
    * "Movimentacao"); a coluna Ordes do legado eh so ordenacao interna
    * (AddColuna com titulo VAZIO) e nao entra.
    *==========================================================================
        LOCAL loc_oBusca, loc_cFiltro, loc_oErro

        IF THIS.this_lEmLookupDopes
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        THIS.this_lEmLookupDopes = .T.

        TRY
            loc_cFiltro = THIS.ObterFiltroAcessoMovimento()

            loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
                "SigCdOpe", "cursor_4c_BuscaDopes", "Dopes", ;
                ALLTRIM(THIS.txt_4c_Dopes.Value), ;
                "Movimenta" + CHR(231) + CHR(245) + "es", .F., .T., loc_cFiltro)

            IF VARTYPE(loc_oBusca) = "O"
                IF !loc_oBusca.this_lAchouRegistro
                    loc_oBusca.mAddColuna("Dopes", "", "Movimenta" + CHR(231) + CHR(227) + "o")
                    loc_oBusca.Show()
                ENDIF

                IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDopes")
                    SELECT cursor_4c_BuscaDopes
                    THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaDopes.Dopes)
                ENDIF

                loc_oBusca.Release()
            ENDIF

            IF USED("cursor_4c_BuscaDopes")
                USE IN cursor_4c_BuscaDopes
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro na busca de Movimenta" + CHR(231) + CHR(227) + "o")
        ENDTRY

        THIS.this_lEmLookupDopes = .F.
    ENDPROC

    *==========================================================================
    PROTECTED FUNCTION MontarSQLVendedores(par_cCodigoFiltro, par_cIclisExato)
    *==========================================================================
    * Transcricao LITERAL (regra #17) de SIGMDVND.getVndNew.Valid - so os
    * nomes de variavel mudam, a formula (SELECT, JOIN e a subconsulta de
    * acesso por Job) eh exatamente a do dump:
    *
    *   Select a.iclis,a.rclis,a.grupos,a.situas,a.Cpfs,a.inativas,
    *          a.ContaMats,a.Emps
    *   From SigCdCli a
    *   Inner Join SigCdGcr b On a.Grupos = b.Codigos
    *   And (Not b.Coletors = 10 Or (b.Coletors = 10
    *        And a.IClis Not In (Select Distinct c.Jobs From SigCdAcJ c
    *            Where c.Jobs Not In (Select Distinct d.Jobs From SigCdAcJ d
    *                Where d.Usuars = <par_cCodigoFiltro>))))
    *   And a.grupos = <THIS.this_cGrupoPadraoVendedores>
    *   And a.Inativas <> 2
    *
    * par_cCodigoFiltro eh o valor que o legado usa em
    * "d.Usuars = ']+This.Value+['" - o PROPRIO codigo em validacao, NAO o
    * usuario logado. Isso e preservado como esta no legado (nao "corrigido"
    * para Usuar): a regra de negocio e do legado, nao desta migracao.
    *
    * par_cIclisExato (opcional): restringe a.iclis ao codigo exato, para o
    * teste de "ja existe" em ValidarVndNewLostFocus(). Omitido, devolve o
    * UNIVERSO completo (usado por AbrirLookupVendedorNovo(), equivalente ao
    * browse do legado sobre o MESMO conjunto filtrado).
    *==========================================================================
        LOCAL loc_cSQL

        loc_cSQL = "SELECT a.iclis, a.rclis, a.grupos, a.situas, a.Cpfs, a.inativas, " + ;
                   "a.ContaMats, a.Emps " + ;
                   "FROM SigCdCli a " + ;
                   "INNER JOIN SigCdGcr b ON a.Grupos = b.Codigos " + ;
                   "AND (NOT b.Coletors = 10 OR (b.Coletors = 10 " + ;
                   "AND a.IClis NOT IN (SELECT DISTINCT c.Jobs FROM SigCdAcJ c " + ;
                   "WHERE c.Jobs NOT IN (SELECT DISTINCT d.Jobs FROM SigCdAcJ d " + ;
                   "WHERE d.Usuars = " + EscaparSQL(par_cCodigoFiltro) + ")))) " + ;
                   "AND a.grupos = " + EscaparSQL(THIS.this_cGrupoPadraoVendedores) + " " + ;
                   "AND a.Inativas <> 2"

        IF VARTYPE(par_cIclisExato) = "C" AND !EMPTY(par_cIclisExato)
            loc_cSQL = loc_cSQL + " AND a.iclis = " + EscaparSQL(par_cIclisExato)
        ENDIF

        RETURN loc_cSQL
    ENDFUNC

    *==========================================================================
    PROCEDURE ValidarVndNewLostFocus()
    *==========================================================================
    * SIGMDVND.getVndNew.Valid: monta o universo (MontarSQLVendedores),
    * tenta o match EXATO pelo codigo digitado e, achando, normaliza o
    * .Value (igual ao legado: "If Seek(...) / This.Value = CrSigVends.
    * Iclis"); nao achando, abre o picker sobre o MESMO universo
    * (AbrirLookupVendedorNovo).
    *
    * Campo vazio: o legado faz "This.Value = []" e nao procura nada - sem
    * aviso, sem apagar mais do que o proprio campo (regra #50).
    *==========================================================================
        LOCAL loc_cCodigo, loc_cSQL, loc_nResultado, loc_cCursor

        IF THIS.this_lEmLookupVndNew
            RETURN
        ENDIF

        loc_cCodigo = ALLTRIM(THIS.txt_4c_VndNew.Value)

        IF loc_cCodigo == THIS.this_cUltimoVndNewValidado
            RETURN
        ENDIF

        *-- legado: Else / This.Value = [] - campo vazio nao procura nada
        IF EMPTY(loc_cCodigo)
            THIS.txt_4c_VndNew.Value = ""
            THIS.this_cUltimoVndNewValidado = ""
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        loc_cCursor = THIS.this_oBusinessObject.this_cCursorVendedores

        IF USED(loc_cCursor)
            USE IN (loc_cCursor)
        ENDIF

        loc_cSQL = THIS.MontarSQLVendedores(loc_cCodigo, loc_cCodigo)

        loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)

        IF loc_nResultado > 0 AND USED(loc_cCursor) AND RECCOUNT(loc_cCursor) > 0
            SELECT (loc_cCursor)
            GO TOP
            THIS.txt_4c_VndNew.Value = ALLTRIM(EVALUATE(loc_cCursor + ".iclis"))

            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF
        ELSE
            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF
            THIS.AbrirLookupVendedorNovo()
        ENDIF

        THIS.this_cUltimoVndNewValidado = ALLTRIM(THIS.txt_4c_VndNew.Value)
    ENDPROC

    *==========================================================================
    PROCEDURE VndNewKeyPress(par_nKeyCode, par_nShiftAltCtrl)
    *==========================================================================
    * F4 (= -3, medido) abre o picker de Vendedor direto.
    *==========================================================================
        IF par_nKeyCode = -3
            THIS.AbrirLookupVendedorNovo()
        ENDIF
    ENDPROC

    *==========================================================================
    PROCEDURE AbrirLookupVendedorNovo()
    *==========================================================================
    * Picker de Vendedor Novo sobre o universo de MontarSQLVendedores() sem
    * restricao de iclis - equivalente ao fwbuscaint('CrSigVends', ...) que
    * o legado abre sobre a MESMA consulta, quando o Seek exato falha.
    *
    * A consulta tem JOIN (SigCdCli + SigCdGcr), entao nao cabe no modo
    * "par_cTabela" do FormBuscaAuxiliar.Init (que gera um SELECT * FROM
    * <tabela> simples) - usa-se a API manual (CREATEOBJECT sem parametros +
    * DefinirCursor + Mostrar, regra #37 fallback), reproduzindo as 5
    * colunas que o legado declara em mAddColuna (Iclis/Rclis/grupos/Cpfs/
    * Situas). DefinirCursor ja cria as 2 primeiras colunas (Iclis/Rclis)
    * com o titulo = nome do campo; sobrescritas aqui pelos titulos do
    * dump ("Codigo"/"Descricao") via this_aColunas (propriedade publica).
    *==========================================================================
        LOCAL loc_cCodigo, loc_cSQL, loc_nResultado, loc_cCursor, loc_oBusca, loc_oErro

        IF THIS.this_lEmLookupVndNew
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        THIS.this_lEmLookupVndNew = .T.

        TRY
            loc_cCodigo = ALLTRIM(THIS.txt_4c_VndNew.Value)
            loc_cCursor = THIS.this_oBusinessObject.this_cCursorVendedores

            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF

            loc_cSQL = THIS.MontarSQLVendedores(loc_cCodigo)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)

            IF loc_nResultado > 0 AND USED(loc_cCursor)
                loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")

                IF VARTYPE(loc_oBusca) = "O"
                    loc_oBusca.DefinirCursor(loc_cCursor, "Iclis", "Rclis", "Vendedores")
                    loc_oBusca.this_aColunas[1, 3] = "C" + CHR(243) + "digo"
                    loc_oBusca.this_aColunas[2, 3] = "Descri" + CHR(231) + CHR(227) + "o"
                    loc_oBusca.mAddColuna("grupos", "", "Grupo")
                    loc_oBusca.mAddColuna("Cpfs", "", "CPF/CNPJ")
                    loc_oBusca.mAddColuna("Situas", "", "Situa" + CHR(231) + CHR(227) + "o")

                    IF loc_oBusca.Mostrar()
                        THIS.txt_4c_VndNew.Value = loc_oBusca.cCodigoSelecionado
                    ENDIF

                    loc_oBusca.Release()
                ENDIF
            ENDIF

            IF USED(loc_cCursor)
                USE IN (loc_cCursor)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, "Erro na busca de Vendedor")
        ENDTRY

        THIS.this_lEmLookupVndNew = .F.
    ENDPROC

    *==========================================================================
    FUNCTION ValidarCamposObrigatorios()
    *==========================================================================
    * As TRES validacoes que o legado repete, byte a byte, no topo de
    * btnCarregar.Click E de btnConfirmar.Click:
    *
    *   If Empty(ThisForm.getEmps.Value)
    *       =MessageBox('A Empresa Nao Foi Informada!!!', 0+48, 'Dados Incompletos')
    *       ThisForm.getEmps.SetFocus
    *       Return 0
    *   EndIf
    *   ... idem getDopes ('A Operacao Nao Foi Informada!!!')
    *   ... idem getNumes ('O Codigo Nao Foi Informado!!!')
    *
    * Vive num FUNIL unico porque os dois botoes a aplicam igual: duplicar o
    * bloco faria um dos dois ficar para tras na primeira manutencao (regra
    * do guard no funil, nao em cada botao).
    *
    * Icone 48 = aviso -> MsgAviso (nunca MsgErro, que eh para falha
    * tecnica). O SetFocus no campo que faltou tambem eh do legado.
    *
    * Metodo PUBLIC (regra #3/#51): os handlers de Click chamam, e o harness
    * de teste chama de fora da classe.
    *==========================================================================
        LOCAL loc_lValido
        loc_lValido = .F.

        DO CASE
            CASE EMPTY(THIS.txt_4c_Emps.Value)
                MsgAviso("A Empresa N" + CHR(227) + "o Foi Informada!!!", ;
                         "Dados Incompletos")
                THIS.txt_4c_Emps.SetFocus()
            CASE EMPTY(THIS.txt_4c_Dopes.Value)
                MsgAviso("A Opera" + CHR(231) + CHR(227) + "o N" + CHR(227) + ;
                         "o Foi Informada!!!", "Dados Incompletos")
                THIS.txt_4c_Dopes.SetFocus()
            CASE EMPTY(THIS.txt_4c_Numes.Value)
                MsgAviso("O C" + CHR(243) + "digo N" + CHR(227) + ;
                         "o Foi Informado!!!", "Dados Incompletos")
                THIS.txt_4c_Numes.SetFocus()
            OTHERWISE
                loc_lValido = .T.
        ENDCASE

        RETURN loc_lValido
    ENDFUNC

    *==========================================================================
    FUNCTION ObterNumeroInformado()
    *==========================================================================
    * Numero da movimentacao (getNumes) como NUMERICO. O TextBox nasce com
    * .Value = 0 numerico e InputMask "999999", mas o valor pode voltar
    * CARACTERE de um caminho que o atribua como string - e ALLTRIM/STR sobre
    * numerico (ou aritmetica sobre caractere) estoura o erro 11 do VFP9.
    * O teste de VARTYPE normaliza os dois casos, como o formatador de
    * exibicao dos demais forms faz.
    *==========================================================================
        RETURN IIF(VARTYPE(THIS.txt_4c_Numes.Value) = "N", ;
                   THIS.txt_4c_Numes.Value, ;
                   VAL(TRANSFORM(THIS.txt_4c_Numes.Value)))
    ENDFUNC

    *==========================================================================
    PROCEDURE AvisarMovimentoNaoLocalizado()
    *==========================================================================
    * Mensagem do legado quando a chave EmpDopNums nao devolve cabecalho de
    * movimento (btnCarregar.Click):
    *
    *   If Not Used([LocalMvCab]) Or (Reccount([LocalMvCab]) < 1)
    *       =MessageBox('A Operacao Informada Nao foi localizada!!!', 0+48,
    *                   'Dados Incorretos')
    *       ThisForm.getEmps.SetFocus
    *
    * O legado CONFLUI "nao achei o registro" e "a consulta falhou" nesta
    * mesma mensagem - o teste dele eh so Used/Reccount. Aqui a headline eh
    * a mesma, mas quando a falha do BO NAO foi "nao localizada" (excecao,
    * SQLEXEC < 0) o detalhe tecnico de this_cMensagemErro vai junto, em
    * MsgErro: CATCH/falha nunca pode ficar silencioso (regra #9), e sem
    * isso um erro de banco apareceria disfarcado de "operacao inexistente".
    *==========================================================================
        LOCAL loc_cCabecalho, loc_cDetalhe

        loc_cCabecalho = "A Opera" + CHR(231) + CHR(227) + "o Informada N" + ;
                         CHR(227) + "o foi localizada!!!"

        loc_cDetalhe = ""
        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            loc_cDetalhe = ALLTRIM(NVL(THIS.this_oBusinessObject.this_cMensagemErro, ""))
        ENDIF

        IF EMPTY(loc_cDetalhe) OR ("LOCALIZADA" $ UPPER(loc_cDetalhe))
            MsgAviso(loc_cCabecalho, "Dados Incorretos")
        ELSE
            MsgErro(loc_cCabecalho + CHR(13) + loc_cDetalhe, "Dados Incorretos")
        ENDIF

        THIS.txt_4c_Emps.SetFocus()
    ENDPROC

    *==========================================================================
    PROTECTED PROCEDURE LimparCampos()
    *==========================================================================
    * Reset dos CINCO campos, transcrito do final de btnConfirmar.Click (e
    * identico ao bloco de limpeza do Init legado):
    *
    *   Thisform.getEmps.Value   = []
    *   Thisform.getDopes.Value  = []
    *   Thisform.getNumes.Value  = 0
    *   Thisform.getVndAnt.Value = []
    *   Thisform.getVndNew.Value = []
    *
    * getNumes volta a ZERO numerico (nao string vazia): o TextBox eh
    * numerico e trocar o tipo em runtime quebraria o InputMask e a
    * aritmetica seguinte.
    *
    * Alem dos campos, limpa o estado que PERTENCE a este par de campos e que
    * o legado nao tinha de limpar porque nao existia:
    *   - as guardas de "valor nao mudou" dos tres lookups (sem isso, redigitar
    *     o MESMO codigo depois de gravar nao revalidaria nada, porque
    *     this_cUltimo*Validado ainda guardaria o valor da gravacao anterior);
    *   - o vendedor localizado no BO, para que um Processar seguinte NAO
    *     reaproveite a movimentacao da gravacao anterior (o form eh modal mas
    *     NAO fecha entre uma troca e outra - o legado vivia o mesmo registro
    *     por sessao).
    *
    * PROTECTED declarado de proposito, e nao por descuido: LimparCampos eh
    * o ponto de extensao PROTECTED da FormBase (ela o chama em Novo() e em
    * Excluir(), caminhos CRUD que este form OPERACIONAL nunca percorre), e
    * PROTECTED na base vale para a subclasse mesmo sem modificador na
    * redefinicao (regra #51 - medido: chamar de fora estoura "Property
    * LIMPARCAMPOS is not found"). Chamadores: THIS.LimparCampos() dos
    * handlers desta classe, que eh chamada INTERNA e nao sofre a restricao.
    *==========================================================================
        THIS.txt_4c_Emps.Value   = ""
        THIS.txt_4c_Dopes.Value  = ""
        THIS.txt_4c_Numes.Value  = 0
        THIS.txt_4c_VndAnt.Value = ""
        THIS.txt_4c_VndNew.Value = ""

        *-- Invalidacao de ESTADO: as guardas dos lookups de Operacao/Vendedor
        *-- Novo e a movimentacao ja localizada no BO saem pelo MESMO funil que
        *-- os tres InteractiveChange usam (Fase 8) - a regra eh uma so e mora
        *-- num lugar so. Aqui sobram os dois itens que SO o reset completo
        *-- apaga: a guarda da Empresa (a cascata nunca limpa a Empresa, que eh
        *-- o campo de origem) e os campos de entrada guardados no BO.
        THIS.InvalidarMovimentoLocalizado()

        THIS.this_cUltimoEmpsValidado = ""

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject.this_cEmps         = ""
            THIS.this_oBusinessObject.this_cDopes        = ""
            THIS.this_oBusinessObject.this_nNumes        = 0
            THIS.this_oBusinessObject.this_cVendedorNovo = ""
        ENDIF
    ENDPROC

    *==========================================================================
    PROCEDURE Activate()
    *==========================================================================
    * O ".getEmps.SetFocus" com que o Init legado termina:
    *
    *   .getEmps.Value = [] ... .getVndNew.Value = []
    *   .getEmps.SetFocus
    *
    * Por que NAO fica no Init/InicializarForm: ali o form ainda nao foi
    * exibido (InicializarForm roda DENTRO do Init, antes do Show()) e SetFocus
    * em controle de janela nao visivel estoura em runtime. Activate eh o
    * primeiro evento que roda com a janela ja na tela.
    *
    * Por que a guarda this_lFocoInicialAplicado: Activate dispara a CADA
    * ativacao, inclusive quando o FormBuscaAuxiliar MODAL de um dos tres
    * lookups fecha e devolve o foco a esta tela. Sem a guarda, dispensar um
    * picker jogaria o foco de volta na Empresa e o usuario perderia a posicao
    * no meio do preenchimento.
    *
    * Dentro de TRY porque SetFocus falha quando o controle esta invisivel ou
    * desabilitado, e foco inicial nao vale derrubar a abertura da tela; o
    * CATCH nunca fica silencioso (regra #9), mas a falha eh de UX e nao de
    * dado - por isso MsgAviso e nao MsgErro.
    *==========================================================================
        LOCAL loc_oErro

        DODEFAULT()

        IF !THIS.this_lFocoInicialAplicado
            THIS.this_lFocoInicialAplicado = .T.

            TRY
                THIS.txt_4c_Emps.SetFocus()
            CATCH TO loc_oErro
                MsgAviso("N" + CHR(227) + "o foi poss" + CHR(237) + ;
                         "vel posicionar o foco no campo Empresa:" + CHR(13) + ;
                         loc_oErro.Message, "Aten" + CHR(231) + CHR(227) + "o")
            ENDTRY
        ENDIF
    ENDPROC

    *==========================================================================
    PROCEDURE InvalidarMovimentoLocalizado()
    *==========================================================================
    * Funil da invalidacao de ESTADO que acompanha a cascata dos tres
    * InteractiveChange (e tambem o LimparCampos). Duas coisas, que o legado
    * nao precisava desfazer porque nao as tinha:
    *
    *   1) as guardas "valor nao mudou" dos lookups (this_cUltimo*Validado).
    *      Elas existem porque LostFocus dispara SEMPRE, enquanto o Valid do
    *      legado so rodava quando o conteudo mudava. Se o campo eh LIMPO pela
    *      cascata e o usuario redigita o MESMO codigo, a guarda acharia que
    *      nada mudou e o lookup nao revalidaria nada - o codigo entraria sem
    *      conferencia.
    *
    *   2) a movimentacao JA localizada no BO. O legado era modal e vivia um
    *      registro por sessao; aqui a tela NAO fecha entre uma troca e outra,
    *      entao this_cEmpDopNums / this_cVendedorAnterior /
    *      this_lVendedorAnteriorCarregado continuariam apontando para a chave
    *      ANTERIOR depois de o usuario mexer na chave. Como Atualizar() recusa
    *      gravar sem this_lVendedorAnteriorCarregado, baixar a flag aqui eh o
    *      que garante que Processar nunca grave sobre a chave velha.
    *
    * Mora num lugar so (regra do guard no funil, nao em cada chamador): os
    * tres handlers de cascata e o LimparCampos aplicam a MESMA regra.
    *
    * Metodo PUBLIC: chamado pelos handlers PUBLIC desta classe e alcancavel
    * pelo harness de teste, que chama metodos direto no form, de fora da
    * classe (regra #3) - PROTECTED falharia com "Property ... is not found".
    *==========================================================================
        THIS.this_cUltimoDopesValidado  = ""
        THIS.this_cUltimoVndNewValidado = ""

        IF VARTYPE(THIS.this_oBusinessObject) = "O"
            THIS.this_oBusinessObject.this_cEmpDopNums                = ""
            THIS.this_oBusinessObject.this_cVendedorAnterior          = ""
            THIS.this_oBusinessObject.this_lVendedorAnteriorCarregado = .F.
        ENDIF
    ENDPROC

    *==========================================================================
    PROCEDURE EmpsInteractiveChange()
    *==========================================================================
    * SIGMDVND.getEmps.InteractiveChange - transcricao literal:
    *
    *   ThisForm.getDopes.Value  = []
    *   ThisForm.getNumes.Value  = 0
    *   ThisForm.getVndAnt.Value = []
    *   ThisForm.getVndNew.Value = []
    *
    * A Empresa eh a PRIMEIRA parte da chave posicional EmpDopNums, entao
    * mexer nela desmancha a chave inteira e tudo o que dela derivava.
    *
    * getNumes volta a ZERO NUMERICO (nao string vazia): o TextBox eh numerico
    * com InputMask "999999", e trocar o tipo em runtime quebraria a mascara e
    * a aritmetica de ObterNumeroInformado().
    *
    * this_cUltimoEmpsValidado NAO eh zerado aqui: a Empresa eh justamente o
    * campo que o usuario esta digitando, e o lookup dela roda no LostFocus
    * logo a seguir, comparando o valor NOVO com o ultimo validado - zerar a
    * guarda aqui nao mudaria o resultado e apagaria o unico registro de qual
    * codigo de empresa ja passou pela conferencia.
    *==========================================================================
        THIS.txt_4c_Dopes.Value  = ""
        THIS.txt_4c_Numes.Value  = 0
        THIS.txt_4c_VndAnt.Value = ""
        THIS.txt_4c_VndNew.Value = ""

        THIS.InvalidarMovimentoLocalizado()
    ENDPROC

    *==========================================================================
    PROCEDURE DopesInteractiveChange()
    *==========================================================================
    * SIGMDVND.getDopes.InteractiveChange - transcricao literal:
    *
    *   ThisForm.getNumes.Value  = 0
    *   ThisForm.getVndAnt.Value = []
    *   ThisForm.getVndNew.Value = []
    *
    * A Operacao eh a SEGUNDA parte da chave: a Empresa (digitada antes) fica
    * de pe, o Numero e os dois vendedores caem. O legado NAO limpa a Empresa
    * aqui - nao inventar.
    *==========================================================================
        THIS.txt_4c_Numes.Value  = 0
        THIS.txt_4c_VndAnt.Value = ""
        THIS.txt_4c_VndNew.Value = ""

        THIS.InvalidarMovimentoLocalizado()
    ENDPROC

    *==========================================================================
    PROCEDURE NumesInteractiveChange()
    *==========================================================================
    * SIGMDVND.getNumes.InteractiveChange - transcricao literal:
    *
    *   ThisForm.getVndAnt.Value = []
    *   ThisForm.getVndNew.Value = []
    *
    * O Numero eh a ULTIMA parte da chave: so os dois vendedores caem.
    *==========================================================================
        THIS.txt_4c_VndAnt.Value = ""
        THIS.txt_4c_VndNew.Value = ""

        THIS.InvalidarMovimentoLocalizado()
    ENDPROC

    *==========================================================================
    PROTECTED FUNCTION FormParaBO()
    *==========================================================================
    * Transfere para o BO os QUATRO campos digitaveis da tela, mais o grupo
    * padrao de vendedores lido de SigCdPam na abertura:
    *
    *   txt_4c_Emps   -> this_cEmps         (SigMvCab.emps  char(3))
    *   txt_4c_Dopes  -> this_cDopes        (SigMvCab.dopes char(20))
    *   txt_4c_Numes  -> this_nNumes        (SigMvCab.numes numeric(6,0))
    *   txt_4c_VndNew -> this_cVendedorNovo (valor gravado em vends char(10))
    *
    * txt_4c_VndAnt NAO entra: eh somente-leitura (o "When -> Return .F." do
    * legado) e seu valor vem SEMPRE do banco, nunca da tela - transferi-lo de
    * volta deixaria o log de alteracao mentir sobre o vendedor anterior.
    *
    * O ALLTRIM eh aplicado na GRAVACAO da property, nunca na montagem da
    * chave: quem monta EmpDopNums eh o BO, com PADR na largura real de cada
    * coluna (regra #42 - ALLTRIM nas PARTES encurta a chave e o WHERE devolve
    * ZERO linha em silencio).
    *
    * O Numero passa por ObterNumeroInformado(), que normaliza Caractere para
    * Numerico - aritmetica/ALLTRIM com o tipo trocado estoura o erro 11 do
    * VFP9, e o .Value pode voltar string de um caminho que o atribua assim.
    *
    * Devolve LOGICAL e o chamador ABORTA quando ela eh .F.: FormParaBO que
    * falha no meio e deixa o fluxo seguir grava registro PARCIAL (defeito
    * silencioso, pior que a caixa de erro).
    *
    * PROTECTED de proposito: eh o ponto de extensao PROTECTED de mesmo nome
    * da FormBase (que o chama em Salvar(), caminho CRUD que este form
    * OPERACIONAL nunca percorre), e PROTECTED na base vale para a subclasse
    * mesmo sem o modificador na redefinicao (regra #51). Chamador unico:
    * THIS.CarregarDadosMovimento(), que eh chamada INTERNA.
    *==========================================================================
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .F.
        ENDIF

        TRY
            THIS.this_oBusinessObject.this_cEmps  = ALLTRIM(THIS.txt_4c_Emps.Value)
            THIS.this_oBusinessObject.this_cDopes = ALLTRIM(THIS.txt_4c_Dopes.Value)
            THIS.this_oBusinessObject.this_nNumes = THIS.ObterNumeroInformado()
            THIS.this_oBusinessObject.this_cVendedorNovo = ALLTRIM(THIS.txt_4c_VndNew.Value)
            THIS.this_oBusinessObject.this_cGrupoPadraoVendedores = ;
                ALLTRIM(THIS.this_cGrupoPadraoVendedores)

            loc_lSucesso = .T.
        CATCH TO loc_oErro
            loc_lSucesso = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGMDVND.FormParaBO")
        ENDTRY

        RETURN loc_lSucesso
    ENDFUNC

    *==========================================================================
    PROTECTED PROCEDURE BOParaForm()
    *==========================================================================
    * Sentido inverso, e SO do UNICO campo que o legado de fato copia do
    * cursor para a tela (btnCarregar.Click):
    *
    *   ThisForm.getVndAnt.Value = LocalMvCab.Vends
    *   ThisForm.getVndAnt.Refresh
    *
    * Por que Empresa / Operacao / Numero / Vendedor Novo NAO sao reescritos
    * aqui: eles sao a ENTRADA do usuario, e este metodo roda DENTRO do funil
    * de carga (CarregarDadosMovimento), que o botao "..." e o "Processar"
    * disparam com a tela preenchida. Espelhar as properties de volta nesses
    * quatro campos APAGARIA a digitacao em curso - o valor do BO eh o mesmo
    * que acabou de sair deles, mas ja normalizado (ALLTRIM), e devolve-lo
    * mudaria o conteudo sob o cursor do usuario sem nenhum ganho.
    *
    * O Refresh explicito eh do legado e eh necessario: atribuir .Value a um
    * TextBox ReadOnly nao garante o repintar imediato.
    *
    * PROTECTED pelo mesmo motivo de FormParaBO (ponto de extensao da
    * FormBase, regra #51). Chamador unico: THIS.CarregarDadosMovimento().
    *==========================================================================
        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN
        ENDIF

        THIS.txt_4c_VndAnt.Value = THIS.this_oBusinessObject.this_cVendedorAnterior
        THIS.txt_4c_VndAnt.Refresh()
    ENDPROC

    *==========================================================================
    PROCEDURE CarregarDadosMovimento()
    *==========================================================================
    * FUNIL de carga do movimento, equivalente ao corpo de btnCarregar.Click
    * do legado depois das tres validacoes:
    *
    *   lcEdn = Padr(getEmps.Value,3) + Padr(getDopes.Value,20) + Str(getNumes.Value,6)
    *   ThisForm.poDataMgr.CursorQuery('SigMvCab','LocalMvCab','EmpDopNums',lcEdn,'Vends')
    *   If Not Used([LocalMvCab]) Or (Reccount([LocalMvCab]) < 1)  -> nao achou
    *   ThisForm.getVndAnt.Value = LocalMvCab.Vends
    *
    * Tres passos: FormParaBO (tela -> BO) / BO.BuscarMovimento (monta a chave
    * POSICIONAL de 29 caracteres e consulta SigMvCab) / BOParaForm (BO ->
    * getVndAnt). A consulta propriamente dita mora no BO, que aplica PADR na
    * largura REAL de cada coluna - ALLTRIM nas partes encurtaria a chave e o
    * WHERE devolveria ZERO linha em silencio (regra #42).
    *
    * Existe como FUNIL, e nao duplicado nos dois botoes, porque "..." e
    * "Processar" precisam EXATAMENTE da mesma carga: repetir o bloco faria um
    * dos dois ficar para tras na primeira manutencao.
    *
    * Devolve .T. somente quando o movimento foi LOCALIZADO. NAO exibe a
    * mensagem de "nao localizada" - quem decide avisar eh o chamador, porque
    * o legado trata o caso de formas diferentes nos dois botoes.
    *
    * Nenhum RETURN dentro do TRY/CATCH (regra #1): loc_lAchou carrega o
    * resultado e o unico RETURN fica DEPOIS do ENDTRY.
    *
    * Declarado PROCEDURE (nao FUNCTION) e devolvendo LOGICAL: em VFP9 os dois
    * sao sinonimos, e PROCEDURE com RETURN eh o idioma do projeto (ver
    * SIGMDVNDBO.Atualizar). Metodo PUBLIC: chamado pelos handlers de Click e
    * alcancavel pelo harness de teste, que chama metodos direto no form, de
    * fora da classe (regra #3).
    *==========================================================================
        LOCAL loc_lAchou, loc_oErro
        loc_lAchou = .F.

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN .F.
        ENDIF

        *-- Sem conexao real (teste automatizado / validacao de UI) nao ha o
        *-- que consultar: SQLEXEC com handle invalido dispara EXCECAO.
        IF !THIS.ConexaoAtiva()
            RETURN .F.
        ENDIF

        IF !THIS.FormParaBO()
            RETURN .F.
        ENDIF

        TRY
            loc_lAchou = THIS.this_oBusinessObject.BuscarMovimento()

            IF loc_lAchou
                THIS.BOParaForm()
            ENDIF
        CATCH TO loc_oErro
            loc_lAchou = .F.
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro ao carregar o vendedor atual")
        ENDTRY

        RETURN loc_lAchou
    ENDPROC

    *==========================================================================
    PROCEDURE BtnCarregarClick()
    *==========================================================================
    * SIGMDVND.btnCarregar.Click (botao "..."): transcricao literal.
    *
    *   <as tres validacoes de ValidarCamposObrigatorios>
    *   lcEdn = Padr(getEmps.Value,3) + Padr(getDopes.Value,20) + Str(getNumes.Value,6)
    *   ThisForm.poDataMgr.CursorQuery('SigMvCab','LocalMvCab','EmpDopNums',lcEdn,'Vends')
    *   If Not Used([LocalMvCab]) Or (Reccount([LocalMvCab]) < 1)
    *       =MessageBox('A Operacao Informada Nao foi localizada!!!', ...)
    *       ThisForm.getEmps.SetFocus
    *       Return 0
    *   EndIf
    *   ThisForm.getVndAnt.Value = LocalMvCab.Vends
    *   ThisForm.getVndAnt.Refresh
    *
    * A consulta mora no BO (SIGMDVNDBO.BuscarMovimento, metodo PUBLIC), que
    * monta a chave POSICIONAL de 29 caracteres com PADR nas PARTES - aplicar
    * ALLTRIM ali encurtaria a chave e o WHERE devolveria ZERO linha em
    * silencio (regra #42). A sequencia tela -> BO -> consulta -> tela esta no
    * FUNIL THIS.CarregarDadosMovimento() (Fase 8), compartilhado com o botao
    * "Processar", que precisa exatamente da mesma carga.
    *
    * O legado NAO move o foco quando acha o registro (nao ha SetFocus no
    * caminho de sucesso): o usuario fica no proprio "..." e vai de Tab para
    * o campo seguinte. Nao inventar SetFocus aqui.
    *
    * Os RETURN de guarda ficam FORA do TRY/CATCH (regra #1) - aqui nao ha
    * TRY nenhum: o funil ja trata a excecao da consulta.
    *==========================================================================
        IF !THIS.ValidarCamposObrigatorios()
            RETURN
        ENDIF

        IF !THIS.CarregarDadosMovimento()
            THIS.AvisarMovimentoNaoLocalizado()
        ENDIF
    ENDPROC

    *==========================================================================
    PROCEDURE BtnProcessarClick()
    *==========================================================================
    * SIGMDVND.cntBotoes.btnConfirmar.Click ("Processar"): grava a troca do
    * vendedor. Transcricao do legado, na MESMA ordem:
    *
    *   <as tres validacoes de ValidarCamposObrigatorios>
    *   lcEdn = Padr(getEmps.Value,3) + Padr(getDopes.Value,20) + Str(getNumes.Value,6)
    *   If Messagebox([Confirma a alteracao do Vendedor?],4+32,[Atencao])<>6
    *       Return .F.
    *   Endif
    *   =fGravarLog('T', [SIGMDVND], [ALTERAR], lcMsg, Usuar)
    *   lcUpdate = [Update SigMvCab Set Vends = ']+lcVndNew+[' Where EmpDopNums = ']+lcEdn+[' ]
    *   ... SqlExecute / Commit / Rollback ...
    *   Messagebox([Gravacao Realizada.],0+64,[Aviso],5000)   ou
    *   Messagebox('Favor reinicializar o processo.',16,'Falha na Conexao (Update)')
    *   <limpa os cinco campos e volta o foco para getEmps>
    *
    * O log, o UPDATE, a auditoria e o commit/rollback estao em
    * SIGMDVNDBO.Atualizar() (PUBLIC - regra #51); aqui ficam as validacoes,
    * a confirmacao e as mensagens, com os textos do legado.
    *
    * MsgConfirma devolve LOGICAL (regra #7) - nunca comparar com 6.
    *
    * UMA divergencia DELIBERADA, documentada: o legado dispara o UPDATE sem
    * conferir se a chave EXISTE, e SqlExecute devolve sucesso para um UPDATE
    * que afetou ZERO linha - quem clicasse em Processar sem ter usado o "..."
    * (ou com um numero inexistente) veria "Gravacao Realizada." sem nada ter
    * sido gravado. Aqui a movimentacao eh LOCALIZADA antes (mesma consulta e
    * MESMA mensagem do proprio botao "..." do legado), para nao reportar
    * sucesso sem gravacao. Isso tambem garante que o "Anterior(...)" do log
    * seja o vendedor REALMENTE gravado, e nao o campo de tela - que estaria
    * vazio se o "..." nao tivesse sido acionado.
    *
    * O que NAO foi inventado: o legado nao exige vendedor NOVO preenchido
    * (getVndNew.Valid aceita vazio e o devolve como []), e gravar vazio
    * LIMPA o vendedor da movimentacao - SigMvCab.vends eh char(10) NOT NULL,
    * entao string vazia eh valor valido. Acrescentar uma quarta validacao
    * mudaria comportamento alcancavel pelo usuario (PILAR 1), por isso as
    * guardas sao as TRES do legado e nada mais.
    *
    * A limpeza final eh INCONDICIONAL no legado (roda depois tanto do
    * sucesso quanto da falha de gravacao) e esta transcrita assim; o unico
    * caminho que NAO limpa eh a movimentacao nao localizada, que no legado
    * tambem devolve "Return 0" preservando o que foi digitado (btnCarregar).
    *==========================================================================
        LOCAL loc_lAchou, loc_lGravou, loc_oErro, loc_oBO

        IF !THIS.ValidarCamposObrigatorios()
            RETURN
        ENDIF

        IF !THIS.ConexaoAtiva()
            RETURN
        ENDIF

        IF VARTYPE(THIS.this_oBusinessObject) != "O"
            RETURN
        ENDIF

        *-- Confirmacao do legado, antes de qualquer gravacao
        IF !MsgConfirma("Confirma a altera" + CHR(231) + CHR(227) + "o do Vendedor?", ;
                        "Aten" + CHR(231) + CHR(227) + "o")
            RETURN
        ENDIF

        loc_oBO     = THIS.this_oBusinessObject
        loc_lGravou = .F.

        *-- MESMO funil do botao "...": transfere a tela para o BO (inclusive o
        *-- vendedor NOVO), localiza a movimentacao pela chave posicional e
        *-- espelha em txt_4c_VndAnt o vendedor atual lido do banco. O legado
        *-- so tinha esse campo preenchido se o "..." tivesse sido acionado
        *-- antes - aqui a carga eh garantida, o que tambem faz o "Anterior(...)"
        *-- do log ser o vendedor REALMENTE gravado e nao o campo de tela.
        loc_lAchou = THIS.CarregarDadosMovimento()

        IF loc_lAchou
            TRY
                loc_lGravou = loc_oBO.Atualizar()
            CATCH TO loc_oErro
                loc_lGravou = .F.
                MsgErro(loc_oErro.Message + CHR(13) + ;
                        "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure, ;
                        "Erro ao processar a troca de vendedor")
            ENDTRY
        ENDIF

        DO CASE
            CASE !loc_lAchou
                *-- Nao grava nada e PRESERVA o que o usuario digitou
                THIS.AvisarMovimentoNaoLocalizado()

            CASE loc_lGravou
                MsgInfo("Grava" + CHR(231) + CHR(227) + "o Realizada.", "Aviso")
                THIS.LimparCampos()
                THIS.txt_4c_Emps.SetFocus()

            OTHERWISE
                *-- SIGMDVNDBO.Atualizar() ja exibe a falha do SQL Server e
                *-- marca this_lErroExibido; a mensagem do legado so sai
                *-- quando a base NAO falou nada (regra #20).
                IF !loc_oBO.this_lErroExibido
                    MsgErro("Favor reinicializar o processo.", ;
                            "Falha na Conex" + CHR(227) + "o (Update)")
                ENDIF
                THIS.LimparCampos()
                THIS.txt_4c_Emps.SetFocus()
        ENDCASE
    ENDPROC

    *==========================================================================
    PROCEDURE BtnCancelarClick()
    *==========================================================================
    * SIGMDVND.cntBotoes.btnSair.Click: ThisForm.Release - e nada mais (o
    * legado nao pergunta nada nem desfaz nada: a gravacao do Processar ja
    * commitou e nao ha edicao em curso em cursor algum).
    *
    * Buttons(2) tem Cancel = .T. (ver ConfigurarBotoes), entao o ESC dispara
    * este mesmo Click - igual ao ToolTipText "[Esc] Encerrar" do legado.
    *
    * Os cursores e o BO sao liberados no Destroy(), que o Release() dispara.
    *==========================================================================
        THIS.Release()
    ENDPROC

    *==========================================================================
    PROCEDURE TornarControlesVisiveis(par_oContainer)
    *==========================================================================
    * Torna visiveis, recursivamente, os controles criados por AddObject (que
    * nascem com Visible = .F.). Sem lista de excecao: esta tela nao tem
    * container flutuante nem controle que o legado mantenha oculto.
    *
    * NUNCA tocar THIS.Visible aqui: InicializarForm roda DENTRO do Init, antes
    * do Show(), e exibir o form nesse ponto torna WindowType read-only.
    *==========================================================================
        LOCAL loc_nI, loc_oControl, loc_nP

        IF VARTYPE(par_oContainer) != "O"
            par_oContainer = THIS
        ENDIF

        FOR loc_nI = 1 TO par_oContainer.ControlCount
            loc_oControl = par_oContainer.Controls(loc_nI)

            IF VARTYPE(loc_oControl) = "O"
                IF PEMSTATUS(loc_oControl, "Visible", 5)
                    loc_oControl.Visible = .T.
                ENDIF

                IF UPPER(loc_oControl.BaseClass) = "PAGEFRAME"
                    FOR loc_nP = 1 TO loc_oControl.PageCount
                        THIS.TornarControlesVisiveis(loc_oControl.Pages(loc_nP))
                    ENDFOR
                ENDIF

                IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND ;
                   loc_oControl.ControlCount > 0
                    THIS.TornarControlesVisiveis(loc_oControl)
                ENDIF
            ENDIF
        ENDFOR
    ENDPROC

    *==========================================================================
    PROCEDURE Destroy()
    *==========================================================================
    * Legado (SIGMDVND.Release): apenas DoDefault(). Aqui, alem do DODEFAULT()
    * obrigatorio (FormBase.Destroy reconstroi os popups do menu principal),
    * fecham-se os cursores que o BO popula e libera-se o proprio BO.
    *==========================================================================
        LOCAL loc_oErro

        TRY
            IF VARTYPE(THIS.this_oBusinessObject) = "O"
                IF USED(THIS.this_oBusinessObject.this_cCursorParametros)
                    USE IN (THIS.this_oBusinessObject.this_cCursorParametros)
                ENDIF
                IF USED(THIS.this_oBusinessObject.this_cCursorMovimento)
                    USE IN (THIS.this_oBusinessObject.this_cCursorMovimento)
                ENDIF
                IF USED(THIS.this_oBusinessObject.this_cCursorVendedores)
                    USE IN (THIS.this_oBusinessObject.this_cCursorVendedores)
                ENDIF
                IF USED(THIS.this_oBusinessObject.this_cCursorHistorico)
                    USE IN (THIS.this_oBusinessObject.this_cCursorHistorico)
                ENDIF

                THIS.this_oBusinessObject = .NULL.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + ;
                    "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                    "Procedure: " + loc_oErro.Procedure, ;
                    "Erro em FormSIGMDVND.Destroy")
        ENDTRY

        DODEFAULT()
    ENDPROC

ENDDEFINE

*-- Fim de FormSIGMDVND.prg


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

