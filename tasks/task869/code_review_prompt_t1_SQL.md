# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (4)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DO' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, DOPES, ETIQS, NUMES, GRUPOS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DOPPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, DOPES, ETIQS, NUMES, GRUPOS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'NUMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, DOPES, ETIQS, NUMES, GRUPOS, CONTAS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DEPO' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: EMPDOPNUMS, DOPES, ETIQS, NUMES, GRUPOS, CONTAS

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
	Select TmpEnc
	Delete All For Empty(Dopps) Or Empty(Numps)
	Select TmpBaixa
	Delete All
	Select TmpEnc
		lcQuery = [Select Emps, DopeOs, NumeOs, CBars, Cpros, Qtds, Nops ] + ; 
				    [From SigOpEtq ] + ;
		If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'crSigOpEtq') < 1)
		Select crSigOpEtq
			Select crSigMvCab
			Insert Into TmpBaixa (CodBarra, CPros, Dopes, Numes, Qtde, Nops, Grupods, Contads, Oper, Num, DescrDs) ;
	lcQuery = [Select a.Emps, a.DopeOs, a.NumeOs, a.CBars, a.Cpros, a.Qtds, a.Nops, a.Dopes, a.Numes ] + ;
				[From SigOpEtq a, SigCdOpd b ] + ;
	If (ThisForm.poDataMgr.SqlExecute(lcQuery, 'TmpEnc') < 1)
	Select TmpBaixa
	Delete All
	Select TmpEnc
		Select crSigMvCab
		Insert Into TmpBaixa (CodBarra, CPros, Dopes, Numes, Qtde, Nops, Grupods, Contads, Oper, Num, DescrDs) ;
Insert Into Cabecalho (NomeEmpresa, Titulo, SubTitulo) ;
Select TmpBaixa
		Select crSigCdOpd
	Select crSigCdOpd
	If Not Seek(_Chave) Or !InList(crSigCdOpd.Etiqs,1,4)
			Select * From crSigCdOpd Where Etiqs In (1,4) Into Cursor TmpOpp
			Select TmpOpp
		Select TmpEnc
		=Seek(crSigCdOpd.Dopps + Str(_Numes, 10))
		Select crSigCdNec
		Select TmpEnc
	Select crSigCdNec
	Select TmpEnc
	=Seek(crSigCdOpd.Dopps + Str(_Numes, 10))
		Select TmpEnc

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigReLec.prg) - TRECHOS RELEVANTES PARA PASS SQL (2765 linhas total):

*-- Linhas 48 a 66:
48: *
49: * Fase 4 - grade e botoes de acao:
50: *   - ConfigurarGrade()      - GradeEncerra do legado (grd_4c_Dados)
51: *   - VincularGrade()        - RecordSource/ControlSource + Width + Caption
52: *   - AjustarGradePorModo()  - ".GradeEncerra.Enabled = .f." do modo NotEncer
53: *   - CarregarDados()        - funil unico de carga/repintura da grade
54: *   - RepintarGrade()        - ".GradeEncerra.Refresh" do legado
55: *   - ConfigurarBotoesAcao() - Imprimir / Visualizar / Sair (Encerrar)
56: *
57: * Fase 5 - rotulo e combo de ordenacao (ultimos controles do SCX):
58: *   - ConfigurarCamposFiltro() - Label1 + Cmb_Ordem do legado
59: *                                (lbl_4c_Label1 / cbo_4c_Cmb_Ordem)
60: *   - SincronizarOrdem()       - "lnOrdem = ThisForm.Cmb_Ordem.Value", o
61: *                                funil unico de leitura da ordenacao
62: *
63: * COM A FASE 5 A SUPERFICIE VISUAL DA TELA ESTA COMPLETA: os nove objetos do
64: * SCX estao todos criados. Nao existe "Page2 - campos" a entregar nas fases
65: * seguintes porque este SCX nao tem PageFrame nem outro campo - o que resta sao
66: * os EVENTOS (o Click dos tres botoes e os dois Valid das colunas da grade).

*-- Linhas 104 a 122:
104: *                                tela, que nasce com TitleBar = 0)
105: *   - ExecutarSaida()          - FUNIL unico de emissao, na MESMA ordem de
106: *                                passos do "imprime" legado
107: *   - ValidarGradeParaSaida()  - o "Delete All For Empty(...)" + "If Eof()" +
108: *                                'Ao Menos Uma Operacao Deve Ser Informada!!!'
109: *   - FocarPrimeiraCelula()    - "GradeEncerra.Column1.Text1.SetFocus"
110: *   - HabilitarBotoesAcao()    - estado dos botoes durante o processamento
111: *   - ExecutarReportForm()     - "Report Form SigReLec Preview|to Print Prompt"
112: *                                com path, guard de existencia, isolamento de
113: *                                locale e reconstrucao do menu
114: *
115: * A Fase 7 tambem fechou o BO: MontarEmpDopNums, ResolverGrupoConta,
116: * GravarLinhaBaixa, ProcessarDigitadas, ProcessarNaoRecebidos,
117: * ProcessarEncerramentos, TemDadosParaRelatorio, MontarCabecalho e
118: * AplicarOrdenacao.
119: *
120: * Fase 8 - CONSOLIDACAO FINAL. Nao ha metodo novo a entregar: os NOVE metodos
121: * do dump legado (imprime, Init, Load, Release, os dois Valid de coluna e os
122: * tres Click) ja estao portados, a superficie visual tem os nove objetos do

*-- Linhas 144 a 174:
144: *
145: *   - A TRANSFERENCIA EM BLOCO mapearia os campos de uma FICHA de volta ao BO.
146: *     Aqui nao ha ficha: os dois unicos campos editaveis sao as celulas da
147: *     grade, que o usuario digita direto sobre o cursor local (ControlSource),
148: *     e o unico parametro de tela que o BO precisa - a ordenacao do combo -
149: *     chega por SincronizarOrdem(), que eh o "lnOrdem = ThisForm.Cmb_Ordem.Value"
150: *     do legado. Inventar os dois metodos aqui seria criar mapeamento generico
151: *     para campo que JA esta ligado, ou metodo vazio (proibido pela regra de
152: *     completude).
153: *   - O METODO DE CARGA DA LISTA popularia a grade de um cadastro. A grade desta
154: *     tela eh de ENTRADA, nao de listagem: o Load legado a cria vazia com um
155: *     Append Blank e quem a alimenta eh a digitacao. O funil de carga/repintura
156: *     existe e se chama CarregarDados() - o NOME muda porque a carga eh outra, a
157: *     obrigacao de repintar continua (CLAUDE.md #21).
158: *   - O BOTAO DE GRAVAR nao existe porque esta tela NAO GRAVA NADA. O dump nao
159: *     tem objeto nem metodo de gravacao, e os unicos INSERT do processamento vao
160: *     para cursores LOCAIS (o TmpBaixa que o FRX consome). O botao de acao do
161: *     legado chama-se Visualizar / Imprimir, e os handlers dele estao neste
162: *     arquivo.
163: *
164: *------------------------------------------------------------------------------
165: * INTEGRACAO COM O MENU
166: *------------------------------------------------------------------------------
167: * O legado registra esta tela DUAS vezes, no MESMO submenu
168: * (Relatorios -> Industrial, popup 'RPROD' de sigmen.prg:4494-4508), uma por
169: * modo:
170: *
171: *   'Documentos de Encerramento'    -> DO FORM SigReLec
172: *   'Encerramentos nao Recebidos'   -> DO FORM SigReLec WITH .T.,'SigReLec'
173: *
174: * Por isso ha DOIS procedures no menu.prg (AbrirFormSigReLec e

*-- Linhas 358 a 421:
358:         ENDIF
359: 
360:         TRY
361:             *-- SET DELETED ON na datasession PRIVADA desta tela.
362:             *--
363:             *-- O config.prg liga DELETED na sessao 1, mas form com
364:             *-- DataSession = 2 nasce com os SETs no DEFAULT do VFP (medido:
365:             *-- DELETED = OFF) e o FormBase.Init so repoe DATE/CENTURY. O legado
366:             *-- rodava com DELETED ON (fConfigGeral), e esta tela DEPENDE disso:
367:             *-- a validacao de saida faz "Delete All For Empty(Dopps) Or
368:             *-- Empty(Numps)" e decide por EOF() logo depois. Medido no VFP9 em
369:             *-- cursor com uma unica linha em branco: com DELETED OFF o registro
370:             *-- apagado continua visivel e EOF() devolve .F.; com DELETED ON,
371:             *-- .T. - ou seja, sem este SET a grade TODA em branco passa pelo
372:             *-- gate como se tivesse operacao informada, o processamento roda em
373:             *-- cima de linha vazia e o usuario recebe "Nenhuma Etiqueta
374:             *-- Selecionada" em vez de "Ao Menos Uma Operacao Deve Ser
375:             *-- Informada". Sem erro, sem log.
376:             *--
377:             *-- Fica no inicio do Init, ANTES de qualquer CREATE CURSOR, para
378:             *-- valer em todo caminho da tela (grade, validacao e
379:             *-- processamento). O BO repete o SET no proprio funil de
380:             *-- processamento de proposito: la ele protege o "Delete All" do
381:             *-- cursor de saida mesmo se o BO for exercitado fora deste form.
382:             SET DELETED ON
383: 
384:             *-- Fundo da tela (Picture do form no SCX legado)
385:             THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
386: 
387:             THIS.this_oBusinessObject = CREATEOBJECT("SigReLecBO")
388: 
389:             IF VARTYPE(THIS.this_oBusinessObject) = "O"
390:                 *-- Propaga o modo e a empresa para o BO
391:                 THIS.this_oBusinessObject.this_lNotEncer = THIS.this_lNotEncer
392: 
393:                 IF !EMPTY(THIS.this_cEmpresa)
394:                     THIS.this_oBusinessObject.this_cEmpresa = THIS.this_cEmpresa
395:                 ENDIF
396: 
397:                 *-- Titulo do relatorio segue o modo, igual ao Insert Into
398:                 *-- Cabecalho do legado
399:                 THIS.this_oBusinessObject.this_cTituloRelatorio = ;
400:                     IIF(THIS.this_lNotEncer, ;
401:                         THIS.this_oBusinessObject.this_cTituloNaoRecebidos, ;
402:                         THIS.this_oBusinessObject.this_cTituloEncerramento)
403: 
404:                 *-- Cursores locais (PROCEDURE Load do legado). Vem ANTES dos
405:                 *-- containers porque a grade da Fase 4 se liga a eles, e
406:                 *-- ControlSource apontando para cursor inexistente derruba o
407:                 *-- Init inteiro (regra #41).
408:                 THIS.CriarCursoresLocais()
409: 
410:                 *-- Cursores de REFERENCIA do Init legado (crSigCdPam). Vem
411:                 *-- depois dos cursores locais e antes dos controles: a grade
412:                 *-- nao depende deles, mas a validacao das celulas sim, e o
413:                 *-- legado tambem os carrega no Init.
414:                 THIS.CarregarCursoresReferencia()
415: 
416:                 *-- Controles na ORDEM do dump. A ordem de criacao eh que define
417:                 *-- o z-order (o ultimo AddObject desenha por cima), e aqui ela
418:                 *-- importa em DOIS pontos:
419:                 *--   (a) os tres botoes ficam em Top = 3, ou seja DENTRO da
420:                 *--       area da faixa do cabecalho (Top 0..80): criados ANTES
421:                 *--       dela, a faixa os COBRE;

*-- Linhas 617 a 681:
617:     *
618:     * As propriedades que o SCX NAO declara vem da CLASSE fwgrade, lida no dump
619:     * do framework (docs\FRAMEWORK_class_codigo_fonte.txt):
620:     *     AllowHeaderSizing .F. / AllowRowSizing .F. / DeleteMark .F. /
621:     *     ScrollBars 2 / GridLineColor 238,238,238 / HighlightBackColor 90,90,90
622:     *
623:     * RecordMark = .F. eh desvio DELIBERADO do legado - a classe fwgrade declara
624:     * SO o DeleteMark, logo no legado o RecordMark fica no default .T. Eh a
625:     * convencao do projeto para grade de form OPERACIONAL criada por AddObject
626:     * (a barra de marcacao nao deve aparecer na lateral esquerda), e eh o mesmo
627:     * tratamento do form IRMAO desta familia (FormSigIdRpr, grade identica de
628:     * Dopps/Numps). A linha corrente continua identificada pelo realce
629:     * (HighlightBackColor acima).
630:     *
631:     * A grade eh EDITAVEL - o usuario DIGITA as operacoes nela - entao
632:     * ReadOnly = .F. explicito, igual ao default da classe legado. No modo
633:     * this_lNotEncer o legado DESABILITA a grade inteira; isso nao fica aqui e
634:     * sim em AjustarGradePorModo, que roda tambem em toda recarga.
635:     *
636:     * ColumnCount eh definido UMA unica vez, aqui: reatribui-lo recria os
637:     * objetos Column e destruiria o que for posto nas colunas por AddObject
638:     * (as celulas de lookup dos dois Valid do legado, nas fases seguintes).
639:     *
640:     * FontName/FontSize vao no nivel do GRID e tambem por Column/Header1/Text1,
641:     * exatamente como o dump declara. A heranca torna a repeticao redundante
642:     * (medido: Grid.FontName ja chega sozinho a Column/Header1/Text1), mas
643:     * transcrever mantem o bloco conferivel linha a linha contra o SCX.
644:     *
645:     * A divisao com VincularGrade nao eh enfeite: aqui ficam SO as propriedades
646:     * que NAO dependem do cursor. Tudo o que se perde quando RecordSource e
647:     * ControlSource sao reatribuidos (Column.Width e Header1.Caption) mora no
648:     * Vincular, e so la - assim a reaplicacao nunca diverge do bloco inicial.
649:     *==========================================================================
650:     PROTECTED PROCEDURE ConfigurarGrade()
651:         THIS.AddObject("grd_4c_Dados", "Grid")
652: 
653:         WITH THIS.grd_4c_Dados
654:             .Top                = 147
655:             .Left               = 211
656:             .Width              = 239
657:             .Height             = 156
658:             .ColumnCount        = 2
659:             .FontName           = "Tahoma"
660:             .FontSize           = 8
661:             .RowHeight          = 17
662:             .Panel              = 1
663:             .TabIndex           = 1
664:             .AllowHeaderSizing  = .F.
665:             .AllowRowSizing     = .F.
666:             .DeleteMark         = .F.
667:             .RecordMark         = .F.
668:             .ScrollBars         = 2
669:             .GridLineColor      = RGB(238, 238, 238)
670:             .HighlightBackColor = RGB(90, 90, 90)
671:             .ReadOnly           = .F.
672:             .Visible            = .T.
673:         ENDWITH
674: 
675:         *-- Column1 = "Operacao" (Dopps C(20)).
676:         *
677:         *-- Format/ReadOnly/Movable/Resizable sao da COLUMN; Caption e
678:         *-- Alignment do titulo sao do HEADER1; fonte, borda, margem e cores da
679:         *-- celula sao do TEXT1. Escrever qualquer um no objeto errado ou estoura
680:         *-- no Init (Header nao tem BorderStyle/Margin/Format) ou formata o
681:         *-- cabecalho em silencio achando que formatou a celula.

*-- Linhas 734 a 773:
734:     * VINCULARGRADE
735:     *
736:     * Equivalente ao RecordSource = "TmpEnc" que o SCX declara, mais os
737:     * ControlSource que o legado resolve sozinho (la a grade eh desenhada sobre
738:     * o cursor no Form Designer; aqui o bind eh explicito).
739:     *
740:     * Metodo SEPARADO de proposito, e PUBLIC: todo caminho que recria o cursor
741:     * derruba o binding do Grid, e grade desvinculada vira um retangulo branco
742:     * sem coluna nenhuma - sem erro, sem log.
743:     *
744:     * ORDEM CANONICA obrigatoria: RecordSource -> ControlSource -> Width ->
745:     * Header1.Caption. Atribuir RecordSource/ControlSource RECALCULA a largura
746:     * das colunas para o default (~90) e reseta os captions para "Header1"; por
747:     * isso Width e Caption sao reaplicados DEPOIS - senao a grade abre com
748:     * colunas quadradas e cabecalho generico.
749:     *
750:     * ColumnCount NAO eh tocado aqui (ver ConfigurarGrade).
751:     *
752:     * Devolve .F. - sem tocar em nada - quando o cursor ainda nao existe ou nao
753:     * tem as duas colunas da grade. O guard do SEGUNDO caso existe porque o
754:     * LEGADO, no modo NotEncer, REUSA o alias da grade como destino da consulta
755:     * remota ("SqlExecute(lcQuery, 'TmpEnc')" no imprime), trocando a estrutura
756:     * dele por uma sem Dopps/Numps. O BO migrado NAO faz isso de proposito - ele
757:     * consulta em cursor proprio (this_cCursorEtiquetas), e por isso o alias da
758:     * grade nunca muda de forma - mas o guard fica: apontar ControlSource para
759:     * campo inexistente estouraria dentro do TRY do InicializarForm e a tela nao
760:     * abriria (CLAUDE.md #41), e esse eh o tipo de defeito que so aparece quando
761:     * alguem reintroduz o reuso do alias.
762:     *
763:     * O campo eh testado com TYPE(), nunca com PEMSTATUS: PEMSTATUS exige
764:     * OBJETO no 1o argumento e com alias de cursor dispara erro 11.
765:     *==========================================================================
766:     PROCEDURE VincularGrade()
767:         LOCAL loc_cCursor, loc_lSucesso
768: 
769:         loc_lSucesso = .F.
770:         loc_cCursor  = ""
771: 
772:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
773:             loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)

*-- Linhas 795 a 828:
795:             OTHERWISE
796:                 THIS.grd_4c_Dados.RecordSource = loc_cCursor
797: 
798:                 THIS.grd_4c_Dados.Column1.ControlSource = loc_cCursor + ".Dopps"
799:                 THIS.grd_4c_Dados.Column2.ControlSource = loc_cCursor + ".Numps"
800: 
801:                 *-- Larguras EXATAS do SCX, DEPOIS do RecordSource/ControlSource
802:                 THIS.grd_4c_Dados.Column1.Width = 142
803:                 THIS.grd_4c_Dados.Column2.Width = 65
804: 
805:                 *-- Captions do dump, DEPOIS do RecordSource (senao voltam a
806:                 *-- "Header1")
807:                 THIS.grd_4c_Dados.Column1.Header1.Caption = ;
808:                     "Opera" + CHR(231) + CHR(227) + "o"
809:                 THIS.grd_4c_Dados.Column2.Header1.Caption = ;
810:                     "N" + CHR(250) + "mero"
811: 
812:                 *-- As celulas que carregam os dois Valid do legado. Vem DEPOIS
813:                 *-- do RecordSource/ControlSource de proposito: mexer na fonte da
814:                 *-- grade pode recriar os objetos Column e levar junto o que foi
815:                 *-- posto neles por AddObject (CLAUDE.md #18/#35c). Por isso o
816:                 *-- metodo eh idempotente e eh chamado em TODO revinculo.
817:                 THIS.InstalarCelulasGrade()
818: 
819:                 loc_lSucesso = .T.
820:         ENDCASE
821: 
822:         RETURN loc_lSucesso
823:     ENDPROC
824: 
825:     *==========================================================================
826:     * AJUSTARGRADEPORMODO
827:     *
828:     * Legado, no Init:

*-- Linhas 874 a 892:
874:     *
875:     * Recria o cursor quando o alias nao existe mais. Hoje nenhum caminho desta
876:     * tela fecha o alias da grade - o BO consulta em cursor proprio, ao contrario
877:     * do legado, que reusava o 'TmpEnc' como destino do Select remoto no modo
878:     * NotEncer (ver VincularGrade) - mas o funil tem de ser auto-suficiente:
879:     * chamado com o alias ausente, repintar sem recriar deixaria a grade ligada a
880:     * um RecordSource morto.
881:     *
882:     * Chamado por InicializarForm DEPOIS do TornarControlesVisiveis: Refresh em
883:     * controle ainda invisivel nao pinta.
884:     *==========================================================================
885:     PROCEDURE CarregarDados()
886:         LOCAL loc_lSucesso, loc_cCursor
887: 
888:         loc_lSucesso = .F.
889:         loc_cCursor  = ""
890: 
891:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
892:             loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)

*-- Linhas 900 a 918:
900:             IF USED(loc_cCursor)
901:                 THIS.VincularGrade()
902: 
903:                 SELECT (loc_cCursor)
904:                 GO TOP
905: 
906:                 THIS.AjustarGradePorModo()
907:                 THIS.RepintarGrade()
908: 
909:                 loc_lSucesso = .T.
910:             ENDIF
911:         ENDIF
912: 
913:         RETURN loc_lSucesso
914:     ENDPROC
915: 
916:     *==========================================================================
917:     * REPINTARGRADE
918:     *

*-- Linhas 948 a 966:
948:     *
949:     *     ThisForm.poDataMgr.CursorQuery('SigCdOpd', 'crSigCdOpd', .f., .f.,
950:     *         'Dopps, NDopps, Etiqs')
951:     *     Select crSigCdOpd
952:     *     Index On Dopps  Tag Dopps
953:     *     Index On NDopps Tag NDopps
954:     *
955:     * SO O PRIMEIRO EH CARREGADO AQUI, e isso eh uma decisao de arquitetura, nao
956:     * um esquecimento: o crSigCdOpd do legado eh o CATALOGO INTEIRO de operacoes
957:     * trazido para memoria so para servir de alvo aos dois SEEK (por Dopps e por
958:     * NDopps) do Valid da coluna Operacao. Na nova arquitetura cada SEEK vira uma
959:     * consulta por valor no BO (CarregarOperacao), que resolve a mesma pergunta
960:     * sem arrastar a tabela toda para o cliente - os dois "Index On" do legado
961:     * existem exatamente para esses SEEK e deixam de ter funcao. O universo do
962:     * browse (TmpOpp) continua sendo montado, sob demanda, pelo
963:     * CarregarListaBuscaOperacao.
964:     *
965:     * SigCdPam eh diferente: eh UMA linha de parametros do sistema, lida de uma
966:     * vez e consultada em memoria pelo processamento (GruReservs/ConReservs

*-- Linhas 1156 a 1184:
1156:     * Legado, linha a linha:
1157:     *   If Not Empty(This.Value)
1158:     *       _Oper = Left(Alltrim(This.Value), 2)
1159:     *       Select crSigCdOpd
1160:     *       If IsDigit(..) And IsDigit(..) And Len(Alltrim(This.Value)) = 12
1161:     *           Set Order to NDopps / _Chave = _Oper / _Numes = Val(Right(..,10))
1162:     *       Else
1163:     *           Set Order to Dopps  / _Chave = This.Value / _Numes = 0
1164:     *       EndIf
1165:     *
1166:     *       If Not Seek(_Chave) Or !InList(crSigCdOpd.Etiqs,1,4)
1167:     *           If (_Numes = 0)
1168:     *               Select * From crSigCdOpd Where Etiqs In (1,4) Into Cursor TmpOpp
1169:     *               Select TmpOpp / Index On Dopps Tag Dopps
1170:     *               loBrowse = CreateObject('fwBuscaSel','TmpOpp','Dopps',
1171:     *                                       This.Value,'Cadastro de Operacoes')
1172:     *               loBrowse.AddColuna('Dopps','','Operacao',.t.,'Dopps')
1173:     *               loBrowse.Show
1174:     *               This.Value = TmpOpp.Dopps / _Chave = TmpOpp.Dopps
1175:     *           Else
1176:     *               =Messagebox('Operacao Invalida!!!', 32, '') / Return 0
1177:     *           EndIf
1178:     *       EndIf
1179:     *
1180:     *       If (_Numes <> 0)
1181:     *           Replace Dopps With crSigCdOpd.Dopps, Numps With _Numes In TmpEnc
1182:     *           (procura duplicata pelo TAG TmpEnc ignorando o proprio RECNO)
1183:     *           If duplicada -> 'Operacao Ja Digitada!!!' / limpa a linha / Return 0
1184:     *           Go lnRecno / ThisForm.GradeEncerra.Refresh

*-- Linhas 1252 a 1270:
1252:             RETURN .T.
1253:         ENDIF
1254: 
1255:         *-- "Select crSigCdOpd" + "Set Order to .." + "Seek(_Chave)"
1256:         loc_lAchou = THIS.this_oBusinessObject.CarregarOperacao(loc_cValor)
1257: 
1258:         *-- _Numes do legado, lido logo apos a interpretacao (ver cabecalho)
1259:         loc_nNumes = THIS.this_oBusinessObject.this_nNumeroDigitado
1260: 
1261:         *-- "!InList(crSigCdOpd.Etiqs,1,4)" - segundo termo do mesmo IF. So faz
1262:         *-- sentido perguntar DEPOIS de achar: com o SEEK falhando, Etiqs nao foi
1263:         *-- carregado e a pergunta apenas sobrescreveria a mensagem do primeiro
1264:         *-- termo. O IF fica ANINHADO em vez de "!loc_lAchou OR !Valida()" porque
1265:         *-- VFP9 nao garante short-circuit em OR - escrito num OR so, a chamada
1266:         *-- poderia rodar mesmo com loc_lAchou ja .F.
1267:         loc_lValida = .F.
1268:         IF loc_lAchou
1269:             loc_lValida = THIS.this_oBusinessObject.OperacaoValidaParaEtiqueta()
1270:         ENDIF

*-- Linhas 1327 a 1345:
1327:             RETURN .T.
1328:         ENDIF
1329: 
1330:         SELECT (loc_cCursor)
1331:         loc_nRecno = RECNO()
1332: 
1333:         *-- "Replace Dopps With crSigCdOpd.Dopps, Numps With _Numes In TmpEnc"
1334:         THIS.this_oBusinessObject.GravarOperacaoNaGrade(loc_cDopps, loc_nNumes, loc_nRecno)
1335: 
1336:         *-- "Operacao Ja Digitada!!!" (duplicata ignorando o proprio RECNO)
1337:         IF THIS.this_oBusinessObject.OperacaoJaDigitada(loc_cDopps, loc_nNumes, loc_nRecno)
1338:             MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
1339:                      "Aten" + CHR(231) + CHR(227) + "o")
1340: 
1341:             *-- "Replace Dopps With ' ', Numps With 0 In TmpEnc" - aqui limpar a
1342:             *-- celula EH o legado (duplicata), diferente do caso de lookup sem
1343:             *-- escolha logo acima, em que apagar seria defeito.
1344:             THIS.this_oBusinessObject.LimparOperacaoDaGrade(loc_nRecno)
1345:             par_oTxt.Value = ""

*-- Linhas 1371 a 1389:
1371:     *   If Not Empty(This.Value)
1372:     *       pEdn = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10)
1373:     *       CursorQuery('SigCdNec','crSigCdNec','EmpDNps',pEdn,'Dopps')
1374:     *       Select crSigCdNec
1375:     *       If Eof('crSigCdNec') -> 'Operacao Nao Cadastrada!!!' / Return 0
1376:     *       (procura duplicata pelo TAG TmpEnc ignorando o proprio RECNO)
1377:     *       If duplicada -> 'Operacao Ja Digitada!!!' / limpa a linha / Return 0
1378:     *       If (Lastkey() = 13)
1379:     *           Skip / If Eof() Append Blank / Keyboard '{DnArrow}' / Return 1
1380:     *       EndIf
1381:     *   EndIf
1382:     *
1383:     * A ORDEM das duas validacoes eh regra: existencia em SigCdNec PRIMEIRO,
1384:     * duplicata depois. So a duplicata limpa a linha - a primeira deixa o que foi
1385:     * digitado na tela para o usuario corrigir.
1386:     *
1387:     * POR QUE A GRAVACAO VEM ANTES DAS VALIDACOES: o legado le TmpEnc.Numps, ou
1388:     * seja a coluna JA gravada no cursor. Dentro do Valid, porem, o valor digitado
1389:     * esta no CONTROLE e o cursor so recebe DEPOIS (CLAUDE.md #46) - ler o cursor

*-- Linhas 1431 a 1449:
1431:             RETURN .T.
1432:         ENDIF
1433: 
1434:         SELECT (loc_cCursor)
1435:         loc_nRecno = RECNO()
1436:         loc_cDopps = RTRIM(TratarNulo(Dopps, ""))
1437: 
1438:         *-- Sem a operacao na linha nao ha o que validar: o usuario tem de
1439:         *-- preencher a coluna ao lado primeiro, que eh quem resolve o codigo.
1440:         IF EMPTY(loc_cDopps)
1441:             RETURN .T.
1442:         ENDIF
1443: 
1444:         *-- Grava o numero digitado na linha ANTES de validar (ver cabecalho)
1445:         THIS.this_oBusinessObject.GravarOperacaoNaGrade(loc_cDopps, loc_nNumero, loc_nRecno)
1446: 
1447:         *-- "pEdn = _Empr + TmpEnc.Dopps + Str(TmpEnc.Numps, 10)" +
1448:         *-- CursorQuery('SigCdNec', ...) + "If Eof()"
1449:         IF !THIS.this_oBusinessObject.CarregarNecessidade(loc_cDopps, loc_nNumero)

*-- Linhas 1538 a 1567:
1538:     * ABRIRLOOKUPOPERACAOEXEC - corpo do browse de selecao de operacao.
1539:     *
1540:     * Legado:
1541:     *   Select * From crSigCdOpd Where Etiqs In (1,4) Into Cursor TmpOpp
1542:     *   Select TmpOpp
1543:     *   Index On Dopps Tag Dopps
1544:     *   loBrowse = CreateObject('fwBuscaSel', 'TmpOpp', 'Dopps', This.Value,
1545:     *                           'Cadastro de Operacoes')
1546:     *   loBrowse.AddColuna('Dopps', '', 'Operacao', .t., 'Dopps')
1547:     *   loBrowse.Show
1548:     *   This.Value = TmpOpp.Dopps
1549:     *
1550:     * UMA COLUNA SO, igual ao legado: SigCdOpd nao tem coluna de descricao - o
1551:     * proprio dopps char(20) eh codigo e rotulo ao mesmo tempo. Acrescentar uma
1552:     * segunda coluna faria o picker ligar ControlSource para campo inexistente e
1553:     * estourar "Variable is not found" ao montar a grade. Por isso as
1554:     * propriedades sao setadas A MAO em vez de usar DefinirCursor(), que sempre
1555:     * registra DUAS colunas.
1556:     *
1557:     * CURSOR PRE-POPULADO (Pattern A), nao o Init com parametros: o fwBuscaSel do
1558:     * legado navega um cursor JA carregado, e eh o BO
1559:     * (CarregarListaBuscaOperacao) que reproduz isso - mantendo o filtro
1560:     * "Etiqs In (1,4)" do legado, filtrando pelo prefixo digitado e caindo na
1561:     * lista completa quando o prefixo nao casa nada, para o usuario nunca ver o
1562:     * picker vazio.
1563:     *
1564:     * SEM aviso de "nada encontrado" e SEM apagar o campo: universo de lookup
1565:     * vazio nao eh erro, e as duas coisas juntas impediriam o usuario de
1566:     * preencher (CLAUDE.md #50).
1567:     *

*-- Linhas 1623 a 1641:
1623:     *==========================================================================
1624:     * GARANTIRLINHAEMBRANCO
1625:     *
1626:     * "Select TmpEnc / Skip / If Eof() Append Blank / KeyBoard '{DnArrow}'" que
1627:     * as DUAS colunas executam ao concluir uma linha.
1628:     *
1629:     * E o que mantem a grade sempre com uma linha livre no fim, pronta para a
1630:     * proxima operacao - sem isso o usuario digita a primeira e nao tem onde
1631:     * digitar a segunda.
1632:     *
1633:     * O PONTEIRO VOLTA para a linha editada antes de sair: este metodo roda
1634:     * DENTRO do Valid, e o valor da celula so eh gravado no cursor DEPOIS que o
1635:     * Valid retorna (CLAUDE.md #46) - deixando o ponteiro na linha nova, essa
1636:     * gravacao cairia na linha ERRADA. Quem move a grade eh o {DnArrow}, que so
1637:     * eh processado depois do retorno, exatamente como no legado.
1638:     *
1639:     * A repintura vem no fim porque acrescentar registro ao cursor NAO repinta a
1640:     * grade sozinho (CLAUDE.md #21a).
1641:     *==========================================================================

*-- Linhas 1650 a 1668:
1650:         ENDIF
1651: 
1652:         IF !EMPTY(loc_cCursor) AND USED(loc_cCursor)
1653:             SELECT (loc_cCursor)
1654: 
1655:             loc_nRecno = IIF(VARTYPE(par_nRecno) = "N", par_nRecno, RECNO())
1656: 
1657:             IF BETWEEN(loc_nRecno, 1, RECCOUNT(loc_cCursor))
1658:                 GO (loc_nRecno) IN (loc_cCursor)
1659:             ENDIF
1660: 
1661:             *-- "Skip / If Eof() Append Blank"
1662:             SKIP IN (loc_cCursor)
1663: 
1664:             IF EOF(loc_cCursor)
1665:                 APPEND BLANK IN (loc_cCursor)
1666:             ENDIF
1667: 
1668:             *-- Volta para a linha editada (ver cabecalho)

*-- Linhas 2099 a 2117:
2099:     *     <monta Cabecalho>                         -> BO.MontarCabecalho()
2100:     *     ThisForm.Aguarde.Visible = .f.            -> MostrarAguarde(.F.)
2101:     *     ThisForm.Refresh                          -> THIS.Refresh()
2102:     *     Select TmpBaixa / Go Top / If Eof()       -> BO.TemDadosParaRelatorio()
2103:     *     Do Case lnOrdem ... Index On ... Tag Unica-> BO.AplicarOrdenacao()
2104:     *     Go Top / Report Form ...                  -> THIS.ExecutarReportForm()
2105:     *
2106:     * A ORDEM importa em dois pontos: a ordenacao eh lida ANTES do
2107:     * processamento (o legado guarda lnOrdem na primeira linha, de modo que
2108:     * mexer no combo durante o processamento nao muda o resultado) e o indice eh
2109:     * aplicado DEPOIS de montar o cursor (indexar cursor vazio nao ordena nada).
2110:     *
2111:     * GUARDA DE REENTRANCIA (this_lProcessando): o processamento eh longo, o
2112:     * painel "Aguarde" fica visivel e o DOEVENTS que o faz pintar tambem libera
2113:     * a fila de eventos - sem a flag, um segundo clique entraria no metodo e as
2114:     * duas execucoes escreveriam no MESMO cursor de saida, dobrando as linhas do
2115:     * relatorio. A flag eh ligada e desligada SO aqui, e o desligamento fica
2116:     * DEPOIS do ENDTRY para valer tambem quando o CATCH dispara - senao um erro
2117:     * deixaria a tela permanentemente surda aos dois botoes.

*-- Linhas 2215 a 2303:
2215:         THIS.HabilitarBotoesAcao(.T.)
2216: 
2217:         *-- A grade volta repintada: o processamento APAGA as linhas em branco
2218:         *-- (ver ValidarGradeParaSaida) e, com DELETED ON, elas somem da tela -
2219:         *-- mas apagar registro NAO repinta a grade sozinho (CLAUDE.md #21).
2220:         THIS.CarregarDados()
2221: 
2222:         THIS.this_lProcessando = .F.
2223: 
2224:         RETURN loc_lSucesso
2225:     ENDPROC
2226: 
2227:     *==========================================================================
2228:     * VALIDARGRADEPARASAIDA
2229:     *
2230:     * Porte literal do gate de entrada de "imprime", no ramo das operacoes
2231:     * digitadas:
2232:     *
2233:     *     Select TmpEnc
2234:     *     Delete All For Empty(Dopps) Or Empty(Numps)
2235:     *     Go Top
2236:     *     If Eof()
2237:     *         =Messagebox('Ao Menos Uma Operacao Deve Ser Informada!!!', 32, '')
2238:     *         Append Blank
2239:     *         ThisForm.Aguarde.Visible = .f.
2240:     *         ThisForm.GradeEncerra.Column1.Text1.SetFocus
2241:     *         Return
2242:     *     EndIf
2243:     *
2244:     * Os TRES passos do caminho de recusa sao obrigatorios e cada um tem motivo
2245:     * proprio: o APPEND BLANK devolve a linha em branco que o DELETE ALL acabou
2246:     * de levar (sem ela a grade fica sem nenhuma linha digitavel e o usuario nao
2247:     * consegue nem corrigir o que faltou), o Aguarde eh escondido porque ele foi
2248:     * ligado no inicio do funil, e o foco volta para a primeira celula.
2249:     *
2250:     * O "Empty(Numps)" eh sobre NUMERICO: EMPTY(0) eh .T. no VFP, logo a linha
2251:     * com operacao preenchida e numero zero tambem eh descartada - eh a mesma
2252:     * dupla de condicoes que a validacao das celulas exige para aceitar a linha.
2253:     *
2254:     * ESTE METODO DEPENDE DE "SET DELETED ON", que o InicializarForm liga na
2255:     * datasession privada da tela. Medido no VFP9 em cursor com uma unica linha
2256:     * em branco: depois do DELETE ALL abaixo, com DELETED OFF o registro apagado
2257:     * CONTINUA visivel e o EOF() devolve .F.; so com DELETED ON devolve .T. Ou
2258:     * seja, sem aquele SET este gate aprova a grade TODA em branco - o que
2259:     * desliga, em silencio, a unica validacao de entrada da tela.
2260:     *
2261:     * PUBLIC pelo mesmo motivo dos handlers: eh chamado de fora em teste.
2262:     *==========================================================================
2263:     PROCEDURE ValidarGradeParaSaida()
2264:         LOCAL loc_cCursor, loc_lValido
2265: 
2266:         loc_lValido = .F.
2267:         loc_cCursor = ""
2268: 
2269:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
2270:             loc_cCursor = ALLTRIM(THIS.this_oBusinessObject.this_cCursorGrade)
2271:         ENDIF
2272: 
2273:         IF EMPTY(loc_cCursor) OR !USED(loc_cCursor)
2274:             RETURN .F.
2275:         ENDIF
2276: 
2277:         SELECT (loc_cCursor)
2278: 
2279:         *-- "Delete All For Empty(Dopps) Or Empty(Numps)"
2280:         DELETE ALL FOR EMPTY(Dopps) OR EMPTY(Numps)
2281: 
2282:         GO TOP
2283: 
2284:         IF EOF(loc_cCursor)
2285:             MsgAviso("Ao Menos Uma Opera" + CHR(231) + CHR(227) + "o Deve Ser " + ;
2286:                 "Informada!!!", "Aten" + CHR(231) + CHR(227) + "o")
2287: 
2288:             *-- "Append Blank": devolve a linha digitavel que o DELETE levou
2289:             APPEND BLANK
2290:             GO TOP
2291: 
2292:             THIS.MostrarAguarde(.F.)
2293:             THIS.RepintarGrade()
2294:             THIS.FocarPrimeiraCelula()
2295:         ELSE
2296:             loc_lValido = .T.
2297:         ENDIF
2298: 
2299:         RETURN loc_lValido
2300:     ENDPROC
2301: 
2302:     *==========================================================================
2303:     * FOCARPRIMEIRACELULA

*-- Linhas 2444 a 2462:
2444:                 RETURN .F.
2445:             ENDIF
2446: 
2447:             SELECT (par_cCursorDados)
2448:         ENDIF
2449: 
2450:         loc_cPointOrig    = SET("POINT")
2451:         loc_cSepOrig      = SET("SEPARATOR")
2452:         loc_nBehaviorOrig = SET("REPORTBEHAVIOR")
2453: 
2454:         SET POINT TO "."
2455:         SET SEPARATOR TO ","
2456:         SET REPORTBEHAVIOR 80
2457: 
2458:         DO CASE
2459:             CASE par_cModo == "PREVIEW"
2460:                 REPORT FORM (loc_cFRX) PREVIEW NOCONSOLE
2461:             CASE par_cModo == "PRINTER_PROMPT"
2462:                 REPORT FORM (loc_cFRX) TO PRINTER PROMPT NOCONSOLE

*-- Linhas 2486 a 2514:
2486:     * CRIARCURSORESLOCAIS
2487:     *
2488:     * Porte do "PROCEDURE Load" legado:
2489:     *     Create Cursor TmpEnc (Dopps c(20), Numps n(10))
2490:     *     Index on Dopps + Str(Numps, 10) Tag TmpEnc
2491:     *     Set Order To
2492:     *     Append Blank
2493:     *     Create Cursor TmpBaixa (CodBarra n(8), CPros c(14), Dopes c(20),
2494:     *         Numes n(6), Qtde n(12,3), Nops n(10), Grupods c(10),
2495:     *         Contads c(10), Oper c(20), Num n(10), DescrDs c(50))
2496:     *
2497:     * A ORDEM e os tipos das colunas sao transcritos LITERALMENTE: o cursor de
2498:     * saida eh consumido pelo FRX por campos NAO QUALIFICADOS, e quem o
2499:     * repopula usa APPEND FROM, que casa por NOME - divergir aqui quebra os
2500:     * dois.
2501:     *
2502:     * "Set Order To" (sem tag) depois do INDEX ON eh do legado e eh
2503:     * INTENCIONAL: a grade trabalha em ordem FISICA, para que a linha criada
2504:     * pelo Append Blank fique no FIM. Sem isso o cursor abriria ordenado pelo
2505:     * tag e a linha em branco saltaria para o inicio.
2506:     *
2507:     * PUBLIC: eh chamado pelo funil de recarga (CarregarDados) quando o alias da
2508:     * grade nao esta aberto, e tambem de fora em teste. Ver VincularGrade para o
2509:     * porque de esse caminho existir mesmo o BO migrado nunca derrubando o alias.
2510:     *==========================================================================
2511:     PROCEDURE CriarCursoresLocais()
2512:         LOCAL loc_cGrade, loc_cDados, loc_cTag, loc_cIndice
2513: 
2514:         loc_cGrade  = THIS.this_oBusinessObject.this_cCursorGrade

*-- Linhas 2526 a 2568:
2526:             USE IN (loc_cGrade)
2527:         ENDIF
2528: 
2529:         CREATE CURSOR (loc_cGrade) (Dopps C(20), Numps N(10))
2530:         INDEX ON &loc_cIndice. TAG (loc_cTag)
2531:         SET ORDER TO
2532:         APPEND BLANK
2533: 
2534:         *-- Cursor de saida do relatorio (TmpBaixa)
2535:         IF USED(loc_cDados)
2536:             USE IN (loc_cDados)
2537:         ENDIF
2538: 
2539:         CREATE CURSOR (loc_cDados) ( ;
2540:             CodBarra N(8), ;
2541:             CPros    C(14), ;
2542:             Dopes    C(20), ;
2543:             Numes    N(6), ;
2544:             Qtde     N(12, 3), ;
2545:             Nops     N(10), ;
2546:             Grupods  C(10), ;
2547:             Contads  C(10), ;
2548:             Oper     C(20), ;
2549:             Num      N(10), ;
2550:             DescrDs  C(50))
2551: 
2552:         *-- Deixa a area corrente na grade, que eh onde o usuario digita
2553:         SELECT (loc_cGrade)
2554:         GO TOP
2555:     ENDPROC
2556: 
2557:     *==========================================================================
2558:     * MOSTRARAGUARDE
2559:     *
2560:     * Legado: "ThisForm.Aguarde.Visible = .t." no inicio de "imprime" e
2561:     * ".f." antes do Report Form (e tambem nos caminhos de abandono).
2562:     *
2563:     * par_lMostrar eh LOGICO com default .F. - que eh justamente o valor com
2564:     * que um parametro ausente chega, entao MostrarAguarde() sem argumento
2565:     * ESCONDE o painel, que eh o default pretendido.
2566:     *
2567:     * O DOEVENTS eh o que faz o painel efetivamente pintar antes do
2568:     * processamento longo comecar; sem ele o VFP so redesenha ao devolver o

