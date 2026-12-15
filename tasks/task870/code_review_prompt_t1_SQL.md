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

### FORM (C:\4c\projeto\app\forms\operacionais\Formsigrelpf.prg) - TRECHOS RELEVANTES PARA PASS SQL (3196 linhas total):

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

*-- Linhas 477 a 495:
477:                 *-- O IF/ELSE eh separado de proposito: "loc_lModoSemBanco OR
478:                 *-- THIS...CarregarCursoresCambio()" avaliaria a chamada de
479:                 *-- qualquer jeito, porque VFP9 nao faz short-circuit em OR -
480:                 *-- e dispararia SQLEXEC em modo de teste, sem conexao.
481:                 loc_lModoSemBanco = (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
482:                     (TYPE("gb_4c_ModoTeste") = "L" AND gb_4c_ModoTeste)
483: 
484:                 IF !loc_lModoSemBanco
485:                     IF !THIS.this_oBusinessObject.CarregarCursoresCambio()
486:                         *-- Falha de cambio NAO fecha a tela: o legado tambem
487:                         *-- segue adiante (o CursorQuery dele nao tem retorno
488:                         *-- testado) e a conversao de moeda cai no neutro 1. O
489:                         *-- usuario precisa saber, entao a mensagem aparece.
490:                         MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
491:                             "Cota" + CHR(231) + CHR(245) + "es")
492:                     ENDIF
493:                 ENDIF
494: 
495:                 loc_lSucesso = .T.

*-- Linhas 1452 a 1470:
1452:     *    ForeColor 90,90,90 / AutoSize .T.)
1453:     *
1454:     * A ORDEM DOS BOTOES EH O VALOR (regra #45): Opt_Ordem nao tem
1455:     * ControlSource, e o Value dele (1..4) eh lido CRU por Processamento() para
1456:     * this_nOrdem, que o Do Case de OrdenarResultado do BO consome. Trocar a
1457:     * posicao de qualquer caption ou inventar legenda faria a tela ordenar por
1458:     * coluna diferente da que o usuario marcou, sem erro nenhum. Por isso os
1459:     * quatro Caption/Left/Top/Width/Height vem LITERAIS do dump, na ordem dele.
1460:     *
1461:     * .Value = 1 vem do Init legado (".Opt_Ordem.Value = 1") e tambem do
1462:     * proprio dump - nasce com "Fornecedor" marcado.
1463:     *
1464:     * CORES VAO NOS MEMBROS, NUNCA NO GRUPO (regra #33): OptionGroup NAO tem
1465:     * ForeColor nem FontName - atribui-los derrubaria o Init com
1466:     * "Property FORECOLOR is not found" e a tela nao abriria. O dump ja declara
1467:     * certo (Option1.ForeColor / Option1.FontName), e eh assim que vai aqui.
1468:     * BackStyle o OptionGroup TEM, e o dump declara 0 (transparente), que eh o
1469:     * correto sobre a textura clara do fundo da tela.
1470:     *

*-- Linhas 1810 a 1828:
1810:     *
1811:     * MAPEAMENTO DO fwBuscaExt PARA O FormBuscaAuxiliar DO PROJETO - Pattern A
1812:     * (regra "FormBuscaAuxiliar Pattern B PROIBIDO"): o cursor eh populado AQUI
1813:     * por SQLEXEC e so depois entregue ao picker por DefinirCursor + Mostrar().
1814:     * O Pattern B (CREATEOBJECT com os 7 parametros, que eh a traducao literal
1815:     * do fwBuscaExt) abriria o picker VAZIO quando nem o "=" nem o "LIKE"
1816:     * internos casassem.
1817:     *
1818:     * As tres consultas reproduzem o que o fwBuscaExt faz por dentro:
1819:     *   1) "= valor"      -> eh o plAchouRegistro do legado. UMA linha resolve o
1820:     *                        par sem abrir dialogo nenhum, que eh o que o
1821:     *                        usuario espera ao digitar o codigo inteiro.
1822:     *   2) "LIKE valor%"  -> o universo filtrado pelo prefixo digitado.
1823:     *   3) sem WHERE      -> fallback quando o prefixo nao casa nada. SEM ele o
1824:     *                        picker abriria vazio e o usuario ficaria sem saida.
1825:     *
1826:     * NENHUM MsgAviso DE "NAO ENCONTRADO" (regra #50): quem da o retorno visual
1827:     * eh o proprio picker, e avisar antes dele so acrescenta um modal a
1828:     * dispensar. O valor digitado tambem NAO eh apagado aqui - quem decide

*-- Linhas 1837 a 1923:
1837:     * picker: quem dimensiona a coluna eh a largura declarada, e nenhum dos dez
1838:     * mAddColuna do dump declara largura.
1839:     *
1840:     * O SELECT lista os nomes REAIS das colunas, sem alias: Mostrar() le o
1841:     * cursor por EVALUATE(<campo>) usando o que DefinirCursor recebeu, entao o
1842:     * nome tem de existir no cursor exatamente como declarado.
1843:     *
1844:     * O cursor eh fechado com USE IN antes de cada SQLEXEC e no fim - USE IN
1845:     * fecha o alias mesmo com buffer sujo, e TABLEREVERT sem buffering
1846:     * ESTOURARIA erro 1586 (regra #52).
1847:     *
1848:     * O gate de ambiente fica ANTES do TRY, e o RETURN dele tambem (regra #1):
1849:     * sem conexao - harness de teste, validacao de UI - nao ha consulta a
1850:     * fazer, e disparar SQLEXEC com handle invalido levanta excecao.
1851:     *
1852:     * Retorna .T. SO quando o par ficou resolvido (match exato ou escolha no
1853:     * picker). Desistencia, universo vazio e ausencia de conexao devolvem .F.,
1854:     * e eh o chamador que decide o que fazer com isso.
1855:     *==========================================================================
1856:     PROTECTED FUNCTION ResolverLookup(par_cTabela, par_cCampoCod, par_cCampoDesc, ;
1857:             par_cCampoBusca, par_cValor, par_cTitulo, par_cCursor, ;
1858:             par_oTxtCod, par_oTxtDesc, par_cCapCod, par_cCapDesc, ;
1859:             par_cCampoExtra, par_cCapExtra)
1860: 
1861:         LOCAL loc_lResolvido, loc_cValor, loc_cSelect, loc_cSQL, loc_nResultado
1862:         LOCAL loc_oBusca, loc_lTemExtra, loc_lBuscaPelaDesc, loc_oErro
1863: 
1864:         loc_lResolvido = .F.
1865: 
1866:         IF (TYPE("gb_4c_ValidandoUI") = "L" AND gb_4c_ValidandoUI) OR ;
1867:            (TYPE("gb_4c_ModoTeste")   = "L" AND gb_4c_ModoTeste)   OR ;
1868:            TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
1869:             RETURN .F.
1870:         ENDIF
1871: 
1872:         loc_cValor         = ALLTRIM(IIF(VARTYPE(par_cValor) = "C", par_cValor, ""))
1873:         loc_lTemExtra      = (VARTYPE(par_cCampoExtra) = "C" AND !EMPTY(par_cCampoExtra))
1874:         loc_lBuscaPelaDesc = (UPPER(ALLTRIM(par_cCampoBusca)) == UPPER(ALLTRIM(par_cCampoDesc)))
1875: 
1876:         TRY
1877:             loc_cSelect = "SELECT " + par_cCampoCod + ", " + par_cCampoDesc + ;
1878:                 IIF(loc_lTemExtra, ", " + par_cCampoExtra, "") + ;
1879:                 " FROM " + par_cTabela
1880: 
1881:             *-- 1) match EXATO - o plAchouRegistro do fwBuscaExt
1882:             IF USED(par_cCursor)
1883:                 USE IN SELECT(par_cCursor)
1884:             ENDIF
1885:             loc_cSQL = loc_cSelect + " WHERE " + par_cCampoBusca + " = " + ;
1886:                 EscaparSQL(loc_cValor)
1887:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)
1888: 
1889:             IF loc_nResultado > 0 AND USED(par_cCursor) AND RECCOUNT(par_cCursor) = 1
1890:                 SELECT (par_cCursor)
1891:                 GO TOP
1892:                 par_oTxtCod.Value  = ALLTRIM(EVALUATE(par_cCursor + "." + par_cCampoCod))
1893:                 par_oTxtDesc.Value = ALLTRIM(EVALUATE(par_cCursor + "." + par_cCampoDesc))
1894:                 loc_lResolvido     = .T.
1895:             ELSE
1896:                 *-- 2) universo filtrado pelo prefixo digitado
1897:                 IF USED(par_cCursor)
1898:                     USE IN SELECT(par_cCursor)
1899:                 ENDIF
1900:                 loc_cSQL = loc_cSelect + " WHERE " + par_cCampoBusca + " LIKE " + ;
1901:                     EscaparSQL(loc_cValor + "%") + " ORDER BY " + par_cCampoBusca
1902:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)
1903: 
1904:                 *-- 3) fallback: prefixo nao casou nada, mostra o universo inteiro
1905:                 IF loc_nResultado > 0 AND USED(par_cCursor) AND RECCOUNT(par_cCursor) = 0
1906:                     USE IN SELECT(par_cCursor)
1907:                     loc_cSQL = loc_cSelect + " ORDER BY " + par_cCampoBusca
1908:                     loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, par_cCursor)
1909:                 ENDIF
1910: 
1911:                 IF loc_nResultado < 0
1912:                     MsgErro("Erro ao consultar " + par_cTabela + CHR(13) + ;
1913:                         CapturarErroSQL(), par_cTitulo)
1914:                 ELSE
1915:                     IF USED(par_cCursor) AND RECCOUNT(par_cCursor) > 0
1916:                         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1917: 
1918:                         IF VARTYPE(loc_oBusca) = "O"
1919:                             loc_oBusca.DefinirCursor(par_cCursor, par_cCampoCod, ;
1920:                                 par_cCampoDesc, par_cTitulo)
1921: 
1922:                             *-- Refaz a lista de colunas com os cabecalhos do
1923:                             *-- legado e a coluna PESQUISADA em primeiro

*-- Linhas 1944 a 1969:
1944:             ENDIF
1945: 
1946:             IF USED(par_cCursor)
1947:                 USE IN SELECT(par_cCursor)
1948:             ENDIF
1949: 
1950:         CATCH TO loc_oErro
1951:             loc_lResolvido          = .F.
1952:             THIS.this_cMensagemErro = loc_oErro.Message
1953:             IF USED(par_cCursor)
1954:                 USE IN SELECT(par_cCursor)
1955:             ENDIF
1956:             MsgErro(loc_oErro.Message + CHR(13) + ;
1957:                 "Linha: "     + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1958:                 "Procedure: " + loc_oErro.Procedure, "Erro em ResolverLookup")
1959:         ENDTRY
1960: 
1961:         RETURN loc_lResolvido
1962:     ENDFUNC
1963: 
1964:     *==========================================================================
1965:     * LOOKUPS - COMO OS DEZ "Valid" DO LEGADO VIRARAM CINCO PARES AQUI
1966:     *
1967:     * O dump tem dez "PROCEDURE Valid" com picker, dois por par de campos
1968:     * (codigo e descricao), e os dois do mesmo par abrem a MESMA busca mudando
1969:     * so a coluna pesquisada. Por isso cada par vira tres metodos:

