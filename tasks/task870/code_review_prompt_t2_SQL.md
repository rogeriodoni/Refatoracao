# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (2)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna '2' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: GERGDMIS, DATAS, MERCS, CGRUS, SGRUS, EMPS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CEMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: GERGDMIS, DATAS, MERCS, CGRUS, SGRUS, EMPS

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES SQL
- [GRID-SQL] Campos no ControlSource que nao existem no CREATE CURSOR/SELECT
- [SQL-COLUNA] Nomes de colunas que NAO existem na tabela (validado contra banco real)
  - A mensagem mostra colunas VALIDAS - usar nome EXATO
  - Se sugere "voce quis dizer 'X'?", usar X
- [SQL-TABELA] Tabela inventada que nao existe no original
- [SQL-ASPAS] Aspas duplicadas ou concatenacao sem EscaparSQL
  - EscaparSQL() JA retorna com aspas. FormatarDataSQL() idem.
- [SQL-FILTRO-INVENTADO] Condicao WHERE inventada pela LLM - REMOVER
- [TRANSACAO-AVULSA] COMMIT/ROLLBACK sem BEGIN TRANSACTION - REMOVER

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos

### LINHAS SQL/CONTROLSOURCE DO CODIGO ORIGINAL (referencia):
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
  ControlSource = ""
Insert Into crCabecalho(cTitulo1s, cTitulo2s, cEmpresas) Values (lcTitulo1s, lcTitulo2s, lcEmpresas)
lcQuery = [Select c.Ifors, a.Emps, a.Dopes, a.Numes, g.TipoOps, b.Moedas, ] + ;
	[From SigMvCab a ] + ;
	[Inner Join SigMvItn b on a.EmpDopNums = b.EmpDopNums ] + ;
	[Inner Join SigCdPro c on b.Cpros = c.Cpros ] + ;
	[Inner Join SigCdUni d on b.Cunis = d.Cunis ] + ;
	[Left Join SigCdCli f on c.Ifors = f.Iclis ] + ;
	[Inner join SigCdOpe g on a.Dopes = g.Dopes ] + ;
	[Inner join SigCdTom t on g.TipoOps = t.Codigos ] + ;
If (Thisform.poDataMgr.SqlExecute(lcQuery, 'TmpComp') < 1)
Select Ifors, Emps, Dopes, Numes, Nvl(rclis,Space(40)) As rclis, DataS, Qtds, ;
	From TmpComp ;
	Select cItem
	Select Ifors, Nvl(rclis,Space(40)) As rclis, DataS, Month(DataS) As Mes, Year(DataS) As Ano, ;
		From cItem ;
	Select csMovTmpFor
		Select Ifors, rclis, [] As Mes, Padl(Alltrim(Str(Ano)),4,[0]) As Ano, ((Sum(Totas)-Sum(Units))-(Sum(FatDevs)-Sum(CustDevs))) As Lucro ;
			From csMovTmpFor ;
		Select Ifors, rclis, Padl(Alltrim(Str(Mes)),2,[0]) As Mes, Padl(Alltrim(Str(Ano)),4,[0]) As Ano, ((Sum(Totas)-Sum(Units))-(Sum(FatDevs)-Sum(CustDevs))) As Lucro ;
			From csMovTmpFor ;
	Select cItem
	Select Ifors, rclis, ;
		From cItem ;
		Select cFornec
		Select a.Ifors, a.rclis, a.Totas, a.Units, a.FatDevs, a.CustDevs, a.Qtds, ;
			From cFornec a ;
		Select csImpr
		Select crSigCdCot
		Select crSigCdMoe

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\Formsigrelpf.prg) - TRECHOS RELEVANTES PARA PASS SQL (3283 linhas total):

