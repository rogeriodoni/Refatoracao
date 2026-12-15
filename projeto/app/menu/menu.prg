*==============================================================================
* MENU.PRG
* Menu principal da aplicacao (versao programatica)
*
* NOTA: Este e um exemplo de menu criado programaticamente.
* Recomenda-se usar o Menu Designer do Visual FoxPro para criar um arquivo .MPR
*==============================================================================

*------------------------------------------------------------------------------
* CriarMenuPrincipal - Cria menu principal da aplicacao
*------------------------------------------------------------------------------
PROCEDURE CriarMenuPrincipal()
    * Define popup principal
    DEFINE PAD padArquivo OF _MSYSMENU PROMPT "\<Arquivo" COLOR SCHEME 3 ;
           KEY ALT+A, ""

    DEFINE PAD padCadastros OF _MSYSMENU PROMPT "\<Cadastros" COLOR SCHEME 3 ;
           KEY ALT+C, ""

    DEFINE PAD padMovimentos OF _MSYSMENU PROMPT "\<Movimentos" COLOR SCHEME 3 ;
           KEY ALT+M, ""

    DEFINE PAD padRelatorios OF _MSYSMENU PROMPT "\<Relat" + CHR(243) + "rios" COLOR SCHEME 3 ;
           KEY ALT+R, ""

    DEFINE PAD padFerramentas OF _MSYSMENU PROMPT "\<Ferramentas" COLOR SCHEME 3 ;
           KEY ALT+F, ""

    DEFINE PAD padAjuda OF _MSYSMENU PROMPT "A\<juda" COLOR SCHEME 3 ;
           KEY ALT+J, ""

    * Menu Arquivo
    ON PAD padArquivo OF _MSYSMENU ACTIVATE POPUP popArquivo

    DEFINE POPUP popArquivo MARGIN RELATIVE SHADOW COLOR SCHEME 4
    DEFINE BAR 1 OF popArquivo PROMPT "\<Sair" ;
           KEY CTRL+Q, "Ctrl+Q"
    ON SELECTION BAR 1 OF popArquivo DO SairSistema

    * Menu Cadastros
    ON PAD padCadastros OF _MSYSMENU ACTIVATE POPUP popCadastros

    DEFINE POPUP popCadastros MARGIN RELATIVE SHADOW COLOR SCHEME 4
    DEFINE BAR 1 OF popCadastros PROMPT "Cargos" ;
           MESSAGE "Cadastro de Cargos"
    DEFINE BAR 2 OF popCadastros PROMPT "Cores" ;
           MESSAGE "Cadastro de Cores"
    DEFINE BAR 3 OF popCadastros PROMPT "Departamentos" ;
           MESSAGE "Cadastro de Departamentos"
    DEFINE BAR 4 OF popCadastros PROMPT "\-"
    DEFINE BAR 5 OF popCadastros PROMPT "Clientes" ;
           MESSAGE "Cadastro de Clientes"
    DEFINE BAR 6 OF popCadastros PROMPT "Formas de Pagamento" ;
           MESSAGE "Cadastro de Formas de Pagamento"
    DEFINE BAR 7 OF popCadastros PROMPT "Produtos" ;
           MESSAGE "Cadastro de Produtos"
    DEFINE BAR 8 OF popCadastros PROMPT "Tamanhos" ;
           MESSAGE "Cadastro de Tamanhos"
    DEFINE BAR 9 OF popCadastros PROMPT "Servi" + CHR(231) + "os" ;
           MESSAGE "Cadastro de Servi" + CHR(231) + "os"
    DEFINE BAR 10 OF popCadastros PROMPT "\-"
    DEFINE BAR 11 OF popCadastros PROMPT "Contas a Pagar/Receber" ;
           MESSAGE "Gest" + CHR(227) + "o de Contas a Pagar e Receber"
    DEFINE BAR 12 OF popCadastros PROMPT "\-"
    DEFINE BAR 13 OF popCadastros PROMPT "Usu" + CHR(225) + "rios" ;
           MESSAGE "Cadastro de Usu" + CHR(225) + "rios"
    DEFINE BAR 14 OF popCadastros PROMPT "Acesso de Grupos" ;
           MESSAGE "Cadastro de Acesso de Grupos"
    DEFINE BAR 15 OF popCadastros PROMPT "\-"
    DEFINE BAR 16 OF popCadastros PROMPT "CFOP" ;
           MESSAGE "Cadastro de CFOP - C" + CHR(243) + "digo Fiscal de Opera" + CHR(231) + CHR(245) + "es e Presta" + CHR(231) + CHR(245) + "es"
    DEFINE BAR 17 OF popCadastros PROMPT "\-"
    DEFINE BAR 18 OF popCadastros PROMPT "Grupos de C/C" ;
           MESSAGE "Cadastro de Grupos de Conta Corrente"
    DEFINE BAR 19 OF popCadastros PROMPT "\-"
    DEFINE BAR 20 OF popCadastros PROMPT "Estados (UFs)" ;
           MESSAGE "Cadastro de Estados / Unidades Federativas"
    DEFINE BAR 21 OF popCadastros PROMPT "Acesso a C/C" ;
           MESSAGE "Cadastro de Acesso a Conta Corrente"
    DEFINE BAR 22 OF popCadastros PROMPT "\-"
    DEFINE BAR 23 OF popCadastros PROMPT "Instru" + CHR(231) + CHR(245) + "es de Impress" + CHR(227) + "o" ;
           MESSAGE "Cadastro de Instru" + CHR(231) + CHR(245) + "es de Impress" + CHR(227) + "o"
    DEFINE BAR 24 OF popCadastros PROMPT "Lan" + CHR(231) + "amentos C/C" ;
           MESSAGE "Cadastro de Lan" + CHR(231) + "amentos de Conta Corrente"
    DEFINE BAR 25 OF popCadastros PROMPT "Acesso de Empresas" ;
           MESSAGE "Controle de Acesso por Empresa"
    DEFINE BAR 26 OF popCadastros PROMPT "Acessos de JOB" ;
           MESSAGE "Cadastro de Acessos de JOB"
    DEFINE BAR 27 OF popCadastros PROMPT "Al" + CHR(237) + "neas" ;
           MESSAGE "Cadastro de Al" + CHR(237) + "neas"
    DEFINE BAR 28 OF popCadastros PROMPT "Tipos de " + CHR(193) + "rvore" ;
           MESSAGE "Cadastro de Tipos de " + CHR(193) + "rvore"
    DEFINE BAR 29 OF popCadastros PROMPT "Invent" + CHR(225) + "rio/Balan" + CHR(231) + "o" ;
           MESSAGE "Invent" + CHR(225) + "rio e Balan" + CHR(231) + "o de Estoque"
    DEFINE BAR 30 OF popCadastros PROMPT "Bandeiras de Cart" + CHR(227) + "o de Cr" + CHR(233) + "dito" ;
           MESSAGE "Cadastro de Bandeiras de Cart" + CHR(227) + "o de Cr" + CHR(233) + "dito"
    DEFINE BAR 31 OF popCadastros PROMPT "Balan" + CHR(231) + "o de Cheques" ;
           MESSAGE "Balan" + CHR(231) + "o de Cheques"
    DEFINE BAR 32 OF popCadastros PROMPT "Bloqueios por Per" + CHR(237) + "odo" ;
           MESSAGE "Cadastro de Bloqueios por Per" + CHR(237) + "odo"
    DEFINE BAR 33 OF popCadastros PROMPT "\-"
    DEFINE BAR 34 OF popCadastros PROMPT "Cadastros Gerais" ;
           MESSAGE "Cadastro de Registros Gerais (SigCdCad - parametrizado)"
    DEFINE BAR 35 OF popCadastros PROMPT "\-"
    DEFINE BAR 36 OF popCadastros PROMPT "Cancelamento de OP da Fundi" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cancelamento de Ordens de Produ" + CHR(231) + CHR(227) + "o da Fundi" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 37 OF popCadastros PROMPT "Categorias de Produto" ;
           MESSAGE "Cadastro de Categorias de Produto"
    DEFINE BAR 38 OF popCadastros PROMPT "\-"
    DEFINE BAR 39 OF popCadastros PROMPT "C" + CHR(225) + "lculo de Juros" ;
           MESSAGE "Cadastro de C" + CHR(225) + "lculo de Juros"
    DEFINE BAR 40 OF popCadastros PROMPT "Classifica" + CHR(231) + CHR(227) + "o de Contas" ;
           MESSAGE "Cadastro de Classifica" + CHR(231) + CHR(227) + "o de Contas"
    DEFINE BAR 41 OF popCadastros PROMPT "Acesso a Consulta Gen" + CHR(233) + "rica" ;
           MESSAGE "Cadastro de Acesso a Consulta Gen" + CHR(233) + "rica de Situa" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 42 OF popCadastros PROMPT "Prioridade de Estoque/Globaliza" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de Prioridade de Estoque p/Globaliza" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 43 OF popCadastros PROMPT "\-"
    DEFINE BAR 44 OF popCadastros PROMPT "CEP" ;
           MESSAGE "Cadastro de CEP"
    DEFINE BAR 45 OF popCadastros PROMPT "Classifica" + CHR(231) + CHR(227) + "o de Estoque" ;
           MESSAGE "Cadastro de Classifica" + CHR(231) + CHR(227) + "o de Estoque"
    DEFINE BAR 46 OF popCadastros PROMPT "Configura" + CHR(231) + CHR(227) + "o de Boletos Banc" + CHR(225) + "rios" ;
           MESSAGE "Configura" + CHR(231) + CHR(227) + "o de Boletos Banc" + CHR(225) + "rios"
    DEFINE BAR 47 OF popCadastros PROMPT "ICMS - Cupom Fiscal" ;
           MESSAGE "Cadastro de ICMS para Cupom Fiscal"
    DEFINE BAR 48 OF popCadastros PROMPT "\-"
    DEFINE BAR 49 OF popCadastros PROMPT "Carteira de Cheques" ;
           MESSAGE "Cadastro de Carteira de Cheques"
    DEFINE BAR 50 OF popCadastros PROMPT "Config. Cheque Matricial" ;
           MESSAGE "Configura" + CHR(231) + CHR(227) + "o do Cheque Matricial"
    DEFINE BAR 51 OF popCadastros PROMPT "Classifica" + CHR(231) + CHR(227) + "o de Produto" ;
           MESSAGE "Cadastro de Classifica" + CHR(231) + CHR(227) + "o de Produto"
    DEFINE BAR 52 OF popCadastros PROMPT "Comparativos Entre Locais" ;
           MESSAGE "Cadastro de Comparativos Entre Locais de Estoque"
    DEFINE BAR 53 OF popCadastros PROMPT "Classifica" + CHR(231) + CHR(227) + "o Fiscal" ;
           MESSAGE "Cadastro de Classifica" + CHR(231) + CHR(227) + "o Fiscal"

    DEFINE BAR 54 OF popCadastros PROMPT "Compra Para" ;
           MESSAGE "Cadastro de Compra Para"
    DEFINE BAR 55 OF popCadastros PROMPT "Contagem por Localiza" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Contagem de Produtos por Localiza" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 56 OF popCadastros PROMPT "Conquilhas" ;
           MESSAGE "Cadastro de Conquilhas"
    DEFINE BAR 57 OF popCadastros PROMPT "Ocorr" + CHR(234) + "ncias de T" + CHR(237) + "tulos" ;
           MESSAGE "Cadastro de Ocorr" + CHR(234) + "ncias de T" + CHR(237) + "tulos"
    DEFINE BAR 58 OF popCadastros PROMPT "Grupos de Venda" ;
           MESSAGE "Cadastro de Grupos de Venda"
    DEFINE BAR 59 OF popCadastros PROMPT "Comiss" + CHR(245) + "es" ;
           MESSAGE "Cadastro de Comiss" + CHR(245) + "es"
    DEFINE BAR 60 OF popCadastros PROMPT "Caracter" + CHR(237) + "sticas de Contas" ;
           MESSAGE "Cadastro de Caracter" + CHR(237) + "sticas de Contas"
    DEFINE BAR 61 OF popCadastros PROMPT "Contagem de Refer" + CHR(234) + "ncia" ;
           MESSAGE "Cadastro de Contagem de Refer" + CHR(234) + "ncia"
    DEFINE BAR 62 OF popCadastros PROMPT "\-"
    DEFINE BAR 63 OF popCadastros PROMPT "Caracter" + CHR(237) + "sticas de Produtos" ;
           MESSAGE "Cadastro de Caracter" + CHR(237) + "sticas de Produtos"
    DEFINE BAR 64 OF popCadastros PROMPT "Caracter" + CHR(237) + "sticas de Contas (CRP)" ;
           MESSAGE "Cadastro de Caracter" + CHR(237) + "sticas de Contas (SigCrRaP)"
    DEFINE BAR 65 OF popCadastros PROMPT "Caracter" + CHR(237) + "sticas de Movimenta" + CHR(231) + CHR(245) + "es" ;
           MESSAGE "Cadastro de Caracter" + CHR(237) + "sticas de Movimenta" + CHR(231) + CHR(245) + "es"
    DEFINE BAR 66 OF popCadastros PROMPT "\-"
    DEFINE BAR 67 OF popCadastros PROMPT "Retrabalhos" ;
           MESSAGE "Cadastro de Retrabalhos"
    DEFINE BAR 68 OF popCadastros PROMPT "Categoria do Site" ;
           MESSAGE "Cadastro de Categoria do Site"
    DEFINE BAR 69 OF popCadastros PROMPT "\-"
    DEFINE BAR 70 OF popCadastros PROMPT "Constantes" ;
           MESSAGE "Cadastro de Constantes"
    DEFINE BAR 71 OF popCadastros PROMPT "Cadastro de Contas" ;
           MESSAGE "Cadastro de Contas (SigCdCli)"
    DEFINE BAR 72 OF popCadastros PROMPT "Categorias" ;
           MESSAGE "Cadastro de Categorias (SigCdCtg)"
    DEFINE BAR 73 OF popCadastros PROMPT "Comiss" + CHR(245) + "es por Cargo" ;
           MESSAGE "Cadastro de Comiss" + CHR(245) + "es de Vendedores por Cargos"
    DEFINE BAR 74 OF popCadastros PROMPT "Comiss" + CHR(245) + "es Individuais" ;
           MESSAGE "Cadastro de Comiss" + CHR(245) + "es de Vendedores Individuais"
    DEFINE BAR 75 OF popCadastros PROMPT "Cotas de Desconto por Per" + CHR(237) + "odo" ;
           MESSAGE "Cadastro de Cotas de Desconto por Per" + CHR(237) + "odo"
    DEFINE BAR 76 OF popCadastros PROMPT "Dicion" + CHR(225) + "rio de Idiomas" ;
           MESSAGE "Cadastro de Dicion" + CHR(225) + "rio de Idiomas (SigCdDic)"
    DEFINE BAR 77 OF popCadastros PROMPT "Departamentos do Site" ;
           MESSAGE "Cadastro de Departamentos do Site"
    DEFINE BAR 78 OF popCadastros PROMPT "Fichas T" + CHR(233) + "cnicas" ;
           MESSAGE "Cadastro de Fichas T" + CHR(233) + "cnicas (SigCdDrs)"
    DEFINE BAR 79 OF popCadastros PROMPT "Disponibilidades" ;
           MESSAGE "Cadastro de Disponibilidades (SigCdDis)"
    DEFINE BAR 80 OF popCadastros PROMPT "S" + CHR(233) + "ries de Duplicatas" ;
           MESSAGE "Configura" + CHR(231) + CHR(227) + "o de S" + CHR(233) + "ries de Duplicatas (SigCnFDU)"
    DEFINE BAR 81 OF popCadastros PROMPT "Email" ;
           MESSAGE "Cadastro de Email (SigCdEma)"
    DEFINE BAR 82 OF popCadastros PROMPT "Embalagens" ;
           MESSAGE "Cadastro de Embalagens (SigCdEmb)"

    DEFINE BAR 83 OF popCadastros PROMPT "Estoque Alvo" ;
           MESSAGE "Estoque M" + CHR(237) + "nimo por Produto/Empresa (SigCdMin)"
    DEFINE BAR 84 OF popCadastros PROMPT "Empresas" ;
           MESSAGE "Cadastro de Empresas (SigCdEmp)"
    DEFINE BAR 85 OF popCadastros PROMPT "Endere" + CHR(231) + "os" ;
           MESSAGE "Cadastro de Endere" + CHR(231) + "os (SIGCDENR)"
    DEFINE BAR 86 OF popCadastros PROMPT "Finaliza" + CHR(231) + CHR(227) + "o Antecipada" ;
           MESSAGE "Finaliza" + CHR(231) + CHR(227) + "o Antecipada de Encerramento Direto"
    DEFINE BAR 87 OF popCadastros PROMPT "Esp" + CHR(233) + "cies" ;
           MESSAGE "Cadastro de Esp" + CHR(233) + "cies (SigCdEsp)"
    DEFINE BAR 88 OF popCadastros PROMPT "Eventos" ;
           MESSAGE "Cadastro de Eventos (SIGCDEVE)"
    DEFINE BAR 89 OF popCadastros PROMPT "Eventos (EVT)" ;
           MESSAGE "Cadastro de Eventos (SIGCDEVT)"
    DEFINE BAR 90 OF popCadastros PROMPT "Envio para Recupera" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de Envio para Recupera" + CHR(231) + CHR(227) + "o (SIGCDFAP)"
    DEFINE BAR 91 OF popCadastros PROMPT "Fabrica" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de Fabrica" + CHR(231) + CHR(227) + "o (SIGCDFBI)"
    DEFINE BAR 92 OF popCadastros PROMPT "Ficha T" + CHR(233) + "cnica" ;
           MESSAGE "Cadastro de Ficha T" + CHR(233) + "cnica (SIGCDFCT)"
    DEFINE BAR 93 OF popCadastros PROMPT "Fechamento de Balan" + CHR(231) + "o" ;
           MESSAGE "Fechamento de Balan" + CHR(231) + "o de Estoque (SIGCDFEA)"

    DEFINE BAR 94 OF popCadastros PROMPT "Finalizadoras n" + CHR(227) + "o Fiscal" ;
           MESSAGE "Cadastro de Finalizadoras n" + CHR(227) + "o Fiscal (SIGCDFNF)"

    DEFINE BAR 95 OF popCadastros PROMPT "Tabela de Finaliza" + CHR(231) + CHR(245) + "es" ;
           MESSAGE "Cadastro de Tabela de Finaliza" + CHR(231) + CHR(245) + "es (SIGCDFNL)"
    DEFINE BAR 96 OF popCadastros PROMPT "Grupos de Pagamento" ;
           MESSAGE "Cadastro Financeiro de Pagamentos (SigCdPag)"
    DEFINE BAR 97 OF popCadastros PROMPT "Condi" + CHR(231) + CHR(245) + "es de Pagamento por Opera" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Condi" + CHR(231) + CHR(245) + "es de Pagamento por Opera" + CHR(231) + CHR(227) + "o (SigOpFpo)"
    DEFINE BAR 98 OF popCadastros PROMPT "Modelos de Produtos" ;
           MESSAGE "Cadastro de Modelos de Produtos (SigCdFip)"
    DEFINE BAR 99 OF popCadastros PROMPT "Fretes x Cidades" ;
           MESSAGE "Cadastro de Fretes por Cidade (SigCdFrt)"
    DEFINE BAR 100 OF popCadastros PROMPT "Finalizadoras (Tef)" ;
           MESSAGE "Cadastro de Finalizadoras (Tef) (SIGCDFTF)"
    DEFINE BAR 101 OF popCadastros PROMPT "Feitios" ;
           MESSAGE "Cadastro de Feitios (SIGCDFTI)"
    DEFINE BAR 102 OF popCadastros PROMPT "Fundi" + CHR(231) + CHR(245) + "es" ;
           MESSAGE "Cadastro de Fundi" + CHR(231) + CHR(245) + "es (SIGCDFUN)"
    DEFINE BAR 103 OF popCadastros PROMPT "Grupo Empresarial" ;
           MESSAGE "Cadastro de Grupo Empresarial (SigCdGre)"
    DEFINE BAR 104 OF popCadastros PROMPT "Grupo de Produto" ;
           MESSAGE "Cadastro de Grupo de Produto (SigCdGpd)"
    DEFINE BAR 105 OF popCadastros PROMPT "Grupos Operacionais" ;
           MESSAGE "Cadastro de Grupos Operacionais (SigCdGpe)"
    DEFINE BAR 106 OF popCadastros PROMPT "Grande Grupo" ;
           MESSAGE "Cadastro de Grande Grupo de Produto (SigCdGpr)"
    DEFINE BAR 108 OF popCadastros PROMPT CHR(205) + "ndices de Comiss" + CHR(227) + "o" ;
           MESSAGE "Cadastro de " + CHR(205) + "ndices de Comiss" + CHR(227) + "o (SigCdCmi)"
    DEFINE BAR 109 OF popCadastros PROMPT "ICMS - Tipo de Tributa" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de Tipo de Tributa" + CHR(231) + CHR(227) + "o do ICMS (SigPrTri)"
    DEFINE BAR 110 OF popCadastros PROMPT "Impressoras" ;
           MESSAGE "Cadastro de Impressoras (SigCdmp)"
    DEFINE BAR 111 OF popCadastros PROMPT "Informa" + CHR(231) + CHR(245) + "es Complementares" ;
           MESSAGE "Cadastro de Informa" + CHR(231) + CHR(245) + "es Complementares (SigPrInf/SigEmInf)"
    DEFINE BAR 112 OF popCadastros PROMPT "Tratamento de Invent" + CHR(225) + "rio" ;
           MESSAGE "Tratamento de Invent" + CHR(225) + "rio (SigCdInt)"
    DEFINE BAR 113 OF popCadastros PROMPT "\-"
    DEFINE BAR 114 OF popCadastros PROMPT "Jornadas de Trabalho" ;
           MESSAGE "Cadastro de Jornadas de Trabalho (SIGCDJRN)"
    DEFINE BAR 115 OF popCadastros PROMPT "Justificativas do Retrabalho" ;
           MESSAGE "Cadastro de Justificativas do Retrabalho (SIGCDJUS)"
    DEFINE BAR 116 OF popCadastros PROMPT "Lote de Cheques" ;
           MESSAGE "Cadastro de Lote de Cheques (SigChLcq)"
    DEFINE BAR 117 OF popCadastros PROMPT "Lan" + CHR(231) + "amentos" ;
           MESSAGE "Cadastro de Lan" + CHR(231) + "amentos (SigCdLct)"
    DEFINE BAR 118 OF popCadastros PROMPT "Dados Gerenciais Fiscais" ;
           MESSAGE "Cadastro de Dados Gerenciais Fiscais (SIGCDLGR)"
    DEFINE BAR 119 OF popCadastros PROMPT "Linhas de Produ" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de Linhas de Produ" + CHR(231) + CHR(227) + "o (SIGCDLIN)"
    DEFINE BAR 120 OF popCadastros PROMPT "Locais" ;
           MESSAGE "Cadastro de Locais (SigCdLoc)"
    DEFINE BAR 121 OF popCadastros PROMPT "Listas de Precifica" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de Listas de Precifica" + CHR(231) + CHR(227) + "o (SIGCDLPR)"
    DEFINE BAR 122 OF popCadastros PROMPT "Motivos de Desconto / Acr" + CHR(233) + "scimo" ;
           MESSAGE "Cadastro de Motivos de Desconto / Acr" + CHR(233) + "scimo (SIGCDMDA)"
    DEFINE BAR 123 OF popCadastros PROMPT "Modalidades" ;
           MESSAGE "Cadastro de Modalidades (SigCdMod)"
    DEFINE BAR 124 OF popCadastros PROMPT "Moedas" ;
           MESSAGE "Cadastro de Moedas (SigCdMoe)"
    DEFINE BAR 125 OF popCadastros PROMPT "Movimenta" + CHR(231) + CHR(245) + "es de Produ" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de Movimenta" + CHR(231) + CHR(245) + "es de Produ" + CHR(231) + CHR(227) + "o (SigCdPrg)"
    DEFINE BAR 126 OF popCadastros PROMPT "Complementos de Caracter" + CHR(237) + "sticas" ;
           MESSAGE "Cadastro de Complementos de Caracter" + CHR(237) + "sticas (SigPrCpl)"
    DEFINE BAR 127 OF popCadastros PROMPT "Compl. Caract. de Produtos" ;
           MESSAGE "Complementos de Caracter" + CHR(237) + "sticas de Produtos (SigPrCpP)"
    DEFINE BAR 128 OF popCadastros PROMPT "Compl. Caract. de Contas" ;
           MESSAGE "Complementos de Caracter" + CHR(237) + "sticas de Contas (SigPrCpP)"
    DEFINE BAR 129 OF popCadastros PROMPT "Compl. Caract. de Movimenta" + CHR(231) + CHR(245) + "es" ;
           MESSAGE "Complementos de Caracter" + CHR(237) + "sticas de Movimenta" + CHR(231) + CHR(245) + "es (SigPrCpP)"
    DEFINE BAR 130 OF popCadastros PROMPT "Demonstrativos" ;
           MESSAGE "Cadastro de Demonstrativos (SigCdMrr)"
    DEFINE BAR 131 OF popCadastros PROMPT "Modelos de Trabalho de Produ" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de Modelos de Trabalho de Produ" + CHR(231) + CHR(227) + "o (SigCdMtp)"
    DEFINE BAR 132 OF popCadastros PROMPT "Metal/Teor" ;
           MESSAGE "Cadastro de Metal/Teor (SigCdMtl)"
    DEFINE BAR 133 OF popCadastros PROMPT "Motivos" ;
           MESSAGE "Cadastro de Motivos (SigCdMtv)"
    DEFINE BAR 134 OF popCadastros PROMPT "Matrizes de Saldos" ;
           MESSAGE "Cadastro de Matrizes de Saldos (SigCdMtz)"
    DEFINE BAR 135 OF popCadastros PROMPT "Munic" + CHR(237) + "pios" ;
           MESSAGE "Cadastro de C" + CHR(243) + "digo de Munic" + CHR(237) + "pios (SigCdMun)"
    DEFINE BAR 136 OF popCadastros PROMPT "N" + CHR(227) + "o-Conformidades" ;
           MESSAGE "Cadastro de N" + CHR(227) + "o-Conformidades (SigCdNcf)"
    DEFINE BAR 137 OF popCadastros PROMPT "Observa" + CHR(231) + CHR(245) + "es" ;
           MESSAGE "Cadastro de Observa" + CHR(231) + CHR(245) + "es (SigCdObs)"
    DEFINE BAR 138 OF popCadastros PROMPT "Ocorr" + CHR(234) + "ncias do Balan" + CHR(231) + "o" ;
           MESSAGE "Cadastro de Ocorr" + CHR(234) + "ncias do Balan" + CHR(231) + "o (SigBaOco)"
    DEFINE BAR 139 OF popCadastros PROMPT "Ocorr" + CHR(234) + "ncias de Corre" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de Ocorr" + CHR(234) + "ncias de Corre" + CHR(231) + CHR(227) + "o (SigCcOco)"
    DEFINE BAR 140 OF popCadastros PROMPT "Ocasi" + CHR(227) + "o" ;
           MESSAGE "Cadastro de Ocasi" + CHR(227) + "o (SigCdOcs)"
    DEFINE BAR 141 OF popCadastros PROMPT "Ocorr" + CHR(234) + "ncias de Etiquetas" ;
           MESSAGE "Cadastro de Ocorr" + CHR(234) + "ncias de Etiquetas (SigEtOco)"
    DEFINE BAR 142 OF popCadastros PROMPT "Opera" + CHR(231) + CHR(245) + "es de Pedido" ;
           MESSAGE "Cadastro de Opera" + CHR(231) + CHR(245) + "es de Pedido (SigOpPed)"
    DEFINE BAR 143 OF popCadastros PROMPT "Pedido de Atendimento" ;
           MESSAGE "Cadastro de Pedido de Atendimento (SigCdPat)"
    DEFINE BAR 144 OF popCadastros PROMPT "Opera" + CHR(231) + CHR(245) + "es Simplificadas" ;
           MESSAGE "Cadastro Simplificado de Movimenta" + CHR(231) + CHR(245) + "es (SigCdOps)"
    DEFINE BAR 145 OF popCadastros PROMPT "Movimenta" + CHR(231) + CHR(245) + "es de Cheques" ;
           MESSAGE "Cadastro de Movimenta" + CHR(231) + CHR(245) + "es de Cheques (SigCdOpt)"
    DEFINE BAR 146 OF popCadastros PROMPT "Origens" ;
           MESSAGE "Cadastro de Origens de Mercadoria (SigCdOrg)"
    DEFINE BAR 147 OF popCadastros PROMPT "Or" + CHR(231) + "amento" ;
           MESSAGE "Cadastro de Or" + CHR(231) + "amento/Previs" + CHR(227) + "o (SigCdMrp)"
    DEFINE BAR 148 OF popCadastros PROMPT "Origem" ;
           MESSAGE "Cadastro de Origem (SigCdOrl)"
    DEFINE BAR 149 OF popCadastros PROMPT "Opera" + CHR(231) + CHR(245) + "es de T" + CHR(237) + "tulos" ;
           MESSAGE "Cadastro de Opera" + CHR(231) + CHR(245) + "es de T" + CHR(237) + "tulos (SigOpOpe)"
    DEFINE BAR 150 OF popCadastros PROMPT "Condi" + CHR(231) + CHR(245) + "es de Pagamento" ;
           MESSAGE "Cadastro de Condi" + CHR(231) + CHR(245) + "es de Pagamento (SigOpFp)"
    DEFINE BAR 151 OF popCadastros PROMPT "Pa" + CHR(237) + "ses" ;
           MESSAGE "Cadastro de Pa" + CHR(237) + "ses (SigCdPai)"
    DEFINE BAR 152 OF popCadastros PROMPT "Planejamento e Controle da Produ" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Planejamento e Controle da Produ" + CHR(231) + CHR(227) + "o (SigCdPcz)"
    DEFINE BAR 153 OF popCadastros PROMPT "Promo" + CHR(231) + CHR(245) + "es por Per" + CHR(237) + "odo" ;
           MESSAGE "Tabela de Promo" + CHR(231) + CHR(245) + "es por Per" + CHR(237) + "odo (SigCdPmc)"
    DEFINE BAR 154 OF popCadastros PROMPT "Movimenta" + CHR(231) + CHR(245) + "es Para C" + CHR(243) + "pia" ;
           MESSAGE "Cadastro de Movimenta" + CHR(231) + CHR(245) + "es Para C" + CHR(243) + "pia (SigPcOoP)"
    DEFINE BAR 155 OF popCadastros PROMPT "Localiza" + CHR(231) + CHR(245) + "es" ;
           MESSAGE "Cadastro de Localiza" + CHR(231) + CHR(245) + "es (SigPrLcl)"
    DEFINE BAR 156 OF popCadastros PROMPT "Promo" + CHR(231) + CHR(245) + "es" ;
           MESSAGE "Cadastro de Promo" + CHR(231) + CHR(245) + "es (SigPrPmc)"
    DEFINE BAR 157 OF popCadastros PROMPT "Restri" + CHR(231) + CHR(245) + "es Por Opera" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Restri" + CHR(231) + CHR(245) + "es Por Opera" + CHR(231) + CHR(227) + "o (SigCdRpo)"

    DEFINE BAR 158 OF popCadastros PROMPT "Publicidade" ;
           MESSAGE "Cadastro de Publicidade (SigCdFpb)"
    DEFINE BAR 159 OF popCadastros PROMPT "Registro de An" + CHR(225) + "lises" ;
           MESSAGE "Registro de An" + CHR(225) + "lises (SigInAna)"
    DEFINE BAR 160 OF popCadastros PROMPT "Rateio de Centros de Custo" ;
           MESSAGE "Cadastro de Rateio de Centros de Custo (SigCdRcc)"
    DEFINE BAR 161 OF popCadastros PROMPT "Recebimentos" ;
           MESSAGE "Cadastro Financeiro de Recebimentos (SIGCDREC)"
    DEFINE BAR 162 OF popCadastros PROMPT "Regi" + CHR(245) + "es" ;
           MESSAGE "Cadastro de Regi" + CHR(245) + "es (SIGCDREG)"
    DEFINE BAR 163 OF popCadastros PROMPT "Regras de E-Commerce" ;
           MESSAGE "Cadastro de Regras de E-Commerce (SIGCDRGR)"
    DEFINE BAR 164 OF popCadastros PROMPT "\-"
    DEFINE BAR 165 OF popCadastros PROMPT "Relat" + CHR(243) + "rios 4Report" ;
           MESSAGE "Cadastro Customizado de Relat" + CHR(243) + "rios 4Report (SIGCDRPT)"
    DEFINE BAR 166 OF popCadastros PROMPT "Restri" + CHR(231) + CHR(227) + "o de Setores" ;
           MESSAGE "Cadastro de Restri" + CHR(231) + CHR(227) + "o de Setores (SIGCDRSS)"
    DEFINE BAR 167 OF popCadastros PROMPT "Exclusividade Por Contas" ;
           MESSAGE "Cadastro de Exclusividade Por Contas (SIGCDRST)"
    DEFINE BAR 168 OF popCadastros PROMPT "Situa" + CHR(231) + CHR(227) + "o de Contas" ;
           MESSAGE "Cadastro de Situa" + CHR(231) + CHR(227) + "o de Contas (SigCdCst)"
    DEFINE BAR 169 OF popCadastros PROMPT "Segmentos de Contas" ;
           MESSAGE "Cadastro de Segmentos de Contas (SIGCDSEG)"
    DEFINE BAR 170 OF popCadastros PROMPT "Setores" ;
           MESSAGE "Cadastro de Setores (SigCdSet/SigCdSei)"
    DEFINE BAR 171 OF popCadastros PROMPT "S" + CHR(233) + "ries de Nota Fiscal" ;
           MESSAGE "Cadastro de S" + CHR(233) + "rie de Nota Fiscal (SigCdSre)"
    DEFINE BAR 172 OF popCadastros PROMPT "Servi" + CHR(231) + "os (Impostos)" ;
           MESSAGE "Cadastro de Servi" + CHR(231) + "os - Impostos e Reten" + CHR(231) + CHR(227) + "o (SigCdSrv)"
    DEFINE BAR 173 OF popCadastros PROMPT "Status de Opera" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de Status de Opera" + CHR(231) + CHR(227) + "o (SigCdSto)"
    DEFINE BAR 174 OF popCadastros PROMPT "Tipos de An" + CHR(225) + "lises" ;
           MESSAGE "Cadastro de Tipos de An" + CHR(225) + "lises (SigPrTpa)"
    DEFINE BAR 175 OF popCadastros PROMPT "Tabelas de Desconto por Opera" + CHR(231) + CHR(245) + "es" ;
           MESSAGE "Cadastro de Tabelas de Desconto por Opera" + CHR(231) + CHR(245) + "es (SigCdTbO)"
    DEFINE BAR 176 OF popCadastros PROMPT "Tabelas de Descontos" ;
           MESSAGE "Cadastro de Tabelas de Descontos (SigOpTdz)"
    DEFINE BAR 177 OF popCadastros PROMPT "Classes" ;
           MESSAGE "Cadastro de Classes (SigCdCss)"
    DEFINE BAR 178 OF popCadastros PROMPT "Tipos de Fatura" ;
           MESSAGE "Cadastro de Tipos de Fatura (SigCdTif)"
    DEFINE BAR 179 OF popCadastros PROMPT "Tipos de Gera" + CHR(231) + CHR(227) + "o de O.P." ;
           MESSAGE "Cadastro de Tipos de Gera" + CHR(231) + CHR(227) + "o de O.P. (SigInTgo)"
    DEFINE BAR 180 OF popCadastros PROMPT "Transporte de Movimenta" + CHR(231) + CHR(227) + "o de Estoque" ;
           MESSAGE "Cadastro de Transporte de Movimenta" + CHR(231) + CHR(227) + "o de Estoque (SigCdTme)"
    DEFINE BAR 181 OF popCadastros PROMPT "Tipos de Material" ;
           MESSAGE "Cadastro de Tipos de Material (SigCdTml)"

    DEFINE BAR 182 OF popCadastros PROMPT "Tipos de Opera" + CHR(231) + CHR(245) + "es de Produ" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de Tipos de Opera" + CHR(231) + CHR(245) + "es de Produ" + CHR(231) + CHR(227) + "o (SigCdTot)"
    DEFINE BAR 183 OF popCadastros PROMPT "Tipos de Acabamento" ;
           MESSAGE "Cadastro de Tipos de Acabamento (SigCdTpa)"
    DEFINE BAR 184 OF popCadastros PROMPT "Tipos de Composi" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de Tipos de Composi" + CHR(231) + CHR(227) + "o (SigCdTpc)"
    DEFINE BAR 185 OF popCadastros PROMPT "Tipos de Documentos" ;
           MESSAGE "Cadastro de Tipos de Documentos (SigCdTpD)"
    DEFINE BAR 186 OF popCadastros PROMPT "Tipos de Etiquetas de Produto" ;
           MESSAGE "Cadastro de Tipos de Etiquetas de Produto (SigCdTpe)"
    DEFINE BAR 187 OF popCadastros PROMPT "Subtipos de Transportes" ;
           MESSAGE "Cadastro de Subtipos de Transportes (SigPrTro)"
    DEFINE BAR 188 OF popCadastros PROMPT "Tipos de Transporte" ;
           MESSAGE "Cadastro de Tipos de Transporte (SigCdTpt)"
    DEFINE BAR 189 OF popCadastros PROMPT "Transportadoras" ;
           MESSAGE "Cadastro de Transportadoras (SigPrTrp)"
    DEFINE BAR 190 OF popCadastros PROMPT "Tributa" + CHR(231) + CHR(227) + "o de Icms" ;
           MESSAGE "Cadastro de Tributa" + CHR(231) + CHR(227) + "o de Icms (SigCdIcm)"
    DEFINE BAR 191 OF popCadastros PROMPT "Usu" + CHR(225) + "rios Fixos Por Empresa" ;
           MESSAGE "Cadastro de Usu" + CHR(225) + "rios Fixos Por Empresa (SigCdUep)"
    DEFINE BAR 192 OF popCadastros PROMPT "ICMS Interestadual" ;
           MESSAGE "Cadastro de ICMS Interestadual (SigCdUfd)"
    DEFINE BAR 193 OF popCadastros PROMPT "Unidades" ;
           MESSAGE "Cadastro de Unidades (SigCdUni)"
    DEFINE BAR 194 OF popCadastros PROMPT "Unidade Produtiva" ;
           MESSAGE "Cadastro de Unidade Produtiva (SigCdUpd)"
    DEFINE BAR 195 OF popCadastros PROMPT "Usu" + CHR(225) + "rios Autom" + CHR(225) + "ticos" ;
           MESSAGE "Cadastro de Usu" + CHR(225) + "rios Autom" + CHR(225) + "ticos (SigSyMov)"
    DEFINE BAR 196 OF popCadastros PROMPT "Presen" + CHR(231) + "a de Vendedores" ;
           MESSAGE "Cadastro de Presen" + CHR(231) + "a de Vendedores (SigCdVen)"
    DEFINE BAR 197 OF popCadastros PROMPT "Visitas de Representantes" ;
           MESSAGE "Cadastro de Visitas de Representantes (SigCdVis)"
    DEFINE BAR 198 OF popCadastros PROMPT "Estoque M" + CHR(225) + "ximo" ;
           MESSAGE "Cadastro de Estoque M" + CHR(225) + "ximo por Produto/Empresa (SigCdMax)"
    *-- SIGOPDMP.SCX tem Caption = (prompt()), ou seja o titulo da tela E o
    *-- prompt deste item - o texto literal nao esta no acervo (nao veio menu
    *-- legado). "de Balanco" vem do consumidor: SigReDdp, o relatorio
    *-- "Demonstrativo de Balanco", le SigPrDmo/SigCdDpr. O qualificador
    *-- tambem evita o prompt duplicado com a BAR 130 ("Demonstrativos",
    *-- SigCdMrr), que e outra tabela.
    DEFINE BAR 199 OF popCadastros PROMPT "Demonstrativos de Balan" + CHR(231) + "o" ;
           MESSAGE "Cadastro de Demonstrativos de Balan" + CHR(231) + "o (SigPrDmo)"
    DEFINE BAR 200 OF popCadastros PROMPT "Lote de Instru" + CHR(231) + CHR(245) + "es" ;
           MESSAGE "Cadastro de Lote de Instru" + CHR(231) + CHR(245) + "es (SigPrLit)"
    DEFINE BAR 201 OF popCadastros PROMPT "Metas por Loja" ;
           MESSAGE "Cadastro de Metas por Loja (SigOpMet)"
    DEFINE BAR 202 OF popCadastros PROMPT "Opera" + CHR(231) + CHR(245) + "es do Departamento" ;
           MESSAGE "Cadastro de Opera" + CHR(231) + CHR(245) + "es do Departamento (SigCdSOp)"
    *-- SIGATCLA.SCX tem Caption = "Cadastro de Classificacao", sem
    *-- qualificador. O prompt leva "de Atendimento" porque popCadastros ja
    *-- tem quatro "Classificacao de ..." (BAR 40/45/51/53, outras tabelas) e
    *-- porque a tela e do modulo de Atendimento (irma de SIGATAOP/BAR 202; o
    *-- proprio legado cita "uso na tela de atendimento" na validacao do
    *-- codigo automatico). Mesma desambiguacao usada na BAR 199.
    DEFINE BAR 203 OF popCadastros PROMPT "Classifica" + CHR(231) + CHR(245) + "es de Atendimento" ;
           MESSAGE "Cadastro de Classifica" + CHR(231) + CHR(227) + "o de Atendimento (SigCdSCl)"
    DEFINE BAR 204 OF popCadastros PROMPT "Atendimento" ;
           MESSAGE "Cadastro de Atendimento (SigCdSos)"
    *-- SIGCFMQF.SCX: Caption = "Cadastro de Maquina de Fundicao" (tabela
    *-- SigCfMqf: codigos + tubos). Entra em popCadastros por ser CRUD
    *-- (frmcadastro).
    DEFINE BAR 205 OF popCadastros PROMPT "M" + CHR(225) + "quina de Fundi" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de M" + CHR(225) + "quina de Fundi" + CHR(231) + CHR(227) + "o (SigCfMqf)"
    *-- SIGFIRLG.SCX: Caption = "Relatorio Gerencial" (tabela SigFiRlg: imps +
    *-- ordems + descrs + nfixos + nrecebes + textos). Entra em popCadastros
    *-- por ser CRUD (frmcadastro).
    DEFINE BAR 206 OF popCadastros PROMPT "Relat" + CHR(243) + "rio Gerencial" ;
           MESSAGE "Cadastro de Relat" + CHR(243) + "rio Gerencial (SigFiRlg)"
    *-- SIGFITBB.SCX: Caption = "Tabela de Tributos" (tabela SigFiTri:
    *-- cidchaves + imps + ordems + tipos + aliqs). Entra em popCadastros
    *-- por ser CRUD (frmcadastro).
    DEFINE BAR 207 OF popCadastros PROMPT "Tabela de Tributos" ;
           MESSAGE "Cadastro de Tabela de Tributos (SigFiTri)"
    *-- SIGIDISC.SCX: Caption = "Indice de Diluicao de Servicos" (tabela
    *-- SigCdSvc). Entra em popCadastros por ser CRUD (frmcadastro).
    DEFINE BAR 208 OF popCadastros PROMPT CHR(205) + "ndice de Dilui" + CHR(231) + CHR(227) + "o de Servi" + CHR(231) + "os" ;
           MESSAGE "Cadastro de " + CHR(205) + "ndice de Dilui" + CHR(231) + CHR(227) + "o de Servi" + CHR(231) + "os (SigCdSvc)"
    *-- SIGIDISP.SCX: Caption = "Cadastro de Servicos Polidor" (tabela
    *-- SigCdSpl). Entra em popCadastros por ser CRUD (frmcadastro).
    DEFINE BAR 209 OF popCadastros PROMPT CHR(205) + "ndice de Dilui" + CHR(231) + CHR(227) + "o - Servi" + CHR(231) + "os Polidor" ;
           MESSAGE "Cadastro de Servi" + CHR(231) + "os Polidor (SigCdSpl)"
    *-- SIGIDISR.SCX: Caption = "Cadastro de Series de RPS" (tabela
    *-- SigCdSrp). Entra em popCadastros por ser CRUD (frmcadastro).
    DEFINE BAR 210 OF popCadastros PROMPT "S" + CHR(233) + "ries de RPS" ;
           MESSAGE "Cadastro de S" + CHR(233) + "ries de RPS (SigCdSrp)"

    *-- SIGLCNV2.SCX: Caption = "Cadastro de Nivel de Localizacao" (tabela
    *-- SigLcNv2). Entra em popCadastros por ser CRUD (frmcadastro).
    DEFINE BAR 211 OF popCadastros PROMPT "N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o (SigLcNv2)"

    *-- SIGLCNV3.SCX: Caption = "Cadastro de Nivel de Localizacao" (tabela
    *-- SigLcNv3 - mesma legenda do legado que SigLcNv2; grade de marcacao
    *-- referencia SigLcNv2). Entra em popCadastros por ser CRUD (frmcadastro).
    DEFINE BAR 212 OF popCadastros PROMPT "N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o (SigLcNv3)"

    *-- SIGLCNV4.SCX: Caption = "Cadastro de Nivel de Localizacao" (tabela
    *-- SigLcNv4 - marca os niveis de SigLcNv3 via XML em Nivel). Entra em
    *-- popCadastros por ser CRUD (frmcadastro).
    DEFINE BAR 213 OF popCadastros PROMPT "N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Cadastro de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o (SigLcNv4)"

    *-- SIGLCPES.SCX: Caption = "Pesagem" (tabela SigCdPsi - itens; cabecalho
    *-- da sessao em SigCdPsc). Entra em popCadastros por ser CRUD (frmcadastro).
    DEFINE BAR 214 OF popCadastros PROMPT "Pesagem" ;
           MESSAGE "Cadastro de Pesagem (SigLcPes)"

    DEFINE BAR 215 OF popCadastros PROMPT "Sele" + CHR(231) + CHR(227) + "o Manual de Mailing" ;
           MESSAGE "Sele" + CHR(231) + CHR(227) + "o Manual de Mailing (SigMlItn)"

    * Vincular acoes dos itens do menu Cadastros
    ON SELECTION BAR 1 OF popCadastros DO AbrirFormCargo
    ON SELECTION BAR 2 OF popCadastros DO AbrirFormCor
    ON SELECTION BAR 3 OF popCadastros DO AbrirFormDepartamento
    ON SELECTION BAR 5 OF popCadastros DO AbrirFormCliente
    ON SELECTION BAR 6 OF popCadastros DO AbrirFormFornecedor
    ON SELECTION BAR 7 OF popCadastros DO AbrirFormProduto
    ON SELECTION BAR 8 OF popCadastros DO AbrirFormTam
    ON SELECTION BAR 9 OF popCadastros DO AbrirFormSrv
    ON SELECTION BAR 11 OF popCadastros DO AbrirFormpgr
    ON SELECTION BAR 13 OF popCadastros DO AbrirFormUsu
    ON SELECTION BAR 14 OF popCadastros DO AbrirFormacg
    ON SELECTION BAR 16 OF popCadastros DO AbrirFormcfo
    ON SELECTION BAR 18 OF popCadastros DO AbrirFormccr
    ON SELECTION BAR 20 OF popCadastros DO AbrirFormUfs
    ON SELECTION BAR 21 OF popCadastros DO AbrirFormSigAcCcr
    ON SELECTION BAR 23 OF popCadastros DO AbrirFormSIGPRINT
    ON SELECTION BAR 24 OF popCadastros DO AbrirFormSIGPRLNC
    ON SELECTION BAR 25 OF popCadastros DO AbrirFormACE
    ON SELECTION BAR 26 OF popCadastros DO AbrirFormACJ
    ON SELECTION BAR 27 OF popCadastros DO AbrirFormAli
    ON SELECTION BAR 28 OF popCadastros DO AbrirFormARV
    ON SELECTION BAR 29 OF popCadastros DO AbrirFormBAL
    ON SELECTION BAR 30 OF popCadastros DO AbrirFormBCC
    ON SELECTION BAR 31 OF popCadastros DO AbrirFormBch
    ON SELECTION BAR 32 OF popCadastros DO AbrirFormBlq
    ON SELECTION BAR 34 OF popCadastros DO AbrirFormCAD
    ON SELECTION BAR 36 OF popCadastros DO AbrirFormCAF
    ON SELECTION BAR 37 OF popCadastros DO AbrirFormCat
    ON SELECTION BAR 39 OF popCadastros DO AbrirFormCCJ
    ON SELECTION BAR 40 OF popCadastros DO AbrirFormCco
    ON SELECTION BAR 41 OF popCadastros DO AbrirFormCec
    ON SELECTION BAR 42 OF popCadastros DO AbrirFormCeg
    ON SELECTION BAR 44 OF popCadastros DO AbrirFormCEP
    ON SELECTION BAR 45 OF popCadastros DO AbrirFormCES
    ON SELECTION BAR 46 OF popCadastros DO AbrirFormCfb
    ON SELECTION BAR 47 OF popCadastros DO AbrirFormcfi
    ON SELECTION BAR 49 OF popCadastros DO AbrirFormche
    ON SELECTION BAR 50 OF popCadastros DO AbrirFormCHM
    ON SELECTION BAR 51 OF popCadastros DO AbrirFormCla
    ON SELECTION BAR 52 OF popCadastros DO AbrirFormCLC
    ON SELECTION BAR 53 OF popCadastros DO AbrirFormClf
    ON SELECTION BAR 54 OF popCadastros DO AbrirFormcmp
    ON SELECTION BAR 55 OF popCadastros DO AbrirFormcnl
    ON SELECTION BAR 56 OF popCadastros DO AbrirFormCNQ
    ON SELECTION BAR 57 OF popCadastros DO AbrirFormCOC
    ON SELECTION BAR 58 OF popCadastros DO AbrirFormCol
    ON SELECTION BAR 59 OF popCadastros DO AbrirFormCOM
    ON SELECTION BAR 60 OF popCadastros DO AbrirFormCRC
    ON SELECTION BAR 61 OF popCadastros DO AbrirFormcrf
    ON SELECTION BAR 63 OF popCadastros DO AbrirFormcrp
    ON SELECTION BAR 64 OF popCadastros DO AbrirFormcrpContas
    ON SELECTION BAR 65 OF popCadastros DO AbrirFormcrpMovim
    ON SELECTION BAR 67 OF popCadastros DO AbrirFormCrt
    ON SELECTION BAR 68 OF popCadastros DO AbrirFormCsi
    ON SELECTION BAR 70 OF popCadastros DO AbrirFormCst
    ON SELECTION BAR 71 OF popCadastros DO AbrirFormCTA
    ON SELECTION BAR 72 OF popCadastros DO AbrirFormCtg
    ON SELECTION BAR 73 OF popCadastros DO AbrirFormCVE
    ON SELECTION BAR 74 OF popCadastros DO AbrirFormCVI
    ON SELECTION BAR 75 OF popCadastros DO AbrirFormDES
    ON SELECTION BAR 76 OF popCadastros DO AbrirFormDIC
    ON SELECTION BAR 77 OF popCadastros DO AbrirFormDpi
    ON SELECTION BAR 78 OF popCadastros DO AbrirFormDrs
    ON SELECTION BAR 79 OF popCadastros DO AbrirFormDsp
    ON SELECTION BAR 80 OF popCadastros DO AbrirFormDup
    ON SELECTION BAR 81 OF popCadastros DO AbrirFormema
    ON SELECTION BAR 82 OF popCadastros DO AbrirFormEmb
    ON SELECTION BAR 83 OF popCadastros DO AbrirFormEmn
    ON SELECTION BAR 84 OF popCadastros DO AbrirFormemp
    ON SELECTION BAR 85 OF popCadastros DO AbrirFormENR
    ON SELECTION BAR 86 OF popCadastros DO AbrirFormepd
    ON SELECTION BAR 87 OF popCadastros DO AbrirFormEsp
    ON SELECTION BAR 88 OF popCadastros DO AbrirFormEVE
    ON SELECTION BAR 89 OF popCadastros DO AbrirFormEvt
    ON SELECTION BAR 90 OF popCadastros DO AbrirFormFap
    ON SELECTION BAR 91 OF popCadastros DO AbrirFormFBI
    ON SELECTION BAR 92 OF popCadastros DO AbrirFormFct
    ON SELECTION BAR 93 OF popCadastros DO AbrirFormFea
    ON SELECTION BAR 94 OF popCadastros DO AbrirFormFNF
    ON SELECTION BAR 95 OF popCadastros DO AbrirFormfnl
    ON SELECTION BAR 96 OF popCadastros DO AbrirFormFpg
    ON SELECTION BAR 97 OF popCadastros DO AbrirFormFpo
    ON SELECTION BAR 98 OF popCadastros DO AbrirFormFpr
    ON SELECTION BAR 99 OF popCadastros DO AbrirFormFre
    ON SELECTION BAR 100 OF popCadastros DO AbrirFormFTF
    ON SELECTION BAR 101 OF popCadastros DO AbrirFormFti
    ON SELECTION BAR 102 OF popCadastros DO AbrirFormFUN
    ON SELECTION BAR 103 OF popCadastros DO AbrirFormgem
    ON SELECTION BAR 104 OF popCadastros DO AbrirFormgpd
    ON SELECTION BAR 105 OF popCadastros DO AbrirFormGpe
    ON SELECTION BAR 106 OF popCadastros DO AbrirFormgpr
    *-- "Carga Horaria" (SIGCDHOR) NAO tem item de menu no legado: eh tela
    *-- FILHA do Cadastro de Unidade Produtiva. O unico chamador no acervo eh
    *-- SIGCDUPD.Pagina.Lista.cmdCargas.btnCargas.Valid:
    *--     Do Form SigCdHor With crSigCdUpd.Codigos, crSigCdUpd.UniPrdts
    *-- Ela exige pCod (Fase/Setor) e pUni (Unidade Produtiva) OBRIGATORIOS,
    *-- que vem da linha posicionada na grade do pai. O item de menu daqui era
    *-- invencao da migracao, e para alimentar os dois parametros inventava
    *-- tambem dois pickers - o primeiro sobre SigCdGcr SEM filtro, que eh uma
    *-- tabela de configuracao com ~100 colunas e listava plano de contas.
    *-- O botao foi devolvido ao FormUpd (BtnCargaHorariaClick).
    ON SELECTION BAR 108 OF popCadastros DO AbrirFormICM
    ON SELECTION BAR 109 OF popCadastros DO AbrirFormIct
    ON SELECTION BAR 110 OF popCadastros DO AbrirFormImp
    ON SELECTION BAR 111 OF popCadastros DO AbrirFormInf
    ON SELECTION BAR 112 OF popCadastros DO AbrirFormint
    ON SELECTION BAR 114 OF popCadastros DO AbrirFormJrn
    ON SELECTION BAR 115 OF popCadastros DO AbrirFormJUS
    ON SELECTION BAR 116 OF popCadastros DO AbrirFormlch
    ON SELECTION BAR 117 OF popCadastros DO AbrirFormlct
    ON SELECTION BAR 118 OF popCadastros DO AbrirFormLGR
    ON SELECTION BAR 119 OF popCadastros DO AbrirFormLin
    ON SELECTION BAR 120 OF popCadastros DO AbrirFormLOC
    ON SELECTION BAR 121 OF popCadastros DO AbrirFormLpr
    ON SELECTION BAR 122 OF popCadastros DO AbrirFormMda
    ON SELECTION BAR 123 OF popCadastros DO AbrirFormmod
    ON SELECTION BAR 124 OF popCadastros DO AbrirFormMoe
    ON SELECTION BAR 125 OF popCadastros DO AbrirFormMPD
    ON SELECTION BAR 126 OF popCadastros DO AbrirFormMPL
    ON SELECTION BAR 127 OF popCadastros DO AbrirFormmpp
    ON SELECTION BAR 128 OF popCadastros DO AbrirFormmppContas
    ON SELECTION BAR 129 OF popCadastros DO AbrirFormmppMovim
    ON SELECTION BAR 130 OF popCadastros DO AbrirFormMrc
    ON SELECTION BAR 131 OF popCadastros DO AbrirFormMtp
    ON SELECTION BAR 132 OF popCadastros DO AbrirFormMtt
    ON SELECTION BAR 133 OF popCadastros DO AbrirFormMTV
    ON SELECTION BAR 134 OF popCadastros DO AbrirFormmtz
    ON SELECTION BAR 135 OF popCadastros DO AbrirFormMun
    ON SELECTION BAR 136 OF popCadastros DO AbrirFormNcf
    ON SELECTION BAR 137 OF popCadastros DO AbrirFormObs
    ON SELECTION BAR 138 OF popCadastros DO AbrirFormOcb
    ON SELECTION BAR 139 OF popCadastros DO AbrirFormOcc
    ON SELECTION BAR 140 OF popCadastros DO AbrirFormOCS
    ON SELECTION BAR 141 OF popCadastros DO AbrirFormOET
    ON SELECTION BAR 142 OF popCadastros DO AbrirFormOpd
    ON SELECTION BAR 143 OF popCadastros DO AbrirFormPAT
    ON SELECTION BAR 144 OF popCadastros DO AbrirFormOps
    ON SELECTION BAR 145 OF popCadastros DO AbrirFormOpt
    ON SELECTION BAR 146 OF popCadastros DO AbrirFormOrg
    ON SELECTION BAR 147 OF popCadastros DO AbrirFormOrc
    ON SELECTION BAR 148 OF popCadastros DO AbrirFormorl
    ON SELECTION BAR 149 OF popCadastros DO AbrirFormOTI
    ON SELECTION BAR 150 OF popCadastros DO AbrirFormpag
    ON SELECTION BAR 151 OF popCadastros DO AbrirFormPai
    ON SELECTION BAR 152 OF popCadastros DO AbrirFormPcp
    ON SELECTION BAR 153 OF popCadastros DO AbrirFormPMC
    ON SELECTION BAR 154 OF popCadastros DO AbrirFormprc
    ON SELECTION BAR 155 OF popCadastros DO AbrirFormPrl
    ON SELECTION BAR 156 OF popCadastros DO AbrirFormPrm
    ON SELECTION BAR 157 OF popCadastros DO AbrirFormRop
    ON SELECTION BAR 158 OF popCadastros DO AbrirFormPub
    ON SELECTION BAR 159 OF popCadastros DO AbrirFormRAN
    ON SELECTION BAR 160 OF popCadastros DO AbrirFormRcc
    ON SELECTION BAR 161 OF popCadastros DO AbrirFormRec
    ON SELECTION BAR 162 OF popCadastros DO AbrirFormReg
    ON SELECTION BAR 163 OF popCadastros DO AbrirFormrgr
    ON SELECTION BAR 165 OF popCadastros DO AbrirFormRPT
    ON SELECTION BAR 166 OF popCadastros DO AbrirFormRss
    ON SELECTION BAR 167 OF popCadastros DO AbrirFormrst
    ON SELECTION BAR 168 OF popCadastros DO AbrirFormScl
    ON SELECTION BAR 169 OF popCadastros DO AbrirFormSEG
    ON SELECTION BAR 170 OF popCadastros DO AbrirFormSET
    ON SELECTION BAR 171 OF popCadastros DO AbrirFormSre
    ON SELECTION BAR 172 OF popCadastros DO AbrirFormSrvImpostos
    ON SELECTION BAR 173 OF popCadastros DO AbrirFormSto
    ON SELECTION BAR 174 OF popCadastros DO AbrirFormTAN
    ON SELECTION BAR 175 OF popCadastros DO AbrirFormTbO
    ON SELECTION BAR 176 OF popCadastros DO AbrirFormTbv
    ON SELECTION BAR 177 OF popCadastros DO AbrirFormTCL
    ON SELECTION BAR 178 OF popCadastros DO AbrirFormTfi
    ON SELECTION BAR 179 OF popCadastros DO AbrirFormTgp
    ON SELECTION BAR 180 OF popCadastros DO AbrirFormTme
    ON SELECTION BAR 181 OF popCadastros DO AbrirFormTml
    ON SELECTION BAR 182 OF popCadastros DO AbrirFormTot
    ON SELECTION BAR 183 OF popCadastros DO AbrirFormTpa
    ON SELECTION BAR 184 OF popCadastros DO AbrirFormTpc
    ON SELECTION BAR 185 OF popCadastros DO AbrirFormTPD
    ON SELECTION BAR 186 OF popCadastros DO AbrirFormTpe
    ON SELECTION BAR 187 OF popCadastros DO AbrirFormTPR
    ON SELECTION BAR 188 OF popCadastros DO AbrirFormTpt
    ON SELECTION BAR 189 OF popCadastros DO AbrirFormtra
    ON SELECTION BAR 190 OF popCadastros DO AbrirFormTri
    ON SELECTION BAR 191 OF popCadastros DO AbrirFormUep
    ON SELECTION BAR 192 OF popCadastros DO AbrirFormUfd
    ON SELECTION BAR 193 OF popCadastros DO AbrirFormuni
    ON SELECTION BAR 194 OF popCadastros DO AbrirFormUpd
    ON SELECTION BAR 195 OF popCadastros DO AbrirFormUSA
    ON SELECTION BAR 196 OF popCadastros DO AbrirFormVEN
    ON SELECTION BAR 197 OF popCadastros DO AbrirFormVis
    ON SELECTION BAR 198 OF popCadastros DO AbrirFormsigprcom
    ON SELECTION BAR 199 OF popCadastros DO AbrirFormSigOpDmp
    ON SELECTION BAR 200 OF popCadastros DO AbrirFormsigoplin
    ON SELECTION BAR 201 OF popCadastros DO AbrirFormSigOpMet
    ON SELECTION BAR 202 OF popCadastros DO AbrirFormSigAtAop
    ON SELECTION BAR 203 OF popCadastros DO AbrirFormSigAtCla
    ON SELECTION BAR 204 OF popCadastros DO AbrirFormsigatsac
    ON SELECTION BAR 205 OF popCadastros DO AbrirFormSIGCFMQF
    ON SELECTION BAR 206 OF popCadastros DO AbrirFormSIGFIRLG
    ON SELECTION BAR 207 OF popCadastros DO AbrirFormSIGFITBB
    ON SELECTION BAR 208 OF popCadastros DO AbrirFormSigIdIsc
    ON SELECTION BAR 209 OF popCadastros DO AbrirFormSigIdIsp
    ON SELECTION BAR 210 OF popCadastros DO AbrirFormSigIdIsr
    ON SELECTION BAR 211 OF popCadastros DO AbrirFormSigLcNv2
    ON SELECTION BAR 212 OF popCadastros DO AbrirFormSigLcNv3
    ON SELECTION BAR 213 OF popCadastros DO AbrirFormSigLcNv4
    ON SELECTION BAR 214 OF popCadastros DO AbrirFormSigLcPes
    ON SELECTION BAR 215 OF popCadastros DO AbrirFormSigMdMll

    * Menu Movimentos
    ON PAD padMovimentos OF _MSYSMENU ACTIVATE POPUP popMovimentos

    DEFINE POPUP popMovimentos MARGIN RELATIVE SHADOW COLOR SCHEME 4
    DEFINE BAR 1 OF popMovimentos PROMPT "Movimenta" + CHR(231) + CHR(227) + "o de Estoque/Opera" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Movimenta" + CHR(231) + CHR(227) + "o de Estoque e Opera" + CHR(231) + CHR(245) + "es"
    DEFINE BAR 2 OF popMovimentos PROMPT "\-"
    DEFINE BAR 3 OF popMovimentos PROMPT "Pedidos" ;
           MESSAGE "Lan" + CHR(231) + "amento de Pedidos"
    DEFINE BAR 4 OF popMovimentos PROMPT "Notas Fiscais" ;
           MESSAGE "Lan" + CHR(231) + "amento de Notas Fiscais"
    DEFINE BAR 5 OF popMovimentos PROMPT "\-"
    DEFINE BAR 6 OF popMovimentos PROMPT "Conta Corrente Individual" ;
           MESSAGE "Conta Corrente Individual - Saldos e Hist" + CHR(243) + "rico"
    DEFINE BAR 7 OF popMovimentos PROMPT "Conta Corrente Geral" ;
           MESSAGE "Conta Corrente Geral - Lan" + CHR(231) + "amentos"
    DEFINE BAR 8 OF popMovimentos PROMPT "\-"
    DEFINE BAR 9 OF popMovimentos PROMPT "Separa Industrializa" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Separar/Dividir Ordens de Produ" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 10 OF popMovimentos PROMPT "Reinicia Industrializa" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Reiniciar Ordens de Produ" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 11 OF popMovimentos PROMPT "\-"
    DEFINE BAR 12 OF popMovimentos PROMPT "Muda Cor / Tamanho Etiqueta" ;
           MESSAGE "Altera Cor e Tamanho de Etiquetas"
    DEFINE BAR 13 OF popMovimentos PROMPT "\-"
    DEFINE BAR 14 OF popMovimentos PROMPT "Emiss" + CHR(227) + "o de Cheque" ;
           MESSAGE "Emiss" + CHR(227) + "o de Cheque via impressora serial"
    DEFINE BAR 15 OF popMovimentos PROMPT "\-"
    DEFINE BAR 16 OF popMovimentos PROMPT "Movimenta" + CHR(231) + CHR(227) + "o por Funcion" + CHR(225) + "rio" ;
           MESSAGE "Movimenta" + CHR(231) + CHR(227) + "o por Funcion" + CHR(225) + "rio - Controle de Produ" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 17 OF popMovimentos PROMPT "\-"
    DEFINE BAR 18 OF popMovimentos PROMPT "Pendentes" ;
           MESSAGE "Consulta de Movimenta" + CHR(231) + CHR(245) + "es Pendentes"
    DEFINE BAR 19 OF popMovimentos PROMPT "\-"
    DEFINE BAR 20 OF popMovimentos PROMPT "Altera" + CHR(231) + CHR(227) + "o de Quantidade da O.P." ;
           MESSAGE "Altera quantidades de divis" + CHR(245) + "es de Ordens de Produ" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 21 OF popMovimentos PROMPT "\-"
    DEFINE BAR 22 OF popMovimentos PROMPT "Reajuste de Precifica" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Reajuste de Precifica" + CHR(231) + CHR(227) + "o de Produtos"
    DEFINE BAR 23 OF popMovimentos PROMPT "\-"
    DEFINE BAR 24 OF popMovimentos PROMPT "Rec" + CHR(225) + "lculo de Saldos" ;
           MESSAGE "Rec" + CHR(225) + "lculo de Saldos (Conta Corrente, Estoque, Custo, Compra)"
    DEFINE BAR 25 OF popMovimentos PROMPT "\-"
    DEFINE BAR 26 OF popMovimentos PROMPT "Rec" + CHR(225) + "lculo de Pre" + CHR(231) + "os" ;
           MESSAGE "Rec" + CHR(225) + "lculo de Pre" + CHR(231) + "os de Produtos"
    DEFINE BAR 27 OF popMovimentos PROMPT "\-"
    DEFINE BAR 28 OF popMovimentos PROMPT "C" + CHR(225) + "lculo de Juros" ;
           MESSAGE "Calculadora de juros simples e compostos com vencimentos"
    DEFINE BAR 29 OF popMovimentos PROMPT "\-"
    DEFINE BAR 30 OF popMovimentos PROMPT "Gera" + CHR(231) + CHR(227) + "o CNAB Cobran" + CHR(231) + "a" ;
           MESSAGE "Gera arquivos CNAB de cobran" + CHR(231) + "a para bancos (BB, Itau, Bradesco, Santander)"
    DEFINE BAR 31 OF popMovimentos PROMPT "\-"
    DEFINE BAR 34 OF popMovimentos PROMPT "Capacidade Produtiva" ;
           MESSAGE "Consulta de Capacidade Produtiva por Fase/Data/Processo"

    ON SELECTION BAR 1  OF popMovimentos DO AbrirFormsigmvcab
    ON SELECTION BAR 6  OF popMovimentos DO AbrirFormsigopind
    ON SELECTION BAR 7  OF popMovimentos DO AbrirFormsigmvccr
    ON SELECTION BAR 9  OF popMovimentos DO AbrirFormsigopdivDivisao
    ON SELECTION BAR 10 OF popMovimentos DO AbrirFormsigopdivReinicia
    ON SELECTION BAR 12 OF popMovimentos DO AbrirFormSIGMDETQ
    ON SELECTION BAR 14 OF popMovimentos DO AbrirFormSigReEch
    ON SELECTION BAR 16 OF popMovimentos DO AbrirFormSigPdMpf
    ON SELECTION BAR 18 OF popMovimentos DO AbrirFormSIGPDPNS
    ON SELECTION BAR 20 OF popMovimentos DO AbrirFormSigPrAop
    ON SELECTION BAR 22 OF popMovimentos DO AbrirFormSigPrApr
    ON SELECTION BAR 24 OF popMovimentos DO AbrirFormSigPrCcc
    ON SELECTION BAR 26 OF popMovimentos DO AbrirFormSigPrCcp
    ON SELECTION BAR 28 OF popMovimentos DO AbrirFormSigPrCfn
    ON SELECTION BAR 30 OF popMovimentos DO AbrirFormSIGPRCNB
    DEFINE BAR 35 OF popMovimentos PROMPT "\-"
    DEFINE BAR 36 OF popMovimentos PROMPT "Distribui" + CHR(231) + CHR(227) + "o de Produtos" ;
           MESSAGE "Distribui" + CHR(231) + CHR(227) + "o de Produtos por Lote"

    ON SELECTION BAR 34 OF popMovimentos DO AbrirFormsigprcpd
    ON SELECTION BAR 36 OF popMovimentos DO AbrirFormsigprdis

    DEFINE BAR 37 OF popMovimentos PROMPT "\-"
    DEFINE BAR 38 OF popMovimentos PROMPT "Controle de Movimenta" + CHR(231) + CHR(227) + "o por XML" ;
           MESSAGE "Controle de Movimenta" + CHR(231) + CHR(245) + "es por XML (NF-e, CT-e)"

    ON SELECTION BAR 38 OF popMovimentos DO AbrirFormSigPrCtr

    DEFINE BAR 39 OF popMovimentos PROMPT "Montagem de Descri" + CHR(231) + CHR(227) + "o de Produtos" ;
           MESSAGE "Monta descri" + CHR(231) + CHR(245) + "es de produtos em Portugu" + CHR(234) + "s e Ingl" + CHR(234) + "s"

    ON SELECTION BAR 39 OF popMovimentos DO AbrirFormSigPrDsc

    DEFINE BAR 40 OF popMovimentos PROMPT "\-"
    DEFINE BAR 41 OF popMovimentos PROMPT "Posi" + CHR(231) + CHR(227) + "o Por Movimenta" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Posi" + CHR(231) + CHR(227) + "o por Movimenta" + CHR(231) + CHR(227) + "o - Consulta de SigMvCab"

    ON SELECTION BAR 41 OF popMovimentos DO AbrirFormSigPrEs1

    DEFINE BAR 42 OF popMovimentos PROMPT "\-"
    DEFINE BAR 43 OF popMovimentos PROMPT "An" + CHR(225) + "lise de Produ" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "An" + CHR(225) + "lise de Produ" + CHR(231) + CHR(227) + "o por Movimenta" + CHR(231) + CHR(227) + "o de Funcion" + CHR(225) + "rios"

    ON SELECTION BAR 43 OF popMovimentos DO AbrirFormSigPrFem

    DEFINE BAR 44 OF popMovimentos PROMPT "\-"
    DEFINE BAR 45 OF popMovimentos PROMPT "Impress" + CHR(227) + "o de Etiquetas Selecionadas" ;
           MESSAGE "Impress" + CHR(227) + "o de Etiquetas Selecionadas de Produtos"

    ON SELECTION BAR 45 OF popMovimentos DO AbrirFormSigPrEtq

    DEFINE BAR 46 OF popMovimentos PROMPT "\-"
    DEFINE BAR 47 OF popMovimentos PROMPT "Processamento de O.P." ;
           MESSAGE "Processamento de Ordens de Produ" + CHR(231) + CHR(227) + "o"

    ON SELECTION BAR 47 OF popMovimentos DO AbrirFormSigPrGlo

    DEFINE BAR 48 OF popMovimentos PROMPT "\-"
    DEFINE BAR 49 OF popMovimentos PROMPT "Processamento Global por Tipo" ;
           MESSAGE "Processamento Global por Tipo"

    ON SELECTION BAR 49 OF popMovimentos DO AbrirFormSigPrGloT

    DEFINE BAR 50 OF popMovimentos PROMPT "\-"
    DEFINE BAR 51 OF popMovimentos PROMPT "Pr" + CHR(233) + "via da Globaliza" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Pr" + CHR(233) + "via da Globaliza" + CHR(231) + CHR(227) + "o / Reserva Autom" + CHR(225) + "tica"

    ON SELECTION BAR 51 OF popMovimentos DO AbrirFormSigPrGlx

    DEFINE BAR 52 OF popMovimentos PROMPT "\-"
    DEFINE BAR 53 OF popMovimentos PROMPT "Cota" + CHR(231) + CHR(245) + "es por Opera" + CHR(231) + CHR(245) + "es" ;
           MESSAGE "Edi" + CHR(231) + CHR(227) + "o de Cota" + CHR(231) + CHR(245) + "es por Opera" + CHR(231) + CHR(245) + "es"

    ON SELECTION BAR 53 OF popMovimentos DO AbrirFormSigPrCtc

    DEFINE BAR 54 OF popMovimentos PROMPT "\-"
    DEFINE BAR 55 OF popMovimentos PROMPT "Processamento e Gera" + CHR(231) + CHR(227) + "o de Email" ;
           MESSAGE "Processamento e Gera" + CHR(231) + CHR(227) + "o de Email de Movimenta" + CHR(231) + CHR(245) + "es"

    ON SELECTION BAR 55 OF popMovimentos DO AbrirFormsigprema

    DEFINE BAR 56 OF popMovimentos PROMPT "\-"
    DEFINE BAR 57 OF popMovimentos PROMPT "Impress" + CHR(227) + "o de Etiquetas de Envelopes" ;
           MESSAGE "Impress" + CHR(227) + "o de Etiquetas de Envelopes"

    ON SELECTION BAR 57 OF popMovimentos DO AbrirFormsigprenv

    DEFINE BAR 58 OF popMovimentos PROMPT "\-"
    DEFINE BAR 59 OF popMovimentos PROMPT "Transfer" + CHR(234) + "ncia e Recebimento FTP" ;
           MESSAGE "Transferir e receber arquivos via FTP"

    ON SELECTION BAR 59 OF popMovimentos DO AbrirFormsigprftp

    DEFINE BAR 60 OF popMovimentos PROMPT "\-"
    DEFINE BAR 61 OF popMovimentos PROMPT "Falha x Recupera" + CHR(231) + CHR(227) + "o por M" + CHR(234) + "s" ;
           MESSAGE "Falha x Recupera" + CHR(231) + CHR(227) + "o por M" + CHR(234) + "s - An" + CHR(225) + "lise de SigCdFea"

    ON SELECTION BAR 61 OF popMovimentos DO AbrirFormSigPrGf1

    DEFINE BAR 62 OF popMovimentos PROMPT "\-"
    DEFINE BAR 63 OF popMovimentos PROMPT "Gera" + CHR(231) + CHR(227) + "o de Pedido de Estoque M" + CHR(237) + "nimo" ;
           MESSAGE "Gera pedidos de compra/produ" + CHR(231) + CHR(227) + "o para recompor estoques abaixo do m" + CHR(237) + "nimo"
    ON SELECTION BAR 63 OF popMovimentos DO AbrirFormSigPrGmi

    DEFINE BAR 64 OF popMovimentos PROMPT "\-"
    DEFINE BAR 65 OF popMovimentos PROMPT "Impress" + CHR(227) + "o de Boleto Banc" + CHR(225) + "rio" ;
           MESSAGE "Imprime boleto banc" + CHR(225) + "rio para a parcela selecionada da movimenta" + CHR(231) + CHR(227) + "o"
    ON SELECTION BAR 65 OF popMovimentos DO AbrirFormSigPrIbb

    DEFINE BAR 66 OF popMovimentos PROMPT "\-"
    DEFINE BAR 67 OF popMovimentos PROMPT "Mapa Visual do Sistema" ;
           MESSAGE "Mapa visual com diagrama dos " + CHR(237) + "cones do sistema"

    ON SELECTION BAR 67 OF popMovimentos DO AbrirFormsigprico

    DEFINE BAR 68 OF popMovimentos PROMPT "\-"
    DEFINE BAR 69 OF popMovimentos PROMPT "Integra" + CHR(231) + CHR(227) + "o Cont" + CHR(225) + "bil" ;
           MESSAGE "Processamento de integra" + CHR(231) + CHR(227) + "o cont" + CHR(225) + "bil - gera" + CHR(231) + CHR(227) + "o de arquivos CTPV"

    ON SELECTION BAR 69 OF popMovimentos DO AbrirFormSigPrIct

    DEFINE BAR 70 OF popMovimentos PROMPT "\-"
    DEFINE BAR 71 OF popMovimentos PROMPT "Importa" + CHR(231) + CHR(227) + "o de Planilha" ;
           MESSAGE "Importa" + CHR(231) + CHR(227) + "o de planilha XLS para lista de pre" + CHR(231) + "o, transfer" + CHR(234) + "ncia e pedidos"

    ON SELECTION BAR 71 OF popMovimentos DO AbrirFormsigprila

    DEFINE BAR 72 OF popMovimentos PROMPT "\-"
    DEFINE BAR 73 OF popMovimentos PROMPT "Importa" + CHR(231) + CHR(227) + "o de Imagens de Produtos" ;
           MESSAGE "Importa" + CHR(231) + CHR(227) + "o e exporta" + CHR(231) + CHR(227) + "o de imagens JPG para produtos"

    ON SELECTION BAR 73 OF popMovimentos DO AbrirFormsigprima

    DEFINE BAR 74 OF popMovimentos PROMPT "\-"

    DEFINE BAR 75 OF popMovimentos PROMPT "Importa" + CHR(231) + CHR(227) + "o de Movimenta" + CHR(231) + CHR(227) + "o de Estoque" ;
           MESSAGE "Importa" + CHR(231) + CHR(227) + "o de arquivos TXT de movimenta" + CHR(231) + CHR(227) + "o de estoque"

    ON SELECTION BAR 75 OF popMovimentos DO AbrirFormSIGPRIMP

    DEFINE BAR 76 OF popMovimentos PROMPT "\-"

    DEFINE BAR 77 OF popMovimentos PROMPT "Integra" + CHR(231) + CHR(227) + "o Cont" + CHR(225) + "bil Total" ;
           MESSAGE "Integra" + CHR(231) + CHR(227) + "o total dos movimentos cont" + CHR(225) + "beis por per" + CHR(237) + "odo e empresa"

    ON SELECTION BAR 77 OF popMovimentos DO AbrirFormSigPrItb

    DEFINE BAR 78 OF popMovimentos PROMPT "\-"

    DEFINE BAR 79 OF popMovimentos PROMPT "Muda Conta" ;
           MESSAGE "Altera c" + CHR(243) + "digos de conta em m" + CHR(250) + "ltiplas tabelas conforme cat" + CHR(225) + "logo ArqDBF"

    ON SELECTION BAR 79 OF popMovimentos DO AbrirFormSigPrMdc

    DEFINE BAR 80 OF popMovimentos PROMPT "\-"

    DEFINE BAR 81 OF popMovimentos PROMPT "Substitui" + CHR(231) + CHR(227) + "o de Refer" + CHR(234) + "ncias de Produtos" ;
           MESSAGE "Substitui" + CHR(231) + CHR(227) + "o de refer" + CHR(234) + "ncias de c" + CHR(243) + "digos de produtos em m" + CHR(250) + "ltiplas tabelas"

    ON SELECTION BAR 81 OF popMovimentos DO AbrirFormsigprmdp

    DEFINE BAR 82 OF popMovimentos PROMPT "\-"

    DEFINE BAR 83 OF popMovimentos PROMPT "Integra" + CHR(231) + CHR(227) + "o SIS E-Commerce" ;
           MESSAGE "Integra" + CHR(231) + CHR(227) + "o com loja virtual SIS: importa pedidos XML e exporta estoque"

    ON SELECTION BAR 83 OF popMovimentos DO AbrirFormSIGPRMEI

    DEFINE BAR 84 OF popMovimentos PROMPT "\-"

    DEFINE BAR 85 OF popMovimentos PROMPT "Unifica" + CHR(231) + CHR(227) + "o de Mala Direta" ;
           MESSAGE "Unifica" + CHR(231) + CHR(227) + "o de Malas Diretas - elimina duplicatas e combina destinat" + CHR(225) + "rios"

    ON SELECTION BAR 85 OF popMovimentos DO AbrirFormSigPrMlu

    DEFINE BAR 86 OF popMovimentos PROMPT "\-"
    DEFINE BAR 87 OF popMovimentos PROMPT "Processamento de NF-e" ;
           MESSAGE "Processamento e Envio de Notas Fiscais Eletr" + CHR(244) + "nicas (NF-e) para a SEFAZ"

    ON SELECTION BAR 87 OF popMovimentos DO AbrirFormsigprnfe

    DEFINE BAR 88 OF popMovimentos PROMPT "\-"
    DEFINE BAR 89 OF popMovimentos PROMPT "Integra" + CHR(231) + CHR(227) + "o de NF-e Municipal" ;
           MESSAGE "Integra" + CHR(231) + CHR(227) + "o e Gera" + CHR(231) + CHR(227) + "o de Arquivo de NFS-e Municipal"

    ON SELECTION BAR 89 OF popMovimentos DO AbrirFormSIGPRNSE

    DEFINE BAR 90 OF popMovimentos PROMPT "\-"
    DEFINE BAR 91 OF popMovimentos PROMPT "Sele" + CHR(231) + CHR(227) + "o de Transa" + CHR(231) + CHR(227) + "o TEF" ;
           MESSAGE "Sele" + CHR(231) + CHR(227) + "o e Gerenciamento de Transa" + CHR(231) + CHR(245) + "es TEF"

    ON SELECTION BAR 91 OF popMovimentos DO AbrirFormsigproef

    DEFINE BAR 92 OF popMovimentos PROMPT "\-"
    DEFINE BAR 93 OF popMovimentos PROMPT "Prioriza" + CHR(231) + CHR(227) + "o de Opera" + CHR(231) + CHR(245) + "es para PCP" ;
           MESSAGE "Prioriza" + CHR(231) + CHR(227) + "o de Opera" + CHR(231) + CHR(245) + "es para Planejamento de Produ" + CHR(231) + CHR(227) + "o"

    ON SELECTION BAR 93 OF popMovimentos DO AbrirFormSigPrPcp

    DEFINE BAR 94 OF popMovimentos PROMPT "\-"
    DEFINE BAR 95 OF popMovimentos PROMPT "Altera" + CHR(231) + CHR(227) + "o de Pre" + CHR(231) + "os" ;
           MESSAGE "Cadastro e consulta de altera" + CHR(231) + CHR(245) + "es de pre" + CHR(231) + "os de produtos"
    ON SELECTION BAR 95 OF popMovimentos DO AbrirFormsigprpre

    DEFINE BAR 96 OF popMovimentos PROMPT "\-"
    DEFINE BAR 97 OF popMovimentos PROMPT "Rec" + CHR(225) + "lculo de Custos de Produto" ;
           MESSAGE "Processa fila de rec" + CHR(225) + "lculo de custos de produto (SigOpClC)"
    ON SELECTION BAR 97 OF popMovimentos DO AbrirFormsigprrcu

    DEFINE BAR 98 OF popMovimentos PROMPT "\-"
    DEFINE BAR 99 OF popMovimentos PROMPT "Retorno de Estoque/Etiquetas" ;
           MESSAGE "Retorno de Estoque / Etiquetas (SIGPRRET)"
    ON SELECTION BAR 99 OF popMovimentos DO AbrirFormSigPrRet

    DEFINE BAR 100 OF popMovimentos PROMPT "\-"
    DEFINE BAR 101 OF popMovimentos PROMPT "Rec" + CHR(225) + "lculo de Saldos CC (Fila)" ;
           MESSAGE "Reprocessa saldos da fila de opera" + CHR(231) + CHR(245) + "es pendentes (SigOpCls)"
    ON SELECTION BAR 101 OF popMovimentos DO AbrirFormSigPrRss

    DEFINE BAR 102 OF popMovimentos PROMPT "\-"
    DEFINE BAR 103 OF popMovimentos PROMPT "Rela" + CHR(231) + CHR(227) + "o de Produtos" ;
           MESSAGE "Di" + CHR(225) + "logo de sele" + CHR(231) + CHR(227) + "o de produtos para transmiss" + CHR(227) + "o ECF (SIGPRTRF)"
    ON SELECTION BAR 103 OF popMovimentos DO AbrirFormSIGPRTRF

    DEFINE BAR 104 OF popMovimentos PROMPT "\-"
    DEFINE BAR 105 OF popMovimentos PROMPT "Importa" + CHR(231) + CHR(227) + "o de SKUs (VTX)" ;
           MESSAGE "Importa" + CHR(231) + CHR(227) + "o de planilha Excel para atualiza" + CHR(231) + CHR(227) + "o de SKUs VTEX (SIGPRVTX)"
    ON SELECTION BAR 105 OF popMovimentos DO AbrirFormSIGPRVTX

    DEFINE BAR 106 OF popMovimentos PROMPT "\-"
    DEFINE BAR 107 OF popMovimentos PROMPT "Corre" + CHR(231) + CHR(227) + "o de Notas Fiscais" ;
           MESSAGE "Corre" + CHR(231) + CHR(227) + "o de Notas Fiscais - Ajuste de campos de NF lan" + CHR(231) + "adas"
    ON SELECTION BAR 107 OF popMovimentos DO AbrirFormCNF

    DEFINE BAR 108 OF popMovimentos PROMPT "\-"
    DEFINE BAR 109 OF popMovimentos PROMPT "Desmontagem de Produtos" ;
           MESSAGE "Desmontagem de Produtos - Desmontar produto em componentes"

    ON SELECTION BAR 109 OF popMovimentos DO AbrirFormDmo

    DEFINE BAR 110 OF popMovimentos PROMPT "\-"
    DEFINE BAR 111 OF popMovimentos PROMPT "Gera" + CHR(231) + CHR(227) + "o de Grupos" ;
           MESSAGE "Gera" + CHR(231) + CHR(227) + "o de Grupos de Acesso (SigCdGrA)"

    ON SELECTION BAR 111 OF popMovimentos DO AbrirFormGr1

    DEFINE BAR 112 OF popMovimentos PROMPT "\-"
    DEFINE BAR 113 OF popMovimentos PROMPT "Duplica" + CHR(231) + CHR(227) + "o dos Tipo de Tributa" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Duplica" + CHR(231) + CHR(227) + "o dos Tipo de Tributa" + CHR(231) + CHR(227) + "o (SigPrTri)"

    ON SELECTION BAR 113 OF popMovimentos DO AbrirFormICD

    DEFINE BAR 114 OF popMovimentos PROMPT "\-"
    DEFINE BAR 115 OF popMovimentos PROMPT CHR(205) + "cones de Acesso" ;
           MESSAGE "Configura" + CHR(231) + CHR(227) + "o de " + CHR(237) + "cones dos programas de acesso"

    ON SELECTION BAR 115 OF popMovimentos DO AbrirFormICN

    DEFINE BAR 116 OF popMovimentos PROMPT "\-"
    DEFINE BAR 117 OF popMovimentos PROMPT "Romaneio XML" ;
           MESSAGE "Cadastro de Romaneio XML"

    ON SELECTION BAR 117 OF popMovimentos DO AbrirFormROM

    DEFINE BAR 118 OF popMovimentos PROMPT "\-"
    DEFINE BAR 119 OF popMovimentos PROMPT "Romaneio Recebimento XML" ;
           MESSAGE "Cadastro de Romaneio Recebimento XML"

    ON SELECTION BAR 119 OF popMovimentos DO AbrirFormROMRecebimento

    DEFINE BAR 120 OF popMovimentos PROMPT "\-"
    DEFINE BAR 121 OF popMovimentos PROMPT "Etiquetas de Sedex" ;
           MESSAGE "Gera" + CHR(231) + CHR(227) + "o e Controle de Etiquetas de Sedex (SigCdSed)"

    ON SELECTION BAR 121 OF popMovimentos DO AbrirFormSed

    DEFINE BAR 122 OF popMovimentos PROMPT "\-"
    DEFINE BAR 123 OF popMovimentos PROMPT "Tabelas de Refer" + CHR(234) + "ncia" ;
           MESSAGE "Relat" + CHR(243) + "rio de Tabelas de Refer" + CHR(234) + "ncia (SigCdTbi)"

    ON SELECTION BAR 123 OF popMovimentos DO AbrirFormTBI

    DEFINE BAR 124 OF popMovimentos PROMPT "\-"
    DEFINE BAR 125 OF popMovimentos PROMPT "Tipos de Transporte Autom" + CHR(225) + "tico" ;
           MESSAGE "Cadastro de Tipos de Transporte Autom" + CHR(225) + "tico por Empresa (SigPrTra)"

    ON SELECTION BAR 125 OF popMovimentos DO AbrirFormTPG

    DEFINE BAR 126 OF popMovimentos PROMPT "\-"
    DEFINE BAR 127 OF popMovimentos PROMPT "V" + CHR(237) + "nculo Cliente x Vendedor" ;
           MESSAGE "Cadastro de V" + CHR(237) + "nculo entre Cliente e Vendedor Respons" + CHR(225) + "vel (SigCdVca)"

    DEFINE BAR 128 OF popMovimentos PROMPT "\-"
    DEFINE BAR 129 OF popMovimentos PROMPT "Processamento de Lan" + CHR(231) + "amentos de Centro de Custos" ;
           MESSAGE "Processamento para o Lan" + CHR(231) + "amentos de Centro de Custos n" + CHR(227) + "o lan" + CHR(231) + "ados (SigMvCcr)"

    ON SELECTION BAR 127 OF popMovimentos DO AbrirFormVca
    ON SELECTION BAR 129 OF popMovimentos DO AbrirFormSIGMVCMV

    DEFINE BAR 130 OF popMovimentos PROMPT "\-"
    DEFINE BAR 131 OF popMovimentos PROMPT "Cota" + CHR(231) + CHR(227) + "o de Compras" ;
           MESSAGE "Cota" + CHR(231) + CHR(227) + "o de Compras - Fornecedores, Produtos e Gera" + CHR(231) + CHR(227) + "o de Pedidos (SigMvCot)"

    ON SELECTION BAR 131 OF popMovimentos DO AbrirFormsigmvcot

    DEFINE BAR 132 OF popMovimentos PROMPT "\-"
    DEFINE BAR 133 OF popMovimentos PROMPT "Distribui" + CHR(231) + CHR(227) + "o por Movimenta" + CHR(231) + CHR(227) + "o de Produtos" ;
           MESSAGE "Distribui" + CHR(231) + CHR(227) + "o por Movimenta" + CHR(231) + CHR(227) + "o de Produtos (SigPrDis)"

    ON SELECTION BAR 133 OF popMovimentos DO AbrirFormsigmvdis

    DEFINE BAR 134 OF popMovimentos PROMPT "\-"
    DEFINE BAR 135 OF popMovimentos PROMPT "Caixa" ;
           MESSAGE "Caixa - Frente de Loja / PDV (SigMvIts)"

    ON SELECTION BAR 135 OF popMovimentos DO AbrirFormsigmvits

    DEFINE BAR 136 OF popMovimentos PROMPT "\-"
    DEFINE BAR 137 OF popMovimentos PROMPT "Acompanhamento Operacional" ;
           MESSAGE "Acompanhamento Operacional - Consulta em " + CHR(225) + "rvore do hist" + CHR(243) + "rico de Movimenta" + CHR(231) + CHR(227) + "o (SigMvMvt)"

    ON SELECTION BAR 137 OF popMovimentos DO AbrirFormSIGMVMVT

    DEFINE BAR 138 OF popMovimentos PROMPT "\-"
    DEFINE BAR 139 OF popMovimentos PROMPT "T" + CHR(237) + "tulos Gerados - Processamento CMV" ;
           MESSAGE "T" + CHR(237) + "tulos Gerados - Processamento CMV - Consulta os t" + CHR(237) + "tulos financeiros gerados pelo processamento de CMV (SigMvCcr)"

    ON SELECTION BAR 139 OF popMovimentos DO AbrirFormSIGMVTI2

    DEFINE BAR 140 OF popMovimentos PROMPT "\-"
    DEFINE BAR 141 OF popMovimentos PROMPT "Sele" + CHR(231) + CHR(227) + "o de Vendedores" ;
           MESSAGE "Sele" + CHR(231) + CHR(227) + "o de Vendedores para Movimenta" + CHR(231) + CHR(227) + "o (SigMvVde)"

    ON SELECTION BAR 141 OF popMovimentos DO AbrirFormSigMvVde

    DEFINE BAR 142 OF popMovimentos PROMPT "\-"
    DEFINE BAR 143 OF popMovimentos PROMPT "Consulta e Cancelamento de Cheques" ;
           MESSAGE "Consulta e Cancelamento de Cheques Emitidos (SigCqChi)"

    ON SELECTION BAR 143 OF popMovimentos DO AbrirFormSigPrChr

    DEFINE BAR 144 OF popMovimentos PROMPT "\-"
    DEFINE BAR 145 OF popMovimentos PROMPT "Impress" + CHR(227) + "o de Boleto Banc" + CHR(225) + "rio" ;
           MESSAGE "Impress" + CHR(227) + "o de Boleto Banc" + CHR(225) + "rio (SigCnFBl)"

    ON SELECTION BAR 145 OF popMovimentos DO AbrirFormSIGPRIBL

    DEFINE BAR 146 OF popMovimentos PROMPT "\-"
    DEFINE BAR 147 OF popMovimentos PROMPT "Administra" + CHR(231) + CHR(227) + "o do TEF" ;
           MESSAGE "Administra" + CHR(231) + CHR(227) + "o do TEF (SigFiTef / SigFiNfs / SigFiMpF)"

    ON SELECTION BAR 147 OF popMovimentos DO AbrirFormsigprtef

    DEFINE BAR 148 OF popMovimentos PROMPT "\-"
    DEFINE BAR 149 OF popMovimentos PROMPT "Pesquisa de Saldos por Funcion" + CHR(225) + "rio" ;
           MESSAGE "Pesquisa de Saldos de Material por Funcion" + CHR(225) + "rio/Fase"

    ON SELECTION BAR 149 OF popMovimentos DO AbrirFormSIGOPCFE

    DEFINE BAR 150 OF popMovimentos PROMPT "\-"
    DEFINE BAR 151 OF popMovimentos PROMPT "Pesquisa Global de C" + CHR(243) + "digo de Barras" ;
           MESSAGE "Pesquisa Global de C" + CHR(243) + "digo de Barras - Hist" + CHR(243) + "rico, Movimento e Devolu" + CHR(231) + CHR(227) + "o"

    ON SELECTION BAR 151 OF popMovimentos DO AbrirFormsigopcgb

    DEFINE BAR 152 OF popMovimentos PROMPT "\-"
    DEFINE BAR 153 OF popMovimentos PROMPT "Consulta Gen" + CHR(233) + "rica de Compras" ;
           MESSAGE "Consulta Gen" + CHR(233) + "rica de Compras - Saldo, Hist" + CHR(243) + "rico, Movimenta" + CHR(231) + CHR(227) + "o, Estoque, Pend" + CHR(234) + "ncias e Consertos do fornecedor"

    ON SELECTION BAR 153 OF popMovimentos DO AbrirFormsigopcgc

    DEFINE BAR 154 OF popMovimentos PROMPT "\-"
    DEFINE BAR 155 OF popMovimentos PROMPT "Consulta Global Financeira" ;
           MESSAGE "Consulta Global Financeira - Consulta de t" + CHR(237) + "tulos financeiros (SigMvCcr/SigCdPit) por grupo/conta, per" + CHR(237) + "odo, moeda e situa" + CHR(231) + CHR(227) + "o de pagamento"

    ON SELECTION BAR 155 OF popMovimentos DO AbrirFormSIGOPCGF

    DEFINE BAR 156 OF popMovimentos PROMPT "\-"
    DEFINE BAR 157 OF popMovimentos PROMPT "Hist" + CHR(243) + "rico de Locais" ;
           MESSAGE "Hist" + CHR(243) + "rico de Locais - Consulta o hist" + CHR(243) + "rico de mudan" + CHR(231) + "a de local de um c" + CHR(243) + "digo de barras"

    ON SELECTION BAR 157 OF popMovimentos DO AbrirFormSigOpCgl

    DEFINE BAR 158 OF popMovimentos PROMPT "\-"
    DEFINE BAR 159 OF popMovimentos PROMPT "Pesquisa Global de Rastreabilidade" ;
           MESSAGE "Pesquisa Global de Rastreabilidade - localiza produtos por N" + CHR(250) + "mero de Opera" + CHR(231) + CHR(227) + "o, Envelope ou Pedido (SigOpPic/SigPdMvf)"

    ON SELECTION BAR 159 OF popMovimentos DO AbrirFormSigOpCgr

    DEFINE BAR 160 OF popMovimentos PROMPT "\-"
    DEFINE BAR 161 OF popMovimentos PROMPT "Pesquisa Global de Vendas" ;
           MESSAGE "Pesquisa Global de Vendas - saldo, cheques, cart" + CHR(245) + "es, estoque e hist" + CHR(243) + "rico de conta por Conta/CPF (SIGOPCGV)"

    ON SELECTION BAR 161 OF popMovimentos DO AbrirFormsigopcgv

    DEFINE BAR 162 OF popMovimentos PROMPT "\-"
    DEFINE BAR 163 OF popMovimentos PROMPT "Hist" + CHR(243) + "rico de Cheques" ;
           MESSAGE "Hist" + CHR(243) + "rico de Cheques por Conta/CPF - vencimento, movimenta" + CHR(231) + CHR(227) + "o e prorroga" + CHR(231) + CHR(245) + "es (SIGOPCHI)"

    ON SELECTION BAR 163 OF popMovimentos DO AbrirFormSigOpChi

    DEFINE BAR 164 OF popMovimentos PROMPT "\-"
    DEFINE BAR 165 OF popMovimentos PROMPT "Captura de Imagens" ;
           MESSAGE "Captura/Visualiza" + CHR(231) + CHR(227) + "o de Imagens de Produtos por Periodo/Grupo/Produto/Linha (SIGOPIMG)"

    ON SELECTION BAR 165 OF popMovimentos DO AbrirFormSigOpImg

    DEFINE BAR 166 OF popMovimentos PROMPT "\-"
    DEFINE BAR 167 OF popMovimentos PROMPT "An" + CHR(225) + "lise de OP/Envelopes" ;
           MESSAGE "Consulta em " + CHR(225) + "rvore das movimenta" + CHR(231) + CHR(245) + "es de uma O.P. ou de um Envelope (SIGOPNOP)"

    ON SELECTION BAR 167 OF popMovimentos DO AbrirFormSIGOPNOP

    DEFINE BAR 168 OF popMovimentos PROMPT "\-"
    DEFINE BAR 169 OF popMovimentos PROMPT "Atendimento Picking" ;
           MESSAGE "Consulta dos itens movimentados no per" + CHR(237) + "odo por empresa/tipo de opera" + CHR(231) + CHR(227) + "o e grupo de produto (SIGOPPCK)"

    ON SELECTION BAR 169 OF popMovimentos DO AbrirFormSigOpPck

    DEFINE BAR 170 OF popMovimentos PROMPT "\-"
    DEFINE BAR 171 OF popMovimentos PROMPT "Pend" + CHR(234) + "ncias Em Subn" + CHR(237) + "veis" ;
           MESSAGE "Worklist de movimenta" + CHR(231) + CHR(245) + "es pendentes de baixa em subn" + CHR(237) + "vel - Aprovar/Reprovar/Cancelar (SIGOPPEN)"

    ON SELECTION BAR 171 OF popMovimentos DO AbrirFormSIGOPPEN

    DEFINE BAR 172 OF popMovimentos PROMPT "\-"
    DEFINE BAR 173 OF popMovimentos PROMPT "Transfer" + CHR(234) + "ncia Entre Locais" ;
           MESSAGE "Copia movimenta" + CHR(231) + CHR(245) + "es de uma empresa/opera" + CHR(231) + CHR(227) + "o de origem para a de destino conforme o Processo de C" + CHR(243) + "pia (SIGOPPOP)"

    ON SELECTION BAR 173 OF popMovimentos DO AbrirFormsigoppop

    DEFINE BAR 174 OF popMovimentos PROMPT "\-"
    DEFINE BAR 175 OF popMovimentos PROMPT "Lan" + CHR(231) + "amentos de Rebates" ;
           MESSAGE "Integra as vendas com desconto ELO/OuroCard: gera a movimenta" + CHR(231) + CHR(227) + "o, os itens, as parcelas e os lan" + CHR(231) + "amentos de conta corrente por Empresa/Dia/M" + CHR(234) + "s (SIGOPRBT)"

    ON SELECTION BAR 175 OF popMovimentos DO AbrirFormsigoprbt

    DEFINE BAR 176 OF popMovimentos PROMPT "\-"
    DEFINE BAR 177 OF popMovimentos PROMPT "Integra" + CHR(231) + CHR(227) + "o Aparelho SAT" ;
           MESSAGE "Associa a assinatura do AC e processa as requisi" + CHR(231) + CHR(245) + "es de venda/cancelamento do PDV junto ao equipamento SAT-CF-e (SIGOPSAT)"

    ON SELECTION BAR 177 OF popMovimentos DO AbrirFormsigopsat

    DEFINE BAR 178 OF popMovimentos PROMPT "\-"
    DEFINE BAR 179 OF popMovimentos PROMPT "Gera" + CHR(231) + CHR(227) + "o de Arquivos de Vendas" ;
           MESSAGE "Seleciona opera" + CHR(231) + CHR(245) + "es de venda por per" + CHR(237) + "odo/empresa/adquirente e gera arquivo de concilia" + CHR(231) + CHR(227) + "o (SIGOPVDA)"

    ON SELECTION BAR 179 OF popMovimentos DO AbrirFormSigOpVda

    DEFINE BAR 180 OF popMovimentos PROMPT "\-"
    DEFINE BAR 181 OF popMovimentos PROMPT "Pesquisa Detalhada" ;
           MESSAGE "Pesquisa detalhada de vendas por per" + CHR(237) + "odo/moeda/grupo de venda/subgrupo, com totais por Empresa e por Vendedora (SIGOPVDI)"

    ON SELECTION BAR 181 OF popMovimentos DO AbrirFormSigOpVdi

    DEFINE BAR 182 OF popMovimentos PROMPT "\-"
    DEFINE BAR 183 OF popMovimentos PROMPT "Administra" + CHR(231) + CHR(227) + "o da Impressora Fiscal" ;
           MESSAGE "Leitura X, Redu" + CHR(231) + CHR(227) + "o Z, status da ECF, rodap" + CHR(233) + " do cupom, gaveta, cheque e transa" + CHR(231) + CHR(245) + "es TEF efetuadas (SIGMEFIS)"

    ON SELECTION BAR 183 OF popMovimentos DO AbrirFormsigmefis

    DEFINE BAR 184 OF popMovimentos PROMPT "\-"
    DEFINE BAR 185 OF popMovimentos PROMPT "Confer" + CHR(234) + "ncia de Encerramento" ;
           MESSAGE "Confer" + CHR(234) + "ncia de Encerramento - Baixa de Etiquetas por Leitura de C" + CHR(243) + "digo de Barras"

    ON SELECTION BAR 185 OF popMovimentos DO AbrirFormSigIdVfn

    DEFINE BAR 215 OF popMovimentos PROMPT "\-"
    DEFINE BAR 216 OF popMovimentos PROMPT "Muda Empresa de Destino" ;
           MESSAGE "Altera a Empresa de Destino de um movimento (SigMvCab) ja lancado e registra o log da altera" + CHR(231) + CHR(227) + "o (SIGMDEMP)"

    ON SELECTION BAR 216 OF popMovimentos DO AbrirFormSigmdemp

    DEFINE BAR 217 OF popMovimentos PROMPT "\-"
    DEFINE BAR 218 OF popMovimentos PROMPT "Muda Valor" ;
           MESSAGE "Altera o Valor de um movimento (SigMvCab/SigMvItp/SigMvPar) ja lancado e registra o log da altera" + CHR(231) + CHR(227) + "o (SIGMDVLR)"

    ON SELECTION BAR 218 OF popMovimentos DO AbrirFormSIGMDVLR

    DEFINE BAR 219 OF popMovimentos PROMPT "\-"
    DEFINE BAR 220 OF popMovimentos PROMPT "Muda Vendedor" ;
           MESSAGE "Altera o Vendedor de um movimento (SigMvCab) ja lancado e registra o log da altera" + CHR(231) + CHR(227) + "o (SIGMDVND)"

    ON SELECTION BAR 220 OF popMovimentos DO AbrirFormSIGMDVND

    DEFINE BAR 221 OF popMovimentos PROMPT "\-"
    DEFINE BAR 222 OF popMovimentos PROMPT "Executa Processos NFCe" ;
           MESSAGE "Reenvia ao SEFAZ os documentos NFC-e emitidos em conting" + CHR(234) + "ncia offline (*.CTG do diret" + CHR(243) + "rio fiscal), via DarumaFramework (SIGPRRSS)"

    ON SELECTION BAR 222 OF popMovimentos DO AbrirFormSigNfcCt

    * Menu Relatorios
    ON PAD padRelatorios OF _MSYSMENU ACTIVATE POPUP popRelatorios

    DEFINE POPUP popRelatorios MARGIN RELATIVE SHADOW COLOR SCHEME 4
    DEFINE BAR 1 OF popRelatorios PROMPT "Plano de Contas" ;
           MESSAGE "Relat" + CHR(243) + "rio do Plano de Contas"
    DEFINE BAR 2 OF popRelatorios PROMPT "\-"
    DEFINE BAR 3 OF popRelatorios PROMPT "Clientes" ;
           MESSAGE "Relat" + CHR(243) + "rio de Clientes"
    DEFINE BAR 4 OF popRelatorios PROMPT "Produtos" ;
           MESSAGE "Relat" + CHR(243) + "rio de Produtos"
    DEFINE BAR 5 OF popRelatorios PROMPT "Pedidos" ;
           MESSAGE "Relat" + CHR(243) + "rio de Pedidos"
    DEFINE BAR 6 OF popRelatorios PROMPT "\-"
    DEFINE BAR 7 OF popRelatorios PROMPT "Etiquetas/Relat" + CHR(243) + "rios de Produ" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Impress" + CHR(227) + "o de Etiquetas e Relat" + CHR(243) + "rios de Produ" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 8 OF popRelatorios PROMPT "\-"
    DEFINE BAR 9 OF popRelatorios PROMPT "Anal" + CHR(237) + "tico de Atendimentos" ;
           MESSAGE "Relat" + CHR(243) + "rio Anal" + CHR(237) + "tico de Atendimentos / Pend" + CHR(234) + "ncias"
    DEFINE BAR 10 OF popRelatorios PROMPT "\-"
    DEFINE BAR 11 OF popRelatorios PROMPT "Tipos de Autoriza" + CHR(231) + CHR(245) + "es de Produ" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Relat" + CHR(243) + "rio de Tipos de Autoriza" + CHR(231) + CHR(245) + "es de Produ" + CHR(231) + CHR(227) + "o"

    DEFINE BAR 12 OF popRelatorios PROMPT "\-"
    DEFINE BAR 13 OF popRelatorios PROMPT "Posi" + CHR(231) + CHR(227) + "o de Estoque" ;
           MESSAGE "Relat" + CHR(243) + "rio de Posi" + CHR(231) + CHR(227) + "o de Estoque"
    DEFINE BAR 14 OF popRelatorios PROMPT "\-"
    DEFINE BAR 15 OF popRelatorios PROMPT "Visitas" ;
           MESSAGE "Relat" + CHR(243) + "rio de Visitas"
    DEFINE BAR 16 OF popRelatorios PROMPT "\-"
    DEFINE BAR 17 OF popRelatorios PROMPT "Total Por Opera" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Relat" + CHR(243) + "rio Total Por Opera" + CHR(231) + CHR(227) + "o"

    DEFINE BAR 18 OF popRelatorios PROMPT "\-"
    DEFINE BAR 19 OF popRelatorios PROMPT "Log de Acessos" ;
           MESSAGE "Relat" + CHR(243) + "rio do Log de Altera" + CHR(231) + CHR(227) + "o de Acessos"
    DEFINE BAR 20 OF popRelatorios PROMPT "\-"
    DEFINE BAR 21 OF popRelatorios PROMPT "Descontos/Acr" + CHR(233) + "scimos" ;
           MESSAGE "Relat" + CHR(243) + "rio de Apura" + CHR(231) + CHR(227) + "o de Descontos/Acr" + CHR(233) + "scimos"
    DEFINE BAR 22 OF popRelatorios PROMPT "\-"
    DEFINE BAR 23 OF popRelatorios PROMPT "An" + CHR(225) + "lise de Estoque por Grande Grupo" ;
           MESSAGE "Relat" + CHR(243) + "rio de An" + CHR(225) + "lise de Estoque por Grande Grupo"
    DEFINE BAR 24 OF popRelatorios PROMPT "\-"
    DEFINE BAR 25 OF popRelatorios PROMPT "Acompanhamento Por Grupo de Venda" ;
           MESSAGE "Relat" + CHR(243) + "rio de Acompanhamento Por Grupo de Venda"
    DEFINE BAR 26 OF popRelatorios PROMPT "\-"
    DEFINE BAR 27 OF popRelatorios PROMPT "An" + CHR(225) + "lise Entre Invent" + CHR(225) + "rios" ;
           MESSAGE "Relat" + CHR(243) + "rio de An" + CHR(225) + "lise Entre Invent" + CHR(225) + "rios"
    DEFINE BAR 28 OF popRelatorios PROMPT "\-"
    DEFINE BAR 29 OF popRelatorios PROMPT "Aniversariantes" ;
           MESSAGE "Relat" + CHR(243) + "rio de Aniversariantes"
    DEFINE BAR 30 OF popRelatorios PROMPT "\-"
    DEFINE BAR 31 OF popRelatorios PROMPT "Resultados" ;
           MESSAGE "Relat" + CHR(243) + "rio de Resultados"
    DEFINE BAR 32 OF popRelatorios PROMPT "\-"
    DEFINE BAR 33 OF popRelatorios PROMPT "An" + CHR(225) + "lise a Pagar / Receber" ;
           MESSAGE "Relat" + CHR(243) + "rio de An" + CHR(225) + "lise a Pagar / Receber"
    DEFINE BAR 34 OF popRelatorios PROMPT "\-"
    DEFINE BAR 35 OF popRelatorios PROMPT "Altera" + CHR(231) + CHR(245) + "es de Produtos" ;
           MESSAGE "Relat" + CHR(243) + "rio de Altera" + CHR(231) + CHR(245) + "es de Produtos"
    DEFINE BAR 36 OF popRelatorios PROMPT "\-"
    DEFINE BAR 37 OF popRelatorios PROMPT "An" + CHR(225) + "lise por Tipo de Material" ;
           MESSAGE "Relat" + CHR(243) + "rio de An" + CHR(225) + "lise por Tipo de Material"
    DEFINE BAR 38 OF popRelatorios PROMPT "\-"
    DEFINE BAR 39 OF popRelatorios PROMPT "An" + CHR(225) + "lise de Estoque por Tipo de Opera" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Relat" + CHR(243) + "rio de An" + CHR(225) + "lise de Estoque por Tipo de Opera" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 40 OF popRelatorios PROMPT "\-"
    DEFINE BAR 41 OF popRelatorios PROMPT "Balan" + CHR(231) + "o" ;
           MESSAGE "Relat" + CHR(243) + "rio de Balan" + CHR(231) + "o"
    DEFINE BAR 42 OF popRelatorios PROMPT "\-"
    DEFINE BAR 43 OF popRelatorios PROMPT "Gen" + CHR(233) + "rico de Compras" ;
           MESSAGE "Relat" + CHR(243) + "rio Gen" + CHR(233) + "rico de Compras"
    DEFINE BAR 44 OF popRelatorios PROMPT "\-"
    DEFINE BAR 45 OF popRelatorios PROMPT "Composi" + CHR(231) + CHR(227) + "o de Produtos" ;
           MESSAGE "Relat" + CHR(243) + "rio de Composi" + CHR(231) + CHR(227) + "o de Produtos"
    DEFINE BAR 46 OF popRelatorios PROMPT "\-"
    DEFINE BAR 47 OF popRelatorios PROMPT "Cheques" ;
           MESSAGE "Relat" + CHR(243) + "rio de Cheques"
    DEFINE BAR 48 OF popRelatorios PROMPT "\-"
    DEFINE BAR 49 OF popRelatorios PROMPT "Cheques Pendentes" ;
           MESSAGE "Relat" + CHR(243) + "rio de Cheques Pendentes"
    DEFINE BAR 50 OF popRelatorios PROMPT "\-"
    DEFINE BAR 51 OF popRelatorios PROMPT "Mapa de Comiss" + CHR(227) + "o Por Vendedor" ;
           MESSAGE "Relat" + CHR(243) + "rio de Mapa de Comiss" + CHR(227) + "o Por Vendedor"
    DEFINE BAR 52 OF popRelatorios PROMPT "\-"
    DEFINE BAR 53 OF popRelatorios PROMPT "Listagem de Composi" + CHR(231) + CHR(227) + "o Por Movimenta" + CHR(231) + CHR(227) + "o/OP" ;
           MESSAGE "Listagem de Composi" + CHR(231) + CHR(227) + "o Por Movimenta" + CHR(231) + CHR(227) + "o/OP"
    DEFINE BAR 54 OF popRelatorios PROMPT "\-"
    DEFINE BAR 55 OF popRelatorios PROMPT "CMV - Custo M" + CHR(233) + "dio de Venda" ;
           MESSAGE "Relat" + CHR(243) + "rio de CMV - Custo M" + CHR(233) + "dio de Venda"
    DEFINE BAR 56 OF popRelatorios PROMPT "\-"
    DEFINE BAR 57 OF popRelatorios PROMPT "Posi" + CHR(231) + CHR(227) + ;
           "o de Lan" + CHR(231) + "amentos N" + CHR(227) + "o Conciliados" ;
           MESSAGE "Relat" + CHR(243) + "rio de Posi" + CHR(231) + CHR(227) + ;
                   "o de Lan" + CHR(231) + "amentos N" + CHR(227) + "o Conciliados"
    DEFINE BAR 58 OF popRelatorios PROMPT "\-"
    DEFINE BAR 59 OF popRelatorios PROMPT "Contagem por Localiza" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Relat" + CHR(243) + "rio de Contagem por Localiza" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 60 OF popRelatorios PROMPT "\-"
    DEFINE BAR 61 OF popRelatorios PROMPT "Comiss" + CHR(227) + "o por Grupo de Produto" ;
           MESSAGE "Relat" + CHR(243) + "rio de Comiss" + CHR(227) + "o por Grupo de Produto"
    DEFINE BAR 62 OF popRelatorios PROMPT "\-"
    DEFINE BAR 63 OF popRelatorios PROMPT "Comiss" + CHR(227) + "o" ;
           MESSAGE "Relat" + CHR(243) + "rio de Comiss" + CHR(227) + "o"
    DEFINE BAR 64 OF popRelatorios PROMPT "\-"
    DEFINE BAR 65 OF popRelatorios PROMPT "Comiss" + CHR(245) + "es por Recebimento" ;
           MESSAGE "Relat" + CHR(243) + "rio de Comiss" + CHR(245) + "es por Recebimento"
    DEFINE BAR 66 OF popRelatorios PROMPT "\-"
    DEFINE BAR 67 OF popRelatorios PROMPT "Comiss" + CHR(227) + "o Pendente por Vendedor" ;
           MESSAGE "Relat" + CHR(243) + "rio de Comiss" + CHR(227) + "o Pendente por Vendedor"
    DEFINE BAR 68 OF popRelatorios PROMPT "\-"
    DEFINE BAR 69 OF popRelatorios PROMPT "Diverg" + CHR(234) + "ncias em Estoques" ;
           MESSAGE "Relat" + CHR(243) + "rio de Diverg" + CHR(234) + "ncias entre Estoques"
    DEFINE BAR 70 OF popRelatorios PROMPT "\-"
    DEFINE BAR 71 OF popRelatorios PROMPT "Listagem de Composi" + CHR(231) + CHR(227) + "o por OP" ;
           MESSAGE "Relat" + CHR(243) + "rio de Composi" + CHR(231) + CHR(227) + "o por OP - Anal" + CHR(237) + "tico e Sint" + CHR(233) + "tico"
    DEFINE BAR 72 OF popRelatorios PROMPT "\-"
    DEFINE BAR 73 OF popRelatorios PROMPT "Cheques Prorrogados" ;
           MESSAGE "Relat" + CHR(243) + "rio de Cheques Prorrogados"
    DEFINE BAR 74 OF popRelatorios PROMPT "\-"
    DEFINE BAR 75 OF popRelatorios PROMPT "Contagem por Refer" + CHR(234) + "ncia" ;
           MESSAGE "Relat" + CHR(243) + "rio de Contagem por Refer" + CHR(234) + "ncia"
    DEFINE BAR 76 OF popRelatorios PROMPT "\-"
    DEFINE BAR 77 OF popRelatorios PROMPT "D" + CHR(233) + "bitos/Cr" + CHR(233) + "ditos Pendentes" ;
           MESSAGE "Relat" + CHR(243) + "rio de D" + CHR(233) + "bitos/Cr" + CHR(233) + "ditos Pendentes"
    DEFINE BAR 78 OF popRelatorios PROMPT "\-"
    DEFINE BAR 79 OF popRelatorios PROMPT "Cheques da Carteira" ;
           MESSAGE "Relat" + CHR(243) + "rio de Cheques Da Carteira"
    DEFINE BAR 80 OF popRelatorios PROMPT "\-"
    DEFINE BAR 81 OF popRelatorios PROMPT "Comiss" + CHR(227) + "o por Condi" + CHR(231) + CHR(227) + "o de Pagamento" ;
           MESSAGE "Relat" + CHR(243) + "rio de Comiss" + CHR(227) + "o por Condi" + CHR(231) + CHR(227) + "o de Pagamento"
    DEFINE BAR 82 OF popRelatorios PROMPT "\-"
    DEFINE BAR 83 OF popRelatorios PROMPT "Movimenta" + CHR(231) + CHR(227) + "o de Cart" + CHR(245) + "es" ;
           MESSAGE "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + "o de Cart" + CHR(245) + "es"
    DEFINE BAR 84 OF popRelatorios PROMPT "\-"
    DEFINE BAR 85 OF popRelatorios PROMPT "Cota" + CHR(231) + CHR(227) + "o de Compras" ;
           MESSAGE "Relat" + CHR(243) + "rio de Cota" + CHR(231) + CHR(227) + "o de Compras"
    DEFINE BAR 86 OF popRelatorios PROMPT "\-"
    DEFINE BAR 87 OF popRelatorios PROMPT "Demonstrativo de Balan" + CHR(231) + "o" ;
           MESSAGE "Relat" + CHR(243) + "rio Demonstrativo de Balan" + CHR(231) + "o"
    DEFINE BAR 88 OF popRelatorios PROMPT "\-"
    DEFINE BAR 89 OF popRelatorios PROMPT "Cotas de Desconto" ;
           MESSAGE "Relat" + CHR(243) + "rio de Cotas de Desconto"
    DEFINE BAR 90 OF popRelatorios PROMPT "\-"
    *-- BAR 91/92 (Diferencas Encontradas) removidos - Erro334: no legado o
    *-- SigReDif NAO tem item de menu; so abre pela Integracao Contabil
    *-- (FormSigPrIct, "Visualizar as diferencas na Tela?") com a data session
    *-- que tem movaux/dif2. Aberto do menu ficava vazio (grade com "Header1").
    DEFINE BAR 93 OF popRelatorios PROMPT "Impress" + CHR(227) + "o de Documento" ;
           MESSAGE "Impress" + CHR(227) + "o de Documento por Opera" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 94 OF popRelatorios PROMPT "\-"
    DEFINE BAR 95 OF popRelatorios PROMPT "An" + CHR(225) + "lise de Produ" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Relat" + CHR(243) + "rio de An" + CHR(225) + "lise de Produ" + CHR(231) + CHR(227) + "o por Movimenta" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 96 OF popRelatorios PROMPT "\-"
    DEFINE BAR 97 OF popRelatorios PROMPT "Demonstrativo de Conta Corrente" ;
           MESSAGE "Relat" + CHR(243) + "rio Demonstrativo de Conta Corrente"
    DEFINE BAR 98 OF popRelatorios PROMPT "\-"
    DEFINE BAR 99 OF popRelatorios PROMPT "Mapa de Contas" ;
           MESSAGE "Relat" + CHR(243) + "rio Mapa de Contas"
    DEFINE BAR 100 OF popRelatorios PROMPT "\-"
    DEFINE BAR 101 OF popRelatorios PROMPT "Posi" + CHR(231) + CHR(227) + "o de Estoque por Grande Grupo" ;
           MESSAGE "Relat" + CHR(243) + "rio de Posi" + CHR(231) + CHR(227) + "o de Estoque por Grande Grupo"
    DEFINE BAR 102 OF popRelatorios PROMPT "\-"
    DEFINE BAR 103 OF popRelatorios PROMPT "Posi" + CHR(231) + CHR(227) + "o de Estoque por Grupo de Produto" ;
           MESSAGE "Relat" + CHR(243) + "rio de Posi" + CHR(231) + CHR(227) + "o de Estoque por Grupo de Produto"
    DEFINE BAR 104 OF popRelatorios PROMPT "\-"
    DEFINE BAR 105 OF popRelatorios PROMPT "Posi" + CHR(231) + CHR(227) + "o de Etiquetas por Empresa" ;
           MESSAGE "Relat" + CHR(243) + "rio de Posi" + CHR(231) + CHR(227) + "o de Etiquetas por Empresa"
    DEFINE BAR 106 OF popRelatorios PROMPT "\-"
    DEFINE BAR 107 OF popRelatorios PROMPT "Posi" + CHR(231) + CHR(227) + ;
           "o de Estoque Retroativo" ;
           MESSAGE "Relat" + CHR(243) + "rio de Posi" + CHR(231) + CHR(227) + "o de Estoque Retroativo"
    DEFINE BAR 108 OF popRelatorios PROMPT "\-"
    DEFINE BAR 109 OF popRelatorios PROMPT "Estat" + CHR(237) + "stica de Pedidos" ;
           MESSAGE "Relat" + CHR(243) + "rio de Estat" + CHR(237) + "stica de Pedidos"
    DEFINE BAR 110 OF popRelatorios PROMPT "\-"
    DEFINE BAR 111 OF popRelatorios PROMPT "Estoque Por Localiza" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Relat" + CHR(243) + "rio de Estoque Por Localiza" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 112 OF popRelatorios PROMPT "\-"
    DEFINE BAR 113 OF popRelatorios PROMPT "Posi" + CHR(231) + CHR(227) + "o de Estoque por Unidade" ;
           MESSAGE "Relat" + CHR(243) + "rio de Posi" + CHR(231) + CHR(227) + "o de Estoque por Unidade"
    DEFINE BAR 114 OF popRelatorios PROMPT "\-"
    DEFINE BAR 115 OF popRelatorios PROMPT "Demonstrativo de Envelopes Duplicados" ;
           MESSAGE "Relat" + CHR(243) + "rio Demonstrativo de Envelopes Duplicados"
    DEFINE BAR 116 OF popRelatorios PROMPT "\-"
    DEFINE BAR 117 OF popRelatorios PROMPT "Fechamento de Caixa" ;
           MESSAGE "Relat" + CHR(243) + "rio de Fechamento de Caixa"
    DEFINE BAR 118 OF popRelatorios PROMPT "\-"
    DEFINE BAR 119 OF popRelatorios PROMPT "Informativo de Vendas Di" + CHR(225) + "rias" ;
           MESSAGE "Relat" + CHR(243) + "rio Informativo de Vendas Di" + CHR(225) + "rias"
    DEFINE BAR 120 OF popRelatorios PROMPT "\-"
    DEFINE BAR 121 OF popRelatorios PROMPT "Fluxo Financeiro - Anal" + CHR(237) + "tico" ;
           MESSAGE "Relat" + CHR(243) + "rio de Fluxo Financeiro - Anal" + CHR(237) + "tico"
    DEFINE BAR 122 OF popRelatorios PROMPT "\-"
    DEFINE BAR 123 OF popRelatorios PROMPT "Fluxo Financeiro - Sint" + CHR(233) + "tico" ;
           MESSAGE "Relat" + CHR(243) + "rio de Fluxo Financeiro - Sint" + CHR(233) + "tico"
    DEFINE BAR 124 OF popRelatorios PROMPT "\-"
    DEFINE BAR 125 OF popRelatorios PROMPT "Rela" + CHR(231) + CHR(227) + "o Tubos Fundi" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Relat" + CHR(243) + "rio de Rela" + CHR(231) + CHR(227) + "o de Tubos por Fundi" + CHR(231) + CHR(227) + "o"
    DEFINE BAR 126 OF popRelatorios PROMPT "\-"
    DEFINE BAR 127 OF popRelatorios PROMPT "Posi" + CHR(231) + CHR(227) + "o de Estoque por Grupo/Faixa de Valor" ;
           MESSAGE "Relat" + CHR(243) + "rio de Posi" + CHR(231) + CHR(227) + "o de Estoque por Grupo de Produto/Faixa de Valor"
    DEFINE BAR 128 OF popRelatorios PROMPT "\-"
    DEFINE BAR 129 OF popRelatorios PROMPT "Emiss" + CHR(227) + "o Global de Duplicatas/Boletos" ;
           MESSAGE "Emiss" + CHR(227) + "o Global de Duplicatas/Boletos"
    DEFINE BAR 130 OF popRelatorios PROMPT "\-"
    DEFINE BAR 131 OF popRelatorios PROMPT "Emiss" + CHR(227) + "o Global de Nota Fiscal" ;
           MESSAGE "Emiss" + CHR(227) + "o Global de Nota Fiscal"
    DEFINE BAR 132 OF popRelatorios PROMPT "\-"
    DEFINE BAR 133 OF popRelatorios PROMPT "C" + CHR(243) + "digos de Barras Por Estoque" ;
           MESSAGE "Relat" + CHR(243) + "rio de C" + CHR(243) + "digos de Barras Por Estoque"
    DEFINE BAR 134 OF popRelatorios PROMPT "\-"
    DEFINE BAR 135 OF popRelatorios PROMPT "Hist" + CHR(243) + "rico de Custo de Produtos" ;
           MESSAGE "Relat" + CHR(243) + "rio de Hist" + CHR(243) + "rico de Custo de Produtos"
    DEFINE BAR 136 OF popRelatorios PROMPT "\-"
    DEFINE BAR 137 OF popRelatorios PROMPT "Hist" + CHR(243) + "rico de Envelopes" ;
           MESSAGE "Relat" + CHR(243) + "rio Hist" + CHR(243) + "rico de Envelopes"
    DEFINE BAR 138 OF popRelatorios PROMPT "\-"
    DEFINE BAR 139 OF popRelatorios PROMPT "Resumo de Cheques Pendentes" ;
           MESSAGE "Relat" + CHR(243) + "rio de Resumo de Cheques Pendentes"
    DEFINE BAR 140 OF popRelatorios PROMPT "\-"
    DEFINE BAR 141 OF popRelatorios PROMPT "Hist" + CHR(243) + "rico de Produtos" ;
           MESSAGE "Relat" + CHR(243) + "rio de Hist" + CHR(243) + "rico de Produtos"
    DEFINE BAR 142 OF popRelatorios PROMPT "\-"
    DEFINE BAR 143 OF popRelatorios PROMPT "Cheques Emitidos" ;
           MESSAGE "Relat" + CHR(243) + "rio de Cheques Emitidos"
    DEFINE BAR 144 OF popRelatorios PROMPT "\-"
    DEFINE BAR 145 OF popRelatorios PROMPT "Identifica" + CHR(231) + CHR(227) + "o de Contas" ;
           MESSAGE "Relat" + CHR(243) + "rio de Identifica" + CHR(231) + CHR(227) + "o de Contas"
    DEFINE BAR 146 OF popRelatorios PROMPT "\-"
    DEFINE BAR 147 OF popRelatorios PROMPT "Impress" + CHR(227) + "o de Documento de T" + CHR(237) + "tulo" ;
           MESSAGE "Impress" + CHR(227) + "o de Documento de T" + CHR(237) + "tulo (SIGREIDT)"
    DEFINE BAR 148 OF popRelatorios PROMPT "\-"
    DEFINE BAR 149 OF popRelatorios PROMPT "Falhas / Perdas" ;
           MESSAGE "Relat" + CHR(243) + "rio de Falhas / Perdas"
    DEFINE BAR 150 OF popRelatorios PROMPT "\-"
    DEFINE BAR 151 OF popRelatorios PROMPT "Impress" + CHR(227) + "o de Documentos Comerciais" ;
           MESSAGE "Impress" + CHR(227) + "o de Documentos Comerciais (Faturas, NFs, Pedidos)"
    DEFINE BAR 152 OF popRelatorios PROMPT "\-"
    DEFINE BAR 153 OF popRelatorios PROMPT "Impress" + CHR(227) + "o de Cartas" ;
           MESSAGE "Impress" + CHR(227) + "o de Cartas (SIGREIMC)"
    DEFINE BAR 154 OF popRelatorios PROMPT "\-"
    DEFINE BAR 155 OF popRelatorios PROMPT "Comparativo de Impostos" ;
           MESSAGE "Relat" + CHR(243) + "rio Comparativo de Impostos (Entradas x Sa" + CHR(237) + "das)"
    DEFINE BAR 156 OF popRelatorios PROMPT "\-"
    DEFINE BAR 157 OF popRelatorios PROMPT "Impress" + CHR(227) + "o de Nota Fiscal" ;
           MESSAGE "Impress" + CHR(227) + "o de Nota Fiscal (SigReInf)"
    DEFINE BAR 158 OF popRelatorios PROMPT "\-"
    DEFINE BAR 159 OF popRelatorios PROMPT "Invent" + CHR(225) + "rio" ;
           MESSAGE "Relat" + CHR(243) + "rio de Invent" + CHR(225) + "rio (SIGREINR)"
    DEFINE BAR 160 OF popRelatorios PROMPT "\-"
    DEFINE BAR 161 OF popRelatorios PROMPT "Invent" + CHR(225) + "rio de Estoque" ;
           MESSAGE "Relat" + CHR(243) + "rio de Invent" + CHR(225) + "rio de Estoque (SIGREINV)"
    DEFINE BAR 162 OF popRelatorios PROMPT "\-"
    DEFINE BAR 163 OF popRelatorios PROMPT "Impress" + CHR(227) + "o de Etiquetas" ;
           MESSAGE "Impress" + CHR(227) + "o de Etiquetas de Endere" + CHR(231) + "amento (SIGREIPE)"
    DEFINE BAR 164 OF popRelatorios PROMPT "\-"
    DEFINE BAR 165 OF popRelatorios PROMPT "Rela" + CHR(231) + CHR(227) + "o de Mailing" ;
           MESSAGE "Relat" + CHR(243) + "rio de Mailing (SIGREIPR)"
    DEFINE BAR 166 OF popRelatorios PROMPT "\-"
    DEFINE BAR 167 OF popRelatorios PROMPT "Impress" + CHR(227) + "o de Etiquetas - Mala Direta" ;
           MESSAGE "Impress" + CHR(227) + "o de Etiquetas de Mala Direta (SIGREIPS)"
    DEFINE BAR 168 OF popRelatorios PROMPT "\-"
    DEFINE BAR 169 OF popRelatorios PROMPT "Balan" + CHR(231) + "o de Invent" + CHR(225) + "rio" ;
           MESSAGE "Relat" + CHR(243) + "rio de Balan" + CHR(231) + "o de Invent" + CHR(225) + "rio (SIGREIR1)"
    DEFINE BAR 170 OF popRelatorios PROMPT "\-"
    DEFINE BAR 171 OF popRelatorios PROMPT "Impress" + CHR(227) + "o de Produtos com Pre" + CHR(231) + "os alterados" ;
           MESSAGE "Impress" + CHR(227) + "o de Produtos com Pre" + CHR(231) + "os alterados (SIGPRCCR)"
    DEFINE BAR 172 OF popRelatorios PROMPT "\-"
    DEFINE BAR 173 OF popRelatorios PROMPT "Emiss" + CHR(227) + "o do Documento" ;
           MESSAGE "Emiss" + CHR(227) + "o do Documento por faixa de Nota Fiscal (SIGMVDOC)"
    DEFINE BAR 174 OF popRelatorios PROMPT "\-"
    DEFINE BAR 175 OF popRelatorios PROMPT "Rela" + CHR(231) + CHR(227) + "o de Cheques (SIGOPCHR)" ;
           MESSAGE "Rela" + CHR(231) + CHR(227) + "o de Cheques (SIGOPCHR)"
    DEFINE BAR 176 OF popRelatorios PROMPT "\-"
    DEFINE BAR 177 OF popRelatorios PROMPT "Controle de Produ" + CHR(231) + CHR(227) + "o" ;
           MESSAGE "Controle de Produ" + CHR(231) + CHR(227) + "o (SIGCOPCP)"
    DEFINE BAR 178 OF popRelatorios PROMPT "\-"
    *-- BAR 179/181: o legado registra SigReLec DUAS vezes no MESMO submenu
    *-- (Relatorios -> Industrial, sigmen.prg:4494-4508), uma por modo do
    *-- parametro _NotEncer. Os prompts sao os do legado - o primeiro NAO repete
    *-- o Caption da tela ("Relacao por Encerramento").
    DEFINE BAR 179 OF popRelatorios PROMPT "Documentos de Encerramento" ;
           MESSAGE "Rela" + CHR(231) + CHR(227) + "o por Encerramento - documentos das opera" + ;
                   CHR(231) + CHR(245) + "es informadas (SIGRELEC)"
    DEFINE BAR 180 OF popRelatorios PROMPT "\-"
    DEFINE BAR 181 OF popRelatorios PROMPT "Encerramentos n" + CHR(227) + "o Recebidos" ;
           MESSAGE "Rela" + CHR(231) + CHR(227) + "o de Encerramentos n" + CHR(227) + ;
                   "o Recebidos (SIGRELEC)"
    DEFINE BAR 182 OF popRelatorios PROMPT "\-"
    DEFINE BAR 183 OF popRelatorios PROMPT "Lucratividade por Fornecedor" ;
           MESSAGE "Demonstrativo de Lucratividade por Fornecedor - faturamento, custo, " + ;
                   "devolu" + CHR(231) + CHR(245) + "es e lucro por fornecedor (SIGRELPF)"

    DEFINE BAR 184 OF popRelatorios PROMPT "\-"
    DEFINE BAR 185 OF popRelatorios PROMPT "Ficha Modelo 3" ;
           MESSAGE "Impress" + CHR(227) + "o da Ficha Modelo 3 - Livro de Registro de Controle " + ;
                   "da Produ" + CHR(231) + CHR(227) + "o e do Estoque, RCPE (SIGREM3S)"
    DEFINE BAR 186 OF popRelatorios PROMPT "\-"
    DEFINE BAR 187 OF popRelatorios PROMPT "Movimenta" + CHR(231) + CHR(227) + "o de Conta Di" + CHR(225) + "rio" ;
           MESSAGE "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + "o de Conta Di" + ;
                   CHR(225) + "rio, por grupo cont" + CHR(225) + "bil (SIGREMCD)"
    DEFINE BAR 189 OF popRelatorios PROMPT "Movimenta" + CHR(231) + CHR(227) + "o por Grupo" ;
           MESSAGE "Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + "o por Grupo - " + ;
                   "entradas, sa" + CHR(237) + "das e saldos de estoque por produto (SIGREMGR)"

    ON SELECTION BAR 1  OF popRelatorios DO AbrirRelPlanoContas
    ON SELECTION BAR 3  OF popRelatorios DO AbrirFormsigrecmc
    ON SELECTION BAR 7  OF popRelatorios DO AbrirFormsigregli
    ON SELECTION BAR 9  OF popRelatorios DO AbrirFormsigatcrp
    ON SELECTION BAR 11 OF popRelatorios DO AbrirFormSIGREAUP
    ON SELECTION BAR 13 OF popRelatorios DO AbrirFormsigrepes
    ON SELECTION BAR 15 OF popRelatorios DO AbrirFormSIGREVIS
    ON SELECTION BAR 17 OF popRelatorios DO AbrirFormsigrevto
    ON SELECTION BAR 19 OF popRelatorios DO AbrirFormSigReAac
    ON SELECTION BAR 21 OF popRelatorios DO AbrirFormSIGREADS
    ON SELECTION BAR 23 OF popRelatorios DO AbrirFormSIGREAEG
    ON SELECTION BAR 25 OF popRelatorios DO AbrirFormSIGREAGV
    ON SELECTION BAR 27 OF popRelatorios DO AbrirFormSigReAiv
    ON SELECTION BAR 29 OF popRelatorios DO AbrirFormsigreani
    ON SELECTION BAR 31 OF popRelatorios DO AbrirFormsigreanr
    ON SELECTION BAR 33 OF popRelatorios DO AbrirFormsigreapp
    ON SELECTION BAR 35 OF popRelatorios DO AbrirFormSIGREAPR
    ON SELECTION BAR 37 OF popRelatorios DO AbrirFormSigReAtm
    ON SELECTION BAR 39 OF popRelatorios DO AbrirFormsigreato
    ON SELECTION BAR 41 OF popRelatorios DO AbrirFormsigrebal
    ON SELECTION BAR 43 OF popRelatorios DO AbrirFormSigReCgc
    ON SELECTION BAR 45 OF popRelatorios DO AbrirFormsigrecgp
    ON SELECTION BAR 47 OF popRelatorios DO AbrirFormsigreche
    ON SELECTION BAR 49 OF popRelatorios DO AbrirFormsigrechp
    ON SELECTION BAR 51 OF popRelatorios DO AbrirFormsigrecmm
    ON SELECTION BAR 53 OF popRelatorios DO AbrirFormSigReCmp
    ON SELECTION BAR 55 OF popRelatorios DO AbrirFormSIGRECMV
    ON SELECTION BAR 57 OF popRelatorios DO AbrirFormSIGRECND
    ON SELECTION BAR 59 OF popRelatorios DO AbrirFormsigrecnt
    ON SELECTION BAR 61 OF popRelatorios DO AbrirFormsigrecog
    ON SELECTION BAR 63 OF popRelatorios DO AbrirFormsigrecom
    ON SELECTION BAR 65 OF popRelatorios DO AbrirFormsigrecop
    ON SELECTION BAR 67 OF popRelatorios DO AbrirFormsigrecor
    ON SELECTION BAR 69 OF popRelatorios DO AbrirFormsigrecpe
    ON SELECTION BAR 71 OF popRelatorios DO AbrirFormSIGRECPM
    ON SELECTION BAR 73 OF popRelatorios DO AbrirFormsigrecpr
    ON SELECTION BAR 75 OF popRelatorios DO AbrirFormsigrecrf
    ON SELECTION BAR 77 OF popRelatorios DO AbrirFormsigrecrp
    ON SELECTION BAR 79 OF popRelatorios DO AbrirFormsigrecrt
    ON SELECTION BAR 81 OF popRelatorios DO AbrirFormsigrecsm
    ON SELECTION BAR 83 OF popRelatorios DO AbrirFormsigrectc
    ON SELECTION BAR 85 OF popRelatorios DO AbrirFormSIGRECTP
    ON SELECTION BAR 87 OF popRelatorios DO AbrirFormSigReDdp
    ON SELECTION BAR 89 OF popRelatorios DO AbrirFormSIGREDES
    ON SELECTION BAR 93 OF popRelatorios DO AbrirFormsigredoc
    ON SELECTION BAR 95 OF popRelatorios DO AbrirFormSigReDpD
    ON SELECTION BAR 97 OF popRelatorios DO AbrirFormsigredtv
    ON SELECTION BAR 99  OF popRelatorios DO AbrirFormsigremat
    ON SELECTION BAR 101 OF popRelatorios DO AbrirFormSIGREEGG
    ON SELECTION BAR 103 OF popRelatorios DO AbrirFormsigreegp
    ON SELECTION BAR 105 OF popRelatorios DO AbrirFormsigreeqe
    ON SELECTION BAR 107 OF popRelatorios DO AbrirFormSIGREEQR
    ON SELECTION BAR 109 OF popRelatorios DO AbrirFormSigReEsp
    ON SELECTION BAR 111 OF popRelatorios DO AbrirFormSigReEtl
    ON SELECTION BAR 113 OF popRelatorios DO AbrirFormSIGREEUN
    ON SELECTION BAR 115 OF popRelatorios DO AbrirFormSigReEvd
    ON SELECTION BAR 117 OF popRelatorios DO AbrirFormsigrefec
    ON SELECTION BAR 119 OF popRelatorios DO AbrirFormsigrefcd
    ON SELECTION BAR 121 OF popRelatorios DO AbrirFormsigreffi
    ON SELECTION BAR 123 OF popRelatorios DO AbrirFormsigreffn
    ON SELECTION BAR 125 OF popRelatorios DO AbrirFormSIGREFUN
    ON SELECTION BAR 127 OF popRelatorios DO AbrirFormSIGREFXV
    ON SELECTION BAR 129 OF popRelatorios DO AbrirFormSIGREGDP
    ON SELECTION BAR 131 OF popRelatorios DO AbrirFormsigregnf
    ON SELECTION BAR 133 OF popRelatorios DO AbrirFormsigrehbr
    ON SELECTION BAR 135 OF popRelatorios DO AbrirFormSIGREHCP
    ON SELECTION BAR 137 OF popRelatorios DO AbrirFormSigReHev
    ON SELECTION BAR 139 OF popRelatorios DO AbrirFormSIGREHPE
    ON SELECTION BAR 141 OF popRelatorios DO AbrirFormsigrehpr
    ON SELECTION BAR 143 OF popRelatorios DO AbrirFormsigrehtc
    ON SELECTION BAR 145 OF popRelatorios DO AbrirFormSIGREIDC
    ON SELECTION BAR 147 OF popRelatorios DO AbrirFormSigReIdt
    ON SELECTION BAR 149 OF popRelatorios DO AbrirFormSigReIfp
    ON SELECTION BAR 151 OF popRelatorios DO AbrirFormsigreifx
    ON SELECTION BAR 153 OF popRelatorios DO AbrirFormsigreimc
    ON SELECTION BAR 155 OF popRelatorios DO AbrirFormsigreimp
    ON SELECTION BAR 157 OF popRelatorios DO AbrirFormSigReInf
    ON SELECTION BAR 159 OF popRelatorios DO AbrirFormsigreinr
    ON SELECTION BAR 161 OF popRelatorios DO AbrirFormSigReInv
    ON SELECTION BAR 163 OF popRelatorios DO AbrirFormsigreipe
    ON SELECTION BAR 165 OF popRelatorios DO AbrirFormSigReIpr
    ON SELECTION BAR 167 OF popRelatorios DO AbrirFormSIGREIPS
    ON SELECTION BAR 169 OF popRelatorios DO AbrirFormSigReIr1
    ON SELECTION BAR 171 OF popRelatorios DO AbrirFormSIGPRCCR
    ON SELECTION BAR 173 OF popRelatorios DO AbrirFormSIGMVDOC
    ON SELECTION BAR 175 OF popRelatorios DO AbrirFormSIGOPCHR
    ON SELECTION BAR 177 OF popRelatorios DO AbrirFormSigCoPcp
    ON SELECTION BAR 179 OF popRelatorios DO AbrirFormSigReLec
    ON SELECTION BAR 181 OF popRelatorios DO AbrirFormSigReLecNaoRecebidos
    ON SELECTION BAR 183 OF popRelatorios DO AbrirFormsigrelpf
    ON SELECTION BAR 185 OF popRelatorios DO AbrirFormsigrem3s
    ON SELECTION BAR 187 OF popRelatorios DO AbrirFormSIGREMCD
    ON SELECTION BAR 189 OF popRelatorios DO AbrirFormSIGREMGR

    * Menu Ferramentas
    ON PAD padFerramentas OF _MSYSMENU ACTIVATE POPUP popFerramentas

    DEFINE POPUP popFerramentas MARGIN RELATIVE SHADOW COLOR SCHEME 4
    DEFINE BAR 1 OF popFerramentas PROMPT "Configura" + CHR(231) + CHR(245) + "es" ;
           MESSAGE "Configura" + CHR(231) + CHR(245) + "es do Sistema"
    DEFINE BAR 2 OF popFerramentas PROMPT "\-"
    DEFINE BAR 3 OF popFerramentas PROMPT "Bloqueio de Contas" ;
           MESSAGE "Processamento para bloqueio/desbloqueio de contas"
    DEFINE BAR 4 OF popFerramentas PROMPT "Gera" + CHR(231) + CHR(227) + "o CNAB - Pagamentos" ;
           MESSAGE "Gerar arquivos CNAB para remessa de pagamentos banc" + CHR(225) + "rios"
    DEFINE BAR 5 OF popFerramentas PROMPT "\-"
    DEFINE BAR 6 OF popFerramentas PROMPT "Testar Conex" + CHR(227) + "o BD" ;
           MESSAGE "Testa conex" + CHR(227) + "o com banco de dados"
    DEFINE BAR 7 OF popFerramentas PROMPT "\-"
    DEFINE BAR 8 OF popFerramentas PROMPT "Gerar Estrutura de Arquivos" ;
           MESSAGE "Gera arquivos de estrutura e " + CHR(237) + "ndices dos DBFs locais"
    DEFINE BAR 9 OF popFerramentas PROMPT "\-"
    DEFINE BAR 10 OF popFerramentas PROMPT "Gerar Senha do Dia" ;
           MESSAGE "Gera e envia a senha do dia por e-mail"
    DEFINE BAR 11 OF popFerramentas PROMPT "\-"
    DEFINE BAR 12 OF popFerramentas PROMPT "Cadastro de " + CHR(205) + "cones" ;
           MESSAGE "Cadastro de " + CHR(205) + "cones do sistema (SigSyIco)"
    DEFINE BAR 13 OF popFerramentas PROMPT "\-"
    DEFINE BAR 14 OF popFerramentas PROMPT "Configura" + CHR(231) + CHR(227) + "o PAF-ECF" ;
           MESSAGE "Configura" + CHR(231) + CHR(227) + "o do Programa Aplicativo Fiscal - Emissor de Cupom Fiscal"
    *-- "Configuracoes" eh SUBMENU no legado (SIGCDPRG: "Menu - Ferramentas -
    *-- Configuracao - ..."), na ordem de DescricaoS. Sem o ON BAR o item era
    *-- um rotulo morto: clicar nao fazia nada. Itens sem tela migrada ficam
    *-- visiveis e desabilitados (SKIP FOR .T.) para a ausencia ser explicita.
    ON BAR 1 OF popFerramentas ACTIVATE POPUP popFerrConfig

    DEFINE POPUP popFerrConfig MARGIN RELATIVE SHADOW COLOR SCHEME 4
    DEFINE BAR 1 OF popFerrConfig PROMPT "Boleto Banc" + CHR(225) + "rio" ;
           MESSAGE "Configura" + CHR(231) + CHR(227) + "o de Boletos Banc" + CHR(225) + "rios (SIGOPCBL)"
    DEFINE BAR 2 OF popFerrConfig PROMPT "Boletos Banc" + CHR(225) + "rios (Cond. de Pagto)" ;
           MESSAGE "Configura" + CHR(231) + CHR(227) + "o de Boletos Banc" + CHR(225) + "rios por Condi" + CHR(231) + CHR(227) + "o de Pagamento (SIGCDCFB)"
    DEFINE BAR 3 OF popFerrConfig PROMPT "Configura" + CHR(231) + CHR(227) + "o Cheque Matricial" ;
           SKIP FOR .T. ;
           MESSAGE "Tela ainda n" + CHR(227) + "o migrada (SIGCDCHMC)"
    DEFINE BAR 4 OF popFerrConfig PROMPT "Duplicata" ;
           MESSAGE "S" + CHR(233) + "ries de Duplicatas (SIGCDDUP)"
    DEFINE BAR 5 OF popFerrConfig PROMPT "Impressora Fiscal" ;
           MESSAGE "Cadastro da Impressora Fiscal (SIGCDFIS)"
    DEFINE BAR 6 OF popFerrConfig PROMPT "Impressoras" ;
           MESSAGE "Cadastro de Impressoras (SIGCDIMP)"
    DEFINE BAR 7 OF popFerrConfig PROMPT "Nota Fiscal" ;
           MESSAGE "Configura" + CHR(231) + CHR(227) + "o de Nota Fiscal (SIGCDNFL)"
    DEFINE BAR 8 OF popFerrConfig PROMPT "Par" + CHR(226) + "metros do Sistema" ;
           SKIP FOR .T. ;
           MESSAGE "Tela ainda n" + CHR(227) + "o migrada (SIGPARAM)"
    DEFINE BAR 9 OF popFerrConfig PROMPT "Tipos de Etiquetas de Produto" ;
           MESSAGE "Tipos de Etiquetas de Produto (SIGCDTPE)"
    DEFINE BAR 10 OF popFerrConfig PROMPT "Usu" + CHR(225) + "rios Autom" + CHR(225) + "ticos (Opera" + CHR(231) + CHR(245) + "es)" ;
           MESSAGE "Usu" + CHR(225) + "rios Autom" + CHR(225) + "ticos (SIGCDUSA)"
    ON SELECTION BAR 1  OF popFerrConfig DO AbrirFormSigOpCbl
    ON SELECTION BAR 2  OF popFerrConfig DO AbrirFormCfb
    ON SELECTION BAR 4  OF popFerrConfig DO AbrirFormDup
    ON SELECTION BAR 5  OF popFerrConfig DO AbrirFormFis
    ON SELECTION BAR 6  OF popFerrConfig DO AbrirFormImp
    ON SELECTION BAR 7  OF popFerrConfig DO AbrirFormNfl
    ON SELECTION BAR 9  OF popFerrConfig DO AbrirFormTpe
    ON SELECTION BAR 10 OF popFerrConfig DO AbrirFormUSA

    ON SELECTION BAR 3  OF popFerramentas DO AbrirFormSIGBLCTA
    ON SELECTION BAR 4  OF popFerramentas DO AbrirFormSIGPGCNB
    ON SELECTION BAR 6  OF popFerramentas DO TestarConexaoBD
    ON SELECTION BAR 8  OF popFerramentas DO AbrirFormSIGPREST
    ON SELECTION BAR 10 OF popFerramentas DO AbrirFormsigprsen
    ON SELECTION BAR 12 OF popFerramentas DO AbrirFormICO
    ON SELECTION BAR 14 OF popFerramentas DO AbrirFormpaf

    * Menu Ajuda
    ON PAD padAjuda OF _MSYSMENU ACTIVATE POPUP popAjuda

    DEFINE POPUP popAjuda MARGIN RELATIVE SHADOW COLOR SCHEME 4
    DEFINE BAR 1 OF popAjuda PROMPT "Sobre o Sistema" ;
           MESSAGE "Informa" + CHR(231) + CHR(245) + "es sobre o sistema"
    ON SELECTION BAR 1 OF popAjuda DO SobreSistema

    * Ativa o menu
    ACTIVATE MENU _MSYSMENU NOWAIT
ENDPROC

*------------------------------------------------------------------------------
* SairSistema - Encerra o sistema
*------------------------------------------------------------------------------
PROCEDURE SairSistema()
    LOCAL lnResposta

    lnResposta = MESSAGEBOX("Deseja realmente sair do sistema?", ;
                            36, ;
                            "Confirmar Sa" + CHR(237) + "da")

    IF lnResposta = 6  && Sim
        CLEAR EVENTS
        SET SYSMENU TO DEFAULT
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* SobreSistema - Exibe informacoes sobre o sistema
*------------------------------------------------------------------------------
PROCEDURE SobreSistema()
    LOCAL lcMensagem

    lcMensagem = ObterVersaoCompleta() + CHR(13) + CHR(13) + ;
                 "Sistema desenvolvido em Visual FoxPro 9" + CHR(13) + ;
                 "Arquitetura: SOLID + Camadas" + CHR(13) + CHR(13) + ;
                 CHR(169) + " " + TRANSFORM(YEAR(DATE())) + " - " + APP_EMPRESA

    MESSAGEBOX(lcMensagem, 64, "Sobre o Sistema")
ENDPROC

*------------------------------------------------------------------------------
* TestarConexaoBD - Testa conexao com banco de dados
*------------------------------------------------------------------------------
PROCEDURE TestarConexaoBD()
    IF TestarConexao()
        MESSAGEBOX("Conex" + CHR(227) + "o com banco de dados: OK", 64, "Teste de Conex" + CHR(227) + "o")
    ELSE
        MESSAGEBOX("Falha na conex" + CHR(227) + "o com banco de dados!", 16, "Teste de Conex" + CHR(227) + "o")
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCor - Abre formulario de cadastro de cores
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCor()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormCor")
        loForm = CREATEOBJECT("FormCor")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cores" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Cores:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormGpe - Abre formulario de cadastro de Grupos Operacionais
*------------------------------------------------------------------------------
PROCEDURE AbrirFormGpe()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormGpe")
        loForm = CREATEOBJECT("FormGpe")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Grupos Operacionais" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grupos Operacionais:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCargo - Abre formulario de cadastro de cargos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCargo()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormCargo")
        loForm = CREATEOBJECT("FormCargo")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cargos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Cargos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDepartamento - Abre formulario de cadastro de departamentos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDepartamento()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormDepartamento")
        loForm = CREATEOBJECT("FormDepartamento")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Departamentos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Departamentos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReInf - Abre formulario de Impressao de Nota Fiscal
* Nota: este form normalmente recebe parametros (empresa/operacao/numero/serie)
* quando chamado de telas operacionais. Sem parametros, abre em estado vazio.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReInf(par_cEmps, par_cDopes, par_nNumes, par_cSerie)
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReInf")
        *-- Erro379: NF opcional (pelo menu continua vazio, como antes);
        *-- permite abrir a NF direto: AbrirFormSigReInf("001", "VENDA", 9364, "1")
        IF VARTYPE(par_cDopes) = "C" AND !EMPTY(par_cDopes)
            GarantirClasse("FormSigReInf")
            loForm = CREATEOBJECT("FormSigReInf", par_cEmps, par_cDopes, par_nNumes, ;
                IIF(VARTYPE(par_cSerie) = "C", par_cSerie, ""))
        ELSE
            GarantirClasse("FormSigReInf")
            loForm = CREATEOBJECT("FormSigReInf")
        ENDIF

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Nota Fiscal" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Nota Fiscal:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormProduto - Abre formulario de cadastro de produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormProduto()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormProduto")
        loForm = CREATEOBJECT("FormProduto")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Produtos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormTam - Abre formulario de cadastro de Tamanhos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTam()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTam")
        loForm = CREATEOBJECT("FormTam")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tamanhos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tamanhos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormProcessamentoBloqueioContas - Abre formulario de processamento de bloqueio/desbloqueio de contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormProcessamentoBloqueioContas()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        loForm = CREATEOBJECT("FormProcessamentoBloqueioContas")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento de Bloqueio de Contas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Processamento de Bloqueio de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirRelPlanoContas - Abre formulario de relatorio de Plano de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirRelPlanoContas()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRelPlanoContas")
        loForm = CREATEOBJECT("FormRelPlanoContas")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Plano de Contas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Plano de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigregli - Abre formulario de impressao de relatorios/etiquetas de producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigregli(par_nOrdem, par_oParentForm)
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario passando parametros opcionais
        IF PCOUNT() = 0
            GarantirClasse("Formsigregli")
            loForm = CREATEOBJECT("Formsigregli")
        ELSE
            GarantirClasse("Formsigregli")
            loForm = CREATEOBJECT("Formsigregli", par_nOrdem, par_oParentForm)
        ENDIF

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Relat" + CHR(243) + "rios/Etiquetas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Relat" + CHR(243) + "rios/Etiquetas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormBloqueioContas - Abre formulario de processamento de bloqueio de contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormBloqueioContas()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        loForm = CREATEOBJECT("FormBloqueioContas")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Bloqueio de Contas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Bloqueio de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormUsu - Abre formulario de cadastro de usuarios
*------------------------------------------------------------------------------
PROCEDURE AbrirFormUsu()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormUsu")
        loForm = CREATEOBJECT("FormUsu")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Usu" + CHR(225) + "rios" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Usu" + CHR(225) + "rios:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormacg - Abre formulario de cadastro de acesso de grupos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormacg()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormAcg")
        loForm = CREATEOBJECT("FormAcg")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Acesso de Grupos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Acesso de Grupos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSrv - Abre formulario de cadastro de servicos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSrv()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSER")
        loForm = CREATEOBJECT("FormSER")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Servi" + CHR(231) + "os" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Servi" + CHR(231) + "os:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormpgr - Abre formulario de Contas a Pagar e Receber
*------------------------------------------------------------------------------
PROCEDURE AbrirFormpgr()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formpgr")
        loForm = CREATEOBJECT("Formpgr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Contas a Pagar/Receber" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Contas a Pagar/Receber:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPGCNB - Abre formulario de Geracao de Arquivos CNAB - Pagamentos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPGCNB()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPGCNB")
        loForm = CREATEOBJECT("FormSIGPGCNB")

        IF VARTYPE(loForm) <> "O"
            MsgErro("Erro ao criar formul" + CHR(225) + "rio de Gera" + CHR(231) + CHR(227) + "o CNAB" + CHR(13) + ;
                   "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        MsgErro("Erro ao abrir Gera" + CHR(231) + CHR(227) + "o CNAB: " + loException.Message, "Erro")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGBLCTA - Abre formulario de Processamento para Bloqueio de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGBLCTA()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSIGBLCTA")
        loForm = CREATEOBJECT("FormSIGBLCTA")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento de Bloqueio" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Processamento de Bloqueio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario (WindowType = 1 na classe ja define como modal)
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigmvcab - Abre formulario de Movimentacao de Estoque/Operacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmvcab()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formsigmvcab")
        loForm = CREATEOBJECT("Formsigmvcab")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Movimenta" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Movimenta" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        * Exibe o formulario
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigatcrp - Abre formulario de relatorio Analitico de Atendimentos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigatcrp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigatcrp")
        loForm = CREATEOBJECT("Formsigatcrp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Anal" + CHR(237) + "tico de Atendimentos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio Anal" + CHR(237) + "tico de Atendimentos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREAUP - Abre formulario de relatorio de Tipos de Autorizacoes de Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREAUP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREAUP")
        loForm = CREATEOBJECT("FormSIGREAUP")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Autoriza" + CHR(231) + CHR(245) + "es" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Tipos de Autoriza" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigopind - Abre formulario de Conta Corrente Individual
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigopind()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigopind")
        loForm = CREATEOBJECT("Formsigopind")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Conta Corrente Individual" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Conta Corrente Individual:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrepes - Abre formulario de relatorio de Posicao de Estoque
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrepes()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrepes")
        loForm = CREATEOBJECT("Formsigrepes")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Posi" + CHR(231) + CHR(227) + "o de Estoque" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Posi" + CHR(231) + CHR(227) + "o de Estoque:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigmvccr - Abre formulario de Conta Corrente Geral
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmvccr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigmvccr")
        loForm = CREATEOBJECT("Formsigmvccr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario Formsigmvccr" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Conta Corrente Geral:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormcfo - Abre formulario de cadastro de CFOP
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcfo()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formcfo")
        loForm = CREATEOBJECT("Formcfo")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de CFOP" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de CFOP:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormccr - Abre formulario de cadastro de Grupos de Conta Corrente
*------------------------------------------------------------------------------
PROCEDURE AbrirFormccr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formccr")
        loForm = CREATEOBJECT("Formccr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Grupos de C/C" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grupos de C/C:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormACE - Abre formulario de Acesso de Empresas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormACE()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormACE")
        loForm = CREATEOBJECT("FormACE")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Acesso de Empresas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Acesso de Empresas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormUfs - Abre formulario de cadastro de Estados (UFs)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormUfs()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormUfs")
        loForm = CREATEOBJECT("FormUfs")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Estados (UFs)" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Estados (UFs):" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigopdivDivisao - Abre Separa Industrializacao (modo Divisao)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigopdivDivisao()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigopdiv")
        loForm = CREATEOBJECT("Formsigopdiv", "D")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Separa Industrializa" + ;
                        CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Separa Industrializa" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigopdivReinicia - Abre Reinicia Industrializacao (modo Reinicio)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigopdivReinicia()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigopdiv")
        loForm = CREATEOBJECT("Formsigopdiv", "R")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Reinicia Industrializa" + ;
                        CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Reinicia Industrializa" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGMDETQ - Abre formulario de Mudanca de Cor/Tamanho de Etiqueta
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGMDETQ()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGMDETQ")
        loForm = CREATEOBJECT("FormSIGMDETQ")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Muda Cor/Tamanho Etiqueta" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Muda Cor/Tamanho Etiqueta:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigAcCcr - Abre formulario de Acesso a Conta Corrente
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigAcCcr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGACGCT")
        loForm = CREATEOBJECT("FormSIGACGCT")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Acesso a Conta Corrente" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Acesso a Conta Corrente:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREVIS - Abre formulario de Relatorio de Visitas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREVIS()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREVIS")
        loForm = CREATEOBJECT("FormSIGREVIS")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Visitas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Visitas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrevto - Abre formulario de Relatorio Total Por Operacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrevto()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrevto")
        loForm = CREATEOBJECT("Formsigrevto")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio Total Por Opera" + ;
                        CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio Total Por Opera" + ;
                     CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReAac - Abre formulario de Relatorio do Log de Acessos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReAac()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReAac")
        loForm = CREATEOBJECT("FormSigReAac")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio do Log de Acessos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio do Log de Acessos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREADS - Abre formulario de Relatorio de Descontos/Acrescimos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREADS()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREADS")
        loForm = CREATEOBJECT("FormSIGREADS")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Descontos/Acr" + ;
                        CHR(233) + "scimos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Descontos/Acr" + ;
                     CHR(233) + "scimos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREAEG - Abre formulario de Analise de Estoque por Grande Grupo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREAEG()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREAEG")
        loForm = CREATEOBJECT("FormSIGREAEG")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar An" + CHR(225) + "lise de Estoque por Grande Grupo" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir An" + CHR(225) + "lise de Estoque por Grande Grupo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREAGV - Abre formulario de Acompanhamento Por Grupo de Venda
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREAGV()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREAGV")
        loForm = CREATEOBJECT("FormSIGREAGV")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Acompanhamento Por Grupo de Venda" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Acompanhamento Por Grupo de Venda:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigReAiv - Abre formulario de Analise Entre Inventarios
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReAiv()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReAiv")
        loForm = CREATEOBJECT("FormSigReAiv")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar An" + CHR(225) + "lise Entre Invent" + CHR(225) + "rios" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir An" + CHR(225) + "lise Entre Invent" + CHR(225) + "rios:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigreani - Abre formulario de Relatorio de Aniversariantes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreani()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreani")
        loForm = CREATEOBJECT("Formsigreani")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Aniversariantes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Aniversariantes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigreanr - Abre formulario de Relatorio de Resultados
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreanr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreanr")
        loForm = CREATEOBJECT("Formsigreanr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Resultados" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Resultados:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigreapp - Abre formulario de Relatorio de Analise a Pagar/Receber
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreapp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreapp")
        loForm = CREATEOBJECT("Formsigreapp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de An" + CHR(225) + "lise a Pagar / Receber" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de An" + CHR(225) + "lise a Pagar / Receber:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREAPR - Abre formulario de Relatorio de Alteracoes de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREAPR()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREAPR")
        loForm = CREATEOBJECT("FormSIGREAPR")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Altera" + CHR(231) + ;
                        CHR(245) + "es de Produtos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Altera" + CHR(231) + ;
                     CHR(245) + "es de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigReAtm - Abre formulario de Analise por Tipo de Material
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReAtm()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReAtm")
        loForm = CREATEOBJECT("FormSigReAtm")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar An" + CHR(225) + "lise por Tipo de Material" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir An" + CHR(225) + "lise por Tipo de Material:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigreato - Abre formulario de Analise de Estoque por Tipo de Operacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreato()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreato")
        loForm = CREATEOBJECT("Formsigreato")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar An" + CHR(225) + "lise de Estoque por Tipo de Opera" + ;
                        CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir An" + CHR(225) + "lise de Estoque por Tipo de Opera" + ;
                     CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrebal - Abre formulario de Relatorio de Balanco
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrebal()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrebal")
        loForm = CREATEOBJECT("Formsigrebal")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Balan" + CHR(231) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Balan" + CHR(231) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigReCgc - Abre formulario de Relatorio Generico de Compras
*   Parametros Grupo e Conta sao passados vazios ao abrir pelo menu;
*   o subtitulo do relatorio exibe apenas "GRUPO : /CONTA : " neste caso.
*   Para abrir com contexto especifico, chamar diretamente com os parametros.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReCgc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReCgc")
        loForm = CREATEOBJECT("FormSigReCgc", "", "")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio Gen" + CHR(233) + "rico de Compras" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio Gen" + CHR(233) + "rico de Compras:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecgp - Abre formulario de Relatorio de Composicao de Produtos
*   Abre standalone (sem form pai); tipo 5 requer form pai com filtro de
*   operacao. Para abrir com contexto especifico, chamar com par_oParentForm.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecgp(par_oParentForm)
    LOCAL loForm, loException

    TRY
        IF VARTYPE(par_oParentForm) = "O"
            GarantirClasse("Formsigrecgp")
            loForm = CREATEOBJECT("Formsigrecgp", par_oParentForm)
        ELSE
            GarantirClasse("Formsigrecgp")
            loForm = CREATEOBJECT("Formsigrecgp")
        ENDIF

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Composi" + ;
                CHR(231) + CHR(227) + "o de Produtos" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Composi" + ;
                     CHR(231) + CHR(227) + "o de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigreche - Abre formulario de Relatorio de Cheques
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreche()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreche")
        loForm = CREATEOBJECT("Formsigreche")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Cheques" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrechp - Abre formulario de Relatorio de Cheques Pendentes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrechp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrechp")
        loForm = CREATEOBJECT("Formsigrechp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Cheques Pendentes" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Cheques Pendentes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecmc - Abre relatorio de Clientes que Mais/Menos/Nao Compram
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecmc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecmc")
        loForm = CREATEOBJECT("Formsigrecmc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Clientes que " + ;
                "Mais/Menos/N" + CHR(227) + "o Compram" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Clientes que " + ;
                     "Mais/Menos/N" + CHR(227) + "o Compram:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecmm - Abre formulario de Relatorio de Mapa de Comissao Por Vendedor
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecmm()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecmm")
        loForm = CREATEOBJECT("Formsigrecmm")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Mapa de Comiss" + ;
                        CHR(227) + "o Por Vendedor" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Mapa de Comiss" + ;
                     CHR(227) + "o Por Vendedor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


PROCEDURE AbrirFormSigReCmp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReCmp")
        loForm = CREATEOBJECT("FormSigReCmp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Listagem de Composi" + CHR(231) + CHR(227) + ;
                        "o Por Movimenta" + CHR(231) + CHR(227) + "o/OP" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Listagem de Composi" + CHR(231) + CHR(227) + ;
                     "o Por Movimenta" + CHR(231) + CHR(227) + "o/OP:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGRECMV - Abre formulario de Relatorio CMV - Custo Medio de Venda
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGRECMV()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGRECMV")
        loForm = CREATEOBJECT("FormSIGRECMV")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio CMV - Custo M" + ;
                        CHR(233) + "dio de Venda" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio CMV - Custo M" + ;
                     CHR(233) + "dio de Venda:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGRECND - Abre formulario de Relatorio de Posicao de Lancamentos Nao Conciliados
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGRECND()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGRECND")
        loForm = CREATEOBJECT("FormSIGRECND")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Posi" + ;
                        CHR(231) + CHR(227) + "o de Lan" + CHR(231) + ;
                        "amentos N" + CHR(227) + "o Conciliados" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Posi" + ;
                     CHR(231) + CHR(227) + "o de Lan" + CHR(231) + ;
                     "amentos N" + CHR(227) + "o Conciliados:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecnt - Abre formulario de Relatorio de Contagem por Localizacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecnt()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecnt")
        loForm = CREATEOBJECT("Formsigrecnt")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Contagem por " + ;
                        "Localiza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Contagem por " + ;
                     "Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecrf - Abre formulario de Relatorio de Contagem por Referencia
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecrf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecrf")
        loForm = CREATEOBJECT("Formsigrecrf")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Contagem por " + ;
                        "Refer" + CHR(234) + "ncia" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Contagem por " + ;
                     "Refer" + CHR(234) + "ncia:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecog - Abre formulario de Relatorio de Comissao por Grupo de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecog()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecog")
        loForm = CREATEOBJECT("Formsigrecog")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Comiss" + CHR(227) + ;
                        "o por Grupo de Produto" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Comiss" + CHR(227) + ;
                     "o por Grupo de Produto:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecom - Abre formulario de Relatorio de Comissao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecom()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecom")
        loForm = CREATEOBJECT("Formsigrecom")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Comiss" + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Comiss" + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecop - Abre formulario de Relatorio de Comissoes por Recebimento
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecop()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecop")
        loForm = CREATEOBJECT("Formsigrecop")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Comiss" + CHR(245) + "es por Recebimento" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Comiss" + CHR(245) + "es por Recebimento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecor - Abre formulario de Relatorio de Comissao Pendente por Vendedor
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecor()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecor")
        loForm = CREATEOBJECT("Formsigrecor")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Comiss" + ;
                        CHR(227) + "o Pendente por Vendedor" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Comiss" + ;
                     CHR(227) + "o Pendente por Vendedor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecpe - Abre formulario de Relatorio de Divergencias em Estoques
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecpe()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecpe")
        loForm = CREATEOBJECT("Formsigrecpe")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Diverg" + CHR(234) + ;
                        "ncias em Estoques" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Diverg" + CHR(234) + ;
                     "ncias em Estoques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGRECPM - Abre formulario de Relatorio de Composicao por OP
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGRECPM()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGRECPM")
        loForm = CREATEOBJECT("FormSIGRECPM")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Listagem de Composi" + CHR(231) + CHR(227) + ;
                        "o por OP" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Listagem de Composi" + CHR(231) + CHR(227) + ;
                     "o por OP:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecpr - Abre formulario de Relatorio de Cheques Prorrogados
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecpr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecpr")
        loForm = CREATEOBJECT("Formsigrecpr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Cheques Prorrogados" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Cheques Prorrogados:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecrp - Abre formulario de Relatorio de Debitos/Creditos Pendentes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecrp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecrp")
        loForm = CREATEOBJECT("Formsigrecrp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de D" + CHR(233) + ;
                        "bitos/Cr" + CHR(233) + "ditos Pendentes" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de D" + CHR(233) + ;
                     "bitos/Cr" + CHR(233) + "ditos Pendentes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrecrt - Abre relatorio de Cheques da Carteira
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrecrt()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecrt")
        loForm = CREATEOBJECT("Formsigrecrt")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Cheques Da Carteira" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Cheques Da Carteira:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


PROCEDURE AbrirFormsigrecsm()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrecsm")
        loForm = CREATEOBJECT("Formsigrecsm")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Comiss" + CHR(227) + ;
                        "o por Condi" + CHR(231) + CHR(227) + "o de Pagamento" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Comiss" + CHR(227) + ;
                     "o por Condi" + CHR(231) + CHR(227) + "o de Pagamento:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrectc - Abre formulario de relatorio de Movimentacao de Cartoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrectc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrectc")
        loForm = CREATEOBJECT("Formsigrectc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                        "o de Cart" + CHR(245) + "es" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                     "o de Cart" + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGRECTP - Abre formulario de relatorio de Cotacao de Compras
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGRECTP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGRECTP")
        loForm = CREATEOBJECT("FormSIGRECTP")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Cota" + CHR(231) + CHR(227) + ;
                        "o de Compras" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Cota" + CHR(231) + CHR(227) + ;
                     "o de Compras:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigReDdp - Abre formulario de Relatorio Demonstrativo de Balanco
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReDdp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReDdp")
        loForm = CREATEOBJECT("FormSigReDdp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio Demonstrativo de Balan" + CHR(231) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio Demonstrativo de Balan" + CHR(231) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREDES - Abre formulario de Relatorio de Cotas de Desconto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREDES()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREDES")
        loForm = CREATEOBJECT("FormSIGREDES")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Cotas de Desconto" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Cotas de Desconto:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigredoc - Abre formulario de Impressao de Documento
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigredoc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigredoc")
        loForm = CREATEOBJECT("Formsigredoc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Documento" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Documento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReDpD - Abre formulario de Relatorio de Analise de Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReDpD()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReDpD")
        loForm = CREATEOBJECT("FormSigReDpD")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de An" + CHR(225) + ;
                        "lise de Produ" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de An" + CHR(225) + ;
                     "lise de Produ" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigredtv - Abre formulario de Demonstrativo de Conta Corrente (Tipo=1)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigredtv()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigredtv")
        loForm = CREATEOBJECT("Formsigredtv", 1)

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Demonstrativo de Conta Corrente" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Demonstrativo de Conta Corrente:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigremat - Abre formulario de Mapa de Contas (Tipo=2)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigremat()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigredtv")
        loForm = CREATEOBJECT("Formsigredtv", 2)

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Mapa de Contas" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Mapa de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReEch()
    MsgAviso("Emiss" + CHR(227) + "o de Cheque deve ser aberta a partir do m" + ;
             CHR(243) + "dulo Contas a Pagar." + CHR(13) + CHR(13) + ;
             "Acesse: Movimentos > Contas a Pagar e selecione um t" + ;
             CHR(237) + "tulo para emitir o cheque.", ;
             "Emiss" + CHR(227) + "o de Cheque")
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREEGG - Abre formulario de Posicao de Estoque por Grande Grupo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREEGG()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREEGG")
        loForm = CREATEOBJECT("FormSIGREEGG")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Posi" + CHR(231) + CHR(227) + "o de Estoque por Grande Grupo" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Posi" + CHR(231) + CHR(227) + "o de Estoque por Grande Grupo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreegp - Abre formulario de Posicao de Estoque por Grupo de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreegp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreegp")
        loForm = CREATEOBJECT("Formsigreegp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Posi" + CHR(231) + CHR(227) + "o de Estoque por Grupo de Produto" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Posi" + CHR(231) + CHR(227) + "o de Estoque por Grupo de Produto:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreeqe - Abre relatorio de Posicao de Etiquetas por Empresa
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreeqe()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreeqe")
        loForm = CREATEOBJECT("Formsigreeqe")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Posi" + CHR(231) + CHR(227) + "o de Etiquetas por Empresa" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Posi" + CHR(231) + CHR(227) + "o de Etiquetas por Empresa:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREEQR - Abre relatorio de Posicao de Estoque Retroativo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREEQR()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREEQR")
        loForm = CREATEOBJECT("FormSIGREEQR")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Posi" + CHR(231) + CHR(227) + "o de Estoque Retroativo" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Posi" + CHR(231) + CHR(227) + "o de Estoque Retroativo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReEsp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReEsp")
        loForm = CREATEOBJECT("FormSigReEsp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Estat" + CHR(237) + "stica de Pedidos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Estat" + CHR(237) + "stica de Pedidos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReEtl - Abre formulario de relatorio de Estoque Por Localizacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReEtl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReEtl")
        loForm = CREATEOBJECT("FormSigReEtl")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Estoque Por Localiza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Estoque Por Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREEUN - Abre relatorio de Posicao de Estoque por Unidade
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREEUN()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREEUN")
        loForm = CREATEOBJECT("FormSIGREEUN")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Posi" + CHR(231) + CHR(227) + "o de Estoque por Unidade" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Posi" + CHR(231) + CHR(227) + "o de Estoque por Unidade:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReEvd - Abre relatorio Demonstrativo de Envelopes Duplicados
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReEvd()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReEvd")
        loForm = CREATEOBJECT("FormSigReEvd")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Demonstrativo de Envelopes Duplicados" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Demonstrativo de Envelopes Duplicados:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrefc2 - Abre formulario de relatorio de Fechamento de Caixa
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrefc2()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrefc2")
        loForm = CREATEOBJECT("Formsigrefc2")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fechamento de Caixa" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Fechamento de Caixa:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrefcx - Abre relatorio Fechamento de Caixa (completo)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrefcx()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrefcx")
        loForm = CREATEOBJECT("Formsigrefcx")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fechamento de Caixa" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Fechamento de Caixa:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrefcd - Abre relatorio Informativo de Vendas Diarias
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrefcd()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrefcd")
        loForm = CREATEOBJECT("Formsigrefcd")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio Informativo de Vendas Di" + ;
                CHR(225) + "rias" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio Informativo de Vendas Di" + ;
                     CHR(225) + "rias:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrefec - Abre relatorio Fechamento de Caixa (migrado de SIGREFEC.SCX)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrefec()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrefec")
        loForm = CREATEOBJECT("Formsigrefec")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fechamento de Caixa" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Fechamento de Caixa:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreffi - Abre relatorio de Fluxo Financeiro Analitico
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreffi()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreffi")
        loForm = CREATEOBJECT("Formsigreffi")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fluxo Financeiro - Anal" + CHR(237) + "tico" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Fluxo Financeiro - Anal" + CHR(237) + "tico:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreffn - Abre relatorio de Fluxo Financeiro Sintetico
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreffn()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreffn")
        loForm = CREATEOBJECT("Formsigreffn")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fluxo Financeiro - Sint" + CHR(233) + "tico" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Fluxo Financeiro - Sint" + CHR(233) + "tico:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREFUN - Abre relatorio de Relacao de Tubos Fundicao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREFUN()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREFUN")
        loForm = CREATEOBJECT("FormSIGREFUN")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Rela" + CHR(231) + CHR(227) + "o Tubos Fundi" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Rela" + CHR(231) + CHR(227) + "o Tubos Fundi" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREFXV - Abre formulario de Relatorio de Posicao de Estoque por Grupo/Faixa de Valor
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREFXV()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREFXV")
        loForm = CREATEOBJECT("FormSIGREFXV")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Posi" + CHR(231) + CHR(227) + ;
                "o de Estoque por Grupo/Faixa de Valor" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Posi" + CHR(231) + CHR(227) + ;
                     "o de Estoque por Grupo/Faixa de Valor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREGDP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREGDP")
        loForm = CREATEOBJECT("FormSIGREGDP")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Emiss" + CHR(227) + ;
                "o Global de Duplicatas/Boletos" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Emiss" + CHR(227) + "o Global de Duplicatas/Boletos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigregnf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigregnf")
        loForm = CREATEOBJECT("Formsigregnf")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Emiss" + CHR(227) + ;
                "o Global de Nota Fiscal" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Emiss" + CHR(227) + "o Global de Nota Fiscal:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrehbr - Abre formulario de Relatorio Codigos de Barras Por Estoque
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrehbr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrehbr")
        loForm = CREATEOBJECT("Formsigrehbr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de C" + CHR(243) + ;
                "digos de Barras Por Estoque" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir C" + CHR(243) + "digos de Barras Por Estoque:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREHCP - Abre formulario de Relatorio Historico de Custo de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREHCP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREHCP")
        loForm = CREATEOBJECT("FormSIGREHCP")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Hist" + CHR(243) + ;
                "rico de Custo de Produtos" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Hist" + CHR(243) + "rico de Custo de Produtos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReHev - Abre formulario de relatorio Historico de Envelopes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReHev()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReHev")
        loForm = CREATEOBJECT("FormSigReHev")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Hist" + CHR(243) + "rico de Envelopes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Hist" + CHR(243) + "rico de Envelopes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGREHPE - Abre formulario de relatorio Resumo de Cheques Pendentes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREHPE()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREHPE")
        loForm = CREATEOBJECT("FormSIGREHPE")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Resumo de Cheques Pendentes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Resumo de Cheques Pendentes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigrehpr - Abre formulario de relatorio Historico de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrehpr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrehpr")
        loForm = CREATEOBJECT("Formsigrehpr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Hist" + CHR(243) + ;
                       "rico de Produtos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Hist" + CHR(243) + "rico de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrehtc - Abre formulario de Relatorio de Cheques Emitidos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrehtc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrehtc")
        loForm = CREATEOBJECT("Formsigrehtc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cheques Emitidos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cheques Emitidos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREIDC - Abre formulario de Relatorio de Identificacao de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREIDC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREIDC")
        loForm = CREATEOBJECT("FormSIGREIDC")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Identifica" + ;
                        CHR(231) + CHR(227) + "o de Contas" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Identifica" + ;
                     CHR(231) + CHR(227) + "o de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReIdt - Abre formulario de Impressao de Documento de Titulo
* Parametros opcionais: pEmp, pDop, pNum, pNumF, pDir
* (Normalmente chamado por outros forms com parametros pre-preenchidos)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReIdt(par_pEmp, par_pDop, par_pNum, par_pNumF, par_pDir)
    LOCAL loForm, loException
    LOCAL loc_cEmp, loc_cDop, loc_cNum, loc_nNumF, loc_cDir

    loc_cEmp  = IIF(TYPE("par_pEmp")  = "C", par_pEmp,  "")
    loc_cDop  = IIF(TYPE("par_pDop")  = "C", par_pDop,  "")
    loc_cNum  = IIF(TYPE("par_pNum")  = "C", par_pNum,  "")
    loc_nNumF = IIF(TYPE("par_pNumF") = "N", par_pNumF, 0)
    loc_cDir  = IIF(TYPE("par_pDir")  = "C", par_pDir,  "")

    TRY
        GarantirClasse("FormSigReIdt")
        loForm = CREATEOBJECT("FormSigReIdt", "", loc_cEmp, loc_cDop, loc_cNum, loc_nNumF, loc_cDir)

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + ;
                        CHR(227) + "o de Documento de T" + CHR(237) + "tulo" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Documento de T" + CHR(237) + "tulo:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReIfp - Abre formulario de Relatorio de Falhas / Perdas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReIfp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReIfp")
        loForm = CREATEOBJECT("FormSigReIfp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Falhas / Perdas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Falhas / Perdas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreifx - Abre formulario de impressao de documentos comerciais
*   NOTA: Normalmente chamado por formularios de movimento (SigMvCab) com
*   parametros do documento. Abertura via menu usa empresa corrente sem doc.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreifx(par_cDop, par_nNum)
    LOCAL loForm, loException, loc_cDop, loc_nNum

    *-- Erro376: Operacao/Numero opcionais (pelo menu ficam vazios, como antes);
    *-- permitem abrir o documento direto: AbrirFormsigreifx("VENDA", 19)
    loc_cDop = IIF(VARTYPE(par_cDop) = "C", par_cDop, "")
    loc_nNum = IIF(VARTYPE(par_nNum) = "N", par_nNum, 0)

    TRY
        GarantirClasse("Formsigreifx")
        loForm = CREATEOBJECT("Formsigreifx", ;
            go_4c_Sistema.cCodEmpresa, loc_cDop, loc_nNum, 0, .F.)

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Impress" + CHR(227) + "o de Documentos Comerciais" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Documentos Comerciais:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReIiv - Abre formulario de Impressao de Invoice
*   NOTA: Chamado por formularios de movimento com parametros do pedido.
*   par_pEmp   = Codigo da empresa (3 chars)
*   par_pDop   = Codigo da operacao (20 chars)
*   par_nNum   = Numero do pedido
*   par_nTpImp = Tipo de impressao (1=preview, 2=imprimir, 3=auto, 4=prompt+impr)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReIiv(par_pEmp, par_pDop, par_nNum, par_nTpImp)
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReIiv")
        loForm = CREATEOBJECT("FormSigReIiv", par_pEmp, par_pDop, par_nNum, par_nTpImp)

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Impress" + CHR(227) + "o de Invoice" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Invoice:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreimc - Abre formulario de Impressao de Cartas
* Aceita parametros opcionais passados de outro formulario (ex: NF de origem)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreimc(par_cEmp, par_cSerie, par_dEmisDe, par_dEmisAte, ;
                             par_cEDNs, par_cNotaIni, par_cNotaFim)
    LOCAL loForm, loException

    TRY
        IF PCOUNT() = 0
            GarantirClasse("Formsigreimc")
            loForm = CREATEOBJECT("Formsigreimc")
        ELSE
            GarantirClasse("Formsigreimc")
            loForm = CREATEOBJECT("Formsigreimc", par_cEmp, par_cSerie, ;
                        par_dEmisDe, par_dEmisAte, par_cEDNs, par_cNotaIni, par_cNotaFim)
        ENDIF

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Impress" + CHR(227) + "o de Cartas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Cartas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreimp - Abre formulario de Relatorio Comparativo de Impostos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreimp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreimp")
        loForm = CREATEOBJECT("Formsigreimp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio Comparativo de Impostos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio Comparativo de Impostos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreinr - Abre formulario de Relatorio de Inventario
* Requer numero do balanco (consulta o mais recente do banco)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreinr()
    LOCAL loForm, loException, loc_nNumBal, loc_nResult, lcEmpr, loc_cInput
    loc_nNumBal = 0

    TRY
        lcEmpr = go_4c_Sistema.cCodEmpresa
        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT MAX(Codigos) AS UltBal FROM SigCdBal WHERE Emps = ?lcEmpr", ;
            "cursor_4c_sigreinr_bal")
        IF loc_nResult > 0 AND USED("cursor_4c_sigreinr_bal")
            SELECT cursor_4c_sigreinr_bal
            GO TOP
            IF !EOF() AND !ISNULL(cursor_4c_sigreinr_bal.UltBal)
                loc_nNumBal = cursor_4c_sigreinr_bal.UltBal
            ENDIF
            USE IN cursor_4c_sigreinr_bal
        ENDIF
    CATCH TO loException
        MsgErro(loException.Message, "Erro")
    ENDTRY

    IF loc_nNumBal <= 0
        loc_cInput = INPUTBOX("Informe o n" + CHR(250) + "mero do Invent" + CHR(225) + "rio:", ;
            "Invent" + CHR(225) + "rio", "")
        IF EMPTY(loc_cInput)
            RETURN
        ENDIF
        loc_nNumBal = VAL(loc_cInput)
        IF loc_nNumBal <= 0
            RETURN
        ENDIF
    ENDIF

    TRY
        GarantirClasse("Formsigreinr")
        loForm = CREATEOBJECT("Formsigreinr", loc_nNumBal)
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Invent" + CHR(225) + "rio" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Invent" + CHR(225) + "rio:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReInv - Abre formulario de Relatorio de Inventario de Estoque
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReInv()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReInv")
        loForm = CREATEOBJECT("FormSigReInv")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Invent" + CHR(225) + "rio de Estoque" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Invent" + CHR(225) + "rio de Estoque:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigreipe - Abre formulario de Impressao de Etiquetas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigreipe()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigreipe")
        loForm = CREATEOBJECT("Formsigreipe")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Etiquetas" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Etiquetas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReIpr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReIpr")
        loForm = CREATEOBJECT("FormSigReIpr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Mailing" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Mailing:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREIPS - Abre formulario de Impressao de Etiquetas - Mala Direta
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREIPS()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREIPS")
        loForm = CREATEOBJECT("FormSIGREIPS")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Etiquetas - Mala Direta" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Etiquetas - Mala Direta:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReIr1 - Abre formulario de Relatorio de Balanco de Inventario
* Consulta o balanco mais recente da empresa; solicita numero manualmente se
* nao houver registro em SigCdBal.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReIr1()
    LOCAL loForm, loException, loc_nNumBal, loc_nResult, lcEmpr, loc_cInput
    loc_nNumBal = 0

    TRY
        lcEmpr = go_4c_Sistema.cCodEmpresa
        loc_nResult = SQLEXEC(gnConnHandle, ;
            "SELECT MAX(Codigos) AS UltBal FROM SigCdBal WHERE Emps = ?lcEmpr", ;
            "cursor_4c_sigreir1_bal")
        IF loc_nResult > 0 AND USED("cursor_4c_sigreir1_bal")
            SELECT cursor_4c_sigreir1_bal
            GO TOP
            IF !EOF() AND !ISNULL(cursor_4c_sigreir1_bal.UltBal)
                loc_nNumBal = cursor_4c_sigreir1_bal.UltBal
            ENDIF
            USE IN cursor_4c_sigreir1_bal
        ENDIF
    CATCH TO loException
        MsgErro(loException.Message, "Erro")
    ENDTRY

    IF loc_nNumBal <= 0
        loc_cInput = INPUTBOX("Informe o n" + CHR(250) + "mero do Balan" + CHR(231) + "o:", ;
            "Balan" + CHR(231) + "o de Invent" + CHR(225) + "rio", "")
        IF EMPTY(loc_cInput)
            RETURN
        ENDIF
        loc_nNumBal = VAL(loc_cInput)
        IF loc_nNumBal <= 0
            RETURN
        ENDIF
    ENDIF

    TRY
        GarantirClasse("FormSigReIr1")
        loForm = CREATEOBJECT("FormSigReIr1", loc_nNumBal)
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Balan" + CHR(231) + ;
                "o de Invent" + CHR(225) + "rio" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Balan" + CHR(231) + ;
                     "o de Invent" + CHR(225) + "rio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigpdmp7 - Abre formulario de Movimentacao por Funcionario
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigpdmp7()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigpdmp7")
        loForm = CREATEOBJECT("Formsigpdmp7")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Movimenta" + CHR(231) + CHR(227) + "o por Funcion" + CHR(225) + "rio" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Movimenta" + CHR(231) + CHR(227) + "o por Funcion" + CHR(225) + "rio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPdMpf - Abre form de filtro de Movimentacoes de Producao por Funcionario
* O form de filtro coleta periodo/operacao/grupo/conta e abre FormSigPdMp7 com resultados
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPdMpf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPdMpf")
        loForm = CREATEOBJECT("FormSigPdMpf")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Movimenta" + CHR(231) + ;
                        CHR(227) + "o por Funcion" + CHR(225) + "rio" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Movimenta" + CHR(231) + ;
                     CHR(227) + "o por Funcion" + CHR(225) + "rio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGPDPNS - Abre formulario de Consulta de Pendentes
* NOTA: Form requer chave de sessao (pKey). Chamado sem parametro do menu,
*       exibe form vazio; uso tipico e via chamada programatica com pKey.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPDPNS()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPDPNS")
        loForm = CREATEOBJECT("FormSIGPDPNS", "")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Pendentes" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Pendentes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrAop - Abre formulario de Alteracao de Quantidade da O.P.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrAop()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrAop")
        loForm = CREATEOBJECT("FormSigPrAop")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Altera" + CHR(231) + CHR(227) + "o de Quantidade da O.P." + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Altera" + CHR(231) + CHR(227) + "o de Quantidade da O.P.:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrApr - Abre formulario de Reajuste de Precificacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrApr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrApr")
        loForm = CREATEOBJECT("FormSigPrApr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Reajuste de Precifica" + CHR(231) + CHR(227) + "o." + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Reajuste de Precifica" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigPrCcc - Abre formulario de Recalculo de Saldos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrCcc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrCcc")
        loForm = CREATEOBJECT("FormSigPrCcc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Saldos." + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Saldos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrCcp - Abre formulario de Recalculo de Precos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrCcp()
    LOCAL loc_oForm, loc_oErro
    TRY
        GarantirClasse("Formsigprccp")
        loc_oForm = CREATEOBJECT("Formsigprccp")
        IF VARTYPE(loc_oForm) <> "O"
            MsgErro("Erro ao criar formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Pre" + CHR(231) + "os.", "Erro")
        ENDIF
    CATCH TO loc_oErro
        MsgErro("Erro ao abrir Rec" + CHR(225) + "lculo de Pre" + CHR(231) + "os: " + loc_oErro.Message, "Erro")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRCCR - Abre formulario de impressao de Produtos com Preco Alterado
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRCCR()
    LOCAL loc_oForm, loc_oErro
    TRY
        GarantirClasse("FormSIGPRCCR")
        loc_oForm = CREATEOBJECT("FormSIGPRCCR")
        IF VARTYPE(loc_oForm) <> "O"
            MsgErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + ;
                    "o de Produtos com Pre" + CHR(231) + "os alterados." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF
    CATCH TO loc_oErro
        MsgErro("Erro ao abrir Impress" + CHR(227) + "o de Produtos com Pre" + CHR(231) + ;
                "os alterados:" + CHR(13) + CHR(13) + ;
                "Erro: " + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGMVDOC - Abre Emissao do Documento (faixa de Nota Fiscal)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGMVDOC()
    LOCAL loc_oForm, loc_oErro

    TRY
        GarantirClasse("FormSIGMVDOC")
        loc_oForm = CREATEOBJECT("FormSIGMVDOC")
        IF VARTYPE(loc_oForm) <> "O"
            MsgErro("Erro ao criar formul" + CHR(225) + "rio de Emiss" + CHR(227) + ;
                    "o do Documento." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF
    CATCH TO loc_oErro
        MsgErro("Erro ao abrir Emiss" + CHR(227) + "o do Documento:" + CHR(13) + CHR(13) + ;
                "Erro: " + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigPrCfn - Abre calculadora de Calculo de Juros
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrCfn()
    LOCAL loc_oForm, loc_oErro

    TRY
        GarantirClasse("FormSigPrCfn")
        loc_oForm = CREATEOBJECT("FormSigPrCfn")

        IF VARTYPE(loc_oForm) <> "O"
            MsgErro("Erro ao criar formul" + CHR(225) + "rio de C" + CHR(225) + ;
                    "lculo de Juros." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF

    CATCH TO loc_oErro
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir C" + CHR(225) + "lculo de Juros:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loc_oErro.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                     "Procedure: " + loc_oErro.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGPRCNB - Abre formulario de Geracao de Arquivos CNAB Cobranca
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRCNB()
    LOCAL loc_oForm, loc_oErro
    TRY
        GarantirClasse("FormSIGPRCNB")
        loc_oForm = CREATEOBJECT("FormSIGPRCNB")
        IF VARTYPE(loc_oForm) <> "O"
            MsgErro("Erro ao criar formul" + CHR(225) + "rio de Gera" + CHR(231) + ;
                    CHR(227) + "o CNAB Cobran" + CHR(231) + "a." + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF
    CATCH TO loc_oErro
        MsgErro("Erro ao abrir Gera" + CHR(231) + CHR(227) + "o CNAB Cobran" + CHR(231) + "a:" + ;
                CHR(13) + CHR(13) + ;
                "Erro: " + loc_oErro.Message + CHR(13) + ;
                "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                "Procedure: " + loc_oErro.Procedure, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigprcom - Abre formulario de Estoque Maximo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprcom()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprcom")
        loForm = CREATEOBJECT("Formsigprcom")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Estoque M" + CHR(225) + "ximo" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Estoque M" + CHR(225) + "ximo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprcpd - Abre formulario de Capacidade Produtiva
* Nota: este form recebe parametros (fase, unidade, data, codigo) quando chamado
* de telas de planejamento. Sem parametros, abre com data corrente e codigo 0.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprcpd()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprcpd")
        loForm = CREATEOBJECT("Formsigprcpd", "", "", DATE(), 0)

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Capacidade Produtiva" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Capacidade Produtiva:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprdis - Abre formulario de Distribuicao de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprdis()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprdis")
        loForm = CREATEOBJECT("Formsigprdis")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Distribui" + CHR(231) + CHR(227) + "o de Produtos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Distribui" + CHR(231) + CHR(227) + "o de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrCtr - Abre formulario de Controle de Movimentacoes por XML
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrCtr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrCtr")
        loForm = CREATEOBJECT("FormSigPrCtr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Controle de Movimenta" + CHR(231) + CHR(227) + "o por XML" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Controle de Movimenta" + CHR(231) + CHR(227) + "o por XML:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrDsc - Abre formulario de Montagem de Descricao de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrDsc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrDsc")
        loForm = CREATEOBJECT("FormSigPrDsc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Montagem de Descri" + CHR(231) + CHR(227) + "o de Produtos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Montagem de Descri" + CHR(231) + CHR(227) + "o de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigpres2 - Abre formulario de Pressupostos (consulta movimentos)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigpres2()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formsigpres2")
        loForm = CREATEOBJECT("Formsigpres2")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formsigpres2" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Pressupostos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPREST - Abre utilitario de geracao de estrutura de arquivos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPREST()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPREST")
        loForm = CREATEOBJECT("FormSIGPREST")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Gerar Estrutura" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Gerar Estrutura:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrFem - Abre formulario de Analise de Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrFem()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrFem")
        loForm = CREATEOBJECT("FormSigPrFem")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar An" + CHR(225) + "lise de Produ" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir An" + CHR(225) + "lise de Produ" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrEtq - Abre formulario de Impressao de Etiquetas Selecionadas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrEtq()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrEtq")
        loForm = CREATEOBJECT("FormSigPrEtq")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Etiquetas Selecionadas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Etiquetas Selecionadas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrGlo - Abre formulario de Processamento de O.P.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrGlo()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrGlo")
        loForm = CREATEOBJECT("FormSigPrGlo")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento de O.P." + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Processamento de O.P.:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrGloT - Abre formulario de Processamento Global por Tipo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrGloT()
    LOCAL loForm, loException

    TRY
        *-- par_pTipo=.T. habilita selecao de Tipo de OP (cnt_4c_TipoOp ativo)
        GarantirClasse("FormSigPrGloT")
        loForm = CREATEOBJECT("FormSigPrGloT", .F., .F., .F., .T.)

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento Global por Tipo" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Processamento Global por Tipo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrGlx - Abre formulario de Previa da Globalizacao / Reserva Automatica
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrGlx()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrGlx")
        loForm = CREATEOBJECT("FormSigPrGlx")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Pr" + CHR(233) + "via da Globaliza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Pr" + CHR(233) + "via da Globaliza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrCtc - Abre formulario de Cotacoes por Operacoes (standalone)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrCtc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrCtc")
        loForm = CREATEOBJECT("FormSigPrCtc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cota" + CHR(231) + CHR(245) + "es por Opera" + CHR(231) + CHR(245) + "es" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cota" + CHR(231) + CHR(245) + "es por Opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigprema - Abre formulario de Processamento e Geracao de Email
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprema()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprema")
        loForm = CREATEOBJECT("Formsigprema", "", .F.)

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento e Gera" + CHR(231) + CHR(227) + "o de Email" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Processamento e Gera" + CHR(231) + CHR(227) + "o de Email:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprenv - Abre formulario de Impressao de Etiquetas de Envelopes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprenv()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprenv")
        loForm = CREATEOBJECT("Formsigprenv")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Etiquetas de Envelopes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Etiquetas de Envelopes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrEs1 - Abre formulario Posicao Por Movimentacao (SigPrEs1)
*   Form OPERACIONAL: apresenta filtros, executa consulta em SigMvCab e
*   abre SigPrEs2 com os resultados
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrEs1()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrEs1")
        loForm = CREATEOBJECT("FormSigPrEs1")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Posi" + CHR(231) + CHR(227) + ;
                "o Por Movimenta" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Posi" + CHR(231) + CHR(227) + "o Por Movimenta" + ;
                     CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprftp - Abre formulario de Transferencia e Recebimento FTP
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprftp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprftp")
        loForm = CREATEOBJECT("Formsigprftp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Transfer" + CHR(234) + ;
                        "ncia e Recebimento FTP" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Transfer" + CHR(234) + "ncia e Recebimento FTP:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrGf1 - Abre formulario de Falha x Recuperacao por Mes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrGf1()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrGf1")
        loForm = CREATEOBJECT("FormSigPrGf1")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Falha x Recupera" + ;
                        CHR(231) + CHR(227) + "o por M" + CHR(234) + "s" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Falha x Recupera" + CHR(231) + CHR(227) + "o por M" + CHR(234) + "s:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrGmi - Abre formulario de Geracao de Pedido de Estoque Minimo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrGmi()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrGmi")
        loForm = CREATEOBJECT("FormSigPrGmi")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Gera" + CHR(231) + CHR(227) + "o de Pedido de Estoque M" + CHR(237) + "nimo" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Gera" + CHR(231) + CHR(227) + "o de Pedido de Estoque M" + CHR(237) + "nimo:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrIbb - Abre formulario de Impressao de Boleto Bancario
* Nota: Para uso via menu, abre sem EmpDopNum (form mostra sem dados).
* O uso normal eh via chamada direta de outro form passando EmpDopNum.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrIbb()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrIbb")
        loForm = CREATEOBJECT("FormSigPrIbb")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + ;
                        "o de Boleto Banc" + CHR(225) + "rio" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o de Boleto Banc" + CHR(225) + "rio:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprico - Abre formulario de Mapa Visual do Sistema
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprico()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprico")
        loForm = CREATEOBJECT("Formsigprico")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Mapa Visual do Sistema" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Mapa Visual do Sistema:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrIct - Abre formulario de Integracao Contabil
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrIct()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrIct")
        loForm = CREATEOBJECT("FormSigPrIct")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o Cont" + CHR(225) + "bil" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o Cont" + CHR(225) + "bil:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprila - Abre formulario de Importacao de Planilha
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprila()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprila")
        loForm = CREATEOBJECT("Formsigprila")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Importa" + CHR(231) + CHR(227) + "o de Planilha" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Importa" + CHR(231) + CHR(227) + "o de Planilha:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprima - Abre formulario de Importacao de Imagens de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprima()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprima")
        loForm = CREATEOBJECT("Formsigprima")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Importa" + CHR(231) + CHR(227) + "o de Imagens de Produtos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Importa" + CHR(231) + CHR(227) + "o de Imagens de Produtos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRIMP - Abre formulario de Importacao de Movimentacao de Estoque
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRIMP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRIMP")
        loForm = CREATEOBJECT("FormSIGPRIMP")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Importa" + CHR(231) + CHR(227) + "o de Movimenta" + CHR(231) + CHR(227) + "o de Estoque" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Importa" + CHR(231) + CHR(227) + "o de Movimenta" + CHR(231) + CHR(227) + "o de Estoque:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRINT - Abre formulario de Cadastro de Instrucoes de Impressao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRINT()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRINT")
        loForm = CREATEOBJECT("FormSIGPRINT")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Instru" + CHR(231) + CHR(245) + "es de Impress" + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Instru" + CHR(231) + CHR(245) + "es de Impress" + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrItb - Abre formulario de Integracao Contabil Total
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrItb()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrItb")
        loForm = CREATEOBJECT("FormSigPrItb")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o Cont" + CHR(225) + "bil Total" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o Cont" + CHR(225) + "bil Total:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRLNC - Abre formulario de Cadastro de Lancamentos de C/C
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRLNC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRLNC")
        loForm = CREATEOBJECT("FormSIGPRLNC")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Lan" + CHR(231) + "amentos de C/C" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Lan" + CHR(231) + "amentos de C/C:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrMdc - Abre formulario de Muda Conta
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrMdc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrMdc")
        loForm = CREATEOBJECT("FormSigPrMdc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Muda Conta" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Muda Conta:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprmdp - Abre formulario de Substituicao de Referencias de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprmdp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprmdp")
        loForm = CREATEOBJECT("Formsigprmdp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Substitui" + CHR(231) + CHR(227) + "o de Refer" + CHR(234) + "ncias de Produtos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Substitui" + CHR(231) + CHR(227) + "o de Refer" + CHR(234) + "ncias de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRMEI - Abre formulario de Integracao SIS E-Commerce
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRMEI()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRMEI")
        loForm = CREATEOBJECT("FormSIGPRMEI")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o SIS E-Commerce" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o SIS E-Commerce:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrMlu - Abre formulario de Unificacao de Mala Direta
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrMlu()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrMlu")
        loForm = CREATEOBJECT("FormSigPrMlu")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Unifica" + CHR(231) + CHR(227) + "o de Mala Direta" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Unifica" + CHR(231) + CHR(227) + "o de Mala Direta:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRNSE - Abre formulario de Integracao de NF-e Municipal
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRNSE()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRNSE")
        loForm = CREATEOBJECT("FormSIGPRNSE")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o de NF-e Municipal" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Integra" + CHR(231) + CHR(227) + "o de NF-e Municipal:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigprnfe - Abre formulario de Processamento de NF-e
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprnfe()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprnfe")
        loForm = CREATEOBJECT("Formsigprnfe")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento de NF-e" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Processamento de NF-e:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormsigproef - Abre formulario de Selecao de Transacao TEF
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigproef()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigproef")
        loForm = CREATEOBJECT("Formsigproef")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Sele" + CHR(231) + CHR(227) + "o de Transa" + CHR(231) + CHR(227) + "o TEF" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Sele" + CHR(231) + CHR(227) + "o de Transa" + CHR(231) + CHR(227) + "o TEF:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSigPrPcp - Abre formulario de Priorizacao de Operacoes para PCP
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrPcp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrPcp")
        loForm = CREATEOBJECT("FormSigPrPcp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Prioriza" + CHR(231) + CHR(227) + "o de Opera" + CHR(231) + CHR(245) + "es para PCP" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Prioriza" + CHR(231) + CHR(227) + "o de Opera" + CHR(231) + CHR(245) + "es para PCP:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigPrPpc - Abre formulario de Produtos Por Conta
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrPpc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrPpc")
        loForm = CREATEOBJECT("FormSigPrPpc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Produtos Por Conta" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Produtos Por Conta:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigprpre - Abre formulario de Alteracao de Precos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprpre()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprpre")
        loForm = CREATEOBJECT("Formsigprpre")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Altera" + CHR(231) + CHR(227) + "o de Pre" + CHR(231) + "os" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Altera" + CHR(231) + CHR(227) + "o de Pre" + CHR(231) + "os:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigprrcu - Abre formulario de Recalculo de Custos de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprrcu()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprrcu")
        loForm = CREATEOBJECT("Formsigprrcu")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Custos de Produto" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Custos de Produto:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigPrRet()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrRet")
        loForm = CREATEOBJECT("FormSigPrRet")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Retorno de Estoque/Etiquetas" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Retorno de Estoque/Etiquetas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigPrRss - Abre formulario de Recalculo de Saldos CC (Fila SigOpCls)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrRss()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigPrRss")
        loForm = CREATEOBJECT("FormSigPrRss")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Saldos CC" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Rec" + CHR(225) + "lculo de Saldos CC:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigprsen - Abre utilitario de Gerar e Enviar Senha do Dia
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprsen()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigprsen")
        loForm = CREATEOBJECT("Formsigprsen")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Gerar Senha do Dia" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Gerar Senha do Dia:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRTRF - Abre dialogo de selecao de produtos para ECF
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRTRF()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRTRF")
        loForm = CREATEOBJECT("FormSIGPRTRF")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Rela" + CHR(231) + CHR(227) + "o de Produtos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Rela" + CHR(231) + CHR(227) + "o de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)

        *-- O dialogo fecha com Hide(), nao Release(), para o resultado
        *-- continuar legivel aqui (o Release mata a referencia - medido).
        *-- Quem abre a tela pelo MENU nao tem para onde encaminhar a
        *-- relacao de produtos (no legado ela volta ao form CHAMADOR da
        *-- transmissao ECF), entao aqui so se libera o objeto - e eh o
        *-- chamador que tem de faze-lo, como no FormBuscaAuxiliar.
        loForm.Release()
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormSIGPRVTX - Abre formulario de Importacao de SKUs via planilha Excel
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRVTX()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGPRVTX")
        loForm = CREATEOBJECT("FormSIGPRVTX")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Importa" + CHR(231) + ;
                        CHR(227) + "o de SKUs (VTX)" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Importa" + CHR(231) + ;
                     CHR(227) + "o de SKUs (VTX):" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormACJ - Abre formulario de Cadastro de Acessos de JOB
*------------------------------------------------------------------------------
PROCEDURE AbrirFormACJ()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormACJ")
        loForm = CREATEOBJECT("FormACJ")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Acessos de JOB" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Acessos de JOB:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormAli - Abre formulario de Cadastro de Alineas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormAli()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormAli")
        loForm = CREATEOBJECT("FormAli")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Al" + CHR(237) + "neas" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Al" + CHR(237) + "neas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormARV - Abre formulario de Cadastro de Tipos de Arvore
*------------------------------------------------------------------------------
PROCEDURE AbrirFormARV()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormARV")
        loForm = CREATEOBJECT("FormARV")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de " + CHR(193) + "rvore" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de " + CHR(193) + "rvore:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormBAL - Abre formulario de Inventario/Balanco de Estoque
*------------------------------------------------------------------------------
PROCEDURE AbrirFormBAL()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormBAL")
        loForm = CREATEOBJECT("FormBAL")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Invent" + CHR(225) + "rio/Balan" + CHR(231) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Invent" + CHR(225) + "rio/Balan" + CHR(231) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormBCC - Abre formulario de Bandeiras de Cartao de Credito
*------------------------------------------------------------------------------
PROCEDURE AbrirFormBCC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormBCC")
        loForm = CREATEOBJECT("FormBCC")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormBCC" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Bandeiras de Cart" + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormBch - Abre formulario de Balanco de Cheques
*------------------------------------------------------------------------------
PROCEDURE AbrirFormBch()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormBch")
        loForm = CREATEOBJECT("FormBch")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormBch" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Balan" + CHR(231) + "o de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormBlq - Abre formulario de Cadastro de Bloqueios por Periodo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormBlq()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormBlq")
        loForm = CREATEOBJECT("FormBlq")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormBlq" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Bloqueios por Per" + CHR(237) + "odo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCAD - Abre formulario de Cadastros Gerais (SIGCDCAD)
* Formulario parametrizado: passar par_cTipoCads para filtrar por tipo.
* Sem parametros, abre em modo generico (Buscar mostrara aviso).
* Uso programatico: AbrirFormCAD("CARGO", 10) ou AbrirFormCAD("APONTAMTO")
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCAD(par_cTipoCads, par_nMaxCodCads)
    LOCAL loForm, loException
    LOCAL loc_cTipo, loc_nMaxCod
    loc_cTipo   = IIF(VARTYPE(par_cTipoCads)   = "C", par_cTipoCads,   "")
    loc_nMaxCod = IIF(VARTYPE(par_nMaxCodCads) = "N", par_nMaxCodCads, 20)

    TRY
        GarantirClasse("FormCAD")
        loForm = CREATEOBJECT("FormCAD", loc_cTipo, loc_nMaxCod)

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cadastros Gerais" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Cadastros Gerais:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCAF - Abre formulario de Cancelamento de OP da Fundicao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCAF()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCAF")
        loForm = CREATEOBJECT("FormCAF")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cancelamento de OP" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cancelamento de OP da Fundi" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCtg - Abre formulario de cadastro de Categorias (SigCdCtg)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCtg()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCtg")
        loForm = CREATEOBJECT("FormCtg")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Categorias" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Categorias:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCat - Abre formulario de cadastro de Categorias de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCat()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCat")
        loForm = CREATEOBJECT("FormCat")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Categorias de Produto" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Categorias de Produto:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCCJ - Abre formulario de Calculo de Juros
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCCJ()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCCJ")
        loForm = CREATEOBJECT("FormCCJ")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de C" + CHR(225) + ;
                        "lculo de Juros" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de C" + CHR(225) + ;
                     "lculo de Juros:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCco - Abre formulario de cadastro de Classificacao de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCco()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCco")
        loForm = CREATEOBJECT("FormCco")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Classifica" + ;
                CHR(231) + CHR(227) + "o de Contas" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Classifica" + ;
                     CHR(231) + CHR(227) + "o de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormCec - Abre formulario de cadastro de Acesso a Consulta Generica
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCec()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCec")
        loForm = CREATEOBJECT("FormCec")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Acesso a Consulta Gen" + CHR(233) + "rica" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Acesso a Consulta Gen" + CHR(233) + "rica:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCeg - Abre formulario de Cadastro de Prioridade de Estoque/Globalizacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCeg()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCeg")
        loForm = CREATEOBJECT("FormCeg")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Prioridade de Estoque" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Prioridade de Estoque:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCEP - Abre formulario de cadastro de CEP
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCEP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCEP")
        loForm = CREATEOBJECT("FormCEP")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de CEP" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de CEP:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCES - Abre formulario de cadastro de Classificacao de Estoque
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCES()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCES")
        loForm = CREATEOBJECT("FormCES")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Classifica" + CHR(231) + CHR(227) + "o de Estoque" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Classifica" + CHR(231) + CHR(227) + "o de Estoque:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCfb - Abre formulario de Configuracao de Boletos Bancarios
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCfb()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCfb")
        loForm = CREATEOBJECT("FormCfb")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Configura" + CHR(231) + CHR(227) + "o de Boletos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Configura" + CHR(231) + CHR(227) + "o de Boletos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormcfi - Abre formulario de ICMS Cupom Fiscal
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcfi()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formcfi")
        loForm = CREATEOBJECT("Formcfi")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de ICMS - Cupom Fiscal" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de ICMS - Cupom Fiscal:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormche - Abre formulario de Carteira de Cheques
