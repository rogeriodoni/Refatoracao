# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (15)
- [CONTAINER-VISIVEL] TornarControlesVisiveis() NAO filtra containers ocultos: CNT_4C_SOMBRA. Estes containers tem Visible=.F. mas serao forcados a Visible=.T. pelo metodo recursivo.
- [MADDCOLUNA-PARAMS] Chamada mAddColuna com 4 parametros (esperado: 3). Assinatura correta: mAddColuna(campo, mascara_ou_vazio, titulo). NAO passar largura ou tabela como parametro. Exemplo: loc_oBusca.mAddColuna('Codigos', '', 'Codigo')
- [MADDCOLUNA-PARAMS] Chamada mAddColuna com 4 parametros (esperado: 3). Assinatura correta: mAddColuna(campo, mascara_ou_vazio, titulo). NAO passar largura ou tabela como parametro. Exemplo: loc_oBusca.mAddColuna('Codigos', '', 'Codigo')
- [MADDCOLUNA-PARAMS] Chamada mAddColuna com 4 parametros (esperado: 3). Assinatura correta: mAddColuna(campo, mascara_ou_vazio, titulo). NAO passar largura ou tabela como parametro. Exemplo: loc_oBusca.mAddColuna('Codigos', '', 'Codigo')
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarGrupoLostFocus' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarGrupoLostFocusValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarContaLostFocus' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarContaLostFocusValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [LOSTFOCUS-SEM-GUARDIA] Handler 'ValidarDContaLostFocus' (via BINDEVENT LostFocus) abre janela de busca mas NAO verifica se o valor mudou. No legado, Valid so dispara quando o valor MUDA, mas LostFocus dispara SEMPRE. CORRIGIR: Adicionar propriedade this_cUltimoValidarDContaLostFocusValidado e comparar no inicio do handler: IF loc_cValor == THIS.this_cUltimo... THEN RETURN. Atualizar apos validacao bem-sucedida.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterPeriodoFiltros()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ExisteValorDistinto()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.AbrirListaDistinta()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterCampoConta()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [GRID-WITH] Bloco WITH loc_oGrid define .RecordSource E acessa .Column dentro do mesmo WITH. Isso causa 'Unknown member COLUMN1' porque colunas nao sao criadas imediatamente dentro de WITH. SOLUCAO: Mover .RecordSource e .ColumnCount para FORA do WITH (usar referencia explicita: loc_oGrid.RecordSource).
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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSigCnTit.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1840 linhas total):

*-- Linhas 41 a 161:
41:     this_oBusinessObject = .NULL.
42: 
43:     *-- Guarda de reentrancia unica para os lookups de filtro (CLAUDE.md
44:     *-- regra #47): FormBuscaAuxiliar eh modal e rouba o foco, redisparando o
45:     *-- LostFocus do campo que o abriu; como o modal bloqueia o resto da
46:     *-- aplicacao, uma unica flag compartilhada basta (nao ha concorrencia
47:     *-- entre campos diferentes).
48:     this_lEmLookupFiltro = .F.
49: 
50:     *-- Cache do caso identificado pela ultima GradeAfterRowColChange (0..6,
51:     *-- ver SigCnTitBO.ObterCasoMovimento), reusado por BtnMovimentoClick para
52:     *-- nao reconsultar o SQL Server a cada clique.
53:     this_nCasoMovimento = 0
54: 
55:     *==========================================================================
56:     * Init - define Caption com CHR() antes de delegar ao FormBase
57:     *==========================================================================
58:     PROCEDURE Init()
59:         THIS.Caption = "Pesquisa global de t" + CHR(237) + "tulos"
60:         RETURN DODEFAULT()
61:     ENDPROC
62: 
63:     *==========================================================================
64:     * InicializarForm - cria o Business Object e monta a estrutura visual
65:     *==========================================================================
66:     PROTECTED PROCEDURE InicializarForm()
67:         LOCAL loc_lSucesso, loc_oErro
68:         loc_lSucesso = .F.
69: 
70:         TRY
71:             THIS.this_oBusinessObject = CREATEOBJECT("SigCnTitBO")
72:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
73:                 MsgErro("Erro ao criar objeto de neg" + CHR(243) + "cio SigCnTitBO.", ;
74:                         "Erro em InicializarForm")
75:                 loc_lSucesso = .F.
76:             ELSE
77:                 THIS.ConfigurarPageFrame()
78:                 THIS.TornarControlesVisiveis(THIS)
79:                 loc_lSucesso = .T.
80:             ENDIF
81:         CATCH TO loc_oErro
82:             MsgErro(loc_oErro.Message + CHR(13) + ;
83:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
84:                     "Procedure: " + loc_oErro.Procedure, ;
85:                     "Erro em InicializarForm")
86:         ENDTRY
87: 
88:         RETURN loc_lSucesso
89:     ENDPROC
90: 
91:     *==========================================================================
92:     * ConfigurarPageFrame - orquestra a montagem visual do form OPERACIONAL.
93:     * SIGCNTIT eh de layout FLAT: o SCX legado nao tem PageFrame, entao nao ha
94:     * pagina de Lista nem de Dados do padrao CRUD - a tela inteira eh faixa de
95:     * cabecalho + filtros + grade de titulos + botoes de acao.
96:     *
97:     * ORDEM OBRIGATORIA: a faixa do cabecalho ocupa Top = 0..80 e os botoes de
98:     * acao ficam em Top = 1..78, DENTRO dessa area. Os botoes tem de ser
99:     * criados DEPOIS da faixa para desenhar POR CIMA dela (CLAUDE.md regra
100:     * #11); invertido, o cabecalho cobre Processar/Movimento/Impressao/Excel/
101:     * Sair. A grade (Top = 227) nao disputa area com nenhum dos dois.
102:     *
103:     * Os FILTROS entram entre a faixa e os botoes: o lbl_4c_Label1
104:     * (" Filtros ") eh opaco e invade 3px da faixa, logo precisa vir DEPOIS
105:     * dela; e os shapes decorativos (shp_4c_Shape1/Shape2), que cruzam a area
106:     * do cmg_4c_Saida, precisam vir ANTES dos botoes para nao ficar na frente
107:     * deles. Ver o cabecalho de ConfigurarPaginaDados.
108:     *==========================================================================
109:     PROTECTED PROCEDURE ConfigurarPageFrame()
110:         THIS.ConfigurarCabecalho()
111:         THIS.ConfigurarPaginaDados()
112:         THIS.ConfigurarBotoesAcao()
113:         THIS.ConfigurarPaginaLista()
114:         THIS.AplicarOrdemTabulacao()
115:     ENDPROC
116: 
117:     *==========================================================================
118:     * ConfigurarCabecalho - cria a faixa escura superior (cntSombra do legado)
119:     * com os labels de sombra/titulo, conforme mapeamento.json
120:     *==========================================================================
121:     PROTECTED PROCEDURE ConfigurarCabecalho()
122:         LOCAL loc_oCab
123: 
124:         THIS.AddObject("cnt_4c_Sombra", "Container")
125:         loc_oCab = THIS.cnt_4c_Sombra
126:         WITH loc_oCab
127:             .Top         = 0
128:             .Left        = 0
129:             .Width       = THIS.Width
130:             .Height      = 80
131:             .BackColor   = RGB(100,100,100)
132:             .BackStyle   = 1
133:             .BorderWidth = 0
134:         ENDWITH
135: 
136:         loc_oCab.AddObject("lbl_4c_LblSombra", "Label")
137:         WITH loc_oCab.lbl_4c_LblSombra
138:             .AutoSize  = .F.
139:             .Width     = loc_oCab.Width - 20
140:             .Height    = 40
141:             .Top       = 25
142:             .Left      = 10
143:             .FontName  = "Tahoma"
144:             .FontSize  = 16
145:             .FontBold  = .T.
146:             .Alignment = 0
147:             .BackStyle = 0
148:             .WordWrap  = .T.
149:             .ForeColor = RGB(0,0,0)
150:             .Caption   = THIS.Caption
151:         ENDWITH
152: 
153:         loc_oCab.AddObject("lbl_4c_LblTitulo", "Label")
154:         WITH loc_oCab.lbl_4c_LblTitulo
155:             .AutoSize  = .F.
156:             .Width     = loc_oCab.Width - 20
157:             .Height    = 46
158:             .Top       = 24
159:             .Left      = 10
160:             .FontName  = "Tahoma"
161:             .FontSize  = 16

*-- Linhas 184 a 246:
184:     *      ja no legado) e cruzam a area do cmg_4c_Saida e da faixa; criados
185:     *      ANTES dos botoes, o botao fica na frente e nenhum clique eh
186:     *      interceptado.
187:     *   2. cnt_4c_Legenda e lbl_4c_Label1 - lbl_4c_Label1 (" Filtros ") eh
188:     *      OPACO branco e ocupa Top 77..93, isto eh, invade 3px da faixa do
189:     *      cabecalho; tem de ser criado DEPOIS de cnt_4c_Sombra (CLAUDE.md
190:     *      regra #11) para pintar sobre ela, e DEPOIS de shp_4c_Shape3 para
191:     *      "abrir" a moldura do grupo, exatamente como no legado.
192:     *   3. Cada label ANTES do campo que ele rotula - a caixa do label eh
193:     *      transparente (BackStyle = 0) e pode sobrar sobre o campo; criado
194:     *      antes, o campo desenha por cima e continua clicavel (regra #23).
195:     *
196:     * Fonte: o SCX declara FontName/FontSize explicitos na maioria dos
197:     * controles; onde declara so o FontName (os 4 labels da legenda) vale o
198:     * FontSize 9 default do VFP9 - confirmado pelo getConta, que declara
199:     * FontSize = 9 explicito e fica na MESMA linha dos campos que o omitem.
200:     *
201:     * AutoSize: os labels que o dump declara com AutoSize = .T. sao migrados
202:     * com AutoSize = .F. + Width/Height do dump, porque AutoSize eh NO-OP em
203:     * Label criado por AddObject (regra #23) - com ele a Width ficaria nos 100
204:     * do default e, com WordWrap, a Height seria descartada.
205:     *==========================================================================
206:     PROTECTED PROCEDURE ConfigurarPaginaDados()
207:         LOCAL loc_oLeg, loc_nPeriodo, loc_cUsuario
208: 
209:         *----------------------------------------------------------------------
210:         * 1. Shapes (legado Shape3 / Shape2 / Shape1)
211:         *----------------------------------------------------------------------
212: 
213:         *-- Shape3: moldura do grupo "Filtros". Unico shape visivel: o dump
214:         *-- declara so BackStyle = 0, entao ficam os defaults BorderStyle = 1 e
215:         *-- BorderColor preto - a borda de 1px em volta dos filtros.
216:         THIS.AddObject("shp_4c_Shape3", "Shape")
217:         WITH THIS.shp_4c_Shape3
218:             .Top       = 83
219:             .Left      = 144
220:             .Width     = 552
221:             .Height    = 139
222:             .BackStyle = 0
223:         ENDWITH
224: 
225:         *-- Shape2 e Shape1: BorderStyle = 0 + BackStyle = 0, ou seja sem
226:         *-- borda e sem preenchimento - invisiveis ja no legado (residuo de
227:         *-- layout). Transcritos por fidelidade; o BorderColor fica declarado
228:         *-- como no dump, mesmo sem efeito com BorderStyle = 0.
229:         *-- Shape NAO tem ForeColor (CLAUDE.md regra #33), e o ZOrderSet que
230:         *-- aparece no dump eh bookkeeping do Form Designer - nao existe em
231:         *-- runtime e nao se transcreve.
232:         THIS.AddObject("shp_4c_Shape2", "Shape")
233:         WITH THIS.shp_4c_Shape2
234:             .Top         = -5
235:             .Left        = 703
236:             .Width       = 29
237:             .Height      = 41
238:             .BackStyle   = 0
239:             .BorderStyle = 0
240:             .BorderColor = RGB(136, 189, 188)
241:         ENDWITH
242: 
243:         THIS.AddObject("shp_4c_Shape1", "Shape")
244:         WITH THIS.shp_4c_Shape1
245:             .Top         = 20
246:             .Left        = 1056

*-- Linhas 454 a 497:
454:         *    Os dois tem Visible = .F. no SCX e o Valid do txtEmissor esta
455:         *    inteiro comentado (*!*) no dump: o filtro foi aposentado e o
456:         *    metodo atualizagrade NAO le este campo. Migrados por fidelidade
457:         *    (PILAR 1) e mantidos ocultos - TornarControlesVisiveis tem de
458:         *    pula-los, senao o Visible = .T. generico RESSUSCITA um filtro que
459:         *    o legado esconde.
460:         *----------------------------------------------------------------------
461:         THIS.AddObject("lbl_4c_Label2", "Label")
462:         WITH THIS.lbl_4c_Label2
463:             .AutoSize   = .F.
464:             .Top        = 94
465:             .Left       = 468
466:             .Width      = 48
467:             .Height     = 15
468:             .FontName   = "Tahoma"
469:             .FontSize   = 8
470:             .FontItalic = .F.
471:             .Alignment  = 0
472:             .BackStyle  = 0
473:             .ForeColor  = RGB(90, 90, 90)
474:             .Caption    = "Emissor : "
475:             .Visible    = .F.
476:         ENDWITH
477: 
478:         THIS.AddObject("txt_4c_TxtEmissor", "TextBox")
479:         WITH THIS.txt_4c_TxtEmissor
480:             .Top           = 90
481:             .Left          = 520
482:             .Width         = 151
483:             .Height        = 23
484:             .FontName      = "Tahoma"
485:             .FontSize      = 8
486:             .MaxLength     = 10
487:             .SpecialEffect = 1
488:             .ForeColor     = RGB(0, 0, 0)
489:             .Value         = ""
490:             .Visible       = .F.
491:         ENDWITH
492: 
493:         *----------------------------------------------------------------------
494:         * 5. Filtro ORIGINADOR (legado Label7 / txtUsuario)
495:         *
496:         *    Alimenta "a.usualts = COALESCE(NULLIF(?lcUsuario,''),a.usualts)"
497:         *    na query do BO (this_cUsuario). Default do Init legado:

*-- Linhas 537 a 660:
537: 
538:         *-- Lookup do Originador: o legado valida contra a lista de usuarios
539:         *-- cadastrados ao SAIR do campo (Valid), nunca por tecla (regra #47).
540:         BINDEVENT(THIS.txt_4c_TxtUsuario, "LostFocus", THIS, "ValidarUsuarioLostFocus")
541: 
542:         *----------------------------------------------------------------------
543:         * 6. Filtro RESPONSAVEL (legado Label8 / txtUsuResp)
544:         *
545:         *    Alimenta "a.rcontas = COALESCE(NULLIF(?lcResp,''),a.rcontas)" na
546:         *    query do BO (this_cResponsavel). O Valid do legado faz
547:         *    "Select Distinct resp From crSigCdVca Into Cursor Selecao" -
548:         *    SigCdVca.Resp char(20) eh o responsavel pelo titulo.
549:         *----------------------------------------------------------------------
550:         THIS.AddObject("lbl_4c_Label8", "Label")
551:         WITH THIS.lbl_4c_Label8
552:             .AutoSize   = .F.
553:             .Top        = 145
554:             .Left       = 178
555:             .Width      = 73
556:             .Height     = 15
557:             .FontName   = "Tahoma"
558:             .FontSize   = 8
559:             .FontItalic = .F.
560:             .Alignment  = 0
561:             .BackStyle  = 0
562:             .ForeColor  = RGB(90, 90, 90)
563:             .Caption    = "Respons" + CHR(225) + "vel : "
564:         ENDWITH
565: 
566:         THIS.AddObject("txt_4c_TxtUsuResp", "TextBox")
567:         WITH THIS.txt_4c_TxtUsuResp
568:             .Top           = 140
569:             .Left          = 256
570:             .Width         = 96
571:             .Height        = 23
572:             .FontName      = "Tahoma"
573:             .FontSize      = 8
574:             .MaxLength     = 20
575:             .SpecialEffect = 1
576:             .ForeColor     = RGB(0, 0, 0)
577:             .Value         = ""
578:             .ToolTipText   = "Respons" + CHR(225) + "vel pelo t" + CHR(237) + "tulo"
579:         ENDWITH
580:         BINDEVENT(THIS.txt_4c_TxtUsuResp, "LostFocus", THIS, "ValidarUsuRespLostFocus")
581: 
582:         *----------------------------------------------------------------------
583:         * 7. Filtro DEPARTAMENTO (legado Label10 / txtDptResp)
584:         *
585:         *    Alimenta "a.bcontas = COALESCE(NULLIF(?lcDptResp,''),a.bcontas)"
586:         *    na query do BO (this_cDepartamento). O Valid do legado faz
587:         *    "Select Distinct Deptos From crSigCdUsu Into Cursor Selecao" -
588:         *    SigCdUsu.Deptos char(10).
589:         *----------------------------------------------------------------------
590:         THIS.AddObject("lbl_4c_Label10", "Label")
591:         WITH THIS.lbl_4c_Label10
592:             .AutoSize   = .F.
593:             .Top        = 169
594:             .Left       = 170
595:             .Width      = 81
596:             .Height     = 15
597:             .FontName   = "Tahoma"
598:             .FontSize   = 8
599:             .FontItalic = .F.
600:             .Alignment  = 0
601:             .BackStyle  = 0
602:             .ForeColor  = RGB(90, 90, 90)
603:             .Caption    = "Departamento : "
604:         ENDWITH
605: 
606:         THIS.AddObject("txt_4c_TxtDptResp", "TextBox")
607:         WITH THIS.txt_4c_TxtDptResp
608:             .Top           = 165
609:             .Left          = 256
610:             .Width         = 96
611:             .Height        = 23
612:             .FontName      = "Tahoma"
613:             .FontSize      = 8
614:             .MaxLength     = 10
615:             .SpecialEffect = 1
616:             .ForeColor     = RGB(0, 0, 0)
617:             .Value         = ""
618:             .ToolTipText   = "Departamento respons" + CHR(225) + "vel pelo t" + CHR(237) + "tulo"
619:         ENDWITH
620:         BINDEVENT(THIS.txt_4c_TxtDptResp, "LostFocus", THIS, "ValidarDptRespLostFocus")
621: 
622:         *----------------------------------------------------------------------
623:         * 8. Filtro CENTRO DE CUSTO (legado Label3 / getGrupo / getConta /
624:         *    getDConta / Get_class3)
625:         *
626:         *    Grupo (SigCdGcr.Codigos/Descrs) e Conta (SigCdCli.Iclis/Rclis,
627:         *    ligada a SigCdGcr por SigCdCli.Grupos) sao DUAS tabelas, nao uma
628:         *    so - confirmado em Framework\sigacess.PRG (fAcessoContab le
629:         *    SigCdGcr; fAcessoContas le SigCdCli) e no proprio
630:         *    SigCnTitBO.MontarSqlTitulos (scontas/sGrupos/contems/grupems sao
631:         *    colunas de SigMvCpv/SigMvCcr, nao de SigCdGcr/SigCdCli).
632:         *
633:         *    getConta e getDConta sao um PAR com ControlSource compartilhado
634:         *    (o legado resolve um a partir do outro via fAcessoContas) -
635:         *    resolvidos aqui nos handlers de LostFocus de cada campo.
636:         *
637:         *    Get_class3 (1o digito da classe, usado so para agilizar a
638:         *    pesquisa) tem When = Return .F. no legado - o campo NUNCA recebe
639:         *    foco, e por isso nasce com Enabled = .F. e so exibe o valor
640:         *    default de THIS.this_oBusinessObject.this_nDigitoClasse.
641:         *----------------------------------------------------------------------
642:         THIS.AddObject("lbl_4c_Label3", "Label")
643:         WITH THIS.lbl_4c_Label3
644:             .AutoSize   = .F.
645:             .Top        = 194
646:             .Left       = 160
647:             .Width      = 91
648:             .Height     = 15
649:             .FontName   = "Tahoma"
650:             .FontSize   = 8
651:             .FontItalic = .F.
652:             .Alignment  = 0
653:             .BackStyle  = 0
654:             .ForeColor  = RGB(90, 90, 90)
655:             .Caption    = "Centro de Custo : "
656:         ENDWITH
657: 
658:         THIS.AddObject("txt_4c_Grupo", "TextBox")
659:         WITH THIS.txt_4c_Grupo
660:             .Top           = 191

*-- Linhas 669 a 745:
669:             .Value         = ""
670:             .ToolTipText   = "Grupo da conta"
671:         ENDWITH
672:         BINDEVENT(THIS.txt_4c_Grupo, "LostFocus", THIS, "ValidarGrupoLostFocus")
673: 
674:         THIS.AddObject("txt_4c_Conta", "TextBox")
675:         WITH THIS.txt_4c_Conta
676:             .Top           = 191
677:             .Left          = 338
678:             .Width         = 80
679:             .Height        = 23
680:             .FontName      = "Tahoma"
681:             .FontSize      = 8
682:             .MaxLength     = 10
683:             .SpecialEffect = 1
684:             .ForeColor     = RGB(0, 0, 0)
685:             .Value         = ""
686:             .ToolTipText   = "Conta (emitente do t" + CHR(237) + "tulo)"
687:         ENDWITH
688:         BINDEVENT(THIS.txt_4c_Conta, "LostFocus", THIS, "ValidarContaLostFocus")
689: 
690:         THIS.AddObject("txt_4c_DConta", "TextBox")
691:         WITH THIS.txt_4c_DConta
692:             .Top           = 191
693:             .Left          = 420
694:             .Width         = 228
695:             .Height        = 23
696:             .FontName      = "Tahoma"
697:             .FontSize      = 8
698:             .MaxLength     = 50
699:             .SpecialEffect = 1
700:             .ForeColor     = RGB(0, 0, 0)
701:             .Value         = ""
702:             .Enabled       = .T.
703:             .ToolTipText   = "Descri" + CHR(231) + CHR(227) + "o da conta"
704:         ENDWITH
705:         BINDEVENT(THIS.txt_4c_DConta, "LostFocus", THIS, "ValidarDContaLostFocus")
706: 
707:         THIS.AddObject("txt_4c_Class3", "TextBox")
708:         WITH THIS.txt_4c_Class3
709:             .Top           = 191
710:             .Left          = 650
711:             .Width         = 27
712:             .Height        = 23
713:             .FontName      = "Tahoma"
714:             .FontSize      = 8
715:             .MaxLength     = 1
716:             .SpecialEffect = 1
717:             .ForeColor     = RGB(0, 0, 0)
718:             .Enabled       = .F.
719:             .Value         = TRANSFORM(IIF(VARTYPE(THIS.this_oBusinessObject) = "O", ;
720:                 THIS.this_oBusinessObject.this_nDigitoClasse, 5))
721:             .ToolTipText   = "D" + CHR(237) + "gito da classe (somente leitura)"
722:         ENDWITH
723:     ENDPROC
724: 
725:     *==========================================================================
726:     * ObterPeriodoFiltros - numero de dias que o legado soma/subtrai da data
727:     * corrente para montar o periodo inicial de vencimento:
728:     *
729:     *     Thisform.Dt_inicial.Value = Ttod(pData) - goSistema.PerFiltros
730:     *     Thisform.Dt_Final.Value   = Ttod(pData) + goSistema.PerFiltros
731:     *
732:     * DIVERGENCIA DOCUMENTADA: a property PerFiltros do goSistema legado nao
733:     * foi portada para o go_4c_Sistema (start\config.prg) e nao ha coluna
734:     * equivalente no schema, entao nao existe de onde ler o valor configurado.
735:     * Enquanto ela nao existir vale o fallback de 30 dias - os dois campos sao
736:     * editaveis e o filtro so eh aplicado no Processar, logo o impacto eh o
737:     * periodo que a tela SUGERE ao abrir, nunca o resultado da consulta.
738:     * Assim que PerFiltros for acrescentado ao go_4c_Sistema, este metodo passa
739:     * a usa-lo sem precisar de alteracao.
740:     *
741:     * A leitura eh guardada por PEMSTATUS porque ler property ausente de um
742:     * objeto Empty estoura "Property PERFILTROS is not found" em runtime.
743:     *
744:     * Tambem ha divergencia de FONTE da data: o legado usa a data do SERVIDOR
745:     * (podatamgr.GetDatetime()) e aqui vale DATE() (data da estacao), porque

*-- Linhas 797 a 999:
797:     *==========================================================================
798:     * AbrirListaDistinta - equivalente ao fwbuscasel do legado: monta
799:     * "Select Distinct <campo> From <tabela>" num cursor temporario e exibe o
800:     * FormBuscaAuxiliar no modo "cursor ja populado" (API manual, sem segunda
801:     * consulta - CLAUDE.md regra #37/#166). Devolve o valor escolhido, ou ""
802:     * se o usuario cancelou.
803:     *==========================================================================
804:     PROTECTED FUNCTION AbrirListaDistinta(par_cTabela, par_cCampo, par_cWhereExtra, par_cTitulo)
805:         LOCAL loc_cTemp, loc_cSQL, loc_oBusca, loc_cResultado
806: 
807:         loc_cResultado = ""
808:         loc_cTemp      = "cursor_4c_TitListaTemp"
809: 
810:         IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
811:             RETURN loc_cResultado
812:         ENDIF
813: 
814:         IF USED(loc_cTemp)
815:             USE IN (loc_cTemp)
816:         ENDIF
817: 
818:         loc_cSQL = "SELECT DISTINCT " + par_cCampo + " FROM " + par_cTabela + ;
819:             " WHERE " + par_cCampo + " <> " + EscaparSQL("") + ;
820:             IIF(VARTYPE(par_cWhereExtra) = "C" AND !EMPTY(par_cWhereExtra), ;
821:                 " AND " + par_cWhereExtra, "") + ;
822:             " ORDER BY " + par_cCampo
823: 
824:         IF SQLEXEC(gnConnHandle, loc_cSQL, loc_cTemp) > 0 AND USED(loc_cTemp) AND RECCOUNT(loc_cTemp) > 0
825:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar")
826:             loc_oBusca.this_cCursorDestino  = loc_cTemp
827:             loc_oBusca.this_cCampoCodigo    = par_cCampo
828:             loc_oBusca.this_cCampoDescricao = par_cCampo
829:             loc_oBusca.this_cTitulo         = par_cTitulo
830:             loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = par_cTitulo
831:             loc_oBusca.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = par_cTitulo
832:             loc_oBusca.mAddColuna(par_cCampo, "", par_cCampo)
833: 
834:             IF loc_oBusca.Mostrar()
835:                 loc_cResultado = loc_oBusca.cCodigoSelecionado
836:             ENDIF
837:             loc_oBusca.Release()
838:         ENDIF
839: 
840:         IF USED(loc_cTemp)
841:             USE IN (loc_cTemp)
842:         ENDIF
843: 
844:         RETURN loc_cResultado
845:     ENDFUNC
846: 
847:     *==========================================================================
848:     * ValidarUsuarioLostFocus - filtro Originador (txtUsuario do legado).
849:     * Equivalente ao Valid: confere o valor digitado contra SigCdUsu.Usuarios
850:     * e, nao achando, abre a lista de usuarios distintos.
851:     *==========================================================================
852:     PROTECTED PROCEDURE ValidarUsuarioLostFocus()
853:         LOCAL loc_cValor, loc_cEscolhido
854: 
855:         IF THIS.this_lEmLookupFiltro
856:             RETURN
857:         ENDIF
858:         THIS.this_lEmLookupFiltro = .T.
859: 
860:         loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_TxtUsuario.Value))
861:         IF !EMPTY(loc_cValor) AND !THIS.ExisteValorDistinto("SigCdUsu", "Usuarios", loc_cValor)
862:             loc_cEscolhido = THIS.AbrirListaDistinta("SigCdUsu", "Usuarios", "", ;
863:                 "Selecao de Usuario")
864:             IF !EMPTY(loc_cEscolhido)
865:                 THIS.txt_4c_TxtUsuario.Value = loc_cEscolhido
866:             ENDIF
867:         ENDIF
868: 
869:         THIS.this_lEmLookupFiltro = .F.
870:     ENDPROC
871: 
872:     *==========================================================================
873:     * ValidarUsuRespLostFocus - filtro Responsavel (txtUsuResp do legado).
874:     * Equivalente ao Valid: SigCdVca.Resp.
875:     *==========================================================================
876:     PROTECTED PROCEDURE ValidarUsuRespLostFocus()
877:         LOCAL loc_cValor, loc_cEscolhido
878: 
879:         IF THIS.this_lEmLookupFiltro
880:             RETURN
881:         ENDIF
882:         THIS.this_lEmLookupFiltro = .T.
883: 
884:         loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_TxtUsuResp.Value))
885:         IF !EMPTY(loc_cValor) AND !THIS.ExisteValorDistinto("SigCdVca", "Resp", loc_cValor)
886:             loc_cEscolhido = THIS.AbrirListaDistinta("SigCdVca", "Resp", "", ;
887:                 "Selecao de Responsavel")
888:             IF !EMPTY(loc_cEscolhido)
889:                 THIS.txt_4c_TxtUsuResp.Value = loc_cEscolhido
890:             ENDIF
891:         ENDIF
892: 
893:         THIS.this_lEmLookupFiltro = .F.
894:     ENDPROC
895: 
896:     *==========================================================================
897:     * ValidarDptRespLostFocus - filtro Departamento (txtDptResp do legado).
898:     * Equivalente ao Valid: SigCdUsu.Deptos.
899:     *==========================================================================
900:     PROTECTED PROCEDURE ValidarDptRespLostFocus()
901:         LOCAL loc_cValor, loc_cEscolhido
902: 
903:         IF THIS.this_lEmLookupFiltro
904:             RETURN
905:         ENDIF
906:         THIS.this_lEmLookupFiltro = .T.
907: 
908:         loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_TxtDptResp.Value))
909:         IF !EMPTY(loc_cValor) AND !THIS.ExisteValorDistinto("SigCdUsu", "Deptos", loc_cValor)
910:             loc_cEscolhido = THIS.AbrirListaDistinta("SigCdUsu", "Deptos", "", ;
911:                 "Selecao de Departamento")
912:             IF !EMPTY(loc_cEscolhido)
913:                 THIS.txt_4c_TxtDptResp.Value = loc_cEscolhido
914:             ENDIF
915:         ENDIF
916: 
917:         THIS.this_lEmLookupFiltro = .F.
918:     ENDPROC
919: 
920:     *==========================================================================
921:     * AbrirBuscaGrupo - picker de Grupo (SigCdGcr.Codigos/Descrs - tabela
922:     * DIFERENTE de SigCdCli, confirmado em Framework\sigacess.PRG). Preenche
923:     * so getGrupo: esta tela nao exibe a descricao do grupo.
924:     *==========================================================================
925:     PROTECTED PROCEDURE AbrirBuscaGrupo(par_cValorBusca)
926:         LOCAL loc_oBusca
927: 
928:         IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
929:             RETURN
930:         ENDIF
931: 
932:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, "SigCdGcr", ;
933:             "cursor_4c_BuscaGrupo", "Codigos", ;
934:             ALLTRIM(IIF(VARTYPE(par_cValorBusca) = "C", par_cValorBusca, "")), ;
935:             "Selecao de Grupo")
936: 
937:         IF VARTYPE(loc_oBusca) = "O"
938:             IF !loc_oBusca.this_lAchouRegistro
939:                 loc_oBusca.mAddColuna("Codigos", "", "C" + CHR(243) + "digo")
940:                 loc_oBusca.mAddColuna("Descrs", "", "Descri" + CHR(231) + CHR(227) + "o")
941:                 loc_oBusca.Show()
942:             ENDIF
943: 
944:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaGrupo")
945:                 THIS.txt_4c_Grupo.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaGrupo.Codigos, ""))
946:             ENDIF
947: 
948:             IF USED("cursor_4c_BuscaGrupo")
949:                 USE IN cursor_4c_BuscaGrupo
950:             ENDIF
951:             loc_oBusca.Release()
952:         ENDIF
953:     ENDPROC
954: 
955:     *==========================================================================
956:     * ValidarGrupoLostFocus - filtro Grupo da conta (getGrupo do legado).
957:     * Equivalente ao Valid (fAcessoContab): SigCdGcr.Codigos.
958:     *==========================================================================
959:     PROTECTED PROCEDURE ValidarGrupoLostFocus()
960:         LOCAL loc_cValor
961: 
962:         IF THIS.this_lEmLookupFiltro
963:             RETURN
964:         ENDIF
965:         THIS.this_lEmLookupFiltro = .T.
966: 
967:         loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_Grupo.Value))
968:         IF !EMPTY(loc_cValor) AND !THIS.ExisteValorDistinto("SigCdGcr", "Codigos", loc_cValor)
969:             THIS.AbrirBuscaGrupo(loc_cValor)
970:         ENDIF
971: 
972:         THIS.this_lEmLookupFiltro = .F.
973:     ENDPROC
974: 
975:     *==========================================================================
976:     * ObterCampoConta - devolve par_cCampoRetorno de SigCdCli onde
977:     * par_cCampoFiltro = par_cValor (e Grupos = par_cGrupo, quando
978:     * informado). Usado pelos dois lados do par Conta/DConta para resolver um
979:     * a partir do outro, igual ao fAcessoContas(...,'C'|'D',...) do legado.
980:     *==========================================================================
981:     PROTECTED FUNCTION ObterCampoConta(par_cCampoFiltro, par_cValor, par_cCampoRetorno, par_cGrupo)
982:         LOCAL loc_cTemp, loc_cSQL, loc_cResultado
983: 
984:         loc_cResultado = ""
985:         loc_cTemp      = "cursor_4c_TitContaTemp"
986: 
987:         IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0 OR EMPTY(par_cValor)
988:             RETURN loc_cResultado
989:         ENDIF
990: 
991:         IF USED(loc_cTemp)
992:             USE IN (loc_cTemp)
993:         ENDIF
994: 
995:         loc_cSQL = "SELECT TOP 1 " + par_cCampoRetorno + " FROM SigCdCli WHERE " + ;
996:             par_cCampoFiltro + " = " + EscaparSQL(par_cValor)
997:         IF VARTYPE(par_cGrupo) = "C" AND !EMPTY(par_cGrupo)
998:             loc_cSQL = loc_cSQL + " AND Grupos = " + EscaparSQL(par_cGrupo)
999:         ENDIF

