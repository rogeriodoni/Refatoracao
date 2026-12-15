# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (8)
- [CONTAINER-VISIVEL] TornarControlesVisiveis() NAO filtra containers ocultos: CNT_4C_SOMBRA. Estes containers tem Visible=.F. mas serao forcados a Visible=.T. pelo metodo recursivo.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterPeriodoFiltros()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ExisteValorDistinto()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.AbrirListaDistinta()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterCampoConta()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [LAYOUT-POSITION] Controle 'Label3' (parent: SIGCNTIT.cntLegenda): Top original=5 vs migrado 'lbl_4c_Label3' Top=194 (diff=189px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label3' (parent: SIGCNTIT.cntLegenda): Left original=6 vs migrado 'lbl_4c_Label3' Left=160 (diff=154px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGCNTIT): Top original=77 vs migrado 'lbl_4c_Label10' Top=169 (diff=92px, tolerancia=30px)

## INSTRUCOES DE CORRECAO
### Foco deste pass: CORRECOES FUNCIONAIS
- [CONTAINER-VISIVEL] TornarControlesVisiveis nao filtra containers ocultos (Visible=.F.). Adicionar INLIST
- [BUSCA-CURSOR] FormBuscaAuxiliar sem this_cCursorDestino no Modo 2
- [OPTIONGROUP-LEFT] Buttons sobrepostos - definir .Left, .Top, .AutoSize em CADA Button
- [CARGA-DADOS] Validar* sem chamada de carga / OptionGroup sem InteractiveChange
- [BINDEVENT-PARAMS] Handler sem LPARAMETERS (AfterRowColChange(par_nColIndex), KeyPress(par_nKeyCode, par_nShift))
- [STUB-MSGAVISO] Btn*Click com MsgAviso placeholder ao inves de logica real
- [LOSTFOCUS-SEM-GUARDIA] Handler abre busca sem verificar se valor mudou
- [INIT-DUPLICADO] Init() chama DODEFAULT() + InicializarForm() (duplicado)
- [METODO-INEXISTENTE] THIS.Metodo() chamado mas nao definido no Form. LLM pode ter inventado. IMPLEMENTAR ou REMOVER.

## REGRAS OBRIGATORIAS
- Corrigir APENAS os problemas listados, NAO alterar logica de negocio
- NAO remover campos, funcionalidades ou lookups
- **PROIBIDO alterar propriedades visuais** (Width, Height, Top, Left, BackColor, ForeColor, FontName, FontSize) EXCETO se o problema eh especificamente de ALINHAMENTO
- NUNCA juntar linhas com `;` numa linha unica
- Usar Write tool para salvar os arquivos corrigidos nos mesmos caminhos


## CODIGO ATUAL DOS ARQUIVOS

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigCnTit.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1861 linhas total):

*-- Linhas 41 a 169:
41:     this_oBusinessObject = .NULL.
42: 
43:     *-- Guarda de reentrancia unica para os lookups de filtro (CLAUDE.md
44:     *-- regra #47): FormBuscaAuxiliar eh modal e rouba o foco, redisparando o
45:     *-- LostFocus do campo que o abriu; como o modal bloqueia o resto da
46:     *-- aplicacao, uma unica flag compartilhada basta (nao ha concorrencia
47:     *-- entre campos diferentes).
48:     this_lEmLookupFiltro = .F.
49: 
50:     *-- Cache do ultimo valor JA validado pelos LostFocus de Grupo/Conta/
51:     *-- DConta - evita reabrir o picker quando o foco sai e volta sem o
52:     *-- usuario alterar o texto (LostFocus dispara sempre; o Valid do legado
53:     *-- so revalida quando o valor MUDA).
54:     this_cUltimoValidarGrupoLostFocusValidado  = ""
55:     this_cUltimoValidarContaLostFocusValidado  = ""
56:     this_cUltimoValidarDContaLostFocusValidado = ""
57: 
58:     *-- Cache do caso identificado pela ultima GradeAfterRowColChange (0..6,
59:     *-- ver SigCnTitBO.ObterCasoMovimento), reusado por BtnMovimentoClick para
60:     *-- nao reconsultar o SQL Server a cada clique.
61:     this_nCasoMovimento = 0
62: 
63:     *==========================================================================
64:     * Init - define Caption com CHR() antes de delegar ao FormBase
65:     *==========================================================================
66:     PROCEDURE Init()
67:         THIS.Caption = "Pesquisa global de t" + CHR(237) + "tulos"
68:         RETURN DODEFAULT()
69:     ENDPROC
70: 
71:     *==========================================================================
72:     * InicializarForm - cria o Business Object e monta a estrutura visual
73:     *==========================================================================
74:     PROTECTED PROCEDURE InicializarForm()
75:         LOCAL loc_lSucesso, loc_oErro
76:         loc_lSucesso = .F.
77: 
78:         TRY
79:             THIS.this_oBusinessObject = CREATEOBJECT("SigCnTitBO")
80:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
81:                 MsgErro("Erro ao criar objeto de neg" + CHR(243) + "cio SigCnTitBO.", ;
82:                         "Erro em InicializarForm")
83:                 loc_lSucesso = .F.
84:             ELSE
85:                 THIS.ConfigurarPageFrame()
86:                 THIS.TornarControlesVisiveis(THIS)
87:                 loc_lSucesso = .T.
88:             ENDIF
89:         CATCH TO loc_oErro
90:             MsgErro(loc_oErro.Message + CHR(13) + ;
91:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
92:                     "Procedure: " + loc_oErro.Procedure, ;
93:                     "Erro em InicializarForm")
94:         ENDTRY
95: 
96:         RETURN loc_lSucesso
97:     ENDPROC
98: 
99:     *==========================================================================
100:     * ConfigurarPageFrame - orquestra a montagem visual do form OPERACIONAL.
101:     * SIGCNTIT eh de layout FLAT: o SCX legado nao tem PageFrame, entao nao ha
102:     * pagina de Lista nem de Dados do padrao CRUD - a tela inteira eh faixa de
103:     * cabecalho + filtros + grade de titulos + botoes de acao.
104:     *
105:     * ORDEM OBRIGATORIA: a faixa do cabecalho ocupa Top = 0..80 e os botoes de
106:     * acao ficam em Top = 1..78, DENTRO dessa area. Os botoes tem de ser
107:     * criados DEPOIS da faixa para desenhar POR CIMA dela (CLAUDE.md regra
108:     * #11); invertido, o cabecalho cobre Processar/Movimento/Impressao/Excel/
109:     * Sair. A grade (Top = 227) nao disputa area com nenhum dos dois.
110:     *
111:     * Os FILTROS entram entre a faixa e os botoes: o lbl_4c_Label1
112:     * (" Filtros ") eh opaco e invade 3px da faixa, logo precisa vir DEPOIS
113:     * dela; e os shapes decorativos (shp_4c_Shape1/Shape2), que cruzam a area
114:     * do cmg_4c_Saida, precisam vir ANTES dos botoes para nao ficar na frente
115:     * deles. Ver o cabecalho de ConfigurarPaginaDados.
116:     *==========================================================================
117:     PROTECTED PROCEDURE ConfigurarPageFrame()
118:         THIS.ConfigurarCabecalho()
119:         THIS.ConfigurarPaginaDados()
120:         THIS.ConfigurarBotoesAcao()
121:         THIS.ConfigurarPaginaLista()
122:         THIS.AplicarOrdemTabulacao()
123:     ENDPROC
124: 
125:     *==========================================================================
126:     * ConfigurarCabecalho - cria a faixa escura superior (cntSombra do legado)
127:     * com os labels de sombra/titulo, conforme mapeamento.json
128:     *==========================================================================
129:     PROTECTED PROCEDURE ConfigurarCabecalho()
130:         LOCAL loc_oCab
131: 
132:         THIS.AddObject("cnt_4c_Sombra", "Container")
133:         loc_oCab = THIS.cnt_4c_Sombra
134:         WITH loc_oCab
135:             .Top         = 0
136:             .Left        = 0
137:             .Width       = THIS.Width
138:             .Height      = 80
139:             .BackColor   = RGB(100,100,100)
140:             .BackStyle   = 1
141:             .BorderWidth = 0
142:         ENDWITH
143: 
144:         loc_oCab.AddObject("lbl_4c_LblSombra", "Label")
145:         WITH loc_oCab.lbl_4c_LblSombra
146:             .AutoSize  = .F.
147:             .Width     = loc_oCab.Width - 20
148:             .Height    = 40
149:             .Top       = 25
150:             .Left      = 10
151:             .FontName  = "Tahoma"
152:             .FontSize  = 16
153:             .FontBold  = .T.
154:             .Alignment = 0
155:             .BackStyle = 0
156:             .WordWrap  = .T.
157:             .ForeColor = RGB(0,0,0)
158:             .Caption   = THIS.Caption
159:         ENDWITH
160: 
161:         loc_oCab.AddObject("lbl_4c_LblTitulo", "Label")
162:         WITH loc_oCab.lbl_4c_LblTitulo
163:             .AutoSize  = .F.
164:             .Width     = loc_oCab.Width - 20
165:             .Height    = 46
166:             .Top       = 24
167:             .Left      = 10
168:             .FontName  = "Tahoma"
169:             .FontSize  = 16

*-- Linhas 192 a 254:
192:     *      ja no legado) e cruzam a area do cmg_4c_Saida e da faixa; criados
193:     *      ANTES dos botoes, o botao fica na frente e nenhum clique eh
194:     *      interceptado.
195:     *   2. cnt_4c_Legenda e lbl_4c_Label1 - lbl_4c_Label1 (" Filtros ") eh
196:     *      OPACO branco e ocupa Top 77..93, isto eh, invade 3px da faixa do
197:     *      cabecalho; tem de ser criado DEPOIS de cnt_4c_Sombra (CLAUDE.md
198:     *      regra #11) para pintar sobre ela, e DEPOIS de shp_4c_Shape3 para
199:     *      "abrir" a moldura do grupo, exatamente como no legado.
200:     *   3. Cada label ANTES do campo que ele rotula - a caixa do label eh
201:     *      transparente (BackStyle = 0) e pode sobrar sobre o campo; criado
202:     *      antes, o campo desenha por cima e continua clicavel (regra #23).
203:     *
204:     * Fonte: o SCX declara FontName/FontSize explicitos na maioria dos
205:     * controles; onde declara so o FontName (os 4 labels da legenda) vale o
206:     * FontSize 9 default do VFP9 - confirmado pelo getConta, que declara
207:     * FontSize = 9 explicito e fica na MESMA linha dos campos que o omitem.
208:     *
209:     * AutoSize: os labels que o dump declara com AutoSize = .T. sao migrados
210:     * com AutoSize = .F. + Width/Height do dump, porque AutoSize eh NO-OP em
211:     * Label criado por AddObject (regra #23) - com ele a Width ficaria nos 100
212:     * do default e, com WordWrap, a Height seria descartada.
213:     *==========================================================================
214:     PROTECTED PROCEDURE ConfigurarPaginaDados()
215:         LOCAL loc_oLeg, loc_nPeriodo, loc_cUsuario
216: 
217:         *----------------------------------------------------------------------
218:         * 1. Shapes (legado Shape3 / Shape2 / Shape1)
219:         *----------------------------------------------------------------------
220: 
221:         *-- Shape3: moldura do grupo "Filtros". Unico shape visivel: o dump
222:         *-- declara so BackStyle = 0, entao ficam os defaults BorderStyle = 1 e
223:         *-- BorderColor preto - a borda de 1px em volta dos filtros.
224:         THIS.AddObject("shp_4c_Shape3", "Shape")
225:         WITH THIS.shp_4c_Shape3
226:             .Top       = 83
227:             .Left      = 144
228:             .Width     = 552
229:             .Height    = 139
230:             .BackStyle = 0
231:         ENDWITH
232: 
233:         *-- Shape2 e Shape1: BorderStyle = 0 + BackStyle = 0, ou seja sem
234:         *-- borda e sem preenchimento - invisiveis ja no legado (residuo de
235:         *-- layout). Transcritos por fidelidade; o BorderColor fica declarado
236:         *-- como no dump, mesmo sem efeito com BorderStyle = 0.
237:         *-- Shape NAO tem ForeColor (CLAUDE.md regra #33), e o ZOrderSet que
238:         *-- aparece no dump eh bookkeeping do Form Designer - nao existe em
239:         *-- runtime e nao se transcreve.
240:         THIS.AddObject("shp_4c_Shape2", "Shape")
241:         WITH THIS.shp_4c_Shape2
242:             .Top         = -5
243:             .Left        = 703
244:             .Width       = 29
245:             .Height      = 41
246:             .BackStyle   = 0
247:             .BorderStyle = 0
248:             .BorderColor = RGB(136, 189, 188)
249:         ENDWITH
250: 
251:         THIS.AddObject("shp_4c_Shape1", "Shape")
252:         WITH THIS.shp_4c_Shape1
253:             .Top         = 20
254:             .Left        = 1056

*-- Linhas 462 a 505:
462:         *    Os dois tem Visible = .F. no SCX e o Valid do txtEmissor esta
463:         *    inteiro comentado (*!*) no dump: o filtro foi aposentado e o
464:         *    metodo atualizagrade NAO le este campo. Migrados por fidelidade
465:         *    (PILAR 1) e mantidos ocultos - TornarControlesVisiveis tem de
466:         *    pula-los, senao o Visible = .T. generico RESSUSCITA um filtro que
467:         *    o legado esconde.
468:         *----------------------------------------------------------------------
469:         THIS.AddObject("lbl_4c_Label2", "Label")
470:         WITH THIS.lbl_4c_Label2
471:             .AutoSize   = .F.
472:             .Top        = 94
473:             .Left       = 468
474:             .Width      = 48
475:             .Height     = 15
476:             .FontName   = "Tahoma"
477:             .FontSize   = 8
478:             .FontItalic = .F.
479:             .Alignment  = 0
480:             .BackStyle  = 0
481:             .ForeColor  = RGB(90, 90, 90)
482:             .Caption    = "Emissor : "
483:             .Visible    = .F.
484:         ENDWITH
485: 
486:         THIS.AddObject("txt_4c_TxtEmissor", "TextBox")
487:         WITH THIS.txt_4c_TxtEmissor
488:             .Top           = 90
489:             .Left          = 520
490:             .Width         = 151
491:             .Height        = 23
492:             .FontName      = "Tahoma"
493:             .FontSize      = 8
494:             .MaxLength     = 10
495:             .SpecialEffect = 1
496:             .ForeColor     = RGB(0, 0, 0)
497:             .Value         = ""
498:             .Visible       = .F.
499:         ENDWITH
500: 
501:         *----------------------------------------------------------------------
502:         * 5. Filtro ORIGINADOR (legado Label7 / txtUsuario)
503:         *
504:         *    Alimenta "a.usualts = COALESCE(NULLIF(?lcUsuario,''),a.usualts)"
505:         *    na query do BO (this_cUsuario). Default do Init legado:

*-- Linhas 545 a 668:
545: 
546:         *-- Lookup do Originador: o legado valida contra a lista de usuarios
547:         *-- cadastrados ao SAIR do campo (Valid), nunca por tecla (regra #47).
548:         BINDEVENT(THIS.txt_4c_TxtUsuario, "LostFocus", THIS, "ValidarUsuarioLostFocus")
549: 
550:         *----------------------------------------------------------------------
551:         * 6. Filtro RESPONSAVEL (legado Label8 / txtUsuResp)
552:         *
553:         *    Alimenta "a.rcontas = COALESCE(NULLIF(?lcResp,''),a.rcontas)" na
554:         *    query do BO (this_cResponsavel). O Valid do legado faz
555:         *    "Select Distinct resp From crSigCdVca Into Cursor Selecao" -
556:         *    SigCdVca.Resp char(20) eh o responsavel pelo titulo.
557:         *----------------------------------------------------------------------
558:         THIS.AddObject("lbl_4c_Label8", "Label")
559:         WITH THIS.lbl_4c_Label8
560:             .AutoSize   = .F.
561:             .Top        = 145
562:             .Left       = 178
563:             .Width      = 73
564:             .Height     = 15
565:             .FontName   = "Tahoma"
566:             .FontSize   = 8
567:             .FontItalic = .F.
568:             .Alignment  = 0
569:             .BackStyle  = 0
570:             .ForeColor  = RGB(90, 90, 90)
571:             .Caption    = "Respons" + CHR(225) + "vel : "
572:         ENDWITH
573: 
574:         THIS.AddObject("txt_4c_TxtUsuResp", "TextBox")
575:         WITH THIS.txt_4c_TxtUsuResp
576:             .Top           = 140
577:             .Left          = 256
578:             .Width         = 96
579:             .Height        = 23
580:             .FontName      = "Tahoma"
581:             .FontSize      = 8
582:             .MaxLength     = 20
583:             .SpecialEffect = 1
584:             .ForeColor     = RGB(0, 0, 0)
585:             .Value         = ""
586:             .ToolTipText   = "Respons" + CHR(225) + "vel pelo t" + CHR(237) + "tulo"
587:         ENDWITH
588:         BINDEVENT(THIS.txt_4c_TxtUsuResp, "LostFocus", THIS, "ValidarUsuRespLostFocus")
589: 
590:         *----------------------------------------------------------------------
591:         * 7. Filtro DEPARTAMENTO (legado Label10 / txtDptResp)
592:         *
593:         *    Alimenta "a.bcontas = COALESCE(NULLIF(?lcDptResp,''),a.bcontas)"
594:         *    na query do BO (this_cDepartamento). O Valid do legado faz
595:         *    "Select Distinct Deptos From crSigCdUsu Into Cursor Selecao" -
596:         *    SigCdUsu.Deptos char(10).
597:         *----------------------------------------------------------------------
598:         THIS.AddObject("lbl_4c_Label10", "Label")
599:         WITH THIS.lbl_4c_Label10
600:             .AutoSize   = .F.
601:             .Top        = 169
602:             .Left       = 170
603:             .Width      = 81
604:             .Height     = 15
605:             .FontName   = "Tahoma"
606:             .FontSize   = 8
607:             .FontItalic = .F.
608:             .Alignment  = 0
609:             .BackStyle  = 0
610:             .ForeColor  = RGB(90, 90, 90)
611:             .Caption    = "Departamento : "
612:         ENDWITH
613: 
614:         THIS.AddObject("txt_4c_TxtDptResp", "TextBox")
615:         WITH THIS.txt_4c_TxtDptResp
616:             .Top           = 165
617:             .Left          = 256
618:             .Width         = 96
619:             .Height        = 23
620:             .FontName      = "Tahoma"
621:             .FontSize      = 8
622:             .MaxLength     = 10
623:             .SpecialEffect = 1
624:             .ForeColor     = RGB(0, 0, 0)
625:             .Value         = ""
626:             .ToolTipText   = "Departamento respons" + CHR(225) + "vel pelo t" + CHR(237) + "tulo"
627:         ENDWITH
628:         BINDEVENT(THIS.txt_4c_TxtDptResp, "LostFocus", THIS, "ValidarDptRespLostFocus")
629: 
630:         *----------------------------------------------------------------------
631:         * 8. Filtro CENTRO DE CUSTO (legado Label3 / getGrupo / getConta /
632:         *    getDConta / Get_class3)
633:         *
634:         *    Grupo (SigCdGcr.Codigos/Descrs) e Conta (SigCdCli.Iclis/Rclis,
635:         *    ligada a SigCdGcr por SigCdCli.Grupos) sao DUAS tabelas, nao uma
636:         *    so - confirmado em Framework\sigacess.PRG (fAcessoContab le
637:         *    SigCdGcr; fAcessoContas le SigCdCli) e no proprio
638:         *    SigCnTitBO.MontarSqlTitulos (scontas/sGrupos/contems/grupems sao
639:         *    colunas de SigMvCpv/SigMvCcr, nao de SigCdGcr/SigCdCli).
640:         *
641:         *    getConta e getDConta sao um PAR com ControlSource compartilhado
642:         *    (o legado resolve um a partir do outro via fAcessoContas) -
643:         *    resolvidos aqui nos handlers de LostFocus de cada campo.
644:         *
645:         *    Get_class3 (1o digito da classe, usado so para agilizar a
646:         *    pesquisa) tem When = Return .F. no legado - o campo NUNCA recebe
647:         *    foco, e por isso nasce com Enabled = .F. e so exibe o valor
648:         *    default de THIS.this_oBusinessObject.this_nDigitoClasse.
649:         *----------------------------------------------------------------------
650:         THIS.AddObject("lbl_4c_Label3", "Label")
651:         WITH THIS.lbl_4c_Label3
652:             .AutoSize   = .F.
653:             .Top        = 194
654:             .Left       = 160
655:             .Width      = 91
656:             .Height     = 15
657:             .FontName   = "Tahoma"
658:             .FontSize   = 8
659:             .FontItalic = .F.
660:             .Alignment  = 0
661:             .BackStyle  = 0
662:             .ForeColor  = RGB(90, 90, 90)
663:             .Caption    = "Centro de Custo : "
664:         ENDWITH
665: 
666:         THIS.AddObject("txt_4c_Grupo", "TextBox")
667:         WITH THIS.txt_4c_Grupo
668:             .Top           = 191

*-- Linhas 677 a 753:
677:             .Value         = ""
678:             .ToolTipText   = "Grupo da conta"
679:         ENDWITH
680:         BINDEVENT(THIS.txt_4c_Grupo, "LostFocus", THIS, "ValidarGrupoLostFocus")
681: 
682:         THIS.AddObject("txt_4c_Conta", "TextBox")
683:         WITH THIS.txt_4c_Conta
684:             .Top           = 191
685:             .Left          = 338
686:             .Width         = 80
687:             .Height        = 23
688:             .FontName      = "Tahoma"
689:             .FontSize      = 8
690:             .MaxLength     = 10
691:             .SpecialEffect = 1
692:             .ForeColor     = RGB(0, 0, 0)
693:             .Value         = ""
694:             .ToolTipText   = "Conta (emitente do t" + CHR(237) + "tulo)"
695:         ENDWITH
696:         BINDEVENT(THIS.txt_4c_Conta, "LostFocus", THIS, "ValidarContaLostFocus")
697: 
698:         THIS.AddObject("txt_4c_DConta", "TextBox")
699:         WITH THIS.txt_4c_DConta
700:             .Top           = 191
701:             .Left          = 420
702:             .Width         = 228
703:             .Height        = 23
704:             .FontName      = "Tahoma"
705:             .FontSize      = 8
706:             .MaxLength     = 50
707:             .SpecialEffect = 1
708:             .ForeColor     = RGB(0, 0, 0)
709:             .Value         = ""
710:             .Enabled       = .T.
711:             .ToolTipText   = "Descri" + CHR(231) + CHR(227) + "o da conta"
712:         ENDWITH
713:         BINDEVENT(THIS.txt_4c_DConta, "LostFocus", THIS, "ValidarDContaLostFocus")
714: 
715:         THIS.AddObject("txt_4c_Class3", "TextBox")
716:         WITH THIS.txt_4c_Class3
717:             .Top           = 191
718:             .Left          = 650
719:             .Width         = 27
720:             .Height        = 23
721:             .FontName      = "Tahoma"
722:             .FontSize      = 8
723:             .MaxLength     = 1
724:             .SpecialEffect = 1
725:             .ForeColor     = RGB(0, 0, 0)
726:             .Enabled       = .F.
727:             .Value         = TRANSFORM(IIF(VARTYPE(THIS.this_oBusinessObject) = "O", ;
728:                 THIS.this_oBusinessObject.this_nDigitoClasse, 5))
729:             .ToolTipText   = "D" + CHR(237) + "gito da classe (somente leitura)"
730:         ENDWITH
731:     ENDPROC
732: 
733:     *==========================================================================
734:     * ObterPeriodoFiltros - numero de dias que o legado soma/subtrai da data
735:     * corrente para montar o periodo inicial de vencimento:
736:     *
737:     *     Thisform.Dt_inicial.Value = Ttod(pData) - goSistema.PerFiltros
738:     *     Thisform.Dt_Final.Value   = Ttod(pData) + goSistema.PerFiltros
739:     *
740:     * DIVERGENCIA DOCUMENTADA: a property PerFiltros do goSistema legado nao
741:     * foi portada para o go_4c_Sistema (start\config.prg) e nao ha coluna
742:     * equivalente no schema, entao nao existe de onde ler o valor configurado.
743:     * Enquanto ela nao existir vale o fallback de 30 dias - os dois campos sao
744:     * editaveis e o filtro so eh aplicado no Processar, logo o impacto eh o
745:     * periodo que a tela SUGERE ao abrir, nunca o resultado da consulta.
746:     * Assim que PerFiltros for acrescentado ao go_4c_Sistema, este metodo passa
747:     * a usa-lo sem precisar de alteracao.
748:     *
749:     * A leitura eh guardada por PEMSTATUS porque ler property ausente de um
750:     * objeto Empty estoura "Property PERFILTROS is not found" em runtime.
751:     *
752:     * Tambem ha divergencia de FONTE da data: o legado usa a data do SERVIDOR
753:     * (podatamgr.GetDatetime()) e aqui vale DATE() (data da estacao), porque

*-- Linhas 805 a 1197:
805:     *==========================================================================
806:     * AbrirListaDistinta - equivalente ao fwbuscasel do legado: monta
807:     * "Select Distinct <campo> From <tabela>" num cursor temporario e exibe o
808:     * FormBuscaAuxiliar no modo "cursor ja populado" (API manual, sem segunda
809:     * consulta - CLAUDE.md regra #37/#166). Devolve o valor escolhido, ou ""
810:     * se o usuario cancelou.
811:     *==========================================================================
812:     PROTECTED FUNCTION AbrirListaDistinta(par_cTabela, par_cCampo, par_cWhereExtra, par_cTitulo)
813:         LOCAL loc_cTemp, loc_cSQL, loc_oBusca, loc_cResultado
814: 
815:         loc_cResultado = ""
816:         loc_cTemp      = "cursor_4c_TitListaTemp"
817: 
818:         IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
819:             RETURN loc_cResultado
820:         ENDIF
821: 
822:         IF USED(loc_cTemp)
823:             USE IN (loc_cTemp)
824:         ENDIF
825: 
826:         loc_cSQL = "SELECT DISTINCT " + par_cCampo + " FROM " + par_cTabela + ;
827:             " WHERE " + par_cCampo + " <> " + EscaparSQL("") + ;
828:             IIF(VARTYPE(par_cWhereExtra) = "C" AND !EMPTY(par_cWhereExtra), ;
829:                 " AND " + par_cWhereExtra, "") + ;
830:             " ORDER BY " + par_cCampo
831: 
832:         IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) > 0 AND USED(loc_cTemp) AND RECCOUNT(loc_cTemp) > 0
833:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
834:             loc_oBusca.this_cCursorDestino  = loc_cTemp
835:             loc_oBusca.this_cCampoCodigo    = par_cCampo
836:             loc_oBusca.this_cCampoDescricao = par_cCampo
837:             loc_oBusca.this_cTitulo         = par_cTitulo
838:             loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = par_cTitulo
839:             loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = par_cTitulo
840:             loc_oBusca.mAddColuna(par_cCampo, "", par_cCampo)
841: 
842:             IF loc_oBusca.Mostrar()
843:                 loc_cResultado = loc_oBusca.cCodigoSelecionado
844:             ENDIF
845:             loc_oBusca.Release()
846:         ENDIF
847: 
848:         IF USED(loc_cTemp)
849:             USE IN (loc_cTemp)
850:         ENDIF
851: 
852:         RETURN loc_cResultado
853:     ENDFUNC
854: 
855:     *==========================================================================
856:     * ValidarUsuarioLostFocus - filtro Originador (txtUsuario do legado).
857:     * Equivalente ao Valid: confere o valor digitado contra SigCdUsu.Usuarios
858:     * e, nao achando, abre a lista de usuarios distintos.
859:     *==========================================================================
860:     PROTECTED PROCEDURE ValidarUsuarioLostFocus()
861:         LOCAL loc_cValor, loc_cEscolhido
862: 
863:         IF THIS.this_lEmLookupFiltro
864:             RETURN
865:         ENDIF
866:         THIS.this_lEmLookupFiltro = .T.
867: 
868:         loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_TxtUsuario.Value))
869:         IF !EMPTY(loc_cValor) AND !THIS.ExisteValorDistinto("SigCdUsu", "Usuarios", loc_cValor)
870:             loc_cEscolhido = THIS.AbrirListaDistinta("SigCdUsu", "Usuarios", "", ;
871:                 "Selecao de Usuario")
872:             IF !EMPTY(loc_cEscolhido)
873:                 THIS.txt_4c_TxtUsuario.Value = loc_cEscolhido
874:             ENDIF
875:         ENDIF
876: 
877:         THIS.this_lEmLookupFiltro = .F.
878:     ENDPROC
879: 
880:     *==========================================================================
881:     * ValidarUsuRespLostFocus - filtro Responsavel (txtUsuResp do legado).
882:     * Equivalente ao Valid: SigCdVca.Resp.
883:     *==========================================================================
884:     PROTECTED PROCEDURE ValidarUsuRespLostFocus()
885:         LOCAL loc_cValor, loc_cEscolhido
886: 
887:         IF THIS.this_lEmLookupFiltro
888:             RETURN
889:         ENDIF
890:         THIS.this_lEmLookupFiltro = .T.
891: 
892:         loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_TxtUsuResp.Value))
893:         IF !EMPTY(loc_cValor) AND !THIS.ExisteValorDistinto("SigCdVca", "Resp", loc_cValor)
894:             loc_cEscolhido = THIS.AbrirListaDistinta("SigCdVca", "Resp", "", ;
895:                 "Selecao de Responsavel")
896:             IF !EMPTY(loc_cEscolhido)
897:                 THIS.txt_4c_TxtUsuResp.Value = loc_cEscolhido
898:             ENDIF
899:         ENDIF
900: 
901:         THIS.this_lEmLookupFiltro = .F.
902:     ENDPROC
903: 
904:     *==========================================================================
905:     * ValidarDptRespLostFocus - filtro Departamento (txtDptResp do legado).
906:     * Equivalente ao Valid: SigCdUsu.Deptos.
907:     *==========================================================================
908:     PROTECTED PROCEDURE ValidarDptRespLostFocus()
909:         LOCAL loc_cValor, loc_cEscolhido
910: 
911:         IF THIS.this_lEmLookupFiltro
912:             RETURN
913:         ENDIF
914:         THIS.this_lEmLookupFiltro = .T.
915: 
916:         loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_TxtDptResp.Value))
917:         IF !EMPTY(loc_cValor) AND !THIS.ExisteValorDistinto("SigCdUsu", "Deptos", loc_cValor)
918:             loc_cEscolhido = THIS.AbrirListaDistinta("SigCdUsu", "Deptos", "", ;
919:                 "Selecao de Departamento")
920:             IF !EMPTY(loc_cEscolhido)
921:                 THIS.txt_4c_TxtDptResp.Value = loc_cEscolhido
922:             ENDIF
923:         ENDIF
924: 
925:         THIS.this_lEmLookupFiltro = .F.
926:     ENDPROC
927: 
928:     *==========================================================================
929:     * AbrirBuscaGrupo - picker de Grupo (SigCdGcr.Codigos/Descrs - tabela
930:     * DIFERENTE de SigCdCli, confirmado em Framework\sigacess.PRG). Preenche
931:     * so getGrupo: esta tela nao exibe a descricao do grupo.
932:     *==========================================================================
933:     PROTECTED PROCEDURE AbrirBuscaGrupo(par_cValorBusca)
934:         LOCAL loc_oBusca
935: 
936:         IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
937:             RETURN
938:         ENDIF
939: 
940:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, "SigCdGcr", ;
941:             "cursor_4c_BuscaGrupo", "Codigos", ;
942:             ALLTRIM(IIF(VARTYPE(par_cValorBusca) = "C", par_cValorBusca, "")), ;
943:             "Selecao de Grupo")
944: 
945:         IF VARTYPE(loc_oBusca) = "O"
946:             IF !loc_oBusca.this_lAchouRegistro
947:                 loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
948:                 loc_oBusca.mAddColuna("Descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
949:                 loc_oBusca.Show()
950:             ENDIF
951: 
952:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrupo")
953:                 THIS.txt_4c_Grupo.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaGrupo.Codigos, ""))
954:             ENDIF
955: 
956:             IF USED("cursor_4c_BuscaGrupo")
957:                 USE IN cursor_4c_BuscaGrupo
958:             ENDIF
959:             loc_oBusca.Release()
960:         ENDIF
961:     ENDPROC
962: 
963:     *==========================================================================
964:     * ValidarGrupoLostFocus - filtro Grupo da conta (getGrupo do legado).
965:     * Equivalente ao Valid (fAcessoContab): SigCdGcr.Codigos.
966:     *==========================================================================
967:     PROTECTED PROCEDURE ValidarGrupoLostFocus()
968:         LOCAL loc_cValor
969: 
970:         IF THIS.this_lEmLookupFiltro
971:             RETURN
972:         ENDIF
973: 
974:         loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_Grupo.Value))
975:         IF loc_cValor == THIS.this_cUltimoValidarGrupoLostFocusValidado
976:             RETURN
977:         ENDIF
978:         THIS.this_lEmLookupFiltro = .T.
979: 
980:         IF !EMPTY(loc_cValor) AND !THIS.ExisteValorDistinto("SigCdGcr", "Codigos", loc_cValor)
981:             THIS.AbrirBuscaGrupo(loc_cValor)
982:         ENDIF
983: 
984:         THIS.this_cUltimoValidarGrupoLostFocusValidado = ALLTRIM(UPPER(THIS.txt_4c_Grupo.Value))
985:         THIS.this_lEmLookupFiltro = .F.
986:     ENDPROC
987: 
988:     *==========================================================================
989:     * ObterCampoConta - devolve par_cCampoRetorno de SigCdCli onde
990:     * par_cCampoFiltro = par_cValor (e Grupos = par_cGrupo, quando
991:     * informado). Usado pelos dois lados do par Conta/DConta para resolver um
992:     * a partir do outro, igual ao fAcessoContas(...,'C'|'D',...) do legado.
993:     *==========================================================================
994:     PROTECTED FUNCTION ObterCampoConta(par_cCampoFiltro, par_cValor, par_cCampoRetorno, par_cGrupo)
995:         LOCAL loc_cTemp, loc_cSQL, loc_cResultado
996: 
997:         loc_cResultado = ""
998:         loc_cTemp      = "cursor_4c_TitContaTemp"
999: 
1000:         IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0 OR EMPTY(par_cValor)
1001:             RETURN loc_cResultado
1002:         ENDIF
1003: 
1004:         IF USED(loc_cTemp)
1005:             USE IN (loc_cTemp)
1006:         ENDIF
1007: 
1008:         loc_cSQL = "SELECT TOP 1 " + par_cCampoRetorno + " FROM SigCdCli WHERE " + ;
1009:             par_cCampoFiltro + " = " + EscaparSQL(par_cValor)
1010:         IF VARTYPE(par_cGrupo) = "C" AND !EMPTY(par_cGrupo)
1011:             loc_cSQL = loc_cSQL + " AND Grupos = " + EscaparSQL(par_cGrupo)
1012:         ENDIF
1013: 
1014:         IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) > 0 AND USED(loc_cTemp) AND RECCOUNT(loc_cTemp) > 0
1015:             loc_cResultado = ALLTRIM(TratarNulo(EVALUATE(loc_cTemp + "." + par_cCampoRetorno), ""))
1016:         ENDIF
1017: 
1018:         IF USED(loc_cTemp)
1019:             USE IN (loc_cTemp)
1020:         ENDIF
1021: 
1022:         RETURN loc_cResultado
1023:     ENDFUNC
1024: 
1025:     *==========================================================================
1026:     * AbrirBuscaConta - abre o picker de Conta (SigCdCli) buscando por
1027:     * par_cCampoBusca = par_cValorBusca, restrito ao Grupo corrente quando
1028:     * preenchido. Preenche getConta E getDConta com a linha escolhida -
1029:     * reproduz o 5o/6o parametro por-referencia do fAcessoContas legado.
1030:     *==========================================================================
1031:     PROTECTED PROCEDURE AbrirBuscaConta(par_cCampoBusca, par_cValorBusca)
1032:         LOCAL loc_oBusca, loc_cFiltro, loc_cCampo, loc_cValor
1033: 
1034:         IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
1035:             RETURN
1036:         ENDIF
1037: 
1038:         loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), par_cCampoBusca, "Iclis")
1039:         loc_cValor = IIF(VARTYPE(par_cValorBusca) = "C", par_cValorBusca, "")
1040: 
1041:         loc_cFiltro = ""
1042:         IF !EMPTY(ALLTRIM(THIS.txt_4c_Grupo.Value))
1043:             loc_cFiltro = "Grupos = " + EscaparSQL(ALLTRIM(THIS.txt_4c_Grupo.Value))
1044:         ENDIF
1045: 
1046:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, "SigCdCli", ;
1047:             "cursor_4c_BuscaConta", loc_cCampo, loc_cValor, "Selecao de Conta", ;
1048:             .F., .F., loc_cFiltro)
1049: 
1050:         IF VARTYPE(loc_oBusca) = "O"
1051:             IF !loc_oBusca.this_lAchouRegistro
1052:                 loc_oBusca.mAddColuna("Iclis", "", "Conta")
1053:                 loc_oBusca.mAddColuna("Rclis", "", "Descricao")
1054:                 loc_oBusca.Show()
1055:             ENDIF
1056: 
1057:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaConta")
1058:                 THIS.txt_4c_Conta.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaConta.Iclis, ""))
1059:                 THIS.txt_4c_DConta.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaConta.Rclis, ""))
1060:             ENDIF
1061: 
1062:             IF USED("cursor_4c_BuscaConta")
1063:                 USE IN cursor_4c_BuscaConta
1064:             ENDIF
1065:             loc_oBusca.Release()
1066:         ENDIF
1067:     ENDPROC
1068: 
1069:     *==========================================================================
1070:     * ValidarContaLostFocus - getConta.Valid do legado. Resolve a descricao
1071:     * (getDConta) a partir do codigo digitado, restrito ao Grupo corrente;
1072:     * nao achando, abre o picker. getDConta so aceita digitacao quando
1073:     * getConta esta vazio (equivalente ao getDConta.When do legado).
1074:     *==========================================================================
1075:     PROTECTED PROCEDURE ValidarContaLostFocus()
1076:         LOCAL loc_cValor, loc_cDesc
1077: 
1078:         IF THIS.this_lEmLookupFiltro
1079:             RETURN
1080:         ENDIF
1081: 
1082:         loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_Conta.Value))
1083:         IF loc_cValor == THIS.this_cUltimoValidarContaLostFocusValidado
1084:             RETURN
1085:         ENDIF
1086:         THIS.this_lEmLookupFiltro = .T.
1087: 
1088:         IF EMPTY(loc_cValor)
1089:             THIS.txt_4c_DConta.Value = ""
1090:         ELSE
1091:             loc_cDesc = THIS.ObterCampoConta("Iclis", loc_cValor, "Rclis", ALLTRIM(THIS.txt_4c_Grupo.Value))
1092:             IF !EMPTY(loc_cDesc)
1093:                 THIS.txt_4c_DConta.Value = loc_cDesc
1094:             ELSE
1095:                 THIS.txt_4c_DConta.Value = ""
1096:                 THIS.AbrirBuscaConta("Iclis", loc_cValor)
1097:             ENDIF
1098:         ENDIF
1099: 
1100:         THIS.txt_4c_DConta.Enabled = EMPTY(ALLTRIM(THIS.txt_4c_Conta.Value))
1101: 
1102:         THIS.this_cUltimoValidarContaLostFocusValidado = ALLTRIM(UPPER(THIS.txt_4c_Conta.Value))
1103:         THIS.this_lEmLookupFiltro = .F.
1104:     ENDPROC
1105: 
1106:     *==========================================================================
1107:     * ValidarDContaLostFocus - getDConta.Valid do legado (busca reversa pela
1108:     * descricao). So roda quando o campo esta habilitado (getConta vazio).
1109:     *==========================================================================
1110:     PROTECTED PROCEDURE ValidarDContaLostFocus()
1111:         LOCAL loc_cValor, loc_cCodigo
1112: 
1113:         IF THIS.this_lEmLookupFiltro OR !THIS.txt_4c_DConta.Enabled
1114:             RETURN
1115:         ENDIF
1116: 
1117:         loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_DConta.Value))
1118:         IF loc_cValor == THIS.this_cUltimoValidarDContaLostFocusValidado
1119:             RETURN
1120:         ENDIF
1121:         THIS.this_lEmLookupFiltro = .T.
1122: 
1123:         IF EMPTY(loc_cValor)
1124:             THIS.txt_4c_Conta.Value = ""
1125:         ELSE
1126:             loc_cCodigo = THIS.ObterCampoConta("Rclis", loc_cValor, "Iclis", ALLTRIM(THIS.txt_4c_Grupo.Value))
1127:             IF !EMPTY(loc_cCodigo)
1128:                 THIS.txt_4c_Conta.Value = loc_cCodigo
1129:             ELSE
1130:                 THIS.AbrirBuscaConta("Rclis", loc_cValor)
1131:             ENDIF
1132:         ENDIF
1133: 
1134:         THIS.this_cUltimoValidarDContaLostFocusValidado = ALLTRIM(UPPER(THIS.txt_4c_DConta.Value))
1135:         THIS.this_lEmLookupFiltro = .F.
1136:     ENDPROC
1137: 
1138:     *==========================================================================
1139:     * ConfigurarBotoesAcao - cria os botoes de acao do legado, todos filhos
1140:     * DIRETOS do form (o SCX nao tem container de botoes).
1141:     *
1142:     * O SCX legado tem CommandButton Processar / Movimento / Impressao / Excel
1143:     * e o CommandGroup SAIDA (1 botao, Cancel = .T.). Nao existe Incluir /
1144:     * Visualizar / Alterar / Excluir / Buscar nesta tela: ela eh de CONSULTA,
1145:     * e inventar os botoes CRUD canonicos violaria o PILAR 1 (alem de cairem
1146:     * em Left = 542..932, por cima dos botoes reais).
1147:     *
1148:     * Geometria, fonte, icone e tooltip transcritos do dump (Top = 3, 75x75,
1149:     * Comic Sans MS 8 bold italic, PicturePosition = 13, ForeColor 90,90,90
1150:     * sobre BackColor branco). CommandButton SOLTO com .Picture leva
1151:     * .Themes = .T. + .DisabledPicture (CorretorAutomatico #99) - sem isso o
1152:     * icone some quando o botao eh desabilitado; Buttons(N) DENTRO de
1153:     * CommandGroup mantem .Themes = .F., que eh o canonico do framework.
1154:     *
1155:     * Os handlers de Click entram nas fases de eventos.
1156:     *==========================================================================
1157:     PROTECTED PROCEDURE ConfigurarBotoesAcao()
1158: 
1159:         *-- CmdProcessar (legado SIGCNTIT.CmdProcessar) - recarrega a grade
1160:         THIS.AddObject("cmd_4c_CmdProcessar", "CommandButton")
1161:         WITH THIS.cmd_4c_CmdProcessar
1162:             .Top             = 3
1163:             .Left            = 817
1164:             .Width           = 75
1165:             .Height          = 75
1166:             .FontName        = "Comic Sans MS"
1167:             .FontSize        = 8
1168:             .FontBold        = .T.
1169:             .FontItalic      = .T.
1170:             .Caption         = "\<Processar"
1171:             .Picture         = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
1172:             .DisabledPicture = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
1173:             .PicturePosition = 13
1174:             .Alignment       = 2
1175:             .ForeColor       = RGB(90, 90, 90)
1176:             .BackColor       = RGB(255, 255, 255)
1177:             .Themes          = .T.
1178:             .WordWrap        = .T.
1179:             .AutoSize        = .F.
1180:             .MousePointer    = 15
1181:             .ToolTipText     = "Processamento"
1182:         ENDWITH
1183: 
1184:         *-- CmdMovimento (legado SIGCNTIT.CmdMovimento) - abre o movimento do titulo
1185:         THIS.AddObject("cmd_4c_CmdMovimento", "CommandButton")
1186:         WITH THIS.cmd_4c_CmdMovimento
1187:             .Top             = 3
1188:             .Left            = 893
1189:             .Width           = 75
1190:             .Height          = 75
1191:             .FontName        = "Comic Sans MS"
1192:             .FontSize        = 8
1193:             .FontBold        = .T.
1194:             .FontItalic      = .T.
1195:             .Caption         = "\<Movimento"
1196:             .Picture         = gc_4c_CaminhoIcones + "geral_configuracao_60.jpg"
1197:             .DisabledPicture = gc_4c_CaminhoIcones + "geral_configuracao_60.jpg"

*-- Linhas 1293 a 1356:
1293:             ENDWITH
1294:         ENDWITH
1295: 
1296:         *-- Handlers de Click dos botoes de acao (regra CLAUDE.md #8/BINDEVENT
1297:         *-- requer metodo PUBLIC - nenhum destes leva PROTECTED).
1298:         BINDEVENT(THIS.cmd_4c_CmdProcessar, "Click", THIS, "BtnProcessarClick")
1299:         BINDEVENT(THIS.cmd_4c_CmdMovimento, "Click", THIS, "BtnMovimentoClick")
1300:         BINDEVENT(THIS.cmd_4c_IDoc, "Click", THIS, "BtnImprimirClick")
1301:         BINDEVENT(THIS.cmd_4c_BtnExcel, "Click", THIS, "BtnExcelClick")
1302:         BINDEVENT(THIS.cmg_4c_Saida.Buttons(1), "Click", THIS, "BtnSairClick")
1303:     ENDPROC
1304: 
1305:     *==========================================================================
1306:     * ConfigurarPaginaLista - cria a grade de titulos (legado grdTitulos), que
1307:     * eh a LISTA desta tela. Como o legado nao tem PageFrame, a grade eh filha
1308:     * DIRETA do form, com a geometria do dump (Top 227 / Left 26 / 1146x428).
1309:     *
1310:     * Aqui entram SO as propriedades que nao dependem de dado: RecordSource,
1311:     * ControlSource, Width das colunas e Caption dos headers ficam em
1312:     * VincularGrade(), chamada depois que o cursor existe. Amarrar
1313:     * ControlSource a um cursor inexistente derruba o Init e a tela nao abre
1314:     * (CLAUDE.md regra #41).
1315:     *==========================================================================
1316:     PROTECTED PROCEDURE ConfigurarPaginaLista()
1317:         LOCAL loc_oGrid, loc_nCol, loc_oColuna
1318: 
1319:         THIS.AddObject("grd_4c_Dados", "Grid")
1320:         loc_oGrid = THIS.grd_4c_Dados
1321: 
1322:         WITH loc_oGrid
1323:             .Top                = 227
1324:             .Left               = 26
1325:             .Width              = 1146
1326:             .Height             = 428
1327:             .ColumnCount        = 15
1328:             .RowHeight          = 17
1329:             .ScrollBars         = 3
1330:             .FontName           = "Tahoma"
1331:             .FontSize           = 8
1332:             .GridLineColor      = RGB(238, 238, 238)
1333:             .AllowAutoColumnFit = 2
1334:             *-- Grade de consulta: sem as barras laterais de marcacao
1335:             .RecordMark         = .F.
1336:             .DeleteMark         = .F.
1337:         ENDWITH
1338: 
1339:         *-- Propriedades comuns a TODAS as 15 colunas, conforme o dump:
1340:         *-- colunas travadas (Movable/Resizable = .F.), somente leitura, e o
1341:         *-- Text1 sem borda e sem margem sobre fundo branco.
1342:         FOR loc_nCol = 1 TO 15
1343:             loc_oColuna = EVALUATE("loc_oGrid.Column" + TRANSFORM(loc_nCol))
1344:             WITH loc_oColuna
1345:                 .FontName  = "Tahoma"
1346:                 .FontSize  = 8
1347:                 .Movable   = .F.
1348:                 .Resizable = .F.
1349:                 .ReadOnly  = .T.
1350:                 .Visible   = .T.
1351:                 WITH .Header1
1352:                     .FontName  = "Tahoma"
1353:                     .FontSize  = 8
1354:                     .Alignment = 2
1355:                     .ForeColor = RGB(90, 90, 90)
1356:                 ENDWITH

*-- Linhas 1371 a 1440:
1371: 
1372:         *-- AfterRowColChange do legado (grdTitulos): materializa o titulo
1373:         *-- corrente no BO e recalcula a disponibilidade do botao Movimento.
1374:         BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "GradeAfterRowColChange")
1375:     ENDPROC
1376: 
1377:     *==========================================================================
1378:     * FormatarGridLista - formatacao visual da grade. Chamada SEMPRE antes de
1379:     * reaplicar Column.Width: o SetAll de fonte faz o VFP9 recalcular as
1380:     * larguras para o default, entao as larguras do dump tem de vir DEPOIS
1381:     * (CLAUDE.md regra #35c).
1382:     *==========================================================================
1383:     PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
1384:         WITH par_oGrid
1385:             .FontName = "Tahoma"
1386:             .FontSize = 8
1387:         ENDWITH
1388:     ENDPROC
1389: 
1390:     *==========================================================================
1391:     * VincularGrade - liga a grade ao cursor_4c_Titulos (legado crTitulos) e
1392:     * reaplica tudo o que o rebind reseta. Transcreve o bloco
1393:     * "With Thisform.grdTitulos" do metodo atualizagrade do legado.
1394:     *
1395:     * ORDEM (CLAUDE.md regras #35c e #41): RecordSource -> ControlSource ->
1396:     * formatacao de fonte -> Width -> Header1.Caption -> cores dinamicas.
1397:     * A coluna Juros nao tem coluna no cursor: o ControlSource dela eh a
1398:     * EXPRESSAO de calculo do legado, transcrita literalmente.
1399:     *==========================================================================
1400:     PROTECTED PROCEDURE VincularGrade()
1401:         LOCAL loc_oGrid, loc_cDinForeColor, loc_cDinBackColor
1402: 
1403:         IF !USED("cursor_4c_Titulos")
1404:             RETURN .F.
1405:         ENDIF
1406: 
1407:         loc_oGrid = THIS.grd_4c_Dados
1408: 
1409:         loc_oGrid.RecordSource = ""
1410:         loc_oGrid.ColumnCount  = 15
1411:         loc_oGrid.RecordSource = "cursor_4c_Titulos"
1412: 
1413:         WITH loc_oGrid
1414:             .Column1.ControlSource  = "cursor_4c_Titulos.Emps"
1415:             .Column2.ControlSource  = "cursor_4c_Titulos.Titulos"
1416:             .Column3.ControlSource  = "cursor_4c_Titulos.Emissor"
1417:             .Column4.ControlSource  = "cursor_4c_Titulos.Vencs"
1418:             .Column5.ControlSource  = "cursor_4c_Titulos.Valors"
1419:             .Column6.ControlSource  = "cursor_4c_Titulos.VlPagar"
1420:             .Column7.ControlSource  = "cursor_4c_Titulos.Moedas"
1421:             .Column8.ControlSource  = "cursor_4c_Titulos.TitBans"
1422:             .Column9.ControlSource  = "cursor_4c_Titulos.Dias"
1423:             *-- Legado: Iif(Valors - ValPags = 0, 0, Round((Valors * (1 + (Juros/100))
1424:             *-- ^ (date() - Ttod(Vencs))) - Valors, 2)) - juros compostos por dia de
1425:             *-- atraso. TTOD aqui eh valido: Vencs eh coluna datetime vinda do SQLEXEC.
1426:             .Column10.ControlSource = "IIF(cursor_4c_Titulos.Valors - cursor_4c_Titulos.ValPags = 0, 0, " + ;
1427:                 "ROUND((cursor_4c_Titulos.Valors * (1 + (cursor_4c_Titulos.Juros / 100)) ^ " + ;
1428:                 "(DATE() - TTOD(cursor_4c_Titulos.Vencs))) - cursor_4c_Titulos.Valors, 2))"
1429:             .Column11.ControlSource = "cursor_4c_Titulos.UsuConfs"
1430:             .Column12.ControlSource = "cursor_4c_Titulos.Dopcs"
1431:             .Column13.ControlSource = "cursor_4c_Titulos.UsuAlts"
1432:             .Column14.ControlSource = "cursor_4c_Titulos.bContas"
1433:             .Column15.ControlSource = "cursor_4c_Titulos.rContas"
1434:         ENDWITH
1435: 
1436:         *-- Fonte ANTES das larguras (o SetAll reseta Column.Width)
1437:         THIS.FormatarGridLista(loc_oGrid)
1438: 
1439:         WITH loc_oGrid
1440:             .Column1.Width  = 31

*-- Linhas 1500 a 1861:
1500:     * classe) para as propriedades de filtro do BO, ANTES de qualquer busca.
1501:     *
1502:     * Sem este passo, BuscarTitulos() rodaria sempre com as propriedades no
1503:     * estado em que CREATEOBJECT("SigCnTitBO") as inicializa ({} / ""),
1504:     * ignorando tudo o que o usuario digitou nos filtros - a grade sempre
1505:     * devolveria o mesmo resultado (so pelo periodo default), nao importa o
1506:     * que o usuario preenchesse em Originador/Responsavel/Departamento/
1507:     * Grupo/Conta. Chamado pelo funil unico CarregarLista(), nunca pelos
1508:     * handlers de Click direto (regra #40/#41 - a sincronizacao mora no
1509:     * funil, nao em cada caller).
1510:     *
1511:     * NAO ha BOParaForm() correspondente: diferente do padrao CRUD (onde o
1512:     * BO guarda o registro carregado e o form espelha de volta os campos),
1513:     * aqui os filtros SO existem na tela - a BO nunca "possui" um estado de
1514:     * filtro persistido para refletir de volta, e os defaults de abertura
1515:     * (periodo de vencimento, Originador = usuario logado) ja sao escritos
1516:     * DIRETO nos controles por ConfigurarPaginaDados(), uma unica vez.
1517:     *==========================================================================
1518:     PROTECTED PROCEDURE FormParaBO()
1519:         LOCAL loc_oBO
1520:         loc_oBO = THIS.this_oBusinessObject
1521: 
1522:         IF VARTYPE(loc_oBO) != "O"
1523:             RETURN
1524:         ENDIF
1525: 
1526:         loc_oBO.this_dDataInicial  = ConverterParaData(THIS.txt_4c_Dt_inicial.Value)
1527:         loc_oBO.this_dDataFinal    = ConverterParaData(THIS.txt_4c_Dt_final.Value)
1528:         loc_oBO.this_cUsuario      = ALLTRIM(THIS.txt_4c_TxtUsuario.Value)
1529:         loc_oBO.this_cResponsavel  = ALLTRIM(THIS.txt_4c_TxtUsuResp.Value)
1530:         loc_oBO.this_cDepartamento = ALLTRIM(THIS.txt_4c_TxtDptResp.Value)
1531:         loc_oBO.this_cGrupo        = ALLTRIM(THIS.txt_4c_Grupo.Value)
1532:         loc_oBO.this_cConta        = ALLTRIM(THIS.txt_4c_Conta.Value)
1533:         loc_oBO.this_cDescConta    = ALLTRIM(THIS.txt_4c_DConta.Value)
1534:         loc_oBO.this_nDigitoClasse = IIF(VARTYPE(THIS.txt_4c_Class3.Value) = "N", ;
1535:             THIS.txt_4c_Class3.Value, VAL(THIS.txt_4c_Class3.Value))
1536:     ENDPROC
1537: 
1538:     *==========================================================================
1539:     * CarregarLista - funil UNICO de carga da grade (legado: metodo
1540:     * atualizagrade). Copia os filtros da tela para o BO (FormParaBO) e manda
1541:     * executar a UNION SigMvCpv + SigMvCcr com os filtros correntes, religando
1542:     * a grade ao cursor resultante.
1543:     *
1544:     * PUBLIC de proposito: o harness de teste chama THIS.oForm.CarregarLista()
1545:     * de FORA da classe (CLAUDE.md regra #3).
1546:     *==========================================================================
1547:     PROCEDURE CarregarLista()
1548:         LOCAL loc_lSucesso, loc_oErro
1549:         loc_lSucesso = .F.
1550: 
1551:         TRY
1552:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
1553:                 MsgErro("Objeto de neg" + CHR(243) + "cio n" + CHR(227) + ;
1554:                         "o dispon" + CHR(237) + "vel.", "Erro em CarregarLista")
1555:             ELSE
1556:                 THIS.FormParaBO()
1557:                 *-- O BO resolve sozinho a lista de empresas com acesso
1558:                 *-- (CapturarEmpresasAcesso) quando ela ainda nao foi montada.
1559:                 IF THIS.this_oBusinessObject.BuscarTitulos()
1560:                     loc_lSucesso = THIS.VincularGrade()
1561:                 ENDIF
1562:             ENDIF
1563:         CATCH TO loc_oErro
1564:             MsgErro(loc_oErro.Message + CHR(13) + ;
1565:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1566:                     "Procedure: " + loc_oErro.Procedure, ;
1567:                     "Erro em CarregarLista")
1568:         ENDTRY
1569: 
1570:         RETURN loc_lSucesso
1571:     ENDPROC
1572: 
1573:     *==========================================================================
1574:     * GradeAfterRowColChange - AfterRowColChange do legado (grdTitulos).
1575:     * Materializa o titulo da linha corrente no BO (equivalente ao bloco
1576:     * "lcEmpr = crTitulos.Emps / ..." repetido no legado) e recalcula se o
1577:     * botao Movimento deve ficar habilitado, cacheando o caso identificado em
1578:     * THIS.this_nCasoMovimento para BtnMovimentoClick reusar sem reconsultar.
1579:     *
1580:     * PUBLIC: exigido por BINDEVENT (CLAUDE.md regra #3); recebe o parametro
1581:     * do evento mesmo sem usa-lo (a leitura eh sempre da linha CORRENTE).
1582:     *==========================================================================
1583:     PROCEDURE GradeAfterRowColChange(par_nColIndex)
1584:         IF VARTYPE(THIS.this_oBusinessObject) != "O"
1585:             RETURN
1586:         ENDIF
1587: 
1588:         THIS.this_oBusinessObject.CarregarDoCursor("cursor_4c_Titulos")
1589: 
1590:         THIS.this_nCasoMovimento = THIS.this_oBusinessObject.ObterCasoMovimento( ;
1591:             THIS.this_oBusinessObject.this_cEmps, THIS.this_oBusinessObject.this_cDopes, ;
1592:             THIS.this_oBusinessObject.this_nNumes, THIS.this_oBusinessObject.this_cDopcs, ;
1593:             THIS.this_oBusinessObject.this_nNumcs, THIS.this_oBusinessObject.this_cVOpers, ;
1594:             THIS.this_oBusinessObject.this_nNopers)
1595: 
1596:         THIS.cmd_4c_CmdMovimento.Enabled = (THIS.this_nCasoMovimento > 0)
1597:     ENDPROC
1598: 
1599:     *==========================================================================
1600:     * BtnProcessarClick - CmdProcessar.Click do legado: so recarrega a grade
1601:     * se o periodo de vencimento (Dt_inicial/Dt_final) estiver preenchido.
1602:     *==========================================================================
1603:     PROCEDURE BtnProcessarClick()
1604:         IF EMPTY(THIS.txt_4c_Dt_inicial.Value) OR EMPTY(THIS.txt_4c_Dt_final.Value)
1605:             MsgAviso("Favor informar o Vencimento.", "Aten" + CHR(231) + CHR(227) + "o")
1606:             RETURN
1607:         ENDIF
1608: 
1609:         THIS.CarregarLista()
1610:     ENDPROC
1611: 
1612:     *==========================================================================
1613:     * BtnMovimentoClick - CmdMovimento.Click do legado: abre a tela que
1614:     * "anexou" o titulo corrente, conforme o caso identificado pela ultima
1615:     * GradeAfterRowColChange() (cacheado em THIS.this_nCasoMovimento, mesma
1616:     * ordem de prioridade do Case legado - SigCnTitBO.ObterCasoMovimento).
1617:     *
1618:     * Formpgr/Formsigmvcab/Formlch (casos 1/2/4) foram migrados como
1619:     * cadastros CRUD genericos e seu Init() nao aceita parametros - abrem na
1620:     * Lista, sem navegar direto ao registro que o legado abriria. FormPgb/
1621:     * FormSigMvExp/FormSigMvPdt (casos 2-sem-acesso/5/6) aceitam os mesmos
1622:     * parametros do "Do Form" legado e navegam direto ao registro.
1623:     *
1624:     * O caso 3 (acesso liberado por operacao) abriria SigPgTit no legado, que
1625:     * ainda nao foi migrada - mensagem honesta em vez de tela quebrada.
1626:     *
1627:     * O WExist('FORM_') do legado (impede abrir SigMvCab com outra tela de
1628:     * Movimentacao de Estoque ja aberta) usa convencao de nome de janela que
1629:     * o sistema novo nao tem - omitido.
1630:     *==========================================================================
1631:     PROCEDURE BtnMovimentoClick()
1632:         LOCAL loc_oForm, loc_oErro, loc_oBO
1633: 
1634:         IF !THIS.cmd_4c_CmdMovimento.Enabled
1635:             RETURN
1636:         ENDIF
1637: 
1638:         loc_oBO   = THIS.this_oBusinessObject
1639:         loc_oForm = .NULL.
1640: 
1641:         TRY
1642:             DO CASE
1643:             CASE THIS.this_nCasoMovimento = 1
1644:                 *-- Ja gerou pagamento/recebimento (SigCdPgr)
1645:                 loc_oForm = CREATEOBJECT("Formpgr")
1646: 
1647:             CASE THIS.this_nCasoMovimento = 2
1648:                 *-- Ja gerou lancamento de estoque (SigMvCab)
1649:                 IF fChecaAcesso("SIGOPIND", "ALTMOV")
1650:                     loc_oForm = CREATEOBJECT("Formsigmvcab")
1651:                     THIS.cmd_4c_CmdMovimento.Enabled = .F.
1652:                 ELSE
1653:                     loc_oForm = CREATEOBJECT("FormSigMvExp", loc_oBO.this_cDopes, "C", ;
1654:                         loc_oBO.this_nNumes, loc_oBO.this_cEmps, .T.)
1655:                 ENDIF
1656: 
1657:             CASE THIS.this_nCasoMovimento = 3
1658:                 *-- Acesso liberado por operacao - destino legado SigPgTit
1659:                 MsgAviso("Tela de Baixa de T" + CHR(237) + "tulos (SigPgTit) ainda n" + CHR(227) + ;
1660:                     "o foi migrada.", "Indispon" + CHR(237) + "vel")
1661: 
1662:             CASE THIS.this_nCasoMovimento = 4
1663:                 *-- Cheque emitido para a operacao (SigCqChm)
1664:                 loc_oForm = CREATEOBJECT("Formlch")
1665: 
1666:             CASE THIS.this_nCasoMovimento = 5
1667:                 *-- Lancamento de contabilidade (SigPrCtb)
1668:                 loc_oForm = CREATEOBJECT("FormPgb", loc_oBO.this_cEmps, loc_oBO.this_cDopes, loc_oBO.this_nNumes)
1669: 
1670:             CASE THIS.this_nCasoMovimento = 6
1671:                 *-- Necessidade de caixa (SigCdNec)
1672:                 loc_oForm = CREATEOBJECT("FormSigMvPdt", loc_oBO.this_cDopes, "C", ;
1673:                     loc_oBO.this_nNumes, loc_oBO.this_cEmps, .T.)
1674:             ENDCASE
1675:         CATCH TO loc_oErro
1676:             MsgErro(loc_oErro.Message + CHR(13) + ;
1677:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1678:                 "Procedure: " + loc_oErro.Procedure, "Erro em BtnMovimentoClick")
1679:             loc_oForm = .NULL.
1680:         ENDTRY
1681: 
1682:         *-- Show() FORA do TRY (CLAUDE.md regra #29): form filho modal
1683:         *-- bloqueia, e erro de runtime dentro dele nao pode derrubar esta
1684:         *-- referencia local e fechar FormSigCnTit sozinho.
1685:         IF VARTYPE(loc_oForm) = "O"
1686:             loc_oForm.Show()
1687:         ENDIF
1688:     ENDPROC
1689: 
1690:     *==========================================================================
1691:     * BtnImprimirClick - iDoc.Click do legado: abre a impressao do documento
1692:     * do titulo corrente (FormSigReIdt), exigindo Emps/Dopcs/Numcs validos.
1693:     *==========================================================================
1694:     PROCEDURE BtnImprimirClick()
1695:         LOCAL loc_oForm, loc_oErro, loc_oBO
1696: 
1697:         loc_oBO = THIS.this_oBusinessObject
1698: 
1699:         IF VARTYPE(loc_oBO) != "O" OR EMPTY(loc_oBO.this_cEmps) OR ;
1700:                 EMPTY(loc_oBO.this_cDopcs) OR loc_oBO.this_nNumcs = 0
1701:             RETURN
1702:         ENDIF
1703: 
1704:         loc_oForm = .NULL.
1705:         TRY
1706:             loc_oForm = CREATEOBJECT("FormSigReIdt", THIS, loc_oBO.this_cEmps, ;
1707:                 loc_oBO.this_cDopcs, loc_oBO.this_cTitulos, loc_oBO.this_nNumcs, "")
1708:         CATCH TO loc_oErro
1709:             MsgErro(loc_oErro.Message + CHR(13) + ;
1710:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1711:                 "Procedure: " + loc_oErro.Procedure, "Erro em BtnImprimirClick")
1712:             loc_oForm = .NULL.
1713:         ENDTRY
1714: 
1715:         IF VARTYPE(loc_oForm) = "O"
1716:             loc_oForm.Show()
1717:         ENDIF
1718:     ENDPROC
1719: 
1720:     *==========================================================================
1721:     * BtnExcelClick - btnExcel.Click do legado: exporta a grade corrente para
1722:     * planilha (XLS) ou texto delimitado, conforme a extensao escolhida no
1723:     * dialogo de salvar (PUTFILE() eh o equivalente nativo do PutFile legado).
1724:     * A gravacao real (COPY TO) fica em SigCnTitBO.ExportarParaExcel().
1725:     *==========================================================================
1726:     PROCEDURE BtnExcelClick()
1727:         LOCAL loc_cArquivo, loc_oBO
1728: 
1729:         loc_oBO = THIS.this_oBusinessObject
1730: 
1731:         IF VARTYPE(loc_oBO) != "O" OR !USED("cursor_4c_Titulos") OR RECCOUNT("cursor_4c_Titulos") = 0
1732:             MsgAviso("N" + CHR(227) + "o h" + CHR(225) + " dados para exportar.", ;
1733:                 "Aten" + CHR(231) + CHR(227) + "o")
1734:             RETURN
1735:         ENDIF
1736: 
1737:         loc_cArquivo = PUTFILE("Nome da Planilha", "", "XLS;TXT")
1738:         IF EMPTY(loc_cArquivo)
1739:             RETURN
1740:         ENDIF
1741: 
1742:         IF !fVerificaPasta(loc_cArquivo, 2)
1743:             MsgErro("Falha na Gera" + CHR(231) + CHR(227) + "o da Planilha. Verifique o Diret" + ;
1744:                 CHR(243) + "rio.", "Gera" + CHR(231) + CHR(227) + "o de Planilha")
1745:             RETURN
1746:         ENDIF
1747: 
1748:         IF loc_oBO.ExportarParaExcel(loc_cArquivo)
1749:             MsgInfo("Planilha Gerada Com Sucesso", "Gera" + CHR(231) + CHR(227) + "o de Planilha")
1750:         ELSE
1751:             *-- ExportarParaExcel ja exibe o MsgErro tecnico no CATCH dele
1752:             *-- (this_cMensagemErro preenchido); so avisar aqui se NAO exibiu.
1753:             IF EMPTY(loc_oBO.this_cMensagemErro)
1754:                 MsgErro("Falha na Gera" + CHR(231) + CHR(227) + "o da Planilha. Verifique o Diret" + ;
1755:                     CHR(243) + "rio.", "Gera" + CHR(231) + CHR(227) + "o de Planilha")
1756:             ENDIF
1757:         ENDIF
1758:     ENDPROC
1759: 
1760:     *==========================================================================
1761:     * BtnSairClick - SAIDA.CANCELA.Click do legado: fecha a tela.
1762:     *==========================================================================
1763:     PROCEDURE BtnSairClick()
1764:         THIS.Release()
1765:     ENDPROC
1766: 
1767:     *==========================================================================
1768:     * AplicarOrdemTabulacao - reproduz o TabIndex do dump legado.
1769:     *
1770:     * Roda como ULTIMO passo da montagem, depois de TODO AddObject: o VFP9
1771:     * limita o TabIndex ao numero de controles ja existentes no container,
1772:     * entao atribuir junto com a criacao de cada controle deixaria os indices
1773:     * altos silenciosamente achatados.
1774:     *==========================================================================
1775:     PROTECTED PROCEDURE AplicarOrdemTabulacao()
1776:         *-- Bloco de filtros (TabIndex 1..18 do dump). lbl_4c_Label2 e
1777:         *-- txt_4c_TxtEmissor (6 e 7) tambem recebem o indice do legado mesmo
1778:         *-- ocultos: Visible = .F. ja os tira da navegacao, e manter o numero
1779:         *-- evita renumerar o resto quando o filtro for reativado.
1780:         THIS.lbl_4c_Label1.TabIndex        = 1
1781:         THIS.lbl_4c_Say1.TabIndex          = 2
1782:         THIS.txt_4c_Dt_inicial.TabIndex    = 3
1783:         THIS.lbl_4c_Say2.TabIndex          = 4
1784:         THIS.txt_4c_Dt_final.TabIndex      = 5
1785:         THIS.lbl_4c_Label2.TabIndex        = 6
1786:         THIS.txt_4c_TxtEmissor.TabIndex    = 7
1787:         THIS.lbl_4c_Label7.TabIndex        = 8
1788:         THIS.txt_4c_TxtUsuario.TabIndex    = 9
1789:         THIS.lbl_4c_Label8.TabIndex        = 10
1790:         THIS.txt_4c_TxtUsuResp.TabIndex    = 11
1791:         THIS.lbl_4c_Label10.TabIndex       = 12
1792:         THIS.txt_4c_TxtDptResp.TabIndex    = 13
1793:         THIS.lbl_4c_Label3.TabIndex        = 14
1794:         THIS.txt_4c_Grupo.TabIndex         = 15
1795:         THIS.txt_4c_Conta.TabIndex         = 16
1796:         THIS.txt_4c_DConta.TabIndex        = 17
1797:         *-- Get_class3 compartilha o ultimo indice do bloco: o campo nasce
1798:         *-- Enabled = .F. (regra do When = Return .F. do legado) e nunca
1799:         *-- entra na navegacao por TAB de verdade.
1800:         THIS.txt_4c_Class3.TabIndex        = 17
1801:         THIS.cnt_4c_Legenda.TabIndex       = 18
1802: 
1803:         THIS.cmd_4c_CmdProcessar.TabIndex  = 19
1804:         THIS.cmd_4c_BtnExcel.TabIndex      = 20
1805:         THIS.cmd_4c_IDoc.TabIndex          = 21
1806:         THIS.cmg_4c_Saida.TabIndex         = 22
1807:         THIS.grd_4c_Dados.TabIndex         = 23
1808:         *-- CmdMovimento compartilha o TabIndex 19 com CmdProcessar no dump;
1809:         *-- aplicado por ultimo para ficar imediatamente apos ele.
1810:         THIS.cmd_4c_CmdMovimento.TabIndex  = 19
1811:     ENDPROC
1812: 
1813:     *==========================================================================
1814:     * TornarControlesVisiveis - torna todos os controles visiveis
1815:     * recursivamente (Pages de PageFrame + Controls de Container).
1816:     *
1817:     * EXCECAO: os controles que o SCX legado declara Visible = .F. NAO podem
1818:     * ser ligados aqui - o Visible = .T. generico RESSUSCITARIA um filtro que
1819:     * o legado esconde. Hoje sao o rotulo e a caixa do filtro EMISSOR, cujo
1820:     * Valid esta inteiro comentado (*!*) no dump e que o atualizagrade nem le.
1821:     * A recursao continua normalmente (sao controles folha, mas a estrutura
1822:     * fica correta se um dia houver container oculto com filhos).
1823:     *==========================================================================
1824:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
1825:         LOCAL loc_i, loc_oControl, loc_nP, loc_lOcultoPorDesign
1826: 
1827:         FOR loc_i = 1 TO par_oContainer.ControlCount
1828:             loc_oControl = par_oContainer.Controls(loc_i)
1829:             IF VARTYPE(loc_oControl) = "O"
1830:                 loc_lOcultoPorDesign = INLIST(UPPER(loc_oControl.Name), ;
1831:                     "LBL_4C_LABEL2", "TXT_4C_TXTEMISSOR")
1832: 
1833:                 IF PEMSTATUS(loc_oControl, "Visible", 5) AND !loc_lOcultoPorDesign
1834:                     loc_oControl.Visible = .T.
1835:                 ENDIF
1836:                 IF UPPER(loc_oControl.BaseClass) = "PAGEFRAME"
1837:                     FOR loc_nP = 1 TO loc_oControl.PageCount
1838:                         THIS.TornarControlesVisiveis(loc_oControl.Pages(loc_nP))
1839:                     ENDFOR
1840:                 ENDIF
1841:                 IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND loc_oControl.ControlCount > 0
1842:                     THIS.TornarControlesVisiveis(loc_oControl)
1843:                 ENDIF
1844:             ENDIF
1845:         ENDFOR
1846:     ENDPROC
1847: 
1848:     *==========================================================================
1849:     * Destroy - libera o Business Object e os cursores abertos pelo form
1850:     *==========================================================================
1851:     PROCEDURE Destroy()
1852:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1853:             THIS.this_oBusinessObject = .NULL.
1854:         ENDIF
1855:         IF USED("cursor_4c_Titulos")
1856:             USE IN cursor_4c_Titulos
1857:         ENDIF
1858:         DODEFAULT()
1859:     ENDPROC
1860: 
1861: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SigCnTitBO.prg):
*============================================================================
* SigCnTitBO.prg - Business Object para Pesquisa Global de Titulos
*
* Form OPERACIONAL (consulta) - NAO eh CRUD de uma tabela unica.
* O resultado (cursor_4c_Titulos / legado crTitulos) vem de uma UNION de
* duas tabelas de movimento, filtradas por vencimento/usuario/grupo/conta:
*   - SigMvCpv (titulos a pagar)   - PK composta, alias 'a' no legado
*   - SigMvCcr (titulos a receber) - PK composta, alias 'a' no legado
*   - Join SigCdCli (emitente/contas), SigCdUsu (usuario alteracao),
*     SigOpOpe (operacao/juros)
*
* Como nao ha gravacao (Insert/Update/Delete) nesta tela, o comportamento
* padrao herdado de BusinessBase (recusar a operacao) ja eh o correto -
* nenhuma subclasse de Inserir()/Atualizar()/ExecutarExclusao() eh criada.
*
* Herda de: BusinessBase
* Criado em: Fase 1 - Propriedades e Init
* Fase 2  : Metodos de negocio (busca de titulos, acesso a empresas, defaults
*           de usuario, disponibilidade do botao Movimento, exportacao Excel)
*           + CarregarDoCursor() / LimparDadosTitulo() / ObterChavePrimaria()
*           para o titulo da linha corrente da grade
*============================================================================

DEFINE CLASS SigCnTitBO AS BusinessBase

    *==========================================================================
    * Propriedades de filtro - espelham os campos de SIGCNTIT.Pagina.Filtros
    *==========================================================================
    this_dDataInicial    = {}    && Dt_inicial - inicio do periodo de vencimento
    this_dDataFinal      = {}    && Dt_final   - fim do periodo de vencimento
    this_cUsuario        = ""    && txtUsuario  - usuario que alterou/originou o titulo
    this_cResponsavel    = ""    && txtUsuResp  - responsavel pelo titulo
    this_cDepartamento   = ""    && txtDptResp  - departamento responsavel
    this_cGrupo          = ""    && getGrupo    - grupo da conta (sub-filtro de contas)
    this_cConta          = ""    && getConta    - conta (sub-filtro de contas)
    this_cDescConta      = ""    && getDConta   - descricao da conta (exibicao, somente leitura)
    this_nDigitoClasse   = 5     && Get_class3  - 1o digito da classe (agiliza a pesquisa)
    this_cEmpresasFiltro = ""    && multemps    - lista "('001','002',...)" das empresas que o usuario tem acesso

    *==========================================================================
    * Propriedades do TITULO CORRENTE - espelham, uma a uma, as colunas de
    * cursor_4c_Titulos (legado crTitulos) e sao preenchidas por
    * CarregarDoCursor() a partir da linha selecionada na grade.
    *
    * Os nomes repetem a grafia das colunas (inclusive o sufixo "s"), e o
    * prefixo segue o TIPO REAL conferido em docs/schema.sql:
    *   char -> this_c | numeric -> this_n | datetime -> this_d
    * As 4 colunas calculadas na propria query (Flags, Dias, Emissor, VlPagar)
    * e o literal Tipo (P/R) tambem entram, porque a grade e os botoes
    * Movimento/Impressao do legado leem direto dessas colunas.
    *==========================================================================
    this_cEmps         = ""    && a.Emps        char(3)       - empresa do titulo
    this_cTitulos      = ""    && a.Titulos     char(10)      - numero do titulo
    this_dVencs        = {}    && a.Vencs       datetime      - vencimento
    this_nValors       = 0     && a.Valors      numeric(11,2) - valor original
    this_nValPags      = 0     && a.ValPags     numeric(11,2) - valor pago
    this_cMoedas       = ""    && a.Moedas      char(3)       - moeda
    this_cCidChaves    = ""    && a.CidChaves   char(20)      - PK (this_cCampoChave)
    this_cEmpDopNcs    = ""    && a.EmpDopNcs   char(29)      - chave posicional Emps+Dopcs+Numcs
    this_cBGrupos      = ""    && a.bGrupos     char(10)      - grupo do departamento
    this_cBContas      = ""    && a.bContas     char(10)      - departamento responsavel
    this_cTipos        = ""    && a.Tipos       char(1)       - tipo do registro (filtrado = espaco)
    this_cPagos        = ""    && a.Pagos       char(1)       - marca de pago
    this_nFlags        = 0     && 0 AS Flags                  - coluna fixa da query legado
    this_cRclis        = ""    && b.Rclis       char(50)      - razao do emitente (Contems)
    this_dDatas        = {}    && a.Datas       datetime      - data de emissao
    this_cHist2s       = ""    && a.Hist2s      char(80)      - historico complementar
    this_nTitCancs     = 0     && a.TitCancs    numeric(1,0)  - 1 = titulo cancelado
    this_cUsuConfs     = ""    && a.UsuConfs    char(10)      - usuario conferente
    this_dDtConfs      = {}    && a.DtConfs     datetime      - data da conferencia
    this_nValocurs     = 0     && a.Valocurs    numeric(11,2) - valor na moeda corrente
    this_nNoperCancs   = 0     && a.NoperCancs  numeric(7,0)  - operacao do cancelamento
    this_cUsuAlts      = ""    && a.UsuAlts     char(10)      - usuario originador
    this_cTitBans      = ""    && a.TitBans     char(12)      - titulo no banco
    this_cNComps       = ""    && c.NComps      char(30)      - nome completo do usuario
    this_nNopers       = 0     && a.Nopers      numeric(7,0)  - numero da operacao
    this_nDias         = 0     && 9999 AS Dias                - recalculado: DATE() - vencimento
    this_cRcli2s       = ""    && d.Rclis       char(50)      - razao da conta (Contas)
    this_cJobs         = ""    && a.Jobs        char(10)      - job/centro
    this_nJuros        = 0     && o.Juros       numeric(4,2)  - percentual de juros da operacao
    this_nLancCCEs     = 0     && o.LancCCEs    numeric(1,0)  - 1 = emissor vem de d.Rclis
    this_cDopcs        = ""    && a.Dopcs       char(20)      - operacao de cobranca
    this_nNumcs        = 0     && a.Numcs       numeric(6,0)  - numero da cobranca
    this_cEmissor      = ""    && CASE ... AS Emissor         - emissor ja resolvido pela query
    this_nVlPagar      = 0     && Valors-ValPags AS VlPagar   - saldo a pagar
    this_cRContas      = ""    && a.rContas     char(10)      - responsavel
    this_cTipo         = ""    && P / R AS Tipo               - lado da UNION (Pagar/Receber)
    this_cDopes        = ""    && a.Dopes       char(20)      - operacao de emissao
    this_nNumes        = 0     && a.Numes       numeric(6,0)  - numero da emissao
    this_cVOpers       = ""    && a.VOpers      char(10)      - Emps(3) + numero da operacao(7)

    *-- Cache do ultimo "Select NDopes, RealPrevs From SigOpOpe" consultado por
    *-- ObterCasoMovimento() - evita reconsultar no Form quando ele precisar
    *-- do NDopes para outro fim.
    this_nNDopesOperacao    = 0
    this_nRealPrevsOperacao = 0

    *==========================================================================
    * Init - Inicializa o Business Object configurando tabela e chave primaria
    *==========================================================================
    PROCEDURE Init()
        LOCAL loc_lResultado
        loc_lResultado = .F.

        TRY
            DODEFAULT()
            THIS.this_cTabela     = "SigMvCpv"
            THIS.this_cCampoChave = "CidChaves"
            loc_lResultado = .T.
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * CapturarEmpresasAcesso - Monta THIS.this_cEmpresasFiltro com a lista
    * "('001','002',...)" das empresas ATIVAS que o usuario logado tem acesso.
    * Equivalente ao metodo "listaempresas" do legado (fAcessoEmpresa em modo
    * 'C' = check). Chamado pelo Form no Init e por BuscarTitulos() quando a
    * lista ainda nao foi montada.
    *==========================================================================
    PROCEDURE CapturarEmpresasAcesso()
        LOCAL loc_cSQL, loc_cLista, loc_cUsuario, loc_cTemp, loc_lResultado

        loc_lResultado = .F.
        loc_cLista     = ""
        loc_cTemp      = "cursor_4c_TitEmpTemp"
        loc_cUsuario   = IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cEmpresasFiltro = "('')"
            RETURN .F.
        ENDIF

        TRY
            loc_cSQL = "SELECT Cemps FROM SigCdEmp WHERE Ativas = 1"

            IF USED(loc_cTemp)
                USE IN (loc_cTemp)
            ENDIF

            IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) > 0
                SELECT (loc_cTemp)
                SCAN
                    IF VerificarAcessoEmpresa(loc_cUsuario, ALLTRIM(EVALUATE(loc_cTemp + ".Cemps")))
                        loc_cLista = loc_cLista + IIF(!EMPTY(loc_cLista), ",", "") + ;
                            EscaparSQL(ALLTRIM(EVALUATE(loc_cTemp + ".Cemps")))
                    ENDIF
                ENDSCAN
                USE IN (loc_cTemp)
            ENDIF

            THIS.this_cEmpresasFiltro = IIF(!EMPTY(loc_cLista), "(" + loc_cLista + ")", "('')")
            loc_lResultado = .T.
        CATCH TO loc_oErro
            THIS.this_cEmpresasFiltro = "('')"
            MsgErro(loc_oErro.Message, "Erro")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ObterResponsavelPadrao - Se o usuario informado tiver registro em
    * SigCdVca.Resp, devolve o proprio usuario (default de txtUsuResp no
    * legado); senao devolve "".
    *==========================================================================
    PROCEDURE ObterResponsavelPadrao(par_cUsuario)
        LOCAL loc_cResultado, loc_cUsuario, loc_cTemp

        loc_cResultado = ""
        loc_cUsuario   = ALLTRIM(IIF(VARTYPE(par_cUsuario) = "C", par_cUsuario, ""))
        loc_cTemp      = "cursor_4c_TitVcaTemp"

        IF EMPTY(loc_cUsuario) OR TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN loc_cResultado
        ENDIF

        TRY
            IF USED(loc_cTemp)
                USE IN (loc_cTemp)
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT Resp FROM SigCdVca WHERE Resp = " + ;
                    EscaparSQL(loc_cUsuario), loc_cTemp) > 0
                IF RECCOUNT(loc_cTemp) > 0
                    loc_cResultado = loc_cUsuario
                ENDIF
                USE IN (loc_cTemp)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            loc_cResultado = ""
        ENDTRY

        RETURN loc_cResultado
    ENDPROC

    *==========================================================================
    * ObterDepartamentoPadrao - Devolve o departamento (Deptos) do usuario
    * informado em SigCdUsu (ignorando usuarios inativos), ou "" se nao achar.
    *==========================================================================
    PROCEDURE ObterDepartamentoPadrao(par_cUsuario)
        LOCAL loc_cResultado, loc_cUsuario, loc_cTemp

        loc_cResultado = ""
        loc_cUsuario   = ALLTRIM(IIF(VARTYPE(par_cUsuario) = "C", par_cUsuario, ""))
        loc_cTemp      = "cursor_4c_TitUsuTemp"

        IF EMPTY(loc_cUsuario) OR TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN loc_cResultado
        ENDIF

        TRY
            IF USED(loc_cTemp)
                USE IN (loc_cTemp)
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT Deptos FROM SigCdUsu WHERE Usuarios = " + ;
                    EscaparSQL(loc_cUsuario) + " AND NOT cAtivos = " + EscaparSQL("N"), loc_cTemp) > 0
                IF RECCOUNT(loc_cTemp) > 0
                    loc_cResultado = TratarNulo(EVALUATE(loc_cTemp + ".Deptos"), "C")
                ENDIF
                USE IN (loc_cTemp)
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Erro")
            loc_cResultado = ""
        ENDTRY

        RETURN loc_cResultado
    ENDPROC

    *==========================================================================
    * MontarSqlTitulos (PROTECTED) - Monta UM lado da UNION ALL (SigMvCpv ou
    * SigMvCcr) da pesquisa de titulos, com os mesmos joins, filtros e colunas
    * calculadas do metodo "atualizagrade" do legado. Chamado so por
    * BuscarTitulos() - nunca pelo Form.
    *==========================================================================
    PROTECTED PROCEDURE MontarSqlTitulos(par_cTabela, par_cTipo, par_cDataIni, par_cDataFim, par_cFiltroComuns)
        LOCAL loc_cSQL, loc_cFiltroChave

        loc_cFiltroChave = ""
        IF !EMPTY(THIS.this_cConta) OR !EMPTY(THIS.this_cGrupo)
            loc_cFiltroChave = " AND a.cidchaves IN (" + ;
                "SELECT cidchaves FROM " + par_cTabela + " WHERE 0 = 0"
            IF !EMPTY(THIS.this_cConta)
                loc_cFiltroChave = loc_cFiltroChave + " AND scontas = " + EscaparSQL(ALLTRIM(THIS.this_cConta))
            ENDIF
            IF !EMPTY(THIS.this_cGrupo)
                loc_cFiltroChave = loc_cFiltroChave + " AND sGrupos = " + EscaparSQL(ALLTRIM(THIS.this_cGrupo))
            ENDIF
            loc_cFiltroChave = loc_cFiltroChave + ;
                " UNION ALL SELECT cidchaves FROM " + par_cTabela + " WHERE 0 = 0"
            IF !EMPTY(THIS.this_cConta)
                loc_cFiltroChave = loc_cFiltroChave + " AND contems = " + EscaparSQL(ALLTRIM(THIS.this_cConta))
            ENDIF
            IF !EMPTY(THIS.this_cGrupo)
                loc_cFiltroChave = loc_cFiltroChave + " AND grupems = " + EscaparSQL(ALLTRIM(THIS.this_cGrupo))
            ENDIF
            loc_cFiltroChave = loc_cFiltroChave + ")"
        ENDIF

        loc_cSQL = ;
            "SELECT a.Emps, a.Titulos, a.Vencs, a.Valors, a.ValPags, a.Moedas, a.CidChaves, a.EmpDopNcs, " + ;
            "a.bGrupos, a.bContas, a.Tipos, a.Pagos, 0 AS Flags, b.Rclis, a.Datas, a.Hist2s, a.TitCancs, " + ;
            "a.UsuConfs, a.DtConfs, a.Valocurs, a.NoperCancs, a.UsuAlts, a.TitBans, c.NComps, " + ;
            "a.Nopers, 9999 AS Dias, d.Rclis AS Rcli2s, a.Jobs, o.Juros, o.LancCCEs, a.Dopcs, a.Numcs, " + ;
            "CASE o.LancCCEs WHEN 1 THEN d.Rclis ELSE b.Rclis END AS Emissor, " + ;
            "a.Valors - a.ValPags AS VlPagar, a.rContas, " + EscaparSQL(par_cTipo) + " AS Tipo, " + ;
            "a.Dopes, a.Numes, a.VOpers " + ;
            "FROM " + par_cTabela + " a " + ;
            "LEFT JOIN SigCdCli b ON a.Contems = b.Iclis " + ;
            "LEFT JOIN SigCdCli d ON a.Contas = d.Iclis " + ;
            "LEFT JOIN SigCdUsu c ON a.UsuAlts = c.Usuarios " + ;
            "LEFT JOIN SigOpOpe o ON a.Dopcs = o.Dopes " + ;
            "WHERE a.Vencs BETWEEN " + par_cDataIni + " AND " + par_cDataFim + " " + ;
            "AND a.Opers = " + EscaparSQL("C") + " " + ;
            "AND a.Tipos = " + EscaparSQL(SPACE(1)) + ;
            par_cFiltroComuns + ;
            loc_cFiltroChave + ;
            " AND a.Emps IN " + THIS.this_cEmpresasFiltro

        RETURN loc_cSQL
    ENDPROC

    *==========================================================================
    * BuscarTitulos - Monta e executa a UNION ALL (SigMvCpv + SigMvCcr) com os
    * filtros atuais (this_dDataInicial/Final, this_cUsuario, this_cResponsavel,
    * this_cDepartamento, this_cGrupo, this_cConta, this_cEmpresasFiltro) e
    * popula cursor_4c_Titulos (alias do legado crTitulos), com os mesmos
    * indices por coluna usados pelos cliques de cabecalho da grade.
    *
    * Equivalente ao metodo "atualizagrade" do legado - chamado pelo Form no
    * Init e no clique de Processar.
    *==========================================================================
    PROCEDURE BuscarTitulos()
        LOCAL loc_cSQL, loc_cFiltroComuns, loc_cDataIni, loc_cDataFim
        LOCAL loc_cTemp, loc_lResultado, loc_lProsseguir

        loc_lResultado  = .F.
        loc_lProsseguir = .T.

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            THIS.this_cMensagemErro = "Conex" + CHR(227) + "o com o banco de dados n" + CHR(227) + ;
                "o dispon" + CHR(237) + "vel"
            RETURN .F.
        ENDIF

        IF EMPTY(THIS.this_cEmpresasFiltro)
            THIS.CapturarEmpresasAcesso()
        ENDIF

        loc_cDataIni = FormatarDataSQL(THIS.this_dDataInicial)
        loc_cDataFim = FormatarDataSQL(DATETIME(YEAR(THIS.this_dDataFinal), MONTH(THIS.this_dDataFinal), ;
            DAY(THIS.this_dDataFinal), 23, 59, 59))

        * -- Filtros comuns aos dois lados da UNION, so aplicados quando
        * -- preenchidos (equivalente ao Coalesce(Nullif(?param,''),coluna)
        * -- do legado - parametro vazio = filtro ignorado)
        loc_cFiltroComuns = ""
        IF !EMPTY(THIS.this_cUsuario)
            loc_cFiltroComuns = loc_cFiltroComuns + " AND a.usualts = " + EscaparSQL(ALLTRIM(THIS.this_cUsuario))
        ENDIF
        IF !EMPTY(THIS.this_cDepartamento)
            loc_cFiltroComuns = loc_cFiltroComuns + " AND a.bcontas = " + EscaparSQL(ALLTRIM(THIS.this_cDepartamento))
        ENDIF
        IF !EMPTY(THIS.this_cResponsavel)
            loc_cFiltroComuns = loc_cFiltroComuns + " AND a.rcontas = " + EscaparSQL(ALLTRIM(THIS.this_cResponsavel))
        ENDIF

        loc_cSQL = THIS.MontarSqlTitulos("SigMvCpv", "P", loc_cDataIni, loc_cDataFim, loc_cFiltroComuns) + ;
            " UNION ALL " + ;
            THIS.MontarSqlTitulos("SigMvCcr", "R", loc_cDataIni, loc_cDataFim, loc_cFiltroComuns)

        loc_cTemp = "cursor_4c_TitulosTemp"

        TRY
            IF USED(loc_cTemp)
                USE IN (loc_cTemp)
            ENDIF

            IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) < 0
                THIS.this_cMensagemErro = "Erro ao buscar t" + CHR(237) + "tulos: " + CapturarErroSQL()
                MsgErro(THIS.this_cMensagemErro, "Erro SQL")
                loc_lProsseguir = .F.
            ENDIF

            IF loc_lProsseguir
                IF USED("cursor_4c_Titulos")
                    SELECT cursor_4c_Titulos
                    ZAP
                    APPEND FROM DBF(loc_cTemp)
                ELSE
                    SELECT * FROM (loc_cTemp) INTO CURSOR cursor_4c_Titulos READWRITE
                ENDIF

                USE IN (loc_cTemp)

                SELECT cursor_4c_Titulos
                REPLACE ALL dias WITH DATE() - TTOD(vencs)

                INDEX ON emps     TAG emps
                INDEX ON titulos  TAG titulos
                INDEX ON emissor  TAG emissor
                INDEX ON vencs    TAG vencimento
                INDEX ON valors   TAG vlorig
                INDEX ON vlpagar  TAG vlpagar
                INDEX ON moedas   TAG moeda
                INDEX ON titbans  TAG titbanco
                INDEX ON dias     TAG dias
                INDEX ON usuconfs TAG conferente
                INDEX ON dopcs    TAG operacao

                GO TOP IN cursor_4c_Titulos

                loc_lResultado = .T.
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em BuscarTitulos")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * ExisteChaveEmTabela (PROTECTED) - Checa (via SELECT CidChaves) se existe
    * algum registro em par_cTabela cuja coluna par_cColunaChave bate com
    * par_cValor. Usado por VerificarMovimentoDisponivel() para os 4 criterios
    * de "ja anexado" do legado (SigCdPgr/SigMvCab/SigPrCtb/SigCdNec).
    *==========================================================================
    PROTECTED PROCEDURE ExisteChaveEmTabela(par_cTabela, par_cColunaChave, par_cValor)
        LOCAL loc_cTemp, loc_lExiste

        loc_cTemp   = "cursor_4c_TitAchouTemp"
        loc_lExiste = .F.

        IF USED(loc_cTemp)
            USE IN (loc_cTemp)
        ENDIF

        IF SQLEXEC(gnConnHandle, "SELECT CidChaves FROM " + par_cTabela + " WHERE " + ;
                par_cColunaChave + " = " + EscaparSQL(par_cValor), loc_cTemp) > 0
            loc_lExiste = (RECCOUNT(loc_cTemp) > 0)
            USE IN (loc_cTemp)
        ENDIF

        RETURN loc_lExiste
    ENDPROC

    *==========================================================================
    * VerificarMovimentoDisponivel - Repete os criterios do AfterRowColChange
    * do legado que habilitam o botao Movimento para o titulo corrente da
    * grade: ja gerado em SigCdPgr/SigMvCab, acesso liberado por operacao,
    * cheque emitido (SigCqChm) ou lancamento de contabilidade/necessidade de
    * caixa (SigPrCtb/SigCdNec). Parametros vem direto das colunas da linha
    * selecionada em cursor_4c_Titulos (Emps, Dopes, Numes, Dopcs, Numcs,
    * VOpers, Nopers).
    *==========================================================================
    PROCEDURE VerificarMovimentoDisponivel(par_cEmps, par_cDopes, par_nNumes, par_cDopcs, par_nNumcs, ;
            par_cVopers, par_nNopers)
        LOCAL loc_lAnexado, loc_cChaveNum, loc_cEmpOperacao, loc_nNumOperacao
        LOCAL loc_cTemp, loc_nNDopes

        loc_lAnexado = .F.

        IF !fChecaAcesso("SIGCNTIT", "MOVIMENTO")
            RETURN .F.
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN .F.
        ENDIF

        loc_cChaveNum    = PADR(ALLTRIM(par_cEmps), 3) + PADR(ALLTRIM(par_cDopes), 20) + STR(par_nNumes, 6)
        loc_cEmpOperacao = LEFT(par_cVopers, 3)
        loc_nNumOperacao = VAL(PADL(ALLTRIM(SUBSTR(par_cVopers, 4)), 7))
        loc_cTemp        = "cursor_4c_TitAchouTemp"
        loc_nNDopes      = 0

        TRY
            IF USED("cursor_4c_TitOpeTemp")
                USE IN cursor_4c_TitOpeTemp
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT NDopes, RealPrevs FROM SigOpOpe WHERE Dopes = " + ;
                    EscaparSQL(ALLTRIM(par_cDopcs)), "cursor_4c_TitOpeTemp") > 0
                IF RECCOUNT("cursor_4c_TitOpeTemp") > 0
                    loc_nNDopes = NVL(cursor_4c_TitOpeTemp.NDopes, 0)
                ENDIF
                USE IN cursor_4c_TitOpeTemp
            ENDIF

            * -- 1) Ja gerou pagamento/recebimento (SigCdPgr)
            loc_lAnexado = THIS.ExisteChaveEmTabela("SigCdPgr", "EmpDopNums", loc_cChaveNum)

            * -- 2) Ja gerou lancamento contabil (SigMvCab)
            IF !loc_lAnexado
                loc_lAnexado = THIS.ExisteChaveEmTabela("SigMvCab", "EmpDopNums", loc_cChaveNum)
            ENDIF

            * -- 3) Acesso liberado para a operacao especifica
            IF !loc_lAnexado
                IF fChecaAcesso("C" + PADL(TRANSFORM(loc_nNDopes), 8, "0")) AND ;
                        !EMPTY(ALLTRIM(par_cEmps)) AND !EMPTY(ALLTRIM(par_cDopcs)) AND par_nNumcs != 0
                    loc_lAnexado = .T.
                ENDIF
            ENDIF

            * -- 4) Cheque emitido para a operacao (SigCqChm)
            IF !loc_lAnexado
                IF USED(loc_cTemp)
                    USE IN (loc_cTemp)
                ENDIF
                IF SQLEXEC(gnConnHandle, "SELECT CidChaves FROM SigCqChm WHERE Emps = " + ;
                        EscaparSQL(loc_cEmpOperacao) + " AND Numos = " + TRANSFORM(loc_nNumOperacao), loc_cTemp) > 0
                    loc_lAnexado = (RECCOUNT(loc_cTemp) > 0)
                    USE IN (loc_cTemp)
                ENDIF
            ENDIF

            * -- 5) Lancamento de contabilidade (SigPrCtb)
            IF !loc_lAnexado
                loc_lAnexado = THIS.ExisteChaveEmTabela("SigPrCtb", "EmpDopNums", loc_cChaveNum)
            ENDIF

            * -- 6) Necessidade de caixa (SigCdNec) - chave com largura diferente (EmpDnPs)
            IF !loc_lAnexado
                loc_lAnexado = THIS.ExisteChaveEmTabela("SigCdNec", "EmpDnPs", ;
                    PADR(ALLTRIM(par_cEmps), 3) + PADR(ALLTRIM(par_cDopes), 20) + STR(par_nNumes, 10))
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em VerificarMovimentoDisponivel")
            loc_lAnexado = .F.
        ENDTRY

        RETURN loc_lAnexado
    ENDPROC

    *==========================================================================
    * ObterCasoMovimento - MESMOS 6 criterios de VerificarMovimentoDisponivel/
    * AfterRowColChange, mas devolve QUAL deles bateu (na mesma ordem de
    * prioridade do Case do CmdMovimento.Click legado), para o Form decidir
    * qual tela de destino abrir:
    *
    *   0 = nenhum (botao Movimento fica desabilitado)
    *   1 = SigCdPgr    - ja gerou pagamento/recebimento
    *   2 = SigMvCab    - ja gerou lancamento de estoque
    *   3 = acesso liberado por operacao (Dopcs/Numcs preenchidos)
    *   4 = SigCqChm    - cheque emitido para a operacao
    *   5 = SigPrCtb    - lancamento de contabilidade
    *   6 = SigCdNec    - necessidade de caixa
    *
    * this_nNDopesOperacao/this_nRealPrevsOperacao ficam cacheados para quem
    * precisar deles sem reconsultar SigOpOpe (ex.: tela de destino do caso 3).
    *==========================================================================
    PROCEDURE ObterCasoMovimento(par_cEmps, par_cDopes, par_nNumes, par_cDopcs, par_nNumcs, ;
            par_cVopers, par_nNopers)
        LOCAL loc_nCaso, loc_cChaveNum, loc_cEmpOperacao, loc_nNumOperacao
        LOCAL loc_cTemp, loc_nNDopes, loc_oErro

        loc_nCaso = 0
        THIS.this_nNDopesOperacao    = 0
        THIS.this_nRealPrevsOperacao = 0

        IF !fChecaAcesso("SIGCNTIT", "MOVIMENTO")
            RETURN 0
        ENDIF

        IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
            RETURN 0
        ENDIF

        loc_cChaveNum    = PADR(ALLTRIM(par_cEmps), 3) + PADR(ALLTRIM(par_cDopes), 20) + STR(par_nNumes, 6)
        loc_cEmpOperacao = LEFT(par_cVopers, 3)
        loc_nNumOperacao = VAL(PADL(ALLTRIM(SUBSTR(par_cVopers, 4)), 7))
        loc_cTemp        = "cursor_4c_TitAchouTemp"
        loc_nNDopes      = 0

        TRY
            IF USED("cursor_4c_TitOpeTemp")
                USE IN cursor_4c_TitOpeTemp
            ENDIF

            IF SQLEXEC(gnConnHandle, "SELECT NDopes, RealPrevs FROM SigOpOpe WHERE Dopes = " + ;
                    EscaparSQL(ALLTRIM(par_cDopcs)), "cursor_4c_TitOpeTemp") > 0
                IF RECCOUNT("cursor_4c_TitOpeTemp") > 0
                    loc_nNDopes = NVL(cursor_4c_TitOpeTemp.NDopes, 0)
                    THIS.this_nRealPrevsOperacao = NVL(cursor_4c_TitOpeTemp.RealPrevs, 0)
                ENDIF
                USE IN cursor_4c_TitOpeTemp
            ENDIF
            THIS.this_nNDopesOperacao = loc_nNDopes

            * -- 1) Ja gerou pagamento/recebimento (SigCdPgr)
            IF THIS.ExisteChaveEmTabela("SigCdPgr", "EmpDopNums", loc_cChaveNum)
                loc_nCaso = 1
            ENDIF

            * -- 2) Ja gerou lancamento contabil (SigMvCab)
            IF loc_nCaso = 0 AND THIS.ExisteChaveEmTabela("SigMvCab", "EmpDopNums", loc_cChaveNum)
                loc_nCaso = 2
            ENDIF

            * -- 3) Acesso liberado para a operacao especifica
            IF loc_nCaso = 0
                IF fChecaAcesso("C" + PADL(TRANSFORM(loc_nNDopes), 8, "0")) AND ;
                        !EMPTY(ALLTRIM(par_cEmps)) AND !EMPTY(ALLTRIM(par_cDopcs)) AND par_nNumcs != 0
                    loc_nCaso = 3
                ENDIF
            ENDIF

            * -- 4) Cheque emitido para a operacao (SigCqChm)
            IF loc_nCaso = 0
                IF USED(loc_cTemp)
                    USE IN (loc_cTemp)
                ENDIF
                IF SQLEXEC(gnConnHandle, "SELECT CidChaves FROM SigCqChm WHERE Emps = " + ;
                        EscaparSQL(loc_cEmpOperacao) + " AND Numos = " + TRANSFORM(loc_nNumOperacao), loc_cTemp) > 0
                    IF RECCOUNT(loc_cTemp) > 0
                        loc_nCaso = 4
                    ENDIF
                    USE IN (loc_cTemp)
                ENDIF
            ENDIF

            * -- 5) Lancamento de contabilidade (SigPrCtb)
            IF loc_nCaso = 0 AND THIS.ExisteChaveEmTabela("SigPrCtb", "EmpDopNums", loc_cChaveNum)
                loc_nCaso = 5
            ENDIF

            * -- 6) Necessidade de caixa (SigCdNec) - chave com largura diferente (EmpDnPs)
            IF loc_nCaso = 0 AND THIS.ExisteChaveEmTabela("SigCdNec", "EmpDnPs", ;
                    PADR(ALLTRIM(par_cEmps), 3) + PADR(ALLTRIM(par_cDopes), 20) + STR(par_nNumes, 10))
                loc_nCaso = 6
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em ObterCasoMovimento")
            loc_nCaso = 0
        ENDTRY

        RETURN loc_nCaso
    ENDPROC

    *==========================================================================
    * ExportarParaExcel - Exporta o cursor_4c_Titulos corrente para o arquivo
    * informado (XLS binario quando a extensao eh .xls, senao delimitado por
    * ';'), equivalente ao btnExcel.Click do legado. O nome/caminho do arquivo
    * (PutFile) e a validacao de pasta (fVerificaPasta) sao responsabilidade
    * do Form - esta camada so recebe o caminho ja resolvido.
    *==========================================================================
    PROCEDURE ExportarParaExcel(par_cCaminhoArquivo)
        LOCAL loc_lResultado, loc_cExtensao

        loc_lResultado = .F.

        IF VARTYPE(par_cCaminhoArquivo) != "C" OR EMPTY(par_cCaminhoArquivo)
            RETURN .F.
        ENDIF

        IF !USED("cursor_4c_Titulos")
            THIS.this_cMensagemErro = "N" + CHR(227) + "o h" + CHR(225) + " dados para exportar"
            RETURN .F.
        ENDIF

        TRY
            SELECT cursor_4c_Titulos
            loc_cExtensao = LOWER(ALLTRIM(JUSTEXT(par_cCaminhoArquivo)))

            IF loc_cExtensao == "xls"
                COPY TO (par_cCaminhoArquivo) TYPE XL5
            ELSE
                COPY TO (par_cCaminhoArquivo) DELIMITED WITH "" WITH CHARACTER ";"
            ENDIF

            loc_lResultado = FILE(par_cCaminhoArquivo)
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message, "Erro ao Exportar")
            loc_lResultado = .F.
        ENDTRY

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * CarregarDoCursor - Carrega nas propriedades this_* o TITULO da linha
    * corrente do cursor informado (default: cursor_4c_Titulos, o alias que
    * BuscarTitulos() popula e que a grade usa como RecordSource).
    *
    * Sobrescreve o metodo homonimo de BusinessBase, que eh PUBLIC - por isso
    * NAO leva PROTECTED: o Form chama este metodo de fora, no
    * AfterRowColChange da grade (CLAUDE.md regra #51).
    *
    * Equivale ao bloco "lcEmpr = crTitulos.Emps / lcDope = crTitulos.Dopes /
    * lnNume = crTitulos.Numes / ..." repetido no AfterRowColChange, no
    * CmdMovimento.Click e no iDoc.Click do legado: em vez de reler o cursor em
    * cada handler, a linha corrente eh materializada aqui uma unica vez.
    *
    * Parametros: par_cAliasCursor - alias de origem (opcional)
    * Retorno   : .T. se carregou uma linha; .F. se o alias nao existe, esta
    *             vazio ou o ponteiro esta fora de registro (BOF/EOF).
    *==========================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_cAlias, loc_nAreaAnterior, loc_lResultado

        loc_lResultado = .F.

        loc_cAlias = IIF(VARTYPE(par_cAliasCursor) = "C" AND !EMPTY(par_cAliasCursor), ;
            ALLTRIM(par_cAliasCursor), "cursor_4c_Titulos")

        *-- Guardas ANTES do TRY: sem alias aberto, sem linha, ou com o ponteiro
        *-- fora de registro, nao ha o que carregar. Os RETURN ficam FORA do
        *-- TRY/CATCH (CLAUDE.md regra #1) e a limpeza evita que o Form siga
        *-- exibindo os dados do titulo ANTERIOR.
        IF !USED(loc_cAlias)
            THIS.LimparDadosTitulo()
            RETURN .F.
        ENDIF

        IF RECCOUNT(loc_cAlias) = 0 OR EOF(loc_cAlias) OR BOF(loc_cAlias)
            THIS.LimparDadosTitulo()
            RETURN .F.
        ENDIF

        loc_nAreaAnterior = SELECT()

        TRY
            *-- SELECT (alias) e campos SEM prefixo: a sintaxe "campo"
            *-- NAO existe em VFP9 e gera "Function name is missing )".
            SELECT (loc_cAlias)

            THIS.this_cEmps       = ALLTRIM(TratarNulo(Emps, ""))
            THIS.this_cTitulos    = ALLTRIM(TratarNulo(Titulos, ""))
            THIS.this_dVencs      = ConverterParaData(Vencs)
            THIS.this_nValors     = TratarNulo(Valors, 0)
            THIS.this_nValPags    = TratarNulo(ValPags, 0)
            THIS.this_cMoedas     = ALLTRIM(TratarNulo(Moedas, ""))
            THIS.this_cCidChaves  = ALLTRIM(TratarNulo(CidChaves, ""))
            THIS.this_cEmpDopNcs  = TratarNulo(EmpDopNcs, "")
            THIS.this_cBGrupos    = ALLTRIM(TratarNulo(bGrupos, ""))
            THIS.this_cBContas    = ALLTRIM(TratarNulo(bContas, ""))
            THIS.this_cTipos      = TratarNulo(Tipos, "")
            THIS.this_cPagos      = TratarNulo(Pagos, "")
            THIS.this_nFlags      = TratarNulo(Flags, 0)
            THIS.this_cRclis      = ALLTRIM(TratarNulo(Rclis, ""))
            THIS.this_dDatas      = ConverterParaData(Datas)
            THIS.this_cHist2s     = ALLTRIM(TratarNulo(Hist2s, ""))
            THIS.this_nTitCancs   = TratarNulo(TitCancs, 0)
            THIS.this_cUsuConfs   = ALLTRIM(TratarNulo(UsuConfs, ""))
            THIS.this_dDtConfs    = ConverterParaData(DtConfs)
            THIS.this_nValocurs   = TratarNulo(Valocurs, 0)
            THIS.this_nNoperCancs = TratarNulo(NoperCancs, 0)
            THIS.this_cUsuAlts    = ALLTRIM(TratarNulo(UsuAlts, ""))
            THIS.this_cTitBans    = ALLTRIM(TratarNulo(TitBans, ""))
            THIS.this_cNComps     = ALLTRIM(TratarNulo(NComps, ""))
            THIS.this_nNopers     = TratarNulo(Nopers, 0)
            THIS.this_nDias       = TratarNulo(Dias, 0)
            THIS.this_cRcli2s     = ALLTRIM(TratarNulo(Rcli2s, ""))
            THIS.this_cJobs       = ALLTRIM(TratarNulo(Jobs, ""))
            THIS.this_nJuros      = TratarNulo(Juros, 0)
            THIS.this_nLancCCEs   = TratarNulo(LancCCEs, 0)
            THIS.this_cDopcs      = ALLTRIM(TratarNulo(Dopcs, ""))
            THIS.this_nNumcs      = TratarNulo(Numcs, 0)
            THIS.this_cEmissor    = ALLTRIM(TratarNulo(Emissor, ""))
            THIS.this_nVlPagar    = TratarNulo(VlPagar, 0)
            THIS.this_cRContas    = ALLTRIM(TratarNulo(rContas, ""))
            THIS.this_cTipo       = ALLTRIM(TratarNulo(Tipo, ""))
            THIS.this_cDopes      = ALLTRIM(TratarNulo(Dopes, ""))
            THIS.this_nNumes      = TratarNulo(Numes, 0)

            *-- VOpers eh POSICIONAL: o legado le Left(VOpers,3) como empresa e
            *-- Substr(VOpers,4) como numero da operacao. ALLTRIM aqui quebraria
            *-- esse fatiamento (CLAUDE.md regra #42), por isso fica sem.
            THIS.this_cVOpers     = TratarNulo(VOpers, "")

            loc_lResultado = .T.
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
            MsgErro(loc_oErro.Message + CHR(13) + "Linha: " + TRANSFORM(loc_oErro.LineNo) + ;
                CHR(13) + "Procedure: " + loc_oErro.Procedure, "Erro em CarregarDoCursor")
            loc_lResultado = .F.
        ENDTRY

        IF loc_nAreaAnterior > 0
            SELECT (loc_nAreaAnterior)
        ENDIF

        RETURN loc_lResultado
    ENDPROC

    *==========================================================================
    * LimparDadosTitulo - Zera as propriedades do titulo corrente, para que o
    * Form nunca exiba nem reaproveite os dados da linha ANTERIOR quando a
    * grade fica sem registro selecionado (grade vazia ou ponteiro em EOF).
    *
    * Metodo PROPRIO desta classe - NAO sobrescreve o LimparDados() de
    * BusinessBase, que zera os campos de um registro em edicao; aqui nao ha
    * edicao, apenas a linha de consulta corrente.
    *==========================================================================
    PROCEDURE LimparDadosTitulo()
        THIS.this_cEmps       = ""
        THIS.this_cTitulos    = ""
        THIS.this_dVencs      = {}
        THIS.this_nValors     = 0
        THIS.this_nValPags    = 0
        THIS.this_cMoedas     = ""
        THIS.this_cCidChaves  = ""
        THIS.this_cEmpDopNcs  = ""
        THIS.this_cBGrupos    = ""
        THIS.this_cBContas    = ""
        THIS.this_cTipos      = ""
        THIS.this_cPagos      = ""
        THIS.this_nFlags      = 0
        THIS.this_cRclis      = ""
        THIS.this_dDatas      = {}
        THIS.this_cHist2s     = ""
        THIS.this_nTitCancs   = 0
        THIS.this_cUsuConfs   = ""
        THIS.this_dDtConfs    = {}
        THIS.this_nValocurs   = 0
        THIS.this_nNoperCancs = 0
        THIS.this_cUsuAlts    = ""
        THIS.this_cTitBans    = ""
        THIS.this_cNComps     = ""
        THIS.this_nNopers     = 0
        THIS.this_nDias       = 0
        THIS.this_cRcli2s     = ""
        THIS.this_cJobs       = ""
        THIS.this_nJuros      = 0
        THIS.this_nLancCCEs   = 0
        THIS.this_cDopcs      = ""
        THIS.this_nNumcs      = 0
        THIS.this_cEmissor    = ""
        THIS.this_nVlPagar    = 0
        THIS.this_cRContas    = ""
        THIS.this_cTipo       = ""
        THIS.this_cDopes      = ""
        THIS.this_nNumes      = 0
        THIS.this_cVOpers     = ""

        RETURN .T.
    ENDPROC

    *==========================================================================
    * ObterChavePrimaria (PROTECTED) - Devolve a chave do titulo corrente para
    * o RegistrarAuditoria() de BusinessBase.
    *
    * Fica PROTECTED porque eh assim que a classe base a declara: metodo
    * protegido em QUALQUER nivel da heranca nao pode ser chamado de fora
    * (CLAUDE.md regra #51), e so a propria base o chama.
    *
    * A PK configurada no Init eh CidChaves (char(20)). Quando ela nao esta
    * carregada, cai na chave POSICIONAL EmpDopNcs char(29), montada com PADR
    * nas larguras do schema - Emps(3) + Dopcs(20) + Numcs(6) = 29. NUNCA usar
    * ALLTRIM nas PARTES: o padding FAZ PARTE da chave (CLAUDE.md regra #42);
    * o ALLTRIM final, na chave inteira, eh inofensivo.
    *==========================================================================
    PROTECTED PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave

        loc_cChave = ALLTRIM(THIS.this_cCidChaves)

        IF EMPTY(loc_cChave)
            IF !EMPTY(THIS.this_cEmpDopNcs)
                loc_cChave = ALLTRIM(THIS.this_cEmpDopNcs)
            ELSE
                loc_cChave = ALLTRIM(PADR(THIS.this_cEmps, 3) + ;
                    PADR(THIS.this_cDopcs, 20) + ;
                    STR(THIS.this_nNumcs, 6))
            ENDIF
        ENDIF

        RETURN loc_cChave
    ENDPROC

ENDDEFINE