*------------------------------------------------------------------------------
PROCEDURE AbrirFormche()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formche")
        loForm = CREATEOBJECT("Formche")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Carteira de Cheques" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Carteira de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCHM - Abre formulario de Configuracao do Cheque Matricial
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCHM()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCHM")
        loForm = CREATEOBJECT("FormCHM")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Configura" + ;
                        CHR(231) + CHR(227) + "o do Cheque Matricial" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Configura" + CHR(231) + CHR(227) + ;
                     "o do Cheque Matricial:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCla - Abre formulario de Cadastro de Classificacao de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCla()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCla")
        loForm = CREATEOBJECT("FormCla")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Classifica" + ;
                        CHR(231) + CHR(227) + "o de Produto" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Classifica" + CHR(231) + CHR(227) + ;
                     "o de Produto:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormCLC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCLC")
        loForm = CREATEOBJECT("FormCLC")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Comparativos Entre Locais" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Comparativos Entre Locais:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormClf - Abre formulario de cadastro de Classificacao Fiscal
*------------------------------------------------------------------------------
PROCEDURE AbrirFormClf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormClf")
        loForm = CREATEOBJECT("FormClf")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Classifica" + ;
                        CHR(231) + CHR(227) + "o Fiscal" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Classifica" + CHR(231) + CHR(227) + ;
                     "o Fiscal:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormcmp - Abre formulario de Cadastro de Compra Para
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcmp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formcmp")
        loForm = CREATEOBJECT("Formcmp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Compra Para" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Compra Para:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormCliente()
    *==========================================================================
    * ATENCAO: o Show() fica FORA do TRY. Nao mexer sem ler isto. (Erro163_Aba1_2)
    *
    * O FormCliente eh modal (WindowType = 1), entao Show() BLOQUEIA: a tela
    * inteira - cada Valid, cada Click do clsconta - vive dentro da chamada.
    * Com o Show() DENTRO do TRY, todo esse tempo estava dentro do bloco, e em
    * VFP9 o TRY/CATCH tem PRECEDENCIA sobre ON ERROR em qualquer ponto da pilha.
    * Consequencia medida em 18/09/2026:
    *   - erro no p-code do clsconta (GetEstado.Valid, campo UF)
    *   - o ON ERROR de utils\RegistrarErroLegado.prg era IGNORADO -> nada no log
    *   - o fluxo saltava para o CATCH, abandonando o TRY
    *   - loForm eh LOCAL: a referencia caia e o form era DESTRUIDO
    *   - Destroy SEM QueryUnload (queda de referencia, nao Release)
    *   - o menu sobrevivia, porque o READ EVENTS esta acima
    * Para o usuario: "a tela de cadastro fecha sozinha e o menu continua".
    * Confirmado pelo rastro TrilhaUF.log: "ENTROU no UF" seguido direto de
    * "DESTROY do form", sem "SAIU do UF" e sem "QUERYUNLOAD".
    *
    * Com o Show() FORA do TRY, erro no p-code legado passa a cair no ON ERROR
    * que o FormCliente.Init instala: fica registrado em
    * projeto\app\start\ErroLegado.log e a execucao CONTINUA - a tela nao morre
    * mais e o usuario nao perde o que digitou.
    *
    * O TRY continua cobrindo a CRIACAO do form, que eh onde faz sentido abortar.
    *==========================================================================
    LOCAL loForm, loException, lcMensagem

    loForm = .NULL.

    TRY
        *-- Abrir para novo cadastro de cliente (INSERIR mode)
        *-- pCpf="", pGrupo="" (auto-detectado de crSigCdPam), pCep=0,
        *-- pVal=.F., pCli="" (novo), pcTpBloqCar="0", pcMudaCpfCgc="0"
        GarantirClasse("FormCliente")
        loForm = CREATEOBJECT("FormCliente", "", "", 0, .F., "", "0", "0")
    CATCH TO loException
        lcMensagem = "Erro ao abrir Cadastro de Cliente:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        *-- Grava ANTES de exibir: se o dialog nao aparecer, o rastro fica
        IF TYPE("gc_4c_CaminhoBase") = "C"
            STRTOFILE("[" + TTOC(DATETIME()) + "] AbrirFormCliente CATCH: " + ;
                      loException.Message + "  (linha " + TRANSFORM(loException.LineNo) + ;
                      ", proc " + loException.Procedure + ")" + CHR(13) + CHR(10), ;
                      ADDBS(gc_4c_CaminhoBase) + "ErroLegado.log", 1)
        ENDIF
        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- FORA do TRY de proposito - ver o bloco de comentario acima
        loForm.Show()
    ENDIF
ENDPROC

PROCEDURE AbrirFormcnl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formcnl")
        loForm = CREATEOBJECT("Formcnl")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Contagem por Localiza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Contagem por Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormCNF()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCNF")
        loForm = CREATEOBJECT("FormCNF")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Corre" + CHR(231) + CHR(227) + "o de Notas Fiscais" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Corre" + CHR(231) + CHR(227) + "o de Notas Fiscais:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCNQ - Abre formulario de cadastro de Conquilhas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCNQ()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCNQ")
        loForm = CREATEOBJECT("FormCNQ")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Conquilhas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Conquilhas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCOC - Abre formulario de cadastro de Ocorrencias de Titulos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCOC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOCO")
        loForm = CREATEOBJECT("FormOCO")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Ocorr" + CHR(234) + "ncias de T" + CHR(237) + "tulos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Ocorr" + CHR(234) + "ncias de T" + CHR(237) + "tulos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCol - Abre formulario de cadastro de Grupos de Venda
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCol()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCol")
        loForm = CREATEOBJECT("FormCol")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Grupos de Venda" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grupos de Venda:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCOM - Abre o formulario de Cadastro de Comissoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCOM()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormCOM")
        loForm = CREATEOBJECT("FormCOM")
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Comiss" + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show(1)   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCRC - Abre formulario de cadastro de Caracteristicas de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCRC()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormCRC")
        loForm = CREATEOBJECT("FormCRC")
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Contas" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormcrf - Abre formulario de Contagem de Referencia
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcrf()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formcrf")
        loForm = CREATEOBJECT("Formcrf")
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Contagem de Refer" + CHR(234) + "ncia" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Contagem de Refer" + CHR(234) + "ncia:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormcrp - Abre formulario de Caracteristicas de Produtos (nTipo=0)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcrp()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formcrp")
        loForm = CREATEOBJECT("Formcrp", 0)
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Produtos" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormcrpContas - Abre formulario de Caracteristicas de Contas (nTipo=1, SigCrRaP)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcrpContas()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formcrp")
        loForm = CREATEOBJECT("Formcrp", 1)
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Contas (CRP)" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Contas (CRP):" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormcrpMovim - Abre formulario de Caracteristicas de Movimentacoes (nTipo=2)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormcrpMovim()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formcrp")
        loForm = CREATEOBJECT("Formcrp", 2)
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Movimenta" + CHR(231) + CHR(245) + "es" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Caracter" + CHR(237) + "sticas de Movimenta" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCrt - Abre formulario de cadastro de Retrabalhos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCrt()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCrt")
        loForm = CREATEOBJECT("FormCrt")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Retrabalhos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Retrabalhos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCsi - Abre formulario de cadastro de Categoria do Site
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCsi()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCsi")
        loForm = CREATEOBJECT("FormCsi")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Categoria do Site" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Categoria do Site:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCst - Abre formulario de cadastro de Constantes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCst()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCst")
        loForm = CREATEOBJECT("FormCst")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Constantes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Constantes:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormCTA()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormCTA")
        loForm = CREATEOBJECT("FormCTA")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cadastro de Contas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cadastro de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCVE - Abre o formulario de Cadastro de Comissoes de Vendedores por Cargos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCVE()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormCVE")
        loForm = CREATEOBJECT("FormCVE")
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Comiss" + CHR(245) + "es por Cargo:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show(1)   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormCVI - Abre o formulario de Cadastro de Comissoes de Vendedores Individuais
*------------------------------------------------------------------------------
PROCEDURE AbrirFormCVI()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormCVI")
        loForm = CREATEOBJECT("FormCVI")
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormCVI" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Comiss" + CHR(245) + "es Individuais:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDES - Abre formulario de cadastro de Cotas de Desconto por Periodo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDES()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDES")
        loForm = CREATEOBJECT("FormDES")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormDES" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Cotas de Desconto:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDIC - Abre formulario de cadastro de Dicionario de Idiomas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDIC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDIC")
        loForm = CREATEOBJECT("FormDIC")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormDIC" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Dicion" + CHR(225) + "rio de Idiomas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDmo - Abre formulario de Desmontagem de Produtos (SIGCDDMO)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDmo()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDmo")
        loForm = CREATEOBJECT("FormDmo")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Desmontagem de Produtos" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Desmontagem de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDpi - Abre formulario de Cadastro de Departamentos do Site
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDpi()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDpi")
        loForm = CREATEOBJECT("FormDpi")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Departamentos do Site" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Departamentos do Site:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDrs - Abre formulario de Fichas Tecnicas (SigCdDrs)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDrs()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDrs")
        loForm = CREATEOBJECT("FormDrs")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fichas T" + CHR(233) + "cnicas" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Fichas T" + CHR(233) + "cnicas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- O FormDrs eh generico e pede o tipo de ficha tecnica no Init.
        *-- Se o usuario cancelou a escolha (ou nao ha tipo cadastrado), nao ha
        *-- o que exibir: libera sem mensagem, porque cancelar nao eh erro.
        IF loForm.this_lSemTits
            loForm.Release()
        ELSE
            loForm.Show()   && FORA do TRY (CLAUDE.md #29)
        ENDIF
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDsp - Abre formulario de cadastro de Disponibilidades
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDsp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDsp")
        loForm = CREATEOBJECT("FormDsp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Disponibilidades" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Disponibilidades:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormDup - Abre formulario de cadastro de Series de Duplicatas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormDup()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormDup")
        loForm = CREATEOBJECT("FormDup")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de S" + CHR(233) + "ries de Duplicatas" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de S" + CHR(233) + "ries de Duplicatas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormema - Abre formulario de cadastro de Email
*------------------------------------------------------------------------------
PROCEDURE AbrirFormema()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formema")
        loForm = CREATEOBJECT("Formema")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Email" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Email:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormEmb - Abre formulario de cadastro de Embalagens
*------------------------------------------------------------------------------
PROCEDURE AbrirFormEmb()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormEmb")
        loForm = CREATEOBJECT("FormEmb")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Embalagens" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Embalagens:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormEmn - Abre formulario de Estoque Alvo (Minimo por Produto/Empresa)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormEmn()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormEmn")
        loForm = CREATEOBJECT("FormEmn")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Estoque Alvo" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Estoque Alvo:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormemp - Abre formulario de Cadastro de Empresas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormemp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formemp")
        loForm = CREATEOBJECT("Formemp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Empresas" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Empresas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message                   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)         + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormENR - Abre formulario de cadastro de Enderecos (SIGCDENR)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormENR()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormENR")
        loForm = CREATEOBJECT("FormENR")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormENR", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario FormENR:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormepd - Abre formulario de Finalizacao Antecipada
*------------------------------------------------------------------------------
PROCEDURE AbrirFormepd()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formepd")
        loForm = CREATEOBJECT("Formepd")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario Formepd", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario Formepd:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormEsp - Abre formulario de cadastro de Especies
*------------------------------------------------------------------------------
PROCEDURE AbrirFormEsp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormEsp")
        loForm = CREATEOBJECT("FormEsp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormEsp", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario FormEsp:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormEVE - Abre formulario de cadastro de Eventos (SIGCDEVE)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormEVE()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormEVE")
        loForm = CREATEOBJECT("FormEVE")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormEVE", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario FormEVE:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormEvt - Abre formulario de cadastro de Eventos (SIGCDEVT)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormEvt()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormEvt")
        loForm = CREATEOBJECT("FormEvt")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormEvt", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario FormEvt:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFap - Abre formulario de cadastro de Envio para Recuperacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFap()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFap")
        loForm = CREATEOBJECT("FormFap")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFap" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Envio para Recupera" + ;
                     CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFBI - Abre formulario de cadastro de Fabricacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFBI()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFBI")
        loForm = CREATEOBJECT("FormFBI")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFBI" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Fabrica" + ;
                     CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFct - Abre formulario de cadastro de Ficha Tecnica
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFct()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFct")
        loForm = CREATEOBJECT("FormFct")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFct" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Ficha T" + ;
                     CHR(233) + "cnica:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormFea()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFea")
        loForm = CREATEOBJECT("FormFea")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFea" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Fechamento de Balan" + ;
                     CHR(231) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFNF - Abre formulario de cadastro de Finalizadoras nao Fiscal
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFNF()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFNF")
        loForm = CREATEOBJECT("FormFNF")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Finalizadoras n" + CHR(227) + "o Fiscal" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Finalizadoras n" + CHR(227) + "o Fiscal:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFTF - Abre formulario de cadastro de Finalizadoras (Tef)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFTF()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFTF")
        loForm = CREATEOBJECT("FormFTF")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Finalizadoras (Tef)" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Finalizadoras (Tef):" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFti - Abre formulario de cadastro de Feitios
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFti()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFti")
        loForm = CREATEOBJECT("FormFti")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Feitios" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Feitios:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFUN - Abre formulario de Cadastro de Fundicoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFUN()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFUN")
        loForm = CREATEOBJECT("FormFUN")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Fundi" + CHR(231) + CHR(245) + "es" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cadastro de Fundi" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormfnl - Abre formulario de Tabela de Finalizacoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormfnl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formfnl")
        loForm = CREATEOBJECT("Formfnl")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario Formfnl", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario Formfnl:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFornecedor - Abre formulario de Cadastro de Formas de Pagamento
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFornecedor()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFornecedor")
        loForm = CREATEOBJECT("FormFornecedor")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormFornecedor", "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario FormFornecedor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFpg - Abre formulario de Cadastro Financeiro de Pagamentos (SigCdPag)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFpg()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFpg")
        loForm = CREATEOBJECT("FormFpg")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFpg" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grupos de Pagamento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFpo - Abre formulario de Condicao de Pagamento Por Operacao
