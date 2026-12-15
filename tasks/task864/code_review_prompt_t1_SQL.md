# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (2)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'NUMPS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CIDCHAVES
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DEPO' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CIDCHAVES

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
lcQryEest = [Select * From SigMvCab Where cIdChaves = ?pIds]
		Select crSigCdOpd
	Select crSigCdOpd
	If Not Seek(_Chave) 
		Select TmpEnc
		=Seek(crSigCdOpd.Dopps + Str(_Numes, 10))
		Select crSigCdNec
		Select TmpEnc
	Select crSigCdNec
	Select TmpEnc
	=Seek(crSigCdOpd.Dopps + Str(_Numes, 10))
		Select TmpEnc
Select TmpEnc
Delete All For Empty(Dopps) Or Empty(Numps)

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigIdRpr.prg) - TRECHOS RELEVANTES PARA PASS SQL (2376 linhas total):

*-- Linhas 121 a 139:
121: *     NENHUMA outra saida: desabilitado, nem o Encerrar responde.
122: *   - InstalarCelulasGrade: o .Value das celulas passou a ser atribuido SO na
123: *     CRIACAO. Este metodo roda em TODO CarregarDados (o revinculo reseta
124: *     CurrentControl/Sparse), e nessa passada o ControlSource da coluna ja esta
125: *     ligado - entao ".Value = 0" / "= '' " na celula, que eh o CurrentControl,
126: *     GRAVA no cursor e apaga a coluna da LINHA CORRENTE, sem erro e sem log.
127: *     Consequencia medida no VFP9 em 2026-12-14: com UMA operacao digitada,
128: *     ContarOperacoesValidas caia de 1 para 0 exatamente no CarregarDados que o
129: *     Processar faz logo depois de RemoverLinhasIncompletas, e o Processar
130: *     respondia "Ao Menos Uma Operacao Deve Ser Informada!!!" com a grade
131: *     preenchida - o dialogo de conferencia NUNCA era alcancado e a tela nao
132: *     processava nada. Todas as demais propriedades sao idempotentes e seguem
133: *     reaplicadas em toda passada.
134: *   - BtnSairClick: guarda de processamento. O legado se protegia com o
135: *     "ThisForm.Enabled = .f.", que no VFP9 bloqueia o Click do botao mas NAO a
136: *     chamada do handler por codigo; liberar este form no meio da conferencia
137: *     deixaria o dialogo filho com this_oParent apontando para objeto morto -
138: *     e eh justamente nele que o filho faz "this_oParent.Enabled = .T." ao sair.
139: *------------------------------------------------------------------------------

*-- Linhas 204 a 222:
204: *   cursores de MOVIMENTO nao sao pre-abertos: quem grava documento eh o
205: *   dialogo de conferencia, que faz o proprio acesso (ver cabecalho do BO).
206: *
207: *   TmpBaixa (Create Cursor do Load legado) - cursor de trabalho da CONFERENCIA
208: *   (codigo de barras lido x quantidade), consumido pelo dialogo filho. Fica
209: *   com ele (SIGPRCPRBO.this_cCursorBaixa), nao aqui.
210: *==============================================================================
211: * FASE 3/8: estrutura base - DEFINE CLASS + propriedades + Init /
212: *           InicializarForm / ConfigurarCabecalho / TornarControlesVisiveis /
213: *           Destroy.
214: * FASE 4/8: grade de operacoes + botoes de acao - ConfigurarGradeOperacoes /
215: *           VincularGradeOperacoes / CarregarDados / ConfigurarBotoesAcao /
216: *           BtnProcessarClick / BtnSairClick / FocarPrimeiraCelulaGrade.
217: * FASE 5/8: campo "Data :" do rodape - ConfigurarCampoData /
218: *           CarregarDataConferencia / SincronizarDataConferencia /
219: *           TxtDataLostFocus. O lookup das celulas da grade entra na Fase 6.
220: * FASE 6/8: lookup das celulas da grade - InstalarCelulasGrade /
221: *           ValidarCelulaGrade / ValidarCelulaOperacao / ValidarCelulaNumero /
222: *           AbrirLookupOperacao(+Exec) / GarantirLinhaEmBranco / RepintarGrade

*-- Linhas 313 a 331:
313:     * InicializarForm - equivalente ao Init + Load do SCX legado
314:     *
315:     * Legado:
316:     *   Load  -> Create Cursor TmpEnc (Dopps c(20), Numps n(10))
317:     *            Index On Dopps + Str(Numps, 10) Tag TmpEnc / Append Blank
318:     *   Init  -> cntSombra.lblSombra.Caption = ThisForm.Caption
319:     *            cntSombra.lblTitulo.Caption = ThisForm.Caption
320:     *            CursorQuery('SigCdPam', 'crSigCdPam')
321:     *            CursorQuery('SigCdPac', 'crSigCdPac')
322:     *            CursorQuery('SigCdOpd', 'crSigCdOpd') + Index On Dopps/NDopps
323:     *            .Get_Data.Value = Datetime()   (a data base fica no BO; o
324:     *            TextBox que a exibe entra na Fase 5)
325:     *
326:     * Retorna .T./.F. - FormBase.Init() cancela a criacao do form com .F.
327:     *--------------------------------------------------------------------------
328:     PROTECTED PROCEDURE InicializarForm()
329:         LOCAL loc_lSucesso, loc_oErro, loc_lModoValidacaoOuTeste
330: 
331:         loc_lSucesso = .F.

*-- Linhas 339 a 366:
339: 
340:         TRY
341:             *-- DataSession = 2 nasce com os SETs no DEFAULT do VFP, NAO com os
342:             *-- do config.prg (sessao 1 tem DELETED = ON / EXACT = ON; a sessao
343:             *-- privada vem com os dois OFF). O FormBase.Init() ja repoe
344:             *-- DATE/CENTURY, mas so esses dois.
345:             *-- Sem DELETED ON, o DELETE ALL que o BO usa para limpar a grade
346:             *-- (LimparCursorOperacoes) marca as linhas e elas CONTINUAM
347:             *-- aparecendo na grade - o usuario limpa e nada some. EXACT ON
348:             *-- repoe a semantica de "=" em string da sessao 1 (o BO ja compara
349:             *-- com "==", logo nao depende do SET, mas as Fases 4-8 escrevem
350:             *-- sobre esta sessao).
351:             SET DELETED ON
352:             SET EXACT ON
353: 
354:             *-- Fundo do form (legado: Picture = ..\framework\imagens\new_background.jpg).
355:             *-- O TYPE() guarda contra a global ausente em probe/harness - nao
356:             *-- eh guard de FILE(), que mascararia arquivo inexistente.
357:             IF TYPE("gc_4c_CaminhoIcones") = "C"
358:                 THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
359:             ENDIF
360: 
361:             *-- Business Object
362:             THIS.this_oBusinessObject = CREATEOBJECT("SigIdRprBO")
363: 
364:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
365:                 MsgErro("Falha ao criar SigIdRprBO.", ;
366:                         "Erro ao inicializar FormSigIdRpr")

*-- Linhas 379 a 406:
379:                 THIS.cnt_4c_Sombra.lbl_4c_LblSombra.Caption = THIS.Caption
380:                 THIS.cnt_4c_Sombra.lbl_4c_LblTitulo.Caption = THIS.Caption
381: 
382:                 *-- Cursor da grade (Create Cursor TmpEnc + Append Blank do
383:                 *-- Load legado). Local, sem SQL - roda tambem em modo teste,
384:                 *-- senao a grade nasceria sem RecordSource.
385:                 IF !THIS.this_oBusinessObject.CriarCursorOperacoes()
386:                     MsgErro("Falha ao criar o cursor da grade de opera" + ;
387:                             CHR(231) + CHR(245) + "es.", ;
388:                             "Erro ao inicializar FormSigIdRpr")
389:                 ELSE
390:                     *-- Grade de operacoes (GradeEncerra do legado). Criada
391:                     *-- DEPOIS do cursor: ControlSource de cursor inexistente
392:                     *-- estoura dentro deste TRY e a tela nao abriria.
393:                     THIS.ConfigurarGradeOperacoes()
394: 
395:                     *-- Botoes Processar / Encerrar. Criados DEPOIS da faixa do
396:                     *-- cabecalho (Top = 3 cai DENTRO dela), senao o cabecalho
397:                     *-- os cobre.
398:                     THIS.ConfigurarBotoesAcao()
399: 
400:                     *-- Campo "Data :" do rodape (Label2 + Get_Data do legado).
401:                     *-- Fica em Top = 295, FORA da area da faixa do cabecalho
402:                     *-- (0..80), entao a ordem em relacao a ela eh indiferente.
403:                     THIS.ConfigurarCampoData()
404: 
405:                     *-- ".Get_Data.Value = Datetime()" do Init legado, com a data
406:                     *-- vindo do BO (fonte unica). Nao faz SQL: roda tambem em