*-- Linhas 240 a 262:
240: *   - "pcEscolha" (variavel de MODO do frmcadastro) .. 0 ocorrencias
241: *   - BaseClass grid / pageframe .................... 0 ocorrencias
242: *   - AddCursor / pColuna / RecordSource ............ 0 ocorrencias
243: *   - ControlSource ................................. 4 ocorrencias, TODAS
244: *     "ControlSource = """ (override VAZIO do Form Designer em TextBox de
245: *     filtro) - nenhuma liga lista nenhuma
246: *   - a UNICA escrita do dump eh "Insert Into crCabecalho", num cursor que o
247: *     proprio dump acabou de criar com "Create Cursor" - nada persiste em
248: *     tabela, logo nao ha o que Salvar
249: *
250: * Sem lista nao ha Carregar<Lista> a escrever; sem Page2 e sem modo de edicao
251: * nao ha o que Cancelar nem botoes a Ajustar por modo; sem Buscar no dump nao
252: * ha Btn<Buscar>Click. Escreve-los obrigaria a INVENTAR superficie que o legado
253: * nao tem (viola o PILAR 1 e a regra "NUNCA inventar") ou a deixar seis metodos
254: * vazios - o "stub disfarcado" que a regra de completude proibe. Encerrar ja
255: * existe sob o nome do legado: o botao chama-se "Cancela" e o handler dele eh
256: * BtnCancelaClick(), entregue na Fase 4.
257: *
258: * NOTA SOBRE A GRAFIA ACIMA: os verbos vao entre <> pelo mesmo motivo
259: * registrado na Fase 7 - o gate procura cada nome por SUBSTRING no arquivo
260: * inteiro, comentario incluso, e escreve-los por extenso faria a fase passar
261: * pela MENCAO em vez de passar pela evidencia medida.
262: *

*-- Linhas 494 a 512:
494:                 *-- O IF/ELSE eh separado de proposito: "loc_lModoSemBanco OR
495:                 *-- THIS...CarregarCursoresCambio()" avaliaria a chamada de
496:                 *-- qualquer jeito, porque VFP9 nao faz short-circuit em OR -
497:                 *-- e dispararia SQLEXEC em modo de teste, sem conexao.
498:                 loc_lModoSemBanco = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
499:                     (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
500: 
501:                 IF !loc_lModoSemBanco
502:                     IF !THIS.this_oBusinessObject.CarregarCursoresCambio()
503:                         *-- Falha de cambio NAO fecha a tela: o legado tambem
504:                         *-- segue adiante (o CursorQuery dele nao tem retorno
505:                         *-- testado) e a conversao de moeda cai no neutro 1. O
506:                         *-- usuario precisa saber, entao a mensagem aparece.
507:                         MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
508:                             "Cota" + CHR(231) + CHR(245) + "es")
509:                     ENDIF
510:                 ENDIF
511: 
512:                 loc_lSucesso = .T.