* Nota: this_cDopes deve ser definido antes de Show() para carregar dados.
* Quando aberto via menu, exibe grade vazia (aguarda interacao do usuario).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFpo()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFpo")
        loForm = CREATEOBJECT("FormFpo")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFpo" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario de Condi" + CHR(231) + CHR(245) + ;
                     "es de Pagamento Por Opera" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFpr - Abre formulario de cadastro de Modelos de Produtos (SigCdFip)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFpr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFpr")
        loForm = CREATEOBJECT("FormFpr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFpr" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Modelos de Produtos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFre - Abre formulario de cadastro de Fretes x Cidades
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFre()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormFre")
        loForm = CREATEOBJECT("FormFre")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormFre" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Fretes x Cidades:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormgem - Abre formulario de cadastro de Grupo Empresarial
*------------------------------------------------------------------------------
PROCEDURE AbrirFormgem()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formgem")
        loForm = CREATEOBJECT("Formgem")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formgem" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grupo Empresarial:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormgpd - Abre formulario de cadastro de Grupo de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormgpd()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormGpd")
        loForm = CREATEOBJECT("FormGpd")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormGpd" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grupo de Produto:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormgpr - Abre formulario de cadastro de Grande Grupo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormgpr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formgpr")
        loForm = CREATEOBJECT("Formgpr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formgpr" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Grande Grupo:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormGr1 - Abre formulario de Geracao de Grupos de Acesso
*------------------------------------------------------------------------------
PROCEDURE AbrirFormGr1()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormGr1")
        loForm = CREATEOBJECT("FormGr1")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Gera" + CHR(231) + CHR(227) + "o de Grupos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Gera" + CHR(231) + CHR(227) + "o de Grupos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC


*------------------------------------------------------------------------------
* AbrirFormICD - Abre form de Duplicacao dos Tipo de Tributacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormICD()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormICD")
        loForm = CREATEOBJECT("FormICD")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Duplica" + CHR(231) + CHR(227) + "o de Tipo de Tributa" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Duplica" + CHR(231) + CHR(227) + "o de Tipo de Tributa" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormICM - Abre formulario de Cadastro de Indices de Comissao (SigCdCmi)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormICM()
    LOCAL loc_oForm, loc_oErro, loc_cMensagem
    loc_oForm     = .NULL.
    loc_oErro     = .NULL.
    loc_cMensagem = ""
    TRY
        GarantirClasse("FormICM")
        loc_oForm = CREATEOBJECT("FormICM")
    CATCH TO loc_oErro
        loc_cMensagem = "Erro ao abrir formul" + CHR(225) + "rio de " + CHR(205) + "ndices de Comiss" + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                        "Erro: "      + loc_oErro.Message   + CHR(13) + ;
                        "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure
        MostrarErro(loc_cMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormICN - Abre formulario de Icones de Acesso (SigCdPrg)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormICN()
    LOCAL loc_oForm, loc_oErro, loc_cMensagem
    loc_oForm     = .NULL.
    loc_oErro     = .NULL.
    loc_cMensagem = ""
    TRY
        GarantirClasse("FormICN")
        loc_oForm = CREATEOBJECT("FormICN")
        IF VARTYPE(loc_oForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de " + CHR(205) + "cones de Acesso" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF
    CATCH TO loc_oErro
        loc_cMensagem = "Erro ao abrir formul" + CHR(225) + "rio de " + CHR(205) + "cones de Acesso:" + CHR(13) + CHR(13) + ;
                        "Erro: "      + loc_oErro.Message   + CHR(13) + ;
                        "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure
        MostrarErro(loc_cMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormICO - Abre formulario de Cadastro de Icones (SigSyIco)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormICO()
    LOCAL loc_oForm, loc_oErro, loc_cMensagem
    loc_oForm     = .NULL.
    loc_oErro     = .NULL.
    loc_cMensagem = ""
    TRY
        GarantirClasse("FormICO")
        loc_oForm = CREATEOBJECT("FormICO")
        IF VARTYPE(loc_oForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de " + CHR(205) + "cones" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF
    CATCH TO loc_oErro
        loc_cMensagem = "Erro ao abrir formul" + CHR(225) + "rio de " + CHR(205) + "cones:" + CHR(13) + CHR(13) + ;
                        "Erro: "      + loc_oErro.Message   + CHR(13) + ;
                        "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure
        MostrarErro(loc_cMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormIct - Abre formulario de Tipo de Tributacao do ICMS (SigPrTri)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormIct()
    LOCAL loc_oForm, loc_oErro, loc_cMensagem
    loc_oForm     = .NULL.
    loc_oErro     = .NULL.
    loc_cMensagem = ""
    TRY
        GarantirClasse("FormIct")
        loc_oForm = CREATEOBJECT("FormIct")
        IF VARTYPE(loc_oForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipo de Tributa" + ;
                CHR(231) + CHR(227) + "o do ICMS" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loc_oForm), "Erro")
        ENDIF
    CATCH TO loc_oErro
        loc_cMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipo de Tributa" + ;
                        CHR(231) + CHR(227) + "o do ICMS:" + CHR(13) + CHR(13) + ;
                        "Erro: "      + loc_oErro.Message   + CHR(13) + ;
                        "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
                        "Procedure: " + loc_oErro.Procedure
        MostrarErro(loc_cMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loc_oForm) = "O"
        loc_oForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigOpCbl - Ferramentas > Configuracoes > Boleto Bancario (SIGOPCBL)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigOpCbl()
    AbrirFormConfiguracao("FormSigOpCbl", "Configura" + CHR(231) + CHR(227) + "o de Boletos Banc" + CHR(225) + "rios")
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormFis - Ferramentas > Configuracoes > Impressora Fiscal (SIGCDFIS)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormFis()
    AbrirFormConfiguracao("FormFis", "Impressora Fiscal")
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormNfl - Ferramentas > Configuracoes > Nota Fiscal (SIGCDNFL)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormNfl()
    AbrirFormConfiguracao("FormNfl", "Configura" + CHR(231) + CHR(227) + "o de Nota Fiscal")
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormConfiguracao - abertura comum dos itens do submenu Configuracoes.
* TRY cobre so a CRIACAO; Show() fora dele (CLAUDE.md #29).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormConfiguracao(par_cClasse, par_cDescricao)
    LOCAL loForm, loException, lcMensagem
    loForm = .NULL.

    TRY
        GarantirClasse(par_cClasse)
        loForm = CREATEOBJECT(par_cClasse)

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio " + par_cClasse + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de " + par_cDescricao + ":" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormImp - Abre formulario de cadastro de Impressoras
*------------------------------------------------------------------------------
PROCEDURE AbrirFormImp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormImp")
        loForm = CREATEOBJECT("FormImp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormImp" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Impressoras:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message   + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormInf - Abre formulario de Cadastro de Informacoes Complementares
*------------------------------------------------------------------------------
PROCEDURE AbrirFormInf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormInf")
        loForm = CREATEOBJECT("FormInf")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormInf" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Informa" + ;
                     CHR(231) + CHR(245) + "es Complementares:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormint - Abre formulario Tratamento de Inventario (SIGCDINT)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormint()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formint")
        loForm = CREATEOBJECT("Formint")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Tratamento de Invent" + CHR(225) + "rio" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Tratamento de Invent" + CHR(225) + "rio:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormJrn - Abre formulario Cadastro de Jornadas de Trabalho (SIGCDJRN)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormJrn()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormJrn")
        loForm = CREATEOBJECT("FormJrn")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Jornadas de Trabalho" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Jornadas de Trabalho:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormJUS - Abre formulario de Cadastro de Justificativas do Retrabalho
* Standalone: abre sem filtro de retrabalho (mostra todas as justificativas)
* Chamada com parametros: CREATEOBJECT("FormJUS", oFormPai, "TIPO")
*------------------------------------------------------------------------------
PROCEDURE AbrirFormJUS()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormJUS")
        loForm = CREATEOBJECT("FormJUS")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Justificativas do Retrabalho" + ;
                        CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Justificativas do Retrabalho:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormlch - Abre formulario de Lote de Cheques
*------------------------------------------------------------------------------
PROCEDURE AbrirFormlch()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formlch")
        loForm = CREATEOBJECT("Formlch")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formlch" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Lote de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormlct - Abre formulario de Cadastro de Lancamentos (SigCdLct)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormlct()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formlct")
        loForm = CREATEOBJECT("Formlct")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formlct" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Lan" + CHR(231) + "amentos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormLGR - Abre formulario de Dados Gerenciais Fiscais (SIGCDLGR)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormLGR()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormLGR")
        loForm = CREATEOBJECT("FormLGR")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormLGR" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Dados Gerenciais Fiscais:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormLin - Abre formulario de Cadastro de Linhas de Producao (SIGCDLIN)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormLin()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormLin")
        loForm = CREATEOBJECT("FormLin")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormLin" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Linhas de Produ" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormLOC - Abre formulario de cadastro de Locais
*------------------------------------------------------------------------------
PROCEDURE AbrirFormLOC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormLOC")
        loForm = CREATEOBJECT("FormLOC")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormLOC" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Locais:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message            + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo)  + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormLpr - Abre formulario de Listas de Precificacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormLpr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormLpr")
        loForm = CREATEOBJECT("FormLpr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormLpr" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Listas de Precifica" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMda - Abre formulario Cadastro de Motivos de Desconto / Acrescimo
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMda()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormMda")
        loForm = CREATEOBJECT("FormMda")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormMda" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Motivos de Desconto / Acr" + CHR(233) + "scimo:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormmod - Abre formulario de cadastro de Modalidades
*------------------------------------------------------------------------------
PROCEDURE AbrirFormmod()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formmod")
        loForm = CREATEOBJECT("Formmod")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario Formmod" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Modalidades:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMoe - Abre formulario de cadastro de Moedas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMoe()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormMoe")
        loForm = CREATEOBJECT("FormMoe")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormMoe" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cadastro de Moedas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMrc - Abre formulario de Cadastro de Demonstrativos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMrc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormMrc")
        loForm = CREATEOBJECT("FormMrc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormMrc" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cadastro de Demonstrativos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMPD - Abre formulario de Movimentacoes de Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMPD()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormMPD")
        loForm = CREATEOBJECT("FormMPD")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormMPD" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Movimenta" + CHR(231) + CHR(245) + ;
                     "es de Produ" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMPL - Abre formulario de Complementos de Caracteristicas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMPL()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormMPL")
        loForm = CREATEOBJECT("FormMPL")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormMPL" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Complementos de Caracter" + CHR(237) + "sticas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormmpp - Abre formulario de Complementos de Caracteristicas de Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormmpp()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formmpp")
        loForm = CREATEOBJECT("Formmpp", 0)
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Complementos de Caracter" + CHR(237) + ;
                "sticas de Produtos" + CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Complementos de Caracter" + CHR(237) + ;
                     "sticas de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormmppContas - Abre formulario de Complementos de Caracteristicas de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormmppContas()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formmpp")
        loForm = CREATEOBJECT("Formmpp", 1)
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Complementos de Caracter" + CHR(237) + ;
                "sticas de Contas" + CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Complementos de Caracter" + CHR(237) + ;
                     "sticas de Contas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormmppMovim - Abre formulario de Complementos de Caracteristicas de Movimentacoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormmppMovim()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formmpp")
        loForm = CREATEOBJECT("Formmpp", 2)
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Complementos de Caracter" + CHR(237) + ;
                "sticas de Movimenta" + CHR(231) + CHR(245) + "es" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Complementos de Caracter" + CHR(237) + ;
                     "sticas de Movimenta" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMtp - Abre formulario de Modelos de Trabalho de Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMtp()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormMtp")
        loForm = CREATEOBJECT("FormMtp")
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Modelos de Trabalho de Produ" + CHR(231) + CHR(227) + "o" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Modelos de Trabalho de Produ" + CHR(231) + CHR(227) + "o:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMtt - Abre formulario de cadastro de Metal/Teor
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMtt()
    LOCAL loForm, loException, lcMensagem

    TRY
        GarantirClasse("FormMtt")
        loForm = CREATEOBJECT("FormMtt")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Metal/Teor" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Metal/Teor:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMTV - Abre formulario de cadastro de Motivos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMTV()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormMTV")
        loForm = CREATEOBJECT("FormMTV")
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Motivos" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Motivos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormmtz - Abre formulario de cadastro de Matrizes de Saldos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormmtz()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("Formmtz")
        loForm = CREATEOBJECT("Formmtz")
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Matrizes de Saldos" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Matrizes de Saldos:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormMun - Abre formulario de cadastro de Municipios
*------------------------------------------------------------------------------
PROCEDURE AbrirFormMun()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormMun")
        loForm = CREATEOBJECT("FormMun")
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Munic" + CHR(237) + "pios" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Munic" + CHR(237) + "pios:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormNcf - Abre formulario de cadastro de Nao-Conformidades
*------------------------------------------------------------------------------
PROCEDURE AbrirFormNcf()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormNcf")
        loForm = CREATEOBJECT("FormNcf")
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de N" + CHR(227) + "o-Conformidades" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de N" + CHR(227) + "o-Conformidades:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormObs - Abre formulario de cadastro de Observacoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormObs()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormObs")
        loForm = CREATEOBJECT("FormObs")
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Observa" + CHR(231) + CHR(245) + "es" + ;
                CHR(13) + "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Observa" + CHR(231) + CHR(245) + "es:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOcb - Abre formulario de cadastro de Ocorrencias do Balanco
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOcb()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormOcb")
        loForm = CREATEOBJECT("FormOcb")
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Ocorr" + CHR(234) + ;
                "ncias do Balan" + CHR(231) + "o" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Ocorr" + CHR(234) + ;
                     "ncias do Balan" + CHR(231) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOcc - Abre formulario de cadastro de Ocorrencias de Correcao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOcc()
    LOCAL loForm, loException, lcMensagem
    loForm      = .NULL.
    loException = .NULL.
    lcMensagem  = ""
    TRY
        GarantirClasse("FormOcc")
        loForm = CREATEOBJECT("FormOcc")
        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Ocorr" + CHR(234) + ;
                "ncias de Corre" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Ocorr" + CHR(234) + ;
                     "ncias de Corre" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message  + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOCS - Abre formulario de cadastro de Ocasiao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOCS()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOCS")
        loForm = CREATEOBJECT("FormOCS")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOCS" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Ocasi" + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOET - Abre formulario de cadastro de Ocorrencias de Etiquetas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOET()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOET")
        loForm = CREATEOBJECT("FormOET")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOET" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Ocorr" + CHR(234) + "ncias de Etiquetas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOpd - Abre formulario de cadastro de Operacoes de Pedido
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOpd()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOpd")
        loForm = CREATEOBJECT("FormOpd")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOpd" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Opera" + ;
                     CHR(231) + CHR(245) + "es de Pedido:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPAT - Abre formulario de Pedido de Atendimento
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPAT()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormPAT")
        loForm = CREATEOBJECT("FormPAT")

        IF VARTYPE(loForm) <> "O"
            MsgErro("Erro ao criar FormPAT. VARTYPE retornou: " + VARTYPE(loForm), "AbrirFormPAT")
        ENDIF

    CATCH TO loException
        MsgErro(loException.Message + " (Linha:" + TRANSFORM(loException.LineNo) + ")", "AbrirFormPAT")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormROM
    LOCAL loForm
    TRY
        GarantirClasse("FormROM")
        loForm = CREATEOBJECT("FormROM")
        IF VARTYPE(loForm) = "O"
            loForm.Show()
        ELSE
            MsgErro("Erro ao instanciar FormROM. " + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        MsgErro("Erro ao abrir Romaneio XML:" + CHR(13) + CHR(13) + ;
                "Erro: "      + loException.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                "Procedure: " + loException.Procedure, "Erro Detalhado")
    ENDTRY
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormROMRecebimento
    LOCAL loForm
    TRY
        GarantirClasse("FormROM")
        loForm = CREATEOBJECT("FormROM", "R")
        IF VARTYPE(loForm) = "O"
            loForm.Show()
        ELSE
            MsgErro("Erro ao instanciar FormROM (Recebimento). " + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF
    CATCH TO loException
        MsgErro("Erro ao abrir Romaneio Recebimento XML:" + CHR(13) + CHR(13) + ;
                "Erro: "      + loException.Message + CHR(13) + ;
                "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                "Procedure: " + loException.Procedure, "Erro Detalhado")
    ENDTRY
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOps - Abre formulario de Cadastro Simplificado de Operacoes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOps()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOps")
        loForm = CREATEOBJECT("FormOps")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOps" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Opera" + CHR(231) + CHR(245) + "es Simplificadas:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormOpt()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOpt")
        loForm = CREATEOBJECT("FormOpt")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOpt" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Movimenta" + CHR(231) + CHR(245) + "es de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOrg - Abre formulario de cadastro de Origens de Mercadoria
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOrg()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOrg")
        loForm = CREATEOBJECT("FormOrg")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOrg" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Origens:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormOrc - Abre formulario de cadastro de Orcamento/Previsao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormOrc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOrc")
        loForm = CREATEOBJECT("FormOrc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOrc" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Or" + CHR(231) + "amento:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormorl - Abre formulario de cadastro de Origem
*------------------------------------------------------------------------------
PROCEDURE AbrirFormorl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formorl")
        loForm = CREATEOBJECT("Formorl")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formorl" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Origem:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormOTI()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormOTI")
        loForm = CREATEOBJECT("FormOTI")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormOTI" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Opera" + CHR(231) + CHR(245) + "es de T" + CHR(237) + "tulos:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormpaf - Abre formulario de configuracao PAF-ECF
*------------------------------------------------------------------------------
PROCEDURE AbrirFormpaf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formpaf")
        loForm = CREATEOBJECT("Formpaf")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formpaf" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Configura" + CHR(231) + CHR(227) + "o PAF-ECF:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormpag - Abre formulario de Cadastro de Condicoes de Pagamento (SigOpFp)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormpag()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formpag")
        loForm = CREATEOBJECT("Formpag")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formpag" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Condi" + CHR(231) + CHR(245) + ;
                     "es de Pagamento:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPai - Abre formulario de cadastro de Paises
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPai()
    LOCAL loForm, loException
    TRY
        GarantirClasse("FormPai")
        loForm = CREATEOBJECT("FormPai")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormPai" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Pa" + CHR(237) + "ses:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPcp - Abre formulario de Planejamento e Controle da Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPcp()
    LOCAL loForm, loException
    TRY
        GarantirClasse("FormPcp")
        loForm = CREATEOBJECT("FormPcp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormPcp" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de PCP:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormprc - Abre formulario de Movimentacoes Para Copia (SigPcOoP)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormprc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formprc")
        loForm = CREATEOBJECT("Formprc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formprc" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Movimenta" + CHR(231) + CHR(245) + "es Para C" + CHR(243) + "pia:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPMC - Abre formulario de Tabela de Promocoes por Periodo (SigCdPmc)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPMC()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormPMC")
        loForm = CREATEOBJECT("FormPMC")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormPMC" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Promo" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPrl - Abre formulario de cadastro de Localizacoes (SigPrLcl)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPrl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormPrl")
        loForm = CREATEOBJECT("FormPrl")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormPrl" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Localiza" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPrm - Abre formulario de Cadastro de Promocoes (SigPrPmc)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPrm()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormPrm")
        loForm = CREATEOBJECT("FormPrm")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormPrm" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Promo" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormRop - Abre formulario de Restricoes Por Operacao (SigCdRpo)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormRop()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRop")
        loForm = CREATEOBJECT("FormRop")

        IF VARTYPE(loForm) <> "O"
            MsgErro("Erro ao criar formul" + CHR(225) + "rio FormRop" + CHR(13) + ;
                    "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Restri" + CHR(231) + CHR(245) + "es Por Opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MsgErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormPub - Abre formulario de Cadastro de Publicidade (SigCdFpb)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormPub()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormPub")
        loForm = CREATEOBJECT("FormPub")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormPub" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Publicidade:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormRAN - Abre formulario de Registro de Analises (SigInAna)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormRAN()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRAN")
        loForm = CREATEOBJECT("FormRAN")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormRAN" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Registro de An" + CHR(225) + "lises:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormRcc - Abre formulario de Rateio de Centros de Custo (SigCdRcc)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormRcc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRcc")
        loForm = CREATEOBJECT("FormRcc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormRcc" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Rateio de Centros de Custo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormRec - Abre formulario de Cadastro Financeiro de Recebimentos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormRec()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRec")
        loForm = CREATEOBJECT("FormRec")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormRec" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Recebimentos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormReg - Abre formulario de cadastro de Regioes (SIGCDREG)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormReg()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormReg")
        loForm = CREATEOBJECT("FormReg")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormReg" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formulario de Regi" + CHR(245) + "es:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormrgr - Abre formulario de Regras de E-Commerce
*------------------------------------------------------------------------------
PROCEDURE AbrirFormrgr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formrgr")
        loForm = CREATEOBJECT("Formrgr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formrgr" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Regras de E-Commerce:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormRPT - Abre formulario de Cadastro Customizado de Relatorios 4Report
*------------------------------------------------------------------------------
PROCEDURE AbrirFormRPT()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRPT")
        loForm = CREATEOBJECT("FormRPT")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormRPT" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rios 4Report:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormRss - Abre formulario de Restricao de Setores (SigCdRss)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormRss()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormRss")
        loForm = CREATEOBJECT("FormRss")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Restri" + ;
                CHR(231) + CHR(227) + "o de Setores" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Restri" + CHR(231) + CHR(227) + "o de Setores:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormrst - Abre formulario de Exclusividade Por Contas (SigCdRst)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormrst()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formrst")
        loForm = CREATEOBJECT("Formrst")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Formrst" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Exclusividade Por Contas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormScl - Abre formulario de cadastro de Situacao de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormScl()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormScl")
        loForm = CREATEOBJECT("FormScl")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio FormScl" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Situa" + CHR(231) + CHR(227) + "o de Contas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure
        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSed - Abre formulario de Etiquetas de Sedex
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSed()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSed")
        loForm = CREATEOBJECT("FormSed")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Etiquetas de Sedex" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Etiquetas de Sedex:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTBI - Abre o dialogo de Tabelas de Referencia (impressao da
* tabela de cambio - SIGCDTBI)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTBI()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormTBI")
        loForm = CREATEOBJECT("FormTBI")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tabelas de Refer" + CHR(234) + "ncia" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Tabelas de Refer" + CHR(234) + "ncia:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTPG - Abre formulario de Tipos de Transporte Automatico
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTPG()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormTPG")
        loForm = CREATEOBJECT("FormTPG")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Transporte Autom" + CHR(225) + "tico" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Tipos de Transporte Autom" + CHR(225) + "tico:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormVca - Abre formulario de Vinculo Cliente x Vendedor
*------------------------------------------------------------------------------
PROCEDURE AbrirFormVca()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormVca")
        loForm = CREATEOBJECT("FormVca")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de V" + CHR(237) + "nculo Cliente x Vendedor" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir V" + CHR(237) + "nculo Cliente x Vendedor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGMVCMV - Abre formulario de Processamento de Lancamentos de
* Centro de Custos nao lancados (SigMvCcr)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGMVCMV()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGMVCMV")
        loForm = CREATEOBJECT("FormSIGMVCMV")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Processamento de Lan" + CHR(231) + ;
                       "amentos de Centro de Custos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Processamento de Lan" + CHR(231) + "amentos de Centro de Custos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigmvcot - Abre formulario de Cotacao de Compras
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmvcot()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigmvcot")
        loForm = CREATEOBJECT("Formsigmvcot")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Cota" + CHR(231) + CHR(227) + ;
                       "o de Compras" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cota" + CHR(231) + CHR(227) + "o de Compras:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSEG - Abre formulario de cadastro de Segmentos de Contas
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSEG()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSEG")
        loForm = CREATEOBJECT("FormSEG")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Segmentos de Contas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Segmentos de Contas:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSET - Abre formulario de Cadastro de Setores
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSET()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSetor")
        loForm = CREATEOBJECT("FormSetor")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Setores" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Setores:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSre - Abre formulario de Cadastro de Serie de Nota Fiscal
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSre()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSre")
        loForm = CREATEOBJECT("FormSre")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de S" + CHR(233) + "rie de Nota Fiscal" + CHR(13) + ;
                "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de S" + CHR(233) + "rie de Nota Fiscal:" + ;
                     CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSrvImpostos - Abre formulario de cadastro de Servicos