*-- Linhas 568 a 628:
568:     *
569:     * Herdado da CLASSE fwgrade (framework.vcx), que o SCX nao sobrescreve e
570:     * por isso NAO aparece no dump: AllowHeaderSizing = .F.,
571:     * AllowRowSizing = .F., DeleteMark = .F., ScrollBars = 2,
572:     * GridLineColor = 238,238,238, HighlightBackColor = 90,90,90.
573:     * HighlightForeColor NAO eh declarado em lugar nenhum - medido no VFP9
574:     * (2026-12-14): o default do Grid eh 16777215 = RGB(255,255,255), isto eh,
575:     * texto BRANCO sobre o cinza do realce, que eh legivel. Por isso a
576:     * propriedade nao eh tocada aqui (declarar branco seria redundante e
577:     * declarar outra cor inventaria o que o legado nao tem).
578:     *
579:     * RecordMark = .F. eh desvio DELIBERADO do legado (fwgrade declara so
580:     * DeleteMark = .F., logo o RecordMark fica no default .T.): eh a convencao
581:     * do projeto para grade de form OPERACIONAL criada por AddObject, para a
582:     * barra de marcacao nao aparecer na lateral esquerda. A linha corrente
583:     * continua identificada pelo realce (HighlightBackColor acima).
584:     *
585:     * A grade eh EDITAVEL (o usuario digita as operacoes nela): ReadOnly = .F.
586:     * explicito, igual ao default da classe legado.
587:     *
588:     * A divisao com VincularGradeOperacoes nao eh enfeite: so entram aqui as
589:     * propriedades que NAO dependem do cursor. Tudo o que se perde quando
590:     * RecordSource/ControlSource sao reatribuidos (Column.Width e
591:     * Header1.Caption) mora no Vincular, e so la - assim a reaplicacao nunca
592:     * diverge do bloco inicial.
593:     *
594:     * ColumnCount eh definido UMA unica vez, aqui: reatribuir ColumnCount
595:     * recria os objetos Column e destroi o que for posto nas colunas por
596:     * AddObject (o lookup de celula da Fase 6 depende disso).
597:     *--------------------------------------------------------------------------
598:     PROTECTED PROCEDURE ConfigurarGradeOperacoes()
599:         THIS.AddObject("grd_4c_Dados", "Grid")
600:         WITH THIS.grd_4c_Dados
601:             .Top                = 132
602:             .Left               = 137
603:             .Width              = 240
604:             .Height             = 156
605:             .ColumnCount        = 2
606:             .FontName           = "Arial"
607:             .FontSize           = 8
608:             .RowHeight          = 17
609:             .Panel              = 1
610:             .TabIndex           = 2
611:             .AllowHeaderSizing  = .F.
612:             .AllowRowSizing     = .F.
613:             .DeleteMark         = .F.
614:             .RecordMark         = .F.
615:             .ScrollBars         = 2
616:             .GridLineColor      = RGB(238, 238, 238)
617:             .HighlightBackColor = RGB(90, 90, 90)
618:             .ReadOnly           = .F.
619:             .Visible            = .T.
620:         ENDWITH
621: 
622:         *-- Column.ReadOnly vem DEPOIS do Grid.ReadOnly acima, senao o do grid
623:         *-- sobrescreve o das colunas.
624:         WITH THIS.grd_4c_Dados.Column1
625:             .FontName          = "Arial"
626:             .FontSize          = 8
627:             .Movable           = .F.
628:             .Resizable         = .F.

*-- Linhas 663 a 697:
663:     *--------------------------------------------------------------------------
664:     * VincularGradeOperacoes - liga a grade ao cursor de operacoes (TmpEnc do
665:     * legado). Equivalente ao RecordSource = "TmpEnc" que o SCX declara, com os
666:     * ControlSource que o legado resolve sozinho (ele desenha a grade sobre o
667:     * cursor no Form Designer; aqui o bind eh explicito).
668:     *
669:     * Metodo SEPARADO de proposito, chamado por CarregarDados: todo caminho que
670:     * recria o cursor derruba o binding do Grid, e grade desvinculada vira um
671:     * retangulo branco sem coluna nenhuma - sem erro, sem log.
672:     *
673:     * ORDEM CANONICA obrigatoria: RecordSource -> ControlSource -> Width ->
674:     * Header1.Caption. Atribuir RecordSource/ControlSource RECALCULA a largura
675:     * das colunas para o default (~90) e reseta os captions para "Header1"; por
676:     * isso Width e Caption sao reaplicados DEPOIS - senao a grade abre com
677:     * colunas quadradas e cabecalho generico.
678:     *
679:     * ColumnCount NAO eh tocado aqui (ver ConfigurarGradeOperacoes).
680:     *
681:     * Devolve .F. - sem tocar em nada - quando o cursor ainda nao existe:
682:     * atribuir ControlSource de cursor inexistente estoura "Alias is not found"
683:     * dentro do TRY do InicializarForm, e a tela nao abriria.
684:     *--------------------------------------------------------------------------
685:     PROCEDURE VincularGradeOperacoes()
686:         LOCAL loc_cCursor
687: 
688:         IF !PEMSTATUS(THIS, "grd_4c_Dados", 5)
689:             RETURN .F.
690:         ENDIF
691: 
692:         IF VARTYPE(THIS.grd_4c_Dados) != "O"
693:             RETURN .F.
694:         ENDIF
695: 
696:         loc_cCursor = THIS.this_cCursorOperacoes
697: 

*-- Linhas 705 a 735:
705: 
706:         THIS.grd_4c_Dados.RecordSource = loc_cCursor
707: 
708:         THIS.grd_4c_Dados.Column1.ControlSource = loc_cCursor + ".Dopps"
709:         THIS.grd_4c_Dados.Column2.ControlSource = loc_cCursor + ".Numps"
710: 
711:         *-- Larguras EXATAS do SCX, DEPOIS do RecordSource/ControlSource
712:         THIS.grd_4c_Dados.Column1.Width = 142
713:         THIS.grd_4c_Dados.Column2.Width = 65
714: 
715:         *-- Captions DEPOIS do RecordSource (senao voltam a "Header1")
716:         THIS.grd_4c_Dados.Column1.Header1.Caption = "Opera" + CHR(231) + CHR(227) + "o"
717:         THIS.grd_4c_Dados.Column2.Header1.Caption = "N" + CHR(250) + "mero"
718: 
719:         *-- Celulas de lookup da Fase 6. Por ULTIMO, e dentro deste metodo:
720:         *-- atribuir RecordSource/ControlSource RESETA Column.CurrentControl e
721:         *-- Column.Sparse, entao todo caminho que re-vincula a grade precisa
722:         *-- reinstalar - instalar so no ConfigurarGradeOperacoes deixaria a
723:         *-- coluna voltando a desenhar o Text1 (sem lookup) na primeira
724:         *-- recarga, sem erro e sem log.
725:         THIS.InstalarCelulasGrade()
726: 
727:         RETURN .T.
728:     ENDPROC
729: 
730:     *--------------------------------------------------------------------------
731:     * CarregarDados - FUNIL unico de carga/repintura da grade de operacoes.
732:     *
733:     * A "carga" desta tela nao vem de SQL: as linhas sao DIGITADAS pelo usuario
734:     * sobre o cursor local que o Load legado cria (TmpEnc + Append Blank). O que
735:     * este metodo faz eh garantir que o cursor exista, que a grade esteja

*-- Linhas 762 a 780:
762:         IF !EMPTY(loc_cCursor) AND USED(loc_cCursor)
763:             THIS.VincularGradeOperacoes()
764: 
765:             SELECT (loc_cCursor)
766:             GO TOP
767: 
768:             *-- A repintura em si eh delegada a RepintarGrade: assim o funil de
769:             *-- recarga (este) e o de validacao de celula (que NAO pode mover o
770:             *-- ponteiro) usam exatamente o mesmo codigo de repintura, e os dois
771:             *-- nunca divergem.
772:             THIS.RepintarGrade()
773: 
774:             loc_lSucesso = .T.
775:         ENDIF
776: 
777:         RETURN loc_lSucesso
778:     ENDPROC
779: 
780:     *--------------------------------------------------------------------------

