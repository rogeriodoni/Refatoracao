# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (5)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'USUARIOS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'PROGRAMAS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CEMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DOPES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'EMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS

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
lcUpdate = [Update SigMvCab Set Empds = ']+lcEmpNew+[' Where EmpDopNums = ']+lcEdn+[' ]
If llOk And Thisform.poDataMgr.SqlExecute(lcUpdate) < 1
	Messagebox('Favor reinicializar o processo !!!',16,'Falha na Conexão (Update)')
Select crSigMdEmp
	llOk = Thisform.poDataMgr.Update('crSigMdEmp')
	Messagebox('Favor reinicializar o processo.',16,'Falha na Conexão (Update)')

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigmdemp.prg) - TRECHOS RELEVANTES PARA PASS SQL (1879 linhas total):

*-- Linhas 131 a 149:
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

*-- Linhas 720 a 739:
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

*-- Linhas 749 a 767:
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

*-- Linhas 776 a 877:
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
804:                 IF SQLEXEC(gnConnHandle, ;
805:                         "SELECT COUNT(*) AS nreg FROM SigCdAcE WHERE usuarios = " + EscaparSQL(loc_cUsu), ;
806:                         "cursor_4c_AcsEmp") > 0 AND USED("cursor_4c_AcsEmp") ;
807:                         AND RECCOUNT("cursor_4c_AcsEmp") > 0
808:                     SELECT cursor_4c_AcsEmp
809:                     GO TOP
810:                     loc_nTotal = NVL(cursor_4c_AcsEmp.nreg, 0)
811: 
812:                     *-- Reccount < 1 no legado = usuario sem restricao cadastrada
813:                     IF loc_nTotal > 0
814:                         loc_cFiltro = loc_cFiltro + IIF(EMPTY(loc_cFiltro), "", " AND ") + ;
815:                             "cemps IN (SELECT b.emps FROM SigCdAcE b WHERE b.usuarios = " + ;
816:                             EscaparSQL(loc_cUsu) + ")"
817:                     ENDIF
818:                 ENDIF
819: 
820:                 IF USED("cursor_4c_AcsEmp")
821:                     USE IN cursor_4c_AcsEmp
822:                 ENDIF
823:             ENDIF
824:         ENDIF
825: 
826:         RETURN loc_cFiltro
827:     ENDFUNC
828: 
829:     *--------------------------------------------------------------------------
830:     * ObterFiltroAcessoMovimento - UNIVERSO de operacoes que o usuario pode
831:     * escolher, transcrito de fAcessoMovmto (Framework\sigacess.PRG:508):
832:     *   - 4CONTROL -> Select Dopes From SigCdOpe (todas);
833:     *   - demais   -> as operacoes cujo NDopes esta entre os "Programas" que o
834:     *     usuario tem em SigCdAcU, UNIDAS as que vem do GRUPO do usuario
835:     *     (SigCdAcU com Usuarios = Space(10) ligado por SigCdAcG.Grupos).
836:     * O legado monta isso em dois cursores + Union All; aqui as duas listas
837:     * viram duas subconsultas IN ligadas por OR - mesmo conjunto de operacoes,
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

*-- Linhas 913 a 938:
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

*-- Linhas 992 a 1010:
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

*-- Linhas 1046 a 1071:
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

*-- Linhas 1111 a 1129:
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

*-- Linhas 1175 a 1200:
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

*-- Linhas 1240 a 1258:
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

*-- Linhas 1317 a 1335:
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

*-- Linhas 1345 a 1368:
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

*-- Linhas 1511 a 1533:
1511:     * gravar.
1512:     *
1513:     * Por que o Processar tambem precisa disto: o legado detecta o movimento
1514:     * inexistente pelo retorno do proprio UPDATE -
1515:     *     If Thisform.poDataMgr.SqlExecute(lcUpdate) < 1
1516:     *        Messagebox("Favor reinicializar o processo !!!", 16, ...)
1517:     * ou seja, ZERO linha afetada eh FALHA para ele. SQLEXEC do VFP9 NAO
1518:     * devolve a contagem de linhas de um UPDATE dentro de lote T-SQL: devolve
1519:     * >= 0 por ter executado, e com isso um EmpDopNums inexistente passaria
1520:     * calado, gravando uma linha de log em SigMdEmp para um movimento que
1521:     * nao existe. A consulta previa reproduz a protecao do legado usando a
1522:     * MESMA mensagem dele ("A Operacao Informada Nao foi localizada!!!",
1523:     * vinda de SigmdempBO.CarregarMovimento) - nada inventado.
1524:     *
1525:     * Fica ANTES do dialogo de confirmacao de proposito: nenhuma gravacao
1526:     * acontece em caminho nenhum, e nao faz sentido pedir confirmacao de uma
1527:     * alteracao impossivel.
1528:     *--------------------------------------------------------------------------
1529:     PROTECTED FUNCTION LocalizarMovimento()
1530:         LOCAL loc_oBO, loc_lAchou, loc_cMsg
1531: 
1532:         loc_lAchou = .F.
1533:         loc_oBO    = THIS.this_oBusinessObject

*-- Linhas 1602 a 1650:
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
1648:     *     BusinessBase ja executa DENTRO de SigmdempBO.Inserir (mesmo
1649:     *     tratamento de FormSigOpBlo). O conteudo da mensagem do legado -
1650:     *     chave do movimento, destino anterior e novo - nao se perde: eh

*-- Linhas 1663 a 1682:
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

*-- Linhas 1696 a 1747:
1696:         ELSE
1697:             IF !loc_oBO.this_lErroExibido
1698:                 MsgErro("Favor reinicializar o processo.", ;
1699:                     "Falha na Conex" + CHR(227) + "o (Update)")
1700:             ENDIF
1701:         ENDIF
1702:     ENDPROC
1703: 
1704:     *--------------------------------------------------------------------------
1705:     * BtnCancelarClick - SIGMDEMP.cntBotoes.btnSair.Click, inteiro:
1706:     *     ThisForm.Release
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

*-- Linhas 1771 a 1789:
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
1782:     *--------------------------------------------------------------------------
1783:     * BOParaForm - o sentido inverso de FormParaBO: leva o Business Object para
1784:     * a tela. No legado isso eh o final de btnCarregar.Click:
1785:     *     ThisForm.getEmpAnt.Value = LocalMvCab.EmpDs
1786:     *     ThisForm.getEmpAnt.Refresh
1787:     * ou seja, o UNICO campo que o legado escreve a partir do banco eh a
1788:     * Empresa de Destino ANTERIOR - os outros quatro (Empresa / Operacao /
1789:     * Numero / Destino Novo) sao ENTRADA do usuario, e sobrescreve-los aqui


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

