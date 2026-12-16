*==============================================================================
* CONFIG.PRG
* Configuracoes globais da aplicacao
* Define constantes e configuracoes utilizadas em todo o sistema
*==============================================================================

*------------------------------------------------------------------------------
* Configuracoes do Sistema
*------------------------------------------------------------------------------

* Nome da aplicacao
#DEFINE APP_NOME "Sistema Visual FoxPro 9"
#DEFINE APP_VERSAO "1.0.0"
#DEFINE APP_EMPRESA "Sua Empresa"

*------------------------------------------------------------------------------
* Configuracoes de Banco de Dados
*------------------------------------------------------------------------------

* String de conexao SQL Server
* IMPORTANTE: Ajustar conforme seu ambiente
#DEFINE DB_SERVER "192.168.0.222"
#DEFINE DB_NOME "DB_MTCRL_PRE"
#DEFINE DB_USUARIO "4control"
#DEFINE DB_SENHA "f2016jstcr%@"

* Timeout de conexao (em segundos)
#DEFINE DB_TIMEOUT 30

* Timeout de query (em segundos)
#DEFINE DB_QUERY_TIMEOUT 300

*-- Timeout global de conexao VFP9: evita hang de 300s em servidor inacessivel
*-- Deve ser chamado ANTES de qualquer SQLSTRINGCONNECT/SQLCONNECT
=SQLSETPROP(0, "ConnectTimeOut", 30)
*-- DispLogin=3: impede dialog ODBC de login em modo nao-atendido (pipeline)
*-- Sem isso, ConnectTimeOut nao funciona: VFP fica bloqueado no modal ODBC
=SQLSETPROP(0, "DispLogin", 3)
=SQLSETPROP(0, "DispWarnings", .F.)

*------------------------------------------------------------------------------
* Configuracoes de Caminhos (padrao: gc_4c_Caminho...)
* IMPORTANTE: Usar SEMPRE caminhos relativos baseados em SYS(16)
*------------------------------------------------------------------------------

* Caminho base da aplicacao
PUBLIC gc_4c_CaminhoBase
gc_4c_CaminhoBase = JUSTPATH(SYS(16))  && Obtem caminho do PRG atual

* Caminho das classes
PUBLIC gc_4c_CaminhoClasses
gc_4c_CaminhoClasses = ADDBS(gc_4c_CaminhoBase) + "..\classes\"

* Caminho dos utilitarios
PUBLIC gc_4c_CaminhoUtils
gc_4c_CaminhoUtils = ADDBS(gc_4c_CaminhoBase) + "..\utils\"

* Caminho dos formularios
PUBLIC gc_4c_CaminhoForms
gc_4c_CaminhoForms = ADDBS(gc_4c_CaminhoBase) + "..\forms\"

* Caminho dos icones (pasta C:\4c\vbmp\)
PUBLIC gc_4c_CaminhoIcones
gc_4c_CaminhoIcones = ADDBS(gc_4c_CaminhoBase) + "..\..\..\vbmp\"

* Caminho do Framework legado Fortyus (VCXs para forms wrapper como FormCliente/clsconta)
PUBLIC gc_4c_CaminhoFramework
gc_4c_CaminhoFramework = ADDBS(gc_4c_CaminhoBase) + "..\..\..\Framework\"

* Caminho dos relatorios
PUBLIC gc_4c_CaminhoReports
gc_4c_CaminhoReports = ADDBS(gc_4c_CaminhoBase) + "..\reports\"

*------------------------------------------------------------------------------
* Aliases para compatibilidade (codigo legado que usa nomes antigos)
*------------------------------------------------------------------------------
PUBLIC gcCaminhoBase, gcCaminhoClasses, gcCaminhoUtils, gcCaminhoForms, gcCaminhoIcones, gcCaminhoReports
gcCaminhoBase = gc_4c_CaminhoBase
gcCaminhoClasses = gc_4c_CaminhoClasses
gcCaminhoUtils = gc_4c_CaminhoUtils
gcCaminhoForms = gc_4c_CaminhoForms
gcCaminhoIcones = gc_4c_CaminhoIcones
gcCaminhoReports = gc_4c_CaminhoReports