*-- Linhas 1015 a 1176:
1015:     * preenchido. Preenche getConta E getDConta com a linha escolhida -
1016:     * reproduz o 5o/6o parametro por-referencia do fAcessoContas legado.
1017:     *==========================================================================
1018:     PROTECTED PROCEDURE AbrirBuscaConta(par_cCampoBusca, par_cValorBusca)
1019:         LOCAL loc_oBusca, loc_cFiltro, loc_cCampo, loc_cValor
1020: 
1021:         IF TYPE("gnConnHandle") != "N" OR gnConnHandle <= 0
1022:             RETURN
1023:         ENDIF
1024: 
1025:         loc_cCampo = IIF(VARTYPE(par_cCampoBusca) = "C" AND !EMPTY(par_cCampoBusca), par_cCampoBusca, "Iclis")
1026:         loc_cValor = IIF(VARTYPE(par_cValorBusca) = "C", par_cValorBusca, "")
1027: 
1028:         loc_cFiltro = ""
1029:         IF !EMPTY(ALLTRIM(THIS.txt_4c_Grupo.Value))
1030:             loc_cFiltro = "Grupos = " + EscaparSQL(ALLTRIM(THIS.txt_4c_Grupo.Value))
1031:         ENDIF
1032: 
1033:         loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, "SigCdCli", ;
1034:             "cursor_4c_BuscaConta", loc_cCampo, loc_cValor, "Selecao de Conta", ;
1035:             .F., .F., loc_cFiltro)
1036: 
1037:         IF VARTYPE(loc_oBusca) = "O"
1038:             IF !loc_oBusca.this_lAchouRegistro
1039:                 loc_oBusca.mAddColuna("Iclis", "", "Conta")
1040:                 loc_oBusca.mAddColuna("Rclis", "", "Descricao")
1041:                 loc_oBusca.Show()
1042:             ENDIF
1043: 
1044:             IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaConta")
1045:                 THIS.txt_4c_Conta.Value  = ALLTRIM(TratarNulo(cursor_4c_BuscaConta.Iclis, ""))
1046:                 THIS.txt_4c_DConta.Value = ALLTRIM(TratarNulo(cursor_4c_BuscaConta.Rclis, ""))
1047:             ENDIF
1048: 
1049:             IF USED("cursor_4c_BuscaConta")
1050:                 USE IN cursor_4c_BuscaConta
1051:             ENDIF
1052:             loc_oBusca.Release()
1053:         ENDIF
1054:     ENDPROC
1055: 
1056:     *==========================================================================
1057:     * ValidarContaLostFocus - getConta.Valid do legado. Resolve a descricao
1058:     * (getDConta) a partir do codigo digitado, restrito ao Grupo corrente;
1059:     * nao achando, abre o picker. getDConta so aceita digitacao quando
1060:     * getConta esta vazio (equivalente ao getDConta.When do legado).
1061:     *==========================================================================
1062:     PROTECTED PROCEDURE ValidarContaLostFocus()
1063:         LOCAL loc_cValor, loc_cDesc
1064: 
1065:         IF THIS.this_lEmLookupFiltro
1066:             RETURN
1067:         ENDIF
1068:         THIS.this_lEmLookupFiltro = .T.
1069: 
1070:         loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_Conta.Value))
1071: 
1072:         IF EMPTY(loc_cValor)
1073:             THIS.txt_4c_DConta.Value = ""
1074:         ELSE
1075:             loc_cDesc = THIS.ObterCampoConta("Iclis", loc_cValor, "Rclis", ALLTRIM(THIS.txt_4c_Grupo.Value))
1076:             IF !EMPTY(loc_cDesc)
1077:                 THIS.txt_4c_DConta.Value = loc_cDesc
1078:             ELSE
1079:                 THIS.txt_4c_DConta.Value = ""
1080:                 THIS.AbrirBuscaConta("Iclis", loc_cValor)
1081:             ENDIF
1082:         ENDIF
1083: 
1084:         THIS.txt_4c_DConta.Enabled = EMPTY(ALLTRIM(THIS.txt_4c_Conta.Value))
1085: 
1086:         THIS.this_lEmLookupFiltro = .F.
1087:     ENDPROC
1088: 
1089:     *==========================================================================
1090:     * ValidarDContaLostFocus - getDConta.Valid do legado (busca reversa pela
1091:     * descricao). So roda quando o campo esta habilitado (getConta vazio).
1092:     *==========================================================================
1093:     PROTECTED PROCEDURE ValidarDContaLostFocus()
1094:         LOCAL loc_cValor, loc_cCodigo
1095: 
1096:         IF THIS.this_lEmLookupFiltro OR !THIS.txt_4c_DConta.Enabled
1097:             RETURN
1098:         ENDIF
1099:         THIS.this_lEmLookupFiltro = .T.
1100: 
1101:         loc_cValor = ALLTRIM(UPPER(THIS.txt_4c_DConta.Value))
1102: 
1103:         IF EMPTY(loc_cValor)
1104:             THIS.txt_4c_Conta.Value = ""
1105:         ELSE
1106:             loc_cCodigo = THIS.ObterCampoConta("Rclis", loc_cValor, "Iclis", ALLTRIM(THIS.txt_4c_Grupo.Value))
1107:             IF !EMPTY(loc_cCodigo)
1108:                 THIS.txt_4c_Conta.Value = loc_cCodigo
1109:             ELSE
1110:                 THIS.AbrirBuscaConta("Rclis", loc_cValor)
1111:             ENDIF
1112:         ENDIF
1113: 
1114:         THIS.this_lEmLookupFiltro = .F.
1115:     ENDPROC
1116: 
1117:     *==========================================================================
1118:     * ConfigurarBotoesAcao - cria os botoes de acao do legado, todos filhos
1119:     * DIRETOS do form (o SCX nao tem container de botoes).
1120:     *
1121:     * O SCX legado tem CommandButton Processar / Movimento / Impressao / Excel
1122:     * e o CommandGroup SAIDA (1 botao, Cancel = .T.). Nao existe Incluir /
1123:     * Visualizar / Alterar / Excluir / Buscar nesta tela: ela eh de CONSULTA,
1124:     * e inventar os botoes CRUD canonicos violaria o PILAR 1 (alem de cairem
1125:     * em Left = 542..932, por cima dos botoes reais).
1126:     *
1127:     * Geometria, fonte, icone e tooltip transcritos do dump (Top = 3, 75x75,
1128:     * Comic Sans MS 8 bold italic, PicturePosition = 13, ForeColor 90,90,90
1129:     * sobre BackColor branco). CommandButton SOLTO com .Picture leva
1130:     * .Themes = .T. + .DisabledPicture (CorretorAutomatico #99) - sem isso o
1131:     * icone some quando o botao eh desabilitado; Buttons(N) DENTRO de
1132:     * CommandGroup mantem .Themes = .F., que eh o canonico do framework.
1133:     *
1134:     * Os handlers de Click entram nas fases de eventos.
1135:     *==========================================================================
1136:     PROTECTED PROCEDURE ConfigurarBotoesAcao()
1137: 
1138:         *-- CmdProcessar (legado SIGCNTIT.CmdProcessar) - recarrega a grade
1139:         THIS.AddObject("cmd_4c_CmdProcessar", "CommandButton")
1140:         WITH THIS.cmd_4c_CmdProcessar
1141:             .Top             = 3
1142:             .Left            = 817
1143:             .Width           = 75
1144:             .Height          = 75
1145:             .FontName        = "Comic Sans MS"
1146:             .FontSize        = 8
1147:             .FontBold        = .T.
1148:             .FontItalic      = .T.
1149:             .Caption         = "\<Processar"
1150:             .Picture         = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
1151:             .DisabledPicture = gc_4c_CaminhoIcones + "geral_processar_60.jpg"
1152:             .PicturePosition = 13
1153:             .Alignment       = 2
1154:             .ForeColor       = RGB(90, 90, 90)
1155:             .BackColor       = RGB(255, 255, 255)
1156:             .Themes          = .T.
1157:             .WordWrap        = .T.
1158:             .AutoSize        = .F.
1159:             .MousePointer    = 15
1160:             .ToolTipText     = "Processamento"
1161:         ENDWITH
1162: 
1163:         *-- CmdMovimento (legado SIGCNTIT.CmdMovimento) - abre o movimento do titulo
1164:         THIS.AddObject("cmd_4c_CmdMovimento", "CommandButton")
1165:         WITH THIS.cmd_4c_CmdMovimento
1166:             .Top             = 3
1167:             .Left            = 893
1168:             .Width           = 75
1169:             .Height          = 75
1170:             .FontName        = "Comic Sans MS"
1171:             .FontSize        = 8
1172:             .FontBold        = .T.
1173:             .FontItalic      = .T.
1174:             .Caption         = "\<Movimento"
1175:             .Picture         = gc_4c_CaminhoIcones + "geral_configuracao_60.jpg"
1176:             .DisabledPicture = gc_4c_CaminhoIcones + "geral_configuracao_60.jpg"

*-- Linhas 1272 a 1335:
1272:             ENDWITH
1273:         ENDWITH
1274: 
1275:         *-- Handlers de Click dos botoes de acao (regra CLAUDE.md #8/BINDEVENT
1276:         *-- requer metodo PUBLIC - nenhum destes leva PROTECTED).
1277:         BINDEVENT(THIS.cmd_4c_CmdProcessar, "Click", THIS, "BtnProcessarClick")
1278:         BINDEVENT(THIS.cmd_4c_CmdMovimento, "Click", THIS, "BtnMovimentoClick")
1279:         BINDEVENT(THIS.cmd_4c_IDoc, "Click", THIS, "BtnImprimirClick")
1280:         BINDEVENT(THIS.cmd_4c_BtnExcel, "Click", THIS, "BtnExcelClick")
1281:         BINDEVENT(THIS.cmg_4c_Saida.Buttons(1), "Click", THIS, "BtnSairClick")
1282:     ENDPROC
1283: 
1284:     *==========================================================================
1285:     * ConfigurarPaginaLista - cria a grade de titulos (legado grdTitulos), que
1286:     * eh a LISTA desta tela. Como o legado nao tem PageFrame, a grade eh filha
1287:     * DIRETA do form, com a geometria do dump (Top 227 / Left 26 / 1146x428).
1288:     *
1289:     * Aqui entram SO as propriedades que nao dependem de dado: RecordSource,
1290:     * ControlSource, Width das colunas e Caption dos headers ficam em
1291:     * VincularGrade(), chamada depois que o cursor existe. Amarrar
1292:     * ControlSource a um cursor inexistente derruba o Init e a tela nao abre
1293:     * (CLAUDE.md regra #41).
1294:     *==========================================================================
1295:     PROTECTED PROCEDURE ConfigurarPaginaLista()
1296:         LOCAL loc_oGrid, loc_nCol, loc_oColuna
1297: 
1298:         THIS.AddObject("grd_4c_Dados", "Grid")
1299:         loc_oGrid = THIS.grd_4c_Dados
1300: 
1301:         WITH loc_oGrid
1302:             .Top                = 227
1303:             .Left               = 26
1304:             .Width              = 1146
1305:             .Height             = 428
1306:             .ColumnCount        = 15
1307:             .RowHeight          = 17
1308:             .ScrollBars         = 3
1309:             .FontName           = "Tahoma"
1310:             .FontSize           = 8
1311:             .GridLineColor      = RGB(238, 238, 238)
1312:             .AllowAutoColumnFit = 2
1313:             *-- Grade de consulta: sem as barras laterais de marcacao
1314:             .RecordMark         = .F.
1315:             .DeleteMark         = .F.
1316:         ENDWITH
1317: 
1318:         *-- Propriedades comuns a TODAS as 15 colunas, conforme o dump:
1319:         *-- colunas travadas (Movable/Resizable = .F.), somente leitura, e o
1320:         *-- Text1 sem borda e sem margem sobre fundo branco.
1321:         FOR loc_nCol = 1 TO 15
1322:             loc_oColuna = EVALUATE("loc_oGrid.Column" + TRANSFORM(loc_nCol))
1323:             WITH loc_oColuna
1324:                 .FontName  = "Tahoma"
1325:                 .FontSize  = 8
1326:                 .Movable   = .F.
1327:                 .Resizable = .F.
1328:                 .ReadOnly  = .T.
1329:                 .Visible   = .T.
1330:                 WITH .Header1
1331:                     .FontName  = "Tahoma"
1332:                     .FontSize  = 8
1333:                     .Alignment = 2
1334:                     .ForeColor = RGB(90, 90, 90)
1335:                 ENDWITH

*-- Linhas 1350 a 1419:
1350: 
1351:         *-- AfterRowColChange do legado (grdTitulos): materializa o titulo
1352:         *-- corrente no BO e recalcula a disponibilidade do botao Movimento.
1353:         BINDEVENT(loc_oGrid, "AfterRowColChange", THIS, "GradeAfterRowColChange")
1354:     ENDPROC
1355: 
1356:     *==========================================================================
1357:     * FormatarGridLista - formatacao visual da grade. Chamada SEMPRE antes de
1358:     * reaplicar Column.Width: o SetAll de fonte faz o VFP9 recalcular as
1359:     * larguras para o default, entao as larguras do dump tem de vir DEPOIS
1360:     * (CLAUDE.md regra #35c).
1361:     *==========================================================================
1362:     PROTECTED PROCEDURE FormatarGridLista(par_oGrid)
1363:         WITH par_oGrid
1364:             .FontName = "Tahoma"
1365:             .FontSize = 8
1366:         ENDWITH
1367:     ENDPROC
1368: 
1369:     *==========================================================================
1370:     * VincularGrade - liga a grade ao cursor_4c_Titulos (legado crTitulos) e
1371:     * reaplica tudo o que o rebind reseta. Transcreve o bloco
1372:     * "With Thisform.grdTitulos" do metodo atualizagrade do legado.
1373:     *
1374:     * ORDEM (CLAUDE.md regras #35c e #41): RecordSource -> ControlSource ->
1375:     * formatacao de fonte -> Width -> Header1.Caption -> cores dinamicas.
1376:     * A coluna Juros nao tem coluna no cursor: o ControlSource dela eh a
1377:     * EXPRESSAO de calculo do legado, transcrita literalmente.
1378:     *==========================================================================
1379:     PROTECTED PROCEDURE VincularGrade()
1380:         LOCAL loc_oGrid, loc_cDinForeColor, loc_cDinBackColor
1381: 
1382:         IF !USED("cursor_4c_Titulos")
1383:             RETURN .F.
1384:         ENDIF
1385: 
1386:         loc_oGrid = THIS.grd_4c_Dados
1387: 
1388:         WITH loc_oGrid
1389:             .RecordSource = ""
1390:             .ColumnCount  = 15
1391:             .RecordSource = "cursor_4c_Titulos"
1392: 
1393:             .Column1.ControlSource  = "cursor_4c_Titulos.Emps"
1394:             .Column2.ControlSource  = "cursor_4c_Titulos.Titulos"
1395:             .Column3.ControlSource  = "cursor_4c_Titulos.Emissor"
1396:             .Column4.ControlSource  = "cursor_4c_Titulos.Vencs"
1397:             .Column5.ControlSource  = "cursor_4c_Titulos.Valors"
1398:             .Column6.ControlSource  = "cursor_4c_Titulos.VlPagar"
1399:             .Column7.ControlSource  = "cursor_4c_Titulos.Moedas"
1400:             .Column8.ControlSource  = "cursor_4c_Titulos.TitBans"
1401:             .Column9.ControlSource  = "cursor_4c_Titulos.Dias"
1402:             *-- Legado: Iif(Valors - ValPags = 0, 0, Round((Valors * (1 + (Juros/100))
1403:             *-- ^ (date() - Ttod(Vencs))) - Valors, 2)) - juros compostos por dia de
1404:             *-- atraso. TTOD aqui eh valido: Vencs eh coluna datetime vinda do SQLEXEC.
1405:             .Column10.ControlSource = "IIF(cursor_4c_Titulos.Valors - cursor_4c_Titulos.ValPags = 0, 0, " + ;
1406:                 "ROUND((cursor_4c_Titulos.Valors * (1 + (cursor_4c_Titulos.Juros / 100)) ^ " + ;
1407:                 "(DATE() - TTOD(cursor_4c_Titulos.Vencs))) - cursor_4c_Titulos.Valors, 2))"
1408:             .Column11.ControlSource = "cursor_4c_Titulos.UsuConfs"
1409:             .Column12.ControlSource = "cursor_4c_Titulos.Dopcs"
1410:             .Column13.ControlSource = "cursor_4c_Titulos.UsuAlts"
1411:             .Column14.ControlSource = "cursor_4c_Titulos.bContas"
1412:             .Column15.ControlSource = "cursor_4c_Titulos.rContas"
1413:         ENDWITH
1414: 
1415:         *-- Fonte ANTES das larguras (o SetAll reseta Column.Width)
1416:         THIS.FormatarGridLista(loc_oGrid)
1417: 
1418:         WITH loc_oGrid
1419:             .Column1.Width  = 31

*-- Linhas 1479 a 1840:
1479:     * classe) para as propriedades de filtro do BO, ANTES de qualquer busca.
1480:     *
1481:     * Sem este passo, BuscarTitulos() rodaria sempre com as propriedades no
1482:     * estado em que CREATEOBJECT("SigCnTitBO") as inicializa ({} / ""),
1483:     * ignorando tudo o que o usuario digitou nos filtros - a grade sempre
1484:     * devolveria o mesmo resultado (so pelo periodo default), nao importa o
1485:     * que o usuario preenchesse em Originador/Responsavel/Departamento/
1486:     * Grupo/Conta. Chamado pelo funil unico CarregarLista(), nunca pelos
1487:     * handlers de Click direto (regra #40/#41 - a sincronizacao mora no
1488:     * funil, nao em cada caller).
1489:     *
1490:     * NAO ha BOParaForm() correspondente: diferente do padrao CRUD (onde o
1491:     * BO guarda o registro carregado e o form espelha de volta os campos),
1492:     * aqui os filtros SO existem na tela - a BO nunca "possui" um estado de
1493:     * filtro persistido para refletir de volta, e os defaults de abertura
1494:     * (periodo de vencimento, Originador = usuario logado) ja sao escritos
1495:     * DIRETO nos controles por ConfigurarPaginaDados(), uma unica vez.
1496:     *==========================================================================
1497:     PROTECTED PROCEDURE FormParaBO()
1498:         LOCAL loc_oBO
1499:         loc_oBO = THIS.this_oBusinessObject
1500: 
1501:         IF VARTYPE(loc_oBO) != "O"
1502:             RETURN
1503:         ENDIF
1504: 
1505:         loc_oBO.this_dDataInicial  = ConverterParaData(THIS.txt_4c_Dt_inicial.Value)
1506:         loc_oBO.this_dDataFinal    = ConverterParaData(THIS.txt_4c_Dt_final.Value)
1507:         loc_oBO.this_cUsuario      = ALLTRIM(THIS.txt_4c_TxtUsuario.Value)
1508:         loc_oBO.this_cResponsavel  = ALLTRIM(THIS.txt_4c_TxtUsuResp.Value)
1509:         loc_oBO.this_cDepartamento = ALLTRIM(THIS.txt_4c_TxtDptResp.Value)
1510:         loc_oBO.this_cGrupo        = ALLTRIM(THIS.txt_4c_Grupo.Value)
1511:         loc_oBO.this_cConta        = ALLTRIM(THIS.txt_4c_Conta.Value)
1512:         loc_oBO.this_cDescConta    = ALLTRIM(THIS.txt_4c_DConta.Value)
1513:         loc_oBO.this_nDigitoClasse = IIF(VARTYPE(THIS.txt_4c_Class3.Value) = "N", ;
1514:             THIS.txt_4c_Class3.Value, VAL(THIS.txt_4c_Class3.Value))
1515:     ENDPROC
1516: 
1517:     *==========================================================================
1518:     * CarregarLista - funil UNICO de carga da grade (legado: metodo
1519:     * atualizagrade). Copia os filtros da tela para o BO (FormParaBO) e manda
1520:     * executar a UNION SigMvCpv + SigMvCcr com os filtros correntes, religando
1521:     * a grade ao cursor resultante.
1522:     *
1523:     * PUBLIC de proposito: o harness de teste chama THIS.oForm.CarregarLista()
1524:     * de FORA da classe (CLAUDE.md regra #3).
1525:     *==========================================================================
1526:     PROCEDURE CarregarLista()
1527:         LOCAL loc_lSucesso, loc_oErro
1528:         loc_lSucesso = .F.
1529: 
1530:         TRY
1531:             IF VARTYPE(THIS.this_oBusinessObject) != "O"
1532:                 MsgErro("Objeto de neg" + CHR(243) + "cio n" + CHR(227) + ;
1533:                         "o dispon" + CHR(237) + "vel.", "Erro em CarregarLista")
1534:             ELSE
1535:                 THIS.FormParaBO()
1536:                 *-- O BO resolve sozinho a lista de empresas com acesso
1537:                 *-- (CapturarEmpresasAcesso) quando ela ainda nao foi montada.
1538:                 IF THIS.this_oBusinessObject.BuscarTitulos()
1539:                     loc_lSucesso = THIS.VincularGrade()
1540:                 ENDIF
1541:             ENDIF
1542:         CATCH TO loc_oErro
1543:             MsgErro(loc_oErro.Message + CHR(13) + ;
1544:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1545:                     "Procedure: " + loc_oErro.Procedure, ;
1546:                     "Erro em CarregarLista")
1547:         ENDTRY
1548: 
1549:         RETURN loc_lSucesso
1550:     ENDPROC
1551: 
1552:     *==========================================================================
1553:     * GradeAfterRowColChange - AfterRowColChange do legado (grdTitulos).
1554:     * Materializa o titulo da linha corrente no BO (equivalente ao bloco
1555:     * "lcEmpr = crTitulos.Emps / ..." repetido no legado) e recalcula se o
1556:     * botao Movimento deve ficar habilitado, cacheando o caso identificado em
1557:     * THIS.this_nCasoMovimento para BtnMovimentoClick reusar sem reconsultar.
1558:     *
1559:     * PUBLIC: exigido por BINDEVENT (CLAUDE.md regra #3); recebe o parametro
1560:     * do evento mesmo sem usa-lo (a leitura eh sempre da linha CORRENTE).
1561:     *==========================================================================
1562:     PROCEDURE GradeAfterRowColChange(par_nColIndex)
1563:         IF VARTYPE(THIS.this_oBusinessObject) != "O"
1564:             RETURN
1565:         ENDIF
1566: 
1567:         THIS.this_oBusinessObject.CarregarDoCursor("cursor_4c_Titulos")
1568: 
1569:         THIS.this_nCasoMovimento = THIS.this_oBusinessObject.ObterCasoMovimento( ;
1570:             THIS.this_oBusinessObject.this_cEmps, THIS.this_oBusinessObject.this_cDopes, ;
1571:             THIS.this_oBusinessObject.this_nNumes, THIS.this_oBusinessObject.this_cDopcs, ;
1572:             THIS.this_oBusinessObject.this_nNumcs, THIS.this_oBusinessObject.this_cVOpers, ;
1573:             THIS.this_oBusinessObject.this_nNopers)
1574: 
1575:         THIS.cmd_4c_CmdMovimento.Enabled = (THIS.this_nCasoMovimento > 0)
1576:     ENDPROC
1577: 
1578:     *==========================================================================
1579:     * BtnProcessarClick - CmdProcessar.Click do legado: so recarrega a grade
1580:     * se o periodo de vencimento (Dt_inicial/Dt_final) estiver preenchido.
1581:     *==========================================================================
1582:     PROCEDURE BtnProcessarClick()
1583:         IF EMPTY(THIS.txt_4c_Dt_inicial.Value) OR EMPTY(THIS.txt_4c_Dt_final.Value)
1584:             MsgAviso("Favor informar o Vencimento.", "Aten" + CHR(231) + CHR(227) + "o")
1585:             RETURN
1586:         ENDIF
1587: 
1588:         THIS.CarregarLista()
1589:     ENDPROC
1590: 
1591:     *==========================================================================
1592:     * BtnMovimentoClick - CmdMovimento.Click do legado: abre a tela que
1593:     * "anexou" o titulo corrente, conforme o caso identificado pela ultima
1594:     * GradeAfterRowColChange() (cacheado em THIS.this_nCasoMovimento, mesma
1595:     * ordem de prioridade do Case legado - SigCnTitBO.ObterCasoMovimento).
1596:     *
1597:     * Formpgr/Formsigmvcab/Formlch (casos 1/2/4) foram migrados como
1598:     * cadastros CRUD genericos e seu Init() nao aceita parametros - abrem na
1599:     * Lista, sem navegar direto ao registro que o legado abriria. FormPgb/
1600:     * FormSigMvExp/FormSigMvPdt (casos 2-sem-acesso/5/6) aceitam os mesmos
1601:     * parametros do "Do Form" legado e navegam direto ao registro.
1602:     *
1603:     * O caso 3 (acesso liberado por operacao) abriria SigPgTit no legado, que
1604:     * ainda nao foi migrada - mensagem honesta em vez de tela quebrada.
1605:     *
1606:     * O WExist('FORM_') do legado (impede abrir SigMvCab com outra tela de
1607:     * Movimentacao de Estoque ja aberta) usa convencao de nome de janela que
1608:     * o sistema novo nao tem - omitido.
1609:     *==========================================================================
1610:     PROCEDURE BtnMovimentoClick()
1611:         LOCAL loc_oForm, loc_oErro, loc_oBO
1612: 
1613:         IF !THIS.cmd_4c_CmdMovimento.Enabled
1614:             RETURN
1615:         ENDIF
1616: 
1617:         loc_oBO   = THIS.this_oBusinessObject
1618:         loc_oForm = .NULL.
1619: 
1620:         TRY
1621:             DO CASE
1622:             CASE THIS.this_nCasoMovimento = 1
1623:                 *-- Ja gerou pagamento/recebimento (SigCdPgr)
1624:                 loc_oForm = CREATEOBJECT("Formpgr")
1625: 
1626:             CASE THIS.this_nCasoMovimento = 2
1627:                 *-- Ja gerou lancamento de estoque (SigMvCab)
1628:                 IF fChecaAcesso("SIGOPIND", "ALTMOV")
1629:                     loc_oForm = CREATEOBJECT("Formsigmvcab")
1630:                     THIS.cmd_4c_CmdMovimento.Enabled = .F.
1631:                 ELSE
1632:                     loc_oForm = CREATEOBJECT("FormSigMvExp", loc_oBO.this_cDopes, "C", ;
1633:                         loc_oBO.this_nNumes, loc_oBO.this_cEmps, .T.)
1634:                 ENDIF
1635: 
1636:             CASE THIS.this_nCasoMovimento = 3
1637:                 *-- Acesso liberado por operacao - destino legado SigPgTit
1638:                 MsgAviso("Tela de Baixa de T" + CHR(237) + "tulos (SigPgTit) ainda n" + CHR(227) + ;
1639:                     "o foi migrada.", "Indispon" + CHR(237) + "vel")
1640: 
1641:             CASE THIS.this_nCasoMovimento = 4
1642:                 *-- Cheque emitido para a operacao (SigCqChm)
1643:                 loc_oForm = CREATEOBJECT("Formlch")
1644: 
1645:             CASE THIS.this_nCasoMovimento = 5
1646:                 *-- Lancamento de contabilidade (SigPrCtb)
1647:                 loc_oForm = CREATEOBJECT("FormPgb", loc_oBO.this_cEmps, loc_oBO.this_cDopes, loc_oBO.this_nNumes)
1648: 
1649:             CASE THIS.this_nCasoMovimento = 6
1650:                 *-- Necessidade de caixa (SigCdNec)
1651:                 loc_oForm = CREATEOBJECT("FormSigMvPdt", loc_oBO.this_cDopes, "C", ;
1652:                     loc_oBO.this_nNumes, loc_oBO.this_cEmps, .T.)
1653:             ENDCASE
1654:         CATCH TO loc_oErro
1655:             MsgErro(loc_oErro.Message + CHR(13) + ;
1656:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1657:                 "Procedure: " + loc_oErro.Procedure, "Erro em BtnMovimentoClick")
1658:             loc_oForm = .NULL.
1659:         ENDTRY
1660: 
1661:         *-- Show() FORA do TRY (CLAUDE.md regra #29): form filho modal
1662:         *-- bloqueia, e erro de runtime dentro dele nao pode derrubar esta
1663:         *-- referencia local e fechar FormSigCnTit sozinho.
1664:         IF VARTYPE(loc_oForm) = "O"
1665:             loc_oForm.Show()
1666:         ENDIF
1667:     ENDPROC
1668: 
1669:     *==========================================================================
1670:     * BtnImprimirClick - iDoc.Click do legado: abre a impressao do documento
1671:     * do titulo corrente (FormSigReIdt), exigindo Emps/Dopcs/Numcs validos.
1672:     *==========================================================================
1673:     PROCEDURE BtnImprimirClick()
1674:         LOCAL loc_oForm, loc_oErro, loc_oBO
1675: 
1676:         loc_oBO = THIS.this_oBusinessObject
1677: 
1678:         IF VARTYPE(loc_oBO) != "O" OR EMPTY(loc_oBO.this_cEmps) OR ;
1679:                 EMPTY(loc_oBO.this_cDopcs) OR loc_oBO.this_nNumcs = 0
1680:             RETURN
1681:         ENDIF
1682: 
1683:         loc_oForm = .NULL.
1684:         TRY
1685:             loc_oForm = CREATEOBJECT("FormSigReIdt", THIS, loc_oBO.this_cEmps, ;
1686:                 loc_oBO.this_cDopcs, loc_oBO.this_cTitulos, loc_oBO.this_nNumcs, "")
1687:         CATCH TO loc_oErro
1688:             MsgErro(loc_oErro.Message + CHR(13) + ;
1689:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1690:                 "Procedure: " + loc_oErro.Procedure, "Erro em BtnImprimirClick")
1691:             loc_oForm = .NULL.
1692:         ENDTRY
1693: 
1694:         IF VARTYPE(loc_oForm) = "O"
1695:             loc_oForm.Show()
1696:         ENDIF
1697:     ENDPROC
1698: 
1699:     *==========================================================================
1700:     * BtnExcelClick - btnExcel.Click do legado: exporta a grade corrente para
1701:     * planilha (XLS) ou texto delimitado, conforme a extensao escolhida no
1702:     * dialogo de salvar (PUTFILE() eh o equivalente nativo do PutFile legado).
1703:     * A gravacao real (COPY TO) fica em SigCnTitBO.ExportarParaExcel().
1704:     *==========================================================================
1705:     PROCEDURE BtnExcelClick()
1706:         LOCAL loc_cArquivo, loc_oBO
1707: 
1708:         loc_oBO = THIS.this_oBusinessObject
1709: 
1710:         IF VARTYPE(loc_oBO) != "O" OR !USED("cursor_4c_Titulos") OR RECCOUNT("cursor_4c_Titulos") = 0
1711:             MsgAviso("N" + CHR(227) + "o h" + CHR(225) + " dados para exportar.", ;
1712:                 "Aten" + CHR(231) + CHR(227) + "o")
1713:             RETURN
1714:         ENDIF
1715: 
1716:         loc_cArquivo = PUTFILE("Nome da Planilha", "", "XLS;TXT")
1717:         IF EMPTY(loc_cArquivo)
1718:             RETURN
1719:         ENDIF
1720: 
1721:         IF !fVerificaPasta(loc_cArquivo, 2)
1722:             MsgErro("Falha na Gera" + CHR(231) + CHR(227) + "o da Planilha. Verifique o Diret" + ;
1723:                 CHR(243) + "rio.", "Gera" + CHR(231) + CHR(227) + "o de Planilha")
1724:             RETURN
1725:         ENDIF
1726: 
1727:         IF loc_oBO.ExportarParaExcel(loc_cArquivo)
1728:             MsgInfo("Planilha Gerada Com Sucesso", "Gera" + CHR(231) + CHR(227) + "o de Planilha")
1729:         ELSE
1730:             *-- ExportarParaExcel ja exibe o MsgErro tecnico no CATCH dele
1731:             *-- (this_cMensagemErro preenchido); so avisar aqui se NAO exibiu.
1732:             IF EMPTY(loc_oBO.this_cMensagemErro)
1733:                 MsgErro("Falha na Gera" + CHR(231) + CHR(227) + "o da Planilha. Verifique o Diret" + ;
1734:                     CHR(243) + "rio.", "Gera" + CHR(231) + CHR(227) + "o de Planilha")
1735:             ENDIF
1736:         ENDIF
1737:     ENDPROC
1738: 
1739:     *==========================================================================
1740:     * BtnSairClick - SAIDA.CANCELA.Click do legado: fecha a tela.
1741:     *==========================================================================
1742:     PROCEDURE BtnSairClick()
1743:         THIS.Release()
1744:     ENDPROC
1745: 
1746:     *==========================================================================
1747:     * AplicarOrdemTabulacao - reproduz o TabIndex do dump legado.
1748:     *
1749:     * Roda como ULTIMO passo da montagem, depois de TODO AddObject: o VFP9
1750:     * limita o TabIndex ao numero de controles ja existentes no container,
1751:     * entao atribuir junto com a criacao de cada controle deixaria os indices
1752:     * altos silenciosamente achatados.
1753:     *==========================================================================
1754:     PROTECTED PROCEDURE AplicarOrdemTabulacao()
1755:         *-- Bloco de filtros (TabIndex 1..18 do dump). lbl_4c_Label2 e
1756:         *-- txt_4c_TxtEmissor (6 e 7) tambem recebem o indice do legado mesmo
1757:         *-- ocultos: Visible = .F. ja os tira da navegacao, e manter o numero
1758:         *-- evita renumerar o resto quando o filtro for reativado.
1759:         THIS.lbl_4c_Label1.TabIndex        = 1
1760:         THIS.lbl_4c_Say1.TabIndex          = 2
1761:         THIS.txt_4c_Dt_inicial.TabIndex    = 3
1762:         THIS.lbl_4c_Say2.TabIndex          = 4
1763:         THIS.txt_4c_Dt_final.TabIndex      = 5
1764:         THIS.lbl_4c_Label2.TabIndex        = 6
1765:         THIS.txt_4c_TxtEmissor.TabIndex    = 7
1766:         THIS.lbl_4c_Label7.TabIndex        = 8
1767:         THIS.txt_4c_TxtUsuario.TabIndex    = 9
1768:         THIS.lbl_4c_Label8.TabIndex        = 10
1769:         THIS.txt_4c_TxtUsuResp.TabIndex    = 11
1770:         THIS.lbl_4c_Label10.TabIndex       = 12
1771:         THIS.txt_4c_TxtDptResp.TabIndex    = 13
1772:         THIS.lbl_4c_Label3.TabIndex        = 14
1773:         THIS.txt_4c_Grupo.TabIndex         = 15
1774:         THIS.txt_4c_Conta.TabIndex         = 16
1775:         THIS.txt_4c_DConta.TabIndex        = 17
1776:         *-- Get_class3 compartilha o ultimo indice do bloco: o campo nasce
1777:         *-- Enabled = .F. (regra do When = Return .F. do legado) e nunca
1778:         *-- entra na navegacao por TAB de verdade.
1779:         THIS.txt_4c_Class3.TabIndex        = 17
1780:         THIS.cnt_4c_Legenda.TabIndex       = 18
1781: 
1782:         THIS.cmd_4c_CmdProcessar.TabIndex  = 19
1783:         THIS.cmd_4c_BtnExcel.TabIndex      = 20
1784:         THIS.cmd_4c_IDoc.TabIndex          = 21
1785:         THIS.cmg_4c_Saida.TabIndex         = 22
1786:         THIS.grd_4c_Dados.TabIndex         = 23
1787:         *-- CmdMovimento compartilha o TabIndex 19 com CmdProcessar no dump;
1788:         *-- aplicado por ultimo para ficar imediatamente apos ele.
1789:         THIS.cmd_4c_CmdMovimento.TabIndex  = 19
1790:     ENDPROC
1791: 
1792:     *==========================================================================
1793:     * TornarControlesVisiveis - torna todos os controles visiveis
1794:     * recursivamente (Pages de PageFrame + Controls de Container).
1795:     *
1796:     * EXCECAO: os controles que o SCX legado declara Visible = .F. NAO podem
1797:     * ser ligados aqui - o Visible = .T. generico RESSUSCITARIA um filtro que
1798:     * o legado esconde. Hoje sao o rotulo e a caixa do filtro EMISSOR, cujo
1799:     * Valid esta inteiro comentado (*!*) no dump e que o atualizagrade nem le.
1800:     * A recursao continua normalmente (sao controles folha, mas a estrutura
1801:     * fica correta se um dia houver container oculto com filhos).
1802:     *==========================================================================
1803:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
1804:         LOCAL loc_i, loc_oControl, loc_nP, loc_lOcultoPorDesign
1805: 
1806:         FOR loc_i = 1 TO par_oContainer.ControlCount
1807:             loc_oControl = par_oContainer.Controls(loc_i)
1808:             IF VARTYPE(loc_oControl) = "O"
1809:                 loc_lOcultoPorDesign = INLIST(UPPER(loc_oControl.Name), ;
1810:                     "LBL_4C_LABEL2", "TXT_4C_TXTEMISSOR")
1811: 
1812:                 IF PEMSTATUS(loc_oControl, "Visible", 5) AND !loc_lOcultoPorDesign
1813:                     loc_oControl.Visible = .T.
1814:                 ENDIF
1815:                 IF UPPER(loc_oControl.BaseClass) = "PAGEFRAME"
1816:                     FOR loc_nP = 1 TO loc_oControl.PageCount
1817:                         THIS.TornarControlesVisiveis(loc_oControl.Pages(loc_nP))
1818:                     ENDFOR
1819:                 ENDIF
1820:                 IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND loc_oControl.ControlCount > 0
1821:                     THIS.TornarControlesVisiveis(loc_oControl)
1822:                 ENDIF
1823:             ENDIF
1824:         ENDFOR
1825:     ENDPROC
1826: 
1827:     *==========================================================================
1828:     * Destroy - libera o Business Object e os cursores abertos pelo form
1829:     *==========================================================================
1830:     PROCEDURE Destroy()
1831:         IF VARTYPE(THIS.this_oBusinessObject) = "O"
1832:             THIS.this_oBusinessObject = .NULL.
1833:         ENDIF
1834:         IF USED("cursor_4c_Titulos")
1835:             USE IN cursor_4c_Titulos
1836:         ENDIF
1837:         DODEFAULT()
1838:     ENDPROC
1839: 
1840: ENDDEFINE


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