*-- Linhas 863 a 904:
863: 
864:             *-- "De nascimento" x "re-aplicavel": a celula so eh CRIADA uma vez,
865:             *-- e eh nessa passada - a unica em que ela ainda nao tem
866:             *-- ControlSource - que o .Value pode ser atribuido (ver o bloco
867:             *-- ".Value" abaixo).
868:             loc_lNova = !PEMSTATUS(loc_oCol, "txt_4c_Celula", 5)
869: 
870:             IF loc_lNova
871:                 loc_oCol.AddObject("txt_4c_Celula", "TextBoxOperacaoRpr_4c")
872:             ENDIF
873: 
874:             WITH loc_oCol.txt_4c_Celula
875:                 .this_cCampo = IIF(loc_lNumerica, "Numps", "Dopps")
876:                 .FontName    = "Arial"
877:                 .FontSize    = 8
878:                 .BorderStyle = 0
879:                 .Margin      = 0
880:                 .ForeColor   = RGB(0, 0, 0)
881:                 .BackColor   = RGB(255, 255, 255)
882: 
883:                 IF !loc_lNumerica
884:                     .MaxLength = 20
885:                 ENDIF
886: 
887:                 *-- .Value SO na criacao. Reatribuir na passada de REVINCULO
888:                 *-- (este metodo roda em todo CarregarDados, depois de o
889:                 *-- ControlSource ja estar ligado) GRAVA no cursor: a celula eh
890:                 *-- o CurrentControl da coluna, entao ".Value = 0" / "= '' "
891:                 *-- apaga a coluna da LINHA CORRENTE - sem erro e sem aviso.
892:                 *-- Medido no VFP9 em 2026-12-14: com uma operacao digitada,
893:                 *-- ContarOperacoesValidas caia de 1 para 0 na chamada de
894:                 *-- CarregarDados que o Processar faz logo apos
895:                 *-- RemoverLinhasIncompletas, e o Processar acusava "Ao Menos
896:                 *-- Uma Operacao Deve Ser Informada!!!" com a grade preenchida -
897:                 *-- ou seja, o dialogo de conferencia NUNCA era alcancado.
898:                 *-- Todas as outras propriedades (inclusive MaxLength,
899:                 *-- CurrentControl e Sparse) sao idempotentes e continuam sendo
900:                 *-- reaplicadas sempre: so o .Value corrompe dado.
901:                 *-- Na criacao a atribuicao eh OBRIGATORIA: eh ela que da o TIPO
902:                 *-- ao controle (celula de coluna numerica que nascesse
903:                 *-- caracter faria a primeira comparacao estourar type
904:                 *-- mismatch).

*-- Linhas 962 a 980:
962:     * Legado, linha a linha:
963:     *   If Not Empty(This.Value)
964:     *       _Oper = Left(Alltrim(This.Value), 2)
965:     *       Select crSigCdOpd
966:     *       If IsDigit(..) And IsDigit(..) And Len(Alltrim(This.Value)) = 12
967:     *           Set Order To NDopps / _Chave = _Oper / _Numes = Val(Right(..,10))
968:     *       Else
969:     *           Set Order To Dopps  / _Chave = This.Value / _Numes = 0
970:     *       EndIf
971:     *       If Not Seek(_Chave)
972:     *           loBrowse = CreateObject('fwBuscaSel', 'crSigCdOpd', 'Dopps', ...)
973:     *           loBrowse.AddColuna('Dopps', '', 'Movimentacao', .t., 'Dopps')
974:     *           loBrowse.Show()
975:     *           This.Value = crSigCdOpd.Dopps
976:     *           If crSigCdOpd.Etiqs <> 1
977:     *               =Messagebox('Operacao Invalida!!!', 32, '') / Return 0
978:     *           EndIf
979:     *       EndIf
980:     *       If (_Numes <> 0)

*-- Linhas 1085 a 1103:
1085:             RETURN .T.
1086:         ENDIF
1087: 
1088:         SELECT (loc_cCursor)
1089:         loc_nRecno = RECNO()
1090: 
1091:         *-- "Replace Dopps With crSigCdOpd.Dopps, Numps With _Numes In TmpEnc"
1092:         THIS.this_oBusinessObject.GravarOperacaoNaGrade(loc_cDopps, loc_nNumes, loc_nRecno)
1093: 
1094:         *-- "Operacao Ja Digitada!!!" (Seek no TAG TmpEnc ignorando o proprio RECNO)
1095:         IF THIS.this_oBusinessObject.OperacaoJaDigitada(loc_cDopps, loc_nNumes, loc_nRecno)
1096:             MsgAviso(THIS.this_oBusinessObject.this_cMensagemErro, ;
1097:                      "Aten" + CHR(231) + CHR(227) + "o")
1098: 
1099:             *-- "Replace Dopps With ' ', Numps With 0 In TmpEnc" - aqui limpar a
1100:             *-- celula EH o legado (duplicata), diferente do caso de lookup sem
1101:             *-- resultado logo acima, em que apagar seria defeito.
1102:             THIS.this_oBusinessObject.LimparOperacaoDaGrade(loc_nRecno)
1103:             par_oTxt.Value = ""

