# CODE REVIEW - PASS FUNCTIONAL: Functional Logic (metodos, eventos, containers)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Functional Logic (metodos, eventos, containers)**.

## PROBLEMAS DETECTADOS (4)
- [METODO-INEXISTENTE] Metodo 'THIS.ConexaoAtiva()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterUsuarioLogado()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterFiltroAcessoEmpresa()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.
- [METODO-INEXISTENTE] Metodo 'THIS.ObterFiltroAcessoMovimento()' chamado mas NAO definido como PROCEDURE no Form nem herdado de FormBase. A LLM pode ter inventado este metodo. VERIFICAR se existe no legado e IMPLEMENTAR ou REMOVER a chamada.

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

### FORM (C:\4c\projeto\app\forms\operacionais\FormSIGMDVLR.prg) - TRECHOS RELEVANTES PARA PASS FUNCTIONAL (1674 linhas total):

*-- Linhas 19 a 191:
19: *   SIGMDSTS.getDopes.Valid -> =fAcessoMovmto(Usuar, This.Value, This)
20: * Nenhuma das duas funcoes globais do framework Fortyus foi portada: a
21: * substituicao canonica eh consulta exata na tabela mestre + picker
22: * FormBuscaAuxiliar sobre o MESMO universo filtrado por acesso que o
23: * sigacess.PRG monta - ver AbrirLookupEmps/AbrirLookupDopes e os
24: * metodos ObterFiltroAcesso*. Vao junto os dois InteractiveChange do
25: * dump, que limpam os campos dependentes.
26: *
27: * FASE 7/8 - Os Click dos tres botoes do legado:
28: *   cntBotoes.btnConfirmar -> BtnProcessarClick  (grava a alteracao)
29: *   cntBotoes.btnSair      -> BtnCancelarClick   (ThisForm.Release)
30: *   btnCarregar            -> BtnCarregarClick   (traz o Valor Antigo)
31: * Nao ha verbos CRUD (Incluir/Alterar/Visualizar/Excluir) neste form: eh
32: * um dialogo de acao unica (ajustar o valor de UMA movimentacao ja
33: * localizada), sem lista e sem Page1/Page2 - os tres handlers acima sao
34: * os "eventos principais dos botoes" desta tela.
35: *
36: * FASE 8/8 - Consolidacao final: o trecho do Init legado que roda ANTES
37: * do .getEmps.SetFocus (resets de getEmps/getDopes/getNumes/getVlrAnt/
38: * getVlrNew, default do ComboBox de Motivo e a carga de
39: * SigCdPam.opconsljs em getDopes) virou CarregarValorPadraoOperacao(),
40: * chamado no fim de InicializarForm(). O .getEmps.SetFocus final foi
41: * para PROCEDURE Activate() (via PosicionarFocoInicial(), com trava de
42: * uma unica execucao) - no Init o form ainda nao esta visivel e SetFocus
43: * em controle invisivel falha. Nao ha FormParaBO/BOParaForm/
44: * HabilitarCampos/LimparCampos/CarregarLista/AjustarBotoesPorModo neste
45: * form: esses metodos sao do padrao CRUD (frmcadastro - Page1 Lista +
46: * Page2 Dados) e este eh um dialogo OPERACIONAL de acao unica, sem lista
47: * e sem modos de edicao.
48: *====================================================================
49: 
50: DEFINE CLASS FormSIGMDVLR AS FormBase
51: 
52:     *-- Propriedades visuais (pixel-perfect do SCX original - PILAR 1)
53:     Width        = 718
54:     Height       = 218
55:     AutoCenter   = .T.
56:     Caption      = "Muda Valor"
57:     ShowWindow   = 1
58:     WindowType   = 1
59:     ControlBox   = .F.
60:     Closable     = .F.
61:     MaxButton    = .F.
62:     MinButton    = .F.
63:     TitleBar     = 0
64:     ClipControls = .F.
65:     Themes       = .F.
66:     BorderStyle  = 2
67:     DataSession  = 1
68: 
69:     *-- Guardas de REENTRANCIA dos lookups: o FormBuscaAuxiliar eh MODAL, o
70:     *-- Show() tira e devolve o foco e com isso redispara o proprio LostFocus
71:     *-- que abriu o picker - sem a flag, dois dialogos empilhados (regra #37/
72:     *-- #47). Uma por campo, para o picker de um nao bloquear o do outro.
73:     this_lEmLookupEmps  = .F.
74:     this_lEmLookupDopes = .F.
75: 
76:     *-- Guardas de "valor nao mudou": LostFocus dispara SEMPRE que o campo
77:     *-- perde o foco, enquanto o Valid do legado so roda quando o conteudo
78:     *-- mudou. Sem isso, sair de um campo ja conferido reconsultaria o banco
79:     *-- (e reabriria o picker) a cada passagem.
80:     this_cUltimoEmpsValidado  = ""
81:     this_cUltimoDopesValidado = ""
82: 
83:     *-- Trava de uma unica execucao do foco inicial (ver PROCEDURE Activate):
84:     *-- o legado faz .getEmps.SetFocus UMA vez, na abertura.
85:     this_lFocoInicialAplicado = .F.
86: 
87:     *====================================================================
88:     * Init - APENAS DODEFAULT (FormBase.Init chama InicializarForm)
89:     *====================================================================
90:     PROCEDURE Init()
91:         RETURN DODEFAULT()
92:     ENDPROC
93: 
94:     *====================================================================
95:     * InicializarForm - Cria o Business Object e monta a interface
96:     *====================================================================
97:     PROTECTED PROCEDURE InicializarForm()
98:         LOCAL loc_lSucesso
99:         loc_lSucesso = .F.
100: 
101:         TRY
102:             THIS.this_oBusinessObject = CREATEOBJECT("SIGMDVLRBO")
103: 
104:             IF VARTYPE(THIS.this_oBusinessObject) <> "O"
105:                 MsgErro("Erro ao criar SIGMDVLRBO. VARTYPE retornou: " + ;
106:                     VARTYPE(THIS.this_oBusinessObject), "FormSIGMDVLR.InicializarForm")
107:             ELSE
108:                 THIS.Picture = gc_4c_CaminhoIcones + "new_background.jpg"
109: 
110:                 *-- Construcao da interface, na ordem do dump legado: faixa
111:                 *-- do cabecalho, molduras + campos, CommandGroup de acao.
112:                 THIS.ConfigurarCabecalho()
113:                 THIS.ConfigurarCampos()
114:                 THIS.ConfigurarBotoes()
115: 
116:                 *-- Lookups e eventos de campo: DEPOIS de todos os AddObject,
117:                 *-- senao o BINDEVENT nao encontra o controle
118:                 THIS.ConfigurarEventos()
119:                 THIS.AplicarOrdemTabulacao()
120: 
121:                 *-- Resets de estado inicial + carga da operacao padrao
122:                 *-- (SigCdPam.opconsljs) - equivalente ao trecho do Init
123:                 *-- legado que roda ANTES do .getEmps.SetFocus
124:                 THIS.CarregarValorPadraoOperacao()
125: 
126:                 THIS.TornarControlesVisiveis(THIS)
127: 
128:                 loc_lSucesso = .T.
129:             ENDIF
130:         CATCH TO loc_oErro
131:             MsgErro(loc_oErro.Message + CHR(13) + ;
132:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
133:                 "Procedure: " + loc_oErro.Procedure, "Erro em FormSIGMDVLR.InicializarForm")
134:         ENDTRY
135: 
136:         RETURN loc_lSucesso
137:     ENDPROC
138: 
139:     *====================================================================
140:     * ConfigurarCabecalho - Faixa cinza do topo com o titulo do form
141:     *
142:     * Mapeamento (tasks\task858\mapeamento.json):
143:     *   SIGMDSTS.cntSombra            -> cnt_4c_Sombra
144:     *   SIGMDSTS.cntSombra.lblSombra  -> lbl_4c_LblSombra
145:     *   SIGMDSTS.cntSombra.lblTitulo  -> lbl_4c_LblTitulo
146:     *
147:     * Width=800 do container eh maior que o Width=718 do form - valor
148:     * transcrito literal do dump (SECAO 2 do SIGMDVLR_form_codigo_fonte.txt);
149:     * o excedente fica fora da area visivel do form, igual ao legado.
150:     *====================================================================
151:     PROTECTED PROCEDURE ConfigurarCabecalho()
152:         LOCAL loc_oCnt
153: 
154:         THIS.AddObject("cnt_4c_Sombra", "Container")
155:         loc_oCnt = THIS.cnt_4c_Sombra
156:         WITH loc_oCnt
157:             .Top         = 0
158:             .Left        = 0
159:             .Width       = THIS.Width
160:             .Height      = 80
161:             .BorderWidth = 0
162:             .BackColor   = RGB(100, 100, 100)
163:             .Visible     = .T.
164:         ENDWITH
165: 
166:         loc_oCnt.AddObject("lbl_4c_LblSombra", "Label")
167:         WITH loc_oCnt.lbl_4c_LblSombra
168:             .FontBold      = .T.
169:             .FontName      = "Tahoma"
170:             .FontSize      = 18
171:             .FontUnderline = .F.
172:             .WordWrap      = .T.
173:             .Alignment     = 0
174:             .BackStyle     = 0
175:             .AutoSize      = .F.
176:             .Caption       = THIS.Caption
177:             .Height        = 40
178:             .Left          = 10
179:             .Top           = 18
180:             .Width         = 769
181:             .ForeColor     = RGB(0, 0, 0)
182:             .Visible       = .T.
183:         ENDWITH
184: 
185:         loc_oCnt.AddObject("lbl_4c_LblTitulo", "Label")
186:         WITH loc_oCnt.lbl_4c_LblTitulo
187:             .FontBold  = .T.
188:             .FontName  = "Tahoma"
189:             .FontSize  = 18
190:             .WordWrap  = .T.
191:             .Alignment = 0

*-- Linhas 257 a 300:
257:     * controles. O foco inicial do legado nao sai dessa ordem: o Init
258:     * faz .getEmps.SetFocus explicito.
259:     *====================================================================
260:     PROTECTED PROCEDURE ConfigurarCampos()
261: 
262:         *----------------------------------------------------------------
263:         * Molduras - transcricao literal da SECAO 2 do dump.
264:         * Shape NAO tem ForeColor (regra #33): a cor da linha eh
265:         * BorderColor e a do interior eh FillColor, e o legado nao
266:         * declara nenhuma das duas - ficam no default da base class.
267:         *----------------------------------------------------------------
268: 
269:         *-- Shape5: moldura do bloco "Motivo"
270:         THIS.AddObject("shp_4c_Shape5", "Shape")
271:         WITH THIS.shp_4c_Shape5
272:             .Top         = 182
273:             .Left        = 24
274:             .Height      = 31
275:             .Width       = 399
276:             .BackStyle   = 0
277:             .FillStyle   = 1
278:             .ColorScheme = 1
279:             .Visible     = .T.
280:         ENDWITH
281: 
282:         *-- Shape2: moldura externa do bloco "Antigo / Novo"
283:         THIS.AddObject("shp_4c_Shape2", "Shape")
284:         WITH THIS.shp_4c_Shape2
285:             .Top         = 117
286:             .Left        = 24
287:             .Height      = 62
288:             .Width       = 399
289:             .BackStyle   = 0
290:             .FillStyle   = 1
291:             .ColorScheme = 1
292:             .Visible     = .T.
293:         ENDWITH
294: 
295:         *-- Shape4: divisoria vertical do bloco (metade esquerda, "Antigo")
296:         THIS.AddObject("shp_4c_Shape4", "Shape")
297:         WITH THIS.shp_4c_Shape4
298:             .Top         = 117
299:             .Left        = 24
300:             .Height      = 62

*-- Linhas 543 a 593:
543:         *-- isso, ao contrario de txt_4c_Emps/Dopes/Numes, NAO leva
544:         *-- Themes/DisabledBackColor da classe fwget.
545:         *--
546:         *-- O legado declara PROCEDURE When / Return .F. neste campo: o
547:         *-- usuario nunca entra nele, nem por Tab nem por clique - so o
548:         *-- botao "..." escreve o valor. BINDEVENT em evento que RETORNA
549:         *-- valor (When/Valid) nao tem uso comprovado neste projeto (a
550:         *-- familia "Valid" em TextBox e documentada como NAO confiavel
551:         *-- via BINDEVENT), entao o equivalente aqui eh .ReadOnly = .T.
552:         *-- (bloqueia digitacao) + .TabStop = .F. (tira do ciclo de Tab) -
553:         *-- mesmo efeito observavel, sem depender de BINDEVENT em When.
554:         THIS.AddObject("txt_4c_VlrAnt", "TextBox")
555:         WITH THIS.txt_4c_VlrAnt
556:             .FontName      = "Verdana"
557:             .FontSize      = 8
558:             .Alignment     = 3
559:             .Value         = 0
560:             .InputMask     = "999,999,999.99"
561:             .Top           = 146
562:             .Left          = 96
563:             .Height        = 21
564:             .Width         = 108
565:             .SpecialEffect = 1
566:             .ReadOnly      = .T.
567:             .TabStop       = .F.
568:             .Visible       = .T.
569:         ENDWITH
570: 
571:         *-- Label5 "Valor :" (bloco direito, Novo)
572:         THIS.AddObject("lbl_4c_Label5", "Label")
573:         WITH THIS.lbl_4c_Label5
574:             .FontName  = "Tahoma"
575:             .FontSize  = 8
576:             .AutoSize  = .F.
577:             .Alignment = 0
578:             .BackStyle = 0
579:             .Caption   = "Valor :"
580:             .Top       = 149
581:             .Left      = 249
582:             .Width     = 33
583:             .Height    = 15
584:             .ForeColor = RGB(90, 90, 90)
585:             .Visible   = .T.
586:         ENDWITH
587: 
588:         *-- getVlrNew: valor NOVO, digitado pelo usuario. Tambem classe
589:         *-- plain textbox no legado - mesmo motivo do txt_4c_VlrAnt acima
590:         *-- para nao levar Themes/DisabledBackColor. O dump declara
591:         *-- MaxLength = 3 para este campo, incompativel com o proprio
592:         *-- InputMask (15 posicoes) - artefato do SCX legado (campo
593:         *-- copiado de outro menor) que travaria a digitacao em 3

*-- Linhas 669 a 712:
669:     * Os Click (BtnProcessarClick/BtnCancelarClick) sao ligados na Fase
670:     * 7/8, junto com as validacoes dos demais campos.
671:     *====================================================================
672:     PROTECTED PROCEDURE ConfigurarBotoes()
673:         LOCAL loc_oGrp
674: 
675:         THIS.AddObject("obj_4c_CntBotoes", "CommandGroup")
676:         loc_oGrp = THIS.obj_4c_CntBotoes
677:         WITH loc_oGrp
678:             .ButtonCount   = 2
679:             .AutoSize      = .T.
680:             .BackStyle     = 0
681:             .BorderStyle   = 0
682:             .SpecialEffect = 1
683:             .BorderColor   = RGB(136, 189, 188)
684:             .Themes        = .F.
685:             .Top           = -2
686:             .Left          = 562
687:             .Width         = 160
688:             .Height        = 85
689:             *-- TabIndex NAO vai aqui - ver AplicarOrdemTabulacao().
690:             .Visible       = .T.
691:         ENDWITH
692: 
693:         *-- Buttons(1) = Processar (Command2 do dump)
694:         WITH loc_oGrp.Buttons(1)
695:             .Top          = 5
696:             .Left         = 5
697:             .Height       = 75
698:             .Width        = 75
699:             .FontBold     = .T.
700:             .FontItalic   = .T.
701:             .FontName     = "Comic Sans MS"
702:             .FontSize     = 8
703:             .WordWrap     = .T.
704:             .Picture      = gc_4c_CaminhoIcones + "geral_configuracao_60.jpg"
705:             .Caption      = "\<Processar"
706:             .MousePointer = 15
707:             .TabIndex     = 1
708:             .ToolTipText  = "Confirmar a Sele" + CHR(231) + CHR(227) + "o"
709:             .ForeColor    = RGB(90, 90, 90)
710:             .BackColor    = RGB(255, 255, 255)
711:             .Themes       = .F.
712:         ENDWITH

*-- Linhas 750 a 937:
750:     * Reproduzir os literais brutos aqui daria uma ordem ARBITRARIA
751:     * diferente da do legado - por isso nenhum AddObject acima seta
752:     * .TabIndex inline, e a ordem final sai so deste metodo, chamado
753:     * por ultimo em InicializarForm() (regra: so apos TODOS os
754:     * AddObject o VFP aceita a sequencia num passe ascendente).
755:     *
756:     * Focalizaveis de fato (Label nao tem TabStop): getVlrNew -> botoes
757:     * (Processar/Cancelar) -> getNumes -> getEmps -> getVlrAnt eh
758:     * SALTADO (.ReadOnly = .T. + .TabStop = .F., equivalente ao
759:     * When -> .F. do legado) -> btnCarregar -> cmbMotivos. getDopes
760:     * tambem eh saltado (.Enabled = .F.).
761:     *====================================================================
762:     PROTECTED PROCEDURE AplicarOrdemTabulacao()
763:         THIS.cnt_4c_Sombra.TabIndex      = 1
764:         THIS.txt_4c_VlrNew.TabIndex      = 2
765:         THIS.obj_4c_CntBotoes.TabIndex   = 3
766:         THIS.txt_4c_Numes.TabIndex       = 4
767:         THIS.txt_4c_Emps.TabIndex        = 5
768:         THIS.lbl_4c_Say1.TabIndex        = 6
769:         THIS.lbl_4c_Label1.TabIndex      = 7
770:         THIS.lbl_4c_Label4.TabIndex      = 8
771:         THIS.lbl_4c_Label2.TabIndex      = 9
772:         THIS.lbl_4c_Label3.TabIndex      = 10
773:         THIS.txt_4c_Dopes.TabIndex       = 11
774:         THIS.lbl_4c_Label5.TabIndex      = 12
775:         THIS.txt_4c_VlrAnt.TabIndex      = 13
776:         THIS.cmd_4c_BtnCarregar.TabIndex = 14
777:         THIS.cbo_4c_CmbMotivos.TabIndex  = 15
778:     ENDPROC
779: 
780:     *====================================================================
781:     * ConfigurarEventos - Liga os eventos dos campos aos handlers
782:     *
783:     * Chamado em InicializarForm DEPOIS de todos os AddObject: BINDEVENT
784:     * resolve o delegate no momento do bind, e ligar antes de o controle
785:     * existir estoura ali mesmo.
786:     *
787:     * O lookup vai em "LostFocus", NUNCA em "KeyPress" sem testar a tecla
788:     * (regra #47): o legado valida no Valid, isto eh ao SAIR do campo.
789:     * Ligado a KeyPress sem o teste, o picker subiria a CADA caractere e
790:     * o usuario nao conseguiria terminar de digitar o codigo. O KeyPress
791:     * fica so para o atalho de F4, com o teste explicito da tecla.
792:     *
793:     * BINDEVENT exige metodo PUBLIC (regra #3): nenhum dos handlers
794:     * abaixo leva PROTECTED, e os ligados a KeyPress declaram os DOIS
795:     * parametros do evento (par_nKeyCode, par_nShiftAltCtrl).
796:     *
797:     * Os Click dos botoes (Processar/Cancelar do CommandGroup e o "..."
798:     * de cmd_4c_BtnCarregar) sao ligados aqui tambem (Fase 7/8). O
799:     * CommandGroup do legado define o Click em CADA BOTAO (btnConfirmar/
800:     * btnSair), nao um Click unico do grupo com This.Value - por isso o
801:     * bind vai direto nos membros Buttons(N), que sao objetos como
802:     * qualquer outro (regra #31: membro interno com nome proprio).
803:     *====================================================================
804:     PROTECTED PROCEDURE ConfigurarEventos()
805:         *-- SIGMDSTS.getEmps: Valid (lookup) + InteractiveChange
806:         BINDEVENT(THIS.txt_4c_Emps, "LostFocus", THIS, "ValidarEmpsLostFocus")
807:         BINDEVENT(THIS.txt_4c_Emps, "KeyPress", THIS, "EmpsKeyPress")
808:         BINDEVENT(THIS.txt_4c_Emps, "InteractiveChange", THIS, "EmpsInteractiveChange")
809: 
810:         *-- SIGMDSTS.getDopes: Valid (lookup)
811:         BINDEVENT(THIS.txt_4c_Dopes, "LostFocus", THIS, "ValidarDopesLostFocus")
812:         BINDEVENT(THIS.txt_4c_Dopes, "KeyPress", THIS, "DopesKeyPress")
813: 
814:         *-- SIGMDSTS.getNumes: InteractiveChange
815:         BINDEVENT(THIS.txt_4c_Numes, "InteractiveChange", THIS, "NumesInteractiveChange")
816: 
817:         *-- SIGMDSTS.btnCarregar.Click -> traz o Valor Antigo
818:         BINDEVENT(THIS.cmd_4c_BtnCarregar, "Click", THIS, "BtnCarregarClick")
819: 
820:         *-- SIGMDSTS.cntBotoes.btnConfirmar.Click (Buttons(1)) -> Processar
821:         BINDEVENT(THIS.obj_4c_CntBotoes.Buttons(1), "Click", THIS, "BtnProcessarClick")
822: 
823:         *-- SIGMDSTS.cntBotoes.btnSair.Click (Buttons(2)) -> Cancelar
824:         BINDEVENT(THIS.obj_4c_CntBotoes.Buttons(2), "Click", THIS, "BtnCancelarClick")
825:     ENDPROC
826: 
827:     *====================================================================
828:     * CarregarValorPadraoOperacao - trecho do Init legado que roda logo
829:     * apos o AddCursor/DoDefault e ANTES do .getEmps.SetFocus:
830:     *     .getEmps.Value = []
831:     *     .getDopes.Value = []
832:     *     .getNumes.Value = 0
833:     *     .getVlrAnt.Value = 0
834:     *     .getVlrNew.Value = 0
835:     *     .cmbMotivos.Value = [OR" + CHR(199) + "AMENTO]
836:     *     .poDataMgr.CursorQuery('SigCdPam','crSigCdPam')
837:     *     .getDopes.Value = crSigCdPam.opConsLJs
838:     *     .getDopes.Refresh
839:     *
840:     * THIS.ConexaoAtiva() cobre o "Else" do legado (conexao invalida): sem
841:     * banco (modo teste/validacao de UI, gnConnHandle = -1), os campos
842:     * ficam nos defaults estaticos ja postos em ConfigurarCampos() e a
843:     * consulta a SigCdPam eh pulada - nao ha o que mostrar no lugar do
844:     * MessageBox de "Imposs" + CHR(237) + "vel Efetuar Conex" + CHR(227) +
845:     * "o", que eh responsabilidade do InicializarForm (CATCH generico).
846:     *====================================================================
847:     PROTECTED PROCEDURE CarregarValorPadraoOperacao()
848:         LOCAL loc_cSQL, loc_nResultado
849: 
850:         THIS.txt_4c_Emps.Value   = ""
851:         THIS.txt_4c_Dopes.Value  = ""
852:         THIS.txt_4c_Numes.Value  = 0
853:         THIS.txt_4c_VlrAnt.Value = 0
854:         THIS.txt_4c_VlrNew.Value = 0
855:         THIS.cbo_4c_CmbMotivos.Value = "OR" + CHR(199) + "AMENTO"
856: 
857:         IF THIS.ConexaoAtiva()
858:             IF USED("cursor_4c_Pam")
859:                 USE IN cursor_4c_Pam
860:             ENDIF
861: 
862:             loc_cSQL = "SELECT opconsljs FROM SigCdPam"
863: 
864:             loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_Pam")
865: 
866:             IF loc_nResultado > 0 AND USED("cursor_4c_Pam") AND RECCOUNT("cursor_4c_Pam") > 0
867:                 SELECT cursor_4c_Pam
868:                 GO TOP
869:                 THIS.this_oBusinessObject.this_cOpConsLJs = TratarNulo(cursor_4c_Pam.opconsljs, "")
870:                 THIS.txt_4c_Dopes.Value = ALLTRIM(THIS.this_oBusinessObject.this_cOpConsLJs)
871:                 THIS.txt_4c_Dopes.Refresh()
872:             ENDIF
873: 
874:             IF USED("cursor_4c_Pam")
875:                 USE IN cursor_4c_Pam
876:             ENDIF
877:         ENDIF
878:     ENDPROC
879: 
880:     *====================================================================
881:     * Activate - ".getEmps.SetFocus" do fim do Init legado. No Init do
882:     * form migrado a janela ainda nao esta visivel e SetFocus em controle
883:     * invisivel falha; o Activate roda quando a tela aparece, que eh o
884:     * instante em que o legado (DoCreate = .T., tela ja montada) tinha o
885:     * foco aplicado.
886:     *====================================================================
887:     PROCEDURE Activate()
888:         THIS.PosicionarFocoInicial()
889:     ENDPROC
890: 
891:     *====================================================================
892:     * PosicionarFocoInicial - corpo do Activate, com trava de uma unica
893:     * execucao (regra: o legado posiciona o foco UMA vez, na abertura).
894:     * TRY/CATCH silencioso de proposito: foco eh conveniencia, nao funcao
895:     * - um SetFocus recusado nao pode render dialogo de erro na abertura.
896:     *====================================================================
897:     PROTECTED PROCEDURE PosicionarFocoInicial()
898:         LOCAL loc_oErro
899: 
900:         IF !THIS.this_lFocoInicialAplicado
901:             THIS.this_lFocoInicialAplicado = .T.
902: 
903:             TRY
904:                 IF PEMSTATUS(THIS, "txt_4c_Emps", 5) AND THIS.txt_4c_Emps.Visible
905:                     THIS.txt_4c_Emps.SetFocus()
906:                 ENDIF
907:             CATCH TO loc_oErro
908:                 *-- Foco recusado: a tela continua utilizavel, o usuario so
909:                 *-- precisa clicar no campo. Nao ha o que reportar.
910:             ENDTRY
911:         ENDIF
912:     ENDPROC
913: 
914:     *====================================================================
915:     * ConexaoAtiva - a conexao global existe e esta valida?
916:     * SQLEXEC com handle invalido NAO devolve -1: dispara EXCECAO, e em
917:     * modo de teste / validacao de UI gnConnHandle vale -1. Todo caminho
918:     * que consulta o banco passa por aqui primeiro.
919:     *====================================================================
920:     PROTECTED FUNCTION ConexaoAtiva()
921:         RETURN (TYPE("gnConnHandle") = "N" AND gnConnHandle > 0)
922:     ENDFUNC
923: 
924:     *====================================================================
925:     * ObterUsuarioLogado - equivalente ao PUBLIC "Usuar" do legado
926:     * Fortyus (gc_4c_UsuarioLogado no sistema novo). PADR em 10 como o
927:     * proprio fAcessoEmpresa/fAcessoMovmto fazem com pUsu
928:     * (SigCdAcE.usuarios, SigCdAcU.usuarios e SigCdAcG.usuarios sao
929:     * char(10)).
930:     *====================================================================
931:     PROTECTED FUNCTION ObterUsuarioLogado()
932:         RETURN PADR(ALLTRIM(IIF(TYPE("gc_4c_UsuarioLogado") = "C", gc_4c_UsuarioLogado, "")), 10)
933:     ENDFUNC
934: 
935:     *====================================================================
936:     * ObterFiltroAcessoEmpresa - UNIVERSO de empresas que o usuario pode
937:     * escolher. NAO eh enfeite: eh a regra que o fAcessoEmpresa do legado

*-- Linhas 956 a 999:
956:     * com 1.
957:     *
958:     * Devolve FRAGMENTO de WHERE (sem a palavra WHERE): o 9o argumento do
959:     * FormBuscaAuxiliar o envolve em " AND (...)" (contrato do
960:     * par_cFiltro). String vazia = nenhuma restricao.
961:     *====================================================================
962:     PROTECTED FUNCTION ObterFiltroAcessoEmpresa()
963:         LOCAL loc_cUsu, loc_cFiltro, loc_cEmpLogada, loc_nTotal
964: 
965:         loc_cFiltro = ""
966: 
967:         IF THIS.ConexaoAtiva()
968:             loc_cUsu = THIS.ObterUsuarioLogado()
969: 
970:             *-- 1) SigCdPam.BlqmEmps -> trava na empresa corrente
971:             IF USED("cursor_4c_AcsPam")
972:                 USE IN cursor_4c_AcsPam
973:             ENDIF
974: 
975:             IF SQLEXEC(gnConnHandle, "SELECT blqmemps FROM SigCdPam", "cursor_4c_AcsPam") > 0 ;
976:                     AND USED("cursor_4c_AcsPam") AND RECCOUNT("cursor_4c_AcsPam") > 0
977:                 SELECT cursor_4c_AcsPam
978:                 GO TOP
979:                 IF ConverterParaLogico(cursor_4c_AcsPam.blqmemps)
980:                     loc_cEmpLogada = ""
981:                     IF TYPE("go_4c_Sistema.cCodEmpresa") = "C"
982:                         loc_cEmpLogada = ALLTRIM(go_4c_Sistema.cCodEmpresa)
983:                     ENDIF
984:                     IF !EMPTY(loc_cEmpLogada)
985:                         loc_cFiltro = "cemps = " + EscaparSQL(loc_cEmpLogada)
986:                     ENDIF
987:                 ENDIF
988:             ENDIF
989: 
990:             IF USED("cursor_4c_AcsPam")
991:                 USE IN cursor_4c_AcsPam
992:             ENDIF
993: 
994:             *-- 2) acesso por usuario em SigCdAcE (4CONTROL = acesso total)
995:             IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
996:                 IF USED("cursor_4c_AcsEmp")
997:                     USE IN cursor_4c_AcsEmp
998:                 ENDIF
999: 

*-- Linhas 1037 a 1536:
1037:     * produzir.
1038:     *
1039:     * Devolve FRAGMENTO de WHERE (sem WHERE); o OR fica seguro porque
1040:     * tanto o FormBuscaAuxiliar quanto a consulta de validacao envolvem o
1041:     * fragmento em parenteses proprios.
1042:     *====================================================================
1043:     PROTECTED FUNCTION ObterFiltroAcessoMovimento()
1044:         LOCAL loc_cUsu, loc_cFiltro
1045: 
1046:         loc_cFiltro = ""
1047: 
1048:         IF THIS.ConexaoAtiva()
1049:             loc_cUsu = THIS.ObterUsuarioLogado()
1050: 
1051:             IF !(UPPER(ALLTRIM(loc_cUsu)) == "4CONTROL")
1052:                 loc_cFiltro = "STR(ndopes, 16, 0) IN (" + ;
1053:                     "SELECT DISTINCT STR(CAST(b.programas AS numeric(16, 0)), 16, 0) " + ;
1054:                     "FROM SigCdAcU b " + ;
1055:                     "WHERE b.programas LIKE '0%' AND ISNUMERIC(b.programas) = 1 " + ;
1056:                     "AND b.usuarios = " + EscaparSQL(loc_cUsu) + ")" + ;
1057:                     " OR STR(ndopes, 16, 0) IN (" + ;
1058:                     "SELECT DISTINCT STR(CAST(c.programas AS numeric(16, 0)), 16, 0) " + ;
1059:                     "FROM SigCdAcU c " + ;
1060:                     "INNER JOIN SigCdAcG d ON d.grupos = c.grupos AND d.usuarios = " + ;
1061:                     EscaparSQL(loc_cUsu) + " " + ;
1062:                     "WHERE c.programas LIKE '0%' AND ISNUMERIC(c.programas) = 1 " + ;
1063:                     "AND c.usuarios = SPACE(10))"
1064:             ENDIF
1065:         ENDIF
1066: 
1067:         RETURN loc_cFiltro
1068:     ENDFUNC
1069: 
1070:     *====================================================================
1071:     * ValidarEmpsLostFocus - SIGMDSTS.getEmps.Valid:
1072:     *     =fAcessoEmpresa(Usuar, 'C', This.Value, This)
1073:     * fAcessoEmpresa NAO foi portada para a nova arquitetura: no modo
1074:     * LOOKUP a substituicao canonica eh consulta exata em SigCdEmp (chave
1075:     * Cemps) + FormBuscaAuxiliar quando o codigo nao casa - exatamente o
1076:     * que o legado faz com Seek + fwBuscaSel sobre o universo filtrado
1077:     * por acesso.
1078:     *
1079:     * Nao achando o codigo, o legado NAO avisa nada e NAO apaga o que foi
1080:     * digitado: ele abre o browse e o digitado vira o prefixo da procura
1081:     * (regra #50). MsgAviso + limpar o campo deixaria o usuario sem jeito
1082:     * de preencher.
1083:     *
1084:     * O legado passa so o objeto do CODIGO (pObD ausente), ou seja nao ha
1085:     * campo de descricao a preencher - a Razao Social aparece apenas como
1086:     * coluna do picker.
1087:     *====================================================================
1088:     PROCEDURE ValidarEmpsLostFocus()
1089:         LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado
1090: 
1091:         *-- guarda de reentrancia: o picker eh MODAL, tira e devolve o
1092:         *-- foco e redispara este proprio LostFocus (regra #37/#47)
1093:         IF THIS.this_lEmLookupEmps
1094:             RETURN
1095:         ENDIF
1096: 
1097:         loc_cCodigo = ALLTRIM(THIS.txt_4c_Emps.Value)
1098: 
1099:         *-- guarda de valor-nao-mudou: LostFocus dispara sempre, o Valid
1100:         *-- do legado so roda quando o conteudo do campo mudou
1101:         IF loc_cCodigo == THIS.this_cUltimoEmpsValidado
1102:             RETURN
1103:         ENDIF
1104: 
1105:         *-- legado: llRet = Empty(pChv) -> nao procura nada
1106:         IF EMPTY(loc_cCodigo)
1107:             THIS.this_cUltimoEmpsValidado = ""
1108:             RETURN
1109:         ENDIF
1110: 
1111:         IF !THIS.ConexaoAtiva()
1112:             RETURN
1113:         ENDIF
1114: 
1115:         IF USED("cursor_4c_EmpsVal")
1116:             USE IN cursor_4c_EmpsVal
1117:         ENDIF
1118: 
1119:         loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
1120:         loc_cSQL    = "SELECT cemps, razas FROM SigCdEmp WHERE cemps = " + ;
1121:                       EscaparSQL(loc_cCodigo) + ;
1122:                       IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")
1123: 
1124:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_EmpsVal")
1125: 
1126:         IF loc_nResultado > 0 AND USED("cursor_4c_EmpsVal") AND RECCOUNT("cursor_4c_EmpsVal") > 0
1127:             SELECT cursor_4c_EmpsVal
1128:             GO TOP
1129:             THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_EmpsVal.cemps)
1130:         ELSE
1131:             THIS.AbrirLookupEmps()
1132:         ENDIF
1133: 
1134:         IF USED("cursor_4c_EmpsVal")
1135:             USE IN cursor_4c_EmpsVal
1136:         ENDIF
1137: 
1138:         THIS.this_cUltimoEmpsValidado = ALLTRIM(THIS.txt_4c_Emps.Value)
1139:     ENDPROC
1140: 
1141:     *====================================================================
1142:     * EmpsKeyPress - F4 abre o picker de Empresa direto. O teste da tecla
1143:     * eh OBRIGATORIO (regra #47): sem ele o picker subiria a cada
1144:     * caractere digitado.
1145:     *
1146:     * F4 = -3. MEDIDO no VFP9: F1=28, F2=-1, F3=-2, F4=-3, F5=-4 - e 115,
1147:     * que boa parte do acervo comenta como "F4", eh a LETRA "s".
1148:     * Enter/Tab NAO entram aqui de proposito: eles ja tiram o foco do
1149:     * campo e disparam o LostFocus, que eh o equivalente do Valid legado
1150:     * - duplicar abriria o picker duas vezes.
1151:     *====================================================================
1152:     PROCEDURE EmpsKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1153:         IF par_nKeyCode = -3
1154:             THIS.AbrirLookupEmps()
1155:         ENDIF
1156:     ENDPROC
1157: 
1158:     *====================================================================
1159:     * AbrirLookupEmps - picker de Empresa (SigCdEmp) para txt_4c_Emps.
1160:     * Equivale ao fwBuscaSel que o fAcessoEmpresa abre sobre o universo
1161:     * filtrado por acesso (crAr3), com as colunas Cemps/Razas que o
1162:     * legado declara (AddColuna 'Cemps' "Codigo" + 'Razas' "Nome") e o
1163:     * mesmo titulo ("Empresas").
1164:     *
1165:     * Contrato do FormBuscaAuxiliar (regra #36/#37): o 1o argumento eh o
1166:     * HANDLE da conexao; o Init ja tenta o match EXATO, entao o Show() so
1167:     * roda quando this_lAchouRegistro eh .F., e o valor so eh atribuido
1168:     * sob this_lSelecionou - sem essa guarda, cancelar o dialogo ZERARIA
1169:     * o campo.
1170:     *====================================================================
1171:     PROCEDURE AbrirLookupEmps()
1172:         LOCAL loc_oBusca, loc_cFiltro, loc_oErro
1173: 
1174:         IF THIS.this_lEmLookupEmps
1175:             RETURN
1176:         ENDIF
1177: 
1178:         IF !THIS.ConexaoAtiva()
1179:             RETURN
1180:         ENDIF
1181: 
1182:         THIS.this_lEmLookupEmps = .T.
1183: 
1184:         TRY
1185:             loc_cFiltro = THIS.ObterFiltroAcessoEmpresa()
1186: 
1187:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1188:                 "SigCdEmp", "cursor_4c_BuscaEmps", "Cemps", ;
1189:                 ALLTRIM(THIS.txt_4c_Emps.Value), ;
1190:                 "Empresas", .F., .T., loc_cFiltro)
1191: 
1192:             IF VARTYPE(loc_oBusca) = "O"
1193:                 IF !loc_oBusca.this_lAchouRegistro
1194:                     loc_oBusca.mAddColuna("Cemps", "", "C" + CHR(243) + "digo")
1195:                     loc_oBusca.mAddColuna("Razas", "", "Nome")
1196:                     loc_oBusca.Show()
1197:                 ENDIF
1198: 
1199:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaEmps")
1200:                     SELECT cursor_4c_BuscaEmps
1201:                     THIS.txt_4c_Emps.Value = ALLTRIM(cursor_4c_BuscaEmps.Cemps)
1202:                 ENDIF
1203: 
1204:                 loc_oBusca.Release()
1205:             ENDIF
1206: 
1207:             IF USED("cursor_4c_BuscaEmps")
1208:                 USE IN cursor_4c_BuscaEmps
1209:             ENDIF
1210:         CATCH TO loc_oErro
1211:             MsgErro(loc_oErro.Message + CHR(13) + ;
1212:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1213:                     "Procedure: " + loc_oErro.Procedure, "Erro na busca de Empresa")
1214:         ENDTRY
1215: 
1216:         THIS.this_lEmLookupEmps = .F.
1217:     ENDPROC
1218: 
1219:     *====================================================================
1220:     * ValidarDopesLostFocus - SIGMDSTS.getDopes.Valid:
1221:     *     =fAcessoMovmto(Usuar, This.Value, This)
1222:     * fAcessoMovmto tambem NAO foi portada: a substituicao eh consulta
1223:     * exata em SigCdOpe (chave Dopes) sobre o universo de operacoes
1224:     * liberadas + FormBuscaAuxiliar quando o codigo nao casa, que eh o
1225:     * Seek + fwBuscaSel do legado.
1226:     *
1227:     * SigCdOpe eh SINGLE-COLUMN: Dopes eh a chave E a descricao ao mesmo
1228:     * tempo - NAO existe coluna descs/descrs nessa tabela, e acrescentar
1229:     * uma segunda mAddColuna estouraria "Variable 'DESCRS' is not found"
1230:     * no ConfigurarGrid do picker.
1231:     *
1232:     * No SCX legado getDopes nasce Enabled = .F. (o Init preenche com o
1233:     * default de SigCdPam.opconsljs) - este Valid, como no legado, so se
1234:     * torna alcancavel se o campo for habilitado. Reproduzi-lo mantem a
1235:     * paridade sem mudar comportamento: o campo segue desabilitado, igual
1236:     * ao original.
1237:     *====================================================================
1238:     PROCEDURE ValidarDopesLostFocus()
1239:         LOCAL loc_cCodigo, loc_cFiltro, loc_cSQL, loc_nResultado
1240: 
1241:         IF THIS.this_lEmLookupDopes
1242:             RETURN
1243:         ENDIF
1244: 
1245:         loc_cCodigo = ALLTRIM(THIS.txt_4c_Dopes.Value)
1246: 
1247:         IF loc_cCodigo == THIS.this_cUltimoDopesValidado
1248:             RETURN
1249:         ENDIF
1250: 
1251:         *-- legado: llRet = (Empty(pUsu) Or Empty(pOpe)) -> nao procura nada
1252:         IF EMPTY(loc_cCodigo) OR EMPTY(ALLTRIM(THIS.ObterUsuarioLogado()))
1253:             THIS.this_cUltimoDopesValidado = loc_cCodigo
1254:             RETURN
1255:         ENDIF
1256: 
1257:         IF !THIS.ConexaoAtiva()
1258:             RETURN
1259:         ENDIF
1260: 
1261:         IF USED("cursor_4c_DopesVal")
1262:             USE IN cursor_4c_DopesVal
1263:         ENDIF
1264: 
1265:         loc_cFiltro = THIS.ObterFiltroAcessoMovimento()
1266:         loc_cSQL    = "SELECT dopes FROM SigCdOpe WHERE dopes = " + ;
1267:                       EscaparSQL(loc_cCodigo) + ;
1268:                       IIF(EMPTY(loc_cFiltro), "", " AND (" + loc_cFiltro + ")")
1269: 
1270:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_DopesVal")
1271: 
1272:         IF loc_nResultado > 0 AND USED("cursor_4c_DopesVal") AND RECCOUNT("cursor_4c_DopesVal") > 0
1273:             SELECT cursor_4c_DopesVal
1274:             GO TOP
1275:             THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_DopesVal.dopes)
1276:         ELSE
1277:             THIS.AbrirLookupDopes()
1278:         ENDIF
1279: 
1280:         IF USED("cursor_4c_DopesVal")
1281:             USE IN cursor_4c_DopesVal
1282:         ENDIF
1283: 
1284:         THIS.this_cUltimoDopesValidado = ALLTRIM(THIS.txt_4c_Dopes.Value)
1285:     ENDPROC
1286: 
1287:     *====================================================================
1288:     * DopesKeyPress - F4 (= -3, medido) abre o picker de Movimentacao.
1289:     *====================================================================
1290:     PROCEDURE DopesKeyPress(par_nKeyCode, par_nShiftAltCtrl)
1291:         IF par_nKeyCode = -3
1292:             THIS.AbrirLookupDopes()
1293:         ENDIF
1294:     ENDPROC
1295: 
1296:     *====================================================================
1297:     * AbrirLookupDopes - picker de Movimentacao (SigCdOpe.Dopes),
1298:     * equivalente ao fwBuscaSel que o fAcessoMovmto abre sobre o universo
1299:     * de operacoes liberadas para o usuario. Titulo e coluna como no
1300:     * legado (AddColuna 'Dopes' "Movimentacao"); a coluna Ordes do legado
1301:     * eh so ordenacao interna (AddColuna com titulo VAZIO) e nao entra.
1302:     *====================================================================
1303:     PROCEDURE AbrirLookupDopes()
1304:         LOCAL loc_oBusca, loc_cFiltro, loc_oErro
1305: 
1306:         IF THIS.this_lEmLookupDopes
1307:             RETURN
1308:         ENDIF
1309: 
1310:         IF !THIS.ConexaoAtiva()
1311:             RETURN
1312:         ENDIF
1313: 
1314:         THIS.this_lEmLookupDopes = .T.
1315: 
1316:         TRY
1317:             loc_cFiltro = THIS.ObterFiltroAcessoMovimento()
1318: 
1319:             loc_oBusca = CREATEOBJECT("FormBuscaAuxiliar", gnConnHandle, ;
1320:                 "SigCdOpe", "cursor_4c_BuscaDopes", "Dopes", ;
1321:                 ALLTRIM(THIS.txt_4c_Dopes.Value), ;
1322:                 "Movimenta" + CHR(231) + CHR(245) + "es", .F., .T., loc_cFiltro)
1323: 
1324:             IF VARTYPE(loc_oBusca) = "O"
1325:                 IF !loc_oBusca.this_lAchouRegistro
1326:                     loc_oBusca.mAddColuna("Dopes", "", "Movimenta" + CHR(231) + CHR(227) + "o")
1327:                     loc_oBusca.Show()
1328:                 ENDIF
1329: 
1330:                 IF loc_oBusca.this_lSelecionou AND USED("cursor_4c_BuscaDopes")
1331:                     SELECT cursor_4c_BuscaDopes
1332:                     THIS.txt_4c_Dopes.Value = ALLTRIM(cursor_4c_BuscaDopes.Dopes)
1333:                 ENDIF
1334: 
1335:                 loc_oBusca.Release()
1336:             ENDIF
1337: 
1338:             IF USED("cursor_4c_BuscaDopes")
1339:                 USE IN cursor_4c_BuscaDopes
1340:             ENDIF
1341:         CATCH TO loc_oErro
1342:             MsgErro(loc_oErro.Message + CHR(13) + ;
1343:                     "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1344:                     "Procedure: " + loc_oErro.Procedure, ;
1345:                     "Erro na busca de Movimenta" + CHR(231) + CHR(227) + "o")
1346:         ENDTRY
1347: 
1348:         THIS.this_lEmLookupDopes = .F.
1349:     ENDPROC
1350: 
1351:     *====================================================================
1352:     * EmpsInteractiveChange - SIGMDSTS.getEmps.InteractiveChange,
1353:     * transcrito literal:
1354:     *     ThisForm.getNumes.Value = 0
1355:     *     ThisForm.getVlrAnt.Value = 0
1356:     *     ThisForm.getVlrNew.Value = 0
1357:     * Trocar a Empresa muda a chave posicional EmpDopNums do movimento,
1358:     * logo o Numero e os dois valores que estavam na tela deixam de
1359:     * valer.
1360:     *====================================================================
1361:     PROCEDURE EmpsInteractiveChange()
1362:         THIS.txt_4c_Numes.Value  = 0
1363:         THIS.txt_4c_VlrAnt.Value = 0
1364:         THIS.txt_4c_VlrNew.Value = 0
1365:     ENDPROC
1366: 
1367:     *====================================================================
1368:     * NumesInteractiveChange - SIGMDSTS.getNumes.InteractiveChange,
1369:     * transcrito literal:
1370:     *     ThisForm.getVlrAnt.Value = 0
1371:     *     ThisForm.getVlrNew.Value = 0
1372:     * (o legado NAO mexe na Empresa nem na Operacao aqui - so nos dois
1373:     * valores, que dependem do movimento localizado)
1374:     *====================================================================
1375:     PROCEDURE NumesInteractiveChange()
1376:         THIS.txt_4c_VlrAnt.Value = 0
1377:         THIS.txt_4c_VlrNew.Value = 0
1378:     ENDPROC
1379: 
1380:     *====================================================================
1381:     * BtnCarregarClick - SIGMDSTS.btnCarregar.Click: valida Empresa/
1382:     * Operacao/Numero, monta a chave posicional e traz o Valor Atual
1383:     * (SigMvCab.valos) para txt_4c_VlrAnt. Legado:
1384:     *     ThisForm.poDataMgr.CursorQuery('SigMvCab', 'LocalMvCab',
1385:     *         'EmpDopNums', lcEdn, 'Valos')
1386:     *
1387:     * As tres validacoes de campo vazio usam MsgAviso (regra do projeto:
1388:     * validacao de UI nunca em MsgErro) + SetFocus no campo, igual ao
1389:     * MessageBox + SetFocus do legado. RETURN de guarda fica FORA de
1390:     * TRY/CATCH (regra #1).
1391:     *====================================================================
1392:     PROCEDURE BtnCarregarClick()
1393:         LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_cChave, loc_cSQL, loc_nResultado
1394: 
1395:         loc_cEmps  = ALLTRIM(THIS.txt_4c_Emps.Value)
1396:         loc_cDopes = ALLTRIM(THIS.txt_4c_Dopes.Value)
1397:         loc_nNumes = THIS.txt_4c_Numes.Value
1398: 
1399:         IF EMPTY(loc_cEmps)
1400:             MsgAviso("A Empresa N" + CHR(227) + "o Foi Informada!!!", "Dados Incompletos")
1401:             THIS.txt_4c_Emps.SetFocus()
1402:             RETURN
1403:         ENDIF
1404: 
1405:         IF EMPTY(loc_cDopes)
1406:             MsgAviso("A Opera" + CHR(231) + CHR(227) + "o N" + CHR(227) + "o Foi Informada!!!", "Dados Incompletos")
1407:             THIS.txt_4c_Dopes.SetFocus()
1408:             RETURN
1409:         ENDIF
1410: 
1411:         IF EMPTY(loc_nNumes)
1412:             MsgAviso("O C" + CHR(243) + "digo N" + CHR(227) + "o Foi Informado!!!", "Dados Incompletos")
1413:             THIS.txt_4c_Numes.SetFocus()
1414:             RETURN
1415:         ENDIF
1416: 
1417:         IF !THIS.ConexaoAtiva()
1418:             RETURN
1419:         ENDIF
1420: 
1421:         loc_cChave = THIS.this_oBusinessObject.MontarChaveEmpDopNums(loc_cEmps, loc_cDopes, loc_nNumes)
1422: 
1423:         IF USED("cursor_4c_MvCab")
1424:             USE IN cursor_4c_MvCab
1425:         ENDIF
1426: 
1427:         loc_cSQL = "SELECT TOP 1 valos FROM SigMvCab WHERE EmpDopNums = " + EscaparSQL(loc_cChave)
1428: 
1429:         loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_MvCab")
1430: 
1431:         IF loc_nResultado > 0 AND USED("cursor_4c_MvCab") AND RECCOUNT("cursor_4c_MvCab") > 0
1432:             SELECT cursor_4c_MvCab
1433:             GO TOP
1434:             THIS.txt_4c_VlrAnt.Value = NVL(cursor_4c_MvCab.valos, 0)
1435:             THIS.txt_4c_VlrAnt.Refresh()
1436:             THIS.txt_4c_VlrNew.SetFocus()
1437:         ELSE
1438:             MsgAviso("A Opera" + CHR(231) + CHR(227) + "o Informada N" + CHR(227) + "o foi localizada!!!", "Dados Incorretos")
1439:             THIS.txt_4c_Emps.SetFocus()
1440:         ENDIF
1441: 
1442:         IF USED("cursor_4c_MvCab")
1443:             USE IN cursor_4c_MvCab
1444:         ENDIF
1445:     ENDPROC
1446: 
1447:     *====================================================================
1448:     * BtnProcessarClick - SIGMDSTS.cntBotoes.btnConfirmar.Click:
1449:     * transcricao literal (regra #17) das mesmas tres validacoes do
1450:     * btnCarregar, da confirmacao e dos quatro UPDATE + um INSERT do
1451:     * legado, todos sob a MESMA chave posicional (EmpDopNums):
1452:     *   1) SigMvCab.Valos      <- Valor Novo
1453:     *   2) SigMvItp.totas = 0  (zera TODAS as parcelas da movimentacao)
1454:     *   3) SigMvItp.totas      <- Valor Novo, so na parcela cujo
1455:     *      cidchaves foi localizado pelo "select top 1 ... order by
1456:     *      cidchaves" (igual ao legado)
1457:     *   4) SigMvPar.Valos      <- Valor Novo
1458:     *   5) INSERT em SigMdVlr (log do ajuste) via SIGMDVLRBO.Inserir()
1459:     *
1460:     * SET STEP ON do legado (linha de debug do desenvolvedor, nao regra
1461:     * de negocio) e fGravarLog('T', 'SIGMDVLR', 'ALTERAR', ...) (retorno
1462:     * sempre descartado - utils\fgravarlog.prg documenta o wrapper como
1463:     * no-op; a auditoria do sistema novo e THIS.this_oBusinessObject.
1464:     * Inserir() -> RegistrarAuditoria, que ja cobre o log) NAO sao
1465:     * transcritos.
1466:     *
1467:     * A conexao nasce com Transactions = 2 (MANUAL - mesmo padrao de
1468:     * fGerUniqueKey em utils\functions.prg): os cinco comandos sao um
1469:     * commit/rollback so, equivalente ao Commit()/Rollback() do legado.
1470:     *====================================================================
1471:     PROCEDURE BtnProcessarClick()
1472:         LOCAL loc_cEmps, loc_cDopes, loc_nNumes, loc_nVlrAnt, loc_nVlrNew, loc_cMotivo, ;
1473:               loc_cChave, loc_cChaveItem, loc_dData, loc_cSQL, loc_lOk, loc_lManual, loc_oErro
1474: 
1475:         loc_cEmps   = ALLTRIM(THIS.txt_4c_Emps.Value)
1476:         loc_cDopes  = ALLTRIM(THIS.txt_4c_Dopes.Value)
1477:         loc_nNumes  = THIS.txt_4c_Numes.Value
1478:         loc_nVlrAnt = THIS.txt_4c_VlrAnt.Value
1479:         loc_nVlrNew = THIS.txt_4c_VlrNew.Value
1480:         loc_cMotivo = ALLTRIM(THIS.cbo_4c_CmbMotivos.Value)
1481:         loc_dData   = DATETIME()
1482: 
1483:         IF EMPTY(loc_cEmps)
1484:             MsgAviso("A Empresa N" + CHR(227) + "o Foi Informada!!!", "Dados Incompletos")
1485:             THIS.txt_4c_Emps.SetFocus()
1486:             RETURN
1487:         ENDIF
1488: 
1489:         IF EMPTY(loc_cDopes)
1490:             MsgAviso("A Opera" + CHR(231) + CHR(227) + "o N" + CHR(227) + "o Foi Informada!!!", "Dados Incompletos")
1491:             THIS.txt_4c_Dopes.SetFocus()
1492:             RETURN
1493:         ENDIF
1494: 
1495:         IF EMPTY(loc_nNumes)
1496:             MsgAviso("O C" + CHR(243) + "digo N" + CHR(227) + "o Foi Informado!!!", "Dados Incompletos")
1497:             THIS.txt_4c_Numes.SetFocus()
1498:             RETURN
1499:         ENDIF
1500: 
1501:         IF !THIS.ConexaoAtiva()
1502:             RETURN
1503:         ENDIF
1504: 
1505:         loc_cChave = THIS.this_oBusinessObject.MontarChaveEmpDopNums(loc_cEmps, loc_cDopes, loc_nNumes)
1506: 
1507:         IF !MsgConfirma("Confirma a altera" + CHR(231) + CHR(227) + "o do Status?", "Aten" + CHR(231) + CHR(227) + "o")
1508:             RETURN
1509:         ENDIF
1510: 
1511:         loc_lOk        = .T.
1512:         loc_cChaveItem = ""
1513:         loc_lManual    = (SQLGETPROP(gnConnHandle, "Transactions") = 2)
1514: 
1515:         TRY
1516:             *-- Parcela (SigMvItp) cujo Totas sera atualizado - legado:
1517:             *-- select top 1 cIdChaves from SigMvItp Where EmpDopNums = lcEdn order by cIdChaves
1518:             IF USED("cursor_4c_MvItpChave")
1519:                 USE IN cursor_4c_MvItpChave
1520:             ENDIF
1521: 
1522:             loc_cSQL = "SELECT TOP 1 cidchaves FROM SigMvItp WHERE EmpDopNums = " + ;
1523:                 EscaparSQL(loc_cChave) + " ORDER BY cidchaves"
1524: 
1525:             IF SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_MvItpChave") < 1 ;
1526:                     OR !USED("cursor_4c_MvItpChave") OR RECCOUNT("cursor_4c_MvItpChave") < 1
1527:                 MsgErro("Favor reinicializar o processo !!!", "Falha na Conex" + CHR(227) + "o (crTmpChave)")
1528:                 loc_lOk = .F.
1529:             ELSE
1530:                 SELECT cursor_4c_MvItpChave
1531:                 GO TOP
1532:                 loc_cChaveItem = ALLTRIM(cursor_4c_MvItpChave.cidchaves)
1533:             ENDIF
1534: 
1535:             IF USED("cursor_4c_MvItpChave")
1536:                 USE IN cursor_4c_MvItpChave

*-- Linhas 1603 a 1674:
1603:             ENDIF
1604:             MsgErro(loc_oErro.Message + CHR(13) + ;
1605:                 "Linha: " + TRANSFORM(loc_oErro.LineNo) + CHR(13) + ;
1606:                 "Procedure: " + loc_oErro.Procedure, "Erro ao processar altera" + CHR(231) + CHR(227) + "o")
1607:         ENDTRY
1608: 
1609:         IF loc_lOk
1610:             MsgInfo("Grava" + CHR(231) + CHR(227) + "o Realizada.", "Aviso")
1611:         ELSE
1612:             MsgErro("Favor reinicializar o processo.", "Falha na Conex" + CHR(227) + "o (Update)")
1613:         ENDIF
1614: 
1615:         *-- Reset dos campos (legado: getEmps/getNumes/getVlrAnt/getVlrNew -
1616:         *-- NAO getDopes, que permanece com o valor-padrao de SigCdPam)
1617:         THIS.txt_4c_Emps.Value   = ""
1618:         THIS.txt_4c_Numes.Value  = 0
1619:         THIS.txt_4c_VlrAnt.Value = 0
1620:         THIS.txt_4c_VlrNew.Value = 0
1621: 
1622:         THIS.txt_4c_Emps.SetFocus()
1623:     ENDPROC
1624: 
1625:     *====================================================================
1626:     * BtnCancelarClick - SIGMDSTS.cntBotoes.btnSair.Click: ThisForm.Release.
1627:     * Cancel = .T. no Buttons(2) (ver ConfigurarBotoes) ja faz o ESC
1628:     * disparar este mesmo Click, igual ao atalho do legado.
1629:     *====================================================================
1630:     PROCEDURE BtnCancelarClick()
1631:         THIS.Release()
1632:     ENDPROC
1633: 
1634:     *====================================================================
1635:     * TornarControlesVisiveis - Torna visiveis os controles do container,
1636:     * recursivamente (containers filhos e Pages de PageFrame, se houver).
1637:     *====================================================================
1638:     PROTECTED PROCEDURE TornarControlesVisiveis(par_oContainer)
1639:         LOCAL loc_nI, loc_oControl, loc_nP
1640: 
1641:         IF VARTYPE(par_oContainer) <> "O"
1642:             RETURN
1643:         ENDIF
1644: 
1645:         FOR loc_nI = 1 TO par_oContainer.ControlCount
1646:             loc_oControl = par_oContainer.Controls(loc_nI)
1647: 
1648:             IF PEMSTATUS(loc_oControl, "Visible", 5)
1649:                 loc_oControl.Visible = .T.
1650:             ENDIF
1651: 
1652:             IF UPPER(loc_oControl.BaseClass) = "PAGEFRAME"
1653:                 FOR loc_nP = 1 TO loc_oControl.PageCount
1654:                     THIS.TornarControlesVisiveis(loc_oControl.Pages(loc_nP))
1655:                 ENDFOR
1656:             ENDIF
1657: 
1658:             IF PEMSTATUS(loc_oControl, "ControlCount", 5) AND loc_oControl.ControlCount > 0
1659:                 THIS.TornarControlesVisiveis(loc_oControl)
1660:             ENDIF
1661:         ENDFOR
1662:     ENDPROC
1663: 
1664:     *====================================================================
1665:     * Destroy - Libera o Business Object (FormBase.Destroy ja faz o
1666:     * resto do cleanup - RELEASE POPUP + CriarMenuPrincipal - regra #145
1667:     * do CLAUDE.md: DODEFAULT() sempre por ULTIMO).
1668:     *====================================================================
1669:     PROCEDURE Destroy()
1670:         THIS.this_oBusinessObject = .NULL.
1671:         DODEFAULT()
1672:     ENDPROC
1673: 
1674: ENDDEFINE


### BO (C:\4c\projeto\app\classes\SIGMDVLRBO.prg):
*====================================================================
* SIGMDVLRBO.prg
*
* Business Object: Muda Valor
* Form legado de origem: SIGMDSTS (SIGMDVLR.SCX)
* Herda de: BusinessBase
*
* Tabela principal (log da alteracao): SigMdVlr
*   cidchaves  char(20)      NOT NULL  (PK)
*   data       datetime      NULL
*   empdopnums char(29)      NOT NULL
*   motivo     char(20)      NOT NULL
*   usuars     char(10)      NOT NULL
*   valorant   numeric(11,2) NOT NULL
*   valornew   numeric(11,2) NOT NULL
*
* Tabelas alteradas pelo processamento (btnConfirmar.Click do legado):
*   SigMvCab.valos  / SigMvItp.totas / SigMvPar.valos
*
* Tabela de parametros lida no Init: SigCdPam.opconsljs char(20)
*   (operacao padrao que o legado carrega em getDopes)
*
* BO completo: propriedades, Init(), MontarChaveEmpDopNums(),
* ObterChavePrimaria(), CarregarDoCursor(), Inserir() e Atualizar().
*====================================================================

DEFINE CLASS SIGMDVLRBO AS BusinessBase

    *----------------------------------------------------------------
    * Colunas da tabela SigMdVlr
    * Os nomes das propriedades espelham os nomes REAIS das colunas
    * (inclusive o sufixo "s"), para evitar divergencia Form x BO.
    *----------------------------------------------------------------

    *-- cidchaves char(20) NOT NULL - PK gerada por fUniqueIds()
    this_cCidChaves  = ""

    *-- empdopnums char(29) NOT NULL - chave POSICIONAL da movimentacao
    *-- Montada por THIS.MontarChaveEmpDopNums(): emps(3) + dopes(20) + numes(6)
    this_cEmpDopNums = ""

    *-- motivo char(20) NOT NULL - item escolhido no ComboBox cmbMotivos
    *-- Legado: RowSource "ORCAMENTO,DESC. FUNCIONARIO,RETORNO,GARANTIA,DESISTENCIA"
    *-- (o 1o item leva cedilha: ORCAMENTO -> "OR" + CHR(199) + "AMENTO")
    this_cMotivo     = ""

    *-- usuars char(10) NOT NULL - usuario logado (gc_4c_UsuarioLogado)
    this_cUsuars     = ""

    *-- valorant numeric(11,2) NOT NULL - valor ATUAL lido de SigMvCab.valos
    this_nValorAnt   = 0

    *-- valornew numeric(11,2) NOT NULL - valor NOVO digitado pelo usuario
    this_nValorNew   = 0

    *-- data datetime NULL - momento da alteracao (legado: _pData = Datetime())
    *-- O tipo DATETIME eh fixado no Init(); ver comentario naquele metodo.
    this_dData       = {}

    *----------------------------------------------------------------
    * Componentes da chave posicional (colunas de SigMvCab)
    * Nao sao colunas de SigMdVlr: existem para montar empdopnums e
    * para os UPDATE em SigMvCab / SigMvItp / SigMvPar.
    *----------------------------------------------------------------

    *-- SigMvCab.emps char(3) - codigo da empresa (getEmps)
    this_cEmps       = ""

    *-- SigMvCab.dopes char(20) - descricao/codigo da operacao (getDopes)
    this_cDopes      = ""

    *-- SigMvCab.numes numeric(6,0) - numero da movimentacao (getNumes)
    this_nNumes      = 0

    *----------------------------------------------------------------
    * Parametros do sistema
    *----------------------------------------------------------------

    *-- SigCdPam.opconsljs char(20) - operacao padrao exibida em getDopes
    *-- Legado: .poDataMgr.CursorQuery([SigCdPam],[crSigCdPam])
    *--         .getDopes.Value = crSigCdPam.opConsLJs
    this_cOpConsLJs  = ""

    *====================================================================
    * Init - Configura tabela, campo chave e estado inicial
    *
    * DODEFAULT() vem PRIMEIRO (BusinessBase.Init zera os flags de edicao);
    * o RETURN fica FORA do TRY/CATCH (regra #1 do CLAUDE.md).
    *====================================================================
    PROCEDURE Init()
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            DODEFAULT()

            THIS.this_cTabela     = "SigMdVlr"
            THIS.this_cCampoChave = "cidchaves"

            *-- Fixa o TIPO de this_dData como DATETIME desde a criacao do BO.
            *-- A coluna data eh datetime e o legado grava Datetime(); declarar
            *-- a propriedade com {} a deixaria DATE, e DATE x DATETIME no mesmo
            *-- campo eh a origem do erro 11 descrito na regra #16 do CLAUDE.md.
            *-- O valor definitivo eh reatribuido no momento do processamento.
            THIS.this_dData = DATETIME()

            *-- Usuario logado: o legado usa a PUBLIC Usuar do framework Fortyus
            IF TYPE("gc_4c_UsuarioLogado") = "C"
                THIS.this_cUsuars = ALLTRIM(gc_4c_UsuarioLogado)
            ENDIF

            loc_lSucesso = .T.

        CATCH TO loc_oErro
            MostrarErro(loc_oErro, "SIGMDVLRBO.Init")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * MontarChaveEmpDopNums - Monta a chave POSICIONAL empdopnums
    *
    * Legado (btnConfirmar.Click e btnCarregar.Click):
    *   lcEdn = Padr(getEmps.Value, 3) + Padr(getDopes.Value, 20) + ;
    *           Str(getNumes.Value, 6)
    *
    * A chave eh POSICIONAL: 3 + 20 + 6 = 29 = a largura de empdopnums
    * char(29). O padding FAZ PARTE da chave - usar ALLTRIM nas partes
    * encurta a chave, o WHERE nao casa e o SELECT devolve ZERO linhas
    * SEM erro nenhum (regra #42 do CLAUDE.md). Por isso o PADR eh
    * explicito aqui e nao se confia no padding que o cursor trouxer.
    *
    * Os parametros sao opcionais: omitidos, valem as propriedades do BO.
    * REUSAR este metodo em todo WHERE/UPDATE por empdopnums - nao
    * remontar a chave no corpo de outro metodo.
    *====================================================================
    FUNCTION MontarChaveEmpDopNums(par_cEmps, par_cDopes, par_nNumes)
        LOCAL loc_cEmps, loc_cDopes, loc_nNumes

        loc_cEmps  = IIF(VARTYPE(par_cEmps)  = "C", par_cEmps,  THIS.this_cEmps)
        loc_cDopes = IIF(VARTYPE(par_cDopes) = "C", par_cDopes, THIS.this_cDopes)
        loc_nNumes = IIF(VARTYPE(par_nNumes) = "N", par_nNumes, THIS.this_nNumes)

        RETURN PADR(loc_cEmps, 3) + PADR(loc_cDopes, 20) + STR(loc_nNumes, 6)
    ENDFUNC

    *====================================================================
    * ObterChavePrimaria - Chave primaria do registro, para a auditoria
    * PROTECTED porque a base tambem declara assim (regra #51): quem
    * chama eh RegistrarAuditoria, nunca o formulario.
    *====================================================================
    PROTECTED FUNCTION ObterChavePrimaria()
        RETURN ALLTRIM(THIS.this_cCidChaves)
    ENDFUNC

    *====================================================================
    * CarregarDoCursor - Carrega as propriedades a partir do registro
    * corrente de crSigMdVlr (ou de outro alias que tenha as mesmas
    * colunas). REGRA CRITICA: SELECT (par_cAliasCursor) ANTES de acessar
    * os campos - campo NAO eh sintaxe valida em VFP9.
    *
    * Todas as colunas de SigMdVlr sao NOT NULL exceto "data" - por isso
    * so "data" usa um default proprio (DATETIME() ao inves de "C"/"N"
    * literal, que so vale como default de verdade quando o valor vem
    * nulo - regra: 2o argumento de TratarNulo() eh VALOR, nao tipo).
    *====================================================================
    PROCEDURE CarregarDoCursor(par_cAliasCursor)
        LOCAL loc_lSucesso
        loc_lSucesso = .F.

        TRY
            IF VARTYPE(par_cAliasCursor) = "C" AND !EMPTY(par_cAliasCursor) AND USED(par_cAliasCursor)
                SELECT (par_cAliasCursor)

                THIS.this_cCidChaves  = TratarNulo(cidchaves,  "")
                THIS.this_cEmpDopNums = TratarNulo(empdopnums, "")
                THIS.this_cMotivo     = TratarNulo(motivo,     "")
                THIS.this_cUsuars     = TratarNulo(usuars,     "")
                THIS.this_nValorAnt   = TratarNulo(valorant,   0)
                THIS.this_nValorNew   = TratarNulo(valornew,   0)
                THIS.this_dData       = IIF(ISNULL(data), DATETIME(), data)

                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MostrarErro(loc_oErro, "SIGMDVLRBO.CarregarDoCursor")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Inserir - Grava o registro de log da alteracao em SigMdVlr
    * (equivalente ao "Select crSigMdVlr / Append Blank / Replace ... /
    * Update('crSigMdVlr')" do btnConfirmar.Click legado).
    *
    * CidChaves eh gerado aqui por fUniqueIds() quando ainda nao foi
    * atribuido - igual ao legado (regra #22: PK Fortyus NUNCA fica
    * vazia, senao o proximo INSERT colide no indice unico). EmpDopNums
    * eh remontado por MontarChaveEmpDopNums() quando ausente, para
    * reusar sempre o mesmo PADR (regra #42).
    *
    * Metodo PUBLIC de proposito (regra #51): este eh um form OPERACIONAL
    * e o botao Processar chama Inserir() direto, sem passar por
    * Salvar()/NovoRegistro().
    *====================================================================
    PROCEDURE Inserir()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso

        loc_lSucesso = .F.

        TRY
            IF EMPTY(THIS.this_cCidChaves)
                THIS.this_cCidChaves = fUniqueIds()
            ENDIF

            IF EMPTY(THIS.this_cEmpDopNums)
                THIS.this_cEmpDopNums = THIS.MontarChaveEmpDopNums()
            ENDIF

            IF EMPTY(ALLTRIM(NVL(THIS.this_cUsuars, ""))) AND TYPE("gc_4c_UsuarioLogado") = "C"
                THIS.this_cUsuars = ALLTRIM(gc_4c_UsuarioLogado)
            ENDIF

            IF EMPTY(THIS.this_dData)
                THIS.this_dData = DATETIME()
            ENDIF

            TEXT TO loc_cSQL TEXTMERGE NOSHOW
                INSERT INTO SigMdVlr (cidchaves, empdopnums, motivo, usuars, valorant, valornew, data)
                VALUES (
                    <<EscaparSQL(THIS.this_cCidChaves)>>,
                    <<EscaparSQL(THIS.this_cEmpDopNums)>>,
                    <<EscaparSQL(THIS.this_cMotivo)>>,
                    <<EscaparSQL(THIS.this_cUsuars)>>,
                    <<FormatarNumeroSQL(THIS.this_nValorAnt, 2)>>,
                    <<FormatarNumeroSQL(THIS.this_nValorNew, 2)>>,
                    <<FormatarDataSQL(THIS.this_dData)>>
                )
            ENDTEXT

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

            IF loc_nResultado >= 0
                THIS.RegistrarAuditoria("INSERT")
                loc_lSucesso = .T.
            ELSE
                THIS.this_cMensagemErro = "Erro ao gravar o log de altera" + CHR(231) + CHR(227) + "o de valor:" + CHR(13) + CapturarErroSQL()
                MostrarErro(THIS.this_cMensagemErro, "Erro SQL")
            ENDIF

        CATCH TO loc_oErro
            THIS.this_cMensagemErro = "Erro ao inserir: " + loc_oErro.Message
            MostrarErro(loc_oErro, "SIGMDVLRBO.Inserir")
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *====================================================================
    * Atualizar - Atualiza o registro de log ja gravado em SigMdVlr.
    *
    * O legado NUNCA atualiza SigMdVlr (cada alteracao gera um Append
    * Blank novo - a tabela eh so log), mas o metodo precisa existir com
    * logica real: BusinessBase.Salvar() chama Atualizar() sempre que
    * this_lNovoRegistro = .F., e o contrato da camada BO nao pode ficar
    * com o stub da base (que so devolve .F.).
    *
    * NUNCA RETURN dentro de TRY/CATCH (regra #1): a falta de chave usa
    * flag + IF para pular o bloco, com RETURN unico no fim do metodo.
    *====================================================================
    PROCEDURE Atualizar()
        LOCAL loc_cSQL, loc_nResultado, loc_lSucesso, loc_lProsseguir

        loc_lSucesso    = .F.
        loc_lProsseguir = !EMPTY(THIS.this_cCidChaves)

        IF !loc_lProsseguir
            THIS.this_cMensagemErro = "Registro sem chave (cidchaves) para atualizar."
        ENDIF

        IF loc_lProsseguir
            TRY
                IF EMPTY(THIS.this_cEmpDopNums)
                    THIS.this_cEmpDopNums = THIS.MontarChaveEmpDopNums()
                ENDIF

                TEXT TO loc_cSQL TEXTMERGE NOSHOW
                    UPDATE SigMdVlr
                    SET empdopnums = <<EscaparSQL(THIS.this_cEmpDopNums)>>,
                        motivo     = <<EscaparSQL(THIS.this_cMotivo)>>,
                        usuars     = <<EscaparSQL(THIS.this_cUsuars)>>,
                        valorant   = <<FormatarNumeroSQL(THIS.this_nValorAnt, 2)>>,
                        valornew   = <<FormatarNumeroSQL(THIS.this_nValorNew, 2)>>,
                        data       = <<FormatarDataSQL(THIS.this_dData)>>
                    WHERE cidchaves = <<EscaparSQL(THIS.this_cCidChaves)>>
                ENDTEXT

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL)

                IF loc_nResultado >= 0
                    THIS.RegistrarAuditoria("UPDATE")
                    loc_lSucesso = .T.
                ELSE
                    THIS.this_cMensagemErro = "Erro ao atualizar o log de altera" + CHR(231) + CHR(227) + "o de valor:" + CHR(13) + CapturarErroSQL()
                    MostrarErro(THIS.this_cMensagemErro, "Erro SQL")
                ENDIF

            CATCH TO loc_oErro
                THIS.this_cMensagemErro = "Erro ao atualizar: " + loc_oErro.Message
                MostrarErro(loc_oErro, "SIGMDVLRBO.Atualizar")
            ENDTRY
        ENDIF

        RETURN loc_lSucesso
    ENDPROC

ENDDEFINE

