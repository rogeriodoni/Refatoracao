# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (1)
- [TITULO-NAO-PROPAGADO] Form define Caption mas NAO propaga para lbl_4c_Sombra/lbl_4c_Titulo. O titulo na tela ficara incorreto (ex: 'Cadastro de Testes' ao inves do titulo real). CORRIGIR: No InicializarForm, APOS ConfigurarPageFrame, adicionar: THIS.pgf_4c_Paginas.Page1.cnt_4c_Sombra.lbl_4c_Sombra.Caption = THIS.Caption (e idem para lbl_4c_Titulo)

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES VISUAIS
- [ALINHAMENTO] Botoes cmd_4c_* com Top diferente no mesmo grupo horizontal
  - Identificar Top mais frequente no grupo, alinhar os desalinhados
- [ALINHAMENTO-CONTAINER] Botoes no mesmo container cnt_4c_* com Top diferente
- [TITULO-NAO-PROPAGADO] Caption do form nao propagado para lbl_4c_Sombra/lbl_4c_Titulo
- [CHECKBOX-TIPO] CheckBox.Value tipo inconsistente (.F. vs 0/1)
- [FONTNAME-ERRADO] FontName 'Comic Sans MS' numa tela cujo dump legado NAO declara essa fonte - trocar por 'Tahoma' SO nas linhas apontadas, nunca "todas as ocorrencias" (Erro178: o legado do SIGCDPRO declara Comic Sans MS nos 8 botoes de navegacao, e a troca em massa virou regressao de PILAR 1)

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos


## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigOpSit.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (1386 linhas total):

*-- Linhas 15 a 35:
15: * Get_Produto, Get_Descricao, fwGrade, Shape1, ok, Apaga) sao filhos
16: * DIRETOS do form. Este form migrado segue a mesma estrutura flat
17: * (excecao documentada em CLAUDE.md para o Gate da Fase 3 quando o
18: * legado nao tem PageFrame - nao inventar Page1/Page2 que o original
19: * nao possui). O unico container do legado e cntSombra (faixa do
20: * cabecalho), reproduzido aqui como cnt_4c_Sombra.
21: *
22: * FASE 3/8 - ESTRUTURA BASE: esqueleto do form (propriedades visuais,
23: * Init/InicializarForm, BO e o cabecalho). CONCLUIDA.
24: *
25: * FASE 4/8 - GRID E BOTOES: grade de itens (fwGrade -> grd_4c_Dados,
26: * 10 colunas estaticas do SCX) + Shape1, textboxes Get_Produto/
27: * Get_Descricao (-> txt_4c_Produto/txt_4c_Descricao), Get_TQtde/
28: * Get_TPeso (-> txt_4c_TQtde/txt_4c_TPeso) e os dois botoes reais do
29: * legado: "ok" (-> cmd_4c_Ok, Encerrar/Cancel) e "Apaga" (->
30: * cmd_4c_Apaga, remove linha da grade). Este form NAO tem os 6 botoes
31: * CRUD genericos (Incluir/Visualizar/Alterar/Excluir/Buscar/Encerrar)
32: * nem PageFrame/AlternarPagina - e um dialogo modal flat com grade +
33: * 2 botoes, como no SCX original. CONCLUIDA.
34: *
35: * FASE 5/8 - CAMPOS PRINCIPAIS (PARTE 1): o roteiro generico desta fase

*-- Linhas 41 a 52:
41: * com dado REAL, equivalente ao trecho do Init legado que depende do
42: * item/operacao corrente (linhas 1253-1263 e 1687-1688 do dump):
43: *
44: *     .Caption = AllTrim(CrSigCdOpe.Dopes) + ': ' + AllTrim(crTpmMvItn.CPros) + ;
45: *                ' ' + AllTrim(CrTmpGru.CGrus) + '-' + AllTrim(CrTmpGru.DGrus)
46: *     ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
47: *     ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
48: *     ...
49: *     .Get_Produto.Value   = crTpmMvItn.CPros
50: *     .Get_Descri??o.Value = crTpmMvItn.DPros
51: *
52: * Como a arquitetura nova substitui o acesso direto aos cursores do

*-- Linhas 75 a 83:
75: * FASE 7/8 - MODO/COLUNAS/CARGA REAL: this_cModoAtual (Op_Escolha),
76: * Visible/ReadOnly das colunas estaticas e do total de peso conforme os
77: * flags do grupo (AjustarColunasPorGrupo), Visible/Enabled de
78: * cmd_4c_Apaga (AjustarBotaoApaga), carga real das linhas de SigMvIts
79: * (CarregarItensMovimento/SigOpSitBO.BuscarItensMovimento, equivalente
80: * ao "Select * From crTpmMvIts Where CItens = ..." do Init legado,
81: * reposicao de linha em branco no BtnApagaClick) e a validacao de Peso
82: * obrigatorio em BtnOkClick. Tudo recebido via novos parametros
83: * OPCIONAIS do Init (par_cModoOperacao, par_lTemCodBarras,

*-- Linhas 106 a 116:
106: * (ver PILAR 3 acima) e NENHUM desses botoes/metodos existe no legado:
107: * o dump (SECAO 1 da extracao) lista EXATAMENTE 2
108: * "BaseClass: commandbutton" no form inteiro - "ok" e "Apaga" -, ja
109: * entregues nas Fases 4/7 como cmd_4c_Ok/BtnOkClick (Encerrar/Cancel,
110: * equivalente ao unico botao de saida do legado) e
111: * cmd_4c_Apaga/BtnApagaClick (remove linha da grade). Criar os seis
112: * metodos genericos aqui seria inventar UI que o legado nao possui
113: * (PILAR 1 / "NUNCA inventar", mesma decisao tomada pelo dialogo irmao
114: * FormSigOpTop.prg na fase equivalente) - cria-los so para deixa-los
115: * sem implementacao de verdade seria exatamente o stub disfarcado que
116: * a regra de completude do pipeline proibe. Nenhuma das duas opcoes

*-- Linhas 284 a 292:
284:     *-- Thisform.Op_Escolha do legado (Init: "Iif(IsEmpty(crTpmMvItn.
285:     *-- CodBarras), poForm.Op_Escolha, 'CONSULTAR')"). Controla
286:     *-- editabilidade da grade (AjustarColunasPorGrupo), Visible/Enabled
287:     *-- de cmd_4c_Apaga (AjustarBotaoApaga) e o guard de BtnOkClick.
288:     this_cModoAtual       = "CONSULTAR"
289: 
290:     *-- Flags do grande grupo do item (CrTmpGru do form pai), recebidos
291:     *-- via Init - definem quais colunas estaticas da grade (Fase 4) sao
292:     *-- exibidas/editaveis e a disponibilidade do total de peso (ver

*-- Linhas 451 a 504:
451:     * os controles.
452:     *====================================================================
453:     PROTECTED PROCEDURE ConfigurarCabecalho()
454:         LOCAL loc_oCnt
455: 
456:         THIS.AddObject("cnt_4c_Sombra", "Container")
457:         loc_oCnt = THIS.cnt_4c_Sombra
458:         WITH loc_oCnt
459:             .Top         = 0
460:             .Left        = 0
461:             .Width       = 1004
462:             .Height      = 80
463:             .BorderWidth = 0
464:             .BackColor   = RGB(100, 100, 100)
465:             .Visible     = .T.
466:         ENDWITH
467: 
468:         loc_oCnt.AddObject("lbl_4c_Sombra", "Label")
469:         WITH loc_oCnt.lbl_4c_Sombra
470:             .FontBold      = .T.
471:             .FontName      = "Tahoma"
472:             .FontSize      = 18
473:             .FontUnderline = .F.
474:             .WordWrap      = .T.
475:             .Alignment     = 0
476:             .BackStyle     = 0
477:             .AutoSize      = .F.
478:             .Caption       = THIS.Caption
479:             .Height        = 40
480:             .Left          = 10
481:             .Top           = 18
482:             .Width         = 769
483:             .ForeColor     = RGB(0, 0, 0)
484:             .Visible       = .T.
485:         ENDWITH
486: 
487:         loc_oCnt.AddObject("lbl_4c_Titulo", "Label")
488:         WITH loc_oCnt.lbl_4c_Titulo
489:             .FontBold    = .T.
490:             .FontName    = "Tahoma"
491:             .FontSize    = 18
492:             .WordWrap    = .T.
493:             .Alignment   = 0
494:             .BackStyle   = 0
495:             .AutoSize    = .F.
496:             .Caption     = THIS.Caption
497:             .Height      = 46
498:             .Left        = 10
499:             .Top         = 17
500:             .Width       = 769
501:             .ForeColor   = RGB(255, 255, 255)
502:             .ToolTipText = "T" + CHR(237) + "tulo do Relat" + CHR(243) + "rio"
503:             .Visible     = .T.
504:         ENDWITH

*-- Linhas 514 a 544:
514:     * InicializarForm() apos este metodo.
515:     *====================================================================
516:     PROTECTED PROCEDURE ConfigurarControlesProduto()
517:         THIS.AddObject("lbl_4c_Produto", "Label")
518:         WITH THIS.lbl_4c_Produto
519:             .FontName  = "Tahoma"
520:             .FontSize  = 8
521:             .AutoSize  = .F.
522:             .Alignment = 0
523:             .BackStyle = 0
524:             .Caption   = "Produto : "
525:             .Height    = 15
526:             .Left      = 85
527:             .Top       = 87
528:             .Width     = 50
529:             .ForeColor = RGB(90, 90, 90)
530:             .Visible   = .T.
531:         ENDWITH
532: 
533:         THIS.AddObject("txt_4c_Produto", "TextBox")
534:         WITH THIS.txt_4c_Produto
535:             .FontName          = "Courier New"
536:             .Enabled           = .T.
537:             .Height            = 23
538:             .Left              = 142
539:             .Top               = 83
540:             .Width             = 112
541:             .ReadOnly          = .T.
542:             .Value             = ""
543:             .DisabledBackColor = RGB(255, 255, 255)
544:             .ToolTipText       = "C" + CHR(243) + "digo do Produto"

*-- Linhas 550 a 559:
550:             .FontName          = "Courier New"
551:             .Enabled           = .T.
552:             .Height            = 23
553:             .Left              = 256
554:             .Top               = 83
555:             .Width             = 312
556:             .ReadOnly          = .T.
557:             .Value             = ""
558:             .DisabledBackColor = RGB(255, 255, 255)
559:             .ToolTipText       = "Descri" + CHR(231) + CHR(227) + "o do Produto"

*-- Linhas 567 a 578:
567:     * campos principais). Equivalente ao trecho do Init legado que depende
568:     * do item/operacao corrente:
569:     *
570:     *   .Caption = AllTrim(CrSigCdOpe.Dopes) + ': ' + AllTrim(crTpmMvItn.CPros) + ;
571:     *              ' ' + AllTrim(CrTmpGru.CGrus) + '-' + AllTrim(CrTmpGru.DGrus)
572:     *   ThisForm.cntSombra.lblSombra.Caption = ThisForm.Caption
573:     *   ThisForm.cntSombra.lblTitulo.Caption = ThisForm.Caption
574:     *   ...
575:     *   .Get_Produto.Value   = crTpmMvItn.CPros
576:     *   .Get_Descri??o.Value = crTpmMvItn.DPros
577:     *
578:     * O Caption so e recalculado quando o chamador informou

*-- Linhas 591 a 612:
591:             loc_cCaption = ALLTRIM(THIS.this_cDescOperacao) + ": " + ;
592:                            ALLTRIM(THIS.this_cCPros) + " " + ;
593:                            ALLTRIM(THIS.this_cCGrus) + "-" + ALLTRIM(THIS.this_cDGrus)
594: 
595:             THIS.Caption = loc_cCaption
596:             THIS.cnt_4c_Sombra.lbl_4c_Sombra.Caption = loc_cCaption
597:             THIS.cnt_4c_Sombra.lbl_4c_Titulo.Caption = loc_cCaption
598:         ENDIF
599:     ENDPROC
600: 
601:     *====================================================================
602:     * ConfigurarGrid - Grade de itens (fwGrade -> grd_4c_Dados) com as
603:     * 10 colunas estaticas declaradas no SCX (Tamanho/Cor/Embalagem/
604:     * Qtd.Embalag/Qtde./Embalagem/Qtde./Peso/#/C.Barras) + Shape1. No
605:     * legado o Init() REESCREVE o ColumnCount/ControlSource em runtime
606:     * conforme flags de CrTmpGru (Tams/Cores/Embs/Pesos/Entregas) lidas
607:     * do cursor do form pai - aqui as 10 colunas estaticas permanecem
608:     * fixas e so a Visible/ReadOnly muda conforme esses flags
609:     * (AjustarColunasPorGrupo, Fase 7), para preservar os controles de
610:     * lookup instalados por Column.AddObject na Fase 6 (regra
611:     * "ColumnCount reset destroi AddObject", CLAUDE.md #44/#48). O
612:     * cursor placeholder (this_cCursorGrade) espelha as colunas de

*-- Linhas 629 a 638:
629:         THIS.AddObject("grd_4c_Dados", "Grid")
630:         loc_oGrid = THIS.grd_4c_Dados
631:         WITH loc_oGrid
632:             .Top               = 109
633:             .Left              = 73
634:             .Width             = 755
635:             .Height            = 455
636:             .FontName          = "Verdana"
637:             .FontSize          = 8
638:             .AllowHeaderSizing = .F.

*-- Linhas 656 a 673:
656:             .Column9.ControlSource  = THIS.this_cCursorGrade + ".citens"
657:             .Column10.ControlSource = THIS.this_cCursorGrade + ".codbarras"
658: 
659:             .Column1.Header1.Caption  = "Tamanho"
660:             .Column2.Header1.Caption  = "Cor"
661:             .Column3.Header1.Caption  = "Embalagem"
662:             .Column4.Header1.Caption  = "Qtd. Embalag"
663:             .Column5.Header1.Caption  = "Qtde."
664:             .Column6.Header1.Caption  = "Embalagem"
665:             .Column7.Header1.Caption  = "Qtde."
666:             .Column8.Header1.Caption  = "Peso"
667:             .Column9.Header1.Caption  = "#"
668:             .Column10.Header1.Caption = "C.Barras"
669: 
670:             .Column1.Width  = 60
671:             .Column2.Width  = 60
672:             .Column3.Width  = 70
673:             .Column4.Width  = 70

*-- Linhas 757 a 766:
757: 
758:         THIS.AddObject("shp_4c_Shape1", "Shape")
759:         WITH THIS.shp_4c_Shape1
760:             .Top         = 12
761:             .Left        = 902
762:             .Height      = 32
763:             .Width       = 36
764:             .BackStyle   = 0
765:             .BorderStyle = 0
766:             .BorderColor = RGB(136, 189, 188)

*-- Linhas 873 a 881:
873:     * contrato canonico (regra #37): Show() so quando o Init NAO achou
874:     * match exato, atribuicao SO sob this_lSelecionou. Cancelado (ESC,
875:     * this_lSelecionou = .F.), restaura o valor anterior da celula
876:     * (this_cOldValorCelula) - equivalente a "poColumn.Value = ...
877:     * Thisform.OldValue" do legado.
878:     *====================================================================
879:     PROCEDURE AbrirLookupCelulaSitGrade(par_cPapel, par_oTxt)
880:         LOCAL loc_cTabela, loc_cTitulo, loc_oBusca
881: 

*-- Linhas 1010 a 1019:
1010:             .FontName          = "Tahoma"
1011:             .FontSize          = 8
1012:             .Height            = 23
1013:             .Left              = 498
1014:             .Top               = 568
1015:             .Width             = 72
1016:             .Value             = 0
1017:             .Enabled           = .F.
1018:             .DisabledBackColor = RGB(255, 255, 220)
1019:             .ToolTipText       = "Total de Quantidade"

*-- Linhas 1025 a 1034:
1025:             .FontName          = "Tahoma"
1026:             .FontSize          = 8
1027:             .Height            = 23
1028:             .Left              = 569
1029:             .Top               = 568
1030:             .Width             = 72
1031:             .Value             = 0
1032:             .Enabled           = .F.
1033:             .DisabledBackColor = RGB(255, 255, 220)
1034:             .ToolTipText       = "Total de Peso"

*-- Linhas 1046 a 1094:
1046:     * fChecaAcesso estiverem disponiveis).
1047:     *====================================================================
1048:     PROTECTED PROCEDURE ConfigurarBotoes()
1049:         THIS.AddObject("cmd_4c_Ok", "CommandButton")
1050:         WITH THIS.cmd_4c_Ok
1051:             .Top         = 3
1052:             .Left        = 921
1053:             .Height      = 75
1054:             .Width       = 75
1055:             .FontBold    = .T.
1056:             .FontItalic  = .T.
1057:             .FontName    = "Comic Sans MS"
1058:             .FontSize    = 8
1059:             .Picture     = gc_4c_CaminhoIcones + "cadastro_sair_60.jpg"
1060:             .Cancel      = .T.
1061:             .Caption     = "Encerrar"
1062:             .ToolTipText = "[ESC] Sair"
1063:             .ForeColor   = RGB(90, 90, 90)
1064:             .BackColor   = RGB(255, 255, 255)
1065:             .Themes           = .T.
1066:             .Visible     = .T.
1067:         ENDWITH
1068:         BINDEVENT(THIS.cmd_4c_Ok, "Click", THIS, "BtnOkClick")
1069: 
1070:         THIS.AddObject("cmd_4c_Apaga", "CommandButton")
1071:         WITH THIS.cmd_4c_Apaga
1072:             .Top         = 257
1073:             .Left        = 837
1074:             .Height      = 45
1075:             .Width       = 45
1076:             .FontBold    = .T.
1077:             .FontItalic  = .T.
1078:             .FontName    = "Verdana"
1079:             .FontSize    = 8
1080:             .Picture     = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
1081:             .Caption     = ""
1082:             .ToolTipText = "Apagar Item"
1083:             .ForeColor   = RGB(36, 84, 155)
1084:             .BackColor   = RGB(255, 255, 255)
1085:             .Themes      = .T.
1086:             .DisabledPicture = gc_4c_CaminhoIcones + "cadastro_excluir_26.jpg"
1087:             .Visible     = .T.
1088:         ENDWITH
1089:         BINDEVENT(THIS.cmd_4c_Apaga, "Click", THIS, "BtnApagaClick")
1090:     ENDPROC
1091: 
1092:     *====================================================================
1093:     * AjustarColunasPorGrupo - Mostra/oculta as colunas estaticas da
1094:     * grade (Fase 4) conforme os flags do grande grupo do item (CrTmpGru

*-- Linhas 1146 a 1154:
1146:     ENDPROC
1147: 
1148:     *====================================================================
1149:     * AjustarBotaoApaga - Visible/Enabled de cmd_4c_Apaga, equivalente ao
1150:     * legado:
1151:     *   .Apaga.Visible = (CrSigCdOpe.Confes # 1) And
1152:     *                    InList(Op_Escolha, 'INSERIR', 'ALTERAR')
1153:     *   .Apaga.Enabled = .Apaga.Visible And
1154:     *                    fChecaAcesso(Padl(CrSigCdOpe.nDopes,8,'0'), "CANCITEM")

*-- Linhas 1161 a 1170:
1161:         loc_lVisivel = (THIS.this_nConfes <> 1) AND ;
1162:                        INLIST(THIS.this_cModoAtual, "INSERIR", "ALTERAR")
1163: 
1164:         THIS.cmd_4c_Apaga.Visible = loc_lVisivel
1165:         THIS.cmd_4c_Apaga.Enabled = loc_lVisivel AND ;
1166:             fChecaAcesso(PADL(TRANSFORM(THIS.this_nDopesOperacao), 8, "0"), "CANCITEM")
1167:     ENDPROC
1168: 
1169:     *====================================================================
1170:     * EhLinhaIncompleta - Equivalente ao Thisform.cWhere do legado


### BO (C:\4c\projeto\app\classes\SigOpSitBO.prg):
*====================================================================
* SigOpSitBO.prg
*
* Business Object para discriminacao de item (Tamanho/Cor/Embalagem)
* movimentado em operacoes (SigOpSit - Descricao do Item)
* Tabela: SigMvIts
* Herda de: BusinessBase
*====================================================================

DEFINE CLASS SigOpSitBO AS BusinessBase

    *-- Propriedades da entidade (mapeamento para tabela SigMvIts)
    this_cCidChaves     = ""    && cidchaves char(20) - PK
    this_nCitens        = 0     && citens numeric(4,0)
    this_cEmps          = ""    && emps char(3)
    this_cDopes         = ""    && dopes char(20)
    this_nNumes         = 0     && numes numeric(6,0)
    this_cCpros         = ""    && cpros char(14)
    this_cCodEmbs       = ""    && codembs char(3)
    this_cCodTams       = ""    && codtams char(4)
    this_cCodCors       = ""    && codcors char(4)
    this_nQtds          = 0     && qtds numeric(9,3)
    this_nAQtds         = 0     && aqtds numeric(9,3)
    this_nQtdEmbs       = 0     && qtdembs numeric(5,1)
    this_nAQtdEmbs      = 0     && aqtdembs numeric(5,1)
    this_nQtBaixas      = 0     && qtbaixas numeric(9,3)
    this_nPrEmbs        = 0     && prembs numeric(9,3)
    this_cCodEmbEnts    = ""    && codembents char(3)
    this_nQtdEnts       = 0     && qtdents numeric(9,3)
    this_nCodBarras     = 0     && codbarras numeric(14,0)
    this_nPesos         = 0     && pesos numeric(9,3)
    this_nQtBxProds     = 0     && qtbxprods numeric(9,3)
    this_nQtProds       = 0     && qtprods numeric(9,3)
    this_dDataTrans     = {}    && datatrans datetime NULL
    this_cLocals        = ""    && locals char(10)
    this_nNTrans        = 0     && ntrans numeric(6,0)
    this_nQtReservas    = 0     && qtreservas numeric(9,3)
    this_cEmpDopNums    = ""    && empdopnums char(29)
    this_lChkSubN       = .F.   && chksubn bit
    this_nCompris       = 0     && compris numeric(6,2)
    this_dDtAlts        = {}    && dtalts datetime NULL
    this_cChaveExterna  = ""    && chaveexterna char(33)

    *====================================================================
    * Init - Inicializa Business Object
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.
        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMvIts"
            THIS.this_cCampoChave = "cidchaves"
            loc_lSucesso = .T.
        CATCH TO loException
            MostrarErro(loException, "SigOpSitBO.Init")
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * ObterChavePrimaria - Chave real da tabela (cidchaves, PK fisica)
    *====================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDPROC

    *====================================================================
    * CarregarDoCursor - Carrega do cursor SQL para as propriedades do BO.
    * SEMPRE usa SELECT (par_cAliasCursor) antes de acessar os campos -
    * "campo" fora disso eh sintaxe invalida em VFP9 (regra #9 CLAUDE.md).
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                THIS.this_cCidChaves    = TratarNulo(cidchaves, "")
                THIS.this_nCitens       = TratarNulo(citens, 0)
                THIS.this_cEmps         = TratarNulo(emps, "")
                THIS.this_cDopes        = TratarNulo(dopes, "")
                THIS.this_nNumes        = TratarNulo(numes, 0)
                THIS.this_cCpros        = TratarNulo(cpros, "")
                THIS.this_cCodEmbs      = TratarNulo(codembs, "")
                THIS.this_cCodTams      = TratarNulo(codtams, "")
                THIS.this_cCodCors      = TratarNulo(codcors, "")
                THIS.this_nQtds         = TratarNulo(qtds, 0)
                THIS.this_nAQtds        = TratarNulo(aqtds, 0)
                THIS.this_nQtdEmbs      = TratarNulo(qtdembs, 0)
                THIS.this_nAQtdEmbs     = TratarNulo(aqtdembs, 0)
                THIS.this_nQtBaixas     = TratarNulo(qtbaixas, 0)
                THIS.this_nPrEmbs       = TratarNulo(prembs, 0)
                THIS.this_cCodEmbEnts   = TratarNulo(codembents, "")
                THIS.this_nQtdEnts      = TratarNulo(qtdents, 0)
                THIS.this_nCodBarras    = TratarNulo(codbarras, 0)
                THIS.this_nPesos        = TratarNulo(pesos, 0)
                THIS.this_nQtBxProds    = TratarNulo(qtbxprods, 0)
                THIS.this_nQtProds      = TratarNulo(qtprods, 0)
                THIS.this_dDataTrans    = TratarNulo(datatrans, {})
                THIS.this_cLocals       = TratarNulo(locals, "")
                THIS.this_nNTrans       = TratarNulo(ntrans, 0)
                THIS.this_nQtReservas   = TratarNulo(qtreservas, 0)
                THIS.this_cEmpDopNums   = TratarNulo(empdopnums, "")
                THIS.this_nCompris      = TratarNulo(compris, 0)
                THIS.this_dDtAlts       = TratarNulo(dtalts, {})
                THIS.this_cChaveExterna = TratarNulo(chaveexterna, "")

                IF VARTYPE(chksubn) = "L"
                    THIS.this_lChkSubN = chksubn
                ELSE
                    THIS.this_lChkSubN = (NVL(chksubn, 0) = 1)
                ENDIF

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * BuscarItensMovimento - Carrega as linhas de SigMvIts do item de
    * movimento informado (emps/dopes/numes/citens), equivalente ao Init
    * legado ("Select * From crTpmMvIts Where CItens = crTpmMvItn.CItens",
    * Fase 7). SQLEXEC SEMPRE em cursor temporario (cursor_4c_ItensMovTemp)
    * - o form faz ZAP + APPEND FROM DBF() no cursor_4c_Dados ja ligado ao
    * grid (regra "SQLEXEC sobre alias de grid zera ColumnCount",
    * CLAUDE.md), nunca SQLEXEC direto nele. A lista de colunas do SELECT
    * fica na MESMA ORDEM do CREATE CURSOR de
    * FormSigOpSit.ConfigurarGrid (regra "ordem identica em todos os
    * locais").
    *====================================================================
    PROCEDURE BuscarItensMovimento(par_cEmps, par_cDopes, par_nNumes, par_nCitens)
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_cEmps, loc_cDopes, loc_nNumes, loc_nCitens
        loc_lSucesso = .F.

        TRY
            loc_cEmps   = IIF(VARTYPE(par_cEmps) = "C", par_cEmps, "")
            loc_cDopes  = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, "")
            loc_nNumes  = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, 0)
            loc_nCitens = IIF(VARTYPE(par_nCitens) = "N", par_nCitens, 0)

            loc_cSQL = "SELECT cidchaves, citens, codtams, codcors, codembs, qtdembs, qtds,"
            loc_cSQL = loc_cSQL + " codembents, qtdents, pesos, codbarras FROM SigMvIts WHERE"
            loc_cSQL = loc_cSQL + " emps = "     + EscaparSQL(LEFT(loc_cEmps, 3))
            loc_cSQL = loc_cSQL + " AND dopes = "  + EscaparSQL(LEFT(loc_cDopes, 20))
            loc_cSQL = loc_cSQL + " AND numes = "  + FormatarNumeroSQL(loc_nNumes, 0)
            loc_cSQL = loc_cSQL + " AND citens = " + FormatarNumeroSQL(loc_nCitens, 0)
            loc_cSQL = loc_cSQL + " ORDER BY cidchaves"

            IF USED("cursor_4c_ItensMovTemp")
                USE IN cursor_4c_ItensMovTemp
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_ItensMovTemp")

            IF loc_nResultado < 0
                MsgErro("Erro ao buscar itens do movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.BuscarItensMovimento")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Insere novo registro em SigMvIts (PROTECTED, chamado por
    * BusinessBase.Salvar() quando this_lNovoRegistro = .T.). cidchaves eh
    * a PK real da tabela - NUNCA string vazia, senao o 2o registro colide
    * no indice unico (regra #22 CLAUDE.md). empdopnums eh chave POSICIONAL
    * (Emps char(3) + Dopes char(20) + Str(Numes,6) = 29) - NUNCA ALLTRIM
    * nas partes internas, o padding faz parte da chave (regra #42).
    *====================================================================
    PROTECTED PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_cCidchaves, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            loc_cCidchaves = LEFT(fUniqueIds(), 20)
            THIS.this_cCidChaves  = loc_cCidchaves
            THIS.this_cEmpDopNums = PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cDopes, 20) + STR(THIS.this_nNumes, 6)

            loc_cSQL = "INSERT INTO SigMvIts ("
            loc_cSQL = loc_cSQL + "cidchaves, citens, emps, dopes, numes, cpros, codembs, codtams,"
            loc_cSQL = loc_cSQL + "codcors, qtds, aqtds, qtdembs, aqtdembs, qtbaixas, prembs, codembents,"
            loc_cSQL = loc_cSQL + "qtdents, codbarras, pesos, qtbxprods, qtprods, datatrans, locals, ntrans,"
            loc_cSQL = loc_cSQL + "qtreservas, empdopnums, chksubn, compris, dtalts, chaveexterna"
            loc_cSQL = loc_cSQL + ") VALUES ("
            loc_cSQL = loc_cSQL + EscaparSQL(loc_cCidchaves) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nCitens, 0) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cEmps, 3)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cDopes, 20)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nNumes, 0) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCpros, 14)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodEmbs, 3)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodTams, 4)) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodCors, 4)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nAQtds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nAQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtBaixas, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nPrEmbs, 3) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cCodEmbEnts, 3)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtdEnts, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nCodBarras, 0) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nPesos, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtBxProds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtProds, 3) + ","
            loc_cSQL = loc_cSQL + FormatarDataSQL(THIS.this_dDataTrans) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nNTrans, 0) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nQtReservas, 3) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cEmpDopNums, 29)) + ","
            loc_cSQL = loc_cSQL + IIF(THIS.this_lChkSubN, 1, 0) + ","
            loc_cSQL = loc_cSQL + FormatarNumeroSQL(THIS.this_nCompris, 2) + ","
            loc_cSQL = loc_cSQL + FormatarDataSQL(THIS.this_dDtAlts) + ","
            loc_cSQL = loc_cSQL + EscaparSQL(LEFT(THIS.this_cChaveExterna, 33)) + ")"

            IF USED("cursor_4c_Insert")
                USE IN cursor_4c_Insert
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Insert")

            IF loc_nResultado < 0
                MsgErro("Erro ao inserir item do movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                THIS.RegistrarAuditoria("INSERT")
                IF USED("cursor_4c_Insert")
                    USE IN cursor_4c_Insert
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza registro existente em SigMvIts (WHERE cidchaves,
    * PK fisica real da tabela - regra #22 CLAUDE.md).
    *====================================================================
    PROTECTED PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso
        loc_lSucesso = .F.

        TRY
            THIS.this_cEmpDopNums = PADR(THIS.this_cEmps, 3) + PADR(THIS.this_cDopes, 20) + STR(THIS.this_nNumes, 6)

            loc_cSQL = "UPDATE SigMvIts SET"
            loc_cSQL = loc_cSQL + " citens = "     + FormatarNumeroSQL(THIS.this_nCitens, 0) + ","
            loc_cSQL = loc_cSQL + " emps = "       + EscaparSQL(LEFT(THIS.this_cEmps, 3)) + ","
            loc_cSQL = loc_cSQL + " dopes = "      + EscaparSQL(LEFT(THIS.this_cDopes, 20)) + ","
            loc_cSQL = loc_cSQL + " numes = "      + FormatarNumeroSQL(THIS.this_nNumes, 0) + ","
            loc_cSQL = loc_cSQL + " cpros = "      + EscaparSQL(LEFT(THIS.this_cCpros, 14)) + ","
            loc_cSQL = loc_cSQL + " codembs = "    + EscaparSQL(LEFT(THIS.this_cCodEmbs, 3)) + ","
            loc_cSQL = loc_cSQL + " codtams = "    + EscaparSQL(LEFT(THIS.this_cCodTams, 4)) + ","
            loc_cSQL = loc_cSQL + " codcors = "    + EscaparSQL(LEFT(THIS.this_cCodCors, 4)) + ","
            loc_cSQL = loc_cSQL + " qtds = "       + FormatarNumeroSQL(THIS.this_nQtds, 3) + ","
            loc_cSQL = loc_cSQL + " aqtds = "      + FormatarNumeroSQL(THIS.this_nAQtds, 3) + ","
            loc_cSQL = loc_cSQL + " qtdembs = "    + FormatarNumeroSQL(THIS.this_nQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + " aqtdembs = "   + FormatarNumeroSQL(THIS.this_nAQtdEmbs, 1) + ","
            loc_cSQL = loc_cSQL + " qtbaixas = "   + FormatarNumeroSQL(THIS.this_nQtBaixas, 3) + ","
            loc_cSQL = loc_cSQL + " prembs = "     + FormatarNumeroSQL(THIS.this_nPrEmbs, 3) + ","
            loc_cSQL = loc_cSQL + " codembents = " + EscaparSQL(LEFT(THIS.this_cCodEmbEnts, 3)) + ","
            loc_cSQL = loc_cSQL + " qtdents = "    + FormatarNumeroSQL(THIS.this_nQtdEnts, 3) + ","
            loc_cSQL = loc_cSQL + " codbarras = "  + FormatarNumeroSQL(THIS.this_nCodBarras, 0) + ","
            loc_cSQL = loc_cSQL + " pesos = "      + FormatarNumeroSQL(THIS.this_nPesos, 3) + ","
            loc_cSQL = loc_cSQL + " qtbxprods = "  + FormatarNumeroSQL(THIS.this_nQtBxProds, 3) + ","
            loc_cSQL = loc_cSQL + " qtprods = "    + FormatarNumeroSQL(THIS.this_nQtProds, 3) + ","
            loc_cSQL = loc_cSQL + " datatrans = "  + FormatarDataSQL(THIS.this_dDataTrans) + ","
            loc_cSQL = loc_cSQL + " locals = "     + EscaparSQL(LEFT(THIS.this_cLocals, 10)) + ","
            loc_cSQL = loc_cSQL + " ntrans = "     + FormatarNumeroSQL(THIS.this_nNTrans, 0) + ","
            loc_cSQL = loc_cSQL + " qtreservas = " + FormatarNumeroSQL(THIS.this_nQtReservas, 3) + ","
            loc_cSQL = loc_cSQL + " empdopnums = " + EscaparSQL(LEFT(THIS.this_cEmpDopNums, 29)) + ","
            loc_cSQL = loc_cSQL + " chksubn = "    + IIF(THIS.this_lChkSubN, 1, 0) + ","
            loc_cSQL = loc_cSQL + " compris = "    + FormatarNumeroSQL(THIS.this_nCompris, 2) + ","
            loc_cSQL = loc_cSQL + " dtalts = "     + FormatarDataSQL(THIS.this_dDtAlts) + ","
            loc_cSQL = loc_cSQL + " chaveexterna = " + EscaparSQL(LEFT(THIS.this_cChaveExterna, 33))
            loc_cSQL = loc_cSQL + " WHERE cidchaves = " + EscaparSQL(THIS.this_cCidChaves)

            IF USED("cursor_4c_Update")
                USE IN cursor_4c_Update
            ENDIF

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Update")

            IF loc_nResultado < 0
                MsgErro("Erro ao atualizar item do movimento:" + CHR(13) + CapturarErroSQL(), "Erro SQL")
            ELSE
                THIS.RegistrarAuditoria("UPDATE")
                IF USED("cursor_4c_Update")
                    USE IN cursor_4c_Update
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loException
            MsgErro(loException.Message, "Erro em SigOpSitBO.Atualizar")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