*-- Linhas 1185 a 1203:
1185:             RETURN .T.
1186:         ENDIF
1187: 
1188:         SELECT (loc_cCursor)
1189:         loc_nRecno = RECNO()
1190:         loc_cDopps = RTRIM(TratarNulo(Dopps, ""))
1191: 
1192:         *-- Sem a operacao na linha nao ha o que validar: o usuario tem de
1193:         *-- preencher a coluna ao lado primeiro, que eh quem resolve o codigo.
1194:         IF EMPTY(loc_cDopps)
1195:             RETURN .T.
1196:         ENDIF
1197: 
1198:         *-- Grava o numero digitado na linha ANTES de validar (ver cabecalho)
1199:         THIS.this_oBusinessObject.GravarOperacaoNaGrade(loc_cDopps, loc_nNumero, loc_nRecno)
1200: 
1201:         *-- "Dtos(ThisForm.Get_Data.Value)": a data informada tem de chegar ao
1202:         *-- BO antes da comparacao
1203:         THIS.SincronizarDataConferencia()

*-- Linhas 1307 a 1325:
1307:     *
1308:     * UMA COLUNA SO, igual ao legado: SigCdOpd nao tem coluna de descricao - o
1309:     * proprio dopps char(20) eh codigo e rotulo ao mesmo tempo. Acrescentar uma
1310:     * segunda coluna faria o picker ligar um ControlSource para campo
1311:     * inexistente e estourar "Variable is not found" ao montar a grade. Por isso
1312:     * as propriedades sao setadas a mao em vez de usar DefinirCursor(), que
1313:     * sempre registra DUAS colunas.
1314:     *
1315:     * CURSOR PRE-POPULADO (Pattern A), nao o Init com parametros: o fwBuscaSel
1316:     * do legado navega o crSigCdOpd JA carregado, e eh o BO
1317:     * (CarregarListaOperacoesProducao) que reproduz isso - filtrando pelo
1318:     * prefixo digitado e caindo na lista COMPLETA quando o prefixo nao casa
1319:     * nada, para o usuario nunca ver o picker vazio.
1320:     *
1321:     * SEM aviso de "nada encontrado": universo de lookup vazio nao eh erro, e
1322:     * avisar + apagar o campo impediria o usuario de preencher (CLAUDE.md #50).
1323:     *
1324:     * O Release() do picker vem ANTES de recarregar a operacao escolhida: o
1325:     * CarregarOperacaoProducao reconsulta o MESMO alias (fecha e reabre), e

*-- Linhas 1376 a 1416:
1376:     ENDPROC
1377: 
1378:     *--------------------------------------------------------------------------
1379:     * GarantirLinhaEmBranco - "Select TmpEnc / Skip / If Eof() Append Blank /
1380:     * KeyBoard '{DnArrow}'" que as DUAS colunas executam ao concluir uma linha.
1381:     *
1382:     * E o que mantem a grade sempre com uma linha livre no fim, pronta para a
1383:     * proxima operacao - sem isso o usuario digita a primeira e nao tem onde
1384:     * digitar a segunda.
1385:     *
1386:     * O PONTEIRO VOLTA para a linha editada antes de sair: este metodo roda
1387:     * DENTRO do Valid, e o valor da celula so eh gravado no cursor DEPOIS que o
1388:     * Valid retorna (CLAUDE.md #46) - deixando o ponteiro na linha nova, essa
1389:     * gravacao cairia na linha ERRADA. Quem move a grade eh o {DnArrow}, que so
1390:     * eh processado depois do retorno, exatamente como no legado.
1391:     *--------------------------------------------------------------------------
1392:     PROTECTED PROCEDURE GarantirLinhaEmBranco(par_nRecno)
1393:         LOCAL loc_cCursor, loc_nRecno
1394: 
1395:         loc_cCursor = THIS.this_cCursorOperacoes
1396: 
1397:         IF !USED(loc_cCursor)
1398:             RETURN .F.
1399:         ENDIF
1400: 
1401:         SELECT (loc_cCursor)
1402: 
1403:         loc_nRecno = IIF(VARTYPE(par_nRecno) = "N", par_nRecno, RECNO())
1404: 
1405:         IF BETWEEN(loc_nRecno, 1, RECCOUNT(loc_cCursor))
1406:             GO (loc_nRecno) IN (loc_cCursor)
1407:         ENDIF
1408: 
1409:         *-- "Skip / If Eof() Append Blank"
1410:         SKIP IN (loc_cCursor)
1411: 
1412:         IF EOF(loc_cCursor)
1413:             APPEND BLANK IN (loc_cCursor)
1414:         ENDIF
1415: 
1416:         *-- Devolve o ponteiro a linha em edicao (ver cabecalho)

*-- Linhas 1561 a 1579:
1561:     *     mais que os 21 do default) o conteudo cabe folgado - nao eh o caso da
1562:     *     caixa de 18px, que exige Margin = 0 junto com o Height.
1563:     *
1564:     * SEM ControlSource: o legado tambem nao tem. Este campo nao espelha coluna
1565:     * nenhuma - eh a data BASE que o usuario informa, lida ao vivo pelos Valid da
1566:     * grade. O par de funis abaixo (CarregarDataConferencia /
1567:     * SincronizarDataConferencia) eh o que liga o campo ao BO.
1568:     *--------------------------------------------------------------------------
1569:     PROTECTED PROCEDURE ConfigurarCampoData()
1570:         THIS.AddObject("lbl_4c_Label2", "Label")
1571:         WITH THIS.lbl_4c_Label2
1572:             .AutoSize  = .F.
1573:             .FontName  = "Tahoma"
1574:             .FontSize  = 8
1575:             .BackStyle = 0
1576:             .Caption   = "Data : "
1577:             .Top       = 298
1578:             .Left      = 141
1579:             .Width     = 35

*-- Linhas 1705 a 1724:
1705:     * BtnProcessarClick - Click do botao Processar do legado
1706:     *
1707:     * Legado, linha a linha:
1708:     *   Select TmpEnc
1709:     *   Delete All For Empty(Dopps) Or Empty(Numps)
1710:     *   Go Top
1711:     *   If Eof()
1712:     *       =Messagebox('Ao Menos Uma Operacao Deve Ser Informada!!!', 32, '')
1713:     *       Append Blank
1714:     *       ThisForm.GradeEncerra.Column1.Text1.SetFocus
1715:     *       Return 0
1716:     *   EndIf
1717:     *   ThisForm.Enabled = .f.
1718:     *   Do Form SigPrCpr with ThisForm
1719:     *
1720:     * A mensagem eh a do legado, palavra por palavra (eh a que o usuario
1721:     * conhece), e sai por MsgAviso - eh validacao de uso, nao erro tecnico.
1722:     *
1723:     * "Do Form SigPrCpr with ThisForm" vira CREATEOBJECT(<classe>, THIS): o
1724:     * FormSIGPRCPR migrado recebe o form pai em Init(par_oParent), le dele a

*-- Linhas 1754 a 1772:
1754:         *-- grade e pelo LostFocus do campo, chega ao mesmo codigo.
1755:         THIS.FormParaBO()
1756: 
1757:         *-- Delete All For Empty(Dopps) Or Empty(Numps) + Go Top
1758:         THIS.this_oBusinessObject.RemoverLinhasIncompletas()
1759:         THIS.CarregarDados()
1760: 
1761:         loc_nValidas = THIS.this_oBusinessObject.ContarOperacoesValidas()
1762: 
1763:         IF loc_nValidas = 0
1764:             MsgAviso("Ao Menos Uma Opera" + CHR(231) + CHR(227) + "o Deve Ser Informada!!!", ;
1765:                      "Aten" + CHR(231) + CHR(227) + "o")
1766: 
1767:             *-- Append Blank do legado: a grade volta com a unica linha em
1768:             *-- branco, pronta para digitacao (funil LimparCampos da Fase 8 -
1769:             *-- limpar o cursor NAO repinta a grade sozinho, por isso os dois
1770:             *-- passos moram juntos num ponto so)
1771:             THIS.LimparCampos()
1772:             THIS.FocarPrimeiraCelulaGrade()

*-- Linhas 1807 a 1825:
1807:     *
1808:     * O CONTRATO COM O DIALOGO FILHO, que faltava:
1809:     *   O FormSIGPRCPR le a grade PELO NOME do cursor
1810:     *   (SIGPRCPRBO.this_cCursorOperacoes, "SELECT (THIS.this_cCursorOperacoes)"
1811:     *   + "SCAN FOR !EMPTY(Dopps) AND !EMPTY(Numps)" - o TmpEnc do legado) e o
1812:     *   proprio comentario dele diz que "o CALLER deve popular este cursor ANTES
1813:     *   de chamar o metodo de carga de etiquetas". Nada no caminho anterior
1814:     *   TRANSFERIA esse nome: funcionava apenas porque as duas classes declaram
1815:     *   por acaso o MESMO literal default ("cursor_4c_Operacoes"). Qualquer
1816:     *   renomeacao de um lado so - e o nome aqui eh property, nao literal -
1817:     *   faria o dialogo abrir com "Nenhuma opera" + "cao selecionada para
1818:     *   conferencia", sem erro e sem log, porque o USED() dele daria .F. sobre
1819:     *   um nome que nao existe. Passar o nome explicitamente mantem a FONTE
1820:     *   UNICA no BO deste form.
1821:     *
1822:     * DATA SESSION: o dialogo nao declara DataSession, logo roda na "Default
1823:     * Data Session", que significa a sessao CORRENTE. Criado DAQUI, de dentro de
1824:     * um metodo deste form (DataSession = 2), ele herda a sessao privada onde o
1825:     * cursor da grade vive. Remedido no VFP9 em 2026-12-14 com dois forms

*-- Linhas 2151 a 2169:
2151:     * carregar com criterio diferente do outro.
2152:     *
2153:     * O par de indices do legado (Dopps / NDopps) nao vira INDEX ON: o cursor vem
2154:     * de SQLEXEC, e as duas ordens existiam para o Seek do legado, que no sistema
2155:     * novo virou consulta parametrizada no BO (InterpretarValorDigitado +
2156:     * CarregarOperacaoProducao).
2157:     *
2158:     * O MODO VALIDACAO/HARNESS eh decidido AQUI, e so aqui: ValidarUIFidelity e o
2159:     * harness instanciam o form sem conexao SQL, e a carga remota tem de ser
2160:     * pulada sem MsgErro modal (que penduraria o processo). Com a decisao dentro
2161:     * do funil, nenhum call site precisa repetir o teste - e nenhum pode
2162:     * esquecer dele.
2163:     *
2164:     * Devolver .F. nao eh erro: universo de lookup vazio tambem nao eh
2165:     * (CLAUDE.md #50), e o BO ja reporta falha REAL de SQL. Falha de carga nao
2166:     * impede a tela de abrir - o legado tambem segue em frente e confere cada
2167:     * consulta no ponto de uso, por linha digitada.
2168:     *--------------------------------------------------------------------------
2169:     PROCEDURE CarregarLista(par_cFiltro)

*-- Linhas 2190 a 2211:
2190:     * LimparCampos - FUNIL unico de reset da grade: o "Append Blank" que o
2191:     * Processar legado executa quando nenhuma operacao foi informada.
2192:     *
2193:     *   Select TmpEnc / Delete All For Empty(Dopps) Or Empty(Numps) / Go Top
2194:     *   If Eof() / Messagebox(...) / Append Blank / SetFocus / Return 0
2195:     *
2196:     * O BO faz o Delete All + Append Blank + Go Top (e zera as properties de
2197:     * trabalho da linha); a REPINTURA vem logo em seguida porque limpar o cursor
2198:     * NAO repinta a grade sozinho - sem ela o usuario limparia a grade e
2199:     * continuaria vendo as linhas antigas (CLAUDE.md #21).
2200:     *
2201:     * O CAMPO "Data :" NAO EH LIMPO, de proposito: o legado tambem nao o toca em
2202:     * caminho nenhum depois do Init. Ele eh a data BASE do lote inteiro, nao dado
2203:     * de uma linha - zera-lo faria toda operacao digitada em seguida ser recusada
2204:     * pela comparacao DTOS do BO, com a mensagem de data do legado, e o usuario
2205:     * nao teria como saber que a tela apagou o campo.
2206:     *
2207:     * O FOCO tambem nao mora aqui: o SetFocus do legado eh navegacao, nao
2208:     * limpeza, e FocarPrimeiraCelulaGrade eh chamado por caminhos que NAO limpam
2209:     * nada (a volta do dialogo de conferencia). Mantendo os dois separados,
2210:     * nenhum deles arrasta o outro para onde nao foi pedido.
2211:     *--------------------------------------------------------------------------