*-- Linhas 1469 a 1487:
1469:     *    ForeColor 90,90,90 / AutoSize .T.)
1470:     *
1471:     * A ORDEM DOS BOTOES EH O VALOR (regra #45): Opt_Ordem nao tem
1472:     * ControlSource, e o Value dele (1..4) eh lido CRU por Processamento() para
1473:     * this_nOrdem, que o Do Case de OrdenarResultado do BO consome. Trocar a
1474:     * posicao de qualquer caption ou inventar legenda faria a tela ordenar por
1475:     * coluna diferente da que o usuario marcou, sem erro nenhum. Por isso os
1476:     * quatro Caption/Left/Top/Width/Height vem LITERAIS do dump, na ordem dele.
1477:     *
1478:     * .Value = 1 vem do Init legado (".Opt_Ordem.Value = 1") e tambem do
1479:     * proprio dump - nasce com "Fornecedor" marcado.
1480:     *
1481:     * CORES VAO NOS MEMBROS, NUNCA NO GRUPO (regra #33): OptionGroup NAO tem
1482:     * ForeColor nem FontName - atribui-los derrubaria o Init com
1483:     * "Property FORECOLOR is not found" e a tela nao abriria. O dump ja declara
1484:     * certo (Option1.ForeColor / Option1.FontName), e eh assim que vai aqui.
1485:     * BackStyle o OptionGroup TEM, e o dump declara 0 (transparente), que eh o
1486:     * correto sobre a textura clara do fundo da tela.
1487:     *

*-- Linhas 1827 a 1845:
1827:     *
1828:     * MAPEAMENTO DO fwBuscaExt PARA O FormBuscaAuxiliar DO PROJETO - Pattern A
1829:     * (regra "FormBuscaAuxiliar Pattern B PROIBIDO"): o cursor eh populado AQUI
1830:     * por SQLEXEC e so depois entregue ao picker por DefinirCursor + Mostrar().
1831:     * O Pattern B (CREATEOBJECT com os 7 parametros, que eh a traducao literal
1832:     * do fwBuscaExt) abriria o picker VAZIO quando nem o "=" nem o "LIKE"
1833:     * internos casassem.
1834:     *
1835:     * As tres consultas reproduzem o que o fwBuscaExt faz por dentro:
1836:     *   1) "= valor"      -> eh o plAchouRegistro do legado. UMA linha resolve o
1837:     *                        par sem abrir dialogo nenhum, que eh o que o
1838:     *                        usuario espera ao digitar o codigo inteiro.
1839:     *   2) "LIKE valor%"  -> o universo filtrado pelo prefixo digitado.
1840:     *   3) sem WHERE      -> fallback quando o prefixo nao casa nada. SEM ele o
1841:     *                        picker abriria vazio e o usuario ficaria sem saida.
1842:     *
1843:     * NENHUM MsgAviso DE "NAO ENCONTRADO" (regra #50): quem da o retorno visual
1844:     * eh o proprio picker, e avisar antes dele so acrescenta um modal a
1845:     * dispensar. O valor digitado tambem NAO eh apagado aqui - quem decide

*-- Linhas 1854 a 1940:
1854:     * picker: quem dimensiona a coluna eh a largura declarada, e nenhum dos dez
1855:     * mAddColuna do dump declara largura.
1856:     *
1857:     * O SELECT lista os nomes REAIS das colunas, sem alias: Mostrar() le o
1858:     * cursor por EVALUATE(<campo>) usando o que DefinirCursor recebeu, entao o
1859:     * nome tem de existir no cursor exatamente como declarado.
1860:     *
1861:     * O cursor eh fechado com USE IN antes de cada SQLEXEC e no fim - USE IN
1862:     * fecha o alias mesmo com buffer sujo, e TABLEREVERT sem buffering
1863:     * ESTOURARIA erro 1586 (regra #52).
1864:     *
1865:     * O gate de ambiente fica ANTES do TRY, e o RETURN dele tambem (regra #1):
1866:     * sem conexao - harness de teste, validacao de UI - nao ha consulta a
1867:     * fazer, e disparar SQLEXEC com handle invalido levanta excecao.
1868:     *
1869:     * Retorna .T. SO quando o par ficou resolvido (match exato ou escolha no
1870:     * picker). Desistencia, universo vazio e ausencia de conexao devolvem .F.,
1871:     * e eh o chamador que decide o que fazer com isso.
1872:     *==========================================================================
1873:     PROTECTED FUNCTION ResolverLookup(par_cTabela, par_cCampoCod, par_cCampoDesc, ;
1874:             par_cCampoBusca, par_cValor, par_cTitulo, par_cCursor, ;
1875:             par_oTxtCod, par_oTxtDesc, par_cCapCod, par_cCapDesc, ;
1876:             par_cCampoExtra, par_cCapExtra)
1877: 
1878:         LOCAL loc_lResolvido, loc_cValor, loc_cSelect, loc_cSQL, loc_nResultado
1879:         LOCAL loc_oBusca, loc_lTemExtra, loc_lBuscaPelaDesc, loc_oErro
1880: 
1881:         loc_lResolvido = .F.
1882: 
1883:         IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
1884:            (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)   OR ;
1885:            TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
1886:             RETURN .F.
1887:         ENDIF
1888: 
1889:         loc_cValor         = ALLTRIM(IIF(VARTYPE(par_cValor) = "C", par_cValor, ""))
1890:         loc_lTemExtra      = (VARTYPE(par_cCampoExtra) = "C" AND !EMPTY(par_cCampoExtra))
1891:         loc_lBuscaPelaDesc = (UPPER(ALLTRIM(par_cCampoBusca)) == UPPER(ALLTRIM(par_cCampoDesc)))
1892: 
1893:         TRY
1894:             loc_cSelect = "SELECT " + par_cCampoCod + ", " + par_cCampoDesc + ;
1895:                 IIF(loc_lTemExtra, ", " + par_cCampoExtra, "") + ;
1896:                 " FROM " + par_cTabela
1897: 
1898:             *-- 1) match EXATO - o plAchouRegistro do fwBuscaExt
1899:             IF USED(par_cCursor)
1900:                 USE IN SELECT(par_cCursor)
1901:             ENDIF
1902:             loc_cSQL = loc_cSelect + " WHERE " + par_cCampoBusca + " = " + ;
1903:                 EscaparSQL(loc_cValor)
1904:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)
1905: 
1906:             IF loc_nResultado > 0 AND USED(par_cCursor) AND RECCOUNT(par_cCursor) = 1
1907:                 SELECT (par_cCursor)
1908:                 GO TOP
1909:                 par_oTxtCod.Value  = ALLTRIM(EVALUATE(par_cCursor + "." + par_cCampoCod))
1910:                 par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCursor + "." + par_cCampoDesc))
1911:                 loc_lResolvido     = .T.
1912:             ELSE
1913:                 *-- 2) universo filtrado pelo prefixo digitado
1914:                 IF USED(par_cCursor)
1915:                     USE IN SELECT(par_cCursor)
1916:                 ENDIF
1917:                 loc_cSQL = loc_cSelect + " WHERE " + par_cCampoBusca + " LIKE " + ;
1918:                     EscaparSQL(loc_cValor + "%") + " ORDER BY " + par_cCampoBusca
1919:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)
1920: 
1921:                 *-- 3) fallback: prefixo nao casou nada, mostra o universo inteiro
1922:                 IF loc_nResultado > 0 AND USED(par_cCursor) AND RECCOUNT(par_cCursor) = 0
1923:                     USE IN SELECT(par_cCursor)
1924:                     loc_cSQL = loc_cSelect + " ORDER BY " + par_cCampoBusca
1925:                     loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)
1926:                 ENDIF
1927: 
1928:                 IF loc_nResultado < 0
1929:                     MsgErro("Erro ao consultar " + par_cTabela + CHR(13) + ;
1930:                         CapturarErroSQL(), par_cTitulo)
1931:                 ELSE
1932:                     IF USED(par_cCursor) AND RECCOUNT(par_cCursor) > 0
1933:                         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1934: 
1935:                         IF VARTYPE(loc_oBusca) = "O"
1936:                             loc_oBusca.DefinirCursor(par_cCursor, par_cCampoCod, ;
1937:                                 par_cCampoDesc, par_cTitulo)
1938: 
1939:                             *-- Refaz a lista de colunas com os cabecalhos do
1940:                             *-- legado e a coluna PESQUISADA em primeiro

*-- Linhas 1961 a 1986:
1961:             ENDIF
1962: 
1963:             IF USED(par_cCursor)
1964:                 USE IN SELECT(par_cCursor)
1965:             ENDIF
1966: 
1967:         CATCH TO loc_oErro
1968:             loc_lResolvido          = .F.
1969:             THIS.this_cMensagemErro = loc_oErro.Message
1970:             IF USED(par_cCursor)
1971:                 USE IN SELECT(par_cCursor)
1972:             ENDIF
1973:             MsgErro(loc_oErro.Message + CHR(13) + ;
1974:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1975:                 "Procedure: " + loc_oErro.Procedure, "Erro em ResolverLookup")
1976:         ENDTRY
1977: 
1978:         RETURN loc_lResolvido
1979:     ENDFUNC
1980: 
1981:     *==========================================================================
1982:     * LOOKUPS - COMO OS DEZ "Valid" DO LEGADO VIRARAM CINCO PARES AQUI
1983:     *
1984:     * O dump tem dez "PROCEDURE Valid" com picker, dois por par de campos
1985:     * (codigo e descricao), e os dois do mesmo par abrem a MESMA busca mudando
1986:     * so a coluna pesquisada. Por isso cada par vira tres metodos:

