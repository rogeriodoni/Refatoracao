# CODE REVIEW - PASS VISUAL: Visual Properties (alinhamento, titulos, tipos)

## TAREFA OBRIGATORIA
Corrigir TODOS os problemas listados abaixo. Este pass foca em: **Visual Properties (alinhamento, titulos, tipos)**.

## PROBLEMAS DETECTADOS (4)
- [LAYOUT-POSITION] Controle 'Label4' (parent: SIGCOPCP): Top original=153 vs migrado 'lbl_4c_Label4' Top=73 (diff=80px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label2' (parent: SIGCOPCP): Top original=126 vs migrado 'lbl_4c_Label2' Top=46 (diff=80px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label1' (parent: SIGCOPCP): Top original=100 vs migrado 'lbl_4c_Label1' Top=20 (diff=80px, tolerancia=30px)
- [LAYOUT-POSITION] Controle 'Label3' (parent: SIGCOPCP): Top original=99 vs migrado 'lbl_4c_Label3' Top=19 (diff=80px, tolerancia=30px)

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

### FORM (C:\4c\projeto\app\forms\relatorios\FormSigCoPcp.prg) - TRECHOS RELEVANTES PARA PASS VISUAL (1354 linhas total):

*-- Linhas 167 a 175:
167:         loc_lSucesso   = .F.
168:         loc_lContinuar = .T.
169:         TRY
170:             THIS.Caption = "Controle de Produ" + CHR(231) + CHR(227) + "o"
171: 
172:             IF TYPE("gc_4c_CaminhoIcones") = "U"
173:                 gc_4c_CaminhoIcones = ""
174:             ENDIF
175:             THIS.Picture = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"

*-- Linhas 205 a 214:
205:                 *   crSigCdPam.Ouros e 'AU ' para Get_Mat/getCmoeda)
206:                 THIS.CarregarPadroesIniciais()
207: 
208:                 THIS.cnt_4c_Cabecalho.lbl_4c_Sombra.Caption = THIS.Caption
209:                 THIS.cnt_4c_Cabecalho.lbl_4c_Titulo.Caption = THIS.Caption
210: 
211:                 THIS.Visible = .T.
212:                 loc_lSucesso = .T.
213:             ENDIF
214:         CATCH TO loc_oErro

*-- Linhas 228 a 306:
228:     PROTECTED PROCEDURE ConfigurarCabecalho()
229:         THIS.AddObject("cnt_4c_Cabecalho", "Container")
230:         WITH THIS.cnt_4c_Cabecalho
231:             .Top         = 0
232:             .Left        = 0
233:             .Width       = THIS.Width
234:             .Height      = 80
235:             .BackStyle   = 1
236:             .BackColor   = RGB(100, 100, 100)
237:             .BorderWidth = 0
238:             .Visible     = .T.
239: 
240:             *-- Sombra deslocada 2px para efeito 3D do texto branco
241:             .AddObject("lbl_4c_Sombra", "Label")
242:             WITH .lbl_4c_Sombra
243:                 .Top       = 22
244:                 .Left      = 22
245:                 .Width     = THIS.Width
246:                 .Height    = 30
247:                 .Caption   = "Controle de Produ" + CHR(231) + CHR(227) + "o"
248:                 .FontName  = "Tahoma"
249:                 .FontSize  = 14
250:                 .FontBold  = .T.
251:                 .ForeColor = RGB(0, 0, 0)
252:                 .BackStyle = 0
253:                 .Visible   = .T.
254:             ENDWITH
255: 
256:             *-- Titulo em branco (sobre a sombra)
257:             .AddObject("lbl_4c_Titulo", "Label")
258:             WITH .lbl_4c_Titulo
259:                 .Top       = 20
260:                 .Left      = 20
261:                 .Width     = THIS.Width
262:                 .Height    = 30
263:                 .Caption   = "Controle de Produ" + CHR(231) + CHR(227) + "o"
264:                 .FontName  = "Tahoma"
265:                 .FontSize  = 14
266:                 .FontBold  = .T.
267:                 .ForeColor = RGB(255, 255, 255)
268:                 .BackStyle = 0
269:                 .Visible   = .T.
270:             ENDWITH
271:         ENDWITH
272:     ENDPROC
273: 
274:     *--------------------------------------------------------------------------
275:     * ConfigurarBotoes - CommandGroup com botoes de relatorio (btnReport area)
276:     *   Original: btnReport.Top=0, Left=500, Width=270, Height=80, ButtonCount=4
277:     *   Botoes: Visualiza(5), Imprime(70), DocExcel(135), Sair(200) - W=65
278:     *   Eventos Click vinculados por BINDEVENT em ConfigurarPaginaDados().
279:     *--------------------------------------------------------------------------
280:     PROTECTED PROCEDURE ConfigurarBotoes()
281:         THIS.AddObject("cmg_4c_Botoes", "CommandGroup")
282:         WITH THIS.cmg_4c_Botoes
283:             .Top           = 0
284:             .Left          = 500
285:             .Width         = 270
286:             .Height        = 80
287:             .ButtonCount   = 4
288:             .BackStyle     = 0
289:             .BorderStyle   = 0
290:             .BorderColor   = RGB(136, 189, 188)
291:             .SpecialEffect = 1
292:             .Themes        = .F.
293:             .Visible       = .T.
294: 
295:             *-- Visualiza (preview em tela) - legado: PROCEDURE visualizacao
296:             WITH .Buttons(1)
297:                 .Top             = 5
298:                 .Left            = 5
299:                 .Width           = 65
300:                 .Height          = 70
301:                 .Caption         = "Visualizar"
302:                 .FontName        = "Comic Sans MS"
303:                 .FontSize        = 8
304:                 .FontBold        = .T.
305:                 .FontItalic      = .T.
306:                 .BackColor       = RGB(255, 255, 255)

*-- Linhas 316 a 328:
316: 
317:             *-- Imprime (impressora com dialogo) - legado: PROCEDURE impressao
318:             WITH .Buttons(2)
319:                 .Top             = 5
320:                 .Left            = 70
321:                 .Width           = 65
322:                 .Height          = 70
323:                 .Caption         = "Imprimir"
324:                 .FontName        = "Comic Sans MS"
325:                 .FontBold        = .T.
326:                 .FontItalic      = .T.
327:                 .FontSize        = 8
328:                 .BackColor       = RGB(255, 255, 255)

*-- Linhas 338 a 350:
338: 
339:             *-- DocExcel (legado: PROCEDURE documento - impressao direta sem dialogo)
340:             WITH .Buttons(3)
341:                 .Top             = 5
342:                 .Left            = 135
343:                 .Width           = 65
344:                 .Height          = 70
345:                 .Caption         = "\<Arquivos Email"
346:                 .WordWrap        = .T.
347:                 .FontName        = "Comic Sans MS"
348:                 .FontBold        = .T.
349:                 .FontItalic      = .T.
350:                 .FontSize        = 8

*-- Linhas 361 a 373:
361: 
362:             *-- Sair (fechar form - Cancel=.T. dispara no ESC)
363:             WITH .Buttons(4)
364:                 .Top             = 5
365:                 .Left            = 200
366:                 .Width           = 65
367:                 .Height          = 70
368:                 .Caption         = "Encerrar"
369:                 .WordWrap        = .T.
370:                 .Cancel          = .T.
371:                 .FontName        = "Comic Sans MS"
372:                 .FontBold        = .T.
373:                 .FontItalic      = .T.

*-- Linhas 400 a 415:
400:         *-- PageCount OBRIGATORIAMENTE antes de acessar Page1
401:         loc_oPgf.PageCount = 1
402: 
403:         loc_oPgf.Top    = 80
404:         loc_oPgf.Left   = -1
405:         loc_oPgf.Width  = THIS.Width + 2
406:         loc_oPgf.Height = THIS.Height - 80
407:         loc_oPgf.Tabs   = .F.
408: 
409:         *-- Configurar Page1 (FORA de qualquer WITH - usar referencia direta)
410:         loc_oPgf.Page1.Caption   = "Filtros"
411:         loc_oPgf.Page1.FontName  = "Tahoma"
412:         loc_oPgf.Page1.FontSize  = 8
413:         loc_oPgf.Page1.Picture   = gc_4c_CaminhoIcones + "fundo_cad_1003.jpg"
414:         loc_oPgf.Page1.BackColor = RGB(255, 255, 255)
415:         loc_oPgf.Page1.ForeColor = RGB(90, 90, 90)

*-- Linhas 428 a 436:
428:     *   (em form CRUD seria a pagina de Lista; aqui eh a pagina de Filtros).
429:     *
430:     *   Migrado do layout flat do SIGCOPCP (form 768x193).
431:     *   Tops = Top do SCX - 80 (pgf_4c_Paginas.Top = 80).
432:     *   Linha 1 (SCX Top 96/99/100): Periodo - Get_Datai / Label1 / Get_Dataf
433:     *   Linha 2 (SCX Top 123/126)  : Material - Get_Mat / Get_DMat
434:     *   Linha 3 (SCX Top 148/153)  : Moeda - getCmoeda / getDmoeda
435:     *--------------------------------------------------------------------------
436:     PROTECTED PROCEDURE ConfigurarPaginaLista()

*-- Linhas 443 a 472:
443:         *           Get_Dataf (Top=96)
444:         *----------------------------------------------------------------------
445:         *-- Label3 "Periodo :" (classe say: AutoSize=.F. + Width/Height do SCX)
446:         loc_oPagina.AddObject("lbl_4c_Label3", "Label")
447:         WITH loc_oPagina.lbl_4c_Label3
448:             .Top       = 19
449:             .Left      = 74
450:             .Width     = 45
451:             .Height    = 15
452:             .AutoSize  = .F.
453:             .Alignment = 0
454:             .Caption   = "Per" + CHR(237) + "odo :"
455:             .FontName  = "Tahoma"
456:             .FontSize  = 8
457:             .BackStyle = 0
458:             .ForeColor = RGB(90, 90, 90)
459:             .TabIndex  = 8
460:             .Visible   = .T.
461:         ENDWITH
462: 
463:         *-- Get_Datai -> txt_4c_Datai (data inicial do periodo)
464:         loc_oPagina.AddObject("txt_4c_Datai", "TextBox")
465:         WITH loc_oPagina.txt_4c_Datai
466:             .Top           = 16
467:             .Left          = 124
468:             .Width         = 80
469:             .Height        = 25
470:             .Value         = {}
471:             .Format        = "K"
472:             .MaxLength     = 10

*-- Linhas 484 a 513:
484:         ENDWITH
485: 
486:         *-- Label1 " ate " (separador entre as duas datas)
487:         loc_oPagina.AddObject("lbl_4c_Label1", "Label")
488:         WITH loc_oPagina.lbl_4c_Label1
489:             .Top       = 20
490:             .Left      = 207
491:             .Width     = 24
492:             .Height    = 15
493:             .AutoSize  = .F.
494:             .Alignment = 0
495:             .Caption   = " at" + CHR(233) + " "
496:             .FontName  = "Tahoma"
497:             .FontSize  = 8
498:             .BackStyle = 0
499:             .ForeColor = RGB(90, 90, 90)
500:             .TabIndex  = 11
501:             .Visible   = .T.
502:         ENDWITH
503: 
504:         *-- Get_Dataf -> txt_4c_Dataf (data final do periodo)
505:         loc_oPagina.AddObject("txt_4c_Dataf", "TextBox")
506:         WITH loc_oPagina.txt_4c_Dataf
507:             .Top           = 16
508:             .Left          = 234
509:             .Width         = 80
510:             .Height        = 25
511:             .Value         = {}
512:             .Format        = "K"
513:             .MaxLength     = 10

*-- Linhas 529 a 558:
529:         *   Legado: Label2 (Top=126) / Get_Mat (Top=123) / Get_DMat (Top=123)
530:         *----------------------------------------------------------------------
531:         *-- Label2 "Material :"
532:         loc_oPagina.AddObject("lbl_4c_Label2", "Label")
533:         WITH loc_oPagina.lbl_4c_Label2
534:             .Top       = 46
535:             .Left      = 72
536:             .Width     = 47
537:             .Height    = 15
538:             .AutoSize  = .F.
539:             .Alignment = 0
540:             .Caption   = "Material :"
541:             .FontName  = "Tahoma"
542:             .FontSize  = 8
543:             .BackStyle = 0
544:             .ForeColor = RGB(90, 90, 90)
545:             .TabIndex  = 10
546:             .Visible   = .T.
547:         ENDWITH
548: 
549:         *-- Get_Mat -> txt_4c_Mat (codigo do produto - SigCdPro.CPros)
550:         loc_oPagina.AddObject("txt_4c_Mat", "TextBox")
551:         WITH loc_oPagina.txt_4c_Mat
552:             .Top           = 43
553:             .Left          = 124
554:             .Width         = 108
555:             .Height        = 23
556:             .Value         = ""
557:             .MaxLength     = 14
558:             .SpecialEffect = 1

*-- Linhas 565 a 574:
565:         *-- Get_DMat -> txt_4c_DMat (descricao do produto - SigCdPro.DPros)
566:         loc_oPagina.AddObject("txt_4c_DMat", "TextBox")
567:         WITH loc_oPagina.txt_4c_DMat
568:             .Top           = 43
569:             .Left          = 234
570:             .Width         = 232
571:             .Height        = 23
572:             .Value         = ""
573:             .MaxLength     = 40
574:             .SpecialEffect = 1

*-- Linhas 583 a 612:
583:         *   Legado: Label4 (Top=153) / getCmoeda (Top=148) / getDmoeda (Top=148)
584:         *----------------------------------------------------------------------
585:         *-- Label4 "Moeda :"
586:         loc_oPagina.AddObject("lbl_4c_Label4", "Label")
587:         WITH loc_oPagina.lbl_4c_Label4
588:             .Top       = 73
589:             .Left      = 78
590:             .Width     = 41
591:             .Height    = 15
592:             .AutoSize  = .F.
593:             .Alignment = 0
594:             .Caption   = "Moeda :"
595:             .FontName  = "Tahoma"
596:             .FontSize  = 8
597:             .BackStyle = 0
598:             .ForeColor = RGB(90, 90, 90)
599:             .TabIndex  = 9
600:             .Visible   = .T.
601:         ENDWITH
602: 
603:         *-- getCmoeda -> txt_4c_Cmoeda (codigo da moeda - SigCdMoe.CMoes char(3))
604:         loc_oPagina.AddObject("txt_4c_Cmoeda", "TextBox")
605:         WITH loc_oPagina.txt_4c_Cmoeda
606:             .Top           = 68
607:             .Left          = 124
608:             .Width         = 31
609:             .Height        = 25
610:             .Value         = ""
611:             .Format        = "K!"
612:             .MaxLength     = 3

*-- Linhas 626 a 635:
626:         *-- getDmoeda -> txt_4c_Dmoeda (descricao da moeda - SigCdMoe.DMoes)
627:         loc_oPagina.AddObject("txt_4c_Dmoeda", "TextBox")
628:         WITH loc_oPagina.txt_4c_Dmoeda
629:             .Top           = 68
630:             .Left          = 157
631:             .Width         = 115
632:             .Height        = 25
633:             .Value         = ""
634:             .Format        = "K!"
635:             .MaxLength     = 15


### BO (C:\4c\projeto\app\classes\SigCoPcpBO.prg):
*==============================================================================
* SIGCOPCPBO.PRG
* Business Object do relatorio "Controle de Producao" (SIGCOPCP)
*
* Herda de RelatorioBase
*==============================================================================