* (Impostos/Retencao - SigCdSrv). Nome distinto de AbrirFormSrv (FormSER,
* "Servicos dos Produtos") pois VFP9 trata nomes de procedure sem distincao
* de maiusculas/minusculas.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSrvImpostos()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSRV")
        loForm = CREATEOBJECT("FormSRV")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Servi" + CHR(231) + "os (Impostos)" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Servi" + CHR(231) + "os (Impostos):" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSto - Abre formulario de cadastro de Status de Operacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSto()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSto")
        loForm = CREATEOBJECT("FormSto")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Status de Opera" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Status de Opera" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTAN - Abre formulario de cadastro de Tipos de Analises
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTAN()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTAN")
        loForm = CREATEOBJECT("FormTAN")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de An" + CHR(225) + "lises" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de An" + CHR(225) + "lises:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTbO - Abre formulario de cadastro de Tabelas de Desconto por Operacao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTbO()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTbO")
        loForm = CREATEOBJECT("FormTbO")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tabelas de Desconto por Opera" + CHR(231) + CHR(245) + "es" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tabelas de Desconto por Opera" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTbv - Abre formulario de cadastro de Tabelas de Descontos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTbv()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTbv")
        loForm = CREATEOBJECT("FormTbv")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tabelas de Descontos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tabelas de Descontos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTCL - Abre formulario de cadastro de Classes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTCL()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTCL")
        loForm = CREATEOBJECT("FormTCL")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Classes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Classes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTfi - Abre formulario de cadastro de Tipos de Fatura
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTfi()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTfi")
        loForm = CREATEOBJECT("FormTfi")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Fatura" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Fatura:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTgp - Abre formulario de cadastro de Tipos de Geracao de O.P.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTgp()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTgp")
        loForm = CREATEOBJECT("FormTgp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Gera" + CHR(231) + CHR(227) + "o de O.P." + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Gera" + CHR(231) + CHR(227) + "o de O.P.:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTme - Abre formulario de cadastro de Transporte de Movimentacao
*                de Estoque (Configuracao de Transporte/FTP entre empresas)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTme()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTme")
        loForm = CREATEOBJECT("FormTme")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Transporte de Movimenta" + CHR(231) + CHR(227) + "o de Estoque" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Transporte de Movimenta" + CHR(231) + CHR(227) + "o de Estoque:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTml - Abre formulario de cadastro de Tipos de Material
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTml()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTml")
        loForm = CREATEOBJECT("FormTml")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Material" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Material:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTot - Abre formulario de cadastro de Tipos de Operacoes de Producao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTot()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTot")
        loForm = CREATEOBJECT("FormTot")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Opera" + CHR(231) + CHR(245) + "es de Produ" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Opera" + CHR(231) + CHR(245) + "es de Produ" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTpa - Abre formulario de cadastro de Tipos de Acabamento
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTpa()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTpa")
        loForm = CREATEOBJECT("FormTpa")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Acabamento" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Acabamento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTpc - Abre formulario de cadastro de Tipos de Composicao
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTpc()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTpc")
        loForm = CREATEOBJECT("FormTpc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Composi" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Composi" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTPD - Abre formulario de cadastro de Tipos de Documentos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTPD()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTPD")
        loForm = CREATEOBJECT("FormTPD")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Documentos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Documentos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTpe - Abre formulario de cadastro de Tipos de Etiquetas de Produto
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTpe()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTpe")
        loForm = CREATEOBJECT("FormTpe")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Etiquetas de Produto" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Etiquetas de Produto:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTPR - Abre formulario de cadastro de Subtipos de Transportes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTPR()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTPR")
        loForm = CREATEOBJECT("FormTPR")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Subtipos de Transportes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Subtipos de Transportes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTpt - Abre formulario de cadastro de Tipos de Transporte
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTpt()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTpt")
        loForm = CREATEOBJECT("FormTpt")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tipos de Transporte" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tipos de Transporte:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormtra - Abre formulario de cadastro de Transportadoras
*------------------------------------------------------------------------------
PROCEDURE AbrirFormtra()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formtra")
        loForm = CREATEOBJECT("Formtra")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Transportadoras" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Transportadoras:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormTri - Abre formulario de cadastro de Tributacao de Icms
*------------------------------------------------------------------------------
PROCEDURE AbrirFormTri()
    LOCAL loForm, loException

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormTri")
        loForm = CREATEOBJECT("FormTri")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tributa" + CHR(231) + CHR(227) + "o de Icms" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tributa" + CHR(231) + CHR(227) + "o de Icms:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormUep - Abre formulario de cadastro de Usuarios Fixos Por Empresa
*------------------------------------------------------------------------------
PROCEDURE AbrirFormUep()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormUep")
        loForm = CREATEOBJECT("FormUep")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Usu" + CHR(225) + "rios Fixos Por Empresa" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Usu" + CHR(225) + "rios Fixos Por Empresa:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormUfd - Abre formulario de cadastro de ICMS Interestadual
*------------------------------------------------------------------------------
PROCEDURE AbrirFormUfd()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormUfd")
        loForm = CREATEOBJECT("FormUfd")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de ICMS Interestadual" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de ICMS Interestadual:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormuni - Abre formulario de cadastro de Unidades
*------------------------------------------------------------------------------
PROCEDURE AbrirFormuni()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formuni")
        loForm = CREATEOBJECT("Formuni")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Unidades" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Unidades:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormUpd - Abre formulario de cadastro de Unidade Produtiva
*------------------------------------------------------------------------------
PROCEDURE AbrirFormUpd()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormUpd")
        loForm = CREATEOBJECT("FormUpd")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Unidade Produtiva" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Unidade Produtiva:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormUSA - Abre formulario de cadastro de Usuarios Automaticos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormUSA()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormUSA")
        loForm = CREATEOBJECT("FormUSA")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Usu" + CHR(225) + "rios Autom" + CHR(225) + "ticos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Usu" + CHR(225) + "rios Autom" + CHR(225) + "ticos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormVEN - Abre formulario de cadastro de Presenca de Vendedores
*------------------------------------------------------------------------------
PROCEDURE AbrirFormVEN()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormVEN")
        loForm = CREATEOBJECT("FormVEN")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Presen" + CHR(231) + "a de Vendedores" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Presen" + CHR(231) + "a de Vendedores:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormVis - Abre formulario de cadastro de Visitas de Representantes
*------------------------------------------------------------------------------
PROCEDURE AbrirFormVis()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormVis")
        loForm = CREATEOBJECT("FormVis")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Visitas de Representantes" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Visitas de Representantes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigmvdis - Abre formulario de Distribuicao por Movimentacao de
* Produtos
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmvdis()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formsigmvdis")
        loForm = CREATEOBJECT("Formsigmvdis")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Distribui" + CHR(231) + CHR(227) + "o por Movimenta" + CHR(231) + CHR(227) + "o de Produtos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Distribui" + CHR(231) + CHR(227) + "o por Movimenta" + CHR(231) + CHR(227) + "o de Produtos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmvits()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formsigmvits")
        loForm = CREATEOBJECT("Formsigmvits")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Caixa" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Caixa:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGMVMVT - Abre o Acompanhamento Operacional (SigMvMvt) sem
* parametros de drill direto (par_lModal/par_cEmps/par_cDopes/par_nNumes
* ficam com o default .F./""/""/0 do Init - ver FormSIGMVMVT.prg, secao
* CHAMADA): abre nao-modal, com o filtro de Empresa/Operacao/Numero/Periodo
* vazio e editavel, exatamente como "loForm = CREATEOBJECT("FormSIGMVMVT")"
* documentado no cabecalho do form.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGMVMVT()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSIGMVMVT")
        loForm = CREATEOBJECT("FormSIGMVMVT")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Acompanhamento Operacional" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Acompanhamento Operacional:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGMVTI2 - Abre o visualizador de Titulos Gerados - Processamento
* CMV (SigMvCcr). Dialogo modal (WindowType=1 na propria classe) so' de
* consulta: filtra o periodo do momento da abertura ate o fim do dia (sem
* parametro de entrada, igual ao Init legado - ver FormSIGMVTI2.prg).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGMVTI2()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSIGMVTI2")
        loForm = CREATEOBJECT("FormSIGMVTI2")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de T" + CHR(237) + "tulos Gerados" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de T" + CHR(237) + "tulos Gerados:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigMvVde - Abre o dialogo de Selecao de Vendedores (SigMvVde).
* Dialogo modal (WindowType=1 na propria classe) sem tabela propria: resolve
* 11 vendedores (contas de SigCdCli) e devolve os codigos escolhidos via
* go_4c_Vendedor (equivalente ao goVendedor global do legado). Sem parametro
* de entrada, igual ao Init legado - ver FormSigMvVde.prg.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigMvVde()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSigMvVde")
        loForm = CREATEOBJECT("FormSigMvVde")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Sele" + CHR(231) + CHR(227) + "o de Vendedores" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Sele" + CHR(231) + CHR(227) + "o de Vendedores:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigPrChr - Abre a Consulta e Cancelamento de Cheques (SigCqChi).
* Form OPERACIONAL sem parametros de entrada, igual ao Init legado - ver
* FormSigPrChr.prg.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigPrChr()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSigPrChr")
        loForm = CREATEOBJECT("FormSigPrChr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Consulta e Cancelamento de Cheques" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Consulta e Cancelamento de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGPRIBL - Abre formulario de Impressao de Boleto Bancario
* Via menu: sem chave de movimento e sem controle chamador (par_cChave1="",
* par_oControleChamador=.NULL., defaults do Init) - o usuario escolhe a
* Condicao de Pagamento na propria tela.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGPRIBL()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSIGPRIBL")
        loForm = CREATEOBJECT("FormSIGPRIBL")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Boleto Banc" + CHR(225) + "rio" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Impress" + CHR(227) + "o de Boleto Banc" + CHR(225) + "rio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigprtef - Abre formulario de Administracao do TEF
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigprtef()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formsigprtef")
        loForm = CREATEOBJECT("Formsigprtef")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Administra" + CHR(231) + CHR(227) + "o do TEF" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Administra" + CHR(231) + CHR(227) + "o do TEF:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGOPCFE - Abre a Pesquisa de Saldos por Funcionario
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGOPCFE()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSIGOPCFE")
        loForm = CREATEOBJECT("FormSIGOPCFE")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Pesquisa de Saldos por Funcion" + CHR(225) + "rio" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Pesquisa de Saldos por Funcion" + CHR(225) + "rio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigopcgb - Abre o formulario de Pesquisa Global de Codigo de
* Barras (SIGOPCGB). Padrao canonico: TRY cobre so a CRIACAO, Show() fica
* FORA do TRY (CLAUDE.md #29 - WindowType=1 e modal, Show() bloqueia e um
* erro de runtime durante o uso da tela abandonaria o TRY e destruiria a
* referencia).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigopcgb()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("Formsigopcgb")
        loForm = CREATEOBJECT("Formsigopcgb")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Pesquisa Global de C" + CHR(243) + "digo de Barras" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Pesquisa Global de C" + CHR(243) + "digo de Barras:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigOpCgl - Abre o formulario de Historico de Locais (SIGOPCGL).
* O legado recebe o codigo de barras por parametro ("LParameters pBar"), sem
* tela de busca propria - quem chama ja sabe o codigo. Como o menu nao tem
* esse contexto, pede o codigo via INPUTBOX antes de instanciar (mesmo padrao
* de AbrirFormsigreinr/AbrirFormSigReIr1 para relatorio parametrizado por
* numero). Padrao canonico: TRY cobre so a CRIACAO, Show() fica FORA do TRY
* (CLAUDE.md #29).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigOpCgl()
    LOCAL loForm, loException, loc_cInput, loc_nBarras

    loForm = .NULL.

    loc_cInput = INPUTBOX("Informe o c" + CHR(243) + "digo de barras:", ;
        "Hist" + CHR(243) + "rico de Locais", "")
    IF EMPTY(loc_cInput)
        RETURN
    ENDIF
    loc_nBarras = VAL(loc_cInput)
    IF loc_nBarras <= 0
        RETURN
    ENDIF

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSigOpCgl")
        loForm = CREATEOBJECT("FormSigOpCgl", loc_nBarras)

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Hist" + CHR(243) + "rico de Locais" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Hist" + CHR(243) + "rico de Locais:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigopcgc - Abre a Consulta Generica de Compras (SIGOPCGC)
*   Aberto pelo menu, o form comeca na pagina de filtros (Grupo/Conta do
*   fornecedor, periodo de analise, moeda e empresa). O Init tambem aceita
*   (Grupo, Conta) para o modo automatico, em que a consulta ja roda na
*   abertura - usado quando OUTRA tela abre esta com um fornecedor definido.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigopcgc()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigopcgc")
        loForm = CREATEOBJECT("Formsigopcgc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Consulta Gen" + CHR(233) + "rica de Compras" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Consulta Gen" + CHR(233) + "rica de Compras:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGOPCGF - Abre a Consulta Global Financeira (SIGOPCGF)
*   Form OPERACIONAL: abre direto na pagina de Filtros (data, titulo, moeda,
*   publicidade, empresa e grupos/contas selecionaveis); o botao Consultar
*   avanca para a grade de resultado (Page2).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGOPCGF()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGOPCGF")
        loForm = CREATEOBJECT("FormSIGOPCGF")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Consulta Global Financeira" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Consulta Global Financeira:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigOpCgr - Abre a Pesquisa Global de Rastreabilidade (SIGOPCGR)
*   Dialogo de consulta (sem CRUD): o usuario informa N. Op, Envelope OU
*   Pedido/Numero, processa a pesquisa e navega para a grade de resultado,
*   de onde pode abrir o relatorio de rastreabilidade (SigReCgr).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigOpCgr()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigOpCgr")
        loForm = CREATEOBJECT("FormSigOpCgr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Pesquisa Global de Rastreabilidade" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Pesquisa Global de Rastreabilidade:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigopcgv - Abre a Pesquisa Global de Vendas (SIGOPCGV)
*   Form OPERACIONAL de CONSULTA: o usuario informa Conta/Nome/CPF/Telefone/
*   Conjuge na pagina inicial e navega para a pagina Resultado (abas Saldo,
*   Cheque, Vendas, Estoque, Pendencias, Conserto, Cartao, Producao,
*   H.Cheques e Credito).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigopcgv()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigopcgv")
        loForm = CREATEOBJECT("Formsigopcgv")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Pesquisa Global de Vendas" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Pesquisa Global de Vendas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigOpChi - Abre o Historico de Cheques (SIGOPCHI)
*   Form OPERACIONAL de CONSULTA: pagina Filtro (Conta/CPF/Nome de Origem)
*   seguida da pagina Historico (grades Cheque, Movimentacao e Prorrogacoes,
*   alem do Followup e da Conta do Emitente do cheque selecionado).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigOpChi()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigOpChi")
        loForm = CREATEOBJECT("FormSigOpChi")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Historico de Cheques" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Historico de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigOpImg - Abre a Captura de Imagens de Produtos (SIGOPIMG)
*------------------------------------------------------------------------------
*------------------------------------------------------------------------------
* AbrirFormSigOpPck - Abre Atendimento Picking (OPERACIONAL, SIGOPPCK)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigOpPck()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigOpPck")
        loForm = CREATEOBJECT("FormSigOpPck")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Atendimento Picking" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Atendimento Picking:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

PROCEDURE AbrirFormSigOpImg()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigOpImg")
        loForm = CREATEOBJECT("FormSigOpImg")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Captura de Imagens" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Captura de Imagens:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGOPNOP - Abre a Analise de OP/Envelopes (SIGOPNOP)
*
* Consulta em arvore (TreeView ActiveX) das movimentacoes de producao de uma
* O.P. ou de um Envelope. O Init do form aceita os quatro parametros do legado
* (plModal, pcEmps, pcDopes, pcNumes), todos opcionais - o menu abre sem
* nenhum, como o legado faz quando a tela eh chamada direto.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGOPNOP()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGOPNOP")
        loForm = CREATEOBJECT("FormSIGOPNOP")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar An" + CHR(225) + "lise de OP/Envelopes" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir An" + CHR(225) + "lise de OP/Envelopes:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGOPCHR - Abre o Relatorio de Relacao de Cheques (SIGOPCHR)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGOPCHR()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGOPCHR")
        loForm = CREATEOBJECT("FormSIGOPCHR")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Rela" + CHR(231) + CHR(227) + "o de Cheques" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Rela" + CHR(231) + CHR(227) + "o de Cheques:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigCoPcp - Abre o Relatorio de Controle de Producao (SIGCOPCP)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigCoPcp()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigCoPcp")
        loForm = CREATEOBJECT("FormSigCoPcp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Controle de Produ" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Controle de Produ" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReLec - Abre "Documentos de Encerramento" (SIGRELEC)
*
* Legado (sigmen.prg:4494-4500, Relatorios -> Industrial):
*     Define Bar _ContN3 of (RPROD) Prompt 'Documentos de Encerramento'
*     On Selection Bar _ContN3 of (RPROD) DO FORM SigReLec
*
* SEM argumento, ou seja _NotEncer = .F.: a relacao sai das operacoes que o
* usuario digita na grade. A tela eh a MESMA de
* AbrirFormSigReLecNaoRecebidos - muda so o parametro (ver o cabecalho de
* FormSigReLec.prg, secao "INTEGRACAO COM O MENU").
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReLec()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReLec")
        loForm = CREATEOBJECT("FormSigReLec")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Documentos de Encerramento" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Documentos de Encerramento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigReLecNaoRecebidos - Abre "Encerramentos nao Recebidos" (SIGRELEC)
*
* Legado (sigmen.prg:4502-4508, mesmo submenu do item acima):
*     Define Bar _ContN3 of (RPROD) Prompt 'Encerra\<mentos nao Recebidos'
*     On Selection Bar _ContN3 of (RPROD) DO FORM SigReLec WITH .T.,'SigReLec'
*
* Os DOIS argumentos do legado sao transcritos: .T. eh o _NotEncer (a grade
* abre DESABILITADA e a consulta eh unica) e 'SigReLec' eh o lcNomeFrm1, que no
* Fortyus nomeava a conexao do fSqlConector e aqui so fica guardado em
* this_cNomeFormulario - passa-lo mantem a chamada fiel sem efeito colateral.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigReLecNaoRecebidos()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSigReLec")
        loForm = CREATEOBJECT("FormSigReLec", .T., "SigReLec")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Encerramentos n" + CHR(227) + "o Recebidos" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Encerramentos n" + CHR(227) + "o Recebidos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrelpf - Abre Lucratividade por Fornecedor (SIGRELPF)
*
* Tela OPERACIONAL de layout FLAT: filtros de periodo, empresa, moeda de
* apresentacao, Grande Grupo / Grupo de Produto / Sub-Grupo e ordenacao, com os
* dois botoes do legado (Processar e Encerrar/Cancela). Apura, por fornecedor,
* faturamento / custo / devolucoes / lucro - a apuracao mora em sigrelpfBO.
*
* GarantirClasse ANTES do CREATEOBJECT: desde 2026-10-28 os Forms e BOs sao
* carregados SOB DEMANDA (o SET PROCEDURE de todos os ~950 arquivos era
* quadratico). O GarantirClasse le start\indice_classes.txt e carrega o Form
* mais o fecho de dependencias dele (sigrelpfBO, formbase).
*
* O Init nao recebe parametro - a tela so eh aberta pelo menu.
*
* Show() fica FORA do TRY (CLAUDE.md #29): o form eh modal (WindowType = 1),
* entao Show() BLOQUEIA e todo o uso da tela acontece dentro dessa chamada. Com
* o Show dentro do TRY, qualquer erro de runtime num Valid/Click saltaria para o
* CATCH, loForm (LOCAL) perderia a referencia e a tela FECHARIA sozinha.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrelpf()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrelpf")
        loForm = CREATEOBJECT("Formsigrelpf")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Lucratividade por Fornecedor" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Lucratividade por Fornecedor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigrem3s - Abre Impressao da Ficha Modelo 3 (SIGREM3S)
*   Livro de Registro de Controle da Producao e do Estoque (RCPE) - Modelo 3
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigrem3s()
    LOCAL loForm, loException

    TRY
        GarantirClasse("Formsigrem3s")
        loForm = CREATEOBJECT("Formsigrem3s")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Impress" + CHR(227) + "o da Ficha Modelo 3" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Impress" + CHR(227) + "o da Ficha Modelo 3:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREMCD - Abre Relatorio de Movimentacao de Conta Diario (SIGREMCD)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREMCD()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREMCD")
        loForm = CREATEOBJECT("FormSIGREMCD")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                        "o de Conta Di" + CHR(225) + "rio" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                     "o de Conta Di" + CHR(225) + "rio:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGREMGR - Abre Relatorio de Movimentacao por Grupo (SIGREMGR)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGREMGR()
    LOCAL loForm, loException

    TRY
        GarantirClasse("FormSIGREMGR")
        loForm = CREATEOBJECT("FormSIGREMGR")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                        "o por Grupo" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Relat" + CHR(243) + "rio de Movimenta" + CHR(231) + CHR(227) + ;
                     "o por Grupo:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigOpDmp - Abre Cadastro de Demonstrativos de Balanco (SigPrDmo)
*
* GarantirClasse ANTES do CREATEOBJECT: desde 2026-10-28 os Forms e BOs sao
* carregados SOB DEMANDA (o SET PROCEDURE de todos os ~950 arquivos era
* quadratico). O GarantirClasse le start\indice_classes.txt e carrega o Form
* mais o fecho de dependencias dele (SigOpDmpBO, FormBuscaAuxiliar, ...).
*
* O Show() fica FORA do TRY (CLAUDE.md regra #29): o form e modal
* (WindowType = 1), logo o Show() BLOQUEIA e a tela inteira - cada Valid,
* cada Click - viveria dentro do bloco. Como em VFP9 o TRY/CATCH tem
* precedencia sobre o ON ERROR em qualquer ponto da pilha, um erro de runtime
* durante o uso saltaria para o CATCH, abandonaria o TRY, o loForm LOCAL
* perderia a referencia e o form seria DESTRUIDO - para o usuario, "a tela
* fecha sozinha e o menu continua".
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigOpDmp()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        GarantirClasse("FormSigOpDmp")
        loForm = CREATEOBJECT("FormSigOpDmp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormSigOpDmp" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cadastro de Demonstrativos de Balan" + ;
                     CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigoplin - Abre formulario de Cadastro de Lote de Instrucoes
* (SigPrLit). O TRY cobre SO a criacao; o Show() fica FORA (CLAUDE.md #29) -
* form modal dentro do TRY faria qualquer erro de runtime cair no CATCH e
* destruir a referencia, fechando a tela sozinha.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigoplin()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        GarantirClasse("Formsigoplin")
        loForm = CREATEOBJECT("Formsigoplin")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario Formsigoplin" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cadastro de Lote de Instru" + CHR(231) + CHR(245) + "es:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigOpMet - Abre formulario de Cadastro de Metas por Loja
* (SigOpMet). O TRY cobre SO a criacao; o Show() fica FORA (CLAUDE.md #29) -
* form modal dentro do TRY faria qualquer erro de runtime cair no CATCH e
* destruir a referencia, fechando a tela sozinha.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigOpMet()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        GarantirClasse("FormSigOpMet")
        loForm = CREATEOBJECT("FormSigOpMet")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormSigOpMet" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Cadastro de Metas por Loja:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGOPPEN - Pendencias Em Subniveis (worklist de movimentacoes
* aguardando baixa em subnivel - Aprovar/Reprovar/Cancelar). TRY cobre SO
* a criacao; o Show() fica FORA (CLAUDE.md #29) - form modal dentro do TRY
* faria qualquer erro de runtime cair no CATCH e destruir a referencia,
* fechando a tela sozinha.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGOPPEN()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGOPPEN")
        loForm = CREATEOBJECT("FormSIGOPPEN")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario FormSIGOPPEN" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Pend" + CHR(234) + "ncias Em Subn" + CHR(237) + "veis:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigoppop - Transferencia Entre Locais (SIGOPPOP)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigoppop()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        GarantirClasse("Formsigoppop")
        loForm = CREATEOBJECT("Formsigoppop")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario Formsigoppop" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Transfer" + CHR(234) + "ncia Entre Locais:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigoprbt - Lancamentos de Rebates (SIGOPRBT)
*
* O Init do form aceita o pAuto do legado (lote sem dialogo). Pelo MENU a
* chamada eh sempre INTERATIVA, entao nenhum argumento eh passado - a guarda de
* PCOUNT/VARTYPE do Init resolve a omissao como .F.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigoprbt()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        GarantirClasse("Formsigoprbt")
        loForm = CREATEOBJECT("Formsigoprbt")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario Formsigoprbt" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Lan" + CHR(231) + "amentos de Rebates:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigopsat - Integracao Aparelho SAT (SIGOPSAT)
*
* SEM .Show() de proposito (unico caso do menu.prg que diverge do padrao
* acima): Formsigopsat.Init() ja executa Visible=.T./Refresh()/Lerarquivos()
* (laco de integracao com a SAT.dll, ate o usuario pedir ESC)/Release(), na
* mesma ordem do Init legado - fiel ao fato de que o SIGOPSAT original
* tambem nunca espera um Show() externo (ver cabecalho de Formsigopsat.prg).
* Chamar .Show() aqui tentaria reabrir uma tela que, quando o CREATEOBJECT
* retorna, ja terminou o laco e ja se liberou.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigopsat()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        GarantirClasse("Formsigopsat")
        loForm = CREATEOBJECT("Formsigopsat")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formulario Formsigopsat" + CHR(13) + ;
                        "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir Integra" + CHR(231) + CHR(227) + "o Aparelho SAT:" + CHR(13) + CHR(13) + ;
                     "Erro: "      + loException.Message + CHR(13) + ;
                     "Linha: "     + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigOpVda - Abre o formulario de Geracao de Arquivos de Vendas
* (SIGOPVDA). Form OPERACIONAL sem CRUD - so filtros de selecao + grade +
* botoes de acao, todos ja habilitados dentro do proprio Init. Padrao
* canonico: TRY cobre so a CRIACAO, Show() fica FORA do TRY (CLAUDE.md #29).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigOpVda()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSigOpVda")
        loForm = CREATEOBJECT("FormSigOpVda")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Gera" + CHR(231) + CHR(227) + ;
                       "o de Arquivos de Vendas" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Gera" + CHR(231) + CHR(227) + ;
                     "o de Arquivos de Vendas:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigOpVdi - Abre a Pesquisa Detalhada (SIGOPVDI)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigOpVdi()
    LOCAL loForm, loException

    loForm = .NULL.

    TRY
        * Cria instancia do formulario
        GarantirClasse("FormSigOpVdi")
        loForm = CREATEOBJECT("FormSigOpVdi")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Pesquisa Detalhada" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Pesquisa Detalhada:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigmefis - Movimentos > Administracao da Impressora Fiscal (SIGMEFIS)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigmefis()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("Formsigmefis")
        loForm = CREATEOBJECT("Formsigmefis")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Administra" + CHR(231) + CHR(227) + ;
                       "o da Impressora Fiscal" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Administra" + CHR(231) + CHR(227) + ;
                     "o da Impressora Fiscal:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigIdVfn - Abre o formulario de Conferencia de Encerramento
* (Baixa de Etiquetas por leitura de codigo de barras)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigIdVfn()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigIdVfn")
        loForm = CREATEOBJECT("FormSigIdVfn")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Confer" + CHR(234) + ;
                       "ncia de Encerramento" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Confer" + CHR(234) + ;
                     "ncia de Encerramento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigAtAop - Cadastros > Operacoes do Departamento (SIGATAOP)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigAtAop()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigAtAop")
        loForm = CREATEOBJECT("FormSigAtAop")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Opera" + CHR(231) + CHR(245) + ;
                       "es do Departamento" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Opera" + CHR(231) + CHR(245) + ;
                     "es do Departamento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigAtCla - Cadastros > Classificacoes de Atendimento (SIGATCLA)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigAtCla()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigAtCla")
        loForm = CREATEOBJECT("FormSigAtCla")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Classifica" + CHR(231) + CHR(227) + ;
                       "o de Atendimento" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Classifica" + CHR(231) + CHR(227) + ;
                     "o de Atendimento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormsigatsac - Cadastros > Atendimento (SIGATSAC)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormsigatsac()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("Formsigatsac")
        loForm = CREATEOBJECT("Formsigatsac")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Atendimento" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Atendimento:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGCFMQF - Abre o cadastro de Maquina de Fundicao (SigCfMqf)
* Show() FORA do TRY (CLAUDE.md #29: Show de form modal dentro de TRY faz a
* tela fechar a cada erro de runtime). GarantirClasse antes do CREATEOBJECT
* (carga sob demanda - config.prg nao carrega Form/BO).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGCFMQF()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGCFMQF")
        loForm = CREATEOBJECT("FormSIGCFMQF")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de M" + CHR(225) + ;
                       "quina de Fundi" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de M" + CHR(225) + ;
                     "quina de Fundi" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGFIRLG - Abre o cadastro de Relatorio Gerencial (SigFiRlg)
* Show() FORA do TRY (CLAUDE.md #29: Show de form modal dentro de TRY faz a
* tela fechar a cada erro de runtime). GarantirClasse antes do CREATEOBJECT
* (carga sob demanda - config.prg nao carrega Form/BO).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGFIRLG()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGFIRLG")
        loForm = CREATEOBJECT("FormSIGFIRLG")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Relat" + CHR(243) + ;
                       "rio Gerencial" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Relat" + CHR(243) + ;
                     "rio Gerencial:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGFITBB - Abre o cadastro de Tabela de Tributos (SigFiTri)
* Show() FORA do TRY (CLAUDE.md #29: Show de form modal dentro de TRY faz a
* tela fechar a cada erro de runtime). GarantirClasse antes do CREATEOBJECT
* (carga sob demanda - config.prg nao carrega Form/BO).
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGFITBB()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGFITBB")
        loForm = CREATEOBJECT("FormSIGFITBB")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Tabela de Tributos" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Tabela de Tributos:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigIdIsc - Abre formulario de cadastro de Indice de Diluicao de
* Servicos (SigCdSvc)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigIdIsc()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigIdIsc")
        loForm = CREATEOBJECT("FormSigIdIsc")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de " + CHR(205) + "ndice de Dilui" + CHR(231) + CHR(227) + "o de Servi" + CHR(231) + "os" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de " + CHR(205) + "ndice de Dilui" + CHR(231) + CHR(227) + "o de Servi" + CHR(231) + "os:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigIdIsp - Abre formulario de cadastro de Indice de Diluicao de
* Servicos Polidor
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigIdIsp()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigIdIsp")
        loForm = CREATEOBJECT("FormSigIdIsp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de " + CHR(205) + "ndice de Dilui" + CHR(231) + CHR(227) + "o - Servi" + CHR(231) + "os Polidor" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de " + CHR(205) + "ndice de Dilui" + CHR(231) + CHR(227) + "o - Servi" + CHR(231) + "os Polidor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigIdIsr - Abre formulario de cadastro de Series de RPS (SigCdSrp)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigIdIsr()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigIdIsr")
        loForm = CREATEOBJECT("FormSigIdIsr")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de S" + CHR(233) + "ries de RPS" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de S" + CHR(233) + "ries de RPS:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* NOTA: Este arquivo contem apenas procedimentos
* A chamada de CriarMenuPrincipal() e READ EVENTS deve ser feita
* no programa principal (main.prg)
*------------------------------------------------------------------------------

*------------------------------------------------------------------------------
* AbrirFormSigLcNv2 - Abre formulario de Cadastro de Nivel de Localizacao
* Migrado de SIGLCNV2.SCX (frmcadastro / tabela SigLcNv2)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigLcNv2()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigLcNv2")
        loForm = CREATEOBJECT("FormSigLcNv2")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigLcNv3 - Abre formulario de Cadastro de Nivel de Localizacao
* Migrado de SIGLCNV3.SCX (frmcadastro / tabela SigLcNv3)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigLcNv3()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigLcNv3")
        loForm = CREATEOBJECT("FormSigLcNv3")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigLcNv4 - Abre formulario de Cadastro de Nivel de Localizacao
* Migrado de SIGLCNV4.SCX (frmcadastro / tabela SigLcNv4)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigLcNv4()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigLcNv4")
        loForm = CREATEOBJECT("FormSigLcNv4")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de N" + CHR(237) + "vel de Localiza" + CHR(231) + CHR(227) + "o:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigLcPes - Abre formulario de cadastro de Pesagem
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigLcPes()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigLcPes")
        loForm = CREATEOBJECT("FormSigLcPes")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Pesagem" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Pesagem:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigmdemp - Abre o formulario de Muda Empresa de Destino (SIGMDEMP)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigmdemp()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigmdemp")
        loForm = CREATEOBJECT("FormSigmdemp")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Muda Empresa de Destino" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Muda Empresa de Destino:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGMDVLR - Abre o formulario de Muda Valor (SIGMDVLR)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGMDVLR()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGMDVLR")
        loForm = CREATEOBJECT("FormSIGMDVLR")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Muda Valor" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Muda Valor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSIGMDVND - Abre o formulario de Muda Vendedor (SIGMDVND)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSIGMDVND()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSIGMDVND")
        loForm = CREATEOBJECT("FormSIGMDVND")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Muda Vendedor" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Muda Vendedor:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigMdMll - Abre o formulario de Selecao Manual de Mailing (SigMlItn)
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigMdMll()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigMdMll")
        loForm = CREATEOBJECT("FormSigMdMll")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio de Sele" + CHR(231) + CHR(227) + "o Manual de Mailing" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio de Sele" + CHR(231) + CHR(227) + "o Manual de Mailing:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC

*------------------------------------------------------------------------------
* AbrirFormSigNfcCt - Abre o formulario Executa Processos NFCe (SIGPRRSS)
*
* Dialogo modal que reenvia ao SEFAZ os documentos NFC-e emitidos em
* contingencia offline (*.CTG do diretorio fiscal) atraves da biblioteca
* DarumaFramework. O Init do form aceita UM parametro caractere opcional
* (LParameters pParam no legado): com ele a tela se auto-processa no Activate
* (execucao em lote). Aberto pelo menu, nenhum parametro eh passado - o
* operador aciona "Processar" manualmente.
*------------------------------------------------------------------------------
PROCEDURE AbrirFormSigNfcCt()
    LOCAL loForm, loException
    loForm = .NULL.

    TRY
        GarantirClasse("FormSigNfcCt")
        loForm = CREATEOBJECT("FormSigNfcCt")

        IF VARTYPE(loForm) <> "O"
            MostrarErro("Erro ao criar formul" + CHR(225) + "rio Executa Processos NFCe" + CHR(13) + ;
                       "VARTYPE retornou: " + VARTYPE(loForm), "Erro")
        ENDIF

    CATCH TO loException
        LOCAL lcMensagem
        lcMensagem = "Erro ao abrir formul" + CHR(225) + "rio Executa Processos NFCe:" + CHR(13) + CHR(13) + ;
                     "Erro: " + loException.Message + CHR(13) + ;
                     "Linha: " + TRANSFORM(loException.LineNo) + CHR(13) + ;
                     "Procedure: " + loException.Procedure

        MostrarErro(lcMensagem, "Erro Detalhado")
        loForm = .NULL.
    ENDTRY

    IF VARTYPE(loForm) = "O"
        *-- NAO chamar loForm.Release() - FormBase cuida disso
        loForm.Show()   && FORA do TRY (CLAUDE.md #29)
    ENDIF
ENDPROC