*-- Alias curto para icones (usado por forms migrados com Picture)
PUBLIC gc_4c_Icones
gc_4c_Icones = gc_4c_CaminhoIcones

*------------------------------------------------------------------------------
* Variaveis Globais Padronizadas (nomenclatura: g + tipo + _4c_ + Nome)
*------------------------------------------------------------------------------

* Usuario logado (para auditoria)
PUBLIC gc_4c_UsuarioLogado
gc_4c_UsuarioLogado = "SISTEMA"

* Logo para relatorios (usa caminho relativo)
* IMPORTANTE: Se o arquivo nao existir, deixar vazio para o Print When
* "not empty(gcLogoRel)" dos FRXs legados retornar .F. e nao tentar carregar
* imagem inexistente (causa "Invalid path or file name" em REPORT FORM).
PUBLIC gc_4c_LogoRelatorio
gc_4c_LogoRelatorio = ADDBS(gc_4c_CaminhoIcones) + "logo.bmp"
IF NOT FILE(gc_4c_LogoRelatorio)
    gc_4c_LogoRelatorio = ""
ENDIF

* Cabecalho para relatorios
PUBLIC gc_4c_CabecalhoRelatorio
gc_4c_CabecalhoRelatorio = "EMPRESA TESTE LTDA"

* Rodape para relatorios
PUBLIC gc_4c_RodapeRelatorio
gc_4c_RodapeRelatorio = ""

* Flag de modo UI (validacao automatizada / testes sem banco)
* .T. = pular queries SQL em LostFocus handlers; .F. = producao normal
PUBLIC gb_4c_ValidandoUI
gb_4c_ValidandoUI = .F.

* Objeto Sistema
PUBLIC go_4c_Sistema
go_4c_Sistema = CREATEOBJECT("Empty")
ADDPROPERTY(go_4c_Sistema, "NomeSistema", "Sistema VFP9")
ADDPROPERTY(go_4c_Sistema, "cEmpresa", "EMPRESA TESTE LTDA")
ADDPROPERTY(go_4c_Sistema, "cCodEmpresa", "01")
ADDPROPERTY(go_4c_Sistema, "cCNPJ", "00.000.000/0001-00")
ADDPROPERTY(go_4c_Sistema, "cEndereco", "")
ADDPROPERTY(go_4c_Sistema, "cCidade", "")
ADDPROPERTY(go_4c_Sistema, "cUF", "")
ADDPROPERTY(go_4c_Sistema, "cTelefone", "")
ADDPROPERTY(go_4c_Sistema, "cUsuario", "SISTEMA")
ADDPROPERTY(go_4c_Sistema, "cVersao", "1.0.0")
ADDPROPERTY(go_4c_Sistema, "BuscaP", .F.)
ADDPROPERTY(go_4c_Sistema, "BuscaNome", "RClis")
ADDPROPERTY(go_4c_Sistema, "Matrizes", .F.)
ADDPROPERTY(go_4c_Sistema, "Transitorio", "")