DEFINE CLASS SigCoPcpBO AS RelatorioBase

    *-- Propriedades de filtro (periodo)
    this_dDataInicial   = {}
    this_dDataFinal     = {}

    *-- Propriedades de filtro (material - Get_Mat / Get_DMat no legado)
    this_cMaterial       = ""
    this_cDescMaterial  = ""

    *-- Propriedades de filtro (moeda - getCmoeda / getDmoeda no legado)
    this_cMoeda          = ""
    this_cDescMoeda      = ""

    *-- Nome do cursor PRINCIPAL consumido pelo FRX (legado: Select TmpImp / Go Top
    *   antes do Report Form). csCabecalho tambem alimenta o FRX, mas sempre tem
    *   exatamente 1 linha (Append Blank incondicional) - quem representa "sem
    *   dados para os filtros informados" eh o TmpImp.
    this_cCursorDados    = "TmpImp"

    *-- Nome-base do arquivo de relatorio (SEM path, SEM extensao)
    this_cArquivoRelatorio = "SigCoPcp"

    *--------------------------------------------------------------------------
    * Init - Construtor
    * Legado (SIGCOPCP.Init): cria a conexao, carrega o material padrao
    * (SigCdPam.Ouros) e a moeda padrao ('AU '). Sem conexao, o legado
    * recusava a abertura do form (Return .f.); aqui a carga do default
    * eh tolerante a falha (TRY/CATCH) para nao travar a instanciacao do
    * BO em modo de teste/validacao de UI.
    *--------------------------------------------------------------------------
    PROCEDURE Init()
        LOCAL loc_nResultado, loc_oErro

        DODEFAULT()

        THIS.this_cTabela            = "SigCdCot"
        THIS.this_cCampoChave        = ""
        THIS.this_cCursorDados       = "TmpImp"
        THIS.this_cArquivoRelatorio  = "SigCoPcp"

        THIS.this_dDataInicial  = DATE()
        THIS.this_dDataFinal    = DATE()
        THIS.this_cMaterial      = ""
        THIS.this_cDescMaterial = ""
        THIS.this_cMoeda         = "AU "
        THIS.this_cDescMoeda     = ""

        TRY
            loc_nResultado = SQLEXEC(gnConnHandle, "SELECT Ouros FROM SigCdPam", "cursor_4c_SigCdPam")
            IF loc_nResultado > 0
                SELECT cursor_4c_SigCdPam
                IF !EOF()
                    THIS.this_cMaterial = TratarNulo(Ouros, "C")
                ENDIF
                USE IN cursor_4c_SigCdPam
            ENDIF
        CATCH TO loc_oErro
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN .T.
    ENDPROC

    *--------------------------------------------------------------------------
    * PrepararDados - Transcricao literal do metodo "processamento" do legado.
    * Monta o cabecalho (csCabecalho) e o cursor de detalhe (TmpImp) que o
    * SigCoPcp.frx consome. Pipeline:
    *   1) cursor_4c_CotMedia  - cotacao media da moeda no periodo (SigCdCot)
    *   2) cursor_4c_TmpDados  - movimento de producao do periodo (6 tabelas)
    *   3) cursor_4c_TmpFeres  - resultado financeiro do periodo (agregado)
    *   4) cursor_4c_Plani01/02/03 - pipeline de agregacao 100% local (VFP)
    *   5) TmpImp              - cursor final, na mesma ordem do legado
    *   6) csCabecalho         - 1 linha com os filtros usados (sempre criada)
    *--------------------------------------------------------------------------
    PROTECTED PROCEDURE PrepararDados()
        LOCAL loc_lSucesso, loc_oErro, loc_cSQL, loc_nResultado
        LOCAL loc_cDataIni, loc_cDataFim, loc_cEmpresa, loc_nMedia

        loc_lSucesso = .F.

        TRY
            loc_cDataIni = FormatarDataSQL(THIS.this_dDataInicial)
            loc_cDataFim = "'" + STRTRAN(FormatarDataSQL(THIS.this_dDataFinal), "'", "") + " 23:59:59'"
            loc_cEmpresa = go_4c_Sistema.cCodEmpresa

            *-- Fecha cursores de uma execucao anterior
            IF USED("csCabecalho")
                USE IN csCabecalho
            ENDIF
            IF USED("cursor_4c_CotMedia")
                USE IN cursor_4c_CotMedia
            ENDIF
            IF USED("cursor_4c_TmpDados")
                USE IN cursor_4c_TmpDados
            ENDIF
            IF USED("cursor_4c_TmpFeres")
                USE IN cursor_4c_TmpFeres
            ENDIF
            IF USED("cursor_4c_Plani01")
                USE IN cursor_4c_Plani01
            ENDIF
            IF USED("cursor_4c_Plani02")
                USE IN cursor_4c_Plani02
            ENDIF
            IF USED("cursor_4c_Plani03")
                USE IN cursor_4c_Plani03
            ENDIF
            IF USED("TmpImp")
                USE IN TmpImp
            ENDIF

            CREATE CURSOR csCabecalho (Cs_datai D, Cs_dataf D, Cs_media N(7,2), Cs_Mat C(10), Cs_Moeda C(3))

            *-- 1) Cotacao media da moeda no periodo (legado: CotMedia)
            loc_cSQL = "SELECT Cmoes, SUM(Valos) AS Total, SUM(1) AS Dias " + ;
                       "FROM SigCdCot " + ;
                       "WHERE Cmoes = " + EscaparSQL(THIS.this_cMoeda) + ;
                       " AND Datas BETWEEN " + loc_cDataIni + " AND " + loc_cDataFim + " " + ;
                       "GROUP BY Cmoes"

            loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_CotMedia")
            IF loc_nResultado < 1
                THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (CotMedia)"
            ELSE
                SELECT cursor_4c_CotMedia
                GO TOP
                loc_nMedia = IIF(RECCOUNT("cursor_4c_CotMedia") = 0, 0, ;
                                 cursor_4c_CotMedia.Total / cursor_4c_CotMedia.Dias * 0.75)

                *-- 2) Movimento de producao do periodo (legado: TmpDados)
                loc_cSQL = "SELECT p.Grupos, p.Contas, c.RClis, c.Grupos, f.Descs, b.Saldos, " + ;
                           "b.Entradas, b.Saidas, b.Freals, a.PesoSais, e.Valors, f.Limites, " + ;
                           "e.Pfalhas, f.Fmaxs, f.Moedas, f.Ganhos, f.Valors AS Valorsf " + ;
                           "FROM SigCdFcx p, SigCdFes a, SigOpCfe b, SigCdCli c, SigOpOpt e, SigIdPcp f " + ;
                           "WHERE p.Emps = " + EscaparSQL(loc_cEmpresa) + ;
                           " AND p.Datas BETWEEN " + loc_cDataIni + " AND " + loc_cDataFim + ;
                           " AND p.Codigos = a.Codigos" + ;
                           " AND a.Codigos = b.Codigos" + ;
                           " AND a.Cpros = b.Cpros" + ;
                           " AND a.TpOps = e.Cods" + ;
                           " AND e.CtrlPds = 'S'" + ;
                           " AND a.Cpros = " + EscaparSQL(THIS.this_cMaterial) + ;
                           " AND (c.TpCps = f.Tipos AND p.Grupos = f.Grupos)" + ;
                           " AND p.Contas = c.IClis" + ;
                           " ORDER BY p.Grupos, p.Contas, c.RClis, c.Grupos, f.Descs, b.Saldos, " + ;
                           "b.Entradas, b.Saidas, b.Freals, a.PesoSais, e.Valors, f.Limites, " + ;
                           "e.Pfalhas, f.Fmaxs, f.Moedas, f.Ganhos, f.Valors"

                loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TmpDados")
                IF loc_nResultado < 1
                    THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (TmpDados)"
                ELSE
                    *-- 3) Resultado financeiro do periodo (legado: TmpFeres)
                    loc_cSQL = "SELECT p.Grupos, p.Contas, SUM(b.Saldos) AS Saldos, " + ;
                               "SUM(b.Entradas) AS Entradas, SUM(b.Saidas) AS Saidas, " + ;
                               "SUM(b.Freals) AS Freals " + ;
                               "FROM SigCdFcx p, SigOpCfe b " + ;
                               "WHERE p.Emps = " + EscaparSQL(loc_cEmpresa) + ;
                               " AND p.Datas BETWEEN " + loc_cDataIni + " AND " + loc_cDataFim + ;
                               " AND p.Codigos = b.Codigos" + ;
                               " AND b.Cpros = " + EscaparSQL(THIS.this_cMaterial) + ;
                               " GROUP BY p.Grupos, p.Contas"

                    loc_nResultado = SQLEXEC(gnConnHandle, loc_cSQL, "cursor_4c_TmpFeres")
                    IF loc_nResultado < 1
                        THIS.this_cMensagemErro = "Favor Reinicializar o Processo!!! (TmpFeres)"
                    ELSE
                        *-- 4) Pipeline de agregacao 100% local (legado: Plani01/02/03)
                        SELECT Grupos, Contas AS Cods, RClis AS Nomes, Grupos AS Fases, Descs AS Tipos, ;
                               Limites, Fmaxs, Moedas, Ganhos, Valorsf AS Valors, ;
                               SUM(PesoSais * IIF(Valors = 0 OR Limites > 0, 1, 0)) AS TpRzs, ;
                               SUM(PesoSais * IIF(Valors > 0 AND Limites = 0, 1, 0)) AS TpRz2s, ;
                               SUM(PesoSais * IIF(Valors > 0 AND Limites = 0, 1, 0) * Valors) AS VTpRz2s, ;
                               SUM(PesoSais * IIF(Valors > 0 AND Limites = 0, 1, 0) * ;
                                   IIF(Pfalhas > 0, Pfalhas, Fmaxs) / 100) AS FTpRz2s ;
                            FROM cursor_4c_TmpDados ;
                           GROUP BY 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 ;
                            INTO CURSOR cursor_4c_Plani01

                        SELECT a.Grupos, a.Cods, a.Nomes, a.Fases, a.Tipos, ;
                               (b.Saldos + b.Entradas) AS Tents, b.Saidas AS TSais, ;
                               a.TpRzs, a.TpRz2s, a.VTpRz2s, b.FReals, a.Limites, a.FMaxs, ;
                               IIF(a.TpRzs + a.TpRz2s > 0, (b.FReals / (a.TpRzs + a.TpRz2s) * 100), 0000.00) AS PFalha, ;
                               a.Moedas, a.Ganhos, ;
                               (b.FReals - (a.FTpRz2s + (a.TpRzs) * a.FMaxs / 100)) * -1 AS CRedeB, a.Valors ;
                            FROM cursor_4c_Plani01 a, cursor_4c_TmpFeres b ;
                           WHERE a.Grupos + a.Cods = b.Grupos + b.Contas ;
                            INTO CURSOR cursor_4c_Plani02

                        SELECT Grupos, Cods, Nomes, Fases, Tipos, Tents, TSais, TpRz2s, ;
                               (TpRzs + TpRz2s) AS SaldoPs, PFalha, FReals, Moedas AS Moeda, ;
                               (((TpRzs - Limites) * Valors) + (VTpRz2s)) AS Valors, ;
                               ROUND(CRedeB * m.loc_nMedia * IIF(CRedeB > 0, IIF(Ganhos, 1, 0), 1), 2) AS Credito, ;
                               ROUND(CRedeB * IIF(CRedeB > 0, IIF(Ganhos, 1, 0), 1), 2) AS CredDeb ;
                            FROM cursor_4c_Plani02 ;
                            INTO CURSOR cursor_4c_Plani03

                        SELECT RIGHT(ALLTRIM(Cods), 6) AS Cods, Nomes, Fases, Tipos, Tents, TSais, ;
                               TpRz2s, SaldoPs, CredDeb AS CreDeb, PFalha, FReals, Moeda, ;
                               (Valors * IIF(Valors < 0, 0, 1) + Credito) AS Valors ;
                            FROM cursor_4c_Plani03 ;
                           ORDER BY 4, 2 ;
                            INTO CURSOR TmpImp

                        SELECT csCabecalho
                        APPEND BLANK
                        REPLACE Cs_datai WITH THIS.this_dDataInicial, ;
                                Cs_Dataf WITH THIS.this_dDataFinal, ;
                                Cs_media WITH loc_nMedia, ;
                                Cs_Mat   WITH THIS.this_cMaterial, ;
                                Cs_Moeda WITH THIS.this_cMoeda

                        SELECT TmpImp
                        GO TOP

                        IF USED("cursor_4c_Plani01")
                            USE IN cursor_4c_Plani01
                        ENDIF
                        IF USED("cursor_4c_Plani02")
                            USE IN cursor_4c_Plani02
                        ENDIF
                        IF USED("cursor_4c_Plani03")
                            USE IN cursor_4c_Plani03
                        ENDIF
                        IF USED("cursor_4c_TmpDados")
                            USE IN cursor_4c_TmpDados
                        ENDIF
                        IF USED("cursor_4c_TmpFeres")
                            USE IN cursor_4c_TmpFeres
                        ENDIF
                        IF USED("cursor_4c_CotMedia")
                            USE IN cursor_4c_CotMedia
                        ENDIF

                        IF RECCOUNT("TmpImp") = 0
                            THIS.this_cMensagemErro = "Nenhum registro encontrado com os filtros informados."
                        ELSE
                            loc_lSucesso = .T.
                        ENDIF
                    ENDIF
                ENDIF
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "PrepararDados")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY

        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Visualizar - Exibe o relatorio em preview na tela (legado: visualizacao)
    *--------------------------------------------------------------------------
    PROCEDURE Visualizar()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PREVIEW")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Visualizar")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * Imprimir - Imprime o relatorio com dialogo de impressora (legado: impressao)
    *--------------------------------------------------------------------------
    PROCEDURE Imprimir()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER_PROMPT")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "Imprimir")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ImprimirDireto - Imprime sem dialogo, direto na impressora padrao
    *   Transcricao do "PROCEDURE documento" do SIGCOPCP.SCX
    *   ("Report Form SigCoPcp To PRINTER NoConsole").
    *
    *   DIVERGENCIA REGISTRADA (nao chamar de "fiel ao legado"): esse
    *   PROCEDURE documento eh CODIGO ORFAO no legado. Medido em
    *   docs/FRAMEWORK_class_codigo_fonte.txt (frmrelatorio.btnReport.Click,
    *   linhas 16200-16255): o Click despacha Value=1 -> Visualizacao(),
    *   Value=2 -> Impressao(), Value=3 -> DocumentoExcel()/fGerPDFCreator e
    *   Value=4 -> Release. As UNICAS ocorrencias de ThisForm.Documento() no
    *   framework estao COMENTADAS (*!*), no bloco desativado do PDFCreator -
    *   ou seja, botao nenhum alcanca este metodo no sistema legado.
    *   Mantido aqui apenas como transcricao do que o SCX declara; NAO esta
    *   ligado ao botao 3 (ver GerarExcel abaixo), porque o botao 3 eh o
    *   "Arquivos Email"/envelope e liga-lo a impressao faria a impressora
    *   imprimir em silencio ao clicar no envelope.
    *--------------------------------------------------------------------------
    PROCEDURE ImprimirDireto()
        LOCAL loc_lSucesso, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, "PRINTER")
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "ImprimirDireto")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * GerarExcel - Gera o arquivo do botao 3 ("Arquivos Email") sobre o
    *   cursor do relatorio, que eh o que o frmrelatorio legado faz nesse
    *   botao (DocumentoExcel -> arquivo .xls/.txt). SigPrPdf (o dialogo que
    *   pede o nome do arquivo) e fGerPDFCreator nao foram portados, entao o
    *   nome eh derivado do relatorio + data e informado ao usuario.
    *--------------------------------------------------------------------------
    PROCEDURE GerarExcel()
        LOCAL loc_lSucesso, loc_cArquivo, loc_oErro
        loc_lSucesso = .F.
        TRY
            IF THIS.PrepararDados()
                loc_cArquivo = gc_4c_CaminhoReports + "SigCoPcp_" + ;
                               STRTRAN(DTOC(DATE()), "/", "") + ".xls"
                THIS.ReportFormIsolado(gc_4c_CaminhoReports + THIS.this_cArquivoRelatorio, ;
                                       "ASCII", loc_cArquivo)
                IF FILE(loc_cArquivo)
                    MsgInfo("Arquivo gerado:" + CHR(13) + loc_cArquivo, "Arquivos Email")
                ENDIF
                loc_lSucesso = .T.
            ENDIF
        CATCH TO loc_oErro
            MsgErro(loc_oErro.Message, "GerarExcel")
            THIS.this_cMensagemErro = loc_oErro.Message
        ENDTRY
        RETURN loc_lSucesso
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterMensagemErro - Retorna a ultima mensagem de erro registrada
    *--------------------------------------------------------------------------
    PROCEDURE ObterMensagemErro()
        RETURN THIS.this_cMensagemErro
    ENDPROC

    *--------------------------------------------------------------------------
    * ObterChavePrimaria - Identificador do relatorio para fins de auditoria
    * (composto por periodo, material e moeda filtrados)
    *--------------------------------------------------------------------------
    PROCEDURE ObterChavePrimaria()
        LOCAL loc_cChave
        loc_cChave = "COPCP|" + ;
                     IIF(EMPTY(THIS.this_dDataInicial), "        ", DTOS(THIS.this_dDataInicial)) + "|" + ;
                     IIF(EMPTY(THIS.this_dDataFinal), "        ", DTOS(THIS.this_dDataFinal)) + "|" + ;
                     ALLTRIM(THIS.this_cMaterial) + "|" + ;
                     ALLTRIM(THIS.this_cMoeda)
        RETURN loc_cChave
    ENDPROC

    *--------------------------------------------------------------------------
    * Destroy - Libera os cursores do relatorio
    *--------------------------------------------------------------------------
    PROCEDURE Destroy()
        IF USED("TmpImp")
            USE IN TmpImp
        ENDIF
        IF USED("csCabecalho")
            USE IN csCabecalho
        ENDIF
        IF USED("cursor_4c_CotMedia")
            USE IN cursor_4c_CotMedia
        ENDIF
        IF USED("cursor_4c_TmpDados")
            USE IN cursor_4c_TmpDados
        ENDIF
        IF USED("cursor_4c_TmpFeres")
            USE IN cursor_4c_TmpFeres
        ENDIF
        IF USED("cursor_4c_Plani01")
            USE IN cursor_4c_Plani01
        ENDIF
        IF USED("cursor_4c_Plani02")
            USE IN cursor_4c_Plani02
        ENDIF
        IF USED("cursor_4c_Plani03")
            USE IN cursor_4c_Plani03
        ENDIF
        IF USED("cursor_4c_SigCdPam")
            USE IN cursor_4c_SigCdPam
        ENDIF
        DODEFAULT()
    ENDPROC

ENDDEFINE

