# CODE REVIEW - PASS SQL: SQL Validation (colunas, tabelas, aspas, filtros)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **SQL Validation (colunas, tabelas, aspas, filtros)**.

## PROBLEMAS DETECTADOS (4)
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CIDCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODIGOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'CPROS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODIGOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'DESCS' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODIGOS
- [SQL-FILTRO-INVENTADO] Condicao WHERE com coluna 'PKCHAVES' existe no codigo migrado mas NAO existe no WHERE do codigo original. A LLM pode ter inventado esta condicao de filtro. VERIFICAR: comparar o WHERE do SQL migrado com o WHERE do codigo legado e REMOVER condicoes que nao existem no original. WHERE original usa: CODIGOS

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
  DeleteMark = .F.
  AllowCellSelection = .T.
Select crSigSerPr
	.Column1.ControlSource = [crSigSerPr.Cods]
	.Column2.ControlSource = [crSigSerPr.Descs]
			Select a.Codigos ;
			  From crSigPrCar a ;
			Select crAux
			Select crSigPrCar
			Select a.Codigos ;
			  From crSigPrCar a ;
			Select crAux

## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigSerPr.prg) - TRECHOS RELEVANTES PARA PASS SQL (1519 linhas total):

*-- Linhas 24 a 43:
24: *   - HabilitarCampos()   -> funil unico de tranca/destranca, transcrevendo o
25: *                            When das duas celulas da grade
26: *   - CarregarLista()     -> carga via SigSerPrBO.Buscar() + vinculo do grid,
27: *                            espelhando o bloco "Select crSigSerPr / Go Top /
28: *                            With ThisForm.Grade ... RecordSource/ControlSource"
29: *                            do Init legado
30: *   - BtnSairClick()      -> transcricao do cmdSair.Click legado
31: *
32: * POR QUE NAO HA OS METODOS DE PAGINA DO PADRAO CRUD (layout FLAT):
33: *   O par "configurar a Page de Lista" + "alternar de pagina" (os nomes nao sao
34: *   citados aqui de proposito: mencao em COMENTARIO satisfaz o gate por regex e
35: *   faria a Fase 4 passar pelo ramo PAGINADO, escondendo que este form eh FLAT)
36: *   pressupoe PageFrame com Page1(Lista)/Page2(Dados), e o SCX legado
37: *   NAO declara PageFrame nenhum (ver "LAYOUT FLAT" abaixo). Criar o PageFrame
38: *   so para ter esses metodos inventaria estrutura que o legado nao tem (viola
39: *   o PILAR 1); declara-los vazios seria stub, que a regra de completude
40: *   proibe. A superficie que o legado de fato tem - grade + botao de acao +
41: *   metodo de carga - esta toda entregue aqui.
42: *
43: * POR QUE NAO HA OS 5 BOTOES CRUD (Incluir/Visualizar/Alterar/Excluir/Buscar):

*-- Linhas 71 a 99:
71: *
72: *     PROCEDURE btnServ.Valid        && cmdServ, CommandGroup da sub-pagina
73: *                                    && Pag_Resultado.Result.Selecao
74: *       lcQuery = [select a.cpros, a.cods, b.descs from sigserpr a
75: *                  join sigprser b on a.cods = b.cods
76: *                  join sigcdpro c on a.cpros = c.cpros
77: *                  Where a.cpros = '] + crProdutos.CPros + [']
78: *       lnQueryOk = ThisForm.poDataMgr1.SqlExecute(lcQuery, [crSigSerPr])
79: *       If (lnQueryOk < 1) ... Return .f.
80: *       Do Form SigSerPr With ThisForm
81: *
82: *   Isto confirma as duas adaptacoes feitas aqui: o produto vem da LINHA
83: *   CORRENTE da grade de resultado do chamador (crProdutos.CPros), e o
84: *   "With ThisForm" eh exatamente o par_oFormPai acima. O terceiro JOIN
85: *   (sigcdpro c) eh so uma checagem de existencia do produto e nao altera o
86: *   conjunto devolvido, por isso SigSerPrBO.Buscar transcreve a forma de duas
87: *   tabelas - a mesma que o SIGCDPRO usa para montar crSigSerPr.
88: *
89: *   PENDENCIA REGISTRADA (fora do escopo desta task, que eh o SIGSERPR):
90: *   o Formsigopcgp.prg migrado NAO tem os CommandGroup cmdServ/cmdCaracts
91: *   dessa sub-pagina - zero ocorrencia de "SigSerPr" nele -, logo HOJE nenhum
92: *   codigo do projeto abre este dialogo. Quem retomar a task693 tem de criar
93: *   o botao e usar o CREATEOBJECT acima, NUNCA transcrever o "Do Form": no
94: *   projeto novo os forms sao DEFINE CLASS em .prg e nao existe .scx nenhum,
95: *   entao "DO FORM SigSerPr" estoura "File 'sigserpr.scx' does not exist" e o
96: *   botao nao faz nada; pior, o GerarIndiceClasses.ps1 le apenas
97: *   CREATEOBJECT/NEWOBJECT/.AddObject, entao com "DO FORM" a classe filha nem
98: *   entraria no fecho de dependencias da carga sob demanda - um defeito
99: *   esconderia o outro. Com o CREATEOBJECT literal nao eh preciso

*-- Linhas 140 a 158:
140: *   nome parecido, mas eh a tabela de SERIE DE NOTA FISCAL: PK empcods, mais
141: *   emps/modelos/impnfs/tiponfs/ctiponfs/selotrans/nnfobrigs (conferido no
142: *   schema canonico). Quem o legado usa esta escrito LITERALMENTE na query do
143: *   chamador - "join sigprser b on a.cods = b.cods" -, e eh sigprser que
144: *   SigSerPrBO.Buscar e AbrirLookupServico consultam. Trocar por SigCdSer
145: *   "por semelhanca de nome" mudaria a ORIGEM DO DADO exibido e violaria o
146: *   PILAR 2 - esta nota existe porque uma versao anterior deste cabecalho
147: *   afirmava o contrario e contradizia o proprio codigo.
148: *
149: * EVENTOS DE BOTAO: O LEGADO TEM UM SO, E NAO HA NENHUM CRUD
150: *   O SCX declara UM unico CommandButton - cmdSair ("Encerrar", Cancel = .T.,
151: *   Class fwbtng) - e o Click dele eh "ThisForm.ParentForm.Enabled = .T." +
152: *   "ThisForm.Release". NAO existem cmdIncluir / cmdAlterar / cmdVisualizar /
153: *   cmdExcluir, nem CommandGroup, nem Grupo_Op, nem heranca de frmcadastro:
154: *   esta tela eh um VISUALIZADOR dos servicos do produto corrente.
155: *
156: *   Logo os quatro handlers de convencao CRUD - "Btn" + <Incluir|Alterar|
157: *   Visualizar|Excluir> + "Click" - NAO EXISTEM AQUI, e nao podem ser criados:
158: *   inventar os botoes violaria o PILAR 1 e a regra "NUNCA inventar", e

*-- Linhas 360 a 383:
360: 
361:             *-- DataSession = 2 nasce com os SETs no DEFAULT do VFP, NAO com os
362:             *-- do config.prg (mesma armadilha da regra #9.4, que o FormBase ja
363:             *-- cobre para DATE/CENTURY): a sessao 1 tem DELETED = ON e
364:             *-- EXACT = ON, a sessao privada vem com os dois OFF. Sem DELETED
365:             *-- ON, linha apagada no cursor local continua aparecendo na grade;
366:             *-- sem EXACT ON, comparacao de codigo char casa por prefixo e um
367:             *-- servico "1" casaria com "10".
368:             SET DELETED ON
369:             SET EXACT ON
370: 
371:             *-- Instancia o Business Object gerado nas Fases 1-2
372:             THIS.this_oBusinessObject = CREATEOBJECT("SigSerPrBO")
373: 
374:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
375:                 MsgErro("Falha ao criar SigSerPrBO", "Erro SigSerPr")
376:             ELSE
377:                 *-- Produto ausente eh erro de USO (o dialogo so existe para um
378:                 *-- produto), mas NAO em modo validacao/teste, onde o form eh
379:                 *-- instanciado sem argumento nenhum (ver acima).
380:                 IF EMPTY(THIS.this_cCpros) AND !loc_lModoValidacaoOuTeste
381:                     MsgErro("Produto n" + CHR(227) + "o informado para exibir " + ;
382:                             "os servi" + CHR(231) + "os.", "Erro SigSerPr")
383:                 ELSE

*-- Linhas 429 a 448:
429:                     THIS.TornarControlesVisiveis()
430: 
431:                     *-- Carga dos dados: espelha o bloco final do Init legado
432:                     *-- (Select crSigSerPr / Go Top / RecordSource /
433:                     *-- ControlSource / ThisForm.Refresh). Pulada em modo
434:                     *-- validacao/teste, onde nao ha conexao util - ver acima.
435:                     IF !loc_lModoValidacaoOuTeste
436:                         THIS.CarregarLista()
437:                     ENDIF
438: 
439:                     loc_lSucesso = .T.
440:                 ENDIF
441:             ENDIF
442: 
443:         CATCH TO loc_oErro
444:             MsgErro("Erro ao inicializar FormSigSerPr: " + loc_oErro.Message + ;
445:                     " Ln=" + TRANSFORM(loc_oErro.LineNo) + ;
446:                     " Proc=" + loc_oErro.Procedure, "Erro")
447:         ENDTRY
448: 

*-- Linhas 595 a 625:
595:             .FontSize           = 8
596:             .AllowHeaderSizing  = .F.
597:             .AllowRowSizing     = .F.
598:             .AllowCellSelection = .T.
599:             .DeleteMark         = .F.
600:             .RecordMark         = .F.
601:             .RowHeight          = 17
602:             .ScrollBars         = 2
603:             .Panel              = 1
604:             .TabIndex           = 4
605:             .GridLineColor      = RGB(238, 238, 238)
606:             .ColumnCount        = 2
607:         ENDWITH
608: 
609:         *-- As propriedades de COLUNA ficam num metodo unico porque precisam ser
610:         *-- reaplicadas depois de cada vinculo (RecordSource/ControlSource
611:         *-- resetam Width e Header1.Caption) - duplicar o bloco eh o que faz a
612:         *-- reaplicacao divergir do original com o tempo.
613:         THIS.FormatarColunasGrid()
614:     ENDPROC
615: 
616:     *==========================================================================
617:     PROCEDURE FormatarColunasGrid
618:     *==========================================================================
619:     *-- Fonte UNICA das propriedades das duas colunas da grade. Chamado por
620:     *-- ConfigurarGrid (montagem) e por CarregarLista (apos vincular).
621:     *-- PUBLIC: o TesteAutomatico.prg chama metodos do form direto de fora da
622:     *-- classe, e PEMSTATUS(...,5) devolve .T. mesmo para PROTECTED - o teste
623:     *-- entraria no branch e a chamada estouraria em runtime (regra #3).
624:     *--
625:     *-- NAO reatribui ColumnCount: em VFP9 qualquer atribuicao a ColumnCount

*-- Linhas 663 a 681:
663:             .Column2.Header1.ForeColor = RGB(90, 90, 90)
664: 
665:             *-- MaxLength = 30 = sigprser.descs char(30), a coluna de onde a
666:             *-- descricao vem pelo JOIN (descs nao existe em sigserpr -
667:             *-- ver SigSerPrBO.Buscar)
668:             .Column2.Text1.FontName    = "Tahoma"
669:             .Column2.Text1.FontSize    = 8
670:             .Column2.Text1.Margin      = 0
671:             .Column2.Text1.MaxLength   = 30
672: 
673:             *-- Larguras LITERAIS do SCX, por ultimo
674:             .Column1.Width = 70
675:             .Column2.Width = 330
676:         ENDWITH
677:     ENDPROC
678: 
679:     *==========================================================================
680:     PROTECTED PROCEDURE ConfigurarBotoes
681:     *==========================================================================

*-- Linhas 774 a 841:
774:         *-- Grid.ReadOnly propaga para as Columns e SOBRESCREVE o delas - tem de
775:         *-- ser definido ANTES (regra #18). Fica .F. no grid e o controle real
776:         *-- do modo vai nas colunas, para a celula continuar SELECIONAVEL
777:         *-- (AllowCellSelection = .T. no SCX) sem ser editavel.
778:         THIS.grd_4c_Dados.ReadOnly         = .F.
779:         THIS.grd_4c_Dados.Column1.ReadOnly = !loc_lHab
780:         THIS.grd_4c_Dados.Column2.ReadOnly = !loc_lHab
781: 
782:         *-- A segunda condicao do When de Column2
783:         *-- (And Empty(...Column1.text1.Value)) eh POR LINHA, e Column.ReadOnly
784:         *-- nao varia por celula. Com pcEscolha em CONSULTAR as duas colunas
785:         *-- ficam ReadOnly de qualquer modo, entao nao ha divergencia de
786:         *-- comportamento a cobrir aqui.
787: 
788:         *-- Encerrar NUNCA desabilita: eh o unico caminho de saida da tela, e o
789:         *-- legado tambem nunca o desabilita.
790:         THIS.cmd_4c_Sair.Enabled = .T.
791:     ENDPROC
792: 
793:     *==========================================================================
794:     PROCEDURE CarregarLista
795:     *==========================================================================
796:     *-- Carga da grade. Espelha o bloco final do Init legado:
797:     *--   Select crSigSerPr
798:     *--   Go Top
799:     *--   With ThisForm.Grade
800:     *--       .RecordSource          = [crSigSerPr]
801:     *--       .Column1.ControlSource = [crSigSerPr.Cods]
802:     *--       .Column2.ControlSource = [crSigSerPr.Descs]
803:     *--   EndWith
804:     *--   ThisForm.Refresh()
805:     *-- O cursor crSigSerPr do form pai vira cursor_4c_Dados, montado pelo
806:     *-- SigSerPrBO.Buscar com a MESMA query que o SIGCDPRO usava.
807:     *--
808:     *-- PUBLIC (nao PROTECTED) - o TesteAutomatico.prg chama CarregarLista do
809:     *-- form direto de fora da classe (regra #3).
810:         LOCAL loc_lSucesso
811:         loc_lSucesso = .F.
812: 
813:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
814:             loc_lSucesso = THIS.this_oBusinessObject.Buscar(THIS.this_cCpros)
815:         ENDIF
816: 
817:         IF USED("cursor_4c_Dados")
818:             *-- RecordSource com referencia EXPLICITA, FORA de WITH: Column1 e
819:             *-- Column2 ja existem desde ConfigurarGrid (ColumnCount = 2), e
820:             *-- evitar WITH aqui segue o padrao canonico de FormCor.CarregarLista
821:             THIS.grd_4c_Dados.RecordSource = ""
822:             THIS.grd_4c_Dados.RecordSource = "cursor_4c_Dados"
823:             THIS.grd_4c_Dados.Column1.ControlSource = "cursor_4c_Dados.cods"
824:             THIS.grd_4c_Dados.Column2.ControlSource = "cursor_4c_Dados.descs"
825: 
826:             *-- RecordSource/ControlSource resetam Width e Header1.Caption -
827:             *-- reaplicar SEMPRE depois de vincular, pelo metodo unico
828:             THIS.FormatarColunasGrid()
829: 
830:             *-- ReadOnly por ULTIMO: o vinculo tambem o reseta, e o das colunas
831:             *-- tem de vir depois do Grid.ReadOnly (regra #18)
832:             THIS.HabilitarCampos(INLIST(THIS.this_cPcEscolha, "INSERIR", "ALTERAR"))
833: 
834:             *-- Popular o cursor NAO repinta a grade (regra #21): o
835:             *-- "Go Top" + "ThisForm.Refresh()" do legado sao obrigatorios,
836:             *-- senao a grade aparece vazia com o cursor cheio.
837:             *-- Pelo FUNIL, nunca inline - ver RepintarGrade.
838:             THIS.RepintarGrade(.T.)
839:         ENDIF
840: 
841:         RETURN loc_lSucesso

*-- Linhas 847 a 898:
847:     *-- FUNIL UNICO de repintura da grade (regra #21a / CLAUDE.md, reincidencia
848:     *-- Erro192): "popular o cursor NAO repinta a grade", e o legado sempre
849:     *-- fecha com "Go Top In <cursor>" + "<grid>.Refresh" - aqui, o
850:     *-- "Select crSigSerPr / Go Top" + "ThisForm.Refresh()" do Init legado.
851:     *--
852:     *-- A regra manda reproduzir isso num METODO UNICO chamado em TODO caminho
853:     *-- que toca o cursor, e nao repetido inline: a repintura estava espalhada
854:     *-- em SEIS sites (CarregarLista, ValidarServico e os dois ramos de cada um
855:     *-- dos dois Grd<Coluna>KeyPress), e um setimo caminho que esquecesse o
856:     *-- Refresh deixaria a grade visualmente vazia com o cursor cheio - sintoma
857:     *-- que manda o diagnostico para SQL/cursor/permissao, longe da causa.
858:     *-- Mesmo desenho do dialogo-precedente FormSIGCCUSC.RepintarGrade.
859:     *--
860:     *-- par_lIrAoTopo - .T. reposiciona o ponteiro no primeiro registro (carga
861:     *--                 da grade: eh o "Go Top" do legado); .F. apenas repinta.
862:     *--                 O default eh .F. de proposito: depois de gravar na
863:     *--                 LINHA CORRENTE (ValidarServico) o "Go Top" MOVERIA o
864:     *--                 ponteiro para fora da linha que o usuario acabou de
865:     *--                 editar, e o legado nao faz isso - o Valid dele termina
866:     *--                 so com "ThisForm.Grade.Refresh()".
867:     *--
868:     *-- Guarda por USED(): em modo de validacao/teste o cursor pode nao existir
869:     *-- (InicializarForm pula a carga) e "SELECT <alias> inexistente" estouraria
870:     *-- "Alias is not found" dentro do TRY do chamador.
871:     *-- PUBLIC - chamado por CarregarLista, por ValidarServico e de fora da
872:     *-- classe pelo harness de teste (regra #3).
873:         LPARAMETERS par_lIrAoTopo
874:         LOCAL loc_lIrAoTopo
875: 
876:         loc_lIrAoTopo = (VARTYPE(par_lIrAoTopo) = "L" AND par_lIrAoTopo)
877: 
878:         IF !USED("cursor_4c_Dados")
879:             RETURN .F.
880:         ENDIF
881: 
882:         IF loc_lIrAoTopo
883:             SELECT cursor_4c_Dados
884:             GO TOP
885:         ENDIF
886: 
887:         THIS.grd_4c_Dados.Refresh()
888: 
889:         RETURN .T.
890:     ENDPROC
891: 
892:     *==========================================================================
893:     PROCEDURE BtnSairClick
894:     *==========================================================================
895:     *-- Transcricao do cmdSair.Click legado - o UNICO evento de botao que este
896:     *-- SCX tem:
897:     *--   ThisForm.ParentForm.Enabled = .T.
898:     *--   ThisForm.Release

*-- Linhas 998 a 1033:
998:             RETURN
999:         ENDIF
1000: 
1001:         SELECT cursor_4c_Dados
1002:         IF EOF()
1003:             RETURN
1004:         ENDIF
1005:         loc_cCidChaves = ALLTRIM(cidchaves)
1006: 
1007:         IF EMPTY(loc_cValorAtual)
1008:             *-- "Else / Replace Codigos With [], Descrs With []" do legado
1009:             THIS.LimparServicoDaLinha(loc_cCidChaves)
1010:             THIS.RepintarGrade(.F.)
1011:         ELSE
1012:             THIS.ValidarServico(loc_cValorAtual, loc_cCidChaves, "cods")
1013:         ENDIF
1014: 
1015:         *-- Re-sincroniza a .Tag com o que FICOU na linha: o picker eh modal e
1016:         *-- pode ter movido o ponteiro do cursor, entao a linha eh reencontrada
1017:         *-- pela chave antes de ler o valor de volta
1018:         SELECT cursor_4c_Dados
1019:         LOCATE FOR ALLTRIM(cidchaves) == loc_cCidChaves
1020:         IF FOUND()
1021:             loc_oTxt.Tag = ALLTRIM(cods)
1022:         ENDIF
1023: 
1024:         *-- "ThisForm.Grade.Refresh()" do legado (regra #21: mexer no cursor
1025:         *-- NAO repinta a grade)
1026:         THIS.RepintarGrade(.F.)
1027:     ENDPROC
1028: 
1029:     *==========================================================================
1030:     PROCEDURE GrdColumn2GotFocus
1031:     *==========================================================================
1032:     *-- Espelha "This.Tag = This.Value" do When legado de Column2.Text1 e,
1033:     *-- em seguida, a SEGUNDA condicao desse mesmo When

*-- Linhas 1077 a 1108:
1077:             RETURN
1078:         ENDIF
1079: 
1080:         SELECT cursor_4c_Dados
1081:         IF EOF()
1082:             RETURN
1083:         ENDIF
1084:         loc_cCidChaves = ALLTRIM(cidchaves)
1085: 
1086:         IF EMPTY(loc_cValorAtual)
1087:             THIS.LimparServicoDaLinha(loc_cCidChaves)
1088:             THIS.RepintarGrade(.F.)
1089:         ELSE
1090:             THIS.ValidarServico(loc_cValorAtual, loc_cCidChaves, "descs")
1091:         ENDIF
1092: 
1093:         SELECT cursor_4c_Dados
1094:         LOCATE FOR ALLTRIM(cidchaves) == loc_cCidChaves
1095:         IF FOUND()
1096:             loc_oTxt.Tag = ALLTRIM(descs)
1097:         ENDIF
1098: 
1099:         THIS.RepintarGrade(.F.)
1100:     ENDPROC
1101: 
1102:     *==========================================================================
1103:     PROCEDURE AbrirLookupServico
1104:     *==========================================================================
1105:     *-- Picker de servicos. Transcreve o
1106:     *--   CreateObject('fwBuscaExt', <conn>, <catalogo>, 'CrListaRemota',
1107:     *--                'Codigos'|'Descrs', This.Value, 'Selecao', .t., .f., <filtro>)
1108:     *--   If Not loLista.plAchouRegistro / mAddColuna / mAddColuna / Show()

*-- Linhas 1127 a 1165:
1127:     *--   tela - medido no schema canonico: SigSerPr tem (cidchaves, cods,
1128:     *--   cpros) e NAO tem pkchaves; SigCrRap tem (codigos char(20),
1129:     *--   descrs char(40), cgrus) e eh o catalogo da familia SigPrCar/SigPrCa2
1130:     *--   (o proprio SIGCDPRO faz "SigPrCa2 a Inner Join SigCrRap b On
1131:     *--   a.Codigos = b.Codigos"). Transcrever ao pe da letra escreveria um
1132:     *--   codigo de 20 caracteres de CARACTERISTICA no cods char(3) de SERVICO,
1133:     *--   e no cursor errado - violaria o PILAR 2.
1134:     *--   O catalogo desta tela eh SigPrSer (cods char(3) + descs char(30)): eh
1135:     *--   a tabela que a propria grade exibe, pelo JOIN da query que o form PAI
1136:     *--   usa para montar crSigSerPr -
1137:     *--     select a.*, b.descs from sigserpr a
1138:     *--       join sigprser b on a.cods = b.cods where a.cpros = ?pPro
1139:     *--   (SIGCDPRO, transcrita em SigSerPrBO.Buscar). O codigo que a celula
1140:     *--   aceita tem de existir nesse mesmo catalogo, senao a linha gravada
1141:     *--   desaparece da grade no proximo JOIN.
1142:     *--   Isso nunca apareceu no legado porque o Valid era CODIGO MORTO: o When
1143:     *--   devolve InList(pcEscolha,'INSERIR','ALTERAR') e o Init grava
1144:     *--   pcEscolha = [CONSULTAR] LITERAL, entao a celula nunca recebia foco.
1145:     *--
1146:     *-- POR QUE NAO HA FILTRO DE GRUPO: o 9o argumento do fwBuscaExt legado eh
1147:     *--   [CGrus In ('] + crSigCdPro.CGrus + [', Space(3))], e veio junto no
1148:     *--   mesmo copia-e-cola - cgrus eh coluna de SigCrRap e NAO existe em
1149:     *--   SigPrSer (conferido no schema). O proprio SIGCDPRO navega o catalogo
1150:     *--   de servicos sem filtro nenhum ("Select 0 as Marcas, * from SigPrSer",
1151:     *--   sem WHERE), o que confirma que servico nao eh por grupo. Inventar um
1152:     *--   filtro aqui esconderia servicos validos do usuario.
1153:     *-- PUBLIC - chamado por ValidarServico
1154:         LPARAMETERS par_cValorFiltro, par_cCampoBusca
1155:         LOCAL loc_oBusca, loc_cSQL, loc_nResultado, loc_cCursor, loc_cCampo
1156:         LOCAL loc_lSelecionou, loc_cValor, loc_cTitulo, loc_oErro
1157: 
1158:         loc_lSelecionou         = .F.
1159:         THIS.this_cLkpCodigo    = ""
1160:         THIS.this_cLkpDescricao = ""
1161: 
1162:         *-- Guarda de reentrancia: o picker eh MODAL e eh aberto de dentro de um
1163:         *-- handler da celula; sem isso o proprio evento pode disparar de novo
1164:         *-- enquanto o dialogo esta aberto e empilhar um segundo picker.
1165:         *-- Fica FORA do TRY para que o RETURN de guarda nao caia dentro dele

*-- Linhas 1179 a 1239:
1179: 
1180:         TRY
1181:             IF USED(loc_cCursor)
1182:                 USE IN SELECT(loc_cCursor)
1183:             ENDIF
1184: 
1185:             *-- 1a consulta: prefixo no campo digitado OU no outro - o usuario
1186:             *-- pode digitar parte do codigo na celula de descricao e vice-versa
1187:             IF !EMPTY(loc_cValor)
1188:                 loc_cSQL = "SELECT cods AS Cods, descs AS Descs" + ;
1189:                            "  FROM SigPrSer" + ;
1190:                            " WHERE (cods LIKE "  + EscaparSQL(loc_cValor + "%") + ;
1191:                            "    OR descs LIKE " + EscaparSQL(loc_cValor + "%") + ")" + ;
1192:                            " ORDER BY " + loc_cCampo
1193:             ELSE
1194:                 loc_cSQL = "SELECT cods AS Cods, descs AS Descs" + ;
1195:                            "  FROM SigPrSer" + ;
1196:                            " ORDER BY " + loc_cCampo
1197:             ENDIF
1198: 
1199:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
1200: 
1201:             *-- 2a consulta (fallback SHOW-ALL): o prefixo nao casou nada -
1202:             *-- mostrar o catalogo inteiro em vez de abrir um picker vazio
1203:             IF loc_nResultado > 0 AND USED(loc_cCursor) AND ;
1204:                RECCOUNT(loc_cCursor) = 0 AND !EMPTY(loc_cValor)
1205:                 USE IN SELECT(loc_cCursor)
1206:                 loc_cSQL = "SELECT cods AS Cods, descs AS Descs" + ;
1207:                            "  FROM SigPrSer" + ;
1208:                            " ORDER BY " + loc_cCampo
1209:                 loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, loc_cCursor)
1210:             ENDIF
1211: 
1212:             IF loc_nResultado < 0
1213:                 MsgErro("Erro ao consultar os servi" + CHR(231) + "os:" + CHR(13) + ;
1214:                         CapturarErroSQL(), "Erro SQL")
1215:             ELSE
1216:                 IF !USED(loc_cCursor) OR RECCOUNT(loc_cCursor) = 0
1217:                     *-- Catalogo de servicos vazio eh DADO, nao erro: avisar e
1218:                     *-- deixar o valor digitado onde esta (regra #50 - apagar o
1219:                     *-- que o usuario digitou impediria o preenchimento)
1220:                     MsgAviso("Nenhum servi" + CHR(231) + "o cadastrado.", loc_cTitulo)
1221:                 ELSE
1222:                     *-- FormBuscaAuxiliar pela API DefinirCursor/Mostrar: o
1223:                     *-- cursor JA esta populado aqui, entao NAO se usa o Init
1224:                     *-- com parametros (que dispararia um SELECT proprio e, com
1225:                     *-- o 1o argumento deslocado, abriria o picker vazio -
1226:                     *-- regras #36/#37).
1227:                     loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
1228: 
1229:                     IF VARTYPE(loc_oBusca) = "O"
1230:                         *-- DefinirCursor fixa os campos que Mostrar() le de
1231:                         *-- volta (Cods/Descs) e ja monta as 2 colunas
1232:                         loc_oBusca.DefinirCursor(loc_cCursor, "Cods", "Descs", loc_cTitulo)
1233: 
1234:                         *-- Ordem das colunas igual ao mAddColuna de cada Valid
1235:                         *-- legado: buscando por Codigo mostra Codigo/Descricao;
1236:                         *-- buscando por Descricao mostra Descricao/Codigo
1237:                         loc_oBusca.this_nColunas = 0
1238:                         IF loc_cCampo == "descs"
1239:                             loc_oBusca.mAddColuna("Descs", "", "Descri" + CHR(231) + CHR(227) + "o")

*-- Linhas 1259 a 1304:
1259:             ENDIF
1260: 
1261:             IF USED(loc_cCursor)
1262:                 USE IN SELECT(loc_cCursor)
1263:             ENDIF
1264:         CATCH TO loc_oErro
1265:             MsgErro("Erro ao abrir a busca de servi" + CHR(231) + "os:" + CHR(13) + ;
1266:                     loc_oErro.Message + CHR(13) + ;
1267:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1268:                     "Procedure: " + loc_oErro.Procedure, "Erro")
1269:             IF USED(loc_cCursor)
1270:                 USE IN SELECT(loc_cCursor)
1271:             ENDIF
1272:         ENDTRY
1273: 
1274:         *-- Liberar a guarda DEPOIS do ENDTRY, para valer tambem quando o CATCH
1275:         *-- dispara - senao a flag trava ligada e mata o lookup pelo resto da
1276:         *-- vida do form (regra #47)
1277:         THIS.this_lLookupAberto = .F.
1278: 
1279:         RETURN loc_lSelecionou
1280:     ENDPROC
1281: 
1282:     *==========================================================================
1283:     PROTECTED PROCEDURE ValidarServico
1284:     *==========================================================================
1285:     *-- Funil UNICO dos dois caminhos de lookup (Codigo e Descricao). Transcreve
1286:     *-- o corpo dos dois Valid legado na ordem em que eles acontecem:
1287:     *--   1. resolve o servico (match exato em SigPrSer; sem match, picker)
1288:     *--   2. recusa duplicidade contra as OUTRAS linhas do proprio cursor -
1289:     *--      "Select a.Codigos From crSigPrCar a Where a.Codigos =
1290:     *--       CrListaRemota.Codigos And a.pkChaves <> crSigPrCar.pkChaves"
1291:     *--   3. grava o par na linha corrente - "Replace Codigos With
1292:     *--      CrListaRemota.Codigos, Descrs With CrListaRemota.Descrs"
1293:     *--
1294:     *-- par_cValor       - texto digitado na celula (Codigo OU Descricao)
1295:     *-- par_cCidChaves   - cidchaves da linha corrente do cursor_4c_Dados. O
1296:     *--                    legado usava pkChaves, coluna que SigSerPr nao tem
1297:     *--                    (veio do copia-e-cola do SIGPRCAR); a chave real
1298:     *--                    desta tabela eh cidchaves char(20), que o
1299:     *--                    SigSerPrBO.Buscar ja traz no cursor.
1300:     *-- par_cCampoBusca  - "cods" (Column1) ou "descs" (Column2): coluna de
1301:     *--                    SigPrSer usada no match EXATO, transcrevendo o 5o
1302:     *--                    argumento do fwBuscaExt de cada Valid
1303:     *--
1304:     *-- A linha eh sempre reencontrada por LOCATE FOR cidchaves antes de

*-- Linhas 1319 a 1395:
1319:         *-- registro, e so mostrava a lista quando nao achava
1320:         TRY
1321:             IF USED("cursor_4c_LkpSerExato")
1322:                 USE IN SELECT("cursor_4c_LkpSerExato")
1323:             ENDIF
1324: 
1325:             loc_cSQL = "SELECT cods, descs FROM SigPrSer WHERE " + loc_cCampoBusca + ;
1326:                        " = " + EscaparSQL(par_cValor)
1327: 
1328:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_LkpSerExato")
1329: 
1330:             IF loc_nResultado < 0
1331:                 MsgErro("Erro ao validar o servi" + CHR(231) + "o:" + CHR(13) + ;
1332:                         CapturarErroSQL(), "Erro SQL")
1333:             ELSE
1334:                 IF USED("cursor_4c_LkpSerExato") AND RECCOUNT("cursor_4c_LkpSerExato") = 1
1335:                     SELECT cursor_4c_LkpSerExato
1336:                     GO TOP
1337:                     *-- 2o argumento do TratarNulo eh o VALOR PADRAO, nao um
1338:                     *-- codigo de tipo: passar "C" devolveria a letra "C" como
1339:                     *-- codigo de servico se a coluna viesse NULL. Aqui as duas
1340:                     *-- colunas de SigPrSer sao NOT NULL, mas o padrao correto
1341:                     *-- eh a string vazia.
1342:                     loc_cCodigoSel = ALLTRIM(TratarNulo(cursor_4c_LkpSerExato.cods,  ""))
1343:                     loc_cDescrSel  = ALLTRIM(TratarNulo(cursor_4c_LkpSerExato.descs, ""))
1344:                     loc_lAchou     = .T.
1345:                 ENDIF
1346:             ENDIF
1347: 
1348:             IF USED("cursor_4c_LkpSerExato")
1349:                 USE IN SELECT("cursor_4c_LkpSerExato")
1350:             ENDIF
1351:         CATCH TO loc_oErro
1352:             MsgErro("Erro ao validar o servi" + CHR(231) + "o:" + CHR(13) + ;
1353:                     loc_oErro.Message + CHR(13) + ;
1354:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1355:                     "Procedure: " + loc_oErro.Procedure, "Erro")
1356:             IF USED("cursor_4c_LkpSerExato")
1357:                 USE IN SELECT("cursor_4c_LkpSerExato")
1358:             ENDIF
1359:         ENDTRY
1360: 
1361:         *-- Sem match exato o legado abre o picker. O par selecionado vem por
1362:         *-- PROPERTY, nunca lido de volta das celulas da grade (ver comentario
1363:         *-- em this_cLkpCodigo).
1364:         IF !loc_lAchou
1365:             IF THIS.AbrirLookupServico(par_cValor, loc_cCampoBusca)
1366:                 loc_cCodigoSel = ALLTRIM(THIS.this_cLkpCodigo)
1367:                 loc_cDescrSel  = ALLTRIM(THIS.this_cLkpDescricao)
1368:                 loc_lAchou     = !EMPTY(loc_cCodigoSel)
1369:             ENDIF
1370:         ENDIF
1371: 
1372:         IF !loc_lAchou
1373:             *-- "Else / Replace Codigos With [], Descrs With []" do legado - o
1374:             *-- ramo do Lastkey() = 27 (ESC) e o do picker dispensado
1375:             THIS.LimparServicoDaLinha(par_cCidChaves)
1376:         ELSE
1377:             *-- Duplicidade nas OUTRAS linhas: mesmo servico ja lancado para
1378:             *-- este produto
1379:             loc_lDuplicado = .F.
1380:             SELECT cursor_4c_Dados
1381:             SCAN FOR ALLTRIM(cods) == loc_cCodigoSel AND ;
1382:                      ALLTRIM(cidchaves) != ALLTRIM(par_cCidChaves)
1383:                 loc_lDuplicado = .T.
1384:                 EXIT
1385:             ENDSCAN
1386: 
1387:             IF loc_lDuplicado
1388:                 *-- MsgAviso (nao MsgErro): eh validacao de uso, nao falha
1389:                 *-- tecnica. O texto espelha o MessageBox(...,48,'Atencao') do
1390:                 *-- legado, com o substantivo desta tela - o legado dizia
1391:                 *-- "Caracteristica" por ter sido copiado do SIGPRCAR.
1392:                 MsgAviso("Servi" + CHR(231) + "o J" + CHR(225) + " Informado " + ;
1393:                          "Para Este Produto!!!", "Aten" + CHR(231) + CHR(227) + "o")
1394:                 THIS.LimparServicoDaLinha(par_cCidChaves)
1395:             ELSE

*-- Linhas 1415 a 1444:
1415:     *-- explicito eh o par do MaxLength das celulas (regra #19) e protege de
1416:     *-- "String or binary data would be truncated" caso o catalogo cresca.
1417:     *--
1418:     *-- O cursor da grade eh o cursor SOMENTE-LEITURA do SQLEXEC (SigSerPrBO.
1419:     *-- Buscar) - correto para esta tela, que eh um visualizador e nunca chega
1420:     *-- aqui com pcEscolha = CONSULTAR. O TRY/CATCH existe para que, se um
1421:     *-- chamador futuro abrir o dialogo em modo de edicao sem antes tornar o
1422:     *-- cursor READWRITE, o usuario receba a mensagem do sistema em vez do
1423:     *-- Program Error cru do VFP - e o retorno .F. deixa o chamador desfazer.
1424:         LPARAMETERS par_cCidChaves, par_cCods, par_cDescs
1425:         LOCAL loc_lGravou, loc_oErro
1426:         loc_lGravou = .F.
1427: 
1428:         TRY
1429:             SELECT cursor_4c_Dados
1430:             LOCATE FOR ALLTRIM(cidchaves) == ALLTRIM(par_cCidChaves)
1431: 
1432:             IF FOUND()
1433:                 REPLACE cods  WITH LEFT(par_cCods,  3), ;
1434:                         descs WITH LEFT(par_cDescs, 30) IN cursor_4c_Dados
1435:                 loc_lGravou = .T.
1436:             ENDIF
1437:         CATCH TO loc_oErro
1438:             MsgErro("Erro ao gravar o servi" + CHR(231) + "o na linha:" + CHR(13) + ;
1439:                     loc_oErro.Message + CHR(13) + ;
1440:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1441:                     "Procedure: " + loc_oErro.Procedure, "Erro")
1442:         ENDTRY
1443: 
1444:         RETURN loc_lGravou


### BO (C:\4c\projeto\app\classes\SigSerPrBO.prg):
*====================================================================
* SigSerPrBO.prg
*
* Business Object para SigSerPr (Servicos do Produto)
* Tabela: sigserpr (cidchaves char(20) - PK, cods char(3), cpros char(14))
* Sub-formulario modal chamado de dentro do Cadastro de Produtos (SigCdPro)
* para gerenciar os servicos vinculados ao produto corrente.
* A descricao (Descs) nao existe na tabela sigserpr - vem do catalogo de
* servicos sigprser (cods char(3) + descs char(30)) pelo JOIN em Cods,
* conforme a query que o form PAI (SIGCDPRO) usa para montar crSigSerPr.
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigSerPrBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela sigserpr)
    this_cCidChaves = ""    && cidchaves char(20) - PK (fUniqueIds())
    this_cCpros     = ""    && cpros char(14) - FK para SigCdPro.CPros
    this_cCods      = ""    && cods char(3) - codigo do servico

    *-- Propriedade de apoio (NAO persistida em sigserpr - vem do lookup do catalogo de servicos)
    this_cDescs     = ""    && descs - descricao do servico

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigSerPr"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigSerPrBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Retorna a chave primaria (cidchaves) para auditoria
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Mapeia campos do cursor para as propriedades do BO
    * par_cAliasCursor: alias do cursor de origem (SELECT * do SQLEXEC)
    * this_cDescs eh de apoio (lookup no catalogo de servicos) e so eh
    * carregado quando o cursor de origem traz essa coluna
    *====================================================================
    PROTECTED PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        IF USED(par_cAliasCursor)
            SELECT (par_cAliasCursor)
            THIS.this_cCidChaves = TratarNulo(cidchaves, "C")
            THIS.this_cCods      = TratarNulo(cods, "C")
            THIS.this_cCpros     = TratarNulo(cpros, "C")

            IF TYPE(par_cAliasCursor + ".descs") != "U"
                THIS.this_cDescs = TratarNulo(descs, "C")
            ELSE
                THIS.this_cDescs = ""
            ENDIF

            loc_lSucesso = .T.
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - INSERT na tabela sigserpr
    * cidchaves eh gerado por fUniqueIds() (regra #22 - chave Fortyus)
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidChaves)
                THIS.this_cCidChaves = fUniqueIds()
            ENDIF

            loc_cSQL = "INSERT INTO sigserpr (cidchaves, cods, cpros)" + ;
                       " VALUES (" + ;
                       EscaparSQL(THIS.this_cCidChaves) + ", " + ;
                       EscaparSQL(THIS.this_cCods)      + ", " + ;
                       EscaparSQL(THIS.this_cCpros)      + ")"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao incluir servi" + CHR(231) + "o do produto:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro em SigSerPrBO.Inserir:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - UPDATE na tabela sigserpr (pela chave cidchaves)
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cSQL = "UPDATE sigserpr SET" + ;
                       " cods  = " + EscaparSQL(THIS.this_cCods)  + "," + ;
                       " cpros = " + EscaparSQL(THIS.this_cCpros) + ;
                       " WHERE cidchaves = " + EscaparSQL(THIS.this_cCidChaves)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("UPDATE")
                loc_lSucesso = .T.
            ELSE
                MsgErro("Erro ao atualizar servi" + CHR(231) + "o do produto:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ENDIF
        CATCH TO loc_oErro
            MsgErro("Erro em SigSerPrBO.Atualizar:" + CHR(13) + loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Buscar - Popula cursor_4c_Dados com os servicos do produto corrente
    *
    * TRANSCRICAO LITERAL da query do form PAI (SIGCDPRO). No legado este
    * cursor nao era montado pelo dialogo: o SIGCDPRO declarava
    *   lcQrySerPr = [select a.*, b.descs from sigserpr a join sigprser b
    *                 on a.cods = b.cods where a.cpros = ?pPro]
    *   .AddCursor('SigSerPr', 'cIdChaves', 'crSigSerPr', '', '', lcQrySerPr)
    * e o SIGSERPR.Init apenas ligava a grade a crSigSerPr. Como o form
    * migrado tem DataSession PRIVADA e fala com o banco pela propria camada
    * de dados, a consulta passa a morar AQUI - mesma adaptacao do dialogo
    * irmao SigPrCarBO.Buscar.
    *
    * POR QUE A DESCRICAO VEM DE sigprser (e NAO de SigCdSer):
    *   sigserpr so tem cidchaves/cods/cpros - descs nao existe la. O
    *   catalogo que o legado usa no JOIN eh sigprser (cods char(3) +
    *   descs char(30)), conforme a query acima. SigCdSer tambem tem
    *   cods + descs e por isso eh um sosia tentador, mas o legado NAO a
    *   usa - escolher por semelhanca de nome mudaria a origem do dado.
    *
    * JOIN (INNER) e SEM ORDER BY sao do legado: codigo de servico que nao
    * exista em sigprser nao aparece na grade, e a ordem eh a natural do
    * SELECT, como no "Select crSigSerPr / Go Top" do Init legado.
    *
    * Cursor SOMENTE-LEITURA do SQLEXEC eh suficiente: esta tela eh um
    * VISUALIZADOR (pcEscolha fixo em CONSULTAR no Init legado, When das
    * duas celulas sempre .F.), logo nenhuma celula da grade edita e nao ha
    * REPLACE/APPEND local a sustentar - a copia READWRITE exigida por grade
    * EDITAVEL nao se aplica aqui.
    *
    * PUBLIC (sem PROTECTED): o form chama THIS.this_oBusinessObject.Buscar()
    * de fora da classe - metodo protegido em qualquer nivel da heranca
    * estouraria "Property BUSCAR is not found" ao abrir a tela (regra #51).
    *====================================================================
    PROCEDURE Buscar(par_cCpros)
        LOCAL loc_cCpros, loc_cSQL, loc_nResultado, loc_lSucesso, loc_oErro
        loc_lSucesso = .F.

        *-- Produto pode vir por argumento (como o form chama) ou da propria
        *-- property, alimentada pelo InicializarForm
        loc_cCpros = IIF(VARTYPE(par_cCpros) = "C" AND !EMPTY(par_cCpros), ;
                         ALLTRIM(par_cCpros), ALLTRIM(THIS.this_cCpros))

        TRY
            *-- Fechar o alias ANTES do SQLEXEC: com o cursor ligado a grade,
            *-- SQLEXEC sobre buffer sujo falha com "Table buffer contains
            *-- uncommitted changes". O TABLEREVERT vai GUARDADO pelo
            *-- Buffering - sem buffering ele nao eh no-op, dispara o erro
            *-- 1586 "Function requires row or table buffering mode", e
            *-- cursor nascido de CREATE CURSOR/SQLEXEC tem Buffering = 1
            *-- (regra #52). USE IN fecha o alias mesmo com buffer sujo.
            IF USED("cursor_4c_Dados")
                IF CURSORGETPROP("Buffering", "cursor_4c_Dados") > 1
                    TABLEREVERT(.T., "cursor_4c_Dados")
                ENDIF
                USE IN cursor_4c_Dados
            ENDIF

            loc_cSQL = "SELECT a.cidchaves, a.cods, a.cpros, b.descs" + ;
                       "  FROM sigserpr a" + ;
                       "  JOIN sigprser b ON b.cods = a.cods" + ;
                       " WHERE a.cpros = " + EscaparSQL(loc_cCpros)

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Dados")

            IF loc_nResultado >= 0
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = CapturarErroSQL()
                MsgErro("Erro ao buscar os servi" + CHR(231) + "os do produto:" + ;
                        CHR(13) + THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro("Erro em SigSerPrBO.Buscar:" + CHR(13) + loc_oErro.Message + ;
                    " Ln=" + TRANSFORM(loc_oErro.LineNo), "Erro")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