*-- Fortyus VCX compat (Erro122): wrapper classresp.vcx/framework.vcx referenciam
*-- goSistema.Usuario (32x), .DirImagens (3x), .ControlaImp (2x), .QtdDecimais (2x)
*-- Sem essas properties: "Property USUARIO is not found" ao instanciar GET_GRUPOVEN
*-- (cascateado como "Error instantiating the object GET_GRUPOVEN").
ADDPROPERTY(go_4c_Sistema, "Usuario", "SISTEMA")
ADDPROPERTY(go_4c_Sistema, "DirImagens", ADDBS(gc_4c_CaminhoFramework) + "Imagens\")
ADDPROPERTY(go_4c_Sistema, "ControlaImp", .F.)
ADDPROPERTY(go_4c_Sistema, "QtdDecimais", 2)

*-- Fortyus compat: goSistema.Sys2015Tmp eh o PREFIXO que o legado poe no nome
*-- dos arquivos temporarios de imagem, para poder identifica-los/limpa-los:
*--     lcArquivo = Sys(2023) + [\] + goSistema.Sys2015Tmp + Sys(2015) + [.jpg]
*-- A property nunca foi criada aqui, e MEDIDO no VFP9 (2026-11-08) a leitura
*-- de property ausente em objeto Empty estoura "Property SYS2015TMP is not
*-- found." (PEMSTATUS devolve .F., TYPE devolve "U") - ou seja, todo site que
*-- monta nome de arquivo temporario quebrava em RUNTIME ao exibir a foto do
*-- produto. Sites que dependem disto: sigtosenBO (2), Formrst (2),
*-- Formsigtosen (2) e SigOpLclBO.
ADDPROPERTY(go_4c_Sistema, "Sys2015Tmp", "4c_tmp_")

*-- Fortyus VCX compat (Erro163_Aba1): goSistema.ObjectConn eh o gerenciador de
*-- CONEXOES NOMEADAS do legado (classe cOpenConn, classes\sigclcnx.PRG). O
*-- fSqlConector consulta-o sempre que recebe um NOME em vez de um handle:
*--     .poDataMgr = CreateObject('fSqlConector', 'cep')   && fwcep/frmceps.Init
*--     This.pnIdConn = goSistema.ObjectConn.Connect(@pNum, pOkc)
*-- Sem a property, Type([goSistema.ObjectConn]) <> 'O', pnIdConn vira -1 e o
*-- proprio VCX exibe 'Impossivel Efetuar Conexao Com o Servidor de Banco de
*-- Dados...' (titulo 'CreateObject') - era o erro ao digitar o CEP no Cadastro
*-- de Cliente. Instanciada em main.prg:ConectarBancoDados (precisa da string de
*-- conexao); aqui so se reserva o nome.
ADDPROPERTY(go_4c_Sistema, "ObjectConn", .NULL.)

*-- Fortyus compat: goSistema.DirFiscais eh o DIRETORIO FISCAL do legado - onde
*-- o PAF grava darumaframework.xml, os arquivos de contingencia offline (*.CTG)
*-- e os XML recuperados. A property nunca foi criada aqui, e leitura de
*-- property ausente em objeto Empty estoura "Property DIRFISCAIS is not found."
*-- em RUNTIME (mesma familia do Sys2015Tmp acima). Sites que dependem disto:
*-- SigNfcCtBO, SigReIdtBO, FormSigReIdt e Formsigprpdf - os tres ultimos ja
*-- cercam a leitura com PEMSTATUS e vinham caindo no fallback silencioso.
*-- Default: o diretorio da aplicacao, que eh de onde o legado resolvia os
*-- caminhos relativos (".\bkp"). Pode ser trocado em runtime, como o proprio
*-- legado faz em SigReIdt (o Unload restaura o valor anterior).
ADDPROPERTY(go_4c_Sistema, "DirFiscais", ADDBS(gc_4c_CaminhoBase))

*------------------------------------------------------------------------------
* Aliases para compatibilidade com FRX legados
* NOTA: FRX antigos esperam estas variaveis com nomes especificos
*------------------------------------------------------------------------------
PUBLIC gcUsuarioLogado, gcLogoRel, gcCabRel, gcRodRel, goSistema, _EMPR
gcUsuarioLogado = gc_4c_UsuarioLogado
gcLogoRel = gc_4c_LogoRelatorio
gcCabRel = gc_4c_CabecalhoRelatorio
gcRodRel = gc_4c_RodapeRelatorio
goSistema = go_4c_Sistema
_EMPR = go_4c_Sistema.cCodEmpresa

*------------------------------------------------------------------------------
* Aliases essenciais do Framework legado Fortyus (Erro121)
* Legacy sig.PRG:3 declara `Public Usuar, Comando, gcLogoRel, gcCabRel, _Empr`
* VCXs (framework.vcx/classresp.vcx/classobj.vcx) referenciam essas globais
* diretamente (dump binario mostra Usuar 2x + goSistema 49x + _EMPR 10x).
* Sem essas globais, controles como Get_grupoven falham ao instanciar
* (Init de fwget chama funcoes em sigacess.PRG que usam `Usuar` como fallback).
*------------------------------------------------------------------------------
PUBLIC Usuar, Comando, gcTipoUsuario
Usuar = gc_4c_UsuarioLogado                && Usuario logado (fallback nas funcoes fAcesso*)
Comando = ""                                && Comando corrente (legado)
gcTipoUsuario = ""                          && Tipo de usuario (sigacess.PRG declara mas VCXs podem ler antes)

*------------------------------------------------------------------------------
* Configuracoes de Interface
*------------------------------------------------------------------------------

* Cor de fundo padrao dos formularios
#DEFINE COR_FUNDO_FORM RGB(240, 240, 240)

* Cor de fundo dos campos
#DEFINE COR_FUNDO_CAMPO RGB(255, 255, 255)

* Cor de fundo dos campos desabilitados
#DEFINE COR_FUNDO_DESABILITADO RGB(240, 240, 240)

* Tamanho de fonte padrao
#DEFINE FONTE_TAMANHO 9

* Nome da fonte padrao
#DEFINE FONTE_NOME "Arial"

*------------------------------------------------------------------------------
* Configuracoes de Formato
*------------------------------------------------------------------------------

* Formato de data
SET DATE TO DMY
SET CENTURY ON
SET MARK TO "/"

* Separador decimal
SET POINT TO ","

* Formato de moeda
SET CURRENCY TO "R$ "
SET CURRENCY LEFT

* Codepage
SET COLLATE TO "GENERAL"

*------------------------------------------------------------------------------
* Configuracoes de Comportamento
*------------------------------------------------------------------------------

* Desabilita sons de erro
SET BELL OFF

* Confirmacao de exclusao
SET DELETED ON
SET EXACT ON

* Otimizacao
SET OPTIMIZE ON

* Escape desabilitado (evita que usuario interrompa processamento)
SET ESCAPE OFF

* Mensagens do sistema
SET TALK OFF
SET NOTIFY OFF
SET CONSOLE OFF

* Status bar
SET STATUS BAR ON

* REPORTBEHAVIOR 90: Modo de compatibilidade obrigatorio para FRXs migrados
* do VFP 6/7/8 (padrao legado FoxPro). Sem isto, REPORT FORM em FRXs antigos
* pode renderizar vazio ou distorcido. Todos os FRXs em app/reports/ vem do
* framework Fortyus legado — mantem-se em modo 90 permanente.
SET REPORTBEHAVIOR 90

*------------------------------------------------------------------------------
* Funcoes de Configuracao
*------------------------------------------------------------------------------

*------------------------------------------------------------------------------
* CarregarConfiguracoes - Carrega configuracoes personalizadas
* Pode ser usado para ler configuracoes de arquivo INI ou registro
*------------------------------------------------------------------------------
PROCEDURE CarregarConfiguracoes()
    * Aqui pode-se implementar leitura de arquivo de configuracao
    * Por exemplo: ler um arquivo .INI com configuracoes do usuario

    * Exemplo:
    * LOCAL lcArquivoIni
    * lcArquivoIni = ADDBS(gcCaminhoBase) + "config.ini"
    * IF FILE(lcArquivoIni)
    *     * Ler configuracoes do arquivo
    * ENDIF
ENDPROC

*------------------------------------------------------------------------------
* ConfigurarAmbiente - Configura ambiente Visual FoxPro
* IMPORTANTE: Carrega arquivos DINAMICAMENTE - s?? carrega se existir
*------------------------------------------------------------------------------
PROCEDURE ConfigurarAmbiente(par_lCargaCompleta)
    LOCAL loc_cPath

    * Configura path para localizar arquivos.
    *
    * ATENCAO - `SET PATH TO (a), (b), (c)` NAO funciona: o VFP9 honra APENAS a
    * PRIMEIRA expressao entre parenteses e descarta as demais em SILENCIO.
    * Medido em 2026-09-17:
    *     SET PATH TO (pA), (pB), (pC)      -> SET("PATH") = "...\START"
    *     SET PATH TO (pA + "," + pB + ...) -> SET("PATH") = "...\START,...\CLASSES\,...\UTILS\"
    * Com a forma errada o PATH ficava so com \start\ e utils\classes\forms\icones
    * NUNCA estiveram nele - o que quebrava a resolucao de UDF por nome de .prg:
    * os VCX legado Fortyus chamam IsEmpty() no p-code, o VFP procurava
    * isempty.prg pelo PATH e estourava "File 'isempty.prg' does not exist"
    * ao digitar em qualquer campo com When (Erro162_Aba1).
    * A lista TEM de ser montada numa string unica e passada entre parenteses.
    *
    * gcCaminhoReports entra no PATH porque os BOs de relatorio transcrevem o
    * legado com `REPORT FORM <nome>` SEM caminho (26 sites em sigreinrBO,
    * SigReIr1BO, SigReIivBO e SIGRECNDBO) - essa forma eh obrigatoria quando ha
    * clausula FOR. Sem reports no PATH o VFP nao acha o FRX e estoura
    * "File does not exist." ao clicar Visualizar (Erro380). Medido em
    * 2026-11-18: FILE("SigReBlr.frx") = .F. sem reports no PATH, .T. com.
    loc_cPath = gcCaminhoBase    + "," + ;
                gcCaminhoClasses + "," + ;
                gcCaminhoUtils   + "," + ;
                gcCaminhoForms   + "," + ;
                gcCaminhoIcones + "," + ;
                gcCaminhoReports
    SET PATH TO (loc_cPath)

    * =========================================================================
    * CLASSES BASE (ordem importa - carregar primeiro)
    * =========================================================================
    CarregarSeExistir(gcCaminhoClasses + "dataaccess.prg")
    CarregarSeExistir(gcCaminhoClasses + "businessbase.prg")
    CarregarSeExistir(gcCaminhoClasses + "formbase.prg")
    CarregarSeExistir(gcCaminhoClasses + "gridbase.prg")
    CarregarSeExistir(gcCaminhoClasses + "relatoriobase.prg")
    CarregarSeExistir(gcCaminhoClasses + "GeradorRelatorio.prg")
    CarregarSeExistir(gcCaminhoClasses + "FormBuscaAuxiliar.prg")
    CarregarSeExistir(gcCaminhoClasses + "FormBuscaSimples.prg")
    CarregarSeExistir(gcCaminhoClasses + "FormErro.prg")
    *-- FormOpcaoBusca: modo de casamento da busca por texto no PROCURAR
    *-- (substitui o SigOpCtd do legado, que nao veio no acervo - Erro167).
    *-- O ADIR abaixo so varre classes\*BO.prg e classes\Relatorio*.prg, entao
    *-- classe de form que more em classes\ precisa entrar aqui, na mao.
    CarregarSeExistir(gcCaminhoClasses + "FormOpcaoBusca.prg")
    CarregarSeExistir(gcCaminhoClasses + "TextBoxGridLookup.prg")
    *-- fSqlConector: usar classe legada Fortyus (sigclcnx.PRG) — contem
    *-- cOpenConn + fSqlConector + pClsCursor. Nosso stub (fSqlConector.prg)
    *-- era incompleto (faltava AddCursor, Requery, pfSqlTabela), causando
    *-- Erro124 no wrapper clsconta.mIniConta. Backup em .stub-erro124.
    CarregarSeExistir(gcCaminhoClasses + "sigclcnx.PRG")
    CarregarSeExistir(gcCaminhoClasses + "fwprogressbar.prg")

    * =========================================================================
    * FUNCOES UTILITARIAS
    * =========================================================================
    CarregarSeExistir(gcCaminhoUtils + "functions.prg")
    CarregarSeExistir(gcCaminhoUtils + "messages.prg")
    CarregarSeExistir(gcCaminhoUtils + "validators.prg")
    *-- Stubs para funcoes utilitarias do legado Fortyus (SIGFUNCS.PRG)
    *-- Referenciadas pelos VCXs wrapper (fCarregaGrade em clsconta.mMontaGrade, etc.)
    CarregarSeExistir(gcCaminhoUtils + "fortyus_stubs.prg")

    * =========================================================================
    * FRAMEWORK LEGADO Fortyus - Funcoes de acesso (sigacess.PRG)
    * Requerido pelos VCXs legado (framework.vcx / classresp.vcx / classobj.vcx)
    * quando forms wrapper (FormCliente/clsconta) instanciam controles como
    * GET_GRUPOVEN que chamam fAcessoCampos/fAcessoContas/etc.
    * Sem esse carregamento: "Error instantiating the object GET_GRUPOVEN"
    * (fixed em Erro120, 2026-08-19).
    * =========================================================================
    CarregarSeExistir(gc_4c_CaminhoFramework + "sigacess.PRG")

    * =========================================================================
    * BOs, RELATORIOS E FORMS - carga SOB DEMANDA
    *
    * Fazer SET PROCEDURE ADDITIVE de TODOS os BOs e Forms custa QUADRATICO:
    * o i-esimo arquivo custa proporcional a i. Medido em 2026-10-28 com 947
    * arquivos: 168 s ate o menu. Agrupar varios arquivos num comando so nao
    * ajuda (o custo eh por arquivo na lista, nao por comando).
    *
    * Agora cada classe entra quando eh criada: quem faz CREATEOBJECT("FormX")
    * chama antes GarantirClasse("FormX") (utils\garantirclasse.prg), que le
    * start\indice_classes.txt e carrega o arquivo mais o fecho das
    * dependencias dele (BO, forms filhos, classe-mae). O indice eh regerado
    * aqui sempre que algum .prg for mais novo que ele.
    *
    * ConfigurarAmbiente(.T.) ou indice indisponivel -> carga completa antiga.
    * =========================================================================
    PUBLIC gl_4c_CargaSobDemanda
    gl_4c_CargaSobDemanda = .F.
    IF !par_lCargaCompleta
        gl_4c_CargaSobDemanda = IndiceClassesAtualizado()
    ENDIF
    IF !gl_4c_CargaSobDemanda
        CarregarTodosBOsEForms()
    ENDIF

    * =========================================================================
    * MENU
    * =========================================================================
    CarregarSeExistir(ADDBS(gcCaminhoBase) + "..\menu\menu.prg")
ENDPROC

*------------------------------------------------------------------------------
* IndiceClassesAtualizado - .T. se start\indice_classes.txt existe e nenhum
* .prg das pastas indexadas eh mais novo que ele. Desatualizado, regera com
* automation\GerarIndiceClasses.ps1 (~5 s) e confere de novo.
*------------------------------------------------------------------------------
FUNCTION IndiceClassesAtualizado()
    LOCAL loc_cIndice, loc_cGerador, loc_tIndice, loc_lOk, loc_oShell, loc_oErro

    loc_lOk = .F.
    loc_cIndice  = ADDBS(gcCaminhoBase) + "indice_classes.txt"
    loc_cGerador = FULLPATH(ADDBS(gcCaminhoBase) + "..\..\..\automation\GerarIndiceClasses.ps1")

    IF FILE(loc_cIndice)
        loc_tIndice = FDATE(loc_cIndice, 1)
        loc_lOk = (ObterPrgMaisRecente() <= loc_tIndice)
    ENDIF

    IF !loc_lOk AND FILE(loc_cGerador)
        WAIT WINDOW "Atualizando " + CHR(237) + "ndice de classes..." NOWAIT
        TRY
            loc_oShell = CREATEOBJECT("WScript.Shell")
            loc_oShell.Run('powershell.exe -NoProfile -ExecutionPolicy Bypass -File "' + ;
                           loc_cGerador + '"', 0, .T.)
        CATCH TO loc_oErro
            STRTOFILE("[" + TTOC(DATETIME()) + "] IndiceClassesAtualizado: " + loc_oErro.Message + ;
                      CHR(13) + CHR(10), ADDBS(gcCaminhoBase) + "carga_sobdemanda.log", 1)
        ENDTRY
        WAIT CLEAR
        IF FILE(loc_cIndice)
            loc_lOk = (ObterPrgMaisRecente() <= FDATE(loc_cIndice, 1))
        ENDIF
    ENDIF

    IF !loc_lOk
        STRTOFILE("[" + TTOC(DATETIME()) + "] indice de classes indisponivel - carga completa" + ;
                  CHR(13) + CHR(10), ADDBS(gcCaminhoBase) + "carga_sobdemanda.log", 1)
    ENDIF
    RETURN loc_lOk
ENDFUNC

*------------------------------------------------------------------------------
* ObterPrgMaisRecente - data/hora do .prg mais novo nas pastas que o
* GerarIndiceClasses.ps1 varre (classes, utils, forms\*)
*------------------------------------------------------------------------------
FUNCTION ObterPrgMaisRecente()
    LOCAL loc_tMaior, loc_nArquivos, loc_i, loc_nP, loc_tArq
    LOCAL ARRAY loc_aPastas[5], loc_aArquivos[1]

    loc_aPastas[1] = gcCaminhoClasses
    loc_aPastas[2] = gcCaminhoUtils
    loc_aPastas[3] = gcCaminhoForms + "cadastros\"
    loc_aPastas[4] = gcCaminhoForms + "relatorios\"
    loc_aPastas[5] = gcCaminhoForms + "operacionais\"

    loc_tMaior = {^1900-01-01 00:00:00}
    FOR loc_nP = 1 TO 5
        loc_nArquivos = ADIR(loc_aArquivos, loc_aPastas[loc_nP] + "*.prg")
        FOR loc_i = 1 TO loc_nArquivos
            loc_tArq = DTOT(loc_aArquivos[loc_i, 3]) + ;
                       VAL(LEFT(loc_aArquivos[loc_i, 4], 2)) * 3600 + ;
                       VAL(SUBSTR(loc_aArquivos[loc_i, 4], 4, 2)) * 60 + ;
                       VAL(RIGHT(loc_aArquivos[loc_i, 4], 2))
            IF loc_tArq > loc_tMaior
                loc_tMaior = loc_tArq
            ENDIF
        ENDFOR
    ENDFOR
    RETURN loc_tMaior
ENDFUNC

*------------------------------------------------------------------------------
* CarregarTodosBOsEForms - carga COMPLETA antiga (fallback). Lenta: ~170 s.
*------------------------------------------------------------------------------
PROCEDURE CarregarTodosBOsEForms()
    LOCAL loc_nArquivos, loc_i
    LOCAL ARRAY loc_aArquivos[1]

    * =========================================================================
    * BUSINESS OBJECTS - Carrega todos os *BO.prg dinamicamente
    * =========================================================================
    loc_nArquivos = ADIR(loc_aArquivos, gcCaminhoClasses + "*BO.prg")
    IF loc_nArquivos > 0
        FOR loc_i = 1 TO loc_nArquivos
            SET PROCEDURE TO (gcCaminhoClasses + loc_aArquivos[loc_i, 1]) ADDITIVE
        ENDFOR
    ENDIF

    * =========================================================================
    * CLASSES DE RELATORIOS - Carrega Relatorio*.prg dinamicamente
    * =========================================================================
    loc_nArquivos = ADIR(loc_aArquivos, gcCaminhoClasses + "Relatorio*.prg")
    IF loc_nArquivos > 0
        FOR loc_i = 1 TO loc_nArquivos
            SET PROCEDURE TO (gcCaminhoClasses + loc_aArquivos[loc_i, 1]) ADDITIVE
        ENDFOR
    ENDIF

    * =========================================================================
    * FORMULARIOS DE CADASTROS - Carrega todos os Form*.prg dinamicamente
    * =========================================================================
    loc_nArquivos = ADIR(loc_aArquivos, gcCaminhoForms + "cadastros\Form*.prg")
    IF loc_nArquivos > 0
        FOR loc_i = 1 TO loc_nArquivos
            SET PROCEDURE TO (gcCaminhoForms + "cadastros\" + loc_aArquivos[loc_i, 1]) ADDITIVE
        ENDFOR
    ENDIF

    * =========================================================================
    * FORMULARIOS DE RELATORIOS - Carrega todos os Form*.prg dinamicamente
    * =========================================================================
    loc_nArquivos = ADIR(loc_aArquivos, gcCaminhoForms + "relatorios\Form*.prg")
    IF loc_nArquivos > 0
        FOR loc_i = 1 TO loc_nArquivos
            SET PROCEDURE TO (gcCaminhoForms + "relatorios\" + loc_aArquivos[loc_i, 1]) ADDITIVE
        ENDFOR
    ENDIF

    * =========================================================================
    * FORMULARIOS OPERACIONAIS - Carrega todos os Form*.prg dinamicamente
    * =========================================================================
    loc_nArquivos = ADIR(loc_aArquivos, gcCaminhoForms + "operacionais\Form*.prg")
    IF loc_nArquivos > 0
        FOR loc_i = 1 TO loc_nArquivos
            SET PROCEDURE TO (gcCaminhoForms + "operacionais\" + loc_aArquivos[loc_i, 1]) ADDITIVE
        ENDFOR
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* CarregarSeExistir - Carrega arquivo .prg apenas se existir
* Evita erro "File does not exist"
*------------------------------------------------------------------------------
PROCEDURE CarregarSeExistir(par_cArquivo)
    IF FILE(par_cArquivo)
        SET PROCEDURE TO (par_cArquivo) ADDITIVE
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* ObterStringConexao - Retorna string de conexao SQL Server
* Retorno: string de conexao
*------------------------------------------------------------------------------
FUNCTION ObterStringConexao()
    LOCAL lcStringConexao

    *-- Garantir sem dialog ODBC e timeout mesmo se FXP desatualizado
    SQLSETPROP(0, "ConnectTimeOut", 30)
    SQLSETPROP(0, "DispLogin", 3)
    SQLSETPROP(0, "DispWarnings", .F.)

    lcStringConexao = "DRIVER={SQL Server};" + ;
                      "SERVER=" + DB_SERVER + ";" + ;
                      "DATABASE=" + DB_NOME + ";" + ;
                      "UID=" + DB_USUARIO + ";" + ;
                      "PWD=" + DB_SENHA + ";" + ;
                      "Trusted_Connection=No;" + ;
                      "Login Timeout=30;" + ;
                      "Connection Timeout=30;"

    RETURN lcStringConexao
ENDFUNC

*------------------------------------------------------------------------------
* ObterVersaoCompleta - Retorna versao completa da aplicacao
*------------------------------------------------------------------------------
FUNCTION ObterVersaoCompleta()
    RETURN APP_NOME + " - Vers" + CHR(227) + "o " + APP_VERSAO
ENDFUNC
